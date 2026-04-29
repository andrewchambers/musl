.text

.global __cproc_syscall0
.hidden __cproc_syscall0
.type __cproc_syscall0,@function
__cproc_syscall0:
	mov %rdi,%rax
	syscall
	ret

.global __cproc_syscall1
.hidden __cproc_syscall1
.type __cproc_syscall1,@function
__cproc_syscall1:
	mov %rdi,%rax
	mov %rsi,%rdi
	syscall
	ret

.global __cproc_syscall2
.hidden __cproc_syscall2
.type __cproc_syscall2,@function
__cproc_syscall2:
	mov %rdi,%rax
	mov %rsi,%rdi
	mov %rdx,%rsi
	syscall
	ret

.global __cproc_syscall3
.hidden __cproc_syscall3
.type __cproc_syscall3,@function
__cproc_syscall3:
	mov %rdi,%rax
	mov %rsi,%rdi
	mov %rdx,%rsi
	mov %rcx,%rdx
	syscall
	ret

.global __cproc_syscall4
.hidden __cproc_syscall4
.type __cproc_syscall4,@function
__cproc_syscall4:
	mov %rdi,%rax
	mov %rsi,%rdi
	mov %rdx,%rsi
	mov %rcx,%rdx
	mov %r8,%r10
	syscall
	ret

.global __cproc_syscall5
.hidden __cproc_syscall5
.type __cproc_syscall5,@function
__cproc_syscall5:
	mov %rdi,%rax
	mov %rsi,%rdi
	mov %rdx,%rsi
	mov %rcx,%rdx
	mov %r8,%r10
	mov %r9,%r8
	syscall
	ret

.global __cproc_syscall6
.hidden __cproc_syscall6
.type __cproc_syscall6,@function
__cproc_syscall6:
	mov %rdi,%rax
	mov %rsi,%rdi
	mov %rdx,%rsi
	mov %rcx,%rdx
	mov %r8,%r10
	mov %r9,%r8
	mov 8(%rsp),%r9
	syscall
	ret

.global __cproc_get_tp
.hidden __cproc_get_tp
.type __cproc_get_tp,@function
__cproc_get_tp:
	mov %fs:0,%rax
	ret

.global __cproc_a_cas
.hidden __cproc_a_cas
.type __cproc_a_cas,@function
__cproc_a_cas:
	mov %esi,%eax
	lock cmpxchgl %edx,(%rdi)
	ret

.global __cproc_a_cas_p
.hidden __cproc_a_cas_p
.type __cproc_a_cas_p,@function
__cproc_a_cas_p:
	mov %rsi,%rax
	lock cmpxchgq %rdx,(%rdi)
	ret

.global __cproc_a_swap
.hidden __cproc_a_swap
.type __cproc_a_swap,@function
__cproc_a_swap:
	mov %esi,%eax
	xchgl %eax,(%rdi)
	ret

.global __cproc_a_fetch_add
.hidden __cproc_a_fetch_add
.type __cproc_a_fetch_add,@function
__cproc_a_fetch_add:
	mov %esi,%eax
	lock xaddl %eax,(%rdi)
	ret

.global __cproc_a_and
.hidden __cproc_a_and
.type __cproc_a_and,@function
__cproc_a_and:
	lock andl %esi,(%rdi)
	ret

.global __cproc_a_or
.hidden __cproc_a_or
.type __cproc_a_or,@function
__cproc_a_or:
	lock orl %esi,(%rdi)
	ret

.global __cproc_a_and_64
.hidden __cproc_a_and_64
.type __cproc_a_and_64,@function
__cproc_a_and_64:
	lock andq %rsi,(%rdi)
	ret

.global __cproc_a_or_64
.hidden __cproc_a_or_64
.type __cproc_a_or_64,@function
__cproc_a_or_64:
	lock orq %rsi,(%rdi)
	ret

.global __cproc_a_inc
.hidden __cproc_a_inc
.type __cproc_a_inc,@function
__cproc_a_inc:
	lock incl (%rdi)
	ret

.global __cproc_a_dec
.hidden __cproc_a_dec
.type __cproc_a_dec,@function
__cproc_a_dec:
	lock decl (%rdi)
	ret

.global __cproc_a_store
.hidden __cproc_a_store
.type __cproc_a_store,@function
__cproc_a_store:
	mov %esi,(%rdi)
	lock orl $0,(%rsp)
	ret

.global __cproc_a_barrier
.hidden __cproc_a_barrier
.type __cproc_a_barrier,@function
__cproc_a_barrier:
	lock orl $0,(%rsp)
	ret

.global __cproc_a_spin
.hidden __cproc_a_spin
.type __cproc_a_spin,@function
__cproc_a_spin:
	pause
	ret

.global __cproc_a_crash
.hidden __cproc_a_crash
.type __cproc_a_crash,@function
__cproc_a_crash:
	hlt
	ret

.global __cproc_outb
.hidden __cproc_outb
.type __cproc_outb,@function
__cproc_outb:
	mov %dil,%al
	mov %si,%dx
	outb %al,%dx
	ret

.global __cproc_outw
.hidden __cproc_outw
.type __cproc_outw,@function
__cproc_outw:
	mov %di,%ax
	mov %si,%dx
	outw %ax,%dx
	ret

.global __cproc_outl
.hidden __cproc_outl
.type __cproc_outl,@function
__cproc_outl:
	mov %edi,%eax
	mov %si,%dx
	outl %eax,%dx
	ret

.global __cproc_inb
.hidden __cproc_inb
.type __cproc_inb,@function
__cproc_inb:
	mov %di,%dx
	inb %dx,%al
	movzbl %al,%eax
	ret

.global __cproc_inw
.hidden __cproc_inw
.type __cproc_inw,@function
__cproc_inw:
	mov %di,%dx
	inw %dx,%ax
	movzwl %ax,%eax
	ret

.global __cproc_inl
.hidden __cproc_inl
.type __cproc_inl,@function
__cproc_inl:
	mov %di,%dx
	inl %dx,%eax
	ret

.global __cproc_outsb
.hidden __cproc_outsb
.type __cproc_outsb,@function
__cproc_outsb:
	mov %rdx,%rcx
	mov %di,%dx
	cld
	rep outsb
	ret

.global __cproc_outsw
.hidden __cproc_outsw
.type __cproc_outsw,@function
__cproc_outsw:
	mov %rdx,%rcx
	mov %di,%dx
	cld
	rep outsw
	ret

.global __cproc_outsl
.hidden __cproc_outsl
.type __cproc_outsl,@function
__cproc_outsl:
	mov %rdx,%rcx
	mov %di,%dx
	cld
	rep outsl
	ret

.global __cproc_insb
.hidden __cproc_insb
.type __cproc_insb,@function
__cproc_insb:
	mov %edi,%eax
	mov %rdx,%rcx
	mov %rsi,%rdi
	mov %ax,%dx
	cld
	rep insb
	ret

.global __cproc_insw
.hidden __cproc_insw
.type __cproc_insw,@function
__cproc_insw:
	mov %edi,%eax
	mov %rdx,%rcx
	mov %rsi,%rdi
	mov %ax,%dx
	cld
	rep insw
	ret

.global __cproc_insl
.hidden __cproc_insl
.type __cproc_insl,@function
__cproc_insl:
	mov %edi,%eax
	mov %rdx,%rcx
	mov %rsi,%rdi
	mov %ax,%dx
	cld
	rep insl
	ret

.section .note.GNU-stack,"",@progbits
