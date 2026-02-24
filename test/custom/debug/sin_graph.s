	.text
	jal	%zero, _min_caml_start
min_caml_create_array:
	mv	t2, t0
	mv	t0, hp
create_array_loop:
	bne	t2, x0, create_array_cont
	ret
create_array_cont:
	sw	t1, 0(hp)
	subi	t2, t2, 1
	addi	hp, hp, 4
	j	create_array_loop
min_caml_create_float_array:
	mv	t1, t0
	mv	t0, hp
create_float_array_loop:
	bne	t1, x0, create_float_array_cont
	ret
create_float_array_cont:
	fsw	f0, 0(hp)
	subi	t1, t1, 1
	addi	hp, hp, 4
	j	create_float_array_loop
	.data
	.align 2
l.341:	 # 3.141593
	.word	1078530011
	.align 2
l.336:	 # 0.100000
	.word	1036831949
	.align 2
l.335:	 # 100.000000
	.word	1120403456
	.align 2
l.332:	 # 6.283185
	.word	1086918619
	.align 2
l.327:	 # 1.570796
	.word	1070141403
	.align 2
l.324:	 # 0.785398
	.word	1061752795
	.align 2
l.321:	 # 6.283185
	.word	1086918619
	.align 2
l.318:	 # 0.000000
	.word	0
	.align 2
l.316:	 # 40320.000000
	.word	1193115648
	.align 2
l.314:	 # 720.000000
	.word	1144258560
	.align 2
l.312:	 # 24.000000
	.word	1103101952
	.align 2
l.310:	 # 2.000000
	.word	1073741824
	.align 2
l.309:	 # 1.000000
	.word	1065353216
	.align 2
l.307:	 # 362880.000000
	.word	1219571712
	.align 2
l.305:	 # 5040.000000
	.word	1167949824
	.align 2
l.303:	 # 120.000000
	.word	1123024896
	.align 2
l.301:	 # 6.000000
	.word	1086324736
	.text
	.global _min_caml_start
	.align 2
sin_taylor.120:
	fmul	f1, f0, f0	! block 1
	fmul	f5, f0, f1	! block 1
	fmul	f4, f1, f5	! block 1
	fmul	f3, f1, f4	! block 1
	fmul	f2, f1, f3	! block 1
	la	tmp, l.301	
	flw	f1, 0(tmp)	! block 1
	finv	f1, f1	! block 1
	fmul	f1, f5, f1	! block 1
	fsub	f1, f0, f1	! block 1
	la	tmp, l.303	
	flw	f0, 0(tmp)	! block 1
	finv	f0, f0	! block 1
	fmul	f0, f4, f0	! block 1
	fadd	f1, f1, f0	! block 1
	la	tmp, l.305	
	flw	f0, 0(tmp)	! block 1
	finv	f0, f0	! block 1
	fmul	f0, f3, f0	! block 1
	fsub	f1, f1, f0	! block 1
	la	tmp, l.307	
	flw	f0, 0(tmp)	! block 1
	finv	f0, f0	! block 1
	fmul	f0, f2, f0	! block 1
	fadd	f0, f1, f0	! block 1
	ret
cos_taylor.122:
	fmul	f5, f0, f0	! block 1
	fmul	f4, f5, f5	! block 1
	fmul	f3, f5, f4	! block 1
	fmul	f2, f4, f4	! block 1
	la	tmp, l.309	
	flw	f1, 0(tmp)	! block 1
	la	tmp, l.310	
	flw	f0, 0(tmp)	! block 1
	finv	f0, f0	! block 1
	fmul	f0, f5, f0	! block 1
	fsub	f1, f1, f0	! block 1
	la	tmp, l.312	
	flw	f0, 0(tmp)	! block 1
	finv	f0, f0	! block 1
	fmul	f0, f4, f0	! block 1
	fadd	f1, f0, f1	! block 1
	la	tmp, l.314	
	flw	f0, 0(tmp)	! block 1
	finv	f0, f0	! block 1
	fmul	f0, f3, f0	! block 1
	fsub	f1, f1, f0	! block 1
	la	tmp, l.316	
	flw	f0, 0(tmp)	! block 1
	finv	f0, f0	! block 1
	fmul	f0, f2, f0	! block 1
	fadd	f0, f1, f0	! block 1
	ret
