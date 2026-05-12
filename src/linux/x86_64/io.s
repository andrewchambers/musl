.text
.global outb
.type outb,@function
outb:
	mov %edi,%eax
	mov %esi,%edx
	outb %al,%dx
	ret

.global outw
.type outw,@function
outw:
	mov %edi,%eax
	mov %esi,%edx
	outw %ax,%dx
	ret

.global outl
.type outl,@function
outl:
	mov %edi,%eax
	mov %esi,%edx
	outl %eax,%dx
	ret

.global inb
.type inb,@function
inb:
	mov %edi,%edx
	inb %dx,%al
	ret

.global inw
.type inw,@function
inw:
	mov %edi,%edx
	inw %dx,%ax
	ret

.global inl
.type inl,@function
inl:
	mov %edi,%edx
	inl %dx,%eax
	ret

.global outsb
.type outsb,@function
outsb:
	mov %rsi,%r8
	mov %rdx,%rcx
	mov %edi,%edx
	mov %r8,%rsi
	cld
	rep outsb
	ret

.global outsw
.type outsw,@function
outsw:
	mov %rsi,%r8
	mov %rdx,%rcx
	mov %edi,%edx
	mov %r8,%rsi
	cld
	rep outsw
	ret

.global outsl
.type outsl,@function
outsl:
	mov %rsi,%r8
	mov %rdx,%rcx
	mov %edi,%edx
	mov %r8,%rsi
	cld
	rep outsl
	ret

.global insb
.type insb,@function
insb:
	mov %rsi,%r8
	mov %rdx,%rcx
	mov %edi,%edx
	mov %r8,%rdi
	cld
	rep insb
	ret

.global insw
.type insw,@function
insw:
	mov %rsi,%r8
	mov %rdx,%rcx
	mov %edi,%edx
	mov %r8,%rdi
	cld
	rep insw
	ret

.global insl
.type insl,@function
insl:
	mov %rsi,%r8
	mov %rdx,%rcx
	mov %edi,%edx
	mov %r8,%rdi
	cld
	rep insl
	ret
