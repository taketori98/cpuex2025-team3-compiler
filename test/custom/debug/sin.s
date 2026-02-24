	.text
	jal	x0, _min_caml_start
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
	fmul	f1, f0, f0	! line 4
	fmul	f2, f0, f1	! line 5
	fmul	f3, f1, f2	! line 6
	fmul	f4, f1, f3	! line 7
	fmul	f1, f1, f4	! line 8
	la	tmp, l.301
	flw	f5, 0(tmp)	! line 9
	finv	f5, f5	! line 9
	fmul	f2, f2, f5	! line 9
	fsub	f0, f0, f2	! line 9
	la	tmp, l.303
	flw	f2, 0(tmp)	! line 9
	finv	f2, f2	! line 9
	fmul	f2, f3, f2	! line 9
	fadd	f0, f0, f2	! line 9
	la	tmp, l.305
	flw	f2, 0(tmp)	! line 9
	finv	f2, f2	! line 9
	fmul	f2, f4, f2	! line 9
	fsub	f0, f0, f2	! line 9
	la	tmp, l.307
	flw	f2, 0(tmp)	! line 9
	finv	f2, f2	! line 9
	fmul	f1, f1, f2	! line 9
	fadd	f0, f0, f1	! line 9
	ret
cos_taylor.122:
	fmul	f0, f0, f0	! line 12
	fmul	f1, f0, f0	! line 13
	fmul	f2, f0, f1	! line 14
	fmul	f3, f1, f1	! line 15
	la	tmp, l.309
	flw	f4, 0(tmp)	! line 16
	la	tmp, l.310
	flw	f5, 0(tmp)	! line 16
	finv	f5, f5	! line 16
	fmul	f0, f0, f5	! line 16
	fsub	f0, f4, f0	! line 16
	la	tmp, l.312
	flw	f4, 0(tmp)	! line 16
	finv	f4, f4	! line 16
	fmul	f1, f1, f4	! line 16
	fadd	f0, f1, f0	! line 16
	la	tmp, l.314
	flw	f1, 0(tmp)	! line 16
	finv	f1, f1	! line 16
	fmul	f1, f2, f1	! line 16
	fsub	f0, f0, f1	! line 16
	la	tmp, l.316
	flw	f1, 0(tmp)	! line 16
	finv	f1, f1	! line 16
	fmul	f1, f3, f1	! line 16
	fadd	f0, f0, f1	! line 16
	ret
normalize.126:
	la	tmp, l.318
	flw	f1, 0(tmp)	! line 28
	fless	t0, f1, f0	! line 28-30
	li	t1, 0	! line 28-30
	bne	t0, t1, beq_else.373	! line 28-30
	la	tmp, l.321
	flw	f1, 0(tmp)	! line 28
	fadd	f0, f1, f0	! line 28
	jal	x0, 	normalize.126	! line 28
beq_else.373:
	la	tmp, l.321
	flw	f1, 0(tmp)	! line 29
	fless	t0, f1, f0	! line 29-30
	li	t1, 0	! line 29-30
	bne	t0, t1, beq_else.374	! line 29-30
	ret
beq_else.374:
	fsub	f0, f0, f1	! line 29
	jal	x0, 	normalize.126	! line 29
sin_reduce_to_pi_quarter.128:
	la	tmp, l.324
	flw	f1, 0(tmp)	! line 33
	fless	t0, f0, f1	! line 33-34
	li	t1, 0	! line 33-34
	bne	t0, t1, beq_else.375	! line 33-34
	la	tmp, l.327
	flw	f1, 0(tmp)	! line 33
	fsub	f0, f1, f0	! line 33
	jal	x0, 	cos_taylor.122	! line 33
beq_else.375:
	jal	x0, 	sin_taylor.120	! line 34
sin_reduce_to_pi_half.130:
	flw	f1, 8(t6)	! line 0
	la	tmp, l.327
	flw	f2, 0(tmp)	! line 37
	fless	t0, f0, f2	! line 37-38
	li	t1, 0	! line 37-38
	bne	t0, t1, beq_else.376	! line 37-38
	fsub	f0, f1, f0	! line 37
	jal	x0, 	sin_reduce_to_pi_quarter.128	! line 37
beq_else.376:
	jal	x0, 	sin_reduce_to_pi_quarter.128	! line 38
