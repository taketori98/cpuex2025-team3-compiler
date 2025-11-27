	.text
	.globl _min_caml_start
	.align 2
f.5:
	add	r2, r2, r5	! line 2
	blr
Tf3.11:
	li	r5, 1	! line 4
	mr	r29, r5	! line 4
	mr	r5, r2	! line 4
	mr	r2, r29	! line 4
	b	f.5	! line 4
_min_caml_start: # main entry point
	mflr	r0
	stmw	r30, -8(r1)
	stw	r0, 8(r1)
	stwu	r1, -96(r1)
#	main program starts
	li	r2, 2	! line 5
	mflr	r31	! line 5
	stw	r31, 4(r3)	! line 5
	addi	r3, r3, 8	! line 5
	bl	Tf3.11	! line 5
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
