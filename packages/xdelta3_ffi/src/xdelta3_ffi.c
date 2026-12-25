/*
 * Thin C-ABI wrapper around the xdelta3 single-file library so it can be
 * called from Dart via dart:ffi. The decode loop is adapted from UniPatcher's
 * JNI wrapper (app/src/main/cpp/xdelta3/xdelta3.c), with the JNI entry points
 * replaced by a plain exported function.
 *
 * The upstream xdelta3 sources are NOT bundled. Drop xdelta3.h and xdelta3.c
 * from https://github.com/jmacd/xdelta (xdelta3/ directory) into ./xdelta/.
 * When they are present, the CMake build defines XDELTA3_AVAILABLE and the real
 * implementation is compiled. Otherwise a stub is built that reports
 * XDELTA3_FFI_ERR_LIB_UNAVAILABLE so the host app still builds and links.
 */

#include "xdelta3_ffi.h"

#ifdef XDELTA3_AVAILABLE

#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#if defined(_WIN32)
#include <windows.h>
#endif

/* xdelta3 build configuration: must be set before including the headers. */
#if defined(_WIN64) || defined(__LP64__) || defined(__x86_64__) || defined(__aarch64__)
#define SIZEOF_SIZE_T 8
#else
#define SIZEOF_SIZE_T 4
#endif
#ifndef SIZEOF_UNSIGNED_LONG_LONG
#define SIZEOF_UNSIGNED_LONG_LONG 8
#endif

#include "xdelta/xdelta3.h"
#include "xdelta/xdelta3.c"

/* 64-bit file positioning: plain fseek takes a `long`, which is 32 bits on
 * Windows, so ROMs over 2 GiB would be read from the wrong offset. */
#if defined(_WIN32)
#define FFI_SEEK64(f, off) _fseeki64((f), (__int64)(off), SEEK_SET)
#else
#define FFI_SEEK64(f, off) fseeko((f), (off_t)(off), SEEK_SET)
#endif

/* Opens a file given its UTF-8 path (what Dart passes). On Windows, fopen
 * decodes the path with the ANSI code page, so names containing e.g. Chinese
 * characters could not be opened; go through the wide-character API there. */
static FILE *open_utf8(const char *path, const char *mode) {
#if defined(_WIN32)
  FILE *file = NULL;
  wchar_t wide_mode[8];
  wchar_t *wide_path;
  int len = MultiByteToWideChar(CP_UTF8, 0, path, -1, NULL, 0);
  if (len <= 0 ||
      MultiByteToWideChar(CP_UTF8, 0, mode, -1, wide_mode, 8) <= 0) {
    return NULL;
  }
  wide_path = (wchar_t *)malloc((size_t)len * sizeof(wchar_t));
  if (wide_path == NULL) return NULL;
  if (MultiByteToWideChar(CP_UTF8, 0, path, -1, wide_path, len) > 0) {
    file = _wfopen(wide_path, wide_mode);
  }
  free(wide_path);
  return file;
#else
  return fopen(path, mode);
#endif
}

/* Source-file block cache. xdelta3 asks for one source block at a time
 * (XD3_GETSRCBLK); a patch's copy instructions can jump around the source, so
 * keeping several recently used blocks avoids re-reading the same data. The
 * original single 4 KiB block meant one seek+read per 4 KiB of copied data,
 * which made large patches crawl; a single large block thrashes instead when
 * copies jump around. 256 KiB x 64 = 16 MiB of cache handles both. */
#define FFI_SRC_BLKSIZE (256 * 1024)
#define FFI_SRC_CACHE_BLOCKS 64
#define FFI_IO_BUFSIZE (1024 * 1024)

typedef struct {
  uint8_t *data;
  xoff_t blkno;
  usize_t len;
  uint64_t last_used; /* 0 = empty slot */
} ffi_src_block;

typedef struct {
  ffi_src_block blocks[FFI_SRC_CACHE_BLOCKS];
  uint64_t clock;
} ffi_src_cache;

static void cache_free(ffi_src_cache *c) {
  for (int i = 0; i < FFI_SRC_CACHE_BLOCKS; i++) {
    free(c->blocks[i].data);
    c->blocks[i].data = NULL;
  }
}

/* Points source->curblk at block `blkno`, reading it if not cached.
 * Returns 0 on success, -1 on a seek/read error. */
static int cache_get(ffi_src_cache *c, FILE *src, xd3_source *source,
                     xoff_t blkno) {
  ffi_src_block *slot = NULL;
  for (int i = 0; i < FFI_SRC_CACHE_BLOCKS; i++) {
    ffi_src_block *b = &c->blocks[i];
    if (b->last_used != 0 && b->blkno == blkno) {
      slot = b;
      break;
    }
  }
  if (slot == NULL) {
    /* Evict the least recently used (or an empty) slot. */
    slot = &c->blocks[0];
    for (int i = 1; i < FFI_SRC_CACHE_BLOCKS; i++) {
      if (c->blocks[i].last_used < slot->last_used) slot = &c->blocks[i];
    }
    if (slot->data == NULL) {
      slot->data = (uint8_t *)malloc(FFI_SRC_BLKSIZE);
      if (slot->data == NULL) return -1;
    }
    if (FFI_SEEK64(src, (xoff_t)FFI_SRC_BLKSIZE * blkno) != 0) return -1;
    slot->len = (usize_t)fread(slot->data, 1, FFI_SRC_BLKSIZE, src);
    if (slot->len < FFI_SRC_BLKSIZE && ferror(src)) return -1;
    slot->blkno = blkno;
  }
  slot->last_used = ++c->clock;
  source->curblk = slot->data;
  source->onblk = slot->len;
  source->curblkno = blkno;
  return 0;
}

