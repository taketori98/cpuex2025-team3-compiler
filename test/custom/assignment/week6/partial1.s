	.text
	.globl _min_caml_start
	.align 2
f.3:
	add	r2, r2, r5	! line 2
	blr
_min_caml_start: # main entry point
	mflr	r0
	stmw	r30, -8(r1)
	stw	r0, 8(r1)
	stwu	r1, -96(r1)
#	main program starts
	li	r2, 1	! line 4
	mflr	r31	! line 4
	stw	r31, 4(r3)	! line 4
	addi	r3, r3, 8	! line 4
	bl	f.3	! line 4
	subi	r3, r3, 8	! line 4
	lwz	r31, 4(r3)	! line 4
	mr	r30, r2	! line 4
	mtlr	r31	! line 4
	li	r2, 2	! line 5
	mflr	r31	! line 5
	stw	r31, 4(r3)	! line 5
	addi	r3, r3, 8	! line 5
	lwz	r31, 0(r30)	! line 5
	mtctr	r31	! line 5
	bctrl	! line 5
	subi	r3, r3, 8	! line 5
	lwz	r31, 4(r3)	! line 5
	mtlr	r31	! line 5
	mflr	r31	! line 6
	stw	r31, 4(r3)	! line 6
	addi	r3, r3, 8	! line 6
	bl	min_caml_print_int	! line 6
	subi	r3, r3, 8	! line 6
	lwz	r31, 4(r3)	! line 6
	mtlr	r31	! line 6
#	main program ends
	lwz	r1, 0(r1)
	lwz	r0, 8(r1)
	mtlr	r0
	lmw	r30, -8(r1)
	blr
