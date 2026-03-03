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
l.16601:	 # 3.141593
	.word	1078530011
	.align 2
l.16476:	 # 128.000000
	.word	1124073472
	.align 2
l.16277:	 # 0.900000
	.word	1063675494
	.align 2
l.16276:	 # 0.200000
	.word	1045220557
	.align 2
l.15661:	 # 150.000000
	.word	1125515264
	.align 2
l.15639:	 # -150.000000
	.word	-1021968384
	.align 2
l.15579:	 # 0.100000
	.word	1036831949
	.align 2
l.15528:	 # -2.000000
	.word	-1073741824
	.align 2
l.15514:	 # 0.003906
	.word	998244352
	.align 2
l.15432:	 # 20.000000
	.word	1101004800
	.align 2
l.15431:	 # 0.050000
	.word	1028443341
	.align 2
l.15408:	 # 0.250000
	.word	1048576000
	.align 2
l.15385:	 # 10.000000
	.word	1092616192
	.align 2
l.15378:	 # 0.300000
	.word	1050253722
	.align 2
l.15377:	 # 255.000000
	.word	1132396544
	.align 2
l.15376:	 # 0.500000
	.word	1056964608
	.align 2
l.15375:	 # 0.150000
	.word	1041865114
	.align 2
l.15366:	 # 3.141593
	.word	1078530011
	.align 2
l.15365:	 # 30.000000
	.word	1106247680
	.align 2
l.15361:	 # 15.000000
	.word	1097859072
	.align 2
l.15360:	 # 0.000100
	.word	953267991
	.align 2
l.15314:	 # 100000000.000000
	.word	1287568416
	.align 2
l.15289:	 # 1000000000.000000
	.word	1315859240
	.align 2
l.15127:	 # -0.100000
	.word	-1110651699
	.align 2
l.15093:	 # 0.010000
	.word	1008981770
	.align 2
l.15092:	 # -0.200000
	.word	-1102263091
	.align 2
l.14575:	 # -200.000000
	.word	-1018691584
	.align 2
l.14573:	 # 200.000000
	.word	1128792064
	.align 2
l.14500:	 # 0.017453
	.word	1016003125
	.align 2
l.14488:	 # -1.000000
	.word	-1082130432
	.align 2
l.14435:	 # 9.000000
	.word	1091567616
	.align 2
l.14433:	 # 7.000000
	.word	1088421888
	.align 2
l.14431:	 # 5.000000
	.word	1084227584
	.align 2
l.14429:	 # 3.000000
	.word	1077936128
	.align 2
l.14426:	 # 0.437500
	.word	1054867456
	.align 2
l.14423:	 # 2.437500
	.word	1075576832
	.align 2
l.14411:	 # 40320.000000
	.word	1193115648
	.align 2
l.14409:	 # 720.000000
	.word	1144258560
	.align 2
l.14407:	 # 24.000000
	.word	1103101952
	.align 2
l.14405:	 # 2.000000
	.word	1073741824
	.align 2
l.14404:	 # 1.000000
	.word	1065353216
	.align 2
l.14403:	 # 1.570796
	.word	1070141403
	.align 2
l.14401:	 # 362880.000000
	.word	1219571712
	.align 2
l.14399:	 # 5040.000000
	.word	1167949824
	.align 2
l.14397:	 # 120.000000
	.word	1123024896
	.align 2
l.14395:	 # 6.000000
	.word	1086324736
	.align 2
l.14392:	 # 0.785398
	.word	1061752795
	.align 2
l.14333:	 # 6.283185
	.word	1086918619
	.align 2
l.14330:	 # 0.000000
	.word	0
	.text
	.global _min_caml_start
	.align 2
normalize.2484:
	la	tmp, l.14330
	flw	f1, 0(tmp)	! block 1
	fless	t1, f1, f0	! block 1
	li	t0, 0	! block 1
	bne	t1, t0, beq_else.21115
	la	tmp, l.14333
	flw	f2, 0(tmp)	! block 2
	fadd	f0, f2, f0	! block 2
	fless	t1, f1, f0	! block 2
	li	t0, 0	! block 2
	bne	t1, t0, beq_else.21116
	fadd	f0, f2, f0	! block 4
	fless	t1, f1, f0	! block 4
	li	t0, 0	! block 4
	bne	t1, t0, beq_else.21117
	fadd	f0, f2, f0	! block 6
	fless	t1, f1, f0	! block 6
	li	t0, 0	! block 6
	bne	t1, t0, beq_else.21118
	fadd	f0, f2, f0	! block 8
	jal	zero, normalize.2484	! block 8
beq_else.21118:
	fless	t1, f2, f0	! block 9
	li	t0, 0	! block 9
	bne	t1, t0, beq_else.21119
	ret
beq_else.21119:
	fsub	f0, f0, f2	! block 11
	jal	zero, normalize.2484	! block 11
beq_else.21117:
	fless	t1, f2, f0	! block 7
	li	t0, 0	! block 7
	bne	t1, t0, beq_else.21120
	ret
beq_else.21120:
	fsub	f0, f0, f2	! block 13
	fless	t1, f1, f0	! block 13
	li	t0, 0	! block 13
	bne	t1, t0, beq_else.21121
	fadd	f0, f0, f2	! block 14
	jal	zero, normalize.2484	! block 14
beq_else.21121:
	fless	t1, f2, f0	! block 15
	li	t0, 0	! block 15
	bne	t1, t0, beq_else.21122
	ret
beq_else.21122:
	fsub	f0, f0, f2	! block 17
	jal	zero, normalize.2484	! block 17
beq_else.21116:
	fless	t1, f2, f0	! block 5
	li	t0, 0	! block 5
	bne	t1, t0, beq_else.21123
	ret
beq_else.21123:
	fsub	f0, f0, f2	! block 19
	fless	t1, f1, f0	! block 19
	li	t0, 0	! block 19
	bne	t1, t0, beq_else.21124
	fadd	f0, f0, f2	! block 20
	fless	t1, f1, f0	! block 20
	li	t0, 0	! block 20
	bne	t1, t0, beq_else.21125
	fadd	f0, f2, f0	! block 22
	jal	zero, normalize.2484	! block 22
beq_else.21125:
	fless	t1, f2, f0	! block 23
	li	t0, 0	! block 23
	bne	t1, t0, beq_else.21126
	ret
beq_else.21126:
	fsub	f0, f0, f2	! block 25
	jal	zero, normalize.2484	! block 25
beq_else.21124:
	fless	t1, f2, f0	! block 21
	li	t0, 0	! block 21
	bne	t1, t0, beq_else.21127
	ret
beq_else.21127:
	fsub	f0, f0, f2	! block 27
	fless	t1, f1, f0	! block 27
	li	t0, 0	! block 27
	bne	t1, t0, beq_else.21128
	fadd	f0, f0, f2	! block 28
	jal	zero, normalize.2484	! block 28
beq_else.21128:
	fless	t1, f2, f0	! block 29
	li	t0, 0	! block 29
	bne	t1, t0, beq_else.21129
	ret
beq_else.21129:
	fsub	f0, f0, f2	! block 31
	jal	zero, normalize.2484	! block 31
beq_else.21115:
	la	tmp, l.14333
	flw	f2, 0(tmp)	! block 3
	fless	t1, f2, f0	! block 3
	li	t0, 0	! block 3
	bne	t1, t0, beq_else.21130
	ret
beq_else.21130:
	fsub	f0, f0, f2	! block 33
	fless	t1, f1, f0	! block 33
	li	t0, 0	! block 33
	bne	t1, t0, beq_else.21131
	fadd	f0, f2, f0	! block 34
	fless	t1, f1, f0	! block 34
	li	t0, 0	! block 34
	bne	t1, t0, beq_else.21132
	fadd	f0, f2, f0	! block 36
	fless	t1, f1, f0	! block 36
	li	t0, 0	! block 36
	bne	t1, t0, beq_else.21133
	fadd	f0, f2, f0	! block 38
	jal	zero, normalize.2484	! block 38
beq_else.21133:
	fless	t1, f2, f0	! block 39
	li	t0, 0	! block 39
	bne	t1, t0, beq_else.21134
	ret
beq_else.21134:
	fsub	f0, f0, f2	! block 41
	jal	zero, normalize.2484	! block 41
beq_else.21132:
	fless	t1, f2, f0	! block 37
	li	t0, 0	! block 37
	bne	t1, t0, beq_else.21135
	ret
beq_else.21135:
	fsub	f0, f0, f2	! block 43
	fless	t1, f1, f0	! block 43
	li	t0, 0	! block 43
	bne	t1, t0, beq_else.21136
	fadd	f0, f2, f0	! block 44
	jal	zero, normalize.2484	! block 44
beq_else.21136:
	fless	t1, f2, f0	! block 45
	li	t0, 0	! block 45
	bne	t1, t0, beq_else.21137
	ret
beq_else.21137:
	fsub	f0, f0, f2	! block 47
	jal	zero, normalize.2484	! block 47
beq_else.21131:
	fless	t1, f2, f0	! block 35
	li	t0, 0	! block 35
	bne	t1, t0, beq_else.21138
	ret
beq_else.21138:
	fsub	f0, f0, f2	! block 49
	fless	t1, f1, f0	! block 49
	li	t0, 0	! block 49
	bne	t1, t0, beq_else.21139
	fadd	f0, f2, f0	! block 50
	fless	t1, f1, f0	! block 50
	li	t0, 0	! block 50
	bne	t1, t0, beq_else.21140
	fadd	f0, f2, f0	! block 52
	jal	zero, normalize.2484	! block 52
beq_else.21140:
	fless	t1, f2, f0	! block 53
	li	t0, 0	! block 53
	bne	t1, t0, beq_else.21141
	ret
beq_else.21141:
	fsub	f0, f0, f2	! block 55
	jal	zero, normalize.2484	! block 55
beq_else.21139:
	fless	t1, f2, f0	! block 51
	li	t0, 0	! block 51
	bne	t1, t0, beq_else.21142
	ret
beq_else.21142:
	fsub	f0, f0, f2	! block 57
	fless	t1, f1, f0	! block 57
	li	t0, 0	! block 57
	bne	t1, t0, beq_else.21143
	fadd	f0, f2, f0	! block 58
	jal	zero, normalize.2484	! block 58
beq_else.21143:
	fless	t1, f2, f0	! block 59
	li	t0, 0	! block 59
	bne	t1, t0, beq_else.21144
	ret
beq_else.21144:
	fsub	f0, f0, f2	! block 61
	jal	zero, normalize.2484	! block 61
sin_reduce_to_pi_quarter.2486:
	la	tmp, l.14392
	flw	f1, 0(tmp)	! block 1
	fless	t1, f0, f1	! block 1
	li	t0, 0	! block 1
	bne	t1, t0, beq_else.21145
	la	tmp, l.14403
	flw	f1, 0(tmp)	! block 2
	fsub	f0, f1, f0	! block 2
	fmul	f5, f0, f0	! block 2
	fmul	f4, f5, f5	! block 2
	fmul	f3, f5, f4	! block 2
	fmul	f2, f4, f4	! block 2
	la	tmp, l.14404
	flw	f1, 0(tmp)	! block 2
	la	tmp, l.14405
	flw	f0, 0(tmp)	! block 2
	finv	f0, f0	! block 2
	fmul	f0, f5, f0	! block 2
	fsub	f1, f1, f0	! block 2
	la	tmp, l.14407
	flw	f0, 0(tmp)	! block 2
	finv	f0, f0	! block 2
	fmul	f0, f4, f0	! block 2
	fadd	f1, f1, f0	! block 2
	la	tmp, l.14409
	flw	f0, 0(tmp)	! block 2
	finv	f0, f0	! block 2
	fmul	f0, f3, f0	! block 2
	fsub	f1, f1, f0	! block 2
	la	tmp, l.14411
	flw	f0, 0(tmp)	! block 2
	finv	f0, f0	! block 2
	fmul	f0, f2, f0	! block 2
	fadd	f0, f1, f0	! block 2
	ret
beq_else.21145:
	fmul	f1, f0, f0	! block 3
	fmul	f5, f0, f1	! block 3
	fmul	f4, f1, f5	! block 3
	fmul	f3, f1, f4	! block 3
	fmul	f2, f1, f3	! block 3
	la	tmp, l.14395
	flw	f1, 0(tmp)	! block 3
	finv	f1, f1	! block 3
	fmul	f1, f5, f1	! block 3
	fsub	f1, f0, f1	! block 3
	la	tmp, l.14397
	flw	f0, 0(tmp)	! block 3
	finv	f0, f0	! block 3
	fmul	f0, f4, f0	! block 3
	fadd	f1, f1, f0	! block 3
	la	tmp, l.14399
	flw	f0, 0(tmp)	! block 3
	finv	f0, f0	! block 3
	fmul	f0, f3, f0	! block 3
	fsub	f1, f1, f0	! block 3
	la	tmp, l.14401
	flw	f0, 0(tmp)	! block 3
	finv	f0, f0	! block 3
	fmul	f0, f2, f0	! block 3
	fadd	f0, f1, f0	! block 3
	ret
cos_reduce_to_pi_quarter.2494:
	la	tmp, l.14392
	flw	f1, 0(tmp)	! block 1
	fless	t1, f0, f1	! block 1
	li	t0, 0	! block 1
	bne	t1, t0, beq_else.21146
	la	tmp, l.14403
	flw	f1, 0(tmp)	! block 2
	fsub	f5, f1, f0	! block 2
	fmul	f0, f5, f5	! block 2
	fmul	f1, f5, f0	! block 2
	fmul	f4, f0, f1	! block 2
	fmul	f3, f0, f4	! block 2
	fmul	f2, f0, f3	! block 2
	la	tmp, l.14395
	flw	f0, 0(tmp)	! block 2
	finv	f0, f0	! block 2
	fmul	f0, f1, f0	! block 2
	fsub	f1, f5, f0	! block 2
	la	tmp, l.14397
	flw	f0, 0(tmp)	! block 2
	finv	f0, f0	! block 2
	fmul	f0, f4, f0	! block 2
	fadd	f1, f1, f0	! block 2
	la	tmp, l.14399
	flw	f0, 0(tmp)	! block 2
	finv	f0, f0	! block 2
	fmul	f0, f3, f0	! block 2
	fsub	f1, f1, f0	! block 2
	la	tmp, l.14401
	flw	f0, 0(tmp)	! block 2
	finv	f0, f0	! block 2
	fmul	f0, f2, f0	! block 2
	fadd	f0, f1, f0	! block 2
	ret
beq_else.21146:
	fmul	f5, f0, f0	! block 3
	fmul	f4, f5, f5	! block 3
	fmul	f3, f5, f4	! block 3
	fmul	f2, f4, f4	! block 3
	la	tmp, l.14404
	flw	f1, 0(tmp)	! block 3
	la	tmp, l.14405
	flw	f0, 0(tmp)	! block 3
	finv	f0, f0	! block 3
	fmul	f0, f5, f0	! block 3
	fsub	f1, f1, f0	! block 3
	la	tmp, l.14407
	flw	f0, 0(tmp)	! block 3
	finv	f0, f0	! block 3
	fmul	f0, f4, f0	! block 3
	fadd	f1, f1, f0	! block 3
	la	tmp, l.14409
	flw	f0, 0(tmp)	! block 3
	finv	f0, f0	! block 3
	fmul	f0, f3, f0	! block 3
	fsub	f1, f1, f0	! block 3
	la	tmp, l.14411
	flw	f0, 0(tmp)	! block 3
	finv	f0, f0	! block 3
	fmul	f0, f2, f0	! block 3
	fadd	f0, f1, f0	! block 3
	ret
atan_reduce.2502:
	la	tmp, l.14423
	flw	f1, 0(tmp)	! block 1
	fless	t1, f0, f1	! block 1
	li	t0, 0	! block 1
	bne	t1, t0, beq_else.21147
	la	tmp, l.14403
	flw	f2, 0(tmp)	! block 2
	la	tmp, l.14404
	flw	f1, 0(tmp)	! block 2
	finv	f0, f0	! block 2
	fmul	f1, f1, f0	! block 2
	fmul	f0, f1, f1	! block 2
	fmul	f6, f1, f0	! block 2
	fmul	f5, f0, f6	! block 2
	fmul	f4, f0, f5	! block 2
	fmul	f3, f0, f4	! block 2
	la	tmp, l.14429
	flw	f0, 0(tmp)	! block 2
	finv	f0, f0	! block 2
	fmul	f0, f6, f0	! block 2
	fsub	f1, f1, f0	! block 2
	la	tmp, l.14431
	flw	f0, 0(tmp)	! block 2
	finv	f0, f0	! block 2
	fmul	f0, f5, f0	! block 2
	fadd	f1, f1, f0	! block 2
	la	tmp, l.14433
	flw	f0, 0(tmp)	! block 2
	finv	f0, f0	! block 2
	fmul	f0, f4, f0	! block 2
	fsub	f1, f1, f0	! block 2
	la	tmp, l.14435
	flw	f0, 0(tmp)	! block 2
	finv	f0, f0	! block 2
	fmul	f0, f3, f0	! block 2
	fadd	f0, f1, f0	! block 2
	fsub	f0, f2, f0	! block 2
	ret
beq_else.21147:
	la	tmp, l.14426
	flw	f1, 0(tmp)	! block 3
	fless	t1, f0, f1	! block 3
	li	t0, 0	! block 3
	bne	t1, t0, beq_else.21148
	la	tmp, l.14392
	flw	f2, 0(tmp)	! block 4
	la	tmp, l.14404
	flw	f3, 0(tmp)	! block 4
	fsub	f1, f0, f3	! block 4
	fadd	f0, f3, f0	! block 4
	finv	f0, f0	! block 4
	fmul	f1, f1, f0	! block 4
	fmul	f0, f1, f1	! block 4
	fmul	f6, f1, f0	! block 4
	fmul	f5, f0, f6	! block 4
	fmul	f4, f0, f5	! block 4
	fmul	f3, f0, f4	! block 4
	la	tmp, l.14429
	flw	f0, 0(tmp)	! block 4
	finv	f0, f0	! block 4
	fmul	f0, f6, f0	! block 4
	fsub	f1, f1, f0	! block 4
	la	tmp, l.14431
	flw	f0, 0(tmp)	! block 4
	finv	f0, f0	! block 4
	fmul	f0, f5, f0	! block 4
	fadd	f1, f1, f0	! block 4
	la	tmp, l.14433
	flw	f0, 0(tmp)	! block 4
	finv	f0, f0	! block 4
	fmul	f0, f4, f0	! block 4
	fsub	f1, f1, f0	! block 4
	la	tmp, l.14435
	flw	f0, 0(tmp)	! block 4
	finv	f0, f0	! block 4
	fmul	f0, f3, f0	! block 4
	fadd	f0, f1, f0	! block 4
	fadd	f0, f2, f0	! block 4
	ret
beq_else.21148:
	fmul	f1, f0, f0	! block 5
	fmul	f5, f0, f1	! block 5
	fmul	f4, f1, f5	! block 5
	fmul	f3, f1, f4	! block 5
	fmul	f2, f1, f3	! block 5
	la	tmp, l.14429
	flw	f1, 0(tmp)	! block 5
	finv	f1, f1	! block 5
	fmul	f1, f5, f1	! block 5
	fsub	f1, f0, f1	! block 5
	la	tmp, l.14431
	flw	f0, 0(tmp)	! block 5
	finv	f0, f0	! block 5
	fmul	f0, f4, f0	! block 5
	fadd	f1, f1, f0	! block 5
	la	tmp, l.14433
	flw	f0, 0(tmp)	! block 5
	finv	f0, f0	! block 5
	fmul	f0, f3, f0	! block 5
	fsub	f1, f1, f0	! block 5
	la	tmp, l.14435
	flw	f0, 0(tmp)	! block 5
	finv	f0, f0	! block 5
	fmul	f0, f2, f0	! block 5
	fadd	f0, f1, f0	! block 5
	ret
atan.2504:
	la	tmp, l.14330
	flw	f1, 0(tmp)	! block 1
	fless	t1, f1, f0	! block 1
	li	t0, 0	! block 1
	bne	t1, t0, beq_else.21149
	fneg	f5, f0	! block 2
	la	tmp, l.14423
	flw	f0, 0(tmp)	! block 2
	fless	t1, f5, f0	! block 2
	li	t0, 0	! block 2
	bne	t1, t0, beq_else.21150
	la	tmp, l.14403
	flw	f2, 0(tmp)	! block 4
	la	tmp, l.14404
	flw	f1, 0(tmp)	! block 4
	finv	f0, f5	! block 4
	fmul	f1, f1, f0	! block 4
	fmul	f0, f1, f1	! block 4
	fmul	f6, f1, f0	! block 4
	fmul	f5, f0, f6	! block 4
	fmul	f4, f0, f5	! block 4
	fmul	f3, f0, f4	! block 4
	la	tmp, l.14429
	flw	f0, 0(tmp)	! block 4
	finv	f0, f0	! block 4
	fmul	f0, f6, f0	! block 4
	fsub	f1, f1, f0	! block 4
	la	tmp, l.14431
	flw	f0, 0(tmp)	! block 4
	finv	f0, f0	! block 4
	fmul	f0, f5, f0	! block 4
	fadd	f1, f1, f0	! block 4
	la	tmp, l.14433
	flw	f0, 0(tmp)	! block 4
	finv	f0, f0	! block 4
	fmul	f0, f4, f0	! block 4
	fsub	f1, f1, f0	! block 4
	la	tmp, l.14435
	flw	f0, 0(tmp)	! block 4
	finv	f0, f0	! block 4
	fmul	f0, f3, f0	! block 4
	fadd	f0, f1, f0	! block 4
	fsub	f0, f2, f0	! block 4
	jal	zero, beq_cont.21151
beq_else.21150:
	la	tmp, l.14426
	flw	f0, 0(tmp)	! block 5
	fless	t1, f5, f0	! block 5
	li	t0, 0	! block 5
	bne	t1, t0, beq_else.21152
	la	tmp, l.14392
	flw	f2, 0(tmp)	! block 6
	la	tmp, l.14404
	flw	f0, 0(tmp)	! block 6
	fsub	f1, f5, f0	! block 6
	fadd	f0, f5, f0	! block 6
	finv	f0, f0	! block 6
	fmul	f1, f1, f0	! block 6
	fmul	f0, f1, f1	! block 6
	fmul	f6, f1, f0	! block 6
	fmul	f5, f0, f6	! block 6
	fmul	f4, f0, f5	! block 6
	fmul	f3, f0, f4	! block 6
	la	tmp, l.14429
	flw	f0, 0(tmp)	! block 6
	finv	f0, f0	! block 6
	fmul	f0, f6, f0	! block 6
	fsub	f1, f1, f0	! block 6
	la	tmp, l.14431
	flw	f0, 0(tmp)	! block 6
	finv	f0, f0	! block 6
	fmul	f0, f5, f0	! block 6
	fadd	f1, f1, f0	! block 6
	la	tmp, l.14433
	flw	f0, 0(tmp)	! block 6
	finv	f0, f0	! block 6
	fmul	f0, f4, f0	! block 6
	fsub	f1, f1, f0	! block 6
	la	tmp, l.14435
	flw	f0, 0(tmp)	! block 6
	finv	f0, f0	! block 6
	fmul	f0, f3, f0	! block 6
	fadd	f0, f1, f0	! block 6
	fadd	f0, f2, f0	! block 6
	jal	zero, beq_cont.21153
beq_else.21152:
	fmul	f0, f5, f5	! block 7
	fmul	f1, f5, f0	! block 7
	fmul	f4, f0, f1	! block 7
	fmul	f3, f0, f4	! block 7
	fmul	f2, f0, f3	! block 7
	la	tmp, l.14429
	flw	f0, 0(tmp)	! block 7
	finv	f0, f0	! block 7
	fmul	f0, f1, f0	! block 7
	fsub	f1, f5, f0	! block 7
	la	tmp, l.14431
	flw	f0, 0(tmp)	! block 7
	finv	f0, f0	! block 7
	fmul	f0, f4, f0	! block 7
	fadd	f1, f1, f0	! block 7
	la	tmp, l.14433
	flw	f0, 0(tmp)	! block 7
	finv	f0, f0	! block 7
	fmul	f0, f3, f0	! block 7
	fsub	f1, f1, f0	! block 7
	la	tmp, l.14435
	flw	f0, 0(tmp)	! block 7
	finv	f0, f0	! block 7
	fmul	f0, f2, f0	! block 7
	fadd	f0, f1, f0	! block 7
beq_cont.21153:
beq_cont.21151:
	fneg	f0, f0	! block 9
	ret
beq_else.21149:
	la	tmp, l.14423
	flw	f1, 0(tmp)	! block 3
	fless	t1, f0, f1	! block 3
	li	t0, 0	! block 3
	bne	t1, t0, beq_else.21154
	la	tmp, l.14403
	flw	f2, 0(tmp)	! block 10
	la	tmp, l.14404
	flw	f1, 0(tmp)	! block 10
	finv	f0, f0	! block 10
	fmul	f1, f1, f0	! block 10
	fmul	f0, f1, f1	! block 10
	fmul	f6, f1, f0	! block 10
	fmul	f5, f0, f6	! block 10
	fmul	f4, f0, f5	! block 10
	fmul	f3, f0, f4	! block 10
	la	tmp, l.14429
	flw	f0, 0(tmp)	! block 10
	finv	f0, f0	! block 10
	fmul	f0, f6, f0	! block 10
	fsub	f1, f1, f0	! block 10
	la	tmp, l.14431
	flw	f0, 0(tmp)	! block 10
	finv	f0, f0	! block 10
	fmul	f0, f5, f0	! block 10
	fadd	f1, f1, f0	! block 10
	la	tmp, l.14433
	flw	f0, 0(tmp)	! block 10
	finv	f0, f0	! block 10
	fmul	f0, f4, f0	! block 10
	fsub	f1, f1, f0	! block 10
	la	tmp, l.14435
	flw	f0, 0(tmp)	! block 10
	finv	f0, f0	! block 10
	fmul	f0, f3, f0	! block 10
	fadd	f0, f1, f0	! block 10
	fsub	f0, f2, f0	! block 10
	ret
beq_else.21154:
	la	tmp, l.14426
	flw	f1, 0(tmp)	! block 11
	fless	t1, f0, f1	! block 11
	li	t0, 0	! block 11
	bne	t1, t0, beq_else.21155
	la	tmp, l.14392
	flw	f2, 0(tmp)	! block 12
	la	tmp, l.14404
	flw	f3, 0(tmp)	! block 12
	fsub	f1, f0, f3	! block 12
	fadd	f0, f3, f0	! block 12
	finv	f0, f0	! block 12
	fmul	f1, f1, f0	! block 12
	fmul	f0, f1, f1	! block 12
	fmul	f6, f1, f0	! block 12
	fmul	f5, f0, f6	! block 12
	fmul	f4, f0, f5	! block 12
	fmul	f3, f0, f4	! block 12
	la	tmp, l.14429
	flw	f0, 0(tmp)	! block 12
	finv	f0, f0	! block 12
	fmul	f0, f6, f0	! block 12
	fsub	f1, f1, f0	! block 12
	la	tmp, l.14431
	flw	f0, 0(tmp)	! block 12
	finv	f0, f0	! block 12
	fmul	f0, f5, f0	! block 12
	fadd	f1, f1, f0	! block 12
	la	tmp, l.14433
	flw	f0, 0(tmp)	! block 12
	finv	f0, f0	! block 12
	fmul	f0, f4, f0	! block 12
	fsub	f1, f1, f0	! block 12
	la	tmp, l.14435
	flw	f0, 0(tmp)	! block 12
	finv	f0, f0	! block 12
	fmul	f0, f3, f0	! block 12
	fadd	f0, f1, f0	! block 12
	fadd	f0, f2, f0	! block 12
	ret
beq_else.21155:
	fmul	f1, f0, f0	! block 13
	fmul	f5, f0, f1	! block 13
	fmul	f4, f1, f5	! block 13
	fmul	f3, f1, f4	! block 13
	fmul	f2, f1, f3	! block 13
	la	tmp, l.14429
	flw	f1, 0(tmp)	! block 13
	finv	f1, f1	! block 13
	fmul	f1, f5, f1	! block 13
	fsub	f1, f0, f1	! block 13
	la	tmp, l.14431
	flw	f0, 0(tmp)	! block 13
	finv	f0, f0	! block 13
	fmul	f0, f4, f0	! block 13
	fadd	f1, f1, f0	! block 13
	la	tmp, l.14433
	flw	f0, 0(tmp)	! block 13
	finv	f0, f0	! block 13
	fmul	f0, f3, f0	! block 13
	fsub	f1, f1, f0	! block 13
	la	tmp, l.14435
	flw	f0, 0(tmp)	! block 13
	finv	f0, f0	! block 13
	fmul	f0, f2, f0	! block 13
	fadd	f0, f1, f0	! block 13
	ret
rest.6008:
	li	t4, 10	! block 1
	blt	t1, t4, bge_else.21156
	addi	t3, t0, 1	! block 2
	subi	t1, t1, 10	! block 2
	blt	t1, t4, bge_else.21157
	addi	t0, t3, 1	! block 4
	subi	t1, t1, 10	! block 4
	jal	zero, rest.6008	! block 4
bge_else.21157:
	li	t0, 0	! block 5
	bne	t2, t0, beq_else.21158
	blt	t0, t3, bge_else.21160
	jal	zero, bge_cont.21161
bge_else.21160:
	addi	t0, t3, 48	! block 9
	print_char	t0	! block 9
bge_cont.21161:
	jal	zero, beq_cont.21159
beq_else.21158:
	addi	t0, t3, 48	! block 7
	print_char	t0	! block 7
beq_cont.21159:
	addi	t0, t1, 48	! block 11
	print_char	t0	! block 11
	ret
bge_else.21156:
	li	t3, 0	! block 3
	bne	t2, t3, beq_else.21162
	blt	t3, t0, bge_else.21164
	jal	zero, bge_cont.21165
bge_else.21164:
	addi	t0, t0, 48	! block 15
	print_char	t0	! block 15
bge_cont.21165:
	jal	zero, beq_cont.21163
beq_else.21162:
	addi	t0, t0, 48	! block 13
	print_char	t0	! block 13
beq_cont.21163:
	addi	t0, t1, 48	! block 17
	print_char	t0	! block 17
	ret
hundred.6012:
	li	t4, 100	! block 1
	blt	t1, t4, bge_else.21166
	li	t2, 1	! block 2
	addi	t3, t0, 1	! block 2
	subi	t1, t1, 100	! block 2
	blt	t1, t4, bge_else.21167
	addi	t0, t3, 1	! block 4
	subi	t1, t1, 100	! block 4
	jal	zero, hundred.6012	! block 4
bge_else.21167:
	li	t0, 0	! block 5
	blt	t0, t3, bge_else.21168
	jal	zero, bge_cont.21169
bge_else.21168:
	addi	t0, t3, 48	! block 7
	print_char	t0	! block 7
bge_cont.21169:
	li	t0, 0	! block 8
	jal	zero, rest.6008	! block 8
bge_else.21166:
	li	t3, 0	! block 3
	blt	t3, t0, bge_else.21170
	jal	zero, bge_cont.21171
bge_else.21170:
	addi	t0, t0, 48	! block 10
	print_char	t0	! block 10
bge_cont.21171:
	li	t3, 0	! block 11
	li	t0, 10	! block 11
	blt	t1, t0, bge_else.21172
	li	t0, 1	! block 12
	subi	t1, t1, 10	! block 12
	jal	zero, rest.6008	! block 12
bge_else.21172:
	bne	t2, t3, beq_else.21173
	jal	zero, beq_cont.21174
beq_else.21173:
	li	t0, 48	! block 15
	print_char	t0	! block 15
beq_cont.21174:
	addi	t0, t1, 48	! block 16
	print_char	t0	! block 16
	ret
print_int.2506:
	mv	t1, t0	! block 1
	li	t0, 0	! block 1
	li	t2, 100	! block 1
	blt	t1, t2, bge_else.21175
	li	t0, 1	! block 2
	subi	t1, t1, 100	! block 2
	mv	t2, t0	! block 2
	jal	zero, hundred.6012	! block 2
bge_else.21175:
	mv	t2, t0	! block 3
	jal	zero, rest.6008	! block 3
vecunit_sgn.2559:
	flw	f0, 0(t0)	! block 1
	fsqr	f1, f0	! block 1
	flw	f0, 4(t0)	! block 1
	fsqr	f0, f0	! block 1
	fadd	f1, f1, f0	! block 1
	flw	f0, 8(t0)	! block 1
	fsqr	f0, f0	! block 1
	fadd	f0, f1, f0	! block 1
	fsqrt	f0, f0	! block 1
	fiszero	t3, f0	! block 1
	li	t2, 0	! block 1
	bne	t3, t2, beq_else.21176
	bne	t1, t2, beq_else.21178
	la	tmp, l.14404
	flw	f1, 0(tmp)	! block 4
	finv	f0, f0	! block 4
	fmul	f1, f1, f0	! block 4
	jal	zero, beq_cont.21179
beq_else.21178:
	la	tmp, l.14488
	flw	f1, 0(tmp)	! block 5
	finv	f0, f0	! block 5
	fmul	f1, f1, f0	! block 5
beq_cont.21179:
	jal	zero, beq_cont.21177
beq_else.21176:
	la	tmp, l.14404
	flw	f1, 0(tmp)	! block 3
beq_cont.21177:
	flw	f0, 0(t0)	! block 7
	fmul	f0, f0, f1	! block 7
	fsw	f0, 0(t0)	! block 7
	flw	f0, 4(t0)	! block 7
	fmul	f0, f0, f1	! block 7
	fsw	f0, 4(t0)	! block 7
	flw	f0, 8(t0)	! block 7
	fmul	f0, f0, f1	! block 7
	fsw	f0, 8(t0)	! block 7
	ret
read_screen_settings.2657:
	fsw	f15, -4(sp)	! block 1
	fsw	f14, -8(sp)	! block 1
	fsw	f13, -12(sp)	! block 1
	fsw	f12, -16(sp)	! block 1
	fsw	f11, -20(sp)	! block 1
	sw	s2, -24(sp)	! block 1
	sw	s1, -28(sp)	! block 1
	sw	s0, -32(sp)	! block 1
	lw	s2, 28(t6)	! block 1
	lw	s1, 24(t6)	! block 1
	lw	t0, 20(t6)	! block 1
	sw	t0, -36(sp)	! block 1
	lw	t0, 16(t6)	! block 1
	sw	t0, -40(sp)	! block 1
	lw	s0, 12(t6)	! block 1
	flw	f14, 8(t6)	! block 1
	read_float	f0	! block 1
	fsw	f0, 0(s0)	! block 1
	read_float	f0	! block 1
	fsw	f0, 4(s0)	! block 1
	read_float	f0	! block 1
	fsw	f0, 8(s0)	! block 1
	read_float	f0	! block 1
	la	tmp, l.14500
	flw	f1, 0(tmp)	! block 1
	fmul	f12, f0, f1	! block 1
	la	tmp, l.14330
	flw	f1, 0(tmp)	! block 1
	fless	t0, f1, f12	! block 1
	li	t1, 0	! block 1
	bne	t0, t1, beq_else.21180
	la	tmp, l.14333
	flw	f2, 0(tmp)	! block 2
	fadd	f0, f2, f12	! block 2
	fless	t0, f1, f0	! block 2
	li	t1, 0	! block 2
	bne	t0, t1, beq_else.21182
	fadd	f0, f2, f0	! block 4
	subi	sp, sp, 48	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, normalize.2484	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 48	! block 4
	jal	zero, beq_cont.21183
beq_else.21182:
	fless	t0, f2, f0	! block 5
	li	t1, 0	! block 5
	bne	t0, t1, beq_else.21184
	jal	zero, beq_cont.21185
beq_else.21184:
	fsub	f0, f0, f2	! block 7
	subi	sp, sp, 48	! block 7
	sw	ra, 0(sp)	! block 7
	jal	ra, normalize.2484	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 48	! block 7
beq_cont.21185:
beq_cont.21183:
	jal	zero, beq_cont.21181
beq_else.21180:
	la	tmp, l.14333
	flw	f2, 0(tmp)	! block 3
	fless	t0, f2, f12	! block 3
	li	t1, 0	! block 3
	bne	t0, t1, beq_else.21186
	fmv	f0, f12	! block 10
	jal	zero, beq_cont.21187
beq_else.21186:
	fsub	f0, f12, f2	! block 11
	fless	t0, f1, f0	! block 11
	li	t1, 0	! block 11
	bne	t0, t1, beq_else.21188
	fadd	f0, f2, f0	! block 12
	subi	sp, sp, 48	! block 12
	sw	ra, 0(sp)	! block 12
	jal	ra, normalize.2484	! block 12
	lw	ra, 0(sp)	! block 12
	addi	sp, sp, 48	! block 12
	jal	zero, beq_cont.21189
beq_else.21188:
	fless	t0, f2, f0	! block 13
	li	t1, 0	! block 13
	bne	t0, t1, beq_else.21190
	jal	zero, beq_cont.21191
beq_else.21190:
	fsub	f0, f0, f2	! block 15
	subi	sp, sp, 48	! block 15
	sw	ra, 0(sp)	! block 15
	jal	ra, normalize.2484	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 48	! block 15
beq_cont.21191:
beq_cont.21189:
beq_cont.21187:
beq_cont.21181:
	fless	t0, f0, f14	! block 19
	li	t1, 0	! block 19
	bne	t0, t1, beq_else.21192
	fsub	f0, f0, f14	! block 20
	la	tmp, l.14403
	flw	f1, 0(tmp)	! block 20
	fless	t0, f0, f1	! block 20
	li	t1, 0	! block 20
	bne	t0, t1, beq_else.21194
	fsub	f0, f14, f0	! block 22
	subi	sp, sp, 48	! block 22
	sw	ra, 0(sp)	! block 22
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 22
	lw	ra, 0(sp)	! block 22
	addi	sp, sp, 48	! block 22
	fneg	f0, f0	! block 22
	jal	zero, beq_cont.21195
beq_else.21194:
	subi	sp, sp, 48	! block 23
	sw	ra, 0(sp)	! block 23
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 23
	lw	ra, 0(sp)	! block 23
	addi	sp, sp, 48	! block 23
beq_cont.21195:
	fneg	f11, f0	! block 24
	jal	zero, beq_cont.21193
beq_else.21192:
	la	tmp, l.14403
	flw	f1, 0(tmp)	! block 21
	fless	t0, f0, f1	! block 21
	li	t1, 0	! block 21
	bne	t0, t1, beq_else.21196
	fsub	f0, f14, f0	! block 25
	subi	sp, sp, 48	! block 25
	sw	ra, 0(sp)	! block 25
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 25
	lw	ra, 0(sp)	! block 25
	addi	sp, sp, 48	! block 25
	fneg	f11, f0	! block 25
	jal	zero, beq_cont.21197
beq_else.21196:
	subi	sp, sp, 48	! block 26
	sw	ra, 0(sp)	! block 26
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 26
	lw	ra, 0(sp)	! block 26
	addi	sp, sp, 48	! block 26
	fmv	f11, f0	! block 26
beq_cont.21197:
beq_cont.21193:
	la	tmp, l.14330
	flw	f1, 0(tmp)	! block 28
	fless	t0, f1, f12	! block 28
	li	t1, 0	! block 28
	bne	t0, t1, beq_else.21198
	la	tmp, l.14333
	flw	f2, 0(tmp)	! block 29
	fadd	f0, f2, f12	! block 29
	fless	t0, f1, f0	! block 29
	li	t1, 0	! block 29
	bne	t0, t1, beq_else.21200
	fadd	f0, f2, f0	! block 31
	subi	sp, sp, 48	! block 31
	sw	ra, 0(sp)	! block 31
	jal	ra, normalize.2484	! block 31
	lw	ra, 0(sp)	! block 31
	addi	sp, sp, 48	! block 31
	jal	zero, beq_cont.21201
beq_else.21200:
	fless	t0, f2, f0	! block 32
	li	t1, 0	! block 32
	bne	t0, t1, beq_else.21202
	jal	zero, beq_cont.21203
beq_else.21202:
	fsub	f0, f0, f2	! block 34
	subi	sp, sp, 48	! block 34
	sw	ra, 0(sp)	! block 34
	jal	ra, normalize.2484	! block 34
	lw	ra, 0(sp)	! block 34
	addi	sp, sp, 48	! block 34
beq_cont.21203:
beq_cont.21201:
	jal	zero, beq_cont.21199
beq_else.21198:
	la	tmp, l.14333
	flw	f2, 0(tmp)	! block 30
	fless	t0, f2, f12	! block 30
	li	t1, 0	! block 30
	bne	t0, t1, beq_else.21204
	fmv	f0, f12	! block 37
	jal	zero, beq_cont.21205
beq_else.21204:
	fsub	f0, f12, f2	! block 38
	fless	t0, f1, f0	! block 38
	li	t1, 0	! block 38
	bne	t0, t1, beq_else.21206
	fadd	f0, f2, f0	! block 39
	subi	sp, sp, 48	! block 39
	sw	ra, 0(sp)	! block 39
	jal	ra, normalize.2484	! block 39
	lw	ra, 0(sp)	! block 39
	addi	sp, sp, 48	! block 39
	jal	zero, beq_cont.21207
beq_else.21206:
	fless	t0, f2, f0	! block 40
	li	t1, 0	! block 40
	bne	t0, t1, beq_else.21208
	jal	zero, beq_cont.21209
beq_else.21208:
	fsub	f0, f0, f2	! block 42
	subi	sp, sp, 48	! block 42
	sw	ra, 0(sp)	! block 42
	jal	ra, normalize.2484	! block 42
	lw	ra, 0(sp)	! block 42
	addi	sp, sp, 48	! block 42
beq_cont.21209:
beq_cont.21207:
beq_cont.21205:
beq_cont.21199:
	fless	t0, f0, f14	! block 46
	li	t1, 0	! block 46
	bne	t0, t1, beq_else.21210
	fsub	f0, f0, f14	! block 47
	la	tmp, l.14403
	flw	f1, 0(tmp)	! block 47
	fless	t0, f0, f1	! block 47
	li	t1, 0	! block 47
	bne	t0, t1, beq_else.21212
	fsub	f0, f14, f0	! block 49
	subi	sp, sp, 48	! block 49
	sw	ra, 0(sp)	! block 49
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 49
	lw	ra, 0(sp)	! block 49
	addi	sp, sp, 48	! block 49
	jal	zero, beq_cont.21213
beq_else.21212:
	subi	sp, sp, 48	! block 50
	sw	ra, 0(sp)	! block 50
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 50
	lw	ra, 0(sp)	! block 50
	addi	sp, sp, 48	! block 50
beq_cont.21213:
	fneg	f13, f0	! block 51
	jal	zero, beq_cont.21211
beq_else.21210:
	la	tmp, l.14403
	flw	f1, 0(tmp)	! block 48
	fless	t0, f0, f1	! block 48
	li	t1, 0	! block 48
	bne	t0, t1, beq_else.21214
	fsub	f0, f14, f0	! block 52
	subi	sp, sp, 48	! block 52
	sw	ra, 0(sp)	! block 52
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 52
	lw	ra, 0(sp)	! block 52
	addi	sp, sp, 48	! block 52
	fmv	f13, f0	! block 52
	jal	zero, beq_cont.21215
beq_else.21214:
	subi	sp, sp, 48	! block 53
	sw	ra, 0(sp)	! block 53
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 53
	lw	ra, 0(sp)	! block 53
	addi	sp, sp, 48	! block 53
	fmv	f13, f0	! block 53
beq_cont.21215:
beq_cont.21211:
	read_float	f0	! block 55
	la	tmp, l.14500
	flw	f1, 0(tmp)	! block 55
	fmul	f15, f0, f1	! block 55
	la	tmp, l.14330
	flw	f1, 0(tmp)	! block 55
	fless	t0, f1, f15	! block 55
	li	t1, 0	! block 55
	bne	t0, t1, beq_else.21216
	la	tmp, l.14333
	flw	f2, 0(tmp)	! block 56
	fadd	f0, f2, f15	! block 56
	fless	t0, f1, f0	! block 56
	li	t1, 0	! block 56
	bne	t0, t1, beq_else.21218
	fadd	f0, f2, f0	! block 58
	subi	sp, sp, 48	! block 58
	sw	ra, 0(sp)	! block 58
	jal	ra, normalize.2484	! block 58
	lw	ra, 0(sp)	! block 58
	addi	sp, sp, 48	! block 58
	jal	zero, beq_cont.21219
beq_else.21218:
	fless	t0, f2, f0	! block 59
	li	t1, 0	! block 59
	bne	t0, t1, beq_else.21220
	jal	zero, beq_cont.21221
beq_else.21220:
	fsub	f0, f0, f2	! block 61
	subi	sp, sp, 48	! block 61
	sw	ra, 0(sp)	! block 61
	jal	ra, normalize.2484	! block 61
	lw	ra, 0(sp)	! block 61
	addi	sp, sp, 48	! block 61
beq_cont.21221:
beq_cont.21219:
	jal	zero, beq_cont.21217
beq_else.21216:
	la	tmp, l.14333
	flw	f2, 0(tmp)	! block 57
	fless	t0, f2, f15	! block 57
	li	t1, 0	! block 57
	bne	t0, t1, beq_else.21222
	fmv	f0, f15	! block 64
	jal	zero, beq_cont.21223
beq_else.21222:
	fsub	f0, f15, f2	! block 65
	fless	t0, f1, f0	! block 65
	li	t1, 0	! block 65
	bne	t0, t1, beq_else.21224
	fadd	f0, f2, f0	! block 66
	subi	sp, sp, 48	! block 66
	sw	ra, 0(sp)	! block 66
	jal	ra, normalize.2484	! block 66
	lw	ra, 0(sp)	! block 66
	addi	sp, sp, 48	! block 66
	jal	zero, beq_cont.21225
beq_else.21224:
	fless	t0, f2, f0	! block 67
	li	t1, 0	! block 67
	bne	t0, t1, beq_else.21226
	jal	zero, beq_cont.21227
beq_else.21226:
	fsub	f0, f0, f2	! block 69
	subi	sp, sp, 48	! block 69
	sw	ra, 0(sp)	! block 69
	jal	ra, normalize.2484	! block 69
	lw	ra, 0(sp)	! block 69
	addi	sp, sp, 48	! block 69
beq_cont.21227:
beq_cont.21225:
beq_cont.21223:
beq_cont.21217:
	fless	t0, f0, f14	! block 73
	li	t1, 0	! block 73
	bne	t0, t1, beq_else.21228
	fsub	f0, f0, f14	! block 74
	la	tmp, l.14403
	flw	f1, 0(tmp)	! block 74
	fless	t0, f0, f1	! block 74
	li	t1, 0	! block 74
	bne	t0, t1, beq_else.21230
	fsub	f0, f14, f0	! block 76
	subi	sp, sp, 48	! block 76
	sw	ra, 0(sp)	! block 76
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 76
	lw	ra, 0(sp)	! block 76
	addi	sp, sp, 48	! block 76
	fneg	f0, f0	! block 76
	jal	zero, beq_cont.21231
beq_else.21230:
	subi	sp, sp, 48	! block 77
	sw	ra, 0(sp)	! block 77
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 77
	lw	ra, 0(sp)	! block 77
	addi	sp, sp, 48	! block 77
beq_cont.21231:
	fneg	f12, f0	! block 78
	jal	zero, beq_cont.21229
beq_else.21228:
	la	tmp, l.14403
	flw	f1, 0(tmp)	! block 75
	fless	t0, f0, f1	! block 75
	li	t1, 0	! block 75
	bne	t0, t1, beq_else.21232
	fsub	f0, f14, f0	! block 79
	subi	sp, sp, 48	! block 79
	sw	ra, 0(sp)	! block 79
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 79
	lw	ra, 0(sp)	! block 79
	addi	sp, sp, 48	! block 79
	fneg	f12, f0	! block 79
	jal	zero, beq_cont.21233
beq_else.21232:
	subi	sp, sp, 48	! block 80
	sw	ra, 0(sp)	! block 80
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 80
	lw	ra, 0(sp)	! block 80
	addi	sp, sp, 48	! block 80
	fmv	f12, f0	! block 80
beq_cont.21233:
beq_cont.21229:
	la	tmp, l.14330
	flw	f1, 0(tmp)	! block 82
	fless	t0, f1, f15	! block 82
	li	t1, 0	! block 82
	bne	t0, t1, beq_else.21234
	la	tmp, l.14333
	flw	f2, 0(tmp)	! block 83
	fadd	f0, f2, f15	! block 83
	fless	t0, f1, f0	! block 83
	li	t1, 0	! block 83
	bne	t0, t1, beq_else.21236
	fadd	f0, f2, f0	! block 85
	subi	sp, sp, 48	! block 85
	sw	ra, 0(sp)	! block 85
	jal	ra, normalize.2484	! block 85
	lw	ra, 0(sp)	! block 85
	addi	sp, sp, 48	! block 85
	jal	zero, beq_cont.21237
beq_else.21236:
	fless	t0, f2, f0	! block 86
	li	t1, 0	! block 86
	bne	t0, t1, beq_else.21238
	jal	zero, beq_cont.21239
beq_else.21238:
	fsub	f0, f0, f2	! block 88
	subi	sp, sp, 48	! block 88
	sw	ra, 0(sp)	! block 88
	jal	ra, normalize.2484	! block 88
	lw	ra, 0(sp)	! block 88
	addi	sp, sp, 48	! block 88
beq_cont.21239:
beq_cont.21237:
	jal	zero, beq_cont.21235
beq_else.21234:
	la	tmp, l.14333
	flw	f2, 0(tmp)	! block 84
	fless	t0, f2, f15	! block 84
	li	t1, 0	! block 84
	bne	t0, t1, beq_else.21240
	fmv	f0, f15	! block 91
	jal	zero, beq_cont.21241
beq_else.21240:
	fsub	f0, f15, f2	! block 92
	fless	t0, f1, f0	! block 92
	li	t1, 0	! block 92
	bne	t0, t1, beq_else.21242
	fadd	f0, f2, f0	! block 93
	subi	sp, sp, 48	! block 93
	sw	ra, 0(sp)	! block 93
	jal	ra, normalize.2484	! block 93
	lw	ra, 0(sp)	! block 93
	addi	sp, sp, 48	! block 93
	jal	zero, beq_cont.21243
beq_else.21242:
	fless	t0, f2, f0	! block 94
	li	t1, 0	! block 94
	bne	t0, t1, beq_else.21244
	jal	zero, beq_cont.21245
beq_else.21244:
	fsub	f0, f0, f2	! block 96
	subi	sp, sp, 48	! block 96
	sw	ra, 0(sp)	! block 96
	jal	ra, normalize.2484	! block 96
	lw	ra, 0(sp)	! block 96
	addi	sp, sp, 48	! block 96
beq_cont.21245:
beq_cont.21243:
beq_cont.21241:
beq_cont.21235:
	fless	t0, f0, f14	! block 100
	li	t1, 0	! block 100
	bne	t0, t1, beq_else.21246
	fsub	f0, f0, f14	! block 101
	la	tmp, l.14403
	flw	f1, 0(tmp)	! block 101
	fless	t0, f0, f1	! block 101
	li	t1, 0	! block 101
	bne	t0, t1, beq_else.21248
	fsub	f0, f14, f0	! block 103
	subi	sp, sp, 48	! block 103
	sw	ra, 0(sp)	! block 103
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 103
	lw	ra, 0(sp)	! block 103
	addi	sp, sp, 48	! block 103
	jal	zero, beq_cont.21249
beq_else.21248:
	subi	sp, sp, 48	! block 104
	sw	ra, 0(sp)	! block 104
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 104
	lw	ra, 0(sp)	! block 104
	addi	sp, sp, 48	! block 104
beq_cont.21249:
	fneg	f0, f0	! block 105
	jal	zero, beq_cont.21247
beq_else.21246:
	la	tmp, l.14403
	flw	f1, 0(tmp)	! block 102
	fless	t0, f0, f1	! block 102
	li	t1, 0	! block 102
	bne	t0, t1, beq_else.21250
	fsub	f0, f14, f0	! block 106
	subi	sp, sp, 48	! block 106
	sw	ra, 0(sp)	! block 106
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 106
	lw	ra, 0(sp)	! block 106
	addi	sp, sp, 48	! block 106
	jal	zero, beq_cont.21251
beq_else.21250:
	subi	sp, sp, 48	! block 107
	sw	ra, 0(sp)	! block 107
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 107
	lw	ra, 0(sp)	! block 107
	addi	sp, sp, 48	! block 107
beq_cont.21251:
beq_cont.21247:
	fmul	f1, f11, f0	! block 109
	la	tmp, l.14573
	flw	f2, 0(tmp)	! block 109
	fmul	f1, f1, f2	! block 109
	fsw	f1, 0(s1)	! block 109
	la	tmp, l.14575
	flw	f1, 0(tmp)	! block 109
	fmul	f1, f1, f13	! block 109
	fsw	f1, 4(s1)	! block 109
	fmul	f1, f11, f12	! block 109
	la	tmp, l.14573
	flw	f2, 0(tmp)	! block 109
	fmul	f1, f1, f2	! block 109
	fsw	f1, 8(s1)	! block 109
	lw	t0, -40(sp)	! block 109
	fsw	f12, 0(t0)	! block 109
	la	tmp, l.14330
	flw	f1, 0(tmp)	! block 109
	lw	t0, -40(sp)	! block 109
	fsw	f1, 4(t0)	! block 109
	fneg	f1, f0	! block 109
	lw	t0, -40(sp)	! block 109
	fsw	f1, 8(t0)	! block 109
	fneg	f1, f13	! block 109
	fmul	f0, f1, f0	! block 109
	lw	t0, -36(sp)	! block 109
	fsw	f0, 0(t0)	! block 109
	fneg	f0, f11	! block 109
	lw	t0, -36(sp)	! block 109
	fsw	f0, 4(t0)	! block 109
	fneg	f0, f13	! block 109
	fmul	f0, f0, f12	! block 109
	lw	t0, -36(sp)	! block 109
	fsw	f0, 8(t0)	! block 109
	flw	f0, 0(s0)	! block 109
	flw	f1, 0(s1)	! block 109
	fsub	f0, f0, f1	! block 109
	fsw	f0, 0(s2)	! block 109
	flw	f0, 4(s0)	! block 109
	flw	f1, 4(s1)	! block 109
	fsub	f0, f0, f1	! block 109
	fsw	f0, 4(s2)	! block 109
	flw	f0, 8(s0)	! block 109
	flw	f1, 8(s1)	! block 109
	fsub	f0, f0, f1	! block 109
	fsw	f0, 8(s2)	! block 109
	flw	f11, -20(sp)	! block 109
	flw	f12, -16(sp)	! block 109
	flw	f13, -12(sp)	! block 109
	flw	f14, -8(sp)	! block 109
	flw	f15, -4(sp)	! block 109
	lw	s0, -32(sp)	! block 109
	lw	s1, -28(sp)	! block 109
	lw	s2, -24(sp)	! block 109
	ret
read_light.2659:
	fsw	f15, -4(sp)	! block 1
	fsw	f14, -8(sp)	! block 1
	fsw	f13, -12(sp)	! block 1
	sw	s2, -16(sp)	! block 1
	sw	s1, -20(sp)	! block 1
	flw	f14, 16(t6)	! block 1
	lw	s1, 8(t6)	! block 1
	lw	s2, 4(t6)	! block 1
	read_int	t0	! block 1
	read_float	f0	! block 1
	la	tmp, l.14500
	flw	f1, 0(tmp)	! block 1
	fmul	f13, f0, f1	! block 1
	la	tmp, l.14330
	flw	f1, 0(tmp)	! block 1
	fless	t0, f1, f13	! block 1
	li	t1, 0	! block 1
	bne	t0, t1, beq_else.21252
	la	tmp, l.14333
	flw	f2, 0(tmp)	! block 2
	fadd	f0, f2, f13	! block 2
	fless	t0, f1, f0	! block 2
	li	t1, 0	! block 2
	bne	t0, t1, beq_else.21254
	fadd	f0, f2, f0	! block 4
	subi	sp, sp, 24	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, normalize.2484	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 24	! block 4
	jal	zero, beq_cont.21255
beq_else.21254:
	fless	t0, f2, f0	! block 5
	li	t1, 0	! block 5
	bne	t0, t1, beq_else.21256
	jal	zero, beq_cont.21257
beq_else.21256:
	fsub	f0, f0, f2	! block 7
	subi	sp, sp, 24	! block 7
	sw	ra, 0(sp)	! block 7
	jal	ra, normalize.2484	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 24	! block 7
beq_cont.21257:
beq_cont.21255:
	jal	zero, beq_cont.21253
beq_else.21252:
	la	tmp, l.14333
	flw	f2, 0(tmp)	! block 3
	fless	t0, f2, f13	! block 3
	li	t1, 0	! block 3
	bne	t0, t1, beq_else.21258
	fmv	f0, f13	! block 10
	jal	zero, beq_cont.21259
beq_else.21258:
	fsub	f0, f13, f2	! block 11
	fless	t0, f1, f0	! block 11
	li	t1, 0	! block 11
	bne	t0, t1, beq_else.21260
	fadd	f0, f2, f0	! block 12
	subi	sp, sp, 24	! block 12
	sw	ra, 0(sp)	! block 12
	jal	ra, normalize.2484	! block 12
	lw	ra, 0(sp)	! block 12
	addi	sp, sp, 24	! block 12
	jal	zero, beq_cont.21261
beq_else.21260:
	fless	t0, f2, f0	! block 13
	li	t1, 0	! block 13
	bne	t0, t1, beq_else.21262
	jal	zero, beq_cont.21263
beq_else.21262:
	fsub	f0, f0, f2	! block 15
	subi	sp, sp, 24	! block 15
	sw	ra, 0(sp)	! block 15
	jal	ra, normalize.2484	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 24	! block 15
beq_cont.21263:
beq_cont.21261:
beq_cont.21259:
beq_cont.21253:
	fless	t0, f0, f14	! block 19
	li	t1, 0	! block 19
	bne	t0, t1, beq_else.21264
	fsub	f0, f0, f14	! block 20
	la	tmp, l.14403
	flw	f1, 0(tmp)	! block 20
	fless	t0, f0, f1	! block 20
	li	t1, 0	! block 20
	bne	t0, t1, beq_else.21266
	fsub	f0, f14, f0	! block 22
	subi	sp, sp, 24	! block 22
	sw	ra, 0(sp)	! block 22
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 22
	lw	ra, 0(sp)	! block 22
	addi	sp, sp, 24	! block 22
	jal	zero, beq_cont.21267
beq_else.21266:
	subi	sp, sp, 24	! block 23
	sw	ra, 0(sp)	! block 23
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 23
	lw	ra, 0(sp)	! block 23
	addi	sp, sp, 24	! block 23
beq_cont.21267:
	fneg	f0, f0	! block 24
	jal	zero, beq_cont.21265
beq_else.21264:
	la	tmp, l.14403
	flw	f1, 0(tmp)	! block 21
	fless	t0, f0, f1	! block 21
	li	t1, 0	! block 21
	bne	t0, t1, beq_else.21268
	fsub	f0, f14, f0	! block 25
	subi	sp, sp, 24	! block 25
	sw	ra, 0(sp)	! block 25
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 25
	lw	ra, 0(sp)	! block 25
	addi	sp, sp, 24	! block 25
	jal	zero, beq_cont.21269
beq_else.21268:
	subi	sp, sp, 24	! block 26
	sw	ra, 0(sp)	! block 26
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 26
	lw	ra, 0(sp)	! block 26
	addi	sp, sp, 24	! block 26
beq_cont.21269:
beq_cont.21265:
	fneg	f0, f0	! block 28
	fsw	f0, 4(s1)	! block 28
	read_float	f0	! block 28
	la	tmp, l.14500
	flw	f1, 0(tmp)	! block 28
	fmul	f15, f0, f1	! block 28
	la	tmp, l.14330
	flw	f1, 0(tmp)	! block 28
	fless	t0, f1, f13	! block 28
	li	t1, 0	! block 28
	bne	t0, t1, beq_else.21270
	la	tmp, l.14333
	flw	f2, 0(tmp)	! block 29
	fadd	f0, f2, f13	! block 29
	fless	t0, f1, f0	! block 29
	li	t1, 0	! block 29
	bne	t0, t1, beq_else.21272
	fadd	f0, f2, f0	! block 31
	subi	sp, sp, 24	! block 31
	sw	ra, 0(sp)	! block 31
	jal	ra, normalize.2484	! block 31
	lw	ra, 0(sp)	! block 31
	addi	sp, sp, 24	! block 31
	jal	zero, beq_cont.21273
beq_else.21272:
	fless	t0, f2, f0	! block 32
	li	t1, 0	! block 32
	bne	t0, t1, beq_else.21274
	jal	zero, beq_cont.21275
beq_else.21274:
	fsub	f0, f0, f2	! block 34
	subi	sp, sp, 24	! block 34
	sw	ra, 0(sp)	! block 34
	jal	ra, normalize.2484	! block 34
	lw	ra, 0(sp)	! block 34
	addi	sp, sp, 24	! block 34
beq_cont.21275:
beq_cont.21273:
	jal	zero, beq_cont.21271
beq_else.21270:
	la	tmp, l.14333
	flw	f2, 0(tmp)	! block 30
	fless	t0, f2, f13	! block 30
	li	t1, 0	! block 30
	bne	t0, t1, beq_else.21276
	fmv	f0, f13	! block 37
	jal	zero, beq_cont.21277
beq_else.21276:
	fsub	f0, f13, f2	! block 38
	fless	t0, f1, f0	! block 38
	li	t1, 0	! block 38
	bne	t0, t1, beq_else.21278
	fadd	f0, f2, f0	! block 39
	subi	sp, sp, 24	! block 39
	sw	ra, 0(sp)	! block 39
	jal	ra, normalize.2484	! block 39
	lw	ra, 0(sp)	! block 39
	addi	sp, sp, 24	! block 39
	jal	zero, beq_cont.21279
beq_else.21278:
	fless	t0, f2, f0	! block 40
	li	t1, 0	! block 40
	bne	t0, t1, beq_else.21280
	jal	zero, beq_cont.21281
beq_else.21280:
	fsub	f0, f0, f2	! block 42
	subi	sp, sp, 24	! block 42
	sw	ra, 0(sp)	! block 42
	jal	ra, normalize.2484	! block 42
	lw	ra, 0(sp)	! block 42
	addi	sp, sp, 24	! block 42
beq_cont.21281:
beq_cont.21279:
beq_cont.21277:
beq_cont.21271:
	fless	t0, f0, f14	! block 46
	li	t1, 0	! block 46
	bne	t0, t1, beq_else.21282
	fsub	f0, f0, f14	! block 47
	la	tmp, l.14403
	flw	f1, 0(tmp)	! block 47
	fless	t0, f0, f1	! block 47
	li	t1, 0	! block 47
	bne	t0, t1, beq_else.21284
	fsub	f0, f14, f0	! block 49
	subi	sp, sp, 24	! block 49
	sw	ra, 0(sp)	! block 49
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 49
	lw	ra, 0(sp)	! block 49
	addi	sp, sp, 24	! block 49
	fneg	f0, f0	! block 49
	jal	zero, beq_cont.21285
beq_else.21284:
	subi	sp, sp, 24	! block 50
	sw	ra, 0(sp)	! block 50
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 50
	lw	ra, 0(sp)	! block 50
	addi	sp, sp, 24	! block 50
beq_cont.21285:
	fneg	f13, f0	! block 51
	jal	zero, beq_cont.21283
beq_else.21282:
	la	tmp, l.14403
	flw	f1, 0(tmp)	! block 48
	fless	t0, f0, f1	! block 48
	li	t1, 0	! block 48
	bne	t0, t1, beq_else.21286
	fsub	f0, f14, f0	! block 52
	subi	sp, sp, 24	! block 52
	sw	ra, 0(sp)	! block 52
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 52
	lw	ra, 0(sp)	! block 52
	addi	sp, sp, 24	! block 52
	fneg	f13, f0	! block 52
	jal	zero, beq_cont.21287
beq_else.21286:
	subi	sp, sp, 24	! block 53
	sw	ra, 0(sp)	! block 53
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 53
	lw	ra, 0(sp)	! block 53
	addi	sp, sp, 24	! block 53
	fmv	f13, f0	! block 53
beq_cont.21287:
beq_cont.21283:
	la	tmp, l.14330
	flw	f1, 0(tmp)	! block 55
	fless	t0, f1, f15	! block 55
	li	t1, 0	! block 55
	bne	t0, t1, beq_else.21288
	la	tmp, l.14333
	flw	f2, 0(tmp)	! block 56
	fadd	f0, f2, f15	! block 56
	fless	t0, f1, f0	! block 56
	li	t1, 0	! block 56
	bne	t0, t1, beq_else.21290
	fadd	f0, f2, f0	! block 58
	subi	sp, sp, 24	! block 58
	sw	ra, 0(sp)	! block 58
	jal	ra, normalize.2484	! block 58
	lw	ra, 0(sp)	! block 58
	addi	sp, sp, 24	! block 58
	jal	zero, beq_cont.21291
beq_else.21290:
	fless	t0, f2, f0	! block 59
	li	t1, 0	! block 59
	bne	t0, t1, beq_else.21292
	jal	zero, beq_cont.21293
beq_else.21292:
	fsub	f0, f0, f2	! block 61
	subi	sp, sp, 24	! block 61
	sw	ra, 0(sp)	! block 61
	jal	ra, normalize.2484	! block 61
	lw	ra, 0(sp)	! block 61
	addi	sp, sp, 24	! block 61
beq_cont.21293:
beq_cont.21291:
	jal	zero, beq_cont.21289
beq_else.21288:
	la	tmp, l.14333
	flw	f2, 0(tmp)	! block 57
	fless	t0, f2, f15	! block 57
	li	t1, 0	! block 57
	bne	t0, t1, beq_else.21294
	fmv	f0, f15	! block 64
	jal	zero, beq_cont.21295
beq_else.21294:
	fsub	f0, f15, f2	! block 65
	fless	t0, f1, f0	! block 65
	li	t1, 0	! block 65
	bne	t0, t1, beq_else.21296
	fadd	f0, f2, f0	! block 66
	subi	sp, sp, 24	! block 66
	sw	ra, 0(sp)	! block 66
	jal	ra, normalize.2484	! block 66
	lw	ra, 0(sp)	! block 66
	addi	sp, sp, 24	! block 66
	jal	zero, beq_cont.21297
beq_else.21296:
	fless	t0, f2, f0	! block 67
	li	t1, 0	! block 67
	bne	t0, t1, beq_else.21298
	jal	zero, beq_cont.21299
beq_else.21298:
	fsub	f0, f0, f2	! block 69
	subi	sp, sp, 24	! block 69
	sw	ra, 0(sp)	! block 69
	jal	ra, normalize.2484	! block 69
	lw	ra, 0(sp)	! block 69
	addi	sp, sp, 24	! block 69
beq_cont.21299:
beq_cont.21297:
beq_cont.21295:
beq_cont.21289:
	fless	t0, f0, f14	! block 73
	li	t1, 0	! block 73
	bne	t0, t1, beq_else.21300
	fsub	f0, f0, f14	! block 74
	la	tmp, l.14403
	flw	f1, 0(tmp)	! block 74
	fless	t0, f0, f1	! block 74
	li	t1, 0	! block 74
	bne	t0, t1, beq_else.21302
	fsub	f0, f14, f0	! block 76
	subi	sp, sp, 24	! block 76
	sw	ra, 0(sp)	! block 76
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 76
	lw	ra, 0(sp)	! block 76
	addi	sp, sp, 24	! block 76
	jal	zero, beq_cont.21303
beq_else.21302:
	subi	sp, sp, 24	! block 77
	sw	ra, 0(sp)	! block 77
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 77
	lw	ra, 0(sp)	! block 77
	addi	sp, sp, 24	! block 77
beq_cont.21303:
	fneg	f0, f0	! block 78
	jal	zero, beq_cont.21301
beq_else.21300:
	la	tmp, l.14403
	flw	f1, 0(tmp)	! block 75
	fless	t0, f0, f1	! block 75
	li	t1, 0	! block 75
	bne	t0, t1, beq_else.21304
	fsub	f0, f14, f0	! block 79
	subi	sp, sp, 24	! block 79
	sw	ra, 0(sp)	! block 79
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 79
	lw	ra, 0(sp)	! block 79
	addi	sp, sp, 24	! block 79
	jal	zero, beq_cont.21305
beq_else.21304:
	subi	sp, sp, 24	! block 80
	sw	ra, 0(sp)	! block 80
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 80
	lw	ra, 0(sp)	! block 80
	addi	sp, sp, 24	! block 80
beq_cont.21305:
beq_cont.21301:
	fmul	f0, f13, f0	! block 82
	fsw	f0, 0(s1)	! block 82
	la	tmp, l.14330
	flw	f1, 0(tmp)	! block 82
	fless	t0, f1, f15	! block 82
	li	t1, 0	! block 82
	bne	t0, t1, beq_else.21306
	la	tmp, l.14333
	flw	f2, 0(tmp)	! block 83
	fadd	f0, f2, f15	! block 83
	fless	t0, f1, f0	! block 83
	li	t1, 0	! block 83
	bne	t0, t1, beq_else.21308
	fadd	f0, f2, f0	! block 85
	subi	sp, sp, 24	! block 85
	sw	ra, 0(sp)	! block 85
	jal	ra, normalize.2484	! block 85
	lw	ra, 0(sp)	! block 85
	addi	sp, sp, 24	! block 85
	jal	zero, beq_cont.21309
beq_else.21308:
	fless	t0, f2, f0	! block 86
	li	t1, 0	! block 86
	bne	t0, t1, beq_else.21310
	jal	zero, beq_cont.21311
beq_else.21310:
	fsub	f0, f0, f2	! block 88
	subi	sp, sp, 24	! block 88
	sw	ra, 0(sp)	! block 88
	jal	ra, normalize.2484	! block 88
	lw	ra, 0(sp)	! block 88
	addi	sp, sp, 24	! block 88
beq_cont.21311:
beq_cont.21309:
	jal	zero, beq_cont.21307
beq_else.21306:
	la	tmp, l.14333
	flw	f2, 0(tmp)	! block 84
	fless	t0, f2, f15	! block 84
	li	t1, 0	! block 84
	bne	t0, t1, beq_else.21312
	fmv	f0, f15	! block 91
	jal	zero, beq_cont.21313
beq_else.21312:
	fsub	f0, f15, f2	! block 92
	fless	t0, f1, f0	! block 92
	li	t1, 0	! block 92
	bne	t0, t1, beq_else.21314
	fadd	f0, f2, f0	! block 93
	subi	sp, sp, 24	! block 93
	sw	ra, 0(sp)	! block 93
	jal	ra, normalize.2484	! block 93
	lw	ra, 0(sp)	! block 93
	addi	sp, sp, 24	! block 93
	jal	zero, beq_cont.21315
beq_else.21314:
	fless	t0, f2, f0	! block 94
	li	t1, 0	! block 94
	bne	t0, t1, beq_else.21316
	jal	zero, beq_cont.21317
beq_else.21316:
	fsub	f0, f0, f2	! block 96
	subi	sp, sp, 24	! block 96
	sw	ra, 0(sp)	! block 96
	jal	ra, normalize.2484	! block 96
	lw	ra, 0(sp)	! block 96
	addi	sp, sp, 24	! block 96
beq_cont.21317:
beq_cont.21315:
beq_cont.21313:
beq_cont.21307:
	fless	t0, f0, f14	! block 100
	li	t1, 0	! block 100
	bne	t0, t1, beq_else.21318
	fsub	f0, f0, f14	! block 101
	la	tmp, l.14403
	flw	f1, 0(tmp)	! block 101
	fless	t0, f0, f1	! block 101
	li	t1, 0	! block 101
	bne	t0, t1, beq_else.21320
	fsub	f0, f14, f0	! block 103
	subi	sp, sp, 24	! block 103
	sw	ra, 0(sp)	! block 103
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 103
	lw	ra, 0(sp)	! block 103
	addi	sp, sp, 24	! block 103
	fneg	f0, f0	! block 103
	jal	zero, beq_cont.21321
beq_else.21320:
	subi	sp, sp, 24	! block 104
	sw	ra, 0(sp)	! block 104
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 104
	lw	ra, 0(sp)	! block 104
	addi	sp, sp, 24	! block 104
beq_cont.21321:
	fneg	f0, f0	! block 105
	jal	zero, beq_cont.21319
beq_else.21318:
	la	tmp, l.14403
	flw	f1, 0(tmp)	! block 102
	fless	t0, f0, f1	! block 102
	li	t1, 0	! block 102
	bne	t0, t1, beq_else.21322
	fsub	f0, f14, f0	! block 106
	subi	sp, sp, 24	! block 106
	sw	ra, 0(sp)	! block 106
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 106
	lw	ra, 0(sp)	! block 106
	addi	sp, sp, 24	! block 106
	fneg	f0, f0	! block 106
	jal	zero, beq_cont.21323
beq_else.21322:
	subi	sp, sp, 24	! block 107
	sw	ra, 0(sp)	! block 107
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 107
	lw	ra, 0(sp)	! block 107
	addi	sp, sp, 24	! block 107
beq_cont.21323:
beq_cont.21319:
	fmul	f0, f13, f0	! block 109
	fsw	f0, 8(s1)	! block 109
	read_float	f0	! block 109
	fsw	f0, 0(s2)	! block 109
	flw	f13, -12(sp)	! block 109
	flw	f14, -8(sp)	! block 109
	flw	f15, -4(sp)	! block 109
	lw	s1, -20(sp)	! block 109
	lw	s2, -16(sp)	! block 109
	ret
rotate_quadratic_matrix.2661:
	fsw	f15, -4(sp)	! block 1
	fsw	f14, -8(sp)	! block 1
	fsw	f13, -12(sp)	! block 1
	fsw	f12, -16(sp)	! block 1
	fsw	f11, -20(sp)	! block 1
	fsw	f10, -24(sp)	! block 1
	fsw	f9, -28(sp)	! block 1
	sw	s2, -32(sp)	! block 1
	sw	s1, -36(sp)	! block 1
	mv	s2, t1	! block 1
	mv	s1, t0	! block 1
	flw	f14, 8(t6)	! block 1
	flw	f0, 0(s2)	! block 1
	la	tmp, l.14330
	flw	f1, 0(tmp)	! block 1
	fless	t0, f1, f0	! block 1
	li	t1, 0	! block 1
	bne	t0, t1, beq_else.21324
	la	tmp, l.14333
	flw	f2, 0(tmp)	! block 2
	fadd	f0, f0, f2	! block 2
	fless	t0, f1, f0	! block 2
	li	t1, 0	! block 2
	bne	t0, t1, beq_else.21326
	fadd	f0, f2, f0	! block 4
	subi	sp, sp, 40	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, normalize.2484	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 40	! block 4
	jal	zero, beq_cont.21327
beq_else.21326:
	fless	t0, f2, f0	! block 5
	li	t1, 0	! block 5
	bne	t0, t1, beq_else.21328
	jal	zero, beq_cont.21329
beq_else.21328:
	fsub	f0, f0, f2	! block 7
	subi	sp, sp, 40	! block 7
	sw	ra, 0(sp)	! block 7
	jal	ra, normalize.2484	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 40	! block 7
beq_cont.21329:
beq_cont.21327:
	jal	zero, beq_cont.21325
beq_else.21324:
	la	tmp, l.14333
	flw	f2, 0(tmp)	! block 3
	fless	t0, f2, f0	! block 3
	li	t1, 0	! block 3
	bne	t0, t1, beq_else.21330
	jal	zero, beq_cont.21331
beq_else.21330:
	fsub	f0, f0, f2	! block 11
	fless	t0, f1, f0	! block 11
	li	t1, 0	! block 11
	bne	t0, t1, beq_else.21332
	fadd	f0, f2, f0	! block 12
	subi	sp, sp, 40	! block 12
	sw	ra, 0(sp)	! block 12
	jal	ra, normalize.2484	! block 12
	lw	ra, 0(sp)	! block 12
	addi	sp, sp, 40	! block 12
	jal	zero, beq_cont.21333
beq_else.21332:
	fless	t0, f2, f0	! block 13
	li	t1, 0	! block 13
	bne	t0, t1, beq_else.21334
	jal	zero, beq_cont.21335
beq_else.21334:
	fsub	f0, f0, f2	! block 15
	subi	sp, sp, 40	! block 15
	sw	ra, 0(sp)	! block 15
	jal	ra, normalize.2484	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 40	! block 15
beq_cont.21335:
beq_cont.21333:
beq_cont.21331:
beq_cont.21325:
	fless	t0, f0, f14	! block 19
	li	t1, 0	! block 19
	bne	t0, t1, beq_else.21336
	fsub	f0, f0, f14	! block 20
	la	tmp, l.14403
	flw	f1, 0(tmp)	! block 20
	fless	t0, f0, f1	! block 20
	li	t1, 0	! block 20
	bne	t0, t1, beq_else.21338
	fsub	f0, f14, f0	! block 22
	subi	sp, sp, 40	! block 22
	sw	ra, 0(sp)	! block 22
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 22
	lw	ra, 0(sp)	! block 22
	addi	sp, sp, 40	! block 22
	fneg	f0, f0	! block 22
	jal	zero, beq_cont.21339
beq_else.21338:
	subi	sp, sp, 40	! block 23
	sw	ra, 0(sp)	! block 23
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 23
	lw	ra, 0(sp)	! block 23
	addi	sp, sp, 40	! block 23
beq_cont.21339:
	fneg	f9, f0	! block 24
	jal	zero, beq_cont.21337
beq_else.21336:
	la	tmp, l.14403
	flw	f1, 0(tmp)	! block 21
	fless	t0, f0, f1	! block 21
	li	t1, 0	! block 21
	bne	t0, t1, beq_else.21340
	fsub	f0, f14, f0	! block 25
	subi	sp, sp, 40	! block 25
	sw	ra, 0(sp)	! block 25
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 25
	lw	ra, 0(sp)	! block 25
	addi	sp, sp, 40	! block 25
	fneg	f9, f0	! block 25
	jal	zero, beq_cont.21341
beq_else.21340:
	subi	sp, sp, 40	! block 26
	sw	ra, 0(sp)	! block 26
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 26
	lw	ra, 0(sp)	! block 26
	addi	sp, sp, 40	! block 26
	fmv	f9, f0	! block 26
beq_cont.21341:
beq_cont.21337:
	flw	f0, 0(s2)	! block 28
	la	tmp, l.14330
	flw	f1, 0(tmp)	! block 28
	fless	t0, f1, f0	! block 28
	li	t1, 0	! block 28
	bne	t0, t1, beq_else.21342
	la	tmp, l.14333
	flw	f2, 0(tmp)	! block 29
	fadd	f0, f0, f2	! block 29
	fless	t0, f1, f0	! block 29
	li	t1, 0	! block 29
	bne	t0, t1, beq_else.21344
	fadd	f0, f2, f0	! block 31
	subi	sp, sp, 40	! block 31
	sw	ra, 0(sp)	! block 31
	jal	ra, normalize.2484	! block 31
	lw	ra, 0(sp)	! block 31
	addi	sp, sp, 40	! block 31
	jal	zero, beq_cont.21345
beq_else.21344:
	fless	t0, f2, f0	! block 32
	li	t1, 0	! block 32
	bne	t0, t1, beq_else.21346
	jal	zero, beq_cont.21347
beq_else.21346:
	fsub	f0, f0, f2	! block 34
	subi	sp, sp, 40	! block 34
	sw	ra, 0(sp)	! block 34
	jal	ra, normalize.2484	! block 34
	lw	ra, 0(sp)	! block 34
	addi	sp, sp, 40	! block 34
beq_cont.21347:
beq_cont.21345:
	jal	zero, beq_cont.21343
beq_else.21342:
	la	tmp, l.14333
	flw	f2, 0(tmp)	! block 30
	fless	t0, f2, f0	! block 30
	li	t1, 0	! block 30
	bne	t0, t1, beq_else.21348
	jal	zero, beq_cont.21349
beq_else.21348:
	fsub	f0, f0, f2	! block 38
	fless	t0, f1, f0	! block 38
	li	t1, 0	! block 38
	bne	t0, t1, beq_else.21350
	fadd	f0, f2, f0	! block 39
	subi	sp, sp, 40	! block 39
	sw	ra, 0(sp)	! block 39
	jal	ra, normalize.2484	! block 39
	lw	ra, 0(sp)	! block 39
	addi	sp, sp, 40	! block 39
	jal	zero, beq_cont.21351
beq_else.21350:
	fless	t0, f2, f0	! block 40
	li	t1, 0	! block 40
	bne	t0, t1, beq_else.21352
	jal	zero, beq_cont.21353
beq_else.21352:
	fsub	f0, f0, f2	! block 42
	subi	sp, sp, 40	! block 42
	sw	ra, 0(sp)	! block 42
	jal	ra, normalize.2484	! block 42
	lw	ra, 0(sp)	! block 42
	addi	sp, sp, 40	! block 42
beq_cont.21353:
beq_cont.21351:
beq_cont.21349:
beq_cont.21343:
	fless	t0, f0, f14	! block 46
	li	t1, 0	! block 46
	bne	t0, t1, beq_else.21354
	fsub	f0, f0, f14	! block 47
	la	tmp, l.14403
	flw	f1, 0(tmp)	! block 47
	fless	t0, f0, f1	! block 47
	li	t1, 0	! block 47
	bne	t0, t1, beq_else.21356
	fsub	f0, f14, f0	! block 49
	subi	sp, sp, 40	! block 49
	sw	ra, 0(sp)	! block 49
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 49
	lw	ra, 0(sp)	! block 49
	addi	sp, sp, 40	! block 49
	jal	zero, beq_cont.21357
beq_else.21356:
	subi	sp, sp, 40	! block 50
	sw	ra, 0(sp)	! block 50
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 50
	lw	ra, 0(sp)	! block 50
	addi	sp, sp, 40	! block 50
beq_cont.21357:
	fneg	f12, f0	! block 51
	jal	zero, beq_cont.21355
beq_else.21354:
	la	tmp, l.14403
	flw	f1, 0(tmp)	! block 48
	fless	t0, f0, f1	! block 48
	li	t1, 0	! block 48
	bne	t0, t1, beq_else.21358
	fsub	f0, f14, f0	! block 52
	subi	sp, sp, 40	! block 52
	sw	ra, 0(sp)	! block 52
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 52
	lw	ra, 0(sp)	! block 52
	addi	sp, sp, 40	! block 52
	fmv	f12, f0	! block 52
	jal	zero, beq_cont.21359
beq_else.21358:
	subi	sp, sp, 40	! block 53
	sw	ra, 0(sp)	! block 53
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 53
	lw	ra, 0(sp)	! block 53
	addi	sp, sp, 40	! block 53
	fmv	f12, f0	! block 53
beq_cont.21359:
beq_cont.21355:
	flw	f0, 4(s2)	! block 55
	la	tmp, l.14330
	flw	f1, 0(tmp)	! block 55
	fless	t0, f1, f0	! block 55
	li	t1, 0	! block 55
	bne	t0, t1, beq_else.21360
	la	tmp, l.14333
	flw	f2, 0(tmp)	! block 56
	fadd	f0, f0, f2	! block 56
	fless	t0, f1, f0	! block 56
	li	t1, 0	! block 56
	bne	t0, t1, beq_else.21362
	fadd	f0, f2, f0	! block 58
	subi	sp, sp, 40	! block 58
	sw	ra, 0(sp)	! block 58
	jal	ra, normalize.2484	! block 58
	lw	ra, 0(sp)	! block 58
	addi	sp, sp, 40	! block 58
	jal	zero, beq_cont.21363
beq_else.21362:
	fless	t0, f2, f0	! block 59
	li	t1, 0	! block 59
	bne	t0, t1, beq_else.21364
	jal	zero, beq_cont.21365
beq_else.21364:
	fsub	f0, f0, f2	! block 61
	subi	sp, sp, 40	! block 61
	sw	ra, 0(sp)	! block 61
	jal	ra, normalize.2484	! block 61
	lw	ra, 0(sp)	! block 61
	addi	sp, sp, 40	! block 61
beq_cont.21365:
beq_cont.21363:
	jal	zero, beq_cont.21361
beq_else.21360:
	la	tmp, l.14333
	flw	f2, 0(tmp)	! block 57
	fless	t0, f2, f0	! block 57
	li	t1, 0	! block 57
	bne	t0, t1, beq_else.21366
	jal	zero, beq_cont.21367
beq_else.21366:
	fsub	f0, f0, f2	! block 65
	fless	t0, f1, f0	! block 65
	li	t1, 0	! block 65
	bne	t0, t1, beq_else.21368
	fadd	f0, f2, f0	! block 66
	subi	sp, sp, 40	! block 66
	sw	ra, 0(sp)	! block 66
	jal	ra, normalize.2484	! block 66
	lw	ra, 0(sp)	! block 66
	addi	sp, sp, 40	! block 66
	jal	zero, beq_cont.21369
beq_else.21368:
	fless	t0, f2, f0	! block 67
	li	t1, 0	! block 67
	bne	t0, t1, beq_else.21370
	jal	zero, beq_cont.21371
beq_else.21370:
	fsub	f0, f0, f2	! block 69
	subi	sp, sp, 40	! block 69
	sw	ra, 0(sp)	! block 69
	jal	ra, normalize.2484	! block 69
	lw	ra, 0(sp)	! block 69
	addi	sp, sp, 40	! block 69
beq_cont.21371:
beq_cont.21369:
beq_cont.21367:
beq_cont.21361:
	fless	t0, f0, f14	! block 73
	li	t1, 0	! block 73
	bne	t0, t1, beq_else.21372
	fsub	f0, f0, f14	! block 74
	la	tmp, l.14403
	flw	f1, 0(tmp)	! block 74
	fless	t0, f0, f1	! block 74
	li	t1, 0	! block 74
	bne	t0, t1, beq_else.21374
	fsub	f0, f14, f0	! block 76
	subi	sp, sp, 40	! block 76
	sw	ra, 0(sp)	! block 76
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 76
	lw	ra, 0(sp)	! block 76
	addi	sp, sp, 40	! block 76
	fneg	f0, f0	! block 76
	jal	zero, beq_cont.21375
beq_else.21374:
	subi	sp, sp, 40	! block 77
	sw	ra, 0(sp)	! block 77
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 77
	lw	ra, 0(sp)	! block 77
	addi	sp, sp, 40	! block 77
beq_cont.21375:
	fneg	f10, f0	! block 78
	jal	zero, beq_cont.21373
beq_else.21372:
	la	tmp, l.14403
	flw	f1, 0(tmp)	! block 75
	fless	t0, f0, f1	! block 75
	li	t1, 0	! block 75
	bne	t0, t1, beq_else.21376
	fsub	f0, f14, f0	! block 79
	subi	sp, sp, 40	! block 79
	sw	ra, 0(sp)	! block 79
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 79
	lw	ra, 0(sp)	! block 79
	addi	sp, sp, 40	! block 79
	fneg	f10, f0	! block 79
	jal	zero, beq_cont.21377
beq_else.21376:
	subi	sp, sp, 40	! block 80
	sw	ra, 0(sp)	! block 80
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 80
	lw	ra, 0(sp)	! block 80
	addi	sp, sp, 40	! block 80
	fmv	f10, f0	! block 80
beq_cont.21377:
beq_cont.21373:
	flw	f0, 4(s2)	! block 82
	la	tmp, l.14330
	flw	f1, 0(tmp)	! block 82
	fless	t0, f1, f0	! block 82
	li	t1, 0	! block 82
	bne	t0, t1, beq_else.21378
	la	tmp, l.14333
	flw	f2, 0(tmp)	! block 83
	fadd	f0, f0, f2	! block 83
	fless	t0, f1, f0	! block 83
	li	t1, 0	! block 83
	bne	t0, t1, beq_else.21380
	fadd	f0, f2, f0	! block 85
	subi	sp, sp, 40	! block 85
	sw	ra, 0(sp)	! block 85
	jal	ra, normalize.2484	! block 85
	lw	ra, 0(sp)	! block 85
	addi	sp, sp, 40	! block 85
	jal	zero, beq_cont.21381
beq_else.21380:
	fless	t0, f2, f0	! block 86
	li	t1, 0	! block 86
	bne	t0, t1, beq_else.21382
	jal	zero, beq_cont.21383
beq_else.21382:
	fsub	f0, f0, f2	! block 88
	subi	sp, sp, 40	! block 88
	sw	ra, 0(sp)	! block 88
	jal	ra, normalize.2484	! block 88
	lw	ra, 0(sp)	! block 88
	addi	sp, sp, 40	! block 88
beq_cont.21383:
beq_cont.21381:
	jal	zero, beq_cont.21379
beq_else.21378:
	la	tmp, l.14333
	flw	f2, 0(tmp)	! block 84
	fless	t0, f2, f0	! block 84
	li	t1, 0	! block 84
	bne	t0, t1, beq_else.21384
	jal	zero, beq_cont.21385
beq_else.21384:
	fsub	f0, f0, f2	! block 92
	fless	t0, f1, f0	! block 92
	li	t1, 0	! block 92
	bne	t0, t1, beq_else.21386
	fadd	f0, f2, f0	! block 93
	subi	sp, sp, 40	! block 93
	sw	ra, 0(sp)	! block 93
	jal	ra, normalize.2484	! block 93
	lw	ra, 0(sp)	! block 93
	addi	sp, sp, 40	! block 93
	jal	zero, beq_cont.21387
beq_else.21386:
	fless	t0, f2, f0	! block 94
	li	t1, 0	! block 94
	bne	t0, t1, beq_else.21388
	jal	zero, beq_cont.21389
beq_else.21388:
	fsub	f0, f0, f2	! block 96
	subi	sp, sp, 40	! block 96
	sw	ra, 0(sp)	! block 96
	jal	ra, normalize.2484	! block 96
	lw	ra, 0(sp)	! block 96
	addi	sp, sp, 40	! block 96
beq_cont.21389:
beq_cont.21387:
beq_cont.21385:
beq_cont.21379:
	fless	t0, f0, f14	! block 100
	li	t1, 0	! block 100
	bne	t0, t1, beq_else.21390
	fsub	f0, f0, f14	! block 101
	la	tmp, l.14403
	flw	f1, 0(tmp)	! block 101
	fless	t0, f0, f1	! block 101
	li	t1, 0	! block 101
	bne	t0, t1, beq_else.21392
	fsub	f0, f14, f0	! block 103
	subi	sp, sp, 40	! block 103
	sw	ra, 0(sp)	! block 103
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 103
	lw	ra, 0(sp)	! block 103
	addi	sp, sp, 40	! block 103
	jal	zero, beq_cont.21393
beq_else.21392:
	subi	sp, sp, 40	! block 104
	sw	ra, 0(sp)	! block 104
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 104
	lw	ra, 0(sp)	! block 104
	addi	sp, sp, 40	! block 104
beq_cont.21393:
	fneg	f13, f0	! block 105
	jal	zero, beq_cont.21391
beq_else.21390:
	la	tmp, l.14403
	flw	f1, 0(tmp)	! block 102
	fless	t0, f0, f1	! block 102
	li	t1, 0	! block 102
	bne	t0, t1, beq_else.21394
	fsub	f0, f14, f0	! block 106
	subi	sp, sp, 40	! block 106
	sw	ra, 0(sp)	! block 106
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 106
	lw	ra, 0(sp)	! block 106
	addi	sp, sp, 40	! block 106
	fmv	f13, f0	! block 106
	jal	zero, beq_cont.21395
beq_else.21394:
	subi	sp, sp, 40	! block 107
	sw	ra, 0(sp)	! block 107
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 107
	lw	ra, 0(sp)	! block 107
	addi	sp, sp, 40	! block 107
	fmv	f13, f0	! block 107
beq_cont.21395:
beq_cont.21391:
	flw	f0, 8(s2)	! block 109
	la	tmp, l.14330
	flw	f1, 0(tmp)	! block 109
	fless	t0, f1, f0	! block 109
	li	t1, 0	! block 109
	bne	t0, t1, beq_else.21396
	la	tmp, l.14333
	flw	f2, 0(tmp)	! block 110
	fadd	f0, f0, f2	! block 110
	fless	t0, f1, f0	! block 110
	li	t1, 0	! block 110
	bne	t0, t1, beq_else.21398
	fadd	f0, f2, f0	! block 112
	subi	sp, sp, 40	! block 112
	sw	ra, 0(sp)	! block 112
	jal	ra, normalize.2484	! block 112
	lw	ra, 0(sp)	! block 112
	addi	sp, sp, 40	! block 112
	jal	zero, beq_cont.21399
beq_else.21398:
	fless	t0, f2, f0	! block 113
	li	t1, 0	! block 113
	bne	t0, t1, beq_else.21400
	jal	zero, beq_cont.21401
beq_else.21400:
	fsub	f0, f0, f2	! block 115
	subi	sp, sp, 40	! block 115
	sw	ra, 0(sp)	! block 115
	jal	ra, normalize.2484	! block 115
	lw	ra, 0(sp)	! block 115
	addi	sp, sp, 40	! block 115
beq_cont.21401:
beq_cont.21399:
	jal	zero, beq_cont.21397
beq_else.21396:
	la	tmp, l.14333
	flw	f2, 0(tmp)	! block 111
	fless	t0, f2, f0	! block 111
	li	t1, 0	! block 111
	bne	t0, t1, beq_else.21402
	jal	zero, beq_cont.21403
beq_else.21402:
	fsub	f0, f0, f2	! block 119
	fless	t0, f1, f0	! block 119
	li	t1, 0	! block 119
	bne	t0, t1, beq_else.21404
	fadd	f0, f2, f0	! block 120
	subi	sp, sp, 40	! block 120
	sw	ra, 0(sp)	! block 120
	jal	ra, normalize.2484	! block 120
	lw	ra, 0(sp)	! block 120
	addi	sp, sp, 40	! block 120
	jal	zero, beq_cont.21405
beq_else.21404:
	fless	t0, f2, f0	! block 121
	li	t1, 0	! block 121
	bne	t0, t1, beq_else.21406
	jal	zero, beq_cont.21407
beq_else.21406:
	fsub	f0, f0, f2	! block 123
	subi	sp, sp, 40	! block 123
	sw	ra, 0(sp)	! block 123
	jal	ra, normalize.2484	! block 123
	lw	ra, 0(sp)	! block 123
	addi	sp, sp, 40	! block 123
beq_cont.21407:
beq_cont.21405:
beq_cont.21403:
beq_cont.21397:
	fless	t0, f0, f14	! block 127
	li	t1, 0	! block 127
	bne	t0, t1, beq_else.21408
	fsub	f0, f0, f14	! block 128
	la	tmp, l.14403
	flw	f1, 0(tmp)	! block 128
	fless	t0, f0, f1	! block 128
	li	t1, 0	! block 128
	bne	t0, t1, beq_else.21410
	fsub	f0, f14, f0	! block 130
	subi	sp, sp, 40	! block 130
	sw	ra, 0(sp)	! block 130
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 130
	lw	ra, 0(sp)	! block 130
	addi	sp, sp, 40	! block 130
	fneg	f0, f0	! block 130
	jal	zero, beq_cont.21411
beq_else.21410:
	subi	sp, sp, 40	! block 131
	sw	ra, 0(sp)	! block 131
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 131
	lw	ra, 0(sp)	! block 131
	addi	sp, sp, 40	! block 131
beq_cont.21411:
	fneg	f11, f0	! block 132
	jal	zero, beq_cont.21409
beq_else.21408:
	la	tmp, l.14403
	flw	f1, 0(tmp)	! block 129
	fless	t0, f0, f1	! block 129
	li	t1, 0	! block 129
	bne	t0, t1, beq_else.21412
	fsub	f0, f14, f0	! block 133
	subi	sp, sp, 40	! block 133
	sw	ra, 0(sp)	! block 133
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 133
	lw	ra, 0(sp)	! block 133
	addi	sp, sp, 40	! block 133
	fneg	f11, f0	! block 133
	jal	zero, beq_cont.21413
beq_else.21412:
	subi	sp, sp, 40	! block 134
	sw	ra, 0(sp)	! block 134
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 134
	lw	ra, 0(sp)	! block 134
	addi	sp, sp, 40	! block 134
	fmv	f11, f0	! block 134
beq_cont.21413:
beq_cont.21409:
	flw	f0, 8(s2)	! block 136
	la	tmp, l.14330
	flw	f1, 0(tmp)	! block 136
	fless	t0, f1, f0	! block 136
	li	t1, 0	! block 136
	bne	t0, t1, beq_else.21414
	la	tmp, l.14333
	flw	f2, 0(tmp)	! block 137
	fadd	f0, f0, f2	! block 137
	fless	t0, f1, f0	! block 137
	li	t1, 0	! block 137
	bne	t0, t1, beq_else.21416
	fadd	f0, f2, f0	! block 139
	subi	sp, sp, 40	! block 139
	sw	ra, 0(sp)	! block 139
	jal	ra, normalize.2484	! block 139
	lw	ra, 0(sp)	! block 139
	addi	sp, sp, 40	! block 139
	jal	zero, beq_cont.21417
beq_else.21416:
	fless	t0, f2, f0	! block 140
	li	t1, 0	! block 140
	bne	t0, t1, beq_else.21418
	jal	zero, beq_cont.21419
beq_else.21418:
	fsub	f0, f0, f2	! block 142
	subi	sp, sp, 40	! block 142
	sw	ra, 0(sp)	! block 142
	jal	ra, normalize.2484	! block 142
	lw	ra, 0(sp)	! block 142
	addi	sp, sp, 40	! block 142
beq_cont.21419:
beq_cont.21417:
	jal	zero, beq_cont.21415
beq_else.21414:
	la	tmp, l.14333
	flw	f2, 0(tmp)	! block 138
	fless	t0, f2, f0	! block 138
	li	t1, 0	! block 138
	bne	t0, t1, beq_else.21420
	jal	zero, beq_cont.21421
beq_else.21420:
	fsub	f0, f0, f2	! block 146
	fless	t0, f1, f0	! block 146
	li	t1, 0	! block 146
	bne	t0, t1, beq_else.21422
	fadd	f0, f2, f0	! block 147
	subi	sp, sp, 40	! block 147
	sw	ra, 0(sp)	! block 147
	jal	ra, normalize.2484	! block 147
	lw	ra, 0(sp)	! block 147
	addi	sp, sp, 40	! block 147
	jal	zero, beq_cont.21423
beq_else.21422:
	fless	t0, f2, f0	! block 148
	li	t1, 0	! block 148
	bne	t0, t1, beq_else.21424
	jal	zero, beq_cont.21425
beq_else.21424:
	fsub	f0, f0, f2	! block 150
	subi	sp, sp, 40	! block 150
	sw	ra, 0(sp)	! block 150
	jal	ra, normalize.2484	! block 150
	lw	ra, 0(sp)	! block 150
	addi	sp, sp, 40	! block 150
beq_cont.21425:
beq_cont.21423:
beq_cont.21421:
beq_cont.21415:
	fless	t0, f0, f14	! block 154
	li	t1, 0	! block 154
	bne	t0, t1, beq_else.21426
	fsub	f0, f0, f14	! block 155
	la	tmp, l.14403
	flw	f1, 0(tmp)	! block 155
	fless	t0, f0, f1	! block 155
	li	t1, 0	! block 155
	bne	t0, t1, beq_else.21428
	fsub	f0, f14, f0	! block 157
	subi	sp, sp, 40	! block 157
	sw	ra, 0(sp)	! block 157
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 157
	lw	ra, 0(sp)	! block 157
	addi	sp, sp, 40	! block 157
	jal	zero, beq_cont.21429
beq_else.21428:
	subi	sp, sp, 40	! block 158
	sw	ra, 0(sp)	! block 158
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 158
	lw	ra, 0(sp)	! block 158
	addi	sp, sp, 40	! block 158
beq_cont.21429:
	fneg	f0, f0	! block 159
	jal	zero, beq_cont.21427
beq_else.21426:
	la	tmp, l.14403
	flw	f1, 0(tmp)	! block 156
	fless	t0, f0, f1	! block 156
	li	t1, 0	! block 156
	bne	t0, t1, beq_else.21430
	fsub	f0, f14, f0	! block 160
	subi	sp, sp, 40	! block 160
	sw	ra, 0(sp)	! block 160
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 160
	lw	ra, 0(sp)	! block 160
	addi	sp, sp, 40	! block 160
	jal	zero, beq_cont.21431
beq_else.21430:
	subi	sp, sp, 40	! block 161
	sw	ra, 0(sp)	! block 161
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 161
	lw	ra, 0(sp)	! block 161
	addi	sp, sp, 40	! block 161
beq_cont.21431:
beq_cont.21427:
	fmul	f4, f10, f11	! block 163
	fmul	f5, f12, f13	! block 163
	fmul	f1, f5, f11	! block 163
	fmul	f2, f9, f0	! block 163
	fsub	f6, f1, f2	! block 163
	fmul	f7, f9, f13	! block 163
	fmul	f1, f7, f11	! block 163
	fmul	f2, f12, f0	! block 163
	fadd	f3, f1, f2	! block 163
	fmul	f14, f10, f0	! block 163
	fmul	f1, f5, f0	! block 163
	fmul	f2, f9, f11	! block 163
	fadd	f2, f1, f2	! block 163
	fmul	f0, f7, f0	! block 163
	fmul	f1, f11, f12	! block 163
	fsub	f11, f0, f1	! block 163
	fneg	f13, f13	! block 163
	fmul	f12, f10, f12	! block 163
	fmul	f10, f9, f10	! block 163
	flw	f5, 0(s1)	! block 163
	flw	f7, 4(s1)	! block 163
	flw	f9, 8(s1)	! block 163
	fsqr	f0, f4	! block 163
	fmul	f0, f0, f5	! block 163
	fsqr	f1, f14	! block 163
	fmul	f1, f1, f7	! block 163
	fadd	f0, f0, f1	! block 163
	fsqr	f1, f13	! block 163
	fmul	f1, f1, f9	! block 163
	fadd	f0, f0, f1	! block 163
	fsw	f0, 0(s1)	! block 163
	fsqr	f0, f6	! block 163
	fmul	f0, f0, f5	! block 163
	fsqr	f1, f2	! block 163
	fmul	f1, f1, f7	! block 163
	fadd	f0, f0, f1	! block 163
	fsqr	f1, f12	! block 163
	fmul	f1, f1, f9	! block 163
	fadd	f0, f0, f1	! block 163
	fsw	f0, 4(s1)	! block 163
	fsqr	f0, f3	! block 163
	fmul	f0, f0, f5	! block 163
	fsqr	f1, f11	! block 163
	fmul	f1, f1, f7	! block 163
	fadd	f0, f0, f1	! block 163
	fsqr	f1, f10	! block 163
	fmul	f1, f1, f9	! block 163
	fadd	f0, f0, f1	! block 163
	fsw	f0, 8(s1)	! block 163
	la	tmp, l.14405
	flw	f1, 0(tmp)	! block 163
	fmul	f0, f5, f6	! block 163
	fmul	f15, f0, f3	! block 163
	fmul	f0, f7, f2	! block 163
	fmul	f0, f0, f11	! block 163
	fadd	f15, f15, f0	! block 163
	fmul	f0, f9, f12	! block 163
	fmul	f0, f0, f10	! block 163
	fadd	f0, f15, f0	! block 163
	fmul	f0, f1, f0	! block 163
	fsw	f0, 0(s2)	! block 163
	la	tmp, l.14405
	flw	f1, 0(tmp)	! block 163
	fmul	f0, f5, f4	! block 163
	fmul	f0, f0, f3	! block 163
	fmul	f3, f7, f14	! block 163
	fmul	f3, f3, f11	! block 163
	fadd	f0, f0, f3	! block 163
	fmul	f3, f9, f13	! block 163
	fmul	f3, f3, f10	! block 163
	fadd	f0, f0, f3	! block 163
	fmul	f0, f1, f0	! block 163
	fsw	f0, 4(s2)	! block 163
	la	tmp, l.14405
	flw	f3, 0(tmp)	! block 163
	fmul	f0, f5, f4	! block 163
	fmul	f0, f0, f6	! block 163
	fmul	f1, f7, f14	! block 163
	fmul	f1, f1, f2	! block 163
	fadd	f0, f0, f1	! block 163
	fmul	f1, f9, f13	! block 163
	fmul	f1, f1, f12	! block 163
	fadd	f0, f0, f1	! block 163
	fmul	f0, f3, f0	! block 163
	fsw	f0, 8(s2)	! block 163
	flw	f9, -28(sp)	! block 163
	flw	f10, -24(sp)	! block 163
	flw	f11, -20(sp)	! block 163
	flw	f12, -16(sp)	! block 163
	flw	f13, -12(sp)	! block 163
	flw	f14, -8(sp)	! block 163
	flw	f15, -4(sp)	! block 163
	lw	s1, -36(sp)	! block 163
	lw	s2, -32(sp)	! block 163
	ret
read_nth_object.2664:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
	sw	t0, -16(sp)	! block 1
	lw	t0, 8(t6)	! block 1
	sw	t0, -20(sp)	! block 1
	lw	t0, 4(t6)	! block 1
	sw	t0, -24(sp)	! block 1
	read_int	t0	! block 1
	sw	t0, -28(sp)	! block 1
	li	t1, -1	! block 1
	lw	t0, -28(sp)	! block 1
	bne	t0, t1, beq_else.21432
	li	t0, 0	! block 2
	lw	s0, -12(sp)	! block 2
	lw	s1, -8(sp)	! block 2
	lw	s2, -4(sp)	! block 2
	ret
beq_else.21432:
	read_int	t0	! block 3
	sw	t0, -32(sp)	! block 3
	read_int	t0	! block 3
	sw	t0, -36(sp)	! block 3
	read_int	t0	! block 3
	sw	t0, -40(sp)	! block 3
	li	t0, 3	! block 3
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 48	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 48	! block 3
	mv	s0, t0	! block 3
	read_float	f0	! block 3
	fsw	f0, 0(s0)	! block 3
	read_float	f0	! block 3
	fsw	f0, 4(s0)	! block 3
	read_float	f0	! block 3
	fsw	f0, 8(s0)	! block 3
	li	t0, 3	! block 3
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 48	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 48	! block 3
	mv	s2, t0	! block 3
	read_float	f0	! block 3
	fsw	f0, 0(s2)	! block 3
	read_float	f0	! block 3
	fsw	f0, 4(s2)	! block 3
	read_float	f0	! block 3
	fsw	f0, 8(s2)	! block 3
	read_float	f0	! block 3
	fisneg	t0, f0	! block 3
	sw	t0, -44(sp)	! block 3
	li	t0, 2	! block 3
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 48	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 48	! block 3
	sw	t0, -48(sp)	! block 3
	read_float	f0	! block 3
	lw	t0, -48(sp)	! block 3
	fsw	f0, 0(t0)	! block 3
	read_float	f0	! block 3
	lw	t0, -48(sp)	! block 3
	fsw	f0, 4(t0)	! block 3
	li	t0, 3	! block 3
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 56	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 56	! block 3
	sw	t0, -52(sp)	! block 3
	read_float	f0	! block 3
	lw	t0, -52(sp)	! block 3
	fsw	f0, 0(t0)	! block 3
	read_float	f0	! block 3
	lw	t0, -52(sp)	! block 3
	fsw	f0, 4(t0)	! block 3
	read_float	f0	! block 3
	lw	t0, -52(sp)	! block 3
	fsw	f0, 8(t0)	! block 3
	li	t0, 3	! block 3
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 56	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 56	! block 3
	mv	s1, t0	! block 3
	li	t1, 0	! block 3
	lw	t0, -40(sp)	! block 3
	bne	t0, t1, beq_else.21433
	jal	zero, beq_cont.21434
beq_else.21433:
	read_float	f0	! block 5
	la	tmp, l.14500
	flw	f1, 0(tmp)	! block 5
	fmul	f0, f0, f1	! block 5
	fsw	f0, 0(s1)	! block 5
	read_float	f0	! block 5
	la	tmp, l.14500
	flw	f1, 0(tmp)	! block 5
	fmul	f0, f0, f1	! block 5
	fsw	f0, 4(s1)	! block 5
	read_float	f0	! block 5
	la	tmp, l.14500
	flw	f1, 0(tmp)	! block 5
	fmul	f0, f0, f1	! block 5
	fsw	f0, 8(s1)	! block 5
beq_cont.21434:
	li	t1, 2	! block 6
	lw	t0, -32(sp)	! block 6
	bne	t0, t1, beq_else.21435
	li	t0, 1	! block 7
	sw	t0, -56(sp)	! block 7
	jal	zero, beq_cont.21436
beq_else.21435:
	lw	t0, -44(sp)	! block 8
	sw	t0, -56(sp)	! block 8
beq_cont.21436:
	li	t0, 4	! block 9
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 9
	subi	sp, sp, 64	! block 9
	sw	ra, 0(sp)	! block 9
	jal	ra, min_caml_create_float_array	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 64	! block 9
	mv	t1, hp	! block 9
	addi	hp, hp, 48	! block 9
	sw	t0, 40(t1)	! block 9
	sw	s1, 36(t1)	! block 9
	lw	t0, -52(sp)	! block 9
	sw	t0, 32(t1)	! block 9
	lw	t0, -48(sp)	! block 9
	sw	t0, 28(t1)	! block 9
	lw	t0, -56(sp)	! block 9
	sw	t0, 24(t1)	! block 9
	sw	s2, 20(t1)	! block 9
	sw	s0, 16(t1)	! block 9
	lw	t0, -40(sp)	! block 9
	sw	t0, 12(t1)	! block 9
	lw	t0, -36(sp)	! block 9
	sw	t0, 8(t1)	! block 9
	lw	t0, -32(sp)	! block 9
	sw	t0, 4(t1)	! block 9
	lw	t0, -28(sp)	! block 9
	sw	t0, 0(t1)	! block 9
	lw	t0, -16(sp)	! block 9
	slli	t2, t0, 2	! block 9
	lw	t0, -24(sp)	! block 9
	add	t0, t0, t2	! block 9
	sw	t1, 0(t0)	! block 9
	li	t1, 3	! block 9
	lw	t0, -32(sp)	! block 9
	bne	t0, t1, beq_else.21437
	flw	f1, 0(s0)	! block 10
	fiszero	t0, f1	! block 10
	li	t1, 0	! block 10
	bne	t0, t1, beq_else.21439
	fiszero	t0, f1	! block 12
	li	t1, 0	! block 12
	bne	t0, t1, beq_else.21441
	fispos	t0, f1	! block 14
	li	t1, 0	! block 14
	bne	t0, t1, beq_else.21443
	la	tmp, l.14488
	flw	f0, 0(tmp)	! block 16
	jal	zero, beq_cont.21444
beq_else.21443:
	la	tmp, l.14404
	flw	f0, 0(tmp)	! block 17
beq_cont.21444:
	jal	zero, beq_cont.21442
beq_else.21441:
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 15
beq_cont.21442:
	fsqr	f1, f1	! block 19
	finv	f1, f1	! block 19
	fmul	f0, f0, f1	! block 19
	jal	zero, beq_cont.21440
beq_else.21439:
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 13
beq_cont.21440:
	fsw	f0, 0(s0)	! block 20
	flw	f1, 4(s0)	! block 20
	fiszero	t0, f1	! block 20
	li	t1, 0	! block 20
	bne	t0, t1, beq_else.21445
	fiszero	t0, f1	! block 21
	li	t1, 0	! block 21
	bne	t0, t1, beq_else.21447
	fispos	t0, f1	! block 23
	li	t1, 0	! block 23
	bne	t0, t1, beq_else.21449
	la	tmp, l.14488
	flw	f0, 0(tmp)	! block 25
	jal	zero, beq_cont.21450
beq_else.21449:
	la	tmp, l.14404
	flw	f0, 0(tmp)	! block 26
beq_cont.21450:
	jal	zero, beq_cont.21448
beq_else.21447:
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 24
beq_cont.21448:
	fsqr	f1, f1	! block 28
	finv	f1, f1	! block 28
	fmul	f0, f0, f1	! block 28
	jal	zero, beq_cont.21446
beq_else.21445:
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 22
beq_cont.21446:
	fsw	f0, 4(s0)	! block 29
	flw	f1, 8(s0)	! block 29
	fiszero	t0, f1	! block 29
	li	t1, 0	! block 29
	bne	t0, t1, beq_else.21451
	fiszero	t0, f1	! block 30
	li	t1, 0	! block 30
	bne	t0, t1, beq_else.21453
	fispos	t0, f1	! block 32
	li	t1, 0	! block 32
	bne	t0, t1, beq_else.21455
	la	tmp, l.14488
	flw	f0, 0(tmp)	! block 34
	jal	zero, beq_cont.21456
beq_else.21455:
	la	tmp, l.14404
	flw	f0, 0(tmp)	! block 35
beq_cont.21456:
	jal	zero, beq_cont.21454
beq_else.21453:
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 33
beq_cont.21454:
	fsqr	f1, f1	! block 37
	finv	f1, f1	! block 37
	fmul	f0, f0, f1	! block 37
	jal	zero, beq_cont.21452
beq_else.21451:
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 31
beq_cont.21452:
	fsw	f0, 8(s0)	! block 38
	jal	zero, beq_cont.21438
beq_else.21437:
	li	t1, 2	! block 11
	lw	t0, -32(sp)	! block 11
	bne	t0, t1, beq_else.21457
	lw	t0, -44(sp)	! block 39
	xori	t1, t0, 1	! block 39
	mv	t0, s0	! block 39
	subi	sp, sp, 64	! block 39
	sw	ra, 0(sp)	! block 39
	jal	ra, vecunit_sgn.2559	! block 39
	lw	ra, 0(sp)	! block 39
	addi	sp, sp, 64	! block 39
	jal	zero, beq_cont.21458
beq_else.21457:
beq_cont.21458:
beq_cont.21438:
	li	t1, 0	! block 42
	lw	t0, -40(sp)	! block 42
	bne	t0, t1, beq_else.21459
	jal	zero, beq_cont.21460
beq_else.21459:
	lw	t6, -20(sp)	! block 44
	mv	t0, s0	! block 44
	mv	t1, s1	! block 44
	subi	sp, sp, 64	! block 44
	sw	ra, 0(sp)	! block 44
	lw	tmp, 0(t6)	! block 44
	jalr	ra, tmp, 0	! block 44
	lw	ra, 0(sp)	! block 44
	addi	sp, sp, 64	! block 44
beq_cont.21460:
	li	t0, 1	! block 45
	lw	s0, -12(sp)	! block 45
	lw	s1, -8(sp)	! block 45
	lw	s2, -4(sp)	! block 45
	ret
read_object.2666:
	sw	t0, -4(sp)	! block 1
	sw	t6, -8(sp)	! block 1
	lw	t0, -8(sp)	! block 1
	lw	t0, 8(t0)	! block 1
	sw	t0, -12(sp)	! block 1
	lw	t0, -8(sp)	! block 1
	lw	t0, 4(t0)	! block 1
	sw	t0, -16(sp)	! block 1
	li	t1, 60	! block 1
	lw	t0, -4(sp)	! block 1
	blt	t0, t1, bge_else.21461
	ret
bge_else.21461:
	lw	t6, -12(sp)	! block 3
	lw	t0, -4(sp)	! block 3
	subi	sp, sp, 24	! block 3
	sw	ra, 0(sp)	! block 3
	lw	tmp, 0(t6)	! block 3
	jalr	ra, tmp, 0	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 24	! block 3
	li	t1, 0	! block 3
	bne	t0, t1, beq_else.21462
	lw	t0, -16(sp)	! block 4
	lw	t1, -4(sp)	! block 4
	sw	t1, 0(t0)	! block 4
	ret
beq_else.21462:
	lw	t0, -4(sp)	! block 5
	addi	t0, t0, 1	! block 5
	sw	t0, -20(sp)	! block 5
	li	t1, 60	! block 5
	lw	t0, -20(sp)	! block 5
	blt	t0, t1, bge_else.21463
	ret
bge_else.21463:
	lw	t6, -12(sp)	! block 7
	lw	t0, -20(sp)	! block 7
	subi	sp, sp, 24	! block 7
	sw	ra, 0(sp)	! block 7
	lw	tmp, 0(t6)	! block 7
	jalr	ra, tmp, 0	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 24	! block 7
	li	t1, 0	! block 7
	bne	t0, t1, beq_else.21464
	lw	t0, -16(sp)	! block 8
	lw	t1, -20(sp)	! block 8
	sw	t1, 0(t0)	! block 8
	ret
beq_else.21464:
	lw	t0, -20(sp)	! block 9
	addi	t0, t0, 1	! block 9
	sw	t0, -24(sp)	! block 9
	li	t1, 60	! block 9
	lw	t0, -24(sp)	! block 9
	blt	t0, t1, bge_else.21465
	ret
bge_else.21465:
	lw	t6, -12(sp)	! block 11
	lw	t0, -24(sp)	! block 11
	subi	sp, sp, 32	! block 11
	sw	ra, 0(sp)	! block 11
	lw	tmp, 0(t6)	! block 11
	jalr	ra, tmp, 0	! block 11
	lw	ra, 0(sp)	! block 11
	addi	sp, sp, 32	! block 11
	li	t1, 0	! block 11
	bne	t0, t1, beq_else.21466
	lw	t0, -16(sp)	! block 12
	lw	t1, -24(sp)	! block 12
	sw	t1, 0(t0)	! block 12
	ret
beq_else.21466:
	lw	t0, -24(sp)	! block 13
	addi	t0, t0, 1	! block 13
	sw	t0, -28(sp)	! block 13
	li	t1, 60	! block 13
	lw	t0, -28(sp)	! block 13
	blt	t0, t1, bge_else.21467
	ret
bge_else.21467:
	lw	t6, -12(sp)	! block 15
	lw	t0, -28(sp)	! block 15
	subi	sp, sp, 32	! block 15
	sw	ra, 0(sp)	! block 15
	lw	tmp, 0(t6)	! block 15
	jalr	ra, tmp, 0	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 32	! block 15
	li	t1, 0	! block 15
	bne	t0, t1, beq_else.21468
	lw	t0, -16(sp)	! block 16
	lw	t1, -28(sp)	! block 16
	sw	t1, 0(t0)	! block 16
	ret
beq_else.21468:
	lw	t0, -28(sp)	! block 17
	addi	t0, t0, 1	! block 17
	lw	t6, -8(sp)	! block 17
	lw	tmp, 0(t6)	! block 17
	jalr	zero, tmp, 0	! block 17
read_net_item.2670:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
	mv	s2, t0	! block 1
	read_int	t0	! block 1
	sw	t0, -16(sp)	! block 1
	li	t1, -1	! block 1
	lw	t0, -16(sp)	! block 1
	bne	t0, t1, beq_else.21469
	addi	t0, s2, 1	! block 2
	lw	s0, -12(sp)	! block 2
	lw	s1, -8(sp)	! block 2
	lw	s2, -4(sp)	! block 2
	jal	zero, min_caml_create_array	! block 2
beq_else.21469:
	addi	t0, s2, 1	! block 3
	sw	t0, -20(sp)	! block 3
	read_int	t0	! block 3
	sw	t0, -24(sp)	! block 3
	li	t1, -1	! block 3
	lw	t0, -24(sp)	! block 3
	bne	t0, t1, beq_else.21470
	lw	t0, -20(sp)	! block 4
	addi	t0, t0, 1	! block 4
	subi	sp, sp, 32	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, min_caml_create_array	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 32	! block 4
	jal	zero, beq_cont.21471
beq_else.21470:
	lw	t0, -20(sp)	! block 5
	addi	s1, t0, 1	! block 5
	read_int	t0	! block 5
	sw	t0, -28(sp)	! block 5
	li	t1, -1	! block 5
	lw	t0, -28(sp)	! block 5
	bne	t0, t1, beq_else.21472
	addi	t0, s1, 1	! block 6
	subi	sp, sp, 32	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, min_caml_create_array	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 32	! block 6
	jal	zero, beq_cont.21473
beq_else.21472:
	addi	s0, s1, 1	! block 7
	read_int	t0	! block 7
	sw	t0, -32(sp)	! block 7
	li	t1, -1	! block 7
	lw	t0, -32(sp)	! block 7
	bne	t0, t1, beq_else.21474
	addi	t0, s0, 1	! block 8
	subi	sp, sp, 40	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 40	! block 8
	jal	zero, beq_cont.21475
beq_else.21474:
	addi	t0, s0, 1	! block 9
	subi	sp, sp, 40	! block 9
	sw	ra, 0(sp)	! block 9
	jal	ra, read_net_item.2670	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 40	! block 9
	slli	t1, s0, 2	! block 9
	add	t2, t0, t1	! block 9
	lw	t1, -32(sp)	! block 9
	sw	t1, 0(t2)	! block 9
beq_cont.21475:
	slli	t1, s1, 2	! block 10
	add	t2, t0, t1	! block 10
	lw	t1, -28(sp)	! block 10
	sw	t1, 0(t2)	! block 10
beq_cont.21473:
	lw	t1, -20(sp)	! block 11
	slli	t1, t1, 2	! block 11
	add	t2, t0, t1	! block 11
	lw	t1, -24(sp)	! block 11
	sw	t1, 0(t2)	! block 11
beq_cont.21471:
	slli	t1, s2, 2	! block 12
	add	t2, t0, t1	! block 12
	lw	t1, -16(sp)	! block 12
	sw	t1, 0(t2)	! block 12
	lw	s0, -12(sp)	! block 12
	lw	s1, -8(sp)	! block 12
	lw	s2, -4(sp)	! block 12
	ret
read_or_network.2672:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
	sw	t0, -16(sp)	! block 1
	read_int	s1	! block 1
	li	t1, -1	! block 1
	bne	s1, t1, beq_else.21476
	li	t0, 1	! block 2
	subi	sp, sp, 24	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, min_caml_create_array	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 24	! block 2
	mv	s1, t0	! block 2
	jal	zero, beq_cont.21477
beq_else.21476:
	read_int	s0	! block 3
	li	t1, -1	! block 3
	bne	s0, t1, beq_else.21478
	li	t0, 2	! block 4
	subi	sp, sp, 24	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, min_caml_create_array	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 24	! block 4
	jal	zero, beq_cont.21479
beq_else.21478:
	read_int	s2	! block 5
	li	t1, -1	! block 5
	bne	s2, t1, beq_else.21480
	li	t0, 3	! block 6
	subi	sp, sp, 24	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, min_caml_create_array	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 24	! block 6
	jal	zero, beq_cont.21481
beq_else.21480:
	li	t0, 3	! block 7
	subi	sp, sp, 24	! block 7
	sw	ra, 0(sp)	! block 7
	jal	ra, read_net_item.2670	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 24	! block 7
	sw	s2, 8(t0)	! block 7
beq_cont.21481:
	sw	s0, 4(t0)	! block 8
beq_cont.21479:
	sw	s1, 0(t0)	! block 9
	mv	s1, t0	! block 9
beq_cont.21477:
	lw	t0, 0(s1)	! block 10
	li	t1, -1	! block 10
	bne	t0, t1, beq_else.21482
	lw	t0, -16(sp)	! block 11
	addi	t0, t0, 1	! block 11
	mv	t1, s1	! block 11
	lw	s0, -12(sp)	! block 11
	lw	s1, -8(sp)	! block 11
	lw	s2, -4(sp)	! block 11
	jal	zero, min_caml_create_array	! block 11
beq_else.21482:
	lw	t0, -16(sp)	! block 12
	addi	s0, t0, 1	! block 12
	read_int	t0	! block 12
	sw	t0, -20(sp)	! block 12
	li	t1, -1	! block 12
	lw	t0, -20(sp)	! block 12
	bne	t0, t1, beq_else.21483
	li	t0, 1	! block 13
	subi	sp, sp, 24	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 24	! block 13
	mv	s2, t0	! block 13
	jal	zero, beq_cont.21484
beq_else.21483:
	read_int	s2	! block 14
	li	t1, -1	! block 14
	bne	s2, t1, beq_else.21485
	li	t0, 2	! block 15
	subi	sp, sp, 24	! block 15
	sw	ra, 0(sp)	! block 15
	jal	ra, min_caml_create_array	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 24	! block 15
	jal	zero, beq_cont.21486
beq_else.21485:
	li	t0, 2	! block 16
	subi	sp, sp, 24	! block 16
	sw	ra, 0(sp)	! block 16
	jal	ra, read_net_item.2670	! block 16
	lw	ra, 0(sp)	! block 16
	addi	sp, sp, 24	! block 16
	sw	s2, 4(t0)	! block 16
beq_cont.21486:
	lw	t1, -20(sp)	! block 17
	sw	t1, 0(t0)	! block 17
	mv	s2, t0	! block 17
beq_cont.21484:
	lw	t0, 0(s2)	! block 18
	li	t1, -1	! block 18
	bne	t0, t1, beq_else.21487
	addi	t0, s0, 1	! block 19
	mv	t1, s2	! block 19
	subi	sp, sp, 24	! block 19
	sw	ra, 0(sp)	! block 19
	jal	ra, min_caml_create_array	! block 19
	lw	ra, 0(sp)	! block 19
	addi	sp, sp, 24	! block 19
	jal	zero, beq_cont.21488
beq_else.21487:
	addi	t0, s0, 1	! block 20
	subi	sp, sp, 24	! block 20
	sw	ra, 0(sp)	! block 20
	jal	ra, read_or_network.2672	! block 20
	lw	ra, 0(sp)	! block 20
	addi	sp, sp, 24	! block 20
	slli	t1, s0, 2	! block 20
	add	t1, t0, t1	! block 20
	sw	s2, 0(t1)	! block 20
beq_cont.21488:
	lw	t1, -16(sp)	! block 21
	slli	t1, t1, 2	! block 21
	add	t1, t0, t1	! block 21
	sw	s1, 0(t1)	! block 21
	lw	s0, -12(sp)	! block 21
	lw	s1, -8(sp)	! block 21
	lw	s2, -4(sp)	! block 21
	ret
read_and_network.2674:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	mv	s2, t0	! block 1
	sw	t6, -12(sp)	! block 1
	lw	t0, -12(sp)	! block 1
	lw	t0, 4(t0)	! block 1
	sw	t0, -16(sp)	! block 1
	read_int	t0	! block 1
	sw	t0, -20(sp)	! block 1
	li	t1, -1	! block 1
	lw	t0, -20(sp)	! block 1
	bne	t0, t1, beq_else.21489
	li	t0, 1	! block 2
	subi	sp, sp, 24	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, min_caml_create_array	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 24	! block 2
	jal	zero, beq_cont.21490
beq_else.21489:
	read_int	t0	! block 3
	sw	t0, -24(sp)	! block 3
	li	t1, -1	! block 3
	lw	t0, -24(sp)	! block 3
	bne	t0, t1, beq_else.21491
	li	t0, 2	! block 4
	subi	sp, sp, 32	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, min_caml_create_array	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 32	! block 4
	jal	zero, beq_cont.21492
beq_else.21491:
	read_int	s1	! block 5
	li	t1, -1	! block 5
	bne	s1, t1, beq_else.21493
	li	t0, 3	! block 6
	subi	sp, sp, 32	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, min_caml_create_array	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 32	! block 6
	jal	zero, beq_cont.21494
beq_else.21493:
	li	t0, 3	! block 7
	subi	sp, sp, 32	! block 7
	sw	ra, 0(sp)	! block 7
	jal	ra, read_net_item.2670	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 32	! block 7
	sw	s1, 8(t0)	! block 7
beq_cont.21494:
	lw	t1, -24(sp)	! block 8
	sw	t1, 4(t0)	! block 8
beq_cont.21492:
	lw	t1, -20(sp)	! block 9
	sw	t1, 0(t0)	! block 9
beq_cont.21490:
	lw	t1, 0(t0)	! block 10
	li	t2, -1	! block 10
	bne	t1, t2, beq_else.21495
	lw	s1, -8(sp)	! block 11
	lw	s2, -4(sp)	! block 11
	ret
beq_else.21495:
	slli	t2, s2, 2	! block 12
	lw	t1, -16(sp)	! block 12
	add	t1, t1, t2	! block 12
	sw	t0, 0(t1)	! block 12
	addi	t0, s2, 1	! block 12
	sw	t0, -28(sp)	! block 12
	read_int	s1	! block 12
	li	t1, -1	! block 12
	bne	s1, t1, beq_else.21496
	li	t0, 1	! block 13
	subi	sp, sp, 32	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 32	! block 13
	jal	zero, beq_cont.21497
beq_else.21496:
	read_int	s2	! block 14
	li	t1, -1	! block 14
	bne	s2, t1, beq_else.21498
	li	t0, 2	! block 15
	subi	sp, sp, 32	! block 15
	sw	ra, 0(sp)	! block 15
	jal	ra, min_caml_create_array	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 32	! block 15
	jal	zero, beq_cont.21499
beq_else.21498:
	li	t0, 2	! block 16
	subi	sp, sp, 32	! block 16
	sw	ra, 0(sp)	! block 16
	jal	ra, read_net_item.2670	! block 16
	lw	ra, 0(sp)	! block 16
	addi	sp, sp, 32	! block 16
	sw	s2, 4(t0)	! block 16
beq_cont.21499:
	sw	s1, 0(t0)	! block 17
beq_cont.21497:
	lw	t1, 0(t0)	! block 18
	li	t2, -1	! block 18
	bne	t1, t2, beq_else.21500
	lw	s1, -8(sp)	! block 19
	lw	s2, -4(sp)	! block 19
	ret
beq_else.21500:
	lw	t1, -28(sp)	! block 20
	slli	t2, t1, 2	! block 20
	lw	t1, -16(sp)	! block 20
	add	t1, t1, t2	! block 20
	sw	t0, 0(t1)	! block 20
	lw	t0, -28(sp)	! block 20
	addi	t0, t0, 1	! block 20
	lw	t6, -12(sp)	! block 20
	lw	s1, -8(sp)	! block 20
	lw	s2, -4(sp)	! block 20
	lw	tmp, 0(t6)	! block 20
	jalr	zero, tmp, 0	! block 20
solver_rect_surface.2678:
	lw	t5, 4(t6)	! block 1
	sw	t5, -4(sp)	! block 1
	slli	t5, t2, 2	! block 1
	add	t5, t1, t5	! block 1
	flw	f3, 0(t5)	! block 1
	fiszero	t5, f3	! block 1
	li	t6, 0	! block 1
	bne	t5, t6, beq_else.21501
	lw	t5, 16(t0)	! block 2
	lw	t6, 24(t0)	! block 2
	slli	t0, t2, 2	! block 2
	add	t0, t1, t0	! block 2
	flw	f3, 0(t0)	! block 2
	fisneg	t0, f3	! block 2
	xor	t6, t6, t0	! block 2
	slli	t0, t2, 2	! block 2
	add	t0, t5, t0	! block 2
	flw	f3, 0(t0)	! block 2
	li	t0, 0	! block 2
	bne	t6, t0, beq_else.21502
	fneg	f3, f3	! block 4
	jal	zero, beq_cont.21503
beq_else.21502:
beq_cont.21503:
	fsub	f0, f3, f0	! block 6
	slli	t0, t2, 2	! block 6
	add	t0, t1, t0	! block 6
	flw	f3, 0(t0)	! block 6
	finv	f3, f3	! block 6
	fmul	f3, f0, f3	! block 6
	slli	t0, t3, 2	! block 6
	add	t0, t1, t0	! block 6
	flw	f0, 0(t0)	! block 6
	fmul	f0, f0, f3	! block 6
	fadd	f0, f0, f1	! block 6
	fabs	f0, f0	! block 6
	slli	t0, t3, 2	! block 6
	add	t0, t5, t0	! block 6
	flw	f1, 0(t0)	! block 6
	fless	t0, f0, f1	! block 6
	li	t2, 0	! block 6
	bne	t0, t2, beq_else.21504
	li	t0, 0	! block 7
	ret
beq_else.21504:
	slli	t0, t4, 2	! block 8
	add	t0, t1, t0	! block 8
	flw	f0, 0(t0)	! block 8
	fmul	f0, f0, f3	! block 8
	fadd	f0, f0, f2	! block 8
	fabs	f0, f0	! block 8
	slli	t0, t4, 2	! block 8
	add	t0, t5, t0	! block 8
	flw	f1, 0(t0)	! block 8
	fless	t0, f0, f1	! block 8
	li	t1, 0	! block 8
	bne	t0, t1, beq_else.21505
	li	t0, 0	! block 9
	ret
beq_else.21505:
	lw	t0, -4(sp)	! block 10
	fsw	f3, 0(t0)	! block 10
	li	t0, 1	! block 10
	ret
beq_else.21501:
	li	t0, 0	! block 3
	ret
solver_surface.2693:
	lw	t3, 4(t6)	! block 1
	lw	t2, 16(t0)	! block 1
	flw	f4, 0(t1)	! block 1
	flw	f3, 0(t2)	! block 1
	fmul	f5, f4, f3	! block 1
	flw	f4, 4(t1)	! block 1
	flw	f3, 4(t2)	! block 1
	fmul	f3, f4, f3	! block 1
	fadd	f5, f5, f3	! block 1
	flw	f4, 8(t1)	! block 1
	flw	f3, 8(t2)	! block 1
	fmul	f3, f4, f3	! block 1
	fadd	f3, f5, f3	! block 1
	fispos	t1, f3	! block 1
	li	t0, 0	! block 1
	bne	t1, t0, beq_else.21506
	li	t0, 0	! block 2
	ret
beq_else.21506:
	flw	f4, 0(t2)	! block 3
	fmul	f4, f4, f0	! block 3
	flw	f0, 4(t2)	! block 3
	fmul	f0, f0, f1	! block 3
	fadd	f1, f4, f0	! block 3
	flw	f0, 8(t2)	! block 3
	fmul	f0, f0, f2	! block 3
	fadd	f0, f1, f0	! block 3
	fneg	f1, f0	! block 3
	finv	f0, f3	! block 3
	fmul	f0, f1, f0	! block 3
	fsw	f0, 0(t3)	! block 3
	li	t0, 1	! block 3
	ret
quadratic.2699:
	fsqr	f4, f0	! block 1
	lw	t1, 16(t0)	! block 1
	flw	f3, 0(t1)	! block 1
	fmul	f5, f4, f3	! block 1
	fsqr	f4, f1	! block 1
	lw	t1, 16(t0)	! block 1
	flw	f3, 4(t1)	! block 1
	fmul	f3, f4, f3	! block 1
	fadd	f5, f5, f3	! block 1
	fsqr	f4, f2	! block 1
	lw	t1, 16(t0)	! block 1
	flw	f3, 8(t1)	! block 1
	fmul	f3, f4, f3	! block 1
	fadd	f3, f5, f3	! block 1
	lw	t2, 12(t0)	! block 1
	li	t1, 0	! block 1
	bne	t2, t1, beq_else.21507
	fmv	f0, f3	! block 2
	ret
beq_else.21507:
	fmul	f5, f1, f2	! block 3
	lw	t1, 36(t0)	! block 3
	flw	f4, 0(t1)	! block 3
	fmul	f4, f5, f4	! block 3
	fadd	f4, f4, f3	! block 3
	fmul	f3, f0, f2	! block 3
	lw	t1, 36(t0)	! block 3
	flw	f2, 4(t1)	! block 3
	fmul	f2, f3, f2	! block 3
	fadd	f2, f4, f2	! block 3
	fmul	f1, f0, f1	! block 3
	lw	t0, 36(t0)	! block 3
	flw	f0, 8(t0)	! block 3
	fmul	f0, f1, f0	! block 3
	fadd	f0, f2, f0	! block 3
	ret
bilinear.2704:
	fsw	f15, -4(sp)	! block 1
	fmul	f6, f0, f3	! block 1
	lw	t2, 16(t0)	! block 1
	li	t1, 0	! block 1
	flw	f7, 0(t2)	! block 1
	fmul	f15, f6, f7	! block 1
	fmul	f6, f1, f4	! block 1
	lw	t2, 16(t0)	! block 1
	flw	f7, 4(t2)	! block 1
	fmul	f6, f6, f7	! block 1
	fadd	f15, f15, f6	! block 1
	fmul	f6, f2, f5	! block 1
	lw	t2, 16(t0)	! block 1
	flw	f7, 8(t2)	! block 1
	fmul	f6, f6, f7	! block 1
	fadd	f6, f15, f6	! block 1
	lw	t2, 12(t0)	! block 1
	bne	t2, t1, beq_else.21508
	fmv	f0, f6	! block 2
	flw	f15, -4(sp)	! block 2
	ret
beq_else.21508:
	fmul	f7, f2, f4	! block 3
	fmul	f15, f1, f5	! block 3
	fadd	f7, f7, f15	! block 3
	lw	t1, 36(t0)	! block 3
	flw	f15, 0(t1)	! block 3
	fmul	f7, f7, f15	! block 3
	fmul	f5, f0, f5	! block 3
	fmul	f2, f2, f3	! block 3
	fadd	f2, f5, f2	! block 3
	lw	t1, 36(t0)	! block 3
	flw	f5, 4(t1)	! block 3
	fmul	f2, f2, f5	! block 3
	fadd	f2, f7, f2	! block 3
	fmul	f0, f0, f4	! block 3
	fmul	f1, f1, f3	! block 3
	fadd	f0, f0, f1	! block 3
	lw	t0, 36(t0)	! block 3
	flw	f1, 8(t0)	! block 3
	fmul	f0, f0, f1	! block 3
	fadd	f0, f2, f0	! block 3
	fhalf	f0, f0	! block 3
	fadd	f0, f6, f0	! block 3
	flw	f15, -4(sp)	! block 3
	ret
solver_second.2712:
	fsw	f15, -4(sp)	! block 1
	fsw	f14, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	sw	s1, -16(sp)	! block 1
	fsw	f2, -20(sp)	! block 1
	fsw	f1, -24(sp)	! block 1
	fsw	f0, -28(sp)	! block 1
	mv	s2, t1	! block 1
	mv	s1, t0	! block 1
	lw	t0, 4(t6)	! block 1
	sw	t0, -32(sp)	! block 1
	flw	f0, 0(s2)	! block 1
	flw	f1, 4(s2)	! block 1
	flw	f2, 8(s2)	! block 1
	mv	t0, s1	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, quadratic.2699	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	fmv	f14, f0	! block 1
	fiszero	t0, f14	! block 1
	li	t1, 0	! block 1
	bne	t0, t1, beq_else.21509
	flw	f0, 0(s2)	! block 2
	flw	f1, 4(s2)	! block 2
	flw	f2, 8(s2)	! block 2
	mv	t0, s1	! block 2
	flw	f3, -28(sp)	! block 2
	flw	f4, -24(sp)	! block 2
	flw	f5, -20(sp)	! block 2
	subi	sp, sp, 40	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, bilinear.2704	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 40	! block 2
	fmv	f15, f0	! block 2
	mv	t0, s1	! block 2
	flw	f0, -28(sp)	! block 2
	flw	f1, -24(sp)	! block 2
	flw	f2, -20(sp)	! block 2
	subi	sp, sp, 40	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, quadratic.2699	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 40	! block 2
	lw	t1, 4(s1)	! block 2
	li	t0, 3	! block 2
	bne	t1, t0, beq_else.21510
	la	tmp, l.14404
	flw	f1, 0(tmp)	! block 4
	fsub	f0, f0, f1	! block 4
	jal	zero, beq_cont.21511
beq_else.21510:
beq_cont.21511:
	fsqr	f1, f15	! block 6
	fmul	f0, f14, f0	! block 6
	fsub	f0, f1, f0	! block 6
	fispos	t0, f0	! block 6
	li	t1, 0	! block 6
	bne	t0, t1, beq_else.21512
	li	t0, 0	! block 7
	flw	f14, -8(sp)	! block 7
	flw	f15, -4(sp)	! block 7
	lw	s1, -16(sp)	! block 7
	lw	s2, -12(sp)	! block 7
	ret
beq_else.21512:
	fsqrt	f0, f0	! block 8
	lw	t1, 24(s1)	! block 8
	li	t0, 0	! block 8
	bne	t1, t0, beq_else.21513
	fneg	f0, f0	! block 9
	jal	zero, beq_cont.21514
beq_else.21513:
beq_cont.21514:
	fsub	f0, f0, f15	! block 11
	finv	f1, f14	! block 11
	fmul	f0, f0, f1	! block 11
	lw	t0, -32(sp)	! block 11
	fsw	f0, 0(t0)	! block 11
	li	t0, 1	! block 11
	flw	f14, -8(sp)	! block 11
	flw	f15, -4(sp)	! block 11
	lw	s1, -16(sp)	! block 11
	lw	s2, -12(sp)	! block 11
	ret
beq_else.21509:
	li	t0, 0	! block 3
	flw	f14, -8(sp)	! block 3
	flw	f15, -4(sp)	! block 3
	lw	s1, -16(sp)	! block 3
	lw	s2, -12(sp)	! block 3
	ret
solver.2718:
	fsw	f15, -4(sp)	! block 1
	fsw	f14, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	sw	s1, -16(sp)	! block 1
	mv	s1, t1	! block 1
	mv	t3, t0	! block 1
	lw	t0, 16(t6)	! block 1
	lw	t1, 12(t6)	! block 1
	sw	t1, -20(sp)	! block 1
	lw	t1, 8(t6)	! block 1
	lw	t4, 4(t6)	! block 1
	slli	t3, t3, 2	! block 1
	add	t3, t4, t3	! block 1
	lw	s2, 0(t3)	! block 1
	li	t5, 0	! block 1
	flw	f0, 0(t2)	! block 1
	lw	t3, 20(s2)	! block 1
	flw	f1, 0(t3)	! block 1
	fsub	f0, f0, f1	! block 1
	fsw	f0, -24(sp)	! block 1
	li	t3, 1	! block 1
	flw	f0, 4(t2)	! block 1
	lw	t4, 20(s2)	! block 1
	flw	f1, 4(t4)	! block 1
	fsub	f15, f0, f1	! block 1
	li	t4, 2	! block 1
	flw	f0, 8(t2)	! block 1
	lw	t2, 20(s2)	! block 1
	flw	f1, 8(t2)	! block 1
	fsub	f14, f0, f1	! block 1
	lw	t2, 4(s2)	! block 1
	bne	t2, t3, beq_else.21515
	lw	t6, -20(sp)	! block 2
	mv	t0, s2	! block 2
	mv	t1, s1	! block 2
	mv	t2, t5	! block 2
	flw	f0, -24(sp)	! block 2
	fmv	f1, f15	! block 2
	fmv	f2, f14	! block 2
	subi	sp, sp, 32	! block 2
	sw	ra, 0(sp)	! block 2
	lw	tmp, 0(t6)	! block 2
	jalr	ra, tmp, 0	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 32	! block 2
	li	t4, 0	! block 2
	bne	t0, t4, beq_else.21516
	li	t2, 1	! block 4
	li	t3, 2	! block 4
	lw	t6, -20(sp)	! block 4
	mv	t0, s2	! block 4
	mv	t1, s1	! block 4
	fmv	f0, f15	! block 4
	fmv	f1, f14	! block 4
	flw	f2, -24(sp)	! block 4
	subi	sp, sp, 32	! block 4
	sw	ra, 0(sp)	! block 4
	lw	tmp, 0(t6)	! block 4
	jalr	ra, tmp, 0	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 32	! block 4
	li	t3, 0	! block 4
	bne	t0, t3, beq_else.21517
	li	t2, 2	! block 6
	li	t4, 1	! block 6
	lw	t6, -20(sp)	! block 6
	mv	t0, s2	! block 6
	mv	t1, s1	! block 6
	fmv	f0, f14	! block 6
	flw	f1, -24(sp)	! block 6
	fmv	f2, f15	! block 6
	subi	sp, sp, 32	! block 6
	sw	ra, 0(sp)	! block 6
	lw	tmp, 0(t6)	! block 6
	jalr	ra, tmp, 0	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 32	! block 6
	li	t1, 0	! block 6
	bne	t0, t1, beq_else.21518
	li	t0, 0	! block 8
	flw	f14, -8(sp)	! block 8
	flw	f15, -4(sp)	! block 8
	lw	s1, -16(sp)	! block 8
	lw	s2, -12(sp)	! block 8
	ret
beq_else.21518:
	li	t0, 3	! block 9
	flw	f14, -8(sp)	! block 9
	flw	f15, -4(sp)	! block 9
	lw	s1, -16(sp)	! block 9
	lw	s2, -12(sp)	! block 9
	ret
beq_else.21517:
	li	t0, 2	! block 7
	flw	f14, -8(sp)	! block 7
	flw	f15, -4(sp)	! block 7
	lw	s1, -16(sp)	! block 7
	lw	s2, -12(sp)	! block 7
	ret
beq_else.21516:
	li	t0, 1	! block 5
	flw	f14, -8(sp)	! block 5
	flw	f15, -4(sp)	! block 5
	lw	s1, -16(sp)	! block 5
	lw	s2, -12(sp)	! block 5
	ret
beq_else.21515:
	bne	t2, t4, beq_else.21519
	lw	t3, 16(s2)	! block 10
	flw	f0, 0(s1)	! block 10
	flw	f1, 0(t3)	! block 10
	fmul	f0, f0, f1	! block 10
	flw	f1, 4(s1)	! block 10
	flw	f2, 4(t3)	! block 10
	fmul	f1, f1, f2	! block 10
	fadd	f0, f0, f1	! block 10
	flw	f1, 8(s1)	! block 10
	flw	f2, 8(t3)	! block 10
	fmul	f1, f1, f2	! block 10
	fadd	f2, f0, f1	! block 10
	fispos	t0, f2	! block 10
	li	t2, 0	! block 10
	bne	t0, t2, beq_else.21520
	li	t0, 0	! block 12
	flw	f14, -8(sp)	! block 12
	flw	f15, -4(sp)	! block 12
	lw	s1, -16(sp)	! block 12
	lw	s2, -12(sp)	! block 12
	ret
beq_else.21520:
	flw	f1, 0(t3)	! block 13
	flw	f0, -24(sp)	! block 13
	fmul	f0, f1, f0	! block 13
	flw	f1, 4(t3)	! block 13
	fmul	f1, f1, f15	! block 13
	fadd	f0, f0, f1	! block 13
	flw	f1, 8(t3)	! block 13
	fmul	f1, f1, f14	! block 13
	fadd	f0, f0, f1	! block 13
	fneg	f0, f0	! block 13
	finv	f1, f2	! block 13
	fmul	f0, f0, f1	! block 13
	fsw	f0, 0(t1)	! block 13
	li	t0, 1	! block 13
	flw	f14, -8(sp)	! block 13
	flw	f15, -4(sp)	! block 13
	lw	s1, -16(sp)	! block 13
	lw	s2, -12(sp)	! block 13
	ret
beq_else.21519:
	mv	t6, t0	! block 11
	mv	t0, s2	! block 11
	mv	t1, s1	! block 11
	flw	f0, -24(sp)	! block 11
	fmv	f1, f15	! block 11
	fmv	f2, f14	! block 11
	flw	f14, -8(sp)	! block 11
	flw	f15, -4(sp)	! block 11
	lw	s1, -16(sp)	! block 11
	lw	s2, -12(sp)	! block 11
	lw	tmp, 0(t6)	! block 11
	jalr	zero, tmp, 0	! block 11
solver_rect_fast.2722:
	lw	t4, 4(t6)	! block 1
	flw	f3, 0(t2)	! block 1
	fsub	f4, f3, f0	! block 1
	flw	f3, 4(t2)	! block 1
	fmul	f5, f4, f3	! block 1
	flw	f3, 4(t1)	! block 1
	fmul	f3, f3, f5	! block 1
	fadd	f3, f3, f1	! block 1
	fabs	f4, f3	! block 1
	lw	t3, 16(t0)	! block 1
	flw	f3, 4(t3)	! block 1
	fless	t5, f4, f3	! block 1
	li	t3, 0	! block 1
	bne	t5, t3, beq_else.21521
	li	t5, 0	! block 2
	jal	zero, beq_cont.21522
beq_else.21521:
	flw	f3, 8(t1)	! block 3
	fmul	f3, f3, f5	! block 3
	fadd	f3, f3, f2	! block 3
	fabs	f4, f3	! block 3
	lw	t3, 16(t0)	! block 3
	flw	f3, 8(t3)	! block 3
	fless	t5, f4, f3	! block 3
	li	t3, 0	! block 3
	bne	t5, t3, beq_else.21523
	li	t5, 0	! block 4
	jal	zero, beq_cont.21524
beq_else.21523:
	flw	f3, 4(t2)	! block 5
	fiszero	t3, f3	! block 5
	xori	t5, t3, 1	! block 5
beq_cont.21524:
beq_cont.21522:
	li	t3, 0	! block 7
	bne	t5, t3, beq_else.21525
	flw	f3, 8(t2)	! block 8
	fsub	f4, f3, f1	! block 8
	flw	f3, 12(t2)	! block 8
	fmul	f5, f4, f3	! block 8
	flw	f3, 0(t1)	! block 8
	fmul	f3, f3, f5	! block 8
	fadd	f3, f3, f0	! block 8
	fabs	f4, f3	! block 8
	lw	t3, 16(t0)	! block 8
	flw	f3, 0(t3)	! block 8
	fless	t5, f4, f3	! block 8
	li	t3, 0	! block 8
	bne	t5, t3, beq_else.21526
	li	t5, 0	! block 10
	jal	zero, beq_cont.21527
beq_else.21526:
	flw	f3, 8(t1)	! block 11
	fmul	f3, f3, f5	! block 11
	fadd	f3, f3, f2	! block 11
	fabs	f4, f3	! block 11
	lw	t3, 16(t0)	! block 11
	flw	f3, 8(t3)	! block 11
	fless	t5, f4, f3	! block 11
	li	t3, 0	! block 11
	bne	t5, t3, beq_else.21528
	li	t5, 0	! block 12
	jal	zero, beq_cont.21529
beq_else.21528:
	flw	f3, 12(t2)	! block 13
	fiszero	t3, f3	! block 13
	xori	t5, t3, 1	! block 13
beq_cont.21529:
beq_cont.21527:
	li	t3, 0	! block 15
	bne	t5, t3, beq_else.21530
	flw	f3, 16(t2)	! block 16
	fsub	f3, f3, f2	! block 16
	flw	f2, 20(t2)	! block 16
	fmul	f2, f3, f2	! block 16
	flw	f3, 0(t1)	! block 16
	fmul	f3, f3, f2	! block 16
	fadd	f0, f3, f0	! block 16
	fabs	f3, f0	! block 16
	lw	t3, 16(t0)	! block 16
	flw	f0, 0(t3)	! block 16
	fless	t5, f3, f0	! block 16
	li	t3, 0	! block 16
	bne	t5, t3, beq_else.21531
	li	t1, 0	! block 18
	jal	zero, beq_cont.21532
beq_else.21531:
	flw	f0, 4(t1)	! block 19
	fmul	f0, f0, f2	! block 19
	fadd	f0, f0, f1	! block 19
	fabs	f1, f0	! block 19
	lw	t0, 16(t0)	! block 19
	flw	f0, 4(t0)	! block 19
	fless	t1, f1, f0	! block 19
	li	t0, 0	! block 19
	bne	t1, t0, beq_else.21533
	li	t1, 0	! block 20
	jal	zero, beq_cont.21534
beq_else.21533:
	flw	f0, 20(t2)	! block 21
	fiszero	t0, f0	! block 21
	xori	t1, t0, 1	! block 21
beq_cont.21534:
beq_cont.21532:
	li	t0, 0	! block 23
	bne	t1, t0, beq_else.21535
	li	t0, 0	! block 24
	ret
beq_else.21535:
	fsw	f2, 0(t4)	! block 25
	li	t0, 3	! block 25
	ret
beq_else.21530:
	fsw	f5, 0(t4)	! block 17
	li	t0, 2	! block 17
	ret
beq_else.21525:
	fsw	f5, 0(t4)	! block 9
	li	t0, 1	! block 9
	ret
solver_second_fast.2735:
	fsw	f15, -4(sp)	! block 1
	fsw	f14, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	sw	s1, -16(sp)	! block 1
	mv	s2, t1	! block 1
	mv	s1, t0	! block 1
	lw	t0, 4(t6)	! block 1
	sw	t0, -20(sp)	! block 1
	flw	f14, 0(s2)	! block 1
	fiszero	t0, f14	! block 1
	li	t1, 0	! block 1
	bne	t0, t1, beq_else.21536
	flw	f3, 4(s2)	! block 2
	fmul	f3, f3, f0	! block 2
	flw	f4, 8(s2)	! block 2
	fmul	f4, f4, f1	! block 2
	fadd	f3, f3, f4	! block 2
	flw	f4, 12(s2)	! block 2
	fmul	f4, f4, f2	! block 2
	fadd	f15, f3, f4	! block 2
	mv	t0, s1	! block 2
	subi	sp, sp, 24	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, quadratic.2699	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 24	! block 2
	lw	t1, 4(s1)	! block 2
	li	t0, 3	! block 2
	bne	t1, t0, beq_else.21537
	la	tmp, l.14404
	flw	f1, 0(tmp)	! block 4
	fsub	f0, f0, f1	! block 4
	jal	zero, beq_cont.21538
beq_else.21537:
beq_cont.21538:
	fsqr	f1, f15	! block 6
	fmul	f0, f14, f0	! block 6
	fsub	f0, f1, f0	! block 6
	fispos	t0, f0	! block 6
	li	t1, 0	! block 6
	bne	t0, t1, beq_else.21539
	li	t0, 0	! block 7
	flw	f14, -8(sp)	! block 7
	flw	f15, -4(sp)	! block 7
	lw	s1, -16(sp)	! block 7
	lw	s2, -12(sp)	! block 7
	ret
beq_else.21539:
	lw	t0, 24(s1)	! block 8
	bne	t0, t1, beq_else.21540
	fsqrt	f0, f0	! block 9
	fsub	f0, f15, f0	! block 9
	flw	f1, 16(s2)	! block 9
	fmul	f0, f0, f1	! block 9
	lw	t0, -20(sp)	! block 9
	fsw	f0, 0(t0)	! block 9
	jal	zero, beq_cont.21541
beq_else.21540:
	fsqrt	f0, f0	! block 10
	fadd	f0, f0, f15	! block 10
	flw	f1, 16(s2)	! block 10
	fmul	f0, f0, f1	! block 10
	lw	t0, -20(sp)	! block 10
	fsw	f0, 0(t0)	! block 10
beq_cont.21541:
	li	t0, 1	! block 11
	flw	f14, -8(sp)	! block 11
	flw	f15, -4(sp)	! block 11
	lw	s1, -16(sp)	! block 11
	lw	s2, -12(sp)	! block 11
	ret
beq_else.21536:
	li	t0, 0	! block 3
	flw	f14, -8(sp)	! block 3
	flw	f15, -4(sp)	! block 3
	lw	s1, -16(sp)	! block 3
	lw	s2, -12(sp)	! block 3
	ret
solver_second_fast2.2752:
	lw	t4, 4(t6)	! block 1
	flw	f3, 0(t1)	! block 1
	fiszero	t5, f3	! block 1
	li	t3, 0	! block 1
	bne	t5, t3, beq_else.21542
	flw	f4, 4(t1)	! block 2
	fmul	f4, f4, f0	! block 2
	flw	f0, 8(t1)	! block 2
	fmul	f0, f0, f1	! block 2
	fadd	f1, f4, f0	! block 2
	flw	f0, 12(t1)	! block 2
	fmul	f0, f0, f2	! block 2
	fadd	f2, f1, f0	! block 2
	flw	f0, 12(t2)	! block 2
	fsqr	f1, f2	! block 2
	fmul	f0, f3, f0	! block 2
	fsub	f0, f1, f0	! block 2
	fispos	t3, f0	! block 2
	li	t2, 0	! block 2
	bne	t3, t2, beq_else.21543
	li	t0, 0	! block 4
	ret
beq_else.21543:
	lw	t0, 24(t0)	! block 5
	bne	t0, t2, beq_else.21544
	fsqrt	f0, f0	! block 6
	fsub	f1, f2, f0	! block 6
	flw	f0, 16(t1)	! block 6
	fmul	f0, f1, f0	! block 6
	fsw	f0, 0(t4)	! block 6
	jal	zero, beq_cont.21545
beq_else.21544:
	fsqrt	f0, f0	! block 7
	fadd	f1, f0, f2	! block 7
	flw	f0, 16(t1)	! block 7
	fmul	f0, f1, f0	! block 7
	fsw	f0, 0(t4)	! block 7
beq_cont.21545:
	li	t0, 1	! block 8
	ret
beq_else.21542:
	li	t0, 0	! block 3
	ret
setup_rect_table.2762:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	mv	s1, t1	! block 1
	mv	s2, t0	! block 1
	li	t0, 6	! block 1
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	flw	f0, 0(s2)	! block 1
	fiszero	t1, f0	! block 1
	li	t2, 0	! block 1
	bne	t1, t2, beq_else.21546
	lw	t2, 24(s1)	! block 2
	flw	f0, 0(s2)	! block 2
	fisneg	t1, f0	! block 2
	xor	t1, t2, t1	! block 2
	lw	t3, 16(s1)	! block 2
	li	t2, 0	! block 2
	flw	f0, 0(t3)	! block 2
	bne	t1, t2, beq_else.21548
	fneg	f0, f0	! block 4
	jal	zero, beq_cont.21549
beq_else.21548:
beq_cont.21549:
	fsw	f0, 0(t0)	! block 6
	la	tmp, l.14404
	flw	f0, 0(tmp)	! block 6
	flw	f1, 0(s2)	! block 6
	finv	f1, f1	! block 6
	fmul	f0, f0, f1	! block 6
	fsw	f0, 4(t0)	! block 6
	jal	zero, beq_cont.21547
beq_else.21546:
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 3
	fsw	f0, 4(t0)	! block 3
beq_cont.21547:
	flw	f0, 4(s2)	! block 7
	fiszero	t1, f0	! block 7
	li	t2, 0	! block 7
	bne	t1, t2, beq_else.21550
	lw	t2, 24(s1)	! block 8
	flw	f0, 4(s2)	! block 8
	fisneg	t1, f0	! block 8
	xor	t1, t2, t1	! block 8
	lw	t2, 16(s1)	! block 8
	flw	f0, 4(t2)	! block 8
	li	t2, 0	! block 8
	bne	t1, t2, beq_else.21552
	fneg	f0, f0	! block 10
	jal	zero, beq_cont.21553
beq_else.21552:
beq_cont.21553:
	fsw	f0, 8(t0)	! block 12
	la	tmp, l.14404
	flw	f0, 0(tmp)	! block 12
	flw	f1, 4(s2)	! block 12
	finv	f1, f1	! block 12
	fmul	f0, f0, f1	! block 12
	fsw	f0, 12(t0)	! block 12
	jal	zero, beq_cont.21551
beq_else.21550:
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 9
	fsw	f0, 12(t0)	! block 9
beq_cont.21551:
	flw	f0, 8(s2)	! block 13
	fiszero	t1, f0	! block 13
	li	t2, 0	! block 13
	bne	t1, t2, beq_else.21554
	lw	t2, 24(s1)	! block 14
	flw	f0, 8(s2)	! block 14
	fisneg	t1, f0	! block 14
	xor	t1, t2, t1	! block 14
	lw	t2, 16(s1)	! block 14
	flw	f0, 8(t2)	! block 14
	li	t2, 0	! block 14
	bne	t1, t2, beq_else.21556
	fneg	f0, f0	! block 16
	jal	zero, beq_cont.21557
beq_else.21556:
beq_cont.21557:
	fsw	f0, 16(t0)	! block 18
	la	tmp, l.14404
	flw	f0, 0(tmp)	! block 18
	flw	f1, 8(s2)	! block 18
	finv	f1, f1	! block 18
	fmul	f0, f0, f1	! block 18
	fsw	f0, 20(t0)	! block 18
	jal	zero, beq_cont.21555
beq_else.21554:
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 15
	fsw	f0, 20(t0)	! block 15
beq_cont.21555:
	lw	s1, -8(sp)	! block 19
	lw	s2, -4(sp)	! block 19
	ret
setup_surface_table.2765:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	mv	s1, t1	! block 1
	mv	s2, t0	! block 1
	li	t0, 4	! block 1
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	flw	f0, 0(s2)	! block 1
	lw	t1, 16(s1)	! block 1
	flw	f1, 0(t1)	! block 1
	fmul	f0, f0, f1	! block 1
	flw	f1, 4(s2)	! block 1
	lw	t1, 16(s1)	! block 1
	flw	f2, 4(t1)	! block 1
	fmul	f1, f1, f2	! block 1
	fadd	f0, f0, f1	! block 1
	flw	f1, 8(s2)	! block 1
	lw	t1, 16(s1)	! block 1
	flw	f2, 8(t1)	! block 1
	fmul	f1, f1, f2	! block 1
	fadd	f1, f0, f1	! block 1
	fispos	t1, f1	! block 1
	li	t2, 0	! block 1
	bne	t1, t2, beq_else.21558
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 2
	fsw	f0, 0(t0)	! block 2
	jal	zero, beq_cont.21559
beq_else.21558:
	la	tmp, l.14488
	flw	f0, 0(tmp)	! block 3
	finv	f2, f1	! block 3
	fmul	f0, f0, f2	! block 3
	fsw	f0, 0(t0)	! block 3
	lw	t1, 16(s1)	! block 3
	flw	f0, 0(t1)	! block 3
	finv	f2, f1	! block 3
	fmul	f0, f0, f2	! block 3
	fneg	f0, f0	! block 3
	fsw	f0, 4(t0)	! block 3
	lw	t1, 16(s1)	! block 3
	flw	f0, 4(t1)	! block 3
	finv	f2, f1	! block 3
	fmul	f0, f0, f2	! block 3
	fneg	f0, f0	! block 3
	fsw	f0, 8(t0)	! block 3
	lw	t1, 16(s1)	! block 3
	flw	f0, 8(t1)	! block 3
	finv	f1, f1	! block 3
	fmul	f0, f0, f1	! block 3
	fneg	f0, f0	! block 3
	fsw	f0, 12(t0)	! block 3
beq_cont.21559:
	lw	s1, -8(sp)	! block 4
	lw	s2, -4(sp)	! block 4
	ret
setup_second_table.2768:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
	mv	s1, t1	! block 1
	mv	s2, t0	! block 1
	li	t0, 5	! block 1
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	mv	s0, t0	! block 1
	flw	f0, 0(s2)	! block 1
	flw	f1, 4(s2)	! block 1
	flw	f2, 8(s2)	! block 1
	mv	t0, s1	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, quadratic.2699	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	flw	f1, 0(s2)	! block 1
	lw	t0, 16(s1)	! block 1
	flw	f2, 0(t0)	! block 1
	fmul	f1, f1, f2	! block 1
	fneg	f3, f1	! block 1
	flw	f1, 4(s2)	! block 1
	lw	t0, 16(s1)	! block 1
	flw	f2, 4(t0)	! block 1
	fmul	f1, f1, f2	! block 1
	fneg	f4, f1	! block 1
	flw	f1, 8(s2)	! block 1
	lw	t0, 16(s1)	! block 1
	flw	f2, 8(t0)	! block 1
	fmul	f1, f1, f2	! block 1
	fneg	f5, f1	! block 1
	fsw	f0, 0(s0)	! block 1
	lw	t1, 12(s1)	! block 1
	li	t0, 0	! block 1
	bne	t1, t0, beq_else.21560
	fsw	f3, 4(s0)	! block 2
	fsw	f4, 8(s0)	! block 2
	fsw	f5, 12(s0)	! block 2
	jal	zero, beq_cont.21561
beq_else.21560:
	flw	f1, 8(s2)	! block 3
	lw	t0, 36(s1)	! block 3
	flw	f2, 4(t0)	! block 3
	fmul	f1, f1, f2	! block 3
	flw	f2, 4(s2)	! block 3
	lw	t0, 36(s1)	! block 3
	flw	f6, 8(t0)	! block 3
	fmul	f2, f2, f6	! block 3
	fadd	f1, f1, f2	! block 3
	fhalf	f1, f1	! block 3
	fsub	f1, f3, f1	! block 3
	fsw	f1, 4(s0)	! block 3
	flw	f1, 8(s2)	! block 3
	lw	t0, 36(s1)	! block 3
	flw	f2, 0(t0)	! block 3
	fmul	f1, f1, f2	! block 3
	flw	f2, 0(s2)	! block 3
	lw	t0, 36(s1)	! block 3
	flw	f3, 8(t0)	! block 3
	fmul	f2, f2, f3	! block 3
	fadd	f1, f1, f2	! block 3
	fhalf	f1, f1	! block 3
	fsub	f1, f4, f1	! block 3
	fsw	f1, 8(s0)	! block 3
	flw	f1, 4(s2)	! block 3
	lw	t0, 36(s1)	! block 3
	flw	f2, 0(t0)	! block 3
	fmul	f1, f1, f2	! block 3
	flw	f2, 0(s2)	! block 3
	lw	t0, 36(s1)	! block 3
	flw	f3, 4(t0)	! block 3
	fmul	f2, f2, f3	! block 3
	fadd	f1, f1, f2	! block 3
	fhalf	f1, f1	! block 3
	fsub	f1, f5, f1	! block 3
	fsw	f1, 12(s0)	! block 3
beq_cont.21561:
	fiszero	t0, f0	! block 4
	li	t1, 0	! block 4
	bne	t0, t1, beq_else.21562
	la	tmp, l.14404
	flw	f1, 0(tmp)	! block 5
	finv	f0, f0	! block 5
	fmul	f0, f1, f0	! block 5
	fsw	f0, 16(s0)	! block 5
	jal	zero, beq_cont.21563
beq_else.21562:
beq_cont.21563:
	mv	t0, s0	! block 7
	lw	s0, -12(sp)	! block 7
	lw	s1, -8(sp)	! block 7
	lw	s2, -4(sp)	! block 7
	ret
iter_setup_dirvec_constants.2771:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
	mv	s1, t1	! block 1
	mv	s0, t0	! block 1
	sw	t6, -16(sp)	! block 1
	lw	t0, -16(sp)	! block 1
	lw	t0, 4(t0)	! block 1
	sw	t0, -20(sp)	! block 1
	li	t0, 0	! block 1
	blt	s1, t0, bge_else.21564
	slli	t1, s1, 2	! block 2
	lw	t0, -20(sp)	! block 2
	add	t0, t0, t1	! block 2
	lw	t1, 0(t0)	! block 2
	lw	s2, 4(s0)	! block 2
	lw	t0, 0(s0)	! block 2
	lw	t3, 4(t1)	! block 2
	li	t2, 1	! block 2
	bne	t3, t2, beq_else.21565
	subi	sp, sp, 24	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, setup_rect_table.2762	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 24	! block 4
	slli	t1, s1, 2	! block 4
	add	t1, s2, t1	! block 4
	sw	t0, 0(t1)	! block 4
	jal	zero, beq_cont.21566
beq_else.21565:
	li	t2, 2	! block 5
	bne	t3, t2, beq_else.21567
	subi	sp, sp, 24	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, setup_surface_table.2765	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 24	! block 6
	slli	t1, s1, 2	! block 6
	add	t1, s2, t1	! block 6
	sw	t0, 0(t1)	! block 6
	jal	zero, beq_cont.21568
beq_else.21567:
	subi	sp, sp, 24	! block 7
	sw	ra, 0(sp)	! block 7
	jal	ra, setup_second_table.2768	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 24	! block 7
	slli	t1, s1, 2	! block 7
	add	t1, s2, t1	! block 7
	sw	t0, 0(t1)	! block 7
beq_cont.21568:
beq_cont.21566:
	li	t2, 1	! block 9
	subi	s1, s1, 1	! block 9
	li	t0, 0	! block 9
	blt	s1, t0, bge_else.21569
	slli	t1, s1, 2	! block 10
	lw	t0, -20(sp)	! block 10
	add	t0, t0, t1	! block 10
	lw	t1, 0(t0)	! block 10
	lw	s2, 4(s0)	! block 10
	lw	t0, 0(s0)	! block 10
	lw	t3, 4(t1)	! block 10
	bne	t3, t2, beq_else.21570
	subi	sp, sp, 24	! block 12
	sw	ra, 0(sp)	! block 12
	jal	ra, setup_rect_table.2762	! block 12
	lw	ra, 0(sp)	! block 12
	addi	sp, sp, 24	! block 12
	slli	t1, s1, 2	! block 12
	add	t1, s2, t1	! block 12
	sw	t0, 0(t1)	! block 12
	jal	zero, beq_cont.21571
beq_else.21570:
	li	t2, 2	! block 13
	bne	t3, t2, beq_else.21572
	subi	sp, sp, 24	! block 14
	sw	ra, 0(sp)	! block 14
	jal	ra, setup_surface_table.2765	! block 14
	lw	ra, 0(sp)	! block 14
	addi	sp, sp, 24	! block 14
	slli	t1, s1, 2	! block 14
	add	t1, s2, t1	! block 14
	sw	t0, 0(t1)	! block 14
	jal	zero, beq_cont.21573
beq_else.21572:
	subi	sp, sp, 24	! block 15
	sw	ra, 0(sp)	! block 15
	jal	ra, setup_second_table.2768	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 24	! block 15
	slli	t1, s1, 2	! block 15
	add	t1, s2, t1	! block 15
	sw	t0, 0(t1)	! block 15
beq_cont.21573:
beq_cont.21571:
	subi	t1, s1, 1	! block 17
	lw	t6, -16(sp)	! block 17
	mv	t0, s0	! block 17
	lw	s0, -12(sp)	! block 17
	lw	s1, -8(sp)	! block 17
	lw	s2, -4(sp)	! block 17
	lw	tmp, 0(t6)	! block 17
	jalr	zero, tmp, 0	! block 17
bge_else.21569:
	lw	s0, -12(sp)	! block 11
	lw	s1, -8(sp)	! block 11
	lw	s2, -4(sp)	! block 11
	ret
bge_else.21564:
	lw	s0, -12(sp)	! block 3
	lw	s1, -8(sp)	! block 3
	lw	s2, -4(sp)	! block 3
	ret
setup_startp_constants.2776:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
	sw	t1, -16(sp)	! block 1
	mv	s0, t0	! block 1
	sw	t6, -20(sp)	! block 1
	lw	t0, -20(sp)	! block 1
	lw	t2, 4(t0)	! block 1
	li	t0, 0	! block 1
	lw	t1, -16(sp)	! block 1
	blt	t1, t0, bge_else.21574
	lw	t0, -16(sp)	! block 2
	slli	t0, t0, 2	! block 2
	add	t0, t2, t0	! block 2
	lw	t0, 0(t0)	! block 2
	lw	s1, 40(t0)	! block 2
	lw	s2, 4(t0)	! block 2
	flw	f0, 0(s0)	! block 2
	lw	t1, 20(t0)	! block 2
	flw	f1, 0(t1)	! block 2
	fsub	f0, f0, f1	! block 2
	fsw	f0, 0(s1)	! block 2
	flw	f0, 4(s0)	! block 2
	lw	t1, 20(t0)	! block 2
	flw	f1, 4(t1)	! block 2
	fsub	f0, f0, f1	! block 2
	fsw	f0, 4(s1)	! block 2
	flw	f0, 8(s0)	! block 2
	lw	t1, 20(t0)	! block 2
	flw	f1, 8(t1)	! block 2
	fsub	f0, f0, f1	! block 2
	fsw	f0, 8(s1)	! block 2
	li	t1, 2	! block 2
	bne	s2, t1, beq_else.21575
	lw	t0, 16(t0)	! block 4
	flw	f0, 0(s1)	! block 4
	flw	f1, 4(s1)	! block 4
	flw	f3, 8(s1)	! block 4
	flw	f2, 0(t0)	! block 4
	fmul	f0, f0, f2	! block 4
	flw	f2, 4(t0)	! block 4
	fmul	f1, f1, f2	! block 4
	fadd	f0, f0, f1	! block 4
	flw	f1, 8(t0)	! block 4
	fmul	f1, f3, f1	! block 4
	fadd	f0, f0, f1	! block 4
	fsw	f0, 12(s1)	! block 4
	jal	zero, beq_cont.21576
beq_else.21575:
	blt	t1, s2, bge_else.21577
	jal	zero, bge_cont.21578
bge_else.21577:
	flw	f0, 0(s1)	! block 7
	flw	f1, 4(s1)	! block 7
	flw	f2, 8(s1)	! block 7
	subi	sp, sp, 24	! block 7
	sw	ra, 0(sp)	! block 7
	jal	ra, quadratic.2699	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 24	! block 7
	li	t0, 3	! block 7
	bne	s2, t0, beq_else.21579
	la	tmp, l.14404
	flw	f1, 0(tmp)	! block 8
	fsub	f0, f0, f1	! block 8
	jal	zero, beq_cont.21580
beq_else.21579:
beq_cont.21580:
	fsw	f0, 12(s1)	! block 10
bge_cont.21578:
beq_cont.21576:
	lw	t0, -16(sp)	! block 12
	subi	t1, t0, 1	! block 12
	lw	t6, -20(sp)	! block 12
	mv	t0, s0	! block 12
	lw	s0, -12(sp)	! block 12
	lw	s1, -8(sp)	! block 12
	lw	s2, -4(sp)	! block 12
	lw	tmp, 0(t6)	! block 12
	jalr	zero, tmp, 0	! block 12
bge_else.21574:
	lw	s0, -12(sp)	! block 3
	lw	s1, -8(sp)	! block 3
	lw	s2, -4(sp)	! block 3
	ret
is_outside.2796:
	sw	t0, -4(sp)	! block 1
	lw	t0, -4(sp)	! block 1
	lw	t0, 20(t0)	! block 1
	flw	f3, 0(t0)	! block 1
	fsub	f0, f0, f3	! block 1
	lw	t0, -4(sp)	! block 1
	lw	t0, 20(t0)	! block 1
	li	t2, 1	! block 1
	flw	f3, 4(t0)	! block 1
	fsub	f1, f1, f3	! block 1
	lw	t0, -4(sp)	! block 1
	lw	t0, 20(t0)	! block 1
	li	t1, 2	! block 1
	flw	f3, 8(t0)	! block 1
	fsub	f2, f2, f3	! block 1
	lw	t0, -4(sp)	! block 1
	lw	t0, 4(t0)	! block 1
	bne	t0, t2, beq_else.21581
	fabs	f0, f0	! block 2
	lw	t0, -4(sp)	! block 2
	lw	t0, 16(t0)	! block 2
	flw	f3, 0(t0)	! block 2
	fless	t0, f0, f3	! block 2
	li	t1, 0	! block 2
	bne	t0, t1, beq_else.21582
	li	t0, 0	! block 4
	jal	zero, beq_cont.21583
beq_else.21582:
	fabs	f0, f1	! block 5
	lw	t0, -4(sp)	! block 5
	lw	t0, 16(t0)	! block 5
	flw	f1, 4(t0)	! block 5
	fless	t0, f0, f1	! block 5
	li	t1, 0	! block 5
	bne	t0, t1, beq_else.21584
	li	t0, 0	! block 6
	jal	zero, beq_cont.21585
beq_else.21584:
	fabs	f0, f2	! block 7
	lw	t0, -4(sp)	! block 7
	lw	t0, 16(t0)	! block 7
	flw	f1, 8(t0)	! block 7
	fless	t0, f0, f1	! block 7
beq_cont.21585:
beq_cont.21583:
	li	t1, 0	! block 9
	bne	t0, t1, beq_else.21586
	lw	t0, -4(sp)	! block 10
	lw	t0, 24(t0)	! block 10
	xori	t0, t0, 1	! block 10
	ret
beq_else.21586:
	lw	t0, -4(sp)	! block 11
	lw	t0, 24(t0)	! block 11
	ret
beq_else.21581:
	bne	t0, t1, beq_else.21587
	lw	t0, -4(sp)	! block 12
	lw	t0, 16(t0)	! block 12
	flw	f3, 0(t0)	! block 12
	fmul	f0, f3, f0	! block 12
	flw	f3, 4(t0)	! block 12
	fmul	f1, f3, f1	! block 12
	fadd	f0, f0, f1	! block 12
	flw	f1, 8(t0)	! block 12
	fmul	f1, f1, f2	! block 12
	fadd	f0, f0, f1	! block 12
	lw	t0, -4(sp)	! block 12
	lw	t1, 24(t0)	! block 12
	fisneg	t0, f0	! block 12
	xor	t0, t1, t0	! block 12
	xori	t0, t0, 1	! block 12
	ret
beq_else.21587:
	lw	t0, -4(sp)	! block 13
	subi	sp, sp, 8	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, quadratic.2699	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 8	! block 13
	lw	t0, -4(sp)	! block 13
	lw	t1, 4(t0)	! block 13
	li	t0, 3	! block 13
	bne	t1, t0, beq_else.21588
	la	tmp, l.14404
	flw	f1, 0(tmp)	! block 14
	fsub	f0, f0, f1	! block 14
	jal	zero, beq_cont.21589
beq_else.21588:
beq_cont.21589:
	lw	t0, -4(sp)	! block 16
	lw	t1, 24(t0)	! block 16
	fisneg	t0, f0	! block 16
	xor	t0, t1, t0	! block 16
	xori	t0, t0, 1	! block 16
	ret
check_all_inside.2801:
	fsw	f2, -4(sp)	! block 1
	fsw	f1, -8(sp)	! block 1
	fsw	f0, -12(sp)	! block 1
	sw	t1, -16(sp)	! block 1
	sw	t0, -20(sp)	! block 1
	sw	t6, -24(sp)	! block 1
	lw	t0, -24(sp)	! block 1
	lw	t0, 4(t0)	! block 1
	sw	t0, -28(sp)	! block 1
	lw	t0, -20(sp)	! block 1
	slli	t1, t0, 2	! block 1
	lw	t0, -16(sp)	! block 1
	add	t0, t0, t1	! block 1
	lw	t1, 0(t0)	! block 1
	li	t0, -1	! block 1
	bne	t1, t0, beq_else.21590
	li	t0, 1	! block 2
	ret
beq_else.21590:
	slli	t1, t1, 2	! block 3
	lw	t0, -28(sp)	! block 3
	add	t0, t0, t1	! block 3
	lw	t0, 0(t0)	! block 3
	sw	t0, -32(sp)	! block 3
	lw	t0, -32(sp)	! block 3
	lw	t0, 20(t0)	! block 3
	flw	f0, 0(t0)	! block 3
	flw	f1, -12(sp)	! block 3
	fsub	f0, f1, f0	! block 3
	lw	t0, -32(sp)	! block 3
	lw	t0, 20(t0)	! block 3
	li	t1, 1	! block 3
	flw	f1, 4(t0)	! block 3
	flw	f2, -8(sp)	! block 3
	fsub	f1, f2, f1	! block 3
	lw	t0, -32(sp)	! block 3
	lw	t2, 20(t0)	! block 3
	li	t0, 2	! block 3
	flw	f2, 8(t2)	! block 3
	flw	f3, -4(sp)	! block 3
	fsub	f2, f3, f2	! block 3
	lw	t2, -32(sp)	! block 3
	lw	t2, 4(t2)	! block 3
	bne	t2, t1, beq_else.21591
	fabs	f0, f0	! block 4
	lw	t0, -32(sp)	! block 4
	lw	t0, 16(t0)	! block 4
	flw	f3, 0(t0)	! block 4
	fless	t0, f0, f3	! block 4
	li	t1, 0	! block 4
	bne	t0, t1, beq_else.21593
	li	t0, 0	! block 6
	jal	zero, beq_cont.21594
beq_else.21593:
	fabs	f0, f1	! block 7
	lw	t0, -32(sp)	! block 7
	lw	t0, 16(t0)	! block 7
	flw	f1, 4(t0)	! block 7
	fless	t0, f0, f1	! block 7
	li	t1, 0	! block 7
	bne	t0, t1, beq_else.21595
	li	t0, 0	! block 8
	jal	zero, beq_cont.21596
beq_else.21595:
	fabs	f0, f2	! block 9
	lw	t0, -32(sp)	! block 9
	lw	t0, 16(t0)	! block 9
	flw	f1, 8(t0)	! block 9
	fless	t0, f0, f1	! block 9
beq_cont.21596:
beq_cont.21594:
	li	t1, 0	! block 11
	bne	t0, t1, beq_else.21597
	lw	t0, -32(sp)	! block 12
	lw	t0, 24(t0)	! block 12
	xori	t0, t0, 1	! block 12
	jal	zero, beq_cont.21598
beq_else.21597:
	lw	t0, -32(sp)	! block 13
	lw	t0, 24(t0)	! block 13
beq_cont.21598:
	jal	zero, beq_cont.21592
beq_else.21591:
	bne	t2, t0, beq_else.21599
	lw	t0, -32(sp)	! block 15
	lw	t0, 16(t0)	! block 15
	flw	f3, 0(t0)	! block 15
	fmul	f0, f3, f0	! block 15
	flw	f3, 4(t0)	! block 15
	fmul	f1, f3, f1	! block 15
	fadd	f0, f0, f1	! block 15
	flw	f1, 8(t0)	! block 15
	fmul	f1, f1, f2	! block 15
	fadd	f0, f0, f1	! block 15
	lw	t0, -32(sp)	! block 15
	lw	t1, 24(t0)	! block 15
	fisneg	t0, f0	! block 15
	xor	t0, t1, t0	! block 15
	xori	t0, t0, 1	! block 15
	jal	zero, beq_cont.21600
beq_else.21599:
	lw	t0, -32(sp)	! block 16
	subi	sp, sp, 40	! block 16
	sw	ra, 0(sp)	! block 16
	jal	ra, quadratic.2699	! block 16
	lw	ra, 0(sp)	! block 16
	addi	sp, sp, 40	! block 16
	lw	t0, -32(sp)	! block 16
	lw	t1, 4(t0)	! block 16
	li	t0, 3	! block 16
	bne	t1, t0, beq_else.21601
	la	tmp, l.14404
	flw	f1, 0(tmp)	! block 17
	fsub	f0, f0, f1	! block 17
	jal	zero, beq_cont.21602
beq_else.21601:
beq_cont.21602:
	lw	t0, -32(sp)	! block 19
	lw	t1, 24(t0)	! block 19
	fisneg	t0, f0	! block 19
	xor	t0, t1, t0	! block 19
	xori	t0, t0, 1	! block 19
beq_cont.21600:
beq_cont.21592:
	li	t1, 0	! block 21
	bne	t0, t1, beq_else.21603
	lw	t0, -20(sp)	! block 22
	addi	t0, t0, 1	! block 22
	sw	t0, -36(sp)	! block 22
	lw	t0, -36(sp)	! block 22
	slli	t1, t0, 2	! block 22
	lw	t0, -16(sp)	! block 22
	add	t0, t0, t1	! block 22
	lw	t1, 0(t0)	! block 22
	li	t0, -1	! block 22
	bne	t1, t0, beq_else.21604
	li	t0, 1	! block 24
	ret
beq_else.21604:
	slli	t1, t1, 2	! block 25
	lw	t0, -28(sp)	! block 25
	add	t0, t0, t1	! block 25
	lw	t0, 0(t0)	! block 25
	flw	f0, -12(sp)	! block 25
	flw	f1, -8(sp)	! block 25
	flw	f2, -4(sp)	! block 25
	subi	sp, sp, 40	! block 25
	sw	ra, 0(sp)	! block 25
	jal	ra, is_outside.2796	! block 25
	lw	ra, 0(sp)	! block 25
	addi	sp, sp, 40	! block 25
	li	t1, 0	! block 25
	bne	t0, t1, beq_else.21605
	lw	t0, -36(sp)	! block 26
	addi	t0, t0, 1	! block 26
	lw	t6, -24(sp)	! block 26
	lw	t1, -16(sp)	! block 26
	flw	f0, -12(sp)	! block 26
	flw	f1, -8(sp)	! block 26
	flw	f2, -4(sp)	! block 26
	lw	tmp, 0(t6)	! block 26
	jalr	zero, tmp, 0	! block 26
beq_else.21605:
	li	t0, 0	! block 27
	ret
beq_else.21603:
	li	t0, 0	! block 23
	ret
shadow_check_and_group.2807:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	t1, -12(sp)	! block 1
	sw	t0, -16(sp)	! block 1
	mv	s1, t6	! block 1
	lw	t0, 36(s1)	! block 1
	sw	t0, -20(sp)	! block 1
	lw	t1, 32(s1)	! block 1
	lw	t6, 28(s1)	! block 1
	lw	t0, 24(s1)	! block 1
	sw	t0, -24(sp)	! block 1
	lw	t0, 20(s1)	! block 1
	sw	t0, -28(sp)	! block 1
	lw	t0, 16(s1)	! block 1
	sw	t0, -32(sp)	! block 1
	lw	s2, 12(s1)	! block 1
	lw	t2, 8(s1)	! block 1
	lw	t0, 4(s1)	! block 1
	sw	t0, -36(sp)	! block 1
	lw	t0, -16(sp)	! block 1
	slli	t3, t0, 2	! block 1
	lw	t0, -12(sp)	! block 1
	add	t0, t0, t3	! block 1
	lw	t0, 0(t0)	! block 1
	sw	t0, -40(sp)	! block 1
	li	t0, -1	! block 1
	lw	t3, -40(sp)	! block 1
	bne	t3, t0, beq_else.21606
	li	t0, 0	! block 2
	lw	s1, -8(sp)	! block 2
	lw	s2, -4(sp)	! block 2
	ret
beq_else.21606:
	lw	t0, -40(sp)	! block 3
	slli	t3, t0, 2	! block 3
	lw	t0, -28(sp)	! block 3
	add	t0, t0, t3	! block 3
	lw	t0, 0(t0)	! block 3
	flw	f0, 0(s2)	! block 3
	lw	t3, 20(t0)	! block 3
	flw	f1, 0(t3)	! block 3
	fsub	f0, f0, f1	! block 3
	li	t3, 1	! block 3
	flw	f1, 4(s2)	! block 3
	lw	t4, 20(t0)	! block 3
	flw	f2, 4(t4)	! block 3
	fsub	f1, f1, f2	! block 3
	li	t4, 2	! block 3
	flw	f2, 8(s2)	! block 3
	lw	t5, 20(t0)	! block 3
	flw	f3, 8(t5)	! block 3
	fsub	f2, f2, f3	! block 3
	lw	t5, -40(sp)	! block 3
	slli	t5, t5, 2	! block 3
	add	t2, t2, t5	! block 3
	lw	t2, 0(t2)	! block 3
	lw	t5, 4(t0)	! block 3
	bne	t5, t3, beq_else.21607
	lw	t1, -20(sp)	! block 4
	subi	sp, sp, 48	! block 4
	sw	ra, 0(sp)	! block 4
	lw	tmp, 0(t6)	! block 4
	jalr	ra, tmp, 0	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 48	! block 4
	jal	zero, beq_cont.21608
beq_else.21607:
	bne	t5, t4, beq_else.21609
	flw	f3, 0(t2)	! block 6
	fisneg	t0, f3	! block 6
	li	t1, 0	! block 6
	bne	t0, t1, beq_else.21611
	li	t0, 0	! block 8
	jal	zero, beq_cont.21612
beq_else.21611:
	flw	f3, 4(t2)	! block 9
	fmul	f0, f3, f0	! block 9
	flw	f3, 8(t2)	! block 9
	fmul	f1, f3, f1	! block 9
	fadd	f0, f0, f1	! block 9
	flw	f1, 12(t2)	! block 9
	fmul	f1, f1, f2	! block 9
	fadd	f0, f0, f1	! block 9
	lw	t0, -24(sp)	! block 9
	fsw	f0, 0(t0)	! block 9
	li	t0, 1	! block 9
beq_cont.21612:
	jal	zero, beq_cont.21610
beq_else.21609:
	mv	t6, t1	! block 7
	mv	t1, t2	! block 7
	subi	sp, sp, 48	! block 7
	sw	ra, 0(sp)	! block 7
	lw	tmp, 0(t6)	! block 7
	jalr	ra, tmp, 0	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 48	! block 7
beq_cont.21610:
beq_cont.21608:
	li	t2, 0	! block 12
	lw	t1, -24(sp)	! block 12
	flw	f1, 0(t1)	! block 12
	bne	t0, t2, beq_else.21613
	li	t0, 0	! block 13
	jal	zero, beq_cont.21614
beq_else.21613:
	la	tmp, l.15092
	flw	f0, 0(tmp)	! block 14
	fless	t0, f1, f0	! block 14
beq_cont.21614:
	li	t2, 0	! block 15
	bne	t0, t2, beq_else.21615
	lw	t0, -40(sp)	! block 16
	slli	t1, t0, 2	! block 16
	lw	t0, -28(sp)	! block 16
	add	t0, t0, t1	! block 16
	lw	t0, 0(t0)	! block 16
	lw	t0, 24(t0)	! block 16
	bne	t0, t2, beq_else.21616
	li	t0, 0	! block 18
	lw	s1, -8(sp)	! block 18
	lw	s2, -4(sp)	! block 18
	ret
beq_else.21616:
	lw	t0, -16(sp)	! block 19
	addi	t0, t0, 1	! block 19
	mv	t6, s1	! block 19
	lw	t1, -12(sp)	! block 19
	lw	s1, -8(sp)	! block 19
	lw	s2, -4(sp)	! block 19
	lw	tmp, 0(t6)	! block 19
	jalr	zero, tmp, 0	! block 19
beq_else.21615:
	la	tmp, l.15093
	flw	f0, 0(tmp)	! block 17
	fadd	f2, f0, f1	! block 17
	lw	t0, -32(sp)	! block 17
	flw	f0, 0(t0)	! block 17
	fmul	f0, f0, f2	! block 17
	flw	f1, 0(s2)	! block 17
	fadd	f0, f0, f1	! block 17
	fsw	f0, -44(sp)	! block 17
	lw	t0, -32(sp)	! block 17
	flw	f0, 4(t0)	! block 17
	fmul	f0, f0, f2	! block 17
	flw	f1, 4(s2)	! block 17
	fadd	f0, f0, f1	! block 17
	fsw	f0, -48(sp)	! block 17
	lw	t0, -32(sp)	! block 17
	flw	f0, 8(t0)	! block 17
	fmul	f0, f0, f2	! block 17
	flw	f1, 8(s2)	! block 17
	fadd	f0, f0, f1	! block 17
	fsw	f0, -52(sp)	! block 17
	lw	t0, -12(sp)	! block 17
	lw	t1, 0(t0)	! block 17
	li	t0, -1	! block 17
	bne	t1, t0, beq_else.21617
	li	t0, 1	! block 20
	jal	zero, beq_cont.21618
beq_else.21617:
	slli	t1, t1, 2	! block 21
	lw	t0, -28(sp)	! block 21
	add	t0, t0, t1	! block 21
	lw	t0, 0(t0)	! block 21
	flw	f0, -44(sp)	! block 21
	flw	f1, -48(sp)	! block 21
	flw	f2, -52(sp)	! block 21
	subi	sp, sp, 56	! block 21
	sw	ra, 0(sp)	! block 21
	jal	ra, is_outside.2796	! block 21
	lw	ra, 0(sp)	! block 21
	addi	sp, sp, 56	! block 21
	li	t1, 0	! block 21
	bne	t0, t1, beq_else.21619
	li	t0, 1	! block 22
	lw	t6, -36(sp)	! block 22
	lw	t1, -12(sp)	! block 22
	flw	f0, -44(sp)	! block 22
	flw	f1, -48(sp)	! block 22
	flw	f2, -52(sp)	! block 22
	subi	sp, sp, 56	! block 22
	sw	ra, 0(sp)	! block 22
	lw	tmp, 0(t6)	! block 22
	jalr	ra, tmp, 0	! block 22
	lw	ra, 0(sp)	! block 22
	addi	sp, sp, 56	! block 22
	jal	zero, beq_cont.21620
beq_else.21619:
	li	t0, 0	! block 23
beq_cont.21620:
beq_cont.21618:
	li	t1, 0	! block 25
	bne	t0, t1, beq_else.21621
	lw	t0, -16(sp)	! block 26
	addi	t0, t0, 1	! block 26
	mv	t6, s1	! block 26
	lw	t1, -12(sp)	! block 26
	lw	s1, -8(sp)	! block 26
	lw	s2, -4(sp)	! block 26
	lw	tmp, 0(t6)	! block 26
	jalr	zero, tmp, 0	! block 26
beq_else.21621:
	li	t0, 1	! block 27
	lw	s1, -8(sp)	! block 27
	lw	s2, -4(sp)	! block 27
	ret
shadow_check_one_or_group.2810:
	sw	t1, -4(sp)	! block 1
	sw	t0, -8(sp)	! block 1
	sw	t6, -12(sp)	! block 1
	lw	t0, -12(sp)	! block 1
	lw	t0, 8(t0)	! block 1
	sw	t0, -16(sp)	! block 1
	lw	t0, -12(sp)	! block 1
	lw	t0, 4(t0)	! block 1
	sw	t0, -20(sp)	! block 1
	lw	t0, -8(sp)	! block 1
	slli	t1, t0, 2	! block 1
	lw	t0, -4(sp)	! block 1
	add	t0, t0, t1	! block 1
	lw	t1, 0(t0)	! block 1
	li	t0, -1	! block 1
	bne	t1, t0, beq_else.21622
	li	t0, 0	! block 2
	ret
beq_else.21622:
	slli	t1, t1, 2	! block 3
	lw	t0, -20(sp)	! block 3
	add	t0, t0, t1	! block 3
	lw	t1, 0(t0)	! block 3
	li	t0, 0	! block 3
	lw	t6, -16(sp)	! block 3
	subi	sp, sp, 24	! block 3
	sw	ra, 0(sp)	! block 3
	lw	tmp, 0(t6)	! block 3
	jalr	ra, tmp, 0	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 24	! block 3
	li	t2, 0	! block 3
	bne	t0, t2, beq_else.21623
	lw	t0, -8(sp)	! block 4
	addi	t0, t0, 1	! block 4
	sw	t0, -24(sp)	! block 4
	lw	t0, -24(sp)	! block 4
	slli	t1, t0, 2	! block 4
	lw	t0, -4(sp)	! block 4
	add	t0, t0, t1	! block 4
	lw	t1, 0(t0)	! block 4
	li	t0, -1	! block 4
	bne	t1, t0, beq_else.21624
	li	t0, 0	! block 6
	ret
beq_else.21624:
	slli	t1, t1, 2	! block 7
	lw	t0, -20(sp)	! block 7
	add	t0, t0, t1	! block 7
	lw	t1, 0(t0)	! block 7
	lw	t6, -16(sp)	! block 7
	mv	t0, t2	! block 7
	subi	sp, sp, 32	! block 7
	sw	ra, 0(sp)	! block 7
	lw	tmp, 0(t6)	! block 7
	jalr	ra, tmp, 0	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 32	! block 7
	li	t2, 0	! block 7
	bne	t0, t2, beq_else.21625
	lw	t0, -24(sp)	! block 8
	addi	t0, t0, 1	! block 8
	sw	t0, -28(sp)	! block 8
	lw	t0, -28(sp)	! block 8
	slli	t1, t0, 2	! block 8
	lw	t0, -4(sp)	! block 8
	add	t0, t0, t1	! block 8
	lw	t1, 0(t0)	! block 8
	li	t0, -1	! block 8
	bne	t1, t0, beq_else.21626
	li	t0, 0	! block 10
	ret
beq_else.21626:
	slli	t1, t1, 2	! block 11
	lw	t0, -20(sp)	! block 11
	add	t0, t0, t1	! block 11
	lw	t1, 0(t0)	! block 11
	lw	t6, -16(sp)	! block 11
	mv	t0, t2	! block 11
	subi	sp, sp, 32	! block 11
	sw	ra, 0(sp)	! block 11
	lw	tmp, 0(t6)	! block 11
	jalr	ra, tmp, 0	! block 11
	lw	ra, 0(sp)	! block 11
	addi	sp, sp, 32	! block 11
	li	t2, 0	! block 11
	bne	t0, t2, beq_else.21627
	lw	t0, -28(sp)	! block 12
	addi	t0, t0, 1	! block 12
	sw	t0, -32(sp)	! block 12
	lw	t0, -32(sp)	! block 12
	slli	t1, t0, 2	! block 12
	lw	t0, -4(sp)	! block 12
	add	t0, t0, t1	! block 12
	lw	t1, 0(t0)	! block 12
	li	t0, -1	! block 12
	bne	t1, t0, beq_else.21628
	li	t0, 0	! block 14
	ret
beq_else.21628:
	slli	t1, t1, 2	! block 15
	lw	t0, -20(sp)	! block 15
	add	t0, t0, t1	! block 15
	lw	t1, 0(t0)	! block 15
	lw	t6, -16(sp)	! block 15
	mv	t0, t2	! block 15
	subi	sp, sp, 40	! block 15
	sw	ra, 0(sp)	! block 15
	lw	tmp, 0(t6)	! block 15
	jalr	ra, tmp, 0	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 40	! block 15
	li	t1, 0	! block 15
	bne	t0, t1, beq_else.21629
	lw	t0, -32(sp)	! block 16
	addi	t0, t0, 1	! block 16
	lw	t6, -12(sp)	! block 16
	lw	t1, -4(sp)	! block 16
	lw	tmp, 0(t6)	! block 16
	jalr	zero, tmp, 0	! block 16
beq_else.21629:
	li	t0, 1	! block 17
	ret
beq_else.21627:
	li	t0, 1	! block 13
	ret
beq_else.21625:
	li	t0, 1	! block 9
	ret
beq_else.21623:
	li	t0, 1	! block 5
	ret
shadow_check_one_or_matrix.2813:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
	sw	t1, -16(sp)	! block 1
	sw	t0, -20(sp)	! block 1
	mv	s0, t6	! block 1
	lw	t0, 40(s0)	! block 1
	sw	t0, -24(sp)	! block 1
	lw	t6, 36(s0)	! block 1
	lw	t0, 32(s0)	! block 1
	sw	t0, -28(sp)	! block 1
	lw	t0, 28(s0)	! block 1
	sw	t0, -32(sp)	! block 1
	lw	t0, 24(s0)	! block 1
	sw	t0, -36(sp)	! block 1
	lw	s2, 20(s0)	! block 1
	lw	t3, 16(s0)	! block 1
	lw	t2, 12(s0)	! block 1
	lw	t1, 8(s0)	! block 1
	lw	t0, 4(s0)	! block 1
	sw	t0, -40(sp)	! block 1
	lw	t0, -20(sp)	! block 1
	slli	t4, t0, 2	! block 1
	lw	t0, -16(sp)	! block 1
	add	t0, t0, t4	! block 1
	lw	s1, 0(t0)	! block 1
	lw	t5, 0(s1)	! block 1
	li	t0, -1	! block 1
	bne	t5, t0, beq_else.21630
	li	t0, 0	! block 2
	lw	s0, -12(sp)	! block 2
	lw	s1, -8(sp)	! block 2
	lw	s2, -4(sp)	! block 2
	ret
beq_else.21630:
	li	t0, 99	! block 3
	bne	t5, t0, beq_else.21631
	li	t1, 1	! block 4
	jal	zero, beq_cont.21632
beq_else.21631:
	slli	t0, t5, 2	! block 5
	add	t0, t3, t0	! block 5
	lw	t0, 0(t0)	! block 5
	flw	f0, 0(t2)	! block 5
	lw	t3, 20(t0)	! block 5
	flw	f1, 0(t3)	! block 5
	fsub	f0, f0, f1	! block 5
	li	t3, 1	! block 5
	flw	f1, 4(t2)	! block 5
	lw	t4, 20(t0)	! block 5
	flw	f2, 4(t4)	! block 5
	fsub	f1, f1, f2	! block 5
	li	t4, 2	! block 5
	flw	f2, 8(t2)	! block 5
	lw	t2, 20(t0)	! block 5
	flw	f3, 8(t2)	! block 5
	fsub	f2, f2, f3	! block 5
	slli	t2, t5, 2	! block 5
	add	t1, t1, t2	! block 5
	lw	t2, 0(t1)	! block 5
	lw	t1, 4(t0)	! block 5
	bne	t1, t3, beq_else.21633
	lw	t6, -28(sp)	! block 6
	lw	t1, -24(sp)	! block 6
	subi	sp, sp, 48	! block 6
	sw	ra, 0(sp)	! block 6
	lw	tmp, 0(t6)	! block 6
	jalr	ra, tmp, 0	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 48	! block 6
	jal	zero, beq_cont.21634
beq_else.21633:
	bne	t1, t4, beq_else.21635
	flw	f3, 0(t2)	! block 8
	fisneg	t0, f3	! block 8
	li	t1, 0	! block 8
	bne	t0, t1, beq_else.21637
	li	t0, 0	! block 10
	jal	zero, beq_cont.21638
beq_else.21637:
	flw	f3, 4(t2)	! block 11
	fmul	f0, f3, f0	! block 11
	flw	f3, 8(t2)	! block 11
	fmul	f1, f3, f1	! block 11
	fadd	f0, f0, f1	! block 11
	flw	f1, 12(t2)	! block 11
	fmul	f1, f1, f2	! block 11
	fadd	f0, f0, f1	! block 11
	lw	t0, -32(sp)	! block 11
	fsw	f0, 0(t0)	! block 11
	li	t0, 1	! block 11
beq_cont.21638:
	jal	zero, beq_cont.21636
beq_else.21635:
	mv	t1, t2	! block 9
	subi	sp, sp, 48	! block 9
	sw	ra, 0(sp)	! block 9
	lw	tmp, 0(t6)	! block 9
	jalr	ra, tmp, 0	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 48	! block 9
beq_cont.21636:
beq_cont.21634:
	li	t1, 0	! block 14
	bne	t0, t1, beq_else.21639
	li	t1, 0	! block 15
	jal	zero, beq_cont.21640
beq_else.21639:
	lw	t0, -32(sp)	! block 16
	flw	f0, 0(t0)	! block 16
	la	tmp, l.15127
	flw	f1, 0(tmp)	! block 16
	fless	t1, f0, f1	! block 16
	li	t0, 0	! block 16
	bne	t1, t0, beq_else.21641
	li	t1, 0	! block 17
	jal	zero, beq_cont.21642
beq_else.21641:
	lw	t2, 4(s1)	! block 18
	li	t1, -1	! block 18
	bne	t2, t1, beq_else.21643
	li	t0, 0	! block 19
	jal	zero, beq_cont.21644
beq_else.21643:
	slli	t2, t2, 2	! block 20
	lw	t1, -40(sp)	! block 20
	add	t1, t1, t2	! block 20
	lw	t1, 0(t1)	! block 20
	mv	t6, s2	! block 20
	subi	sp, sp, 48	! block 20
	sw	ra, 0(sp)	! block 20
	lw	tmp, 0(t6)	! block 20
	jalr	ra, tmp, 0	! block 20
	lw	ra, 0(sp)	! block 20
	addi	sp, sp, 48	! block 20
	li	t2, 0	! block 20
	bne	t0, t2, beq_else.21645
	lw	t1, 8(s1)	! block 21
	li	t0, -1	! block 21
	bne	t1, t0, beq_else.21647
	li	t0, 0	! block 23
	jal	zero, beq_cont.21648
beq_else.21647:
	slli	t1, t1, 2	! block 24
	lw	t0, -40(sp)	! block 24
	add	t0, t0, t1	! block 24
	lw	t1, 0(t0)	! block 24
	mv	t6, s2	! block 24
	mv	t0, t2	! block 24
	subi	sp, sp, 48	! block 24
	sw	ra, 0(sp)	! block 24
	lw	tmp, 0(t6)	! block 24
	jalr	ra, tmp, 0	! block 24
	lw	ra, 0(sp)	! block 24
	addi	sp, sp, 48	! block 24
	li	t2, 0	! block 24
	bne	t0, t2, beq_else.21649
	lw	t1, 12(s1)	! block 25
	li	t0, -1	! block 25
	bne	t1, t0, beq_else.21651
	li	t0, 0	! block 27
	jal	zero, beq_cont.21652
beq_else.21651:
	slli	t1, t1, 2	! block 28
	lw	t0, -40(sp)	! block 28
	add	t0, t0, t1	! block 28
	lw	t1, 0(t0)	! block 28
	mv	t6, s2	! block 28
	mv	t0, t2	! block 28
	subi	sp, sp, 48	! block 28
	sw	ra, 0(sp)	! block 28
	lw	tmp, 0(t6)	! block 28
	jalr	ra, tmp, 0	! block 28
	lw	ra, 0(sp)	! block 28
	addi	sp, sp, 48	! block 28
	li	t1, 0	! block 28
	bne	t0, t1, beq_else.21653
	li	t0, 4	! block 29
	lw	t6, -36(sp)	! block 29
	mv	t1, s1	! block 29
	subi	sp, sp, 48	! block 29
	sw	ra, 0(sp)	! block 29
	lw	tmp, 0(t6)	! block 29
	jalr	ra, tmp, 0	! block 29
	lw	ra, 0(sp)	! block 29
	addi	sp, sp, 48	! block 29
	jal	zero, beq_cont.21654
beq_else.21653:
	li	t0, 1	! block 30
beq_cont.21654:
beq_cont.21652:
	jal	zero, beq_cont.21650
beq_else.21649:
	li	t0, 1	! block 26
beq_cont.21650:
beq_cont.21648:
	jal	zero, beq_cont.21646
beq_else.21645:
	li	t0, 1	! block 22
beq_cont.21646:
beq_cont.21644:
	li	t1, 0	! block 36
	bne	t0, t1, beq_else.21655
	li	t1, 0	! block 37
	jal	zero, beq_cont.21656
beq_else.21655:
	li	t1, 1	! block 38
beq_cont.21656:
beq_cont.21642:
beq_cont.21640:
beq_cont.21632:
	li	t0, 0	! block 42
	bne	t1, t0, beq_else.21657
	lw	t0, -20(sp)	! block 43
	addi	t0, t0, 1	! block 43
	mv	t6, s0	! block 43
	lw	t1, -16(sp)	! block 43
	lw	s0, -12(sp)	! block 43
	lw	s1, -8(sp)	! block 43
	lw	s2, -4(sp)	! block 43
	lw	tmp, 0(t6)	! block 43
	jalr	zero, tmp, 0	! block 43
beq_else.21657:
	lw	t2, 4(s1)	! block 44
	li	t1, -1	! block 44
	bne	t2, t1, beq_else.21658
	li	t0, 0	! block 45
	jal	zero, beq_cont.21659
beq_else.21658:
	slli	t2, t2, 2	! block 46
	lw	t1, -40(sp)	! block 46
	add	t1, t1, t2	! block 46
	lw	t1, 0(t1)	! block 46
	mv	t6, s2	! block 46
	subi	sp, sp, 48	! block 46
	sw	ra, 0(sp)	! block 46
	lw	tmp, 0(t6)	! block 46
	jalr	ra, tmp, 0	! block 46
	lw	ra, 0(sp)	! block 46
	addi	sp, sp, 48	! block 46
	li	t2, 0	! block 46
	bne	t0, t2, beq_else.21660
	lw	t1, 8(s1)	! block 47
	li	t0, -1	! block 47
	bne	t1, t0, beq_else.21662
	li	t0, 0	! block 49
	jal	zero, beq_cont.21663
beq_else.21662:
	slli	t1, t1, 2	! block 50
	lw	t0, -40(sp)	! block 50
	add	t0, t0, t1	! block 50
	lw	t1, 0(t0)	! block 50
	mv	t6, s2	! block 50
	mv	t0, t2	! block 50
	subi	sp, sp, 48	! block 50
	sw	ra, 0(sp)	! block 50
	lw	tmp, 0(t6)	! block 50
	jalr	ra, tmp, 0	! block 50
	lw	ra, 0(sp)	! block 50
	addi	sp, sp, 48	! block 50
	li	t2, 0	! block 50
	bne	t0, t2, beq_else.21664
	lw	t1, 12(s1)	! block 51
	li	t0, -1	! block 51
	bne	t1, t0, beq_else.21666
	li	t0, 0	! block 53
	jal	zero, beq_cont.21667
beq_else.21666:
	slli	t1, t1, 2	! block 54
	lw	t0, -40(sp)	! block 54
	add	t0, t0, t1	! block 54
	lw	t1, 0(t0)	! block 54
	mv	t6, s2	! block 54
	mv	t0, t2	! block 54
	subi	sp, sp, 48	! block 54
	sw	ra, 0(sp)	! block 54
	lw	tmp, 0(t6)	! block 54
	jalr	ra, tmp, 0	! block 54
	lw	ra, 0(sp)	! block 54
	addi	sp, sp, 48	! block 54
	li	t1, 0	! block 54
	bne	t0, t1, beq_else.21668
	li	t0, 4	! block 55
	lw	t6, -36(sp)	! block 55
	mv	t1, s1	! block 55
	subi	sp, sp, 48	! block 55
	sw	ra, 0(sp)	! block 55
	lw	tmp, 0(t6)	! block 55
	jalr	ra, tmp, 0	! block 55
	lw	ra, 0(sp)	! block 55
	addi	sp, sp, 48	! block 55
	jal	zero, beq_cont.21669
beq_else.21668:
	li	t0, 1	! block 56
beq_cont.21669:
beq_cont.21667:
	jal	zero, beq_cont.21665
beq_else.21664:
	li	t0, 1	! block 52
beq_cont.21665:
beq_cont.21663:
	jal	zero, beq_cont.21661
beq_else.21660:
	li	t0, 1	! block 48
beq_cont.21661:
beq_cont.21659:
	li	t1, 0	! block 62
	bne	t0, t1, beq_else.21670
	lw	t0, -20(sp)	! block 63
	addi	t0, t0, 1	! block 63
	mv	t6, s0	! block 63
	lw	t1, -16(sp)	! block 63
	lw	s0, -12(sp)	! block 63
	lw	s1, -8(sp)	! block 63
	lw	s2, -4(sp)	! block 63
	lw	tmp, 0(t6)	! block 63
	jalr	zero, tmp, 0	! block 63
beq_else.21670:
	li	t0, 1	! block 64
	lw	s0, -12(sp)	! block 64
	lw	s1, -8(sp)	! block 64
	lw	s2, -4(sp)	! block 64
	ret
solve_each_element.2816:
	fsw	f15, -4(sp)	! block 1
	fsw	f14, -8(sp)	! block 1
	fsw	f13, -12(sp)	! block 1
	fsw	f12, -16(sp)	! block 1
	sw	s2, -20(sp)	! block 1
	sw	s1, -24(sp)	! block 1
	sw	s0, -28(sp)	! block 1
	mv	s0, t2	! block 1
	sw	t1, -32(sp)	! block 1
	sw	t0, -36(sp)	! block 1
	mv	s1, t6	! block 1
	lw	t0, 44(s1)	! block 1
	sw	t0, -40(sp)	! block 1
	lw	t0, 40(s1)	! block 1
	sw	t0, -44(sp)	! block 1
	lw	t6, 36(s1)	! block 1
	lw	t0, 32(s1)	! block 1
	lw	t1, 28(s1)	! block 1
	sw	t1, -48(sp)	! block 1
	lw	t1, 24(s1)	! block 1
	sw	t1, -52(sp)	! block 1
	lw	t1, 20(s1)	! block 1
	sw	t1, -56(sp)	! block 1
	lw	t1, 16(s1)	! block 1
	sw	t1, -60(sp)	! block 1
	lw	t1, 12(s1)	! block 1
	sw	t1, -64(sp)	! block 1
	lw	t1, 8(s1)	! block 1
	sw	t1, -68(sp)	! block 1
	lw	t1, 4(s1)	! block 1
	sw	t1, -72(sp)	! block 1
	lw	t1, -36(sp)	! block 1
	slli	t2, t1, 2	! block 1
	lw	t1, -32(sp)	! block 1
	add	t1, t1, t2	! block 1
	lw	t1, 0(t1)	! block 1
	sw	t1, -76(sp)	! block 1
	li	t1, -1	! block 1
	lw	t2, -76(sp)	! block 1
	bne	t2, t1, beq_else.21671
	flw	f12, -16(sp)	! block 2
	flw	f13, -12(sp)	! block 2
	flw	f14, -8(sp)	! block 2
	flw	f15, -4(sp)	! block 2
	lw	s0, -28(sp)	! block 2
	lw	s1, -24(sp)	! block 2
	lw	s2, -20(sp)	! block 2
	ret
beq_else.21671:
	lw	t1, -76(sp)	! block 3
	slli	t2, t1, 2	! block 3
	lw	t1, -56(sp)	! block 3
	add	t1, t1, t2	! block 3
	lw	s2, 0(t1)	! block 3
	li	t2, 0	! block 3
	lw	t1, -44(sp)	! block 3
	flw	f0, 0(t1)	! block 3
	lw	t1, 20(s2)	! block 3
	flw	f1, 0(t1)	! block 3
	fsub	f14, f0, f1	! block 3
	li	t3, 1	! block 3
	lw	t1, -44(sp)	! block 3
	flw	f0, 4(t1)	! block 3
	lw	t1, 20(s2)	! block 3
	flw	f1, 4(t1)	! block 3
	fsub	f13, f0, f1	! block 3
	li	t4, 2	! block 3
	lw	t1, -44(sp)	! block 3
	flw	f0, 8(t1)	! block 3
	lw	t1, 20(s2)	! block 3
	flw	f1, 8(t1)	! block 3
	fsub	f12, f0, f1	! block 3
	lw	t1, 4(s2)	! block 3
	bne	t1, t3, beq_else.21672
	lw	t6, -48(sp)	! block 4
	mv	t0, s2	! block 4
	mv	t1, s0	! block 4
	fmv	f0, f14	! block 4
	fmv	f1, f13	! block 4
	fmv	f2, f12	! block 4
	subi	sp, sp, 80	! block 4
	sw	ra, 0(sp)	! block 4
	lw	tmp, 0(t6)	! block 4
	jalr	ra, tmp, 0	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 80	! block 4
	li	t4, 0	! block 4
	bne	t0, t4, beq_else.21674
	li	t2, 1	! block 6
	li	t3, 2	! block 6
	lw	t6, -48(sp)	! block 6
	mv	t0, s2	! block 6
	mv	t1, s0	! block 6
	fmv	f0, f13	! block 6
	fmv	f1, f12	! block 6
	fmv	f2, f14	! block 6
	subi	sp, sp, 80	! block 6
	sw	ra, 0(sp)	! block 6
	lw	tmp, 0(t6)	! block 6
	jalr	ra, tmp, 0	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 80	! block 6
	li	t3, 0	! block 6
	bne	t0, t3, beq_else.21676
	li	t2, 2	! block 8
	li	t4, 1	! block 8
	lw	t6, -48(sp)	! block 8
	mv	t0, s2	! block 8
	mv	t1, s0	! block 8
	fmv	f0, f12	! block 8
	fmv	f1, f14	! block 8
	fmv	f2, f13	! block 8
	subi	sp, sp, 80	! block 8
	sw	ra, 0(sp)	! block 8
	lw	tmp, 0(t6)	! block 8
	jalr	ra, tmp, 0	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 80	! block 8
	li	t1, 0	! block 8
	bne	t0, t1, beq_else.21678
	li	s2, 0	! block 10
	jal	zero, beq_cont.21679
beq_else.21678:
	li	s2, 3	! block 11
beq_cont.21679:
	jal	zero, beq_cont.21677
beq_else.21676:
	li	s2, 2	! block 9
beq_cont.21677:
	jal	zero, beq_cont.21675
beq_else.21674:
	li	s2, 1	! block 7
beq_cont.21675:
	jal	zero, beq_cont.21673
beq_else.21672:
	bne	t1, t4, beq_else.21680
	mv	t0, s2	! block 15
	mv	t1, s0	! block 15
	fmv	f0, f14	! block 15
	fmv	f1, f13	! block 15
	fmv	f2, f12	! block 15
	subi	sp, sp, 80	! block 15
	sw	ra, 0(sp)	! block 15
	lw	tmp, 0(t6)	! block 15
	jalr	ra, tmp, 0	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 80	! block 15
	mv	s2, t0	! block 15
	jal	zero, beq_cont.21681
beq_else.21680:
	mv	t6, t0	! block 16
	mv	t0, s2	! block 16
	mv	t1, s0	! block 16
	fmv	f0, f14	! block 16
	fmv	f1, f13	! block 16
	fmv	f2, f12	! block 16
	subi	sp, sp, 80	! block 16
	sw	ra, 0(sp)	! block 16
	lw	tmp, 0(t6)	! block 16
	jalr	ra, tmp, 0	! block 16
	lw	ra, 0(sp)	! block 16
	addi	sp, sp, 80	! block 16
	mv	s2, t0	! block 16
beq_cont.21681:
beq_cont.21673:
	li	t1, 0	! block 18
	bne	s2, t1, beq_else.21682
	lw	t0, -76(sp)	! block 19
	slli	t2, t0, 2	! block 19
	lw	t0, -56(sp)	! block 19
	add	t0, t0, t2	! block 19
	lw	t0, 0(t0)	! block 19
	lw	t0, 24(t0)	! block 19
	bne	t0, t1, beq_else.21683
	flw	f12, -16(sp)	! block 21
	flw	f13, -12(sp)	! block 21
	flw	f14, -8(sp)	! block 21
	flw	f15, -4(sp)	! block 21
	lw	s0, -28(sp)	! block 21
	lw	s1, -24(sp)	! block 21
	lw	s2, -20(sp)	! block 21
	ret
beq_else.21683:
	lw	t0, -36(sp)	! block 22
	addi	t0, t0, 1	! block 22
	mv	t6, s1	! block 22
	lw	t1, -32(sp)	! block 22
	mv	t2, s0	! block 22
	flw	f12, -16(sp)	! block 22
	flw	f13, -12(sp)	! block 22
	flw	f14, -8(sp)	! block 22
	flw	f15, -4(sp)	! block 22
	lw	s0, -28(sp)	! block 22
	lw	s1, -24(sp)	! block 22
	lw	s2, -20(sp)	! block 22
	lw	tmp, 0(t6)	! block 22
	jalr	zero, tmp, 0	! block 22
beq_else.21682:
	lw	t0, -52(sp)	! block 20
	flw	f1, 0(t0)	! block 20
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 20
	fless	t0, f0, f1	! block 20
	li	t1, 0	! block 20
	bne	t0, t1, beq_else.21684
	jal	zero, beq_cont.21685
beq_else.21684:
	lw	t0, -40(sp)	! block 24
	flw	f0, 0(t0)	! block 24
	fless	t0, f1, f0	! block 24
	li	t1, 0	! block 24
	bne	t0, t1, beq_else.21686
	jal	zero, beq_cont.21687
beq_else.21686:
	la	tmp, l.15093
	flw	f0, 0(tmp)	! block 26
	fadd	f15, f0, f1	! block 26
	flw	f0, 0(s0)	! block 26
	fmul	f0, f0, f15	! block 26
	lw	t0, -44(sp)	! block 26
	flw	f1, 0(t0)	! block 26
	fadd	f14, f0, f1	! block 26
	flw	f0, 4(s0)	! block 26
	fmul	f0, f0, f15	! block 26
	lw	t0, -44(sp)	! block 26
	flw	f1, 4(t0)	! block 26
	fadd	f13, f0, f1	! block 26
	flw	f0, 8(s0)	! block 26
	fmul	f0, f0, f15	! block 26
	lw	t0, -44(sp)	! block 26
	flw	f1, 8(t0)	! block 26
	fadd	f12, f0, f1	! block 26
	lw	t0, -32(sp)	! block 26
	lw	t1, 0(t0)	! block 26
	li	t0, -1	! block 26
	bne	t1, t0, beq_else.21688
	li	t0, 1	! block 27
	jal	zero, beq_cont.21689
beq_else.21688:
	slli	t1, t1, 2	! block 28
	lw	t0, -56(sp)	! block 28
	add	t0, t0, t1	! block 28
	lw	t0, 0(t0)	! block 28
	fmv	f0, f14	! block 28
	fmv	f1, f13	! block 28
	fmv	f2, f12	! block 28
	subi	sp, sp, 80	! block 28
	sw	ra, 0(sp)	! block 28
	jal	ra, is_outside.2796	! block 28
	lw	ra, 0(sp)	! block 28
	addi	sp, sp, 80	! block 28
	li	t1, 0	! block 28
	bne	t0, t1, beq_else.21690
	li	t0, 1	! block 29
	lw	t6, -72(sp)	! block 29
	lw	t1, -32(sp)	! block 29
	fmv	f0, f14	! block 29
	fmv	f1, f13	! block 29
	fmv	f2, f12	! block 29
	subi	sp, sp, 80	! block 29
	sw	ra, 0(sp)	! block 29
	lw	tmp, 0(t6)	! block 29
	jalr	ra, tmp, 0	! block 29
	lw	ra, 0(sp)	! block 29
	addi	sp, sp, 80	! block 29
	jal	zero, beq_cont.21691
beq_else.21690:
	li	t0, 0	! block 30
beq_cont.21691:
beq_cont.21689:
	li	t1, 0	! block 32
	bne	t0, t1, beq_else.21692
	jal	zero, beq_cont.21693
beq_else.21692:
	lw	t0, -40(sp)	! block 34
	fsw	f15, 0(t0)	! block 34
	lw	t0, -64(sp)	! block 34
	fsw	f14, 0(t0)	! block 34
	lw	t0, -64(sp)	! block 34
	fsw	f13, 4(t0)	! block 34
	lw	t0, -64(sp)	! block 34
	fsw	f12, 8(t0)	! block 34
	lw	t1, -76(sp)	! block 34
	lw	t0, -68(sp)	! block 34
	sw	t1, 0(t0)	! block 34
	lw	t0, -60(sp)	! block 34
	sw	s2, 0(t0)	! block 34
beq_cont.21693:
beq_cont.21687:
beq_cont.21685:
	lw	t0, -36(sp)	! block 37
	addi	t0, t0, 1	! block 37
	mv	t6, s1	! block 37
	lw	t1, -32(sp)	! block 37
	mv	t2, s0	! block 37
	flw	f12, -16(sp)	! block 37
	flw	f13, -12(sp)	! block 37
	flw	f14, -8(sp)	! block 37
	flw	f15, -4(sp)	! block 37
	lw	s0, -28(sp)	! block 37
	lw	s1, -24(sp)	! block 37
	lw	s2, -20(sp)	! block 37
	lw	tmp, 0(t6)	! block 37
	jalr	zero, tmp, 0	! block 37
solve_one_or_network.2820:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	mv	s1, t2	! block 1
	mv	s2, t1	! block 1
	sw	t0, -12(sp)	! block 1
	sw	t6, -16(sp)	! block 1
	lw	t0, -16(sp)	! block 1
	lw	t0, 8(t0)	! block 1
	sw	t0, -20(sp)	! block 1
	lw	t0, -16(sp)	! block 1
	lw	t0, 4(t0)	! block 1
	sw	t0, -24(sp)	! block 1
	lw	t0, -12(sp)	! block 1
	slli	t0, t0, 2	! block 1
	add	t0, s2, t0	! block 1
	lw	t1, 0(t0)	! block 1
	li	t0, -1	! block 1
	bne	t1, t0, beq_else.21694
	lw	s1, -8(sp)	! block 2
	lw	s2, -4(sp)	! block 2
	ret
beq_else.21694:
	slli	t1, t1, 2	! block 3
	lw	t0, -24(sp)	! block 3
	add	t0, t0, t1	! block 3
	lw	t1, 0(t0)	! block 3
	li	t0, 0	! block 3
	lw	t6, -20(sp)	! block 3
	mv	t2, s1	! block 3
	subi	sp, sp, 32	! block 3
	sw	ra, 0(sp)	! block 3
	lw	tmp, 0(t6)	! block 3
	jalr	ra, tmp, 0	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 32	! block 3
	lw	t0, -12(sp)	! block 3
	addi	t0, t0, 1	! block 3
	sw	t0, -28(sp)	! block 3
	lw	t0, -28(sp)	! block 3
	slli	t0, t0, 2	! block 3
	add	t0, s2, t0	! block 3
	lw	t1, 0(t0)	! block 3
	li	t0, -1	! block 3
	bne	t1, t0, beq_else.21695
	lw	s1, -8(sp)	! block 4
	lw	s2, -4(sp)	! block 4
	ret
beq_else.21695:
	slli	t1, t1, 2	! block 5
	lw	t0, -24(sp)	! block 5
	add	t0, t0, t1	! block 5
	lw	t1, 0(t0)	! block 5
	li	t0, 0	! block 5
	lw	t6, -20(sp)	! block 5
	mv	t2, s1	! block 5
	subi	sp, sp, 32	! block 5
	sw	ra, 0(sp)	! block 5
	lw	tmp, 0(t6)	! block 5
	jalr	ra, tmp, 0	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 32	! block 5
	lw	t0, -28(sp)	! block 5
	addi	t0, t0, 1	! block 5
	sw	t0, -32(sp)	! block 5
	lw	t0, -32(sp)	! block 5
	slli	t0, t0, 2	! block 5
	add	t0, s2, t0	! block 5
	lw	t1, 0(t0)	! block 5
	li	t0, -1	! block 5
	bne	t1, t0, beq_else.21696
	lw	s1, -8(sp)	! block 6
	lw	s2, -4(sp)	! block 6
	ret
beq_else.21696:
	slli	t1, t1, 2	! block 7
	lw	t0, -24(sp)	! block 7
	add	t0, t0, t1	! block 7
	lw	t1, 0(t0)	! block 7
	li	t0, 0	! block 7
	lw	t6, -20(sp)	! block 7
	mv	t2, s1	! block 7
	subi	sp, sp, 40	! block 7
	sw	ra, 0(sp)	! block 7
	lw	tmp, 0(t6)	! block 7
	jalr	ra, tmp, 0	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 40	! block 7
	lw	t0, -32(sp)	! block 7
	addi	t0, t0, 1	! block 7
	sw	t0, -36(sp)	! block 7
	lw	t0, -36(sp)	! block 7
	slli	t0, t0, 2	! block 7
	add	t0, s2, t0	! block 7
	lw	t1, 0(t0)	! block 7
	li	t0, -1	! block 7
	bne	t1, t0, beq_else.21697
	lw	s1, -8(sp)	! block 8
	lw	s2, -4(sp)	! block 8
	ret
beq_else.21697:
	slli	t1, t1, 2	! block 9
	lw	t0, -24(sp)	! block 9
	add	t0, t0, t1	! block 9
	lw	t1, 0(t0)	! block 9
	li	t0, 0	! block 9
	lw	t6, -20(sp)	! block 9
	mv	t2, s1	! block 9
	subi	sp, sp, 40	! block 9
	sw	ra, 0(sp)	! block 9
	lw	tmp, 0(t6)	! block 9
	jalr	ra, tmp, 0	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 40	! block 9
	lw	t0, -36(sp)	! block 9
	addi	t0, t0, 1	! block 9
	lw	t6, -16(sp)	! block 9
	mv	t1, s2	! block 9
	mv	t2, s1	! block 9
	lw	s1, -8(sp)	! block 9
	lw	s2, -4(sp)	! block 9
	lw	tmp, 0(t6)	! block 9
	jalr	zero, tmp, 0	! block 9
trace_or_matrix.2824:
	fsw	f15, -4(sp)	! block 1
	fsw	f14, -8(sp)	! block 1
	fsw	f13, -12(sp)	! block 1
	sw	s2, -16(sp)	! block 1
	sw	s1, -20(sp)	! block 1
	sw	s0, -24(sp)	! block 1
	mv	s0, t2	! block 1
	sw	t1, -28(sp)	! block 1
	sw	t0, -32(sp)	! block 1
	mv	s1, t6	! block 1
	lw	t0, 44(s1)	! block 1
	sw	t0, -36(sp)	! block 1
	lw	t0, 40(s1)	! block 1
	sw	t0, -40(sp)	! block 1
	lw	t6, 36(s1)	! block 1
	lw	t0, 32(s1)	! block 1
	sw	t0, -44(sp)	! block 1
	lw	t0, 28(s1)	! block 1
	sw	t0, -48(sp)	! block 1
	lw	t0, 24(s1)	! block 1
	sw	t0, -52(sp)	! block 1
	lw	t0, 20(s1)	! block 1
	sw	t0, -56(sp)	! block 1
	lw	t0, 16(s1)	! block 1
	sw	t0, -60(sp)	! block 1
	lw	s2, 12(s1)	! block 1
	lw	t1, 8(s1)	! block 1
	lw	t0, 4(s1)	! block 1
	sw	t0, -64(sp)	! block 1
	lw	t0, -32(sp)	! block 1
	slli	t2, t0, 2	! block 1
	lw	t0, -28(sp)	! block 1
	add	t0, t0, t2	! block 1
	lw	t0, 0(t0)	! block 1
	sw	t0, -68(sp)	! block 1
	li	t2, 0	! block 1
	lw	t0, -68(sp)	! block 1
	lw	t4, 0(t0)	! block 1
	li	t3, -1	! block 1
	bne	t4, t3, beq_else.21698
	flw	f13, -12(sp)	! block 2
	flw	f14, -8(sp)	! block 2
	flw	f15, -4(sp)	! block 2
	lw	s0, -24(sp)	! block 2
	lw	s1, -20(sp)	! block 2
	lw	s2, -16(sp)	! block 2
	ret
beq_else.21698:
	li	t0, 99	! block 3
	bne	t4, t0, beq_else.21699
	lw	t0, -68(sp)	! block 4
	lw	t0, 4(t0)	! block 4
	bne	t0, t3, beq_else.21701
	jal	zero, beq_cont.21702
beq_else.21701:
	slli	t1, t0, 2	! block 7
	lw	t0, -64(sp)	! block 7
	add	t0, t0, t1	! block 7
	lw	t1, 0(t0)	! block 7
	mv	t6, s2	! block 7
	mv	t0, t2	! block 7
	mv	t2, s0	! block 7
	subi	sp, sp, 72	! block 7
	sw	ra, 0(sp)	! block 7
	lw	tmp, 0(t6)	! block 7
	jalr	ra, tmp, 0	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 72	! block 7
	lw	t0, -68(sp)	! block 7
	lw	t1, 8(t0)	! block 7
	li	t0, -1	! block 7
	bne	t1, t0, beq_else.21703
	jal	zero, beq_cont.21704
beq_else.21703:
	slli	t1, t1, 2	! block 9
	lw	t0, -64(sp)	! block 9
	add	t0, t0, t1	! block 9
	lw	t1, 0(t0)	! block 9
	li	t0, 0	! block 9
	mv	t6, s2	! block 9
	mv	t2, s0	! block 9
	subi	sp, sp, 72	! block 9
	sw	ra, 0(sp)	! block 9
	lw	tmp, 0(t6)	! block 9
	jalr	ra, tmp, 0	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 72	! block 9
	lw	t0, -68(sp)	! block 9
	lw	t1, 12(t0)	! block 9
	li	t0, -1	! block 9
	bne	t1, t0, beq_else.21705
	jal	zero, beq_cont.21706
beq_else.21705:
	slli	t1, t1, 2	! block 11
	lw	t0, -64(sp)	! block 11
	add	t0, t0, t1	! block 11
	lw	t1, 0(t0)	! block 11
	li	t0, 0	! block 11
	mv	t6, s2	! block 11
	mv	t2, s0	! block 11
	subi	sp, sp, 72	! block 11
	sw	ra, 0(sp)	! block 11
	lw	tmp, 0(t6)	! block 11
	jalr	ra, tmp, 0	! block 11
	lw	ra, 0(sp)	! block 11
	addi	sp, sp, 72	! block 11
	li	t0, 4	! block 11
	lw	t6, -60(sp)	! block 11
	lw	t1, -68(sp)	! block 11
	mv	t2, s0	! block 11
	subi	sp, sp, 72	! block 11
	sw	ra, 0(sp)	! block 11
	lw	tmp, 0(t6)	! block 11
	jalr	ra, tmp, 0	! block 11
	lw	ra, 0(sp)	! block 11
	addi	sp, sp, 72	! block 11
beq_cont.21706:
beq_cont.21704:
beq_cont.21702:
	jal	zero, beq_cont.21700
beq_else.21699:
	slli	t0, t4, 2	! block 5
	add	t0, t1, t0	! block 5
	lw	t0, 0(t0)	! block 5
	sw	t0, -72(sp)	! block 5
	lw	t0, -40(sp)	! block 5
	flw	f0, 0(t0)	! block 5
	lw	t0, -72(sp)	! block 5
	lw	t0, 20(t0)	! block 5
	flw	f1, 0(t0)	! block 5
	fsub	f15, f0, f1	! block 5
	li	t3, 1	! block 5
	lw	t0, -40(sp)	! block 5
	flw	f0, 4(t0)	! block 5
	lw	t0, -72(sp)	! block 5
	lw	t0, 20(t0)	! block 5
	flw	f1, 4(t0)	! block 5
	fsub	f14, f0, f1	! block 5
	li	t4, 2	! block 5
	lw	t0, -40(sp)	! block 5
	flw	f0, 8(t0)	! block 5
	lw	t0, -72(sp)	! block 5
	lw	t0, 20(t0)	! block 5
	flw	f1, 8(t0)	! block 5
	fsub	f13, f0, f1	! block 5
	lw	t0, -72(sp)	! block 5
	lw	t0, 4(t0)	! block 5
	bne	t0, t3, beq_else.21707
	lw	t6, -48(sp)	! block 15
	lw	t0, -72(sp)	! block 15
	mv	t1, s0	! block 15
	fmv	f0, f15	! block 15
	fmv	f1, f14	! block 15
	fmv	f2, f13	! block 15
	subi	sp, sp, 80	! block 15
	sw	ra, 0(sp)	! block 15
	lw	tmp, 0(t6)	! block 15
	jalr	ra, tmp, 0	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 80	! block 15
	li	t4, 0	! block 15
	bne	t0, t4, beq_else.21709
	li	t2, 1	! block 17
	li	t3, 2	! block 17
	lw	t6, -48(sp)	! block 17
	lw	t0, -72(sp)	! block 17
	mv	t1, s0	! block 17
	fmv	f0, f14	! block 17
	fmv	f1, f13	! block 17
	fmv	f2, f15	! block 17
	subi	sp, sp, 80	! block 17
	sw	ra, 0(sp)	! block 17
	lw	tmp, 0(t6)	! block 17
	jalr	ra, tmp, 0	! block 17
	lw	ra, 0(sp)	! block 17
	addi	sp, sp, 80	! block 17
	li	t3, 0	! block 17
	bne	t0, t3, beq_else.21711
	li	t2, 2	! block 19
	li	t4, 1	! block 19
	lw	t6, -48(sp)	! block 19
	lw	t0, -72(sp)	! block 19
	mv	t1, s0	! block 19
	fmv	f0, f13	! block 19
	fmv	f1, f15	! block 19
	fmv	f2, f14	! block 19
	subi	sp, sp, 80	! block 19
	sw	ra, 0(sp)	! block 19
	lw	tmp, 0(t6)	! block 19
	jalr	ra, tmp, 0	! block 19
	lw	ra, 0(sp)	! block 19
	addi	sp, sp, 80	! block 19
	li	t1, 0	! block 19
	bne	t0, t1, beq_else.21713
	li	t0, 0	! block 21
	jal	zero, beq_cont.21714
beq_else.21713:
	li	t0, 3	! block 22
beq_cont.21714:
	jal	zero, beq_cont.21712
beq_else.21711:
	li	t0, 2	! block 20
beq_cont.21712:
	jal	zero, beq_cont.21710
beq_else.21709:
	li	t0, 1	! block 18
beq_cont.21710:
	jal	zero, beq_cont.21708
beq_else.21707:
	bne	t0, t4, beq_else.21715
	lw	t0, -72(sp)	! block 26
	mv	t1, s0	! block 26
	fmv	f0, f15	! block 26
	fmv	f1, f14	! block 26
	fmv	f2, f13	! block 26
	subi	sp, sp, 80	! block 26
	sw	ra, 0(sp)	! block 26
	lw	tmp, 0(t6)	! block 26
	jalr	ra, tmp, 0	! block 26
	lw	ra, 0(sp)	! block 26
	addi	sp, sp, 80	! block 26
	jal	zero, beq_cont.21716
beq_else.21715:
	lw	t6, -44(sp)	! block 27
	lw	t0, -72(sp)	! block 27
	mv	t1, s0	! block 27
	fmv	f0, f15	! block 27
	fmv	f1, f14	! block 27
	fmv	f2, f13	! block 27
	subi	sp, sp, 80	! block 27
	sw	ra, 0(sp)	! block 27
	lw	tmp, 0(t6)	! block 27
	jalr	ra, tmp, 0	! block 27
	lw	ra, 0(sp)	! block 27
	addi	sp, sp, 80	! block 27
beq_cont.21716:
beq_cont.21708:
	li	t1, 0	! block 29
	bne	t0, t1, beq_else.21717
	jal	zero, beq_cont.21718
beq_else.21717:
	lw	t0, -52(sp)	! block 31
	flw	f1, 0(t0)	! block 31
	lw	t0, -36(sp)	! block 31
	flw	f0, 0(t0)	! block 31
	fless	t1, f1, f0	! block 31
	li	t0, 0	! block 31
	bne	t1, t0, beq_else.21719
	jal	zero, beq_cont.21720
beq_else.21719:
	lw	t1, -68(sp)	! block 33
	lw	t2, 4(t1)	! block 33
	li	t1, -1	! block 33
	bne	t2, t1, beq_else.21721
	jal	zero, beq_cont.21722
beq_else.21721:
	slli	t2, t2, 2	! block 35
	lw	t1, -64(sp)	! block 35
	add	t1, t1, t2	! block 35
	lw	t1, 0(t1)	! block 35
	mv	t6, s2	! block 35
	mv	t2, s0	! block 35
	subi	sp, sp, 80	! block 35
	sw	ra, 0(sp)	! block 35
	lw	tmp, 0(t6)	! block 35
	jalr	ra, tmp, 0	! block 35
	lw	ra, 0(sp)	! block 35
	addi	sp, sp, 80	! block 35
	lw	t0, -68(sp)	! block 35
	lw	t1, 8(t0)	! block 35
	li	t0, -1	! block 35
	bne	t1, t0, beq_else.21723
	jal	zero, beq_cont.21724
beq_else.21723:
	slli	t1, t1, 2	! block 37
	lw	t0, -64(sp)	! block 37
	add	t0, t0, t1	! block 37
	lw	t1, 0(t0)	! block 37
	li	t0, 0	! block 37
	mv	t6, s2	! block 37
	mv	t2, s0	! block 37
	subi	sp, sp, 80	! block 37
	sw	ra, 0(sp)	! block 37
	lw	tmp, 0(t6)	! block 37
	jalr	ra, tmp, 0	! block 37
	lw	ra, 0(sp)	! block 37
	addi	sp, sp, 80	! block 37
	lw	t0, -68(sp)	! block 37
	lw	t1, 12(t0)	! block 37
	li	t0, -1	! block 37
	bne	t1, t0, beq_else.21725
	jal	zero, beq_cont.21726
beq_else.21725:
	slli	t1, t1, 2	! block 39
	lw	t0, -64(sp)	! block 39
	add	t0, t0, t1	! block 39
	lw	t1, 0(t0)	! block 39
	li	t0, 0	! block 39
	mv	t6, s2	! block 39
	mv	t2, s0	! block 39
	subi	sp, sp, 80	! block 39
	sw	ra, 0(sp)	! block 39
	lw	tmp, 0(t6)	! block 39
	jalr	ra, tmp, 0	! block 39
	lw	ra, 0(sp)	! block 39
	addi	sp, sp, 80	! block 39
	li	t0, 4	! block 39
	lw	t6, -60(sp)	! block 39
	lw	t1, -68(sp)	! block 39
	mv	t2, s0	! block 39
	subi	sp, sp, 80	! block 39
	sw	ra, 0(sp)	! block 39
	lw	tmp, 0(t6)	! block 39
	jalr	ra, tmp, 0	! block 39
	lw	ra, 0(sp)	! block 39
	addi	sp, sp, 80	! block 39
beq_cont.21726:
beq_cont.21724:
beq_cont.21722:
beq_cont.21720:
beq_cont.21718:
beq_cont.21700:
	lw	t0, -32(sp)	! block 45
	addi	t0, t0, 1	! block 45
	sw	t0, -76(sp)	! block 45
	lw	t0, -76(sp)	! block 45
	slli	t1, t0, 2	! block 45
	lw	t0, -28(sp)	! block 45
	add	t0, t0, t1	! block 45
	lw	t0, 0(t0)	! block 45
	sw	t0, -80(sp)	! block 45
	li	t0, 0	! block 45
	lw	t1, -80(sp)	! block 45
	lw	t1, 0(t1)	! block 45
	li	t2, -1	! block 45
	bne	t1, t2, beq_else.21727
	flw	f13, -12(sp)	! block 46
	flw	f14, -8(sp)	! block 46
	flw	f15, -4(sp)	! block 46
	lw	s0, -24(sp)	! block 46
	lw	s1, -20(sp)	! block 46
	lw	s2, -16(sp)	! block 46
	ret
beq_else.21727:
	li	t3, 99	! block 47
	bne	t1, t3, beq_else.21728
	lw	t1, -80(sp)	! block 48
	lw	t1, 4(t1)	! block 48
	bne	t1, t2, beq_else.21730
	jal	zero, beq_cont.21731
beq_else.21730:
	slli	t2, t1, 2	! block 51
	lw	t1, -64(sp)	! block 51
	add	t1, t1, t2	! block 51
	lw	t1, 0(t1)	! block 51
	mv	t6, s2	! block 51
	mv	t2, s0	! block 51
	subi	sp, sp, 88	! block 51
	sw	ra, 0(sp)	! block 51
	lw	tmp, 0(t6)	! block 51
	jalr	ra, tmp, 0	! block 51
	lw	ra, 0(sp)	! block 51
	addi	sp, sp, 88	! block 51
	lw	t0, -80(sp)	! block 51
	lw	t1, 8(t0)	! block 51
	li	t0, -1	! block 51
	bne	t1, t0, beq_else.21732
	jal	zero, beq_cont.21733
beq_else.21732:
	slli	t1, t1, 2	! block 53
	lw	t0, -64(sp)	! block 53
	add	t0, t0, t1	! block 53
	lw	t1, 0(t0)	! block 53
	li	t0, 0	! block 53
	mv	t6, s2	! block 53
	mv	t2, s0	! block 53
	subi	sp, sp, 88	! block 53
	sw	ra, 0(sp)	! block 53
	lw	tmp, 0(t6)	! block 53
	jalr	ra, tmp, 0	! block 53
	lw	ra, 0(sp)	! block 53
	addi	sp, sp, 88	! block 53
	li	t0, 3	! block 53
	lw	t6, -60(sp)	! block 53
	lw	t1, -80(sp)	! block 53
	mv	t2, s0	! block 53
	subi	sp, sp, 88	! block 53
	sw	ra, 0(sp)	! block 53
	lw	tmp, 0(t6)	! block 53
	jalr	ra, tmp, 0	! block 53
	lw	ra, 0(sp)	! block 53
	addi	sp, sp, 88	! block 53
beq_cont.21733:
beq_cont.21731:
	jal	zero, beq_cont.21729
beq_else.21728:
	lw	t6, -56(sp)	! block 49
	mv	t0, t1	! block 49
	mv	t1, s0	! block 49
	lw	t2, -40(sp)	! block 49
	subi	sp, sp, 88	! block 49
	sw	ra, 0(sp)	! block 49
	lw	tmp, 0(t6)	! block 49
	jalr	ra, tmp, 0	! block 49
	lw	ra, 0(sp)	! block 49
	addi	sp, sp, 88	! block 49
	li	t1, 0	! block 49
	bne	t0, t1, beq_else.21734
	jal	zero, beq_cont.21735
beq_else.21734:
	lw	t0, -52(sp)	! block 57
	flw	f1, 0(t0)	! block 57
	lw	t0, -36(sp)	! block 57
	flw	f0, 0(t0)	! block 57
	fless	t1, f1, f0	! block 57
	li	t0, 0	! block 57
	bne	t1, t0, beq_else.21736
	jal	zero, beq_cont.21737
beq_else.21736:
	lw	t1, -80(sp)	! block 59
	lw	t2, 4(t1)	! block 59
	li	t1, -1	! block 59
	bne	t2, t1, beq_else.21738
	jal	zero, beq_cont.21739
beq_else.21738:
	slli	t2, t2, 2	! block 61
	lw	t1, -64(sp)	! block 61
	add	t1, t1, t2	! block 61
	lw	t1, 0(t1)	! block 61
	mv	t6, s2	! block 61
	mv	t2, s0	! block 61
	subi	sp, sp, 88	! block 61
	sw	ra, 0(sp)	! block 61
	lw	tmp, 0(t6)	! block 61
	jalr	ra, tmp, 0	! block 61
	lw	ra, 0(sp)	! block 61
	addi	sp, sp, 88	! block 61
	lw	t0, -80(sp)	! block 61
	lw	t1, 8(t0)	! block 61
	li	t0, -1	! block 61
	bne	t1, t0, beq_else.21740
	jal	zero, beq_cont.21741
beq_else.21740:
	slli	t1, t1, 2	! block 63
	lw	t0, -64(sp)	! block 63
	add	t0, t0, t1	! block 63
	lw	t1, 0(t0)	! block 63
	li	t0, 0	! block 63
	mv	t6, s2	! block 63
	mv	t2, s0	! block 63
	subi	sp, sp, 88	! block 63
	sw	ra, 0(sp)	! block 63
	lw	tmp, 0(t6)	! block 63
	jalr	ra, tmp, 0	! block 63
	lw	ra, 0(sp)	! block 63
	addi	sp, sp, 88	! block 63
	li	t0, 3	! block 63
	lw	t6, -60(sp)	! block 63
	lw	t1, -80(sp)	! block 63
	mv	t2, s0	! block 63
	subi	sp, sp, 88	! block 63
	sw	ra, 0(sp)	! block 63
	lw	tmp, 0(t6)	! block 63
	jalr	ra, tmp, 0	! block 63
	lw	ra, 0(sp)	! block 63
	addi	sp, sp, 88	! block 63
beq_cont.21741:
beq_cont.21739:
beq_cont.21737:
beq_cont.21735:
beq_cont.21729:
	lw	t0, -76(sp)	! block 68
	addi	t0, t0, 1	! block 68
	mv	t6, s1	! block 68
	lw	t1, -28(sp)	! block 68
	mv	t2, s0	! block 68
	flw	f13, -12(sp)	! block 68
	flw	f14, -8(sp)	! block 68
	flw	f15, -4(sp)	! block 68
	lw	s0, -24(sp)	! block 68
	lw	s1, -20(sp)	! block 68
	lw	s2, -16(sp)	! block 68
	lw	tmp, 0(t6)	! block 68
	jalr	zero, tmp, 0	! block 68
solve_each_element_fast.2830:
	fsw	f15, -4(sp)	! block 1
	fsw	f14, -8(sp)	! block 1
	fsw	f13, -12(sp)	! block 1
	fsw	f12, -16(sp)	! block 1
	sw	s2, -20(sp)	! block 1
	sw	s1, -24(sp)	! block 1
	sw	s0, -28(sp)	! block 1
	sw	t2, -32(sp)	! block 1
	sw	t1, -36(sp)	! block 1
	sw	t0, -40(sp)	! block 1
	mv	s0, t6	! block 1
	lw	t0, 40(s0)	! block 1
	sw	t0, -44(sp)	! block 1
	lw	t0, 36(s0)	! block 1
	sw	t0, -48(sp)	! block 1
	lw	t1, 32(s0)	! block 1
	lw	t6, 28(s0)	! block 1
	lw	t0, 24(s0)	! block 1
	sw	t0, -52(sp)	! block 1
	lw	t0, 20(s0)	! block 1
	sw	t0, -56(sp)	! block 1
	lw	t0, 16(s0)	! block 1
	sw	t0, -60(sp)	! block 1
	lw	t0, 12(s0)	! block 1
	sw	t0, -64(sp)	! block 1
	lw	t0, 8(s0)	! block 1
	sw	t0, -68(sp)	! block 1
	lw	t0, 4(s0)	! block 1
	sw	t0, -72(sp)	! block 1
	lw	t0, -32(sp)	! block 1
	lw	t0, 0(t0)	! block 1
	sw	t0, -76(sp)	! block 1
	lw	t0, -40(sp)	! block 1
	slli	t2, t0, 2	! block 1
	lw	t0, -36(sp)	! block 1
	add	t0, t0, t2	! block 1
	lw	s1, 0(t0)	! block 1
	li	t0, -1	! block 1
	bne	s1, t0, beq_else.21742
	flw	f12, -16(sp)	! block 2
	flw	f13, -12(sp)	! block 2
	flw	f14, -8(sp)	! block 2
	flw	f15, -4(sp)	! block 2
	lw	s0, -28(sp)	! block 2
	lw	s1, -24(sp)	! block 2
	lw	s2, -20(sp)	! block 2
	ret
beq_else.21742:
	slli	t2, s1, 2	! block 3
	lw	t0, -56(sp)	! block 3
	add	t0, t0, t2	! block 3
	lw	t0, 0(t0)	! block 3
	lw	t3, 40(t0)	! block 3
	flw	f0, 0(t3)	! block 3
	li	t4, 1	! block 3
	flw	f1, 4(t3)	! block 3
	li	t5, 2	! block 3
	flw	f2, 8(t3)	! block 3
	lw	t2, -32(sp)	! block 3
	lw	t2, 4(t2)	! block 3
	slli	s2, s1, 2	! block 3
	add	t2, t2, s2	! block 3
	lw	t2, 0(t2)	! block 3
	lw	s2, 4(t0)	! block 3
	bne	s2, t4, beq_else.21743
	lw	t1, -32(sp)	! block 4
	lw	t1, 0(t1)	! block 4
	subi	sp, sp, 80	! block 4
	sw	ra, 0(sp)	! block 4
	lw	tmp, 0(t6)	! block 4
	jalr	ra, tmp, 0	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 80	! block 4
	mv	s2, t0	! block 4
	jal	zero, beq_cont.21744
beq_else.21743:
	bne	s2, t5, beq_else.21745
	flw	f0, 0(t2)	! block 6
	fisneg	t0, f0	! block 6
	li	t1, 0	! block 6
	bne	t0, t1, beq_else.21747
	li	s2, 0	! block 8
	jal	zero, beq_cont.21748
beq_else.21747:
	flw	f0, 0(t2)	! block 9
	flw	f1, 12(t3)	! block 9
	fmul	f0, f0, f1	! block 9
	lw	t0, -52(sp)	! block 9
	fsw	f0, 0(t0)	! block 9
	li	s2, 1	! block 9
beq_cont.21748:
	jal	zero, beq_cont.21746
beq_else.21745:
	mv	t6, t1	! block 7
	mv	t1, t2	! block 7
	mv	t2, t3	! block 7
	subi	sp, sp, 80	! block 7
	sw	ra, 0(sp)	! block 7
	lw	tmp, 0(t6)	! block 7
	jalr	ra, tmp, 0	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 80	! block 7
	mv	s2, t0	! block 7
beq_cont.21746:
beq_cont.21744:
	li	t1, 0	! block 12
	bne	s2, t1, beq_else.21749
	slli	t2, s1, 2	! block 13
	lw	t0, -56(sp)	! block 13
	add	t0, t0, t2	! block 13
	lw	t0, 0(t0)	! block 13
	lw	t0, 24(t0)	! block 13
	bne	t0, t1, beq_else.21750
	flw	f12, -16(sp)	! block 15
	flw	f13, -12(sp)	! block 15
	flw	f14, -8(sp)	! block 15
	flw	f15, -4(sp)	! block 15
	lw	s0, -28(sp)	! block 15
	lw	s1, -24(sp)	! block 15
	lw	s2, -20(sp)	! block 15
	ret
beq_else.21750:
	lw	t0, -40(sp)	! block 16
	addi	t0, t0, 1	! block 16
	mv	t6, s0	! block 16
	lw	t1, -36(sp)	! block 16
	lw	t2, -32(sp)	! block 16
	flw	f12, -16(sp)	! block 16
	flw	f13, -12(sp)	! block 16
	flw	f14, -8(sp)	! block 16
	flw	f15, -4(sp)	! block 16
	lw	s0, -28(sp)	! block 16
	lw	s1, -24(sp)	! block 16
	lw	s2, -20(sp)	! block 16
	lw	tmp, 0(t6)	! block 16
	jalr	zero, tmp, 0	! block 16
beq_else.21749:
	lw	t0, -52(sp)	! block 14
	flw	f1, 0(t0)	! block 14
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 14
	fless	t0, f0, f1	! block 14
	li	t1, 0	! block 14
	bne	t0, t1, beq_else.21751
	jal	zero, beq_cont.21752
beq_else.21751:
	lw	t0, -44(sp)	! block 18
	flw	f0, 0(t0)	! block 18
	fless	t0, f1, f0	! block 18
	li	t1, 0	! block 18
	bne	t0, t1, beq_else.21753
	jal	zero, beq_cont.21754
beq_else.21753:
	la	tmp, l.15093
	flw	f0, 0(tmp)	! block 20
	fadd	f15, f0, f1	! block 20
	lw	t0, -76(sp)	! block 20
	flw	f0, 0(t0)	! block 20
	fmul	f0, f0, f15	! block 20
	lw	t0, -48(sp)	! block 20
	flw	f1, 0(t0)	! block 20
	fadd	f14, f0, f1	! block 20
	lw	t0, -76(sp)	! block 20
	flw	f0, 4(t0)	! block 20
	fmul	f0, f0, f15	! block 20
	lw	t0, -48(sp)	! block 20
	flw	f1, 4(t0)	! block 20
	fadd	f13, f0, f1	! block 20
	lw	t0, -76(sp)	! block 20
	flw	f0, 8(t0)	! block 20
	fmul	f0, f0, f15	! block 20
	lw	t0, -48(sp)	! block 20
	flw	f1, 8(t0)	! block 20
	fadd	f12, f0, f1	! block 20
	lw	t0, -36(sp)	! block 20
	lw	t1, 0(t0)	! block 20
	li	t0, -1	! block 20
	bne	t1, t0, beq_else.21755
	li	t0, 1	! block 21
	jal	zero, beq_cont.21756
beq_else.21755:
	slli	t1, t1, 2	! block 22
	lw	t0, -56(sp)	! block 22
	add	t0, t0, t1	! block 22
	lw	t0, 0(t0)	! block 22
	fmv	f0, f14	! block 22
	fmv	f1, f13	! block 22
	fmv	f2, f12	! block 22
	subi	sp, sp, 80	! block 22
	sw	ra, 0(sp)	! block 22
	jal	ra, is_outside.2796	! block 22
	lw	ra, 0(sp)	! block 22
	addi	sp, sp, 80	! block 22
	li	t1, 0	! block 22
	bne	t0, t1, beq_else.21757
	li	t0, 1	! block 23
	lw	t6, -72(sp)	! block 23
	lw	t1, -36(sp)	! block 23
	fmv	f0, f14	! block 23
	fmv	f1, f13	! block 23
	fmv	f2, f12	! block 23
	subi	sp, sp, 80	! block 23
	sw	ra, 0(sp)	! block 23
	lw	tmp, 0(t6)	! block 23
	jalr	ra, tmp, 0	! block 23
	lw	ra, 0(sp)	! block 23
	addi	sp, sp, 80	! block 23
	jal	zero, beq_cont.21758
beq_else.21757:
	li	t0, 0	! block 24
beq_cont.21758:
beq_cont.21756:
	li	t1, 0	! block 26
	bne	t0, t1, beq_else.21759
	jal	zero, beq_cont.21760
beq_else.21759:
	lw	t0, -44(sp)	! block 28
	fsw	f15, 0(t0)	! block 28
	lw	t0, -64(sp)	! block 28
	fsw	f14, 0(t0)	! block 28
	lw	t0, -64(sp)	! block 28
	fsw	f13, 4(t0)	! block 28
	lw	t0, -64(sp)	! block 28
	fsw	f12, 8(t0)	! block 28
	lw	t0, -68(sp)	! block 28
	sw	s1, 0(t0)	! block 28
	lw	t0, -60(sp)	! block 28
	sw	s2, 0(t0)	! block 28
beq_cont.21760:
beq_cont.21754:
beq_cont.21752:
	lw	t0, -40(sp)	! block 31
	addi	t0, t0, 1	! block 31
	mv	t6, s0	! block 31
	lw	t1, -36(sp)	! block 31
	lw	t2, -32(sp)	! block 31
	flw	f12, -16(sp)	! block 31
	flw	f13, -12(sp)	! block 31
	flw	f14, -8(sp)	! block 31
	flw	f15, -4(sp)	! block 31
	lw	s0, -28(sp)	! block 31
	lw	s1, -24(sp)	! block 31
	lw	s2, -20(sp)	! block 31
	lw	tmp, 0(t6)	! block 31
	jalr	zero, tmp, 0	! block 31
solve_one_or_network_fast.2834:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	mv	s1, t2	! block 1
	mv	s2, t1	! block 1
	sw	t0, -12(sp)	! block 1
	sw	t6, -16(sp)	! block 1
	lw	t0, -16(sp)	! block 1
	lw	t0, 8(t0)	! block 1
	sw	t0, -20(sp)	! block 1
	lw	t0, -16(sp)	! block 1
	lw	t0, 4(t0)	! block 1
	sw	t0, -24(sp)	! block 1
	lw	t0, -12(sp)	! block 1
	slli	t0, t0, 2	! block 1
	add	t0, s2, t0	! block 1
	lw	t1, 0(t0)	! block 1
	li	t0, -1	! block 1
	bne	t1, t0, beq_else.21761
	lw	s1, -8(sp)	! block 2
	lw	s2, -4(sp)	! block 2
	ret
beq_else.21761:
	slli	t1, t1, 2	! block 3
	lw	t0, -24(sp)	! block 3
	add	t0, t0, t1	! block 3
	lw	t1, 0(t0)	! block 3
	li	t0, 0	! block 3
	lw	t6, -20(sp)	! block 3
	mv	t2, s1	! block 3
	subi	sp, sp, 32	! block 3
	sw	ra, 0(sp)	! block 3
	lw	tmp, 0(t6)	! block 3
	jalr	ra, tmp, 0	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 32	! block 3
	lw	t0, -12(sp)	! block 3
	addi	t0, t0, 1	! block 3
	sw	t0, -28(sp)	! block 3
	lw	t0, -28(sp)	! block 3
	slli	t0, t0, 2	! block 3
	add	t0, s2, t0	! block 3
	lw	t1, 0(t0)	! block 3
	li	t0, -1	! block 3
	bne	t1, t0, beq_else.21762
	lw	s1, -8(sp)	! block 4
	lw	s2, -4(sp)	! block 4
	ret
beq_else.21762:
	slli	t1, t1, 2	! block 5
	lw	t0, -24(sp)	! block 5
	add	t0, t0, t1	! block 5
	lw	t1, 0(t0)	! block 5
	li	t0, 0	! block 5
	lw	t6, -20(sp)	! block 5
	mv	t2, s1	! block 5
	subi	sp, sp, 32	! block 5
	sw	ra, 0(sp)	! block 5
	lw	tmp, 0(t6)	! block 5
	jalr	ra, tmp, 0	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 32	! block 5
	lw	t0, -28(sp)	! block 5
	addi	t0, t0, 1	! block 5
	sw	t0, -32(sp)	! block 5
	lw	t0, -32(sp)	! block 5
	slli	t0, t0, 2	! block 5
	add	t0, s2, t0	! block 5
	lw	t1, 0(t0)	! block 5
	li	t0, -1	! block 5
	bne	t1, t0, beq_else.21763
	lw	s1, -8(sp)	! block 6
	lw	s2, -4(sp)	! block 6
	ret
beq_else.21763:
	slli	t1, t1, 2	! block 7
	lw	t0, -24(sp)	! block 7
	add	t0, t0, t1	! block 7
	lw	t1, 0(t0)	! block 7
	li	t0, 0	! block 7
	lw	t6, -20(sp)	! block 7
	mv	t2, s1	! block 7
	subi	sp, sp, 40	! block 7
	sw	ra, 0(sp)	! block 7
	lw	tmp, 0(t6)	! block 7
	jalr	ra, tmp, 0	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 40	! block 7
	lw	t0, -32(sp)	! block 7
	addi	t0, t0, 1	! block 7
	sw	t0, -36(sp)	! block 7
	lw	t0, -36(sp)	! block 7
	slli	t0, t0, 2	! block 7
	add	t0, s2, t0	! block 7
	lw	t1, 0(t0)	! block 7
	li	t0, -1	! block 7
	bne	t1, t0, beq_else.21764
	lw	s1, -8(sp)	! block 8
	lw	s2, -4(sp)	! block 8
	ret
beq_else.21764:
	slli	t1, t1, 2	! block 9
	lw	t0, -24(sp)	! block 9
	add	t0, t0, t1	! block 9
	lw	t1, 0(t0)	! block 9
	li	t0, 0	! block 9
	lw	t6, -20(sp)	! block 9
	mv	t2, s1	! block 9
	subi	sp, sp, 40	! block 9
	sw	ra, 0(sp)	! block 9
	lw	tmp, 0(t6)	! block 9
	jalr	ra, tmp, 0	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 40	! block 9
	lw	t0, -36(sp)	! block 9
	addi	t0, t0, 1	! block 9
	lw	t6, -16(sp)	! block 9
	mv	t1, s2	! block 9
	mv	t2, s1	! block 9
	lw	s1, -8(sp)	! block 9
	lw	s2, -4(sp)	! block 9
	lw	tmp, 0(t6)	! block 9
	jalr	zero, tmp, 0	! block 9
trace_or_matrix_fast.2838:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
	mv	s0, t2	! block 1
	sw	t1, -16(sp)	! block 1
	sw	t0, -20(sp)	! block 1
	sw	t6, -24(sp)	! block 1
	lw	t0, -24(sp)	! block 1
	lw	t0, 32(t0)	! block 1
	sw	t0, -28(sp)	! block 1
	lw	t0, -24(sp)	! block 1
	lw	t0, 28(t0)	! block 1
	sw	t0, -32(sp)	! block 1
	lw	t0, -24(sp)	! block 1
	lw	t0, 24(t0)	! block 1
	sw	t0, -36(sp)	! block 1
	lw	t0, -24(sp)	! block 1
	lw	t0, 20(t0)	! block 1
	sw	t0, -40(sp)	! block 1
	lw	t0, -24(sp)	! block 1
	lw	t0, 16(t0)	! block 1
	sw	t0, -44(sp)	! block 1
	lw	t0, -24(sp)	! block 1
	lw	s1, 12(t0)	! block 1
	lw	t0, -24(sp)	! block 1
	lw	t0, 8(t0)	! block 1
	sw	t0, -48(sp)	! block 1
	lw	t0, -24(sp)	! block 1
	lw	s2, 4(t0)	! block 1
	lw	t0, -20(sp)	! block 1
	slli	t1, t0, 2	! block 1
	lw	t0, -16(sp)	! block 1
	add	t0, t0, t1	! block 1
	lw	t0, 0(t0)	! block 1
	sw	t0, -52(sp)	! block 1
	li	t0, 0	! block 1
	lw	t1, -52(sp)	! block 1
	lw	t4, 0(t1)	! block 1
	li	t2, -1	! block 1
	bne	t4, t2, beq_else.21765
	lw	s0, -12(sp)	! block 2
	lw	s1, -8(sp)	! block 2
	lw	s2, -4(sp)	! block 2
	ret
beq_else.21765:
	li	t1, 99	! block 3
	bne	t4, t1, beq_else.21766
	lw	t1, -52(sp)	! block 4
	lw	t1, 4(t1)	! block 4
	bne	t1, t2, beq_else.21768
	jal	zero, beq_cont.21769
beq_else.21768:
	slli	t1, t1, 2	! block 7
	add	t1, s2, t1	! block 7
	lw	t1, 0(t1)	! block 7
	mv	t6, s1	! block 7
	mv	t2, s0	! block 7
	subi	sp, sp, 56	! block 7
	sw	ra, 0(sp)	! block 7
	lw	tmp, 0(t6)	! block 7
	jalr	ra, tmp, 0	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 56	! block 7
	lw	t0, -52(sp)	! block 7
	lw	t1, 8(t0)	! block 7
	li	t0, -1	! block 7
	bne	t1, t0, beq_else.21770
	jal	zero, beq_cont.21771
beq_else.21770:
	slli	t0, t1, 2	! block 9
	add	t0, s2, t0	! block 9
	lw	t1, 0(t0)	! block 9
	li	t0, 0	! block 9
	mv	t6, s1	! block 9
	mv	t2, s0	! block 9
	subi	sp, sp, 56	! block 9
	sw	ra, 0(sp)	! block 9
	lw	tmp, 0(t6)	! block 9
	jalr	ra, tmp, 0	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 56	! block 9
	lw	t0, -52(sp)	! block 9
	lw	t1, 12(t0)	! block 9
	li	t0, -1	! block 9
	bne	t1, t0, beq_else.21772
	jal	zero, beq_cont.21773
beq_else.21772:
	slli	t0, t1, 2	! block 11
	add	t0, s2, t0	! block 11
	lw	t1, 0(t0)	! block 11
	li	t0, 0	! block 11
	mv	t6, s1	! block 11
	mv	t2, s0	! block 11
	subi	sp, sp, 56	! block 11
	sw	ra, 0(sp)	! block 11
	lw	tmp, 0(t6)	! block 11
	jalr	ra, tmp, 0	! block 11
	lw	ra, 0(sp)	! block 11
	addi	sp, sp, 56	! block 11
	li	t0, 4	! block 11
	lw	t6, -44(sp)	! block 11
	lw	t1, -52(sp)	! block 11
	mv	t2, s0	! block 11
	subi	sp, sp, 56	! block 11
	sw	ra, 0(sp)	! block 11
	lw	tmp, 0(t6)	! block 11
	jalr	ra, tmp, 0	! block 11
	lw	ra, 0(sp)	! block 11
	addi	sp, sp, 56	! block 11
beq_cont.21773:
beq_cont.21771:
beq_cont.21769:
	jal	zero, beq_cont.21767
beq_else.21766:
	slli	t1, t4, 2	! block 5
	lw	t0, -48(sp)	! block 5
	add	t0, t0, t1	! block 5
	lw	t0, 0(t0)	! block 5
	lw	t3, 40(t0)	! block 5
	flw	f0, 0(t3)	! block 5
	li	t5, 1	! block 5
	flw	f1, 4(t3)	! block 5
	li	t6, 2	! block 5
	flw	f2, 8(t3)	! block 5
	lw	t1, 4(s0)	! block 5
	slli	t2, t4, 2	! block 5
	add	t1, t1, t2	! block 5
	lw	t2, 0(t1)	! block 5
	lw	t1, 4(t0)	! block 5
	bne	t1, t5, beq_else.21774
	lw	t1, 0(s0)	! block 15
	lw	t6, -36(sp)	! block 15
	subi	sp, sp, 56	! block 15
	sw	ra, 0(sp)	! block 15
	lw	tmp, 0(t6)	! block 15
	jalr	ra, tmp, 0	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 56	! block 15
	jal	zero, beq_cont.21775
beq_else.21774:
	bne	t1, t6, beq_else.21776
	flw	f0, 0(t2)	! block 17
	fisneg	t0, f0	! block 17
	li	t1, 0	! block 17
	bne	t0, t1, beq_else.21778
	li	t0, 0	! block 19
	jal	zero, beq_cont.21779
beq_else.21778:
	flw	f0, 0(t2)	! block 20
	flw	f1, 12(t3)	! block 20
	fmul	f0, f0, f1	! block 20
	lw	t0, -40(sp)	! block 20
	fsw	f0, 0(t0)	! block 20
	li	t0, 1	! block 20
beq_cont.21779:
	jal	zero, beq_cont.21777
beq_else.21776:
	lw	t6, -32(sp)	! block 18
	mv	t1, t2	! block 18
	mv	t2, t3	! block 18
	subi	sp, sp, 56	! block 18
	sw	ra, 0(sp)	! block 18
	lw	tmp, 0(t6)	! block 18
	jalr	ra, tmp, 0	! block 18
	lw	ra, 0(sp)	! block 18
	addi	sp, sp, 56	! block 18
beq_cont.21777:
beq_cont.21775:
	li	t1, 0	! block 23
	bne	t0, t1, beq_else.21780
	jal	zero, beq_cont.21781
beq_else.21780:
	lw	t0, -40(sp)	! block 25
	flw	f1, 0(t0)	! block 25
	lw	t0, -28(sp)	! block 25
	flw	f0, 0(t0)	! block 25
	fless	t1, f1, f0	! block 25
	li	t0, 0	! block 25
	bne	t1, t0, beq_else.21782
	jal	zero, beq_cont.21783
beq_else.21782:
	lw	t1, -52(sp)	! block 27
	lw	t2, 4(t1)	! block 27
	li	t1, -1	! block 27
	bne	t2, t1, beq_else.21784
	jal	zero, beq_cont.21785
beq_else.21784:
	slli	t1, t2, 2	! block 29
	add	t1, s2, t1	! block 29
	lw	t1, 0(t1)	! block 29
	mv	t6, s1	! block 29
	mv	t2, s0	! block 29
	subi	sp, sp, 56	! block 29
	sw	ra, 0(sp)	! block 29
	lw	tmp, 0(t6)	! block 29
	jalr	ra, tmp, 0	! block 29
	lw	ra, 0(sp)	! block 29
	addi	sp, sp, 56	! block 29
	lw	t0, -52(sp)	! block 29
	lw	t1, 8(t0)	! block 29
	li	t0, -1	! block 29
	bne	t1, t0, beq_else.21786
	jal	zero, beq_cont.21787
beq_else.21786:
	slli	t0, t1, 2	! block 31
	add	t0, s2, t0	! block 31
	lw	t1, 0(t0)	! block 31
	li	t0, 0	! block 31
	mv	t6, s1	! block 31
	mv	t2, s0	! block 31
	subi	sp, sp, 56	! block 31
	sw	ra, 0(sp)	! block 31
	lw	tmp, 0(t6)	! block 31
	jalr	ra, tmp, 0	! block 31
	lw	ra, 0(sp)	! block 31
	addi	sp, sp, 56	! block 31
	lw	t0, -52(sp)	! block 31
	lw	t1, 12(t0)	! block 31
	li	t0, -1	! block 31
	bne	t1, t0, beq_else.21788
	jal	zero, beq_cont.21789
beq_else.21788:
	slli	t0, t1, 2	! block 33
	add	t0, s2, t0	! block 33
	lw	t1, 0(t0)	! block 33
	li	t0, 0	! block 33
	mv	t6, s1	! block 33
	mv	t2, s0	! block 33
	subi	sp, sp, 56	! block 33
	sw	ra, 0(sp)	! block 33
	lw	tmp, 0(t6)	! block 33
	jalr	ra, tmp, 0	! block 33
	lw	ra, 0(sp)	! block 33
	addi	sp, sp, 56	! block 33
	li	t0, 4	! block 33
	lw	t6, -44(sp)	! block 33
	lw	t1, -52(sp)	! block 33
	mv	t2, s0	! block 33
	subi	sp, sp, 56	! block 33
	sw	ra, 0(sp)	! block 33
	lw	tmp, 0(t6)	! block 33
	jalr	ra, tmp, 0	! block 33
	lw	ra, 0(sp)	! block 33
	addi	sp, sp, 56	! block 33
beq_cont.21789:
beq_cont.21787:
beq_cont.21785:
beq_cont.21783:
beq_cont.21781:
beq_cont.21767:
	li	t4, 1	! block 39
	lw	t0, -20(sp)	! block 39
	addi	t0, t0, 1	! block 39
	sw	t0, -56(sp)	! block 39
	lw	t0, -56(sp)	! block 39
	slli	t1, t0, 2	! block 39
	lw	t0, -16(sp)	! block 39
	add	t0, t0, t1	! block 39
	lw	t0, 0(t0)	! block 39
	sw	t0, -60(sp)	! block 39
	li	t0, 0	! block 39
	lw	t1, -60(sp)	! block 39
	lw	t1, 0(t1)	! block 39
	li	t2, -1	! block 39
	bne	t1, t2, beq_else.21790
	lw	s0, -12(sp)	! block 40
	lw	s1, -8(sp)	! block 40
	lw	s2, -4(sp)	! block 40
	ret
beq_else.21790:
	li	t3, 99	! block 41
	bne	t1, t3, beq_else.21791
	lw	t1, -60(sp)	! block 42
	lw	t1, 4(t1)	! block 42
	bne	t1, t2, beq_else.21793
	jal	zero, beq_cont.21794
beq_else.21793:
	slli	t1, t1, 2	! block 45
	add	t1, s2, t1	! block 45
	lw	t1, 0(t1)	! block 45
	mv	t6, s1	! block 45
	mv	t2, s0	! block 45
	subi	sp, sp, 64	! block 45
	sw	ra, 0(sp)	! block 45
	lw	tmp, 0(t6)	! block 45
	jalr	ra, tmp, 0	! block 45
	lw	ra, 0(sp)	! block 45
	addi	sp, sp, 64	! block 45
	lw	t0, -60(sp)	! block 45
	lw	t1, 8(t0)	! block 45
	li	t0, -1	! block 45
	bne	t1, t0, beq_else.21795
	jal	zero, beq_cont.21796
beq_else.21795:
	slli	t0, t1, 2	! block 47
	add	t0, s2, t0	! block 47
	lw	t1, 0(t0)	! block 47
	li	t0, 0	! block 47
	mv	t6, s1	! block 47
	mv	t2, s0	! block 47
	subi	sp, sp, 64	! block 47
	sw	ra, 0(sp)	! block 47
	lw	tmp, 0(t6)	! block 47
	jalr	ra, tmp, 0	! block 47
	lw	ra, 0(sp)	! block 47
	addi	sp, sp, 64	! block 47
	li	t0, 3	! block 47
	lw	t6, -44(sp)	! block 47
	lw	t1, -60(sp)	! block 47
	mv	t2, s0	! block 47
	subi	sp, sp, 64	! block 47
	sw	ra, 0(sp)	! block 47
	lw	tmp, 0(t6)	! block 47
	jalr	ra, tmp, 0	! block 47
	lw	ra, 0(sp)	! block 47
	addi	sp, sp, 64	! block 47
beq_cont.21796:
beq_cont.21794:
	jal	zero, beq_cont.21792
beq_else.21791:
	slli	t2, t1, 2	! block 43
	lw	t0, -48(sp)	! block 43
	add	t0, t0, t2	! block 43
	lw	t0, 0(t0)	! block 43
	lw	t3, 40(t0)	! block 43
	flw	f0, 0(t3)	! block 43
	flw	f1, 4(t3)	! block 43
	li	t5, 2	! block 43
	flw	f2, 8(t3)	! block 43
	lw	t2, 4(s0)	! block 43
	slli	t1, t1, 2	! block 43
	add	t1, t2, t1	! block 43
	lw	t2, 0(t1)	! block 43
	lw	t1, 4(t0)	! block 43
	bne	t1, t4, beq_else.21797
	lw	t1, 0(s0)	! block 50
	lw	t6, -36(sp)	! block 50
	subi	sp, sp, 64	! block 50
	sw	ra, 0(sp)	! block 50
	lw	tmp, 0(t6)	! block 50
	jalr	ra, tmp, 0	! block 50
	lw	ra, 0(sp)	! block 50
	addi	sp, sp, 64	! block 50
	jal	zero, beq_cont.21798
beq_else.21797:
	bne	t1, t5, beq_else.21799
	flw	f0, 0(t2)	! block 52
	fisneg	t0, f0	! block 52
	li	t1, 0	! block 52
	bne	t0, t1, beq_else.21801
	li	t0, 0	! block 54
	jal	zero, beq_cont.21802
beq_else.21801:
	flw	f0, 0(t2)	! block 55
	flw	f1, 12(t3)	! block 55
	fmul	f0, f0, f1	! block 55
	lw	t0, -40(sp)	! block 55
	fsw	f0, 0(t0)	! block 55
	li	t0, 1	! block 55
beq_cont.21802:
	jal	zero, beq_cont.21800
beq_else.21799:
	lw	t6, -32(sp)	! block 53
	mv	t1, t2	! block 53
	mv	t2, t3	! block 53
	subi	sp, sp, 64	! block 53
	sw	ra, 0(sp)	! block 53
	lw	tmp, 0(t6)	! block 53
	jalr	ra, tmp, 0	! block 53
	lw	ra, 0(sp)	! block 53
	addi	sp, sp, 64	! block 53
beq_cont.21800:
beq_cont.21798:
	li	t1, 0	! block 58
	bne	t0, t1, beq_else.21803
	jal	zero, beq_cont.21804
beq_else.21803:
	lw	t0, -40(sp)	! block 60
	flw	f1, 0(t0)	! block 60
	lw	t0, -28(sp)	! block 60
	flw	f0, 0(t0)	! block 60
	fless	t1, f1, f0	! block 60
	li	t0, 0	! block 60
	bne	t1, t0, beq_else.21805
	jal	zero, beq_cont.21806
beq_else.21805:
	lw	t1, -60(sp)	! block 62
	lw	t2, 4(t1)	! block 62
	li	t1, -1	! block 62
	bne	t2, t1, beq_else.21807
	jal	zero, beq_cont.21808
beq_else.21807:
	slli	t1, t2, 2	! block 64
	add	t1, s2, t1	! block 64
	lw	t1, 0(t1)	! block 64
	mv	t6, s1	! block 64
	mv	t2, s0	! block 64
	subi	sp, sp, 64	! block 64
	sw	ra, 0(sp)	! block 64
	lw	tmp, 0(t6)	! block 64
	jalr	ra, tmp, 0	! block 64
	lw	ra, 0(sp)	! block 64
	addi	sp, sp, 64	! block 64
	lw	t0, -60(sp)	! block 64
	lw	t1, 8(t0)	! block 64
	li	t0, -1	! block 64
	bne	t1, t0, beq_else.21809
	jal	zero, beq_cont.21810
beq_else.21809:
	slli	t0, t1, 2	! block 66
	add	t0, s2, t0	! block 66
	lw	t1, 0(t0)	! block 66
	li	t0, 0	! block 66
	mv	t6, s1	! block 66
	mv	t2, s0	! block 66
	subi	sp, sp, 64	! block 66
	sw	ra, 0(sp)	! block 66
	lw	tmp, 0(t6)	! block 66
	jalr	ra, tmp, 0	! block 66
	lw	ra, 0(sp)	! block 66
	addi	sp, sp, 64	! block 66
	li	t0, 3	! block 66
	lw	t6, -44(sp)	! block 66
	lw	t1, -60(sp)	! block 66
	mv	t2, s0	! block 66
	subi	sp, sp, 64	! block 66
	sw	ra, 0(sp)	! block 66
	lw	tmp, 0(t6)	! block 66
	jalr	ra, tmp, 0	! block 66
	lw	ra, 0(sp)	! block 66
	addi	sp, sp, 64	! block 66
beq_cont.21810:
beq_cont.21808:
beq_cont.21806:
beq_cont.21804:
beq_cont.21792:
	lw	t0, -56(sp)	! block 71
	addi	t0, t0, 1	! block 71
	lw	t6, -24(sp)	! block 71
	lw	t1, -16(sp)	! block 71
	mv	t2, s0	! block 71
	lw	s0, -12(sp)	! block 71
	lw	s1, -8(sp)	! block 71
	lw	s2, -4(sp)	! block 71
	lw	tmp, 0(t6)	! block 71
	jalr	zero, tmp, 0	! block 71
judge_intersection_fast.2842:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
	mv	s0, t0	! block 1
	lw	t0, 40(t6)	! block 1
	sw	t0, -16(sp)	! block 1
	lw	t0, 36(t6)	! block 1
	sw	t0, -20(sp)	! block 1
	lw	t1, 32(t6)	! block 1
	lw	t0, 28(t6)	! block 1
	sw	t0, -24(sp)	! block 1
	lw	t0, 24(t6)	! block 1
	sw	t0, -28(sp)	! block 1
	lw	t0, 20(t6)	! block 1
	sw	t0, -32(sp)	! block 1
	lw	s2, 16(t6)	! block 1
	lw	t2, 12(t6)	! block 1
	lw	t3, 8(t6)	! block 1
	lw	t0, 4(t6)	! block 1
	sw	t0, -36(sp)	! block 1
	la	tmp, l.15289
	flw	f0, 0(tmp)	! block 1
	lw	t0, -20(sp)	! block 1
	fsw	f0, 0(t0)	! block 1
	li	t0, 0	! block 1
	lw	t2, 0(t2)	! block 1
	sw	t2, -40(sp)	! block 1
	lw	t2, -40(sp)	! block 1
	lw	s1, 0(t2)	! block 1
	lw	t4, 0(s1)	! block 1
	li	t2, -1	! block 1
	bne	t4, t2, beq_else.21811
	jal	zero, beq_cont.21812
beq_else.21811:
	li	t5, 99	! block 3
	bne	t4, t5, beq_else.21813
	lw	t1, 4(s1)	! block 4
	bne	t1, t2, beq_else.21815
	jal	zero, beq_cont.21816
beq_else.21815:
	slli	t2, t1, 2	! block 7
	lw	t1, -36(sp)	! block 7
	add	t1, t1, t2	! block 7
	lw	t1, 0(t1)	! block 7
	mv	t6, s2	! block 7
	mv	t2, s0	! block 7
	subi	sp, sp, 48	! block 7
	sw	ra, 0(sp)	! block 7
	lw	tmp, 0(t6)	! block 7
	jalr	ra, tmp, 0	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 48	! block 7
	lw	t1, 8(s1)	! block 7
	li	t0, -1	! block 7
	bne	t1, t0, beq_else.21817
	jal	zero, beq_cont.21818
beq_else.21817:
	slli	t1, t1, 2	! block 9
	lw	t0, -36(sp)	! block 9
	add	t0, t0, t1	! block 9
	lw	t1, 0(t0)	! block 9
	li	t0, 0	! block 9
	mv	t6, s2	! block 9
	mv	t2, s0	! block 9
	subi	sp, sp, 48	! block 9
	sw	ra, 0(sp)	! block 9
	lw	tmp, 0(t6)	! block 9
	jalr	ra, tmp, 0	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 48	! block 9
	li	t0, 3	! block 9
	lw	t6, -32(sp)	! block 9
	mv	t1, s1	! block 9
	mv	t2, s0	! block 9
	subi	sp, sp, 48	! block 9
	sw	ra, 0(sp)	! block 9
	lw	tmp, 0(t6)	! block 9
	jalr	ra, tmp, 0	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 48	! block 9
beq_cont.21818:
beq_cont.21816:
	jal	zero, beq_cont.21814
beq_else.21813:
	slli	t0, t4, 2	! block 5
	add	t0, t3, t0	! block 5
	lw	t0, 0(t0)	! block 5
	lw	t3, 40(t0)	! block 5
	flw	f0, 0(t3)	! block 5
	li	t5, 1	! block 5
	flw	f1, 4(t3)	! block 5
	li	t6, 2	! block 5
	flw	f2, 8(t3)	! block 5
	lw	t2, 4(s0)	! block 5
	slli	t4, t4, 2	! block 5
	add	t2, t2, t4	! block 5
	lw	t2, 0(t2)	! block 5
	lw	t4, 4(t0)	! block 5
	bne	t4, t5, beq_else.21819
	lw	t1, 0(s0)	! block 12
	lw	t6, -24(sp)	! block 12
	subi	sp, sp, 48	! block 12
	sw	ra, 0(sp)	! block 12
	lw	tmp, 0(t6)	! block 12
	jalr	ra, tmp, 0	! block 12
	lw	ra, 0(sp)	! block 12
	addi	sp, sp, 48	! block 12
	jal	zero, beq_cont.21820
beq_else.21819:
	bne	t4, t6, beq_else.21821
	flw	f0, 0(t2)	! block 14
	fisneg	t0, f0	! block 14
	li	t1, 0	! block 14
	bne	t0, t1, beq_else.21823
	li	t0, 0	! block 16
	jal	zero, beq_cont.21824
beq_else.21823:
	flw	f0, 0(t2)	! block 17
	flw	f1, 12(t3)	! block 17
	fmul	f0, f0, f1	! block 17
	lw	t0, -28(sp)	! block 17
	fsw	f0, 0(t0)	! block 17
	li	t0, 1	! block 17
beq_cont.21824:
	jal	zero, beq_cont.21822
beq_else.21821:
	mv	t6, t1	! block 15
	mv	t1, t2	! block 15
	mv	t2, t3	! block 15
	subi	sp, sp, 48	! block 15
	sw	ra, 0(sp)	! block 15
	lw	tmp, 0(t6)	! block 15
	jalr	ra, tmp, 0	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 48	! block 15
beq_cont.21822:
beq_cont.21820:
	li	t1, 0	! block 20
	bne	t0, t1, beq_else.21825
	jal	zero, beq_cont.21826
beq_else.21825:
	lw	t0, -28(sp)	! block 22
	flw	f1, 0(t0)	! block 22
	lw	t0, -20(sp)	! block 22
	flw	f0, 0(t0)	! block 22
	fless	t1, f1, f0	! block 22
	li	t0, 0	! block 22
	bne	t1, t0, beq_else.21827
	jal	zero, beq_cont.21828
beq_else.21827:
	lw	t2, 4(s1)	! block 24
	li	t1, -1	! block 24
	bne	t2, t1, beq_else.21829
	jal	zero, beq_cont.21830
beq_else.21829:
	slli	t2, t2, 2	! block 26
	lw	t1, -36(sp)	! block 26
	add	t1, t1, t2	! block 26
	lw	t1, 0(t1)	! block 26
	mv	t6, s2	! block 26
	mv	t2, s0	! block 26
	subi	sp, sp, 48	! block 26
	sw	ra, 0(sp)	! block 26
	lw	tmp, 0(t6)	! block 26
	jalr	ra, tmp, 0	! block 26
	lw	ra, 0(sp)	! block 26
	addi	sp, sp, 48	! block 26
	lw	t1, 8(s1)	! block 26
	li	t0, -1	! block 26
	bne	t1, t0, beq_else.21831
	jal	zero, beq_cont.21832
beq_else.21831:
	slli	t1, t1, 2	! block 28
	lw	t0, -36(sp)	! block 28
	add	t0, t0, t1	! block 28
	lw	t1, 0(t0)	! block 28
	li	t0, 0	! block 28
	mv	t6, s2	! block 28
	mv	t2, s0	! block 28
	subi	sp, sp, 48	! block 28
	sw	ra, 0(sp)	! block 28
	lw	tmp, 0(t6)	! block 28
	jalr	ra, tmp, 0	! block 28
	lw	ra, 0(sp)	! block 28
	addi	sp, sp, 48	! block 28
	li	t0, 3	! block 28
	lw	t6, -32(sp)	! block 28
	mv	t1, s1	! block 28
	mv	t2, s0	! block 28
	subi	sp, sp, 48	! block 28
	sw	ra, 0(sp)	! block 28
	lw	tmp, 0(t6)	! block 28
	jalr	ra, tmp, 0	! block 28
	lw	ra, 0(sp)	! block 28
	addi	sp, sp, 48	! block 28
beq_cont.21832:
beq_cont.21830:
beq_cont.21828:
beq_cont.21826:
beq_cont.21814:
	li	t0, 1	! block 33
	lw	t6, -16(sp)	! block 33
	lw	t1, -40(sp)	! block 33
	mv	t2, s0	! block 33
	subi	sp, sp, 48	! block 33
	sw	ra, 0(sp)	! block 33
	lw	tmp, 0(t6)	! block 33
	jalr	ra, tmp, 0	! block 33
	lw	ra, 0(sp)	! block 33
	addi	sp, sp, 48	! block 33
beq_cont.21812:
	lw	t0, -20(sp)	! block 34
	flw	f1, 0(t0)	! block 34
	la	tmp, l.15127
	flw	f0, 0(tmp)	! block 34
	fless	t0, f0, f1	! block 34
	li	t1, 0	! block 34
	bne	t0, t1, beq_else.21833
	li	t0, 0	! block 35
	lw	s0, -12(sp)	! block 35
	lw	s1, -8(sp)	! block 35
	lw	s2, -4(sp)	! block 35
	ret
beq_else.21833:
	la	tmp, l.15314
	flw	f0, 0(tmp)	! block 36
	fless	t0, f1, f0	! block 36
	lw	s0, -12(sp)	! block 36
	lw	s1, -8(sp)	! block 36
	lw	s2, -4(sp)	! block 36
	ret
get_nvector_second.2848:
	lw	t2, 8(t6)	! block 1
	lw	t4, 4(t6)	! block 1
	li	t3, 0	! block 1
	flw	f1, 0(t4)	! block 1
	lw	t1, 20(t0)	! block 1
	flw	f0, 0(t1)	! block 1
	fsub	f1, f1, f0	! block 1
	flw	f2, 4(t4)	! block 1
	lw	t1, 20(t0)	! block 1
	flw	f0, 4(t1)	! block 1
	fsub	f3, f2, f0	! block 1
	flw	f2, 8(t4)	! block 1
	lw	t1, 20(t0)	! block 1
	flw	f0, 8(t1)	! block 1
	fsub	f6, f2, f0	! block 1
	lw	t1, 16(t0)	! block 1
	flw	f0, 0(t1)	! block 1
	fmul	f5, f0, f1	! block 1
	lw	t1, 16(t0)	! block 1
	flw	f0, 4(t1)	! block 1
	fmul	f4, f0, f3	! block 1
	lw	t1, 16(t0)	! block 1
	flw	f0, 8(t1)	! block 1
	fmul	f2, f0, f6	! block 1
	lw	t1, 12(t0)	! block 1
	bne	t1, t3, beq_else.21834
	fsw	f5, 0(t2)	! block 2
	fsw	f4, 4(t2)	! block 2
	fsw	f2, 8(t2)	! block 2
	jal	zero, beq_cont.21835
beq_else.21834:
	lw	t1, 36(t0)	! block 3
	flw	f0, 8(t1)	! block 3
	fmul	f7, f0, f3	! block 3
	lw	t1, 36(t0)	! block 3
	flw	f0, 4(t1)	! block 3
	fmul	f0, f0, f6	! block 3
	fadd	f0, f7, f0	! block 3
	fhalf	f0, f0	! block 3
	fadd	f0, f0, f5	! block 3
	fsw	f0, 0(t2)	! block 3
	lw	t1, 36(t0)	! block 3
	flw	f0, 8(t1)	! block 3
	fmul	f5, f0, f1	! block 3
	lw	t1, 36(t0)	! block 3
	flw	f0, 0(t1)	! block 3
	fmul	f0, f0, f6	! block 3
	fadd	f0, f5, f0	! block 3
	fhalf	f0, f0	! block 3
	fadd	f0, f0, f4	! block 3
	fsw	f0, 4(t2)	! block 3
	lw	t1, 36(t0)	! block 3
	flw	f0, 4(t1)	! block 3
	fmul	f1, f0, f1	! block 3
	lw	t1, 36(t0)	! block 3
	flw	f0, 0(t1)	! block 3
	fmul	f0, f0, f3	! block 3
	fadd	f0, f1, f0	! block 3
	fhalf	f0, f0	! block 3
	fadd	f0, f0, f2	! block 3
	fsw	f0, 8(t2)	! block 3
beq_cont.21835:
	lw	t1, 24(t0)	! block 4
	mv	t0, t2	! block 4
	jal	zero, vecunit_sgn.2559	! block 4
get_nvector.2850:
	lw	t2, 12(t6)	! block 1
	lw	t3, 8(t6)	! block 1
	lw	t6, 4(t6)	! block 1
	lw	t4, 4(t0)	! block 1
	li	t5, 1	! block 1
	bne	t4, t5, beq_else.21836
	lw	t0, 0(t3)	! block 2
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 2
	fsw	f0, 0(t2)	! block 2
	fsw	f0, 4(t2)	! block 2
	fsw	f0, 8(t2)	! block 2
	subi	t3, t0, 1	! block 2
	slli	t0, t3, 2	! block 2
	add	t0, t1, t0	! block 2
	flw	f0, 0(t0)	! block 2
	fiszero	t1, f0	! block 2
	li	t0, 0	! block 2
	bne	t1, t0, beq_else.21837
	fispos	t1, f0	! block 4
	li	t0, 0	! block 4
	bne	t1, t0, beq_else.21839
	la	tmp, l.14488
	flw	f0, 0(tmp)	! block 6
	jal	zero, beq_cont.21840
beq_else.21839:
	la	tmp, l.14404
	flw	f0, 0(tmp)	! block 7
beq_cont.21840:
	jal	zero, beq_cont.21838
beq_else.21837:
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 5
beq_cont.21838:
	fneg	f0, f0	! block 9
	slli	t0, t3, 2	! block 9
	add	t0, t2, t0	! block 9
	fsw	f0, 0(t0)	! block 9
	ret
beq_else.21836:
	li	t1, 2	! block 3
	bne	t4, t1, beq_else.21841
	lw	t1, 16(t0)	! block 10
	flw	f0, 0(t1)	! block 10
	fneg	f0, f0	! block 10
	fsw	f0, 0(t2)	! block 10
	lw	t1, 16(t0)	! block 10
	flw	f0, 4(t1)	! block 10
	fneg	f0, f0	! block 10
	fsw	f0, 4(t2)	! block 10
	lw	t0, 16(t0)	! block 10
	flw	f0, 8(t0)	! block 10
	fneg	f0, f0	! block 10
	fsw	f0, 8(t2)	! block 10
	ret
beq_else.21841:
	lw	tmp, 0(t6)	! block 11
	jalr	zero, tmp, 0	! block 11
utexture.2853:
	fsw	f8, -4(sp)	! block 1
	sw	s2, -8(sp)	! block 1
	sw	s1, -12(sp)	! block 1
	sw	s0, -16(sp)	! block 1
	mv	s1, t1	! block 1
	mv	s0, t0	! block 1
	lw	s2, 12(t6)	! block 1
	flw	f8, 8(t6)	! block 1
	lw	t1, 0(s0)	! block 1
	lw	t0, 32(s0)	! block 1
	flw	f0, 0(t0)	! block 1
	fsw	f0, 0(s2)	! block 1
	lw	t0, 32(s0)	! block 1
	flw	f0, 4(t0)	! block 1
	fsw	f0, 4(s2)	! block 1
	lw	t0, 32(s0)	! block 1
	flw	f0, 8(t0)	! block 1
	fsw	f0, 8(s2)	! block 1
	li	t0, 1	! block 1
	bne	t1, t0, beq_else.21842
	flw	f0, 0(s1)	! block 2
	lw	t0, 20(s0)	! block 2
	flw	f1, 0(t0)	! block 2
	fsub	f2, f0, f1	! block 2
	la	tmp, l.15431
	flw	f0, 0(tmp)	! block 2
	fmul	f0, f0, f2	! block 2
	floor	f0, f0	! block 2
	la	tmp, l.15432
	flw	f1, 0(tmp)	! block 2
	fmul	f0, f0, f1	! block 2
	fsub	f0, f2, f0	! block 2
	la	tmp, l.15385
	flw	f1, 0(tmp)	! block 2
	fless	t1, f0, f1	! block 2
	flw	f0, 8(s1)	! block 2
	lw	t0, 20(s0)	! block 2
	flw	f1, 8(t0)	! block 2
	fsub	f2, f0, f1	! block 2
	la	tmp, l.15431
	flw	f0, 0(tmp)	! block 2
	fmul	f0, f0, f2	! block 2
	floor	f0, f0	! block 2
	la	tmp, l.15432
	flw	f1, 0(tmp)	! block 2
	fmul	f0, f0, f1	! block 2
	fsub	f0, f2, f0	! block 2
	la	tmp, l.15385
	flw	f1, 0(tmp)	! block 2
	fless	t2, f0, f1	! block 2
	li	t0, 0	! block 2
	bne	t1, t0, beq_else.21843
	bne	t2, t0, beq_else.21845
	la	tmp, l.15377
	flw	f0, 0(tmp)	! block 6
	jal	zero, beq_cont.21846
beq_else.21845:
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 7
beq_cont.21846:
	jal	zero, beq_cont.21844
beq_else.21843:
	bne	t2, t0, beq_else.21847
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 9
	jal	zero, beq_cont.21848
beq_else.21847:
	la	tmp, l.15377
	flw	f0, 0(tmp)	! block 10
beq_cont.21848:
beq_cont.21844:
	fsw	f0, 4(s2)	! block 12
	flw	f8, -4(sp)	! block 12
	lw	s0, -16(sp)	! block 12
	lw	s1, -12(sp)	! block 12
	lw	s2, -8(sp)	! block 12
	ret
beq_else.21842:
	li	t0, 2	! block 3
	bne	t1, t0, beq_else.21849
	flw	f0, 4(s1)	! block 13
	la	tmp, l.15408
	flw	f1, 0(tmp)	! block 13
	fmul	f0, f0, f1	! block 13
	la	tmp, l.14330
	flw	f1, 0(tmp)	! block 13
	fless	t0, f1, f0	! block 13
	li	t1, 0	! block 13
	bne	t0, t1, beq_else.21850
	la	tmp, l.14333
	flw	f2, 0(tmp)	! block 15
	fadd	f0, f2, f0	! block 15
	fless	t0, f1, f0	! block 15
	li	t1, 0	! block 15
	bne	t0, t1, beq_else.21852
	fadd	f0, f2, f0	! block 17
	subi	sp, sp, 24	! block 17
	sw	ra, 0(sp)	! block 17
	jal	ra, normalize.2484	! block 17
	lw	ra, 0(sp)	! block 17
	addi	sp, sp, 24	! block 17
	jal	zero, beq_cont.21853
beq_else.21852:
	fless	t0, f2, f0	! block 18
	li	t1, 0	! block 18
	bne	t0, t1, beq_else.21854
	jal	zero, beq_cont.21855
beq_else.21854:
	fsub	f0, f0, f2	! block 20
	subi	sp, sp, 24	! block 20
	sw	ra, 0(sp)	! block 20
	jal	ra, normalize.2484	! block 20
	lw	ra, 0(sp)	! block 20
	addi	sp, sp, 24	! block 20
beq_cont.21855:
beq_cont.21853:
	jal	zero, beq_cont.21851
beq_else.21850:
	la	tmp, l.14333
	flw	f2, 0(tmp)	! block 16
	fless	t0, f2, f0	! block 16
	li	t1, 0	! block 16
	bne	t0, t1, beq_else.21856
	jal	zero, beq_cont.21857
beq_else.21856:
	fsub	f0, f0, f2	! block 24
	fless	t0, f1, f0	! block 24
	li	t1, 0	! block 24
	bne	t0, t1, beq_else.21858
	fadd	f0, f2, f0	! block 25
	subi	sp, sp, 24	! block 25
	sw	ra, 0(sp)	! block 25
	jal	ra, normalize.2484	! block 25
	lw	ra, 0(sp)	! block 25
	addi	sp, sp, 24	! block 25
	jal	zero, beq_cont.21859
beq_else.21858:
	fless	t0, f2, f0	! block 26
	li	t1, 0	! block 26
	bne	t0, t1, beq_else.21860
	jal	zero, beq_cont.21861
beq_else.21860:
	fsub	f0, f0, f2	! block 28
	subi	sp, sp, 24	! block 28
	sw	ra, 0(sp)	! block 28
	jal	ra, normalize.2484	! block 28
	lw	ra, 0(sp)	! block 28
	addi	sp, sp, 24	! block 28
beq_cont.21861:
beq_cont.21859:
beq_cont.21857:
beq_cont.21851:
	fless	t0, f0, f8	! block 32
	li	t1, 0	! block 32
	bne	t0, t1, beq_else.21862
	fsub	f0, f0, f8	! block 33
	la	tmp, l.14403
	flw	f1, 0(tmp)	! block 33
	fless	t0, f0, f1	! block 33
	li	t1, 0	! block 33
	bne	t0, t1, beq_else.21864
	fsub	f0, f8, f0	! block 35
	subi	sp, sp, 24	! block 35
	sw	ra, 0(sp)	! block 35
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 35
	lw	ra, 0(sp)	! block 35
	addi	sp, sp, 24	! block 35
	jal	zero, beq_cont.21865
beq_else.21864:
	subi	sp, sp, 24	! block 36
	sw	ra, 0(sp)	! block 36
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 36
	lw	ra, 0(sp)	! block 36
	addi	sp, sp, 24	! block 36
beq_cont.21865:
	fneg	f0, f0	! block 37
	jal	zero, beq_cont.21863
beq_else.21862:
	la	tmp, l.14403
	flw	f1, 0(tmp)	! block 34
	fless	t0, f0, f1	! block 34
	li	t1, 0	! block 34
	bne	t0, t1, beq_else.21866
	fsub	f0, f8, f0	! block 38
	subi	sp, sp, 24	! block 38
	sw	ra, 0(sp)	! block 38
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 38
	lw	ra, 0(sp)	! block 38
	addi	sp, sp, 24	! block 38
	jal	zero, beq_cont.21867
beq_else.21866:
	subi	sp, sp, 24	! block 39
	sw	ra, 0(sp)	! block 39
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 39
	lw	ra, 0(sp)	! block 39
	addi	sp, sp, 24	! block 39
beq_cont.21867:
beq_cont.21863:
	fsqr	f2, f0	! block 41
	la	tmp, l.15377
	flw	f0, 0(tmp)	! block 41
	fmul	f0, f0, f2	! block 41
	fsw	f0, 0(s2)	! block 41
	la	tmp, l.15377
	flw	f0, 0(tmp)	! block 41
	la	tmp, l.14404
	flw	f1, 0(tmp)	! block 41
	fsub	f1, f1, f2	! block 41
	fmul	f0, f0, f1	! block 41
	fsw	f0, 4(s2)	! block 41
	flw	f8, -4(sp)	! block 41
	lw	s0, -16(sp)	! block 41
	lw	s1, -12(sp)	! block 41
	lw	s2, -8(sp)	! block 41
	ret
beq_else.21849:
	li	t0, 3	! block 14
	bne	t1, t0, beq_else.21868
	flw	f0, 0(s1)	! block 42
	lw	t0, 20(s0)	! block 42
	flw	f1, 0(t0)	! block 42
	fsub	f2, f0, f1	! block 42
	flw	f0, 8(s1)	! block 42
	lw	t0, 20(s0)	! block 42
	flw	f1, 8(t0)	! block 42
	fsub	f1, f0, f1	! block 42
	fsqr	f0, f2	! block 42
	fsqr	f1, f1	! block 42
	fadd	f0, f0, f1	! block 42
	fsqrt	f1, f0	! block 42
	la	tmp, l.15385
	flw	f0, 0(tmp)	! block 42
	finv	f0, f0	! block 42
	fmul	f1, f1, f0	! block 42
	floor	f0, f1	! block 42
	fsub	f0, f1, f0	! block 42
	la	tmp, l.15366
	flw	f1, 0(tmp)	! block 42
	fmul	f0, f0, f1	! block 42
	la	tmp, l.14330
	flw	f1, 0(tmp)	! block 42
	fless	t0, f1, f0	! block 42
	li	t1, 0	! block 42
	bne	t0, t1, beq_else.21869
	la	tmp, l.14333
	flw	f2, 0(tmp)	! block 44
	fadd	f0, f2, f0	! block 44
	fless	t0, f1, f0	! block 44
	li	t1, 0	! block 44
	bne	t0, t1, beq_else.21871
	fadd	f0, f2, f0	! block 46
	subi	sp, sp, 24	! block 46
	sw	ra, 0(sp)	! block 46
	jal	ra, normalize.2484	! block 46
	lw	ra, 0(sp)	! block 46
	addi	sp, sp, 24	! block 46
	jal	zero, beq_cont.21872
beq_else.21871:
	fless	t0, f2, f0	! block 47
	li	t1, 0	! block 47
	bne	t0, t1, beq_else.21873
	jal	zero, beq_cont.21874
beq_else.21873:
	fsub	f0, f0, f2	! block 49
	subi	sp, sp, 24	! block 49
	sw	ra, 0(sp)	! block 49
	jal	ra, normalize.2484	! block 49
	lw	ra, 0(sp)	! block 49
	addi	sp, sp, 24	! block 49
beq_cont.21874:
beq_cont.21872:
	jal	zero, beq_cont.21870
beq_else.21869:
	la	tmp, l.14333
	flw	f2, 0(tmp)	! block 45
	fless	t0, f2, f0	! block 45
	li	t1, 0	! block 45
	bne	t0, t1, beq_else.21875
	jal	zero, beq_cont.21876
beq_else.21875:
	fsub	f0, f0, f2	! block 53
	fless	t0, f1, f0	! block 53
	li	t1, 0	! block 53
	bne	t0, t1, beq_else.21877
	fadd	f0, f2, f0	! block 54
	subi	sp, sp, 24	! block 54
	sw	ra, 0(sp)	! block 54
	jal	ra, normalize.2484	! block 54
	lw	ra, 0(sp)	! block 54
	addi	sp, sp, 24	! block 54
	jal	zero, beq_cont.21878
beq_else.21877:
	fless	t0, f2, f0	! block 55
	li	t1, 0	! block 55
	bne	t0, t1, beq_else.21879
	jal	zero, beq_cont.21880
beq_else.21879:
	fsub	f0, f0, f2	! block 57
	subi	sp, sp, 24	! block 57
	sw	ra, 0(sp)	! block 57
	jal	ra, normalize.2484	! block 57
	lw	ra, 0(sp)	! block 57
	addi	sp, sp, 24	! block 57
beq_cont.21880:
beq_cont.21878:
beq_cont.21876:
beq_cont.21870:
	fless	t0, f0, f8	! block 61
	li	t1, 0	! block 61
	bne	t0, t1, beq_else.21881
	fsub	f0, f0, f8	! block 62
	la	tmp, l.14403
	flw	f1, 0(tmp)	! block 62
	fless	t0, f0, f1	! block 62
	li	t1, 0	! block 62
	bne	t0, t1, beq_else.21883
	fsub	f0, f8, f0	! block 64
	subi	sp, sp, 24	! block 64
	sw	ra, 0(sp)	! block 64
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 64
	lw	ra, 0(sp)	! block 64
	addi	sp, sp, 24	! block 64
	fneg	f0, f0	! block 64
	jal	zero, beq_cont.21884
beq_else.21883:
	subi	sp, sp, 24	! block 65
	sw	ra, 0(sp)	! block 65
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 65
	lw	ra, 0(sp)	! block 65
	addi	sp, sp, 24	! block 65
beq_cont.21884:
	fneg	f0, f0	! block 66
	jal	zero, beq_cont.21882
beq_else.21881:
	la	tmp, l.14403
	flw	f1, 0(tmp)	! block 63
	fless	t0, f0, f1	! block 63
	li	t1, 0	! block 63
	bne	t0, t1, beq_else.21885
	fsub	f0, f8, f0	! block 67
	subi	sp, sp, 24	! block 67
	sw	ra, 0(sp)	! block 67
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 67
	lw	ra, 0(sp)	! block 67
	addi	sp, sp, 24	! block 67
	fneg	f0, f0	! block 67
	jal	zero, beq_cont.21886
beq_else.21885:
	subi	sp, sp, 24	! block 68
	sw	ra, 0(sp)	! block 68
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 68
	lw	ra, 0(sp)	! block 68
	addi	sp, sp, 24	! block 68
beq_cont.21886:
beq_cont.21882:
	fsqr	f1, f0	! block 70
	la	tmp, l.15377
	flw	f0, 0(tmp)	! block 70
	fmul	f0, f0, f1	! block 70
	fsw	f0, 4(s2)	! block 70
	la	tmp, l.14404
	flw	f0, 0(tmp)	! block 70
	fsub	f0, f0, f1	! block 70
	la	tmp, l.15377
	flw	f1, 0(tmp)	! block 70
	fmul	f0, f0, f1	! block 70
	fsw	f0, 8(s2)	! block 70
	flw	f8, -4(sp)	! block 70
	lw	s0, -16(sp)	! block 70
	lw	s1, -12(sp)	! block 70
	lw	s2, -8(sp)	! block 70
	ret
beq_else.21868:
	li	t0, 4	! block 43
	bne	t1, t0, beq_else.21887
	flw	f0, 0(s1)	! block 71
	lw	t0, 20(s0)	! block 71
	flw	f1, 0(t0)	! block 71
	fsub	f0, f0, f1	! block 71
	lw	t0, 16(s0)	! block 71
	flw	f1, 0(t0)	! block 71
	fsqrt	f1, f1	! block 71
	fmul	f2, f0, f1	! block 71
	flw	f0, 8(s1)	! block 71
	lw	t0, 20(s0)	! block 71
	flw	f1, 8(t0)	! block 71
	fsub	f0, f0, f1	! block 71
	lw	t0, 16(s0)	! block 71
	flw	f1, 8(t0)	! block 71
	fsqrt	f1, f1	! block 71
	fmul	f3, f0, f1	! block 71
	fsqr	f0, f2	! block 71
	fsqr	f1, f3	! block 71
	fadd	f8, f0, f1	! block 71
	fabs	f0, f2	! block 71
	la	tmp, l.15360
	flw	f1, 0(tmp)	! block 71
	fless	t0, f0, f1	! block 71
	li	t1, 0	! block 71
	bne	t0, t1, beq_else.21888
	finv	f0, f2	! block 73
	fmul	f0, f3, f0	! block 73
	fabs	f0, f0	! block 73
	la	tmp, l.14330
	flw	f1, 0(tmp)	! block 73
	fless	t0, f1, f0	! block 73
	li	t1, 0	! block 73
	bne	t0, t1, beq_else.21890
	fneg	f0, f0	! block 75
	subi	sp, sp, 24	! block 75
	sw	ra, 0(sp)	! block 75
	jal	ra, atan_reduce.2502	! block 75
	lw	ra, 0(sp)	! block 75
	addi	sp, sp, 24	! block 75
	fneg	f0, f0	! block 75
	jal	zero, beq_cont.21891
beq_else.21890:
	subi	sp, sp, 24	! block 76
	sw	ra, 0(sp)	! block 76
	jal	ra, atan_reduce.2502	! block 76
	lw	ra, 0(sp)	! block 76
	addi	sp, sp, 24	! block 76
beq_cont.21891:
	la	tmp, l.15365
	flw	f1, 0(tmp)	! block 77
	fmul	f0, f0, f1	! block 77
	la	tmp, l.15366
	flw	f1, 0(tmp)	! block 77
	finv	f1, f1	! block 77
	fmul	f1, f0, f1	! block 77
	jal	zero, beq_cont.21889
beq_else.21888:
	la	tmp, l.15361
	flw	f1, 0(tmp)	! block 74
beq_cont.21889:
	floor	f0, f1	! block 78
	fsub	f0, f1, f0	! block 78
	fsw	f0, -20(sp)	! block 78
	flw	f0, 4(s1)	! block 78
	lw	t0, 20(s0)	! block 78
	flw	f1, 4(t0)	! block 78
	fsub	f0, f0, f1	! block 78
	lw	t0, 16(s0)	! block 78
	flw	f1, 4(t0)	! block 78
	fsqrt	f1, f1	! block 78
	fmul	f2, f0, f1	! block 78
	fabs	f0, f8	! block 78
	la	tmp, l.15360
	flw	f1, 0(tmp)	! block 78
	fless	t0, f0, f1	! block 78
	li	t1, 0	! block 78
	bne	t0, t1, beq_else.21892
	finv	f0, f8	! block 79
	fmul	f0, f2, f0	! block 79
	fabs	f0, f0	! block 79
	la	tmp, l.14330
	flw	f1, 0(tmp)	! block 79
	fless	t0, f1, f0	! block 79
	li	t1, 0	! block 79
	bne	t0, t1, beq_else.21894
	fneg	f0, f0	! block 81
	subi	sp, sp, 24	! block 81
	sw	ra, 0(sp)	! block 81
	jal	ra, atan_reduce.2502	! block 81
	lw	ra, 0(sp)	! block 81
	addi	sp, sp, 24	! block 81
	fneg	f0, f0	! block 81
	jal	zero, beq_cont.21895
beq_else.21894:
	subi	sp, sp, 24	! block 82
	sw	ra, 0(sp)	! block 82
	jal	ra, atan_reduce.2502	! block 82
	lw	ra, 0(sp)	! block 82
	addi	sp, sp, 24	! block 82
beq_cont.21895:
	la	tmp, l.15365
	flw	f1, 0(tmp)	! block 83
	fmul	f0, f0, f1	! block 83
	la	tmp, l.15366
	flw	f1, 0(tmp)	! block 83
	finv	f1, f1	! block 83
	fmul	f1, f0, f1	! block 83
	jal	zero, beq_cont.21893
beq_else.21892:
	la	tmp, l.15361
	flw	f1, 0(tmp)	! block 80
beq_cont.21893:
	floor	f0, f1	! block 84
	fsub	f3, f1, f0	! block 84
	la	tmp, l.15375
	flw	f0, 0(tmp)	! block 84
	la	tmp, l.15376
	flw	f1, 0(tmp)	! block 84
	flw	f2, -20(sp)	! block 84
	fsub	f1, f1, f2	! block 84
	fsqr	f1, f1	! block 84
	fsub	f0, f0, f1	! block 84
	la	tmp, l.15376
	flw	f1, 0(tmp)	! block 84
	fsub	f1, f1, f3	! block 84
	fsqr	f1, f1	! block 84
	fsub	f0, f0, f1	! block 84
	fisneg	t0, f0	! block 84
	li	t1, 0	! block 84
	bne	t0, t1, beq_else.21896
	jal	zero, beq_cont.21897
beq_else.21896:
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 86
beq_cont.21897:
	la	tmp, l.15377
	flw	f1, 0(tmp)	! block 87
	fmul	f0, f1, f0	! block 87
	la	tmp, l.15378
	flw	f1, 0(tmp)	! block 87
	finv	f1, f1	! block 87
	fmul	f0, f0, f1	! block 87
	fsw	f0, 8(s2)	! block 87
	flw	f8, -4(sp)	! block 87
	lw	s0, -16(sp)	! block 87
	lw	s1, -12(sp)	! block 87
	lw	s2, -8(sp)	! block 87
	ret
beq_else.21887:
	flw	f8, -4(sp)	! block 72
	lw	s0, -16(sp)	! block 72
	lw	s1, -12(sp)	! block 72
	lw	s2, -8(sp)	! block 72
	ret
trace_reflections.2860:
	fsw	f15, -4(sp)	! block 1
	fsw	f14, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	sw	s1, -16(sp)	! block 1
	sw	s0, -20(sp)	! block 1
	fmv	f14, f1	! block 1
	fmv	f15, f0	! block 1
	mv	s0, t1	! block 1
	sw	t0, -24(sp)	! block 1
	mv	s1, t6	! block 1
	lw	t6, 40(s1)	! block 1
	lw	t0, 36(s1)	! block 1
	sw	t0, -28(sp)	! block 1
	lw	t0, 32(s1)	! block 1
	sw	t0, -32(sp)	! block 1
	lw	t0, 28(s1)	! block 1
	sw	t0, -36(sp)	! block 1
	lw	s2, 24(s1)	! block 1
	lw	t2, 20(s1)	! block 1
	lw	t0, 16(s1)	! block 1
	sw	t0, -40(sp)	! block 1
	lw	t0, 12(s1)	! block 1
	sw	t0, -44(sp)	! block 1
	lw	t0, 8(s1)	! block 1
	sw	t0, -48(sp)	! block 1
	lw	t0, 4(s1)	! block 1
	sw	t0, -52(sp)	! block 1
	li	t1, 0	! block 1
	lw	t0, -24(sp)	! block 1
	blt	t0, t1, bge_else.21898
	lw	t0, -24(sp)	! block 2
	slli	t0, t0, 2	! block 2
	add	t0, t2, t0	! block 2
	lw	t0, 0(t0)	! block 2
	sw	t0, -56(sp)	! block 2
	lw	t0, -56(sp)	! block 2
	lw	t0, 4(t0)	! block 2
	sw	t0, -60(sp)	! block 2
	la	tmp, l.15289
	flw	f0, 0(tmp)	! block 2
	lw	t0, -28(sp)	! block 2
	fsw	f0, 0(t0)	! block 2
	li	t0, 0	! block 2
	lw	t1, -40(sp)	! block 2
	lw	t1, 0(t1)	! block 2
	lw	t2, -60(sp)	! block 2
	subi	sp, sp, 64	! block 2
	sw	ra, 0(sp)	! block 2
	lw	tmp, 0(t6)	! block 2
	jalr	ra, tmp, 0	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 64	! block 2
	lw	t0, -28(sp)	! block 2
	flw	f1, 0(t0)	! block 2
	la	tmp, l.15127
	flw	f0, 0(tmp)	! block 2
	fless	t0, f0, f1	! block 2
	li	t1, 0	! block 2
	bne	t0, t1, beq_else.21899
	li	t1, 0	! block 4
	jal	zero, beq_cont.21900
beq_else.21899:
	la	tmp, l.15314
	flw	f0, 0(tmp)	! block 5
	fless	t1, f1, f0	! block 5
beq_cont.21900:
	li	t0, 0	! block 6
	bne	t1, t0, beq_else.21901
	jal	zero, beq_cont.21902
beq_else.21901:
	lw	t1, -52(sp)	! block 8
	lw	t1, 0(t1)	! block 8
	slli	t2, t1, 2	! block 8
	lw	t1, -48(sp)	! block 8
	lw	t1, 0(t1)	! block 8
	add	t2, t2, t1	! block 8
	lw	t1, -56(sp)	! block 8
	lw	t1, 0(t1)	! block 8
	bne	t2, t1, beq_else.21903
	lw	t1, -40(sp)	! block 9
	lw	t1, 0(t1)	! block 9
	lw	t6, -36(sp)	! block 9
	subi	sp, sp, 64	! block 9
	sw	ra, 0(sp)	! block 9
	lw	tmp, 0(t6)	! block 9
	jalr	ra, tmp, 0	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 64	! block 9
	li	t1, 0	! block 9
	bne	t0, t1, beq_else.21905
	lw	t0, -60(sp)	! block 11
	lw	t1, 0(t0)	! block 11
	lw	t0, -44(sp)	! block 11
	flw	f0, 0(t0)	! block 11
	flw	f1, 0(t1)	! block 11
	fmul	f0, f0, f1	! block 11
	lw	t0, -44(sp)	! block 11
	flw	f1, 4(t0)	! block 11
	flw	f2, 4(t1)	! block 11
	fmul	f1, f1, f2	! block 11
	fadd	f0, f0, f1	! block 11
	lw	t0, -44(sp)	! block 11
	flw	f1, 8(t0)	! block 11
	flw	f2, 8(t1)	! block 11
	fmul	f1, f1, f2	! block 11
	fadd	f1, f0, f1	! block 11
	lw	t0, -56(sp)	! block 11
	flw	f4, 8(t0)	! block 11
	fmul	f0, f15, f4	! block 11
	fmul	f2, f0, f1	! block 11
	lw	t0, -60(sp)	! block 11
	lw	t0, 0(t0)	! block 11
	flw	f0, 0(s0)	! block 11
	flw	f1, 0(t0)	! block 11
	fmul	f0, f0, f1	! block 11
	flw	f1, 4(s0)	! block 11
	flw	f3, 4(t0)	! block 11
	fmul	f1, f1, f3	! block 11
	fadd	f0, f0, f1	! block 11
	flw	f1, 8(s0)	! block 11
	flw	f3, 8(t0)	! block 11
	fmul	f1, f1, f3	! block 11
	fadd	f0, f0, f1	! block 11
	fmul	f3, f0, f4	! block 11
	fispos	t0, f2	! block 11
	li	t1, 0	! block 11
	bne	t0, t1, beq_else.21907
	jal	zero, beq_cont.21908
beq_else.21907:
	flw	f0, 0(s2)	! block 14
	lw	t0, -32(sp)	! block 14
	flw	f1, 0(t0)	! block 14
	fmul	f1, f1, f2	! block 14
	fadd	f0, f0, f1	! block 14
	fsw	f0, 0(s2)	! block 14
	flw	f0, 4(s2)	! block 14
	lw	t0, -32(sp)	! block 14
	flw	f1, 4(t0)	! block 14
	fmul	f1, f1, f2	! block 14
	fadd	f0, f0, f1	! block 14
	fsw	f0, 4(s2)	! block 14
	flw	f0, 8(s2)	! block 14
	lw	t0, -32(sp)	! block 14
	flw	f1, 8(t0)	! block 14
	fmul	f1, f1, f2	! block 14
	fadd	f0, f0, f1	! block 14
	fsw	f0, 8(s2)	! block 14
beq_cont.21908:
	fispos	t0, f3	! block 15
	li	t1, 0	! block 15
	bne	t0, t1, beq_else.21909
	jal	zero, beq_cont.21910
beq_else.21909:
	fsqr	f0, f3	! block 17
	fsqr	f0, f0	! block 17
	fmul	f1, f0, f14	! block 17
	flw	f0, 0(s2)	! block 17
	fadd	f0, f0, f1	! block 17
	fsw	f0, 0(s2)	! block 17
	flw	f0, 4(s2)	! block 17
	fadd	f0, f0, f1	! block 17
	fsw	f0, 4(s2)	! block 17
	flw	f0, 8(s2)	! block 17
	fadd	f0, f0, f1	! block 17
	fsw	f0, 8(s2)	! block 17
beq_cont.21910:
	jal	zero, beq_cont.21906
beq_else.21905:
beq_cont.21906:
	jal	zero, beq_cont.21904
beq_else.21903:
beq_cont.21904:
beq_cont.21902:
	lw	t0, -24(sp)	! block 21
	subi	t0, t0, 1	! block 21
	mv	t6, s1	! block 21
	mv	t1, s0	! block 21
	fmv	f0, f15	! block 21
	fmv	f1, f14	! block 21
	flw	f14, -8(sp)	! block 21
	flw	f15, -4(sp)	! block 21
	lw	s0, -20(sp)	! block 21
	lw	s1, -16(sp)	! block 21
	lw	s2, -12(sp)	! block 21
	lw	tmp, 0(t6)	! block 21
	jalr	zero, tmp, 0	! block 21
bge_else.21898:
	flw	f14, -8(sp)	! block 3
	flw	f15, -4(sp)	! block 3
	lw	s0, -20(sp)	! block 3
	lw	s1, -16(sp)	! block 3
	lw	s2, -12(sp)	! block 3
	ret
trace_ray.2865:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
	fsw	f1, -16(sp)	! block 1
	fsw	f0, -20(sp)	! block 1
	sw	t2, -24(sp)	! block 1
	sw	t1, -28(sp)	! block 1
	sw	t0, -32(sp)	! block 1
	mv	s0, t6	! block 1
	lw	t0, 84(s0)	! block 1
	sw	t0, -36(sp)	! block 1
	lw	t0, 80(s0)	! block 1
	sw	t0, -40(sp)	! block 1
	lw	t6, 76(s0)	! block 1
	lw	t0, 72(s0)	! block 1
	sw	t0, -44(sp)	! block 1
	lw	t0, 68(s0)	! block 1
	sw	t0, -48(sp)	! block 1
	lw	t0, 64(s0)	! block 1
	sw	t0, -52(sp)	! block 1
	lw	t0, 60(s0)	! block 1
	sw	t0, -56(sp)	! block 1
	lw	t0, 56(s0)	! block 1
	sw	t0, -60(sp)	! block 1
	lw	t0, 52(s0)	! block 1
	sw	t0, -64(sp)	! block 1
	lw	s2, 48(s0)	! block 1
	lw	t0, 44(s0)	! block 1
	sw	t0, -68(sp)	! block 1
	lw	t0, 40(s0)	! block 1
	sw	t0, -72(sp)	! block 1
	lw	s1, 36(s0)	! block 1
	lw	t0, 32(s0)	! block 1
	sw	t0, -76(sp)	! block 1
	lw	t0, 28(s0)	! block 1
	sw	t0, -80(sp)	! block 1
	lw	t0, 24(s0)	! block 1
	sw	t0, -84(sp)	! block 1
	lw	t0, 20(s0)	! block 1
	sw	t0, -88(sp)	! block 1
	lw	t0, 16(s0)	! block 1
	sw	t0, -92(sp)	! block 1
	lw	t0, 12(s0)	! block 1
	sw	t0, -96(sp)	! block 1
	lw	t0, 8(s0)	! block 1
	sw	t0, -100(sp)	! block 1
	lw	t0, 4(s0)	! block 1
	sw	t0, -104(sp)	! block 1
	li	t1, 4	! block 1
	lw	t0, -32(sp)	! block 1
	blt	t1, t0, bge_else.21911
	lw	t0, -24(sp)	! block 2
	lw	t0, 8(t0)	! block 2
	sw	t0, -108(sp)	! block 2
	la	tmp, l.15289
	flw	f0, 0(tmp)	! block 2
	lw	t0, -44(sp)	! block 2
	fsw	f0, 0(t0)	! block 2
	li	t0, 0	! block 2
	lw	t1, -68(sp)	! block 2
	lw	t1, 0(t1)	! block 2
	lw	t2, -28(sp)	! block 2
	subi	sp, sp, 112	! block 2
	sw	ra, 0(sp)	! block 2
	lw	tmp, 0(t6)	! block 2
	jalr	ra, tmp, 0	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 112	! block 2
	lw	t0, -44(sp)	! block 2
	flw	f1, 0(t0)	! block 2
	la	tmp, l.15127
	flw	f0, 0(tmp)	! block 2
	fless	t0, f0, f1	! block 2
	li	t1, 0	! block 2
	bne	t0, t1, beq_else.21912
	li	t0, 0	! block 4
	jal	zero, beq_cont.21913
beq_else.21912:
	la	tmp, l.15314
	flw	f0, 0(tmp)	! block 5
	fless	t0, f1, f0	! block 5
beq_cont.21913:
	li	t1, 0	! block 6
	bne	t0, t1, beq_else.21914
	li	t1, -1	! block 7
	lw	t0, -32(sp)	! block 7
	slli	t2, t0, 2	! block 7
	lw	t0, -108(sp)	! block 7
	add	t0, t0, t2	! block 7
	sw	t1, 0(t0)	! block 7
	li	t1, 0	! block 7
	lw	t0, -32(sp)	! block 7
	bne	t0, t1, beq_else.21915
	lw	s0, -12(sp)	! block 9
	lw	s1, -8(sp)	! block 9
	lw	s2, -4(sp)	! block 9
	ret
beq_else.21915:
	lw	t0, -28(sp)	! block 10
	flw	f0, 0(t0)	! block 10
	lw	t0, -84(sp)	! block 10
	flw	f1, 0(t0)	! block 10
	fmul	f0, f0, f1	! block 10
	lw	t0, -28(sp)	! block 10
	flw	f1, 4(t0)	! block 10
	lw	t0, -84(sp)	! block 10
	flw	f2, 4(t0)	! block 10
	fmul	f1, f1, f2	! block 10
	fadd	f0, f0, f1	! block 10
	lw	t0, -28(sp)	! block 10
	flw	f1, 8(t0)	! block 10
	lw	t0, -84(sp)	! block 10
	flw	f2, 8(t0)	! block 10
	fmul	f1, f1, f2	! block 10
	fadd	f0, f0, f1	! block 10
	fneg	f1, f0	! block 10
	fispos	t0, f1	! block 10
	li	t1, 0	! block 10
	bne	t0, t1, beq_else.21916
	lw	s0, -12(sp)	! block 11
	lw	s1, -8(sp)	! block 11
	lw	s2, -4(sp)	! block 11
	ret
beq_else.21916:
	fsqr	f0, f1	! block 12
	fmul	f1, f0, f1	! block 12
	flw	f0, -20(sp)	! block 12
	fmul	f0, f1, f0	! block 12
	lw	t0, -104(sp)	! block 12
	flw	f1, 0(t0)	! block 12
	fmul	f1, f0, f1	! block 12
	flw	f0, 0(s2)	! block 12
	fadd	f0, f0, f1	! block 12
	fsw	f0, 0(s2)	! block 12
	flw	f0, 4(s2)	! block 12
	fadd	f0, f0, f1	! block 12
	fsw	f0, 4(s2)	! block 12
	flw	f0, 8(s2)	! block 12
	fadd	f0, f0, f1	! block 12
	fsw	f0, 8(s2)	! block 12
	lw	s0, -12(sp)	! block 12
	lw	s1, -8(sp)	! block 12
	lw	s2, -4(sp)	! block 12
	ret
beq_else.21914:
	lw	t0, -96(sp)	! block 8
	lw	t0, 0(t0)	! block 8
	sw	t0, -112(sp)	! block 8
	lw	t0, -112(sp)	! block 8
	slli	t1, t0, 2	! block 8
	lw	t0, -72(sp)	! block 8
	add	t0, t0, t1	! block 8
	lw	t0, 0(t0)	! block 8
	sw	t0, -116(sp)	! block 8
	lw	t0, -116(sp)	! block 8
	lw	t0, 8(t0)	! block 8
	sw	t0, -120(sp)	! block 8
	lw	t0, -116(sp)	! block 8
	lw	t0, 28(t0)	! block 8
	flw	f1, 0(t0)	! block 8
	flw	f0, -20(sp)	! block 8
	fmul	f0, f1, f0	! block 8
	fsw	f0, -124(sp)	! block 8
	lw	t0, -116(sp)	! block 8
	lw	t1, 4(t0)	! block 8
	li	t0, 1	! block 8
	bne	t1, t0, beq_else.21917
	lw	t0, -88(sp)	! block 13
	lw	t0, 0(t0)	! block 13
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 13
	fsw	f0, 0(s1)	! block 13
	fsw	f0, 4(s1)	! block 13
	fsw	f0, 8(s1)	! block 13
	subi	t2, t0, 1	! block 13
	slli	t1, t2, 2	! block 13
	lw	t0, -28(sp)	! block 13
	add	t0, t0, t1	! block 13
	flw	f0, 0(t0)	! block 13
	fiszero	t0, f0	! block 13
	li	t1, 0	! block 13
	bne	t0, t1, beq_else.21919
	fispos	t0, f0	! block 15
	li	t1, 0	! block 15
	bne	t0, t1, beq_else.21921
	la	tmp, l.14488
	flw	f0, 0(tmp)	! block 17
	jal	zero, beq_cont.21922
beq_else.21921:
	la	tmp, l.14404
	flw	f0, 0(tmp)	! block 18
beq_cont.21922:
	jal	zero, beq_cont.21920
beq_else.21919:
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 16
beq_cont.21920:
	fneg	f0, f0	! block 20
	slli	t0, t2, 2	! block 20
	add	t0, s1, t0	! block 20
	fsw	f0, 0(t0)	! block 20
	jal	zero, beq_cont.21918
beq_else.21917:
	li	t0, 2	! block 14
	bne	t1, t0, beq_else.21923
	lw	t0, -116(sp)	! block 21
	lw	t0, 16(t0)	! block 21
	flw	f0, 0(t0)	! block 21
	fneg	f0, f0	! block 21
	fsw	f0, 0(s1)	! block 21
	lw	t0, -116(sp)	! block 21
	lw	t0, 16(t0)	! block 21
	flw	f0, 4(t0)	! block 21
	fneg	f0, f0	! block 21
	fsw	f0, 4(s1)	! block 21
	lw	t0, -116(sp)	! block 21
	lw	t0, 16(t0)	! block 21
	flw	f0, 8(t0)	! block 21
	fneg	f0, f0	! block 21
	fsw	f0, 8(s1)	! block 21
	jal	zero, beq_cont.21924
beq_else.21923:
	lw	t6, -100(sp)	! block 22
	lw	t0, -116(sp)	! block 22
	subi	sp, sp, 128	! block 22
	sw	ra, 0(sp)	! block 22
	lw	tmp, 0(t6)	! block 22
	jalr	ra, tmp, 0	! block 22
	lw	ra, 0(sp)	! block 22
	addi	sp, sp, 128	! block 22
beq_cont.21924:
beq_cont.21918:
	lw	t0, -92(sp)	! block 24
	flw	f0, 0(t0)	! block 24
	lw	t0, -56(sp)	! block 24
	fsw	f0, 0(t0)	! block 24
	lw	t0, -92(sp)	! block 24
	flw	f0, 4(t0)	! block 24
	lw	t0, -56(sp)	! block 24
	fsw	f0, 4(t0)	! block 24
	lw	t0, -92(sp)	! block 24
	flw	f0, 8(t0)	! block 24
	lw	t0, -56(sp)	! block 24
	fsw	f0, 8(t0)	! block 24
	lw	t6, -36(sp)	! block 24
	lw	t0, -116(sp)	! block 24
	lw	t1, -92(sp)	! block 24
	subi	sp, sp, 128	! block 24
	sw	ra, 0(sp)	! block 24
	lw	tmp, 0(t6)	! block 24
	jalr	ra, tmp, 0	! block 24
	lw	ra, 0(sp)	! block 24
	addi	sp, sp, 128	! block 24
	lw	t0, -112(sp)	! block 24
	slli	t1, t0, 2	! block 24
	lw	t0, -88(sp)	! block 24
	lw	t0, 0(t0)	! block 24
	add	t1, t1, t0	! block 24
	lw	t0, -32(sp)	! block 24
	slli	t2, t0, 2	! block 24
	lw	t0, -108(sp)	! block 24
	add	t0, t0, t2	! block 24
	sw	t1, 0(t0)	! block 24
	lw	t0, -24(sp)	! block 24
	lw	t1, 4(t0)	! block 24
	lw	t0, -32(sp)	! block 24
	slli	t0, t0, 2	! block 24
	add	t0, t1, t0	! block 24
	lw	t1, 0(t0)	! block 24
	lw	t0, -92(sp)	! block 24
	flw	f0, 0(t0)	! block 24
	fsw	f0, 0(t1)	! block 24
	lw	t0, -92(sp)	! block 24
	flw	f0, 4(t0)	! block 24
	fsw	f0, 4(t1)	! block 24
	lw	t0, -92(sp)	! block 24
	flw	f0, 8(t0)	! block 24
	fsw	f0, 8(t1)	! block 24
	lw	t0, -24(sp)	! block 24
	lw	t2, 12(t0)	! block 24
	lw	t0, -116(sp)	! block 24
	lw	t0, 28(t0)	! block 24
	flw	f0, 0(t0)	! block 24
	la	tmp, l.15376
	flw	f1, 0(tmp)	! block 24
	fless	t0, f0, f1	! block 24
	li	t1, 0	! block 24
	bne	t0, t1, beq_else.21925
	li	t1, 1	! block 25
	lw	t0, -32(sp)	! block 25
	slli	t0, t0, 2	! block 25
	add	t0, t2, t0	! block 25
	sw	t1, 0(t0)	! block 25
	lw	t0, -24(sp)	! block 25
	lw	t2, 16(t0)	! block 25
	lw	t0, -32(sp)	! block 25
	slli	t0, t0, 2	! block 25
	add	t0, t2, t0	! block 25
	lw	t1, 0(t0)	! block 25
	lw	t0, -48(sp)	! block 25
	flw	f0, 0(t0)	! block 25
	fsw	f0, 0(t1)	! block 25
	lw	t0, -48(sp)	! block 25
	flw	f0, 4(t0)	! block 25
	fsw	f0, 4(t1)	! block 25
	lw	t0, -48(sp)	! block 25
	flw	f0, 8(t0)	! block 25
	fsw	f0, 8(t1)	! block 25
	lw	t0, -32(sp)	! block 25
	slli	t0, t0, 2	! block 25
	add	t0, t2, t0	! block 25
	lw	t0, 0(t0)	! block 25
	la	tmp, l.15514
	flw	f1, 0(tmp)	! block 25
	flw	f0, -124(sp)	! block 25
	fmul	f1, f1, f0	! block 25
	flw	f0, 0(t0)	! block 25
	fmul	f0, f0, f1	! block 25
	fsw	f0, 0(t0)	! block 25
	flw	f0, 4(t0)	! block 25
	fmul	f0, f0, f1	! block 25
	fsw	f0, 4(t0)	! block 25
	flw	f0, 8(t0)	! block 25
	fmul	f0, f0, f1	! block 25
	fsw	f0, 8(t0)	! block 25
	lw	t0, -24(sp)	! block 25
	lw	t1, 28(t0)	! block 25
	lw	t0, -32(sp)	! block 25
	slli	t0, t0, 2	! block 25
	add	t0, t1, t0	! block 25
	lw	t0, 0(t0)	! block 25
	flw	f0, 0(s1)	! block 25
	fsw	f0, 0(t0)	! block 25
	flw	f0, 4(s1)	! block 25
	fsw	f0, 4(t0)	! block 25
	flw	f0, 8(s1)	! block 25
	fsw	f0, 8(t0)	! block 25
	jal	zero, beq_cont.21926
beq_else.21925:
	lw	t0, -32(sp)	! block 26
	slli	t0, t0, 2	! block 26
	add	t0, t2, t0	! block 26
	sw	t1, 0(t0)	! block 26
beq_cont.21926:
	la	tmp, l.15528
	flw	f5, 0(tmp)	! block 27
	lw	t0, -28(sp)	! block 27
	flw	f3, 0(t0)	! block 27
	flw	f4, 0(s1)	! block 27
	fmul	f0, f3, f4	! block 27
	lw	t0, -28(sp)	! block 27
	flw	f1, 4(t0)	! block 27
	flw	f2, 4(s1)	! block 27
	fmul	f1, f1, f2	! block 27
	fadd	f0, f0, f1	! block 27
	lw	t0, -28(sp)	! block 27
	flw	f1, 8(t0)	! block 27
	flw	f2, 8(s1)	! block 27
	fmul	f1, f1, f2	! block 27
	fadd	f0, f0, f1	! block 27
	fmul	f2, f5, f0	! block 27
	fmul	f0, f4, f2	! block 27
	fadd	f0, f0, f3	! block 27
	lw	t0, -28(sp)	! block 27
	fsw	f0, 0(t0)	! block 27
	lw	t0, -28(sp)	! block 27
	flw	f0, 4(t0)	! block 27
	flw	f1, 4(s1)	! block 27
	fmul	f1, f1, f2	! block 27
	fadd	f0, f0, f1	! block 27
	lw	t0, -28(sp)	! block 27
	fsw	f0, 4(t0)	! block 27
	lw	t0, -28(sp)	! block 27
	flw	f0, 8(t0)	! block 27
	flw	f1, 8(s1)	! block 27
	fmul	f1, f1, f2	! block 27
	fadd	f0, f0, f1	! block 27
	lw	t0, -28(sp)	! block 27
	fsw	f0, 8(t0)	! block 27
	lw	t0, -116(sp)	! block 27
	lw	t0, 28(t0)	! block 27
	flw	f1, 4(t0)	! block 27
	flw	f0, -20(sp)	! block 27
	fmul	f0, f1, f0	! block 27
	fsw	f0, -128(sp)	! block 27
	li	t0, 0	! block 27
	lw	t1, -68(sp)	! block 27
	lw	t1, 0(t1)	! block 27
	lw	t6, -60(sp)	! block 27
	subi	sp, sp, 136	! block 27
	sw	ra, 0(sp)	! block 27
	lw	tmp, 0(t6)	! block 27
	jalr	ra, tmp, 0	! block 27
	lw	ra, 0(sp)	! block 27
	addi	sp, sp, 136	! block 27
	li	t1, 0	! block 27
	bne	t0, t1, beq_else.21927
	flw	f0, 0(s1)	! block 28
	lw	t0, -84(sp)	! block 28
	flw	f1, 0(t0)	! block 28
	fmul	f0, f0, f1	! block 28
	flw	f1, 4(s1)	! block 28
	lw	t0, -84(sp)	! block 28
	flw	f2, 4(t0)	! block 28
	fmul	f1, f1, f2	! block 28
	fadd	f0, f0, f1	! block 28
	flw	f1, 8(s1)	! block 28
	lw	t0, -84(sp)	! block 28
	flw	f2, 8(t0)	! block 28
	fmul	f1, f1, f2	! block 28
	fadd	f0, f0, f1	! block 28
	fneg	f1, f0	! block 28
	flw	f0, -124(sp)	! block 28
	fmul	f2, f1, f0	! block 28
	lw	t0, -28(sp)	! block 28
	flw	f0, 0(t0)	! block 28
	lw	t0, -84(sp)	! block 28
	flw	f1, 0(t0)	! block 28
	fmul	f0, f0, f1	! block 28
	lw	t0, -28(sp)	! block 28
	flw	f1, 4(t0)	! block 28
	lw	t0, -84(sp)	! block 28
	flw	f3, 4(t0)	! block 28
	fmul	f1, f1, f3	! block 28
	fadd	f0, f0, f1	! block 28
	lw	t0, -28(sp)	! block 28
	flw	f1, 8(t0)	! block 28
	lw	t0, -84(sp)	! block 28
	flw	f3, 8(t0)	! block 28
	fmul	f1, f1, f3	! block 28
	fadd	f0, f0, f1	! block 28
	fneg	f3, f0	! block 28
	fispos	t0, f2	! block 28
	li	t1, 0	! block 28
	bne	t0, t1, beq_else.21929
	jal	zero, beq_cont.21930
beq_else.21929:
	flw	f0, 0(s2)	! block 31
	lw	t0, -48(sp)	! block 31
	flw	f1, 0(t0)	! block 31
	fmul	f1, f1, f2	! block 31
	fadd	f0, f0, f1	! block 31
	fsw	f0, 0(s2)	! block 31
	flw	f0, 4(s2)	! block 31
	lw	t0, -48(sp)	! block 31
	flw	f1, 4(t0)	! block 31
	fmul	f1, f1, f2	! block 31
	fadd	f0, f0, f1	! block 31
	fsw	f0, 4(s2)	! block 31
	flw	f0, 8(s2)	! block 31
	lw	t0, -48(sp)	! block 31
	flw	f1, 8(t0)	! block 31
	fmul	f1, f1, f2	! block 31
	fadd	f0, f0, f1	! block 31
	fsw	f0, 8(s2)	! block 31
beq_cont.21930:
	fispos	t0, f3	! block 32
	li	t1, 0	! block 32
	bne	t0, t1, beq_else.21931
	jal	zero, beq_cont.21932
beq_else.21931:
	fsqr	f0, f3	! block 34
	fsqr	f1, f0	! block 34
	flw	f0, -128(sp)	! block 34
	fmul	f1, f1, f0	! block 34
	flw	f0, 0(s2)	! block 34
	fadd	f0, f0, f1	! block 34
	fsw	f0, 0(s2)	! block 34
	flw	f0, 4(s2)	! block 34
	fadd	f0, f0, f1	! block 34
	fsw	f0, 4(s2)	! block 34
	flw	f0, 8(s2)	! block 34
	fadd	f0, f0, f1	! block 34
	fsw	f0, 8(s2)	! block 34
beq_cont.21932:
	jal	zero, beq_cont.21928
beq_else.21927:
beq_cont.21928:
	lw	t0, -92(sp)	! block 36
	flw	f0, 0(t0)	! block 36
	lw	t0, -52(sp)	! block 36
	fsw	f0, 0(t0)	! block 36
	lw	t0, -92(sp)	! block 36
	flw	f0, 4(t0)	! block 36
	lw	t0, -52(sp)	! block 36
	fsw	f0, 4(t0)	! block 36
	lw	t0, -92(sp)	! block 36
	flw	f0, 8(t0)	! block 36
	lw	t0, -52(sp)	! block 36
	fsw	f0, 8(t0)	! block 36
	lw	t0, -80(sp)	! block 36
	lw	t0, 0(t0)	! block 36
	subi	t1, t0, 1	! block 36
	lw	t6, -64(sp)	! block 36
	lw	t0, -92(sp)	! block 36
	subi	sp, sp, 136	! block 36
	sw	ra, 0(sp)	! block 36
	lw	tmp, 0(t6)	! block 36
	jalr	ra, tmp, 0	! block 36
	lw	ra, 0(sp)	! block 36
	addi	sp, sp, 136	! block 36
	lw	t0, -76(sp)	! block 36
	lw	t0, 0(t0)	! block 36
	subi	t0, t0, 1	! block 36
	lw	t6, -40(sp)	! block 36
	lw	t1, -28(sp)	! block 36
	flw	f0, -124(sp)	! block 36
	flw	f1, -128(sp)	! block 36
	subi	sp, sp, 136	! block 36
	sw	ra, 0(sp)	! block 36
	lw	tmp, 0(t6)	! block 36
	jalr	ra, tmp, 0	! block 36
	lw	ra, 0(sp)	! block 36
	addi	sp, sp, 136	! block 36
	la	tmp, l.15579
	flw	f1, 0(tmp)	! block 36
	flw	f0, -20(sp)	! block 36
	fless	t0, f1, f0	! block 36
	li	t1, 0	! block 36
	bne	t0, t1, beq_else.21933
	lw	s0, -12(sp)	! block 37
	lw	s1, -8(sp)	! block 37
	lw	s2, -4(sp)	! block 37
	ret
beq_else.21933:
	li	t1, 4	! block 38
	lw	t0, -32(sp)	! block 38
	blt	t0, t1, bge_else.21934
	jal	zero, bge_cont.21935
bge_else.21934:
	lw	t0, -32(sp)	! block 40
	addi	t0, t0, 1	! block 40
	li	t1, -1	! block 40
	slli	t2, t0, 2	! block 40
	lw	t0, -108(sp)	! block 40
	add	t0, t0, t2	! block 40
	sw	t1, 0(t0)	! block 40
bge_cont.21935:
	li	t1, 2	! block 41
	lw	t0, -120(sp)	! block 41
	bne	t0, t1, beq_else.21936
	la	tmp, l.14404
	flw	f0, 0(tmp)	! block 42
	lw	t0, -116(sp)	! block 42
	lw	t0, 28(t0)	! block 42
	flw	f1, 0(t0)	! block 42
	fsub	f1, f0, f1	! block 42
	flw	f0, -20(sp)	! block 42
	fmul	f0, f1, f0	! block 42
	lw	t0, -32(sp)	! block 42
	addi	t0, t0, 1	! block 42
	lw	t1, -44(sp)	! block 42
	flw	f2, 0(t1)	! block 42
	flw	f1, -16(sp)	! block 42
	fadd	f1, f2, f1	! block 42
	mv	t6, s0	! block 42
	lw	t1, -28(sp)	! block 42
	lw	t2, -24(sp)	! block 42
	lw	s0, -12(sp)	! block 42
	lw	s1, -8(sp)	! block 42
	lw	s2, -4(sp)	! block 42
	lw	tmp, 0(t6)	! block 42
	jalr	zero, tmp, 0	! block 42
beq_else.21936:
	lw	s0, -12(sp)	! block 43
	lw	s1, -8(sp)	! block 43
	lw	s2, -4(sp)	! block 43
	ret
bge_else.21911:
	lw	s0, -12(sp)	! block 3
	lw	s1, -8(sp)	! block 3
	lw	s2, -4(sp)	! block 3
	ret
trace_diffuse_ray.2871:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
	fsw	f0, -16(sp)	! block 1
	sw	t0, -20(sp)	! block 1
	lw	t0, 56(t6)	! block 1
	sw	t0, -24(sp)	! block 1
	lw	t2, 52(t6)	! block 1
	lw	s2, 48(t6)	! block 1
	lw	t0, 44(t6)	! block 1
	sw	t0, -28(sp)	! block 1
	lw	t0, 40(t6)	! block 1
	sw	t0, -32(sp)	! block 1
	lw	t0, 36(t6)	! block 1
	sw	t0, -36(sp)	! block 1
	lw	t0, 32(t6)	! block 1
	sw	t0, -40(sp)	! block 1
	lw	s1, 28(t6)	! block 1
	lw	t0, 24(t6)	! block 1
	sw	t0, -44(sp)	! block 1
	lw	t0, 20(t6)	! block 1
	sw	t0, -48(sp)	! block 1
	lw	t0, 16(t6)	! block 1
	sw	t0, -52(sp)	! block 1
	lw	t0, 12(t6)	! block 1
	sw	t0, -56(sp)	! block 1
	lw	t0, 8(t6)	! block 1
	sw	t0, -60(sp)	! block 1
	lw	s0, 4(t6)	! block 1
	la	tmp, l.15289
	flw	f0, 0(tmp)	! block 1
	fsw	f0, 0(s2)	! block 1
	li	t0, 0	! block 1
	lw	t1, -36(sp)	! block 1
	lw	t1, 0(t1)	! block 1
	mv	t6, t2	! block 1
	lw	t2, -20(sp)	! block 1
	subi	sp, sp, 64	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 64	! block 1
	flw	f1, 0(s2)	! block 1
	la	tmp, l.15127
	flw	f0, 0(tmp)	! block 1
	fless	t0, f0, f1	! block 1
	li	t1, 0	! block 1
	bne	t0, t1, beq_else.21937
	li	t0, 0	! block 2
	jal	zero, beq_cont.21938
beq_else.21937:
	la	tmp, l.15314
	flw	f0, 0(tmp)	! block 3
	fless	t0, f1, f0	! block 3
beq_cont.21938:
	li	t1, 0	! block 4
	bne	t0, t1, beq_else.21939
	lw	s0, -12(sp)	! block 5
	lw	s1, -8(sp)	! block 5
	lw	s2, -4(sp)	! block 5
	ret
beq_else.21939:
	lw	t0, -56(sp)	! block 6
	lw	t0, 0(t0)	! block 6
	slli	t1, t0, 2	! block 6
	lw	t0, -40(sp)	! block 6
	add	t0, t0, t1	! block 6
	lw	s2, 0(t0)	! block 6
	lw	t0, -20(sp)	! block 6
	lw	t2, 0(t0)	! block 6
	lw	t1, 4(s2)	! block 6
	li	t0, 1	! block 6
	bne	t1, t0, beq_else.21940
	lw	t0, -48(sp)	! block 7
	lw	t0, 0(t0)	! block 7
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 7
	fsw	f0, 0(s1)	! block 7
	fsw	f0, 4(s1)	! block 7
	fsw	f0, 8(s1)	! block 7
	subi	t3, t0, 1	! block 7
	slli	t0, t3, 2	! block 7
	add	t0, t2, t0	! block 7
	flw	f0, 0(t0)	! block 7
	fiszero	t0, f0	! block 7
	li	t1, 0	! block 7
	bne	t0, t1, beq_else.21942
	fispos	t0, f0	! block 9
	li	t1, 0	! block 9
	bne	t0, t1, beq_else.21944
	la	tmp, l.14488
	flw	f0, 0(tmp)	! block 11
	jal	zero, beq_cont.21945
beq_else.21944:
	la	tmp, l.14404
	flw	f0, 0(tmp)	! block 12
beq_cont.21945:
	jal	zero, beq_cont.21943
beq_else.21942:
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 10
beq_cont.21943:
	fneg	f0, f0	! block 14
	slli	t0, t3, 2	! block 14
	add	t0, s1, t0	! block 14
	fsw	f0, 0(t0)	! block 14
	jal	zero, beq_cont.21941
beq_else.21940:
	li	t0, 2	! block 8
	bne	t1, t0, beq_else.21946
	lw	t0, 16(s2)	! block 15
	flw	f0, 0(t0)	! block 15
	fneg	f0, f0	! block 15
	fsw	f0, 0(s1)	! block 15
	lw	t0, 16(s2)	! block 15
	flw	f0, 4(t0)	! block 15
	fneg	f0, f0	! block 15
	fsw	f0, 4(s1)	! block 15
	lw	t0, 16(s2)	! block 15
	flw	f0, 8(t0)	! block 15
	fneg	f0, f0	! block 15
	fsw	f0, 8(s1)	! block 15
	jal	zero, beq_cont.21947
beq_else.21946:
	lw	t6, -60(sp)	! block 16
	mv	t0, s2	! block 16
	subi	sp, sp, 64	! block 16
	sw	ra, 0(sp)	! block 16
	lw	tmp, 0(t6)	! block 16
	jalr	ra, tmp, 0	! block 16
	lw	ra, 0(sp)	! block 16
	addi	sp, sp, 64	! block 16
beq_cont.21947:
beq_cont.21941:
	lw	t6, -24(sp)	! block 18
	mv	t0, s2	! block 18
	lw	t1, -52(sp)	! block 18
	subi	sp, sp, 64	! block 18
	sw	ra, 0(sp)	! block 18
	lw	tmp, 0(t6)	! block 18
	jalr	ra, tmp, 0	! block 18
	lw	ra, 0(sp)	! block 18
	addi	sp, sp, 64	! block 18
	li	t0, 0	! block 18
	lw	t1, -36(sp)	! block 18
	lw	t1, 0(t1)	! block 18
	lw	t6, -32(sp)	! block 18
	subi	sp, sp, 64	! block 18
	sw	ra, 0(sp)	! block 18
	lw	tmp, 0(t6)	! block 18
	jalr	ra, tmp, 0	! block 18
	lw	ra, 0(sp)	! block 18
	addi	sp, sp, 64	! block 18
	li	t1, 0	! block 18
	bne	t0, t1, beq_else.21948
	flw	f0, 0(s1)	! block 19
	lw	t0, -44(sp)	! block 19
	flw	f1, 0(t0)	! block 19
	fmul	f0, f0, f1	! block 19
	flw	f1, 4(s1)	! block 19
	lw	t0, -44(sp)	! block 19
	flw	f2, 4(t0)	! block 19
	fmul	f1, f1, f2	! block 19
	fadd	f0, f0, f1	! block 19
	flw	f1, 8(s1)	! block 19
	lw	t0, -44(sp)	! block 19
	flw	f2, 8(t0)	! block 19
	fmul	f1, f1, f2	! block 19
	fadd	f0, f0, f1	! block 19
	fneg	f0, f0	! block 19
	fispos	t0, f0	! block 19
	li	t1, 0	! block 19
	bne	t0, t1, beq_else.21949
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 21
	jal	zero, beq_cont.21950
beq_else.21949:
beq_cont.21950:
	flw	f1, -16(sp)	! block 23
	fmul	f0, f0, f1	! block 23
	lw	t0, 28(s2)	! block 23
	flw	f1, 0(t0)	! block 23
	fmul	f2, f0, f1	! block 23
	flw	f0, 0(s0)	! block 23
	lw	t0, -28(sp)	! block 23
	flw	f1, 0(t0)	! block 23
	fmul	f1, f1, f2	! block 23
	fadd	f0, f0, f1	! block 23
	fsw	f0, 0(s0)	! block 23
	flw	f0, 4(s0)	! block 23
	lw	t0, -28(sp)	! block 23
	flw	f1, 4(t0)	! block 23
	fmul	f1, f1, f2	! block 23
	fadd	f0, f0, f1	! block 23
	fsw	f0, 4(s0)	! block 23
	flw	f0, 8(s0)	! block 23
	lw	t0, -28(sp)	! block 23
	flw	f1, 8(t0)	! block 23
	fmul	f1, f1, f2	! block 23
	fadd	f0, f0, f1	! block 23
	fsw	f0, 8(s0)	! block 23
	lw	s0, -12(sp)	! block 23
	lw	s1, -8(sp)	! block 23
	lw	s2, -4(sp)	! block 23
	ret
beq_else.21948:
	lw	s0, -12(sp)	! block 20
	lw	s1, -8(sp)	! block 20
	lw	s2, -4(sp)	! block 20
	ret
iter_trace_diffuse_rays.2874:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
	sw	t3, -16(sp)	! block 1
	sw	t2, -20(sp)	! block 1
	mv	s0, t1	! block 1
	sw	t0, -24(sp)	! block 1
	mv	s1, t6	! block 1
	lw	t0, 52(s1)	! block 1
	sw	t0, -28(sp)	! block 1
	lw	t0, 48(s1)	! block 1
	sw	t0, -32(sp)	! block 1
	lw	t0, 44(s1)	! block 1
	sw	t0, -36(sp)	! block 1
	lw	t0, 40(s1)	! block 1
	sw	t0, -40(sp)	! block 1
	lw	t0, 36(s1)	! block 1
	sw	t0, -44(sp)	! block 1
	lw	t0, 32(s1)	! block 1
	sw	t0, -48(sp)	! block 1
	lw	t0, 28(s1)	! block 1
	sw	t0, -52(sp)	! block 1
	lw	t0, 24(s1)	! block 1
	sw	t0, -56(sp)	! block 1
	lw	t6, 20(s1)	! block 1
	lw	t0, 16(s1)	! block 1
	sw	t0, -60(sp)	! block 1
	lw	t0, 12(s1)	! block 1
	sw	t0, -64(sp)	! block 1
	lw	t0, 8(s1)	! block 1
	sw	t0, -68(sp)	! block 1
	lw	s2, 4(s1)	! block 1
	li	t1, 0	! block 1
	lw	t0, -16(sp)	! block 1
	blt	t0, t1, bge_else.21951
	lw	t0, -16(sp)	! block 2
	slli	t1, t0, 2	! block 2
	lw	t0, -24(sp)	! block 2
	add	t0, t0, t1	! block 2
	lw	t0, 0(t0)	! block 2
	lw	t0, 0(t0)	! block 2
	flw	f0, 0(t0)	! block 2
	flw	f1, 0(s0)	! block 2
	fmul	f0, f0, f1	! block 2
	flw	f1, 4(t0)	! block 2
	flw	f2, 4(s0)	! block 2
	fmul	f1, f1, f2	! block 2
	fadd	f0, f0, f1	! block 2
	flw	f1, 8(t0)	! block 2
	flw	f2, 8(s0)	! block 2
	fmul	f1, f1, f2	! block 2
	fadd	f1, f0, f1	! block 2
	fisneg	t0, f1	! block 2
	li	t1, 0	! block 2
	bne	t0, t1, beq_else.21952
	lw	t0, -16(sp)	! block 4
	slli	t1, t0, 2	! block 4
	lw	t0, -24(sp)	! block 4
	add	t0, t0, t1	! block 4
	lw	t0, 0(t0)	! block 4
	sw	t0, -72(sp)	! block 4
	la	tmp, l.15661
	flw	f0, 0(tmp)	! block 4
	finv	f0, f0	! block 4
	fmul	f0, f1, f0	! block 4
	fsw	f0, -76(sp)	! block 4
	lw	t0, -72(sp)	! block 4
	subi	sp, sp, 80	! block 4
	sw	ra, 0(sp)	! block 4
	lw	tmp, 0(t6)	! block 4
	jalr	ra, tmp, 0	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 80	! block 4
	li	t1, 0	! block 4
	bne	t0, t1, beq_else.21954
	jal	zero, beq_cont.21955
beq_else.21954:
	lw	t0, -64(sp)	! block 7
	lw	t0, 0(t0)	! block 7
	slli	t1, t0, 2	! block 7
	lw	t0, -48(sp)	! block 7
	add	t0, t0, t1	! block 7
	lw	t0, 0(t0)	! block 7
	sw	t0, -80(sp)	! block 7
	lw	t0, -72(sp)	! block 7
	lw	t1, 0(t0)	! block 7
	lw	t6, -68(sp)	! block 7
	lw	t0, -80(sp)	! block 7
	subi	sp, sp, 88	! block 7
	sw	ra, 0(sp)	! block 7
	lw	tmp, 0(t6)	! block 7
	jalr	ra, tmp, 0	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 88	! block 7
	lw	t6, -28(sp)	! block 7
	lw	t0, -80(sp)	! block 7
	lw	t1, -60(sp)	! block 7
	subi	sp, sp, 88	! block 7
	sw	ra, 0(sp)	! block 7
	lw	tmp, 0(t6)	! block 7
	jalr	ra, tmp, 0	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 88	! block 7
	li	t0, 0	! block 7
	lw	t1, -44(sp)	! block 7
	lw	t1, 0(t1)	! block 7
	lw	t6, -40(sp)	! block 7
	subi	sp, sp, 88	! block 7
	sw	ra, 0(sp)	! block 7
	lw	tmp, 0(t6)	! block 7
	jalr	ra, tmp, 0	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 88	! block 7
	li	t1, 0	! block 7
	bne	t0, t1, beq_else.21956
	lw	t0, -52(sp)	! block 8
	flw	f0, 0(t0)	! block 8
	lw	t0, -56(sp)	! block 8
	flw	f1, 0(t0)	! block 8
	fmul	f0, f0, f1	! block 8
	lw	t0, -52(sp)	! block 8
	flw	f1, 4(t0)	! block 8
	lw	t0, -56(sp)	! block 8
	flw	f2, 4(t0)	! block 8
	fmul	f1, f1, f2	! block 8
	fadd	f0, f0, f1	! block 8
	lw	t0, -52(sp)	! block 8
	flw	f1, 8(t0)	! block 8
	lw	t0, -56(sp)	! block 8
	flw	f2, 8(t0)	! block 8
	fmul	f1, f1, f2	! block 8
	fadd	f0, f0, f1	! block 8
	fneg	f0, f0	! block 8
	fispos	t0, f0	! block 8
	li	t1, 0	! block 8
	bne	t0, t1, beq_else.21958
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 10
	jal	zero, beq_cont.21959
beq_else.21958:
beq_cont.21959:
	flw	f1, -76(sp)	! block 12
	fmul	f0, f1, f0	! block 12
	lw	t0, -80(sp)	! block 12
	lw	t0, 28(t0)	! block 12
	flw	f1, 0(t0)	! block 12
	fmul	f2, f0, f1	! block 12
	flw	f0, 0(s2)	! block 12
	lw	t0, -36(sp)	! block 12
	flw	f1, 0(t0)	! block 12
	fmul	f1, f1, f2	! block 12
	fadd	f0, f0, f1	! block 12
	fsw	f0, 0(s2)	! block 12
	flw	f0, 4(s2)	! block 12
	lw	t0, -36(sp)	! block 12
	flw	f1, 4(t0)	! block 12
	fmul	f1, f1, f2	! block 12
	fadd	f0, f0, f1	! block 12
	fsw	f0, 4(s2)	! block 12
	flw	f0, 8(s2)	! block 12
	lw	t0, -36(sp)	! block 12
	flw	f1, 8(t0)	! block 12
	fmul	f1, f1, f2	! block 12
	fadd	f0, f0, f1	! block 12
	fsw	f0, 8(s2)	! block 12
	jal	zero, beq_cont.21957
beq_else.21956:
beq_cont.21957:
beq_cont.21955:
	jal	zero, beq_cont.21953
beq_else.21952:
	lw	t0, -16(sp)	! block 5
	addi	t0, t0, 1	! block 5
	slli	t1, t0, 2	! block 5
	lw	t0, -24(sp)	! block 5
	add	t0, t0, t1	! block 5
	lw	t0, 0(t0)	! block 5
	sw	t0, -84(sp)	! block 5
	la	tmp, l.15639
	flw	f0, 0(tmp)	! block 5
	finv	f0, f0	! block 5
	fmul	f0, f1, f0	! block 5
	fsw	f0, -88(sp)	! block 5
	lw	t0, -84(sp)	! block 5
	subi	sp, sp, 96	! block 5
	sw	ra, 0(sp)	! block 5
	lw	tmp, 0(t6)	! block 5
	jalr	ra, tmp, 0	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 96	! block 5
	li	t1, 0	! block 5
	bne	t0, t1, beq_else.21960
	jal	zero, beq_cont.21961
beq_else.21960:
	lw	t0, -64(sp)	! block 16
	lw	t0, 0(t0)	! block 16
	slli	t1, t0, 2	! block 16
	lw	t0, -48(sp)	! block 16
	add	t0, t0, t1	! block 16
	lw	t0, 0(t0)	! block 16
	sw	t0, -92(sp)	! block 16
	lw	t0, -84(sp)	! block 16
	lw	t1, 0(t0)	! block 16
	lw	t6, -68(sp)	! block 16
	lw	t0, -92(sp)	! block 16
	subi	sp, sp, 96	! block 16
	sw	ra, 0(sp)	! block 16
	lw	tmp, 0(t6)	! block 16
	jalr	ra, tmp, 0	! block 16
	lw	ra, 0(sp)	! block 16
	addi	sp, sp, 96	! block 16
	lw	t6, -28(sp)	! block 16
	lw	t0, -92(sp)	! block 16
	lw	t1, -60(sp)	! block 16
	subi	sp, sp, 96	! block 16
	sw	ra, 0(sp)	! block 16
	lw	tmp, 0(t6)	! block 16
	jalr	ra, tmp, 0	! block 16
	lw	ra, 0(sp)	! block 16
	addi	sp, sp, 96	! block 16
	li	t0, 0	! block 16
	lw	t1, -44(sp)	! block 16
	lw	t1, 0(t1)	! block 16
	lw	t6, -40(sp)	! block 16
	subi	sp, sp, 96	! block 16
	sw	ra, 0(sp)	! block 16
	lw	tmp, 0(t6)	! block 16
	jalr	ra, tmp, 0	! block 16
	lw	ra, 0(sp)	! block 16
	addi	sp, sp, 96	! block 16
	li	t1, 0	! block 16
	bne	t0, t1, beq_else.21962
	lw	t0, -52(sp)	! block 17
	flw	f0, 0(t0)	! block 17
	lw	t0, -56(sp)	! block 17
	flw	f1, 0(t0)	! block 17
	fmul	f0, f0, f1	! block 17
	lw	t0, -52(sp)	! block 17
	flw	f1, 4(t0)	! block 17
	lw	t0, -56(sp)	! block 17
	flw	f2, 4(t0)	! block 17
	fmul	f1, f1, f2	! block 17
	fadd	f0, f0, f1	! block 17
	lw	t0, -52(sp)	! block 17
	flw	f1, 8(t0)	! block 17
	lw	t0, -56(sp)	! block 17
	flw	f2, 8(t0)	! block 17
	fmul	f1, f1, f2	! block 17
	fadd	f0, f0, f1	! block 17
	fneg	f0, f0	! block 17
	fispos	t0, f0	! block 17
	li	t1, 0	! block 17
	bne	t0, t1, beq_else.21964
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 19
	jal	zero, beq_cont.21965
beq_else.21964:
beq_cont.21965:
	flw	f1, -88(sp)	! block 21
	fmul	f0, f1, f0	! block 21
	lw	t0, -92(sp)	! block 21
	lw	t0, 28(t0)	! block 21
	flw	f1, 0(t0)	! block 21
	fmul	f2, f0, f1	! block 21
	flw	f0, 0(s2)	! block 21
	lw	t0, -36(sp)	! block 21
	flw	f1, 0(t0)	! block 21
	fmul	f1, f1, f2	! block 21
	fadd	f0, f0, f1	! block 21
	fsw	f0, 0(s2)	! block 21
	flw	f0, 4(s2)	! block 21
	lw	t0, -36(sp)	! block 21
	flw	f1, 4(t0)	! block 21
	fmul	f1, f1, f2	! block 21
	fadd	f0, f0, f1	! block 21
	fsw	f0, 4(s2)	! block 21
	flw	f0, 8(s2)	! block 21
	lw	t0, -36(sp)	! block 21
	flw	f1, 8(t0)	! block 21
	fmul	f1, f1, f2	! block 21
	fadd	f0, f0, f1	! block 21
	fsw	f0, 8(s2)	! block 21
	jal	zero, beq_cont.21963
beq_else.21962:
beq_cont.21963:
beq_cont.21961:
beq_cont.21953:
	lw	t0, -16(sp)	! block 24
	subi	s2, t0, 2	! block 24
	li	t0, 0	! block 24
	blt	s2, t0, bge_else.21966
	slli	t1, s2, 2	! block 25
	lw	t0, -24(sp)	! block 25
	add	t0, t0, t1	! block 25
	lw	t0, 0(t0)	! block 25
	lw	t0, 0(t0)	! block 25
	flw	f0, 0(t0)	! block 25
	flw	f1, 0(s0)	! block 25
	fmul	f0, f0, f1	! block 25
	flw	f1, 4(t0)	! block 25
	flw	f2, 4(s0)	! block 25
	fmul	f1, f1, f2	! block 25
	fadd	f0, f0, f1	! block 25
	flw	f1, 8(t0)	! block 25
	flw	f2, 8(s0)	! block 25
	fmul	f1, f1, f2	! block 25
	fadd	f1, f0, f1	! block 25
	fisneg	t0, f1	! block 25
	li	t1, 0	! block 25
	bne	t0, t1, beq_else.21967
	slli	t1, s2, 2	! block 27
	lw	t0, -24(sp)	! block 27
	add	t0, t0, t1	! block 27
	lw	t0, 0(t0)	! block 27
	la	tmp, l.15661
	flw	f0, 0(tmp)	! block 27
	finv	f0, f0	! block 27
	fmul	f0, f1, f0	! block 27
	lw	t6, -32(sp)	! block 27
	subi	sp, sp, 96	! block 27
	sw	ra, 0(sp)	! block 27
	lw	tmp, 0(t6)	! block 27
	jalr	ra, tmp, 0	! block 27
	lw	ra, 0(sp)	! block 27
	addi	sp, sp, 96	! block 27
	jal	zero, beq_cont.21968
beq_else.21967:
	addi	t0, s2, 1	! block 28
	slli	t1, t0, 2	! block 28
	lw	t0, -24(sp)	! block 28
	add	t0, t0, t1	! block 28
	lw	t0, 0(t0)	! block 28
	la	tmp, l.15639
	flw	f0, 0(tmp)	! block 28
	finv	f0, f0	! block 28
	fmul	f0, f1, f0	! block 28
	lw	t6, -32(sp)	! block 28
	subi	sp, sp, 96	! block 28
	sw	ra, 0(sp)	! block 28
	lw	tmp, 0(t6)	! block 28
	jalr	ra, tmp, 0	! block 28
	lw	ra, 0(sp)	! block 28
	addi	sp, sp, 96	! block 28
beq_cont.21968:
	subi	t3, s2, 2	! block 29
	mv	t6, s1	! block 29
	lw	t0, -24(sp)	! block 29
	mv	t1, s0	! block 29
	lw	t2, -20(sp)	! block 29
	lw	s0, -12(sp)	! block 29
	lw	s1, -8(sp)	! block 29
	lw	s2, -4(sp)	! block 29
	lw	tmp, 0(t6)	! block 29
	jalr	zero, tmp, 0	! block 29
bge_else.21966:
	lw	s0, -12(sp)	! block 26
	lw	s1, -8(sp)	! block 26
	lw	s2, -4(sp)	! block 26
	ret
bge_else.21951:
	lw	s0, -12(sp)	! block 3
	lw	s1, -8(sp)	! block 3
	lw	s2, -4(sp)	! block 3
	ret
trace_diffuse_ray_80percent.2883:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
	mv	s0, t2	! block 1
	sw	t1, -16(sp)	! block 1
	sw	t0, -20(sp)	! block 1
	lw	s2, 20(t6)	! block 1
	lw	s1, 16(t6)	! block 1
	lw	t0, 12(t6)	! block 1
	sw	t0, -24(sp)	! block 1
	lw	t0, 8(t6)	! block 1
	sw	t0, -28(sp)	! block 1
	lw	t0, 4(t6)	! block 1
	sw	t0, -32(sp)	! block 1
	li	t1, 0	! block 1
	lw	t0, -20(sp)	! block 1
	bne	t0, t1, beq_else.21969
	jal	zero, beq_cont.21970
beq_else.21969:
	lw	t0, -32(sp)	! block 3
	lw	t0, 0(t0)	! block 3
	sw	t0, -36(sp)	! block 3
	flw	f0, 0(s0)	! block 3
	fsw	f0, 0(s2)	! block 3
	flw	f0, 4(s0)	! block 3
	fsw	f0, 4(s2)	! block 3
	flw	f0, 8(s0)	! block 3
	fsw	f0, 8(s2)	! block 3
	lw	t0, -24(sp)	! block 3
	lw	t0, 0(t0)	! block 3
	subi	t1, t0, 1	! block 3
	mv	t6, s1	! block 3
	mv	t0, s0	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	lw	tmp, 0(t6)	! block 3
	jalr	ra, tmp, 0	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
	li	t3, 118	! block 3
	lw	t6, -28(sp)	! block 3
	lw	t0, -36(sp)	! block 3
	lw	t1, -16(sp)	! block 3
	mv	t2, s0	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	lw	tmp, 0(t6)	! block 3
	jalr	ra, tmp, 0	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
beq_cont.21970:
	li	t1, 1	! block 4
	lw	t0, -20(sp)	! block 4
	bne	t0, t1, beq_else.21971
	jal	zero, beq_cont.21972
beq_else.21971:
	lw	t0, -32(sp)	! block 6
	lw	t0, 4(t0)	! block 6
	sw	t0, -40(sp)	! block 6
	flw	f0, 0(s0)	! block 6
	fsw	f0, 0(s2)	! block 6
	flw	f0, 4(s0)	! block 6
	fsw	f0, 4(s2)	! block 6
	flw	f0, 8(s0)	! block 6
	fsw	f0, 8(s2)	! block 6
	lw	t0, -24(sp)	! block 6
	lw	t0, 0(t0)	! block 6
	subi	t1, t0, 1	! block 6
	mv	t6, s1	! block 6
	mv	t0, s0	! block 6
	subi	sp, sp, 48	! block 6
	sw	ra, 0(sp)	! block 6
	lw	tmp, 0(t6)	! block 6
	jalr	ra, tmp, 0	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 48	! block 6
	li	t3, 118	! block 6
	lw	t6, -28(sp)	! block 6
	lw	t0, -40(sp)	! block 6
	lw	t1, -16(sp)	! block 6
	mv	t2, s0	! block 6
	subi	sp, sp, 48	! block 6
	sw	ra, 0(sp)	! block 6
	lw	tmp, 0(t6)	! block 6
	jalr	ra, tmp, 0	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 48	! block 6
beq_cont.21972:
	li	t1, 2	! block 7
	lw	t0, -20(sp)	! block 7
	bne	t0, t1, beq_else.21973
	jal	zero, beq_cont.21974
beq_else.21973:
	lw	t0, -32(sp)	! block 9
	lw	t0, 8(t0)	! block 9
	sw	t0, -44(sp)	! block 9
	flw	f0, 0(s0)	! block 9
	fsw	f0, 0(s2)	! block 9
	flw	f0, 4(s0)	! block 9
	fsw	f0, 4(s2)	! block 9
	flw	f0, 8(s0)	! block 9
	fsw	f0, 8(s2)	! block 9
	lw	t0, -24(sp)	! block 9
	lw	t0, 0(t0)	! block 9
	subi	t1, t0, 1	! block 9
	mv	t6, s1	! block 9
	mv	t0, s0	! block 9
	subi	sp, sp, 48	! block 9
	sw	ra, 0(sp)	! block 9
	lw	tmp, 0(t6)	! block 9
	jalr	ra, tmp, 0	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 48	! block 9
	li	t3, 118	! block 9
	lw	t6, -28(sp)	! block 9
	lw	t0, -44(sp)	! block 9
	lw	t1, -16(sp)	! block 9
	mv	t2, s0	! block 9
	subi	sp, sp, 48	! block 9
	sw	ra, 0(sp)	! block 9
	lw	tmp, 0(t6)	! block 9
	jalr	ra, tmp, 0	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 48	! block 9
beq_cont.21974:
	li	t1, 3	! block 10
	lw	t0, -20(sp)	! block 10
	bne	t0, t1, beq_else.21975
	jal	zero, beq_cont.21976
beq_else.21975:
	lw	t0, -32(sp)	! block 12
	lw	t0, 12(t0)	! block 12
	sw	t0, -48(sp)	! block 12
	flw	f0, 0(s0)	! block 12
	fsw	f0, 0(s2)	! block 12
	flw	f0, 4(s0)	! block 12
	fsw	f0, 4(s2)	! block 12
	flw	f0, 8(s0)	! block 12
	fsw	f0, 8(s2)	! block 12
	lw	t0, -24(sp)	! block 12
	lw	t0, 0(t0)	! block 12
	subi	t1, t0, 1	! block 12
	mv	t6, s1	! block 12
	mv	t0, s0	! block 12
	subi	sp, sp, 56	! block 12
	sw	ra, 0(sp)	! block 12
	lw	tmp, 0(t6)	! block 12
	jalr	ra, tmp, 0	! block 12
	lw	ra, 0(sp)	! block 12
	addi	sp, sp, 56	! block 12
	li	t3, 118	! block 12
	lw	t6, -28(sp)	! block 12
	lw	t0, -48(sp)	! block 12
	lw	t1, -16(sp)	! block 12
	mv	t2, s0	! block 12
	subi	sp, sp, 56	! block 12
	sw	ra, 0(sp)	! block 12
	lw	tmp, 0(t6)	! block 12
	jalr	ra, tmp, 0	! block 12
	lw	ra, 0(sp)	! block 12
	addi	sp, sp, 56	! block 12
beq_cont.21976:
	li	t1, 4	! block 13
	lw	t0, -20(sp)	! block 13
	bne	t0, t1, beq_else.21977
	lw	s0, -12(sp)	! block 14
	lw	s1, -8(sp)	! block 14
	lw	s2, -4(sp)	! block 14
	ret
beq_else.21977:
	lw	t0, -32(sp)	! block 15
	lw	t0, 16(t0)	! block 15
	sw	t0, -52(sp)	! block 15
	flw	f0, 0(s0)	! block 15
	fsw	f0, 0(s2)	! block 15
	flw	f0, 4(s0)	! block 15
	fsw	f0, 4(s2)	! block 15
	flw	f0, 8(s0)	! block 15
	fsw	f0, 8(s2)	! block 15
	lw	t0, -24(sp)	! block 15
	lw	t0, 0(t0)	! block 15
	subi	t1, t0, 1	! block 15
	mv	t6, s1	! block 15
	mv	t0, s0	! block 15
	subi	sp, sp, 56	! block 15
	sw	ra, 0(sp)	! block 15
	lw	tmp, 0(t6)	! block 15
	jalr	ra, tmp, 0	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 56	! block 15
	li	t3, 118	! block 15
	lw	t6, -28(sp)	! block 15
	lw	t0, -52(sp)	! block 15
	lw	t1, -16(sp)	! block 15
	mv	t2, s0	! block 15
	lw	s0, -12(sp)	! block 15
	lw	s1, -8(sp)	! block 15
	lw	s2, -4(sp)	! block 15
	lw	tmp, 0(t6)	! block 15
	jalr	zero, tmp, 0	! block 15
calc_diffuse_using_1point.2887:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
	sw	t1, -16(sp)	! block 1
	lw	t1, 32(t6)	! block 1
	sw	t1, -20(sp)	! block 1
	lw	s2, 28(t6)	! block 1
	lw	t1, 24(t6)	! block 1
	sw	t1, -24(sp)	! block 1
	lw	t1, 20(t6)	! block 1
	sw	t1, -28(sp)	! block 1
	lw	t1, 16(t6)	! block 1
	sw	t1, -32(sp)	! block 1
	lw	t1, 12(t6)	! block 1
	sw	t1, -36(sp)	! block 1
	lw	t1, 8(t6)	! block 1
	sw	t1, -40(sp)	! block 1
	lw	t1, 4(t6)	! block 1
	sw	t1, -44(sp)	! block 1
	lw	t2, 20(t0)	! block 1
	lw	t4, 28(t0)	! block 1
	lw	t3, 4(t0)	! block 1
	lw	t1, 16(t0)	! block 1
	sw	t1, -48(sp)	! block 1
	lw	t1, -16(sp)	! block 1
	slli	t1, t1, 2	! block 1
	add	t1, t2, t1	! block 1
	lw	t2, 0(t1)	! block 1
	flw	f0, 0(t2)	! block 1
	lw	t1, -44(sp)	! block 1
	fsw	f0, 0(t1)	! block 1
	flw	f0, 4(t2)	! block 1
	lw	t1, -44(sp)	! block 1
	fsw	f0, 4(t1)	! block 1
	flw	f0, 8(t2)	! block 1
	lw	t1, -44(sp)	! block 1
	fsw	f0, 8(t1)	! block 1
	lw	t0, 24(t0)	! block 1
	li	t1, 0	! block 1
	lw	t0, 0(t0)	! block 1
	sw	t0, -52(sp)	! block 1
	lw	t0, -16(sp)	! block 1
	slli	t0, t0, 2	! block 1
	add	t0, t4, t0	! block 1
	lw	s1, 0(t0)	! block 1
	lw	t0, -16(sp)	! block 1
	slli	t0, t0, 2	! block 1
	add	t0, t3, t0	! block 1
	lw	s0, 0(t0)	! block 1
	lw	t0, -52(sp)	! block 1
	bne	t0, t1, beq_else.21978
	jal	zero, beq_cont.21979
beq_else.21978:
	lw	t0, -40(sp)	! block 3
	lw	t0, 0(t0)	! block 3
	sw	t0, -56(sp)	! block 3
	flw	f0, 0(s0)	! block 3
	fsw	f0, 0(s2)	! block 3
	flw	f0, 4(s0)	! block 3
	fsw	f0, 4(s2)	! block 3
	flw	f0, 8(s0)	! block 3
	fsw	f0, 8(s2)	! block 3
	lw	t0, -32(sp)	! block 3
	lw	t0, 0(t0)	! block 3
	subi	t1, t0, 1	! block 3
	lw	t6, -24(sp)	! block 3
	mv	t0, s0	! block 3
	subi	sp, sp, 64	! block 3
	sw	ra, 0(sp)	! block 3
	lw	tmp, 0(t6)	! block 3
	jalr	ra, tmp, 0	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 64	! block 3
	lw	t0, -56(sp)	! block 3
	lw	t0, 472(t0)	! block 3
	lw	t0, 0(t0)	! block 3
	flw	f0, 0(t0)	! block 3
	flw	f1, 0(s1)	! block 3
	fmul	f0, f0, f1	! block 3
	flw	f1, 4(t0)	! block 3
	flw	f2, 4(s1)	! block 3
	fmul	f1, f1, f2	! block 3
	fadd	f0, f0, f1	! block 3
	flw	f1, 8(t0)	! block 3
	flw	f2, 8(s1)	! block 3
	fmul	f1, f1, f2	! block 3
	fadd	f1, f0, f1	! block 3
	fisneg	t0, f1	! block 3
	li	t1, 0	! block 3
	bne	t0, t1, beq_else.21980
	lw	t0, -56(sp)	! block 4
	lw	t0, 472(t0)	! block 4
	la	tmp, l.15661
	flw	f0, 0(tmp)	! block 4
	finv	f0, f0	! block 4
	fmul	f0, f1, f0	! block 4
	lw	t6, -20(sp)	! block 4
	subi	sp, sp, 64	! block 4
	sw	ra, 0(sp)	! block 4
	lw	tmp, 0(t6)	! block 4
	jalr	ra, tmp, 0	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 64	! block 4
	jal	zero, beq_cont.21981
beq_else.21980:
	lw	t0, -56(sp)	! block 5
	lw	t0, 476(t0)	! block 5
	la	tmp, l.15639
	flw	f0, 0(tmp)	! block 5
	finv	f0, f0	! block 5
	fmul	f0, f1, f0	! block 5
	lw	t6, -20(sp)	! block 5
	subi	sp, sp, 64	! block 5
	sw	ra, 0(sp)	! block 5
	lw	tmp, 0(t6)	! block 5
	jalr	ra, tmp, 0	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 64	! block 5
beq_cont.21981:
	li	t3, 116	! block 6
	lw	t6, -36(sp)	! block 6
	lw	t0, -56(sp)	! block 6
	mv	t1, s1	! block 6
	mv	t2, s0	! block 6
	subi	sp, sp, 64	! block 6
	sw	ra, 0(sp)	! block 6
	lw	tmp, 0(t6)	! block 6
	jalr	ra, tmp, 0	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 64	! block 6
beq_cont.21979:
	li	t1, 1	! block 7
	lw	t0, -52(sp)	! block 7
	bne	t0, t1, beq_else.21982
	jal	zero, beq_cont.21983
beq_else.21982:
	lw	t0, -40(sp)	! block 9
	lw	t0, 4(t0)	! block 9
	sw	t0, -60(sp)	! block 9
	flw	f0, 0(s0)	! block 9
	fsw	f0, 0(s2)	! block 9
	flw	f0, 4(s0)	! block 9
	fsw	f0, 4(s2)	! block 9
	flw	f0, 8(s0)	! block 9
	fsw	f0, 8(s2)	! block 9
	lw	t0, -32(sp)	! block 9
	lw	t0, 0(t0)	! block 9
	subi	t1, t0, 1	! block 9
	lw	t6, -24(sp)	! block 9
	mv	t0, s0	! block 9
	subi	sp, sp, 64	! block 9
	sw	ra, 0(sp)	! block 9
	lw	tmp, 0(t6)	! block 9
	jalr	ra, tmp, 0	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 64	! block 9
	lw	t0, -60(sp)	! block 9
	lw	t0, 472(t0)	! block 9
	lw	t0, 0(t0)	! block 9
	flw	f0, 0(t0)	! block 9
	flw	f1, 0(s1)	! block 9
	fmul	f0, f0, f1	! block 9
	flw	f1, 4(t0)	! block 9
	flw	f2, 4(s1)	! block 9
	fmul	f1, f1, f2	! block 9
	fadd	f0, f0, f1	! block 9
	flw	f1, 8(t0)	! block 9
	flw	f2, 8(s1)	! block 9
	fmul	f1, f1, f2	! block 9
	fadd	f1, f0, f1	! block 9
	fisneg	t0, f1	! block 9
	li	t1, 0	! block 9
	bne	t0, t1, beq_else.21984
	lw	t0, -60(sp)	! block 10
	lw	t0, 472(t0)	! block 10
	la	tmp, l.15661
	flw	f0, 0(tmp)	! block 10
	finv	f0, f0	! block 10
	fmul	f0, f1, f0	! block 10
	lw	t6, -20(sp)	! block 10
	subi	sp, sp, 64	! block 10
	sw	ra, 0(sp)	! block 10
	lw	tmp, 0(t6)	! block 10
	jalr	ra, tmp, 0	! block 10
	lw	ra, 0(sp)	! block 10
	addi	sp, sp, 64	! block 10
	jal	zero, beq_cont.21985
beq_else.21984:
	lw	t0, -60(sp)	! block 11
	lw	t0, 476(t0)	! block 11
	la	tmp, l.15639
	flw	f0, 0(tmp)	! block 11
	finv	f0, f0	! block 11
	fmul	f0, f1, f0	! block 11
	lw	t6, -20(sp)	! block 11
	subi	sp, sp, 64	! block 11
	sw	ra, 0(sp)	! block 11
	lw	tmp, 0(t6)	! block 11
	jalr	ra, tmp, 0	! block 11
	lw	ra, 0(sp)	! block 11
	addi	sp, sp, 64	! block 11
beq_cont.21985:
	li	t3, 116	! block 12
	lw	t6, -36(sp)	! block 12
	lw	t0, -60(sp)	! block 12
	mv	t1, s1	! block 12
	mv	t2, s0	! block 12
	subi	sp, sp, 64	! block 12
	sw	ra, 0(sp)	! block 12
	lw	tmp, 0(t6)	! block 12
	jalr	ra, tmp, 0	! block 12
	lw	ra, 0(sp)	! block 12
	addi	sp, sp, 64	! block 12
beq_cont.21983:
	li	t1, 2	! block 13
	lw	t0, -52(sp)	! block 13
	bne	t0, t1, beq_else.21986
	jal	zero, beq_cont.21987
beq_else.21986:
	lw	t0, -40(sp)	! block 15
	lw	t0, 8(t0)	! block 15
	sw	t0, -64(sp)	! block 15
	flw	f0, 0(s0)	! block 15
	fsw	f0, 0(s2)	! block 15
	flw	f0, 4(s0)	! block 15
	fsw	f0, 4(s2)	! block 15
	flw	f0, 8(s0)	! block 15
	fsw	f0, 8(s2)	! block 15
	lw	t0, -32(sp)	! block 15
	lw	t0, 0(t0)	! block 15
	subi	t1, t0, 1	! block 15
	lw	t6, -24(sp)	! block 15
	mv	t0, s0	! block 15
	subi	sp, sp, 72	! block 15
	sw	ra, 0(sp)	! block 15
	lw	tmp, 0(t6)	! block 15
	jalr	ra, tmp, 0	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 72	! block 15
	lw	t0, -64(sp)	! block 15
	lw	t0, 472(t0)	! block 15
	lw	t0, 0(t0)	! block 15
	flw	f0, 0(t0)	! block 15
	flw	f1, 0(s1)	! block 15
	fmul	f0, f0, f1	! block 15
	flw	f1, 4(t0)	! block 15
	flw	f2, 4(s1)	! block 15
	fmul	f1, f1, f2	! block 15
	fadd	f0, f0, f1	! block 15
	flw	f1, 8(t0)	! block 15
	flw	f2, 8(s1)	! block 15
	fmul	f1, f1, f2	! block 15
	fadd	f1, f0, f1	! block 15
	fisneg	t0, f1	! block 15
	li	t1, 0	! block 15
	bne	t0, t1, beq_else.21988
	lw	t0, -64(sp)	! block 16
	lw	t0, 472(t0)	! block 16
	la	tmp, l.15661
	flw	f0, 0(tmp)	! block 16
	finv	f0, f0	! block 16
	fmul	f0, f1, f0	! block 16
	lw	t6, -20(sp)	! block 16
	subi	sp, sp, 72	! block 16
	sw	ra, 0(sp)	! block 16
	lw	tmp, 0(t6)	! block 16
	jalr	ra, tmp, 0	! block 16
	lw	ra, 0(sp)	! block 16
	addi	sp, sp, 72	! block 16
	jal	zero, beq_cont.21989
beq_else.21988:
	lw	t0, -64(sp)	! block 17
	lw	t0, 476(t0)	! block 17
	la	tmp, l.15639
	flw	f0, 0(tmp)	! block 17
	finv	f0, f0	! block 17
	fmul	f0, f1, f0	! block 17
	lw	t6, -20(sp)	! block 17
	subi	sp, sp, 72	! block 17
	sw	ra, 0(sp)	! block 17
	lw	tmp, 0(t6)	! block 17
	jalr	ra, tmp, 0	! block 17
	lw	ra, 0(sp)	! block 17
	addi	sp, sp, 72	! block 17
beq_cont.21989:
	li	t3, 116	! block 18
	lw	t6, -36(sp)	! block 18
	lw	t0, -64(sp)	! block 18
	mv	t1, s1	! block 18
	mv	t2, s0	! block 18
	subi	sp, sp, 72	! block 18
	sw	ra, 0(sp)	! block 18
	lw	tmp, 0(t6)	! block 18
	jalr	ra, tmp, 0	! block 18
	lw	ra, 0(sp)	! block 18
	addi	sp, sp, 72	! block 18
beq_cont.21987:
	li	t1, 3	! block 19
	lw	t0, -52(sp)	! block 19
	bne	t0, t1, beq_else.21990
	jal	zero, beq_cont.21991
beq_else.21990:
	lw	t0, -40(sp)	! block 21
	lw	t0, 12(t0)	! block 21
	sw	t0, -68(sp)	! block 21
	flw	f0, 0(s0)	! block 21
	fsw	f0, 0(s2)	! block 21
	flw	f0, 4(s0)	! block 21
	fsw	f0, 4(s2)	! block 21
	flw	f0, 8(s0)	! block 21
	fsw	f0, 8(s2)	! block 21
	lw	t0, -32(sp)	! block 21
	lw	t0, 0(t0)	! block 21
	subi	t1, t0, 1	! block 21
	lw	t6, -24(sp)	! block 21
	mv	t0, s0	! block 21
	subi	sp, sp, 72	! block 21
	sw	ra, 0(sp)	! block 21
	lw	tmp, 0(t6)	! block 21
	jalr	ra, tmp, 0	! block 21
	lw	ra, 0(sp)	! block 21
	addi	sp, sp, 72	! block 21
	lw	t0, -68(sp)	! block 21
	lw	t0, 472(t0)	! block 21
	lw	t0, 0(t0)	! block 21
	flw	f0, 0(t0)	! block 21
	flw	f1, 0(s1)	! block 21
	fmul	f0, f0, f1	! block 21
	flw	f1, 4(t0)	! block 21
	flw	f2, 4(s1)	! block 21
	fmul	f1, f1, f2	! block 21
	fadd	f0, f0, f1	! block 21
	flw	f1, 8(t0)	! block 21
	flw	f2, 8(s1)	! block 21
	fmul	f1, f1, f2	! block 21
	fadd	f1, f0, f1	! block 21
	fisneg	t0, f1	! block 21
	li	t1, 0	! block 21
	bne	t0, t1, beq_else.21992
	lw	t0, -68(sp)	! block 22
	lw	t0, 472(t0)	! block 22
	la	tmp, l.15661
	flw	f0, 0(tmp)	! block 22
	finv	f0, f0	! block 22
	fmul	f0, f1, f0	! block 22
	lw	t6, -20(sp)	! block 22
	subi	sp, sp, 72	! block 22
	sw	ra, 0(sp)	! block 22
	lw	tmp, 0(t6)	! block 22
	jalr	ra, tmp, 0	! block 22
	lw	ra, 0(sp)	! block 22
	addi	sp, sp, 72	! block 22
	jal	zero, beq_cont.21993
beq_else.21992:
	lw	t0, -68(sp)	! block 23
	lw	t0, 476(t0)	! block 23
	la	tmp, l.15639
	flw	f0, 0(tmp)	! block 23
	finv	f0, f0	! block 23
	fmul	f0, f1, f0	! block 23
	lw	t6, -20(sp)	! block 23
	subi	sp, sp, 72	! block 23
	sw	ra, 0(sp)	! block 23
	lw	tmp, 0(t6)	! block 23
	jalr	ra, tmp, 0	! block 23
	lw	ra, 0(sp)	! block 23
	addi	sp, sp, 72	! block 23
beq_cont.21993:
	li	t3, 116	! block 24
	lw	t6, -36(sp)	! block 24
	lw	t0, -68(sp)	! block 24
	mv	t1, s1	! block 24
	mv	t2, s0	! block 24
	subi	sp, sp, 72	! block 24
	sw	ra, 0(sp)	! block 24
	lw	tmp, 0(t6)	! block 24
	jalr	ra, tmp, 0	! block 24
	lw	ra, 0(sp)	! block 24
	addi	sp, sp, 72	! block 24
beq_cont.21991:
	li	t1, 4	! block 25
	lw	t0, -52(sp)	! block 25
	bne	t0, t1, beq_else.21994
	jal	zero, beq_cont.21995
beq_else.21994:
	lw	t0, -40(sp)	! block 27
	lw	t0, 16(t0)	! block 27
	sw	t0, -72(sp)	! block 27
	flw	f0, 0(s0)	! block 27
	fsw	f0, 0(s2)	! block 27
	flw	f0, 4(s0)	! block 27
	fsw	f0, 4(s2)	! block 27
	flw	f0, 8(s0)	! block 27
	fsw	f0, 8(s2)	! block 27
	lw	t0, -32(sp)	! block 27
	lw	t0, 0(t0)	! block 27
	subi	t1, t0, 1	! block 27
	lw	t6, -24(sp)	! block 27
	mv	t0, s0	! block 27
	subi	sp, sp, 80	! block 27
	sw	ra, 0(sp)	! block 27
	lw	tmp, 0(t6)	! block 27
	jalr	ra, tmp, 0	! block 27
	lw	ra, 0(sp)	! block 27
	addi	sp, sp, 80	! block 27
	lw	t0, -72(sp)	! block 27
	lw	t0, 472(t0)	! block 27
	lw	t0, 0(t0)	! block 27
	flw	f0, 0(t0)	! block 27
	flw	f1, 0(s1)	! block 27
	fmul	f0, f0, f1	! block 27
	flw	f1, 4(t0)	! block 27
	flw	f2, 4(s1)	! block 27
	fmul	f1, f1, f2	! block 27
	fadd	f0, f0, f1	! block 27
	flw	f1, 8(t0)	! block 27
	flw	f2, 8(s1)	! block 27
	fmul	f1, f1, f2	! block 27
	fadd	f1, f0, f1	! block 27
	fisneg	t0, f1	! block 27
	li	t1, 0	! block 27
	bne	t0, t1, beq_else.21996
	lw	t0, -72(sp)	! block 28
	lw	t0, 472(t0)	! block 28
	la	tmp, l.15661
	flw	f0, 0(tmp)	! block 28
	finv	f0, f0	! block 28
	fmul	f0, f1, f0	! block 28
	lw	t6, -20(sp)	! block 28
	subi	sp, sp, 80	! block 28
	sw	ra, 0(sp)	! block 28
	lw	tmp, 0(t6)	! block 28
	jalr	ra, tmp, 0	! block 28
	lw	ra, 0(sp)	! block 28
	addi	sp, sp, 80	! block 28
	jal	zero, beq_cont.21997
beq_else.21996:
	lw	t0, -72(sp)	! block 29
	lw	t0, 476(t0)	! block 29
	la	tmp, l.15639
	flw	f0, 0(tmp)	! block 29
	finv	f0, f0	! block 29
	fmul	f0, f1, f0	! block 29
	lw	t6, -20(sp)	! block 29
	subi	sp, sp, 80	! block 29
	sw	ra, 0(sp)	! block 29
	lw	tmp, 0(t6)	! block 29
	jalr	ra, tmp, 0	! block 29
	lw	ra, 0(sp)	! block 29
	addi	sp, sp, 80	! block 29
beq_cont.21997:
	li	t3, 116	! block 30
	lw	t6, -36(sp)	! block 30
	lw	t0, -72(sp)	! block 30
	mv	t1, s1	! block 30
	mv	t2, s0	! block 30
	subi	sp, sp, 80	! block 30
	sw	ra, 0(sp)	! block 30
	lw	tmp, 0(t6)	! block 30
	jalr	ra, tmp, 0	! block 30
	lw	ra, 0(sp)	! block 30
	addi	sp, sp, 80	! block 30
beq_cont.21995:
	lw	t0, -16(sp)	! block 31
	slli	t1, t0, 2	! block 31
	lw	t0, -48(sp)	! block 31
	add	t0, t0, t1	! block 31
	lw	t1, 0(t0)	! block 31
	lw	t0, -28(sp)	! block 31
	flw	f0, 0(t0)	! block 31
	flw	f1, 0(t1)	! block 31
	lw	t0, -44(sp)	! block 31
	flw	f2, 0(t0)	! block 31
	fmul	f1, f1, f2	! block 31
	fadd	f0, f0, f1	! block 31
	lw	t0, -28(sp)	! block 31
	fsw	f0, 0(t0)	! block 31
	lw	t0, -28(sp)	! block 31
	flw	f0, 4(t0)	! block 31
	flw	f1, 4(t1)	! block 31
	lw	t0, -44(sp)	! block 31
	flw	f2, 4(t0)	! block 31
	fmul	f1, f1, f2	! block 31
	fadd	f0, f0, f1	! block 31
	lw	t0, -28(sp)	! block 31
	fsw	f0, 4(t0)	! block 31
	lw	t0, -28(sp)	! block 31
	flw	f0, 8(t0)	! block 31
	flw	f1, 8(t1)	! block 31
	lw	t0, -44(sp)	! block 31
	flw	f2, 8(t0)	! block 31
	fmul	f1, f1, f2	! block 31
	fadd	f0, f0, f1	! block 31
	lw	t0, -28(sp)	! block 31
	fsw	f0, 8(t0)	! block 31
	lw	s0, -12(sp)	! block 31
	lw	s1, -8(sp)	! block 31
	lw	s2, -4(sp)	! block 31
	ret
calc_diffuse_using_5points.2890:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
	sw	t3, -16(sp)	! block 1
	lw	t3, 8(t6)	! block 1
	lw	t5, 4(t6)	! block 1
	slli	t6, t0, 2	! block 1
	add	t1, t1, t6	! block 1
	lw	t1, 0(t1)	! block 1
	lw	s1, 20(t1)	! block 1
	subi	t1, t0, 1	! block 1
	slli	t1, t1, 2	! block 1
	add	t1, t2, t1	! block 1
	lw	t1, 0(t1)	! block 1
	lw	t6, 20(t1)	! block 1
	slli	t1, t0, 2	! block 1
	add	t1, t2, t1	! block 1
	lw	t1, 0(t1)	! block 1
	lw	s0, 20(t1)	! block 1
	addi	t1, t0, 1	! block 1
	slli	t1, t1, 2	! block 1
	add	t1, t2, t1	! block 1
	lw	t1, 0(t1)	! block 1
	lw	t1, 20(t1)	! block 1
	sw	t1, -20(sp)	! block 1
	slli	s2, t0, 2	! block 1
	lw	t1, -16(sp)	! block 1
	sw	t1, -24(sp)	! block 1
	lw	t1, -24(sp)	! block 1
	add	t1, t1, s2	! block 1
	lw	t1, 0(t1)	! block 1
	lw	t1, 20(t1)	! block 1
	sw	t1, -28(sp)	! block 1
	slli	t1, t4, 2	! block 1
	add	t1, s1, t1	! block 1
	lw	t1, 0(t1)	! block 1
	flw	f0, 0(t1)	! block 1
	fsw	f0, 0(t5)	! block 1
	flw	f0, 4(t1)	! block 1
	fsw	f0, 4(t5)	! block 1
	flw	f0, 8(t1)	! block 1
	fsw	f0, 8(t5)	! block 1
	slli	t1, t4, 2	! block 1
	add	t1, t6, t1	! block 1
	lw	t1, 0(t1)	! block 1
	flw	f0, 0(t5)	! block 1
	flw	f1, 0(t1)	! block 1
	fadd	f0, f0, f1	! block 1
	fsw	f0, 0(t5)	! block 1
	flw	f0, 4(t5)	! block 1
	flw	f1, 4(t1)	! block 1
	fadd	f0, f0, f1	! block 1
	fsw	f0, 4(t5)	! block 1
	flw	f0, 8(t5)	! block 1
	flw	f1, 8(t1)	! block 1
	fadd	f0, f0, f1	! block 1
	fsw	f0, 8(t5)	! block 1
	slli	t1, t4, 2	! block 1
	add	t1, s0, t1	! block 1
	lw	t1, 0(t1)	! block 1
	flw	f0, 0(t5)	! block 1
	flw	f1, 0(t1)	! block 1
	fadd	f0, f0, f1	! block 1
	fsw	f0, 0(t5)	! block 1
	flw	f0, 4(t5)	! block 1
	flw	f1, 4(t1)	! block 1
	fadd	f0, f0, f1	! block 1
	fsw	f0, 4(t5)	! block 1
	flw	f0, 8(t5)	! block 1
	flw	f1, 8(t1)	! block 1
	fadd	f0, f0, f1	! block 1
	fsw	f0, 8(t5)	! block 1
	slli	t6, t4, 2	! block 1
	lw	t1, -20(sp)	! block 1
	add	t1, t1, t6	! block 1
	lw	t1, 0(t1)	! block 1
	flw	f0, 0(t5)	! block 1
	flw	f1, 0(t1)	! block 1
	fadd	f0, f0, f1	! block 1
	fsw	f0, 0(t5)	! block 1
	flw	f0, 4(t5)	! block 1
	flw	f1, 4(t1)	! block 1
	fadd	f0, f0, f1	! block 1
	fsw	f0, 4(t5)	! block 1
	flw	f0, 8(t5)	! block 1
	flw	f1, 8(t1)	! block 1
	fadd	f0, f0, f1	! block 1
	fsw	f0, 8(t5)	! block 1
	slli	t6, t4, 2	! block 1
	lw	t1, -28(sp)	! block 1
	add	t1, t1, t6	! block 1
	lw	t1, 0(t1)	! block 1
	flw	f0, 0(t5)	! block 1
	flw	f1, 0(t1)	! block 1
	fadd	f0, f0, f1	! block 1
	fsw	f0, 0(t5)	! block 1
	flw	f0, 4(t5)	! block 1
	flw	f1, 4(t1)	! block 1
	fadd	f0, f0, f1	! block 1
	fsw	f0, 4(t5)	! block 1
	flw	f0, 8(t5)	! block 1
	flw	f1, 8(t1)	! block 1
	fadd	f0, f0, f1	! block 1
	fsw	f0, 8(t5)	! block 1
	slli	t0, t0, 2	! block 1
	add	t0, t2, t0	! block 1
	lw	t0, 0(t0)	! block 1
	lw	t0, 16(t0)	! block 1
	slli	t1, t4, 2	! block 1
	add	t0, t0, t1	! block 1
	lw	t0, 0(t0)	! block 1
	flw	f0, 0(t3)	! block 1
	flw	f1, 0(t0)	! block 1
	flw	f2, 0(t5)	! block 1
	fmul	f1, f1, f2	! block 1
	fadd	f0, f0, f1	! block 1
	fsw	f0, 0(t3)	! block 1
	flw	f0, 4(t3)	! block 1
	flw	f1, 4(t0)	! block 1
	flw	f2, 4(t5)	! block 1
	fmul	f1, f1, f2	! block 1
	fadd	f0, f0, f1	! block 1
	fsw	f0, 4(t3)	! block 1
	flw	f0, 8(t3)	! block 1
	flw	f1, 8(t0)	! block 1
	flw	f2, 8(t5)	! block 1
	fmul	f1, f1, f2	! block 1
	fadd	f0, f0, f1	! block 1
	fsw	f0, 8(t3)	! block 1
	lw	s0, -12(sp)	! block 1
	lw	s1, -8(sp)	! block 1
	lw	s2, -4(sp)	! block 1
	ret
do_without_neighbors.2896:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
	mv	s1, t1	! block 1
	mv	s0, t0	! block 1
	sw	t6, -16(sp)	! block 1
	lw	t0, -16(sp)	! block 1
	lw	t6, 16(t0)	! block 1
	lw	t0, -16(sp)	! block 1
	lw	s2, 12(t0)	! block 1
	lw	t0, -16(sp)	! block 1
	lw	t0, 8(t0)	! block 1
	sw	t0, -20(sp)	! block 1
	lw	t0, -16(sp)	! block 1
	lw	t0, 4(t0)	! block 1
	sw	t0, -24(sp)	! block 1
	li	t0, 4	! block 1
	blt	t0, s1, bge_else.21998
	lw	t0, 8(s0)	! block 2
	li	t2, 0	! block 2
	slli	t1, s1, 2	! block 2
	add	t0, t0, t1	! block 2
	lw	t0, 0(t0)	! block 2
	blt	t0, t2, bge_else.21999
	lw	t0, 12(s0)	! block 4
	slli	t1, s1, 2	! block 4
	add	t0, t0, t1	! block 4
	lw	t0, 0(t0)	! block 4
	bne	t0, t2, beq_else.22000
	jal	zero, beq_cont.22001
beq_else.22000:
	lw	t0, 20(s0)	! block 7
	lw	t1, 28(s0)	! block 7
	lw	t2, 4(s0)	! block 7
	lw	t3, 16(s0)	! block 7
	sw	t3, -28(sp)	! block 7
	slli	t3, s1, 2	! block 7
	add	t0, t0, t3	! block 7
	lw	t3, 0(t0)	! block 7
	flw	f0, 0(t3)	! block 7
	lw	t0, -20(sp)	! block 7
	fsw	f0, 0(t0)	! block 7
	flw	f0, 4(t3)	! block 7
	lw	t0, -20(sp)	! block 7
	fsw	f0, 4(t0)	! block 7
	flw	f0, 8(t3)	! block 7
	lw	t0, -20(sp)	! block 7
	fsw	f0, 8(t0)	! block 7
	lw	t0, 24(s0)	! block 7
	lw	t0, 0(t0)	! block 7
	slli	t3, s1, 2	! block 7
	add	t1, t1, t3	! block 7
	lw	t1, 0(t1)	! block 7
	slli	t3, s1, 2	! block 7
	add	t2, t2, t3	! block 7
	lw	t2, 0(t2)	! block 7
	subi	sp, sp, 32	! block 7
	sw	ra, 0(sp)	! block 7
	lw	tmp, 0(t6)	! block 7
	jalr	ra, tmp, 0	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 32	! block 7
	slli	t1, s1, 2	! block 7
	lw	t0, -28(sp)	! block 7
	add	t0, t0, t1	! block 7
	lw	t1, 0(t0)	! block 7
	flw	f0, 0(s2)	! block 7
	flw	f1, 0(t1)	! block 7
	lw	t0, -20(sp)	! block 7
	flw	f2, 0(t0)	! block 7
	fmul	f1, f1, f2	! block 7
	fadd	f0, f0, f1	! block 7
	fsw	f0, 0(s2)	! block 7
	flw	f0, 4(s2)	! block 7
	flw	f1, 4(t1)	! block 7
	lw	t0, -20(sp)	! block 7
	flw	f2, 4(t0)	! block 7
	fmul	f1, f1, f2	! block 7
	fadd	f0, f0, f1	! block 7
	fsw	f0, 4(s2)	! block 7
	flw	f0, 8(s2)	! block 7
	flw	f1, 8(t1)	! block 7
	lw	t0, -20(sp)	! block 7
	flw	f2, 8(t0)	! block 7
	fmul	f1, f1, f2	! block 7
	fadd	f0, f0, f1	! block 7
	fsw	f0, 8(s2)	! block 7
beq_cont.22001:
	addi	s1, s1, 1	! block 8
	li	t0, 4	! block 8
	blt	t0, s1, bge_else.22002
	lw	t0, 8(s0)	! block 9
	li	t2, 0	! block 9
	slli	t1, s1, 2	! block 9
	add	t0, t0, t1	! block 9
	lw	t0, 0(t0)	! block 9
	blt	t0, t2, bge_else.22003
	lw	t0, 12(s0)	! block 11
	slli	t1, s1, 2	! block 11
	add	t0, t0, t1	! block 11
	lw	t0, 0(t0)	! block 11
	bne	t0, t2, beq_else.22004
	jal	zero, beq_cont.22005
beq_else.22004:
	lw	t6, -24(sp)	! block 14
	mv	t0, s0	! block 14
	mv	t1, s1	! block 14
	subi	sp, sp, 32	! block 14
	sw	ra, 0(sp)	! block 14
	lw	tmp, 0(t6)	! block 14
	jalr	ra, tmp, 0	! block 14
	lw	ra, 0(sp)	! block 14
	addi	sp, sp, 32	! block 14
beq_cont.22005:
	addi	t1, s1, 1	! block 15
	lw	t6, -16(sp)	! block 15
	mv	t0, s0	! block 15
	lw	s0, -12(sp)	! block 15
	lw	s1, -8(sp)	! block 15
	lw	s2, -4(sp)	! block 15
	lw	tmp, 0(t6)	! block 15
	jalr	zero, tmp, 0	! block 15
bge_else.22003:
	lw	s0, -12(sp)	! block 12
	lw	s1, -8(sp)	! block 12
	lw	s2, -4(sp)	! block 12
	ret
bge_else.22002:
	lw	s0, -12(sp)	! block 10
	lw	s1, -8(sp)	! block 10
	lw	s2, -4(sp)	! block 10
	ret
bge_else.21999:
	lw	s0, -12(sp)	! block 5
	lw	s1, -8(sp)	! block 5
	lw	s2, -4(sp)	! block 5
	ret
bge_else.21998:
	lw	s0, -12(sp)	! block 3
	lw	s1, -8(sp)	! block 3
	lw	s2, -4(sp)	! block 3
	ret
try_exploit_neighbors.2912:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
	mv	s2, t5	! block 1
	sw	t4, -16(sp)	! block 1
	mv	s0, t3	! block 1
	sw	t2, -20(sp)	! block 1
	sw	t1, -24(sp)	! block 1
	mv	s1, t0	! block 1
	sw	t6, -28(sp)	! block 1
	lw	t0, -28(sp)	! block 1
	lw	t0, 12(t0)	! block 1
	sw	t0, -32(sp)	! block 1
	lw	t0, -28(sp)	! block 1
	lw	t0, 8(t0)	! block 1
	sw	t0, -36(sp)	! block 1
	lw	t0, -28(sp)	! block 1
	lw	t6, 4(t0)	! block 1
	slli	t0, s1, 2	! block 1
	add	t0, s0, t0	! block 1
	lw	t0, 0(t0)	! block 1
	sw	t0, -40(sp)	! block 1
	li	t2, 4	! block 1
	blt	t2, s2, bge_else.22006
	li	t1, 0	! block 2
	lw	t0, -40(sp)	! block 2
	lw	t0, 8(t0)	! block 2
	slli	t3, s2, 2	! block 2
	add	t0, t0, t3	! block 2
	lw	t0, 0(t0)	! block 2
	blt	t0, t1, bge_else.22007
	lw	t0, -40(sp)	! block 4
	lw	t0, 8(t0)	! block 4
	slli	t3, s2, 2	! block 4
	add	t0, t0, t3	! block 4
	lw	t3, 0(t0)	! block 4
	slli	t4, s1, 2	! block 4
	lw	t0, -20(sp)	! block 4
	add	t0, t0, t4	! block 4
	lw	t0, 0(t0)	! block 4
	lw	t0, 8(t0)	! block 4
	slli	t4, s2, 2	! block 4
	add	t0, t0, t4	! block 4
	lw	t0, 0(t0)	! block 4
	bne	t0, t3, beq_else.22008
	slli	t4, s1, 2	! block 6
	lw	t0, -16(sp)	! block 6
	add	t0, t0, t4	! block 6
	lw	t0, 0(t0)	! block 6
	lw	t0, 8(t0)	! block 6
	slli	t4, s2, 2	! block 6
	add	t0, t0, t4	! block 6
	lw	t0, 0(t0)	! block 6
	bne	t0, t3, beq_else.22010
	subi	t0, s1, 1	! block 8
	slli	t0, t0, 2	! block 8
	add	t0, s0, t0	! block 8
	lw	t0, 0(t0)	! block 8
	lw	t0, 8(t0)	! block 8
	slli	t4, s2, 2	! block 8
	add	t0, t0, t4	! block 8
	lw	t0, 0(t0)	! block 8
	bne	t0, t3, beq_else.22012
	addi	t0, s1, 1	! block 10
	slli	t0, t0, 2	! block 10
	add	t0, s0, t0	! block 10
	lw	t0, 0(t0)	! block 10
	lw	t0, 8(t0)	! block 10
	slli	t4, s2, 2	! block 10
	add	t0, t0, t4	! block 10
	lw	t0, 0(t0)	! block 10
	bne	t0, t3, beq_else.22014
	li	t0, 1	! block 12
	jal	zero, beq_cont.22015
beq_else.22014:
	li	t0, 0	! block 13
beq_cont.22015:
	jal	zero, beq_cont.22013
beq_else.22012:
	li	t0, 0	! block 11
beq_cont.22013:
	jal	zero, beq_cont.22011
beq_else.22010:
	li	t0, 0	! block 9
beq_cont.22011:
	jal	zero, beq_cont.22009
beq_else.22008:
	li	t0, 0	! block 7
beq_cont.22009:
	bne	t0, t1, beq_else.22016
	blt	t2, s2, bge_else.22017
	lw	t0, -40(sp)	! block 20
	lw	t0, 8(t0)	! block 20
	slli	t2, s2, 2	! block 20
	add	t0, t0, t2	! block 20
	lw	t0, 0(t0)	! block 20
	blt	t0, t1, bge_else.22018
	lw	t0, -40(sp)	! block 22
	lw	t0, 12(t0)	! block 22
	slli	t2, s2, 2	! block 22
	add	t0, t0, t2	! block 22
	lw	t0, 0(t0)	! block 22
	bne	t0, t1, beq_else.22019
	jal	zero, beq_cont.22020
beq_else.22019:
	lw	t0, -40(sp)	! block 25
	mv	t1, s2	! block 25
	subi	sp, sp, 48	! block 25
	sw	ra, 0(sp)	! block 25
	lw	tmp, 0(t6)	! block 25
	jalr	ra, tmp, 0	! block 25
	lw	ra, 0(sp)	! block 25
	addi	sp, sp, 48	! block 25
beq_cont.22020:
	addi	t1, s2, 1	! block 26
	lw	t6, -32(sp)	! block 26
	lw	t0, -40(sp)	! block 26
	lw	s0, -12(sp)	! block 26
	lw	s1, -8(sp)	! block 26
	lw	s2, -4(sp)	! block 26
	lw	tmp, 0(t6)	! block 26
	jalr	zero, tmp, 0	! block 26
bge_else.22018:
	lw	s0, -12(sp)	! block 23
	lw	s1, -8(sp)	! block 23
	lw	s2, -4(sp)	! block 23
	ret
bge_else.22017:
	lw	s0, -12(sp)	! block 21
	lw	s1, -8(sp)	! block 21
	lw	s2, -4(sp)	! block 21
	ret
beq_else.22016:
	lw	t0, -40(sp)	! block 19
	lw	t0, 12(t0)	! block 19
	slli	t2, s2, 2	! block 19
	add	t0, t0, t2	! block 19
	lw	t0, 0(t0)	! block 19
	bne	t0, t1, beq_else.22021
	jal	zero, beq_cont.22022
beq_else.22021:
	lw	t6, -36(sp)	! block 28
	mv	t0, s1	! block 28
	lw	t1, -20(sp)	! block 28
	mv	t2, s0	! block 28
	lw	t3, -16(sp)	! block 28
	mv	t4, s2	! block 28
	subi	sp, sp, 48	! block 28
	sw	ra, 0(sp)	! block 28
	lw	tmp, 0(t6)	! block 28
	jalr	ra, tmp, 0	! block 28
	lw	ra, 0(sp)	! block 28
	addi	sp, sp, 48	! block 28
beq_cont.22022:
	addi	s2, s2, 1	! block 29
	slli	t0, s1, 2	! block 29
	add	t0, s0, t0	! block 29
	lw	t0, 0(t0)	! block 29
	li	t1, 4	! block 29
	blt	t1, s2, bge_else.22023
	li	t2, 0	! block 30
	lw	t1, 8(t0)	! block 30
	slli	t3, s2, 2	! block 30
	add	t1, t1, t3	! block 30
	lw	t1, 0(t1)	! block 30
	blt	t1, t2, bge_else.22024
	lw	t1, 8(t0)	! block 32
	slli	t3, s2, 2	! block 32
	add	t1, t1, t3	! block 32
	lw	t3, 0(t1)	! block 32
	slli	t4, s1, 2	! block 32
	lw	t1, -20(sp)	! block 32
	add	t1, t1, t4	! block 32
	lw	t1, 0(t1)	! block 32
	lw	t1, 8(t1)	! block 32
	slli	t4, s2, 2	! block 32
	add	t1, t1, t4	! block 32
	lw	t1, 0(t1)	! block 32
	bne	t1, t3, beq_else.22025
	slli	t4, s1, 2	! block 34
	lw	t1, -16(sp)	! block 34
	add	t1, t1, t4	! block 34
	lw	t1, 0(t1)	! block 34
	lw	t1, 8(t1)	! block 34
	slli	t4, s2, 2	! block 34
	add	t1, t1, t4	! block 34
	lw	t1, 0(t1)	! block 34
	bne	t1, t3, beq_else.22027
	subi	t1, s1, 1	! block 36
	slli	t1, t1, 2	! block 36
	add	t1, s0, t1	! block 36
	lw	t1, 0(t1)	! block 36
	lw	t1, 8(t1)	! block 36
	slli	t4, s2, 2	! block 36
	add	t1, t1, t4	! block 36
	lw	t1, 0(t1)	! block 36
	bne	t1, t3, beq_else.22029
	addi	t1, s1, 1	! block 38
	slli	t1, t1, 2	! block 38
	add	t1, s0, t1	! block 38
	lw	t1, 0(t1)	! block 38
	lw	t1, 8(t1)	! block 38
	slli	t4, s2, 2	! block 38
	add	t1, t1, t4	! block 38
	lw	t1, 0(t1)	! block 38
	bne	t1, t3, beq_else.22031
	li	t1, 1	! block 40
	jal	zero, beq_cont.22032
beq_else.22031:
	li	t1, 0	! block 41
beq_cont.22032:
	jal	zero, beq_cont.22030
beq_else.22029:
	li	t1, 0	! block 39
beq_cont.22030:
	jal	zero, beq_cont.22028
beq_else.22027:
	li	t1, 0	! block 37
beq_cont.22028:
	jal	zero, beq_cont.22026
beq_else.22025:
	li	t1, 0	! block 35
beq_cont.22026:
	bne	t1, t2, beq_else.22033
	lw	t6, -32(sp)	! block 46
	mv	t1, s2	! block 46
	lw	s0, -12(sp)	! block 46
	lw	s1, -8(sp)	! block 46
	lw	s2, -4(sp)	! block 46
	lw	tmp, 0(t6)	! block 46
	jalr	zero, tmp, 0	! block 46
beq_else.22033:
	lw	t0, 12(t0)	! block 47
	slli	t1, s2, 2	! block 47
	add	t0, t0, t1	! block 47
	lw	t0, 0(t0)	! block 47
	bne	t0, t2, beq_else.22034
	jal	zero, beq_cont.22035
beq_else.22034:
	lw	t6, -36(sp)	! block 49
	mv	t0, s1	! block 49
	lw	t1, -20(sp)	! block 49
	mv	t2, s0	! block 49
	lw	t3, -16(sp)	! block 49
	mv	t4, s2	! block 49
	subi	sp, sp, 48	! block 49
	sw	ra, 0(sp)	! block 49
	lw	tmp, 0(t6)	! block 49
	jalr	ra, tmp, 0	! block 49
	lw	ra, 0(sp)	! block 49
	addi	sp, sp, 48	! block 49
beq_cont.22035:
	addi	t5, s2, 1	! block 50
	lw	t6, -28(sp)	! block 50
	mv	t0, s1	! block 50
	lw	t1, -24(sp)	! block 50
	lw	t2, -20(sp)	! block 50
	mv	t3, s0	! block 50
	lw	t4, -16(sp)	! block 50
	lw	s0, -12(sp)	! block 50
	lw	s1, -8(sp)	! block 50
	lw	s2, -4(sp)	! block 50
	lw	tmp, 0(t6)	! block 50
	jalr	zero, tmp, 0	! block 50
bge_else.22024:
	lw	s0, -12(sp)	! block 33
	lw	s1, -8(sp)	! block 33
	lw	s2, -4(sp)	! block 33
	ret
bge_else.22023:
	lw	s0, -12(sp)	! block 31
	lw	s1, -8(sp)	! block 31
	lw	s2, -4(sp)	! block 31
	ret
bge_else.22007:
	lw	s0, -12(sp)	! block 5
	lw	s1, -8(sp)	! block 5
	lw	s2, -4(sp)	! block 5
	ret
bge_else.22006:
	lw	s0, -12(sp)	! block 3
	lw	s1, -8(sp)	! block 3
	lw	s2, -4(sp)	! block 3
	ret
write_rgb.2925:
	sw	s2, -4(sp)	! block 1
	lw	s2, 4(t6)	! block 1
	li	t1, 3	! block 1
	bne	t0, t1, beq_else.22036
	flw	f0, 0(s2)	! block 2
	ftoi	t0, f0	! block 2
	li	t1, 255	! block 2
	blt	t1, t0, bge_else.22037
	li	t1, 0	! block 4
	blt	t0, t1, bge_else.22039
	jal	zero, bge_cont.22040
bge_else.22039:
	li	t0, 0	! block 7
bge_cont.22040:
	jal	zero, bge_cont.22038
bge_else.22037:
	li	t0, 255	! block 5
bge_cont.22038:
	subi	sp, sp, 8	! block 9
	sw	ra, 0(sp)	! block 9
	jal	ra, print_int.2506	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 8	! block 9
	li	t0, 32	! block 9
	print_char	t0	! block 9
	flw	f0, 4(s2)	! block 9
	ftoi	t0, f0	! block 9
	li	t1, 255	! block 9
	blt	t1, t0, bge_else.22041
	li	t1, 0	! block 10
	blt	t0, t1, bge_else.22043
	jal	zero, bge_cont.22044
bge_else.22043:
	li	t0, 0	! block 13
bge_cont.22044:
	jal	zero, bge_cont.22042
bge_else.22041:
	li	t0, 255	! block 11
bge_cont.22042:
	subi	sp, sp, 8	! block 15
	sw	ra, 0(sp)	! block 15
	jal	ra, print_int.2506	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 8	! block 15
	li	t0, 32	! block 15
	print_char	t0	! block 15
	flw	f0, 8(s2)	! block 15
	ftoi	t0, f0	! block 15
	li	t1, 255	! block 15
	blt	t1, t0, bge_else.22045
	li	t1, 0	! block 16
	blt	t0, t1, bge_else.22047
	jal	zero, bge_cont.22048
bge_else.22047:
	li	t0, 0	! block 19
bge_cont.22048:
	jal	zero, bge_cont.22046
bge_else.22045:
	li	t0, 255	! block 17
bge_cont.22046:
	subi	sp, sp, 8	! block 21
	sw	ra, 0(sp)	! block 21
	jal	ra, print_int.2506	! block 21
	lw	ra, 0(sp)	! block 21
	addi	sp, sp, 8	! block 21
	li	t0, 10	! block 21
	print_char	t0	! block 21
	lw	s2, -4(sp)	! block 21
	ret
beq_else.22036:
	flw	f0, 0(s2)	! block 3
	ftoi	t0, f0	! block 3
	li	t1, 255	! block 3
	blt	t1, t0, bge_else.22049
	li	t1, 0	! block 22
	blt	t0, t1, bge_else.22051
	jal	zero, bge_cont.22052
bge_else.22051:
	li	t0, 0	! block 25
bge_cont.22052:
	jal	zero, bge_cont.22050
bge_else.22049:
	li	t0, 255	! block 23
bge_cont.22050:
	print_char	t0	! block 27
	flw	f0, 4(s2)	! block 27
	ftoi	t0, f0	! block 27
	li	t1, 255	! block 27
	blt	t1, t0, bge_else.22053
	li	t1, 0	! block 28
	blt	t0, t1, bge_else.22055
	jal	zero, bge_cont.22056
bge_else.22055:
	li	t0, 0	! block 31
bge_cont.22056:
	jal	zero, bge_cont.22054
bge_else.22053:
	li	t0, 255	! block 29
bge_cont.22054:
	print_char	t0	! block 33
	flw	f0, 8(s2)	! block 33
	ftoi	t0, f0	! block 33
	li	t1, 255	! block 33
	blt	t1, t0, bge_else.22057
	li	t1, 0	! block 34
	blt	t0, t1, bge_else.22059
	jal	zero, bge_cont.22060
bge_else.22059:
	li	t0, 0	! block 37
bge_cont.22060:
	jal	zero, bge_cont.22058
bge_else.22057:
	li	t0, 255	! block 35
bge_cont.22058:
	print_char	t0	! block 39
	lw	s2, -4(sp)	! block 39
	ret
pretrace_diffuse_rays.2927:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
	sw	t1, -16(sp)	! block 1
	mv	s0, t0	! block 1
	mv	s1, t6	! block 1
	lw	t0, 28(s1)	! block 1
	sw	t0, -20(sp)	! block 1
	lw	t0, 24(s1)	! block 1
	sw	t0, -24(sp)	! block 1
	lw	t0, 20(s1)	! block 1
	sw	t0, -28(sp)	! block 1
	lw	t0, 16(s1)	! block 1
	sw	t0, -32(sp)	! block 1
	lw	t0, 12(s1)	! block 1
	sw	t0, -36(sp)	! block 1
	lw	t0, 8(s1)	! block 1
	sw	t0, -40(sp)	! block 1
	lw	s2, 4(s1)	! block 1
	li	t1, 4	! block 1
	lw	t0, -16(sp)	! block 1
	blt	t1, t0, bge_else.22061
	lw	t1, 8(s0)	! block 2
	lw	t0, -16(sp)	! block 2
	slli	t0, t0, 2	! block 2
	add	t0, t1, t0	! block 2
	lw	t0, 0(t0)	! block 2
	li	t1, 0	! block 2
	blt	t0, t1, bge_else.22062
	lw	t2, 12(s0)	! block 4
	lw	t0, -16(sp)	! block 4
	slli	t0, t0, 2	! block 4
	add	t0, t2, t0	! block 4
	lw	t0, 0(t0)	! block 4
	bne	t0, t1, beq_else.22063
	jal	zero, beq_cont.22064
beq_else.22063:
	lw	t0, 24(s0)	! block 7
	lw	t0, 0(t0)	! block 7
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 7
	fsw	f0, 0(s2)	! block 7
	fsw	f0, 4(s2)	! block 7
	fsw	f0, 8(s2)	! block 7
	lw	t3, 28(s0)	! block 7
	lw	t2, 4(s0)	! block 7
	slli	t1, t0, 2	! block 7
	lw	t0, -40(sp)	! block 7
	add	t0, t0, t1	! block 7
	lw	t0, 0(t0)	! block 7
	sw	t0, -44(sp)	! block 7
	lw	t0, -16(sp)	! block 7
	slli	t0, t0, 2	! block 7
	add	t0, t3, t0	! block 7
	lw	t0, 0(t0)	! block 7
	sw	t0, -48(sp)	! block 7
	lw	t0, -16(sp)	! block 7
	slli	t0, t0, 2	! block 7
	add	t0, t2, t0	! block 7
	lw	t0, 0(t0)	! block 7
	sw	t0, -52(sp)	! block 7
	lw	t0, -52(sp)	! block 7
	flw	f0, 0(t0)	! block 7
	lw	t0, -24(sp)	! block 7
	fsw	f0, 0(t0)	! block 7
	lw	t0, -52(sp)	! block 7
	flw	f0, 4(t0)	! block 7
	lw	t0, -24(sp)	! block 7
	fsw	f0, 4(t0)	! block 7
	lw	t0, -52(sp)	! block 7
	flw	f0, 8(t0)	! block 7
	lw	t0, -24(sp)	! block 7
	fsw	f0, 8(t0)	! block 7
	lw	t0, -32(sp)	! block 7
	lw	t0, 0(t0)	! block 7
	subi	t1, t0, 1	! block 7
	lw	t6, -28(sp)	! block 7
	lw	t0, -52(sp)	! block 7
	subi	sp, sp, 56	! block 7
	sw	ra, 0(sp)	! block 7
	lw	tmp, 0(t6)	! block 7
	jalr	ra, tmp, 0	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 56	! block 7
	li	t3, 118	! block 7
	lw	t6, -36(sp)	! block 7
	lw	t0, -44(sp)	! block 7
	lw	t1, -48(sp)	! block 7
	lw	t2, -52(sp)	! block 7
	subi	sp, sp, 56	! block 7
	sw	ra, 0(sp)	! block 7
	lw	tmp, 0(t6)	! block 7
	jalr	ra, tmp, 0	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 56	! block 7
	lw	t1, 20(s0)	! block 7
	lw	t0, -16(sp)	! block 7
	slli	t0, t0, 2	! block 7
	add	t0, t1, t0	! block 7
	lw	t0, 0(t0)	! block 7
	flw	f0, 0(s2)	! block 7
	fsw	f0, 0(t0)	! block 7
	flw	f0, 4(s2)	! block 7
	fsw	f0, 4(t0)	! block 7
	flw	f0, 8(s2)	! block 7
	fsw	f0, 8(t0)	! block 7
beq_cont.22064:
	lw	t0, -16(sp)	! block 8
	addi	t0, t0, 1	! block 8
	sw	t0, -56(sp)	! block 8
	li	t1, 4	! block 8
	lw	t0, -56(sp)	! block 8
	blt	t1, t0, bge_else.22065
	lw	t1, 8(s0)	! block 9
	lw	t0, -56(sp)	! block 9
	slli	t0, t0, 2	! block 9
	add	t0, t1, t0	! block 9
	lw	t0, 0(t0)	! block 9
	li	t1, 0	! block 9
	blt	t0, t1, bge_else.22066
	lw	t2, 12(s0)	! block 11
	lw	t0, -56(sp)	! block 11
	slli	t0, t0, 2	! block 11
	add	t0, t2, t0	! block 11
	lw	t0, 0(t0)	! block 11
	bne	t0, t1, beq_else.22067
	jal	zero, beq_cont.22068
beq_else.22067:
	lw	t0, 24(s0)	! block 14
	lw	t0, 0(t0)	! block 14
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 14
	fsw	f0, 0(s2)	! block 14
	fsw	f0, 4(s2)	! block 14
	fsw	f0, 8(s2)	! block 14
	lw	t3, 28(s0)	! block 14
	lw	t2, 4(s0)	! block 14
	slli	t1, t0, 2	! block 14
	lw	t0, -40(sp)	! block 14
	add	t0, t0, t1	! block 14
	lw	t0, 0(t0)	! block 14
	sw	t0, -60(sp)	! block 14
	lw	t0, -56(sp)	! block 14
	slli	t0, t0, 2	! block 14
	add	t0, t3, t0	! block 14
	lw	t0, 0(t0)	! block 14
	sw	t0, -64(sp)	! block 14
	lw	t0, -56(sp)	! block 14
	slli	t0, t0, 2	! block 14
	add	t0, t2, t0	! block 14
	lw	t0, 0(t0)	! block 14
	sw	t0, -68(sp)	! block 14
	lw	t0, -68(sp)	! block 14
	flw	f0, 0(t0)	! block 14
	lw	t0, -24(sp)	! block 14
	fsw	f0, 0(t0)	! block 14
	lw	t0, -68(sp)	! block 14
	flw	f0, 4(t0)	! block 14
	lw	t0, -24(sp)	! block 14
	fsw	f0, 4(t0)	! block 14
	lw	t0, -68(sp)	! block 14
	flw	f0, 8(t0)	! block 14
	lw	t0, -24(sp)	! block 14
	fsw	f0, 8(t0)	! block 14
	lw	t0, -32(sp)	! block 14
	lw	t0, 0(t0)	! block 14
	subi	t1, t0, 1	! block 14
	lw	t6, -28(sp)	! block 14
	lw	t0, -68(sp)	! block 14
	subi	sp, sp, 72	! block 14
	sw	ra, 0(sp)	! block 14
	lw	tmp, 0(t6)	! block 14
	jalr	ra, tmp, 0	! block 14
	lw	ra, 0(sp)	! block 14
	addi	sp, sp, 72	! block 14
	lw	t0, -60(sp)	! block 14
	lw	t0, 472(t0)	! block 14
	lw	t1, 0(t0)	! block 14
	flw	f0, 0(t1)	! block 14
	lw	t0, -64(sp)	! block 14
	flw	f1, 0(t0)	! block 14
	fmul	f0, f0, f1	! block 14
	flw	f1, 4(t1)	! block 14
	lw	t0, -64(sp)	! block 14
	flw	f2, 4(t0)	! block 14
	fmul	f1, f1, f2	! block 14
	fadd	f0, f0, f1	! block 14
	flw	f1, 8(t1)	! block 14
	lw	t0, -64(sp)	! block 14
	flw	f2, 8(t0)	! block 14
	fmul	f1, f1, f2	! block 14
	fadd	f1, f0, f1	! block 14
	fisneg	t0, f1	! block 14
	li	t1, 0	! block 14
	bne	t0, t1, beq_else.22069
	lw	t0, -60(sp)	! block 15
	lw	t0, 472(t0)	! block 15
	la	tmp, l.15661
	flw	f0, 0(tmp)	! block 15
	finv	f0, f0	! block 15
	fmul	f0, f1, f0	! block 15
	lw	t6, -20(sp)	! block 15
	subi	sp, sp, 72	! block 15
	sw	ra, 0(sp)	! block 15
	lw	tmp, 0(t6)	! block 15
	jalr	ra, tmp, 0	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 72	! block 15
	jal	zero, beq_cont.22070
beq_else.22069:
	lw	t0, -60(sp)	! block 16
	lw	t0, 476(t0)	! block 16
	la	tmp, l.15639
	flw	f0, 0(tmp)	! block 16
	finv	f0, f0	! block 16
	fmul	f0, f1, f0	! block 16
	lw	t6, -20(sp)	! block 16
	subi	sp, sp, 72	! block 16
	sw	ra, 0(sp)	! block 16
	lw	tmp, 0(t6)	! block 16
	jalr	ra, tmp, 0	! block 16
	lw	ra, 0(sp)	! block 16
	addi	sp, sp, 72	! block 16
beq_cont.22070:
	li	t3, 116	! block 17
	lw	t6, -36(sp)	! block 17
	lw	t0, -60(sp)	! block 17
	lw	t1, -64(sp)	! block 17
	lw	t2, -68(sp)	! block 17
	subi	sp, sp, 72	! block 17
	sw	ra, 0(sp)	! block 17
	lw	tmp, 0(t6)	! block 17
	jalr	ra, tmp, 0	! block 17
	lw	ra, 0(sp)	! block 17
	addi	sp, sp, 72	! block 17
	lw	t1, 20(s0)	! block 17
	lw	t0, -56(sp)	! block 17
	slli	t0, t0, 2	! block 17
	add	t0, t1, t0	! block 17
	lw	t0, 0(t0)	! block 17
	flw	f0, 0(s2)	! block 17
	fsw	f0, 0(t0)	! block 17
	flw	f0, 4(s2)	! block 17
	fsw	f0, 4(t0)	! block 17
	flw	f0, 8(s2)	! block 17
	fsw	f0, 8(t0)	! block 17
beq_cont.22068:
	lw	t0, -56(sp)	! block 18
	addi	t1, t0, 1	! block 18
	mv	t6, s1	! block 18
	mv	t0, s0	! block 18
	lw	s0, -12(sp)	! block 18
	lw	s1, -8(sp)	! block 18
	lw	s2, -4(sp)	! block 18
	lw	tmp, 0(t6)	! block 18
	jalr	zero, tmp, 0	! block 18
bge_else.22066:
	lw	s0, -12(sp)	! block 12
	lw	s1, -8(sp)	! block 12
	lw	s2, -4(sp)	! block 12
	ret
bge_else.22065:
	lw	s0, -12(sp)	! block 10
	lw	s1, -8(sp)	! block 10
	lw	s2, -4(sp)	! block 10
	ret
bge_else.22062:
	lw	s0, -12(sp)	! block 5
	lw	s1, -8(sp)	! block 5
	lw	s2, -4(sp)	! block 5
	ret
bge_else.22061:
	lw	s0, -12(sp)	! block 3
	lw	s1, -8(sp)	! block 3
	lw	s2, -4(sp)	! block 3
	ret
pretrace_pixels.2930:
	fsw	f15, -4(sp)	! block 1
	fsw	f14, -8(sp)	! block 1
	fsw	f13, -12(sp)	! block 1
	sw	s2, -16(sp)	! block 1
	sw	s1, -20(sp)	! block 1
	sw	s0, -24(sp)	! block 1
	fmv	f13, f2	! block 1
	fmv	f14, f1	! block 1
	fmv	f15, f0	! block 1
	sw	t2, -28(sp)	! block 1
	mv	s2, t1	! block 1
	sw	t0, -32(sp)	! block 1
	mv	s0, t6	! block 1
	lw	t0, 64(s0)	! block 1
	sw	t0, -36(sp)	! block 1
	lw	t0, 60(s0)	! block 1
	sw	t0, -40(sp)	! block 1
	lw	t0, 56(s0)	! block 1
	sw	t0, -44(sp)	! block 1
	lw	t0, 52(s0)	! block 1
	sw	t0, -48(sp)	! block 1
	lw	t0, 48(s0)	! block 1
	sw	t0, -52(sp)	! block 1
	lw	t0, 44(s0)	! block 1
	sw	t0, -56(sp)	! block 1
	lw	t2, 40(s0)	! block 1
	lw	t3, 36(s0)	! block 1
	lw	s1, 32(s0)	! block 1
	lw	t0, 28(s0)	! block 1
	sw	t0, -60(sp)	! block 1
	lw	t0, 24(s0)	! block 1
	sw	t0, -64(sp)	! block 1
	lw	t0, 20(s0)	! block 1
	sw	t0, -68(sp)	! block 1
	lw	t0, 16(s0)	! block 1
	sw	t0, -72(sp)	! block 1
	lw	t1, 12(s0)	! block 1
	lw	t0, 8(s0)	! block 1
	sw	t0, -76(sp)	! block 1
	lw	t0, 4(s0)	! block 1
	sw	t0, -80(sp)	! block 1
	li	t0, 0	! block 1
	blt	s2, t0, bge_else.22071
	flw	f0, 0(t3)	! block 2
	lw	t0, 0(t1)	! block 2
	sub	t0, s2, t0	! block 2
	itof	f1, t0	! block 2
	fmul	f1, f0, f1	! block 2
	flw	f0, 0(t2)	! block 2
	fmul	f0, f0, f1	! block 2
	fadd	f0, f0, f15	! block 2
	lw	t0, -60(sp)	! block 2
	fsw	f0, 0(t0)	! block 2
	flw	f0, 4(t2)	! block 2
	fmul	f0, f0, f1	! block 2
	fadd	f0, f0, f14	! block 2
	lw	t0, -60(sp)	! block 2
	fsw	f0, 4(t0)	! block 2
	flw	f0, 8(t2)	! block 2
	fmul	f0, f0, f1	! block 2
	fadd	f0, f0, f13	! block 2
	lw	t0, -60(sp)	! block 2
	fsw	f0, 8(t0)	! block 2
	li	t1, 0	! block 2
	lw	t0, -60(sp)	! block 2
	subi	sp, sp, 88	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, vecunit_sgn.2559	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 88	! block 2
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 2
	fsw	f0, 0(s1)	! block 2
	fsw	f0, 4(s1)	! block 2
	fsw	f0, 8(s1)	! block 2
	lw	t0, -36(sp)	! block 2
	flw	f0, 0(t0)	! block 2
	lw	t0, -52(sp)	! block 2
	fsw	f0, 0(t0)	! block 2
	lw	t0, -36(sp)	! block 2
	flw	f0, 4(t0)	! block 2
	lw	t0, -52(sp)	! block 2
	fsw	f0, 4(t0)	! block 2
	lw	t0, -36(sp)	! block 2
	flw	f0, 8(t0)	! block 2
	lw	t0, -52(sp)	! block 2
	fsw	f0, 8(t0)	! block 2
	li	t0, 0	! block 2
	la	tmp, l.14404
	flw	f0, 0(tmp)	! block 2
	slli	t2, s2, 2	! block 2
	lw	t1, -32(sp)	! block 2
	add	t1, t1, t2	! block 2
	lw	t2, 0(t1)	! block 2
	la	tmp, l.14330
	flw	f1, 0(tmp)	! block 2
	lw	t6, -40(sp)	! block 2
	lw	t1, -60(sp)	! block 2
	subi	sp, sp, 88	! block 2
	sw	ra, 0(sp)	! block 2
	lw	tmp, 0(t6)	! block 2
	jalr	ra, tmp, 0	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 88	! block 2
	slli	t1, s2, 2	! block 2
	lw	t0, -32(sp)	! block 2
	add	t0, t0, t1	! block 2
	lw	t0, 0(t0)	! block 2
	lw	t0, 0(t0)	! block 2
	flw	f0, 0(s1)	! block 2
	fsw	f0, 0(t0)	! block 2
	flw	f0, 4(s1)	! block 2
	fsw	f0, 4(t0)	! block 2
	flw	f0, 8(s1)	! block 2
	fsw	f0, 8(t0)	! block 2
	slli	t1, s2, 2	! block 2
	lw	t0, -32(sp)	! block 2
	add	t0, t0, t1	! block 2
	lw	t0, 0(t0)	! block 2
	lw	t1, 24(t0)	! block 2
	lw	t0, -28(sp)	! block 2
	sw	t0, 0(t1)	! block 2
	slli	t1, s2, 2	! block 2
	lw	t0, -32(sp)	! block 2
	add	t0, t0, t1	! block 2
	lw	s1, 0(t0)	! block 2
	li	t1, 0	! block 2
	lw	t0, 8(s1)	! block 2
	lw	t0, 0(t0)	! block 2
	blt	t0, t1, bge_else.22072
	lw	t0, 12(s1)	! block 4
	lw	t0, 0(t0)	! block 4
	bne	t0, t1, beq_else.22074
	jal	zero, beq_cont.22075
beq_else.22074:
	lw	t0, 24(s1)	! block 7
	lw	t1, 0(t0)	! block 7
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 7
	lw	t0, -80(sp)	! block 7
	fsw	f0, 0(t0)	! block 7
	lw	t0, -80(sp)	! block 7
	fsw	f0, 4(t0)	! block 7
	lw	t0, -80(sp)	! block 7
	fsw	f0, 8(t0)	! block 7
	lw	t2, 28(s1)	! block 7
	lw	t3, 4(s1)	! block 7
	slli	t1, t1, 2	! block 7
	lw	t0, -76(sp)	! block 7
	add	t0, t0, t1	! block 7
	lw	t0, 0(t0)	! block 7
	sw	t0, -84(sp)	! block 7
	lw	t0, 0(t2)	! block 7
	sw	t0, -88(sp)	! block 7
	lw	t0, 0(t3)	! block 7
	sw	t0, -92(sp)	! block 7
	lw	t0, -92(sp)	! block 7
	flw	f0, 0(t0)	! block 7
	lw	t0, -48(sp)	! block 7
	fsw	f0, 0(t0)	! block 7
	lw	t0, -92(sp)	! block 7
	flw	f0, 4(t0)	! block 7
	lw	t0, -48(sp)	! block 7
	fsw	f0, 4(t0)	! block 7
	lw	t0, -92(sp)	! block 7
	flw	f0, 8(t0)	! block 7
	lw	t0, -48(sp)	! block 7
	fsw	f0, 8(t0)	! block 7
	lw	t0, -68(sp)	! block 7
	lw	t0, 0(t0)	! block 7
	subi	t1, t0, 1	! block 7
	lw	t6, -56(sp)	! block 7
	lw	t0, -92(sp)	! block 7
	subi	sp, sp, 96	! block 7
	sw	ra, 0(sp)	! block 7
	lw	tmp, 0(t6)	! block 7
	jalr	ra, tmp, 0	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 96	! block 7
	lw	t0, -84(sp)	! block 7
	lw	t0, 472(t0)	! block 7
	lw	t1, 0(t0)	! block 7
	flw	f0, 0(t1)	! block 7
	lw	t0, -88(sp)	! block 7
	flw	f1, 0(t0)	! block 7
	fmul	f0, f0, f1	! block 7
	flw	f1, 4(t1)	! block 7
	lw	t0, -88(sp)	! block 7
	flw	f2, 4(t0)	! block 7
	fmul	f1, f1, f2	! block 7
	fadd	f0, f0, f1	! block 7
	flw	f1, 8(t1)	! block 7
	lw	t0, -88(sp)	! block 7
	flw	f2, 8(t0)	! block 7
	fmul	f1, f1, f2	! block 7
	fadd	f1, f0, f1	! block 7
	fisneg	t0, f1	! block 7
	li	t1, 0	! block 7
	bne	t0, t1, beq_else.22076
	lw	t0, -84(sp)	! block 8
	lw	t0, 472(t0)	! block 8
	la	tmp, l.15661
	flw	f0, 0(tmp)	! block 8
	finv	f0, f0	! block 8
	fmul	f0, f1, f0	! block 8
	lw	t6, -44(sp)	! block 8
	subi	sp, sp, 96	! block 8
	sw	ra, 0(sp)	! block 8
	lw	tmp, 0(t6)	! block 8
	jalr	ra, tmp, 0	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 96	! block 8
	jal	zero, beq_cont.22077
beq_else.22076:
	lw	t0, -84(sp)	! block 9
	lw	t0, 476(t0)	! block 9
	la	tmp, l.15639
	flw	f0, 0(tmp)	! block 9
	finv	f0, f0	! block 9
	fmul	f0, f1, f0	! block 9
	lw	t6, -44(sp)	! block 9
	subi	sp, sp, 96	! block 9
	sw	ra, 0(sp)	! block 9
	lw	tmp, 0(t6)	! block 9
	jalr	ra, tmp, 0	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 96	! block 9
beq_cont.22077:
	li	t3, 116	! block 10
	lw	t6, -72(sp)	! block 10
	lw	t0, -84(sp)	! block 10
	lw	t1, -88(sp)	! block 10
	lw	t2, -92(sp)	! block 10
	subi	sp, sp, 96	! block 10
	sw	ra, 0(sp)	! block 10
	lw	tmp, 0(t6)	! block 10
	jalr	ra, tmp, 0	! block 10
	lw	ra, 0(sp)	! block 10
	addi	sp, sp, 96	! block 10
	lw	t0, 20(s1)	! block 10
	lw	t1, 0(t0)	! block 10
	lw	t0, -80(sp)	! block 10
	flw	f0, 0(t0)	! block 10
	fsw	f0, 0(t1)	! block 10
	lw	t0, -80(sp)	! block 10
	flw	f0, 4(t0)	! block 10
	fsw	f0, 4(t1)	! block 10
	lw	t0, -80(sp)	! block 10
	flw	f0, 8(t0)	! block 10
	fsw	f0, 8(t1)	! block 10
beq_cont.22075:
	li	t1, 1	! block 11
	lw	t6, -64(sp)	! block 11
	mv	t0, s1	! block 11
	subi	sp, sp, 96	! block 11
	sw	ra, 0(sp)	! block 11
	lw	tmp, 0(t6)	! block 11
	jalr	ra, tmp, 0	! block 11
	lw	ra, 0(sp)	! block 11
	addi	sp, sp, 96	! block 11
	jal	zero, bge_cont.22073
bge_else.22072:
bge_cont.22073:
	subi	t1, s2, 1	! block 12
	lw	t0, -28(sp)	! block 12
	addi	t2, t0, 1	! block 12
	li	t0, 5	! block 12
	blt	t2, t0, bge_else.22078
	subi	t2, t2, 5	! block 13
	jal	zero, bge_cont.22079
bge_else.22078:
bge_cont.22079:
	mv	t6, s0	! block 15
	lw	t0, -32(sp)	! block 15
	fmv	f0, f15	! block 15
	fmv	f1, f14	! block 15
	fmv	f2, f13	! block 15
	flw	f13, -12(sp)	! block 15
	flw	f14, -8(sp)	! block 15
	flw	f15, -4(sp)	! block 15
	lw	s0, -24(sp)	! block 15
	lw	s1, -20(sp)	! block 15
	lw	s2, -16(sp)	! block 15
	lw	tmp, 0(t6)	! block 15
	jalr	zero, tmp, 0	! block 15
bge_else.22071:
	flw	f13, -12(sp)	! block 3
	flw	f14, -8(sp)	! block 3
	flw	f15, -4(sp)	! block 3
	lw	s0, -24(sp)	! block 3
	lw	s1, -20(sp)	! block 3
	lw	s2, -16(sp)	! block 3
	ret
scan_pixel.2941:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
	sw	t5, -16(sp)	! block 1
	sw	t4, -20(sp)	! block 1
	mv	s0, t3	! block 1
	sw	t2, -24(sp)	! block 1
	sw	t1, -28(sp)	! block 1
	mv	s1, t0	! block 1
	sw	t6, -32(sp)	! block 1
	lw	t0, -32(sp)	! block 1
	lw	t0, 28(t0)	! block 1
	sw	t0, -36(sp)	! block 1
	lw	t0, -32(sp)	! block 1
	lw	t0, 24(t0)	! block 1
	sw	t0, -40(sp)	! block 1
	lw	t0, -32(sp)	! block 1
	lw	s2, 20(t0)	! block 1
	lw	t0, -32(sp)	! block 1
	lw	t0, 16(t0)	! block 1
	sw	t0, -44(sp)	! block 1
	lw	t0, -32(sp)	! block 1
	lw	t0, 12(t0)	! block 1
	sw	t0, -48(sp)	! block 1
	lw	t0, -32(sp)	! block 1
	lw	t1, 8(t0)	! block 1
	lw	t0, -32(sp)	! block 1
	lw	t6, 4(t0)	! block 1
	lw	t0, -44(sp)	! block 1
	lw	t0, 0(t0)	! block 1
	blt	s1, t0, bge_else.22080
	lw	s0, -12(sp)	! block 2
	lw	s1, -8(sp)	! block 2
	lw	s2, -4(sp)	! block 2
	ret
bge_else.22080:
	slli	t0, s1, 2	! block 3
	add	t0, s0, t0	! block 3
	lw	t0, 0(t0)	! block 3
	lw	t0, 0(t0)	! block 3
	flw	f0, 0(t0)	! block 3
	fsw	f0, 0(s2)	! block 3
	flw	f0, 4(t0)	! block 3
	fsw	f0, 4(s2)	! block 3
	flw	f0, 8(t0)	! block 3
	fsw	f0, 8(s2)	! block 3
	lw	t0, -44(sp)	! block 3
	lw	t2, 4(t0)	! block 3
	lw	t0, -28(sp)	! block 3
	addi	t0, t0, 1	! block 3
	blt	t0, t2, bge_else.22081
	li	t0, 0	! block 4
	jal	zero, bge_cont.22082
bge_else.22081:
	li	t2, 0	! block 5
	lw	t0, -28(sp)	! block 5
	blt	t2, t0, bge_else.22083
	li	t0, 0	! block 6
	jal	zero, bge_cont.22084
bge_else.22083:
	lw	t0, -44(sp)	! block 7
	lw	t0, 0(t0)	! block 7
	addi	t3, s1, 1	! block 7
	blt	t3, t0, bge_else.22085
	li	t0, 0	! block 8
	jal	zero, bge_cont.22086
bge_else.22085:
	blt	t2, s1, bge_else.22087
	li	t0, 0	! block 10
	jal	zero, bge_cont.22088
bge_else.22087:
	li	t0, 1	! block 11
bge_cont.22088:
bge_cont.22086:
bge_cont.22084:
bge_cont.22082:
	li	t4, 0	! block 15
	bne	t0, t4, beq_else.22089
	slli	t0, s1, 2	! block 16
	add	t0, s0, t0	! block 16
	lw	t0, 0(t0)	! block 16
	sw	t0, -52(sp)	! block 16
	lw	t0, -52(sp)	! block 16
	lw	t0, 8(t0)	! block 16
	lw	t0, 0(t0)	! block 16
	blt	t0, t4, bge_else.22091
	lw	t0, -52(sp)	! block 18
	lw	t0, 12(t0)	! block 18
	lw	t0, 0(t0)	! block 18
	bne	t0, t4, beq_else.22093
	jal	zero, beq_cont.22094
beq_else.22093:
	lw	t0, -52(sp)	! block 21
	mv	t1, t4	! block 21
	subi	sp, sp, 56	! block 21
	sw	ra, 0(sp)	! block 21
	lw	tmp, 0(t6)	! block 21
	jalr	ra, tmp, 0	! block 21
	lw	ra, 0(sp)	! block 21
	addi	sp, sp, 56	! block 21
beq_cont.22094:
	li	t1, 1	! block 22
	lw	t6, -48(sp)	! block 22
	lw	t0, -52(sp)	! block 22
	subi	sp, sp, 56	! block 22
	sw	ra, 0(sp)	! block 22
	lw	tmp, 0(t6)	! block 22
	jalr	ra, tmp, 0	! block 22
	lw	ra, 0(sp)	! block 22
	addi	sp, sp, 56	! block 22
	jal	zero, bge_cont.22092
bge_else.22091:
bge_cont.22092:
	jal	zero, beq_cont.22090
beq_else.22089:
	slli	t0, s1, 2	! block 17
	add	t0, s0, t0	! block 17
	lw	t0, 0(t0)	! block 17
	lw	t2, 8(t0)	! block 17
	lw	t2, 0(t2)	! block 17
	blt	t2, t4, bge_else.22095
	lw	t2, 8(t0)	! block 24
	lw	t3, 0(t2)	! block 24
	slli	t5, s1, 2	! block 24
	lw	t2, -24(sp)	! block 24
	add	t2, t2, t5	! block 24
	lw	t2, 0(t2)	! block 24
	lw	t2, 8(t2)	! block 24
	lw	t2, 0(t2)	! block 24
	bne	t2, t3, beq_else.22097
	slli	t5, s1, 2	! block 26
	lw	t2, -20(sp)	! block 26
	add	t2, t2, t5	! block 26
	lw	t2, 0(t2)	! block 26
	lw	t2, 8(t2)	! block 26
	lw	t2, 0(t2)	! block 26
	bne	t2, t3, beq_else.22099
	subi	t2, s1, 1	! block 28
	slli	t2, t2, 2	! block 28
	add	t2, s0, t2	! block 28
	lw	t2, 0(t2)	! block 28
	lw	t2, 8(t2)	! block 28
	lw	t2, 0(t2)	! block 28
	bne	t2, t3, beq_else.22101
	addi	t2, s1, 1	! block 30
	slli	t2, t2, 2	! block 30
	add	t2, s0, t2	! block 30
	lw	t2, 0(t2)	! block 30
	lw	t2, 8(t2)	! block 30
	lw	t2, 0(t2)	! block 30
	bne	t2, t3, beq_else.22103
	li	t2, 1	! block 32
	jal	zero, beq_cont.22104
beq_else.22103:
	li	t2, 0	! block 33
beq_cont.22104:
	jal	zero, beq_cont.22102
beq_else.22101:
	li	t2, 0	! block 31
beq_cont.22102:
	jal	zero, beq_cont.22100
beq_else.22099:
	li	t2, 0	! block 29
beq_cont.22100:
	jal	zero, beq_cont.22098
beq_else.22097:
	li	t2, 0	! block 27
beq_cont.22098:
	bne	t2, t4, beq_else.22105
	lw	t6, -48(sp)	! block 38
	mv	t1, t4	! block 38
	subi	sp, sp, 56	! block 38
	sw	ra, 0(sp)	! block 38
	lw	tmp, 0(t6)	! block 38
	jalr	ra, tmp, 0	! block 38
	lw	ra, 0(sp)	! block 38
	addi	sp, sp, 56	! block 38
	jal	zero, beq_cont.22106
beq_else.22105:
	lw	t0, 12(t0)	! block 39
	lw	t0, 0(t0)	! block 39
	bne	t0, t4, beq_else.22107
	jal	zero, beq_cont.22108
beq_else.22107:
	mv	t6, t1	! block 41
	mv	t0, s1	! block 41
	lw	t1, -24(sp)	! block 41
	mv	t2, s0	! block 41
	lw	t3, -20(sp)	! block 41
	subi	sp, sp, 56	! block 41
	sw	ra, 0(sp)	! block 41
	lw	tmp, 0(t6)	! block 41
	jalr	ra, tmp, 0	! block 41
	lw	ra, 0(sp)	! block 41
	addi	sp, sp, 56	! block 41
beq_cont.22108:
	li	t5, 1	! block 42
	lw	t6, -40(sp)	! block 42
	mv	t0, s1	! block 42
	lw	t1, -28(sp)	! block 42
	lw	t2, -24(sp)	! block 42
	mv	t3, s0	! block 42
	lw	t4, -20(sp)	! block 42
	subi	sp, sp, 56	! block 42
	sw	ra, 0(sp)	! block 42
	lw	tmp, 0(t6)	! block 42
	jalr	ra, tmp, 0	! block 42
	lw	ra, 0(sp)	! block 42
	addi	sp, sp, 56	! block 42
beq_cont.22106:
	jal	zero, bge_cont.22096
bge_else.22095:
bge_cont.22096:
beq_cont.22090:
	li	t1, 3	! block 45
	lw	t0, -16(sp)	! block 45
	bne	t0, t1, beq_else.22109
	flw	f0, 0(s2)	! block 46
	ftoi	t0, f0	! block 46
	li	t1, 255	! block 46
	blt	t1, t0, bge_else.22111
	li	t1, 0	! block 48
	blt	t0, t1, bge_else.22113
	jal	zero, bge_cont.22114
bge_else.22113:
	li	t0, 0	! block 51
bge_cont.22114:
	jal	zero, bge_cont.22112
bge_else.22111:
	li	t0, 255	! block 49
bge_cont.22112:
	subi	sp, sp, 56	! block 53
	sw	ra, 0(sp)	! block 53
	jal	ra, print_int.2506	! block 53
	lw	ra, 0(sp)	! block 53
	addi	sp, sp, 56	! block 53
	li	t0, 32	! block 53
	print_char	t0	! block 53
	flw	f0, 4(s2)	! block 53
	ftoi	t0, f0	! block 53
	li	t1, 255	! block 53
	blt	t1, t0, bge_else.22115
	li	t1, 0	! block 54
	blt	t0, t1, bge_else.22117
	jal	zero, bge_cont.22118
bge_else.22117:
	li	t0, 0	! block 57
bge_cont.22118:
	jal	zero, bge_cont.22116
bge_else.22115:
	li	t0, 255	! block 55
bge_cont.22116:
	subi	sp, sp, 56	! block 59
	sw	ra, 0(sp)	! block 59
	jal	ra, print_int.2506	! block 59
	lw	ra, 0(sp)	! block 59
	addi	sp, sp, 56	! block 59
	li	t0, 32	! block 59
	print_char	t0	! block 59
	flw	f0, 8(s2)	! block 59
	ftoi	t0, f0	! block 59
	li	t1, 255	! block 59
	blt	t1, t0, bge_else.22119
	li	t1, 0	! block 60
	blt	t0, t1, bge_else.22121
	jal	zero, bge_cont.22122
bge_else.22121:
	li	t0, 0	! block 63
bge_cont.22122:
	jal	zero, bge_cont.22120
bge_else.22119:
	li	t0, 255	! block 61
bge_cont.22120:
	subi	sp, sp, 56	! block 65
	sw	ra, 0(sp)	! block 65
	jal	ra, print_int.2506	! block 65
	lw	ra, 0(sp)	! block 65
	addi	sp, sp, 56	! block 65
	li	t0, 10	! block 65
	print_char	t0	! block 65
	jal	zero, beq_cont.22110
beq_else.22109:
	flw	f0, 0(s2)	! block 47
	ftoi	t0, f0	! block 47
	li	t1, 255	! block 47
	blt	t1, t0, bge_else.22123
	li	t1, 0	! block 66
	blt	t0, t1, bge_else.22125
	jal	zero, bge_cont.22126
bge_else.22125:
	li	t0, 0	! block 69
bge_cont.22126:
	jal	zero, bge_cont.22124
bge_else.22123:
	li	t0, 255	! block 67
bge_cont.22124:
	print_char	t0	! block 71
	flw	f0, 4(s2)	! block 71
	ftoi	t0, f0	! block 71
	li	t1, 255	! block 71
	blt	t1, t0, bge_else.22127
	li	t1, 0	! block 72
	blt	t0, t1, bge_else.22129
	jal	zero, bge_cont.22130
bge_else.22129:
	li	t0, 0	! block 75
bge_cont.22130:
	jal	zero, bge_cont.22128
bge_else.22127:
	li	t0, 255	! block 73
bge_cont.22128:
	print_char	t0	! block 77
	flw	f0, 8(s2)	! block 77
	ftoi	t0, f0	! block 77
	li	t1, 255	! block 77
	blt	t1, t0, bge_else.22131
	li	t1, 0	! block 78
	blt	t0, t1, bge_else.22133
	jal	zero, bge_cont.22134
bge_else.22133:
	li	t0, 0	! block 81
bge_cont.22134:
	jal	zero, bge_cont.22132
bge_else.22131:
	li	t0, 255	! block 79
bge_cont.22132:
	print_char	t0	! block 83
beq_cont.22110:
	addi	s1, s1, 1	! block 84
	lw	t0, -44(sp)	! block 84
	lw	t0, 0(t0)	! block 84
	blt	s1, t0, bge_else.22135
	lw	s0, -12(sp)	! block 85
	lw	s1, -8(sp)	! block 85
	lw	s2, -4(sp)	! block 85
	ret
bge_else.22135:
	slli	t0, s1, 2	! block 86
	add	t0, s0, t0	! block 86
	lw	t0, 0(t0)	! block 86
	lw	t0, 0(t0)	! block 86
	flw	f0, 0(t0)	! block 86
	fsw	f0, 0(s2)	! block 86
	flw	f0, 4(t0)	! block 86
	fsw	f0, 4(s2)	! block 86
	flw	f0, 8(t0)	! block 86
	fsw	f0, 8(s2)	! block 86
	lw	t0, -44(sp)	! block 86
	lw	t1, 4(t0)	! block 86
	lw	t0, -28(sp)	! block 86
	addi	t0, t0, 1	! block 86
	blt	t0, t1, bge_else.22136
	li	t0, 0	! block 87
	jal	zero, bge_cont.22137
bge_else.22136:
	li	t1, 0	! block 88
	lw	t0, -28(sp)	! block 88
	blt	t1, t0, bge_else.22138
	li	t0, 0	! block 89
	jal	zero, bge_cont.22139
bge_else.22138:
	lw	t0, -44(sp)	! block 90
	lw	t0, 0(t0)	! block 90
	addi	t2, s1, 1	! block 90
	blt	t2, t0, bge_else.22140
	li	t0, 0	! block 91
	jal	zero, bge_cont.22141
bge_else.22140:
	blt	t1, s1, bge_else.22142
	li	t0, 0	! block 93
	jal	zero, bge_cont.22143
bge_else.22142:
	li	t0, 1	! block 94
bge_cont.22143:
bge_cont.22141:
bge_cont.22139:
bge_cont.22137:
	li	t5, 0	! block 98
	bne	t0, t5, beq_else.22144
	slli	t0, s1, 2	! block 99
	add	t0, s0, t0	! block 99
	lw	t0, 0(t0)	! block 99
	lw	t6, -48(sp)	! block 99
	mv	t1, t5	! block 99
	subi	sp, sp, 56	! block 99
	sw	ra, 0(sp)	! block 99
	lw	tmp, 0(t6)	! block 99
	jalr	ra, tmp, 0	! block 99
	lw	ra, 0(sp)	! block 99
	addi	sp, sp, 56	! block 99
	jal	zero, beq_cont.22145
beq_else.22144:
	lw	t6, -40(sp)	! block 100
	mv	t0, s1	! block 100
	lw	t1, -28(sp)	! block 100
	lw	t2, -24(sp)	! block 100
	mv	t3, s0	! block 100
	lw	t4, -20(sp)	! block 100
	subi	sp, sp, 56	! block 100
	sw	ra, 0(sp)	! block 100
	lw	tmp, 0(t6)	! block 100
	jalr	ra, tmp, 0	! block 100
	lw	ra, 0(sp)	! block 100
	addi	sp, sp, 56	! block 100
beq_cont.22145:
	lw	t6, -36(sp)	! block 101
	lw	t0, -16(sp)	! block 101
	subi	sp, sp, 56	! block 101
	sw	ra, 0(sp)	! block 101
	lw	tmp, 0(t6)	! block 101
	jalr	ra, tmp, 0	! block 101
	lw	ra, 0(sp)	! block 101
	addi	sp, sp, 56	! block 101
	addi	t0, s1, 1	! block 101
	lw	t6, -32(sp)	! block 101
	lw	t1, -28(sp)	! block 101
	lw	t2, -24(sp)	! block 101
	mv	t3, s0	! block 101
	lw	t4, -20(sp)	! block 101
	lw	t5, -16(sp)	! block 101
	lw	s0, -12(sp)	! block 101
	lw	s1, -8(sp)	! block 101
	lw	s2, -4(sp)	! block 101
	lw	tmp, 0(t6)	! block 101
	jalr	zero, tmp, 0	! block 101
scan_line.2948:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
	sw	t5, -16(sp)	! block 1
	sw	t4, -20(sp)	! block 1
	sw	t3, -24(sp)	! block 1
	sw	t2, -28(sp)	! block 1
	sw	t1, -32(sp)	! block 1
	mv	s1, t0	! block 1
	mv	s0, t6	! block 1
	lw	t0, 44(s0)	! block 1
	sw	t0, -36(sp)	! block 1
	lw	t0, 40(s0)	! block 1
	sw	t0, -40(sp)	! block 1
	lw	t0, 36(s0)	! block 1
	sw	t0, -44(sp)	! block 1
	lw	t0, 32(s0)	! block 1
	sw	t0, -48(sp)	! block 1
	lw	t0, 28(s0)	! block 1
	sw	t0, -52(sp)	! block 1
	lw	t0, 24(s0)	! block 1
	sw	t0, -56(sp)	! block 1
	lw	t0, 20(s0)	! block 1
	sw	t0, -60(sp)	! block 1
	lw	t0, 16(s0)	! block 1
	sw	t0, -64(sp)	! block 1
	lw	s2, 12(s0)	! block 1
	lw	t0, 8(s0)	! block 1
	sw	t0, -68(sp)	! block 1
	lw	t0, 4(s0)	! block 1
	sw	t0, -72(sp)	! block 1
	lw	t0, 4(s2)	! block 1
	blt	s1, t0, bge_else.22146
	lw	s0, -12(sp)	! block 2
	lw	s1, -8(sp)	! block 2
	lw	s2, -4(sp)	! block 2
	ret
bge_else.22146:
	subi	t0, t0, 1	! block 3
	blt	s1, t0, bge_else.22147
	jal	zero, bge_cont.22148
bge_else.22147:
	addi	t1, s1, 1	! block 5
	lw	t0, -56(sp)	! block 5
	flw	f0, 0(t0)	! block 5
	lw	t0, -68(sp)	! block 5
	lw	t0, 4(t0)	! block 5
	sub	t0, t1, t0	! block 5
	itof	f1, t0	! block 5
	fmul	f2, f0, f1	! block 5
	lw	t0, -48(sp)	! block 5
	flw	f0, 0(t0)	! block 5
	fmul	f0, f0, f2	! block 5
	lw	t0, -44(sp)	! block 5
	flw	f1, 0(t0)	! block 5
	fadd	f0, f0, f1	! block 5
	lw	t0, -48(sp)	! block 5
	flw	f1, 4(t0)	! block 5
	fmul	f1, f1, f2	! block 5
	lw	t0, -44(sp)	! block 5
	flw	f3, 4(t0)	! block 5
	fadd	f1, f1, f3	! block 5
	lw	t0, -48(sp)	! block 5
	flw	f3, 8(t0)	! block 5
	fmul	f2, f3, f2	! block 5
	lw	t0, -44(sp)	! block 5
	flw	f3, 8(t0)	! block 5
	fadd	f2, f2, f3	! block 5
	lw	t0, 0(s2)	! block 5
	subi	t1, t0, 1	! block 5
	lw	t6, -64(sp)	! block 5
	lw	t0, -24(sp)	! block 5
	lw	t2, -20(sp)	! block 5
	subi	sp, sp, 80	! block 5
	sw	ra, 0(sp)	! block 5
	lw	tmp, 0(t6)	! block 5
	jalr	ra, tmp, 0	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 80	! block 5
bge_cont.22148:
	li	t0, 0	! block 6
	lw	t1, 0(s2)	! block 6
	blt	t0, t1, bge_else.22149
	jal	zero, bge_cont.22150
bge_else.22149:
	lw	t1, -28(sp)	! block 8
	lw	t1, 0(t1)	! block 8
	lw	t2, 0(t1)	! block 8
	flw	f0, 0(t2)	! block 8
	lw	t1, -60(sp)	! block 8
	fsw	f0, 0(t1)	! block 8
	flw	f0, 4(t2)	! block 8
	lw	t1, -60(sp)	! block 8
	fsw	f0, 4(t1)	! block 8
	flw	f0, 8(t2)	! block 8
	lw	t1, -60(sp)	! block 8
	fsw	f0, 8(t1)	! block 8
	li	t1, 1	! block 8
	lw	t2, 4(s2)	! block 8
	addi	t3, s1, 1	! block 8
	blt	t3, t2, bge_else.22151
	li	t1, 0	! block 9
	jal	zero, bge_cont.22152
bge_else.22151:
	li	t2, 0	! block 10
	blt	t2, s1, bge_else.22153
	li	t1, 0	! block 11
	jal	zero, bge_cont.22154
bge_else.22153:
	lw	t2, 0(s2)	! block 12
	blt	t1, t2, bge_else.22155
	li	t1, 0	! block 13
	jal	zero, bge_cont.22156
bge_else.22155:
	li	t1, 0	! block 14
bge_cont.22156:
bge_cont.22154:
bge_cont.22152:
	li	t5, 0	! block 17
	bne	t1, t5, beq_else.22157
	lw	t0, -28(sp)	! block 18
	lw	t0, 0(t0)	! block 18
	lw	t6, -72(sp)	! block 18
	mv	t1, t5	! block 18
	subi	sp, sp, 80	! block 18
	sw	ra, 0(sp)	! block 18
	lw	tmp, 0(t6)	! block 18
	jalr	ra, tmp, 0	! block 18
	lw	ra, 0(sp)	! block 18
	addi	sp, sp, 80	! block 18
	jal	zero, beq_cont.22158
beq_else.22157:
	lw	t6, -40(sp)	! block 19
	mv	t1, s1	! block 19
	lw	t2, -32(sp)	! block 19
	lw	t3, -28(sp)	! block 19
	lw	t4, -24(sp)	! block 19
	subi	sp, sp, 80	! block 19
	sw	ra, 0(sp)	! block 19
	lw	tmp, 0(t6)	! block 19
	jalr	ra, tmp, 0	! block 19
	lw	ra, 0(sp)	! block 19
	addi	sp, sp, 80	! block 19
beq_cont.22158:
	lw	t6, -36(sp)	! block 20
	lw	t0, -16(sp)	! block 20
	subi	sp, sp, 80	! block 20
	sw	ra, 0(sp)	! block 20
	lw	tmp, 0(t6)	! block 20
	jalr	ra, tmp, 0	! block 20
	lw	ra, 0(sp)	! block 20
	addi	sp, sp, 80	! block 20
	li	t0, 1	! block 20
	lw	t6, -52(sp)	! block 20
	mv	t1, s1	! block 20
	lw	t2, -32(sp)	! block 20
	lw	t3, -28(sp)	! block 20
	lw	t4, -24(sp)	! block 20
	lw	t5, -16(sp)	! block 20
	subi	sp, sp, 80	! block 20
	sw	ra, 0(sp)	! block 20
	lw	tmp, 0(t6)	! block 20
	jalr	ra, tmp, 0	! block 20
	lw	ra, 0(sp)	! block 20
	addi	sp, sp, 80	! block 20
bge_cont.22150:
	addi	s1, s1, 1	! block 21
	lw	t0, -20(sp)	! block 21
	addi	t1, t0, 2	! block 21
	li	t0, 5	! block 21
	blt	t1, t0, bge_else.22159
	subi	t0, t1, 5	! block 22
	sw	t0, -76(sp)	! block 22
	jal	zero, bge_cont.22160
bge_else.22159:
	sw	t1, -76(sp)	! block 23
bge_cont.22160:
	lw	t0, 4(s2)	! block 24
	blt	s1, t0, bge_else.22161
	lw	s0, -12(sp)	! block 25
	lw	s1, -8(sp)	! block 25
	lw	s2, -4(sp)	! block 25
	ret
bge_else.22161:
	subi	t0, t0, 1	! block 26
	blt	s1, t0, bge_else.22162
	jal	zero, bge_cont.22163
bge_else.22162:
	addi	t1, s1, 1	! block 28
	lw	t0, -56(sp)	! block 28
	flw	f0, 0(t0)	! block 28
	lw	t0, -68(sp)	! block 28
	lw	t0, 4(t0)	! block 28
	sub	t0, t1, t0	! block 28
	itof	f1, t0	! block 28
	fmul	f2, f0, f1	! block 28
	lw	t0, -48(sp)	! block 28
	flw	f0, 0(t0)	! block 28
	fmul	f0, f0, f2	! block 28
	lw	t0, -44(sp)	! block 28
	flw	f1, 0(t0)	! block 28
	fadd	f0, f0, f1	! block 28
	lw	t0, -48(sp)	! block 28
	flw	f1, 4(t0)	! block 28
	fmul	f1, f1, f2	! block 28
	lw	t0, -44(sp)	! block 28
	flw	f3, 4(t0)	! block 28
	fadd	f1, f1, f3	! block 28
	lw	t0, -48(sp)	! block 28
	flw	f3, 8(t0)	! block 28
	fmul	f2, f3, f2	! block 28
	lw	t0, -44(sp)	! block 28
	flw	f3, 8(t0)	! block 28
	fadd	f2, f2, f3	! block 28
	lw	t0, 0(s2)	! block 28
	subi	t1, t0, 1	! block 28
	lw	t6, -64(sp)	! block 28
	lw	t0, -32(sp)	! block 28
	lw	t2, -76(sp)	! block 28
	subi	sp, sp, 80	! block 28
	sw	ra, 0(sp)	! block 28
	lw	tmp, 0(t6)	! block 28
	jalr	ra, tmp, 0	! block 28
	lw	ra, 0(sp)	! block 28
	addi	sp, sp, 80	! block 28
bge_cont.22163:
	li	t0, 0	! block 29
	lw	t6, -52(sp)	! block 29
	mv	t1, s1	! block 29
	lw	t2, -28(sp)	! block 29
	lw	t3, -24(sp)	! block 29
	lw	t4, -32(sp)	! block 29
	lw	t5, -16(sp)	! block 29
	subi	sp, sp, 80	! block 29
	sw	ra, 0(sp)	! block 29
	lw	tmp, 0(t6)	! block 29
	jalr	ra, tmp, 0	! block 29
	lw	ra, 0(sp)	! block 29
	addi	sp, sp, 80	! block 29
	addi	t0, s1, 1	! block 29
	lw	t1, -76(sp)	! block 29
	addi	t4, t1, 2	! block 29
	li	t1, 5	! block 29
	blt	t4, t1, bge_else.22164
	subi	t4, t4, 5	! block 30
	jal	zero, bge_cont.22165
bge_else.22164:
bge_cont.22165:
	mv	t6, s0	! block 32
	lw	t1, -24(sp)	! block 32
	lw	t2, -32(sp)	! block 32
	lw	t3, -28(sp)	! block 32
	lw	t5, -16(sp)	! block 32
	lw	s0, -12(sp)	! block 32
	lw	s1, -8(sp)	! block 32
	lw	s2, -4(sp)	! block 32
	lw	tmp, 0(t6)	! block 32
	jalr	zero, tmp, 0	! block 32
init_line_elements.2959:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
	sw	t1, -16(sp)	! block 1
	sw	t0, -20(sp)	! block 1
	li	t1, 0	! block 1
	lw	t0, -16(sp)	! block 1
	blt	t0, t1, bge_else.22166
	li	t0, 3	! block 2
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 2
	subi	sp, sp, 24	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, min_caml_create_float_array	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 24	! block 2
	sw	t0, -24(sp)	! block 2
	li	t0, 3	! block 2
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 2
	subi	sp, sp, 32	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, min_caml_create_float_array	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 32	! block 2
	mv	t1, t0	! block 2
	li	t0, 5	! block 2
	subi	sp, sp, 32	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, min_caml_create_array	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 32	! block 2
	mv	s1, t0	! block 2
	li	t0, 3	! block 2
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 2
	subi	sp, sp, 32	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, min_caml_create_float_array	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 32	! block 2
	sw	t0, 4(s1)	! block 2
	li	t0, 3	! block 2
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 2
	subi	sp, sp, 32	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, min_caml_create_float_array	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 32	! block 2
	sw	t0, 8(s1)	! block 2
	li	t0, 3	! block 2
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 2
	subi	sp, sp, 32	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, min_caml_create_float_array	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 32	! block 2
	sw	t0, 12(s1)	! block 2
	li	t0, 3	! block 2
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 2
	subi	sp, sp, 32	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, min_caml_create_float_array	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 32	! block 2
	sw	t0, 16(s1)	! block 2
	li	t0, 5	! block 2
	li	t1, 0	! block 2
	subi	sp, sp, 32	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, min_caml_create_array	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 32	! block 2
	sw	t0, -28(sp)	! block 2
	li	t0, 5	! block 2
	li	t1, 0	! block 2
	subi	sp, sp, 32	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, min_caml_create_array	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 32	! block 2
	sw	t0, -32(sp)	! block 2
	li	t0, 3	! block 2
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 2
	subi	sp, sp, 40	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, min_caml_create_float_array	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 40	! block 2
	mv	t1, t0	! block 2
	li	t0, 5	! block 2
	subi	sp, sp, 40	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, min_caml_create_array	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 40	! block 2
	mv	s0, t0	! block 2
	li	t0, 3	! block 2
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 2
	subi	sp, sp, 40	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, min_caml_create_float_array	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 40	! block 2
	sw	t0, 4(s0)	! block 2
	li	t0, 3	! block 2
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 2
	subi	sp, sp, 40	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, min_caml_create_float_array	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 40	! block 2
	sw	t0, 8(s0)	! block 2
	li	t0, 3	! block 2
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 2
	subi	sp, sp, 40	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, min_caml_create_float_array	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 40	! block 2
	sw	t0, 12(s0)	! block 2
	li	t0, 3	! block 2
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 2
	subi	sp, sp, 40	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, min_caml_create_float_array	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 40	! block 2
	sw	t0, 16(s0)	! block 2
	li	t0, 3	! block 2
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 2
	subi	sp, sp, 40	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, min_caml_create_float_array	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 40	! block 2
	mv	t1, t0	! block 2
	li	t0, 5	! block 2
	subi	sp, sp, 40	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, min_caml_create_array	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 40	! block 2
	mv	s2, t0	! block 2
	li	t0, 3	! block 2
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 2
	subi	sp, sp, 40	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, min_caml_create_float_array	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 40	! block 2
	sw	t0, 4(s2)	! block 2
	li	t0, 3	! block 2
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 2
	subi	sp, sp, 40	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, min_caml_create_float_array	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 40	! block 2
	sw	t0, 8(s2)	! block 2
	li	t0, 3	! block 2
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 2
	subi	sp, sp, 40	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, min_caml_create_float_array	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 40	! block 2
	sw	t0, 12(s2)	! block 2
	li	t0, 3	! block 2
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 2
	subi	sp, sp, 40	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, min_caml_create_float_array	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 40	! block 2
	sw	t0, 16(s2)	! block 2
	li	t0, 1	! block 2
	li	t1, 0	! block 2
	subi	sp, sp, 40	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, min_caml_create_array	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 40	! block 2
	sw	t0, -36(sp)	! block 2
	li	t0, 3	! block 2
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 2
	subi	sp, sp, 40	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, min_caml_create_float_array	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 40	! block 2
	mv	t1, t0	! block 2
	li	t0, 5	! block 2
	subi	sp, sp, 40	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, min_caml_create_array	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 40	! block 2
	sw	t0, -40(sp)	! block 2
	li	t0, 3	! block 2
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 2
	subi	sp, sp, 48	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, min_caml_create_float_array	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 48	! block 2
	lw	t1, -40(sp)	! block 2
	sw	t0, 4(t1)	! block 2
	li	t0, 3	! block 2
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 2
	subi	sp, sp, 48	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, min_caml_create_float_array	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 48	! block 2
	lw	t1, -40(sp)	! block 2
	sw	t0, 8(t1)	! block 2
	li	t0, 3	! block 2
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 2
	subi	sp, sp, 48	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, min_caml_create_float_array	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 48	! block 2
	lw	t1, -40(sp)	! block 2
	sw	t0, 12(t1)	! block 2
	li	t0, 3	! block 2
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 2
	subi	sp, sp, 48	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, min_caml_create_float_array	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 48	! block 2
	lw	t1, -40(sp)	! block 2
	sw	t0, 16(t1)	! block 2
	mv	t0, hp	! block 2
	addi	hp, hp, 32	! block 2
	lw	t1, -40(sp)	! block 2
	sw	t1, 28(t0)	! block 2
	lw	t1, -36(sp)	! block 2
	sw	t1, 24(t0)	! block 2
	sw	s2, 20(t0)	! block 2
	sw	s0, 16(t0)	! block 2
	lw	t1, -32(sp)	! block 2
	sw	t1, 12(t0)	! block 2
	lw	t1, -28(sp)	! block 2
	sw	t1, 8(t0)	! block 2
	sw	s1, 4(t0)	! block 2
	lw	t1, -24(sp)	! block 2
	sw	t1, 0(t0)	! block 2
	lw	t1, -16(sp)	! block 2
	slli	t2, t1, 2	! block 2
	lw	t1, -20(sp)	! block 2
	add	t1, t1, t2	! block 2
	sw	t0, 0(t1)	! block 2
	lw	t0, -16(sp)	! block 2
	subi	t0, t0, 1	! block 2
	sw	t0, -44(sp)	! block 2
	li	t1, 0	! block 2
	lw	t0, -44(sp)	! block 2
	blt	t0, t1, bge_else.22167
	li	t0, 3	! block 4
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 4
	subi	sp, sp, 48	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, min_caml_create_float_array	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 48	! block 4
	sw	t0, -48(sp)	! block 4
	li	t0, 3	! block 4
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 4
	subi	sp, sp, 56	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, min_caml_create_float_array	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 56	! block 4
	mv	t1, t0	! block 4
	li	t0, 5	! block 4
	subi	sp, sp, 56	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, min_caml_create_array	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 56	! block 4
	mv	s1, t0	! block 4
	li	t0, 3	! block 4
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 4
	subi	sp, sp, 56	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, min_caml_create_float_array	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 56	! block 4
	sw	t0, 4(s1)	! block 4
	li	t0, 3	! block 4
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 4
	subi	sp, sp, 56	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, min_caml_create_float_array	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 56	! block 4
	sw	t0, 8(s1)	! block 4
	li	t0, 3	! block 4
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 4
	subi	sp, sp, 56	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, min_caml_create_float_array	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 56	! block 4
	sw	t0, 12(s1)	! block 4
	li	t0, 3	! block 4
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 4
	subi	sp, sp, 56	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, min_caml_create_float_array	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 56	! block 4
	sw	t0, 16(s1)	! block 4
	li	t0, 5	! block 4
	li	t1, 0	! block 4
	subi	sp, sp, 56	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, min_caml_create_array	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 56	! block 4
	sw	t0, -52(sp)	! block 4
	li	t0, 5	! block 4
	li	t1, 0	! block 4
	subi	sp, sp, 56	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, min_caml_create_array	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 56	! block 4
	sw	t0, -56(sp)	! block 4
	li	t0, 3	! block 4
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 4
	subi	sp, sp, 64	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, min_caml_create_float_array	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 64	! block 4
	mv	t1, t0	! block 4
	li	t0, 5	! block 4
	subi	sp, sp, 64	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, min_caml_create_array	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 64	! block 4
	mv	s0, t0	! block 4
	li	t0, 3	! block 4
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 4
	subi	sp, sp, 64	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, min_caml_create_float_array	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 64	! block 4
	sw	t0, 4(s0)	! block 4
	li	t0, 3	! block 4
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 4
	subi	sp, sp, 64	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, min_caml_create_float_array	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 64	! block 4
	sw	t0, 8(s0)	! block 4
	li	t0, 3	! block 4
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 4
	subi	sp, sp, 64	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, min_caml_create_float_array	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 64	! block 4
	sw	t0, 12(s0)	! block 4
	li	t0, 3	! block 4
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 4
	subi	sp, sp, 64	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, min_caml_create_float_array	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 64	! block 4
	sw	t0, 16(s0)	! block 4
	li	t0, 3	! block 4
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 4
	subi	sp, sp, 64	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, min_caml_create_float_array	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 64	! block 4
	mv	t1, t0	! block 4
	li	t0, 5	! block 4
	subi	sp, sp, 64	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, min_caml_create_array	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 64	! block 4
	mv	s2, t0	! block 4
	li	t0, 3	! block 4
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 4
	subi	sp, sp, 64	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, min_caml_create_float_array	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 64	! block 4
	sw	t0, 4(s2)	! block 4
	li	t0, 3	! block 4
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 4
	subi	sp, sp, 64	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, min_caml_create_float_array	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 64	! block 4
	sw	t0, 8(s2)	! block 4
	li	t0, 3	! block 4
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 4
	subi	sp, sp, 64	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, min_caml_create_float_array	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 64	! block 4
	sw	t0, 12(s2)	! block 4
	li	t0, 3	! block 4
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 4
	subi	sp, sp, 64	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, min_caml_create_float_array	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 64	! block 4
	sw	t0, 16(s2)	! block 4
	li	t0, 1	! block 4
	li	t1, 0	! block 4
	subi	sp, sp, 64	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, min_caml_create_array	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 64	! block 4
	sw	t0, -60(sp)	! block 4
	li	t0, 3	! block 4
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 4
	subi	sp, sp, 64	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, min_caml_create_float_array	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 64	! block 4
	mv	t1, t0	! block 4
	li	t0, 5	! block 4
	subi	sp, sp, 64	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, min_caml_create_array	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 64	! block 4
	sw	t0, -64(sp)	! block 4
	li	t0, 3	! block 4
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 4
	subi	sp, sp, 72	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, min_caml_create_float_array	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 72	! block 4
	lw	t1, -64(sp)	! block 4
	sw	t0, 4(t1)	! block 4
	li	t0, 3	! block 4
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 4
	subi	sp, sp, 72	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, min_caml_create_float_array	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 72	! block 4
	lw	t1, -64(sp)	! block 4
	sw	t0, 8(t1)	! block 4
	li	t0, 3	! block 4
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 4
	subi	sp, sp, 72	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, min_caml_create_float_array	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 72	! block 4
	lw	t1, -64(sp)	! block 4
	sw	t0, 12(t1)	! block 4
	li	t0, 3	! block 4
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 4
	subi	sp, sp, 72	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, min_caml_create_float_array	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 72	! block 4
	lw	t1, -64(sp)	! block 4
	sw	t0, 16(t1)	! block 4
	mv	t0, hp	! block 4
	addi	hp, hp, 32	! block 4
	lw	t1, -64(sp)	! block 4
	sw	t1, 28(t0)	! block 4
	lw	t1, -60(sp)	! block 4
	sw	t1, 24(t0)	! block 4
	sw	s2, 20(t0)	! block 4
	sw	s0, 16(t0)	! block 4
	lw	t1, -56(sp)	! block 4
	sw	t1, 12(t0)	! block 4
	lw	t1, -52(sp)	! block 4
	sw	t1, 8(t0)	! block 4
	sw	s1, 4(t0)	! block 4
	lw	t1, -48(sp)	! block 4
	sw	t1, 0(t0)	! block 4
	lw	t1, -44(sp)	! block 4
	slli	t2, t1, 2	! block 4
	lw	t1, -20(sp)	! block 4
	add	t1, t1, t2	! block 4
	sw	t0, 0(t1)	! block 4
	lw	t0, -44(sp)	! block 4
	subi	t1, t0, 1	! block 4
	lw	t0, -20(sp)	! block 4
	lw	s0, -12(sp)	! block 4
	lw	s1, -8(sp)	! block 4
	lw	s2, -4(sp)	! block 4
	jal	zero, init_line_elements.2959	! block 4
bge_else.22167:
	lw	t0, -20(sp)	! block 5
	lw	s0, -12(sp)	! block 5
	lw	s1, -8(sp)	! block 5
	lw	s2, -4(sp)	! block 5
	ret
bge_else.22166:
	lw	t0, -20(sp)	! block 3
	lw	s0, -12(sp)	! block 3
	lw	s1, -8(sp)	! block 3
	lw	s2, -4(sp)	! block 3
	ret
calc_dirvec.2969:
	fsw	f15, -4(sp)	! block 1
	fsw	f14, -8(sp)	! block 1
	fsw	f13, -12(sp)	! block 1
	fsw	f12, -16(sp)	! block 1
	fsw	f11, -20(sp)	! block 1
	fsw	f10, -24(sp)	! block 1
	fsw	f9, -28(sp)	! block 1
	sw	s2, -32(sp)	! block 1
	sw	s1, -36(sp)	! block 1
	sw	s0, -40(sp)	! block 1
	fmv	f9, f3	! block 1
	fmv	f10, f2	! block 1
	mv	s0, t2	! block 1
	sw	t1, -44(sp)	! block 1
	mv	s1, t0	! block 1
	mv	s2, t6	! block 1
	flw	f14, 8(s2)	! block 1
	lw	t1, 4(s2)	! block 1
	li	t0, 5	! block 1
	blt	s1, t0, bge_else.22168
	fsqr	f2, f0	! block 2
	fsqr	f3, f1	! block 2
	fadd	f2, f2, f3	! block 2
	la	tmp, l.14404
	flw	f3, 0(tmp)	! block 2
	fadd	f2, f2, f3	! block 2
	fsqrt	f2, f2	! block 2
	finv	f3, f2	! block 2
	fmul	f3, f0, f3	! block 2
	finv	f0, f2	! block 2
	fmul	f4, f1, f0	! block 2
	la	tmp, l.14404
	flw	f0, 0(tmp)	! block 2
	finv	f1, f2	! block 2
	fmul	f5, f0, f1	! block 2
	lw	t0, -44(sp)	! block 2
	slli	t0, t0, 2	! block 2
	add	t0, t1, t0	! block 2
	lw	t1, 0(t0)	! block 2
	slli	t0, s0, 2	! block 2
	add	t0, t1, t0	! block 2
	lw	t0, 0(t0)	! block 2
	lw	t0, 0(t0)	! block 2
	fsw	f3, 0(t0)	! block 2
	fsw	f4, 4(t0)	! block 2
	fsw	f5, 8(t0)	! block 2
	addi	t0, s0, 40	! block 2
	slli	t0, t0, 2	! block 2
	add	t0, t1, t0	! block 2
	lw	t0, 0(t0)	! block 2
	lw	t0, 0(t0)	! block 2
	fneg	f0, f4	! block 2
	fsw	f3, 0(t0)	! block 2
	fsw	f5, 4(t0)	! block 2
	fsw	f0, 8(t0)	! block 2
	addi	t0, s0, 80	! block 2
	slli	t0, t0, 2	! block 2
	add	t0, t1, t0	! block 2
	lw	t0, 0(t0)	! block 2
	lw	t0, 0(t0)	! block 2
	fneg	f0, f3	! block 2
	fneg	f1, f4	! block 2
	fsw	f5, 0(t0)	! block 2
	fsw	f0, 4(t0)	! block 2
	fsw	f1, 8(t0)	! block 2
	addi	t0, s0, 1	! block 2
	slli	t0, t0, 2	! block 2
	add	t0, t1, t0	! block 2
	lw	t0, 0(t0)	! block 2
	lw	t0, 0(t0)	! block 2
	fneg	f0, f3	! block 2
	fneg	f1, f4	! block 2
	fneg	f2, f5	! block 2
	fsw	f0, 0(t0)	! block 2
	fsw	f1, 4(t0)	! block 2
	fsw	f2, 8(t0)	! block 2
	addi	t0, s0, 41	! block 2
	slli	t0, t0, 2	! block 2
	add	t0, t1, t0	! block 2
	lw	t0, 0(t0)	! block 2
	lw	t0, 0(t0)	! block 2
	fneg	f0, f3	! block 2
	fneg	f1, f5	! block 2
	fsw	f0, 0(t0)	! block 2
	fsw	f1, 4(t0)	! block 2
	fsw	f4, 8(t0)	! block 2
	addi	t0, s0, 81	! block 2
	slli	t0, t0, 2	! block 2
	add	t0, t1, t0	! block 2
	lw	t0, 0(t0)	! block 2
	lw	t0, 0(t0)	! block 2
	fneg	f0, f5	! block 2
	fsw	f0, 0(t0)	! block 2
	fsw	f3, 4(t0)	! block 2
	fsw	f4, 8(t0)	! block 2
	flw	f9, -28(sp)	! block 2
	flw	f10, -24(sp)	! block 2
	flw	f11, -20(sp)	! block 2
	flw	f12, -16(sp)	! block 2
	flw	f13, -12(sp)	! block 2
	flw	f14, -8(sp)	! block 2
	flw	f15, -4(sp)	! block 2
	lw	s0, -40(sp)	! block 2
	lw	s1, -36(sp)	! block 2
	lw	s2, -32(sp)	! block 2
	ret
bge_else.22168:
	fmul	f0, f1, f1	! block 3
	la	tmp, l.15579
	flw	f1, 0(tmp)	! block 3
	fadd	f0, f0, f1	! block 3
	fsqrt	f12, f0	! block 3
	la	tmp, l.14404
	flw	f0, 0(tmp)	! block 3
	finv	f1, f12	! block 3
	fmul	f0, f0, f1	! block 3
	subi	sp, sp, 48	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, atan.2504	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 48	! block 3
	fmul	f13, f10, f0	! block 3
	fmv	f0, f13	! block 3
	subi	sp, sp, 48	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, normalize.2484	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 48	! block 3
	fless	t0, f0, f14	! block 3
	li	t1, 0	! block 3
	bne	t0, t1, beq_else.22169
	fsub	f0, f0, f14	! block 4
	la	tmp, l.14403
	flw	f1, 0(tmp)	! block 4
	fless	t0, f0, f1	! block 4
	li	t1, 0	! block 4
	bne	t0, t1, beq_else.22171
	fsub	f0, f14, f0	! block 6
	subi	sp, sp, 48	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 48	! block 6
	jal	zero, beq_cont.22172
beq_else.22171:
	subi	sp, sp, 48	! block 7
	sw	ra, 0(sp)	! block 7
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 48	! block 7
beq_cont.22172:
	fneg	f11, f0	! block 8
	jal	zero, beq_cont.22170
beq_else.22169:
	la	tmp, l.14403
	flw	f1, 0(tmp)	! block 5
	fless	t0, f0, f1	! block 5
	li	t1, 0	! block 5
	bne	t0, t1, beq_else.22173
	fsub	f0, f14, f0	! block 9
	subi	sp, sp, 48	! block 9
	sw	ra, 0(sp)	! block 9
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 48	! block 9
	fmv	f11, f0	! block 9
	jal	zero, beq_cont.22174
beq_else.22173:
	subi	sp, sp, 48	! block 10
	sw	ra, 0(sp)	! block 10
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 10
	lw	ra, 0(sp)	! block 10
	addi	sp, sp, 48	! block 10
	fmv	f11, f0	! block 10
beq_cont.22174:
beq_cont.22170:
	fmv	f0, f13	! block 12
	subi	sp, sp, 48	! block 12
	sw	ra, 0(sp)	! block 12
	jal	ra, normalize.2484	! block 12
	lw	ra, 0(sp)	! block 12
	addi	sp, sp, 48	! block 12
	fless	t0, f0, f14	! block 12
	li	t1, 0	! block 12
	bne	t0, t1, beq_else.22175
	fsub	f0, f0, f14	! block 13
	la	tmp, l.14403
	flw	f1, 0(tmp)	! block 13
	fless	t0, f0, f1	! block 13
	li	t1, 0	! block 13
	bne	t0, t1, beq_else.22177
	fsub	f0, f14, f0	! block 15
	subi	sp, sp, 48	! block 15
	sw	ra, 0(sp)	! block 15
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 48	! block 15
	fneg	f0, f0	! block 15
	jal	zero, beq_cont.22178
beq_else.22177:
	subi	sp, sp, 48	! block 16
	sw	ra, 0(sp)	! block 16
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 16
	lw	ra, 0(sp)	! block 16
	addi	sp, sp, 48	! block 16
beq_cont.22178:
	fneg	f0, f0	! block 17
	jal	zero, beq_cont.22176
beq_else.22175:
	la	tmp, l.14403
	flw	f1, 0(tmp)	! block 14
	fless	t0, f0, f1	! block 14
	li	t1, 0	! block 14
	bne	t0, t1, beq_else.22179
	fsub	f0, f14, f0	! block 18
	subi	sp, sp, 48	! block 18
	sw	ra, 0(sp)	! block 18
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 18
	lw	ra, 0(sp)	! block 18
	addi	sp, sp, 48	! block 18
	fneg	f0, f0	! block 18
	jal	zero, beq_cont.22180
beq_else.22179:
	subi	sp, sp, 48	! block 19
	sw	ra, 0(sp)	! block 19
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 19
	lw	ra, 0(sp)	! block 19
	addi	sp, sp, 48	! block 19
beq_cont.22180:
beq_cont.22176:
	finv	f0, f0	! block 21
	fmul	f0, f11, f0	! block 21
	fmul	f11, f12, f0	! block 21
	addi	s1, s1, 1	! block 21
	fmul	f0, f11, f11	! block 21
	la	tmp, l.15579
	flw	f1, 0(tmp)	! block 21
	fadd	f0, f0, f1	! block 21
	fsqrt	f13, f0	! block 21
	la	tmp, l.14404
	flw	f0, 0(tmp)	! block 21
	finv	f1, f13	! block 21
	fmul	f0, f0, f1	! block 21
	subi	sp, sp, 48	! block 21
	sw	ra, 0(sp)	! block 21
	jal	ra, atan.2504	! block 21
	lw	ra, 0(sp)	! block 21
	addi	sp, sp, 48	! block 21
	fmul	f15, f9, f0	! block 21
	fmv	f0, f15	! block 21
	subi	sp, sp, 48	! block 21
	sw	ra, 0(sp)	! block 21
	jal	ra, normalize.2484	! block 21
	lw	ra, 0(sp)	! block 21
	addi	sp, sp, 48	! block 21
	fless	t0, f0, f14	! block 21
	li	t1, 0	! block 21
	bne	t0, t1, beq_else.22181
	fsub	f0, f0, f14	! block 22
	la	tmp, l.14403
	flw	f1, 0(tmp)	! block 22
	fless	t0, f0, f1	! block 22
	li	t1, 0	! block 22
	bne	t0, t1, beq_else.22183
	fsub	f0, f14, f0	! block 24
	subi	sp, sp, 48	! block 24
	sw	ra, 0(sp)	! block 24
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 24
	lw	ra, 0(sp)	! block 24
	addi	sp, sp, 48	! block 24
	jal	zero, beq_cont.22184
beq_else.22183:
	subi	sp, sp, 48	! block 25
	sw	ra, 0(sp)	! block 25
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 25
	lw	ra, 0(sp)	! block 25
	addi	sp, sp, 48	! block 25
beq_cont.22184:
	fneg	f12, f0	! block 26
	jal	zero, beq_cont.22182
beq_else.22181:
	la	tmp, l.14403
	flw	f1, 0(tmp)	! block 23
	fless	t0, f0, f1	! block 23
	li	t1, 0	! block 23
	bne	t0, t1, beq_else.22185
	fsub	f0, f14, f0	! block 27
	subi	sp, sp, 48	! block 27
	sw	ra, 0(sp)	! block 27
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 27
	lw	ra, 0(sp)	! block 27
	addi	sp, sp, 48	! block 27
	fmv	f12, f0	! block 27
	jal	zero, beq_cont.22186
beq_else.22185:
	subi	sp, sp, 48	! block 28
	sw	ra, 0(sp)	! block 28
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 28
	lw	ra, 0(sp)	! block 28
	addi	sp, sp, 48	! block 28
	fmv	f12, f0	! block 28
beq_cont.22186:
beq_cont.22182:
	fmv	f0, f15	! block 30
	subi	sp, sp, 48	! block 30
	sw	ra, 0(sp)	! block 30
	jal	ra, normalize.2484	! block 30
	lw	ra, 0(sp)	! block 30
	addi	sp, sp, 48	! block 30
	fless	t0, f0, f14	! block 30
	li	t1, 0	! block 30
	bne	t0, t1, beq_else.22187
	fsub	f0, f0, f14	! block 31
	la	tmp, l.14403
	flw	f1, 0(tmp)	! block 31
	fless	t0, f0, f1	! block 31
	li	t1, 0	! block 31
	bne	t0, t1, beq_else.22189
	fsub	f0, f14, f0	! block 33
	subi	sp, sp, 48	! block 33
	sw	ra, 0(sp)	! block 33
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 33
	lw	ra, 0(sp)	! block 33
	addi	sp, sp, 48	! block 33
	fneg	f0, f0	! block 33
	jal	zero, beq_cont.22190
beq_else.22189:
	subi	sp, sp, 48	! block 34
	sw	ra, 0(sp)	! block 34
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 34
	lw	ra, 0(sp)	! block 34
	addi	sp, sp, 48	! block 34
beq_cont.22190:
	fneg	f0, f0	! block 35
	jal	zero, beq_cont.22188
beq_else.22187:
	la	tmp, l.14403
	flw	f1, 0(tmp)	! block 32
	fless	t0, f0, f1	! block 32
	li	t1, 0	! block 32
	bne	t0, t1, beq_else.22191
	fsub	f0, f14, f0	! block 36
	subi	sp, sp, 48	! block 36
	sw	ra, 0(sp)	! block 36
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 36
	lw	ra, 0(sp)	! block 36
	addi	sp, sp, 48	! block 36
	fneg	f0, f0	! block 36
	jal	zero, beq_cont.22192
beq_else.22191:
	subi	sp, sp, 48	! block 37
	sw	ra, 0(sp)	! block 37
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 37
	lw	ra, 0(sp)	! block 37
	addi	sp, sp, 48	! block 37
beq_cont.22192:
beq_cont.22188:
	finv	f0, f0	! block 39
	fmul	f0, f12, f0	! block 39
	fmul	f1, f13, f0	! block 39
	mv	t6, s2	! block 39
	mv	t0, s1	! block 39
	lw	t1, -44(sp)	! block 39
	mv	t2, s0	! block 39
	fmv	f0, f11	! block 39
	fmv	f2, f10	! block 39
	fmv	f3, f9	! block 39
	flw	f9, -28(sp)	! block 39
	flw	f10, -24(sp)	! block 39
	flw	f11, -20(sp)	! block 39
	flw	f12, -16(sp)	! block 39
	flw	f13, -12(sp)	! block 39
	flw	f14, -8(sp)	! block 39
	flw	f15, -4(sp)	! block 39
	lw	s0, -40(sp)	! block 39
	lw	s1, -36(sp)	! block 39
	lw	s2, -32(sp)	! block 39
	lw	tmp, 0(t6)	! block 39
	jalr	zero, tmp, 0	! block 39
calc_dirvecs.2977:
	fsw	f15, -4(sp)	! block 1
	sw	s2, -8(sp)	! block 1
	sw	s1, -12(sp)	! block 1
	sw	s0, -16(sp)	! block 1
	fmv	f15, f0	! block 1
	mv	s0, t2	! block 1
	mv	s1, t1	! block 1
	mv	s2, t0	! block 1
	sw	t6, -20(sp)	! block 1
	lw	t0, -20(sp)	! block 1
	lw	t0, 4(t0)	! block 1
	sw	t0, -24(sp)	! block 1
	li	t0, 0	! block 1
	blt	s2, t0, bge_else.22193
	itof	f0, s2	! block 2
	la	tmp, l.16276
	flw	f1, 0(tmp)	! block 2
	fmul	f0, f0, f1	! block 2
	la	tmp, l.16277
	flw	f1, 0(tmp)	! block 2
	fsub	f2, f0, f1	! block 2
	li	t0, 0	! block 2
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 2
	lw	t6, -24(sp)	! block 2
	mv	t1, s1	! block 2
	mv	t2, s0	! block 2
	fmv	f1, f0	! block 2
	fmv	f3, f15	! block 2
	subi	sp, sp, 32	! block 2
	sw	ra, 0(sp)	! block 2
	lw	tmp, 0(t6)	! block 2
	jalr	ra, tmp, 0	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 32	! block 2
	itof	f0, s2	! block 2
	la	tmp, l.16276
	flw	f1, 0(tmp)	! block 2
	fmul	f0, f0, f1	! block 2
	la	tmp, l.15579
	flw	f1, 0(tmp)	! block 2
	fadd	f2, f0, f1	! block 2
	li	t0, 0	! block 2
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 2
	addi	t2, s0, 2	! block 2
	lw	t6, -24(sp)	! block 2
	mv	t1, s1	! block 2
	fmv	f1, f0	! block 2
	fmv	f3, f15	! block 2
	subi	sp, sp, 32	! block 2
	sw	ra, 0(sp)	! block 2
	lw	tmp, 0(t6)	! block 2
	jalr	ra, tmp, 0	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 32	! block 2
	subi	t0, s2, 1	! block 2
	addi	t1, s1, 1	! block 2
	li	t2, 5	! block 2
	blt	t1, t2, bge_else.22194
	subi	t1, t1, 5	! block 4
	jal	zero, bge_cont.22195
bge_else.22194:
bge_cont.22195:
	lw	t6, -20(sp)	! block 6
	mv	t2, s0	! block 6
	fmv	f0, f15	! block 6
	flw	f15, -4(sp)	! block 6
	lw	s0, -16(sp)	! block 6
	lw	s1, -12(sp)	! block 6
	lw	s2, -8(sp)	! block 6
	lw	tmp, 0(t6)	! block 6
	jalr	zero, tmp, 0	! block 6
bge_else.22193:
	flw	f15, -4(sp)	! block 3
	lw	s0, -16(sp)	! block 3
	lw	s1, -12(sp)	! block 3
	lw	s2, -8(sp)	! block 3
	ret
calc_dirvec_rows.2982:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	t2, -12(sp)	! block 1
	mv	s1, t1	! block 1
	mv	s2, t0	! block 1
	sw	t6, -16(sp)	! block 1
	lw	t0, -16(sp)	! block 1
	lw	t0, 4(t0)	! block 1
	sw	t0, -20(sp)	! block 1
	li	t0, 0	! block 1
	blt	s2, t0, bge_else.22196
	itof	f0, s2	! block 2
	la	tmp, l.16276
	flw	f1, 0(tmp)	! block 2
	fmul	f0, f0, f1	! block 2
	la	tmp, l.16277
	flw	f1, 0(tmp)	! block 2
	fsub	f0, f0, f1	! block 2
	li	t0, 4	! block 2
	lw	t6, -20(sp)	! block 2
	mv	t1, s1	! block 2
	lw	t2, -12(sp)	! block 2
	subi	sp, sp, 24	! block 2
	sw	ra, 0(sp)	! block 2
	lw	tmp, 0(t6)	! block 2
	jalr	ra, tmp, 0	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 24	! block 2
	subi	s2, s2, 1	! block 2
	addi	s1, s1, 2	! block 2
	li	t0, 5	! block 2
	blt	s1, t0, bge_else.22197
	subi	s1, s1, 5	! block 4
	jal	zero, bge_cont.22198
bge_else.22197:
bge_cont.22198:
	lw	t0, -12(sp)	! block 6
	addi	t0, t0, 4	! block 6
	sw	t0, -24(sp)	! block 6
	li	t0, 0	! block 6
	blt	s2, t0, bge_else.22199
	itof	f0, s2	! block 7
	la	tmp, l.16276
	flw	f1, 0(tmp)	! block 7
	fmul	f0, f0, f1	! block 7
	la	tmp, l.16277
	flw	f1, 0(tmp)	! block 7
	fsub	f0, f0, f1	! block 7
	li	t0, 4	! block 7
	lw	t6, -20(sp)	! block 7
	mv	t1, s1	! block 7
	lw	t2, -24(sp)	! block 7
	subi	sp, sp, 32	! block 7
	sw	ra, 0(sp)	! block 7
	lw	tmp, 0(t6)	! block 7
	jalr	ra, tmp, 0	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 32	! block 7
	subi	t0, s2, 1	! block 7
	addi	t1, s1, 2	! block 7
	li	t2, 5	! block 7
	blt	t1, t2, bge_else.22200
	subi	t1, t1, 5	! block 9
	jal	zero, bge_cont.22201
bge_else.22200:
bge_cont.22201:
	lw	t2, -24(sp)	! block 11
	addi	t2, t2, 4	! block 11
	lw	t6, -16(sp)	! block 11
	lw	s1, -8(sp)	! block 11
	lw	s2, -4(sp)	! block 11
	lw	tmp, 0(t6)	! block 11
	jalr	zero, tmp, 0	! block 11
bge_else.22199:
	lw	s1, -8(sp)	! block 8
	lw	s2, -4(sp)	! block 8
	ret
bge_else.22196:
	lw	s1, -8(sp)	! block 3
	lw	s2, -4(sp)	! block 3
	ret
create_dirvec_elements.2988:
	sw	s2, -4(sp)	! block 1
	mv	s2, s1	! block 1
	sw	t1, -8(sp)	! block 1
	mv	s1, t0	! block 1
	sw	t6, -12(sp)	! block 1
	lw	t0, -12(sp)	! block 1
	lw	t0, 4(t0)	! block 1
	sw	t0, -16(sp)	! block 1
	li	t1, 0	! block 1
	lw	t0, -8(sp)	! block 1
	blt	t0, t1, bge_else.22202
	li	t0, 3	! block 2
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 2
	subi	sp, sp, 24	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, min_caml_create_float_array	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 24	! block 2
	sw	t0, -20(sp)	! block 2
	lw	t0, -16(sp)	! block 2
	lw	t0, 0(t0)	! block 2
	lw	t1, -20(sp)	! block 2
	subi	sp, sp, 24	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, min_caml_create_array	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 24	! block 2
	mv	t1, hp	! block 2
	addi	hp, hp, 8	! block 2
	sw	t0, 4(t1)	! block 2
	lw	t0, -20(sp)	! block 2
	sw	t0, 0(t1)	! block 2
	lw	t0, -8(sp)	! block 2
	slli	t0, t0, 2	! block 2
	add	t0, s1, t0	! block 2
	sw	t1, 0(t0)	! block 2
	lw	t0, -8(sp)	! block 2
	subi	t0, t0, 1	! block 2
	sw	t0, -24(sp)	! block 2
	li	t1, 0	! block 2
	lw	t0, -24(sp)	! block 2
	blt	t0, t1, bge_else.22203
	li	t0, 3	! block 4
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 4
	subi	sp, sp, 32	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, min_caml_create_float_array	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 32	! block 4
	sw	t0, -28(sp)	! block 4
	lw	t0, -16(sp)	! block 4
	lw	t0, 0(t0)	! block 4
	lw	t1, -28(sp)	! block 4
	subi	sp, sp, 32	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, min_caml_create_array	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 32	! block 4
	mv	t1, hp	! block 4
	addi	hp, hp, 8	! block 4
	sw	t0, 4(t1)	! block 4
	lw	t0, -28(sp)	! block 4
	sw	t0, 0(t1)	! block 4
	lw	t0, -24(sp)	! block 4
	slli	t0, t0, 2	! block 4
	add	t0, s1, t0	! block 4
	sw	t1, 0(t0)	! block 4
	lw	t0, -24(sp)	! block 4
	subi	t0, t0, 1	! block 4
	sw	t0, -32(sp)	! block 4
	li	t1, 0	! block 4
	lw	t0, -32(sp)	! block 4
	blt	t0, t1, bge_else.22204
	li	t0, 3	! block 6
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 6
	subi	sp, sp, 40	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, min_caml_create_float_array	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 40	! block 6
	sw	t0, -36(sp)	! block 6
	lw	t0, -16(sp)	! block 6
	lw	t0, 0(t0)	! block 6
	lw	t1, -36(sp)	! block 6
	subi	sp, sp, 40	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, min_caml_create_array	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 40	! block 6
	mv	t1, hp	! block 6
	addi	hp, hp, 8	! block 6
	sw	t0, 4(t1)	! block 6
	lw	t0, -36(sp)	! block 6
	sw	t0, 0(t1)	! block 6
	lw	t0, -32(sp)	! block 6
	slli	t0, t0, 2	! block 6
	add	t0, s1, t0	! block 6
	sw	t1, 0(t0)	! block 6
	lw	t0, -32(sp)	! block 6
	subi	t0, t0, 1	! block 6
	sw	t0, -40(sp)	! block 6
	li	t1, 0	! block 6
	lw	t0, -40(sp)	! block 6
	blt	t0, t1, bge_else.22205
	li	t0, 3	! block 8
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 8
	subi	sp, sp, 48	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 48	! block 8
	sw	t0, -44(sp)	! block 8
	lw	t0, -16(sp)	! block 8
	lw	t0, 0(t0)	! block 8
	lw	t1, -44(sp)	! block 8
	subi	sp, sp, 48	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 48	! block 8
	mv	t1, hp	! block 8
	addi	hp, hp, 8	! block 8
	sw	t0, 4(t1)	! block 8
	lw	t0, -44(sp)	! block 8
	sw	t0, 0(t1)	! block 8
	lw	t0, -40(sp)	! block 8
	slli	t0, t0, 2	! block 8
	add	t0, s1, t0	! block 8
	sw	t1, 0(t0)	! block 8
	lw	t0, -40(sp)	! block 8
	subi	t1, t0, 1	! block 8
	lw	t6, -12(sp)	! block 8
	mv	t0, s1	! block 8
	mv	s1, s2	! block 8
	lw	s2, -4(sp)	! block 8
	lw	tmp, 0(t6)	! block 8
	jalr	zero, tmp, 0	! block 8
bge_else.22205:
	mv	s1, s2	! block 9
	lw	s2, -4(sp)	! block 9
	ret
bge_else.22204:
	mv	s1, s2	! block 7
	lw	s2, -4(sp)	! block 7
	ret
bge_else.22203:
	mv	s1, s2	! block 5
	lw	s2, -4(sp)	! block 5
	ret
bge_else.22202:
	mv	s1, s2	! block 3
	lw	s2, -4(sp)	! block 3
	ret
create_dirvecs.2991:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
	mv	s0, t0	! block 1
	sw	t6, -16(sp)	! block 1
	lw	t0, -16(sp)	! block 1
	lw	s1, 12(t0)	! block 1
	lw	t0, -16(sp)	! block 1
	lw	t0, 8(t0)	! block 1
	sw	t0, -20(sp)	! block 1
	lw	t0, -16(sp)	! block 1
	lw	t0, 4(t0)	! block 1
	sw	t0, -24(sp)	! block 1
	li	t0, 0	! block 1
	blt	s0, t0, bge_else.22206
	li	t0, 120	! block 2
	sw	t0, -28(sp)	! block 2
	li	t0, 3	! block 2
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 2
	subi	sp, sp, 32	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, min_caml_create_float_array	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 32	! block 2
	mv	s2, t0	! block 2
	lw	t0, 0(s1)	! block 2
	mv	t1, s2	! block 2
	subi	sp, sp, 32	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, min_caml_create_array	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 32	! block 2
	mv	t1, hp	! block 2
	addi	hp, hp, 8	! block 2
	sw	t0, 4(t1)	! block 2
	sw	s2, 0(t1)	! block 2
	lw	t0, -28(sp)	! block 2
	subi	sp, sp, 32	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, min_caml_create_array	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 32	! block 2
	slli	t2, s0, 2	! block 2
	lw	t1, -20(sp)	! block 2
	add	t1, t1, t2	! block 2
	sw	t0, 0(t1)	! block 2
	slli	t1, s0, 2	! block 2
	lw	t0, -20(sp)	! block 2
	add	t0, t0, t1	! block 2
	lw	s2, 0(t0)	! block 2
	li	t0, 3	! block 2
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 2
	subi	sp, sp, 32	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, min_caml_create_float_array	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 32	! block 2
	sw	t0, -32(sp)	! block 2
	lw	t0, 0(s1)	! block 2
	lw	t1, -32(sp)	! block 2
	subi	sp, sp, 40	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, min_caml_create_array	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 40	! block 2
	mv	t1, hp	! block 2
	addi	hp, hp, 8	! block 2
	sw	t0, 4(t1)	! block 2
	lw	t0, -32(sp)	! block 2
	sw	t0, 0(t1)	! block 2
	sw	t1, 472(s2)	! block 2
	li	t0, 3	! block 2
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 2
	subi	sp, sp, 40	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, min_caml_create_float_array	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 40	! block 2
	sw	t0, -36(sp)	! block 2
	lw	t0, 0(s1)	! block 2
	lw	t1, -36(sp)	! block 2
	subi	sp, sp, 40	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, min_caml_create_array	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 40	! block 2
	mv	t1, hp	! block 2
	addi	hp, hp, 8	! block 2
	sw	t0, 4(t1)	! block 2
	lw	t0, -36(sp)	! block 2
	sw	t0, 0(t1)	! block 2
	sw	t1, 468(s2)	! block 2
	li	t0, 3	! block 2
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 2
	subi	sp, sp, 40	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, min_caml_create_float_array	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 40	! block 2
	sw	t0, -40(sp)	! block 2
	lw	t0, 0(s1)	! block 2
	lw	t1, -40(sp)	! block 2
	subi	sp, sp, 48	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, min_caml_create_array	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 48	! block 2
	mv	t1, hp	! block 2
	addi	hp, hp, 8	! block 2
	sw	t0, 4(t1)	! block 2
	lw	t0, -40(sp)	! block 2
	sw	t0, 0(t1)	! block 2
	sw	t1, 464(s2)	! block 2
	li	t1, 115	! block 2
	lw	t6, -24(sp)	! block 2
	mv	t0, s2	! block 2
	subi	sp, sp, 48	! block 2
	sw	ra, 0(sp)	! block 2
	lw	tmp, 0(t6)	! block 2
	jalr	ra, tmp, 0	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 48	! block 2
	subi	s0, s0, 1	! block 2
	li	t0, 0	! block 2
	blt	s0, t0, bge_else.22207
	li	t0, 120	! block 4
	sw	t0, -44(sp)	! block 4
	li	t0, 3	! block 4
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 4
	subi	sp, sp, 48	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, min_caml_create_float_array	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 48	! block 4
	mv	s2, t0	! block 4
	lw	t0, 0(s1)	! block 4
	mv	t1, s2	! block 4
	subi	sp, sp, 48	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, min_caml_create_array	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 48	! block 4
	mv	t1, hp	! block 4
	addi	hp, hp, 8	! block 4
	sw	t0, 4(t1)	! block 4
	sw	s2, 0(t1)	! block 4
	lw	t0, -44(sp)	! block 4
	subi	sp, sp, 48	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, min_caml_create_array	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 48	! block 4
	slli	t2, s0, 2	! block 4
	lw	t1, -20(sp)	! block 4
	add	t1, t1, t2	! block 4
	sw	t0, 0(t1)	! block 4
	slli	t1, s0, 2	! block 4
	lw	t0, -20(sp)	! block 4
	add	t0, t0, t1	! block 4
	lw	s2, 0(t0)	! block 4
	li	t0, 3	! block 4
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 4
	subi	sp, sp, 48	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, min_caml_create_float_array	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 48	! block 4
	sw	t0, -48(sp)	! block 4
	lw	t0, 0(s1)	! block 4
	lw	t1, -48(sp)	! block 4
	subi	sp, sp, 56	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, min_caml_create_array	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 56	! block 4
	mv	t1, hp	! block 4
	addi	hp, hp, 8	! block 4
	sw	t0, 4(t1)	! block 4
	lw	t0, -48(sp)	! block 4
	sw	t0, 0(t1)	! block 4
	sw	t1, 472(s2)	! block 4
	li	t0, 3	! block 4
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 4
	subi	sp, sp, 56	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, min_caml_create_float_array	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 56	! block 4
	sw	t0, -52(sp)	! block 4
	lw	t0, 0(s1)	! block 4
	lw	t1, -52(sp)	! block 4
	subi	sp, sp, 56	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, min_caml_create_array	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 56	! block 4
	mv	t1, hp	! block 4
	addi	hp, hp, 8	! block 4
	sw	t0, 4(t1)	! block 4
	lw	t0, -52(sp)	! block 4
	sw	t0, 0(t1)	! block 4
	sw	t1, 468(s2)	! block 4
	li	t1, 116	! block 4
	lw	t6, -24(sp)	! block 4
	mv	t0, s2	! block 4
	subi	sp, sp, 56	! block 4
	sw	ra, 0(sp)	! block 4
	lw	tmp, 0(t6)	! block 4
	jalr	ra, tmp, 0	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 56	! block 4
	subi	t0, s0, 1	! block 4
	lw	t6, -16(sp)	! block 4
	lw	s0, -12(sp)	! block 4
	lw	s1, -8(sp)	! block 4
	lw	s2, -4(sp)	! block 4
	lw	tmp, 0(t6)	! block 4
	jalr	zero, tmp, 0	! block 4
bge_else.22207:
	lw	s0, -12(sp)	! block 5
	lw	s1, -8(sp)	! block 5
	lw	s2, -4(sp)	! block 5
	ret
bge_else.22206:
	lw	s0, -12(sp)	! block 3
	lw	s1, -8(sp)	! block 3
	lw	s2, -4(sp)	! block 3
	ret
init_dirvec_constants.2993:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	mv	s2, t1	! block 1
	mv	s1, t0	! block 1
	sw	t6, -12(sp)	! block 1
	lw	t0, -12(sp)	! block 1
	lw	t0, 12(t0)	! block 1
	sw	t0, -16(sp)	! block 1
	lw	t0, -12(sp)	! block 1
	lw	t0, 8(t0)	! block 1
	sw	t0, -20(sp)	! block 1
	lw	t0, -12(sp)	! block 1
	lw	t0, 4(t0)	! block 1
	sw	t0, -24(sp)	! block 1
	li	t0, 0	! block 1
	blt	s2, t0, bge_else.22208
	slli	t0, s2, 2	! block 2
	add	t0, s1, t0	! block 2
	lw	t0, 0(t0)	! block 2
	lw	t1, -20(sp)	! block 2
	lw	t1, 0(t1)	! block 2
	subi	t1, t1, 1	! block 2
	lw	t6, -24(sp)	! block 2
	subi	sp, sp, 32	! block 2
	sw	ra, 0(sp)	! block 2
	lw	tmp, 0(t6)	! block 2
	jalr	ra, tmp, 0	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 32	! block 2
	li	t2, 1	! block 2
	subi	t0, s2, 1	! block 2
	sw	t0, -28(sp)	! block 2
	li	t1, 0	! block 2
	lw	t0, -28(sp)	! block 2
	blt	t0, t1, bge_else.22209
	lw	t0, -28(sp)	! block 4
	slli	t0, t0, 2	! block 4
	add	t0, s1, t0	! block 4
	lw	t0, 0(t0)	! block 4
	sw	t0, -32(sp)	! block 4
	lw	t0, -20(sp)	! block 4
	lw	t0, 0(t0)	! block 4
	subi	s2, t0, 1	! block 4
	blt	s2, t1, bge_else.22210
	slli	t1, s2, 2	! block 6
	lw	t0, -16(sp)	! block 6
	add	t0, t0, t1	! block 6
	lw	t1, 0(t0)	! block 6
	lw	t0, -32(sp)	! block 6
	lw	t0, 4(t0)	! block 6
	sw	t0, -36(sp)	! block 6
	lw	t0, -32(sp)	! block 6
	lw	t0, 0(t0)	! block 6
	lw	t3, 4(t1)	! block 6
	bne	t3, t2, beq_else.22212
	subi	sp, sp, 40	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, setup_rect_table.2762	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 40	! block 8
	slli	t2, s2, 2	! block 8
	lw	t1, -36(sp)	! block 8
	add	t1, t1, t2	! block 8
	sw	t0, 0(t1)	! block 8
	jal	zero, beq_cont.22213
beq_else.22212:
	li	t2, 2	! block 9
	bne	t3, t2, beq_else.22214
	subi	sp, sp, 40	! block 10
	sw	ra, 0(sp)	! block 10
	jal	ra, setup_surface_table.2765	! block 10
	lw	ra, 0(sp)	! block 10
	addi	sp, sp, 40	! block 10
	slli	t2, s2, 2	! block 10
	lw	t1, -36(sp)	! block 10
	add	t1, t1, t2	! block 10
	sw	t0, 0(t1)	! block 10
	jal	zero, beq_cont.22215
beq_else.22214:
	subi	sp, sp, 40	! block 11
	sw	ra, 0(sp)	! block 11
	jal	ra, setup_second_table.2768	! block 11
	lw	ra, 0(sp)	! block 11
	addi	sp, sp, 40	! block 11
	slli	t2, s2, 2	! block 11
	lw	t1, -36(sp)	! block 11
	add	t1, t1, t2	! block 11
	sw	t0, 0(t1)	! block 11
beq_cont.22215:
beq_cont.22213:
	subi	t1, s2, 1	! block 13
	lw	t6, -24(sp)	! block 13
	lw	t0, -32(sp)	! block 13
	subi	sp, sp, 40	! block 13
	sw	ra, 0(sp)	! block 13
	lw	tmp, 0(t6)	! block 13
	jalr	ra, tmp, 0	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 40	! block 13
	jal	zero, bge_cont.22211
bge_else.22210:
bge_cont.22211:
	lw	t0, -28(sp)	! block 14
	subi	s2, t0, 1	! block 14
	li	t0, 0	! block 14
	blt	s2, t0, bge_else.22216
	slli	t0, s2, 2	! block 15
	add	t0, s1, t0	! block 15
	lw	t0, 0(t0)	! block 15
	lw	t1, -20(sp)	! block 15
	lw	t1, 0(t1)	! block 15
	subi	t1, t1, 1	! block 15
	lw	t6, -24(sp)	! block 15
	subi	sp, sp, 40	! block 15
	sw	ra, 0(sp)	! block 15
	lw	tmp, 0(t6)	! block 15
	jalr	ra, tmp, 0	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 40	! block 15
	li	t2, 1	! block 15
	subi	t0, s2, 1	! block 15
	sw	t0, -40(sp)	! block 15
	li	t1, 0	! block 15
	lw	t0, -40(sp)	! block 15
	blt	t0, t1, bge_else.22217
	lw	t0, -40(sp)	! block 17
	slli	t0, t0, 2	! block 17
	add	t0, s1, t0	! block 17
	lw	t0, 0(t0)	! block 17
	sw	t0, -44(sp)	! block 17
	lw	t0, -20(sp)	! block 17
	lw	t0, 0(t0)	! block 17
	subi	s2, t0, 1	! block 17
	blt	s2, t1, bge_else.22218
	slli	t1, s2, 2	! block 19
	lw	t0, -16(sp)	! block 19
	add	t0, t0, t1	! block 19
	lw	t1, 0(t0)	! block 19
	lw	t0, -44(sp)	! block 19
	lw	t0, 4(t0)	! block 19
	sw	t0, -48(sp)	! block 19
	lw	t0, -44(sp)	! block 19
	lw	t0, 0(t0)	! block 19
	lw	t3, 4(t1)	! block 19
	bne	t3, t2, beq_else.22220
	subi	sp, sp, 56	! block 21
	sw	ra, 0(sp)	! block 21
	jal	ra, setup_rect_table.2762	! block 21
	lw	ra, 0(sp)	! block 21
	addi	sp, sp, 56	! block 21
	slli	t2, s2, 2	! block 21
	lw	t1, -48(sp)	! block 21
	add	t1, t1, t2	! block 21
	sw	t0, 0(t1)	! block 21
	jal	zero, beq_cont.22221
beq_else.22220:
	li	t2, 2	! block 22
	bne	t3, t2, beq_else.22222
	subi	sp, sp, 56	! block 23
	sw	ra, 0(sp)	! block 23
	jal	ra, setup_surface_table.2765	! block 23
	lw	ra, 0(sp)	! block 23
	addi	sp, sp, 56	! block 23
	slli	t2, s2, 2	! block 23
	lw	t1, -48(sp)	! block 23
	add	t1, t1, t2	! block 23
	sw	t0, 0(t1)	! block 23
	jal	zero, beq_cont.22223
beq_else.22222:
	subi	sp, sp, 56	! block 24
	sw	ra, 0(sp)	! block 24
	jal	ra, setup_second_table.2768	! block 24
	lw	ra, 0(sp)	! block 24
	addi	sp, sp, 56	! block 24
	slli	t2, s2, 2	! block 24
	lw	t1, -48(sp)	! block 24
	add	t1, t1, t2	! block 24
	sw	t0, 0(t1)	! block 24
beq_cont.22223:
beq_cont.22221:
	subi	t1, s2, 1	! block 26
	lw	t6, -24(sp)	! block 26
	lw	t0, -44(sp)	! block 26
	subi	sp, sp, 56	! block 26
	sw	ra, 0(sp)	! block 26
	lw	tmp, 0(t6)	! block 26
	jalr	ra, tmp, 0	! block 26
	lw	ra, 0(sp)	! block 26
	addi	sp, sp, 56	! block 26
	jal	zero, bge_cont.22219
bge_else.22218:
bge_cont.22219:
	lw	t0, -40(sp)	! block 27
	subi	t1, t0, 1	! block 27
	lw	t6, -12(sp)	! block 27
	mv	t0, s1	! block 27
	lw	s1, -8(sp)	! block 27
	lw	s2, -4(sp)	! block 27
	lw	tmp, 0(t6)	! block 27
	jalr	zero, tmp, 0	! block 27
bge_else.22217:
	lw	s1, -8(sp)	! block 18
	lw	s2, -4(sp)	! block 18
	ret
bge_else.22216:
	lw	s1, -8(sp)	! block 16
	lw	s2, -4(sp)	! block 16
	ret
bge_else.22209:
	lw	s1, -8(sp)	! block 5
	lw	s2, -4(sp)	! block 5
	ret
bge_else.22208:
	lw	s1, -8(sp)	! block 3
	lw	s2, -4(sp)	! block 3
	ret
init_vecset_constants.2996:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
	sw	t0, -16(sp)	! block 1
	sw	t6, -20(sp)	! block 1
	lw	t0, -20(sp)	! block 1
	lw	t0, 20(t0)	! block 1
	sw	t0, -24(sp)	! block 1
	lw	t0, -20(sp)	! block 1
	lw	t0, 16(t0)	! block 1
	sw	t0, -28(sp)	! block 1
	lw	t0, -20(sp)	! block 1
	lw	t0, 12(t0)	! block 1
	sw	t0, -32(sp)	! block 1
	lw	t0, -20(sp)	! block 1
	lw	t0, 8(t0)	! block 1
	sw	t0, -36(sp)	! block 1
	lw	t0, -20(sp)	! block 1
	lw	t0, 4(t0)	! block 1
	sw	t0, -40(sp)	! block 1
	li	t2, 0	! block 1
	lw	t0, -16(sp)	! block 1
	blt	t0, t2, bge_else.22224
	lw	t0, -16(sp)	! block 2
	slli	t1, t0, 2	! block 2
	lw	t0, -40(sp)	! block 2
	add	t0, t0, t1	! block 2
	lw	t0, 0(t0)	! block 2
	sw	t0, -44(sp)	! block 2
	lw	t0, -44(sp)	! block 2
	lw	s0, 476(t0)	! block 2
	lw	t0, -28(sp)	! block 2
	lw	t0, 0(t0)	! block 2
	li	t4, 1	! block 2
	subi	s1, t0, 1	! block 2
	blt	s1, t2, bge_else.22225
	slli	t1, s1, 2	! block 4
	lw	t0, -24(sp)	! block 4
	add	t0, t0, t1	! block 4
	lw	t1, 0(t0)	! block 4
	lw	s2, 4(s0)	! block 4
	lw	t0, 0(s0)	! block 4
	lw	t3, 4(t1)	! block 4
	bne	t3, t4, beq_else.22227
	subi	sp, sp, 48	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, setup_rect_table.2762	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 48	! block 6
	slli	t1, s1, 2	! block 6
	add	t1, s2, t1	! block 6
	sw	t0, 0(t1)	! block 6
	jal	zero, beq_cont.22228
beq_else.22227:
	li	t2, 2	! block 7
	bne	t3, t2, beq_else.22229
	subi	sp, sp, 48	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, setup_surface_table.2765	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 48	! block 8
	slli	t1, s1, 2	! block 8
	add	t1, s2, t1	! block 8
	sw	t0, 0(t1)	! block 8
	jal	zero, beq_cont.22230
beq_else.22229:
	subi	sp, sp, 48	! block 9
	sw	ra, 0(sp)	! block 9
	jal	ra, setup_second_table.2768	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 48	! block 9
	slli	t1, s1, 2	! block 9
	add	t1, s2, t1	! block 9
	sw	t0, 0(t1)	! block 9
beq_cont.22230:
beq_cont.22228:
	subi	t1, s1, 1	! block 11
	lw	t6, -32(sp)	! block 11
	mv	t0, s0	! block 11
	subi	sp, sp, 48	! block 11
	sw	ra, 0(sp)	! block 11
	lw	tmp, 0(t6)	! block 11
	jalr	ra, tmp, 0	! block 11
	lw	ra, 0(sp)	! block 11
	addi	sp, sp, 48	! block 11
	jal	zero, bge_cont.22226
bge_else.22225:
bge_cont.22226:
	lw	t0, -44(sp)	! block 12
	lw	t0, 472(t0)	! block 12
	lw	t1, -28(sp)	! block 12
	lw	t1, 0(t1)	! block 12
	subi	t1, t1, 1	! block 12
	lw	t6, -32(sp)	! block 12
	subi	sp, sp, 48	! block 12
	sw	ra, 0(sp)	! block 12
	lw	tmp, 0(t6)	! block 12
	jalr	ra, tmp, 0	! block 12
	lw	ra, 0(sp)	! block 12
	addi	sp, sp, 48	! block 12
	lw	t0, -44(sp)	! block 12
	lw	s0, 468(t0)	! block 12
	li	t1, 0	! block 12
	lw	t0, -28(sp)	! block 12
	lw	t0, 0(t0)	! block 12
	li	t2, 1	! block 12
	subi	s1, t0, 1	! block 12
	blt	s1, t1, bge_else.22231
	slli	t1, s1, 2	! block 13
	lw	t0, -24(sp)	! block 13
	add	t0, t0, t1	! block 13
	lw	t1, 0(t0)	! block 13
	lw	s2, 4(s0)	! block 13
	lw	t0, 0(s0)	! block 13
	lw	t3, 4(t1)	! block 13
	bne	t3, t2, beq_else.22233
	subi	sp, sp, 48	! block 15
	sw	ra, 0(sp)	! block 15
	jal	ra, setup_rect_table.2762	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 48	! block 15
	slli	t1, s1, 2	! block 15
	add	t1, s2, t1	! block 15
	sw	t0, 0(t1)	! block 15
	jal	zero, beq_cont.22234
beq_else.22233:
	li	t2, 2	! block 16
	bne	t3, t2, beq_else.22235
	subi	sp, sp, 48	! block 17
	sw	ra, 0(sp)	! block 17
	jal	ra, setup_surface_table.2765	! block 17
	lw	ra, 0(sp)	! block 17
	addi	sp, sp, 48	! block 17
	slli	t1, s1, 2	! block 17
	add	t1, s2, t1	! block 17
	sw	t0, 0(t1)	! block 17
	jal	zero, beq_cont.22236
beq_else.22235:
	subi	sp, sp, 48	! block 18
	sw	ra, 0(sp)	! block 18
	jal	ra, setup_second_table.2768	! block 18
	lw	ra, 0(sp)	! block 18
	addi	sp, sp, 48	! block 18
	slli	t1, s1, 2	! block 18
	add	t1, s2, t1	! block 18
	sw	t0, 0(t1)	! block 18
beq_cont.22236:
beq_cont.22234:
	subi	t1, s1, 1	! block 20
	lw	t6, -32(sp)	! block 20
	mv	t0, s0	! block 20
	subi	sp, sp, 48	! block 20
	sw	ra, 0(sp)	! block 20
	lw	tmp, 0(t6)	! block 20
	jalr	ra, tmp, 0	! block 20
	lw	ra, 0(sp)	! block 20
	addi	sp, sp, 48	! block 20
	jal	zero, bge_cont.22232
bge_else.22231:
bge_cont.22232:
	li	t1, 116	! block 21
	lw	t6, -36(sp)	! block 21
	lw	t0, -44(sp)	! block 21
	subi	sp, sp, 48	! block 21
	sw	ra, 0(sp)	! block 21
	lw	tmp, 0(t6)	! block 21
	jalr	ra, tmp, 0	! block 21
	lw	ra, 0(sp)	! block 21
	addi	sp, sp, 48	! block 21
	lw	t0, -16(sp)	! block 21
	subi	t0, t0, 1	! block 21
	sw	t0, -48(sp)	! block 21
	li	t1, 0	! block 21
	lw	t0, -48(sp)	! block 21
	blt	t0, t1, bge_else.22237
	lw	t0, -48(sp)	! block 22
	slli	t1, t0, 2	! block 22
	lw	t0, -40(sp)	! block 22
	add	t0, t0, t1	! block 22
	lw	t0, 0(t0)	! block 22
	sw	t0, -52(sp)	! block 22
	lw	t0, -52(sp)	! block 22
	lw	t0, 476(t0)	! block 22
	lw	t1, -28(sp)	! block 22
	lw	t1, 0(t1)	! block 22
	subi	t1, t1, 1	! block 22
	lw	t6, -32(sp)	! block 22
	subi	sp, sp, 56	! block 22
	sw	ra, 0(sp)	! block 22
	lw	tmp, 0(t6)	! block 22
	jalr	ra, tmp, 0	! block 22
	lw	ra, 0(sp)	! block 22
	addi	sp, sp, 56	! block 22
	lw	t0, -52(sp)	! block 22
	lw	s0, 472(t0)	! block 22
	li	t1, 0	! block 22
	lw	t0, -28(sp)	! block 22
	lw	t0, 0(t0)	! block 22
	li	t2, 1	! block 22
	subi	s1, t0, 1	! block 22
	blt	s1, t1, bge_else.22238
	slli	t1, s1, 2	! block 24
	lw	t0, -24(sp)	! block 24
	add	t0, t0, t1	! block 24
	lw	t1, 0(t0)	! block 24
	lw	s2, 4(s0)	! block 24
	lw	t0, 0(s0)	! block 24
	lw	t3, 4(t1)	! block 24
	bne	t3, t2, beq_else.22240
	subi	sp, sp, 56	! block 26
	sw	ra, 0(sp)	! block 26
	jal	ra, setup_rect_table.2762	! block 26
	lw	ra, 0(sp)	! block 26
	addi	sp, sp, 56	! block 26
	slli	t1, s1, 2	! block 26
	add	t1, s2, t1	! block 26
	sw	t0, 0(t1)	! block 26
	jal	zero, beq_cont.22241
beq_else.22240:
	li	t2, 2	! block 27
	bne	t3, t2, beq_else.22242
	subi	sp, sp, 56	! block 28
	sw	ra, 0(sp)	! block 28
	jal	ra, setup_surface_table.2765	! block 28
	lw	ra, 0(sp)	! block 28
	addi	sp, sp, 56	! block 28
	slli	t1, s1, 2	! block 28
	add	t1, s2, t1	! block 28
	sw	t0, 0(t1)	! block 28
	jal	zero, beq_cont.22243
beq_else.22242:
	subi	sp, sp, 56	! block 29
	sw	ra, 0(sp)	! block 29
	jal	ra, setup_second_table.2768	! block 29
	lw	ra, 0(sp)	! block 29
	addi	sp, sp, 56	! block 29
	slli	t1, s1, 2	! block 29
	add	t1, s2, t1	! block 29
	sw	t0, 0(t1)	! block 29
beq_cont.22243:
beq_cont.22241:
	subi	t1, s1, 1	! block 31
	lw	t6, -32(sp)	! block 31
	mv	t0, s0	! block 31
	subi	sp, sp, 56	! block 31
	sw	ra, 0(sp)	! block 31
	lw	tmp, 0(t6)	! block 31
	jalr	ra, tmp, 0	! block 31
	lw	ra, 0(sp)	! block 31
	addi	sp, sp, 56	! block 31
	jal	zero, bge_cont.22239
bge_else.22238:
bge_cont.22239:
	li	t1, 117	! block 32
	lw	t6, -36(sp)	! block 32
	lw	t0, -52(sp)	! block 32
	subi	sp, sp, 56	! block 32
	sw	ra, 0(sp)	! block 32
	lw	tmp, 0(t6)	! block 32
	jalr	ra, tmp, 0	! block 32
	lw	ra, 0(sp)	! block 32
	addi	sp, sp, 56	! block 32
	li	t2, 1	! block 32
	lw	t0, -48(sp)	! block 32
	subi	t0, t0, 1	! block 32
	sw	t0, -56(sp)	! block 32
	li	t1, 0	! block 32
	lw	t0, -56(sp)	! block 32
	blt	t0, t1, bge_else.22244
	lw	t0, -56(sp)	! block 33
	slli	t3, t0, 2	! block 33
	lw	t0, -40(sp)	! block 33
	add	t0, t0, t3	! block 33
	lw	t0, 0(t0)	! block 33
	sw	t0, -60(sp)	! block 33
	lw	t0, -60(sp)	! block 33
	lw	s0, 476(t0)	! block 33
	lw	t0, -28(sp)	! block 33
	lw	t0, 0(t0)	! block 33
	subi	s1, t0, 1	! block 33
	blt	s1, t1, bge_else.22245
	slli	t1, s1, 2	! block 35
	lw	t0, -24(sp)	! block 35
	add	t0, t0, t1	! block 35
	lw	t1, 0(t0)	! block 35
	lw	s2, 4(s0)	! block 35
	lw	t0, 0(s0)	! block 35
	lw	t3, 4(t1)	! block 35
	bne	t3, t2, beq_else.22247
	subi	sp, sp, 64	! block 37
	sw	ra, 0(sp)	! block 37
	jal	ra, setup_rect_table.2762	! block 37
	lw	ra, 0(sp)	! block 37
	addi	sp, sp, 64	! block 37
	slli	t1, s1, 2	! block 37
	add	t1, s2, t1	! block 37
	sw	t0, 0(t1)	! block 37
	jal	zero, beq_cont.22248
beq_else.22247:
	li	t2, 2	! block 38
	bne	t3, t2, beq_else.22249
	subi	sp, sp, 64	! block 39
	sw	ra, 0(sp)	! block 39
	jal	ra, setup_surface_table.2765	! block 39
	lw	ra, 0(sp)	! block 39
	addi	sp, sp, 64	! block 39
	slli	t1, s1, 2	! block 39
	add	t1, s2, t1	! block 39
	sw	t0, 0(t1)	! block 39
	jal	zero, beq_cont.22250
beq_else.22249:
	subi	sp, sp, 64	! block 40
	sw	ra, 0(sp)	! block 40
	jal	ra, setup_second_table.2768	! block 40
	lw	ra, 0(sp)	! block 40
	addi	sp, sp, 64	! block 40
	slli	t1, s1, 2	! block 40
	add	t1, s2, t1	! block 40
	sw	t0, 0(t1)	! block 40
beq_cont.22250:
beq_cont.22248:
	subi	t1, s1, 1	! block 42
	lw	t6, -32(sp)	! block 42
	mv	t0, s0	! block 42
	subi	sp, sp, 64	! block 42
	sw	ra, 0(sp)	! block 42
	lw	tmp, 0(t6)	! block 42
	jalr	ra, tmp, 0	! block 42
	lw	ra, 0(sp)	! block 42
	addi	sp, sp, 64	! block 42
	jal	zero, bge_cont.22246
bge_else.22245:
bge_cont.22246:
	li	t1, 118	! block 43
	lw	t6, -36(sp)	! block 43
	lw	t0, -60(sp)	! block 43
	subi	sp, sp, 64	! block 43
	sw	ra, 0(sp)	! block 43
	lw	tmp, 0(t6)	! block 43
	jalr	ra, tmp, 0	! block 43
	lw	ra, 0(sp)	! block 43
	addi	sp, sp, 64	! block 43
	lw	t0, -56(sp)	! block 43
	subi	s0, t0, 1	! block 43
	li	t0, 0	! block 43
	blt	s0, t0, bge_else.22251
	slli	t1, s0, 2	! block 44
	lw	t0, -40(sp)	! block 44
	add	t0, t0, t1	! block 44
	lw	t0, 0(t0)	! block 44
	li	t1, 119	! block 44
	lw	t6, -36(sp)	! block 44
	subi	sp, sp, 64	! block 44
	sw	ra, 0(sp)	! block 44
	lw	tmp, 0(t6)	! block 44
	jalr	ra, tmp, 0	! block 44
	lw	ra, 0(sp)	! block 44
	addi	sp, sp, 64	! block 44
	subi	t0, s0, 1	! block 44
	lw	t6, -20(sp)	! block 44
	lw	s0, -12(sp)	! block 44
	lw	s1, -8(sp)	! block 44
	lw	s2, -4(sp)	! block 44
	lw	tmp, 0(t6)	! block 44
	jalr	zero, tmp, 0	! block 44
bge_else.22251:
	lw	s0, -12(sp)	! block 45
	lw	s1, -8(sp)	! block 45
	lw	s2, -4(sp)	! block 45
	ret
bge_else.22244:
	lw	s0, -12(sp)	! block 34
	lw	s1, -8(sp)	! block 34
	lw	s2, -4(sp)	! block 34
	ret
bge_else.22237:
	lw	s0, -12(sp)	! block 23
	lw	s1, -8(sp)	! block 23
	lw	s2, -4(sp)	! block 23
	ret
bge_else.22224:
	lw	s0, -12(sp)	! block 3
	lw	s1, -8(sp)	! block 3
	lw	s2, -4(sp)	! block 3
	ret
setup_rect_reflection.3007:
	fsw	f15, -4(sp)	! block 1
	fsw	f14, -8(sp)	! block 1
	fsw	f13, -12(sp)	! block 1
	fsw	f12, -16(sp)	! block 1
	fsw	f11, -20(sp)	! block 1
	sw	s2, -24(sp)	! block 1
	sw	s1, -28(sp)	! block 1
	sw	s0, -32(sp)	! block 1
	lw	t2, 24(t6)	! block 1
	sw	t2, -36(sp)	! block 1
	lw	t2, 20(t6)	! block 1
	sw	t2, -40(sp)	! block 1
	lw	t2, 16(t6)	! block 1
	sw	t2, -44(sp)	! block 1
	lw	t2, 12(t6)	! block 1
	sw	t2, -48(sp)	! block 1
	lw	s2, 8(t6)	! block 1
	lw	t2, 4(t6)	! block 1
	sw	t2, -52(sp)	! block 1
	slli	t0, t0, 2	! block 1
	sw	t0, -56(sp)	! block 1
	lw	t0, -44(sp)	! block 1
	lw	t0, 0(t0)	! block 1
	sw	t0, -60(sp)	! block 1
	la	tmp, l.14404
	flw	f0, 0(tmp)	! block 1
	lw	t0, 28(t1)	! block 1
	flw	f1, 0(t0)	! block 1
	fsub	f12, f0, f1	! block 1
	flw	f0, 0(s2)	! block 1
	fneg	f13, f0	! block 1
	flw	f0, 4(s2)	! block 1
	fneg	f14, f0	! block 1
	flw	f0, 8(s2)	! block 1
	fneg	f15, f0	! block 1
	lw	t0, -56(sp)	! block 1
	addi	t0, t0, 1	! block 1
	sw	t0, -64(sp)	! block 1
	flw	f11, 0(s2)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 72	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 72	! block 1
	mv	s1, t0	! block 1
	lw	t0, -48(sp)	! block 1
	lw	t0, 0(t0)	! block 1
	mv	t1, s1	! block 1
	subi	sp, sp, 72	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 72	! block 1
	sw	t0, -68(sp)	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 8	! block 1
	lw	t1, -68(sp)	! block 1
	sw	t1, 4(t0)	! block 1
	sw	s1, 0(t0)	! block 1
	sw	t0, -72(sp)	! block 1
	fsw	f11, 0(s1)	! block 1
	fsw	f14, 4(s1)	! block 1
	fsw	f15, 8(s1)	! block 1
	li	t1, 0	! block 1
	lw	t0, -48(sp)	! block 1
	lw	t0, 0(t0)	! block 1
	li	t3, 1	! block 1
	subi	s0, t0, 1	! block 1
	blt	s0, t1, bge_else.22252
	slli	t1, s0, 2	! block 2
	lw	t0, -40(sp)	! block 2
	add	t0, t0, t1	! block 2
	lw	t1, 0(t0)	! block 2
	lw	t2, 4(t1)	! block 2
	bne	t2, t3, beq_else.22254
	mv	t0, s1	! block 4
	subi	sp, sp, 80	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, setup_rect_table.2762	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 80	! block 4
	slli	t2, s0, 2	! block 4
	lw	t1, -68(sp)	! block 4
	add	t1, t1, t2	! block 4
	sw	t0, 0(t1)	! block 4
	jal	zero, beq_cont.22255
beq_else.22254:
	li	t0, 2	! block 5
	bne	t2, t0, beq_else.22256
	mv	t0, s1	! block 6
	subi	sp, sp, 80	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, setup_surface_table.2765	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 80	! block 6
	slli	t2, s0, 2	! block 6
	lw	t1, -68(sp)	! block 6
	add	t1, t1, t2	! block 6
	sw	t0, 0(t1)	! block 6
	jal	zero, beq_cont.22257
beq_else.22256:
	mv	t0, s1	! block 7
	subi	sp, sp, 80	! block 7
	sw	ra, 0(sp)	! block 7
	jal	ra, setup_second_table.2768	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 80	! block 7
	slli	t2, s0, 2	! block 7
	lw	t1, -68(sp)	! block 7
	add	t1, t1, t2	! block 7
	sw	t0, 0(t1)	! block 7
beq_cont.22257:
beq_cont.22255:
	subi	t1, s0, 1	! block 9
	lw	t6, -52(sp)	! block 9
	lw	t0, -72(sp)	! block 9
	subi	sp, sp, 80	! block 9
	sw	ra, 0(sp)	! block 9
	lw	tmp, 0(t6)	! block 9
	jalr	ra, tmp, 0	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 80	! block 9
	jal	zero, bge_cont.22253
bge_else.22252:
bge_cont.22253:
	mv	t0, hp	! block 10
	addi	hp, hp, 16	! block 10
	fsw	f12, 8(t0)	! block 10
	lw	t1, -72(sp)	! block 10
	sw	t1, 4(t0)	! block 10
	lw	t1, -64(sp)	! block 10
	sw	t1, 0(t0)	! block 10
	lw	t1, -60(sp)	! block 10
	slli	t2, t1, 2	! block 10
	lw	t1, -36(sp)	! block 10
	add	t1, t1, t2	! block 10
	sw	t0, 0(t1)	! block 10
	lw	t0, -60(sp)	! block 10
	addi	t0, t0, 1	! block 10
	sw	t0, -76(sp)	! block 10
	lw	t0, -56(sp)	! block 10
	addi	t0, t0, 2	! block 10
	sw	t0, -80(sp)	! block 10
	flw	f11, 4(s2)	! block 10
	li	t0, 3	! block 10
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 10
	subi	sp, sp, 88	! block 10
	sw	ra, 0(sp)	! block 10
	jal	ra, min_caml_create_float_array	! block 10
	lw	ra, 0(sp)	! block 10
	addi	sp, sp, 88	! block 10
	mv	s1, t0	! block 10
	lw	t0, -48(sp)	! block 10
	lw	t0, 0(t0)	! block 10
	mv	t1, s1	! block 10
	subi	sp, sp, 88	! block 10
	sw	ra, 0(sp)	! block 10
	jal	ra, min_caml_create_array	! block 10
	lw	ra, 0(sp)	! block 10
	addi	sp, sp, 88	! block 10
	sw	t0, -84(sp)	! block 10
	mv	t0, hp	! block 10
	addi	hp, hp, 8	! block 10
	lw	t1, -84(sp)	! block 10
	sw	t1, 4(t0)	! block 10
	sw	s1, 0(t0)	! block 10
	sw	t0, -88(sp)	! block 10
	fsw	f13, 0(s1)	! block 10
	fsw	f11, 4(s1)	! block 10
	fsw	f15, 8(s1)	! block 10
	li	t1, 0	! block 10
	lw	t0, -48(sp)	! block 10
	lw	t0, 0(t0)	! block 10
	li	t3, 1	! block 10
	subi	s0, t0, 1	! block 10
	blt	s0, t1, bge_else.22258
	slli	t1, s0, 2	! block 11
	lw	t0, -40(sp)	! block 11
	add	t0, t0, t1	! block 11
	lw	t1, 0(t0)	! block 11
	lw	t2, 4(t1)	! block 11
	bne	t2, t3, beq_else.22260
	mv	t0, s1	! block 13
	subi	sp, sp, 96	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, setup_rect_table.2762	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 96	! block 13
	slli	t2, s0, 2	! block 13
	lw	t1, -84(sp)	! block 13
	add	t1, t1, t2	! block 13
	sw	t0, 0(t1)	! block 13
	jal	zero, beq_cont.22261
beq_else.22260:
	li	t0, 2	! block 14
	bne	t2, t0, beq_else.22262
	mv	t0, s1	! block 15
	subi	sp, sp, 96	! block 15
	sw	ra, 0(sp)	! block 15
	jal	ra, setup_surface_table.2765	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 96	! block 15
	slli	t2, s0, 2	! block 15
	lw	t1, -84(sp)	! block 15
	add	t1, t1, t2	! block 15
	sw	t0, 0(t1)	! block 15
	jal	zero, beq_cont.22263
beq_else.22262:
	mv	t0, s1	! block 16
	subi	sp, sp, 96	! block 16
	sw	ra, 0(sp)	! block 16
	jal	ra, setup_second_table.2768	! block 16
	lw	ra, 0(sp)	! block 16
	addi	sp, sp, 96	! block 16
	slli	t2, s0, 2	! block 16
	lw	t1, -84(sp)	! block 16
	add	t1, t1, t2	! block 16
	sw	t0, 0(t1)	! block 16
beq_cont.22263:
beq_cont.22261:
	subi	t1, s0, 1	! block 18
	lw	t6, -52(sp)	! block 18
	lw	t0, -88(sp)	! block 18
	subi	sp, sp, 96	! block 18
	sw	ra, 0(sp)	! block 18
	lw	tmp, 0(t6)	! block 18
	jalr	ra, tmp, 0	! block 18
	lw	ra, 0(sp)	! block 18
	addi	sp, sp, 96	! block 18
	jal	zero, bge_cont.22259
bge_else.22258:
bge_cont.22259:
	mv	t0, hp	! block 19
	addi	hp, hp, 16	! block 19
	fsw	f12, 8(t0)	! block 19
	lw	t1, -88(sp)	! block 19
	sw	t1, 4(t0)	! block 19
	lw	t1, -80(sp)	! block 19
	sw	t1, 0(t0)	! block 19
	lw	t1, -76(sp)	! block 19
	slli	t2, t1, 2	! block 19
	lw	t1, -36(sp)	! block 19
	add	t1, t1, t2	! block 19
	sw	t0, 0(t1)	! block 19
	lw	t0, -60(sp)	! block 19
	addi	t0, t0, 2	! block 19
	sw	t0, -92(sp)	! block 19
	li	t0, 3	! block 19
	lw	t1, -56(sp)	! block 19
	addi	t1, t1, 3	! block 19
	sw	t1, -96(sp)	! block 19
	flw	f11, 8(s2)	! block 19
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 19
	subi	sp, sp, 104	! block 19
	sw	ra, 0(sp)	! block 19
	jal	ra, min_caml_create_float_array	! block 19
	lw	ra, 0(sp)	! block 19
	addi	sp, sp, 104	! block 19
	mv	s1, t0	! block 19
	lw	t0, -48(sp)	! block 19
	lw	t0, 0(t0)	! block 19
	mv	t1, s1	! block 19
	subi	sp, sp, 104	! block 19
	sw	ra, 0(sp)	! block 19
	jal	ra, min_caml_create_array	! block 19
	lw	ra, 0(sp)	! block 19
	addi	sp, sp, 104	! block 19
	mv	s2, t0	! block 19
	mv	t0, hp	! block 19
	addi	hp, hp, 8	! block 19
	sw	s2, 4(t0)	! block 19
	sw	s1, 0(t0)	! block 19
	sw	t0, -100(sp)	! block 19
	fsw	f13, 0(s1)	! block 19
	fsw	f14, 4(s1)	! block 19
	fsw	f11, 8(s1)	! block 19
	li	t1, 0	! block 19
	lw	t0, -48(sp)	! block 19
	lw	t0, 0(t0)	! block 19
	li	t3, 1	! block 19
	subi	s0, t0, 1	! block 19
	blt	s0, t1, bge_else.22264
	slli	t1, s0, 2	! block 20
	lw	t0, -40(sp)	! block 20
	add	t0, t0, t1	! block 20
	lw	t1, 0(t0)	! block 20
	lw	t2, 4(t1)	! block 20
	bne	t2, t3, beq_else.22266
	mv	t0, s1	! block 22
	subi	sp, sp, 104	! block 22
	sw	ra, 0(sp)	! block 22
	jal	ra, setup_rect_table.2762	! block 22
	lw	ra, 0(sp)	! block 22
	addi	sp, sp, 104	! block 22
	slli	t1, s0, 2	! block 22
	add	t1, s2, t1	! block 22
	sw	t0, 0(t1)	! block 22
	jal	zero, beq_cont.22267
beq_else.22266:
	li	t0, 2	! block 23
	bne	t2, t0, beq_else.22268
	mv	t0, s1	! block 24
	subi	sp, sp, 104	! block 24
	sw	ra, 0(sp)	! block 24
	jal	ra, setup_surface_table.2765	! block 24
	lw	ra, 0(sp)	! block 24
	addi	sp, sp, 104	! block 24
	slli	t1, s0, 2	! block 24
	add	t1, s2, t1	! block 24
	sw	t0, 0(t1)	! block 24
	jal	zero, beq_cont.22269
beq_else.22268:
	mv	t0, s1	! block 25
	subi	sp, sp, 104	! block 25
	sw	ra, 0(sp)	! block 25
	jal	ra, setup_second_table.2768	! block 25
	lw	ra, 0(sp)	! block 25
	addi	sp, sp, 104	! block 25
	slli	t1, s0, 2	! block 25
	add	t1, s2, t1	! block 25
	sw	t0, 0(t1)	! block 25
beq_cont.22269:
beq_cont.22267:
	subi	t1, s0, 1	! block 27
	lw	t6, -52(sp)	! block 27
	lw	t0, -100(sp)	! block 27
	subi	sp, sp, 104	! block 27
	sw	ra, 0(sp)	! block 27
	lw	tmp, 0(t6)	! block 27
	jalr	ra, tmp, 0	! block 27
	lw	ra, 0(sp)	! block 27
	addi	sp, sp, 104	! block 27
	jal	zero, bge_cont.22265
bge_else.22264:
bge_cont.22265:
	mv	t0, hp	! block 28
	addi	hp, hp, 16	! block 28
	fsw	f12, 8(t0)	! block 28
	lw	t1, -100(sp)	! block 28
	sw	t1, 4(t0)	! block 28
	lw	t1, -96(sp)	! block 28
	sw	t1, 0(t0)	! block 28
	lw	t1, -92(sp)	! block 28
	slli	t2, t1, 2	! block 28
	lw	t1, -36(sp)	! block 28
	add	t1, t1, t2	! block 28
	sw	t0, 0(t1)	! block 28
	lw	t0, -60(sp)	! block 28
	addi	t1, t0, 3	! block 28
	lw	t0, -44(sp)	! block 28
	sw	t1, 0(t0)	! block 28
	flw	f11, -20(sp)	! block 28
	flw	f12, -16(sp)	! block 28
	flw	f13, -12(sp)	! block 28
	flw	f14, -8(sp)	! block 28
	flw	f15, -4(sp)	! block 28
	lw	s0, -32(sp)	! block 28
	lw	s1, -28(sp)	! block 28
	lw	s2, -24(sp)	! block 28
	ret
setup_surface_reflection.3010:
	fsw	f15, -4(sp)	! block 1
	fsw	f14, -8(sp)	! block 1
	fsw	f13, -12(sp)	! block 1
	fsw	f12, -16(sp)	! block 1
	sw	s2, -20(sp)	! block 1
	sw	s1, -24(sp)	! block 1
	sw	s0, -28(sp)	! block 1
	lw	t2, 24(t6)	! block 1
	sw	t2, -32(sp)	! block 1
	lw	t2, 20(t6)	! block 1
	sw	t2, -36(sp)	! block 1
	lw	t2, 16(t6)	! block 1
	sw	t2, -40(sp)	! block 1
	lw	s0, 12(t6)	! block 1
	lw	t2, 8(t6)	! block 1
	lw	t3, 4(t6)	! block 1
	sw	t3, -44(sp)	! block 1
	slli	t0, t0, 2	! block 1
	addi	t0, t0, 1	! block 1
	sw	t0, -48(sp)	! block 1
	lw	t0, -40(sp)	! block 1
	lw	t0, 0(t0)	! block 1
	sw	t0, -52(sp)	! block 1
	la	tmp, l.14404
	flw	f0, 0(tmp)	! block 1
	lw	t0, 28(t1)	! block 1
	flw	f1, 0(t0)	! block 1
	fsub	f15, f0, f1	! block 1
	lw	t0, 16(t1)	! block 1
	flw	f2, 0(t2)	! block 1
	flw	f0, 0(t0)	! block 1
	fmul	f0, f2, f0	! block 1
	flw	f3, 4(t2)	! block 1
	flw	f1, 4(t0)	! block 1
	fmul	f1, f3, f1	! block 1
	fadd	f0, f0, f1	! block 1
	flw	f4, 8(t2)	! block 1
	flw	f1, 8(t0)	! block 1
	fmul	f1, f4, f1	! block 1
	fadd	f5, f0, f1	! block 1
	la	tmp, l.14405
	flw	f1, 0(tmp)	! block 1
	lw	t0, 16(t1)	! block 1
	flw	f0, 0(t0)	! block 1
	fmul	f0, f1, f0	! block 1
	fmul	f0, f0, f5	! block 1
	fsub	f12, f0, f2	! block 1
	lw	t0, 16(t1)	! block 1
	flw	f0, 4(t0)	! block 1
	fmul	f0, f1, f0	! block 1
	fmul	f0, f0, f5	! block 1
	fsub	f13, f0, f3	! block 1
	lw	t0, 16(t1)	! block 1
	flw	f0, 8(t0)	! block 1
	fmul	f0, f1, f0	! block 1
	fmul	f0, f0, f5	! block 1
	fsub	f14, f0, f4	! block 1
	li	t0, 3	! block 1
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 56	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 56	! block 1
	mv	s1, t0	! block 1
	lw	t0, 0(s0)	! block 1
	mv	t1, s1	! block 1
	subi	sp, sp, 56	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 56	! block 1
	mv	s2, t0	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 8	! block 1
	sw	s2, 4(t0)	! block 1
	sw	s1, 0(t0)	! block 1
	sw	t0, -56(sp)	! block 1
	fsw	f12, 0(s1)	! block 1
	fsw	f13, 4(s1)	! block 1
	fsw	f14, 8(s1)	! block 1
	li	t0, 0	! block 1
	lw	t1, 0(s0)	! block 1
	li	t3, 1	! block 1
	subi	s0, t1, 1	! block 1
	blt	s0, t0, bge_else.22270
	slli	t1, s0, 2	! block 2
	lw	t0, -36(sp)	! block 2
	add	t0, t0, t1	! block 2
	lw	t1, 0(t0)	! block 2
	lw	t2, 4(t1)	! block 2
	bne	t2, t3, beq_else.22272
	mv	t0, s1	! block 4
	subi	sp, sp, 64	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, setup_rect_table.2762	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 64	! block 4
	slli	t1, s0, 2	! block 4
	add	t1, s2, t1	! block 4
	sw	t0, 0(t1)	! block 4
	jal	zero, beq_cont.22273
beq_else.22272:
	li	t0, 2	! block 5
	bne	t2, t0, beq_else.22274
	mv	t0, s1	! block 6
	subi	sp, sp, 64	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, setup_surface_table.2765	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 64	! block 6
	slli	t1, s0, 2	! block 6
	add	t1, s2, t1	! block 6
	sw	t0, 0(t1)	! block 6
	jal	zero, beq_cont.22275
beq_else.22274:
	mv	t0, s1	! block 7
	subi	sp, sp, 64	! block 7
	sw	ra, 0(sp)	! block 7
	jal	ra, setup_second_table.2768	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 64	! block 7
	slli	t1, s0, 2	! block 7
	add	t1, s2, t1	! block 7
	sw	t0, 0(t1)	! block 7
beq_cont.22275:
beq_cont.22273:
	subi	t1, s0, 1	! block 9
	lw	t6, -44(sp)	! block 9
	lw	t0, -56(sp)	! block 9
	subi	sp, sp, 64	! block 9
	sw	ra, 0(sp)	! block 9
	lw	tmp, 0(t6)	! block 9
	jalr	ra, tmp, 0	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 64	! block 9
	jal	zero, bge_cont.22271
bge_else.22270:
bge_cont.22271:
	mv	t0, hp	! block 10
	addi	hp, hp, 16	! block 10
	fsw	f15, 8(t0)	! block 10
	lw	t1, -56(sp)	! block 10
	sw	t1, 4(t0)	! block 10
	lw	t1, -48(sp)	! block 10
	sw	t1, 0(t0)	! block 10
	lw	t1, -52(sp)	! block 10
	slli	t2, t1, 2	! block 10
	lw	t1, -32(sp)	! block 10
	add	t1, t1, t2	! block 10
	sw	t0, 0(t1)	! block 10
	lw	t0, -52(sp)	! block 10
	addi	t1, t0, 1	! block 10
	lw	t0, -40(sp)	! block 10
	sw	t1, 0(t0)	! block 10
	flw	f12, -16(sp)	! block 10
	flw	f13, -12(sp)	! block 10
	flw	f14, -8(sp)	! block 10
	flw	f15, -4(sp)	! block 10
	lw	s0, -28(sp)	! block 10
	lw	s1, -24(sp)	! block 10
	lw	s2, -20(sp)	! block 10
	ret
rt.3015:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
	sw	t2, -16(sp)	! block 1
	lw	t2, 108(t6)	! block 1
	sw	t2, -20(sp)	! block 1
	lw	t2, 104(t6)	! block 1
	sw	t2, -24(sp)	! block 1
	lw	t2, 100(t6)	! block 1
	sw	t2, -28(sp)	! block 1
	lw	t2, 96(t6)	! block 1
	sw	t2, -32(sp)	! block 1
	lw	t2, 92(t6)	! block 1
	sw	t2, -36(sp)	! block 1
	lw	t2, 88(t6)	! block 1
	sw	t2, -40(sp)	! block 1
	lw	t2, 84(t6)	! block 1
	sw	t2, -44(sp)	! block 1
	lw	t2, 80(t6)	! block 1
	sw	t2, -48(sp)	! block 1
	lw	t2, 76(t6)	! block 1
	sw	t2, -52(sp)	! block 1
	lw	t2, 72(t6)	! block 1
	sw	t2, -56(sp)	! block 1
	lw	t2, 68(t6)	! block 1
	sw	t2, -60(sp)	! block 1
	lw	t2, 64(t6)	! block 1
	sw	t2, -64(sp)	! block 1
	lw	t2, 60(t6)	! block 1
	sw	t2, -68(sp)	! block 1
	lw	t2, 56(t6)	! block 1
	sw	t2, -72(sp)	! block 1
	lw	t2, 52(t6)	! block 1
	sw	t2, -76(sp)	! block 1
	lw	t2, 48(t6)	! block 1
	sw	t2, -80(sp)	! block 1
	lw	t2, 44(t6)	! block 1
	sw	t2, -84(sp)	! block 1
	lw	t2, 40(t6)	! block 1
	sw	t2, -88(sp)	! block 1
	lw	t2, 36(t6)	! block 1
	sw	t2, -92(sp)	! block 1
	lw	t2, 32(t6)	! block 1
	sw	t2, -96(sp)	! block 1
	lw	t2, 28(t6)	! block 1
	sw	t2, -100(sp)	! block 1
	lw	t2, 24(t6)	! block 1
	sw	t2, -104(sp)	! block 1
	lw	s1, 20(t6)	! block 1
	lw	t2, 16(t6)	! block 1
	sw	t2, -108(sp)	! block 1
	lw	t2, 12(t6)	! block 1
	sw	t2, -112(sp)	! block 1
	lw	t2, 8(t6)	! block 1
	sw	t2, -116(sp)	! block 1
	lw	t2, 4(t6)	! block 1
	sw	t2, -120(sp)	! block 1
	sw	t0, 0(s1)	! block 1
	sw	t1, 4(s1)	! block 1
	li	t2, 1	! block 1
	sra	t3, t0, t2	! block 1
	lw	t2, -108(sp)	! block 1
	sw	t3, 0(t2)	! block 1
	li	t2, 1	! block 1
	sra	t2, t1, t2	! block 1
	lw	t1, -108(sp)	! block 1
	sw	t2, 4(t1)	! block 1
	la	tmp, l.16476
	flw	f0, 0(tmp)	! block 1
	itof	f1, t0	! block 1
	finv	f1, f1	! block 1
	fmul	f0, f0, f1	! block 1
	lw	t0, -44(sp)	! block 1
	fsw	f0, 0(t0)	! block 1
	lw	t0, 0(s1)	! block 1
	sw	t0, -124(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 128	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 128	! block 1
	sw	t0, -128(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 136	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 136	! block 1
	mv	t1, t0	! block 1
	li	t0, 5	! block 1
	subi	sp, sp, 136	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 136	! block 1
	mv	s0, t0	! block 1
	li	t0, 3	! block 1
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 136	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 136	! block 1
	sw	t0, 4(s0)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 136	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 136	! block 1
	sw	t0, 8(s0)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 136	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 136	! block 1
	sw	t0, 12(s0)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 136	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 136	! block 1
	sw	t0, 16(s0)	! block 1
	li	t0, 5	! block 1
	li	t1, 0	! block 1
	subi	sp, sp, 136	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 136	! block 1
	sw	t0, -132(sp)	! block 1
	li	t0, 5	! block 1
	li	t1, 0	! block 1
	subi	sp, sp, 136	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 136	! block 1
	sw	t0, -136(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 144	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 144	! block 1
	mv	t1, t0	! block 1
	li	t0, 5	! block 1
	subi	sp, sp, 144	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 144	! block 1
	mv	s2, t0	! block 1
	li	t0, 3	! block 1
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 144	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 144	! block 1
	sw	t0, 4(s2)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 144	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 144	! block 1
	sw	t0, 8(s2)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 144	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 144	! block 1
	sw	t0, 12(s2)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 144	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 144	! block 1
	sw	t0, 16(s2)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 144	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 144	! block 1
	mv	t1, t0	! block 1
	li	t0, 5	! block 1
	subi	sp, sp, 144	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 144	! block 1
	sw	t0, -140(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 144	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 144	! block 1
	lw	t1, -140(sp)	! block 1
	sw	t0, 4(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 144	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 144	! block 1
	lw	t1, -140(sp)	! block 1
	sw	t0, 8(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 144	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 144	! block 1
	lw	t1, -140(sp)	! block 1
	sw	t0, 12(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 144	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 144	! block 1
	lw	t1, -140(sp)	! block 1
	sw	t0, 16(t1)	! block 1
	li	t0, 1	! block 1
	li	t1, 0	! block 1
	subi	sp, sp, 144	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 144	! block 1
	sw	t0, -144(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 152	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 152	! block 1
	mv	t1, t0	! block 1
	li	t0, 5	! block 1
	subi	sp, sp, 152	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 152	! block 1
	sw	t0, -148(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 152	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 152	! block 1
	lw	t1, -148(sp)	! block 1
	sw	t0, 4(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 152	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 152	! block 1
	lw	t1, -148(sp)	! block 1
	sw	t0, 8(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 152	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 152	! block 1
	lw	t1, -148(sp)	! block 1
	sw	t0, 12(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 152	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 152	! block 1
	lw	t1, -148(sp)	! block 1
	sw	t0, 16(t1)	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 32	! block 1
	lw	t0, -148(sp)	! block 1
	sw	t0, 28(t1)	! block 1
	lw	t0, -144(sp)	! block 1
	sw	t0, 24(t1)	! block 1
	lw	t0, -140(sp)	! block 1
	sw	t0, 20(t1)	! block 1
	sw	s2, 16(t1)	! block 1
	lw	t0, -136(sp)	! block 1
	sw	t0, 12(t1)	! block 1
	lw	t0, -132(sp)	! block 1
	sw	t0, 8(t1)	! block 1
	sw	s0, 4(t1)	! block 1
	lw	t0, -128(sp)	! block 1
	sw	t0, 0(t1)	! block 1
	lw	t0, -124(sp)	! block 1
	subi	sp, sp, 152	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 152	! block 1
	lw	t1, 0(s1)	! block 1
	subi	t1, t1, 2	! block 1
	subi	sp, sp, 152	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, init_line_elements.2959	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 152	! block 1
	sw	t0, -152(sp)	! block 1
	lw	t0, 0(s1)	! block 1
	sw	t0, -156(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 160	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 160	! block 1
	sw	t0, -160(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 168	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 168	! block 1
	mv	t1, t0	! block 1
	li	t0, 5	! block 1
	subi	sp, sp, 168	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 168	! block 1
	mv	s0, t0	! block 1
	li	t0, 3	! block 1
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 168	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 168	! block 1
	sw	t0, 4(s0)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 168	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 168	! block 1
	sw	t0, 8(s0)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 168	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 168	! block 1
	sw	t0, 12(s0)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 168	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 168	! block 1
	sw	t0, 16(s0)	! block 1
	li	t0, 5	! block 1
	li	t1, 0	! block 1
	subi	sp, sp, 168	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 168	! block 1
	sw	t0, -164(sp)	! block 1
	li	t0, 5	! block 1
	li	t1, 0	! block 1
	subi	sp, sp, 168	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 168	! block 1
	sw	t0, -168(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 176	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 176	! block 1
	mv	t1, t0	! block 1
	li	t0, 5	! block 1
	subi	sp, sp, 176	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 176	! block 1
	mv	s2, t0	! block 1
	li	t0, 3	! block 1
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 176	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 176	! block 1
	sw	t0, 4(s2)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 176	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 176	! block 1
	sw	t0, 8(s2)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 176	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 176	! block 1
	sw	t0, 12(s2)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 176	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 176	! block 1
	sw	t0, 16(s2)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 176	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 176	! block 1
	mv	t1, t0	! block 1
	li	t0, 5	! block 1
	subi	sp, sp, 176	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 176	! block 1
	sw	t0, -172(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 176	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 176	! block 1
	lw	t1, -172(sp)	! block 1
	sw	t0, 4(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 176	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 176	! block 1
	lw	t1, -172(sp)	! block 1
	sw	t0, 8(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 176	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 176	! block 1
	lw	t1, -172(sp)	! block 1
	sw	t0, 12(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 176	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 176	! block 1
	lw	t1, -172(sp)	! block 1
	sw	t0, 16(t1)	! block 1
	li	t0, 1	! block 1
	li	t1, 0	! block 1
	subi	sp, sp, 176	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 176	! block 1
	sw	t0, -176(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 184	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 184	! block 1
	mv	t1, t0	! block 1
	li	t0, 5	! block 1
	subi	sp, sp, 184	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 184	! block 1
	sw	t0, -180(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 184	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 184	! block 1
	lw	t1, -180(sp)	! block 1
	sw	t0, 4(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 184	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 184	! block 1
	lw	t1, -180(sp)	! block 1
	sw	t0, 8(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 184	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 184	! block 1
	lw	t1, -180(sp)	! block 1
	sw	t0, 12(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 184	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 184	! block 1
	lw	t1, -180(sp)	! block 1
	sw	t0, 16(t1)	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 32	! block 1
	lw	t0, -180(sp)	! block 1
	sw	t0, 28(t1)	! block 1
	lw	t0, -176(sp)	! block 1
	sw	t0, 24(t1)	! block 1
	lw	t0, -172(sp)	! block 1
	sw	t0, 20(t1)	! block 1
	sw	s2, 16(t1)	! block 1
	lw	t0, -168(sp)	! block 1
	sw	t0, 12(t1)	! block 1
	lw	t0, -164(sp)	! block 1
	sw	t0, 8(t1)	! block 1
	sw	s0, 4(t1)	! block 1
	lw	t0, -160(sp)	! block 1
	sw	t0, 0(t1)	! block 1
	lw	t0, -156(sp)	! block 1
	subi	sp, sp, 184	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 184	! block 1
	lw	t1, 0(s1)	! block 1
	subi	t1, t1, 2	! block 1
	subi	sp, sp, 184	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, init_line_elements.2959	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 184	! block 1
	sw	t0, -184(sp)	! block 1
	lw	t0, 0(s1)	! block 1
	sw	t0, -188(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 192	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 192	! block 1
	sw	t0, -192(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 200	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 200	! block 1
	mv	t1, t0	! block 1
	li	t0, 5	! block 1
	subi	sp, sp, 200	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 200	! block 1
	mv	s0, t0	! block 1
	li	t0, 3	! block 1
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 200	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 200	! block 1
	sw	t0, 4(s0)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 200	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 200	! block 1
	sw	t0, 8(s0)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 200	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 200	! block 1
	sw	t0, 12(s0)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 200	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 200	! block 1
	sw	t0, 16(s0)	! block 1
	li	t0, 5	! block 1
	li	t1, 0	! block 1
	subi	sp, sp, 200	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 200	! block 1
	sw	t0, -196(sp)	! block 1
	li	t0, 5	! block 1
	li	t1, 0	! block 1
	subi	sp, sp, 200	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 200	! block 1
	sw	t0, -200(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 208	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 208	! block 1
	mv	t1, t0	! block 1
	li	t0, 5	! block 1
	subi	sp, sp, 208	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 208	! block 1
	mv	s2, t0	! block 1
	li	t0, 3	! block 1
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 208	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 208	! block 1
	sw	t0, 4(s2)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 208	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 208	! block 1
	sw	t0, 8(s2)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 208	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 208	! block 1
	sw	t0, 12(s2)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 208	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 208	! block 1
	sw	t0, 16(s2)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 208	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 208	! block 1
	mv	t1, t0	! block 1
	li	t0, 5	! block 1
	subi	sp, sp, 208	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 208	! block 1
	sw	t0, -204(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 208	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 208	! block 1
	lw	t1, -204(sp)	! block 1
	sw	t0, 4(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 208	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 208	! block 1
	lw	t1, -204(sp)	! block 1
	sw	t0, 8(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 208	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 208	! block 1
	lw	t1, -204(sp)	! block 1
	sw	t0, 12(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 208	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 208	! block 1
	lw	t1, -204(sp)	! block 1
	sw	t0, 16(t1)	! block 1
	li	t0, 1	! block 1
	li	t1, 0	! block 1
	subi	sp, sp, 208	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 208	! block 1
	sw	t0, -208(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 216	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 216	! block 1
	mv	t1, t0	! block 1
	li	t0, 5	! block 1
	subi	sp, sp, 216	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 216	! block 1
	sw	t0, -212(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 216	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 216	! block 1
	lw	t1, -212(sp)	! block 1
	sw	t0, 4(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 216	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 216	! block 1
	lw	t1, -212(sp)	! block 1
	sw	t0, 8(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 216	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 216	! block 1
	lw	t1, -212(sp)	! block 1
	sw	t0, 12(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 216	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 216	! block 1
	lw	t1, -212(sp)	! block 1
	sw	t0, 16(t1)	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 32	! block 1
	lw	t0, -212(sp)	! block 1
	sw	t0, 28(t1)	! block 1
	lw	t0, -208(sp)	! block 1
	sw	t0, 24(t1)	! block 1
	lw	t0, -204(sp)	! block 1
	sw	t0, 20(t1)	! block 1
	sw	s2, 16(t1)	! block 1
	lw	t0, -200(sp)	! block 1
	sw	t0, 12(t1)	! block 1
	lw	t0, -196(sp)	! block 1
	sw	t0, 8(t1)	! block 1
	sw	s0, 4(t1)	! block 1
	lw	t0, -192(sp)	! block 1
	sw	t0, 0(t1)	! block 1
	lw	t0, -188(sp)	! block 1
	subi	sp, sp, 216	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 216	! block 1
	lw	t1, 0(s1)	! block 1
	subi	t1, t1, 2	! block 1
	subi	sp, sp, 216	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, init_line_elements.2959	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 216	! block 1
	mv	s0, t0	! block 1
	lw	t6, -52(sp)	! block 1
	subi	sp, sp, 216	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 216	! block 1
	lw	t6, -64(sp)	! block 1
	subi	sp, sp, 216	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 216	! block 1
	li	s2, 0	! block 1
	lw	t6, -60(sp)	! block 1
	mv	t0, s2	! block 1
	subi	sp, sp, 216	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 216	! block 1
	li	t1, 0	! block 1
	bne	t0, t1, beq_else.22276
	lw	t0, -84(sp)	! block 2
	sw	s2, 0(t0)	! block 2
	jal	zero, beq_cont.22277
beq_else.22276:
	li	t0, 1	! block 3
	lw	t6, -56(sp)	! block 3
	subi	sp, sp, 216	! block 3
	sw	ra, 0(sp)	! block 3
	lw	tmp, 0(t6)	! block 3
	jalr	ra, tmp, 0	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 216	! block 3
beq_cont.22277:
	li	t0, 0	! block 4
	lw	t6, -68(sp)	! block 4
	subi	sp, sp, 216	! block 4
	sw	ra, 0(sp)	! block 4
	lw	tmp, 0(t6)	! block 4
	jalr	ra, tmp, 0	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 216	! block 4
	li	t0, 0	! block 4
	subi	sp, sp, 216	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, read_or_network.2672	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 216	! block 4
	lw	t1, -76(sp)	! block 4
	sw	t0, 0(t1)	! block 4
	li	t0, 80	! block 4
	print_char	t0	! block 4
	lw	t0, -16(sp)	! block 4
	addi	t0, t0, 48	! block 4
	print_char	t0	! block 4
	li	t0, 10	! block 4
	print_char	t0	! block 4
	lw	t0, 0(s1)	! block 4
	subi	sp, sp, 216	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, print_int.2506	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 216	! block 4
	li	t0, 32	! block 4
	print_char	t0	! block 4
	lw	t0, 4(s1)	! block 4
	subi	sp, sp, 216	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, print_int.2506	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 216	! block 4
	li	t0, 32	! block 4
	print_char	t0	! block 4
	li	t0, 255	! block 4
	subi	sp, sp, 216	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, print_int.2506	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 216	! block 4
	li	t0, 10	! block 4
	print_char	t0	! block 4
	li	t0, 4	! block 4
	lw	t6, -116(sp)	! block 4
	subi	sp, sp, 216	! block 4
	sw	ra, 0(sp)	! block 4
	lw	tmp, 0(t6)	! block 4
	jalr	ra, tmp, 0	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 216	! block 4
	li	t0, 9	! block 4
	li	t1, 0	! block 4
	lw	t6, -120(sp)	! block 4
	mv	t2, t1	! block 4
	subi	sp, sp, 216	! block 4
	sw	ra, 0(sp)	! block 4
	lw	tmp, 0(t6)	! block 4
	jalr	ra, tmp, 0	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 216	! block 4
	lw	t0, -112(sp)	! block 4
	lw	t0, 16(t0)	! block 4
	sw	t0, -216(sp)	! block 4
	lw	t0, -216(sp)	! block 4
	lw	t0, 476(t0)	! block 4
	sw	t0, -220(sp)	! block 4
	li	t1, 0	! block 4
	lw	t0, -84(sp)	! block 4
	lw	t0, 0(t0)	! block 4
	li	t2, 1	! block 4
	subi	s2, t0, 1	! block 4
	blt	s2, t1, bge_else.22278
	slli	t1, s2, 2	! block 5
	lw	t0, -80(sp)	! block 5
	add	t0, t0, t1	! block 5
	lw	t1, 0(t0)	! block 5
	lw	t0, -220(sp)	! block 5
	lw	t0, 4(t0)	! block 5
	sw	t0, -224(sp)	! block 5
	lw	t0, -220(sp)	! block 5
	lw	t0, 0(t0)	! block 5
	lw	t3, 4(t1)	! block 5
	bne	t3, t2, beq_else.22280
	subi	sp, sp, 232	! block 7
	sw	ra, 0(sp)	! block 7
	jal	ra, setup_rect_table.2762	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 232	! block 7
	slli	t2, s2, 2	! block 7
	lw	t1, -224(sp)	! block 7
	add	t1, t1, t2	! block 7
	sw	t0, 0(t1)	! block 7
	jal	zero, beq_cont.22281
beq_else.22280:
	li	t2, 2	! block 8
	bne	t3, t2, beq_else.22282
	subi	sp, sp, 232	! block 9
	sw	ra, 0(sp)	! block 9
	jal	ra, setup_surface_table.2765	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 232	! block 9
	slli	t2, s2, 2	! block 9
	lw	t1, -224(sp)	! block 9
	add	t1, t1, t2	! block 9
	sw	t0, 0(t1)	! block 9
	jal	zero, beq_cont.22283
beq_else.22282:
	subi	sp, sp, 232	! block 10
	sw	ra, 0(sp)	! block 10
	jal	ra, setup_second_table.2768	! block 10
	lw	ra, 0(sp)	! block 10
	addi	sp, sp, 232	! block 10
	slli	t2, s2, 2	! block 10
	lw	t1, -224(sp)	! block 10
	add	t1, t1, t2	! block 10
	sw	t0, 0(t1)	! block 10
beq_cont.22283:
beq_cont.22281:
	subi	t1, s2, 1	! block 12
	lw	t6, -96(sp)	! block 12
	lw	t0, -220(sp)	! block 12
	subi	sp, sp, 232	! block 12
	sw	ra, 0(sp)	! block 12
	lw	tmp, 0(t6)	! block 12
	jalr	ra, tmp, 0	! block 12
	lw	ra, 0(sp)	! block 12
	addi	sp, sp, 232	! block 12
	jal	zero, bge_cont.22279
bge_else.22278:
bge_cont.22279:
	li	t1, 118	! block 13
	lw	t6, -104(sp)	! block 13
	lw	t0, -216(sp)	! block 13
	subi	sp, sp, 232	! block 13
	sw	ra, 0(sp)	! block 13
	lw	tmp, 0(t6)	! block 13
	jalr	ra, tmp, 0	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 232	! block 13
	lw	t0, -112(sp)	! block 13
	lw	t0, 12(t0)	! block 13
	li	t1, 119	! block 13
	lw	t6, -104(sp)	! block 13
	subi	sp, sp, 232	! block 13
	sw	ra, 0(sp)	! block 13
	lw	tmp, 0(t6)	! block 13
	jalr	ra, tmp, 0	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 232	! block 13
	li	t0, 2	! block 13
	lw	t6, -100(sp)	! block 13
	subi	sp, sp, 232	! block 13
	sw	ra, 0(sp)	! block 13
	lw	tmp, 0(t6)	! block 13
	jalr	ra, tmp, 0	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 232	! block 13
	lw	t0, -92(sp)	! block 13
	flw	f0, 0(t0)	! block 13
	lw	t0, -20(sp)	! block 13
	fsw	f0, 0(t0)	! block 13
	lw	t0, -92(sp)	! block 13
	flw	f0, 4(t0)	! block 13
	lw	t0, -20(sp)	! block 13
	fsw	f0, 4(t0)	! block 13
	lw	t0, -92(sp)	! block 13
	flw	f0, 8(t0)	! block 13
	lw	t0, -20(sp)	! block 13
	fsw	f0, 8(t0)	! block 13
	lw	t0, -84(sp)	! block 13
	lw	t0, 0(t0)	! block 13
	subi	t1, t0, 1	! block 13
	lw	t6, -96(sp)	! block 13
	lw	t0, -88(sp)	! block 13
	subi	sp, sp, 232	! block 13
	sw	ra, 0(sp)	! block 13
	lw	tmp, 0(t6)	! block 13
	jalr	ra, tmp, 0	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 232	! block 13
	li	t1, 0	! block 13
	lw	t0, -84(sp)	! block 13
	lw	t0, 0(t0)	! block 13
	subi	t0, t0, 1	! block 13
	blt	t0, t1, bge_else.22284
	slli	t2, t0, 2	! block 14
	lw	t1, -80(sp)	! block 14
	add	t1, t1, t2	! block 14
	lw	t1, 0(t1)	! block 14
	lw	t3, 8(t1)	! block 14
	li	t2, 2	! block 14
	bne	t3, t2, beq_else.22286
	lw	t2, 28(t1)	! block 16
	flw	f0, 0(t2)	! block 16
	la	tmp, l.14404
	flw	f1, 0(tmp)	! block 16
	fless	t2, f0, f1	! block 16
	li	t3, 0	! block 16
	bne	t2, t3, beq_else.22288
	jal	zero, beq_cont.22289
beq_else.22288:
	lw	t3, 4(t1)	! block 19
	li	t2, 1	! block 19
	bne	t3, t2, beq_else.22290
	lw	t6, -28(sp)	! block 20
	subi	sp, sp, 232	! block 20
	sw	ra, 0(sp)	! block 20
	lw	tmp, 0(t6)	! block 20
	jalr	ra, tmp, 0	! block 20
	lw	ra, 0(sp)	! block 20
	addi	sp, sp, 232	! block 20
	jal	zero, beq_cont.22291
beq_else.22290:
	li	t2, 2	! block 21
	bne	t3, t2, beq_else.22292
	lw	t6, -24(sp)	! block 22
	subi	sp, sp, 232	! block 22
	sw	ra, 0(sp)	! block 22
	lw	tmp, 0(t6)	! block 22
	jalr	ra, tmp, 0	! block 22
	lw	ra, 0(sp)	! block 22
	addi	sp, sp, 232	! block 22
	jal	zero, beq_cont.22293
beq_else.22292:
beq_cont.22293:
beq_cont.22291:
beq_cont.22289:
	jal	zero, beq_cont.22287
beq_else.22286:
beq_cont.22287:
	jal	zero, bge_cont.22285
bge_else.22284:
bge_cont.22285:
	li	t2, 0	! block 28
	lw	t0, -44(sp)	! block 28
	flw	f0, 0(t0)	! block 28
	lw	t0, -108(sp)	! block 28
	lw	t0, 4(t0)	! block 28
	sub	t0, t2, t0	! block 28
	itof	f1, t0	! block 28
	fmul	f2, f0, f1	! block 28
	lw	t0, -36(sp)	! block 28
	flw	f0, 0(t0)	! block 28
	fmul	f0, f0, f2	! block 28
	lw	t0, -32(sp)	! block 28
	flw	f1, 0(t0)	! block 28
	fadd	f0, f0, f1	! block 28
	lw	t0, -36(sp)	! block 28
	flw	f1, 4(t0)	! block 28
	fmul	f1, f1, f2	! block 28
	lw	t0, -32(sp)	! block 28
	flw	f3, 4(t0)	! block 28
	fadd	f1, f1, f3	! block 28
	lw	t0, -36(sp)	! block 28
	flw	f3, 8(t0)	! block 28
	fmul	f2, f3, f2	! block 28
	lw	t0, -32(sp)	! block 28
	flw	f3, 8(t0)	! block 28
	fadd	f2, f2, f3	! block 28
	lw	t0, 0(s1)	! block 28
	subi	t1, t0, 1	! block 28
	lw	t6, -72(sp)	! block 28
	lw	t0, -184(sp)	! block 28
	subi	sp, sp, 232	! block 28
	sw	ra, 0(sp)	! block 28
	lw	tmp, 0(t6)	! block 28
	jalr	ra, tmp, 0	! block 28
	lw	ra, 0(sp)	! block 28
	addi	sp, sp, 232	! block 28
	li	s2, 0	! block 28
	li	t2, 2	! block 28
	li	t1, 1	! block 28
	lw	t0, 4(s1)	! block 28
	blt	s2, t0, bge_else.22294
	lw	s0, -12(sp)	! block 29
	lw	s1, -8(sp)	! block 29
	lw	s2, -4(sp)	! block 29
	ret
bge_else.22294:
	subi	t0, t0, 1	! block 30
	blt	s2, t0, bge_else.22295
	jal	zero, bge_cont.22296
bge_else.22295:
	lw	t0, -44(sp)	! block 32
	flw	f0, 0(t0)	! block 32
	lw	t0, -108(sp)	! block 32
	lw	t0, 4(t0)	! block 32
	sub	t0, t1, t0	! block 32
	itof	f1, t0	! block 32
	fmul	f2, f0, f1	! block 32
	lw	t0, -36(sp)	! block 32
	flw	f0, 0(t0)	! block 32
	fmul	f0, f0, f2	! block 32
	lw	t0, -32(sp)	! block 32
	flw	f1, 0(t0)	! block 32
	fadd	f0, f0, f1	! block 32
	lw	t0, -36(sp)	! block 32
	flw	f1, 4(t0)	! block 32
	fmul	f1, f1, f2	! block 32
	lw	t0, -32(sp)	! block 32
	flw	f3, 4(t0)	! block 32
	fadd	f1, f1, f3	! block 32
	lw	t0, -36(sp)	! block 32
	flw	f3, 8(t0)	! block 32
	fmul	f2, f3, f2	! block 32
	lw	t0, -32(sp)	! block 32
	flw	f3, 8(t0)	! block 32
	fadd	f2, f2, f3	! block 32
	lw	t0, 0(s1)	! block 32
	subi	t1, t0, 1	! block 32
	lw	t6, -72(sp)	! block 32
	mv	t0, s0	! block 32
	subi	sp, sp, 232	! block 32
	sw	ra, 0(sp)	! block 32
	lw	tmp, 0(t6)	! block 32
	jalr	ra, tmp, 0	! block 32
	lw	ra, 0(sp)	! block 32
	addi	sp, sp, 232	! block 32
bge_cont.22296:
	li	t0, 0	! block 33
	lw	t6, -40(sp)	! block 33
	mv	t1, s2	! block 33
	lw	t2, -152(sp)	! block 33
	lw	t3, -184(sp)	! block 33
	mv	t4, s0	! block 33
	lw	t5, -16(sp)	! block 33
	subi	sp, sp, 232	! block 33
	sw	ra, 0(sp)	! block 33
	lw	tmp, 0(t6)	! block 33
	jalr	ra, tmp, 0	! block 33
	lw	ra, 0(sp)	! block 33
	addi	sp, sp, 232	! block 33
	li	t0, 1	! block 33
	li	t4, 4	! block 33
	lw	t6, -48(sp)	! block 33
	lw	t1, -184(sp)	! block 33
	mv	t2, s0	! block 33
	lw	t3, -152(sp)	! block 33
	lw	t5, -16(sp)	! block 33
	lw	s0, -12(sp)	! block 33
	lw	s1, -8(sp)	! block 33
	lw	s2, -4(sp)	! block 33
	lw	tmp, 0(t6)	! block 33
	jalr	zero, tmp, 0	! block 33
_min_caml_start: # main entry point
	subi sp, sp, 4
	sw ra, 0(sp)
#	main program starts
	la	tmp, l.16601
	flw	f8, 0(tmp)	! block 1
	li	t0, 1	! block 1
	li	t1, 0	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	sw	t0, -4(sp)	! block 1
	li	t0, 0	! block 1
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	li	t2, 60	! block 1
	li	t3, 0	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 48	! block 1
	sw	t0, 40(t1)	! block 1
	sw	t0, 36(t1)	! block 1
	sw	t0, 32(t1)	! block 1
	sw	t0, 28(t1)	! block 1
	sw	t3, 24(t1)	! block 1
	sw	t0, 20(t1)	! block 1
	sw	t0, 16(t1)	! block 1
	sw	t3, 12(t1)	! block 1
	sw	t3, 8(t1)	! block 1
	sw	t3, 4(t1)	! block 1
	sw	t3, 0(t1)	! block 1
	mv	t0, t2	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	mv	s0, t0	! block 1
	li	t0, 3	! block 1
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	sw	t0, -8(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	sw	t0, -12(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	sw	t0, -16(sp)	! block 1
	li	t0, 1	! block 1
	la	tmp, l.15377
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	sw	t0, -20(sp)	! block 1
	li	s1, 50	! block 1
	li	t0, 1	! block 1
	li	t1, -1	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	mv	t1, t0	! block 1
	mv	t0, s1	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	sw	t0, -24(sp)	! block 1
	li	s1, 1	! block 1
	lw	t0, -24(sp)	! block 1
	lw	t1, 0(t0)	! block 1
	mv	t0, s1	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	mv	t1, t0	! block 1
	mv	t0, s1	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	sw	t0, -28(sp)	! block 1
	li	t0, 1	! block 1
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	mv	s1, t0	! block 1
	li	t0, 1	! block 1
	li	t1, 0	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	sw	t0, -32(sp)	! block 1
	li	t0, 1	! block 1
	la	tmp, l.15289
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	sw	t0, -36(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	sw	t0, -40(sp)	! block 1
	li	t0, 1	! block 1
	li	t1, 0	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	sw	t0, -44(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	sw	t0, -48(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 56	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 56	! block 1
	sw	t0, -52(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 56	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 56	! block 1
	sw	t0, -56(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 64	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 64	! block 1
	sw	t0, -60(sp)	! block 1
	li	t0, 2	! block 1
	li	t1, 0	! block 1
	subi	sp, sp, 64	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 64	! block 1
	sw	t0, -64(sp)	! block 1
	li	t0, 2	! block 1
	li	t1, 0	! block 1
	subi	sp, sp, 72	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 72	! block 1
	sw	t0, -68(sp)	! block 1
	li	t0, 1	! block 1
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 72	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 72	! block 1
	sw	t0, -72(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 80	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 80	! block 1
	sw	t0, -76(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 80	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 80	! block 1
	sw	t0, -80(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 88	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 88	! block 1
	sw	t0, -84(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 88	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 88	! block 1
	sw	t0, -88(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 96	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 96	! block 1
	sw	t0, -92(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 96	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 96	! block 1
	sw	t0, -96(sp)	! block 1
	li	t0, 0	! block 1
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 104	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 104	! block 1
	mv	s2, t0	! block 1
	li	t0, 0	! block 1
	mv	t1, s2	! block 1
	subi	sp, sp, 104	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 104	! block 1
	li	t2, 0	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 8	! block 1
	sw	t0, 4(t1)	! block 1
	sw	s2, 0(t1)	! block 1
	mv	t0, t2	! block 1
	subi	sp, sp, 104	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 104	! block 1
	mv	t1, t0	! block 1
	li	t0, 5	! block 1
	subi	sp, sp, 104	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 104	! block 1
	sw	t0, -100(sp)	! block 1
	li	t0, 0	! block 1
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 104	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 104	! block 1
	mv	s2, t0	! block 1
	li	t0, 3	! block 1
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 104	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 104	! block 1
	sw	t0, -104(sp)	! block 1
	li	t0, 60	! block 1
	mv	t1, s2	! block 1
	subi	sp, sp, 112	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 112	! block 1
	sw	t0, -108(sp)	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 8	! block 1
	lw	t1, -108(sp)	! block 1
	sw	t1, 4(t0)	! block 1
	lw	t1, -104(sp)	! block 1
	sw	t1, 0(t0)	! block 1
	sw	t0, -112(sp)	! block 1
	li	t0, 0	! block 1
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 120	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 120	! block 1
	mv	s2, t0	! block 1
	li	t0, 0	! block 1
	mv	t1, s2	! block 1
	subi	sp, sp, 120	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 120	! block 1
	mv	t2, hp	! block 1
	addi	hp, hp, 8	! block 1
	sw	t0, 4(t2)	! block 1
	sw	s2, 0(t2)	! block 1
	li	t0, 180	! block 1
	li	t3, 0	! block 1
	la	tmp, l.14330
	flw	f0, 0(tmp)	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 16	! block 1
	fsw	f0, 8(t1)	! block 1
	sw	t2, 4(t1)	! block 1
	sw	t3, 0(t1)	! block 1
	subi	sp, sp, 120	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 120	! block 1
	sw	t0, -116(sp)	! block 1
	li	t0, 1	! block 1
	li	t1, 0	! block 1
	subi	sp, sp, 120	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 120	! block 1
	sw	t0, -120(sp)	! block 1
	sw	hp, -124(sp)	! block 1
	addi	hp, hp, 32	! block 1
	la	t1, read_screen_settings.2657
	lw	t0, -124(sp)	! block 1
	sw	t1, 0(t0)	! block 1
	lw	t0, -12(sp)	! block 1
	lw	t1, -124(sp)	! block 1
	sw	t0, 28(t1)	! block 1
	lw	t0, -92(sp)	! block 1
	lw	t1, -124(sp)	! block 1
	sw	t0, 24(t1)	! block 1
	lw	t0, -88(sp)	! block 1
	lw	t1, -124(sp)	! block 1
	sw	t0, 20(t1)	! block 1
	lw	t0, -84(sp)	! block 1
	lw	t1, -124(sp)	! block 1
	sw	t0, 16(t1)	! block 1
	lw	t0, -8(sp)	! block 1
	lw	t1, -124(sp)	! block 1
	sw	t0, 12(t1)	! block 1
	lw	t0, -124(sp)	! block 1
	fsw	f8, 8(t0)	! block 1
	sw	hp, -128(sp)	! block 1
	addi	hp, hp, 24	! block 1
	la	t1, read_light.2659
	lw	t0, -128(sp)	! block 1
	sw	t1, 0(t0)	! block 1
	lw	t0, -128(sp)	! block 1
	fsw	f8, 16(t0)	! block 1
	lw	t1, -128(sp)	! block 1
	lw	t0, -16(sp)	! block 1
	sw	t0, 8(t1)	! block 1
	lw	t1, -128(sp)	! block 1
	lw	t0, -20(sp)	! block 1
	sw	t0, 4(t1)	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t1, rotate_quadratic_matrix.2661
	sw	t1, 0(t0)	! block 1
	fsw	f8, 8(t0)	! block 1
	sw	hp, -132(sp)	! block 1
	addi	hp, hp, 16	! block 1
	la	t2, read_nth_object.2664
	lw	t1, -132(sp)	! block 1
	sw	t2, 0(t1)	! block 1
	lw	t1, -132(sp)	! block 1
	sw	t0, 8(t1)	! block 1
	lw	t0, -132(sp)	! block 1
	sw	s0, 4(t0)	! block 1
	sw	hp, -136(sp)	! block 1
	addi	hp, hp, 16	! block 1
	la	t1, read_object.2666
	lw	t0, -136(sp)	! block 1
	sw	t1, 0(t0)	! block 1
	lw	t1, -136(sp)	! block 1
	lw	t0, -132(sp)	! block 1
	sw	t0, 8(t1)	! block 1
	lw	t1, -136(sp)	! block 1
	lw	t0, -4(sp)	! block 1
	sw	t0, 4(t1)	! block 1
	sw	hp, -140(sp)	! block 1
	addi	hp, hp, 8	! block 1
	la	t1, read_and_network.2674
	lw	t0, -140(sp)	! block 1
	sw	t1, 0(t0)	! block 1
	lw	t1, -140(sp)	! block 1
	lw	t0, -24(sp)	! block 1
	sw	t0, 4(t1)	! block 1
	sw	hp, -144(sp)	! block 1
	addi	hp, hp, 8	! block 1
	la	t1, solver_rect_surface.2678
	lw	t0, -144(sp)	! block 1
	sw	t1, 0(t0)	! block 1
	lw	t0, -144(sp)	! block 1
	sw	s1, 4(t0)	! block 1
	sw	hp, -148(sp)	! block 1
	addi	hp, hp, 8	! block 1
	la	t1, solver_surface.2693
	lw	t0, -148(sp)	! block 1
	sw	t1, 0(t0)	! block 1
	lw	t0, -148(sp)	! block 1
	sw	s1, 4(t0)	! block 1
	mv	s2, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t0, solver_second.2712
	sw	t0, 0(s2)	! block 1
	sw	s1, 4(s2)	! block 1
	mv	t2, hp	! block 1
	addi	hp, hp, 24	! block 1
	la	t0, solver.2718
	sw	t0, 0(t2)	! block 1
	sw	s2, 16(t2)	! block 1
	lw	t0, -144(sp)	! block 1
	sw	t0, 12(t2)	! block 1
	sw	s1, 8(t2)	! block 1
	sw	s0, 4(t2)	! block 1
	mv	t6, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t0, solver_rect_fast.2722
	sw	t0, 0(t6)	! block 1
	sw	s1, 4(t6)	! block 1
	mv	t3, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t0, solver_second_fast.2735
	sw	t0, 0(t3)	! block 1
	sw	s1, 4(t3)	! block 1
	sw	hp, -152(sp)	! block 1
	addi	hp, hp, 8	! block 1
	la	t1, solver_second_fast2.2752
	lw	t0, -152(sp)	! block 1
	sw	t1, 0(t0)	! block 1
	lw	t0, -152(sp)	! block 1
	sw	s1, 4(t0)	! block 1
	sw	hp, -156(sp)	! block 1
	addi	hp, hp, 8	! block 1
	la	t1, iter_setup_dirvec_constants.2771
	lw	t0, -156(sp)	! block 1
	sw	t1, 0(t0)	! block 1
	lw	t0, -156(sp)	! block 1
	sw	s0, 4(t0)	! block 1
	sw	hp, -160(sp)	! block 1
	addi	hp, hp, 8	! block 1
	la	t1, setup_startp_constants.2776
	lw	t0, -160(sp)	! block 1
	sw	t1, 0(t0)	! block 1
	lw	t0, -160(sp)	! block 1
	sw	s0, 4(t0)	! block 1
	sw	hp, -164(sp)	! block 1
	addi	hp, hp, 8	! block 1
	la	t1, check_all_inside.2801
	lw	t0, -164(sp)	! block 1
	sw	t1, 0(t0)	! block 1
	lw	t0, -164(sp)	! block 1
	sw	s0, 4(t0)	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 40	! block 1
	la	t1, shadow_check_and_group.2807
	sw	t1, 0(t0)	! block 1
	lw	t1, -104(sp)	! block 1
	sw	t1, 36(t0)	! block 1
	sw	t3, 32(t0)	! block 1
	sw	t6, 28(t0)	! block 1
	sw	s1, 24(t0)	! block 1
	sw	s0, 20(t0)	! block 1
	lw	t1, -16(sp)	! block 1
	sw	t1, 16(t0)	! block 1
	lw	t1, -40(sp)	! block 1
	sw	t1, 12(t0)	! block 1
	lw	t1, -108(sp)	! block 1
	sw	t1, 8(t0)	! block 1
	lw	t1, -164(sp)	! block 1
	sw	t1, 4(t0)	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t4, shadow_check_one_or_group.2810
	sw	t4, 0(t1)	! block 1
	sw	t0, 8(t1)	! block 1
	lw	t4, -24(sp)	! block 1
	sw	t4, 4(t1)	! block 1
	mv	t4, hp	! block 1
	addi	hp, hp, 48	! block 1
	la	t5, shadow_check_one_or_matrix.2813
	sw	t5, -168(sp)	! block 1
	lw	t5, -168(sp)	! block 1
	sw	t5, 0(t4)	! block 1
	lw	t5, -104(sp)	! block 1
	sw	t5, 40(t4)	! block 1
	sw	t3, 36(t4)	! block 1
	sw	t6, 32(t4)	! block 1
	sw	s1, 28(t4)	! block 1
	sw	t1, 24(t4)	! block 1
	sw	t0, 20(t4)	! block 1
	sw	s0, 16(t4)	! block 1
	lw	t0, -40(sp)	! block 1
	sw	t0, 12(t4)	! block 1
	lw	t0, -108(sp)	! block 1
	sw	t0, 8(t4)	! block 1
	lw	t0, -24(sp)	! block 1
	sw	t0, 4(t4)	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 48	! block 1
	la	t1, solve_each_element.2816
	sw	t1, 0(t0)	! block 1
	lw	t1, -36(sp)	! block 1
	sw	t1, 44(t0)	! block 1
	lw	t1, -76(sp)	! block 1
	sw	t1, 40(t0)	! block 1
	lw	t1, -148(sp)	! block 1
	sw	t1, 36(t0)	! block 1
	sw	s2, 32(t0)	! block 1
	lw	t1, -144(sp)	! block 1
	sw	t1, 28(t0)	! block 1
	sw	s1, 24(t0)	! block 1
	sw	s0, 20(t0)	! block 1
	lw	t1, -32(sp)	! block 1
	sw	t1, 16(t0)	! block 1
	lw	t1, -40(sp)	! block 1
	sw	t1, 12(t0)	! block 1
	lw	t1, -44(sp)	! block 1
	sw	t1, 8(t0)	! block 1
	lw	t1, -164(sp)	! block 1
	sw	t1, 4(t0)	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t3, solve_one_or_network.2820
	sw	t3, 0(t1)	! block 1
	sw	t0, 8(t1)	! block 1
	lw	t3, -24(sp)	! block 1
	sw	t3, 4(t1)	! block 1
	mv	t5, hp	! block 1
	addi	hp, hp, 48	! block 1
	la	t3, trace_or_matrix.2824
	sw	t3, -172(sp)	! block 1
	lw	t3, -172(sp)	! block 1
	sw	t3, 0(t5)	! block 1
	lw	t3, -36(sp)	! block 1
	sw	t3, 44(t5)	! block 1
	lw	t3, -76(sp)	! block 1
	sw	t3, 40(t5)	! block 1
	lw	t3, -148(sp)	! block 1
	sw	t3, 36(t5)	! block 1
	sw	s2, 32(t5)	! block 1
	lw	t3, -144(sp)	! block 1
	sw	t3, 28(t5)	! block 1
	sw	s1, 24(t5)	! block 1
	sw	t2, 20(t5)	! block 1
	sw	t1, 16(t5)	! block 1
	sw	t0, 12(t5)	! block 1
	sw	s0, 8(t5)	! block 1
	lw	t0, -24(sp)	! block 1
	sw	t0, 4(t5)	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 48	! block 1
	la	t1, solve_each_element_fast.2830
	sw	t1, 0(t0)	! block 1
	lw	t1, -36(sp)	! block 1
	sw	t1, 40(t0)	! block 1
	lw	t1, -80(sp)	! block 1
	sw	t1, 36(t0)	! block 1
	lw	t1, -152(sp)	! block 1
	sw	t1, 32(t0)	! block 1
	sw	t6, 28(t0)	! block 1
	sw	s1, 24(t0)	! block 1
	sw	s0, 20(t0)	! block 1
	lw	t1, -32(sp)	! block 1
	sw	t1, 16(t0)	! block 1
	lw	t1, -40(sp)	! block 1
	sw	t1, 12(t0)	! block 1
	lw	t1, -44(sp)	! block 1
	sw	t1, 8(t0)	! block 1
	lw	t1, -164(sp)	! block 1
	sw	t1, 4(t0)	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t2, solve_one_or_network_fast.2834
	sw	t2, 0(t1)	! block 1
	sw	t0, 8(t1)	! block 1
	lw	t2, -24(sp)	! block 1
	sw	t2, 4(t1)	! block 1
	mv	t2, hp	! block 1
	addi	hp, hp, 40	! block 1
	la	t3, trace_or_matrix_fast.2838
	sw	t3, 0(t2)	! block 1
	lw	t3, -36(sp)	! block 1
	sw	t3, 32(t2)	! block 1
	lw	t3, -152(sp)	! block 1
	sw	t3, 28(t2)	! block 1
	sw	t6, 24(t2)	! block 1
	sw	s1, 20(t2)	! block 1
	sw	t1, 16(t2)	! block 1
	sw	t0, 12(t2)	! block 1
	sw	s0, 8(t2)	! block 1
	lw	t3, -24(sp)	! block 1
	sw	t3, 4(t2)	! block 1
	mv	t3, hp	! block 1
	addi	hp, hp, 48	! block 1
	la	s2, judge_intersection_fast.2842
	sw	s2, 0(t3)	! block 1
	sw	t2, 40(t3)	! block 1
	lw	s2, -36(sp)	! block 1
	sw	s2, 36(t3)	! block 1
	lw	s2, -152(sp)	! block 1
	sw	s2, 32(t3)	! block 1
	sw	t6, 28(t3)	! block 1
	sw	s1, 24(t3)	! block 1
	sw	t1, 20(t3)	! block 1
	sw	t0, 16(t3)	! block 1
	lw	t0, -28(sp)	! block 1
	sw	t0, 12(t3)	! block 1
	sw	s0, 8(t3)	! block 1
	lw	t0, -24(sp)	! block 1
	sw	t0, 4(t3)	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t0, get_nvector_second.2848
	sw	t0, 0(t1)	! block 1
	lw	t0, -48(sp)	! block 1
	sw	t0, 8(t1)	! block 1
	lw	t0, -40(sp)	! block 1
	sw	t0, 4(t1)	! block 1
	sw	hp, -176(sp)	! block 1
	addi	hp, hp, 16	! block 1
	la	t6, get_nvector.2850
	lw	t0, -176(sp)	! block 1
	sw	t6, 0(t0)	! block 1
	lw	t0, -48(sp)	! block 1
	lw	t6, -176(sp)	! block 1
	sw	t0, 12(t6)	! block 1
	lw	t0, -32(sp)	! block 1
	lw	t6, -176(sp)	! block 1
	sw	t0, 8(t6)	! block 1
	lw	t0, -176(sp)	! block 1
	sw	t1, 4(t0)	! block 1
	mv	s2, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t0, utexture.2853
	sw	t0, 0(s2)	! block 1
	lw	t0, -52(sp)	! block 1
	sw	t0, 12(s2)	! block 1
	fsw	f8, 8(s2)	! block 1
	mv	t6, hp	! block 1
	addi	hp, hp, 48	! block 1
	la	t0, trace_reflections.2860
	sw	t0, 0(t6)	! block 1
	sw	t2, 40(t6)	! block 1
	lw	t0, -36(sp)	! block 1
	sw	t0, 36(t6)	! block 1
	lw	t0, -52(sp)	! block 1
	sw	t0, 32(t6)	! block 1
	sw	t4, 28(t6)	! block 1
	lw	t0, -60(sp)	! block 1
	sw	t0, 24(t6)	! block 1
	lw	t0, -116(sp)	! block 1
	sw	t0, 20(t6)	! block 1
	lw	t0, -28(sp)	! block 1
	sw	t0, 16(t6)	! block 1
	lw	t0, -48(sp)	! block 1
	sw	t0, 12(t6)	! block 1
	lw	t0, -32(sp)	! block 1
	sw	t0, 8(t6)	! block 1
	lw	t0, -44(sp)	! block 1
	sw	t0, 4(t6)	! block 1
	mv	s1, hp	! block 1
	addi	hp, hp, 88	! block 1
	la	t0, trace_ray.2865
	sw	t0, -180(sp)	! block 1
	lw	t0, -180(sp)	! block 1
	sw	t0, 0(s1)	! block 1
	sw	s2, 84(s1)	! block 1
	sw	t6, 80(s1)	! block 1
	sw	t5, 76(s1)	! block 1
	lw	t0, -36(sp)	! block 1
	sw	t0, 72(s1)	! block 1
	lw	t0, -52(sp)	! block 1
	sw	t0, 68(s1)	! block 1
	lw	t0, -80(sp)	! block 1
	sw	t0, 64(s1)	! block 1
	lw	t0, -76(sp)	! block 1
	sw	t0, 60(s1)	! block 1
	sw	t4, 56(s1)	! block 1
	lw	t0, -160(sp)	! block 1
	sw	t0, 52(s1)	! block 1
	lw	t0, -60(sp)	! block 1
	sw	t0, 48(s1)	! block 1
	lw	t0, -28(sp)	! block 1
	sw	t0, 44(s1)	! block 1
	sw	s0, 40(s1)	! block 1
	lw	t0, -48(sp)	! block 1
	sw	t0, 36(s1)	! block 1
	lw	t0, -120(sp)	! block 1
	sw	t0, 32(s1)	! block 1
	lw	t0, -4(sp)	! block 1
	sw	t0, 28(s1)	! block 1
	lw	t0, -16(sp)	! block 1
	sw	t0, 24(s1)	! block 1
	lw	t0, -32(sp)	! block 1
	sw	t0, 20(s1)	! block 1
	lw	t0, -40(sp)	! block 1
	sw	t0, 16(s1)	! block 1
	lw	t0, -44(sp)	! block 1
	sw	t0, 12(s1)	! block 1
	sw	t1, 8(s1)	! block 1
	lw	t0, -20(sp)	! block 1
	sw	t0, 4(s1)	! block 1
	mv	t6, hp	! block 1
	addi	hp, hp, 64	! block 1
	la	t0, trace_diffuse_ray.2871
	sw	t0, 0(t6)	! block 1
	sw	s2, 56(t6)	! block 1
	sw	t2, 52(t6)	! block 1
	lw	t0, -36(sp)	! block 1
	sw	t0, 48(t6)	! block 1
	lw	t0, -52(sp)	! block 1
	sw	t0, 44(t6)	! block 1
	sw	t4, 40(t6)	! block 1
	lw	t0, -28(sp)	! block 1
	sw	t0, 36(t6)	! block 1
	sw	s0, 32(t6)	! block 1
	lw	t0, -48(sp)	! block 1
	sw	t0, 28(t6)	! block 1
	lw	t0, -16(sp)	! block 1
	sw	t0, 24(t6)	! block 1
	lw	t0, -32(sp)	! block 1
	sw	t0, 20(t6)	! block 1
	lw	t0, -40(sp)	! block 1
	sw	t0, 16(t6)	! block 1
	lw	t0, -44(sp)	! block 1
	sw	t0, 12(t6)	! block 1
	sw	t1, 8(t6)	! block 1
	lw	t0, -56(sp)	! block 1
	sw	t0, 4(t6)	! block 1
	mv	t2, hp	! block 1
	addi	hp, hp, 56	! block 1
	la	t0, iter_trace_diffuse_rays.2874
	sw	t0, 0(t2)	! block 1
	sw	s2, 52(t2)	! block 1
	sw	t6, 48(t2)	! block 1
	lw	t0, -52(sp)	! block 1
	sw	t0, 44(t2)	! block 1
	sw	t4, 40(t2)	! block 1
	lw	t0, -28(sp)	! block 1
	sw	t0, 36(t2)	! block 1
	sw	s0, 32(t2)	! block 1
	lw	t0, -48(sp)	! block 1
	sw	t0, 28(t2)	! block 1
	lw	t0, -16(sp)	! block 1
	sw	t0, 24(t2)	! block 1
	sw	t3, 20(t2)	! block 1
	lw	t0, -40(sp)	! block 1
	sw	t0, 16(t2)	! block 1
	lw	t0, -44(sp)	! block 1
	sw	t0, 12(t2)	! block 1
	lw	t0, -176(sp)	! block 1
	sw	t0, 8(t2)	! block 1
	lw	t0, -56(sp)	! block 1
	sw	t0, 4(t2)	! block 1
	mv	t3, hp	! block 1
	addi	hp, hp, 24	! block 1
	la	t0, trace_diffuse_ray_80percent.2883
	sw	t0, 0(t3)	! block 1
	lw	t0, -80(sp)	! block 1
	sw	t0, 20(t3)	! block 1
	lw	t0, -160(sp)	! block 1
	sw	t0, 16(t3)	! block 1
	lw	t0, -4(sp)	! block 1
	sw	t0, 12(t3)	! block 1
	sw	t2, 8(t3)	! block 1
	lw	t0, -100(sp)	! block 1
	sw	t0, 4(t3)	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 40	! block 1
	la	t1, calc_diffuse_using_1point.2887
	sw	t1, 0(t0)	! block 1
	sw	t6, 32(t0)	! block 1
	lw	t1, -80(sp)	! block 1
	sw	t1, 28(t0)	! block 1
	lw	t1, -160(sp)	! block 1
	sw	t1, 24(t0)	! block 1
	lw	t1, -60(sp)	! block 1
	sw	t1, 20(t0)	! block 1
	lw	t1, -4(sp)	! block 1
	sw	t1, 16(t0)	! block 1
	sw	t2, 12(t0)	! block 1
	lw	t1, -100(sp)	! block 1
	sw	t1, 8(t0)	! block 1
	lw	t1, -56(sp)	! block 1
	sw	t1, 4(t0)	! block 1
	sw	hp, -184(sp)	! block 1
	addi	hp, hp, 16	! block 1
	la	t4, calc_diffuse_using_5points.2890
	lw	t1, -184(sp)	! block 1
	sw	t4, 0(t1)	! block 1
	lw	t1, -60(sp)	! block 1
	lw	t4, -184(sp)	! block 1
	sw	t1, 8(t4)	! block 1
	lw	t1, -56(sp)	! block 1
	lw	t4, -184(sp)	! block 1
	sw	t1, 4(t4)	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 24	! block 1
	la	t4, do_without_neighbors.2896
	sw	t4, 0(t1)	! block 1
	sw	t3, 16(t1)	! block 1
	lw	t3, -60(sp)	! block 1
	sw	t3, 12(t1)	! block 1
	lw	t3, -56(sp)	! block 1
	sw	t3, 8(t1)	! block 1
	sw	t0, 4(t1)	! block 1
	mv	s2, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t3, try_exploit_neighbors.2912
	sw	t3, 0(s2)	! block 1
	sw	t1, 12(s2)	! block 1
	lw	t3, -184(sp)	! block 1
	sw	t3, 8(s2)	! block 1
	sw	t0, 4(s2)	! block 1
	sw	hp, -188(sp)	! block 1
	addi	hp, hp, 8	! block 1
	la	t4, write_rgb.2925
	lw	t3, -188(sp)	! block 1
	sw	t4, 0(t3)	! block 1
	lw	t4, -188(sp)	! block 1
	lw	t3, -60(sp)	! block 1
	sw	t3, 4(t4)	! block 1
	mv	t3, hp	! block 1
	addi	hp, hp, 32	! block 1
	la	t4, pretrace_diffuse_rays.2927
	sw	t4, 0(t3)	! block 1
	sw	t6, 28(t3)	! block 1
	lw	t4, -80(sp)	! block 1
	sw	t4, 24(t3)	! block 1
	lw	t4, -160(sp)	! block 1
	sw	t4, 20(t3)	! block 1
	lw	t4, -4(sp)	! block 1
	sw	t4, 16(t3)	! block 1
	sw	t2, 12(t3)	! block 1
	lw	t4, -100(sp)	! block 1
	sw	t4, 8(t3)	! block 1
	lw	t4, -56(sp)	! block 1
	sw	t4, 4(t3)	! block 1
	mv	t4, hp	! block 1
	addi	hp, hp, 72	! block 1
	la	t5, pretrace_pixels.2930
	sw	t5, -192(sp)	! block 1
	lw	t5, -192(sp)	! block 1
	sw	t5, 0(t4)	! block 1
	lw	t5, -12(sp)	! block 1
	sw	t5, 64(t4)	! block 1
	sw	s1, 60(t4)	! block 1
	sw	t6, 56(t4)	! block 1
	lw	t5, -80(sp)	! block 1
	sw	t5, 52(t4)	! block 1
	lw	t5, -76(sp)	! block 1
	sw	t5, 48(t4)	! block 1
	lw	t5, -160(sp)	! block 1
	sw	t5, 44(t4)	! block 1
	lw	t5, -84(sp)	! block 1
	sw	t5, 40(t4)	! block 1
	lw	t5, -72(sp)	! block 1
	sw	t5, 36(t4)	! block 1
	lw	t5, -60(sp)	! block 1
	sw	t5, 32(t4)	! block 1
	lw	t5, -96(sp)	! block 1
	sw	t5, 28(t4)	! block 1
	sw	t3, 24(t4)	! block 1
	lw	t3, -4(sp)	! block 1
	sw	t3, 20(t4)	! block 1
	sw	t2, 16(t4)	! block 1
	lw	t2, -68(sp)	! block 1
	sw	t2, 12(t4)	! block 1
	lw	t2, -100(sp)	! block 1
	sw	t2, 8(t4)	! block 1
	lw	t2, -56(sp)	! block 1
	sw	t2, 4(t4)	! block 1
	mv	t3, hp	! block 1
	addi	hp, hp, 32	! block 1
	la	t2, scan_pixel.2941
	sw	t2, 0(t3)	! block 1
	lw	t2, -188(sp)	! block 1
	sw	t2, 28(t3)	! block 1
	sw	s2, 24(t3)	! block 1
	lw	t2, -60(sp)	! block 1
	sw	t2, 20(t3)	! block 1
	lw	t2, -64(sp)	! block 1
	sw	t2, 16(t3)	! block 1
	sw	t1, 12(t3)	! block 1
	lw	t2, -184(sp)	! block 1
	sw	t2, 8(t3)	! block 1
	sw	t0, 4(t3)	! block 1
	mv	t5, hp	! block 1
	addi	hp, hp, 48	! block 1
	la	t0, scan_line.2948
	sw	t0, 0(t5)	! block 1
	lw	t0, -188(sp)	! block 1
	sw	t0, 44(t5)	! block 1
	sw	s2, 40(t5)	! block 1
	lw	t0, -92(sp)	! block 1
	sw	t0, 36(t5)	! block 1
	lw	t0, -88(sp)	! block 1
	sw	t0, 32(t5)	! block 1
	sw	t3, 28(t5)	! block 1
	lw	t0, -72(sp)	! block 1
	sw	t0, 24(t5)	! block 1
	lw	t0, -60(sp)	! block 1
	sw	t0, 20(t5)	! block 1
	sw	t4, 16(t5)	! block 1
	lw	t0, -64(sp)	! block 1
	sw	t0, 12(t5)	! block 1
	lw	t0, -68(sp)	! block 1
	sw	t0, 8(t5)	! block 1
	sw	t1, 4(t5)	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t0, calc_dirvec.2969
	sw	t0, 0(t1)	! block 1
	fsw	f8, 8(t1)	! block 1
	lw	t0, -100(sp)	! block 1
	sw	t0, 4(t1)	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t2, calc_dirvecs.2977
	sw	t2, 0(t0)	! block 1
	sw	t1, 4(t0)	! block 1
	sw	hp, -196(sp)	! block 1
	addi	hp, hp, 8	! block 1
	la	t2, calc_dirvec_rows.2982
	lw	t1, -196(sp)	! block 1
	sw	t2, 0(t1)	! block 1
	lw	t1, -196(sp)	! block 1
	sw	t0, 4(t1)	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t1, create_dirvec_elements.2988
	sw	t1, 0(t0)	! block 1
	lw	t1, -4(sp)	! block 1
	sw	t1, 4(t0)	! block 1
	sw	hp, -200(sp)	! block 1
	addi	hp, hp, 16	! block 1
	la	t2, create_dirvecs.2991
	lw	t1, -200(sp)	! block 1
	sw	t2, 0(t1)	! block 1
	lw	t1, -4(sp)	! block 1
	lw	t2, -200(sp)	! block 1
	sw	t1, 12(t2)	! block 1
	lw	t1, -100(sp)	! block 1
	lw	t2, -200(sp)	! block 1
	sw	t1, 8(t2)	! block 1
	lw	t1, -200(sp)	! block 1
	sw	t0, 4(t1)	! block 1
	mv	s1, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t0, init_dirvec_constants.2993
	sw	t0, 0(s1)	! block 1
	sw	s0, 12(s1)	! block 1
	lw	t0, -4(sp)	! block 1
	sw	t0, 8(s1)	! block 1
	lw	t0, -156(sp)	! block 1
	sw	t0, 4(s1)	! block 1
	mv	t6, hp	! block 1
	addi	hp, hp, 24	! block 1
	la	t0, init_vecset_constants.2996
	sw	t0, 0(t6)	! block 1
	sw	s0, 20(t6)	! block 1
	lw	t0, -4(sp)	! block 1
	sw	t0, 16(t6)	! block 1
	lw	t0, -156(sp)	! block 1
	sw	t0, 12(t6)	! block 1
	sw	s1, 8(t6)	! block 1
	lw	t0, -100(sp)	! block 1
	sw	t0, 4(t6)	! block 1
	mv	t2, hp	! block 1
	addi	hp, hp, 32	! block 1
	la	t0, setup_rect_reflection.3007
	sw	t0, 0(t2)	! block 1
	lw	t0, -116(sp)	! block 1
	sw	t0, 24(t2)	! block 1
	sw	s0, 20(t2)	! block 1
	lw	t0, -120(sp)	! block 1
	sw	t0, 16(t2)	! block 1
	lw	t0, -4(sp)	! block 1
	sw	t0, 12(t2)	! block 1
	lw	t0, -16(sp)	! block 1
	sw	t0, 8(t2)	! block 1
	lw	t0, -156(sp)	! block 1
	sw	t0, 4(t2)	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 32	! block 1
	la	t1, setup_surface_reflection.3010
	sw	t1, 0(t0)	! block 1
	lw	t1, -116(sp)	! block 1
	sw	t1, 24(t0)	! block 1
	sw	s0, 20(t0)	! block 1
	lw	t1, -120(sp)	! block 1
	sw	t1, 16(t0)	! block 1
	lw	t1, -4(sp)	! block 1
	sw	t1, 12(t0)	! block 1
	lw	t1, -16(sp)	! block 1
	sw	t1, 8(t0)	! block 1
	lw	t1, -156(sp)	! block 1
	sw	t1, 4(t0)	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 112	! block 1
	la	s2, rt.3015
	sw	s2, -204(sp)	! block 1
	lw	s2, -204(sp)	! block 1
	sw	s2, 0(t1)	! block 1
	lw	s2, -104(sp)	! block 1
	sw	s2, 108(t1)	! block 1
	sw	t0, 104(t1)	! block 1
	sw	t2, 100(t1)	! block 1
	lw	t0, -92(sp)	! block 1
	sw	t0, 96(t1)	! block 1
	lw	t0, -88(sp)	! block 1
	sw	t0, 92(t1)	! block 1
	sw	t3, 88(t1)	! block 1
	lw	t0, -72(sp)	! block 1
	sw	t0, 84(t1)	! block 1
	sw	t5, 80(t1)	! block 1
	lw	t0, -124(sp)	! block 1
	sw	t0, 76(t1)	! block 1
	lw	t0, -136(sp)	! block 1
	sw	t0, 72(t1)	! block 1
	lw	t0, -132(sp)	! block 1
	sw	t0, 68(t1)	! block 1
	lw	t0, -128(sp)	! block 1
	sw	t0, 64(t1)	! block 1
	lw	t0, -140(sp)	! block 1
	sw	t0, 60(t1)	! block 1
	sw	t4, 56(t1)	! block 1
	lw	t0, -28(sp)	! block 1
	sw	t0, 52(t1)	! block 1
	sw	s0, 48(t1)	! block 1
	lw	t0, -4(sp)	! block 1
	sw	t0, 44(t1)	! block 1
	lw	t0, -112(sp)	! block 1
	sw	t0, 40(t1)	! block 1
	lw	t0, -16(sp)	! block 1
	sw	t0, 36(t1)	! block 1
	lw	t0, -156(sp)	! block 1
	sw	t0, 32(t1)	! block 1
	sw	t6, 28(t1)	! block 1
	sw	s1, 24(t1)	! block 1
	lw	t0, -64(sp)	! block 1
	sw	t0, 20(t1)	! block 1
	lw	t0, -68(sp)	! block 1
	sw	t0, 16(t1)	! block 1
	lw	t0, -100(sp)	! block 1
	sw	t0, 12(t1)	! block 1
	lw	t0, -200(sp)	! block 1
	sw	t0, 8(t1)	! block 1
	lw	t0, -196(sp)	! block 1
	sw	t0, 4(t1)	! block 1
	li	t0, 32	! block 1
	li	t2, 3	! block 1
	mv	t6, t1	! block 1
	mv	t1, t0	! block 1
	subi	sp, sp, 208	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 208	! block 1
#	main program ends
	lw ra, 0(sp)
	addi sp, sp, 4
	ret
