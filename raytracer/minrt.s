	.text
	jal	x0, _min_caml_start
min_caml_create_array:
	mv	s2, s0
	mv	s0, hp
create_array_loop:
	bne	s2, x0, create_array_cont
	ret
create_array_cont:
	sw	s1, 0(hp)
	subi	s2, s2, 1
	addi	hp, hp, 4
	j	create_array_loop
min_caml_create_float_array:
	mv	s1, s0
	mv	s0, hp
create_float_array_loop:
	bne	s1, x0, create_float_array_cont
	ret
create_float_array_cont:
	fsw	f0, 0(hp)
	subi	s1, s1, 1
	addi	hp, hp, 4
	j	create_float_array_loop
	.data
	.align 2
l.8848:	 # 3.141593
	.word	1078530011
	.align 2
l.8844:	 # 128.000000
	.word	1124073472
	.align 2
l.8805:	 # 0.900000
	.word	1063675494
	.align 2
l.8804:	 # 0.200000
	.word	1045220557
	.align 2
l.8693:	 # 150.000000
	.word	1125515264
	.align 2
l.8690:	 # -150.000000
	.word	-1021968384
	.align 2
l.8672:	 # 0.100000
	.word	1036831949
	.align 2
l.8668:	 # -2.000000
	.word	-1073741824
	.align 2
l.8666:	 # 0.003906
	.word	998244352
	.align 2
l.8641:	 # 20.000000
	.word	1101004800
	.align 2
l.8640:	 # 0.050000
	.word	1028443341
	.align 2
l.8635:	 # 0.250000
	.word	1048576000
	.align 2
l.8630:	 # 10.000000
	.word	1092616192
	.align 2
l.8623:	 # 0.300000
	.word	1050253722
	.align 2
l.8622:	 # 255.000000
	.word	1132396544
	.align 2
l.8621:	 # 0.500000
	.word	1056964608
	.align 2
l.8620:	 # 0.150000
	.word	1041865114
	.align 2
l.8613:	 # 3.141593
	.word	1078530011
	.align 2
l.8612:	 # 30.000000
	.word	1106247680
	.align 2
l.8610:	 # 15.000000
	.word	1097859072
	.align 2
l.8609:	 # 0.000100
	.word	953267991
	.align 2
l.8535:	 # 100000000.000000
	.word	1287568416
	.align 2
l.8531:	 # 1000000000.000000
	.word	1315859240
	.align 2
l.8511:	 # -0.100000
	.word	-1110651699
	.align 2
l.8498:	 # 0.010000
	.word	1008981770
	.align 2
l.8497:	 # -0.200000
	.word	-1102263091
	.align 2
l.8206:	 # -200.000000
	.word	-1018691584
	.align 2
l.8204:	 # 200.000000
	.word	1128792064
	.align 2
l.8203:	 # 0.017453
	.word	1016003125
	.align 2
l.8131:	 # -1.000000
	.word	-1082130432
	.align 2
l.8124:	 # 0.437500
	.word	1054867456
	.align 2
l.8121:	 # 2.437500
	.word	1075576832
	.align 2
l.8110:	 # 1.570796
	.word	1070141403
	.align 2
l.8107:	 # 0.785398
	.word	1061752795
	.align 2
l.8104:	 # 6.283185
	.word	1086918619
	.align 2
l.8101:	 # 0.000000
	.word	0
	.align 2
l.8099:	 # 9.000000
	.word	1091567616
	.align 2
l.8097:	 # 7.000000
	.word	1088421888
	.align 2
l.8095:	 # 5.000000
	.word	1084227584
	.align 2
l.8093:	 # 3.000000
	.word	1077936128
	.align 2
l.8091:	 # 40320.000000
	.word	1193115648
	.align 2
l.8089:	 # 720.000000
	.word	1144258560
	.align 2
l.8087:	 # 24.000000
	.word	1103101952
	.align 2
l.8085:	 # 2.000000
	.word	1073741824
	.align 2
l.8084:	 # 1.000000
	.word	1065353216
	.align 2
l.8082:	 # 362880.000000
	.word	1219571712
	.align 2
l.8080:	 # 5040.000000
	.word	1167949824
	.align 2
l.8078:	 # 120.000000
	.word	1123024896
	.align 2
l.8076:	 # 6.000000
	.word	1086324736
	.text
	.global _min_caml_start
	.align 2
sin_taylor.2478:
	fmul	f1, f0, f0	! line 4
	fmul	f2, f0, f1	! line 5
	fmul	f3, f1, f2	! line 6
	fmul	f4, f1, f3	! line 7
	fmul	f1, f1, f4	! line 8
	la	tmp, l.8076
	flw	f5, 0(tmp)	! line 9
	finv	f5, f5	! line 9
	fmul	f2, f2, f5	! line 9
	fsub	f0, f0, f2	! line 9
	la	tmp, l.8078
	flw	f2, 0(tmp)	! line 9
	finv	f2, f2	! line 9
	fmul	f2, f3, f2	! line 9
	fadd	f0, f0, f2	! line 9
	la	tmp, l.8080
	flw	f2, 0(tmp)	! line 9
	finv	f2, f2	! line 9
	fmul	f2, f4, f2	! line 9
	fsub	f0, f0, f2	! line 9
	la	tmp, l.8082
	flw	f2, 0(tmp)	! line 9
	finv	f2, f2	! line 9
	fmul	f1, f1, f2	! line 9
	fadd	f0, f0, f1	! line 9
	ret
cos_taylor.2480:
	fmul	f0, f0, f0	! line 12
	fmul	f1, f0, f0	! line 13
	fmul	f2, f0, f1	! line 14
	fmul	f3, f1, f1	! line 15
	la	tmp, l.8084
	flw	f4, 0(tmp)	! line 16
	la	tmp, l.8085
	flw	f5, 0(tmp)	! line 16
	finv	f5, f5	! line 16
	fmul	f0, f0, f5	! line 16
	fsub	f0, f4, f0	! line 16
	la	tmp, l.8087
	flw	f4, 0(tmp)	! line 16
	finv	f4, f4	! line 16
	fmul	f1, f1, f4	! line 16
	fadd	f0, f0, f1	! line 16
	la	tmp, l.8089
	flw	f1, 0(tmp)	! line 16
	finv	f1, f1	! line 16
	fmul	f1, f2, f1	! line 16
	fsub	f0, f0, f1	! line 16
	la	tmp, l.8091
	flw	f1, 0(tmp)	! line 16
	finv	f1, f1	! line 16
	fmul	f1, f3, f1	! line 16
	fadd	f0, f0, f1	! line 16
	ret
atan_taylor.2482:
	fmul	f1, f0, f0	! line 19
	fmul	f2, f0, f1	! line 20
	fmul	f3, f1, f2	! line 21
	fmul	f4, f1, f3	! line 22
	fmul	f1, f1, f4	! line 23
	la	tmp, l.8093
	flw	f5, 0(tmp)	! line 24
	finv	f5, f5	! line 24
	fmul	f2, f2, f5	! line 24
	fsub	f0, f0, f2	! line 24
	la	tmp, l.8095
	flw	f2, 0(tmp)	! line 24
	finv	f2, f2	! line 24
	fmul	f2, f3, f2	! line 24
	fadd	f0, f0, f2	! line 24
	la	tmp, l.8097
	flw	f2, 0(tmp)	! line 24
	finv	f2, f2	! line 24
	fmul	f2, f4, f2	! line 24
	fsub	f0, f0, f2	! line 24
	la	tmp, l.8099
	flw	f2, 0(tmp)	! line 24
	finv	f2, f2	! line 24
	fmul	f1, f1, f2	! line 24
	fadd	f0, f0, f1	! line 24
	ret
normalize.2484:
	la	tmp, l.8101
	flw	f1, 0(tmp)	! line 28
	fless	s0, f1, f0	! line 28-30
	li	s1, 0	! line 28-30
	bne	s0, s1, beq_else.10316	! line 28-30
	la	tmp, l.8104
	flw	f1, 0(tmp)	! line 28
	fadd	f0, f1, f0	! line 28
	jal	x0, 	normalize.2484	! line 28
beq_else.10316:
	la	tmp, l.8104
	flw	f1, 0(tmp)	! line 29
	fless	s0, f1, f0	! line 29-30
	li	s1, 0	! line 29-30
	bne	s0, s1, beq_else.10317	! line 29-30
	ret
beq_else.10317:
	fsub	f0, f0, f1	! line 29
	jal	x0, 	normalize.2484	! line 29
sin_reduce_to_pi_quarter.2486:
	la	tmp, l.8107
	flw	f1, 0(tmp)	! line 33
	fless	s0, f0, f1	! line 33-34
	li	s1, 0	! line 33-34
	bne	s0, s1, beq_else.10318	! line 33-34
	la	tmp, l.8110
	flw	f1, 0(tmp)	! line 33
	fsub	f0, f1, f0	! line 33
	jal	x0, 	cos_taylor.2480	! line 33
beq_else.10318:
	jal	x0, 	sin_taylor.2478	! line 34
sin_reduce_to_pi_half.2488:
	flw	f1, 8(t6)	! line 0
	la	tmp, l.8110
	flw	f2, 0(tmp)	! line 37
	fless	s0, f0, f2	! line 37-38
	li	s1, 0	! line 37-38
	bne	s0, s1, beq_else.10319	! line 37-38
	fsub	f0, f1, f0	! line 37
	jal	x0, 	sin_reduce_to_pi_quarter.2486	! line 37
beq_else.10319:
	jal	x0, 	sin_reduce_to_pi_quarter.2486	! line 38
sin_reduce_to_pi.2490:
	lw	s0, 12(t6)	! line 0
	flw	f1, 8(t6)	! line 0
	fless	s1, f0, f1	! line 41-42
	li	s2, 0	! line 41-42
	bne	s1, s2, beq_else.10320	! line 41-42
	fsub	f0, f0, f1	! line 41
	mv	tmp, ra	! line 41
	mv	t6, s0	! line 41
	subi	sp, sp, 8	! line 41
	sw	tmp, 0(sp)	! line 41
	lw	tmp, 0(t6)	! line 41
	jalr	ra, tmp, 0	! line 41
	lw	tmp, 0(sp)	! line 41
	addi	sp, sp, 8	! line 41
	mv	ra, tmp	! line 41
	fneg	f0, f0	! line 41
	ret
beq_else.10320:
	mv	t6, s0	! line 42
	lw	t5, 0(t6)	! line 42
	jalr	x0, t5, 0	! line 42
cos_reduce_to_pi_quarter.2494:
	la	tmp, l.8107
	flw	f1, 0(tmp)	! line 49
	fless	s0, f0, f1	! line 49-50
	li	s1, 0	! line 49-50
	bne	s0, s1, beq_else.10321	! line 49-50
	la	tmp, l.8110
	flw	f1, 0(tmp)	! line 49
	fsub	f0, f1, f0	! line 49
	jal	x0, 	sin_taylor.2478	! line 49
beq_else.10321:
	jal	x0, 	cos_taylor.2480	! line 50
cos_reduce_to_pi_half.2496:
	flw	f1, 8(t6)	! line 0
	la	tmp, l.8110
	flw	f2, 0(tmp)	! line 53
	fless	s0, f0, f2	! line 53-54
	li	s1, 0	! line 53-54
	bne	s0, s1, beq_else.10322	! line 53-54
	fsub	f0, f1, f0	! line 53
	mv	tmp, ra	! line 53
	subi	sp, sp, 8	! line 53
	sw	tmp, 0(sp)	! line 53
	jal	ra, cos_reduce_to_pi_quarter.2494	! line 53
	lw	tmp, 0(sp)	! line 53
	addi	sp, sp, 8	! line 53
	mv	ra, tmp	! line 53
	fneg	f0, f0	! line 53
	ret
beq_else.10322:
	jal	x0, 	cos_reduce_to_pi_quarter.2494	! line 54
cos_reduce_to_pi.2498:
	flw	f1, 8(t6)	! line 0
	lw	t6, 4(t6)	! line 0
	fless	s0, f0, f1	! line 57-58
	li	s1, 0	! line 57-58
	bne	s0, s1, beq_else.10323	! line 57-58
	fsub	f0, f0, f1	! line 57
	mv	tmp, ra	! line 57
	subi	sp, sp, 8	! line 57
	sw	tmp, 0(sp)	! line 57
	lw	tmp, 0(t6)	! line 57
	jalr	ra, tmp, 0	! line 57
	lw	tmp, 0(sp)	! line 57
	addi	sp, sp, 8	! line 57
	mv	ra, tmp	! line 57
	fneg	f0, f0	! line 57
	ret
beq_else.10323:
	lw	t5, 0(t6)	! line 58
	jalr	x0, t5, 0	! line 58
atan_reduce.2502:
	la	tmp, l.8121
	flw	f1, 0(tmp)	! line 65
	fless	s0, f0, f1	! line 65-67
	li	s1, 0	! line 65-67
	bne	s0, s1, beq_else.10324	! line 65-67
	la	tmp, l.8110
	flw	f1, 0(tmp)	! line 65
	la	tmp, l.8084
	flw	f2, 0(tmp)	! line 65
	finv	f0, f0	! line 65
	fmul	f0, f2, f0	! line 65
	fsw	f1, -4(sp)	! line 65
	mv	tmp, ra	! line 65
	subi	sp, sp, 8	! line 65
	sw	tmp, 0(sp)	! line 65
	jal	ra, atan_taylor.2482	! line 65
	lw	tmp, 0(sp)	! line 65
	addi	sp, sp, 8	! line 65
	mv	ra, tmp	! line 65
	flw	f1, -4(sp)	! line 65
	fsub	f0, f1, f0	! line 65
	ret
beq_else.10324:
	la	tmp, l.8124
	flw	f1, 0(tmp)	! line 66
	fless	s0, f0, f1	! line 66-67
	li	s1, 0	! line 66-67
	bne	s0, s1, beq_else.10325	! line 66-67
	la	tmp, l.8107
	flw	f1, 0(tmp)	! line 66
	la	tmp, l.8084
	flw	f2, 0(tmp)	! line 66
	fsub	f3, f0, f2	! line 66
	fadd	f0, f2, f0	! line 66
	finv	f0, f0	! line 66
	fmul	f0, f3, f0	! line 66
	fsw	f1, -8(sp)	! line 66
	mv	tmp, ra	! line 66
	subi	sp, sp, 16	! line 66
	sw	tmp, 0(sp)	! line 66
	jal	ra, atan_taylor.2482	! line 66
	lw	tmp, 0(sp)	! line 66
	addi	sp, sp, 16	! line 66
	mv	ra, tmp	! line 66
	flw	f1, -8(sp)	! line 66
	fadd	f0, f1, f0	! line 66
	ret
beq_else.10325:
	jal	x0, 	atan_taylor.2482	! line 67
atan.2504:
	la	tmp, l.8101
	flw	f1, 0(tmp)	! line 70
	fless	s0, f1, f0	! line 70-71
	li	s1, 0	! line 70-71
	bne	s0, s1, beq_else.10326	! line 70-71
	fneg	f0, f0	! line 70
	mv	tmp, ra	! line 70
	subi	sp, sp, 8	! line 70
	sw	tmp, 0(sp)	! line 70
	jal	ra, atan_reduce.2502	! line 70
	lw	tmp, 0(sp)	! line 70
	addi	sp, sp, 8	! line 70
	mv	ra, tmp	! line 70
	fneg	f0, f0	! line 70
	ret
beq_else.10326:
	jal	x0, 	atan_reduce.2502	! line 71
rest.6008:
	li	t0, 10	! line 80
	blt	s1, t0, bge_else.10327	! line 80-84
	addi	s0, s0, 1	! line 80
	subi	s1, s1, 10	! line 80
	jal	x0, 	rest.6008	! line 80
bge_else.10327:
	li	t0, 0	! line 82-83
	bne	s2, t0, beq_else.10328	! line 82-83
	blt	t0, s0, bge_else.10330	! line 83
	jal	x0, bge_cont.10331	! line 83
bge_else.10330:
	addi	s0, s0, 48	! line 83
	print_char s0	! line 83
bge_cont.10331:
	jal	x0, beq_cont.10329	! line 82-83
beq_else.10328:
	addi	s0, s0, 48	! line 82
	print_char s0	! line 82
beq_cont.10329:
	addi	s0, s1, 48	! line 84
	print_char s0	! line 84
	ret
hundred.6012:
	li	t0, 100	! line 87
	blt	s1, t0, bge_else.10332	! line 87-90
	li	s2, 1	! line 87
	addi	s0, s0, 1	! line 87
	subi	s1, s1, 100	! line 87
	jal	x0, 	hundred.6012	! line 87
bge_else.10332:
	li	t0, 0	! line 89
	blt	t0, s0, bge_else.10333	! line 89
	jal	x0, bge_cont.10334	! line 89
bge_else.10333:
	addi	s0, s0, 48	! line 89
	print_char s0	! line 89
bge_cont.10334:
	li	s0, 0	! line 90
	jal	x0, 	rest.6008	! line 90
print_int.2506:
	li	s2, 0	! line 91
	mv	s1, s0	! line 91
	mv	s0, s2	! line 91
	jal	x0, 	hundred.6012	! line 91
sgn.2538:
	fiszero	s0, f0	! line 20
	li	s1, 0	! line 20-22
	bne	s0, s1, beq_else.10335	! line 20-22
	fispos	s0, f0	! line 21
	li	s1, 0	! line 21-22
	bne	s0, s1, beq_else.10336	! line 21-22
	la	tmp, l.8131
	flw	f0, 0(tmp)	! line 22
	ret
beq_else.10336:
	la	tmp, l.8084
	flw	f0, 0(tmp)	! line 21
	ret
beq_else.10335:
	la	tmp, l.8101
	flw	f0, 0(tmp)	! line 20
	ret
fneg_cond.2540:
	li	s1, 0	! line 27
	bne	s0, s1, beq_else.10337	! line 27
	fneg	f0, f0	! line 27
	ret
beq_else.10337:
	ret
add_mod5.2543:
	add	s0, s0, s1	! line 32
	li	s1, 5	! line 33
	blt	s0, s1, bge_else.10338	! line 33
	subi	s0, s0, 5	! line 33
	ret
bge_else.10338:
	ret
vecset.2546:
	fsw	f0, 0(s0)	! line 42
	fsw	f1, 4(s0)	! line 43
	fsw	f2, 8(s0)	! line 44
	ret
vecfill.2551:
	fsw	f0, 0(s0)	! line 49
	fsw	f0, 4(s0)	! line 50
	fsw	f0, 8(s0)	! line 51
	ret
veccpy.2556:
	flw	f0, 0(s1)	! line 61
	fsw	f0, 0(s0)	! line 61
	flw	f0, 4(s1)	! line 62
	fsw	f0, 4(s0)	! line 62
	flw	f0, 8(s1)	! line 63
	fsw	f0, 8(s0)	! line 63
	ret
vecunit_sgn.2559:
	flw	f0, 0(s0)	! line 72
	fsqr	f0, f0	! line 72
	flw	f1, 4(s0)	! line 72
	fsqr	f1, f1	! line 72
	fadd	f0, f0, f1	! line 72
	flw	f1, 8(s0)	! line 72
	fsqr	f1, f1	! line 72
	fadd	f0, f0, f1	! line 72
	fsqrt	f0, f0	! line 72
	fiszero	s2, f0	! line 73
	li	t0, 0	! line 73
	bne	s2, t0, beq_else.10342	! line 73
	bne	s1, t0, beq_else.10344	! line 73
	la	tmp, l.8084
	flw	f1, 0(tmp)	! line 73
	finv	f0, f0	! line 73
	fmul	f0, f1, f0	! line 73
	jal	x0, beq_cont.10345	! line 73
beq_else.10344:
	la	tmp, l.8131
	flw	f1, 0(tmp)	! line 73
	finv	f0, f0	! line 73
	fmul	f0, f1, f0	! line 73
beq_cont.10345:
	jal	x0, beq_cont.10343	! line 73
beq_else.10342:
	la	tmp, l.8084
	flw	f0, 0(tmp)	! line 73
beq_cont.10343:
	flw	f1, 0(s0)	! line 74
	fmul	f1, f1, f0	! line 74
	fsw	f1, 0(s0)	! line 74
	flw	f1, 4(s0)	! line 75
	fmul	f1, f1, f0	! line 75
	fsw	f1, 4(s0)	! line 75
	flw	f1, 8(s0)	! line 76
	fmul	f0, f1, f0	! line 76
	fsw	f0, 8(s0)	! line 76
	ret
veciprod.2562:
	flw	f0, 0(s0)	! line 81
	flw	f1, 0(s1)	! line 81
	fmul	f0, f0, f1	! line 81
	flw	f1, 4(s0)	! line 81
	flw	f2, 4(s1)	! line 81
	fmul	f1, f1, f2	! line 81
	fadd	f0, f0, f1	! line 81
	flw	f1, 8(s0)	! line 81
	flw	f2, 8(s1)	! line 81
	fmul	f1, f1, f2	! line 81
	fadd	f0, f0, f1	! line 81
	ret
veciprod2.2565:
	flw	f3, 0(s0)	! line 86
	fmul	f0, f3, f0	! line 86
	flw	f3, 4(s0)	! line 86
	fmul	f1, f3, f1	! line 86
	fadd	f0, f0, f1	! line 86
	flw	f1, 8(s0)	! line 86
	fmul	f1, f1, f2	! line 86
	fadd	f0, f0, f1	! line 86
	ret
vecaccum.2570:
	flw	f1, 0(s0)	! line 91
	flw	f2, 0(s1)	! line 91
	fmul	f2, f2, f0	! line 91
	fadd	f1, f1, f2	! line 91
	fsw	f1, 0(s0)	! line 91
	flw	f1, 4(s0)	! line 92
	flw	f2, 4(s1)	! line 92
	fmul	f2, f2, f0	! line 92
	fadd	f1, f1, f2	! line 92
	fsw	f1, 4(s0)	! line 92
	flw	f1, 8(s0)	! line 93
	flw	f2, 8(s1)	! line 93
	fmul	f0, f2, f0	! line 93
	fadd	f0, f1, f0	! line 93
	fsw	f0, 8(s0)	! line 93
	ret
vecadd.2574:
	flw	f0, 0(s0)	! line 98
	flw	f1, 0(s1)	! line 98
	fadd	f0, f0, f1	! line 98
	fsw	f0, 0(s0)	! line 98
	flw	f0, 4(s0)	! line 99
	flw	f1, 4(s1)	! line 99
	fadd	f0, f0, f1	! line 99
	fsw	f0, 4(s0)	! line 99
	flw	f0, 8(s0)	! line 100
	flw	f1, 8(s1)	! line 100
	fadd	f0, f0, f1	! line 100
	fsw	f0, 8(s0)	! line 100
	ret
vecscale.2577:
	flw	f1, 0(s0)	! line 107
	fmul	f1, f1, f0	! line 107
	fsw	f1, 0(s0)	! line 107
	flw	f1, 4(s0)	! line 108
	fmul	f1, f1, f0	! line 108
	fsw	f1, 4(s0)	! line 108
	flw	f1, 8(s0)	! line 109
	fmul	f0, f1, f0	! line 109
	fsw	f0, 8(s0)	! line 109
	ret
vecaccumv.2580:
	flw	f0, 0(s0)	! line 114
	flw	f1, 0(s1)	! line 114
	flw	f2, 0(s2)	! line 114
	fmul	f1, f1, f2	! line 114
	fadd	f0, f0, f1	! line 114
	fsw	f0, 0(s0)	! line 114
	flw	f0, 4(s0)	! line 115
	flw	f1, 4(s1)	! line 115
	flw	f2, 4(s2)	! line 115
	fmul	f1, f1, f2	! line 115
	fadd	f0, f0, f1	! line 115
	fsw	f0, 4(s0)	! line 115
	flw	f0, 8(s0)	! line 116
	flw	f1, 8(s1)	! line 116
	flw	f2, 8(s2)	! line 116
	fmul	f1, f1, f2	! line 116
	fadd	f0, f0, f1	! line 116
	fsw	f0, 8(s0)	! line 116
	ret
read_screen_settings.2657:
	lw	s0, 28(t6)	! line 0
	lw	s1, 24(t6)	! line 0
	lw	s2, 20(t6)	! line 0
	lw	t0, 16(t6)	! line 0
	lw	t1, 12(t6)	! line 0
	lw	t2, 8(t6)	! line 0
	lw	t3, 4(t6)	! line 0
	read_float f0	! line 443
	fsw	f0, 0(t2)	! line 443
	read_float f0	! line 444
	fsw	f0, 4(t2)	! line 444
	read_float f0	! line 445
	fsw	f0, 8(t2)	! line 445
	read_float f0	! line 447
	la	tmp, l.8203
	flw	f1, 0(tmp)	! line 436
	fmul	f0, f0, f1	! line 447
	sw	s0, -4(sp)	! line 61
	sw	t2, -8(sp)	! line 61
	sw	t0, -12(sp)	! line 61
	sw	t1, -16(sp)	! line 61
	sw	s2, -20(sp)	! line 61
	sw	s1, -24(sp)	! line 61
	fsw	f0, -28(sp)	! line 61
	sw	t3, -32(sp)	! line 61
	mv	tmp, ra	! line 61
	subi	sp, sp, 40	! line 61
	sw	tmp, 0(sp)	! line 61
	jal	ra, normalize.2484	! line 61
	lw	tmp, 0(sp)	! line 61
	addi	sp, sp, 40	! line 61
	mv	ra, tmp	! line 61
	lw	t6, -32(sp)	! line 448
	mv	tmp, ra	! line 448
	subi	sp, sp, 40	! line 448
	sw	tmp, 0(sp)	! line 448
	lw	tmp, 0(t6)	! line 448
	jalr	ra, tmp, 0	! line 448
	lw	tmp, 0(sp)	! line 448
	addi	sp, sp, 40	! line 448
	mv	ra, tmp	! line 448
	flw	f1, -28(sp)	! line 45
	fsw	f0, -36(sp)	! line 45
	mv	tmp, ra	! line 45
	fmv	f0, f1	! line 45
	subi	sp, sp, 40	! line 45
	sw	tmp, 0(sp)	! line 45
	jal	ra, normalize.2484	! line 45
	lw	tmp, 0(sp)	! line 45
	addi	sp, sp, 40	! line 45
	mv	ra, tmp	! line 45
	lw	t6, -24(sp)	! line 449
	mv	tmp, ra	! line 449
	subi	sp, sp, 40	! line 449
	sw	tmp, 0(sp)	! line 449
	lw	tmp, 0(t6)	! line 449
	jalr	ra, tmp, 0	! line 449
	lw	tmp, 0(sp)	! line 449
	addi	sp, sp, 40	! line 449
	mv	ra, tmp	! line 449
	read_float f1	! line 450
	la	tmp, l.8203
	flw	f2, 0(tmp)	! line 436
	fmul	f1, f1, f2	! line 450
	fsw	f0, -40(sp)	! line 61
	fsw	f1, -44(sp)	! line 61
	mv	tmp, ra	! line 61
	fmv	f0, f1	! line 61
	subi	sp, sp, 48	! line 61
	sw	tmp, 0(sp)	! line 61
	jal	ra, normalize.2484	! line 61
	lw	tmp, 0(sp)	! line 61
	addi	sp, sp, 48	! line 61
	mv	ra, tmp	! line 61
	lw	t6, -32(sp)	! line 451
	mv	tmp, ra	! line 451
	subi	sp, sp, 48	! line 451
	sw	tmp, 0(sp)	! line 451
	lw	tmp, 0(t6)	! line 451
	jalr	ra, tmp, 0	! line 451
	lw	tmp, 0(sp)	! line 451
	addi	sp, sp, 48	! line 451
	mv	ra, tmp	! line 451
	flw	f1, -44(sp)	! line 45
	fsw	f0, -48(sp)	! line 45
	mv	tmp, ra	! line 45
	fmv	f0, f1	! line 45
	subi	sp, sp, 56	! line 45
	sw	tmp, 0(sp)	! line 45
	jal	ra, normalize.2484	! line 45
	lw	tmp, 0(sp)	! line 45
	addi	sp, sp, 56	! line 45
	mv	ra, tmp	! line 45
	lw	t6, -24(sp)	! line 452
	mv	tmp, ra	! line 452
	subi	sp, sp, 56	! line 452
	sw	tmp, 0(sp)	! line 452
	lw	tmp, 0(t6)	! line 452
	jalr	ra, tmp, 0	! line 452
	lw	tmp, 0(sp)	! line 452
	addi	sp, sp, 56	! line 452
	mv	ra, tmp	! line 452
	flw	f1, -36(sp)	! line 454
	fmul	f2, f1, f0	! line 454
	la	tmp, l.8204
	flw	f3, 0(tmp)	! line 454
	fmul	f2, f2, f3	! line 454
	lw	s0, -20(sp)	! line 454
	fsw	f2, 0(s0)	! line 454
	la	tmp, l.8206
	flw	f2, 0(tmp)	! line 455
	flw	f3, -40(sp)	! line 455
	fmul	f2, f2, f3	! line 455
	fsw	f2, 4(s0)	! line 455
	flw	f2, -48(sp)	! line 456
	fmul	f4, f1, f2	! line 456
	la	tmp, l.8204
	flw	f5, 0(tmp)	! line 456
	fmul	f4, f4, f5	! line 456
	fsw	f4, 8(s0)	! line 456
	lw	s1, -16(sp)	! line 458
	fsw	f2, 0(s1)	! line 458
	la	tmp, l.8101
	flw	f4, 0(tmp)	! line 459
	fsw	f4, 4(s1)	! line 459
	fneg	f4, f0	! line 460
	fsw	f4, 8(s1)	! line 460
	fneg	f4, f3	! line 462
	fmul	f0, f4, f0	! line 462
	lw	s1, -12(sp)	! line 462
	fsw	f0, 0(s1)	! line 462
	fneg	f0, f1	! line 463
	fsw	f0, 4(s1)	! line 463
	fneg	f0, f3	! line 464
	fmul	f0, f0, f2	! line 464
	fsw	f0, 8(s1)	! line 464
	lw	s1, -8(sp)	! line 466
	flw	f0, 0(s1)	! line 466
	flw	f1, 0(s0)	! line 466
	fsub	f0, f0, f1	! line 466
	lw	s2, -4(sp)	! line 466
	fsw	f0, 0(s2)	! line 466
	flw	f0, 4(s1)	! line 467
	flw	f1, 4(s0)	! line 467
	fsub	f0, f0, f1	! line 467
	fsw	f0, 4(s2)	! line 467
	flw	f0, 8(s1)	! line 468
	flw	f1, 8(s0)	! line 468
	fsub	f0, f0, f1	! line 468
	fsw	f0, 8(s2)	! line 468
	ret
read_light.2659:
	lw	s0, 16(t6)	! line 0
	lw	s1, 12(t6)	! line 0
	lw	s2, 8(t6)	! line 0
	lw	t0, 4(t6)	! line 0
	read_int t1	! line 475
	read_float f0	! line 478
	la	tmp, l.8203
	flw	f1, 0(tmp)	! line 436
	fmul	f0, f0, f1	! line 478
	sw	t0, -4(sp)	! line 45
	sw	s2, -8(sp)	! line 45
	fsw	f0, -12(sp)	! line 45
	sw	s1, -16(sp)	! line 45
	sw	s0, -20(sp)	! line 45
	mv	tmp, ra	! line 45
	subi	sp, sp, 24	! line 45
	sw	tmp, 0(sp)	! line 45
	jal	ra, normalize.2484	! line 45
	lw	tmp, 0(sp)	! line 45
	addi	sp, sp, 24	! line 45
	mv	ra, tmp	! line 45
	lw	t6, -20(sp)	! line 479
	mv	tmp, ra	! line 479
	subi	sp, sp, 24	! line 479
	sw	tmp, 0(sp)	! line 479
	lw	tmp, 0(t6)	! line 479
	jalr	ra, tmp, 0	! line 479
	lw	tmp, 0(sp)	! line 479
	addi	sp, sp, 24	! line 479
	mv	ra, tmp	! line 479
	fneg	f0, f0	! line 480
	lw	s0, -16(sp)	! line 480
	fsw	f0, 4(s0)	! line 480
	read_float f0	! line 481
	la	tmp, l.8203
	flw	f1, 0(tmp)	! line 436
	fmul	f0, f0, f1	! line 481
	flw	f1, -12(sp)	! line 61
	fsw	f0, -24(sp)	! line 61
	mv	tmp, ra	! line 61
	fmv	f0, f1	! line 61
	subi	sp, sp, 32	! line 61
	sw	tmp, 0(sp)	! line 61
	jal	ra, normalize.2484	! line 61
	lw	tmp, 0(sp)	! line 61
	addi	sp, sp, 32	! line 61
	mv	ra, tmp	! line 61
	lw	t6, -8(sp)	! line 482
	mv	tmp, ra	! line 482
	subi	sp, sp, 32	! line 482
	sw	tmp, 0(sp)	! line 482
	lw	tmp, 0(t6)	! line 482
	jalr	ra, tmp, 0	! line 482
	lw	tmp, 0(sp)	! line 482
	addi	sp, sp, 32	! line 482
	mv	ra, tmp	! line 482
	flw	f1, -24(sp)	! line 45
	fsw	f0, -28(sp)	! line 45
	mv	tmp, ra	! line 45
	fmv	f0, f1	! line 45
	subi	sp, sp, 32	! line 45
	sw	tmp, 0(sp)	! line 45
	jal	ra, normalize.2484	! line 45
	lw	tmp, 0(sp)	! line 45
	addi	sp, sp, 32	! line 45
	mv	ra, tmp	! line 45
	lw	t6, -20(sp)	! line 483
	mv	tmp, ra	! line 483
	subi	sp, sp, 32	! line 483
	sw	tmp, 0(sp)	! line 483
	lw	tmp, 0(t6)	! line 483
	jalr	ra, tmp, 0	! line 483
	lw	tmp, 0(sp)	! line 483
	addi	sp, sp, 32	! line 483
	mv	ra, tmp	! line 483
	flw	f1, -28(sp)	! line 484
	fmul	f0, f1, f0	! line 484
	lw	s0, -16(sp)	! line 484
	fsw	f0, 0(s0)	! line 484
	flw	f0, -24(sp)	! line 61
	mv	tmp, ra	! line 61
	subi	sp, sp, 32	! line 61
	sw	tmp, 0(sp)	! line 61
	jal	ra, normalize.2484	! line 61
	lw	tmp, 0(sp)	! line 61
	addi	sp, sp, 32	! line 61
	mv	ra, tmp	! line 61
	lw	t6, -8(sp)	! line 485
	mv	tmp, ra	! line 485
	subi	sp, sp, 32	! line 485
	sw	tmp, 0(sp)	! line 485
	lw	tmp, 0(t6)	! line 485
	jalr	ra, tmp, 0	! line 485
	lw	tmp, 0(sp)	! line 485
	addi	sp, sp, 32	! line 485
	mv	ra, tmp	! line 485
	flw	f1, -28(sp)	! line 486
	fmul	f0, f1, f0	! line 486
	lw	s0, -16(sp)	! line 486
	fsw	f0, 8(s0)	! line 486
	read_float f0	! line 487
	lw	s0, -4(sp)	! line 487
	fsw	f0, 0(s0)	! line 487
	ret
rotate_quadratic_matrix.2661:
	lw	s2, 8(t6)	! line 0
	lw	t0, 4(t6)	! line 0
	flw	f0, 0(s1)	! line 497
	sw	s0, -4(sp)	! line 61
	sw	s2, -8(sp)	! line 61
	sw	s1, -12(sp)	! line 61
	sw	t0, -16(sp)	! line 61
	mv	tmp, ra	! line 61
	subi	sp, sp, 24	! line 61
	sw	tmp, 0(sp)	! line 61
	jal	ra, normalize.2484	! line 61
	lw	tmp, 0(sp)	! line 61
	addi	sp, sp, 24	! line 61
	mv	ra, tmp	! line 61
	lw	t6, -16(sp)	! line 497
	mv	tmp, ra	! line 497
	subi	sp, sp, 24	! line 497
	sw	tmp, 0(sp)	! line 497
	lw	tmp, 0(t6)	! line 497
	jalr	ra, tmp, 0	! line 497
	lw	tmp, 0(sp)	! line 497
	addi	sp, sp, 24	! line 497
	mv	ra, tmp	! line 497
	lw	s0, -12(sp)	! line 498
	flw	f1, 0(s0)	! line 498
	fsw	f0, -20(sp)	! line 45
	mv	tmp, ra	! line 45
	fmv	f0, f1	! line 45
	subi	sp, sp, 24	! line 45
	sw	tmp, 0(sp)	! line 45
	jal	ra, normalize.2484	! line 45
	lw	tmp, 0(sp)	! line 45
	addi	sp, sp, 24	! line 45
	mv	ra, tmp	! line 45
	lw	t6, -8(sp)	! line 498
	mv	tmp, ra	! line 498
	subi	sp, sp, 24	! line 498
	sw	tmp, 0(sp)	! line 498
	lw	tmp, 0(t6)	! line 498
	jalr	ra, tmp, 0	! line 498
	lw	tmp, 0(sp)	! line 498
	addi	sp, sp, 24	! line 498
	mv	ra, tmp	! line 498
	lw	s0, -12(sp)	! line 499
	flw	f1, 4(s0)	! line 499
	fsw	f0, -24(sp)	! line 61
	mv	tmp, ra	! line 61
	fmv	f0, f1	! line 61
	subi	sp, sp, 32	! line 61
	sw	tmp, 0(sp)	! line 61
	jal	ra, normalize.2484	! line 61
	lw	tmp, 0(sp)	! line 61
	addi	sp, sp, 32	! line 61
	mv	ra, tmp	! line 61
	lw	t6, -16(sp)	! line 499
	mv	tmp, ra	! line 499
	subi	sp, sp, 32	! line 499
	sw	tmp, 0(sp)	! line 499
	lw	tmp, 0(t6)	! line 499
	jalr	ra, tmp, 0	! line 499
	lw	tmp, 0(sp)	! line 499
	addi	sp, sp, 32	! line 499
	mv	ra, tmp	! line 499
	lw	s0, -12(sp)	! line 500
	flw	f1, 4(s0)	! line 500
	fsw	f0, -28(sp)	! line 45
	mv	tmp, ra	! line 45
	fmv	f0, f1	! line 45
	subi	sp, sp, 32	! line 45
	sw	tmp, 0(sp)	! line 45
	jal	ra, normalize.2484	! line 45
	lw	tmp, 0(sp)	! line 45
	addi	sp, sp, 32	! line 45
	mv	ra, tmp	! line 45
	lw	t6, -8(sp)	! line 500
	mv	tmp, ra	! line 500
	subi	sp, sp, 32	! line 500
	sw	tmp, 0(sp)	! line 500
	lw	tmp, 0(t6)	! line 500
	jalr	ra, tmp, 0	! line 500
	lw	tmp, 0(sp)	! line 500
	addi	sp, sp, 32	! line 500
	mv	ra, tmp	! line 500
	lw	s0, -12(sp)	! line 501
	flw	f1, 8(s0)	! line 501
	fsw	f0, -32(sp)	! line 61
	mv	tmp, ra	! line 61
	fmv	f0, f1	! line 61
	subi	sp, sp, 40	! line 61
	sw	tmp, 0(sp)	! line 61
	jal	ra, normalize.2484	! line 61
	lw	tmp, 0(sp)	! line 61
	addi	sp, sp, 40	! line 61
	mv	ra, tmp	! line 61
	lw	t6, -16(sp)	! line 501
	mv	tmp, ra	! line 501
	subi	sp, sp, 40	! line 501
	sw	tmp, 0(sp)	! line 501
	lw	tmp, 0(t6)	! line 501
	jalr	ra, tmp, 0	! line 501
	lw	tmp, 0(sp)	! line 501
	addi	sp, sp, 40	! line 501
	mv	ra, tmp	! line 501
	lw	s0, -12(sp)	! line 502
	flw	f1, 8(s0)	! line 502
	fsw	f0, -36(sp)	! line 45
	mv	tmp, ra	! line 45
	fmv	f0, f1	! line 45
	subi	sp, sp, 40	! line 45
	sw	tmp, 0(sp)	! line 45
	jal	ra, normalize.2484	! line 45
	lw	tmp, 0(sp)	! line 45
	addi	sp, sp, 40	! line 45
	mv	ra, tmp	! line 45
	lw	t6, -8(sp)	! line 502
	mv	tmp, ra	! line 502
	subi	sp, sp, 40	! line 502
	sw	tmp, 0(sp)	! line 502
	lw	tmp, 0(t6)	! line 502
	jalr	ra, tmp, 0	! line 502
	lw	tmp, 0(sp)	! line 502
	addi	sp, sp, 40	! line 502
	mv	ra, tmp	! line 502
	flw	f1, -36(sp)	! line 504
	flw	f2, -28(sp)	! line 504
	fmul	f3, f2, f1	! line 504
	flw	f4, -32(sp)	! line 505
	flw	f5, -24(sp)	! line 505
	fmul	f6, f5, f4	! line 505
	fmul	f7, f6, f1	! line 505
	flw	f8, -20(sp)	! line 505
	fmul	f9, f8, f0	! line 505
	fsub	f7, f7, f9	! line 505
	fmul	f9, f8, f4	! line 506
	fmul	f10, f9, f1	! line 506
	fmul	f11, f5, f0	! line 506
	fadd	f10, f10, f11	! line 506
	fmul	f11, f2, f0	! line 508
	fmul	f6, f6, f0	! line 509
	fmul	f12, f8, f1	! line 509
	fadd	f6, f6, f12	! line 509
	fmul	f0, f9, f0	! line 510
	fmul	f1, f1, f5	! line 510
	fsub	f0, f0, f1	! line 510
	fneg	f1, f4	! line 512
	fmul	f4, f2, f5	! line 513
	fmul	f2, f8, f2	! line 514
	lw	s0, -4(sp)	! line 517
	flw	f5, 0(s0)	! line 517
	flw	f8, 4(s0)	! line 518
	flw	f9, 8(s0)	! line 519
	fsqr	f12, f3	! line 524
	fmul	f12, f12, f5	! line 524
	fsqr	f13, f11	! line 524
	fmul	f13, f13, f8	! line 524
	fadd	f12, f12, f13	! line 524
	fsqr	f13, f1	! line 524
	fmul	f13, f13, f9	! line 524
	fadd	f12, f12, f13	! line 524
	fsw	f12, 0(s0)	! line 524
	fsqr	f12, f7	! line 525
	fmul	f12, f12, f5	! line 525
	fsqr	f13, f6	! line 525
	fmul	f13, f13, f8	! line 525
	fadd	f12, f12, f13	! line 525
	fsqr	f13, f4	! line 525
	fmul	f13, f13, f9	! line 525
	fadd	f12, f12, f13	! line 525
	fsw	f12, 4(s0)	! line 525
	fsqr	f12, f10	! line 526
	fmul	f12, f12, f5	! line 526
	fsqr	f13, f0	! line 526
	fmul	f13, f13, f8	! line 526
	fadd	f12, f12, f13	! line 526
	fsqr	f13, f2	! line 526
	fmul	f13, f13, f9	! line 526
	fadd	f12, f12, f13	! line 526
	fsw	f12, 8(s0)	! line 526
	la	tmp, l.8085
	flw	f12, 0(tmp)	! line 529
	fmul	f13, f5, f7	! line 529
	fmul	f13, f13, f10	! line 529
	fmul	f14, f8, f6	! line 529
	fmul	f14, f14, f0	! line 529
	fadd	f13, f13, f14	! line 529
	fmul	f14, f9, f4	! line 529
	fmul	f14, f14, f2	! line 529
	fadd	f13, f13, f14	! line 529
	fmul	f12, f12, f13	! line 529
	lw	s0, -12(sp)	! line 529
	fsw	f12, 0(s0)	! line 529
	la	tmp, l.8085
	flw	f12, 0(tmp)	! line 530
	fmul	f13, f5, f3	! line 530
	fmul	f10, f13, f10	! line 530
	fmul	f13, f8, f11	! line 530
	fmul	f0, f13, f0	! line 530
	fadd	f0, f10, f0	! line 530
	fmul	f10, f9, f1	! line 530
	fmul	f2, f10, f2	! line 530
	fadd	f0, f0, f2	! line 530
	fmul	f0, f12, f0	! line 530
	fsw	f0, 4(s0)	! line 530
	la	tmp, l.8085
	flw	f0, 0(tmp)	! line 531
	fmul	f2, f5, f3	! line 531
	fmul	f2, f2, f7	! line 531
	fmul	f3, f8, f11	! line 531
	fmul	f3, f3, f6	! line 531
	fadd	f2, f2, f3	! line 531
	fmul	f1, f9, f1	! line 531
	fmul	f1, f1, f4	! line 531
	fadd	f1, f2, f1	! line 531
	fmul	f0, f0, f1	! line 531
	fsw	f0, 8(s0)	! line 531
	ret
read_nth_object.2664:
	lw	s1, 8(t6)	! line 0
	lw	s2, 4(t6)	! line 0
	read_int t0	! line 538
	li	t1, -1	! line 539
	bne	t0, t1, beq_else.10354	! line 539-615
	li	s0, 0	! line 615
	ret
beq_else.10354:
	read_int t1	! line 541
	read_int t2	! line 542
	read_int t3	! line 543
	li	t4, 3	! line 545
	la	tmp, l.8101
	flw	f0, 0(tmp)	! line 545
	sw	s1, -4(sp)	! line 545
	sw	s2, -8(sp)	! line 545
	sw	s0, -12(sp)	! line 545
	sw	t0, -16(sp)	! line 545
	sw	t2, -20(sp)	! line 545
	sw	t1, -24(sp)	! line 545
	sw	t3, -28(sp)	! line 545
	mv	tmp, ra	! line 545
	mv	s0, t4	! line 545
	subi	sp, sp, 32	! line 545
	sw	tmp, 0(sp)	! line 545
	jal	ra, min_caml_create_float_array	! line 545
	lw	tmp, 0(sp)	! line 545
	addi	sp, sp, 32	! line 545
	mv	ra, tmp	! line 545
	read_float f0	! line 546
	fsw	f0, 0(s0)	! line 546
	read_float f0	! line 547
	fsw	f0, 4(s0)	! line 547
	read_float f0	! line 548
	fsw	f0, 8(s0)	! line 548
	li	s1, 3	! line 550
	la	tmp, l.8101
	flw	f0, 0(tmp)	! line 550
	sw	s0, -32(sp)	! line 550
	mv	tmp, ra	! line 550
	mv	s0, s1	! line 550
	subi	sp, sp, 40	! line 550
	sw	tmp, 0(sp)	! line 550
	jal	ra, min_caml_create_float_array	! line 550
	lw	tmp, 0(sp)	! line 550
	addi	sp, sp, 40	! line 550
	mv	ra, tmp	! line 550
	read_float f0	! line 551
	fsw	f0, 0(s0)	! line 551
	read_float f0	! line 552
	fsw	f0, 4(s0)	! line 552
	read_float f0	! line 553
	fsw	f0, 8(s0)	! line 553
	read_float f0	! line 555
	fisneg	s1, f0	! line 555
	li	s2, 2	! line 557
	la	tmp, l.8101
	flw	f0, 0(tmp)	! line 557
	sw	s0, -36(sp)	! line 557
	sw	s1, -40(sp)	! line 557
	mv	tmp, ra	! line 557
	mv	s0, s2	! line 557
	subi	sp, sp, 48	! line 557
	sw	tmp, 0(sp)	! line 557
	jal	ra, min_caml_create_float_array	! line 557
	lw	tmp, 0(sp)	! line 557
	addi	sp, sp, 48	! line 557
	mv	ra, tmp	! line 557
	read_float f0	! line 558
	fsw	f0, 0(s0)	! line 558
	read_float f0	! line 559
	fsw	f0, 4(s0)	! line 559
	li	s1, 3	! line 561
	la	tmp, l.8101
	flw	f0, 0(tmp)	! line 561
	sw	s0, -44(sp)	! line 561
	mv	tmp, ra	! line 561
	mv	s0, s1	! line 561
	subi	sp, sp, 48	! line 561
	sw	tmp, 0(sp)	! line 561
	jal	ra, min_caml_create_float_array	! line 561
	lw	tmp, 0(sp)	! line 561
	addi	sp, sp, 48	! line 561
	mv	ra, tmp	! line 561
	read_float f0	! line 562
	fsw	f0, 0(s0)	! line 562
	read_float f0	! line 563
	fsw	f0, 4(s0)	! line 563
	read_float f0	! line 564
	fsw	f0, 8(s0)	! line 564
	li	s1, 3	! line 566
	la	tmp, l.8101
	flw	f0, 0(tmp)	! line 566
	sw	s0, -48(sp)	! line 566
	mv	tmp, ra	! line 566
	mv	s0, s1	! line 566
	subi	sp, sp, 56	! line 566
	sw	tmp, 0(sp)	! line 566
	jal	ra, min_caml_create_float_array	! line 566
	lw	tmp, 0(sp)	! line 566
	addi	sp, sp, 56	! line 566
	mv	ra, tmp	! line 566
	li	s1, 0	! line 567
	lw	s2, -28(sp)	! line 567-573
	bne	s2, s1, beq_else.10355	! line 567-573
	jal	x0, beq_cont.10356	! line 567-573
beq_else.10355:
	read_float f0	! line 569
	la	tmp, l.8203
	flw	f1, 0(tmp)	! line 436
	fmul	f0, f0, f1	! line 569
	fsw	f0, 0(s0)	! line 569
	read_float f0	! line 570
	la	tmp, l.8203
	flw	f1, 0(tmp)	! line 436
	fmul	f0, f0, f1	! line 570
	fsw	f0, 4(s0)	! line 570
	read_float f0	! line 571
	la	tmp, l.8203
	flw	f1, 0(tmp)	! line 436
	fmul	f0, f0, f1	! line 571
	fsw	f0, 8(s0)	! line 571
beq_cont.10356:
	li	s1, 2	! line 578
	lw	t0, -24(sp)	! line 578
	bne	t0, s1, beq_else.10357	! line 578
	li	s1, 1	! line 578
	jal	x0, beq_cont.10358	! line 578
beq_else.10357:
	lw	s1, -40(sp)	! line 578
beq_cont.10358:
	li	t1, 4	! line 579
	la	tmp, l.8101
	flw	f0, 0(tmp)	! line 579
	sw	s1, -52(sp)	! line 579
	sw	s0, -56(sp)	! line 579
	mv	tmp, ra	! line 579
	mv	s0, t1	! line 579
	subi	sp, sp, 64	! line 579
	sw	tmp, 0(sp)	! line 579
	jal	ra, min_caml_create_float_array	! line 579
	lw	tmp, 0(sp)	! line 579
	addi	sp, sp, 64	! line 579
	mv	ra, tmp	! line 579
	mv	s1, hp	! line 582-588
	addi	hp, hp, 48	! line 582-588
	sw	s0, 40(s1)	! line 582-588
	lw	s0, -56(sp)	! line 582-588
	sw	s0, 36(s1)	! line 582-588
	lw	s2, -48(sp)	! line 582-588
	sw	s2, 32(s1)	! line 582-588
	lw	s2, -44(sp)	! line 582-588
	sw	s2, 28(s1)	! line 582-588
	lw	s2, -52(sp)	! line 582-588
	sw	s2, 24(s1)	! line 582-588
	lw	s2, -36(sp)	! line 582-588
	sw	s2, 20(s1)	! line 582-588
	lw	s2, -32(sp)	! line 582-588
	sw	s2, 16(s1)	! line 582-588
	lw	t0, -28(sp)	! line 582-588
	sw	t0, 12(s1)	! line 582-588
	lw	t1, -20(sp)	! line 582-588
	sw	t1, 8(s1)	! line 582-588
	lw	t1, -24(sp)	! line 582-588
	sw	t1, 4(s1)	! line 582-588
	lw	t2, -16(sp)	! line 582-588
	sw	t2, 0(s1)	! line 582-588
	lw	t2, -12(sp)	! line 590
	slli	t2, t2, 2	! line 590
	lw	t3, -8(sp)	! line 590
	add	t2, t3, t2	! line 590
	sw	s1, 0(t2)	! line 590
	li	s1, 3	! line 592
	bne	t1, s1, beq_else.10359	! line 592-605
	flw	f0, 0(s2)	! line 595
	fiszero	s1, f0	! line 596
	li	t1, 0	! line 596
	bne	s1, t1, beq_else.10361	! line 596
	fsw	f0, -60(sp)	! line 596
	mv	tmp, ra	! line 596
	subi	sp, sp, 64	! line 596
	sw	tmp, 0(sp)	! line 596
	jal	ra, sgn.2538	! line 596
	lw	tmp, 0(sp)	! line 596
	addi	sp, sp, 64	! line 596
	mv	ra, tmp	! line 596
	flw	f1, -60(sp)	! line 596
	fsqr	f1, f1	! line 596
	finv	f1, f1	! line 596
	fmul	f0, f0, f1	! line 596
	jal	x0, beq_cont.10362	! line 596
beq_else.10361:
	la	tmp, l.8101
	flw	f0, 0(tmp)	! line 596
beq_cont.10362:
	lw	s0, -32(sp)	! line 596
	fsw	f0, 0(s0)	! line 596
	flw	f0, 4(s0)	! line 597
	fiszero	s1, f0	! line 598
	li	s2, 0	! line 598
	bne	s1, s2, beq_else.10363	! line 598
	fsw	f0, -64(sp)	! line 598
	mv	tmp, ra	! line 598
	subi	sp, sp, 72	! line 598
	sw	tmp, 0(sp)	! line 598
	jal	ra, sgn.2538	! line 598
	lw	tmp, 0(sp)	! line 598
	addi	sp, sp, 72	! line 598
	mv	ra, tmp	! line 598
	flw	f1, -64(sp)	! line 598
	fsqr	f1, f1	! line 598
	finv	f1, f1	! line 598
	fmul	f0, f0, f1	! line 598
	jal	x0, beq_cont.10364	! line 598
beq_else.10363:
	la	tmp, l.8101
	flw	f0, 0(tmp)	! line 598
beq_cont.10364:
	lw	s0, -32(sp)	! line 598
	fsw	f0, 4(s0)	! line 598
	flw	f0, 8(s0)	! line 599
	fiszero	s1, f0	! line 600
	li	s2, 0	! line 600
	bne	s1, s2, beq_else.10365	! line 600
	fsw	f0, -68(sp)	! line 600
	mv	tmp, ra	! line 600
	subi	sp, sp, 72	! line 600
	sw	tmp, 0(sp)	! line 600
	jal	ra, sgn.2538	! line 600
	lw	tmp, 0(sp)	! line 600
	addi	sp, sp, 72	! line 600
	mv	ra, tmp	! line 600
	flw	f1, -68(sp)	! line 600
	fsqr	f1, f1	! line 600
	finv	f1, f1	! line 600
	fmul	f0, f0, f1	! line 600
	jal	x0, beq_cont.10366	! line 600
beq_else.10365:
	la	tmp, l.8101
	flw	f0, 0(tmp)	! line 600
beq_cont.10366:
	lw	s0, -32(sp)	! line 600
	fsw	f0, 8(s0)	! line 600
	jal	x0, beq_cont.10360	! line 592-605
beq_else.10359:
	li	s1, 2	! line 602
	bne	t1, s1, beq_else.10367	! line 602-605
	lw	s1, -40(sp)	! line 604
	xori	s1, s1, 1	! line 604
	mv	tmp, ra	! line 604
	mv	s0, s2	! line 604
	subi	sp, sp, 72	! line 604
	sw	tmp, 0(sp)	! line 604
	jal	ra, vecunit_sgn.2559	! line 604
	lw	tmp, 0(sp)	! line 604
	addi	sp, sp, 72	! line 604
	mv	ra, tmp	! line 604
	jal	x0, beq_cont.10368	! line 602-605
beq_else.10367:
beq_cont.10368:
beq_cont.10360:
	li	s0, 0	! line 608
	lw	s1, -28(sp)	! line 608-610
	bne	s1, s0, beq_else.10369	! line 608-610
	jal	x0, beq_cont.10370	! line 608-610
beq_else.10369:
	lw	s0, -32(sp)	! line 609
	lw	s1, -56(sp)	! line 609
	lw	t6, -4(sp)	! line 609
	mv	tmp, ra	! line 609
	subi	sp, sp, 72	! line 609
	sw	tmp, 0(sp)	! line 609
	lw	tmp, 0(t6)	! line 609
	jalr	ra, tmp, 0	! line 609
	lw	tmp, 0(sp)	! line 609
	addi	sp, sp, 72	! line 609
	mv	ra, tmp	! line 609
beq_cont.10370:
	li	s0, 1	! line 612
	ret
read_object.2666:
	lw	s1, 8(t6)	! line 0
	lw	s2, 4(t6)	! line 0
	li	t0, 60	! line 620
	blt	s0, t0, bge_else.10371	! line 620-625
	ret
bge_else.10371:
	sw	t6, -4(sp)	! line 621
	sw	s2, -8(sp)	! line 621
	sw	s0, -12(sp)	! line 621
	mv	tmp, ra	! line 621
	mv	t6, s1	! line 621
	subi	sp, sp, 16	! line 621
	sw	tmp, 0(sp)	! line 621
	lw	tmp, 0(t6)	! line 621
	jalr	ra, tmp, 0	! line 621
	lw	tmp, 0(sp)	! line 621
	addi	sp, sp, 16	! line 621
	mv	ra, tmp	! line 621
	li	s1, 0	! line 621-624
	bne	s0, s1, beq_else.10373	! line 621-624
	lw	s0, -8(sp)	! line 624
	lw	s1, -12(sp)	! line 624
	sw	s1, 0(s0)	! line 624
	ret
beq_else.10373:
	lw	s0, -12(sp)	! line 622
	addi	s0, s0, 1	! line 622
	lw	t6, -4(sp)	! line 622
	lw	t5, 0(t6)	! line 622
	jalr	x0, t5, 0	! line 622
read_net_item.2670:
	read_int s1	! line 636
	li	s2, -1	! line 637
	bne	s1, s2, beq_else.10375	! line 637-640
	addi	s0, s0, 1	! line 637
	mv	s1, s2	! line 637
	jal	x0, 	min_caml_create_array	! line 637
beq_else.10375:
	addi	s2, s0, 1	! line 639
	sw	s1, -4(sp)	! line 639
	sw	s0, -8(sp)	! line 639
	mv	tmp, ra	! line 639
	mv	s0, s2	! line 639
	subi	sp, sp, 16	! line 639
	sw	tmp, 0(sp)	! line 639
	jal	ra, read_net_item.2670	! line 639
	lw	tmp, 0(sp)	! line 639
	addi	sp, sp, 16	! line 639
	mv	ra, tmp	! line 639
	lw	s1, -8(sp)	! line 640
	slli	s1, s1, 2	! line 640
	add	s1, s0, s1	! line 640
	lw	s2, -4(sp)	! line 640
	sw	s2, 0(s1)	! line 640
	ret
read_or_network.2672:
	li	s1, 0	! line 644
	sw	s0, -4(sp)	! line 644
	mv	tmp, ra	! line 644
	mv	s0, s1	! line 644
	subi	sp, sp, 8	! line 644
	sw	tmp, 0(sp)	! line 644
	jal	ra, read_net_item.2670	! line 644
	lw	tmp, 0(sp)	! line 644
	addi	sp, sp, 8	! line 644
	mv	s1, s0	! line 644
	mv	ra, tmp	! line 644
	lw	s0, 0(s1)	! line 645
	li	s2, -1	! line 645
	bne	s0, s2, beq_else.10376	! line 645-649
	lw	s0, -4(sp)	! line 646
	addi	s0, s0, 1	! line 646
	jal	x0, 	min_caml_create_array	! line 646
beq_else.10376:
	lw	s0, -4(sp)	! line 648
	addi	s2, s0, 1	! line 648
	sw	s1, -8(sp)	! line 648
	mv	tmp, ra	! line 648
	mv	s0, s2	! line 648
	subi	sp, sp, 16	! line 648
	sw	tmp, 0(sp)	! line 648
	jal	ra, read_or_network.2672	! line 648
	lw	tmp, 0(sp)	! line 648
	addi	sp, sp, 16	! line 648
	mv	ra, tmp	! line 648
	lw	s1, -4(sp)	! line 649
	slli	s1, s1, 2	! line 649
	add	s1, s0, s1	! line 649
	lw	s2, -8(sp)	! line 649
	sw	s2, 0(s1)	! line 649
	ret
read_and_network.2674:
	lw	s1, 4(t6)	! line 0
	li	s2, 0	! line 653
	sw	t6, -4(sp)	! line 653
	sw	s1, -8(sp)	! line 653
	sw	s0, -12(sp)	! line 653
	mv	tmp, ra	! line 653
	mv	s0, s2	! line 653
	subi	sp, sp, 16	! line 653
	sw	tmp, 0(sp)	! line 653
	jal	ra, read_net_item.2670	! line 653
	lw	tmp, 0(sp)	! line 653
	addi	sp, sp, 16	! line 653
	mv	ra, tmp	! line 653
	lw	s1, 0(s0)	! line 654
	li	s2, -1	! line 654
	bne	s1, s2, beq_else.10377	! line 654-658
	ret
beq_else.10377:
	lw	s1, -12(sp)	! line 656
	slli	s2, s1, 2	! line 656
	lw	t0, -8(sp)	! line 656
	add	s2, t0, s2	! line 656
	sw	s0, 0(s2)	! line 656
	addi	s0, s1, 1	! line 657
	lw	t6, -4(sp)	! line 657
	lw	t5, 0(t6)	! line 657
	jalr	x0, t5, 0	! line 657
read_parameter.2676:
	lw	s0, 20(t6)	! line 0
	lw	s1, 16(t6)	! line 0
	lw	s2, 12(t6)	! line 0
	lw	t0, 8(t6)	! line 0
	lw	t1, 4(t6)	! line 0
	sw	t1, -4(sp)	! line 663
	sw	t0, -8(sp)	! line 663
	sw	s1, -12(sp)	! line 663
	sw	s2, -16(sp)	! line 663
	mv	tmp, ra	! line 663
	mv	t6, s0	! line 663
	subi	sp, sp, 24	! line 663
	sw	tmp, 0(sp)	! line 663
	lw	tmp, 0(t6)	! line 663
	jalr	ra, tmp, 0	! line 663
	lw	tmp, 0(sp)	! line 663
	addi	sp, sp, 24	! line 663
	mv	ra, tmp	! line 663
	lw	t6, -16(sp)	! line 664
	mv	tmp, ra	! line 664
	subi	sp, sp, 24	! line 664
	sw	tmp, 0(sp)	! line 664
	lw	tmp, 0(t6)	! line 664
	jalr	ra, tmp, 0	! line 664
	lw	tmp, 0(sp)	! line 664
	addi	sp, sp, 24	! line 664
	mv	ra, tmp	! line 664
	li	s0, 0	! line 629
	lw	t6, -12(sp)	! line 665
	mv	tmp, ra	! line 665
	subi	sp, sp, 24	! line 665
	sw	tmp, 0(sp)	! line 665
	lw	tmp, 0(t6)	! line 665
	jalr	ra, tmp, 0	! line 665
	lw	tmp, 0(sp)	! line 665
	addi	sp, sp, 24	! line 665
	mv	ra, tmp	! line 665
	li	s0, 0	! line 666
	lw	t6, -8(sp)	! line 666
	mv	tmp, ra	! line 666
	subi	sp, sp, 24	! line 666
	sw	tmp, 0(sp)	! line 666
	lw	tmp, 0(t6)	! line 666
	jalr	ra, tmp, 0	! line 666
	lw	tmp, 0(sp)	! line 666
	addi	sp, sp, 24	! line 666
	mv	ra, tmp	! line 666
	li	s0, 0	! line 667
	mv	tmp, ra	! line 667
	subi	sp, sp, 24	! line 667
	sw	tmp, 0(sp)	! line 667
	jal	ra, read_or_network.2672	! line 667
	lw	tmp, 0(sp)	! line 667
	addi	sp, sp, 24	! line 667
	mv	ra, tmp	! line 667
	lw	s1, -4(sp)	! line 667
	sw	s0, 0(s1)	! line 667
	ret
solver_rect_surface.2678:
	lw	t2, 4(t6)	! line 0
	slli	t3, s2, 2	! line 678
	add	t3, s1, t3	! line 678
	flw	f3, 0(t3)	! line 678
	fiszero	t3, f3	! line 678
	li	t4, 0	! line 678-687
	bne	t3, t4, beq_else.10380	! line 678-687
	lw	t3, 16(s0)	! line 679-687
	lw	s0, 24(s0)	! line 206
	slli	t4, s2, 2	! line 680
	add	t4, s1, t4	! line 680
	flw	f3, 0(t4)	! line 680
	fisneg	t4, f3	! line 680
	xor	s0, s0, t4	! line 680
	slli	t4, s2, 2	! line 680
	add	t4, t3, t4	! line 680
	flw	f3, 0(t4)	! line 680
	sw	t2, -4(sp)	! line 680
	fsw	f2, -8(sp)	! line 680
	sw	t1, -12(sp)	! line 680
	sw	t3, -16(sp)	! line 680
	fsw	f1, -20(sp)	! line 680
	sw	t0, -24(sp)	! line 680
	sw	s1, -28(sp)	! line 680
	sw	s2, -32(sp)	! line 680
	fsw	f0, -36(sp)	! line 680
	mv	tmp, ra	! line 680
	fmv	f0, f3	! line 680
	subi	sp, sp, 40	! line 680
	sw	tmp, 0(sp)	! line 680
	jal	ra, fneg_cond.2540	! line 680
	lw	tmp, 0(sp)	! line 680
	addi	sp, sp, 40	! line 680
	mv	ra, tmp	! line 680
	flw	f1, -36(sp)	! line 682
	fsub	f0, f0, f1	! line 682
	lw	s0, -32(sp)	! line 682
	slli	s0, s0, 2	! line 682
	lw	s1, -28(sp)	! line 682
	add	s0, s1, s0	! line 682
	flw	f1, 0(s0)	! line 682
	finv	f1, f1	! line 682
	fmul	f0, f0, f1	! line 682
	lw	s0, -24(sp)	! line 683
	slli	s2, s0, 2	! line 683
	add	s2, s1, s2	! line 683
	flw	f1, 0(s2)	! line 683
	fmul	f1, f1, f0	! line 683
	flw	f2, -20(sp)	! line 683
	fadd	f1, f1, f2	! line 683
	fabs	f1, f1	! line 683
	slli	s0, s0, 2	! line 683
	lw	s2, -16(sp)	! line 683
	add	s0, s2, s0	! line 683
	flw	f2, 0(s0)	! line 683
	fless	s0, f1, f2	! line 683
	li	t0, 0	! line 683-687
	bne	s0, t0, beq_else.10381	! line 683-687
	li	s0, 0	! line 687
	ret
beq_else.10381:
	lw	s0, -12(sp)	! line 684
	slli	t0, s0, 2	! line 684
	add	s1, s1, t0	! line 684
	flw	f1, 0(s1)	! line 684
	fmul	f1, f1, f0	! line 684
	flw	f2, -8(sp)	! line 684
	fadd	f1, f1, f2	! line 684
	fabs	f1, f1	! line 684
	slli	s0, s0, 2	! line 684
	add	s0, s2, s0	! line 684
	flw	f2, 0(s0)	! line 684
	fless	s0, f1, f2	! line 684
	li	s1, 0	! line 684-686
	bne	s0, s1, beq_else.10382	! line 684-686
	li	s0, 0	! line 686
	ret
beq_else.10382:
	lw	s0, -4(sp)	! line 685
	fsw	f0, 0(s0)	! line 685
	li	s0, 1	! line 685
	ret
beq_else.10380:
	li	s0, 0	! line 678
	ret
solver_rect.2687:
	lw	t6, 4(t6)	! line 0
	li	s2, 0	! line 693
	li	t0, 1	! line 693
	li	t1, 2	! line 693
	fsw	f0, -4(sp)	! line 693
	fsw	f2, -8(sp)	! line 693
	fsw	f1, -12(sp)	! line 693
	sw	s1, -16(sp)	! line 693
	sw	s0, -20(sp)	! line 693
	sw	t6, -24(sp)	! line 693
	mv	tmp, ra	! line 693
	subi	sp, sp, 32	! line 693
	sw	tmp, 0(sp)	! line 693
	lw	tmp, 0(t6)	! line 693
	jalr	ra, tmp, 0	! line 693
	lw	tmp, 0(sp)	! line 693
	addi	sp, sp, 32	! line 693
	mv	ra, tmp	! line 693
	li	t1, 0	! line 693-696
	bne	s0, t1, beq_else.10383	! line 693-696
	li	s2, 1	! line 694
	li	t0, 2	! line 694
	flw	f0, -12(sp)	! line 694
	flw	f1, -8(sp)	! line 694
	flw	f2, -4(sp)	! line 694
	lw	s0, -20(sp)	! line 694
	lw	s1, -16(sp)	! line 694
	lw	t6, -24(sp)	! line 694
	mv	tmp, ra	! line 694
	subi	sp, sp, 32	! line 694
	sw	tmp, 0(sp)	! line 694
	lw	tmp, 0(t6)	! line 694
	jalr	ra, tmp, 0	! line 694
	lw	tmp, 0(sp)	! line 694
	addi	sp, sp, 32	! line 694
	mv	ra, tmp	! line 694
	li	t0, 0	! line 694-696
	bne	s0, t0, beq_else.10384	! line 694-696
	li	s2, 2	! line 695
	li	t1, 1	! line 695
	flw	f0, -8(sp)	! line 695
	flw	f1, -4(sp)	! line 695
	flw	f2, -12(sp)	! line 695
	lw	s0, -20(sp)	! line 695
	lw	s1, -16(sp)	! line 695
	lw	t6, -24(sp)	! line 695
	mv	tmp, ra	! line 695
	subi	sp, sp, 32	! line 695
	sw	tmp, 0(sp)	! line 695
	lw	tmp, 0(t6)	! line 695
	jalr	ra, tmp, 0	! line 695
	lw	tmp, 0(sp)	! line 695
	addi	sp, sp, 32	! line 695
	mv	ra, tmp	! line 695
	li	s1, 0	! line 695-696
	bne	s0, s1, beq_else.10385	! line 695-696
	li	s0, 0	! line 696
	ret
beq_else.10385:
	li	s0, 3	! line 695
	ret
beq_else.10384:
	li	s0, 2	! line 694
	ret
beq_else.10383:
	li	s0, 1	! line 693
	ret
solver_surface.2693:
	lw	s2, 4(t6)	! line 0
	lw	s0, 16(s0)	! line 704-709
	sw	s2, -4(sp)	! line 705
	fsw	f2, -8(sp)	! line 705
	fsw	f1, -12(sp)	! line 705
	fsw	f0, -16(sp)	! line 705
	sw	s0, -20(sp)	! line 705
	mv	tmp, ra	! line 705
	mv	t5, s1	! line 705
	mv	s1, s0	! line 705
	mv	s0, t5	! line 705
	subi	sp, sp, 24	! line 705
	sw	tmp, 0(sp)	! line 705
	jal	ra, veciprod.2562	! line 705
	lw	tmp, 0(sp)	! line 705
	addi	sp, sp, 24	! line 705
	mv	ra, tmp	! line 705
	fispos	s0, f0	! line 706
	li	s1, 0	! line 706-709
	bne	s0, s1, beq_else.10386	! line 706-709
	li	s0, 0	! line 709
	ret
beq_else.10386:
	flw	f1, -16(sp)	! line 707
	flw	f2, -12(sp)	! line 707
	flw	f3, -8(sp)	! line 707
	lw	s0, -20(sp)	! line 707
	fsw	f0, -24(sp)	! line 707
	mv	tmp, ra	! line 707
	fmv	f0, f1	! line 707
	fmv	f1, f2	! line 707
	fmv	f2, f3	! line 707
	subi	sp, sp, 32	! line 707
	sw	tmp, 0(sp)	! line 707
	jal	ra, veciprod2.2565	! line 707
	lw	tmp, 0(sp)	! line 707
	addi	sp, sp, 32	! line 707
	mv	ra, tmp	! line 707
	fneg	f0, f0	! line 707
	flw	f1, -24(sp)	! line 707
	finv	f1, f1	! line 707
	fmul	f0, f0, f1	! line 707
	lw	s0, -4(sp)	! line 707
	fsw	f0, 0(s0)	! line 707
	li	s0, 1	! line 708
	ret
quadratic.2699:
	fsqr	f3, f0	! line 717
	lw	s1, 16(s0)	! line 717
	flw	f4, 0(s1)	! line 717
	fmul	f3, f3, f4	! line 717
	fsqr	f4, f1	! line 717
	lw	s1, 16(s0)	! line 717
	flw	f5, 4(s1)	! line 717
	fmul	f4, f4, f5	! line 717
	fadd	f3, f3, f4	! line 717
	fsqr	f4, f2	! line 717
	lw	s1, 16(s0)	! line 717
	flw	f5, 8(s1)	! line 717
	fmul	f4, f4, f5	! line 717
	fadd	f3, f3, f4	! line 717
	lw	s1, 12(s0)	! line 719-725
	li	s2, 0	! line 719
	bne	s1, s2, beq_else.10387	! line 719-725
	fmv	f0, f3	! line 720
	ret
beq_else.10387:
	fmul	f4, f1, f2	! line 723
	lw	s1, 36(s0)	! line 723
	flw	f5, 0(s1)	! line 723
	fmul	f4, f4, f5	! line 723
	fadd	f3, f4, f3	! line 722-723
	fmul	f2, f0, f2	! line 724
	lw	s1, 36(s0)	! line 724
	flw	f4, 4(s1)	! line 724
	fmul	f2, f2, f4	! line 724
	fadd	f2, f3, f2	! line 722-724
	fmul	f0, f0, f1	! line 725
	lw	s0, 36(s0)	! line 725
	flw	f1, 8(s0)	! line 725
	fmul	f0, f0, f1	! line 725
	fadd	f0, f2, f0	! line 722-725
	ret
bilinear.2704:
	fmul	f6, f0, f3	! line 731
	lw	s1, 16(s0)	! line 731
	li	s2, 0	! line 176
	flw	f7, 0(s1)	! line 731
	fmul	f6, f6, f7	! line 731
	fmul	f7, f1, f4	! line 732
	lw	s1, 16(s0)	! line 732
	flw	f8, 4(s1)	! line 732
	fmul	f7, f7, f8	! line 732
	fadd	f6, f6, f7	! line 731-732
	fmul	f7, f2, f5	! line 733
	lw	s1, 16(s0)	! line 733
	flw	f8, 8(s1)	! line 733
	fmul	f7, f7, f8	! line 733
	fadd	f6, f6, f7	! line 731-733
	lw	s1, 12(s0)	! line 735-741
	bne	s1, s2, beq_else.10388	! line 166
	fmv	f0, f6	! line 736
	ret
beq_else.10388:
	fmul	f7, f2, f4	! line 739
	fmul	f8, f1, f5	! line 739
	fadd	f7, f7, f8	! line 739
	lw	s1, 36(s0)	! line 739
	flw	f8, 0(s1)	! line 739
	fmul	f7, f7, f8	! line 739
	fmul	f5, f0, f5	! line 740
	fmul	f2, f2, f3	! line 740
	fadd	f2, f5, f2	! line 740
	lw	s1, 36(s0)	! line 740
	flw	f5, 4(s1)	! line 740
	fmul	f2, f2, f5	! line 740
	fadd	f2, f7, f2	! line 739-740
	fmul	f0, f0, f4	! line 741
	fmul	f1, f1, f3	! line 741
	fadd	f0, f0, f1	! line 741
	lw	s0, 36(s0)	! line 741
	flw	f1, 8(s0)	! line 741
	fmul	f0, f0, f1	! line 741
	fadd	f0, f2, f0	! line 739-741
	fhalf	f0, f0	! line 738-741
	fadd	f0, f6, f0	! line 738-741
	ret
solver_second.2712:
	lw	s2, 4(t6)	! line 0
	flw	f3, 0(s1)	! line 752
	flw	f4, 4(s1)	! line 752
	flw	f5, 8(s1)	! line 752
	sw	s2, -4(sp)	! line 752
	fsw	f2, -8(sp)	! line 752
	fsw	f1, -12(sp)	! line 752
	fsw	f0, -16(sp)	! line 752
	sw	s0, -20(sp)	! line 752
	sw	s1, -24(sp)	! line 752
	mv	tmp, ra	! line 752
	fmv	f2, f5	! line 752
	fmv	f1, f4	! line 752
	fmv	f0, f3	! line 752
	subi	sp, sp, 32	! line 752
	sw	tmp, 0(sp)	! line 752
	jal	ra, quadratic.2699	! line 752
	lw	tmp, 0(sp)	! line 752
	addi	sp, sp, 32	! line 752
	mv	ra, tmp	! line 752
	fiszero	s0, f0	! line 754
	li	s1, 0	! line 754-773
	bne	s0, s1, beq_else.10389	! line 754-773
	lw	s0, -24(sp)	! line 759
	flw	f1, 0(s0)	! line 759
	flw	f2, 4(s0)	! line 759
	flw	f3, 8(s0)	! line 759
	flw	f4, -16(sp)	! line 759
	flw	f5, -12(sp)	! line 759
	flw	f6, -8(sp)	! line 759
	lw	s0, -20(sp)	! line 759
	fsw	f0, -28(sp)	! line 759
	mv	tmp, ra	! line 759
	fmv	f0, f1	! line 759
	fmv	f1, f2	! line 759
	fmv	f2, f3	! line 759
	fmv	f3, f4	! line 759
	fmv	f4, f5	! line 759
	fmv	f5, f6	! line 759
	subi	sp, sp, 32	! line 759
	sw	tmp, 0(sp)	! line 759
	jal	ra, bilinear.2704	! line 759
	lw	tmp, 0(sp)	! line 759
	addi	sp, sp, 32	! line 759
	mv	ra, tmp	! line 759
	flw	f1, -16(sp)	! line 761
	flw	f2, -12(sp)	! line 761
	flw	f3, -8(sp)	! line 761
	lw	s0, -20(sp)	! line 761
	fsw	f0, -32(sp)	! line 761
	mv	tmp, ra	! line 761
	fmv	f0, f1	! line 761
	fmv	f1, f2	! line 761
	fmv	f2, f3	! line 761
	subi	sp, sp, 40	! line 761
	sw	tmp, 0(sp)	! line 761
	jal	ra, quadratic.2699	! line 761
	lw	tmp, 0(sp)	! line 761
	addi	sp, sp, 40	! line 761
	mv	ra, tmp	! line 761
	lw	s0, -20(sp)	! line 762-772
	lw	s1, 4(s0)	! line 762-772
	li	s2, 3	! line 762
	bne	s1, s2, beq_else.10390	! line 762
	la	tmp, l.8084
	flw	f1, 0(tmp)	! line 762
	fsub	f0, f0, f1	! line 762
	jal	x0, beq_cont.10391	! line 762
beq_else.10390:
beq_cont.10391:
	flw	f1, -32(sp)	! line 764
	fsqr	f2, f1	! line 764
	flw	f3, -28(sp)	! line 764
	fmul	f0, f3, f0	! line 764
	fsub	f0, f2, f0	! line 764
	fispos	s1, f0	! line 766
	li	s2, 0	! line 766-772
	bne	s1, s2, beq_else.10392	! line 766-772
	li	s0, 0	! line 772
	ret
beq_else.10392:
	fsqrt	f0, f0	! line 767
	lw	s0, 24(s0)	! line 768-769
	li	s1, 0	! line 768
	bne	s0, s1, beq_else.10393	! line 768
	fneg	f0, f0	! line 768
	jal	x0, beq_cont.10394	! line 768
beq_else.10393:
beq_cont.10394:
	fsub	f0, f0, f1	! line 769
	finv	f1, f3	! line 769
	fmul	f0, f0, f1	! line 769
	lw	s0, -4(sp)	! line 769
	fsw	f0, 0(s0)	! line 769
	li	s0, 1	! line 769
	ret
beq_else.10389:
	li	s0, 0	! line 755
	ret
solver.2718:
	lw	t0, 16(t6)	! line 0
	lw	t1, 12(t6)	! line 0
	lw	t2, 8(t6)	! line 0
	lw	t3, 4(t6)	! line 0
	slli	s0, s0, 2	! line 778
	add	s0, t3, s0	! line 778
	lw	s0, 0(s0)	! line 778
	flw	f0, 0(s2)	! line 780
	lw	t3, 20(s0)	! line 780
	flw	f1, 0(t3)	! line 780
	fsub	f0, f0, f1	! line 780
	li	t3, 1	! line 781
	flw	f1, 4(s2)	! line 781
	lw	t4, 20(s0)	! line 781
	flw	f2, 4(t4)	! line 781
	fsub	f1, f1, f2	! line 781
	li	t4, 2	! line 782
	flw	f2, 8(s2)	! line 782
	lw	s2, 20(s0)	! line 782
	flw	f3, 8(s2)	! line 782
	fsub	f2, f2, f3	! line 782
	lw	s2, 4(s0)	! line 783-787
	bne	s2, t3, beq_else.10395	! line 138
	mv	t6, t2	! line 785
	lw	t5, 0(t6)	! line 785
	jalr	x0, t5, 0	! line 785
beq_else.10395:
	bne	s2, t4, beq_else.10396	! line 786-787
	mv	t6, t0	! line 786
	lw	t5, 0(t6)	! line 786
	jalr	x0, t5, 0	! line 786
beq_else.10396:
	mv	t6, t1	! line 787
	lw	t5, 0(t6)	! line 787
	jalr	x0, t5, 0	! line 787
solver_rect_fast.2722:
	lw	t0, 4(t6)	! line 0
	flw	f3, 0(s2)	! line 795
	fsub	f3, f3, f0	! line 795
	flw	f4, 4(s2)	! line 795
	fmul	f3, f3, f4	! line 795
	flw	f4, 4(s1)	! line 797
	fmul	f4, f4, f3	! line 797
	fadd	f4, f4, f1	! line 797
	fabs	f4, f4	! line 797
	lw	t1, 16(s0)	! line 797
	flw	f5, 4(t1)	! line 797
	fless	t1, f4, f5	! line 797
	li	t2, 0	! line 797-801
	bne	t1, t2, beq_else.10397	! line 797-801
	li	t1, 0	! line 801
	jal	x0, beq_cont.10398	! line 797-801
beq_else.10397:
	flw	f4, 8(s1)	! line 798
	fmul	f4, f4, f3	! line 798
	fadd	f4, f4, f2	! line 798
	fabs	f4, f4	! line 798
	lw	t1, 16(s0)	! line 798
	flw	f5, 8(t1)	! line 798
	fless	t1, f4, f5	! line 798
	li	t2, 0	! line 798-800
	bne	t1, t2, beq_else.10399	! line 798-800
	li	t1, 0	! line 800
	jal	x0, beq_cont.10400	! line 798-800
beq_else.10399:
	flw	f4, 4(s2)	! line 799
	fiszero	t1, f4	! line 799
	xori	t1, t1, 1	! line 799
beq_cont.10400:
beq_cont.10398:
	li	t2, 0	! line 796-823
	bne	t1, t2, beq_else.10401	! line 796-823
	flw	f3, 8(s2)	! line 804
	fsub	f3, f3, f1	! line 804
	flw	f4, 12(s2)	! line 804
	fmul	f3, f3, f4	! line 804
	flw	f4, 0(s1)	! line 806
	fmul	f4, f4, f3	! line 806
	fadd	f4, f4, f0	! line 806
	fabs	f4, f4	! line 806
	lw	t1, 16(s0)	! line 806
	flw	f5, 0(t1)	! line 806
	fless	t1, f4, f5	! line 806
	li	t2, 0	! line 806-810
	bne	t1, t2, beq_else.10402	! line 806-810
	li	t1, 0	! line 810
	jal	x0, beq_cont.10403	! line 806-810
beq_else.10402:
	flw	f4, 8(s1)	! line 807
	fmul	f4, f4, f3	! line 807
	fadd	f4, f4, f2	! line 807
	fabs	f4, f4	! line 807
	lw	t1, 16(s0)	! line 807
	flw	f5, 8(t1)	! line 807
	fless	t1, f4, f5	! line 807
	li	t2, 0	! line 807-809
	bne	t1, t2, beq_else.10404	! line 807-809
	li	t1, 0	! line 809
	jal	x0, beq_cont.10405	! line 807-809
beq_else.10404:
	flw	f4, 12(s2)	! line 808
	fiszero	t1, f4	! line 808
	xori	t1, t1, 1	! line 808
beq_cont.10405:
beq_cont.10403:
	li	t2, 0	! line 805-823
	bne	t1, t2, beq_else.10406	! line 805-823
	flw	f3, 16(s2)	! line 813
	fsub	f2, f3, f2	! line 813
	flw	f3, 20(s2)	! line 813
	fmul	f2, f2, f3	! line 813
	flw	f3, 0(s1)	! line 815
	fmul	f3, f3, f2	! line 815
	fadd	f0, f3, f0	! line 815
	fabs	f0, f0	! line 815
	lw	t1, 16(s0)	! line 815
	flw	f3, 0(t1)	! line 815
	fless	t1, f0, f3	! line 815
	li	t2, 0	! line 815-819
	bne	t1, t2, beq_else.10407	! line 815-819
	li	s0, 0	! line 819
	jal	x0, beq_cont.10408	! line 815-819
beq_else.10407:
	flw	f0, 4(s1)	! line 816
	fmul	f0, f0, f2	! line 816
	fadd	f0, f0, f1	! line 816
	fabs	f0, f0	! line 816
	lw	s0, 16(s0)	! line 816
	flw	f1, 4(s0)	! line 816
	fless	s0, f0, f1	! line 816
	li	s1, 0	! line 816-818
	bne	s0, s1, beq_else.10409	! line 816-818
	li	s0, 0	! line 818
	jal	x0, beq_cont.10410	! line 816-818
beq_else.10409:
	flw	f0, 20(s2)	! line 817
	fiszero	s0, f0	! line 817
	xori	s0, s0, 1	! line 817
beq_cont.10410:
beq_cont.10408:
	li	s1, 0	! line 814-823
	bne	s0, s1, beq_else.10411	! line 814-823
	li	s0, 0	! line 823
	ret
beq_else.10411:
	fsw	f2, 0(t0)	! line 821
	li	s0, 3	! line 821
	ret
beq_else.10406:
	fsw	f3, 0(t0)	! line 812
	li	s0, 2	! line 812
	ret
beq_else.10401:
	fsw	f3, 0(t0)	! line 803
	li	s0, 1	! line 803
	ret
solver_surface_fast.2729:
	lw	s0, 4(t6)	! line 0
	flw	f3, 0(s1)	! line 828
	fisneg	s2, f3	! line 828
	li	t0, 0	! line 828-832
	bne	s2, t0, beq_else.10412	! line 828-832
	li	s0, 0	! line 832
	ret
beq_else.10412:
	flw	f3, 4(s1)	! line 830
	fmul	f0, f3, f0	! line 830
	flw	f3, 8(s1)	! line 830
	fmul	f1, f3, f1	! line 830
	fadd	f0, f0, f1	! line 830
	flw	f1, 12(s1)	! line 830
	fmul	f1, f1, f2	! line 830
	fadd	f0, f0, f1	! line 830
	fsw	f0, 0(s0)	! line 829-830
	li	s0, 1	! line 831
	ret
solver_second_fast.2735:
	lw	s2, 4(t6)	! line 0
	flw	f3, 0(s1)	! line 838
	fiszero	t0, f3	! line 839
	li	t1, 0	! line 839-852
	bne	t0, t1, beq_else.10413	! line 839-852
	flw	f4, 4(s1)	! line 842
	fmul	f4, f4, f0	! line 842
	flw	f5, 8(s1)	! line 842
	fmul	f5, f5, f1	! line 842
	fadd	f4, f4, f5	! line 842
	flw	f5, 12(s1)	! line 842
	fmul	f5, f5, f2	! line 842
	fadd	f4, f4, f5	! line 842
	sw	s2, -4(sp)	! line 843
	sw	s1, -8(sp)	! line 843
	fsw	f3, -12(sp)	! line 843
	fsw	f4, -16(sp)	! line 843
	sw	s0, -20(sp)	! line 843
	mv	tmp, ra	! line 843
	subi	sp, sp, 24	! line 843
	sw	tmp, 0(sp)	! line 843
	jal	ra, quadratic.2699	! line 843
	lw	tmp, 0(sp)	! line 843
	addi	sp, sp, 24	! line 843
	mv	ra, tmp	! line 843
	lw	s0, -20(sp)	! line 844-852
	lw	s1, 4(s0)	! line 844-852
	li	s2, 3	! line 844
	bne	s1, s2, beq_else.10414	! line 844
	la	tmp, l.8084
	flw	f1, 0(tmp)	! line 844
	fsub	f0, f0, f1	! line 844
	jal	x0, beq_cont.10415	! line 844
beq_else.10414:
beq_cont.10415:
	flw	f1, -16(sp)	! line 845
	fsqr	f2, f1	! line 845
	flw	f3, -12(sp)	! line 845
	fmul	f0, f3, f0	! line 845
	fsub	f0, f2, f0	! line 845
	fispos	s1, f0	! line 846
	li	s2, 0	! line 846-852
	bne	s1, s2, beq_else.10416	! line 846-852
	li	s0, 0	! line 852
	ret
beq_else.10416:
	lw	s0, 24(s0)	! line 847-851
	bne	s0, s2, beq_else.10417	! line 847-850
	fsqrt	f0, f0	! line 850
	fsub	f0, f1, f0	! line 850
	lw	s0, -8(sp)	! line 850
	flw	f1, 16(s0)	! line 850
	fmul	f0, f0, f1	! line 850
	lw	s0, -4(sp)	! line 850
	fsw	f0, 0(s0)	! line 850
	jal	x0, beq_cont.10418	! line 847-850
beq_else.10417:
	fsqrt	f0, f0	! line 848
	fadd	f0, f0, f1	! line 848
	lw	s0, -8(sp)	! line 848
	flw	f1, 16(s0)	! line 848
	fmul	f0, f0, f1	! line 848
	lw	s0, -4(sp)	! line 848
	fsw	f0, 0(s0)	! line 848
beq_cont.10418:
	li	s0, 1	! line 851
	ret
beq_else.10413:
	li	s0, 0	! line 840
	ret
solver_fast.2741:
	lw	t1, 16(t6)	! line 0
	lw	t2, 12(t6)	! line 0
	lw	t3, 8(t6)	! line 0
	lw	t4, 4(t6)	! line 0
	slli	t5, s0, 2	! line 857
	add	t4, t4, t5	! line 857
	lw	t4, 0(t4)	! line 857
	flw	f0, 0(t0)	! line 858
	lw	t5, 20(t4)	! line 858
	flw	f1, 0(t5)	! line 858
	fsub	f0, f0, f1	! line 858
	li	t5, 1	! line 859
	flw	f1, 4(t0)	! line 859
	lw	t6, 20(t4)	! line 859
	flw	f2, 4(t6)	! line 859
	fsub	f1, f1, f2	! line 859
	li	t6, 2	! line 860
	flw	f2, 8(t0)	! line 860
	lw	t0, 20(t4)	! line 860
	flw	f3, 8(t0)	! line 860
	fsub	f2, f2, f3	! line 860
	slli	s0, s0, 2	! line 862
	add	s0, s2, s0	! line 862
	lw	s2, 0(s0)	! line 862
	lw	s0, 4(t4)	! line 863-869
	bne	s0, t5, beq_else.10419	! line 138
	mv	s0, t4	! line 865
	mv	t6, t3	! line 865
	lw	t5, 0(t6)	! line 865
	jalr	x0, t5, 0	! line 865
beq_else.10419:
	bne	s0, t6, beq_else.10420	! line 866-869
	mv	s1, s2	! line 867
	mv	s0, t4	! line 867
	mv	t6, t1	! line 867
	lw	t5, 0(t6)	! line 867
	jalr	x0, t5, 0	! line 867
beq_else.10420:
	mv	s1, s2	! line 869
	mv	s0, t4	! line 869
	mv	t6, t2	! line 869
	lw	t5, 0(t6)	! line 869
	jalr	x0, t5, 0	! line 869
solver_surface_fast2.2745:
	lw	s0, 4(t6)	! line 0
	flw	f0, 0(s1)	! line 877
	fisneg	t0, f0	! line 877
	li	t1, 0	! line 877-880
	bne	t0, t1, beq_else.10421	! line 877-880
	li	s0, 0	! line 880
	ret
beq_else.10421:
	flw	f0, 0(s1)	! line 878
	flw	f1, 12(s2)	! line 878
	fmul	f0, f0, f1	! line 878
	fsw	f0, 0(s0)	! line 878
	li	s0, 1	! line 879
	ret
solver_second_fast2.2752:
	lw	t0, 4(t6)	! line 0
	flw	f3, 0(s1)	! line 886
	fiszero	t1, f3	! line 887
	li	t2, 0	! line 887-899
	bne	t1, t2, beq_else.10422	! line 887-899
	flw	f4, 4(s1)	! line 890
	fmul	f0, f4, f0	! line 890
	flw	f4, 8(s1)	! line 890
	fmul	f1, f4, f1	! line 890
	fadd	f0, f0, f1	! line 890
	flw	f1, 12(s1)	! line 890
	fmul	f1, f1, f2	! line 890
	fadd	f0, f0, f1	! line 890
	flw	f1, 12(s2)	! line 891
	fsqr	f2, f0	! line 892
	fmul	f1, f3, f1	! line 892
	fsub	f1, f2, f1	! line 892
	fispos	s2, f1	! line 893
	li	t1, 0	! line 893-899
	bne	s2, t1, beq_else.10423	! line 893-899
	li	s0, 0	! line 899
	ret
beq_else.10423:
	lw	s0, 24(s0)	! line 894-898
	bne	s0, t1, beq_else.10424	! line 894-897
	fsqrt	f1, f1	! line 897
	fsub	f0, f0, f1	! line 897
	flw	f1, 16(s1)	! line 897
	fmul	f0, f0, f1	! line 897
	fsw	f0, 0(t0)	! line 897
	jal	x0, beq_cont.10425	! line 894-897
beq_else.10424:
	fsqrt	f1, f1	! line 895
	fadd	f0, f1, f0	! line 895
	flw	f1, 16(s1)	! line 895
	fmul	f0, f0, f1	! line 895
	fsw	f0, 0(t0)	! line 895
beq_cont.10425:
	li	s0, 1	! line 898
	ret
beq_else.10422:
	li	s0, 0	! line 888
	ret
solver_fast2.2759:
	lw	t0, 16(t6)	! line 0
	lw	t1, 12(t6)	! line 0
	lw	t2, 8(t6)	! line 0
	lw	t3, 4(t6)	! line 0
	slli	t4, s0, 2	! line 904
	add	t3, t3, t4	! line 904
	lw	t3, 0(t3)	! line 904
	lw	t4, 40(t3)	! line 905-917
	flw	f0, 0(t4)	! line 906
	li	t5, 1	! line 907
	flw	f1, 4(t4)	! line 907
	li	t6, 2	! line 908
	flw	f2, 8(t4)	! line 908
	slli	s0, s0, 2	! line 910
	add	s0, s2, s0	! line 910
	lw	s2, 0(s0)	! line 910
	lw	s0, 4(t3)	! line 911-917
	bne	s0, t5, beq_else.10426	! line 138
	mv	s0, t3	! line 913
	mv	t6, t2	! line 913
	lw	t5, 0(t6)	! line 913
	jalr	x0, t5, 0	! line 913
beq_else.10426:
	bne	s0, t6, beq_else.10427	! line 914-917
	mv	s1, s2	! line 915
	mv	s0, t3	! line 915
	mv	t6, t0	! line 915
	mv	s2, t4	! line 915
	lw	t5, 0(t6)	! line 915
	jalr	x0, t5, 0	! line 915
beq_else.10427:
	mv	s1, s2	! line 917
	mv	s0, t3	! line 917
	mv	t6, t1	! line 917
	mv	s2, t4	! line 917
	lw	t5, 0(t6)	! line 917
	jalr	x0, t5, 0	! line 917
setup_rect_table.2762:
	li	s2, 6	! line 924
	la	tmp, l.8101
	flw	f0, 0(tmp)	! line 924
	sw	s1, -4(sp)	! line 924
	sw	s0, -8(sp)	! line 924
	mv	tmp, ra	! line 924
	mv	s0, s2	! line 924
	subi	sp, sp, 16	! line 924
	sw	tmp, 0(sp)	! line 924
	jal	ra, min_caml_create_float_array	! line 924
	lw	tmp, 0(sp)	! line 924
	addi	sp, sp, 16	! line 924
	mv	ra, tmp	! line 924
	lw	s1, -8(sp)	! line 926
	flw	f0, 0(s1)	! line 926
	fiszero	s2, f0	! line 926
	li	t0, 0	! line 926-933
	bne	s2, t0, beq_else.10428	! line 926-933
	lw	s2, -4(sp)	! line 930-932
	lw	t0, 24(s2)	! line 930-932
	flw	f0, 0(s1)	! line 930
	fisneg	t1, f0	! line 930
	xor	t0, t0, t1	! line 930
	lw	t1, 16(s2)	! line 930
	flw	f0, 0(t1)	! line 930
	sw	s0, -12(sp)	! line 930
	mv	tmp, ra	! line 930
	mv	s0, t0	! line 930
	subi	sp, sp, 16	! line 930
	sw	tmp, 0(sp)	! line 930
	jal	ra, fneg_cond.2540	! line 930
	lw	tmp, 0(sp)	! line 930
	addi	sp, sp, 16	! line 930
	mv	ra, tmp	! line 930
	lw	s0, -12(sp)	! line 930
	fsw	f0, 0(s0)	! line 930
	la	tmp, l.8084
	flw	f0, 0(tmp)	! line 932
	lw	s1, -8(sp)	! line 932
	flw	f1, 0(s1)	! line 932
	finv	f1, f1	! line 932
	fmul	f0, f0, f1	! line 932
	fsw	f0, 4(s0)	! line 932
	jal	x0, beq_cont.10429	! line 926-933
beq_else.10428:
	la	tmp, l.8101
	flw	f0, 0(tmp)	! line 927
	fsw	f0, 4(s0)	! line 927
beq_cont.10429:
	flw	f0, 4(s1)	! line 934
	fiszero	s2, f0	! line 934
	li	t0, 0	! line 934-939
	bne	s2, t0, beq_else.10430	! line 934-939
	lw	s2, -4(sp)	! line 937
	lw	t0, 24(s2)	! line 937
	flw	f0, 4(s1)	! line 937
	fisneg	t1, f0	! line 937
	xor	t0, t0, t1	! line 937
	lw	t1, 16(s2)	! line 937
	flw	f0, 4(t1)	! line 937
	sw	s0, -12(sp)	! line 937
	mv	tmp, ra	! line 937
	mv	s0, t0	! line 937
	subi	sp, sp, 16	! line 937
	sw	tmp, 0(sp)	! line 937
	jal	ra, fneg_cond.2540	! line 937
	lw	tmp, 0(sp)	! line 937
	addi	sp, sp, 16	! line 937
	mv	ra, tmp	! line 937
	lw	s0, -12(sp)	! line 937
	fsw	f0, 8(s0)	! line 937
	la	tmp, l.8084
	flw	f0, 0(tmp)	! line 938
	lw	s1, -8(sp)	! line 938
	flw	f1, 4(s1)	! line 938
	finv	f1, f1	! line 938
	fmul	f0, f0, f1	! line 938
	fsw	f0, 12(s0)	! line 938
	jal	x0, beq_cont.10431	! line 934-939
beq_else.10430:
	la	tmp, l.8101
	flw	f0, 0(tmp)	! line 935
	fsw	f0, 12(s0)	! line 935
beq_cont.10431:
	flw	f0, 8(s1)	! line 940
	fiszero	s2, f0	! line 940
	li	t0, 0	! line 940-945
	bne	s2, t0, beq_else.10432	! line 940-945
	lw	s2, -4(sp)	! line 943
	lw	t0, 24(s2)	! line 943
	flw	f0, 8(s1)	! line 943
	fisneg	t1, f0	! line 943
	xor	t0, t0, t1	! line 943
	lw	s2, 16(s2)	! line 943
	flw	f0, 8(s2)	! line 943
	sw	s0, -12(sp)	! line 943
	mv	tmp, ra	! line 943
	mv	s0, t0	! line 943
	subi	sp, sp, 16	! line 943
	sw	tmp, 0(sp)	! line 943
	jal	ra, fneg_cond.2540	! line 943
	lw	tmp, 0(sp)	! line 943
	addi	sp, sp, 16	! line 943
	mv	ra, tmp	! line 943
	lw	s0, -12(sp)	! line 943
	fsw	f0, 16(s0)	! line 943
	la	tmp, l.8084
	flw	f0, 0(tmp)	! line 944
	lw	s1, -8(sp)	! line 944
	flw	f1, 8(s1)	! line 944
	finv	f1, f1	! line 944
	fmul	f0, f0, f1	! line 944
	fsw	f0, 20(s0)	! line 944
	jal	x0, beq_cont.10433	! line 940-945
beq_else.10432:
	la	tmp, l.8101
	flw	f0, 0(tmp)	! line 941
	fsw	f0, 20(s0)	! line 941
beq_cont.10433:
	ret
setup_surface_table.2765:
	li	s2, 4	! line 951
	la	tmp, l.8101
	flw	f0, 0(tmp)	! line 951
	sw	s1, -4(sp)	! line 951
	sw	s0, -8(sp)	! line 951
	mv	tmp, ra	! line 951
	mv	s0, s2	! line 951
	subi	sp, sp, 16	! line 951
	sw	tmp, 0(sp)	! line 951
	jal	ra, min_caml_create_float_array	! line 951
	lw	tmp, 0(sp)	! line 951
	addi	sp, sp, 16	! line 951
	mv	ra, tmp	! line 951
	lw	s1, -8(sp)	! line 953
	flw	f0, 0(s1)	! line 953
	lw	s2, -4(sp)	! line 953
	lw	t0, 16(s2)	! line 953
	flw	f1, 0(t0)	! line 953
	fmul	f0, f0, f1	! line 953
	flw	f1, 4(s1)	! line 953
	lw	t0, 16(s2)	! line 953
	flw	f2, 4(t0)	! line 953
	fmul	f1, f1, f2	! line 953
	fadd	f0, f0, f1	! line 953
	flw	f1, 8(s1)	! line 953
	lw	s1, 16(s2)	! line 953
	flw	f2, 8(s1)	! line 953
	fmul	f1, f1, f2	! line 953
	fadd	f0, f0, f1	! line 953
	fispos	s1, f0	! line 955
	li	t0, 0	! line 955-963
	bne	s1, t0, beq_else.10434	! line 955-963
	la	tmp, l.8101
	flw	f0, 0(tmp)	! line 963
	fsw	f0, 0(s0)	! line 963
	jal	x0, beq_cont.10435	! line 955-963
beq_else.10434:
	la	tmp, l.8131
	flw	f1, 0(tmp)	! line 957
	finv	f2, f0	! line 957
	fmul	f1, f1, f2	! line 957
	fsw	f1, 0(s0)	! line 957
	lw	s1, 16(s2)	! line 959
	flw	f1, 0(s1)	! line 959
	finv	f2, f0	! line 959
	fmul	f1, f1, f2	! line 959
	fneg	f1, f1	! line 959
	fsw	f1, 4(s0)	! line 959
	lw	s1, 16(s2)	! line 960
	flw	f1, 4(s1)	! line 960
	finv	f2, f0	! line 960
	fmul	f1, f1, f2	! line 960
	fneg	f1, f1	! line 960
	fsw	f1, 8(s0)	! line 960
	lw	s1, 16(s2)	! line 961
	flw	f1, 8(s1)	! line 961
	finv	f0, f0	! line 961
	fmul	f0, f1, f0	! line 961
	fneg	f0, f0	! line 961
	fsw	f0, 12(s0)	! line 961
beq_cont.10435:
	ret
setup_second_table.2768:
	li	s2, 5	! line 970
	la	tmp, l.8101
	flw	f0, 0(tmp)	! line 970
	sw	s1, -4(sp)	! line 970
	sw	s0, -8(sp)	! line 970
	mv	tmp, ra	! line 970
	mv	s0, s2	! line 970
	subi	sp, sp, 16	! line 970
	sw	tmp, 0(sp)	! line 970
	jal	ra, min_caml_create_float_array	! line 970
	lw	tmp, 0(sp)	! line 970
	addi	sp, sp, 16	! line 970
	mv	ra, tmp	! line 970
	lw	s1, -8(sp)	! line 972
	flw	f0, 0(s1)	! line 972
	flw	f1, 4(s1)	! line 972
	flw	f2, 8(s1)	! line 972
	lw	s2, -4(sp)	! line 972
	sw	s0, -12(sp)	! line 972
	mv	tmp, ra	! line 972
	mv	s0, s2	! line 972
	subi	sp, sp, 16	! line 972
	sw	tmp, 0(sp)	! line 972
	jal	ra, quadratic.2699	! line 972
	lw	tmp, 0(sp)	! line 972
	addi	sp, sp, 16	! line 972
	mv	ra, tmp	! line 972
	lw	s0, -8(sp)	! line 973
	flw	f1, 0(s0)	! line 973
	lw	s1, -4(sp)	! line 973
	lw	s2, 16(s1)	! line 973
	flw	f2, 0(s2)	! line 973
	fmul	f1, f1, f2	! line 973
	fneg	f1, f1	! line 973
	flw	f2, 4(s0)	! line 974
	lw	s2, 16(s1)	! line 974
	flw	f3, 4(s2)	! line 974
	fmul	f2, f2, f3	! line 974
	fneg	f2, f2	! line 974
	flw	f3, 8(s0)	! line 975
	lw	s2, 16(s1)	! line 975
	flw	f4, 8(s2)	! line 975
	fmul	f3, f3, f4	! line 975
	fneg	f3, f3	! line 975
	lw	s2, -12(sp)	! line 977
	fsw	f0, 0(s2)	! line 977
	lw	t0, 12(s1)	! line 980-992
	li	t1, 0	! line 980
	bne	t0, t1, beq_else.10436	! line 980-988
	fsw	f1, 4(s2)	! line 985
	fsw	f2, 8(s2)	! line 986
	fsw	f3, 12(s2)	! line 987
	jal	x0, beq_cont.10437	! line 980-988
beq_else.10436:
	flw	f4, 8(s0)	! line 981
	lw	t0, 36(s1)	! line 981
	flw	f5, 4(t0)	! line 981
	fmul	f4, f4, f5	! line 981
	flw	f5, 4(s0)	! line 981
	lw	t0, 36(s1)	! line 981
	flw	f6, 8(t0)	! line 981
	fmul	f5, f5, f6	! line 981
	fadd	f4, f4, f5	! line 981
	fhalf	f4, f4	! line 981
	fsub	f1, f1, f4	! line 981
	fsw	f1, 4(s2)	! line 981
	flw	f1, 8(s0)	! line 982
	lw	t0, 36(s1)	! line 982
	flw	f4, 0(t0)	! line 982
	fmul	f1, f1, f4	! line 982
	flw	f4, 0(s0)	! line 982
	lw	t0, 36(s1)	! line 982
	flw	f5, 8(t0)	! line 982
	fmul	f4, f4, f5	! line 982
	fadd	f1, f1, f4	! line 982
	fhalf	f1, f1	! line 982
	fsub	f1, f2, f1	! line 982
	fsw	f1, 8(s2)	! line 982
	flw	f1, 4(s0)	! line 983
	lw	t0, 36(s1)	! line 983
	flw	f2, 0(t0)	! line 983
	fmul	f1, f1, f2	! line 983
	flw	f2, 0(s0)	! line 983
	lw	s0, 36(s1)	! line 983
	flw	f4, 4(s0)	! line 983
	fmul	f2, f2, f4	! line 983
	fadd	f1, f1, f2	! line 983
	fhalf	f1, f1	! line 983
	fsub	f1, f3, f1	! line 983
	fsw	f1, 12(s2)	! line 983
beq_cont.10437:
	fiszero	s0, f0	! line 989
	li	s1, 0	! line 989-991
	bne	s0, s1, beq_else.10438	! line 989-991
	la	tmp, l.8084
	flw	f1, 0(tmp)	! line 990
	finv	f0, f0	! line 990
	fmul	f0, f1, f0	! line 990
	fsw	f0, 16(s2)	! line 990
	jal	x0, beq_cont.10439	! line 989-991
beq_else.10438:
beq_cont.10439:
	mv	s0, s2	! line 992
	ret
iter_setup_dirvec_constants.2771:
	lw	t0, 4(t6)	! line 0
	mv	t1, hp	! line 997-2189
	addi	hp, hp, 8	! line 997-2189
	sw	s1, 4(t1)	! line 997-2189
	sw	s0, 0(t1)	! line 997-2189
	li	t2, 0	! line 998
	blt	s2, t2, bge_else.10440	! line 998-1011
	slli	t2, s2, 2	! line 999
	add	t0, t0, t2	! line 999
	lw	t0, 0(t0)	! line 999
	lw	t2, 4(t0)	! line 1000-1010
	li	t3, 1	! line 1003
	sw	t1, -4(sp)	! line 1003-1008
	sw	t6, -8(sp)	! line 1003-1008
	bne	t2, t3, beq_else.10441	! line 1003-1008
	sw	s1, -12(sp)	! line 1004
	sw	s2, -16(sp)	! line 1004
	mv	tmp, ra	! line 1004
	mv	s1, t0	! line 1004
	subi	sp, sp, 24	! line 1004
	sw	tmp, 0(sp)	! line 1004
	jal	ra, setup_rect_table.2762	! line 1004
	lw	tmp, 0(sp)	! line 1004
	addi	sp, sp, 24	! line 1004
	mv	ra, tmp	! line 1004
	lw	s1, -16(sp)	! line 1004
	slli	s2, s1, 2	! line 1004
	lw	t0, -12(sp)	! line 1004
	add	s2, t0, s2	! line 1004
	sw	s0, 0(s2)	! line 1004
	jal	x0, beq_cont.10442	! line 1003-1008
beq_else.10441:
	li	t3, 2	! line 1005
	bne	t2, t3, beq_else.10443	! line 1005-1008
	sw	s1, -12(sp)	! line 1006
	sw	s2, -16(sp)	! line 1006
	mv	tmp, ra	! line 1006
	mv	s1, t0	! line 1006
	subi	sp, sp, 24	! line 1006
	sw	tmp, 0(sp)	! line 1006
	jal	ra, setup_surface_table.2765	! line 1006
	lw	tmp, 0(sp)	! line 1006
	addi	sp, sp, 24	! line 1006
	mv	ra, tmp	! line 1006
	lw	s1, -16(sp)	! line 1006
	slli	s2, s1, 2	! line 1006
	lw	t0, -12(sp)	! line 1006
	add	s2, t0, s2	! line 1006
	sw	s0, 0(s2)	! line 1006
	jal	x0, beq_cont.10444	! line 1005-1008
beq_else.10443:
	sw	s1, -12(sp)	! line 1008
	sw	s2, -16(sp)	! line 1008
	mv	tmp, ra	! line 1008
	mv	s1, t0	! line 1008
	subi	sp, sp, 24	! line 1008
	sw	tmp, 0(sp)	! line 1008
	jal	ra, setup_second_table.2768	! line 1008
	lw	tmp, 0(sp)	! line 1008
	addi	sp, sp, 24	! line 1008
	mv	ra, tmp	! line 1008
	lw	s1, -16(sp)	! line 1008
	slli	s2, s1, 2	! line 1008
	lw	t0, -12(sp)	! line 1008
	add	s2, t0, s2	! line 1008
	sw	s0, 0(s2)	! line 1008
beq_cont.10444:
beq_cont.10442:
	subi	s1, s1, 1	! line 1010
	lw	s0, -4(sp)	! line 1010
	lw	t6, -8(sp)	! line 1010
	lw	t5, 0(t6)	! line 1010
	jalr	x0, t5, 0	! line 1010
bge_else.10440:
	ret
setup_dirvec_constants.2774:
	lw	s2, 8(t6)	! line 0
	lw	t6, 4(t6)	! line 0
	lw	s2, 0(s2)	! line 1015
	subi	s2, s2, 1	! line 1015
	lw	t5, 0(t6)	! line 1015
	jalr	x0, t5, 0	! line 1015
setup_startp_constants.2776:
	lw	s2, 4(t6)	! line 0
	li	t0, 0	! line 1021
	blt	s1, t0, bge_else.10446	! line 1021-1036
	slli	t0, s1, 2	! line 1022
	add	s2, s2, t0	! line 1022
	lw	s2, 0(s2)	! line 1022
	lw	t0, 40(s2)	! line 1023-1035
	lw	t1, 4(s2)	! line 327
	flw	f0, 0(s0)	! line 1025
	lw	t2, 20(s2)	! line 1025
	flw	f1, 0(t2)	! line 1025
	fsub	f0, f0, f1	! line 1025
	fsw	f0, 0(t0)	! line 1025
	flw	f0, 4(s0)	! line 1026
	lw	t2, 20(s2)	! line 1026
	flw	f1, 4(t2)	! line 1026
	fsub	f0, f0, f1	! line 1026
	fsw	f0, 4(t0)	! line 1026
	flw	f0, 8(s0)	! line 1027
	lw	t2, 20(s2)	! line 1027
	flw	f1, 8(t2)	! line 1027
	fsub	f0, f0, f1	! line 1027
	fsw	f0, 8(t0)	! line 1027
	li	t2, 2	! line 1028
	sw	s0, -4(sp)	! line 1028-1034
	sw	t6, -8(sp)	! line 1028-1034
	sw	s1, -12(sp)	! line 1028-1034
	bne	t1, t2, beq_else.10447	! line 1028-1034
	lw	s2, 16(s2)	! line 1029-1030
	flw	f0, 0(t0)	! line 1030
	flw	f1, 4(t0)	! line 1030
	flw	f2, 8(t0)	! line 1030
	sw	t0, -16(sp)	! line 1030
	mv	tmp, ra	! line 1030
	mv	s0, s2	! line 1030
	subi	sp, sp, 24	! line 1030
	sw	tmp, 0(sp)	! line 1030
	jal	ra, veciprod2.2565	! line 1030
	lw	tmp, 0(sp)	! line 1030
	addi	sp, sp, 24	! line 1030
	mv	ra, tmp	! line 1030
	lw	s0, -16(sp)	! line 1029-1030
	fsw	f0, 12(s0)	! line 1029-1030
	jal	x0, beq_cont.10448	! line 1028-1034
beq_else.10447:
	blt	t2, t1, bge_else.10449	! line 1031-1034
	jal	x0, bge_cont.10450	! line 1031-1034
bge_else.10449:
	flw	f0, 0(t0)	! line 1032
	flw	f1, 4(t0)	! line 1032
	flw	f2, 8(t0)	! line 1032
	sw	t0, -16(sp)	! line 1032
	sw	t1, -20(sp)	! line 1032
	mv	tmp, ra	! line 1032
	mv	s0, s2	! line 1032
	subi	sp, sp, 24	! line 1032
	sw	tmp, 0(sp)	! line 1032
	jal	ra, quadratic.2699	! line 1032
	lw	tmp, 0(sp)	! line 1032
	addi	sp, sp, 24	! line 1032
	mv	ra, tmp	! line 1032
	li	s0, 3	! line 1033
	lw	s1, -20(sp)	! line 1033
	bne	s1, s0, beq_else.10451	! line 1033
	la	tmp, l.8084
	flw	f1, 0(tmp)	! line 1033
	fsub	f0, f0, f1	! line 1033
	jal	x0, beq_cont.10452	! line 1033
beq_else.10451:
beq_cont.10452:
	lw	s0, -16(sp)	! line 1033
	fsw	f0, 12(s0)	! line 1033
bge_cont.10450:
beq_cont.10448:
	lw	s0, -12(sp)	! line 1035
	subi	s1, s0, 1	! line 1035
	lw	s0, -4(sp)	! line 1035
	lw	t6, -8(sp)	! line 1035
	lw	t5, 0(t6)	! line 1035
	jalr	x0, t5, 0	! line 1035
bge_else.10446:
	ret
setup_startp.2779:
	lw	s1, 12(t6)	! line 0
	lw	s2, 8(t6)	! line 0
	lw	t0, 4(t6)	! line 0
	sw	s0, -4(sp)	! line 1040
	sw	s2, -8(sp)	! line 1040
	sw	t0, -12(sp)	! line 1040
	mv	tmp, ra	! line 1040
	mv	t5, s1	! line 1040
	mv	s1, s0	! line 1040
	mv	s0, t5	! line 1040
	subi	sp, sp, 16	! line 1040
	sw	tmp, 0(sp)	! line 1040
	jal	ra, veccpy.2556	! line 1040
	lw	tmp, 0(sp)	! line 1040
	addi	sp, sp, 16	! line 1040
	mv	ra, tmp	! line 1040
	lw	s0, -12(sp)	! line 1041
	lw	s0, 0(s0)	! line 1041
	subi	s1, s0, 1	! line 1041
	lw	s0, -4(sp)	! line 1041
	lw	t6, -8(sp)	! line 1041
	lw	t5, 0(t6)	! line 1041
	jalr	x0, t5, 0	! line 1041
is_rect_outside.2781:
	fabs	f0, f0	! line 1051
	lw	s1, 16(s0)	! line 1051
	flw	f3, 0(s1)	! line 1051
	fless	s1, f0, f3	! line 1051
	li	s2, 0	! line 1051-1055
	bne	s1, s2, beq_else.10454	! line 1051-1055
	li	s1, 0	! line 1055
	jal	x0, beq_cont.10455	! line 1051-1055
beq_else.10454:
	fabs	f0, f1	! line 1052
	lw	s1, 16(s0)	! line 1052
	flw	f1, 4(s1)	! line 1052
	fless	s1, f0, f1	! line 1052
	li	s2, 0	! line 1052-1054
	bne	s1, s2, beq_else.10456	! line 1052-1054
	li	s1, 0	! line 1054
	jal	x0, beq_cont.10457	! line 1052-1054
beq_else.10456:
	fabs	f0, f2	! line 1053
	lw	s1, 16(s0)	! line 1053
	flw	f1, 8(s1)	! line 1053
	fless	s1, f0, f1	! line 1053
beq_cont.10457:
beq_cont.10455:
	li	s2, 0	! line 1050-1056
	bne	s1, s2, beq_else.10458	! line 1050-1056
	lw	s0, 24(s0)	! line 1056
	xori	s0, s0, 1	! line 1056
	ret
beq_else.10458:
	lw	s0, 24(s0)	! line 1056
	ret
is_plane_outside.2786:
	lw	s1, 16(s0)	! line 1061-1062
	sw	s0, -4(sp)	! line 1061
	mv	tmp, ra	! line 1061
	mv	s0, s1	! line 1061
	subi	sp, sp, 8	! line 1061
	sw	tmp, 0(sp)	! line 1061
	jal	ra, veciprod2.2565	! line 1061
	lw	tmp, 0(sp)	! line 1061
	addi	sp, sp, 8	! line 1061
	mv	ra, tmp	! line 1061
	lw	s0, -4(sp)	! line 1062
	lw	s0, 24(s0)	! line 1062
	fisneg	s1, f0	! line 1062
	xor	s0, s0, s1	! line 1062
	xori	s0, s0, 1	! line 1062
	ret
is_second_outside.2791:
	sw	s0, -4(sp)	! line 1067
	mv	tmp, ra	! line 1067
	subi	sp, sp, 8	! line 1067
	sw	tmp, 0(sp)	! line 1067
	jal	ra, quadratic.2699	! line 1067
	lw	tmp, 0(sp)	! line 1067
	addi	sp, sp, 8	! line 1067
	mv	ra, tmp	! line 1067
	lw	s0, -4(sp)	! line 1068-1069
	lw	s1, 4(s0)	! line 1068-1069
	li	s2, 3	! line 1068
	bne	s1, s2, beq_else.10459	! line 1068
	la	tmp, l.8084
	flw	f1, 0(tmp)	! line 1068
	fsub	f0, f0, f1	! line 1068
	jal	x0, beq_cont.10460	! line 1068
beq_else.10459:
beq_cont.10460:
	lw	s0, 24(s0)	! line 1069
	fisneg	s1, f0	! line 1069
	xor	s0, s0, s1	! line 1069
	xori	s0, s0, 1	! line 1069
	ret
is_outside.2796:
	lw	s1, 20(s0)	! line 1074-1083
	flw	f3, 0(s1)	! line 1074
	fsub	f0, f0, f3	! line 1074
	lw	s1, 20(s0)	! line 1075-1083
	li	s2, 1	! line 226
	flw	f3, 4(s1)	! line 1075
	fsub	f1, f1, f3	! line 1075
	lw	s1, 20(s0)	! line 1076-1083
	li	t0, 2	! line 236
	flw	f3, 8(s1)	! line 1076
	fsub	f2, f2, f3	! line 1076
	lw	s1, 4(s0)	! line 1077-1083
	bne	s1, s2, beq_else.10461	! line 138
	jal	x0, 	is_rect_outside.2781	! line 1079
beq_else.10461:
	bne	s1, t0, beq_else.10462	! line 1080-1083
	jal	x0, 	is_plane_outside.2786	! line 1081
beq_else.10462:
	jal	x0, 	is_second_outside.2791	! line 1083
check_all_inside.2801:
	lw	s2, 4(t6)	! line 0
	slli	t0, s0, 2	! line 1088
	add	t0, s1, t0	! line 1088
	lw	t0, 0(t0)	! line 1088
	li	t1, -1	! line 1089
	bne	t0, t1, beq_else.10463	! line 1089-1096
	li	s0, 1	! line 1090
	ret
beq_else.10463:
	slli	t0, t0, 2	! line 1092
	add	s2, s2, t0	! line 1092
	lw	s2, 0(s2)	! line 1092
	fsw	f2, -4(sp)	! line 1092
	fsw	f1, -8(sp)	! line 1092
	fsw	f0, -12(sp)	! line 1092
	sw	s1, -16(sp)	! line 1092
	sw	t6, -20(sp)	! line 1092
	sw	s0, -24(sp)	! line 1092
	mv	tmp, ra	! line 1092
	mv	s0, s2	! line 1092
	subi	sp, sp, 32	! line 1092
	sw	tmp, 0(sp)	! line 1092
	jal	ra, is_outside.2796	! line 1092
	lw	tmp, 0(sp)	! line 1092
	addi	sp, sp, 32	! line 1092
	mv	ra, tmp	! line 1092
	li	s1, 0	! line 1092-1095
	bne	s0, s1, beq_else.10464	! line 1092-1095
	lw	s0, -24(sp)	! line 1095
	addi	s0, s0, 1	! line 1095
	flw	f0, -12(sp)	! line 1095
	flw	f1, -8(sp)	! line 1095
	flw	f2, -4(sp)	! line 1095
	lw	s1, -16(sp)	! line 1095
	lw	t6, -20(sp)	! line 1095
	lw	t5, 0(t6)	! line 1095
	jalr	x0, t5, 0	! line 1095
beq_else.10464:
	li	s0, 0	! line 1093
	ret
shadow_check_and_group.2807:
	lw	s2, 32(t6)	! line 0
	lw	t0, 28(t6)	! line 0
	lw	t1, 24(t6)	! line 0
	lw	t2, 20(t6)	! line 0
	lw	t3, 16(t6)	! line 0
	lw	t4, 12(t6)	! line 0
	lw	t5, 8(t6)	! line 0
	sw	t3, -4(sp)	! line 0
	lw	t3, 4(t6)	! line 0
	sw	t3, -8(sp)	! line 1106
	slli	t3, s0, 2	! line 1106
	add	t3, s1, t3	! line 1106
	lw	t3, 0(t3)	! line 1106
	sw	s1, -12(sp)	! line 1106
	li	s1, -1	! line 1106
	bne	t3, s1, beq_else.10465	! line 1106-1131
	li	s0, 0	! line 1107
	ret
beq_else.10465:
	sw	t4, -16(sp)	! line 1110
	sw	t6, -20(sp)	! line 1110
	sw	s0, -24(sp)	! line 1110
	sw	t2, -28(sp)	! line 1110
	sw	t3, -32(sp)	! line 1110
	sw	t1, -36(sp)	! line 1110
	mv	tmp, ra	! line 1110
	mv	s1, s2	! line 1110
	mv	s0, t3	! line 1110
	mv	t6, t0	! line 1110
	mv	t0, t4	! line 1110
	mv	s2, t5	! line 1110
	subi	sp, sp, 40	! line 1110
	sw	tmp, 0(sp)	! line 1110
	lw	tmp, 0(t6)	! line 1110
	jalr	ra, tmp, 0	! line 1110
	lw	tmp, 0(sp)	! line 1110
	addi	sp, sp, 40	! line 1110
	mv	ra, tmp	! line 1110
	li	s1, 0	! line 1111
	lw	s2, -36(sp)	! line 1111
	flw	f0, 0(s2)	! line 1111
	bne	s0, s1, beq_else.10466	! line 1112
	li	s0, 0	! line 1112
	jal	x0, beq_cont.10467	! line 1112
beq_else.10466:
	la	tmp, l.8497
	flw	f1, 0(tmp)	! line 1112
	fless	s0, f0, f1	! line 1112
beq_cont.10467:
	li	s1, 0	! line 1112-1131
	bne	s0, s1, beq_else.10468	! line 1112-1131
	lw	s0, -32(sp)	! line 1128
	slli	s0, s0, 2	! line 1128
	lw	s2, -28(sp)	! line 1128
	add	s0, s2, s0	! line 1128
	lw	s0, 0(s0)	! line 1128
	lw	s0, 24(s0)	! line 1128
	bne	s0, s1, beq_else.10469	! line 157
	li	s0, 0	! line 1131
	ret
beq_else.10469:
	lw	s0, -24(sp)	! line 1129
	addi	s0, s0, 1	! line 1129
	lw	s1, -12(sp)	! line 1129
	lw	t6, -20(sp)	! line 1129
	lw	t5, 0(t6)	! line 1129
	jalr	x0, t5, 0	! line 1129
beq_else.10468:
	la	tmp, l.8498
	flw	f1, 0(tmp)	! line 1115
	fadd	f0, f1, f0	! line 1115
	lw	s0, -4(sp)	! line 1116
	flw	f1, 0(s0)	! line 1116
	fmul	f1, f1, f0	! line 1116
	lw	s2, -16(sp)	! line 1116
	flw	f2, 0(s2)	! line 1116
	fadd	f1, f1, f2	! line 1116
	flw	f2, 4(s0)	! line 1117
	fmul	f2, f2, f0	! line 1117
	flw	f3, 4(s2)	! line 1117
	fadd	f2, f2, f3	! line 1117
	flw	f3, 8(s0)	! line 1118
	fmul	f0, f3, f0	! line 1118
	flw	f3, 8(s2)	! line 1118
	fadd	f0, f0, f3	! line 1118
	lw	s0, -12(sp)	! line 1119
	lw	t6, -8(sp)	! line 1119
	mv	tmp, ra	! line 1119
	mv	t5, s1	! line 1119
	mv	s1, s0	! line 1119
	mv	s0, t5	! line 1119
	fmv	f15, f2	! line 1119
	fmv	f2, f0	! line 1119
	fmv	f0, f1	! line 1119
	fmv	f1, f15	! line 1119
	subi	sp, sp, 40	! line 1119
	sw	tmp, 0(sp)	! line 1119
	lw	tmp, 0(t6)	! line 1119
	jalr	ra, tmp, 0	! line 1119
	lw	tmp, 0(sp)	! line 1119
	addi	sp, sp, 40	! line 1119
	mv	ra, tmp	! line 1119
	li	s1, 0	! line 1119-1122
	bne	s0, s1, beq_else.10470	! line 1119-1122
	lw	s0, -24(sp)	! line 1122
	addi	s0, s0, 1	! line 1122
	lw	s1, -12(sp)	! line 1122
	lw	t6, -20(sp)	! line 1122
	lw	t5, 0(t6)	! line 1122
	jalr	x0, t5, 0	! line 1122
beq_else.10470:
	li	s0, 1	! line 1120
	ret
shadow_check_one_or_group.2810:
	lw	s2, 8(t6)	! line 0
	lw	t0, 4(t6)	! line 0
	slli	t1, s0, 2	! line 1136
	add	t1, s1, t1	! line 1136
	lw	t1, 0(t1)	! line 1136
	li	t2, -1	! line 1137
	bne	t1, t2, beq_else.10471	! line 1137-1146
	li	s0, 0	! line 1138
	ret
beq_else.10471:
	slli	t1, t1, 2	! line 1140
	add	t0, t0, t1	! line 1140
	lw	t0, 0(t0)	! line 1140
	li	t1, 0	! line 1141
	sw	s1, -4(sp)	! line 1141
	sw	t6, -8(sp)	! line 1141
	sw	s0, -12(sp)	! line 1141
	mv	tmp, ra	! line 1141
	mv	s1, t0	! line 1141
	mv	s0, t1	! line 1141
	mv	t6, s2	! line 1141
	subi	sp, sp, 16	! line 1141
	sw	tmp, 0(sp)	! line 1141
	lw	tmp, 0(t6)	! line 1141
	jalr	ra, tmp, 0	! line 1141
	lw	tmp, 0(sp)	! line 1141
	addi	sp, sp, 16	! line 1141
	mv	ra, tmp	! line 1141
	li	s1, 0	! line 1142-1145
	bne	s0, s1, beq_else.10472	! line 1142-1145
	lw	s0, -12(sp)	! line 1145
	addi	s0, s0, 1	! line 1145
	lw	s1, -4(sp)	! line 1145
	lw	t6, -8(sp)	! line 1145
	lw	t5, 0(t6)	! line 1145
	jalr	x0, t5, 0	! line 1145
beq_else.10472:
	li	s0, 1	! line 1143
	ret
shadow_check_one_or_matrix.2813:
	lw	s2, 24(t6)	! line 0
	lw	t0, 20(t6)	! line 0
	lw	t1, 16(t6)	! line 0
	lw	t2, 12(t6)	! line 0
	lw	t3, 8(t6)	! line 0
	lw	t4, 4(t6)	! line 0
	slli	t5, s0, 2	! line 1151
	add	t5, s1, t5	! line 1151
	lw	t5, 0(t5)	! line 1151
	sw	s1, -4(sp)	! line 1152
	lw	s1, 0(t5)	! line 1152
	sw	t6, -8(sp)	! line 1153
	li	t6, -1	! line 1153
	bne	s1, t6, beq_else.10473	! line 1153-1176
	li	s0, 0	! line 1154
	ret
beq_else.10473:
	li	t6, 99	! line 1157
	sw	t5, -12(sp)	! line 1157-1169
	sw	t2, -16(sp)	! line 1157-1169
	sw	s0, -20(sp)	! line 1157-1169
	bne	s1, t6, beq_else.10474	! line 1157-1169
	li	s0, 1	! line 1158
	jal	x0, beq_cont.10475	! line 1157-1169
beq_else.10474:
	sw	t1, -24(sp)	! line 1160
	mv	tmp, ra	! line 1160
	mv	s0, s1	! line 1160
	mv	t6, t0	! line 1160
	mv	t0, t3	! line 1160
	mv	s1, s2	! line 1160
	mv	s2, t4	! line 1160
	subi	sp, sp, 32	! line 1160
	sw	tmp, 0(sp)	! line 1160
	lw	tmp, 0(t6)	! line 1160
	jalr	ra, tmp, 0	! line 1160
	lw	tmp, 0(sp)	! line 1160
	addi	sp, sp, 32	! line 1160
	mv	ra, tmp	! line 1160
	li	s1, 0	! line 1163
	bne	s0, s1, beq_else.10476	! line 1163-1169
	li	s0, 0	! line 1169
	jal	x0, beq_cont.10477	! line 1163-1169
beq_else.10476:
	lw	s0, -24(sp)	! line 1164
	flw	f0, 0(s0)	! line 1164
	la	tmp, l.8511
	flw	f1, 0(tmp)	! line 1164
	fless	s0, f0, f1	! line 1164
	li	s1, 0	! line 1164-1168
	bne	s0, s1, beq_else.10478	! line 1164-1168
	li	s0, 0	! line 1168
	jal	x0, beq_cont.10479	! line 1164-1168
beq_else.10478:
	li	s0, 1	! line 1165
	lw	s1, -12(sp)	! line 1165
	lw	t6, -16(sp)	! line 1165
	mv	tmp, ra	! line 1165
	subi	sp, sp, 32	! line 1165
	sw	tmp, 0(sp)	! line 1165
	lw	tmp, 0(t6)	! line 1165
	jalr	ra, tmp, 0	! line 1165
	lw	tmp, 0(sp)	! line 1165
	addi	sp, sp, 32	! line 1165
	mv	ra, tmp	! line 1165
	li	s1, 0	! line 1165-1167
	bne	s0, s1, beq_else.10480	! line 1165-1167
	li	s0, 0	! line 1167
	jal	x0, beq_cont.10481	! line 1165-1167
beq_else.10480:
	li	s0, 1	! line 1166
beq_cont.10481:
beq_cont.10479:
beq_cont.10477:
beq_cont.10475:
	li	s1, 0	! line 1156-1176
	bne	s0, s1, beq_else.10482	! line 1156-1176
	lw	s0, -20(sp)	! line 1176
	addi	s0, s0, 1	! line 1176
	lw	s1, -4(sp)	! line 1176
	lw	t6, -8(sp)	! line 1176
	lw	t5, 0(t6)	! line 1176
	jalr	x0, t5, 0	! line 1176
beq_else.10482:
	li	s0, 1	! line 1171
	lw	s1, -12(sp)	! line 1171
	lw	t6, -16(sp)	! line 1171
	mv	tmp, ra	! line 1171
	subi	sp, sp, 32	! line 1171
	sw	tmp, 0(sp)	! line 1171
	lw	tmp, 0(t6)	! line 1171
	jalr	ra, tmp, 0	! line 1171
	lw	tmp, 0(sp)	! line 1171
	addi	sp, sp, 32	! line 1171
	mv	ra, tmp	! line 1171
	li	s1, 0	! line 1171-1174
	bne	s0, s1, beq_else.10483	! line 1171-1174
	lw	s0, -20(sp)	! line 1174
	addi	s0, s0, 1	! line 1174
	lw	s1, -4(sp)	! line 1174
	lw	t6, -8(sp)	! line 1174
	lw	t5, 0(t6)	! line 1174
	jalr	x0, t5, 0	! line 1174
beq_else.10483:
	li	s0, 1	! line 1172
	ret
solve_each_element.2816:
	lw	t0, 36(t6)	! line 0
	lw	t1, 32(t6)	! line 0
	lw	t2, 28(t6)	! line 0
	lw	t3, 24(t6)	! line 0
	lw	t4, 20(t6)	! line 0
	lw	t5, 16(t6)	! line 0
	sw	t5, -4(sp)	! line 0
	lw	t5, 12(t6)	! line 0
	sw	t5, -8(sp)	! line 0
	lw	t5, 8(t6)	! line 0
	sw	t5, -12(sp)	! line 0
	lw	t5, 4(t6)	! line 0
	sw	t5, -16(sp)	! line 1185
	slli	t5, s0, 2	! line 1185
	add	t5, s1, t5	! line 1185
	lw	t5, 0(t5)	! line 1185
	sw	t0, -20(sp)	! line 1186
	li	t0, -1	! line 1186
	bne	t5, t0, beq_else.10484	! line 1186-1221
	ret
beq_else.10484:
	sw	t1, -24(sp)	! line 1188
	sw	t2, -28(sp)	! line 1188
	sw	s2, -32(sp)	! line 1188
	sw	s1, -36(sp)	! line 1188
	sw	t6, -40(sp)	! line 1188
	sw	s0, -44(sp)	! line 1188
	sw	t4, -48(sp)	! line 1188
	sw	t5, -52(sp)	! line 1188
	mv	tmp, ra	! line 1188
	mv	s1, s2	! line 1188
	mv	s0, t5	! line 1188
	mv	t6, t3	! line 1188
	mv	s2, t1	! line 1188
	subi	sp, sp, 56	! line 1188
	sw	tmp, 0(sp)	! line 1188
	lw	tmp, 0(t6)	! line 1188
	jalr	ra, tmp, 0	! line 1188
	lw	tmp, 0(sp)	! line 1188
	addi	sp, sp, 56	! line 1188
	mv	ra, tmp	! line 1188
	li	s1, 0	! line 1189
	bne	s0, s1, beq_else.10486	! line 1189-1219
	lw	s0, -52(sp)	! line 1217
	slli	s0, s0, 2	! line 1217
	lw	s2, -48(sp)	! line 1217
	add	s0, s2, s0	! line 1217
	lw	s0, 0(s0)	! line 1217
	lw	s0, 24(s0)	! line 1217
	bne	s0, s1, beq_else.10487	! line 157
	ret
beq_else.10487:
	lw	s0, -44(sp)	! line 1218
	addi	s0, s0, 1	! line 1218
	lw	s1, -36(sp)	! line 1218
	lw	s2, -32(sp)	! line 1218
	lw	t6, -40(sp)	! line 1218
	lw	t5, 0(t6)	! line 1218
	jalr	x0, t5, 0	! line 1218
beq_else.10486:
	lw	s1, -28(sp)	! line 1193
	flw	f0, 0(s1)	! line 1193
	la	tmp, l.8101
	flw	f1, 0(tmp)	! line 1195
	fless	s1, f1, f0	! line 1195
	li	s2, 0	! line 1195-1212
	bne	s1, s2, beq_else.10489	! line 1195-1212
	jal	x0, beq_cont.10490	! line 1195-1212
beq_else.10489:
	lw	s1, -20(sp)	! line 1196
	flw	f1, 0(s1)	! line 1196
	fless	s2, f0, f1	! line 1196
	li	t0, 0	! line 1196-1211
	bne	s2, t0, beq_else.10491	! line 1196-1211
	jal	x0, beq_cont.10492	! line 1196-1211
beq_else.10491:
	la	tmp, l.8498
	flw	f1, 0(tmp)	! line 1198
	fadd	f0, f1, f0	! line 1198
	lw	s2, -32(sp)	! line 1199
	flw	f1, 0(s2)	! line 1199
	fmul	f1, f1, f0	! line 1199
	lw	t1, -24(sp)	! line 1199
	flw	f2, 0(t1)	! line 1199
	fadd	f1, f1, f2	! line 1199
	flw	f2, 4(s2)	! line 1200
	fmul	f2, f2, f0	! line 1200
	flw	f3, 4(t1)	! line 1200
	fadd	f2, f2, f3	! line 1200
	flw	f3, 8(s2)	! line 1201
	fmul	f3, f3, f0	! line 1201
	flw	f4, 8(t1)	! line 1201
	fadd	f3, f3, f4	! line 1201
	lw	t1, -36(sp)	! line 1202
	lw	t6, -16(sp)	! line 1202
	sw	s0, -56(sp)	! line 1202
	fsw	f3, -60(sp)	! line 1202
	fsw	f2, -64(sp)	! line 1202
	fsw	f1, -68(sp)	! line 1202
	fsw	f0, -72(sp)	! line 1202
	mv	tmp, ra	! line 1202
	mv	s1, t1	! line 1202
	mv	s0, t0	! line 1202
	fmv	f0, f1	! line 1202
	fmv	f1, f2	! line 1202
	fmv	f2, f3	! line 1202
	subi	sp, sp, 80	! line 1202
	sw	tmp, 0(sp)	! line 1202
	lw	tmp, 0(t6)	! line 1202
	jalr	ra, tmp, 0	! line 1202
	lw	tmp, 0(sp)	! line 1202
	addi	sp, sp, 80	! line 1202
	mv	ra, tmp	! line 1202
	li	s1, 0	! line 1202-1209
	bne	s0, s1, beq_else.10493	! line 1202-1209
	jal	x0, beq_cont.10494	! line 1202-1209
beq_else.10493:
	lw	s0, -20(sp)	! line 1204
	flw	f0, -72(sp)	! line 1204
	fsw	f0, 0(s0)	! line 1204
	flw	f0, -68(sp)	! line 1205
	flw	f1, -64(sp)	! line 1205
	flw	f2, -60(sp)	! line 1205
	lw	s0, -8(sp)	! line 1205
	mv	tmp, ra	! line 1205
	subi	sp, sp, 80	! line 1205
	sw	tmp, 0(sp)	! line 1205
	jal	ra, vecset.2546	! line 1205
	lw	tmp, 0(sp)	! line 1205
	addi	sp, sp, 80	! line 1205
	mv	ra, tmp	! line 1205
	lw	s0, -12(sp)	! line 1206
	lw	s1, -52(sp)	! line 1206
	sw	s1, 0(s0)	! line 1206
	lw	s0, -4(sp)	! line 1207
	lw	s1, -56(sp)	! line 1207
	sw	s1, 0(s0)	! line 1207
beq_cont.10494:
beq_cont.10492:
beq_cont.10490:
	lw	s0, -44(sp)	! line 1213
	addi	s0, s0, 1	! line 1213
	lw	s1, -36(sp)	! line 1213
	lw	s2, -32(sp)	! line 1213
	lw	t6, -40(sp)	! line 1213
	lw	t5, 0(t6)	! line 1213
	jalr	x0, t5, 0	! line 1213
solve_one_or_network.2820:
	lw	t0, 8(t6)	! line 0
	lw	t1, 4(t6)	! line 0
	slli	t2, s0, 2	! line 1226
	add	t2, s1, t2	! line 1226
	lw	t2, 0(t2)	! line 1226
	li	t3, -1	! line 1227
	bne	t2, t3, beq_else.10495	! line 1227-1231
	ret
beq_else.10495:
	slli	t2, t2, 2	! line 1228
	add	t1, t1, t2	! line 1228
	lw	t1, 0(t1)	! line 1228
	li	t2, 0	! line 1229
	sw	s2, -4(sp)	! line 1229
	sw	s1, -8(sp)	! line 1229
	sw	t6, -12(sp)	! line 1229
	sw	s0, -16(sp)	! line 1229
	mv	tmp, ra	! line 1229
	mv	s1, t1	! line 1229
	mv	s0, t2	! line 1229
	mv	t6, t0	! line 1229
	subi	sp, sp, 24	! line 1229
	sw	tmp, 0(sp)	! line 1229
	lw	tmp, 0(t6)	! line 1229
	jalr	ra, tmp, 0	! line 1229
	lw	tmp, 0(sp)	! line 1229
	addi	sp, sp, 24	! line 1229
	mv	ra, tmp	! line 1229
	lw	s0, -16(sp)	! line 1230
	addi	s0, s0, 1	! line 1230
	lw	s1, -8(sp)	! line 1230
	lw	s2, -4(sp)	! line 1230
	lw	t6, -12(sp)	! line 1230
	lw	t5, 0(t6)	! line 1230
	jalr	x0, t5, 0	! line 1230
trace_or_matrix.2824:
	lw	t0, 20(t6)	! line 0
	lw	t1, 16(t6)	! line 0
	lw	t2, 12(t6)	! line 0
	lw	t3, 8(t6)	! line 0
	lw	t4, 4(t6)	! line 0
	slli	t5, s0, 2	! line 1236
	add	t5, s1, t5	! line 1236
	lw	t5, 0(t5)	! line 1236
	sw	s1, -4(sp)	! line 1237
	lw	s1, 0(t5)	! line 1237
	sw	t6, -8(sp)	! line 1238
	li	t6, -1	! line 1238
	bne	s1, t6, beq_else.10497	! line 1238-1255
	ret
beq_else.10497:
	li	t6, 99	! line 1241
	sw	s2, -12(sp)	! line 1241-1253
	sw	s0, -16(sp)	! line 1241-1253
	bne	s1, t6, beq_else.10499	! line 1241-1253
	li	s1, 1	! line 1242
	mv	tmp, ra	! line 1242
	mv	s0, s1	! line 1242
	mv	t6, t4	! line 1242
	mv	s1, t5	! line 1242
	subi	sp, sp, 24	! line 1242
	sw	tmp, 0(sp)	! line 1242
	lw	tmp, 0(t6)	! line 1242
	jalr	ra, tmp, 0	! line 1242
	lw	tmp, 0(sp)	! line 1242
	addi	sp, sp, 24	! line 1242
	mv	ra, tmp	! line 1242
	jal	x0, beq_cont.10500	! line 1241-1253
beq_else.10499:
	sw	t5, -20(sp)	! line 1246
	sw	t4, -24(sp)	! line 1246
	sw	t0, -28(sp)	! line 1246
	sw	t2, -32(sp)	! line 1246
	mv	tmp, ra	! line 1246
	mv	s0, s1	! line 1246
	mv	t6, t3	! line 1246
	mv	s1, s2	! line 1246
	mv	s2, t1	! line 1246
	subi	sp, sp, 40	! line 1246
	sw	tmp, 0(sp)	! line 1246
	lw	tmp, 0(t6)	! line 1246
	jalr	ra, tmp, 0	! line 1246
	lw	tmp, 0(sp)	! line 1246
	addi	sp, sp, 40	! line 1246
	mv	ra, tmp	! line 1246
	li	s1, 0	! line 1247
	bne	s0, s1, beq_else.10501	! line 1247-1252
	jal	x0, beq_cont.10502	! line 1247-1252
beq_else.10501:
	lw	s0, -32(sp)	! line 1248
	flw	f0, 0(s0)	! line 1248
	lw	s0, -28(sp)	! line 1249
	flw	f1, 0(s0)	! line 1249
	fless	s0, f0, f1	! line 1249
	li	s1, 0	! line 1249-1251
	bne	s0, s1, beq_else.10503	! line 1249-1251
	jal	x0, beq_cont.10504	! line 1249-1251
beq_else.10503:
	li	s0, 1	! line 1250
	lw	s1, -20(sp)	! line 1250
	lw	s2, -12(sp)	! line 1250
	lw	t6, -24(sp)	! line 1250
	mv	tmp, ra	! line 1250
	subi	sp, sp, 40	! line 1250
	sw	tmp, 0(sp)	! line 1250
	lw	tmp, 0(t6)	! line 1250
	jalr	ra, tmp, 0	! line 1250
	lw	tmp, 0(sp)	! line 1250
	addi	sp, sp, 40	! line 1250
	mv	ra, tmp	! line 1250
beq_cont.10504:
beq_cont.10502:
beq_cont.10500:
	lw	s0, -16(sp)	! line 1254
	addi	s0, s0, 1	! line 1254
	lw	s1, -4(sp)	! line 1254
	lw	s2, -12(sp)	! line 1254
	lw	t6, -8(sp)	! line 1254
	lw	t5, 0(t6)	! line 1254
	jalr	x0, t5, 0	! line 1254
judge_intersection.2828:
	lw	s1, 12(t6)	! line 0
	lw	s2, 8(t6)	! line 0
	lw	t0, 4(t6)	! line 0
	la	tmp, l.8531
	flw	f0, 0(tmp)	! line 1263
	fsw	f0, 0(s2)	! line 1263
	li	t1, 0	! line 1264
	lw	t0, 0(t0)	! line 1264
	sw	s2, -4(sp)	! line 1264
	mv	tmp, ra	! line 1264
	mv	s2, s0	! line 1264
	mv	t6, s1	! line 1264
	mv	s1, t0	! line 1264
	mv	s0, t1	! line 1264
	subi	sp, sp, 8	! line 1264
	sw	tmp, 0(sp)	! line 1264
	lw	tmp, 0(t6)	! line 1264
	jalr	ra, tmp, 0	! line 1264
	lw	tmp, 0(sp)	! line 1264
	addi	sp, sp, 8	! line 1264
	mv	ra, tmp	! line 1264
	lw	s0, -4(sp)	! line 1265
	flw	f0, 0(s0)	! line 1265
	la	tmp, l.8511
	flw	f1, 0(tmp)	! line 1267
	fless	s0, f1, f0	! line 1267
	li	s1, 0	! line 1267-1269
	bne	s0, s1, beq_else.10505	! line 1267-1269
	li	s0, 0	! line 1269
	ret
beq_else.10505:
	la	tmp, l.8535
	flw	f1, 0(tmp)	! line 1268
	fless	s0, f0, f1	! line 1268
	ret
solve_each_element_fast.2830:
	lw	t1, 36(t6)	! line 0
	lw	t2, 32(t6)	! line 0
	lw	t3, 28(t6)	! line 0
	lw	t4, 24(t6)	! line 0
	lw	t5, 20(t6)	! line 0
	sw	t2, -4(sp)	! line 0
	lw	t2, 16(t6)	! line 0
	sw	t2, -8(sp)	! line 0
	lw	t2, 12(t6)	! line 0
	sw	t2, -12(sp)	! line 0
	lw	t2, 8(t6)	! line 0
	sw	t2, -16(sp)	! line 0
	lw	t2, 4(t6)	! line 0
	sw	t2, -20(sp)	! line 1275-2189
	mv	t2, hp	! line 1275-2189
	addi	hp, hp, 8	! line 1275-2189
	sw	t0, 4(t2)	! line 1275-2189
	sw	s2, 0(t2)	! line 1275-2189
	sw	t1, -24(sp)	! line 1277
	slli	t1, s0, 2	! line 1277
	add	t1, s1, t1	! line 1277
	lw	t1, 0(t1)	! line 1277
	sw	t4, -28(sp)	! line 1278
	li	t4, -1	! line 1278
	bne	t1, t4, beq_else.10506	! line 1278-1312
	ret
beq_else.10506:
	sw	s2, -32(sp)	! line 1280
	sw	t2, -36(sp)	! line 1280
	sw	s1, -40(sp)	! line 1280
	sw	t6, -44(sp)	! line 1280
	sw	s0, -48(sp)	! line 1280
	sw	t5, -52(sp)	! line 1280
	sw	t1, -56(sp)	! line 1280
	mv	tmp, ra	! line 1280
	mv	s1, s2	! line 1280
	mv	s0, t1	! line 1280
	mv	t6, t3	! line 1280
	mv	s2, t0	! line 1280
	subi	sp, sp, 64	! line 1280
	sw	tmp, 0(sp)	! line 1280
	lw	tmp, 0(t6)	! line 1280
	jalr	ra, tmp, 0	! line 1280
	lw	tmp, 0(sp)	! line 1280
	addi	sp, sp, 64	! line 1280
	mv	ra, tmp	! line 1280
	li	s1, 0	! line 1281
	bne	s0, s1, beq_else.10508	! line 1281-1311
	lw	s0, -56(sp)	! line 1309
	slli	s0, s0, 2	! line 1309
	lw	s2, -52(sp)	! line 1309
	add	s0, s2, s0	! line 1309
	lw	s0, 0(s0)	! line 1309
	lw	s0, 24(s0)	! line 1309
	bne	s0, s1, beq_else.10509	! line 157
	ret
beq_else.10509:
	lw	s0, -48(sp)	! line 1310
	addi	s0, s0, 1	! line 1310
	lw	s1, -40(sp)	! line 1310
	lw	s2, -36(sp)	! line 1310
	lw	t6, -44(sp)	! line 1310
	lw	t5, 0(t6)	! line 1310
	jalr	x0, t5, 0	! line 1310
beq_else.10508:
	lw	s1, -28(sp)	! line 1285
	flw	f0, 0(s1)	! line 1285
	la	tmp, l.8101
	flw	f1, 0(tmp)	! line 1287
	fless	s1, f1, f0	! line 1287
	li	s2, 0	! line 1287-1304
	bne	s1, s2, beq_else.10511	! line 1287-1304
	jal	x0, beq_cont.10512	! line 1287-1304
beq_else.10511:
	lw	s1, -24(sp)	! line 1288
	flw	f1, 0(s1)	! line 1288
	fless	s2, f0, f1	! line 1288
	li	t0, 0	! line 1288-1303
	bne	s2, t0, beq_else.10513	! line 1288-1303
	jal	x0, beq_cont.10514	! line 1288-1303
beq_else.10513:
	la	tmp, l.8498
	flw	f1, 0(tmp)	! line 1290
	fadd	f0, f1, f0	! line 1290
	lw	s2, -32(sp)	! line 1291
	flw	f1, 0(s2)	! line 1291
	fmul	f1, f1, f0	! line 1291
	lw	t1, -4(sp)	! line 1291
	flw	f2, 0(t1)	! line 1291
	fadd	f1, f1, f2	! line 1291
	flw	f2, 4(s2)	! line 1292
	fmul	f2, f2, f0	! line 1292
	flw	f3, 4(t1)	! line 1292
	fadd	f2, f2, f3	! line 1292
	flw	f3, 8(s2)	! line 1293
	fmul	f3, f3, f0	! line 1293
	flw	f4, 8(t1)	! line 1293
	fadd	f3, f3, f4	! line 1293
	lw	s2, -40(sp)	! line 1294
	lw	t6, -20(sp)	! line 1294
	sw	s0, -60(sp)	! line 1294
	fsw	f3, -64(sp)	! line 1294
	fsw	f2, -68(sp)	! line 1294
	fsw	f1, -72(sp)	! line 1294
	fsw	f0, -76(sp)	! line 1294
	mv	tmp, ra	! line 1294
	mv	s1, s2	! line 1294
	mv	s0, t0	! line 1294
	fmv	f0, f1	! line 1294
	fmv	f1, f2	! line 1294
	fmv	f2, f3	! line 1294
	subi	sp, sp, 80	! line 1294
	sw	tmp, 0(sp)	! line 1294
	lw	tmp, 0(t6)	! line 1294
	jalr	ra, tmp, 0	! line 1294
	lw	tmp, 0(sp)	! line 1294
	addi	sp, sp, 80	! line 1294
	mv	ra, tmp	! line 1294
	li	s1, 0	! line 1294-1301
	bne	s0, s1, beq_else.10515	! line 1294-1301
	jal	x0, beq_cont.10516	! line 1294-1301
beq_else.10515:
	lw	s0, -24(sp)	! line 1296
	flw	f0, -76(sp)	! line 1296
	fsw	f0, 0(s0)	! line 1296
	flw	f0, -72(sp)	! line 1297
	flw	f1, -68(sp)	! line 1297
	flw	f2, -64(sp)	! line 1297
	lw	s0, -12(sp)	! line 1297
	mv	tmp, ra	! line 1297
	subi	sp, sp, 80	! line 1297
	sw	tmp, 0(sp)	! line 1297
	jal	ra, vecset.2546	! line 1297
	lw	tmp, 0(sp)	! line 1297
	addi	sp, sp, 80	! line 1297
	mv	ra, tmp	! line 1297
	lw	s0, -16(sp)	! line 1298
	lw	s1, -56(sp)	! line 1298
	sw	s1, 0(s0)	! line 1298
	lw	s0, -8(sp)	! line 1299
	lw	s1, -60(sp)	! line 1299
	sw	s1, 0(s0)	! line 1299
beq_cont.10516:
beq_cont.10514:
beq_cont.10512:
	lw	s0, -48(sp)	! line 1305
	addi	s0, s0, 1	! line 1305
	lw	s1, -40(sp)	! line 1305
	lw	s2, -36(sp)	! line 1305
	lw	t6, -44(sp)	! line 1305
	lw	t5, 0(t6)	! line 1305
	jalr	x0, t5, 0	! line 1305
solve_one_or_network_fast.2834:
	lw	t1, 8(t6)	! line 0
	lw	t2, 4(t6)	! line 0
	mv	t3, hp	! line 1316-2189
	addi	hp, hp, 8	! line 1316-2189
	sw	t0, 4(t3)	! line 1316-2189
	sw	s2, 0(t3)	! line 1316-2189
	slli	t4, s0, 2	! line 1317
	add	t4, s1, t4	! line 1317
	lw	t4, 0(t4)	! line 1317
	li	t5, -1	! line 1318
	bne	t4, t5, beq_else.10517	! line 1318-1322
	ret
beq_else.10517:
	slli	t4, t4, 2	! line 1319
	add	t2, t2, t4	! line 1319
	lw	t2, 0(t2)	! line 1319
	li	t4, 0	! line 1320
	sw	t3, -4(sp)	! line 1320
	sw	s1, -8(sp)	! line 1320
	sw	t6, -12(sp)	! line 1320
	sw	s0, -16(sp)	! line 1320
	mv	tmp, ra	! line 1320
	mv	s1, t2	! line 1320
	mv	s0, t4	! line 1320
	mv	t6, t1	! line 1320
	subi	sp, sp, 24	! line 1320
	sw	tmp, 0(sp)	! line 1320
	lw	tmp, 0(t6)	! line 1320
	jalr	ra, tmp, 0	! line 1320
	lw	tmp, 0(sp)	! line 1320
	addi	sp, sp, 24	! line 1320
	mv	ra, tmp	! line 1320
	lw	s0, -16(sp)	! line 1321
	addi	s0, s0, 1	! line 1321
	lw	s1, -8(sp)	! line 1321
	lw	s2, -4(sp)	! line 1321
	lw	t6, -12(sp)	! line 1321
	lw	t5, 0(t6)	! line 1321
	jalr	x0, t5, 0	! line 1321
trace_or_matrix_fast.2838:
	lw	t1, 16(t6)	! line 0
	lw	t2, 12(t6)	! line 0
	lw	t3, 8(t6)	! line 0
	lw	t4, 4(t6)	! line 0
	mv	t5, hp	! line 1326-2189
	addi	hp, hp, 8	! line 1326-2189
	sw	t0, 4(t5)	! line 1326-2189
	sw	s2, 0(t5)	! line 1326-2189
	sw	t6, -4(sp)	! line 1327
	slli	t6, s0, 2	! line 1327
	add	t6, s1, t6	! line 1327
	lw	t6, 0(t6)	! line 1327
	sw	s1, -8(sp)	! line 1328
	lw	s1, 0(t6)	! line 1328
	sw	s0, -12(sp)	! line 1329
	li	s0, -1	! line 1329
	bne	s1, s0, beq_else.10519	! line 1329-1346
	ret
beq_else.10519:
	li	s0, 99	! line 1332
	sw	t5, -16(sp)	! line 1332-1344
	bne	s1, s0, beq_else.10521	! line 1332-1344
	li	s0, 1	! line 1333
	mv	tmp, ra	! line 1333
	mv	s1, t6	! line 1333
	mv	t6, t4	! line 1333
	subi	sp, sp, 24	! line 1333
	sw	tmp, 0(sp)	! line 1333
	lw	tmp, 0(t6)	! line 1333
	jalr	ra, tmp, 0	! line 1333
	lw	tmp, 0(sp)	! line 1333
	addi	sp, sp, 24	! line 1333
	mv	ra, tmp	! line 1333
	jal	x0, beq_cont.10522	! line 1332-1344
beq_else.10521:
	sw	t6, -20(sp)	! line 1337
	sw	t4, -24(sp)	! line 1337
	sw	t1, -28(sp)	! line 1337
	sw	t3, -32(sp)	! line 1337
	mv	tmp, ra	! line 1337
	mv	s0, s1	! line 1337
	mv	t6, t2	! line 1337
	mv	s1, s2	! line 1337
	mv	s2, t0	! line 1337
	subi	sp, sp, 40	! line 1337
	sw	tmp, 0(sp)	! line 1337
	lw	tmp, 0(t6)	! line 1337
	jalr	ra, tmp, 0	! line 1337
	lw	tmp, 0(sp)	! line 1337
	addi	sp, sp, 40	! line 1337
	mv	ra, tmp	! line 1337
	li	s1, 0	! line 1338
	bne	s0, s1, beq_else.10523	! line 1338-1343
	jal	x0, beq_cont.10524	! line 1338-1343
beq_else.10523:
	lw	s0, -32(sp)	! line 1339
	flw	f0, 0(s0)	! line 1339
	lw	s0, -28(sp)	! line 1340
	flw	f1, 0(s0)	! line 1340
	fless	s0, f0, f1	! line 1340
	li	s1, 0	! line 1340-1342
	bne	s0, s1, beq_else.10525	! line 1340-1342
	jal	x0, beq_cont.10526	! line 1340-1342
beq_else.10525:
	li	s0, 1	! line 1341
	lw	s1, -20(sp)	! line 1341
	lw	s2, -16(sp)	! line 1341
	lw	t6, -24(sp)	! line 1341
	mv	tmp, ra	! line 1341
	subi	sp, sp, 40	! line 1341
	sw	tmp, 0(sp)	! line 1341
	lw	tmp, 0(t6)	! line 1341
	jalr	ra, tmp, 0	! line 1341
	lw	tmp, 0(sp)	! line 1341
	addi	sp, sp, 40	! line 1341
	mv	ra, tmp	! line 1341
beq_cont.10526:
beq_cont.10524:
beq_cont.10522:
	lw	s0, -12(sp)	! line 1345
	addi	s0, s0, 1	! line 1345
	lw	s1, -8(sp)	! line 1345
	lw	s2, -16(sp)	! line 1345
	lw	t6, -4(sp)	! line 1345
	lw	t5, 0(t6)	! line 1345
	jalr	x0, t5, 0	! line 1345
judge_intersection_fast.2842:
	lw	s2, 12(t6)	! line 0
	lw	t0, 8(t6)	! line 0
	lw	t1, 4(t6)	! line 0
	la	tmp, l.8531
	flw	f0, 0(tmp)	! line 1352
	fsw	f0, 0(t0)	! line 1352
	li	t2, 0	! line 1353
	lw	t1, 0(t1)	! line 1353
	sw	t0, -4(sp)	! line 1353
	mv	tmp, ra	! line 1353
	mv	t0, s1	! line 1353
	mv	t6, s2	! line 1353
	mv	s2, s0	! line 1353
	mv	s1, t1	! line 1353
	mv	s0, t2	! line 1353
	subi	sp, sp, 8	! line 1353
	sw	tmp, 0(sp)	! line 1353
	lw	tmp, 0(t6)	! line 1353
	jalr	ra, tmp, 0	! line 1353
	lw	tmp, 0(sp)	! line 1353
	addi	sp, sp, 8	! line 1353
	mv	ra, tmp	! line 1353
	lw	s0, -4(sp)	! line 1354
	flw	f0, 0(s0)	! line 1354
	la	tmp, l.8511
	flw	f1, 0(tmp)	! line 1356
	fless	s0, f1, f0	! line 1356
	li	s1, 0	! line 1356-1358
	bne	s0, s1, beq_else.10527	! line 1356-1358
	li	s0, 0	! line 1358
	ret
beq_else.10527:
	la	tmp, l.8535
	flw	f1, 0(tmp)	! line 1357
	fless	s0, f0, f1	! line 1357
	ret
get_nvector_rect.2844:
	lw	s1, 8(t6)	! line 0
	lw	s2, 4(t6)	! line 0
	lw	s2, 0(s2)	! line 1370
	la	tmp, l.8101
	flw	f0, 0(tmp)	! line 56
	sw	s1, -4(sp)	! line 1372
	sw	s0, -8(sp)	! line 1372
	sw	s2, -12(sp)	! line 1372
	mv	tmp, ra	! line 1372
	mv	s0, s1	! line 1372
	subi	sp, sp, 16	! line 1372
	sw	tmp, 0(sp)	! line 1372
	jal	ra, vecfill.2551	! line 1372
	lw	tmp, 0(sp)	! line 1372
	addi	sp, sp, 16	! line 1372
	mv	ra, tmp	! line 1372
	lw	s0, -12(sp)	! line 1373
	subi	s0, s0, 1	! line 1373
	slli	s1, s0, 2	! line 1373
	lw	s2, -8(sp)	! line 1373
	add	s1, s2, s1	! line 1373
	flw	f0, 0(s1)	! line 1373
	sw	s0, -16(sp)	! line 1373
	mv	tmp, ra	! line 1373
	subi	sp, sp, 24	! line 1373
	sw	tmp, 0(sp)	! line 1373
	jal	ra, sgn.2538	! line 1373
	lw	tmp, 0(sp)	! line 1373
	addi	sp, sp, 24	! line 1373
	mv	ra, tmp	! line 1373
	fneg	f0, f0	! line 1373
	lw	s0, -16(sp)	! line 1373
	slli	s0, s0, 2	! line 1373
	lw	s1, -4(sp)	! line 1373
	add	s0, s1, s0	! line 1373
	fsw	f0, 0(s0)	! line 1373
	ret
get_nvector_plane.2846:
	lw	s1, 4(t6)	! line 0
	lw	s2, 16(s0)	! line 1379
	flw	f0, 0(s2)	! line 1379
	fneg	f0, f0	! line 1379
	fsw	f0, 0(s1)	! line 1379
	lw	s2, 16(s0)	! line 1380
	flw	f0, 4(s2)	! line 1380
	fneg	f0, f0	! line 1380
	fsw	f0, 4(s1)	! line 1380
	lw	s0, 16(s0)	! line 1381
	flw	f0, 8(s0)	! line 1381
	fneg	f0, f0	! line 1381
	fsw	f0, 8(s1)	! line 1381
	ret
get_nvector_second.2848:
	lw	s1, 8(t6)	! line 0
	lw	s2, 4(t6)	! line 0
	li	t0, 0	! line 1386
	flw	f0, 0(s2)	! line 1386
	lw	t1, 20(s0)	! line 1386
	flw	f1, 0(t1)	! line 1386
	fsub	f0, f0, f1	! line 1386
	flw	f1, 4(s2)	! line 1387
	lw	t1, 20(s0)	! line 1387
	flw	f2, 4(t1)	! line 1387
	fsub	f1, f1, f2	! line 1387
	flw	f2, 8(s2)	! line 1388
	lw	s2, 20(s0)	! line 1388
	flw	f3, 8(s2)	! line 1388
	fsub	f2, f2, f3	! line 1388
	lw	s2, 16(s0)	! line 1390-1403
	flw	f3, 0(s2)	! line 1390
	fmul	f3, f3, f0	! line 1390
	lw	s2, 16(s0)	! line 1391-1403
	flw	f4, 4(s2)	! line 1391
	fmul	f4, f4, f1	! line 1391
	lw	s2, 16(s0)	! line 1392-1403
	flw	f5, 8(s2)	! line 1392
	fmul	f5, f5, f2	! line 1392
	lw	s2, 12(s0)	! line 1394-1403
	bne	s2, t0, beq_else.10530	! line 1394-1402
	fsw	f3, 0(s1)	! line 1395
	fsw	f4, 4(s1)	! line 1396
	fsw	f5, 8(s1)	! line 1397
	jal	x0, beq_cont.10531	! line 1394-1402
beq_else.10530:
	lw	s2, 36(s0)	! line 1399-1401
	flw	f6, 8(s2)	! line 1399
	fmul	f6, f6, f1	! line 1399
	lw	s2, 36(s0)	! line 1399
	flw	f7, 4(s2)	! line 1399
	fmul	f7, f7, f2	! line 1399
	fadd	f6, f6, f7	! line 1399
	fhalf	f6, f6	! line 1399
	fadd	f3, f6, f3	! line 1399
	fsw	f3, 0(s1)	! line 1399
	lw	s2, 36(s0)	! line 1400
	flw	f3, 8(s2)	! line 1400
	fmul	f3, f3, f0	! line 1400
	lw	s2, 36(s0)	! line 1400
	flw	f6, 0(s2)	! line 1400
	fmul	f2, f6, f2	! line 1400
	fadd	f2, f3, f2	! line 1400
	fhalf	f2, f2	! line 1400
	fadd	f2, f2, f4	! line 1400
	fsw	f2, 4(s1)	! line 1400
	lw	s2, 36(s0)	! line 1401
	flw	f2, 4(s2)	! line 1401
	fmul	f0, f2, f0	! line 1401
	lw	s2, 36(s0)	! line 1401
	flw	f2, 0(s2)	! line 1401
	fmul	f1, f2, f1	! line 1401
	fadd	f0, f0, f1	! line 1401
	fhalf	f0, f0	! line 1401
	fadd	f0, f0, f5	! line 1401
	fsw	f0, 8(s1)	! line 1401
beq_cont.10531:
	lw	s0, 24(s0)	! line 1403
	mv	t5, s1	! line 157
	mv	s1, s0	! line 157
	mv	s0, t5	! line 157
	jal	x0, 	vecunit_sgn.2559	! line 157
get_nvector.2850:
	lw	s2, 12(t6)	! line 0
	lw	t0, 8(t6)	! line 0
	lw	t6, 4(t6)	! line 0
	lw	t1, 4(s0)	! line 1408-1414
	li	t2, 1	! line 1409
	bne	t1, t2, beq_else.10532	! line 1409-1414
	mv	s0, s1	! line 1410
	mv	t6, t0	! line 1410
	lw	t5, 0(t6)	! line 1410
	jalr	x0, t5, 0	! line 1410
beq_else.10532:
	li	s1, 2	! line 1411
	bne	t1, s1, beq_else.10533	! line 1411-1414
	lw	t5, 0(t6)	! line 1412
	jalr	x0, t5, 0	! line 1412
beq_else.10533:
	mv	t6, s2	! line 1414
	lw	t5, 0(t6)	! line 1414
	jalr	x0, t5, 0	! line 1414
utexture.2853:
	lw	s2, 12(t6)	! line 0
	lw	t0, 8(t6)	! line 0
	lw	t1, 4(t6)	! line 0
	lw	t2, 0(s0)	! line 1422-1491
	lw	t3, 32(s0)	! line 1424
	flw	f0, 0(t3)	! line 1424
	fsw	f0, 0(s2)	! line 1424
	lw	t3, 32(s0)	! line 1425
	flw	f0, 4(t3)	! line 1425
	fsw	f0, 4(s2)	! line 1425
	lw	t3, 32(s0)	! line 1426
	flw	f0, 8(t3)	! line 1426
	fsw	f0, 8(s2)	! line 1426
	li	t3, 1	! line 1427
	bne	t2, t3, beq_else.10534	! line 1427-1491
	flw	f0, 0(s1)	! line 1430
	lw	t0, 20(s0)	! line 1430
	flw	f1, 0(t0)	! line 1430
	fsub	f0, f0, f1	! line 1430
	la	tmp, l.8640
	flw	f1, 0(tmp)	! line 1432
	fmul	f1, f1, f0	! line 1432
	floor	f1, f1	! line 1432
	la	tmp, l.8641
	flw	f2, 0(tmp)	! line 1432
	fmul	f1, f1, f2	! line 1432
	fsub	f0, f0, f1	! line 1433
	la	tmp, l.8630
	flw	f1, 0(tmp)	! line 1433
	fless	t0, f0, f1	! line 1432-1433
	flw	f0, 8(s1)	! line 1435
	lw	s0, 20(s0)	! line 1435
	flw	f1, 8(s0)	! line 1435
	fsub	f0, f0, f1	! line 1435
	la	tmp, l.8640
	flw	f1, 0(tmp)	! line 1437
	fmul	f1, f1, f0	! line 1437
	floor	f1, f1	! line 1437
	la	tmp, l.8641
	flw	f2, 0(tmp)	! line 1437
	fmul	f1, f1, f2	! line 1437
	fsub	f0, f0, f1	! line 1438
	la	tmp, l.8630
	flw	f1, 0(tmp)	! line 1438
	fless	s0, f0, f1	! line 1437-1438
	li	s1, 0	! line 1441-1443
	bne	t0, s1, beq_else.10535	! line 1441-1443
	bne	s0, s1, beq_else.10537	! line 1443
	la	tmp, l.8622
	flw	f0, 0(tmp)	! line 1443
	jal	x0, beq_cont.10538	! line 1443
beq_else.10537:
	la	tmp, l.8101
	flw	f0, 0(tmp)	! line 1443
beq_cont.10538:
	jal	x0, beq_cont.10536	! line 1441-1443
beq_else.10535:
	bne	s0, s1, beq_else.10539	! line 1442
	la	tmp, l.8101
	flw	f0, 0(tmp)	! line 1442
	jal	x0, beq_cont.10540	! line 1442
beq_else.10539:
	la	tmp, l.8622
	flw	f0, 0(tmp)	! line 1442
beq_cont.10540:
beq_cont.10536:
	fsw	f0, 4(s2)	! line 1440-1443
	ret
beq_else.10534:
	li	t3, 2	! line 1445
	bne	t2, t3, beq_else.10542	! line 1445-1491
	flw	f0, 4(s1)	! line 1448
	la	tmp, l.8635
	flw	f1, 0(tmp)	! line 1448
	fmul	f0, f0, f1	! line 1448
	sw	s2, -4(sp)	! line 45
	sw	t0, -8(sp)	! line 45
	mv	tmp, ra	! line 45
	subi	sp, sp, 16	! line 45
	sw	tmp, 0(sp)	! line 45
	jal	ra, normalize.2484	! line 45
	lw	tmp, 0(sp)	! line 45
	addi	sp, sp, 16	! line 45
	mv	ra, tmp	! line 45
	lw	t6, -8(sp)	! line 1448
	mv	tmp, ra	! line 1448
	subi	sp, sp, 16	! line 1448
	sw	tmp, 0(sp)	! line 1448
	lw	tmp, 0(t6)	! line 1448
	jalr	ra, tmp, 0	! line 1448
	lw	tmp, 0(sp)	! line 1448
	addi	sp, sp, 16	! line 1448
	mv	ra, tmp	! line 1448
	fsqr	f0, f0	! line 1448
	la	tmp, l.8622
	flw	f1, 0(tmp)	! line 1449
	fmul	f1, f1, f0	! line 1449
	lw	s0, -4(sp)	! line 1449
	fsw	f1, 0(s0)	! line 1449
	la	tmp, l.8622
	flw	f1, 0(tmp)	! line 1450
	la	tmp, l.8084
	flw	f2, 0(tmp)	! line 1450
	fsub	f0, f2, f0	! line 1450
	fmul	f0, f1, f0	! line 1450
	fsw	f0, 4(s0)	! line 1450
	ret
beq_else.10542:
	li	t0, 3	! line 1452
	bne	t2, t0, beq_else.10544	! line 1452-1491
	flw	f0, 0(s1)	! line 1455
	lw	t0, 20(s0)	! line 1455
	flw	f1, 0(t0)	! line 1455
	fsub	f0, f0, f1	! line 1455
	flw	f1, 8(s1)	! line 1456
	lw	s0, 20(s0)	! line 1456
	flw	f2, 8(s0)	! line 1456
	fsub	f1, f1, f2	! line 1456
	fsqr	f0, f0	! line 1457
	fsqr	f1, f1	! line 1457
	fadd	f0, f0, f1	! line 1457
	fsqrt	f0, f0	! line 1457
	la	tmp, l.8630
	flw	f1, 0(tmp)	! line 1457
	finv	f1, f1	! line 1457
	fmul	f0, f0, f1	! line 1457
	floor	f1, f0	! line 1458
	fsub	f0, f0, f1	! line 1458
	la	tmp, l.8613
	flw	f1, 0(tmp)	! line 1458
	fmul	f0, f0, f1	! line 1458
	sw	s2, -4(sp)	! line 61
	sw	t1, -12(sp)	! line 61
	mv	tmp, ra	! line 61
	subi	sp, sp, 16	! line 61
	sw	tmp, 0(sp)	! line 61
	jal	ra, normalize.2484	! line 61
	lw	tmp, 0(sp)	! line 61
	addi	sp, sp, 16	! line 61
	mv	ra, tmp	! line 61
	lw	t6, -12(sp)	! line 1459
	mv	tmp, ra	! line 1459
	subi	sp, sp, 16	! line 1459
	sw	tmp, 0(sp)	! line 1459
	lw	tmp, 0(t6)	! line 1459
	jalr	ra, tmp, 0	! line 1459
	lw	tmp, 0(sp)	! line 1459
	addi	sp, sp, 16	! line 1459
	mv	ra, tmp	! line 1459
	fsqr	f0, f0	! line 1459
	la	tmp, l.8622
	flw	f1, 0(tmp)	! line 1460
	fmul	f1, f1, f0	! line 1460
	lw	s0, -4(sp)	! line 1460
	fsw	f1, 4(s0)	! line 1460
	la	tmp, l.8084
	flw	f1, 0(tmp)	! line 1461
	fsub	f0, f1, f0	! line 1461
	la	tmp, l.8622
	flw	f1, 0(tmp)	! line 1461
	fmul	f0, f0, f1	! line 1461
	fsw	f0, 8(s0)	! line 1461
	ret
beq_else.10544:
	li	t0, 4	! line 1463
	bne	t2, t0, beq_else.10546	! line 1463-1491
	flw	f0, 0(s1)	! line 1465
	lw	t0, 20(s0)	! line 1465
	flw	f1, 0(t0)	! line 1465
	fsub	f0, f0, f1	! line 1465
	lw	t0, 16(s0)	! line 1465
	flw	f1, 0(t0)	! line 1465
	fsqrt	f1, f1	! line 1465
	fmul	f0, f0, f1	! line 1465
	flw	f1, 8(s1)	! line 1466
	lw	t0, 20(s0)	! line 1466
	flw	f2, 8(t0)	! line 1466
	fsub	f1, f1, f2	! line 1466
	lw	t0, 16(s0)	! line 1466
	flw	f2, 8(t0)	! line 1466
	fsqrt	f2, f2	! line 1466
	fmul	f1, f1, f2	! line 1466
	fsqr	f2, f0	! line 1467
	fsqr	f3, f1	! line 1467
	fadd	f2, f2, f3	! line 1467
	fabs	f3, f0	! line 1469
	la	tmp, l.8609
	flw	f4, 0(tmp)	! line 1469
	fless	t0, f3, f4	! line 1469
	li	t1, 0	! line 1469-1474
	sw	s2, -4(sp)	! line 1469-1474
	fsw	f2, -16(sp)	! line 1469-1474
	sw	s0, -20(sp)	! line 1469-1474
	sw	s1, -24(sp)	! line 1469-1474
	bne	t0, t1, beq_else.10547	! line 1469-1474
	finv	f0, f0	! line 1472
	fmul	f0, f1, f0	! line 1472
	fabs	f0, f0	! line 1472
	mv	tmp, ra	! line 1474
	subi	sp, sp, 32	! line 1474
	sw	tmp, 0(sp)	! line 1474
	jal	ra, atan.2504	! line 1474
	lw	tmp, 0(sp)	! line 1474
	addi	sp, sp, 32	! line 1474
	mv	ra, tmp	! line 1474
	la	tmp, l.8612
	flw	f1, 0(tmp)	! line 1474
	fmul	f0, f0, f1	! line 1474
	la	tmp, l.8613
	flw	f1, 0(tmp)	! line 1474
	finv	f1, f1	! line 1474
	fmul	f0, f0, f1	! line 1474
	jal	x0, beq_cont.10548	! line 1469-1474
beq_else.10547:
	la	tmp, l.8610
	flw	f0, 0(tmp)	! line 1470
beq_cont.10548:
	floor	f1, f0	! line 1476
	fsub	f0, f0, f1	! line 1476
	lw	s0, -24(sp)	! line 1478
	flw	f1, 4(s0)	! line 1478
	lw	s0, -20(sp)	! line 1478
	lw	s1, 20(s0)	! line 1478
	flw	f2, 4(s1)	! line 1478
	fsub	f1, f1, f2	! line 1478
	lw	s0, 16(s0)	! line 1478
	flw	f2, 4(s0)	! line 1478
	fsqrt	f2, f2	! line 1478
	fmul	f1, f1, f2	! line 1478
	flw	f2, -16(sp)	! line 1480
	fabs	f3, f2	! line 1480
	la	tmp, l.8609
	flw	f4, 0(tmp)	! line 1480
	fless	s0, f3, f4	! line 1480
	li	s1, 0	! line 1480-1484
	fsw	f0, -28(sp)	! line 1480-1484
	bne	s0, s1, beq_else.10549	! line 1480-1484
	finv	f2, f2	! line 1483
	fmul	f1, f1, f2	! line 1483
	fabs	f1, f1	! line 1483
	mv	tmp, ra	! line 1484
	fmv	f0, f1	! line 1484
	subi	sp, sp, 32	! line 1484
	sw	tmp, 0(sp)	! line 1484
	jal	ra, atan.2504	! line 1484
	lw	tmp, 0(sp)	! line 1484
	addi	sp, sp, 32	! line 1484
	mv	ra, tmp	! line 1484
	la	tmp, l.8612
	flw	f1, 0(tmp)	! line 1484
	fmul	f0, f0, f1	! line 1484
	la	tmp, l.8613
	flw	f1, 0(tmp)	! line 1484
	finv	f1, f1	! line 1484
	fmul	f0, f0, f1	! line 1484
	jal	x0, beq_cont.10550	! line 1480-1484
beq_else.10549:
	la	tmp, l.8610
	flw	f0, 0(tmp)	! line 1481
beq_cont.10550:
	floor	f1, f0	! line 1486
	fsub	f0, f0, f1	! line 1486
	la	tmp, l.8620
	flw	f1, 0(tmp)	! line 1487
	la	tmp, l.8621
	flw	f2, 0(tmp)	! line 1487
	flw	f3, -28(sp)	! line 1487
	fsub	f2, f2, f3	! line 1487
	fsqr	f2, f2	! line 1487
	fsub	f1, f1, f2	! line 1487
	la	tmp, l.8621
	flw	f2, 0(tmp)	! line 1487
	fsub	f0, f2, f0	! line 1487
	fsqr	f0, f0	! line 1487
	fsub	f0, f1, f0	! line 1487
	fisneg	s0, f0	! line 1488
	li	s1, 0	! line 1488
	bne	s0, s1, beq_else.10551	! line 1488
	jal	x0, beq_cont.10552	! line 1488
beq_else.10551:
	la	tmp, l.8101
	flw	f0, 0(tmp)	! line 1488
beq_cont.10552:
	la	tmp, l.8622
	flw	f1, 0(tmp)	! line 1489
	fmul	f0, f1, f0	! line 1489
	la	tmp, l.8623
	flw	f1, 0(tmp)	! line 1489
	finv	f1, f1	! line 1489
	fmul	f0, f0, f1	! line 1489
	lw	s0, -4(sp)	! line 1489
	fsw	f0, 8(s0)	! line 1489
	ret
beq_else.10546:
	ret
add_light.2856:
	lw	s1, 8(t6)	! line 0
	lw	s0, 4(t6)	! line 0
	fispos	s2, f0	! line 1500
	li	t0, 0	! line 1500-1502
	sw	s0, -4(sp)	! line 1500-1502
	fsw	f2, -8(sp)	! line 1500-1502
	fsw	f1, -12(sp)	! line 1500-1502
	bne	s2, t0, beq_else.10555	! line 1500-1502
	jal	x0, beq_cont.10556	! line 1500-1502
beq_else.10555:
	mv	tmp, ra	! line 1501
	subi	sp, sp, 16	! line 1501
	sw	tmp, 0(sp)	! line 1501
	jal	ra, vecaccum.2570	! line 1501
	lw	tmp, 0(sp)	! line 1501
	addi	sp, sp, 16	! line 1501
	mv	ra, tmp	! line 1501
beq_cont.10556:
	flw	f0, -12(sp)	! line 1505
	fispos	s0, f0	! line 1505
	li	s1, 0	! line 1505-1510
	bne	s0, s1, beq_else.10557	! line 1505-1510
	ret
beq_else.10557:
	fsqr	f0, f0	! line 1506
	fsqr	f0, f0	! line 1506
	flw	f1, -8(sp)	! line 1506
	fmul	f0, f0, f1	! line 1506
	lw	s0, -4(sp)	! line 1507
	flw	f1, 0(s0)	! line 1507
	fadd	f1, f1, f0	! line 1507
	fsw	f1, 0(s0)	! line 1507
	flw	f1, 4(s0)	! line 1508
	fadd	f1, f1, f0	! line 1508
	fsw	f1, 4(s0)	! line 1508
	flw	f1, 8(s0)	! line 1509
	fadd	f0, f1, f0	! line 1509
	fsw	f0, 8(s0)	! line 1509
	ret
trace_reflections.2860:
	lw	s2, 32(t6)	! line 0
	lw	t0, 28(t6)	! line 0
	lw	t1, 24(t6)	! line 0
	lw	t2, 20(t6)	! line 0
	lw	t3, 16(t6)	! line 0
	lw	t4, 12(t6)	! line 0
	lw	t5, 8(t6)	! line 0
	sw	t6, -4(sp)	! line 0
	lw	t6, 4(t6)	! line 0
	sw	t6, -8(sp)	! line 1516
	li	t6, 0	! line 1516
	blt	s0, t6, bge_else.10560	! line 1516-1536
	slli	t6, s0, 2	! line 1517
	add	t0, t0, t6	! line 1517
	lw	t0, 0(t0)	! line 1517
	lw	t6, 4(t0)	! line 1518-1535
	sw	s0, -12(sp)	! line 423
	lw	s0, 4(t6)	! line 423
	sw	s1, -16(sp)	! line 423
	lw	s1, 0(t6)	! line 423
	fsw	f1, -20(sp)	! line 1521
	fsw	f0, -24(sp)	! line 1521
	sw	t2, -28(sp)	! line 1521
	sw	t6, -32(sp)	! line 1521
	sw	s2, -36(sp)	! line 1521
	sw	t1, -40(sp)	! line 1521
	sw	t0, -44(sp)	! line 1521
	sw	t4, -48(sp)	! line 1521
	sw	t5, -52(sp)	! line 1521
	mv	tmp, ra	! line 1521
	mv	t6, t3	! line 1521
	mv	t5, s1	! line 1521
	mv	s1, s0	! line 1521
	mv	s0, t5	! line 1521
	subi	sp, sp, 56	! line 1521
	sw	tmp, 0(sp)	! line 1521
	lw	tmp, 0(t6)	! line 1521
	jalr	ra, tmp, 0	! line 1521
	lw	tmp, 0(sp)	! line 1521
	addi	sp, sp, 56	! line 1521
	mv	ra, tmp	! line 1521
	li	s1, 0	! line 1521-1534
	bne	s0, s1, beq_else.10561	! line 1521-1534
	jal	x0, beq_cont.10562	! line 1521-1534
beq_else.10561:
	lw	s0, -52(sp)	! line 1522
	lw	s0, 0(s0)	! line 1522
	slli	s0, s0, 2	! line 1522
	lw	s2, -48(sp)	! line 1522
	lw	s2, 0(s2)	! line 1522
	add	s0, s0, s2	! line 1522
	lw	s2, -44(sp)	! line 1523-1533
	lw	t0, 0(s2)	! line 1523-1533
	bne	s0, t0, beq_else.10563	! line 417
	lw	s0, -40(sp)	! line 1525
	lw	s0, 0(s0)	! line 1525
	lw	t6, -36(sp)	! line 1525
	mv	tmp, ra	! line 1525
	mv	t5, s1	! line 1525
	mv	s1, s0	! line 1525
	mv	s0, t5	! line 1525
	subi	sp, sp, 56	! line 1525
	sw	tmp, 0(sp)	! line 1525
	lw	tmp, 0(t6)	! line 1525
	jalr	ra, tmp, 0	! line 1525
	lw	tmp, 0(sp)	! line 1525
	addi	sp, sp, 56	! line 1525
	mv	ra, tmp	! line 1525
	li	s1, 0	! line 1525-1532
	bne	s0, s1, beq_else.10565	! line 1525-1532
	lw	s0, -32(sp)	! line 1527-1531
	lw	s1, 0(s0)	! line 1527-1531
	lw	s2, -28(sp)	! line 1527
	mv	tmp, ra	! line 1527
	mv	s0, s2	! line 1527
	subi	sp, sp, 56	! line 1527
	sw	tmp, 0(sp)	! line 1527
	jal	ra, veciprod.2562	! line 1527
	lw	tmp, 0(sp)	! line 1527
	addi	sp, sp, 56	! line 1527
	mv	ra, tmp	! line 1527
	lw	s0, -44(sp)	! line 1528-1531
	flw	f1, 8(s0)	! line 1528-1531
	flw	f2, -24(sp)	! line 1529
	fmul	f3, f2, f1	! line 1529
	fmul	f0, f3, f0	! line 1529
	lw	s0, -32(sp)	! line 1530-1531
	lw	s1, 0(s0)	! line 1530-1531
	lw	s0, -16(sp)	! line 1530
	fsw	f0, -56(sp)	! line 1530
	fsw	f1, -60(sp)	! line 1530
	mv	tmp, ra	! line 1530
	subi	sp, sp, 64	! line 1530
	sw	tmp, 0(sp)	! line 1530
	jal	ra, veciprod.2562	! line 1530
	lw	tmp, 0(sp)	! line 1530
	addi	sp, sp, 64	! line 1530
	mv	ra, tmp	! line 1530
	flw	f1, -60(sp)	! line 1530
	fmul	f1, f0, f1	! line 1530
	flw	f0, -56(sp)	! line 1531
	flw	f2, -20(sp)	! line 1531
	lw	t6, -8(sp)	! line 1531
	mv	tmp, ra	! line 1531
	subi	sp, sp, 64	! line 1531
	sw	tmp, 0(sp)	! line 1531
	lw	tmp, 0(t6)	! line 1531
	jalr	ra, tmp, 0	! line 1531
	lw	tmp, 0(sp)	! line 1531
	addi	sp, sp, 64	! line 1531
	mv	ra, tmp	! line 1531
	jal	x0, beq_cont.10566	! line 1525-1532
beq_else.10565:
beq_cont.10566:
	jal	x0, beq_cont.10564	! line 417
beq_else.10563:
beq_cont.10564:
beq_cont.10562:
	lw	s0, -12(sp)	! line 1535
	subi	s0, s0, 1	! line 1535
	flw	f0, -24(sp)	! line 1535
	flw	f1, -20(sp)	! line 1535
	lw	s1, -16(sp)	! line 1535
	lw	t6, -4(sp)	! line 1535
	lw	t5, 0(t6)	! line 1535
	jalr	x0, t5, 0	! line 1535
bge_else.10560:
	ret
trace_ray.2865:
	lw	t0, 80(t6)	! line 0
	lw	t1, 76(t6)	! line 0
	lw	t2, 72(t6)	! line 0
	lw	t3, 68(t6)	! line 0
	lw	t4, 64(t6)	! line 0
	lw	t5, 60(t6)	! line 0
	sw	t2, -4(sp)	! line 0
	lw	t2, 56(t6)	! line 0
	sw	t1, -8(sp)	! line 0
	lw	t1, 52(t6)	! line 0
	sw	t2, -12(sp)	! line 0
	lw	t2, 48(t6)	! line 0
	sw	t5, -16(sp)	! line 0
	lw	t5, 44(t6)	! line 0
	sw	t2, -20(sp)	! line 0
	lw	t2, 40(t6)	! line 0
	sw	t2, -24(sp)	! line 0
	lw	t2, 36(t6)	! line 0
	sw	t2, -28(sp)	! line 0
	lw	t2, 32(t6)	! line 0
	sw	t3, -32(sp)	! line 0
	lw	t3, 28(t6)	! line 0
	sw	t0, -36(sp)	! line 0
	lw	t0, 24(t6)	! line 0
	sw	t0, -40(sp)	! line 0
	lw	t0, 20(t6)	! line 0
	sw	t0, -44(sp)	! line 0
	lw	t0, 16(t6)	! line 0
	sw	t4, -48(sp)	! line 0
	lw	t4, 12(t6)	! line 0
	sw	t4, -52(sp)	! line 0
	lw	t4, 8(t6)	! line 0
	sw	t6, -56(sp)	! line 0
	lw	t6, 4(t6)	! line 0
	sw	t6, -60(sp)	! line 1542
	li	t6, 4	! line 1542
	blt	t6, s0, bge_else.10568	! line 1542-1623
	lw	t6, 8(s2)	! line 1543-1622
	fsw	f1, -64(sp)	! line 1544
	sw	s2, -68(sp)	! line 1544
	sw	t5, -72(sp)	! line 1544
	sw	t0, -76(sp)	! line 1544
	sw	t1, -80(sp)	! line 1544
	sw	t4, -84(sp)	! line 1544
	fsw	f0, -88(sp)	! line 1544
	sw	t2, -92(sp)	! line 1544
	sw	s1, -96(sp)	! line 1544
	sw	t6, -100(sp)	! line 1544
	sw	s0, -104(sp)	! line 1544
	mv	tmp, ra	! line 1544
	mv	s0, s1	! line 1544
	mv	t6, t3	! line 1544
	subi	sp, sp, 112	! line 1544
	sw	tmp, 0(sp)	! line 1544
	lw	tmp, 0(t6)	! line 1544
	jalr	ra, tmp, 0	! line 1544
	lw	tmp, 0(sp)	! line 1544
	addi	sp, sp, 112	! line 1544
	mv	ra, tmp	! line 1544
	li	s1, 0	! line 1544-1622
	bne	s0, s1, beq_else.10569	! line 1544-1622
	li	s0, -1	! line 1607
	lw	s1, -104(sp)	! line 1607
	slli	s2, s1, 2	! line 1607
	lw	t0, -100(sp)	! line 1607
	add	s2, t0, s2	! line 1607
	sw	s0, 0(s2)	! line 1607
	li	s0, 0	! line 1609
	bne	s1, s0, beq_else.10570	! line 1609-1621
	ret
beq_else.10570:
	lw	s0, -96(sp)	! line 1610
	lw	s1, -92(sp)	! line 1610
	mv	tmp, ra	! line 1610
	subi	sp, sp, 112	! line 1610
	sw	tmp, 0(sp)	! line 1610
	jal	ra, veciprod.2562	! line 1610
	lw	tmp, 0(sp)	! line 1610
	addi	sp, sp, 112	! line 1610
	mv	ra, tmp	! line 1610
	fneg	f0, f0	! line 1610
	fispos	s0, f0	! line 1612
	li	s1, 0	! line 1612-1620
	bne	s0, s1, beq_else.10572	! line 1612-1620
	ret
beq_else.10572:
	fsqr	f1, f0	! line 1615
	fmul	f0, f1, f0	! line 1615
	flw	f1, -88(sp)	! line 1615
	fmul	f0, f0, f1	! line 1615
	lw	s0, -84(sp)	! line 1615
	flw	f1, 0(s0)	! line 1615
	fmul	f0, f0, f1	! line 1615
	lw	s0, -80(sp)	! line 1616
	flw	f1, 0(s0)	! line 1616
	fadd	f1, f1, f0	! line 1616
	fsw	f1, 0(s0)	! line 1616
	flw	f1, 4(s0)	! line 1617
	fadd	f1, f1, f0	! line 1617
	fsw	f1, 4(s0)	! line 1617
	flw	f1, 8(s0)	! line 1618
	fadd	f0, f1, f0	! line 1618
	fsw	f0, 8(s0)	! line 1618
	ret
beq_else.10569:
	lw	s0, -76(sp)	! line 1546
	lw	s0, 0(s0)	! line 1546
	slli	s1, s0, 2	! line 1547
	lw	s2, -72(sp)	! line 1547
	add	s1, s2, s1	! line 1547
	lw	s1, 0(s1)	! line 1547
	lw	s2, 8(s1)	! line 1548-1602
	lw	t0, 28(s1)	! line 148
	flw	f0, 0(t0)	! line 1549
	flw	f1, -88(sp)	! line 1549
	fmul	f0, f0, f1	! line 1549
	lw	t0, -96(sp)	! line 1551
	lw	t6, -52(sp)	! line 1551
	sw	s2, -108(sp)	! line 1551
	fsw	f0, -112(sp)	! line 1551
	sw	s0, -116(sp)	! line 1551
	sw	s1, -120(sp)	! line 1551
	mv	tmp, ra	! line 1551
	mv	s0, s1	! line 1551
	mv	s1, t0	! line 1551
	subi	sp, sp, 128	! line 1551
	sw	tmp, 0(sp)	! line 1551
	lw	tmp, 0(t6)	! line 1551
	jalr	ra, tmp, 0	! line 1551
	lw	tmp, 0(sp)	! line 1551
	addi	sp, sp, 128	! line 1551
	mv	ra, tmp	! line 1551
	lw	s0, -48(sp)	! line 1552
	lw	s1, -44(sp)	! line 1552
	mv	tmp, ra	! line 1552
	subi	sp, sp, 128	! line 1552
	sw	tmp, 0(sp)	! line 1552
	jal	ra, veccpy.2556	! line 1552
	lw	tmp, 0(sp)	! line 1552
	addi	sp, sp, 128	! line 1552
	mv	ra, tmp	! line 1552
	lw	s0, -120(sp)	! line 1553
	lw	s1, -44(sp)	! line 1553
	lw	t6, -36(sp)	! line 1553
	mv	tmp, ra	! line 1553
	subi	sp, sp, 128	! line 1553
	sw	tmp, 0(sp)	! line 1553
	lw	tmp, 0(t6)	! line 1553
	jalr	ra, tmp, 0	! line 1553
	lw	tmp, 0(sp)	! line 1553
	addi	sp, sp, 128	! line 1553
	mv	ra, tmp	! line 1553
	lw	s0, -116(sp)	! line 1556
	slli	s0, s0, 2	! line 1556
	lw	s1, -40(sp)	! line 1556
	lw	s1, 0(s1)	! line 1556
	add	s0, s0, s1	! line 1556
	lw	s1, -104(sp)	! line 1556
	slli	s2, s1, 2	! line 1556
	lw	t0, -100(sp)	! line 1556
	add	s2, t0, s2	! line 1556
	sw	s0, 0(s2)	! line 1556
	lw	s0, -68(sp)	! line 1557-1602
	lw	s2, 4(s0)	! line 1557-1602
	slli	t1, s1, 2	! line 1558
	add	s2, s2, t1	! line 1558
	lw	s2, 0(s2)	! line 1558
	lw	t1, -44(sp)	! line 1558
	mv	tmp, ra	! line 1558
	mv	s1, t1	! line 1558
	mv	s0, s2	! line 1558
	subi	sp, sp, 128	! line 1558
	sw	tmp, 0(sp)	! line 1558
	jal	ra, veccpy.2556	! line 1558
	lw	tmp, 0(sp)	! line 1558
	addi	sp, sp, 128	! line 1558
	mv	ra, tmp	! line 1558
	lw	s0, -68(sp)	! line 1561-1602
	lw	s1, 12(s0)	! line 1561-1602
	lw	s2, -120(sp)	! line 358
	lw	t0, 28(s2)	! line 358
	flw	f0, 0(t0)	! line 1562
	la	tmp, l.8621
	flw	f1, 0(tmp)	! line 1562
	fless	t0, f0, f1	! line 1562
	li	t1, 0	! line 1562-1571
	bne	t0, t1, beq_else.10575	! line 1562-1571
	li	t0, 1	! line 1565
	lw	t1, -104(sp)	! line 1565
	slli	t2, t1, 2	! line 1565
	add	s1, s1, t2	! line 1565
	sw	t0, 0(s1)	! line 1565
	lw	s1, 16(s0)	! line 1566-1570
	slli	t0, t1, 2	! line 1567
	add	t0, s1, t0	! line 1567
	lw	t0, 0(t0)	! line 1567
	lw	t2, -32(sp)	! line 1567
	sw	s1, -124(sp)	! line 1567
	mv	tmp, ra	! line 1567
	mv	s1, t2	! line 1567
	mv	s0, t0	! line 1567
	subi	sp, sp, 128	! line 1567
	sw	tmp, 0(sp)	! line 1567
	jal	ra, veccpy.2556	! line 1567
	lw	tmp, 0(sp)	! line 1567
	addi	sp, sp, 128	! line 1567
	mv	ra, tmp	! line 1567
	lw	s0, -104(sp)	! line 1568
	slli	s1, s0, 2	! line 1568
	lw	s2, -124(sp)	! line 1568
	add	s1, s2, s1	! line 1568
	lw	s1, 0(s1)	! line 1568
	la	tmp, l.8666
	flw	f0, 0(tmp)	! line 1568
	flw	f1, -112(sp)	! line 1568
	fmul	f0, f0, f1	! line 1568
	mv	tmp, ra	! line 1568
	mv	s0, s1	! line 1568
	subi	sp, sp, 128	! line 1568
	sw	tmp, 0(sp)	! line 1568
	jal	ra, vecscale.2577	! line 1568
	lw	tmp, 0(sp)	! line 1568
	addi	sp, sp, 128	! line 1568
	mv	ra, tmp	! line 1568
	lw	s0, -68(sp)	! line 1569-1570
	lw	s1, 28(s0)	! line 1569-1570
	lw	s2, -104(sp)	! line 1570
	slli	t0, s2, 2	! line 1570
	add	s1, s1, t0	! line 1570
	lw	s1, 0(s1)	! line 1570
	lw	t0, -24(sp)	! line 1570
	mv	tmp, ra	! line 1570
	mv	s0, s1	! line 1570
	mv	s1, t0	! line 1570
	subi	sp, sp, 128	! line 1570
	sw	tmp, 0(sp)	! line 1570
	jal	ra, veccpy.2556	! line 1570
	lw	tmp, 0(sp)	! line 1570
	addi	sp, sp, 128	! line 1570
	mv	ra, tmp	! line 1570
	jal	x0, beq_cont.10576	! line 1562-1571
beq_else.10575:
	lw	t0, -104(sp)	! line 1563
	slli	t2, t0, 2	! line 1563
	add	s1, s1, t2	! line 1563
	sw	t1, 0(s1)	! line 1563
beq_cont.10576:
	la	tmp, l.8668
	flw	f0, 0(tmp)	! line 1573
	lw	s0, -96(sp)	! line 1573
	lw	s1, -24(sp)	! line 1573
	fsw	f0, -128(sp)	! line 1573
	mv	tmp, ra	! line 1573
	subi	sp, sp, 136	! line 1573
	sw	tmp, 0(sp)	! line 1573
	jal	ra, veciprod.2562	! line 1573
	lw	tmp, 0(sp)	! line 1573
	addi	sp, sp, 136	! line 1573
	mv	ra, tmp	! line 1573
	flw	f1, -128(sp)	! line 1573
	fmul	f0, f1, f0	! line 1573
	lw	s0, -96(sp)	! line 1575
	lw	s1, -24(sp)	! line 1575
	mv	tmp, ra	! line 1575
	subi	sp, sp, 136	! line 1575
	sw	tmp, 0(sp)	! line 1575
	jal	ra, vecaccum.2570	! line 1575
	lw	tmp, 0(sp)	! line 1575
	addi	sp, sp, 136	! line 1575
	mv	ra, tmp	! line 1575
	lw	s0, -120(sp)	! line 1577-1602
	lw	s1, 28(s0)	! line 1577-1602
	flw	f0, 4(s1)	! line 1577
	flw	f1, -88(sp)	! line 1577
	fmul	f0, f0, f1	! line 1577
	li	s1, 0	! line 1580
	lw	s2, -20(sp)	! line 1580
	lw	s2, 0(s2)	! line 1580
	lw	t6, -16(sp)	! line 1580
	fsw	f0, -132(sp)	! line 1580
	mv	tmp, ra	! line 1580
	mv	s0, s1	! line 1580
	mv	s1, s2	! line 1580
	subi	sp, sp, 136	! line 1580
	sw	tmp, 0(sp)	! line 1580
	lw	tmp, 0(t6)	! line 1580
	jalr	ra, tmp, 0	! line 1580
	lw	tmp, 0(sp)	! line 1580
	addi	sp, sp, 136	! line 1580
	mv	ra, tmp	! line 1580
	li	s1, 0	! line 1580-1584
	bne	s0, s1, beq_else.10577	! line 1580-1584
	lw	s0, -24(sp)	! line 1581
	lw	s1, -92(sp)	! line 1581
	mv	tmp, ra	! line 1581
	subi	sp, sp, 136	! line 1581
	sw	tmp, 0(sp)	! line 1581
	jal	ra, veciprod.2562	! line 1581
	lw	tmp, 0(sp)	! line 1581
	addi	sp, sp, 136	! line 1581
	mv	ra, tmp	! line 1581
	fneg	f0, f0	! line 1581
	flw	f1, -112(sp)	! line 1581
	fmul	f0, f0, f1	! line 1581
	lw	s0, -96(sp)	! line 1582
	lw	s1, -92(sp)	! line 1582
	fsw	f0, -136(sp)	! line 1582
	mv	tmp, ra	! line 1582
	subi	sp, sp, 144	! line 1582
	sw	tmp, 0(sp)	! line 1582
	jal	ra, veciprod.2562	! line 1582
	lw	tmp, 0(sp)	! line 1582
	addi	sp, sp, 144	! line 1582
	mv	ra, tmp	! line 1582
	fneg	f1, f0	! line 1582
	flw	f0, -136(sp)	! line 1583
	flw	f2, -132(sp)	! line 1583
	lw	t6, -60(sp)	! line 1583
	mv	tmp, ra	! line 1583
	subi	sp, sp, 144	! line 1583
	sw	tmp, 0(sp)	! line 1583
	lw	tmp, 0(t6)	! line 1583
	jalr	ra, tmp, 0	! line 1583
	lw	tmp, 0(sp)	! line 1583
	addi	sp, sp, 144	! line 1583
	mv	ra, tmp	! line 1583
	jal	x0, beq_cont.10578	! line 1580-1584
beq_else.10577:
beq_cont.10578:
	lw	s0, -44(sp)	! line 1587
	lw	t6, -12(sp)	! line 1587
	mv	tmp, ra	! line 1587
	subi	sp, sp, 144	! line 1587
	sw	tmp, 0(sp)	! line 1587
	lw	tmp, 0(t6)	! line 1587
	jalr	ra, tmp, 0	! line 1587
	lw	tmp, 0(sp)	! line 1587
	addi	sp, sp, 144	! line 1587
	mv	ra, tmp	! line 1587
	lw	s0, -28(sp)	! line 1588
	lw	s0, 0(s0)	! line 1588
	subi	s0, s0, 1	! line 1588
	flw	f0, -112(sp)	! line 1588
	flw	f1, -132(sp)	! line 1588
	lw	s1, -96(sp)	! line 1588
	lw	t6, -8(sp)	! line 1588
	mv	tmp, ra	! line 1588
	subi	sp, sp, 144	! line 1588
	sw	tmp, 0(sp)	! line 1588
	lw	tmp, 0(t6)	! line 1588
	jalr	ra, tmp, 0	! line 1588
	lw	tmp, 0(sp)	! line 1588
	addi	sp, sp, 144	! line 1588
	mv	ra, tmp	! line 1588
	la	tmp, l.8672
	flw	f0, 0(tmp)	! line 1591
	flw	f1, -88(sp)	! line 1591
	fless	s0, f0, f1	! line 1591
	li	s1, 0	! line 1591-1602
	bne	s0, s1, beq_else.10579	! line 1591-1602
	ret
beq_else.10579:
	li	s0, 4	! line 1593
	lw	s1, -104(sp)	! line 1593-1595
	blt	s1, s0, bge_else.10581	! line 1593-1595
	jal	x0, bge_cont.10582	! line 1593-1595
bge_else.10581:
	addi	s0, s1, 1	! line 1594
	li	s2, -1	! line 1594
	slli	s0, s0, 2	! line 1594
	lw	t0, -100(sp)	! line 1594
	add	s0, t0, s0	! line 1594
	sw	s2, 0(s0)	! line 1594
bge_cont.10582:
	li	s0, 2	! line 1597
	lw	s2, -108(sp)	! line 1597-1600
	bne	s2, s0, beq_else.10583	! line 1597-1600
	la	tmp, l.8084
	flw	f0, 0(tmp)	! line 1598
	lw	s0, -120(sp)	! line 1598
	lw	s0, 28(s0)	! line 1598
	flw	f2, 0(s0)	! line 1598
	fsub	f0, f0, f2	! line 1598
	fmul	f0, f0, f1	! line 1598
	addi	s0, s1, 1	! line 1599
	lw	s1, -4(sp)	! line 1599
	flw	f1, 0(s1)	! line 1599
	flw	f2, -64(sp)	! line 1599
	fadd	f1, f1, f2	! line 1599
	lw	s1, -96(sp)	! line 1599
	lw	s2, -68(sp)	! line 1599
	lw	t6, -56(sp)	! line 1599
	lw	t5, 0(t6)	! line 1599
	jalr	x0, t5, 0	! line 1599
beq_else.10583:
	ret
bge_else.10568:
	ret
trace_diffuse_ray.2871:
	lw	s2, 48(t6)	! line 0
	lw	t0, 44(t6)	! line 0
	lw	t1, 40(t6)	! line 0
	lw	t2, 36(t6)	! line 0
	lw	t3, 32(t6)	! line 0
	lw	t4, 28(t6)	! line 0
	lw	t5, 24(t6)	! line 0
	sw	t0, -4(sp)	! line 0
	lw	t0, 20(t6)	! line 0
	sw	t5, -8(sp)	! line 0
	lw	t5, 16(t6)	! line 0
	sw	t4, -12(sp)	! line 0
	lw	t4, 12(t6)	! line 0
	sw	t1, -16(sp)	! line 0
	lw	t1, 8(t6)	! line 0
	lw	t6, 4(t6)	! line 0
	sw	t6, -20(sp)	! line 1634
	fsw	f0, -24(sp)	! line 1634
	sw	t2, -28(sp)	! line 1634
	sw	t5, -32(sp)	! line 1634
	sw	s2, -36(sp)	! line 1634
	sw	s0, -40(sp)	! line 1634
	sw	t1, -44(sp)	! line 1634
	sw	t3, -48(sp)	! line 1634
	sw	t4, -52(sp)	! line 1634
	mv	tmp, ra	! line 1634
	mv	t6, t0	! line 1634
	subi	sp, sp, 56	! line 1634
	sw	tmp, 0(sp)	! line 1634
	lw	tmp, 0(t6)	! line 1634
	jalr	ra, tmp, 0	! line 1634
	lw	tmp, 0(sp)	! line 1634
	addi	sp, sp, 56	! line 1634
	mv	ra, tmp	! line 1634
	li	s1, 0	! line 1634-1645
	bne	s0, s1, beq_else.10586	! line 1634-1645
	ret
beq_else.10586:
	lw	s0, -52(sp)	! line 1635
	lw	s0, 0(s0)	! line 1635
	slli	s0, s0, 2	! line 1635
	lw	s1, -48(sp)	! line 1635
	add	s0, s1, s0	! line 1635
	lw	s0, 0(s0)	! line 1635
	lw	s1, -40(sp)	! line 1636
	lw	t6, -44(sp)	! line 1636
	sw	s0, -56(sp)	! line 1636
	mv	tmp, ra	! line 1636
	subi	sp, sp, 64	! line 1636
	sw	tmp, 0(sp)	! line 1636
	lw	tmp, 0(t6)	! line 1636
	jalr	ra, tmp, 0	! line 1636
	lw	tmp, 0(sp)	! line 1636
	addi	sp, sp, 64	! line 1636
	mv	ra, tmp	! line 1636
	lw	s0, -56(sp)	! line 1637
	lw	s1, -32(sp)	! line 1637
	lw	t6, -36(sp)	! line 1637
	mv	tmp, ra	! line 1637
	subi	sp, sp, 64	! line 1637
	sw	tmp, 0(sp)	! line 1637
	lw	tmp, 0(t6)	! line 1637
	jalr	ra, tmp, 0	! line 1637
	lw	tmp, 0(sp)	! line 1637
	addi	sp, sp, 64	! line 1637
	mv	ra, tmp	! line 1637
	li	s0, 0	! line 1640
	lw	s1, -28(sp)	! line 1640
	lw	s1, 0(s1)	! line 1640
	lw	t6, -16(sp)	! line 1640
	mv	tmp, ra	! line 1640
	subi	sp, sp, 64	! line 1640
	sw	tmp, 0(sp)	! line 1640
	lw	tmp, 0(t6)	! line 1640
	jalr	ra, tmp, 0	! line 1640
	lw	tmp, 0(sp)	! line 1640
	addi	sp, sp, 64	! line 1640
	mv	ra, tmp	! line 1640
	li	s1, 0	! line 1640-1644
	bne	s0, s1, beq_else.10588	! line 1640-1644
	lw	s0, -12(sp)	! line 1641
	lw	s1, -8(sp)	! line 1641
	mv	tmp, ra	! line 1641
	subi	sp, sp, 64	! line 1641
	sw	tmp, 0(sp)	! line 1641
	jal	ra, veciprod.2562	! line 1641
	lw	tmp, 0(sp)	! line 1641
	addi	sp, sp, 64	! line 1641
	mv	ra, tmp	! line 1641
	fneg	f0, f0	! line 1641
	fispos	s0, f0	! line 1642
	li	s1, 0	! line 1642
	bne	s0, s1, beq_else.10589	! line 1642
	la	tmp, l.8101
	flw	f0, 0(tmp)	! line 1642
	jal	x0, beq_cont.10590	! line 1642
beq_else.10589:
beq_cont.10590:
	flw	f1, -24(sp)	! line 1643
	fmul	f0, f0, f1	! line 1643
	lw	s0, -56(sp)	! line 1643
	lw	s0, 28(s0)	! line 1643
	flw	f1, 0(s0)	! line 1643
	fmul	f0, f0, f1	! line 1643
	lw	s0, -20(sp)	! line 1643
	lw	s1, -4(sp)	! line 1643
	jal	x0, 	vecaccum.2570	! line 1643
beq_else.10588:
	ret
iter_trace_diffuse_rays.2874:
	lw	t1, 4(t6)	! line 0
	li	t2, 0	! line 1650
	blt	t0, t2, bge_else.10592	! line 1650-1660
	slli	t2, t0, 2	! line 1651
	add	t2, s0, t2	! line 1651
	lw	t2, 0(t2)	! line 1651
	lw	t2, 0(t2)	! line 1651
	sw	s2, -4(sp)	! line 1651
	sw	s1, -8(sp)	! line 1651
	sw	t6, -12(sp)	! line 1651
	sw	t1, -16(sp)	! line 1651
	sw	s0, -20(sp)	! line 1651
	sw	t0, -24(sp)	! line 1651
	mv	tmp, ra	! line 1651
	mv	s0, t2	! line 1651
	subi	sp, sp, 32	! line 1651
	sw	tmp, 0(sp)	! line 1651
	jal	ra, veciprod.2562	! line 1651
	lw	tmp, 0(sp)	! line 1651
	addi	sp, sp, 32	! line 1651
	mv	ra, tmp	! line 1651
	fisneg	s0, f0	! line 1654
	li	s1, 0	! line 1654-1657
	bne	s0, s1, beq_else.10593	! line 1654-1657
	lw	s0, -24(sp)	! line 1657
	slli	s1, s0, 2	! line 1657
	lw	s2, -20(sp)	! line 1657
	add	s1, s2, s1	! line 1657
	lw	s1, 0(s1)	! line 1657
	la	tmp, l.8693
	flw	f1, 0(tmp)	! line 1657
	finv	f1, f1	! line 1657
	fmul	f0, f0, f1	! line 1657
	lw	t0, 4(s1)	! line 1657
	lw	s1, 0(s1)	! line 1657
	lw	t6, -16(sp)	! line 1657
	mv	tmp, ra	! line 1657
	mv	s0, s1	! line 1657
	mv	s1, t0	! line 1657
	subi	sp, sp, 32	! line 1657
	sw	tmp, 0(sp)	! line 1657
	lw	tmp, 0(t6)	! line 1657
	jalr	ra, tmp, 0	! line 1657
	lw	tmp, 0(sp)	! line 1657
	addi	sp, sp, 32	! line 1657
	mv	ra, tmp	! line 1657
	jal	x0, beq_cont.10594	! line 1654-1657
beq_else.10593:
	lw	s0, -24(sp)	! line 1655
	addi	s1, s0, 1	! line 1655
	slli	s1, s1, 2	! line 1655
	lw	s2, -20(sp)	! line 1655
	add	s1, s2, s1	! line 1655
	lw	s1, 0(s1)	! line 1655
	la	tmp, l.8690
	flw	f1, 0(tmp)	! line 1655
	finv	f1, f1	! line 1655
	fmul	f0, f0, f1	! line 1655
	lw	t0, 4(s1)	! line 1655
	lw	s1, 0(s1)	! line 1655
	lw	t6, -16(sp)	! line 1655
	mv	tmp, ra	! line 1655
	mv	s0, s1	! line 1655
	mv	s1, t0	! line 1655
	subi	sp, sp, 32	! line 1655
	sw	tmp, 0(sp)	! line 1655
	lw	tmp, 0(t6)	! line 1655
	jalr	ra, tmp, 0	! line 1655
	lw	tmp, 0(sp)	! line 1655
	addi	sp, sp, 32	! line 1655
	mv	ra, tmp	! line 1655
beq_cont.10594:
	lw	s0, -24(sp)	! line 1659
	subi	t0, s0, 2	! line 1659
	lw	s0, -20(sp)	! line 1659
	lw	s1, -8(sp)	! line 1659
	lw	s2, -4(sp)	! line 1659
	lw	t6, -12(sp)	! line 1659
	lw	t5, 0(t6)	! line 1659
	jalr	x0, t5, 0	! line 1659
bge_else.10592:
	ret
trace_diffuse_rays.2879:
	lw	t0, 8(t6)	! line 0
	lw	t1, 4(t6)	! line 0
	sw	s2, -4(sp)	! line 1665
	sw	s1, -8(sp)	! line 1665
	sw	s0, -12(sp)	! line 1665
	sw	t1, -16(sp)	! line 1665
	mv	tmp, ra	! line 1665
	mv	s0, s2	! line 1665
	mv	t6, t0	! line 1665
	subi	sp, sp, 24	! line 1665
	sw	tmp, 0(sp)	! line 1665
	lw	tmp, 0(t6)	! line 1665
	jalr	ra, tmp, 0	! line 1665
	lw	tmp, 0(sp)	! line 1665
	addi	sp, sp, 24	! line 1665
	mv	ra, tmp	! line 1665
	li	t0, 118	! line 1668
	lw	s0, -12(sp)	! line 1668
	lw	s1, -8(sp)	! line 1668
	lw	s2, -4(sp)	! line 1668
	lw	t6, -16(sp)	! line 1668
	lw	t5, 0(t6)	! line 1668
	jalr	x0, t5, 0	! line 1668
trace_diffuse_ray_80percent.2883:
	lw	t0, 8(t6)	! line 0
	lw	t1, 4(t6)	! line 0
	li	t2, 0	! line 1674
	sw	s2, -4(sp)	! line 1674-1676
	sw	s1, -8(sp)	! line 1674-1676
	sw	t0, -12(sp)	! line 1674-1676
	sw	t1, -16(sp)	! line 1674-1676
	sw	s0, -20(sp)	! line 1674-1676
	bne	s0, t2, beq_else.10596	! line 1674-1676
	jal	x0, beq_cont.10597	! line 1674-1676
beq_else.10596:
	lw	t2, 0(t1)	! line 1675
	mv	tmp, ra	! line 1675
	mv	s0, t2	! line 1675
	mv	t6, t0	! line 1675
	subi	sp, sp, 24	! line 1675
	sw	tmp, 0(sp)	! line 1675
	lw	tmp, 0(t6)	! line 1675
	jalr	ra, tmp, 0	! line 1675
	lw	tmp, 0(sp)	! line 1675
	addi	sp, sp, 24	! line 1675
	mv	ra, tmp	! line 1675
beq_cont.10597:
	li	s0, 1	! line 1678
	lw	s1, -20(sp)	! line 1678-1680
	bne	s1, s0, beq_else.10598	! line 1678-1680
	jal	x0, beq_cont.10599	! line 1678-1680
beq_else.10598:
	lw	s0, -16(sp)	! line 1679
	lw	s2, 4(s0)	! line 1679
	lw	t0, -8(sp)	! line 1679
	lw	t1, -4(sp)	! line 1679
	lw	t6, -12(sp)	! line 1679
	mv	tmp, ra	! line 1679
	mv	s1, t0	! line 1679
	mv	s0, s2	! line 1679
	mv	s2, t1	! line 1679
	subi	sp, sp, 24	! line 1679
	sw	tmp, 0(sp)	! line 1679
	lw	tmp, 0(t6)	! line 1679
	jalr	ra, tmp, 0	! line 1679
	lw	tmp, 0(sp)	! line 1679
	addi	sp, sp, 24	! line 1679
	mv	ra, tmp	! line 1679
beq_cont.10599:
	li	s0, 2	! line 1682
	lw	s1, -20(sp)	! line 1682-1684
	bne	s1, s0, beq_else.10600	! line 1682-1684
	jal	x0, beq_cont.10601	! line 1682-1684
beq_else.10600:
	lw	s0, -16(sp)	! line 1683
	lw	s2, 8(s0)	! line 1683
	lw	t0, -8(sp)	! line 1683
	lw	t1, -4(sp)	! line 1683
	lw	t6, -12(sp)	! line 1683
	mv	tmp, ra	! line 1683
	mv	s1, t0	! line 1683
	mv	s0, s2	! line 1683
	mv	s2, t1	! line 1683
	subi	sp, sp, 24	! line 1683
	sw	tmp, 0(sp)	! line 1683
	lw	tmp, 0(t6)	! line 1683
	jalr	ra, tmp, 0	! line 1683
	lw	tmp, 0(sp)	! line 1683
	addi	sp, sp, 24	! line 1683
	mv	ra, tmp	! line 1683
beq_cont.10601:
	li	s0, 3	! line 1686
	lw	s1, -20(sp)	! line 1686-1688
	bne	s1, s0, beq_else.10602	! line 1686-1688
	jal	x0, beq_cont.10603	! line 1686-1688
beq_else.10602:
	lw	s0, -16(sp)	! line 1687
	lw	s2, 12(s0)	! line 1687
	lw	t0, -8(sp)	! line 1687
	lw	t1, -4(sp)	! line 1687
	lw	t6, -12(sp)	! line 1687
	mv	tmp, ra	! line 1687
	mv	s1, t0	! line 1687
	mv	s0, s2	! line 1687
	mv	s2, t1	! line 1687
	subi	sp, sp, 24	! line 1687
	sw	tmp, 0(sp)	! line 1687
	lw	tmp, 0(t6)	! line 1687
	jalr	ra, tmp, 0	! line 1687
	lw	tmp, 0(sp)	! line 1687
	addi	sp, sp, 24	! line 1687
	mv	ra, tmp	! line 1687
beq_cont.10603:
	li	s0, 4	! line 1690
	lw	s1, -20(sp)	! line 1690-1692
	bne	s1, s0, beq_else.10604	! line 1690-1692
	ret
beq_else.10604:
	lw	s0, -16(sp)	! line 1691
	lw	s0, 16(s0)	! line 1691
	lw	s1, -8(sp)	! line 1691
	lw	s2, -4(sp)	! line 1691
	lw	t6, -12(sp)	! line 1691
	lw	t5, 0(t6)	! line 1691
	jalr	x0, t5, 0	! line 1691
calc_diffuse_using_1point.2887:
	lw	s2, 12(t6)	! line 0
	lw	t0, 8(t6)	! line 0
	lw	t1, 4(t6)	! line 0
	lw	t2, 20(s0)	! line 1699-1709
	lw	t3, 28(s0)	! line 372
	lw	t4, 4(s0)	! line 395
	lw	t5, 16(s0)	! line 343
	slli	t6, s1, 2	! line 1704
	add	t2, t2, t6	! line 1704
	lw	t2, 0(t2)	! line 1704
	sw	t1, -4(sp)	! line 1704
	sw	t0, -8(sp)	! line 1704
	sw	t5, -12(sp)	! line 1704
	sw	s2, -16(sp)	! line 1704
	sw	t4, -20(sp)	! line 1704
	sw	t3, -24(sp)	! line 1704
	sw	s1, -28(sp)	! line 1704
	sw	s0, -32(sp)	! line 1704
	mv	tmp, ra	! line 1704
	mv	s1, t2	! line 1704
	mv	s0, t1	! line 1704
	subi	sp, sp, 40	! line 1704
	sw	tmp, 0(sp)	! line 1704
	jal	ra, veccpy.2556	! line 1704
	lw	tmp, 0(sp)	! line 1704
	addi	sp, sp, 40	! line 1704
	mv	ra, tmp	! line 1704
	lw	s0, -32(sp)	! line 1705-1709
	lw	s0, 24(s0)	! line 1705-1709
	lw	s0, 0(s0)	! line 1706
	lw	s1, -28(sp)	! line 1707
	slli	s2, s1, 2	! line 1707
	lw	t0, -24(sp)	! line 1707
	add	s2, t0, s2	! line 1707
	lw	s2, 0(s2)	! line 1707
	slli	t0, s1, 2	! line 1708
	lw	t1, -20(sp)	! line 1708
	add	t0, t1, t0	! line 1708
	lw	t0, 0(t0)	! line 1708
	lw	t6, -16(sp)	! line 1705-1708
	mv	tmp, ra	! line 1705-1708
	mv	s1, s2	! line 1705-1708
	mv	s2, t0	! line 1705-1708
	subi	sp, sp, 40	! line 1705-1708
	sw	tmp, 0(sp)	! line 1705-1708
	lw	tmp, 0(t6)	! line 1705-1708
	jalr	ra, tmp, 0	! line 1705-1708
	lw	tmp, 0(sp)	! line 1705-1708
	addi	sp, sp, 40	! line 1705-1708
	mv	ra, tmp	! line 1705-1708
	lw	s0, -28(sp)	! line 1709
	slli	s0, s0, 2	! line 1709
	lw	s1, -12(sp)	! line 1709
	add	s0, s1, s0	! line 1709
	lw	s1, 0(s0)	! line 1709
	lw	s0, -8(sp)	! line 1709
	lw	s2, -4(sp)	! line 1709
	jal	x0, 	vecaccumv.2580	! line 1709
calc_diffuse_using_5points.2890:
	lw	t2, 8(t6)	! line 0
	lw	t3, 4(t6)	! line 0
	slli	t4, s0, 2	! line 1717
	add	s1, s1, t4	! line 1717
	lw	s1, 0(s1)	! line 1717
	lw	s1, 20(s1)	! line 1717
	subi	t4, s0, 1	! line 1718
	slli	t4, t4, 2	! line 1718
	add	t4, s2, t4	! line 1718
	lw	t4, 0(t4)	! line 1718
	lw	t4, 20(t4)	! line 1718
	slli	t5, s0, 2	! line 1719
	add	t5, s2, t5	! line 1719
	lw	t5, 0(t5)	! line 1719
	lw	t5, 20(t5)	! line 1719
	addi	t6, s0, 1	! line 1720
	slli	t6, t6, 2	! line 1720
	add	t6, s2, t6	! line 1720
	lw	t6, 0(t6)	! line 1720
	lw	t6, 20(t6)	! line 1720
	sw	t2, -4(sp)	! line 1721
	slli	t2, s0, 2	! line 1721
	add	t0, t0, t2	! line 1721
	lw	t0, 0(t0)	! line 1721
	lw	t0, 20(t0)	! line 1721
	slli	t2, t1, 2	! line 1723
	add	s1, s1, t2	! line 1723
	lw	s1, 0(s1)	! line 1723
	sw	s2, -8(sp)	! line 1723
	sw	s0, -12(sp)	! line 1723
	sw	t0, -16(sp)	! line 1723
	sw	t6, -20(sp)	! line 1723
	sw	t5, -24(sp)	! line 1723
	sw	t3, -28(sp)	! line 1723
	sw	t4, -32(sp)	! line 1723
	sw	t1, -36(sp)	! line 1723
	mv	tmp, ra	! line 1723
	mv	s0, t3	! line 1723
	subi	sp, sp, 40	! line 1723
	sw	tmp, 0(sp)	! line 1723
	jal	ra, veccpy.2556	! line 1723
	lw	tmp, 0(sp)	! line 1723
	addi	sp, sp, 40	! line 1723
	mv	ra, tmp	! line 1723
	lw	s0, -36(sp)	! line 1724
	slli	s1, s0, 2	! line 1724
	lw	s2, -32(sp)	! line 1724
	add	s1, s2, s1	! line 1724
	lw	s1, 0(s1)	! line 1724
	lw	s2, -28(sp)	! line 1724
	mv	tmp, ra	! line 1724
	mv	s0, s2	! line 1724
	subi	sp, sp, 40	! line 1724
	sw	tmp, 0(sp)	! line 1724
	jal	ra, vecadd.2574	! line 1724
	lw	tmp, 0(sp)	! line 1724
	addi	sp, sp, 40	! line 1724
	mv	ra, tmp	! line 1724
	lw	s0, -36(sp)	! line 1725
	slli	s1, s0, 2	! line 1725
	lw	s2, -24(sp)	! line 1725
	add	s1, s2, s1	! line 1725
	lw	s1, 0(s1)	! line 1725
	lw	s2, -28(sp)	! line 1725
	mv	tmp, ra	! line 1725
	mv	s0, s2	! line 1725
	subi	sp, sp, 40	! line 1725
	sw	tmp, 0(sp)	! line 1725
	jal	ra, vecadd.2574	! line 1725
	lw	tmp, 0(sp)	! line 1725
	addi	sp, sp, 40	! line 1725
	mv	ra, tmp	! line 1725
	lw	s0, -36(sp)	! line 1726
	slli	s1, s0, 2	! line 1726
	lw	s2, -20(sp)	! line 1726
	add	s1, s2, s1	! line 1726
	lw	s1, 0(s1)	! line 1726
	lw	s2, -28(sp)	! line 1726
	mv	tmp, ra	! line 1726
	mv	s0, s2	! line 1726
	subi	sp, sp, 40	! line 1726
	sw	tmp, 0(sp)	! line 1726
	jal	ra, vecadd.2574	! line 1726
	lw	tmp, 0(sp)	! line 1726
	addi	sp, sp, 40	! line 1726
	mv	ra, tmp	! line 1726
	lw	s0, -36(sp)	! line 1727
	slli	s1, s0, 2	! line 1727
	lw	s2, -16(sp)	! line 1727
	add	s1, s2, s1	! line 1727
	lw	s1, 0(s1)	! line 1727
	lw	s2, -28(sp)	! line 1727
	mv	tmp, ra	! line 1727
	mv	s0, s2	! line 1727
	subi	sp, sp, 40	! line 1727
	sw	tmp, 0(sp)	! line 1727
	jal	ra, vecadd.2574	! line 1727
	lw	tmp, 0(sp)	! line 1727
	addi	sp, sp, 40	! line 1727
	mv	ra, tmp	! line 1727
	lw	s0, -12(sp)	! line 1729
	slli	s0, s0, 2	! line 1729
	lw	s1, -8(sp)	! line 1729
	add	s0, s1, s0	! line 1729
	lw	s0, 0(s0)	! line 1729
	lw	s0, 16(s0)	! line 1729
	lw	s1, -36(sp)	! line 1730
	slli	s1, s1, 2	! line 1730
	add	s0, s0, s1	! line 1730
	lw	s1, 0(s0)	! line 1730
	lw	s0, -4(sp)	! line 1730
	lw	s2, -28(sp)	! line 1730
	jal	x0, 	vecaccumv.2580	! line 1730
do_without_neighbors.2896:
	lw	s2, 4(t6)	! line 0
	li	t0, 4	! line 1736
	blt	t0, s1, bge_else.10606	! line 1736-1746
	lw	t0, 8(s0)	! line 1738-1745
	li	t1, 0	! line 1739
	slli	t2, s1, 2	! line 1739
	add	t0, t0, t2	! line 1739
	lw	t0, 0(t0)	! line 1739
	blt	t0, t1, bge_else.10607	! line 1739-1745
	lw	t0, 12(s0)	! line 1740-1744
	slli	t2, s1, 2	! line 1741
	add	t0, t0, t2	! line 1741
	lw	t0, 0(t0)	! line 1741
	sw	s0, -4(sp)	! line 1741-1743
	sw	t6, -8(sp)	! line 1741-1743
	sw	s1, -12(sp)	! line 1741-1743
	bne	t0, t1, beq_else.10608	! line 1741-1743
	jal	x0, beq_cont.10609	! line 1741-1743
beq_else.10608:
	mv	tmp, ra	! line 1742
	mv	t6, s2	! line 1742
	subi	sp, sp, 16	! line 1742
	sw	tmp, 0(sp)	! line 1742
	lw	tmp, 0(t6)	! line 1742
	jalr	ra, tmp, 0	! line 1742
	lw	tmp, 0(sp)	! line 1742
	addi	sp, sp, 16	! line 1742
	mv	ra, tmp	! line 1742
beq_cont.10609:
	lw	s0, -12(sp)	! line 1744
	addi	s1, s0, 1	! line 1744
	lw	s0, -4(sp)	! line 1744
	lw	t6, -8(sp)	! line 1744
	lw	t5, 0(t6)	! line 1744
	jalr	x0, t5, 0	! line 1744
bge_else.10607:
	ret
bge_else.10606:
	ret
neighbors_exist.2899:
	lw	s2, 4(t6)	! line 0
	lw	t0, 4(s2)	! line 1751
	addi	t1, s1, 1	! line 1751
	blt	t1, t0, bge_else.10612	! line 1751-1759
	li	s0, 0	! line 1759
	ret
bge_else.10612:
	li	t0, 0	! line 1752
	blt	t0, s1, bge_else.10613	! line 1752-1758
	li	s0, 0	! line 1758
	ret
bge_else.10613:
	lw	s1, 0(s2)	! line 1753
	addi	s2, s0, 1	! line 1753
	blt	s2, s1, bge_else.10614	! line 1753-1757
	li	s0, 0	! line 1757
	ret
bge_else.10614:
	blt	t0, s0, bge_else.10615	! line 1754-1756
	li	s0, 0	! line 1756
	ret
bge_else.10615:
	li	s0, 1	! line 1755
	ret
neighbors_are_available.2906:
	slli	t2, s0, 2	! line 1769
	add	t2, s2, t2	! line 1769
	lw	t2, 0(t2)	! line 1769
	lw	t2, 8(t2)	! line 1769
	slli	t3, t1, 2	! line 1769
	add	t2, t2, t3	! line 1769
	lw	t2, 0(t2)	! line 1769
	slli	t3, s0, 2	! line 1771
	add	s1, s1, t3	! line 1771
	lw	s1, 0(s1)	! line 1771
	lw	s1, 8(s1)	! line 1771
	slli	t3, t1, 2	! line 1771
	add	s1, s1, t3	! line 1771
	lw	s1, 0(s1)	! line 1771
	bne	s1, t2, beq_else.10616	! line 1771-1779
	slli	s1, s0, 2	! line 1772
	add	s1, t0, s1	! line 1772
	lw	s1, 0(s1)	! line 1772
	lw	s1, 8(s1)	! line 1772
	slli	t0, t1, 2	! line 1772
	add	s1, s1, t0	! line 1772
	lw	s1, 0(s1)	! line 1772
	bne	s1, t2, beq_else.10617	! line 1772-1778
	subi	s1, s0, 1	! line 1773
	slli	s1, s1, 2	! line 1773
	add	s1, s2, s1	! line 1773
	lw	s1, 0(s1)	! line 1773
	lw	s1, 8(s1)	! line 1773
	slli	t0, t1, 2	! line 1773
	add	s1, s1, t0	! line 1773
	lw	s1, 0(s1)	! line 1773
	bne	s1, t2, beq_else.10618	! line 1773-1777
	addi	s0, s0, 1	! line 1774
	slli	s0, s0, 2	! line 1774
	add	s0, s2, s0	! line 1774
	lw	s0, 0(s0)	! line 1774
	lw	s0, 8(s0)	! line 1774
	slli	s1, t1, 2	! line 1774
	add	s0, s0, s1	! line 1774
	lw	s0, 0(s0)	! line 1774
	bne	s0, t2, beq_else.10619	! line 1774-1776
	li	s0, 1	! line 1775
	ret
beq_else.10619:
	li	s0, 0	! line 1776
	ret
beq_else.10618:
	li	s0, 0	! line 1777
	ret
beq_else.10617:
	li	s0, 0	! line 1778
	ret
beq_else.10616:
	li	s0, 0	! line 1779
	ret
try_exploit_neighbors.2912:
	lw	t3, 8(t6)	! line 0
	lw	t4, 4(t6)	! line 0
	slli	t5, s0, 2	! line 1785
	add	t5, t0, t5	! line 1785
	lw	t5, 0(t5)	! line 1785
	sw	s1, -4(sp)	! line 1786
	li	s1, 4	! line 1786
	blt	s1, t2, bge_else.10620	! line 1786-1805
	li	s1, 0	! line 1789
	sw	t6, -8(sp)	! line 1789-1804
	lw	t6, 8(t5)	! line 1789-1804
	sw	t4, -12(sp)	! line 1789
	slli	t4, t2, 2	! line 1789
	add	t4, t6, t4	! line 1789
	lw	t4, 0(t4)	! line 1789
	blt	t4, s1, bge_else.10621	! line 1789-1804
	sw	t1, -16(sp)	! line 1791
	sw	s2, -20(sp)	! line 1791
	sw	t5, -24(sp)	! line 1791
	sw	t2, -28(sp)	! line 1791
	sw	t3, -32(sp)	! line 1791
	sw	t0, -36(sp)	! line 1791
	sw	s0, -40(sp)	! line 1791
	mv	tmp, ra	! line 1791
	mv	s1, s2	! line 1791
	mv	s2, t0	! line 1791
	mv	t0, t1	! line 1791
	mv	t1, t2	! line 1791
	subi	sp, sp, 48	! line 1791
	sw	tmp, 0(sp)	! line 1791
	jal	ra, neighbors_are_available.2906	! line 1791
	lw	tmp, 0(sp)	! line 1791
	addi	sp, sp, 48	! line 1791
	mv	ra, tmp	! line 1791
	li	s1, 0	! line 1791-1803
	bne	s0, s1, beq_else.10622	! line 1791-1803
	lw	s0, -40(sp)	! line 1803
	slli	s0, s0, 2	! line 1803
	lw	s1, -36(sp)	! line 1803
	add	s0, s1, s0	! line 1803
	lw	s0, 0(s0)	! line 1803
	lw	s1, -28(sp)	! line 1803
	lw	t6, -32(sp)	! line 1803
	lw	t5, 0(t6)	! line 1803
	jalr	x0, t5, 0	! line 1803
beq_else.10622:
	lw	s0, -24(sp)	! line 1794-1800
	lw	s0, 12(s0)	! line 1794-1800
	lw	t1, -28(sp)	! line 1795
	slli	s2, t1, 2	! line 1795
	add	s0, s0, s2	! line 1795
	lw	s0, 0(s0)	! line 1795
	bne	s0, s1, beq_else.10623	! line 1795-1797
	jal	x0, beq_cont.10624	! line 1795-1797
beq_else.10623:
	lw	s0, -40(sp)	! line 1796
	lw	s1, -20(sp)	! line 1796
	lw	s2, -36(sp)	! line 1796
	lw	t0, -16(sp)	! line 1796
	lw	t6, -12(sp)	! line 1796
	mv	tmp, ra	! line 1796
	subi	sp, sp, 48	! line 1796
	sw	tmp, 0(sp)	! line 1796
	lw	tmp, 0(t6)	! line 1796
	jalr	ra, tmp, 0	! line 1796
	lw	tmp, 0(sp)	! line 1796
	addi	sp, sp, 48	! line 1796
	mv	ra, tmp	! line 1796
beq_cont.10624:
	lw	s0, -28(sp)	! line 1800
	addi	t2, s0, 1	! line 1800
	lw	s0, -40(sp)	! line 1800
	lw	s1, -4(sp)	! line 1800
	lw	s2, -20(sp)	! line 1800
	lw	t0, -36(sp)	! line 1800
	lw	t1, -16(sp)	! line 1800
	lw	t6, -8(sp)	! line 1800
	lw	t5, 0(t6)	! line 1800
	jalr	x0, t5, 0	! line 1800
bge_else.10621:
	ret
bge_else.10620:
	ret
write_ppm_header.2919:
	lw	s1, 4(t6)	! line 0
	li	s2, 80	! line 1811
	print_char s2	! line 1811
	addi	s0, s0, 48	! line 1812
	print_char s0	! line 1812
	li	s0, 10	! line 1813
	print_char s0	! line 1813
	lw	s0, 0(s1)	! line 1814
	sw	s1, -4(sp)	! line 1814
	mv	tmp, ra	! line 1814
	subi	sp, sp, 8	! line 1814
	sw	tmp, 0(sp)	! line 1814
	jal	ra, print_int.2506	! line 1814
	lw	tmp, 0(sp)	! line 1814
	addi	sp, sp, 8	! line 1814
	mv	ra, tmp	! line 1814
	li	s0, 32	! line 1815
	print_char s0	! line 1815
	lw	s0, -4(sp)	! line 1816
	lw	s0, 4(s0)	! line 1816
	mv	tmp, ra	! line 1816
	subi	sp, sp, 8	! line 1816
	sw	tmp, 0(sp)	! line 1816
	jal	ra, print_int.2506	! line 1816
	lw	tmp, 0(sp)	! line 1816
	addi	sp, sp, 8	! line 1816
	mv	ra, tmp	! line 1816
	li	s0, 32	! line 1817
	print_char s0	! line 1817
	li	s0, 255	! line 1818
	mv	tmp, ra	! line 1818
	subi	sp, sp, 8	! line 1818
	sw	tmp, 0(sp)	! line 1818
	jal	ra, print_int.2506	! line 1818
	lw	tmp, 0(sp)	! line 1818
	addi	sp, sp, 8	! line 1818
	mv	ra, tmp	! line 1818
	li	s0, 10	! line 1819
	print_char s0	! line 1819
	ret
write_rgb_element_int.2921:
	ftoi	s0, f0	! line 1824
	li	s1, 255	! line 1825
	blt	s1, s0, bge_else.10627	! line 1825
	li	s1, 0	! line 1825
	blt	s0, s1, bge_else.10629	! line 1825
	jal	x0, bge_cont.10630	! line 1825
bge_else.10629:
	li	s0, 0	! line 1825
bge_cont.10630:
	jal	x0, bge_cont.10628	! line 1825
bge_else.10627:
	li	s0, 255	! line 1825
bge_cont.10628:
	jal	x0, 	print_int.2506	! line 1826
write_rgb_element_char.2923:
	ftoi	s0, f0	! line 1830
	li	s1, 255	! line 1831
	blt	s1, s0, bge_else.10631	! line 1831
	li	s1, 0	! line 1831
	blt	s0, s1, bge_else.10633	! line 1831
	jal	x0, bge_cont.10634	! line 1831
bge_else.10633:
	li	s0, 0	! line 1831
bge_cont.10634:
	jal	x0, bge_cont.10632	! line 1831
bge_else.10631:
	li	s0, 255	! line 1831
bge_cont.10632:
	print_char s0	! line 1832
	ret
write_rgb.2925:
	lw	s1, 4(t6)	! line 0
	li	s2, 3	! line 1836
	bne	s0, s2, beq_else.10635	! line 1836-1847
	flw	f0, 0(s1)	! line 1837
	sw	s1, -4(sp)	! line 1837
	mv	tmp, ra	! line 1837
	subi	sp, sp, 8	! line 1837
	sw	tmp, 0(sp)	! line 1837
	jal	ra, write_rgb_element_int.2921	! line 1837
	lw	tmp, 0(sp)	! line 1837
	addi	sp, sp, 8	! line 1837
	mv	ra, tmp	! line 1837
	li	s0, 32	! line 1838
	print_char s0	! line 1838
	lw	s0, -4(sp)	! line 1839
	flw	f0, 4(s0)	! line 1839
	mv	tmp, ra	! line 1839
	subi	sp, sp, 8	! line 1839
	sw	tmp, 0(sp)	! line 1839
	jal	ra, write_rgb_element_int.2921	! line 1839
	lw	tmp, 0(sp)	! line 1839
	addi	sp, sp, 8	! line 1839
	mv	ra, tmp	! line 1839
	li	s0, 32	! line 1840
	print_char s0	! line 1840
	lw	s0, -4(sp)	! line 1841
	flw	f0, 8(s0)	! line 1841
	mv	tmp, ra	! line 1841
	subi	sp, sp, 8	! line 1841
	sw	tmp, 0(sp)	! line 1841
	jal	ra, write_rgb_element_int.2921	! line 1841
	lw	tmp, 0(sp)	! line 1841
	addi	sp, sp, 8	! line 1841
	mv	ra, tmp	! line 1841
	li	s0, 10	! line 1842
	print_char s0	! line 1842
	ret
beq_else.10635:
	flw	f0, 0(s1)	! line 1844
	sw	s1, -4(sp)	! line 1844
	mv	tmp, ra	! line 1844
	subi	sp, sp, 8	! line 1844
	sw	tmp, 0(sp)	! line 1844
	jal	ra, write_rgb_element_char.2923	! line 1844
	lw	tmp, 0(sp)	! line 1844
	addi	sp, sp, 8	! line 1844
	mv	ra, tmp	! line 1844
	lw	s0, -4(sp)	! line 1845
	flw	f0, 4(s0)	! line 1845
	mv	tmp, ra	! line 1845
	subi	sp, sp, 8	! line 1845
	sw	tmp, 0(sp)	! line 1845
	jal	ra, write_rgb_element_char.2923	! line 1845
	lw	tmp, 0(sp)	! line 1845
	addi	sp, sp, 8	! line 1845
	mv	ra, tmp	! line 1845
	lw	s0, -4(sp)	! line 1846
	flw	f0, 8(s0)	! line 1846
	jal	x0, 	write_rgb_element_char.2923	! line 1846
pretrace_diffuse_rays.2927:
	lw	s2, 12(t6)	! line 0
	lw	t0, 8(t6)	! line 0
	lw	t1, 4(t6)	! line 0
	li	t2, 4	! line 1856
	blt	t2, s1, bge_else.10636	! line 1856-1879
	lw	t2, 8(s0)	! line 1859-1878
	slli	t3, s1, 2	! line 1859
	add	t2, t2, t3	! line 1859
	lw	t2, 0(t2)	! line 1859
	li	t3, 0	! line 1860
	blt	t2, t3, bge_else.10637	! line 1860-1878
	lw	t2, 12(s0)	! line 1862-1877
	slli	t4, s1, 2	! line 1863
	add	t2, t2, t4	! line 1863
	lw	t2, 0(t2)	! line 1863
	sw	s0, -4(sp)	! line 1863-1876
	sw	t6, -8(sp)	! line 1863-1876
	sw	s1, -12(sp)	! line 1863-1876
	bne	t2, t3, beq_else.10638	! line 1863-1876
	jal	x0, beq_cont.10639	! line 1863-1876
beq_else.10638:
	lw	t2, 24(s0)	! line 1864-1875
	lw	t2, 0(t2)	! line 1864
	la	tmp, l.8101
	flw	f0, 0(tmp)	! line 56
	sw	t1, -16(sp)	! line 1865
	sw	s2, -20(sp)	! line 1865
	sw	t0, -24(sp)	! line 1865
	sw	t2, -28(sp)	! line 1865
	mv	tmp, ra	! line 1865
	mv	s0, t1	! line 1865
	subi	sp, sp, 32	! line 1865
	sw	tmp, 0(sp)	! line 1865
	jal	ra, vecfill.2551	! line 1865
	lw	tmp, 0(sp)	! line 1865
	addi	sp, sp, 32	! line 1865
	mv	ra, tmp	! line 1865
	lw	s0, -4(sp)	! line 1868-1875
	lw	s1, 28(s0)	! line 1868-1875
	lw	s2, 4(s0)	! line 395
	lw	t0, -28(sp)	! line 1871
	slli	t0, t0, 2	! line 1871
	lw	t1, -24(sp)	! line 1871
	add	t0, t1, t0	! line 1871
	lw	t0, 0(t0)	! line 1871
	lw	t1, -12(sp)	! line 1872
	slli	t2, t1, 2	! line 1872
	add	s1, s1, t2	! line 1872
	lw	s1, 0(s1)	! line 1872
	slli	t2, t1, 2	! line 1873
	add	s2, s2, t2	! line 1873
	lw	s2, 0(s2)	! line 1873
	lw	t6, -20(sp)	! line 1870-1873
	mv	tmp, ra	! line 1870-1873
	mv	s0, t0	! line 1870-1873
	subi	sp, sp, 32	! line 1870-1873
	sw	tmp, 0(sp)	! line 1870-1873
	lw	tmp, 0(t6)	! line 1870-1873
	jalr	ra, tmp, 0	! line 1870-1873
	lw	tmp, 0(sp)	! line 1870-1873
	addi	sp, sp, 32	! line 1870-1873
	mv	ra, tmp	! line 1870-1873
	lw	s0, -4(sp)	! line 1874-1875
	lw	s1, 20(s0)	! line 1874-1875
	lw	s2, -12(sp)	! line 1875
	slli	t0, s2, 2	! line 1875
	add	s1, s1, t0	! line 1875
	lw	s1, 0(s1)	! line 1875
	lw	t0, -16(sp)	! line 1875
	mv	tmp, ra	! line 1875
	mv	s0, s1	! line 1875
	mv	s1, t0	! line 1875
	subi	sp, sp, 32	! line 1875
	sw	tmp, 0(sp)	! line 1875
	jal	ra, veccpy.2556	! line 1875
	lw	tmp, 0(sp)	! line 1875
	addi	sp, sp, 32	! line 1875
	mv	ra, tmp	! line 1875
beq_cont.10639:
	lw	s0, -12(sp)	! line 1877
	addi	s1, s0, 1	! line 1877
	lw	s0, -4(sp)	! line 1877
	lw	t6, -8(sp)	! line 1877
	lw	t5, 0(t6)	! line 1877
	jalr	x0, t5, 0	! line 1877
bge_else.10637:
	ret
bge_else.10636:
	ret
pretrace_pixels.2930:
	lw	t0, 36(t6)	! line 0
	lw	t1, 32(t6)	! line 0
	lw	t2, 28(t6)	! line 0
	lw	t3, 24(t6)	! line 0
	lw	t4, 20(t6)	! line 0
	lw	t5, 16(t6)	! line 0
	sw	s2, -4(sp)	! line 0
	lw	s2, 12(t6)	! line 0
	sw	t1, -8(sp)	! line 0
	lw	t1, 8(t6)	! line 0
	sw	t6, -12(sp)	! line 0
	lw	t6, 4(t6)	! line 0
	sw	t1, -16(sp)	! line 1885
	li	t1, 0	! line 1885
	blt	s1, t1, bge_else.10642	! line 1885-1905
	flw	f3, 0(t4)	! line 1887
	lw	t1, 0(t6)	! line 1887
	sub	t1, s1, t1	! line 1887
	itof	f4, t1	! line 1887
	fmul	f3, f3, f4	! line 1887
	flw	f4, 0(t3)	! line 1888
	fmul	f4, f4, f3	! line 1888
	fadd	f4, f4, f0	! line 1888
	fsw	f4, 0(s2)	! line 1888
	flw	f4, 4(t3)	! line 1889
	fmul	f4, f4, f3	! line 1889
	fadd	f4, f4, f1	! line 1889
	fsw	f4, 4(s2)	! line 1889
	flw	f4, 8(t3)	! line 1890
	fmul	f3, f4, f3	! line 1890
	fadd	f3, f3, f2	! line 1890
	fsw	f3, 8(s2)	! line 1890
	li	t1, 0	! line 1891
	fsw	f2, -20(sp)	! line 1891
	fsw	f1, -24(sp)	! line 1891
	fsw	f0, -28(sp)	! line 1891
	sw	s2, -32(sp)	! line 1891
	sw	s0, -36(sp)	! line 1891
	sw	s1, -40(sp)	! line 1891
	sw	t0, -44(sp)	! line 1891
	sw	t2, -48(sp)	! line 1891
	sw	t5, -52(sp)	! line 1891
	mv	tmp, ra	! line 1891
	mv	s1, t1	! line 1891
	mv	s0, s2	! line 1891
	subi	sp, sp, 56	! line 1891
	sw	tmp, 0(sp)	! line 1891
	jal	ra, vecunit_sgn.2559	! line 1891
	lw	tmp, 0(sp)	! line 1891
	addi	sp, sp, 56	! line 1891
	mv	ra, tmp	! line 1891
	la	tmp, l.8101
	flw	f0, 0(tmp)	! line 56
	lw	s0, -52(sp)	! line 1892
	mv	tmp, ra	! line 1892
	subi	sp, sp, 56	! line 1892
	sw	tmp, 0(sp)	! line 1892
	jal	ra, vecfill.2551	! line 1892
	lw	tmp, 0(sp)	! line 1892
	addi	sp, sp, 56	! line 1892
	mv	ra, tmp	! line 1892
	lw	s0, -48(sp)	! line 1893
	lw	s1, -44(sp)	! line 1893
	mv	tmp, ra	! line 1893
	subi	sp, sp, 56	! line 1893
	sw	tmp, 0(sp)	! line 1893
	jal	ra, veccpy.2556	! line 1893
	lw	tmp, 0(sp)	! line 1893
	addi	sp, sp, 56	! line 1893
	mv	ra, tmp	! line 1893
	li	s0, 0	! line 1896
	la	tmp, l.8084
	flw	f0, 0(tmp)	! line 1896
	lw	s1, -40(sp)	! line 1896
	slli	s2, s1, 2	! line 1896
	lw	t0, -36(sp)	! line 1896
	add	s2, t0, s2	! line 1896
	lw	s2, 0(s2)	! line 1896
	la	tmp, l.8101
	flw	f1, 0(tmp)	! line 1896
	lw	t1, -32(sp)	! line 1896
	lw	t6, -8(sp)	! line 1896
	mv	tmp, ra	! line 1896
	mv	s1, t1	! line 1896
	subi	sp, sp, 56	! line 1896
	sw	tmp, 0(sp)	! line 1896
	lw	tmp, 0(t6)	! line 1896
	jalr	ra, tmp, 0	! line 1896
	lw	tmp, 0(sp)	! line 1896
	addi	sp, sp, 56	! line 1896
	mv	ra, tmp	! line 1896
	lw	s0, -40(sp)	! line 1897
	slli	s1, s0, 2	! line 1897
	lw	s2, -36(sp)	! line 1897
	add	s1, s2, s1	! line 1897
	lw	s1, 0(s1)	! line 1897
	lw	s1, 0(s1)	! line 1897
	lw	t0, -52(sp)	! line 1897
	mv	tmp, ra	! line 1897
	mv	s0, s1	! line 1897
	mv	s1, t0	! line 1897
	subi	sp, sp, 56	! line 1897
	sw	tmp, 0(sp)	! line 1897
	jal	ra, veccpy.2556	! line 1897
	lw	tmp, 0(sp)	! line 1897
	addi	sp, sp, 56	! line 1897
	mv	ra, tmp	! line 1897
	lw	s0, -40(sp)	! line 1898
	slli	s1, s0, 2	! line 1898
	lw	s2, -36(sp)	! line 1898
	add	s1, s2, s1	! line 1898
	lw	s1, 0(s1)	! line 1898
	lw	s1, 24(s1)	! line 1898
	lw	t0, -4(sp)	! line 1898
	sw	t0, 0(s1)	! line 1898
	slli	s1, s0, 2	! line 1901
	add	s1, s2, s1	! line 1901
	lw	s1, 0(s1)	! line 1901
	li	t1, 0	! line 1901
	lw	t6, -16(sp)	! line 1901
	mv	tmp, ra	! line 1901
	mv	s0, s1	! line 1901
	mv	s1, t1	! line 1901
	subi	sp, sp, 56	! line 1901
	sw	tmp, 0(sp)	! line 1901
	lw	tmp, 0(t6)	! line 1901
	jalr	ra, tmp, 0	! line 1901
	lw	tmp, 0(sp)	! line 1901
	addi	sp, sp, 56	! line 1901
	mv	ra, tmp	! line 1901
	li	s1, 1	! line 1903
	lw	s0, -40(sp)	! line 1903
	subi	s0, s0, 1	! line 1903
	lw	s2, -4(sp)	! line 1903
	sw	s0, -56(sp)	! line 1903
	mv	tmp, ra	! line 1903
	mv	s0, s2	! line 1903
	subi	sp, sp, 64	! line 1903
	sw	tmp, 0(sp)	! line 1903
	jal	ra, add_mod5.2543	! line 1903
	lw	tmp, 0(sp)	! line 1903
	addi	sp, sp, 64	! line 1903
	mv	s2, s0	! line 1903
	mv	ra, tmp	! line 1903
	flw	f0, -28(sp)	! line 1903
	flw	f1, -24(sp)	! line 1903
	flw	f2, -20(sp)	! line 1903
	lw	s0, -36(sp)	! line 1903
	lw	s1, -56(sp)	! line 1903
	lw	t6, -12(sp)	! line 1903
	lw	t5, 0(t6)	! line 1903
	jalr	x0, t5, 0	! line 1903
bge_else.10642:
	ret
pretrace_line.2937:
	lw	t0, 24(t6)	! line 0
	lw	t1, 20(t6)	! line 0
	lw	t2, 16(t6)	! line 0
	lw	t3, 12(t6)	! line 0
	lw	t4, 8(t6)	! line 0
	lw	t5, 4(t6)	! line 0
	flw	f0, 0(t2)	! line 1910
	lw	t2, 4(t5)	! line 1910
	sub	s1, s1, t2	! line 1910
	itof	f1, s1	! line 1910
	fmul	f0, f0, f1	! line 1910
	flw	f1, 0(t1)	! line 1913
	fmul	f1, f1, f0	! line 1913
	flw	f2, 0(t0)	! line 1913
	fadd	f1, f1, f2	! line 1913
	flw	f2, 4(t1)	! line 1914
	fmul	f2, f2, f0	! line 1914
	flw	f3, 4(t0)	! line 1914
	fadd	f2, f2, f3	! line 1914
	flw	f3, 8(t1)	! line 1915
	fmul	f0, f3, f0	! line 1915
	flw	f3, 8(t0)	! line 1915
	fadd	f0, f0, f3	! line 1915
	lw	s1, 0(t4)	! line 1916
	subi	s1, s1, 1	! line 1916
	mv	t6, t3	! line 1916
	fmv	f15, f2	! line 1916
	fmv	f2, f0	! line 1916
	fmv	f0, f1	! line 1916
	fmv	f1, f15	! line 1916
	lw	t5, 0(t6)	! line 1916
	jalr	x0, t5, 0	! line 1916
scan_pixel.2941:
	lw	t3, 24(t6)	! line 0
	lw	t4, 20(t6)	! line 0
	lw	t5, 16(t6)	! line 0
	sw	t2, -4(sp)	! line 0
	lw	t2, 12(t6)	! line 0
	sw	t3, -8(sp)	! line 0
	lw	t3, 8(t6)	! line 0
	sw	t6, -12(sp)	! line 0
	lw	t6, 4(t6)	! line 0
	lw	t3, 0(t3)	! line 1924
	blt	s0, t3, bge_else.10644	! line 1924-1939
	ret
bge_else.10644:
	slli	t3, s0, 2	! line 1927
	add	t3, t0, t3	! line 1927
	lw	t3, 0(t3)	! line 1927
	lw	t3, 0(t3)	! line 1927
	sw	s2, -16(sp)	! line 1927
	sw	t4, -20(sp)	! line 1927
	sw	t6, -24(sp)	! line 1927
	sw	t0, -28(sp)	! line 1927
	sw	t1, -32(sp)	! line 1927
	sw	s1, -36(sp)	! line 1927
	sw	s0, -40(sp)	! line 1927
	sw	t2, -44(sp)	! line 1927
	mv	tmp, ra	! line 1927
	mv	s1, t3	! line 1927
	mv	s0, t5	! line 1927
	subi	sp, sp, 48	! line 1927
	sw	tmp, 0(sp)	! line 1927
	jal	ra, veccpy.2556	! line 1927
	lw	tmp, 0(sp)	! line 1927
	addi	sp, sp, 48	! line 1927
	mv	ra, tmp	! line 1927
	lw	s0, -40(sp)	! line 1930
	lw	s1, -36(sp)	! line 1930
	lw	s2, -32(sp)	! line 1930
	lw	t6, -44(sp)	! line 1930
	mv	tmp, ra	! line 1930
	subi	sp, sp, 48	! line 1930
	sw	tmp, 0(sp)	! line 1930
	lw	tmp, 0(t6)	! line 1930
	jalr	ra, tmp, 0	! line 1930
	lw	tmp, 0(sp)	! line 1930
	addi	sp, sp, 48	! line 1930
	mv	ra, tmp	! line 1930
	li	s1, 0	! line 1930-1933
	bne	s0, s1, beq_else.10646	! line 1930-1933
	lw	s0, -40(sp)	! line 1933
	slli	s2, s0, 2	! line 1933
	lw	t0, -28(sp)	! line 1933
	add	s2, t0, s2	! line 1933
	lw	s2, 0(s2)	! line 1933
	lw	t6, -24(sp)	! line 1933
	mv	tmp, ra	! line 1933
	mv	s0, s2	! line 1933
	subi	sp, sp, 48	! line 1933
	sw	tmp, 0(sp)	! line 1933
	lw	tmp, 0(t6)	! line 1933
	jalr	ra, tmp, 0	! line 1933
	lw	tmp, 0(sp)	! line 1933
	addi	sp, sp, 48	! line 1933
	mv	ra, tmp	! line 1933
	jal	x0, beq_cont.10647	! line 1930-1933
beq_else.10646:
	lw	s0, -40(sp)	! line 1931
	lw	s2, -36(sp)	! line 1931
	lw	t0, -16(sp)	! line 1931
	lw	t1, -28(sp)	! line 1931
	lw	t2, -32(sp)	! line 1931
	lw	t6, -20(sp)	! line 1931
	mv	tmp, ra	! line 1931
	mv	t5, t2	! line 1931
	mv	t2, s1	! line 1931
	mv	s1, s2	! line 1931
	mv	s2, t0	! line 1931
	mv	t0, t1	! line 1931
	mv	t1, t5	! line 1931
	subi	sp, sp, 48	! line 1931
	sw	tmp, 0(sp)	! line 1931
	lw	tmp, 0(t6)	! line 1931
	jalr	ra, tmp, 0	! line 1931
	lw	tmp, 0(sp)	! line 1931
	addi	sp, sp, 48	! line 1931
	mv	ra, tmp	! line 1931
beq_cont.10647:
	lw	s0, -4(sp)	! line 1936
	lw	t6, -8(sp)	! line 1936
	mv	tmp, ra	! line 1936
	subi	sp, sp, 48	! line 1936
	sw	tmp, 0(sp)	! line 1936
	lw	tmp, 0(t6)	! line 1936
	jalr	ra, tmp, 0	! line 1936
	lw	tmp, 0(sp)	! line 1936
	addi	sp, sp, 48	! line 1936
	mv	ra, tmp	! line 1936
	lw	s0, -40(sp)	! line 1938
	addi	s0, s0, 1	! line 1938
	lw	s1, -36(sp)	! line 1938
	lw	s2, -16(sp)	! line 1938
	lw	t0, -28(sp)	! line 1938
	lw	t1, -32(sp)	! line 1938
	lw	t2, -4(sp)	! line 1938
	lw	t6, -12(sp)	! line 1938
	lw	t5, 0(t6)	! line 1938
	jalr	x0, t5, 0	! line 1938
scan_line.2948:
	lw	t3, 12(t6)	! line 0
	lw	t4, 8(t6)	! line 0
	lw	t5, 4(t6)	! line 0
	lw	t5, 4(t5)	! line 1945
	blt	s0, t5, bge_else.10648	! line 1945-1952
	ret
bge_else.10648:
	subi	t5, t5, 1	! line 1947
	sw	t6, -4(sp)	! line 1947-1949
	sw	t1, -8(sp)	! line 1947-1949
	sw	t2, -12(sp)	! line 1947-1949
	sw	t0, -16(sp)	! line 1947-1949
	sw	s2, -20(sp)	! line 1947-1949
	sw	s1, -24(sp)	! line 1947-1949
	sw	s0, -28(sp)	! line 1947-1949
	sw	t3, -32(sp)	! line 1947-1949
	blt	s0, t5, bge_else.10650	! line 1947-1949
	jal	x0, bge_cont.10651	! line 1947-1949
bge_else.10650:
	addi	t5, s0, 1	! line 1948
	mv	tmp, ra	! line 1948
	mv	s2, t1	! line 1948
	mv	s1, t5	! line 1948
	mv	s0, t0	! line 1948
	mv	t6, t4	! line 1948
	subi	sp, sp, 40	! line 1948
	sw	tmp, 0(sp)	! line 1948
	lw	tmp, 0(t6)	! line 1948
	jalr	ra, tmp, 0	! line 1948
	lw	tmp, 0(sp)	! line 1948
	addi	sp, sp, 40	! line 1948
	mv	ra, tmp	! line 1948
bge_cont.10651:
	li	s0, 0	! line 1950
	lw	s1, -28(sp)	! line 1950
	lw	s2, -24(sp)	! line 1950
	lw	t0, -20(sp)	! line 1950
	lw	t1, -16(sp)	! line 1950
	lw	t2, -12(sp)	! line 1950
	lw	t6, -32(sp)	! line 1950
	mv	tmp, ra	! line 1950
	subi	sp, sp, 40	! line 1950
	sw	tmp, 0(sp)	! line 1950
	lw	tmp, 0(t6)	! line 1950
	jalr	ra, tmp, 0	! line 1950
	lw	tmp, 0(sp)	! line 1950
	addi	sp, sp, 40	! line 1950
	mv	ra, tmp	! line 1950
	lw	s0, -28(sp)	! line 1951
	addi	s0, s0, 1	! line 1951
	li	s1, 2	! line 1951
	lw	s2, -8(sp)	! line 1951
	sw	s0, -36(sp)	! line 1951
	mv	tmp, ra	! line 1951
	mv	s0, s2	! line 1951
	subi	sp, sp, 40	! line 1951
	sw	tmp, 0(sp)	! line 1951
	jal	ra, add_mod5.2543	! line 1951
	lw	tmp, 0(sp)	! line 1951
	addi	sp, sp, 40	! line 1951
	mv	t1, s0	! line 1951
	mv	ra, tmp	! line 1951
	lw	s0, -36(sp)	! line 1951
	lw	s1, -20(sp)	! line 1951
	lw	s2, -16(sp)	! line 1951
	lw	t0, -24(sp)	! line 1951
	lw	t2, -12(sp)	! line 1951
	lw	t6, -4(sp)	! line 1951
	lw	t5, 0(t6)	! line 1951
	jalr	x0, t5, 0	! line 1951
create_float5x3array.2955:
	li	s0, 3	! line 1960
	la	tmp, l.8101
	flw	f0, 0(tmp)	! line 1960
	mv	tmp, ra	! line 1960
	subi	sp, sp, 8	! line 1960
	sw	tmp, 0(sp)	! line 1960
	jal	ra, min_caml_create_float_array	! line 1960
	lw	tmp, 0(sp)	! line 1960
	addi	sp, sp, 8	! line 1960
	mv	s1, s0	! line 1960
	mv	ra, tmp	! line 1960
	li	s0, 5	! line 1961
	mv	tmp, ra	! line 1961
	subi	sp, sp, 8	! line 1961
	sw	tmp, 0(sp)	! line 1961
	jal	ra, min_caml_create_array	! line 1961
	lw	tmp, 0(sp)	! line 1961
	addi	sp, sp, 8	! line 1961
	mv	ra, tmp	! line 1961
	li	s1, 3	! line 1962
	la	tmp, l.8101
	flw	f0, 0(tmp)	! line 1962
	sw	s0, -4(sp)	! line 1962
	mv	tmp, ra	! line 1962
	mv	s0, s1	! line 1962
	subi	sp, sp, 8	! line 1962
	sw	tmp, 0(sp)	! line 1962
	jal	ra, min_caml_create_float_array	! line 1962
	lw	tmp, 0(sp)	! line 1962
	addi	sp, sp, 8	! line 1962
	mv	ra, tmp	! line 1962
	lw	s1, -4(sp)	! line 1962
	sw	s0, 4(s1)	! line 1962
	li	s0, 3	! line 1963
	la	tmp, l.8101
	flw	f0, 0(tmp)	! line 1963
	mv	tmp, ra	! line 1963
	subi	sp, sp, 8	! line 1963
	sw	tmp, 0(sp)	! line 1963
	jal	ra, min_caml_create_float_array	! line 1963
	lw	tmp, 0(sp)	! line 1963
	addi	sp, sp, 8	! line 1963
	mv	ra, tmp	! line 1963
	lw	s1, -4(sp)	! line 1963
	sw	s0, 8(s1)	! line 1963
	li	s0, 3	! line 1964
	la	tmp, l.8101
	flw	f0, 0(tmp)	! line 1964
	mv	tmp, ra	! line 1964
	subi	sp, sp, 8	! line 1964
	sw	tmp, 0(sp)	! line 1964
	jal	ra, min_caml_create_float_array	! line 1964
	lw	tmp, 0(sp)	! line 1964
	addi	sp, sp, 8	! line 1964
	mv	ra, tmp	! line 1964
	lw	s1, -4(sp)	! line 1964
	sw	s0, 12(s1)	! line 1964
	li	s0, 3	! line 1965
	la	tmp, l.8101
	flw	f0, 0(tmp)	! line 1965
	mv	tmp, ra	! line 1965
	subi	sp, sp, 8	! line 1965
	sw	tmp, 0(sp)	! line 1965
	jal	ra, min_caml_create_float_array	! line 1965
	lw	tmp, 0(sp)	! line 1965
	addi	sp, sp, 8	! line 1965
	mv	ra, tmp	! line 1965
	lw	s1, -4(sp)	! line 1965
	sw	s0, 16(s1)	! line 1965
	mv	s0, s1	! line 1966
	ret
create_pixel.2957:
	li	s0, 3	! line 1972
	la	tmp, l.8101
	flw	f0, 0(tmp)	! line 1972
	mv	tmp, ra	! line 1972
	subi	sp, sp, 8	! line 1972
	sw	tmp, 0(sp)	! line 1972
	jal	ra, min_caml_create_float_array	! line 1972
	lw	tmp, 0(sp)	! line 1972
	addi	sp, sp, 8	! line 1972
	mv	ra, tmp	! line 1972
	sw	s0, -4(sp)	! line 1973
	mv	tmp, ra	! line 1973
	subi	sp, sp, 8	! line 1973
	sw	tmp, 0(sp)	! line 1973
	jal	ra, create_float5x3array.2955	! line 1973
	lw	tmp, 0(sp)	! line 1973
	addi	sp, sp, 8	! line 1973
	mv	ra, tmp	! line 1973
	li	s1, 5	! line 1974
	li	s2, 0	! line 1974
	sw	s0, -8(sp)	! line 1974
	mv	tmp, ra	! line 1974
	mv	s0, s1	! line 1974
	mv	s1, s2	! line 1974
	subi	sp, sp, 16	! line 1974
	sw	tmp, 0(sp)	! line 1974
	jal	ra, min_caml_create_array	! line 1974
	lw	tmp, 0(sp)	! line 1974
	addi	sp, sp, 16	! line 1974
	mv	ra, tmp	! line 1974
	li	s1, 5	! line 1975
	li	s2, 0	! line 1975
	sw	s0, -12(sp)	! line 1975
	mv	tmp, ra	! line 1975
	mv	s0, s1	! line 1975
	mv	s1, s2	! line 1975
	subi	sp, sp, 16	! line 1975
	sw	tmp, 0(sp)	! line 1975
	jal	ra, min_caml_create_array	! line 1975
	lw	tmp, 0(sp)	! line 1975
	addi	sp, sp, 16	! line 1975
	mv	ra, tmp	! line 1975
	sw	s0, -16(sp)	! line 1976
	mv	tmp, ra	! line 1976
	subi	sp, sp, 24	! line 1976
	sw	tmp, 0(sp)	! line 1976
	jal	ra, create_float5x3array.2955	! line 1976
	lw	tmp, 0(sp)	! line 1976
	addi	sp, sp, 24	! line 1976
	mv	ra, tmp	! line 1976
	sw	s0, -20(sp)	! line 1977
	mv	tmp, ra	! line 1977
	subi	sp, sp, 24	! line 1977
	sw	tmp, 0(sp)	! line 1977
	jal	ra, create_float5x3array.2955	! line 1977
	lw	tmp, 0(sp)	! line 1977
	addi	sp, sp, 24	! line 1977
	mv	ra, tmp	! line 1977
	li	s1, 1	! line 1978
	li	s2, 0	! line 1978
	sw	s0, -24(sp)	! line 1978
	mv	tmp, ra	! line 1978
	mv	s0, s1	! line 1978
	mv	s1, s2	! line 1978
	subi	sp, sp, 32	! line 1978
	sw	tmp, 0(sp)	! line 1978
	jal	ra, min_caml_create_array	! line 1978
	lw	tmp, 0(sp)	! line 1978
	addi	sp, sp, 32	! line 1978
	mv	ra, tmp	! line 1978
	sw	s0, -28(sp)	! line 1979
	mv	tmp, ra	! line 1979
	subi	sp, sp, 32	! line 1979
	sw	tmp, 0(sp)	! line 1979
	jal	ra, create_float5x3array.2955	! line 1979
	lw	tmp, 0(sp)	! line 1979
	addi	sp, sp, 32	! line 1979
	mv	ra, tmp	! line 1979
	mv	s1, hp	! line 1980
	addi	hp, hp, 32	! line 1980
	sw	s0, 28(s1)	! line 1980
	lw	s0, -28(sp)	! line 1980
	sw	s0, 24(s1)	! line 1980
	lw	s0, -24(sp)	! line 1980
	sw	s0, 20(s1)	! line 1980
	lw	s0, -20(sp)	! line 1980
	sw	s0, 16(s1)	! line 1980
	lw	s0, -16(sp)	! line 1980
	sw	s0, 12(s1)	! line 1980
	lw	s0, -12(sp)	! line 1980
	sw	s0, 8(s1)	! line 1980
	lw	s0, -8(sp)	! line 1980
	sw	s0, 4(s1)	! line 1980
	lw	s0, -4(sp)	! line 1980
	sw	s0, 0(s1)	! line 1980
	mv	s0, s1	! line 1980
	ret
init_line_elements.2959:
	li	s2, 0	! line 1985
	blt	s1, s2, bge_else.10652	! line 1985-1989
	sw	s0, -4(sp)	! line 1986
	sw	s1, -8(sp)	! line 1986
	mv	tmp, ra	! line 1986
	subi	sp, sp, 16	! line 1986
	sw	tmp, 0(sp)	! line 1986
	jal	ra, create_pixel.2957	! line 1986
	lw	tmp, 0(sp)	! line 1986
	addi	sp, sp, 16	! line 1986
	mv	ra, tmp	! line 1986
	lw	s1, -8(sp)	! line 1986
	slli	s2, s1, 2	! line 1986
	lw	t0, -4(sp)	! line 1986
	add	s2, t0, s2	! line 1986
	sw	s0, 0(s2)	! line 1986
	subi	s1, s1, 1	! line 1987
	mv	s0, t0	! line 1987
	jal	x0, 	init_line_elements.2959	! line 1987
bge_else.10652:
	ret
create_pixelline.2962:
	lw	s0, 4(t6)	! line 0
	lw	s1, 0(s0)	! line 1994
	sw	s0, -4(sp)	! line 1994
	sw	s1, -8(sp)	! line 1994
	mv	tmp, ra	! line 1994
	subi	sp, sp, 16	! line 1994
	sw	tmp, 0(sp)	! line 1994
	jal	ra, create_pixel.2957	! line 1994
	lw	tmp, 0(sp)	! line 1994
	addi	sp, sp, 16	! line 1994
	mv	s1, s0	! line 1994
	mv	ra, tmp	! line 1994
	lw	s0, -8(sp)	! line 1994
	mv	tmp, ra	! line 1994
	subi	sp, sp, 16	! line 1994
	sw	tmp, 0(sp)	! line 1994
	jal	ra, min_caml_create_array	! line 1994
	lw	tmp, 0(sp)	! line 1994
	addi	sp, sp, 16	! line 1994
	mv	ra, tmp	! line 1994
	lw	s1, -4(sp)	! line 1995
	lw	s1, 0(s1)	! line 1995
	subi	s1, s1, 2	! line 1995
	jal	x0, 	init_line_elements.2959	! line 1995
tan.2964:
	lw	s0, 8(t6)	! line 0
	lw	s1, 4(t6)	! line 0
	sw	s1, -4(sp)	! line 45
	fsw	f0, -8(sp)	! line 45
	sw	s0, -12(sp)	! line 45
	mv	tmp, ra	! line 45
	subi	sp, sp, 16	! line 45
	sw	tmp, 0(sp)	! line 45
	jal	ra, normalize.2484	! line 45
	lw	tmp, 0(sp)	! line 45
	addi	sp, sp, 16	! line 45
	mv	ra, tmp	! line 45
	lw	t6, -12(sp)	! line 2003
	mv	tmp, ra	! line 2003
	subi	sp, sp, 16	! line 2003
	sw	tmp, 0(sp)	! line 2003
	lw	tmp, 0(t6)	! line 2003
	jalr	ra, tmp, 0	! line 2003
	lw	tmp, 0(sp)	! line 2003
	addi	sp, sp, 16	! line 2003
	mv	ra, tmp	! line 2003
	flw	f1, -8(sp)	! line 61
	fsw	f0, -16(sp)	! line 61
	mv	tmp, ra	! line 61
	fmv	f0, f1	! line 61
	subi	sp, sp, 24	! line 61
	sw	tmp, 0(sp)	! line 61
	jal	ra, normalize.2484	! line 61
	lw	tmp, 0(sp)	! line 61
	addi	sp, sp, 24	! line 61
	mv	ra, tmp	! line 61
	lw	t6, -4(sp)	! line 2003
	mv	tmp, ra	! line 2003
	subi	sp, sp, 24	! line 2003
	sw	tmp, 0(sp)	! line 2003
	lw	tmp, 0(t6)	! line 2003
	jalr	ra, tmp, 0	! line 2003
	lw	tmp, 0(sp)	! line 2003
	addi	sp, sp, 24	! line 2003
	mv	ra, tmp	! line 2003
	finv	f0, f0	! line 2003
	flw	f1, -16(sp)	! line 2003
	fmul	f0, f1, f0	! line 2003
	ret
adjust_position.2966:
	lw	s0, 4(t6)	! line 0
	fmul	f0, f0, f0	! line 2008
	la	tmp, l.8672
	flw	f2, 0(tmp)	! line 2008
	fadd	f0, f0, f2	! line 2008
	fsqrt	f0, f0	! line 2008
	la	tmp, l.8084
	flw	f2, 0(tmp)	! line 2009
	finv	f3, f0	! line 2009
	fmul	f2, f2, f3	! line 2009
	fsw	f0, -4(sp)	! line 2010
	sw	s0, -8(sp)	! line 2010
	fsw	f1, -12(sp)	! line 2010
	mv	tmp, ra	! line 2010
	fmv	f0, f2	! line 2010
	subi	sp, sp, 16	! line 2010
	sw	tmp, 0(sp)	! line 2010
	jal	ra, atan.2504	! line 2010
	lw	tmp, 0(sp)	! line 2010
	addi	sp, sp, 16	! line 2010
	mv	ra, tmp	! line 2010
	flw	f1, -12(sp)	! line 2011
	fmul	f0, f1, f0	! line 2011
	lw	t6, -8(sp)	! line 2011
	mv	tmp, ra	! line 2011
	subi	sp, sp, 16	! line 2011
	sw	tmp, 0(sp)	! line 2011
	lw	tmp, 0(t6)	! line 2011
	jalr	ra, tmp, 0	! line 2011
	lw	tmp, 0(sp)	! line 2011
	addi	sp, sp, 16	! line 2011
	mv	ra, tmp	! line 2011
	flw	f1, -4(sp)	! line 2012
	fmul	f0, f0, f1	! line 2012
	ret
calc_dirvec.2969:
	lw	t0, 8(t6)	! line 0
	lw	t1, 4(t6)	! line 0
	li	t2, 5	! line 2017
	blt	s0, t2, bge_else.10653	! line 2017-2033
	fsqr	f2, f0	! line 2018
	fsqr	f3, f1	! line 2018
	fadd	f2, f2, f3	! line 2018
	la	tmp, l.8084
	flw	f3, 0(tmp)	! line 2018
	fadd	f2, f2, f3	! line 2018
	fsqrt	f2, f2	! line 2018
	finv	f3, f2	! line 2019
	fmul	f0, f0, f3	! line 2019
	finv	f3, f2	! line 2020
	fmul	f1, f1, f3	! line 2020
	la	tmp, l.8084
	flw	f3, 0(tmp)	! line 2021
	finv	f2, f2	! line 2021
	fmul	f2, f3, f2	! line 2021
	slli	s0, s1, 2	! line 2024
	add	s0, t0, s0	! line 2024
	lw	s0, 0(s0)	! line 2024
	slli	s1, s2, 2	! line 2025
	add	s1, s0, s1	! line 2025
	lw	s1, 0(s1)	! line 2025
	lw	s1, 0(s1)	! line 2025
	fsw	f2, -4(sp)	! line 2025
	fsw	f0, -8(sp)	! line 2025
	fsw	f1, -12(sp)	! line 2025
	sw	s0, -16(sp)	! line 2025
	sw	s2, -20(sp)	! line 2025
	mv	tmp, ra	! line 2025
	mv	s0, s1	! line 2025
	subi	sp, sp, 24	! line 2025
	sw	tmp, 0(sp)	! line 2025
	jal	ra, vecset.2546	! line 2025
	lw	tmp, 0(sp)	! line 2025
	addi	sp, sp, 24	! line 2025
	mv	ra, tmp	! line 2025
	lw	s0, -20(sp)	! line 2026
	addi	s1, s0, 40	! line 2026
	slli	s1, s1, 2	! line 2026
	lw	s2, -16(sp)	! line 2026
	add	s1, s2, s1	! line 2026
	lw	s1, 0(s1)	! line 2026
	lw	s1, 0(s1)	! line 2026
	flw	f0, -12(sp)	! line 2026
	fneg	f2, f0	! line 2026
	flw	f1, -8(sp)	! line 2026
	flw	f3, -4(sp)	! line 2026
	mv	tmp, ra	! line 2026
	mv	s0, s1	! line 2026
	fmv	f0, f1	! line 2026
	fmv	f1, f3	! line 2026
	subi	sp, sp, 24	! line 2026
	sw	tmp, 0(sp)	! line 2026
	jal	ra, vecset.2546	! line 2026
	lw	tmp, 0(sp)	! line 2026
	addi	sp, sp, 24	! line 2026
	mv	ra, tmp	! line 2026
	lw	s0, -20(sp)	! line 2027
	addi	s1, s0, 80	! line 2027
	slli	s1, s1, 2	! line 2027
	lw	s2, -16(sp)	! line 2027
	add	s1, s2, s1	! line 2027
	lw	s1, 0(s1)	! line 2027
	lw	s1, 0(s1)	! line 2027
	flw	f0, -8(sp)	! line 2027
	fneg	f1, f0	! line 2027
	flw	f2, -12(sp)	! line 2027
	fneg	f3, f2	! line 2027
	flw	f4, -4(sp)	! line 2027
	mv	tmp, ra	! line 2027
	mv	s0, s1	! line 2027
	fmv	f2, f3	! line 2027
	fmv	f0, f4	! line 2027
	subi	sp, sp, 24	! line 2027
	sw	tmp, 0(sp)	! line 2027
	jal	ra, vecset.2546	! line 2027
	lw	tmp, 0(sp)	! line 2027
	addi	sp, sp, 24	! line 2027
	mv	ra, tmp	! line 2027
	lw	s0, -20(sp)	! line 2028
	addi	s1, s0, 1	! line 2028
	slli	s1, s1, 2	! line 2028
	lw	s2, -16(sp)	! line 2028
	add	s1, s2, s1	! line 2028
	lw	s1, 0(s1)	! line 2028
	lw	s1, 0(s1)	! line 2028
	flw	f0, -8(sp)	! line 2028
	fneg	f1, f0	! line 2028
	flw	f2, -12(sp)	! line 2028
	fneg	f3, f2	! line 2028
	flw	f4, -4(sp)	! line 2028
	fneg	f5, f4	! line 2028
	mv	tmp, ra	! line 2028
	mv	s0, s1	! line 2028
	fmv	f2, f5	! line 2028
	fmv	f0, f1	! line 2028
	fmv	f1, f3	! line 2028
	subi	sp, sp, 24	! line 2028
	sw	tmp, 0(sp)	! line 2028
	jal	ra, vecset.2546	! line 2028
	lw	tmp, 0(sp)	! line 2028
	addi	sp, sp, 24	! line 2028
	mv	ra, tmp	! line 2028
	lw	s0, -20(sp)	! line 2029
	addi	s1, s0, 41	! line 2029
	slli	s1, s1, 2	! line 2029
	lw	s2, -16(sp)	! line 2029
	add	s1, s2, s1	! line 2029
	lw	s1, 0(s1)	! line 2029
	lw	s1, 0(s1)	! line 2029
	flw	f0, -8(sp)	! line 2029
	fneg	f1, f0	! line 2029
	flw	f2, -4(sp)	! line 2029
	fneg	f3, f2	! line 2029
	flw	f4, -12(sp)	! line 2029
	mv	tmp, ra	! line 2029
	mv	s0, s1	! line 2029
	fmv	f2, f4	! line 2029
	fmv	f0, f1	! line 2029
	fmv	f1, f3	! line 2029
	subi	sp, sp, 24	! line 2029
	sw	tmp, 0(sp)	! line 2029
	jal	ra, vecset.2546	! line 2029
	lw	tmp, 0(sp)	! line 2029
	addi	sp, sp, 24	! line 2029
	mv	ra, tmp	! line 2029
	lw	s0, -20(sp)	! line 2030
	addi	s0, s0, 81	! line 2030
	slli	s0, s0, 2	! line 2030
	lw	s1, -16(sp)	! line 2030
	add	s0, s1, s0	! line 2030
	lw	s0, 0(s0)	! line 2030
	lw	s0, 0(s0)	! line 2030
	flw	f0, -4(sp)	! line 2030
	fneg	f0, f0	! line 2030
	flw	f1, -8(sp)	! line 2030
	flw	f2, -12(sp)	! line 2030
	jal	x0, 	vecset.2546	! line 2030
bge_else.10653:
	fsw	f2, -24(sp)	! line 2032
	sw	s2, -20(sp)	! line 2032
	sw	s1, -28(sp)	! line 2032
	sw	t6, -32(sp)	! line 2032
	fsw	f3, -36(sp)	! line 2032
	sw	t1, -40(sp)	! line 2032
	sw	s0, -44(sp)	! line 2032
	mv	tmp, ra	! line 2032
	mv	t6, t1	! line 2032
	fmv	f0, f1	! line 2032
	fmv	f1, f2	! line 2032
	subi	sp, sp, 48	! line 2032
	sw	tmp, 0(sp)	! line 2032
	lw	tmp, 0(t6)	! line 2032
	jalr	ra, tmp, 0	! line 2032
	lw	tmp, 0(sp)	! line 2032
	addi	sp, sp, 48	! line 2032
	mv	ra, tmp	! line 2032
	lw	s0, -44(sp)	! line 2033
	addi	s0, s0, 1	! line 2033
	flw	f1, -36(sp)	! line 2033
	lw	t6, -40(sp)	! line 2033
	fsw	f0, -48(sp)	! line 2033
	sw	s0, -52(sp)	! line 2033
	mv	tmp, ra	! line 2033
	subi	sp, sp, 56	! line 2033
	sw	tmp, 0(sp)	! line 2033
	lw	tmp, 0(t6)	! line 2033
	jalr	ra, tmp, 0	! line 2033
	lw	tmp, 0(sp)	! line 2033
	addi	sp, sp, 56	! line 2033
	fmv	f1, f0	! line 2033
	mv	ra, tmp	! line 2033
	flw	f0, -48(sp)	! line 2033
	flw	f2, -24(sp)	! line 2033
	flw	f3, -36(sp)	! line 2033
	lw	s0, -52(sp)	! line 2033
	lw	s1, -28(sp)	! line 2033
	lw	s2, -20(sp)	! line 2033
	lw	t6, -32(sp)	! line 2033
	lw	t5, 0(t6)	! line 2033
	jalr	x0, t5, 0	! line 2033
calc_dirvecs.2977:
	lw	t0, 4(t6)	! line 0
	li	t1, 0	! line 2038
	blt	s0, t1, bge_else.10654	! line 2038-2047
	itof	f1, s0	! line 2040
	la	tmp, l.8804
	flw	f2, 0(tmp)	! line 2040
	fmul	f1, f1, f2	! line 2040
	la	tmp, l.8805
	flw	f2, 0(tmp)	! line 2040
	fsub	f2, f1, f2	! line 2040
	li	t1, 0	! line 2041
	la	tmp, l.8101
	flw	f1, 0(tmp)	! line 2041
	sw	t6, -4(sp)	! line 2041
	fsw	f0, -8(sp)	! line 2041
	sw	s1, -12(sp)	! line 2041
	sw	t0, -16(sp)	! line 2041
	sw	s2, -20(sp)	! line 2041
	sw	s0, -24(sp)	! line 2041
	mv	tmp, ra	! line 2041
	mv	s0, t1	! line 2041
	mv	t6, t0	! line 2041
	fmv	f3, f0	! line 2041
	fmv	f0, f1	! line 2041
	subi	sp, sp, 32	! line 2041
	sw	tmp, 0(sp)	! line 2041
	lw	tmp, 0(t6)	! line 2041
	jalr	ra, tmp, 0	! line 2041
	lw	tmp, 0(sp)	! line 2041
	addi	sp, sp, 32	! line 2041
	mv	ra, tmp	! line 2041
	lw	s0, -24(sp)	! line 2043
	itof	f0, s0	! line 2043
	la	tmp, l.8804
	flw	f1, 0(tmp)	! line 2043
	fmul	f0, f0, f1	! line 2043
	la	tmp, l.8672
	flw	f1, 0(tmp)	! line 2043
	fadd	f2, f0, f1	! line 2043
	li	s1, 0	! line 2044
	la	tmp, l.8101
	flw	f0, 0(tmp)	! line 2044
	lw	s2, -20(sp)	! line 2044
	addi	t0, s2, 2	! line 2044
	flw	f3, -8(sp)	! line 2044
	lw	t1, -12(sp)	! line 2044
	lw	t6, -16(sp)	! line 2044
	mv	tmp, ra	! line 2044
	mv	s2, t0	! line 2044
	mv	s0, s1	! line 2044
	mv	s1, t1	! line 2044
	fmv	f1, f0	! line 2044
	subi	sp, sp, 32	! line 2044
	sw	tmp, 0(sp)	! line 2044
	lw	tmp, 0(t6)	! line 2044
	jalr	ra, tmp, 0	! line 2044
	lw	tmp, 0(sp)	! line 2044
	addi	sp, sp, 32	! line 2044
	mv	ra, tmp	! line 2044
	li	s1, 1	! line 2046
	lw	s0, -24(sp)	! line 2046
	subi	s0, s0, 1	! line 2046
	lw	s2, -12(sp)	! line 2046
	sw	s0, -28(sp)	! line 2046
	mv	tmp, ra	! line 2046
	mv	s0, s2	! line 2046
	subi	sp, sp, 32	! line 2046
	sw	tmp, 0(sp)	! line 2046
	jal	ra, add_mod5.2543	! line 2046
	lw	tmp, 0(sp)	! line 2046
	addi	sp, sp, 32	! line 2046
	mv	s1, s0	! line 2046
	mv	ra, tmp	! line 2046
	flw	f0, -8(sp)	! line 2046
	lw	s0, -28(sp)	! line 2046
	lw	s2, -20(sp)	! line 2046
	lw	t6, -4(sp)	! line 2046
	lw	t5, 0(t6)	! line 2046
	jalr	x0, t5, 0	! line 2046
bge_else.10654:
	ret
calc_dirvec_rows.2982:
	lw	t0, 4(t6)	! line 0
	li	t1, 0	! line 2052
	blt	s0, t1, bge_else.10656	! line 2052-2056
	itof	f0, s0	! line 2053
	la	tmp, l.8804
	flw	f1, 0(tmp)	! line 2053
	fmul	f0, f0, f1	! line 2053
	la	tmp, l.8805
	flw	f1, 0(tmp)	! line 2053
	fsub	f0, f0, f1	! line 2053
	li	t1, 4	! line 2054
	sw	t6, -4(sp)	! line 2054
	sw	s2, -8(sp)	! line 2054
	sw	s1, -12(sp)	! line 2054
	sw	s0, -16(sp)	! line 2054
	mv	tmp, ra	! line 2054
	mv	s0, t1	! line 2054
	mv	t6, t0	! line 2054
	subi	sp, sp, 24	! line 2054
	sw	tmp, 0(sp)	! line 2054
	lw	tmp, 0(t6)	! line 2054
	jalr	ra, tmp, 0	! line 2054
	lw	tmp, 0(sp)	! line 2054
	addi	sp, sp, 24	! line 2054
	mv	ra, tmp	! line 2054
	lw	s0, -16(sp)	! line 2055
	subi	s0, s0, 1	! line 2055
	li	s1, 2	! line 2055
	lw	s2, -12(sp)	! line 2055
	sw	s0, -20(sp)	! line 2055
	mv	tmp, ra	! line 2055
	mv	s0, s2	! line 2055
	subi	sp, sp, 24	! line 2055
	sw	tmp, 0(sp)	! line 2055
	jal	ra, add_mod5.2543	! line 2055
	lw	tmp, 0(sp)	! line 2055
	addi	sp, sp, 24	! line 2055
	mv	s1, s0	! line 2055
	mv	ra, tmp	! line 2055
	lw	s0, -8(sp)	! line 2055
	addi	s2, s0, 4	! line 2055
	lw	s0, -20(sp)	! line 2055
	lw	t6, -4(sp)	! line 2055
	lw	t5, 0(t6)	! line 2055
	jalr	x0, t5, 0	! line 2055
bge_else.10656:
	ret
create_dirvec.2986:
	lw	s0, 4(t6)	! line 0
	li	s1, 3	! line 2063
	la	tmp, l.8101
	flw	f0, 0(tmp)	! line 2063
	sw	s0, -4(sp)	! line 2063
	mv	tmp, ra	! line 2063
	mv	s0, s1	! line 2063
	subi	sp, sp, 8	! line 2063
	sw	tmp, 0(sp)	! line 2063
	jal	ra, min_caml_create_float_array	! line 2063
	lw	tmp, 0(sp)	! line 2063
	addi	sp, sp, 8	! line 2063
	mv	s1, s0	! line 2063
	mv	ra, tmp	! line 2063
	lw	s0, -4(sp)	! line 2064
	lw	s0, 0(s0)	! line 2064
	sw	s1, -8(sp)	! line 2064
	mv	tmp, ra	! line 2064
	subi	sp, sp, 16	! line 2064
	sw	tmp, 0(sp)	! line 2064
	jal	ra, min_caml_create_array	! line 2064
	lw	tmp, 0(sp)	! line 2064
	addi	sp, sp, 16	! line 2064
	mv	ra, tmp	! line 2064
	mv	s1, hp	! line 2065
	addi	hp, hp, 8	! line 2065
	sw	s0, 4(s1)	! line 2065
	lw	s0, -8(sp)	! line 2065
	sw	s0, 0(s1)	! line 2065
	mv	s0, s1	! line 2065
	ret
create_dirvec_elements.2988:
	lw	s2, 4(t6)	! line 0
	li	t0, 0	! line 2069
	blt	s1, t0, bge_else.10658	! line 2069-2072
	sw	t6, -4(sp)	! line 2070
	sw	s0, -8(sp)	! line 2070
	sw	s1, -12(sp)	! line 2070
	mv	tmp, ra	! line 2070
	mv	t6, s2	! line 2070
	subi	sp, sp, 16	! line 2070
	sw	tmp, 0(sp)	! line 2070
	lw	tmp, 0(t6)	! line 2070
	jalr	ra, tmp, 0	! line 2070
	lw	tmp, 0(sp)	! line 2070
	addi	sp, sp, 16	! line 2070
	mv	ra, tmp	! line 2070
	lw	s1, -12(sp)	! line 2070
	slli	s2, s1, 2	! line 2070
	lw	t0, -8(sp)	! line 2070
	add	s2, t0, s2	! line 2070
	sw	s0, 0(s2)	! line 2070
	subi	s1, s1, 1	! line 2071
	lw	t6, -4(sp)	! line 2071
	mv	s0, t0	! line 2071
	lw	t5, 0(t6)	! line 2071
	jalr	x0, t5, 0	! line 2071
bge_else.10658:
	ret
create_dirvecs.2991:
	lw	s1, 12(t6)	! line 0
	lw	s2, 8(t6)	! line 0
	lw	t0, 4(t6)	! line 0
	li	t1, 0	! line 2076
	blt	s0, t1, bge_else.10660	! line 2076-2080
	li	t1, 120	! line 2077
	sw	t6, -4(sp)	! line 2077
	sw	s2, -8(sp)	! line 2077
	sw	s1, -12(sp)	! line 2077
	sw	s0, -16(sp)	! line 2077
	sw	t1, -20(sp)	! line 2077
	mv	tmp, ra	! line 2077
	mv	t6, t0	! line 2077
	subi	sp, sp, 24	! line 2077
	sw	tmp, 0(sp)	! line 2077
	lw	tmp, 0(t6)	! line 2077
	jalr	ra, tmp, 0	! line 2077
	lw	tmp, 0(sp)	! line 2077
	addi	sp, sp, 24	! line 2077
	mv	s1, s0	! line 2077
	mv	ra, tmp	! line 2077
	lw	s0, -20(sp)	! line 2077
	mv	tmp, ra	! line 2077
	subi	sp, sp, 24	! line 2077
	sw	tmp, 0(sp)	! line 2077
	jal	ra, min_caml_create_array	! line 2077
	lw	tmp, 0(sp)	! line 2077
	addi	sp, sp, 24	! line 2077
	mv	ra, tmp	! line 2077
	lw	s1, -16(sp)	! line 2077
	slli	s2, s1, 2	! line 2077
	lw	t0, -12(sp)	! line 2077
	add	s2, t0, s2	! line 2077
	sw	s0, 0(s2)	! line 2077
	slli	s0, s1, 2	! line 2078
	add	s0, t0, s0	! line 2078
	lw	s0, 0(s0)	! line 2078
	li	s2, 118	! line 2078
	lw	t6, -8(sp)	! line 2078
	mv	tmp, ra	! line 2078
	mv	s1, s2	! line 2078
	subi	sp, sp, 24	! line 2078
	sw	tmp, 0(sp)	! line 2078
	lw	tmp, 0(t6)	! line 2078
	jalr	ra, tmp, 0	! line 2078
	lw	tmp, 0(sp)	! line 2078
	addi	sp, sp, 24	! line 2078
	mv	ra, tmp	! line 2078
	lw	s0, -16(sp)	! line 2079
	subi	s0, s0, 1	! line 2079
	lw	t6, -4(sp)	! line 2079
	lw	t5, 0(t6)	! line 2079
	jalr	x0, t5, 0	! line 2079
bge_else.10660:
	ret
init_dirvec_constants.2993:
	lw	s2, 4(t6)	! line 0
	li	t0, 0	! line 2086
	blt	s1, t0, bge_else.10662	! line 2086-2089
	slli	t0, s1, 2	! line 2087
	add	t0, s0, t0	! line 2087
	lw	t0, 0(t0)	! line 2087
	lw	t1, 4(t0)	! line 2087
	lw	t0, 0(t0)	! line 2087
	sw	s0, -4(sp)	! line 2087
	sw	t6, -8(sp)	! line 2087
	sw	s1, -12(sp)	! line 2087
	mv	tmp, ra	! line 2087
	mv	s1, t1	! line 2087
	mv	s0, t0	! line 2087
	mv	t6, s2	! line 2087
	subi	sp, sp, 16	! line 2087
	sw	tmp, 0(sp)	! line 2087
	lw	tmp, 0(t6)	! line 2087
	jalr	ra, tmp, 0	! line 2087
	lw	tmp, 0(sp)	! line 2087
	addi	sp, sp, 16	! line 2087
	mv	ra, tmp	! line 2087
	lw	s0, -12(sp)	! line 2088
	subi	s1, s0, 1	! line 2088
	lw	s0, -4(sp)	! line 2088
	lw	t6, -8(sp)	! line 2088
	lw	t5, 0(t6)	! line 2088
	jalr	x0, t5, 0	! line 2088
bge_else.10662:
	ret
init_vecset_constants.2996:
	lw	s1, 8(t6)	! line 0
	lw	s2, 4(t6)	! line 0
	li	t0, 0	! line 2093
	blt	s0, t0, bge_else.10664	! line 2093-2096
	slli	t0, s0, 2	! line 2094
	add	s2, s2, t0	! line 2094
	lw	s2, 0(s2)	! line 2094
	li	t0, 119	! line 2094
	sw	t6, -4(sp)	! line 2094
	sw	s0, -8(sp)	! line 2094
	mv	tmp, ra	! line 2094
	mv	s0, s2	! line 2094
	mv	t6, s1	! line 2094
	mv	s1, t0	! line 2094
	subi	sp, sp, 16	! line 2094
	sw	tmp, 0(sp)	! line 2094
	lw	tmp, 0(t6)	! line 2094
	jalr	ra, tmp, 0	! line 2094
	lw	tmp, 0(sp)	! line 2094
	addi	sp, sp, 16	! line 2094
	mv	ra, tmp	! line 2094
	lw	s0, -8(sp)	! line 2095
	subi	s0, s0, 1	! line 2095
	lw	t6, -4(sp)	! line 2095
	lw	t5, 0(t6)	! line 2095
	jalr	x0, t5, 0	! line 2095
bge_else.10664:
	ret
init_dirvecs.2998:
	lw	s0, 12(t6)	! line 0
	lw	s1, 8(t6)	! line 0
	lw	s2, 4(t6)	! line 0
	li	t0, 4	! line 2100
	sw	s0, -4(sp)	! line 2100
	sw	s2, -8(sp)	! line 2100
	mv	tmp, ra	! line 2100
	mv	s0, t0	! line 2100
	mv	t6, s1	! line 2100
	subi	sp, sp, 16	! line 2100
	sw	tmp, 0(sp)	! line 2100
	lw	tmp, 0(t6)	! line 2100
	jalr	ra, tmp, 0	! line 2100
	lw	tmp, 0(sp)	! line 2100
	addi	sp, sp, 16	! line 2100
	mv	ra, tmp	! line 2100
	li	s0, 9	! line 2101
	li	s1, 0	! line 2101
	lw	t6, -8(sp)	! line 2101
	mv	tmp, ra	! line 2101
	mv	s2, s1	! line 2101
	subi	sp, sp, 16	! line 2101
	sw	tmp, 0(sp)	! line 2101
	lw	tmp, 0(t6)	! line 2101
	jalr	ra, tmp, 0	! line 2101
	lw	tmp, 0(sp)	! line 2101
	addi	sp, sp, 16	! line 2101
	mv	ra, tmp	! line 2101
	li	s0, 4	! line 2102
	lw	t6, -4(sp)	! line 2102
	lw	t5, 0(t6)	! line 2102
	jalr	x0, t5, 0	! line 2102
add_reflection.3000:
	lw	s2, 12(t6)	! line 0
	lw	t0, 8(t6)	! line 0
	lw	t6, 4(t6)	! line 0
	sw	t0, -4(sp)	! line 2109
	sw	s0, -8(sp)	! line 2109
	sw	s1, -12(sp)	! line 2109
	fsw	f0, -16(sp)	! line 2109
	sw	s2, -20(sp)	! line 2109
	fsw	f3, -24(sp)	! line 2109
	fsw	f2, -28(sp)	! line 2109
	fsw	f1, -32(sp)	! line 2109
	mv	tmp, ra	! line 2109
	subi	sp, sp, 40	! line 2109
	sw	tmp, 0(sp)	! line 2109
	lw	tmp, 0(t6)	! line 2109
	jalr	ra, tmp, 0	! line 2109
	lw	tmp, 0(sp)	! line 2109
	addi	sp, sp, 40	! line 2109
	mv	ra, tmp	! line 2109
	lw	s1, 0(s0)	! line 2110-2113
	flw	f0, -32(sp)	! line 2110
	flw	f1, -28(sp)	! line 2110
	flw	f2, -24(sp)	! line 2110
	sw	s0, -36(sp)	! line 2110
	mv	tmp, ra	! line 2110
	mv	s0, s1	! line 2110
	subi	sp, sp, 40	! line 2110
	sw	tmp, 0(sp)	! line 2110
	jal	ra, vecset.2546	! line 2110
	lw	tmp, 0(sp)	! line 2110
	addi	sp, sp, 40	! line 2110
	mv	ra, tmp	! line 2110
	lw	s0, -36(sp)	! line 2111-2113
	lw	s1, 4(s0)	! line 2111-2113
	lw	s2, 0(s0)	! line 2111-2113
	lw	t6, -20(sp)	! line 2111
	mv	tmp, ra	! line 2111
	mv	s0, s2	! line 2111
	subi	sp, sp, 40	! line 2111
	sw	tmp, 0(sp)	! line 2111
	lw	tmp, 0(t6)	! line 2111
	jalr	ra, tmp, 0	! line 2111
	lw	tmp, 0(sp)	! line 2111
	addi	sp, sp, 40	! line 2111
	mv	ra, tmp	! line 2111
	mv	s0, hp	! line 2113
	addi	hp, hp, 16	! line 2113
	flw	f0, -16(sp)	! line 2113
	fsw	f0, 8(s0)	! line 2113
	lw	s1, -36(sp)	! line 2113
	sw	s1, 4(s0)	! line 2113
	lw	s1, -12(sp)	! line 2113
	sw	s1, 0(s0)	! line 2113
	lw	s1, -8(sp)	! line 2113
	slli	s1, s1, 2	! line 2113
	lw	s2, -4(sp)	! line 2113
	add	s1, s2, s1	! line 2113
	sw	s0, 0(s1)	! line 2113
	ret
setup_rect_reflection.3007:
	lw	s2, 12(t6)	! line 0
	lw	t0, 8(t6)	! line 0
	lw	t6, 4(t6)	! line 0
	slli	s0, s0, 2	! line 2118
	lw	t1, 0(s2)	! line 2119
	la	tmp, l.8084
	flw	f0, 0(tmp)	! line 2120
	lw	s1, 28(s1)	! line 2120
	flw	f1, 0(s1)	! line 2120
	fsub	f0, f0, f1	! line 2120
	flw	f1, 0(t0)	! line 2121
	fneg	f1, f1	! line 2121
	flw	f2, 4(t0)	! line 2122
	fneg	f2, f2	! line 2122
	flw	f3, 8(t0)	! line 2123
	fneg	f3, f3	! line 2123
	addi	s1, s0, 1	! line 2124
	flw	f4, 0(t0)	! line 2124
	sw	s2, -4(sp)	! line 2124
	fsw	f2, -8(sp)	! line 2124
	fsw	f3, -12(sp)	! line 2124
	fsw	f1, -16(sp)	! line 2124
	fsw	f0, -20(sp)	! line 2124
	sw	t6, -24(sp)	! line 2124
	sw	t0, -28(sp)	! line 2124
	sw	s0, -32(sp)	! line 2124
	sw	t1, -36(sp)	! line 2124
	mv	tmp, ra	! line 2124
	mv	s0, t1	! line 2124
	fmv	f1, f4	! line 2124
	subi	sp, sp, 40	! line 2124
	sw	tmp, 0(sp)	! line 2124
	lw	tmp, 0(t6)	! line 2124
	jalr	ra, tmp, 0	! line 2124
	lw	tmp, 0(sp)	! line 2124
	addi	sp, sp, 40	! line 2124
	mv	ra, tmp	! line 2124
	lw	s0, -36(sp)	! line 2125
	addi	s1, s0, 1	! line 2125
	lw	s2, -32(sp)	! line 2125
	addi	t0, s2, 2	! line 2125
	lw	t1, -28(sp)	! line 2125
	flw	f2, 4(t1)	! line 2125
	flw	f0, -20(sp)	! line 2125
	flw	f1, -16(sp)	! line 2125
	flw	f3, -12(sp)	! line 2125
	lw	t6, -24(sp)	! line 2125
	mv	tmp, ra	! line 2125
	mv	s0, s1	! line 2125
	mv	s1, t0	! line 2125
	subi	sp, sp, 40	! line 2125
	sw	tmp, 0(sp)	! line 2125
	lw	tmp, 0(t6)	! line 2125
	jalr	ra, tmp, 0	! line 2125
	lw	tmp, 0(sp)	! line 2125
	addi	sp, sp, 40	! line 2125
	mv	ra, tmp	! line 2125
	lw	s0, -36(sp)	! line 2126
	addi	s1, s0, 2	! line 2126
	lw	s2, -32(sp)	! line 2126
	addi	s2, s2, 3	! line 2126
	lw	t0, -28(sp)	! line 2126
	flw	f3, 8(t0)	! line 2126
	flw	f0, -20(sp)	! line 2126
	flw	f1, -16(sp)	! line 2126
	flw	f2, -8(sp)	! line 2126
	lw	t6, -24(sp)	! line 2126
	mv	tmp, ra	! line 2126
	mv	s0, s1	! line 2126
	mv	s1, s2	! line 2126
	subi	sp, sp, 40	! line 2126
	sw	tmp, 0(sp)	! line 2126
	lw	tmp, 0(t6)	! line 2126
	jalr	ra, tmp, 0	! line 2126
	lw	tmp, 0(sp)	! line 2126
	addi	sp, sp, 40	! line 2126
	mv	ra, tmp	! line 2126
	lw	s0, -36(sp)	! line 2127
	addi	s0, s0, 3	! line 2127
	lw	s1, -4(sp)	! line 2127
	sw	s0, 0(s1)	! line 2127
	ret
setup_surface_reflection.3010:
	lw	s2, 12(t6)	! line 0
	lw	t0, 8(t6)	! line 0
	lw	t1, 4(t6)	! line 0
	slli	s0, s0, 2	! line 2132
	addi	s0, s0, 1	! line 2132
	lw	t2, 0(s2)	! line 2133
	la	tmp, l.8084
	flw	f0, 0(tmp)	! line 2134
	lw	t3, 28(s1)	! line 2134
	flw	f1, 0(t3)	! line 2134
	fsub	f0, f0, f1	! line 2134
	lw	t3, 16(s1)	! line 2135-2141
	sw	s2, -4(sp)	! line 2135
	fsw	f0, -8(sp)	! line 2135
	sw	s0, -12(sp)	! line 2135
	sw	t2, -16(sp)	! line 2135
	sw	t1, -20(sp)	! line 2135
	sw	t0, -24(sp)	! line 2135
	sw	s1, -28(sp)	! line 2135
	mv	tmp, ra	! line 2135
	mv	s1, t3	! line 2135
	mv	s0, t0	! line 2135
	subi	sp, sp, 32	! line 2135
	sw	tmp, 0(sp)	! line 2135
	jal	ra, veciprod.2562	! line 2135
	lw	tmp, 0(sp)	! line 2135
	addi	sp, sp, 32	! line 2135
	mv	ra, tmp	! line 2135
	la	tmp, l.8085
	flw	f1, 0(tmp)	! line 2138
	lw	s0, -28(sp)	! line 2138
	lw	s1, 16(s0)	! line 2138
	flw	f2, 0(s1)	! line 2138
	fmul	f2, f1, f2	! line 2138
	fmul	f2, f2, f0	! line 2138
	lw	s1, -24(sp)	! line 2138
	flw	f3, 0(s1)	! line 2138
	fsub	f2, f2, f3	! line 2138
	lw	s2, 16(s0)	! line 2137-2140
	flw	f3, 4(s2)	! line 2139
	fmul	f3, f1, f3	! line 2139
	fmul	f3, f3, f0	! line 2139
	flw	f4, 4(s1)	! line 2139
	fsub	f3, f3, f4	! line 2139
	lw	s0, 16(s0)	! line 2137-2140
	flw	f4, 8(s0)	! line 2140
	fmul	f1, f1, f4	! line 2140
	fmul	f0, f1, f0	! line 2140
	flw	f1, 8(s1)	! line 2140
	fsub	f0, f0, f1	! line 2140
	flw	f1, -8(sp)	! line 2137-2140
	lw	s0, -16(sp)	! line 2137-2140
	lw	s1, -12(sp)	! line 2137-2140
	lw	t6, -20(sp)	! line 2137-2140
	mv	tmp, ra	! line 2137-2140
	fmv	f15, f3	! line 2137-2140
	fmv	f3, f0	! line 2137-2140
	fmv	f0, f1	! line 2137-2140
	fmv	f1, f2	! line 2137-2140
	fmv	f2, f15	! line 2137-2140
	subi	sp, sp, 32	! line 2137-2140
	sw	tmp, 0(sp)	! line 2137-2140
	lw	tmp, 0(t6)	! line 2137-2140
	jalr	ra, tmp, 0	! line 2137-2140
	lw	tmp, 0(sp)	! line 2137-2140
	addi	sp, sp, 32	! line 2137-2140
	mv	ra, tmp	! line 2137-2140
	lw	s0, -16(sp)	! line 2141
	addi	s0, s0, 1	! line 2141
	lw	s1, -4(sp)	! line 2141
	sw	s0, 0(s1)	! line 2141
	ret
setup_reflections.3013:
	lw	s1, 12(t6)	! line 0
	lw	s2, 8(t6)	! line 0
	lw	t0, 4(t6)	! line 0
	li	t1, 0	! line 2147
	blt	s0, t1, bge_else.10669	! line 2147-2160
	slli	t1, s0, 2	! line 2148
	add	t0, t0, t1	! line 2148
	lw	t0, 0(t0)	! line 2148
	lw	t1, 8(t0)	! line 2149-2159
	li	t2, 2	! line 2149
	bne	t1, t2, beq_else.10670	! line 2149-2159
	lw	t1, 28(t0)	! line 2150-2158
	flw	f0, 0(t1)	! line 2150
	la	tmp, l.8084
	flw	f1, 0(tmp)	! line 2150
	fless	t1, f0, f1	! line 2150
	li	t2, 0	! line 2150-2158
	bne	t1, t2, beq_else.10671	! line 2150-2158
	ret
beq_else.10671:
	lw	t1, 4(t0)	! line 2151-2157
	li	t2, 1	! line 2153
	bne	t1, t2, beq_else.10673	! line 2153-2157
	mv	s1, t0	! line 2154
	mv	t6, s2	! line 2154
	lw	t5, 0(t6)	! line 2154
	jalr	x0, t5, 0	! line 2154
beq_else.10673:
	li	s2, 2	! line 2155
	bne	t1, s2, beq_else.10674	! line 2155-2157
	mv	t6, s1	! line 2156
	mv	s1, t0	! line 2156
	lw	t5, 0(t6)	! line 2156
	jalr	x0, t5, 0	! line 2156
beq_else.10674:
	ret
beq_else.10670:
	ret
bge_else.10669:
	ret
rt.3015:
	lw	t0, 60(t6)	! line 0
	lw	t1, 56(t6)	! line 0
	lw	t2, 52(t6)	! line 0
	lw	t3, 48(t6)	! line 0
	lw	t4, 44(t6)	! line 0
	lw	t5, 40(t6)	! line 0
	sw	t5, -4(sp)	! line 0
	lw	t5, 36(t6)	! line 0
	sw	t2, -8(sp)	! line 0
	lw	t2, 32(t6)	! line 0
	sw	t2, -12(sp)	! line 0
	lw	t2, 28(t6)	! line 0
	sw	t2, -16(sp)	! line 0
	lw	t2, 24(t6)	! line 0
	sw	t3, -20(sp)	! line 0
	lw	t3, 20(t6)	! line 0
	sw	t2, -24(sp)	! line 0
	lw	t2, 16(t6)	! line 0
	sw	t1, -28(sp)	! line 0
	lw	t1, 12(t6)	! line 0
	sw	t3, -32(sp)	! line 0
	lw	t3, 8(t6)	! line 0
	lw	t6, 4(t6)	! line 0
	sw	s0, 0(t2)	! line 2167
	sw	s1, 4(t2)	! line 2168
	li	t2, 1	! line 2169
	srl	t2, s0, t2	! line 2169
	sw	t2, 0(t1)	! line 2169
	li	t2, 1	! line 2170
	srl	s1, s1, t2	! line 2170
	sw	s1, 4(t1)	! line 2170
	la	tmp, l.8844
	flw	f0, 0(tmp)	! line 2171
	itof	f1, s0	! line 2171
	finv	f1, f1	! line 2171
	fmul	f0, f0, f1	! line 2171
	fsw	f0, 0(t4)	! line 2171
	sw	t6, -36(sp)	! line 2172
	sw	s2, -40(sp)	! line 2172
	sw	t0, -44(sp)	! line 2172
	sw	t5, -48(sp)	! line 2172
	sw	t3, -52(sp)	! line 2172
	mv	tmp, ra	! line 2172
	mv	t6, t3	! line 2172
	subi	sp, sp, 56	! line 2172
	sw	tmp, 0(sp)	! line 2172
	lw	tmp, 0(t6)	! line 2172
	jalr	ra, tmp, 0	! line 2172
	lw	tmp, 0(sp)	! line 2172
	addi	sp, sp, 56	! line 2172
	mv	ra, tmp	! line 2172
	lw	t6, -52(sp)	! line 2173
	sw	s0, -56(sp)	! line 2173
	mv	tmp, ra	! line 2173
	subi	sp, sp, 64	! line 2173
	sw	tmp, 0(sp)	! line 2173
	lw	tmp, 0(t6)	! line 2173
	jalr	ra, tmp, 0	! line 2173
	lw	tmp, 0(sp)	! line 2173
	addi	sp, sp, 64	! line 2173
	mv	ra, tmp	! line 2173
	lw	t6, -52(sp)	! line 2174
	sw	s0, -60(sp)	! line 2174
	mv	tmp, ra	! line 2174
	subi	sp, sp, 64	! line 2174
	sw	tmp, 0(sp)	! line 2174
	lw	tmp, 0(t6)	! line 2174
	jalr	ra, tmp, 0	! line 2174
	lw	tmp, 0(sp)	! line 2174
	addi	sp, sp, 64	! line 2174
	mv	ra, tmp	! line 2174
	lw	t6, -48(sp)	! line 2175
	sw	s0, -64(sp)	! line 2175
	mv	tmp, ra	! line 2175
	subi	sp, sp, 72	! line 2175
	sw	tmp, 0(sp)	! line 2175
	lw	tmp, 0(t6)	! line 2175
	jalr	ra, tmp, 0	! line 2175
	lw	tmp, 0(sp)	! line 2175
	addi	sp, sp, 72	! line 2175
	mv	ra, tmp	! line 2175
	lw	s0, -40(sp)	! line 2176
	lw	t6, -44(sp)	! line 2176
	mv	tmp, ra	! line 2176
	subi	sp, sp, 72	! line 2176
	sw	tmp, 0(sp)	! line 2176
	lw	tmp, 0(t6)	! line 2176
	jalr	ra, tmp, 0	! line 2176
	lw	tmp, 0(sp)	! line 2176
	addi	sp, sp, 72	! line 2176
	mv	ra, tmp	! line 2176
	lw	t6, -32(sp)	! line 2177
	mv	tmp, ra	! line 2177
	subi	sp, sp, 72	! line 2177
	sw	tmp, 0(sp)	! line 2177
	lw	tmp, 0(t6)	! line 2177
	jalr	ra, tmp, 0	! line 2177
	lw	tmp, 0(sp)	! line 2177
	addi	sp, sp, 72	! line 2177
	mv	ra, tmp	! line 2177
	lw	s0, -28(sp)	! line 2178
	lw	s1, -24(sp)	! line 2178
	mv	tmp, ra	! line 2178
	subi	sp, sp, 72	! line 2178
	sw	tmp, 0(sp)	! line 2178
	jal	ra, veccpy.2556	! line 2178
	lw	tmp, 0(sp)	! line 2178
	addi	sp, sp, 72	! line 2178
	mv	ra, tmp	! line 2178
	lw	s0, -28(sp)	! line 2179
	lw	s1, -36(sp)	! line 2179
	lw	t6, -20(sp)	! line 2179
	mv	tmp, ra	! line 2179
	subi	sp, sp, 72	! line 2179
	sw	tmp, 0(sp)	! line 2179
	lw	tmp, 0(t6)	! line 2179
	jalr	ra, tmp, 0	! line 2179
	lw	tmp, 0(sp)	! line 2179
	addi	sp, sp, 72	! line 2179
	mv	ra, tmp	! line 2179
	lw	s0, -16(sp)	! line 2180
	lw	s0, 0(s0)	! line 2180
	subi	s0, s0, 1	! line 2180
	lw	t6, -8(sp)	! line 2180
	mv	tmp, ra	! line 2180
	subi	sp, sp, 72	! line 2180
	sw	tmp, 0(sp)	! line 2180
	lw	tmp, 0(t6)	! line 2180
	jalr	ra, tmp, 0	! line 2180
	lw	tmp, 0(sp)	! line 2180
	addi	sp, sp, 72	! line 2180
	mv	ra, tmp	! line 2180
	li	s1, 0	! line 2181
	lw	s0, -60(sp)	! line 2181
	lw	t6, -12(sp)	! line 2181
	mv	tmp, ra	! line 2181
	mv	s2, s1	! line 2181
	subi	sp, sp, 72	! line 2181
	sw	tmp, 0(sp)	! line 2181
	lw	tmp, 0(t6)	! line 2181
	jalr	ra, tmp, 0	! line 2181
	lw	tmp, 0(sp)	! line 2181
	addi	sp, sp, 72	! line 2181
	mv	ra, tmp	! line 2181
	li	s0, 0	! line 2182
	li	t1, 2	! line 2182
	lw	s1, -56(sp)	! line 2182
	lw	s2, -60(sp)	! line 2182
	lw	t0, -64(sp)	! line 2182
	lw	t2, -40(sp)	! line 2182
	lw	t6, -4(sp)	! line 2182
	lw	t5, 0(t6)	! line 2182
	jalr	x0, t5, 0	! line 2182
_min_caml_start: # main entry point
	subi sp, sp, 32
	sw ra, 28(sp)
#	main program starts
	la	tmp, l.8848
	flw	f0, 0(tmp)	! line 2
	mv	s0, hp	! line 3-92
	addi	hp, hp, 16	! line 3-92
	la	s1, sin_reduce_to_pi_half.2488
	sw	s1, 0(s0)	! line 3-92
	fsw	f0, 8(s0)	! line 3-92
	mv	s1, hp	! line 40-92
	addi	hp, hp, 16	! line 40-92
	la	s2, sin_reduce_to_pi.2490
	sw	s2, 0(s1)	! line 40-92
	sw	s0, 12(s1)	! line 40-92
	fsw	f0, 8(s1)	! line 40-92
	mv	s0, hp	! line 44-92
	addi	hp, hp, 16	! line 44-92
	la	s2, cos_reduce_to_pi_half.2496
	sw	s2, 0(s0)	! line 44-92
	fsw	f0, 8(s0)	! line 44-92
	mv	s2, hp	! line 56-92
	addi	hp, hp, 16	! line 56-92
	la	t0, cos_reduce_to_pi.2498
	sw	t0, 0(s2)	! line 56-92
	fsw	f0, 8(s2)	! line 56-92
	sw	s0, 4(s2)	! line 56-92
	li	s0, 1	! line 6
	li	t0, 0	! line 6
	sw	s2, -4(sp)	! line 6
	sw	s1, -8(sp)	! line 6
	mv	tmp, ra	! line 6
	mv	s1, t0	! line 6
	subi	sp, sp, 16	! line 6
	sw	tmp, 0(sp)	! line 6
	jal	ra, min_caml_create_array	! line 6
	lw	tmp, 0(sp)	! line 6
	addi	sp, sp, 16	! line 6
	mv	ra, tmp	! line 6
	li	s1, 0	! line 11
	la	tmp, l.8101
	flw	f0, 0(tmp)	! line 11
	sw	s0, -12(sp)	! line 11
	mv	tmp, ra	! line 11
	mv	s0, s1	! line 11
	subi	sp, sp, 16	! line 11
	sw	tmp, 0(sp)	! line 11
	jal	ra, min_caml_create_float_array	! line 11
	lw	tmp, 0(sp)	! line 11
	addi	sp, sp, 16	! line 11
	mv	ra, tmp	! line 11
	li	s1, 60	! line 12
	li	s2, 0	! line 12
	mv	t0, hp	! line 12
	addi	hp, hp, 48	! line 12
	sw	s0, 40(t0)	! line 12
	sw	s0, 36(t0)	! line 12
	sw	s0, 32(t0)	! line 12
	sw	s0, 28(t0)	! line 12
	sw	s2, 24(t0)	! line 12
	sw	s0, 20(t0)	! line 12
	sw	s0, 16(t0)	! line 12
	sw	s2, 12(t0)	! line 12
	sw	s2, 8(t0)	! line 12
	sw	s2, 4(t0)	! line 12
	sw	s2, 0(t0)	! line 12
	mv	s0, t0	! line 12
	mv	tmp, ra	! line 11-12
	mv	t5, s1	! line 11-12
	mv	s1, s0	! line 11-12
	mv	s0, t5	! line 11-12
	subi	sp, sp, 16	! line 11-12
	sw	tmp, 0(sp)	! line 11-12
	jal	ra, min_caml_create_array	! line 11-12
	lw	tmp, 0(sp)	! line 11-12
	addi	sp, sp, 16	! line 11-12
	mv	ra, tmp	! line 11-12
	li	s1, 3	! line 16
	la	tmp, l.8101
	flw	f0, 0(tmp)	! line 16
	sw	s0, -16(sp)	! line 16
	mv	tmp, ra	! line 16
	mv	s0, s1	! line 16
	subi	sp, sp, 24	! line 16
	sw	tmp, 0(sp)	! line 16
	jal	ra, min_caml_create_float_array	! line 16
	lw	tmp, 0(sp)	! line 16
	addi	sp, sp, 24	! line 16
	mv	ra, tmp	! line 16
	li	s1, 3	! line 19
	la	tmp, l.8101
	flw	f0, 0(tmp)	! line 19
	sw	s0, -20(sp)	! line 19
	mv	tmp, ra	! line 19
	mv	s0, s1	! line 19
	subi	sp, sp, 24	! line 19
	sw	tmp, 0(sp)	! line 19
	jal	ra, min_caml_create_float_array	! line 19
	lw	tmp, 0(sp)	! line 19
	addi	sp, sp, 24	! line 19
	mv	ra, tmp	! line 19
	li	s1, 3	! line 22
	la	tmp, l.8101
	flw	f0, 0(tmp)	! line 22
	sw	s0, -24(sp)	! line 22
	mv	tmp, ra	! line 22
	mv	s0, s1	! line 22
	subi	sp, sp, 32	! line 22
	sw	tmp, 0(sp)	! line 22
	jal	ra, min_caml_create_float_array	! line 22
	lw	tmp, 0(sp)	! line 22
	addi	sp, sp, 32	! line 22
	mv	ra, tmp	! line 22
	li	s1, 1	! line 25
	la	tmp, l.8622
	flw	f0, 0(tmp)	! line 25
	sw	s0, -28(sp)	! line 25
	mv	tmp, ra	! line 25
	mv	s0, s1	! line 25
	subi	sp, sp, 32	! line 25
	sw	tmp, 0(sp)	! line 25
	jal	ra, min_caml_create_float_array	! line 25
	lw	tmp, 0(sp)	! line 25
	addi	sp, sp, 32	! line 25
	mv	ra, tmp	! line 25
	li	s1, 50	! line 28
	li	s2, 1	! line 28
	li	t0, -1	! line 28
	sw	s0, -32(sp)	! line 28
	sw	s1, -36(sp)	! line 28
	mv	tmp, ra	! line 28
	mv	s1, t0	! line 28
	mv	s0, s2	! line 28
	subi	sp, sp, 40	! line 28
	sw	tmp, 0(sp)	! line 28
	jal	ra, min_caml_create_array	! line 28
	lw	tmp, 0(sp)	! line 28
	addi	sp, sp, 40	! line 28
	mv	s1, s0	! line 28
	mv	ra, tmp	! line 28
	lw	s0, -36(sp)	! line 28
	mv	tmp, ra	! line 28
	subi	sp, sp, 40	! line 28
	sw	tmp, 0(sp)	! line 28
	jal	ra, min_caml_create_array	! line 28
	lw	tmp, 0(sp)	! line 28
	addi	sp, sp, 40	! line 28
	mv	ra, tmp	! line 28
	li	s1, 1	! line 31
	lw	s2, 0(s0)	! line 31
	sw	s0, -40(sp)	! line 31
	sw	s1, -44(sp)	! line 31
	mv	tmp, ra	! line 31
	mv	s0, s1	! line 31
	mv	s1, s2	! line 31
	subi	sp, sp, 48	! line 31
	sw	tmp, 0(sp)	! line 31
	jal	ra, min_caml_create_array	! line 31
	lw	tmp, 0(sp)	! line 31
	addi	sp, sp, 48	! line 31
	mv	s1, s0	! line 31
	mv	ra, tmp	! line 31
	lw	s0, -44(sp)	! line 31
	mv	tmp, ra	! line 31
	subi	sp, sp, 48	! line 31
	sw	tmp, 0(sp)	! line 31
	jal	ra, min_caml_create_array	! line 31
	lw	tmp, 0(sp)	! line 31
	addi	sp, sp, 48	! line 31
	mv	ra, tmp	! line 31
	li	s1, 1	! line 36
	la	tmp, l.8101
	flw	f0, 0(tmp)	! line 36
	sw	s0, -48(sp)	! line 36
	mv	tmp, ra	! line 36
	mv	s0, s1	! line 36
	subi	sp, sp, 56	! line 36
	sw	tmp, 0(sp)	! line 36
	jal	ra, min_caml_create_float_array	! line 36
	lw	tmp, 0(sp)	! line 36
	addi	sp, sp, 56	! line 36
	mv	ra, tmp	! line 36
	li	s1, 1	! line 39
	li	s2, 0	! line 39
	sw	s0, -52(sp)	! line 39
	mv	tmp, ra	! line 39
	mv	s0, s1	! line 39
	mv	s1, s2	! line 39
	subi	sp, sp, 56	! line 39
	sw	tmp, 0(sp)	! line 39
	jal	ra, min_caml_create_array	! line 39
	lw	tmp, 0(sp)	! line 39
	addi	sp, sp, 56	! line 39
	mv	ra, tmp	! line 39
	li	s1, 1	! line 42
	la	tmp, l.8531
	flw	f0, 0(tmp)	! line 42
	sw	s0, -56(sp)	! line 42
	mv	tmp, ra	! line 42
	mv	s0, s1	! line 42
	subi	sp, sp, 64	! line 42
	sw	tmp, 0(sp)	! line 42
	jal	ra, min_caml_create_float_array	! line 42
	lw	tmp, 0(sp)	! line 42
	addi	sp, sp, 64	! line 42
	mv	ra, tmp	! line 42
	li	s1, 3	! line 45
	la	tmp, l.8101
	flw	f0, 0(tmp)	! line 45
	sw	s0, -60(sp)	! line 45
	mv	tmp, ra	! line 45
	mv	s0, s1	! line 45
	subi	sp, sp, 64	! line 45
	sw	tmp, 0(sp)	! line 45
	jal	ra, min_caml_create_float_array	! line 45
	lw	tmp, 0(sp)	! line 45
	addi	sp, sp, 64	! line 45
	mv	ra, tmp	! line 45
	li	s1, 1	! line 48
	li	s2, 0	! line 48
	sw	s0, -64(sp)	! line 48
	mv	tmp, ra	! line 48
	mv	s0, s1	! line 48
	mv	s1, s2	! line 48
	subi	sp, sp, 72	! line 48
	sw	tmp, 0(sp)	! line 48
	jal	ra, min_caml_create_array	! line 48
	lw	tmp, 0(sp)	! line 48
	addi	sp, sp, 72	! line 48
	mv	ra, tmp	! line 48
	li	s1, 3	! line 51
	la	tmp, l.8101
	flw	f0, 0(tmp)	! line 51
	sw	s0, -68(sp)	! line 51
	mv	tmp, ra	! line 51
	mv	s0, s1	! line 51
	subi	sp, sp, 72	! line 51
	sw	tmp, 0(sp)	! line 51
	jal	ra, min_caml_create_float_array	! line 51
	lw	tmp, 0(sp)	! line 51
	addi	sp, sp, 72	! line 51
	mv	ra, tmp	! line 51
	li	s1, 3	! line 54
	la	tmp, l.8101
	flw	f0, 0(tmp)	! line 54
	sw	s0, -72(sp)	! line 54
	mv	tmp, ra	! line 54
	mv	s0, s1	! line 54
	subi	sp, sp, 80	! line 54
	sw	tmp, 0(sp)	! line 54
	jal	ra, min_caml_create_float_array	! line 54
	lw	tmp, 0(sp)	! line 54
	addi	sp, sp, 80	! line 54
	mv	ra, tmp	! line 54
	li	s1, 3	! line 58
	la	tmp, l.8101
	flw	f0, 0(tmp)	! line 58
	sw	s0, -76(sp)	! line 58
	mv	tmp, ra	! line 58
	mv	s0, s1	! line 58
	subi	sp, sp, 80	! line 58
	sw	tmp, 0(sp)	! line 58
	jal	ra, min_caml_create_float_array	! line 58
	lw	tmp, 0(sp)	! line 58
	addi	sp, sp, 80	! line 58
	mv	ra, tmp	! line 58
	li	s1, 3	! line 61
	la	tmp, l.8101
	flw	f0, 0(tmp)	! line 61
	sw	s0, -80(sp)	! line 61
	mv	tmp, ra	! line 61
	mv	s0, s1	! line 61
	subi	sp, sp, 88	! line 61
	sw	tmp, 0(sp)	! line 61
	jal	ra, min_caml_create_float_array	! line 61
	lw	tmp, 0(sp)	! line 61
	addi	sp, sp, 88	! line 61
	mv	ra, tmp	! line 61
	li	s1, 2	! line 65
	li	s2, 0	! line 65
	sw	s0, -84(sp)	! line 65
	mv	tmp, ra	! line 65
	mv	s0, s1	! line 65
	mv	s1, s2	! line 65
	subi	sp, sp, 88	! line 65
	sw	tmp, 0(sp)	! line 65
	jal	ra, min_caml_create_array	! line 65
	lw	tmp, 0(sp)	! line 65
	addi	sp, sp, 88	! line 65
	mv	ra, tmp	! line 65
	li	s1, 2	! line 68
	li	s2, 0	! line 68
	sw	s0, -88(sp)	! line 68
	mv	tmp, ra	! line 68
	mv	s0, s1	! line 68
	mv	s1, s2	! line 68
	subi	sp, sp, 96	! line 68
	sw	tmp, 0(sp)	! line 68
	jal	ra, min_caml_create_array	! line 68
	lw	tmp, 0(sp)	! line 68
	addi	sp, sp, 96	! line 68
	mv	ra, tmp	! line 68
	li	s1, 1	! line 71
	la	tmp, l.8101
	flw	f0, 0(tmp)	! line 71
	sw	s0, -92(sp)	! line 71
	mv	tmp, ra	! line 71
	mv	s0, s1	! line 71
	subi	sp, sp, 96	! line 71
	sw	tmp, 0(sp)	! line 71
	jal	ra, min_caml_create_float_array	! line 71
	lw	tmp, 0(sp)	! line 71
	addi	sp, sp, 96	! line 71
	mv	ra, tmp	! line 71
	li	s1, 3	! line 75
	la	tmp, l.8101
	flw	f0, 0(tmp)	! line 75
	sw	s0, -96(sp)	! line 75
	mv	tmp, ra	! line 75
	mv	s0, s1	! line 75
	subi	sp, sp, 104	! line 75
	sw	tmp, 0(sp)	! line 75
	jal	ra, min_caml_create_float_array	! line 75
	lw	tmp, 0(sp)	! line 75
	addi	sp, sp, 104	! line 75
	mv	ra, tmp	! line 75
	li	s1, 3	! line 78
	la	tmp, l.8101
	flw	f0, 0(tmp)	! line 78
	sw	s0, -100(sp)	! line 78
	mv	tmp, ra	! line 78
	mv	s0, s1	! line 78
	subi	sp, sp, 104	! line 78
	sw	tmp, 0(sp)	! line 78
	jal	ra, min_caml_create_float_array	! line 78
	lw	tmp, 0(sp)	! line 78
	addi	sp, sp, 104	! line 78
	mv	ra, tmp	! line 78
	li	s1, 3	! line 82
	la	tmp, l.8101
	flw	f0, 0(tmp)	! line 82
	sw	s0, -104(sp)	! line 82
	mv	tmp, ra	! line 82
	mv	s0, s1	! line 82
	subi	sp, sp, 112	! line 82
	sw	tmp, 0(sp)	! line 82
	jal	ra, min_caml_create_float_array	! line 82
	lw	tmp, 0(sp)	! line 82
	addi	sp, sp, 112	! line 82
	mv	ra, tmp	! line 82
	li	s1, 3	! line 84
	la	tmp, l.8101
	flw	f0, 0(tmp)	! line 84
	sw	s0, -108(sp)	! line 84
	mv	tmp, ra	! line 84
	mv	s0, s1	! line 84
	subi	sp, sp, 112	! line 84
	sw	tmp, 0(sp)	! line 84
	jal	ra, min_caml_create_float_array	! line 84
	lw	tmp, 0(sp)	! line 84
	addi	sp, sp, 112	! line 84
	mv	ra, tmp	! line 84
	li	s1, 3	! line 86
	la	tmp, l.8101
	flw	f0, 0(tmp)	! line 86
	sw	s0, -112(sp)	! line 86
	mv	tmp, ra	! line 86
	mv	s0, s1	! line 86
	subi	sp, sp, 120	! line 86
	sw	tmp, 0(sp)	! line 86
	jal	ra, min_caml_create_float_array	! line 86
	lw	tmp, 0(sp)	! line 86
	addi	sp, sp, 120	! line 86
	mv	ra, tmp	! line 86
	li	s1, 3	! line 90
	la	tmp, l.8101
	flw	f0, 0(tmp)	! line 90
	sw	s0, -116(sp)	! line 90
	mv	tmp, ra	! line 90
	mv	s0, s1	! line 90
	subi	sp, sp, 120	! line 90
	sw	tmp, 0(sp)	! line 90
	jal	ra, min_caml_create_float_array	! line 90
	lw	tmp, 0(sp)	! line 90
	addi	sp, sp, 120	! line 90
	mv	ra, tmp	! line 90
	li	s1, 0	! line 95
	la	tmp, l.8101
	flw	f0, 0(tmp)	! line 95
	sw	s0, -120(sp)	! line 95
	mv	tmp, ra	! line 95
	mv	s0, s1	! line 95
	subi	sp, sp, 128	! line 95
	sw	tmp, 0(sp)	! line 95
	jal	ra, min_caml_create_float_array	! line 95
	lw	tmp, 0(sp)	! line 95
	addi	sp, sp, 128	! line 95
	mv	s1, s0	! line 95
	mv	ra, tmp	! line 95
	li	s0, 0	! line 96
	sw	s1, -124(sp)	! line 96
	mv	tmp, ra	! line 96
	subi	sp, sp, 128	! line 96
	sw	tmp, 0(sp)	! line 96
	jal	ra, min_caml_create_array	! line 96
	lw	tmp, 0(sp)	! line 96
	addi	sp, sp, 128	! line 96
	mv	ra, tmp	! line 96
	li	s1, 0	! line 97
	mv	s2, hp	! line 97
	addi	hp, hp, 8	! line 97
	sw	s0, 4(s2)	! line 97
	lw	s0, -124(sp)	! line 97
	sw	s0, 0(s2)	! line 97
	mv	s0, s2	! line 97
	mv	tmp, ra	! line 97
	mv	t5, s1	! line 97
	mv	s1, s0	! line 97
	mv	s0, t5	! line 97
	subi	sp, sp, 128	! line 97
	sw	tmp, 0(sp)	! line 97
	jal	ra, min_caml_create_array	! line 97
	lw	tmp, 0(sp)	! line 97
	addi	sp, sp, 128	! line 97
	mv	s1, s0	! line 97
	mv	ra, tmp	! line 97
	li	s0, 5	! line 98
	mv	tmp, ra	! line 95-98
	subi	sp, sp, 128	! line 95-98
	sw	tmp, 0(sp)	! line 95-98
	jal	ra, min_caml_create_array	! line 95-98
	lw	tmp, 0(sp)	! line 95-98
	addi	sp, sp, 128	! line 95-98
	mv	ra, tmp	! line 95-98
	li	s1, 0	! line 103
	la	tmp, l.8101
	flw	f0, 0(tmp)	! line 103
	sw	s0, -128(sp)	! line 103
	mv	tmp, ra	! line 103
	mv	s0, s1	! line 103
	subi	sp, sp, 136	! line 103
	sw	tmp, 0(sp)	! line 103
	jal	ra, min_caml_create_float_array	! line 103
	lw	tmp, 0(sp)	! line 103
	addi	sp, sp, 136	! line 103
	mv	ra, tmp	! line 103
	li	s1, 3	! line 104
	la	tmp, l.8101
	flw	f0, 0(tmp)	! line 104
	sw	s0, -132(sp)	! line 104
	mv	tmp, ra	! line 104
	mv	s0, s1	! line 104
	subi	sp, sp, 136	! line 104
	sw	tmp, 0(sp)	! line 104
	jal	ra, min_caml_create_float_array	! line 104
	lw	tmp, 0(sp)	! line 104
	addi	sp, sp, 136	! line 104
	mv	ra, tmp	! line 104
	li	s1, 60	! line 105
	lw	s2, -132(sp)	! line 105
	sw	s0, -136(sp)	! line 105
	mv	tmp, ra	! line 105
	mv	s0, s1	! line 105
	mv	s1, s2	! line 105
	subi	sp, sp, 144	! line 105
	sw	tmp, 0(sp)	! line 105
	jal	ra, min_caml_create_array	! line 105
	lw	tmp, 0(sp)	! line 105
	addi	sp, sp, 144	! line 105
	mv	ra, tmp	! line 105
	li	s1, 0	! line 111
	la	tmp, l.8101
	flw	f0, 0(tmp)	! line 111
	sw	s0, -140(sp)	! line 111
	mv	tmp, ra	! line 111
	mv	s0, s1	! line 111
	subi	sp, sp, 144	! line 111
	sw	tmp, 0(sp)	! line 111
	jal	ra, min_caml_create_float_array	! line 111
	lw	tmp, 0(sp)	! line 111
	addi	sp, sp, 144	! line 111
	mv	s1, s0	! line 111
	mv	ra, tmp	! line 111
	li	s0, 0	! line 112
	sw	s1, -144(sp)	! line 112
	mv	tmp, ra	! line 112
	subi	sp, sp, 152	! line 112
	sw	tmp, 0(sp)	! line 112
	jal	ra, min_caml_create_array	! line 112
	lw	tmp, 0(sp)	! line 112
	addi	sp, sp, 152	! line 112
	mv	ra, tmp	! line 112
	mv	s1, hp	! line 113
	addi	hp, hp, 8	! line 113
	sw	s0, 4(s1)	! line 113
	lw	s0, -144(sp)	! line 113
	sw	s0, 0(s1)	! line 113
	mv	s0, s1	! line 113
	li	s1, 180	! line 114
	li	s2, 0	! line 114
	la	tmp, l.8101
	flw	f0, 0(tmp)	! line 114
	mv	t0, hp	! line 114
	addi	hp, hp, 16	! line 114
	fsw	f0, 8(t0)	! line 114
	sw	s0, 4(t0)	! line 114
	sw	s2, 0(t0)	! line 114
	mv	s0, t0	! line 114
	mv	tmp, ra	! line 111-114
	mv	t5, s1	! line 111-114
	mv	s1, s0	! line 111-114
	mv	s0, t5	! line 111-114
	subi	sp, sp, 152	! line 111-114
	sw	tmp, 0(sp)	! line 111-114
	jal	ra, min_caml_create_array	! line 111-114
	lw	tmp, 0(sp)	! line 111-114
	addi	sp, sp, 152	! line 111-114
	mv	ra, tmp	! line 111-114
	li	s1, 1	! line 118
	li	s2, 0	! line 118
	sw	s0, -148(sp)	! line 118
	mv	tmp, ra	! line 118
	mv	s0, s1	! line 118
	mv	s1, s2	! line 118
	subi	sp, sp, 152	! line 118
	sw	tmp, 0(sp)	! line 118
	jal	ra, min_caml_create_array	! line 118
	lw	tmp, 0(sp)	! line 118
	addi	sp, sp, 152	! line 118
	mv	ra, tmp	! line 118
	mv	s1, hp	! line 19-2189
	addi	hp, hp, 32	! line 19-2189
	la	s2, read_screen_settings.2657
	sw	s2, 0(s1)	! line 19-2189
	lw	s2, -24(sp)	! line 19-2189
	sw	s2, 28(s1)	! line 19-2189
	lw	t0, -8(sp)	! line 19-2189
	sw	t0, 24(s1)	! line 19-2189
	lw	t1, -116(sp)	! line 19-2189
	sw	t1, 20(s1)	! line 19-2189
	lw	t2, -112(sp)	! line 19-2189
	sw	t2, 16(s1)	! line 19-2189
	lw	t3, -108(sp)	! line 19-2189
	sw	t3, 12(s1)	! line 19-2189
	lw	t4, -20(sp)	! line 19-2189
	sw	t4, 8(s1)	! line 19-2189
	lw	t4, -4(sp)	! line 19-2189
	sw	t4, 4(s1)	! line 19-2189
	mv	t5, hp	! line 473-2189
	addi	hp, hp, 24	! line 473-2189
	la	t6, read_light.2659
	sw	t6, 0(t5)	! line 473-2189
	sw	t0, 16(t5)	! line 473-2189
	lw	t6, -28(sp)	! line 473-2189
	sw	t6, 12(t5)	! line 473-2189
	sw	t4, 8(t5)	! line 473-2189
	lw	t2, -32(sp)	! line 473-2189
	sw	t2, 4(t5)	! line 473-2189
	mv	t1, hp	! line 495-2189
	addi	hp, hp, 16	! line 495-2189
	la	t3, rotate_quadratic_matrix.2661
	sw	t3, 0(t1)	! line 495-2189
	sw	t0, 8(t1)	! line 495-2189
	sw	t4, 4(t1)	! line 495-2189
	mv	t3, hp	! line 536-2189
	addi	hp, hp, 16	! line 536-2189
	la	s2, read_nth_object.2664
	sw	s2, 0(t3)	! line 536-2189
	sw	t1, 8(t3)	! line 536-2189
	lw	s2, -16(sp)	! line 536-2189
	sw	s2, 4(t3)	! line 536-2189
	mv	t1, hp	! line 619-2189
	addi	hp, hp, 16	! line 619-2189
	la	t2, read_object.2666
	sw	t2, 0(t1)	! line 619-2189
	sw	t3, 8(t1)	! line 619-2189
	lw	t2, -12(sp)	! line 619-2189
	sw	t2, 4(t1)	! line 619-2189
	mv	t3, hp	! line 628-2189
	addi	hp, hp, 8	! line 628-2189
	sw	s0, -152(sp)	! line 628-2189
	la	s0, read_and_network.2674
	sw	s0, 0(t3)	! line 628-2189
	lw	s0, -40(sp)	! line 628-2189
	sw	s0, 4(t3)	! line 628-2189
	mv	t4, hp	! line 661-2189
	addi	hp, hp, 24	! line 661-2189
	la	t0, read_parameter.2676
	sw	t0, 0(t4)	! line 661-2189
	sw	s1, 20(t4)	! line 661-2189
	sw	t1, 16(t4)	! line 661-2189
	sw	t5, 12(t4)	! line 661-2189
	sw	t3, 8(t4)	! line 661-2189
	lw	s1, -48(sp)	! line 661-2189
	sw	s1, 4(t4)	! line 661-2189
	mv	t0, hp	! line 677-2189
	addi	hp, hp, 8	! line 677-2189
	la	t1, solver_rect_surface.2678
	sw	t1, 0(t0)	! line 677-2189
	lw	t1, -52(sp)	! line 677-2189
	sw	t1, 4(t0)	! line 677-2189
	mv	t3, hp	! line 692-2189
	addi	hp, hp, 8	! line 692-2189
	la	t5, solver_rect.2687
	sw	t5, 0(t3)	! line 692-2189
	sw	t0, 4(t3)	! line 692-2189
	mv	t0, hp	! line 701-2189
	addi	hp, hp, 8	! line 701-2189
	la	t5, solver_surface.2693
	sw	t5, 0(t0)	! line 701-2189
	sw	t1, 4(t0)	! line 701-2189
	mv	t5, hp	! line 715-2189
	addi	hp, hp, 8	! line 715-2189
	sw	t4, -156(sp)	! line 715-2189
	la	t4, solver_second.2712
	sw	t4, 0(t5)	! line 715-2189
	sw	t1, 4(t5)	! line 715-2189
	mv	t4, hp	! line 777-2189
	addi	hp, hp, 24	! line 777-2189
	la	s1, solver.2718
	sw	s1, 0(t4)	! line 777-2189
	sw	t0, 16(t4)	! line 777-2189
	sw	t5, 12(t4)	! line 777-2189
	sw	t3, 8(t4)	! line 777-2189
	sw	s2, 4(t4)	! line 777-2189
	mv	s1, hp	! line 794-2189
	addi	hp, hp, 8	! line 794-2189
	la	t0, solver_rect_fast.2722
	sw	t0, 0(s1)	! line 794-2189
	sw	t1, 4(s1)	! line 794-2189
	mv	t0, hp	! line 827-2189
	addi	hp, hp, 8	! line 827-2189
	la	t3, solver_surface_fast.2729
	sw	t3, 0(t0)	! line 827-2189
	sw	t1, 4(t0)	! line 827-2189
	mv	t3, hp	! line 836-2189
	addi	hp, hp, 8	! line 836-2189
	la	t5, solver_second_fast.2735
	sw	t5, 0(t3)	! line 836-2189
	sw	t1, 4(t3)	! line 836-2189
	mv	t5, hp	! line 856-2189
	addi	hp, hp, 24	! line 856-2189
	sw	t4, -160(sp)	! line 856-2189
	la	t4, solver_fast.2741
	sw	t4, 0(t5)	! line 856-2189
	sw	t0, 16(t5)	! line 856-2189
	sw	t3, 12(t5)	! line 856-2189
	sw	s1, 8(t5)	! line 856-2189
	sw	s2, 4(t5)	! line 856-2189
	mv	t0, hp	! line 876-2189
	addi	hp, hp, 8	! line 876-2189
	la	t3, solver_surface_fast2.2745
	sw	t3, 0(t0)	! line 876-2189
	sw	t1, 4(t0)	! line 876-2189
	mv	t3, hp	! line 884-2189
	addi	hp, hp, 8	! line 884-2189
	la	t4, solver_second_fast2.2752
	sw	t4, 0(t3)	! line 884-2189
	sw	t1, 4(t3)	! line 884-2189
	mv	t4, hp	! line 903-2189
	addi	hp, hp, 24	! line 903-2189
	la	s0, solver_fast2.2759
	sw	s0, 0(t4)	! line 903-2189
	sw	t0, 16(t4)	! line 903-2189
	sw	t3, 12(t4)	! line 903-2189
	sw	s1, 8(t4)	! line 903-2189
	sw	s2, 4(t4)	! line 903-2189
	mv	s0, hp	! line 923-2189
	addi	hp, hp, 8	! line 923-2189
	la	s1, iter_setup_dirvec_constants.2771
	sw	s1, 0(s0)	! line 923-2189
	sw	s2, 4(s0)	! line 923-2189
	mv	s1, hp	! line 1014-2189
	addi	hp, hp, 16	! line 1014-2189
	la	t0, setup_dirvec_constants.2774
	sw	t0, 0(s1)	! line 1014-2189
	sw	t2, 8(s1)	! line 1014-2189
	sw	s0, 4(s1)	! line 1014-2189
	mv	s0, hp	! line 1020-2189
	addi	hp, hp, 8	! line 1020-2189
	la	t0, setup_startp_constants.2776
	sw	t0, 0(s0)	! line 1020-2189
	sw	s2, 4(s0)	! line 1020-2189
	mv	t0, hp	! line 1039-2189
	addi	hp, hp, 16	! line 1039-2189
	la	t3, setup_startp.2779
	sw	t3, 0(t0)	! line 1039-2189
	lw	t3, -104(sp)	! line 1039-2189
	sw	t3, 12(t0)	! line 1039-2189
	sw	s0, 8(t0)	! line 1039-2189
	sw	t2, 4(t0)	! line 1039-2189
	mv	s0, hp	! line 1049-2189
	addi	hp, hp, 8	! line 1049-2189
	sw	s1, -164(sp)	! line 1049-2189
	la	s1, check_all_inside.2801
	sw	s1, 0(s0)	! line 1049-2189
	sw	s2, 4(s0)	! line 1049-2189
	mv	s1, hp	! line 1105-2189
	addi	hp, hp, 40	! line 1105-2189
	la	t2, shadow_check_and_group.2807
	sw	t2, 0(s1)	! line 1105-2189
	lw	t2, -136(sp)	! line 1105-2189
	sw	t2, 32(s1)	! line 1105-2189
	sw	t5, 28(s1)	! line 1105-2189
	sw	t1, 24(s1)	! line 1105-2189
	sw	s2, 20(s1)	! line 1105-2189
	sw	t6, 16(s1)	! line 1105-2189
	lw	t6, -64(sp)	! line 1105-2189
	sw	t6, 12(s1)	! line 1105-2189
	sw	t0, -168(sp)	! line 1105-2189
	lw	t0, -140(sp)	! line 1105-2189
	sw	t0, 8(s1)	! line 1105-2189
	sw	s0, 4(s1)	! line 1105-2189
	sw	t4, -172(sp)	! line 1135-2189
	mv	t4, hp	! line 1135-2189
	addi	hp, hp, 16	! line 1135-2189
	la	t3, shadow_check_one_or_group.2810
	sw	t3, 0(t4)	! line 1135-2189
	sw	s1, 8(t4)	! line 1135-2189
	lw	s1, -40(sp)	! line 1135-2189
	sw	s1, 4(t4)	! line 1135-2189
	mv	t3, hp	! line 1150-2189
	addi	hp, hp, 32	! line 1150-2189
	la	s1, shadow_check_one_or_matrix.2813
	sw	s1, 0(t3)	! line 1150-2189
	sw	t2, 24(t3)	! line 1150-2189
	sw	t5, 20(t3)	! line 1150-2189
	sw	t1, 16(t3)	! line 1150-2189
	sw	t4, 12(t3)	! line 1150-2189
	sw	t6, 8(t3)	! line 1150-2189
	sw	t0, 4(t3)	! line 1150-2189
	mv	s1, hp	! line 1184-2189
	addi	hp, hp, 40	! line 1184-2189
	la	t4, solve_each_element.2816
	sw	t4, 0(s1)	! line 1184-2189
	lw	t4, -60(sp)	! line 1184-2189
	sw	t4, 36(s1)	! line 1184-2189
	lw	t5, -100(sp)	! line 1184-2189
	sw	t5, 32(s1)	! line 1184-2189
	sw	t1, 28(s1)	! line 1184-2189
	lw	t0, -160(sp)	! line 1184-2189
	sw	t0, 24(s1)	! line 1184-2189
	sw	s2, 20(s1)	! line 1184-2189
	lw	t2, -56(sp)	! line 1184-2189
	sw	t2, 16(s1)	! line 1184-2189
	sw	t6, 12(s1)	! line 1184-2189
	sw	t3, -176(sp)	! line 1184-2189
	lw	t3, -68(sp)	! line 1184-2189
	sw	t3, 8(s1)	! line 1184-2189
	sw	s0, 4(s1)	! line 1184-2189
	sw	s0, -180(sp)	! line 1225-2189
	mv	s0, hp	! line 1225-2189
	addi	hp, hp, 16	! line 1225-2189
	la	t3, solve_one_or_network.2820
	sw	t3, 0(s0)	! line 1225-2189
	sw	s1, 8(s0)	! line 1225-2189
	lw	s1, -40(sp)	! line 1225-2189
	sw	s1, 4(s0)	! line 1225-2189
	mv	t3, hp	! line 1235-2189
	addi	hp, hp, 24	! line 1235-2189
	la	s1, trace_or_matrix.2824
	sw	s1, 0(t3)	! line 1235-2189
	sw	t4, 20(t3)	! line 1235-2189
	sw	t5, 16(t3)	! line 1235-2189
	sw	t1, 12(t3)	! line 1235-2189
	sw	t0, 8(t3)	! line 1235-2189
	sw	s0, 4(t3)	! line 1235-2189
	mv	s0, hp	! line 1262-2189
	addi	hp, hp, 16	! line 1262-2189
	la	s1, judge_intersection.2828
	sw	s1, 0(s0)	! line 1262-2189
	sw	t3, 12(s0)	! line 1262-2189
	sw	t4, 8(s0)	! line 1262-2189
	lw	s1, -48(sp)	! line 1262-2189
	sw	s1, 4(s0)	! line 1262-2189
	mv	t0, hp	! line 1275-2189
	addi	hp, hp, 40	! line 1275-2189
	la	t3, solve_each_element_fast.2830
	sw	t3, 0(t0)	! line 1275-2189
	sw	t4, 36(t0)	! line 1275-2189
	lw	t3, -104(sp)	! line 1275-2189
	sw	t3, 32(t0)	! line 1275-2189
	lw	t3, -172(sp)	! line 1275-2189
	sw	t3, 28(t0)	! line 1275-2189
	sw	t1, 24(t0)	! line 1275-2189
	sw	s2, 20(t0)	! line 1275-2189
	sw	t2, 16(t0)	! line 1275-2189
	sw	t6, 12(t0)	! line 1275-2189
	sw	s0, -184(sp)	! line 1275-2189
	lw	s0, -68(sp)	! line 1275-2189
	sw	s0, 8(t0)	! line 1275-2189
	lw	s2, -180(sp)	! line 1275-2189
	sw	s2, 4(t0)	! line 1275-2189
	mv	s2, hp	! line 1316-2189
	addi	hp, hp, 16	! line 1316-2189
	la	t5, solve_one_or_network_fast.2834
	sw	t5, 0(s2)	! line 1316-2189
	sw	t0, 8(s2)	! line 1316-2189
	lw	t0, -40(sp)	! line 1316-2189
	sw	t0, 4(s2)	! line 1316-2189
	mv	t0, hp	! line 1326-2189
	addi	hp, hp, 24	! line 1326-2189
	la	t5, trace_or_matrix_fast.2838
	sw	t5, 0(t0)	! line 1326-2189
	sw	t4, 16(t0)	! line 1326-2189
	sw	t3, 12(t0)	! line 1326-2189
	sw	t1, 8(t0)	! line 1326-2189
	sw	s2, 4(t0)	! line 1326-2189
	mv	s2, hp	! line 1350-2189
	addi	hp, hp, 16	! line 1350-2189
	la	t1, judge_intersection_fast.2842
	sw	t1, 0(s2)	! line 1350-2189
	sw	t0, 12(s2)	! line 1350-2189
	sw	t4, 8(s2)	! line 1350-2189
	sw	s1, 4(s2)	! line 1350-2189
	mv	t0, hp	! line 1369-2189
	addi	hp, hp, 16	! line 1369-2189
	la	t1, get_nvector_rect.2844
	sw	t1, 0(t0)	! line 1369-2189
	lw	t1, -72(sp)	! line 1369-2189
	sw	t1, 8(t0)	! line 1369-2189
	sw	t2, 4(t0)	! line 1369-2189
	mv	t3, hp	! line 1377-2189
	addi	hp, hp, 8	! line 1377-2189
	la	t5, get_nvector_plane.2846
	sw	t5, 0(t3)	! line 1377-2189
	sw	t1, 4(t3)	! line 1377-2189
	mv	t5, hp	! line 1385-2189
	addi	hp, hp, 16	! line 1385-2189
	la	t4, get_nvector_second.2848
	sw	t4, 0(t5)	! line 1385-2189
	sw	t1, 8(t5)	! line 1385-2189
	sw	t6, 4(t5)	! line 1385-2189
	mv	t4, hp	! line 1407-2189
	addi	hp, hp, 16	! line 1407-2189
	la	t6, get_nvector.2850
	sw	t6, 0(t4)	! line 1407-2189
	sw	t5, 12(t4)	! line 1407-2189
	sw	t0, 8(t4)	! line 1407-2189
	sw	t3, 4(t4)	! line 1407-2189
	mv	t0, hp	! line 1421-2189
	addi	hp, hp, 16	! line 1421-2189
	la	t3, utexture.2853
	sw	t3, 0(t0)	! line 1421-2189
	lw	t3, -76(sp)	! line 1421-2189
	sw	t3, 12(t0)	! line 1421-2189
	lw	t5, -8(sp)	! line 1421-2189
	sw	t5, 8(t0)	! line 1421-2189
	lw	t6, -4(sp)	! line 1421-2189
	sw	t6, 4(t0)	! line 1421-2189
	mv	t6, hp	! line 1497-2189
	addi	hp, hp, 16	! line 1497-2189
	la	t5, add_light.2856
	sw	t5, 0(t6)	! line 1497-2189
	sw	t3, 8(t6)	! line 1497-2189
	lw	t5, -84(sp)	! line 1497-2189
	sw	t5, 4(t6)	! line 1497-2189
	sw	t4, -188(sp)	! line 1514-2189
	mv	t4, hp	! line 1514-2189
	addi	hp, hp, 40	! line 1514-2189
	la	t5, trace_reflections.2860
	sw	t5, 0(t4)	! line 1514-2189
	lw	t5, -176(sp)	! line 1514-2189
	sw	t5, 32(t4)	! line 1514-2189
	lw	t5, -148(sp)	! line 1514-2189
	sw	t5, 28(t4)	! line 1514-2189
	sw	s1, 24(t4)	! line 1514-2189
	sw	t1, 20(t4)	! line 1514-2189
	sw	s2, 16(t4)	! line 1514-2189
	sw	t2, 12(t4)	! line 1514-2189
	sw	s0, 8(t4)	! line 1514-2189
	sw	t6, 4(t4)	! line 1514-2189
	mv	t5, hp	! line 1541-2189
	addi	hp, hp, 88	! line 1541-2189
	sw	s2, -192(sp)	! line 1541-2189
	la	s2, trace_ray.2865
	sw	s2, 0(t5)	! line 1541-2189
	sw	t0, 80(t5)	! line 1541-2189
	sw	t4, 76(t5)	! line 1541-2189
	lw	s2, -60(sp)	! line 1541-2189
	sw	s2, 72(t5)	! line 1541-2189
	sw	t3, 68(t5)	! line 1541-2189
	lw	s2, -100(sp)	! line 1541-2189
	sw	s2, 64(t5)	! line 1541-2189
	lw	t4, -176(sp)	! line 1541-2189
	sw	t4, 60(t5)	! line 1541-2189
	lw	s2, -168(sp)	! line 1541-2189
	sw	s2, 56(t5)	! line 1541-2189
	lw	s2, -84(sp)	! line 1541-2189
	sw	s2, 52(t5)	! line 1541-2189
	sw	s1, 48(t5)	! line 1541-2189
	lw	s2, -16(sp)	! line 1541-2189
	sw	s2, 44(t5)	! line 1541-2189
	sw	t1, 40(t5)	! line 1541-2189
	lw	t1, -152(sp)	! line 1541-2189
	sw	t1, 36(t5)	! line 1541-2189
	lw	t1, -28(sp)	! line 1541-2189
	sw	t1, 32(t5)	! line 1541-2189
	lw	t1, -184(sp)	! line 1541-2189
	sw	t1, 28(t5)	! line 1541-2189
	sw	t2, 24(t5)	! line 1541-2189
	lw	t1, -64(sp)	! line 1541-2189
	sw	t1, 20(t5)	! line 1541-2189
	sw	s0, 16(t5)	! line 1541-2189
	lw	t2, -188(sp)	! line 1541-2189
	sw	t2, 12(t5)	! line 1541-2189
	lw	t2, -32(sp)	! line 1541-2189
	sw	t2, 8(t5)	! line 1541-2189
	sw	t6, 4(t5)	! line 1541-2189
	mv	t2, hp	! line 1631-2189
	addi	hp, hp, 56	! line 1631-2189
	la	t6, trace_diffuse_ray.2871
	sw	t6, 0(t2)	! line 1631-2189
	sw	t0, 48(t2)	! line 1631-2189
	sw	t3, 44(t2)	! line 1631-2189
	sw	t4, 40(t2)	! line 1631-2189
	sw	s1, 36(t2)	! line 1631-2189
	sw	s2, 32(t2)	! line 1631-2189
	lw	s1, -72(sp)	! line 1631-2189
	sw	s1, 28(t2)	! line 1631-2189
	lw	s1, -28(sp)	! line 1631-2189
	sw	s1, 24(t2)	! line 1631-2189
	lw	t0, -192(sp)	! line 1631-2189
	sw	t0, 20(t2)	! line 1631-2189
	sw	t1, 16(t2)	! line 1631-2189
	sw	s0, 12(t2)	! line 1631-2189
	lw	s0, -188(sp)	! line 1631-2189
	sw	s0, 8(t2)	! line 1631-2189
	lw	s0, -80(sp)	! line 1631-2189
	sw	s0, 4(t2)	! line 1631-2189
	mv	t0, hp	! line 1649-2189
	addi	hp, hp, 8	! line 1649-2189
	la	t1, iter_trace_diffuse_rays.2874
	sw	t1, 0(t0)	! line 1649-2189
	sw	t2, 4(t0)	! line 1649-2189
	mv	t1, hp	! line 1664-2189
	addi	hp, hp, 16	! line 1664-2189
	la	t2, trace_diffuse_rays.2879
	sw	t2, 0(t1)	! line 1664-2189
	lw	t2, -168(sp)	! line 1664-2189
	sw	t2, 8(t1)	! line 1664-2189
	sw	t0, 4(t1)	! line 1664-2189
	mv	t0, hp	! line 1672-2189
	addi	hp, hp, 16	! line 1672-2189
	la	t2, trace_diffuse_ray_80percent.2883
	sw	t2, 0(t0)	! line 1672-2189
	sw	t1, 8(t0)	! line 1672-2189
	lw	t2, -128(sp)	! line 1672-2189
	sw	t2, 4(t0)	! line 1672-2189
	mv	t3, hp	! line 1697-2189
	addi	hp, hp, 16	! line 1697-2189
	la	t4, calc_diffuse_using_1point.2887
	sw	t4, 0(t3)	! line 1697-2189
	sw	t0, 12(t3)	! line 1697-2189
	lw	t0, -84(sp)	! line 1697-2189
	sw	t0, 8(t3)	! line 1697-2189
	sw	s0, 4(t3)	! line 1697-2189
	mv	t4, hp	! line 1715-2189
	addi	hp, hp, 16	! line 1715-2189
	la	t6, calc_diffuse_using_5points.2890
	sw	t6, 0(t4)	! line 1715-2189
	sw	t0, 8(t4)	! line 1715-2189
	sw	s0, 4(t4)	! line 1715-2189
	mv	t6, hp	! line 1735-2189
	addi	hp, hp, 8	! line 1735-2189
	la	s2, do_without_neighbors.2896
	sw	s2, 0(t6)	! line 1735-2189
	sw	t3, 4(t6)	! line 1735-2189
	mv	s2, hp	! line 1750-2189
	addi	hp, hp, 8	! line 1750-2189
	la	t3, neighbors_exist.2899
	sw	t3, 0(s2)	! line 1750-2189
	lw	t3, -88(sp)	! line 1750-2189
	sw	t3, 4(s2)	! line 1750-2189
	mv	s1, hp	! line 1762-2189
	addi	hp, hp, 16	! line 1762-2189
	sw	s2, -196(sp)	! line 1762-2189
	la	s2, try_exploit_neighbors.2912
	sw	s2, 0(s1)	! line 1762-2189
	sw	t6, 8(s1)	! line 1762-2189
	sw	t4, 4(s1)	! line 1762-2189
	mv	s2, hp	! line 1809-2189
	addi	hp, hp, 8	! line 1809-2189
	la	t4, write_ppm_header.2919
	sw	t4, 0(s2)	! line 1809-2189
	sw	t3, 4(s2)	! line 1809-2189
	mv	t4, hp	! line 1823-2189
	addi	hp, hp, 8	! line 1823-2189
	sw	s2, -200(sp)	! line 1823-2189
	la	s2, write_rgb.2925
	sw	s2, 0(t4)	! line 1823-2189
	sw	t0, 4(t4)	! line 1823-2189
	mv	s2, hp	! line 1855-2189
	addi	hp, hp, 16	! line 1855-2189
	sw	t6, -204(sp)	! line 1855-2189
	la	t6, pretrace_diffuse_rays.2927
	sw	t6, 0(s2)	! line 1855-2189
	sw	t1, 12(s2)	! line 1855-2189
	sw	t2, 8(s2)	! line 1855-2189
	sw	s0, 4(s2)	! line 1855-2189
	mv	s0, hp	! line 1884-2189
	addi	hp, hp, 40	! line 1884-2189
	la	t1, pretrace_pixels.2930
	sw	t1, 0(s0)	! line 1884-2189
	lw	t1, -24(sp)	! line 1884-2189
	sw	t1, 36(s0)	! line 1884-2189
	sw	t5, 32(s0)	! line 1884-2189
	lw	t1, -100(sp)	! line 1884-2189
	sw	t1, 28(s0)	! line 1884-2189
	lw	t1, -108(sp)	! line 1884-2189
	sw	t1, 24(s0)	! line 1884-2189
	lw	t1, -96(sp)	! line 1884-2189
	sw	t1, 20(s0)	! line 1884-2189
	sw	t0, 16(s0)	! line 1884-2189
	lw	t5, -120(sp)	! line 1884-2189
	sw	t5, 12(s0)	! line 1884-2189
	sw	s2, 8(s0)	! line 1884-2189
	lw	s2, -92(sp)	! line 1884-2189
	sw	s2, 4(s0)	! line 1884-2189
	mv	t5, hp	! line 1909-2189
	addi	hp, hp, 32	! line 1909-2189
	la	t6, pretrace_line.2937
	sw	t6, 0(t5)	! line 1909-2189
	lw	t6, -116(sp)	! line 1909-2189
	sw	t6, 24(t5)	! line 1909-2189
	lw	t6, -112(sp)	! line 1909-2189
	sw	t6, 20(t5)	! line 1909-2189
	sw	t1, 16(t5)	! line 1909-2189
	sw	s0, 12(t5)	! line 1909-2189
	sw	t3, 8(t5)	! line 1909-2189
	sw	s2, 4(t5)	! line 1909-2189
	mv	s0, hp	! line 1923-2189
	addi	hp, hp, 32	! line 1923-2189
	la	t6, scan_pixel.2941
	sw	t6, 0(s0)	! line 1923-2189
	sw	t4, 24(s0)	! line 1923-2189
	sw	s1, 20(s0)	! line 1923-2189
	sw	t0, 16(s0)	! line 1923-2189
	lw	s1, -196(sp)	! line 1923-2189
	sw	s1, 12(s0)	! line 1923-2189
	sw	t3, 8(s0)	! line 1923-2189
	lw	s1, -204(sp)	! line 1923-2189
	sw	s1, 4(s0)	! line 1923-2189
	mv	s1, hp	! line 1943-2189
	addi	hp, hp, 16	! line 1943-2189
	la	t0, scan_line.2948
	sw	t0, 0(s1)	! line 1943-2189
	sw	s0, 12(s1)	! line 1943-2189
	sw	t5, 8(s1)	! line 1943-2189
	sw	t3, 4(s1)	! line 1943-2189
	mv	s0, hp	! line 1959-2189
	addi	hp, hp, 8	! line 1959-2189
	la	t0, create_pixelline.2962
	sw	t0, 0(s0)	! line 1959-2189
	sw	t3, 4(s0)	! line 1959-2189
	mv	t0, hp	! line 2002-2189
	addi	hp, hp, 16	! line 2002-2189
	la	t4, tan.2964
	sw	t4, 0(t0)	! line 2002-2189
	lw	t4, -8(sp)	! line 2002-2189
	sw	t4, 8(t0)	! line 2002-2189
	lw	t4, -4(sp)	! line 2002-2189
	sw	t4, 4(t0)	! line 2002-2189
	mv	t4, hp	! line 2007-2189
	addi	hp, hp, 8	! line 2007-2189
	la	t6, adjust_position.2966
	sw	t6, 0(t4)	! line 2007-2189
	sw	t0, 4(t4)	! line 2007-2189
	mv	t0, hp	! line 2016-2189
	addi	hp, hp, 16	! line 2016-2189
	la	t6, calc_dirvec.2969
	sw	t6, 0(t0)	! line 2016-2189
	sw	t2, 8(t0)	! line 2016-2189
	sw	t4, 4(t0)	! line 2016-2189
	mv	t4, hp	! line 2037-2189
	addi	hp, hp, 8	! line 2037-2189
	la	t6, calc_dirvecs.2977
	sw	t6, 0(t4)	! line 2037-2189
	sw	t0, 4(t4)	! line 2037-2189
	mv	t0, hp	! line 2051-2189
	addi	hp, hp, 8	! line 2051-2189
	la	t6, calc_dirvec_rows.2982
	sw	t6, 0(t0)	! line 2051-2189
	sw	t4, 4(t0)	! line 2051-2189
	mv	t4, hp	! line 2062-2189
	addi	hp, hp, 8	! line 2062-2189
	la	t6, create_dirvec.2986
	sw	t6, 0(t4)	! line 2062-2189
	lw	t6, -12(sp)	! line 2062-2189
	sw	t6, 4(t4)	! line 2062-2189
	sw	s0, -208(sp)	! line 2068-2189
	mv	s0, hp	! line 2068-2189
	addi	hp, hp, 8	! line 2068-2189
	la	s2, create_dirvec_elements.2988
	sw	s2, 0(s0)	! line 2068-2189
	sw	t4, 4(s0)	! line 2068-2189
	mv	s2, hp	! line 2075-2189
	addi	hp, hp, 16	! line 2075-2189
	la	t3, create_dirvecs.2991
	sw	t3, 0(s2)	! line 2075-2189
	sw	t2, 12(s2)	! line 2075-2189
	sw	s0, 8(s2)	! line 2075-2189
	sw	t4, 4(s2)	! line 2075-2189
	mv	s0, hp	! line 2085-2189
	addi	hp, hp, 8	! line 2085-2189
	la	t3, init_dirvec_constants.2993
	sw	t3, 0(s0)	! line 2085-2189
	lw	t3, -164(sp)	! line 2085-2189
	sw	t3, 4(s0)	! line 2085-2189
	mv	t6, hp	! line 2092-2189
	addi	hp, hp, 16	! line 2092-2189
	sw	t5, -212(sp)	! line 2092-2189
	la	t5, init_vecset_constants.2996
	sw	t5, 0(t6)	! line 2092-2189
	sw	s0, 8(t6)	! line 2092-2189
	sw	t2, 4(t6)	! line 2092-2189
	mv	s0, hp	! line 2099-2189
	addi	hp, hp, 16	! line 2099-2189
	la	t2, init_dirvecs.2998
	sw	t2, 0(s0)	! line 2099-2189
	sw	t6, 12(s0)	! line 2099-2189
	sw	s2, 8(s0)	! line 2099-2189
	sw	t0, 4(s0)	! line 2099-2189
	mv	s2, hp	! line 2108-2189
	addi	hp, hp, 16	! line 2108-2189
	la	t0, add_reflection.3000
	sw	t0, 0(s2)	! line 2108-2189
	sw	t3, 12(s2)	! line 2108-2189
	lw	t0, -148(sp)	! line 2108-2189
	sw	t0, 8(s2)	! line 2108-2189
	sw	t4, 4(s2)	! line 2108-2189
	mv	t0, hp	! line 2117-2189
	addi	hp, hp, 16	! line 2117-2189
	la	t2, setup_rect_reflection.3007
	sw	t2, 0(t0)	! line 2117-2189
	lw	t2, -152(sp)	! line 2117-2189
	sw	t2, 12(t0)	! line 2117-2189
	lw	t4, -28(sp)	! line 2117-2189
	sw	t4, 8(t0)	! line 2117-2189
	sw	s2, 4(t0)	! line 2117-2189
	mv	t5, hp	! line 2131-2189
	addi	hp, hp, 16	! line 2131-2189
	la	t6, setup_surface_reflection.3010
	sw	t6, 0(t5)	! line 2131-2189
	sw	t2, 12(t5)	! line 2131-2189
	sw	t4, 8(t5)	! line 2131-2189
	sw	s2, 4(t5)	! line 2131-2189
	mv	s2, hp	! line 2146-2189
	addi	hp, hp, 16	! line 2146-2189
	la	t2, setup_reflections.3013
	sw	t2, 0(s2)	! line 2146-2189
	sw	t5, 12(s2)	! line 2146-2189
	sw	t0, 8(s2)	! line 2146-2189
	lw	t0, -16(sp)	! line 2146-2189
	sw	t0, 4(s2)	! line 2146-2189
	mv	t6, hp	! line 2166-2189
	addi	hp, hp, 64	! line 2166-2189
	la	t0, rt.3015
	sw	t0, 0(t6)	! line 2166-2189
	lw	t0, -200(sp)	! line 2166-2189
	sw	t0, 60(t6)	! line 2166-2189
	lw	t0, -136(sp)	! line 2166-2189
	sw	t0, 56(t6)	! line 2166-2189
	sw	s2, 52(t6)	! line 2166-2189
	sw	t3, 48(t6)	! line 2166-2189
	sw	t1, 44(t6)	! line 2166-2189
	sw	s1, 40(t6)	! line 2166-2189
	lw	s1, -156(sp)	! line 2166-2189
	sw	s1, 36(t6)	! line 2166-2189
	lw	s1, -212(sp)	! line 2166-2189
	sw	s1, 32(t6)	! line 2166-2189
	lw	s1, -12(sp)	! line 2166-2189
	sw	s1, 28(t6)	! line 2166-2189
	sw	t4, 24(t6)	! line 2166-2189
	sw	s0, 20(t6)	! line 2166-2189
	lw	s0, -88(sp)	! line 2166-2189
	sw	s0, 16(t6)	! line 2166-2189
	lw	s0, -92(sp)	! line 2166-2189
	sw	s0, 12(t6)	! line 2166-2189
	lw	s0, -208(sp)	! line 2166-2189
	sw	s0, 8(t6)	! line 2166-2189
	lw	s0, -140(sp)	! line 2166-2189
	sw	s0, 4(t6)	! line 2166-2189
	li	s0, 32	! line 2187
	li	s2, 3	! line 2187
	mv	tmp, ra	! line 2187
	mv	s1, s0	! line 2187
	subi	sp, sp, 216	! line 2187
	sw	tmp, 0(sp)	! line 2187
	lw	tmp, 0(t6)	! line 2187
	jalr	ra, tmp, 0	! line 2187
	lw	tmp, 0(sp)	! line 2187
	addi	sp, sp, 216	! line 2187
	mv	ra, tmp	! line 2187
#	main program ends
	lw ra, 28(sp)
	addi sp, sp, 32
	ret
