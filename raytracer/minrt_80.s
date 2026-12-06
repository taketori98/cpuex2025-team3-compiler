	.text
	jal	%zero, _min_caml_start
min_caml_create_array:
	mv	a2, a0
	mv	a0, hp
create_array_loop:
	bne	a2, x0, create_array_cont
	ret
create_array_cont:
	sw	a1, 0(hp)
	subi	a2, a2, 1
	addi	hp, hp, 4
	j	create_array_loop
min_caml_create_float_array:
	mv	a1, a0
	mv	a0, hp
create_float_array_loop:
	bne	a1, x0, create_float_array_cont
	ret
create_float_array_cont:
	fsw	f8, 0(hp)
	subi	a1, a1, 1
	addi	hp, hp, 4
	j	create_float_array_loop
	.data
	.align 2
l.17182:	 # 3.141593
	.word	1078530011
	.align 2
l.16640:	 # 128.000000
	.word	1124073472
	.align 2
l.16472:	 # 0.900000
	.word	1063675494
	.align 2
l.16471:	 # 0.200000
	.word	1045220557
	.align 2
l.15739:	 # 150.000000
	.word	1125515264
	.align 2
l.15699:	 # -150.000000
	.word	-1021968384
	.align 2
l.15625:	 # 0.100000
	.word	1036831949
	.align 2
l.15566:	 # -2.000000
	.word	-1073741824
	.align 2
l.15552:	 # 0.003906
	.word	998244352
	.align 2
l.15453:	 # 20.000000
	.word	1101004800
	.align 2
l.15452:	 # 0.050000
	.word	1028443341
	.align 2
l.15435:	 # 0.250000
	.word	1048576000
	.align 2
l.15418:	 # 10.000000
	.word	1092616192
	.align 2
l.15411:	 # 0.300000
	.word	1050253722
	.align 2
l.15410:	 # 255.000000
	.word	1132396544
	.align 2
l.15409:	 # 0.500000
	.word	1056964608
	.align 2
l.15408:	 # 0.150000
	.word	1041865114
	.align 2
l.15398:	 # 3.141593
	.word	1078530011
	.align 2
l.15397:	 # 30.000000
	.word	1106247680
	.align 2
l.15392:	 # 15.000000
	.word	1097859072
	.align 2
l.15391:	 # 0.000100
	.word	953267991
	.align 2
l.15346:	 # 100000000.000000
	.word	1287568416
	.align 2
l.15295:	 # 1000000000.000000
	.word	1315859240
	.align 2
l.15030:	 # -0.100000
	.word	-1110651699
	.align 2
l.14978:	 # 0.010000
	.word	1008981770
	.align 2
l.14977:	 # -0.200000
	.word	-1102263091
	.align 2
l.14657:	 # -1.000000
	.word	-1082130432
	.align 2
l.14458:	 # -200.000000
	.word	-1018691584
	.align 2
l.14456:	 # 200.000000
	.word	1128792064
	.align 2
l.14409:	 # 6.283185
	.word	1086918619
	.align 2
l.14406:	 # 0.017453
	.word	1016003125
	.align 2
l.14369:	 # 0.000000
	.word	0
	.align 2
l.14357:	 # 9.000000
	.word	1091567616
	.align 2
l.14355:	 # 7.000000
	.word	1088421888
	.align 2
l.14353:	 # 5.000000
	.word	1084227584
	.align 2
l.14351:	 # 3.000000
	.word	1077936128
	.align 2
l.14349:	 # 0.437500
	.word	1054867456
	.align 2
l.14347:	 # 2.437500
	.word	1075576832
	.align 2
l.14336:	 # 40320.000000
	.word	1193115648
	.align 2
l.14334:	 # 720.000000
	.word	1144258560
	.align 2
l.14332:	 # 24.000000
	.word	1103101952
	.align 2
l.14330:	 # 2.000000
	.word	1073741824
	.align 2
l.14329:	 # 1.000000
	.word	1065353216
	.align 2
l.14328:	 # 1.570796
	.word	1070141403
	.align 2
l.14326:	 # 362880.000000
	.word	1219571712
	.align 2
l.14324:	 # 5040.000000
	.word	1167949824
	.align 2
l.14322:	 # 120.000000
	.word	1123024896
	.align 2
l.14320:	 # 6.000000
	.word	1086324736
	.align 2
l.14318:	 # 0.785398
	.word	1061752795
	.text
	.global _min_caml_start
	.align 2
sin_reduce_to_pi_quarter.2516:
	la	tmp, l.14318	
	flw	f0, 0(tmp)	! block 1
	fless	t0, f8, f0	! block 1
	bne	t0, zero, beq_else.20145	
	la	tmp, l.14328	
	flw	f0, 0(tmp)	! block 2
	fsub	f0, f0, f8	! block 2
	fmul	f5, f0, f0	! block 2
	fmul	f4, f5, f5	! block 2
	fmul	f3, f5, f4	! block 2
	fmul	f2, f4, f4	! block 2
	la	tmp, l.14329	
	flw	f1, 0(tmp)	! block 2
	la	tmp, l.14330	
	flw	f0, 0(tmp)	! block 2
	finv	f0, f0	! block 2
	fmul	f0, f5, f0	! block 2
	fsub	f1, f1, f0	! block 2
	la	tmp, l.14332	
	flw	f0, 0(tmp)	! block 2
	finv	f0, f0	! block 2
	fmul	f0, f4, f0	! block 2
	fadd	f1, f1, f0	! block 2
	la	tmp, l.14334	
	flw	f0, 0(tmp)	! block 2
	finv	f0, f0	! block 2
	fmul	f0, f3, f0	! block 2
	fsub	f1, f1, f0	! block 2
	la	tmp, l.14336	
	flw	f0, 0(tmp)	! block 2
	finv	f0, f0	! block 2
	fmul	f0, f2, f0	! block 2
	fadd	f8, f1, f0	! block 2
	ret
beq_else.20145:
	fmul	f0, f8, f8	! block 3
	fmul	f1, f8, f0	! block 3
	fmul	f4, f0, f1	! block 3
	fmul	f3, f0, f4	! block 3
	fmul	f2, f0, f3	! block 3
	la	tmp, l.14320	
	flw	f0, 0(tmp)	! block 3
	finv	f0, f0	! block 3
	fmul	f0, f1, f0	! block 3
	fsub	f1, f8, f0	! block 3
	la	tmp, l.14322	
	flw	f0, 0(tmp)	! block 3
	finv	f0, f0	! block 3
	fmul	f0, f4, f0	! block 3
	fadd	f1, f1, f0	! block 3
	la	tmp, l.14324	
	flw	f0, 0(tmp)	! block 3
	finv	f0, f0	! block 3
	fmul	f0, f3, f0	! block 3
	fsub	f1, f1, f0	! block 3
	la	tmp, l.14326	
	flw	f0, 0(tmp)	! block 3
	finv	f0, f0	! block 3
	fmul	f0, f2, f0	! block 3
	fadd	f8, f1, f0	! block 3
	ret
cos_reduce_to_pi_quarter.2524:
	la	tmp, l.14318	
	flw	f0, 0(tmp)	! block 1
	fless	t0, f8, f0	! block 1
	bne	t0, zero, beq_else.20146	
	la	tmp, l.14328	
	flw	f0, 0(tmp)	! block 2
	fsub	f5, f0, f8	! block 2
	fmul	f0, f5, f5	! block 2
	fmul	f1, f5, f0	! block 2
	fmul	f4, f0, f1	! block 2
	fmul	f3, f0, f4	! block 2
	fmul	f2, f0, f3	! block 2
	la	tmp, l.14320	
	flw	f0, 0(tmp)	! block 2
	finv	f0, f0	! block 2
	fmul	f0, f1, f0	! block 2
	fsub	f1, f5, f0	! block 2
	la	tmp, l.14322	
	flw	f0, 0(tmp)	! block 2
	finv	f0, f0	! block 2
	fmul	f0, f4, f0	! block 2
	fadd	f1, f1, f0	! block 2
	la	tmp, l.14324	
	flw	f0, 0(tmp)	! block 2
	finv	f0, f0	! block 2
	fmul	f0, f3, f0	! block 2
	fsub	f1, f1, f0	! block 2
	la	tmp, l.14326	
	flw	f0, 0(tmp)	! block 2
	finv	f0, f0	! block 2
	fmul	f0, f2, f0	! block 2
	fadd	f8, f1, f0	! block 2
	ret
beq_else.20146:
	fmul	f5, f8, f8	! block 3
	fmul	f4, f5, f5	! block 3
	fmul	f3, f5, f4	! block 3
	fmul	f2, f4, f4	! block 3
	la	tmp, l.14329	
	flw	f1, 0(tmp)	! block 3
	la	tmp, l.14330	
	flw	f0, 0(tmp)	! block 3
	finv	f0, f0	! block 3
	fmul	f0, f5, f0	! block 3
	fsub	f1, f1, f0	! block 3
	la	tmp, l.14332	
	flw	f0, 0(tmp)	! block 3
	finv	f0, f0	! block 3
	fmul	f0, f4, f0	! block 3
	fadd	f1, f1, f0	! block 3
	la	tmp, l.14334	
	flw	f0, 0(tmp)	! block 3
	finv	f0, f0	! block 3
	fmul	f0, f3, f0	! block 3
	fsub	f1, f1, f0	! block 3
	la	tmp, l.14336	
	flw	f0, 0(tmp)	! block 3
	finv	f0, f0	! block 3
	fmul	f0, f2, f0	! block 3
	fadd	f8, f1, f0	! block 3
	ret
atan_reduce.2532:
	la	tmp, l.14347	
	flw	f0, 0(tmp)	! block 1
	fless	t0, f8, f0	! block 1
	bne	t0, zero, beq_else.20147	
	la	tmp, l.14328	
	flw	f2, 0(tmp)	! block 2
	la	tmp, l.14329	
	flw	f1, 0(tmp)	! block 2
	finv	f0, f8	! block 2
	fmul	f6, f1, f0	! block 2
	fmul	f0, f6, f6	! block 2
	fmul	f1, f6, f0	! block 2
	fmul	f5, f0, f1	! block 2
	fmul	f4, f0, f5	! block 2
	fmul	f3, f0, f4	! block 2
	la	tmp, l.14351	
	flw	f0, 0(tmp)	! block 2
	finv	f0, f0	! block 2
	fmul	f0, f1, f0	! block 2
	fsub	f1, f6, f0	! block 2
	la	tmp, l.14353	
	flw	f0, 0(tmp)	! block 2
	finv	f0, f0	! block 2
	fmul	f0, f5, f0	! block 2
	fadd	f1, f1, f0	! block 2
	la	tmp, l.14355	
	flw	f0, 0(tmp)	! block 2
	finv	f0, f0	! block 2
	fmul	f0, f4, f0	! block 2
	fsub	f1, f1, f0	! block 2
	la	tmp, l.14357	
	flw	f0, 0(tmp)	! block 2
	finv	f0, f0	! block 2
	fmul	f0, f3, f0	! block 2
	fadd	f0, f1, f0	! block 2
	fsub	f8, f2, f0	! block 2
	ret
beq_else.20147:
	la	tmp, l.14349	
	flw	f0, 0(tmp)	! block 3
	fless	t0, f8, f0	! block 3
	bne	t0, zero, beq_else.20148	
	la	tmp, l.14318	
	flw	f2, 0(tmp)	! block 4
	la	tmp, l.14329	
	flw	f0, 0(tmp)	! block 4
	fsub	f1, f8, f0	! block 4
	fadd	f0, f0, f8	! block 4
	finv	f0, f0	! block 4
	fmul	f6, f1, f0	! block 4
	fmul	f0, f6, f6	! block 4
	fmul	f1, f6, f0	! block 4
	fmul	f5, f0, f1	! block 4
	fmul	f4, f0, f5	! block 4
	fmul	f3, f0, f4	! block 4
	la	tmp, l.14351	
	flw	f0, 0(tmp)	! block 4
	finv	f0, f0	! block 4
	fmul	f0, f1, f0	! block 4
	fsub	f1, f6, f0	! block 4
	la	tmp, l.14353	
	flw	f0, 0(tmp)	! block 4
	finv	f0, f0	! block 4
	fmul	f0, f5, f0	! block 4
	fadd	f1, f1, f0	! block 4
	la	tmp, l.14355	
	flw	f0, 0(tmp)	! block 4
	finv	f0, f0	! block 4
	fmul	f0, f4, f0	! block 4
	fsub	f1, f1, f0	! block 4
	la	tmp, l.14357	
	flw	f0, 0(tmp)	! block 4
	finv	f0, f0	! block 4
	fmul	f0, f3, f0	! block 4
	fadd	f0, f1, f0	! block 4
	fadd	f8, f2, f0	! block 4
	ret
beq_else.20148:
	fmul	f0, f8, f8	! block 5
	fmul	f1, f8, f0	! block 5
	fmul	f4, f0, f1	! block 5
	fmul	f3, f0, f4	! block 5
	fmul	f2, f0, f3	! block 5
	la	tmp, l.14351	
	flw	f0, 0(tmp)	! block 5
	finv	f0, f0	! block 5
	fmul	f0, f1, f0	! block 5
	fsub	f1, f8, f0	! block 5
	la	tmp, l.14353	
	flw	f0, 0(tmp)	! block 5
	finv	f0, f0	! block 5
	fmul	f0, f4, f0	! block 5
	fadd	f1, f1, f0	! block 5
	la	tmp, l.14355	
	flw	f0, 0(tmp)	! block 5
	finv	f0, f0	! block 5
	fmul	f0, f3, f0	! block 5
	fsub	f1, f1, f0	! block 5
	la	tmp, l.14357	
	flw	f0, 0(tmp)	! block 5
	finv	f0, f0	! block 5
	fmul	f0, f2, f0	! block 5
	fadd	f8, f1, f0	! block 5
	ret
atan.2534:
	la	tmp, l.14369	
	flw	f0, 0(tmp)	! block 1
	fless	t0, f0, f8	! block 1
	bne	t0, zero, beq_else.20149	
	fneg	f6, f8	! block 2
	la	tmp, l.14347	
	flw	f0, 0(tmp)	! block 2
	fless	t0, f6, f0	! block 2
	bne	t0, zero, beq_else.20150	
	la	tmp, l.14328	
	flw	f5, 0(tmp)	! block 4
	la	tmp, l.14329	
	flw	f1, 0(tmp)	! block 4
	finv	f0, f6	! block 4
	fmul	f6, f1, f0	! block 4
	fmul	f0, f6, f6	! block 4
	fmul	f1, f6, f0	! block 4
	fmul	f4, f0, f1	! block 4
	fmul	f3, f0, f4	! block 4
	fmul	f2, f0, f3	! block 4
	la	tmp, l.14351	
	flw	f0, 0(tmp)	! block 4
	finv	f0, f0	! block 4
	fmul	f0, f1, f0	! block 4
	fsub	f1, f6, f0	! block 4
	la	tmp, l.14353	
	flw	f0, 0(tmp)	! block 4
	finv	f0, f0	! block 4
	fmul	f0, f4, f0	! block 4
	fadd	f1, f1, f0	! block 4
	la	tmp, l.14355	
	flw	f0, 0(tmp)	! block 4
	finv	f0, f0	! block 4
	fmul	f0, f3, f0	! block 4
	fsub	f1, f1, f0	! block 4
	la	tmp, l.14357	
	flw	f0, 0(tmp)	! block 4
	finv	f0, f0	! block 4
	fmul	f0, f2, f0	! block 4
	fadd	f0, f1, f0	! block 4
	fsub	f0, f5, f0	! block 4
	jal	zero, beq_cont.20151	
beq_else.20150:
	la	tmp, l.14349	
	flw	f0, 0(tmp)	! block 5
	fless	t0, f6, f0	! block 5
	bne	t0, zero, beq_else.20152	
	la	tmp, l.14318	
	flw	f5, 0(tmp)	! block 6
	la	tmp, l.14329	
	flw	f0, 0(tmp)	! block 6
	fsub	f1, f6, f0	! block 6
	fadd	f0, f6, f0	! block 6
	finv	f0, f0	! block 6
	fmul	f6, f1, f0	! block 6
	fmul	f0, f6, f6	! block 6
	fmul	f1, f6, f0	! block 6
	fmul	f4, f0, f1	! block 6
	fmul	f3, f0, f4	! block 6
	fmul	f2, f0, f3	! block 6
	la	tmp, l.14351	
	flw	f0, 0(tmp)	! block 6
	finv	f0, f0	! block 6
	fmul	f0, f1, f0	! block 6
	fsub	f1, f6, f0	! block 6
	la	tmp, l.14353	
	flw	f0, 0(tmp)	! block 6
	finv	f0, f0	! block 6
	fmul	f0, f4, f0	! block 6
	fadd	f1, f1, f0	! block 6
	la	tmp, l.14355	
	flw	f0, 0(tmp)	! block 6
	finv	f0, f0	! block 6
	fmul	f0, f3, f0	! block 6
	fsub	f1, f1, f0	! block 6
	la	tmp, l.14357	
	flw	f0, 0(tmp)	! block 6
	finv	f0, f0	! block 6
	fmul	f0, f2, f0	! block 6
	fadd	f0, f1, f0	! block 6
	fadd	f0, f5, f0	! block 6
	jal	zero, beq_cont.20153	
beq_else.20152:
	fmul	f0, f6, f6	! block 7
	fmul	f1, f6, f0	! block 7
	fmul	f4, f0, f1	! block 7
	fmul	f3, f0, f4	! block 7
	fmul	f2, f0, f3	! block 7
	la	tmp, l.14351	
	flw	f0, 0(tmp)	! block 7
	finv	f0, f0	! block 7
	fmul	f0, f1, f0	! block 7
	fsub	f1, f6, f0	! block 7
	la	tmp, l.14353	
	flw	f0, 0(tmp)	! block 7
	finv	f0, f0	! block 7
	fmul	f0, f4, f0	! block 7
	fadd	f1, f1, f0	! block 7
	la	tmp, l.14355	
	flw	f0, 0(tmp)	! block 7
	finv	f0, f0	! block 7
	fmul	f0, f3, f0	! block 7
	fsub	f1, f1, f0	! block 7
	la	tmp, l.14357	
	flw	f0, 0(tmp)	! block 7
	finv	f0, f0	! block 7
	fmul	f0, f2, f0	! block 7
	fadd	f0, f1, f0	! block 7
beq_cont.20153:
beq_cont.20151:
	fneg	f8, f0	! block 9
	ret
beq_else.20149:
	la	tmp, l.14347	
	flw	f0, 0(tmp)	! block 3
	fless	t0, f8, f0	! block 3
	bne	t0, zero, beq_else.20154	
	la	tmp, l.14328	
	flw	f2, 0(tmp)	! block 10
	la	tmp, l.14329	
	flw	f1, 0(tmp)	! block 10
	finv	f0, f8	! block 10
	fmul	f6, f1, f0	! block 10
	fmul	f0, f6, f6	! block 10
	fmul	f1, f6, f0	! block 10
	fmul	f5, f0, f1	! block 10
	fmul	f4, f0, f5	! block 10
	fmul	f3, f0, f4	! block 10
	la	tmp, l.14351	
	flw	f0, 0(tmp)	! block 10
	finv	f0, f0	! block 10
	fmul	f0, f1, f0	! block 10
	fsub	f1, f6, f0	! block 10
	la	tmp, l.14353	
	flw	f0, 0(tmp)	! block 10
	finv	f0, f0	! block 10
	fmul	f0, f5, f0	! block 10
	fadd	f1, f1, f0	! block 10
	la	tmp, l.14355	
	flw	f0, 0(tmp)	! block 10
	finv	f0, f0	! block 10
	fmul	f0, f4, f0	! block 10
	fsub	f1, f1, f0	! block 10
	la	tmp, l.14357	
	flw	f0, 0(tmp)	! block 10
	finv	f0, f0	! block 10
	fmul	f0, f3, f0	! block 10
	fadd	f0, f1, f0	! block 10
	fsub	f8, f2, f0	! block 10
	ret
beq_else.20154:
	la	tmp, l.14349	
	flw	f0, 0(tmp)	! block 11
	fless	t0, f8, f0	! block 11
	bne	t0, zero, beq_else.20155	
	la	tmp, l.14318	
	flw	f2, 0(tmp)	! block 12
	la	tmp, l.14329	
	flw	f0, 0(tmp)	! block 12
	fsub	f1, f8, f0	! block 12
	fadd	f0, f0, f8	! block 12
	finv	f0, f0	! block 12
	fmul	f6, f1, f0	! block 12
	fmul	f0, f6, f6	! block 12
	fmul	f1, f6, f0	! block 12
	fmul	f5, f0, f1	! block 12
	fmul	f4, f0, f5	! block 12
	fmul	f3, f0, f4	! block 12
	la	tmp, l.14351	
	flw	f0, 0(tmp)	! block 12
	finv	f0, f0	! block 12
	fmul	f0, f1, f0	! block 12
	fsub	f1, f6, f0	! block 12
	la	tmp, l.14353	
	flw	f0, 0(tmp)	! block 12
	finv	f0, f0	! block 12
	fmul	f0, f5, f0	! block 12
	fadd	f1, f1, f0	! block 12
	la	tmp, l.14355	
	flw	f0, 0(tmp)	! block 12
	finv	f0, f0	! block 12
	fmul	f0, f4, f0	! block 12
	fsub	f1, f1, f0	! block 12
	la	tmp, l.14357	
	flw	f0, 0(tmp)	! block 12
	finv	f0, f0	! block 12
	fmul	f0, f3, f0	! block 12
	fadd	f0, f1, f0	! block 12
	fadd	f8, f2, f0	! block 12
	ret
beq_else.20155:
	fmul	f0, f8, f8	! block 13
	fmul	f1, f8, f0	! block 13
	fmul	f4, f0, f1	! block 13
	fmul	f3, f0, f4	! block 13
	fmul	f2, f0, f3	! block 13
	la	tmp, l.14351	
	flw	f0, 0(tmp)	! block 13
	finv	f0, f0	! block 13
	fmul	f0, f1, f0	! block 13
	fsub	f1, f8, f0	! block 13
	la	tmp, l.14353	
	flw	f0, 0(tmp)	! block 13
	finv	f0, f0	! block 13
	fmul	f0, f4, f0	! block 13
	fadd	f1, f1, f0	! block 13
	la	tmp, l.14355	
	flw	f0, 0(tmp)	! block 13
	finv	f0, f0	! block 13
	fmul	f0, f3, f0	! block 13
	fsub	f1, f1, f0	! block 13
	la	tmp, l.14357	
	flw	f0, 0(tmp)	! block 13
	finv	f0, f0	! block 13
	fmul	f0, f2, f0	! block 13
	fadd	f8, f1, f0	! block 13
	ret
read_screen_settings.2657:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	sw	s3, -16(sp)	! block 1
	fsw	f20, -20(sp)	! block 1
	fsw	f21, -24(sp)	! block 1
	fsw	f22, -28(sp)	! block 1
	fsw	f23, -32(sp)	! block 1
	fsw	f24, -36(sp)	! block 1
	lw	t0, 28(a6)	! block 1
	sw	t0, -40(sp)	! block 1
	lw	s3, 24(a6)	! block 1
	lw	s2, 20(a6)	! block 1
	lw	s1, 16(a6)	! block 1
	lw	s0, 12(a6)	! block 1
	flw	f24, 8(a6)	! block 1
	read_float	f0	! block 1
	fsw	f0, 0(s0)	! block 1
	read_float	f0	! block 1
	fsw	f0, 4(s0)	! block 1
	read_float	f0	! block 1
	fsw	f0, 8(s0)	! block 1
	read_float	f0	! block 1
	la	tmp, l.14406	
	flw	f1, 0(tmp)	! block 1
	fmul	f20, f0, f1	! block 1
	fmv	f8, f20	! block 1
loop.14407:
	la	tmp, l.14369	
	flw	f0, 0(tmp)	! block 2
	fless	t0, f0, f8	! block 2
	bne	t0, zero, beq_else.20156	
	la	tmp, l.14409	
	flw	f0, 0(tmp)	! block 3
	fadd	f8, f0, f8	! block 3
	beq zero, zero, 	loop.14407
	jal	zero, beq_cont.20157	
beq_else.20156:
	la	tmp, l.14409	
	flw	f0, 0(tmp)	! block 4
	fless	t0, f0, f8	! block 4
	bne	t0, zero, beq_else.20158	
	jal	zero, beq_cont.20159	
beq_else.20158:
	fsub	f8, f8, f0	! block 6
	beq zero, zero, 	loop.14407
beq_cont.20159:
beq_cont.20157:
	fless	t0, f8, f24	! block 9
	bne	t0, zero, beq_else.20160	
	fsub	f8, f8, f24	! block 10
	la	tmp, l.14328	
	flw	f0, 0(tmp)	! block 10
	fless	t0, f8, f0	! block 10
	bne	t0, zero, beq_else.20162	
	fsub	f8, f24, f8	! block 12
	subi	sp, sp, 48	! block 12
	sw	ra, 0(sp)	! block 12
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 12
	lw	ra, 0(sp)	! block 12
	addi	sp, sp, 48	! block 12
	fneg	f8, f8	! block 12
	jal	zero, beq_cont.20163	
beq_else.20162:
	subi	sp, sp, 48	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 48	! block 13
beq_cont.20163:
	fneg	f21, f8	! block 14
	jal	zero, beq_cont.20161	
beq_else.20160:
	la	tmp, l.14328	
	flw	f0, 0(tmp)	! block 11
	fless	t0, f8, f0	! block 11
	bne	t0, zero, beq_else.20164	
	fsub	f8, f24, f8	! block 15
	subi	sp, sp, 48	! block 15
	sw	ra, 0(sp)	! block 15
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 48	! block 15
	fneg	f21, f8	! block 15
	jal	zero, beq_cont.20165	
beq_else.20164:
	subi	sp, sp, 48	! block 16
	sw	ra, 0(sp)	! block 16
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 16
	lw	ra, 0(sp)	! block 16
	addi	sp, sp, 48	! block 16
	fmv	f21, f8	! block 16
beq_cont.20165:
beq_cont.20161:
loop.14420:
	la	tmp, l.14369	
	flw	f0, 0(tmp)	! block 19
	fless	t0, f0, f20	! block 19
	bne	t0, zero, beq_else.20166	
	la	tmp, l.14409	
	flw	f0, 0(tmp)	! block 20
	fadd	f20, f0, f20	! block 20
	beq zero, zero, 	loop.14420
	jal	zero, beq_cont.20167	
beq_else.20166:
	la	tmp, l.14409	
	flw	f0, 0(tmp)	! block 21
	fless	t0, f0, f20	! block 21
	bne	t0, zero, beq_else.20168	
	jal	zero, beq_cont.20169	
beq_else.20168:
	fsub	f20, f20, f0	! block 23
	beq zero, zero, 	loop.14420
beq_cont.20169:
beq_cont.20167:
	fless	t0, f20, f24	! block 26
	bne	t0, zero, beq_else.20170	
	fsub	f8, f20, f24	! block 27
	la	tmp, l.14328	
	flw	f0, 0(tmp)	! block 27
	fless	t0, f8, f0	! block 27
	bne	t0, zero, beq_else.20172	
	fsub	f8, f24, f8	! block 29
	subi	sp, sp, 48	! block 29
	sw	ra, 0(sp)	! block 29
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 29
	lw	ra, 0(sp)	! block 29
	addi	sp, sp, 48	! block 29
	jal	zero, beq_cont.20173	
beq_else.20172:
	subi	sp, sp, 48	! block 30
	sw	ra, 0(sp)	! block 30
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 30
	lw	ra, 0(sp)	! block 30
	addi	sp, sp, 48	! block 30
beq_cont.20173:
	fneg	f23, f8	! block 31
	jal	zero, beq_cont.20171	
beq_else.20170:
	la	tmp, l.14328	
	flw	f0, 0(tmp)	! block 28
	fless	t0, f20, f0	! block 28
	bne	t0, zero, beq_else.20174	
	fsub	f8, f24, f20	! block 32
	subi	sp, sp, 48	! block 32
	sw	ra, 0(sp)	! block 32
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 32
	lw	ra, 0(sp)	! block 32
	addi	sp, sp, 48	! block 32
	fmv	f23, f8	! block 32
	jal	zero, beq_cont.20175	
beq_else.20174:
	fmv	f8, f20	! block 33
	subi	sp, sp, 48	! block 33
	sw	ra, 0(sp)	! block 33
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 33
	lw	ra, 0(sp)	! block 33
	addi	sp, sp, 48	! block 33
	fmv	f23, f8	! block 33
beq_cont.20175:
beq_cont.20171:
	read_float	f0	! block 35
	la	tmp, l.14406	
	flw	f1, 0(tmp)	! block 35
	fmul	f20, f0, f1	! block 35
	fmv	f8, f20	! block 35
loop.14432:
	la	tmp, l.14369	
	flw	f0, 0(tmp)	! block 36
	fless	t0, f0, f8	! block 36
	bne	t0, zero, beq_else.20176	
	la	tmp, l.14409	
	flw	f0, 0(tmp)	! block 37
	fadd	f8, f0, f8	! block 37
	beq zero, zero, 	loop.14432
	jal	zero, beq_cont.20177	
beq_else.20176:
	la	tmp, l.14409	
	flw	f0, 0(tmp)	! block 38
	fless	t0, f0, f8	! block 38
	bne	t0, zero, beq_else.20178	
	jal	zero, beq_cont.20179	
beq_else.20178:
	fsub	f8, f8, f0	! block 40
	beq zero, zero, 	loop.14432
beq_cont.20179:
beq_cont.20177:
	fless	t0, f8, f24	! block 43
	bne	t0, zero, beq_else.20180	
	fsub	f8, f8, f24	! block 44
	la	tmp, l.14328	
	flw	f0, 0(tmp)	! block 44
	fless	t0, f8, f0	! block 44
	bne	t0, zero, beq_else.20182	
	fsub	f8, f24, f8	! block 46
	subi	sp, sp, 48	! block 46
	sw	ra, 0(sp)	! block 46
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 46
	lw	ra, 0(sp)	! block 46
	addi	sp, sp, 48	! block 46
	fneg	f8, f8	! block 46
	jal	zero, beq_cont.20183	
beq_else.20182:
	subi	sp, sp, 48	! block 47
	sw	ra, 0(sp)	! block 47
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 47
	lw	ra, 0(sp)	! block 47
	addi	sp, sp, 48	! block 47
beq_cont.20183:
	fneg	f22, f8	! block 48
	jal	zero, beq_cont.20181	
beq_else.20180:
	la	tmp, l.14328	
	flw	f0, 0(tmp)	! block 45
	fless	t0, f8, f0	! block 45
	bne	t0, zero, beq_else.20184	
	fsub	f8, f24, f8	! block 49
	subi	sp, sp, 48	! block 49
	sw	ra, 0(sp)	! block 49
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 49
	lw	ra, 0(sp)	! block 49
	addi	sp, sp, 48	! block 49
	fneg	f22, f8	! block 49
	jal	zero, beq_cont.20185	
beq_else.20184:
	subi	sp, sp, 48	! block 50
	sw	ra, 0(sp)	! block 50
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 50
	lw	ra, 0(sp)	! block 50
	addi	sp, sp, 48	! block 50
	fmv	f22, f8	! block 50
beq_cont.20185:
beq_cont.20181:
loop.14444:
	la	tmp, l.14369	
	flw	f0, 0(tmp)	! block 53
	fless	t0, f0, f20	! block 53
	bne	t0, zero, beq_else.20186	
	la	tmp, l.14409	
	flw	f0, 0(tmp)	! block 54
	fadd	f20, f0, f20	! block 54
	beq zero, zero, 	loop.14444
	jal	zero, beq_cont.20187	
beq_else.20186:
	la	tmp, l.14409	
	flw	f0, 0(tmp)	! block 55
	fless	t0, f0, f20	! block 55
	bne	t0, zero, beq_else.20188	
	jal	zero, beq_cont.20189	
beq_else.20188:
	fsub	f20, f20, f0	! block 57
	beq zero, zero, 	loop.14444
beq_cont.20189:
beq_cont.20187:
	fless	t0, f20, f24	! block 60
	bne	t0, zero, beq_else.20190	
	fsub	f8, f20, f24	! block 61
	la	tmp, l.14328	
	flw	f0, 0(tmp)	! block 61
	fless	t0, f8, f0	! block 61
	bne	t0, zero, beq_else.20192	
	fsub	f8, f24, f8	! block 63
	subi	sp, sp, 48	! block 63
	sw	ra, 0(sp)	! block 63
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 63
	lw	ra, 0(sp)	! block 63
	addi	sp, sp, 48	! block 63
	jal	zero, beq_cont.20193	
beq_else.20192:
	subi	sp, sp, 48	! block 64
	sw	ra, 0(sp)	! block 64
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 64
	lw	ra, 0(sp)	! block 64
	addi	sp, sp, 48	! block 64
beq_cont.20193:
	fneg	f8, f8	! block 65
	jal	zero, beq_cont.20191	
beq_else.20190:
	la	tmp, l.14328	
	flw	f0, 0(tmp)	! block 62
	fless	t0, f20, f0	! block 62
	bne	t0, zero, beq_else.20194	
	fsub	f8, f24, f20	! block 66
	subi	sp, sp, 48	! block 66
	sw	ra, 0(sp)	! block 66
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 66
	lw	ra, 0(sp)	! block 66
	addi	sp, sp, 48	! block 66
	jal	zero, beq_cont.20195	
beq_else.20194:
	fmv	f8, f20	! block 67
	subi	sp, sp, 48	! block 67
	sw	ra, 0(sp)	! block 67
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 67
	lw	ra, 0(sp)	! block 67
	addi	sp, sp, 48	! block 67
beq_cont.20195:
beq_cont.20191:
	fmul	f0, f21, f8	! block 69
	la	tmp, l.14456	
	flw	f1, 0(tmp)	! block 69
	fmul	f0, f0, f1	! block 69
	fsw	f0, 0(s3)	! block 69
	la	tmp, l.14458	
	flw	f0, 0(tmp)	! block 69
	fmul	f0, f0, f23	! block 69
	fsw	f0, 4(s3)	! block 69
	fmul	f0, f21, f22	! block 69
	la	tmp, l.14456	
	flw	f1, 0(tmp)	! block 69
	fmul	f0, f0, f1	! block 69
	fsw	f0, 8(s3)	! block 69
	fsw	f22, 0(s1)	! block 69
	la	tmp, l.14369	
	flw	f0, 0(tmp)	! block 69
	fsw	f0, 4(s1)	! block 69
	fneg	f0, f8	! block 69
	fsw	f0, 8(s1)	! block 69
	fneg	f0, f23	! block 69
	fmul	f0, f0, f8	! block 69
	fsw	f0, 0(s2)	! block 69
	fneg	f0, f21	! block 69
	fsw	f0, 4(s2)	! block 69
	fneg	f0, f23	! block 69
	fmul	f0, f0, f22	! block 69
	fsw	f0, 8(s2)	! block 69
	flw	f0, 0(s0)	! block 69
	flw	f1, 0(s3)	! block 69
	fsub	f0, f0, f1	! block 69
	lw	t0, -40(sp)	! block 69
	fsw	f0, 0(t0)	! block 69
	flw	f0, 4(s0)	! block 69
	flw	f1, 4(s3)	! block 69
	fsub	f0, f0, f1	! block 69
	lw	t0, -40(sp)	! block 69
	fsw	f0, 4(t0)	! block 69
	flw	f0, 8(s0)	! block 69
	flw	f1, 8(s3)	! block 69
	fsub	f0, f0, f1	! block 69
	lw	s0, -4(sp)	! block 69
	lw	s1, -8(sp)	! block 69
	lw	s2, -12(sp)	! block 69
	lw	s3, -16(sp)	! block 69
	flw	f20, -20(sp)	! block 69
	flw	f21, -24(sp)	! block 69
	flw	f22, -28(sp)	! block 69
	flw	f23, -32(sp)	! block 69
	flw	f24, -36(sp)	! block 69
	lw	t0, -40(sp)	! block 69
	fsw	f0, 8(t0)	! block 69
	ret
read_light.2659:
	sw	s0, -4(sp)	! block 1
	fsw	f20, -8(sp)	! block 1
	fsw	f21, -12(sp)	! block 1
	fsw	f22, -16(sp)	! block 1
	flw	f22, 16(a6)	! block 1
	lw	s0, 8(a6)	! block 1
	lw	t0, 4(a6)	! block 1
	sw	t0, -20(sp)	! block 1
	read_int	t0	! block 1
	read_float	f0	! block 1
	la	tmp, l.14406	
	flw	f1, 0(tmp)	! block 1
	fmul	f21, f0, f1	! block 1
	fmv	f8, f21	! block 1
loop.14476:
	la	tmp, l.14369	
	flw	f0, 0(tmp)	! block 2
	fless	t0, f0, f8	! block 2
	bne	t0, zero, beq_else.20196	
	la	tmp, l.14409	
	flw	f0, 0(tmp)	! block 3
	fadd	f8, f0, f8	! block 3
	beq zero, zero, 	loop.14476
	jal	zero, beq_cont.20197	
beq_else.20196:
	la	tmp, l.14409	
	flw	f0, 0(tmp)	! block 4
	fless	t0, f0, f8	! block 4
	bne	t0, zero, beq_else.20198	
	jal	zero, beq_cont.20199	
beq_else.20198:
	fsub	f8, f8, f0	! block 6
	beq zero, zero, 	loop.14476
beq_cont.20199:
beq_cont.20197:
	fless	t0, f8, f22	! block 9
	bne	t0, zero, beq_else.20200	
	fsub	f8, f8, f22	! block 10
	la	tmp, l.14328	
	flw	f0, 0(tmp)	! block 10
	fless	t0, f8, f0	! block 10
	bne	t0, zero, beq_else.20202	
	fsub	f8, f22, f8	! block 12
	subi	sp, sp, 24	! block 12
	sw	ra, 0(sp)	! block 12
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 12
	lw	ra, 0(sp)	! block 12
	addi	sp, sp, 24	! block 12
	jal	zero, beq_cont.20203	
beq_else.20202:
	subi	sp, sp, 24	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 24	! block 13
beq_cont.20203:
	fneg	f8, f8	! block 14
	jal	zero, beq_cont.20201	
beq_else.20200:
	la	tmp, l.14328	
	flw	f0, 0(tmp)	! block 11
	fless	t0, f8, f0	! block 11
	bne	t0, zero, beq_else.20204	
	fsub	f8, f22, f8	! block 15
	subi	sp, sp, 24	! block 15
	sw	ra, 0(sp)	! block 15
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 24	! block 15
	jal	zero, beq_cont.20205	
beq_else.20204:
	subi	sp, sp, 24	! block 16
	sw	ra, 0(sp)	! block 16
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 16
	lw	ra, 0(sp)	! block 16
	addi	sp, sp, 24	! block 16
beq_cont.20205:
beq_cont.20201:
	fneg	f0, f8	! block 18
	fsw	f0, 4(s0)	! block 18
	read_float	f0	! block 18
	la	tmp, l.14406	
	flw	f1, 0(tmp)	! block 18
	fmul	f20, f0, f1	! block 18
loop.14489:
	la	tmp, l.14369	
	flw	f0, 0(tmp)	! block 19
	fless	t0, f0, f21	! block 19
	bne	t0, zero, beq_else.20206	
	la	tmp, l.14409	
	flw	f0, 0(tmp)	! block 20
	fadd	f21, f0, f21	! block 20
	beq zero, zero, 	loop.14489
	jal	zero, beq_cont.20207	
beq_else.20206:
	la	tmp, l.14409	
	flw	f0, 0(tmp)	! block 21
	fless	t0, f0, f21	! block 21
	bne	t0, zero, beq_else.20208	
	jal	zero, beq_cont.20209	
beq_else.20208:
	fsub	f21, f21, f0	! block 23
	beq zero, zero, 	loop.14489
beq_cont.20209:
beq_cont.20207:
	fless	t0, f21, f22	! block 26
	bne	t0, zero, beq_else.20210	
	fsub	f8, f21, f22	! block 27
	la	tmp, l.14328	
	flw	f0, 0(tmp)	! block 27
	fless	t0, f8, f0	! block 27
	bne	t0, zero, beq_else.20212	
	fsub	f8, f22, f8	! block 29
	subi	sp, sp, 24	! block 29
	sw	ra, 0(sp)	! block 29
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 29
	lw	ra, 0(sp)	! block 29
	addi	sp, sp, 24	! block 29
	fneg	f8, f8	! block 29
	jal	zero, beq_cont.20213	
beq_else.20212:
	subi	sp, sp, 24	! block 30
	sw	ra, 0(sp)	! block 30
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 30
	lw	ra, 0(sp)	! block 30
	addi	sp, sp, 24	! block 30
beq_cont.20213:
	fneg	f21, f8	! block 31
	jal	zero, beq_cont.20211	
beq_else.20210:
	la	tmp, l.14328	
	flw	f0, 0(tmp)	! block 28
	fless	t0, f21, f0	! block 28
	bne	t0, zero, beq_else.20214	
	fsub	f8, f22, f21	! block 32
	subi	sp, sp, 24	! block 32
	sw	ra, 0(sp)	! block 32
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 32
	lw	ra, 0(sp)	! block 32
	addi	sp, sp, 24	! block 32
	fneg	f21, f8	! block 32
	jal	zero, beq_cont.20215	
beq_else.20214:
	fmv	f8, f21	! block 33
	subi	sp, sp, 24	! block 33
	sw	ra, 0(sp)	! block 33
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 33
	lw	ra, 0(sp)	! block 33
	addi	sp, sp, 24	! block 33
	fmv	f21, f8	! block 33
beq_cont.20215:
beq_cont.20211:
	fmv	f8, f20	! block 35
loop.14501:
	la	tmp, l.14369	
	flw	f0, 0(tmp)	! block 36
	fless	t0, f0, f8	! block 36
	bne	t0, zero, beq_else.20216	
	la	tmp, l.14409	
	flw	f0, 0(tmp)	! block 37
	fadd	f8, f0, f8	! block 37
	beq zero, zero, 	loop.14501
	jal	zero, beq_cont.20217	
beq_else.20216:
	la	tmp, l.14409	
	flw	f0, 0(tmp)	! block 38
	fless	t0, f0, f8	! block 38
	bne	t0, zero, beq_else.20218	
	jal	zero, beq_cont.20219	
beq_else.20218:
	fsub	f8, f8, f0	! block 40
	beq zero, zero, 	loop.14501
beq_cont.20219:
beq_cont.20217:
	fless	t0, f8, f22	! block 43
	bne	t0, zero, beq_else.20220	
	fsub	f8, f8, f22	! block 44
	la	tmp, l.14328	
	flw	f0, 0(tmp)	! block 44
	fless	t0, f8, f0	! block 44
	bne	t0, zero, beq_else.20222	
	fsub	f8, f22, f8	! block 46
	subi	sp, sp, 24	! block 46
	sw	ra, 0(sp)	! block 46
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 46
	lw	ra, 0(sp)	! block 46
	addi	sp, sp, 24	! block 46
	jal	zero, beq_cont.20223	
beq_else.20222:
	subi	sp, sp, 24	! block 47
	sw	ra, 0(sp)	! block 47
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 47
	lw	ra, 0(sp)	! block 47
	addi	sp, sp, 24	! block 47
beq_cont.20223:
	fneg	f8, f8	! block 48
	jal	zero, beq_cont.20221	
beq_else.20220:
	la	tmp, l.14328	
	flw	f0, 0(tmp)	! block 45
	fless	t0, f8, f0	! block 45
	bne	t0, zero, beq_else.20224	
	fsub	f8, f22, f8	! block 49
	subi	sp, sp, 24	! block 49
	sw	ra, 0(sp)	! block 49
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 49
	lw	ra, 0(sp)	! block 49
	addi	sp, sp, 24	! block 49
	jal	zero, beq_cont.20225	
beq_else.20224:
	subi	sp, sp, 24	! block 50
	sw	ra, 0(sp)	! block 50
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 50
	lw	ra, 0(sp)	! block 50
	addi	sp, sp, 24	! block 50
beq_cont.20225:
beq_cont.20221:
	fmul	f0, f21, f8	! block 52
	fsw	f0, 0(s0)	! block 52
loop.14514:
	la	tmp, l.14369	
	flw	f0, 0(tmp)	! block 53
	fless	t0, f0, f20	! block 53
	bne	t0, zero, beq_else.20226	
	la	tmp, l.14409	
	flw	f0, 0(tmp)	! block 54
	fadd	f20, f0, f20	! block 54
	beq zero, zero, 	loop.14514
	jal	zero, beq_cont.20227	
beq_else.20226:
	la	tmp, l.14409	
	flw	f0, 0(tmp)	! block 55
	fless	t0, f0, f20	! block 55
	bne	t0, zero, beq_else.20228	
	jal	zero, beq_cont.20229	
beq_else.20228:
	fsub	f20, f20, f0	! block 57
	beq zero, zero, 	loop.14514
beq_cont.20229:
beq_cont.20227:
	fless	t0, f20, f22	! block 60
	bne	t0, zero, beq_else.20230	
	fsub	f8, f20, f22	! block 61
	la	tmp, l.14328	
	flw	f0, 0(tmp)	! block 61
	fless	t0, f8, f0	! block 61
	bne	t0, zero, beq_else.20232	
	fsub	f8, f22, f8	! block 63
	subi	sp, sp, 24	! block 63
	sw	ra, 0(sp)	! block 63
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 63
	lw	ra, 0(sp)	! block 63
	addi	sp, sp, 24	! block 63
	fneg	f8, f8	! block 63
	jal	zero, beq_cont.20233	
beq_else.20232:
	subi	sp, sp, 24	! block 64
	sw	ra, 0(sp)	! block 64
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 64
	lw	ra, 0(sp)	! block 64
	addi	sp, sp, 24	! block 64
beq_cont.20233:
	fneg	f8, f8	! block 65
	jal	zero, beq_cont.20231	
beq_else.20230:
	la	tmp, l.14328	
	flw	f0, 0(tmp)	! block 62
	fless	t0, f20, f0	! block 62
	bne	t0, zero, beq_else.20234	
	fsub	f8, f22, f20	! block 66
	subi	sp, sp, 24	! block 66
	sw	ra, 0(sp)	! block 66
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 66
	lw	ra, 0(sp)	! block 66
	addi	sp, sp, 24	! block 66
	fneg	f8, f8	! block 66
	jal	zero, beq_cont.20235	
beq_else.20234:
	fmv	f8, f20	! block 67
	subi	sp, sp, 24	! block 67
	sw	ra, 0(sp)	! block 67
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 67
	lw	ra, 0(sp)	! block 67
	addi	sp, sp, 24	! block 67
beq_cont.20235:
beq_cont.20231:
	fmul	f0, f21, f8	! block 69
	fsw	f0, 8(s0)	! block 69
	read_float	f0	! block 69
	lw	s0, -4(sp)	! block 69
	flw	f20, -8(sp)	! block 69
	flw	f21, -12(sp)	! block 69
	flw	f22, -16(sp)	! block 69
	lw	t0, -20(sp)	! block 69
	fsw	f0, 0(t0)	! block 69
	ret
rotate_quadratic_matrix.2661:
	sw	s0, -4(sp)	! block 1
	fsw	f20, -8(sp)	! block 1
	fsw	f21, -12(sp)	! block 1
	fsw	f22, -16(sp)	! block 1
	fsw	f23, -20(sp)	! block 1
	fsw	f24, -24(sp)	! block 1
	fsw	f25, -28(sp)	! block 1
	mv	s0, a0	! block 1
	sw	a1, -32(sp)	! block 1
	flw	f23, 8(a6)	! block 1
	lw	t0, -32(sp)	! block 1
	flw	f8, 0(t0)	! block 1
loop.14529:
	la	tmp, l.14369	
	flw	f0, 0(tmp)	! block 2
	fless	t0, f0, f8	! block 2
	bne	t0, zero, beq_else.20236	
	la	tmp, l.14409	
	flw	f0, 0(tmp)	! block 3
	fadd	f8, f0, f8	! block 3
	beq zero, zero, 	loop.14529
	jal	zero, beq_cont.20237	
beq_else.20236:
	la	tmp, l.14409	
	flw	f0, 0(tmp)	! block 4
	fless	t0, f0, f8	! block 4
	bne	t0, zero, beq_else.20238	
	jal	zero, beq_cont.20239	
beq_else.20238:
	fsub	f8, f8, f0	! block 6
	beq zero, zero, 	loop.14529
beq_cont.20239:
beq_cont.20237:
	fless	t0, f8, f23	! block 9
	bne	t0, zero, beq_else.20240	
	fsub	f8, f8, f23	! block 10
	la	tmp, l.14328	
	flw	f0, 0(tmp)	! block 10
	fless	t0, f8, f0	! block 10
	bne	t0, zero, beq_else.20242	
	fsub	f8, f23, f8	! block 12
	subi	sp, sp, 40	! block 12
	sw	ra, 0(sp)	! block 12
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 12
	lw	ra, 0(sp)	! block 12
	addi	sp, sp, 40	! block 12
	fneg	f8, f8	! block 12
	jal	zero, beq_cont.20243	
beq_else.20242:
	subi	sp, sp, 40	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 40	! block 13
beq_cont.20243:
	fneg	f20, f8	! block 14
	jal	zero, beq_cont.20241	
beq_else.20240:
	la	tmp, l.14328	
	flw	f0, 0(tmp)	! block 11
	fless	t0, f8, f0	! block 11
	bne	t0, zero, beq_else.20244	
	fsub	f8, f23, f8	! block 15
	subi	sp, sp, 40	! block 15
	sw	ra, 0(sp)	! block 15
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 40	! block 15
	fneg	f20, f8	! block 15
	jal	zero, beq_cont.20245	
beq_else.20244:
	subi	sp, sp, 40	! block 16
	sw	ra, 0(sp)	! block 16
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 16
	lw	ra, 0(sp)	! block 16
	addi	sp, sp, 40	! block 16
	fmv	f20, f8	! block 16
beq_cont.20245:
beq_cont.20241:
	lw	t0, -32(sp)	! block 18
	flw	f8, 0(t0)	! block 18
loop.14542:
	la	tmp, l.14369	
	flw	f0, 0(tmp)	! block 19
	fless	t0, f0, f8	! block 19
	bne	t0, zero, beq_else.20246	
	la	tmp, l.14409	
	flw	f0, 0(tmp)	! block 20
	fadd	f8, f0, f8	! block 20
	beq zero, zero, 	loop.14542
	jal	zero, beq_cont.20247	
beq_else.20246:
	la	tmp, l.14409	
	flw	f0, 0(tmp)	! block 21
	fless	t0, f0, f8	! block 21
	bne	t0, zero, beq_else.20248	
	jal	zero, beq_cont.20249	
beq_else.20248:
	fsub	f8, f8, f0	! block 23
	beq zero, zero, 	loop.14542
beq_cont.20249:
beq_cont.20247:
	fless	t0, f8, f23	! block 26
	bne	t0, zero, beq_else.20250	
	fsub	f8, f8, f23	! block 27
	la	tmp, l.14328	
	flw	f0, 0(tmp)	! block 27
	fless	t0, f8, f0	! block 27
	bne	t0, zero, beq_else.20252	
	fsub	f8, f23, f8	! block 29
	subi	sp, sp, 40	! block 29
	sw	ra, 0(sp)	! block 29
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 29
	lw	ra, 0(sp)	! block 29
	addi	sp, sp, 40	! block 29
	jal	zero, beq_cont.20253	
beq_else.20252:
	subi	sp, sp, 40	! block 30
	sw	ra, 0(sp)	! block 30
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 30
	lw	ra, 0(sp)	! block 30
	addi	sp, sp, 40	! block 30
beq_cont.20253:
	fneg	f24, f8	! block 31
	jal	zero, beq_cont.20251	
beq_else.20250:
	la	tmp, l.14328	
	flw	f0, 0(tmp)	! block 28
	fless	t0, f8, f0	! block 28
	bne	t0, zero, beq_else.20254	
	fsub	f8, f23, f8	! block 32
	subi	sp, sp, 40	! block 32
	sw	ra, 0(sp)	! block 32
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 32
	lw	ra, 0(sp)	! block 32
	addi	sp, sp, 40	! block 32
	fmv	f24, f8	! block 32
	jal	zero, beq_cont.20255	
beq_else.20254:
	subi	sp, sp, 40	! block 33
	sw	ra, 0(sp)	! block 33
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 33
	lw	ra, 0(sp)	! block 33
	addi	sp, sp, 40	! block 33
	fmv	f24, f8	! block 33
beq_cont.20255:
beq_cont.20251:
	lw	t0, -32(sp)	! block 35
	flw	f8, 4(t0)	! block 35
loop.14555:
	la	tmp, l.14369	
	flw	f0, 0(tmp)	! block 36
	fless	t0, f0, f8	! block 36
	bne	t0, zero, beq_else.20256	
	la	tmp, l.14409	
	flw	f0, 0(tmp)	! block 37
	fadd	f8, f0, f8	! block 37
	beq zero, zero, 	loop.14555
	jal	zero, beq_cont.20257	
beq_else.20256:
	la	tmp, l.14409	
	flw	f0, 0(tmp)	! block 38
	fless	t0, f0, f8	! block 38
	bne	t0, zero, beq_else.20258	
	jal	zero, beq_cont.20259	
beq_else.20258:
	fsub	f8, f8, f0	! block 40
	beq zero, zero, 	loop.14555
beq_cont.20259:
beq_cont.20257:
	fless	t0, f8, f23	! block 43
	bne	t0, zero, beq_else.20260	
	fsub	f8, f8, f23	! block 44
	la	tmp, l.14328	
	flw	f0, 0(tmp)	! block 44
	fless	t0, f8, f0	! block 44
	bne	t0, zero, beq_else.20262	
	fsub	f8, f23, f8	! block 46
	subi	sp, sp, 40	! block 46
	sw	ra, 0(sp)	! block 46
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 46
	lw	ra, 0(sp)	! block 46
	addi	sp, sp, 40	! block 46
	fneg	f8, f8	! block 46
	jal	zero, beq_cont.20263	
beq_else.20262:
	subi	sp, sp, 40	! block 47
	sw	ra, 0(sp)	! block 47
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 47
	lw	ra, 0(sp)	! block 47
	addi	sp, sp, 40	! block 47
beq_cont.20263:
	fneg	f21, f8	! block 48
	jal	zero, beq_cont.20261	
beq_else.20260:
	la	tmp, l.14328	
	flw	f0, 0(tmp)	! block 45
	fless	t0, f8, f0	! block 45
	bne	t0, zero, beq_else.20264	
	fsub	f8, f23, f8	! block 49
	subi	sp, sp, 40	! block 49
	sw	ra, 0(sp)	! block 49
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 49
	lw	ra, 0(sp)	! block 49
	addi	sp, sp, 40	! block 49
	fneg	f21, f8	! block 49
	jal	zero, beq_cont.20265	
beq_else.20264:
	subi	sp, sp, 40	! block 50
	sw	ra, 0(sp)	! block 50
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 50
	lw	ra, 0(sp)	! block 50
	addi	sp, sp, 40	! block 50
	fmv	f21, f8	! block 50
beq_cont.20265:
beq_cont.20261:
	lw	t0, -32(sp)	! block 52
	flw	f8, 4(t0)	! block 52
loop.14568:
	la	tmp, l.14369	
	flw	f0, 0(tmp)	! block 53
	fless	t0, f0, f8	! block 53
	bne	t0, zero, beq_else.20266	
	la	tmp, l.14409	
	flw	f0, 0(tmp)	! block 54
	fadd	f8, f0, f8	! block 54
	beq zero, zero, 	loop.14568
	jal	zero, beq_cont.20267	
beq_else.20266:
	la	tmp, l.14409	
	flw	f0, 0(tmp)	! block 55
	fless	t0, f0, f8	! block 55
	bne	t0, zero, beq_else.20268	
	jal	zero, beq_cont.20269	
beq_else.20268:
	fsub	f8, f8, f0	! block 57
	beq zero, zero, 	loop.14568
beq_cont.20269:
beq_cont.20267:
	fless	t0, f8, f23	! block 60
	bne	t0, zero, beq_else.20270	
	fsub	f8, f8, f23	! block 61
	la	tmp, l.14328	
	flw	f0, 0(tmp)	! block 61
	fless	t0, f8, f0	! block 61
	bne	t0, zero, beq_else.20272	
	fsub	f8, f23, f8	! block 63
	subi	sp, sp, 40	! block 63
	sw	ra, 0(sp)	! block 63
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 63
	lw	ra, 0(sp)	! block 63
	addi	sp, sp, 40	! block 63
	jal	zero, beq_cont.20273	
beq_else.20272:
	subi	sp, sp, 40	! block 64
	sw	ra, 0(sp)	! block 64
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 64
	lw	ra, 0(sp)	! block 64
	addi	sp, sp, 40	! block 64
beq_cont.20273:
	fneg	f25, f8	! block 65
	jal	zero, beq_cont.20271	
beq_else.20270:
	la	tmp, l.14328	
	flw	f0, 0(tmp)	! block 62
	fless	t0, f8, f0	! block 62
	bne	t0, zero, beq_else.20274	
	fsub	f8, f23, f8	! block 66
	subi	sp, sp, 40	! block 66
	sw	ra, 0(sp)	! block 66
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 66
	lw	ra, 0(sp)	! block 66
	addi	sp, sp, 40	! block 66
	fmv	f25, f8	! block 66
	jal	zero, beq_cont.20275	
beq_else.20274:
	subi	sp, sp, 40	! block 67
	sw	ra, 0(sp)	! block 67
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 67
	lw	ra, 0(sp)	! block 67
	addi	sp, sp, 40	! block 67
	fmv	f25, f8	! block 67
beq_cont.20275:
beq_cont.20271:
	lw	t0, -32(sp)	! block 69
	flw	f8, 8(t0)	! block 69
loop.14581:
	la	tmp, l.14369	
	flw	f0, 0(tmp)	! block 70
	fless	t0, f0, f8	! block 70
	bne	t0, zero, beq_else.20276	
	la	tmp, l.14409	
	flw	f0, 0(tmp)	! block 71
	fadd	f8, f0, f8	! block 71
	beq zero, zero, 	loop.14581
	jal	zero, beq_cont.20277	
beq_else.20276:
	la	tmp, l.14409	
	flw	f0, 0(tmp)	! block 72
	fless	t0, f0, f8	! block 72
	bne	t0, zero, beq_else.20278	
	jal	zero, beq_cont.20279	
beq_else.20278:
	fsub	f8, f8, f0	! block 74
	beq zero, zero, 	loop.14581
beq_cont.20279:
beq_cont.20277:
	fless	t0, f8, f23	! block 77
	bne	t0, zero, beq_else.20280	
	fsub	f8, f8, f23	! block 78
	la	tmp, l.14328	
	flw	f0, 0(tmp)	! block 78
	fless	t0, f8, f0	! block 78
	bne	t0, zero, beq_else.20282	
	fsub	f8, f23, f8	! block 80
	subi	sp, sp, 40	! block 80
	sw	ra, 0(sp)	! block 80
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 80
	lw	ra, 0(sp)	! block 80
	addi	sp, sp, 40	! block 80
	fneg	f8, f8	! block 80
	jal	zero, beq_cont.20283	
beq_else.20282:
	subi	sp, sp, 40	! block 81
	sw	ra, 0(sp)	! block 81
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 81
	lw	ra, 0(sp)	! block 81
	addi	sp, sp, 40	! block 81
beq_cont.20283:
	fneg	f22, f8	! block 82
	jal	zero, beq_cont.20281	
beq_else.20280:
	la	tmp, l.14328	
	flw	f0, 0(tmp)	! block 79
	fless	t0, f8, f0	! block 79
	bne	t0, zero, beq_else.20284	
	fsub	f8, f23, f8	! block 83
	subi	sp, sp, 40	! block 83
	sw	ra, 0(sp)	! block 83
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 83
	lw	ra, 0(sp)	! block 83
	addi	sp, sp, 40	! block 83
	fneg	f22, f8	! block 83
	jal	zero, beq_cont.20285	
beq_else.20284:
	subi	sp, sp, 40	! block 84
	sw	ra, 0(sp)	! block 84
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 84
	lw	ra, 0(sp)	! block 84
	addi	sp, sp, 40	! block 84
	fmv	f22, f8	! block 84
beq_cont.20285:
beq_cont.20281:
	lw	t0, -32(sp)	! block 86
	flw	f8, 8(t0)	! block 86
loop.14594:
	la	tmp, l.14369	
	flw	f0, 0(tmp)	! block 87
	fless	t0, f0, f8	! block 87
	bne	t0, zero, beq_else.20286	
	la	tmp, l.14409	
	flw	f0, 0(tmp)	! block 88
	fadd	f8, f0, f8	! block 88
	beq zero, zero, 	loop.14594
	jal	zero, beq_cont.20287	
beq_else.20286:
	la	tmp, l.14409	
	flw	f0, 0(tmp)	! block 89
	fless	t0, f0, f8	! block 89
	bne	t0, zero, beq_else.20288	
	jal	zero, beq_cont.20289	
beq_else.20288:
	fsub	f8, f8, f0	! block 91
	beq zero, zero, 	loop.14594
beq_cont.20289:
beq_cont.20287:
	fless	t0, f8, f23	! block 94
	bne	t0, zero, beq_else.20290	
	fsub	f8, f8, f23	! block 95
	la	tmp, l.14328	
	flw	f0, 0(tmp)	! block 95
	fless	t0, f8, f0	! block 95
	bne	t0, zero, beq_else.20292	
	fsub	f8, f23, f8	! block 97
	subi	sp, sp, 40	! block 97
	sw	ra, 0(sp)	! block 97
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 97
	lw	ra, 0(sp)	! block 97
	addi	sp, sp, 40	! block 97
	jal	zero, beq_cont.20293	
beq_else.20292:
	subi	sp, sp, 40	! block 98
	sw	ra, 0(sp)	! block 98
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 98
	lw	ra, 0(sp)	! block 98
	addi	sp, sp, 40	! block 98
beq_cont.20293:
	fneg	f8, f8	! block 99
	jal	zero, beq_cont.20291	
beq_else.20290:
	la	tmp, l.14328	
	flw	f0, 0(tmp)	! block 96
	fless	t0, f8, f0	! block 96
	bne	t0, zero, beq_else.20294	
	fsub	f8, f23, f8	! block 100
	subi	sp, sp, 40	! block 100
	sw	ra, 0(sp)	! block 100
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 100
	lw	ra, 0(sp)	! block 100
	addi	sp, sp, 40	! block 100
	jal	zero, beq_cont.20295	
beq_else.20294:
	subi	sp, sp, 40	! block 101
	sw	ra, 0(sp)	! block 101
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 101
	lw	ra, 0(sp)	! block 101
	addi	sp, sp, 40	! block 101
beq_cont.20295:
beq_cont.20291:
	fmul	f4, f21, f22	! block 103
	fmul	f0, f24, f25	! block 103
	fmul	f1, f0, f22	! block 103
	fmul	f2, f20, f8	! block 103
	fsub	f5, f1, f2	! block 103
	fmul	f1, f20, f25	! block 103
	fmul	f2, f1, f22	! block 103
	fmul	f3, f24, f8	! block 103
	fadd	f3, f2, f3	! block 103
	fmul	f6, f21, f8	! block 103
	fmul	f0, f0, f8	! block 103
	fmul	f2, f20, f22	! block 103
	fadd	f2, f0, f2	! block 103
	fmul	f0, f1, f8	! block 103
	fmul	f1, f22, f24	! block 103
	fsub	f9, f0, f1	! block 103
	fneg	f10, f25	! block 103
	fmul	f11, f21, f24	! block 103
	fmul	f13, f20, f21	! block 103
	flw	f7, 0(s0)	! block 103
	flw	f8, 4(s0)	! block 103
	flw	f12, 8(s0)	! block 103
	fsqr	f0, f4	! block 103
	fmul	f0, f0, f7	! block 103
	fsqr	f1, f6	! block 103
	fmul	f1, f1, f8	! block 103
	fadd	f0, f0, f1	! block 103
	fsqr	f1, f10	! block 103
	fmul	f1, f1, f12	! block 103
	fadd	f0, f0, f1	! block 103
	fsw	f0, 0(s0)	! block 103
	fsqr	f0, f5	! block 103
	fmul	f0, f0, f7	! block 103
	fsqr	f1, f2	! block 103
	fmul	f1, f1, f8	! block 103
	fadd	f0, f0, f1	! block 103
	fsqr	f1, f11	! block 103
	fmul	f1, f1, f12	! block 103
	fadd	f0, f0, f1	! block 103
	fsw	f0, 4(s0)	! block 103
	fsqr	f0, f3	! block 103
	fmul	f0, f0, f7	! block 103
	fsqr	f1, f9	! block 103
	fmul	f1, f1, f8	! block 103
	fadd	f0, f0, f1	! block 103
	fsqr	f1, f13	! block 103
	fmul	f1, f1, f12	! block 103
	fadd	f0, f0, f1	! block 103
	fsw	f0, 8(s0)	! block 103
	la	tmp, l.14330	
	flw	f0, 0(tmp)	! block 103
	fmul	f1, f7, f5	! block 103
	fmul	f1, f1, f3	! block 103
	fmul	f14, f8, f2	! block 103
	fmul	f14, f14, f9	! block 103
	fadd	f1, f1, f14	! block 103
	fmul	f14, f12, f11	! block 103
	fmul	f14, f14, f13	! block 103
	fadd	f1, f1, f14	! block 103
	fmul	f0, f0, f1	! block 103
	lw	t0, -32(sp)	! block 103
	fsw	f0, 0(t0)	! block 103
	la	tmp, l.14330	
	flw	f0, 0(tmp)	! block 103
	fmul	f1, f7, f4	! block 103
	fmul	f1, f1, f3	! block 103
	fmul	f3, f8, f6	! block 103
	fmul	f3, f3, f9	! block 103
	fadd	f1, f1, f3	! block 103
	fmul	f3, f12, f10	! block 103
	fmul	f3, f3, f13	! block 103
	fadd	f1, f1, f3	! block 103
	fmul	f0, f0, f1	! block 103
	lw	t0, -32(sp)	! block 103
	fsw	f0, 4(t0)	! block 103
	la	tmp, l.14330	
	flw	f0, 0(tmp)	! block 103
	fmul	f1, f7, f4	! block 103
	fmul	f1, f1, f5	! block 103
	fmul	f3, f8, f6	! block 103
	fmul	f2, f3, f2	! block 103
	fadd	f1, f1, f2	! block 103
	fmul	f2, f12, f10	! block 103
	fmul	f2, f2, f11	! block 103
	fadd	f1, f1, f2	! block 103
	fmul	f0, f0, f1	! block 103
	lw	s0, -4(sp)	! block 103
	flw	f20, -8(sp)	! block 103
	flw	f21, -12(sp)	! block 103
	flw	f22, -16(sp)	! block 103
	flw	f23, -20(sp)	! block 103
	flw	f24, -24(sp)	! block 103
	flw	f25, -28(sp)	! block 103
	lw	t0, -32(sp)	! block 103
	fsw	f0, 8(t0)	! block 103
	ret
read_nth_object.2664:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	sw	s3, -16(sp)	! block 1
	sw	s4, -20(sp)	! block 1
	sw	s5, -24(sp)	! block 1
	sw	s6, -28(sp)	! block 1
	sw	s7, -32(sp)	! block 1
	sw	s8, -36(sp)	! block 1
	sw	s9, -40(sp)	! block 1
	sw	a0, -44(sp)	! block 1
	lw	t0, 8(a6)	! block 1
	sw	t0, -48(sp)	! block 1
	lw	t0, 4(a6)	! block 1
	sw	t0, -52(sp)	! block 1
	read_int	s7	! block 1
	li	t0, -1	! block 1
	bne	s7, t0, beq_else.20296	
	lw	s0, -4(sp)	! block 2
	lw	s1, -8(sp)	! block 2
	lw	s2, -12(sp)	! block 2
	lw	s3, -16(sp)	! block 2
	lw	s4, -20(sp)	! block 2
	lw	s5, -24(sp)	! block 2
	lw	s6, -28(sp)	! block 2
	lw	s7, -32(sp)	! block 2
	lw	s8, -36(sp)	! block 2
	lw	s9, -40(sp)	! block 2
	li	a0, 0	! block 2
	ret
beq_else.20296:
	read_int	s2	! block 3
	read_int	t0	! block 3
	sw	t0, -56(sp)	! block 3
	read_int	s3	! block 3
	li	a0, 3	! block 3
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 64	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 64	! block 3
	mv	s0, a0	! block 3
	read_float	f0	! block 3
	fsw	f0, 0(s0)	! block 3
	read_float	f0	! block 3
	fsw	f0, 4(s0)	! block 3
	read_float	f0	! block 3
	fsw	f0, 8(s0)	! block 3
	li	a0, 3	! block 3
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 64	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 64	! block 3
	mv	s6, a0	! block 3
	read_float	f0	! block 3
	fsw	f0, 0(s6)	! block 3
	read_float	f0	! block 3
	fsw	f0, 4(s6)	! block 3
	read_float	f0	! block 3
	fsw	f0, 8(s6)	! block 3
	read_float	f0	! block 3
	fisneg	s9, f0	! block 3
	li	a0, 2	! block 3
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 64	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 64	! block 3
	mv	s4, a0	! block 3
	read_float	f0	! block 3
	fsw	f0, 0(s4)	! block 3
	read_float	f0	! block 3
	fsw	f0, 4(s4)	! block 3
	li	a0, 3	! block 3
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 64	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 64	! block 3
	mv	s1, a0	! block 3
	read_float	f0	! block 3
	fsw	f0, 0(s1)	! block 3
	read_float	f0	! block 3
	fsw	f0, 4(s1)	! block 3
	read_float	f0	! block 3
	fsw	f0, 8(s1)	! block 3
	li	a0, 3	! block 3
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 64	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 64	! block 3
	mv	s5, a0	! block 3
	bne	s3, zero, beq_else.20297	
	jal	zero, beq_cont.20298	
beq_else.20297:
	read_float	f0	! block 5
	la	tmp, l.14406	
	flw	f1, 0(tmp)	! block 5
	fmul	f0, f0, f1	! block 5
	fsw	f0, 0(s5)	! block 5
	read_float	f0	! block 5
	la	tmp, l.14406	
	flw	f1, 0(tmp)	! block 5
	fmul	f0, f0, f1	! block 5
	fsw	f0, 4(s5)	! block 5
	read_float	f0	! block 5
	la	tmp, l.14406	
	flw	f1, 0(tmp)	! block 5
	fmul	f0, f0, f1	! block 5
	fsw	f0, 8(s5)	! block 5
beq_cont.20298:
	li	t0, 2	! block 6
	bne	s2, t0, beq_else.20299	
	li	s8, 1	! block 7
	jal	zero, beq_cont.20300	
beq_else.20299:
	mv	s8, s9	! block 8
beq_cont.20300:
	li	a0, 4	! block 9
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 9
	subi	sp, sp, 64	! block 9
	sw	ra, 0(sp)	! block 9
	jal	ra, min_caml_create_float_array	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 64	! block 9
	mv	t0, hp	! block 9
	addi	hp, hp, 48	! block 9
	sw	a0, 40(t0)	! block 9
	sw	s5, 36(t0)	! block 9
	sw	s1, 32(t0)	! block 9
	sw	s4, 28(t0)	! block 9
	sw	s8, 24(t0)	! block 9
	sw	s6, 20(t0)	! block 9
	sw	s0, 16(t0)	! block 9
	sw	s3, 12(t0)	! block 9
	lw	t1, -56(sp)	! block 9
	sw	t1, 8(t0)	! block 9
	sw	s2, 4(t0)	! block 9
	sw	s7, 0(t0)	! block 9
	lw	t1, -44(sp)	! block 9
	slli	t2, t1, 2	! block 9
	lw	t1, -52(sp)	! block 9
	add	t1, t1, t2	! block 9
	sw	t0, 0(t1)	! block 9
	li	t0, 3	! block 9
	bne	s2, t0, beq_else.20301	
	flw	f1, 0(s0)	! block 10
	fiszero	t0, f1	! block 10
	bne	t0, zero, beq_else.20303	
	fiszero	t0, f1	! block 12
	bne	t0, zero, beq_else.20305	
	fispos	t0, f1	! block 14
	bne	t0, zero, beq_else.20307	
	la	tmp, l.14657	
	flw	f0, 0(tmp)	! block 16
	jal	zero, beq_cont.20308	
beq_else.20307:
	la	tmp, l.14329	
	flw	f0, 0(tmp)	! block 17
beq_cont.20308:
	jal	zero, beq_cont.20306	
beq_else.20305:
	la	tmp, l.14369	
	flw	f0, 0(tmp)	! block 15
beq_cont.20306:
	fsqr	f1, f1	! block 19
	finv	f1, f1	! block 19
	fmul	f0, f0, f1	! block 19
	jal	zero, beq_cont.20304	
beq_else.20303:
	la	tmp, l.14369	
	flw	f0, 0(tmp)	! block 13
beq_cont.20304:
	fsw	f0, 0(s0)	! block 20
	flw	f1, 4(s0)	! block 20
	fiszero	t0, f1	! block 20
	bne	t0, zero, beq_else.20309	
	fiszero	t0, f1	! block 21
	bne	t0, zero, beq_else.20311	
	fispos	t0, f1	! block 23
	bne	t0, zero, beq_else.20313	
	la	tmp, l.14657	
	flw	f0, 0(tmp)	! block 25
	jal	zero, beq_cont.20314	
beq_else.20313:
	la	tmp, l.14329	
	flw	f0, 0(tmp)	! block 26
beq_cont.20314:
	jal	zero, beq_cont.20312	
beq_else.20311:
	la	tmp, l.14369	
	flw	f0, 0(tmp)	! block 24
beq_cont.20312:
	fsqr	f1, f1	! block 28
	finv	f1, f1	! block 28
	fmul	f0, f0, f1	! block 28
	jal	zero, beq_cont.20310	
beq_else.20309:
	la	tmp, l.14369	
	flw	f0, 0(tmp)	! block 22
beq_cont.20310:
	fsw	f0, 4(s0)	! block 29
	flw	f1, 8(s0)	! block 29
	fiszero	t0, f1	! block 29
	bne	t0, zero, beq_else.20315	
	fiszero	t0, f1	! block 30
	bne	t0, zero, beq_else.20317	
	fispos	t0, f1	! block 32
	bne	t0, zero, beq_else.20319	
	la	tmp, l.14657	
	flw	f0, 0(tmp)	! block 34
	jal	zero, beq_cont.20320	
beq_else.20319:
	la	tmp, l.14329	
	flw	f0, 0(tmp)	! block 35
beq_cont.20320:
	jal	zero, beq_cont.20318	
beq_else.20317:
	la	tmp, l.14369	
	flw	f0, 0(tmp)	! block 33
beq_cont.20318:
	fsqr	f1, f1	! block 37
	finv	f1, f1	! block 37
	fmul	f0, f0, f1	! block 37
	jal	zero, beq_cont.20316	
beq_else.20315:
	la	tmp, l.14369	
	flw	f0, 0(tmp)	! block 31
beq_cont.20316:
	fsw	f0, 8(s0)	! block 38
	jal	zero, beq_cont.20302	
beq_else.20301:
	li	t0, 2	! block 11
	bne	s2, t0, beq_else.20321	
	xori	t1, s9, 1	! block 39
	flw	f0, 0(s0)	! block 39
	fsqr	f0, f0	! block 39
	flw	f1, 4(s0)	! block 39
	fsqr	f1, f1	! block 39
	fadd	f0, f0, f1	! block 39
	flw	f1, 8(s0)	! block 39
	fsqr	f1, f1	! block 39
	fadd	f0, f0, f1	! block 39
	fsqrt	f1, f0	! block 39
	fiszero	t0, f1	! block 39
	bne	t0, zero, beq_else.20323	
	bne	t1, zero, beq_else.20325	
	la	tmp, l.14329	
	flw	f0, 0(tmp)	! block 43
	finv	f1, f1	! block 43
	fmul	f1, f0, f1	! block 43
	jal	zero, beq_cont.20326	
beq_else.20325:
	la	tmp, l.14657	
	flw	f0, 0(tmp)	! block 44
	finv	f1, f1	! block 44
	fmul	f1, f0, f1	! block 44
beq_cont.20326:
	jal	zero, beq_cont.20324	
beq_else.20323:
	la	tmp, l.14329	
	flw	f1, 0(tmp)	! block 42
beq_cont.20324:
	flw	f0, 0(s0)	! block 46
	fmul	f0, f0, f1	! block 46
	fsw	f0, 0(s0)	! block 46
	flw	f0, 4(s0)	! block 46
	fmul	f0, f0, f1	! block 46
	fsw	f0, 4(s0)	! block 46
	flw	f0, 8(s0)	! block 46
	fmul	f0, f0, f1	! block 46
	fsw	f0, 8(s0)	! block 46
	jal	zero, beq_cont.20322	
beq_else.20321:
beq_cont.20322:
beq_cont.20302:
	bne	s3, zero, beq_else.20327	
	jal	zero, beq_cont.20328	
beq_else.20327:
	lw	a6, -48(sp)	! block 50
	mv	a0, s0	! block 50
	mv	a1, s5	! block 50
	subi	sp, sp, 64	! block 50
	sw	ra, 0(sp)	! block 50
	lw	tmp, 0(a6)	! block 50
	jalr	ra, tmp, 0	! block 50
	lw	ra, 0(sp)	! block 50
	addi	sp, sp, 64	! block 50
beq_cont.20328:
	lw	s0, -4(sp)	! block 51
	lw	s1, -8(sp)	! block 51
	lw	s2, -12(sp)	! block 51
	lw	s3, -16(sp)	! block 51
	lw	s4, -20(sp)	! block 51
	lw	s5, -24(sp)	! block 51
	lw	s6, -28(sp)	! block 51
	lw	s7, -32(sp)	! block 51
	lw	s8, -36(sp)	! block 51
	lw	s9, -40(sp)	! block 51
	li	a0, 1	! block 51
	ret
read_net_item.2670:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	sw	s3, -16(sp)	! block 1
	sw	s4, -20(sp)	! block 1
	sw	s5, -24(sp)	! block 1
	sw	s6, -28(sp)	! block 1
	sw	s7, -32(sp)	! block 1
	mv	s6, a0	! block 1
	read_int	s7	! block 1
	li	a1, -1	! block 1
	bne	s7, a1, beq_else.20329	
	addi	a0, s6, 1	! block 2
	lw	s0, -4(sp)	! block 2
	lw	s1, -8(sp)	! block 2
	lw	s2, -12(sp)	! block 2
	lw	s3, -16(sp)	! block 2
	lw	s4, -20(sp)	! block 2
	lw	s5, -24(sp)	! block 2
	lw	s6, -28(sp)	! block 2
	lw	s7, -32(sp)	! block 2
	jal	zero, min_caml_create_array	! block 2
beq_else.20329:
	addi	s0, s6, 1	! block 3
	read_int	s3	! block 3
	li	a1, -1	! block 3
	bne	s3, a1, beq_else.20330	
	addi	a0, s0, 1	! block 4
	subi	sp, sp, 40	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, min_caml_create_array	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 40	! block 4
	jal	zero, beq_cont.20331	
beq_else.20330:
	addi	s1, s0, 1	! block 5
	read_int	s5	! block 5
	li	a1, -1	! block 5
	bne	s5, a1, beq_else.20332	
	addi	a0, s1, 1	! block 6
	subi	sp, sp, 40	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, min_caml_create_array	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 40	! block 6
	jal	zero, beq_cont.20333	
beq_else.20332:
	addi	s2, s1, 1	! block 7
	read_int	s4	! block 7
	li	a1, -1	! block 7
	bne	s4, a1, beq_else.20334	
	addi	a0, s2, 1	! block 8
	subi	sp, sp, 40	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 40	! block 8
	jal	zero, beq_cont.20335	
beq_else.20334:
	addi	a0, s2, 1	! block 9
	subi	sp, sp, 40	! block 9
	sw	ra, 0(sp)	! block 9
	jal	ra, read_net_item.2670	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 40	! block 9
	slli	t0, s2, 2	! block 9
	add	t0, a0, t0	! block 9
	sw	s4, 0(t0)	! block 9
beq_cont.20335:
	slli	t0, s1, 2	! block 10
	add	t0, a0, t0	! block 10
	sw	s5, 0(t0)	! block 10
beq_cont.20333:
	slli	t0, s0, 2	! block 11
	add	t0, a0, t0	! block 11
	sw	s3, 0(t0)	! block 11
beq_cont.20331:
	slli	t0, s6, 2	! block 12
	add	t0, a0, t0	! block 12
	sw	s7, 0(t0)	! block 12
	lw	s0, -4(sp)	! block 12
	lw	s1, -8(sp)	! block 12
	lw	s2, -12(sp)	! block 12
	lw	s3, -16(sp)	! block 12
	lw	s4, -20(sp)	! block 12
	lw	s5, -24(sp)	! block 12
	lw	s6, -28(sp)	! block 12
	lw	s7, -32(sp)	! block 12
	ret
read_or_network.2672:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	sw	s3, -16(sp)	! block 1
	sw	s4, -20(sp)	! block 1
	mv	s3, a0	! block 1
	read_int	s0	! block 1
	li	a1, -1	! block 1
	bne	s0, a1, beq_else.20336	
	li	a0, 1	! block 2
	subi	sp, sp, 24	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, min_caml_create_array	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 24	! block 2
	mv	s4, a0	! block 2
	jal	zero, beq_cont.20337	
beq_else.20336:
	read_int	s2	! block 3
	li	a1, -1	! block 3
	bne	s2, a1, beq_else.20338	
	li	a0, 2	! block 4
	subi	sp, sp, 24	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, min_caml_create_array	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 24	! block 4
	jal	zero, beq_cont.20339	
beq_else.20338:
	read_int	s1	! block 5
	li	a1, -1	! block 5
	bne	s1, a1, beq_else.20340	
	li	a0, 3	! block 6
	subi	sp, sp, 24	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, min_caml_create_array	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 24	! block 6
	jal	zero, beq_cont.20341	
beq_else.20340:
	li	a0, 3	! block 7
	subi	sp, sp, 24	! block 7
	sw	ra, 0(sp)	! block 7
	jal	ra, read_net_item.2670	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 24	! block 7
	sw	s1, 8(a0)	! block 7
beq_cont.20341:
	sw	s2, 4(a0)	! block 8
beq_cont.20339:
	sw	s0, 0(a0)	! block 9
	mv	s4, a0	! block 9
beq_cont.20337:
	lw	t0, 0(s4)	! block 10
	li	t1, -1	! block 10
	bne	t0, t1, beq_else.20342	
	addi	a0, s3, 1	! block 11
	mv	a1, s4	! block 11
	lw	s0, -4(sp)	! block 11
	lw	s1, -8(sp)	! block 11
	lw	s2, -12(sp)	! block 11
	lw	s3, -16(sp)	! block 11
	lw	s4, -20(sp)	! block 11
	jal	zero, min_caml_create_array	! block 11
beq_else.20342:
	addi	s0, s3, 1	! block 12
	read_int	s2	! block 12
	li	a1, -1	! block 12
	bne	s2, a1, beq_else.20343	
	li	a0, 1	! block 13
	subi	sp, sp, 24	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 24	! block 13
	mv	s1, a0	! block 13
	jal	zero, beq_cont.20344	
beq_else.20343:
	read_int	s1	! block 14
	li	a1, -1	! block 14
	bne	s1, a1, beq_else.20345	
	li	a0, 2	! block 15
	subi	sp, sp, 24	! block 15
	sw	ra, 0(sp)	! block 15
	jal	ra, min_caml_create_array	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 24	! block 15
	jal	zero, beq_cont.20346	
beq_else.20345:
	li	a0, 2	! block 16
	subi	sp, sp, 24	! block 16
	sw	ra, 0(sp)	! block 16
	jal	ra, read_net_item.2670	! block 16
	lw	ra, 0(sp)	! block 16
	addi	sp, sp, 24	! block 16
	sw	s1, 4(a0)	! block 16
beq_cont.20346:
	sw	s2, 0(a0)	! block 17
	mv	s1, a0	! block 17
beq_cont.20344:
	lw	t0, 0(s1)	! block 18
	li	t1, -1	! block 18
	bne	t0, t1, beq_else.20347	
	addi	a0, s0, 1	! block 19
	mv	a1, s1	! block 19
	subi	sp, sp, 24	! block 19
	sw	ra, 0(sp)	! block 19
	jal	ra, min_caml_create_array	! block 19
	lw	ra, 0(sp)	! block 19
	addi	sp, sp, 24	! block 19
	jal	zero, beq_cont.20348	
beq_else.20347:
	addi	a0, s0, 1	! block 20
	subi	sp, sp, 24	! block 20
	sw	ra, 0(sp)	! block 20
	jal	ra, read_or_network.2672	! block 20
	lw	ra, 0(sp)	! block 20
	addi	sp, sp, 24	! block 20
	slli	t0, s0, 2	! block 20
	add	t0, a0, t0	! block 20
	sw	s1, 0(t0)	! block 20
beq_cont.20348:
	slli	t0, s3, 2	! block 21
	add	t0, a0, t0	! block 21
	sw	s4, 0(t0)	! block 21
	lw	s0, -4(sp)	! block 21
	lw	s1, -8(sp)	! block 21
	lw	s2, -12(sp)	! block 21
	lw	s3, -16(sp)	! block 21
	lw	s4, -20(sp)	! block 21
	ret
solver_rect_surface.2678:
	lw	t1, 4(a6)	! block 1
	slli	t0, a2, 2	! block 1
	add	t0, a1, t0	! block 1
	flw	f0, 0(t0)	! block 1
	fiszero	t0, f0	! block 1
	bne	t0, zero, beq_else.20349	
	lw	t2, 16(a0)	! block 2
	lw	t3, 24(a0)	! block 2
	slli	t0, a2, 2	! block 2
	add	t0, a1, t0	! block 2
	flw	f0, 0(t0)	! block 2
	fisneg	t0, f0	! block 2
	xor	t3, t3, t0	! block 2
	slli	t0, a2, 2	! block 2
	add	t0, t2, t0	! block 2
	flw	f0, 0(t0)	! block 2
	bne	t3, zero, beq_else.20350	
	fneg	f0, f0	! block 4
	jal	zero, beq_cont.20351	
beq_else.20350:
beq_cont.20351:
	fsub	f1, f0, f8	! block 6
	slli	t0, a2, 2	! block 6
	add	t0, a1, t0	! block 6
	flw	f0, 0(t0)	! block 6
	finv	f0, f0	! block 6
	fmul	f2, f1, f0	! block 6
	slli	t0, a3, 2	! block 6
	add	t0, a1, t0	! block 6
	flw	f0, 0(t0)	! block 6
	fmul	f0, f0, f2	! block 6
	fadd	f0, f0, f9	! block 6
	fabs	f1, f0	! block 6
	slli	t0, a3, 2	! block 6
	add	t0, t2, t0	! block 6
	flw	f0, 0(t0)	! block 6
	fless	t0, f1, f0	! block 6
	bne	t0, zero, beq_else.20352	
	li	a0, 0	! block 7
	ret
beq_else.20352:
	slli	t0, a4, 2	! block 8
	add	t0, a1, t0	! block 8
	flw	f0, 0(t0)	! block 8
	fmul	f0, f0, f2	! block 8
	fadd	f0, f0, f10	! block 8
	fabs	f1, f0	! block 8
	slli	t0, a4, 2	! block 8
	add	t0, t2, t0	! block 8
	flw	f0, 0(t0)	! block 8
	fless	t0, f1, f0	! block 8
	bne	t0, zero, beq_else.20353	
	li	a0, 0	! block 9
	ret
beq_else.20353:
	fsw	f2, 0(t1)	! block 10
	li	a0, 1	! block 10
	ret
beq_else.20349:
	li	a0, 0	! block 3
	ret
solver_surface.2693:
	lw	t2, 4(a6)	! block 1
	lw	t1, 16(a0)	! block 1
	flw	f1, 0(a1)	! block 1
	flw	f0, 0(t1)	! block 1
	fmul	f2, f1, f0	! block 1
	flw	f1, 4(a1)	! block 1
	flw	f0, 4(t1)	! block 1
	fmul	f0, f1, f0	! block 1
	fadd	f2, f2, f0	! block 1
	flw	f1, 8(a1)	! block 1
	flw	f0, 8(t1)	! block 1
	fmul	f0, f1, f0	! block 1
	fadd	f2, f2, f0	! block 1
	fispos	t0, f2	! block 1
	bne	t0, zero, beq_else.20354	
	li	a0, 0	! block 2
	ret
beq_else.20354:
	flw	f0, 0(t1)	! block 3
	fmul	f1, f0, f8	! block 3
	flw	f0, 4(t1)	! block 3
	fmul	f0, f0, f9	! block 3
	fadd	f1, f1, f0	! block 3
	flw	f0, 8(t1)	! block 3
	fmul	f0, f0, f10	! block 3
	fadd	f0, f1, f0	! block 3
	fneg	f1, f0	! block 3
	finv	f0, f2	! block 3
	fmul	f0, f1, f0	! block 3
	fsw	f0, 0(t2)	! block 3
	li	a0, 1	! block 3
	ret
quadratic.2699:
	fsqr	f1, f8	! block 1
	lw	t0, 16(a0)	! block 1
	flw	f0, 0(t0)	! block 1
	fmul	f2, f1, f0	! block 1
	fsqr	f1, f9	! block 1
	lw	t0, 16(a0)	! block 1
	flw	f0, 4(t0)	! block 1
	fmul	f0, f1, f0	! block 1
	fadd	f2, f2, f0	! block 1
	fsqr	f1, f10	! block 1
	lw	t0, 16(a0)	! block 1
	flw	f0, 8(t0)	! block 1
	fmul	f0, f1, f0	! block 1
	fadd	f0, f2, f0	! block 1
	lw	t0, 12(a0)	! block 1
	bne	t0, zero, beq_else.20355	
	fmv	f8, f0	! block 2
	ret
beq_else.20355:
	fmul	f2, f9, f10	! block 3
	lw	t0, 36(a0)	! block 3
	flw	f1, 0(t0)	! block 3
	fmul	f1, f2, f1	! block 3
	fadd	f2, f1, f0	! block 3
	fmul	f1, f8, f10	! block 3
	lw	t0, 36(a0)	! block 3
	flw	f0, 4(t0)	! block 3
	fmul	f0, f1, f0	! block 3
	fadd	f2, f2, f0	! block 3
	fmul	f1, f8, f9	! block 3
	lw	t0, 36(a0)	! block 3
	flw	f0, 8(t0)	! block 3
	fmul	f0, f1, f0	! block 3
	fadd	f8, f2, f0	! block 3
	ret
bilinear.2704:
	fmul	f1, f8, f11	! block 1
	lw	t0, 16(a0)	! block 1
	flw	f0, 0(t0)	! block 1
	fmul	f2, f1, f0	! block 1
	fmul	f1, f9, f12	! block 1
	lw	t0, 16(a0)	! block 1
	flw	f0, 4(t0)	! block 1
	fmul	f0, f1, f0	! block 1
	fadd	f2, f2, f0	! block 1
	fmul	f1, f10, f13	! block 1
	lw	t0, 16(a0)	! block 1
	flw	f0, 8(t0)	! block 1
	fmul	f0, f1, f0	! block 1
	fadd	f0, f2, f0	! block 1
	lw	t0, 12(a0)	! block 1
	bne	t0, zero, beq_else.20356	
	fmv	f8, f0	! block 2
	ret
beq_else.20356:
	fmul	f2, f10, f12	! block 3
	fmul	f1, f9, f13	! block 3
	fadd	f2, f2, f1	! block 3
	lw	t0, 36(a0)	! block 3
	flw	f1, 0(t0)	! block 3
	fmul	f3, f2, f1	! block 3
	fmul	f2, f8, f13	! block 3
	fmul	f1, f10, f11	! block 3
	fadd	f2, f2, f1	! block 3
	lw	t0, 36(a0)	! block 3
	flw	f1, 4(t0)	! block 3
	fmul	f1, f2, f1	! block 3
	fadd	f3, f3, f1	! block 3
	fmul	f2, f8, f12	! block 3
	fmul	f1, f9, f11	! block 3
	fadd	f2, f2, f1	! block 3
	lw	t0, 36(a0)	! block 3
	flw	f1, 8(t0)	! block 3
	fmul	f1, f2, f1	! block 3
	fadd	f1, f3, f1	! block 3
	fhalf	f1, f1	! block 3
	fadd	f8, f0, f1	! block 3
	ret
solver_second.2712:
	sw	s0, -4(sp)	! block 1
	fsw	f20, -8(sp)	! block 1
	fsw	f21, -12(sp)	! block 1
	fsw	f22, -16(sp)	! block 1
	fsw	f23, -20(sp)	! block 1
	mv	s0, a0	! block 1
	fmv	f22, f8	! block 1
	fmv	f21, f9	! block 1
	fmv	f20, f10	! block 1
	lw	t0, 4(a6)	! block 1
	sw	t0, -24(sp)	! block 1
	flw	f4, 0(a1)	! block 1
	flw	f5, 4(a1)	! block 1
	flw	f0, 8(a1)	! block 1
	fsqr	f1, f4	! block 1
	lw	t0, 16(s0)	! block 1
	flw	f2, 0(t0)	! block 1
	fmul	f1, f1, f2	! block 1
	fsqr	f2, f5	! block 1
	lw	t0, 16(s0)	! block 1
	flw	f3, 4(t0)	! block 1
	fmul	f2, f2, f3	! block 1
	fadd	f1, f1, f2	! block 1
	fsqr	f2, f0	! block 1
	lw	t0, 16(s0)	! block 1
	flw	f3, 8(t0)	! block 1
	fmul	f2, f2, f3	! block 1
	fadd	f23, f1, f2	! block 1
	lw	t0, 12(s0)	! block 1
	bne	t0, zero, beq_else.20357	
	jal	zero, beq_cont.20358	
beq_else.20357:
	fmul	f1, f5, f0	! block 3
	lw	t0, 36(s0)	! block 3
	flw	f2, 0(t0)	! block 3
	fmul	f1, f1, f2	! block 3
	fadd	f1, f1, f23	! block 3
	fmul	f0, f4, f0	! block 3
	lw	t0, 36(s0)	! block 3
	flw	f2, 4(t0)	! block 3
	fmul	f0, f0, f2	! block 3
	fadd	f0, f1, f0	! block 3
	fmul	f1, f4, f5	! block 3
	lw	t0, 36(s0)	! block 3
	flw	f2, 8(t0)	! block 3
	fmul	f1, f1, f2	! block 3
	fadd	f23, f0, f1	! block 3
beq_cont.20358:
	fiszero	t0, f23	! block 4
	bne	t0, zero, beq_else.20359	
	flw	f8, 0(a1)	! block 5
	flw	f9, 4(a1)	! block 5
	flw	f10, 8(a1)	! block 5
	mv	a0, s0	! block 5
	fmv	f11, f22	! block 5
	fmv	f12, f21	! block 5
	fmv	f13, f20	! block 5
	subi	sp, sp, 32	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, bilinear.2704	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 32	! block 5
	fsqr	f0, f22	! block 5
	lw	t0, 16(s0)	! block 5
	flw	f1, 0(t0)	! block 5
	fmul	f0, f0, f1	! block 5
	fsqr	f1, f21	! block 5
	lw	t0, 16(s0)	! block 5
	flw	f2, 4(t0)	! block 5
	fmul	f1, f1, f2	! block 5
	fadd	f0, f0, f1	! block 5
	fsqr	f1, f20	! block 5
	lw	t0, 16(s0)	! block 5
	flw	f2, 8(t0)	! block 5
	fmul	f1, f1, f2	! block 5
	fadd	f0, f0, f1	! block 5
	lw	t0, 12(s0)	! block 5
	bne	t0, zero, beq_else.20360	
	jal	zero, beq_cont.20361	
beq_else.20360:
	fmul	f1, f21, f20	! block 8
	lw	t0, 36(s0)	! block 8
	flw	f2, 0(t0)	! block 8
	fmul	f1, f1, f2	! block 8
	fadd	f0, f1, f0	! block 8
	fmul	f1, f22, f20	! block 8
	lw	t0, 36(s0)	! block 8
	flw	f2, 4(t0)	! block 8
	fmul	f1, f1, f2	! block 8
	fadd	f0, f0, f1	! block 8
	fmul	f1, f22, f21	! block 8
	lw	t0, 36(s0)	! block 8
	flw	f2, 8(t0)	! block 8
	fmul	f1, f1, f2	! block 8
	fadd	f0, f0, f1	! block 8
beq_cont.20361:
	lw	t1, 4(s0)	! block 9
	li	t0, 3	! block 9
	bne	t1, t0, beq_else.20362	
	la	tmp, l.14329	
	flw	f1, 0(tmp)	! block 10
	fsub	f0, f0, f1	! block 10
	jal	zero, beq_cont.20363	
beq_else.20362:
beq_cont.20363:
	fsqr	f1, f8	! block 12
	fmul	f0, f23, f0	! block 12
	fsub	f0, f1, f0	! block 12
	fispos	t0, f0	! block 12
	bne	t0, zero, beq_else.20364	
	lw	s0, -4(sp)	! block 13
	flw	f20, -8(sp)	! block 13
	flw	f21, -12(sp)	! block 13
	flw	f22, -16(sp)	! block 13
	flw	f23, -20(sp)	! block 13
	li	a0, 0	! block 13
	ret
beq_else.20364:
	fsqrt	f0, f0	! block 14
	lw	t0, 24(s0)	! block 14
	bne	t0, zero, beq_else.20365	
	fneg	f0, f0	! block 15
	jal	zero, beq_cont.20366	
beq_else.20365:
beq_cont.20366:
	fsub	f0, f0, f8	! block 17
	finv	f1, f23	! block 17
	fmul	f0, f0, f1	! block 17
	lw	t0, -24(sp)	! block 17
	fsw	f0, 0(t0)	! block 17
	lw	s0, -4(sp)	! block 17
	flw	f20, -8(sp)	! block 17
	flw	f21, -12(sp)	! block 17
	flw	f22, -16(sp)	! block 17
	flw	f23, -20(sp)	! block 17
	li	a0, 1	! block 17
	ret
beq_else.20359:
	lw	s0, -4(sp)	! block 6
	flw	f20, -8(sp)	! block 6
	flw	f21, -12(sp)	! block 6
	flw	f22, -16(sp)	! block 6
	flw	f23, -20(sp)	! block 6
	li	a0, 0	! block 6
	ret
solver_rect_fast.2722:
	lw	t1, 4(a6)	! block 1
	flw	f0, 0(a2)	! block 1
	fsub	f1, f0, f8	! block 1
	flw	f0, 4(a2)	! block 1
	fmul	f2, f1, f0	! block 1
	flw	f0, 4(a1)	! block 1
	fmul	f0, f0, f2	! block 1
	fadd	f0, f0, f9	! block 1
	fabs	f1, f0	! block 1
	lw	t0, 16(a0)	! block 1
	flw	f0, 4(t0)	! block 1
	fless	t0, f1, f0	! block 1
	bne	t0, zero, beq_else.20367	
	li	t0, 0	! block 2
	jal	zero, beq_cont.20368	
beq_else.20367:
	flw	f0, 8(a1)	! block 3
	fmul	f0, f0, f2	! block 3
	fadd	f0, f0, f10	! block 3
	fabs	f1, f0	! block 3
	lw	t0, 16(a0)	! block 3
	flw	f0, 8(t0)	! block 3
	fless	t0, f1, f0	! block 3
	bne	t0, zero, beq_else.20369	
	li	t0, 0	! block 4
	jal	zero, beq_cont.20370	
beq_else.20369:
	flw	f0, 4(a2)	! block 5
	fiszero	t0, f0	! block 5
	xori	t0, t0, 1	! block 5
beq_cont.20370:
beq_cont.20368:
	bne	t0, zero, beq_else.20371	
	flw	f0, 8(a2)	! block 8
	fsub	f1, f0, f9	! block 8
	flw	f0, 12(a2)	! block 8
	fmul	f2, f1, f0	! block 8
	flw	f0, 0(a1)	! block 8
	fmul	f0, f0, f2	! block 8
	fadd	f0, f0, f8	! block 8
	fabs	f1, f0	! block 8
	lw	t0, 16(a0)	! block 8
	flw	f0, 0(t0)	! block 8
	fless	t0, f1, f0	! block 8
	bne	t0, zero, beq_else.20372	
	li	t0, 0	! block 10
	jal	zero, beq_cont.20373	
beq_else.20372:
	flw	f0, 8(a1)	! block 11
	fmul	f0, f0, f2	! block 11
	fadd	f0, f0, f10	! block 11
	fabs	f1, f0	! block 11
	lw	t0, 16(a0)	! block 11
	flw	f0, 8(t0)	! block 11
	fless	t0, f1, f0	! block 11
	bne	t0, zero, beq_else.20374	
	li	t0, 0	! block 12
	jal	zero, beq_cont.20375	
beq_else.20374:
	flw	f0, 12(a2)	! block 13
	fiszero	t0, f0	! block 13
	xori	t0, t0, 1	! block 13
beq_cont.20375:
beq_cont.20373:
	bne	t0, zero, beq_else.20376	
	flw	f0, 16(a2)	! block 16
	fsub	f1, f0, f10	! block 16
	flw	f0, 20(a2)	! block 16
	fmul	f2, f1, f0	! block 16
	flw	f0, 0(a1)	! block 16
	fmul	f0, f0, f2	! block 16
	fadd	f0, f0, f8	! block 16
	fabs	f1, f0	! block 16
	lw	t0, 16(a0)	! block 16
	flw	f0, 0(t0)	! block 16
	fless	t0, f1, f0	! block 16
	bne	t0, zero, beq_else.20377	
	li	t0, 0	! block 18
	jal	zero, beq_cont.20378	
beq_else.20377:
	flw	f0, 4(a1)	! block 19
	fmul	f0, f0, f2	! block 19
	fadd	f0, f0, f9	! block 19
	fabs	f1, f0	! block 19
	lw	t0, 16(a0)	! block 19
	flw	f0, 4(t0)	! block 19
	fless	t0, f1, f0	! block 19
	bne	t0, zero, beq_else.20379	
	li	t0, 0	! block 20
	jal	zero, beq_cont.20380	
beq_else.20379:
	flw	f0, 20(a2)	! block 21
	fiszero	t0, f0	! block 21
	xori	t0, t0, 1	! block 21
beq_cont.20380:
beq_cont.20378:
	bne	t0, zero, beq_else.20381	
	li	a0, 0	! block 24
	ret
beq_else.20381:
	fsw	f2, 0(t1)	! block 25
	li	a0, 3	! block 25
	ret
beq_else.20376:
	fsw	f2, 0(t1)	! block 17
	li	a0, 2	! block 17
	ret
beq_else.20371:
	fsw	f2, 0(t1)	! block 9
	li	a0, 1	! block 9
	ret
solver_second_fast.2735:
	lw	t2, 4(a6)	! block 1
	flw	f4, 0(a1)	! block 1
	fiszero	t0, f4	! block 1
	bne	t0, zero, beq_else.20382	
	flw	f0, 4(a1)	! block 2
	fmul	f1, f0, f8	! block 2
	flw	f0, 8(a1)	! block 2
	fmul	f0, f0, f9	! block 2
	fadd	f1, f1, f0	! block 2
	flw	f0, 12(a1)	! block 2
	fmul	f0, f0, f10	! block 2
	fadd	f3, f1, f0	! block 2
	fsqr	f1, f8	! block 2
	lw	t0, 16(a0)	! block 2
	flw	f0, 0(t0)	! block 2
	fmul	f2, f1, f0	! block 2
	fsqr	f1, f9	! block 2
	lw	t0, 16(a0)	! block 2
	flw	f0, 4(t0)	! block 2
	fmul	f0, f1, f0	! block 2
	fadd	f2, f2, f0	! block 2
	fsqr	f1, f10	! block 2
	lw	t0, 16(a0)	! block 2
	flw	f0, 8(t0)	! block 2
	fmul	f0, f1, f0	! block 2
	fadd	f0, f2, f0	! block 2
	lw	t0, 12(a0)	! block 2
	bne	t0, zero, beq_else.20383	
	jal	zero, beq_cont.20384	
beq_else.20383:
	fmul	f2, f9, f10	! block 5
	lw	t0, 36(a0)	! block 5
	flw	f1, 0(t0)	! block 5
	fmul	f1, f2, f1	! block 5
	fadd	f2, f1, f0	! block 5
	fmul	f1, f8, f10	! block 5
	lw	t0, 36(a0)	! block 5
	flw	f0, 4(t0)	! block 5
	fmul	f0, f1, f0	! block 5
	fadd	f2, f2, f0	! block 5
	fmul	f1, f8, f9	! block 5
	lw	t0, 36(a0)	! block 5
	flw	f0, 8(t0)	! block 5
	fmul	f0, f1, f0	! block 5
	fadd	f0, f2, f0	! block 5
beq_cont.20384:
	lw	t1, 4(a0)	! block 6
	li	t0, 3	! block 6
	bne	t1, t0, beq_else.20385	
	la	tmp, l.14329	
	flw	f1, 0(tmp)	! block 7
	fsub	f0, f0, f1	! block 7
	jal	zero, beq_cont.20386	
beq_else.20385:
beq_cont.20386:
	fsqr	f1, f3	! block 9
	fmul	f0, f4, f0	! block 9
	fsub	f0, f1, f0	! block 9
	fispos	t0, f0	! block 9
	bne	t0, zero, beq_else.20387	
	li	a0, 0	! block 10
	ret
beq_else.20387:
	lw	t0, 24(a0)	! block 11
	bne	t0, zero, beq_else.20388	
	fsqrt	f0, f0	! block 12
	fsub	f1, f3, f0	! block 12
	flw	f0, 16(a1)	! block 12
	fmul	f0, f1, f0	! block 12
	fsw	f0, 0(t2)	! block 12
	jal	zero, beq_cont.20389	
beq_else.20388:
	fsqrt	f0, f0	! block 13
	fadd	f1, f0, f3	! block 13
	flw	f0, 16(a1)	! block 13
	fmul	f0, f1, f0	! block 13
	fsw	f0, 0(t2)	! block 13
beq_cont.20389:
	li	a0, 1	! block 14
	ret
beq_else.20382:
	li	a0, 0	! block 3
	ret
solver_second_fast2.2752:
	lw	t1, 4(a6)	! block 1
	flw	f3, 0(a1)	! block 1
	fiszero	t0, f3	! block 1
	bne	t0, zero, beq_else.20390	
	flw	f0, 4(a1)	! block 2
	fmul	f1, f0, f8	! block 2
	flw	f0, 8(a1)	! block 2
	fmul	f0, f0, f9	! block 2
	fadd	f1, f1, f0	! block 2
	flw	f0, 12(a1)	! block 2
	fmul	f0, f0, f10	! block 2
	fadd	f2, f1, f0	! block 2
	flw	f0, 12(a2)	! block 2
	fsqr	f1, f2	! block 2
	fmul	f0, f3, f0	! block 2
	fsub	f0, f1, f0	! block 2
	fispos	t0, f0	! block 2
	bne	t0, zero, beq_else.20391	
	li	a0, 0	! block 4
	ret
beq_else.20391:
	lw	t0, 24(a0)	! block 5
	bne	t0, zero, beq_else.20392	
	fsqrt	f0, f0	! block 6
	fsub	f1, f2, f0	! block 6
	flw	f0, 16(a1)	! block 6
	fmul	f0, f1, f0	! block 6
	fsw	f0, 0(t1)	! block 6
	jal	zero, beq_cont.20393	
beq_else.20392:
	fsqrt	f0, f0	! block 7
	fadd	f1, f0, f2	! block 7
	flw	f0, 16(a1)	! block 7
	fmul	f0, f1, f0	! block 7
	fsw	f0, 0(t1)	! block 7
beq_cont.20393:
	li	a0, 1	! block 8
	ret
beq_else.20390:
	li	a0, 0	! block 3
	ret
setup_rect_table.2762:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	mv	s1, a0	! block 1
	mv	s0, a1	! block 1
	li	a0, 6	! block 1
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	flw	f0, 0(s1)	! block 1
	fiszero	t0, f0	! block 1
	bne	t0, zero, beq_else.20394	
	lw	t1, 24(s0)	! block 2
	flw	f0, 0(s1)	! block 2
	fisneg	t0, f0	! block 2
	xor	t0, t1, t0	! block 2
	lw	t1, 16(s0)	! block 2
	flw	f0, 0(t1)	! block 2
	bne	t0, zero, beq_else.20396	
	fneg	f0, f0	! block 4
	jal	zero, beq_cont.20397	
beq_else.20396:
beq_cont.20397:
	fsw	f0, 0(a0)	! block 6
	la	tmp, l.14329	
	flw	f0, 0(tmp)	! block 6
	flw	f1, 0(s1)	! block 6
	finv	f1, f1	! block 6
	fmul	f0, f0, f1	! block 6
	fsw	f0, 4(a0)	! block 6
	jal	zero, beq_cont.20395	
beq_else.20394:
	la	tmp, l.14369	
	flw	f0, 0(tmp)	! block 3
	fsw	f0, 4(a0)	! block 3
beq_cont.20395:
	flw	f0, 4(s1)	! block 7
	fiszero	t0, f0	! block 7
	bne	t0, zero, beq_else.20398	
	lw	t1, 24(s0)	! block 8
	flw	f0, 4(s1)	! block 8
	fisneg	t0, f0	! block 8
	xor	t0, t1, t0	! block 8
	lw	t1, 16(s0)	! block 8
	flw	f0, 4(t1)	! block 8
	bne	t0, zero, beq_else.20400	
	fneg	f0, f0	! block 10
	jal	zero, beq_cont.20401	
beq_else.20400:
beq_cont.20401:
	fsw	f0, 8(a0)	! block 12
	la	tmp, l.14329	
	flw	f0, 0(tmp)	! block 12
	flw	f1, 4(s1)	! block 12
	finv	f1, f1	! block 12
	fmul	f0, f0, f1	! block 12
	fsw	f0, 12(a0)	! block 12
	jal	zero, beq_cont.20399	
beq_else.20398:
	la	tmp, l.14369	
	flw	f0, 0(tmp)	! block 9
	fsw	f0, 12(a0)	! block 9
beq_cont.20399:
	flw	f0, 8(s1)	! block 13
	fiszero	t0, f0	! block 13
	bne	t0, zero, beq_else.20402	
	lw	t1, 24(s0)	! block 14
	flw	f0, 8(s1)	! block 14
	fisneg	t0, f0	! block 14
	xor	t0, t1, t0	! block 14
	lw	t1, 16(s0)	! block 14
	flw	f0, 8(t1)	! block 14
	bne	t0, zero, beq_else.20404	
	fneg	f0, f0	! block 16
	jal	zero, beq_cont.20405	
beq_else.20404:
beq_cont.20405:
	fsw	f0, 16(a0)	! block 18
	la	tmp, l.14329	
	flw	f0, 0(tmp)	! block 18
	flw	f1, 8(s1)	! block 18
	finv	f1, f1	! block 18
	fmul	f0, f0, f1	! block 18
	fsw	f0, 20(a0)	! block 18
	jal	zero, beq_cont.20403	
beq_else.20402:
	la	tmp, l.14369	
	flw	f0, 0(tmp)	! block 15
	fsw	f0, 20(a0)	! block 15
beq_cont.20403:
	lw	s0, -4(sp)	! block 19
	lw	s1, -8(sp)	! block 19
	ret
setup_surface_table.2765:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	mv	s1, a0	! block 1
	mv	s0, a1	! block 1
	li	a0, 4	! block 1
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	flw	f0, 0(s1)	! block 1
	lw	t0, 16(s0)	! block 1
	flw	f1, 0(t0)	! block 1
	fmul	f0, f0, f1	! block 1
	flw	f1, 4(s1)	! block 1
	lw	t0, 16(s0)	! block 1
	flw	f2, 4(t0)	! block 1
	fmul	f1, f1, f2	! block 1
	fadd	f0, f0, f1	! block 1
	flw	f1, 8(s1)	! block 1
	lw	t0, 16(s0)	! block 1
	flw	f2, 8(t0)	! block 1
	fmul	f1, f1, f2	! block 1
	fadd	f1, f0, f1	! block 1
	fispos	t0, f1	! block 1
	bne	t0, zero, beq_else.20406	
	la	tmp, l.14369	
	flw	f0, 0(tmp)	! block 2
	fsw	f0, 0(a0)	! block 2
	jal	zero, beq_cont.20407	
beq_else.20406:
	la	tmp, l.14657	
	flw	f0, 0(tmp)	! block 3
	finv	f2, f1	! block 3
	fmul	f0, f0, f2	! block 3
	fsw	f0, 0(a0)	! block 3
	lw	t0, 16(s0)	! block 3
	flw	f0, 0(t0)	! block 3
	finv	f2, f1	! block 3
	fmul	f0, f0, f2	! block 3
	fneg	f0, f0	! block 3
	fsw	f0, 4(a0)	! block 3
	lw	t0, 16(s0)	! block 3
	flw	f0, 4(t0)	! block 3
	finv	f2, f1	! block 3
	fmul	f0, f0, f2	! block 3
	fneg	f0, f0	! block 3
	fsw	f0, 8(a0)	! block 3
	lw	t0, 16(s0)	! block 3
	flw	f0, 8(t0)	! block 3
	finv	f1, f1	! block 3
	fmul	f0, f0, f1	! block 3
	fneg	f0, f0	! block 3
	fsw	f0, 12(a0)	! block 3
beq_cont.20407:
	lw	s0, -4(sp)	! block 4
	lw	s1, -8(sp)	! block 4
	ret
setup_second_table.2768:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	mv	s1, a0	! block 1
	mv	s0, a1	! block 1
	li	a0, 5	! block 1
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	flw	f4, 0(s1)	! block 1
	flw	f5, 4(s1)	! block 1
	flw	f1, 8(s1)	! block 1
	fsqr	f0, f4	! block 1
	lw	t0, 16(s0)	! block 1
	flw	f2, 0(t0)	! block 1
	fmul	f0, f0, f2	! block 1
	fsqr	f2, f5	! block 1
	lw	t0, 16(s0)	! block 1
	flw	f3, 4(t0)	! block 1
	fmul	f2, f2, f3	! block 1
	fadd	f0, f0, f2	! block 1
	fsqr	f2, f1	! block 1
	lw	t0, 16(s0)	! block 1
	flw	f3, 8(t0)	! block 1
	fmul	f2, f2, f3	! block 1
	fadd	f0, f0, f2	! block 1
	lw	t0, 12(s0)	! block 1
	bne	t0, zero, beq_else.20408	
	jal	zero, beq_cont.20409	
beq_else.20408:
	fmul	f2, f5, f1	! block 3
	lw	t0, 36(s0)	! block 3
	flw	f3, 0(t0)	! block 3
	fmul	f2, f2, f3	! block 3
	fadd	f0, f2, f0	! block 3
	fmul	f1, f4, f1	! block 3
	lw	t0, 36(s0)	! block 3
	flw	f2, 4(t0)	! block 3
	fmul	f1, f1, f2	! block 3
	fadd	f0, f0, f1	! block 3
	fmul	f1, f4, f5	! block 3
	lw	t0, 36(s0)	! block 3
	flw	f2, 8(t0)	! block 3
	fmul	f1, f1, f2	! block 3
	fadd	f0, f0, f1	! block 3
beq_cont.20409:
	flw	f1, 0(s1)	! block 4
	lw	t0, 16(s0)	! block 4
	flw	f2, 0(t0)	! block 4
	fmul	f1, f1, f2	! block 4
	fneg	f6, f1	! block 4
	flw	f1, 4(s1)	! block 4
	lw	t0, 16(s0)	! block 4
	flw	f2, 4(t0)	! block 4
	fmul	f1, f1, f2	! block 4
	fneg	f4, f1	! block 4
	flw	f1, 8(s1)	! block 4
	lw	t0, 16(s0)	! block 4
	flw	f2, 8(t0)	! block 4
	fmul	f1, f1, f2	! block 4
	fneg	f5, f1	! block 4
	fsw	f0, 0(a0)	! block 4
	lw	t0, 12(s0)	! block 4
	bne	t0, zero, beq_else.20410	
	fsw	f6, 4(a0)	! block 5
	fsw	f4, 8(a0)	! block 5
	fsw	f5, 12(a0)	! block 5
	jal	zero, beq_cont.20411	
beq_else.20410:
	flw	f1, 8(s1)	! block 6
	lw	t0, 36(s0)	! block 6
	flw	f2, 4(t0)	! block 6
	fmul	f1, f1, f2	! block 6
	flw	f2, 4(s1)	! block 6
	lw	t0, 36(s0)	! block 6
	flw	f3, 8(t0)	! block 6
	fmul	f2, f2, f3	! block 6
	fadd	f1, f1, f2	! block 6
	fhalf	f1, f1	! block 6
	fsub	f1, f6, f1	! block 6
	fsw	f1, 4(a0)	! block 6
	flw	f1, 8(s1)	! block 6
	lw	t0, 36(s0)	! block 6
	flw	f2, 0(t0)	! block 6
	fmul	f1, f1, f2	! block 6
	flw	f2, 0(s1)	! block 6
	lw	t0, 36(s0)	! block 6
	flw	f3, 8(t0)	! block 6
	fmul	f2, f2, f3	! block 6
	fadd	f1, f1, f2	! block 6
	fhalf	f1, f1	! block 6
	fsub	f1, f4, f1	! block 6
	fsw	f1, 8(a0)	! block 6
	flw	f1, 4(s1)	! block 6
	lw	t0, 36(s0)	! block 6
	flw	f2, 0(t0)	! block 6
	fmul	f1, f1, f2	! block 6
	flw	f2, 0(s1)	! block 6
	lw	t0, 36(s0)	! block 6
	flw	f3, 4(t0)	! block 6
	fmul	f2, f2, f3	! block 6
	fadd	f1, f1, f2	! block 6
	fhalf	f1, f1	! block 6
	fsub	f1, f5, f1	! block 6
	fsw	f1, 12(a0)	! block 6
beq_cont.20411:
	fiszero	t0, f0	! block 7
	bne	t0, zero, beq_else.20412	
	la	tmp, l.14329	
	flw	f1, 0(tmp)	! block 8
	finv	f0, f0	! block 8
	fmul	f0, f1, f0	! block 8
	fsw	f0, 16(a0)	! block 8
	jal	zero, beq_cont.20413	
beq_else.20412:
beq_cont.20413:
	lw	s0, -4(sp)	! block 10
	lw	s1, -8(sp)	! block 10
	ret
setup_startp_constants.2776:
	lw	t1, 4(a6)	! block 1
loop.14907:
	blt	a1, zero, bge_else.20414	
	slli	t0, a1, 2	! block 3
	add	t0, t1, t0	! block 3
	lw	t4, 0(t0)	! block 3
	lw	t2, 40(t4)	! block 3
	lw	t3, 4(t4)	! block 3
	flw	f1, 0(a0)	! block 3
	lw	t0, 20(t4)	! block 3
	flw	f0, 0(t0)	! block 3
	fsub	f0, f1, f0	! block 3
	fsw	f0, 0(t2)	! block 3
	flw	f1, 4(a0)	! block 3
	lw	t0, 20(t4)	! block 3
	flw	f0, 4(t0)	! block 3
	fsub	f0, f1, f0	! block 3
	fsw	f0, 4(t2)	! block 3
	flw	f1, 8(a0)	! block 3
	lw	t0, 20(t4)	! block 3
	flw	f0, 8(t0)	! block 3
	fsub	f0, f1, f0	! block 3
	fsw	f0, 8(t2)	! block 3
	li	t0, 2	! block 3
	bne	t3, t0, beq_else.20415	
	lw	t0, 16(t4)	! block 5
	flw	f1, 0(t2)	! block 5
	flw	f3, 4(t2)	! block 5
	flw	f2, 8(t2)	! block 5
	flw	f0, 0(t0)	! block 5
	fmul	f1, f1, f0	! block 5
	flw	f0, 4(t0)	! block 5
	fmul	f0, f3, f0	! block 5
	fadd	f1, f1, f0	! block 5
	flw	f0, 8(t0)	! block 5
	fmul	f0, f2, f0	! block 5
	fadd	f0, f1, f0	! block 5
	fsw	f0, 12(t2)	! block 5
	jal	zero, beq_cont.20416	
beq_else.20415:
	blt	t0, t3, bge_else.20417	
	jal	zero, bge_cont.20418	
bge_else.20417:
	flw	f3, 0(t2)	! block 8
	flw	f4, 4(t2)	! block 8
	flw	f5, 8(t2)	! block 8
	fsqr	f1, f3	! block 8
	lw	t0, 16(t4)	! block 8
	flw	f0, 0(t0)	! block 8
	fmul	f2, f1, f0	! block 8
	fsqr	f1, f4	! block 8
	lw	t0, 16(t4)	! block 8
	flw	f0, 4(t0)	! block 8
	fmul	f0, f1, f0	! block 8
	fadd	f2, f2, f0	! block 8
	fsqr	f1, f5	! block 8
	lw	t0, 16(t4)	! block 8
	flw	f0, 8(t0)	! block 8
	fmul	f0, f1, f0	! block 8
	fadd	f0, f2, f0	! block 8
	lw	t0, 12(t4)	! block 8
	bne	t0, zero, beq_else.20419	
	jal	zero, beq_cont.20420	
beq_else.20419:
	fmul	f2, f4, f5	! block 10
	lw	t0, 36(t4)	! block 10
	flw	f1, 0(t0)	! block 10
	fmul	f1, f2, f1	! block 10
	fadd	f2, f1, f0	! block 10
	fmul	f1, f3, f5	! block 10
	lw	t0, 36(t4)	! block 10
	flw	f0, 4(t0)	! block 10
	fmul	f0, f1, f0	! block 10
	fadd	f2, f2, f0	! block 10
	fmul	f1, f3, f4	! block 10
	lw	t0, 36(t4)	! block 10
	flw	f0, 8(t0)	! block 10
	fmul	f0, f1, f0	! block 10
	fadd	f0, f2, f0	! block 10
beq_cont.20420:
	li	t0, 3	! block 11
	bne	t3, t0, beq_else.20421	
	la	tmp, l.14329	
	flw	f1, 0(tmp)	! block 12
	fsub	f0, f0, f1	! block 12
	jal	zero, beq_cont.20422	
beq_else.20421:
beq_cont.20422:
	fsw	f0, 12(t2)	! block 14
bge_cont.20418:
beq_cont.20416:
	subi	a1, a1, 1	! block 16
	beq zero, zero, 	loop.14907
bge_else.20414:
	ret
is_outside.2796:
	sw	s0, -4(sp)	! block 1
	mv	s0, a0	! block 1
	lw	t0, 20(s0)	! block 1
	flw	f0, 0(t0)	! block 1
	fsub	f8, f8, f0	! block 1
	lw	t0, 20(s0)	! block 1
	li	t1, 1	! block 1
	flw	f0, 4(t0)	! block 1
	fsub	f9, f9, f0	! block 1
	lw	t2, 20(s0)	! block 1
	li	t0, 2	! block 1
	flw	f0, 8(t2)	! block 1
	fsub	f10, f10, f0	! block 1
	lw	t2, 4(s0)	! block 1
	bne	t2, t1, beq_else.20423	
	fabs	f0, f8	! block 2
	lw	t0, 16(s0)	! block 2
	flw	f1, 0(t0)	! block 2
	fless	t0, f0, f1	! block 2
	bne	t0, zero, beq_else.20424	
	li	t0, 0	! block 4
	jal	zero, beq_cont.20425	
beq_else.20424:
	fabs	f0, f9	! block 5
	lw	t0, 16(s0)	! block 5
	flw	f1, 4(t0)	! block 5
	fless	t0, f0, f1	! block 5
	bne	t0, zero, beq_else.20426	
	li	t0, 0	! block 6
	jal	zero, beq_cont.20427	
beq_else.20426:
	fabs	f0, f10	! block 7
	lw	t0, 16(s0)	! block 7
	flw	f1, 8(t0)	! block 7
	fless	t0, f0, f1	! block 7
beq_cont.20427:
beq_cont.20425:
	bne	t0, zero, beq_else.20428	
	lw	t0, 24(s0)	! block 10
	lw	s0, -4(sp)	! block 10
	xori	a0, t0, 1	! block 10
	ret
beq_else.20428:
	lw	a0, 24(s0)	! block 11
	lw	s0, -4(sp)	! block 11
	ret
beq_else.20423:
	bne	t2, t0, beq_else.20429	
	lw	t0, 16(s0)	! block 12
	flw	f0, 0(t0)	! block 12
	fmul	f0, f0, f8	! block 12
	flw	f1, 4(t0)	! block 12
	fmul	f1, f1, f9	! block 12
	fadd	f0, f0, f1	! block 12
	flw	f1, 8(t0)	! block 12
	fmul	f1, f1, f10	! block 12
	fadd	f0, f0, f1	! block 12
	lw	t1, 24(s0)	! block 12
	fisneg	t0, f0	! block 12
	xor	t0, t1, t0	! block 12
	lw	s0, -4(sp)	! block 12
	xori	a0, t0, 1	! block 12
	ret
beq_else.20429:
	mv	a0, s0	! block 13
	subi	sp, sp, 8	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, quadratic.2699	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 8	! block 13
	lw	t1, 4(s0)	! block 13
	li	t0, 3	! block 13
	bne	t1, t0, beq_else.20430	
	la	tmp, l.14329	
	flw	f0, 0(tmp)	! block 14
	fsub	f8, f8, f0	! block 14
	jal	zero, beq_cont.20431	
beq_else.20430:
beq_cont.20431:
	lw	t1, 24(s0)	! block 16
	fisneg	t0, f8	! block 16
	xor	t0, t1, t0	! block 16
	lw	s0, -4(sp)	! block 16
	xori	a0, t0, 1	! block 16
	ret
shadow_check_and_group.2807:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	sw	s3, -16(sp)	! block 1
	sw	s4, -20(sp)	! block 1
	sw	s5, -24(sp)	! block 1
	sw	s6, -28(sp)	! block 1
	fsw	f20, -32(sp)	! block 1
	fsw	f21, -36(sp)	! block 1
	fsw	f22, -40(sp)	! block 1
	lw	t0, 32(a6)	! block 1
	sw	t0, -44(sp)	! block 1
	lw	t0, 28(a6)	! block 1
	sw	t0, -48(sp)	! block 1
	lw	t0, 24(a6)	! block 1
	sw	t0, -52(sp)	! block 1
	lw	t0, 20(a6)	! block 1
	sw	t0, -56(sp)	! block 1
	lw	s5, 16(a6)	! block 1
	lw	s4, 12(a6)	! block 1
	lw	s3, 8(a6)	! block 1
	lw	t0, 4(a6)	! block 1
	sw	t0, -60(sp)	! block 1
	mv	s2, a0	! block 1
	mv	s0, a1	! block 1
loop.14950:
	slli	t0, s2, 2	! block 2
	add	t0, s0, t0	! block 2
	lw	s1, 0(t0)	! block 2
	li	t0, -1	! block 2
	bne	s1, t0, beq_else.20432	
	lw	s0, -4(sp)	! block 3
	lw	s1, -8(sp)	! block 3
	lw	s2, -12(sp)	! block 3
	lw	s3, -16(sp)	! block 3
	lw	s4, -20(sp)	! block 3
	lw	s5, -24(sp)	! block 3
	lw	s6, -28(sp)	! block 3
	flw	f20, -32(sp)	! block 3
	flw	f21, -36(sp)	! block 3
	flw	f22, -40(sp)	! block 3
	li	a0, 0	! block 3
	ret
beq_else.20432:
	slli	t0, s1, 2	! block 4
	add	t0, s5, t0	! block 4
	lw	a0, 0(t0)	! block 4
	flw	f0, 0(s3)	! block 4
	lw	t0, 20(a0)	! block 4
	flw	f1, 0(t0)	! block 4
	fsub	f8, f0, f1	! block 4
	li	t1, 1	! block 4
	flw	f0, 4(s3)	! block 4
	lw	t0, 20(a0)	! block 4
	flw	f1, 4(t0)	! block 4
	fsub	f9, f0, f1	! block 4
	li	t2, 2	! block 4
	flw	f0, 8(s3)	! block 4
	lw	t0, 20(a0)	! block 4
	flw	f1, 8(t0)	! block 4
	fsub	f10, f0, f1	! block 4
	slli	t3, s1, 2	! block 4
	lw	t0, -60(sp)	! block 4
	add	t0, t0, t3	! block 4
	lw	a2, 0(t0)	! block 4
	lw	t0, 4(a0)	! block 4
	bne	t0, t1, beq_else.20433	
	lw	a6, -52(sp)	! block 5
	lw	a1, -44(sp)	! block 5
	subi	sp, sp, 64	! block 5
	sw	ra, 0(sp)	! block 5
	lw	tmp, 0(a6)	! block 5
	jalr	ra, tmp, 0	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 64	! block 5
	jal	zero, beq_cont.20434	
beq_else.20433:
	bne	t0, t2, beq_else.20435	
	flw	f0, 0(a2)	! block 7
	fisneg	t0, f0	! block 7
	bne	t0, zero, beq_else.20437	
	li	a0, 0	! block 9
	jal	zero, beq_cont.20438	
beq_else.20437:
	flw	f0, 4(a2)	! block 10
	fmul	f0, f0, f8	! block 10
	flw	f1, 8(a2)	! block 10
	fmul	f1, f1, f9	! block 10
	fadd	f0, f0, f1	! block 10
	flw	f1, 12(a2)	! block 10
	fmul	f1, f1, f10	! block 10
	fadd	f0, f0, f1	! block 10
	lw	t0, -56(sp)	! block 10
	fsw	f0, 0(t0)	! block 10
	li	a0, 1	! block 10
beq_cont.20438:
	jal	zero, beq_cont.20436	
beq_else.20435:
	lw	a6, -48(sp)	! block 8
	mv	a1, a2	! block 8
	subi	sp, sp, 64	! block 8
	sw	ra, 0(sp)	! block 8
	lw	tmp, 0(a6)	! block 8
	jalr	ra, tmp, 0	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 64	! block 8
beq_cont.20436:
beq_cont.20434:
	lw	t0, -56(sp)	! block 13
	flw	f1, 0(t0)	! block 13
	bne	a0, zero, beq_else.20439	
	li	t0, 0	! block 14
	jal	zero, beq_cont.20440	
beq_else.20439:
	la	tmp, l.14977	
	flw	f0, 0(tmp)	! block 15
	fless	t0, f1, f0	! block 15
beq_cont.20440:
	bne	t0, zero, beq_else.20441	
	slli	t0, s1, 2	! block 17
	add	t0, s5, t0	! block 17
	lw	t0, 0(t0)	! block 17
	lw	t0, 24(t0)	! block 17
	bne	t0, zero, beq_else.20442	
	lw	s0, -4(sp)	! block 19
	lw	s1, -8(sp)	! block 19
	lw	s2, -12(sp)	! block 19
	lw	s3, -16(sp)	! block 19
	lw	s4, -20(sp)	! block 19
	lw	s5, -24(sp)	! block 19
	lw	s6, -28(sp)	! block 19
	flw	f20, -32(sp)	! block 19
	flw	f21, -36(sp)	! block 19
	flw	f22, -40(sp)	! block 19
	li	a0, 0	! block 19
	ret
beq_else.20442:
	addi	t1, s2, 1	! block 20
	mv	t0, s0	! block 20
	mv	s2, t1	! block 20
	mv	s0, t0	! block 20
	beq zero, zero, 	loop.14950
beq_else.20441:
	la	tmp, l.14978	
	flw	f0, 0(tmp)	! block 18
	fadd	f2, f0, f1	! block 18
	flw	f0, 0(s4)	! block 18
	fmul	f0, f0, f2	! block 18
	flw	f1, 0(s3)	! block 18
	fadd	f22, f0, f1	! block 18
	flw	f0, 4(s4)	! block 18
	fmul	f0, f0, f2	! block 18
	flw	f1, 4(s3)	! block 18
	fadd	f21, f0, f1	! block 18
	flw	f0, 8(s4)	! block 18
	fmul	f0, f0, f2	! block 18
	flw	f1, 8(s3)	! block 18
	fadd	f20, f0, f1	! block 18
	li	s6, 0	! block 18
	mv	s1, s0	! block 18
loop.14985:
	slli	t0, s6, 2	! block 21
	add	t0, s1, t0	! block 21
	lw	t1, 0(t0)	! block 21
	li	t0, -1	! block 21
	bne	t1, t0, beq_else.20443	
	li	t0, 1	! block 22
	jal	zero, beq_cont.20444	
beq_else.20443:
	slli	t0, t1, 2	! block 23
	add	t0, s5, t0	! block 23
	lw	a0, 0(t0)	! block 23
	fmv	f8, f22	! block 23
	fmv	f9, f21	! block 23
	fmv	f10, f20	! block 23
	subi	sp, sp, 64	! block 23
	sw	ra, 0(sp)	! block 23
	jal	ra, is_outside.2796	! block 23
	lw	ra, 0(sp)	! block 23
	addi	sp, sp, 64	! block 23
	bne	a0, zero, beq_else.20445	
	addi	t1, s6, 1	! block 24
	mv	t0, s1	! block 24
	mv	s6, t1	! block 24
	mv	s1, t0	! block 24
	beq zero, zero, 	loop.14985
	jal	zero, beq_cont.20446	
beq_else.20445:
	li	t0, 0	! block 25
beq_cont.20446:
beq_cont.20444:
	bne	t0, zero, beq_else.20447	
	addi	t1, s2, 1	! block 29
	mv	t0, s0	! block 29
	mv	s2, t1	! block 29
	mv	s0, t0	! block 29
	beq zero, zero, 	loop.14950
beq_else.20447:
	lw	s0, -4(sp)	! block 30
	lw	s1, -8(sp)	! block 30
	lw	s2, -12(sp)	! block 30
	lw	s3, -16(sp)	! block 30
	lw	s4, -20(sp)	! block 30
	lw	s5, -24(sp)	! block 30
	lw	s6, -28(sp)	! block 30
	flw	f20, -32(sp)	! block 30
	flw	f21, -36(sp)	! block 30
	flw	f22, -40(sp)	! block 30
	li	a0, 1	! block 30
	ret
shadow_check_one_or_matrix.2813:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	sw	s3, -16(sp)	! block 1
	sw	s4, -20(sp)	! block 1
	sw	s5, -24(sp)	! block 1
	sw	s6, -28(sp)	! block 1
	sw	s7, -32(sp)	! block 1
	sw	s8, -36(sp)	! block 1
	sw	s9, -40(sp)	! block 1
	lw	t0, 36(a6)	! block 1
	sw	t0, -44(sp)	! block 1
	lw	t0, 32(a6)	! block 1
	sw	t0, -48(sp)	! block 1
	lw	t0, 28(a6)	! block 1
	sw	t0, -52(sp)	! block 1
	lw	s6, 24(a6)	! block 1
	lw	s8, 20(a6)	! block 1
	lw	t0, 16(a6)	! block 1
	sw	t0, -56(sp)	! block 1
	lw	s1, 12(a6)	! block 1
	lw	t0, 8(a6)	! block 1
	sw	t0, -60(sp)	! block 1
	lw	s9, 4(a6)	! block 1
	mv	s2, a0	! block 1
	mv	s5, a1	! block 1
loop.15002:
	slli	t0, s2, 2	! block 2
	add	t0, s5, t0	! block 2
	lw	s0, 0(t0)	! block 2
	lw	t3, 0(s0)	! block 2
	li	t0, -1	! block 2
	bne	t3, t0, beq_else.20448	
	lw	s0, -4(sp)	! block 3
	lw	s1, -8(sp)	! block 3
	lw	s2, -12(sp)	! block 3
	lw	s3, -16(sp)	! block 3
	lw	s4, -20(sp)	! block 3
	lw	s5, -24(sp)	! block 3
	lw	s6, -28(sp)	! block 3
	lw	s7, -32(sp)	! block 3
	lw	s8, -36(sp)	! block 3
	lw	s9, -40(sp)	! block 3
	li	a0, 0	! block 3
	ret
beq_else.20448:
	li	t0, 99	! block 4
	bne	t3, t0, beq_else.20449	
	li	t0, 1	! block 5
	jal	zero, beq_cont.20450	
beq_else.20449:
	slli	t1, t3, 2	! block 6
	lw	t0, -56(sp)	! block 6
	add	t0, t0, t1	! block 6
	lw	a0, 0(t0)	! block 6
	flw	f0, 0(s1)	! block 6
	lw	t0, 20(a0)	! block 6
	flw	f1, 0(t0)	! block 6
	fsub	f8, f0, f1	! block 6
	li	t1, 1	! block 6
	flw	f0, 4(s1)	! block 6
	lw	t0, 20(a0)	! block 6
	flw	f1, 4(t0)	! block 6
	fsub	f9, f0, f1	! block 6
	li	t2, 2	! block 6
	flw	f0, 8(s1)	! block 6
	lw	t0, 20(a0)	! block 6
	flw	f1, 8(t0)	! block 6
	fsub	f10, f0, f1	! block 6
	slli	t3, t3, 2	! block 6
	lw	t0, -60(sp)	! block 6
	add	t0, t0, t3	! block 6
	lw	a2, 0(t0)	! block 6
	lw	t0, 4(a0)	! block 6
	bne	t0, t1, beq_else.20451	
	lw	a6, -52(sp)	! block 7
	lw	a1, -44(sp)	! block 7
	subi	sp, sp, 64	! block 7
	sw	ra, 0(sp)	! block 7
	lw	tmp, 0(a6)	! block 7
	jalr	ra, tmp, 0	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 64	! block 7
	jal	zero, beq_cont.20452	
beq_else.20451:
	bne	t0, t2, beq_else.20453	
	flw	f0, 0(a2)	! block 9
	fisneg	t0, f0	! block 9
	bne	t0, zero, beq_else.20455	
	li	a0, 0	! block 11
	jal	zero, beq_cont.20456	
beq_else.20455:
	flw	f0, 4(a2)	! block 12
	fmul	f0, f0, f8	! block 12
	flw	f1, 8(a2)	! block 12
	fmul	f1, f1, f9	! block 12
	fadd	f0, f0, f1	! block 12
	flw	f1, 12(a2)	! block 12
	fmul	f1, f1, f10	! block 12
	fadd	f0, f0, f1	! block 12
	fsw	f0, 0(s6)	! block 12
	li	a0, 1	! block 12
beq_cont.20456:
	jal	zero, beq_cont.20454	
beq_else.20453:
	lw	a6, -48(sp)	! block 10
	mv	a1, a2	! block 10
	subi	sp, sp, 64	! block 10
	sw	ra, 0(sp)	! block 10
	lw	tmp, 0(a6)	! block 10
	jalr	ra, tmp, 0	! block 10
	lw	ra, 0(sp)	! block 10
	addi	sp, sp, 64	! block 10
beq_cont.20454:
beq_cont.20452:
	bne	a0, zero, beq_else.20457	
	li	t0, 0	! block 16
	jal	zero, beq_cont.20458	
beq_else.20457:
	flw	f0, 0(s6)	! block 17
	la	tmp, l.15030	
	flw	f1, 0(tmp)	! block 17
	fless	t0, f0, f1	! block 17
	li	s7, 0	! block 17
	bne	t0, zero, beq_else.20459	
	li	t0, 0	! block 18
	jal	zero, beq_cont.20460	
beq_else.20459:
	li	s3, 1	! block 19
	mv	s4, s0	! block 19
loop.15031:
	slli	t0, s3, 2	! block 20
	add	t0, s4, t0	! block 20
	lw	t1, 0(t0)	! block 20
	li	t0, -1	! block 20
	bne	t1, t0, beq_else.20461	
	li	t0, 0	! block 21
	jal	zero, beq_cont.20462	
beq_else.20461:
	slli	t0, t1, 2	! block 22
	add	t0, s9, t0	! block 22
	lw	a1, 0(t0)	! block 22
	mv	a6, s8	! block 22
	mv	a0, s7	! block 22
	subi	sp, sp, 64	! block 22
	sw	ra, 0(sp)	! block 22
	lw	tmp, 0(a6)	! block 22
	jalr	ra, tmp, 0	! block 22
	lw	ra, 0(sp)	! block 22
	addi	sp, sp, 64	! block 22
	bne	a0, zero, beq_else.20463	
	addi	t1, s3, 1	! block 23
	mv	t0, s4	! block 23
	mv	s3, t1	! block 23
	mv	s4, t0	! block 23
	beq zero, zero, 	loop.15031
	jal	zero, beq_cont.20464	
beq_else.20463:
	li	t0, 1	! block 24
beq_cont.20464:
beq_cont.20462:
	bne	t0, zero, beq_else.20465	
	li	t0, 0	! block 28
	jal	zero, beq_cont.20466	
beq_else.20465:
	li	t0, 1	! block 29
beq_cont.20466:
beq_cont.20460:
beq_cont.20458:
beq_cont.20450:
	li	s3, 0	! block 33
	bne	t0, zero, beq_else.20467	
	addi	t1, s2, 1	! block 34
	mv	t0, s5	! block 34
	mv	s2, t1	! block 34
	mv	s5, t0	! block 34
	beq zero, zero, 	loop.15002
beq_else.20467:
	li	s4, 1	! block 35
loop.15038:
	slli	t0, s4, 2	! block 36
	add	t0, s0, t0	! block 36
	lw	t1, 0(t0)	! block 36
	li	t0, -1	! block 36
	bne	t1, t0, beq_else.20468	
	li	t0, 0	! block 37
	jal	zero, beq_cont.20469	
beq_else.20468:
	slli	t0, t1, 2	! block 38
	add	t0, s9, t0	! block 38
	lw	a1, 0(t0)	! block 38
	mv	a6, s8	! block 38
	mv	a0, s3	! block 38
	subi	sp, sp, 64	! block 38
	sw	ra, 0(sp)	! block 38
	lw	tmp, 0(a6)	! block 38
	jalr	ra, tmp, 0	! block 38
	lw	ra, 0(sp)	! block 38
	addi	sp, sp, 64	! block 38
	bne	a0, zero, beq_else.20470	
	addi	t1, s4, 1	! block 39
	mv	t0, s0	! block 39
	mv	s4, t1	! block 39
	mv	s0, t0	! block 39
	beq zero, zero, 	loop.15038
	jal	zero, beq_cont.20471	
beq_else.20470:
	li	t0, 1	! block 40
beq_cont.20471:
beq_cont.20469:
	bne	t0, zero, beq_else.20472	
	addi	t1, s2, 1	! block 44
	mv	t0, s5	! block 44
	mv	s2, t1	! block 44
	mv	s5, t0	! block 44
	beq zero, zero, 	loop.15002
beq_else.20472:
	lw	s0, -4(sp)	! block 45
	lw	s1, -8(sp)	! block 45
	lw	s2, -12(sp)	! block 45
	lw	s3, -16(sp)	! block 45
	lw	s4, -20(sp)	! block 45
	lw	s5, -24(sp)	! block 45
	lw	s6, -28(sp)	! block 45
	lw	s7, -32(sp)	! block 45
	lw	s8, -36(sp)	! block 45
	lw	s9, -40(sp)	! block 45
	li	a0, 1	! block 45
	ret
solve_each_element.2816:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	sw	s3, -16(sp)	! block 1
	sw	s4, -20(sp)	! block 1
	sw	s5, -24(sp)	! block 1
	sw	s6, -28(sp)	! block 1
	sw	s7, -32(sp)	! block 1
	sw	s8, -36(sp)	! block 1
	sw	s9, -40(sp)	! block 1
	sw	s10, -44(sp)	! block 1
	fsw	f20, -48(sp)	! block 1
	fsw	f21, -52(sp)	! block 1
	fsw	f22, -56(sp)	! block 1
	fsw	f23, -60(sp)	! block 1
	fsw	f24, -64(sp)	! block 1
	fsw	f25, -68(sp)	! block 1
	fsw	f26, -72(sp)	! block 1
	lw	t0, 40(a6)	! block 1
	sw	t0, -76(sp)	! block 1
	lw	s5, 36(a6)	! block 1
	lw	t0, 32(a6)	! block 1
	sw	t0, -80(sp)	! block 1
	lw	t0, 28(a6)	! block 1
	sw	t0, -84(sp)	! block 1
	lw	s8, 24(a6)	! block 1
	lw	t0, 20(a6)	! block 1
	sw	t0, -88(sp)	! block 1
	lw	s9, 16(a6)	! block 1
	lw	t0, 12(a6)	! block 1
	sw	t0, -92(sp)	! block 1
	lw	s10, 8(a6)	! block 1
	lw	t0, 4(a6)	! block 1
	sw	t0, -96(sp)	! block 1
	mv	s2, a0	! block 1
	mv	s0, a1	! block 1
	mv	s1, a2	! block 1
loop.15049:
	slli	t0, s2, 2	! block 2
	add	t0, s0, t0	! block 2
	lw	s3, 0(t0)	! block 2
	li	t0, -1	! block 2
	bne	s3, t0, beq_else.20473	
	lw	s0, -4(sp)	! block 3
	lw	s1, -8(sp)	! block 3
	lw	s2, -12(sp)	! block 3
	lw	s3, -16(sp)	! block 3
	lw	s4, -20(sp)	! block 3
	lw	s5, -24(sp)	! block 3
	lw	s6, -28(sp)	! block 3
	lw	s7, -32(sp)	! block 3
	lw	s8, -36(sp)	! block 3
	lw	s9, -40(sp)	! block 3
	lw	s10, -44(sp)	! block 3
	flw	f20, -48(sp)	! block 3
	flw	f21, -52(sp)	! block 3
	flw	f22, -56(sp)	! block 3
	flw	f23, -60(sp)	! block 3
	flw	f24, -64(sp)	! block 3
	flw	f25, -68(sp)	! block 3
	flw	f26, -72(sp)	! block 3
	ret
beq_else.20473:
	slli	t0, s3, 2	! block 4
	add	t0, s9, t0	! block 4
	lw	s4, 0(t0)	! block 4
	li	a2, 0	! block 4
	flw	f0, 0(s5)	! block 4
	lw	t0, 20(s4)	! block 4
	flw	f1, 0(t0)	! block 4
	fsub	f22, f0, f1	! block 4
	li	a3, 1	! block 4
	flw	f0, 4(s5)	! block 4
	lw	t0, 20(s4)	! block 4
	flw	f1, 4(t0)	! block 4
	fsub	f21, f0, f1	! block 4
	li	a4, 2	! block 4
	flw	f0, 8(s5)	! block 4
	lw	t0, 20(s4)	! block 4
	flw	f1, 8(t0)	! block 4
	fsub	f20, f0, f1	! block 4
	lw	t0, 4(s4)	! block 4
	bne	t0, a3, beq_else.20474	
	mv	a6, s8	! block 5
	mv	a0, s4	! block 5
	mv	a1, s1	! block 5
	fmv	f8, f22	! block 5
	fmv	f9, f21	! block 5
	fmv	f10, f20	! block 5
	subi	sp, sp, 104	! block 5
	sw	ra, 0(sp)	! block 5
	lw	tmp, 0(a6)	! block 5
	jalr	ra, tmp, 0	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 104	! block 5
	li	a4, 0	! block 5
	bne	a0, zero, beq_else.20476	
	li	a2, 1	! block 7
	li	a3, 2	! block 7
	mv	a6, s8	! block 7
	mv	a0, s4	! block 7
	mv	a1, s1	! block 7
	fmv	f8, f21	! block 7
	fmv	f9, f20	! block 7
	fmv	f10, f22	! block 7
	subi	sp, sp, 104	! block 7
	sw	ra, 0(sp)	! block 7
	lw	tmp, 0(a6)	! block 7
	jalr	ra, tmp, 0	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 104	! block 7
	li	a3, 0	! block 7
	bne	a0, zero, beq_else.20478	
	li	a2, 2	! block 9
	li	a4, 1	! block 9
	mv	a6, s8	! block 9
	mv	a0, s4	! block 9
	mv	a1, s1	! block 9
	fmv	f8, f20	! block 9
	fmv	f9, f22	! block 9
	fmv	f10, f21	! block 9
	subi	sp, sp, 104	! block 9
	sw	ra, 0(sp)	! block 9
	lw	tmp, 0(a6)	! block 9
	jalr	ra, tmp, 0	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 104	! block 9
	bne	a0, zero, beq_else.20480	
	li	s6, 0	! block 11
	jal	zero, beq_cont.20481	
beq_else.20480:
	li	s6, 3	! block 12
beq_cont.20481:
	jal	zero, beq_cont.20479	
beq_else.20478:
	li	s6, 2	! block 10
beq_cont.20479:
	jal	zero, beq_cont.20477	
beq_else.20476:
	li	s6, 1	! block 8
beq_cont.20477:
	jal	zero, beq_cont.20475	
beq_else.20474:
	bne	t0, a4, beq_else.20482	
	lw	a6, -80(sp)	! block 16
	mv	a0, s4	! block 16
	mv	a1, s1	! block 16
	fmv	f8, f22	! block 16
	fmv	f9, f21	! block 16
	fmv	f10, f20	! block 16
	subi	sp, sp, 104	! block 16
	sw	ra, 0(sp)	! block 16
	lw	tmp, 0(a6)	! block 16
	jalr	ra, tmp, 0	! block 16
	lw	ra, 0(sp)	! block 16
	addi	sp, sp, 104	! block 16
	mv	s6, a0	! block 16
	jal	zero, beq_cont.20483	
beq_else.20482:
	lw	a6, -84(sp)	! block 17
	mv	a0, s4	! block 17
	mv	a1, s1	! block 17
	fmv	f8, f22	! block 17
	fmv	f9, f21	! block 17
	fmv	f10, f20	! block 17
	subi	sp, sp, 104	! block 17
	sw	ra, 0(sp)	! block 17
	lw	tmp, 0(a6)	! block 17
	jalr	ra, tmp, 0	! block 17
	lw	ra, 0(sp)	! block 17
	addi	sp, sp, 104	! block 17
	mv	s6, a0	! block 17
beq_cont.20483:
beq_cont.20475:
	bne	s6, zero, beq_else.20484	
	slli	t0, s3, 2	! block 20
	add	t0, s9, t0	! block 20
	lw	t0, 0(t0)	! block 20
	lw	t0, 24(t0)	! block 20
	bne	t0, zero, beq_else.20485	
	lw	s0, -4(sp)	! block 22
	lw	s1, -8(sp)	! block 22
	lw	s2, -12(sp)	! block 22
	lw	s3, -16(sp)	! block 22
	lw	s4, -20(sp)	! block 22
	lw	s5, -24(sp)	! block 22
	lw	s6, -28(sp)	! block 22
	lw	s7, -32(sp)	! block 22
	lw	s8, -36(sp)	! block 22
	lw	s9, -40(sp)	! block 22
	lw	s10, -44(sp)	! block 22
	flw	f20, -48(sp)	! block 22
	flw	f21, -52(sp)	! block 22
	flw	f22, -56(sp)	! block 22
	flw	f23, -60(sp)	! block 22
	flw	f24, -64(sp)	! block 22
	flw	f25, -68(sp)	! block 22
	flw	f26, -72(sp)	! block 22
	ret
beq_else.20485:
	addi	t2, s2, 1	! block 23
	mv	t1, s0	! block 23
	mv	t0, s1	! block 23
	mv	s2, t2	! block 23
	mv	s0, t1	! block 23
	mv	s1, t0	! block 23
	beq zero, zero, 	loop.15049
beq_else.20484:
	lw	t0, -88(sp)	! block 21
	flw	f1, 0(t0)	! block 21
	la	tmp, l.14369	
	flw	f0, 0(tmp)	! block 21
	fless	t0, f0, f1	! block 21
	bne	t0, zero, beq_else.20486	
	jal	zero, beq_cont.20487	
beq_else.20486:
	lw	t0, -76(sp)	! block 25
	flw	f0, 0(t0)	! block 25
	fless	t0, f1, f0	! block 25
	bne	t0, zero, beq_else.20488	
	jal	zero, beq_cont.20489	
beq_else.20488:
	la	tmp, l.14978	
	flw	f0, 0(tmp)	! block 27
	fadd	f26, f0, f1	! block 27
	flw	f0, 0(s1)	! block 27
	fmul	f0, f0, f26	! block 27
	flw	f1, 0(s5)	! block 27
	fadd	f23, f0, f1	! block 27
	flw	f0, 4(s1)	! block 27
	fmul	f0, f0, f26	! block 27
	flw	f1, 4(s5)	! block 27
	fadd	f24, f0, f1	! block 27
	flw	f0, 8(s1)	! block 27
	fmul	f0, f0, f26	! block 27
	flw	f1, 8(s5)	! block 27
	fadd	f25, f0, f1	! block 27
	li	s4, 0	! block 27
	mv	s7, s0	! block 27
	fmv	f22, f23	! block 27
	fmv	f21, f24	! block 27
	fmv	f20, f25	! block 27
loop.15100:
	slli	t0, s4, 2	! block 28
	add	t0, s7, t0	! block 28
	lw	t1, 0(t0)	! block 28
	li	t0, -1	! block 28
	bne	t1, t0, beq_else.20490	
	li	t0, 1	! block 29
	jal	zero, beq_cont.20491	
beq_else.20490:
	slli	t0, t1, 2	! block 30
	add	t0, s9, t0	! block 30
	lw	a0, 0(t0)	! block 30
	fmv	f8, f22	! block 30
	fmv	f9, f21	! block 30
	fmv	f10, f20	! block 30
	subi	sp, sp, 104	! block 30
	sw	ra, 0(sp)	! block 30
	jal	ra, is_outside.2796	! block 30
	lw	ra, 0(sp)	! block 30
	addi	sp, sp, 104	! block 30
	bne	a0, zero, beq_else.20492	
	addi	t1, s4, 1	! block 31
	mv	t0, s7	! block 31
	mv	s4, t1	! block 31
	mv	s7, t0	! block 31
	beq zero, zero, 	loop.15100
	jal	zero, beq_cont.20493	
beq_else.20492:
	li	t0, 0	! block 32
beq_cont.20493:
beq_cont.20491:
	bne	t0, zero, beq_else.20494	
	jal	zero, beq_cont.20495	
beq_else.20494:
	lw	t0, -76(sp)	! block 37
	fsw	f26, 0(t0)	! block 37
	fsw	f23, 0(s10)	! block 37
	fsw	f24, 4(s10)	! block 37
	fsw	f25, 8(s10)	! block 37
	lw	t0, -96(sp)	! block 37
	sw	s3, 0(t0)	! block 37
	lw	t0, -92(sp)	! block 37
	sw	s6, 0(t0)	! block 37
beq_cont.20495:
beq_cont.20489:
beq_cont.20487:
	addi	t2, s2, 1	! block 40
	mv	t1, s0	! block 40
	mv	t0, s1	! block 40
	mv	s2, t2	! block 40
	mv	s0, t1	! block 40
	mv	s1, t0	! block 40
	beq zero, zero, 	loop.15049
trace_or_matrix.2824:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	sw	s3, -16(sp)	! block 1
	sw	s4, -20(sp)	! block 1
	sw	s5, -24(sp)	! block 1
	sw	s6, -28(sp)	! block 1
	sw	s7, -32(sp)	! block 1
	sw	s8, -36(sp)	! block 1
	sw	s9, -40(sp)	! block 1
	sw	s10, -44(sp)	! block 1
	fsw	f20, -48(sp)	! block 1
	fsw	f21, -52(sp)	! block 1
	fsw	f22, -56(sp)	! block 1
	lw	t0, 36(a6)	! block 1
	sw	t0, -60(sp)	! block 1
	lw	s6, 32(a6)	! block 1
	lw	t0, 28(a6)	! block 1
	sw	t0, -64(sp)	! block 1
	lw	t0, 24(a6)	! block 1
	sw	t0, -68(sp)	! block 1
	lw	s5, 20(a6)	! block 1
	lw	t0, 16(a6)	! block 1
	sw	t0, -72(sp)	! block 1
	lw	s10, 12(a6)	! block 1
	lw	t0, 8(a6)	! block 1
	sw	t0, -76(sp)	! block 1
	lw	t0, 4(a6)	! block 1
	sw	t0, -80(sp)	! block 1
	mv	s9, a0	! block 1
	mv	s4, a1	! block 1
	mv	s0, a2	! block 1
loop.15125:
	slli	t0, s9, 2	! block 2
	add	t0, s4, t0	! block 2
	lw	s1, 0(t0)	! block 2
	li	s8, 0	! block 2
	lw	t1, 0(s1)	! block 2
	li	s7, -1	! block 2
	bne	t1, s7, beq_else.20496	
	lw	s0, -4(sp)	! block 3
	lw	s1, -8(sp)	! block 3
	lw	s2, -12(sp)	! block 3
	lw	s3, -16(sp)	! block 3
	lw	s4, -20(sp)	! block 3
	lw	s5, -24(sp)	! block 3
	lw	s6, -28(sp)	! block 3
	lw	s7, -32(sp)	! block 3
	lw	s8, -36(sp)	! block 3
	lw	s9, -40(sp)	! block 3
	lw	s10, -44(sp)	! block 3
	flw	f20, -48(sp)	! block 3
	flw	f21, -52(sp)	! block 3
	flw	f22, -56(sp)	! block 3
	ret
beq_else.20496:
	li	t0, 99	! block 4
	bne	t1, t0, beq_else.20497	
	li	s2, 1	! block 5
	mv	s3, s1	! block 5
	mv	s1, s0	! block 5
loop.15180:
	slli	t0, s2, 2	! block 7
	add	t0, s3, t0	! block 7
	lw	t0, 0(t0)	! block 7
	bne	t0, s7, beq_else.20499	
	jal	zero, beq_cont.20500	
beq_else.20499:
	slli	t1, t0, 2	! block 9
	lw	t0, -80(sp)	! block 9
	add	t0, t0, t1	! block 9
	lw	a1, 0(t0)	! block 9
	mv	a6, s10	! block 9
	mv	a0, s8	! block 9
	mv	a2, s1	! block 9
	subi	sp, sp, 88	! block 9
	sw	ra, 0(sp)	! block 9
	lw	tmp, 0(a6)	! block 9
	jalr	ra, tmp, 0	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 88	! block 9
	addi	t2, s2, 1	! block 9
	mv	t1, s3	! block 9
	mv	t0, s1	! block 9
	mv	s2, t2	! block 9
	mv	s3, t1	! block 9
	mv	s1, t0	! block 9
	beq zero, zero, 	loop.15180
beq_cont.20500:
	jal	zero, beq_cont.20498	
beq_else.20497:
	slli	t1, t1, 2	! block 6
	lw	t0, -76(sp)	! block 6
	add	t0, t0, t1	! block 6
	lw	s2, 0(t0)	! block 6
	flw	f0, 0(s6)	! block 6
	lw	t0, 20(s2)	! block 6
	flw	f1, 0(t0)	! block 6
	fsub	f22, f0, f1	! block 6
	li	a3, 1	! block 6
	flw	f0, 4(s6)	! block 6
	lw	t0, 20(s2)	! block 6
	flw	f1, 4(t0)	! block 6
	fsub	f21, f0, f1	! block 6
	li	a4, 2	! block 6
	flw	f0, 8(s6)	! block 6
	lw	t0, 20(s2)	! block 6
	flw	f1, 8(t0)	! block 6
	fsub	f20, f0, f1	! block 6
	lw	t0, 4(s2)	! block 6
	bne	t0, a3, beq_else.20501	
	mv	a6, s5	! block 12
	mv	a0, s2	! block 12
	mv	a1, s0	! block 12
	mv	a2, s8	! block 12
	fmv	f8, f22	! block 12
	fmv	f9, f21	! block 12
	fmv	f10, f20	! block 12
	subi	sp, sp, 88	! block 12
	sw	ra, 0(sp)	! block 12
	lw	tmp, 0(a6)	! block 12
	jalr	ra, tmp, 0	! block 12
	lw	ra, 0(sp)	! block 12
	addi	sp, sp, 88	! block 12
	li	a4, 0	! block 12
	bne	a0, zero, beq_else.20503	
	li	a2, 1	! block 14
	li	a3, 2	! block 14
	mv	a6, s5	! block 14
	mv	a0, s2	! block 14
	mv	a1, s0	! block 14
	fmv	f8, f21	! block 14
	fmv	f9, f20	! block 14
	fmv	f10, f22	! block 14
	subi	sp, sp, 88	! block 14
	sw	ra, 0(sp)	! block 14
	lw	tmp, 0(a6)	! block 14
	jalr	ra, tmp, 0	! block 14
	lw	ra, 0(sp)	! block 14
	addi	sp, sp, 88	! block 14
	li	a3, 0	! block 14
	bne	a0, zero, beq_else.20505	
	li	a2, 2	! block 16
	li	a4, 1	! block 16
	mv	a6, s5	! block 16
	mv	a0, s2	! block 16
	mv	a1, s0	! block 16
	fmv	f8, f20	! block 16
	fmv	f9, f22	! block 16
	fmv	f10, f21	! block 16
	subi	sp, sp, 88	! block 16
	sw	ra, 0(sp)	! block 16
	lw	tmp, 0(a6)	! block 16
	jalr	ra, tmp, 0	! block 16
	lw	ra, 0(sp)	! block 16
	addi	sp, sp, 88	! block 16
	bne	a0, zero, beq_else.20507	
	li	a0, 0	! block 18
	jal	zero, beq_cont.20508	
beq_else.20507:
	li	a0, 3	! block 19
beq_cont.20508:
	jal	zero, beq_cont.20506	
beq_else.20505:
	li	a0, 2	! block 17
beq_cont.20506:
	jal	zero, beq_cont.20504	
beq_else.20503:
	li	a0, 1	! block 15
beq_cont.20504:
	jal	zero, beq_cont.20502	
beq_else.20501:
	bne	t0, a4, beq_else.20509	
	lw	a6, -64(sp)	! block 23
	mv	a0, s2	! block 23
	mv	a1, s0	! block 23
	fmv	f8, f22	! block 23
	fmv	f9, f21	! block 23
	fmv	f10, f20	! block 23
	subi	sp, sp, 88	! block 23
	sw	ra, 0(sp)	! block 23
	lw	tmp, 0(a6)	! block 23
	jalr	ra, tmp, 0	! block 23
	lw	ra, 0(sp)	! block 23
	addi	sp, sp, 88	! block 23
	jal	zero, beq_cont.20510	
beq_else.20509:
	lw	a6, -68(sp)	! block 24
	mv	a0, s2	! block 24
	mv	a1, s0	! block 24
	fmv	f8, f22	! block 24
	fmv	f9, f21	! block 24
	fmv	f10, f20	! block 24
	subi	sp, sp, 88	! block 24
	sw	ra, 0(sp)	! block 24
	lw	tmp, 0(a6)	! block 24
	jalr	ra, tmp, 0	! block 24
	lw	ra, 0(sp)	! block 24
	addi	sp, sp, 88	! block 24
beq_cont.20510:
beq_cont.20502:
	bne	a0, zero, beq_else.20511	
	jal	zero, beq_cont.20512	
beq_else.20511:
	lw	t0, -72(sp)	! block 28
	flw	f1, 0(t0)	! block 28
	lw	t0, -60(sp)	! block 28
	flw	f0, 0(t0)	! block 28
	fless	t0, f1, f0	! block 28
	li	s7, 0	! block 28
	bne	t0, zero, beq_else.20513	
	jal	zero, beq_cont.20514	
beq_else.20513:
	li	s2, 1	! block 30
	mv	s3, s0	! block 30
loop.15171:
	slli	t0, s2, 2	! block 31
	add	t0, s1, t0	! block 31
	lw	t1, 0(t0)	! block 31
	li	t0, -1	! block 31
	bne	t1, t0, beq_else.20515	
	jal	zero, beq_cont.20516	
beq_else.20515:
	slli	t1, t1, 2	! block 33
	lw	t0, -80(sp)	! block 33
	add	t0, t0, t1	! block 33
	lw	a1, 0(t0)	! block 33
	mv	a6, s10	! block 33
	mv	a0, s7	! block 33
	mv	a2, s3	! block 33
	subi	sp, sp, 88	! block 33
	sw	ra, 0(sp)	! block 33
	lw	tmp, 0(a6)	! block 33
	jalr	ra, tmp, 0	! block 33
	lw	ra, 0(sp)	! block 33
	addi	sp, sp, 88	! block 33
	addi	t2, s2, 1	! block 33
	mv	t1, s1	! block 33
	mv	t0, s3	! block 33
	mv	s2, t2	! block 33
	mv	s1, t1	! block 33
	mv	s3, t0	! block 33
	beq zero, zero, 	loop.15171
beq_cont.20516:
beq_cont.20514:
beq_cont.20512:
beq_cont.20498:
	addi	t2, s9, 1	! block 38
	mv	t1, s4	! block 38
	mv	t0, s0	! block 38
	mv	s9, t2	! block 38
	mv	s4, t1	! block 38
	mv	s0, t0	! block 38
	beq zero, zero, 	loop.15125
solve_each_element_fast.2830:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	sw	s3, -16(sp)	! block 1
	sw	s4, -20(sp)	! block 1
	sw	s5, -24(sp)	! block 1
	sw	s6, -28(sp)	! block 1
	sw	s7, -32(sp)	! block 1
	sw	s8, -36(sp)	! block 1
	sw	s9, -40(sp)	! block 1
	sw	s10, -44(sp)	! block 1
	fsw	f20, -48(sp)	! block 1
	fsw	f21, -52(sp)	! block 1
	fsw	f22, -56(sp)	! block 1
	fsw	f23, -60(sp)	! block 1
	fsw	f24, -64(sp)	! block 1
	fsw	f25, -68(sp)	! block 1
	fsw	f26, -72(sp)	! block 1
	lw	s10, 36(a6)	! block 1
	lw	s7, 32(a6)	! block 1
	lw	t0, 28(a6)	! block 1
	sw	t0, -76(sp)	! block 1
	lw	t0, 24(a6)	! block 1
	sw	t0, -80(sp)	! block 1
	lw	t0, 20(a6)	! block 1
	sw	t0, -84(sp)	! block 1
	lw	s8, 16(a6)	! block 1
	lw	t0, 12(a6)	! block 1
	sw	t0, -88(sp)	! block 1
	lw	s9, 8(a6)	! block 1
	lw	t0, 4(a6)	! block 1
	sw	t0, -92(sp)	! block 1
	mv	s3, a0	! block 1
	mv	s0, a1	! block 1
	mv	s1, a2	! block 1
loop.15192:
	lw	s2, 0(s1)	! block 2
	slli	t0, s3, 2	! block 2
	add	t0, s0, t0	! block 2
	lw	s4, 0(t0)	! block 2
	li	t0, -1	! block 2
	bne	s4, t0, beq_else.20517	
	lw	s0, -4(sp)	! block 3
	lw	s1, -8(sp)	! block 3
	lw	s2, -12(sp)	! block 3
	lw	s3, -16(sp)	! block 3
	lw	s4, -20(sp)	! block 3
	lw	s5, -24(sp)	! block 3
	lw	s6, -28(sp)	! block 3
	lw	s7, -32(sp)	! block 3
	lw	s8, -36(sp)	! block 3
	lw	s9, -40(sp)	! block 3
	lw	s10, -44(sp)	! block 3
	flw	f20, -48(sp)	! block 3
	flw	f21, -52(sp)	! block 3
	flw	f22, -56(sp)	! block 3
	flw	f23, -60(sp)	! block 3
	flw	f24, -64(sp)	! block 3
	flw	f25, -68(sp)	! block 3
	flw	f26, -72(sp)	! block 3
	ret
beq_else.20517:
	slli	t0, s4, 2	! block 4
	add	t0, s8, t0	! block 4
	lw	a0, 0(t0)	! block 4
	lw	t0, 40(a0)	! block 4
	flw	f8, 0(t0)	! block 4
	li	t1, 1	! block 4
	flw	f9, 4(t0)	! block 4
	li	t2, 2	! block 4
	flw	f10, 8(t0)	! block 4
	lw	t3, 4(s1)	! block 4
	slli	t4, s4, 2	! block 4
	add	t3, t3, t4	! block 4
	lw	a2, 0(t3)	! block 4
	lw	t3, 4(a0)	! block 4
	bne	t3, t1, beq_else.20518	
	lw	a1, 0(s1)	! block 5
	lw	a6, -80(sp)	! block 5
	subi	sp, sp, 96	! block 5
	sw	ra, 0(sp)	! block 5
	lw	tmp, 0(a6)	! block 5
	jalr	ra, tmp, 0	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 96	! block 5
	mv	s6, a0	! block 5
	jal	zero, beq_cont.20519	
beq_else.20518:
	bne	t3, t2, beq_else.20520	
	flw	f0, 0(a2)	! block 7
	fisneg	t1, f0	! block 7
	bne	t1, zero, beq_else.20522	
	li	s6, 0	! block 9
	jal	zero, beq_cont.20523	
beq_else.20522:
	flw	f0, 0(a2)	! block 10
	flw	f1, 12(t0)	! block 10
	fmul	f0, f0, f1	! block 10
	lw	t0, -84(sp)	! block 10
	fsw	f0, 0(t0)	! block 10
	li	s6, 1	! block 10
beq_cont.20523:
	jal	zero, beq_cont.20521	
beq_else.20520:
	lw	a6, -76(sp)	! block 8
	mv	a1, a2	! block 8
	mv	a2, t0	! block 8
	subi	sp, sp, 96	! block 8
	sw	ra, 0(sp)	! block 8
	lw	tmp, 0(a6)	! block 8
	jalr	ra, tmp, 0	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 96	! block 8
	mv	s6, a0	! block 8
beq_cont.20521:
beq_cont.20519:
	bne	s6, zero, beq_else.20524	
	slli	t0, s4, 2	! block 14
	add	t0, s8, t0	! block 14
	lw	t0, 0(t0)	! block 14
	lw	t0, 24(t0)	! block 14
	bne	t0, zero, beq_else.20525	
	lw	s0, -4(sp)	! block 16
	lw	s1, -8(sp)	! block 16
	lw	s2, -12(sp)	! block 16
	lw	s3, -16(sp)	! block 16
	lw	s4, -20(sp)	! block 16
	lw	s5, -24(sp)	! block 16
	lw	s6, -28(sp)	! block 16
	lw	s7, -32(sp)	! block 16
	lw	s8, -36(sp)	! block 16
	lw	s9, -40(sp)	! block 16
	lw	s10, -44(sp)	! block 16
	flw	f20, -48(sp)	! block 16
	flw	f21, -52(sp)	! block 16
	flw	f22, -56(sp)	! block 16
	flw	f23, -60(sp)	! block 16
	flw	f24, -64(sp)	! block 16
	flw	f25, -68(sp)	! block 16
	flw	f26, -72(sp)	! block 16
	ret
beq_else.20525:
	addi	t2, s3, 1	! block 17
	mv	t1, s0	! block 17
	mv	t0, s1	! block 17
	mv	s3, t2	! block 17
	mv	s0, t1	! block 17
	mv	s1, t0	! block 17
	beq zero, zero, 	loop.15192
beq_else.20524:
	lw	t0, -84(sp)	! block 15
	flw	f1, 0(t0)	! block 15
	la	tmp, l.14369	
	flw	f0, 0(tmp)	! block 15
	fless	t0, f0, f1	! block 15
	bne	t0, zero, beq_else.20526	
	jal	zero, beq_cont.20527	
beq_else.20526:
	flw	f0, 0(s10)	! block 19
	fless	t0, f1, f0	! block 19
	bne	t0, zero, beq_else.20528	
	jal	zero, beq_cont.20529	
beq_else.20528:
	la	tmp, l.14978	
	flw	f0, 0(tmp)	! block 21
	fadd	f26, f0, f1	! block 21
	flw	f0, 0(s2)	! block 21
	fmul	f0, f0, f26	! block 21
	flw	f1, 0(s7)	! block 21
	fadd	f23, f0, f1	! block 21
	flw	f0, 4(s2)	! block 21
	fmul	f0, f0, f26	! block 21
	flw	f1, 4(s7)	! block 21
	fadd	f24, f0, f1	! block 21
	flw	f0, 8(s2)	! block 21
	fmul	f0, f0, f26	! block 21
	flw	f1, 8(s7)	! block 21
	fadd	f25, f0, f1	! block 21
	li	s5, 0	! block 21
	mv	s2, s0	! block 21
	fmv	f22, f23	! block 21
	fmv	f21, f24	! block 21
	fmv	f20, f25	! block 21
loop.15223:
	slli	t0, s5, 2	! block 22
	add	t0, s2, t0	! block 22
	lw	t1, 0(t0)	! block 22
	li	t0, -1	! block 22
	bne	t1, t0, beq_else.20530	
	li	t0, 1	! block 23
	jal	zero, beq_cont.20531	
beq_else.20530:
	slli	t0, t1, 2	! block 24
	add	t0, s8, t0	! block 24
	lw	a0, 0(t0)	! block 24
	fmv	f8, f22	! block 24
	fmv	f9, f21	! block 24
	fmv	f10, f20	! block 24
	subi	sp, sp, 96	! block 24
	sw	ra, 0(sp)	! block 24
	jal	ra, is_outside.2796	! block 24
	lw	ra, 0(sp)	! block 24
	addi	sp, sp, 96	! block 24
	bne	a0, zero, beq_else.20532	
	addi	t1, s5, 1	! block 25
	mv	t0, s2	! block 25
	mv	s5, t1	! block 25
	mv	s2, t0	! block 25
	beq zero, zero, 	loop.15223
	jal	zero, beq_cont.20533	
beq_else.20532:
	li	t0, 0	! block 26
beq_cont.20533:
beq_cont.20531:
	bne	t0, zero, beq_else.20534	
	jal	zero, beq_cont.20535	
beq_else.20534:
	fsw	f26, 0(s10)	! block 31
	fsw	f23, 0(s9)	! block 31
	fsw	f24, 4(s9)	! block 31
	fsw	f25, 8(s9)	! block 31
	lw	t0, -92(sp)	! block 31
	sw	s4, 0(t0)	! block 31
	lw	t0, -88(sp)	! block 31
	sw	s6, 0(t0)	! block 31
beq_cont.20535:
beq_cont.20529:
beq_cont.20527:
	addi	t2, s3, 1	! block 34
	mv	t1, s0	! block 34
	mv	t0, s1	! block 34
	mv	s3, t2	! block 34
	mv	s0, t1	! block 34
	mv	s1, t0	! block 34
	beq zero, zero, 	loop.15192
trace_or_matrix_fast.2838:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	sw	s3, -16(sp)	! block 1
	sw	s4, -20(sp)	! block 1
	sw	s5, -24(sp)	! block 1
	sw	s6, -28(sp)	! block 1
	sw	s7, -32(sp)	! block 1
	sw	s8, -36(sp)	! block 1
	sw	s9, -40(sp)	! block 1
	sw	s10, -44(sp)	! block 1
	lw	t0, 28(a6)	! block 1
	sw	t0, -48(sp)	! block 1
	lw	t0, 24(a6)	! block 1
	sw	t0, -52(sp)	! block 1
	lw	t0, 20(a6)	! block 1
	sw	t0, -56(sp)	! block 1
	lw	s8, 16(a6)	! block 1
	lw	s9, 12(a6)	! block 1
	lw	t0, 8(a6)	! block 1
	sw	t0, -60(sp)	! block 1
	lw	s10, 4(a6)	! block 1
	mv	s3, a0	! block 1
	mv	s6, a1	! block 1
	mv	s1, a2	! block 1
loop.15248:
	slli	t0, s3, 2	! block 2
	add	t0, s6, t0	! block 2
	lw	s2, 0(t0)	! block 2
	li	s7, 0	! block 2
	lw	t4, 0(s2)	! block 2
	li	s0, -1	! block 2
	bne	t4, s0, beq_else.20536	
	lw	s0, -4(sp)	! block 3
	lw	s1, -8(sp)	! block 3
	lw	s2, -12(sp)	! block 3
	lw	s3, -16(sp)	! block 3
	lw	s4, -20(sp)	! block 3
	lw	s5, -24(sp)	! block 3
	lw	s6, -28(sp)	! block 3
	lw	s7, -32(sp)	! block 3
	lw	s8, -36(sp)	! block 3
	lw	s9, -40(sp)	! block 3
	lw	s10, -44(sp)	! block 3
	ret
beq_else.20536:
	li	t0, 99	! block 4
	bne	t4, t0, beq_else.20537	
	li	s4, 1	! block 5
	mv	s5, s2	! block 5
	mv	s2, s1	! block 5
loop.15283:
	slli	t0, s4, 2	! block 7
	add	t0, s5, t0	! block 7
	lw	t0, 0(t0)	! block 7
	bne	t0, s0, beq_else.20539	
	jal	zero, beq_cont.20540	
beq_else.20539:
	slli	t0, t0, 2	! block 9
	add	t0, s10, t0	! block 9
	lw	a1, 0(t0)	! block 9
	mv	a6, s9	! block 9
	mv	a0, s7	! block 9
	mv	a2, s2	! block 9
	subi	sp, sp, 64	! block 9
	sw	ra, 0(sp)	! block 9
	lw	tmp, 0(a6)	! block 9
	jalr	ra, tmp, 0	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 64	! block 9
	addi	t2, s4, 1	! block 9
	mv	t1, s5	! block 9
	mv	t0, s2	! block 9
	mv	s4, t2	! block 9
	mv	s5, t1	! block 9
	mv	s2, t0	! block 9
	beq zero, zero, 	loop.15283
beq_cont.20540:
	jal	zero, beq_cont.20538	
beq_else.20537:
	slli	t1, t4, 2	! block 6
	lw	t0, -60(sp)	! block 6
	add	t0, t0, t1	! block 6
	lw	a0, 0(t0)	! block 6
	lw	t0, 40(a0)	! block 6
	flw	f8, 0(t0)	! block 6
	li	t1, 1	! block 6
	flw	f9, 4(t0)	! block 6
	li	t2, 2	! block 6
	flw	f10, 8(t0)	! block 6
	lw	t3, 4(s1)	! block 6
	slli	t4, t4, 2	! block 6
	add	t3, t3, t4	! block 6
	lw	a2, 0(t3)	! block 6
	lw	t3, 4(a0)	! block 6
	bne	t3, t1, beq_else.20541	
	lw	a1, 0(s1)	! block 12
	lw	a6, -56(sp)	! block 12
	subi	sp, sp, 64	! block 12
	sw	ra, 0(sp)	! block 12
	lw	tmp, 0(a6)	! block 12
	jalr	ra, tmp, 0	! block 12
	lw	ra, 0(sp)	! block 12
	addi	sp, sp, 64	! block 12
	jal	zero, beq_cont.20542	
beq_else.20541:
	bne	t3, t2, beq_else.20543	
	flw	f0, 0(a2)	! block 14
	fisneg	t1, f0	! block 14
	bne	t1, zero, beq_else.20545	
	li	a0, 0	! block 16
	jal	zero, beq_cont.20546	
beq_else.20545:
	flw	f0, 0(a2)	! block 17
	flw	f1, 12(t0)	! block 17
	fmul	f0, f0, f1	! block 17
	fsw	f0, 0(s8)	! block 17
	li	a0, 1	! block 17
beq_cont.20546:
	jal	zero, beq_cont.20544	
beq_else.20543:
	lw	a6, -52(sp)	! block 15
	mv	a1, a2	! block 15
	mv	a2, t0	! block 15
	subi	sp, sp, 64	! block 15
	sw	ra, 0(sp)	! block 15
	lw	tmp, 0(a6)	! block 15
	jalr	ra, tmp, 0	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 64	! block 15
beq_cont.20544:
beq_cont.20542:
	bne	a0, zero, beq_else.20547	
	jal	zero, beq_cont.20548	
beq_else.20547:
	flw	f1, 0(s8)	! block 22
	lw	t0, -48(sp)	! block 22
	flw	f0, 0(t0)	! block 22
	fless	t0, f1, f0	! block 22
	li	s0, 0	! block 22
	bne	t0, zero, beq_else.20549	
	jal	zero, beq_cont.20550	
beq_else.20549:
	li	s4, 1	! block 24
	mv	s5, s1	! block 24
loop.15274:
	slli	t0, s4, 2	! block 25
	add	t0, s2, t0	! block 25
	lw	t1, 0(t0)	! block 25
	li	t0, -1	! block 25
	bne	t1, t0, beq_else.20551	
	jal	zero, beq_cont.20552	
beq_else.20551:
	slli	t0, t1, 2	! block 27
	add	t0, s10, t0	! block 27
	lw	a1, 0(t0)	! block 27
	mv	a6, s9	! block 27
	mv	a0, s0	! block 27
	mv	a2, s5	! block 27
	subi	sp, sp, 64	! block 27
	sw	ra, 0(sp)	! block 27
	lw	tmp, 0(a6)	! block 27
	jalr	ra, tmp, 0	! block 27
	lw	ra, 0(sp)	! block 27
	addi	sp, sp, 64	! block 27
	addi	t2, s4, 1	! block 27
	mv	t1, s2	! block 27
	mv	t0, s5	! block 27
	mv	s4, t2	! block 27
	mv	s2, t1	! block 27
	mv	s5, t0	! block 27
	beq zero, zero, 	loop.15274
beq_cont.20552:
beq_cont.20550:
beq_cont.20548:
beq_cont.20538:
	addi	t2, s3, 1	! block 32
	mv	t1, s6	! block 32
	mv	t0, s1	! block 32
	mv	s3, t2	! block 32
	mv	s6, t1	! block 32
	mv	s1, t0	! block 32
	beq zero, zero, 	loop.15248
judge_intersection_fast.2842:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	sw	s3, -16(sp)	! block 1
	sw	s4, -20(sp)	! block 1
	sw	s5, -24(sp)	! block 1
	sw	s6, -28(sp)	! block 1
	sw	s7, -32(sp)	! block 1
	sw	s8, -36(sp)	! block 1
	sw	s9, -40(sp)	! block 1
	sw	s10, -44(sp)	! block 1
	lw	s10, 32(a6)	! block 1
	lw	t0, 28(a6)	! block 1
	sw	t0, -48(sp)	! block 1
	lw	t0, 24(a6)	! block 1
	sw	t0, -52(sp)	! block 1
	lw	s7, 20(a6)	! block 1
	lw	s8, 16(a6)	! block 1
	lw	t0, 12(a6)	! block 1
	lw	t1, 8(a6)	! block 1
	sw	t1, -56(sp)	! block 1
	lw	s9, 4(a6)	! block 1
	la	tmp, l.15295	
	flw	f0, 0(tmp)	! block 1
	fsw	f0, 0(s10)	! block 1
	li	t1, 0	! block 1
	sw	t1, -60(sp)	! block 1
	lw	t0, 0(t0)	! block 1
	li	s3, 0	! block 1
	mv	s4, t0	! block 1
	mv	s1, a0	! block 1
loop.15298:
	slli	t0, s3, 2	! block 2
	add	t0, s4, t0	! block 2
	lw	s0, 0(t0)	! block 2
	lw	t4, 0(s0)	! block 2
	li	s2, -1	! block 2
	bne	t4, s2, beq_else.20553	
	jal	zero, beq_cont.20554	
beq_else.20553:
	li	t0, 99	! block 4
	bne	t4, t0, beq_else.20555	
	li	s5, 1	! block 5
	mv	s6, s1	! block 5
loop.15333:
	slli	t0, s5, 2	! block 7
	add	t0, s0, t0	! block 7
	lw	t0, 0(t0)	! block 7
	bne	t0, s2, beq_else.20557	
	jal	zero, beq_cont.20558	
beq_else.20557:
	slli	t0, t0, 2	! block 9
	add	t0, s9, t0	! block 9
	lw	a1, 0(t0)	! block 9
	mv	a6, s8	! block 9
	lw	a0, -60(sp)	! block 9
	mv	a2, s6	! block 9
	subi	sp, sp, 64	! block 9
	sw	ra, 0(sp)	! block 9
	lw	tmp, 0(a6)	! block 9
	jalr	ra, tmp, 0	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 64	! block 9
	addi	t2, s5, 1	! block 9
	mv	t1, s0	! block 9
	mv	t0, s6	! block 9
	mv	s5, t2	! block 9
	mv	s0, t1	! block 9
	mv	s6, t0	! block 9
	beq zero, zero, 	loop.15333
beq_cont.20558:
	jal	zero, beq_cont.20556	
beq_else.20555:
	slli	t1, t4, 2	! block 6
	lw	t0, -56(sp)	! block 6
	add	t0, t0, t1	! block 6
	lw	a0, 0(t0)	! block 6
	lw	t0, 40(a0)	! block 6
	flw	f8, 0(t0)	! block 6
	li	t1, 1	! block 6
	flw	f9, 4(t0)	! block 6
	li	t2, 2	! block 6
	flw	f10, 8(t0)	! block 6
	lw	t3, 4(s1)	! block 6
	slli	t4, t4, 2	! block 6
	add	t3, t3, t4	! block 6
	lw	a2, 0(t3)	! block 6
	lw	t3, 4(a0)	! block 6
	bne	t3, t1, beq_else.20559	
	lw	a1, 0(s1)	! block 12
	lw	a6, -52(sp)	! block 12
	subi	sp, sp, 64	! block 12
	sw	ra, 0(sp)	! block 12
	lw	tmp, 0(a6)	! block 12
	jalr	ra, tmp, 0	! block 12
	lw	ra, 0(sp)	! block 12
	addi	sp, sp, 64	! block 12
	jal	zero, beq_cont.20560	
beq_else.20559:
	bne	t3, t2, beq_else.20561	
	flw	f0, 0(a2)	! block 14
	fisneg	t1, f0	! block 14
	bne	t1, zero, beq_else.20563	
	li	a0, 0	! block 16
	jal	zero, beq_cont.20564	
beq_else.20563:
	flw	f0, 0(a2)	! block 17
	flw	f1, 12(t0)	! block 17
	fmul	f0, f0, f1	! block 17
	fsw	f0, 0(s7)	! block 17
	li	a0, 1	! block 17
beq_cont.20564:
	jal	zero, beq_cont.20562	
beq_else.20561:
	lw	a6, -48(sp)	! block 15
	mv	a1, a2	! block 15
	mv	a2, t0	! block 15
	subi	sp, sp, 64	! block 15
	sw	ra, 0(sp)	! block 15
	lw	tmp, 0(a6)	! block 15
	jalr	ra, tmp, 0	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 64	! block 15
beq_cont.20562:
beq_cont.20560:
	bne	a0, zero, beq_else.20565	
	jal	zero, beq_cont.20566	
beq_else.20565:
	flw	f1, 0(s7)	! block 22
	flw	f0, 0(s10)	! block 22
	fless	t0, f1, f0	! block 22
	li	s2, 0	! block 22
	bne	t0, zero, beq_else.20567	
	jal	zero, beq_cont.20568	
beq_else.20567:
	li	s5, 1	! block 24
	mv	s6, s1	! block 24
loop.15324:
	slli	t0, s5, 2	! block 25
	add	t0, s0, t0	! block 25
	lw	t1, 0(t0)	! block 25
	li	t0, -1	! block 25
	bne	t1, t0, beq_else.20569	
	jal	zero, beq_cont.20570	
beq_else.20569:
	slli	t0, t1, 2	! block 27
	add	t0, s9, t0	! block 27
	lw	a1, 0(t0)	! block 27
	mv	a6, s8	! block 27
	mv	a0, s2	! block 27
	mv	a2, s6	! block 27
	subi	sp, sp, 64	! block 27
	sw	ra, 0(sp)	! block 27
	lw	tmp, 0(a6)	! block 27
	jalr	ra, tmp, 0	! block 27
	lw	ra, 0(sp)	! block 27
	addi	sp, sp, 64	! block 27
	addi	t2, s5, 1	! block 27
	mv	t1, s0	! block 27
	mv	t0, s6	! block 27
	mv	s5, t2	! block 27
	mv	s0, t1	! block 27
	mv	s6, t0	! block 27
	beq zero, zero, 	loop.15324
beq_cont.20570:
beq_cont.20568:
beq_cont.20566:
beq_cont.20556:
	addi	t2, s3, 1	! block 32
	mv	t1, s4	! block 32
	mv	t0, s1	! block 32
	mv	s3, t2	! block 32
	mv	s4, t1	! block 32
	mv	s1, t0	! block 32
	beq zero, zero, 	loop.15298
beq_cont.20554:
	flw	f1, 0(s10)	! block 34
	la	tmp, l.15030	
	flw	f0, 0(tmp)	! block 34
	fless	t0, f0, f1	! block 34
	bne	t0, zero, beq_else.20571	
	lw	s0, -4(sp)	! block 35
	lw	s1, -8(sp)	! block 35
	lw	s2, -12(sp)	! block 35
	lw	s3, -16(sp)	! block 35
	lw	s4, -20(sp)	! block 35
	lw	s5, -24(sp)	! block 35
	lw	s6, -28(sp)	! block 35
	lw	s7, -32(sp)	! block 35
	lw	s8, -36(sp)	! block 35
	lw	s9, -40(sp)	! block 35
	lw	s10, -44(sp)	! block 35
	li	a0, 0	! block 35
	ret
beq_else.20571:
	la	tmp, l.15346	
	flw	f0, 0(tmp)	! block 36
	lw	s0, -4(sp)	! block 36
	lw	s1, -8(sp)	! block 36
	lw	s2, -12(sp)	! block 36
	lw	s3, -16(sp)	! block 36
	lw	s4, -20(sp)	! block 36
	lw	s5, -24(sp)	! block 36
	lw	s6, -28(sp)	! block 36
	lw	s7, -32(sp)	! block 36
	lw	s8, -36(sp)	! block 36
	lw	s9, -40(sp)	! block 36
	lw	s10, -44(sp)	! block 36
	fless	a0, f1, f0	! block 36
	ret
get_nvector_second.2848:
	lw	t0, 8(a6)	! block 1
	lw	t2, 4(a6)	! block 1
	flw	f1, 0(t2)	! block 1
	lw	t1, 20(a0)	! block 1
	flw	f0, 0(t1)	! block 1
	fsub	f5, f1, f0	! block 1
	flw	f1, 4(t2)	! block 1
	lw	t1, 20(a0)	! block 1
	flw	f0, 4(t1)	! block 1
	fsub	f3, f1, f0	! block 1
	flw	f1, 8(t2)	! block 1
	lw	t1, 20(a0)	! block 1
	flw	f0, 8(t1)	! block 1
	fsub	f7, f1, f0	! block 1
	lw	t1, 16(a0)	! block 1
	flw	f0, 0(t1)	! block 1
	fmul	f6, f0, f5	! block 1
	lw	t1, 16(a0)	! block 1
	flw	f0, 4(t1)	! block 1
	fmul	f4, f0, f3	! block 1
	lw	t1, 16(a0)	! block 1
	flw	f0, 8(t1)	! block 1
	fmul	f2, f0, f7	! block 1
	lw	t1, 12(a0)	! block 1
	bne	t1, zero, beq_else.20572	
	fsw	f6, 0(t0)	! block 2
	fsw	f4, 4(t0)	! block 2
	fsw	f2, 8(t0)	! block 2
	jal	zero, beq_cont.20573	
beq_else.20572:
	lw	t1, 36(a0)	! block 3
	flw	f0, 8(t1)	! block 3
	fmul	f1, f0, f3	! block 3
	lw	t1, 36(a0)	! block 3
	flw	f0, 4(t1)	! block 3
	fmul	f0, f0, f7	! block 3
	fadd	f0, f1, f0	! block 3
	fhalf	f0, f0	! block 3
	fadd	f0, f0, f6	! block 3
	fsw	f0, 0(t0)	! block 3
	lw	t1, 36(a0)	! block 3
	flw	f0, 8(t1)	! block 3
	fmul	f1, f0, f5	! block 3
	lw	t1, 36(a0)	! block 3
	flw	f0, 0(t1)	! block 3
	fmul	f0, f0, f7	! block 3
	fadd	f0, f1, f0	! block 3
	fhalf	f0, f0	! block 3
	fadd	f0, f0, f4	! block 3
	fsw	f0, 4(t0)	! block 3
	lw	t1, 36(a0)	! block 3
	flw	f0, 4(t1)	! block 3
	fmul	f1, f0, f5	! block 3
	lw	t1, 36(a0)	! block 3
	flw	f0, 0(t1)	! block 3
	fmul	f0, f0, f3	! block 3
	fadd	f0, f1, f0	! block 3
	fhalf	f0, f0	! block 3
	fadd	f0, f0, f2	! block 3
	fsw	f0, 8(t0)	! block 3
beq_cont.20573:
	lw	t2, 24(a0)	! block 4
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
	bne	t1, zero, beq_else.20574	
	bne	t2, zero, beq_else.20576	
	la	tmp, l.14329	
	flw	f1, 0(tmp)	! block 7
	finv	f0, f0	! block 7
	fmul	f1, f1, f0	! block 7
	jal	zero, beq_cont.20577	
beq_else.20576:
	la	tmp, l.14657	
	flw	f1, 0(tmp)	! block 8
	finv	f0, f0	! block 8
	fmul	f1, f1, f0	! block 8
beq_cont.20577:
	jal	zero, beq_cont.20575	
beq_else.20574:
	la	tmp, l.14329	
	flw	f1, 0(tmp)	! block 6
beq_cont.20575:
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
utexture.2853:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	mv	s0, a0	! block 1
	mv	s1, a1	! block 1
	lw	t0, 12(a6)	! block 1
	sw	t0, -12(sp)	! block 1
	flw	f1, 8(a6)	! block 1
	lw	t1, 0(s0)	! block 1
	lw	t0, 32(s0)	! block 1
	flw	f0, 0(t0)	! block 1
	lw	t0, -12(sp)	! block 1
	fsw	f0, 0(t0)	! block 1
	lw	t0, 32(s0)	! block 1
	flw	f0, 4(t0)	! block 1
	lw	t0, -12(sp)	! block 1
	fsw	f0, 4(t0)	! block 1
	lw	t0, 32(s0)	! block 1
	flw	f0, 8(t0)	! block 1
	lw	t0, -12(sp)	! block 1
	fsw	f0, 8(t0)	! block 1
	li	t0, 1	! block 1
	bne	t1, t0, beq_else.20578	
	flw	f0, 0(s1)	! block 2
	lw	t0, 20(s0)	! block 2
	flw	f1, 0(t0)	! block 2
	fsub	f2, f0, f1	! block 2
	la	tmp, l.15452	
	flw	f0, 0(tmp)	! block 2
	fmul	f0, f0, f2	! block 2
	floor	f0, f0	! block 2
	la	tmp, l.15453	
	flw	f1, 0(tmp)	! block 2
	fmul	f0, f0, f1	! block 2
	fsub	f0, f2, f0	! block 2
	la	tmp, l.15418	
	flw	f1, 0(tmp)	! block 2
	fless	t0, f0, f1	! block 2
	flw	f0, 8(s1)	! block 2
	lw	t1, 20(s0)	! block 2
	flw	f1, 8(t1)	! block 2
	fsub	f2, f0, f1	! block 2
	la	tmp, l.15452	
	flw	f0, 0(tmp)	! block 2
	fmul	f0, f0, f2	! block 2
	floor	f0, f0	! block 2
	la	tmp, l.15453	
	flw	f1, 0(tmp)	! block 2
	fmul	f0, f0, f1	! block 2
	fsub	f0, f2, f0	! block 2
	la	tmp, l.15418	
	flw	f1, 0(tmp)	! block 2
	fless	t1, f0, f1	! block 2
	bne	t0, zero, beq_else.20579	
	bne	t1, zero, beq_else.20581	
	la	tmp, l.15410	
	flw	f0, 0(tmp)	! block 6
	jal	zero, beq_cont.20582	
beq_else.20581:
	la	tmp, l.14369	
	flw	f0, 0(tmp)	! block 7
beq_cont.20582:
	jal	zero, beq_cont.20580	
beq_else.20579:
	bne	t1, zero, beq_else.20583	
	la	tmp, l.14369	
	flw	f0, 0(tmp)	! block 9
	jal	zero, beq_cont.20584	
beq_else.20583:
	la	tmp, l.15410	
	flw	f0, 0(tmp)	! block 10
beq_cont.20584:
beq_cont.20580:
	lw	s0, -4(sp)	! block 12
	lw	s1, -8(sp)	! block 12
	lw	t0, -12(sp)	! block 12
	fsw	f0, 4(t0)	! block 12
	ret
beq_else.20578:
	li	t0, 2	! block 3
	bne	t1, t0, beq_else.20585	
	flw	f0, 4(s1)	! block 13
	la	tmp, l.15435	
	flw	f2, 0(tmp)	! block 13
	fmul	f8, f0, f2	! block 13
loop.15436:
	la	tmp, l.14369	
	flw	f0, 0(tmp)	! block 15
	fless	t0, f0, f8	! block 15
	bne	t0, zero, beq_else.20586	
	la	tmp, l.14409	
	flw	f0, 0(tmp)	! block 16
	fadd	f8, f0, f8	! block 16
	beq zero, zero, 	loop.15436
	jal	zero, beq_cont.20587	
beq_else.20586:
	la	tmp, l.14409	
	flw	f0, 0(tmp)	! block 17
	fless	t0, f0, f8	! block 17
	bne	t0, zero, beq_else.20588	
	jal	zero, beq_cont.20589	
beq_else.20588:
	fsub	f8, f8, f0	! block 19
	beq zero, zero, 	loop.15436
beq_cont.20589:
beq_cont.20587:
	fless	t0, f8, f1	! block 22
	bne	t0, zero, beq_else.20590	
	fsub	f8, f8, f1	! block 23
	la	tmp, l.14328	
	flw	f0, 0(tmp)	! block 23
	fless	t0, f8, f0	! block 23
	bne	t0, zero, beq_else.20592	
	fsub	f8, f1, f8	! block 25
	subi	sp, sp, 16	! block 25
	sw	ra, 0(sp)	! block 25
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 25
	lw	ra, 0(sp)	! block 25
	addi	sp, sp, 16	! block 25
	jal	zero, beq_cont.20593	
beq_else.20592:
	subi	sp, sp, 16	! block 26
	sw	ra, 0(sp)	! block 26
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 26
	lw	ra, 0(sp)	! block 26
	addi	sp, sp, 16	! block 26
beq_cont.20593:
	fneg	f8, f8	! block 27
	jal	zero, beq_cont.20591	
beq_else.20590:
	la	tmp, l.14328	
	flw	f0, 0(tmp)	! block 24
	fless	t0, f8, f0	! block 24
	bne	t0, zero, beq_else.20594	
	fsub	f8, f1, f8	! block 28
	subi	sp, sp, 16	! block 28
	sw	ra, 0(sp)	! block 28
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 28
	lw	ra, 0(sp)	! block 28
	addi	sp, sp, 16	! block 28
	jal	zero, beq_cont.20595	
beq_else.20594:
	subi	sp, sp, 16	! block 29
	sw	ra, 0(sp)	! block 29
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 29
	lw	ra, 0(sp)	! block 29
	addi	sp, sp, 16	! block 29
beq_cont.20595:
beq_cont.20591:
	fsqr	f2, f8	! block 31
	la	tmp, l.15410	
	flw	f0, 0(tmp)	! block 31
	fmul	f0, f0, f2	! block 31
	lw	t0, -12(sp)	! block 31
	fsw	f0, 0(t0)	! block 31
	la	tmp, l.15410	
	flw	f0, 0(tmp)	! block 31
	la	tmp, l.14329	
	flw	f1, 0(tmp)	! block 31
	fsub	f1, f1, f2	! block 31
	fmul	f0, f0, f1	! block 31
	lw	s0, -4(sp)	! block 31
	lw	s1, -8(sp)	! block 31
	lw	t0, -12(sp)	! block 31
	fsw	f0, 4(t0)	! block 31
	ret
beq_else.20585:
	li	t0, 3	! block 14
	bne	t1, t0, beq_else.20596	
	flw	f0, 0(s1)	! block 32
	lw	t0, 20(s0)	! block 32
	flw	f2, 0(t0)	! block 32
	fsub	f3, f0, f2	! block 32
	flw	f0, 8(s1)	! block 32
	lw	t0, 20(s0)	! block 32
	flw	f2, 8(t0)	! block 32
	fsub	f2, f0, f2	! block 32
	fsqr	f0, f3	! block 32
	fsqr	f2, f2	! block 32
	fadd	f0, f0, f2	! block 32
	fsqrt	f2, f0	! block 32
	la	tmp, l.15418	
	flw	f0, 0(tmp)	! block 32
	finv	f0, f0	! block 32
	fmul	f2, f2, f0	! block 32
	floor	f0, f2	! block 32
	fsub	f0, f2, f0	! block 32
	la	tmp, l.15398	
	flw	f2, 0(tmp)	! block 32
	fmul	f8, f0, f2	! block 32
loop.15420:
	la	tmp, l.14369	
	flw	f0, 0(tmp)	! block 34
	fless	t0, f0, f8	! block 34
	bne	t0, zero, beq_else.20597	
	la	tmp, l.14409	
	flw	f0, 0(tmp)	! block 35
	fadd	f8, f0, f8	! block 35
	beq zero, zero, 	loop.15420
	jal	zero, beq_cont.20598	
beq_else.20597:
	la	tmp, l.14409	
	flw	f0, 0(tmp)	! block 36
	fless	t0, f0, f8	! block 36
	bne	t0, zero, beq_else.20599	
	jal	zero, beq_cont.20600	
beq_else.20599:
	fsub	f8, f8, f0	! block 38
	beq zero, zero, 	loop.15420
beq_cont.20600:
beq_cont.20598:
	fless	t0, f8, f1	! block 41
	bne	t0, zero, beq_else.20601	
	fsub	f8, f8, f1	! block 42
	la	tmp, l.14328	
	flw	f0, 0(tmp)	! block 42
	fless	t0, f8, f0	! block 42
	bne	t0, zero, beq_else.20603	
	fsub	f8, f1, f8	! block 44
	subi	sp, sp, 16	! block 44
	sw	ra, 0(sp)	! block 44
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 44
	lw	ra, 0(sp)	! block 44
	addi	sp, sp, 16	! block 44
	fneg	f8, f8	! block 44
	jal	zero, beq_cont.20604	
beq_else.20603:
	subi	sp, sp, 16	! block 45
	sw	ra, 0(sp)	! block 45
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 45
	lw	ra, 0(sp)	! block 45
	addi	sp, sp, 16	! block 45
beq_cont.20604:
	fneg	f8, f8	! block 46
	jal	zero, beq_cont.20602	
beq_else.20601:
	la	tmp, l.14328	
	flw	f0, 0(tmp)	! block 43
	fless	t0, f8, f0	! block 43
	bne	t0, zero, beq_else.20605	
	fsub	f8, f1, f8	! block 47
	subi	sp, sp, 16	! block 47
	sw	ra, 0(sp)	! block 47
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 47
	lw	ra, 0(sp)	! block 47
	addi	sp, sp, 16	! block 47
	fneg	f8, f8	! block 47
	jal	zero, beq_cont.20606	
beq_else.20605:
	subi	sp, sp, 16	! block 48
	sw	ra, 0(sp)	! block 48
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 48
	lw	ra, 0(sp)	! block 48
	addi	sp, sp, 16	! block 48
beq_cont.20606:
beq_cont.20602:
	fsqr	f1, f8	! block 50
	la	tmp, l.15410	
	flw	f0, 0(tmp)	! block 50
	fmul	f0, f0, f1	! block 50
	lw	t0, -12(sp)	! block 50
	fsw	f0, 4(t0)	! block 50
	la	tmp, l.14329	
	flw	f0, 0(tmp)	! block 50
	fsub	f0, f0, f1	! block 50
	la	tmp, l.15410	
	flw	f1, 0(tmp)	! block 50
	fmul	f0, f0, f1	! block 50
	lw	s0, -4(sp)	! block 50
	lw	s1, -8(sp)	! block 50
	lw	t0, -12(sp)	! block 50
	fsw	f0, 8(t0)	! block 50
	ret
beq_else.20596:
	li	t0, 4	! block 33
	bne	t1, t0, beq_else.20607	
	flw	f0, 0(s1)	! block 51
	lw	t0, 20(s0)	! block 51
	flw	f1, 0(t0)	! block 51
	fsub	f0, f0, f1	! block 51
	lw	t0, 16(s0)	! block 51
	flw	f1, 0(t0)	! block 51
	fsqrt	f1, f1	! block 51
	fmul	f2, f0, f1	! block 51
	flw	f0, 8(s1)	! block 51
	lw	t0, 20(s0)	! block 51
	flw	f1, 8(t0)	! block 51
	fsub	f0, f0, f1	! block 51
	lw	t0, 16(s0)	! block 51
	flw	f1, 8(t0)	! block 51
	fsqrt	f1, f1	! block 51
	fmul	f3, f0, f1	! block 51
	fsqr	f0, f2	! block 51
	fsqr	f1, f3	! block 51
	fadd	f0, f0, f1	! block 51
	fsw	f0, -16(sp)	! block 51
	fabs	f0, f2	! block 51
	la	tmp, l.15391	
	flw	f1, 0(tmp)	! block 51
	fless	t0, f0, f1	! block 51
	bne	t0, zero, beq_else.20608	
	finv	f0, f2	! block 53
	fmul	f0, f3, f0	! block 53
	fabs	f8, f0	! block 53
	la	tmp, l.14369	
	flw	f0, 0(tmp)	! block 53
	fless	t0, f0, f8	! block 53
	bne	t0, zero, beq_else.20610	
	fneg	f8, f8	! block 55
	subi	sp, sp, 24	! block 55
	sw	ra, 0(sp)	! block 55
	jal	ra, atan_reduce.2532	! block 55
	lw	ra, 0(sp)	! block 55
	addi	sp, sp, 24	! block 55
	fneg	f8, f8	! block 55
	jal	zero, beq_cont.20611	
beq_else.20610:
	subi	sp, sp, 24	! block 56
	sw	ra, 0(sp)	! block 56
	jal	ra, atan_reduce.2532	! block 56
	lw	ra, 0(sp)	! block 56
	addi	sp, sp, 24	! block 56
beq_cont.20611:
	la	tmp, l.15397	
	flw	f0, 0(tmp)	! block 57
	fmul	f0, f8, f0	! block 57
	la	tmp, l.15398	
	flw	f1, 0(tmp)	! block 57
	finv	f1, f1	! block 57
	fmul	f1, f0, f1	! block 57
	jal	zero, beq_cont.20609	
beq_else.20608:
	la	tmp, l.15392	
	flw	f1, 0(tmp)	! block 54
beq_cont.20609:
	floor	f0, f1	! block 58
	fsub	f0, f1, f0	! block 58
	fsw	f0, -20(sp)	! block 58
	flw	f0, 4(s1)	! block 58
	lw	t0, 20(s0)	! block 58
	flw	f1, 4(t0)	! block 58
	fsub	f0, f0, f1	! block 58
	lw	t0, 16(s0)	! block 58
	flw	f1, 4(t0)	! block 58
	fsqrt	f1, f1	! block 58
	fmul	f2, f0, f1	! block 58
	flw	f0, -16(sp)	! block 58
	fabs	f0, f0	! block 58
	la	tmp, l.15391	
	flw	f1, 0(tmp)	! block 58
	fless	t0, f0, f1	! block 58
	bne	t0, zero, beq_else.20612	
	flw	f0, -16(sp)	! block 59
	finv	f0, f0	! block 59
	fmul	f0, f2, f0	! block 59
	fabs	f8, f0	! block 59
	la	tmp, l.14369	
	flw	f0, 0(tmp)	! block 59
	fless	t0, f0, f8	! block 59
	bne	t0, zero, beq_else.20614	
	fneg	f8, f8	! block 61
	subi	sp, sp, 24	! block 61
	sw	ra, 0(sp)	! block 61
	jal	ra, atan_reduce.2532	! block 61
	lw	ra, 0(sp)	! block 61
	addi	sp, sp, 24	! block 61
	fneg	f8, f8	! block 61
	jal	zero, beq_cont.20615	
beq_else.20614:
	subi	sp, sp, 24	! block 62
	sw	ra, 0(sp)	! block 62
	jal	ra, atan_reduce.2532	! block 62
	lw	ra, 0(sp)	! block 62
	addi	sp, sp, 24	! block 62
beq_cont.20615:
	la	tmp, l.15397	
	flw	f0, 0(tmp)	! block 63
	fmul	f0, f8, f0	! block 63
	la	tmp, l.15398	
	flw	f1, 0(tmp)	! block 63
	finv	f1, f1	! block 63
	fmul	f1, f0, f1	! block 63
	jal	zero, beq_cont.20613	
beq_else.20612:
	la	tmp, l.15392	
	flw	f1, 0(tmp)	! block 60
beq_cont.20613:
	floor	f0, f1	! block 64
	fsub	f3, f1, f0	! block 64
	la	tmp, l.15408	
	flw	f0, 0(tmp)	! block 64
	la	tmp, l.15409	
	flw	f1, 0(tmp)	! block 64
	flw	f2, -20(sp)	! block 64
	fsub	f1, f1, f2	! block 64
	fsqr	f1, f1	! block 64
	fsub	f0, f0, f1	! block 64
	la	tmp, l.15409	
	flw	f1, 0(tmp)	! block 64
	fsub	f1, f1, f3	! block 64
	fsqr	f1, f1	! block 64
	fsub	f0, f0, f1	! block 64
	fisneg	t0, f0	! block 64
	bne	t0, zero, beq_else.20616	
	jal	zero, beq_cont.20617	
beq_else.20616:
	la	tmp, l.14369	
	flw	f0, 0(tmp)	! block 66
beq_cont.20617:
	la	tmp, l.15410	
	flw	f1, 0(tmp)	! block 67
	fmul	f0, f1, f0	! block 67
	la	tmp, l.15411	
	flw	f1, 0(tmp)	! block 67
	finv	f1, f1	! block 67
	fmul	f0, f0, f1	! block 67
	lw	s0, -4(sp)	! block 67
	lw	s1, -8(sp)	! block 67
	lw	t0, -12(sp)	! block 67
	fsw	f0, 8(t0)	! block 67
	ret
beq_else.20607:
	lw	s0, -4(sp)	! block 52
	lw	s1, -8(sp)	! block 52
	ret
trace_reflections.2860:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	sw	s3, -16(sp)	! block 1
	sw	s4, -20(sp)	! block 1
	sw	s5, -24(sp)	! block 1
	sw	s6, -28(sp)	! block 1
	sw	s7, -32(sp)	! block 1
	sw	s8, -36(sp)	! block 1
	sw	s9, -40(sp)	! block 1
	sw	s10, -44(sp)	! block 1
	fsw	f20, -48(sp)	! block 1
	fsw	f21, -52(sp)	! block 1
	fmv	f21, f8	! block 1
	fmv	f20, f9	! block 1
	lw	s9, 40(a6)	! block 1
	lw	s7, 36(a6)	! block 1
	lw	s6, 32(a6)	! block 1
	lw	s10, 28(a6)	! block 1
	lw	s4, 24(a6)	! block 1
	lw	t0, 20(a6)	! block 1
	sw	t0, -56(sp)	! block 1
	lw	s8, 16(a6)	! block 1
	lw	s3, 12(a6)	! block 1
	lw	t0, 8(a6)	! block 1
	sw	t0, -60(sp)	! block 1
	lw	t0, 4(a6)	! block 1
	sw	t0, -64(sp)	! block 1
	mv	s1, a0	! block 1
	mv	s0, a1	! block 1
loop.15457:
	blt	s1, zero, bge_else.20618	
	slli	t1, s1, 2	! block 3
	lw	t0, -56(sp)	! block 3
	add	t0, t0, t1	! block 3
	lw	s5, 0(t0)	! block 3
	lw	s2, 4(s5)	! block 3
	la	tmp, l.15295	
	flw	f0, 0(tmp)	! block 3
	fsw	f0, 0(s7)	! block 3
	lw	a1, 0(s8)	! block 3
	mv	a6, s9	! block 3
	mv	a0, zero	! block 3
	mv	a2, s2	! block 3
	subi	sp, sp, 72	! block 3
	sw	ra, 0(sp)	! block 3
	lw	tmp, 0(a6)	! block 3
	jalr	ra, tmp, 0	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 72	! block 3
	flw	f1, 0(s7)	! block 3
	la	tmp, l.15030	
	flw	f0, 0(tmp)	! block 3
	fless	t0, f0, f1	! block 3
	bne	t0, zero, beq_else.20619	
	li	t0, 0	! block 5
	jal	zero, beq_cont.20620	
beq_else.20619:
	la	tmp, l.15346	
	flw	f0, 0(tmp)	! block 6
	fless	t0, f1, f0	! block 6
beq_cont.20620:
	li	a0, 0	! block 7
	bne	t0, zero, beq_else.20621	
	jal	zero, beq_cont.20622	
beq_else.20621:
	lw	t0, -64(sp)	! block 9
	lw	t0, 0(t0)	! block 9
	slli	t1, t0, 2	! block 9
	lw	t0, -60(sp)	! block 9
	lw	t0, 0(t0)	! block 9
	add	t1, t1, t0	! block 9
	lw	t0, 0(s5)	! block 9
	bne	t1, t0, beq_else.20623	
	lw	a1, 0(s8)	! block 10
	mv	a6, s10	! block 10
	subi	sp, sp, 72	! block 10
	sw	ra, 0(sp)	! block 10
	lw	tmp, 0(a6)	! block 10
	jalr	ra, tmp, 0	! block 10
	lw	ra, 0(sp)	! block 10
	addi	sp, sp, 72	! block 10
	bne	a0, zero, beq_else.20625	
	lw	t0, 0(s2)	! block 12
	flw	f0, 0(s3)	! block 12
	flw	f1, 0(t0)	! block 12
	fmul	f0, f0, f1	! block 12
	flw	f1, 4(s3)	! block 12
	flw	f2, 4(t0)	! block 12
	fmul	f1, f1, f2	! block 12
	fadd	f0, f0, f1	! block 12
	flw	f1, 8(s3)	! block 12
	flw	f2, 8(t0)	! block 12
	fmul	f1, f1, f2	! block 12
	fadd	f1, f0, f1	! block 12
	flw	f4, 8(s5)	! block 12
	fmul	f0, f21, f4	! block 12
	fmul	f3, f0, f1	! block 12
	lw	t0, 0(s2)	! block 12
	flw	f0, 0(s0)	! block 12
	flw	f1, 0(t0)	! block 12
	fmul	f0, f0, f1	! block 12
	flw	f1, 4(s0)	! block 12
	flw	f2, 4(t0)	! block 12
	fmul	f1, f1, f2	! block 12
	fadd	f0, f0, f1	! block 12
	flw	f1, 8(s0)	! block 12
	flw	f2, 8(t0)	! block 12
	fmul	f1, f1, f2	! block 12
	fadd	f0, f0, f1	! block 12
	fmul	f2, f0, f4	! block 12
	fispos	t0, f3	! block 12
	bne	t0, zero, beq_else.20627	
	jal	zero, beq_cont.20628	
beq_else.20627:
	flw	f0, 0(s4)	! block 15
	flw	f1, 0(s6)	! block 15
	fmul	f1, f1, f3	! block 15
	fadd	f0, f0, f1	! block 15
	fsw	f0, 0(s4)	! block 15
	flw	f0, 4(s4)	! block 15
	flw	f1, 4(s6)	! block 15
	fmul	f1, f1, f3	! block 15
	fadd	f0, f0, f1	! block 15
	fsw	f0, 4(s4)	! block 15
	flw	f0, 8(s4)	! block 15
	flw	f1, 8(s6)	! block 15
	fmul	f1, f1, f3	! block 15
	fadd	f0, f0, f1	! block 15
	fsw	f0, 8(s4)	! block 15
beq_cont.20628:
	fispos	t0, f2	! block 16
	bne	t0, zero, beq_else.20629	
	jal	zero, beq_cont.20630	
beq_else.20629:
	fsqr	f0, f2	! block 18
	fsqr	f0, f0	! block 18
	fmul	f1, f0, f20	! block 18
	flw	f0, 0(s4)	! block 18
	fadd	f0, f0, f1	! block 18
	fsw	f0, 0(s4)	! block 18
	flw	f0, 4(s4)	! block 18
	fadd	f0, f0, f1	! block 18
	fsw	f0, 4(s4)	! block 18
	flw	f0, 8(s4)	! block 18
	fadd	f0, f0, f1	! block 18
	fsw	f0, 8(s4)	! block 18
beq_cont.20630:
	jal	zero, beq_cont.20626	
beq_else.20625:
beq_cont.20626:
	jal	zero, beq_cont.20624	
beq_else.20623:
beq_cont.20624:
beq_cont.20622:
	subi	t1, s1, 1	! block 22
	mv	t0, s0	! block 22
	mv	s1, t1	! block 22
	mv	s0, t0	! block 22
	beq zero, zero, 	loop.15457
bge_else.20618:
	lw	s0, -4(sp)	! block 4
	lw	s1, -8(sp)	! block 4
	lw	s2, -12(sp)	! block 4
	lw	s3, -16(sp)	! block 4
	lw	s4, -20(sp)	! block 4
	lw	s5, -24(sp)	! block 4
	lw	s6, -28(sp)	! block 4
	lw	s7, -32(sp)	! block 4
	lw	s8, -36(sp)	! block 4
	lw	s9, -40(sp)	! block 4
	lw	s10, -44(sp)	! block 4
	flw	f20, -48(sp)	! block 4
	flw	f21, -52(sp)	! block 4
	ret
trace_ray.2865:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	sw	s3, -16(sp)	! block 1
	sw	s4, -20(sp)	! block 1
	sw	s5, -24(sp)	! block 1
	sw	s6, -28(sp)	! block 1
	sw	s7, -32(sp)	! block 1
	lw	t0, 84(a6)	! block 1
	sw	t0, -36(sp)	! block 1
	lw	t0, 80(a6)	! block 1
	sw	t0, -40(sp)	! block 1
	lw	t0, 76(a6)	! block 1
	sw	t0, -44(sp)	! block 1
	lw	t0, 72(a6)	! block 1
	sw	t0, -48(sp)	! block 1
	lw	s7, 68(a6)	! block 1
	lw	t0, 64(a6)	! block 1
	sw	t0, -52(sp)	! block 1
	lw	t0, 60(a6)	! block 1
	sw	t0, -56(sp)	! block 1
	lw	t0, 56(a6)	! block 1
	sw	t0, -60(sp)	! block 1
	lw	t0, 52(a6)	! block 1
	sw	t0, -64(sp)	! block 1
	lw	t0, 48(a6)	! block 1
	sw	t0, -68(sp)	! block 1
	lw	t0, 44(a6)	! block 1
	sw	t0, -72(sp)	! block 1
	lw	t0, 40(a6)	! block 1
	sw	t0, -76(sp)	! block 1
	lw	s5, 36(a6)	! block 1
	lw	t0, 32(a6)	! block 1
	sw	t0, -80(sp)	! block 1
	lw	t0, 28(a6)	! block 1
	sw	t0, -84(sp)	! block 1
	lw	s4, 24(a6)	! block 1
	lw	t0, 20(a6)	! block 1
	sw	t0, -88(sp)	! block 1
	lw	s3, 16(a6)	! block 1
	lw	t0, 12(a6)	! block 1
	sw	t0, -92(sp)	! block 1
	lw	t0, 8(a6)	! block 1
	sw	t0, -96(sp)	! block 1
	lw	t0, 4(a6)	! block 1
	sw	t0, -100(sp)	! block 1
	mv	s2, a0	! block 1
	fsw	f8, -104(sp)	! block 1
	mv	s1, a1	! block 1
	mv	s0, a2	! block 1
	fsw	f9, -108(sp)	! block 1
loop.15501:
	li	t0, 4	! block 2
	blt	t0, s2, bge_else.20631	
	lw	t0, 8(s0)	! block 3
	sw	t0, -112(sp)	! block 3
	la	tmp, l.15295	
	flw	f0, 0(tmp)	! block 3
	lw	t0, -48(sp)	! block 3
	fsw	f0, 0(t0)	! block 3
	lw	t0, -72(sp)	! block 3
	lw	a1, 0(t0)	! block 3
	lw	a6, -44(sp)	! block 3
	mv	a0, zero	! block 3
	mv	a2, s1	! block 3
	subi	sp, sp, 120	! block 3
	sw	ra, 0(sp)	! block 3
	lw	tmp, 0(a6)	! block 3
	jalr	ra, tmp, 0	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 120	! block 3
	lw	t0, -48(sp)	! block 3
	flw	f1, 0(t0)	! block 3
	la	tmp, l.15030	
	flw	f0, 0(tmp)	! block 3
	fless	t0, f0, f1	! block 3
	bne	t0, zero, beq_else.20632	
	li	t0, 0	! block 5
	jal	zero, beq_cont.20633	
beq_else.20632:
	la	tmp, l.15346	
	flw	f0, 0(tmp)	! block 6
	fless	t0, f1, f0	! block 6
beq_cont.20633:
	bne	t0, zero, beq_else.20634	
	li	t1, -1	! block 8
	slli	t2, s2, 2	! block 8
	lw	t0, -112(sp)	! block 8
	add	t0, t0, t2	! block 8
	sw	t1, 0(t0)	! block 8
	bne	s2, zero, beq_else.20635	
	lw	s0, -4(sp)	! block 10
	lw	s1, -8(sp)	! block 10
	lw	s2, -12(sp)	! block 10
	lw	s3, -16(sp)	! block 10
	lw	s4, -20(sp)	! block 10
	lw	s5, -24(sp)	! block 10
	lw	s6, -28(sp)	! block 10
	lw	s7, -32(sp)	! block 10
	ret
beq_else.20635:
	flw	f0, 0(s1)	! block 11
	flw	f1, 0(s4)	! block 11
	fmul	f0, f0, f1	! block 11
	flw	f1, 4(s1)	! block 11
	flw	f2, 4(s4)	! block 11
	fmul	f1, f1, f2	! block 11
	fadd	f0, f0, f1	! block 11
	flw	f1, 8(s1)	! block 11
	flw	f2, 8(s4)	! block 11
	fmul	f1, f1, f2	! block 11
	fadd	f0, f0, f1	! block 11
	fneg	f1, f0	! block 11
	fispos	t0, f1	! block 11
	bne	t0, zero, beq_else.20636	
	lw	s0, -4(sp)	! block 12
	lw	s1, -8(sp)	! block 12
	lw	s2, -12(sp)	! block 12
	lw	s3, -16(sp)	! block 12
	lw	s4, -20(sp)	! block 12
	lw	s5, -24(sp)	! block 12
	lw	s6, -28(sp)	! block 12
	lw	s7, -32(sp)	! block 12
	ret
beq_else.20636:
	fsqr	f0, f1	! block 13
	fmul	f1, f0, f1	! block 13
	flw	f0, -104(sp)	! block 13
	fmul	f0, f1, f0	! block 13
	lw	t0, -100(sp)	! block 13
	flw	f1, 0(t0)	! block 13
	fmul	f1, f0, f1	! block 13
	lw	t0, -68(sp)	! block 13
	flw	f0, 0(t0)	! block 13
	fadd	f0, f0, f1	! block 13
	lw	t0, -68(sp)	! block 13
	fsw	f0, 0(t0)	! block 13
	lw	t0, -68(sp)	! block 13
	flw	f0, 4(t0)	! block 13
	fadd	f0, f0, f1	! block 13
	lw	t0, -68(sp)	! block 13
	fsw	f0, 4(t0)	! block 13
	lw	t0, -68(sp)	! block 13
	flw	f0, 8(t0)	! block 13
	fadd	f0, f0, f1	! block 13
	lw	s0, -4(sp)	! block 13
	lw	s1, -8(sp)	! block 13
	lw	s2, -12(sp)	! block 13
	lw	s3, -16(sp)	! block 13
	lw	s4, -20(sp)	! block 13
	lw	s5, -24(sp)	! block 13
	lw	s6, -28(sp)	! block 13
	lw	s7, -32(sp)	! block 13
	lw	t0, -68(sp)	! block 13
	fsw	f0, 8(t0)	! block 13
	ret
beq_else.20634:
	lw	t0, -92(sp)	! block 9
	lw	t0, 0(t0)	! block 9
	sw	t0, -116(sp)	! block 9
	lw	t0, -116(sp)	! block 9
	slli	t1, t0, 2	! block 9
	lw	t0, -76(sp)	! block 9
	add	t0, t0, t1	! block 9
	lw	s6, 0(t0)	! block 9
	lw	t0, 8(s6)	! block 9
	sw	t0, -120(sp)	! block 9
	lw	t0, 28(s6)	! block 9
	flw	f1, 0(t0)	! block 9
	flw	f0, -104(sp)	! block 9
	fmul	f0, f1, f0	! block 9
	fsw	f0, -124(sp)	! block 9
	lw	t1, 4(s6)	! block 9
	li	t0, 1	! block 9
	bne	t1, t0, beq_else.20637	
	lw	t0, -88(sp)	! block 14
	lw	t0, 0(t0)	! block 14
	la	tmp, l.14369	
	flw	f0, 0(tmp)	! block 14
	fsw	f0, 0(s5)	! block 14
	fsw	f0, 4(s5)	! block 14
	fsw	f0, 8(s5)	! block 14
	subi	t1, t0, 1	! block 14
	slli	t0, t1, 2	! block 14
	add	t0, s1, t0	! block 14
	flw	f0, 0(t0)	! block 14
	fiszero	t0, f0	! block 14
	bne	t0, zero, beq_else.20639	
	fispos	t0, f0	! block 16
	bne	t0, zero, beq_else.20641	
	la	tmp, l.14657	
	flw	f0, 0(tmp)	! block 18
	jal	zero, beq_cont.20642	
beq_else.20641:
	la	tmp, l.14329	
	flw	f0, 0(tmp)	! block 19
beq_cont.20642:
	jal	zero, beq_cont.20640	
beq_else.20639:
	la	tmp, l.14369	
	flw	f0, 0(tmp)	! block 17
beq_cont.20640:
	fneg	f0, f0	! block 21
	slli	t0, t1, 2	! block 21
	add	t0, s5, t0	! block 21
	fsw	f0, 0(t0)	! block 21
	jal	zero, beq_cont.20638	
beq_else.20637:
	li	t0, 2	! block 15
	bne	t1, t0, beq_else.20643	
	lw	t0, 16(s6)	! block 22
	flw	f0, 0(t0)	! block 22
	fneg	f0, f0	! block 22
	fsw	f0, 0(s5)	! block 22
	lw	t0, 16(s6)	! block 22
	flw	f0, 4(t0)	! block 22
	fneg	f0, f0	! block 22
	fsw	f0, 4(s5)	! block 22
	lw	t0, 16(s6)	! block 22
	flw	f0, 8(t0)	! block 22
	fneg	f0, f0	! block 22
	fsw	f0, 8(s5)	! block 22
	jal	zero, beq_cont.20644	
beq_else.20643:
	lw	a6, -96(sp)	! block 23
	mv	a0, s6	! block 23
	subi	sp, sp, 128	! block 23
	sw	ra, 0(sp)	! block 23
	lw	tmp, 0(a6)	! block 23
	jalr	ra, tmp, 0	! block 23
	lw	ra, 0(sp)	! block 23
	addi	sp, sp, 128	! block 23
beq_cont.20644:
beq_cont.20638:
	flw	f0, 0(s3)	! block 25
	lw	t0, -56(sp)	! block 25
	fsw	f0, 0(t0)	! block 25
	flw	f0, 4(s3)	! block 25
	lw	t0, -56(sp)	! block 25
	fsw	f0, 4(t0)	! block 25
	flw	f0, 8(s3)	! block 25
	lw	t0, -56(sp)	! block 25
	fsw	f0, 8(t0)	! block 25
	lw	a6, -36(sp)	! block 25
	mv	a0, s6	! block 25
	mv	a1, s3	! block 25
	subi	sp, sp, 128	! block 25
	sw	ra, 0(sp)	! block 25
	lw	tmp, 0(a6)	! block 25
	jalr	ra, tmp, 0	! block 25
	lw	ra, 0(sp)	! block 25
	addi	sp, sp, 128	! block 25
	lw	t0, -116(sp)	! block 25
	slli	t1, t0, 2	! block 25
	lw	t0, -88(sp)	! block 25
	lw	t0, 0(t0)	! block 25
	add	t1, t1, t0	! block 25
	slli	t2, s2, 2	! block 25
	lw	t0, -112(sp)	! block 25
	add	t0, t0, t2	! block 25
	sw	t1, 0(t0)	! block 25
	lw	t0, 4(s0)	! block 25
	slli	t1, s2, 2	! block 25
	add	t0, t0, t1	! block 25
	lw	t0, 0(t0)	! block 25
	flw	f0, 0(s3)	! block 25
	fsw	f0, 0(t0)	! block 25
	flw	f0, 4(s3)	! block 25
	fsw	f0, 4(t0)	! block 25
	flw	f0, 8(s3)	! block 25
	fsw	f0, 8(t0)	! block 25
	lw	t2, 12(s0)	! block 25
	lw	t0, 28(s6)	! block 25
	flw	f0, 0(t0)	! block 25
	la	tmp, l.15409	
	flw	f1, 0(tmp)	! block 25
	fless	t0, f0, f1	! block 25
	li	t1, 0	! block 25
	bne	t0, zero, beq_else.20645	
	li	t0, 1	! block 26
	slli	t1, s2, 2	! block 26
	add	t1, t2, t1	! block 26
	sw	t0, 0(t1)	! block 26
	lw	t1, 16(s0)	! block 26
	slli	t0, s2, 2	! block 26
	add	t0, t1, t0	! block 26
	lw	t0, 0(t0)	! block 26
	flw	f0, 0(s7)	! block 26
	fsw	f0, 0(t0)	! block 26
	flw	f0, 4(s7)	! block 26
	fsw	f0, 4(t0)	! block 26
	flw	f0, 8(s7)	! block 26
	fsw	f0, 8(t0)	! block 26
	slli	t0, s2, 2	! block 26
	add	t0, t1, t0	! block 26
	lw	t0, 0(t0)	! block 26
	la	tmp, l.15552	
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
	lw	t0, 28(s0)	! block 26
	slli	t1, s2, 2	! block 26
	add	t0, t0, t1	! block 26
	lw	t0, 0(t0)	! block 26
	flw	f0, 0(s5)	! block 26
	fsw	f0, 0(t0)	! block 26
	flw	f0, 4(s5)	! block 26
	fsw	f0, 4(t0)	! block 26
	flw	f0, 8(s5)	! block 26
	fsw	f0, 8(t0)	! block 26
	jal	zero, beq_cont.20646	
beq_else.20645:
	slli	t0, s2, 2	! block 27
	add	t0, t2, t0	! block 27
	sw	t1, 0(t0)	! block 27
beq_cont.20646:
	la	tmp, l.15566	
	flw	f5, 0(tmp)	! block 28
	flw	f1, 0(s1)	! block 28
	flw	f0, 0(s5)	! block 28
	fmul	f2, f1, f0	! block 28
	flw	f3, 4(s1)	! block 28
	flw	f4, 4(s5)	! block 28
	fmul	f3, f3, f4	! block 28
	fadd	f2, f2, f3	! block 28
	flw	f3, 8(s1)	! block 28
	flw	f4, 8(s5)	! block 28
	fmul	f3, f3, f4	! block 28
	fadd	f2, f2, f3	! block 28
	fmul	f2, f5, f2	! block 28
	fmul	f0, f0, f2	! block 28
	fadd	f0, f0, f1	! block 28
	fsw	f0, 0(s1)	! block 28
	flw	f0, 4(s1)	! block 28
	flw	f1, 4(s5)	! block 28
	fmul	f1, f1, f2	! block 28
	fadd	f0, f0, f1	! block 28
	fsw	f0, 4(s1)	! block 28
	flw	f0, 8(s1)	! block 28
	flw	f1, 8(s5)	! block 28
	fmul	f1, f1, f2	! block 28
	fadd	f0, f0, f1	! block 28
	fsw	f0, 8(s1)	! block 28
	lw	t0, 28(s6)	! block 28
	flw	f1, 4(t0)	! block 28
	flw	f0, -104(sp)	! block 28
	fmul	f0, f1, f0	! block 28
	fsw	f0, -128(sp)	! block 28
	lw	t0, -72(sp)	! block 28
	lw	a1, 0(t0)	! block 28
	lw	a6, -60(sp)	! block 28
	mv	a0, zero	! block 28
	subi	sp, sp, 136	! block 28
	sw	ra, 0(sp)	! block 28
	lw	tmp, 0(a6)	! block 28
	jalr	ra, tmp, 0	! block 28
	lw	ra, 0(sp)	! block 28
	addi	sp, sp, 136	! block 28
	bne	a0, zero, beq_else.20647	
	flw	f0, 0(s5)	! block 29
	flw	f1, 0(s4)	! block 29
	fmul	f0, f0, f1	! block 29
	flw	f1, 4(s5)	! block 29
	flw	f2, 4(s4)	! block 29
	fmul	f1, f1, f2	! block 29
	fadd	f0, f0, f1	! block 29
	flw	f1, 8(s5)	! block 29
	flw	f2, 8(s4)	! block 29
	fmul	f1, f1, f2	! block 29
	fadd	f0, f0, f1	! block 29
	fneg	f1, f0	! block 29
	flw	f0, -124(sp)	! block 29
	fmul	f3, f1, f0	! block 29
	flw	f0, 0(s1)	! block 29
	flw	f1, 0(s4)	! block 29
	fmul	f0, f0, f1	! block 29
	flw	f1, 4(s1)	! block 29
	flw	f2, 4(s4)	! block 29
	fmul	f1, f1, f2	! block 29
	fadd	f0, f0, f1	! block 29
	flw	f1, 8(s1)	! block 29
	flw	f2, 8(s4)	! block 29
	fmul	f1, f1, f2	! block 29
	fadd	f0, f0, f1	! block 29
	fneg	f2, f0	! block 29
	fispos	t0, f3	! block 29
	bne	t0, zero, beq_else.20649	
	jal	zero, beq_cont.20650	
beq_else.20649:
	lw	t0, -68(sp)	! block 32
	flw	f0, 0(t0)	! block 32
	flw	f1, 0(s7)	! block 32
	fmul	f1, f1, f3	! block 32
	fadd	f0, f0, f1	! block 32
	lw	t0, -68(sp)	! block 32
	fsw	f0, 0(t0)	! block 32
	lw	t0, -68(sp)	! block 32
	flw	f0, 4(t0)	! block 32
	flw	f1, 4(s7)	! block 32
	fmul	f1, f1, f3	! block 32
	fadd	f0, f0, f1	! block 32
	lw	t0, -68(sp)	! block 32
	fsw	f0, 4(t0)	! block 32
	lw	t0, -68(sp)	! block 32
	flw	f0, 8(t0)	! block 32
	flw	f1, 8(s7)	! block 32
	fmul	f1, f1, f3	! block 32
	fadd	f0, f0, f1	! block 32
	lw	t0, -68(sp)	! block 32
	fsw	f0, 8(t0)	! block 32
beq_cont.20650:
	fispos	t0, f2	! block 33
	bne	t0, zero, beq_else.20651	
	jal	zero, beq_cont.20652	
beq_else.20651:
	fsqr	f0, f2	! block 35
	fsqr	f1, f0	! block 35
	flw	f0, -128(sp)	! block 35
	fmul	f1, f1, f0	! block 35
	lw	t0, -68(sp)	! block 35
	flw	f0, 0(t0)	! block 35
	fadd	f0, f0, f1	! block 35
	lw	t0, -68(sp)	! block 35
	fsw	f0, 0(t0)	! block 35
	lw	t0, -68(sp)	! block 35
	flw	f0, 4(t0)	! block 35
	fadd	f0, f0, f1	! block 35
	lw	t0, -68(sp)	! block 35
	fsw	f0, 4(t0)	! block 35
	lw	t0, -68(sp)	! block 35
	flw	f0, 8(t0)	! block 35
	fadd	f0, f0, f1	! block 35
	lw	t0, -68(sp)	! block 35
	fsw	f0, 8(t0)	! block 35
beq_cont.20652:
	jal	zero, beq_cont.20648	
beq_else.20647:
beq_cont.20648:
	flw	f0, 0(s3)	! block 37
	lw	t0, -52(sp)	! block 37
	fsw	f0, 0(t0)	! block 37
	flw	f0, 4(s3)	! block 37
	lw	t0, -52(sp)	! block 37
	fsw	f0, 4(t0)	! block 37
	flw	f0, 8(s3)	! block 37
	lw	t0, -52(sp)	! block 37
	fsw	f0, 8(t0)	! block 37
	lw	t0, -84(sp)	! block 37
	lw	t0, 0(t0)	! block 37
	subi	a1, t0, 1	! block 37
	lw	a6, -64(sp)	! block 37
	mv	a0, s3	! block 37
	subi	sp, sp, 136	! block 37
	sw	ra, 0(sp)	! block 37
	lw	tmp, 0(a6)	! block 37
	jalr	ra, tmp, 0	! block 37
	lw	ra, 0(sp)	! block 37
	addi	sp, sp, 136	! block 37
	lw	t0, -80(sp)	! block 37
	lw	t0, 0(t0)	! block 37
	subi	a0, t0, 1	! block 37
	lw	a6, -40(sp)	! block 37
	mv	a1, s1	! block 37
	flw	f8, -124(sp)	! block 37
	flw	f9, -128(sp)	! block 37
	subi	sp, sp, 136	! block 37
	sw	ra, 0(sp)	! block 37
	lw	tmp, 0(a6)	! block 37
	jalr	ra, tmp, 0	! block 37
	lw	ra, 0(sp)	! block 37
	addi	sp, sp, 136	! block 37
	la	tmp, l.15625	
	flw	f1, 0(tmp)	! block 37
	flw	f0, -104(sp)	! block 37
	fless	t0, f1, f0	! block 37
	bne	t0, zero, beq_else.20653	
	lw	s0, -4(sp)	! block 38
	lw	s1, -8(sp)	! block 38
	lw	s2, -12(sp)	! block 38
	lw	s3, -16(sp)	! block 38
	lw	s4, -20(sp)	! block 38
	lw	s5, -24(sp)	! block 38
	lw	s6, -28(sp)	! block 38
	lw	s7, -32(sp)	! block 38
	ret
beq_else.20653:
	li	t0, 4	! block 39
	blt	s2, t0, bge_else.20654	
	jal	zero, bge_cont.20655	
bge_else.20654:
	addi	t0, s2, 1	! block 41
	li	t1, -1	! block 41
	slli	t2, t0, 2	! block 41
	lw	t0, -112(sp)	! block 41
	add	t0, t0, t2	! block 41
	sw	t1, 0(t0)	! block 41
bge_cont.20655:
	li	t1, 2	! block 42
	lw	t0, -120(sp)	! block 42
	bne	t0, t1, beq_else.20656	
	la	tmp, l.14329	
	flw	f0, 0(tmp)	! block 43
	lw	t0, 28(s6)	! block 43
	flw	f1, 0(t0)	! block 43
	fsub	f1, f0, f1	! block 43
	flw	f0, -104(sp)	! block 43
	fmul	f1, f1, f0	! block 43
	addi	t2, s2, 1	! block 43
	lw	t0, -48(sp)	! block 43
	flw	f2, 0(t0)	! block 43
	flw	f0, -108(sp)	! block 43
	fadd	f0, f2, f0	! block 43
	mv	t1, s1	! block 43
	mv	t0, s0	! block 43
	mv	s2, t2	! block 43
	fsw	f1, -104(sp)	! block 43
	mv	s1, t1	! block 43
	mv	s0, t0	! block 43
	fsw	f0, -108(sp)	! block 43
	beq zero, zero, 	loop.15501
beq_else.20656:
	lw	s0, -4(sp)	! block 44
	lw	s1, -8(sp)	! block 44
	lw	s2, -12(sp)	! block 44
	lw	s3, -16(sp)	! block 44
	lw	s4, -20(sp)	! block 44
	lw	s5, -24(sp)	! block 44
	lw	s6, -28(sp)	! block 44
	lw	s7, -32(sp)	! block 44
	ret
bge_else.20631:
	lw	s0, -4(sp)	! block 4
	lw	s1, -8(sp)	! block 4
	lw	s2, -12(sp)	! block 4
	lw	s3, -16(sp)	! block 4
	lw	s4, -20(sp)	! block 4
	lw	s5, -24(sp)	! block 4
	lw	s6, -28(sp)	! block 4
	lw	s7, -32(sp)	! block 4
	ret
trace_diffuse_ray.2871:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	sw	s3, -16(sp)	! block 1
	mv	t0, a6	! block 1
	sw	a0, -20(sp)	! block 1
	fsw	f8, -24(sp)	! block 1
	lw	t1, 56(t0)	! block 1
	sw	t1, -28(sp)	! block 1
	lw	a6, 52(t0)	! block 1
	lw	s0, 48(t0)	! block 1
	lw	s3, 44(t0)	! block 1
	lw	t1, 40(t0)	! block 1
	sw	t1, -32(sp)	! block 1
	lw	t1, 36(t0)	! block 1
	sw	t1, -36(sp)	! block 1
	lw	t1, 32(t0)	! block 1
	sw	t1, -40(sp)	! block 1
	lw	s2, 28(t0)	! block 1
	lw	s1, 24(t0)	! block 1
	lw	t1, 20(t0)	! block 1
	sw	t1, -44(sp)	! block 1
	lw	t1, 16(t0)	! block 1
	sw	t1, -48(sp)	! block 1
	lw	t1, 12(t0)	! block 1
	sw	t1, -52(sp)	! block 1
	lw	t1, 8(t0)	! block 1
	sw	t1, -56(sp)	! block 1
	lw	t0, 4(t0)	! block 1
	sw	t0, -60(sp)	! block 1
	la	tmp, l.15295	
	flw	f0, 0(tmp)	! block 1
	fsw	f0, 0(s0)	! block 1
	lw	t0, -36(sp)	! block 1
	lw	a1, 0(t0)	! block 1
	mv	a0, zero	! block 1
	lw	a2, -20(sp)	! block 1
	subi	sp, sp, 64	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(a6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 64	! block 1
	flw	f1, 0(s0)	! block 1
	la	tmp, l.15030	
	flw	f0, 0(tmp)	! block 1
	fless	t0, f0, f1	! block 1
	bne	t0, zero, beq_else.20657	
	li	t0, 0	! block 2
	jal	zero, beq_cont.20658	
beq_else.20657:
	la	tmp, l.15346	
	flw	f0, 0(tmp)	! block 3
	fless	t0, f1, f0	! block 3
beq_cont.20658:
	bne	t0, zero, beq_else.20659	
	lw	s0, -4(sp)	! block 5
	lw	s1, -8(sp)	! block 5
	lw	s2, -12(sp)	! block 5
	lw	s3, -16(sp)	! block 5
	ret
beq_else.20659:
	lw	t0, -52(sp)	! block 6
	lw	t0, 0(t0)	! block 6
	slli	t1, t0, 2	! block 6
	lw	t0, -40(sp)	! block 6
	add	t0, t0, t1	! block 6
	lw	s0, 0(t0)	! block 6
	lw	t0, -20(sp)	! block 6
	lw	t2, 0(t0)	! block 6
	lw	t1, 4(s0)	! block 6
	li	t0, 1	! block 6
	bne	t1, t0, beq_else.20660	
	lw	t0, -44(sp)	! block 7
	lw	t0, 0(t0)	! block 7
	la	tmp, l.14369	
	flw	f0, 0(tmp)	! block 7
	fsw	f0, 0(s2)	! block 7
	fsw	f0, 4(s2)	! block 7
	fsw	f0, 8(s2)	! block 7
	subi	t1, t0, 1	! block 7
	slli	t0, t1, 2	! block 7
	add	t0, t2, t0	! block 7
	flw	f0, 0(t0)	! block 7
	fiszero	t0, f0	! block 7
	bne	t0, zero, beq_else.20662	
	fispos	t0, f0	! block 9
	bne	t0, zero, beq_else.20664	
	la	tmp, l.14657	
	flw	f0, 0(tmp)	! block 11
	jal	zero, beq_cont.20665	
beq_else.20664:
	la	tmp, l.14329	
	flw	f0, 0(tmp)	! block 12
beq_cont.20665:
	jal	zero, beq_cont.20663	
beq_else.20662:
	la	tmp, l.14369	
	flw	f0, 0(tmp)	! block 10
beq_cont.20663:
	fneg	f0, f0	! block 14
	slli	t0, t1, 2	! block 14
	add	t0, s2, t0	! block 14
	fsw	f0, 0(t0)	! block 14
	jal	zero, beq_cont.20661	
beq_else.20660:
	li	t0, 2	! block 8
	bne	t1, t0, beq_else.20666	
	lw	t0, 16(s0)	! block 15
	flw	f0, 0(t0)	! block 15
	fneg	f0, f0	! block 15
	fsw	f0, 0(s2)	! block 15
	lw	t0, 16(s0)	! block 15
	flw	f0, 4(t0)	! block 15
	fneg	f0, f0	! block 15
	fsw	f0, 4(s2)	! block 15
	lw	t0, 16(s0)	! block 15
	flw	f0, 8(t0)	! block 15
	fneg	f0, f0	! block 15
	fsw	f0, 8(s2)	! block 15
	jal	zero, beq_cont.20667	
beq_else.20666:
	lw	a6, -56(sp)	! block 16
	mv	a0, s0	! block 16
	subi	sp, sp, 64	! block 16
	sw	ra, 0(sp)	! block 16
	lw	tmp, 0(a6)	! block 16
	jalr	ra, tmp, 0	! block 16
	lw	ra, 0(sp)	! block 16
	addi	sp, sp, 64	! block 16
beq_cont.20667:
beq_cont.20661:
	lw	a6, -28(sp)	! block 18
	mv	a0, s0	! block 18
	lw	a1, -48(sp)	! block 18
	subi	sp, sp, 64	! block 18
	sw	ra, 0(sp)	! block 18
	lw	tmp, 0(a6)	! block 18
	jalr	ra, tmp, 0	! block 18
	lw	ra, 0(sp)	! block 18
	addi	sp, sp, 64	! block 18
	lw	t0, -36(sp)	! block 18
	lw	a1, 0(t0)	! block 18
	lw	a6, -32(sp)	! block 18
	mv	a0, zero	! block 18
	subi	sp, sp, 64	! block 18
	sw	ra, 0(sp)	! block 18
	lw	tmp, 0(a6)	! block 18
	jalr	ra, tmp, 0	! block 18
	lw	ra, 0(sp)	! block 18
	addi	sp, sp, 64	! block 18
	bne	a0, zero, beq_else.20668	
	flw	f0, 0(s2)	! block 19
	flw	f1, 0(s1)	! block 19
	fmul	f0, f0, f1	! block 19
	flw	f1, 4(s2)	! block 19
	flw	f2, 4(s1)	! block 19
	fmul	f1, f1, f2	! block 19
	fadd	f0, f0, f1	! block 19
	flw	f1, 8(s2)	! block 19
	flw	f2, 8(s1)	! block 19
	fmul	f1, f1, f2	! block 19
	fadd	f0, f0, f1	! block 19
	fneg	f0, f0	! block 19
	fispos	t0, f0	! block 19
	bne	t0, zero, beq_else.20669	
	la	tmp, l.14369	
	flw	f0, 0(tmp)	! block 21
	jal	zero, beq_cont.20670	
beq_else.20669:
beq_cont.20670:
	flw	f1, -24(sp)	! block 23
	fmul	f0, f0, f1	! block 23
	lw	t0, 28(s0)	! block 23
	flw	f1, 0(t0)	! block 23
	fmul	f2, f0, f1	! block 23
	lw	t0, -60(sp)	! block 23
	flw	f0, 0(t0)	! block 23
	flw	f1, 0(s3)	! block 23
	fmul	f1, f1, f2	! block 23
	fadd	f0, f0, f1	! block 23
	lw	t0, -60(sp)	! block 23
	fsw	f0, 0(t0)	! block 23
	lw	t0, -60(sp)	! block 23
	flw	f0, 4(t0)	! block 23
	flw	f1, 4(s3)	! block 23
	fmul	f1, f1, f2	! block 23
	fadd	f0, f0, f1	! block 23
	lw	t0, -60(sp)	! block 23
	fsw	f0, 4(t0)	! block 23
	lw	t0, -60(sp)	! block 23
	flw	f0, 8(t0)	! block 23
	flw	f1, 8(s3)	! block 23
	fmul	f1, f1, f2	! block 23
	fadd	f0, f0, f1	! block 23
	lw	s0, -4(sp)	! block 23
	lw	s1, -8(sp)	! block 23
	lw	s2, -12(sp)	! block 23
	lw	s3, -16(sp)	! block 23
	lw	t0, -60(sp)	! block 23
	fsw	f0, 8(t0)	! block 23
	ret
beq_else.20668:
	lw	s0, -4(sp)	! block 20
	lw	s1, -8(sp)	! block 20
	lw	s2, -12(sp)	! block 20
	lw	s3, -16(sp)	! block 20
	ret
iter_trace_diffuse_rays.2874:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	sw	s3, -16(sp)	! block 1
	sw	s4, -20(sp)	! block 1
	sw	s5, -24(sp)	! block 1
	sw	s6, -28(sp)	! block 1
	sw	s7, -32(sp)	! block 1
	sw	s8, -36(sp)	! block 1
	sw	s9, -40(sp)	! block 1
	sw	s10, -44(sp)	! block 1
	lw	s9, 52(a6)	! block 1
	lw	s6, 48(a6)	! block 1
	lw	s10, 44(a6)	! block 1
	lw	t0, 40(a6)	! block 1
	sw	t0, -48(sp)	! block 1
	lw	t0, 36(a6)	! block 1
	sw	t0, -52(sp)	! block 1
	lw	s5, 32(a6)	! block 1
	lw	s4, 28(a6)	! block 1
	lw	t0, 24(a6)	! block 1
	sw	t0, -56(sp)	! block 1
	lw	t0, 20(a6)	! block 1
	sw	t0, -60(sp)	! block 1
	lw	t0, 16(a6)	! block 1
	sw	t0, -64(sp)	! block 1
	lw	t0, 12(a6)	! block 1
	sw	t0, -68(sp)	! block 1
	lw	t0, 8(a6)	! block 1
	sw	t0, -72(sp)	! block 1
	lw	s3, 4(a6)	! block 1
	mv	s7, a0	! block 1
	mv	s1, a1	! block 1
	sw	a2, -76(sp)	! block 1
	mv	s0, a3	! block 1
loop.15690:
	blt	s0, zero, bge_else.20671	
	slli	t0, s0, 2	! block 3
	add	t0, s7, t0	! block 3
	lw	t0, 0(t0)	! block 3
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
	bne	t0, zero, beq_else.20672	
	slli	t0, s0, 2	! block 5
	add	t0, s7, t0	! block 5
	lw	s8, 0(t0)	! block 5
	la	tmp, l.15739	
	flw	f0, 0(tmp)	! block 5
	finv	f0, f0	! block 5
	fmul	f0, f1, f0	! block 5
	fsw	f0, -80(sp)	! block 5
	lw	a6, -56(sp)	! block 5
	mv	a0, s8	! block 5
	subi	sp, sp, 88	! block 5
	sw	ra, 0(sp)	! block 5
	lw	tmp, 0(a6)	! block 5
	jalr	ra, tmp, 0	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 88	! block 5
	bne	a0, zero, beq_else.20674	
	jal	zero, beq_cont.20675	
beq_else.20674:
	lw	t0, -68(sp)	! block 8
	lw	t0, 0(t0)	! block 8
	slli	t1, t0, 2	! block 8
	lw	t0, -52(sp)	! block 8
	add	t0, t0, t1	! block 8
	lw	s2, 0(t0)	! block 8
	lw	t2, 0(s8)	! block 8
	lw	t1, 4(s2)	! block 8
	li	t0, 1	! block 8
	bne	t1, t0, beq_else.20676	
	lw	t0, -60(sp)	! block 9
	lw	t0, 0(t0)	! block 9
	la	tmp, l.14369	
	flw	f0, 0(tmp)	! block 9
	fsw	f0, 0(s5)	! block 9
	fsw	f0, 4(s5)	! block 9
	fsw	f0, 8(s5)	! block 9
	subi	t1, t0, 1	! block 9
	slli	t0, t1, 2	! block 9
	add	t0, t2, t0	! block 9
	flw	f0, 0(t0)	! block 9
	fiszero	t0, f0	! block 9
	bne	t0, zero, beq_else.20678	
	fispos	t0, f0	! block 11
	bne	t0, zero, beq_else.20680	
	la	tmp, l.14657	
	flw	f0, 0(tmp)	! block 13
	jal	zero, beq_cont.20681	
beq_else.20680:
	la	tmp, l.14329	
	flw	f0, 0(tmp)	! block 14
beq_cont.20681:
	jal	zero, beq_cont.20679	
beq_else.20678:
	la	tmp, l.14369	
	flw	f0, 0(tmp)	! block 12
beq_cont.20679:
	fneg	f0, f0	! block 16
	slli	t0, t1, 2	! block 16
	add	t0, s5, t0	! block 16
	fsw	f0, 0(t0)	! block 16
	jal	zero, beq_cont.20677	
beq_else.20676:
	li	t0, 2	! block 10
	bne	t1, t0, beq_else.20682	
	lw	t0, 16(s2)	! block 17
	flw	f0, 0(t0)	! block 17
	fneg	f0, f0	! block 17
	fsw	f0, 0(s5)	! block 17
	lw	t0, 16(s2)	! block 17
	flw	f0, 4(t0)	! block 17
	fneg	f0, f0	! block 17
	fsw	f0, 4(s5)	! block 17
	lw	t0, 16(s2)	! block 17
	flw	f0, 8(t0)	! block 17
	fneg	f0, f0	! block 17
	fsw	f0, 8(s5)	! block 17
	jal	zero, beq_cont.20683	
beq_else.20682:
	lw	a6, -72(sp)	! block 18
	mv	a0, s2	! block 18
	subi	sp, sp, 88	! block 18
	sw	ra, 0(sp)	! block 18
	lw	tmp, 0(a6)	! block 18
	jalr	ra, tmp, 0	! block 18
	lw	ra, 0(sp)	! block 18
	addi	sp, sp, 88	! block 18
beq_cont.20683:
beq_cont.20677:
	mv	a6, s9	! block 20
	mv	a0, s2	! block 20
	lw	a1, -64(sp)	! block 20
	subi	sp, sp, 88	! block 20
	sw	ra, 0(sp)	! block 20
	lw	tmp, 0(a6)	! block 20
	jalr	ra, tmp, 0	! block 20
	lw	ra, 0(sp)	! block 20
	addi	sp, sp, 88	! block 20
	lw	t0, -48(sp)	! block 20
	lw	a1, 0(t0)	! block 20
	mv	a6, s10	! block 20
	mv	a0, zero	! block 20
	subi	sp, sp, 88	! block 20
	sw	ra, 0(sp)	! block 20
	lw	tmp, 0(a6)	! block 20
	jalr	ra, tmp, 0	! block 20
	lw	ra, 0(sp)	! block 20
	addi	sp, sp, 88	! block 20
	bne	a0, zero, beq_else.20684	
	flw	f0, 0(s5)	! block 21
	flw	f1, 0(s4)	! block 21
	fmul	f0, f0, f1	! block 21
	flw	f1, 4(s5)	! block 21
	flw	f2, 4(s4)	! block 21
	fmul	f1, f1, f2	! block 21
	fadd	f0, f0, f1	! block 21
	flw	f1, 8(s5)	! block 21
	flw	f2, 8(s4)	! block 21
	fmul	f1, f1, f2	! block 21
	fadd	f0, f0, f1	! block 21
	fneg	f0, f0	! block 21
	fispos	t0, f0	! block 21
	bne	t0, zero, beq_else.20686	
	la	tmp, l.14369	
	flw	f0, 0(tmp)	! block 23
	jal	zero, beq_cont.20687	
beq_else.20686:
beq_cont.20687:
	flw	f1, -80(sp)	! block 25
	fmul	f0, f1, f0	! block 25
	lw	t0, 28(s2)	! block 25
	flw	f1, 0(t0)	! block 25
	fmul	f2, f0, f1	! block 25
	flw	f0, 0(s3)	! block 25
	flw	f1, 0(s6)	! block 25
	fmul	f1, f1, f2	! block 25
	fadd	f0, f0, f1	! block 25
	fsw	f0, 0(s3)	! block 25
	flw	f0, 4(s3)	! block 25
	flw	f1, 4(s6)	! block 25
	fmul	f1, f1, f2	! block 25
	fadd	f0, f0, f1	! block 25
	fsw	f0, 4(s3)	! block 25
	flw	f0, 8(s3)	! block 25
	flw	f1, 8(s6)	! block 25
	fmul	f1, f1, f2	! block 25
	fadd	f0, f0, f1	! block 25
	fsw	f0, 8(s3)	! block 25
	jal	zero, beq_cont.20685	
beq_else.20684:
beq_cont.20685:
beq_cont.20675:
	jal	zero, beq_cont.20673	
beq_else.20672:
	addi	t0, s0, 1	! block 6
	slli	t0, t0, 2	! block 6
	add	t0, s7, t0	! block 6
	lw	s8, 0(t0)	! block 6
	la	tmp, l.15699	
	flw	f0, 0(tmp)	! block 6
	finv	f0, f0	! block 6
	fmul	f0, f1, f0	! block 6
	fsw	f0, -84(sp)	! block 6
	lw	a6, -56(sp)	! block 6
	mv	a0, s8	! block 6
	subi	sp, sp, 88	! block 6
	sw	ra, 0(sp)	! block 6
	lw	tmp, 0(a6)	! block 6
	jalr	ra, tmp, 0	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 88	! block 6
	bne	a0, zero, beq_else.20688	
	jal	zero, beq_cont.20689	
beq_else.20688:
	lw	t0, -68(sp)	! block 29
	lw	t0, 0(t0)	! block 29
	slli	t1, t0, 2	! block 29
	lw	t0, -52(sp)	! block 29
	add	t0, t0, t1	! block 29
	lw	s2, 0(t0)	! block 29
	lw	t2, 0(s8)	! block 29
	lw	t1, 4(s2)	! block 29
	li	t0, 1	! block 29
	bne	t1, t0, beq_else.20690	
	lw	t0, -60(sp)	! block 30
	lw	t0, 0(t0)	! block 30
	la	tmp, l.14369	
	flw	f0, 0(tmp)	! block 30
	fsw	f0, 0(s5)	! block 30
	fsw	f0, 4(s5)	! block 30
	fsw	f0, 8(s5)	! block 30
	subi	t1, t0, 1	! block 30
	slli	t0, t1, 2	! block 30
	add	t0, t2, t0	! block 30
	flw	f0, 0(t0)	! block 30
	fiszero	t0, f0	! block 30
	bne	t0, zero, beq_else.20692	
	fispos	t0, f0	! block 32
	bne	t0, zero, beq_else.20694	
	la	tmp, l.14657	
	flw	f0, 0(tmp)	! block 34
	jal	zero, beq_cont.20695	
beq_else.20694:
	la	tmp, l.14329	
	flw	f0, 0(tmp)	! block 35
beq_cont.20695:
	jal	zero, beq_cont.20693	
beq_else.20692:
	la	tmp, l.14369	
	flw	f0, 0(tmp)	! block 33
beq_cont.20693:
	fneg	f0, f0	! block 37
	slli	t0, t1, 2	! block 37
	add	t0, s5, t0	! block 37
	fsw	f0, 0(t0)	! block 37
	jal	zero, beq_cont.20691	
beq_else.20690:
	li	t0, 2	! block 31
	bne	t1, t0, beq_else.20696	
	lw	t0, 16(s2)	! block 38
	flw	f0, 0(t0)	! block 38
	fneg	f0, f0	! block 38
	fsw	f0, 0(s5)	! block 38
	lw	t0, 16(s2)	! block 38
	flw	f0, 4(t0)	! block 38
	fneg	f0, f0	! block 38
	fsw	f0, 4(s5)	! block 38
	lw	t0, 16(s2)	! block 38
	flw	f0, 8(t0)	! block 38
	fneg	f0, f0	! block 38
	fsw	f0, 8(s5)	! block 38
	jal	zero, beq_cont.20697	
beq_else.20696:
	lw	a6, -72(sp)	! block 39
	mv	a0, s2	! block 39
	subi	sp, sp, 88	! block 39
	sw	ra, 0(sp)	! block 39
	lw	tmp, 0(a6)	! block 39
	jalr	ra, tmp, 0	! block 39
	lw	ra, 0(sp)	! block 39
	addi	sp, sp, 88	! block 39
beq_cont.20697:
beq_cont.20691:
	mv	a6, s9	! block 41
	mv	a0, s2	! block 41
	lw	a1, -64(sp)	! block 41
	subi	sp, sp, 88	! block 41
	sw	ra, 0(sp)	! block 41
	lw	tmp, 0(a6)	! block 41
	jalr	ra, tmp, 0	! block 41
	lw	ra, 0(sp)	! block 41
	addi	sp, sp, 88	! block 41
	lw	t0, -48(sp)	! block 41
	lw	a1, 0(t0)	! block 41
	mv	a6, s10	! block 41
	mv	a0, zero	! block 41
	subi	sp, sp, 88	! block 41
	sw	ra, 0(sp)	! block 41
	lw	tmp, 0(a6)	! block 41
	jalr	ra, tmp, 0	! block 41
	lw	ra, 0(sp)	! block 41
	addi	sp, sp, 88	! block 41
	bne	a0, zero, beq_else.20698	
	flw	f0, 0(s5)	! block 42
	flw	f1, 0(s4)	! block 42
	fmul	f0, f0, f1	! block 42
	flw	f1, 4(s5)	! block 42
	flw	f2, 4(s4)	! block 42
	fmul	f1, f1, f2	! block 42
	fadd	f0, f0, f1	! block 42
	flw	f1, 8(s5)	! block 42
	flw	f2, 8(s4)	! block 42
	fmul	f1, f1, f2	! block 42
	fadd	f0, f0, f1	! block 42
	fneg	f0, f0	! block 42
	fispos	t0, f0	! block 42
	bne	t0, zero, beq_else.20700	
	la	tmp, l.14369	
	flw	f0, 0(tmp)	! block 44
	jal	zero, beq_cont.20701	
beq_else.20700:
beq_cont.20701:
	flw	f1, -84(sp)	! block 46
	fmul	f0, f1, f0	! block 46
	lw	t0, 28(s2)	! block 46
	flw	f1, 0(t0)	! block 46
	fmul	f2, f0, f1	! block 46
	flw	f0, 0(s3)	! block 46
	flw	f1, 0(s6)	! block 46
	fmul	f1, f1, f2	! block 46
	fadd	f0, f0, f1	! block 46
	fsw	f0, 0(s3)	! block 46
	flw	f0, 4(s3)	! block 46
	flw	f1, 4(s6)	! block 46
	fmul	f1, f1, f2	! block 46
	fadd	f0, f0, f1	! block 46
	fsw	f0, 4(s3)	! block 46
	flw	f0, 8(s3)	! block 46
	flw	f1, 8(s6)	! block 46
	fmul	f1, f1, f2	! block 46
	fadd	f0, f0, f1	! block 46
	fsw	f0, 8(s3)	! block 46
	jal	zero, beq_cont.20699	
beq_else.20698:
beq_cont.20699:
beq_cont.20689:
beq_cont.20673:
	subi	t0, s0, 2	! block 49
	mv	t2, s7	! block 49
	mv	t1, s1	! block 49
	lw	t3, -76(sp)	! block 49
	mv	s7, t2	! block 49
	mv	s1, t1	! block 49
	sw	t3, -76(sp)	! block 49
	mv	s0, t0	! block 49
	beq zero, zero, 	loop.15690
bge_else.20671:
	lw	s0, -4(sp)	! block 4
	lw	s1, -8(sp)	! block 4
	lw	s2, -12(sp)	! block 4
	lw	s3, -16(sp)	! block 4
	lw	s4, -20(sp)	! block 4
	lw	s5, -24(sp)	! block 4
	lw	s6, -28(sp)	! block 4
	lw	s7, -32(sp)	! block 4
	lw	s8, -36(sp)	! block 4
	lw	s9, -40(sp)	! block 4
	lw	s10, -44(sp)	! block 4
	ret
trace_diffuse_ray_80percent.2883:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	sw	s3, -16(sp)	! block 1
	sw	s4, -20(sp)	! block 1
	sw	s5, -24(sp)	! block 1
	sw	s6, -28(sp)	! block 1
	sw	s7, -32(sp)	! block 1
	mv	s0, a0	! block 1
	mv	s3, a1	! block 1
	mv	s4, a2	! block 1
	lw	s6, 20(a6)	! block 1
	lw	s5, 16(a6)	! block 1
	lw	s2, 12(a6)	! block 1
	lw	s1, 8(a6)	! block 1
	lw	s7, 4(a6)	! block 1
	bne	s0, zero, beq_else.20702	
	jal	zero, beq_cont.20703	
beq_else.20702:
	lw	t0, 0(s7)	! block 3
	sw	t0, -36(sp)	! block 3
	flw	f0, 0(s4)	! block 3
	fsw	f0, 0(s6)	! block 3
	flw	f0, 4(s4)	! block 3
	fsw	f0, 4(s6)	! block 3
	flw	f0, 8(s4)	! block 3
	fsw	f0, 8(s6)	! block 3
	lw	t0, 0(s2)	! block 3
	subi	a1, t0, 1	! block 3
	mv	a6, s5	! block 3
	mv	a0, s4	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	lw	tmp, 0(a6)	! block 3
	jalr	ra, tmp, 0	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
	li	a3, 118	! block 3
	mv	a6, s1	! block 3
	lw	a0, -36(sp)	! block 3
	mv	a1, s3	! block 3
	mv	a2, s4	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	lw	tmp, 0(a6)	! block 3
	jalr	ra, tmp, 0	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
beq_cont.20703:
	li	t0, 1	! block 4
	bne	s0, t0, beq_else.20704	
	jal	zero, beq_cont.20705	
beq_else.20704:
	lw	t0, 4(s7)	! block 6
	sw	t0, -40(sp)	! block 6
	flw	f0, 0(s4)	! block 6
	fsw	f0, 0(s6)	! block 6
	flw	f0, 4(s4)	! block 6
	fsw	f0, 4(s6)	! block 6
	flw	f0, 8(s4)	! block 6
	fsw	f0, 8(s6)	! block 6
	lw	t0, 0(s2)	! block 6
	subi	a1, t0, 1	! block 6
	mv	a6, s5	! block 6
	mv	a0, s4	! block 6
	subi	sp, sp, 48	! block 6
	sw	ra, 0(sp)	! block 6
	lw	tmp, 0(a6)	! block 6
	jalr	ra, tmp, 0	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 48	! block 6
	li	a3, 118	! block 6
	mv	a6, s1	! block 6
	lw	a0, -40(sp)	! block 6
	mv	a1, s3	! block 6
	mv	a2, s4	! block 6
	subi	sp, sp, 48	! block 6
	sw	ra, 0(sp)	! block 6
	lw	tmp, 0(a6)	! block 6
	jalr	ra, tmp, 0	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 48	! block 6
beq_cont.20705:
	li	t0, 2	! block 7
	bne	s0, t0, beq_else.20706	
	jal	zero, beq_cont.20707	
beq_else.20706:
	lw	t0, 8(s7)	! block 9
	sw	t0, -44(sp)	! block 9
	flw	f0, 0(s4)	! block 9
	fsw	f0, 0(s6)	! block 9
	flw	f0, 4(s4)	! block 9
	fsw	f0, 4(s6)	! block 9
	flw	f0, 8(s4)	! block 9
	fsw	f0, 8(s6)	! block 9
	lw	t0, 0(s2)	! block 9
	subi	a1, t0, 1	! block 9
	mv	a6, s5	! block 9
	mv	a0, s4	! block 9
	subi	sp, sp, 48	! block 9
	sw	ra, 0(sp)	! block 9
	lw	tmp, 0(a6)	! block 9
	jalr	ra, tmp, 0	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 48	! block 9
	li	a3, 118	! block 9
	mv	a6, s1	! block 9
	lw	a0, -44(sp)	! block 9
	mv	a1, s3	! block 9
	mv	a2, s4	! block 9
	subi	sp, sp, 48	! block 9
	sw	ra, 0(sp)	! block 9
	lw	tmp, 0(a6)	! block 9
	jalr	ra, tmp, 0	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 48	! block 9
beq_cont.20707:
	li	t0, 3	! block 10
	bne	s0, t0, beq_else.20708	
	jal	zero, beq_cont.20709	
beq_else.20708:
	lw	t0, 12(s7)	! block 12
	sw	t0, -48(sp)	! block 12
	flw	f0, 0(s4)	! block 12
	fsw	f0, 0(s6)	! block 12
	flw	f0, 4(s4)	! block 12
	fsw	f0, 4(s6)	! block 12
	flw	f0, 8(s4)	! block 12
	fsw	f0, 8(s6)	! block 12
	lw	t0, 0(s2)	! block 12
	subi	a1, t0, 1	! block 12
	mv	a6, s5	! block 12
	mv	a0, s4	! block 12
	subi	sp, sp, 56	! block 12
	sw	ra, 0(sp)	! block 12
	lw	tmp, 0(a6)	! block 12
	jalr	ra, tmp, 0	! block 12
	lw	ra, 0(sp)	! block 12
	addi	sp, sp, 56	! block 12
	li	a3, 118	! block 12
	mv	a6, s1	! block 12
	lw	a0, -48(sp)	! block 12
	mv	a1, s3	! block 12
	mv	a2, s4	! block 12
	subi	sp, sp, 56	! block 12
	sw	ra, 0(sp)	! block 12
	lw	tmp, 0(a6)	! block 12
	jalr	ra, tmp, 0	! block 12
	lw	ra, 0(sp)	! block 12
	addi	sp, sp, 56	! block 12
beq_cont.20709:
	li	t0, 4	! block 13
	bne	s0, t0, beq_else.20710	
	lw	s0, -4(sp)	! block 14
	lw	s1, -8(sp)	! block 14
	lw	s2, -12(sp)	! block 14
	lw	s3, -16(sp)	! block 14
	lw	s4, -20(sp)	! block 14
	lw	s5, -24(sp)	! block 14
	lw	s6, -28(sp)	! block 14
	lw	s7, -32(sp)	! block 14
	ret
beq_else.20710:
	lw	s0, 16(s7)	! block 15
	flw	f0, 0(s4)	! block 15
	fsw	f0, 0(s6)	! block 15
	flw	f0, 4(s4)	! block 15
	fsw	f0, 4(s6)	! block 15
	flw	f0, 8(s4)	! block 15
	fsw	f0, 8(s6)	! block 15
	lw	t0, 0(s2)	! block 15
	subi	a1, t0, 1	! block 15
	mv	a6, s5	! block 15
	mv	a0, s4	! block 15
	subi	sp, sp, 56	! block 15
	sw	ra, 0(sp)	! block 15
	lw	tmp, 0(a6)	! block 15
	jalr	ra, tmp, 0	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 56	! block 15
	li	a3, 118	! block 15
	mv	a6, s1	! block 15
	mv	a0, s0	! block 15
	mv	a1, s3	! block 15
	mv	a2, s4	! block 15
	lw	s0, -4(sp)	! block 15
	lw	s1, -8(sp)	! block 15
	lw	s2, -12(sp)	! block 15
	lw	s3, -16(sp)	! block 15
	lw	s4, -20(sp)	! block 15
	lw	s5, -24(sp)	! block 15
	lw	s6, -28(sp)	! block 15
	lw	s7, -32(sp)	! block 15
	lw	tmp, 0(a6)	! block 15
	jalr	zero, tmp, 0	! block 15
calc_diffuse_using_1point.2887:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	sw	s3, -16(sp)	! block 1
	sw	s4, -20(sp)	! block 1
	sw	s5, -24(sp)	! block 1
	sw	s6, -28(sp)	! block 1
	sw	s7, -32(sp)	! block 1
	sw	s8, -36(sp)	! block 1
	sw	s9, -40(sp)	! block 1
	sw	s10, -44(sp)	! block 1
	sw	a1, -48(sp)	! block 1
	lw	s3, 28(a6)	! block 1
	lw	s2, 24(a6)	! block 1
	lw	s8, 20(a6)	! block 1
	lw	t0, 16(a6)	! block 1
	sw	t0, -52(sp)	! block 1
	lw	s9, 12(a6)	! block 1
	lw	s10, 8(a6)	! block 1
	lw	s7, 4(a6)	! block 1
	lw	t2, 20(a0)	! block 1
	lw	t1, 28(a0)	! block 1
	lw	t3, 4(a0)	! block 1
	lw	t0, 16(a0)	! block 1
	sw	t0, -56(sp)	! block 1
	lw	t0, -48(sp)	! block 1
	slli	t0, t0, 2	! block 1
	add	t0, t2, t0	! block 1
	lw	t0, 0(t0)	! block 1
	flw	f0, 0(t0)	! block 1
	fsw	f0, 0(s7)	! block 1
	flw	f0, 4(t0)	! block 1
	fsw	f0, 4(s7)	! block 1
	flw	f0, 8(t0)	! block 1
	fsw	f0, 8(s7)	! block 1
	lw	t0, 24(a0)	! block 1
	lw	t0, 0(t0)	! block 1
	sw	t0, -60(sp)	! block 1
	lw	t0, -48(sp)	! block 1
	slli	t0, t0, 2	! block 1
	add	t0, t1, t0	! block 1
	lw	t0, 0(t0)	! block 1
	sw	t0, -64(sp)	! block 1
	lw	t0, -48(sp)	! block 1
	slli	t0, t0, 2	! block 1
	add	t0, t3, t0	! block 1
	lw	s1, 0(t0)	! block 1
	lw	t0, -60(sp)	! block 1
	bne	t0, zero, beq_else.20711	
	jal	zero, beq_cont.20712	
beq_else.20711:
	lw	s0, 0(s10)	! block 3
	flw	f0, 0(s1)	! block 3
	fsw	f0, 0(s2)	! block 3
	flw	f0, 4(s1)	! block 3
	fsw	f0, 4(s2)	! block 3
	flw	f0, 8(s1)	! block 3
	fsw	f0, 8(s2)	! block 3
	lw	t0, 0(s9)	! block 3
	subi	a1, t0, 1	! block 3
	mv	a6, s8	! block 3
	mv	a0, s1	! block 3
	subi	sp, sp, 72	! block 3
	sw	ra, 0(sp)	! block 3
	lw	tmp, 0(a6)	! block 3
	jalr	ra, tmp, 0	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 72	! block 3
	lw	s5, -64(sp)	! block 3
	mv	s6, s1	! block 3
	li	s4, 118	! block 3
loop.15872:
	blt	s4, zero, bge_else.20713	
	slli	t0, s4, 2	! block 5
	add	t0, s0, t0	! block 5
	lw	t0, 0(t0)	! block 5
	lw	t0, 0(t0)	! block 5
	flw	f0, 0(t0)	! block 5
	flw	f1, 0(s5)	! block 5
	fmul	f0, f0, f1	! block 5
	flw	f1, 4(t0)	! block 5
	flw	f2, 4(s5)	! block 5
	fmul	f1, f1, f2	! block 5
	fadd	f0, f0, f1	! block 5
	flw	f1, 8(t0)	! block 5
	flw	f2, 8(s5)	! block 5
	fmul	f1, f1, f2	! block 5
	fadd	f1, f0, f1	! block 5
	fisneg	t0, f1	! block 5
	bne	t0, zero, beq_else.20715	
	slli	t0, s4, 2	! block 7
	add	t0, s0, t0	! block 7
	lw	a0, 0(t0)	! block 7
	la	tmp, l.15739	
	flw	f0, 0(tmp)	! block 7
	finv	f0, f0	! block 7
	fmul	f8, f1, f0	! block 7
	mv	a6, s3	! block 7
	subi	sp, sp, 72	! block 7
	sw	ra, 0(sp)	! block 7
	lw	tmp, 0(a6)	! block 7
	jalr	ra, tmp, 0	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 72	! block 7
	jal	zero, beq_cont.20716	
beq_else.20715:
	addi	t0, s4, 1	! block 8
	slli	t0, t0, 2	! block 8
	add	t0, s0, t0	! block 8
	lw	a0, 0(t0)	! block 8
	la	tmp, l.15699	
	flw	f0, 0(tmp)	! block 8
	finv	f0, f0	! block 8
	fmul	f8, f1, f0	! block 8
	mv	a6, s3	! block 8
	subi	sp, sp, 72	! block 8
	sw	ra, 0(sp)	! block 8
	lw	tmp, 0(a6)	! block 8
	jalr	ra, tmp, 0	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 72	! block 8
beq_cont.20716:
	subi	t0, s4, 2	! block 9
	mv	t3, s0	! block 9
	mv	t2, s5	! block 9
	mv	t1, s6	! block 9
	mv	s0, t3	! block 9
	mv	s5, t2	! block 9
	mv	s6, t1	! block 9
	mv	s4, t0	! block 9
	beq zero, zero, 	loop.15872
	jal	zero, bge_cont.20714	
bge_else.20713:
bge_cont.20714:
beq_cont.20712:
	li	t1, 1	! block 12
	lw	t0, -60(sp)	! block 12
	bne	t0, t1, beq_else.20717	
	jal	zero, beq_cont.20718	
beq_else.20717:
	lw	s0, 4(s10)	! block 14
	flw	f0, 0(s1)	! block 14
	fsw	f0, 0(s2)	! block 14
	flw	f0, 4(s1)	! block 14
	fsw	f0, 4(s2)	! block 14
	flw	f0, 8(s1)	! block 14
	fsw	f0, 8(s2)	! block 14
	lw	t0, 0(s9)	! block 14
	subi	a1, t0, 1	! block 14
	mv	a6, s8	! block 14
	mv	a0, s1	! block 14
	subi	sp, sp, 72	! block 14
	sw	ra, 0(sp)	! block 14
	lw	tmp, 0(a6)	! block 14
	jalr	ra, tmp, 0	! block 14
	lw	ra, 0(sp)	! block 14
	addi	sp, sp, 72	! block 14
	lw	s5, -64(sp)	! block 14
	mv	s6, s1	! block 14
	li	s4, 118	! block 14
loop.15902:
	blt	s4, zero, bge_else.20719	
	slli	t0, s4, 2	! block 16
	add	t0, s0, t0	! block 16
	lw	t0, 0(t0)	! block 16
	lw	t0, 0(t0)	! block 16
	flw	f0, 0(t0)	! block 16
	flw	f1, 0(s5)	! block 16
	fmul	f0, f0, f1	! block 16
	flw	f1, 4(t0)	! block 16
	flw	f2, 4(s5)	! block 16
	fmul	f1, f1, f2	! block 16
	fadd	f0, f0, f1	! block 16
	flw	f1, 8(t0)	! block 16
	flw	f2, 8(s5)	! block 16
	fmul	f1, f1, f2	! block 16
	fadd	f1, f0, f1	! block 16
	fisneg	t0, f1	! block 16
	bne	t0, zero, beq_else.20721	
	slli	t0, s4, 2	! block 18
	add	t0, s0, t0	! block 18
	lw	a0, 0(t0)	! block 18
	la	tmp, l.15739	
	flw	f0, 0(tmp)	! block 18
	finv	f0, f0	! block 18
	fmul	f8, f1, f0	! block 18
	mv	a6, s3	! block 18
	subi	sp, sp, 72	! block 18
	sw	ra, 0(sp)	! block 18
	lw	tmp, 0(a6)	! block 18
	jalr	ra, tmp, 0	! block 18
	lw	ra, 0(sp)	! block 18
	addi	sp, sp, 72	! block 18
	jal	zero, beq_cont.20722	
beq_else.20721:
	addi	t0, s4, 1	! block 19
	slli	t0, t0, 2	! block 19
	add	t0, s0, t0	! block 19
	lw	a0, 0(t0)	! block 19
	la	tmp, l.15699	
	flw	f0, 0(tmp)	! block 19
	finv	f0, f0	! block 19
	fmul	f8, f1, f0	! block 19
	mv	a6, s3	! block 19
	subi	sp, sp, 72	! block 19
	sw	ra, 0(sp)	! block 19
	lw	tmp, 0(a6)	! block 19
	jalr	ra, tmp, 0	! block 19
	lw	ra, 0(sp)	! block 19
	addi	sp, sp, 72	! block 19
beq_cont.20722:
	subi	t0, s4, 2	! block 20
	mv	t3, s0	! block 20
	mv	t2, s5	! block 20
	mv	t1, s6	! block 20
	mv	s0, t3	! block 20
	mv	s5, t2	! block 20
	mv	s6, t1	! block 20
	mv	s4, t0	! block 20
	beq zero, zero, 	loop.15902
	jal	zero, bge_cont.20720	
bge_else.20719:
bge_cont.20720:
beq_cont.20718:
	li	t1, 2	! block 23
	lw	t0, -60(sp)	! block 23
	bne	t0, t1, beq_else.20723	
	jal	zero, beq_cont.20724	
beq_else.20723:
	lw	s0, 8(s10)	! block 25
	flw	f0, 0(s1)	! block 25
	fsw	f0, 0(s2)	! block 25
	flw	f0, 4(s1)	! block 25
	fsw	f0, 4(s2)	! block 25
	flw	f0, 8(s1)	! block 25
	fsw	f0, 8(s2)	! block 25
	lw	t0, 0(s9)	! block 25
	subi	a1, t0, 1	! block 25
	mv	a6, s8	! block 25
	mv	a0, s1	! block 25
	subi	sp, sp, 72	! block 25
	sw	ra, 0(sp)	! block 25
	lw	tmp, 0(a6)	! block 25
	jalr	ra, tmp, 0	! block 25
	lw	ra, 0(sp)	! block 25
	addi	sp, sp, 72	! block 25
	lw	s5, -64(sp)	! block 25
	mv	s6, s1	! block 25
	li	s4, 118	! block 25
loop.15932:
	blt	s4, zero, bge_else.20725	
	slli	t0, s4, 2	! block 27
	add	t0, s0, t0	! block 27
	lw	t0, 0(t0)	! block 27
	lw	t0, 0(t0)	! block 27
	flw	f0, 0(t0)	! block 27
	flw	f1, 0(s5)	! block 27
	fmul	f0, f0, f1	! block 27
	flw	f1, 4(t0)	! block 27
	flw	f2, 4(s5)	! block 27
	fmul	f1, f1, f2	! block 27
	fadd	f0, f0, f1	! block 27
	flw	f1, 8(t0)	! block 27
	flw	f2, 8(s5)	! block 27
	fmul	f1, f1, f2	! block 27
	fadd	f1, f0, f1	! block 27
	fisneg	t0, f1	! block 27
	bne	t0, zero, beq_else.20727	
	slli	t0, s4, 2	! block 29
	add	t0, s0, t0	! block 29
	lw	a0, 0(t0)	! block 29
	la	tmp, l.15739	
	flw	f0, 0(tmp)	! block 29
	finv	f0, f0	! block 29
	fmul	f8, f1, f0	! block 29
	mv	a6, s3	! block 29
	subi	sp, sp, 72	! block 29
	sw	ra, 0(sp)	! block 29
	lw	tmp, 0(a6)	! block 29
	jalr	ra, tmp, 0	! block 29
	lw	ra, 0(sp)	! block 29
	addi	sp, sp, 72	! block 29
	jal	zero, beq_cont.20728	
beq_else.20727:
	addi	t0, s4, 1	! block 30
	slli	t0, t0, 2	! block 30
	add	t0, s0, t0	! block 30
	lw	a0, 0(t0)	! block 30
	la	tmp, l.15699	
	flw	f0, 0(tmp)	! block 30
	finv	f0, f0	! block 30
	fmul	f8, f1, f0	! block 30
	mv	a6, s3	! block 30
	subi	sp, sp, 72	! block 30
	sw	ra, 0(sp)	! block 30
	lw	tmp, 0(a6)	! block 30
	jalr	ra, tmp, 0	! block 30
	lw	ra, 0(sp)	! block 30
	addi	sp, sp, 72	! block 30
beq_cont.20728:
	subi	t0, s4, 2	! block 31
	mv	t3, s0	! block 31
	mv	t2, s5	! block 31
	mv	t1, s6	! block 31
	mv	s0, t3	! block 31
	mv	s5, t2	! block 31
	mv	s6, t1	! block 31
	mv	s4, t0	! block 31
	beq zero, zero, 	loop.15932
	jal	zero, bge_cont.20726	
bge_else.20725:
bge_cont.20726:
beq_cont.20724:
	li	t1, 3	! block 34
	lw	t0, -60(sp)	! block 34
	bne	t0, t1, beq_else.20729	
	jal	zero, beq_cont.20730	
beq_else.20729:
	lw	s0, 12(s10)	! block 36
	flw	f0, 0(s1)	! block 36
	fsw	f0, 0(s2)	! block 36
	flw	f0, 4(s1)	! block 36
	fsw	f0, 4(s2)	! block 36
	flw	f0, 8(s1)	! block 36
	fsw	f0, 8(s2)	! block 36
	lw	t0, 0(s9)	! block 36
	subi	a1, t0, 1	! block 36
	mv	a6, s8	! block 36
	mv	a0, s1	! block 36
	subi	sp, sp, 72	! block 36
	sw	ra, 0(sp)	! block 36
	lw	tmp, 0(a6)	! block 36
	jalr	ra, tmp, 0	! block 36
	lw	ra, 0(sp)	! block 36
	addi	sp, sp, 72	! block 36
	lw	s5, -64(sp)	! block 36
	mv	s6, s1	! block 36
	li	s4, 118	! block 36
loop.15962:
	blt	s4, zero, bge_else.20731	
	slli	t0, s4, 2	! block 38
	add	t0, s0, t0	! block 38
	lw	t0, 0(t0)	! block 38
	lw	t0, 0(t0)	! block 38
	flw	f0, 0(t0)	! block 38
	flw	f1, 0(s5)	! block 38
	fmul	f0, f0, f1	! block 38
	flw	f1, 4(t0)	! block 38
	flw	f2, 4(s5)	! block 38
	fmul	f1, f1, f2	! block 38
	fadd	f0, f0, f1	! block 38
	flw	f1, 8(t0)	! block 38
	flw	f2, 8(s5)	! block 38
	fmul	f1, f1, f2	! block 38
	fadd	f1, f0, f1	! block 38
	fisneg	t0, f1	! block 38
	bne	t0, zero, beq_else.20733	
	slli	t0, s4, 2	! block 40
	add	t0, s0, t0	! block 40
	lw	a0, 0(t0)	! block 40
	la	tmp, l.15739	
	flw	f0, 0(tmp)	! block 40
	finv	f0, f0	! block 40
	fmul	f8, f1, f0	! block 40
	mv	a6, s3	! block 40
	subi	sp, sp, 72	! block 40
	sw	ra, 0(sp)	! block 40
	lw	tmp, 0(a6)	! block 40
	jalr	ra, tmp, 0	! block 40
	lw	ra, 0(sp)	! block 40
	addi	sp, sp, 72	! block 40
	jal	zero, beq_cont.20734	
beq_else.20733:
	addi	t0, s4, 1	! block 41
	slli	t0, t0, 2	! block 41
	add	t0, s0, t0	! block 41
	lw	a0, 0(t0)	! block 41
	la	tmp, l.15699	
	flw	f0, 0(tmp)	! block 41
	finv	f0, f0	! block 41
	fmul	f8, f1, f0	! block 41
	mv	a6, s3	! block 41
	subi	sp, sp, 72	! block 41
	sw	ra, 0(sp)	! block 41
	lw	tmp, 0(a6)	! block 41
	jalr	ra, tmp, 0	! block 41
	lw	ra, 0(sp)	! block 41
	addi	sp, sp, 72	! block 41
beq_cont.20734:
	subi	t0, s4, 2	! block 42
	mv	t3, s0	! block 42
	mv	t2, s5	! block 42
	mv	t1, s6	! block 42
	mv	s0, t3	! block 42
	mv	s5, t2	! block 42
	mv	s6, t1	! block 42
	mv	s4, t0	! block 42
	beq zero, zero, 	loop.15962
	jal	zero, bge_cont.20732	
bge_else.20731:
bge_cont.20732:
beq_cont.20730:
	li	t1, 4	! block 45
	lw	t0, -60(sp)	! block 45
	bne	t0, t1, beq_else.20735	
	jal	zero, beq_cont.20736	
beq_else.20735:
	lw	s0, 16(s10)	! block 47
	flw	f0, 0(s1)	! block 47
	fsw	f0, 0(s2)	! block 47
	flw	f0, 4(s1)	! block 47
	fsw	f0, 4(s2)	! block 47
	flw	f0, 8(s1)	! block 47
	fsw	f0, 8(s2)	! block 47
	lw	t0, 0(s9)	! block 47
	subi	a1, t0, 1	! block 47
	mv	a6, s8	! block 47
	mv	a0, s1	! block 47
	subi	sp, sp, 72	! block 47
	sw	ra, 0(sp)	! block 47
	lw	tmp, 0(a6)	! block 47
	jalr	ra, tmp, 0	! block 47
	lw	ra, 0(sp)	! block 47
	addi	sp, sp, 72	! block 47
	lw	s2, -64(sp)	! block 47
	li	s4, 118	! block 47
loop.15992:
	blt	s4, zero, bge_else.20737	
	slli	t0, s4, 2	! block 49
	add	t0, s0, t0	! block 49
	lw	t0, 0(t0)	! block 49
	lw	t0, 0(t0)	! block 49
	flw	f0, 0(t0)	! block 49
	flw	f1, 0(s2)	! block 49
	fmul	f0, f0, f1	! block 49
	flw	f1, 4(t0)	! block 49
	flw	f2, 4(s2)	! block 49
	fmul	f1, f1, f2	! block 49
	fadd	f0, f0, f1	! block 49
	flw	f1, 8(t0)	! block 49
	flw	f2, 8(s2)	! block 49
	fmul	f1, f1, f2	! block 49
	fadd	f1, f0, f1	! block 49
	fisneg	t0, f1	! block 49
	bne	t0, zero, beq_else.20739	
	slli	t0, s4, 2	! block 51
	add	t0, s0, t0	! block 51
	lw	a0, 0(t0)	! block 51
	la	tmp, l.15739	
	flw	f0, 0(tmp)	! block 51
	finv	f0, f0	! block 51
	fmul	f8, f1, f0	! block 51
	mv	a6, s3	! block 51
	subi	sp, sp, 72	! block 51
	sw	ra, 0(sp)	! block 51
	lw	tmp, 0(a6)	! block 51
	jalr	ra, tmp, 0	! block 51
	lw	ra, 0(sp)	! block 51
	addi	sp, sp, 72	! block 51
	jal	zero, beq_cont.20740	
beq_else.20739:
	addi	t0, s4, 1	! block 52
	slli	t0, t0, 2	! block 52
	add	t0, s0, t0	! block 52
	lw	a0, 0(t0)	! block 52
	la	tmp, l.15699	
	flw	f0, 0(tmp)	! block 52
	finv	f0, f0	! block 52
	fmul	f8, f1, f0	! block 52
	mv	a6, s3	! block 52
	subi	sp, sp, 72	! block 52
	sw	ra, 0(sp)	! block 52
	lw	tmp, 0(a6)	! block 52
	jalr	ra, tmp, 0	! block 52
	lw	ra, 0(sp)	! block 52
	addi	sp, sp, 72	! block 52
beq_cont.20740:
	subi	s4, s4, 2	! block 53
	beq zero, zero, 	loop.15992
	jal	zero, bge_cont.20738	
bge_else.20737:
bge_cont.20738:
beq_cont.20736:
	lw	t0, -48(sp)	! block 56
	slli	t1, t0, 2	! block 56
	lw	t0, -56(sp)	! block 56
	add	t0, t0, t1	! block 56
	lw	t1, 0(t0)	! block 56
	lw	t0, -52(sp)	! block 56
	flw	f0, 0(t0)	! block 56
	flw	f1, 0(t1)	! block 56
	flw	f2, 0(s7)	! block 56
	fmul	f1, f1, f2	! block 56
	fadd	f0, f0, f1	! block 56
	lw	t0, -52(sp)	! block 56
	fsw	f0, 0(t0)	! block 56
	lw	t0, -52(sp)	! block 56
	flw	f0, 4(t0)	! block 56
	flw	f1, 4(t1)	! block 56
	flw	f2, 4(s7)	! block 56
	fmul	f1, f1, f2	! block 56
	fadd	f0, f0, f1	! block 56
	lw	t0, -52(sp)	! block 56
	fsw	f0, 4(t0)	! block 56
	lw	t0, -52(sp)	! block 56
	flw	f0, 8(t0)	! block 56
	flw	f1, 8(t1)	! block 56
	flw	f2, 8(s7)	! block 56
	fmul	f1, f1, f2	! block 56
	fadd	f0, f0, f1	! block 56
	lw	s0, -4(sp)	! block 56
	lw	s1, -8(sp)	! block 56
	lw	s2, -12(sp)	! block 56
	lw	s3, -16(sp)	! block 56
	lw	s4, -20(sp)	! block 56
	lw	s5, -24(sp)	! block 56
	lw	s6, -28(sp)	! block 56
	lw	s7, -32(sp)	! block 56
	lw	s8, -36(sp)	! block 56
	lw	s9, -40(sp)	! block 56
	lw	s10, -44(sp)	! block 56
	lw	t0, -52(sp)	! block 56
	fsw	f0, 8(t0)	! block 56
	ret
calc_diffuse_using_5points.2890:
	mv	t1, a2	! block 1
	lw	t0, 8(a6)	! block 1
	lw	t3, 4(a6)	! block 1
	slli	t2, a0, 2	! block 1
	add	t2, a1, t2	! block 1
	lw	t2, 0(t2)	! block 1
	lw	t2, 20(t2)	! block 1
	subi	t4, a0, 1	! block 1
	slli	t4, t4, 2	! block 1
	add	t4, t1, t4	! block 1
	lw	t4, 0(t4)	! block 1
	lw	t7, 20(t4)	! block 1
	slli	t4, a0, 2	! block 1
	add	t4, t1, t4	! block 1
	lw	t4, 0(t4)	! block 1
	lw	t6, 20(t4)	! block 1
	addi	t4, a0, 1	! block 1
	slli	t4, t4, 2	! block 1
	add	t4, t1, t4	! block 1
	lw	t4, 0(t4)	! block 1
	lw	t5, 20(t4)	! block 1
	slli	t4, a0, 2	! block 1
	add	t4, a3, t4	! block 1
	lw	t4, 0(t4)	! block 1
	lw	t4, 20(t4)	! block 1
	slli	a1, a4, 2	! block 1
	add	t2, t2, a1	! block 1
	lw	t2, 0(t2)	! block 1
	flw	f0, 0(t2)	! block 1
	fsw	f0, 0(t3)	! block 1
	flw	f0, 4(t2)	! block 1
	fsw	f0, 4(t3)	! block 1
	flw	f0, 8(t2)	! block 1
	fsw	f0, 8(t3)	! block 1
	slli	t2, a4, 2	! block 1
	add	t2, t7, t2	! block 1
	lw	t2, 0(t2)	! block 1
	flw	f1, 0(t3)	! block 1
	flw	f0, 0(t2)	! block 1
	fadd	f0, f1, f0	! block 1
	fsw	f0, 0(t3)	! block 1
	flw	f1, 4(t3)	! block 1
	flw	f0, 4(t2)	! block 1
	fadd	f0, f1, f0	! block 1
	fsw	f0, 4(t3)	! block 1
	flw	f1, 8(t3)	! block 1
	flw	f0, 8(t2)	! block 1
	fadd	f0, f1, f0	! block 1
	fsw	f0, 8(t3)	! block 1
	slli	t2, a4, 2	! block 1
	add	t2, t6, t2	! block 1
	lw	t2, 0(t2)	! block 1
	flw	f1, 0(t3)	! block 1
	flw	f0, 0(t2)	! block 1
	fadd	f0, f1, f0	! block 1
	fsw	f0, 0(t3)	! block 1
	flw	f1, 4(t3)	! block 1
	flw	f0, 4(t2)	! block 1
	fadd	f0, f1, f0	! block 1
	fsw	f0, 4(t3)	! block 1
	flw	f1, 8(t3)	! block 1
	flw	f0, 8(t2)	! block 1
	fadd	f0, f1, f0	! block 1
	fsw	f0, 8(t3)	! block 1
	slli	t2, a4, 2	! block 1
	add	t2, t5, t2	! block 1
	lw	t2, 0(t2)	! block 1
	flw	f1, 0(t3)	! block 1
	flw	f0, 0(t2)	! block 1
	fadd	f0, f1, f0	! block 1
	fsw	f0, 0(t3)	! block 1
	flw	f1, 4(t3)	! block 1
	flw	f0, 4(t2)	! block 1
	fadd	f0, f1, f0	! block 1
	fsw	f0, 4(t3)	! block 1
	flw	f1, 8(t3)	! block 1
	flw	f0, 8(t2)	! block 1
	fadd	f0, f1, f0	! block 1
	fsw	f0, 8(t3)	! block 1
	slli	t2, a4, 2	! block 1
	add	t2, t4, t2	! block 1
	lw	t2, 0(t2)	! block 1
	flw	f1, 0(t3)	! block 1
	flw	f0, 0(t2)	! block 1
	fadd	f0, f1, f0	! block 1
	fsw	f0, 0(t3)	! block 1
	flw	f1, 4(t3)	! block 1
	flw	f0, 4(t2)	! block 1
	fadd	f0, f1, f0	! block 1
	fsw	f0, 4(t3)	! block 1
	flw	f1, 8(t3)	! block 1
	flw	f0, 8(t2)	! block 1
	fadd	f0, f1, f0	! block 1
	fsw	f0, 8(t3)	! block 1
	slli	t2, a0, 2	! block 1
	add	t1, t1, t2	! block 1
	lw	t1, 0(t1)	! block 1
	lw	t2, 16(t1)	! block 1
	slli	t1, a4, 2	! block 1
	add	t1, t2, t1	! block 1
	lw	t1, 0(t1)	! block 1
	flw	f2, 0(t0)	! block 1
	flw	f1, 0(t1)	! block 1
	flw	f0, 0(t3)	! block 1
	fmul	f0, f1, f0	! block 1
	fadd	f0, f2, f0	! block 1
	fsw	f0, 0(t0)	! block 1
	flw	f2, 4(t0)	! block 1
	flw	f1, 4(t1)	! block 1
	flw	f0, 4(t3)	! block 1
	fmul	f0, f1, f0	! block 1
	fadd	f0, f2, f0	! block 1
	fsw	f0, 4(t0)	! block 1
	flw	f2, 8(t0)	! block 1
	flw	f1, 8(t1)	! block 1
	flw	f0, 8(t3)	! block 1
	fmul	f0, f1, f0	! block 1
	fadd	f0, f2, f0	! block 1
	fsw	f0, 8(t0)	! block 1
	ret
pretrace_pixels.2930:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	sw	s3, -16(sp)	! block 1
	sw	s4, -20(sp)	! block 1
	sw	s5, -24(sp)	! block 1
	sw	s6, -28(sp)	! block 1
	sw	s7, -32(sp)	! block 1
	sw	s8, -36(sp)	! block 1
	sw	s9, -40(sp)	! block 1
	sw	s10, -44(sp)	! block 1
	fsw	f20, -48(sp)	! block 1
	fsw	f21, -52(sp)	! block 1
	fmv	f21, f9	! block 1
	fmv	f20, f10	! block 1
	lw	s10, 56(a6)	! block 1
	lw	t0, 52(a6)	! block 1
	sw	t0, -56(sp)	! block 1
	lw	t0, 48(a6)	! block 1
	sw	t0, -60(sp)	! block 1
	lw	t0, 44(a6)	! block 1
	sw	t0, -64(sp)	! block 1
	lw	t0, 40(a6)	! block 1
	sw	t0, -68(sp)	! block 1
	lw	t0, 36(a6)	! block 1
	sw	t0, -72(sp)	! block 1
	lw	t0, 32(a6)	! block 1
	sw	t0, -76(sp)	! block 1
	lw	t0, 28(a6)	! block 1
	sw	t0, -80(sp)	! block 1
	lw	s6, 24(a6)	! block 1
	lw	s5, 20(a6)	! block 1
	lw	t0, 16(a6)	! block 1
	sw	t0, -84(sp)	! block 1
	lw	t0, 12(a6)	! block 1
	sw	t0, -88(sp)	! block 1
	lw	t0, 8(a6)	! block 1
	sw	t0, -92(sp)	! block 1
	lw	s7, 4(a6)	! block 1
	mv	s1, a0	! block 1
	mv	s0, a1	! block 1
	sw	a2, -96(sp)	! block 1
	fsw	f8, -100(sp)	! block 1
loop.16091:
	blt	s0, zero, bge_else.20741	
	lw	t0, -80(sp)	! block 3
	flw	f0, 0(t0)	! block 3
	lw	t0, -88(sp)	! block 3
	lw	t0, 0(t0)	! block 3
	sub	t0, s0, t0	! block 3
	itof	f1, t0	! block 3
	fmul	f2, f0, f1	! block 3
	lw	t0, -76(sp)	! block 3
	flw	f0, 0(t0)	! block 3
	fmul	f1, f0, f2	! block 3
	flw	f0, -100(sp)	! block 3
	fadd	f0, f1, f0	! block 3
	fsw	f0, 0(s5)	! block 3
	lw	t0, -76(sp)	! block 3
	flw	f0, 4(t0)	! block 3
	fmul	f0, f0, f2	! block 3
	fadd	f0, f0, f21	! block 3
	fsw	f0, 4(s5)	! block 3
	lw	t0, -76(sp)	! block 3
	flw	f0, 8(t0)	! block 3
	fmul	f0, f0, f2	! block 3
	fadd	f0, f0, f20	! block 3
	fsw	f0, 8(s5)	! block 3
	flw	f0, 0(s5)	! block 3
	fsqr	f0, f0	! block 3
	flw	f1, 4(s5)	! block 3
	fsqr	f1, f1	! block 3
	fadd	f0, f0, f1	! block 3
	flw	f1, 8(s5)	! block 3
	fsqr	f1, f1	! block 3
	fadd	f0, f0, f1	! block 3
	fsqrt	f1, f0	! block 3
	fiszero	t0, f1	! block 3
	bne	t0, zero, beq_else.20742	
	la	tmp, l.14329	
	flw	f0, 0(tmp)	! block 5
	finv	f1, f1	! block 5
	fmul	f1, f0, f1	! block 5
	jal	zero, beq_cont.20743	
beq_else.20742:
	la	tmp, l.14329	
	flw	f1, 0(tmp)	! block 6
beq_cont.20743:
	flw	f0, 0(s5)	! block 7
	fmul	f0, f0, f1	! block 7
	fsw	f0, 0(s5)	! block 7
	flw	f0, 4(s5)	! block 7
	fmul	f0, f0, f1	! block 7
	fsw	f0, 4(s5)	! block 7
	flw	f0, 8(s5)	! block 7
	fmul	f0, f0, f1	! block 7
	fsw	f0, 8(s5)	! block 7
	la	tmp, l.14369	
	flw	f0, 0(tmp)	! block 7
	fsw	f0, 0(s6)	! block 7
	fsw	f0, 4(s6)	! block 7
	fsw	f0, 8(s6)	! block 7
	flw	f0, 0(s10)	! block 7
	lw	t0, -68(sp)	! block 7
	fsw	f0, 0(t0)	! block 7
	flw	f0, 4(s10)	! block 7
	lw	t0, -68(sp)	! block 7
	fsw	f0, 4(t0)	! block 7
	flw	f0, 8(s10)	! block 7
	lw	t0, -68(sp)	! block 7
	fsw	f0, 8(t0)	! block 7
	la	tmp, l.14329	
	flw	f8, 0(tmp)	! block 7
	slli	t0, s0, 2	! block 7
	add	t0, s1, t0	! block 7
	lw	a2, 0(t0)	! block 7
	la	tmp, l.14369	
	flw	f9, 0(tmp)	! block 7
	lw	a6, -56(sp)	! block 7
	mv	a0, zero	! block 7
	mv	a1, s5	! block 7
	subi	sp, sp, 104	! block 7
	sw	ra, 0(sp)	! block 7
	lw	tmp, 0(a6)	! block 7
	jalr	ra, tmp, 0	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 104	! block 7
	slli	t0, s0, 2	! block 7
	add	t0, s1, t0	! block 7
	lw	t0, 0(t0)	! block 7
	lw	t0, 0(t0)	! block 7
	flw	f0, 0(s6)	! block 7
	fsw	f0, 0(t0)	! block 7
	flw	f0, 4(s6)	! block 7
	fsw	f0, 4(t0)	! block 7
	flw	f0, 8(s6)	! block 7
	fsw	f0, 8(t0)	! block 7
	slli	t0, s0, 2	! block 7
	add	t0, s1, t0	! block 7
	lw	t0, 0(t0)	! block 7
	lw	t1, 24(t0)	! block 7
	lw	t0, -96(sp)	! block 7
	sw	t0, 0(t1)	! block 7
	slli	t0, s0, 2	! block 7
	add	t0, s1, t0	! block 7
	lw	t0, 0(t0)	! block 7
	mv	s4, t0	! block 7
	li	s3, 0	! block 7
loop.16135:
	li	t0, 4	! block 8
	blt	t0, s3, bge_else.20744	
	lw	t0, 8(s4)	! block 9
	slli	t1, s3, 2	! block 9
	add	t0, t0, t1	! block 9
	lw	t0, 0(t0)	! block 9
	blt	t0, zero, bge_else.20746	
	lw	t0, 12(s4)	! block 11
	slli	t1, s3, 2	! block 11
	add	t0, t0, t1	! block 11
	lw	t0, 0(t0)	! block 11
	bne	t0, zero, beq_else.20748	
	jal	zero, beq_cont.20749	
beq_else.20748:
	lw	t0, 24(s4)	! block 14
	lw	t0, 0(t0)	! block 14
	la	tmp, l.14369	
	flw	f0, 0(tmp)	! block 14
	fsw	f0, 0(s7)	! block 14
	fsw	f0, 4(s7)	! block 14
	fsw	f0, 8(s7)	! block 14
	lw	t2, 28(s4)	! block 14
	lw	t1, 4(s4)	! block 14
	slli	t3, t0, 2	! block 14
	lw	t0, -92(sp)	! block 14
	add	t0, t0, t3	! block 14
	lw	s8, 0(t0)	! block 14
	slli	t0, s3, 2	! block 14
	add	t0, t2, t0	! block 14
	lw	t0, 0(t0)	! block 14
	sw	t0, -104(sp)	! block 14
	slli	t0, s3, 2	! block 14
	add	t0, t1, t0	! block 14
	lw	s2, 0(t0)	! block 14
	flw	f0, 0(s2)	! block 14
	lw	t0, -64(sp)	! block 14
	fsw	f0, 0(t0)	! block 14
	flw	f0, 4(s2)	! block 14
	lw	t0, -64(sp)	! block 14
	fsw	f0, 4(t0)	! block 14
	flw	f0, 8(s2)	! block 14
	lw	t0, -64(sp)	! block 14
	fsw	f0, 8(t0)	! block 14
	lw	t0, -84(sp)	! block 14
	lw	t0, 0(t0)	! block 14
	subi	a1, t0, 1	! block 14
	lw	a6, -72(sp)	! block 14
	mv	a0, s2	! block 14
	subi	sp, sp, 112	! block 14
	sw	ra, 0(sp)	! block 14
	lw	tmp, 0(a6)	! block 14
	jalr	ra, tmp, 0	! block 14
	lw	ra, 0(sp)	! block 14
	addi	sp, sp, 112	! block 14
	mv	s9, s8	! block 14
	lw	s8, -104(sp)	! block 14
	sw	s2, -108(sp)	! block 14
	li	s2, 118	! block 14
loop.16154:
	blt	s2, zero, bge_else.20750	
	slli	t0, s2, 2	! block 16
	add	t0, s9, t0	! block 16
	lw	t0, 0(t0)	! block 16
	lw	t0, 0(t0)	! block 16
	flw	f0, 0(t0)	! block 16
	flw	f1, 0(s8)	! block 16
	fmul	f0, f0, f1	! block 16
	flw	f1, 4(t0)	! block 16
	flw	f2, 4(s8)	! block 16
	fmul	f1, f1, f2	! block 16
	fadd	f0, f0, f1	! block 16
	flw	f1, 8(t0)	! block 16
	flw	f2, 8(s8)	! block 16
	fmul	f1, f1, f2	! block 16
	fadd	f1, f0, f1	! block 16
	fisneg	t0, f1	! block 16
	bne	t0, zero, beq_else.20752	
	slli	t0, s2, 2	! block 18
	add	t0, s9, t0	! block 18
	lw	a0, 0(t0)	! block 18
	la	tmp, l.15739	
	flw	f0, 0(tmp)	! block 18
	finv	f0, f0	! block 18
	fmul	f8, f1, f0	! block 18
	lw	a6, -60(sp)	! block 18
	subi	sp, sp, 112	! block 18
	sw	ra, 0(sp)	! block 18
	lw	tmp, 0(a6)	! block 18
	jalr	ra, tmp, 0	! block 18
	lw	ra, 0(sp)	! block 18
	addi	sp, sp, 112	! block 18
	jal	zero, beq_cont.20753	
beq_else.20752:
	addi	t0, s2, 1	! block 19
	slli	t0, t0, 2	! block 19
	add	t0, s9, t0	! block 19
	lw	a0, 0(t0)	! block 19
	la	tmp, l.15699	
	flw	f0, 0(tmp)	! block 19
	finv	f0, f0	! block 19
	fmul	f8, f1, f0	! block 19
	lw	a6, -60(sp)	! block 19
	subi	sp, sp, 112	! block 19
	sw	ra, 0(sp)	! block 19
	lw	tmp, 0(a6)	! block 19
	jalr	ra, tmp, 0	! block 19
	lw	ra, 0(sp)	! block 19
	addi	sp, sp, 112	! block 19
beq_cont.20753:
	subi	t0, s2, 2	! block 20
	mv	t2, s9	! block 20
	mv	t1, s8	! block 20
	lw	t3, -108(sp)	! block 20
	mv	s9, t2	! block 20
	mv	s8, t1	! block 20
	sw	t3, -108(sp)	! block 20
	mv	s2, t0	! block 20
	beq zero, zero, 	loop.16154
	jal	zero, bge_cont.20751	
bge_else.20750:
bge_cont.20751:
	lw	t0, 20(s4)	! block 22
	slli	t1, s3, 2	! block 22
	add	t0, t0, t1	! block 22
	lw	t0, 0(t0)	! block 22
	flw	f0, 0(s7)	! block 22
	fsw	f0, 0(t0)	! block 22
	flw	f0, 4(s7)	! block 22
	fsw	f0, 4(t0)	! block 22
	flw	f0, 8(s7)	! block 22
	fsw	f0, 8(t0)	! block 22
beq_cont.20749:
	addi	t0, s3, 1	! block 23
	mv	t1, s4	! block 23
	mv	s4, t1	! block 23
	mv	s3, t0	! block 23
	beq zero, zero, 	loop.16135
	jal	zero, bge_cont.20747	
bge_else.20746:
bge_cont.20747:
	jal	zero, bge_cont.20745	
bge_else.20744:
bge_cont.20745:
	subi	t0, s0, 1	! block 26
	lw	t1, -96(sp)	! block 26
	addi	t2, t1, 1	! block 26
	li	t1, 5	! block 26
	blt	t2, t1, bge_else.20754	
	subi	t2, t2, 5	! block 27
	jal	zero, bge_cont.20755	
bge_else.20754:
bge_cont.20755:
	mv	t1, s1	! block 29
	flw	f0, -100(sp)	! block 29
	mv	s1, t1	! block 29
	mv	s0, t0	! block 29
	sw	t2, -96(sp)	! block 29
	fsw	f0, -100(sp)	! block 29
	beq zero, zero, 	loop.16091
bge_else.20741:
	lw	s0, -4(sp)	! block 4
	lw	s1, -8(sp)	! block 4
	lw	s2, -12(sp)	! block 4
	lw	s3, -16(sp)	! block 4
	lw	s4, -20(sp)	! block 4
	lw	s5, -24(sp)	! block 4
	lw	s6, -28(sp)	! block 4
	lw	s7, -32(sp)	! block 4
	lw	s8, -36(sp)	! block 4
	lw	s9, -40(sp)	! block 4
	lw	s10, -44(sp)	! block 4
	flw	f20, -48(sp)	! block 4
	flw	f21, -52(sp)	! block 4
	ret
scan_pixel.2941:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	sw	s3, -16(sp)	! block 1
	sw	s4, -20(sp)	! block 1
	sw	s5, -24(sp)	! block 1
	sw	s6, -28(sp)	! block 1
	sw	s7, -32(sp)	! block 1
	sw	s8, -36(sp)	! block 1
	sw	s9, -40(sp)	! block 1
	sw	s10, -44(sp)	! block 1
	lw	t0, 24(a6)	! block 1
	sw	t0, -48(sp)	! block 1
	lw	s3, 20(a6)	! block 1
	lw	t0, 16(a6)	! block 1
	sw	t0, -52(sp)	! block 1
	lw	s1, 12(a6)	! block 1
	lw	t0, 8(a6)	! block 1
	sw	t0, -56(sp)	! block 1
	lw	t0, 4(a6)	! block 1
	sw	t0, -60(sp)	! block 1
	mv	s4, a0	! block 1
	mv	s6, a1	! block 1
	sw	a2, -64(sp)	! block 1
	mv	s7, a3	! block 1
	sw	a4, -68(sp)	! block 1
	sw	a5, -72(sp)	! block 1
loop.16189:
	lw	t0, -52(sp)	! block 2
	lw	t0, 0(t0)	! block 2
	blt	s4, t0, bge_else.20756	
	lw	s0, -4(sp)	! block 3
	lw	s1, -8(sp)	! block 3
	lw	s2, -12(sp)	! block 3
	lw	s3, -16(sp)	! block 3
	lw	s4, -20(sp)	! block 3
	lw	s5, -24(sp)	! block 3
	lw	s6, -28(sp)	! block 3
	lw	s7, -32(sp)	! block 3
	lw	s8, -36(sp)	! block 3
	lw	s9, -40(sp)	! block 3
	lw	s10, -44(sp)	! block 3
	ret
bge_else.20756:
	slli	t0, s4, 2	! block 4
	add	t0, s7, t0	! block 4
	lw	t0, 0(t0)	! block 4
	lw	t0, 0(t0)	! block 4
	flw	f0, 0(t0)	! block 4
	fsw	f0, 0(s3)	! block 4
	flw	f0, 4(t0)	! block 4
	fsw	f0, 4(s3)	! block 4
	flw	f0, 8(t0)	! block 4
	fsw	f0, 8(s3)	! block 4
	lw	t0, -52(sp)	! block 4
	lw	t0, 4(t0)	! block 4
	addi	t1, s6, 1	! block 4
	blt	t1, t0, bge_else.20757	
	li	t0, 0	! block 5
	jal	zero, bge_cont.20758	
bge_else.20757:
	blt	zero, s6, bge_else.20759	
	li	t0, 0	! block 7
	jal	zero, bge_cont.20760	
bge_else.20759:
	lw	t0, -52(sp)	! block 8
	lw	t0, 0(t0)	! block 8
	addi	t1, s4, 1	! block 8
	blt	t1, t0, bge_else.20761	
	li	t0, 0	! block 9
	jal	zero, bge_cont.20762	
bge_else.20761:
	blt	zero, s4, bge_else.20763	
	li	t0, 0	! block 11
	jal	zero, bge_cont.20764	
bge_else.20763:
	li	t0, 1	! block 12
bge_cont.20764:
bge_cont.20762:
bge_cont.20760:
bge_cont.20758:
	bne	t0, zero, beq_else.20765	
	slli	t0, s4, 2	! block 17
	add	t0, s7, t0	! block 17
	lw	s2, 0(t0)	! block 17
	li	s0, 0	! block 17
loop.16256:
	li	t0, 4	! block 19
	blt	t0, s0, bge_else.20767	
	lw	t0, 8(s2)	! block 20
	slli	t1, s0, 2	! block 20
	add	t0, t0, t1	! block 20
	lw	t0, 0(t0)	! block 20
	blt	t0, zero, bge_else.20769	
	lw	t0, 12(s2)	! block 22
	slli	t1, s0, 2	! block 22
	add	t0, t0, t1	! block 22
	lw	t0, 0(t0)	! block 22
	bne	t0, zero, beq_else.20771	
	jal	zero, beq_cont.20772	
beq_else.20771:
	lw	a6, -60(sp)	! block 25
	mv	a0, s2	! block 25
	mv	a1, s0	! block 25
	subi	sp, sp, 80	! block 25
	sw	ra, 0(sp)	! block 25
	lw	tmp, 0(a6)	! block 25
	jalr	ra, tmp, 0	! block 25
	lw	ra, 0(sp)	! block 25
	addi	sp, sp, 80	! block 25
beq_cont.20772:
	addi	s0, s0, 1	! block 26
	beq zero, zero, 	loop.16256
	jal	zero, bge_cont.20770	
bge_else.20769:
bge_cont.20770:
	jal	zero, bge_cont.20768	
bge_else.20767:
bge_cont.20768:
	jal	zero, beq_cont.20766	
beq_else.20765:
	mv	s5, s4	! block 18
	mv	s10, s6	! block 18
	lw	s8, -64(sp)	! block 18
	mv	s0, s7	! block 18
	lw	s9, -68(sp)	! block 18
	li	s2, 0	! block 18
loop.16200:
	slli	t0, s5, 2	! block 30
	add	t0, s0, t0	! block 30
	lw	t0, 0(t0)	! block 30
	li	t1, 4	! block 30
	sw	t1, -76(sp)	! block 30
	lw	t1, -76(sp)	! block 30
	blt	t1, s2, bge_else.20773	
	lw	t1, 8(t0)	! block 31
	slli	t2, s2, 2	! block 31
	add	t1, t1, t2	! block 31
	lw	t1, 0(t1)	! block 31
	blt	t1, zero, bge_else.20775	
	lw	t1, 8(t0)	! block 33
	slli	t2, s2, 2	! block 33
	add	t1, t1, t2	! block 33
	lw	t2, 0(t1)	! block 33
	slli	t1, s5, 2	! block 33
	add	t1, s8, t1	! block 33
	lw	t1, 0(t1)	! block 33
	lw	t1, 8(t1)	! block 33
	slli	t3, s2, 2	! block 33
	add	t1, t1, t3	! block 33
	lw	t1, 0(t1)	! block 33
	bne	t1, t2, beq_else.20777	
	slli	t1, s5, 2	! block 35
	add	t1, s9, t1	! block 35
	lw	t1, 0(t1)	! block 35
	lw	t1, 8(t1)	! block 35
	slli	t3, s2, 2	! block 35
	add	t1, t1, t3	! block 35
	lw	t1, 0(t1)	! block 35
	bne	t1, t2, beq_else.20779	
	subi	t1, s5, 1	! block 37
	slli	t1, t1, 2	! block 37
	add	t1, s0, t1	! block 37
	lw	t1, 0(t1)	! block 37
	lw	t1, 8(t1)	! block 37
	slli	t3, s2, 2	! block 37
	add	t1, t1, t3	! block 37
	lw	t1, 0(t1)	! block 37
	bne	t1, t2, beq_else.20781	
	addi	t1, s5, 1	! block 39
	slli	t1, t1, 2	! block 39
	add	t1, s0, t1	! block 39
	lw	t1, 0(t1)	! block 39
	lw	t1, 8(t1)	! block 39
	slli	t3, s2, 2	! block 39
	add	t1, t1, t3	! block 39
	lw	t1, 0(t1)	! block 39
	bne	t1, t2, beq_else.20783	
	li	t1, 1	! block 41
	jal	zero, beq_cont.20784	
beq_else.20783:
	li	t1, 0	! block 42
beq_cont.20784:
	jal	zero, beq_cont.20782	
beq_else.20781:
	li	t1, 0	! block 40
beq_cont.20782:
	jal	zero, beq_cont.20780	
beq_else.20779:
	li	t1, 0	! block 38
beq_cont.20780:
	jal	zero, beq_cont.20778	
beq_else.20777:
	li	t1, 0	! block 36
beq_cont.20778:
	bne	t1, zero, beq_else.20785	
	mv	s0, t0	! block 47
loop.16224:
	lw	t0, -76(sp)	! block 49
	blt	t0, s2, bge_else.20787	
	lw	t0, 8(s0)	! block 50
	slli	t1, s2, 2	! block 50
	add	t0, t0, t1	! block 50
	lw	t0, 0(t0)	! block 50
	blt	t0, zero, bge_else.20789	
	lw	t0, 12(s0)	! block 52
	slli	t1, s2, 2	! block 52
	add	t0, t0, t1	! block 52
	lw	t0, 0(t0)	! block 52
	bne	t0, zero, beq_else.20791	
	jal	zero, beq_cont.20792	
beq_else.20791:
	lw	t0, 20(s0)	! block 55
	lw	t2, 28(s0)	! block 55
	lw	t1, 4(s0)	! block 55
	lw	s5, 16(s0)	! block 55
	slli	t3, s2, 2	! block 55
	add	t0, t0, t3	! block 55
	lw	t0, 0(t0)	! block 55
	flw	f0, 0(t0)	! block 55
	fsw	f0, 0(s1)	! block 55
	flw	f0, 4(t0)	! block 55
	fsw	f0, 4(s1)	! block 55
	flw	f0, 8(t0)	! block 55
	fsw	f0, 8(s1)	! block 55
	lw	t0, 24(s0)	! block 55
	lw	a0, 0(t0)	! block 55
	slli	t0, s2, 2	! block 55
	add	t0, t2, t0	! block 55
	lw	a1, 0(t0)	! block 55
	slli	t0, s2, 2	! block 55
	add	t0, t1, t0	! block 55
	lw	a2, 0(t0)	! block 55
	lw	a6, -48(sp)	! block 55
	subi	sp, sp, 80	! block 55
	sw	ra, 0(sp)	! block 55
	lw	tmp, 0(a6)	! block 55
	jalr	ra, tmp, 0	! block 55
	lw	ra, 0(sp)	! block 55
	addi	sp, sp, 80	! block 55
	slli	t0, s2, 2	! block 55
	add	t0, s5, t0	! block 55
	lw	t0, 0(t0)	! block 55
	flw	f0, 0(s3)	! block 55
	flw	f1, 0(t0)	! block 55
	flw	f2, 0(s1)	! block 55
	fmul	f1, f1, f2	! block 55
	fadd	f0, f0, f1	! block 55
	fsw	f0, 0(s3)	! block 55
	flw	f0, 4(s3)	! block 55
	flw	f1, 4(t0)	! block 55
	flw	f2, 4(s1)	! block 55
	fmul	f1, f1, f2	! block 55
	fadd	f0, f0, f1	! block 55
	fsw	f0, 4(s3)	! block 55
	flw	f0, 8(s3)	! block 55
	flw	f1, 8(t0)	! block 55
	flw	f2, 8(s1)	! block 55
	fmul	f1, f1, f2	! block 55
	fadd	f0, f0, f1	! block 55
	fsw	f0, 8(s3)	! block 55
beq_cont.20792:
	addi	t0, s2, 1	! block 56
	mv	t1, s0	! block 56
	mv	s0, t1	! block 56
	mv	s2, t0	! block 56
	beq zero, zero, 	loop.16224
	jal	zero, bge_cont.20790	
bge_else.20789:
bge_cont.20790:
	jal	zero, bge_cont.20788	
bge_else.20787:
bge_cont.20788:
	jal	zero, beq_cont.20786	
beq_else.20785:
	lw	t0, 12(t0)	! block 48
	slli	t1, s2, 2	! block 48
	add	t0, t0, t1	! block 48
	lw	t0, 0(t0)	! block 48
	bne	t0, zero, beq_else.20793	
	jal	zero, beq_cont.20794	
beq_else.20793:
	lw	a6, -56(sp)	! block 61
	mv	a0, s5	! block 61
	mv	a1, s8	! block 61
	mv	a2, s0	! block 61
	mv	a3, s9	! block 61
	mv	a4, s2	! block 61
	subi	sp, sp, 80	! block 61
	sw	ra, 0(sp)	! block 61
	lw	tmp, 0(a6)	! block 61
	jalr	ra, tmp, 0	! block 61
	lw	ra, 0(sp)	! block 61
	addi	sp, sp, 80	! block 61
beq_cont.20794:
	addi	t0, s2, 1	! block 62
	mv	t5, s5	! block 62
	mv	t4, s10	! block 62
	mv	t3, s8	! block 62
	mv	t2, s0	! block 62
	mv	t1, s9	! block 62
	mv	s5, t5	! block 62
	mv	s10, t4	! block 62
	mv	s8, t3	! block 62
	mv	s0, t2	! block 62
	mv	s9, t1	! block 62
	mv	s2, t0	! block 62
	beq zero, zero, 	loop.16200
beq_cont.20786:
	jal	zero, bge_cont.20776	
bge_else.20775:
bge_cont.20776:
	jal	zero, bge_cont.20774	
bge_else.20773:
bge_cont.20774:
beq_cont.20766:
	li	t1, 3	! block 67
	lw	t0, -72(sp)	! block 67
	bne	t0, t1, beq_else.20795	
	flw	f0, 0(s3)	! block 68
	ftoi	t1, f0	! block 68
	li	t0, 255	! block 68
	blt	t0, t1, bge_else.20797	
	blt	t1, zero, bge_else.20799	
	jal	zero, bge_cont.20800	
bge_else.20799:
	li	t1, 0	! block 73
bge_cont.20800:
	jal	zero, bge_cont.20798	
bge_else.20797:
	li	t1, 255	! block 71
bge_cont.20798:
	li	t2, 0	! block 75
	li	t0, 0	! block 75
loop.16267:
	li	t3, 100	! block 76
	blt	t1, t3, bge_else.20801	
	addi	t2, t2, 1	! block 77
	subi	t1, t1, 100	! block 77
	li	t0, 1	! block 77
	beq zero, zero, 	loop.16267
	jal	zero, bge_cont.20802	
bge_else.20801:
	blt	zero, t2, bge_else.20803	
	jal	zero, bge_cont.20804	
bge_else.20803:
	addi	t2, t2, 48	! block 80
	print_char	t2	! block 80
bge_cont.20804:
	li	t2, 0	! block 81
loop.16268:
	li	t3, 10	! block 82
	blt	t1, t3, bge_else.20805	
	addi	t2, t2, 1	! block 83
	subi	t1, t1, 10	! block 83
	beq zero, zero, 	loop.16268
	jal	zero, bge_cont.20806	
bge_else.20805:
	bne	t0, zero, beq_else.20807	
	blt	zero, t2, bge_else.20809	
	jal	zero, bge_cont.20810	
bge_else.20809:
	addi	t0, t2, 48	! block 88
	print_char	t0	! block 88
bge_cont.20810:
	jal	zero, beq_cont.20808	
beq_else.20807:
	addi	t0, t2, 48	! block 86
	print_char	t0	! block 86
beq_cont.20808:
	addi	t0, t1, 48	! block 90
	print_char	t0	! block 90
bge_cont.20806:
bge_cont.20802:
	li	t0, 32	! block 94
	print_char	t0	! block 94
	flw	f0, 4(s3)	! block 94
	ftoi	t1, f0	! block 94
	li	t0, 255	! block 94
	blt	t0, t1, bge_else.20811	
	blt	t1, zero, bge_else.20813	
	jal	zero, bge_cont.20814	
bge_else.20813:
	li	t1, 0	! block 98
bge_cont.20814:
	jal	zero, bge_cont.20812	
bge_else.20811:
	li	t1, 255	! block 96
bge_cont.20812:
	li	t2, 0	! block 100
	li	t0, 0	! block 100
loop.16276:
	li	t3, 100	! block 101
	blt	t1, t3, bge_else.20815	
	addi	t2, t2, 1	! block 102
	subi	t1, t1, 100	! block 102
	li	t0, 1	! block 102
	beq zero, zero, 	loop.16276
	jal	zero, bge_cont.20816	
bge_else.20815:
	blt	zero, t2, bge_else.20817	
	jal	zero, bge_cont.20818	
bge_else.20817:
	addi	t2, t2, 48	! block 105
	print_char	t2	! block 105
bge_cont.20818:
	li	t2, 0	! block 106
loop.16277:
	li	t3, 10	! block 107
	blt	t1, t3, bge_else.20819	
	addi	t2, t2, 1	! block 108
	subi	t1, t1, 10	! block 108
	beq zero, zero, 	loop.16277
	jal	zero, bge_cont.20820	
bge_else.20819:
	bne	t0, zero, beq_else.20821	
	blt	zero, t2, bge_else.20823	
	jal	zero, bge_cont.20824	
bge_else.20823:
	addi	t0, t2, 48	! block 113
	print_char	t0	! block 113
bge_cont.20824:
	jal	zero, beq_cont.20822	
beq_else.20821:
	addi	t0, t2, 48	! block 111
	print_char	t0	! block 111
beq_cont.20822:
	addi	t0, t1, 48	! block 115
	print_char	t0	! block 115
bge_cont.20820:
bge_cont.20816:
	li	t0, 32	! block 119
	print_char	t0	! block 119
	flw	f0, 8(s3)	! block 119
	ftoi	t1, f0	! block 119
	li	t0, 255	! block 119
	blt	t0, t1, bge_else.20825	
	blt	t1, zero, bge_else.20827	
	jal	zero, bge_cont.20828	
bge_else.20827:
	li	t1, 0	! block 123
bge_cont.20828:
	jal	zero, bge_cont.20826	
bge_else.20825:
	li	t1, 255	! block 121
bge_cont.20826:
	li	t2, 0	! block 125
	li	t0, 0	! block 125
loop.16285:
	li	t3, 100	! block 126
	blt	t1, t3, bge_else.20829	
	addi	t2, t2, 1	! block 127
	subi	t1, t1, 100	! block 127
	li	t0, 1	! block 127
	beq zero, zero, 	loop.16285
	jal	zero, bge_cont.20830	
bge_else.20829:
	blt	zero, t2, bge_else.20831	
	jal	zero, bge_cont.20832	
bge_else.20831:
	addi	t2, t2, 48	! block 130
	print_char	t2	! block 130
bge_cont.20832:
	li	t2, 0	! block 131
loop.16286:
	li	t3, 10	! block 132
	blt	t1, t3, bge_else.20833	
	addi	t2, t2, 1	! block 133
	subi	t1, t1, 10	! block 133
	beq zero, zero, 	loop.16286
	jal	zero, bge_cont.20834	
bge_else.20833:
	bne	t0, zero, beq_else.20835	
	blt	zero, t2, bge_else.20837	
	jal	zero, bge_cont.20838	
bge_else.20837:
	addi	t0, t2, 48	! block 138
	print_char	t0	! block 138
bge_cont.20838:
	jal	zero, beq_cont.20836	
beq_else.20835:
	addi	t0, t2, 48	! block 136
	print_char	t0	! block 136
beq_cont.20836:
	addi	t0, t1, 48	! block 140
	print_char	t0	! block 140
bge_cont.20834:
bge_cont.20830:
	li	t0, 10	! block 144
	print_char	t0	! block 144
	jal	zero, beq_cont.20796	
beq_else.20795:
	flw	f0, 0(s3)	! block 69
	ftoi	t0, f0	! block 69
	li	t1, 255	! block 69
	blt	t1, t0, bge_else.20839	
	blt	t0, zero, bge_else.20841	
	jal	zero, bge_cont.20842	
bge_else.20841:
	li	t0, 0	! block 148
bge_cont.20842:
	jal	zero, bge_cont.20840	
bge_else.20839:
	li	t0, 255	! block 146
bge_cont.20840:
	print_char	t0	! block 150
	flw	f0, 4(s3)	! block 150
	ftoi	t0, f0	! block 150
	li	t1, 255	! block 150
	blt	t1, t0, bge_else.20843	
	blt	t0, zero, bge_else.20845	
	jal	zero, bge_cont.20846	
bge_else.20845:
	li	t0, 0	! block 154
bge_cont.20846:
	jal	zero, bge_cont.20844	
bge_else.20843:
	li	t0, 255	! block 152
bge_cont.20844:
	print_char	t0	! block 156
	flw	f0, 8(s3)	! block 156
	ftoi	t0, f0	! block 156
	li	t1, 255	! block 156
	blt	t1, t0, bge_else.20847	
	blt	t0, zero, bge_else.20849	
	jal	zero, bge_cont.20850	
bge_else.20849:
	li	t0, 0	! block 160
bge_cont.20850:
	jal	zero, bge_cont.20848	
bge_else.20847:
	li	t0, 255	! block 158
bge_cont.20848:
	print_char	t0	! block 162
beq_cont.20796:
	addi	t2, s4, 1	! block 163
	mv	t1, s6	! block 163
	lw	t3, -64(sp)	! block 163
	mv	t0, s7	! block 163
	lw	t4, -68(sp)	! block 163
	lw	t5, -72(sp)	! block 163
	mv	s4, t2	! block 163
	mv	s6, t1	! block 163
	sw	t3, -64(sp)	! block 163
	mv	s7, t0	! block 163
	sw	t4, -68(sp)	! block 163
	sw	t5, -72(sp)	! block 163
	beq zero, zero, 	loop.16189
create_pixel.2957:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	sw	s3, -16(sp)	! block 1
	sw	s4, -20(sp)	! block 1
	sw	s5, -24(sp)	! block 1
	sw	s6, -28(sp)	! block 1
	sw	s7, -32(sp)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	mv	s5, a0	! block 1
	li	a0, 3	! block 1
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	mv	a1, a0	! block 1
	li	a0, 5	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	mv	s3, a0	! block 1
	li	a0, 3	! block 1
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	sw	a0, 4(s3)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	sw	a0, 8(s3)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	sw	a0, 12(s3)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	sw	a0, 16(s3)	! block 1
	li	a0, 5	! block 1
	mv	a1, zero	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	mv	s6, a0	! block 1
	li	a0, 5	! block 1
	mv	a1, zero	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	mv	s7, a0	! block 1
	li	a0, 3	! block 1
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	mv	a1, a0	! block 1
	li	a0, 5	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	mv	s2, a0	! block 1
	li	a0, 3	! block 1
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	sw	a0, 4(s2)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	sw	a0, 8(s2)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	sw	a0, 12(s2)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	sw	a0, 16(s2)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	mv	a1, a0	! block 1
	li	a0, 5	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	mv	s1, a0	! block 1
	li	a0, 3	! block 1
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	sw	a0, 4(s1)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	sw	a0, 8(s1)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	sw	a0, 12(s1)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	sw	a0, 16(s1)	! block 1
	li	a0, 1	! block 1
	mv	a1, zero	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	mv	s4, a0	! block 1
	li	a0, 3	! block 1
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	mv	a1, a0	! block 1
	li	a0, 5	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	mv	s0, a0	! block 1
	li	a0, 3	! block 1
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	sw	a0, 4(s0)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	sw	a0, 8(s0)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	sw	a0, 12(s0)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	sw	a0, 16(s0)	! block 1
	mv	a0, hp	! block 1
	addi	hp, hp, 32	! block 1
	sw	s0, 28(a0)	! block 1
	sw	s4, 24(a0)	! block 1
	sw	s1, 20(a0)	! block 1
	sw	s2, 16(a0)	! block 1
	sw	s7, 12(a0)	! block 1
	sw	s6, 8(a0)	! block 1
	sw	s3, 4(a0)	! block 1
	sw	s5, 0(a0)	! block 1
	lw	s0, -4(sp)	! block 1
	lw	s1, -8(sp)	! block 1
	lw	s2, -12(sp)	! block 1
	lw	s3, -16(sp)	! block 1
	lw	s4, -20(sp)	! block 1
	lw	s5, -24(sp)	! block 1
	lw	s6, -28(sp)	! block 1
	lw	s7, -32(sp)	! block 1
	ret
calc_dirvec.2969:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	sw	s3, -16(sp)	! block 1
	fsw	f20, -20(sp)	! block 1
	fsw	f21, -24(sp)	! block 1
	fsw	f22, -28(sp)	! block 1
	fsw	f23, -32(sp)	! block 1
	fsw	f24, -36(sp)	! block 1
	fsw	f25, -40(sp)	! block 1
	fsw	f26, -44(sp)	! block 1
	fmv	f22, f8	! block 1
	fmv	f21, f10	! block 1
	fmv	f20, f11	! block 1
	flw	f24, 8(a6)	! block 1
	lw	s3, 4(a6)	! block 1
	mv	s2, a0	! block 1
	mv	s1, a1	! block 1
	mv	s0, a2	! block 1
loop.16380:
	li	t0, 5	! block 2
	blt	s2, t0, bge_else.20851	
	fsqr	f0, f22	! block 3
	fsqr	f1, f9	! block 3
	fadd	f0, f0, f1	! block 3
	la	tmp, l.14329	
	flw	f1, 0(tmp)	! block 3
	fadd	f0, f0, f1	! block 3
	fsqrt	f1, f0	! block 3
	finv	f0, f1	! block 3
	fmul	f3, f22, f0	! block 3
	finv	f0, f1	! block 3
	fmul	f4, f9, f0	! block 3
	la	tmp, l.14329	
	flw	f0, 0(tmp)	! block 3
	finv	f1, f1	! block 3
	fmul	f5, f0, f1	! block 3
	slli	t0, s1, 2	! block 3
	add	t0, s3, t0	! block 3
	lw	t1, 0(t0)	! block 3
	slli	t0, s0, 2	! block 3
	add	t0, t1, t0	! block 3
	lw	t0, 0(t0)	! block 3
	lw	t0, 0(t0)	! block 3
	fsw	f3, 0(t0)	! block 3
	fsw	f4, 4(t0)	! block 3
	fsw	f5, 8(t0)	! block 3
	addi	t0, s0, 40	! block 3
	slli	t0, t0, 2	! block 3
	add	t0, t1, t0	! block 3
	lw	t0, 0(t0)	! block 3
	lw	t0, 0(t0)	! block 3
	fneg	f0, f4	! block 3
	fsw	f3, 0(t0)	! block 3
	fsw	f5, 4(t0)	! block 3
	fsw	f0, 8(t0)	! block 3
	addi	t0, s0, 80	! block 3
	slli	t0, t0, 2	! block 3
	add	t0, t1, t0	! block 3
	lw	t0, 0(t0)	! block 3
	lw	t0, 0(t0)	! block 3
	fneg	f0, f3	! block 3
	fneg	f1, f4	! block 3
	fsw	f5, 0(t0)	! block 3
	fsw	f0, 4(t0)	! block 3
	fsw	f1, 8(t0)	! block 3
	addi	t0, s0, 1	! block 3
	slli	t0, t0, 2	! block 3
	add	t0, t1, t0	! block 3
	lw	t0, 0(t0)	! block 3
	lw	t0, 0(t0)	! block 3
	fneg	f0, f3	! block 3
	fneg	f1, f4	! block 3
	fneg	f2, f5	! block 3
	fsw	f0, 0(t0)	! block 3
	fsw	f1, 4(t0)	! block 3
	fsw	f2, 8(t0)	! block 3
	addi	t0, s0, 41	! block 3
	slli	t0, t0, 2	! block 3
	add	t0, t1, t0	! block 3
	lw	t0, 0(t0)	! block 3
	lw	t0, 0(t0)	! block 3
	fneg	f0, f3	! block 3
	fneg	f1, f5	! block 3
	fsw	f0, 0(t0)	! block 3
	fsw	f1, 4(t0)	! block 3
	fsw	f4, 8(t0)	! block 3
	addi	t0, s0, 81	! block 3
	slli	t0, t0, 2	! block 3
	add	t0, t1, t0	! block 3
	lw	t0, 0(t0)	! block 3
	lw	t0, 0(t0)	! block 3
	fneg	f0, f5	! block 3
	fsw	f0, 0(t0)	! block 3
	fsw	f3, 4(t0)	! block 3
	lw	s0, -4(sp)	! block 3
	lw	s1, -8(sp)	! block 3
	lw	s2, -12(sp)	! block 3
	lw	s3, -16(sp)	! block 3
	flw	f20, -20(sp)	! block 3
	flw	f21, -24(sp)	! block 3
	flw	f22, -28(sp)	! block 3
	flw	f23, -32(sp)	! block 3
	flw	f24, -36(sp)	! block 3
	flw	f25, -40(sp)	! block 3
	flw	f26, -44(sp)	! block 3
	fsw	f4, 8(t0)	! block 3
	ret
bge_else.20851:
	fmul	f0, f9, f9	! block 4
	la	tmp, l.15625	
	flw	f1, 0(tmp)	! block 4
	fadd	f0, f0, f1	! block 4
	fsqrt	f25, f0	! block 4
	la	tmp, l.14329	
	flw	f0, 0(tmp)	! block 4
	finv	f1, f25	! block 4
	fmul	f8, f0, f1	! block 4
	subi	sp, sp, 48	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, atan.2534	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 48	! block 4
	fmul	f22, f21, f8	! block 4
	fmv	f8, f22	! block 4
loop.16383:
	la	tmp, l.14369	
	flw	f0, 0(tmp)	! block 5
	fless	t0, f0, f8	! block 5
	bne	t0, zero, beq_else.20852	
	la	tmp, l.14409	
	flw	f0, 0(tmp)	! block 6
	fadd	f8, f0, f8	! block 6
	beq zero, zero, 	loop.16383
	jal	zero, beq_cont.20853	
beq_else.20852:
	la	tmp, l.14409	
	flw	f0, 0(tmp)	! block 7
	fless	t0, f0, f8	! block 7
	bne	t0, zero, beq_else.20854	
	jal	zero, beq_cont.20855	
beq_else.20854:
	fsub	f8, f8, f0	! block 9
	beq zero, zero, 	loop.16383
beq_cont.20855:
beq_cont.20853:
	fless	t0, f8, f24	! block 12
	bne	t0, zero, beq_else.20856	
	fsub	f8, f8, f24	! block 13
	la	tmp, l.14328	
	flw	f0, 0(tmp)	! block 13
	fless	t0, f8, f0	! block 13
	bne	t0, zero, beq_else.20858	
	fsub	f8, f24, f8	! block 15
	subi	sp, sp, 48	! block 15
	sw	ra, 0(sp)	! block 15
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 48	! block 15
	jal	zero, beq_cont.20859	
beq_else.20858:
	subi	sp, sp, 48	! block 16
	sw	ra, 0(sp)	! block 16
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 16
	lw	ra, 0(sp)	! block 16
	addi	sp, sp, 48	! block 16
beq_cont.20859:
	fneg	f23, f8	! block 17
	jal	zero, beq_cont.20857	
beq_else.20856:
	la	tmp, l.14328	
	flw	f0, 0(tmp)	! block 14
	fless	t0, f8, f0	! block 14
	bne	t0, zero, beq_else.20860	
	fsub	f8, f24, f8	! block 18
	subi	sp, sp, 48	! block 18
	sw	ra, 0(sp)	! block 18
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 18
	lw	ra, 0(sp)	! block 18
	addi	sp, sp, 48	! block 18
	fmv	f23, f8	! block 18
	jal	zero, beq_cont.20861	
beq_else.20860:
	subi	sp, sp, 48	! block 19
	sw	ra, 0(sp)	! block 19
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 19
	lw	ra, 0(sp)	! block 19
	addi	sp, sp, 48	! block 19
	fmv	f23, f8	! block 19
beq_cont.20861:
beq_cont.20857:
loop.16395:
	la	tmp, l.14369	
	flw	f0, 0(tmp)	! block 22
	fless	t0, f0, f22	! block 22
	bne	t0, zero, beq_else.20862	
	la	tmp, l.14409	
	flw	f0, 0(tmp)	! block 23
	fadd	f22, f0, f22	! block 23
	beq zero, zero, 	loop.16395
	jal	zero, beq_cont.20863	
beq_else.20862:
	la	tmp, l.14409	
	flw	f0, 0(tmp)	! block 24
	fless	t0, f0, f22	! block 24
	bne	t0, zero, beq_else.20864	
	jal	zero, beq_cont.20865	
beq_else.20864:
	fsub	f22, f22, f0	! block 26
	beq zero, zero, 	loop.16395
beq_cont.20865:
beq_cont.20863:
	fless	t0, f22, f24	! block 29
	bne	t0, zero, beq_else.20866	
	fsub	f8, f22, f24	! block 30
	la	tmp, l.14328	
	flw	f0, 0(tmp)	! block 30
	fless	t0, f8, f0	! block 30
	bne	t0, zero, beq_else.20868	
	fsub	f8, f24, f8	! block 32
	subi	sp, sp, 48	! block 32
	sw	ra, 0(sp)	! block 32
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 32
	lw	ra, 0(sp)	! block 32
	addi	sp, sp, 48	! block 32
	fneg	f8, f8	! block 32
	jal	zero, beq_cont.20869	
beq_else.20868:
	subi	sp, sp, 48	! block 33
	sw	ra, 0(sp)	! block 33
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 33
	lw	ra, 0(sp)	! block 33
	addi	sp, sp, 48	! block 33
beq_cont.20869:
	fneg	f8, f8	! block 34
	jal	zero, beq_cont.20867	
beq_else.20866:
	la	tmp, l.14328	
	flw	f0, 0(tmp)	! block 31
	fless	t0, f22, f0	! block 31
	bne	t0, zero, beq_else.20870	
	fsub	f8, f24, f22	! block 35
	subi	sp, sp, 48	! block 35
	sw	ra, 0(sp)	! block 35
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 35
	lw	ra, 0(sp)	! block 35
	addi	sp, sp, 48	! block 35
	fneg	f8, f8	! block 35
	jal	zero, beq_cont.20871	
beq_else.20870:
	fmv	f8, f22	! block 36
	subi	sp, sp, 48	! block 36
	sw	ra, 0(sp)	! block 36
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 36
	lw	ra, 0(sp)	! block 36
	addi	sp, sp, 48	! block 36
beq_cont.20871:
beq_cont.20867:
	finv	f0, f8	! block 38
	fmul	f0, f23, f0	! block 38
	fmul	f22, f25, f0	! block 38
	addi	s2, s2, 1	! block 38
	fmul	f0, f22, f22	! block 38
	la	tmp, l.15625	
	flw	f1, 0(tmp)	! block 38
	fadd	f0, f0, f1	! block 38
	fsqrt	f25, f0	! block 38
	la	tmp, l.14329	
	flw	f0, 0(tmp)	! block 38
	finv	f1, f25	! block 38
	fmul	f8, f0, f1	! block 38
	subi	sp, sp, 48	! block 38
	sw	ra, 0(sp)	! block 38
	jal	ra, atan.2534	! block 38
	lw	ra, 0(sp)	! block 38
	addi	sp, sp, 48	! block 38
	fmul	f26, f20, f8	! block 38
	fmv	f8, f26	! block 38
loop.16410:
	la	tmp, l.14369	
	flw	f0, 0(tmp)	! block 39
	fless	t0, f0, f8	! block 39
	bne	t0, zero, beq_else.20872	
	la	tmp, l.14409	
	flw	f0, 0(tmp)	! block 40
	fadd	f8, f0, f8	! block 40
	beq zero, zero, 	loop.16410
	jal	zero, beq_cont.20873	
beq_else.20872:
	la	tmp, l.14409	
	flw	f0, 0(tmp)	! block 41
	fless	t0, f0, f8	! block 41
	bne	t0, zero, beq_else.20874	
	jal	zero, beq_cont.20875	
beq_else.20874:
	fsub	f8, f8, f0	! block 43
	beq zero, zero, 	loop.16410
beq_cont.20875:
beq_cont.20873:
	fless	t0, f8, f24	! block 46
	bne	t0, zero, beq_else.20876	
	fsub	f8, f8, f24	! block 47
	la	tmp, l.14328	
	flw	f0, 0(tmp)	! block 47
	fless	t0, f8, f0	! block 47
	bne	t0, zero, beq_else.20878	
	fsub	f8, f24, f8	! block 49
	subi	sp, sp, 48	! block 49
	sw	ra, 0(sp)	! block 49
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 49
	lw	ra, 0(sp)	! block 49
	addi	sp, sp, 48	! block 49
	jal	zero, beq_cont.20879	
beq_else.20878:
	subi	sp, sp, 48	! block 50
	sw	ra, 0(sp)	! block 50
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 50
	lw	ra, 0(sp)	! block 50
	addi	sp, sp, 48	! block 50
beq_cont.20879:
	fneg	f23, f8	! block 51
	jal	zero, beq_cont.20877	
beq_else.20876:
	la	tmp, l.14328	
	flw	f0, 0(tmp)	! block 48
	fless	t0, f8, f0	! block 48
	bne	t0, zero, beq_else.20880	
	fsub	f8, f24, f8	! block 52
	subi	sp, sp, 48	! block 52
	sw	ra, 0(sp)	! block 52
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 52
	lw	ra, 0(sp)	! block 52
	addi	sp, sp, 48	! block 52
	fmv	f23, f8	! block 52
	jal	zero, beq_cont.20881	
beq_else.20880:
	subi	sp, sp, 48	! block 53
	sw	ra, 0(sp)	! block 53
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 53
	lw	ra, 0(sp)	! block 53
	addi	sp, sp, 48	! block 53
	fmv	f23, f8	! block 53
beq_cont.20881:
beq_cont.20877:
loop.16422:
	la	tmp, l.14369	
	flw	f0, 0(tmp)	! block 56
	fless	t0, f0, f26	! block 56
	bne	t0, zero, beq_else.20882	
	la	tmp, l.14409	
	flw	f0, 0(tmp)	! block 57
	fadd	f26, f0, f26	! block 57
	beq zero, zero, 	loop.16422
	jal	zero, beq_cont.20883	
beq_else.20882:
	la	tmp, l.14409	
	flw	f0, 0(tmp)	! block 58
	fless	t0, f0, f26	! block 58
	bne	t0, zero, beq_else.20884	
	jal	zero, beq_cont.20885	
beq_else.20884:
	fsub	f26, f26, f0	! block 60
	beq zero, zero, 	loop.16422
beq_cont.20885:
beq_cont.20883:
	fless	t0, f26, f24	! block 63
	bne	t0, zero, beq_else.20886	
	fsub	f8, f26, f24	! block 64
	la	tmp, l.14328	
	flw	f0, 0(tmp)	! block 64
	fless	t0, f8, f0	! block 64
	bne	t0, zero, beq_else.20888	
	fsub	f8, f24, f8	! block 66
	subi	sp, sp, 48	! block 66
	sw	ra, 0(sp)	! block 66
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 66
	lw	ra, 0(sp)	! block 66
	addi	sp, sp, 48	! block 66
	fneg	f8, f8	! block 66
	jal	zero, beq_cont.20889	
beq_else.20888:
	subi	sp, sp, 48	! block 67
	sw	ra, 0(sp)	! block 67
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 67
	lw	ra, 0(sp)	! block 67
	addi	sp, sp, 48	! block 67
beq_cont.20889:
	fneg	f8, f8	! block 68
	jal	zero, beq_cont.20887	
beq_else.20886:
	la	tmp, l.14328	
	flw	f0, 0(tmp)	! block 65
	fless	t0, f26, f0	! block 65
	bne	t0, zero, beq_else.20890	
	fsub	f8, f24, f26	! block 69
	subi	sp, sp, 48	! block 69
	sw	ra, 0(sp)	! block 69
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 69
	lw	ra, 0(sp)	! block 69
	addi	sp, sp, 48	! block 69
	fneg	f8, f8	! block 69
	jal	zero, beq_cont.20891	
beq_else.20890:
	fmv	f8, f26	! block 70
	subi	sp, sp, 48	! block 70
	sw	ra, 0(sp)	! block 70
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 70
	lw	ra, 0(sp)	! block 70
	addi	sp, sp, 48	! block 70
beq_cont.20891:
beq_cont.20887:
	finv	f0, f8	! block 72
	fmul	f0, f23, f0	! block 72
	fmul	f9, f25, f0	! block 72
	mv	t2, s2	! block 72
	mv	t1, s1	! block 72
	mv	t0, s0	! block 72
	mv	s2, t2	! block 72
	mv	s1, t1	! block 72
	mv	s0, t0	! block 72
	beq zero, zero, 	loop.16380
calc_dirvec_rows.2982:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	sw	s3, -16(sp)	! block 1
	sw	s4, -20(sp)	! block 1
	sw	s5, -24(sp)	! block 1
	sw	s6, -28(sp)	! block 1
	fsw	f20, -32(sp)	! block 1
	lw	s3, 4(a6)	! block 1
	mv	s2, a0	! block 1
	mv	s1, a1	! block 1
	mv	s0, a2	! block 1
loop.16470:
	blt	s2, zero, bge_else.20892	
	itof	f0, s2	! block 3
	la	tmp, l.16471	
	flw	f1, 0(tmp)	! block 3
	fmul	f0, f0, f1	! block 3
	la	tmp, l.16472	
	flw	f1, 0(tmp)	! block 3
	fsub	f20, f0, f1	! block 3
	li	s4, 4	! block 3
	mv	s5, s1	! block 3
	mv	s6, s0	! block 3
loop.16473:
	blt	s4, zero, bge_else.20893	
	itof	f0, s4	! block 6
	la	tmp, l.16471	
	flw	f1, 0(tmp)	! block 6
	fmul	f0, f0, f1	! block 6
	la	tmp, l.16472	
	flw	f1, 0(tmp)	! block 6
	fsub	f10, f0, f1	! block 6
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 6
	mv	a6, s3	! block 6
	mv	a0, zero	! block 6
	mv	a1, s5	! block 6
	mv	a2, s6	! block 6
	fmv	f9, f8	! block 6
	fmv	f11, f20	! block 6
	subi	sp, sp, 40	! block 6
	sw	ra, 0(sp)	! block 6
	lw	tmp, 0(a6)	! block 6
	jalr	ra, tmp, 0	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 40	! block 6
	itof	f0, s4	! block 6
	la	tmp, l.16471	
	flw	f1, 0(tmp)	! block 6
	fmul	f0, f0, f1	! block 6
	la	tmp, l.15625	
	flw	f1, 0(tmp)	! block 6
	fadd	f10, f0, f1	! block 6
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 6
	addi	a2, s6, 2	! block 6
	mv	a6, s3	! block 6
	mv	a0, zero	! block 6
	mv	a1, s5	! block 6
	fmv	f9, f8	! block 6
	fmv	f11, f20	! block 6
	subi	sp, sp, 40	! block 6
	sw	ra, 0(sp)	! block 6
	lw	tmp, 0(a6)	! block 6
	jalr	ra, tmp, 0	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 40	! block 6
	subi	t2, s4, 1	! block 6
	addi	t1, s5, 1	! block 6
	li	t0, 5	! block 6
	blt	t1, t0, bge_else.20895	
	subi	t1, t1, 5	! block 8
	jal	zero, bge_cont.20896	
bge_else.20895:
bge_cont.20896:
	mv	t0, s6	! block 10
	mv	s4, t2	! block 10
	mv	s5, t1	! block 10
	mv	s6, t0	! block 10
	beq zero, zero, 	loop.16473
	jal	zero, bge_cont.20894	
bge_else.20893:
bge_cont.20894:
	subi	t2, s2, 1	! block 12
	addi	t1, s1, 2	! block 12
	li	t0, 5	! block 12
	blt	t1, t0, bge_else.20897	
	subi	t1, t1, 5	! block 13
	jal	zero, bge_cont.20898	
bge_else.20897:
bge_cont.20898:
	addi	t0, s0, 4	! block 15
	mv	s2, t2	! block 15
	mv	s1, t1	! block 15
	mv	s0, t0	! block 15
	beq zero, zero, 	loop.16470
bge_else.20892:
	lw	s0, -4(sp)	! block 4
	lw	s1, -8(sp)	! block 4
	lw	s2, -12(sp)	! block 4
	lw	s3, -16(sp)	! block 4
	lw	s4, -20(sp)	! block 4
	lw	s5, -24(sp)	! block 4
	lw	s6, -28(sp)	! block 4
	flw	f20, -32(sp)	! block 4
	ret
setup_rect_reflection.3007:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	sw	s3, -16(sp)	! block 1
	sw	s4, -20(sp)	! block 1
	sw	s5, -24(sp)	! block 1
	sw	s6, -28(sp)	! block 1
	sw	s7, -32(sp)	! block 1
	sw	s8, -36(sp)	! block 1
	sw	s9, -40(sp)	! block 1
	sw	s10, -44(sp)	! block 1
	fsw	f20, -48(sp)	! block 1
	fsw	f21, -52(sp)	! block 1
	fsw	f22, -56(sp)	! block 1
	fsw	f23, -60(sp)	! block 1
	fsw	f24, -64(sp)	! block 1
	lw	s10, 20(a6)	! block 1
	lw	s4, 16(a6)	! block 1
	lw	t0, 12(a6)	! block 1
	sw	t0, -68(sp)	! block 1
	lw	s3, 8(a6)	! block 1
	lw	s2, 4(a6)	! block 1
	slli	s8, a0, 2	! block 1
	lw	t0, -68(sp)	! block 1
	lw	s7, 0(t0)	! block 1
	la	tmp, l.14329	
	flw	f0, 0(tmp)	! block 1
	lw	t0, 28(a1)	! block 1
	flw	f1, 0(t0)	! block 1
	fsub	f21, f0, f1	! block 1
	flw	f0, 0(s2)	! block 1
	fneg	f22, f0	! block 1
	flw	f0, 4(s2)	! block 1
	fneg	f23, f0	! block 1
	flw	f0, 8(s2)	! block 1
	fneg	f24, f0	! block 1
	addi	t0, s8, 1	! block 1
	sw	t0, -72(sp)	! block 1
	flw	f20, 0(s2)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 80	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 80	! block 1
	mv	s0, a0	! block 1
	lw	a0, 0(s3)	! block 1
	mv	a1, s0	! block 1
	subi	sp, sp, 80	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 80	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 8	! block 1
	sw	a0, 4(t0)	! block 1
	sw	s0, 0(t0)	! block 1
	mv	s9, t0	! block 1
	fsw	f20, 0(s0)	! block 1
	fsw	f23, 4(s0)	! block 1
	fsw	f24, 8(s0)	! block 1
	lw	t0, 0(s3)	! block 1
	li	s0, 1	! block 1
	subi	t0, t0, 1	! block 1
	mv	s1, s9	! block 1
	mv	s5, t0	! block 1
loop.16513:
	blt	s5, zero, bge_else.20899	
	slli	t0, s5, 2	! block 3
	add	t0, s4, t0	! block 3
	lw	a1, 0(t0)	! block 3
	lw	s6, 4(s1)	! block 3
	lw	a0, 0(s1)	! block 3
	lw	t1, 4(a1)	! block 3
	bne	t1, s0, beq_else.20901	
	subi	sp, sp, 80	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, setup_rect_table.2762	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 80	! block 5
	slli	t0, s5, 2	! block 5
	add	t0, s6, t0	! block 5
	sw	a0, 0(t0)	! block 5
	jal	zero, beq_cont.20902	
beq_else.20901:
	li	t0, 2	! block 6
	bne	t1, t0, beq_else.20903	
	subi	sp, sp, 80	! block 7
	sw	ra, 0(sp)	! block 7
	jal	ra, setup_surface_table.2765	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 80	! block 7
	slli	t0, s5, 2	! block 7
	add	t0, s6, t0	! block 7
	sw	a0, 0(t0)	! block 7
	jal	zero, beq_cont.20904	
beq_else.20903:
	subi	sp, sp, 80	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, setup_second_table.2768	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 80	! block 8
	slli	t0, s5, 2	! block 8
	add	t0, s6, t0	! block 8
	sw	a0, 0(t0)	! block 8
beq_cont.20904:
beq_cont.20902:
	subi	t0, s5, 1	! block 10
	mv	t1, s1	! block 10
	mv	s1, t1	! block 10
	mv	s5, t0	! block 10
	beq zero, zero, 	loop.16513
	jal	zero, bge_cont.20900	
bge_else.20899:
bge_cont.20900:
	mv	t0, hp	! block 12
	addi	hp, hp, 16	! block 12
	fsw	f21, 8(t0)	! block 12
	sw	s9, 4(t0)	! block 12
	lw	t1, -72(sp)	! block 12
	sw	t1, 0(t0)	! block 12
	slli	t1, s7, 2	! block 12
	add	t1, s10, t1	! block 12
	sw	t0, 0(t1)	! block 12
	addi	t0, s7, 1	! block 12
	sw	t0, -76(sp)	! block 12
	addi	t0, s8, 2	! block 12
	sw	t0, -80(sp)	! block 12
	flw	f20, 4(s2)	! block 12
	li	a0, 3	! block 12
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 12
	subi	sp, sp, 88	! block 12
	sw	ra, 0(sp)	! block 12
	jal	ra, min_caml_create_float_array	! block 12
	lw	ra, 0(sp)	! block 12
	addi	sp, sp, 88	! block 12
	mv	s0, a0	! block 12
	lw	a0, 0(s3)	! block 12
	mv	a1, s0	! block 12
	subi	sp, sp, 88	! block 12
	sw	ra, 0(sp)	! block 12
	jal	ra, min_caml_create_array	! block 12
	lw	ra, 0(sp)	! block 12
	addi	sp, sp, 88	! block 12
	mv	t0, hp	! block 12
	addi	hp, hp, 8	! block 12
	sw	a0, 4(t0)	! block 12
	sw	s0, 0(t0)	! block 12
	mv	s9, t0	! block 12
	fsw	f22, 0(s0)	! block 12
	fsw	f20, 4(s0)	! block 12
	fsw	f24, 8(s0)	! block 12
	lw	t0, 0(s3)	! block 12
	li	s0, 1	! block 12
	subi	t0, t0, 1	! block 12
	mv	s1, s9	! block 12
	mv	s5, t0	! block 12
loop.16544:
	blt	s5, zero, bge_else.20905	
	slli	t0, s5, 2	! block 14
	add	t0, s4, t0	! block 14
	lw	a1, 0(t0)	! block 14
	lw	s6, 4(s1)	! block 14
	lw	a0, 0(s1)	! block 14
	lw	t1, 4(a1)	! block 14
	bne	t1, s0, beq_else.20907	
	subi	sp, sp, 88	! block 16
	sw	ra, 0(sp)	! block 16
	jal	ra, setup_rect_table.2762	! block 16
	lw	ra, 0(sp)	! block 16
	addi	sp, sp, 88	! block 16
	slli	t0, s5, 2	! block 16
	add	t0, s6, t0	! block 16
	sw	a0, 0(t0)	! block 16
	jal	zero, beq_cont.20908	
beq_else.20907:
	li	t0, 2	! block 17
	bne	t1, t0, beq_else.20909	
	subi	sp, sp, 88	! block 18
	sw	ra, 0(sp)	! block 18
	jal	ra, setup_surface_table.2765	! block 18
	lw	ra, 0(sp)	! block 18
	addi	sp, sp, 88	! block 18
	slli	t0, s5, 2	! block 18
	add	t0, s6, t0	! block 18
	sw	a0, 0(t0)	! block 18
	jal	zero, beq_cont.20910	
beq_else.20909:
	subi	sp, sp, 88	! block 19
	sw	ra, 0(sp)	! block 19
	jal	ra, setup_second_table.2768	! block 19
	lw	ra, 0(sp)	! block 19
	addi	sp, sp, 88	! block 19
	slli	t0, s5, 2	! block 19
	add	t0, s6, t0	! block 19
	sw	a0, 0(t0)	! block 19
beq_cont.20910:
beq_cont.20908:
	subi	t0, s5, 1	! block 21
	mv	t1, s1	! block 21
	mv	s1, t1	! block 21
	mv	s5, t0	! block 21
	beq zero, zero, 	loop.16544
	jal	zero, bge_cont.20906	
bge_else.20905:
bge_cont.20906:
	mv	t0, hp	! block 23
	addi	hp, hp, 16	! block 23
	fsw	f21, 8(t0)	! block 23
	sw	s9, 4(t0)	! block 23
	lw	t1, -80(sp)	! block 23
	sw	t1, 0(t0)	! block 23
	lw	t1, -76(sp)	! block 23
	slli	t1, t1, 2	! block 23
	add	t1, s10, t1	! block 23
	sw	t0, 0(t1)	! block 23
	addi	s9, s7, 2	! block 23
	li	a0, 3	! block 23
	addi	s6, s8, 3	! block 23
	flw	f20, 8(s2)	! block 23
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 23
	subi	sp, sp, 88	! block 23
	sw	ra, 0(sp)	! block 23
	jal	ra, min_caml_create_float_array	! block 23
	lw	ra, 0(sp)	! block 23
	addi	sp, sp, 88	! block 23
	mv	s0, a0	! block 23
	lw	a0, 0(s3)	! block 23
	mv	a1, s0	! block 23
	subi	sp, sp, 88	! block 23
	sw	ra, 0(sp)	! block 23
	jal	ra, min_caml_create_array	! block 23
	lw	ra, 0(sp)	! block 23
	addi	sp, sp, 88	! block 23
	mv	t0, hp	! block 23
	addi	hp, hp, 8	! block 23
	sw	a0, 4(t0)	! block 23
	sw	s0, 0(t0)	! block 23
	mv	s5, t0	! block 23
	fsw	f22, 0(s0)	! block 23
	fsw	f23, 4(s0)	! block 23
	fsw	f20, 8(s0)	! block 23
	lw	t0, 0(s3)	! block 23
	li	s0, 1	! block 23
	subi	t0, t0, 1	! block 23
	mv	s1, s5	! block 23
	mv	s2, t0	! block 23
loop.16575:
	blt	s2, zero, bge_else.20911	
	slli	t0, s2, 2	! block 25
	add	t0, s4, t0	! block 25
	lw	a1, 0(t0)	! block 25
	lw	s3, 4(s1)	! block 25
	lw	a0, 0(s1)	! block 25
	lw	t1, 4(a1)	! block 25
	bne	t1, s0, beq_else.20913	
	subi	sp, sp, 88	! block 27
	sw	ra, 0(sp)	! block 27
	jal	ra, setup_rect_table.2762	! block 27
	lw	ra, 0(sp)	! block 27
	addi	sp, sp, 88	! block 27
	slli	t0, s2, 2	! block 27
	add	t0, s3, t0	! block 27
	sw	a0, 0(t0)	! block 27
	jal	zero, beq_cont.20914	
beq_else.20913:
	li	t0, 2	! block 28
	bne	t1, t0, beq_else.20915	
	subi	sp, sp, 88	! block 29
	sw	ra, 0(sp)	! block 29
	jal	ra, setup_surface_table.2765	! block 29
	lw	ra, 0(sp)	! block 29
	addi	sp, sp, 88	! block 29
	slli	t0, s2, 2	! block 29
	add	t0, s3, t0	! block 29
	sw	a0, 0(t0)	! block 29
	jal	zero, beq_cont.20916	
beq_else.20915:
	subi	sp, sp, 88	! block 30
	sw	ra, 0(sp)	! block 30
	jal	ra, setup_second_table.2768	! block 30
	lw	ra, 0(sp)	! block 30
	addi	sp, sp, 88	! block 30
	slli	t0, s2, 2	! block 30
	add	t0, s3, t0	! block 30
	sw	a0, 0(t0)	! block 30
beq_cont.20916:
beq_cont.20914:
	subi	t0, s2, 1	! block 32
	mv	t1, s1	! block 32
	mv	s1, t1	! block 32
	mv	s2, t0	! block 32
	beq zero, zero, 	loop.16575
	jal	zero, bge_cont.20912	
bge_else.20911:
bge_cont.20912:
	mv	t0, hp	! block 34
	addi	hp, hp, 16	! block 34
	fsw	f21, 8(t0)	! block 34
	sw	s5, 4(t0)	! block 34
	sw	s6, 0(t0)	! block 34
	slli	t1, s9, 2	! block 34
	add	t1, s10, t1	! block 34
	sw	t0, 0(t1)	! block 34
	addi	t1, s7, 3	! block 34
	lw	s0, -4(sp)	! block 34
	lw	s1, -8(sp)	! block 34
	lw	s2, -12(sp)	! block 34
	lw	s3, -16(sp)	! block 34
	lw	s4, -20(sp)	! block 34
	lw	s5, -24(sp)	! block 34
	lw	s6, -28(sp)	! block 34
	lw	s7, -32(sp)	! block 34
	lw	s8, -36(sp)	! block 34
	lw	s9, -40(sp)	! block 34
	lw	s10, -44(sp)	! block 34
	flw	f20, -48(sp)	! block 34
	flw	f21, -52(sp)	! block 34
	flw	f22, -56(sp)	! block 34
	flw	f23, -60(sp)	! block 34
	flw	f24, -64(sp)	! block 34
	lw	t0, -68(sp)	! block 34
	sw	t1, 0(t0)	! block 34
	ret
setup_surface_reflection.3010:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	sw	s3, -16(sp)	! block 1
	sw	s4, -20(sp)	! block 1
	sw	s5, -24(sp)	! block 1
	sw	s6, -28(sp)	! block 1
	sw	s7, -32(sp)	! block 1
	sw	s8, -36(sp)	! block 1
	fsw	f20, -40(sp)	! block 1
	fsw	f21, -44(sp)	! block 1
	fsw	f22, -48(sp)	! block 1
	fsw	f23, -52(sp)	! block 1
	lw	s8, 20(a6)	! block 1
	lw	s6, 16(a6)	! block 1
	lw	t0, 12(a6)	! block 1
	sw	t0, -56(sp)	! block 1
	lw	s0, 8(a6)	! block 1
	lw	t1, 4(a6)	! block 1
	slli	t0, a0, 2	! block 1
	addi	s7, t0, 1	! block 1
	lw	t0, -56(sp)	! block 1
	lw	s5, 0(t0)	! block 1
	la	tmp, l.14329	
	flw	f0, 0(tmp)	! block 1
	lw	t0, 28(a1)	! block 1
	flw	f1, 0(t0)	! block 1
	fsub	f23, f0, f1	! block 1
	lw	t0, 16(a1)	! block 1
	flw	f0, 0(t1)	! block 1
	flw	f1, 0(t0)	! block 1
	fmul	f1, f0, f1	! block 1
	flw	f2, 4(t1)	! block 1
	flw	f3, 4(t0)	! block 1
	fmul	f3, f2, f3	! block 1
	fadd	f1, f1, f3	! block 1
	flw	f3, 8(t1)	! block 1
	flw	f4, 8(t0)	! block 1
	fmul	f4, f3, f4	! block 1
	fadd	f5, f1, f4	! block 1
	la	tmp, l.14330	
	flw	f1, 0(tmp)	! block 1
	lw	t0, 16(a1)	! block 1
	flw	f4, 0(t0)	! block 1
	fmul	f4, f1, f4	! block 1
	fmul	f4, f4, f5	! block 1
	fsub	f20, f4, f0	! block 1
	lw	t0, 16(a1)	! block 1
	flw	f0, 4(t0)	! block 1
	fmul	f0, f1, f0	! block 1
	fmul	f0, f0, f5	! block 1
	fsub	f21, f0, f2	! block 1
	lw	t0, 16(a1)	! block 1
	flw	f0, 8(t0)	! block 1
	fmul	f0, f1, f0	! block 1
	fmul	f0, f0, f5	! block 1
	fsub	f22, f0, f3	! block 1
	li	a0, 3	! block 1
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 64	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 64	! block 1
	mv	s1, a0	! block 1
	lw	a0, 0(s0)	! block 1
	mv	a1, s1	! block 1
	subi	sp, sp, 64	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 64	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 8	! block 1
	sw	a0, 4(t0)	! block 1
	sw	s1, 0(t0)	! block 1
	mv	s2, t0	! block 1
	fsw	f20, 0(s1)	! block 1
	fsw	f21, 4(s1)	! block 1
	fsw	f22, 8(s1)	! block 1
	lw	t0, 0(s0)	! block 1
	li	s0, 1	! block 1
	subi	t0, t0, 1	! block 1
	mv	s1, s2	! block 1
	mv	s3, t0	! block 1
loop.16617:
	blt	s3, zero, bge_else.20917	
	slli	t0, s3, 2	! block 3
	add	t0, s6, t0	! block 3
	lw	a1, 0(t0)	! block 3
	lw	s4, 4(s1)	! block 3
	lw	a0, 0(s1)	! block 3
	lw	t1, 4(a1)	! block 3
	bne	t1, s0, beq_else.20919	
	subi	sp, sp, 64	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, setup_rect_table.2762	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 64	! block 5
	slli	t0, s3, 2	! block 5
	add	t0, s4, t0	! block 5
	sw	a0, 0(t0)	! block 5
	jal	zero, beq_cont.20920	
beq_else.20919:
	li	t0, 2	! block 6
	bne	t1, t0, beq_else.20921	
	subi	sp, sp, 64	! block 7
	sw	ra, 0(sp)	! block 7
	jal	ra, setup_surface_table.2765	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 64	! block 7
	slli	t0, s3, 2	! block 7
	add	t0, s4, t0	! block 7
	sw	a0, 0(t0)	! block 7
	jal	zero, beq_cont.20922	
beq_else.20921:
	subi	sp, sp, 64	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, setup_second_table.2768	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 64	! block 8
	slli	t0, s3, 2	! block 8
	add	t0, s4, t0	! block 8
	sw	a0, 0(t0)	! block 8
beq_cont.20922:
beq_cont.20920:
	subi	t0, s3, 1	! block 10
	mv	t1, s1	! block 10
	mv	s1, t1	! block 10
	mv	s3, t0	! block 10
	beq zero, zero, 	loop.16617
	jal	zero, bge_cont.20918	
bge_else.20917:
bge_cont.20918:
	mv	t0, hp	! block 12
	addi	hp, hp, 16	! block 12
	fsw	f23, 8(t0)	! block 12
	sw	s2, 4(t0)	! block 12
	sw	s7, 0(t0)	! block 12
	slli	t1, s5, 2	! block 12
	add	t1, s8, t1	! block 12
	sw	t0, 0(t1)	! block 12
	addi	t1, s5, 1	! block 12
	lw	s0, -4(sp)	! block 12
	lw	s1, -8(sp)	! block 12
	lw	s2, -12(sp)	! block 12
	lw	s3, -16(sp)	! block 12
	lw	s4, -20(sp)	! block 12
	lw	s5, -24(sp)	! block 12
	lw	s6, -28(sp)	! block 12
	lw	s7, -32(sp)	! block 12
	lw	s8, -36(sp)	! block 12
	flw	f20, -40(sp)	! block 12
	flw	f21, -44(sp)	! block 12
	flw	f22, -48(sp)	! block 12
	flw	f23, -52(sp)	! block 12
	lw	t0, -56(sp)	! block 12
	sw	t1, 0(t0)	! block 12
	ret
rt.3015:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	sw	s3, -16(sp)	! block 1
	sw	s4, -20(sp)	! block 1
	sw	s5, -24(sp)	! block 1
	sw	s6, -28(sp)	! block 1
	sw	s7, -32(sp)	! block 1
	sw	s8, -36(sp)	! block 1
	sw	s9, -40(sp)	! block 1
	sw	s10, -44(sp)	! block 1
	sw	a2, -48(sp)	! block 1
	lw	t0, 84(a6)	! block 1
	sw	t0, -52(sp)	! block 1
	lw	t0, 80(a6)	! block 1
	sw	t0, -56(sp)	! block 1
	lw	t0, 76(a6)	! block 1
	sw	t0, -60(sp)	! block 1
	lw	t0, 72(a6)	! block 1
	sw	t0, -64(sp)	! block 1
	lw	t0, 68(a6)	! block 1
	sw	t0, -68(sp)	! block 1
	lw	t0, 64(a6)	! block 1
	sw	t0, -72(sp)	! block 1
	lw	t0, 60(a6)	! block 1
	sw	t0, -76(sp)	! block 1
	lw	t0, 56(a6)	! block 1
	sw	t0, -80(sp)	! block 1
	lw	t0, 52(a6)	! block 1
	sw	t0, -84(sp)	! block 1
	lw	t0, 48(a6)	! block 1
	sw	t0, -88(sp)	! block 1
	lw	t0, 44(a6)	! block 1
	sw	t0, -92(sp)	! block 1
	lw	t0, 40(a6)	! block 1
	sw	t0, -96(sp)	! block 1
	lw	t0, 36(a6)	! block 1
	sw	t0, -100(sp)	! block 1
	lw	s6, 32(a6)	! block 1
	lw	t0, 28(a6)	! block 1
	sw	t0, -104(sp)	! block 1
	lw	t0, 24(a6)	! block 1
	sw	t0, -108(sp)	! block 1
	lw	t0, 20(a6)	! block 1
	sw	t0, -112(sp)	! block 1
	lw	t0, 16(a6)	! block 1
	sw	t0, -116(sp)	! block 1
	lw	t0, 12(a6)	! block 1
	sw	t0, -120(sp)	! block 1
	lw	t0, 8(a6)	! block 1
	sw	t0, -124(sp)	! block 1
	lw	t0, 4(a6)	! block 1
	sw	t0, -128(sp)	! block 1
	lw	t0, -112(sp)	! block 1
	sw	a0, 0(t0)	! block 1
	lw	t0, -112(sp)	! block 1
	sw	a1, 4(t0)	! block 1
	srai	t1, a0, 1	! block 1
	lw	t0, -116(sp)	! block 1
	sw	t1, 0(t0)	! block 1
	srai	t1, a1, 1	! block 1
	lw	t0, -116(sp)	! block 1
	sw	t1, 4(t0)	! block 1
	la	tmp, l.16640	
	flw	f0, 0(tmp)	! block 1
	itof	f1, a0	! block 1
	finv	f1, f1	! block 1
	fmul	f0, f0, f1	! block 1
	lw	t0, -76(sp)	! block 1
	fsw	f0, 0(t0)	! block 1
	lw	t0, -112(sp)	! block 1
	lw	s0, 0(t0)	! block 1
	subi	sp, sp, 136	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, create_pixel.2957	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 136	! block 1
	mv	a1, a0	! block 1
	mv	a0, s0	! block 1
	subi	sp, sp, 136	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 136	! block 1
	lw	t0, -112(sp)	! block 1
	lw	t0, 0(t0)	! block 1
	subi	t0, t0, 2	! block 1
	mv	s4, a0	! block 1
	mv	s5, t0	! block 1
loop.16648:
	blt	s5, zero, bge_else.20923	
	li	a0, 3	! block 3
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 136	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 136	! block 3
	mv	s8, a0	! block 3
	li	a0, 3	! block 3
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 136	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 136	! block 3
	mv	a1, a0	! block 3
	li	a0, 5	! block 3
	subi	sp, sp, 136	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 136	! block 3
	mv	s3, a0	! block 3
	li	a0, 3	! block 3
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 136	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 136	! block 3
	sw	a0, 4(s3)	! block 3
	li	a0, 3	! block 3
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 136	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 136	! block 3
	sw	a0, 8(s3)	! block 3
	li	a0, 3	! block 3
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 136	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 136	! block 3
	sw	a0, 12(s3)	! block 3
	li	a0, 3	! block 3
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 136	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 136	! block 3
	sw	a0, 16(s3)	! block 3
	li	a0, 5	! block 3
	mv	a1, zero	! block 3
	subi	sp, sp, 136	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 136	! block 3
	mv	s7, a0	! block 3
	li	a0, 5	! block 3
	mv	a1, zero	! block 3
	subi	sp, sp, 136	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 136	! block 3
	mv	s10, a0	! block 3
	li	a0, 3	! block 3
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 136	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 136	! block 3
	mv	a1, a0	! block 3
	li	a0, 5	! block 3
	subi	sp, sp, 136	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 136	! block 3
	mv	s2, a0	! block 3
	li	a0, 3	! block 3
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 136	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 136	! block 3
	sw	a0, 4(s2)	! block 3
	li	a0, 3	! block 3
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 136	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 136	! block 3
	sw	a0, 8(s2)	! block 3
	li	a0, 3	! block 3
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 136	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 136	! block 3
	sw	a0, 12(s2)	! block 3
	li	a0, 3	! block 3
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 136	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 136	! block 3
	sw	a0, 16(s2)	! block 3
	li	a0, 3	! block 3
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 136	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 136	! block 3
	mv	a1, a0	! block 3
	li	a0, 5	! block 3
	subi	sp, sp, 136	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 136	! block 3
	mv	s1, a0	! block 3
	li	a0, 3	! block 3
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 136	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 136	! block 3
	sw	a0, 4(s1)	! block 3
	li	a0, 3	! block 3
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 136	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 136	! block 3
	sw	a0, 8(s1)	! block 3
	li	a0, 3	! block 3
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 136	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 136	! block 3
	sw	a0, 12(s1)	! block 3
	li	a0, 3	! block 3
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 136	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 136	! block 3
	sw	a0, 16(s1)	! block 3
	li	a0, 1	! block 3
	mv	a1, zero	! block 3
	subi	sp, sp, 136	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 136	! block 3
	mv	s9, a0	! block 3
	li	a0, 3	! block 3
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 136	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 136	! block 3
	mv	a1, a0	! block 3
	li	a0, 5	! block 3
	subi	sp, sp, 136	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 136	! block 3
	mv	s0, a0	! block 3
	li	a0, 3	! block 3
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 136	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 136	! block 3
	sw	a0, 4(s0)	! block 3
	li	a0, 3	! block 3
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 136	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 136	! block 3
	sw	a0, 8(s0)	! block 3
	li	a0, 3	! block 3
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 136	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 136	! block 3
	sw	a0, 12(s0)	! block 3
	li	a0, 3	! block 3
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 136	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 136	! block 3
	sw	a0, 16(s0)	! block 3
	mv	t0, hp	! block 3
	addi	hp, hp, 32	! block 3
	sw	s0, 28(t0)	! block 3
	sw	s9, 24(t0)	! block 3
	sw	s1, 20(t0)	! block 3
	sw	s2, 16(t0)	! block 3
	sw	s10, 12(t0)	! block 3
	sw	s7, 8(t0)	! block 3
	sw	s3, 4(t0)	! block 3
	sw	s8, 0(t0)	! block 3
	slli	t1, s5, 2	! block 3
	add	t1, s4, t1	! block 3
	sw	t0, 0(t1)	! block 3
	subi	t0, s5, 1	! block 3
	mv	t1, s4	! block 3
	mv	s4, t1	! block 3
	mv	s5, t0	! block 3
	beq zero, zero, 	loop.16648
	jal	zero, bge_cont.20924	
bge_else.20923:
	sw	s4, -132(sp)	! block 4
bge_cont.20924:
	lw	t0, -112(sp)	! block 6
	lw	s0, 0(t0)	! block 6
	subi	sp, sp, 136	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, create_pixel.2957	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 136	! block 6
	mv	a1, a0	! block 6
	mv	a0, s0	! block 6
	subi	sp, sp, 136	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, min_caml_create_array	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 136	! block 6
	lw	t0, -112(sp)	! block 6
	lw	t0, 0(t0)	! block 6
	subi	t0, t0, 2	! block 6
	mv	s4, a0	! block 6
	mv	s5, t0	! block 6
loop.16738:
	blt	s5, zero, bge_else.20925	
	li	a0, 3	! block 8
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 8
	subi	sp, sp, 136	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 136	! block 8
	mv	s8, a0	! block 8
	li	a0, 3	! block 8
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 8
	subi	sp, sp, 136	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 136	! block 8
	mv	a1, a0	! block 8
	li	a0, 5	! block 8
	subi	sp, sp, 136	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 136	! block 8
	mv	s3, a0	! block 8
	li	a0, 3	! block 8
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 8
	subi	sp, sp, 136	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 136	! block 8
	sw	a0, 4(s3)	! block 8
	li	a0, 3	! block 8
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 8
	subi	sp, sp, 136	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 136	! block 8
	sw	a0, 8(s3)	! block 8
	li	a0, 3	! block 8
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 8
	subi	sp, sp, 136	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 136	! block 8
	sw	a0, 12(s3)	! block 8
	li	a0, 3	! block 8
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 8
	subi	sp, sp, 136	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 136	! block 8
	sw	a0, 16(s3)	! block 8
	li	a0, 5	! block 8
	mv	a1, zero	! block 8
	subi	sp, sp, 136	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 136	! block 8
	mv	s7, a0	! block 8
	li	a0, 5	! block 8
	mv	a1, zero	! block 8
	subi	sp, sp, 136	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 136	! block 8
	mv	s10, a0	! block 8
	li	a0, 3	! block 8
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 8
	subi	sp, sp, 136	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 136	! block 8
	mv	a1, a0	! block 8
	li	a0, 5	! block 8
	subi	sp, sp, 136	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 136	! block 8
	mv	s2, a0	! block 8
	li	a0, 3	! block 8
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 8
	subi	sp, sp, 136	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 136	! block 8
	sw	a0, 4(s2)	! block 8
	li	a0, 3	! block 8
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 8
	subi	sp, sp, 136	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 136	! block 8
	sw	a0, 8(s2)	! block 8
	li	a0, 3	! block 8
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 8
	subi	sp, sp, 136	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 136	! block 8
	sw	a0, 12(s2)	! block 8
	li	a0, 3	! block 8
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 8
	subi	sp, sp, 136	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 136	! block 8
	sw	a0, 16(s2)	! block 8
	li	a0, 3	! block 8
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 8
	subi	sp, sp, 136	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 136	! block 8
	mv	a1, a0	! block 8
	li	a0, 5	! block 8
	subi	sp, sp, 136	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 136	! block 8
	mv	s1, a0	! block 8
	li	a0, 3	! block 8
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 8
	subi	sp, sp, 136	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 136	! block 8
	sw	a0, 4(s1)	! block 8
	li	a0, 3	! block 8
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 8
	subi	sp, sp, 136	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 136	! block 8
	sw	a0, 8(s1)	! block 8
	li	a0, 3	! block 8
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 8
	subi	sp, sp, 136	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 136	! block 8
	sw	a0, 12(s1)	! block 8
	li	a0, 3	! block 8
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 8
	subi	sp, sp, 136	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 136	! block 8
	sw	a0, 16(s1)	! block 8
	li	a0, 1	! block 8
	mv	a1, zero	! block 8
	subi	sp, sp, 136	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 136	! block 8
	mv	s9, a0	! block 8
	li	a0, 3	! block 8
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 8
	subi	sp, sp, 136	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 136	! block 8
	mv	a1, a0	! block 8
	li	a0, 5	! block 8
	subi	sp, sp, 136	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 136	! block 8
	mv	s0, a0	! block 8
	li	a0, 3	! block 8
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 8
	subi	sp, sp, 136	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 136	! block 8
	sw	a0, 4(s0)	! block 8
	li	a0, 3	! block 8
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 8
	subi	sp, sp, 136	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 136	! block 8
	sw	a0, 8(s0)	! block 8
	li	a0, 3	! block 8
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 8
	subi	sp, sp, 136	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 136	! block 8
	sw	a0, 12(s0)	! block 8
	li	a0, 3	! block 8
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 8
	subi	sp, sp, 136	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 136	! block 8
	sw	a0, 16(s0)	! block 8
	mv	t0, hp	! block 8
	addi	hp, hp, 32	! block 8
	sw	s0, 28(t0)	! block 8
	sw	s9, 24(t0)	! block 8
	sw	s1, 20(t0)	! block 8
	sw	s2, 16(t0)	! block 8
	sw	s10, 12(t0)	! block 8
	sw	s7, 8(t0)	! block 8
	sw	s3, 4(t0)	! block 8
	sw	s8, 0(t0)	! block 8
	slli	t1, s5, 2	! block 8
	add	t1, s4, t1	! block 8
	sw	t0, 0(t1)	! block 8
	subi	t0, s5, 1	! block 8
	mv	t1, s4	! block 8
	mv	s4, t1	! block 8
	mv	s5, t0	! block 8
	beq zero, zero, 	loop.16738
	jal	zero, bge_cont.20926	
bge_else.20925:
	sw	s4, -136(sp)	! block 9
bge_cont.20926:
	lw	t0, -112(sp)	! block 11
	lw	s0, 0(t0)	! block 11
	subi	sp, sp, 144	! block 11
	sw	ra, 0(sp)	! block 11
	jal	ra, create_pixel.2957	! block 11
	lw	ra, 0(sp)	! block 11
	addi	sp, sp, 144	! block 11
	mv	a1, a0	! block 11
	mv	a0, s0	! block 11
	subi	sp, sp, 144	! block 11
	sw	ra, 0(sp)	! block 11
	jal	ra, min_caml_create_array	! block 11
	lw	ra, 0(sp)	! block 11
	addi	sp, sp, 144	! block 11
	lw	t0, -112(sp)	! block 11
	lw	t0, 0(t0)	! block 11
	subi	t0, t0, 2	! block 11
	mv	s4, a0	! block 11
	mv	s5, t0	! block 11
loop.16828:
	blt	s5, zero, bge_else.20927	
	li	a0, 3	! block 13
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 13
	subi	sp, sp, 144	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 144	! block 13
	mv	s8, a0	! block 13
	li	a0, 3	! block 13
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 13
	subi	sp, sp, 144	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 144	! block 13
	mv	a1, a0	! block 13
	li	a0, 5	! block 13
	subi	sp, sp, 144	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 144	! block 13
	mv	s3, a0	! block 13
	li	a0, 3	! block 13
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 13
	subi	sp, sp, 144	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 144	! block 13
	sw	a0, 4(s3)	! block 13
	li	a0, 3	! block 13
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 13
	subi	sp, sp, 144	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 144	! block 13
	sw	a0, 8(s3)	! block 13
	li	a0, 3	! block 13
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 13
	subi	sp, sp, 144	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 144	! block 13
	sw	a0, 12(s3)	! block 13
	li	a0, 3	! block 13
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 13
	subi	sp, sp, 144	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 144	! block 13
	sw	a0, 16(s3)	! block 13
	li	a0, 5	! block 13
	mv	a1, zero	! block 13
	subi	sp, sp, 144	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 144	! block 13
	mv	s7, a0	! block 13
	li	a0, 5	! block 13
	mv	a1, zero	! block 13
	subi	sp, sp, 144	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 144	! block 13
	mv	s10, a0	! block 13
	li	a0, 3	! block 13
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 13
	subi	sp, sp, 144	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 144	! block 13
	mv	a1, a0	! block 13
	li	a0, 5	! block 13
	subi	sp, sp, 144	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 144	! block 13
	mv	s2, a0	! block 13
	li	a0, 3	! block 13
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 13
	subi	sp, sp, 144	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 144	! block 13
	sw	a0, 4(s2)	! block 13
	li	a0, 3	! block 13
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 13
	subi	sp, sp, 144	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 144	! block 13
	sw	a0, 8(s2)	! block 13
	li	a0, 3	! block 13
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 13
	subi	sp, sp, 144	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 144	! block 13
	sw	a0, 12(s2)	! block 13
	li	a0, 3	! block 13
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 13
	subi	sp, sp, 144	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 144	! block 13
	sw	a0, 16(s2)	! block 13
	li	a0, 3	! block 13
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 13
	subi	sp, sp, 144	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 144	! block 13
	mv	a1, a0	! block 13
	li	a0, 5	! block 13
	subi	sp, sp, 144	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 144	! block 13
	mv	s1, a0	! block 13
	li	a0, 3	! block 13
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 13
	subi	sp, sp, 144	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 144	! block 13
	sw	a0, 4(s1)	! block 13
	li	a0, 3	! block 13
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 13
	subi	sp, sp, 144	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 144	! block 13
	sw	a0, 8(s1)	! block 13
	li	a0, 3	! block 13
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 13
	subi	sp, sp, 144	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 144	! block 13
	sw	a0, 12(s1)	! block 13
	li	a0, 3	! block 13
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 13
	subi	sp, sp, 144	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 144	! block 13
	sw	a0, 16(s1)	! block 13
	li	a0, 1	! block 13
	mv	a1, zero	! block 13
	subi	sp, sp, 144	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 144	! block 13
	mv	s9, a0	! block 13
	li	a0, 3	! block 13
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 13
	subi	sp, sp, 144	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 144	! block 13
	mv	a1, a0	! block 13
	li	a0, 5	! block 13
	subi	sp, sp, 144	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 144	! block 13
	mv	s0, a0	! block 13
	li	a0, 3	! block 13
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 13
	subi	sp, sp, 144	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 144	! block 13
	sw	a0, 4(s0)	! block 13
	li	a0, 3	! block 13
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 13
	subi	sp, sp, 144	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 144	! block 13
	sw	a0, 8(s0)	! block 13
	li	a0, 3	! block 13
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 13
	subi	sp, sp, 144	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 144	! block 13
	sw	a0, 12(s0)	! block 13
	li	a0, 3	! block 13
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 13
	subi	sp, sp, 144	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 144	! block 13
	sw	a0, 16(s0)	! block 13
	mv	t0, hp	! block 13
	addi	hp, hp, 32	! block 13
	sw	s0, 28(t0)	! block 13
	sw	s9, 24(t0)	! block 13
	sw	s1, 20(t0)	! block 13
	sw	s2, 16(t0)	! block 13
	sw	s10, 12(t0)	! block 13
	sw	s7, 8(t0)	! block 13
	sw	s3, 4(t0)	! block 13
	sw	s8, 0(t0)	! block 13
	slli	t1, s5, 2	! block 13
	add	t1, s4, t1	! block 13
	sw	t0, 0(t1)	! block 13
	subi	t0, s5, 1	! block 13
	mv	t1, s4	! block 13
	mv	s4, t1	! block 13
	mv	s5, t0	! block 13
	beq zero, zero, 	loop.16828
	jal	zero, bge_cont.20928	
bge_else.20927:
	mv	s8, s4	! block 14
bge_cont.20928:
	lw	a6, -80(sp)	! block 16
	subi	sp, sp, 144	! block 16
	sw	ra, 0(sp)	! block 16
	lw	tmp, 0(a6)	! block 16
	jalr	ra, tmp, 0	! block 16
	lw	ra, 0(sp)	! block 16
	addi	sp, sp, 144	! block 16
	lw	a6, -88(sp)	! block 16
	subi	sp, sp, 144	! block 16
	sw	ra, 0(sp)	! block 16
	lw	tmp, 0(a6)	! block 16
	jalr	ra, tmp, 0	! block 16
	lw	ra, 0(sp)	! block 16
	addi	sp, sp, 144	! block 16
	li	s0, 0	! block 16
loop.16915:
	li	t0, 60	! block 17
	blt	s0, t0, bge_else.20929	
	jal	zero, bge_cont.20930	
bge_else.20929:
	lw	a6, -84(sp)	! block 19
	mv	a0, s0	! block 19
	subi	sp, sp, 144	! block 19
	sw	ra, 0(sp)	! block 19
	lw	tmp, 0(a6)	! block 19
	jalr	ra, tmp, 0	! block 19
	lw	ra, 0(sp)	! block 19
	addi	sp, sp, 144	! block 19
	bne	a0, zero, beq_else.20931	
	sw	s0, 0(s6)	! block 20
	jal	zero, beq_cont.20932	
beq_else.20931:
	addi	s0, s0, 1	! block 21
	beq zero, zero, 	loop.16915
beq_cont.20932:
bge_cont.20930:
	li	s0, 0	! block 24
loop.16919:
	read_int	s1	! block 25
	li	a1, -1	! block 25
	bne	s1, a1, beq_else.20933	
	li	a0, 1	! block 26
	subi	sp, sp, 144	! block 26
	sw	ra, 0(sp)	! block 26
	jal	ra, min_caml_create_array	! block 26
	lw	ra, 0(sp)	! block 26
	addi	sp, sp, 144	! block 26
	jal	zero, beq_cont.20934	
beq_else.20933:
	li	a0, 1	! block 27
	subi	sp, sp, 144	! block 27
	sw	ra, 0(sp)	! block 27
	jal	ra, read_net_item.2670	! block 27
	lw	ra, 0(sp)	! block 27
	addi	sp, sp, 144	! block 27
	sw	s1, 0(a0)	! block 27
beq_cont.20934:
	lw	t0, 0(a0)	! block 28
	li	t1, -1	! block 28
	bne	t0, t1, beq_else.20935	
	jal	zero, beq_cont.20936	
beq_else.20935:
	slli	t1, s0, 2	! block 30
	lw	t0, -128(sp)	! block 30
	add	t0, t0, t1	! block 30
	sw	a0, 0(t0)	! block 30
	addi	s0, s0, 1	! block 30
	beq zero, zero, 	loop.16919
beq_cont.20936:
	mv	a0, zero	! block 32
	subi	sp, sp, 144	! block 32
	sw	ra, 0(sp)	! block 32
	jal	ra, read_or_network.2672	! block 32
	lw	ra, 0(sp)	! block 32
	addi	sp, sp, 144	! block 32
	lw	t0, -96(sp)	! block 32
	sw	a0, 0(t0)	! block 32
	li	t0, 80	! block 32
	print_char	t0	! block 32
	lw	t0, -48(sp)	! block 32
	addi	t0, t0, 48	! block 32
	print_char	t0	! block 32
	li	t0, 10	! block 32
	print_char	t0	! block 32
	lw	t0, -112(sp)	! block 32
	lw	t1, 0(t0)	! block 32
	li	t2, 0	! block 32
	li	t0, 0	! block 32
loop.16930:
	li	t3, 100	! block 33
	blt	t1, t3, bge_else.20937	
	addi	t2, t2, 1	! block 34
	subi	t1, t1, 100	! block 34
	li	t0, 1	! block 34
	beq zero, zero, 	loop.16930
	jal	zero, bge_cont.20938	
bge_else.20937:
	blt	zero, t2, bge_else.20939	
	jal	zero, bge_cont.20940	
bge_else.20939:
	addi	t2, t2, 48	! block 37
	print_char	t2	! block 37
bge_cont.20940:
	li	t2, 0	! block 38
loop.16931:
	li	t3, 10	! block 39
	blt	t1, t3, bge_else.20941	
	addi	t2, t2, 1	! block 40
	subi	t1, t1, 10	! block 40
	beq zero, zero, 	loop.16931
	jal	zero, bge_cont.20942	
bge_else.20941:
	bne	t0, zero, beq_else.20943	
	blt	zero, t2, bge_else.20945	
	jal	zero, bge_cont.20946	
bge_else.20945:
	addi	t0, t2, 48	! block 45
	print_char	t0	! block 45
bge_cont.20946:
	jal	zero, beq_cont.20944	
beq_else.20943:
	addi	t0, t2, 48	! block 43
	print_char	t0	! block 43
beq_cont.20944:
	addi	t0, t1, 48	! block 47
	print_char	t0	! block 47
bge_cont.20942:
bge_cont.20938:
	li	t0, 32	! block 51
	print_char	t0	! block 51
	lw	t0, -112(sp)	! block 51
	lw	t1, 4(t0)	! block 51
	li	t2, 0	! block 51
	li	t0, 0	! block 51
loop.16939:
	li	t3, 100	! block 52
	blt	t1, t3, bge_else.20947	
	addi	t2, t2, 1	! block 53
	subi	t1, t1, 100	! block 53
	li	t0, 1	! block 53
	beq zero, zero, 	loop.16939
	jal	zero, bge_cont.20948	
bge_else.20947:
	blt	zero, t2, bge_else.20949	
	jal	zero, bge_cont.20950	
bge_else.20949:
	addi	t2, t2, 48	! block 56
	print_char	t2	! block 56
bge_cont.20950:
	li	t2, 0	! block 57
loop.16940:
	li	t3, 10	! block 58
	blt	t1, t3, bge_else.20951	
	addi	t2, t2, 1	! block 59
	subi	t1, t1, 10	! block 59
	beq zero, zero, 	loop.16940
	jal	zero, bge_cont.20952	
bge_else.20951:
	bne	t0, zero, beq_else.20953	
	blt	zero, t2, bge_else.20955	
	jal	zero, bge_cont.20956	
bge_else.20955:
	addi	t0, t2, 48	! block 64
	print_char	t0	! block 64
bge_cont.20956:
	jal	zero, beq_cont.20954	
beq_else.20953:
	addi	t0, t2, 48	! block 62
	print_char	t0	! block 62
beq_cont.20954:
	addi	t0, t1, 48	! block 66
	print_char	t0	! block 66
bge_cont.20952:
bge_cont.20948:
	li	t0, 32	! block 70
	print_char	t0	! block 70
	li	t2, 0	! block 70
	li	t1, 255	! block 70
	li	t0, 0	! block 70
loop.16947:
	li	t3, 100	! block 71
	blt	t1, t3, bge_else.20957	
	addi	t2, t2, 1	! block 72
	subi	t1, t1, 100	! block 72
	li	t0, 1	! block 72
	beq zero, zero, 	loop.16947
	jal	zero, bge_cont.20958	
bge_else.20957:
	blt	zero, t2, bge_else.20959	
	jal	zero, bge_cont.20960	
bge_else.20959:
	addi	t2, t2, 48	! block 75
	print_char	t2	! block 75
bge_cont.20960:
	li	t2, 0	! block 76
loop.16948:
	li	t3, 10	! block 77
	blt	t1, t3, bge_else.20961	
	addi	t2, t2, 1	! block 78
	subi	t1, t1, 10	! block 78
	beq zero, zero, 	loop.16948
	jal	zero, bge_cont.20962	
bge_else.20961:
	bne	t0, zero, beq_else.20963	
	blt	zero, t2, bge_else.20965	
	jal	zero, bge_cont.20966	
bge_else.20965:
	addi	t0, t2, 48	! block 83
	print_char	t0	! block 83
bge_cont.20966:
	jal	zero, beq_cont.20964	
beq_else.20963:
	addi	t0, t2, 48	! block 81
	print_char	t0	! block 81
beq_cont.20964:
	addi	t0, t1, 48	! block 85
	print_char	t0	! block 85
bge_cont.20962:
bge_cont.20958:
	li	t0, 10	! block 89
	print_char	t0	! block 89
	li	s1, 4	! block 89
loop.16955:
	blt	s1, zero, bge_else.20967	
	li	s0, 120	! block 91
	li	a0, 3	! block 91
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 91
	subi	sp, sp, 144	! block 91
	sw	ra, 0(sp)	! block 91
	jal	ra, min_caml_create_float_array	! block 91
	lw	ra, 0(sp)	! block 91
	addi	sp, sp, 144	! block 91
	mv	s2, a0	! block 91
	lw	a0, 0(s6)	! block 91
	mv	a1, s2	! block 91
	subi	sp, sp, 144	! block 91
	sw	ra, 0(sp)	! block 91
	jal	ra, min_caml_create_array	! block 91
	lw	ra, 0(sp)	! block 91
	addi	sp, sp, 144	! block 91
	mv	a1, hp	! block 91
	addi	hp, hp, 8	! block 91
	sw	a0, 4(a1)	! block 91
	sw	s2, 0(a1)	! block 91
	mv	a0, s0	! block 91
	subi	sp, sp, 144	! block 91
	sw	ra, 0(sp)	! block 91
	jal	ra, min_caml_create_array	! block 91
	lw	ra, 0(sp)	! block 91
	addi	sp, sp, 144	! block 91
	slli	t1, s1, 2	! block 91
	lw	t0, -120(sp)	! block 91
	add	t0, t0, t1	! block 91
	sw	a0, 0(t0)	! block 91
	slli	t1, s1, 2	! block 91
	lw	t0, -120(sp)	! block 91
	add	t0, t0, t1	! block 91
	lw	s3, 0(t0)	! block 91
	li	s2, 118	! block 91
loop.16968:
	blt	s2, zero, bge_else.20969	
	li	a0, 3	! block 94
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 94
	subi	sp, sp, 144	! block 94
	sw	ra, 0(sp)	! block 94
	jal	ra, min_caml_create_float_array	! block 94
	lw	ra, 0(sp)	! block 94
	addi	sp, sp, 144	! block 94
	mv	s0, a0	! block 94
	lw	a0, 0(s6)	! block 94
	mv	a1, s0	! block 94
	subi	sp, sp, 144	! block 94
	sw	ra, 0(sp)	! block 94
	jal	ra, min_caml_create_array	! block 94
	lw	ra, 0(sp)	! block 94
	addi	sp, sp, 144	! block 94
	mv	t0, hp	! block 94
	addi	hp, hp, 8	! block 94
	sw	a0, 4(t0)	! block 94
	sw	s0, 0(t0)	! block 94
	slli	t1, s2, 2	! block 94
	add	t1, s3, t1	! block 94
	sw	t0, 0(t1)	! block 94
	subi	s2, s2, 1	! block 94
	beq zero, zero, 	loop.16968
	jal	zero, bge_cont.20970	
bge_else.20969:
bge_cont.20970:
	subi	s1, s1, 1	! block 97
	beq zero, zero, 	loop.16955
	jal	zero, bge_cont.20968	
bge_else.20967:
bge_cont.20968:
	li	a0, 9	! block 99
	lw	a6, -124(sp)	! block 99
	mv	a1, zero	! block 99
	mv	a2, zero	! block 99
	subi	sp, sp, 144	! block 99
	sw	ra, 0(sp)	! block 99
	lw	tmp, 0(a6)	! block 99
	jalr	ra, tmp, 0	! block 99
	lw	ra, 0(sp)	! block 99
	addi	sp, sp, 144	! block 99
	li	s1, 4	! block 99
loop.16984:
	blt	s1, zero, bge_else.20971	
	slli	t1, s1, 2	! block 101
	lw	t0, -120(sp)	! block 101
	add	t0, t0, t1	! block 101
	lw	t0, 0(t0)	! block 101
	mv	s5, t0	! block 101
	li	s2, 119	! block 101
loop.16986:
	blt	s2, zero, bge_else.20973	
	slli	t0, s2, 2	! block 104
	add	t0, s5, t0	! block 104
	lw	t0, 0(t0)	! block 104
	lw	t1, 0(s6)	! block 104
	li	s7, 1	! block 104
	subi	t1, t1, 1	! block 104
	mv	s0, t0	! block 104
	mv	s3, t1	! block 104
loop.16989:
	blt	s3, zero, bge_else.20975	
	slli	t1, s3, 2	! block 107
	lw	t0, -100(sp)	! block 107
	add	t0, t0, t1	! block 107
	lw	a1, 0(t0)	! block 107
	lw	s4, 4(s0)	! block 107
	lw	a0, 0(s0)	! block 107
	lw	t1, 4(a1)	! block 107
	bne	t1, s7, beq_else.20977	
	subi	sp, sp, 144	! block 109
	sw	ra, 0(sp)	! block 109
	jal	ra, setup_rect_table.2762	! block 109
	lw	ra, 0(sp)	! block 109
	addi	sp, sp, 144	! block 109
	slli	t0, s3, 2	! block 109
	add	t0, s4, t0	! block 109
	sw	a0, 0(t0)	! block 109
	jal	zero, beq_cont.20978	
beq_else.20977:
	li	t0, 2	! block 110
	bne	t1, t0, beq_else.20979	
	subi	sp, sp, 144	! block 111
	sw	ra, 0(sp)	! block 111
	jal	ra, setup_surface_table.2765	! block 111
	lw	ra, 0(sp)	! block 111
	addi	sp, sp, 144	! block 111
	slli	t0, s3, 2	! block 111
	add	t0, s4, t0	! block 111
	sw	a0, 0(t0)	! block 111
	jal	zero, beq_cont.20980	
beq_else.20979:
	subi	sp, sp, 144	! block 112
	sw	ra, 0(sp)	! block 112
	jal	ra, setup_second_table.2768	! block 112
	lw	ra, 0(sp)	! block 112
	addi	sp, sp, 144	! block 112
	slli	t0, s3, 2	! block 112
	add	t0, s4, t0	! block 112
	sw	a0, 0(t0)	! block 112
beq_cont.20980:
beq_cont.20978:
	subi	t0, s3, 1	! block 114
	mv	t1, s0	! block 114
	mv	s0, t1	! block 114
	mv	s3, t0	! block 114
	beq zero, zero, 	loop.16989
	jal	zero, bge_cont.20976	
bge_else.20975:
bge_cont.20976:
	subi	t0, s2, 1	! block 116
	mv	t1, s5	! block 116
	mv	s5, t1	! block 116
	mv	s2, t0	! block 116
	beq zero, zero, 	loop.16986
	jal	zero, bge_cont.20974	
bge_else.20973:
bge_cont.20974:
	subi	t0, s1, 1	! block 118
	mv	s1, t0	! block 118
	beq zero, zero, 	loop.16984
	jal	zero, bge_cont.20972	
bge_else.20971:
bge_cont.20972:
	lw	t0, -108(sp)	! block 120
	flw	f0, 0(t0)	! block 120
	lw	t0, -52(sp)	! block 120
	fsw	f0, 0(t0)	! block 120
	lw	t0, -108(sp)	! block 120
	flw	f0, 4(t0)	! block 120
	lw	t0, -52(sp)	! block 120
	fsw	f0, 4(t0)	! block 120
	lw	t0, -108(sp)	! block 120
	flw	f0, 8(t0)	! block 120
	lw	t0, -52(sp)	! block 120
	fsw	f0, 8(t0)	! block 120
	lw	t0, 0(s6)	! block 120
	li	s0, 1	! block 120
	subi	s1, t0, 1	! block 120
	lw	s3, -104(sp)	! block 120
loop.17012:
	blt	s1, zero, bge_else.20981	
	slli	t1, s1, 2	! block 122
	lw	t0, -100(sp)	! block 122
	add	t0, t0, t1	! block 122
	lw	a1, 0(t0)	! block 122
	lw	s2, 4(s3)	! block 122
	lw	a0, 0(s3)	! block 122
	lw	t1, 4(a1)	! block 122
	bne	t1, s0, beq_else.20983	
	subi	sp, sp, 144	! block 124
	sw	ra, 0(sp)	! block 124
	jal	ra, setup_rect_table.2762	! block 124
	lw	ra, 0(sp)	! block 124
	addi	sp, sp, 144	! block 124
	slli	t0, s1, 2	! block 124
	add	t0, s2, t0	! block 124
	sw	a0, 0(t0)	! block 124
	jal	zero, beq_cont.20984	
beq_else.20983:
	li	t0, 2	! block 125
	bne	t1, t0, beq_else.20985	
	subi	sp, sp, 144	! block 126
	sw	ra, 0(sp)	! block 126
	jal	ra, setup_surface_table.2765	! block 126
	lw	ra, 0(sp)	! block 126
	addi	sp, sp, 144	! block 126
	slli	t0, s1, 2	! block 126
	add	t0, s2, t0	! block 126
	sw	a0, 0(t0)	! block 126
	jal	zero, beq_cont.20986	
beq_else.20985:
	subi	sp, sp, 144	! block 127
	sw	ra, 0(sp)	! block 127
	jal	ra, setup_second_table.2768	! block 127
	lw	ra, 0(sp)	! block 127
	addi	sp, sp, 144	! block 127
	slli	t0, s1, 2	! block 127
	add	t0, s2, t0	! block 127
	sw	a0, 0(t0)	! block 127
beq_cont.20986:
beq_cont.20984:
	subi	s1, s1, 1	! block 129
	beq zero, zero, 	loop.17012
	jal	zero, bge_cont.20982	
bge_else.20981:
bge_cont.20982:
	lw	t0, 0(s6)	! block 131
	subi	a0, t0, 1	! block 131
	blt	a0, zero, bge_else.20987	
	slli	t1, a0, 2	! block 132
	lw	t0, -100(sp)	! block 132
	add	t0, t0, t1	! block 132
	lw	a1, 0(t0)	! block 132
	lw	t1, 8(a1)	! block 132
	li	t0, 2	! block 132
	bne	t1, t0, beq_else.20989	
	lw	t0, 28(a1)	! block 134
	flw	f0, 0(t0)	! block 134
	la	tmp, l.14329	
	flw	f1, 0(tmp)	! block 134
	fless	t0, f0, f1	! block 134
	bne	t0, zero, beq_else.20991	
	jal	zero, beq_cont.20992	
beq_else.20991:
	lw	t1, 4(a1)	! block 137
	li	t0, 1	! block 137
	bne	t1, t0, beq_else.20993	
	lw	a6, -60(sp)	! block 138
	subi	sp, sp, 144	! block 138
	sw	ra, 0(sp)	! block 138
	lw	tmp, 0(a6)	! block 138
	jalr	ra, tmp, 0	! block 138
	lw	ra, 0(sp)	! block 138
	addi	sp, sp, 144	! block 138
	jal	zero, beq_cont.20994	
beq_else.20993:
	li	t0, 2	! block 139
	bne	t1, t0, beq_else.20995	
	lw	a6, -56(sp)	! block 140
	subi	sp, sp, 144	! block 140
	sw	ra, 0(sp)	! block 140
	lw	tmp, 0(a6)	! block 140
	jalr	ra, tmp, 0	! block 140
	lw	ra, 0(sp)	! block 140
	addi	sp, sp, 144	! block 140
	jal	zero, beq_cont.20996	
beq_else.20995:
beq_cont.20996:
beq_cont.20994:
beq_cont.20992:
	jal	zero, beq_cont.20990	
beq_else.20989:
beq_cont.20990:
	jal	zero, bge_cont.20988	
bge_else.20987:
bge_cont.20988:
	lw	t0, -76(sp)	! block 146
	flw	f0, 0(t0)	! block 146
	lw	t0, -116(sp)	! block 146
	lw	t0, 4(t0)	! block 146
	sub	t0, zero, t0	! block 146
	itof	f1, t0	! block 146
	fmul	f2, f0, f1	! block 146
	lw	t0, -68(sp)	! block 146
	flw	f0, 0(t0)	! block 146
	fmul	f0, f0, f2	! block 146
	lw	t0, -64(sp)	! block 146
	flw	f1, 0(t0)	! block 146
	fadd	f8, f0, f1	! block 146
	lw	t0, -68(sp)	! block 146
	flw	f0, 4(t0)	! block 146
	fmul	f0, f0, f2	! block 146
	lw	t0, -64(sp)	! block 146
	flw	f1, 4(t0)	! block 146
	fadd	f9, f0, f1	! block 146
	lw	t0, -68(sp)	! block 146
	flw	f0, 8(t0)	! block 146
	fmul	f0, f0, f2	! block 146
	lw	t0, -64(sp)	! block 146
	flw	f1, 8(t0)	! block 146
	fadd	f10, f0, f1	! block 146
	lw	t0, -112(sp)	! block 146
	lw	t0, 0(t0)	! block 146
	subi	a1, t0, 1	! block 146
	lw	a6, -92(sp)	! block 146
	lw	a0, -136(sp)	! block 146
	mv	a2, zero	! block 146
	subi	sp, sp, 144	! block 146
	sw	ra, 0(sp)	! block 146
	lw	tmp, 0(a6)	! block 146
	jalr	ra, tmp, 0	! block 146
	lw	ra, 0(sp)	! block 146
	addi	sp, sp, 144	! block 146
	li	s4, 0	! block 146
	lw	s3, -132(sp)	! block 146
	lw	s2, -136(sp)	! block 146
	mv	s0, s8	! block 146
	li	s5, 2	! block 146
	lw	s1, -48(sp)	! block 146
loop.17047:
	lw	t0, -112(sp)	! block 147
	lw	t0, 4(t0)	! block 147
	blt	s4, t0, bge_else.20997	
	lw	s0, -4(sp)	! block 148
	lw	s1, -8(sp)	! block 148
	lw	s2, -12(sp)	! block 148
	lw	s3, -16(sp)	! block 148
	lw	s4, -20(sp)	! block 148
	lw	s5, -24(sp)	! block 148
	lw	s6, -28(sp)	! block 148
	lw	s7, -32(sp)	! block 148
	lw	s8, -36(sp)	! block 148
	lw	s9, -40(sp)	! block 148
	lw	s10, -44(sp)	! block 148
	ret
bge_else.20997:
	subi	t0, t0, 1	! block 149
	blt	s4, t0, bge_else.20998	
	jal	zero, bge_cont.20999	
bge_else.20998:
	addi	t1, s4, 1	! block 151
	lw	t0, -76(sp)	! block 151
	flw	f0, 0(t0)	! block 151
	lw	t0, -116(sp)	! block 151
	lw	t0, 4(t0)	! block 151
	sub	t0, t1, t0	! block 151
	itof	f1, t0	! block 151
	fmul	f2, f0, f1	! block 151
	lw	t0, -68(sp)	! block 151
	flw	f0, 0(t0)	! block 151
	fmul	f0, f0, f2	! block 151
	lw	t0, -64(sp)	! block 151
	flw	f1, 0(t0)	! block 151
	fadd	f8, f0, f1	! block 151
	lw	t0, -68(sp)	! block 151
	flw	f0, 4(t0)	! block 151
	fmul	f0, f0, f2	! block 151
	lw	t0, -64(sp)	! block 151
	flw	f1, 4(t0)	! block 151
	fadd	f9, f0, f1	! block 151
	lw	t0, -68(sp)	! block 151
	flw	f0, 8(t0)	! block 151
	fmul	f0, f0, f2	! block 151
	lw	t0, -64(sp)	! block 151
	flw	f1, 8(t0)	! block 151
	fadd	f10, f0, f1	! block 151
	lw	t0, -112(sp)	! block 151
	lw	t0, 0(t0)	! block 151
	subi	a1, t0, 1	! block 151
	lw	a6, -92(sp)	! block 151
	mv	a0, s0	! block 151
	mv	a2, s5	! block 151
	subi	sp, sp, 144	! block 151
	sw	ra, 0(sp)	! block 151
	lw	tmp, 0(a6)	! block 151
	jalr	ra, tmp, 0	! block 151
	lw	ra, 0(sp)	! block 151
	addi	sp, sp, 144	! block 151
bge_cont.20999:
	lw	a6, -72(sp)	! block 152
	mv	a0, zero	! block 152
	mv	a1, s4	! block 152
	mv	a2, s3	! block 152
	mv	a3, s2	! block 152
	mv	a4, s0	! block 152
	mv	a5, s1	! block 152
	subi	sp, sp, 144	! block 152
	sw	ra, 0(sp)	! block 152
	lw	tmp, 0(a6)	! block 152
	jalr	ra, tmp, 0	! block 152
	lw	ra, 0(sp)	! block 152
	addi	sp, sp, 144	! block 152
	addi	s4, s4, 1	! block 152
	addi	s5, s5, 2	! block 152
	li	t0, 5	! block 152
	blt	s5, t0, bge_else.21000	
	subi	s5, s5, 5	! block 153
	jal	zero, bge_cont.21001	
bge_else.21000:
bge_cont.21001:
	mv	t0, s3	! block 155
	mv	s3, s2	! block 155
	mv	s2, s0	! block 155
	mv	s0, t0	! block 155
	beq zero, zero, 	loop.17047
_min_caml_start: # main entry point
	subi sp, sp, 4
	sw ra, 0(sp)
#	main program starts
	li	a0, 1	! block 1
	mv	a1, zero	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	mv	s2, a0	! block 1
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 1
	mv	a0, zero	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	li	t0, 60	! block 1
	mv	a1, hp	! block 1
	addi	hp, hp, 48	! block 1
	sw	a0, 40(a1)	! block 1
	sw	a0, 36(a1)	! block 1
	sw	a0, 32(a1)	! block 1
	sw	a0, 28(a1)	! block 1
	sw	zero, 24(a1)	! block 1
	sw	a0, 20(a1)	! block 1
	sw	a0, 16(a1)	! block 1
	sw	zero, 12(a1)	! block 1
	sw	zero, 8(a1)	! block 1
	sw	zero, 4(a1)	! block 1
	sw	zero, 0(a1)	! block 1
	mv	a0, t0	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	mv	s3, a0	! block 1
	li	a0, 3	! block 1
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	sw	a0, -4(sp)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	sw	a0, -8(sp)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	mv	s1, a0	! block 1
	li	a0, 1	! block 1
	la	tmp, l.15410	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	sw	a0, -12(sp)	! block 1
	li	s0, 50	! block 1
	li	a0, 1	! block 1
	li	a1, -1	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	mv	a1, a0	! block 1
	mv	a0, s0	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	sw	a0, -16(sp)	! block 1
	li	s0, 1	! block 1
	lw	t0, -16(sp)	! block 1
	lw	a1, 0(t0)	! block 1
	mv	a0, s0	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	mv	a1, a0	! block 1
	mv	a0, s0	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	mv	s7, a0	! block 1
	li	a0, 1	! block 1
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	mv	s5, a0	! block 1
	li	a0, 1	! block 1
	mv	a1, zero	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	mv	s8, a0	! block 1
	li	a0, 1	! block 1
	la	tmp, l.15295	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	mv	s6, a0	! block 1
	li	a0, 3	! block 1
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	mv	s0, a0	! block 1
	li	a0, 1	! block 1
	mv	a1, zero	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	mv	s9, a0	! block 1
	li	a0, 3	! block 1
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	sw	a0, -20(sp)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	sw	a0, -24(sp)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	mv	s10, a0	! block 1
	li	a0, 3	! block 1
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	mv	s4, a0	! block 1
	li	a0, 2	! block 1
	mv	a1, zero	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	sw	a0, -28(sp)	! block 1
	li	a0, 2	! block 1
	mv	a1, zero	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	sw	a0, -32(sp)	! block 1
	li	a0, 1	! block 1
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	sw	a0, -36(sp)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	sw	a0, -40(sp)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	sw	a0, -44(sp)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	sw	a0, -48(sp)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 56	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 56	! block 1
	sw	a0, -52(sp)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 56	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 56	! block 1
	sw	a0, -56(sp)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 64	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 64	! block 1
	sw	a0, -60(sp)	! block 1
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 1
	mv	a0, zero	! block 1
	subi	sp, sp, 64	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 64	! block 1
	sw	a0, -64(sp)	! block 1
	mv	a0, zero	! block 1
	lw	a1, -64(sp)	! block 1
	subi	sp, sp, 72	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 72	! block 1
	mv	a1, hp	! block 1
	addi	hp, hp, 8	! block 1
	sw	a0, 4(a1)	! block 1
	lw	t0, -64(sp)	! block 1
	sw	t0, 0(a1)	! block 1
	mv	a0, zero	! block 1
	subi	sp, sp, 72	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 72	! block 1
	mv	a1, a0	! block 1
	li	a0, 5	! block 1
	subi	sp, sp, 72	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 72	! block 1
	sw	a0, -68(sp)	! block 1
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 1
	mv	a0, zero	! block 1
	subi	sp, sp, 72	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 72	! block 1
	sw	a0, -72(sp)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 80	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 80	! block 1
	sw	a0, -76(sp)	! block 1
	li	a0, 60	! block 1
	lw	a1, -72(sp)	! block 1
	subi	sp, sp, 80	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 80	! block 1
	sw	a0, -80(sp)	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 8	! block 1
	lw	t1, -80(sp)	! block 1
	sw	t1, 4(t0)	! block 1
	lw	t1, -76(sp)	! block 1
	sw	t1, 0(t0)	! block 1
	sw	t0, -84(sp)	! block 1
	la	tmp, l.14369	
	flw	f8, 0(tmp)	! block 1
	mv	a0, zero	! block 1
	subi	sp, sp, 88	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 88	! block 1
	sw	a0, -88(sp)	! block 1
	mv	a0, zero	! block 1
	lw	a1, -88(sp)	! block 1
	subi	sp, sp, 96	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 96	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 8	! block 1
	sw	a0, 4(t0)	! block 1
	lw	t1, -88(sp)	! block 1
	sw	t1, 0(t0)	! block 1
	li	a0, 180	! block 1
	la	tmp, l.14369	
	flw	f0, 0(tmp)	! block 1
	mv	a1, hp	! block 1
	addi	hp, hp, 16	! block 1
	fsw	f0, 8(a1)	! block 1
	sw	t0, 4(a1)	! block 1
	sw	zero, 0(a1)	! block 1
	subi	sp, sp, 96	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 96	! block 1
	sw	a0, -92(sp)	! block 1
	li	a0, 1	! block 1
	mv	a1, zero	! block 1
	subi	sp, sp, 96	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 96	! block 1
	mv	a5, a0	! block 1
	la	tmp, l.17182	
	flw	f0, 0(tmp)	! block 1
	mv	t3, hp	! block 1
	addi	hp, hp, 32	! block 1
	la	t0, read_screen_settings.2657	
	sw	t0, 0(t3)	! block 1
	lw	t0, -8(sp)	! block 1
	sw	t0, 28(t3)	! block 1
	lw	t0, -56(sp)	! block 1
	sw	t0, 24(t3)	! block 1
	lw	t0, -52(sp)	! block 1
	sw	t0, 20(t3)	! block 1
	lw	t0, -48(sp)	! block 1
	sw	t0, 16(t3)	! block 1
	lw	t0, -4(sp)	! block 1
	sw	t0, 12(t3)	! block 1
	fsw	f0, 8(t3)	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 24	! block 1
	la	t0, read_light.2659	
	sw	t0, 0(t1)	! block 1
	fsw	f0, 16(t1)	! block 1
	sw	s1, 8(t1)	! block 1
	lw	t0, -12(sp)	! block 1
	sw	t0, 4(t1)	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t2, rotate_quadratic_matrix.2661	
	sw	t2, 0(t0)	! block 1
	fsw	f0, 8(t0)	! block 1
	mv	t2, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t4, read_nth_object.2664	
	sw	t4, 0(t2)	! block 1
	sw	t0, 8(t2)	! block 1
	sw	s3, 4(t2)	! block 1
	mv	t7, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t0, solver_rect_surface.2678	
	sw	t0, 0(t7)	! block 1
	sw	s5, 4(t7)	! block 1
	mv	a2, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t0, solver_surface.2693	
	sw	t0, 0(a2)	! block 1
	sw	s5, 4(a2)	! block 1
	mv	a0, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t0, solver_second.2712	
	sw	t0, 0(a0)	! block 1
	sw	s5, 4(a0)	! block 1
	mv	t6, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t0, solver_rect_fast.2722	
	sw	t0, 0(t6)	! block 1
	sw	s5, 4(t6)	! block 1
	mv	a3, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t0, solver_second_fast.2735	
	sw	t0, 0(a3)	! block 1
	sw	s5, 4(a3)	! block 1
	mv	a1, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t0, solver_second_fast2.2752	
	sw	t0, 0(a1)	! block 1
	sw	s5, 4(a1)	! block 1
	mv	t4, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t0, setup_startp_constants.2776	
	sw	t0, 0(t4)	! block 1
	sw	s3, 4(t4)	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 40	! block 1
	la	t5, shadow_check_and_group.2807	
	sw	t5, 0(t0)	! block 1
	lw	t5, -76(sp)	! block 1
	sw	t5, 32(t0)	! block 1
	sw	a3, 28(t0)	! block 1
	sw	t6, 24(t0)	! block 1
	sw	s5, 20(t0)	! block 1
	sw	s3, 16(t0)	! block 1
	sw	s1, 12(t0)	! block 1
	sw	s0, 8(t0)	! block 1
	lw	t5, -80(sp)	! block 1
	sw	t5, 4(t0)	! block 1
	mv	t5, hp	! block 1
	addi	hp, hp, 40	! block 1
	la	a4, shadow_check_one_or_matrix.2813	
	sw	a4, 0(t5)	! block 1
	lw	a4, -76(sp)	! block 1
	sw	a4, 36(t5)	! block 1
	sw	a3, 32(t5)	! block 1
	sw	t6, 28(t5)	! block 1
	sw	s5, 24(t5)	! block 1
	sw	t0, 20(t5)	! block 1
	sw	s3, 16(t5)	! block 1
	sw	s0, 12(t5)	! block 1
	lw	t0, -80(sp)	! block 1
	sw	t0, 8(t5)	! block 1
	lw	t0, -16(sp)	! block 1
	sw	t0, 4(t5)	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 48	! block 1
	la	a3, solve_each_element.2816	
	sw	a3, 0(t0)	! block 1
	sw	s6, 40(t0)	! block 1
	lw	a3, -40(sp)	! block 1
	sw	a3, 36(t0)	! block 1
	sw	a2, 32(t0)	! block 1
	sw	a0, 28(t0)	! block 1
	sw	t7, 24(t0)	! block 1
	sw	s5, 20(t0)	! block 1
	sw	s3, 16(t0)	! block 1
	sw	s8, 12(t0)	! block 1
	sw	s0, 8(t0)	! block 1
	sw	s9, 4(t0)	! block 1
	mv	a3, hp	! block 1
	addi	hp, hp, 40	! block 1
	la	a4, trace_or_matrix.2824	
	sw	a4, 0(a3)	! block 1
	sw	s6, 36(a3)	! block 1
	lw	a4, -40(sp)	! block 1
	sw	a4, 32(a3)	! block 1
	sw	a2, 28(a3)	! block 1
	sw	a0, 24(a3)	! block 1
	sw	t7, 20(a3)	! block 1
	sw	s5, 16(a3)	! block 1
	sw	t0, 12(a3)	! block 1
	sw	s3, 8(a3)	! block 1
	lw	t0, -16(sp)	! block 1
	sw	t0, 4(a3)	! block 1
	mv	t7, hp	! block 1
	addi	hp, hp, 40	! block 1
	la	t0, solve_each_element_fast.2830	
	sw	t0, 0(t7)	! block 1
	sw	s6, 36(t7)	! block 1
	lw	t0, -44(sp)	! block 1
	sw	t0, 32(t7)	! block 1
	sw	a1, 28(t7)	! block 1
	sw	t6, 24(t7)	! block 1
	sw	s5, 20(t7)	! block 1
	sw	s3, 16(t7)	! block 1
	sw	s8, 12(t7)	! block 1
	sw	s0, 8(t7)	! block 1
	sw	s9, 4(t7)	! block 1
	mv	a0, hp	! block 1
	addi	hp, hp, 32	! block 1
	la	t0, trace_or_matrix_fast.2838	
	sw	t0, 0(a0)	! block 1
	sw	s6, 28(a0)	! block 1
	sw	a1, 24(a0)	! block 1
	sw	t6, 20(a0)	! block 1
	sw	s5, 16(a0)	! block 1
	sw	t7, 12(a0)	! block 1
	sw	s3, 8(a0)	! block 1
	lw	t0, -16(sp)	! block 1
	sw	t0, 4(a0)	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 40	! block 1
	la	a2, judge_intersection_fast.2842	
	sw	a2, 0(t0)	! block 1
	sw	s6, 32(t0)	! block 1
	sw	a1, 28(t0)	! block 1
	sw	t6, 24(t0)	! block 1
	sw	s5, 20(t0)	! block 1
	sw	t7, 16(t0)	! block 1
	sw	s7, 12(t0)	! block 1
	sw	s3, 8(t0)	! block 1
	lw	t6, -16(sp)	! block 1
	sw	t6, 4(t0)	! block 1
	mv	t6, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t7, get_nvector_second.2848	
	sw	t7, 0(t6)	! block 1
	lw	t7, -20(sp)	! block 1
	sw	t7, 8(t6)	! block 1
	sw	s0, 4(t6)	! block 1
	mv	a2, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t7, utexture.2853	
	sw	t7, 0(a2)	! block 1
	lw	t7, -24(sp)	! block 1
	sw	t7, 12(a2)	! block 1
	fsw	f0, 8(a2)	! block 1
	mv	a1, hp	! block 1
	addi	hp, hp, 48	! block 1
	la	t7, trace_reflections.2860	
	sw	t7, 0(a1)	! block 1
	sw	a0, 40(a1)	! block 1
	sw	s6, 36(a1)	! block 1
	lw	t7, -24(sp)	! block 1
	sw	t7, 32(a1)	! block 1
	sw	t5, 28(a1)	! block 1
	sw	s4, 24(a1)	! block 1
	lw	t7, -92(sp)	! block 1
	sw	t7, 20(a1)	! block 1
	sw	s7, 16(a1)	! block 1
	lw	t7, -20(sp)	! block 1
	sw	t7, 12(a1)	! block 1
	sw	s8, 8(a1)	! block 1
	sw	s9, 4(a1)	! block 1
	mv	t7, hp	! block 1
	addi	hp, hp, 88	! block 1
	la	a4, trace_ray.2865	
	sw	a4, 0(t7)	! block 1
	sw	a2, 84(t7)	! block 1
	sw	a1, 80(t7)	! block 1
	sw	a3, 76(t7)	! block 1
	sw	s6, 72(t7)	! block 1
	lw	a1, -24(sp)	! block 1
	sw	a1, 68(t7)	! block 1
	lw	a1, -44(sp)	! block 1
	sw	a1, 64(t7)	! block 1
	lw	a1, -40(sp)	! block 1
	sw	a1, 60(t7)	! block 1
	sw	t5, 56(t7)	! block 1
	sw	t4, 52(t7)	! block 1
	sw	s4, 48(t7)	! block 1
	sw	s7, 44(t7)	! block 1
	sw	s3, 40(t7)	! block 1
	lw	a1, -20(sp)	! block 1
	sw	a1, 36(t7)	! block 1
	sw	a5, 32(t7)	! block 1
	sw	s2, 28(t7)	! block 1
	sw	s1, 24(t7)	! block 1
	sw	s8, 20(t7)	! block 1
	sw	s0, 16(t7)	! block 1
	sw	s9, 12(t7)	! block 1
	sw	t6, 8(t7)	! block 1
	lw	a1, -12(sp)	! block 1
	sw	a1, 4(t7)	! block 1
	mv	a3, hp	! block 1
	addi	hp, hp, 64	! block 1
	la	a1, trace_diffuse_ray.2871	
	sw	a1, 0(a3)	! block 1
	sw	a2, 56(a3)	! block 1
	sw	a0, 52(a3)	! block 1
	sw	s6, 48(a3)	! block 1
	lw	a0, -24(sp)	! block 1
	sw	a0, 44(a3)	! block 1
	sw	t5, 40(a3)	! block 1
	sw	s7, 36(a3)	! block 1
	sw	s3, 32(a3)	! block 1
	lw	a0, -20(sp)	! block 1
	sw	a0, 28(a3)	! block 1
	sw	s1, 24(a3)	! block 1
	sw	s8, 20(a3)	! block 1
	sw	s0, 16(a3)	! block 1
	sw	s9, 12(a3)	! block 1
	sw	t6, 8(a3)	! block 1
	sw	s10, 4(a3)	! block 1
	mv	a0, hp	! block 1
	addi	hp, hp, 56	! block 1
	la	a1, iter_trace_diffuse_rays.2874	
	sw	a1, 0(a0)	! block 1
	sw	a2, 52(a0)	! block 1
	lw	a1, -24(sp)	! block 1
	sw	a1, 48(a0)	! block 1
	sw	t5, 44(a0)	! block 1
	sw	s7, 40(a0)	! block 1
	sw	s3, 36(a0)	! block 1
	lw	t5, -20(sp)	! block 1
	sw	t5, 32(a0)	! block 1
	sw	s1, 28(a0)	! block 1
	sw	t0, 24(a0)	! block 1
	sw	s8, 20(a0)	! block 1
	sw	s0, 16(a0)	! block 1
	sw	s9, 12(a0)	! block 1
	sw	t6, 8(a0)	! block 1
	sw	s10, 4(a0)	! block 1
	mv	t6, hp	! block 1
	addi	hp, hp, 24	! block 1
	la	t0, trace_diffuse_ray_80percent.2883	
	sw	t0, 0(t6)	! block 1
	lw	t0, -44(sp)	! block 1
	sw	t0, 20(t6)	! block 1
	sw	t4, 16(t6)	! block 1
	sw	s2, 12(t6)	! block 1
	sw	a0, 8(t6)	! block 1
	lw	t0, -68(sp)	! block 1
	sw	t0, 4(t6)	! block 1
	mv	t5, hp	! block 1
	addi	hp, hp, 32	! block 1
	la	t0, calc_diffuse_using_1point.2887	
	sw	t0, 0(t5)	! block 1
	sw	a3, 28(t5)	! block 1
	lw	t0, -44(sp)	! block 1
	sw	t0, 24(t5)	! block 1
	sw	t4, 20(t5)	! block 1
	sw	s4, 16(t5)	! block 1
	sw	s2, 12(t5)	! block 1
	lw	t0, -68(sp)	! block 1
	sw	t0, 8(t5)	! block 1
	sw	s10, 4(t5)	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	a0, calc_diffuse_using_5points.2890	
	sw	a0, 0(t0)	! block 1
	sw	s4, 8(t0)	! block 1
	sw	s10, 4(t0)	! block 1
	mv	a0, hp	! block 1
	addi	hp, hp, 64	! block 1
	la	a1, pretrace_pixels.2930	
	sw	a1, 0(a0)	! block 1
	lw	a1, -8(sp)	! block 1
	sw	a1, 56(a0)	! block 1
	sw	t7, 52(a0)	! block 1
	sw	a3, 48(a0)	! block 1
	lw	t7, -44(sp)	! block 1
	sw	t7, 44(a0)	! block 1
	lw	t7, -40(sp)	! block 1
	sw	t7, 40(a0)	! block 1
	sw	t4, 36(a0)	! block 1
	lw	t4, -48(sp)	! block 1
	sw	t4, 32(a0)	! block 1
	lw	t4, -36(sp)	! block 1
	sw	t4, 28(a0)	! block 1
	sw	s4, 24(a0)	! block 1
	lw	t4, -60(sp)	! block 1
	sw	t4, 20(a0)	! block 1
	sw	s2, 16(a0)	! block 1
	lw	t4, -32(sp)	! block 1
	sw	t4, 12(a0)	! block 1
	lw	t4, -68(sp)	! block 1
	sw	t4, 8(a0)	! block 1
	sw	s10, 4(a0)	! block 1
	mv	t7, hp	! block 1
	addi	hp, hp, 32	! block 1
	la	t4, scan_pixel.2941	
	sw	t4, 0(t7)	! block 1
	sw	t6, 24(t7)	! block 1
	sw	s4, 20(t7)	! block 1
	lw	t4, -28(sp)	! block 1
	sw	t4, 16(t7)	! block 1
	sw	s10, 12(t7)	! block 1
	sw	t0, 8(t7)	! block 1
	sw	t5, 4(t7)	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t4, calc_dirvec.2969	
	sw	t4, 0(t0)	! block 1
	fsw	f0, 8(t0)	! block 1
	lw	t4, -68(sp)	! block 1
	sw	t4, 4(t0)	! block 1
	mv	t6, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t4, calc_dirvec_rows.2982	
	sw	t4, 0(t6)	! block 1
	sw	t0, 4(t6)	! block 1
	mv	t5, hp	! block 1
	addi	hp, hp, 24	! block 1
	la	t0, setup_rect_reflection.3007	
	sw	t0, 0(t5)	! block 1
	lw	t0, -92(sp)	! block 1
	sw	t0, 20(t5)	! block 1
	sw	s3, 16(t5)	! block 1
	sw	a5, 12(t5)	! block 1
	sw	s2, 8(t5)	! block 1
	sw	s1, 4(t5)	! block 1
	mv	t4, hp	! block 1
	addi	hp, hp, 24	! block 1
	la	t0, setup_surface_reflection.3010	
	sw	t0, 0(t4)	! block 1
	lw	t0, -92(sp)	! block 1
	sw	t0, 20(t4)	! block 1
	sw	s3, 16(t4)	! block 1
	sw	a5, 12(t4)	! block 1
	sw	s2, 8(t4)	! block 1
	sw	s1, 4(t4)	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 88	! block 1
	la	a1, rt.3015	
	sw	a1, 0(t0)	! block 1
	lw	a1, -76(sp)	! block 1
	sw	a1, 84(t0)	! block 1
	sw	t4, 80(t0)	! block 1
	sw	t5, 76(t0)	! block 1
	lw	t4, -56(sp)	! block 1
	sw	t4, 72(t0)	! block 1
	lw	t4, -52(sp)	! block 1
	sw	t4, 68(t0)	! block 1
	sw	t7, 64(t0)	! block 1
	lw	t4, -36(sp)	! block 1
	sw	t4, 60(t0)	! block 1
	sw	t3, 56(t0)	! block 1
	sw	t2, 52(t0)	! block 1
	sw	t1, 48(t0)	! block 1
	sw	a0, 44(t0)	! block 1
	sw	s7, 40(t0)	! block 1
	sw	s3, 36(t0)	! block 1
	sw	s2, 32(t0)	! block 1
	lw	t1, -84(sp)	! block 1
	sw	t1, 28(t0)	! block 1
	sw	s1, 24(t0)	! block 1
	lw	t1, -28(sp)	! block 1
	sw	t1, 20(t0)	! block 1
	lw	t1, -32(sp)	! block 1
	sw	t1, 16(t0)	! block 1
	lw	t1, -68(sp)	! block 1
	sw	t1, 12(t0)	! block 1
	sw	t6, 8(t0)	! block 1
	lw	t1, -16(sp)	! block 1
	sw	t1, 4(t0)	! block 1
	li	a0, 32	! block 1
	li	a2, 3	! block 1
	mv	a6, t0	! block 1
	mv	a1, a0	! block 1
	subi	sp, sp, 96	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(a6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 96	! block 1
#	main program ends
	lw ra, 0(sp)
	addi sp, sp, 4
	ret
