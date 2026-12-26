#ifndef SAUBERRY9_CW_WORDS_H
#define SAUBERRY9_CW_WORDS_H
#include <stddef.h>
/* Optional conservative presentation-layer spacing. Returns 1 if split,
 * 0 if preserved, -1 if output is too small. Never changes characters. */
int cw_words_format(const char *word, char *out, size_t out_size);
#endif