normalize.126:
	la	tmp, l.318	
	flw	f1, 0(tmp)	! block 1
	fless	t1, f1, f0	! block 1
	li	t0, 0	! block 1
	bne	t1, t0, beq_else.516	
	la	tmp, l.321	
	flw	f1, 0(tmp)	! block 2
	fadd	f0, f1, f0	! block 2
	subi	sp, sp, 8	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, normalize.126	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 8	! block 2
	ret
beq_else.516:
	la	tmp, l.321	
	flw	f1, 0(tmp)	! block 3
	fless	t1, f1, f0	! block 3
	li	t0, 0	! block 3
	bne	t1, t0, beq_else.517	
	ret
beq_else.517:
	fsub	f0, f0, f1	! block 5
	subi	sp, sp, 8	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, normalize.126	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 8	! block 5
	ret
sin_reduce_to_pi_quarter.128:
	la	tmp, l.324	
	flw	f1, 0(tmp)	! block 1
	fless	t1, f0, f1	! block 1
	li	t0, 0	! block 1
	bne	t1, t0, beq_else.518	
	la	tmp, l.327	
	flw	f1, 0(tmp)	! block 2
	fsub	f0, f1, f0	! block 2
	subi	sp, sp, 8	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, cos_taylor.122	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 8	! block 2
	ret
beq_else.518:
	subi	sp, sp, 8	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, sin_taylor.120	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 8	! block 3
	ret
sin_reduce_to_pi_half.130:
	flw	f2, 8(t6)	! block 1
	la	tmp, l.327	
	flw	f1, 0(tmp)	! block 1
	fless	t1, f0, f1	! block 1
	li	t0, 0	! block 1
	bne	t1, t0, beq_else.519	
	fsub	f0, f2, f0	! block 2
	subi	sp, sp, 8	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, sin_reduce_to_pi_quarter.128	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 8	! block 2
	ret
beq_else.519:
	subi	sp, sp, 8	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, sin_reduce_to_pi_quarter.128	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 8	! block 3
	ret
sin_reduce_to_pi.132:
	lw	t0, 12(t6)	! block 1
	flw	f1, 8(t6)	! block 1
	fless	t2, f0, f1	! block 1
	li	t1, 0	! block 1
	bne	t2, t1, beq_else.520	
	fsub	f0, f0, f1	! block 2
	mv	t6, t0	! block 2
	subi	sp, sp, 8	! block 2
	sw	ra, 0(sp)	! block 2
	lw	tmp, 0(t6)	! block 2
	jalr	ra, tmp, 0	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 8	! block 2
	fneg	f0, f0	! block 2
	ret
beq_else.520:
	mv	t6, t0	! block 3
	subi	sp, sp, 8	! block 3
	sw	ra, 0(sp)	! block 3
	lw	tmp, 0(t6)	! block 3
	jalr	ra, tmp, 0	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 8	! block 3
	ret
sin.134:
	sw	s2, -4(sp)	! block 1
	lw	s2, 4(t6)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, normalize.126	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	mv	t6, s2	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	lw	s2, -4(sp)	! block 1
	ret
convert_num_to_char.169:
	addi	t0, t0, 48	! block 1
	ret
rest.171:
	sw	s2, -4(sp)	! block 1
	mv	s2, t1	! block 1
	li	t1, 10	! block 1
	blt	s2, t1, bge_else.521	
	addi	t0, t0, 1	! block 2
	subi	t1, s2, 10	! block 2
	subi	sp, sp, 8	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, rest.171	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 8	! block 2
	lw	s2, -4(sp)	! block 2
	ret
bge_else.521:
	li	t1, 0	! block 3
	bne	t2, t1, beq_else.522	
	blt	t1, t0, bge_else.524	
	jal	zero, bge_cont.525	
bge_else.524:
	subi	sp, sp, 8	! block 7
	sw	ra, 0(sp)	! block 7
	jal	ra, convert_num_to_char.169	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 8	! block 7
	print_char	t0	! block 7
bge_cont.525:
	jal	zero, beq_cont.523	
beq_else.522:
	subi	sp, sp, 8	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, convert_num_to_char.169	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 8	! block 5
	print_char	t0	! block 5
beq_cont.523:
	mv	t0, s2	! block 9
	subi	sp, sp, 8	! block 9
	sw	ra, 0(sp)	! block 9
	jal	ra, convert_num_to_char.169	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 8	! block 9
	print_char	t0	! block 9
	lw	s2, -4(sp)	! block 9
	ret
