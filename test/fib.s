	.text
	.globl _min_caml_start
	.align 2
fib.10:
	cmpwi	cr7, r2, 1	! line 2-3
	bgt	cr7, ble_else.24	! line 2-3
	blr
ble_else.24:
	subi	r5, r2, 1	! line 3
	stw	r2, 0(r3)	! line 3
	mflr	r31	! line 3
	mr	r2, r5	! line 3
	stw	r31, 4(r3)	! line 3
	addi	r3, r3, 8	! line 3
	bl	fib.10	! line 3
	subi	r3, r3, 8	! line 3
	lwz	r31, 4(r3)	! line 3
	mtlr	r31	! line 3
	lwz	r5, 0(r3)	! line 3
	subi	r5, r5, 2	! line 3
	stw	r2, 4(r3)	! line 3
	mflr	r31	! line 3
	mr	r2, r5	! line 3
	stw	r31, 12(r3)	! line 3
	addi	r3, r3, 16	! line 3
	bl	fib.10	! line 3
	subi	r3, r3, 16	! line 3
	lwz	r31, 12(r3)	! line 3
	mtlr	r31	! line 3
	lwz	r5, 4(r3)	! line 3
	add	r2, r5, r2	! line 3
	blr
_min_caml_start: # main entry point
	mflr	r0
	stmw	r30, -8(r1)
	stw	r0, 8(r1)
	stwu	r1, -96(r1)
#	main program starts
	li	r2, 30	! line 4
	mflr	r31	! line 4
	stw	r31, 4(r3)	! line 4
	addi	r3, r3, 8	! line 4
	bl	fib.10	! line 4
	subi	r3, r3, 8	! line 4
	lwz	r31, 4(r3)	! line 4
	mtlr	r31	! line 4
	mflr	r31	! line 4
	stw	r31, 4(r3)	! line 4
	addi	r3, r3, 8	! line 4
	bl	min_caml_print_int	! line 4
	subi	r3, r3, 8	! line 4
	lwz	r31, 4(r3)	! line 4
	mtlr	r31	! line 4
#	main program ends
	lwz	r1, 0(r1)
	lwz	r0, 8(r1)
	mtlr	r0
	lmw	r30, -8(r1)
	blr