static int decode_stream(FILE *in, FILE *src, FILE *out, int ignore_checksum) {
  int ret = XDELTA3_FFI_OK;
  int done = 0;
  xd3_stream stream;
  xd3_config config;
  xd3_source source;
  ffi_src_cache cache;
  uint8_t *input_buf = NULL;
  usize_t input_buf_read;

  memset(&stream, 0, sizeof(stream));
  memset(&source, 0, sizeof(source));
  memset(&cache, 0, sizeof(cache));

  xd3_init_config(&config, 0);
  config.winsize = FFI_IO_BUFSIZE;
  if (ignore_checksum) {
    config.flags |= XD3_ADLER32_NOVER;
  }
  if (xd3_config_stream(&stream, &config) != 0) {
    return XDELTA3_FFI_ERR_OPEN_PATCH;
  }

  input_buf = (uint8_t *)malloc(FFI_IO_BUFSIZE);
  if (input_buf == NULL) {
    ret = XDELTA3_FFI_ERR_OPEN_PATCH;
    goto cleanup;
  }

  source.blksize = FFI_SRC_BLKSIZE;
  if (cache_get(&cache, src, &source, 0) != 0) {
    ret = XDELTA3_FFI_ERR_OPEN_ROM;
    goto cleanup;
  }
  xd3_set_source(&stream, &source);

  if (FFI_SEEK64(in, 0) != 0) {
    ret = XDELTA3_FFI_ERR_OPEN_PATCH;
    goto cleanup;
  }

  while (!done) {
    input_buf_read = (usize_t)fread(input_buf, 1, FFI_IO_BUFSIZE, in);
    if (input_buf_read < FFI_IO_BUFSIZE) {
      if (ferror(in)) {
        ret = XDELTA3_FFI_ERR_OPEN_PATCH;
        goto cleanup;
      }
      xd3_set_flags(&stream, XD3_FLUSH | stream.flags);
      done = 1;
    }
    xd3_avail_input(&stream, input_buf, input_buf_read);

    for (;;) {
      int r = xd3_decode_input(&stream);
      if (r == XD3_INPUT) break;
      switch (r) {
        case XD3_OUTPUT:
          if (fwrite(stream.next_out, 1, stream.avail_out, out) !=
              stream.avail_out) {
            ret = XDELTA3_FFI_ERR_OPEN_OUTPUT;
            goto cleanup;
          }
          xd3_consume_output(&stream);
          break;
        case XD3_GETSRCBLK:
          if (cache_get(&cache, src, &source, source.getblkno) != 0) {
            ret = XDELTA3_FFI_ERR_OPEN_ROM;
            goto cleanup;
          }
          break;
        case XD3_GOTHEADER:
        case XD3_WINSTART:
        case XD3_WINFINISH:
          break;
        default:
          if (stream.msg != NULL &&
              strcmp(stream.msg, "target window checksum mismatch") == 0) {
            ret = XDELTA3_FFI_ERR_WRONG_CHECKSUM;
          } else {
            ret = r;
          }
          goto cleanup;
      }
    }
  }

cleanup:
  xd3_close_stream(&stream);
  xd3_free_stream(&stream);
  cache_free(&cache);
  free(input_buf);
  return ret;
}

FFI_PLUGIN_EXPORT int xdelta3_apply(const char *patch_path,
                                    const char *rom_path,
                                    const char *output_path,
                                    int ignore_checksum) {
  FILE *patch = open_utf8(patch_path, "rb");
  if (!patch) {
    return XDELTA3_FFI_ERR_OPEN_PATCH;
  }
  FILE *rom = open_utf8(rom_path, "rb");
  if (!rom) {
    fclose(patch);
    return XDELTA3_FFI_ERR_OPEN_ROM;
  }
  FILE *out = open_utf8(output_path, "wb");
  if (!out) {
    fclose(patch);
    fclose(rom);
    return XDELTA3_FFI_ERR_OPEN_OUTPUT;
  }

  /* Large stdio buffers cut syscall overhead; the decoder already reads and
   * writes in big blocks. */
  setvbuf(patch, NULL, _IOFBF, 1 << 20);
  setvbuf(rom, NULL, _IONBF, 0); /* the block cache does its own buffering */
  setvbuf(out, NULL, _IOFBF, 1 << 22);

  int ret = decode_stream(patch, rom, out, ignore_checksum);

  fclose(patch);
  fclose(rom);
  fclose(out);
  return ret;
}

#else /* !XDELTA3_AVAILABLE */

FFI_PLUGIN_EXPORT int xdelta3_apply(const char *patch_path,
                                    const char *rom_path,
                                    const char *output_path,
                                    int ignore_checksum) {
  (void)patch_path;
  (void)rom_path;
  (void)output_path;
  (void)ignore_checksum;
  return XDELTA3_FFI_ERR_LIB_UNAVAILABLE;
}

#endif /* XDELTA3_AVAILABLE */
