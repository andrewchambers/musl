#ifdef __cproc__

void __cproc_outb(unsigned char, unsigned short);
void __cproc_outw(unsigned short, unsigned short);
void __cproc_outl(unsigned int, unsigned short);
unsigned char __cproc_inb(unsigned short);
unsigned short __cproc_inw(unsigned short);
unsigned int __cproc_inl(unsigned short);
void __cproc_outsb(unsigned short, const void *, unsigned long);
void __cproc_outsw(unsigned short, const void *, unsigned long);
void __cproc_outsl(unsigned short, const void *, unsigned long);
void __cproc_insb(unsigned short, void *, unsigned long);
void __cproc_insw(unsigned short, void *, unsigned long);
void __cproc_insl(unsigned short, void *, unsigned long);

static __inline void outb(unsigned char __val, unsigned short __port)
{
	__cproc_outb(__val, __port);
}

static __inline void outw(unsigned short __val, unsigned short __port)
{
	__cproc_outw(__val, __port);
}

static __inline void outl(unsigned int __val, unsigned short __port)
{
	__cproc_outl(__val, __port);
}

static __inline unsigned char inb(unsigned short __port)
{
	return __cproc_inb(__port);
}

static __inline unsigned short inw(unsigned short __port)
{
	return __cproc_inw(__port);
}

static __inline unsigned int inl(unsigned short __port)
{
	return __cproc_inl(__port);
}

static __inline void outsb(unsigned short __port, const void *__buf, unsigned long __n)
{
	__cproc_outsb(__port, __buf, __n);
}

static __inline void outsw(unsigned short __port, const void *__buf, unsigned long __n)
{
	__cproc_outsw(__port, __buf, __n);
}

static __inline void outsl(unsigned short __port, const void *__buf, unsigned long __n)
{
	__cproc_outsl(__port, __buf, __n);
}

static __inline void insb(unsigned short __port, void *__buf, unsigned long __n)
{
	__cproc_insb(__port, __buf, __n);
}

static __inline void insw(unsigned short __port, void *__buf, unsigned long __n)
{
	__cproc_insw(__port, __buf, __n);
}

static __inline void insl(unsigned short __port, void *__buf, unsigned long __n)
{
	__cproc_insl(__port, __buf, __n);
}

#else

static __inline void outb(unsigned char __val, unsigned short __port)
{
	__asm__ volatile ("outb %0,%1" : : "a" (__val), "dN" (__port));
}

static __inline void outw(unsigned short __val, unsigned short __port)
{
	__asm__ volatile ("outw %0,%1" : : "a" (__val), "dN" (__port));
}

static __inline void outl(unsigned int __val, unsigned short __port)
{
	__asm__ volatile ("outl %0,%1" : : "a" (__val), "dN" (__port));
}

static __inline unsigned char inb(unsigned short __port)
{
	unsigned char __val;
	__asm__ volatile ("inb %1,%0" : "=a" (__val) : "dN" (__port));
	return __val;
}

static __inline unsigned short inw(unsigned short __port)
{
	unsigned short __val;
	__asm__ volatile ("inw %1,%0" : "=a" (__val) : "dN" (__port));
	return __val;
}

static __inline unsigned int inl(unsigned short __port)
{
	unsigned int __val;
	__asm__ volatile ("inl %1,%0" : "=a" (__val) : "dN" (__port));
	return __val;
}

static __inline void outsb(unsigned short __port, const void *__buf, unsigned long __n)
{
	__asm__ volatile ("cld; rep; outsb"
		      : "+S" (__buf), "+c" (__n)
		      : "d" (__port));
}

static __inline void outsw(unsigned short __port, const void *__buf, unsigned long __n)
{
	__asm__ volatile ("cld; rep; outsw"
		      : "+S" (__buf), "+c" (__n)
		      : "d" (__port));
}

static __inline void outsl(unsigned short __port, const void *__buf, unsigned long __n)
{
	__asm__ volatile ("cld; rep; outsl"
		      : "+S" (__buf), "+c"(__n)
		      : "d" (__port));
}

static __inline void insb(unsigned short __port, void *__buf, unsigned long __n)
{
	__asm__ volatile ("cld; rep; insb"
		      : "+D" (__buf), "+c" (__n)
		      : "d" (__port));
}

static __inline void insw(unsigned short __port, void *__buf, unsigned long __n)
{
	__asm__ volatile ("cld; rep; insw"
		      : "+D" (__buf), "+c" (__n)
		      : "d" (__port));
}

static __inline void insl(unsigned short __port, void *__buf, unsigned long __n)
{
	__asm__ volatile ("cld; rep; insl"
		      : "+D" (__buf), "+c" (__n)
		      : "d" (__port));
}

#endif
