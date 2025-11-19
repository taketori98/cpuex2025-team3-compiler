.data
.balign	8
.text
f.5:
	movl	min_caml_hp, %ecx	! line 2-3
	addl	$8, min_caml_hp	! line 2-3
	movl	%ebx, 4(%ecx)	! line 2-3
	movl	%eax, 0(%ecx)	! line 2-3
	movl	min_caml_hp, %edx	! line 2-3
	addl	$16, min_caml_hp	! line 2-3
	movl	%ecx, 8(%edx)	! line 2-3
	movl	%ebx, 4(%edx)	! line 2-3
	movl	%eax, 0(%edx)	! line 2-3
	movl	%edx, %eax	! line 2-3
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
	movl	$1, %eax	! line 5
	movl	$2, %ebx	! line 5
	call	f.5	! line 5
	movl	0(%eax), %eax	! line 5-6
	call	min_caml_print_int	! line 6
	popl	%ebp
	popl	%edi
	popl	%esi
	popl	%edx
	popl	%ecx
	popl	%ebx
	popl	%eax
	ret
