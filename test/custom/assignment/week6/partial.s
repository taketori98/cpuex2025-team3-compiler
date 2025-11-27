	.text
	.globl _min_caml_start
	.align 2
f.17:
	add	r2, r2, r5	! line 5
	blr
Tf10.24:
	lwz	r5, 4(r30)	! line 0
	mr	r29, r5	! line 6
	mr	r5, r2	! line 6
	mr	r2, r29	! line 6
	b	f.17	! line 6
_min_caml_start: # main entry point
	mflr	r0
	stmw	r30, -8(r1)
	stw	r0, 8(r1)
	stwu	r1, -96(r1)
#	main program starts
	li	r2, 2	! line 1
	li	r5, 1	! line 1
	mflr	r31	! line 1
	stw	r31, 4(r3)	! line 1
	addi	r3, r3, 8	! line 1
	bl	min_caml_create_array	! line 1
	subi	r3, r3, 8	! line 1
	lwz	r31, 4(r3)	! line 1
	mtlr	r31	! line 1
	li	r5, 3	! line 2
	stw	r5, 4(r2)	! line 2
	lwz	r5, 0(r2)	! line 3
	lwz	r2, 4(r2)	! line 4
	mr	r30, r4	! line 5-8
	addi	r4, r4, 8	! line 5-8
	lis	r6, ha16(Tf10.24)
	addi	r6, r6, lo16(Tf10.24)
	stw	r6, 0(r30)	! line 5-8
	stw	r5, 4(r30)	! line 5-8
	mflr	r31	! line 7
	stw	r31, 4(r3)	! line 7
	addi	r3, r3, 8	! line 7
	lwz	r31, 0(r30)	! line 7
	mtctr	r31	! line 7
	bctrl	! line 7
	subi	r3, r3, 8	! line 7
	lwz	r31, 4(r3)	! line 7
	mtlr	r31	! line 7
	mflr	r31	! line 7
	stw	r31, 4(r3)	! line 7
	addi	r3, r3, 8	! line 7
	bl	min_caml_print_int	! line 7
	subi	r3, r3, 8	! line 7
	lwz	r31, 4(r3)	! line 7
	mtlr	r31	! line 7
	mflr	r31	! line 8
	stw	r31, 4(r3)	! line 8
	addi	r3, r3, 8	! line 8
	bl	min_caml_print_newline	! line 8
	subi	r3, r3, 8	! line 8
	lwz	r31, 4(r3)	! line 8
	mtlr	r31	! line 8
#	main program ends
	lwz	r1, 0(r1)
	lwz	r0, 8(r1)
	mtlr	r0
	lmw	r30, -8(r1)
	blr
