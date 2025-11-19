.data
.balign	8
.text
fib.10:
	cmpl	$1, %eax	! line 2-3
	jg	jle_else.24	! line 2-3
	ret
jle_else.24:
	movl	%eax, %ebx	! line 3
	subl	$1, %ebx	! line 3
	movl	%eax, 0(%ebp)	! line 3
	movl	%ebx, %eax	! line 3
	addl	$8, %ebp	! line 3
	call	fib.10	! line 3
	subl	$8, %ebp	! line 3
	movl	0(%ebp), %ebx	! line 3
	subl	$2, %ebx	! line 3
	movl	%eax, 4(%ebp)	! line 3
	movl	%ebx, %eax	! line 3
	addl	$8, %ebp	! line 3
	call	fib.10	! line 3
	subl	$8, %ebp	! line 3
	movl	4(%ebp), %ebx	! line 3
	addl	%ebx, %eax	! line 3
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
	movl	$30, %eax	! line 4
	call	fib.10	! line 4
	call	min_caml_print_int	! line 4
	popl	%ebp
	popl	%edi
	popl	%esi
	popl	%edx
	popl	%ecx
	popl	%ebx
	popl	%eax
	ret
