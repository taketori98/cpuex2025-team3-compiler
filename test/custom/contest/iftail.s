	.text
	.global _min_caml_start
	.align 2
	jal	x0, _min_caml_start
f.5:
	li	s1, 0	! line 1
	bne	s0, s1, beq_else.14	! line 1
	ret
beq_else.14:
	subi	s0, s0, 1	! line 1
	jal	x0, 	f.5	! line 1
_min_caml_start: # main entry point
	addi sp, sp, -96
	sw ra, 92(sp)
	sw s0, 88(sp)
	sw s1, 84(sp)
	sw s2, 80(sp)
#	main program starts
	li	s0, 5	! line 1
	mv	tmp, ra	! line 1
	sw	tmp, 4(sp)	! line 1
	addi	sp, sp, 8	! line 1
	jal	ra, f.5	! line 1
	subi	sp, sp, 8	! line 1
	lw	tmp, 4(sp)	! line 1
	mv	ra, tmp	! line 1
#	main program ends
	lw ra, 92(sp)
	lw s0, 88(sp)
	lw s1, 84(sp)
	lw s2, 80(sp)
	addi sp, sp, 96
	ret
