.data
.balign	8
.text
f.13:
	cmpl	%ebx, %eax	! line 2-9
	jg	jle_else.48	! line 2-9
	addl	%ecx, %eax	! line 6
	addl	%edx, %eax	! line 6
	ret
jle_else.48:
	addl	%ebx, %esi	! line 9
	movl	%esi, %eax	! line 9
	addl	%edi, %eax	! line 9
	ret
.globl	min_caml_start
min_caml_start:
.globl	_min_caml_start
_min_caml_start: # for cygwin
	pushl	%eax
	pushl	%ebx
	pushl	%ecx
	pushl	%edx
	pushl	%esi
	pushl	%edi
	pushl	%ebp
	movl	32(%esp),%ebp
	movl	36(%esp),%eax
	movl	%eax,min_caml_hp
	movl	$1, %eax	! line 10
	movl	$2, %ebx	! line 10
	movl	$3, %ecx	! line 10
	movl	$4, %edx	! line 10
	movl	$5, %esi	! line 10
	movl	$6, %edi	! line 10
	call	f.13	! line 10
	call	min_caml_print_int	! line 10
	popl	%ebp
	popl	%edi
	popl	%esi
	popl	%edx
	popl	%ecx
	popl	%ebx
	popl	%eax
	ret
