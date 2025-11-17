	.text
	.global _min_caml_start
	.align 2
fib.9:
	li	s1, 1	! line 2
	blt	s1, s0, bge_else.23	! line 2-3
	ret
bge_else.23:
	subi	s1, s0, 1	! line 3
	sw	s0, 0(sp)	! line 3
	mv	tmp, ra	! line 3
	mv	s0, s1	! line 3
	sw	tmp, 4(sp)	! line 3
	addi	sp, sp, 8	! line 3
	jal	ra, fib.9	! line 3
	subi	sp, sp, 8	! line 3
	lw	tmp, 4(sp)	! line 3
	mv	ra, tmp	! line 3
	lw	s1, 0(sp)	! line 3
	subi	s1, s1, 2	! line 3
	sw	s0, 4(sp)	! line 3
	mv	tmp, ra	! line 3
	mv	s0, s1	! line 3
	sw	tmp, 12(sp)	! line 3
	addi	sp, sp, 16	! line 3
	jal	ra, fib.9	! line 3
	subi	sp, sp, 16	! line 3
	lw	tmp, 12(sp)	! line 3
	mv	ra, tmp	! line 3
	lw	s1, 4(sp)	! line 3
	add	s0, s1, s0	! line 3
	ret
_min_caml_start: # main entry point
	addi sp, sp, -96
	sw ra, 92(sp)
	sw s0, 88(sp)
	sw s1, 84(sp)
	sw s2, 80(sp)
#	main program starts
	li	s0, 10	! line 4
	mv	tmp, ra	! line 4
	sw	tmp, 4(sp)	! line 4
	addi	sp, sp, 8	! line 4
	jal	ra, fib.9	! line 4
	subi	sp, sp, 8	! line 4
	lw	tmp, 4(sp)	! line 4
	mv	ra, tmp	! line 4
#	main program ends
	lw ra, 92(sp)
	lw s0, 88(sp)
	lw s1, 84(sp)
	lw s2, 80(sp)
	addi sp, sp, 96
	ret
