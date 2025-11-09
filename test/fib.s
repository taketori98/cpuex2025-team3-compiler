	.text
	.global _min_caml_start
	.align 2
fib.10:
	li	x6, 1	! line 2
	bgt	x5, x6, ble_else.24	! line 2-3
	ret
ble_else.24:
	subi	x6, x5, 1	! line 3
	sw	x5, 0(x2)	! line 3
	mv	x4, x1	! line 3
	mv	x5, x6	! line 3
	sw	x4, 4(x2)	! line 3
	addi	x2, x2, 8	! line 3
	jal	x1, fib.10	! line 3
	subi	x2, x2, 8	! line 3
	lw	x4, 4(x2)	! line 3
	mv	x1, x4	! line 3
	lw	x6, 0(x2)	! line 3
	subi	x6, x6, 2	! line 3
	sw	x5, 4(x2)	! line 3
	mv	x4, x1	! line 3
	mv	x5, x6	! line 3
	sw	x4, 12(x2)	! line 3
	addi	x2, x2, 16	! line 3
	jal	x1, fib.10	! line 3
	subi	x2, x2, 16	! line 3
	lw	x4, 12(x2)	! line 3
	mv	x1, x4	! line 3
	lw	x6, 4(x2)	! line 3
	add	x5, x6, x5	! line 3
	ret
_min_caml_start: # main entry point
	addi sp, sp, -96
	sw x1, 92(sp)
	sw x5, 88(sp)
	sw x6, 84(sp)
	sw x7, 80(sp)
#	main program starts
	li	x5, 30	! line 4
	mv	x4, x1	! line 4
	sw	x4, 4(x2)	! line 4
	addi	x2, x2, 8	! line 4
	jal	x1, fib.10	! line 4
	subi	x2, x2, 8	! line 4
	lw	x4, 4(x2)	! line 4
	mv	x1, x4	! line 4
	mv	x4, x1	! line 4
	sw	x4, 4(x2)	! line 4
	addi	x2, x2, 8	! line 4
	jal	x1, min_caml_print_int	! line 4
	subi	x2, x2, 8	! line 4
	lw	x4, 4(x2)	! line 4
	mv	x1, x4	! line 4
#	main program ends
	lw x1, 92(sp)
	lw x5, 88(sp)
	lw x6, 84(sp)
	lw x7, 80(sp)
	addi sp, sp, 96
	ret
