/*
 * fopen/remove taking UTF-8 paths on every platform.
 *
 * Dart hands us UTF-8 paths, but on Windows the narrow CRT functions decode
 * them with the ANSI code page, so any path with e.g. Chinese characters could
 * not be opened. Convert to UTF-16 there and use the wide variants. A name that
 * is not valid UTF-8 (a cue sheet saved in the system code page) still goes to
 * the narrow function, as before.
 */
#ifndef CHDMAN_FFI_UTF8_STDIO_H
#define CHDMAN_FFI_UTF8_STDIO_H

#include <cstdio>

/* Implemented in osd_file_stdio.cpp, so that <windows.h> stays out of here. */
std::FILE *fopen_utf8(const char *path, const char *mode);
int remove_utf8(const char *path);

#endif  // CHDMAN_FFI_UTF8_STDIO_H
