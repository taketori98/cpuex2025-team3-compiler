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
	li	r5, 2	! line 4
	mflr	r31	! line 4
	stw	r31, 4(r3)	! line 4
	addi	r3, r3, 8	! line 4
	bl	f.3	! line 4
	subi	r3, r3, 8	! line 4
	lwz	r31, 4(r3)	! line 4
	mtlr	r31	! line 4
#	main program ends
	lwz	r1, 0(r1)
	lwz	r0, 8(r1)
	mtlr	r0
	lmw	r30, -8(r1)
	blr