sin_reduce_to_pi.132:
	lw	t0, 12(t6)	! line 0
	flw	f1, 8(t6)	! line 0
	fless	t1, f0, f1	! line 41-42
	li	t2, 0	! line 41-42
	bne	t1, t2, beq_else.377	! line 41-42
	fsub	f0, f0, f1	! line 41
	mv	tmp, ra	! line 41
	mv	t6, t0	! line 41
	subi	sp, sp, 8	! line 41
	sw	tmp, 0(sp)	! line 41
	lw	tmp, 0(t6)	! line 41
	jalr	ra, tmp, 0	! line 41
	lw	tmp, 0(sp)	! line 41
	addi	sp, sp, 8	! line 41
	mv	ra, tmp	! line 41
	fneg	f0, f0	! line 41
	ret
beq_else.377:
	mv	t6, t0	! line 42
	lw	tmp, 0(t6)	! line 42
	jalr	x0, tmp, 0	! line 42
sin.134:
	lw	t0, 4(t6)	! line 0
	sw	t0, -4(sp)	! line 45
	mv	tmp, ra	! line 45
	subi	sp, sp, 8	! line 45
	sw	tmp, 0(sp)	! line 45
	jal	ra, normalize.126	! line 45
	lw	tmp, 0(sp)	! line 45
	addi	sp, sp, 8	! line 45
	mv	ra, tmp	! line 45
	lw	t6, -4(sp)	! line 46
	lw	tmp, 0(t6)	! line 46
	jalr	x0, tmp, 0	! line 46
convert_num_to_char.169:
	addi	t0, t0, 48	! line 78
	ret
rest.171:
	li	t3, 10	! line 80
	blt	t1, t3, bge_else.378	! line 80-84
	addi	t0, t0, 1	! line 80
	subi	t1, t1, 10	! line 80
	jal	x0, 	rest.171	! line 80
bge_else.378:
	li	t3, 0	! line 82-83
	sw	t1, -4(sp)	! line 82-83
	bne	t2, t3, beq_else.379	! line 82-83
	blt	t3, t0, bge_else.381	! line 83
	jal	x0, bge_cont.382	! line 83
bge_else.381:
	mv	tmp, ra	! line 83
	subi	sp, sp, 8	! line 83
	sw	tmp, 0(sp)	! line 83
	jal	ra, convert_num_to_char.169	! line 83
	lw	tmp, 0(sp)	! line 83
	addi	sp, sp, 8	! line 83
	mv	ra, tmp	! line 83
	print_char t0	! line 83
bge_cont.382:
	jal	x0, beq_cont.380	! line 82-83
beq_else.379:
	mv	tmp, ra	! line 82
	subi	sp, sp, 8	! line 82
	sw	tmp, 0(sp)	! line 82
	jal	ra, convert_num_to_char.169	! line 82
	lw	tmp, 0(sp)	! line 82
	addi	sp, sp, 8	! line 82
	mv	ra, tmp	! line 82
	print_char t0	! line 82
beq_cont.380:
	lw	t0, -4(sp)	! line 84
	mv	tmp, ra	! line 84
	subi	sp, sp, 8	! line 84
	sw	tmp, 0(sp)	! line 84
	jal	ra, convert_num_to_char.169	! line 84
	lw	tmp, 0(sp)	! line 84
	addi	sp, sp, 8	! line 84
	mv	ra, tmp	! line 84
	print_char t0	! line 84
	ret
hundred.175:
	li	t3, 100	! line 87
	blt	t1, t3, bge_else.383	! line 87-90
	li	t2, 1	! line 87
	addi	t0, t0, 1	! line 87
	subi	t1, t1, 100	! line 87
	jal	x0, 	hundred.175	! line 87
bge_else.383:
	li	t3, 0	! line 89
	sw	t2, -4(sp)	! line 89
	sw	t1, -8(sp)	! line 89
	blt	t3, t0, bge_else.384	! line 89
	jal	x0, bge_cont.385	! line 89
bge_else.384:
	mv	tmp, ra	! line 89
	subi	sp, sp, 16	! line 89
	sw	tmp, 0(sp)	! line 89
	jal	ra, convert_num_to_char.169	! line 89
	lw	tmp, 0(sp)	! line 89
	addi	sp, sp, 16	! line 89
	mv	ra, tmp	! line 89
	print_char t0	! line 89
bge_cont.385:
	li	t0, 0	! line 90
	lw	t1, -8(sp)	! line 90
	lw	t2, -4(sp)	! line 90
	jal	x0, 	rest.171	! line 90
