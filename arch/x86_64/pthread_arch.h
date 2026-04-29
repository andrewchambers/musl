static inline uintptr_t __get_tp()
{
#ifdef __cproc__
	uintptr_t __cproc_get_tp(void);
	return __cproc_get_tp();
#else
	uintptr_t tp;
	__asm__ ("mov %%fs:0,%0" : "=r" (tp) );
	return tp;
#endif
}

#define MC_PC gregs[REG_RIP]
