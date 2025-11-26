	.text
	.globl _min_caml_start
	.align 2
Tf1.8:
	addi	r2, r2, 1	! line 1
	blr
_min_caml_start: # main entry point
	mflr	r0
	stmw	r30, -8(r1)
	stw	r0, 8(r1)
	stwu	r1, -96(r1)
#	main program starts
	li	r2, 5	! line 1
	mflr	r31	! line 1
	stw	r31, 4(r3)	! line 1
	addi	r3, r3, 8	! line 1
	bl	Tf1.8	! line 1
	subi	r3, r3, 8	! line 1
	lwz	r31, 4(r3)	! line 1
	mtlr	r31	! line 1
	mflr	r31	! line 1
	stw	r31, 4(r3)	! line 1
	addi	r3, r3, 8	! line 1
	bl	min_caml_print_int	! line 1
	subi	r3, r3, 8	! line 1
	lwz	r31, 4(r3)	! line 1
	mtlr	r31	! line 1
#	main program ends
	lwz	r1, 0(r1)
	lwz	r0, 8(r1)
	mtlr	r0
	lmw	r30, -8(r1)
	blr
