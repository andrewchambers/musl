#define _BSD_SOURCE
#include <string.h>
#include "libc.h"

hidden void *__cproc_asm_barrier(void *);

void explicit_bzero(void *d, size_t n)
{
	d = memset(d, 0, n);
	__cproc_asm_barrier(d);
}
