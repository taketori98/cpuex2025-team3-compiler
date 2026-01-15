	.text
	jal	x0, _min_caml_start
	.text
	.global _min_caml_start
	.align 2
convert_num_to_char.154:
	addi	s0, s0, 48	! line 78
	ret
rest.156:
	li	t0, 10	! line 80
	blt	s1, t0, bge_else.300	! line 80-84
	addi	s0, s0, 1	! line 80
	subi	s1, s1, 10	! line 80
	jal	x0, 	rest.156	! line 80
bge_else.300:
	li	t0, 0	! line 82-83
	sw	s1, -4(sp)	! line 82-83
	bne	s2, t0, beq_else.301	! line 82-83
	blt	t0, s0, bge_else.303	! line 83
	jal	x0, bge_cont.304	! line 83
bge_else.303:
	mv	tmp, ra	! line 83
	subi	sp, sp, 8	! line 83
	sw	tmp, 0(sp)	! line 83
	jal	ra, convert_num_to_char.154	! line 83
	lw	tmp, 0(sp)	! line 83
	addi	sp, sp, 8	! line 83
	mv	ra, tmp	! line 83
	print_char s0	! line 83
bge_cont.304:
	jal	x0, beq_cont.302	! line 82-83
beq_else.301:
	mv	tmp, ra	! line 82
	subi	sp, sp, 8	! line 82
	sw	tmp, 0(sp)	! line 82
	jal	ra, convert_num_to_char.154	! line 82
	lw	tmp, 0(sp)	! line 82
	addi	sp, sp, 8	! line 82
	mv	ra, tmp	! line 82
	print_char s0	! line 82
beq_cont.302:
	lw	s0, -4(sp)	! line 84
	mv	tmp, ra	! line 84
	subi	sp, sp, 8	! line 84
	sw	tmp, 0(sp)	! line 84
	jal	ra, convert_num_to_char.154	! line 84
	lw	tmp, 0(sp)	! line 84
	addi	sp, sp, 8	! line 84
	mv	ra, tmp	! line 84
	print_char s0	! line 84
	ret
hundred.160:
	li	t0, 100	! line 87
	blt	s1, t0, bge_else.305	! line 87-90
	li	s2, 1	! line 87
	addi	s0, s0, 1	! line 87
	subi	s1, s1, 100	! line 87
	jal	x0, 	hundred.160	! line 87
bge_else.305:
	li	t0, 0	! line 89
	sw	s2, -4(sp)	! line 89
	sw	s1, -8(sp)	! line 89
	blt	t0, s0, bge_else.306	! line 89
	jal	x0, bge_cont.307	! line 89
bge_else.306:
	mv	tmp, ra	! line 89
	subi	sp, sp, 16	! line 89
	sw	tmp, 0(sp)	! line 89
	jal	ra, convert_num_to_char.154	! line 89
	lw	tmp, 0(sp)	! line 89
	addi	sp, sp, 16	! line 89
	mv	ra, tmp	! line 89
	print_char s0	! line 89
bge_cont.307:
	li	s0, 0	! line 90
	lw	s1, -8(sp)	! line 90
	lw	s2, -4(sp)	! line 90
	jal	x0, 	rest.156	! line 90
print_int.143:
	li	s2, 0	! line 91
	mv	s1, s0	! line 91
	mv	s0, s2	! line 91
	jal	x0, 	hundred.160	! line 91
print_int_many.145:
	li	s1, 0	! line 2
	blt	s0, s1, bge_else.308	! line 2
	sw	s0, -4(sp)	! line 2
	mv	tmp, ra	! line 2
	subi	sp, sp, 8	! line 2
	sw	tmp, 0(sp)	! line 2
	jal	ra, print_int.143	! line 2
	lw	tmp, 0(sp)	! line 2
	addi	sp, sp, 8	! line 2
	mv	ra, tmp	! line 2
	li	s0, 10	! line 2
	print_char s0	! line 2
	lw	s0, -4(sp)	! line 2
	subi	s0, s0, 1	! line 2
	jal	x0, 	print_int_many.145	! line 2
bge_else.308:
	ret
_min_caml_start: # main entry point
	subi sp, sp, 32
	sw ra, 28(sp)
#	main program starts
	li	s0, 999	! line 3
	lmi	s0, 0	! line 3
	mv	tmp, ra	! line 3
	subi	sp, sp, 8	! line 3
	sw	tmp, 0(sp)	! line 3
	jal	ra, print_int_many.145	! line 3
	lw	tmp, 0(sp)	! line 3
	addi	sp, sp, 8	! line 3
	mv	ra, tmp	! line 3
#	main program ends
	lw ra, 28(sp)
	addi sp, sp, 32
	ret
