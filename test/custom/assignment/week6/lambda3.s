	.text
	.globl _min_caml_start
	.align 2
Tf2.13:
	lwz	r5, 4(r30)	! line 0
	add	r2, r5, r2	! line 2
	blr
f.6:
	stw	r2, 0(r3)	! line 2
	mflr	r31	! line 2
	stw	r31, 4(r3)	! line 2
	addi	r3, r3, 8	! line 2
	bl	min_caml_print_int	! line 2
	subi	r3, r3, 8	! line 2
	lwz	r31, 4(r3)	! line 2
	mtlr	r31	! line 2
	mr	r2, r4	! line 2
	addi	r4, r4, 8	! line 2
	lis	r5, ha16(Tf2.13)
	addi	r5, r5, lo16(Tf2.13)
	stw	r5, 0(r2)	! line 2
	lwz	r5, 0(r3)	! line 2
	stw	r5, 4(r2)	! line 2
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
	bl	f.6	! line 4
	subi	r3, r3, 8	! line 4
	lwz	r31, 4(r3)	! line 4
	mr	r30, r2	! line 4
	mtlr	r31	! line 4
	li	r2, 2	! line 4
	mflr	r31	! line 4
	stw	r31, 4(r3)	! line 4
	addi	r3, r3, 8	! line 4
	lwz	r31, 0(r30)	! line 4
	mtctr	r31	! line 4
	bctrl	! line 4
	subi	r3, r3, 8	! line 4
	lwz	r31, 4(r3)	! line 4
	mtlr	r31	! line 4
#	main program ends
	lwz	r1, 0(r1)
	lwz	r0, 8(r1)
	mtlr	r0
	lmw	r30, -8(r1)
	blr
