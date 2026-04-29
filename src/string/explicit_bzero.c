#define _BSD_SOURCE
#include <string.h>

void explicit_bzero(void *d, size_t n)
{
	d = memset(d, 0, n);
#ifdef __cproc__
	void __cproc_a_barrier(void);
	__cproc_a_barrier();
#else
	__asm__ __volatile__ ("" : : "r"(d) : "memory");
#endif
}