hundred.175:
	sw	s2, -4(sp)	! block 1
	sw	t2, -8(sp)	! block 1
	mv	s2, t1	! block 1
	li	t1, 100	! block 1
	blt	s2, t1, bge_else.526	
	li	t2, 1	! block 2
	addi	t0, t0, 1	! block 2
	subi	t1, s2, 100	! block 2
	subi	sp, sp, 16	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, hundred.175	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 16	! block 2
	lw	s2, -4(sp)	! block 2
	ret
bge_else.526:
	li	t1, 0	! block 3
	blt	t1, t0, bge_else.527	
	jal	zero, bge_cont.528	
bge_else.527:
	subi	sp, sp, 16	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, convert_num_to_char.169	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 16	! block 5
	print_char	t0	! block 5
bge_cont.528:
	li	t0, 0	! block 6
	mv	t1, s2	! block 6
	lw	t2, -8(sp)	! block 6
	subi	sp, sp, 16	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, rest.171	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 16	! block 6
	lw	s2, -4(sp)	! block 6
	ret
print_int.148:
	mv	t1, t0	! block 1
	li	t0, 0	! block 1
	mv	t2, t0	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, hundred.175	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	ret
loop.155:
	fsw	f15, -4(sp)	! block 1
	sw	s2, -8(sp)	! block 1
	fmv	f15, f0	! block 1
	mv	s2, t6	! block 1
	flw	f0, 8(s2)	! block 1
	fsw	f0, -12(sp)	! block 1
	lw	t6, 4(s2)	! block 1
	la	tmp, l.332	
	flw	f0, 0(tmp)	! block 1
	fless	t0, f0, f15	! block 1
	li	t1, 0	! block 1
	bne	t0, t1, beq_else.529	
	fmv	f0, f15	! block 2
	subi	sp, sp, 16	! block 2
	sw	ra, 0(sp)	! block 2
	lw	tmp, 0(t6)	! block 2
	jalr	ra, tmp, 0	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 16	! block 2
	la	tmp, l.309	
	flw	f1, 0(tmp)	! block 2
	fadd	f1, f1, f0	! block 2
	la	tmp, l.335	
	flw	f0, 0(tmp)	! block 2
	fmul	f0, f0, f1	! block 2
	ftoi	t0, f0	! block 2
	subi	sp, sp, 16	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, print_int.148	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 16	! block 2
	li	t0, 10	! block 2
	print_char	t0	! block 2
	flw	f0, -12(sp)	! block 2
	fadd	f0, f0, f15	! block 2
	mv	t6, s2	! block 2
	subi	sp, sp, 16	! block 2
	sw	ra, 0(sp)	! block 2
	lw	tmp, 0(t6)	! block 2
	jalr	ra, tmp, 0	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 16	! block 2
	flw	f15, -4(sp)	! block 2
	lw	s2, -8(sp)	! block 2
	ret
beq_else.529:
	flw	f15, -4(sp)	! block 3
	lw	s2, -8(sp)	! block 3
	ret
test_sin.150:
	lw	t1, 4(t6)	! block 1
	la	tmp, l.336	
	flw	f1, 0(tmp)	! block 1
	mv	t6, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t0, loop.155	
	sw	t0, 0(t6)	! block 1
	fsw	f1, 8(t6)	! block 1
	sw	t1, 4(t6)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	ret
_min_caml_start: # main entry point
	subi sp, sp, 4
	sw ra, 0(sp)
#	main program starts
	la	tmp, l.341	
	flw	f0, 0(tmp)	! block 1
	mv	s0, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	s1, sin_reduce_to_pi_half.130	
	sw	s1, 0(s0)	! block 1
	fsw	f0, 8(s0)	! block 1
	mv	s1, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	s2, sin_reduce_to_pi.132	
	sw	s2, 0(s1)	! block 1
	sw	s0, 12(s1)	! block 1
	fsw	f0, 8(s1)	! block 1
	mv	s0, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	s2, sin.134	
	sw	s2, 0(s0)	! block 1
	sw	s1, 4(s0)	! block 1
	mv	t6, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	s1, test_sin.150	
	sw	s1, 0(t6)	! block 1
	sw	s0, 4(t6)	! block 1
	la	tmp, l.318	
	flw	f0, 0(tmp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	zero, tmp, 0	! block 1
#	main program ends
	lw ra, 0(sp)
	addi sp, sp, 4
	ret
