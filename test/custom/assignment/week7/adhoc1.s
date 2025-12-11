.data
.balign	8
l.48:	# -2.500000
	.long	0x0
	.long	0xc0040000
l.46:	# 4.500000
	.long	0x0
	.long	0x40120000
l.44:	# 2.500000
	.long	0x0
	.long	0x40040000
l.42:	# 0.000000
	.long	0x0
	.long	0x0
.text
adhoc.16:
	addl	%ebx, %eax	! line 4
	addsd	%xmm1, %xmm0
	cmpl	$0, %eax	! line 6
	jg	jle_else.54	! line 6
	movl	$0, %eax	! line 6
	jmp	jle_cont.55	! line 6
jle_else.54:
	movl	$1, %eax	! line 6
jle_cont.55:
	movl	$l.42, %ebx	! line 7
	movsd	0(%ebx), %xmm1	! line 7
	comisd	%xmm1, %xmm0	! line 7
	ja	jbe_else.56	! line 7
	movl	$0, %ebx	! line 7
	jmp	jbe_cont.57	! line 7
jbe_else.56:
	movl	$1, %ebx	! line 7
jbe_cont.57:
	cmpl	$0, %eax	! line 8
	jne	je_else.58	! line 8
	jmp	je_cont.59	! line 8
je_else.58:
	movl	$1, %ebx	! line 8
je_cont.59:
	cmpl	$0, %ebx	! line 8
	jne	je_else.60	! line 8
	movl	$0, %eax	! line 8
	ret
je_else.60:
	movl	$1, %eax	! line 8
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
	movl	$3, %eax	! line 10
	movl	$5, %ebx	! line 10
	movl	$l.44, %ecx	! line 10
	movsd	0(%ecx), %xmm0	! line 10
	movl	$l.46, %ecx	! line 10
	movsd	0(%ecx), %xmm1	! line 10
	call	adhoc.16	! line 10
	movl	$-1, %ebx	! line 11
	movl	$1, %ecx	! line 11
	movl	$l.48, %edx	! line 11
	movsd	0(%edx), %xmm0	! line 11
	movl	$l.44, %edx	! line 11
	movsd	0(%edx), %xmm1	! line 11
	movl	%eax, 0(%ebp)	! line 11
	movl	%ebx, %eax	! line 11
	movl	%ecx, %ebx	! line 11
	addl	$8, %ebp	! line 11
	call	adhoc.16	! line 11
	subl	$8, %ebp	! line 11
	movl	0(%ebp), %ebx	! line 12
	movl	%eax, 4(%ebp)	! line 12
	movl	%ebx, %eax	! line 12
	addl	$8, %ebp	! line 12
	call	min_caml_print_int	! line 12
	subl	$8, %ebp	! line 12
	movl	4(%ebp), %eax	! line 13
	addl	$8, %ebp	! line 13
	call	min_caml_print_int	! line 13
	subl	$8, %ebp	! line 13
	popl	%ebp
	popl	%edi
	popl	%esi
	popl	%edx
	popl	%ecx
	popl	%ebx
	popl	%eax
	ret
