.data
.balign	8
.text
f.8:
	addl	%ebx, %eax	! line 4
	addl	%ecx, %eax	! line 4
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
	movl	$1, %eax	! line 6
	movl	$2, %ebx	! line 6
	movl	$3, %ecx	! line 6
	call	f.8	! line 6
	call	min_caml_print_int	! line 6
	popl	%ebp
	popl	%edi
	popl	%esi
	popl	%edx
	popl	%ecx
	popl	%ebx
	popl	%eax
	ret
