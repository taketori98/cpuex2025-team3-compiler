.data
.balign	8
.text
h.37:
	movl	8(%edi), %edx	! line 0
	movl	4(%edi), %esi	! line 0
	addl	%esi, %eax	! line 7
	subl	%ebx, %edx	! line 7
	movl	min_caml_hp, %ebx	! line 7
	addl	$16, min_caml_hp	! line 7
	movl	%ecx, 8(%ebx)	! line 7
	movl	%edx, 4(%ebx)	! line 7
	movl	%eax, 0(%ebx)	! line 7
	movl	%ebx, %eax	! line 7
	ret
g.31:
	movl	8(%edi), %ebx	! line 0
	movl	4(%edi), %ecx	! line 0
	movl	min_caml_hp, %edi	! line 4-8
	addl	$16, min_caml_hp	! line 4-8
	movl	$h.37, %edx	! line 4-8
	movl	%edx, 0(%edi)	! line 4-8
	movl	%ebx, 8(%edi)	! line 4-8
	movl	%ecx, 4(%edi)	! line 4-8
	movl	%eax, %ebx	! line 8
	addl	$1, %ebx	! line 8
	subl	$1, %eax	! line 8
	movl	$3, %ecx	! line 8
	movl	$4, %edx	! line 8
	movl	min_caml_hp, %esi	! line 8
	addl	$8, min_caml_hp	! line 8
	movl	%edx, 4(%esi)	! line 8
	movl	%ecx, 0(%esi)	! line 8
	movl	%esi, %ecx	! line 8
	movl	%ebx, 0(%ebp)	! line 8
	movl	%eax, %ebx	! line 8
	movl	0(%ebp), %eax	! line 8
	jmp	*(%edi)	! line 8
f.19:
	movl	min_caml_hp, %edi	! line 2-10
	addl	$16, min_caml_hp	! line 2-10
	movl	$g.31, %ebx	! line 2-10
	movl	%ebx, 0(%edi)	! line 2-10
	movl	%edx, 8(%edi)	! line 2-10
	movl	%ecx, 4(%edi)	! line 2-10
	call	*(%edi)	! line 10
	movl	0(%eax), %eax	! line 10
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
	movl	$1, %eax	! line 12
	movl	$2, %ebx	! line 12
	movl	$5, %ecx	! line 12
	movl	$6, %edx	! line 12
	call	f.19	! line 12
	call	min_caml_print_int	! line 12
	popl	%ebp
	popl	%edi
	popl	%esi
	popl	%edx
	popl	%ecx
	popl	%ebx
	popl	%eax
	ret
