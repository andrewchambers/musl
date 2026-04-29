.text
.global _start
.type _start,@function
.weak _init
.weak _fini
_start:
	xor %rbp,%rbp
	mov (%rsp),%rsi
	lea 8(%rsp),%rdx
	andq $-16,%rsp
	xor %r9d,%r9d
	lea _fini(%rip),%r8
	lea _init(%rip),%rcx
	lea main(%rip),%rdi
	call __libc_start_main
	hlt

.section .note.GNU-stack,"",@progbits
