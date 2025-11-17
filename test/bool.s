	.text
	.global _min_caml_start
	.align 2
f.6:
	li	s2, 0	! line 3-8
	bne	s0, s2, beq_else.18	! line 3-8
	xori	s0, s0, 0	! line 6
	xor	s0, s0, s1	! line 7
	ret
beq_else.18:
	li	s0, 1	! line 4
	sub	s0, s0, s1	! line 4
	ret
_min_caml_start: # main entry point
	addi sp, sp, -96
	sw ra, 92(sp)
	sw s0, 88(sp)
	sw s1, 84(sp)
	sw s2, 80(sp)
#	main program starts
	li	s0, 1	! line 10
	li	s1, 0	! line 10
	mv	tmp, ra	! line 10
	sw	tmp, 4(sp)	! line 10
	addi	sp, sp, 8	! line 10
	jal	ra, f.6	! line 10
	subi	sp, sp, 8	! line 10
	lw	tmp, 4(sp)	! line 10
	mv	ra, tmp	! line 10
#	main program ends
	lw ra, 92(sp)
	lw s0, 88(sp)
	lw s1, 84(sp)
	lw s2, 80(sp)
	addi sp, sp, 96
	ret
