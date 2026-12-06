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
l.19097:	 # 0.159155
	.word	1042479491
	.align 2
l.19096:	 # 6.283185
	.word	1086918619
	.align 2
l.19095:	 # 0.785398
	.word	1061752795
	.align 2
l.19094:	 # 1.570796
	.word	1070141403
	.align 2
l.19093:	 # 3.141593
	.word	1078530011
	.align 2
l.18527:	 # 128.000000
	.word	1124073472
	.align 2
l.18359:	 # 0.900000
	.word	1063675494
	.align 2
l.17651:	 # 150.000000
	.word	1125515264
	.align 2
l.17611:	 # -150.000000
	.word	-1021968384
	.align 2
l.17537:	 # 0.100000
	.word	1036831949
	.align 2
l.17478:	 # -2.000000
	.word	-1073741824
	.align 2
l.17464:	 # 0.003906
	.word	998244352
	.align 2
l.17365:	 # 20.000000
	.word	1101004800
	.align 2
l.17364:	 # 0.050000
	.word	1028443341
	.align 2
l.17351:	 # 0.250000
	.word	1048576000
	.align 2
l.17338:	 # 10.000000
	.word	1092616192
	.align 2
l.17331:	 # 0.300000
	.word	1050253722
	.align 2
l.17330:	 # 255.000000
	.word	1132396544
	.align 2
l.17329:	 # 0.150000
	.word	1041865114
	.align 2
l.17319:	 # 3.141593
	.word	1078530011
	.align 2
l.17318:	 # 30.000000
	.word	1106247680
	.align 2
l.17313:	 # 15.000000
	.word	1097859072
	.align 2
l.17312:	 # 0.000100
	.word	953267991
	.align 2
l.17267:	 # 100000000.000000
	.word	1287568416
	.align 2
l.17216:	 # 1000000000.000000
	.word	1315859240
	.align 2
l.16977:	 # -0.100000
	.word	-1110651699
	.align 2
l.16925:	 # 0.010000
	.word	1008981770
	.align 2
l.16924:	 # -0.200000
	.word	-1102263091
	.align 2
l.16593:	 # -1.000000
	.word	-1082130432
	.align 2
l.16547:	 # 2.000000
	.word	1073741824
	.align 2
l.16469:	 # -200.000000
	.word	-1018691584
	.align 2
l.16467:	 # 200.000000
	.word	1128792064
	.align 2
l.16434:	 # 0.000000
	.word	0
	.align 2
l.16433:	 # 0.017453
	.word	1016003125
	.align 2
l.16427:	 # 0.076923
	.word	1033734617
	.align 2
l.16426:	 # 0.090909
	.word	1035611788
	.align 2
l.16425:	 # 0.111111
	.word	1038323257
	.align 2
l.16424:	 # 0.142857
	.word	1041385764
	.align 2
l.16423:	 # 0.200000
	.word	1045220557
	.align 2
l.16422:	 # 0.333333
	.word	1051372203
	.align 2
l.16420:	 # 0.437500
	.word	1054867456
	.align 2
l.16418:	 # 2.437500
	.word	1075576832
	.align 2
l.16406:	 # 0.000025
	.word	936380824
	.align 2
l.16405:	 # 0.001389
	.word	985009002
	.align 2
l.16404:	 # 0.041667
	.word	1026206380
	.align 2
l.16403:	 # 0.500000
	.word	1056964608
	.align 2
l.16402:	 # 0.000198
	.word	961547335
	.align 2
l.16401:	 # 0.008333
	.word	1007192197
	.align 2
l.16400:	 # 0.166667
	.word	1042983595
	.align 2
l.16399:	 # 1.000000
	.word	1065353216
	.text
	.global _min_caml_start
	.align 2
sin_reduce_to_pi.2509:
	flw	f3, 24(t6)	! block 1
	flw	f2, 16(t6)	! block 1
	flw	f1, 8(t6)	! block 1
	fless	t0, f0, f1	! block 1
	bne	t0, zero, beq_else.23186
	fsub	f5, f0, f1	! block 2
	fless	t0, f5, f2	! block 2
	bne	t0, zero, beq_else.23187
	fsub	f5, f1, f5	! block 4
	fless	t0, f5, f3	! block 4
	bne	t0, zero, beq_else.23189
	fsub	f0, f2, f5	! block 6
	fmul	f5, f0, f0	! block 6
	la	tmp, l.16399
	flw	f4, 0(tmp)	! block 6
	la	tmp, l.16403
	flw	f3, 0(tmp)	! block 6
	la	tmp, l.16404
	flw	f2, 0(tmp)	! block 6
	la	tmp, l.16405
	flw	f1, 0(tmp)	! block 6
	la	tmp, l.16406
	flw	f0, 0(tmp)	! block 6
	fmul	f0, f0, f5	! block 6
	fsub	f0, f1, f0	! block 6
	fmul	f0, f0, f5	! block 6
	fsub	f0, f2, f0	! block 6
	fmul	f0, f0, f5	! block 6
	fsub	f0, f3, f0	! block 6
	fmul	f0, f0, f5	! block 6
	fsub	f0, f4, f0	! block 6
	jal	zero, beq_cont.23190
beq_else.23189:
	fmul	f4, f5, f5	! block 7
	la	tmp, l.16399
	flw	f3, 0(tmp)	! block 7
	la	tmp, l.16400
	flw	f2, 0(tmp)	! block 7
	la	tmp, l.16401
	flw	f1, 0(tmp)	! block 7
	la	tmp, l.16402
	flw	f0, 0(tmp)	! block 7
	fmul	f0, f0, f4	! block 7
	fsub	f0, f1, f0	! block 7
	fmul	f0, f0, f4	! block 7
	fsub	f0, f2, f0	! block 7
	fmul	f0, f0, f4	! block 7
	fsub	f0, f3, f0	! block 7
	fmul	f0, f5, f0	! block 7
beq_cont.23190:
	jal	zero, beq_cont.23188
beq_else.23187:
	fless	t0, f5, f3	! block 5
	bne	t0, zero, beq_else.23191
	fsub	f0, f2, f5	! block 9
	fmul	f5, f0, f0	! block 9
	la	tmp, l.16399
	flw	f4, 0(tmp)	! block 9
	la	tmp, l.16403
	flw	f3, 0(tmp)	! block 9
	la	tmp, l.16404
	flw	f2, 0(tmp)	! block 9
	la	tmp, l.16405
	flw	f1, 0(tmp)	! block 9
	la	tmp, l.16406
	flw	f0, 0(tmp)	! block 9
	fmul	f0, f0, f5	! block 9
	fsub	f0, f1, f0	! block 9
	fmul	f0, f0, f5	! block 9
	fsub	f0, f2, f0	! block 9
	fmul	f0, f0, f5	! block 9
	fsub	f0, f3, f0	! block 9
	fmul	f0, f0, f5	! block 9
	fsub	f0, f4, f0	! block 9
	jal	zero, beq_cont.23192
beq_else.23191:
	fmul	f4, f5, f5	! block 10
	la	tmp, l.16399
	flw	f3, 0(tmp)	! block 10
	la	tmp, l.16400
	flw	f2, 0(tmp)	! block 10
	la	tmp, l.16401
	flw	f1, 0(tmp)	! block 10
	la	tmp, l.16402
	flw	f0, 0(tmp)	! block 10
	fmul	f0, f0, f4	! block 10
	fsub	f0, f1, f0	! block 10
	fmul	f0, f0, f4	! block 10
	fsub	f0, f2, f0	! block 10
	fmul	f0, f0, f4	! block 10
	fsub	f0, f3, f0	! block 10
	fmul	f0, f5, f0	! block 10
beq_cont.23192:
beq_cont.23188:
	fneg	f0, f0	! block 12
	ret
beq_else.23186:
	fless	t0, f0, f2	! block 3
	bne	t0, zero, beq_else.23193
	fsub	f5, f1, f0	! block 13
	fless	t0, f5, f3	! block 13
	bne	t0, zero, beq_else.23194
	fsub	f0, f2, f5	! block 15
	fmul	f5, f0, f0	! block 15
	la	tmp, l.16399
	flw	f4, 0(tmp)	! block 15
	la	tmp, l.16403
	flw	f3, 0(tmp)	! block 15
	la	tmp, l.16404
	flw	f2, 0(tmp)	! block 15
	la	tmp, l.16405
	flw	f1, 0(tmp)	! block 15
	la	tmp, l.16406
	flw	f0, 0(tmp)	! block 15
	fmul	f0, f0, f5	! block 15
	fsub	f0, f1, f0	! block 15
	fmul	f0, f0, f5	! block 15
	fsub	f0, f2, f0	! block 15
	fmul	f0, f0, f5	! block 15
	fsub	f0, f3, f0	! block 15
	fmul	f0, f0, f5	! block 15
	fsub	f0, f4, f0	! block 15
	ret
beq_else.23194:
	fmul	f4, f5, f5	! block 16
	la	tmp, l.16399
	flw	f3, 0(tmp)	! block 16
	la	tmp, l.16400
	flw	f2, 0(tmp)	! block 16
	la	tmp, l.16401
	flw	f1, 0(tmp)	! block 16
	la	tmp, l.16402
	flw	f0, 0(tmp)	! block 16
	fmul	f0, f0, f4	! block 16
	fsub	f0, f1, f0	! block 16
	fmul	f0, f0, f4	! block 16
	fsub	f0, f2, f0	! block 16
	fmul	f0, f0, f4	! block 16
	fsub	f0, f3, f0	! block 16
	fmul	f0, f5, f0	! block 16
	ret
beq_else.23193:
	fless	t0, f0, f3	! block 14
	bne	t0, zero, beq_else.23195
	fsub	f0, f2, f0	! block 17
	fmul	f5, f0, f0	! block 17
	la	tmp, l.16399
	flw	f4, 0(tmp)	! block 17
	la	tmp, l.16403
	flw	f3, 0(tmp)	! block 17
	la	tmp, l.16404
	flw	f2, 0(tmp)	! block 17
	la	tmp, l.16405
	flw	f1, 0(tmp)	! block 17
	la	tmp, l.16406
	flw	f0, 0(tmp)	! block 17
	fmul	f0, f0, f5	! block 17
	fsub	f0, f1, f0	! block 17
	fmul	f0, f0, f5	! block 17
	fsub	f0, f2, f0	! block 17
	fmul	f0, f0, f5	! block 17
	fsub	f0, f3, f0	! block 17
	fmul	f0, f0, f5	! block 17
	fsub	f0, f4, f0	! block 17
	ret
beq_else.23195:
	fmul	f5, f0, f0	! block 18
	la	tmp, l.16399
	flw	f4, 0(tmp)	! block 18
	la	tmp, l.16400
	flw	f3, 0(tmp)	! block 18
	la	tmp, l.16401
	flw	f2, 0(tmp)	! block 18
	la	tmp, l.16402
	flw	f1, 0(tmp)	! block 18
	fmul	f1, f1, f5	! block 18
	fsub	f1, f2, f1	! block 18
	fmul	f1, f1, f5	! block 18
	fsub	f1, f3, f1	! block 18
	fmul	f1, f1, f5	! block 18
	fsub	f1, f4, f1	! block 18
	fmul	f0, f0, f1	! block 18
	ret
cos_reduce_to_pi.2517:
	flw	f3, 24(t6)	! block 1
	flw	f2, 16(t6)	! block 1
	flw	f1, 8(t6)	! block 1
	fless	t0, f0, f1	! block 1
	bne	t0, zero, beq_else.23196
	fsub	f0, f0, f1	! block 2
	fless	t0, f0, f2	! block 2
	bne	t0, zero, beq_else.23197
	fsub	f0, f1, f0	! block 4
	fless	t0, f0, f3	! block 4
	bne	t0, zero, beq_else.23199
	fsub	f5, f2, f0	! block 6
	fmul	f4, f5, f5	! block 6
	la	tmp, l.16399
	flw	f3, 0(tmp)	! block 6
	la	tmp, l.16400
	flw	f2, 0(tmp)	! block 6
	la	tmp, l.16401
	flw	f1, 0(tmp)	! block 6
	la	tmp, l.16402
	flw	f0, 0(tmp)	! block 6
	fmul	f0, f0, f4	! block 6
	fsub	f0, f1, f0	! block 6
	fmul	f0, f0, f4	! block 6
	fsub	f0, f2, f0	! block 6
	fmul	f0, f0, f4	! block 6
	fsub	f0, f3, f0	! block 6
	fmul	f0, f5, f0	! block 6
	jal	zero, beq_cont.23200
beq_else.23199:
	fmul	f5, f0, f0	! block 7
	la	tmp, l.16399
	flw	f4, 0(tmp)	! block 7
	la	tmp, l.16403
	flw	f3, 0(tmp)	! block 7
	la	tmp, l.16404
	flw	f2, 0(tmp)	! block 7
	la	tmp, l.16405
	flw	f1, 0(tmp)	! block 7
	la	tmp, l.16406
	flw	f0, 0(tmp)	! block 7
	fmul	f0, f0, f5	! block 7
	fsub	f0, f1, f0	! block 7
	fmul	f0, f0, f5	! block 7
	fsub	f0, f2, f0	! block 7
	fmul	f0, f0, f5	! block 7
	fsub	f0, f3, f0	! block 7
	fmul	f0, f0, f5	! block 7
	fsub	f0, f4, f0	! block 7
beq_cont.23200:
	fneg	f0, f0	! block 8
	jal	zero, beq_cont.23198
beq_else.23197:
	fless	t0, f0, f3	! block 5
	bne	t0, zero, beq_else.23201
	fsub	f5, f2, f0	! block 9
	fmul	f4, f5, f5	! block 9
	la	tmp, l.16399
	flw	f3, 0(tmp)	! block 9
	la	tmp, l.16400
	flw	f2, 0(tmp)	! block 9
	la	tmp, l.16401
	flw	f1, 0(tmp)	! block 9
	la	tmp, l.16402
	flw	f0, 0(tmp)	! block 9
	fmul	f0, f0, f4	! block 9
	fsub	f0, f1, f0	! block 9
	fmul	f0, f0, f4	! block 9
	fsub	f0, f2, f0	! block 9
	fmul	f0, f0, f4	! block 9
	fsub	f0, f3, f0	! block 9
	fmul	f0, f5, f0	! block 9
	jal	zero, beq_cont.23202
beq_else.23201:
	fmul	f5, f0, f0	! block 10
	la	tmp, l.16399
	flw	f4, 0(tmp)	! block 10
	la	tmp, l.16403
	flw	f3, 0(tmp)	! block 10
	la	tmp, l.16404
	flw	f2, 0(tmp)	! block 10
	la	tmp, l.16405
	flw	f1, 0(tmp)	! block 10
	la	tmp, l.16406
	flw	f0, 0(tmp)	! block 10
	fmul	f0, f0, f5	! block 10
	fsub	f0, f1, f0	! block 10
	fmul	f0, f0, f5	! block 10
	fsub	f0, f2, f0	! block 10
	fmul	f0, f0, f5	! block 10
	fsub	f0, f3, f0	! block 10
	fmul	f0, f0, f5	! block 10
	fsub	f0, f4, f0	! block 10
beq_cont.23202:
beq_cont.23198:
	fneg	f0, f0	! block 12
	ret
beq_else.23196:
	fless	t0, f0, f2	! block 3
	bne	t0, zero, beq_else.23203
	fsub	f0, f1, f0	! block 13
	fless	t0, f0, f3	! block 13
	bne	t0, zero, beq_else.23204
	fsub	f5, f2, f0	! block 15
	fmul	f4, f5, f5	! block 15
	la	tmp, l.16399
	flw	f3, 0(tmp)	! block 15
	la	tmp, l.16400
	flw	f2, 0(tmp)	! block 15
	la	tmp, l.16401
	flw	f1, 0(tmp)	! block 15
	la	tmp, l.16402
	flw	f0, 0(tmp)	! block 15
	fmul	f0, f0, f4	! block 15
	fsub	f0, f1, f0	! block 15
	fmul	f0, f0, f4	! block 15
	fsub	f0, f2, f0	! block 15
	fmul	f0, f0, f4	! block 15
	fsub	f0, f3, f0	! block 15
	fmul	f0, f5, f0	! block 15
	jal	zero, beq_cont.23205
beq_else.23204:
	fmul	f5, f0, f0	! block 16
	la	tmp, l.16399
	flw	f4, 0(tmp)	! block 16
	la	tmp, l.16403
	flw	f3, 0(tmp)	! block 16
	la	tmp, l.16404
	flw	f2, 0(tmp)	! block 16
	la	tmp, l.16405
	flw	f1, 0(tmp)	! block 16
	la	tmp, l.16406
	flw	f0, 0(tmp)	! block 16
	fmul	f0, f0, f5	! block 16
	fsub	f0, f1, f0	! block 16
	fmul	f0, f0, f5	! block 16
	fsub	f0, f2, f0	! block 16
	fmul	f0, f0, f5	! block 16
	fsub	f0, f3, f0	! block 16
	fmul	f0, f0, f5	! block 16
	fsub	f0, f4, f0	! block 16
beq_cont.23205:
	fneg	f0, f0	! block 17
	ret
beq_else.23203:
	fless	t0, f0, f3	! block 14
	bne	t0, zero, beq_else.23206
	fsub	f5, f2, f0	! block 18
	fmul	f4, f5, f5	! block 18
	la	tmp, l.16399
	flw	f3, 0(tmp)	! block 18
	la	tmp, l.16400
	flw	f2, 0(tmp)	! block 18
	la	tmp, l.16401
	flw	f1, 0(tmp)	! block 18
	la	tmp, l.16402
	flw	f0, 0(tmp)	! block 18
	fmul	f0, f0, f4	! block 18
	fsub	f0, f1, f0	! block 18
	fmul	f0, f0, f4	! block 18
	fsub	f0, f2, f0	! block 18
	fmul	f0, f0, f4	! block 18
	fsub	f0, f3, f0	! block 18
	fmul	f0, f5, f0	! block 18
	ret
beq_else.23206:
	fmul	f5, f0, f0	! block 19
	la	tmp, l.16399
	flw	f4, 0(tmp)	! block 19
	la	tmp, l.16403
	flw	f3, 0(tmp)	! block 19
	la	tmp, l.16404
	flw	f2, 0(tmp)	! block 19
	la	tmp, l.16405
	flw	f1, 0(tmp)	! block 19
	la	tmp, l.16406
	flw	f0, 0(tmp)	! block 19
	fmul	f0, f0, f5	! block 19
	fsub	f0, f1, f0	! block 19
	fmul	f0, f0, f5	! block 19
	fsub	f0, f2, f0	! block 19
	fmul	f0, f0, f5	! block 19
	fsub	f0, f3, f0	! block 19
	fmul	f0, f0, f5	! block 19
	fsub	f0, f4, f0	! block 19
	ret
atan_reduce.2521:
	flw	f1, 16(t6)	! block 1
	flw	f2, 8(t6)	! block 1
	la	tmp, l.16418
	flw	f3, 0(tmp)	! block 1
	fless	t0, f0, f3	! block 1
	bne	t0, zero, beq_else.23207
	la	tmp, l.16399
	flw	f1, 0(tmp)	! block 2
	finv	f0, f0	! block 2
	fmul	f3, f1, f0	! block 2
	fmul	f5, f3, f3	! block 2
	la	tmp, l.16422
	flw	f6, 0(tmp)	! block 2
	la	tmp, l.16423
	flw	f8, 0(tmp)	! block 2
	la	tmp, l.16424
	flw	f9, 0(tmp)	! block 2
	la	tmp, l.16425
	flw	f7, 0(tmp)	! block 2
	la	tmp, l.16426
	flw	f4, 0(tmp)	! block 2
	la	tmp, l.16427
	flw	f0, 0(tmp)	! block 2
	fmul	f0, f0, f5	! block 2
	fsub	f0, f4, f0	! block 2
	fmul	f0, f0, f5	! block 2
	fsub	f0, f7, f0	! block 2
	fmul	f0, f0, f5	! block 2
	fsub	f0, f9, f0	! block 2
	fmul	f0, f0, f5	! block 2
	fsub	f0, f8, f0	! block 2
	fmul	f0, f0, f5	! block 2
	fsub	f0, f6, f0	! block 2
	fmul	f0, f0, f5	! block 2
	fsub	f0, f1, f0	! block 2
	fmul	f0, f3, f0	! block 2
	fsub	f0, f2, f0	! block 2
	ret
beq_else.23207:
	la	tmp, l.16420
	flw	f2, 0(tmp)	! block 3
	fless	t0, f0, f2	! block 3
	bne	t0, zero, beq_else.23208
	la	tmp, l.16399
	flw	f2, 0(tmp)	! block 4
	fsub	f3, f0, f2	! block 4
	fadd	f0, f2, f0	! block 4
	finv	f0, f0	! block 4
	fmul	f3, f3, f0	! block 4
	fmul	f5, f3, f3	! block 4
	la	tmp, l.16422
	flw	f6, 0(tmp)	! block 4
	la	tmp, l.16423
	flw	f8, 0(tmp)	! block 4
	la	tmp, l.16424
	flw	f9, 0(tmp)	! block 4
	la	tmp, l.16425
	flw	f7, 0(tmp)	! block 4
	la	tmp, l.16426
	flw	f4, 0(tmp)	! block 4
	la	tmp, l.16427
	flw	f0, 0(tmp)	! block 4
	fmul	f0, f0, f5	! block 4
	fsub	f0, f4, f0	! block 4
	fmul	f0, f0, f5	! block 4
	fsub	f0, f7, f0	! block 4
	fmul	f0, f0, f5	! block 4
	fsub	f0, f9, f0	! block 4
	fmul	f0, f0, f5	! block 4
	fsub	f0, f8, f0	! block 4
	fmul	f0, f0, f5	! block 4
	fsub	f0, f6, f0	! block 4
	fmul	f0, f0, f5	! block 4
	fsub	f0, f2, f0	! block 4
	fmul	f0, f3, f0	! block 4
	fadd	f0, f1, f0	! block 4
	ret
beq_else.23208:
	fmul	f5, f0, f0	! block 5
	la	tmp, l.16399
	flw	f4, 0(tmp)	! block 5
	la	tmp, l.16422
	flw	f6, 0(tmp)	! block 5
	la	tmp, l.16423
	flw	f8, 0(tmp)	! block 5
	la	tmp, l.16424
	flw	f7, 0(tmp)	! block 5
	la	tmp, l.16425
	flw	f3, 0(tmp)	! block 5
	la	tmp, l.16426
	flw	f2, 0(tmp)	! block 5
	la	tmp, l.16427
	flw	f1, 0(tmp)	! block 5
	fmul	f1, f1, f5	! block 5
	fsub	f1, f2, f1	! block 5
	fmul	f1, f1, f5	! block 5
	fsub	f1, f3, f1	! block 5
	fmul	f1, f1, f5	! block 5
	fsub	f1, f7, f1	! block 5
	fmul	f1, f1, f5	! block 5
	fsub	f1, f8, f1	! block 5
	fmul	f1, f1, f5	! block 5
	fsub	f1, f6, f1	! block 5
	fmul	f1, f1, f5	! block 5
	fsub	f1, f4, f1	! block 5
	fmul	f0, f0, f1	! block 5
	ret
read_screen_settings.2646:
	lw	t5, 60(t6)	! block 1
	flw	f8, 56(t6)	! block 1
	lw	t1, 48(t6)	! block 1
	lw	t3, 44(t6)	! block 1
	lw	t4, 40(t6)	! block 1
	lw	t0, 36(t6)	! block 1
	flw	f6, 32(t6)	! block 1
	flw	f2, 24(t6)	! block 1
	flw	f7, 16(t6)	! block 1
	flw	f12, 8(t6)	! block 1
	read_float	f0	! block 1
	fsw	f0, 0(t0)	! block 1
	read_float	f0	! block 1
	fsw	f0, 4(t0)	! block 1
	read_float	f0	! block 1
	fsw	f0, 8(t0)	! block 1
	read_float	f1	! block 1
	la	tmp, l.16433
	flw	f0, 0(tmp)	! block 1
	fmul	f1, f1, f0	! block 1
	fmul	f0, f12, f1	! block 1
	floor	f0, f0	! block 1
	fmul	f0, f0, f8	! block 1
	fsub	f0, f1, f0	! block 1
	la	tmp, l.16434
	flw	f3, 0(tmp)	! block 1
	fless	t2, f3, f0	! block 1
	bne	t2, zero, beq_else.23209
	fadd	f0, f0, f8	! block 2
	jal	zero, beq_cont.23210
beq_else.23209:
beq_cont.23210:
	fless	t2, f0, f7	! block 4
	bne	t2, zero, beq_else.23211
	fsub	f0, f0, f7	! block 5
	fless	t2, f0, f2	! block 5
	bne	t2, zero, beq_else.23213
	fsub	f0, f7, f0	! block 7
	fless	t2, f0, f6	! block 7
	bne	t2, zero, beq_else.23215
	fsub	f5, f2, f0	! block 9
	fmul	f10, f5, f5	! block 9
	la	tmp, l.16399
	flw	f9, 0(tmp)	! block 9
	la	tmp, l.16400
	flw	f4, 0(tmp)	! block 9
	la	tmp, l.16401
	flw	f3, 0(tmp)	! block 9
	la	tmp, l.16402
	flw	f0, 0(tmp)	! block 9
	fmul	f0, f0, f10	! block 9
	fsub	f0, f3, f0	! block 9
	fmul	f0, f0, f10	! block 9
	fsub	f0, f4, f0	! block 9
	fmul	f0, f0, f10	! block 9
	fsub	f0, f9, f0	! block 9
	fmul	f0, f5, f0	! block 9
	jal	zero, beq_cont.23216
beq_else.23215:
	fmul	f5, f0, f0	! block 10
	la	tmp, l.16399
	flw	f4, 0(tmp)	! block 10
	la	tmp, l.16403
	flw	f9, 0(tmp)	! block 10
	la	tmp, l.16404
	flw	f10, 0(tmp)	! block 10
	la	tmp, l.16405
	flw	f3, 0(tmp)	! block 10
	la	tmp, l.16406
	flw	f0, 0(tmp)	! block 10
	fmul	f0, f0, f5	! block 10
	fsub	f0, f3, f0	! block 10
	fmul	f0, f0, f5	! block 10
	fsub	f0, f10, f0	! block 10
	fmul	f0, f0, f5	! block 10
	fsub	f0, f9, f0	! block 10
	fmul	f0, f0, f5	! block 10
	fsub	f0, f4, f0	! block 10
beq_cont.23216:
	fneg	f0, f0	! block 11
	jal	zero, beq_cont.23214
beq_else.23213:
	fless	t2, f0, f6	! block 8
	bne	t2, zero, beq_else.23217
	fsub	f5, f2, f0	! block 12
	fmul	f10, f5, f5	! block 12
	la	tmp, l.16399
	flw	f9, 0(tmp)	! block 12
	la	tmp, l.16400
	flw	f4, 0(tmp)	! block 12
	la	tmp, l.16401
	flw	f3, 0(tmp)	! block 12
	la	tmp, l.16402
	flw	f0, 0(tmp)	! block 12
	fmul	f0, f0, f10	! block 12
	fsub	f0, f3, f0	! block 12
	fmul	f0, f0, f10	! block 12
	fsub	f0, f4, f0	! block 12
	fmul	f0, f0, f10	! block 12
	fsub	f0, f9, f0	! block 12
	fmul	f0, f5, f0	! block 12
	jal	zero, beq_cont.23218
beq_else.23217:
	fmul	f5, f0, f0	! block 13
	la	tmp, l.16399
	flw	f4, 0(tmp)	! block 13
	la	tmp, l.16403
	flw	f9, 0(tmp)	! block 13
	la	tmp, l.16404
	flw	f10, 0(tmp)	! block 13
	la	tmp, l.16405
	flw	f3, 0(tmp)	! block 13
	la	tmp, l.16406
	flw	f0, 0(tmp)	! block 13
	fmul	f0, f0, f5	! block 13
	fsub	f0, f3, f0	! block 13
	fmul	f0, f0, f5	! block 13
	fsub	f0, f10, f0	! block 13
	fmul	f0, f0, f5	! block 13
	fsub	f0, f9, f0	! block 13
	fmul	f0, f0, f5	! block 13
	fsub	f0, f4, f0	! block 13
beq_cont.23218:
beq_cont.23214:
	fneg	f5, f0	! block 15
	jal	zero, beq_cont.23212
beq_else.23211:
	fless	t2, f0, f2	! block 6
	bne	t2, zero, beq_else.23219
	fsub	f0, f7, f0	! block 16
	fless	t2, f0, f6	! block 16
	bne	t2, zero, beq_else.23221
	fsub	f5, f2, f0	! block 18
	fmul	f10, f5, f5	! block 18
	la	tmp, l.16399
	flw	f9, 0(tmp)	! block 18
	la	tmp, l.16400
	flw	f4, 0(tmp)	! block 18
	la	tmp, l.16401
	flw	f3, 0(tmp)	! block 18
	la	tmp, l.16402
	flw	f0, 0(tmp)	! block 18
	fmul	f0, f0, f10	! block 18
	fsub	f0, f3, f0	! block 18
	fmul	f0, f0, f10	! block 18
	fsub	f0, f4, f0	! block 18
	fmul	f0, f0, f10	! block 18
	fsub	f0, f9, f0	! block 18
	fmul	f0, f5, f0	! block 18
	jal	zero, beq_cont.23222
beq_else.23221:
	fmul	f5, f0, f0	! block 19
	la	tmp, l.16399
	flw	f4, 0(tmp)	! block 19
	la	tmp, l.16403
	flw	f9, 0(tmp)	! block 19
	la	tmp, l.16404
	flw	f10, 0(tmp)	! block 19
	la	tmp, l.16405
	flw	f3, 0(tmp)	! block 19
	la	tmp, l.16406
	flw	f0, 0(tmp)	! block 19
	fmul	f0, f0, f5	! block 19
	fsub	f0, f3, f0	! block 19
	fmul	f0, f0, f5	! block 19
	fsub	f0, f10, f0	! block 19
	fmul	f0, f0, f5	! block 19
	fsub	f0, f9, f0	! block 19
	fmul	f0, f0, f5	! block 19
	fsub	f0, f4, f0	! block 19
beq_cont.23222:
	fneg	f5, f0	! block 20
	jal	zero, beq_cont.23220
beq_else.23219:
	fless	t2, f0, f6	! block 17
	bne	t2, zero, beq_else.23223
	fsub	f5, f2, f0	! block 21
	fmul	f10, f5, f5	! block 21
	la	tmp, l.16399
	flw	f9, 0(tmp)	! block 21
	la	tmp, l.16400
	flw	f4, 0(tmp)	! block 21
	la	tmp, l.16401
	flw	f3, 0(tmp)	! block 21
	la	tmp, l.16402
	flw	f0, 0(tmp)	! block 21
	fmul	f0, f0, f10	! block 21
	fsub	f0, f3, f0	! block 21
	fmul	f0, f0, f10	! block 21
	fsub	f0, f4, f0	! block 21
	fmul	f0, f0, f10	! block 21
	fsub	f0, f9, f0	! block 21
	fmul	f5, f5, f0	! block 21
	jal	zero, beq_cont.23224
beq_else.23223:
	fmul	f5, f0, f0	! block 22
	la	tmp, l.16399
	flw	f4, 0(tmp)	! block 22
	la	tmp, l.16403
	flw	f9, 0(tmp)	! block 22
	la	tmp, l.16404
	flw	f10, 0(tmp)	! block 22
	la	tmp, l.16405
	flw	f3, 0(tmp)	! block 22
	la	tmp, l.16406
	flw	f0, 0(tmp)	! block 22
	fmul	f0, f0, f5	! block 22
	fsub	f0, f3, f0	! block 22
	fmul	f0, f0, f5	! block 22
	fsub	f0, f10, f0	! block 22
	fmul	f0, f0, f5	! block 22
	fsub	f0, f9, f0	! block 22
	fmul	f0, f0, f5	! block 22
	fsub	f5, f4, f0	! block 22
beq_cont.23224:
beq_cont.23220:
beq_cont.23212:
	fmul	f0, f12, f1	! block 25
	floor	f0, f0	! block 25
	fmul	f0, f0, f8	! block 25
	fsub	f0, f1, f0	! block 25
	la	tmp, l.16434
	flw	f1, 0(tmp)	! block 25
	fless	t2, f1, f0	! block 25
	bne	t2, zero, beq_else.23225
	fadd	f0, f0, f8	! block 26
	jal	zero, beq_cont.23226
beq_else.23225:
beq_cont.23226:
	fless	t2, f0, f7	! block 28
	bne	t2, zero, beq_else.23227
	fsub	f4, f0, f7	! block 29
	fless	t2, f4, f2	! block 29
	bne	t2, zero, beq_else.23229
	fsub	f4, f7, f4	! block 31
	fless	t2, f4, f6	! block 31
	bne	t2, zero, beq_else.23231
	fsub	f0, f2, f4	! block 33
	fmul	f4, f0, f0	! block 33
	la	tmp, l.16399
	flw	f3, 0(tmp)	! block 33
	la	tmp, l.16403
	flw	f9, 0(tmp)	! block 33
	la	tmp, l.16404
	flw	f10, 0(tmp)	! block 33
	la	tmp, l.16405
	flw	f1, 0(tmp)	! block 33
	la	tmp, l.16406
	flw	f0, 0(tmp)	! block 33
	fmul	f0, f0, f4	! block 33
	fsub	f0, f1, f0	! block 33
	fmul	f0, f0, f4	! block 33
	fsub	f0, f10, f0	! block 33
	fmul	f0, f0, f4	! block 33
	fsub	f0, f9, f0	! block 33
	fmul	f0, f0, f4	! block 33
	fsub	f0, f3, f0	! block 33
	jal	zero, beq_cont.23232
beq_else.23231:
	fmul	f10, f4, f4	! block 34
	la	tmp, l.16399
	flw	f9, 0(tmp)	! block 34
	la	tmp, l.16400
	flw	f3, 0(tmp)	! block 34
	la	tmp, l.16401
	flw	f1, 0(tmp)	! block 34
	la	tmp, l.16402
	flw	f0, 0(tmp)	! block 34
	fmul	f0, f0, f10	! block 34
	fsub	f0, f1, f0	! block 34
	fmul	f0, f0, f10	! block 34
	fsub	f0, f3, f0	! block 34
	fmul	f0, f0, f10	! block 34
	fsub	f0, f9, f0	! block 34
	fmul	f0, f4, f0	! block 34
beq_cont.23232:
	jal	zero, beq_cont.23230
beq_else.23229:
	fless	t2, f4, f6	! block 32
	bne	t2, zero, beq_else.23233
	fsub	f0, f2, f4	! block 36
	fmul	f4, f0, f0	! block 36
	la	tmp, l.16399
	flw	f3, 0(tmp)	! block 36
	la	tmp, l.16403
	flw	f9, 0(tmp)	! block 36
	la	tmp, l.16404
	flw	f10, 0(tmp)	! block 36
	la	tmp, l.16405
	flw	f1, 0(tmp)	! block 36
	la	tmp, l.16406
	flw	f0, 0(tmp)	! block 36
	fmul	f0, f0, f4	! block 36
	fsub	f0, f1, f0	! block 36
	fmul	f0, f0, f4	! block 36
	fsub	f0, f10, f0	! block 36
	fmul	f0, f0, f4	! block 36
	fsub	f0, f9, f0	! block 36
	fmul	f0, f0, f4	! block 36
	fsub	f0, f3, f0	! block 36
	jal	zero, beq_cont.23234
beq_else.23233:
	fmul	f10, f4, f4	! block 37
	la	tmp, l.16399
	flw	f9, 0(tmp)	! block 37
	la	tmp, l.16400
	flw	f3, 0(tmp)	! block 37
	la	tmp, l.16401
	flw	f1, 0(tmp)	! block 37
	la	tmp, l.16402
	flw	f0, 0(tmp)	! block 37
	fmul	f0, f0, f10	! block 37
	fsub	f0, f1, f0	! block 37
	fmul	f0, f0, f10	! block 37
	fsub	f0, f3, f0	! block 37
	fmul	f0, f0, f10	! block 37
	fsub	f0, f9, f0	! block 37
	fmul	f0, f4, f0	! block 37
beq_cont.23234:
beq_cont.23230:
	fneg	f4, f0	! block 39
	jal	zero, beq_cont.23228
beq_else.23227:
	fless	t2, f0, f2	! block 30
	bne	t2, zero, beq_else.23235
	fsub	f4, f7, f0	! block 40
	fless	t2, f4, f6	! block 40
	bne	t2, zero, beq_else.23237
	fsub	f0, f2, f4	! block 42
	fmul	f4, f0, f0	! block 42
	la	tmp, l.16399
	flw	f3, 0(tmp)	! block 42
	la	tmp, l.16403
	flw	f9, 0(tmp)	! block 42
	la	tmp, l.16404
	flw	f10, 0(tmp)	! block 42
	la	tmp, l.16405
	flw	f1, 0(tmp)	! block 42
	la	tmp, l.16406
	flw	f0, 0(tmp)	! block 42
	fmul	f0, f0, f4	! block 42
	fsub	f0, f1, f0	! block 42
	fmul	f0, f0, f4	! block 42
	fsub	f0, f10, f0	! block 42
	fmul	f0, f0, f4	! block 42
	fsub	f0, f9, f0	! block 42
	fmul	f0, f0, f4	! block 42
	fsub	f4, f3, f0	! block 42
	jal	zero, beq_cont.23238
beq_else.23237:
	fmul	f10, f4, f4	! block 43
	la	tmp, l.16399
	flw	f9, 0(tmp)	! block 43
	la	tmp, l.16400
	flw	f3, 0(tmp)	! block 43
	la	tmp, l.16401
	flw	f1, 0(tmp)	! block 43
	la	tmp, l.16402
	flw	f0, 0(tmp)	! block 43
	fmul	f0, f0, f10	! block 43
	fsub	f0, f1, f0	! block 43
	fmul	f0, f0, f10	! block 43
	fsub	f0, f3, f0	! block 43
	fmul	f0, f0, f10	! block 43
	fsub	f0, f9, f0	! block 43
	fmul	f4, f4, f0	! block 43
beq_cont.23238:
	jal	zero, beq_cont.23236
beq_else.23235:
	fless	t2, f0, f6	! block 41
	bne	t2, zero, beq_else.23239
	fsub	f0, f2, f0	! block 45
	fmul	f4, f0, f0	! block 45
	la	tmp, l.16399
	flw	f3, 0(tmp)	! block 45
	la	tmp, l.16403
	flw	f9, 0(tmp)	! block 45
	la	tmp, l.16404
	flw	f10, 0(tmp)	! block 45
	la	tmp, l.16405
	flw	f1, 0(tmp)	! block 45
	la	tmp, l.16406
	flw	f0, 0(tmp)	! block 45
	fmul	f0, f0, f4	! block 45
	fsub	f0, f1, f0	! block 45
	fmul	f0, f0, f4	! block 45
	fsub	f0, f10, f0	! block 45
	fmul	f0, f0, f4	! block 45
	fsub	f0, f9, f0	! block 45
	fmul	f0, f0, f4	! block 45
	fsub	f4, f3, f0	! block 45
	jal	zero, beq_cont.23240
beq_else.23239:
	fmul	f10, f0, f0	! block 46
	la	tmp, l.16399
	flw	f9, 0(tmp)	! block 46
	la	tmp, l.16400
	flw	f4, 0(tmp)	! block 46
	la	tmp, l.16401
	flw	f3, 0(tmp)	! block 46
	la	tmp, l.16402
	flw	f1, 0(tmp)	! block 46
	fmul	f1, f1, f10	! block 46
	fsub	f1, f3, f1	! block 46
	fmul	f1, f1, f10	! block 46
	fsub	f1, f4, f1	! block 46
	fmul	f1, f1, f10	! block 46
	fsub	f1, f9, f1	! block 46
	fmul	f4, f1, f0	! block 46
beq_cont.23240:
beq_cont.23236:
beq_cont.23228:
	read_float	f1	! block 49
	la	tmp, l.16433
	flw	f0, 0(tmp)	! block 49
	fmul	f1, f1, f0	! block 49
	fmul	f0, f12, f1	! block 49
	floor	f0, f0	! block 49
	fmul	f0, f0, f8	! block 49
	fsub	f0, f1, f0	! block 49
	la	tmp, l.16434
	flw	f3, 0(tmp)	! block 49
	fless	t2, f3, f0	! block 49
	bne	t2, zero, beq_else.23241
	fadd	f0, f0, f8	! block 50
	jal	zero, beq_cont.23242
beq_else.23241:
beq_cont.23242:
	fless	t2, f0, f7	! block 52
	bne	t2, zero, beq_else.23243
	fsub	f0, f0, f7	! block 53
	fless	t2, f0, f2	! block 53
	bne	t2, zero, beq_else.23245
	fsub	f0, f7, f0	! block 55
	fless	t2, f0, f6	! block 55
	bne	t2, zero, beq_else.23247
	fsub	f3, f2, f0	! block 57
	fmul	f10, f3, f3	! block 57
	la	tmp, l.16399
	flw	f9, 0(tmp)	! block 57
	la	tmp, l.16400
	flw	f11, 0(tmp)	! block 57
	la	tmp, l.16401
	flw	f13, 0(tmp)	! block 57
	la	tmp, l.16402
	flw	f0, 0(tmp)	! block 57
	fmul	f0, f0, f10	! block 57
	fsub	f0, f13, f0	! block 57
	fmul	f0, f0, f10	! block 57
	fsub	f0, f11, f0	! block 57
	fmul	f0, f0, f10	! block 57
	fsub	f0, f9, f0	! block 57
	fmul	f0, f3, f0	! block 57
	jal	zero, beq_cont.23248
beq_else.23247:
	fmul	f9, f0, f0	! block 58
	la	tmp, l.16399
	flw	f3, 0(tmp)	! block 58
	la	tmp, l.16403
	flw	f10, 0(tmp)	! block 58
	la	tmp, l.16404
	flw	f11, 0(tmp)	! block 58
	la	tmp, l.16405
	flw	f13, 0(tmp)	! block 58
	la	tmp, l.16406
	flw	f0, 0(tmp)	! block 58
	fmul	f0, f0, f9	! block 58
	fsub	f0, f13, f0	! block 58
	fmul	f0, f0, f9	! block 58
	fsub	f0, f11, f0	! block 58
	fmul	f0, f0, f9	! block 58
	fsub	f0, f10, f0	! block 58
	fmul	f0, f0, f9	! block 58
	fsub	f0, f3, f0	! block 58
beq_cont.23248:
	fneg	f0, f0	! block 59
	jal	zero, beq_cont.23246
beq_else.23245:
	fless	t2, f0, f6	! block 56
	bne	t2, zero, beq_else.23249
	fsub	f3, f2, f0	! block 60
	fmul	f10, f3, f3	! block 60
	la	tmp, l.16399
	flw	f9, 0(tmp)	! block 60
	la	tmp, l.16400
	flw	f11, 0(tmp)	! block 60
	la	tmp, l.16401
	flw	f13, 0(tmp)	! block 60
	la	tmp, l.16402
	flw	f0, 0(tmp)	! block 60
	fmul	f0, f0, f10	! block 60
	fsub	f0, f13, f0	! block 60
	fmul	f0, f0, f10	! block 60
	fsub	f0, f11, f0	! block 60
	fmul	f0, f0, f10	! block 60
	fsub	f0, f9, f0	! block 60
	fmul	f0, f3, f0	! block 60
	jal	zero, beq_cont.23250
beq_else.23249:
	fmul	f9, f0, f0	! block 61
	la	tmp, l.16399
	flw	f3, 0(tmp)	! block 61
	la	tmp, l.16403
	flw	f10, 0(tmp)	! block 61
	la	tmp, l.16404
	flw	f11, 0(tmp)	! block 61
	la	tmp, l.16405
	flw	f13, 0(tmp)	! block 61
	la	tmp, l.16406
	flw	f0, 0(tmp)	! block 61
	fmul	f0, f0, f9	! block 61
	fsub	f0, f13, f0	! block 61
	fmul	f0, f0, f9	! block 61
	fsub	f0, f11, f0	! block 61
	fmul	f0, f0, f9	! block 61
	fsub	f0, f10, f0	! block 61
	fmul	f0, f0, f9	! block 61
	fsub	f0, f3, f0	! block 61
beq_cont.23250:
beq_cont.23246:
	fneg	f3, f0	! block 63
	jal	zero, beq_cont.23244
beq_else.23243:
	fless	t2, f0, f2	! block 54
	bne	t2, zero, beq_else.23251
	fsub	f0, f7, f0	! block 64
	fless	t2, f0, f6	! block 64
	bne	t2, zero, beq_else.23253
	fsub	f3, f2, f0	! block 66
	fmul	f10, f3, f3	! block 66
	la	tmp, l.16399
	flw	f9, 0(tmp)	! block 66
	la	tmp, l.16400
	flw	f11, 0(tmp)	! block 66
	la	tmp, l.16401
	flw	f13, 0(tmp)	! block 66
	la	tmp, l.16402
	flw	f0, 0(tmp)	! block 66
	fmul	f0, f0, f10	! block 66
	fsub	f0, f13, f0	! block 66
	fmul	f0, f0, f10	! block 66
	fsub	f0, f11, f0	! block 66
	fmul	f0, f0, f10	! block 66
	fsub	f0, f9, f0	! block 66
	fmul	f0, f3, f0	! block 66
	jal	zero, beq_cont.23254
beq_else.23253:
	fmul	f9, f0, f0	! block 67
	la	tmp, l.16399
	flw	f3, 0(tmp)	! block 67
	la	tmp, l.16403
	flw	f10, 0(tmp)	! block 67
	la	tmp, l.16404
	flw	f11, 0(tmp)	! block 67
	la	tmp, l.16405
	flw	f13, 0(tmp)	! block 67
	la	tmp, l.16406
	flw	f0, 0(tmp)	! block 67
	fmul	f0, f0, f9	! block 67
	fsub	f0, f13, f0	! block 67
	fmul	f0, f0, f9	! block 67
	fsub	f0, f11, f0	! block 67
	fmul	f0, f0, f9	! block 67
	fsub	f0, f10, f0	! block 67
	fmul	f0, f0, f9	! block 67
	fsub	f0, f3, f0	! block 67
beq_cont.23254:
	fneg	f3, f0	! block 68
	jal	zero, beq_cont.23252
beq_else.23251:
	fless	t2, f0, f6	! block 65
	bne	t2, zero, beq_else.23255
	fsub	f3, f2, f0	! block 69
	fmul	f10, f3, f3	! block 69
	la	tmp, l.16399
	flw	f9, 0(tmp)	! block 69
	la	tmp, l.16400
	flw	f11, 0(tmp)	! block 69
	la	tmp, l.16401
	flw	f13, 0(tmp)	! block 69
	la	tmp, l.16402
	flw	f0, 0(tmp)	! block 69
	fmul	f0, f0, f10	! block 69
	fsub	f0, f13, f0	! block 69
	fmul	f0, f0, f10	! block 69
	fsub	f0, f11, f0	! block 69
	fmul	f0, f0, f10	! block 69
	fsub	f0, f9, f0	! block 69
	fmul	f3, f3, f0	! block 69
	jal	zero, beq_cont.23256
beq_else.23255:
	fmul	f9, f0, f0	! block 70
	la	tmp, l.16399
	flw	f3, 0(tmp)	! block 70
	la	tmp, l.16403
	flw	f10, 0(tmp)	! block 70
	la	tmp, l.16404
	flw	f11, 0(tmp)	! block 70
	la	tmp, l.16405
	flw	f13, 0(tmp)	! block 70
	la	tmp, l.16406
	flw	f0, 0(tmp)	! block 70
	fmul	f0, f0, f9	! block 70
	fsub	f0, f13, f0	! block 70
	fmul	f0, f0, f9	! block 70
	fsub	f0, f11, f0	! block 70
	fmul	f0, f0, f9	! block 70
	fsub	f0, f10, f0	! block 70
	fmul	f0, f0, f9	! block 70
	fsub	f3, f3, f0	! block 70
beq_cont.23256:
beq_cont.23252:
beq_cont.23244:
	fmul	f0, f12, f1	! block 73
	floor	f0, f0	! block 73
	fmul	f0, f0, f8	! block 73
	fsub	f0, f1, f0	! block 73
	la	tmp, l.16434
	flw	f1, 0(tmp)	! block 73
	fless	t2, f1, f0	! block 73
	bne	t2, zero, beq_else.23257
	fadd	f0, f0, f8	! block 74
	jal	zero, beq_cont.23258
beq_else.23257:
beq_cont.23258:
	fless	t2, f0, f7	! block 76
	bne	t2, zero, beq_else.23259
	fsub	f8, f0, f7	! block 77
	fless	t2, f8, f2	! block 77
	bne	t2, zero, beq_else.23261
	fsub	f8, f7, f8	! block 79
	fless	t2, f8, f6	! block 79
	bne	t2, zero, beq_else.23263
	fsub	f0, f2, f8	! block 81
	fmul	f8, f0, f0	! block 81
	la	tmp, l.16399
	flw	f7, 0(tmp)	! block 81
	la	tmp, l.16403
	flw	f6, 0(tmp)	! block 81
	la	tmp, l.16404
	flw	f2, 0(tmp)	! block 81
	la	tmp, l.16405
	flw	f1, 0(tmp)	! block 81
	la	tmp, l.16406
	flw	f0, 0(tmp)	! block 81
	fmul	f0, f0, f8	! block 81
	fsub	f0, f1, f0	! block 81
	fmul	f0, f0, f8	! block 81
	fsub	f0, f2, f0	! block 81
	fmul	f0, f0, f8	! block 81
	fsub	f0, f6, f0	! block 81
	fmul	f0, f0, f8	! block 81
	fsub	f0, f7, f0	! block 81
	jal	zero, beq_cont.23264
beq_else.23263:
	fmul	f7, f8, f8	! block 82
	la	tmp, l.16399
	flw	f6, 0(tmp)	! block 82
	la	tmp, l.16400
	flw	f2, 0(tmp)	! block 82
	la	tmp, l.16401
	flw	f1, 0(tmp)	! block 82
	la	tmp, l.16402
	flw	f0, 0(tmp)	! block 82
	fmul	f0, f0, f7	! block 82
	fsub	f0, f1, f0	! block 82
	fmul	f0, f0, f7	! block 82
	fsub	f0, f2, f0	! block 82
	fmul	f0, f0, f7	! block 82
	fsub	f0, f6, f0	! block 82
	fmul	f0, f8, f0	! block 82
beq_cont.23264:
	jal	zero, beq_cont.23262
beq_else.23261:
	fless	t2, f8, f6	! block 80
	bne	t2, zero, beq_else.23265
	fsub	f0, f2, f8	! block 84
	fmul	f8, f0, f0	! block 84
	la	tmp, l.16399
	flw	f7, 0(tmp)	! block 84
	la	tmp, l.16403
	flw	f6, 0(tmp)	! block 84
	la	tmp, l.16404
	flw	f2, 0(tmp)	! block 84
	la	tmp, l.16405
	flw	f1, 0(tmp)	! block 84
	la	tmp, l.16406
	flw	f0, 0(tmp)	! block 84
	fmul	f0, f0, f8	! block 84
	fsub	f0, f1, f0	! block 84
	fmul	f0, f0, f8	! block 84
	fsub	f0, f2, f0	! block 84
	fmul	f0, f0, f8	! block 84
	fsub	f0, f6, f0	! block 84
	fmul	f0, f0, f8	! block 84
	fsub	f0, f7, f0	! block 84
	jal	zero, beq_cont.23266
beq_else.23265:
	fmul	f7, f8, f8	! block 85
	la	tmp, l.16399
	flw	f6, 0(tmp)	! block 85
	la	tmp, l.16400
	flw	f2, 0(tmp)	! block 85
	la	tmp, l.16401
	flw	f1, 0(tmp)	! block 85
	la	tmp, l.16402
	flw	f0, 0(tmp)	! block 85
	fmul	f0, f0, f7	! block 85
	fsub	f0, f1, f0	! block 85
	fmul	f0, f0, f7	! block 85
	fsub	f0, f2, f0	! block 85
	fmul	f0, f0, f7	! block 85
	fsub	f0, f6, f0	! block 85
	fmul	f0, f8, f0	! block 85
beq_cont.23266:
beq_cont.23262:
	fneg	f2, f0	! block 87
	jal	zero, beq_cont.23260
beq_else.23259:
	fless	t2, f0, f2	! block 78
	bne	t2, zero, beq_else.23267
	fsub	f8, f7, f0	! block 88
	fless	t2, f8, f6	! block 88
	bne	t2, zero, beq_else.23269
	fsub	f0, f2, f8	! block 90
	fmul	f8, f0, f0	! block 90
	la	tmp, l.16399
	flw	f7, 0(tmp)	! block 90
	la	tmp, l.16403
	flw	f6, 0(tmp)	! block 90
	la	tmp, l.16404
	flw	f2, 0(tmp)	! block 90
	la	tmp, l.16405
	flw	f1, 0(tmp)	! block 90
	la	tmp, l.16406
	flw	f0, 0(tmp)	! block 90
	fmul	f0, f0, f8	! block 90
	fsub	f0, f1, f0	! block 90
	fmul	f0, f0, f8	! block 90
	fsub	f0, f2, f0	! block 90
	fmul	f0, f0, f8	! block 90
	fsub	f0, f6, f0	! block 90
	fmul	f0, f0, f8	! block 90
	fsub	f2, f7, f0	! block 90
	jal	zero, beq_cont.23270
beq_else.23269:
	fmul	f7, f8, f8	! block 91
	la	tmp, l.16399
	flw	f6, 0(tmp)	! block 91
	la	tmp, l.16400
	flw	f2, 0(tmp)	! block 91
	la	tmp, l.16401
	flw	f1, 0(tmp)	! block 91
	la	tmp, l.16402
	flw	f0, 0(tmp)	! block 91
	fmul	f0, f0, f7	! block 91
	fsub	f0, f1, f0	! block 91
	fmul	f0, f0, f7	! block 91
	fsub	f0, f2, f0	! block 91
	fmul	f0, f0, f7	! block 91
	fsub	f0, f6, f0	! block 91
	fmul	f2, f8, f0	! block 91
beq_cont.23270:
	jal	zero, beq_cont.23268
beq_else.23267:
	fless	t2, f0, f6	! block 89
	bne	t2, zero, beq_else.23271
	fsub	f0, f2, f0	! block 93
	fmul	f8, f0, f0	! block 93
	la	tmp, l.16399
	flw	f7, 0(tmp)	! block 93
	la	tmp, l.16403
	flw	f6, 0(tmp)	! block 93
	la	tmp, l.16404
	flw	f2, 0(tmp)	! block 93
	la	tmp, l.16405
	flw	f1, 0(tmp)	! block 93
	la	tmp, l.16406
	flw	f0, 0(tmp)	! block 93
	fmul	f0, f0, f8	! block 93
	fsub	f0, f1, f0	! block 93
	fmul	f0, f0, f8	! block 93
	fsub	f0, f2, f0	! block 93
	fmul	f0, f0, f8	! block 93
	fsub	f0, f6, f0	! block 93
	fmul	f0, f0, f8	! block 93
	fsub	f2, f7, f0	! block 93
	jal	zero, beq_cont.23272
beq_else.23271:
	fmul	f8, f0, f0	! block 94
	la	tmp, l.16399
	flw	f7, 0(tmp)	! block 94
	la	tmp, l.16400
	flw	f6, 0(tmp)	! block 94
	la	tmp, l.16401
	flw	f2, 0(tmp)	! block 94
	la	tmp, l.16402
	flw	f1, 0(tmp)	! block 94
	fmul	f1, f1, f8	! block 94
	fsub	f1, f2, f1	! block 94
	fmul	f1, f1, f8	! block 94
	fsub	f1, f6, f1	! block 94
	fmul	f1, f1, f8	! block 94
	fsub	f1, f7, f1	! block 94
	fmul	f2, f1, f0	! block 94
beq_cont.23272:
beq_cont.23268:
beq_cont.23260:
	fmul	f1, f5, f2	! block 97
	la	tmp, l.16467
	flw	f0, 0(tmp)	! block 97
	fmul	f0, f1, f0	! block 97
	fsw	f0, 0(t1)	! block 97
	la	tmp, l.16469
	flw	f0, 0(tmp)	! block 97
	fmul	f0, f0, f4	! block 97
	fsw	f0, 4(t1)	! block 97
	fmul	f1, f5, f3	! block 97
	la	tmp, l.16467
	flw	f0, 0(tmp)	! block 97
	fmul	f0, f1, f0	! block 97
	fsw	f0, 8(t1)	! block 97
	fsw	f3, 0(t4)	! block 97
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 97
	fsw	f0, 4(t4)	! block 97
	fneg	f0, f2	! block 97
	fsw	f0, 8(t4)	! block 97
	fneg	f0, f4	! block 97
	fmul	f0, f0, f2	! block 97
	fsw	f0, 0(t3)	! block 97
	fneg	f0, f5	! block 97
	fsw	f0, 4(t3)	! block 97
	fneg	f0, f4	! block 97
	fmul	f0, f0, f3	! block 97
	fsw	f0, 8(t3)	! block 97
	flw	f1, 0(t0)	! block 97
	flw	f0, 0(t1)	! block 97
	fsub	f0, f1, f0	! block 97
	fsw	f0, 0(t5)	! block 97
	flw	f1, 4(t0)	! block 97
	flw	f0, 4(t1)	! block 97
	fsub	f0, f1, f0	! block 97
	fsw	f0, 4(t5)	! block 97
	flw	f1, 8(t0)	! block 97
	flw	f0, 8(t1)	! block 97
	fsub	f0, f1, f0	! block 97
	fsw	f0, 8(t5)	! block 97
	ret
rotate_quadratic_matrix.2650:
	flw	f6, 40(t6)	! block 1
	flw	f3, 32(t6)	! block 1
	flw	f2, 24(t6)	! block 1
	flw	f8, 16(t6)	! block 1
	flw	f13, 8(t6)	! block 1
	flw	f1, 0(t1)	! block 1
	fmul	f0, f1, f13	! block 1
	floor	f0, f0	! block 1
	fmul	f0, f0, f6	! block 1
	fsub	f0, f1, f0	! block 1
	la	tmp, l.16434
	flw	f1, 0(tmp)	! block 1
	fless	t2, f1, f0	! block 1
	bne	t2, zero, beq_else.23273
	fadd	f0, f0, f6	! block 2
	jal	zero, beq_cont.23274
beq_else.23273:
beq_cont.23274:
	fless	t2, f0, f8	! block 4
	bne	t2, zero, beq_else.23275
	fsub	f0, f0, f8	! block 5
	fless	t2, f0, f2	! block 5
	bne	t2, zero, beq_else.23277
	fsub	f0, f8, f0	! block 7
	fless	t2, f0, f3	! block 7
	bne	t2, zero, beq_else.23279
	fsub	f7, f2, f0	! block 9
	fmul	f9, f7, f7	! block 9
	la	tmp, l.16399
	flw	f5, 0(tmp)	! block 9
	la	tmp, l.16400
	flw	f4, 0(tmp)	! block 9
	la	tmp, l.16401
	flw	f1, 0(tmp)	! block 9
	la	tmp, l.16402
	flw	f0, 0(tmp)	! block 9
	fmul	f0, f0, f9	! block 9
	fsub	f0, f1, f0	! block 9
	fmul	f0, f0, f9	! block 9
	fsub	f0, f4, f0	! block 9
	fmul	f0, f0, f9	! block 9
	fsub	f0, f5, f0	! block 9
	fmul	f0, f7, f0	! block 9
	jal	zero, beq_cont.23280
beq_else.23279:
	fmul	f7, f0, f0	! block 10
	la	tmp, l.16399
	flw	f5, 0(tmp)	! block 10
	la	tmp, l.16403
	flw	f9, 0(tmp)	! block 10
	la	tmp, l.16404
	flw	f4, 0(tmp)	! block 10
	la	tmp, l.16405
	flw	f1, 0(tmp)	! block 10
	la	tmp, l.16406
	flw	f0, 0(tmp)	! block 10
	fmul	f0, f0, f7	! block 10
	fsub	f0, f1, f0	! block 10
	fmul	f0, f0, f7	! block 10
	fsub	f0, f4, f0	! block 10
	fmul	f0, f0, f7	! block 10
	fsub	f0, f9, f0	! block 10
	fmul	f0, f0, f7	! block 10
	fsub	f0, f5, f0	! block 10
beq_cont.23280:
	fneg	f0, f0	! block 11
	jal	zero, beq_cont.23278
beq_else.23277:
	fless	t2, f0, f3	! block 8
	bne	t2, zero, beq_else.23281
	fsub	f7, f2, f0	! block 12
	fmul	f9, f7, f7	! block 12
	la	tmp, l.16399
	flw	f5, 0(tmp)	! block 12
	la	tmp, l.16400
	flw	f4, 0(tmp)	! block 12
	la	tmp, l.16401
	flw	f1, 0(tmp)	! block 12
	la	tmp, l.16402
	flw	f0, 0(tmp)	! block 12
	fmul	f0, f0, f9	! block 12
	fsub	f0, f1, f0	! block 12
	fmul	f0, f0, f9	! block 12
	fsub	f0, f4, f0	! block 12
	fmul	f0, f0, f9	! block 12
	fsub	f0, f5, f0	! block 12
	fmul	f0, f7, f0	! block 12
	jal	zero, beq_cont.23282
beq_else.23281:
	fmul	f7, f0, f0	! block 13
	la	tmp, l.16399
	flw	f5, 0(tmp)	! block 13
	la	tmp, l.16403
	flw	f9, 0(tmp)	! block 13
	la	tmp, l.16404
	flw	f4, 0(tmp)	! block 13
	la	tmp, l.16405
	flw	f1, 0(tmp)	! block 13
	la	tmp, l.16406
	flw	f0, 0(tmp)	! block 13
	fmul	f0, f0, f7	! block 13
	fsub	f0, f1, f0	! block 13
	fmul	f0, f0, f7	! block 13
	fsub	f0, f4, f0	! block 13
	fmul	f0, f0, f7	! block 13
	fsub	f0, f9, f0	! block 13
	fmul	f0, f0, f7	! block 13
	fsub	f0, f5, f0	! block 13
beq_cont.23282:
beq_cont.23278:
	fneg	f12, f0	! block 15
	jal	zero, beq_cont.23276
beq_else.23275:
	fless	t2, f0, f2	! block 6
	bne	t2, zero, beq_else.23283
	fsub	f0, f8, f0	! block 16
	fless	t2, f0, f3	! block 16
	bne	t2, zero, beq_else.23285
	fsub	f7, f2, f0	! block 18
	fmul	f9, f7, f7	! block 18
	la	tmp, l.16399
	flw	f5, 0(tmp)	! block 18
	la	tmp, l.16400
	flw	f4, 0(tmp)	! block 18
	la	tmp, l.16401
	flw	f1, 0(tmp)	! block 18
	la	tmp, l.16402
	flw	f0, 0(tmp)	! block 18
	fmul	f0, f0, f9	! block 18
	fsub	f0, f1, f0	! block 18
	fmul	f0, f0, f9	! block 18
	fsub	f0, f4, f0	! block 18
	fmul	f0, f0, f9	! block 18
	fsub	f0, f5, f0	! block 18
	fmul	f0, f7, f0	! block 18
	jal	zero, beq_cont.23286
beq_else.23285:
	fmul	f7, f0, f0	! block 19
	la	tmp, l.16399
	flw	f5, 0(tmp)	! block 19
	la	tmp, l.16403
	flw	f9, 0(tmp)	! block 19
	la	tmp, l.16404
	flw	f4, 0(tmp)	! block 19
	la	tmp, l.16405
	flw	f1, 0(tmp)	! block 19
	la	tmp, l.16406
	flw	f0, 0(tmp)	! block 19
	fmul	f0, f0, f7	! block 19
	fsub	f0, f1, f0	! block 19
	fmul	f0, f0, f7	! block 19
	fsub	f0, f4, f0	! block 19
	fmul	f0, f0, f7	! block 19
	fsub	f0, f9, f0	! block 19
	fmul	f0, f0, f7	! block 19
	fsub	f0, f5, f0	! block 19
beq_cont.23286:
	fneg	f12, f0	! block 20
	jal	zero, beq_cont.23284
beq_else.23283:
	fless	t2, f0, f3	! block 17
	bne	t2, zero, beq_else.23287
	fsub	f7, f2, f0	! block 21
	fmul	f9, f7, f7	! block 21
	la	tmp, l.16399
	flw	f5, 0(tmp)	! block 21
	la	tmp, l.16400
	flw	f4, 0(tmp)	! block 21
	la	tmp, l.16401
	flw	f1, 0(tmp)	! block 21
	la	tmp, l.16402
	flw	f0, 0(tmp)	! block 21
	fmul	f0, f0, f9	! block 21
	fsub	f0, f1, f0	! block 21
	fmul	f0, f0, f9	! block 21
	fsub	f0, f4, f0	! block 21
	fmul	f0, f0, f9	! block 21
	fsub	f0, f5, f0	! block 21
	fmul	f12, f7, f0	! block 21
	jal	zero, beq_cont.23288
beq_else.23287:
	fmul	f7, f0, f0	! block 22
	la	tmp, l.16399
	flw	f5, 0(tmp)	! block 22
	la	tmp, l.16403
	flw	f9, 0(tmp)	! block 22
	la	tmp, l.16404
	flw	f4, 0(tmp)	! block 22
	la	tmp, l.16405
	flw	f1, 0(tmp)	! block 22
	la	tmp, l.16406
	flw	f0, 0(tmp)	! block 22
	fmul	f0, f0, f7	! block 22
	fsub	f0, f1, f0	! block 22
	fmul	f0, f0, f7	! block 22
	fsub	f0, f4, f0	! block 22
	fmul	f0, f0, f7	! block 22
	fsub	f0, f9, f0	! block 22
	fmul	f0, f0, f7	! block 22
	fsub	f12, f5, f0	! block 22
beq_cont.23288:
beq_cont.23284:
beq_cont.23276:
	flw	f1, 0(t1)	! block 25
	fmul	f0, f1, f13	! block 25
	floor	f0, f0	! block 25
	fmul	f0, f0, f6	! block 25
	fsub	f0, f1, f0	! block 25
	la	tmp, l.16434
	flw	f1, 0(tmp)	! block 25
	fless	t2, f1, f0	! block 25
	bne	t2, zero, beq_else.23289
	fadd	f0, f0, f6	! block 26
	jal	zero, beq_cont.23290
beq_else.23289:
beq_cont.23290:
	fless	t2, f0, f8	! block 28
	bne	t2, zero, beq_else.23291
	fsub	f5, f0, f8	! block 29
	fless	t2, f5, f2	! block 29
	bne	t2, zero, beq_else.23293
	fsub	f5, f8, f5	! block 31
	fless	t2, f5, f3	! block 31
	bne	t2, zero, beq_else.23295
	fsub	f0, f2, f5	! block 33
	fmul	f5, f0, f0	! block 33
	la	tmp, l.16399
	flw	f4, 0(tmp)	! block 33
	la	tmp, l.16403
	flw	f7, 0(tmp)	! block 33
	la	tmp, l.16404
	flw	f9, 0(tmp)	! block 33
	la	tmp, l.16405
	flw	f1, 0(tmp)	! block 33
	la	tmp, l.16406
	flw	f0, 0(tmp)	! block 33
	fmul	f0, f0, f5	! block 33
	fsub	f0, f1, f0	! block 33
	fmul	f0, f0, f5	! block 33
	fsub	f0, f9, f0	! block 33
	fmul	f0, f0, f5	! block 33
	fsub	f0, f7, f0	! block 33
	fmul	f0, f0, f5	! block 33
	fsub	f0, f4, f0	! block 33
	jal	zero, beq_cont.23296
beq_else.23295:
	fmul	f9, f5, f5	! block 34
	la	tmp, l.16399
	flw	f7, 0(tmp)	! block 34
	la	tmp, l.16400
	flw	f4, 0(tmp)	! block 34
	la	tmp, l.16401
	flw	f1, 0(tmp)	! block 34
	la	tmp, l.16402
	flw	f0, 0(tmp)	! block 34
	fmul	f0, f0, f9	! block 34
	fsub	f0, f1, f0	! block 34
	fmul	f0, f0, f9	! block 34
	fsub	f0, f4, f0	! block 34
	fmul	f0, f0, f9	! block 34
	fsub	f0, f7, f0	! block 34
	fmul	f0, f5, f0	! block 34
beq_cont.23296:
	jal	zero, beq_cont.23294
beq_else.23293:
	fless	t2, f5, f3	! block 32
	bne	t2, zero, beq_else.23297
	fsub	f0, f2, f5	! block 36
	fmul	f5, f0, f0	! block 36
	la	tmp, l.16399
	flw	f4, 0(tmp)	! block 36
	la	tmp, l.16403
	flw	f7, 0(tmp)	! block 36
	la	tmp, l.16404
	flw	f9, 0(tmp)	! block 36
	la	tmp, l.16405
	flw	f1, 0(tmp)	! block 36
	la	tmp, l.16406
	flw	f0, 0(tmp)	! block 36
	fmul	f0, f0, f5	! block 36
	fsub	f0, f1, f0	! block 36
	fmul	f0, f0, f5	! block 36
	fsub	f0, f9, f0	! block 36
	fmul	f0, f0, f5	! block 36
	fsub	f0, f7, f0	! block 36
	fmul	f0, f0, f5	! block 36
	fsub	f0, f4, f0	! block 36
	jal	zero, beq_cont.23298
beq_else.23297:
	fmul	f9, f5, f5	! block 37
	la	tmp, l.16399
	flw	f7, 0(tmp)	! block 37
	la	tmp, l.16400
	flw	f4, 0(tmp)	! block 37
	la	tmp, l.16401
	flw	f1, 0(tmp)	! block 37
	la	tmp, l.16402
	flw	f0, 0(tmp)	! block 37
	fmul	f0, f0, f9	! block 37
	fsub	f0, f1, f0	! block 37
	fmul	f0, f0, f9	! block 37
	fsub	f0, f4, f0	! block 37
	fmul	f0, f0, f9	! block 37
	fsub	f0, f7, f0	! block 37
	fmul	f0, f5, f0	! block 37
beq_cont.23298:
beq_cont.23294:
	fneg	f14, f0	! block 39
	jal	zero, beq_cont.23292
beq_else.23291:
	fless	t2, f0, f2	! block 30
	bne	t2, zero, beq_else.23299
	fsub	f5, f8, f0	! block 40
	fless	t2, f5, f3	! block 40
	bne	t2, zero, beq_else.23301
	fsub	f0, f2, f5	! block 42
	fmul	f5, f0, f0	! block 42
	la	tmp, l.16399
	flw	f4, 0(tmp)	! block 42
	la	tmp, l.16403
	flw	f7, 0(tmp)	! block 42
	la	tmp, l.16404
	flw	f9, 0(tmp)	! block 42
	la	tmp, l.16405
	flw	f1, 0(tmp)	! block 42
	la	tmp, l.16406
	flw	f0, 0(tmp)	! block 42
	fmul	f0, f0, f5	! block 42
	fsub	f0, f1, f0	! block 42
	fmul	f0, f0, f5	! block 42
	fsub	f0, f9, f0	! block 42
	fmul	f0, f0, f5	! block 42
	fsub	f0, f7, f0	! block 42
	fmul	f0, f0, f5	! block 42
	fsub	f14, f4, f0	! block 42
	jal	zero, beq_cont.23302
beq_else.23301:
	fmul	f9, f5, f5	! block 43
	la	tmp, l.16399
	flw	f7, 0(tmp)	! block 43
	la	tmp, l.16400
	flw	f4, 0(tmp)	! block 43
	la	tmp, l.16401
	flw	f1, 0(tmp)	! block 43
	la	tmp, l.16402
	flw	f0, 0(tmp)	! block 43
	fmul	f0, f0, f9	! block 43
	fsub	f0, f1, f0	! block 43
	fmul	f0, f0, f9	! block 43
	fsub	f0, f4, f0	! block 43
	fmul	f0, f0, f9	! block 43
	fsub	f0, f7, f0	! block 43
	fmul	f14, f5, f0	! block 43
beq_cont.23302:
	jal	zero, beq_cont.23300
beq_else.23299:
	fless	t2, f0, f3	! block 41
	bne	t2, zero, beq_else.23303
	fsub	f0, f2, f0	! block 45
	fmul	f5, f0, f0	! block 45
	la	tmp, l.16399
	flw	f4, 0(tmp)	! block 45
	la	tmp, l.16403
	flw	f7, 0(tmp)	! block 45
	la	tmp, l.16404
	flw	f9, 0(tmp)	! block 45
	la	tmp, l.16405
	flw	f1, 0(tmp)	! block 45
	la	tmp, l.16406
	flw	f0, 0(tmp)	! block 45
	fmul	f0, f0, f5	! block 45
	fsub	f0, f1, f0	! block 45
	fmul	f0, f0, f5	! block 45
	fsub	f0, f9, f0	! block 45
	fmul	f0, f0, f5	! block 45
	fsub	f0, f7, f0	! block 45
	fmul	f0, f0, f5	! block 45
	fsub	f14, f4, f0	! block 45
	jal	zero, beq_cont.23304
beq_else.23303:
	fmul	f9, f0, f0	! block 46
	la	tmp, l.16399
	flw	f7, 0(tmp)	! block 46
	la	tmp, l.16400
	flw	f5, 0(tmp)	! block 46
	la	tmp, l.16401
	flw	f4, 0(tmp)	! block 46
	la	tmp, l.16402
	flw	f1, 0(tmp)	! block 46
	fmul	f1, f1, f9	! block 46
	fsub	f1, f4, f1	! block 46
	fmul	f1, f1, f9	! block 46
	fsub	f1, f5, f1	! block 46
	fmul	f1, f1, f9	! block 46
	fsub	f1, f7, f1	! block 46
	fmul	f14, f1, f0	! block 46
beq_cont.23304:
beq_cont.23300:
beq_cont.23292:
	flw	f1, 4(t1)	! block 49
	fmul	f0, f1, f13	! block 49
	floor	f0, f0	! block 49
	fmul	f0, f0, f6	! block 49
	fsub	f0, f1, f0	! block 49
	la	tmp, l.16434
	flw	f1, 0(tmp)	! block 49
	fless	t2, f1, f0	! block 49
	bne	t2, zero, beq_else.23305
	fadd	f0, f0, f6	! block 50
	jal	zero, beq_cont.23306
beq_else.23305:
beq_cont.23306:
	fless	t2, f0, f8	! block 52
	bne	t2, zero, beq_else.23307
	fsub	f0, f0, f8	! block 53
	fless	t2, f0, f2	! block 53
	bne	t2, zero, beq_else.23309
	fsub	f0, f8, f0	! block 55
	fless	t2, f0, f3	! block 55
	bne	t2, zero, beq_else.23311
	fsub	f4, f2, f0	! block 57
	fmul	f7, f4, f4	! block 57
	la	tmp, l.16399
	flw	f5, 0(tmp)	! block 57
	la	tmp, l.16400
	flw	f9, 0(tmp)	! block 57
	la	tmp, l.16401
	flw	f1, 0(tmp)	! block 57
	la	tmp, l.16402
	flw	f0, 0(tmp)	! block 57
	fmul	f0, f0, f7	! block 57
	fsub	f0, f1, f0	! block 57
	fmul	f0, f0, f7	! block 57
	fsub	f0, f9, f0	! block 57
	fmul	f0, f0, f7	! block 57
	fsub	f0, f5, f0	! block 57
	fmul	f0, f4, f0	! block 57
	jal	zero, beq_cont.23312
beq_else.23311:
	fmul	f4, f0, f0	! block 58
	la	tmp, l.16399
	flw	f1, 0(tmp)	! block 58
	la	tmp, l.16403
	flw	f5, 0(tmp)	! block 58
	la	tmp, l.16404
	flw	f9, 0(tmp)	! block 58
	la	tmp, l.16405
	flw	f7, 0(tmp)	! block 58
	la	tmp, l.16406
	flw	f0, 0(tmp)	! block 58
	fmul	f0, f0, f4	! block 58
	fsub	f0, f7, f0	! block 58
	fmul	f0, f0, f4	! block 58
	fsub	f0, f9, f0	! block 58
	fmul	f0, f0, f4	! block 58
	fsub	f0, f5, f0	! block 58
	fmul	f0, f0, f4	! block 58
	fsub	f0, f1, f0	! block 58
beq_cont.23312:
	fneg	f0, f0	! block 59
	jal	zero, beq_cont.23310
beq_else.23309:
	fless	t2, f0, f3	! block 56
	bne	t2, zero, beq_else.23313
	fsub	f4, f2, f0	! block 60
	fmul	f7, f4, f4	! block 60
	la	tmp, l.16399
	flw	f5, 0(tmp)	! block 60
	la	tmp, l.16400
	flw	f9, 0(tmp)	! block 60
	la	tmp, l.16401
	flw	f1, 0(tmp)	! block 60
	la	tmp, l.16402
	flw	f0, 0(tmp)	! block 60
	fmul	f0, f0, f7	! block 60
	fsub	f0, f1, f0	! block 60
	fmul	f0, f0, f7	! block 60
	fsub	f0, f9, f0	! block 60
	fmul	f0, f0, f7	! block 60
	fsub	f0, f5, f0	! block 60
	fmul	f0, f4, f0	! block 60
	jal	zero, beq_cont.23314
beq_else.23313:
	fmul	f4, f0, f0	! block 61
	la	tmp, l.16399
	flw	f1, 0(tmp)	! block 61
	la	tmp, l.16403
	flw	f5, 0(tmp)	! block 61
	la	tmp, l.16404
	flw	f9, 0(tmp)	! block 61
	la	tmp, l.16405
	flw	f7, 0(tmp)	! block 61
	la	tmp, l.16406
	flw	f0, 0(tmp)	! block 61
	fmul	f0, f0, f4	! block 61
	fsub	f0, f7, f0	! block 61
	fmul	f0, f0, f4	! block 61
	fsub	f0, f9, f0	! block 61
	fmul	f0, f0, f4	! block 61
	fsub	f0, f5, f0	! block 61
	fmul	f0, f0, f4	! block 61
	fsub	f0, f1, f0	! block 61
beq_cont.23314:
beq_cont.23310:
	fneg	f7, f0	! block 63
	jal	zero, beq_cont.23308
beq_else.23307:
	fless	t2, f0, f2	! block 54
	bne	t2, zero, beq_else.23315
	fsub	f0, f8, f0	! block 64
	fless	t2, f0, f3	! block 64
	bne	t2, zero, beq_else.23317
	fsub	f4, f2, f0	! block 66
	fmul	f7, f4, f4	! block 66
	la	tmp, l.16399
	flw	f5, 0(tmp)	! block 66
	la	tmp, l.16400
	flw	f9, 0(tmp)	! block 66
	la	tmp, l.16401
	flw	f1, 0(tmp)	! block 66
	la	tmp, l.16402
	flw	f0, 0(tmp)	! block 66
	fmul	f0, f0, f7	! block 66
	fsub	f0, f1, f0	! block 66
	fmul	f0, f0, f7	! block 66
	fsub	f0, f9, f0	! block 66
	fmul	f0, f0, f7	! block 66
	fsub	f0, f5, f0	! block 66
	fmul	f0, f4, f0	! block 66
	jal	zero, beq_cont.23318
beq_else.23317:
	fmul	f4, f0, f0	! block 67
	la	tmp, l.16399
	flw	f1, 0(tmp)	! block 67
	la	tmp, l.16403
	flw	f5, 0(tmp)	! block 67
	la	tmp, l.16404
	flw	f9, 0(tmp)	! block 67
	la	tmp, l.16405
	flw	f7, 0(tmp)	! block 67
	la	tmp, l.16406
	flw	f0, 0(tmp)	! block 67
	fmul	f0, f0, f4	! block 67
	fsub	f0, f7, f0	! block 67
	fmul	f0, f0, f4	! block 67
	fsub	f0, f9, f0	! block 67
	fmul	f0, f0, f4	! block 67
	fsub	f0, f5, f0	! block 67
	fmul	f0, f0, f4	! block 67
	fsub	f0, f1, f0	! block 67
beq_cont.23318:
	fneg	f7, f0	! block 68
	jal	zero, beq_cont.23316
beq_else.23315:
	fless	t2, f0, f3	! block 65
	bne	t2, zero, beq_else.23319
	fsub	f4, f2, f0	! block 69
	fmul	f7, f4, f4	! block 69
	la	tmp, l.16399
	flw	f5, 0(tmp)	! block 69
	la	tmp, l.16400
	flw	f9, 0(tmp)	! block 69
	la	tmp, l.16401
	flw	f1, 0(tmp)	! block 69
	la	tmp, l.16402
	flw	f0, 0(tmp)	! block 69
	fmul	f0, f0, f7	! block 69
	fsub	f0, f1, f0	! block 69
	fmul	f0, f0, f7	! block 69
	fsub	f0, f9, f0	! block 69
	fmul	f0, f0, f7	! block 69
	fsub	f0, f5, f0	! block 69
	fmul	f7, f4, f0	! block 69
	jal	zero, beq_cont.23320
beq_else.23319:
	fmul	f4, f0, f0	! block 70
	la	tmp, l.16399
	flw	f1, 0(tmp)	! block 70
	la	tmp, l.16403
	flw	f5, 0(tmp)	! block 70
	la	tmp, l.16404
	flw	f9, 0(tmp)	! block 70
	la	tmp, l.16405
	flw	f7, 0(tmp)	! block 70
	la	tmp, l.16406
	flw	f0, 0(tmp)	! block 70
	fmul	f0, f0, f4	! block 70
	fsub	f0, f7, f0	! block 70
	fmul	f0, f0, f4	! block 70
	fsub	f0, f9, f0	! block 70
	fmul	f0, f0, f4	! block 70
	fsub	f0, f5, f0	! block 70
	fmul	f0, f0, f4	! block 70
	fsub	f7, f1, f0	! block 70
beq_cont.23320:
beq_cont.23316:
beq_cont.23308:
	flw	f1, 4(t1)	! block 73
	fmul	f0, f1, f13	! block 73
	floor	f0, f0	! block 73
	fmul	f0, f0, f6	! block 73
	fsub	f0, f1, f0	! block 73
	la	tmp, l.16434
	flw	f1, 0(tmp)	! block 73
	fless	t2, f1, f0	! block 73
	bne	t2, zero, beq_else.23321
	fadd	f0, f0, f6	! block 74
	jal	zero, beq_cont.23322
beq_else.23321:
beq_cont.23322:
	fless	t2, f0, f8	! block 76
	bne	t2, zero, beq_else.23323
	fsub	f1, f0, f8	! block 77
	fless	t2, f1, f2	! block 77
	bne	t2, zero, beq_else.23325
	fsub	f1, f8, f1	! block 79
	fless	t2, f1, f3	! block 79
	bne	t2, zero, beq_else.23327
	fsub	f0, f2, f1	! block 81
	fmul	f4, f0, f0	! block 81
	la	tmp, l.16399
	flw	f1, 0(tmp)	! block 81
	la	tmp, l.16403
	flw	f5, 0(tmp)	! block 81
	la	tmp, l.16404
	flw	f9, 0(tmp)	! block 81
	la	tmp, l.16405
	flw	f10, 0(tmp)	! block 81
	la	tmp, l.16406
	flw	f0, 0(tmp)	! block 81
	fmul	f0, f0, f4	! block 81
	fsub	f0, f10, f0	! block 81
	fmul	f0, f0, f4	! block 81
	fsub	f0, f9, f0	! block 81
	fmul	f0, f0, f4	! block 81
	fsub	f0, f5, f0	! block 81
	fmul	f0, f0, f4	! block 81
	fsub	f0, f1, f0	! block 81
	jal	zero, beq_cont.23328
beq_else.23327:
	fmul	f5, f1, f1	! block 82
	la	tmp, l.16399
	flw	f4, 0(tmp)	! block 82
	la	tmp, l.16400
	flw	f9, 0(tmp)	! block 82
	la	tmp, l.16401
	flw	f10, 0(tmp)	! block 82
	la	tmp, l.16402
	flw	f0, 0(tmp)	! block 82
	fmul	f0, f0, f5	! block 82
	fsub	f0, f10, f0	! block 82
	fmul	f0, f0, f5	! block 82
	fsub	f0, f9, f0	! block 82
	fmul	f0, f0, f5	! block 82
	fsub	f0, f4, f0	! block 82
	fmul	f0, f1, f0	! block 82
beq_cont.23328:
	jal	zero, beq_cont.23326
beq_else.23325:
	fless	t2, f1, f3	! block 80
	bne	t2, zero, beq_else.23329
	fsub	f0, f2, f1	! block 84
	fmul	f4, f0, f0	! block 84
	la	tmp, l.16399
	flw	f1, 0(tmp)	! block 84
	la	tmp, l.16403
	flw	f5, 0(tmp)	! block 84
	la	tmp, l.16404
	flw	f9, 0(tmp)	! block 84
	la	tmp, l.16405
	flw	f10, 0(tmp)	! block 84
	la	tmp, l.16406
	flw	f0, 0(tmp)	! block 84
	fmul	f0, f0, f4	! block 84
	fsub	f0, f10, f0	! block 84
	fmul	f0, f0, f4	! block 84
	fsub	f0, f9, f0	! block 84
	fmul	f0, f0, f4	! block 84
	fsub	f0, f5, f0	! block 84
	fmul	f0, f0, f4	! block 84
	fsub	f0, f1, f0	! block 84
	jal	zero, beq_cont.23330
beq_else.23329:
	fmul	f5, f1, f1	! block 85
	la	tmp, l.16399
	flw	f4, 0(tmp)	! block 85
	la	tmp, l.16400
	flw	f9, 0(tmp)	! block 85
	la	tmp, l.16401
	flw	f10, 0(tmp)	! block 85
	la	tmp, l.16402
	flw	f0, 0(tmp)	! block 85
	fmul	f0, f0, f5	! block 85
	fsub	f0, f10, f0	! block 85
	fmul	f0, f0, f5	! block 85
	fsub	f0, f9, f0	! block 85
	fmul	f0, f0, f5	! block 85
	fsub	f0, f4, f0	! block 85
	fmul	f0, f1, f0	! block 85
beq_cont.23330:
beq_cont.23326:
	fneg	f5, f0	! block 87
	jal	zero, beq_cont.23324
beq_else.23323:
	fless	t2, f0, f2	! block 78
	bne	t2, zero, beq_else.23331
	fsub	f1, f8, f0	! block 88
	fless	t2, f1, f3	! block 88
	bne	t2, zero, beq_else.23333
	fsub	f0, f2, f1	! block 90
	fmul	f4, f0, f0	! block 90
	la	tmp, l.16399
	flw	f1, 0(tmp)	! block 90
	la	tmp, l.16403
	flw	f5, 0(tmp)	! block 90
	la	tmp, l.16404
	flw	f9, 0(tmp)	! block 90
	la	tmp, l.16405
	flw	f10, 0(tmp)	! block 90
	la	tmp, l.16406
	flw	f0, 0(tmp)	! block 90
	fmul	f0, f0, f4	! block 90
	fsub	f0, f10, f0	! block 90
	fmul	f0, f0, f4	! block 90
	fsub	f0, f9, f0	! block 90
	fmul	f0, f0, f4	! block 90
	fsub	f0, f5, f0	! block 90
	fmul	f0, f0, f4	! block 90
	fsub	f5, f1, f0	! block 90
	jal	zero, beq_cont.23334
beq_else.23333:
	fmul	f5, f1, f1	! block 91
	la	tmp, l.16399
	flw	f4, 0(tmp)	! block 91
	la	tmp, l.16400
	flw	f9, 0(tmp)	! block 91
	la	tmp, l.16401
	flw	f10, 0(tmp)	! block 91
	la	tmp, l.16402
	flw	f0, 0(tmp)	! block 91
	fmul	f0, f0, f5	! block 91
	fsub	f0, f10, f0	! block 91
	fmul	f0, f0, f5	! block 91
	fsub	f0, f9, f0	! block 91
	fmul	f0, f0, f5	! block 91
	fsub	f0, f4, f0	! block 91
	fmul	f5, f1, f0	! block 91
beq_cont.23334:
	jal	zero, beq_cont.23332
beq_else.23331:
	fless	t2, f0, f3	! block 89
	bne	t2, zero, beq_else.23335
	fsub	f0, f2, f0	! block 93
	fmul	f4, f0, f0	! block 93
	la	tmp, l.16399
	flw	f1, 0(tmp)	! block 93
	la	tmp, l.16403
	flw	f5, 0(tmp)	! block 93
	la	tmp, l.16404
	flw	f9, 0(tmp)	! block 93
	la	tmp, l.16405
	flw	f10, 0(tmp)	! block 93
	la	tmp, l.16406
	flw	f0, 0(tmp)	! block 93
	fmul	f0, f0, f4	! block 93
	fsub	f0, f10, f0	! block 93
	fmul	f0, f0, f4	! block 93
	fsub	f0, f9, f0	! block 93
	fmul	f0, f0, f4	! block 93
	fsub	f0, f5, f0	! block 93
	fmul	f0, f0, f4	! block 93
	fsub	f5, f1, f0	! block 93
	jal	zero, beq_cont.23336
beq_else.23335:
	fmul	f5, f0, f0	! block 94
	la	tmp, l.16399
	flw	f4, 0(tmp)	! block 94
	la	tmp, l.16400
	flw	f9, 0(tmp)	! block 94
	la	tmp, l.16401
	flw	f10, 0(tmp)	! block 94
	la	tmp, l.16402
	flw	f1, 0(tmp)	! block 94
	fmul	f1, f1, f5	! block 94
	fsub	f1, f10, f1	! block 94
	fmul	f1, f1, f5	! block 94
	fsub	f1, f9, f1	! block 94
	fmul	f1, f1, f5	! block 94
	fsub	f1, f4, f1	! block 94
	fmul	f5, f1, f0	! block 94
beq_cont.23336:
beq_cont.23332:
beq_cont.23324:
	flw	f1, 8(t1)	! block 97
	fmul	f0, f1, f13	! block 97
	floor	f0, f0	! block 97
	fmul	f0, f0, f6	! block 97
	fsub	f0, f1, f0	! block 97
	la	tmp, l.16434
	flw	f1, 0(tmp)	! block 97
	fless	t2, f1, f0	! block 97
	bne	t2, zero, beq_else.23337
	fadd	f0, f0, f6	! block 98
	jal	zero, beq_cont.23338
beq_else.23337:
beq_cont.23338:
	fless	t2, f0, f8	! block 100
	bne	t2, zero, beq_else.23339
	fsub	f0, f0, f8	! block 101
	fless	t2, f0, f2	! block 101
	bne	t2, zero, beq_else.23341
	fsub	f0, f8, f0	! block 103
	fless	t2, f0, f3	! block 103
	bne	t2, zero, beq_else.23343
	fsub	f1, f2, f0	! block 105
	fmul	f9, f1, f1	! block 105
	la	tmp, l.16399
	flw	f4, 0(tmp)	! block 105
	la	tmp, l.16400
	flw	f10, 0(tmp)	! block 105
	la	tmp, l.16401
	flw	f11, 0(tmp)	! block 105
	la	tmp, l.16402
	flw	f0, 0(tmp)	! block 105
	fmul	f0, f0, f9	! block 105
	fsub	f0, f11, f0	! block 105
	fmul	f0, f0, f9	! block 105
	fsub	f0, f10, f0	! block 105
	fmul	f0, f0, f9	! block 105
	fsub	f0, f4, f0	! block 105
	fmul	f0, f1, f0	! block 105
	jal	zero, beq_cont.23344
beq_else.23343:
	fmul	f4, f0, f0	! block 106
	la	tmp, l.16399
	flw	f1, 0(tmp)	! block 106
	la	tmp, l.16403
	flw	f9, 0(tmp)	! block 106
	la	tmp, l.16404
	flw	f10, 0(tmp)	! block 106
	la	tmp, l.16405
	flw	f11, 0(tmp)	! block 106
	la	tmp, l.16406
	flw	f0, 0(tmp)	! block 106
	fmul	f0, f0, f4	! block 106
	fsub	f0, f11, f0	! block 106
	fmul	f0, f0, f4	! block 106
	fsub	f0, f10, f0	! block 106
	fmul	f0, f0, f4	! block 106
	fsub	f0, f9, f0	! block 106
	fmul	f0, f0, f4	! block 106
	fsub	f0, f1, f0	! block 106
beq_cont.23344:
	fneg	f0, f0	! block 107
	jal	zero, beq_cont.23342
beq_else.23341:
	fless	t2, f0, f3	! block 104
	bne	t2, zero, beq_else.23345
	fsub	f1, f2, f0	! block 108
	fmul	f9, f1, f1	! block 108
	la	tmp, l.16399
	flw	f4, 0(tmp)	! block 108
	la	tmp, l.16400
	flw	f10, 0(tmp)	! block 108
	la	tmp, l.16401
	flw	f11, 0(tmp)	! block 108
	la	tmp, l.16402
	flw	f0, 0(tmp)	! block 108
	fmul	f0, f0, f9	! block 108
	fsub	f0, f11, f0	! block 108
	fmul	f0, f0, f9	! block 108
	fsub	f0, f10, f0	! block 108
	fmul	f0, f0, f9	! block 108
	fsub	f0, f4, f0	! block 108
	fmul	f0, f1, f0	! block 108
	jal	zero, beq_cont.23346
beq_else.23345:
	fmul	f4, f0, f0	! block 109
	la	tmp, l.16399
	flw	f1, 0(tmp)	! block 109
	la	tmp, l.16403
	flw	f9, 0(tmp)	! block 109
	la	tmp, l.16404
	flw	f10, 0(tmp)	! block 109
	la	tmp, l.16405
	flw	f11, 0(tmp)	! block 109
	la	tmp, l.16406
	flw	f0, 0(tmp)	! block 109
	fmul	f0, f0, f4	! block 109
	fsub	f0, f11, f0	! block 109
	fmul	f0, f0, f4	! block 109
	fsub	f0, f10, f0	! block 109
	fmul	f0, f0, f4	! block 109
	fsub	f0, f9, f0	! block 109
	fmul	f0, f0, f4	! block 109
	fsub	f0, f1, f0	! block 109
beq_cont.23346:
beq_cont.23342:
	fneg	f4, f0	! block 111
	jal	zero, beq_cont.23340
beq_else.23339:
	fless	t2, f0, f2	! block 102
	bne	t2, zero, beq_else.23347
	fsub	f0, f8, f0	! block 112
	fless	t2, f0, f3	! block 112
	bne	t2, zero, beq_else.23349
	fsub	f1, f2, f0	! block 114
	fmul	f9, f1, f1	! block 114
	la	tmp, l.16399
	flw	f4, 0(tmp)	! block 114
	la	tmp, l.16400
	flw	f10, 0(tmp)	! block 114
	la	tmp, l.16401
	flw	f11, 0(tmp)	! block 114
	la	tmp, l.16402
	flw	f0, 0(tmp)	! block 114
	fmul	f0, f0, f9	! block 114
	fsub	f0, f11, f0	! block 114
	fmul	f0, f0, f9	! block 114
	fsub	f0, f10, f0	! block 114
	fmul	f0, f0, f9	! block 114
	fsub	f0, f4, f0	! block 114
	fmul	f0, f1, f0	! block 114
	jal	zero, beq_cont.23350
beq_else.23349:
	fmul	f4, f0, f0	! block 115
	la	tmp, l.16399
	flw	f1, 0(tmp)	! block 115
	la	tmp, l.16403
	flw	f9, 0(tmp)	! block 115
	la	tmp, l.16404
	flw	f10, 0(tmp)	! block 115
	la	tmp, l.16405
	flw	f11, 0(tmp)	! block 115
	la	tmp, l.16406
	flw	f0, 0(tmp)	! block 115
	fmul	f0, f0, f4	! block 115
	fsub	f0, f11, f0	! block 115
	fmul	f0, f0, f4	! block 115
	fsub	f0, f10, f0	! block 115
	fmul	f0, f0, f4	! block 115
	fsub	f0, f9, f0	! block 115
	fmul	f0, f0, f4	! block 115
	fsub	f0, f1, f0	! block 115
beq_cont.23350:
	fneg	f4, f0	! block 116
	jal	zero, beq_cont.23348
beq_else.23347:
	fless	t2, f0, f3	! block 113
	bne	t2, zero, beq_else.23351
	fsub	f1, f2, f0	! block 117
	fmul	f9, f1, f1	! block 117
	la	tmp, l.16399
	flw	f4, 0(tmp)	! block 117
	la	tmp, l.16400
	flw	f10, 0(tmp)	! block 117
	la	tmp, l.16401
	flw	f11, 0(tmp)	! block 117
	la	tmp, l.16402
	flw	f0, 0(tmp)	! block 117
	fmul	f0, f0, f9	! block 117
	fsub	f0, f11, f0	! block 117
	fmul	f0, f0, f9	! block 117
	fsub	f0, f10, f0	! block 117
	fmul	f0, f0, f9	! block 117
	fsub	f0, f4, f0	! block 117
	fmul	f4, f1, f0	! block 117
	jal	zero, beq_cont.23352
beq_else.23351:
	fmul	f4, f0, f0	! block 118
	la	tmp, l.16399
	flw	f1, 0(tmp)	! block 118
	la	tmp, l.16403
	flw	f9, 0(tmp)	! block 118
	la	tmp, l.16404
	flw	f10, 0(tmp)	! block 118
	la	tmp, l.16405
	flw	f11, 0(tmp)	! block 118
	la	tmp, l.16406
	flw	f0, 0(tmp)	! block 118
	fmul	f0, f0, f4	! block 118
	fsub	f0, f11, f0	! block 118
	fmul	f0, f0, f4	! block 118
	fsub	f0, f10, f0	! block 118
	fmul	f0, f0, f4	! block 118
	fsub	f0, f9, f0	! block 118
	fmul	f0, f0, f4	! block 118
	fsub	f4, f1, f0	! block 118
beq_cont.23352:
beq_cont.23348:
beq_cont.23340:
	flw	f1, 8(t1)	! block 121
	fmul	f0, f1, f13	! block 121
	floor	f0, f0	! block 121
	fmul	f0, f0, f6	! block 121
	fsub	f0, f1, f0	! block 121
	la	tmp, l.16434
	flw	f1, 0(tmp)	! block 121
	fless	t2, f1, f0	! block 121
	bne	t2, zero, beq_else.23353
	fadd	f0, f0, f6	! block 122
	jal	zero, beq_cont.23354
beq_else.23353:
beq_cont.23354:
	fless	t2, f0, f8	! block 124
	bne	t2, zero, beq_else.23355
	fsub	f6, f0, f8	! block 125
	fless	t2, f6, f2	! block 125
	bne	t2, zero, beq_else.23357
	fsub	f6, f8, f6	! block 127
	fless	t2, f6, f3	! block 127
	bne	t2, zero, beq_else.23359
	fsub	f0, f2, f6	! block 129
	fmul	f6, f0, f0	! block 129
	la	tmp, l.16399
	flw	f3, 0(tmp)	! block 129
	la	tmp, l.16403
	flw	f8, 0(tmp)	! block 129
	la	tmp, l.16404
	flw	f2, 0(tmp)	! block 129
	la	tmp, l.16405
	flw	f1, 0(tmp)	! block 129
	la	tmp, l.16406
	flw	f0, 0(tmp)	! block 129
	fmul	f0, f0, f6	! block 129
	fsub	f0, f1, f0	! block 129
	fmul	f0, f0, f6	! block 129
	fsub	f0, f2, f0	! block 129
	fmul	f0, f0, f6	! block 129
	fsub	f0, f8, f0	! block 129
	fmul	f0, f0, f6	! block 129
	fsub	f0, f3, f0	! block 129
	jal	zero, beq_cont.23360
beq_else.23359:
	fmul	f8, f6, f6	! block 130
	la	tmp, l.16399
	flw	f3, 0(tmp)	! block 130
	la	tmp, l.16400
	flw	f2, 0(tmp)	! block 130
	la	tmp, l.16401
	flw	f1, 0(tmp)	! block 130
	la	tmp, l.16402
	flw	f0, 0(tmp)	! block 130
	fmul	f0, f0, f8	! block 130
	fsub	f0, f1, f0	! block 130
	fmul	f0, f0, f8	! block 130
	fsub	f0, f2, f0	! block 130
	fmul	f0, f0, f8	! block 130
	fsub	f0, f3, f0	! block 130
	fmul	f0, f6, f0	! block 130
beq_cont.23360:
	jal	zero, beq_cont.23358
beq_else.23357:
	fless	t2, f6, f3	! block 128
	bne	t2, zero, beq_else.23361
	fsub	f0, f2, f6	! block 132
	fmul	f6, f0, f0	! block 132
	la	tmp, l.16399
	flw	f3, 0(tmp)	! block 132
	la	tmp, l.16403
	flw	f8, 0(tmp)	! block 132
	la	tmp, l.16404
	flw	f2, 0(tmp)	! block 132
	la	tmp, l.16405
	flw	f1, 0(tmp)	! block 132
	la	tmp, l.16406
	flw	f0, 0(tmp)	! block 132
	fmul	f0, f0, f6	! block 132
	fsub	f0, f1, f0	! block 132
	fmul	f0, f0, f6	! block 132
	fsub	f0, f2, f0	! block 132
	fmul	f0, f0, f6	! block 132
	fsub	f0, f8, f0	! block 132
	fmul	f0, f0, f6	! block 132
	fsub	f0, f3, f0	! block 132
	jal	zero, beq_cont.23362
beq_else.23361:
	fmul	f8, f6, f6	! block 133
	la	tmp, l.16399
	flw	f3, 0(tmp)	! block 133
	la	tmp, l.16400
	flw	f2, 0(tmp)	! block 133
	la	tmp, l.16401
	flw	f1, 0(tmp)	! block 133
	la	tmp, l.16402
	flw	f0, 0(tmp)	! block 133
	fmul	f0, f0, f8	! block 133
	fsub	f0, f1, f0	! block 133
	fmul	f0, f0, f8	! block 133
	fsub	f0, f2, f0	! block 133
	fmul	f0, f0, f8	! block 133
	fsub	f0, f3, f0	! block 133
	fmul	f0, f6, f0	! block 133
beq_cont.23362:
beq_cont.23358:
	fneg	f6, f0	! block 135
	jal	zero, beq_cont.23356
beq_else.23355:
	fless	t2, f0, f2	! block 126
	bne	t2, zero, beq_else.23363
	fsub	f6, f8, f0	! block 136
	fless	t2, f6, f3	! block 136
	bne	t2, zero, beq_else.23365
	fsub	f0, f2, f6	! block 138
	fmul	f6, f0, f0	! block 138
	la	tmp, l.16399
	flw	f3, 0(tmp)	! block 138
	la	tmp, l.16403
	flw	f8, 0(tmp)	! block 138
	la	tmp, l.16404
	flw	f2, 0(tmp)	! block 138
	la	tmp, l.16405
	flw	f1, 0(tmp)	! block 138
	la	tmp, l.16406
	flw	f0, 0(tmp)	! block 138
	fmul	f0, f0, f6	! block 138
	fsub	f0, f1, f0	! block 138
	fmul	f0, f0, f6	! block 138
	fsub	f0, f2, f0	! block 138
	fmul	f0, f0, f6	! block 138
	fsub	f0, f8, f0	! block 138
	fmul	f0, f0, f6	! block 138
	fsub	f6, f3, f0	! block 138
	jal	zero, beq_cont.23366
beq_else.23365:
	fmul	f8, f6, f6	! block 139
	la	tmp, l.16399
	flw	f3, 0(tmp)	! block 139
	la	tmp, l.16400
	flw	f2, 0(tmp)	! block 139
	la	tmp, l.16401
	flw	f1, 0(tmp)	! block 139
	la	tmp, l.16402
	flw	f0, 0(tmp)	! block 139
	fmul	f0, f0, f8	! block 139
	fsub	f0, f1, f0	! block 139
	fmul	f0, f0, f8	! block 139
	fsub	f0, f2, f0	! block 139
	fmul	f0, f0, f8	! block 139
	fsub	f0, f3, f0	! block 139
	fmul	f6, f6, f0	! block 139
beq_cont.23366:
	jal	zero, beq_cont.23364
beq_else.23363:
	fless	t2, f0, f3	! block 137
	bne	t2, zero, beq_else.23367
	fsub	f0, f2, f0	! block 141
	fmul	f6, f0, f0	! block 141
	la	tmp, l.16399
	flw	f3, 0(tmp)	! block 141
	la	tmp, l.16403
	flw	f8, 0(tmp)	! block 141
	la	tmp, l.16404
	flw	f2, 0(tmp)	! block 141
	la	tmp, l.16405
	flw	f1, 0(tmp)	! block 141
	la	tmp, l.16406
	flw	f0, 0(tmp)	! block 141
	fmul	f0, f0, f6	! block 141
	fsub	f0, f1, f0	! block 141
	fmul	f0, f0, f6	! block 141
	fsub	f0, f2, f0	! block 141
	fmul	f0, f0, f6	! block 141
	fsub	f0, f8, f0	! block 141
	fmul	f0, f0, f6	! block 141
	fsub	f6, f3, f0	! block 141
	jal	zero, beq_cont.23368
beq_else.23367:
	fmul	f8, f0, f0	! block 142
	la	tmp, l.16399
	flw	f6, 0(tmp)	! block 142
	la	tmp, l.16400
	flw	f3, 0(tmp)	! block 142
	la	tmp, l.16401
	flw	f2, 0(tmp)	! block 142
	la	tmp, l.16402
	flw	f1, 0(tmp)	! block 142
	fmul	f1, f1, f8	! block 142
	fsub	f1, f2, f1	! block 142
	fmul	f1, f1, f8	! block 142
	fsub	f1, f3, f1	! block 142
	fmul	f1, f1, f8	! block 142
	fsub	f1, f6, f1	! block 142
	fmul	f6, f1, f0	! block 142
beq_cont.23368:
beq_cont.23364:
beq_cont.23356:
	fmul	f11, f7, f4	! block 145
	fmul	f2, f14, f5	! block 145
	fmul	f1, f2, f4	! block 145
	fmul	f0, f12, f6	! block 145
	fsub	f10, f1, f0	! block 145
	fmul	f3, f12, f5	! block 145
	fmul	f1, f3, f4	! block 145
	fmul	f0, f14, f6	! block 145
	fadd	f1, f1, f0	! block 145
	fmul	f9, f7, f6	! block 145
	fmul	f2, f2, f6	! block 145
	fmul	f0, f12, f4	! block 145
	fadd	f8, f2, f0	! block 145
	fmul	f2, f3, f6	! block 145
	fmul	f0, f4, f14	! block 145
	fsub	f13, f2, f0	! block 145
	fneg	f6, f5	! block 145
	fmul	f5, f7, f14	! block 145
	fmul	f12, f12, f7	! block 145
	flw	f2, 0(t0)	! block 145
	flw	f7, 4(t0)	! block 145
	flw	f4, 8(t0)	! block 145
	fsqr	f0, f11	! block 145
	fmul	f3, f0, f2	! block 145
	fsqr	f0, f9	! block 145
	fmul	f0, f0, f7	! block 145
	fadd	f3, f3, f0	! block 145
	fsqr	f0, f6	! block 145
	fmul	f0, f0, f4	! block 145
	fadd	f0, f3, f0	! block 145
	fsw	f0, 0(t0)	! block 145
	fsqr	f0, f10	! block 145
	fmul	f3, f0, f2	! block 145
	fsqr	f0, f8	! block 145
	fmul	f0, f0, f7	! block 145
	fadd	f3, f3, f0	! block 145
	fsqr	f0, f5	! block 145
	fmul	f0, f0, f4	! block 145
	fadd	f0, f3, f0	! block 145
	fsw	f0, 4(t0)	! block 145
	fsqr	f0, f1	! block 145
	fmul	f3, f0, f2	! block 145
	fsqr	f0, f13	! block 145
	fmul	f0, f0, f7	! block 145
	fadd	f3, f3, f0	! block 145
	fsqr	f0, f12	! block 145
	fmul	f0, f0, f4	! block 145
	fadd	f0, f3, f0	! block 145
	fsw	f0, 8(t0)	! block 145
	la	tmp, l.16547
	flw	f3, 0(tmp)	! block 145
	fmul	f0, f2, f10	! block 145
	fmul	f14, f0, f1	! block 145
	fmul	f0, f7, f8	! block 145
	fmul	f0, f0, f13	! block 145
	fadd	f14, f14, f0	! block 145
	fmul	f0, f4, f5	! block 145
	fmul	f0, f0, f12	! block 145
	fadd	f0, f14, f0	! block 145
	fmul	f0, f3, f0	! block 145
	fsw	f0, 0(t1)	! block 145
	la	tmp, l.16547
	flw	f3, 0(tmp)	! block 145
	fmul	f0, f2, f11	! block 145
	fmul	f1, f0, f1	! block 145
	fmul	f0, f7, f9	! block 145
	fmul	f0, f0, f13	! block 145
	fadd	f1, f1, f0	! block 145
	fmul	f0, f4, f6	! block 145
	fmul	f0, f0, f12	! block 145
	fadd	f0, f1, f0	! block 145
	fmul	f0, f3, f0	! block 145
	fsw	f0, 4(t1)	! block 145
	la	tmp, l.16547
	flw	f3, 0(tmp)	! block 145
	fmul	f0, f2, f11	! block 145
	fmul	f1, f0, f10	! block 145
	fmul	f0, f7, f9	! block 145
	fmul	f0, f0, f8	! block 145
	fadd	f1, f1, f0	! block 145
	fmul	f0, f4, f6	! block 145
	fmul	f0, f0, f5	! block 145
	fadd	f0, f1, f0	! block 145
	fmul	f0, f3, f0	! block 145
	fsw	f0, 8(t1)	! block 145
	ret
read_nth_object.2653:
	sw	t0, -4(sp)	! block 1
	lw	t0, 8(t6)	! block 1
	sw	t0, -8(sp)	! block 1
	lw	t0, 4(t6)	! block 1
	sw	t0, -12(sp)	! block 1
	read_int	t0	! block 1
	sw	t0, -16(sp)	! block 1
	li	t0, -1	! block 1
	lw	t1, -16(sp)	! block 1
	bne	t1, t0, beq_else.23369
	li	t0, 0	! block 2
	ret
beq_else.23369:
	read_int	t0	! block 3
	sw	t0, -20(sp)	! block 3
	read_int	t0	! block 3
	sw	t0, -24(sp)	! block 3
	read_int	t0	! block 3
	sw	t0, -28(sp)	! block 3
	li	t0, 3	! block 3
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 32	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 32	! block 3
	sw	t0, -32(sp)	! block 3
	read_float	f0	! block 3
	lw	t0, -32(sp)	! block 3
	fsw	f0, 0(t0)	! block 3
	read_float	f0	! block 3
	lw	t0, -32(sp)	! block 3
	fsw	f0, 4(t0)	! block 3
	read_float	f0	! block 3
	lw	t0, -32(sp)	! block 3
	fsw	f0, 8(t0)	! block 3
	li	t0, 3	! block 3
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
	sw	t0, -36(sp)	! block 3
	read_float	f0	! block 3
	lw	t0, -36(sp)	! block 3
	fsw	f0, 0(t0)	! block 3
	read_float	f0	! block 3
	lw	t0, -36(sp)	! block 3
	fsw	f0, 4(t0)	! block 3
	read_float	f0	! block 3
	lw	t0, -36(sp)	! block 3
	fsw	f0, 8(t0)	! block 3
	read_float	f0	! block 3
	fisneg	t0, f0	! block 3
	sw	t0, -40(sp)	! block 3
	li	t0, 2	! block 3
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 48	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 48	! block 3
	sw	t0, -44(sp)	! block 3
	read_float	f0	! block 3
	lw	t0, -44(sp)	! block 3
	fsw	f0, 0(t0)	! block 3
	read_float	f0	! block 3
	lw	t0, -44(sp)	! block 3
	fsw	f0, 4(t0)	! block 3
	li	t0, 3	! block 3
	la	tmp, l.16434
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
	read_float	f0	! block 3
	lw	t0, -48(sp)	! block 3
	fsw	f0, 8(t0)	! block 3
	li	t0, 3	! block 3
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 56	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 56	! block 3
	sw	t0, -52(sp)	! block 3
	lw	t0, -28(sp)	! block 3
	bne	t0, zero, beq_else.23370
	jal	zero, beq_cont.23371
beq_else.23370:
	read_float	f0	! block 5
	la	tmp, l.16433
	flw	f1, 0(tmp)	! block 5
	fmul	f0, f0, f1	! block 5
	lw	t0, -52(sp)	! block 5
	fsw	f0, 0(t0)	! block 5
	read_float	f0	! block 5
	la	tmp, l.16433
	flw	f1, 0(tmp)	! block 5
	fmul	f0, f0, f1	! block 5
	lw	t0, -52(sp)	! block 5
	fsw	f0, 4(t0)	! block 5
	read_float	f0	! block 5
	la	tmp, l.16433
	flw	f1, 0(tmp)	! block 5
	fmul	f0, f0, f1	! block 5
	lw	t0, -52(sp)	! block 5
	fsw	f0, 8(t0)	! block 5
beq_cont.23371:
	li	t1, 2	! block 6
	lw	t0, -20(sp)	! block 6
	bne	t0, t1, beq_else.23372
	li	t0, 1	! block 7
	sw	t0, -56(sp)	! block 7
	jal	zero, beq_cont.23373
beq_else.23372:
	lw	t0, -40(sp)	! block 8
	sw	t0, -56(sp)	! block 8
beq_cont.23373:
	li	t0, 4	! block 9
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 9
	subi	sp, sp, 64	! block 9
	sw	ra, 0(sp)	! block 9
	jal	ra, min_caml_create_float_array	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 64	! block 9
	mv	t1, hp	! block 9
	addi	hp, hp, 48	! block 9
	sw	t0, 40(t1)	! block 9
	lw	t0, -52(sp)	! block 9
	sw	t0, 36(t1)	! block 9
	lw	t0, -48(sp)	! block 9
	sw	t0, 32(t1)	! block 9
	lw	t0, -44(sp)	! block 9
	sw	t0, 28(t1)	! block 9
	lw	t0, -56(sp)	! block 9
	sw	t0, 24(t1)	! block 9
	lw	t0, -36(sp)	! block 9
	sw	t0, 20(t1)	! block 9
	lw	t0, -32(sp)	! block 9
	sw	t0, 16(t1)	! block 9
	lw	t0, -28(sp)	! block 9
	sw	t0, 12(t1)	! block 9
	lw	t0, -24(sp)	! block 9
	sw	t0, 8(t1)	! block 9
	lw	t0, -20(sp)	! block 9
	sw	t0, 4(t1)	! block 9
	lw	t0, -16(sp)	! block 9
	sw	t0, 0(t1)	! block 9
	lw	t0, -4(sp)	! block 9
	slli	t2, t0, 2	! block 9
	lw	t0, -12(sp)	! block 9
	add	t0, t0, t2	! block 9
	sw	t1, 0(t0)	! block 9
	li	t1, 3	! block 9
	lw	t0, -20(sp)	! block 9
	bne	t0, t1, beq_else.23374
	lw	t0, -32(sp)	! block 10
	flw	f1, 0(t0)	! block 10
	fiszero	t0, f1	! block 10
	bne	t0, zero, beq_else.23376
	fiszero	t0, f1	! block 12
	bne	t0, zero, beq_else.23378
	fispos	t0, f1	! block 14
	bne	t0, zero, beq_else.23380
	la	tmp, l.16593
	flw	f0, 0(tmp)	! block 16
	jal	zero, beq_cont.23381
beq_else.23380:
	la	tmp, l.16399
	flw	f0, 0(tmp)	! block 17
beq_cont.23381:
	jal	zero, beq_cont.23379
beq_else.23378:
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 15
beq_cont.23379:
	fsqr	f1, f1	! block 19
	finv	f1, f1	! block 19
	fmul	f0, f0, f1	! block 19
	jal	zero, beq_cont.23377
beq_else.23376:
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 13
beq_cont.23377:
	lw	t0, -32(sp)	! block 20
	fsw	f0, 0(t0)	! block 20
	lw	t0, -32(sp)	! block 20
	flw	f1, 4(t0)	! block 20
	fiszero	t0, f1	! block 20
	bne	t0, zero, beq_else.23382
	fiszero	t0, f1	! block 21
	bne	t0, zero, beq_else.23384
	fispos	t0, f1	! block 23
	bne	t0, zero, beq_else.23386
	la	tmp, l.16593
	flw	f0, 0(tmp)	! block 25
	jal	zero, beq_cont.23387
beq_else.23386:
	la	tmp, l.16399
	flw	f0, 0(tmp)	! block 26
beq_cont.23387:
	jal	zero, beq_cont.23385
beq_else.23384:
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 24
beq_cont.23385:
	fsqr	f1, f1	! block 28
	finv	f1, f1	! block 28
	fmul	f0, f0, f1	! block 28
	jal	zero, beq_cont.23383
beq_else.23382:
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 22
beq_cont.23383:
	lw	t0, -32(sp)	! block 29
	fsw	f0, 4(t0)	! block 29
	lw	t0, -32(sp)	! block 29
	flw	f1, 8(t0)	! block 29
	fiszero	t0, f1	! block 29
	bne	t0, zero, beq_else.23388
	fiszero	t0, f1	! block 30
	bne	t0, zero, beq_else.23390
	fispos	t0, f1	! block 32
	bne	t0, zero, beq_else.23392
	la	tmp, l.16593
	flw	f0, 0(tmp)	! block 34
	jal	zero, beq_cont.23393
beq_else.23392:
	la	tmp, l.16399
	flw	f0, 0(tmp)	! block 35
beq_cont.23393:
	jal	zero, beq_cont.23391
beq_else.23390:
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 33
beq_cont.23391:
	fsqr	f1, f1	! block 37
	finv	f1, f1	! block 37
	fmul	f0, f0, f1	! block 37
	jal	zero, beq_cont.23389
beq_else.23388:
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 31
beq_cont.23389:
	lw	t0, -32(sp)	! block 38
	fsw	f0, 8(t0)	! block 38
	jal	zero, beq_cont.23375
beq_else.23374:
	li	t1, 2	! block 11
	lw	t0, -20(sp)	! block 11
	bne	t0, t1, beq_else.23394
	lw	t0, -40(sp)	! block 39
	xori	t1, t0, 1	! block 39
	lw	t0, -32(sp)	! block 39
	flw	f0, 0(t0)	! block 39
	fsqr	f0, f0	! block 39
	lw	t0, -32(sp)	! block 39
	flw	f1, 4(t0)	! block 39
	fsqr	f1, f1	! block 39
	fadd	f0, f0, f1	! block 39
	lw	t0, -32(sp)	! block 39
	flw	f1, 8(t0)	! block 39
	fsqr	f1, f1	! block 39
	fadd	f0, f0, f1	! block 39
	fsqrt	f1, f0	! block 39
	fiszero	t0, f1	! block 39
	bne	t0, zero, beq_else.23396
	bne	t1, zero, beq_else.23398
	la	tmp, l.16399
	flw	f0, 0(tmp)	! block 43
	finv	f1, f1	! block 43
	fmul	f1, f0, f1	! block 43
	jal	zero, beq_cont.23399
beq_else.23398:
	la	tmp, l.16593
	flw	f0, 0(tmp)	! block 44
	finv	f1, f1	! block 44
	fmul	f1, f0, f1	! block 44
beq_cont.23399:
	jal	zero, beq_cont.23397
beq_else.23396:
	la	tmp, l.16399
	flw	f1, 0(tmp)	! block 42
beq_cont.23397:
	lw	t0, -32(sp)	! block 46
	flw	f0, 0(t0)	! block 46
	fmul	f0, f0, f1	! block 46
	lw	t0, -32(sp)	! block 46
	fsw	f0, 0(t0)	! block 46
	lw	t0, -32(sp)	! block 46
	flw	f0, 4(t0)	! block 46
	fmul	f0, f0, f1	! block 46
	lw	t0, -32(sp)	! block 46
	fsw	f0, 4(t0)	! block 46
	lw	t0, -32(sp)	! block 46
	flw	f0, 8(t0)	! block 46
	fmul	f0, f0, f1	! block 46
	lw	t0, -32(sp)	! block 46
	fsw	f0, 8(t0)	! block 46
	jal	zero, beq_cont.23395
beq_else.23394:
beq_cont.23395:
beq_cont.23375:
	lw	t0, -28(sp)	! block 48
	bne	t0, zero, beq_else.23400
	jal	zero, beq_cont.23401
beq_else.23400:
	lw	t6, -8(sp)	! block 50
	lw	t0, -32(sp)	! block 50
	lw	t1, -52(sp)	! block 50
	subi	sp, sp, 64	! block 50
	sw	ra, 0(sp)	! block 50
	lw	tmp, 0(t6)	! block 50
	jalr	ra, tmp, 0	! block 50
	lw	ra, 0(sp)	! block 50
	addi	sp, sp, 64	! block 50
beq_cont.23401:
	li	t0, 1	! block 51
	ret
read_net_item.2659:
	sw	t0, -4(sp)	! block 1
	read_int	t0	! block 1
	sw	t0, -8(sp)	! block 1
	li	t1, -1	! block 1
	lw	t0, -8(sp)	! block 1
	bne	t0, t1, beq_else.23402
	lw	t0, -4(sp)	! block 2
	addi	t0, t0, 1	! block 2
	jal	zero, min_caml_create_array	! block 2
beq_else.23402:
	lw	t0, -4(sp)	! block 3
	addi	t0, t0, 1	! block 3
	sw	t0, -12(sp)	! block 3
	read_int	t0	! block 3
	sw	t0, -16(sp)	! block 3
	li	t1, -1	! block 3
	lw	t0, -16(sp)	! block 3
	bne	t0, t1, beq_else.23403
	lw	t0, -12(sp)	! block 4
	addi	t0, t0, 1	! block 4
	subi	sp, sp, 24	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, min_caml_create_array	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 24	! block 4
	jal	zero, beq_cont.23404
beq_else.23403:
	lw	t0, -12(sp)	! block 5
	addi	t0, t0, 1	! block 5
	sw	t0, -20(sp)	! block 5
	read_int	t0	! block 5
	sw	t0, -24(sp)	! block 5
	li	t1, -1	! block 5
	lw	t0, -24(sp)	! block 5
	bne	t0, t1, beq_else.23405
	lw	t0, -20(sp)	! block 6
	addi	t0, t0, 1	! block 6
	subi	sp, sp, 32	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, min_caml_create_array	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 32	! block 6
	jal	zero, beq_cont.23406
beq_else.23405:
	lw	t0, -20(sp)	! block 7
	addi	t0, t0, 1	! block 7
	sw	t0, -28(sp)	! block 7
	read_int	t0	! block 7
	sw	t0, -32(sp)	! block 7
	li	t1, -1	! block 7
	lw	t0, -32(sp)	! block 7
	bne	t0, t1, beq_else.23407
	lw	t0, -28(sp)	! block 8
	addi	t0, t0, 1	! block 8
	subi	sp, sp, 40	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 40	! block 8
	jal	zero, beq_cont.23408
beq_else.23407:
	lw	t0, -28(sp)	! block 9
	addi	t0, t0, 1	! block 9
	subi	sp, sp, 40	! block 9
	sw	ra, 0(sp)	! block 9
	jal	ra, read_net_item.2659	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 40	! block 9
	lw	t1, -28(sp)	! block 9
	slli	t1, t1, 2	! block 9
	add	t2, t0, t1	! block 9
	lw	t1, -32(sp)	! block 9
	sw	t1, 0(t2)	! block 9
beq_cont.23408:
	lw	t1, -20(sp)	! block 10
	slli	t1, t1, 2	! block 10
	add	t2, t0, t1	! block 10
	lw	t1, -24(sp)	! block 10
	sw	t1, 0(t2)	! block 10
beq_cont.23406:
	lw	t1, -12(sp)	! block 11
	slli	t1, t1, 2	! block 11
	add	t2, t0, t1	! block 11
	lw	t1, -16(sp)	! block 11
	sw	t1, 0(t2)	! block 11
beq_cont.23404:
	lw	t1, -4(sp)	! block 12
	slli	t1, t1, 2	! block 12
	add	t2, t0, t1	! block 12
	lw	t1, -8(sp)	! block 12
	sw	t1, 0(t2)	! block 12
	ret
read_or_network.2661:
	sw	t0, -4(sp)	! block 1
	read_int	t0	! block 1
	sw	t0, -8(sp)	! block 1
	li	t1, -1	! block 1
	lw	t0, -8(sp)	! block 1
	bne	t0, t1, beq_else.23409
	li	t0, 1	! block 2
	subi	sp, sp, 16	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, min_caml_create_array	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 16	! block 2
	sw	t0, -12(sp)	! block 2
	jal	zero, beq_cont.23410
beq_else.23409:
	read_int	t0	! block 3
	sw	t0, -16(sp)	! block 3
	li	t1, -1	! block 3
	lw	t0, -16(sp)	! block 3
	bne	t0, t1, beq_else.23411
	li	t0, 2	! block 4
	subi	sp, sp, 24	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, min_caml_create_array	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 24	! block 4
	jal	zero, beq_cont.23412
beq_else.23411:
	read_int	t0	! block 5
	sw	t0, -20(sp)	! block 5
	li	t1, -1	! block 5
	lw	t0, -20(sp)	! block 5
	bne	t0, t1, beq_else.23413
	li	t0, 3	! block 6
	subi	sp, sp, 24	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, min_caml_create_array	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 24	! block 6
	jal	zero, beq_cont.23414
beq_else.23413:
	li	t0, 3	! block 7
	subi	sp, sp, 24	! block 7
	sw	ra, 0(sp)	! block 7
	jal	ra, read_net_item.2659	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 24	! block 7
	lw	t1, -20(sp)	! block 7
	sw	t1, 8(t0)	! block 7
beq_cont.23414:
	lw	t1, -16(sp)	! block 8
	sw	t1, 4(t0)	! block 8
beq_cont.23412:
	lw	t1, -8(sp)	! block 9
	sw	t1, 0(t0)	! block 9
	sw	t0, -12(sp)	! block 9
beq_cont.23410:
	lw	t0, -12(sp)	! block 10
	lw	t0, 0(t0)	! block 10
	li	t1, -1	! block 10
	bne	t0, t1, beq_else.23415
	lw	t0, -4(sp)	! block 11
	addi	t0, t0, 1	! block 11
	lw	t1, -12(sp)	! block 11
	jal	zero, min_caml_create_array	! block 11
beq_else.23415:
	lw	t0, -4(sp)	! block 12
	addi	t0, t0, 1	! block 12
	sw	t0, -24(sp)	! block 12
	read_int	t0	! block 12
	sw	t0, -28(sp)	! block 12
	li	t1, -1	! block 12
	lw	t0, -28(sp)	! block 12
	bne	t0, t1, beq_else.23416
	li	t0, 1	! block 13
	subi	sp, sp, 32	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 32	! block 13
	sw	t0, -32(sp)	! block 13
	jal	zero, beq_cont.23417
beq_else.23416:
	read_int	t0	! block 14
	sw	t0, -36(sp)	! block 14
	li	t1, -1	! block 14
	lw	t0, -36(sp)	! block 14
	bne	t0, t1, beq_else.23418
	li	t0, 2	! block 15
	subi	sp, sp, 40	! block 15
	sw	ra, 0(sp)	! block 15
	jal	ra, min_caml_create_array	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 40	! block 15
	jal	zero, beq_cont.23419
beq_else.23418:
	li	t0, 2	! block 16
	subi	sp, sp, 40	! block 16
	sw	ra, 0(sp)	! block 16
	jal	ra, read_net_item.2659	! block 16
	lw	ra, 0(sp)	! block 16
	addi	sp, sp, 40	! block 16
	lw	t1, -36(sp)	! block 16
	sw	t1, 4(t0)	! block 16
beq_cont.23419:
	lw	t1, -28(sp)	! block 17
	sw	t1, 0(t0)	! block 17
	sw	t0, -32(sp)	! block 17
beq_cont.23417:
	lw	t0, -32(sp)	! block 18
	lw	t0, 0(t0)	! block 18
	li	t1, -1	! block 18
	bne	t0, t1, beq_else.23420
	lw	t0, -24(sp)	! block 19
	addi	t0, t0, 1	! block 19
	lw	t1, -32(sp)	! block 19
	subi	sp, sp, 40	! block 19
	sw	ra, 0(sp)	! block 19
	jal	ra, min_caml_create_array	! block 19
	lw	ra, 0(sp)	! block 19
	addi	sp, sp, 40	! block 19
	jal	zero, beq_cont.23421
beq_else.23420:
	lw	t0, -24(sp)	! block 20
	addi	t0, t0, 1	! block 20
	sw	t0, -40(sp)	! block 20
	read_int	t0	! block 20
	sw	t0, -44(sp)	! block 20
	li	t1, -1	! block 20
	lw	t0, -44(sp)	! block 20
	bne	t0, t1, beq_else.23422
	li	t0, 1	! block 21
	subi	sp, sp, 48	! block 21
	sw	ra, 0(sp)	! block 21
	jal	ra, min_caml_create_array	! block 21
	lw	ra, 0(sp)	! block 21
	addi	sp, sp, 48	! block 21
	sw	t0, -48(sp)	! block 21
	jal	zero, beq_cont.23423
beq_else.23422:
	li	t0, 1	! block 22
	subi	sp, sp, 56	! block 22
	sw	ra, 0(sp)	! block 22
	jal	ra, read_net_item.2659	! block 22
	lw	ra, 0(sp)	! block 22
	addi	sp, sp, 56	! block 22
	lw	t1, -44(sp)	! block 22
	sw	t1, 0(t0)	! block 22
	sw	t0, -48(sp)	! block 22
beq_cont.23423:
	li	t0, 0	! block 23
	lw	t1, -48(sp)	! block 23
	lw	t1, 0(t1)	! block 23
	li	t2, -1	! block 23
	bne	t1, t2, beq_else.23424
	lw	t0, -40(sp)	! block 24
	addi	t0, t0, 1	! block 24
	lw	t1, -48(sp)	! block 24
	subi	sp, sp, 56	! block 24
	sw	ra, 0(sp)	! block 24
	jal	ra, min_caml_create_array	! block 24
	lw	ra, 0(sp)	! block 24
	addi	sp, sp, 56	! block 24
	jal	zero, beq_cont.23425
beq_else.23424:
	lw	t1, -40(sp)	! block 25
	addi	t1, t1, 1	! block 25
	sw	t1, -52(sp)	! block 25
	subi	sp, sp, 56	! block 25
	sw	ra, 0(sp)	! block 25
	jal	ra, read_net_item.2659	! block 25
	lw	ra, 0(sp)	! block 25
	addi	sp, sp, 56	! block 25
	sw	t0, -56(sp)	! block 25
	lw	t0, -56(sp)	! block 25
	lw	t0, 0(t0)	! block 25
	li	t1, -1	! block 25
	bne	t0, t1, beq_else.23426
	lw	t0, -52(sp)	! block 26
	addi	t0, t0, 1	! block 26
	lw	t1, -56(sp)	! block 26
	subi	sp, sp, 64	! block 26
	sw	ra, 0(sp)	! block 26
	jal	ra, min_caml_create_array	! block 26
	lw	ra, 0(sp)	! block 26
	addi	sp, sp, 64	! block 26
	jal	zero, beq_cont.23427
beq_else.23426:
	lw	t0, -52(sp)	! block 27
	addi	t0, t0, 1	! block 27
	subi	sp, sp, 64	! block 27
	sw	ra, 0(sp)	! block 27
	jal	ra, read_or_network.2661	! block 27
	lw	ra, 0(sp)	! block 27
	addi	sp, sp, 64	! block 27
	lw	t1, -52(sp)	! block 27
	slli	t1, t1, 2	! block 27
	add	t2, t0, t1	! block 27
	lw	t1, -56(sp)	! block 27
	sw	t1, 0(t2)	! block 27
beq_cont.23427:
	lw	t1, -40(sp)	! block 28
	slli	t1, t1, 2	! block 28
	add	t2, t0, t1	! block 28
	lw	t1, -48(sp)	! block 28
	sw	t1, 0(t2)	! block 28
beq_cont.23425:
	lw	t1, -24(sp)	! block 29
	slli	t1, t1, 2	! block 29
	add	t2, t0, t1	! block 29
	lw	t1, -32(sp)	! block 29
	sw	t1, 0(t2)	! block 29
beq_cont.23421:
	lw	t1, -4(sp)	! block 30
	slli	t1, t1, 2	! block 30
	add	t2, t0, t1	! block 30
	lw	t1, -12(sp)	! block 30
	sw	t1, 0(t2)	! block 30
	ret
solver_rect.2676:
	mv	t2, t6	! block 1
	lw	t5, 4(t2)	! block 1
	flw	f3, 0(t1)	! block 1
	fiszero	t2, f3	! block 1
	bne	t2, zero, beq_else.23428
	lw	t2, 16(t0)	! block 2
	lw	t3, 24(t0)	! block 2
	flw	f3, 0(t1)	! block 2
	fisneg	t4, f3	! block 2
	xor	t3, t3, t4	! block 2
	flw	f3, 0(t2)	! block 2
	bne	t3, zero, beq_else.23430
	fneg	f3, f3	! block 4
	jal	zero, beq_cont.23431
beq_else.23430:
beq_cont.23431:
	fsub	f4, f3, f0	! block 6
	flw	f3, 0(t1)	! block 6
	finv	f3, f3	! block 6
	fmul	f5, f4, f3	! block 6
	flw	f3, 4(t1)	! block 6
	fmul	f3, f3, f5	! block 6
	fadd	f3, f3, f1	! block 6
	fabs	f4, f3	! block 6
	flw	f3, 4(t2)	! block 6
	fless	t3, f4, f3	! block 6
	bne	t3, zero, beq_else.23432
	li	t2, 0	! block 7
	jal	zero, beq_cont.23433
beq_else.23432:
	flw	f3, 8(t1)	! block 8
	fmul	f3, f3, f5	! block 8
	fadd	f3, f3, f2	! block 8
	fabs	f4, f3	! block 8
	flw	f3, 8(t2)	! block 8
	fless	t2, f4, f3	! block 8
	bne	t2, zero, beq_else.23434
	li	t2, 0	! block 9
	jal	zero, beq_cont.23435
beq_else.23434:
	fsw	f5, 0(t5)	! block 10
	li	t2, 1	! block 10
beq_cont.23435:
beq_cont.23433:
	jal	zero, beq_cont.23429
beq_else.23428:
	li	t2, 0	! block 3
beq_cont.23429:
	bne	t2, zero, beq_else.23436
	flw	f3, 4(t1)	! block 14
	fiszero	t2, f3	! block 14
	bne	t2, zero, beq_else.23437
	lw	t2, 16(t0)	! block 16
	lw	t3, 24(t0)	! block 16
	flw	f3, 4(t1)	! block 16
	fisneg	t4, f3	! block 16
	xor	t3, t3, t4	! block 16
	flw	f3, 4(t2)	! block 16
	bne	t3, zero, beq_else.23439
	fneg	f3, f3	! block 18
	jal	zero, beq_cont.23440
beq_else.23439:
beq_cont.23440:
	fsub	f4, f3, f1	! block 20
	flw	f3, 4(t1)	! block 20
	finv	f3, f3	! block 20
	fmul	f5, f4, f3	! block 20
	flw	f3, 8(t1)	! block 20
	fmul	f3, f3, f5	! block 20
	fadd	f3, f3, f2	! block 20
	fabs	f4, f3	! block 20
	flw	f3, 8(t2)	! block 20
	fless	t3, f4, f3	! block 20
	bne	t3, zero, beq_else.23441
	li	t2, 0	! block 21
	jal	zero, beq_cont.23442
beq_else.23441:
	flw	f3, 0(t1)	! block 22
	fmul	f3, f3, f5	! block 22
	fadd	f3, f3, f0	! block 22
	fabs	f4, f3	! block 22
	flw	f3, 0(t2)	! block 22
	fless	t2, f4, f3	! block 22
	bne	t2, zero, beq_else.23443
	li	t2, 0	! block 23
	jal	zero, beq_cont.23444
beq_else.23443:
	fsw	f5, 0(t5)	! block 24
	li	t2, 1	! block 24
beq_cont.23444:
beq_cont.23442:
	jal	zero, beq_cont.23438
beq_else.23437:
	li	t2, 0	! block 17
beq_cont.23438:
	bne	t2, zero, beq_else.23445
	flw	f3, 8(t1)	! block 28
	fiszero	t2, f3	! block 28
	bne	t2, zero, beq_else.23446
	lw	t2, 16(t0)	! block 30
	lw	t0, 24(t0)	! block 30
	flw	f3, 8(t1)	! block 30
	fisneg	t3, f3	! block 30
	xor	t0, t0, t3	! block 30
	flw	f3, 8(t2)	! block 30
	bne	t0, zero, beq_else.23448
	fneg	f3, f3	! block 32
	jal	zero, beq_cont.23449
beq_else.23448:
beq_cont.23449:
	fsub	f3, f3, f2	! block 34
	flw	f2, 8(t1)	! block 34
	finv	f2, f2	! block 34
	fmul	f3, f3, f2	! block 34
	flw	f2, 0(t1)	! block 34
	fmul	f2, f2, f3	! block 34
	fadd	f0, f2, f0	! block 34
	fabs	f2, f0	! block 34
	flw	f0, 0(t2)	! block 34
	fless	t0, f2, f0	! block 34
	bne	t0, zero, beq_else.23450
	li	t0, 0	! block 35
	jal	zero, beq_cont.23451
beq_else.23450:
	flw	f0, 4(t1)	! block 36
	fmul	f0, f0, f3	! block 36
	fadd	f0, f0, f1	! block 36
	fabs	f1, f0	! block 36
	flw	f0, 4(t2)	! block 36
	fless	t0, f1, f0	! block 36
	bne	t0, zero, beq_else.23452
	li	t0, 0	! block 37
	jal	zero, beq_cont.23453
beq_else.23452:
	fsw	f3, 0(t5)	! block 38
	li	t0, 1	! block 38
beq_cont.23453:
beq_cont.23451:
	jal	zero, beq_cont.23447
beq_else.23446:
	li	t0, 0	! block 31
beq_cont.23447:
	bne	t0, zero, beq_else.23454
	li	t0, 0	! block 42
	ret
beq_else.23454:
	li	t0, 3	! block 43
	ret
beq_else.23445:
	li	t0, 2	! block 29
	ret
beq_else.23436:
	li	t0, 1	! block 15
	ret
solver_second.2701:
	lw	t3, 4(t6)	! block 1
	flw	f6, 0(t1)	! block 1
	flw	f7, 4(t1)	! block 1
	flw	f8, 8(t1)	! block 1
	fsqr	f4, f6	! block 1
	lw	t2, 16(t0)	! block 1
	flw	f3, 0(t2)	! block 1
	fmul	f5, f4, f3	! block 1
	fsqr	f4, f7	! block 1
	lw	t2, 16(t0)	! block 1
	flw	f3, 4(t2)	! block 1
	fmul	f3, f4, f3	! block 1
	fadd	f5, f5, f3	! block 1
	fsqr	f4, f8	! block 1
	lw	t2, 16(t0)	! block 1
	flw	f3, 8(t2)	! block 1
	fmul	f3, f4, f3	! block 1
	fadd	f5, f5, f3	! block 1
	lw	t2, 12(t0)	! block 1
	bne	t2, zero, beq_else.23455
	jal	zero, beq_cont.23456
beq_else.23455:
	fmul	f4, f7, f8	! block 3
	lw	t2, 36(t0)	! block 3
	flw	f3, 0(t2)	! block 3
	fmul	f3, f4, f3	! block 3
	fadd	f5, f3, f5	! block 3
	fmul	f4, f6, f8	! block 3
	lw	t2, 36(t0)	! block 3
	flw	f3, 4(t2)	! block 3
	fmul	f3, f4, f3	! block 3
	fadd	f5, f5, f3	! block 3
	fmul	f4, f6, f7	! block 3
	lw	t2, 36(t0)	! block 3
	flw	f3, 8(t2)	! block 3
	fmul	f3, f4, f3	! block 3
	fadd	f5, f5, f3	! block 3
beq_cont.23456:
	fiszero	t2, f5	! block 4
	bne	t2, zero, beq_else.23457
	flw	f9, 0(t1)	! block 5
	flw	f8, 4(t1)	! block 5
	flw	f10, 8(t1)	! block 5
	fmul	f4, f9, f0	! block 5
	lw	t1, 16(t0)	! block 5
	flw	f3, 0(t1)	! block 5
	fmul	f6, f4, f3	! block 5
	fmul	f4, f8, f1	! block 5
	lw	t1, 16(t0)	! block 5
	flw	f3, 4(t1)	! block 5
	fmul	f3, f4, f3	! block 5
	fadd	f6, f6, f3	! block 5
	fmul	f4, f10, f2	! block 5
	lw	t1, 16(t0)	! block 5
	flw	f3, 8(t1)	! block 5
	fmul	f3, f4, f3	! block 5
	fadd	f4, f6, f3	! block 5
	lw	t1, 12(t0)	! block 5
	bne	t1, zero, beq_else.23458
	jal	zero, beq_cont.23459
beq_else.23458:
	fmul	f6, f10, f1	! block 8
	fmul	f3, f8, f2	! block 8
	fadd	f6, f6, f3	! block 8
	lw	t1, 36(t0)	! block 8
	flw	f3, 0(t1)	! block 8
	fmul	f7, f6, f3	! block 8
	fmul	f6, f9, f2	! block 8
	fmul	f3, f10, f0	! block 8
	fadd	f6, f6, f3	! block 8
	lw	t1, 36(t0)	! block 8
	flw	f3, 4(t1)	! block 8
	fmul	f3, f6, f3	! block 8
	fadd	f7, f7, f3	! block 8
	fmul	f6, f9, f1	! block 8
	fmul	f3, f8, f0	! block 8
	fadd	f6, f6, f3	! block 8
	lw	t1, 36(t0)	! block 8
	flw	f3, 8(t1)	! block 8
	fmul	f3, f6, f3	! block 8
	fadd	f3, f7, f3	! block 8
	fhalf	f3, f3	! block 8
	fadd	f4, f4, f3	! block 8
beq_cont.23459:
	fsqr	f6, f0	! block 9
	lw	t1, 16(t0)	! block 9
	flw	f3, 0(t1)	! block 9
	fmul	f7, f6, f3	! block 9
	fsqr	f6, f1	! block 9
	lw	t1, 16(t0)	! block 9
	flw	f3, 4(t1)	! block 9
	fmul	f3, f6, f3	! block 9
	fadd	f7, f7, f3	! block 9
	fsqr	f6, f2	! block 9
	lw	t1, 16(t0)	! block 9
	flw	f3, 8(t1)	! block 9
	fmul	f3, f6, f3	! block 9
	fadd	f3, f7, f3	! block 9
	lw	t1, 12(t0)	! block 9
	bne	t1, zero, beq_else.23460
	jal	zero, beq_cont.23461
beq_else.23460:
	fmul	f7, f1, f2	! block 11
	lw	t1, 36(t0)	! block 11
	flw	f6, 0(t1)	! block 11
	fmul	f6, f7, f6	! block 11
	fadd	f6, f6, f3	! block 11
	fmul	f3, f0, f2	! block 11
	lw	t1, 36(t0)	! block 11
	flw	f2, 4(t1)	! block 11
	fmul	f2, f3, f2	! block 11
	fadd	f2, f6, f2	! block 11
	fmul	f1, f0, f1	! block 11
	lw	t1, 36(t0)	! block 11
	flw	f0, 8(t1)	! block 11
	fmul	f0, f1, f0	! block 11
	fadd	f3, f2, f0	! block 11
beq_cont.23461:
	lw	t2, 4(t0)	! block 12
	li	t1, 3	! block 12
	bne	t2, t1, beq_else.23462
	la	tmp, l.16399
	flw	f0, 0(tmp)	! block 13
	fsub	f3, f3, f0	! block 13
	jal	zero, beq_cont.23463
beq_else.23462:
beq_cont.23463:
	fsqr	f1, f4	! block 15
	fmul	f0, f5, f3	! block 15
	fsub	f0, f1, f0	! block 15
	fispos	t1, f0	! block 15
	bne	t1, zero, beq_else.23464
	li	t0, 0	! block 16
	ret
beq_else.23464:
	fsqrt	f0, f0	! block 17
	lw	t0, 24(t0)	! block 17
	bne	t0, zero, beq_else.23465
	fneg	f0, f0	! block 18
	jal	zero, beq_cont.23466
beq_else.23465:
beq_cont.23466:
	fsub	f1, f0, f4	! block 20
	finv	f0, f5	! block 20
	fmul	f0, f1, f0	! block 20
	fsw	f0, 0(t3)	! block 20
	li	t0, 1	! block 20
	ret
beq_else.23457:
	li	t0, 0	! block 6
	ret
solver_rect_fast.2711:
	mv	t3, t6	! block 1
	lw	t4, 4(t3)	! block 1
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
	fless	t3, f4, f3	! block 1
	bne	t3, zero, beq_else.23467
	li	t3, 0	! block 2
	jal	zero, beq_cont.23468
beq_else.23467:
	flw	f3, 8(t1)	! block 3
	fmul	f3, f3, f5	! block 3
	fadd	f3, f3, f2	! block 3
	fabs	f4, f3	! block 3
	lw	t3, 16(t0)	! block 3
	flw	f3, 8(t3)	! block 3
	fless	t3, f4, f3	! block 3
	bne	t3, zero, beq_else.23469
	li	t3, 0	! block 4
	jal	zero, beq_cont.23470
beq_else.23469:
	flw	f3, 4(t2)	! block 5
	fiszero	t3, f3	! block 5
	xori	t3, t3, 1	! block 5
beq_cont.23470:
beq_cont.23468:
	bne	t3, zero, beq_else.23471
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
	fless	t3, f4, f3	! block 8
	bne	t3, zero, beq_else.23472
	li	t3, 0	! block 10
	jal	zero, beq_cont.23473
beq_else.23472:
	flw	f3, 8(t1)	! block 11
	fmul	f3, f3, f5	! block 11
	fadd	f3, f3, f2	! block 11
	fabs	f4, f3	! block 11
	lw	t3, 16(t0)	! block 11
	flw	f3, 8(t3)	! block 11
	fless	t3, f4, f3	! block 11
	bne	t3, zero, beq_else.23474
	li	t3, 0	! block 12
	jal	zero, beq_cont.23475
beq_else.23474:
	flw	f3, 12(t2)	! block 13
	fiszero	t3, f3	! block 13
	xori	t3, t3, 1	! block 13
beq_cont.23475:
beq_cont.23473:
	bne	t3, zero, beq_else.23476
	flw	f3, 16(t2)	! block 16
	fsub	f3, f3, f2	! block 16
	flw	f2, 20(t2)	! block 16
	fmul	f3, f3, f2	! block 16
	flw	f2, 0(t1)	! block 16
	fmul	f2, f2, f3	! block 16
	fadd	f0, f2, f0	! block 16
	fabs	f2, f0	! block 16
	lw	t3, 16(t0)	! block 16
	flw	f0, 0(t3)	! block 16
	fless	t3, f2, f0	! block 16
	bne	t3, zero, beq_else.23477
	li	t0, 0	! block 18
	jal	zero, beq_cont.23478
beq_else.23477:
	flw	f0, 4(t1)	! block 19
	fmul	f0, f0, f3	! block 19
	fadd	f0, f0, f1	! block 19
	fabs	f1, f0	! block 19
	lw	t0, 16(t0)	! block 19
	flw	f0, 4(t0)	! block 19
	fless	t0, f1, f0	! block 19
	bne	t0, zero, beq_else.23479
	li	t0, 0	! block 20
	jal	zero, beq_cont.23480
beq_else.23479:
	flw	f0, 20(t2)	! block 21
	fiszero	t0, f0	! block 21
	xori	t0, t0, 1	! block 21
beq_cont.23480:
beq_cont.23478:
	bne	t0, zero, beq_else.23481
	li	t0, 0	! block 24
	ret
beq_else.23481:
	fsw	f3, 0(t4)	! block 25
	li	t0, 3	! block 25
	ret
beq_else.23476:
	fsw	f5, 0(t4)	! block 17
	li	t0, 2	! block 17
	ret
beq_else.23471:
	fsw	f5, 0(t4)	! block 9
	li	t0, 1	! block 9
	ret
solver_second_fast.2724:
	mv	t2, t6	! block 1
	lw	t4, 4(t2)	! block 1
	flw	f5, 0(t1)	! block 1
	fiszero	t2, f5	! block 1
	bne	t2, zero, beq_else.23482
	flw	f3, 4(t1)	! block 2
	fmul	f4, f3, f0	! block 2
	flw	f3, 8(t1)	! block 2
	fmul	f3, f3, f1	! block 2
	fadd	f4, f4, f3	! block 2
	flw	f3, 12(t1)	! block 2
	fmul	f3, f3, f2	! block 2
	fadd	f4, f4, f3	! block 2
	fsqr	f6, f0	! block 2
	lw	t2, 16(t0)	! block 2
	flw	f3, 0(t2)	! block 2
	fmul	f7, f6, f3	! block 2
	fsqr	f6, f1	! block 2
	lw	t2, 16(t0)	! block 2
	flw	f3, 4(t2)	! block 2
	fmul	f3, f6, f3	! block 2
	fadd	f7, f7, f3	! block 2
	fsqr	f6, f2	! block 2
	lw	t2, 16(t0)	! block 2
	flw	f3, 8(t2)	! block 2
	fmul	f3, f6, f3	! block 2
	fadd	f3, f7, f3	! block 2
	lw	t2, 12(t0)	! block 2
	bne	t2, zero, beq_else.23483
	jal	zero, beq_cont.23484
beq_else.23483:
	fmul	f7, f1, f2	! block 5
	lw	t2, 36(t0)	! block 5
	flw	f6, 0(t2)	! block 5
	fmul	f6, f7, f6	! block 5
	fadd	f6, f6, f3	! block 5
	fmul	f3, f0, f2	! block 5
	lw	t2, 36(t0)	! block 5
	flw	f2, 4(t2)	! block 5
	fmul	f2, f3, f2	! block 5
	fadd	f2, f6, f2	! block 5
	fmul	f1, f0, f1	! block 5
	lw	t2, 36(t0)	! block 5
	flw	f0, 8(t2)	! block 5
	fmul	f0, f1, f0	! block 5
	fadd	f3, f2, f0	! block 5
beq_cont.23484:
	lw	t2, 4(t0)	! block 6
	li	t3, 3	! block 6
	bne	t2, t3, beq_else.23485
	la	tmp, l.16399
	flw	f0, 0(tmp)	! block 7
	fsub	f3, f3, f0	! block 7
	jal	zero, beq_cont.23486
beq_else.23485:
beq_cont.23486:
	fsqr	f1, f4	! block 9
	fmul	f0, f5, f3	! block 9
	fsub	f0, f1, f0	! block 9
	fispos	t2, f0	! block 9
	bne	t2, zero, beq_else.23487
	li	t0, 0	! block 10
	ret
beq_else.23487:
	lw	t0, 24(t0)	! block 11
	bne	t0, zero, beq_else.23488
	fsqrt	f0, f0	! block 12
	fsub	f1, f4, f0	! block 12
	flw	f0, 16(t1)	! block 12
	fmul	f0, f1, f0	! block 12
	fsw	f0, 0(t4)	! block 12
	jal	zero, beq_cont.23489
beq_else.23488:
	fsqrt	f0, f0	! block 13
	fadd	f1, f0, f4	! block 13
	flw	f0, 16(t1)	! block 13
	fmul	f0, f1, f0	! block 13
	fsw	f0, 0(t4)	! block 13
beq_cont.23489:
	li	t0, 1	! block 14
	ret
beq_else.23482:
	li	t0, 0	! block 3
	ret
solver_second_fast2.2741:
	mv	t3, t6	! block 1
	mv	t4, t0	! block 1
	lw	t0, 4(t3)	! block 1
	flw	f4, 0(t1)	! block 1
	fiszero	t3, f4	! block 1
	bne	t3, zero, beq_else.23490
	flw	f3, 4(t1)	! block 2
	fmul	f3, f3, f0	! block 2
	flw	f0, 8(t1)	! block 2
	fmul	f0, f0, f1	! block 2
	fadd	f1, f3, f0	! block 2
	flw	f0, 12(t1)	! block 2
	fmul	f0, f0, f2	! block 2
	fadd	f2, f1, f0	! block 2
	flw	f0, 12(t2)	! block 2
	fsqr	f1, f2	! block 2
	fmul	f0, f4, f0	! block 2
	fsub	f0, f1, f0	! block 2
	fispos	t2, f0	! block 2
	bne	t2, zero, beq_else.23491
	li	t0, 0	! block 4
	ret
beq_else.23491:
	lw	t2, 24(t4)	! block 5
	bne	t2, zero, beq_else.23492
	fsqrt	f0, f0	! block 6
	fsub	f1, f2, f0	! block 6
	flw	f0, 16(t1)	! block 6
	fmul	f0, f1, f0	! block 6
	fsw	f0, 0(t0)	! block 6
	jal	zero, beq_cont.23493
beq_else.23492:
	fsqrt	f0, f0	! block 7
	fadd	f1, f0, f2	! block 7
	flw	f0, 16(t1)	! block 7
	fmul	f0, f1, f0	! block 7
	fsw	f0, 0(t0)	! block 7
beq_cont.23493:
	li	t0, 1	! block 8
	ret
beq_else.23490:
	li	t0, 0	! block 3
	ret
setup_rect_table.2751:
	sw	t0, -4(sp)	! block 1
	sw	t1, -8(sp)	! block 1
	li	t0, 6	! block 1
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	lw	t1, -4(sp)	! block 1
	flw	f0, 0(t1)	! block 1
	fiszero	t1, f0	! block 1
	bne	t1, zero, beq_else.23494
	lw	t1, -8(sp)	! block 2
	lw	t2, 24(t1)	! block 2
	lw	t1, -4(sp)	! block 2
	flw	f0, 0(t1)	! block 2
	fisneg	t1, f0	! block 2
	xor	t2, t2, t1	! block 2
	lw	t1, -8(sp)	! block 2
	lw	t1, 16(t1)	! block 2
	flw	f0, 0(t1)	! block 2
	bne	t2, zero, beq_else.23496
	fneg	f0, f0	! block 4
	jal	zero, beq_cont.23497
beq_else.23496:
beq_cont.23497:
	fsw	f0, 0(t0)	! block 6
	la	tmp, l.16399
	flw	f0, 0(tmp)	! block 6
	lw	t1, -4(sp)	! block 6
	flw	f1, 0(t1)	! block 6
	finv	f1, f1	! block 6
	fmul	f0, f0, f1	! block 6
	fsw	f0, 4(t0)	! block 6
	jal	zero, beq_cont.23495
beq_else.23494:
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 3
	fsw	f0, 4(t0)	! block 3
beq_cont.23495:
	lw	t1, -4(sp)	! block 7
	flw	f0, 4(t1)	! block 7
	fiszero	t1, f0	! block 7
	bne	t1, zero, beq_else.23498
	lw	t1, -8(sp)	! block 8
	lw	t2, 24(t1)	! block 8
	lw	t1, -4(sp)	! block 8
	flw	f0, 4(t1)	! block 8
	fisneg	t1, f0	! block 8
	xor	t2, t2, t1	! block 8
	lw	t1, -8(sp)	! block 8
	lw	t1, 16(t1)	! block 8
	flw	f0, 4(t1)	! block 8
	bne	t2, zero, beq_else.23500
	fneg	f0, f0	! block 10
	jal	zero, beq_cont.23501
beq_else.23500:
beq_cont.23501:
	fsw	f0, 8(t0)	! block 12
	la	tmp, l.16399
	flw	f0, 0(tmp)	! block 12
	lw	t1, -4(sp)	! block 12
	flw	f1, 4(t1)	! block 12
	finv	f1, f1	! block 12
	fmul	f0, f0, f1	! block 12
	fsw	f0, 12(t0)	! block 12
	jal	zero, beq_cont.23499
beq_else.23498:
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 9
	fsw	f0, 12(t0)	! block 9
beq_cont.23499:
	lw	t1, -4(sp)	! block 13
	flw	f0, 8(t1)	! block 13
	fiszero	t1, f0	! block 13
	bne	t1, zero, beq_else.23502
	lw	t1, -8(sp)	! block 14
	lw	t2, 24(t1)	! block 14
	lw	t1, -4(sp)	! block 14
	flw	f0, 8(t1)	! block 14
	fisneg	t1, f0	! block 14
	xor	t2, t2, t1	! block 14
	lw	t1, -8(sp)	! block 14
	lw	t1, 16(t1)	! block 14
	flw	f0, 8(t1)	! block 14
	bne	t2, zero, beq_else.23504
	fneg	f0, f0	! block 16
	jal	zero, beq_cont.23505
beq_else.23504:
beq_cont.23505:
	fsw	f0, 16(t0)	! block 18
	la	tmp, l.16399
	flw	f0, 0(tmp)	! block 18
	lw	t1, -4(sp)	! block 18
	flw	f1, 8(t1)	! block 18
	finv	f1, f1	! block 18
	fmul	f0, f0, f1	! block 18
	fsw	f0, 20(t0)	! block 18
	jal	zero, beq_cont.23503
beq_else.23502:
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 15
	fsw	f0, 20(t0)	! block 15
beq_cont.23503:
	ret
setup_surface_table.2754:
	sw	t0, -4(sp)	! block 1
	sw	t1, -8(sp)	! block 1
	li	t0, 4	! block 1
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	lw	t1, -4(sp)	! block 1
	flw	f0, 0(t1)	! block 1
	lw	t1, -8(sp)	! block 1
	lw	t1, 16(t1)	! block 1
	flw	f1, 0(t1)	! block 1
	fmul	f0, f0, f1	! block 1
	lw	t1, -4(sp)	! block 1
	flw	f1, 4(t1)	! block 1
	lw	t1, -8(sp)	! block 1
	lw	t1, 16(t1)	! block 1
	flw	f2, 4(t1)	! block 1
	fmul	f1, f1, f2	! block 1
	fadd	f0, f0, f1	! block 1
	lw	t1, -4(sp)	! block 1
	flw	f1, 8(t1)	! block 1
	lw	t1, -8(sp)	! block 1
	lw	t1, 16(t1)	! block 1
	flw	f2, 8(t1)	! block 1
	fmul	f1, f1, f2	! block 1
	fadd	f1, f0, f1	! block 1
	fispos	t1, f1	! block 1
	bne	t1, zero, beq_else.23506
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 2
	fsw	f0, 0(t0)	! block 2
	jal	zero, beq_cont.23507
beq_else.23506:
	la	tmp, l.16593
	flw	f0, 0(tmp)	! block 3
	finv	f2, f1	! block 3
	fmul	f0, f0, f2	! block 3
	fsw	f0, 0(t0)	! block 3
	lw	t1, -8(sp)	! block 3
	lw	t1, 16(t1)	! block 3
	flw	f0, 0(t1)	! block 3
	finv	f2, f1	! block 3
	fmul	f0, f0, f2	! block 3
	fneg	f0, f0	! block 3
	fsw	f0, 4(t0)	! block 3
	lw	t1, -8(sp)	! block 3
	lw	t1, 16(t1)	! block 3
	flw	f0, 4(t1)	! block 3
	finv	f2, f1	! block 3
	fmul	f0, f0, f2	! block 3
	fneg	f0, f0	! block 3
	fsw	f0, 8(t0)	! block 3
	lw	t1, -8(sp)	! block 3
	lw	t1, 16(t1)	! block 3
	flw	f0, 8(t1)	! block 3
	finv	f1, f1	! block 3
	fmul	f0, f0, f1	! block 3
	fneg	f0, f0	! block 3
	fsw	f0, 12(t0)	! block 3
beq_cont.23507:
	ret
setup_second_table.2757:
	sw	t0, -4(sp)	! block 1
	sw	t1, -8(sp)	! block 1
	li	t0, 5	! block 1
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	lw	t1, -4(sp)	! block 1
	flw	f3, 0(t1)	! block 1
	lw	t1, -4(sp)	! block 1
	flw	f4, 4(t1)	! block 1
	lw	t1, -4(sp)	! block 1
	flw	f5, 8(t1)	! block 1
	fsqr	f0, f3	! block 1
	lw	t1, -8(sp)	! block 1
	lw	t1, 16(t1)	! block 1
	flw	f1, 0(t1)	! block 1
	fmul	f0, f0, f1	! block 1
	fsqr	f1, f4	! block 1
	lw	t1, -8(sp)	! block 1
	lw	t1, 16(t1)	! block 1
	flw	f2, 4(t1)	! block 1
	fmul	f1, f1, f2	! block 1
	fadd	f0, f0, f1	! block 1
	fsqr	f1, f5	! block 1
	lw	t1, -8(sp)	! block 1
	lw	t1, 16(t1)	! block 1
	flw	f2, 8(t1)	! block 1
	fmul	f1, f1, f2	! block 1
	fadd	f0, f0, f1	! block 1
	lw	t1, -8(sp)	! block 1
	lw	t1, 12(t1)	! block 1
	bne	t1, zero, beq_else.23508
	jal	zero, beq_cont.23509
beq_else.23508:
	fmul	f1, f4, f5	! block 3
	lw	t1, -8(sp)	! block 3
	lw	t1, 36(t1)	! block 3
	flw	f2, 0(t1)	! block 3
	fmul	f1, f1, f2	! block 3
	fadd	f0, f1, f0	! block 3
	fmul	f1, f3, f5	! block 3
	lw	t1, -8(sp)	! block 3
	lw	t1, 36(t1)	! block 3
	flw	f2, 4(t1)	! block 3
	fmul	f1, f1, f2	! block 3
	fadd	f0, f0, f1	! block 3
	fmul	f1, f3, f4	! block 3
	lw	t1, -8(sp)	! block 3
	lw	t1, 36(t1)	! block 3
	flw	f2, 8(t1)	! block 3
	fmul	f1, f1, f2	! block 3
	fadd	f0, f0, f1	! block 3
beq_cont.23509:
	lw	t1, -4(sp)	! block 4
	flw	f1, 0(t1)	! block 4
	lw	t1, -8(sp)	! block 4
	lw	t1, 16(t1)	! block 4
	flw	f2, 0(t1)	! block 4
	fmul	f1, f1, f2	! block 4
	fneg	f4, f1	! block 4
	lw	t1, -4(sp)	! block 4
	flw	f1, 4(t1)	! block 4
	lw	t1, -8(sp)	! block 4
	lw	t1, 16(t1)	! block 4
	flw	f2, 4(t1)	! block 4
	fmul	f1, f1, f2	! block 4
	fneg	f5, f1	! block 4
	lw	t1, -4(sp)	! block 4
	flw	f1, 8(t1)	! block 4
	lw	t1, -8(sp)	! block 4
	lw	t1, 16(t1)	! block 4
	flw	f2, 8(t1)	! block 4
	fmul	f1, f1, f2	! block 4
	fneg	f6, f1	! block 4
	fsw	f0, 0(t0)	! block 4
	lw	t1, -8(sp)	! block 4
	lw	t1, 12(t1)	! block 4
	bne	t1, zero, beq_else.23510
	fsw	f4, 4(t0)	! block 5
	fsw	f5, 8(t0)	! block 5
	fsw	f6, 12(t0)	! block 5
	jal	zero, beq_cont.23511
beq_else.23510:
	lw	t1, -4(sp)	! block 6
	flw	f1, 8(t1)	! block 6
	lw	t1, -8(sp)	! block 6
	lw	t1, 36(t1)	! block 6
	flw	f2, 4(t1)	! block 6
	fmul	f1, f1, f2	! block 6
	lw	t1, -4(sp)	! block 6
	flw	f2, 4(t1)	! block 6
	lw	t1, -8(sp)	! block 6
	lw	t1, 36(t1)	! block 6
	flw	f3, 8(t1)	! block 6
	fmul	f2, f2, f3	! block 6
	fadd	f1, f1, f2	! block 6
	fhalf	f1, f1	! block 6
	fsub	f1, f4, f1	! block 6
	fsw	f1, 4(t0)	! block 6
	lw	t1, -4(sp)	! block 6
	flw	f1, 8(t1)	! block 6
	lw	t1, -8(sp)	! block 6
	lw	t1, 36(t1)	! block 6
	flw	f2, 0(t1)	! block 6
	fmul	f1, f1, f2	! block 6
	lw	t1, -4(sp)	! block 6
	flw	f2, 0(t1)	! block 6
	lw	t1, -8(sp)	! block 6
	lw	t1, 36(t1)	! block 6
	flw	f3, 8(t1)	! block 6
	fmul	f2, f2, f3	! block 6
	fadd	f1, f1, f2	! block 6
	fhalf	f1, f1	! block 6
	fsub	f1, f5, f1	! block 6
	fsw	f1, 8(t0)	! block 6
	lw	t1, -4(sp)	! block 6
	flw	f1, 4(t1)	! block 6
	lw	t1, -8(sp)	! block 6
	lw	t1, 36(t1)	! block 6
	flw	f2, 0(t1)	! block 6
	fmul	f1, f1, f2	! block 6
	lw	t1, -4(sp)	! block 6
	flw	f2, 0(t1)	! block 6
	lw	t1, -8(sp)	! block 6
	lw	t1, 36(t1)	! block 6
	flw	f3, 4(t1)	! block 6
	fmul	f2, f2, f3	! block 6
	fadd	f1, f1, f2	! block 6
	fhalf	f1, f1	! block 6
	fsub	f1, f6, f1	! block 6
	fsw	f1, 12(t0)	! block 6
beq_cont.23511:
	fiszero	t1, f0	! block 7
	bne	t1, zero, beq_else.23512
	la	tmp, l.16399
	flw	f1, 0(tmp)	! block 8
	finv	f0, f0	! block 8
	fmul	f0, f1, f0	! block 8
	fsw	f0, 16(t0)	! block 8
	jal	zero, beq_cont.23513
beq_else.23512:
beq_cont.23513:
	ret
setup_startp_constants.2765:
	lw	t6, 4(t6)	! block 1
	mv	t2, t0	! block 1
	mv	t4, t1	! block 1
loop.16852:
	blt	t4, zero, bge_else.23514
	slli	t0, t4, 2	! block 3
	add	t0, t6, t0	! block 3
	lw	t1, 0(t0)	! block 3
	lw	t0, 40(t1)	! block 3
	lw	t3, 4(t1)	! block 3
	flw	f1, 0(t2)	! block 3
	lw	t5, 20(t1)	! block 3
	flw	f0, 0(t5)	! block 3
	fsub	f0, f1, f0	! block 3
	fsw	f0, 0(t0)	! block 3
	flw	f1, 4(t2)	! block 3
	lw	t5, 20(t1)	! block 3
	flw	f0, 4(t5)	! block 3
	fsub	f0, f1, f0	! block 3
	fsw	f0, 4(t0)	! block 3
	flw	f1, 8(t2)	! block 3
	lw	t5, 20(t1)	! block 3
	flw	f0, 8(t5)	! block 3
	fsub	f0, f1, f0	! block 3
	fsw	f0, 8(t0)	! block 3
	li	t5, 2	! block 3
	bne	t3, t5, beq_else.23515
	lw	t1, 16(t1)	! block 5
	flw	f1, 0(t0)	! block 5
	flw	f3, 4(t0)	! block 5
	flw	f2, 8(t0)	! block 5
	flw	f0, 0(t1)	! block 5
	fmul	f1, f1, f0	! block 5
	flw	f0, 4(t1)	! block 5
	fmul	f0, f3, f0	! block 5
	fadd	f1, f1, f0	! block 5
	flw	f0, 8(t1)	! block 5
	fmul	f0, f2, f0	! block 5
	fadd	f0, f1, f0	! block 5
	fsw	f0, 12(t0)	! block 5
	jal	zero, beq_cont.23516
beq_else.23515:
	blt	t5, t3, bge_else.23517
	jal	zero, bge_cont.23518
bge_else.23517:
	flw	f3, 0(t0)	! block 8
	flw	f4, 4(t0)	! block 8
	flw	f5, 8(t0)	! block 8
	fsqr	f1, f3	! block 8
	lw	t5, 16(t1)	! block 8
	flw	f0, 0(t5)	! block 8
	fmul	f2, f1, f0	! block 8
	fsqr	f1, f4	! block 8
	lw	t5, 16(t1)	! block 8
	flw	f0, 4(t5)	! block 8
	fmul	f0, f1, f0	! block 8
	fadd	f2, f2, f0	! block 8
	fsqr	f1, f5	! block 8
	lw	t5, 16(t1)	! block 8
	flw	f0, 8(t5)	! block 8
	fmul	f0, f1, f0	! block 8
	fadd	f0, f2, f0	! block 8
	lw	t5, 12(t1)	! block 8
	bne	t5, zero, beq_else.23519
	jal	zero, beq_cont.23520
beq_else.23519:
	fmul	f2, f4, f5	! block 10
	lw	t5, 36(t1)	! block 10
	flw	f1, 0(t5)	! block 10
	fmul	f1, f2, f1	! block 10
	fadd	f2, f1, f0	! block 10
	fmul	f1, f3, f5	! block 10
	lw	t5, 36(t1)	! block 10
	flw	f0, 4(t5)	! block 10
	fmul	f0, f1, f0	! block 10
	fadd	f2, f2, f0	! block 10
	fmul	f1, f3, f4	! block 10
	lw	t1, 36(t1)	! block 10
	flw	f0, 8(t1)	! block 10
	fmul	f0, f1, f0	! block 10
	fadd	f0, f2, f0	! block 10
beq_cont.23520:
	li	t1, 3	! block 11
	bne	t3, t1, beq_else.23521
	la	tmp, l.16399
	flw	f1, 0(tmp)	! block 12
	fsub	f0, f0, f1	! block 12
	jal	zero, beq_cont.23522
beq_else.23521:
beq_cont.23522:
	fsw	f0, 12(t0)	! block 14
bge_cont.23518:
beq_cont.23516:
	subi	t0, t4, 1	! block 16
	mv	t1, t2	! block 16
	mv	t2, t1	! block 16
	mv	t4, t0	! block 16
	beq zero, zero, 	loop.16852
bge_else.23514:
	ret
is_outside.2785:
	mv	t3, t0	! block 1
	lw	t0, 20(t3)	! block 1
	flw	f3, 0(t0)	! block 1
	fsub	f3, f0, f3	! block 1
	lw	t0, 20(t3)	! block 1
	li	t2, 1	! block 1
	flw	f0, 4(t0)	! block 1
	fsub	f4, f1, f0	! block 1
	lw	t0, 20(t3)	! block 1
	li	t1, 2	! block 1
	flw	f0, 8(t0)	! block 1
	fsub	f5, f2, f0	! block 1
	lw	t0, 4(t3)	! block 1
	bne	t0, t2, beq_else.23523
	fabs	f1, f3	! block 2
	lw	t0, 16(t3)	! block 2
	flw	f0, 0(t0)	! block 2
	fless	t0, f1, f0	! block 2
	bne	t0, zero, beq_else.23524
	li	t0, 0	! block 4
	jal	zero, beq_cont.23525
beq_else.23524:
	fabs	f1, f4	! block 5
	lw	t0, 16(t3)	! block 5
	flw	f0, 4(t0)	! block 5
	fless	t0, f1, f0	! block 5
	bne	t0, zero, beq_else.23526
	li	t0, 0	! block 6
	jal	zero, beq_cont.23527
beq_else.23526:
	fabs	f1, f5	! block 7
	lw	t0, 16(t3)	! block 7
	flw	f0, 8(t0)	! block 7
	fless	t0, f1, f0	! block 7
beq_cont.23527:
beq_cont.23525:
	bne	t0, zero, beq_else.23528
	lw	t0, 24(t3)	! block 10
	xori	t0, t0, 1	! block 10
	ret
beq_else.23528:
	lw	t0, 24(t3)	! block 11
	ret
beq_else.23523:
	bne	t0, t1, beq_else.23529
	lw	t0, 16(t3)	! block 12
	flw	f0, 0(t0)	! block 12
	fmul	f1, f0, f3	! block 12
	flw	f0, 4(t0)	! block 12
	fmul	f0, f0, f4	! block 12
	fadd	f1, f1, f0	! block 12
	flw	f0, 8(t0)	! block 12
	fmul	f0, f0, f5	! block 12
	fadd	f0, f1, f0	! block 12
	lw	t1, 24(t3)	! block 12
	fisneg	t0, f0	! block 12
	xor	t0, t1, t0	! block 12
	xori	t0, t0, 1	! block 12
	ret
beq_else.23529:
	fsqr	f1, f3	! block 13
	lw	t0, 16(t3)	! block 13
	flw	f0, 0(t0)	! block 13
	fmul	f2, f1, f0	! block 13
	fsqr	f1, f4	! block 13
	lw	t0, 16(t3)	! block 13
	flw	f0, 4(t0)	! block 13
	fmul	f0, f1, f0	! block 13
	fadd	f2, f2, f0	! block 13
	fsqr	f1, f5	! block 13
	lw	t0, 16(t3)	! block 13
	flw	f0, 8(t0)	! block 13
	fmul	f0, f1, f0	! block 13
	fadd	f0, f2, f0	! block 13
	lw	t0, 12(t3)	! block 13
	bne	t0, zero, beq_else.23530
	jal	zero, beq_cont.23531
beq_else.23530:
	fmul	f2, f4, f5	! block 15
	lw	t0, 36(t3)	! block 15
	flw	f1, 0(t0)	! block 15
	fmul	f1, f2, f1	! block 15
	fadd	f2, f1, f0	! block 15
	fmul	f1, f3, f5	! block 15
	lw	t0, 36(t3)	! block 15
	flw	f0, 4(t0)	! block 15
	fmul	f0, f1, f0	! block 15
	fadd	f2, f2, f0	! block 15
	fmul	f1, f3, f4	! block 15
	lw	t0, 36(t3)	! block 15
	flw	f0, 8(t0)	! block 15
	fmul	f0, f1, f0	! block 15
	fadd	f0, f2, f0	! block 15
beq_cont.23531:
	lw	t1, 4(t3)	! block 16
	li	t0, 3	! block 16
	bne	t1, t0, beq_else.23532
	la	tmp, l.16399
	flw	f1, 0(tmp)	! block 17
	fsub	f0, f0, f1	! block 17
	jal	zero, beq_cont.23533
beq_else.23532:
beq_cont.23533:
	lw	t1, 24(t3)	! block 19
	fisneg	t0, f0	! block 19
	xor	t0, t1, t0	! block 19
	xori	t0, t0, 1	! block 19
	ret
shadow_check_and_group.2796:
	mv	t2, t0	! block 1
	lw	t0, 32(t6)	! block 1
	sw	t0, -4(sp)	! block 1
	lw	t0, 28(t6)	! block 1
	sw	t0, -8(sp)	! block 1
	lw	t0, 24(t6)	! block 1
	sw	t0, -12(sp)	! block 1
	lw	t0, 20(t6)	! block 1
	sw	t0, -16(sp)	! block 1
	lw	t0, 16(t6)	! block 1
	sw	t0, -20(sp)	! block 1
	lw	t0, 12(t6)	! block 1
	sw	t0, -24(sp)	! block 1
	lw	t0, 8(t6)	! block 1
	sw	t0, -28(sp)	! block 1
	lw	t0, 4(t6)	! block 1
	sw	t0, -32(sp)	! block 1
	sw	t2, -36(sp)	! block 1
	sw	t1, -40(sp)	! block 1
loop.16897:
	lw	t0, -36(sp)	! block 2
	slli	t1, t0, 2	! block 2
	lw	t0, -40(sp)	! block 2
	add	t0, t0, t1	! block 2
	lw	t0, 0(t0)	! block 2
	sw	t0, -44(sp)	! block 2
	li	t0, -1	! block 2
	lw	t1, -44(sp)	! block 2
	bne	t1, t0, beq_else.23534
	li	t0, 0	! block 3
	ret
beq_else.23534:
	lw	t0, -44(sp)	! block 4
	slli	t1, t0, 2	! block 4
	lw	t0, -20(sp)	! block 4
	add	t0, t0, t1	! block 4
	lw	t0, 0(t0)	! block 4
	lw	t1, -28(sp)	! block 4
	flw	f0, 0(t1)	! block 4
	lw	t1, 20(t0)	! block 4
	flw	f1, 0(t1)	! block 4
	fsub	f0, f0, f1	! block 4
	li	t4, 1	! block 4
	lw	t1, -28(sp)	! block 4
	flw	f1, 4(t1)	! block 4
	lw	t1, 20(t0)	! block 4
	flw	f2, 4(t1)	! block 4
	fsub	f1, f1, f2	! block 4
	li	t3, 2	! block 4
	lw	t1, -28(sp)	! block 4
	flw	f2, 8(t1)	! block 4
	lw	t1, 20(t0)	! block 4
	flw	f3, 8(t1)	! block 4
	fsub	f2, f2, f3	! block 4
	lw	t1, -44(sp)	! block 4
	slli	t2, t1, 2	! block 4
	lw	t1, -32(sp)	! block 4
	add	t1, t1, t2	! block 4
	lw	t2, 0(t1)	! block 4
	lw	t1, 4(t0)	! block 4
	bne	t1, t4, beq_else.23535
	lw	t6, -12(sp)	! block 5
	lw	t1, -4(sp)	! block 5
	subi	sp, sp, 48	! block 5
	sw	ra, 0(sp)	! block 5
	lw	tmp, 0(t6)	! block 5
	jalr	ra, tmp, 0	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 48	! block 5
	jal	zero, beq_cont.23536
beq_else.23535:
	bne	t1, t3, beq_else.23537
	flw	f3, 0(t2)	! block 7
	fisneg	t0, f3	! block 7
	bne	t0, zero, beq_else.23539
	li	t0, 0	! block 9
	jal	zero, beq_cont.23540
beq_else.23539:
	flw	f3, 4(t2)	! block 10
	fmul	f0, f3, f0	! block 10
	flw	f3, 8(t2)	! block 10
	fmul	f1, f3, f1	! block 10
	fadd	f0, f0, f1	! block 10
	flw	f1, 12(t2)	! block 10
	fmul	f1, f1, f2	! block 10
	fadd	f0, f0, f1	! block 10
	lw	t0, -16(sp)	! block 10
	fsw	f0, 0(t0)	! block 10
	li	t0, 1	! block 10
beq_cont.23540:
	jal	zero, beq_cont.23538
beq_else.23537:
	lw	t6, -8(sp)	! block 8
	mv	t1, t2	! block 8
	subi	sp, sp, 48	! block 8
	sw	ra, 0(sp)	! block 8
	lw	tmp, 0(t6)	! block 8
	jalr	ra, tmp, 0	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 48	! block 8
beq_cont.23538:
beq_cont.23536:
	lw	t1, -16(sp)	! block 13
	flw	f1, 0(t1)	! block 13
	bne	t0, zero, beq_else.23541
	li	t0, 0	! block 14
	jal	zero, beq_cont.23542
beq_else.23541:
	la	tmp, l.16924
	flw	f0, 0(tmp)	! block 15
	fless	t0, f1, f0	! block 15
beq_cont.23542:
	bne	t0, zero, beq_else.23543
	lw	t0, -44(sp)	! block 17
	slli	t1, t0, 2	! block 17
	lw	t0, -20(sp)	! block 17
	add	t0, t0, t1	! block 17
	lw	t0, 0(t0)	! block 17
	lw	t0, 24(t0)	! block 17
	bne	t0, zero, beq_else.23544
	li	t0, 0	! block 19
	ret
beq_else.23544:
	lw	t0, -36(sp)	! block 20
	addi	t0, t0, 1	! block 20
	lw	t1, -40(sp)	! block 20
	sw	t0, -36(sp)	! block 20
	sw	t1, -40(sp)	! block 20
	beq zero, zero, 	loop.16897
beq_else.23543:
	la	tmp, l.16925
	flw	f0, 0(tmp)	! block 18
	fadd	f4, f0, f1	! block 18
	lw	t0, -24(sp)	! block 18
	flw	f0, 0(t0)	! block 18
	fmul	f0, f0, f4	! block 18
	lw	t0, -28(sp)	! block 18
	flw	f1, 0(t0)	! block 18
	fadd	f2, f0, f1	! block 18
	lw	t0, -24(sp)	! block 18
	flw	f0, 4(t0)	! block 18
	fmul	f0, f0, f4	! block 18
	lw	t0, -28(sp)	! block 18
	flw	f1, 4(t0)	! block 18
	fadd	f3, f0, f1	! block 18
	lw	t0, -24(sp)	! block 18
	flw	f0, 8(t0)	! block 18
	fmul	f0, f0, f4	! block 18
	lw	t0, -28(sp)	! block 18
	flw	f1, 8(t0)	! block 18
	fadd	f0, f0, f1	! block 18
	li	t0, 0	! block 18
	sw	t0, -48(sp)	! block 18
	lw	t0, -40(sp)	! block 18
	sw	t0, -52(sp)	! block 18
	fsw	f2, -56(sp)	! block 18
	fsw	f3, -60(sp)	! block 18
	fsw	f0, -64(sp)	! block 18
loop.16932:
	lw	t0, -48(sp)	! block 21
	slli	t1, t0, 2	! block 21
	lw	t0, -52(sp)	! block 21
	add	t0, t0, t1	! block 21
	lw	t1, 0(t0)	! block 21
	li	t0, -1	! block 21
	bne	t1, t0, beq_else.23545
	li	t0, 1	! block 22
	jal	zero, beq_cont.23546
beq_else.23545:
	slli	t1, t1, 2	! block 23
	lw	t0, -20(sp)	! block 23
	add	t0, t0, t1	! block 23
	lw	t0, 0(t0)	! block 23
	flw	f0, -56(sp)	! block 23
	flw	f1, -60(sp)	! block 23
	flw	f2, -64(sp)	! block 23
	subi	sp, sp, 72	! block 23
	sw	ra, 0(sp)	! block 23
	jal	ra, is_outside.2785	! block 23
	lw	ra, 0(sp)	! block 23
	addi	sp, sp, 72	! block 23
	bne	t0, zero, beq_else.23547
	lw	t0, -48(sp)	! block 24
	addi	t0, t0, 1	! block 24
	lw	t1, -52(sp)	! block 24
	flw	f0, -56(sp)	! block 24
	flw	f1, -60(sp)	! block 24
	flw	f2, -64(sp)	! block 24
	sw	t0, -48(sp)	! block 24
	sw	t1, -52(sp)	! block 24
	fsw	f0, -56(sp)	! block 24
	fsw	f1, -60(sp)	! block 24
	fsw	f2, -64(sp)	! block 24
	beq zero, zero, 	loop.16932
	jal	zero, beq_cont.23548
beq_else.23547:
	li	t0, 0	! block 25
beq_cont.23548:
beq_cont.23546:
	bne	t0, zero, beq_else.23549
	lw	t0, -36(sp)	! block 29
	addi	t0, t0, 1	! block 29
	lw	t1, -40(sp)	! block 29
	sw	t0, -36(sp)	! block 29
	sw	t1, -40(sp)	! block 29
	beq zero, zero, 	loop.16897
beq_else.23549:
	li	t0, 1	! block 30
	ret
shadow_check_one_or_matrix.2802:
	mv	t2, t0	! block 1
	lw	t0, 36(t6)	! block 1
	sw	t0, -4(sp)	! block 1
	lw	t0, 32(t6)	! block 1
	sw	t0, -8(sp)	! block 1
	lw	t0, 28(t6)	! block 1
	sw	t0, -12(sp)	! block 1
	lw	t0, 24(t6)	! block 1
	sw	t0, -16(sp)	! block 1
	lw	t0, 20(t6)	! block 1
	sw	t0, -20(sp)	! block 1
	lw	t0, 16(t6)	! block 1
	sw	t0, -24(sp)	! block 1
	lw	t0, 12(t6)	! block 1
	sw	t0, -28(sp)	! block 1
	lw	t0, 8(t6)	! block 1
	sw	t0, -32(sp)	! block 1
	lw	t0, 4(t6)	! block 1
	sw	t0, -36(sp)	! block 1
	sw	t2, -40(sp)	! block 1
	sw	t1, -44(sp)	! block 1
loop.16949:
	lw	t0, -40(sp)	! block 2
	slli	t1, t0, 2	! block 2
	lw	t0, -44(sp)	! block 2
	add	t0, t0, t1	! block 2
	lw	t0, 0(t0)	! block 2
	sw	t0, -48(sp)	! block 2
	lw	t0, -48(sp)	! block 2
	lw	t2, 0(t0)	! block 2
	li	t0, -1	! block 2
	bne	t2, t0, beq_else.23550
	li	t0, 0	! block 3
	ret
beq_else.23550:
	li	t0, 99	! block 4
	bne	t2, t0, beq_else.23551
	li	t0, 1	! block 5
	jal	zero, beq_cont.23552
beq_else.23551:
	slli	t1, t2, 2	! block 6
	lw	t0, -24(sp)	! block 6
	add	t0, t0, t1	! block 6
	lw	t0, 0(t0)	! block 6
	lw	t1, -28(sp)	! block 6
	flw	f0, 0(t1)	! block 6
	lw	t1, 20(t0)	! block 6
	flw	f1, 0(t1)	! block 6
	fsub	f0, f0, f1	! block 6
	li	t4, 1	! block 6
	lw	t1, -28(sp)	! block 6
	flw	f1, 4(t1)	! block 6
	lw	t1, 20(t0)	! block 6
	flw	f2, 4(t1)	! block 6
	fsub	f1, f1, f2	! block 6
	li	t3, 2	! block 6
	lw	t1, -28(sp)	! block 6
	flw	f2, 8(t1)	! block 6
	lw	t1, 20(t0)	! block 6
	flw	f3, 8(t1)	! block 6
	fsub	f2, f2, f3	! block 6
	slli	t2, t2, 2	! block 6
	lw	t1, -32(sp)	! block 6
	add	t1, t1, t2	! block 6
	lw	t2, 0(t1)	! block 6
	lw	t1, 4(t0)	! block 6
	bne	t1, t4, beq_else.23553
	lw	t6, -12(sp)	! block 7
	lw	t1, -4(sp)	! block 7
	subi	sp, sp, 56	! block 7
	sw	ra, 0(sp)	! block 7
	lw	tmp, 0(t6)	! block 7
	jalr	ra, tmp, 0	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 56	! block 7
	jal	zero, beq_cont.23554
beq_else.23553:
	bne	t1, t3, beq_else.23555
	flw	f3, 0(t2)	! block 9
	fisneg	t0, f3	! block 9
	bne	t0, zero, beq_else.23557
	li	t0, 0	! block 11
	jal	zero, beq_cont.23558
beq_else.23557:
	flw	f3, 4(t2)	! block 12
	fmul	f0, f3, f0	! block 12
	flw	f3, 8(t2)	! block 12
	fmul	f1, f3, f1	! block 12
	fadd	f0, f0, f1	! block 12
	flw	f1, 12(t2)	! block 12
	fmul	f1, f1, f2	! block 12
	fadd	f0, f0, f1	! block 12
	lw	t0, -16(sp)	! block 12
	fsw	f0, 0(t0)	! block 12
	li	t0, 1	! block 12
beq_cont.23558:
	jal	zero, beq_cont.23556
beq_else.23555:
	lw	t6, -8(sp)	! block 10
	mv	t1, t2	! block 10
	subi	sp, sp, 56	! block 10
	sw	ra, 0(sp)	! block 10
	lw	tmp, 0(t6)	! block 10
	jalr	ra, tmp, 0	! block 10
	lw	ra, 0(sp)	! block 10
	addi	sp, sp, 56	! block 10
beq_cont.23556:
beq_cont.23554:
	bne	t0, zero, beq_else.23559
	li	t0, 0	! block 16
	jal	zero, beq_cont.23560
beq_else.23559:
	lw	t0, -16(sp)	! block 17
	flw	f0, 0(t0)	! block 17
	la	tmp, l.16977
	flw	f1, 0(tmp)	! block 17
	fless	t0, f0, f1	! block 17
	li	t1, 0	! block 17
	sw	t1, -52(sp)	! block 17
	bne	t0, zero, beq_else.23561
	li	t0, 0	! block 18
	jal	zero, beq_cont.23562
beq_else.23561:
	li	t0, 1	! block 19
	sw	t0, -56(sp)	! block 19
	lw	t0, -48(sp)	! block 19
	sw	t0, -60(sp)	! block 19
loop.16978:
	lw	t0, -56(sp)	! block 20
	slli	t1, t0, 2	! block 20
	lw	t0, -60(sp)	! block 20
	add	t0, t0, t1	! block 20
	lw	t1, 0(t0)	! block 20
	li	t0, -1	! block 20
	bne	t1, t0, beq_else.23563
	li	t0, 0	! block 21
	jal	zero, beq_cont.23564
beq_else.23563:
	slli	t1, t1, 2	! block 22
	lw	t0, -36(sp)	! block 22
	add	t0, t0, t1	! block 22
	lw	t1, 0(t0)	! block 22
	lw	t6, -20(sp)	! block 22
	lw	t0, -52(sp)	! block 22
	subi	sp, sp, 64	! block 22
	sw	ra, 0(sp)	! block 22
	lw	tmp, 0(t6)	! block 22
	jalr	ra, tmp, 0	! block 22
	lw	ra, 0(sp)	! block 22
	addi	sp, sp, 64	! block 22
	bne	t0, zero, beq_else.23565
	lw	t0, -56(sp)	! block 23
	addi	t0, t0, 1	! block 23
	lw	t1, -60(sp)	! block 23
	sw	t0, -56(sp)	! block 23
	sw	t1, -60(sp)	! block 23
	beq zero, zero, 	loop.16978
	jal	zero, beq_cont.23566
beq_else.23565:
	li	t0, 1	! block 24
beq_cont.23566:
beq_cont.23564:
	bne	t0, zero, beq_else.23567
	li	t0, 0	! block 28
	jal	zero, beq_cont.23568
beq_else.23567:
	li	t0, 1	! block 29
beq_cont.23568:
beq_cont.23562:
beq_cont.23560:
beq_cont.23552:
	li	t1, 0	! block 33
	sw	t1, -64(sp)	! block 33
	bne	t0, zero, beq_else.23569
	lw	t0, -40(sp)	! block 34
	addi	t0, t0, 1	! block 34
	lw	t1, -44(sp)	! block 34
	sw	t0, -40(sp)	! block 34
	sw	t1, -44(sp)	! block 34
	beq zero, zero, 	loop.16949
beq_else.23569:
	li	t0, 1	! block 35
	sw	t0, -68(sp)	! block 35
	lw	t0, -48(sp)	! block 35
	sw	t0, -72(sp)	! block 35
loop.16985:
	lw	t0, -68(sp)	! block 36
	slli	t1, t0, 2	! block 36
	lw	t0, -72(sp)	! block 36
	add	t0, t0, t1	! block 36
	lw	t1, 0(t0)	! block 36
	li	t0, -1	! block 36
	bne	t1, t0, beq_else.23570
	li	t0, 0	! block 37
	jal	zero, beq_cont.23571
beq_else.23570:
	slli	t1, t1, 2	! block 38
	lw	t0, -36(sp)	! block 38
	add	t0, t0, t1	! block 38
	lw	t1, 0(t0)	! block 38
	lw	t6, -20(sp)	! block 38
	lw	t0, -64(sp)	! block 38
	subi	sp, sp, 80	! block 38
	sw	ra, 0(sp)	! block 38
	lw	tmp, 0(t6)	! block 38
	jalr	ra, tmp, 0	! block 38
	lw	ra, 0(sp)	! block 38
	addi	sp, sp, 80	! block 38
	bne	t0, zero, beq_else.23572
	lw	t0, -68(sp)	! block 39
	addi	t0, t0, 1	! block 39
	lw	t1, -72(sp)	! block 39
	sw	t0, -68(sp)	! block 39
	sw	t1, -72(sp)	! block 39
	beq zero, zero, 	loop.16985
	jal	zero, beq_cont.23573
beq_else.23572:
	li	t0, 1	! block 40
beq_cont.23573:
beq_cont.23571:
	bne	t0, zero, beq_else.23574
	lw	t0, -40(sp)	! block 44
	addi	t0, t0, 1	! block 44
	lw	t1, -44(sp)	! block 44
	sw	t0, -40(sp)	! block 44
	sw	t1, -44(sp)	! block 44
	beq zero, zero, 	loop.16949
beq_else.23574:
	li	t0, 1	! block 45
	ret
solve_each_element.2805:
	mv	t3, t0	! block 1
	lw	t0, 36(t6)	! block 1
	sw	t0, -4(sp)	! block 1
	lw	t0, 32(t6)	! block 1
	sw	t0, -8(sp)	! block 1
	lw	t0, 28(t6)	! block 1
	sw	t0, -12(sp)	! block 1
	lw	t0, 24(t6)	! block 1
	sw	t0, -16(sp)	! block 1
	lw	t0, 20(t6)	! block 1
	sw	t0, -20(sp)	! block 1
	lw	t0, 16(t6)	! block 1
	sw	t0, -24(sp)	! block 1
	lw	t0, 12(t6)	! block 1
	sw	t0, -28(sp)	! block 1
	lw	t0, 8(t6)	! block 1
	sw	t0, -32(sp)	! block 1
	lw	t0, 4(t6)	! block 1
	sw	t0, -36(sp)	! block 1
	sw	t3, -40(sp)	! block 1
	sw	t1, -44(sp)	! block 1
	sw	t2, -48(sp)	! block 1
loop.16996:
	lw	t0, -40(sp)	! block 2
	slli	t1, t0, 2	! block 2
	lw	t0, -44(sp)	! block 2
	add	t0, t0, t1	! block 2
	lw	t0, 0(t0)	! block 2
	sw	t0, -52(sp)	! block 2
	li	t0, -1	! block 2
	lw	t1, -52(sp)	! block 2
	bne	t1, t0, beq_else.23575
	ret
beq_else.23575:
	lw	t0, -52(sp)	! block 4
	slli	t1, t0, 2	! block 4
	lw	t0, -24(sp)	! block 4
	add	t0, t0, t1	! block 4
	lw	t0, 0(t0)	! block 4
	lw	t1, -8(sp)	! block 4
	flw	f0, 0(t1)	! block 4
	lw	t1, 20(t0)	! block 4
	flw	f1, 0(t1)	! block 4
	fsub	f0, f0, f1	! block 4
	li	t3, 1	! block 4
	lw	t1, -8(sp)	! block 4
	flw	f1, 4(t1)	! block 4
	lw	t1, 20(t0)	! block 4
	flw	f2, 4(t1)	! block 4
	fsub	f1, f1, f2	! block 4
	li	t2, 2	! block 4
	lw	t1, -8(sp)	! block 4
	flw	f2, 8(t1)	! block 4
	lw	t1, 20(t0)	! block 4
	flw	f3, 8(t1)	! block 4
	fsub	f2, f2, f3	! block 4
	lw	t1, 4(t0)	! block 4
	bne	t1, t3, beq_else.23576
	lw	t6, -16(sp)	! block 5
	lw	t1, -48(sp)	! block 5
	subi	sp, sp, 56	! block 5
	sw	ra, 0(sp)	! block 5
	lw	tmp, 0(t6)	! block 5
	jalr	ra, tmp, 0	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 56	! block 5
	sw	t0, -56(sp)	! block 5
	jal	zero, beq_cont.23577
beq_else.23576:
	bne	t1, t2, beq_else.23578
	lw	t1, 16(t0)	! block 7
	lw	t0, -48(sp)	! block 7
	flw	f3, 0(t0)	! block 7
	flw	f4, 0(t1)	! block 7
	fmul	f3, f3, f4	! block 7
	lw	t0, -48(sp)	! block 7
	flw	f4, 4(t0)	! block 7
	flw	f5, 4(t1)	! block 7
	fmul	f4, f4, f5	! block 7
	fadd	f3, f3, f4	! block 7
	lw	t0, -48(sp)	! block 7
	flw	f4, 8(t0)	! block 7
	flw	f5, 8(t1)	! block 7
	fmul	f4, f4, f5	! block 7
	fadd	f4, f3, f4	! block 7
	fispos	t0, f4	! block 7
	bne	t0, zero, beq_else.23580
	li	t0, 0	! block 9
	sw	t0, -56(sp)	! block 9
	jal	zero, beq_cont.23581
beq_else.23580:
	flw	f3, 0(t1)	! block 10
	fmul	f0, f3, f0	! block 10
	flw	f3, 4(t1)	! block 10
	fmul	f1, f3, f1	! block 10
	fadd	f0, f0, f1	! block 10
	flw	f1, 8(t1)	! block 10
	fmul	f1, f1, f2	! block 10
	fadd	f0, f0, f1	! block 10
	fneg	f0, f0	! block 10
	finv	f1, f4	! block 10
	fmul	f0, f0, f1	! block 10
	lw	t0, -20(sp)	! block 10
	fsw	f0, 0(t0)	! block 10
	li	t0, 1	! block 10
	sw	t0, -56(sp)	! block 10
beq_cont.23581:
	jal	zero, beq_cont.23579
beq_else.23578:
	lw	t6, -12(sp)	! block 8
	lw	t1, -48(sp)	! block 8
	subi	sp, sp, 64	! block 8
	sw	ra, 0(sp)	! block 8
	lw	tmp, 0(t6)	! block 8
	jalr	ra, tmp, 0	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 64	! block 8
	sw	t0, -56(sp)	! block 8
beq_cont.23579:
beq_cont.23577:
	lw	t0, -56(sp)	! block 13
	bne	t0, zero, beq_else.23582
	lw	t0, -52(sp)	! block 14
	slli	t1, t0, 2	! block 14
	lw	t0, -24(sp)	! block 14
	add	t0, t0, t1	! block 14
	lw	t0, 0(t0)	! block 14
	lw	t0, 24(t0)	! block 14
	bne	t0, zero, beq_else.23583
	ret
beq_else.23583:
	lw	t0, -40(sp)	! block 17
	addi	t0, t0, 1	! block 17
	lw	t1, -44(sp)	! block 17
	lw	t2, -48(sp)	! block 17
	sw	t0, -40(sp)	! block 17
	sw	t1, -44(sp)	! block 17
	sw	t2, -48(sp)	! block 17
	beq zero, zero, 	loop.16996
beq_else.23582:
	lw	t0, -20(sp)	! block 15
	flw	f1, 0(t0)	! block 15
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 15
	fless	t0, f0, f1	! block 15
	bne	t0, zero, beq_else.23584
	jal	zero, beq_cont.23585
beq_else.23584:
	lw	t0, -4(sp)	! block 19
	flw	f0, 0(t0)	! block 19
	fless	t0, f1, f0	! block 19
	bne	t0, zero, beq_else.23586
	jal	zero, beq_cont.23587
beq_else.23586:
	la	tmp, l.16925
	flw	f0, 0(tmp)	! block 21
	fadd	f0, f0, f1	! block 21
	fsw	f0, -60(sp)	! block 21
	lw	t0, -48(sp)	! block 21
	flw	f0, 0(t0)	! block 21
	flw	f1, -60(sp)	! block 21
	fmul	f0, f0, f1	! block 21
	lw	t0, -8(sp)	! block 21
	flw	f1, 0(t0)	! block 21
	fadd	f0, f0, f1	! block 21
	fsw	f0, -64(sp)	! block 21
	lw	t0, -48(sp)	! block 21
	flw	f0, 4(t0)	! block 21
	flw	f1, -60(sp)	! block 21
	fmul	f0, f0, f1	! block 21
	lw	t0, -8(sp)	! block 21
	flw	f1, 4(t0)	! block 21
	fadd	f0, f0, f1	! block 21
	fsw	f0, -68(sp)	! block 21
	lw	t0, -48(sp)	! block 21
	flw	f0, 8(t0)	! block 21
	flw	f1, -60(sp)	! block 21
	fmul	f0, f0, f1	! block 21
	lw	t0, -8(sp)	! block 21
	flw	f1, 8(t0)	! block 21
	fadd	f0, f0, f1	! block 21
	fsw	f0, -72(sp)	! block 21
	li	t0, 0	! block 21
	sw	t0, -76(sp)	! block 21
	lw	t0, -44(sp)	! block 21
	sw	t0, -80(sp)	! block 21
	flw	f0, -64(sp)	! block 21
	fsw	f0, -84(sp)	! block 21
	flw	f0, -68(sp)	! block 21
	fsw	f0, -88(sp)	! block 21
	flw	f0, -72(sp)	! block 21
	fsw	f0, -92(sp)	! block 21
loop.17034:
	lw	t0, -76(sp)	! block 22
	slli	t1, t0, 2	! block 22
	lw	t0, -80(sp)	! block 22
	add	t0, t0, t1	! block 22
	lw	t1, 0(t0)	! block 22
	li	t0, -1	! block 22
	bne	t1, t0, beq_else.23588
	li	t0, 1	! block 23
	jal	zero, beq_cont.23589
beq_else.23588:
	slli	t1, t1, 2	! block 24
	lw	t0, -24(sp)	! block 24
	add	t0, t0, t1	! block 24
	lw	t0, 0(t0)	! block 24
	flw	f0, -84(sp)	! block 24
	flw	f1, -88(sp)	! block 24
	flw	f2, -92(sp)	! block 24
	subi	sp, sp, 96	! block 24
	sw	ra, 0(sp)	! block 24
	jal	ra, is_outside.2785	! block 24
	lw	ra, 0(sp)	! block 24
	addi	sp, sp, 96	! block 24
	bne	t0, zero, beq_else.23590
	lw	t0, -76(sp)	! block 25
	addi	t0, t0, 1	! block 25
	lw	t1, -80(sp)	! block 25
	flw	f0, -84(sp)	! block 25
	flw	f1, -88(sp)	! block 25
	flw	f2, -92(sp)	! block 25
	sw	t0, -76(sp)	! block 25
	sw	t1, -80(sp)	! block 25
	fsw	f0, -84(sp)	! block 25
	fsw	f1, -88(sp)	! block 25
	fsw	f2, -92(sp)	! block 25
	beq zero, zero, 	loop.17034
	jal	zero, beq_cont.23591
beq_else.23590:
	li	t0, 0	! block 26
beq_cont.23591:
beq_cont.23589:
	bne	t0, zero, beq_else.23592
	jal	zero, beq_cont.23593
beq_else.23592:
	lw	t0, -4(sp)	! block 31
	flw	f0, -60(sp)	! block 31
	fsw	f0, 0(t0)	! block 31
	flw	f0, -64(sp)	! block 31
	lw	t0, -32(sp)	! block 31
	fsw	f0, 0(t0)	! block 31
	flw	f0, -68(sp)	! block 31
	lw	t0, -32(sp)	! block 31
	fsw	f0, 4(t0)	! block 31
	flw	f0, -72(sp)	! block 31
	lw	t0, -32(sp)	! block 31
	fsw	f0, 8(t0)	! block 31
	lw	t1, -52(sp)	! block 31
	lw	t0, -36(sp)	! block 31
	sw	t1, 0(t0)	! block 31
	lw	t1, -56(sp)	! block 31
	lw	t0, -28(sp)	! block 31
	sw	t1, 0(t0)	! block 31
beq_cont.23593:
beq_cont.23587:
beq_cont.23585:
	lw	t0, -40(sp)	! block 34
	addi	t0, t0, 1	! block 34
	lw	t1, -44(sp)	! block 34
	lw	t2, -48(sp)	! block 34
	sw	t0, -40(sp)	! block 34
	sw	t1, -44(sp)	! block 34
	sw	t2, -48(sp)	! block 34
	beq zero, zero, 	loop.16996
trace_or_matrix.2813:
	mv	t3, t0	! block 1
	lw	t0, 32(t6)	! block 1
	sw	t0, -4(sp)	! block 1
	lw	t0, 28(t6)	! block 1
	sw	t0, -8(sp)	! block 1
	lw	t0, 24(t6)	! block 1
	sw	t0, -12(sp)	! block 1
	lw	t0, 20(t6)	! block 1
	sw	t0, -16(sp)	! block 1
	lw	t0, 16(t6)	! block 1
	sw	t0, -20(sp)	! block 1
	lw	t0, 12(t6)	! block 1
	sw	t0, -24(sp)	! block 1
	lw	t0, 8(t6)	! block 1
	sw	t0, -28(sp)	! block 1
	lw	t0, 4(t6)	! block 1
	sw	t0, -32(sp)	! block 1
	sw	t3, -36(sp)	! block 1
	sw	t1, -40(sp)	! block 1
	sw	t2, -44(sp)	! block 1
loop.17059:
	lw	t0, -36(sp)	! block 2
	slli	t1, t0, 2	! block 2
	lw	t0, -40(sp)	! block 2
	add	t0, t0, t1	! block 2
	lw	t0, 0(t0)	! block 2
	sw	t0, -48(sp)	! block 2
	li	t0, 0	! block 2
	sw	t0, -52(sp)	! block 2
	lw	t0, -48(sp)	! block 2
	lw	t1, 0(t0)	! block 2
	li	t0, -1	! block 2
	sw	t0, -56(sp)	! block 2
	lw	t0, -56(sp)	! block 2
	bne	t1, t0, beq_else.23594
	ret
beq_else.23594:
	li	t0, 99	! block 4
	bne	t1, t0, beq_else.23595
	li	t0, 1	! block 5
	sw	t0, -60(sp)	! block 5
	lw	t0, -48(sp)	! block 5
	sw	t0, -64(sp)	! block 5
	lw	t0, -44(sp)	! block 5
	sw	t0, -68(sp)	! block 5
loop.17101:
	lw	t0, -60(sp)	! block 7
	slli	t1, t0, 2	! block 7
	lw	t0, -64(sp)	! block 7
	add	t0, t0, t1	! block 7
	lw	t1, 0(t0)	! block 7
	lw	t0, -56(sp)	! block 7
	bne	t1, t0, beq_else.23597
	jal	zero, beq_cont.23598
beq_else.23597:
	slli	t1, t1, 2	! block 9
	lw	t0, -32(sp)	! block 9
	add	t0, t0, t1	! block 9
	lw	t1, 0(t0)	! block 9
	lw	t6, -24(sp)	! block 9
	lw	t0, -52(sp)	! block 9
	lw	t2, -68(sp)	! block 9
	subi	sp, sp, 72	! block 9
	sw	ra, 0(sp)	! block 9
	lw	tmp, 0(t6)	! block 9
	jalr	ra, tmp, 0	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 72	! block 9
	lw	t0, -60(sp)	! block 9
	addi	t0, t0, 1	! block 9
	lw	t1, -64(sp)	! block 9
	lw	t2, -68(sp)	! block 9
	sw	t0, -60(sp)	! block 9
	sw	t1, -64(sp)	! block 9
	sw	t2, -68(sp)	! block 9
	beq zero, zero, 	loop.17101
beq_cont.23598:
	jal	zero, beq_cont.23596
beq_else.23595:
	slli	t1, t1, 2	! block 6
	lw	t0, -28(sp)	! block 6
	add	t0, t0, t1	! block 6
	lw	t0, 0(t0)	! block 6
	lw	t1, -8(sp)	! block 6
	flw	f0, 0(t1)	! block 6
	lw	t1, 20(t0)	! block 6
	flw	f1, 0(t1)	! block 6
	fsub	f0, f0, f1	! block 6
	li	t3, 1	! block 6
	lw	t1, -8(sp)	! block 6
	flw	f1, 4(t1)	! block 6
	lw	t1, 20(t0)	! block 6
	flw	f2, 4(t1)	! block 6
	fsub	f1, f1, f2	! block 6
	li	t2, 2	! block 6
	lw	t1, -8(sp)	! block 6
	flw	f2, 8(t1)	! block 6
	lw	t1, 20(t0)	! block 6
	flw	f3, 8(t1)	! block 6
	fsub	f2, f2, f3	! block 6
	lw	t1, 4(t0)	! block 6
	bne	t1, t3, beq_else.23599
	lw	t6, -16(sp)	! block 12
	lw	t1, -44(sp)	! block 12
	subi	sp, sp, 72	! block 12
	sw	ra, 0(sp)	! block 12
	lw	tmp, 0(t6)	! block 12
	jalr	ra, tmp, 0	! block 12
	lw	ra, 0(sp)	! block 12
	addi	sp, sp, 72	! block 12
	jal	zero, beq_cont.23600
beq_else.23599:
	bne	t1, t2, beq_else.23601
	lw	t1, 16(t0)	! block 14
	lw	t0, -44(sp)	! block 14
	flw	f3, 0(t0)	! block 14
	flw	f4, 0(t1)	! block 14
	fmul	f3, f3, f4	! block 14
	lw	t0, -44(sp)	! block 14
	flw	f4, 4(t0)	! block 14
	flw	f5, 4(t1)	! block 14
	fmul	f4, f4, f5	! block 14
	fadd	f3, f3, f4	! block 14
	lw	t0, -44(sp)	! block 14
	flw	f4, 8(t0)	! block 14
	flw	f5, 8(t1)	! block 14
	fmul	f4, f4, f5	! block 14
	fadd	f4, f3, f4	! block 14
	fispos	t0, f4	! block 14
	bne	t0, zero, beq_else.23603
	li	t0, 0	! block 16
	jal	zero, beq_cont.23604
beq_else.23603:
	flw	f3, 0(t1)	! block 17
	fmul	f0, f3, f0	! block 17
	flw	f3, 4(t1)	! block 17
	fmul	f1, f3, f1	! block 17
	fadd	f0, f0, f1	! block 17
	flw	f1, 8(t1)	! block 17
	fmul	f1, f1, f2	! block 17
	fadd	f0, f0, f1	! block 17
	fneg	f0, f0	! block 17
	finv	f1, f4	! block 17
	fmul	f0, f0, f1	! block 17
	lw	t0, -20(sp)	! block 17
	fsw	f0, 0(t0)	! block 17
	li	t0, 1	! block 17
beq_cont.23604:
	jal	zero, beq_cont.23602
beq_else.23601:
	lw	t6, -12(sp)	! block 15
	lw	t1, -44(sp)	! block 15
	subi	sp, sp, 72	! block 15
	sw	ra, 0(sp)	! block 15
	lw	tmp, 0(t6)	! block 15
	jalr	ra, tmp, 0	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 72	! block 15
beq_cont.23602:
beq_cont.23600:
	bne	t0, zero, beq_else.23605
	jal	zero, beq_cont.23606
beq_else.23605:
	lw	t0, -20(sp)	! block 22
	flw	f1, 0(t0)	! block 22
	lw	t0, -4(sp)	! block 22
	flw	f0, 0(t0)	! block 22
	fless	t0, f1, f0	! block 22
	li	t1, 0	! block 22
	sw	t1, -72(sp)	! block 22
	bne	t0, zero, beq_else.23607
	jal	zero, beq_cont.23608
beq_else.23607:
	li	t0, 1	! block 24
	sw	t0, -76(sp)	! block 24
	lw	t0, -48(sp)	! block 24
	sw	t0, -80(sp)	! block 24
	lw	t0, -44(sp)	! block 24
	sw	t0, -84(sp)	! block 24
loop.17092:
	lw	t0, -76(sp)	! block 25
	slli	t1, t0, 2	! block 25
	lw	t0, -80(sp)	! block 25
	add	t0, t0, t1	! block 25
	lw	t1, 0(t0)	! block 25
	li	t0, -1	! block 25
	bne	t1, t0, beq_else.23609
	jal	zero, beq_cont.23610
beq_else.23609:
	slli	t1, t1, 2	! block 27
	lw	t0, -32(sp)	! block 27
	add	t0, t0, t1	! block 27
	lw	t1, 0(t0)	! block 27
	lw	t6, -24(sp)	! block 27
	lw	t0, -72(sp)	! block 27
	lw	t2, -84(sp)	! block 27
	subi	sp, sp, 88	! block 27
	sw	ra, 0(sp)	! block 27
	lw	tmp, 0(t6)	! block 27
	jalr	ra, tmp, 0	! block 27
	lw	ra, 0(sp)	! block 27
	addi	sp, sp, 88	! block 27
	lw	t0, -76(sp)	! block 27
	addi	t0, t0, 1	! block 27
	lw	t1, -80(sp)	! block 27
	lw	t2, -84(sp)	! block 27
	sw	t0, -76(sp)	! block 27
	sw	t1, -80(sp)	! block 27
	sw	t2, -84(sp)	! block 27
	beq zero, zero, 	loop.17092
beq_cont.23610:
beq_cont.23608:
beq_cont.23606:
beq_cont.23596:
	lw	t0, -36(sp)	! block 32
	addi	t0, t0, 1	! block 32
	lw	t1, -40(sp)	! block 32
	lw	t2, -44(sp)	! block 32
	sw	t0, -36(sp)	! block 32
	sw	t1, -40(sp)	! block 32
	sw	t2, -44(sp)	! block 32
	beq zero, zero, 	loop.17059
solve_each_element_fast.2819:
	mv	t3, t0	! block 1
	lw	t0, 36(t6)	! block 1
	sw	t0, -4(sp)	! block 1
	lw	t0, 32(t6)	! block 1
	sw	t0, -8(sp)	! block 1
	lw	t0, 28(t6)	! block 1
	sw	t0, -12(sp)	! block 1
	lw	t0, 24(t6)	! block 1
	sw	t0, -16(sp)	! block 1
	lw	t0, 20(t6)	! block 1
	sw	t0, -20(sp)	! block 1
	lw	t0, 16(t6)	! block 1
	sw	t0, -24(sp)	! block 1
	lw	t0, 12(t6)	! block 1
	sw	t0, -28(sp)	! block 1
	lw	t0, 8(t6)	! block 1
	sw	t0, -32(sp)	! block 1
	lw	t0, 4(t6)	! block 1
	sw	t0, -36(sp)	! block 1
	sw	t3, -40(sp)	! block 1
	sw	t1, -44(sp)	! block 1
	sw	t2, -48(sp)	! block 1
loop.17113:
	lw	t0, -48(sp)	! block 2
	lw	t0, 0(t0)	! block 2
	sw	t0, -52(sp)	! block 2
	lw	t0, -40(sp)	! block 2
	slli	t1, t0, 2	! block 2
	lw	t0, -44(sp)	! block 2
	add	t0, t0, t1	! block 2
	lw	t0, 0(t0)	! block 2
	sw	t0, -56(sp)	! block 2
	li	t0, -1	! block 2
	lw	t1, -56(sp)	! block 2
	bne	t1, t0, beq_else.23611
	ret
beq_else.23611:
	lw	t0, -56(sp)	! block 4
	slli	t1, t0, 2	! block 4
	lw	t0, -24(sp)	! block 4
	add	t0, t0, t1	! block 4
	lw	t0, 0(t0)	! block 4
	lw	t2, 40(t0)	! block 4
	flw	f0, 0(t2)	! block 4
	li	t5, 1	! block 4
	flw	f1, 4(t2)	! block 4
	li	t4, 2	! block 4
	flw	f2, 8(t2)	! block 4
	lw	t1, -48(sp)	! block 4
	lw	t3, 4(t1)	! block 4
	lw	t1, -56(sp)	! block 4
	slli	t1, t1, 2	! block 4
	add	t1, t3, t1	! block 4
	lw	t3, 0(t1)	! block 4
	lw	t1, 4(t0)	! block 4
	bne	t1, t5, beq_else.23612
	lw	t1, -48(sp)	! block 5
	lw	t1, 0(t1)	! block 5
	lw	t6, -16(sp)	! block 5
	mv	t2, t3	! block 5
	subi	sp, sp, 64	! block 5
	sw	ra, 0(sp)	! block 5
	lw	tmp, 0(t6)	! block 5
	jalr	ra, tmp, 0	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 64	! block 5
	sw	t0, -60(sp)	! block 5
	jal	zero, beq_cont.23613
beq_else.23612:
	bne	t1, t4, beq_else.23614
	flw	f0, 0(t3)	! block 7
	fisneg	t0, f0	! block 7
	bne	t0, zero, beq_else.23616
	li	t0, 0	! block 9
	sw	t0, -60(sp)	! block 9
	jal	zero, beq_cont.23617
beq_else.23616:
	flw	f0, 0(t3)	! block 10
	flw	f1, 12(t2)	! block 10
	fmul	f0, f0, f1	! block 10
	lw	t0, -20(sp)	! block 10
	fsw	f0, 0(t0)	! block 10
	li	t0, 1	! block 10
	sw	t0, -60(sp)	! block 10
beq_cont.23617:
	jal	zero, beq_cont.23615
beq_else.23614:
	lw	t6, -12(sp)	! block 8
	mv	t1, t3	! block 8
	subi	sp, sp, 64	! block 8
	sw	ra, 0(sp)	! block 8
	lw	tmp, 0(t6)	! block 8
	jalr	ra, tmp, 0	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 64	! block 8
	sw	t0, -60(sp)	! block 8
beq_cont.23615:
beq_cont.23613:
	lw	t0, -60(sp)	! block 13
	bne	t0, zero, beq_else.23618
	lw	t0, -56(sp)	! block 14
	slli	t1, t0, 2	! block 14
	lw	t0, -24(sp)	! block 14
	add	t0, t0, t1	! block 14
	lw	t0, 0(t0)	! block 14
	lw	t0, 24(t0)	! block 14
	bne	t0, zero, beq_else.23619
	ret
beq_else.23619:
	lw	t0, -40(sp)	! block 17
	addi	t0, t0, 1	! block 17
	lw	t1, -44(sp)	! block 17
	lw	t2, -48(sp)	! block 17
	sw	t0, -40(sp)	! block 17
	sw	t1, -44(sp)	! block 17
	sw	t2, -48(sp)	! block 17
	beq zero, zero, 	loop.17113
beq_else.23618:
	lw	t0, -20(sp)	! block 15
	flw	f1, 0(t0)	! block 15
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 15
	fless	t0, f0, f1	! block 15
	bne	t0, zero, beq_else.23620
	jal	zero, beq_cont.23621
beq_else.23620:
	lw	t0, -4(sp)	! block 19
	flw	f0, 0(t0)	! block 19
	fless	t0, f1, f0	! block 19
	bne	t0, zero, beq_else.23622
	jal	zero, beq_cont.23623
beq_else.23622:
	la	tmp, l.16925
	flw	f0, 0(tmp)	! block 21
	fadd	f0, f0, f1	! block 21
	fsw	f0, -64(sp)	! block 21
	lw	t0, -52(sp)	! block 21
	flw	f0, 0(t0)	! block 21
	flw	f1, -64(sp)	! block 21
	fmul	f0, f0, f1	! block 21
	lw	t0, -8(sp)	! block 21
	flw	f1, 0(t0)	! block 21
	fadd	f0, f0, f1	! block 21
	fsw	f0, -68(sp)	! block 21
	lw	t0, -52(sp)	! block 21
	flw	f0, 4(t0)	! block 21
	flw	f1, -64(sp)	! block 21
	fmul	f0, f0, f1	! block 21
	lw	t0, -8(sp)	! block 21
	flw	f1, 4(t0)	! block 21
	fadd	f0, f0, f1	! block 21
	fsw	f0, -72(sp)	! block 21
	lw	t0, -52(sp)	! block 21
	flw	f0, 8(t0)	! block 21
	flw	f1, -64(sp)	! block 21
	fmul	f0, f0, f1	! block 21
	lw	t0, -8(sp)	! block 21
	flw	f1, 8(t0)	! block 21
	fadd	f0, f0, f1	! block 21
	fsw	f0, -76(sp)	! block 21
	li	t0, 0	! block 21
	sw	t0, -80(sp)	! block 21
	lw	t0, -44(sp)	! block 21
	sw	t0, -84(sp)	! block 21
	flw	f0, -68(sp)	! block 21
	fsw	f0, -88(sp)	! block 21
	flw	f0, -72(sp)	! block 21
	fsw	f0, -92(sp)	! block 21
	flw	f0, -76(sp)	! block 21
	fsw	f0, -96(sp)	! block 21
loop.17144:
	lw	t0, -80(sp)	! block 22
	slli	t1, t0, 2	! block 22
	lw	t0, -84(sp)	! block 22
	add	t0, t0, t1	! block 22
	lw	t1, 0(t0)	! block 22
	li	t0, -1	! block 22
	bne	t1, t0, beq_else.23624
	li	t0, 1	! block 23
	jal	zero, beq_cont.23625
beq_else.23624:
	slli	t1, t1, 2	! block 24
	lw	t0, -24(sp)	! block 24
	add	t0, t0, t1	! block 24
	lw	t0, 0(t0)	! block 24
	flw	f0, -88(sp)	! block 24
	flw	f1, -92(sp)	! block 24
	flw	f2, -96(sp)	! block 24
	subi	sp, sp, 104	! block 24
	sw	ra, 0(sp)	! block 24
	jal	ra, is_outside.2785	! block 24
	lw	ra, 0(sp)	! block 24
	addi	sp, sp, 104	! block 24
	bne	t0, zero, beq_else.23626
	lw	t0, -80(sp)	! block 25
	addi	t0, t0, 1	! block 25
	lw	t1, -84(sp)	! block 25
	flw	f0, -88(sp)	! block 25
	flw	f1, -92(sp)	! block 25
	flw	f2, -96(sp)	! block 25
	sw	t0, -80(sp)	! block 25
	sw	t1, -84(sp)	! block 25
	fsw	f0, -88(sp)	! block 25
	fsw	f1, -92(sp)	! block 25
	fsw	f2, -96(sp)	! block 25
	beq zero, zero, 	loop.17144
	jal	zero, beq_cont.23627
beq_else.23626:
	li	t0, 0	! block 26
beq_cont.23627:
beq_cont.23625:
	bne	t0, zero, beq_else.23628
	jal	zero, beq_cont.23629
beq_else.23628:
	lw	t0, -4(sp)	! block 31
	flw	f0, -64(sp)	! block 31
	fsw	f0, 0(t0)	! block 31
	flw	f0, -68(sp)	! block 31
	lw	t0, -32(sp)	! block 31
	fsw	f0, 0(t0)	! block 31
	flw	f0, -72(sp)	! block 31
	lw	t0, -32(sp)	! block 31
	fsw	f0, 4(t0)	! block 31
	flw	f0, -76(sp)	! block 31
	lw	t0, -32(sp)	! block 31
	fsw	f0, 8(t0)	! block 31
	lw	t1, -56(sp)	! block 31
	lw	t0, -36(sp)	! block 31
	sw	t1, 0(t0)	! block 31
	lw	t1, -60(sp)	! block 31
	lw	t0, -28(sp)	! block 31
	sw	t1, 0(t0)	! block 31
beq_cont.23629:
beq_cont.23623:
beq_cont.23621:
	lw	t0, -40(sp)	! block 34
	addi	t0, t0, 1	! block 34
	lw	t1, -44(sp)	! block 34
	lw	t2, -48(sp)	! block 34
	sw	t0, -40(sp)	! block 34
	sw	t1, -44(sp)	! block 34
	sw	t2, -48(sp)	! block 34
	beq zero, zero, 	loop.17113
trace_or_matrix_fast.2827:
	mv	t3, t0	! block 1
	lw	t0, 28(t6)	! block 1
	sw	t0, -4(sp)	! block 1
	lw	t0, 24(t6)	! block 1
	sw	t0, -8(sp)	! block 1
	lw	t0, 20(t6)	! block 1
	sw	t0, -12(sp)	! block 1
	lw	t0, 16(t6)	! block 1
	sw	t0, -16(sp)	! block 1
	lw	t0, 12(t6)	! block 1
	sw	t0, -20(sp)	! block 1
	lw	t0, 8(t6)	! block 1
	sw	t0, -24(sp)	! block 1
	lw	t0, 4(t6)	! block 1
	sw	t0, -28(sp)	! block 1
	sw	t3, -32(sp)	! block 1
	sw	t1, -36(sp)	! block 1
	sw	t2, -40(sp)	! block 1
loop.17169:
	lw	t0, -32(sp)	! block 2
	slli	t1, t0, 2	! block 2
	lw	t0, -36(sp)	! block 2
	add	t0, t0, t1	! block 2
	lw	t0, 0(t0)	! block 2
	sw	t0, -44(sp)	! block 2
	li	t0, 0	! block 2
	sw	t0, -48(sp)	! block 2
	lw	t0, -44(sp)	! block 2
	lw	t1, 0(t0)	! block 2
	li	t0, -1	! block 2
	sw	t0, -52(sp)	! block 2
	lw	t0, -52(sp)	! block 2
	bne	t1, t0, beq_else.23630
	ret
beq_else.23630:
	li	t0, 99	! block 4
	bne	t1, t0, beq_else.23631
	li	t0, 1	! block 5
	sw	t0, -56(sp)	! block 5
	lw	t0, -44(sp)	! block 5
	sw	t0, -60(sp)	! block 5
	lw	t0, -40(sp)	! block 5
	sw	t0, -64(sp)	! block 5
loop.17204:
	lw	t0, -56(sp)	! block 7
	slli	t1, t0, 2	! block 7
	lw	t0, -60(sp)	! block 7
	add	t0, t0, t1	! block 7
	lw	t1, 0(t0)	! block 7
	lw	t0, -52(sp)	! block 7
	bne	t1, t0, beq_else.23633
	jal	zero, beq_cont.23634
beq_else.23633:
	slli	t1, t1, 2	! block 9
	lw	t0, -28(sp)	! block 9
	add	t0, t0, t1	! block 9
	lw	t1, 0(t0)	! block 9
	lw	t6, -20(sp)	! block 9
	lw	t0, -48(sp)	! block 9
	lw	t2, -64(sp)	! block 9
	subi	sp, sp, 72	! block 9
	sw	ra, 0(sp)	! block 9
	lw	tmp, 0(t6)	! block 9
	jalr	ra, tmp, 0	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 72	! block 9
	lw	t0, -56(sp)	! block 9
	addi	t0, t0, 1	! block 9
	lw	t1, -60(sp)	! block 9
	lw	t2, -64(sp)	! block 9
	sw	t0, -56(sp)	! block 9
	sw	t1, -60(sp)	! block 9
	sw	t2, -64(sp)	! block 9
	beq zero, zero, 	loop.17204
beq_cont.23634:
	jal	zero, beq_cont.23632
beq_else.23631:
	slli	t2, t1, 2	! block 6
	lw	t0, -24(sp)	! block 6
	add	t0, t0, t2	! block 6
	lw	t0, 0(t0)	! block 6
	lw	t2, 40(t0)	! block 6
	flw	f0, 0(t2)	! block 6
	li	t5, 1	! block 6
	flw	f1, 4(t2)	! block 6
	li	t4, 2	! block 6
	flw	f2, 8(t2)	! block 6
	lw	t3, -40(sp)	! block 6
	lw	t3, 4(t3)	! block 6
	slli	t1, t1, 2	! block 6
	add	t1, t3, t1	! block 6
	lw	t3, 0(t1)	! block 6
	lw	t1, 4(t0)	! block 6
	bne	t1, t5, beq_else.23635
	lw	t1, -40(sp)	! block 12
	lw	t1, 0(t1)	! block 12
	lw	t6, -12(sp)	! block 12
	mv	t2, t3	! block 12
	subi	sp, sp, 72	! block 12
	sw	ra, 0(sp)	! block 12
	lw	tmp, 0(t6)	! block 12
	jalr	ra, tmp, 0	! block 12
	lw	ra, 0(sp)	! block 12
	addi	sp, sp, 72	! block 12
	jal	zero, beq_cont.23636
beq_else.23635:
	bne	t1, t4, beq_else.23637
	flw	f0, 0(t3)	! block 14
	fisneg	t0, f0	! block 14
	bne	t0, zero, beq_else.23639
	li	t0, 0	! block 16
	jal	zero, beq_cont.23640
beq_else.23639:
	flw	f0, 0(t3)	! block 17
	flw	f1, 12(t2)	! block 17
	fmul	f0, f0, f1	! block 17
	lw	t0, -16(sp)	! block 17
	fsw	f0, 0(t0)	! block 17
	li	t0, 1	! block 17
beq_cont.23640:
	jal	zero, beq_cont.23638
beq_else.23637:
	lw	t6, -8(sp)	! block 15
	mv	t1, t3	! block 15
	subi	sp, sp, 72	! block 15
	sw	ra, 0(sp)	! block 15
	lw	tmp, 0(t6)	! block 15
	jalr	ra, tmp, 0	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 72	! block 15
beq_cont.23638:
beq_cont.23636:
	bne	t0, zero, beq_else.23641
	jal	zero, beq_cont.23642
beq_else.23641:
	lw	t0, -16(sp)	! block 22
	flw	f1, 0(t0)	! block 22
	lw	t0, -4(sp)	! block 22
	flw	f0, 0(t0)	! block 22
	fless	t0, f1, f0	! block 22
	li	t1, 0	! block 22
	sw	t1, -68(sp)	! block 22
	bne	t0, zero, beq_else.23643
	jal	zero, beq_cont.23644
beq_else.23643:
	li	t0, 1	! block 24
	sw	t0, -72(sp)	! block 24
	lw	t0, -44(sp)	! block 24
	sw	t0, -76(sp)	! block 24
	lw	t0, -40(sp)	! block 24
	sw	t0, -80(sp)	! block 24
loop.17195:
	lw	t0, -72(sp)	! block 25
	slli	t1, t0, 2	! block 25
	lw	t0, -76(sp)	! block 25
	add	t0, t0, t1	! block 25
	lw	t1, 0(t0)	! block 25
	li	t0, -1	! block 25
	bne	t1, t0, beq_else.23645
	jal	zero, beq_cont.23646
beq_else.23645:
	slli	t1, t1, 2	! block 27
	lw	t0, -28(sp)	! block 27
	add	t0, t0, t1	! block 27
	lw	t1, 0(t0)	! block 27
	lw	t6, -20(sp)	! block 27
	lw	t0, -68(sp)	! block 27
	lw	t2, -80(sp)	! block 27
	subi	sp, sp, 88	! block 27
	sw	ra, 0(sp)	! block 27
	lw	tmp, 0(t6)	! block 27
	jalr	ra, tmp, 0	! block 27
	lw	ra, 0(sp)	! block 27
	addi	sp, sp, 88	! block 27
	lw	t0, -72(sp)	! block 27
	addi	t0, t0, 1	! block 27
	lw	t1, -76(sp)	! block 27
	lw	t2, -80(sp)	! block 27
	sw	t0, -72(sp)	! block 27
	sw	t1, -76(sp)	! block 27
	sw	t2, -80(sp)	! block 27
	beq zero, zero, 	loop.17195
beq_cont.23646:
beq_cont.23644:
beq_cont.23642:
beq_cont.23632:
	lw	t0, -32(sp)	! block 32
	addi	t0, t0, 1	! block 32
	lw	t1, -36(sp)	! block 32
	lw	t2, -40(sp)	! block 32
	sw	t0, -32(sp)	! block 32
	sw	t1, -36(sp)	! block 32
	sw	t2, -40(sp)	! block 32
	beq zero, zero, 	loop.17169
judge_intersection_fast.2831:
	mv	t2, t0	! block 1
	lw	t0, 32(t6)	! block 1
	sw	t0, -4(sp)	! block 1
	lw	t0, 28(t6)	! block 1
	sw	t0, -8(sp)	! block 1
	lw	t0, 24(t6)	! block 1
	sw	t0, -12(sp)	! block 1
	lw	t0, 20(t6)	! block 1
	sw	t0, -16(sp)	! block 1
	lw	t0, 16(t6)	! block 1
	sw	t0, -20(sp)	! block 1
	lw	t0, 12(t6)	! block 1
	lw	t1, 8(t6)	! block 1
	sw	t1, -24(sp)	! block 1
	lw	t1, 4(t6)	! block 1
	sw	t1, -28(sp)	! block 1
	la	tmp, l.17216
	flw	f0, 0(tmp)	! block 1
	lw	t1, -4(sp)	! block 1
	fsw	f0, 0(t1)	! block 1
	li	t1, 0	! block 1
	sw	t1, -32(sp)	! block 1
	lw	t0, 0(t0)	! block 1
	li	t1, 0	! block 1
	sw	t1, -36(sp)	! block 1
	sw	t0, -40(sp)	! block 1
	sw	t2, -44(sp)	! block 1
loop.17219:
	lw	t0, -36(sp)	! block 2
	slli	t1, t0, 2	! block 2
	lw	t0, -40(sp)	! block 2
	add	t0, t0, t1	! block 2
	lw	t0, 0(t0)	! block 2
	sw	t0, -48(sp)	! block 2
	lw	t0, -48(sp)	! block 2
	lw	t1, 0(t0)	! block 2
	li	t0, -1	! block 2
	sw	t0, -52(sp)	! block 2
	lw	t0, -52(sp)	! block 2
	bne	t1, t0, beq_else.23647
	jal	zero, beq_cont.23648
beq_else.23647:
	li	t0, 99	! block 4
	bne	t1, t0, beq_else.23649
	li	t0, 1	! block 5
	sw	t0, -56(sp)	! block 5
	lw	t0, -48(sp)	! block 5
	sw	t0, -60(sp)	! block 5
	lw	t0, -44(sp)	! block 5
	sw	t0, -64(sp)	! block 5
loop.17254:
	lw	t0, -56(sp)	! block 7
	slli	t1, t0, 2	! block 7
	lw	t0, -60(sp)	! block 7
	add	t0, t0, t1	! block 7
	lw	t1, 0(t0)	! block 7
	lw	t0, -52(sp)	! block 7
	bne	t1, t0, beq_else.23651
	jal	zero, beq_cont.23652
beq_else.23651:
	slli	t1, t1, 2	! block 9
	lw	t0, -28(sp)	! block 9
	add	t0, t0, t1	! block 9
	lw	t1, 0(t0)	! block 9
	lw	t6, -20(sp)	! block 9
	lw	t0, -32(sp)	! block 9
	lw	t2, -64(sp)	! block 9
	subi	sp, sp, 72	! block 9
	sw	ra, 0(sp)	! block 9
	lw	tmp, 0(t6)	! block 9
	jalr	ra, tmp, 0	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 72	! block 9
	lw	t0, -56(sp)	! block 9
	addi	t0, t0, 1	! block 9
	lw	t1, -60(sp)	! block 9
	lw	t2, -64(sp)	! block 9
	sw	t0, -56(sp)	! block 9
	sw	t1, -60(sp)	! block 9
	sw	t2, -64(sp)	! block 9
	beq zero, zero, 	loop.17254
beq_cont.23652:
	jal	zero, beq_cont.23650
beq_else.23649:
	slli	t2, t1, 2	! block 6
	lw	t0, -24(sp)	! block 6
	add	t0, t0, t2	! block 6
	lw	t0, 0(t0)	! block 6
	lw	t2, 40(t0)	! block 6
	flw	f0, 0(t2)	! block 6
	li	t5, 1	! block 6
	flw	f1, 4(t2)	! block 6
	li	t4, 2	! block 6
	flw	f2, 8(t2)	! block 6
	lw	t3, -44(sp)	! block 6
	lw	t3, 4(t3)	! block 6
	slli	t1, t1, 2	! block 6
	add	t1, t3, t1	! block 6
	lw	t3, 0(t1)	! block 6
	lw	t1, 4(t0)	! block 6
	bne	t1, t5, beq_else.23653
	lw	t1, -44(sp)	! block 12
	lw	t1, 0(t1)	! block 12
	lw	t6, -12(sp)	! block 12
	mv	t2, t3	! block 12
	subi	sp, sp, 72	! block 12
	sw	ra, 0(sp)	! block 12
	lw	tmp, 0(t6)	! block 12
	jalr	ra, tmp, 0	! block 12
	lw	ra, 0(sp)	! block 12
	addi	sp, sp, 72	! block 12
	jal	zero, beq_cont.23654
beq_else.23653:
	bne	t1, t4, beq_else.23655
	flw	f0, 0(t3)	! block 14
	fisneg	t0, f0	! block 14
	bne	t0, zero, beq_else.23657
	li	t0, 0	! block 16
	jal	zero, beq_cont.23658
beq_else.23657:
	flw	f0, 0(t3)	! block 17
	flw	f1, 12(t2)	! block 17
	fmul	f0, f0, f1	! block 17
	lw	t0, -16(sp)	! block 17
	fsw	f0, 0(t0)	! block 17
	li	t0, 1	! block 17
beq_cont.23658:
	jal	zero, beq_cont.23656
beq_else.23655:
	lw	t6, -8(sp)	! block 15
	mv	t1, t3	! block 15
	subi	sp, sp, 72	! block 15
	sw	ra, 0(sp)	! block 15
	lw	tmp, 0(t6)	! block 15
	jalr	ra, tmp, 0	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 72	! block 15
beq_cont.23656:
beq_cont.23654:
	bne	t0, zero, beq_else.23659
	jal	zero, beq_cont.23660
beq_else.23659:
	lw	t0, -16(sp)	! block 22
	flw	f1, 0(t0)	! block 22
	lw	t0, -4(sp)	! block 22
	flw	f0, 0(t0)	! block 22
	fless	t0, f1, f0	! block 22
	li	t1, 0	! block 22
	sw	t1, -68(sp)	! block 22
	bne	t0, zero, beq_else.23661
	jal	zero, beq_cont.23662
beq_else.23661:
	li	t0, 1	! block 24
	sw	t0, -72(sp)	! block 24
	lw	t0, -48(sp)	! block 24
	sw	t0, -76(sp)	! block 24
	lw	t0, -44(sp)	! block 24
	sw	t0, -80(sp)	! block 24
loop.17245:
	lw	t0, -72(sp)	! block 25
	slli	t1, t0, 2	! block 25
	lw	t0, -76(sp)	! block 25
	add	t0, t0, t1	! block 25
	lw	t1, 0(t0)	! block 25
	li	t0, -1	! block 25
	bne	t1, t0, beq_else.23663
	jal	zero, beq_cont.23664
beq_else.23663:
	slli	t1, t1, 2	! block 27
	lw	t0, -28(sp)	! block 27
	add	t0, t0, t1	! block 27
	lw	t1, 0(t0)	! block 27
	lw	t6, -20(sp)	! block 27
	lw	t0, -68(sp)	! block 27
	lw	t2, -80(sp)	! block 27
	subi	sp, sp, 88	! block 27
	sw	ra, 0(sp)	! block 27
	lw	tmp, 0(t6)	! block 27
	jalr	ra, tmp, 0	! block 27
	lw	ra, 0(sp)	! block 27
	addi	sp, sp, 88	! block 27
	lw	t0, -72(sp)	! block 27
	addi	t0, t0, 1	! block 27
	lw	t1, -76(sp)	! block 27
	lw	t2, -80(sp)	! block 27
	sw	t0, -72(sp)	! block 27
	sw	t1, -76(sp)	! block 27
	sw	t2, -80(sp)	! block 27
	beq zero, zero, 	loop.17245
beq_cont.23664:
beq_cont.23662:
beq_cont.23660:
beq_cont.23650:
	lw	t0, -36(sp)	! block 32
	addi	t0, t0, 1	! block 32
	lw	t1, -40(sp)	! block 32
	lw	t2, -44(sp)	! block 32
	sw	t0, -36(sp)	! block 32
	sw	t1, -40(sp)	! block 32
	sw	t2, -44(sp)	! block 32
	beq zero, zero, 	loop.17219
beq_cont.23648:
	lw	t0, -4(sp)	! block 34
	flw	f1, 0(t0)	! block 34
	la	tmp, l.16977
	flw	f0, 0(tmp)	! block 34
	fless	t0, f0, f1	! block 34
	bne	t0, zero, beq_else.23665
	li	t0, 0	! block 35
	ret
beq_else.23665:
	la	tmp, l.17267
	flw	f0, 0(tmp)	! block 36
	fless	t0, f1, f0	! block 36
	ret
get_nvector_second.2837:
	mv	t1, t0	! block 1
	lw	t0, 8(t6)	! block 1
	lw	t2, 4(t6)	! block 1
	flw	f1, 0(t2)	! block 1
	lw	t3, 20(t1)	! block 1
	flw	f0, 0(t3)	! block 1
	fsub	f4, f1, f0	! block 1
	flw	f1, 4(t2)	! block 1
	lw	t3, 20(t1)	! block 1
	flw	f0, 4(t3)	! block 1
	fsub	f3, f1, f0	! block 1
	flw	f1, 8(t2)	! block 1
	lw	t2, 20(t1)	! block 1
	flw	f0, 8(t2)	! block 1
	fsub	f6, f1, f0	! block 1
	lw	t2, 16(t1)	! block 1
	flw	f0, 0(t2)	! block 1
	fmul	f7, f0, f4	! block 1
	lw	t2, 16(t1)	! block 1
	flw	f0, 4(t2)	! block 1
	fmul	f5, f0, f3	! block 1
	lw	t2, 16(t1)	! block 1
	flw	f0, 8(t2)	! block 1
	fmul	f2, f0, f6	! block 1
	lw	t2, 12(t1)	! block 1
	bne	t2, zero, beq_else.23666
	fsw	f7, 0(t0)	! block 2
	fsw	f5, 4(t0)	! block 2
	fsw	f2, 8(t0)	! block 2
	jal	zero, beq_cont.23667
beq_else.23666:
	lw	t2, 36(t1)	! block 3
	flw	f0, 8(t2)	! block 3
	fmul	f1, f0, f3	! block 3
	lw	t2, 36(t1)	! block 3
	flw	f0, 4(t2)	! block 3
	fmul	f0, f0, f6	! block 3
	fadd	f0, f1, f0	! block 3
	fhalf	f0, f0	! block 3
	fadd	f0, f0, f7	! block 3
	fsw	f0, 0(t0)	! block 3
	lw	t2, 36(t1)	! block 3
	flw	f0, 8(t2)	! block 3
	fmul	f1, f0, f4	! block 3
	lw	t2, 36(t1)	! block 3
	flw	f0, 0(t2)	! block 3
	fmul	f0, f0, f6	! block 3
	fadd	f0, f1, f0	! block 3
	fhalf	f0, f0	! block 3
	fadd	f0, f0, f5	! block 3
	fsw	f0, 4(t0)	! block 3
	lw	t2, 36(t1)	! block 3
	flw	f0, 4(t2)	! block 3
	fmul	f1, f0, f4	! block 3
	lw	t2, 36(t1)	! block 3
	flw	f0, 0(t2)	! block 3
	fmul	f0, f0, f3	! block 3
	fadd	f0, f1, f0	! block 3
	fhalf	f0, f0	! block 3
	fadd	f0, f0, f2	! block 3
	fsw	f0, 8(t0)	! block 3
beq_cont.23667:
	lw	t2, 24(t1)	! block 4
	flw	f0, 0(t0)	! block 4
	fsqr	f1, f0	! block 4
	flw	f0, 4(t0)	! block 4
	fsqr	f0, f0	! block 4
	fadd	f1, f1, f0	! block 4
	flw	f0, 8(t0)	! block 4
	fsqr	f0, f0	! block 4
	fadd	f0, f1, f0	! block 4
	fsqrt	f0, f0	! block 4
	fiszero	t1, f0	! block 4
	bne	t1, zero, beq_else.23668
	bne	t2, zero, beq_else.23670
	la	tmp, l.16399
	flw	f1, 0(tmp)	! block 7
	finv	f0, f0	! block 7
	fmul	f1, f1, f0	! block 7
	jal	zero, beq_cont.23671
beq_else.23670:
	la	tmp, l.16593
	flw	f1, 0(tmp)	! block 8
	finv	f0, f0	! block 8
	fmul	f1, f1, f0	! block 8
beq_cont.23671:
	jal	zero, beq_cont.23669
beq_else.23668:
	la	tmp, l.16399
	flw	f1, 0(tmp)	! block 6
beq_cont.23669:
	flw	f0, 0(t0)	! block 10
	fmul	f0, f0, f1	! block 10
	fsw	f0, 0(t0)	! block 10
	flw	f0, 4(t0)	! block 10
	fmul	f0, f0, f1	! block 10
	fsw	f0, 4(t0)	! block 10
	flw	f0, 8(t0)	! block 10
	fmul	f0, f0, f1	! block 10
	fsw	f0, 8(t0)	! block 10
	ret
utexture.2842:
	sw	t0, -4(sp)	! block 1
	sw	t1, -8(sp)	! block 1
	flw	f5, 40(t6)	! block 1
	lw	t0, 36(t6)	! block 1
	sw	t0, -12(sp)	! block 1
	flw	f3, 32(t6)	! block 1
	flw	f2, 24(t6)	! block 1
	flw	f4, 16(t6)	! block 1
	flw	f6, 8(t6)	! block 1
	lw	t0, 4(t6)	! block 1
	sw	t0, -16(sp)	! block 1
	lw	t0, -4(sp)	! block 1
	lw	t1, 0(t0)	! block 1
	lw	t0, -4(sp)	! block 1
	lw	t0, 32(t0)	! block 1
	flw	f0, 0(t0)	! block 1
	lw	t0, -12(sp)	! block 1
	fsw	f0, 0(t0)	! block 1
	lw	t0, -4(sp)	! block 1
	lw	t0, 32(t0)	! block 1
	flw	f0, 4(t0)	! block 1
	lw	t0, -12(sp)	! block 1
	fsw	f0, 4(t0)	! block 1
	lw	t0, -4(sp)	! block 1
	lw	t0, 32(t0)	! block 1
	flw	f0, 8(t0)	! block 1
	lw	t0, -12(sp)	! block 1
	fsw	f0, 8(t0)	! block 1
	li	t0, 1	! block 1
	bne	t1, t0, beq_else.23672
	lw	t0, -8(sp)	! block 2
	flw	f0, 0(t0)	! block 2
	lw	t0, -4(sp)	! block 2
	lw	t0, 20(t0)	! block 2
	flw	f1, 0(t0)	! block 2
	fsub	f2, f0, f1	! block 2
	la	tmp, l.17364
	flw	f0, 0(tmp)	! block 2
	fmul	f0, f0, f2	! block 2
	floor	f0, f0	! block 2
	la	tmp, l.17365
	flw	f1, 0(tmp)	! block 2
	fmul	f0, f0, f1	! block 2
	fsub	f0, f2, f0	! block 2
	la	tmp, l.17338
	flw	f1, 0(tmp)	! block 2
	fless	t1, f0, f1	! block 2
	lw	t0, -8(sp)	! block 2
	flw	f0, 8(t0)	! block 2
	lw	t0, -4(sp)	! block 2
	lw	t0, 20(t0)	! block 2
	flw	f1, 8(t0)	! block 2
	fsub	f2, f0, f1	! block 2
	la	tmp, l.17364
	flw	f0, 0(tmp)	! block 2
	fmul	f0, f0, f2	! block 2
	floor	f0, f0	! block 2
	la	tmp, l.17365
	flw	f1, 0(tmp)	! block 2
	fmul	f0, f0, f1	! block 2
	fsub	f0, f2, f0	! block 2
	la	tmp, l.17338
	flw	f1, 0(tmp)	! block 2
	fless	t0, f0, f1	! block 2
	bne	t1, zero, beq_else.23673
	bne	t0, zero, beq_else.23675
	la	tmp, l.17330
	flw	f0, 0(tmp)	! block 6
	jal	zero, beq_cont.23676
beq_else.23675:
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 7
beq_cont.23676:
	jal	zero, beq_cont.23674
beq_else.23673:
	bne	t0, zero, beq_else.23677
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 9
	jal	zero, beq_cont.23678
beq_else.23677:
	la	tmp, l.17330
	flw	f0, 0(tmp)	! block 10
beq_cont.23678:
beq_cont.23674:
	lw	t0, -12(sp)	! block 12
	fsw	f0, 4(t0)	! block 12
	ret
beq_else.23672:
	li	t0, 2	! block 3
	bne	t1, t0, beq_else.23679
	lw	t0, -8(sp)	! block 13
	flw	f0, 4(t0)	! block 13
	la	tmp, l.17351
	flw	f1, 0(tmp)	! block 13
	fmul	f1, f0, f1	! block 13
	fmul	f0, f1, f6	! block 13
	floor	f0, f0	! block 13
	fmul	f0, f0, f5	! block 13
	fsub	f0, f1, f0	! block 13
	la	tmp, l.16434
	flw	f1, 0(tmp)	! block 13
	fless	t0, f1, f0	! block 13
	bne	t0, zero, beq_else.23680
	fadd	f0, f0, f5	! block 15
	jal	zero, beq_cont.23681
beq_else.23680:
beq_cont.23681:
	fless	t0, f0, f4	! block 17
	bne	t0, zero, beq_else.23682
	fsub	f0, f0, f4	! block 18
	fless	t0, f0, f2	! block 18
	bne	t0, zero, beq_else.23684
	fsub	f0, f4, f0	! block 20
	fless	t0, f0, f3	! block 20
	bne	t0, zero, beq_else.23686
	fsub	f0, f2, f0	! block 22
	fmul	f5, f0, f0	! block 22
	la	tmp, l.16399
	flw	f0, 0(tmp)	! block 22
	la	tmp, l.16403
	flw	f1, 0(tmp)	! block 22
	la	tmp, l.16404
	flw	f2, 0(tmp)	! block 22
	la	tmp, l.16405
	flw	f3, 0(tmp)	! block 22
	la	tmp, l.16406
	flw	f4, 0(tmp)	! block 22
	fmul	f4, f4, f5	! block 22
	fsub	f3, f3, f4	! block 22
	fmul	f3, f3, f5	! block 22
	fsub	f2, f2, f3	! block 22
	fmul	f2, f2, f5	! block 22
	fsub	f1, f1, f2	! block 22
	fmul	f1, f1, f5	! block 22
	fsub	f0, f0, f1	! block 22
	jal	zero, beq_cont.23687
beq_else.23686:
	fmul	f5, f0, f0	! block 23
	la	tmp, l.16399
	flw	f1, 0(tmp)	! block 23
	la	tmp, l.16400
	flw	f2, 0(tmp)	! block 23
	la	tmp, l.16401
	flw	f3, 0(tmp)	! block 23
	la	tmp, l.16402
	flw	f4, 0(tmp)	! block 23
	fmul	f4, f4, f5	! block 23
	fsub	f3, f3, f4	! block 23
	fmul	f3, f3, f5	! block 23
	fsub	f2, f2, f3	! block 23
	fmul	f2, f2, f5	! block 23
	fsub	f1, f1, f2	! block 23
	fmul	f0, f0, f1	! block 23
beq_cont.23687:
	jal	zero, beq_cont.23685
beq_else.23684:
	fless	t0, f0, f3	! block 21
	bne	t0, zero, beq_else.23688
	fsub	f0, f2, f0	! block 25
	fmul	f5, f0, f0	! block 25
	la	tmp, l.16399
	flw	f0, 0(tmp)	! block 25
	la	tmp, l.16403
	flw	f1, 0(tmp)	! block 25
	la	tmp, l.16404
	flw	f2, 0(tmp)	! block 25
	la	tmp, l.16405
	flw	f3, 0(tmp)	! block 25
	la	tmp, l.16406
	flw	f4, 0(tmp)	! block 25
	fmul	f4, f4, f5	! block 25
	fsub	f3, f3, f4	! block 25
	fmul	f3, f3, f5	! block 25
	fsub	f2, f2, f3	! block 25
	fmul	f2, f2, f5	! block 25
	fsub	f1, f1, f2	! block 25
	fmul	f1, f1, f5	! block 25
	fsub	f0, f0, f1	! block 25
	jal	zero, beq_cont.23689
beq_else.23688:
	fmul	f5, f0, f0	! block 26
	la	tmp, l.16399
	flw	f1, 0(tmp)	! block 26
	la	tmp, l.16400
	flw	f2, 0(tmp)	! block 26
	la	tmp, l.16401
	flw	f3, 0(tmp)	! block 26
	la	tmp, l.16402
	flw	f4, 0(tmp)	! block 26
	fmul	f4, f4, f5	! block 26
	fsub	f3, f3, f4	! block 26
	fmul	f3, f3, f5	! block 26
	fsub	f2, f2, f3	! block 26
	fmul	f2, f2, f5	! block 26
	fsub	f1, f1, f2	! block 26
	fmul	f0, f0, f1	! block 26
beq_cont.23689:
beq_cont.23685:
	fneg	f0, f0	! block 28
	jal	zero, beq_cont.23683
beq_else.23682:
	fless	t0, f0, f2	! block 19
	bne	t0, zero, beq_else.23690
	fsub	f0, f4, f0	! block 29
	fless	t0, f0, f3	! block 29
	bne	t0, zero, beq_else.23692
	fsub	f0, f2, f0	! block 31
	fmul	f5, f0, f0	! block 31
	la	tmp, l.16399
	flw	f0, 0(tmp)	! block 31
	la	tmp, l.16403
	flw	f1, 0(tmp)	! block 31
	la	tmp, l.16404
	flw	f2, 0(tmp)	! block 31
	la	tmp, l.16405
	flw	f3, 0(tmp)	! block 31
	la	tmp, l.16406
	flw	f4, 0(tmp)	! block 31
	fmul	f4, f4, f5	! block 31
	fsub	f3, f3, f4	! block 31
	fmul	f3, f3, f5	! block 31
	fsub	f2, f2, f3	! block 31
	fmul	f2, f2, f5	! block 31
	fsub	f1, f1, f2	! block 31
	fmul	f1, f1, f5	! block 31
	fsub	f0, f0, f1	! block 31
	jal	zero, beq_cont.23693
beq_else.23692:
	fmul	f5, f0, f0	! block 32
	la	tmp, l.16399
	flw	f1, 0(tmp)	! block 32
	la	tmp, l.16400
	flw	f2, 0(tmp)	! block 32
	la	tmp, l.16401
	flw	f3, 0(tmp)	! block 32
	la	tmp, l.16402
	flw	f4, 0(tmp)	! block 32
	fmul	f4, f4, f5	! block 32
	fsub	f3, f3, f4	! block 32
	fmul	f3, f3, f5	! block 32
	fsub	f2, f2, f3	! block 32
	fmul	f2, f2, f5	! block 32
	fsub	f1, f1, f2	! block 32
	fmul	f0, f0, f1	! block 32
beq_cont.23693:
	jal	zero, beq_cont.23691
beq_else.23690:
	fless	t0, f0, f3	! block 30
	bne	t0, zero, beq_else.23694
	fsub	f0, f2, f0	! block 34
	fmul	f5, f0, f0	! block 34
	la	tmp, l.16399
	flw	f0, 0(tmp)	! block 34
	la	tmp, l.16403
	flw	f1, 0(tmp)	! block 34
	la	tmp, l.16404
	flw	f2, 0(tmp)	! block 34
	la	tmp, l.16405
	flw	f3, 0(tmp)	! block 34
	la	tmp, l.16406
	flw	f4, 0(tmp)	! block 34
	fmul	f4, f4, f5	! block 34
	fsub	f3, f3, f4	! block 34
	fmul	f3, f3, f5	! block 34
	fsub	f2, f2, f3	! block 34
	fmul	f2, f2, f5	! block 34
	fsub	f1, f1, f2	! block 34
	fmul	f1, f1, f5	! block 34
	fsub	f0, f0, f1	! block 34
	jal	zero, beq_cont.23695
beq_else.23694:
	fmul	f5, f0, f0	! block 35
	la	tmp, l.16399
	flw	f1, 0(tmp)	! block 35
	la	tmp, l.16400
	flw	f2, 0(tmp)	! block 35
	la	tmp, l.16401
	flw	f3, 0(tmp)	! block 35
	la	tmp, l.16402
	flw	f4, 0(tmp)	! block 35
	fmul	f4, f4, f5	! block 35
	fsub	f3, f3, f4	! block 35
	fmul	f3, f3, f5	! block 35
	fsub	f2, f2, f3	! block 35
	fmul	f2, f2, f5	! block 35
	fsub	f1, f1, f2	! block 35
	fmul	f0, f1, f0	! block 35
beq_cont.23695:
beq_cont.23691:
beq_cont.23683:
	fsqr	f2, f0	! block 38
	la	tmp, l.17330
	flw	f0, 0(tmp)	! block 38
	fmul	f0, f0, f2	! block 38
	lw	t0, -12(sp)	! block 38
	fsw	f0, 0(t0)	! block 38
	la	tmp, l.17330
	flw	f0, 0(tmp)	! block 38
	la	tmp, l.16399
	flw	f1, 0(tmp)	! block 38
	fsub	f1, f1, f2	! block 38
	fmul	f0, f0, f1	! block 38
	lw	t0, -12(sp)	! block 38
	fsw	f0, 4(t0)	! block 38
	ret
beq_else.23679:
	li	t0, 3	! block 14
	bne	t1, t0, beq_else.23696
	lw	t0, -8(sp)	! block 39
	flw	f0, 0(t0)	! block 39
	lw	t0, -4(sp)	! block 39
	lw	t0, 20(t0)	! block 39
	flw	f1, 0(t0)	! block 39
	fsub	f7, f0, f1	! block 39
	lw	t0, -8(sp)	! block 39
	flw	f0, 8(t0)	! block 39
	lw	t0, -4(sp)	! block 39
	lw	t0, 20(t0)	! block 39
	flw	f1, 8(t0)	! block 39
	fsub	f1, f0, f1	! block 39
	fsqr	f0, f7	! block 39
	fsqr	f1, f1	! block 39
	fadd	f0, f0, f1	! block 39
	fsqrt	f1, f0	! block 39
	la	tmp, l.17338
	flw	f0, 0(tmp)	! block 39
	finv	f0, f0	! block 39
	fmul	f1, f1, f0	! block 39
	floor	f0, f1	! block 39
	fsub	f0, f1, f0	! block 39
	la	tmp, l.17319
	flw	f1, 0(tmp)	! block 39
	fmul	f1, f0, f1	! block 39
	fmul	f0, f6, f1	! block 39
	floor	f0, f0	! block 39
	fmul	f0, f0, f5	! block 39
	fsub	f0, f1, f0	! block 39
	la	tmp, l.16434
	flw	f1, 0(tmp)	! block 39
	fless	t0, f1, f0	! block 39
	bne	t0, zero, beq_else.23697
	fadd	f0, f0, f5	! block 41
	jal	zero, beq_cont.23698
beq_else.23697:
beq_cont.23698:
	fless	t0, f0, f4	! block 43
	bne	t0, zero, beq_else.23699
	fsub	f0, f0, f4	! block 44
	fless	t0, f0, f2	! block 44
	bne	t0, zero, beq_else.23701
	fsub	f0, f4, f0	! block 46
	fless	t0, f0, f3	! block 46
	bne	t0, zero, beq_else.23703
	fsub	f0, f2, f0	! block 48
	fmul	f5, f0, f0	! block 48
	la	tmp, l.16399
	flw	f1, 0(tmp)	! block 48
	la	tmp, l.16400
	flw	f2, 0(tmp)	! block 48
	la	tmp, l.16401
	flw	f3, 0(tmp)	! block 48
	la	tmp, l.16402
	flw	f4, 0(tmp)	! block 48
	fmul	f4, f4, f5	! block 48
	fsub	f3, f3, f4	! block 48
	fmul	f3, f3, f5	! block 48
	fsub	f2, f2, f3	! block 48
	fmul	f2, f2, f5	! block 48
	fsub	f1, f1, f2	! block 48
	fmul	f0, f0, f1	! block 48
	jal	zero, beq_cont.23704
beq_else.23703:
	fmul	f5, f0, f0	! block 49
	la	tmp, l.16399
	flw	f0, 0(tmp)	! block 49
	la	tmp, l.16403
	flw	f1, 0(tmp)	! block 49
	la	tmp, l.16404
	flw	f2, 0(tmp)	! block 49
	la	tmp, l.16405
	flw	f3, 0(tmp)	! block 49
	la	tmp, l.16406
	flw	f4, 0(tmp)	! block 49
	fmul	f4, f4, f5	! block 49
	fsub	f3, f3, f4	! block 49
	fmul	f3, f3, f5	! block 49
	fsub	f2, f2, f3	! block 49
	fmul	f2, f2, f5	! block 49
	fsub	f1, f1, f2	! block 49
	fmul	f1, f1, f5	! block 49
	fsub	f0, f0, f1	! block 49
beq_cont.23704:
	fneg	f0, f0	! block 50
	jal	zero, beq_cont.23702
beq_else.23701:
	fless	t0, f0, f3	! block 47
	bne	t0, zero, beq_else.23705
	fsub	f0, f2, f0	! block 51
	fmul	f5, f0, f0	! block 51
	la	tmp, l.16399
	flw	f1, 0(tmp)	! block 51
	la	tmp, l.16400
	flw	f2, 0(tmp)	! block 51
	la	tmp, l.16401
	flw	f3, 0(tmp)	! block 51
	la	tmp, l.16402
	flw	f4, 0(tmp)	! block 51
	fmul	f4, f4, f5	! block 51
	fsub	f3, f3, f4	! block 51
	fmul	f3, f3, f5	! block 51
	fsub	f2, f2, f3	! block 51
	fmul	f2, f2, f5	! block 51
	fsub	f1, f1, f2	! block 51
	fmul	f0, f0, f1	! block 51
	jal	zero, beq_cont.23706
beq_else.23705:
	fmul	f5, f0, f0	! block 52
	la	tmp, l.16399
	flw	f0, 0(tmp)	! block 52
	la	tmp, l.16403
	flw	f1, 0(tmp)	! block 52
	la	tmp, l.16404
	flw	f2, 0(tmp)	! block 52
	la	tmp, l.16405
	flw	f3, 0(tmp)	! block 52
	la	tmp, l.16406
	flw	f4, 0(tmp)	! block 52
	fmul	f4, f4, f5	! block 52
	fsub	f3, f3, f4	! block 52
	fmul	f3, f3, f5	! block 52
	fsub	f2, f2, f3	! block 52
	fmul	f2, f2, f5	! block 52
	fsub	f1, f1, f2	! block 52
	fmul	f1, f1, f5	! block 52
	fsub	f0, f0, f1	! block 52
beq_cont.23706:
beq_cont.23702:
	fneg	f0, f0	! block 54
	jal	zero, beq_cont.23700
beq_else.23699:
	fless	t0, f0, f2	! block 45
	bne	t0, zero, beq_else.23707
	fsub	f0, f4, f0	! block 55
	fless	t0, f0, f3	! block 55
	bne	t0, zero, beq_else.23709
	fsub	f0, f2, f0	! block 57
	fmul	f5, f0, f0	! block 57
	la	tmp, l.16399
	flw	f1, 0(tmp)	! block 57
	la	tmp, l.16400
	flw	f2, 0(tmp)	! block 57
	la	tmp, l.16401
	flw	f3, 0(tmp)	! block 57
	la	tmp, l.16402
	flw	f4, 0(tmp)	! block 57
	fmul	f4, f4, f5	! block 57
	fsub	f3, f3, f4	! block 57
	fmul	f3, f3, f5	! block 57
	fsub	f2, f2, f3	! block 57
	fmul	f2, f2, f5	! block 57
	fsub	f1, f1, f2	! block 57
	fmul	f0, f0, f1	! block 57
	jal	zero, beq_cont.23710
beq_else.23709:
	fmul	f5, f0, f0	! block 58
	la	tmp, l.16399
	flw	f0, 0(tmp)	! block 58
	la	tmp, l.16403
	flw	f1, 0(tmp)	! block 58
	la	tmp, l.16404
	flw	f2, 0(tmp)	! block 58
	la	tmp, l.16405
	flw	f3, 0(tmp)	! block 58
	la	tmp, l.16406
	flw	f4, 0(tmp)	! block 58
	fmul	f4, f4, f5	! block 58
	fsub	f3, f3, f4	! block 58
	fmul	f3, f3, f5	! block 58
	fsub	f2, f2, f3	! block 58
	fmul	f2, f2, f5	! block 58
	fsub	f1, f1, f2	! block 58
	fmul	f1, f1, f5	! block 58
	fsub	f0, f0, f1	! block 58
beq_cont.23710:
	fneg	f0, f0	! block 59
	jal	zero, beq_cont.23708
beq_else.23707:
	fless	t0, f0, f3	! block 56
	bne	t0, zero, beq_else.23711
	fsub	f0, f2, f0	! block 60
	fmul	f5, f0, f0	! block 60
	la	tmp, l.16399
	flw	f1, 0(tmp)	! block 60
	la	tmp, l.16400
	flw	f2, 0(tmp)	! block 60
	la	tmp, l.16401
	flw	f3, 0(tmp)	! block 60
	la	tmp, l.16402
	flw	f4, 0(tmp)	! block 60
	fmul	f4, f4, f5	! block 60
	fsub	f3, f3, f4	! block 60
	fmul	f3, f3, f5	! block 60
	fsub	f2, f2, f3	! block 60
	fmul	f2, f2, f5	! block 60
	fsub	f1, f1, f2	! block 60
	fmul	f0, f0, f1	! block 60
	jal	zero, beq_cont.23712
beq_else.23711:
	fmul	f5, f0, f0	! block 61
	la	tmp, l.16399
	flw	f0, 0(tmp)	! block 61
	la	tmp, l.16403
	flw	f1, 0(tmp)	! block 61
	la	tmp, l.16404
	flw	f2, 0(tmp)	! block 61
	la	tmp, l.16405
	flw	f3, 0(tmp)	! block 61
	la	tmp, l.16406
	flw	f4, 0(tmp)	! block 61
	fmul	f4, f4, f5	! block 61
	fsub	f3, f3, f4	! block 61
	fmul	f3, f3, f5	! block 61
	fsub	f2, f2, f3	! block 61
	fmul	f2, f2, f5	! block 61
	fsub	f1, f1, f2	! block 61
	fmul	f1, f1, f5	! block 61
	fsub	f0, f0, f1	! block 61
beq_cont.23712:
beq_cont.23708:
beq_cont.23700:
	fsqr	f1, f0	! block 64
	la	tmp, l.17330
	flw	f0, 0(tmp)	! block 64
	fmul	f0, f0, f1	! block 64
	lw	t0, -12(sp)	! block 64
	fsw	f0, 4(t0)	! block 64
	la	tmp, l.16399
	flw	f0, 0(tmp)	! block 64
	fsub	f0, f0, f1	! block 64
	la	tmp, l.17330
	flw	f1, 0(tmp)	! block 64
	fmul	f0, f0, f1	! block 64
	lw	t0, -12(sp)	! block 64
	fsw	f0, 8(t0)	! block 64
	ret
beq_else.23696:
	li	t0, 4	! block 40
	bne	t1, t0, beq_else.23713
	lw	t0, -8(sp)	! block 65
	flw	f0, 0(t0)	! block 65
	lw	t0, -4(sp)	! block 65
	lw	t0, 20(t0)	! block 65
	flw	f1, 0(t0)	! block 65
	fsub	f0, f0, f1	! block 65
	lw	t0, -4(sp)	! block 65
	lw	t0, 16(t0)	! block 65
	flw	f1, 0(t0)	! block 65
	fsqrt	f1, f1	! block 65
	fmul	f2, f0, f1	! block 65
	lw	t0, -8(sp)	! block 65
	flw	f0, 8(t0)	! block 65
	lw	t0, -4(sp)	! block 65
	lw	t0, 20(t0)	! block 65
	flw	f1, 8(t0)	! block 65
	fsub	f0, f0, f1	! block 65
	lw	t0, -4(sp)	! block 65
	lw	t0, 16(t0)	! block 65
	flw	f1, 8(t0)	! block 65
	fsqrt	f1, f1	! block 65
	fmul	f3, f0, f1	! block 65
	fsqr	f0, f2	! block 65
	fsqr	f1, f3	! block 65
	fadd	f0, f0, f1	! block 65
	fsw	f0, -20(sp)	! block 65
	fabs	f0, f2	! block 65
	la	tmp, l.17312
	flw	f1, 0(tmp)	! block 65
	fless	t0, f0, f1	! block 65
	bne	t0, zero, beq_else.23714
	finv	f0, f2	! block 67
	fmul	f0, f3, f0	! block 67
	fabs	f0, f0	! block 67
	la	tmp, l.16434
	flw	f1, 0(tmp)	! block 67
	fless	t0, f1, f0	! block 67
	bne	t0, zero, beq_else.23716
	fneg	f0, f0	! block 69
	lw	t6, -16(sp)	! block 69
	subi	sp, sp, 24	! block 69
	sw	ra, 0(sp)	! block 69
	lw	tmp, 0(t6)	! block 69
	jalr	ra, tmp, 0	! block 69
	lw	ra, 0(sp)	! block 69
	addi	sp, sp, 24	! block 69
	fneg	f0, f0	! block 69
	jal	zero, beq_cont.23717
beq_else.23716:
	lw	t6, -16(sp)	! block 70
	subi	sp, sp, 24	! block 70
	sw	ra, 0(sp)	! block 70
	lw	tmp, 0(t6)	! block 70
	jalr	ra, tmp, 0	! block 70
	lw	ra, 0(sp)	! block 70
	addi	sp, sp, 24	! block 70
beq_cont.23717:
	la	tmp, l.17318
	flw	f1, 0(tmp)	! block 71
	fmul	f0, f0, f1	! block 71
	la	tmp, l.17319
	flw	f1, 0(tmp)	! block 71
	finv	f1, f1	! block 71
	fmul	f1, f0, f1	! block 71
	jal	zero, beq_cont.23715
beq_else.23714:
	la	tmp, l.17313
	flw	f1, 0(tmp)	! block 68
beq_cont.23715:
	floor	f0, f1	! block 72
	fsub	f0, f1, f0	! block 72
	fsw	f0, -24(sp)	! block 72
	lw	t0, -8(sp)	! block 72
	flw	f0, 4(t0)	! block 72
	lw	t0, -4(sp)	! block 72
	lw	t0, 20(t0)	! block 72
	flw	f1, 4(t0)	! block 72
	fsub	f0, f0, f1	! block 72
	lw	t0, -4(sp)	! block 72
	lw	t0, 16(t0)	! block 72
	flw	f1, 4(t0)	! block 72
	fsqrt	f1, f1	! block 72
	fmul	f2, f0, f1	! block 72
	flw	f0, -20(sp)	! block 72
	fabs	f0, f0	! block 72
	la	tmp, l.17312
	flw	f1, 0(tmp)	! block 72
	fless	t0, f0, f1	! block 72
	bne	t0, zero, beq_else.23718
	flw	f0, -20(sp)	! block 73
	finv	f0, f0	! block 73
	fmul	f0, f2, f0	! block 73
	fabs	f0, f0	! block 73
	la	tmp, l.16434
	flw	f1, 0(tmp)	! block 73
	fless	t0, f1, f0	! block 73
	bne	t0, zero, beq_else.23720
	fneg	f0, f0	! block 75
	lw	t6, -16(sp)	! block 75
	subi	sp, sp, 32	! block 75
	sw	ra, 0(sp)	! block 75
	lw	tmp, 0(t6)	! block 75
	jalr	ra, tmp, 0	! block 75
	lw	ra, 0(sp)	! block 75
	addi	sp, sp, 32	! block 75
	fneg	f0, f0	! block 75
	jal	zero, beq_cont.23721
beq_else.23720:
	lw	t6, -16(sp)	! block 76
	subi	sp, sp, 32	! block 76
	sw	ra, 0(sp)	! block 76
	lw	tmp, 0(t6)	! block 76
	jalr	ra, tmp, 0	! block 76
	lw	ra, 0(sp)	! block 76
	addi	sp, sp, 32	! block 76
beq_cont.23721:
	la	tmp, l.17318
	flw	f1, 0(tmp)	! block 77
	fmul	f0, f0, f1	! block 77
	la	tmp, l.17319
	flw	f1, 0(tmp)	! block 77
	finv	f1, f1	! block 77
	fmul	f1, f0, f1	! block 77
	jal	zero, beq_cont.23719
beq_else.23718:
	la	tmp, l.17313
	flw	f1, 0(tmp)	! block 74
beq_cont.23719:
	floor	f0, f1	! block 78
	fsub	f3, f1, f0	! block 78
	la	tmp, l.17329
	flw	f0, 0(tmp)	! block 78
	la	tmp, l.16403
	flw	f1, 0(tmp)	! block 78
	flw	f2, -24(sp)	! block 78
	fsub	f1, f1, f2	! block 78
	fsqr	f1, f1	! block 78
	fsub	f0, f0, f1	! block 78
	la	tmp, l.16403
	flw	f1, 0(tmp)	! block 78
	fsub	f1, f1, f3	! block 78
	fsqr	f1, f1	! block 78
	fsub	f0, f0, f1	! block 78
	fisneg	t0, f0	! block 78
	bne	t0, zero, beq_else.23722
	jal	zero, beq_cont.23723
beq_else.23722:
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 80
beq_cont.23723:
	la	tmp, l.17330
	flw	f1, 0(tmp)	! block 81
	fmul	f0, f1, f0	! block 81
	la	tmp, l.17331
	flw	f1, 0(tmp)	! block 81
	finv	f1, f1	! block 81
	fmul	f0, f0, f1	! block 81
	lw	t0, -12(sp)	! block 81
	fsw	f0, 8(t0)	! block 81
	ret
beq_else.23713:
	ret
trace_reflections.2849:
	mv	t2, t0	! block 1
	lw	t0, 40(t6)	! block 1
	sw	t0, -4(sp)	! block 1
	lw	t0, 36(t6)	! block 1
	sw	t0, -8(sp)	! block 1
	lw	t0, 32(t6)	! block 1
	sw	t0, -12(sp)	! block 1
	lw	t0, 28(t6)	! block 1
	sw	t0, -16(sp)	! block 1
	lw	t0, 24(t6)	! block 1
	sw	t0, -20(sp)	! block 1
	lw	t0, 20(t6)	! block 1
	sw	t0, -24(sp)	! block 1
	lw	t0, 16(t6)	! block 1
	sw	t0, -28(sp)	! block 1
	lw	t0, 12(t6)	! block 1
	sw	t0, -32(sp)	! block 1
	lw	t0, 8(t6)	! block 1
	sw	t0, -36(sp)	! block 1
	lw	t0, 4(t6)	! block 1
	sw	t0, -40(sp)	! block 1
	sw	t2, -44(sp)	! block 1
	fsw	f0, -48(sp)	! block 1
	fsw	f1, -52(sp)	! block 1
	sw	t1, -56(sp)	! block 1
loop.17369:
	lw	t0, -44(sp)	! block 2
	blt	t0, zero, bge_else.23724
	lw	t0, -44(sp)	! block 3
	slli	t1, t0, 2	! block 3
	lw	t0, -24(sp)	! block 3
	add	t0, t0, t1	! block 3
	lw	t0, 0(t0)	! block 3
	sw	t0, -60(sp)	! block 3
	lw	t0, -60(sp)	! block 3
	lw	t0, 4(t0)	! block 3
	sw	t0, -64(sp)	! block 3
	la	tmp, l.17216
	flw	f0, 0(tmp)	! block 3
	lw	t0, -8(sp)	! block 3
	fsw	f0, 0(t0)	! block 3
	lw	t0, -28(sp)	! block 3
	lw	t1, 0(t0)	! block 3
	lw	t6, -4(sp)	! block 3
	mv	t0, zero	! block 3
	lw	t2, -64(sp)	! block 3
	subi	sp, sp, 72	! block 3
	sw	ra, 0(sp)	! block 3
	lw	tmp, 0(t6)	! block 3
	jalr	ra, tmp, 0	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 72	! block 3
	lw	t0, -8(sp)	! block 3
	flw	f1, 0(t0)	! block 3
	la	tmp, l.16977
	flw	f0, 0(tmp)	! block 3
	fless	t0, f0, f1	! block 3
	bne	t0, zero, beq_else.23725
	li	t1, 0	! block 5
	jal	zero, beq_cont.23726
beq_else.23725:
	la	tmp, l.17267
	flw	f0, 0(tmp)	! block 6
	fless	t1, f1, f0	! block 6
beq_cont.23726:
	li	t0, 0	! block 7
	bne	t1, zero, beq_else.23727
	jal	zero, beq_cont.23728
beq_else.23727:
	lw	t1, -40(sp)	! block 9
	lw	t1, 0(t1)	! block 9
	slli	t2, t1, 2	! block 9
	lw	t1, -36(sp)	! block 9
	lw	t1, 0(t1)	! block 9
	add	t2, t2, t1	! block 9
	lw	t1, -60(sp)	! block 9
	lw	t1, 0(t1)	! block 9
	bne	t2, t1, beq_else.23729
	lw	t1, -28(sp)	! block 10
	lw	t1, 0(t1)	! block 10
	lw	t6, -16(sp)	! block 10
	subi	sp, sp, 72	! block 10
	sw	ra, 0(sp)	! block 10
	lw	tmp, 0(t6)	! block 10
	jalr	ra, tmp, 0	! block 10
	lw	ra, 0(sp)	! block 10
	addi	sp, sp, 72	! block 10
	bne	t0, zero, beq_else.23731
	lw	t0, -64(sp)	! block 12
	lw	t1, 0(t0)	! block 12
	lw	t0, -32(sp)	! block 12
	flw	f0, 0(t0)	! block 12
	flw	f1, 0(t1)	! block 12
	fmul	f0, f0, f1	! block 12
	lw	t0, -32(sp)	! block 12
	flw	f1, 4(t0)	! block 12
	flw	f2, 4(t1)	! block 12
	fmul	f1, f1, f2	! block 12
	fadd	f0, f0, f1	! block 12
	lw	t0, -32(sp)	! block 12
	flw	f1, 8(t0)	! block 12
	flw	f2, 8(t1)	! block 12
	fmul	f1, f1, f2	! block 12
	fadd	f1, f0, f1	! block 12
	lw	t0, -60(sp)	! block 12
	flw	f4, 8(t0)	! block 12
	flw	f0, -48(sp)	! block 12
	fmul	f0, f0, f4	! block 12
	fmul	f3, f0, f1	! block 12
	lw	t0, -64(sp)	! block 12
	lw	t1, 0(t0)	! block 12
	lw	t0, -56(sp)	! block 12
	flw	f0, 0(t0)	! block 12
	flw	f1, 0(t1)	! block 12
	fmul	f0, f0, f1	! block 12
	lw	t0, -56(sp)	! block 12
	flw	f1, 4(t0)	! block 12
	flw	f2, 4(t1)	! block 12
	fmul	f1, f1, f2	! block 12
	fadd	f0, f0, f1	! block 12
	lw	t0, -56(sp)	! block 12
	flw	f1, 8(t0)	! block 12
	flw	f2, 8(t1)	! block 12
	fmul	f1, f1, f2	! block 12
	fadd	f0, f0, f1	! block 12
	fmul	f2, f0, f4	! block 12
	fispos	t0, f3	! block 12
	bne	t0, zero, beq_else.23733
	jal	zero, beq_cont.23734
beq_else.23733:
	lw	t0, -20(sp)	! block 15
	flw	f0, 0(t0)	! block 15
	lw	t0, -12(sp)	! block 15
	flw	f1, 0(t0)	! block 15
	fmul	f1, f1, f3	! block 15
	fadd	f0, f0, f1	! block 15
	lw	t0, -20(sp)	! block 15
	fsw	f0, 0(t0)	! block 15
	lw	t0, -20(sp)	! block 15
	flw	f0, 4(t0)	! block 15
	lw	t0, -12(sp)	! block 15
	flw	f1, 4(t0)	! block 15
	fmul	f1, f1, f3	! block 15
	fadd	f0, f0, f1	! block 15
	lw	t0, -20(sp)	! block 15
	fsw	f0, 4(t0)	! block 15
	lw	t0, -20(sp)	! block 15
	flw	f0, 8(t0)	! block 15
	lw	t0, -12(sp)	! block 15
	flw	f1, 8(t0)	! block 15
	fmul	f1, f1, f3	! block 15
	fadd	f0, f0, f1	! block 15
	lw	t0, -20(sp)	! block 15
	fsw	f0, 8(t0)	! block 15
beq_cont.23734:
	fispos	t0, f2	! block 16
	bne	t0, zero, beq_else.23735
	jal	zero, beq_cont.23736
beq_else.23735:
	fsqr	f0, f2	! block 18
	fsqr	f1, f0	! block 18
	flw	f0, -52(sp)	! block 18
	fmul	f1, f1, f0	! block 18
	lw	t0, -20(sp)	! block 18
	flw	f0, 0(t0)	! block 18
	fadd	f0, f0, f1	! block 18
	lw	t0, -20(sp)	! block 18
	fsw	f0, 0(t0)	! block 18
	lw	t0, -20(sp)	! block 18
	flw	f0, 4(t0)	! block 18
	fadd	f0, f0, f1	! block 18
	lw	t0, -20(sp)	! block 18
	fsw	f0, 4(t0)	! block 18
	lw	t0, -20(sp)	! block 18
	flw	f0, 8(t0)	! block 18
	fadd	f0, f0, f1	! block 18
	lw	t0, -20(sp)	! block 18
	fsw	f0, 8(t0)	! block 18
beq_cont.23736:
	jal	zero, beq_cont.23732
beq_else.23731:
beq_cont.23732:
	jal	zero, beq_cont.23730
beq_else.23729:
beq_cont.23730:
beq_cont.23728:
	lw	t0, -44(sp)	! block 22
	subi	t0, t0, 1	! block 22
	flw	f0, -48(sp)	! block 22
	flw	f1, -52(sp)	! block 22
	lw	t1, -56(sp)	! block 22
	sw	t0, -44(sp)	! block 22
	fsw	f0, -48(sp)	! block 22
	fsw	f1, -52(sp)	! block 22
	sw	t1, -56(sp)	! block 22
	beq zero, zero, 	loop.17369
bge_else.23724:
	ret
trace_ray.2854:
	mv	t3, t0	! block 1
	lw	t0, 84(t6)	! block 1
	sw	t0, -4(sp)	! block 1
	lw	t0, 80(t6)	! block 1
	sw	t0, -8(sp)	! block 1
	lw	t0, 76(t6)	! block 1
	sw	t0, -12(sp)	! block 1
	lw	t0, 72(t6)	! block 1
	sw	t0, -16(sp)	! block 1
	lw	t0, 68(t6)	! block 1
	sw	t0, -20(sp)	! block 1
	lw	t0, 64(t6)	! block 1
	sw	t0, -24(sp)	! block 1
	lw	t0, 60(t6)	! block 1
	sw	t0, -28(sp)	! block 1
	lw	t0, 56(t6)	! block 1
	sw	t0, -32(sp)	! block 1
	lw	t0, 52(t6)	! block 1
	sw	t0, -36(sp)	! block 1
	lw	t0, 48(t6)	! block 1
	sw	t0, -40(sp)	! block 1
	lw	t0, 44(t6)	! block 1
	sw	t0, -44(sp)	! block 1
	lw	t0, 40(t6)	! block 1
	sw	t0, -48(sp)	! block 1
	lw	t0, 36(t6)	! block 1
	sw	t0, -52(sp)	! block 1
	lw	t0, 32(t6)	! block 1
	sw	t0, -56(sp)	! block 1
	lw	t0, 28(t6)	! block 1
	sw	t0, -60(sp)	! block 1
	lw	t0, 24(t6)	! block 1
	sw	t0, -64(sp)	! block 1
	lw	t0, 20(t6)	! block 1
	sw	t0, -68(sp)	! block 1
	lw	t0, 16(t6)	! block 1
	sw	t0, -72(sp)	! block 1
	lw	t0, 12(t6)	! block 1
	sw	t0, -76(sp)	! block 1
	lw	t0, 8(t6)	! block 1
	sw	t0, -80(sp)	! block 1
	lw	t0, 4(t6)	! block 1
	sw	t0, -84(sp)	! block 1
	sw	t3, -88(sp)	! block 1
	fsw	f0, -92(sp)	! block 1
	sw	t1, -96(sp)	! block 1
	sw	t2, -100(sp)	! block 1
	fsw	f1, -104(sp)	! block 1
loop.17413:
	li	t1, 4	! block 2
	lw	t0, -88(sp)	! block 2
	blt	t1, t0, bge_else.23737
	lw	t0, -100(sp)	! block 3
	lw	t0, 8(t0)	! block 3
	sw	t0, -108(sp)	! block 3
	la	tmp, l.17216
	flw	f0, 0(tmp)	! block 3
	lw	t0, -16(sp)	! block 3
	fsw	f0, 0(t0)	! block 3
	lw	t0, -44(sp)	! block 3
	lw	t1, 0(t0)	! block 3
	lw	t6, -12(sp)	! block 3
	mv	t0, zero	! block 3
	lw	t2, -96(sp)	! block 3
	subi	sp, sp, 112	! block 3
	sw	ra, 0(sp)	! block 3
	lw	tmp, 0(t6)	! block 3
	jalr	ra, tmp, 0	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 112	! block 3
	lw	t0, -16(sp)	! block 3
	flw	f1, 0(t0)	! block 3
	la	tmp, l.16977
	flw	f0, 0(tmp)	! block 3
	fless	t0, f0, f1	! block 3
	bne	t0, zero, beq_else.23738
	li	t0, 0	! block 5
	jal	zero, beq_cont.23739
beq_else.23738:
	la	tmp, l.17267
	flw	f0, 0(tmp)	! block 6
	fless	t0, f1, f0	! block 6
beq_cont.23739:
	bne	t0, zero, beq_else.23740
	li	t1, -1	! block 8
	lw	t0, -88(sp)	! block 8
	slli	t2, t0, 2	! block 8
	lw	t0, -108(sp)	! block 8
	add	t0, t0, t2	! block 8
	sw	t1, 0(t0)	! block 8
	lw	t0, -88(sp)	! block 8
	bne	t0, zero, beq_else.23741
	ret
beq_else.23741:
	lw	t0, -96(sp)	! block 11
	flw	f0, 0(t0)	! block 11
	lw	t0, -64(sp)	! block 11
	flw	f1, 0(t0)	! block 11
	fmul	f0, f0, f1	! block 11
	lw	t0, -96(sp)	! block 11
	flw	f1, 4(t0)	! block 11
	lw	t0, -64(sp)	! block 11
	flw	f2, 4(t0)	! block 11
	fmul	f1, f1, f2	! block 11
	fadd	f0, f0, f1	! block 11
	lw	t0, -96(sp)	! block 11
	flw	f1, 8(t0)	! block 11
	lw	t0, -64(sp)	! block 11
	flw	f2, 8(t0)	! block 11
	fmul	f1, f1, f2	! block 11
	fadd	f0, f0, f1	! block 11
	fneg	f1, f0	! block 11
	fispos	t0, f1	! block 11
	bne	t0, zero, beq_else.23742
	ret
beq_else.23742:
	fsqr	f0, f1	! block 13
	fmul	f1, f0, f1	! block 13
	flw	f0, -92(sp)	! block 13
	fmul	f0, f1, f0	! block 13
	lw	t0, -84(sp)	! block 13
	flw	f1, 0(t0)	! block 13
	fmul	f1, f0, f1	! block 13
	lw	t0, -40(sp)	! block 13
	flw	f0, 0(t0)	! block 13
	fadd	f0, f0, f1	! block 13
	lw	t0, -40(sp)	! block 13
	fsw	f0, 0(t0)	! block 13
	lw	t0, -40(sp)	! block 13
	flw	f0, 4(t0)	! block 13
	fadd	f0, f0, f1	! block 13
	lw	t0, -40(sp)	! block 13
	fsw	f0, 4(t0)	! block 13
	lw	t0, -40(sp)	! block 13
	flw	f0, 8(t0)	! block 13
	fadd	f0, f0, f1	! block 13
	lw	t0, -40(sp)	! block 13
	fsw	f0, 8(t0)	! block 13
	ret
beq_else.23740:
	lw	t0, -76(sp)	! block 9
	lw	t0, 0(t0)	! block 9
	sw	t0, -112(sp)	! block 9
	lw	t0, -112(sp)	! block 9
	slli	t1, t0, 2	! block 9
	lw	t0, -48(sp)	! block 9
	add	t0, t0, t1	! block 9
	lw	t0, 0(t0)	! block 9
	sw	t0, -116(sp)	! block 9
	lw	t0, -116(sp)	! block 9
	lw	t0, 8(t0)	! block 9
	sw	t0, -120(sp)	! block 9
	lw	t0, -116(sp)	! block 9
	lw	t0, 28(t0)	! block 9
	flw	f1, 0(t0)	! block 9
	flw	f0, -92(sp)	! block 9
	fmul	f0, f1, f0	! block 9
	fsw	f0, -124(sp)	! block 9
	lw	t0, -116(sp)	! block 9
	lw	t1, 4(t0)	! block 9
	li	t0, 1	! block 9
	bne	t1, t0, beq_else.23743
	lw	t0, -68(sp)	! block 14
	lw	t1, 0(t0)	! block 14
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 14
	lw	t0, -52(sp)	! block 14
	fsw	f0, 0(t0)	! block 14
	lw	t0, -52(sp)	! block 14
	fsw	f0, 4(t0)	! block 14
	lw	t0, -52(sp)	! block 14
	fsw	f0, 8(t0)	! block 14
	subi	t1, t1, 1	! block 14
	slli	t2, t1, 2	! block 14
	lw	t0, -96(sp)	! block 14
	add	t0, t0, t2	! block 14
	flw	f0, 0(t0)	! block 14
	fiszero	t0, f0	! block 14
	bne	t0, zero, beq_else.23745
	fispos	t0, f0	! block 16
	bne	t0, zero, beq_else.23747
	la	tmp, l.16593
	flw	f0, 0(tmp)	! block 18
	jal	zero, beq_cont.23748
beq_else.23747:
	la	tmp, l.16399
	flw	f0, 0(tmp)	! block 19
beq_cont.23748:
	jal	zero, beq_cont.23746
beq_else.23745:
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 17
beq_cont.23746:
	fneg	f0, f0	! block 21
	slli	t1, t1, 2	! block 21
	lw	t0, -52(sp)	! block 21
	add	t0, t0, t1	! block 21
	fsw	f0, 0(t0)	! block 21
	jal	zero, beq_cont.23744
beq_else.23743:
	li	t0, 2	! block 15
	bne	t1, t0, beq_else.23749
	lw	t0, -116(sp)	! block 22
	lw	t0, 16(t0)	! block 22
	flw	f0, 0(t0)	! block 22
	fneg	f0, f0	! block 22
	lw	t0, -52(sp)	! block 22
	fsw	f0, 0(t0)	! block 22
	lw	t0, -116(sp)	! block 22
	lw	t0, 16(t0)	! block 22
	flw	f0, 4(t0)	! block 22
	fneg	f0, f0	! block 22
	lw	t0, -52(sp)	! block 22
	fsw	f0, 4(t0)	! block 22
	lw	t0, -116(sp)	! block 22
	lw	t0, 16(t0)	! block 22
	flw	f0, 8(t0)	! block 22
	fneg	f0, f0	! block 22
	lw	t0, -52(sp)	! block 22
	fsw	f0, 8(t0)	! block 22
	jal	zero, beq_cont.23750
beq_else.23749:
	lw	t6, -80(sp)	! block 23
	lw	t0, -116(sp)	! block 23
	subi	sp, sp, 128	! block 23
	sw	ra, 0(sp)	! block 23
	lw	tmp, 0(t6)	! block 23
	jalr	ra, tmp, 0	! block 23
	lw	ra, 0(sp)	! block 23
	addi	sp, sp, 128	! block 23
beq_cont.23750:
beq_cont.23744:
	lw	t0, -72(sp)	! block 25
	flw	f0, 0(t0)	! block 25
	lw	t0, -28(sp)	! block 25
	fsw	f0, 0(t0)	! block 25
	lw	t0, -72(sp)	! block 25
	flw	f0, 4(t0)	! block 25
	lw	t0, -28(sp)	! block 25
	fsw	f0, 4(t0)	! block 25
	lw	t0, -72(sp)	! block 25
	flw	f0, 8(t0)	! block 25
	lw	t0, -28(sp)	! block 25
	fsw	f0, 8(t0)	! block 25
	lw	t6, -4(sp)	! block 25
	lw	t0, -116(sp)	! block 25
	lw	t1, -72(sp)	! block 25
	subi	sp, sp, 128	! block 25
	sw	ra, 0(sp)	! block 25
	lw	tmp, 0(t6)	! block 25
	jalr	ra, tmp, 0	! block 25
	lw	ra, 0(sp)	! block 25
	addi	sp, sp, 128	! block 25
	lw	t0, -112(sp)	! block 25
	slli	t1, t0, 2	! block 25
	lw	t0, -68(sp)	! block 25
	lw	t0, 0(t0)	! block 25
	add	t1, t1, t0	! block 25
	lw	t0, -88(sp)	! block 25
	slli	t2, t0, 2	! block 25
	lw	t0, -108(sp)	! block 25
	add	t0, t0, t2	! block 25
	sw	t1, 0(t0)	! block 25
	lw	t0, -100(sp)	! block 25
	lw	t1, 4(t0)	! block 25
	lw	t0, -88(sp)	! block 25
	slli	t0, t0, 2	! block 25
	add	t0, t1, t0	! block 25
	lw	t1, 0(t0)	! block 25
	lw	t0, -72(sp)	! block 25
	flw	f0, 0(t0)	! block 25
	fsw	f0, 0(t1)	! block 25
	lw	t0, -72(sp)	! block 25
	flw	f0, 4(t0)	! block 25
	fsw	f0, 4(t1)	! block 25
	lw	t0, -72(sp)	! block 25
	flw	f0, 8(t0)	! block 25
	fsw	f0, 8(t1)	! block 25
	lw	t0, -100(sp)	! block 25
	lw	t1, 12(t0)	! block 25
	lw	t0, -116(sp)	! block 25
	lw	t0, 28(t0)	! block 25
	flw	f0, 0(t0)	! block 25
	la	tmp, l.16403
	flw	f1, 0(tmp)	! block 25
	fless	t0, f0, f1	! block 25
	li	t2, 0	! block 25
	bne	t0, zero, beq_else.23751
	li	t2, 1	! block 26
	lw	t0, -88(sp)	! block 26
	slli	t0, t0, 2	! block 26
	add	t0, t1, t0	! block 26
	sw	t2, 0(t0)	! block 26
	lw	t0, -100(sp)	! block 26
	lw	t2, 16(t0)	! block 26
	lw	t0, -88(sp)	! block 26
	slli	t0, t0, 2	! block 26
	add	t0, t2, t0	! block 26
	lw	t1, 0(t0)	! block 26
	lw	t0, -20(sp)	! block 26
	flw	f0, 0(t0)	! block 26
	fsw	f0, 0(t1)	! block 26
	lw	t0, -20(sp)	! block 26
	flw	f0, 4(t0)	! block 26
	fsw	f0, 4(t1)	! block 26
	lw	t0, -20(sp)	! block 26
	flw	f0, 8(t0)	! block 26
	fsw	f0, 8(t1)	! block 26
	lw	t0, -88(sp)	! block 26
	slli	t0, t0, 2	! block 26
	add	t0, t2, t0	! block 26
	lw	t0, 0(t0)	! block 26
	la	tmp, l.17464
	flw	f1, 0(tmp)	! block 26
	flw	f0, -124(sp)	! block 26
	fmul	f1, f1, f0	! block 26
	flw	f0, 0(t0)	! block 26
	fmul	f0, f0, f1	! block 26
	fsw	f0, 0(t0)	! block 26
	flw	f0, 4(t0)	! block 26
	fmul	f0, f0, f1	! block 26
	fsw	f0, 4(t0)	! block 26
	flw	f0, 8(t0)	! block 26
	fmul	f0, f0, f1	! block 26
	fsw	f0, 8(t0)	! block 26
	lw	t0, -100(sp)	! block 26
	lw	t1, 28(t0)	! block 26
	lw	t0, -88(sp)	! block 26
	slli	t0, t0, 2	! block 26
	add	t0, t1, t0	! block 26
	lw	t1, 0(t0)	! block 26
	lw	t0, -52(sp)	! block 26
	flw	f0, 0(t0)	! block 26
	fsw	f0, 0(t1)	! block 26
	lw	t0, -52(sp)	! block 26
	flw	f0, 4(t0)	! block 26
	fsw	f0, 4(t1)	! block 26
	lw	t0, -52(sp)	! block 26
	flw	f0, 8(t0)	! block 26
	fsw	f0, 8(t1)	! block 26
	jal	zero, beq_cont.23752
beq_else.23751:
	lw	t0, -88(sp)	! block 27
	slli	t0, t0, 2	! block 27
	add	t0, t1, t0	! block 27
	sw	t2, 0(t0)	! block 27
beq_cont.23752:
	la	tmp, l.17478
	flw	f5, 0(tmp)	! block 28
	lw	t0, -96(sp)	! block 28
	flw	f1, 0(t0)	! block 28
	lw	t0, -52(sp)	! block 28
	flw	f0, 0(t0)	! block 28
	fmul	f2, f1, f0	! block 28
	lw	t0, -96(sp)	! block 28
	flw	f3, 4(t0)	! block 28
	lw	t0, -52(sp)	! block 28
	flw	f4, 4(t0)	! block 28
	fmul	f3, f3, f4	! block 28
	fadd	f2, f2, f3	! block 28
	lw	t0, -96(sp)	! block 28
	flw	f3, 8(t0)	! block 28
	lw	t0, -52(sp)	! block 28
	flw	f4, 8(t0)	! block 28
	fmul	f3, f3, f4	! block 28
	fadd	f2, f2, f3	! block 28
	fmul	f2, f5, f2	! block 28
	fmul	f0, f0, f2	! block 28
	fadd	f0, f0, f1	! block 28
	lw	t0, -96(sp)	! block 28
	fsw	f0, 0(t0)	! block 28
	lw	t0, -96(sp)	! block 28
	flw	f0, 4(t0)	! block 28
	lw	t0, -52(sp)	! block 28
	flw	f1, 4(t0)	! block 28
	fmul	f1, f1, f2	! block 28
	fadd	f0, f0, f1	! block 28
	lw	t0, -96(sp)	! block 28
	fsw	f0, 4(t0)	! block 28
	lw	t0, -96(sp)	! block 28
	flw	f0, 8(t0)	! block 28
	lw	t0, -52(sp)	! block 28
	flw	f1, 8(t0)	! block 28
	fmul	f1, f1, f2	! block 28
	fadd	f0, f0, f1	! block 28
	lw	t0, -96(sp)	! block 28
	fsw	f0, 8(t0)	! block 28
	lw	t0, -116(sp)	! block 28
	lw	t0, 28(t0)	! block 28
	flw	f1, 4(t0)	! block 28
	flw	f0, -92(sp)	! block 28
	fmul	f0, f1, f0	! block 28
	fsw	f0, -128(sp)	! block 28
	lw	t0, -44(sp)	! block 28
	lw	t1, 0(t0)	! block 28
	lw	t6, -32(sp)	! block 28
	mv	t0, zero	! block 28
	subi	sp, sp, 136	! block 28
	sw	ra, 0(sp)	! block 28
	lw	tmp, 0(t6)	! block 28
	jalr	ra, tmp, 0	! block 28
	lw	ra, 0(sp)	! block 28
	addi	sp, sp, 136	! block 28
	bne	t0, zero, beq_else.23753
	lw	t0, -52(sp)	! block 29
	flw	f0, 0(t0)	! block 29
	lw	t0, -64(sp)	! block 29
	flw	f1, 0(t0)	! block 29
	fmul	f0, f0, f1	! block 29
	lw	t0, -52(sp)	! block 29
	flw	f1, 4(t0)	! block 29
	lw	t0, -64(sp)	! block 29
	flw	f2, 4(t0)	! block 29
	fmul	f1, f1, f2	! block 29
	fadd	f0, f0, f1	! block 29
	lw	t0, -52(sp)	! block 29
	flw	f1, 8(t0)	! block 29
	lw	t0, -64(sp)	! block 29
	flw	f2, 8(t0)	! block 29
	fmul	f1, f1, f2	! block 29
	fadd	f0, f0, f1	! block 29
	fneg	f1, f0	! block 29
	flw	f0, -124(sp)	! block 29
	fmul	f3, f1, f0	! block 29
	lw	t0, -96(sp)	! block 29
	flw	f0, 0(t0)	! block 29
	lw	t0, -64(sp)	! block 29
	flw	f1, 0(t0)	! block 29
	fmul	f0, f0, f1	! block 29
	lw	t0, -96(sp)	! block 29
	flw	f1, 4(t0)	! block 29
	lw	t0, -64(sp)	! block 29
	flw	f2, 4(t0)	! block 29
	fmul	f1, f1, f2	! block 29
	fadd	f0, f0, f1	! block 29
	lw	t0, -96(sp)	! block 29
	flw	f1, 8(t0)	! block 29
	lw	t0, -64(sp)	! block 29
	flw	f2, 8(t0)	! block 29
	fmul	f1, f1, f2	! block 29
	fadd	f0, f0, f1	! block 29
	fneg	f2, f0	! block 29
	fispos	t0, f3	! block 29
	bne	t0, zero, beq_else.23755
	jal	zero, beq_cont.23756
beq_else.23755:
	lw	t0, -40(sp)	! block 32
	flw	f0, 0(t0)	! block 32
	lw	t0, -20(sp)	! block 32
	flw	f1, 0(t0)	! block 32
	fmul	f1, f1, f3	! block 32
	fadd	f0, f0, f1	! block 32
	lw	t0, -40(sp)	! block 32
	fsw	f0, 0(t0)	! block 32
	lw	t0, -40(sp)	! block 32
	flw	f0, 4(t0)	! block 32
	lw	t0, -20(sp)	! block 32
	flw	f1, 4(t0)	! block 32
	fmul	f1, f1, f3	! block 32
	fadd	f0, f0, f1	! block 32
	lw	t0, -40(sp)	! block 32
	fsw	f0, 4(t0)	! block 32
	lw	t0, -40(sp)	! block 32
	flw	f0, 8(t0)	! block 32
	lw	t0, -20(sp)	! block 32
	flw	f1, 8(t0)	! block 32
	fmul	f1, f1, f3	! block 32
	fadd	f0, f0, f1	! block 32
	lw	t0, -40(sp)	! block 32
	fsw	f0, 8(t0)	! block 32
beq_cont.23756:
	fispos	t0, f2	! block 33
	bne	t0, zero, beq_else.23757
	jal	zero, beq_cont.23758
beq_else.23757:
	fsqr	f0, f2	! block 35
	fsqr	f1, f0	! block 35
	flw	f0, -128(sp)	! block 35
	fmul	f1, f1, f0	! block 35
	lw	t0, -40(sp)	! block 35
	flw	f0, 0(t0)	! block 35
	fadd	f0, f0, f1	! block 35
	lw	t0, -40(sp)	! block 35
	fsw	f0, 0(t0)	! block 35
	lw	t0, -40(sp)	! block 35
	flw	f0, 4(t0)	! block 35
	fadd	f0, f0, f1	! block 35
	lw	t0, -40(sp)	! block 35
	fsw	f0, 4(t0)	! block 35
	lw	t0, -40(sp)	! block 35
	flw	f0, 8(t0)	! block 35
	fadd	f0, f0, f1	! block 35
	lw	t0, -40(sp)	! block 35
	fsw	f0, 8(t0)	! block 35
beq_cont.23758:
	jal	zero, beq_cont.23754
beq_else.23753:
beq_cont.23754:
	lw	t0, -72(sp)	! block 37
	flw	f0, 0(t0)	! block 37
	lw	t0, -24(sp)	! block 37
	fsw	f0, 0(t0)	! block 37
	lw	t0, -72(sp)	! block 37
	flw	f0, 4(t0)	! block 37
	lw	t0, -24(sp)	! block 37
	fsw	f0, 4(t0)	! block 37
	lw	t0, -72(sp)	! block 37
	flw	f0, 8(t0)	! block 37
	lw	t0, -24(sp)	! block 37
	fsw	f0, 8(t0)	! block 37
	lw	t0, -60(sp)	! block 37
	lw	t0, 0(t0)	! block 37
	subi	t1, t0, 1	! block 37
	lw	t6, -36(sp)	! block 37
	lw	t0, -72(sp)	! block 37
	subi	sp, sp, 136	! block 37
	sw	ra, 0(sp)	! block 37
	lw	tmp, 0(t6)	! block 37
	jalr	ra, tmp, 0	! block 37
	lw	ra, 0(sp)	! block 37
	addi	sp, sp, 136	! block 37
	lw	t0, -56(sp)	! block 37
	lw	t0, 0(t0)	! block 37
	subi	t0, t0, 1	! block 37
	lw	t6, -8(sp)	! block 37
	lw	t1, -96(sp)	! block 37
	flw	f0, -124(sp)	! block 37
	flw	f1, -128(sp)	! block 37
	subi	sp, sp, 136	! block 37
	sw	ra, 0(sp)	! block 37
	lw	tmp, 0(t6)	! block 37
	jalr	ra, tmp, 0	! block 37
	lw	ra, 0(sp)	! block 37
	addi	sp, sp, 136	! block 37
	la	tmp, l.17537
	flw	f1, 0(tmp)	! block 37
	flw	f0, -92(sp)	! block 37
	fless	t0, f1, f0	! block 37
	bne	t0, zero, beq_else.23759
	ret
beq_else.23759:
	li	t1, 4	! block 39
	lw	t0, -88(sp)	! block 39
	blt	t0, t1, bge_else.23760
	jal	zero, bge_cont.23761
bge_else.23760:
	lw	t0, -88(sp)	! block 41
	addi	t0, t0, 1	! block 41
	li	t1, -1	! block 41
	slli	t2, t0, 2	! block 41
	lw	t0, -108(sp)	! block 41
	add	t0, t0, t2	! block 41
	sw	t1, 0(t0)	! block 41
bge_cont.23761:
	li	t1, 2	! block 42
	lw	t0, -120(sp)	! block 42
	bne	t0, t1, beq_else.23762
	la	tmp, l.16399
	flw	f0, 0(tmp)	! block 43
	lw	t0, -116(sp)	! block 43
	lw	t0, 28(t0)	! block 43
	flw	f1, 0(t0)	! block 43
	fsub	f1, f0, f1	! block 43
	flw	f0, -92(sp)	! block 43
	fmul	f1, f1, f0	! block 43
	lw	t0, -88(sp)	! block 43
	addi	t0, t0, 1	! block 43
	lw	t1, -16(sp)	! block 43
	flw	f2, 0(t1)	! block 43
	flw	f0, -104(sp)	! block 43
	fadd	f0, f2, f0	! block 43
	lw	t1, -96(sp)	! block 43
	lw	t2, -100(sp)	! block 43
	sw	t0, -88(sp)	! block 43
	fsw	f1, -92(sp)	! block 43
	sw	t1, -96(sp)	! block 43
	sw	t2, -100(sp)	! block 43
	fsw	f0, -104(sp)	! block 43
	beq zero, zero, 	loop.17413
beq_else.23762:
	ret
bge_else.23737:
	ret
trace_diffuse_ray.2860:
	mv	t1, t6	! block 1
	sw	t0, -4(sp)	! block 1
	fsw	f0, -8(sp)	! block 1
	lw	t0, 56(t1)	! block 1
	sw	t0, -12(sp)	! block 1
	lw	t6, 52(t1)	! block 1
	lw	t0, 48(t1)	! block 1
	sw	t0, -16(sp)	! block 1
	lw	t0, 44(t1)	! block 1
	sw	t0, -20(sp)	! block 1
	lw	t0, 40(t1)	! block 1
	sw	t0, -24(sp)	! block 1
	lw	t0, 36(t1)	! block 1
	sw	t0, -28(sp)	! block 1
	lw	t0, 32(t1)	! block 1
	sw	t0, -32(sp)	! block 1
	lw	t0, 28(t1)	! block 1
	sw	t0, -36(sp)	! block 1
	lw	t0, 24(t1)	! block 1
	sw	t0, -40(sp)	! block 1
	lw	t0, 20(t1)	! block 1
	sw	t0, -44(sp)	! block 1
	lw	t0, 16(t1)	! block 1
	sw	t0, -48(sp)	! block 1
	lw	t0, 12(t1)	! block 1
	sw	t0, -52(sp)	! block 1
	lw	t0, 8(t1)	! block 1
	sw	t0, -56(sp)	! block 1
	lw	t0, 4(t1)	! block 1
	sw	t0, -60(sp)	! block 1
	la	tmp, l.17216
	flw	f0, 0(tmp)	! block 1
	lw	t0, -16(sp)	! block 1
	fsw	f0, 0(t0)	! block 1
	lw	t0, -28(sp)	! block 1
	lw	t1, 0(t0)	! block 1
	mv	t0, zero	! block 1
	lw	t2, -4(sp)	! block 1
	subi	sp, sp, 64	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 64	! block 1
	lw	t0, -16(sp)	! block 1
	flw	f1, 0(t0)	! block 1
	la	tmp, l.16977
	flw	f0, 0(tmp)	! block 1
	fless	t0, f0, f1	! block 1
	bne	t0, zero, beq_else.23763
	li	t0, 0	! block 2
	jal	zero, beq_cont.23764
beq_else.23763:
	la	tmp, l.17267
	flw	f0, 0(tmp)	! block 3
	fless	t0, f1, f0	! block 3
beq_cont.23764:
	bne	t0, zero, beq_else.23765
	ret
beq_else.23765:
	lw	t0, -52(sp)	! block 6
	lw	t0, 0(t0)	! block 6
	slli	t1, t0, 2	! block 6
	lw	t0, -32(sp)	! block 6
	add	t0, t0, t1	! block 6
	lw	t0, 0(t0)	! block 6
	sw	t0, -64(sp)	! block 6
	lw	t0, -4(sp)	! block 6
	lw	t1, 0(t0)	! block 6
	lw	t0, -64(sp)	! block 6
	lw	t2, 4(t0)	! block 6
	li	t0, 1	! block 6
	bne	t2, t0, beq_else.23766
	lw	t0, -44(sp)	! block 7
	lw	t2, 0(t0)	! block 7
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 7
	lw	t0, -36(sp)	! block 7
	fsw	f0, 0(t0)	! block 7
	lw	t0, -36(sp)	! block 7
	fsw	f0, 4(t0)	! block 7
	lw	t0, -36(sp)	! block 7
	fsw	f0, 8(t0)	! block 7
	subi	t2, t2, 1	! block 7
	slli	t0, t2, 2	! block 7
	add	t0, t1, t0	! block 7
	flw	f0, 0(t0)	! block 7
	fiszero	t0, f0	! block 7
	bne	t0, zero, beq_else.23768
	fispos	t0, f0	! block 9
	bne	t0, zero, beq_else.23770
	la	tmp, l.16593
	flw	f0, 0(tmp)	! block 11
	jal	zero, beq_cont.23771
beq_else.23770:
	la	tmp, l.16399
	flw	f0, 0(tmp)	! block 12
beq_cont.23771:
	jal	zero, beq_cont.23769
beq_else.23768:
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 10
beq_cont.23769:
	fneg	f0, f0	! block 14
	slli	t1, t2, 2	! block 14
	lw	t0, -36(sp)	! block 14
	add	t0, t0, t1	! block 14
	fsw	f0, 0(t0)	! block 14
	jal	zero, beq_cont.23767
beq_else.23766:
	li	t0, 2	! block 8
	bne	t2, t0, beq_else.23772
	lw	t0, -64(sp)	! block 15
	lw	t0, 16(t0)	! block 15
	flw	f0, 0(t0)	! block 15
	fneg	f0, f0	! block 15
	lw	t0, -36(sp)	! block 15
	fsw	f0, 0(t0)	! block 15
	lw	t0, -64(sp)	! block 15
	lw	t0, 16(t0)	! block 15
	flw	f0, 4(t0)	! block 15
	fneg	f0, f0	! block 15
	lw	t0, -36(sp)	! block 15
	fsw	f0, 4(t0)	! block 15
	lw	t0, -64(sp)	! block 15
	lw	t0, 16(t0)	! block 15
	flw	f0, 8(t0)	! block 15
	fneg	f0, f0	! block 15
	lw	t0, -36(sp)	! block 15
	fsw	f0, 8(t0)	! block 15
	jal	zero, beq_cont.23773
beq_else.23772:
	lw	t6, -56(sp)	! block 16
	lw	t0, -64(sp)	! block 16
	subi	sp, sp, 72	! block 16
	sw	ra, 0(sp)	! block 16
	lw	tmp, 0(t6)	! block 16
	jalr	ra, tmp, 0	! block 16
	lw	ra, 0(sp)	! block 16
	addi	sp, sp, 72	! block 16
beq_cont.23773:
beq_cont.23767:
	lw	t6, -12(sp)	! block 18
	lw	t0, -64(sp)	! block 18
	lw	t1, -48(sp)	! block 18
	subi	sp, sp, 72	! block 18
	sw	ra, 0(sp)	! block 18
	lw	tmp, 0(t6)	! block 18
	jalr	ra, tmp, 0	! block 18
	lw	ra, 0(sp)	! block 18
	addi	sp, sp, 72	! block 18
	lw	t0, -28(sp)	! block 18
	lw	t1, 0(t0)	! block 18
	lw	t6, -24(sp)	! block 18
	mv	t0, zero	! block 18
	subi	sp, sp, 72	! block 18
	sw	ra, 0(sp)	! block 18
	lw	tmp, 0(t6)	! block 18
	jalr	ra, tmp, 0	! block 18
	lw	ra, 0(sp)	! block 18
	addi	sp, sp, 72	! block 18
	bne	t0, zero, beq_else.23774
	lw	t0, -36(sp)	! block 19
	flw	f0, 0(t0)	! block 19
	lw	t0, -40(sp)	! block 19
	flw	f1, 0(t0)	! block 19
	fmul	f0, f0, f1	! block 19
	lw	t0, -36(sp)	! block 19
	flw	f1, 4(t0)	! block 19
	lw	t0, -40(sp)	! block 19
	flw	f2, 4(t0)	! block 19
	fmul	f1, f1, f2	! block 19
	fadd	f0, f0, f1	! block 19
	lw	t0, -36(sp)	! block 19
	flw	f1, 8(t0)	! block 19
	lw	t0, -40(sp)	! block 19
	flw	f2, 8(t0)	! block 19
	fmul	f1, f1, f2	! block 19
	fadd	f0, f0, f1	! block 19
	fneg	f0, f0	! block 19
	fispos	t0, f0	! block 19
	bne	t0, zero, beq_else.23775
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 21
	jal	zero, beq_cont.23776
beq_else.23775:
beq_cont.23776:
	flw	f1, -8(sp)	! block 23
	fmul	f0, f0, f1	! block 23
	lw	t0, -64(sp)	! block 23
	lw	t0, 28(t0)	! block 23
	flw	f1, 0(t0)	! block 23
	fmul	f2, f0, f1	! block 23
	lw	t0, -60(sp)	! block 23
	flw	f0, 0(t0)	! block 23
	lw	t0, -20(sp)	! block 23
	flw	f1, 0(t0)	! block 23
	fmul	f1, f1, f2	! block 23
	fadd	f0, f0, f1	! block 23
	lw	t0, -60(sp)	! block 23
	fsw	f0, 0(t0)	! block 23
	lw	t0, -60(sp)	! block 23
	flw	f0, 4(t0)	! block 23
	lw	t0, -20(sp)	! block 23
	flw	f1, 4(t0)	! block 23
	fmul	f1, f1, f2	! block 23
	fadd	f0, f0, f1	! block 23
	lw	t0, -60(sp)	! block 23
	fsw	f0, 4(t0)	! block 23
	lw	t0, -60(sp)	! block 23
	flw	f0, 8(t0)	! block 23
	lw	t0, -20(sp)	! block 23
	flw	f1, 8(t0)	! block 23
	fmul	f1, f1, f2	! block 23
	fadd	f0, f0, f1	! block 23
	lw	t0, -60(sp)	! block 23
	fsw	f0, 8(t0)	! block 23
	ret
beq_else.23774:
	ret
iter_trace_diffuse_rays.2863:
	mv	t5, t0	! block 1
	mv	t4, t1	! block 1
	mv	t1, t2	! block 1
	lw	t0, 52(t6)	! block 1
	sw	t0, -4(sp)	! block 1
	lw	t0, 48(t6)	! block 1
	sw	t0, -8(sp)	! block 1
	lw	t0, 44(t6)	! block 1
	sw	t0, -12(sp)	! block 1
	lw	t0, 40(t6)	! block 1
	sw	t0, -16(sp)	! block 1
	lw	t0, 36(t6)	! block 1
	sw	t0, -20(sp)	! block 1
	lw	t0, 32(t6)	! block 1
	sw	t0, -24(sp)	! block 1
	lw	t0, 28(t6)	! block 1
	sw	t0, -28(sp)	! block 1
	lw	t0, 24(t6)	! block 1
	sw	t0, -32(sp)	! block 1
	lw	t0, 20(t6)	! block 1
	sw	t0, -36(sp)	! block 1
	lw	t0, 16(t6)	! block 1
	sw	t0, -40(sp)	! block 1
	lw	t0, 12(t6)	! block 1
	sw	t0, -44(sp)	! block 1
	lw	t0, 8(t6)	! block 1
	sw	t0, -48(sp)	! block 1
	lw	t0, 4(t6)	! block 1
	sw	t0, -52(sp)	! block 1
	sw	t5, -56(sp)	! block 1
	sw	t4, -60(sp)	! block 1
	sw	t1, -64(sp)	! block 1
	sw	t3, -68(sp)	! block 1
loop.17602:
	lw	t0, -68(sp)	! block 2
	blt	t0, zero, bge_else.23777
	lw	t0, -68(sp)	! block 3
	slli	t1, t0, 2	! block 3
	lw	t0, -56(sp)	! block 3
	add	t0, t0, t1	! block 3
	lw	t0, 0(t0)	! block 3
	lw	t1, 0(t0)	! block 3
	flw	f0, 0(t1)	! block 3
	lw	t0, -60(sp)	! block 3
	flw	f1, 0(t0)	! block 3
	fmul	f0, f0, f1	! block 3
	flw	f1, 4(t1)	! block 3
	lw	t0, -60(sp)	! block 3
	flw	f2, 4(t0)	! block 3
	fmul	f1, f1, f2	! block 3
	fadd	f0, f0, f1	! block 3
	flw	f1, 8(t1)	! block 3
	lw	t0, -60(sp)	! block 3
	flw	f2, 8(t0)	! block 3
	fmul	f1, f1, f2	! block 3
	fadd	f1, f0, f1	! block 3
	fisneg	t0, f1	! block 3
	bne	t0, zero, beq_else.23778
	lw	t0, -68(sp)	! block 5
	slli	t1, t0, 2	! block 5
	lw	t0, -56(sp)	! block 5
	add	t0, t0, t1	! block 5
	lw	t0, 0(t0)	! block 5
	sw	t0, -72(sp)	! block 5
	la	tmp, l.17651
	flw	f0, 0(tmp)	! block 5
	finv	f0, f0	! block 5
	fmul	f0, f1, f0	! block 5
	fsw	f0, -76(sp)	! block 5
	lw	t6, -32(sp)	! block 5
	lw	t0, -72(sp)	! block 5
	subi	sp, sp, 80	! block 5
	sw	ra, 0(sp)	! block 5
	lw	tmp, 0(t6)	! block 5
	jalr	ra, tmp, 0	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 80	! block 5
	bne	t0, zero, beq_else.23780
	jal	zero, beq_cont.23781
beq_else.23780:
	lw	t0, -44(sp)	! block 8
	lw	t0, 0(t0)	! block 8
	slli	t1, t0, 2	! block 8
	lw	t0, -20(sp)	! block 8
	add	t0, t0, t1	! block 8
	lw	t0, 0(t0)	! block 8
	sw	t0, -80(sp)	! block 8
	lw	t0, -72(sp)	! block 8
	lw	t1, 0(t0)	! block 8
	lw	t0, -80(sp)	! block 8
	lw	t2, 4(t0)	! block 8
	li	t0, 1	! block 8
	bne	t2, t0, beq_else.23782
	lw	t0, -36(sp)	! block 9
	lw	t2, 0(t0)	! block 9
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 9
	lw	t0, -24(sp)	! block 9
	fsw	f0, 0(t0)	! block 9
	lw	t0, -24(sp)	! block 9
	fsw	f0, 4(t0)	! block 9
	lw	t0, -24(sp)	! block 9
	fsw	f0, 8(t0)	! block 9
	subi	t2, t2, 1	! block 9
	slli	t0, t2, 2	! block 9
	add	t0, t1, t0	! block 9
	flw	f0, 0(t0)	! block 9
	fiszero	t0, f0	! block 9
	bne	t0, zero, beq_else.23784
	fispos	t0, f0	! block 11
	bne	t0, zero, beq_else.23786
	la	tmp, l.16593
	flw	f0, 0(tmp)	! block 13
	jal	zero, beq_cont.23787
beq_else.23786:
	la	tmp, l.16399
	flw	f0, 0(tmp)	! block 14
beq_cont.23787:
	jal	zero, beq_cont.23785
beq_else.23784:
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 12
beq_cont.23785:
	fneg	f0, f0	! block 16
	slli	t1, t2, 2	! block 16
	lw	t0, -24(sp)	! block 16
	add	t0, t0, t1	! block 16
	fsw	f0, 0(t0)	! block 16
	jal	zero, beq_cont.23783
beq_else.23782:
	li	t0, 2	! block 10
	bne	t2, t0, beq_else.23788
	lw	t0, -80(sp)	! block 17
	lw	t0, 16(t0)	! block 17
	flw	f0, 0(t0)	! block 17
	fneg	f0, f0	! block 17
	lw	t0, -24(sp)	! block 17
	fsw	f0, 0(t0)	! block 17
	lw	t0, -80(sp)	! block 17
	lw	t0, 16(t0)	! block 17
	flw	f0, 4(t0)	! block 17
	fneg	f0, f0	! block 17
	lw	t0, -24(sp)	! block 17
	fsw	f0, 4(t0)	! block 17
	lw	t0, -80(sp)	! block 17
	lw	t0, 16(t0)	! block 17
	flw	f0, 8(t0)	! block 17
	fneg	f0, f0	! block 17
	lw	t0, -24(sp)	! block 17
	fsw	f0, 8(t0)	! block 17
	jal	zero, beq_cont.23789
beq_else.23788:
	lw	t6, -48(sp)	! block 18
	lw	t0, -80(sp)	! block 18
	subi	sp, sp, 88	! block 18
	sw	ra, 0(sp)	! block 18
	lw	tmp, 0(t6)	! block 18
	jalr	ra, tmp, 0	! block 18
	lw	ra, 0(sp)	! block 18
	addi	sp, sp, 88	! block 18
beq_cont.23789:
beq_cont.23783:
	lw	t6, -4(sp)	! block 20
	lw	t0, -80(sp)	! block 20
	lw	t1, -40(sp)	! block 20
	subi	sp, sp, 88	! block 20
	sw	ra, 0(sp)	! block 20
	lw	tmp, 0(t6)	! block 20
	jalr	ra, tmp, 0	! block 20
	lw	ra, 0(sp)	! block 20
	addi	sp, sp, 88	! block 20
	lw	t0, -16(sp)	! block 20
	lw	t1, 0(t0)	! block 20
	lw	t6, -12(sp)	! block 20
	mv	t0, zero	! block 20
	subi	sp, sp, 88	! block 20
	sw	ra, 0(sp)	! block 20
	lw	tmp, 0(t6)	! block 20
	jalr	ra, tmp, 0	! block 20
	lw	ra, 0(sp)	! block 20
	addi	sp, sp, 88	! block 20
	bne	t0, zero, beq_else.23790
	lw	t0, -24(sp)	! block 21
	flw	f0, 0(t0)	! block 21
	lw	t0, -28(sp)	! block 21
	flw	f1, 0(t0)	! block 21
	fmul	f0, f0, f1	! block 21
	lw	t0, -24(sp)	! block 21
	flw	f1, 4(t0)	! block 21
	lw	t0, -28(sp)	! block 21
	flw	f2, 4(t0)	! block 21
	fmul	f1, f1, f2	! block 21
	fadd	f0, f0, f1	! block 21
	lw	t0, -24(sp)	! block 21
	flw	f1, 8(t0)	! block 21
	lw	t0, -28(sp)	! block 21
	flw	f2, 8(t0)	! block 21
	fmul	f1, f1, f2	! block 21
	fadd	f0, f0, f1	! block 21
	fneg	f0, f0	! block 21
	fispos	t0, f0	! block 21
	bne	t0, zero, beq_else.23792
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 23
	jal	zero, beq_cont.23793
beq_else.23792:
beq_cont.23793:
	flw	f1, -76(sp)	! block 25
	fmul	f0, f1, f0	! block 25
	lw	t0, -80(sp)	! block 25
	lw	t0, 28(t0)	! block 25
	flw	f1, 0(t0)	! block 25
	fmul	f2, f0, f1	! block 25
	lw	t0, -52(sp)	! block 25
	flw	f0, 0(t0)	! block 25
	lw	t0, -8(sp)	! block 25
	flw	f1, 0(t0)	! block 25
	fmul	f1, f1, f2	! block 25
	fadd	f0, f0, f1	! block 25
	lw	t0, -52(sp)	! block 25
	fsw	f0, 0(t0)	! block 25
	lw	t0, -52(sp)	! block 25
	flw	f0, 4(t0)	! block 25
	lw	t0, -8(sp)	! block 25
	flw	f1, 4(t0)	! block 25
	fmul	f1, f1, f2	! block 25
	fadd	f0, f0, f1	! block 25
	lw	t0, -52(sp)	! block 25
	fsw	f0, 4(t0)	! block 25
	lw	t0, -52(sp)	! block 25
	flw	f0, 8(t0)	! block 25
	lw	t0, -8(sp)	! block 25
	flw	f1, 8(t0)	! block 25
	fmul	f1, f1, f2	! block 25
	fadd	f0, f0, f1	! block 25
	lw	t0, -52(sp)	! block 25
	fsw	f0, 8(t0)	! block 25
	jal	zero, beq_cont.23791
beq_else.23790:
beq_cont.23791:
beq_cont.23781:
	jal	zero, beq_cont.23779
beq_else.23778:
	lw	t0, -68(sp)	! block 6
	addi	t0, t0, 1	! block 6
	slli	t1, t0, 2	! block 6
	lw	t0, -56(sp)	! block 6
	add	t0, t0, t1	! block 6
	lw	t0, 0(t0)	! block 6
	sw	t0, -84(sp)	! block 6
	la	tmp, l.17611
	flw	f0, 0(tmp)	! block 6
	finv	f0, f0	! block 6
	fmul	f0, f1, f0	! block 6
	fsw	f0, -88(sp)	! block 6
	lw	t6, -32(sp)	! block 6
	lw	t0, -84(sp)	! block 6
	subi	sp, sp, 96	! block 6
	sw	ra, 0(sp)	! block 6
	lw	tmp, 0(t6)	! block 6
	jalr	ra, tmp, 0	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 96	! block 6
	bne	t0, zero, beq_else.23794
	jal	zero, beq_cont.23795
beq_else.23794:
	lw	t0, -44(sp)	! block 29
	lw	t0, 0(t0)	! block 29
	slli	t1, t0, 2	! block 29
	lw	t0, -20(sp)	! block 29
	add	t0, t0, t1	! block 29
	lw	t0, 0(t0)	! block 29
	sw	t0, -92(sp)	! block 29
	lw	t0, -84(sp)	! block 29
	lw	t1, 0(t0)	! block 29
	lw	t0, -92(sp)	! block 29
	lw	t2, 4(t0)	! block 29
	li	t0, 1	! block 29
	bne	t2, t0, beq_else.23796
	lw	t0, -36(sp)	! block 30
	lw	t2, 0(t0)	! block 30
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 30
	lw	t0, -24(sp)	! block 30
	fsw	f0, 0(t0)	! block 30
	lw	t0, -24(sp)	! block 30
	fsw	f0, 4(t0)	! block 30
	lw	t0, -24(sp)	! block 30
	fsw	f0, 8(t0)	! block 30
	subi	t2, t2, 1	! block 30
	slli	t0, t2, 2	! block 30
	add	t0, t1, t0	! block 30
	flw	f0, 0(t0)	! block 30
	fiszero	t0, f0	! block 30
	bne	t0, zero, beq_else.23798
	fispos	t0, f0	! block 32
	bne	t0, zero, beq_else.23800
	la	tmp, l.16593
	flw	f0, 0(tmp)	! block 34
	jal	zero, beq_cont.23801
beq_else.23800:
	la	tmp, l.16399
	flw	f0, 0(tmp)	! block 35
beq_cont.23801:
	jal	zero, beq_cont.23799
beq_else.23798:
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 33
beq_cont.23799:
	fneg	f0, f0	! block 37
	slli	t1, t2, 2	! block 37
	lw	t0, -24(sp)	! block 37
	add	t0, t0, t1	! block 37
	fsw	f0, 0(t0)	! block 37
	jal	zero, beq_cont.23797
beq_else.23796:
	li	t0, 2	! block 31
	bne	t2, t0, beq_else.23802
	lw	t0, -92(sp)	! block 38
	lw	t0, 16(t0)	! block 38
	flw	f0, 0(t0)	! block 38
	fneg	f0, f0	! block 38
	lw	t0, -24(sp)	! block 38
	fsw	f0, 0(t0)	! block 38
	lw	t0, -92(sp)	! block 38
	lw	t0, 16(t0)	! block 38
	flw	f0, 4(t0)	! block 38
	fneg	f0, f0	! block 38
	lw	t0, -24(sp)	! block 38
	fsw	f0, 4(t0)	! block 38
	lw	t0, -92(sp)	! block 38
	lw	t0, 16(t0)	! block 38
	flw	f0, 8(t0)	! block 38
	fneg	f0, f0	! block 38
	lw	t0, -24(sp)	! block 38
	fsw	f0, 8(t0)	! block 38
	jal	zero, beq_cont.23803
beq_else.23802:
	lw	t6, -48(sp)	! block 39
	lw	t0, -92(sp)	! block 39
	subi	sp, sp, 96	! block 39
	sw	ra, 0(sp)	! block 39
	lw	tmp, 0(t6)	! block 39
	jalr	ra, tmp, 0	! block 39
	lw	ra, 0(sp)	! block 39
	addi	sp, sp, 96	! block 39
beq_cont.23803:
beq_cont.23797:
	lw	t6, -4(sp)	! block 41
	lw	t0, -92(sp)	! block 41
	lw	t1, -40(sp)	! block 41
	subi	sp, sp, 96	! block 41
	sw	ra, 0(sp)	! block 41
	lw	tmp, 0(t6)	! block 41
	jalr	ra, tmp, 0	! block 41
	lw	ra, 0(sp)	! block 41
	addi	sp, sp, 96	! block 41
	lw	t0, -16(sp)	! block 41
	lw	t1, 0(t0)	! block 41
	lw	t6, -12(sp)	! block 41
	mv	t0, zero	! block 41
	subi	sp, sp, 96	! block 41
	sw	ra, 0(sp)	! block 41
	lw	tmp, 0(t6)	! block 41
	jalr	ra, tmp, 0	! block 41
	lw	ra, 0(sp)	! block 41
	addi	sp, sp, 96	! block 41
	bne	t0, zero, beq_else.23804
	lw	t0, -24(sp)	! block 42
	flw	f0, 0(t0)	! block 42
	lw	t0, -28(sp)	! block 42
	flw	f1, 0(t0)	! block 42
	fmul	f0, f0, f1	! block 42
	lw	t0, -24(sp)	! block 42
	flw	f1, 4(t0)	! block 42
	lw	t0, -28(sp)	! block 42
	flw	f2, 4(t0)	! block 42
	fmul	f1, f1, f2	! block 42
	fadd	f0, f0, f1	! block 42
	lw	t0, -24(sp)	! block 42
	flw	f1, 8(t0)	! block 42
	lw	t0, -28(sp)	! block 42
	flw	f2, 8(t0)	! block 42
	fmul	f1, f1, f2	! block 42
	fadd	f0, f0, f1	! block 42
	fneg	f0, f0	! block 42
	fispos	t0, f0	! block 42
	bne	t0, zero, beq_else.23806
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 44
	jal	zero, beq_cont.23807
beq_else.23806:
beq_cont.23807:
	flw	f1, -88(sp)	! block 46
	fmul	f0, f1, f0	! block 46
	lw	t0, -92(sp)	! block 46
	lw	t0, 28(t0)	! block 46
	flw	f1, 0(t0)	! block 46
	fmul	f2, f0, f1	! block 46
	lw	t0, -52(sp)	! block 46
	flw	f0, 0(t0)	! block 46
	lw	t0, -8(sp)	! block 46
	flw	f1, 0(t0)	! block 46
	fmul	f1, f1, f2	! block 46
	fadd	f0, f0, f1	! block 46
	lw	t0, -52(sp)	! block 46
	fsw	f0, 0(t0)	! block 46
	lw	t0, -52(sp)	! block 46
	flw	f0, 4(t0)	! block 46
	lw	t0, -8(sp)	! block 46
	flw	f1, 4(t0)	! block 46
	fmul	f1, f1, f2	! block 46
	fadd	f0, f0, f1	! block 46
	lw	t0, -52(sp)	! block 46
	fsw	f0, 4(t0)	! block 46
	lw	t0, -52(sp)	! block 46
	flw	f0, 8(t0)	! block 46
	lw	t0, -8(sp)	! block 46
	flw	f1, 8(t0)	! block 46
	fmul	f1, f1, f2	! block 46
	fadd	f0, f0, f1	! block 46
	lw	t0, -52(sp)	! block 46
	fsw	f0, 8(t0)	! block 46
	jal	zero, beq_cont.23805
beq_else.23804:
beq_cont.23805:
beq_cont.23795:
beq_cont.23779:
	lw	t0, -68(sp)	! block 49
	subi	t2, t0, 2	! block 49
	lw	t3, -56(sp)	! block 49
	lw	t0, -60(sp)	! block 49
	lw	t1, -64(sp)	! block 49
	sw	t3, -56(sp)	! block 49
	sw	t0, -60(sp)	! block 49
	sw	t1, -64(sp)	! block 49
	sw	t2, -68(sp)	! block 49
	beq zero, zero, 	loop.17602
bge_else.23777:
	ret
trace_diffuse_ray_80percent.2872:
	sw	t0, -4(sp)	! block 1
	sw	t1, -8(sp)	! block 1
	sw	t2, -12(sp)	! block 1
	lw	t0, 20(t6)	! block 1
	sw	t0, -16(sp)	! block 1
	lw	t0, 16(t6)	! block 1
	sw	t0, -20(sp)	! block 1
	lw	t0, 12(t6)	! block 1
	sw	t0, -24(sp)	! block 1
	lw	t0, 8(t6)	! block 1
	sw	t0, -28(sp)	! block 1
	lw	t0, 4(t6)	! block 1
	sw	t0, -32(sp)	! block 1
	lw	t0, -4(sp)	! block 1
	bne	t0, zero, beq_else.23808
	jal	zero, beq_cont.23809
beq_else.23808:
	lw	t0, -32(sp)	! block 3
	lw	t0, 0(t0)	! block 3
	sw	t0, -36(sp)	! block 3
	lw	t0, -12(sp)	! block 3
	flw	f0, 0(t0)	! block 3
	lw	t0, -16(sp)	! block 3
	fsw	f0, 0(t0)	! block 3
	lw	t0, -12(sp)	! block 3
	flw	f0, 4(t0)	! block 3
	lw	t0, -16(sp)	! block 3
	fsw	f0, 4(t0)	! block 3
	lw	t0, -12(sp)	! block 3
	flw	f0, 8(t0)	! block 3
	lw	t0, -16(sp)	! block 3
	fsw	f0, 8(t0)	! block 3
	lw	t0, -24(sp)	! block 3
	lw	t0, 0(t0)	! block 3
	subi	t1, t0, 1	! block 3
	lw	t6, -20(sp)	! block 3
	lw	t0, -12(sp)	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	lw	tmp, 0(t6)	! block 3
	jalr	ra, tmp, 0	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
	li	t3, 118	! block 3
	lw	t6, -28(sp)	! block 3
	lw	t0, -36(sp)	! block 3
	lw	t1, -8(sp)	! block 3
	lw	t2, -12(sp)	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	lw	tmp, 0(t6)	! block 3
	jalr	ra, tmp, 0	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
beq_cont.23809:
	li	t1, 1	! block 4
	lw	t0, -4(sp)	! block 4
	bne	t0, t1, beq_else.23810
	jal	zero, beq_cont.23811
beq_else.23810:
	lw	t0, -32(sp)	! block 6
	lw	t0, 4(t0)	! block 6
	sw	t0, -40(sp)	! block 6
	lw	t0, -12(sp)	! block 6
	flw	f0, 0(t0)	! block 6
	lw	t0, -16(sp)	! block 6
	fsw	f0, 0(t0)	! block 6
	lw	t0, -12(sp)	! block 6
	flw	f0, 4(t0)	! block 6
	lw	t0, -16(sp)	! block 6
	fsw	f0, 4(t0)	! block 6
	lw	t0, -12(sp)	! block 6
	flw	f0, 8(t0)	! block 6
	lw	t0, -16(sp)	! block 6
	fsw	f0, 8(t0)	! block 6
	lw	t0, -24(sp)	! block 6
	lw	t0, 0(t0)	! block 6
	subi	t1, t0, 1	! block 6
	lw	t6, -20(sp)	! block 6
	lw	t0, -12(sp)	! block 6
	subi	sp, sp, 48	! block 6
	sw	ra, 0(sp)	! block 6
	lw	tmp, 0(t6)	! block 6
	jalr	ra, tmp, 0	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 48	! block 6
	li	t3, 118	! block 6
	lw	t6, -28(sp)	! block 6
	lw	t0, -40(sp)	! block 6
	lw	t1, -8(sp)	! block 6
	lw	t2, -12(sp)	! block 6
	subi	sp, sp, 48	! block 6
	sw	ra, 0(sp)	! block 6
	lw	tmp, 0(t6)	! block 6
	jalr	ra, tmp, 0	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 48	! block 6
beq_cont.23811:
	li	t1, 2	! block 7
	lw	t0, -4(sp)	! block 7
	bne	t0, t1, beq_else.23812
	jal	zero, beq_cont.23813
beq_else.23812:
	lw	t0, -32(sp)	! block 9
	lw	t0, 8(t0)	! block 9
	sw	t0, -44(sp)	! block 9
	lw	t0, -12(sp)	! block 9
	flw	f0, 0(t0)	! block 9
	lw	t0, -16(sp)	! block 9
	fsw	f0, 0(t0)	! block 9
	lw	t0, -12(sp)	! block 9
	flw	f0, 4(t0)	! block 9
	lw	t0, -16(sp)	! block 9
	fsw	f0, 4(t0)	! block 9
	lw	t0, -12(sp)	! block 9
	flw	f0, 8(t0)	! block 9
	lw	t0, -16(sp)	! block 9
	fsw	f0, 8(t0)	! block 9
	lw	t0, -24(sp)	! block 9
	lw	t0, 0(t0)	! block 9
	subi	t1, t0, 1	! block 9
	lw	t6, -20(sp)	! block 9
	lw	t0, -12(sp)	! block 9
	subi	sp, sp, 48	! block 9
	sw	ra, 0(sp)	! block 9
	lw	tmp, 0(t6)	! block 9
	jalr	ra, tmp, 0	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 48	! block 9
	li	t3, 118	! block 9
	lw	t6, -28(sp)	! block 9
	lw	t0, -44(sp)	! block 9
	lw	t1, -8(sp)	! block 9
	lw	t2, -12(sp)	! block 9
	subi	sp, sp, 48	! block 9
	sw	ra, 0(sp)	! block 9
	lw	tmp, 0(t6)	! block 9
	jalr	ra, tmp, 0	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 48	! block 9
beq_cont.23813:
	li	t1, 3	! block 10
	lw	t0, -4(sp)	! block 10
	bne	t0, t1, beq_else.23814
	jal	zero, beq_cont.23815
beq_else.23814:
	lw	t0, -32(sp)	! block 12
	lw	t0, 12(t0)	! block 12
	sw	t0, -48(sp)	! block 12
	lw	t0, -12(sp)	! block 12
	flw	f0, 0(t0)	! block 12
	lw	t0, -16(sp)	! block 12
	fsw	f0, 0(t0)	! block 12
	lw	t0, -12(sp)	! block 12
	flw	f0, 4(t0)	! block 12
	lw	t0, -16(sp)	! block 12
	fsw	f0, 4(t0)	! block 12
	lw	t0, -12(sp)	! block 12
	flw	f0, 8(t0)	! block 12
	lw	t0, -16(sp)	! block 12
	fsw	f0, 8(t0)	! block 12
	lw	t0, -24(sp)	! block 12
	lw	t0, 0(t0)	! block 12
	subi	t1, t0, 1	! block 12
	lw	t6, -20(sp)	! block 12
	lw	t0, -12(sp)	! block 12
	subi	sp, sp, 56	! block 12
	sw	ra, 0(sp)	! block 12
	lw	tmp, 0(t6)	! block 12
	jalr	ra, tmp, 0	! block 12
	lw	ra, 0(sp)	! block 12
	addi	sp, sp, 56	! block 12
	li	t3, 118	! block 12
	lw	t6, -28(sp)	! block 12
	lw	t0, -48(sp)	! block 12
	lw	t1, -8(sp)	! block 12
	lw	t2, -12(sp)	! block 12
	subi	sp, sp, 56	! block 12
	sw	ra, 0(sp)	! block 12
	lw	tmp, 0(t6)	! block 12
	jalr	ra, tmp, 0	! block 12
	lw	ra, 0(sp)	! block 12
	addi	sp, sp, 56	! block 12
beq_cont.23815:
	li	t1, 4	! block 13
	lw	t0, -4(sp)	! block 13
	bne	t0, t1, beq_else.23816
	ret
beq_else.23816:
	lw	t0, -32(sp)	! block 15
	lw	t0, 16(t0)	! block 15
	sw	t0, -52(sp)	! block 15
	lw	t0, -12(sp)	! block 15
	flw	f0, 0(t0)	! block 15
	lw	t0, -16(sp)	! block 15
	fsw	f0, 0(t0)	! block 15
	lw	t0, -12(sp)	! block 15
	flw	f0, 4(t0)	! block 15
	lw	t0, -16(sp)	! block 15
	fsw	f0, 4(t0)	! block 15
	lw	t0, -12(sp)	! block 15
	flw	f0, 8(t0)	! block 15
	lw	t0, -16(sp)	! block 15
	fsw	f0, 8(t0)	! block 15
	lw	t0, -24(sp)	! block 15
	lw	t0, 0(t0)	! block 15
	subi	t1, t0, 1	! block 15
	lw	t6, -20(sp)	! block 15
	lw	t0, -12(sp)	! block 15
	subi	sp, sp, 56	! block 15
	sw	ra, 0(sp)	! block 15
	lw	tmp, 0(t6)	! block 15
	jalr	ra, tmp, 0	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 56	! block 15
	li	t3, 118	! block 15
	lw	t6, -28(sp)	! block 15
	lw	t0, -52(sp)	! block 15
	lw	t1, -8(sp)	! block 15
	lw	t2, -12(sp)	! block 15
	lw	tmp, 0(t6)	! block 15
	jalr	zero, tmp, 0	! block 15
calc_diffuse_using_1point.2876:
	sw	t1, -4(sp)	! block 1
	lw	t1, 28(t6)	! block 1
	sw	t1, -8(sp)	! block 1
	lw	t1, 24(t6)	! block 1
	sw	t1, -12(sp)	! block 1
	lw	t1, 20(t6)	! block 1
	sw	t1, -16(sp)	! block 1
	lw	t1, 16(t6)	! block 1
	sw	t1, -20(sp)	! block 1
	lw	t1, 12(t6)	! block 1
	sw	t1, -24(sp)	! block 1
	lw	t1, 8(t6)	! block 1
	sw	t1, -28(sp)	! block 1
	lw	t1, 4(t6)	! block 1
	sw	t1, -32(sp)	! block 1
	lw	t2, 20(t0)	! block 1
	lw	t3, 28(t0)	! block 1
	lw	t4, 4(t0)	! block 1
	lw	t1, 16(t0)	! block 1
	sw	t1, -36(sp)	! block 1
	lw	t1, -4(sp)	! block 1
	slli	t1, t1, 2	! block 1
	add	t1, t2, t1	! block 1
	lw	t2, 0(t1)	! block 1
	flw	f0, 0(t2)	! block 1
	lw	t1, -32(sp)	! block 1
	fsw	f0, 0(t1)	! block 1
	flw	f0, 4(t2)	! block 1
	lw	t1, -32(sp)	! block 1
	fsw	f0, 4(t1)	! block 1
	flw	f0, 8(t2)	! block 1
	lw	t1, -32(sp)	! block 1
	fsw	f0, 8(t1)	! block 1
	lw	t0, 24(t0)	! block 1
	lw	t0, 0(t0)	! block 1
	sw	t0, -40(sp)	! block 1
	lw	t0, -4(sp)	! block 1
	slli	t0, t0, 2	! block 1
	add	t0, t3, t0	! block 1
	lw	t0, 0(t0)	! block 1
	sw	t0, -44(sp)	! block 1
	lw	t0, -4(sp)	! block 1
	slli	t0, t0, 2	! block 1
	add	t0, t4, t0	! block 1
	lw	t0, 0(t0)	! block 1
	sw	t0, -48(sp)	! block 1
	lw	t0, -40(sp)	! block 1
	bne	t0, zero, beq_else.23817
	jal	zero, beq_cont.23818
beq_else.23817:
	lw	t0, -28(sp)	! block 3
	lw	t0, 0(t0)	! block 3
	sw	t0, -52(sp)	! block 3
	lw	t0, -48(sp)	! block 3
	flw	f0, 0(t0)	! block 3
	lw	t0, -12(sp)	! block 3
	fsw	f0, 0(t0)	! block 3
	lw	t0, -48(sp)	! block 3
	flw	f0, 4(t0)	! block 3
	lw	t0, -12(sp)	! block 3
	fsw	f0, 4(t0)	! block 3
	lw	t0, -48(sp)	! block 3
	flw	f0, 8(t0)	! block 3
	lw	t0, -12(sp)	! block 3
	fsw	f0, 8(t0)	! block 3
	lw	t0, -24(sp)	! block 3
	lw	t0, 0(t0)	! block 3
	subi	t1, t0, 1	! block 3
	lw	t6, -16(sp)	! block 3
	lw	t0, -48(sp)	! block 3
	subi	sp, sp, 56	! block 3
	sw	ra, 0(sp)	! block 3
	lw	tmp, 0(t6)	! block 3
	jalr	ra, tmp, 0	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 56	! block 3
	lw	t0, -52(sp)	! block 3
	sw	t0, -56(sp)	! block 3
	lw	t0, -44(sp)	! block 3
	sw	t0, -60(sp)	! block 3
	lw	t0, -48(sp)	! block 3
	sw	t0, -64(sp)	! block 3
	li	t0, 118	! block 3
	sw	t0, -68(sp)	! block 3
loop.17784:
	lw	t0, -68(sp)	! block 4
	blt	t0, zero, bge_else.23819
	lw	t0, -68(sp)	! block 5
	slli	t1, t0, 2	! block 5
	lw	t0, -56(sp)	! block 5
	add	t0, t0, t1	! block 5
	lw	t0, 0(t0)	! block 5
	lw	t1, 0(t0)	! block 5
	flw	f0, 0(t1)	! block 5
	lw	t0, -60(sp)	! block 5
	flw	f1, 0(t0)	! block 5
	fmul	f0, f0, f1	! block 5
	flw	f1, 4(t1)	! block 5
	lw	t0, -60(sp)	! block 5
	flw	f2, 4(t0)	! block 5
	fmul	f1, f1, f2	! block 5
	fadd	f0, f0, f1	! block 5
	flw	f1, 8(t1)	! block 5
	lw	t0, -60(sp)	! block 5
	flw	f2, 8(t0)	! block 5
	fmul	f1, f1, f2	! block 5
	fadd	f1, f0, f1	! block 5
	fisneg	t0, f1	! block 5
	bne	t0, zero, beq_else.23821
	lw	t0, -68(sp)	! block 7
	slli	t1, t0, 2	! block 7
	lw	t0, -56(sp)	! block 7
	add	t0, t0, t1	! block 7
	lw	t0, 0(t0)	! block 7
	la	tmp, l.17651
	flw	f0, 0(tmp)	! block 7
	finv	f0, f0	! block 7
	fmul	f0, f1, f0	! block 7
	lw	t6, -8(sp)	! block 7
	subi	sp, sp, 72	! block 7
	sw	ra, 0(sp)	! block 7
	lw	tmp, 0(t6)	! block 7
	jalr	ra, tmp, 0	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 72	! block 7
	jal	zero, beq_cont.23822
beq_else.23821:
	lw	t0, -68(sp)	! block 8
	addi	t0, t0, 1	! block 8
	slli	t1, t0, 2	! block 8
	lw	t0, -56(sp)	! block 8
	add	t0, t0, t1	! block 8
	lw	t0, 0(t0)	! block 8
	la	tmp, l.17611
	flw	f0, 0(tmp)	! block 8
	finv	f0, f0	! block 8
	fmul	f0, f1, f0	! block 8
	lw	t6, -8(sp)	! block 8
	subi	sp, sp, 72	! block 8
	sw	ra, 0(sp)	! block 8
	lw	tmp, 0(t6)	! block 8
	jalr	ra, tmp, 0	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 72	! block 8
beq_cont.23822:
	lw	t0, -68(sp)	! block 9
	subi	t2, t0, 2	! block 9
	lw	t3, -56(sp)	! block 9
	lw	t0, -60(sp)	! block 9
	lw	t1, -64(sp)	! block 9
	sw	t3, -56(sp)	! block 9
	sw	t0, -60(sp)	! block 9
	sw	t1, -64(sp)	! block 9
	sw	t2, -68(sp)	! block 9
	beq zero, zero, 	loop.17784
	jal	zero, bge_cont.23820
bge_else.23819:
bge_cont.23820:
beq_cont.23818:
	li	t1, 1	! block 12
	lw	t0, -40(sp)	! block 12
	bne	t0, t1, beq_else.23823
	jal	zero, beq_cont.23824
beq_else.23823:
	lw	t0, -28(sp)	! block 14
	lw	t0, 4(t0)	! block 14
	sw	t0, -72(sp)	! block 14
	lw	t0, -48(sp)	! block 14
	flw	f0, 0(t0)	! block 14
	lw	t0, -12(sp)	! block 14
	fsw	f0, 0(t0)	! block 14
	lw	t0, -48(sp)	! block 14
	flw	f0, 4(t0)	! block 14
	lw	t0, -12(sp)	! block 14
	fsw	f0, 4(t0)	! block 14
	lw	t0, -48(sp)	! block 14
	flw	f0, 8(t0)	! block 14
	lw	t0, -12(sp)	! block 14
	fsw	f0, 8(t0)	! block 14
	lw	t0, -24(sp)	! block 14
	lw	t0, 0(t0)	! block 14
	subi	t1, t0, 1	! block 14
	lw	t6, -16(sp)	! block 14
	lw	t0, -48(sp)	! block 14
	subi	sp, sp, 80	! block 14
	sw	ra, 0(sp)	! block 14
	lw	tmp, 0(t6)	! block 14
	jalr	ra, tmp, 0	! block 14
	lw	ra, 0(sp)	! block 14
	addi	sp, sp, 80	! block 14
	lw	t0, -72(sp)	! block 14
	sw	t0, -76(sp)	! block 14
	lw	t0, -44(sp)	! block 14
	sw	t0, -80(sp)	! block 14
	lw	t0, -48(sp)	! block 14
	sw	t0, -84(sp)	! block 14
	li	t0, 118	! block 14
	sw	t0, -88(sp)	! block 14
loop.17814:
	lw	t0, -88(sp)	! block 15
	blt	t0, zero, bge_else.23825
	lw	t0, -88(sp)	! block 16
	slli	t1, t0, 2	! block 16
	lw	t0, -76(sp)	! block 16
	add	t0, t0, t1	! block 16
	lw	t0, 0(t0)	! block 16
	lw	t1, 0(t0)	! block 16
	flw	f0, 0(t1)	! block 16
	lw	t0, -80(sp)	! block 16
	flw	f1, 0(t0)	! block 16
	fmul	f0, f0, f1	! block 16
	flw	f1, 4(t1)	! block 16
	lw	t0, -80(sp)	! block 16
	flw	f2, 4(t0)	! block 16
	fmul	f1, f1, f2	! block 16
	fadd	f0, f0, f1	! block 16
	flw	f1, 8(t1)	! block 16
	lw	t0, -80(sp)	! block 16
	flw	f2, 8(t0)	! block 16
	fmul	f1, f1, f2	! block 16
	fadd	f1, f0, f1	! block 16
	fisneg	t0, f1	! block 16
	bne	t0, zero, beq_else.23827
	lw	t0, -88(sp)	! block 18
	slli	t1, t0, 2	! block 18
	lw	t0, -76(sp)	! block 18
	add	t0, t0, t1	! block 18
	lw	t0, 0(t0)	! block 18
	la	tmp, l.17651
	flw	f0, 0(tmp)	! block 18
	finv	f0, f0	! block 18
	fmul	f0, f1, f0	! block 18
	lw	t6, -8(sp)	! block 18
	subi	sp, sp, 96	! block 18
	sw	ra, 0(sp)	! block 18
	lw	tmp, 0(t6)	! block 18
	jalr	ra, tmp, 0	! block 18
	lw	ra, 0(sp)	! block 18
	addi	sp, sp, 96	! block 18
	jal	zero, beq_cont.23828
beq_else.23827:
	lw	t0, -88(sp)	! block 19
	addi	t0, t0, 1	! block 19
	slli	t1, t0, 2	! block 19
	lw	t0, -76(sp)	! block 19
	add	t0, t0, t1	! block 19
	lw	t0, 0(t0)	! block 19
	la	tmp, l.17611
	flw	f0, 0(tmp)	! block 19
	finv	f0, f0	! block 19
	fmul	f0, f1, f0	! block 19
	lw	t6, -8(sp)	! block 19
	subi	sp, sp, 96	! block 19
	sw	ra, 0(sp)	! block 19
	lw	tmp, 0(t6)	! block 19
	jalr	ra, tmp, 0	! block 19
	lw	ra, 0(sp)	! block 19
	addi	sp, sp, 96	! block 19
beq_cont.23828:
	lw	t0, -88(sp)	! block 20
	subi	t2, t0, 2	! block 20
	lw	t3, -76(sp)	! block 20
	lw	t0, -80(sp)	! block 20
	lw	t1, -84(sp)	! block 20
	sw	t3, -76(sp)	! block 20
	sw	t0, -80(sp)	! block 20
	sw	t1, -84(sp)	! block 20
	sw	t2, -88(sp)	! block 20
	beq zero, zero, 	loop.17814
	jal	zero, bge_cont.23826
bge_else.23825:
bge_cont.23826:
beq_cont.23824:
	li	t1, 2	! block 23
	lw	t0, -40(sp)	! block 23
	bne	t0, t1, beq_else.23829
	jal	zero, beq_cont.23830
beq_else.23829:
	lw	t0, -28(sp)	! block 25
	lw	t0, 8(t0)	! block 25
	sw	t0, -92(sp)	! block 25
	lw	t0, -48(sp)	! block 25
	flw	f0, 0(t0)	! block 25
	lw	t0, -12(sp)	! block 25
	fsw	f0, 0(t0)	! block 25
	lw	t0, -48(sp)	! block 25
	flw	f0, 4(t0)	! block 25
	lw	t0, -12(sp)	! block 25
	fsw	f0, 4(t0)	! block 25
	lw	t0, -48(sp)	! block 25
	flw	f0, 8(t0)	! block 25
	lw	t0, -12(sp)	! block 25
	fsw	f0, 8(t0)	! block 25
	lw	t0, -24(sp)	! block 25
	lw	t0, 0(t0)	! block 25
	subi	t1, t0, 1	! block 25
	lw	t6, -16(sp)	! block 25
	lw	t0, -48(sp)	! block 25
	subi	sp, sp, 96	! block 25
	sw	ra, 0(sp)	! block 25
	lw	tmp, 0(t6)	! block 25
	jalr	ra, tmp, 0	! block 25
	lw	ra, 0(sp)	! block 25
	addi	sp, sp, 96	! block 25
	lw	t0, -92(sp)	! block 25
	sw	t0, -96(sp)	! block 25
	lw	t0, -44(sp)	! block 25
	sw	t0, -100(sp)	! block 25
	lw	t0, -48(sp)	! block 25
	sw	t0, -104(sp)	! block 25
	li	t0, 118	! block 25
	sw	t0, -108(sp)	! block 25
loop.17844:
	lw	t0, -108(sp)	! block 26
	blt	t0, zero, bge_else.23831
	lw	t0, -108(sp)	! block 27
	slli	t1, t0, 2	! block 27
	lw	t0, -96(sp)	! block 27
	add	t0, t0, t1	! block 27
	lw	t0, 0(t0)	! block 27
	lw	t1, 0(t0)	! block 27
	flw	f0, 0(t1)	! block 27
	lw	t0, -100(sp)	! block 27
	flw	f1, 0(t0)	! block 27
	fmul	f0, f0, f1	! block 27
	flw	f1, 4(t1)	! block 27
	lw	t0, -100(sp)	! block 27
	flw	f2, 4(t0)	! block 27
	fmul	f1, f1, f2	! block 27
	fadd	f0, f0, f1	! block 27
	flw	f1, 8(t1)	! block 27
	lw	t0, -100(sp)	! block 27
	flw	f2, 8(t0)	! block 27
	fmul	f1, f1, f2	! block 27
	fadd	f1, f0, f1	! block 27
	fisneg	t0, f1	! block 27
	bne	t0, zero, beq_else.23833
	lw	t0, -108(sp)	! block 29
	slli	t1, t0, 2	! block 29
	lw	t0, -96(sp)	! block 29
	add	t0, t0, t1	! block 29
	lw	t0, 0(t0)	! block 29
	la	tmp, l.17651
	flw	f0, 0(tmp)	! block 29
	finv	f0, f0	! block 29
	fmul	f0, f1, f0	! block 29
	lw	t6, -8(sp)	! block 29
	subi	sp, sp, 112	! block 29
	sw	ra, 0(sp)	! block 29
	lw	tmp, 0(t6)	! block 29
	jalr	ra, tmp, 0	! block 29
	lw	ra, 0(sp)	! block 29
	addi	sp, sp, 112	! block 29
	jal	zero, beq_cont.23834
beq_else.23833:
	lw	t0, -108(sp)	! block 30
	addi	t0, t0, 1	! block 30
	slli	t1, t0, 2	! block 30
	lw	t0, -96(sp)	! block 30
	add	t0, t0, t1	! block 30
	lw	t0, 0(t0)	! block 30
	la	tmp, l.17611
	flw	f0, 0(tmp)	! block 30
	finv	f0, f0	! block 30
	fmul	f0, f1, f0	! block 30
	lw	t6, -8(sp)	! block 30
	subi	sp, sp, 112	! block 30
	sw	ra, 0(sp)	! block 30
	lw	tmp, 0(t6)	! block 30
	jalr	ra, tmp, 0	! block 30
	lw	ra, 0(sp)	! block 30
	addi	sp, sp, 112	! block 30
beq_cont.23834:
	lw	t0, -108(sp)	! block 31
	subi	t2, t0, 2	! block 31
	lw	t3, -96(sp)	! block 31
	lw	t0, -100(sp)	! block 31
	lw	t1, -104(sp)	! block 31
	sw	t3, -96(sp)	! block 31
	sw	t0, -100(sp)	! block 31
	sw	t1, -104(sp)	! block 31
	sw	t2, -108(sp)	! block 31
	beq zero, zero, 	loop.17844
	jal	zero, bge_cont.23832
bge_else.23831:
bge_cont.23832:
beq_cont.23830:
	li	t1, 3	! block 34
	lw	t0, -40(sp)	! block 34
	bne	t0, t1, beq_else.23835
	jal	zero, beq_cont.23836
beq_else.23835:
	lw	t0, -28(sp)	! block 36
	lw	t0, 12(t0)	! block 36
	sw	t0, -112(sp)	! block 36
	lw	t0, -48(sp)	! block 36
	flw	f0, 0(t0)	! block 36
	lw	t0, -12(sp)	! block 36
	fsw	f0, 0(t0)	! block 36
	lw	t0, -48(sp)	! block 36
	flw	f0, 4(t0)	! block 36
	lw	t0, -12(sp)	! block 36
	fsw	f0, 4(t0)	! block 36
	lw	t0, -48(sp)	! block 36
	flw	f0, 8(t0)	! block 36
	lw	t0, -12(sp)	! block 36
	fsw	f0, 8(t0)	! block 36
	lw	t0, -24(sp)	! block 36
	lw	t0, 0(t0)	! block 36
	subi	t1, t0, 1	! block 36
	lw	t6, -16(sp)	! block 36
	lw	t0, -48(sp)	! block 36
	subi	sp, sp, 120	! block 36
	sw	ra, 0(sp)	! block 36
	lw	tmp, 0(t6)	! block 36
	jalr	ra, tmp, 0	! block 36
	lw	ra, 0(sp)	! block 36
	addi	sp, sp, 120	! block 36
	lw	t0, -112(sp)	! block 36
	sw	t0, -116(sp)	! block 36
	lw	t0, -44(sp)	! block 36
	sw	t0, -120(sp)	! block 36
	lw	t0, -48(sp)	! block 36
	sw	t0, -124(sp)	! block 36
	li	t0, 118	! block 36
	sw	t0, -128(sp)	! block 36
loop.17874:
	lw	t0, -128(sp)	! block 37
	blt	t0, zero, bge_else.23837
	lw	t0, -128(sp)	! block 38
	slli	t1, t0, 2	! block 38
	lw	t0, -116(sp)	! block 38
	add	t0, t0, t1	! block 38
	lw	t0, 0(t0)	! block 38
	lw	t1, 0(t0)	! block 38
	flw	f0, 0(t1)	! block 38
	lw	t0, -120(sp)	! block 38
	flw	f1, 0(t0)	! block 38
	fmul	f0, f0, f1	! block 38
	flw	f1, 4(t1)	! block 38
	lw	t0, -120(sp)	! block 38
	flw	f2, 4(t0)	! block 38
	fmul	f1, f1, f2	! block 38
	fadd	f0, f0, f1	! block 38
	flw	f1, 8(t1)	! block 38
	lw	t0, -120(sp)	! block 38
	flw	f2, 8(t0)	! block 38
	fmul	f1, f1, f2	! block 38
	fadd	f1, f0, f1	! block 38
	fisneg	t0, f1	! block 38
	bne	t0, zero, beq_else.23839
	lw	t0, -128(sp)	! block 40
	slli	t1, t0, 2	! block 40
	lw	t0, -116(sp)	! block 40
	add	t0, t0, t1	! block 40
	lw	t0, 0(t0)	! block 40
	la	tmp, l.17651
	flw	f0, 0(tmp)	! block 40
	finv	f0, f0	! block 40
	fmul	f0, f1, f0	! block 40
	lw	t6, -8(sp)	! block 40
	subi	sp, sp, 136	! block 40
	sw	ra, 0(sp)	! block 40
	lw	tmp, 0(t6)	! block 40
	jalr	ra, tmp, 0	! block 40
	lw	ra, 0(sp)	! block 40
	addi	sp, sp, 136	! block 40
	jal	zero, beq_cont.23840
beq_else.23839:
	lw	t0, -128(sp)	! block 41
	addi	t0, t0, 1	! block 41
	slli	t1, t0, 2	! block 41
	lw	t0, -116(sp)	! block 41
	add	t0, t0, t1	! block 41
	lw	t0, 0(t0)	! block 41
	la	tmp, l.17611
	flw	f0, 0(tmp)	! block 41
	finv	f0, f0	! block 41
	fmul	f0, f1, f0	! block 41
	lw	t6, -8(sp)	! block 41
	subi	sp, sp, 136	! block 41
	sw	ra, 0(sp)	! block 41
	lw	tmp, 0(t6)	! block 41
	jalr	ra, tmp, 0	! block 41
	lw	ra, 0(sp)	! block 41
	addi	sp, sp, 136	! block 41
beq_cont.23840:
	lw	t0, -128(sp)	! block 42
	subi	t2, t0, 2	! block 42
	lw	t3, -116(sp)	! block 42
	lw	t0, -120(sp)	! block 42
	lw	t1, -124(sp)	! block 42
	sw	t3, -116(sp)	! block 42
	sw	t0, -120(sp)	! block 42
	sw	t1, -124(sp)	! block 42
	sw	t2, -128(sp)	! block 42
	beq zero, zero, 	loop.17874
	jal	zero, bge_cont.23838
bge_else.23837:
bge_cont.23838:
beq_cont.23836:
	li	t1, 4	! block 45
	lw	t0, -40(sp)	! block 45
	bne	t0, t1, beq_else.23841
	jal	zero, beq_cont.23842
beq_else.23841:
	lw	t0, -28(sp)	! block 47
	lw	t0, 16(t0)	! block 47
	sw	t0, -132(sp)	! block 47
	lw	t0, -48(sp)	! block 47
	flw	f0, 0(t0)	! block 47
	lw	t0, -12(sp)	! block 47
	fsw	f0, 0(t0)	! block 47
	lw	t0, -48(sp)	! block 47
	flw	f0, 4(t0)	! block 47
	lw	t0, -12(sp)	! block 47
	fsw	f0, 4(t0)	! block 47
	lw	t0, -48(sp)	! block 47
	flw	f0, 8(t0)	! block 47
	lw	t0, -12(sp)	! block 47
	fsw	f0, 8(t0)	! block 47
	lw	t0, -24(sp)	! block 47
	lw	t0, 0(t0)	! block 47
	subi	t1, t0, 1	! block 47
	lw	t6, -16(sp)	! block 47
	lw	t0, -48(sp)	! block 47
	subi	sp, sp, 136	! block 47
	sw	ra, 0(sp)	! block 47
	lw	tmp, 0(t6)	! block 47
	jalr	ra, tmp, 0	! block 47
	lw	ra, 0(sp)	! block 47
	addi	sp, sp, 136	! block 47
	lw	t0, -132(sp)	! block 47
	sw	t0, -136(sp)	! block 47
	lw	t0, -44(sp)	! block 47
	sw	t0, -140(sp)	! block 47
	lw	t0, -48(sp)	! block 47
	sw	t0, -144(sp)	! block 47
	li	t0, 118	! block 47
	sw	t0, -148(sp)	! block 47
loop.17904:
	lw	t0, -148(sp)	! block 48
	blt	t0, zero, bge_else.23843
	lw	t0, -148(sp)	! block 49
	slli	t1, t0, 2	! block 49
	lw	t0, -136(sp)	! block 49
	add	t0, t0, t1	! block 49
	lw	t0, 0(t0)	! block 49
	lw	t1, 0(t0)	! block 49
	flw	f0, 0(t1)	! block 49
	lw	t0, -140(sp)	! block 49
	flw	f1, 0(t0)	! block 49
	fmul	f0, f0, f1	! block 49
	flw	f1, 4(t1)	! block 49
	lw	t0, -140(sp)	! block 49
	flw	f2, 4(t0)	! block 49
	fmul	f1, f1, f2	! block 49
	fadd	f0, f0, f1	! block 49
	flw	f1, 8(t1)	! block 49
	lw	t0, -140(sp)	! block 49
	flw	f2, 8(t0)	! block 49
	fmul	f1, f1, f2	! block 49
	fadd	f1, f0, f1	! block 49
	fisneg	t0, f1	! block 49
	bne	t0, zero, beq_else.23845
	lw	t0, -148(sp)	! block 51
	slli	t1, t0, 2	! block 51
	lw	t0, -136(sp)	! block 51
	add	t0, t0, t1	! block 51
	lw	t0, 0(t0)	! block 51
	la	tmp, l.17651
	flw	f0, 0(tmp)	! block 51
	finv	f0, f0	! block 51
	fmul	f0, f1, f0	! block 51
	lw	t6, -8(sp)	! block 51
	subi	sp, sp, 152	! block 51
	sw	ra, 0(sp)	! block 51
	lw	tmp, 0(t6)	! block 51
	jalr	ra, tmp, 0	! block 51
	lw	ra, 0(sp)	! block 51
	addi	sp, sp, 152	! block 51
	jal	zero, beq_cont.23846
beq_else.23845:
	lw	t0, -148(sp)	! block 52
	addi	t0, t0, 1	! block 52
	slli	t1, t0, 2	! block 52
	lw	t0, -136(sp)	! block 52
	add	t0, t0, t1	! block 52
	lw	t0, 0(t0)	! block 52
	la	tmp, l.17611
	flw	f0, 0(tmp)	! block 52
	finv	f0, f0	! block 52
	fmul	f0, f1, f0	! block 52
	lw	t6, -8(sp)	! block 52
	subi	sp, sp, 152	! block 52
	sw	ra, 0(sp)	! block 52
	lw	tmp, 0(t6)	! block 52
	jalr	ra, tmp, 0	! block 52
	lw	ra, 0(sp)	! block 52
	addi	sp, sp, 152	! block 52
beq_cont.23846:
	lw	t0, -148(sp)	! block 53
	subi	t2, t0, 2	! block 53
	lw	t3, -136(sp)	! block 53
	lw	t0, -140(sp)	! block 53
	lw	t1, -144(sp)	! block 53
	sw	t3, -136(sp)	! block 53
	sw	t0, -140(sp)	! block 53
	sw	t1, -144(sp)	! block 53
	sw	t2, -148(sp)	! block 53
	beq zero, zero, 	loop.17904
	jal	zero, bge_cont.23844
bge_else.23843:
bge_cont.23844:
beq_cont.23842:
	lw	t0, -4(sp)	! block 56
	slli	t1, t0, 2	! block 56
	lw	t0, -36(sp)	! block 56
	add	t0, t0, t1	! block 56
	lw	t1, 0(t0)	! block 56
	lw	t0, -20(sp)	! block 56
	flw	f0, 0(t0)	! block 56
	flw	f1, 0(t1)	! block 56
	lw	t0, -32(sp)	! block 56
	flw	f2, 0(t0)	! block 56
	fmul	f1, f1, f2	! block 56
	fadd	f0, f0, f1	! block 56
	lw	t0, -20(sp)	! block 56
	fsw	f0, 0(t0)	! block 56
	lw	t0, -20(sp)	! block 56
	flw	f0, 4(t0)	! block 56
	flw	f1, 4(t1)	! block 56
	lw	t0, -32(sp)	! block 56
	flw	f2, 4(t0)	! block 56
	fmul	f1, f1, f2	! block 56
	fadd	f0, f0, f1	! block 56
	lw	t0, -20(sp)	! block 56
	fsw	f0, 4(t0)	! block 56
	lw	t0, -20(sp)	! block 56
	flw	f0, 8(t0)	! block 56
	flw	f1, 8(t1)	! block 56
	lw	t0, -32(sp)	! block 56
	flw	f2, 8(t0)	! block 56
	fmul	f1, f1, f2	! block 56
	fadd	f0, f0, f1	! block 56
	lw	t0, -20(sp)	! block 56
	fsw	f0, 8(t0)	! block 56
	ret
calc_diffuse_using_5points.2879:
	mv	t5, t0	! block 1
	sw	t1, -4(sp)	! block 1
	sw	t2, -8(sp)	! block 1
	sw	t3, -12(sp)	! block 1
	lw	t3, 8(t6)	! block 1
	lw	t0, 4(t6)	! block 1
	slli	t1, t5, 2	! block 1
	lw	t2, -4(sp)	! block 1
	add	t1, t2, t1	! block 1
	lw	t1, 0(t1)	! block 1
	lw	t1, 20(t1)	! block 1
	sw	t1, -16(sp)	! block 1
	subi	t1, t5, 1	! block 1
	slli	t1, t1, 2	! block 1
	lw	t2, -8(sp)	! block 1
	add	t1, t2, t1	! block 1
	lw	t1, 0(t1)	! block 1
	lw	t1, 20(t1)	! block 1
	sw	t1, -20(sp)	! block 1
	slli	t1, t5, 2	! block 1
	lw	t2, -8(sp)	! block 1
	add	t1, t2, t1	! block 1
	lw	t1, 0(t1)	! block 1
	lw	t1, 20(t1)	! block 1
	sw	t1, -24(sp)	! block 1
	addi	t1, t5, 1	! block 1
	slli	t1, t1, 2	! block 1
	lw	t2, -8(sp)	! block 1
	add	t1, t2, t1	! block 1
	lw	t1, 0(t1)	! block 1
	lw	t6, 20(t1)	! block 1
	slli	t1, t5, 2	! block 1
	lw	t2, -12(sp)	! block 1
	add	t1, t2, t1	! block 1
	lw	t1, 0(t1)	! block 1
	lw	t1, 20(t1)	! block 1
	sw	t1, -28(sp)	! block 1
	slli	t1, t4, 2	! block 1
	lw	t2, -16(sp)	! block 1
	add	t1, t2, t1	! block 1
	lw	t1, 0(t1)	! block 1
	flw	f0, 0(t1)	! block 1
	fsw	f0, 0(t0)	! block 1
	flw	f0, 4(t1)	! block 1
	fsw	f0, 4(t0)	! block 1
	flw	f0, 8(t1)	! block 1
	fsw	f0, 8(t0)	! block 1
	slli	t1, t4, 2	! block 1
	lw	t2, -20(sp)	! block 1
	add	t1, t2, t1	! block 1
	lw	t1, 0(t1)	! block 1
	flw	f0, 0(t0)	! block 1
	flw	f1, 0(t1)	! block 1
	fadd	f0, f0, f1	! block 1
	fsw	f0, 0(t0)	! block 1
	flw	f0, 4(t0)	! block 1
	flw	f1, 4(t1)	! block 1
	fadd	f0, f0, f1	! block 1
	fsw	f0, 4(t0)	! block 1
	flw	f0, 8(t0)	! block 1
	flw	f1, 8(t1)	! block 1
	fadd	f0, f0, f1	! block 1
	fsw	f0, 8(t0)	! block 1
	slli	t1, t4, 2	! block 1
	lw	t2, -24(sp)	! block 1
	add	t1, t2, t1	! block 1
	lw	t1, 0(t1)	! block 1
	flw	f0, 0(t0)	! block 1
	flw	f1, 0(t1)	! block 1
	fadd	f0, f0, f1	! block 1
	fsw	f0, 0(t0)	! block 1
	flw	f0, 4(t0)	! block 1
	flw	f1, 4(t1)	! block 1
	fadd	f0, f0, f1	! block 1
	fsw	f0, 4(t0)	! block 1
	flw	f0, 8(t0)	! block 1
	flw	f1, 8(t1)	! block 1
	fadd	f0, f0, f1	! block 1
	fsw	f0, 8(t0)	! block 1
	slli	t1, t4, 2	! block 1
	add	t1, t6, t1	! block 1
	lw	t1, 0(t1)	! block 1
	flw	f0, 0(t0)	! block 1
	flw	f1, 0(t1)	! block 1
	fadd	f0, f0, f1	! block 1
	fsw	f0, 0(t0)	! block 1
	flw	f0, 4(t0)	! block 1
	flw	f1, 4(t1)	! block 1
	fadd	f0, f0, f1	! block 1
	fsw	f0, 4(t0)	! block 1
	flw	f0, 8(t0)	! block 1
	flw	f1, 8(t1)	! block 1
	fadd	f0, f0, f1	! block 1
	fsw	f0, 8(t0)	! block 1
	slli	t1, t4, 2	! block 1
	lw	t2, -28(sp)	! block 1
	add	t1, t2, t1	! block 1
	lw	t1, 0(t1)	! block 1
	flw	f0, 0(t0)	! block 1
	flw	f1, 0(t1)	! block 1
	fadd	f0, f0, f1	! block 1
	fsw	f0, 0(t0)	! block 1
	flw	f0, 4(t0)	! block 1
	flw	f1, 4(t1)	! block 1
	fadd	f0, f0, f1	! block 1
	fsw	f0, 4(t0)	! block 1
	flw	f0, 8(t0)	! block 1
	flw	f1, 8(t1)	! block 1
	fadd	f0, f0, f1	! block 1
	fsw	f0, 8(t0)	! block 1
	slli	t1, t5, 2	! block 1
	lw	t2, -8(sp)	! block 1
	add	t1, t2, t1	! block 1
	lw	t1, 0(t1)	! block 1
	lw	t1, 16(t1)	! block 1
	slli	t2, t4, 2	! block 1
	add	t1, t1, t2	! block 1
	lw	t1, 0(t1)	! block 1
	flw	f0, 0(t3)	! block 1
	flw	f1, 0(t1)	! block 1
	flw	f2, 0(t0)	! block 1
	fmul	f1, f1, f2	! block 1
	fadd	f0, f0, f1	! block 1
	fsw	f0, 0(t3)	! block 1
	flw	f0, 4(t3)	! block 1
	flw	f1, 4(t1)	! block 1
	flw	f2, 4(t0)	! block 1
	fmul	f1, f1, f2	! block 1
	fadd	f0, f0, f1	! block 1
	fsw	f0, 4(t3)	! block 1
	flw	f0, 8(t3)	! block 1
	flw	f1, 8(t1)	! block 1
	flw	f2, 8(t0)	! block 1
	fmul	f1, f1, f2	! block 1
	fadd	f0, f0, f1	! block 1
	fsw	f0, 8(t3)	! block 1
	ret
pretrace_pixels.2919:
	mv	t3, t0	! block 1
	lw	t0, 56(t6)	! block 1
	sw	t0, -4(sp)	! block 1
	lw	t0, 52(t6)	! block 1
	sw	t0, -8(sp)	! block 1
	lw	t0, 48(t6)	! block 1
	sw	t0, -12(sp)	! block 1
	lw	t0, 44(t6)	! block 1
	sw	t0, -16(sp)	! block 1
	lw	t0, 40(t6)	! block 1
	sw	t0, -20(sp)	! block 1
	lw	t0, 36(t6)	! block 1
	sw	t0, -24(sp)	! block 1
	lw	t0, 32(t6)	! block 1
	sw	t0, -28(sp)	! block 1
	lw	t0, 28(t6)	! block 1
	sw	t0, -32(sp)	! block 1
	lw	t0, 24(t6)	! block 1
	sw	t0, -36(sp)	! block 1
	lw	t0, 20(t6)	! block 1
	sw	t0, -40(sp)	! block 1
	lw	t0, 16(t6)	! block 1
	sw	t0, -44(sp)	! block 1
	lw	t0, 12(t6)	! block 1
	sw	t0, -48(sp)	! block 1
	lw	t0, 8(t6)	! block 1
	sw	t0, -52(sp)	! block 1
	lw	t0, 4(t6)	! block 1
	sw	t0, -56(sp)	! block 1
	sw	t3, -60(sp)	! block 1
	sw	t1, -64(sp)	! block 1
	sw	t2, -68(sp)	! block 1
	fsw	f0, -72(sp)	! block 1
	fsw	f1, -76(sp)	! block 1
	fsw	f2, -80(sp)	! block 1
loop.18003:
	lw	t0, -64(sp)	! block 2
	blt	t0, zero, bge_else.23847
	lw	t0, -32(sp)	! block 3
	flw	f0, 0(t0)	! block 3
	lw	t0, -48(sp)	! block 3
	lw	t1, 0(t0)	! block 3
	lw	t0, -64(sp)	! block 3
	sub	t0, t0, t1	! block 3
	itof	f1, t0	! block 3
	fmul	f2, f0, f1	! block 3
	lw	t0, -28(sp)	! block 3
	flw	f0, 0(t0)	! block 3
	fmul	f1, f0, f2	! block 3
	flw	f0, -72(sp)	! block 3
	fadd	f0, f1, f0	! block 3
	lw	t0, -40(sp)	! block 3
	fsw	f0, 0(t0)	! block 3
	lw	t0, -28(sp)	! block 3
	flw	f0, 4(t0)	! block 3
	fmul	f1, f0, f2	! block 3
	flw	f0, -76(sp)	! block 3
	fadd	f0, f1, f0	! block 3
	lw	t0, -40(sp)	! block 3
	fsw	f0, 4(t0)	! block 3
	lw	t0, -28(sp)	! block 3
	flw	f0, 8(t0)	! block 3
	fmul	f1, f0, f2	! block 3
	flw	f0, -80(sp)	! block 3
	fadd	f0, f1, f0	! block 3
	lw	t0, -40(sp)	! block 3
	fsw	f0, 8(t0)	! block 3
	lw	t0, -40(sp)	! block 3
	flw	f0, 0(t0)	! block 3
	fsqr	f0, f0	! block 3
	lw	t0, -40(sp)	! block 3
	flw	f1, 4(t0)	! block 3
	fsqr	f1, f1	! block 3
	fadd	f0, f0, f1	! block 3
	lw	t0, -40(sp)	! block 3
	flw	f1, 8(t0)	! block 3
	fsqr	f1, f1	! block 3
	fadd	f0, f0, f1	! block 3
	fsqrt	f1, f0	! block 3
	fiszero	t0, f1	! block 3
	bne	t0, zero, beq_else.23848
	la	tmp, l.16399
	flw	f0, 0(tmp)	! block 5
	finv	f1, f1	! block 5
	fmul	f1, f0, f1	! block 5
	jal	zero, beq_cont.23849
beq_else.23848:
	la	tmp, l.16399
	flw	f1, 0(tmp)	! block 6
beq_cont.23849:
	lw	t0, -40(sp)	! block 7
	flw	f0, 0(t0)	! block 7
	fmul	f0, f0, f1	! block 7
	lw	t0, -40(sp)	! block 7
	fsw	f0, 0(t0)	! block 7
	lw	t0, -40(sp)	! block 7
	flw	f0, 4(t0)	! block 7
	fmul	f0, f0, f1	! block 7
	lw	t0, -40(sp)	! block 7
	fsw	f0, 4(t0)	! block 7
	lw	t0, -40(sp)	! block 7
	flw	f0, 8(t0)	! block 7
	fmul	f0, f0, f1	! block 7
	lw	t0, -40(sp)	! block 7
	fsw	f0, 8(t0)	! block 7
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 7
	lw	t0, -36(sp)	! block 7
	fsw	f0, 0(t0)	! block 7
	lw	t0, -36(sp)	! block 7
	fsw	f0, 4(t0)	! block 7
	lw	t0, -36(sp)	! block 7
	fsw	f0, 8(t0)	! block 7
	lw	t0, -4(sp)	! block 7
	flw	f0, 0(t0)	! block 7
	lw	t0, -20(sp)	! block 7
	fsw	f0, 0(t0)	! block 7
	lw	t0, -4(sp)	! block 7
	flw	f0, 4(t0)	! block 7
	lw	t0, -20(sp)	! block 7
	fsw	f0, 4(t0)	! block 7
	lw	t0, -4(sp)	! block 7
	flw	f0, 8(t0)	! block 7
	lw	t0, -20(sp)	! block 7
	fsw	f0, 8(t0)	! block 7
	la	tmp, l.16399
	flw	f0, 0(tmp)	! block 7
	lw	t0, -64(sp)	! block 7
	slli	t1, t0, 2	! block 7
	lw	t0, -60(sp)	! block 7
	add	t0, t0, t1	! block 7
	lw	t2, 0(t0)	! block 7
	la	tmp, l.16434
	flw	f1, 0(tmp)	! block 7
	lw	t6, -8(sp)	! block 7
	mv	t0, zero	! block 7
	lw	t1, -40(sp)	! block 7
	subi	sp, sp, 88	! block 7
	sw	ra, 0(sp)	! block 7
	lw	tmp, 0(t6)	! block 7
	jalr	ra, tmp, 0	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 88	! block 7
	lw	t0, -64(sp)	! block 7
	slli	t1, t0, 2	! block 7
	lw	t0, -60(sp)	! block 7
	add	t0, t0, t1	! block 7
	lw	t0, 0(t0)	! block 7
	lw	t1, 0(t0)	! block 7
	lw	t0, -36(sp)	! block 7
	flw	f0, 0(t0)	! block 7
	fsw	f0, 0(t1)	! block 7
	lw	t0, -36(sp)	! block 7
	flw	f0, 4(t0)	! block 7
	fsw	f0, 4(t1)	! block 7
	lw	t0, -36(sp)	! block 7
	flw	f0, 8(t0)	! block 7
	fsw	f0, 8(t1)	! block 7
	lw	t0, -64(sp)	! block 7
	slli	t1, t0, 2	! block 7
	lw	t0, -60(sp)	! block 7
	add	t0, t0, t1	! block 7
	lw	t0, 0(t0)	! block 7
	lw	t1, 24(t0)	! block 7
	lw	t0, -68(sp)	! block 7
	sw	t0, 0(t1)	! block 7
	lw	t0, -64(sp)	! block 7
	slli	t1, t0, 2	! block 7
	lw	t0, -60(sp)	! block 7
	add	t0, t0, t1	! block 7
	lw	t0, 0(t0)	! block 7
	sw	t0, -84(sp)	! block 7
	li	t0, 0	! block 7
	sw	t0, -88(sp)	! block 7
loop.18047:
	li	t1, 4	! block 8
	lw	t0, -88(sp)	! block 8
	blt	t1, t0, bge_else.23850
	lw	t0, -84(sp)	! block 9
	lw	t1, 8(t0)	! block 9
	lw	t0, -88(sp)	! block 9
	slli	t0, t0, 2	! block 9
	add	t0, t1, t0	! block 9
	lw	t0, 0(t0)	! block 9
	blt	t0, zero, bge_else.23852
	lw	t0, -84(sp)	! block 11
	lw	t1, 12(t0)	! block 11
	lw	t0, -88(sp)	! block 11
	slli	t0, t0, 2	! block 11
	add	t0, t1, t0	! block 11
	lw	t0, 0(t0)	! block 11
	bne	t0, zero, beq_else.23854
	jal	zero, beq_cont.23855
beq_else.23854:
	lw	t0, -84(sp)	! block 14
	lw	t0, 24(t0)	! block 14
	lw	t2, 0(t0)	! block 14
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 14
	lw	t0, -56(sp)	! block 14
	fsw	f0, 0(t0)	! block 14
	lw	t0, -56(sp)	! block 14
	fsw	f0, 4(t0)	! block 14
	lw	t0, -56(sp)	! block 14
	fsw	f0, 8(t0)	! block 14
	lw	t0, -84(sp)	! block 14
	lw	t1, 28(t0)	! block 14
	lw	t0, -84(sp)	! block 14
	lw	t0, 4(t0)	! block 14
	slli	t2, t2, 2	! block 14
	lw	t3, -52(sp)	! block 14
	add	t2, t3, t2	! block 14
	lw	t2, 0(t2)	! block 14
	sw	t2, -92(sp)	! block 14
	lw	t2, -88(sp)	! block 14
	slli	t2, t2, 2	! block 14
	add	t1, t1, t2	! block 14
	lw	t1, 0(t1)	! block 14
	sw	t1, -96(sp)	! block 14
	lw	t1, -88(sp)	! block 14
	slli	t1, t1, 2	! block 14
	add	t0, t0, t1	! block 14
	lw	t0, 0(t0)	! block 14
	sw	t0, -100(sp)	! block 14
	lw	t0, -100(sp)	! block 14
	flw	f0, 0(t0)	! block 14
	lw	t0, -16(sp)	! block 14
	fsw	f0, 0(t0)	! block 14
	lw	t0, -100(sp)	! block 14
	flw	f0, 4(t0)	! block 14
	lw	t0, -16(sp)	! block 14
	fsw	f0, 4(t0)	! block 14
	lw	t0, -100(sp)	! block 14
	flw	f0, 8(t0)	! block 14
	lw	t0, -16(sp)	! block 14
	fsw	f0, 8(t0)	! block 14
	lw	t0, -44(sp)	! block 14
	lw	t0, 0(t0)	! block 14
	subi	t1, t0, 1	! block 14
	lw	t6, -24(sp)	! block 14
	lw	t0, -100(sp)	! block 14
	subi	sp, sp, 104	! block 14
	sw	ra, 0(sp)	! block 14
	lw	tmp, 0(t6)	! block 14
	jalr	ra, tmp, 0	! block 14
	lw	ra, 0(sp)	! block 14
	addi	sp, sp, 104	! block 14
	lw	t0, -92(sp)	! block 14
	sw	t0, -104(sp)	! block 14
	lw	t0, -96(sp)	! block 14
	sw	t0, -108(sp)	! block 14
	lw	t0, -100(sp)	! block 14
	sw	t0, -112(sp)	! block 14
	li	t0, 118	! block 14
	sw	t0, -116(sp)	! block 14
loop.18066:
	lw	t0, -116(sp)	! block 15
	blt	t0, zero, bge_else.23856
	lw	t0, -116(sp)	! block 16
	slli	t1, t0, 2	! block 16
	lw	t0, -104(sp)	! block 16
	add	t0, t0, t1	! block 16
	lw	t0, 0(t0)	! block 16
	lw	t1, 0(t0)	! block 16
	flw	f0, 0(t1)	! block 16
	lw	t0, -108(sp)	! block 16
	flw	f1, 0(t0)	! block 16
	fmul	f0, f0, f1	! block 16
	flw	f1, 4(t1)	! block 16
	lw	t0, -108(sp)	! block 16
	flw	f2, 4(t0)	! block 16
	fmul	f1, f1, f2	! block 16
	fadd	f0, f0, f1	! block 16
	flw	f1, 8(t1)	! block 16
	lw	t0, -108(sp)	! block 16
	flw	f2, 8(t0)	! block 16
	fmul	f1, f1, f2	! block 16
	fadd	f1, f0, f1	! block 16
	fisneg	t0, f1	! block 16
	bne	t0, zero, beq_else.23858
	lw	t0, -116(sp)	! block 18
	slli	t1, t0, 2	! block 18
	lw	t0, -104(sp)	! block 18
	add	t0, t0, t1	! block 18
	lw	t0, 0(t0)	! block 18
	la	tmp, l.17651
	flw	f0, 0(tmp)	! block 18
	finv	f0, f0	! block 18
	fmul	f0, f1, f0	! block 18
	lw	t6, -12(sp)	! block 18
	subi	sp, sp, 120	! block 18
	sw	ra, 0(sp)	! block 18
	lw	tmp, 0(t6)	! block 18
	jalr	ra, tmp, 0	! block 18
	lw	ra, 0(sp)	! block 18
	addi	sp, sp, 120	! block 18
	jal	zero, beq_cont.23859
beq_else.23858:
	lw	t0, -116(sp)	! block 19
	addi	t0, t0, 1	! block 19
	slli	t1, t0, 2	! block 19
	lw	t0, -104(sp)	! block 19
	add	t0, t0, t1	! block 19
	lw	t0, 0(t0)	! block 19
	la	tmp, l.17611
	flw	f0, 0(tmp)	! block 19
	finv	f0, f0	! block 19
	fmul	f0, f1, f0	! block 19
	lw	t6, -12(sp)	! block 19
	subi	sp, sp, 120	! block 19
	sw	ra, 0(sp)	! block 19
	lw	tmp, 0(t6)	! block 19
	jalr	ra, tmp, 0	! block 19
	lw	ra, 0(sp)	! block 19
	addi	sp, sp, 120	! block 19
beq_cont.23859:
	lw	t0, -116(sp)	! block 20
	subi	t2, t0, 2	! block 20
	lw	t3, -104(sp)	! block 20
	lw	t0, -108(sp)	! block 20
	lw	t1, -112(sp)	! block 20
	sw	t3, -104(sp)	! block 20
	sw	t0, -108(sp)	! block 20
	sw	t1, -112(sp)	! block 20
	sw	t2, -116(sp)	! block 20
	beq zero, zero, 	loop.18066
	jal	zero, bge_cont.23857
bge_else.23856:
bge_cont.23857:
	lw	t0, -84(sp)	! block 22
	lw	t1, 20(t0)	! block 22
	lw	t0, -88(sp)	! block 22
	slli	t0, t0, 2	! block 22
	add	t0, t1, t0	! block 22
	lw	t1, 0(t0)	! block 22
	lw	t0, -56(sp)	! block 22
	flw	f0, 0(t0)	! block 22
	fsw	f0, 0(t1)	! block 22
	lw	t0, -56(sp)	! block 22
	flw	f0, 4(t0)	! block 22
	fsw	f0, 4(t1)	! block 22
	lw	t0, -56(sp)	! block 22
	flw	f0, 8(t0)	! block 22
	fsw	f0, 8(t1)	! block 22
beq_cont.23855:
	lw	t0, -88(sp)	! block 23
	addi	t0, t0, 1	! block 23
	lw	t1, -84(sp)	! block 23
	sw	t1, -84(sp)	! block 23
	sw	t0, -88(sp)	! block 23
	beq zero, zero, 	loop.18047
	jal	zero, bge_cont.23853
bge_else.23852:
bge_cont.23853:
	jal	zero, bge_cont.23851
bge_else.23850:
bge_cont.23851:
	lw	t0, -64(sp)	! block 26
	subi	t1, t0, 1	! block 26
	lw	t0, -68(sp)	! block 26
	addi	t2, t0, 1	! block 26
	li	t0, 5	! block 26
	blt	t2, t0, bge_else.23860
	subi	t2, t2, 5	! block 27
	jal	zero, bge_cont.23861
bge_else.23860:
bge_cont.23861:
	lw	t0, -60(sp)	! block 29
	flw	f0, -72(sp)	! block 29
	flw	f1, -76(sp)	! block 29
	flw	f2, -80(sp)	! block 29
	sw	t0, -60(sp)	! block 29
	sw	t1, -64(sp)	! block 29
	sw	t2, -68(sp)	! block 29
	fsw	f0, -72(sp)	! block 29
	fsw	f1, -76(sp)	! block 29
	fsw	f2, -80(sp)	! block 29
	beq zero, zero, 	loop.18003
bge_else.23847:
	ret
scan_pixel.2930:
	sw	t0, -4(sp)	! block 1
	sw	t1, -8(sp)	! block 1
	sw	t2, -12(sp)	! block 1
	mv	t2, t3	! block 1
	mv	t1, t4	! block 1
	lw	t0, 24(t6)	! block 1
	sw	t0, -16(sp)	! block 1
	lw	t0, 20(t6)	! block 1
	sw	t0, -20(sp)	! block 1
	lw	t0, 16(t6)	! block 1
	sw	t0, -24(sp)	! block 1
	lw	t0, 12(t6)	! block 1
	sw	t0, -28(sp)	! block 1
	lw	t0, 8(t6)	! block 1
	sw	t0, -32(sp)	! block 1
	lw	t0, 4(t6)	! block 1
	sw	t0, -36(sp)	! block 1
	lw	t0, -4(sp)	! block 1
	sw	t0, -40(sp)	! block 1
	lw	t0, -8(sp)	! block 1
	sw	t0, -44(sp)	! block 1
	lw	t0, -12(sp)	! block 1
	sw	t0, -48(sp)	! block 1
	sw	t2, -52(sp)	! block 1
	sw	t1, -56(sp)	! block 1
	sw	t5, -60(sp)	! block 1
loop.18101:
	lw	t0, -24(sp)	! block 2
	lw	t1, 0(t0)	! block 2
	lw	t0, -40(sp)	! block 2
	blt	t0, t1, bge_else.23862
	ret
bge_else.23862:
	lw	t0, -40(sp)	! block 4
	slli	t1, t0, 2	! block 4
	lw	t0, -52(sp)	! block 4
	add	t0, t0, t1	! block 4
	lw	t0, 0(t0)	! block 4
	lw	t1, 0(t0)	! block 4
	flw	f0, 0(t1)	! block 4
	lw	t0, -20(sp)	! block 4
	fsw	f0, 0(t0)	! block 4
	flw	f0, 4(t1)	! block 4
	lw	t0, -20(sp)	! block 4
	fsw	f0, 4(t0)	! block 4
	flw	f0, 8(t1)	! block 4
	lw	t0, -20(sp)	! block 4
	fsw	f0, 8(t0)	! block 4
	lw	t0, -24(sp)	! block 4
	lw	t1, 4(t0)	! block 4
	lw	t0, -44(sp)	! block 4
	addi	t0, t0, 1	! block 4
	blt	t0, t1, bge_else.23863
	li	t0, 0	! block 5
	jal	zero, bge_cont.23864
bge_else.23863:
	lw	t0, -44(sp)	! block 6
	blt	zero, t0, bge_else.23865
	li	t0, 0	! block 7
	jal	zero, bge_cont.23866
bge_else.23865:
	lw	t0, -24(sp)	! block 8
	lw	t1, 0(t0)	! block 8
	lw	t0, -40(sp)	! block 8
	addi	t0, t0, 1	! block 8
	blt	t0, t1, bge_else.23867
	li	t0, 0	! block 9
	jal	zero, bge_cont.23868
bge_else.23867:
	lw	t0, -40(sp)	! block 10
	blt	zero, t0, bge_else.23869
	li	t0, 0	! block 11
	jal	zero, bge_cont.23870
bge_else.23869:
	li	t0, 1	! block 12
bge_cont.23870:
bge_cont.23868:
bge_cont.23866:
bge_cont.23864:
	bne	t0, zero, beq_else.23871
	lw	t0, -40(sp)	! block 17
	slli	t1, t0, 2	! block 17
	lw	t0, -52(sp)	! block 17
	add	t0, t0, t1	! block 17
	lw	t0, 0(t0)	! block 17
	sw	t0, -64(sp)	! block 17
	li	t0, 0	! block 17
	sw	t0, -68(sp)	! block 17
loop.18168:
	li	t1, 4	! block 19
	lw	t0, -68(sp)	! block 19
	blt	t1, t0, bge_else.23873
	lw	t0, -64(sp)	! block 20
	lw	t1, 8(t0)	! block 20
	lw	t0, -68(sp)	! block 20
	slli	t0, t0, 2	! block 20
	add	t0, t1, t0	! block 20
	lw	t0, 0(t0)	! block 20
	blt	t0, zero, bge_else.23875
	lw	t0, -64(sp)	! block 22
	lw	t1, 12(t0)	! block 22
	lw	t0, -68(sp)	! block 22
	slli	t0, t0, 2	! block 22
	add	t0, t1, t0	! block 22
	lw	t0, 0(t0)	! block 22
	bne	t0, zero, beq_else.23877
	jal	zero, beq_cont.23878
beq_else.23877:
	lw	t6, -36(sp)	! block 25
	lw	t0, -64(sp)	! block 25
	lw	t1, -68(sp)	! block 25
	subi	sp, sp, 72	! block 25
	sw	ra, 0(sp)	! block 25
	lw	tmp, 0(t6)	! block 25
	jalr	ra, tmp, 0	! block 25
	lw	ra, 0(sp)	! block 25
	addi	sp, sp, 72	! block 25
beq_cont.23878:
	lw	t0, -68(sp)	! block 26
	addi	t0, t0, 1	! block 26
	lw	t1, -64(sp)	! block 26
	sw	t1, -64(sp)	! block 26
	sw	t0, -68(sp)	! block 26
	beq zero, zero, 	loop.18168
	jal	zero, bge_cont.23876
bge_else.23875:
bge_cont.23876:
	jal	zero, bge_cont.23874
bge_else.23873:
bge_cont.23874:
	jal	zero, beq_cont.23872
beq_else.23871:
	lw	t0, -40(sp)	! block 18
	sw	t0, -72(sp)	! block 18
	lw	t0, -44(sp)	! block 18
	sw	t0, -76(sp)	! block 18
	lw	t0, -48(sp)	! block 18
	sw	t0, -80(sp)	! block 18
	lw	t0, -52(sp)	! block 18
	sw	t0, -84(sp)	! block 18
	lw	t0, -56(sp)	! block 18
	sw	t0, -88(sp)	! block 18
	li	t0, 0	! block 18
	sw	t0, -92(sp)	! block 18
loop.18112:
	lw	t0, -72(sp)	! block 30
	slli	t1, t0, 2	! block 30
	lw	t0, -84(sp)	! block 30
	add	t0, t0, t1	! block 30
	lw	t3, 0(t0)	! block 30
	li	t0, 4	! block 30
	sw	t0, -96(sp)	! block 30
	lw	t1, -92(sp)	! block 30
	lw	t0, -96(sp)	! block 30
	blt	t0, t1, bge_else.23879
	lw	t1, 8(t3)	! block 31
	lw	t0, -92(sp)	! block 31
	slli	t0, t0, 2	! block 31
	add	t0, t1, t0	! block 31
	lw	t0, 0(t0)	! block 31
	blt	t0, zero, bge_else.23881
	lw	t1, 8(t3)	! block 33
	lw	t0, -92(sp)	! block 33
	slli	t0, t0, 2	! block 33
	add	t0, t1, t0	! block 33
	lw	t1, 0(t0)	! block 33
	lw	t0, -72(sp)	! block 33
	slli	t2, t0, 2	! block 33
	lw	t0, -80(sp)	! block 33
	add	t0, t0, t2	! block 33
	lw	t0, 0(t0)	! block 33
	lw	t2, 8(t0)	! block 33
	lw	t0, -92(sp)	! block 33
	slli	t0, t0, 2	! block 33
	add	t0, t2, t0	! block 33
	lw	t0, 0(t0)	! block 33
	bne	t0, t1, beq_else.23883
	lw	t0, -72(sp)	! block 35
	slli	t2, t0, 2	! block 35
	lw	t0, -88(sp)	! block 35
	add	t0, t0, t2	! block 35
	lw	t0, 0(t0)	! block 35
	lw	t2, 8(t0)	! block 35
	lw	t0, -92(sp)	! block 35
	slli	t0, t0, 2	! block 35
	add	t0, t2, t0	! block 35
	lw	t0, 0(t0)	! block 35
	bne	t0, t1, beq_else.23885
	lw	t0, -72(sp)	! block 37
	subi	t0, t0, 1	! block 37
	slli	t2, t0, 2	! block 37
	lw	t0, -84(sp)	! block 37
	add	t0, t0, t2	! block 37
	lw	t0, 0(t0)	! block 37
	lw	t2, 8(t0)	! block 37
	lw	t0, -92(sp)	! block 37
	slli	t0, t0, 2	! block 37
	add	t0, t2, t0	! block 37
	lw	t0, 0(t0)	! block 37
	bne	t0, t1, beq_else.23887
	lw	t0, -72(sp)	! block 39
	addi	t0, t0, 1	! block 39
	slli	t2, t0, 2	! block 39
	lw	t0, -84(sp)	! block 39
	add	t0, t0, t2	! block 39
	lw	t0, 0(t0)	! block 39
	lw	t2, 8(t0)	! block 39
	lw	t0, -92(sp)	! block 39
	slli	t0, t0, 2	! block 39
	add	t0, t2, t0	! block 39
	lw	t0, 0(t0)	! block 39
	bne	t0, t1, beq_else.23889
	li	t0, 1	! block 41
	jal	zero, beq_cont.23890
beq_else.23889:
	li	t0, 0	! block 42
beq_cont.23890:
	jal	zero, beq_cont.23888
beq_else.23887:
	li	t0, 0	! block 40
beq_cont.23888:
	jal	zero, beq_cont.23886
beq_else.23885:
	li	t0, 0	! block 38
beq_cont.23886:
	jal	zero, beq_cont.23884
beq_else.23883:
	li	t0, 0	! block 36
beq_cont.23884:
	bne	t0, zero, beq_else.23891
	sw	t3, -100(sp)	! block 47
	lw	t0, -92(sp)	! block 47
	sw	t0, -104(sp)	! block 47
loop.18136:
	lw	t1, -104(sp)	! block 49
	lw	t0, -96(sp)	! block 49
	blt	t0, t1, bge_else.23893
	lw	t0, -100(sp)	! block 50
	lw	t1, 8(t0)	! block 50
	lw	t0, -104(sp)	! block 50
	slli	t0, t0, 2	! block 50
	add	t0, t1, t0	! block 50
	lw	t0, 0(t0)	! block 50
	blt	t0, zero, bge_else.23895
	lw	t0, -100(sp)	! block 52
	lw	t1, 12(t0)	! block 52
	lw	t0, -104(sp)	! block 52
	slli	t0, t0, 2	! block 52
	add	t0, t1, t0	! block 52
	lw	t0, 0(t0)	! block 52
	bne	t0, zero, beq_else.23897
	jal	zero, beq_cont.23898
beq_else.23897:
	lw	t0, -100(sp)	! block 55
	lw	t2, 20(t0)	! block 55
	lw	t0, -100(sp)	! block 55
	lw	t1, 28(t0)	! block 55
	lw	t0, -100(sp)	! block 55
	lw	t3, 4(t0)	! block 55
	lw	t0, -100(sp)	! block 55
	lw	t0, 16(t0)	! block 55
	sw	t0, -108(sp)	! block 55
	lw	t0, -104(sp)	! block 55
	slli	t0, t0, 2	! block 55
	add	t0, t2, t0	! block 55
	lw	t2, 0(t0)	! block 55
	flw	f0, 0(t2)	! block 55
	lw	t0, -28(sp)	! block 55
	fsw	f0, 0(t0)	! block 55
	flw	f0, 4(t2)	! block 55
	lw	t0, -28(sp)	! block 55
	fsw	f0, 4(t0)	! block 55
	flw	f0, 8(t2)	! block 55
	lw	t0, -28(sp)	! block 55
	fsw	f0, 8(t0)	! block 55
	lw	t0, -100(sp)	! block 55
	lw	t0, 24(t0)	! block 55
	lw	t0, 0(t0)	! block 55
	lw	t2, -104(sp)	! block 55
	slli	t2, t2, 2	! block 55
	add	t1, t1, t2	! block 55
	lw	t1, 0(t1)	! block 55
	lw	t2, -104(sp)	! block 55
	slli	t2, t2, 2	! block 55
	add	t2, t3, t2	! block 55
	lw	t2, 0(t2)	! block 55
	lw	t6, -16(sp)	! block 55
	subi	sp, sp, 112	! block 55
	sw	ra, 0(sp)	! block 55
	lw	tmp, 0(t6)	! block 55
	jalr	ra, tmp, 0	! block 55
	lw	ra, 0(sp)	! block 55
	addi	sp, sp, 112	! block 55
	lw	t0, -104(sp)	! block 55
	slli	t1, t0, 2	! block 55
	lw	t0, -108(sp)	! block 55
	add	t0, t0, t1	! block 55
	lw	t1, 0(t0)	! block 55
	lw	t0, -20(sp)	! block 55
	flw	f0, 0(t0)	! block 55
	flw	f1, 0(t1)	! block 55
	lw	t0, -28(sp)	! block 55
	flw	f2, 0(t0)	! block 55
	fmul	f1, f1, f2	! block 55
	fadd	f0, f0, f1	! block 55
	lw	t0, -20(sp)	! block 55
	fsw	f0, 0(t0)	! block 55
	lw	t0, -20(sp)	! block 55
	flw	f0, 4(t0)	! block 55
	flw	f1, 4(t1)	! block 55
	lw	t0, -28(sp)	! block 55
	flw	f2, 4(t0)	! block 55
	fmul	f1, f1, f2	! block 55
	fadd	f0, f0, f1	! block 55
	lw	t0, -20(sp)	! block 55
	fsw	f0, 4(t0)	! block 55
	lw	t0, -20(sp)	! block 55
	flw	f0, 8(t0)	! block 55
	flw	f1, 8(t1)	! block 55
	lw	t0, -28(sp)	! block 55
	flw	f2, 8(t0)	! block 55
	fmul	f1, f1, f2	! block 55
	fadd	f0, f0, f1	! block 55
	lw	t0, -20(sp)	! block 55
	fsw	f0, 8(t0)	! block 55
beq_cont.23898:
	lw	t0, -104(sp)	! block 56
	addi	t0, t0, 1	! block 56
	lw	t1, -100(sp)	! block 56
	sw	t1, -100(sp)	! block 56
	sw	t0, -104(sp)	! block 56
	beq zero, zero, 	loop.18136
	jal	zero, bge_cont.23896
bge_else.23895:
bge_cont.23896:
	jal	zero, bge_cont.23894
bge_else.23893:
bge_cont.23894:
	jal	zero, beq_cont.23892
beq_else.23891:
	lw	t1, 12(t3)	! block 48
	lw	t0, -92(sp)	! block 48
	slli	t0, t0, 2	! block 48
	add	t0, t1, t0	! block 48
	lw	t0, 0(t0)	! block 48
	bne	t0, zero, beq_else.23899
	jal	zero, beq_cont.23900
beq_else.23899:
	lw	t6, -32(sp)	! block 61
	lw	t0, -72(sp)	! block 61
	lw	t1, -80(sp)	! block 61
	lw	t2, -84(sp)	! block 61
	lw	t3, -88(sp)	! block 61
	lw	t4, -92(sp)	! block 61
	subi	sp, sp, 112	! block 61
	sw	ra, 0(sp)	! block 61
	lw	tmp, 0(t6)	! block 61
	jalr	ra, tmp, 0	! block 61
	lw	ra, 0(sp)	! block 61
	addi	sp, sp, 112	! block 61
beq_cont.23900:
	lw	t0, -92(sp)	! block 62
	addi	t2, t0, 1	! block 62
	lw	t5, -72(sp)	! block 62
	lw	t4, -76(sp)	! block 62
	lw	t3, -80(sp)	! block 62
	lw	t0, -84(sp)	! block 62
	lw	t1, -88(sp)	! block 62
	sw	t5, -72(sp)	! block 62
	sw	t4, -76(sp)	! block 62
	sw	t3, -80(sp)	! block 62
	sw	t0, -84(sp)	! block 62
	sw	t1, -88(sp)	! block 62
	sw	t2, -92(sp)	! block 62
	beq zero, zero, 	loop.18112
beq_cont.23892:
	jal	zero, bge_cont.23882
bge_else.23881:
bge_cont.23882:
	jal	zero, bge_cont.23880
bge_else.23879:
bge_cont.23880:
beq_cont.23872:
	li	t1, 3	! block 67
	lw	t0, -60(sp)	! block 67
	bne	t0, t1, beq_else.23901
	lw	t0, -20(sp)	! block 68
	flw	f0, 0(t0)	! block 68
	ftoi	t0, f0	! block 68
	li	t1, 255	! block 68
	blt	t1, t0, bge_else.23903
	blt	t0, zero, bge_else.23905
	jal	zero, bge_cont.23906
bge_else.23905:
	li	t0, 0	! block 73
bge_cont.23906:
	jal	zero, bge_cont.23904
bge_else.23903:
	li	t0, 255	! block 71
bge_cont.23904:
	li	t1, 0	! block 75
	mv	t2, t0	! block 75
	li	t0, 0	! block 75
loop.18179:
	li	t3, 100	! block 76
	blt	t2, t3, bge_else.23907
	addi	t1, t1, 1	! block 77
	subi	t0, t2, 100	! block 77
	mv	t2, t0	! block 77
	li	t0, 1	! block 77
	beq zero, zero, 	loop.18179
	jal	zero, bge_cont.23908
bge_else.23907:
	blt	zero, t1, bge_else.23909
	jal	zero, bge_cont.23910
bge_else.23909:
	addi	t1, t1, 48	! block 80
	print_char	t1	! block 80
bge_cont.23910:
	li	t1, 0	! block 81
loop.18180:
	li	t3, 10	! block 82
	blt	t2, t3, bge_else.23911
	addi	t1, t1, 1	! block 83
	subi	t2, t2, 10	! block 83
	beq zero, zero, 	loop.18180
	jal	zero, bge_cont.23912
bge_else.23911:
	bne	t0, zero, beq_else.23913
	blt	zero, t1, bge_else.23915
	jal	zero, bge_cont.23916
bge_else.23915:
	addi	t0, t1, 48	! block 88
	print_char	t0	! block 88
bge_cont.23916:
	jal	zero, beq_cont.23914
beq_else.23913:
	addi	t0, t1, 48	! block 86
	print_char	t0	! block 86
beq_cont.23914:
	addi	t0, t2, 48	! block 90
	print_char	t0	! block 90
bge_cont.23912:
bge_cont.23908:
	li	t0, 32	! block 94
	print_char	t0	! block 94
	lw	t0, -20(sp)	! block 94
	flw	f0, 4(t0)	! block 94
	ftoi	t0, f0	! block 94
	li	t1, 255	! block 94
	blt	t1, t0, bge_else.23917
	blt	t0, zero, bge_else.23919
	jal	zero, bge_cont.23920
bge_else.23919:
	li	t0, 0	! block 98
bge_cont.23920:
	jal	zero, bge_cont.23918
bge_else.23917:
	li	t0, 255	! block 96
bge_cont.23918:
	li	t1, 0	! block 100
	mv	t2, t0	! block 100
	li	t0, 0	! block 100
loop.18188:
	li	t3, 100	! block 101
	blt	t2, t3, bge_else.23921
	addi	t1, t1, 1	! block 102
	subi	t0, t2, 100	! block 102
	mv	t2, t0	! block 102
	li	t0, 1	! block 102
	beq zero, zero, 	loop.18188
	jal	zero, bge_cont.23922
bge_else.23921:
	blt	zero, t1, bge_else.23923
	jal	zero, bge_cont.23924
bge_else.23923:
	addi	t1, t1, 48	! block 105
	print_char	t1	! block 105
bge_cont.23924:
	li	t1, 0	! block 106
loop.18189:
	li	t3, 10	! block 107
	blt	t2, t3, bge_else.23925
	addi	t1, t1, 1	! block 108
	subi	t2, t2, 10	! block 108
	beq zero, zero, 	loop.18189
	jal	zero, bge_cont.23926
bge_else.23925:
	bne	t0, zero, beq_else.23927
	blt	zero, t1, bge_else.23929
	jal	zero, bge_cont.23930
bge_else.23929:
	addi	t0, t1, 48	! block 113
	print_char	t0	! block 113
bge_cont.23930:
	jal	zero, beq_cont.23928
beq_else.23927:
	addi	t0, t1, 48	! block 111
	print_char	t0	! block 111
beq_cont.23928:
	addi	t0, t2, 48	! block 115
	print_char	t0	! block 115
bge_cont.23926:
bge_cont.23922:
	li	t0, 32	! block 119
	print_char	t0	! block 119
	lw	t0, -20(sp)	! block 119
	flw	f0, 8(t0)	! block 119
	ftoi	t0, f0	! block 119
	li	t1, 255	! block 119
	blt	t1, t0, bge_else.23931
	blt	t0, zero, bge_else.23933
	jal	zero, bge_cont.23934
bge_else.23933:
	li	t0, 0	! block 123
bge_cont.23934:
	jal	zero, bge_cont.23932
bge_else.23931:
	li	t0, 255	! block 121
bge_cont.23932:
	li	t1, 0	! block 125
	mv	t2, t0	! block 125
	li	t0, 0	! block 125
loop.18197:
	li	t3, 100	! block 126
	blt	t2, t3, bge_else.23935
	addi	t1, t1, 1	! block 127
	subi	t0, t2, 100	! block 127
	mv	t2, t0	! block 127
	li	t0, 1	! block 127
	beq zero, zero, 	loop.18197
	jal	zero, bge_cont.23936
bge_else.23935:
	blt	zero, t1, bge_else.23937
	jal	zero, bge_cont.23938
bge_else.23937:
	addi	t1, t1, 48	! block 130
	print_char	t1	! block 130
bge_cont.23938:
	li	t1, 0	! block 131
loop.18198:
	li	t3, 10	! block 132
	blt	t2, t3, bge_else.23939
	addi	t1, t1, 1	! block 133
	subi	t2, t2, 10	! block 133
	beq zero, zero, 	loop.18198
	jal	zero, bge_cont.23940
bge_else.23939:
	bne	t0, zero, beq_else.23941
	blt	zero, t1, bge_else.23943
	jal	zero, bge_cont.23944
bge_else.23943:
	addi	t0, t1, 48	! block 138
	print_char	t0	! block 138
bge_cont.23944:
	jal	zero, beq_cont.23942
beq_else.23941:
	addi	t0, t1, 48	! block 136
	print_char	t0	! block 136
beq_cont.23942:
	addi	t0, t2, 48	! block 140
	print_char	t0	! block 140
bge_cont.23940:
bge_cont.23936:
	li	t0, 10	! block 144
	print_char	t0	! block 144
	jal	zero, beq_cont.23902
beq_else.23901:
	lw	t0, -20(sp)	! block 69
	flw	f0, 0(t0)	! block 69
	ftoi	t0, f0	! block 69
	li	t1, 255	! block 69
	blt	t1, t0, bge_else.23945
	blt	t0, zero, bge_else.23947
	jal	zero, bge_cont.23948
bge_else.23947:
	li	t0, 0	! block 148
bge_cont.23948:
	jal	zero, bge_cont.23946
bge_else.23945:
	li	t0, 255	! block 146
bge_cont.23946:
	print_char	t0	! block 150
	lw	t0, -20(sp)	! block 150
	flw	f0, 4(t0)	! block 150
	ftoi	t0, f0	! block 150
	li	t1, 255	! block 150
	blt	t1, t0, bge_else.23949
	blt	t0, zero, bge_else.23951
	jal	zero, bge_cont.23952
bge_else.23951:
	li	t0, 0	! block 154
bge_cont.23952:
	jal	zero, bge_cont.23950
bge_else.23949:
	li	t0, 255	! block 152
bge_cont.23950:
	print_char	t0	! block 156
	lw	t0, -20(sp)	! block 156
	flw	f0, 8(t0)	! block 156
	ftoi	t0, f0	! block 156
	li	t1, 255	! block 156
	blt	t1, t0, bge_else.23953
	blt	t0, zero, bge_else.23955
	jal	zero, bge_cont.23956
bge_else.23955:
	li	t0, 0	! block 160
bge_cont.23956:
	jal	zero, bge_cont.23954
bge_else.23953:
	li	t0, 255	! block 158
bge_cont.23954:
	print_char	t0	! block 162
beq_cont.23902:
	lw	t0, -40(sp)	! block 163
	addi	t0, t0, 1	! block 163
	mv	t5, t0	! block 163
	lw	t4, -44(sp)	! block 163
	lw	t3, -48(sp)	! block 163
	lw	t0, -52(sp)	! block 163
	lw	t1, -56(sp)	! block 163
	lw	t2, -60(sp)	! block 163
	sw	t5, -40(sp)	! block 163
	sw	t4, -44(sp)	! block 163
	sw	t3, -48(sp)	! block 163
	sw	t0, -52(sp)	! block 163
	sw	t1, -56(sp)	! block 163
	sw	t2, -60(sp)	! block 163
	beq zero, zero, 	loop.18101
create_pixel.2946:
	li	t0, 3	! block 1
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	sw	t0, -4(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	mv	t1, t0	! block 1
	li	t0, 5	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	sw	t0, -8(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	lw	t1, -8(sp)	! block 1
	sw	t0, 4(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	lw	t1, -8(sp)	! block 1
	sw	t0, 8(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	lw	t1, -8(sp)	! block 1
	sw	t0, 12(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	lw	t1, -8(sp)	! block 1
	sw	t0, 16(t1)	! block 1
	li	t0, 5	! block 1
	mv	t1, zero	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	sw	t0, -12(sp)	! block 1
	li	t0, 5	! block 1
	mv	t1, zero	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	sw	t0, -16(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	mv	t1, t0	! block 1
	li	t0, 5	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	sw	t0, -20(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	lw	t1, -20(sp)	! block 1
	sw	t0, 4(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	lw	t1, -20(sp)	! block 1
	sw	t0, 8(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	lw	t1, -20(sp)	! block 1
	sw	t0, 12(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	lw	t1, -20(sp)	! block 1
	sw	t0, 16(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	mv	t1, t0	! block 1
	li	t0, 5	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	sw	t0, -24(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	lw	t1, -24(sp)	! block 1
	sw	t0, 4(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	lw	t1, -24(sp)	! block 1
	sw	t0, 8(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	lw	t1, -24(sp)	! block 1
	sw	t0, 12(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	lw	t1, -24(sp)	! block 1
	sw	t0, 16(t1)	! block 1
	li	t0, 1	! block 1
	mv	t1, zero	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	sw	t0, -28(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	mv	t1, t0	! block 1
	li	t0, 5	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	sw	t0, -32(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	lw	t1, -32(sp)	! block 1
	sw	t0, 4(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	lw	t1, -32(sp)	! block 1
	sw	t0, 8(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	lw	t1, -32(sp)	! block 1
	sw	t0, 12(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	lw	t1, -32(sp)	! block 1
	sw	t0, 16(t1)	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 32	! block 1
	lw	t1, -32(sp)	! block 1
	sw	t1, 28(t0)	! block 1
	lw	t1, -28(sp)	! block 1
	sw	t1, 24(t0)	! block 1
	lw	t1, -24(sp)	! block 1
	sw	t1, 20(t0)	! block 1
	lw	t1, -20(sp)	! block 1
	sw	t1, 16(t0)	! block 1
	lw	t1, -16(sp)	! block 1
	sw	t1, 12(t0)	! block 1
	lw	t1, -12(sp)	! block 1
	sw	t1, 8(t0)	! block 1
	lw	t1, -8(sp)	! block 1
	sw	t1, 4(t0)	! block 1
	lw	t1, -4(sp)	! block 1
	sw	t1, 0(t0)	! block 1
	ret
calc_dirvec.2958:
	mv	t3, t0	! block 1
	flw	f4, 40(t6)	! block 1
	fsw	f4, -4(sp)	! block 1
	lw	t0, 36(t6)	! block 1
	sw	t0, -8(sp)	! block 1
	flw	f4, 32(t6)	! block 1
	fsw	f4, -12(sp)	! block 1
	flw	f4, 24(t6)	! block 1
	fsw	f4, -16(sp)	! block 1
	flw	f4, 16(t6)	! block 1
	fsw	f4, -20(sp)	! block 1
	lw	t0, 8(t6)	! block 1
	sw	t0, -24(sp)	! block 1
	lw	t0, 4(t6)	! block 1
	sw	t0, -28(sp)	! block 1
	sw	t3, -32(sp)	! block 1
	fsw	f2, -36(sp)	! block 1
	fsw	f3, -40(sp)	! block 1
	sw	t1, -44(sp)	! block 1
	sw	t2, -48(sp)	! block 1
loop.18292:
	li	t1, 5	! block 2
	lw	t0, -32(sp)	! block 2
	blt	t0, t1, bge_else.23957
	fsqr	f2, f0	! block 3
	fsqr	f3, f1	! block 3
	fadd	f2, f2, f3	! block 3
	la	tmp, l.16399
	flw	f3, 0(tmp)	! block 3
	fadd	f2, f2, f3	! block 3
	fsqrt	f2, f2	! block 3
	finv	f3, f2	! block 3
	fmul	f4, f0, f3	! block 3
	finv	f0, f2	! block 3
	fmul	f3, f1, f0	! block 3
	la	tmp, l.16399
	flw	f0, 0(tmp)	! block 3
	finv	f1, f2	! block 3
	fmul	f5, f0, f1	! block 3
	lw	t0, -44(sp)	! block 3
	slli	t1, t0, 2	! block 3
	lw	t0, -24(sp)	! block 3
	add	t0, t0, t1	! block 3
	lw	t1, 0(t0)	! block 3
	lw	t0, -48(sp)	! block 3
	slli	t0, t0, 2	! block 3
	add	t0, t1, t0	! block 3
	lw	t0, 0(t0)	! block 3
	lw	t0, 0(t0)	! block 3
	fsw	f4, 0(t0)	! block 3
	fsw	f3, 4(t0)	! block 3
	fsw	f5, 8(t0)	! block 3
	lw	t0, -48(sp)	! block 3
	addi	t0, t0, 40	! block 3
	slli	t0, t0, 2	! block 3
	add	t0, t1, t0	! block 3
	lw	t0, 0(t0)	! block 3
	lw	t0, 0(t0)	! block 3
	fneg	f0, f3	! block 3
	fsw	f4, 0(t0)	! block 3
	fsw	f5, 4(t0)	! block 3
	fsw	f0, 8(t0)	! block 3
	lw	t0, -48(sp)	! block 3
	addi	t0, t0, 80	! block 3
	slli	t0, t0, 2	! block 3
	add	t0, t1, t0	! block 3
	lw	t0, 0(t0)	! block 3
	lw	t0, 0(t0)	! block 3
	fneg	f0, f4	! block 3
	fneg	f1, f3	! block 3
	fsw	f5, 0(t0)	! block 3
	fsw	f0, 4(t0)	! block 3
	fsw	f1, 8(t0)	! block 3
	lw	t0, -48(sp)	! block 3
	addi	t0, t0, 1	! block 3
	slli	t0, t0, 2	! block 3
	add	t0, t1, t0	! block 3
	lw	t0, 0(t0)	! block 3
	lw	t0, 0(t0)	! block 3
	fneg	f0, f4	! block 3
	fneg	f1, f3	! block 3
	fneg	f2, f5	! block 3
	fsw	f0, 0(t0)	! block 3
	fsw	f1, 4(t0)	! block 3
	fsw	f2, 8(t0)	! block 3
	lw	t0, -48(sp)	! block 3
	addi	t0, t0, 41	! block 3
	slli	t0, t0, 2	! block 3
	add	t0, t1, t0	! block 3
	lw	t0, 0(t0)	! block 3
	lw	t0, 0(t0)	! block 3
	fneg	f0, f4	! block 3
	fneg	f1, f5	! block 3
	fsw	f0, 0(t0)	! block 3
	fsw	f1, 4(t0)	! block 3
	fsw	f3, 8(t0)	! block 3
	lw	t0, -48(sp)	! block 3
	addi	t0, t0, 81	! block 3
	slli	t0, t0, 2	! block 3
	add	t0, t1, t0	! block 3
	lw	t0, 0(t0)	! block 3
	lw	t0, 0(t0)	! block 3
	fneg	f0, f5	! block 3
	fsw	f0, 0(t0)	! block 3
	fsw	f4, 4(t0)	! block 3
	fsw	f3, 8(t0)	! block 3
	ret
bge_else.23957:
	fmul	f0, f1, f1	! block 4
	la	tmp, l.17537
	flw	f1, 0(tmp)	! block 4
	fadd	f0, f0, f1	! block 4
	fsqrt	f0, f0	! block 4
	fsw	f0, -52(sp)	! block 4
	la	tmp, l.16399
	flw	f2, 0(tmp)	! block 4
	flw	f0, -52(sp)	! block 4
	finv	f0, f0	! block 4
	fmul	f6, f2, f0	! block 4
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 4
	fless	t0, f0, f6	! block 4
	bne	t0, zero, beq_else.23958
	fneg	f6, f6	! block 5
	la	tmp, l.16418
	flw	f0, 0(tmp)	! block 5
	fless	t0, f6, f0	! block 5
	bne	t0, zero, beq_else.23960
	finv	f0, f6	! block 7
	fmul	f6, f2, f0	! block 7
	fmul	f8, f6, f6	! block 7
	la	tmp, l.16422
	flw	f7, 0(tmp)	! block 7
	la	tmp, l.16423
	flw	f0, 0(tmp)	! block 7
	la	tmp, l.16424
	flw	f1, 0(tmp)	! block 7
	la	tmp, l.16425
	flw	f3, 0(tmp)	! block 7
	la	tmp, l.16426
	flw	f4, 0(tmp)	! block 7
	la	tmp, l.16427
	flw	f5, 0(tmp)	! block 7
	fmul	f5, f5, f8	! block 7
	fsub	f4, f4, f5	! block 7
	fmul	f4, f4, f8	! block 7
	fsub	f3, f3, f4	! block 7
	fmul	f3, f3, f8	! block 7
	fsub	f1, f1, f3	! block 7
	fmul	f1, f1, f8	! block 7
	fsub	f0, f0, f1	! block 7
	fmul	f0, f0, f8	! block 7
	fsub	f0, f7, f0	! block 7
	fmul	f0, f0, f8	! block 7
	fsub	f0, f2, f0	! block 7
	fmul	f1, f6, f0	! block 7
	flw	f0, -16(sp)	! block 7
	fsub	f0, f0, f1	! block 7
	jal	zero, beq_cont.23961
beq_else.23960:
	la	tmp, l.16420
	flw	f0, 0(tmp)	! block 8
	fless	t0, f6, f0	! block 8
	bne	t0, zero, beq_else.23962
	fsub	f0, f6, f2	! block 9
	fadd	f1, f6, f2	! block 9
	finv	f1, f1	! block 9
	fmul	f6, f0, f1	! block 9
	fmul	f8, f6, f6	! block 9
	la	tmp, l.16422
	flw	f7, 0(tmp)	! block 9
	la	tmp, l.16423
	flw	f0, 0(tmp)	! block 9
	la	tmp, l.16424
	flw	f1, 0(tmp)	! block 9
	la	tmp, l.16425
	flw	f3, 0(tmp)	! block 9
	la	tmp, l.16426
	flw	f4, 0(tmp)	! block 9
	la	tmp, l.16427
	flw	f5, 0(tmp)	! block 9
	fmul	f5, f5, f8	! block 9
	fsub	f4, f4, f5	! block 9
	fmul	f4, f4, f8	! block 9
	fsub	f3, f3, f4	! block 9
	fmul	f3, f3, f8	! block 9
	fsub	f1, f1, f3	! block 9
	fmul	f1, f1, f8	! block 9
	fsub	f0, f0, f1	! block 9
	fmul	f0, f0, f8	! block 9
	fsub	f0, f7, f0	! block 9
	fmul	f0, f0, f8	! block 9
	fsub	f0, f2, f0	! block 9
	fmul	f1, f6, f0	! block 9
	flw	f0, -12(sp)	! block 9
	fadd	f0, f1, f0	! block 9
	jal	zero, beq_cont.23963
beq_else.23962:
	fmul	f8, f6, f6	! block 10
	la	tmp, l.16422
	flw	f7, 0(tmp)	! block 10
	la	tmp, l.16423
	flw	f0, 0(tmp)	! block 10
	la	tmp, l.16424
	flw	f1, 0(tmp)	! block 10
	la	tmp, l.16425
	flw	f3, 0(tmp)	! block 10
	la	tmp, l.16426
	flw	f4, 0(tmp)	! block 10
	la	tmp, l.16427
	flw	f5, 0(tmp)	! block 10
	fmul	f5, f5, f8	! block 10
	fsub	f4, f4, f5	! block 10
	fmul	f4, f4, f8	! block 10
	fsub	f3, f3, f4	! block 10
	fmul	f3, f3, f8	! block 10
	fsub	f1, f1, f3	! block 10
	fmul	f1, f1, f8	! block 10
	fsub	f0, f0, f1	! block 10
	fmul	f0, f0, f8	! block 10
	fsub	f0, f7, f0	! block 10
	fmul	f0, f0, f8	! block 10
	fsub	f0, f2, f0	! block 10
	fmul	f0, f6, f0	! block 10
beq_cont.23963:
beq_cont.23961:
	fneg	f1, f0	! block 12
	jal	zero, beq_cont.23959
beq_else.23958:
	la	tmp, l.16418
	flw	f0, 0(tmp)	! block 6
	fless	t0, f6, f0	! block 6
	bne	t0, zero, beq_else.23964
	finv	f0, f6	! block 13
	fmul	f6, f2, f0	! block 13
	fmul	f8, f6, f6	! block 13
	la	tmp, l.16422
	flw	f7, 0(tmp)	! block 13
	la	tmp, l.16423
	flw	f0, 0(tmp)	! block 13
	la	tmp, l.16424
	flw	f1, 0(tmp)	! block 13
	la	tmp, l.16425
	flw	f3, 0(tmp)	! block 13
	la	tmp, l.16426
	flw	f4, 0(tmp)	! block 13
	la	tmp, l.16427
	flw	f5, 0(tmp)	! block 13
	fmul	f5, f5, f8	! block 13
	fsub	f4, f4, f5	! block 13
	fmul	f4, f4, f8	! block 13
	fsub	f3, f3, f4	! block 13
	fmul	f3, f3, f8	! block 13
	fsub	f1, f1, f3	! block 13
	fmul	f1, f1, f8	! block 13
	fsub	f0, f0, f1	! block 13
	fmul	f0, f0, f8	! block 13
	fsub	f0, f7, f0	! block 13
	fmul	f0, f0, f8	! block 13
	fsub	f0, f2, f0	! block 13
	fmul	f1, f6, f0	! block 13
	flw	f0, -16(sp)	! block 13
	fsub	f1, f0, f1	! block 13
	jal	zero, beq_cont.23965
beq_else.23964:
	la	tmp, l.16420
	flw	f0, 0(tmp)	! block 14
	fless	t0, f6, f0	! block 14
	bne	t0, zero, beq_else.23966
	fsub	f0, f6, f2	! block 15
	fadd	f1, f2, f6	! block 15
	finv	f1, f1	! block 15
	fmul	f6, f0, f1	! block 15
	fmul	f8, f6, f6	! block 15
	la	tmp, l.16422
	flw	f7, 0(tmp)	! block 15
	la	tmp, l.16423
	flw	f0, 0(tmp)	! block 15
	la	tmp, l.16424
	flw	f1, 0(tmp)	! block 15
	la	tmp, l.16425
	flw	f3, 0(tmp)	! block 15
	la	tmp, l.16426
	flw	f4, 0(tmp)	! block 15
	la	tmp, l.16427
	flw	f5, 0(tmp)	! block 15
	fmul	f5, f5, f8	! block 15
	fsub	f4, f4, f5	! block 15
	fmul	f4, f4, f8	! block 15
	fsub	f3, f3, f4	! block 15
	fmul	f3, f3, f8	! block 15
	fsub	f1, f1, f3	! block 15
	fmul	f1, f1, f8	! block 15
	fsub	f0, f0, f1	! block 15
	fmul	f0, f0, f8	! block 15
	fsub	f0, f7, f0	! block 15
	fmul	f0, f0, f8	! block 15
	fsub	f0, f2, f0	! block 15
	fmul	f1, f6, f0	! block 15
	flw	f0, -12(sp)	! block 15
	fadd	f1, f1, f0	! block 15
	jal	zero, beq_cont.23967
beq_else.23966:
	fmul	f8, f6, f6	! block 16
	la	tmp, l.16422
	flw	f7, 0(tmp)	! block 16
	la	tmp, l.16423
	flw	f0, 0(tmp)	! block 16
	la	tmp, l.16424
	flw	f1, 0(tmp)	! block 16
	la	tmp, l.16425
	flw	f3, 0(tmp)	! block 16
	la	tmp, l.16426
	flw	f4, 0(tmp)	! block 16
	la	tmp, l.16427
	flw	f5, 0(tmp)	! block 16
	fmul	f5, f5, f8	! block 16
	fsub	f4, f4, f5	! block 16
	fmul	f4, f4, f8	! block 16
	fsub	f3, f3, f4	! block 16
	fmul	f3, f3, f8	! block 16
	fsub	f1, f1, f3	! block 16
	fmul	f1, f1, f8	! block 16
	fsub	f0, f0, f1	! block 16
	fmul	f0, f0, f8	! block 16
	fsub	f0, f7, f0	! block 16
	fmul	f0, f0, f8	! block 16
	fsub	f0, f2, f0	! block 16
	fmul	f1, f0, f6	! block 16
beq_cont.23967:
beq_cont.23965:
beq_cont.23959:
	flw	f0, -36(sp)	! block 19
	fmul	f0, f0, f1	! block 19
	fsw	f0, -56(sp)	! block 19
	flw	f1, -20(sp)	! block 19
	flw	f0, -56(sp)	! block 19
	fmul	f0, f0, f1	! block 19
	floor	f1, f0	! block 19
	flw	f0, -4(sp)	! block 19
	fmul	f1, f1, f0	! block 19
	flw	f0, -56(sp)	! block 19
	fsub	f0, f0, f1	! block 19
	la	tmp, l.16434
	flw	f1, 0(tmp)	! block 19
	fless	t0, f1, f0	! block 19
	bne	t0, zero, beq_else.23968
	flw	f1, -4(sp)	! block 20
	fadd	f0, f0, f1	! block 20
	jal	zero, beq_cont.23969
beq_else.23968:
beq_cont.23969:
	lw	t6, -8(sp)	! block 22
	subi	sp, sp, 64	! block 22
	sw	ra, 0(sp)	! block 22
	lw	tmp, 0(t6)	! block 22
	jalr	ra, tmp, 0	! block 22
	lw	ra, 0(sp)	! block 22
	addi	sp, sp, 64	! block 22
	fsw	f0, -60(sp)	! block 22
	flw	f1, -20(sp)	! block 22
	flw	f0, -56(sp)	! block 22
	fmul	f0, f0, f1	! block 22
	floor	f1, f0	! block 22
	flw	f0, -4(sp)	! block 22
	fmul	f1, f1, f0	! block 22
	flw	f0, -56(sp)	! block 22
	fsub	f0, f0, f1	! block 22
	la	tmp, l.16434
	flw	f1, 0(tmp)	! block 22
	fless	t0, f1, f0	! block 22
	bne	t0, zero, beq_else.23970
	flw	f1, -4(sp)	! block 23
	fadd	f0, f0, f1	! block 23
	jal	zero, beq_cont.23971
beq_else.23970:
beq_cont.23971:
	lw	t6, -28(sp)	! block 25
	subi	sp, sp, 64	! block 25
	sw	ra, 0(sp)	! block 25
	lw	tmp, 0(t6)	! block 25
	jalr	ra, tmp, 0	! block 25
	lw	ra, 0(sp)	! block 25
	addi	sp, sp, 64	! block 25
	finv	f1, f0	! block 25
	flw	f0, -60(sp)	! block 25
	fmul	f1, f0, f1	! block 25
	flw	f0, -52(sp)	! block 25
	fmul	f0, f0, f1	! block 25
	fsw	f0, -64(sp)	! block 25
	lw	t0, -32(sp)	! block 25
	addi	t0, t0, 1	! block 25
	sw	t0, -68(sp)	! block 25
	flw	f0, -64(sp)	! block 25
	fmul	f0, f0, f0	! block 25
	la	tmp, l.17537
	flw	f1, 0(tmp)	! block 25
	fadd	f0, f0, f1	! block 25
	fsqrt	f0, f0	! block 25
	fsw	f0, -72(sp)	! block 25
	la	tmp, l.16399
	flw	f2, 0(tmp)	! block 25
	flw	f0, -72(sp)	! block 25
	finv	f0, f0	! block 25
	fmul	f6, f2, f0	! block 25
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 25
	fless	t0, f0, f6	! block 25
	bne	t0, zero, beq_else.23972
	fneg	f6, f6	! block 26
	la	tmp, l.16418
	flw	f0, 0(tmp)	! block 26
	fless	t0, f6, f0	! block 26
	bne	t0, zero, beq_else.23974
	finv	f0, f6	! block 28
	fmul	f6, f2, f0	! block 28
	fmul	f8, f6, f6	! block 28
	la	tmp, l.16422
	flw	f7, 0(tmp)	! block 28
	la	tmp, l.16423
	flw	f0, 0(tmp)	! block 28
	la	tmp, l.16424
	flw	f1, 0(tmp)	! block 28
	la	tmp, l.16425
	flw	f3, 0(tmp)	! block 28
	la	tmp, l.16426
	flw	f4, 0(tmp)	! block 28
	la	tmp, l.16427
	flw	f5, 0(tmp)	! block 28
	fmul	f5, f5, f8	! block 28
	fsub	f4, f4, f5	! block 28
	fmul	f4, f4, f8	! block 28
	fsub	f3, f3, f4	! block 28
	fmul	f3, f3, f8	! block 28
	fsub	f1, f1, f3	! block 28
	fmul	f1, f1, f8	! block 28
	fsub	f0, f0, f1	! block 28
	fmul	f0, f0, f8	! block 28
	fsub	f0, f7, f0	! block 28
	fmul	f0, f0, f8	! block 28
	fsub	f0, f2, f0	! block 28
	fmul	f1, f6, f0	! block 28
	flw	f0, -16(sp)	! block 28
	fsub	f0, f0, f1	! block 28
	jal	zero, beq_cont.23975
beq_else.23974:
	la	tmp, l.16420
	flw	f0, 0(tmp)	! block 29
	fless	t0, f6, f0	! block 29
	bne	t0, zero, beq_else.23976
	fsub	f0, f6, f2	! block 30
	fadd	f1, f6, f2	! block 30
	finv	f1, f1	! block 30
	fmul	f6, f0, f1	! block 30
	fmul	f8, f6, f6	! block 30
	la	tmp, l.16422
	flw	f7, 0(tmp)	! block 30
	la	tmp, l.16423
	flw	f0, 0(tmp)	! block 30
	la	tmp, l.16424
	flw	f1, 0(tmp)	! block 30
	la	tmp, l.16425
	flw	f3, 0(tmp)	! block 30
	la	tmp, l.16426
	flw	f4, 0(tmp)	! block 30
	la	tmp, l.16427
	flw	f5, 0(tmp)	! block 30
	fmul	f5, f5, f8	! block 30
	fsub	f4, f4, f5	! block 30
	fmul	f4, f4, f8	! block 30
	fsub	f3, f3, f4	! block 30
	fmul	f3, f3, f8	! block 30
	fsub	f1, f1, f3	! block 30
	fmul	f1, f1, f8	! block 30
	fsub	f0, f0, f1	! block 30
	fmul	f0, f0, f8	! block 30
	fsub	f0, f7, f0	! block 30
	fmul	f0, f0, f8	! block 30
	fsub	f0, f2, f0	! block 30
	fmul	f1, f6, f0	! block 30
	flw	f0, -12(sp)	! block 30
	fadd	f0, f1, f0	! block 30
	jal	zero, beq_cont.23977
beq_else.23976:
	fmul	f8, f6, f6	! block 31
	la	tmp, l.16422
	flw	f7, 0(tmp)	! block 31
	la	tmp, l.16423
	flw	f0, 0(tmp)	! block 31
	la	tmp, l.16424
	flw	f1, 0(tmp)	! block 31
	la	tmp, l.16425
	flw	f3, 0(tmp)	! block 31
	la	tmp, l.16426
	flw	f4, 0(tmp)	! block 31
	la	tmp, l.16427
	flw	f5, 0(tmp)	! block 31
	fmul	f5, f5, f8	! block 31
	fsub	f4, f4, f5	! block 31
	fmul	f4, f4, f8	! block 31
	fsub	f3, f3, f4	! block 31
	fmul	f3, f3, f8	! block 31
	fsub	f1, f1, f3	! block 31
	fmul	f1, f1, f8	! block 31
	fsub	f0, f0, f1	! block 31
	fmul	f0, f0, f8	! block 31
	fsub	f0, f7, f0	! block 31
	fmul	f0, f0, f8	! block 31
	fsub	f0, f2, f0	! block 31
	fmul	f0, f6, f0	! block 31
beq_cont.23977:
beq_cont.23975:
	fneg	f1, f0	! block 33
	jal	zero, beq_cont.23973
beq_else.23972:
	la	tmp, l.16418
	flw	f0, 0(tmp)	! block 27
	fless	t0, f6, f0	! block 27
	bne	t0, zero, beq_else.23978
	finv	f0, f6	! block 34
	fmul	f6, f2, f0	! block 34
	fmul	f8, f6, f6	! block 34
	la	tmp, l.16422
	flw	f7, 0(tmp)	! block 34
	la	tmp, l.16423
	flw	f0, 0(tmp)	! block 34
	la	tmp, l.16424
	flw	f1, 0(tmp)	! block 34
	la	tmp, l.16425
	flw	f3, 0(tmp)	! block 34
	la	tmp, l.16426
	flw	f4, 0(tmp)	! block 34
	la	tmp, l.16427
	flw	f5, 0(tmp)	! block 34
	fmul	f5, f5, f8	! block 34
	fsub	f4, f4, f5	! block 34
	fmul	f4, f4, f8	! block 34
	fsub	f3, f3, f4	! block 34
	fmul	f3, f3, f8	! block 34
	fsub	f1, f1, f3	! block 34
	fmul	f1, f1, f8	! block 34
	fsub	f0, f0, f1	! block 34
	fmul	f0, f0, f8	! block 34
	fsub	f0, f7, f0	! block 34
	fmul	f0, f0, f8	! block 34
	fsub	f0, f2, f0	! block 34
	fmul	f1, f6, f0	! block 34
	flw	f0, -16(sp)	! block 34
	fsub	f1, f0, f1	! block 34
	jal	zero, beq_cont.23979
beq_else.23978:
	la	tmp, l.16420
	flw	f0, 0(tmp)	! block 35
	fless	t0, f6, f0	! block 35
	bne	t0, zero, beq_else.23980
	fsub	f0, f6, f2	! block 36
	fadd	f1, f2, f6	! block 36
	finv	f1, f1	! block 36
	fmul	f6, f0, f1	! block 36
	fmul	f8, f6, f6	! block 36
	la	tmp, l.16422
	flw	f7, 0(tmp)	! block 36
	la	tmp, l.16423
	flw	f0, 0(tmp)	! block 36
	la	tmp, l.16424
	flw	f1, 0(tmp)	! block 36
	la	tmp, l.16425
	flw	f3, 0(tmp)	! block 36
	la	tmp, l.16426
	flw	f4, 0(tmp)	! block 36
	la	tmp, l.16427
	flw	f5, 0(tmp)	! block 36
	fmul	f5, f5, f8	! block 36
	fsub	f4, f4, f5	! block 36
	fmul	f4, f4, f8	! block 36
	fsub	f3, f3, f4	! block 36
	fmul	f3, f3, f8	! block 36
	fsub	f1, f1, f3	! block 36
	fmul	f1, f1, f8	! block 36
	fsub	f0, f0, f1	! block 36
	fmul	f0, f0, f8	! block 36
	fsub	f0, f7, f0	! block 36
	fmul	f0, f0, f8	! block 36
	fsub	f0, f2, f0	! block 36
	fmul	f1, f6, f0	! block 36
	flw	f0, -12(sp)	! block 36
	fadd	f1, f1, f0	! block 36
	jal	zero, beq_cont.23981
beq_else.23980:
	fmul	f8, f6, f6	! block 37
	la	tmp, l.16422
	flw	f7, 0(tmp)	! block 37
	la	tmp, l.16423
	flw	f0, 0(tmp)	! block 37
	la	tmp, l.16424
	flw	f1, 0(tmp)	! block 37
	la	tmp, l.16425
	flw	f3, 0(tmp)	! block 37
	la	tmp, l.16426
	flw	f4, 0(tmp)	! block 37
	la	tmp, l.16427
	flw	f5, 0(tmp)	! block 37
	fmul	f5, f5, f8	! block 37
	fsub	f4, f4, f5	! block 37
	fmul	f4, f4, f8	! block 37
	fsub	f3, f3, f4	! block 37
	fmul	f3, f3, f8	! block 37
	fsub	f1, f1, f3	! block 37
	fmul	f1, f1, f8	! block 37
	fsub	f0, f0, f1	! block 37
	fmul	f0, f0, f8	! block 37
	fsub	f0, f7, f0	! block 37
	fmul	f0, f0, f8	! block 37
	fsub	f0, f2, f0	! block 37
	fmul	f1, f0, f6	! block 37
beq_cont.23981:
beq_cont.23979:
beq_cont.23973:
	flw	f0, -40(sp)	! block 40
	fmul	f0, f0, f1	! block 40
	fsw	f0, -76(sp)	! block 40
	flw	f1, -20(sp)	! block 40
	flw	f0, -76(sp)	! block 40
	fmul	f0, f0, f1	! block 40
	floor	f1, f0	! block 40
	flw	f0, -4(sp)	! block 40
	fmul	f1, f1, f0	! block 40
	flw	f0, -76(sp)	! block 40
	fsub	f0, f0, f1	! block 40
	la	tmp, l.16434
	flw	f1, 0(tmp)	! block 40
	fless	t0, f1, f0	! block 40
	bne	t0, zero, beq_else.23982
	flw	f1, -4(sp)	! block 41
	fadd	f0, f0, f1	! block 41
	jal	zero, beq_cont.23983
beq_else.23982:
beq_cont.23983:
	lw	t6, -8(sp)	! block 43
	subi	sp, sp, 80	! block 43
	sw	ra, 0(sp)	! block 43
	lw	tmp, 0(t6)	! block 43
	jalr	ra, tmp, 0	! block 43
	lw	ra, 0(sp)	! block 43
	addi	sp, sp, 80	! block 43
	fsw	f0, -80(sp)	! block 43
	flw	f1, -20(sp)	! block 43
	flw	f0, -76(sp)	! block 43
	fmul	f0, f0, f1	! block 43
	floor	f1, f0	! block 43
	flw	f0, -4(sp)	! block 43
	fmul	f1, f1, f0	! block 43
	flw	f0, -76(sp)	! block 43
	fsub	f0, f0, f1	! block 43
	la	tmp, l.16434
	flw	f1, 0(tmp)	! block 43
	fless	t0, f1, f0	! block 43
	bne	t0, zero, beq_else.23984
	flw	f1, -4(sp)	! block 44
	fadd	f0, f0, f1	! block 44
	jal	zero, beq_cont.23985
beq_else.23984:
beq_cont.23985:
	lw	t6, -28(sp)	! block 46
	subi	sp, sp, 88	! block 46
	sw	ra, 0(sp)	! block 46
	lw	tmp, 0(t6)	! block 46
	jalr	ra, tmp, 0	! block 46
	lw	ra, 0(sp)	! block 46
	addi	sp, sp, 88	! block 46
	finv	f1, f0	! block 46
	flw	f0, -80(sp)	! block 46
	fmul	f1, f0, f1	! block 46
	flw	f0, -72(sp)	! block 46
	fmul	f1, f0, f1	! block 46
	lw	t0, -68(sp)	! block 46
	flw	f0, -64(sp)	! block 46
	flw	f2, -36(sp)	! block 46
	flw	f3, -40(sp)	! block 46
	lw	t1, -44(sp)	! block 46
	lw	t2, -48(sp)	! block 46
	sw	t0, -32(sp)	! block 46
	fsw	f2, -36(sp)	! block 46
	fsw	f3, -40(sp)	! block 46
	sw	t1, -44(sp)	! block 46
	sw	t2, -48(sp)	! block 46
	beq zero, zero, 	loop.18292
calc_dirvec_rows.2971:
	mv	t4, t6	! block 1
	mv	t3, t0	! block 1
	lw	t0, 4(t4)	! block 1
	sw	t0, -4(sp)	! block 1
	sw	t3, -8(sp)	! block 1
	sw	t1, -12(sp)	! block 1
	sw	t2, -16(sp)	! block 1
loop.18358:
	lw	t0, -8(sp)	! block 2
	blt	t0, zero, bge_else.23986
	lw	t0, -8(sp)	! block 3
	itof	f0, t0	! block 3
	la	tmp, l.16423
	flw	f1, 0(tmp)	! block 3
	fmul	f0, f0, f1	! block 3
	la	tmp, l.18359
	flw	f1, 0(tmp)	! block 3
	fsub	f0, f0, f1	! block 3
	li	t0, 4	! block 3
	sw	t0, -20(sp)	! block 3
	fsw	f0, -24(sp)	! block 3
	lw	t0, -12(sp)	! block 3
	sw	t0, -28(sp)	! block 3
	lw	t0, -16(sp)	! block 3
	sw	t0, -32(sp)	! block 3
loop.18360:
	lw	t0, -20(sp)	! block 5
	blt	t0, zero, bge_else.23987
	lw	t0, -20(sp)	! block 6
	itof	f0, t0	! block 6
	la	tmp, l.16423
	flw	f1, 0(tmp)	! block 6
	fmul	f0, f0, f1	! block 6
	la	tmp, l.18359
	flw	f1, 0(tmp)	! block 6
	fsub	f2, f0, f1	! block 6
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 6
	lw	t6, -4(sp)	! block 6
	mv	t0, zero	! block 6
	lw	t1, -28(sp)	! block 6
	lw	t2, -32(sp)	! block 6
	fmv	f1, f0	! block 6
	flw	f3, -24(sp)	! block 6
	subi	sp, sp, 40	! block 6
	sw	ra, 0(sp)	! block 6
	lw	tmp, 0(t6)	! block 6
	jalr	ra, tmp, 0	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 40	! block 6
	lw	t0, -20(sp)	! block 6
	itof	f0, t0	! block 6
	la	tmp, l.16423
	flw	f1, 0(tmp)	! block 6
	fmul	f0, f0, f1	! block 6
	la	tmp, l.17537
	flw	f1, 0(tmp)	! block 6
	fadd	f2, f0, f1	! block 6
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 6
	lw	t0, -32(sp)	! block 6
	addi	t2, t0, 2	! block 6
	lw	t6, -4(sp)	! block 6
	mv	t0, zero	! block 6
	lw	t1, -28(sp)	! block 6
	fmv	f1, f0	! block 6
	flw	f3, -24(sp)	! block 6
	subi	sp, sp, 40	! block 6
	sw	ra, 0(sp)	! block 6
	lw	tmp, 0(t6)	! block 6
	jalr	ra, tmp, 0	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 40	! block 6
	lw	t0, -20(sp)	! block 6
	subi	t1, t0, 1	! block 6
	lw	t0, -28(sp)	! block 6
	addi	t0, t0, 1	! block 6
	li	t2, 5	! block 6
	blt	t0, t2, bge_else.23989
	subi	t0, t0, 5	! block 8
	jal	zero, bge_cont.23990
bge_else.23989:
bge_cont.23990:
	flw	f0, -24(sp)	! block 10
	lw	t2, -32(sp)	! block 10
	sw	t1, -20(sp)	! block 10
	fsw	f0, -24(sp)	! block 10
	sw	t0, -28(sp)	! block 10
	sw	t2, -32(sp)	! block 10
	beq zero, zero, 	loop.18360
	jal	zero, bge_cont.23988
bge_else.23987:
bge_cont.23988:
	lw	t0, -8(sp)	! block 12
	subi	t0, t0, 1	! block 12
	lw	t1, -12(sp)	! block 12
	addi	t1, t1, 2	! block 12
	li	t2, 5	! block 12
	blt	t1, t2, bge_else.23991
	subi	t1, t1, 5	! block 13
	jal	zero, bge_cont.23992
bge_else.23991:
bge_cont.23992:
	lw	t2, -16(sp)	! block 15
	addi	t2, t2, 4	! block 15
	sw	t0, -8(sp)	! block 15
	sw	t1, -12(sp)	! block 15
	sw	t2, -16(sp)	! block 15
	beq zero, zero, 	loop.18358
bge_else.23986:
	ret
setup_rect_reflection.2996:
	mv	t2, t0	! block 1
	lw	t0, 20(t6)	! block 1
	sw	t0, -4(sp)	! block 1
	lw	t0, 16(t6)	! block 1
	sw	t0, -8(sp)	! block 1
	lw	t0, 12(t6)	! block 1
	sw	t0, -12(sp)	! block 1
	lw	t0, 8(t6)	! block 1
	sw	t0, -16(sp)	! block 1
	lw	t0, 4(t6)	! block 1
	sw	t0, -20(sp)	! block 1
	slli	t0, t2, 2	! block 1
	sw	t0, -24(sp)	! block 1
	lw	t0, -12(sp)	! block 1
	lw	t0, 0(t0)	! block 1
	sw	t0, -28(sp)	! block 1
	la	tmp, l.16399
	flw	f0, 0(tmp)	! block 1
	lw	t0, 28(t1)	! block 1
	flw	f1, 0(t0)	! block 1
	fsub	f0, f0, f1	! block 1
	fsw	f0, -32(sp)	! block 1
	lw	t0, -20(sp)	! block 1
	flw	f0, 0(t0)	! block 1
	fneg	f0, f0	! block 1
	fsw	f0, -36(sp)	! block 1
	lw	t0, -20(sp)	! block 1
	flw	f0, 4(t0)	! block 1
	fneg	f0, f0	! block 1
	fsw	f0, -40(sp)	! block 1
	lw	t0, -20(sp)	! block 1
	flw	f0, 8(t0)	! block 1
	fneg	f0, f0	! block 1
	fsw	f0, -44(sp)	! block 1
	lw	t0, -24(sp)	! block 1
	addi	t0, t0, 1	! block 1
	sw	t0, -48(sp)	! block 1
	lw	t0, -20(sp)	! block 1
	flw	f0, 0(t0)	! block 1
	fsw	f0, -52(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 56	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 56	! block 1
	sw	t0, -56(sp)	! block 1
	lw	t0, -16(sp)	! block 1
	lw	t0, 0(t0)	! block 1
	lw	t1, -56(sp)	! block 1
	subi	sp, sp, 64	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 64	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 8	! block 1
	sw	t0, 4(t1)	! block 1
	lw	t0, -56(sp)	! block 1
	sw	t0, 0(t1)	! block 1
	sw	t1, -60(sp)	! block 1
	lw	t0, -56(sp)	! block 1
	flw	f0, -52(sp)	! block 1
	fsw	f0, 0(t0)	! block 1
	lw	t0, -56(sp)	! block 1
	flw	f0, -40(sp)	! block 1
	fsw	f0, 4(t0)	! block 1
	lw	t0, -56(sp)	! block 1
	flw	f0, -44(sp)	! block 1
	fsw	f0, 8(t0)	! block 1
	lw	t0, -16(sp)	! block 1
	lw	t0, 0(t0)	! block 1
	li	t1, 1	! block 1
	sw	t1, -64(sp)	! block 1
	subi	t0, t0, 1	! block 1
	lw	t1, -60(sp)	! block 1
	sw	t1, -68(sp)	! block 1
	sw	t0, -72(sp)	! block 1
loop.18400:
	lw	t0, -72(sp)	! block 2
	blt	t0, zero, bge_else.23993
	lw	t0, -72(sp)	! block 3
	slli	t1, t0, 2	! block 3
	lw	t0, -8(sp)	! block 3
	add	t0, t0, t1	! block 3
	lw	t1, 0(t0)	! block 3
	lw	t0, -68(sp)	! block 3
	lw	t0, 4(t0)	! block 3
	sw	t0, -76(sp)	! block 3
	lw	t0, -68(sp)	! block 3
	lw	t0, 0(t0)	! block 3
	lw	t2, 4(t1)	! block 3
	lw	t3, -64(sp)	! block 3
	bne	t2, t3, beq_else.23995
	subi	sp, sp, 80	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, setup_rect_table.2751	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 80	! block 5
	lw	t1, -72(sp)	! block 5
	slli	t2, t1, 2	! block 5
	lw	t1, -76(sp)	! block 5
	add	t1, t1, t2	! block 5
	sw	t0, 0(t1)	! block 5
	jal	zero, beq_cont.23996
beq_else.23995:
	li	t3, 2	! block 6
	bne	t2, t3, beq_else.23997
	subi	sp, sp, 80	! block 7
	sw	ra, 0(sp)	! block 7
	jal	ra, setup_surface_table.2754	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 80	! block 7
	lw	t1, -72(sp)	! block 7
	slli	t2, t1, 2	! block 7
	lw	t1, -76(sp)	! block 7
	add	t1, t1, t2	! block 7
	sw	t0, 0(t1)	! block 7
	jal	zero, beq_cont.23998
beq_else.23997:
	subi	sp, sp, 80	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, setup_second_table.2757	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 80	! block 8
	lw	t1, -72(sp)	! block 8
	slli	t2, t1, 2	! block 8
	lw	t1, -76(sp)	! block 8
	add	t1, t1, t2	! block 8
	sw	t0, 0(t1)	! block 8
beq_cont.23998:
beq_cont.23996:
	lw	t0, -72(sp)	! block 10
	subi	t0, t0, 1	! block 10
	lw	t1, -68(sp)	! block 10
	sw	t1, -68(sp)	! block 10
	sw	t0, -72(sp)	! block 10
	beq zero, zero, 	loop.18400
	jal	zero, bge_cont.23994
bge_else.23993:
bge_cont.23994:
	mv	t0, hp	! block 12
	addi	hp, hp, 16	! block 12
	flw	f0, -32(sp)	! block 12
	fsw	f0, 8(t0)	! block 12
	lw	t1, -60(sp)	! block 12
	sw	t1, 4(t0)	! block 12
	lw	t1, -48(sp)	! block 12
	sw	t1, 0(t0)	! block 12
	lw	t1, -28(sp)	! block 12
	slli	t2, t1, 2	! block 12
	lw	t1, -4(sp)	! block 12
	add	t1, t1, t2	! block 12
	sw	t0, 0(t1)	! block 12
	lw	t0, -28(sp)	! block 12
	addi	t0, t0, 1	! block 12
	sw	t0, -80(sp)	! block 12
	lw	t0, -24(sp)	! block 12
	addi	t0, t0, 2	! block 12
	sw	t0, -84(sp)	! block 12
	lw	t0, -20(sp)	! block 12
	flw	f0, 4(t0)	! block 12
	fsw	f0, -88(sp)	! block 12
	li	t0, 3	! block 12
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 12
	subi	sp, sp, 96	! block 12
	sw	ra, 0(sp)	! block 12
	jal	ra, min_caml_create_float_array	! block 12
	lw	ra, 0(sp)	! block 12
	addi	sp, sp, 96	! block 12
	sw	t0, -92(sp)	! block 12
	lw	t0, -16(sp)	! block 12
	lw	t0, 0(t0)	! block 12
	lw	t1, -92(sp)	! block 12
	subi	sp, sp, 96	! block 12
	sw	ra, 0(sp)	! block 12
	jal	ra, min_caml_create_array	! block 12
	lw	ra, 0(sp)	! block 12
	addi	sp, sp, 96	! block 12
	mv	t1, hp	! block 12
	addi	hp, hp, 8	! block 12
	sw	t0, 4(t1)	! block 12
	lw	t0, -92(sp)	! block 12
	sw	t0, 0(t1)	! block 12
	sw	t1, -96(sp)	! block 12
	lw	t0, -92(sp)	! block 12
	flw	f0, -36(sp)	! block 12
	fsw	f0, 0(t0)	! block 12
	lw	t0, -92(sp)	! block 12
	flw	f0, -88(sp)	! block 12
	fsw	f0, 4(t0)	! block 12
	lw	t0, -92(sp)	! block 12
	flw	f0, -44(sp)	! block 12
	fsw	f0, 8(t0)	! block 12
	lw	t0, -16(sp)	! block 12
	lw	t0, 0(t0)	! block 12
	li	t1, 1	! block 12
	sw	t1, -100(sp)	! block 12
	subi	t0, t0, 1	! block 12
	lw	t1, -96(sp)	! block 12
	sw	t1, -104(sp)	! block 12
	sw	t0, -108(sp)	! block 12
loop.18431:
	lw	t0, -108(sp)	! block 13
	blt	t0, zero, bge_else.23999
	lw	t0, -108(sp)	! block 14
	slli	t1, t0, 2	! block 14
	lw	t0, -8(sp)	! block 14
	add	t0, t0, t1	! block 14
	lw	t1, 0(t0)	! block 14
	lw	t0, -104(sp)	! block 14
	lw	t0, 4(t0)	! block 14
	sw	t0, -112(sp)	! block 14
	lw	t0, -104(sp)	! block 14
	lw	t0, 0(t0)	! block 14
	lw	t2, 4(t1)	! block 14
	lw	t3, -100(sp)	! block 14
	bne	t2, t3, beq_else.24001
	subi	sp, sp, 120	! block 16
	sw	ra, 0(sp)	! block 16
	jal	ra, setup_rect_table.2751	! block 16
	lw	ra, 0(sp)	! block 16
	addi	sp, sp, 120	! block 16
	lw	t1, -108(sp)	! block 16
	slli	t2, t1, 2	! block 16
	lw	t1, -112(sp)	! block 16
	add	t1, t1, t2	! block 16
	sw	t0, 0(t1)	! block 16
	jal	zero, beq_cont.24002
beq_else.24001:
	li	t3, 2	! block 17
	bne	t2, t3, beq_else.24003
	subi	sp, sp, 120	! block 18
	sw	ra, 0(sp)	! block 18
	jal	ra, setup_surface_table.2754	! block 18
	lw	ra, 0(sp)	! block 18
	addi	sp, sp, 120	! block 18
	lw	t1, -108(sp)	! block 18
	slli	t2, t1, 2	! block 18
	lw	t1, -112(sp)	! block 18
	add	t1, t1, t2	! block 18
	sw	t0, 0(t1)	! block 18
	jal	zero, beq_cont.24004
beq_else.24003:
	subi	sp, sp, 120	! block 19
	sw	ra, 0(sp)	! block 19
	jal	ra, setup_second_table.2757	! block 19
	lw	ra, 0(sp)	! block 19
	addi	sp, sp, 120	! block 19
	lw	t1, -108(sp)	! block 19
	slli	t2, t1, 2	! block 19
	lw	t1, -112(sp)	! block 19
	add	t1, t1, t2	! block 19
	sw	t0, 0(t1)	! block 19
beq_cont.24004:
beq_cont.24002:
	lw	t0, -108(sp)	! block 21
	subi	t0, t0, 1	! block 21
	lw	t1, -104(sp)	! block 21
	sw	t1, -104(sp)	! block 21
	sw	t0, -108(sp)	! block 21
	beq zero, zero, 	loop.18431
	jal	zero, bge_cont.24000
bge_else.23999:
bge_cont.24000:
	mv	t0, hp	! block 23
	addi	hp, hp, 16	! block 23
	flw	f0, -32(sp)	! block 23
	fsw	f0, 8(t0)	! block 23
	lw	t1, -96(sp)	! block 23
	sw	t1, 4(t0)	! block 23
	lw	t1, -84(sp)	! block 23
	sw	t1, 0(t0)	! block 23
	lw	t1, -80(sp)	! block 23
	slli	t2, t1, 2	! block 23
	lw	t1, -4(sp)	! block 23
	add	t1, t1, t2	! block 23
	sw	t0, 0(t1)	! block 23
	lw	t0, -28(sp)	! block 23
	addi	t0, t0, 2	! block 23
	sw	t0, -116(sp)	! block 23
	li	t0, 3	! block 23
	lw	t1, -24(sp)	! block 23
	addi	t1, t1, 3	! block 23
	sw	t1, -120(sp)	! block 23
	lw	t1, -20(sp)	! block 23
	flw	f0, 8(t1)	! block 23
	fsw	f0, -124(sp)	! block 23
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 23
	subi	sp, sp, 128	! block 23
	sw	ra, 0(sp)	! block 23
	jal	ra, min_caml_create_float_array	! block 23
	lw	ra, 0(sp)	! block 23
	addi	sp, sp, 128	! block 23
	sw	t0, -128(sp)	! block 23
	lw	t0, -16(sp)	! block 23
	lw	t0, 0(t0)	! block 23
	lw	t1, -128(sp)	! block 23
	subi	sp, sp, 136	! block 23
	sw	ra, 0(sp)	! block 23
	jal	ra, min_caml_create_array	! block 23
	lw	ra, 0(sp)	! block 23
	addi	sp, sp, 136	! block 23
	mv	t1, hp	! block 23
	addi	hp, hp, 8	! block 23
	sw	t0, 4(t1)	! block 23
	lw	t0, -128(sp)	! block 23
	sw	t0, 0(t1)	! block 23
	sw	t1, -132(sp)	! block 23
	lw	t0, -128(sp)	! block 23
	flw	f0, -36(sp)	! block 23
	fsw	f0, 0(t0)	! block 23
	lw	t0, -128(sp)	! block 23
	flw	f0, -40(sp)	! block 23
	fsw	f0, 4(t0)	! block 23
	lw	t0, -128(sp)	! block 23
	flw	f0, -124(sp)	! block 23
	fsw	f0, 8(t0)	! block 23
	lw	t0, -16(sp)	! block 23
	lw	t0, 0(t0)	! block 23
	li	t1, 1	! block 23
	sw	t1, -136(sp)	! block 23
	subi	t0, t0, 1	! block 23
	lw	t1, -132(sp)	! block 23
	sw	t1, -140(sp)	! block 23
	sw	t0, -144(sp)	! block 23
loop.18462:
	lw	t0, -144(sp)	! block 24
	blt	t0, zero, bge_else.24005
	lw	t0, -144(sp)	! block 25
	slli	t1, t0, 2	! block 25
	lw	t0, -8(sp)	! block 25
	add	t0, t0, t1	! block 25
	lw	t1, 0(t0)	! block 25
	lw	t0, -140(sp)	! block 25
	lw	t0, 4(t0)	! block 25
	sw	t0, -148(sp)	! block 25
	lw	t0, -140(sp)	! block 25
	lw	t0, 0(t0)	! block 25
	lw	t2, 4(t1)	! block 25
	lw	t3, -136(sp)	! block 25
	bne	t2, t3, beq_else.24007
	subi	sp, sp, 152	! block 27
	sw	ra, 0(sp)	! block 27
	jal	ra, setup_rect_table.2751	! block 27
	lw	ra, 0(sp)	! block 27
	addi	sp, sp, 152	! block 27
	lw	t1, -144(sp)	! block 27
	slli	t2, t1, 2	! block 27
	lw	t1, -148(sp)	! block 27
	add	t1, t1, t2	! block 27
	sw	t0, 0(t1)	! block 27
	jal	zero, beq_cont.24008
beq_else.24007:
	li	t3, 2	! block 28
	bne	t2, t3, beq_else.24009
	subi	sp, sp, 152	! block 29
	sw	ra, 0(sp)	! block 29
	jal	ra, setup_surface_table.2754	! block 29
	lw	ra, 0(sp)	! block 29
	addi	sp, sp, 152	! block 29
	lw	t1, -144(sp)	! block 29
	slli	t2, t1, 2	! block 29
	lw	t1, -148(sp)	! block 29
	add	t1, t1, t2	! block 29
	sw	t0, 0(t1)	! block 29
	jal	zero, beq_cont.24010
beq_else.24009:
	subi	sp, sp, 152	! block 30
	sw	ra, 0(sp)	! block 30
	jal	ra, setup_second_table.2757	! block 30
	lw	ra, 0(sp)	! block 30
	addi	sp, sp, 152	! block 30
	lw	t1, -144(sp)	! block 30
	slli	t2, t1, 2	! block 30
	lw	t1, -148(sp)	! block 30
	add	t1, t1, t2	! block 30
	sw	t0, 0(t1)	! block 30
beq_cont.24010:
beq_cont.24008:
	lw	t0, -144(sp)	! block 32
	subi	t0, t0, 1	! block 32
	lw	t1, -140(sp)	! block 32
	sw	t1, -140(sp)	! block 32
	sw	t0, -144(sp)	! block 32
	beq zero, zero, 	loop.18462
	jal	zero, bge_cont.24006
bge_else.24005:
bge_cont.24006:
	mv	t0, hp	! block 34
	addi	hp, hp, 16	! block 34
	flw	f0, -32(sp)	! block 34
	fsw	f0, 8(t0)	! block 34
	lw	t1, -132(sp)	! block 34
	sw	t1, 4(t0)	! block 34
	lw	t1, -120(sp)	! block 34
	sw	t1, 0(t0)	! block 34
	lw	t1, -116(sp)	! block 34
	slli	t2, t1, 2	! block 34
	lw	t1, -4(sp)	! block 34
	add	t1, t1, t2	! block 34
	sw	t0, 0(t1)	! block 34
	lw	t0, -28(sp)	! block 34
	addi	t0, t0, 3	! block 34
	lw	t1, -12(sp)	! block 34
	sw	t0, 0(t1)	! block 34
	ret
setup_surface_reflection.2999:
	mv	t2, t0	! block 1
	lw	t0, 20(t6)	! block 1
	sw	t0, -4(sp)	! block 1
	lw	t0, 16(t6)	! block 1
	sw	t0, -8(sp)	! block 1
	lw	t0, 12(t6)	! block 1
	sw	t0, -12(sp)	! block 1
	lw	t0, 8(t6)	! block 1
	sw	t0, -16(sp)	! block 1
	lw	t0, 4(t6)	! block 1
	slli	t2, t2, 2	! block 1
	addi	t2, t2, 1	! block 1
	sw	t2, -20(sp)	! block 1
	lw	t2, -12(sp)	! block 1
	lw	t2, 0(t2)	! block 1
	sw	t2, -24(sp)	! block 1
	la	tmp, l.16399
	flw	f0, 0(tmp)	! block 1
	lw	t2, 28(t1)	! block 1
	flw	f1, 0(t2)	! block 1
	fsub	f0, f0, f1	! block 1
	fsw	f0, -28(sp)	! block 1
	lw	t2, 16(t1)	! block 1
	flw	f0, 0(t0)	! block 1
	flw	f1, 0(t2)	! block 1
	fmul	f1, f0, f1	! block 1
	flw	f3, 4(t0)	! block 1
	flw	f2, 4(t2)	! block 1
	fmul	f2, f3, f2	! block 1
	fadd	f1, f1, f2	! block 1
	flw	f4, 8(t0)	! block 1
	flw	f2, 8(t2)	! block 1
	fmul	f2, f4, f2	! block 1
	fadd	f5, f1, f2	! block 1
	la	tmp, l.16547
	flw	f1, 0(tmp)	! block 1
	lw	t0, 16(t1)	! block 1
	flw	f2, 0(t0)	! block 1
	fmul	f2, f1, f2	! block 1
	fmul	f2, f2, f5	! block 1
	fsub	f0, f2, f0	! block 1
	fsw	f0, -32(sp)	! block 1
	lw	t0, 16(t1)	! block 1
	flw	f0, 4(t0)	! block 1
	fmul	f0, f1, f0	! block 1
	fmul	f0, f0, f5	! block 1
	fsub	f0, f0, f3	! block 1
	fsw	f0, -36(sp)	! block 1
	lw	t0, 16(t1)	! block 1
	flw	f0, 8(t0)	! block 1
	fmul	f0, f1, f0	! block 1
	fmul	f0, f0, f5	! block 1
	fsub	f0, f0, f4	! block 1
	fsw	f0, -40(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	sw	t0, -44(sp)	! block 1
	lw	t0, -16(sp)	! block 1
	lw	t0, 0(t0)	! block 1
	lw	t1, -44(sp)	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 8	! block 1
	sw	t0, 4(t1)	! block 1
	lw	t0, -44(sp)	! block 1
	sw	t0, 0(t1)	! block 1
	sw	t1, -48(sp)	! block 1
	lw	t0, -44(sp)	! block 1
	flw	f0, -32(sp)	! block 1
	fsw	f0, 0(t0)	! block 1
	lw	t0, -44(sp)	! block 1
	flw	f0, -36(sp)	! block 1
	fsw	f0, 4(t0)	! block 1
	lw	t0, -44(sp)	! block 1
	flw	f0, -40(sp)	! block 1
	fsw	f0, 8(t0)	! block 1
	lw	t0, -16(sp)	! block 1
	lw	t0, 0(t0)	! block 1
	li	t1, 1	! block 1
	sw	t1, -52(sp)	! block 1
	subi	t0, t0, 1	! block 1
	lw	t1, -48(sp)	! block 1
	sw	t1, -56(sp)	! block 1
	sw	t0, -60(sp)	! block 1
loop.18504:
	lw	t0, -60(sp)	! block 2
	blt	t0, zero, bge_else.24011
	lw	t0, -60(sp)	! block 3
	slli	t1, t0, 2	! block 3
	lw	t0, -8(sp)	! block 3
	add	t0, t0, t1	! block 3
	lw	t1, 0(t0)	! block 3
	lw	t0, -56(sp)	! block 3
	lw	t0, 4(t0)	! block 3
	sw	t0, -64(sp)	! block 3
	lw	t0, -56(sp)	! block 3
	lw	t0, 0(t0)	! block 3
	lw	t2, 4(t1)	! block 3
	lw	t3, -52(sp)	! block 3
	bne	t2, t3, beq_else.24013
	subi	sp, sp, 72	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, setup_rect_table.2751	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 72	! block 5
	lw	t1, -60(sp)	! block 5
	slli	t2, t1, 2	! block 5
	lw	t1, -64(sp)	! block 5
	add	t1, t1, t2	! block 5
	sw	t0, 0(t1)	! block 5
	jal	zero, beq_cont.24014
beq_else.24013:
	li	t3, 2	! block 6
	bne	t2, t3, beq_else.24015
	subi	sp, sp, 72	! block 7
	sw	ra, 0(sp)	! block 7
	jal	ra, setup_surface_table.2754	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 72	! block 7
	lw	t1, -60(sp)	! block 7
	slli	t2, t1, 2	! block 7
	lw	t1, -64(sp)	! block 7
	add	t1, t1, t2	! block 7
	sw	t0, 0(t1)	! block 7
	jal	zero, beq_cont.24016
beq_else.24015:
	subi	sp, sp, 72	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, setup_second_table.2757	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 72	! block 8
	lw	t1, -60(sp)	! block 8
	slli	t2, t1, 2	! block 8
	lw	t1, -64(sp)	! block 8
	add	t1, t1, t2	! block 8
	sw	t0, 0(t1)	! block 8
beq_cont.24016:
beq_cont.24014:
	lw	t0, -60(sp)	! block 10
	subi	t0, t0, 1	! block 10
	lw	t1, -56(sp)	! block 10
	sw	t1, -56(sp)	! block 10
	sw	t0, -60(sp)	! block 10
	beq zero, zero, 	loop.18504
	jal	zero, bge_cont.24012
bge_else.24011:
bge_cont.24012:
	mv	t0, hp	! block 12
	addi	hp, hp, 16	! block 12
	flw	f0, -28(sp)	! block 12
	fsw	f0, 8(t0)	! block 12
	lw	t1, -48(sp)	! block 12
	sw	t1, 4(t0)	! block 12
	lw	t1, -20(sp)	! block 12
	sw	t1, 0(t0)	! block 12
	lw	t1, -24(sp)	! block 12
	slli	t2, t1, 2	! block 12
	lw	t1, -4(sp)	! block 12
	add	t1, t1, t2	! block 12
	sw	t0, 0(t1)	! block 12
	lw	t0, -24(sp)	! block 12
	addi	t0, t0, 1	! block 12
	lw	t1, -12(sp)	! block 12
	sw	t0, 0(t1)	! block 12
	ret
rt.3004:
	mv	t3, t1	! block 1
	sw	t2, -4(sp)	! block 1
	lw	t1, 100(t6)	! block 1
	sw	t1, -8(sp)	! block 1
	flw	f0, 96(t6)	! block 1
	fsw	f0, -12(sp)	! block 1
	lw	t1, 92(t6)	! block 1
	sw	t1, -16(sp)	! block 1
	lw	t1, 88(t6)	! block 1
	sw	t1, -20(sp)	! block 1
	lw	t1, 84(t6)	! block 1
	sw	t1, -24(sp)	! block 1
	lw	t1, 80(t6)	! block 1
	sw	t1, -28(sp)	! block 1
	lw	t1, 76(t6)	! block 1
	sw	t1, -32(sp)	! block 1
	lw	t1, 72(t6)	! block 1
	sw	t1, -36(sp)	! block 1
	lw	t1, 68(t6)	! block 1
	sw	t1, -40(sp)	! block 1
	lw	t1, 64(t6)	! block 1
	sw	t1, -44(sp)	! block 1
	lw	t1, 60(t6)	! block 1
	sw	t1, -48(sp)	! block 1
	lw	t1, 56(t6)	! block 1
	sw	t1, -52(sp)	! block 1
	lw	t1, 52(t6)	! block 1
	sw	t1, -56(sp)	! block 1
	lw	t1, 48(t6)	! block 1
	sw	t1, -60(sp)	! block 1
	lw	t1, 44(t6)	! block 1
	sw	t1, -64(sp)	! block 1
	lw	t1, 40(t6)	! block 1
	sw	t1, -68(sp)	! block 1
	lw	t1, 36(t6)	! block 1
	sw	t1, -72(sp)	! block 1
	flw	f0, 32(t6)	! block 1
	fsw	f0, -76(sp)	! block 1
	lw	t1, 28(t6)	! block 1
	sw	t1, -80(sp)	! block 1
	lw	t1, 24(t6)	! block 1
	sw	t1, -84(sp)	! block 1
	lw	t1, 20(t6)	! block 1
	sw	t1, -88(sp)	! block 1
	lw	t1, 16(t6)	! block 1
	sw	t1, -92(sp)	! block 1
	lw	t1, 12(t6)	! block 1
	sw	t1, -96(sp)	! block 1
	lw	t1, 8(t6)	! block 1
	sw	t1, -100(sp)	! block 1
	lw	t1, 4(t6)	! block 1
	sw	t1, -104(sp)	! block 1
	lw	t1, -80(sp)	! block 1
	sw	t0, 0(t1)	! block 1
	lw	t1, -80(sp)	! block 1
	sw	t3, 4(t1)	! block 1
	srai	t2, t0, 1	! block 1
	lw	t1, -84(sp)	! block 1
	sw	t2, 0(t1)	! block 1
	srai	t2, t3, 1	! block 1
	lw	t1, -84(sp)	! block 1
	sw	t2, 4(t1)	! block 1
	la	tmp, l.18527
	flw	f0, 0(tmp)	! block 1
	itof	f1, t0	! block 1
	finv	f1, f1	! block 1
	fmul	f0, f0, f1	! block 1
	lw	t0, -40(sp)	! block 1
	fsw	f0, 0(t0)	! block 1
	lw	t0, -80(sp)	! block 1
	lw	t0, 0(t0)	! block 1
	sw	t0, -108(sp)	! block 1
	subi	sp, sp, 112	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, create_pixel.2946	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 112	! block 1
	mv	t1, t0	! block 1
	lw	t0, -108(sp)	! block 1
	subi	sp, sp, 112	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 112	! block 1
	lw	t1, -80(sp)	! block 1
	lw	t1, 0(t1)	! block 1
	subi	t1, t1, 2	! block 1
	sw	t0, -112(sp)	! block 1
	sw	t1, -116(sp)	! block 1
loop.18535:
	lw	t0, -116(sp)	! block 2
	blt	t0, zero, bge_else.24017
	li	t0, 3	! block 3
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 120	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 120	! block 3
	sw	t0, -120(sp)	! block 3
	li	t0, 3	! block 3
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 128	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 128	! block 3
	mv	t1, t0	! block 3
	li	t0, 5	! block 3
	subi	sp, sp, 128	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 128	! block 3
	sw	t0, -124(sp)	! block 3
	li	t0, 3	! block 3
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 128	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 128	! block 3
	lw	t1, -124(sp)	! block 3
	sw	t0, 4(t1)	! block 3
	li	t0, 3	! block 3
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 128	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 128	! block 3
	lw	t1, -124(sp)	! block 3
	sw	t0, 8(t1)	! block 3
	li	t0, 3	! block 3
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 128	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 128	! block 3
	lw	t1, -124(sp)	! block 3
	sw	t0, 12(t1)	! block 3
	li	t0, 3	! block 3
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 128	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 128	! block 3
	lw	t1, -124(sp)	! block 3
	sw	t0, 16(t1)	! block 3
	li	t0, 5	! block 3
	mv	t1, zero	! block 3
	subi	sp, sp, 128	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 128	! block 3
	sw	t0, -128(sp)	! block 3
	li	t0, 5	! block 3
	mv	t1, zero	! block 3
	subi	sp, sp, 136	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 136	! block 3
	sw	t0, -132(sp)	! block 3
	li	t0, 3	! block 3
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 136	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 136	! block 3
	mv	t1, t0	! block 3
	li	t0, 5	! block 3
	subi	sp, sp, 136	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 136	! block 3
	sw	t0, -136(sp)	! block 3
	li	t0, 3	! block 3
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 144	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 144	! block 3
	lw	t1, -136(sp)	! block 3
	sw	t0, 4(t1)	! block 3
	li	t0, 3	! block 3
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 144	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 144	! block 3
	lw	t1, -136(sp)	! block 3
	sw	t0, 8(t1)	! block 3
	li	t0, 3	! block 3
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 144	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 144	! block 3
	lw	t1, -136(sp)	! block 3
	sw	t0, 12(t1)	! block 3
	li	t0, 3	! block 3
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 144	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 144	! block 3
	lw	t1, -136(sp)	! block 3
	sw	t0, 16(t1)	! block 3
	li	t0, 3	! block 3
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 144	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 144	! block 3
	mv	t1, t0	! block 3
	li	t0, 5	! block 3
	subi	sp, sp, 144	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 144	! block 3
	sw	t0, -140(sp)	! block 3
	li	t0, 3	! block 3
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 144	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 144	! block 3
	lw	t1, -140(sp)	! block 3
	sw	t0, 4(t1)	! block 3
	li	t0, 3	! block 3
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 144	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 144	! block 3
	lw	t1, -140(sp)	! block 3
	sw	t0, 8(t1)	! block 3
	li	t0, 3	! block 3
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 144	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 144	! block 3
	lw	t1, -140(sp)	! block 3
	sw	t0, 12(t1)	! block 3
	li	t0, 3	! block 3
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 144	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 144	! block 3
	lw	t1, -140(sp)	! block 3
	sw	t0, 16(t1)	! block 3
	li	t0, 1	! block 3
	mv	t1, zero	! block 3
	subi	sp, sp, 144	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 144	! block 3
	sw	t0, -144(sp)	! block 3
	li	t0, 3	! block 3
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 152	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 152	! block 3
	mv	t1, t0	! block 3
	li	t0, 5	! block 3
	subi	sp, sp, 152	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 152	! block 3
	sw	t0, -148(sp)	! block 3
	li	t0, 3	! block 3
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 152	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 152	! block 3
	lw	t1, -148(sp)	! block 3
	sw	t0, 4(t1)	! block 3
	li	t0, 3	! block 3
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 152	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 152	! block 3
	lw	t1, -148(sp)	! block 3
	sw	t0, 8(t1)	! block 3
	li	t0, 3	! block 3
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 152	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 152	! block 3
	lw	t1, -148(sp)	! block 3
	sw	t0, 12(t1)	! block 3
	li	t0, 3	! block 3
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 152	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 152	! block 3
	lw	t1, -148(sp)	! block 3
	sw	t0, 16(t1)	! block 3
	mv	t0, hp	! block 3
	addi	hp, hp, 32	! block 3
	lw	t1, -148(sp)	! block 3
	sw	t1, 28(t0)	! block 3
	lw	t1, -144(sp)	! block 3
	sw	t1, 24(t0)	! block 3
	lw	t1, -140(sp)	! block 3
	sw	t1, 20(t0)	! block 3
	lw	t1, -136(sp)	! block 3
	sw	t1, 16(t0)	! block 3
	lw	t1, -132(sp)	! block 3
	sw	t1, 12(t0)	! block 3
	lw	t1, -128(sp)	! block 3
	sw	t1, 8(t0)	! block 3
	lw	t1, -124(sp)	! block 3
	sw	t1, 4(t0)	! block 3
	lw	t1, -120(sp)	! block 3
	sw	t1, 0(t0)	! block 3
	lw	t1, -116(sp)	! block 3
	slli	t2, t1, 2	! block 3
	lw	t1, -112(sp)	! block 3
	add	t1, t1, t2	! block 3
	sw	t0, 0(t1)	! block 3
	lw	t0, -116(sp)	! block 3
	subi	t0, t0, 1	! block 3
	lw	t1, -112(sp)	! block 3
	sw	t1, -112(sp)	! block 3
	sw	t0, -116(sp)	! block 3
	beq zero, zero, 	loop.18535
	jal	zero, bge_cont.24018
bge_else.24017:
	lw	t0, -112(sp)	! block 4
	sw	t0, -152(sp)	! block 4
bge_cont.24018:
	lw	t0, -80(sp)	! block 6
	lw	t0, 0(t0)	! block 6
	sw	t0, -156(sp)	! block 6
	subi	sp, sp, 160	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, create_pixel.2946	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 160	! block 6
	mv	t1, t0	! block 6
	lw	t0, -156(sp)	! block 6
	subi	sp, sp, 160	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, min_caml_create_array	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 160	! block 6
	lw	t1, -80(sp)	! block 6
	lw	t1, 0(t1)	! block 6
	subi	t1, t1, 2	! block 6
	sw	t0, -160(sp)	! block 6
	sw	t1, -164(sp)	! block 6
loop.18625:
	lw	t0, -164(sp)	! block 7
	blt	t0, zero, bge_else.24019
	li	t0, 3	! block 8
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 8
	subi	sp, sp, 168	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 168	! block 8
	sw	t0, -168(sp)	! block 8
	li	t0, 3	! block 8
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 8
	subi	sp, sp, 176	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 176	! block 8
	mv	t1, t0	! block 8
	li	t0, 5	! block 8
	subi	sp, sp, 176	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 176	! block 8
	sw	t0, -172(sp)	! block 8
	li	t0, 3	! block 8
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 8
	subi	sp, sp, 176	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 176	! block 8
	lw	t1, -172(sp)	! block 8
	sw	t0, 4(t1)	! block 8
	li	t0, 3	! block 8
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 8
	subi	sp, sp, 176	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 176	! block 8
	lw	t1, -172(sp)	! block 8
	sw	t0, 8(t1)	! block 8
	li	t0, 3	! block 8
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 8
	subi	sp, sp, 176	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 176	! block 8
	lw	t1, -172(sp)	! block 8
	sw	t0, 12(t1)	! block 8
	li	t0, 3	! block 8
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 8
	subi	sp, sp, 176	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 176	! block 8
	lw	t1, -172(sp)	! block 8
	sw	t0, 16(t1)	! block 8
	li	t0, 5	! block 8
	mv	t1, zero	! block 8
	subi	sp, sp, 176	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 176	! block 8
	sw	t0, -176(sp)	! block 8
	li	t0, 5	! block 8
	mv	t1, zero	! block 8
	subi	sp, sp, 184	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 184	! block 8
	sw	t0, -180(sp)	! block 8
	li	t0, 3	! block 8
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 8
	subi	sp, sp, 184	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 184	! block 8
	mv	t1, t0	! block 8
	li	t0, 5	! block 8
	subi	sp, sp, 184	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 184	! block 8
	sw	t0, -184(sp)	! block 8
	li	t0, 3	! block 8
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 8
	subi	sp, sp, 192	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 192	! block 8
	lw	t1, -184(sp)	! block 8
	sw	t0, 4(t1)	! block 8
	li	t0, 3	! block 8
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 8
	subi	sp, sp, 192	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 192	! block 8
	lw	t1, -184(sp)	! block 8
	sw	t0, 8(t1)	! block 8
	li	t0, 3	! block 8
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 8
	subi	sp, sp, 192	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 192	! block 8
	lw	t1, -184(sp)	! block 8
	sw	t0, 12(t1)	! block 8
	li	t0, 3	! block 8
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 8
	subi	sp, sp, 192	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 192	! block 8
	lw	t1, -184(sp)	! block 8
	sw	t0, 16(t1)	! block 8
	li	t0, 3	! block 8
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 8
	subi	sp, sp, 192	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 192	! block 8
	mv	t1, t0	! block 8
	li	t0, 5	! block 8
	subi	sp, sp, 192	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 192	! block 8
	sw	t0, -188(sp)	! block 8
	li	t0, 3	! block 8
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 8
	subi	sp, sp, 192	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 192	! block 8
	lw	t1, -188(sp)	! block 8
	sw	t0, 4(t1)	! block 8
	li	t0, 3	! block 8
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 8
	subi	sp, sp, 192	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 192	! block 8
	lw	t1, -188(sp)	! block 8
	sw	t0, 8(t1)	! block 8
	li	t0, 3	! block 8
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 8
	subi	sp, sp, 192	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 192	! block 8
	lw	t1, -188(sp)	! block 8
	sw	t0, 12(t1)	! block 8
	li	t0, 3	! block 8
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 8
	subi	sp, sp, 192	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 192	! block 8
	lw	t1, -188(sp)	! block 8
	sw	t0, 16(t1)	! block 8
	li	t0, 1	! block 8
	mv	t1, zero	! block 8
	subi	sp, sp, 192	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 192	! block 8
	sw	t0, -192(sp)	! block 8
	li	t0, 3	! block 8
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 8
	subi	sp, sp, 200	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 200	! block 8
	mv	t1, t0	! block 8
	li	t0, 5	! block 8
	subi	sp, sp, 200	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 200	! block 8
	sw	t0, -196(sp)	! block 8
	li	t0, 3	! block 8
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 8
	subi	sp, sp, 200	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 200	! block 8
	lw	t1, -196(sp)	! block 8
	sw	t0, 4(t1)	! block 8
	li	t0, 3	! block 8
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 8
	subi	sp, sp, 200	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 200	! block 8
	lw	t1, -196(sp)	! block 8
	sw	t0, 8(t1)	! block 8
	li	t0, 3	! block 8
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 8
	subi	sp, sp, 200	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 200	! block 8
	lw	t1, -196(sp)	! block 8
	sw	t0, 12(t1)	! block 8
	li	t0, 3	! block 8
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 8
	subi	sp, sp, 200	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 200	! block 8
	lw	t1, -196(sp)	! block 8
	sw	t0, 16(t1)	! block 8
	mv	t0, hp	! block 8
	addi	hp, hp, 32	! block 8
	lw	t1, -196(sp)	! block 8
	sw	t1, 28(t0)	! block 8
	lw	t1, -192(sp)	! block 8
	sw	t1, 24(t0)	! block 8
	lw	t1, -188(sp)	! block 8
	sw	t1, 20(t0)	! block 8
	lw	t1, -184(sp)	! block 8
	sw	t1, 16(t0)	! block 8
	lw	t1, -180(sp)	! block 8
	sw	t1, 12(t0)	! block 8
	lw	t1, -176(sp)	! block 8
	sw	t1, 8(t0)	! block 8
	lw	t1, -172(sp)	! block 8
	sw	t1, 4(t0)	! block 8
	lw	t1, -168(sp)	! block 8
	sw	t1, 0(t0)	! block 8
	lw	t1, -164(sp)	! block 8
	slli	t2, t1, 2	! block 8
	lw	t1, -160(sp)	! block 8
	add	t1, t1, t2	! block 8
	sw	t0, 0(t1)	! block 8
	lw	t0, -164(sp)	! block 8
	subi	t0, t0, 1	! block 8
	lw	t1, -160(sp)	! block 8
	sw	t1, -160(sp)	! block 8
	sw	t0, -164(sp)	! block 8
	beq zero, zero, 	loop.18625
	jal	zero, bge_cont.24020
bge_else.24019:
	lw	t0, -160(sp)	! block 9
	sw	t0, -200(sp)	! block 9
bge_cont.24020:
	lw	t0, -80(sp)	! block 11
	lw	t0, 0(t0)	! block 11
	sw	t0, -204(sp)	! block 11
	subi	sp, sp, 208	! block 11
	sw	ra, 0(sp)	! block 11
	jal	ra, create_pixel.2946	! block 11
	lw	ra, 0(sp)	! block 11
	addi	sp, sp, 208	! block 11
	mv	t1, t0	! block 11
	lw	t0, -204(sp)	! block 11
	subi	sp, sp, 208	! block 11
	sw	ra, 0(sp)	! block 11
	jal	ra, min_caml_create_array	! block 11
	lw	ra, 0(sp)	! block 11
	addi	sp, sp, 208	! block 11
	lw	t1, -80(sp)	! block 11
	lw	t1, 0(t1)	! block 11
	subi	t1, t1, 2	! block 11
	sw	t0, -208(sp)	! block 11
	sw	t1, -212(sp)	! block 11
loop.18715:
	lw	t0, -212(sp)	! block 12
	blt	t0, zero, bge_else.24021
	li	t0, 3	! block 13
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 13
	subi	sp, sp, 216	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 216	! block 13
	sw	t0, -216(sp)	! block 13
	li	t0, 3	! block 13
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 13
	subi	sp, sp, 224	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 224	! block 13
	mv	t1, t0	! block 13
	li	t0, 5	! block 13
	subi	sp, sp, 224	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 224	! block 13
	sw	t0, -220(sp)	! block 13
	li	t0, 3	! block 13
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 13
	subi	sp, sp, 224	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 224	! block 13
	lw	t1, -220(sp)	! block 13
	sw	t0, 4(t1)	! block 13
	li	t0, 3	! block 13
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 13
	subi	sp, sp, 224	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 224	! block 13
	lw	t1, -220(sp)	! block 13
	sw	t0, 8(t1)	! block 13
	li	t0, 3	! block 13
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 13
	subi	sp, sp, 224	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 224	! block 13
	lw	t1, -220(sp)	! block 13
	sw	t0, 12(t1)	! block 13
	li	t0, 3	! block 13
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 13
	subi	sp, sp, 224	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 224	! block 13
	lw	t1, -220(sp)	! block 13
	sw	t0, 16(t1)	! block 13
	li	t0, 5	! block 13
	mv	t1, zero	! block 13
	subi	sp, sp, 224	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 224	! block 13
	sw	t0, -224(sp)	! block 13
	li	t0, 5	! block 13
	mv	t1, zero	! block 13
	subi	sp, sp, 232	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 232	! block 13
	sw	t0, -228(sp)	! block 13
	li	t0, 3	! block 13
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 13
	subi	sp, sp, 232	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 232	! block 13
	mv	t1, t0	! block 13
	li	t0, 5	! block 13
	subi	sp, sp, 232	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 232	! block 13
	sw	t0, -232(sp)	! block 13
	li	t0, 3	! block 13
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 13
	subi	sp, sp, 240	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 240	! block 13
	lw	t1, -232(sp)	! block 13
	sw	t0, 4(t1)	! block 13
	li	t0, 3	! block 13
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 13
	subi	sp, sp, 240	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 240	! block 13
	lw	t1, -232(sp)	! block 13
	sw	t0, 8(t1)	! block 13
	li	t0, 3	! block 13
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 13
	subi	sp, sp, 240	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 240	! block 13
	lw	t1, -232(sp)	! block 13
	sw	t0, 12(t1)	! block 13
	li	t0, 3	! block 13
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 13
	subi	sp, sp, 240	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 240	! block 13
	lw	t1, -232(sp)	! block 13
	sw	t0, 16(t1)	! block 13
	li	t0, 3	! block 13
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 13
	subi	sp, sp, 240	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 240	! block 13
	mv	t1, t0	! block 13
	li	t0, 5	! block 13
	subi	sp, sp, 240	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 240	! block 13
	sw	t0, -236(sp)	! block 13
	li	t0, 3	! block 13
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 13
	subi	sp, sp, 240	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 240	! block 13
	lw	t1, -236(sp)	! block 13
	sw	t0, 4(t1)	! block 13
	li	t0, 3	! block 13
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 13
	subi	sp, sp, 240	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 240	! block 13
	lw	t1, -236(sp)	! block 13
	sw	t0, 8(t1)	! block 13
	li	t0, 3	! block 13
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 13
	subi	sp, sp, 240	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 240	! block 13
	lw	t1, -236(sp)	! block 13
	sw	t0, 12(t1)	! block 13
	li	t0, 3	! block 13
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 13
	subi	sp, sp, 240	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 240	! block 13
	lw	t1, -236(sp)	! block 13
	sw	t0, 16(t1)	! block 13
	li	t0, 1	! block 13
	mv	t1, zero	! block 13
	subi	sp, sp, 240	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 240	! block 13
	sw	t0, -240(sp)	! block 13
	li	t0, 3	! block 13
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 13
	subi	sp, sp, 248	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 248	! block 13
	mv	t1, t0	! block 13
	li	t0, 5	! block 13
	subi	sp, sp, 248	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 248	! block 13
	sw	t0, -244(sp)	! block 13
	li	t0, 3	! block 13
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 13
	subi	sp, sp, 248	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 248	! block 13
	lw	t1, -244(sp)	! block 13
	sw	t0, 4(t1)	! block 13
	li	t0, 3	! block 13
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 13
	subi	sp, sp, 248	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 248	! block 13
	lw	t1, -244(sp)	! block 13
	sw	t0, 8(t1)	! block 13
	li	t0, 3	! block 13
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 13
	subi	sp, sp, 248	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 248	! block 13
	lw	t1, -244(sp)	! block 13
	sw	t0, 12(t1)	! block 13
	li	t0, 3	! block 13
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 13
	subi	sp, sp, 248	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 248	! block 13
	lw	t1, -244(sp)	! block 13
	sw	t0, 16(t1)	! block 13
	mv	t0, hp	! block 13
	addi	hp, hp, 32	! block 13
	lw	t1, -244(sp)	! block 13
	sw	t1, 28(t0)	! block 13
	lw	t1, -240(sp)	! block 13
	sw	t1, 24(t0)	! block 13
	lw	t1, -236(sp)	! block 13
	sw	t1, 20(t0)	! block 13
	lw	t1, -232(sp)	! block 13
	sw	t1, 16(t0)	! block 13
	lw	t1, -228(sp)	! block 13
	sw	t1, 12(t0)	! block 13
	lw	t1, -224(sp)	! block 13
	sw	t1, 8(t0)	! block 13
	lw	t1, -220(sp)	! block 13
	sw	t1, 4(t0)	! block 13
	lw	t1, -216(sp)	! block 13
	sw	t1, 0(t0)	! block 13
	lw	t1, -212(sp)	! block 13
	slli	t2, t1, 2	! block 13
	lw	t1, -208(sp)	! block 13
	add	t1, t1, t2	! block 13
	sw	t0, 0(t1)	! block 13
	lw	t0, -212(sp)	! block 13
	subi	t0, t0, 1	! block 13
	lw	t1, -208(sp)	! block 13
	sw	t1, -208(sp)	! block 13
	sw	t0, -212(sp)	! block 13
	beq zero, zero, 	loop.18715
	jal	zero, bge_cont.24022
bge_else.24021:
	lw	t0, -208(sp)	! block 14
	sw	t0, -248(sp)	! block 14
bge_cont.24022:
	lw	t6, -44(sp)	! block 16
	subi	sp, sp, 256	! block 16
	sw	ra, 0(sp)	! block 16
	lw	tmp, 0(t6)	! block 16
	jalr	ra, tmp, 0	! block 16
	lw	ra, 0(sp)	! block 16
	addi	sp, sp, 256	! block 16
	read_int	t0	! block 16
	read_float	f0	! block 16
	la	tmp, l.16433
	flw	f1, 0(tmp)	! block 16
	fmul	f0, f0, f1	! block 16
	fsw	f0, -252(sp)	! block 16
	flw	f1, -252(sp)	! block 16
	flw	f0, -76(sp)	! block 16
	fmul	f0, f0, f1	! block 16
	floor	f1, f0	! block 16
	flw	f0, -12(sp)	! block 16
	fmul	f1, f1, f0	! block 16
	flw	f0, -252(sp)	! block 16
	fsub	f0, f0, f1	! block 16
	la	tmp, l.16434
	flw	f1, 0(tmp)	! block 16
	fless	t0, f1, f0	! block 16
	bne	t0, zero, beq_else.24023
	flw	f1, -12(sp)	! block 17
	fadd	f0, f0, f1	! block 17
	jal	zero, beq_cont.24024
beq_else.24023:
beq_cont.24024:
	lw	t6, -16(sp)	! block 19
	subi	sp, sp, 256	! block 19
	sw	ra, 0(sp)	! block 19
	lw	tmp, 0(t6)	! block 19
	jalr	ra, tmp, 0	! block 19
	lw	ra, 0(sp)	! block 19
	addi	sp, sp, 256	! block 19
	fneg	f0, f0	! block 19
	lw	t0, -72(sp)	! block 19
	fsw	f0, 4(t0)	! block 19
	read_float	f0	! block 19
	la	tmp, l.16433
	flw	f1, 0(tmp)	! block 19
	fmul	f0, f0, f1	! block 19
	fsw	f0, -256(sp)	! block 19
	flw	f1, -252(sp)	! block 19
	flw	f0, -76(sp)	! block 19
	fmul	f0, f0, f1	! block 19
	floor	f1, f0	! block 19
	flw	f0, -12(sp)	! block 19
	fmul	f1, f1, f0	! block 19
	flw	f0, -252(sp)	! block 19
	fsub	f0, f0, f1	! block 19
	la	tmp, l.16434
	flw	f1, 0(tmp)	! block 19
	fless	t0, f1, f0	! block 19
	bne	t0, zero, beq_else.24025
	flw	f1, -12(sp)	! block 20
	fadd	f0, f0, f1	! block 20
	jal	zero, beq_cont.24026
beq_else.24025:
beq_cont.24026:
	lw	t6, -92(sp)	! block 22
	subi	sp, sp, 264	! block 22
	sw	ra, 0(sp)	! block 22
	lw	tmp, 0(t6)	! block 22
	jalr	ra, tmp, 0	! block 22
	lw	ra, 0(sp)	! block 22
	addi	sp, sp, 264	! block 22
	fsw	f0, -260(sp)	! block 22
	flw	f1, -256(sp)	! block 22
	flw	f0, -76(sp)	! block 22
	fmul	f0, f0, f1	! block 22
	floor	f1, f0	! block 22
	flw	f0, -12(sp)	! block 22
	fmul	f1, f1, f0	! block 22
	flw	f0, -256(sp)	! block 22
	fsub	f0, f0, f1	! block 22
	la	tmp, l.16434
	flw	f1, 0(tmp)	! block 22
	fless	t0, f1, f0	! block 22
	bne	t0, zero, beq_else.24027
	flw	f1, -12(sp)	! block 23
	fadd	f0, f0, f1	! block 23
	jal	zero, beq_cont.24028
beq_else.24027:
beq_cont.24028:
	lw	t6, -16(sp)	! block 25
	subi	sp, sp, 264	! block 25
	sw	ra, 0(sp)	! block 25
	lw	tmp, 0(t6)	! block 25
	jalr	ra, tmp, 0	! block 25
	lw	ra, 0(sp)	! block 25
	addi	sp, sp, 264	! block 25
	flw	f1, -260(sp)	! block 25
	fmul	f0, f1, f0	! block 25
	lw	t0, -72(sp)	! block 25
	fsw	f0, 0(t0)	! block 25
	flw	f1, -256(sp)	! block 25
	flw	f0, -76(sp)	! block 25
	fmul	f0, f0, f1	! block 25
	floor	f1, f0	! block 25
	flw	f0, -12(sp)	! block 25
	fmul	f1, f1, f0	! block 25
	flw	f0, -256(sp)	! block 25
	fsub	f0, f0, f1	! block 25
	la	tmp, l.16434
	flw	f1, 0(tmp)	! block 25
	fless	t0, f1, f0	! block 25
	bne	t0, zero, beq_else.24029
	flw	f1, -12(sp)	! block 26
	fadd	f0, f0, f1	! block 26
	jal	zero, beq_cont.24030
beq_else.24029:
beq_cont.24030:
	lw	t6, -92(sp)	! block 28
	subi	sp, sp, 264	! block 28
	sw	ra, 0(sp)	! block 28
	lw	tmp, 0(t6)	! block 28
	jalr	ra, tmp, 0	! block 28
	lw	ra, 0(sp)	! block 28
	addi	sp, sp, 264	! block 28
	flw	f1, -260(sp)	! block 28
	fmul	f0, f1, f0	! block 28
	lw	t0, -72(sp)	! block 28
	fsw	f0, 8(t0)	! block 28
	read_float	f0	! block 28
	lw	t0, -100(sp)	! block 28
	fsw	f0, 0(t0)	! block 28
	li	t0, 0	! block 28
	sw	t0, -264(sp)	! block 28
loop.18813:
	li	t0, 60	! block 29
	lw	t1, -264(sp)	! block 29
	blt	t1, t0, bge_else.24031
	jal	zero, bge_cont.24032
bge_else.24031:
	lw	t6, -48(sp)	! block 31
	lw	t0, -264(sp)	! block 31
	subi	sp, sp, 272	! block 31
	sw	ra, 0(sp)	! block 31
	lw	tmp, 0(t6)	! block 31
	jalr	ra, tmp, 0	! block 31
	lw	ra, 0(sp)	! block 31
	addi	sp, sp, 272	! block 31
	bne	t0, zero, beq_else.24033
	lw	t0, -64(sp)	! block 32
	lw	t1, -264(sp)	! block 32
	sw	t1, 0(t0)	! block 32
	jal	zero, beq_cont.24034
beq_else.24033:
	lw	t0, -264(sp)	! block 33
	addi	t0, t0, 1	! block 33
	sw	t0, -264(sp)	! block 33
	beq zero, zero, 	loop.18813
beq_cont.24034:
bge_cont.24032:
	li	t0, 0	! block 36
	sw	t0, -268(sp)	! block 36
loop.18817:
	read_int	t0	! block 37
	sw	t0, -272(sp)	! block 37
	li	t1, -1	! block 37
	lw	t0, -272(sp)	! block 37
	bne	t0, t1, beq_else.24035
	li	t0, 1	! block 38
	subi	sp, sp, 280	! block 38
	sw	ra, 0(sp)	! block 38
	jal	ra, min_caml_create_array	! block 38
	lw	ra, 0(sp)	! block 38
	addi	sp, sp, 280	! block 38
	jal	zero, beq_cont.24036
beq_else.24035:
	li	t0, 1	! block 39
	subi	sp, sp, 280	! block 39
	sw	ra, 0(sp)	! block 39
	jal	ra, read_net_item.2659	! block 39
	lw	ra, 0(sp)	! block 39
	addi	sp, sp, 280	! block 39
	lw	t1, -272(sp)	! block 39
	sw	t1, 0(t0)	! block 39
beq_cont.24036:
	lw	t1, 0(t0)	! block 40
	li	t2, -1	! block 40
	bne	t1, t2, beq_else.24037
	jal	zero, beq_cont.24038
beq_else.24037:
	lw	t1, -268(sp)	! block 42
	slli	t2, t1, 2	! block 42
	lw	t1, -104(sp)	! block 42
	add	t1, t1, t2	! block 42
	sw	t0, 0(t1)	! block 42
	lw	t0, -268(sp)	! block 42
	addi	t0, t0, 1	! block 42
	sw	t0, -268(sp)	! block 42
	beq zero, zero, 	loop.18817
beq_cont.24038:
	read_int	t0	! block 44
	sw	t0, -276(sp)	! block 44
	li	t1, -1	! block 44
	lw	t0, -276(sp)	! block 44
	bne	t0, t1, beq_else.24039
	li	t0, 1	! block 45
	subi	sp, sp, 280	! block 45
	sw	ra, 0(sp)	! block 45
	jal	ra, min_caml_create_array	! block 45
	lw	ra, 0(sp)	! block 45
	addi	sp, sp, 280	! block 45
	sw	t0, -280(sp)	! block 45
	jal	zero, beq_cont.24040
beq_else.24039:
	li	t0, 1	! block 46
	subi	sp, sp, 288	! block 46
	sw	ra, 0(sp)	! block 46
	jal	ra, read_net_item.2659	! block 46
	lw	ra, 0(sp)	! block 46
	addi	sp, sp, 288	! block 46
	lw	t1, -276(sp)	! block 46
	sw	t1, 0(t0)	! block 46
	sw	t0, -280(sp)	! block 46
beq_cont.24040:
	li	t0, 0	! block 47
	lw	t1, -280(sp)	! block 47
	lw	t1, 0(t1)	! block 47
	li	t2, -1	! block 47
	bne	t1, t2, beq_else.24041
	li	t0, 1	! block 48
	lw	t1, -280(sp)	! block 48
	subi	sp, sp, 288	! block 48
	sw	ra, 0(sp)	! block 48
	jal	ra, min_caml_create_array	! block 48
	lw	ra, 0(sp)	! block 48
	addi	sp, sp, 288	! block 48
	jal	zero, beq_cont.24042
beq_else.24041:
	subi	sp, sp, 288	! block 49
	sw	ra, 0(sp)	! block 49
	jal	ra, read_net_item.2659	! block 49
	lw	ra, 0(sp)	! block 49
	addi	sp, sp, 288	! block 49
	sw	t0, -284(sp)	! block 49
	lw	t0, -284(sp)	! block 49
	lw	t0, 0(t0)	! block 49
	li	t1, -1	! block 49
	bne	t0, t1, beq_else.24043
	li	t0, 2	! block 50
	lw	t1, -284(sp)	! block 50
	subi	sp, sp, 288	! block 50
	sw	ra, 0(sp)	! block 50
	jal	ra, min_caml_create_array	! block 50
	lw	ra, 0(sp)	! block 50
	addi	sp, sp, 288	! block 50
	jal	zero, beq_cont.24044
beq_else.24043:
	li	t0, 2	! block 51
	subi	sp, sp, 288	! block 51
	sw	ra, 0(sp)	! block 51
	jal	ra, read_or_network.2661	! block 51
	lw	ra, 0(sp)	! block 51
	addi	sp, sp, 288	! block 51
	lw	t1, -284(sp)	! block 51
	sw	t1, 4(t0)	! block 51
beq_cont.24044:
	lw	t1, -280(sp)	! block 52
	sw	t1, 0(t0)	! block 52
beq_cont.24042:
	lw	t1, -56(sp)	! block 53
	sw	t0, 0(t1)	! block 53
	li	t0, 80	! block 53
	print_char	t0	! block 53
	lw	t0, -4(sp)	! block 53
	addi	t0, t0, 48	! block 53
	print_char	t0	! block 53
	li	t0, 10	! block 53
	print_char	t0	! block 53
	lw	t0, -80(sp)	! block 53
	lw	t0, 0(t0)	! block 53
	li	t2, 0	! block 53
	li	t3, 0	! block 53
loop.18841:
	li	t1, 100	! block 54
	blt	t0, t1, bge_else.24045
	addi	t1, t2, 1	! block 55
	subi	t0, t0, 100	! block 55
	mv	t2, t1	! block 55
	li	t3, 1	! block 55
	beq zero, zero, 	loop.18841
	jal	zero, bge_cont.24046
bge_else.24045:
	blt	zero, t2, bge_else.24047
	jal	zero, bge_cont.24048
bge_else.24047:
	addi	t1, t2, 48	! block 58
	print_char	t1	! block 58
bge_cont.24048:
	li	t1, 0	! block 59
	mv	t2, t0	! block 59
	mv	t0, t3	! block 59
loop.18842:
	li	t3, 10	! block 60
	blt	t2, t3, bge_else.24049
	addi	t1, t1, 1	! block 61
	subi	t2, t2, 10	! block 61
	beq zero, zero, 	loop.18842
	jal	zero, bge_cont.24050
bge_else.24049:
	bne	t0, zero, beq_else.24051
	blt	zero, t1, bge_else.24053
	jal	zero, bge_cont.24054
bge_else.24053:
	addi	t0, t1, 48	! block 66
	print_char	t0	! block 66
bge_cont.24054:
	jal	zero, beq_cont.24052
beq_else.24051:
	addi	t0, t1, 48	! block 64
	print_char	t0	! block 64
beq_cont.24052:
	addi	t0, t2, 48	! block 68
	print_char	t0	! block 68
bge_cont.24050:
bge_cont.24046:
	li	t0, 32	! block 72
	print_char	t0	! block 72
	lw	t0, -80(sp)	! block 72
	lw	t0, 4(t0)	! block 72
	li	t2, 0	! block 72
	li	t3, 0	! block 72
loop.18850:
	li	t1, 100	! block 73
	blt	t0, t1, bge_else.24055
	addi	t1, t2, 1	! block 74
	subi	t0, t0, 100	! block 74
	mv	t2, t1	! block 74
	li	t3, 1	! block 74
	beq zero, zero, 	loop.18850
	jal	zero, bge_cont.24056
bge_else.24055:
	blt	zero, t2, bge_else.24057
	jal	zero, bge_cont.24058
bge_else.24057:
	addi	t1, t2, 48	! block 77
	print_char	t1	! block 77
bge_cont.24058:
	li	t1, 0	! block 78
	mv	t2, t0	! block 78
	mv	t0, t3	! block 78
loop.18851:
	li	t3, 10	! block 79
	blt	t2, t3, bge_else.24059
	addi	t1, t1, 1	! block 80
	subi	t2, t2, 10	! block 80
	beq zero, zero, 	loop.18851
	jal	zero, bge_cont.24060
bge_else.24059:
	bne	t0, zero, beq_else.24061
	blt	zero, t1, bge_else.24063
	jal	zero, bge_cont.24064
bge_else.24063:
	addi	t0, t1, 48	! block 85
	print_char	t0	! block 85
bge_cont.24064:
	jal	zero, beq_cont.24062
beq_else.24061:
	addi	t0, t1, 48	! block 83
	print_char	t0	! block 83
beq_cont.24062:
	addi	t0, t2, 48	! block 87
	print_char	t0	! block 87
bge_cont.24060:
bge_cont.24056:
	li	t0, 32	! block 91
	print_char	t0	! block 91
	li	t2, 0	! block 91
	li	t0, 255	! block 91
	li	t3, 0	! block 91
loop.18858:
	li	t1, 100	! block 92
	blt	t0, t1, bge_else.24065
	addi	t1, t2, 1	! block 93
	subi	t0, t0, 100	! block 93
	mv	t2, t1	! block 93
	li	t3, 1	! block 93
	beq zero, zero, 	loop.18858
	jal	zero, bge_cont.24066
bge_else.24065:
	blt	zero, t2, bge_else.24067
	jal	zero, bge_cont.24068
bge_else.24067:
	addi	t1, t2, 48	! block 96
	print_char	t1	! block 96
bge_cont.24068:
	li	t1, 0	! block 97
	mv	t2, t0	! block 97
	mv	t0, t3	! block 97
loop.18859:
	li	t3, 10	! block 98
	blt	t2, t3, bge_else.24069
	addi	t1, t1, 1	! block 99
	subi	t2, t2, 10	! block 99
	beq zero, zero, 	loop.18859
	jal	zero, bge_cont.24070
bge_else.24069:
	bne	t0, zero, beq_else.24071
	blt	zero, t1, bge_else.24073
	jal	zero, bge_cont.24074
bge_else.24073:
	addi	t0, t1, 48	! block 104
	print_char	t0	! block 104
bge_cont.24074:
	jal	zero, beq_cont.24072
beq_else.24071:
	addi	t0, t1, 48	! block 102
	print_char	t0	! block 102
beq_cont.24072:
	addi	t0, t2, 48	! block 106
	print_char	t0	! block 106
bge_cont.24070:
bge_cont.24066:
	li	t0, 10	! block 110
	print_char	t0	! block 110
	li	t0, 4	! block 110
	sw	t0, -288(sp)	! block 110
loop.18866:
	lw	t0, -288(sp)	! block 111
	blt	t0, zero, bge_else.24075
	li	t0, 120	! block 112
	sw	t0, -292(sp)	! block 112
	li	t0, 3	! block 112
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 112
	subi	sp, sp, 296	! block 112
	sw	ra, 0(sp)	! block 112
	jal	ra, min_caml_create_float_array	! block 112
	lw	ra, 0(sp)	! block 112
	addi	sp, sp, 296	! block 112
	sw	t0, -296(sp)	! block 112
	lw	t0, -64(sp)	! block 112
	lw	t0, 0(t0)	! block 112
	lw	t1, -296(sp)	! block 112
	subi	sp, sp, 304	! block 112
	sw	ra, 0(sp)	! block 112
	jal	ra, min_caml_create_array	! block 112
	lw	ra, 0(sp)	! block 112
	addi	sp, sp, 304	! block 112
	mv	t1, hp	! block 112
	addi	hp, hp, 8	! block 112
	sw	t0, 4(t1)	! block 112
	lw	t0, -296(sp)	! block 112
	sw	t0, 0(t1)	! block 112
	lw	t0, -292(sp)	! block 112
	subi	sp, sp, 304	! block 112
	sw	ra, 0(sp)	! block 112
	jal	ra, min_caml_create_array	! block 112
	lw	ra, 0(sp)	! block 112
	addi	sp, sp, 304	! block 112
	lw	t1, -288(sp)	! block 112
	slli	t2, t1, 2	! block 112
	lw	t1, -88(sp)	! block 112
	add	t1, t1, t2	! block 112
	sw	t0, 0(t1)	! block 112
	lw	t0, -288(sp)	! block 112
	slli	t1, t0, 2	! block 112
	lw	t0, -88(sp)	! block 112
	add	t0, t0, t1	! block 112
	lw	t0, 0(t0)	! block 112
	sw	t0, -300(sp)	! block 112
	li	t0, 118	! block 112
	sw	t0, -304(sp)	! block 112
loop.18879:
	lw	t0, -304(sp)	! block 114
	blt	t0, zero, bge_else.24077
	li	t0, 3	! block 115
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 115
	subi	sp, sp, 312	! block 115
	sw	ra, 0(sp)	! block 115
	jal	ra, min_caml_create_float_array	! block 115
	lw	ra, 0(sp)	! block 115
	addi	sp, sp, 312	! block 115
	sw	t0, -308(sp)	! block 115
	lw	t0, -64(sp)	! block 115
	lw	t0, 0(t0)	! block 115
	lw	t1, -308(sp)	! block 115
	subi	sp, sp, 312	! block 115
	sw	ra, 0(sp)	! block 115
	jal	ra, min_caml_create_array	! block 115
	lw	ra, 0(sp)	! block 115
	addi	sp, sp, 312	! block 115
	mv	t1, hp	! block 115
	addi	hp, hp, 8	! block 115
	sw	t0, 4(t1)	! block 115
	lw	t0, -308(sp)	! block 115
	sw	t0, 0(t1)	! block 115
	lw	t0, -304(sp)	! block 115
	slli	t2, t0, 2	! block 115
	lw	t0, -300(sp)	! block 115
	add	t0, t0, t2	! block 115
	sw	t1, 0(t0)	! block 115
	lw	t0, -304(sp)	! block 115
	subi	t0, t0, 1	! block 115
	lw	t1, -300(sp)	! block 115
	sw	t1, -300(sp)	! block 115
	sw	t0, -304(sp)	! block 115
	beq zero, zero, 	loop.18879
	jal	zero, bge_cont.24078
bge_else.24077:
bge_cont.24078:
	lw	t0, -288(sp)	! block 118
	subi	t0, t0, 1	! block 118
	sw	t0, -288(sp)	! block 118
	beq zero, zero, 	loop.18866
	jal	zero, bge_cont.24076
bge_else.24075:
bge_cont.24076:
	li	t0, 9	! block 120
	lw	t6, -96(sp)	! block 120
	mv	t1, zero	! block 120
	mv	t2, zero	! block 120
	subi	sp, sp, 312	! block 120
	sw	ra, 0(sp)	! block 120
	lw	tmp, 0(t6)	! block 120
	jalr	ra, tmp, 0	! block 120
	lw	ra, 0(sp)	! block 120
	addi	sp, sp, 312	! block 120
	li	t0, 4	! block 120
	sw	t0, -312(sp)	! block 120
loop.18895:
	lw	t0, -312(sp)	! block 121
	blt	t0, zero, bge_else.24079
	lw	t0, -312(sp)	! block 122
	slli	t1, t0, 2	! block 122
	lw	t0, -88(sp)	! block 122
	add	t0, t0, t1	! block 122
	lw	t0, 0(t0)	! block 122
	sw	t0, -316(sp)	! block 122
	li	t0, 119	! block 122
	sw	t0, -320(sp)	! block 122
loop.18897:
	lw	t0, -320(sp)	! block 124
	blt	t0, zero, bge_else.24081
	lw	t0, -320(sp)	! block 125
	slli	t1, t0, 2	! block 125
	lw	t0, -316(sp)	! block 125
	add	t0, t0, t1	! block 125
	lw	t1, 0(t0)	! block 125
	lw	t0, -64(sp)	! block 125
	lw	t0, 0(t0)	! block 125
	li	t2, 1	! block 125
	sw	t2, -324(sp)	! block 125
	subi	t0, t0, 1	! block 125
	sw	t1, -328(sp)	! block 125
	sw	t0, -332(sp)	! block 125
loop.18900:
	lw	t0, -332(sp)	! block 127
	blt	t0, zero, bge_else.24083
	lw	t0, -332(sp)	! block 128
	slli	t1, t0, 2	! block 128
	lw	t0, -60(sp)	! block 128
	add	t0, t0, t1	! block 128
	lw	t1, 0(t0)	! block 128
	lw	t0, -328(sp)	! block 128
	lw	t0, 4(t0)	! block 128
	sw	t0, -336(sp)	! block 128
	lw	t0, -328(sp)	! block 128
	lw	t0, 0(t0)	! block 128
	lw	t2, 4(t1)	! block 128
	lw	t3, -324(sp)	! block 128
	bne	t2, t3, beq_else.24085
	subi	sp, sp, 344	! block 130
	sw	ra, 0(sp)	! block 130
	jal	ra, setup_rect_table.2751	! block 130
	lw	ra, 0(sp)	! block 130
	addi	sp, sp, 344	! block 130
	lw	t1, -332(sp)	! block 130
	slli	t2, t1, 2	! block 130
	lw	t1, -336(sp)	! block 130
	add	t1, t1, t2	! block 130
	sw	t0, 0(t1)	! block 130
	jal	zero, beq_cont.24086
beq_else.24085:
	li	t3, 2	! block 131
	bne	t2, t3, beq_else.24087
	subi	sp, sp, 344	! block 132
	sw	ra, 0(sp)	! block 132
	jal	ra, setup_surface_table.2754	! block 132
	lw	ra, 0(sp)	! block 132
	addi	sp, sp, 344	! block 132
	lw	t1, -332(sp)	! block 132
	slli	t2, t1, 2	! block 132
	lw	t1, -336(sp)	! block 132
	add	t1, t1, t2	! block 132
	sw	t0, 0(t1)	! block 132
	jal	zero, beq_cont.24088
beq_else.24087:
	subi	sp, sp, 344	! block 133
	sw	ra, 0(sp)	! block 133
	jal	ra, setup_second_table.2757	! block 133
	lw	ra, 0(sp)	! block 133
	addi	sp, sp, 344	! block 133
	lw	t1, -332(sp)	! block 133
	slli	t2, t1, 2	! block 133
	lw	t1, -336(sp)	! block 133
	add	t1, t1, t2	! block 133
	sw	t0, 0(t1)	! block 133
beq_cont.24088:
beq_cont.24086:
	lw	t0, -332(sp)	! block 135
	subi	t0, t0, 1	! block 135
	lw	t1, -328(sp)	! block 135
	sw	t1, -328(sp)	! block 135
	sw	t0, -332(sp)	! block 135
	beq zero, zero, 	loop.18900
	jal	zero, bge_cont.24084
bge_else.24083:
bge_cont.24084:
	lw	t0, -320(sp)	! block 137
	subi	t0, t0, 1	! block 137
	lw	t1, -316(sp)	! block 137
	sw	t1, -316(sp)	! block 137
	sw	t0, -320(sp)	! block 137
	beq zero, zero, 	loop.18897
	jal	zero, bge_cont.24082
bge_else.24081:
bge_cont.24082:
	lw	t0, -312(sp)	! block 139
	subi	t0, t0, 1	! block 139
	sw	t0, -312(sp)	! block 139
	beq zero, zero, 	loop.18895
	jal	zero, bge_cont.24080
bge_else.24079:
bge_cont.24080:
	lw	t0, -72(sp)	! block 141
	flw	f0, 0(t0)	! block 141
	lw	t0, -8(sp)	! block 141
	fsw	f0, 0(t0)	! block 141
	lw	t0, -72(sp)	! block 141
	flw	f0, 4(t0)	! block 141
	lw	t0, -8(sp)	! block 141
	fsw	f0, 4(t0)	! block 141
	lw	t0, -72(sp)	! block 141
	flw	f0, 8(t0)	! block 141
	lw	t0, -8(sp)	! block 141
	fsw	f0, 8(t0)	! block 141
	lw	t0, -64(sp)	! block 141
	lw	t0, 0(t0)	! block 141
	li	t1, 1	! block 141
	sw	t1, -340(sp)	! block 141
	subi	t0, t0, 1	! block 141
	lw	t1, -68(sp)	! block 141
	sw	t1, -344(sp)	! block 141
	sw	t0, -348(sp)	! block 141
loop.18923:
	lw	t0, -348(sp)	! block 142
	blt	t0, zero, bge_else.24089
	lw	t0, -348(sp)	! block 143
	slli	t1, t0, 2	! block 143
	lw	t0, -60(sp)	! block 143
	add	t0, t0, t1	! block 143
	lw	t1, 0(t0)	! block 143
	lw	t0, -344(sp)	! block 143
	lw	t0, 4(t0)	! block 143
	sw	t0, -352(sp)	! block 143
	lw	t0, -344(sp)	! block 143
	lw	t0, 0(t0)	! block 143
	lw	t2, 4(t1)	! block 143
	lw	t3, -340(sp)	! block 143
	bne	t2, t3, beq_else.24091
	subi	sp, sp, 360	! block 145
	sw	ra, 0(sp)	! block 145
	jal	ra, setup_rect_table.2751	! block 145
	lw	ra, 0(sp)	! block 145
	addi	sp, sp, 360	! block 145
	lw	t1, -348(sp)	! block 145
	slli	t2, t1, 2	! block 145
	lw	t1, -352(sp)	! block 145
	add	t1, t1, t2	! block 145
	sw	t0, 0(t1)	! block 145
	jal	zero, beq_cont.24092
beq_else.24091:
	li	t3, 2	! block 146
	bne	t2, t3, beq_else.24093
	subi	sp, sp, 360	! block 147
	sw	ra, 0(sp)	! block 147
	jal	ra, setup_surface_table.2754	! block 147
	lw	ra, 0(sp)	! block 147
	addi	sp, sp, 360	! block 147
	lw	t1, -348(sp)	! block 147
	slli	t2, t1, 2	! block 147
	lw	t1, -352(sp)	! block 147
	add	t1, t1, t2	! block 147
	sw	t0, 0(t1)	! block 147
	jal	zero, beq_cont.24094
beq_else.24093:
	subi	sp, sp, 360	! block 148
	sw	ra, 0(sp)	! block 148
	jal	ra, setup_second_table.2757	! block 148
	lw	ra, 0(sp)	! block 148
	addi	sp, sp, 360	! block 148
	lw	t1, -348(sp)	! block 148
	slli	t2, t1, 2	! block 148
	lw	t1, -352(sp)	! block 148
	add	t1, t1, t2	! block 148
	sw	t0, 0(t1)	! block 148
beq_cont.24094:
beq_cont.24092:
	lw	t0, -348(sp)	! block 150
	subi	t0, t0, 1	! block 150
	lw	t1, -344(sp)	! block 150
	sw	t1, -344(sp)	! block 150
	sw	t0, -348(sp)	! block 150
	beq zero, zero, 	loop.18923
	jal	zero, bge_cont.24090
bge_else.24089:
bge_cont.24090:
	lw	t0, -64(sp)	! block 152
	lw	t0, 0(t0)	! block 152
	subi	t0, t0, 1	! block 152
	blt	t0, zero, bge_else.24095
	slli	t2, t0, 2	! block 153
	lw	t1, -60(sp)	! block 153
	add	t1, t1, t2	! block 153
	lw	t1, 0(t1)	! block 153
	lw	t2, 8(t1)	! block 153
	li	t3, 2	! block 153
	bne	t2, t3, beq_else.24097
	lw	t2, 28(t1)	! block 155
	flw	f0, 0(t2)	! block 155
	la	tmp, l.16399
	flw	f1, 0(tmp)	! block 155
	fless	t2, f0, f1	! block 155
	bne	t2, zero, beq_else.24099
	jal	zero, beq_cont.24100
beq_else.24099:
	lw	t2, 4(t1)	! block 158
	li	t3, 1	! block 158
	bne	t2, t3, beq_else.24101
	lw	t6, -24(sp)	! block 159
	subi	sp, sp, 360	! block 159
	sw	ra, 0(sp)	! block 159
	lw	tmp, 0(t6)	! block 159
	jalr	ra, tmp, 0	! block 159
	lw	ra, 0(sp)	! block 159
	addi	sp, sp, 360	! block 159
	jal	zero, beq_cont.24102
beq_else.24101:
	li	t3, 2	! block 160
	bne	t2, t3, beq_else.24103
	lw	t6, -20(sp)	! block 161
	subi	sp, sp, 360	! block 161
	sw	ra, 0(sp)	! block 161
	lw	tmp, 0(t6)	! block 161
	jalr	ra, tmp, 0	! block 161
	lw	ra, 0(sp)	! block 161
	addi	sp, sp, 360	! block 161
	jal	zero, beq_cont.24104
beq_else.24103:
beq_cont.24104:
beq_cont.24102:
beq_cont.24100:
	jal	zero, beq_cont.24098
beq_else.24097:
beq_cont.24098:
	jal	zero, bge_cont.24096
bge_else.24095:
bge_cont.24096:
	lw	t0, -40(sp)	! block 167
	flw	f0, 0(t0)	! block 167
	lw	t0, -84(sp)	! block 167
	lw	t0, 4(t0)	! block 167
	sub	t0, zero, t0	! block 167
	itof	f1, t0	! block 167
	fmul	f3, f0, f1	! block 167
	lw	t0, -32(sp)	! block 167
	flw	f0, 0(t0)	! block 167
	fmul	f0, f0, f3	! block 167
	lw	t0, -28(sp)	! block 167
	flw	f1, 0(t0)	! block 167
	fadd	f0, f0, f1	! block 167
	lw	t0, -32(sp)	! block 167
	flw	f1, 4(t0)	! block 167
	fmul	f1, f1, f3	! block 167
	lw	t0, -28(sp)	! block 167
	flw	f2, 4(t0)	! block 167
	fadd	f1, f1, f2	! block 167
	lw	t0, -32(sp)	! block 167
	flw	f2, 8(t0)	! block 167
	fmul	f2, f2, f3	! block 167
	lw	t0, -28(sp)	! block 167
	flw	f3, 8(t0)	! block 167
	fadd	f2, f2, f3	! block 167
	lw	t0, -80(sp)	! block 167
	lw	t0, 0(t0)	! block 167
	subi	t1, t0, 1	! block 167
	lw	t6, -52(sp)	! block 167
	lw	t0, -200(sp)	! block 167
	mv	t2, zero	! block 167
	subi	sp, sp, 360	! block 167
	sw	ra, 0(sp)	! block 167
	lw	tmp, 0(t6)	! block 167
	jalr	ra, tmp, 0	! block 167
	lw	ra, 0(sp)	! block 167
	addi	sp, sp, 360	! block 167
	li	t0, 0	! block 167
	sw	t0, -356(sp)	! block 167
	lw	t0, -152(sp)	! block 167
	sw	t0, -360(sp)	! block 167
	lw	t0, -200(sp)	! block 167
	sw	t0, -364(sp)	! block 167
	lw	t0, -248(sp)	! block 167
	sw	t0, -368(sp)	! block 167
	li	t0, 2	! block 167
	sw	t0, -372(sp)	! block 167
	lw	t0, -4(sp)	! block 167
	sw	t0, -376(sp)	! block 167
loop.18958:
	lw	t0, -80(sp)	! block 168
	lw	t1, 4(t0)	! block 168
	lw	t0, -356(sp)	! block 168
	blt	t0, t1, bge_else.24105
	ret
bge_else.24105:
	subi	t1, t1, 1	! block 170
	lw	t0, -356(sp)	! block 170
	blt	t0, t1, bge_else.24106
	jal	zero, bge_cont.24107
bge_else.24106:
	lw	t0, -356(sp)	! block 172
	addi	t1, t0, 1	! block 172
	lw	t0, -40(sp)	! block 172
	flw	f0, 0(t0)	! block 172
	lw	t0, -84(sp)	! block 172
	lw	t0, 4(t0)	! block 172
	sub	t0, t1, t0	! block 172
	itof	f1, t0	! block 172
	fmul	f3, f0, f1	! block 172
	lw	t0, -32(sp)	! block 172
	flw	f0, 0(t0)	! block 172
	fmul	f0, f0, f3	! block 172
	lw	t0, -28(sp)	! block 172
	flw	f1, 0(t0)	! block 172
	fadd	f0, f0, f1	! block 172
	lw	t0, -32(sp)	! block 172
	flw	f1, 4(t0)	! block 172
	fmul	f1, f1, f3	! block 172
	lw	t0, -28(sp)	! block 172
	flw	f2, 4(t0)	! block 172
	fadd	f1, f1, f2	! block 172
	lw	t0, -32(sp)	! block 172
	flw	f2, 8(t0)	! block 172
	fmul	f2, f2, f3	! block 172
	lw	t0, -28(sp)	! block 172
	flw	f3, 8(t0)	! block 172
	fadd	f2, f2, f3	! block 172
	lw	t0, -80(sp)	! block 172
	lw	t0, 0(t0)	! block 172
	subi	t1, t0, 1	! block 172
	lw	t6, -52(sp)	! block 172
	lw	t0, -368(sp)	! block 172
	lw	t2, -372(sp)	! block 172
	subi	sp, sp, 384	! block 172
	sw	ra, 0(sp)	! block 172
	lw	tmp, 0(t6)	! block 172
	jalr	ra, tmp, 0	! block 172
	lw	ra, 0(sp)	! block 172
	addi	sp, sp, 384	! block 172
bge_cont.24107:
	lw	t6, -36(sp)	! block 173
	mv	t0, zero	! block 173
	lw	t1, -356(sp)	! block 173
	lw	t2, -360(sp)	! block 173
	lw	t3, -364(sp)	! block 173
	lw	t4, -368(sp)	! block 173
	lw	t5, -376(sp)	! block 173
	subi	sp, sp, 384	! block 173
	sw	ra, 0(sp)	! block 173
	lw	tmp, 0(t6)	! block 173
	jalr	ra, tmp, 0	! block 173
	lw	ra, 0(sp)	! block 173
	addi	sp, sp, 384	! block 173
	lw	t0, -356(sp)	! block 173
	addi	t2, t0, 1	! block 173
	lw	t0, -372(sp)	! block 173
	addi	t0, t0, 2	! block 173
	li	t1, 5	! block 173
	blt	t0, t1, bge_else.24108
	subi	t1, t0, 5	! block 174
	jal	zero, bge_cont.24109
bge_else.24108:
	mv	t1, t0	! block 175
bge_cont.24109:
	mv	t5, t2	! block 176
	lw	t4, -364(sp)	! block 176
	lw	t3, -368(sp)	! block 176
	lw	t0, -360(sp)	! block 176
	lw	t2, -376(sp)	! block 176
	sw	t5, -356(sp)	! block 176
	sw	t4, -360(sp)	! block 176
	sw	t3, -364(sp)	! block 176
	sw	t0, -368(sp)	! block 176
	sw	t1, -372(sp)	! block 176
	sw	t2, -376(sp)	! block 176
	beq zero, zero, 	loop.18958
_min_caml_start: # main entry point
	subi sp, sp, 4
	sw ra, 0(sp)
#	main program starts
	li	t0, 1	! block 1
	mv	t1, zero	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	sw	t0, -4(sp)	! block 1
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 1
	mv	t0, zero	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	li	t2, 60	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 48	! block 1
	sw	t0, 40(t1)	! block 1
	sw	t0, 36(t1)	! block 1
	sw	t0, 32(t1)	! block 1
	sw	t0, 28(t1)	! block 1
	sw	zero, 24(t1)	! block 1
	sw	t0, 20(t1)	! block 1
	sw	t0, 16(t1)	! block 1
	sw	zero, 12(t1)	! block 1
	sw	zero, 8(t1)	! block 1
	sw	zero, 4(t1)	! block 1
	sw	zero, 0(t1)	! block 1
	mv	t0, t2	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	mv	s2, t0	! block 1
	li	t0, 3	! block 1
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	sw	t0, -8(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	sw	t0, -12(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	sw	t0, -16(sp)	! block 1
	li	t0, 1	! block 1
	la	tmp, l.17330
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	sw	t0, -20(sp)	! block 1
	li	s0, 50	! block 1
	li	t0, 1	! block 1
	li	t1, -1	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	mv	t1, t0	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	sw	t0, -24(sp)	! block 1
	li	s0, 1	! block 1
	lw	t0, -24(sp)	! block 1
	lw	t1, 0(t0)	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	mv	t1, t0	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	sw	t0, -28(sp)	! block 1
	li	t0, 1	! block 1
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	mv	s1, t0	! block 1
	li	t0, 1	! block 1
	mv	t1, zero	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	sw	t0, -32(sp)	! block 1
	li	t0, 1	! block 1
	la	tmp, l.17216
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	sw	t0, -36(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	sw	t0, -40(sp)	! block 1
	li	t0, 1	! block 1
	mv	t1, zero	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	sw	t0, -44(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	sw	t0, -48(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 56	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 56	! block 1
	sw	t0, -52(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 56	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 56	! block 1
	sw	t0, -56(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 64	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 64	! block 1
	sw	t0, -60(sp)	! block 1
	li	t0, 2	! block 1
	mv	t1, zero	! block 1
	subi	sp, sp, 64	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 64	! block 1
	sw	t0, -64(sp)	! block 1
	li	t0, 2	! block 1
	mv	t1, zero	! block 1
	subi	sp, sp, 72	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 72	! block 1
	sw	t0, -68(sp)	! block 1
	li	t0, 1	! block 1
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 72	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 72	! block 1
	sw	t0, -72(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 80	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 80	! block 1
	sw	t0, -76(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 80	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 80	! block 1
	sw	t0, -80(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 88	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 88	! block 1
	sw	t0, -84(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 88	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 88	! block 1
	sw	t0, -88(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 96	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 96	! block 1
	sw	t0, -92(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 96	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 96	! block 1
	sw	t0, -96(sp)	! block 1
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 1
	mv	t0, zero	! block 1
	subi	sp, sp, 104	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 104	! block 1
	mv	s0, t0	! block 1
	mv	t0, zero	! block 1
	mv	t1, s0	! block 1
	subi	sp, sp, 104	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 104	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 8	! block 1
	sw	t0, 4(t1)	! block 1
	sw	s0, 0(t1)	! block 1
	mv	t0, zero	! block 1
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
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 1
	mv	t0, zero	! block 1
	subi	sp, sp, 104	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 104	! block 1
	mv	s0, t0	! block 1
	li	t0, 3	! block 1
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 104	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 104	! block 1
	sw	t0, -104(sp)	! block 1
	li	t0, 60	! block 1
	mv	t1, s0	! block 1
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
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 1
	mv	t0, zero	! block 1
	subi	sp, sp, 120	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 120	! block 1
	mv	s0, t0	! block 1
	mv	t0, zero	! block 1
	mv	t1, s0	! block 1
	subi	sp, sp, 120	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 120	! block 1
	mv	t2, hp	! block 1
	addi	hp, hp, 8	! block 1
	sw	t0, 4(t2)	! block 1
	sw	s0, 0(t2)	! block 1
	li	t0, 180	! block 1
	la	tmp, l.16434
	flw	f0, 0(tmp)	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 16	! block 1
	fsw	f0, 8(t1)	! block 1
	sw	t2, 4(t1)	! block 1
	sw	zero, 0(t1)	! block 1
	subi	sp, sp, 120	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 120	! block 1
	sw	t0, -116(sp)	! block 1
	li	t0, 1	! block 1
	mv	t1, zero	! block 1
	subi	sp, sp, 120	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 120	! block 1
	sw	t0, -120(sp)	! block 1
	la	tmp, l.19093
	flw	f1, 0(tmp)	! block 1
	la	tmp, l.19094
	flw	f2, 0(tmp)	! block 1
	la	tmp, l.19095
	flw	f3, 0(tmp)	! block 1
	la	tmp, l.19096
	flw	f4, 0(tmp)	! block 1
	la	tmp, l.19097
	flw	f0, 0(tmp)	! block 1
	sw	hp, -124(sp)	! block 1
	addi	hp, hp, 32	! block 1
	la	t1, sin_reduce_to_pi.2509
	lw	t0, -124(sp)	! block 1
	sw	t1, 0(t0)	! block 1
	lw	t0, -124(sp)	! block 1
	fsw	f3, 24(t0)	! block 1
	lw	t0, -124(sp)	! block 1
	fsw	f2, 16(t0)	! block 1
	lw	t0, -124(sp)	! block 1
	fsw	f1, 8(t0)	! block 1
	sw	hp, -128(sp)	! block 1
	addi	hp, hp, 32	! block 1
	la	t1, cos_reduce_to_pi.2517
	lw	t0, -128(sp)	! block 1
	sw	t1, 0(t0)	! block 1
	lw	t0, -128(sp)	! block 1
	fsw	f3, 24(t0)	! block 1
	lw	t0, -128(sp)	! block 1
	fsw	f2, 16(t0)	! block 1
	lw	t0, -128(sp)	! block 1
	fsw	f1, 8(t0)	! block 1
	sw	hp, -132(sp)	! block 1
	addi	hp, hp, 24	! block 1
	la	t1, atan_reduce.2521
	lw	t0, -132(sp)	! block 1
	sw	t1, 0(t0)	! block 1
	lw	t0, -132(sp)	! block 1
	fsw	f3, 16(t0)	! block 1
	lw	t0, -132(sp)	! block 1
	fsw	f2, 8(t0)	! block 1
	sw	hp, -136(sp)	! block 1
	addi	hp, hp, 64	! block 1
	la	t1, read_screen_settings.2646
	lw	t0, -136(sp)	! block 1
	sw	t1, 0(t0)	! block 1
	lw	t0, -12(sp)	! block 1
	lw	t1, -136(sp)	! block 1
	sw	t0, 60(t1)	! block 1
	lw	t0, -136(sp)	! block 1
	fsw	f4, 56(t0)	! block 1
	lw	t0, -92(sp)	! block 1
	lw	t1, -136(sp)	! block 1
	sw	t0, 48(t1)	! block 1
	lw	t0, -88(sp)	! block 1
	lw	t1, -136(sp)	! block 1
	sw	t0, 44(t1)	! block 1
	lw	t0, -84(sp)	! block 1
	lw	t1, -136(sp)	! block 1
	sw	t0, 40(t1)	! block 1
	lw	t0, -8(sp)	! block 1
	lw	t1, -136(sp)	! block 1
	sw	t0, 36(t1)	! block 1
	lw	t0, -136(sp)	! block 1
	fsw	f3, 32(t0)	! block 1
	lw	t0, -136(sp)	! block 1
	fsw	f2, 24(t0)	! block 1
	lw	t0, -136(sp)	! block 1
	fsw	f1, 16(t0)	! block 1
	lw	t0, -136(sp)	! block 1
	fsw	f0, 8(t0)	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 48	! block 1
	la	t1, rotate_quadratic_matrix.2650
	sw	t1, 0(t0)	! block 1
	fsw	f4, 40(t0)	! block 1
	fsw	f3, 32(t0)	! block 1
	fsw	f2, 24(t0)	! block 1
	fsw	f1, 16(t0)	! block 1
	fsw	f0, 8(t0)	! block 1
	sw	hp, -140(sp)	! block 1
	addi	hp, hp, 16	! block 1
	la	t2, read_nth_object.2653
	lw	t1, -140(sp)	! block 1
	sw	t2, 0(t1)	! block 1
	lw	t1, -140(sp)	! block 1
	sw	t0, 8(t1)	! block 1
	lw	t0, -140(sp)	! block 1
	sw	s2, 4(t0)	! block 1
	mv	s0, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t0, solver_rect.2676
	sw	t0, 0(s0)	! block 1
	sw	s1, 4(s0)	! block 1
	mv	t2, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t0, solver_second.2701
	sw	t0, 0(t2)	! block 1
	sw	s1, 4(t2)	! block 1
	mv	t3, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t0, solver_rect_fast.2711
	sw	t0, 0(t3)	! block 1
	sw	s1, 4(t3)	! block 1
	mv	t4, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t0, solver_second_fast.2724
	sw	t0, 0(t4)	! block 1
	sw	s1, 4(t4)	! block 1
	sw	hp, -144(sp)	! block 1
	addi	hp, hp, 8	! block 1
	la	t1, solver_second_fast2.2741
	lw	t0, -144(sp)	! block 1
	sw	t1, 0(t0)	! block 1
	lw	t0, -144(sp)	! block 1
	sw	s1, 4(t0)	! block 1
	sw	hp, -148(sp)	! block 1
	addi	hp, hp, 8	! block 1
	la	t1, setup_startp_constants.2765
	lw	t0, -148(sp)	! block 1
	sw	t1, 0(t0)	! block 1
	lw	t0, -148(sp)	! block 1
	sw	s2, 4(t0)	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 40	! block 1
	la	t0, shadow_check_and_group.2796
	sw	t0, 0(t1)	! block 1
	lw	t0, -104(sp)	! block 1
	sw	t0, 32(t1)	! block 1
	sw	t4, 28(t1)	! block 1
	sw	t3, 24(t1)	! block 1
	sw	s1, 20(t1)	! block 1
	sw	s2, 16(t1)	! block 1
	lw	t0, -16(sp)	! block 1
	sw	t0, 12(t1)	! block 1
	lw	t0, -40(sp)	! block 1
	sw	t0, 8(t1)	! block 1
	lw	t0, -108(sp)	! block 1
	sw	t0, 4(t1)	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 40	! block 1
	la	t5, shadow_check_one_or_matrix.2802
	sw	t5, 0(t0)	! block 1
	lw	t5, -104(sp)	! block 1
	sw	t5, 36(t0)	! block 1
	sw	t4, 32(t0)	! block 1
	sw	t3, 28(t0)	! block 1
	sw	s1, 24(t0)	! block 1
	sw	t1, 20(t0)	! block 1
	sw	s2, 16(t0)	! block 1
	lw	t1, -40(sp)	! block 1
	sw	t1, 12(t0)	! block 1
	lw	t1, -108(sp)	! block 1
	sw	t1, 8(t0)	! block 1
	lw	t1, -24(sp)	! block 1
	sw	t1, 4(t0)	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 40	! block 1
	la	t4, solve_each_element.2805
	sw	t4, 0(t1)	! block 1
	lw	t4, -36(sp)	! block 1
	sw	t4, 36(t1)	! block 1
	lw	t4, -76(sp)	! block 1
	sw	t4, 32(t1)	! block 1
	sw	t2, 28(t1)	! block 1
	sw	s0, 24(t1)	! block 1
	sw	s1, 20(t1)	! block 1
	sw	s2, 16(t1)	! block 1
	lw	t4, -32(sp)	! block 1
	sw	t4, 12(t1)	! block 1
	lw	t4, -40(sp)	! block 1
	sw	t4, 8(t1)	! block 1
	lw	t4, -44(sp)	! block 1
	sw	t4, 4(t1)	! block 1
	mv	t6, hp	! block 1
	addi	hp, hp, 40	! block 1
	la	t4, trace_or_matrix.2813
	sw	t4, 0(t6)	! block 1
	lw	t4, -36(sp)	! block 1
	sw	t4, 32(t6)	! block 1
	lw	t4, -76(sp)	! block 1
	sw	t4, 28(t6)	! block 1
	sw	t2, 24(t6)	! block 1
	sw	s0, 20(t6)	! block 1
	sw	s1, 16(t6)	! block 1
	sw	t1, 12(t6)	! block 1
	sw	s2, 8(t6)	! block 1
	lw	t1, -24(sp)	! block 1
	sw	t1, 4(t6)	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 40	! block 1
	la	t2, solve_each_element_fast.2819
	sw	t2, 0(t1)	! block 1
	lw	t2, -36(sp)	! block 1
	sw	t2, 36(t1)	! block 1
	lw	t2, -80(sp)	! block 1
	sw	t2, 32(t1)	! block 1
	lw	t2, -144(sp)	! block 1
	sw	t2, 28(t1)	! block 1
	sw	t3, 24(t1)	! block 1
	sw	s1, 20(t1)	! block 1
	sw	s2, 16(t1)	! block 1
	lw	t2, -32(sp)	! block 1
	sw	t2, 12(t1)	! block 1
	lw	t2, -40(sp)	! block 1
	sw	t2, 8(t1)	! block 1
	lw	t2, -44(sp)	! block 1
	sw	t2, 4(t1)	! block 1
	mv	t2, hp	! block 1
	addi	hp, hp, 32	! block 1
	la	t4, trace_or_matrix_fast.2827
	sw	t4, 0(t2)	! block 1
	lw	t4, -36(sp)	! block 1
	sw	t4, 28(t2)	! block 1
	lw	t4, -144(sp)	! block 1
	sw	t4, 24(t2)	! block 1
	sw	t3, 20(t2)	! block 1
	sw	s1, 16(t2)	! block 1
	sw	t1, 12(t2)	! block 1
	sw	s2, 8(t2)	! block 1
	lw	t4, -24(sp)	! block 1
	sw	t4, 4(t2)	! block 1
	mv	s0, hp	! block 1
	addi	hp, hp, 40	! block 1
	la	t4, judge_intersection_fast.2831
	sw	t4, 0(s0)	! block 1
	lw	t4, -36(sp)	! block 1
	sw	t4, 32(s0)	! block 1
	lw	t4, -144(sp)	! block 1
	sw	t4, 28(s0)	! block 1
	sw	t3, 24(s0)	! block 1
	sw	s1, 20(s0)	! block 1
	sw	t1, 16(s0)	! block 1
	lw	t1, -28(sp)	! block 1
	sw	t1, 12(s0)	! block 1
	sw	s2, 8(s0)	! block 1
	lw	t1, -24(sp)	! block 1
	sw	t1, 4(s0)	! block 1
	mv	s1, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t1, get_nvector_second.2837
	sw	t1, 0(s1)	! block 1
	lw	t1, -48(sp)	! block 1
	sw	t1, 8(s1)	! block 1
	lw	t1, -40(sp)	! block 1
	sw	t1, 4(s1)	! block 1
	mv	t5, hp	! block 1
	addi	hp, hp, 48	! block 1
	la	t1, utexture.2842
	sw	t1, 0(t5)	! block 1
	fsw	f4, 40(t5)	! block 1
	lw	t1, -52(sp)	! block 1
	sw	t1, 36(t5)	! block 1
	fsw	f3, 32(t5)	! block 1
	fsw	f2, 24(t5)	! block 1
	fsw	f1, 16(t5)	! block 1
	fsw	f0, 8(t5)	! block 1
	lw	t1, -132(sp)	! block 1
	sw	t1, 4(t5)	! block 1
	mv	t4, hp	! block 1
	addi	hp, hp, 48	! block 1
	la	t1, trace_reflections.2849
	sw	t1, 0(t4)	! block 1
	sw	t2, 40(t4)	! block 1
	lw	t1, -36(sp)	! block 1
	sw	t1, 36(t4)	! block 1
	lw	t1, -52(sp)	! block 1
	sw	t1, 32(t4)	! block 1
	sw	t0, 28(t4)	! block 1
	lw	t1, -60(sp)	! block 1
	sw	t1, 24(t4)	! block 1
	lw	t1, -116(sp)	! block 1
	sw	t1, 20(t4)	! block 1
	lw	t1, -28(sp)	! block 1
	sw	t1, 16(t4)	! block 1
	lw	t1, -48(sp)	! block 1
	sw	t1, 12(t4)	! block 1
	lw	t1, -32(sp)	! block 1
	sw	t1, 8(t4)	! block 1
	lw	t1, -44(sp)	! block 1
	sw	t1, 4(t4)	! block 1
	mv	t3, hp	! block 1
	addi	hp, hp, 88	! block 1
	la	t1, trace_ray.2854
	sw	t1, -152(sp)	! block 1
	lw	t1, -152(sp)	! block 1
	sw	t1, 0(t3)	! block 1
	sw	t5, 84(t3)	! block 1
	sw	t4, 80(t3)	! block 1
	sw	t6, 76(t3)	! block 1
	lw	t1, -36(sp)	! block 1
	sw	t1, 72(t3)	! block 1
	lw	t1, -52(sp)	! block 1
	sw	t1, 68(t3)	! block 1
	lw	t1, -80(sp)	! block 1
	sw	t1, 64(t3)	! block 1
	lw	t1, -76(sp)	! block 1
	sw	t1, 60(t3)	! block 1
	sw	t0, 56(t3)	! block 1
	lw	t1, -148(sp)	! block 1
	sw	t1, 52(t3)	! block 1
	lw	t1, -60(sp)	! block 1
	sw	t1, 48(t3)	! block 1
	lw	t1, -28(sp)	! block 1
	sw	t1, 44(t3)	! block 1
	sw	s2, 40(t3)	! block 1
	lw	t1, -48(sp)	! block 1
	sw	t1, 36(t3)	! block 1
	lw	t1, -120(sp)	! block 1
	sw	t1, 32(t3)	! block 1
	lw	t1, -4(sp)	! block 1
	sw	t1, 28(t3)	! block 1
	lw	t1, -16(sp)	! block 1
	sw	t1, 24(t3)	! block 1
	lw	t1, -32(sp)	! block 1
	sw	t1, 20(t3)	! block 1
	lw	t1, -40(sp)	! block 1
	sw	t1, 16(t3)	! block 1
	lw	t1, -44(sp)	! block 1
	sw	t1, 12(t3)	! block 1
	sw	s1, 8(t3)	! block 1
	lw	t1, -20(sp)	! block 1
	sw	t1, 4(t3)	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 64	! block 1
	la	t4, trace_diffuse_ray.2860
	sw	t4, 0(t1)	! block 1
	sw	t5, 56(t1)	! block 1
	sw	t2, 52(t1)	! block 1
	lw	t2, -36(sp)	! block 1
	sw	t2, 48(t1)	! block 1
	lw	t2, -52(sp)	! block 1
	sw	t2, 44(t1)	! block 1
	sw	t0, 40(t1)	! block 1
	lw	t2, -28(sp)	! block 1
	sw	t2, 36(t1)	! block 1
	sw	s2, 32(t1)	! block 1
	lw	t2, -48(sp)	! block 1
	sw	t2, 28(t1)	! block 1
	lw	t2, -16(sp)	! block 1
	sw	t2, 24(t1)	! block 1
	lw	t2, -32(sp)	! block 1
	sw	t2, 20(t1)	! block 1
	lw	t2, -40(sp)	! block 1
	sw	t2, 16(t1)	! block 1
	lw	t2, -44(sp)	! block 1
	sw	t2, 12(t1)	! block 1
	sw	s1, 8(t1)	! block 1
	lw	t2, -56(sp)	! block 1
	sw	t2, 4(t1)	! block 1
	mv	t2, hp	! block 1
	addi	hp, hp, 56	! block 1
	la	t4, iter_trace_diffuse_rays.2863
	sw	t4, 0(t2)	! block 1
	sw	t5, 52(t2)	! block 1
	lw	t4, -52(sp)	! block 1
	sw	t4, 48(t2)	! block 1
	sw	t0, 44(t2)	! block 1
	lw	t0, -28(sp)	! block 1
	sw	t0, 40(t2)	! block 1
	sw	s2, 36(t2)	! block 1
	lw	t0, -48(sp)	! block 1
	sw	t0, 32(t2)	! block 1
	lw	t0, -16(sp)	! block 1
	sw	t0, 28(t2)	! block 1
	sw	s0, 24(t2)	! block 1
	lw	t0, -32(sp)	! block 1
	sw	t0, 20(t2)	! block 1
	lw	t0, -40(sp)	! block 1
	sw	t0, 16(t2)	! block 1
	lw	t0, -44(sp)	! block 1
	sw	t0, 12(t2)	! block 1
	sw	s1, 8(t2)	! block 1
	lw	t0, -56(sp)	! block 1
	sw	t0, 4(t2)	! block 1
	mv	t4, hp	! block 1
	addi	hp, hp, 24	! block 1
	la	t0, trace_diffuse_ray_80percent.2872
	sw	t0, 0(t4)	! block 1
	lw	t0, -80(sp)	! block 1
	sw	t0, 20(t4)	! block 1
	lw	t0, -148(sp)	! block 1
	sw	t0, 16(t4)	! block 1
	lw	t0, -4(sp)	! block 1
	sw	t0, 12(t4)	! block 1
	sw	t2, 8(t4)	! block 1
	lw	t0, -100(sp)	! block 1
	sw	t0, 4(t4)	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 32	! block 1
	la	t2, calc_diffuse_using_1point.2876
	sw	t2, 0(t0)	! block 1
	sw	t1, 28(t0)	! block 1
	lw	t2, -80(sp)	! block 1
	sw	t2, 24(t0)	! block 1
	lw	t2, -148(sp)	! block 1
	sw	t2, 20(t0)	! block 1
	lw	t2, -60(sp)	! block 1
	sw	t2, 16(t0)	! block 1
	lw	t2, -4(sp)	! block 1
	sw	t2, 12(t0)	! block 1
	lw	t2, -100(sp)	! block 1
	sw	t2, 8(t0)	! block 1
	lw	t2, -56(sp)	! block 1
	sw	t2, 4(t0)	! block 1
	mv	t2, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t5, calc_diffuse_using_5points.2879
	sw	t5, 0(t2)	! block 1
	lw	t5, -60(sp)	! block 1
	sw	t5, 8(t2)	! block 1
	lw	t5, -56(sp)	! block 1
	sw	t5, 4(t2)	! block 1
	mv	t5, hp	! block 1
	addi	hp, hp, 64	! block 1
	la	t6, pretrace_pixels.2919
	sw	t6, 0(t5)	! block 1
	lw	t6, -12(sp)	! block 1
	sw	t6, 56(t5)	! block 1
	sw	t3, 52(t5)	! block 1
	sw	t1, 48(t5)	! block 1
	lw	t1, -80(sp)	! block 1
	sw	t1, 44(t5)	! block 1
	lw	t1, -76(sp)	! block 1
	sw	t1, 40(t5)	! block 1
	lw	t1, -148(sp)	! block 1
	sw	t1, 36(t5)	! block 1
	lw	t1, -84(sp)	! block 1
	sw	t1, 32(t5)	! block 1
	lw	t1, -72(sp)	! block 1
	sw	t1, 28(t5)	! block 1
	lw	t1, -60(sp)	! block 1
	sw	t1, 24(t5)	! block 1
	lw	t1, -96(sp)	! block 1
	sw	t1, 20(t5)	! block 1
	lw	t1, -4(sp)	! block 1
	sw	t1, 16(t5)	! block 1
	lw	t1, -68(sp)	! block 1
	sw	t1, 12(t5)	! block 1
	lw	t1, -100(sp)	! block 1
	sw	t1, 8(t5)	! block 1
	lw	t1, -56(sp)	! block 1
	sw	t1, 4(t5)	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 32	! block 1
	la	t3, scan_pixel.2930
	sw	t3, 0(t1)	! block 1
	sw	t4, 24(t1)	! block 1
	lw	t3, -60(sp)	! block 1
	sw	t3, 20(t1)	! block 1
	lw	t3, -64(sp)	! block 1
	sw	t3, 16(t1)	! block 1
	lw	t3, -56(sp)	! block 1
	sw	t3, 12(t1)	! block 1
	sw	t2, 8(t1)	! block 1
	sw	t0, 4(t1)	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 48	! block 1
	la	t2, calc_dirvec.2958
	sw	t2, 0(t0)	! block 1
	fsw	f4, 40(t0)	! block 1
	lw	t2, -124(sp)	! block 1
	sw	t2, 36(t0)	! block 1
	fsw	f3, 32(t0)	! block 1
	fsw	f2, 24(t0)	! block 1
	fsw	f0, 16(t0)	! block 1
	lw	t2, -100(sp)	! block 1
	sw	t2, 8(t0)	! block 1
	lw	t2, -128(sp)	! block 1
	sw	t2, 4(t0)	! block 1
	mv	t2, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t3, calc_dirvec_rows.2971
	sw	t3, 0(t2)	! block 1
	sw	t0, 4(t2)	! block 1
	mv	t3, hp	! block 1
	addi	hp, hp, 24	! block 1
	la	t0, setup_rect_reflection.2996
	sw	t0, 0(t3)	! block 1
	lw	t0, -116(sp)	! block 1
	sw	t0, 20(t3)	! block 1
	sw	s2, 16(t3)	! block 1
	lw	t0, -120(sp)	! block 1
	sw	t0, 12(t3)	! block 1
	lw	t0, -4(sp)	! block 1
	sw	t0, 8(t3)	! block 1
	lw	t0, -16(sp)	! block 1
	sw	t0, 4(t3)	! block 1
	mv	t4, hp	! block 1
	addi	hp, hp, 24	! block 1
	la	t0, setup_surface_reflection.2999
	sw	t0, 0(t4)	! block 1
	lw	t0, -116(sp)	! block 1
	sw	t0, 20(t4)	! block 1
	sw	s2, 16(t4)	! block 1
	lw	t0, -120(sp)	! block 1
	sw	t0, 12(t4)	! block 1
	lw	t0, -4(sp)	! block 1
	sw	t0, 8(t4)	! block 1
	lw	t0, -16(sp)	! block 1
	sw	t0, 4(t4)	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 104	! block 1
	la	t6, rt.3004
	sw	t6, 0(t0)	! block 1
	lw	t6, -104(sp)	! block 1
	sw	t6, 100(t0)	! block 1
	fsw	f4, 96(t0)	! block 1
	lw	t6, -124(sp)	! block 1
	sw	t6, 92(t0)	! block 1
	sw	t4, 88(t0)	! block 1
	sw	t3, 84(t0)	! block 1
	lw	t3, -92(sp)	! block 1
	sw	t3, 80(t0)	! block 1
	lw	t3, -88(sp)	! block 1
	sw	t3, 76(t0)	! block 1
	sw	t1, 72(t0)	! block 1
	lw	t1, -72(sp)	! block 1
	sw	t1, 68(t0)	! block 1
	lw	t1, -136(sp)	! block 1
	sw	t1, 64(t0)	! block 1
	lw	t1, -140(sp)	! block 1
	sw	t1, 60(t0)	! block 1
	sw	t5, 56(t0)	! block 1
	lw	t1, -28(sp)	! block 1
	sw	t1, 52(t0)	! block 1
	sw	s2, 48(t0)	! block 1
	lw	t1, -4(sp)	! block 1
	sw	t1, 44(t0)	! block 1
	lw	t1, -112(sp)	! block 1
	sw	t1, 40(t0)	! block 1
	lw	t1, -16(sp)	! block 1
	sw	t1, 36(t0)	! block 1
	fsw	f0, 32(t0)	! block 1
	lw	t1, -64(sp)	! block 1
	sw	t1, 28(t0)	! block 1
	lw	t1, -68(sp)	! block 1
	sw	t1, 24(t0)	! block 1
	lw	t1, -100(sp)	! block 1
	sw	t1, 20(t0)	! block 1
	lw	t1, -128(sp)	! block 1
	sw	t1, 16(t0)	! block 1
	sw	t2, 12(t0)	! block 1
	lw	t1, -20(sp)	! block 1
	sw	t1, 8(t0)	! block 1
	lw	t1, -24(sp)	! block 1
	sw	t1, 4(t0)	! block 1
	li	t1, 256	! block 1
	li	t2, 3	! block 1
	mv	t6, t0	! block 1
	mv	t0, t1	! block 1
	subi	sp, sp, 160	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 160	! block 1
#	main program ends
	lw ra, 0(sp)
	addi sp, sp, 4
	ret
