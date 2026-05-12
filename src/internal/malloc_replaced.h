#ifndef MALLOC_REPLACED_H
#define MALLOC_REPLACED_H

#include <features.h>

hidden extern int __malloc_replaced;
hidden extern int __aligned_alloc_replaced;
hidden void __malloc_donate(char *, char *);
hidden int __malloc_allzerop(void *);

#endif
