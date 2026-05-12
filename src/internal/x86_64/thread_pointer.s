.text
.global __get_tp
.hidden __get_tp
.type __get_tp,@function
__get_tp:
	mov %fs:0,%rax
	ret
