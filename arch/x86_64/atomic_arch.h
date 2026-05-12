#include <features.h>

hidden int __a_cas(volatile int *, int, int);
hidden void *__a_cas_p(volatile void *, void *, void *);
hidden int __a_swap(volatile int *, int);
hidden int __a_fetch_add(volatile int *, int);
hidden void __a_and(volatile int *, int);
hidden void __a_or(volatile int *, int);
hidden void __a_and_64(volatile uint64_t *, uint64_t);
hidden void __a_or_64(volatile uint64_t *, uint64_t);
hidden void __a_inc(volatile int *);
hidden void __a_dec(volatile int *);
hidden void __a_store(volatile int *, int);
hidden void __a_barrier(void);
hidden void __a_spin(void);
hidden void __a_crash(void);
hidden int __a_ctz_64(uint64_t);
hidden int __a_clz_64(uint64_t);

#define a_cas a_cas
static inline int a_cas(volatile int *p, int t, int s)
{
	return __a_cas(p, t, s);
}

#define a_cas_p a_cas_p
static inline void *a_cas_p(volatile void *p, void *t, void *s)
{
	return __a_cas_p(p, t, s);
}

#define a_swap a_swap
static inline int a_swap(volatile int *p, int v)
{
	return __a_swap(p, v);
}

#define a_fetch_add a_fetch_add
static inline int a_fetch_add(volatile int *p, int v)
{
	return __a_fetch_add(p, v);
}

#define a_and a_and
static inline void a_and(volatile int *p, int v)
{
	__a_and(p, v);
}

#define a_or a_or
static inline void a_or(volatile int *p, int v)
{
	__a_or(p, v);
}

#define a_and_64 a_and_64
static inline void a_and_64(volatile uint64_t *p, uint64_t v)
{
	__a_and_64(p, v);
}

#define a_or_64 a_or_64
static inline void a_or_64(volatile uint64_t *p, uint64_t v)
{
	__a_or_64(p, v);
}

#define a_inc a_inc
static inline void a_inc(volatile int *p)
{
	__a_inc(p);
}

#define a_dec a_dec
static inline void a_dec(volatile int *p)
{
	__a_dec(p);
}

#define a_store a_store
static inline void a_store(volatile int *p, int x)
{
	__a_store(p, x);
}

#define a_barrier a_barrier
static inline void a_barrier()
{
	__a_barrier();
}

#define a_spin a_spin
static inline void a_spin()
{
	__a_spin();
}

#define a_crash a_crash
static inline void a_crash()
{
	__a_crash();
}

#define a_ctz_64 a_ctz_64
static inline int a_ctz_64(uint64_t x)
{
	return __a_ctz_64(x);
}

#define a_clz_64 a_clz_64
static inline int a_clz_64(uint64_t x)
{
	return __a_clz_64(x);
}
