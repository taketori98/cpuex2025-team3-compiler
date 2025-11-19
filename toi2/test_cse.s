.data
.balign	8
.text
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
	movl	$3, %eax	! line 3
	movl	$0, %ebx	! line 3
	call	min_caml_create_array	! line 3
	movl	$3, %ebx	! line 4
	movl	0(%eax), %ecx	! line 5
	movl	%ebx, 4(%eax)	! line 6
	cmpl	$2, %ecx	! line 7-13
	jg	jle_else.30	! line 7-13
	movl	$8, %eax	! line 10
	call	min_caml_print_int	! line 10
	jmp	jle_cont.31	! line 7-13
jle_else.30:
	movl	$8, %eax	! line 13
	call	min_caml_print_int	! line 13
jle_cont.31:
	popl	%ebp
	popl	%edi
	popl	%esi
	popl	%edx
	popl	%ecx
	popl	%ebx
	popl	%eax
	ret