print_int.148:
	li	t2, 0	! line 91
	mv	t1, t0	! line 91
	mv	t0, t2	! line 91
	jal	x0, 	hundred.175	! line 91
loop.155:
	flw	f1, 8(t6)	! line 0
	lw	t0, 4(t6)	! line 0
	la	tmp, l.332
	flw	f2, 0(tmp)	! line 6
	fless	t1, f2, f0	! line 6-11
	li	t2, 0	! line 6-11
	bne	t1, t2, beq_else.386	! line 6-11
	sw	t6, -4(sp)	! line 8
	fsw	f0, -8(sp)	! line 8
	fsw	f1, -12(sp)	! line 8
	mv	tmp, ra	! line 8
	mv	t6, t0	! line 8
	subi	sp, sp, 16	! line 8
	sw	tmp, 0(sp)	! line 8
	lw	tmp, 0(t6)	! line 8
	jalr	ra, tmp, 0	! line 8
	lw	tmp, 0(sp)	! line 8
	addi	sp, sp, 16	! line 8
	mv	ra, tmp	! line 8
	la	tmp, l.309
	flw	f1, 0(tmp)	! line 9
	fadd	f0, f1, f0	! line 9
	la	tmp, l.335
	flw	f1, 0(tmp)	! line 9
	fmul	f0, f1, f0	! line 9
	ftoi	t0, f0	! line 9
	mv	tmp, ra	! line 9
	subi	sp, sp, 16	! line 9
	sw	tmp, 0(sp)	! line 9
	jal	ra, print_int.148	! line 9
	lw	tmp, 0(sp)	! line 9
	addi	sp, sp, 16	! line 9
	mv	ra, tmp	! line 9
	li	t0, 10	! line 10
	print_char t0	! line 10
	flw	f0, -8(sp)	! line 11
	flw	f1, -12(sp)	! line 11
	fadd	f0, f1, f0	! line 11
	lw	t6, -4(sp)	! line 11
	lw	tmp, 0(t6)	! line 11
	jalr	x0, tmp, 0	! line 11
beq_else.386:
	ret
test_sin.150:
	lw	t0, 4(t6)	! line 0
	la	tmp, l.336
	flw	f1, 0(tmp)	! line 4
	mv	t6, hp	! line 5-13
	addi	hp, hp, 16	! line 5-13
	la	t1, loop.155
	sw	t1, 0(t6)	! line 5-13
	fsw	f1, 8(t6)	! line 5-13
	sw	t0, 4(t6)	! line 5-13
	lw	tmp, 0(t6)	! line 13
	jalr	x0, tmp, 0	! line 13
_min_caml_start: # main entry point
	subi sp, sp, 32
	sw ra, 28(sp)
#	main program starts
	la	tmp, l.341
	flw	f0, 0(tmp)	! line 2
	mv	t0, hp	! line 3-92
	addi	hp, hp, 16	! line 3-92
	la	t1, sin_reduce_to_pi_half.130
	sw	t1, 0(t0)	! line 3-92
	fsw	f0, 8(t0)	! line 3-92
	mv	t1, hp	! line 40-92
	addi	hp, hp, 16	! line 40-92
	la	t2, sin_reduce_to_pi.132
	sw	t2, 0(t1)	! line 40-92
	sw	t0, 12(t1)	! line 40-92
	fsw	f0, 8(t1)	! line 40-92
	mv	t0, hp	! line 44-92
	addi	hp, hp, 8	! line 44-92
	la	t2, sin.134
	sw	t2, 0(t0)	! line 44-92
	sw	t1, 4(t0)	! line 44-92
	mv	t6, hp	! line 48-92
	addi	hp, hp, 8	! line 48-92
	la	t1, test_sin.150
	sw	t1, 0(t6)	! line 48-92
	sw	t0, 4(t6)	! line 48-92
	la	tmp, l.318
	flw	f0, 0(tmp)	! line 14
	mv	tmp, ra	! line 14
	subi	sp, sp, 8	! line 14
	sw	tmp, 0(sp)	! line 14
	lw	tmp, 0(t6)	! line 14
	jalr	ra, tmp, 0	! line 14
	lw	tmp, 0(sp)	! line 14
	addi	sp, sp, 8	! line 14
	mv	ra, tmp	! line 14
#	main program ends
	lw ra, 28(sp)
	addi sp, sp, 32
	ret
