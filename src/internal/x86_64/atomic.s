.text
.global __a_cas
.hidden __a_cas
.type __a_cas,@function
__a_cas:
	mov %esi,%eax
	lock cmpxchgl %edx,(%rdi)
	ret

.global __a_cas_p
.hidden __a_cas_p
.type __a_cas_p,@function
__a_cas_p:
	mov %rsi,%rax
	lock cmpxchgq %rdx,(%rdi)
	ret

.global __a_swap
.hidden __a_swap
.type __a_swap,@function
__a_swap:
	mov %esi,%eax
	xchgl %eax,(%rdi)
	ret

.global __a_fetch_add
.hidden __a_fetch_add
.type __a_fetch_add,@function
__a_fetch_add:
	mov %esi,%eax
	lock xaddl %eax,(%rdi)
	ret

.global __a_and
.hidden __a_and
.type __a_and,@function
__a_and:
	lock andl %esi,(%rdi)
	ret

.global __a_or
.hidden __a_or
.type __a_or,@function
__a_or:
	lock orl %esi,(%rdi)
	ret

.global __a_and_64
.hidden __a_and_64
.type __a_and_64,@function
__a_and_64:
	lock andq %rsi,(%rdi)
	ret

.global __a_or_64
.hidden __a_or_64
.type __a_or_64,@function
__a_or_64:
	lock orq %rsi,(%rdi)
	ret

.global __a_inc
.hidden __a_inc
.type __a_inc,@function
__a_inc:
	lock incl (%rdi)
	ret

.global __a_dec
.hidden __a_dec
.type __a_dec,@function
__a_dec:
	lock decl (%rdi)
	ret

.global __a_store
.hidden __a_store
.type __a_store,@function
__a_store:
	movl %esi,(%rdi)
	lock orl $0,(%rsp)
	ret

.global __a_barrier
.hidden __a_barrier
.type __a_barrier,@function
__a_barrier:
	ret

.global __a_spin
.hidden __a_spin
.type __a_spin,@function
__a_spin:
	pause
	ret

.global __a_crash
.hidden __a_crash
.type __a_crash,@function
__a_crash:
	hlt
	ret

.global __a_ctz_64
.hidden __a_ctz_64
.type __a_ctz_64,@function
__a_ctz_64:
	bsfq %rdi,%rax
	ret

.global __a_clz_64
.hidden __a_clz_64
.type __a_clz_64,@function
__a_clz_64:
	bsrq %rdi,%rax
	xor $63,%rax
	ret
