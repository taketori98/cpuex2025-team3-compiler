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
l.21549:	 # 3.141593
	.word	1078530011
	.align 2
l.20967:	 # 128.000000
	.word	1124073472
	.align 2
l.20799:	 # 0.900000
	.word	1063675494
	.align 2
l.20798:	 # 0.200000
	.word	1045220557
	.align 2
l.19996:	 # 150.000000
	.word	1125515264
	.align 2
l.19926:	 # -150.000000
	.word	-1021968384
	.align 2
l.19808:	 # 0.100000
	.word	1036831949
	.align 2
l.19640:	 # -2.000000
	.word	-1073741824
	.align 2
l.19626:	 # 0.003906
	.word	998244352
	.align 2
l.19581:	 # 100000000.000000
	.word	1287568416
	.align 2
l.19574:	 # 1000000000.000000
	.word	1315859240
	.align 2
l.19569:	 # 20.000000
	.word	1101004800
	.align 2
l.19568:	 # 0.050000
	.word	1028443341
	.align 2
l.19519:	 # 0.250000
	.word	1048576000
	.align 2
l.19470:	 # 10.000000
	.word	1092616192
	.align 2
l.19463:	 # 0.300000
	.word	1050253722
	.align 2
l.19462:	 # 255.000000
	.word	1132396544
	.align 2
l.19461:	 # 0.500000
	.word	1056964608
	.align 2
l.19460:	 # 0.150000
	.word	1041865114
	.align 2
l.19450:	 # 3.141593
	.word	1078530011
	.align 2
l.19449:	 # 30.000000
	.word	1106247680
	.align 2
l.19444:	 # 15.000000
	.word	1097859072
	.align 2
l.19443:	 # 0.000100
	.word	953267991
	.align 2
l.19154:	 # -0.100000
	.word	-1110651699
	.align 2
l.19102:	 # 0.010000
	.word	1008981770
	.align 2
l.19101:	 # -0.200000
	.word	-1102263091
	.align 2
l.18755:	 # -1.000000
	.word	-1082130432
	.align 2
l.18419:	 # -200.000000
	.word	-1018691584
	.align 2
l.18417:	 # 200.000000
	.word	1128792064
	.align 2
l.18242:	 # 6.283185
	.word	1086918619
	.align 2
l.18240:	 # 0.000000
	.word	0
	.align 2
l.18238:	 # 0.017453
	.word	1016003125
	.align 2
l.18223:	 # 9.000000
	.word	1091567616
	.align 2
l.18221:	 # 7.000000
	.word	1088421888
	.align 2
l.18219:	 # 5.000000
	.word	1084227584
	.align 2
l.18217:	 # 3.000000
	.word	1077936128
	.align 2
l.18215:	 # 0.437500
	.word	1054867456
	.align 2
l.18213:	 # 2.437500
	.word	1075576832
	.align 2
l.18144:	 # 40320.000000
	.word	1193115648
	.align 2
l.18142:	 # 720.000000
	.word	1144258560
	.align 2
l.18140:	 # 24.000000
	.word	1103101952
	.align 2
l.18138:	 # 2.000000
	.word	1073741824
	.align 2
l.18137:	 # 1.000000
	.word	1065353216
	.align 2
l.18135:	 # 362880.000000
	.word	1219571712
	.align 2
l.18133:	 # 5040.000000
	.word	1167949824
	.align 2
l.18131:	 # 120.000000
	.word	1123024896
	.align 2
l.18129:	 # 6.000000
	.word	1086324736
	.align 2
l.18127:	 # 0.785398
	.word	1061752795
	.align 2
l.18125:	 # 1.570796
	.word	1070141403
	.text
	.global _min_caml_start
	.align 2
sin_reduce_to_pi.2520:
	flw	f0, 8(a6)	! block 1
	fless	t0, f8, f0	! block 1
	bne	t0, zero, beq_else.24522
	fsub	f5, f8, f0	! block 2
	la	tmp, l.18125
	flw	f1, 0(tmp)	! block 2
	fless	t0, f5, f1	! block 2
	bne	t0, zero, beq_else.24523
	fsub	f5, f0, f5	! block 4
	la	tmp, l.18127
	flw	f0, 0(tmp)	! block 4
	fless	t0, f5, f0	! block 4
	bne	t0, zero, beq_else.24525
	fsub	f0, f1, f5	! block 6
	fmul	f5, f0, f0	! block 6
	fmul	f4, f5, f5	! block 6
	fmul	f3, f5, f4	! block 6
	fmul	f2, f4, f4	! block 6
	la	tmp, l.18137
	flw	f1, 0(tmp)	! block 6
	la	tmp, l.18138
	flw	f0, 0(tmp)	! block 6
	finv	f0, f0	! block 6
	fmul	f0, f5, f0	! block 6
	fsub	f1, f1, f0	! block 6
	la	tmp, l.18140
	flw	f0, 0(tmp)	! block 6
	finv	f0, f0	! block 6
	fmul	f0, f4, f0	! block 6
	fadd	f1, f1, f0	! block 6
	la	tmp, l.18142
	flw	f0, 0(tmp)	! block 6
	finv	f0, f0	! block 6
	fmul	f0, f3, f0	! block 6
	fsub	f1, f1, f0	! block 6
	la	tmp, l.18144
	flw	f0, 0(tmp)	! block 6
	finv	f0, f0	! block 6
	fmul	f0, f2, f0	! block 6
	fadd	f0, f1, f0	! block 6
	jal	zero, beq_cont.24526
beq_else.24525:
	fmul	f0, f5, f5	! block 7
	fmul	f1, f5, f0	! block 7
	fmul	f4, f0, f1	! block 7
	fmul	f3, f0, f4	! block 7
	fmul	f2, f0, f3	! block 7
	la	tmp, l.18129
	flw	f0, 0(tmp)	! block 7
	finv	f0, f0	! block 7
	fmul	f0, f1, f0	! block 7
	fsub	f1, f5, f0	! block 7
	la	tmp, l.18131
	flw	f0, 0(tmp)	! block 7
	finv	f0, f0	! block 7
	fmul	f0, f4, f0	! block 7
	fadd	f1, f1, f0	! block 7
	la	tmp, l.18133
	flw	f0, 0(tmp)	! block 7
	finv	f0, f0	! block 7
	fmul	f0, f3, f0	! block 7
	fsub	f1, f1, f0	! block 7
	la	tmp, l.18135
	flw	f0, 0(tmp)	! block 7
	finv	f0, f0	! block 7
	fmul	f0, f2, f0	! block 7
	fadd	f0, f1, f0	! block 7
beq_cont.24526:
	jal	zero, beq_cont.24524
beq_else.24523:
	la	tmp, l.18127
	flw	f0, 0(tmp)	! block 5
	fless	t0, f5, f0	! block 5
	bne	t0, zero, beq_else.24527
	fsub	f0, f1, f5	! block 9
	fmul	f5, f0, f0	! block 9
	fmul	f4, f5, f5	! block 9
	fmul	f3, f5, f4	! block 9
	fmul	f2, f4, f4	! block 9
	la	tmp, l.18137
	flw	f1, 0(tmp)	! block 9
	la	tmp, l.18138
	flw	f0, 0(tmp)	! block 9
	finv	f0, f0	! block 9
	fmul	f0, f5, f0	! block 9
	fsub	f1, f1, f0	! block 9
	la	tmp, l.18140
	flw	f0, 0(tmp)	! block 9
	finv	f0, f0	! block 9
	fmul	f0, f4, f0	! block 9
	fadd	f1, f1, f0	! block 9
	la	tmp, l.18142
	flw	f0, 0(tmp)	! block 9
	finv	f0, f0	! block 9
	fmul	f0, f3, f0	! block 9
	fsub	f1, f1, f0	! block 9
	la	tmp, l.18144
	flw	f0, 0(tmp)	! block 9
	finv	f0, f0	! block 9
	fmul	f0, f2, f0	! block 9
	fadd	f0, f1, f0	! block 9
	jal	zero, beq_cont.24528
beq_else.24527:
	fmul	f0, f5, f5	! block 10
	fmul	f1, f5, f0	! block 10
	fmul	f4, f0, f1	! block 10
	fmul	f3, f0, f4	! block 10
	fmul	f2, f0, f3	! block 10
	la	tmp, l.18129
	flw	f0, 0(tmp)	! block 10
	finv	f0, f0	! block 10
	fmul	f0, f1, f0	! block 10
	fsub	f1, f5, f0	! block 10
	la	tmp, l.18131
	flw	f0, 0(tmp)	! block 10
	finv	f0, f0	! block 10
	fmul	f0, f4, f0	! block 10
	fadd	f1, f1, f0	! block 10
	la	tmp, l.18133
	flw	f0, 0(tmp)	! block 10
	finv	f0, f0	! block 10
	fmul	f0, f3, f0	! block 10
	fsub	f1, f1, f0	! block 10
	la	tmp, l.18135
	flw	f0, 0(tmp)	! block 10
	finv	f0, f0	! block 10
	fmul	f0, f2, f0	! block 10
	fadd	f0, f1, f0	! block 10
beq_cont.24528:
beq_cont.24524:
	fneg	f8, f0	! block 12
	ret
beq_else.24522:
	la	tmp, l.18125
	flw	f1, 0(tmp)	! block 3
	fless	t0, f8, f1	! block 3
	bne	t0, zero, beq_else.24529
	fsub	f5, f0, f8	! block 13
	la	tmp, l.18127
	flw	f0, 0(tmp)	! block 13
	fless	t0, f5, f0	! block 13
	bne	t0, zero, beq_else.24530
	fsub	f0, f1, f5	! block 15
	fmul	f5, f0, f0	! block 15
	fmul	f4, f5, f5	! block 15
	fmul	f3, f5, f4	! block 15
	fmul	f2, f4, f4	! block 15
	la	tmp, l.18137
	flw	f1, 0(tmp)	! block 15
	la	tmp, l.18138
	flw	f0, 0(tmp)	! block 15
	finv	f0, f0	! block 15
	fmul	f0, f5, f0	! block 15
	fsub	f1, f1, f0	! block 15
	la	tmp, l.18140
	flw	f0, 0(tmp)	! block 15
	finv	f0, f0	! block 15
	fmul	f0, f4, f0	! block 15
	fadd	f1, f1, f0	! block 15
	la	tmp, l.18142
	flw	f0, 0(tmp)	! block 15
	finv	f0, f0	! block 15
	fmul	f0, f3, f0	! block 15
	fsub	f1, f1, f0	! block 15
	la	tmp, l.18144
	flw	f0, 0(tmp)	! block 15
	finv	f0, f0	! block 15
	fmul	f0, f2, f0	! block 15
	fadd	f8, f1, f0	! block 15
	ret
beq_else.24530:
	fmul	f0, f5, f5	! block 16
	fmul	f1, f5, f0	! block 16
	fmul	f4, f0, f1	! block 16
	fmul	f3, f0, f4	! block 16
	fmul	f2, f0, f3	! block 16
	la	tmp, l.18129
	flw	f0, 0(tmp)	! block 16
	finv	f0, f0	! block 16
	fmul	f0, f1, f0	! block 16
	fsub	f1, f5, f0	! block 16
	la	tmp, l.18131
	flw	f0, 0(tmp)	! block 16
	finv	f0, f0	! block 16
	fmul	f0, f4, f0	! block 16
	fadd	f1, f1, f0	! block 16
	la	tmp, l.18133
	flw	f0, 0(tmp)	! block 16
	finv	f0, f0	! block 16
	fmul	f0, f3, f0	! block 16
	fsub	f1, f1, f0	! block 16
	la	tmp, l.18135
	flw	f0, 0(tmp)	! block 16
	finv	f0, f0	! block 16
	fmul	f0, f2, f0	! block 16
	fadd	f8, f1, f0	! block 16
	ret
beq_else.24529:
	la	tmp, l.18127
	flw	f0, 0(tmp)	! block 14
	fless	t0, f8, f0	! block 14
	bne	t0, zero, beq_else.24531
	fsub	f0, f1, f8	! block 17
	fmul	f5, f0, f0	! block 17
	fmul	f4, f5, f5	! block 17
	fmul	f3, f5, f4	! block 17
	fmul	f2, f4, f4	! block 17
	la	tmp, l.18137
	flw	f1, 0(tmp)	! block 17
	la	tmp, l.18138
	flw	f0, 0(tmp)	! block 17
	finv	f0, f0	! block 17
	fmul	f0, f5, f0	! block 17
	fsub	f1, f1, f0	! block 17
	la	tmp, l.18140
	flw	f0, 0(tmp)	! block 17
	finv	f0, f0	! block 17
	fmul	f0, f4, f0	! block 17
	fadd	f1, f1, f0	! block 17
	la	tmp, l.18142
	flw	f0, 0(tmp)	! block 17
	finv	f0, f0	! block 17
	fmul	f0, f3, f0	! block 17
	fsub	f1, f1, f0	! block 17
	la	tmp, l.18144
	flw	f0, 0(tmp)	! block 17
	finv	f0, f0	! block 17
	fmul	f0, f2, f0	! block 17
	fadd	f8, f1, f0	! block 17
	ret
beq_else.24531:
	fmul	f0, f8, f8	! block 18
	fmul	f1, f8, f0	! block 18
	fmul	f4, f0, f1	! block 18
	fmul	f3, f0, f4	! block 18
	fmul	f2, f0, f3	! block 18
	la	tmp, l.18129
	flw	f0, 0(tmp)	! block 18
	finv	f0, f0	! block 18
	fmul	f0, f1, f0	! block 18
	fsub	f1, f8, f0	! block 18
	la	tmp, l.18131
	flw	f0, 0(tmp)	! block 18
	finv	f0, f0	! block 18
	fmul	f0, f4, f0	! block 18
	fadd	f1, f1, f0	! block 18
	la	tmp, l.18133
	flw	f0, 0(tmp)	! block 18
	finv	f0, f0	! block 18
	fmul	f0, f3, f0	! block 18
	fsub	f1, f1, f0	! block 18
	la	tmp, l.18135
	flw	f0, 0(tmp)	! block 18
	finv	f0, f0	! block 18
	fmul	f0, f2, f0	! block 18
	fadd	f8, f1, f0	! block 18
	ret
cos_reduce_to_pi.2528:
	flw	f0, 8(a6)	! block 1
	fless	t0, f8, f0	! block 1
	bne	t0, zero, beq_else.24532
	fsub	f1, f8, f0	! block 2
	la	tmp, l.18125
	flw	f2, 0(tmp)	! block 2
	fless	t0, f1, f2	! block 2
	bne	t0, zero, beq_else.24533
	fsub	f1, f0, f1	! block 4
	la	tmp, l.18127
	flw	f0, 0(tmp)	! block 4
	fless	t0, f1, f0	! block 4
	bne	t0, zero, beq_else.24535
	fsub	f5, f2, f1	! block 6
	fmul	f0, f5, f5	! block 6
	fmul	f1, f5, f0	! block 6
	fmul	f4, f0, f1	! block 6
	fmul	f3, f0, f4	! block 6
	fmul	f2, f0, f3	! block 6
	la	tmp, l.18129
	flw	f0, 0(tmp)	! block 6
	finv	f0, f0	! block 6
	fmul	f0, f1, f0	! block 6
	fsub	f1, f5, f0	! block 6
	la	tmp, l.18131
	flw	f0, 0(tmp)	! block 6
	finv	f0, f0	! block 6
	fmul	f0, f4, f0	! block 6
	fadd	f1, f1, f0	! block 6
	la	tmp, l.18133
	flw	f0, 0(tmp)	! block 6
	finv	f0, f0	! block 6
	fmul	f0, f3, f0	! block 6
	fsub	f1, f1, f0	! block 6
	la	tmp, l.18135
	flw	f0, 0(tmp)	! block 6
	finv	f0, f0	! block 6
	fmul	f0, f2, f0	! block 6
	fadd	f0, f1, f0	! block 6
	jal	zero, beq_cont.24536
beq_else.24535:
	fmul	f5, f1, f1	! block 7
	fmul	f4, f5, f5	! block 7
	fmul	f3, f5, f4	! block 7
	fmul	f2, f4, f4	! block 7
	la	tmp, l.18137
	flw	f1, 0(tmp)	! block 7
	la	tmp, l.18138
	flw	f0, 0(tmp)	! block 7
	finv	f0, f0	! block 7
	fmul	f0, f5, f0	! block 7
	fsub	f1, f1, f0	! block 7
	la	tmp, l.18140
	flw	f0, 0(tmp)	! block 7
	finv	f0, f0	! block 7
	fmul	f0, f4, f0	! block 7
	fadd	f1, f1, f0	! block 7
	la	tmp, l.18142
	flw	f0, 0(tmp)	! block 7
	finv	f0, f0	! block 7
	fmul	f0, f3, f0	! block 7
	fsub	f1, f1, f0	! block 7
	la	tmp, l.18144
	flw	f0, 0(tmp)	! block 7
	finv	f0, f0	! block 7
	fmul	f0, f2, f0	! block 7
	fadd	f0, f1, f0	! block 7
beq_cont.24536:
	fneg	f0, f0	! block 8
	jal	zero, beq_cont.24534
beq_else.24533:
	la	tmp, l.18127
	flw	f0, 0(tmp)	! block 5
	fless	t0, f1, f0	! block 5
	bne	t0, zero, beq_else.24537
	fsub	f5, f2, f1	! block 9
	fmul	f0, f5, f5	! block 9
	fmul	f1, f5, f0	! block 9
	fmul	f4, f0, f1	! block 9
	fmul	f3, f0, f4	! block 9
	fmul	f2, f0, f3	! block 9
	la	tmp, l.18129
	flw	f0, 0(tmp)	! block 9
	finv	f0, f0	! block 9
	fmul	f0, f1, f0	! block 9
	fsub	f1, f5, f0	! block 9
	la	tmp, l.18131
	flw	f0, 0(tmp)	! block 9
	finv	f0, f0	! block 9
	fmul	f0, f4, f0	! block 9
	fadd	f1, f1, f0	! block 9
	la	tmp, l.18133
	flw	f0, 0(tmp)	! block 9
	finv	f0, f0	! block 9
	fmul	f0, f3, f0	! block 9
	fsub	f1, f1, f0	! block 9
	la	tmp, l.18135
	flw	f0, 0(tmp)	! block 9
	finv	f0, f0	! block 9
	fmul	f0, f2, f0	! block 9
	fadd	f0, f1, f0	! block 9
	jal	zero, beq_cont.24538
beq_else.24537:
	fmul	f5, f1, f1	! block 10
	fmul	f4, f5, f5	! block 10
	fmul	f3, f5, f4	! block 10
	fmul	f2, f4, f4	! block 10
	la	tmp, l.18137
	flw	f1, 0(tmp)	! block 10
	la	tmp, l.18138
	flw	f0, 0(tmp)	! block 10
	finv	f0, f0	! block 10
	fmul	f0, f5, f0	! block 10
	fsub	f1, f1, f0	! block 10
	la	tmp, l.18140
	flw	f0, 0(tmp)	! block 10
	finv	f0, f0	! block 10
	fmul	f0, f4, f0	! block 10
	fadd	f1, f1, f0	! block 10
	la	tmp, l.18142
	flw	f0, 0(tmp)	! block 10
	finv	f0, f0	! block 10
	fmul	f0, f3, f0	! block 10
	fsub	f1, f1, f0	! block 10
	la	tmp, l.18144
	flw	f0, 0(tmp)	! block 10
	finv	f0, f0	! block 10
	fmul	f0, f2, f0	! block 10
	fadd	f0, f1, f0	! block 10
beq_cont.24538:
beq_cont.24534:
	fneg	f8, f0	! block 12
	ret
beq_else.24532:
	la	tmp, l.18125
	flw	f2, 0(tmp)	! block 3
	fless	t0, f8, f2	! block 3
	bne	t0, zero, beq_else.24539
	fsub	f1, f0, f8	! block 13
	la	tmp, l.18127
	flw	f0, 0(tmp)	! block 13
	fless	t0, f1, f0	! block 13
	bne	t0, zero, beq_else.24540
	fsub	f5, f2, f1	! block 15
	fmul	f0, f5, f5	! block 15
	fmul	f1, f5, f0	! block 15
	fmul	f4, f0, f1	! block 15
	fmul	f3, f0, f4	! block 15
	fmul	f2, f0, f3	! block 15
	la	tmp, l.18129
	flw	f0, 0(tmp)	! block 15
	finv	f0, f0	! block 15
	fmul	f0, f1, f0	! block 15
	fsub	f1, f5, f0	! block 15
	la	tmp, l.18131
	flw	f0, 0(tmp)	! block 15
	finv	f0, f0	! block 15
	fmul	f0, f4, f0	! block 15
	fadd	f1, f1, f0	! block 15
	la	tmp, l.18133
	flw	f0, 0(tmp)	! block 15
	finv	f0, f0	! block 15
	fmul	f0, f3, f0	! block 15
	fsub	f1, f1, f0	! block 15
	la	tmp, l.18135
	flw	f0, 0(tmp)	! block 15
	finv	f0, f0	! block 15
	fmul	f0, f2, f0	! block 15
	fadd	f0, f1, f0	! block 15
	jal	zero, beq_cont.24541
beq_else.24540:
	fmul	f5, f1, f1	! block 16
	fmul	f4, f5, f5	! block 16
	fmul	f3, f5, f4	! block 16
	fmul	f2, f4, f4	! block 16
	la	tmp, l.18137
	flw	f1, 0(tmp)	! block 16
	la	tmp, l.18138
	flw	f0, 0(tmp)	! block 16
	finv	f0, f0	! block 16
	fmul	f0, f5, f0	! block 16
	fsub	f1, f1, f0	! block 16
	la	tmp, l.18140
	flw	f0, 0(tmp)	! block 16
	finv	f0, f0	! block 16
	fmul	f0, f4, f0	! block 16
	fadd	f1, f1, f0	! block 16
	la	tmp, l.18142
	flw	f0, 0(tmp)	! block 16
	finv	f0, f0	! block 16
	fmul	f0, f3, f0	! block 16
	fsub	f1, f1, f0	! block 16
	la	tmp, l.18144
	flw	f0, 0(tmp)	! block 16
	finv	f0, f0	! block 16
	fmul	f0, f2, f0	! block 16
	fadd	f0, f1, f0	! block 16
beq_cont.24541:
	fneg	f8, f0	! block 17
	ret
beq_else.24539:
	la	tmp, l.18127
	flw	f0, 0(tmp)	! block 14
	fless	t0, f8, f0	! block 14
	bne	t0, zero, beq_else.24542
	fsub	f5, f2, f8	! block 18
	fmul	f0, f5, f5	! block 18
	fmul	f1, f5, f0	! block 18
	fmul	f4, f0, f1	! block 18
	fmul	f3, f0, f4	! block 18
	fmul	f2, f0, f3	! block 18
	la	tmp, l.18129
	flw	f0, 0(tmp)	! block 18
	finv	f0, f0	! block 18
	fmul	f0, f1, f0	! block 18
	fsub	f1, f5, f0	! block 18
	la	tmp, l.18131
	flw	f0, 0(tmp)	! block 18
	finv	f0, f0	! block 18
	fmul	f0, f4, f0	! block 18
	fadd	f1, f1, f0	! block 18
	la	tmp, l.18133
	flw	f0, 0(tmp)	! block 18
	finv	f0, f0	! block 18
	fmul	f0, f3, f0	! block 18
	fsub	f1, f1, f0	! block 18
	la	tmp, l.18135
	flw	f0, 0(tmp)	! block 18
	finv	f0, f0	! block 18
	fmul	f0, f2, f0	! block 18
	fadd	f8, f1, f0	! block 18
	ret
beq_else.24542:
	fmul	f5, f8, f8	! block 19
	fmul	f4, f5, f5	! block 19
	fmul	f3, f5, f4	! block 19
	fmul	f2, f4, f4	! block 19
	la	tmp, l.18137
	flw	f1, 0(tmp)	! block 19
	la	tmp, l.18138
	flw	f0, 0(tmp)	! block 19
	finv	f0, f0	! block 19
	fmul	f0, f5, f0	! block 19
	fsub	f1, f1, f0	! block 19
	la	tmp, l.18140
	flw	f0, 0(tmp)	! block 19
	finv	f0, f0	! block 19
	fmul	f0, f4, f0	! block 19
	fadd	f1, f1, f0	! block 19
	la	tmp, l.18142
	flw	f0, 0(tmp)	! block 19
	finv	f0, f0	! block 19
	fmul	f0, f3, f0	! block 19
	fsub	f1, f1, f0	! block 19
	la	tmp, l.18144
	flw	f0, 0(tmp)	! block 19
	finv	f0, f0	! block 19
	fmul	f0, f2, f0	! block 19
	fadd	f8, f1, f0	! block 19
	ret
atan_reduce.2532:
	la	tmp, l.18213
	flw	f0, 0(tmp)	! block 1
	fless	t0, f8, f0	! block 1
	bne	t0, zero, beq_else.24543
	la	tmp, l.18125
	flw	f2, 0(tmp)	! block 2
	la	tmp, l.18137
	flw	f1, 0(tmp)	! block 2
	finv	f0, f8	! block 2
	fmul	f6, f1, f0	! block 2
	fmul	f0, f6, f6	! block 2
	fmul	f1, f6, f0	! block 2
	fmul	f5, f0, f1	! block 2
	fmul	f4, f0, f5	! block 2
	fmul	f3, f0, f4	! block 2
	la	tmp, l.18217
	flw	f0, 0(tmp)	! block 2
	finv	f0, f0	! block 2
	fmul	f0, f1, f0	! block 2
	fsub	f1, f6, f0	! block 2
	la	tmp, l.18219
	flw	f0, 0(tmp)	! block 2
	finv	f0, f0	! block 2
	fmul	f0, f5, f0	! block 2
	fadd	f1, f1, f0	! block 2
	la	tmp, l.18221
	flw	f0, 0(tmp)	! block 2
	finv	f0, f0	! block 2
	fmul	f0, f4, f0	! block 2
	fsub	f1, f1, f0	! block 2
	la	tmp, l.18223
	flw	f0, 0(tmp)	! block 2
	finv	f0, f0	! block 2
	fmul	f0, f3, f0	! block 2
	fadd	f0, f1, f0	! block 2
	fsub	f8, f2, f0	! block 2
	ret
beq_else.24543:
	la	tmp, l.18215
	flw	f0, 0(tmp)	! block 3
	fless	t0, f8, f0	! block 3
	bne	t0, zero, beq_else.24544
	la	tmp, l.18127
	flw	f2, 0(tmp)	! block 4
	la	tmp, l.18137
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
	la	tmp, l.18217
	flw	f0, 0(tmp)	! block 4
	finv	f0, f0	! block 4
	fmul	f0, f1, f0	! block 4
	fsub	f1, f6, f0	! block 4
	la	tmp, l.18219
	flw	f0, 0(tmp)	! block 4
	finv	f0, f0	! block 4
	fmul	f0, f5, f0	! block 4
	fadd	f1, f1, f0	! block 4
	la	tmp, l.18221
	flw	f0, 0(tmp)	! block 4
	finv	f0, f0	! block 4
	fmul	f0, f4, f0	! block 4
	fsub	f1, f1, f0	! block 4
	la	tmp, l.18223
	flw	f0, 0(tmp)	! block 4
	finv	f0, f0	! block 4
	fmul	f0, f3, f0	! block 4
	fadd	f0, f1, f0	! block 4
	fadd	f8, f2, f0	! block 4
	ret
beq_else.24544:
	fmul	f0, f8, f8	! block 5
	fmul	f1, f8, f0	! block 5
	fmul	f4, f0, f1	! block 5
	fmul	f3, f0, f4	! block 5
	fmul	f2, f0, f3	! block 5
	la	tmp, l.18217
	flw	f0, 0(tmp)	! block 5
	finv	f0, f0	! block 5
	fmul	f0, f1, f0	! block 5
	fsub	f1, f8, f0	! block 5
	la	tmp, l.18219
	flw	f0, 0(tmp)	! block 5
	finv	f0, f0	! block 5
	fmul	f0, f4, f0	! block 5
	fadd	f1, f1, f0	! block 5
	la	tmp, l.18221
	flw	f0, 0(tmp)	! block 5
	finv	f0, f0	! block 5
	fmul	f0, f3, f0	! block 5
	fsub	f1, f1, f0	! block 5
	la	tmp, l.18223
	flw	f0, 0(tmp)	! block 5
	finv	f0, f0	! block 5
	fmul	f0, f2, f0	! block 5
	fadd	f8, f1, f0	! block 5
	ret
read_screen_settings.2657:
	lw	t0, 28(a6)	! block 1
	lw	t5, 24(a6)	! block 1
	lw	t4, 20(a6)	! block 1
	lw	t3, 16(a6)	! block 1
	lw	t2, 12(a6)	! block 1
	flw	f6, 8(a6)	! block 1
	read_float	f0	! block 1
	fsw	f0, 0(t2)	! block 1
	read_float	f0	! block 1
	fsw	f0, 4(t2)	! block 1
	read_float	f0	! block 1
	fsw	f0, 8(t2)	! block 1
	read_float	f1	! block 1
	la	tmp, l.18238
	flw	f0, 0(tmp)	! block 1
	fmul	f0, f1, f0	! block 1
	fmv	f1, f0	! block 1
loop.18239:
	la	tmp, l.18240
	flw	f2, 0(tmp)	! block 2
	fless	t1, f2, f1	! block 2
	bne	t1, zero, beq_else.24545
	la	tmp, l.18242
	flw	f2, 0(tmp)	! block 3
	fadd	f1, f2, f1	! block 3
	beq zero, zero, 	loop.18239
	jal	zero, beq_cont.24546
beq_else.24545:
	la	tmp, l.18242
	flw	f2, 0(tmp)	! block 4
	fless	t1, f2, f1	! block 4
	bne	t1, zero, beq_else.24547
	jal	zero, beq_cont.24548
beq_else.24547:
	fsub	f1, f1, f2	! block 6
	beq zero, zero, 	loop.18239
beq_cont.24548:
beq_cont.24546:
	fless	t1, f1, f6	! block 9
	bne	t1, zero, beq_else.24549
	fsub	f2, f1, f6	! block 10
	la	tmp, l.18125
	flw	f3, 0(tmp)	! block 10
	fless	t1, f2, f3	! block 10
	bne	t1, zero, beq_else.24551
	fsub	f2, f6, f2	! block 12
	la	tmp, l.18127
	flw	f1, 0(tmp)	! block 12
	fless	t1, f2, f1	! block 12
	bne	t1, zero, beq_else.24553
	fsub	f7, f3, f2	! block 14
	fmul	f1, f7, f7	! block 14
	fmul	f2, f7, f1	! block 14
	fmul	f4, f1, f2	! block 14
	fmul	f3, f1, f4	! block 14
	fmul	f5, f1, f3	! block 14
	la	tmp, l.18129
	flw	f1, 0(tmp)	! block 14
	finv	f1, f1	! block 14
	fmul	f1, f2, f1	! block 14
	fsub	f2, f7, f1	! block 14
	la	tmp, l.18131
	flw	f1, 0(tmp)	! block 14
	finv	f1, f1	! block 14
	fmul	f1, f4, f1	! block 14
	fadd	f2, f2, f1	! block 14
	la	tmp, l.18133
	flw	f1, 0(tmp)	! block 14
	finv	f1, f1	! block 14
	fmul	f1, f3, f1	! block 14
	fsub	f2, f2, f1	! block 14
	la	tmp, l.18135
	flw	f1, 0(tmp)	! block 14
	finv	f1, f1	! block 14
	fmul	f1, f5, f1	! block 14
	fadd	f1, f2, f1	! block 14
	jal	zero, beq_cont.24554
beq_else.24553:
	fmul	f7, f2, f2	! block 15
	fmul	f4, f7, f7	! block 15
	fmul	f3, f7, f4	! block 15
	fmul	f5, f4, f4	! block 15
	la	tmp, l.18137
	flw	f2, 0(tmp)	! block 15
	la	tmp, l.18138
	flw	f1, 0(tmp)	! block 15
	finv	f1, f1	! block 15
	fmul	f1, f7, f1	! block 15
	fsub	f2, f2, f1	! block 15
	la	tmp, l.18140
	flw	f1, 0(tmp)	! block 15
	finv	f1, f1	! block 15
	fmul	f1, f4, f1	! block 15
	fadd	f2, f2, f1	! block 15
	la	tmp, l.18142
	flw	f1, 0(tmp)	! block 15
	finv	f1, f1	! block 15
	fmul	f1, f3, f1	! block 15
	fsub	f2, f2, f1	! block 15
	la	tmp, l.18144
	flw	f1, 0(tmp)	! block 15
	finv	f1, f1	! block 15
	fmul	f1, f5, f1	! block 15
	fadd	f1, f2, f1	! block 15
beq_cont.24554:
	fneg	f1, f1	! block 16
	jal	zero, beq_cont.24552
beq_else.24551:
	la	tmp, l.18127
	flw	f1, 0(tmp)	! block 13
	fless	t1, f2, f1	! block 13
	bne	t1, zero, beq_else.24555
	fsub	f7, f3, f2	! block 17
	fmul	f1, f7, f7	! block 17
	fmul	f2, f7, f1	! block 17
	fmul	f4, f1, f2	! block 17
	fmul	f3, f1, f4	! block 17
	fmul	f5, f1, f3	! block 17
	la	tmp, l.18129
	flw	f1, 0(tmp)	! block 17
	finv	f1, f1	! block 17
	fmul	f1, f2, f1	! block 17
	fsub	f2, f7, f1	! block 17
	la	tmp, l.18131
	flw	f1, 0(tmp)	! block 17
	finv	f1, f1	! block 17
	fmul	f1, f4, f1	! block 17
	fadd	f2, f2, f1	! block 17
	la	tmp, l.18133
	flw	f1, 0(tmp)	! block 17
	finv	f1, f1	! block 17
	fmul	f1, f3, f1	! block 17
	fsub	f2, f2, f1	! block 17
	la	tmp, l.18135
	flw	f1, 0(tmp)	! block 17
	finv	f1, f1	! block 17
	fmul	f1, f5, f1	! block 17
	fadd	f1, f2, f1	! block 17
	jal	zero, beq_cont.24556
beq_else.24555:
	fmul	f7, f2, f2	! block 18
	fmul	f4, f7, f7	! block 18
	fmul	f3, f7, f4	! block 18
	fmul	f5, f4, f4	! block 18
	la	tmp, l.18137
	flw	f2, 0(tmp)	! block 18
	la	tmp, l.18138
	flw	f1, 0(tmp)	! block 18
	finv	f1, f1	! block 18
	fmul	f1, f7, f1	! block 18
	fsub	f2, f2, f1	! block 18
	la	tmp, l.18140
	flw	f1, 0(tmp)	! block 18
	finv	f1, f1	! block 18
	fmul	f1, f4, f1	! block 18
	fadd	f2, f2, f1	! block 18
	la	tmp, l.18142
	flw	f1, 0(tmp)	! block 18
	finv	f1, f1	! block 18
	fmul	f1, f3, f1	! block 18
	fsub	f2, f2, f1	! block 18
	la	tmp, l.18144
	flw	f1, 0(tmp)	! block 18
	finv	f1, f1	! block 18
	fmul	f1, f5, f1	! block 18
	fadd	f1, f2, f1	! block 18
beq_cont.24556:
beq_cont.24552:
	fneg	f3, f1	! block 20
	jal	zero, beq_cont.24550
beq_else.24549:
	la	tmp, l.18125
	flw	f3, 0(tmp)	! block 11
	fless	t1, f1, f3	! block 11
	bne	t1, zero, beq_else.24557
	fsub	f2, f6, f1	! block 21
	la	tmp, l.18127
	flw	f1, 0(tmp)	! block 21
	fless	t1, f2, f1	! block 21
	bne	t1, zero, beq_else.24559
	fsub	f7, f3, f2	! block 23
	fmul	f1, f7, f7	! block 23
	fmul	f2, f7, f1	! block 23
	fmul	f4, f1, f2	! block 23
	fmul	f3, f1, f4	! block 23
	fmul	f5, f1, f3	! block 23
	la	tmp, l.18129
	flw	f1, 0(tmp)	! block 23
	finv	f1, f1	! block 23
	fmul	f1, f2, f1	! block 23
	fsub	f2, f7, f1	! block 23
	la	tmp, l.18131
	flw	f1, 0(tmp)	! block 23
	finv	f1, f1	! block 23
	fmul	f1, f4, f1	! block 23
	fadd	f2, f2, f1	! block 23
	la	tmp, l.18133
	flw	f1, 0(tmp)	! block 23
	finv	f1, f1	! block 23
	fmul	f1, f3, f1	! block 23
	fsub	f2, f2, f1	! block 23
	la	tmp, l.18135
	flw	f1, 0(tmp)	! block 23
	finv	f1, f1	! block 23
	fmul	f1, f5, f1	! block 23
	fadd	f1, f2, f1	! block 23
	jal	zero, beq_cont.24560
beq_else.24559:
	fmul	f7, f2, f2	! block 24
	fmul	f4, f7, f7	! block 24
	fmul	f3, f7, f4	! block 24
	fmul	f5, f4, f4	! block 24
	la	tmp, l.18137
	flw	f2, 0(tmp)	! block 24
	la	tmp, l.18138
	flw	f1, 0(tmp)	! block 24
	finv	f1, f1	! block 24
	fmul	f1, f7, f1	! block 24
	fsub	f2, f2, f1	! block 24
	la	tmp, l.18140
	flw	f1, 0(tmp)	! block 24
	finv	f1, f1	! block 24
	fmul	f1, f4, f1	! block 24
	fadd	f2, f2, f1	! block 24
	la	tmp, l.18142
	flw	f1, 0(tmp)	! block 24
	finv	f1, f1	! block 24
	fmul	f1, f3, f1	! block 24
	fsub	f2, f2, f1	! block 24
	la	tmp, l.18144
	flw	f1, 0(tmp)	! block 24
	finv	f1, f1	! block 24
	fmul	f1, f5, f1	! block 24
	fadd	f1, f2, f1	! block 24
beq_cont.24560:
	fneg	f3, f1	! block 25
	jal	zero, beq_cont.24558
beq_else.24557:
	la	tmp, l.18127
	flw	f2, 0(tmp)	! block 22
	fless	t1, f1, f2	! block 22
	bne	t1, zero, beq_else.24561
	fsub	f7, f3, f1	! block 26
	fmul	f1, f7, f7	! block 26
	fmul	f2, f7, f1	! block 26
	fmul	f4, f1, f2	! block 26
	fmul	f3, f1, f4	! block 26
	fmul	f5, f1, f3	! block 26
	la	tmp, l.18129
	flw	f1, 0(tmp)	! block 26
	finv	f1, f1	! block 26
	fmul	f1, f2, f1	! block 26
	fsub	f2, f7, f1	! block 26
	la	tmp, l.18131
	flw	f1, 0(tmp)	! block 26
	finv	f1, f1	! block 26
	fmul	f1, f4, f1	! block 26
	fadd	f2, f2, f1	! block 26
	la	tmp, l.18133
	flw	f1, 0(tmp)	! block 26
	finv	f1, f1	! block 26
	fmul	f1, f3, f1	! block 26
	fsub	f2, f2, f1	! block 26
	la	tmp, l.18135
	flw	f1, 0(tmp)	! block 26
	finv	f1, f1	! block 26
	fmul	f1, f5, f1	! block 26
	fadd	f3, f2, f1	! block 26
	jal	zero, beq_cont.24562
beq_else.24561:
	fmul	f7, f1, f1	! block 27
	fmul	f4, f7, f7	! block 27
	fmul	f3, f7, f4	! block 27
	fmul	f5, f4, f4	! block 27
	la	tmp, l.18137
	flw	f2, 0(tmp)	! block 27
	la	tmp, l.18138
	flw	f1, 0(tmp)	! block 27
	finv	f1, f1	! block 27
	fmul	f1, f7, f1	! block 27
	fsub	f2, f2, f1	! block 27
	la	tmp, l.18140
	flw	f1, 0(tmp)	! block 27
	finv	f1, f1	! block 27
	fmul	f1, f4, f1	! block 27
	fadd	f2, f2, f1	! block 27
	la	tmp, l.18142
	flw	f1, 0(tmp)	! block 27
	finv	f1, f1	! block 27
	fmul	f1, f3, f1	! block 27
	fsub	f2, f2, f1	! block 27
	la	tmp, l.18144
	flw	f1, 0(tmp)	! block 27
	finv	f1, f1	! block 27
	fmul	f1, f5, f1	! block 27
	fadd	f3, f2, f1	! block 27
beq_cont.24562:
beq_cont.24558:
beq_cont.24550:
loop.18285:
	la	tmp, l.18240
	flw	f1, 0(tmp)	! block 31
	fless	t1, f1, f0	! block 31
	bne	t1, zero, beq_else.24563
	la	tmp, l.18242
	flw	f1, 0(tmp)	! block 32
	fadd	f0, f1, f0	! block 32
	beq zero, zero, 	loop.18285
	jal	zero, beq_cont.24564
beq_else.24563:
	la	tmp, l.18242
	flw	f1, 0(tmp)	! block 33
	fless	t1, f1, f0	! block 33
	bne	t1, zero, beq_else.24565
	jal	zero, beq_cont.24566
beq_else.24565:
	fsub	f0, f0, f1	! block 35
	beq zero, zero, 	loop.18285
beq_cont.24566:
beq_cont.24564:
	fless	t1, f0, f6	! block 38
	bne	t1, zero, beq_else.24567
	fsub	f7, f0, f6	! block 39
	la	tmp, l.18125
	flw	f1, 0(tmp)	! block 39
	fless	t1, f7, f1	! block 39
	bne	t1, zero, beq_else.24569
	fsub	f7, f6, f7	! block 41
	la	tmp, l.18127
	flw	f0, 0(tmp)	! block 41
	fless	t1, f7, f0	! block 41
	bne	t1, zero, beq_else.24571
	fsub	f0, f1, f7	! block 43
	fmul	f7, f0, f0	! block 43
	fmul	f4, f7, f7	! block 43
	fmul	f2, f7, f4	! block 43
	fmul	f5, f4, f4	! block 43
	la	tmp, l.18137
	flw	f1, 0(tmp)	! block 43
	la	tmp, l.18138
	flw	f0, 0(tmp)	! block 43
	finv	f0, f0	! block 43
	fmul	f0, f7, f0	! block 43
	fsub	f1, f1, f0	! block 43
	la	tmp, l.18140
	flw	f0, 0(tmp)	! block 43
	finv	f0, f0	! block 43
	fmul	f0, f4, f0	! block 43
	fadd	f1, f1, f0	! block 43
	la	tmp, l.18142
	flw	f0, 0(tmp)	! block 43
	finv	f0, f0	! block 43
	fmul	f0, f2, f0	! block 43
	fsub	f1, f1, f0	! block 43
	la	tmp, l.18144
	flw	f0, 0(tmp)	! block 43
	finv	f0, f0	! block 43
	fmul	f0, f5, f0	! block 43
	fadd	f0, f1, f0	! block 43
	jal	zero, beq_cont.24572
beq_else.24571:
	fmul	f0, f7, f7	! block 44
	fmul	f1, f7, f0	! block 44
	fmul	f4, f0, f1	! block 44
	fmul	f2, f0, f4	! block 44
	fmul	f5, f0, f2	! block 44
	la	tmp, l.18129
	flw	f0, 0(tmp)	! block 44
	finv	f0, f0	! block 44
	fmul	f0, f1, f0	! block 44
	fsub	f1, f7, f0	! block 44
	la	tmp, l.18131
	flw	f0, 0(tmp)	! block 44
	finv	f0, f0	! block 44
	fmul	f0, f4, f0	! block 44
	fadd	f1, f1, f0	! block 44
	la	tmp, l.18133
	flw	f0, 0(tmp)	! block 44
	finv	f0, f0	! block 44
	fmul	f0, f2, f0	! block 44
	fsub	f1, f1, f0	! block 44
	la	tmp, l.18135
	flw	f0, 0(tmp)	! block 44
	finv	f0, f0	! block 44
	fmul	f0, f5, f0	! block 44
	fadd	f0, f1, f0	! block 44
beq_cont.24572:
	jal	zero, beq_cont.24570
beq_else.24569:
	la	tmp, l.18127
	flw	f0, 0(tmp)	! block 42
	fless	t1, f7, f0	! block 42
	bne	t1, zero, beq_else.24573
	fsub	f0, f1, f7	! block 46
	fmul	f7, f0, f0	! block 46
	fmul	f4, f7, f7	! block 46
	fmul	f2, f7, f4	! block 46
	fmul	f5, f4, f4	! block 46
	la	tmp, l.18137
	flw	f1, 0(tmp)	! block 46
	la	tmp, l.18138
	flw	f0, 0(tmp)	! block 46
	finv	f0, f0	! block 46
	fmul	f0, f7, f0	! block 46
	fsub	f1, f1, f0	! block 46
	la	tmp, l.18140
	flw	f0, 0(tmp)	! block 46
	finv	f0, f0	! block 46
	fmul	f0, f4, f0	! block 46
	fadd	f1, f1, f0	! block 46
	la	tmp, l.18142
	flw	f0, 0(tmp)	! block 46
	finv	f0, f0	! block 46
	fmul	f0, f2, f0	! block 46
	fsub	f1, f1, f0	! block 46
	la	tmp, l.18144
	flw	f0, 0(tmp)	! block 46
	finv	f0, f0	! block 46
	fmul	f0, f5, f0	! block 46
	fadd	f0, f1, f0	! block 46
	jal	zero, beq_cont.24574
beq_else.24573:
	fmul	f0, f7, f7	! block 47
	fmul	f1, f7, f0	! block 47
	fmul	f4, f0, f1	! block 47
	fmul	f2, f0, f4	! block 47
	fmul	f5, f0, f2	! block 47
	la	tmp, l.18129
	flw	f0, 0(tmp)	! block 47
	finv	f0, f0	! block 47
	fmul	f0, f1, f0	! block 47
	fsub	f1, f7, f0	! block 47
	la	tmp, l.18131
	flw	f0, 0(tmp)	! block 47
	finv	f0, f0	! block 47
	fmul	f0, f4, f0	! block 47
	fadd	f1, f1, f0	! block 47
	la	tmp, l.18133
	flw	f0, 0(tmp)	! block 47
	finv	f0, f0	! block 47
	fmul	f0, f2, f0	! block 47
	fsub	f1, f1, f0	! block 47
	la	tmp, l.18135
	flw	f0, 0(tmp)	! block 47
	finv	f0, f0	! block 47
	fmul	f0, f5, f0	! block 47
	fadd	f0, f1, f0	! block 47
beq_cont.24574:
beq_cont.24570:
	fneg	f4, f0	! block 49
	jal	zero, beq_cont.24568
beq_else.24567:
	la	tmp, l.18125
	flw	f2, 0(tmp)	! block 40
	fless	t1, f0, f2	! block 40
	bne	t1, zero, beq_else.24575
	fsub	f7, f6, f0	! block 50
	la	tmp, l.18127
	flw	f0, 0(tmp)	! block 50
	fless	t1, f7, f0	! block 50
	bne	t1, zero, beq_else.24577
	fsub	f0, f2, f7	! block 52
	fmul	f7, f0, f0	! block 52
	fmul	f4, f7, f7	! block 52
	fmul	f2, f7, f4	! block 52
	fmul	f5, f4, f4	! block 52
	la	tmp, l.18137
	flw	f1, 0(tmp)	! block 52
	la	tmp, l.18138
	flw	f0, 0(tmp)	! block 52
	finv	f0, f0	! block 52
	fmul	f0, f7, f0	! block 52
	fsub	f1, f1, f0	! block 52
	la	tmp, l.18140
	flw	f0, 0(tmp)	! block 52
	finv	f0, f0	! block 52
	fmul	f0, f4, f0	! block 52
	fadd	f1, f1, f0	! block 52
	la	tmp, l.18142
	flw	f0, 0(tmp)	! block 52
	finv	f0, f0	! block 52
	fmul	f0, f2, f0	! block 52
	fsub	f1, f1, f0	! block 52
	la	tmp, l.18144
	flw	f0, 0(tmp)	! block 52
	finv	f0, f0	! block 52
	fmul	f0, f5, f0	! block 52
	fadd	f4, f1, f0	! block 52
	jal	zero, beq_cont.24578
beq_else.24577:
	fmul	f0, f7, f7	! block 53
	fmul	f1, f7, f0	! block 53
	fmul	f4, f0, f1	! block 53
	fmul	f2, f0, f4	! block 53
	fmul	f5, f0, f2	! block 53
	la	tmp, l.18129
	flw	f0, 0(tmp)	! block 53
	finv	f0, f0	! block 53
	fmul	f0, f1, f0	! block 53
	fsub	f1, f7, f0	! block 53
	la	tmp, l.18131
	flw	f0, 0(tmp)	! block 53
	finv	f0, f0	! block 53
	fmul	f0, f4, f0	! block 53
	fadd	f1, f1, f0	! block 53
	la	tmp, l.18133
	flw	f0, 0(tmp)	! block 53
	finv	f0, f0	! block 53
	fmul	f0, f2, f0	! block 53
	fsub	f1, f1, f0	! block 53
	la	tmp, l.18135
	flw	f0, 0(tmp)	! block 53
	finv	f0, f0	! block 53
	fmul	f0, f5, f0	! block 53
	fadd	f4, f1, f0	! block 53
beq_cont.24578:
	jal	zero, beq_cont.24576
beq_else.24575:
	la	tmp, l.18127
	flw	f1, 0(tmp)	! block 51
	fless	t1, f0, f1	! block 51
	bne	t1, zero, beq_else.24579
	fsub	f0, f2, f0	! block 55
	fmul	f7, f0, f0	! block 55
	fmul	f4, f7, f7	! block 55
	fmul	f2, f7, f4	! block 55
	fmul	f5, f4, f4	! block 55
	la	tmp, l.18137
	flw	f1, 0(tmp)	! block 55
	la	tmp, l.18138
	flw	f0, 0(tmp)	! block 55
	finv	f0, f0	! block 55
	fmul	f0, f7, f0	! block 55
	fsub	f1, f1, f0	! block 55
	la	tmp, l.18140
	flw	f0, 0(tmp)	! block 55
	finv	f0, f0	! block 55
	fmul	f0, f4, f0	! block 55
	fadd	f1, f1, f0	! block 55
	la	tmp, l.18142
	flw	f0, 0(tmp)	! block 55
	finv	f0, f0	! block 55
	fmul	f0, f2, f0	! block 55
	fsub	f1, f1, f0	! block 55
	la	tmp, l.18144
	flw	f0, 0(tmp)	! block 55
	finv	f0, f0	! block 55
	fmul	f0, f5, f0	! block 55
	fadd	f4, f1, f0	! block 55
	jal	zero, beq_cont.24580
beq_else.24579:
	fmul	f1, f0, f0	! block 56
	fmul	f7, f0, f1	! block 56
	fmul	f4, f1, f7	! block 56
	fmul	f2, f1, f4	! block 56
	fmul	f5, f1, f2	! block 56
	la	tmp, l.18129
	flw	f1, 0(tmp)	! block 56
	finv	f1, f1	! block 56
	fmul	f1, f7, f1	! block 56
	fsub	f1, f0, f1	! block 56
	la	tmp, l.18131
	flw	f0, 0(tmp)	! block 56
	finv	f0, f0	! block 56
	fmul	f0, f4, f0	! block 56
	fadd	f1, f1, f0	! block 56
	la	tmp, l.18133
	flw	f0, 0(tmp)	! block 56
	finv	f0, f0	! block 56
	fmul	f0, f2, f0	! block 56
	fsub	f1, f1, f0	! block 56
	la	tmp, l.18135
	flw	f0, 0(tmp)	! block 56
	finv	f0, f0	! block 56
	fmul	f0, f5, f0	! block 56
	fadd	f4, f1, f0	! block 56
beq_cont.24580:
beq_cont.24576:
beq_cont.24568:
	read_float	f1	! block 59
	la	tmp, l.18238
	flw	f0, 0(tmp)	! block 59
	fmul	f0, f1, f0	! block 59
	fmv	f1, f0	! block 59
loop.18329:
	la	tmp, l.18240
	flw	f2, 0(tmp)	! block 60
	fless	t1, f2, f1	! block 60
	bne	t1, zero, beq_else.24581
	la	tmp, l.18242
	flw	f2, 0(tmp)	! block 61
	fadd	f1, f2, f1	! block 61
	beq zero, zero, 	loop.18329
	jal	zero, beq_cont.24582
beq_else.24581:
	la	tmp, l.18242
	flw	f2, 0(tmp)	! block 62
	fless	t1, f2, f1	! block 62
	bne	t1, zero, beq_else.24583
	jal	zero, beq_cont.24584
beq_else.24583:
	fsub	f1, f1, f2	! block 64
	beq zero, zero, 	loop.18329
beq_cont.24584:
beq_cont.24582:
	fless	t1, f1, f6	! block 67
	bne	t1, zero, beq_else.24585
	fsub	f2, f1, f6	! block 68
	la	tmp, l.18125
	flw	f5, 0(tmp)	! block 68
	fless	t1, f2, f5	! block 68
	bne	t1, zero, beq_else.24587
	fsub	f2, f6, f2	! block 70
	la	tmp, l.18127
	flw	f1, 0(tmp)	! block 70
	fless	t1, f2, f1	! block 70
	bne	t1, zero, beq_else.24589
	fsub	f9, f5, f2	! block 72
	fmul	f1, f9, f9	! block 72
	fmul	f2, f9, f1	! block 72
	fmul	f8, f1, f2	! block 72
	fmul	f5, f1, f8	! block 72
	fmul	f7, f1, f5	! block 72
	la	tmp, l.18129
	flw	f1, 0(tmp)	! block 72
	finv	f1, f1	! block 72
	fmul	f1, f2, f1	! block 72
	fsub	f2, f9, f1	! block 72
	la	tmp, l.18131
	flw	f1, 0(tmp)	! block 72
	finv	f1, f1	! block 72
	fmul	f1, f8, f1	! block 72
	fadd	f2, f2, f1	! block 72
	la	tmp, l.18133
	flw	f1, 0(tmp)	! block 72
	finv	f1, f1	! block 72
	fmul	f1, f5, f1	! block 72
	fsub	f2, f2, f1	! block 72
	la	tmp, l.18135
	flw	f1, 0(tmp)	! block 72
	finv	f1, f1	! block 72
	fmul	f1, f7, f1	! block 72
	fadd	f1, f2, f1	! block 72
	jal	zero, beq_cont.24590
beq_else.24589:
	fmul	f9, f2, f2	! block 73
	fmul	f8, f9, f9	! block 73
	fmul	f7, f9, f8	! block 73
	fmul	f5, f8, f8	! block 73
	la	tmp, l.18137
	flw	f2, 0(tmp)	! block 73
	la	tmp, l.18138
	flw	f1, 0(tmp)	! block 73
	finv	f1, f1	! block 73
	fmul	f1, f9, f1	! block 73
	fsub	f2, f2, f1	! block 73
	la	tmp, l.18140
	flw	f1, 0(tmp)	! block 73
	finv	f1, f1	! block 73
	fmul	f1, f8, f1	! block 73
	fadd	f2, f2, f1	! block 73
	la	tmp, l.18142
	flw	f1, 0(tmp)	! block 73
	finv	f1, f1	! block 73
	fmul	f1, f7, f1	! block 73
	fsub	f2, f2, f1	! block 73
	la	tmp, l.18144
	flw	f1, 0(tmp)	! block 73
	finv	f1, f1	! block 73
	fmul	f1, f5, f1	! block 73
	fadd	f1, f2, f1	! block 73
beq_cont.24590:
	fneg	f1, f1	! block 74
	jal	zero, beq_cont.24588
beq_else.24587:
	la	tmp, l.18127
	flw	f1, 0(tmp)	! block 71
	fless	t1, f2, f1	! block 71
	bne	t1, zero, beq_else.24591
	fsub	f9, f5, f2	! block 75
	fmul	f1, f9, f9	! block 75
	fmul	f2, f9, f1	! block 75
	fmul	f8, f1, f2	! block 75
	fmul	f5, f1, f8	! block 75
	fmul	f7, f1, f5	! block 75
	la	tmp, l.18129
	flw	f1, 0(tmp)	! block 75
	finv	f1, f1	! block 75
	fmul	f1, f2, f1	! block 75
	fsub	f2, f9, f1	! block 75
	la	tmp, l.18131
	flw	f1, 0(tmp)	! block 75
	finv	f1, f1	! block 75
	fmul	f1, f8, f1	! block 75
	fadd	f2, f2, f1	! block 75
	la	tmp, l.18133
	flw	f1, 0(tmp)	! block 75
	finv	f1, f1	! block 75
	fmul	f1, f5, f1	! block 75
	fsub	f2, f2, f1	! block 75
	la	tmp, l.18135
	flw	f1, 0(tmp)	! block 75
	finv	f1, f1	! block 75
	fmul	f1, f7, f1	! block 75
	fadd	f1, f2, f1	! block 75
	jal	zero, beq_cont.24592
beq_else.24591:
	fmul	f9, f2, f2	! block 76
	fmul	f8, f9, f9	! block 76
	fmul	f7, f9, f8	! block 76
	fmul	f5, f8, f8	! block 76
	la	tmp, l.18137
	flw	f2, 0(tmp)	! block 76
	la	tmp, l.18138
	flw	f1, 0(tmp)	! block 76
	finv	f1, f1	! block 76
	fmul	f1, f9, f1	! block 76
	fsub	f2, f2, f1	! block 76
	la	tmp, l.18140
	flw	f1, 0(tmp)	! block 76
	finv	f1, f1	! block 76
	fmul	f1, f8, f1	! block 76
	fadd	f2, f2, f1	! block 76
	la	tmp, l.18142
	flw	f1, 0(tmp)	! block 76
	finv	f1, f1	! block 76
	fmul	f1, f7, f1	! block 76
	fsub	f2, f2, f1	! block 76
	la	tmp, l.18144
	flw	f1, 0(tmp)	! block 76
	finv	f1, f1	! block 76
	fmul	f1, f5, f1	! block 76
	fadd	f1, f2, f1	! block 76
beq_cont.24592:
beq_cont.24588:
	fneg	f5, f1	! block 78
	jal	zero, beq_cont.24586
beq_else.24585:
	la	tmp, l.18125
	flw	f5, 0(tmp)	! block 69
	fless	t1, f1, f5	! block 69
	bne	t1, zero, beq_else.24593
	fsub	f2, f6, f1	! block 79
	la	tmp, l.18127
	flw	f1, 0(tmp)	! block 79
	fless	t1, f2, f1	! block 79
	bne	t1, zero, beq_else.24595
	fsub	f9, f5, f2	! block 81
	fmul	f1, f9, f9	! block 81
	fmul	f2, f9, f1	! block 81
	fmul	f8, f1, f2	! block 81
	fmul	f5, f1, f8	! block 81
	fmul	f7, f1, f5	! block 81
	la	tmp, l.18129
	flw	f1, 0(tmp)	! block 81
	finv	f1, f1	! block 81
	fmul	f1, f2, f1	! block 81
	fsub	f2, f9, f1	! block 81
	la	tmp, l.18131
	flw	f1, 0(tmp)	! block 81
	finv	f1, f1	! block 81
	fmul	f1, f8, f1	! block 81
	fadd	f2, f2, f1	! block 81
	la	tmp, l.18133
	flw	f1, 0(tmp)	! block 81
	finv	f1, f1	! block 81
	fmul	f1, f5, f1	! block 81
	fsub	f2, f2, f1	! block 81
	la	tmp, l.18135
	flw	f1, 0(tmp)	! block 81
	finv	f1, f1	! block 81
	fmul	f1, f7, f1	! block 81
	fadd	f1, f2, f1	! block 81
	jal	zero, beq_cont.24596
beq_else.24595:
	fmul	f9, f2, f2	! block 82
	fmul	f8, f9, f9	! block 82
	fmul	f7, f9, f8	! block 82
	fmul	f5, f8, f8	! block 82
	la	tmp, l.18137
	flw	f2, 0(tmp)	! block 82
	la	tmp, l.18138
	flw	f1, 0(tmp)	! block 82
	finv	f1, f1	! block 82
	fmul	f1, f9, f1	! block 82
	fsub	f2, f2, f1	! block 82
	la	tmp, l.18140
	flw	f1, 0(tmp)	! block 82
	finv	f1, f1	! block 82
	fmul	f1, f8, f1	! block 82
	fadd	f2, f2, f1	! block 82
	la	tmp, l.18142
	flw	f1, 0(tmp)	! block 82
	finv	f1, f1	! block 82
	fmul	f1, f7, f1	! block 82
	fsub	f2, f2, f1	! block 82
	la	tmp, l.18144
	flw	f1, 0(tmp)	! block 82
	finv	f1, f1	! block 82
	fmul	f1, f5, f1	! block 82
	fadd	f1, f2, f1	! block 82
beq_cont.24596:
	fneg	f5, f1	! block 83
	jal	zero, beq_cont.24594
beq_else.24593:
	la	tmp, l.18127
	flw	f2, 0(tmp)	! block 80
	fless	t1, f1, f2	! block 80
	bne	t1, zero, beq_else.24597
	fsub	f9, f5, f1	! block 84
	fmul	f1, f9, f9	! block 84
	fmul	f2, f9, f1	! block 84
	fmul	f8, f1, f2	! block 84
	fmul	f5, f1, f8	! block 84
	fmul	f7, f1, f5	! block 84
	la	tmp, l.18129
	flw	f1, 0(tmp)	! block 84
	finv	f1, f1	! block 84
	fmul	f1, f2, f1	! block 84
	fsub	f2, f9, f1	! block 84
	la	tmp, l.18131
	flw	f1, 0(tmp)	! block 84
	finv	f1, f1	! block 84
	fmul	f1, f8, f1	! block 84
	fadd	f2, f2, f1	! block 84
	la	tmp, l.18133
	flw	f1, 0(tmp)	! block 84
	finv	f1, f1	! block 84
	fmul	f1, f5, f1	! block 84
	fsub	f2, f2, f1	! block 84
	la	tmp, l.18135
	flw	f1, 0(tmp)	! block 84
	finv	f1, f1	! block 84
	fmul	f1, f7, f1	! block 84
	fadd	f5, f2, f1	! block 84
	jal	zero, beq_cont.24598
beq_else.24597:
	fmul	f9, f1, f1	! block 85
	fmul	f8, f9, f9	! block 85
	fmul	f7, f9, f8	! block 85
	fmul	f5, f8, f8	! block 85
	la	tmp, l.18137
	flw	f2, 0(tmp)	! block 85
	la	tmp, l.18138
	flw	f1, 0(tmp)	! block 85
	finv	f1, f1	! block 85
	fmul	f1, f9, f1	! block 85
	fsub	f2, f2, f1	! block 85
	la	tmp, l.18140
	flw	f1, 0(tmp)	! block 85
	finv	f1, f1	! block 85
	fmul	f1, f8, f1	! block 85
	fadd	f2, f2, f1	! block 85
	la	tmp, l.18142
	flw	f1, 0(tmp)	! block 85
	finv	f1, f1	! block 85
	fmul	f1, f7, f1	! block 85
	fsub	f2, f2, f1	! block 85
	la	tmp, l.18144
	flw	f1, 0(tmp)	! block 85
	finv	f1, f1	! block 85
	fmul	f1, f5, f1	! block 85
	fadd	f5, f2, f1	! block 85
beq_cont.24598:
beq_cont.24594:
beq_cont.24586:
loop.18373:
	la	tmp, l.18240
	flw	f1, 0(tmp)	! block 89
	fless	t1, f1, f0	! block 89
	bne	t1, zero, beq_else.24599
	la	tmp, l.18242
	flw	f1, 0(tmp)	! block 90
	fadd	f0, f1, f0	! block 90
	beq zero, zero, 	loop.18373
	jal	zero, beq_cont.24600
beq_else.24599:
	la	tmp, l.18242
	flw	f1, 0(tmp)	! block 91
	fless	t1, f1, f0	! block 91
	bne	t1, zero, beq_else.24601
	jal	zero, beq_cont.24602
beq_else.24601:
	fsub	f0, f0, f1	! block 93
	beq zero, zero, 	loop.18373
beq_cont.24602:
beq_cont.24600:
	fless	t1, f0, f6	! block 96
	bne	t1, zero, beq_else.24603
	fsub	f8, f0, f6	! block 97
	la	tmp, l.18125
	flw	f1, 0(tmp)	! block 97
	fless	t1, f8, f1	! block 97
	bne	t1, zero, beq_else.24605
	fsub	f8, f6, f8	! block 99
	la	tmp, l.18127
	flw	f0, 0(tmp)	! block 99
	fless	t1, f8, f0	! block 99
	bne	t1, zero, beq_else.24607
	fsub	f0, f1, f8	! block 101
	fmul	f8, f0, f0	! block 101
	fmul	f7, f8, f8	! block 101
	fmul	f2, f8, f7	! block 101
	fmul	f6, f7, f7	! block 101
	la	tmp, l.18137
	flw	f1, 0(tmp)	! block 101
	la	tmp, l.18138
	flw	f0, 0(tmp)	! block 101
	finv	f0, f0	! block 101
	fmul	f0, f8, f0	! block 101
	fsub	f1, f1, f0	! block 101
	la	tmp, l.18140
	flw	f0, 0(tmp)	! block 101
	finv	f0, f0	! block 101
	fmul	f0, f7, f0	! block 101
	fadd	f1, f1, f0	! block 101
	la	tmp, l.18142
	flw	f0, 0(tmp)	! block 101
	finv	f0, f0	! block 101
	fmul	f0, f2, f0	! block 101
	fsub	f1, f1, f0	! block 101
	la	tmp, l.18144
	flw	f0, 0(tmp)	! block 101
	finv	f0, f0	! block 101
	fmul	f0, f6, f0	! block 101
	fadd	f0, f1, f0	! block 101
	jal	zero, beq_cont.24608
beq_else.24607:
	fmul	f0, f8, f8	! block 102
	fmul	f1, f8, f0	! block 102
	fmul	f6, f0, f1	! block 102
	fmul	f2, f0, f6	! block 102
	fmul	f7, f0, f2	! block 102
	la	tmp, l.18129
	flw	f0, 0(tmp)	! block 102
	finv	f0, f0	! block 102
	fmul	f0, f1, f0	! block 102
	fsub	f1, f8, f0	! block 102
	la	tmp, l.18131
	flw	f0, 0(tmp)	! block 102
	finv	f0, f0	! block 102
	fmul	f0, f6, f0	! block 102
	fadd	f1, f1, f0	! block 102
	la	tmp, l.18133
	flw	f0, 0(tmp)	! block 102
	finv	f0, f0	! block 102
	fmul	f0, f2, f0	! block 102
	fsub	f1, f1, f0	! block 102
	la	tmp, l.18135
	flw	f0, 0(tmp)	! block 102
	finv	f0, f0	! block 102
	fmul	f0, f7, f0	! block 102
	fadd	f0, f1, f0	! block 102
beq_cont.24608:
	jal	zero, beq_cont.24606
beq_else.24605:
	la	tmp, l.18127
	flw	f0, 0(tmp)	! block 100
	fless	t1, f8, f0	! block 100
	bne	t1, zero, beq_else.24609
	fsub	f0, f1, f8	! block 104
	fmul	f8, f0, f0	! block 104
	fmul	f7, f8, f8	! block 104
	fmul	f2, f8, f7	! block 104
	fmul	f6, f7, f7	! block 104
	la	tmp, l.18137
	flw	f1, 0(tmp)	! block 104
	la	tmp, l.18138
	flw	f0, 0(tmp)	! block 104
	finv	f0, f0	! block 104
	fmul	f0, f8, f0	! block 104
	fsub	f1, f1, f0	! block 104
	la	tmp, l.18140
	flw	f0, 0(tmp)	! block 104
	finv	f0, f0	! block 104
	fmul	f0, f7, f0	! block 104
	fadd	f1, f1, f0	! block 104
	la	tmp, l.18142
	flw	f0, 0(tmp)	! block 104
	finv	f0, f0	! block 104
	fmul	f0, f2, f0	! block 104
	fsub	f1, f1, f0	! block 104
	la	tmp, l.18144
	flw	f0, 0(tmp)	! block 104
	finv	f0, f0	! block 104
	fmul	f0, f6, f0	! block 104
	fadd	f0, f1, f0	! block 104
	jal	zero, beq_cont.24610
beq_else.24609:
	fmul	f0, f8, f8	! block 105
	fmul	f1, f8, f0	! block 105
	fmul	f6, f0, f1	! block 105
	fmul	f2, f0, f6	! block 105
	fmul	f7, f0, f2	! block 105
	la	tmp, l.18129
	flw	f0, 0(tmp)	! block 105
	finv	f0, f0	! block 105
	fmul	f0, f1, f0	! block 105
	fsub	f1, f8, f0	! block 105
	la	tmp, l.18131
	flw	f0, 0(tmp)	! block 105
	finv	f0, f0	! block 105
	fmul	f0, f6, f0	! block 105
	fadd	f1, f1, f0	! block 105
	la	tmp, l.18133
	flw	f0, 0(tmp)	! block 105
	finv	f0, f0	! block 105
	fmul	f0, f2, f0	! block 105
	fsub	f1, f1, f0	! block 105
	la	tmp, l.18135
	flw	f0, 0(tmp)	! block 105
	finv	f0, f0	! block 105
	fmul	f0, f7, f0	! block 105
	fadd	f0, f1, f0	! block 105
beq_cont.24610:
beq_cont.24606:
	fneg	f2, f0	! block 107
	jal	zero, beq_cont.24604
beq_else.24603:
	la	tmp, l.18125
	flw	f2, 0(tmp)	! block 98
	fless	t1, f0, f2	! block 98
	bne	t1, zero, beq_else.24611
	fsub	f8, f6, f0	! block 108
	la	tmp, l.18127
	flw	f0, 0(tmp)	! block 108
	fless	t1, f8, f0	! block 108
	bne	t1, zero, beq_else.24613
	fsub	f0, f2, f8	! block 110
	fmul	f8, f0, f0	! block 110
	fmul	f7, f8, f8	! block 110
	fmul	f2, f8, f7	! block 110
	fmul	f6, f7, f7	! block 110
	la	tmp, l.18137
	flw	f1, 0(tmp)	! block 110
	la	tmp, l.18138
	flw	f0, 0(tmp)	! block 110
	finv	f0, f0	! block 110
	fmul	f0, f8, f0	! block 110
	fsub	f1, f1, f0	! block 110
	la	tmp, l.18140
	flw	f0, 0(tmp)	! block 110
	finv	f0, f0	! block 110
	fmul	f0, f7, f0	! block 110
	fadd	f1, f1, f0	! block 110
	la	tmp, l.18142
	flw	f0, 0(tmp)	! block 110
	finv	f0, f0	! block 110
	fmul	f0, f2, f0	! block 110
	fsub	f1, f1, f0	! block 110
	la	tmp, l.18144
	flw	f0, 0(tmp)	! block 110
	finv	f0, f0	! block 110
	fmul	f0, f6, f0	! block 110
	fadd	f2, f1, f0	! block 110
	jal	zero, beq_cont.24614
beq_else.24613:
	fmul	f0, f8, f8	! block 111
	fmul	f1, f8, f0	! block 111
	fmul	f6, f0, f1	! block 111
	fmul	f2, f0, f6	! block 111
	fmul	f7, f0, f2	! block 111
	la	tmp, l.18129
	flw	f0, 0(tmp)	! block 111
	finv	f0, f0	! block 111
	fmul	f0, f1, f0	! block 111
	fsub	f1, f8, f0	! block 111
	la	tmp, l.18131
	flw	f0, 0(tmp)	! block 111
	finv	f0, f0	! block 111
	fmul	f0, f6, f0	! block 111
	fadd	f1, f1, f0	! block 111
	la	tmp, l.18133
	flw	f0, 0(tmp)	! block 111
	finv	f0, f0	! block 111
	fmul	f0, f2, f0	! block 111
	fsub	f1, f1, f0	! block 111
	la	tmp, l.18135
	flw	f0, 0(tmp)	! block 111
	finv	f0, f0	! block 111
	fmul	f0, f7, f0	! block 111
	fadd	f2, f1, f0	! block 111
beq_cont.24614:
	jal	zero, beq_cont.24612
beq_else.24611:
	la	tmp, l.18127
	flw	f1, 0(tmp)	! block 109
	fless	t1, f0, f1	! block 109
	bne	t1, zero, beq_else.24615
	fsub	f0, f2, f0	! block 113
	fmul	f8, f0, f0	! block 113
	fmul	f7, f8, f8	! block 113
	fmul	f2, f8, f7	! block 113
	fmul	f6, f7, f7	! block 113
	la	tmp, l.18137
	flw	f1, 0(tmp)	! block 113
	la	tmp, l.18138
	flw	f0, 0(tmp)	! block 113
	finv	f0, f0	! block 113
	fmul	f0, f8, f0	! block 113
	fsub	f1, f1, f0	! block 113
	la	tmp, l.18140
	flw	f0, 0(tmp)	! block 113
	finv	f0, f0	! block 113
	fmul	f0, f7, f0	! block 113
	fadd	f1, f1, f0	! block 113
	la	tmp, l.18142
	flw	f0, 0(tmp)	! block 113
	finv	f0, f0	! block 113
	fmul	f0, f2, f0	! block 113
	fsub	f1, f1, f0	! block 113
	la	tmp, l.18144
	flw	f0, 0(tmp)	! block 113
	finv	f0, f0	! block 113
	fmul	f0, f6, f0	! block 113
	fadd	f2, f1, f0	! block 113
	jal	zero, beq_cont.24616
beq_else.24615:
	fmul	f1, f0, f0	! block 114
	fmul	f8, f0, f1	! block 114
	fmul	f7, f1, f8	! block 114
	fmul	f2, f1, f7	! block 114
	fmul	f6, f1, f2	! block 114
	la	tmp, l.18129
	flw	f1, 0(tmp)	! block 114
	finv	f1, f1	! block 114
	fmul	f1, f8, f1	! block 114
	fsub	f1, f0, f1	! block 114
	la	tmp, l.18131
	flw	f0, 0(tmp)	! block 114
	finv	f0, f0	! block 114
	fmul	f0, f7, f0	! block 114
	fadd	f1, f1, f0	! block 114
	la	tmp, l.18133
	flw	f0, 0(tmp)	! block 114
	finv	f0, f0	! block 114
	fmul	f0, f2, f0	! block 114
	fsub	f1, f1, f0	! block 114
	la	tmp, l.18135
	flw	f0, 0(tmp)	! block 114
	finv	f0, f0	! block 114
	fmul	f0, f6, f0	! block 114
	fadd	f2, f1, f0	! block 114
beq_cont.24616:
beq_cont.24612:
beq_cont.24604:
	fmul	f1, f3, f2	! block 117
	la	tmp, l.18417
	flw	f0, 0(tmp)	! block 117
	fmul	f0, f1, f0	! block 117
	fsw	f0, 0(t5)	! block 117
	la	tmp, l.18419
	flw	f0, 0(tmp)	! block 117
	fmul	f0, f0, f4	! block 117
	fsw	f0, 4(t5)	! block 117
	fmul	f1, f3, f5	! block 117
	la	tmp, l.18417
	flw	f0, 0(tmp)	! block 117
	fmul	f0, f1, f0	! block 117
	fsw	f0, 8(t5)	! block 117
	fsw	f5, 0(t3)	! block 117
	la	tmp, l.18240
	flw	f0, 0(tmp)	! block 117
	fsw	f0, 4(t3)	! block 117
	fneg	f0, f2	! block 117
	fsw	f0, 8(t3)	! block 117
	fneg	f0, f4	! block 117
	fmul	f0, f0, f2	! block 117
	fsw	f0, 0(t4)	! block 117
	fneg	f0, f3	! block 117
	fsw	f0, 4(t4)	! block 117
	fneg	f0, f4	! block 117
	fmul	f0, f0, f5	! block 117
	fsw	f0, 8(t4)	! block 117
	flw	f1, 0(t2)	! block 117
	flw	f0, 0(t5)	! block 117
	fsub	f0, f1, f0	! block 117
	fsw	f0, 0(t0)	! block 117
	flw	f1, 4(t2)	! block 117
	flw	f0, 4(t5)	! block 117
	fsub	f0, f1, f0	! block 117
	fsw	f0, 4(t0)	! block 117
	flw	f1, 8(t2)	! block 117
	flw	f0, 8(t5)	! block 117
	fsub	f0, f1, f0	! block 117
	fsw	f0, 8(t0)	! block 117
	ret
rotate_quadratic_matrix.2661:
	flw	f2, 8(a6)	! block 1
	flw	f0, 0(a1)	! block 1
	fmv	f1, f0	! block 1
loop.18438:
	la	tmp, l.18240
	flw	f3, 0(tmp)	! block 2
	fless	t0, f3, f1	! block 2
	bne	t0, zero, beq_else.24617
	la	tmp, l.18242
	flw	f3, 0(tmp)	! block 3
	fadd	f1, f3, f1	! block 3
	beq zero, zero, 	loop.18438
	jal	zero, beq_cont.24618
beq_else.24617:
	la	tmp, l.18242
	flw	f3, 0(tmp)	! block 4
	fless	t0, f3, f1	! block 4
	bne	t0, zero, beq_else.24619
	jal	zero, beq_cont.24620
beq_else.24619:
	fsub	f1, f1, f3	! block 6
	beq zero, zero, 	loop.18438
beq_cont.24620:
beq_cont.24618:
	fless	t0, f1, f2	! block 9
	bne	t0, zero, beq_else.24621
	fsub	f3, f1, f2	! block 10
	la	tmp, l.18125
	flw	f4, 0(tmp)	! block 10
	fless	t0, f3, f4	! block 10
	bne	t0, zero, beq_else.24623
	fsub	f3, f2, f3	! block 12
	la	tmp, l.18127
	flw	f1, 0(tmp)	! block 12
	fless	t0, f3, f1	! block 12
	bne	t0, zero, beq_else.24625
	fsub	f7, f4, f3	! block 14
	fmul	f1, f7, f7	! block 14
	fmul	f3, f7, f1	! block 14
	fmul	f5, f1, f3	! block 14
	fmul	f4, f1, f5	! block 14
	fmul	f6, f1, f4	! block 14
	la	tmp, l.18129
	flw	f1, 0(tmp)	! block 14
	finv	f1, f1	! block 14
	fmul	f1, f3, f1	! block 14
	fsub	f3, f7, f1	! block 14
	la	tmp, l.18131
	flw	f1, 0(tmp)	! block 14
	finv	f1, f1	! block 14
	fmul	f1, f5, f1	! block 14
	fadd	f3, f3, f1	! block 14
	la	tmp, l.18133
	flw	f1, 0(tmp)	! block 14
	finv	f1, f1	! block 14
	fmul	f1, f4, f1	! block 14
	fsub	f3, f3, f1	! block 14
	la	tmp, l.18135
	flw	f1, 0(tmp)	! block 14
	finv	f1, f1	! block 14
	fmul	f1, f6, f1	! block 14
	fadd	f1, f3, f1	! block 14
	jal	zero, beq_cont.24626
beq_else.24625:
	fmul	f7, f3, f3	! block 15
	fmul	f5, f7, f7	! block 15
	fmul	f4, f7, f5	! block 15
	fmul	f6, f5, f5	! block 15
	la	tmp, l.18137
	flw	f3, 0(tmp)	! block 15
	la	tmp, l.18138
	flw	f1, 0(tmp)	! block 15
	finv	f1, f1	! block 15
	fmul	f1, f7, f1	! block 15
	fsub	f3, f3, f1	! block 15
	la	tmp, l.18140
	flw	f1, 0(tmp)	! block 15
	finv	f1, f1	! block 15
	fmul	f1, f5, f1	! block 15
	fadd	f3, f3, f1	! block 15
	la	tmp, l.18142
	flw	f1, 0(tmp)	! block 15
	finv	f1, f1	! block 15
	fmul	f1, f4, f1	! block 15
	fsub	f3, f3, f1	! block 15
	la	tmp, l.18144
	flw	f1, 0(tmp)	! block 15
	finv	f1, f1	! block 15
	fmul	f1, f6, f1	! block 15
	fadd	f1, f3, f1	! block 15
beq_cont.24626:
	fneg	f1, f1	! block 16
	jal	zero, beq_cont.24624
beq_else.24623:
	la	tmp, l.18127
	flw	f1, 0(tmp)	! block 13
	fless	t0, f3, f1	! block 13
	bne	t0, zero, beq_else.24627
	fsub	f7, f4, f3	! block 17
	fmul	f1, f7, f7	! block 17
	fmul	f3, f7, f1	! block 17
	fmul	f5, f1, f3	! block 17
	fmul	f4, f1, f5	! block 17
	fmul	f6, f1, f4	! block 17
	la	tmp, l.18129
	flw	f1, 0(tmp)	! block 17
	finv	f1, f1	! block 17
	fmul	f1, f3, f1	! block 17
	fsub	f3, f7, f1	! block 17
	la	tmp, l.18131
	flw	f1, 0(tmp)	! block 17
	finv	f1, f1	! block 17
	fmul	f1, f5, f1	! block 17
	fadd	f3, f3, f1	! block 17
	la	tmp, l.18133
	flw	f1, 0(tmp)	! block 17
	finv	f1, f1	! block 17
	fmul	f1, f4, f1	! block 17
	fsub	f3, f3, f1	! block 17
	la	tmp, l.18135
	flw	f1, 0(tmp)	! block 17
	finv	f1, f1	! block 17
	fmul	f1, f6, f1	! block 17
	fadd	f1, f3, f1	! block 17
	jal	zero, beq_cont.24628
beq_else.24627:
	fmul	f7, f3, f3	! block 18
	fmul	f5, f7, f7	! block 18
	fmul	f4, f7, f5	! block 18
	fmul	f6, f5, f5	! block 18
	la	tmp, l.18137
	flw	f3, 0(tmp)	! block 18
	la	tmp, l.18138
	flw	f1, 0(tmp)	! block 18
	finv	f1, f1	! block 18
	fmul	f1, f7, f1	! block 18
	fsub	f3, f3, f1	! block 18
	la	tmp, l.18140
	flw	f1, 0(tmp)	! block 18
	finv	f1, f1	! block 18
	fmul	f1, f5, f1	! block 18
	fadd	f3, f3, f1	! block 18
	la	tmp, l.18142
	flw	f1, 0(tmp)	! block 18
	finv	f1, f1	! block 18
	fmul	f1, f4, f1	! block 18
	fsub	f3, f3, f1	! block 18
	la	tmp, l.18144
	flw	f1, 0(tmp)	! block 18
	finv	f1, f1	! block 18
	fmul	f1, f6, f1	! block 18
	fadd	f1, f3, f1	! block 18
beq_cont.24628:
beq_cont.24624:
	fneg	f3, f1	! block 20
	jal	zero, beq_cont.24622
beq_else.24621:
	la	tmp, l.18125
	flw	f4, 0(tmp)	! block 11
	fless	t0, f1, f4	! block 11
	bne	t0, zero, beq_else.24629
	fsub	f3, f2, f1	! block 21
	la	tmp, l.18127
	flw	f1, 0(tmp)	! block 21
	fless	t0, f3, f1	! block 21
	bne	t0, zero, beq_else.24631
	fsub	f7, f4, f3	! block 23
	fmul	f1, f7, f7	! block 23
	fmul	f3, f7, f1	! block 23
	fmul	f5, f1, f3	! block 23
	fmul	f4, f1, f5	! block 23
	fmul	f6, f1, f4	! block 23
	la	tmp, l.18129
	flw	f1, 0(tmp)	! block 23
	finv	f1, f1	! block 23
	fmul	f1, f3, f1	! block 23
	fsub	f3, f7, f1	! block 23
	la	tmp, l.18131
	flw	f1, 0(tmp)	! block 23
	finv	f1, f1	! block 23
	fmul	f1, f5, f1	! block 23
	fadd	f3, f3, f1	! block 23
	la	tmp, l.18133
	flw	f1, 0(tmp)	! block 23
	finv	f1, f1	! block 23
	fmul	f1, f4, f1	! block 23
	fsub	f3, f3, f1	! block 23
	la	tmp, l.18135
	flw	f1, 0(tmp)	! block 23
	finv	f1, f1	! block 23
	fmul	f1, f6, f1	! block 23
	fadd	f1, f3, f1	! block 23
	jal	zero, beq_cont.24632
beq_else.24631:
	fmul	f7, f3, f3	! block 24
	fmul	f5, f7, f7	! block 24
	fmul	f4, f7, f5	! block 24
	fmul	f6, f5, f5	! block 24
	la	tmp, l.18137
	flw	f3, 0(tmp)	! block 24
	la	tmp, l.18138
	flw	f1, 0(tmp)	! block 24
	finv	f1, f1	! block 24
	fmul	f1, f7, f1	! block 24
	fsub	f3, f3, f1	! block 24
	la	tmp, l.18140
	flw	f1, 0(tmp)	! block 24
	finv	f1, f1	! block 24
	fmul	f1, f5, f1	! block 24
	fadd	f3, f3, f1	! block 24
	la	tmp, l.18142
	flw	f1, 0(tmp)	! block 24
	finv	f1, f1	! block 24
	fmul	f1, f4, f1	! block 24
	fsub	f3, f3, f1	! block 24
	la	tmp, l.18144
	flw	f1, 0(tmp)	! block 24
	finv	f1, f1	! block 24
	fmul	f1, f6, f1	! block 24
	fadd	f1, f3, f1	! block 24
beq_cont.24632:
	fneg	f3, f1	! block 25
	jal	zero, beq_cont.24630
beq_else.24629:
	la	tmp, l.18127
	flw	f3, 0(tmp)	! block 22
	fless	t0, f1, f3	! block 22
	bne	t0, zero, beq_else.24633
	fsub	f7, f4, f1	! block 26
	fmul	f1, f7, f7	! block 26
	fmul	f3, f7, f1	! block 26
	fmul	f5, f1, f3	! block 26
	fmul	f4, f1, f5	! block 26
	fmul	f6, f1, f4	! block 26
	la	tmp, l.18129
	flw	f1, 0(tmp)	! block 26
	finv	f1, f1	! block 26
	fmul	f1, f3, f1	! block 26
	fsub	f3, f7, f1	! block 26
	la	tmp, l.18131
	flw	f1, 0(tmp)	! block 26
	finv	f1, f1	! block 26
	fmul	f1, f5, f1	! block 26
	fadd	f3, f3, f1	! block 26
	la	tmp, l.18133
	flw	f1, 0(tmp)	! block 26
	finv	f1, f1	! block 26
	fmul	f1, f4, f1	! block 26
	fsub	f3, f3, f1	! block 26
	la	tmp, l.18135
	flw	f1, 0(tmp)	! block 26
	finv	f1, f1	! block 26
	fmul	f1, f6, f1	! block 26
	fadd	f3, f3, f1	! block 26
	jal	zero, beq_cont.24634
beq_else.24633:
	fmul	f7, f1, f1	! block 27
	fmul	f5, f7, f7	! block 27
	fmul	f4, f7, f5	! block 27
	fmul	f6, f5, f5	! block 27
	la	tmp, l.18137
	flw	f3, 0(tmp)	! block 27
	la	tmp, l.18138
	flw	f1, 0(tmp)	! block 27
	finv	f1, f1	! block 27
	fmul	f1, f7, f1	! block 27
	fsub	f3, f3, f1	! block 27
	la	tmp, l.18140
	flw	f1, 0(tmp)	! block 27
	finv	f1, f1	! block 27
	fmul	f1, f5, f1	! block 27
	fadd	f3, f3, f1	! block 27
	la	tmp, l.18142
	flw	f1, 0(tmp)	! block 27
	finv	f1, f1	! block 27
	fmul	f1, f4, f1	! block 27
	fsub	f3, f3, f1	! block 27
	la	tmp, l.18144
	flw	f1, 0(tmp)	! block 27
	finv	f1, f1	! block 27
	fmul	f1, f6, f1	! block 27
	fadd	f3, f3, f1	! block 27
beq_cont.24634:
beq_cont.24630:
beq_cont.24622:
loop.18482:
	la	tmp, l.18240
	flw	f1, 0(tmp)	! block 31
	fless	t0, f1, f0	! block 31
	bne	t0, zero, beq_else.24635
	la	tmp, l.18242
	flw	f1, 0(tmp)	! block 32
	fadd	f0, f1, f0	! block 32
	beq zero, zero, 	loop.18482
	jal	zero, beq_cont.24636
beq_else.24635:
	la	tmp, l.18242
	flw	f1, 0(tmp)	! block 33
	fless	t0, f1, f0	! block 33
	bne	t0, zero, beq_else.24637
	jal	zero, beq_cont.24638
beq_else.24637:
	fsub	f0, f0, f1	! block 35
	beq zero, zero, 	loop.18482
beq_cont.24638:
beq_cont.24636:
	fless	t0, f0, f2	! block 38
	bne	t0, zero, beq_else.24639
	fsub	f7, f0, f2	! block 39
	la	tmp, l.18125
	flw	f1, 0(tmp)	! block 39
	fless	t0, f7, f1	! block 39
	bne	t0, zero, beq_else.24641
	fsub	f7, f2, f7	! block 41
	la	tmp, l.18127
	flw	f0, 0(tmp)	! block 41
	fless	t0, f7, f0	! block 41
	bne	t0, zero, beq_else.24643
	fsub	f0, f1, f7	! block 43
	fmul	f7, f0, f0	! block 43
	fmul	f5, f7, f7	! block 43
	fmul	f4, f7, f5	! block 43
	fmul	f6, f5, f5	! block 43
	la	tmp, l.18137
	flw	f1, 0(tmp)	! block 43
	la	tmp, l.18138
	flw	f0, 0(tmp)	! block 43
	finv	f0, f0	! block 43
	fmul	f0, f7, f0	! block 43
	fsub	f1, f1, f0	! block 43
	la	tmp, l.18140
	flw	f0, 0(tmp)	! block 43
	finv	f0, f0	! block 43
	fmul	f0, f5, f0	! block 43
	fadd	f1, f1, f0	! block 43
	la	tmp, l.18142
	flw	f0, 0(tmp)	! block 43
	finv	f0, f0	! block 43
	fmul	f0, f4, f0	! block 43
	fsub	f1, f1, f0	! block 43
	la	tmp, l.18144
	flw	f0, 0(tmp)	! block 43
	finv	f0, f0	! block 43
	fmul	f0, f6, f0	! block 43
	fadd	f0, f1, f0	! block 43
	jal	zero, beq_cont.24644
beq_else.24643:
	fmul	f0, f7, f7	! block 44
	fmul	f1, f7, f0	! block 44
	fmul	f5, f0, f1	! block 44
	fmul	f4, f0, f5	! block 44
	fmul	f6, f0, f4	! block 44
	la	tmp, l.18129
	flw	f0, 0(tmp)	! block 44
	finv	f0, f0	! block 44
	fmul	f0, f1, f0	! block 44
	fsub	f1, f7, f0	! block 44
	la	tmp, l.18131
	flw	f0, 0(tmp)	! block 44
	finv	f0, f0	! block 44
	fmul	f0, f5, f0	! block 44
	fadd	f1, f1, f0	! block 44
	la	tmp, l.18133
	flw	f0, 0(tmp)	! block 44
	finv	f0, f0	! block 44
	fmul	f0, f4, f0	! block 44
	fsub	f1, f1, f0	! block 44
	la	tmp, l.18135
	flw	f0, 0(tmp)	! block 44
	finv	f0, f0	! block 44
	fmul	f0, f6, f0	! block 44
	fadd	f0, f1, f0	! block 44
beq_cont.24644:
	jal	zero, beq_cont.24642
beq_else.24641:
	la	tmp, l.18127
	flw	f0, 0(tmp)	! block 42
	fless	t0, f7, f0	! block 42
	bne	t0, zero, beq_else.24645
	fsub	f0, f1, f7	! block 46
	fmul	f7, f0, f0	! block 46
	fmul	f5, f7, f7	! block 46
	fmul	f4, f7, f5	! block 46
	fmul	f6, f5, f5	! block 46
	la	tmp, l.18137
	flw	f1, 0(tmp)	! block 46
	la	tmp, l.18138
	flw	f0, 0(tmp)	! block 46
	finv	f0, f0	! block 46
	fmul	f0, f7, f0	! block 46
	fsub	f1, f1, f0	! block 46
	la	tmp, l.18140
	flw	f0, 0(tmp)	! block 46
	finv	f0, f0	! block 46
	fmul	f0, f5, f0	! block 46
	fadd	f1, f1, f0	! block 46
	la	tmp, l.18142
	flw	f0, 0(tmp)	! block 46
	finv	f0, f0	! block 46
	fmul	f0, f4, f0	! block 46
	fsub	f1, f1, f0	! block 46
	la	tmp, l.18144
	flw	f0, 0(tmp)	! block 46
	finv	f0, f0	! block 46
	fmul	f0, f6, f0	! block 46
	fadd	f0, f1, f0	! block 46
	jal	zero, beq_cont.24646
beq_else.24645:
	fmul	f0, f7, f7	! block 47
	fmul	f1, f7, f0	! block 47
	fmul	f5, f0, f1	! block 47
	fmul	f4, f0, f5	! block 47
	fmul	f6, f0, f4	! block 47
	la	tmp, l.18129
	flw	f0, 0(tmp)	! block 47
	finv	f0, f0	! block 47
	fmul	f0, f1, f0	! block 47
	fsub	f1, f7, f0	! block 47
	la	tmp, l.18131
	flw	f0, 0(tmp)	! block 47
	finv	f0, f0	! block 47
	fmul	f0, f5, f0	! block 47
	fadd	f1, f1, f0	! block 47
	la	tmp, l.18133
	flw	f0, 0(tmp)	! block 47
	finv	f0, f0	! block 47
	fmul	f0, f4, f0	! block 47
	fsub	f1, f1, f0	! block 47
	la	tmp, l.18135
	flw	f0, 0(tmp)	! block 47
	finv	f0, f0	! block 47
	fmul	f0, f6, f0	! block 47
	fadd	f0, f1, f0	! block 47
beq_cont.24646:
beq_cont.24642:
	fneg	f4, f0	! block 49
	jal	zero, beq_cont.24640
beq_else.24639:
	la	tmp, l.18125
	flw	f4, 0(tmp)	! block 40
	fless	t0, f0, f4	! block 40
	bne	t0, zero, beq_else.24647
	fsub	f7, f2, f0	! block 50
	la	tmp, l.18127
	flw	f0, 0(tmp)	! block 50
	fless	t0, f7, f0	! block 50
	bne	t0, zero, beq_else.24649
	fsub	f0, f4, f7	! block 52
	fmul	f7, f0, f0	! block 52
	fmul	f5, f7, f7	! block 52
	fmul	f4, f7, f5	! block 52
	fmul	f6, f5, f5	! block 52
	la	tmp, l.18137
	flw	f1, 0(tmp)	! block 52
	la	tmp, l.18138
	flw	f0, 0(tmp)	! block 52
	finv	f0, f0	! block 52
	fmul	f0, f7, f0	! block 52
	fsub	f1, f1, f0	! block 52
	la	tmp, l.18140
	flw	f0, 0(tmp)	! block 52
	finv	f0, f0	! block 52
	fmul	f0, f5, f0	! block 52
	fadd	f1, f1, f0	! block 52
	la	tmp, l.18142
	flw	f0, 0(tmp)	! block 52
	finv	f0, f0	! block 52
	fmul	f0, f4, f0	! block 52
	fsub	f1, f1, f0	! block 52
	la	tmp, l.18144
	flw	f0, 0(tmp)	! block 52
	finv	f0, f0	! block 52
	fmul	f0, f6, f0	! block 52
	fadd	f4, f1, f0	! block 52
	jal	zero, beq_cont.24650
beq_else.24649:
	fmul	f0, f7, f7	! block 53
	fmul	f1, f7, f0	! block 53
	fmul	f5, f0, f1	! block 53
	fmul	f4, f0, f5	! block 53
	fmul	f6, f0, f4	! block 53
	la	tmp, l.18129
	flw	f0, 0(tmp)	! block 53
	finv	f0, f0	! block 53
	fmul	f0, f1, f0	! block 53
	fsub	f1, f7, f0	! block 53
	la	tmp, l.18131
	flw	f0, 0(tmp)	! block 53
	finv	f0, f0	! block 53
	fmul	f0, f5, f0	! block 53
	fadd	f1, f1, f0	! block 53
	la	tmp, l.18133
	flw	f0, 0(tmp)	! block 53
	finv	f0, f0	! block 53
	fmul	f0, f4, f0	! block 53
	fsub	f1, f1, f0	! block 53
	la	tmp, l.18135
	flw	f0, 0(tmp)	! block 53
	finv	f0, f0	! block 53
	fmul	f0, f6, f0	! block 53
	fadd	f4, f1, f0	! block 53
beq_cont.24650:
	jal	zero, beq_cont.24648
beq_else.24647:
	la	tmp, l.18127
	flw	f1, 0(tmp)	! block 51
	fless	t0, f0, f1	! block 51
	bne	t0, zero, beq_else.24651
	fsub	f0, f4, f0	! block 55
	fmul	f7, f0, f0	! block 55
	fmul	f5, f7, f7	! block 55
	fmul	f4, f7, f5	! block 55
	fmul	f6, f5, f5	! block 55
	la	tmp, l.18137
	flw	f1, 0(tmp)	! block 55
	la	tmp, l.18138
	flw	f0, 0(tmp)	! block 55
	finv	f0, f0	! block 55
	fmul	f0, f7, f0	! block 55
	fsub	f1, f1, f0	! block 55
	la	tmp, l.18140
	flw	f0, 0(tmp)	! block 55
	finv	f0, f0	! block 55
	fmul	f0, f5, f0	! block 55
	fadd	f1, f1, f0	! block 55
	la	tmp, l.18142
	flw	f0, 0(tmp)	! block 55
	finv	f0, f0	! block 55
	fmul	f0, f4, f0	! block 55
	fsub	f1, f1, f0	! block 55
	la	tmp, l.18144
	flw	f0, 0(tmp)	! block 55
	finv	f0, f0	! block 55
	fmul	f0, f6, f0	! block 55
	fadd	f4, f1, f0	! block 55
	jal	zero, beq_cont.24652
beq_else.24651:
	fmul	f1, f0, f0	! block 56
	fmul	f7, f0, f1	! block 56
	fmul	f5, f1, f7	! block 56
	fmul	f4, f1, f5	! block 56
	fmul	f6, f1, f4	! block 56
	la	tmp, l.18129
	flw	f1, 0(tmp)	! block 56
	finv	f1, f1	! block 56
	fmul	f1, f7, f1	! block 56
	fsub	f1, f0, f1	! block 56
	la	tmp, l.18131
	flw	f0, 0(tmp)	! block 56
	finv	f0, f0	! block 56
	fmul	f0, f5, f0	! block 56
	fadd	f1, f1, f0	! block 56
	la	tmp, l.18133
	flw	f0, 0(tmp)	! block 56
	finv	f0, f0	! block 56
	fmul	f0, f4, f0	! block 56
	fsub	f1, f1, f0	! block 56
	la	tmp, l.18135
	flw	f0, 0(tmp)	! block 56
	finv	f0, f0	! block 56
	fmul	f0, f6, f0	! block 56
	fadd	f4, f1, f0	! block 56
beq_cont.24652:
beq_cont.24648:
beq_cont.24640:
	flw	f0, 4(a1)	! block 59
	fmv	f1, f0	! block 59
loop.18527:
	la	tmp, l.18240
	flw	f5, 0(tmp)	! block 60
	fless	t0, f5, f1	! block 60
	bne	t0, zero, beq_else.24653
	la	tmp, l.18242
	flw	f5, 0(tmp)	! block 61
	fadd	f1, f5, f1	! block 61
	beq zero, zero, 	loop.18527
	jal	zero, beq_cont.24654
beq_else.24653:
	la	tmp, l.18242
	flw	f5, 0(tmp)	! block 62
	fless	t0, f5, f1	! block 62
	bne	t0, zero, beq_else.24655
	jal	zero, beq_cont.24656
beq_else.24655:
	fsub	f1, f1, f5	! block 64
	beq zero, zero, 	loop.18527
beq_cont.24656:
beq_cont.24654:
	fless	t0, f1, f2	! block 67
	bne	t0, zero, beq_else.24657
	fsub	f5, f1, f2	! block 68
	la	tmp, l.18125
	flw	f6, 0(tmp)	! block 68
	fless	t0, f5, f6	! block 68
	bne	t0, zero, beq_else.24659
	fsub	f5, f2, f5	! block 70
	la	tmp, l.18127
	flw	f1, 0(tmp)	! block 70
	fless	t0, f5, f1	! block 70
	bne	t0, zero, beq_else.24661
	fsub	f9, f6, f5	! block 72
	fmul	f1, f9, f9	! block 72
	fmul	f5, f9, f1	! block 72
	fmul	f8, f1, f5	! block 72
	fmul	f6, f1, f8	! block 72
	fmul	f7, f1, f6	! block 72
	la	tmp, l.18129
	flw	f1, 0(tmp)	! block 72
	finv	f1, f1	! block 72
	fmul	f1, f5, f1	! block 72
	fsub	f5, f9, f1	! block 72
	la	tmp, l.18131
	flw	f1, 0(tmp)	! block 72
	finv	f1, f1	! block 72
	fmul	f1, f8, f1	! block 72
	fadd	f5, f5, f1	! block 72
	la	tmp, l.18133
	flw	f1, 0(tmp)	! block 72
	finv	f1, f1	! block 72
	fmul	f1, f6, f1	! block 72
	fsub	f5, f5, f1	! block 72
	la	tmp, l.18135
	flw	f1, 0(tmp)	! block 72
	finv	f1, f1	! block 72
	fmul	f1, f7, f1	! block 72
	fadd	f1, f5, f1	! block 72
	jal	zero, beq_cont.24662
beq_else.24661:
	fmul	f9, f5, f5	! block 73
	fmul	f8, f9, f9	! block 73
	fmul	f7, f9, f8	! block 73
	fmul	f6, f8, f8	! block 73
	la	tmp, l.18137
	flw	f5, 0(tmp)	! block 73
	la	tmp, l.18138
	flw	f1, 0(tmp)	! block 73
	finv	f1, f1	! block 73
	fmul	f1, f9, f1	! block 73
	fsub	f5, f5, f1	! block 73
	la	tmp, l.18140
	flw	f1, 0(tmp)	! block 73
	finv	f1, f1	! block 73
	fmul	f1, f8, f1	! block 73
	fadd	f5, f5, f1	! block 73
	la	tmp, l.18142
	flw	f1, 0(tmp)	! block 73
	finv	f1, f1	! block 73
	fmul	f1, f7, f1	! block 73
	fsub	f5, f5, f1	! block 73
	la	tmp, l.18144
	flw	f1, 0(tmp)	! block 73
	finv	f1, f1	! block 73
	fmul	f1, f6, f1	! block 73
	fadd	f1, f5, f1	! block 73
beq_cont.24662:
	fneg	f1, f1	! block 74
	jal	zero, beq_cont.24660
beq_else.24659:
	la	tmp, l.18127
	flw	f1, 0(tmp)	! block 71
	fless	t0, f5, f1	! block 71
	bne	t0, zero, beq_else.24663
	fsub	f9, f6, f5	! block 75
	fmul	f1, f9, f9	! block 75
	fmul	f5, f9, f1	! block 75
	fmul	f8, f1, f5	! block 75
	fmul	f6, f1, f8	! block 75
	fmul	f7, f1, f6	! block 75
	la	tmp, l.18129
	flw	f1, 0(tmp)	! block 75
	finv	f1, f1	! block 75
	fmul	f1, f5, f1	! block 75
	fsub	f5, f9, f1	! block 75
	la	tmp, l.18131
	flw	f1, 0(tmp)	! block 75
	finv	f1, f1	! block 75
	fmul	f1, f8, f1	! block 75
	fadd	f5, f5, f1	! block 75
	la	tmp, l.18133
	flw	f1, 0(tmp)	! block 75
	finv	f1, f1	! block 75
	fmul	f1, f6, f1	! block 75
	fsub	f5, f5, f1	! block 75
	la	tmp, l.18135
	flw	f1, 0(tmp)	! block 75
	finv	f1, f1	! block 75
	fmul	f1, f7, f1	! block 75
	fadd	f1, f5, f1	! block 75
	jal	zero, beq_cont.24664
beq_else.24663:
	fmul	f9, f5, f5	! block 76
	fmul	f8, f9, f9	! block 76
	fmul	f7, f9, f8	! block 76
	fmul	f6, f8, f8	! block 76
	la	tmp, l.18137
	flw	f5, 0(tmp)	! block 76
	la	tmp, l.18138
	flw	f1, 0(tmp)	! block 76
	finv	f1, f1	! block 76
	fmul	f1, f9, f1	! block 76
	fsub	f5, f5, f1	! block 76
	la	tmp, l.18140
	flw	f1, 0(tmp)	! block 76
	finv	f1, f1	! block 76
	fmul	f1, f8, f1	! block 76
	fadd	f5, f5, f1	! block 76
	la	tmp, l.18142
	flw	f1, 0(tmp)	! block 76
	finv	f1, f1	! block 76
	fmul	f1, f7, f1	! block 76
	fsub	f5, f5, f1	! block 76
	la	tmp, l.18144
	flw	f1, 0(tmp)	! block 76
	finv	f1, f1	! block 76
	fmul	f1, f6, f1	! block 76
	fadd	f1, f5, f1	! block 76
beq_cont.24664:
beq_cont.24660:
	fneg	f6, f1	! block 78
	jal	zero, beq_cont.24658
beq_else.24657:
	la	tmp, l.18125
	flw	f6, 0(tmp)	! block 69
	fless	t0, f1, f6	! block 69
	bne	t0, zero, beq_else.24665
	fsub	f5, f2, f1	! block 79
	la	tmp, l.18127
	flw	f1, 0(tmp)	! block 79
	fless	t0, f5, f1	! block 79
	bne	t0, zero, beq_else.24667
	fsub	f9, f6, f5	! block 81
	fmul	f1, f9, f9	! block 81
	fmul	f5, f9, f1	! block 81
	fmul	f8, f1, f5	! block 81
	fmul	f6, f1, f8	! block 81
	fmul	f7, f1, f6	! block 81
	la	tmp, l.18129
	flw	f1, 0(tmp)	! block 81
	finv	f1, f1	! block 81
	fmul	f1, f5, f1	! block 81
	fsub	f5, f9, f1	! block 81
	la	tmp, l.18131
	flw	f1, 0(tmp)	! block 81
	finv	f1, f1	! block 81
	fmul	f1, f8, f1	! block 81
	fadd	f5, f5, f1	! block 81
	la	tmp, l.18133
	flw	f1, 0(tmp)	! block 81
	finv	f1, f1	! block 81
	fmul	f1, f6, f1	! block 81
	fsub	f5, f5, f1	! block 81
	la	tmp, l.18135
	flw	f1, 0(tmp)	! block 81
	finv	f1, f1	! block 81
	fmul	f1, f7, f1	! block 81
	fadd	f1, f5, f1	! block 81
	jal	zero, beq_cont.24668
beq_else.24667:
	fmul	f9, f5, f5	! block 82
	fmul	f8, f9, f9	! block 82
	fmul	f7, f9, f8	! block 82
	fmul	f6, f8, f8	! block 82
	la	tmp, l.18137
	flw	f5, 0(tmp)	! block 82
	la	tmp, l.18138
	flw	f1, 0(tmp)	! block 82
	finv	f1, f1	! block 82
	fmul	f1, f9, f1	! block 82
	fsub	f5, f5, f1	! block 82
	la	tmp, l.18140
	flw	f1, 0(tmp)	! block 82
	finv	f1, f1	! block 82
	fmul	f1, f8, f1	! block 82
	fadd	f5, f5, f1	! block 82
	la	tmp, l.18142
	flw	f1, 0(tmp)	! block 82
	finv	f1, f1	! block 82
	fmul	f1, f7, f1	! block 82
	fsub	f5, f5, f1	! block 82
	la	tmp, l.18144
	flw	f1, 0(tmp)	! block 82
	finv	f1, f1	! block 82
	fmul	f1, f6, f1	! block 82
	fadd	f1, f5, f1	! block 82
beq_cont.24668:
	fneg	f6, f1	! block 83
	jal	zero, beq_cont.24666
beq_else.24665:
	la	tmp, l.18127
	flw	f5, 0(tmp)	! block 80
	fless	t0, f1, f5	! block 80
	bne	t0, zero, beq_else.24669
	fsub	f9, f6, f1	! block 84
	fmul	f1, f9, f9	! block 84
	fmul	f5, f9, f1	! block 84
	fmul	f8, f1, f5	! block 84
	fmul	f6, f1, f8	! block 84
	fmul	f7, f1, f6	! block 84
	la	tmp, l.18129
	flw	f1, 0(tmp)	! block 84
	finv	f1, f1	! block 84
	fmul	f1, f5, f1	! block 84
	fsub	f5, f9, f1	! block 84
	la	tmp, l.18131
	flw	f1, 0(tmp)	! block 84
	finv	f1, f1	! block 84
	fmul	f1, f8, f1	! block 84
	fadd	f5, f5, f1	! block 84
	la	tmp, l.18133
	flw	f1, 0(tmp)	! block 84
	finv	f1, f1	! block 84
	fmul	f1, f6, f1	! block 84
	fsub	f5, f5, f1	! block 84
	la	tmp, l.18135
	flw	f1, 0(tmp)	! block 84
	finv	f1, f1	! block 84
	fmul	f1, f7, f1	! block 84
	fadd	f6, f5, f1	! block 84
	jal	zero, beq_cont.24670
beq_else.24669:
	fmul	f9, f1, f1	! block 85
	fmul	f8, f9, f9	! block 85
	fmul	f7, f9, f8	! block 85
	fmul	f6, f8, f8	! block 85
	la	tmp, l.18137
	flw	f5, 0(tmp)	! block 85
	la	tmp, l.18138
	flw	f1, 0(tmp)	! block 85
	finv	f1, f1	! block 85
	fmul	f1, f9, f1	! block 85
	fsub	f5, f5, f1	! block 85
	la	tmp, l.18140
	flw	f1, 0(tmp)	! block 85
	finv	f1, f1	! block 85
	fmul	f1, f8, f1	! block 85
	fadd	f5, f5, f1	! block 85
	la	tmp, l.18142
	flw	f1, 0(tmp)	! block 85
	finv	f1, f1	! block 85
	fmul	f1, f7, f1	! block 85
	fsub	f5, f5, f1	! block 85
	la	tmp, l.18144
	flw	f1, 0(tmp)	! block 85
	finv	f1, f1	! block 85
	fmul	f1, f6, f1	! block 85
	fadd	f6, f5, f1	! block 85
beq_cont.24670:
beq_cont.24666:
beq_cont.24658:
loop.18571:
	la	tmp, l.18240
	flw	f1, 0(tmp)	! block 89
	fless	t0, f1, f0	! block 89
	bne	t0, zero, beq_else.24671
	la	tmp, l.18242
	flw	f1, 0(tmp)	! block 90
	fadd	f0, f1, f0	! block 90
	beq zero, zero, 	loop.18571
	jal	zero, beq_cont.24672
beq_else.24671:
	la	tmp, l.18242
	flw	f1, 0(tmp)	! block 91
	fless	t0, f1, f0	! block 91
	bne	t0, zero, beq_else.24673
	jal	zero, beq_cont.24674
beq_else.24673:
	fsub	f0, f0, f1	! block 93
	beq zero, zero, 	loop.18571
beq_cont.24674:
beq_cont.24672:
	fless	t0, f0, f2	! block 96
	bne	t0, zero, beq_else.24675
	fsub	f9, f0, f2	! block 97
	la	tmp, l.18125
	flw	f1, 0(tmp)	! block 97
	fless	t0, f9, f1	! block 97
	bne	t0, zero, beq_else.24677
	fsub	f9, f2, f9	! block 99
	la	tmp, l.18127
	flw	f0, 0(tmp)	! block 99
	fless	t0, f9, f0	! block 99
	bne	t0, zero, beq_else.24679
	fsub	f0, f1, f9	! block 101
	fmul	f9, f0, f0	! block 101
	fmul	f8, f9, f9	! block 101
	fmul	f7, f9, f8	! block 101
	fmul	f5, f8, f8	! block 101
	la	tmp, l.18137
	flw	f1, 0(tmp)	! block 101
	la	tmp, l.18138
	flw	f0, 0(tmp)	! block 101
	finv	f0, f0	! block 101
	fmul	f0, f9, f0	! block 101
	fsub	f1, f1, f0	! block 101
	la	tmp, l.18140
	flw	f0, 0(tmp)	! block 101
	finv	f0, f0	! block 101
	fmul	f0, f8, f0	! block 101
	fadd	f1, f1, f0	! block 101
	la	tmp, l.18142
	flw	f0, 0(tmp)	! block 101
	finv	f0, f0	! block 101
	fmul	f0, f7, f0	! block 101
	fsub	f1, f1, f0	! block 101
	la	tmp, l.18144
	flw	f0, 0(tmp)	! block 101
	finv	f0, f0	! block 101
	fmul	f0, f5, f0	! block 101
	fadd	f0, f1, f0	! block 101
	jal	zero, beq_cont.24680
beq_else.24679:
	fmul	f0, f9, f9	! block 102
	fmul	f1, f9, f0	! block 102
	fmul	f8, f0, f1	! block 102
	fmul	f5, f0, f8	! block 102
	fmul	f7, f0, f5	! block 102
	la	tmp, l.18129
	flw	f0, 0(tmp)	! block 102
	finv	f0, f0	! block 102
	fmul	f0, f1, f0	! block 102
	fsub	f1, f9, f0	! block 102
	la	tmp, l.18131
	flw	f0, 0(tmp)	! block 102
	finv	f0, f0	! block 102
	fmul	f0, f8, f0	! block 102
	fadd	f1, f1, f0	! block 102
	la	tmp, l.18133
	flw	f0, 0(tmp)	! block 102
	finv	f0, f0	! block 102
	fmul	f0, f5, f0	! block 102
	fsub	f1, f1, f0	! block 102
	la	tmp, l.18135
	flw	f0, 0(tmp)	! block 102
	finv	f0, f0	! block 102
	fmul	f0, f7, f0	! block 102
	fadd	f0, f1, f0	! block 102
beq_cont.24680:
	jal	zero, beq_cont.24678
beq_else.24677:
	la	tmp, l.18127
	flw	f0, 0(tmp)	! block 100
	fless	t0, f9, f0	! block 100
	bne	t0, zero, beq_else.24681
	fsub	f0, f1, f9	! block 104
	fmul	f9, f0, f0	! block 104
	fmul	f8, f9, f9	! block 104
	fmul	f7, f9, f8	! block 104
	fmul	f5, f8, f8	! block 104
	la	tmp, l.18137
	flw	f1, 0(tmp)	! block 104
	la	tmp, l.18138
	flw	f0, 0(tmp)	! block 104
	finv	f0, f0	! block 104
	fmul	f0, f9, f0	! block 104
	fsub	f1, f1, f0	! block 104
	la	tmp, l.18140
	flw	f0, 0(tmp)	! block 104
	finv	f0, f0	! block 104
	fmul	f0, f8, f0	! block 104
	fadd	f1, f1, f0	! block 104
	la	tmp, l.18142
	flw	f0, 0(tmp)	! block 104
	finv	f0, f0	! block 104
	fmul	f0, f7, f0	! block 104
	fsub	f1, f1, f0	! block 104
	la	tmp, l.18144
	flw	f0, 0(tmp)	! block 104
	finv	f0, f0	! block 104
	fmul	f0, f5, f0	! block 104
	fadd	f0, f1, f0	! block 104
	jal	zero, beq_cont.24682
beq_else.24681:
	fmul	f0, f9, f9	! block 105
	fmul	f1, f9, f0	! block 105
	fmul	f8, f0, f1	! block 105
	fmul	f5, f0, f8	! block 105
	fmul	f7, f0, f5	! block 105
	la	tmp, l.18129
	flw	f0, 0(tmp)	! block 105
	finv	f0, f0	! block 105
	fmul	f0, f1, f0	! block 105
	fsub	f1, f9, f0	! block 105
	la	tmp, l.18131
	flw	f0, 0(tmp)	! block 105
	finv	f0, f0	! block 105
	fmul	f0, f8, f0	! block 105
	fadd	f1, f1, f0	! block 105
	la	tmp, l.18133
	flw	f0, 0(tmp)	! block 105
	finv	f0, f0	! block 105
	fmul	f0, f5, f0	! block 105
	fsub	f1, f1, f0	! block 105
	la	tmp, l.18135
	flw	f0, 0(tmp)	! block 105
	finv	f0, f0	! block 105
	fmul	f0, f7, f0	! block 105
	fadd	f0, f1, f0	! block 105
beq_cont.24682:
beq_cont.24678:
	fneg	f5, f0	! block 107
	jal	zero, beq_cont.24676
beq_else.24675:
	la	tmp, l.18125
	flw	f5, 0(tmp)	! block 98
	fless	t0, f0, f5	! block 98
	bne	t0, zero, beq_else.24683
	fsub	f9, f2, f0	! block 108
	la	tmp, l.18127
	flw	f0, 0(tmp)	! block 108
	fless	t0, f9, f0	! block 108
	bne	t0, zero, beq_else.24685
	fsub	f0, f5, f9	! block 110
	fmul	f9, f0, f0	! block 110
	fmul	f8, f9, f9	! block 110
	fmul	f7, f9, f8	! block 110
	fmul	f5, f8, f8	! block 110
	la	tmp, l.18137
	flw	f1, 0(tmp)	! block 110
	la	tmp, l.18138
	flw	f0, 0(tmp)	! block 110
	finv	f0, f0	! block 110
	fmul	f0, f9, f0	! block 110
	fsub	f1, f1, f0	! block 110
	la	tmp, l.18140
	flw	f0, 0(tmp)	! block 110
	finv	f0, f0	! block 110
	fmul	f0, f8, f0	! block 110
	fadd	f1, f1, f0	! block 110
	la	tmp, l.18142
	flw	f0, 0(tmp)	! block 110
	finv	f0, f0	! block 110
	fmul	f0, f7, f0	! block 110
	fsub	f1, f1, f0	! block 110
	la	tmp, l.18144
	flw	f0, 0(tmp)	! block 110
	finv	f0, f0	! block 110
	fmul	f0, f5, f0	! block 110
	fadd	f5, f1, f0	! block 110
	jal	zero, beq_cont.24686
beq_else.24685:
	fmul	f0, f9, f9	! block 111
	fmul	f1, f9, f0	! block 111
	fmul	f8, f0, f1	! block 111
	fmul	f5, f0, f8	! block 111
	fmul	f7, f0, f5	! block 111
	la	tmp, l.18129
	flw	f0, 0(tmp)	! block 111
	finv	f0, f0	! block 111
	fmul	f0, f1, f0	! block 111
	fsub	f1, f9, f0	! block 111
	la	tmp, l.18131
	flw	f0, 0(tmp)	! block 111
	finv	f0, f0	! block 111
	fmul	f0, f8, f0	! block 111
	fadd	f1, f1, f0	! block 111
	la	tmp, l.18133
	flw	f0, 0(tmp)	! block 111
	finv	f0, f0	! block 111
	fmul	f0, f5, f0	! block 111
	fsub	f1, f1, f0	! block 111
	la	tmp, l.18135
	flw	f0, 0(tmp)	! block 111
	finv	f0, f0	! block 111
	fmul	f0, f7, f0	! block 111
	fadd	f5, f1, f0	! block 111
beq_cont.24686:
	jal	zero, beq_cont.24684
beq_else.24683:
	la	tmp, l.18127
	flw	f1, 0(tmp)	! block 109
	fless	t0, f0, f1	! block 109
	bne	t0, zero, beq_else.24687
	fsub	f0, f5, f0	! block 113
	fmul	f9, f0, f0	! block 113
	fmul	f8, f9, f9	! block 113
	fmul	f7, f9, f8	! block 113
	fmul	f5, f8, f8	! block 113
	la	tmp, l.18137
	flw	f1, 0(tmp)	! block 113
	la	tmp, l.18138
	flw	f0, 0(tmp)	! block 113
	finv	f0, f0	! block 113
	fmul	f0, f9, f0	! block 113
	fsub	f1, f1, f0	! block 113
	la	tmp, l.18140
	flw	f0, 0(tmp)	! block 113
	finv	f0, f0	! block 113
	fmul	f0, f8, f0	! block 113
	fadd	f1, f1, f0	! block 113
	la	tmp, l.18142
	flw	f0, 0(tmp)	! block 113
	finv	f0, f0	! block 113
	fmul	f0, f7, f0	! block 113
	fsub	f1, f1, f0	! block 113
	la	tmp, l.18144
	flw	f0, 0(tmp)	! block 113
	finv	f0, f0	! block 113
	fmul	f0, f5, f0	! block 113
	fadd	f5, f1, f0	! block 113
	jal	zero, beq_cont.24688
beq_else.24687:
	fmul	f1, f0, f0	! block 114
	fmul	f9, f0, f1	! block 114
	fmul	f8, f1, f9	! block 114
	fmul	f7, f1, f8	! block 114
	fmul	f5, f1, f7	! block 114
	la	tmp, l.18129
	flw	f1, 0(tmp)	! block 114
	finv	f1, f1	! block 114
	fmul	f1, f9, f1	! block 114
	fsub	f1, f0, f1	! block 114
	la	tmp, l.18131
	flw	f0, 0(tmp)	! block 114
	finv	f0, f0	! block 114
	fmul	f0, f8, f0	! block 114
	fadd	f1, f1, f0	! block 114
	la	tmp, l.18133
	flw	f0, 0(tmp)	! block 114
	finv	f0, f0	! block 114
	fmul	f0, f7, f0	! block 114
	fsub	f1, f1, f0	! block 114
	la	tmp, l.18135
	flw	f0, 0(tmp)	! block 114
	finv	f0, f0	! block 114
	fmul	f0, f5, f0	! block 114
	fadd	f5, f1, f0	! block 114
beq_cont.24688:
beq_cont.24684:
beq_cont.24676:
	flw	f0, 8(a1)	! block 117
	fmv	f1, f0	! block 117
loop.18616:
	la	tmp, l.18240
	flw	f7, 0(tmp)	! block 118
	fless	t0, f7, f1	! block 118
	bne	t0, zero, beq_else.24689
	la	tmp, l.18242
	flw	f7, 0(tmp)	! block 119
	fadd	f1, f7, f1	! block 119
	beq zero, zero, 	loop.18616
	jal	zero, beq_cont.24690
beq_else.24689:
	la	tmp, l.18242
	flw	f7, 0(tmp)	! block 120
	fless	t0, f7, f1	! block 120
	bne	t0, zero, beq_else.24691
	jal	zero, beq_cont.24692
beq_else.24691:
	fsub	f1, f1, f7	! block 122
	beq zero, zero, 	loop.18616
beq_cont.24692:
beq_cont.24690:
	fless	t0, f1, f2	! block 125
	bne	t0, zero, beq_else.24693
	fsub	f7, f1, f2	! block 126
	la	tmp, l.18125
	flw	f8, 0(tmp)	! block 126
	fless	t0, f7, f8	! block 126
	bne	t0, zero, beq_else.24695
	fsub	f7, f2, f7	! block 128
	la	tmp, l.18127
	flw	f1, 0(tmp)	! block 128
	fless	t0, f7, f1	! block 128
	bne	t0, zero, beq_else.24697
	fsub	f11, f8, f7	! block 130
	fmul	f1, f11, f11	! block 130
	fmul	f7, f11, f1	! block 130
	fmul	f9, f1, f7	! block 130
	fmul	f10, f1, f9	! block 130
	fmul	f8, f1, f10	! block 130
	la	tmp, l.18129
	flw	f1, 0(tmp)	! block 130
	finv	f1, f1	! block 130
	fmul	f1, f7, f1	! block 130
	fsub	f7, f11, f1	! block 130
	la	tmp, l.18131
	flw	f1, 0(tmp)	! block 130
	finv	f1, f1	! block 130
	fmul	f1, f9, f1	! block 130
	fadd	f7, f7, f1	! block 130
	la	tmp, l.18133
	flw	f1, 0(tmp)	! block 130
	finv	f1, f1	! block 130
	fmul	f1, f10, f1	! block 130
	fsub	f7, f7, f1	! block 130
	la	tmp, l.18135
	flw	f1, 0(tmp)	! block 130
	finv	f1, f1	! block 130
	fmul	f1, f8, f1	! block 130
	fadd	f1, f7, f1	! block 130
	jal	zero, beq_cont.24698
beq_else.24697:
	fmul	f11, f7, f7	! block 131
	fmul	f9, f11, f11	! block 131
	fmul	f10, f11, f9	! block 131
	fmul	f8, f9, f9	! block 131
	la	tmp, l.18137
	flw	f7, 0(tmp)	! block 131
	la	tmp, l.18138
	flw	f1, 0(tmp)	! block 131
	finv	f1, f1	! block 131
	fmul	f1, f11, f1	! block 131
	fsub	f7, f7, f1	! block 131
	la	tmp, l.18140
	flw	f1, 0(tmp)	! block 131
	finv	f1, f1	! block 131
	fmul	f1, f9, f1	! block 131
	fadd	f7, f7, f1	! block 131
	la	tmp, l.18142
	flw	f1, 0(tmp)	! block 131
	finv	f1, f1	! block 131
	fmul	f1, f10, f1	! block 131
	fsub	f7, f7, f1	! block 131
	la	tmp, l.18144
	flw	f1, 0(tmp)	! block 131
	finv	f1, f1	! block 131
	fmul	f1, f8, f1	! block 131
	fadd	f1, f7, f1	! block 131
beq_cont.24698:
	fneg	f1, f1	! block 132
	jal	zero, beq_cont.24696
beq_else.24695:
	la	tmp, l.18127
	flw	f1, 0(tmp)	! block 129
	fless	t0, f7, f1	! block 129
	bne	t0, zero, beq_else.24699
	fsub	f11, f8, f7	! block 133
	fmul	f1, f11, f11	! block 133
	fmul	f7, f11, f1	! block 133
	fmul	f9, f1, f7	! block 133
	fmul	f10, f1, f9	! block 133
	fmul	f8, f1, f10	! block 133
	la	tmp, l.18129
	flw	f1, 0(tmp)	! block 133
	finv	f1, f1	! block 133
	fmul	f1, f7, f1	! block 133
	fsub	f7, f11, f1	! block 133
	la	tmp, l.18131
	flw	f1, 0(tmp)	! block 133
	finv	f1, f1	! block 133
	fmul	f1, f9, f1	! block 133
	fadd	f7, f7, f1	! block 133
	la	tmp, l.18133
	flw	f1, 0(tmp)	! block 133
	finv	f1, f1	! block 133
	fmul	f1, f10, f1	! block 133
	fsub	f7, f7, f1	! block 133
	la	tmp, l.18135
	flw	f1, 0(tmp)	! block 133
	finv	f1, f1	! block 133
	fmul	f1, f8, f1	! block 133
	fadd	f1, f7, f1	! block 133
	jal	zero, beq_cont.24700
beq_else.24699:
	fmul	f11, f7, f7	! block 134
	fmul	f9, f11, f11	! block 134
	fmul	f10, f11, f9	! block 134
	fmul	f8, f9, f9	! block 134
	la	tmp, l.18137
	flw	f7, 0(tmp)	! block 134
	la	tmp, l.18138
	flw	f1, 0(tmp)	! block 134
	finv	f1, f1	! block 134
	fmul	f1, f11, f1	! block 134
	fsub	f7, f7, f1	! block 134
	la	tmp, l.18140
	flw	f1, 0(tmp)	! block 134
	finv	f1, f1	! block 134
	fmul	f1, f9, f1	! block 134
	fadd	f7, f7, f1	! block 134
	la	tmp, l.18142
	flw	f1, 0(tmp)	! block 134
	finv	f1, f1	! block 134
	fmul	f1, f10, f1	! block 134
	fsub	f7, f7, f1	! block 134
	la	tmp, l.18144
	flw	f1, 0(tmp)	! block 134
	finv	f1, f1	! block 134
	fmul	f1, f8, f1	! block 134
	fadd	f1, f7, f1	! block 134
beq_cont.24700:
beq_cont.24696:
	fneg	f12, f1	! block 136
	jal	zero, beq_cont.24694
beq_else.24693:
	la	tmp, l.18125
	flw	f8, 0(tmp)	! block 127
	fless	t0, f1, f8	! block 127
	bne	t0, zero, beq_else.24701
	fsub	f7, f2, f1	! block 137
	la	tmp, l.18127
	flw	f1, 0(tmp)	! block 137
	fless	t0, f7, f1	! block 137
	bne	t0, zero, beq_else.24703
	fsub	f11, f8, f7	! block 139
	fmul	f1, f11, f11	! block 139
	fmul	f7, f11, f1	! block 139
	fmul	f9, f1, f7	! block 139
	fmul	f10, f1, f9	! block 139
	fmul	f8, f1, f10	! block 139
	la	tmp, l.18129
	flw	f1, 0(tmp)	! block 139
	finv	f1, f1	! block 139
	fmul	f1, f7, f1	! block 139
	fsub	f7, f11, f1	! block 139
	la	tmp, l.18131
	flw	f1, 0(tmp)	! block 139
	finv	f1, f1	! block 139
	fmul	f1, f9, f1	! block 139
	fadd	f7, f7, f1	! block 139
	la	tmp, l.18133
	flw	f1, 0(tmp)	! block 139
	finv	f1, f1	! block 139
	fmul	f1, f10, f1	! block 139
	fsub	f7, f7, f1	! block 139
	la	tmp, l.18135
	flw	f1, 0(tmp)	! block 139
	finv	f1, f1	! block 139
	fmul	f1, f8, f1	! block 139
	fadd	f1, f7, f1	! block 139
	jal	zero, beq_cont.24704
beq_else.24703:
	fmul	f11, f7, f7	! block 140
	fmul	f9, f11, f11	! block 140
	fmul	f10, f11, f9	! block 140
	fmul	f8, f9, f9	! block 140
	la	tmp, l.18137
	flw	f7, 0(tmp)	! block 140
	la	tmp, l.18138
	flw	f1, 0(tmp)	! block 140
	finv	f1, f1	! block 140
	fmul	f1, f11, f1	! block 140
	fsub	f7, f7, f1	! block 140
	la	tmp, l.18140
	flw	f1, 0(tmp)	! block 140
	finv	f1, f1	! block 140
	fmul	f1, f9, f1	! block 140
	fadd	f7, f7, f1	! block 140
	la	tmp, l.18142
	flw	f1, 0(tmp)	! block 140
	finv	f1, f1	! block 140
	fmul	f1, f10, f1	! block 140
	fsub	f7, f7, f1	! block 140
	la	tmp, l.18144
	flw	f1, 0(tmp)	! block 140
	finv	f1, f1	! block 140
	fmul	f1, f8, f1	! block 140
	fadd	f1, f7, f1	! block 140
beq_cont.24704:
	fneg	f12, f1	! block 141
	jal	zero, beq_cont.24702
beq_else.24701:
	la	tmp, l.18127
	flw	f7, 0(tmp)	! block 138
	fless	t0, f1, f7	! block 138
	bne	t0, zero, beq_else.24705
	fsub	f11, f8, f1	! block 142
	fmul	f1, f11, f11	! block 142
	fmul	f7, f11, f1	! block 142
	fmul	f9, f1, f7	! block 142
	fmul	f10, f1, f9	! block 142
	fmul	f8, f1, f10	! block 142
	la	tmp, l.18129
	flw	f1, 0(tmp)	! block 142
	finv	f1, f1	! block 142
	fmul	f1, f7, f1	! block 142
	fsub	f7, f11, f1	! block 142
	la	tmp, l.18131
	flw	f1, 0(tmp)	! block 142
	finv	f1, f1	! block 142
	fmul	f1, f9, f1	! block 142
	fadd	f7, f7, f1	! block 142
	la	tmp, l.18133
	flw	f1, 0(tmp)	! block 142
	finv	f1, f1	! block 142
	fmul	f1, f10, f1	! block 142
	fsub	f7, f7, f1	! block 142
	la	tmp, l.18135
	flw	f1, 0(tmp)	! block 142
	finv	f1, f1	! block 142
	fmul	f1, f8, f1	! block 142
	fadd	f12, f7, f1	! block 142
	jal	zero, beq_cont.24706
beq_else.24705:
	fmul	f11, f1, f1	! block 143
	fmul	f9, f11, f11	! block 143
	fmul	f10, f11, f9	! block 143
	fmul	f8, f9, f9	! block 143
	la	tmp, l.18137
	flw	f7, 0(tmp)	! block 143
	la	tmp, l.18138
	flw	f1, 0(tmp)	! block 143
	finv	f1, f1	! block 143
	fmul	f1, f11, f1	! block 143
	fsub	f7, f7, f1	! block 143
	la	tmp, l.18140
	flw	f1, 0(tmp)	! block 143
	finv	f1, f1	! block 143
	fmul	f1, f9, f1	! block 143
	fadd	f7, f7, f1	! block 143
	la	tmp, l.18142
	flw	f1, 0(tmp)	! block 143
	finv	f1, f1	! block 143
	fmul	f1, f10, f1	! block 143
	fsub	f7, f7, f1	! block 143
	la	tmp, l.18144
	flw	f1, 0(tmp)	! block 143
	finv	f1, f1	! block 143
	fmul	f1, f8, f1	! block 143
	fadd	f12, f7, f1	! block 143
beq_cont.24706:
beq_cont.24702:
beq_cont.24694:
loop.18660:
	la	tmp, l.18240
	flw	f1, 0(tmp)	! block 147
	fless	t0, f1, f0	! block 147
	bne	t0, zero, beq_else.24707
	la	tmp, l.18242
	flw	f1, 0(tmp)	! block 148
	fadd	f0, f1, f0	! block 148
	beq zero, zero, 	loop.18660
	jal	zero, beq_cont.24708
beq_else.24707:
	la	tmp, l.18242
	flw	f1, 0(tmp)	! block 149
	fless	t0, f1, f0	! block 149
	bne	t0, zero, beq_else.24709
	jal	zero, beq_cont.24710
beq_else.24709:
	fsub	f0, f0, f1	! block 151
	beq zero, zero, 	loop.18660
beq_cont.24710:
beq_cont.24708:
	fless	t0, f0, f2	! block 154
	bne	t0, zero, beq_else.24711
	fsub	f9, f0, f2	! block 155
	la	tmp, l.18125
	flw	f1, 0(tmp)	! block 155
	fless	t0, f9, f1	! block 155
	bne	t0, zero, beq_else.24713
	fsub	f9, f2, f9	! block 157
	la	tmp, l.18127
	flw	f0, 0(tmp)	! block 157
	fless	t0, f9, f0	! block 157
	bne	t0, zero, beq_else.24715
	fsub	f0, f1, f9	! block 159
	fmul	f9, f0, f0	! block 159
	fmul	f8, f9, f9	! block 159
	fmul	f7, f9, f8	! block 159
	fmul	f2, f8, f8	! block 159
	la	tmp, l.18137
	flw	f1, 0(tmp)	! block 159
	la	tmp, l.18138
	flw	f0, 0(tmp)	! block 159
	finv	f0, f0	! block 159
	fmul	f0, f9, f0	! block 159
	fsub	f1, f1, f0	! block 159
	la	tmp, l.18140
	flw	f0, 0(tmp)	! block 159
	finv	f0, f0	! block 159
	fmul	f0, f8, f0	! block 159
	fadd	f1, f1, f0	! block 159
	la	tmp, l.18142
	flw	f0, 0(tmp)	! block 159
	finv	f0, f0	! block 159
	fmul	f0, f7, f0	! block 159
	fsub	f1, f1, f0	! block 159
	la	tmp, l.18144
	flw	f0, 0(tmp)	! block 159
	finv	f0, f0	! block 159
	fmul	f0, f2, f0	! block 159
	fadd	f0, f1, f0	! block 159
	jal	zero, beq_cont.24716
beq_else.24715:
	fmul	f0, f9, f9	! block 160
	fmul	f1, f9, f0	! block 160
	fmul	f7, f0, f1	! block 160
	fmul	f8, f0, f7	! block 160
	fmul	f2, f0, f8	! block 160
	la	tmp, l.18129
	flw	f0, 0(tmp)	! block 160
	finv	f0, f0	! block 160
	fmul	f0, f1, f0	! block 160
	fsub	f1, f9, f0	! block 160
	la	tmp, l.18131
	flw	f0, 0(tmp)	! block 160
	finv	f0, f0	! block 160
	fmul	f0, f7, f0	! block 160
	fadd	f1, f1, f0	! block 160
	la	tmp, l.18133
	flw	f0, 0(tmp)	! block 160
	finv	f0, f0	! block 160
	fmul	f0, f8, f0	! block 160
	fsub	f1, f1, f0	! block 160
	la	tmp, l.18135
	flw	f0, 0(tmp)	! block 160
	finv	f0, f0	! block 160
	fmul	f0, f2, f0	! block 160
	fadd	f0, f1, f0	! block 160
beq_cont.24716:
	jal	zero, beq_cont.24714
beq_else.24713:
	la	tmp, l.18127
	flw	f0, 0(tmp)	! block 158
	fless	t0, f9, f0	! block 158
	bne	t0, zero, beq_else.24717
	fsub	f0, f1, f9	! block 162
	fmul	f9, f0, f0	! block 162
	fmul	f8, f9, f9	! block 162
	fmul	f7, f9, f8	! block 162
	fmul	f2, f8, f8	! block 162
	la	tmp, l.18137
	flw	f1, 0(tmp)	! block 162
	la	tmp, l.18138
	flw	f0, 0(tmp)	! block 162
	finv	f0, f0	! block 162
	fmul	f0, f9, f0	! block 162
	fsub	f1, f1, f0	! block 162
	la	tmp, l.18140
	flw	f0, 0(tmp)	! block 162
	finv	f0, f0	! block 162
	fmul	f0, f8, f0	! block 162
	fadd	f1, f1, f0	! block 162
	la	tmp, l.18142
	flw	f0, 0(tmp)	! block 162
	finv	f0, f0	! block 162
	fmul	f0, f7, f0	! block 162
	fsub	f1, f1, f0	! block 162
	la	tmp, l.18144
	flw	f0, 0(tmp)	! block 162
	finv	f0, f0	! block 162
	fmul	f0, f2, f0	! block 162
	fadd	f0, f1, f0	! block 162
	jal	zero, beq_cont.24718
beq_else.24717:
	fmul	f0, f9, f9	! block 163
	fmul	f1, f9, f0	! block 163
	fmul	f7, f0, f1	! block 163
	fmul	f8, f0, f7	! block 163
	fmul	f2, f0, f8	! block 163
	la	tmp, l.18129
	flw	f0, 0(tmp)	! block 163
	finv	f0, f0	! block 163
	fmul	f0, f1, f0	! block 163
	fsub	f1, f9, f0	! block 163
	la	tmp, l.18131
	flw	f0, 0(tmp)	! block 163
	finv	f0, f0	! block 163
	fmul	f0, f7, f0	! block 163
	fadd	f1, f1, f0	! block 163
	la	tmp, l.18133
	flw	f0, 0(tmp)	! block 163
	finv	f0, f0	! block 163
	fmul	f0, f8, f0	! block 163
	fsub	f1, f1, f0	! block 163
	la	tmp, l.18135
	flw	f0, 0(tmp)	! block 163
	finv	f0, f0	! block 163
	fmul	f0, f2, f0	! block 163
	fadd	f0, f1, f0	! block 163
beq_cont.24718:
beq_cont.24714:
	fneg	f13, f0	! block 165
	jal	zero, beq_cont.24712
beq_else.24711:
	la	tmp, l.18125
	flw	f7, 0(tmp)	! block 156
	fless	t0, f0, f7	! block 156
	bne	t0, zero, beq_else.24719
	fsub	f9, f2, f0	! block 166
	la	tmp, l.18127
	flw	f0, 0(tmp)	! block 166
	fless	t0, f9, f0	! block 166
	bne	t0, zero, beq_else.24721
	fsub	f0, f7, f9	! block 168
	fmul	f9, f0, f0	! block 168
	fmul	f8, f9, f9	! block 168
	fmul	f7, f9, f8	! block 168
	fmul	f2, f8, f8	! block 168
	la	tmp, l.18137
	flw	f1, 0(tmp)	! block 168
	la	tmp, l.18138
	flw	f0, 0(tmp)	! block 168
	finv	f0, f0	! block 168
	fmul	f0, f9, f0	! block 168
	fsub	f1, f1, f0	! block 168
	la	tmp, l.18140
	flw	f0, 0(tmp)	! block 168
	finv	f0, f0	! block 168
	fmul	f0, f8, f0	! block 168
	fadd	f1, f1, f0	! block 168
	la	tmp, l.18142
	flw	f0, 0(tmp)	! block 168
	finv	f0, f0	! block 168
	fmul	f0, f7, f0	! block 168
	fsub	f1, f1, f0	! block 168
	la	tmp, l.18144
	flw	f0, 0(tmp)	! block 168
	finv	f0, f0	! block 168
	fmul	f0, f2, f0	! block 168
	fadd	f13, f1, f0	! block 168
	jal	zero, beq_cont.24722
beq_else.24721:
	fmul	f0, f9, f9	! block 169
	fmul	f1, f9, f0	! block 169
	fmul	f7, f0, f1	! block 169
	fmul	f8, f0, f7	! block 169
	fmul	f2, f0, f8	! block 169
	la	tmp, l.18129
	flw	f0, 0(tmp)	! block 169
	finv	f0, f0	! block 169
	fmul	f0, f1, f0	! block 169
	fsub	f1, f9, f0	! block 169
	la	tmp, l.18131
	flw	f0, 0(tmp)	! block 169
	finv	f0, f0	! block 169
	fmul	f0, f7, f0	! block 169
	fadd	f1, f1, f0	! block 169
	la	tmp, l.18133
	flw	f0, 0(tmp)	! block 169
	finv	f0, f0	! block 169
	fmul	f0, f8, f0	! block 169
	fsub	f1, f1, f0	! block 169
	la	tmp, l.18135
	flw	f0, 0(tmp)	! block 169
	finv	f0, f0	! block 169
	fmul	f0, f2, f0	! block 169
	fadd	f13, f1, f0	! block 169
beq_cont.24722:
	jal	zero, beq_cont.24720
beq_else.24719:
	la	tmp, l.18127
	flw	f1, 0(tmp)	! block 167
	fless	t0, f0, f1	! block 167
	bne	t0, zero, beq_else.24723
	fsub	f0, f7, f0	! block 171
	fmul	f9, f0, f0	! block 171
	fmul	f8, f9, f9	! block 171
	fmul	f7, f9, f8	! block 171
	fmul	f2, f8, f8	! block 171
	la	tmp, l.18137
	flw	f1, 0(tmp)	! block 171
	la	tmp, l.18138
	flw	f0, 0(tmp)	! block 171
	finv	f0, f0	! block 171
	fmul	f0, f9, f0	! block 171
	fsub	f1, f1, f0	! block 171
	la	tmp, l.18140
	flw	f0, 0(tmp)	! block 171
	finv	f0, f0	! block 171
	fmul	f0, f8, f0	! block 171
	fadd	f1, f1, f0	! block 171
	la	tmp, l.18142
	flw	f0, 0(tmp)	! block 171
	finv	f0, f0	! block 171
	fmul	f0, f7, f0	! block 171
	fsub	f1, f1, f0	! block 171
	la	tmp, l.18144
	flw	f0, 0(tmp)	! block 171
	finv	f0, f0	! block 171
	fmul	f0, f2, f0	! block 171
	fadd	f13, f1, f0	! block 171
	jal	zero, beq_cont.24724
beq_else.24723:
	fmul	f1, f0, f0	! block 172
	fmul	f8, f0, f1	! block 172
	fmul	f7, f1, f8	! block 172
	fmul	f9, f1, f7	! block 172
	fmul	f2, f1, f9	! block 172
	la	tmp, l.18129
	flw	f1, 0(tmp)	! block 172
	finv	f1, f1	! block 172
	fmul	f1, f8, f1	! block 172
	fsub	f1, f0, f1	! block 172
	la	tmp, l.18131
	flw	f0, 0(tmp)	! block 172
	finv	f0, f0	! block 172
	fmul	f0, f7, f0	! block 172
	fadd	f1, f1, f0	! block 172
	la	tmp, l.18133
	flw	f0, 0(tmp)	! block 172
	finv	f0, f0	! block 172
	fmul	f0, f9, f0	! block 172
	fsub	f1, f1, f0	! block 172
	la	tmp, l.18135
	flw	f0, 0(tmp)	! block 172
	finv	f0, f0	! block 172
	fmul	f0, f2, f0	! block 172
	fadd	f13, f1, f0	! block 172
beq_cont.24724:
beq_cont.24720:
beq_cont.24712:
	fmul	f7, f6, f12	! block 175
	fmul	f8, f4, f5	! block 175
	fmul	f1, f8, f12	! block 175
	fmul	f0, f3, f13	! block 175
	fsub	f11, f1, f0	! block 175
	fmul	f2, f3, f5	! block 175
	fmul	f1, f2, f12	! block 175
	fmul	f0, f4, f13	! block 175
	fadd	f14, f1, f0	! block 175
	fmul	f10, f6, f13	! block 175
	fmul	f1, f8, f13	! block 175
	fmul	f0, f3, f12	! block 175
	fadd	f9, f1, f0	! block 175
	fmul	f1, f2, f13	! block 175
	fmul	f0, f12, f4	! block 175
	fsub	f12, f1, f0	! block 175
	fneg	f5, f5	! block 175
	fmul	f4, f6, f4	! block 175
	fmul	f2, f3, f6	! block 175
	flw	f8, 0(a0)	! block 175
	flw	f6, 4(a0)	! block 175
	flw	f3, 8(a0)	! block 175
	fsqr	f0, f7	! block 175
	fmul	f1, f0, f8	! block 175
	fsqr	f0, f10	! block 175
	fmul	f0, f0, f6	! block 175
	fadd	f1, f1, f0	! block 175
	fsqr	f0, f5	! block 175
	fmul	f0, f0, f3	! block 175
	fadd	f0, f1, f0	! block 175
	fsw	f0, 0(a0)	! block 175
	fsqr	f0, f11	! block 175
	fmul	f1, f0, f8	! block 175
	fsqr	f0, f9	! block 175
	fmul	f0, f0, f6	! block 175
	fadd	f1, f1, f0	! block 175
	fsqr	f0, f4	! block 175
	fmul	f0, f0, f3	! block 175
	fadd	f0, f1, f0	! block 175
	fsw	f0, 4(a0)	! block 175
	fsqr	f0, f14	! block 175
	fmul	f1, f0, f8	! block 175
	fsqr	f0, f12	! block 175
	fmul	f0, f0, f6	! block 175
	fadd	f1, f1, f0	! block 175
	fsqr	f0, f2	! block 175
	fmul	f0, f0, f3	! block 175
	fadd	f0, f1, f0	! block 175
	fsw	f0, 8(a0)	! block 175
	la	tmp, l.18138
	flw	f13, 0(tmp)	! block 175
	fmul	f0, f8, f11	! block 175
	fmul	f1, f0, f14	! block 175
	fmul	f0, f6, f9	! block 175
	fmul	f0, f0, f12	! block 175
	fadd	f1, f1, f0	! block 175
	fmul	f0, f3, f4	! block 175
	fmul	f0, f0, f2	! block 175
	fadd	f0, f1, f0	! block 175
	fmul	f0, f13, f0	! block 175
	fsw	f0, 0(a1)	! block 175
	la	tmp, l.18138
	flw	f13, 0(tmp)	! block 175
	fmul	f0, f8, f7	! block 175
	fmul	f1, f0, f14	! block 175
	fmul	f0, f6, f10	! block 175
	fmul	f0, f0, f12	! block 175
	fadd	f1, f1, f0	! block 175
	fmul	f0, f3, f5	! block 175
	fmul	f0, f0, f2	! block 175
	fadd	f0, f1, f0	! block 175
	fmul	f0, f13, f0	! block 175
	fsw	f0, 4(a1)	! block 175
	la	tmp, l.18138
	flw	f2, 0(tmp)	! block 175
	fmul	f0, f8, f7	! block 175
	fmul	f1, f0, f11	! block 175
	fmul	f0, f6, f10	! block 175
	fmul	f0, f0, f9	! block 175
	fadd	f1, f1, f0	! block 175
	fmul	f0, f3, f5	! block 175
	fmul	f0, f0, f4	! block 175
	fadd	f0, f1, f0	! block 175
	fmul	f0, f2, f0	! block 175
	fsw	f0, 8(a1)	! block 175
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
	bne	s7, t0, beq_else.24725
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
beq_else.24725:
	read_int	s2	! block 3
	read_int	t0	! block 3
	sw	t0, -56(sp)	! block 3
	read_int	s3	! block 3
	li	a0, 3	! block 3
	la	tmp, l.18240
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
	la	tmp, l.18240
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
	la	tmp, l.18240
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
	la	tmp, l.18240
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
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 64	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 64	! block 3
	mv	s5, a0	! block 3
	bne	s3, zero, beq_else.24726
	jal	zero, beq_cont.24727
beq_else.24726:
	read_float	f0	! block 5
	la	tmp, l.18238
	flw	f1, 0(tmp)	! block 5
	fmul	f0, f0, f1	! block 5
	fsw	f0, 0(s5)	! block 5
	read_float	f0	! block 5
	la	tmp, l.18238
	flw	f1, 0(tmp)	! block 5
	fmul	f0, f0, f1	! block 5
	fsw	f0, 4(s5)	! block 5
	read_float	f0	! block 5
	la	tmp, l.18238
	flw	f1, 0(tmp)	! block 5
	fmul	f0, f0, f1	! block 5
	fsw	f0, 8(s5)	! block 5
beq_cont.24727:
	li	t0, 2	! block 6
	bne	s2, t0, beq_else.24728
	li	s8, 1	! block 7
	jal	zero, beq_cont.24729
beq_else.24728:
	mv	s8, s9	! block 8
beq_cont.24729:
	li	a0, 4	! block 9
	la	tmp, l.18240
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
	bne	s2, t0, beq_else.24730
	flw	f1, 0(s0)	! block 10
	fiszero	t0, f1	! block 10
	bne	t0, zero, beq_else.24732
	fiszero	t0, f1	! block 12
	bne	t0, zero, beq_else.24734
	fispos	t0, f1	! block 14
	bne	t0, zero, beq_else.24736
	la	tmp, l.18755
	flw	f0, 0(tmp)	! block 16
	jal	zero, beq_cont.24737
beq_else.24736:
	la	tmp, l.18137
	flw	f0, 0(tmp)	! block 17
beq_cont.24737:
	jal	zero, beq_cont.24735
beq_else.24734:
	la	tmp, l.18240
	flw	f0, 0(tmp)	! block 15
beq_cont.24735:
	fsqr	f1, f1	! block 19
	finv	f1, f1	! block 19
	fmul	f0, f0, f1	! block 19
	jal	zero, beq_cont.24733
beq_else.24732:
	la	tmp, l.18240
	flw	f0, 0(tmp)	! block 13
beq_cont.24733:
	fsw	f0, 0(s0)	! block 20
	flw	f1, 4(s0)	! block 20
	fiszero	t0, f1	! block 20
	bne	t0, zero, beq_else.24738
	fiszero	t0, f1	! block 21
	bne	t0, zero, beq_else.24740
	fispos	t0, f1	! block 23
	bne	t0, zero, beq_else.24742
	la	tmp, l.18755
	flw	f0, 0(tmp)	! block 25
	jal	zero, beq_cont.24743
beq_else.24742:
	la	tmp, l.18137
	flw	f0, 0(tmp)	! block 26
beq_cont.24743:
	jal	zero, beq_cont.24741
beq_else.24740:
	la	tmp, l.18240
	flw	f0, 0(tmp)	! block 24
beq_cont.24741:
	fsqr	f1, f1	! block 28
	finv	f1, f1	! block 28
	fmul	f0, f0, f1	! block 28
	jal	zero, beq_cont.24739
beq_else.24738:
	la	tmp, l.18240
	flw	f0, 0(tmp)	! block 22
beq_cont.24739:
	fsw	f0, 4(s0)	! block 29
	flw	f1, 8(s0)	! block 29
	fiszero	t0, f1	! block 29
	bne	t0, zero, beq_else.24744
	fiszero	t0, f1	! block 30
	bne	t0, zero, beq_else.24746
	fispos	t0, f1	! block 32
	bne	t0, zero, beq_else.24748
	la	tmp, l.18755
	flw	f0, 0(tmp)	! block 34
	jal	zero, beq_cont.24749
beq_else.24748:
	la	tmp, l.18137
	flw	f0, 0(tmp)	! block 35
beq_cont.24749:
	jal	zero, beq_cont.24747
beq_else.24746:
	la	tmp, l.18240
	flw	f0, 0(tmp)	! block 33
beq_cont.24747:
	fsqr	f1, f1	! block 37
	finv	f1, f1	! block 37
	fmul	f0, f0, f1	! block 37
	jal	zero, beq_cont.24745
beq_else.24744:
	la	tmp, l.18240
	flw	f0, 0(tmp)	! block 31
beq_cont.24745:
	fsw	f0, 8(s0)	! block 38
	jal	zero, beq_cont.24731
beq_else.24730:
	li	t0, 2	! block 11
	bne	s2, t0, beq_else.24750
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
	bne	t0, zero, beq_else.24752
	bne	t1, zero, beq_else.24754
	la	tmp, l.18137
	flw	f0, 0(tmp)	! block 43
	finv	f1, f1	! block 43
	fmul	f1, f0, f1	! block 43
	jal	zero, beq_cont.24755
beq_else.24754:
	la	tmp, l.18755
	flw	f0, 0(tmp)	! block 44
	finv	f1, f1	! block 44
	fmul	f1, f0, f1	! block 44
beq_cont.24755:
	jal	zero, beq_cont.24753
beq_else.24752:
	la	tmp, l.18137
	flw	f1, 0(tmp)	! block 42
beq_cont.24753:
	flw	f0, 0(s0)	! block 46
	fmul	f0, f0, f1	! block 46
	fsw	f0, 0(s0)	! block 46
	flw	f0, 4(s0)	! block 46
	fmul	f0, f0, f1	! block 46
	fsw	f0, 4(s0)	! block 46
	flw	f0, 8(s0)	! block 46
	fmul	f0, f0, f1	! block 46
	fsw	f0, 8(s0)	! block 46
	jal	zero, beq_cont.24751
beq_else.24750:
beq_cont.24751:
beq_cont.24731:
	bne	s3, zero, beq_else.24756
	jal	zero, beq_cont.24757
beq_else.24756:
	lw	a6, -48(sp)	! block 50
	mv	a0, s0	! block 50
	mv	a1, s5	! block 50
	subi	sp, sp, 64	! block 50
	sw	ra, 0(sp)	! block 50
	lw	tmp, 0(a6)	! block 50
	jalr	ra, tmp, 0	! block 50
	lw	ra, 0(sp)	! block 50
	addi	sp, sp, 64	! block 50
beq_cont.24757:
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
	bne	s7, a1, beq_else.24758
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
beq_else.24758:
	addi	s0, s6, 1	! block 3
	read_int	s3	! block 3
	li	a1, -1	! block 3
	bne	s3, a1, beq_else.24759
	addi	a0, s0, 1	! block 4
	subi	sp, sp, 40	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, min_caml_create_array	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 40	! block 4
	jal	zero, beq_cont.24760
beq_else.24759:
	addi	s1, s0, 1	! block 5
	read_int	s5	! block 5
	li	a1, -1	! block 5
	bne	s5, a1, beq_else.24761
	addi	a0, s1, 1	! block 6
	subi	sp, sp, 40	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, min_caml_create_array	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 40	! block 6
	jal	zero, beq_cont.24762
beq_else.24761:
	addi	s2, s1, 1	! block 7
	read_int	s4	! block 7
	li	a1, -1	! block 7
	bne	s4, a1, beq_else.24763
	addi	a0, s2, 1	! block 8
	subi	sp, sp, 40	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 40	! block 8
	jal	zero, beq_cont.24764
beq_else.24763:
	addi	a0, s2, 1	! block 9
	subi	sp, sp, 40	! block 9
	sw	ra, 0(sp)	! block 9
	jal	ra, read_net_item.2670	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 40	! block 9
	slli	t0, s2, 2	! block 9
	add	t0, a0, t0	! block 9
	sw	s4, 0(t0)	! block 9
beq_cont.24764:
	slli	t0, s1, 2	! block 10
	add	t0, a0, t0	! block 10
	sw	s5, 0(t0)	! block 10
beq_cont.24762:
	slli	t0, s0, 2	! block 11
	add	t0, a0, t0	! block 11
	sw	s3, 0(t0)	! block 11
beq_cont.24760:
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
	sw	s5, -24(sp)	! block 1
	sw	s6, -28(sp)	! block 1
	sw	s7, -32(sp)	! block 1
	mv	s2, a0	! block 1
	read_int	s0	! block 1
	li	a1, -1	! block 1
	bne	s0, a1, beq_else.24765
	li	a0, 1	! block 2
	subi	sp, sp, 40	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, min_caml_create_array	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 40	! block 2
	mv	s3, a0	! block 2
	jal	zero, beq_cont.24766
beq_else.24765:
	read_int	s3	! block 3
	li	a1, -1	! block 3
	bne	s3, a1, beq_else.24767
	li	a0, 2	! block 4
	subi	sp, sp, 40	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, min_caml_create_array	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 40	! block 4
	jal	zero, beq_cont.24768
beq_else.24767:
	read_int	s1	! block 5
	li	a1, -1	! block 5
	bne	s1, a1, beq_else.24769
	li	a0, 3	! block 6
	subi	sp, sp, 40	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, min_caml_create_array	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 40	! block 6
	jal	zero, beq_cont.24770
beq_else.24769:
	li	a0, 3	! block 7
	subi	sp, sp, 40	! block 7
	sw	ra, 0(sp)	! block 7
	jal	ra, read_net_item.2670	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 40	! block 7
	sw	s1, 8(a0)	! block 7
beq_cont.24770:
	sw	s3, 4(a0)	! block 8
beq_cont.24768:
	sw	s0, 0(a0)	! block 9
	mv	s3, a0	! block 9
beq_cont.24766:
	lw	t0, 0(s3)	! block 10
	li	t1, -1	! block 10
	bne	t0, t1, beq_else.24771
	addi	a0, s2, 1	! block 11
	mv	a1, s3	! block 11
	lw	s0, -4(sp)	! block 11
	lw	s1, -8(sp)	! block 11
	lw	s2, -12(sp)	! block 11
	lw	s3, -16(sp)	! block 11
	lw	s4, -20(sp)	! block 11
	lw	s5, -24(sp)	! block 11
	lw	s6, -28(sp)	! block 11
	lw	s7, -32(sp)	! block 11
	jal	zero, min_caml_create_array	! block 11
beq_else.24771:
	addi	s7, s2, 1	! block 12
	read_int	s1	! block 12
	li	a1, -1	! block 12
	bne	s1, a1, beq_else.24772
	li	a0, 1	! block 13
	subi	sp, sp, 40	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 40	! block 13
	mv	s4, a0	! block 13
	jal	zero, beq_cont.24773
beq_else.24772:
	read_int	s0	! block 14
	li	a1, -1	! block 14
	bne	s0, a1, beq_else.24774
	li	a0, 2	! block 15
	subi	sp, sp, 40	! block 15
	sw	ra, 0(sp)	! block 15
	jal	ra, min_caml_create_array	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 40	! block 15
	jal	zero, beq_cont.24775
beq_else.24774:
	li	a0, 2	! block 16
	subi	sp, sp, 40	! block 16
	sw	ra, 0(sp)	! block 16
	jal	ra, read_net_item.2670	! block 16
	lw	ra, 0(sp)	! block 16
	addi	sp, sp, 40	! block 16
	sw	s0, 4(a0)	! block 16
beq_cont.24775:
	sw	s1, 0(a0)	! block 17
	mv	s4, a0	! block 17
beq_cont.24773:
	lw	t0, 0(s4)	! block 18
	li	t1, -1	! block 18
	bne	t0, t1, beq_else.24776
	addi	a0, s7, 1	! block 19
	mv	a1, s4	! block 19
	subi	sp, sp, 40	! block 19
	sw	ra, 0(sp)	! block 19
	jal	ra, min_caml_create_array	! block 19
	lw	ra, 0(sp)	! block 19
	addi	sp, sp, 40	! block 19
	jal	zero, beq_cont.24777
beq_else.24776:
	addi	s0, s7, 1	! block 20
	read_int	s1	! block 20
	li	a1, -1	! block 20
	bne	s1, a1, beq_else.24778
	li	a0, 1	! block 21
	subi	sp, sp, 40	! block 21
	sw	ra, 0(sp)	! block 21
	jal	ra, min_caml_create_array	! block 21
	lw	ra, 0(sp)	! block 21
	addi	sp, sp, 40	! block 21
	mv	s6, a0	! block 21
	jal	zero, beq_cont.24779
beq_else.24778:
	li	a0, 1	! block 22
	subi	sp, sp, 40	! block 22
	sw	ra, 0(sp)	! block 22
	jal	ra, read_net_item.2670	! block 22
	lw	ra, 0(sp)	! block 22
	addi	sp, sp, 40	! block 22
	sw	s1, 0(a0)	! block 22
	mv	s6, a0	! block 22
beq_cont.24779:
	li	a0, 0	! block 23
	lw	t0, 0(s6)	! block 23
	li	t1, -1	! block 23
	bne	t0, t1, beq_else.24780
	addi	a0, s0, 1	! block 24
	mv	a1, s6	! block 24
	subi	sp, sp, 40	! block 24
	sw	ra, 0(sp)	! block 24
	jal	ra, min_caml_create_array	! block 24
	lw	ra, 0(sp)	! block 24
	addi	sp, sp, 40	! block 24
	jal	zero, beq_cont.24781
beq_else.24780:
	addi	s1, s0, 1	! block 25
	subi	sp, sp, 40	! block 25
	sw	ra, 0(sp)	! block 25
	jal	ra, read_net_item.2670	! block 25
	lw	ra, 0(sp)	! block 25
	addi	sp, sp, 40	! block 25
	mv	s5, a0	! block 25
	lw	t0, 0(s5)	! block 25
	li	t1, -1	! block 25
	bne	t0, t1, beq_else.24782
	addi	a0, s1, 1	! block 26
	mv	a1, s5	! block 26
	subi	sp, sp, 40	! block 26
	sw	ra, 0(sp)	! block 26
	jal	ra, min_caml_create_array	! block 26
	lw	ra, 0(sp)	! block 26
	addi	sp, sp, 40	! block 26
	jal	zero, beq_cont.24783
beq_else.24782:
	addi	a0, s1, 1	! block 27
	subi	sp, sp, 40	! block 27
	sw	ra, 0(sp)	! block 27
	jal	ra, read_or_network.2672	! block 27
	lw	ra, 0(sp)	! block 27
	addi	sp, sp, 40	! block 27
	slli	t0, s1, 2	! block 27
	add	t0, a0, t0	! block 27
	sw	s5, 0(t0)	! block 27
beq_cont.24783:
	slli	t0, s0, 2	! block 28
	add	t0, a0, t0	! block 28
	sw	s6, 0(t0)	! block 28
beq_cont.24781:
	slli	t0, s7, 2	! block 29
	add	t0, a0, t0	! block 29
	sw	s4, 0(t0)	! block 29
beq_cont.24777:
	slli	t0, s2, 2	! block 30
	add	t0, a0, t0	! block 30
	sw	s3, 0(t0)	! block 30
	lw	s0, -4(sp)	! block 30
	lw	s1, -8(sp)	! block 30
	lw	s2, -12(sp)	! block 30
	lw	s3, -16(sp)	! block 30
	lw	s4, -20(sp)	! block 30
	lw	s5, -24(sp)	! block 30
	lw	s6, -28(sp)	! block 30
	lw	s7, -32(sp)	! block 30
	ret
solver_rect.2687:
	lw	t3, 4(a6)	! block 1
	flw	f0, 0(a1)	! block 1
	fiszero	t0, f0	! block 1
	bne	t0, zero, beq_else.24784
	lw	t2, 16(a0)	! block 2
	lw	t1, 24(a0)	! block 2
	flw	f0, 0(a1)	! block 2
	fisneg	t0, f0	! block 2
	xor	t0, t1, t0	! block 2
	flw	f0, 0(t2)	! block 2
	bne	t0, zero, beq_else.24786
	fneg	f0, f0	! block 4
	jal	zero, beq_cont.24787
beq_else.24786:
beq_cont.24787:
	fsub	f1, f0, f8	! block 6
	flw	f0, 0(a1)	! block 6
	finv	f0, f0	! block 6
	fmul	f2, f1, f0	! block 6
	flw	f0, 4(a1)	! block 6
	fmul	f0, f0, f2	! block 6
	fadd	f0, f0, f9	! block 6
	fabs	f1, f0	! block 6
	flw	f0, 4(t2)	! block 6
	fless	t0, f1, f0	! block 6
	bne	t0, zero, beq_else.24788
	li	t0, 0	! block 7
	jal	zero, beq_cont.24789
beq_else.24788:
	flw	f0, 8(a1)	! block 8
	fmul	f0, f0, f2	! block 8
	fadd	f0, f0, f10	! block 8
	fabs	f1, f0	! block 8
	flw	f0, 8(t2)	! block 8
	fless	t0, f1, f0	! block 8
	bne	t0, zero, beq_else.24790
	li	t0, 0	! block 9
	jal	zero, beq_cont.24791
beq_else.24790:
	fsw	f2, 0(t3)	! block 10
	li	t0, 1	! block 10
beq_cont.24791:
beq_cont.24789:
	jal	zero, beq_cont.24785
beq_else.24784:
	li	t0, 0	! block 3
beq_cont.24785:
	bne	t0, zero, beq_else.24792
	flw	f0, 4(a1)	! block 14
	fiszero	t0, f0	! block 14
	bne	t0, zero, beq_else.24793
	lw	t2, 16(a0)	! block 16
	lw	t1, 24(a0)	! block 16
	flw	f0, 4(a1)	! block 16
	fisneg	t0, f0	! block 16
	xor	t0, t1, t0	! block 16
	flw	f0, 4(t2)	! block 16
	bne	t0, zero, beq_else.24795
	fneg	f0, f0	! block 18
	jal	zero, beq_cont.24796
beq_else.24795:
beq_cont.24796:
	fsub	f1, f0, f9	! block 20
	flw	f0, 4(a1)	! block 20
	finv	f0, f0	! block 20
	fmul	f2, f1, f0	! block 20
	flw	f0, 8(a1)	! block 20
	fmul	f0, f0, f2	! block 20
	fadd	f0, f0, f10	! block 20
	fabs	f1, f0	! block 20
	flw	f0, 8(t2)	! block 20
	fless	t0, f1, f0	! block 20
	bne	t0, zero, beq_else.24797
	li	t0, 0	! block 21
	jal	zero, beq_cont.24798
beq_else.24797:
	flw	f0, 0(a1)	! block 22
	fmul	f0, f0, f2	! block 22
	fadd	f0, f0, f8	! block 22
	fabs	f1, f0	! block 22
	flw	f0, 0(t2)	! block 22
	fless	t0, f1, f0	! block 22
	bne	t0, zero, beq_else.24799
	li	t0, 0	! block 23
	jal	zero, beq_cont.24800
beq_else.24799:
	fsw	f2, 0(t3)	! block 24
	li	t0, 1	! block 24
beq_cont.24800:
beq_cont.24798:
	jal	zero, beq_cont.24794
beq_else.24793:
	li	t0, 0	! block 17
beq_cont.24794:
	bne	t0, zero, beq_else.24801
	flw	f0, 8(a1)	! block 28
	fiszero	t0, f0	! block 28
	bne	t0, zero, beq_else.24802
	lw	t2, 16(a0)	! block 30
	lw	t1, 24(a0)	! block 30
	flw	f0, 8(a1)	! block 30
	fisneg	t0, f0	! block 30
	xor	t0, t1, t0	! block 30
	flw	f0, 8(t2)	! block 30
	bne	t0, zero, beq_else.24804
	fneg	f0, f0	! block 32
	jal	zero, beq_cont.24805
beq_else.24804:
beq_cont.24805:
	fsub	f1, f0, f10	! block 34
	flw	f0, 8(a1)	! block 34
	finv	f0, f0	! block 34
	fmul	f2, f1, f0	! block 34
	flw	f0, 0(a1)	! block 34
	fmul	f0, f0, f2	! block 34
	fadd	f0, f0, f8	! block 34
	fabs	f1, f0	! block 34
	flw	f0, 0(t2)	! block 34
	fless	t0, f1, f0	! block 34
	bne	t0, zero, beq_else.24806
	li	t0, 0	! block 35
	jal	zero, beq_cont.24807
beq_else.24806:
	flw	f0, 4(a1)	! block 36
	fmul	f0, f0, f2	! block 36
	fadd	f0, f0, f9	! block 36
	fabs	f1, f0	! block 36
	flw	f0, 4(t2)	! block 36
	fless	t0, f1, f0	! block 36
	bne	t0, zero, beq_else.24808
	li	t0, 0	! block 37
	jal	zero, beq_cont.24809
beq_else.24808:
	fsw	f2, 0(t3)	! block 38
	li	t0, 1	! block 38
beq_cont.24809:
beq_cont.24807:
	jal	zero, beq_cont.24803
beq_else.24802:
	li	t0, 0	! block 31
beq_cont.24803:
	bne	t0, zero, beq_else.24810
	li	a0, 0	! block 42
	ret
beq_else.24810:
	li	a0, 3	! block 43
	ret
beq_else.24801:
	li	a0, 2	! block 29
	ret
beq_else.24792:
	li	a0, 1	! block 15
	ret
solver_second.2712:
	lw	t2, 4(a6)	! block 1
	flw	f3, 0(a1)	! block 1
	flw	f4, 4(a1)	! block 1
	flw	f5, 8(a1)	! block 1
	fsqr	f1, f3	! block 1
	lw	t0, 16(a0)	! block 1
	flw	f0, 0(t0)	! block 1
	fmul	f2, f1, f0	! block 1
	fsqr	f1, f4	! block 1
	lw	t0, 16(a0)	! block 1
	flw	f0, 4(t0)	! block 1
	fmul	f0, f1, f0	! block 1
	fadd	f2, f2, f0	! block 1
	fsqr	f1, f5	! block 1
	lw	t0, 16(a0)	! block 1
	flw	f0, 8(t0)	! block 1
	fmul	f0, f1, f0	! block 1
	fadd	f2, f2, f0	! block 1
	lw	t0, 12(a0)	! block 1
	bne	t0, zero, beq_else.24811
	jal	zero, beq_cont.24812
beq_else.24811:
	fmul	f1, f4, f5	! block 3
	lw	t0, 36(a0)	! block 3
	flw	f0, 0(t0)	! block 3
	fmul	f0, f1, f0	! block 3
	fadd	f2, f0, f2	! block 3
	fmul	f1, f3, f5	! block 3
	lw	t0, 36(a0)	! block 3
	flw	f0, 4(t0)	! block 3
	fmul	f0, f1, f0	! block 3
	fadd	f2, f2, f0	! block 3
	fmul	f1, f3, f4	! block 3
	lw	t0, 36(a0)	! block 3
	flw	f0, 8(t0)	! block 3
	fmul	f0, f1, f0	! block 3
	fadd	f2, f2, f0	! block 3
beq_cont.24812:
	fiszero	t0, f2	! block 4
	bne	t0, zero, beq_else.24813
	flw	f6, 0(a1)	! block 5
	flw	f5, 4(a1)	! block 5
	flw	f7, 8(a1)	! block 5
	fmul	f1, f6, f8	! block 5
	lw	t0, 16(a0)	! block 5
	flw	f0, 0(t0)	! block 5
	fmul	f3, f1, f0	! block 5
	fmul	f1, f5, f9	! block 5
	lw	t0, 16(a0)	! block 5
	flw	f0, 4(t0)	! block 5
	fmul	f0, f1, f0	! block 5
	fadd	f3, f3, f0	! block 5
	fmul	f1, f7, f10	! block 5
	lw	t0, 16(a0)	! block 5
	flw	f0, 8(t0)	! block 5
	fmul	f0, f1, f0	! block 5
	fadd	f1, f3, f0	! block 5
	lw	t0, 12(a0)	! block 5
	bne	t0, zero, beq_else.24814
	jal	zero, beq_cont.24815
beq_else.24814:
	fmul	f3, f7, f9	! block 8
	fmul	f0, f5, f10	! block 8
	fadd	f3, f3, f0	! block 8
	lw	t0, 36(a0)	! block 8
	flw	f0, 0(t0)	! block 8
	fmul	f4, f3, f0	! block 8
	fmul	f3, f6, f10	! block 8
	fmul	f0, f7, f8	! block 8
	fadd	f3, f3, f0	! block 8
	lw	t0, 36(a0)	! block 8
	flw	f0, 4(t0)	! block 8
	fmul	f0, f3, f0	! block 8
	fadd	f4, f4, f0	! block 8
	fmul	f3, f6, f9	! block 8
	fmul	f0, f5, f8	! block 8
	fadd	f3, f3, f0	! block 8
	lw	t0, 36(a0)	! block 8
	flw	f0, 8(t0)	! block 8
	fmul	f0, f3, f0	! block 8
	fadd	f0, f4, f0	! block 8
	fhalf	f0, f0	! block 8
	fadd	f1, f1, f0	! block 8
beq_cont.24815:
	fsqr	f3, f8	! block 9
	lw	t0, 16(a0)	! block 9
	flw	f0, 0(t0)	! block 9
	fmul	f4, f3, f0	! block 9
	fsqr	f3, f9	! block 9
	lw	t0, 16(a0)	! block 9
	flw	f0, 4(t0)	! block 9
	fmul	f0, f3, f0	! block 9
	fadd	f4, f4, f0	! block 9
	fsqr	f3, f10	! block 9
	lw	t0, 16(a0)	! block 9
	flw	f0, 8(t0)	! block 9
	fmul	f0, f3, f0	! block 9
	fadd	f0, f4, f0	! block 9
	lw	t0, 12(a0)	! block 9
	bne	t0, zero, beq_else.24816
	jal	zero, beq_cont.24817
beq_else.24816:
	fmul	f4, f9, f10	! block 11
	lw	t0, 36(a0)	! block 11
	flw	f3, 0(t0)	! block 11
	fmul	f3, f4, f3	! block 11
	fadd	f4, f3, f0	! block 11
	fmul	f3, f8, f10	! block 11
	lw	t0, 36(a0)	! block 11
	flw	f0, 4(t0)	! block 11
	fmul	f0, f3, f0	! block 11
	fadd	f4, f4, f0	! block 11
	fmul	f3, f8, f9	! block 11
	lw	t0, 36(a0)	! block 11
	flw	f0, 8(t0)	! block 11
	fmul	f0, f3, f0	! block 11
	fadd	f0, f4, f0	! block 11
beq_cont.24817:
	lw	t1, 4(a0)	! block 12
	li	t0, 3	! block 12
	bne	t1, t0, beq_else.24818
	la	tmp, l.18137
	flw	f3, 0(tmp)	! block 13
	fsub	f0, f0, f3	! block 13
	jal	zero, beq_cont.24819
beq_else.24818:
beq_cont.24819:
	fsqr	f3, f1	! block 15
	fmul	f0, f2, f0	! block 15
	fsub	f0, f3, f0	! block 15
	fispos	t0, f0	! block 15
	bne	t0, zero, beq_else.24820
	li	a0, 0	! block 16
	ret
beq_else.24820:
	fsqrt	f0, f0	! block 17
	lw	t0, 24(a0)	! block 17
	bne	t0, zero, beq_else.24821
	fneg	f0, f0	! block 18
	jal	zero, beq_cont.24822
beq_else.24821:
beq_cont.24822:
	fsub	f1, f0, f1	! block 20
	finv	f0, f2	! block 20
	fmul	f0, f1, f0	! block 20
	fsw	f0, 0(t2)	! block 20
	li	a0, 1	! block 20
	ret
beq_else.24813:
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
	bne	t0, zero, beq_else.24823
	li	t0, 0	! block 2
	jal	zero, beq_cont.24824
beq_else.24823:
	flw	f0, 8(a1)	! block 3
	fmul	f0, f0, f2	! block 3
	fadd	f0, f0, f10	! block 3
	fabs	f1, f0	! block 3
	lw	t0, 16(a0)	! block 3
	flw	f0, 8(t0)	! block 3
	fless	t0, f1, f0	! block 3
	bne	t0, zero, beq_else.24825
	li	t0, 0	! block 4
	jal	zero, beq_cont.24826
beq_else.24825:
	flw	f0, 4(a2)	! block 5
	fiszero	t0, f0	! block 5
	xori	t0, t0, 1	! block 5
beq_cont.24826:
beq_cont.24824:
	bne	t0, zero, beq_else.24827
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
	bne	t0, zero, beq_else.24828
	li	t0, 0	! block 10
	jal	zero, beq_cont.24829
beq_else.24828:
	flw	f0, 8(a1)	! block 11
	fmul	f0, f0, f2	! block 11
	fadd	f0, f0, f10	! block 11
	fabs	f1, f0	! block 11
	lw	t0, 16(a0)	! block 11
	flw	f0, 8(t0)	! block 11
	fless	t0, f1, f0	! block 11
	bne	t0, zero, beq_else.24830
	li	t0, 0	! block 12
	jal	zero, beq_cont.24831
beq_else.24830:
	flw	f0, 12(a2)	! block 13
	fiszero	t0, f0	! block 13
	xori	t0, t0, 1	! block 13
beq_cont.24831:
beq_cont.24829:
	bne	t0, zero, beq_else.24832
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
	bne	t0, zero, beq_else.24833
	li	t0, 0	! block 18
	jal	zero, beq_cont.24834
beq_else.24833:
	flw	f0, 4(a1)	! block 19
	fmul	f0, f0, f2	! block 19
	fadd	f0, f0, f9	! block 19
	fabs	f1, f0	! block 19
	lw	t0, 16(a0)	! block 19
	flw	f0, 4(t0)	! block 19
	fless	t0, f1, f0	! block 19
	bne	t0, zero, beq_else.24835
	li	t0, 0	! block 20
	jal	zero, beq_cont.24836
beq_else.24835:
	flw	f0, 20(a2)	! block 21
	fiszero	t0, f0	! block 21
	xori	t0, t0, 1	! block 21
beq_cont.24836:
beq_cont.24834:
	bne	t0, zero, beq_else.24837
	li	a0, 0	! block 24
	ret
beq_else.24837:
	fsw	f2, 0(t1)	! block 25
	li	a0, 3	! block 25
	ret
beq_else.24832:
	fsw	f2, 0(t1)	! block 17
	li	a0, 2	! block 17
	ret
beq_else.24827:
	fsw	f2, 0(t1)	! block 9
	li	a0, 1	! block 9
	ret
solver_second_fast.2735:
	lw	t2, 4(a6)	! block 1
	flw	f4, 0(a1)	! block 1
	fiszero	t0, f4	! block 1
	bne	t0, zero, beq_else.24838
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
	bne	t0, zero, beq_else.24839
	jal	zero, beq_cont.24840
beq_else.24839:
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
beq_cont.24840:
	lw	t1, 4(a0)	! block 6
	li	t0, 3	! block 6
	bne	t1, t0, beq_else.24841
	la	tmp, l.18137
	flw	f1, 0(tmp)	! block 7
	fsub	f0, f0, f1	! block 7
	jal	zero, beq_cont.24842
beq_else.24841:
beq_cont.24842:
	fsqr	f1, f3	! block 9
	fmul	f0, f4, f0	! block 9
	fsub	f0, f1, f0	! block 9
	fispos	t0, f0	! block 9
	bne	t0, zero, beq_else.24843
	li	a0, 0	! block 10
	ret
beq_else.24843:
	lw	t0, 24(a0)	! block 11
	bne	t0, zero, beq_else.24844
	fsqrt	f0, f0	! block 12
	fsub	f1, f3, f0	! block 12
	flw	f0, 16(a1)	! block 12
	fmul	f0, f1, f0	! block 12
	fsw	f0, 0(t2)	! block 12
	jal	zero, beq_cont.24845
beq_else.24844:
	fsqrt	f0, f0	! block 13
	fadd	f1, f0, f3	! block 13
	flw	f0, 16(a1)	! block 13
	fmul	f0, f1, f0	! block 13
	fsw	f0, 0(t2)	! block 13
beq_cont.24845:
	li	a0, 1	! block 14
	ret
beq_else.24838:
	li	a0, 0	! block 3
	ret
solver_fast2.2759:
	mv	t1, a6	! block 1
	mv	t0, a0	! block 1
	lw	a6, 12(t1)	! block 1
	lw	t2, 8(t1)	! block 1
	lw	t3, 4(t1)	! block 1
	slli	t1, t0, 2	! block 1
	add	t1, t3, t1	! block 1
	lw	a0, 0(t1)	! block 1
	lw	t1, 40(a0)	! block 1
	flw	f8, 0(t1)	! block 1
	li	t3, 1	! block 1
	flw	f9, 4(t1)	! block 1
	li	t4, 2	! block 1
	flw	f10, 8(t1)	! block 1
	lw	t5, 4(a1)	! block 1
	slli	t0, t0, 2	! block 1
	add	t0, t5, t0	! block 1
	lw	a2, 0(t0)	! block 1
	lw	t0, 4(a0)	! block 1
	bne	t0, t3, beq_else.24846
	lw	a1, 0(a1)	! block 2
	lw	tmp, 0(a6)	! block 2
	jalr	zero, tmp, 0	! block 2
beq_else.24846:
	bne	t0, t4, beq_else.24847
	flw	f0, 0(a2)	! block 4
	fisneg	t0, f0	! block 4
	bne	t0, zero, beq_else.24848
	li	a0, 0	! block 6
	ret
beq_else.24848:
	flw	f1, 0(a2)	! block 7
	flw	f0, 12(t1)	! block 7
	fmul	f0, f1, f0	! block 7
	fsw	f0, 0(t2)	! block 7
	li	a0, 1	! block 7
	ret
beq_else.24847:
	flw	f3, 0(a2)	! block 5
	fiszero	t0, f3	! block 5
	bne	t0, zero, beq_else.24849
	flw	f0, 4(a2)	! block 8
	fmul	f1, f0, f8	! block 8
	flw	f0, 8(a2)	! block 8
	fmul	f0, f0, f9	! block 8
	fadd	f1, f1, f0	! block 8
	flw	f0, 12(a2)	! block 8
	fmul	f0, f0, f10	! block 8
	fadd	f2, f1, f0	! block 8
	flw	f0, 12(t1)	! block 8
	fsqr	f1, f2	! block 8
	fmul	f0, f3, f0	! block 8
	fsub	f0, f1, f0	! block 8
	fispos	t0, f0	! block 8
	bne	t0, zero, beq_else.24850
	li	a0, 0	! block 10
	ret
beq_else.24850:
	lw	t0, 24(a0)	! block 11
	bne	t0, zero, beq_else.24851
	fsqrt	f0, f0	! block 12
	fsub	f1, f2, f0	! block 12
	flw	f0, 16(a2)	! block 12
	fmul	f0, f1, f0	! block 12
	fsw	f0, 0(t2)	! block 12
	jal	zero, beq_cont.24852
beq_else.24851:
	fsqrt	f0, f0	! block 13
	fadd	f1, f0, f2	! block 13
	flw	f0, 16(a2)	! block 13
	fmul	f0, f1, f0	! block 13
	fsw	f0, 0(t2)	! block 13
beq_cont.24852:
	li	a0, 1	! block 14
	ret
beq_else.24849:
	li	a0, 0	! block 9
	ret
setup_rect_table.2762:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	mv	s1, a0	! block 1
	mv	s0, a1	! block 1
	li	a0, 6	! block 1
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	flw	f0, 0(s1)	! block 1
	fiszero	t0, f0	! block 1
	bne	t0, zero, beq_else.24853
	lw	t1, 24(s0)	! block 2
	flw	f0, 0(s1)	! block 2
	fisneg	t0, f0	! block 2
	xor	t0, t1, t0	! block 2
	lw	t1, 16(s0)	! block 2
	flw	f0, 0(t1)	! block 2
	bne	t0, zero, beq_else.24855
	fneg	f0, f0	! block 4
	jal	zero, beq_cont.24856
beq_else.24855:
beq_cont.24856:
	fsw	f0, 0(a0)	! block 6
	la	tmp, l.18137
	flw	f0, 0(tmp)	! block 6
	flw	f1, 0(s1)	! block 6
	finv	f1, f1	! block 6
	fmul	f0, f0, f1	! block 6
	fsw	f0, 4(a0)	! block 6
	jal	zero, beq_cont.24854
beq_else.24853:
	la	tmp, l.18240
	flw	f0, 0(tmp)	! block 3
	fsw	f0, 4(a0)	! block 3
beq_cont.24854:
	flw	f0, 4(s1)	! block 7
	fiszero	t0, f0	! block 7
	bne	t0, zero, beq_else.24857
	lw	t1, 24(s0)	! block 8
	flw	f0, 4(s1)	! block 8
	fisneg	t0, f0	! block 8
	xor	t0, t1, t0	! block 8
	lw	t1, 16(s0)	! block 8
	flw	f0, 4(t1)	! block 8
	bne	t0, zero, beq_else.24859
	fneg	f0, f0	! block 10
	jal	zero, beq_cont.24860
beq_else.24859:
beq_cont.24860:
	fsw	f0, 8(a0)	! block 12
	la	tmp, l.18137
	flw	f0, 0(tmp)	! block 12
	flw	f1, 4(s1)	! block 12
	finv	f1, f1	! block 12
	fmul	f0, f0, f1	! block 12
	fsw	f0, 12(a0)	! block 12
	jal	zero, beq_cont.24858
beq_else.24857:
	la	tmp, l.18240
	flw	f0, 0(tmp)	! block 9
	fsw	f0, 12(a0)	! block 9
beq_cont.24858:
	flw	f0, 8(s1)	! block 13
	fiszero	t0, f0	! block 13
	bne	t0, zero, beq_else.24861
	lw	t1, 24(s0)	! block 14
	flw	f0, 8(s1)	! block 14
	fisneg	t0, f0	! block 14
	xor	t0, t1, t0	! block 14
	lw	t1, 16(s0)	! block 14
	flw	f0, 8(t1)	! block 14
	bne	t0, zero, beq_else.24863
	fneg	f0, f0	! block 16
	jal	zero, beq_cont.24864
beq_else.24863:
beq_cont.24864:
	fsw	f0, 16(a0)	! block 18
	la	tmp, l.18137
	flw	f0, 0(tmp)	! block 18
	flw	f1, 8(s1)	! block 18
	finv	f1, f1	! block 18
	fmul	f0, f0, f1	! block 18
	fsw	f0, 20(a0)	! block 18
	jal	zero, beq_cont.24862
beq_else.24861:
	la	tmp, l.18240
	flw	f0, 0(tmp)	! block 15
	fsw	f0, 20(a0)	! block 15
beq_cont.24862:
	lw	s0, -4(sp)	! block 19
	lw	s1, -8(sp)	! block 19
	ret
setup_surface_table.2765:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	mv	s1, a0	! block 1
	mv	s0, a1	! block 1
	li	a0, 4	! block 1
	la	tmp, l.18240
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
	bne	t0, zero, beq_else.24865
	la	tmp, l.18240
	flw	f0, 0(tmp)	! block 2
	fsw	f0, 0(a0)	! block 2
	jal	zero, beq_cont.24866
beq_else.24865:
	la	tmp, l.18755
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
beq_cont.24866:
	lw	s0, -4(sp)	! block 4
	lw	s1, -8(sp)	! block 4
	ret
setup_second_table.2768:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	mv	s1, a0	! block 1
	mv	s0, a1	! block 1
	li	a0, 5	! block 1
	la	tmp, l.18240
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
	bne	t0, zero, beq_else.24867
	jal	zero, beq_cont.24868
beq_else.24867:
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
beq_cont.24868:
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
	bne	t0, zero, beq_else.24869
	fsw	f6, 4(a0)	! block 5
	fsw	f4, 8(a0)	! block 5
	fsw	f5, 12(a0)	! block 5
	jal	zero, beq_cont.24870
beq_else.24869:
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
beq_cont.24870:
	fiszero	t0, f0	! block 7
	bne	t0, zero, beq_else.24871
	la	tmp, l.18137
	flw	f1, 0(tmp)	! block 8
	finv	f0, f0	! block 8
	fmul	f0, f1, f0	! block 8
	fsw	f0, 16(a0)	! block 8
	jal	zero, beq_cont.24872
beq_else.24871:
beq_cont.24872:
	lw	s0, -4(sp)	! block 10
	lw	s1, -8(sp)	! block 10
	ret
setup_startp_constants.2776:
	lw	t1, 4(a6)	! block 1
loop.19029:
	blt	a1, zero, bge_else.24873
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
	bne	t3, t0, beq_else.24874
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
	jal	zero, beq_cont.24875
beq_else.24874:
	blt	t0, t3, bge_else.24876
	jal	zero, bge_cont.24877
bge_else.24876:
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
	bne	t0, zero, beq_else.24878
	jal	zero, beq_cont.24879
beq_else.24878:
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
beq_cont.24879:
	li	t0, 3	! block 11
	bne	t3, t0, beq_else.24880
	la	tmp, l.18137
	flw	f1, 0(tmp)	! block 12
	fsub	f0, f0, f1	! block 12
	jal	zero, beq_cont.24881
beq_else.24880:
beq_cont.24881:
	fsw	f0, 12(t2)	! block 14
bge_cont.24877:
beq_cont.24875:
	subi	a1, a1, 1	! block 16
	beq zero, zero, 	loop.19029
bge_else.24873:
	ret
is_outside.2796:
	lw	t0, 20(a0)	! block 1
	flw	f0, 0(t0)	! block 1
	fsub	f3, f8, f0	! block 1
	lw	t0, 20(a0)	! block 1
	li	t2, 1	! block 1
	flw	f0, 4(t0)	! block 1
	fsub	f4, f9, f0	! block 1
	lw	t0, 20(a0)	! block 1
	li	t1, 2	! block 1
	flw	f0, 8(t0)	! block 1
	fsub	f5, f10, f0	! block 1
	lw	t0, 4(a0)	! block 1
	bne	t0, t2, beq_else.24882
	fabs	f1, f3	! block 2
	lw	t0, 16(a0)	! block 2
	flw	f0, 0(t0)	! block 2
	fless	t0, f1, f0	! block 2
	bne	t0, zero, beq_else.24883
	li	t0, 0	! block 4
	jal	zero, beq_cont.24884
beq_else.24883:
	fabs	f1, f4	! block 5
	lw	t0, 16(a0)	! block 5
	flw	f0, 4(t0)	! block 5
	fless	t0, f1, f0	! block 5
	bne	t0, zero, beq_else.24885
	li	t0, 0	! block 6
	jal	zero, beq_cont.24886
beq_else.24885:
	fabs	f1, f5	! block 7
	lw	t0, 16(a0)	! block 7
	flw	f0, 8(t0)	! block 7
	fless	t0, f1, f0	! block 7
beq_cont.24886:
beq_cont.24884:
	bne	t0, zero, beq_else.24887
	lw	t0, 24(a0)	! block 10
	xori	a0, t0, 1	! block 10
	ret
beq_else.24887:
	lw	a0, 24(a0)	! block 11
	ret
beq_else.24882:
	bne	t0, t1, beq_else.24888
	lw	t0, 16(a0)	! block 12
	flw	f0, 0(t0)	! block 12
	fmul	f1, f0, f3	! block 12
	flw	f0, 4(t0)	! block 12
	fmul	f0, f0, f4	! block 12
	fadd	f1, f1, f0	! block 12
	flw	f0, 8(t0)	! block 12
	fmul	f0, f0, f5	! block 12
	fadd	f0, f1, f0	! block 12
	lw	t1, 24(a0)	! block 12
	fisneg	t0, f0	! block 12
	xor	t0, t1, t0	! block 12
	xori	a0, t0, 1	! block 12
	ret
beq_else.24888:
	fsqr	f1, f3	! block 13
	lw	t0, 16(a0)	! block 13
	flw	f0, 0(t0)	! block 13
	fmul	f2, f1, f0	! block 13
	fsqr	f1, f4	! block 13
	lw	t0, 16(a0)	! block 13
	flw	f0, 4(t0)	! block 13
	fmul	f0, f1, f0	! block 13
	fadd	f2, f2, f0	! block 13
	fsqr	f1, f5	! block 13
	lw	t0, 16(a0)	! block 13
	flw	f0, 8(t0)	! block 13
	fmul	f0, f1, f0	! block 13
	fadd	f0, f2, f0	! block 13
	lw	t0, 12(a0)	! block 13
	bne	t0, zero, beq_else.24889
	jal	zero, beq_cont.24890
beq_else.24889:
	fmul	f2, f4, f5	! block 15
	lw	t0, 36(a0)	! block 15
	flw	f1, 0(t0)	! block 15
	fmul	f1, f2, f1	! block 15
	fadd	f2, f1, f0	! block 15
	fmul	f1, f3, f5	! block 15
	lw	t0, 36(a0)	! block 15
	flw	f0, 4(t0)	! block 15
	fmul	f0, f1, f0	! block 15
	fadd	f2, f2, f0	! block 15
	fmul	f1, f3, f4	! block 15
	lw	t0, 36(a0)	! block 15
	flw	f0, 8(t0)	! block 15
	fmul	f0, f1, f0	! block 15
	fadd	f0, f2, f0	! block 15
beq_cont.24890:
	lw	t1, 4(a0)	! block 16
	li	t0, 3	! block 16
	bne	t1, t0, beq_else.24891
	la	tmp, l.18137
	flw	f1, 0(tmp)	! block 17
	fsub	f0, f0, f1	! block 17
	jal	zero, beq_cont.24892
beq_else.24891:
beq_cont.24892:
	lw	t1, 24(a0)	! block 19
	fisneg	t0, f0	! block 19
	xor	t0, t1, t0	! block 19
	xori	a0, t0, 1	! block 19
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
loop.19074:
	slli	t0, s2, 2	! block 2
	add	t0, s0, t0	! block 2
	lw	s1, 0(t0)	! block 2
	li	t0, -1	! block 2
	bne	s1, t0, beq_else.24893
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
beq_else.24893:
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
	bne	t0, t1, beq_else.24894
	lw	a6, -52(sp)	! block 5
	lw	a1, -44(sp)	! block 5
	subi	sp, sp, 64	! block 5
	sw	ra, 0(sp)	! block 5
	lw	tmp, 0(a6)	! block 5
	jalr	ra, tmp, 0	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 64	! block 5
	jal	zero, beq_cont.24895
beq_else.24894:
	bne	t0, t2, beq_else.24896
	flw	f0, 0(a2)	! block 7
	fisneg	t0, f0	! block 7
	bne	t0, zero, beq_else.24898
	li	a0, 0	! block 9
	jal	zero, beq_cont.24899
beq_else.24898:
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
beq_cont.24899:
	jal	zero, beq_cont.24897
beq_else.24896:
	lw	a6, -48(sp)	! block 8
	mv	a1, a2	! block 8
	subi	sp, sp, 64	! block 8
	sw	ra, 0(sp)	! block 8
	lw	tmp, 0(a6)	! block 8
	jalr	ra, tmp, 0	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 64	! block 8
beq_cont.24897:
beq_cont.24895:
	lw	t0, -56(sp)	! block 13
	flw	f1, 0(t0)	! block 13
	bne	a0, zero, beq_else.24900
	li	t0, 0	! block 14
	jal	zero, beq_cont.24901
beq_else.24900:
	la	tmp, l.19101
	flw	f0, 0(tmp)	! block 15
	fless	t0, f1, f0	! block 15
beq_cont.24901:
	bne	t0, zero, beq_else.24902
	slli	t0, s1, 2	! block 17
	add	t0, s5, t0	! block 17
	lw	t0, 0(t0)	! block 17
	lw	t0, 24(t0)	! block 17
	bne	t0, zero, beq_else.24903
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
beq_else.24903:
	addi	t1, s2, 1	! block 20
	mv	t0, s0	! block 20
	mv	s2, t1	! block 20
	mv	s0, t0	! block 20
	beq zero, zero, 	loop.19074
beq_else.24902:
	la	tmp, l.19102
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
loop.19109:
	slli	t0, s6, 2	! block 21
	add	t0, s1, t0	! block 21
	lw	t1, 0(t0)	! block 21
	li	t0, -1	! block 21
	bne	t1, t0, beq_else.24904
	li	t0, 1	! block 22
	jal	zero, beq_cont.24905
beq_else.24904:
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
	bne	a0, zero, beq_else.24906
	addi	t1, s6, 1	! block 24
	mv	t0, s1	! block 24
	mv	s6, t1	! block 24
	mv	s1, t0	! block 24
	beq zero, zero, 	loop.19109
	jal	zero, beq_cont.24907
beq_else.24906:
	li	t0, 0	! block 25
beq_cont.24907:
beq_cont.24905:
	bne	t0, zero, beq_else.24908
	addi	t1, s2, 1	! block 29
	mv	t0, s0	! block 29
	mv	s2, t1	! block 29
	mv	s0, t0	! block 29
	beq zero, zero, 	loop.19074
beq_else.24908:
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
loop.19126:
	slli	t0, s2, 2	! block 2
	add	t0, s5, t0	! block 2
	lw	s0, 0(t0)	! block 2
	lw	t3, 0(s0)	! block 2
	li	t0, -1	! block 2
	bne	t3, t0, beq_else.24909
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
beq_else.24909:
	li	t0, 99	! block 4
	bne	t3, t0, beq_else.24910
	li	t0, 1	! block 5
	jal	zero, beq_cont.24911
beq_else.24910:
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
	bne	t0, t1, beq_else.24912
	lw	a6, -52(sp)	! block 7
	lw	a1, -44(sp)	! block 7
	subi	sp, sp, 64	! block 7
	sw	ra, 0(sp)	! block 7
	lw	tmp, 0(a6)	! block 7
	jalr	ra, tmp, 0	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 64	! block 7
	jal	zero, beq_cont.24913
beq_else.24912:
	bne	t0, t2, beq_else.24914
	flw	f0, 0(a2)	! block 9
	fisneg	t0, f0	! block 9
	bne	t0, zero, beq_else.24916
	li	a0, 0	! block 11
	jal	zero, beq_cont.24917
beq_else.24916:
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
beq_cont.24917:
	jal	zero, beq_cont.24915
beq_else.24914:
	lw	a6, -48(sp)	! block 10
	mv	a1, a2	! block 10
	subi	sp, sp, 64	! block 10
	sw	ra, 0(sp)	! block 10
	lw	tmp, 0(a6)	! block 10
	jalr	ra, tmp, 0	! block 10
	lw	ra, 0(sp)	! block 10
	addi	sp, sp, 64	! block 10
beq_cont.24915:
beq_cont.24913:
	bne	a0, zero, beq_else.24918
	li	t0, 0	! block 16
	jal	zero, beq_cont.24919
beq_else.24918:
	flw	f0, 0(s6)	! block 17
	la	tmp, l.19154
	flw	f1, 0(tmp)	! block 17
	fless	t0, f0, f1	! block 17
	li	s7, 0	! block 17
	bne	t0, zero, beq_else.24920
	li	t0, 0	! block 18
	jal	zero, beq_cont.24921
beq_else.24920:
	li	s3, 1	! block 19
	mv	s4, s0	! block 19
loop.19155:
	slli	t0, s3, 2	! block 20
	add	t0, s4, t0	! block 20
	lw	t1, 0(t0)	! block 20
	li	t0, -1	! block 20
	bne	t1, t0, beq_else.24922
	li	t0, 0	! block 21
	jal	zero, beq_cont.24923
beq_else.24922:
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
	bne	a0, zero, beq_else.24924
	addi	t1, s3, 1	! block 23
	mv	t0, s4	! block 23
	mv	s3, t1	! block 23
	mv	s4, t0	! block 23
	beq zero, zero, 	loop.19155
	jal	zero, beq_cont.24925
beq_else.24924:
	li	t0, 1	! block 24
beq_cont.24925:
beq_cont.24923:
	bne	t0, zero, beq_else.24926
	li	t0, 0	! block 28
	jal	zero, beq_cont.24927
beq_else.24926:
	li	t0, 1	! block 29
beq_cont.24927:
beq_cont.24921:
beq_cont.24919:
beq_cont.24911:
	li	s3, 0	! block 33
	bne	t0, zero, beq_else.24928
	addi	t1, s2, 1	! block 34
	mv	t0, s5	! block 34
	mv	s2, t1	! block 34
	mv	s5, t0	! block 34
	beq zero, zero, 	loop.19126
beq_else.24928:
	li	s4, 1	! block 35
loop.19162:
	slli	t0, s4, 2	! block 36
	add	t0, s0, t0	! block 36
	lw	t1, 0(t0)	! block 36
	li	t0, -1	! block 36
	bne	t1, t0, beq_else.24929
	li	t0, 0	! block 37
	jal	zero, beq_cont.24930
beq_else.24929:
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
	bne	a0, zero, beq_else.24931
	addi	t1, s4, 1	! block 39
	mv	t0, s0	! block 39
	mv	s4, t1	! block 39
	mv	s0, t0	! block 39
	beq zero, zero, 	loop.19162
	jal	zero, beq_cont.24932
beq_else.24931:
	li	t0, 1	! block 40
beq_cont.24932:
beq_cont.24930:
	bne	t0, zero, beq_else.24933
	addi	t1, s2, 1	! block 44
	mv	t0, s5	! block 44
	mv	s2, t1	! block 44
	mv	s5, t0	! block 44
	beq zero, zero, 	loop.19126
beq_else.24933:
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
	lw	s10, 36(a6)	! block 1
	lw	s5, 32(a6)	! block 1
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
	mv	s2, a0	! block 1
	mv	s1, a1	! block 1
	mv	s0, a2	! block 1
loop.19173:
	slli	t0, s2, 2	! block 2
	add	t0, s1, t0	! block 2
	lw	s3, 0(t0)	! block 2
	li	t0, -1	! block 2
	bne	s3, t0, beq_else.24934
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
beq_else.24934:
	slli	t0, s3, 2	! block 4
	add	t0, s8, t0	! block 4
	lw	a0, 0(t0)	! block 4
	flw	f0, 0(s5)	! block 4
	lw	t0, 20(a0)	! block 4
	flw	f1, 0(t0)	! block 4
	fsub	f8, f0, f1	! block 4
	li	t0, 1	! block 4
	flw	f0, 4(s5)	! block 4
	lw	t1, 20(a0)	! block 4
	flw	f1, 4(t1)	! block 4
	fsub	f9, f0, f1	! block 4
	li	t1, 2	! block 4
	flw	f0, 8(s5)	! block 4
	lw	t2, 20(a0)	! block 4
	flw	f1, 8(t2)	! block 4
	fsub	f10, f0, f1	! block 4
	lw	t2, 4(a0)	! block 4
	bne	t2, t0, beq_else.24935
	lw	a6, -80(sp)	! block 5
	mv	a1, s0	! block 5
	subi	sp, sp, 96	! block 5
	sw	ra, 0(sp)	! block 5
	lw	tmp, 0(a6)	! block 5
	jalr	ra, tmp, 0	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 96	! block 5
	mv	s6, a0	! block 5
	jal	zero, beq_cont.24936
beq_else.24935:
	bne	t2, t1, beq_else.24937
	lw	t1, 16(a0)	! block 7
	flw	f0, 0(s0)	! block 7
	flw	f1, 0(t1)	! block 7
	fmul	f0, f0, f1	! block 7
	flw	f1, 4(s0)	! block 7
	flw	f2, 4(t1)	! block 7
	fmul	f1, f1, f2	! block 7
	fadd	f0, f0, f1	! block 7
	flw	f1, 8(s0)	! block 7
	flw	f2, 8(t1)	! block 7
	fmul	f1, f1, f2	! block 7
	fadd	f2, f0, f1	! block 7
	fispos	t0, f2	! block 7
	bne	t0, zero, beq_else.24939
	li	s6, 0	! block 9
	jal	zero, beq_cont.24940
beq_else.24939:
	flw	f0, 0(t1)	! block 10
	fmul	f0, f0, f8	! block 10
	flw	f1, 4(t1)	! block 10
	fmul	f1, f1, f9	! block 10
	fadd	f0, f0, f1	! block 10
	flw	f1, 8(t1)	! block 10
	fmul	f1, f1, f10	! block 10
	fadd	f0, f0, f1	! block 10
	fneg	f0, f0	! block 10
	finv	f1, f2	! block 10
	fmul	f0, f0, f1	! block 10
	lw	t0, -84(sp)	! block 10
	fsw	f0, 0(t0)	! block 10
	li	s6, 1	! block 10
beq_cont.24940:
	jal	zero, beq_cont.24938
beq_else.24937:
	lw	a6, -76(sp)	! block 8
	mv	a1, s0	! block 8
	subi	sp, sp, 96	! block 8
	sw	ra, 0(sp)	! block 8
	lw	tmp, 0(a6)	! block 8
	jalr	ra, tmp, 0	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 96	! block 8
	mv	s6, a0	! block 8
beq_cont.24938:
beq_cont.24936:
	bne	s6, zero, beq_else.24941
	slli	t0, s3, 2	! block 14
	add	t0, s8, t0	! block 14
	lw	t0, 0(t0)	! block 14
	lw	t0, 24(t0)	! block 14
	bne	t0, zero, beq_else.24942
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
beq_else.24942:
	addi	t2, s2, 1	! block 17
	mv	t1, s1	! block 17
	mv	t0, s0	! block 17
	mv	s2, t2	! block 17
	mv	s1, t1	! block 17
	mv	s0, t0	! block 17
	beq zero, zero, 	loop.19173
beq_else.24941:
	lw	t0, -84(sp)	! block 15
	flw	f1, 0(t0)	! block 15
	la	tmp, l.18240
	flw	f0, 0(tmp)	! block 15
	fless	t0, f0, f1	! block 15
	bne	t0, zero, beq_else.24943
	jal	zero, beq_cont.24944
beq_else.24943:
	flw	f0, 0(s10)	! block 19
	fless	t0, f1, f0	! block 19
	bne	t0, zero, beq_else.24945
	jal	zero, beq_cont.24946
beq_else.24945:
	la	tmp, l.19102
	flw	f0, 0(tmp)	! block 21
	fadd	f26, f0, f1	! block 21
	flw	f0, 0(s0)	! block 21
	fmul	f0, f0, f26	! block 21
	flw	f1, 0(s5)	! block 21
	fadd	f23, f0, f1	! block 21
	flw	f0, 4(s0)	! block 21
	fmul	f0, f0, f26	! block 21
	flw	f1, 4(s5)	! block 21
	fadd	f24, f0, f1	! block 21
	flw	f0, 8(s0)	! block 21
	fmul	f0, f0, f26	! block 21
	flw	f1, 8(s5)	! block 21
	fadd	f25, f0, f1	! block 21
	li	s4, 0	! block 21
	mv	s7, s1	! block 21
	fmv	f22, f23	! block 21
	fmv	f21, f24	! block 21
	fmv	f20, f25	! block 21
loop.19211:
	slli	t0, s4, 2	! block 22
	add	t0, s7, t0	! block 22
	lw	t1, 0(t0)	! block 22
	li	t0, -1	! block 22
	bne	t1, t0, beq_else.24947
	li	t0, 1	! block 23
	jal	zero, beq_cont.24948
beq_else.24947:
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
	bne	a0, zero, beq_else.24949
	addi	t1, s4, 1	! block 25
	mv	t0, s7	! block 25
	mv	s4, t1	! block 25
	mv	s7, t0	! block 25
	beq zero, zero, 	loop.19211
	jal	zero, beq_cont.24950
beq_else.24949:
	li	t0, 0	! block 26
beq_cont.24950:
beq_cont.24948:
	bne	t0, zero, beq_else.24951
	jal	zero, beq_cont.24952
beq_else.24951:
	fsw	f26, 0(s10)	! block 31
	fsw	f23, 0(s9)	! block 31
	fsw	f24, 4(s9)	! block 31
	fsw	f25, 8(s9)	! block 31
	lw	t0, -92(sp)	! block 31
	sw	s3, 0(t0)	! block 31
	lw	t0, -88(sp)	! block 31
	sw	s6, 0(t0)	! block 31
beq_cont.24952:
beq_cont.24946:
beq_cont.24944:
	addi	t2, s2, 1	! block 34
	mv	t1, s1	! block 34
	mv	t0, s0	! block 34
	mv	s2, t2	! block 34
	mv	s1, t1	! block 34
	mv	s0, t0	! block 34
	beq zero, zero, 	loop.19173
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
	lw	t0, 32(a6)	! block 1
	sw	t0, -48(sp)	! block 1
	lw	s6, 28(a6)	! block 1
	lw	t0, 24(a6)	! block 1
	sw	t0, -52(sp)	! block 1
	lw	t0, 20(a6)	! block 1
	sw	t0, -56(sp)	! block 1
	lw	s9, 16(a6)	! block 1
	lw	s10, 12(a6)	! block 1
	lw	t0, 8(a6)	! block 1
	sw	t0, -60(sp)	! block 1
	lw	t0, 4(a6)	! block 1
	sw	t0, -64(sp)	! block 1
	mv	s2, a0	! block 1
	mv	s5, a1	! block 1
	mv	s0, a2	! block 1
loop.19236:
	slli	t0, s2, 2	! block 2
	add	t0, s5, t0	! block 2
	lw	s1, 0(t0)	! block 2
	li	s8, 0	! block 2
	lw	t1, 0(s1)	! block 2
	li	s7, -1	! block 2
	bne	t1, s7, beq_else.24953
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
beq_else.24953:
	li	t0, 99	! block 4
	bne	t1, t0, beq_else.24954
	li	s3, 1	! block 5
	mv	s4, s1	! block 5
	mv	s1, s0	! block 5
loop.19278:
	slli	t0, s3, 2	! block 7
	add	t0, s4, t0	! block 7
	lw	t0, 0(t0)	! block 7
	bne	t0, s7, beq_else.24956
	jal	zero, beq_cont.24957
beq_else.24956:
	slli	t1, t0, 2	! block 9
	lw	t0, -64(sp)	! block 9
	add	t0, t0, t1	! block 9
	lw	a1, 0(t0)	! block 9
	mv	a6, s10	! block 9
	mv	a0, s8	! block 9
	mv	a2, s1	! block 9
	subi	sp, sp, 72	! block 9
	sw	ra, 0(sp)	! block 9
	lw	tmp, 0(a6)	! block 9
	jalr	ra, tmp, 0	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 72	! block 9
	addi	t2, s3, 1	! block 9
	mv	t1, s4	! block 9
	mv	t0, s1	! block 9
	mv	s3, t2	! block 9
	mv	s4, t1	! block 9
	mv	s1, t0	! block 9
	beq zero, zero, 	loop.19278
beq_cont.24957:
	jal	zero, beq_cont.24955
beq_else.24954:
	slli	t1, t1, 2	! block 6
	lw	t0, -60(sp)	! block 6
	add	t0, t0, t1	! block 6
	lw	a0, 0(t0)	! block 6
	flw	f0, 0(s6)	! block 6
	lw	t0, 20(a0)	! block 6
	flw	f1, 0(t0)	! block 6
	fsub	f8, f0, f1	! block 6
	li	t0, 1	! block 6
	flw	f0, 4(s6)	! block 6
	lw	t1, 20(a0)	! block 6
	flw	f1, 4(t1)	! block 6
	fsub	f9, f0, f1	! block 6
	li	t1, 2	! block 6
	flw	f0, 8(s6)	! block 6
	lw	t2, 20(a0)	! block 6
	flw	f1, 8(t2)	! block 6
	fsub	f10, f0, f1	! block 6
	lw	t2, 4(a0)	! block 6
	bne	t2, t0, beq_else.24958
	lw	a6, -56(sp)	! block 12
	mv	a1, s0	! block 12
	subi	sp, sp, 72	! block 12
	sw	ra, 0(sp)	! block 12
	lw	tmp, 0(a6)	! block 12
	jalr	ra, tmp, 0	! block 12
	lw	ra, 0(sp)	! block 12
	addi	sp, sp, 72	! block 12
	jal	zero, beq_cont.24959
beq_else.24958:
	bne	t2, t1, beq_else.24960
	lw	t1, 16(a0)	! block 14
	flw	f0, 0(s0)	! block 14
	flw	f1, 0(t1)	! block 14
	fmul	f0, f0, f1	! block 14
	flw	f1, 4(s0)	! block 14
	flw	f2, 4(t1)	! block 14
	fmul	f1, f1, f2	! block 14
	fadd	f0, f0, f1	! block 14
	flw	f1, 8(s0)	! block 14
	flw	f2, 8(t1)	! block 14
	fmul	f1, f1, f2	! block 14
	fadd	f2, f0, f1	! block 14
	fispos	t0, f2	! block 14
	bne	t0, zero, beq_else.24962
	li	a0, 0	! block 16
	jal	zero, beq_cont.24963
beq_else.24962:
	flw	f0, 0(t1)	! block 17
	fmul	f0, f0, f8	! block 17
	flw	f1, 4(t1)	! block 17
	fmul	f1, f1, f9	! block 17
	fadd	f0, f0, f1	! block 17
	flw	f1, 8(t1)	! block 17
	fmul	f1, f1, f10	! block 17
	fadd	f0, f0, f1	! block 17
	fneg	f0, f0	! block 17
	finv	f1, f2	! block 17
	fmul	f0, f0, f1	! block 17
	fsw	f0, 0(s9)	! block 17
	li	a0, 1	! block 17
beq_cont.24963:
	jal	zero, beq_cont.24961
beq_else.24960:
	lw	a6, -52(sp)	! block 15
	mv	a1, s0	! block 15
	subi	sp, sp, 72	! block 15
	sw	ra, 0(sp)	! block 15
	lw	tmp, 0(a6)	! block 15
	jalr	ra, tmp, 0	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 72	! block 15
beq_cont.24961:
beq_cont.24959:
	bne	a0, zero, beq_else.24964
	jal	zero, beq_cont.24965
beq_else.24964:
	flw	f1, 0(s9)	! block 22
	lw	t0, -48(sp)	! block 22
	flw	f0, 0(t0)	! block 22
	fless	t0, f1, f0	! block 22
	li	s7, 0	! block 22
	bne	t0, zero, beq_else.24966
	jal	zero, beq_cont.24967
beq_else.24966:
	li	s3, 1	! block 24
	mv	s4, s0	! block 24
loop.19269:
	slli	t0, s3, 2	! block 25
	add	t0, s1, t0	! block 25
	lw	t1, 0(t0)	! block 25
	li	t0, -1	! block 25
	bne	t1, t0, beq_else.24968
	jal	zero, beq_cont.24969
beq_else.24968:
	slli	t1, t1, 2	! block 27
	lw	t0, -64(sp)	! block 27
	add	t0, t0, t1	! block 27
	lw	a1, 0(t0)	! block 27
	mv	a6, s10	! block 27
	mv	a0, s7	! block 27
	mv	a2, s4	! block 27
	subi	sp, sp, 72	! block 27
	sw	ra, 0(sp)	! block 27
	lw	tmp, 0(a6)	! block 27
	jalr	ra, tmp, 0	! block 27
	lw	ra, 0(sp)	! block 27
	addi	sp, sp, 72	! block 27
	addi	t2, s3, 1	! block 27
	mv	t1, s1	! block 27
	mv	t0, s4	! block 27
	mv	s3, t2	! block 27
	mv	s1, t1	! block 27
	mv	s4, t0	! block 27
	beq zero, zero, 	loop.19269
beq_cont.24969:
beq_cont.24967:
beq_cont.24965:
beq_cont.24955:
	addi	t2, s2, 1	! block 32
	mv	t1, s5	! block 32
	mv	t0, s0	! block 32
	mv	s2, t2	! block 32
	mv	s5, t1	! block 32
	mv	s0, t0	! block 32
	beq zero, zero, 	loop.19236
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
	lw	t0, 32(a6)	! block 1
	sw	t0, -76(sp)	! block 1
	lw	s8, 28(a6)	! block 1
	lw	t0, 24(a6)	! block 1
	sw	t0, -80(sp)	! block 1
	lw	s5, 20(a6)	! block 1
	lw	s9, 16(a6)	! block 1
	lw	t0, 12(a6)	! block 1
	sw	t0, -84(sp)	! block 1
	lw	s10, 8(a6)	! block 1
	lw	t0, 4(a6)	! block 1
	sw	t0, -88(sp)	! block 1
	mv	s2, a0	! block 1
	mv	s0, a1	! block 1
	mv	s1, a2	! block 1
loop.19290:
	lw	s4, 0(s1)	! block 2
	slli	t0, s2, 2	! block 2
	add	t0, s0, t0	! block 2
	lw	s3, 0(t0)	! block 2
	li	t0, -1	! block 2
	bne	s3, t0, beq_else.24970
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
beq_else.24970:
	slli	t0, s3, 2	! block 4
	add	t0, s9, t0	! block 4
	lw	a0, 0(t0)	! block 4
	lw	t3, 40(a0)	! block 4
	flw	f8, 0(t3)	! block 4
	li	t0, 1	! block 4
	flw	f9, 4(t3)	! block 4
	li	t1, 2	! block 4
	flw	f10, 8(t3)	! block 4
	lw	t2, 4(s1)	! block 4
	slli	t4, s3, 2	! block 4
	add	t2, t2, t4	! block 4
	lw	a2, 0(t2)	! block 4
	lw	t2, 4(a0)	! block 4
	bne	t2, t0, beq_else.24971
	lw	a1, 0(s1)	! block 5
	lw	a6, -80(sp)	! block 5
	subi	sp, sp, 96	! block 5
	sw	ra, 0(sp)	! block 5
	lw	tmp, 0(a6)	! block 5
	jalr	ra, tmp, 0	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 96	! block 5
	mv	s6, a0	! block 5
	jal	zero, beq_cont.24972
beq_else.24971:
	bne	t2, t1, beq_else.24973
	flw	f0, 0(a2)	! block 7
	fisneg	t0, f0	! block 7
	bne	t0, zero, beq_else.24975
	li	s6, 0	! block 9
	jal	zero, beq_cont.24976
beq_else.24975:
	flw	f0, 0(a2)	! block 10
	flw	f1, 12(t3)	! block 10
	fmul	f0, f0, f1	! block 10
	fsw	f0, 0(s5)	! block 10
	li	s6, 1	! block 10
beq_cont.24976:
	jal	zero, beq_cont.24974
beq_else.24973:
	flw	f2, 0(a2)	! block 8
	fiszero	t0, f2	! block 8
	bne	t0, zero, beq_else.24977
	flw	f0, 4(a2)	! block 12
	fmul	f0, f0, f8	! block 12
	flw	f1, 8(a2)	! block 12
	fmul	f1, f1, f9	! block 12
	fadd	f0, f0, f1	! block 12
	flw	f1, 12(a2)	! block 12
	fmul	f1, f1, f10	! block 12
	fadd	f3, f0, f1	! block 12
	flw	f1, 12(t3)	! block 12
	fsqr	f0, f3	! block 12
	fmul	f1, f2, f1	! block 12
	fsub	f0, f0, f1	! block 12
	fispos	t0, f0	! block 12
	bne	t0, zero, beq_else.24979
	li	s6, 0	! block 14
	jal	zero, beq_cont.24980
beq_else.24979:
	lw	t0, 24(a0)	! block 15
	bne	t0, zero, beq_else.24981
	fsqrt	f0, f0	! block 16
	fsub	f0, f3, f0	! block 16
	flw	f1, 16(a2)	! block 16
	fmul	f0, f0, f1	! block 16
	fsw	f0, 0(s5)	! block 16
	jal	zero, beq_cont.24982
beq_else.24981:
	fsqrt	f0, f0	! block 17
	fadd	f0, f0, f3	! block 17
	flw	f1, 16(a2)	! block 17
	fmul	f0, f0, f1	! block 17
	fsw	f0, 0(s5)	! block 17
beq_cont.24982:
	li	s6, 1	! block 18
beq_cont.24980:
	jal	zero, beq_cont.24978
beq_else.24977:
	li	s6, 0	! block 13
beq_cont.24978:
beq_cont.24974:
beq_cont.24972:
	bne	s6, zero, beq_else.24983
	slli	t0, s3, 2	! block 23
	add	t0, s9, t0	! block 23
	lw	t0, 0(t0)	! block 23
	lw	t0, 24(t0)	! block 23
	bne	t0, zero, beq_else.24984
	lw	s0, -4(sp)	! block 25
	lw	s1, -8(sp)	! block 25
	lw	s2, -12(sp)	! block 25
	lw	s3, -16(sp)	! block 25
	lw	s4, -20(sp)	! block 25
	lw	s5, -24(sp)	! block 25
	lw	s6, -28(sp)	! block 25
	lw	s7, -32(sp)	! block 25
	lw	s8, -36(sp)	! block 25
	lw	s9, -40(sp)	! block 25
	lw	s10, -44(sp)	! block 25
	flw	f20, -48(sp)	! block 25
	flw	f21, -52(sp)	! block 25
	flw	f22, -56(sp)	! block 25
	flw	f23, -60(sp)	! block 25
	flw	f24, -64(sp)	! block 25
	flw	f25, -68(sp)	! block 25
	flw	f26, -72(sp)	! block 25
	ret
beq_else.24984:
	addi	t2, s2, 1	! block 26
	mv	t1, s0	! block 26
	mv	t0, s1	! block 26
	mv	s2, t2	! block 26
	mv	s0, t1	! block 26
	mv	s1, t0	! block 26
	beq zero, zero, 	loop.19290
beq_else.24983:
	flw	f1, 0(s5)	! block 24
	la	tmp, l.18240
	flw	f0, 0(tmp)	! block 24
	fless	t0, f0, f1	! block 24
	bne	t0, zero, beq_else.24985
	jal	zero, beq_cont.24986
beq_else.24985:
	lw	t0, -76(sp)	! block 28
	flw	f0, 0(t0)	! block 28
	fless	t0, f1, f0	! block 28
	bne	t0, zero, beq_else.24987
	jal	zero, beq_cont.24988
beq_else.24987:
	la	tmp, l.19102
	flw	f0, 0(tmp)	! block 30
	fadd	f26, f0, f1	! block 30
	flw	f0, 0(s4)	! block 30
	fmul	f0, f0, f26	! block 30
	flw	f1, 0(s8)	! block 30
	fadd	f23, f0, f1	! block 30
	flw	f0, 4(s4)	! block 30
	fmul	f0, f0, f26	! block 30
	flw	f1, 4(s8)	! block 30
	fadd	f24, f0, f1	! block 30
	flw	f0, 8(s4)	! block 30
	fmul	f0, f0, f26	! block 30
	flw	f1, 8(s8)	! block 30
	fadd	f25, f0, f1	! block 30
	li	s4, 0	! block 30
	mv	s7, s0	! block 30
	fmv	f22, f23	! block 30
	fmv	f21, f24	! block 30
	fmv	f20, f25	! block 30
loop.19324:
	slli	t0, s4, 2	! block 31
	add	t0, s7, t0	! block 31
	lw	t1, 0(t0)	! block 31
	li	t0, -1	! block 31
	bne	t1, t0, beq_else.24989
	li	t0, 1	! block 32
	jal	zero, beq_cont.24990
beq_else.24989:
	slli	t0, t1, 2	! block 33
	add	t0, s9, t0	! block 33
	lw	a0, 0(t0)	! block 33
	fmv	f8, f22	! block 33
	fmv	f9, f21	! block 33
	fmv	f10, f20	! block 33
	subi	sp, sp, 96	! block 33
	sw	ra, 0(sp)	! block 33
	jal	ra, is_outside.2796	! block 33
	lw	ra, 0(sp)	! block 33
	addi	sp, sp, 96	! block 33
	bne	a0, zero, beq_else.24991
	addi	t1, s4, 1	! block 34
	mv	t0, s7	! block 34
	mv	s4, t1	! block 34
	mv	s7, t0	! block 34
	beq zero, zero, 	loop.19324
	jal	zero, beq_cont.24992
beq_else.24991:
	li	t0, 0	! block 35
beq_cont.24992:
beq_cont.24990:
	bne	t0, zero, beq_else.24993
	jal	zero, beq_cont.24994
beq_else.24993:
	lw	t0, -76(sp)	! block 40
	fsw	f26, 0(t0)	! block 40
	fsw	f23, 0(s10)	! block 40
	fsw	f24, 4(s10)	! block 40
	fsw	f25, 8(s10)	! block 40
	lw	t0, -88(sp)	! block 40
	sw	s3, 0(t0)	! block 40
	lw	t0, -84(sp)	! block 40
	sw	s6, 0(t0)	! block 40
beq_cont.24994:
beq_cont.24988:
beq_cont.24986:
	addi	t2, s2, 1	! block 43
	mv	t1, s0	! block 43
	mv	t0, s1	! block 43
	mv	s2, t2	! block 43
	mv	s0, t1	! block 43
	mv	s1, t0	! block 43
	beq zero, zero, 	loop.19290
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
	lw	t0, 24(a6)	! block 1
	sw	t0, -48(sp)	! block 1
	lw	t0, 20(a6)	! block 1
	sw	t0, -52(sp)	! block 1
	lw	s6, 16(a6)	! block 1
	lw	s9, 12(a6)	! block 1
	lw	t0, 8(a6)	! block 1
	sw	t0, -56(sp)	! block 1
	lw	s10, 4(a6)	! block 1
	mv	s2, a0	! block 1
	mv	s5, a1	! block 1
	mv	s0, a2	! block 1
loop.19349:
	slli	t0, s2, 2	! block 2
	add	t0, s5, t0	! block 2
	lw	s1, 0(t0)	! block 2
	li	s8, 0	! block 2
	lw	t4, 0(s1)	! block 2
	li	s7, -1	! block 2
	bne	t4, s7, beq_else.24995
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
beq_else.24995:
	li	t0, 99	! block 4
	bne	t4, t0, beq_else.24996
	li	s3, 1	! block 5
	mv	s4, s1	! block 5
	mv	s1, s0	! block 5
loop.19387:
	slli	t0, s3, 2	! block 7
	add	t0, s4, t0	! block 7
	lw	t0, 0(t0)	! block 7
	bne	t0, s7, beq_else.24998
	jal	zero, beq_cont.24999
beq_else.24998:
	slli	t0, t0, 2	! block 9
	add	t0, s10, t0	! block 9
	lw	a1, 0(t0)	! block 9
	mv	a6, s9	! block 9
	mv	a0, s8	! block 9
	mv	a2, s1	! block 9
	subi	sp, sp, 64	! block 9
	sw	ra, 0(sp)	! block 9
	lw	tmp, 0(a6)	! block 9
	jalr	ra, tmp, 0	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 64	! block 9
	addi	t2, s3, 1	! block 9
	mv	t1, s4	! block 9
	mv	t0, s1	! block 9
	mv	s3, t2	! block 9
	mv	s4, t1	! block 9
	mv	s1, t0	! block 9
	beq zero, zero, 	loop.19387
beq_cont.24999:
	jal	zero, beq_cont.24997
beq_else.24996:
	slli	t1, t4, 2	! block 6
	lw	t0, -56(sp)	! block 6
	add	t0, t0, t1	! block 6
	lw	a0, 0(t0)	! block 6
	lw	t3, 40(a0)	! block 6
	flw	f8, 0(t3)	! block 6
	li	t0, 1	! block 6
	flw	f9, 4(t3)	! block 6
	li	t1, 2	! block 6
	flw	f10, 8(t3)	! block 6
	lw	t2, 4(s0)	! block 6
	slli	t4, t4, 2	! block 6
	add	t2, t2, t4	! block 6
	lw	a2, 0(t2)	! block 6
	lw	t2, 4(a0)	! block 6
	bne	t2, t0, beq_else.25000
	lw	a1, 0(s0)	! block 12
	lw	a6, -52(sp)	! block 12
	subi	sp, sp, 64	! block 12
	sw	ra, 0(sp)	! block 12
	lw	tmp, 0(a6)	! block 12
	jalr	ra, tmp, 0	! block 12
	lw	ra, 0(sp)	! block 12
	addi	sp, sp, 64	! block 12
	jal	zero, beq_cont.25001
beq_else.25000:
	bne	t2, t1, beq_else.25002
	flw	f0, 0(a2)	! block 14
	fisneg	t0, f0	! block 14
	bne	t0, zero, beq_else.25004
	li	a0, 0	! block 16
	jal	zero, beq_cont.25005
beq_else.25004:
	flw	f0, 0(a2)	! block 17
	flw	f1, 12(t3)	! block 17
	fmul	f0, f0, f1	! block 17
	fsw	f0, 0(s6)	! block 17
	li	a0, 1	! block 17
beq_cont.25005:
	jal	zero, beq_cont.25003
beq_else.25002:
	flw	f2, 0(a2)	! block 15
	fiszero	t0, f2	! block 15
	bne	t0, zero, beq_else.25006
	flw	f0, 4(a2)	! block 19
	fmul	f0, f0, f8	! block 19
	flw	f1, 8(a2)	! block 19
	fmul	f1, f1, f9	! block 19
	fadd	f0, f0, f1	! block 19
	flw	f1, 12(a2)	! block 19
	fmul	f1, f1, f10	! block 19
	fadd	f3, f0, f1	! block 19
	flw	f1, 12(t3)	! block 19
	fsqr	f0, f3	! block 19
	fmul	f1, f2, f1	! block 19
	fsub	f0, f0, f1	! block 19
	fispos	t0, f0	! block 19
	bne	t0, zero, beq_else.25008
	li	a0, 0	! block 21
	jal	zero, beq_cont.25009
beq_else.25008:
	lw	t0, 24(a0)	! block 22
	bne	t0, zero, beq_else.25010
	fsqrt	f0, f0	! block 23
	fsub	f0, f3, f0	! block 23
	flw	f1, 16(a2)	! block 23
	fmul	f0, f0, f1	! block 23
	fsw	f0, 0(s6)	! block 23
	jal	zero, beq_cont.25011
beq_else.25010:
	fsqrt	f0, f0	! block 24
	fadd	f0, f0, f3	! block 24
	flw	f1, 16(a2)	! block 24
	fmul	f0, f0, f1	! block 24
	fsw	f0, 0(s6)	! block 24
beq_cont.25011:
	li	a0, 1	! block 25
beq_cont.25009:
	jal	zero, beq_cont.25007
beq_else.25006:
	li	a0, 0	! block 20
beq_cont.25007:
beq_cont.25003:
beq_cont.25001:
	bne	a0, zero, beq_else.25012
	jal	zero, beq_cont.25013
beq_else.25012:
	flw	f1, 0(s6)	! block 31
	lw	t0, -48(sp)	! block 31
	flw	f0, 0(t0)	! block 31
	fless	t0, f1, f0	! block 31
	li	s7, 0	! block 31
	bne	t0, zero, beq_else.25014
	jal	zero, beq_cont.25015
beq_else.25014:
	li	s3, 1	! block 33
	mv	s4, s0	! block 33
loop.19378:
	slli	t0, s3, 2	! block 34
	add	t0, s1, t0	! block 34
	lw	t1, 0(t0)	! block 34
	li	t0, -1	! block 34
	bne	t1, t0, beq_else.25016
	jal	zero, beq_cont.25017
beq_else.25016:
	slli	t0, t1, 2	! block 36
	add	t0, s10, t0	! block 36
	lw	a1, 0(t0)	! block 36
	mv	a6, s9	! block 36
	mv	a0, s7	! block 36
	mv	a2, s4	! block 36
	subi	sp, sp, 64	! block 36
	sw	ra, 0(sp)	! block 36
	lw	tmp, 0(a6)	! block 36
	jalr	ra, tmp, 0	! block 36
	lw	ra, 0(sp)	! block 36
	addi	sp, sp, 64	! block 36
	addi	t2, s3, 1	! block 36
	mv	t1, s1	! block 36
	mv	t0, s4	! block 36
	mv	s3, t2	! block 36
	mv	s1, t1	! block 36
	mv	s4, t0	! block 36
	beq zero, zero, 	loop.19378
beq_cont.25017:
beq_cont.25015:
beq_cont.25013:
beq_cont.24997:
	addi	t2, s2, 1	! block 41
	mv	t1, s5	! block 41
	mv	t0, s0	! block 41
	mv	s2, t2	! block 41
	mv	s5, t1	! block 41
	mv	s0, t0	! block 41
	beq zero, zero, 	loop.19349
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
	bne	t1, zero, beq_else.25018
	fsw	f6, 0(t0)	! block 2
	fsw	f4, 4(t0)	! block 2
	fsw	f2, 8(t0)	! block 2
	jal	zero, beq_cont.25019
beq_else.25018:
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
beq_cont.25019:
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
	bne	t1, zero, beq_else.25020
	bne	t2, zero, beq_else.25022
	la	tmp, l.18137
	flw	f1, 0(tmp)	! block 7
	finv	f0, f0	! block 7
	fmul	f1, f1, f0	! block 7
	jal	zero, beq_cont.25023
beq_else.25022:
	la	tmp, l.18755
	flw	f1, 0(tmp)	! block 8
	finv	f0, f0	! block 8
	fmul	f1, f1, f0	! block 8
beq_cont.25023:
	jal	zero, beq_cont.25021
beq_else.25020:
	la	tmp, l.18137
	flw	f1, 0(tmp)	! block 6
beq_cont.25021:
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
	fsw	f20, -12(sp)	! block 1
	mv	s0, a0	! block 1
	mv	s1, a1	! block 1
	lw	t0, 12(a6)	! block 1
	sw	t0, -16(sp)	! block 1
	flw	f2, 8(a6)	! block 1
	lw	t1, 0(s0)	! block 1
	lw	t0, 32(s0)	! block 1
	flw	f0, 0(t0)	! block 1
	lw	t0, -16(sp)	! block 1
	fsw	f0, 0(t0)	! block 1
	lw	t0, 32(s0)	! block 1
	flw	f0, 4(t0)	! block 1
	lw	t0, -16(sp)	! block 1
	fsw	f0, 4(t0)	! block 1
	lw	t0, 32(s0)	! block 1
	flw	f0, 8(t0)	! block 1
	lw	t0, -16(sp)	! block 1
	fsw	f0, 8(t0)	! block 1
	li	t0, 1	! block 1
	bne	t1, t0, beq_else.25024
	flw	f0, 0(s1)	! block 2
	lw	t0, 20(s0)	! block 2
	flw	f1, 0(t0)	! block 2
	fsub	f2, f0, f1	! block 2
	la	tmp, l.19568
	flw	f0, 0(tmp)	! block 2
	fmul	f0, f0, f2	! block 2
	floor	f0, f0	! block 2
	la	tmp, l.19569
	flw	f1, 0(tmp)	! block 2
	fmul	f0, f0, f1	! block 2
	fsub	f0, f2, f0	! block 2
	la	tmp, l.19470
	flw	f1, 0(tmp)	! block 2
	fless	t0, f0, f1	! block 2
	flw	f0, 8(s1)	! block 2
	lw	t1, 20(s0)	! block 2
	flw	f1, 8(t1)	! block 2
	fsub	f2, f0, f1	! block 2
	la	tmp, l.19568
	flw	f0, 0(tmp)	! block 2
	fmul	f0, f0, f2	! block 2
	floor	f0, f0	! block 2
	la	tmp, l.19569
	flw	f1, 0(tmp)	! block 2
	fmul	f0, f0, f1	! block 2
	fsub	f0, f2, f0	! block 2
	la	tmp, l.19470
	flw	f1, 0(tmp)	! block 2
	fless	t1, f0, f1	! block 2
	bne	t0, zero, beq_else.25025
	bne	t1, zero, beq_else.25027
	la	tmp, l.19462
	flw	f0, 0(tmp)	! block 6
	jal	zero, beq_cont.25028
beq_else.25027:
	la	tmp, l.18240
	flw	f0, 0(tmp)	! block 7
beq_cont.25028:
	jal	zero, beq_cont.25026
beq_else.25025:
	bne	t1, zero, beq_else.25029
	la	tmp, l.18240
	flw	f0, 0(tmp)	! block 9
	jal	zero, beq_cont.25030
beq_else.25029:
	la	tmp, l.19462
	flw	f0, 0(tmp)	! block 10
beq_cont.25030:
beq_cont.25026:
	lw	s0, -4(sp)	! block 12
	lw	s1, -8(sp)	! block 12
	flw	f20, -12(sp)	! block 12
	lw	t0, -16(sp)	! block 12
	fsw	f0, 4(t0)	! block 12
	ret
beq_else.25024:
	li	t0, 2	! block 3
	bne	t1, t0, beq_else.25031
	flw	f0, 4(s1)	! block 13
	la	tmp, l.19519
	flw	f1, 0(tmp)	! block 13
	fmul	f0, f0, f1	! block 13
loop.19520:
	la	tmp, l.18240
	flw	f1, 0(tmp)	! block 15
	fless	t0, f1, f0	! block 15
	bne	t0, zero, beq_else.25032
	la	tmp, l.18242
	flw	f1, 0(tmp)	! block 16
	fadd	f0, f1, f0	! block 16
	beq zero, zero, 	loop.19520
	jal	zero, beq_cont.25033
beq_else.25032:
	la	tmp, l.18242
	flw	f1, 0(tmp)	! block 17
	fless	t0, f1, f0	! block 17
	bne	t0, zero, beq_else.25034
	jal	zero, beq_cont.25035
beq_else.25034:
	fsub	f0, f0, f1	! block 19
	beq zero, zero, 	loop.19520
beq_cont.25035:
beq_cont.25033:
	fless	t0, f0, f2	! block 22
	bne	t0, zero, beq_else.25036
	fsub	f0, f0, f2	! block 23
	la	tmp, l.18125
	flw	f1, 0(tmp)	! block 23
	fless	t0, f0, f1	! block 23
	bne	t0, zero, beq_else.25038
	fsub	f0, f2, f0	! block 25
	la	tmp, l.18127
	flw	f2, 0(tmp)	! block 25
	fless	t0, f0, f2	! block 25
	bne	t0, zero, beq_else.25040
	fsub	f0, f1, f0	! block 27
	fmul	f2, f0, f0	! block 27
	fmul	f3, f2, f2	! block 27
	fmul	f4, f2, f3	! block 27
	fmul	f5, f3, f3	! block 27
	la	tmp, l.18137
	flw	f0, 0(tmp)	! block 27
	la	tmp, l.18138
	flw	f1, 0(tmp)	! block 27
	finv	f1, f1	! block 27
	fmul	f1, f2, f1	! block 27
	fsub	f0, f0, f1	! block 27
	la	tmp, l.18140
	flw	f1, 0(tmp)	! block 27
	finv	f1, f1	! block 27
	fmul	f1, f3, f1	! block 27
	fadd	f0, f0, f1	! block 27
	la	tmp, l.18142
	flw	f1, 0(tmp)	! block 27
	finv	f1, f1	! block 27
	fmul	f1, f4, f1	! block 27
	fsub	f0, f0, f1	! block 27
	la	tmp, l.18144
	flw	f1, 0(tmp)	! block 27
	finv	f1, f1	! block 27
	fmul	f1, f5, f1	! block 27
	fadd	f0, f0, f1	! block 27
	jal	zero, beq_cont.25041
beq_else.25040:
	fmul	f1, f0, f0	! block 28
	fmul	f2, f0, f1	! block 28
	fmul	f3, f1, f2	! block 28
	fmul	f4, f1, f3	! block 28
	fmul	f5, f1, f4	! block 28
	la	tmp, l.18129
	flw	f1, 0(tmp)	! block 28
	finv	f1, f1	! block 28
	fmul	f1, f2, f1	! block 28
	fsub	f0, f0, f1	! block 28
	la	tmp, l.18131
	flw	f1, 0(tmp)	! block 28
	finv	f1, f1	! block 28
	fmul	f1, f3, f1	! block 28
	fadd	f0, f0, f1	! block 28
	la	tmp, l.18133
	flw	f1, 0(tmp)	! block 28
	finv	f1, f1	! block 28
	fmul	f1, f4, f1	! block 28
	fsub	f0, f0, f1	! block 28
	la	tmp, l.18135
	flw	f1, 0(tmp)	! block 28
	finv	f1, f1	! block 28
	fmul	f1, f5, f1	! block 28
	fadd	f0, f0, f1	! block 28
beq_cont.25041:
	jal	zero, beq_cont.25039
beq_else.25038:
	la	tmp, l.18127
	flw	f2, 0(tmp)	! block 26
	fless	t0, f0, f2	! block 26
	bne	t0, zero, beq_else.25042
	fsub	f0, f1, f0	! block 30
	fmul	f2, f0, f0	! block 30
	fmul	f3, f2, f2	! block 30
	fmul	f4, f2, f3	! block 30
	fmul	f5, f3, f3	! block 30
	la	tmp, l.18137
	flw	f0, 0(tmp)	! block 30
	la	tmp, l.18138
	flw	f1, 0(tmp)	! block 30
	finv	f1, f1	! block 30
	fmul	f1, f2, f1	! block 30
	fsub	f0, f0, f1	! block 30
	la	tmp, l.18140
	flw	f1, 0(tmp)	! block 30
	finv	f1, f1	! block 30
	fmul	f1, f3, f1	! block 30
	fadd	f0, f0, f1	! block 30
	la	tmp, l.18142
	flw	f1, 0(tmp)	! block 30
	finv	f1, f1	! block 30
	fmul	f1, f4, f1	! block 30
	fsub	f0, f0, f1	! block 30
	la	tmp, l.18144
	flw	f1, 0(tmp)	! block 30
	finv	f1, f1	! block 30
	fmul	f1, f5, f1	! block 30
	fadd	f0, f0, f1	! block 30
	jal	zero, beq_cont.25043
beq_else.25042:
	fmul	f1, f0, f0	! block 31
	fmul	f2, f0, f1	! block 31
	fmul	f3, f1, f2	! block 31
	fmul	f4, f1, f3	! block 31
	fmul	f5, f1, f4	! block 31
	la	tmp, l.18129
	flw	f1, 0(tmp)	! block 31
	finv	f1, f1	! block 31
	fmul	f1, f2, f1	! block 31
	fsub	f0, f0, f1	! block 31
	la	tmp, l.18131
	flw	f1, 0(tmp)	! block 31
	finv	f1, f1	! block 31
	fmul	f1, f3, f1	! block 31
	fadd	f0, f0, f1	! block 31
	la	tmp, l.18133
	flw	f1, 0(tmp)	! block 31
	finv	f1, f1	! block 31
	fmul	f1, f4, f1	! block 31
	fsub	f0, f0, f1	! block 31
	la	tmp, l.18135
	flw	f1, 0(tmp)	! block 31
	finv	f1, f1	! block 31
	fmul	f1, f5, f1	! block 31
	fadd	f0, f0, f1	! block 31
beq_cont.25043:
beq_cont.25039:
	fneg	f0, f0	! block 33
	jal	zero, beq_cont.25037
beq_else.25036:
	la	tmp, l.18125
	flw	f1, 0(tmp)	! block 24
	fless	t0, f0, f1	! block 24
	bne	t0, zero, beq_else.25044
	fsub	f0, f2, f0	! block 34
	la	tmp, l.18127
	flw	f2, 0(tmp)	! block 34
	fless	t0, f0, f2	! block 34
	bne	t0, zero, beq_else.25046
	fsub	f0, f1, f0	! block 36
	fmul	f2, f0, f0	! block 36
	fmul	f3, f2, f2	! block 36
	fmul	f4, f2, f3	! block 36
	fmul	f5, f3, f3	! block 36
	la	tmp, l.18137
	flw	f0, 0(tmp)	! block 36
	la	tmp, l.18138
	flw	f1, 0(tmp)	! block 36
	finv	f1, f1	! block 36
	fmul	f1, f2, f1	! block 36
	fsub	f0, f0, f1	! block 36
	la	tmp, l.18140
	flw	f1, 0(tmp)	! block 36
	finv	f1, f1	! block 36
	fmul	f1, f3, f1	! block 36
	fadd	f0, f0, f1	! block 36
	la	tmp, l.18142
	flw	f1, 0(tmp)	! block 36
	finv	f1, f1	! block 36
	fmul	f1, f4, f1	! block 36
	fsub	f0, f0, f1	! block 36
	la	tmp, l.18144
	flw	f1, 0(tmp)	! block 36
	finv	f1, f1	! block 36
	fmul	f1, f5, f1	! block 36
	fadd	f0, f0, f1	! block 36
	jal	zero, beq_cont.25047
beq_else.25046:
	fmul	f1, f0, f0	! block 37
	fmul	f2, f0, f1	! block 37
	fmul	f3, f1, f2	! block 37
	fmul	f4, f1, f3	! block 37
	fmul	f5, f1, f4	! block 37
	la	tmp, l.18129
	flw	f1, 0(tmp)	! block 37
	finv	f1, f1	! block 37
	fmul	f1, f2, f1	! block 37
	fsub	f0, f0, f1	! block 37
	la	tmp, l.18131
	flw	f1, 0(tmp)	! block 37
	finv	f1, f1	! block 37
	fmul	f1, f3, f1	! block 37
	fadd	f0, f0, f1	! block 37
	la	tmp, l.18133
	flw	f1, 0(tmp)	! block 37
	finv	f1, f1	! block 37
	fmul	f1, f4, f1	! block 37
	fsub	f0, f0, f1	! block 37
	la	tmp, l.18135
	flw	f1, 0(tmp)	! block 37
	finv	f1, f1	! block 37
	fmul	f1, f5, f1	! block 37
	fadd	f0, f0, f1	! block 37
beq_cont.25047:
	jal	zero, beq_cont.25045
beq_else.25044:
	la	tmp, l.18127
	flw	f2, 0(tmp)	! block 35
	fless	t0, f0, f2	! block 35
	bne	t0, zero, beq_else.25048
	fsub	f0, f1, f0	! block 39
	fmul	f2, f0, f0	! block 39
	fmul	f3, f2, f2	! block 39
	fmul	f4, f2, f3	! block 39
	fmul	f5, f3, f3	! block 39
	la	tmp, l.18137
	flw	f0, 0(tmp)	! block 39
	la	tmp, l.18138
	flw	f1, 0(tmp)	! block 39
	finv	f1, f1	! block 39
	fmul	f1, f2, f1	! block 39
	fsub	f0, f0, f1	! block 39
	la	tmp, l.18140
	flw	f1, 0(tmp)	! block 39
	finv	f1, f1	! block 39
	fmul	f1, f3, f1	! block 39
	fadd	f0, f0, f1	! block 39
	la	tmp, l.18142
	flw	f1, 0(tmp)	! block 39
	finv	f1, f1	! block 39
	fmul	f1, f4, f1	! block 39
	fsub	f0, f0, f1	! block 39
	la	tmp, l.18144
	flw	f1, 0(tmp)	! block 39
	finv	f1, f1	! block 39
	fmul	f1, f5, f1	! block 39
	fadd	f0, f0, f1	! block 39
	jal	zero, beq_cont.25049
beq_else.25048:
	fmul	f1, f0, f0	! block 40
	fmul	f2, f0, f1	! block 40
	fmul	f3, f1, f2	! block 40
	fmul	f4, f1, f3	! block 40
	fmul	f5, f1, f4	! block 40
	la	tmp, l.18129
	flw	f1, 0(tmp)	! block 40
	finv	f1, f1	! block 40
	fmul	f1, f2, f1	! block 40
	fsub	f0, f0, f1	! block 40
	la	tmp, l.18131
	flw	f1, 0(tmp)	! block 40
	finv	f1, f1	! block 40
	fmul	f1, f3, f1	! block 40
	fadd	f0, f0, f1	! block 40
	la	tmp, l.18133
	flw	f1, 0(tmp)	! block 40
	finv	f1, f1	! block 40
	fmul	f1, f4, f1	! block 40
	fsub	f0, f0, f1	! block 40
	la	tmp, l.18135
	flw	f1, 0(tmp)	! block 40
	finv	f1, f1	! block 40
	fmul	f1, f5, f1	! block 40
	fadd	f0, f0, f1	! block 40
beq_cont.25049:
beq_cont.25045:
beq_cont.25037:
	fsqr	f2, f0	! block 43
	la	tmp, l.19462
	flw	f0, 0(tmp)	! block 43
	fmul	f0, f0, f2	! block 43
	lw	t0, -16(sp)	! block 43
	fsw	f0, 0(t0)	! block 43
	la	tmp, l.19462
	flw	f0, 0(tmp)	! block 43
	la	tmp, l.18137
	flw	f1, 0(tmp)	! block 43
	fsub	f1, f1, f2	! block 43
	fmul	f0, f0, f1	! block 43
	lw	s0, -4(sp)	! block 43
	lw	s1, -8(sp)	! block 43
	flw	f20, -12(sp)	! block 43
	lw	t0, -16(sp)	! block 43
	fsw	f0, 4(t0)	! block 43
	ret
beq_else.25031:
	li	t0, 3	! block 14
	bne	t1, t0, beq_else.25050
	flw	f0, 0(s1)	! block 44
	lw	t0, 20(s0)	! block 44
	flw	f1, 0(t0)	! block 44
	fsub	f3, f0, f1	! block 44
	flw	f0, 8(s1)	! block 44
	lw	t0, 20(s0)	! block 44
	flw	f1, 8(t0)	! block 44
	fsub	f1, f0, f1	! block 44
	fsqr	f0, f3	! block 44
	fsqr	f1, f1	! block 44
	fadd	f0, f0, f1	! block 44
	fsqrt	f1, f0	! block 44
	la	tmp, l.19470
	flw	f0, 0(tmp)	! block 44
	finv	f0, f0	! block 44
	fmul	f1, f1, f0	! block 44
	floor	f0, f1	! block 44
	fsub	f0, f1, f0	! block 44
	la	tmp, l.19450
	flw	f1, 0(tmp)	! block 44
	fmul	f0, f0, f1	! block 44
loop.19472:
	la	tmp, l.18240
	flw	f1, 0(tmp)	! block 46
	fless	t0, f1, f0	! block 46
	bne	t0, zero, beq_else.25051
	la	tmp, l.18242
	flw	f1, 0(tmp)	! block 47
	fadd	f0, f1, f0	! block 47
	beq zero, zero, 	loop.19472
	jal	zero, beq_cont.25052
beq_else.25051:
	la	tmp, l.18242
	flw	f1, 0(tmp)	! block 48
	fless	t0, f1, f0	! block 48
	bne	t0, zero, beq_else.25053
	jal	zero, beq_cont.25054
beq_else.25053:
	fsub	f0, f0, f1	! block 50
	beq zero, zero, 	loop.19472
beq_cont.25054:
beq_cont.25052:
	fless	t0, f0, f2	! block 53
	bne	t0, zero, beq_else.25055
	fsub	f0, f0, f2	! block 54
	la	tmp, l.18125
	flw	f1, 0(tmp)	! block 54
	fless	t0, f0, f1	! block 54
	bne	t0, zero, beq_else.25057
	fsub	f0, f2, f0	! block 56
	la	tmp, l.18127
	flw	f2, 0(tmp)	! block 56
	fless	t0, f0, f2	! block 56
	bne	t0, zero, beq_else.25059
	fsub	f0, f1, f0	! block 58
	fmul	f1, f0, f0	! block 58
	fmul	f2, f0, f1	! block 58
	fmul	f3, f1, f2	! block 58
	fmul	f4, f1, f3	! block 58
	fmul	f5, f1, f4	! block 58
	la	tmp, l.18129
	flw	f1, 0(tmp)	! block 58
	finv	f1, f1	! block 58
	fmul	f1, f2, f1	! block 58
	fsub	f0, f0, f1	! block 58
	la	tmp, l.18131
	flw	f1, 0(tmp)	! block 58
	finv	f1, f1	! block 58
	fmul	f1, f3, f1	! block 58
	fadd	f0, f0, f1	! block 58
	la	tmp, l.18133
	flw	f1, 0(tmp)	! block 58
	finv	f1, f1	! block 58
	fmul	f1, f4, f1	! block 58
	fsub	f0, f0, f1	! block 58
	la	tmp, l.18135
	flw	f1, 0(tmp)	! block 58
	finv	f1, f1	! block 58
	fmul	f1, f5, f1	! block 58
	fadd	f0, f0, f1	! block 58
	jal	zero, beq_cont.25060
beq_else.25059:
	fmul	f2, f0, f0	! block 59
	fmul	f3, f2, f2	! block 59
	fmul	f4, f2, f3	! block 59
	fmul	f5, f3, f3	! block 59
	la	tmp, l.18137
	flw	f0, 0(tmp)	! block 59
	la	tmp, l.18138
	flw	f1, 0(tmp)	! block 59
	finv	f1, f1	! block 59
	fmul	f1, f2, f1	! block 59
	fsub	f0, f0, f1	! block 59
	la	tmp, l.18140
	flw	f1, 0(tmp)	! block 59
	finv	f1, f1	! block 59
	fmul	f1, f3, f1	! block 59
	fadd	f0, f0, f1	! block 59
	la	tmp, l.18142
	flw	f1, 0(tmp)	! block 59
	finv	f1, f1	! block 59
	fmul	f1, f4, f1	! block 59
	fsub	f0, f0, f1	! block 59
	la	tmp, l.18144
	flw	f1, 0(tmp)	! block 59
	finv	f1, f1	! block 59
	fmul	f1, f5, f1	! block 59
	fadd	f0, f0, f1	! block 59
beq_cont.25060:
	fneg	f0, f0	! block 60
	jal	zero, beq_cont.25058
beq_else.25057:
	la	tmp, l.18127
	flw	f2, 0(tmp)	! block 57
	fless	t0, f0, f2	! block 57
	bne	t0, zero, beq_else.25061
	fsub	f0, f1, f0	! block 61
	fmul	f1, f0, f0	! block 61
	fmul	f2, f0, f1	! block 61
	fmul	f3, f1, f2	! block 61
	fmul	f4, f1, f3	! block 61
	fmul	f5, f1, f4	! block 61
	la	tmp, l.18129
	flw	f1, 0(tmp)	! block 61
	finv	f1, f1	! block 61
	fmul	f1, f2, f1	! block 61
	fsub	f0, f0, f1	! block 61
	la	tmp, l.18131
	flw	f1, 0(tmp)	! block 61
	finv	f1, f1	! block 61
	fmul	f1, f3, f1	! block 61
	fadd	f0, f0, f1	! block 61
	la	tmp, l.18133
	flw	f1, 0(tmp)	! block 61
	finv	f1, f1	! block 61
	fmul	f1, f4, f1	! block 61
	fsub	f0, f0, f1	! block 61
	la	tmp, l.18135
	flw	f1, 0(tmp)	! block 61
	finv	f1, f1	! block 61
	fmul	f1, f5, f1	! block 61
	fadd	f0, f0, f1	! block 61
	jal	zero, beq_cont.25062
beq_else.25061:
	fmul	f2, f0, f0	! block 62
	fmul	f3, f2, f2	! block 62
	fmul	f4, f2, f3	! block 62
	fmul	f5, f3, f3	! block 62
	la	tmp, l.18137
	flw	f0, 0(tmp)	! block 62
	la	tmp, l.18138
	flw	f1, 0(tmp)	! block 62
	finv	f1, f1	! block 62
	fmul	f1, f2, f1	! block 62
	fsub	f0, f0, f1	! block 62
	la	tmp, l.18140
	flw	f1, 0(tmp)	! block 62
	finv	f1, f1	! block 62
	fmul	f1, f3, f1	! block 62
	fadd	f0, f0, f1	! block 62
	la	tmp, l.18142
	flw	f1, 0(tmp)	! block 62
	finv	f1, f1	! block 62
	fmul	f1, f4, f1	! block 62
	fsub	f0, f0, f1	! block 62
	la	tmp, l.18144
	flw	f1, 0(tmp)	! block 62
	finv	f1, f1	! block 62
	fmul	f1, f5, f1	! block 62
	fadd	f0, f0, f1	! block 62
beq_cont.25062:
beq_cont.25058:
	fneg	f0, f0	! block 64
	jal	zero, beq_cont.25056
beq_else.25055:
	la	tmp, l.18125
	flw	f1, 0(tmp)	! block 55
	fless	t0, f0, f1	! block 55
	bne	t0, zero, beq_else.25063
	fsub	f0, f2, f0	! block 65
	la	tmp, l.18127
	flw	f2, 0(tmp)	! block 65
	fless	t0, f0, f2	! block 65
	bne	t0, zero, beq_else.25065
	fsub	f0, f1, f0	! block 67
	fmul	f1, f0, f0	! block 67
	fmul	f2, f0, f1	! block 67
	fmul	f3, f1, f2	! block 67
	fmul	f4, f1, f3	! block 67
	fmul	f5, f1, f4	! block 67
	la	tmp, l.18129
	flw	f1, 0(tmp)	! block 67
	finv	f1, f1	! block 67
	fmul	f1, f2, f1	! block 67
	fsub	f0, f0, f1	! block 67
	la	tmp, l.18131
	flw	f1, 0(tmp)	! block 67
	finv	f1, f1	! block 67
	fmul	f1, f3, f1	! block 67
	fadd	f0, f0, f1	! block 67
	la	tmp, l.18133
	flw	f1, 0(tmp)	! block 67
	finv	f1, f1	! block 67
	fmul	f1, f4, f1	! block 67
	fsub	f0, f0, f1	! block 67
	la	tmp, l.18135
	flw	f1, 0(tmp)	! block 67
	finv	f1, f1	! block 67
	fmul	f1, f5, f1	! block 67
	fadd	f0, f0, f1	! block 67
	jal	zero, beq_cont.25066
beq_else.25065:
	fmul	f2, f0, f0	! block 68
	fmul	f3, f2, f2	! block 68
	fmul	f4, f2, f3	! block 68
	fmul	f5, f3, f3	! block 68
	la	tmp, l.18137
	flw	f0, 0(tmp)	! block 68
	la	tmp, l.18138
	flw	f1, 0(tmp)	! block 68
	finv	f1, f1	! block 68
	fmul	f1, f2, f1	! block 68
	fsub	f0, f0, f1	! block 68
	la	tmp, l.18140
	flw	f1, 0(tmp)	! block 68
	finv	f1, f1	! block 68
	fmul	f1, f3, f1	! block 68
	fadd	f0, f0, f1	! block 68
	la	tmp, l.18142
	flw	f1, 0(tmp)	! block 68
	finv	f1, f1	! block 68
	fmul	f1, f4, f1	! block 68
	fsub	f0, f0, f1	! block 68
	la	tmp, l.18144
	flw	f1, 0(tmp)	! block 68
	finv	f1, f1	! block 68
	fmul	f1, f5, f1	! block 68
	fadd	f0, f0, f1	! block 68
beq_cont.25066:
	fneg	f0, f0	! block 69
	jal	zero, beq_cont.25064
beq_else.25063:
	la	tmp, l.18127
	flw	f2, 0(tmp)	! block 66
	fless	t0, f0, f2	! block 66
	bne	t0, zero, beq_else.25067
	fsub	f0, f1, f0	! block 70
	fmul	f1, f0, f0	! block 70
	fmul	f2, f0, f1	! block 70
	fmul	f3, f1, f2	! block 70
	fmul	f4, f1, f3	! block 70
	fmul	f5, f1, f4	! block 70
	la	tmp, l.18129
	flw	f1, 0(tmp)	! block 70
	finv	f1, f1	! block 70
	fmul	f1, f2, f1	! block 70
	fsub	f0, f0, f1	! block 70
	la	tmp, l.18131
	flw	f1, 0(tmp)	! block 70
	finv	f1, f1	! block 70
	fmul	f1, f3, f1	! block 70
	fadd	f0, f0, f1	! block 70
	la	tmp, l.18133
	flw	f1, 0(tmp)	! block 70
	finv	f1, f1	! block 70
	fmul	f1, f4, f1	! block 70
	fsub	f0, f0, f1	! block 70
	la	tmp, l.18135
	flw	f1, 0(tmp)	! block 70
	finv	f1, f1	! block 70
	fmul	f1, f5, f1	! block 70
	fadd	f0, f0, f1	! block 70
	jal	zero, beq_cont.25068
beq_else.25067:
	fmul	f2, f0, f0	! block 71
	fmul	f3, f2, f2	! block 71
	fmul	f4, f2, f3	! block 71
	fmul	f5, f3, f3	! block 71
	la	tmp, l.18137
	flw	f0, 0(tmp)	! block 71
	la	tmp, l.18138
	flw	f1, 0(tmp)	! block 71
	finv	f1, f1	! block 71
	fmul	f1, f2, f1	! block 71
	fsub	f0, f0, f1	! block 71
	la	tmp, l.18140
	flw	f1, 0(tmp)	! block 71
	finv	f1, f1	! block 71
	fmul	f1, f3, f1	! block 71
	fadd	f0, f0, f1	! block 71
	la	tmp, l.18142
	flw	f1, 0(tmp)	! block 71
	finv	f1, f1	! block 71
	fmul	f1, f4, f1	! block 71
	fsub	f0, f0, f1	! block 71
	la	tmp, l.18144
	flw	f1, 0(tmp)	! block 71
	finv	f1, f1	! block 71
	fmul	f1, f5, f1	! block 71
	fadd	f0, f0, f1	! block 71
beq_cont.25068:
beq_cont.25064:
beq_cont.25056:
	fsqr	f1, f0	! block 74
	la	tmp, l.19462
	flw	f0, 0(tmp)	! block 74
	fmul	f0, f0, f1	! block 74
	lw	t0, -16(sp)	! block 74
	fsw	f0, 4(t0)	! block 74
	la	tmp, l.18137
	flw	f0, 0(tmp)	! block 74
	fsub	f0, f0, f1	! block 74
	la	tmp, l.19462
	flw	f1, 0(tmp)	! block 74
	fmul	f0, f0, f1	! block 74
	lw	s0, -4(sp)	! block 74
	lw	s1, -8(sp)	! block 74
	flw	f20, -12(sp)	! block 74
	lw	t0, -16(sp)	! block 74
	fsw	f0, 8(t0)	! block 74
	ret
beq_else.25050:
	li	t0, 4	! block 45
	bne	t1, t0, beq_else.25069
	flw	f0, 0(s1)	! block 75
	lw	t0, 20(s0)	! block 75
	flw	f1, 0(t0)	! block 75
	fsub	f0, f0, f1	! block 75
	lw	t0, 16(s0)	! block 75
	flw	f1, 0(t0)	! block 75
	fsqrt	f1, f1	! block 75
	fmul	f2, f0, f1	! block 75
	flw	f0, 8(s1)	! block 75
	lw	t0, 20(s0)	! block 75
	flw	f1, 8(t0)	! block 75
	fsub	f0, f0, f1	! block 75
	lw	t0, 16(s0)	! block 75
	flw	f1, 8(t0)	! block 75
	fsqrt	f1, f1	! block 75
	fmul	f3, f0, f1	! block 75
	fsqr	f0, f2	! block 75
	fsqr	f1, f3	! block 75
	fadd	f20, f0, f1	! block 75
	fabs	f0, f2	! block 75
	la	tmp, l.19443
	flw	f1, 0(tmp)	! block 75
	fless	t0, f0, f1	! block 75
	bne	t0, zero, beq_else.25070
	finv	f0, f2	! block 77
	fmul	f0, f3, f0	! block 77
	fabs	f8, f0	! block 77
	la	tmp, l.18240
	flw	f0, 0(tmp)	! block 77
	fless	t0, f0, f8	! block 77
	bne	t0, zero, beq_else.25072
	fneg	f8, f8	! block 79
	subi	sp, sp, 24	! block 79
	sw	ra, 0(sp)	! block 79
	jal	ra, atan_reduce.2532	! block 79
	lw	ra, 0(sp)	! block 79
	addi	sp, sp, 24	! block 79
	fneg	f8, f8	! block 79
	jal	zero, beq_cont.25073
beq_else.25072:
	subi	sp, sp, 24	! block 80
	sw	ra, 0(sp)	! block 80
	jal	ra, atan_reduce.2532	! block 80
	lw	ra, 0(sp)	! block 80
	addi	sp, sp, 24	! block 80
beq_cont.25073:
	la	tmp, l.19449
	flw	f0, 0(tmp)	! block 81
	fmul	f0, f8, f0	! block 81
	la	tmp, l.19450
	flw	f1, 0(tmp)	! block 81
	finv	f1, f1	! block 81
	fmul	f1, f0, f1	! block 81
	jal	zero, beq_cont.25071
beq_else.25070:
	la	tmp, l.19444
	flw	f1, 0(tmp)	! block 78
beq_cont.25071:
	floor	f0, f1	! block 82
	fsub	f0, f1, f0	! block 82
	fsw	f0, -20(sp)	! block 82
	flw	f0, 4(s1)	! block 82
	lw	t0, 20(s0)	! block 82
	flw	f1, 4(t0)	! block 82
	fsub	f0, f0, f1	! block 82
	lw	t0, 16(s0)	! block 82
	flw	f1, 4(t0)	! block 82
	fsqrt	f1, f1	! block 82
	fmul	f2, f0, f1	! block 82
	fabs	f0, f20	! block 82
	la	tmp, l.19443
	flw	f1, 0(tmp)	! block 82
	fless	t0, f0, f1	! block 82
	bne	t0, zero, beq_else.25074
	finv	f0, f20	! block 83
	fmul	f0, f2, f0	! block 83
	fabs	f8, f0	! block 83
	la	tmp, l.18240
	flw	f0, 0(tmp)	! block 83
	fless	t0, f0, f8	! block 83
	bne	t0, zero, beq_else.25076
	fneg	f8, f8	! block 85
	subi	sp, sp, 24	! block 85
	sw	ra, 0(sp)	! block 85
	jal	ra, atan_reduce.2532	! block 85
	lw	ra, 0(sp)	! block 85
	addi	sp, sp, 24	! block 85
	fneg	f8, f8	! block 85
	jal	zero, beq_cont.25077
beq_else.25076:
	subi	sp, sp, 24	! block 86
	sw	ra, 0(sp)	! block 86
	jal	ra, atan_reduce.2532	! block 86
	lw	ra, 0(sp)	! block 86
	addi	sp, sp, 24	! block 86
beq_cont.25077:
	la	tmp, l.19449
	flw	f0, 0(tmp)	! block 87
	fmul	f0, f8, f0	! block 87
	la	tmp, l.19450
	flw	f1, 0(tmp)	! block 87
	finv	f1, f1	! block 87
	fmul	f1, f0, f1	! block 87
	jal	zero, beq_cont.25075
beq_else.25074:
	la	tmp, l.19444
	flw	f1, 0(tmp)	! block 84
beq_cont.25075:
	floor	f0, f1	! block 88
	fsub	f3, f1, f0	! block 88
	la	tmp, l.19460
	flw	f0, 0(tmp)	! block 88
	la	tmp, l.19461
	flw	f1, 0(tmp)	! block 88
	flw	f2, -20(sp)	! block 88
	fsub	f1, f1, f2	! block 88
	fsqr	f1, f1	! block 88
	fsub	f0, f0, f1	! block 88
	la	tmp, l.19461
	flw	f1, 0(tmp)	! block 88
	fsub	f1, f1, f3	! block 88
	fsqr	f1, f1	! block 88
	fsub	f0, f0, f1	! block 88
	fisneg	t0, f0	! block 88
	bne	t0, zero, beq_else.25078
	jal	zero, beq_cont.25079
beq_else.25078:
	la	tmp, l.18240
	flw	f0, 0(tmp)	! block 90
beq_cont.25079:
	la	tmp, l.19462
	flw	f1, 0(tmp)	! block 91
	fmul	f0, f1, f0	! block 91
	la	tmp, l.19463
	flw	f1, 0(tmp)	! block 91
	finv	f1, f1	! block 91
	fmul	f0, f0, f1	! block 91
	lw	s0, -4(sp)	! block 91
	lw	s1, -8(sp)	! block 91
	flw	f20, -12(sp)	! block 91
	lw	t0, -16(sp)	! block 91
	fsw	f0, 8(t0)	! block 91
	ret
beq_else.25069:
	lw	s0, -4(sp)	! block 76
	lw	s1, -8(sp)	! block 76
	flw	f20, -12(sp)	! block 76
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
	sw	s8, -36(sp)	! block 1
	sw	s9, -40(sp)	! block 1
	sw	s10, -44(sp)	! block 1
	lw	t0, 120(a6)	! block 1
	sw	t0, -48(sp)	! block 1
	lw	t0, 116(a6)	! block 1
	sw	t0, -52(sp)	! block 1
	lw	t0, 112(a6)	! block 1
	sw	t0, -56(sp)	! block 1
	lw	s10, 108(a6)	! block 1
	lw	s6, 104(a6)	! block 1
	lw	t0, 100(a6)	! block 1
	sw	t0, -60(sp)	! block 1
	lw	t0, 96(a6)	! block 1
	sw	t0, -64(sp)	! block 1
	lw	t0, 92(a6)	! block 1
	sw	t0, -68(sp)	! block 1
	lw	t0, 88(a6)	! block 1
	sw	t0, -72(sp)	! block 1
	lw	t0, 84(a6)	! block 1
	sw	t0, -76(sp)	! block 1
	lw	t0, 80(a6)	! block 1
	sw	t0, -80(sp)	! block 1
	lw	t0, 76(a6)	! block 1
	sw	t0, -84(sp)	! block 1
	lw	t0, 72(a6)	! block 1
	sw	t0, -88(sp)	! block 1
	lw	t0, 68(a6)	! block 1
	sw	t0, -92(sp)	! block 1
	lw	t0, 64(a6)	! block 1
	sw	t0, -96(sp)	! block 1
	lw	t0, 60(a6)	! block 1
	sw	t0, -100(sp)	! block 1
	lw	t0, 56(a6)	! block 1
	sw	t0, -104(sp)	! block 1
	lw	t0, 52(a6)	! block 1
	sw	t0, -108(sp)	! block 1
	lw	t0, 48(a6)	! block 1
	sw	t0, -112(sp)	! block 1
	lw	s4, 44(a6)	! block 1
	lw	t0, 40(a6)	! block 1
	sw	t0, -116(sp)	! block 1
	lw	t0, 36(a6)	! block 1
	sw	t0, -120(sp)	! block 1
	lw	s3, 32(a6)	! block 1
	lw	t0, 28(a6)	! block 1
	sw	t0, -124(sp)	! block 1
	lw	s2, 24(a6)	! block 1
	lw	t0, 20(a6)	! block 1
	sw	t0, -128(sp)	! block 1
	lw	t0, 16(a6)	! block 1
	sw	t0, -132(sp)	! block 1
	lw	t0, 12(a6)	! block 1
	sw	t0, -136(sp)	! block 1
	lw	t0, 8(a6)	! block 1
	sw	t0, -140(sp)	! block 1
	lw	t0, 4(a6)	! block 1
	sw	t0, -144(sp)	! block 1
	mv	s1, a0	! block 1
	fsw	f8, -148(sp)	! block 1
	mv	s0, a1	! block 1
	mv	s7, a2	! block 1
	fsw	f9, -152(sp)	! block 1
loop.19573:
	li	t0, 4	! block 2
	blt	t0, s1, bge_else.25080
	lw	t0, 8(s7)	! block 3
	sw	t0, -156(sp)	! block 3
	la	tmp, l.19574
	flw	f0, 0(tmp)	! block 3
	fsw	f0, 0(s10)	! block 3
	lw	t0, -108(sp)	! block 3
	lw	a1, 0(t0)	! block 3
	lw	a6, -56(sp)	! block 3
	mv	a0, zero	! block 3
	mv	a2, s0	! block 3
	subi	sp, sp, 160	! block 3
	sw	ra, 0(sp)	! block 3
	lw	tmp, 0(a6)	! block 3
	jalr	ra, tmp, 0	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 160	! block 3
	flw	f1, 0(s10)	! block 3
	la	tmp, l.19154
	flw	f0, 0(tmp)	! block 3
	fless	t0, f0, f1	! block 3
	bne	t0, zero, beq_else.25081
	li	t0, 0	! block 5
	jal	zero, beq_cont.25082
beq_else.25081:
	la	tmp, l.19581
	flw	f0, 0(tmp)	! block 6
	fless	t0, f1, f0	! block 6
beq_cont.25082:
	bne	t0, zero, beq_else.25083
	li	t1, -1	! block 8
	slli	t2, s1, 2	! block 8
	lw	t0, -156(sp)	! block 8
	add	t0, t0, t2	! block 8
	sw	t1, 0(t0)	! block 8
	bne	s1, zero, beq_else.25084
	lw	s0, -4(sp)	! block 10
	lw	s1, -8(sp)	! block 10
	lw	s2, -12(sp)	! block 10
	lw	s3, -16(sp)	! block 10
	lw	s4, -20(sp)	! block 10
	lw	s5, -24(sp)	! block 10
	lw	s6, -28(sp)	! block 10
	lw	s7, -32(sp)	! block 10
	lw	s8, -36(sp)	! block 10
	lw	s9, -40(sp)	! block 10
	lw	s10, -44(sp)	! block 10
	ret
beq_else.25084:
	flw	f0, 0(s0)	! block 11
	flw	f1, 0(s3)	! block 11
	fmul	f0, f0, f1	! block 11
	flw	f1, 4(s0)	! block 11
	flw	f2, 4(s3)	! block 11
	fmul	f1, f1, f2	! block 11
	fadd	f0, f0, f1	! block 11
	flw	f1, 8(s0)	! block 11
	flw	f2, 8(s3)	! block 11
	fmul	f1, f1, f2	! block 11
	fadd	f0, f0, f1	! block 11
	fneg	f1, f0	! block 11
	fispos	t0, f1	! block 11
	bne	t0, zero, beq_else.25085
	lw	s0, -4(sp)	! block 12
	lw	s1, -8(sp)	! block 12
	lw	s2, -12(sp)	! block 12
	lw	s3, -16(sp)	! block 12
	lw	s4, -20(sp)	! block 12
	lw	s5, -24(sp)	! block 12
	lw	s6, -28(sp)	! block 12
	lw	s7, -32(sp)	! block 12
	lw	s8, -36(sp)	! block 12
	lw	s9, -40(sp)	! block 12
	lw	s10, -44(sp)	! block 12
	ret
beq_else.25085:
	fsqr	f0, f1	! block 13
	fmul	f1, f0, f1	! block 13
	flw	f0, -148(sp)	! block 13
	fmul	f0, f1, f0	! block 13
	lw	t0, -140(sp)	! block 13
	flw	f1, 0(t0)	! block 13
	fmul	f1, f0, f1	! block 13
	lw	t0, -100(sp)	! block 13
	flw	f0, 0(t0)	! block 13
	fadd	f0, f0, f1	! block 13
	lw	t0, -100(sp)	! block 13
	fsw	f0, 0(t0)	! block 13
	lw	t0, -100(sp)	! block 13
	flw	f0, 4(t0)	! block 13
	fadd	f0, f0, f1	! block 13
	lw	t0, -100(sp)	! block 13
	fsw	f0, 4(t0)	! block 13
	lw	t0, -100(sp)	! block 13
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
	lw	s8, -36(sp)	! block 13
	lw	s9, -40(sp)	! block 13
	lw	s10, -44(sp)	! block 13
	lw	t0, -100(sp)	! block 13
	fsw	f0, 8(t0)	! block 13
	ret
beq_else.25083:
	lw	t0, -128(sp)	! block 9
	lw	s8, 0(t0)	! block 9
	slli	t1, s8, 2	! block 9
	lw	t0, -112(sp)	! block 9
	add	t0, t0, t1	! block 9
	lw	s5, 0(t0)	! block 9
	lw	t0, 8(s5)	! block 9
	sw	t0, -160(sp)	! block 9
	lw	t0, 28(s5)	! block 9
	flw	f1, 0(t0)	! block 9
	flw	f0, -148(sp)	! block 9
	fmul	f0, f1, f0	! block 9
	fsw	f0, -164(sp)	! block 9
	lw	t1, 4(s5)	! block 9
	li	t0, 1	! block 9
	bne	t1, t0, beq_else.25086
	lw	t0, -124(sp)	! block 14
	lw	t0, 0(t0)	! block 14
	la	tmp, l.18240
	flw	f0, 0(tmp)	! block 14
	fsw	f0, 0(s4)	! block 14
	fsw	f0, 4(s4)	! block 14
	fsw	f0, 8(s4)	! block 14
	subi	t1, t0, 1	! block 14
	slli	t0, t1, 2	! block 14
	add	t0, s0, t0	! block 14
	flw	f0, 0(t0)	! block 14
	fiszero	t0, f0	! block 14
	bne	t0, zero, beq_else.25088
	fispos	t0, f0	! block 16
	bne	t0, zero, beq_else.25090
	la	tmp, l.18755
	flw	f0, 0(tmp)	! block 18
	jal	zero, beq_cont.25091
beq_else.25090:
	la	tmp, l.18137
	flw	f0, 0(tmp)	! block 19
beq_cont.25091:
	jal	zero, beq_cont.25089
beq_else.25088:
	la	tmp, l.18240
	flw	f0, 0(tmp)	! block 17
beq_cont.25089:
	fneg	f0, f0	! block 21
	slli	t0, t1, 2	! block 21
	add	t0, s4, t0	! block 21
	fsw	f0, 0(t0)	! block 21
	jal	zero, beq_cont.25087
beq_else.25086:
	li	t0, 2	! block 15
	bne	t1, t0, beq_else.25092
	lw	t0, 16(s5)	! block 22
	flw	f0, 0(t0)	! block 22
	fneg	f0, f0	! block 22
	fsw	f0, 0(s4)	! block 22
	lw	t0, 16(s5)	! block 22
	flw	f0, 4(t0)	! block 22
	fneg	f0, f0	! block 22
	fsw	f0, 4(s4)	! block 22
	lw	t0, 16(s5)	! block 22
	flw	f0, 8(t0)	! block 22
	fneg	f0, f0	! block 22
	fsw	f0, 8(s4)	! block 22
	jal	zero, beq_cont.25093
beq_else.25092:
	lw	a6, -132(sp)	! block 23
	mv	a0, s5	! block 23
	subi	sp, sp, 168	! block 23
	sw	ra, 0(sp)	! block 23
	lw	tmp, 0(a6)	! block 23
	jalr	ra, tmp, 0	! block 23
	lw	ra, 0(sp)	! block 23
	addi	sp, sp, 168	! block 23
beq_cont.25093:
beq_cont.25087:
	flw	f0, 0(s2)	! block 25
	lw	t0, -64(sp)	! block 25
	fsw	f0, 0(t0)	! block 25
	flw	f0, 4(s2)	! block 25
	lw	t0, -64(sp)	! block 25
	fsw	f0, 4(t0)	! block 25
	flw	f0, 8(s2)	! block 25
	lw	t0, -64(sp)	! block 25
	fsw	f0, 8(t0)	! block 25
	lw	a6, -52(sp)	! block 25
	mv	a0, s5	! block 25
	mv	a1, s2	! block 25
	subi	sp, sp, 168	! block 25
	sw	ra, 0(sp)	! block 25
	lw	tmp, 0(a6)	! block 25
	jalr	ra, tmp, 0	! block 25
	lw	ra, 0(sp)	! block 25
	addi	sp, sp, 168	! block 25
	slli	t1, s8, 2	! block 25
	lw	t0, -124(sp)	! block 25
	lw	t0, 0(t0)	! block 25
	add	t1, t1, t0	! block 25
	slli	t2, s1, 2	! block 25
	lw	t0, -156(sp)	! block 25
	add	t0, t0, t2	! block 25
	sw	t1, 0(t0)	! block 25
	lw	t0, 4(s7)	! block 25
	slli	t1, s1, 2	! block 25
	add	t0, t0, t1	! block 25
	lw	t0, 0(t0)	! block 25
	flw	f0, 0(s2)	! block 25
	fsw	f0, 0(t0)	! block 25
	flw	f0, 4(s2)	! block 25
	fsw	f0, 4(t0)	! block 25
	flw	f0, 8(s2)	! block 25
	fsw	f0, 8(t0)	! block 25
	lw	t2, 12(s7)	! block 25
	lw	t0, 28(s5)	! block 25
	flw	f0, 0(t0)	! block 25
	la	tmp, l.19461
	flw	f1, 0(tmp)	! block 25
	fless	t0, f0, f1	! block 25
	li	t1, 0	! block 25
	bne	t0, zero, beq_else.25094
	li	t0, 1	! block 26
	slli	t1, s1, 2	! block 26
	add	t1, t2, t1	! block 26
	sw	t0, 0(t1)	! block 26
	lw	t1, 16(s7)	! block 26
	slli	t0, s1, 2	! block 26
	add	t0, t1, t0	! block 26
	lw	t0, 0(t0)	! block 26
	flw	f0, 0(s6)	! block 26
	fsw	f0, 0(t0)	! block 26
	flw	f0, 4(s6)	! block 26
	fsw	f0, 4(t0)	! block 26
	flw	f0, 8(s6)	! block 26
	fsw	f0, 8(t0)	! block 26
	slli	t0, s1, 2	! block 26
	add	t0, t1, t0	! block 26
	lw	t0, 0(t0)	! block 26
	la	tmp, l.19626
	flw	f1, 0(tmp)	! block 26
	flw	f0, -164(sp)	! block 26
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
	lw	t0, 28(s7)	! block 26
	slli	t1, s1, 2	! block 26
	add	t0, t0, t1	! block 26
	lw	t0, 0(t0)	! block 26
	flw	f0, 0(s4)	! block 26
	fsw	f0, 0(t0)	! block 26
	flw	f0, 4(s4)	! block 26
	fsw	f0, 4(t0)	! block 26
	flw	f0, 8(s4)	! block 26
	fsw	f0, 8(t0)	! block 26
	jal	zero, beq_cont.25095
beq_else.25094:
	slli	t0, s1, 2	! block 27
	add	t0, t2, t0	! block 27
	sw	t1, 0(t0)	! block 27
beq_cont.25095:
	la	tmp, l.19640
	flw	f5, 0(tmp)	! block 28
	flw	f1, 0(s0)	! block 28
	flw	f0, 0(s4)	! block 28
	fmul	f2, f1, f0	! block 28
	flw	f3, 4(s0)	! block 28
	flw	f4, 4(s4)	! block 28
	fmul	f3, f3, f4	! block 28
	fadd	f2, f2, f3	! block 28
	flw	f3, 8(s0)	! block 28
	flw	f4, 8(s4)	! block 28
	fmul	f3, f3, f4	! block 28
	fadd	f2, f2, f3	! block 28
	fmul	f2, f5, f2	! block 28
	fmul	f0, f0, f2	! block 28
	fadd	f0, f0, f1	! block 28
	fsw	f0, 0(s0)	! block 28
	flw	f0, 4(s0)	! block 28
	flw	f1, 4(s4)	! block 28
	fmul	f1, f1, f2	! block 28
	fadd	f0, f0, f1	! block 28
	fsw	f0, 4(s0)	! block 28
	flw	f0, 8(s0)	! block 28
	flw	f1, 8(s4)	! block 28
	fmul	f1, f1, f2	! block 28
	fadd	f0, f0, f1	! block 28
	fsw	f0, 8(s0)	! block 28
	lw	t0, 28(s5)	! block 28
	li	t1, 1	! block 28
	sw	t1, -168(sp)	! block 28
	flw	f1, 4(t0)	! block 28
	flw	f0, -148(sp)	! block 28
	fmul	f0, f1, f0	! block 28
	fsw	f0, -172(sp)	! block 28
	lw	t0, -108(sp)	! block 28
	lw	t0, 0(t0)	! block 28
	li	s9, 0	! block 28
	mv	s8, t0	! block 28
loop.19656:
	slli	t0, s9, 2	! block 29
	add	t0, s8, t0	! block 29
	lw	t0, 0(t0)	! block 29
	sw	t0, -176(sp)	! block 29
	lw	t0, -176(sp)	! block 29
	lw	t2, 0(t0)	! block 29
	li	t0, -1	! block 29
	bne	t2, t0, beq_else.25096
	li	t0, 0	! block 30
	jal	zero, beq_cont.25097
beq_else.25096:
	li	t0, 99	! block 31
	bne	t2, t0, beq_else.25098
	li	t0, 1	! block 32
	jal	zero, beq_cont.25099
beq_else.25098:
	slli	t1, t2, 2	! block 33
	lw	t0, -112(sp)	! block 33
	add	t0, t0, t1	! block 33
	lw	a0, 0(t0)	! block 33
	flw	f0, 0(s2)	! block 33
	lw	t0, 20(a0)	! block 33
	flw	f1, 0(t0)	! block 33
	fsub	f8, f0, f1	! block 33
	flw	f0, 4(s2)	! block 33
	lw	t0, 20(a0)	! block 33
	flw	f1, 4(t0)	! block 33
	fsub	f9, f0, f1	! block 33
	li	t1, 2	! block 33
	flw	f0, 8(s2)	! block 33
	lw	t0, 20(a0)	! block 33
	flw	f1, 8(t0)	! block 33
	fsub	f10, f0, f1	! block 33
	slli	t2, t2, 2	! block 33
	lw	t0, -136(sp)	! block 33
	add	t0, t0, t2	! block 33
	lw	a2, 0(t0)	! block 33
	lw	t2, 4(a0)	! block 33
	lw	t0, -168(sp)	! block 33
	bne	t2, t0, beq_else.25100
	lw	a6, -72(sp)	! block 34
	lw	a1, -48(sp)	! block 34
	subi	sp, sp, 184	! block 34
	sw	ra, 0(sp)	! block 34
	lw	tmp, 0(a6)	! block 34
	jalr	ra, tmp, 0	! block 34
	lw	ra, 0(sp)	! block 34
	addi	sp, sp, 184	! block 34
	jal	zero, beq_cont.25101
beq_else.25100:
	bne	t2, t1, beq_else.25102
	flw	f0, 0(a2)	! block 36
	fisneg	t0, f0	! block 36
	bne	t0, zero, beq_else.25104
	li	a0, 0	! block 38
	jal	zero, beq_cont.25105
beq_else.25104:
	flw	f0, 4(a2)	! block 39
	fmul	f0, f0, f8	! block 39
	flw	f1, 8(a2)	! block 39
	fmul	f1, f1, f9	! block 39
	fadd	f0, f0, f1	! block 39
	flw	f1, 12(a2)	! block 39
	fmul	f1, f1, f10	! block 39
	fadd	f0, f0, f1	! block 39
	lw	t0, -80(sp)	! block 39
	fsw	f0, 0(t0)	! block 39
	li	a0, 1	! block 39
beq_cont.25105:
	jal	zero, beq_cont.25103
beq_else.25102:
	lw	a6, -68(sp)	! block 37
	mv	a1, a2	! block 37
	subi	sp, sp, 184	! block 37
	sw	ra, 0(sp)	! block 37
	lw	tmp, 0(a6)	! block 37
	jalr	ra, tmp, 0	! block 37
	lw	ra, 0(sp)	! block 37
	addi	sp, sp, 184	! block 37
beq_cont.25103:
beq_cont.25101:
	bne	a0, zero, beq_else.25106
	li	t0, 0	! block 43
	jal	zero, beq_cont.25107
beq_else.25106:
	lw	t0, -80(sp)	! block 44
	flw	f0, 0(t0)	! block 44
	la	tmp, l.19154
	flw	f1, 0(tmp)	! block 44
	fless	t0, f0, f1	! block 44
	li	t1, 0	! block 44
	sw	t1, -180(sp)	! block 44
	bne	t0, zero, beq_else.25108
	li	t0, 0	! block 45
	jal	zero, beq_cont.25109
beq_else.25108:
	li	t0, 1	! block 46
	sw	t0, -184(sp)	! block 46
	lw	t0, -176(sp)	! block 46
	sw	t0, -188(sp)	! block 46
loop.19684:
	lw	t0, -184(sp)	! block 47
	slli	t1, t0, 2	! block 47
	lw	t0, -188(sp)	! block 47
	add	t0, t0, t1	! block 47
	lw	t1, 0(t0)	! block 47
	li	t0, -1	! block 47
	bne	t1, t0, beq_else.25110
	li	t0, 0	! block 48
	jal	zero, beq_cont.25111
beq_else.25110:
	slli	t1, t1, 2	! block 49
	lw	t0, -144(sp)	! block 49
	add	t0, t0, t1	! block 49
	lw	a1, 0(t0)	! block 49
	lw	a6, -92(sp)	! block 49
	lw	a0, -180(sp)	! block 49
	subi	sp, sp, 192	! block 49
	sw	ra, 0(sp)	! block 49
	lw	tmp, 0(a6)	! block 49
	jalr	ra, tmp, 0	! block 49
	lw	ra, 0(sp)	! block 49
	addi	sp, sp, 192	! block 49
	bne	a0, zero, beq_else.25112
	lw	t0, -184(sp)	! block 50
	addi	t0, t0, 1	! block 50
	lw	t1, -188(sp)	! block 50
	sw	t0, -184(sp)	! block 50
	sw	t1, -188(sp)	! block 50
	beq zero, zero, 	loop.19684
	jal	zero, beq_cont.25113
beq_else.25112:
	li	t0, 1	! block 51
beq_cont.25113:
beq_cont.25111:
	bne	t0, zero, beq_else.25114
	li	t0, 0	! block 55
	jal	zero, beq_cont.25115
beq_else.25114:
	li	t0, 1	! block 56
beq_cont.25115:
beq_cont.25109:
beq_cont.25107:
beq_cont.25099:
	li	t1, 0	! block 60
	sw	t1, -192(sp)	! block 60
	bne	t0, zero, beq_else.25116
	addi	t1, s9, 1	! block 61
	mv	t0, s8	! block 61
	mv	s9, t1	! block 61
	mv	s8, t0	! block 61
	beq zero, zero, 	loop.19656
	jal	zero, beq_cont.25117
beq_else.25116:
	li	t0, 1	! block 62
	sw	t0, -196(sp)	! block 62
	lw	t0, -176(sp)	! block 62
	sw	t0, -200(sp)	! block 62
loop.19691:
	lw	t0, -196(sp)	! block 63
	slli	t1, t0, 2	! block 63
	lw	t0, -200(sp)	! block 63
	add	t0, t0, t1	! block 63
	lw	t1, 0(t0)	! block 63
	li	t0, -1	! block 63
	bne	t1, t0, beq_else.25118
	li	t0, 0	! block 64
	jal	zero, beq_cont.25119
beq_else.25118:
	slli	t1, t1, 2	! block 65
	lw	t0, -144(sp)	! block 65
	add	t0, t0, t1	! block 65
	lw	a1, 0(t0)	! block 65
	lw	a6, -92(sp)	! block 65
	lw	a0, -192(sp)	! block 65
	subi	sp, sp, 208	! block 65
	sw	ra, 0(sp)	! block 65
	lw	tmp, 0(a6)	! block 65
	jalr	ra, tmp, 0	! block 65
	lw	ra, 0(sp)	! block 65
	addi	sp, sp, 208	! block 65
	bne	a0, zero, beq_else.25120
	lw	t0, -196(sp)	! block 66
	addi	t0, t0, 1	! block 66
	lw	t1, -200(sp)	! block 66
	sw	t0, -196(sp)	! block 66
	sw	t1, -200(sp)	! block 66
	beq zero, zero, 	loop.19691
	jal	zero, beq_cont.25121
beq_else.25120:
	li	t0, 1	! block 67
beq_cont.25121:
beq_cont.25119:
	bne	t0, zero, beq_else.25122
	addi	t1, s9, 1	! block 71
	mv	t0, s8	! block 71
	mv	s9, t1	! block 71
	mv	s8, t0	! block 71
	beq zero, zero, 	loop.19656
	jal	zero, beq_cont.25123
beq_else.25122:
	li	t0, 1	! block 72
beq_cont.25123:
beq_cont.25117:
beq_cont.25097:
	bne	t0, zero, beq_else.25124
	flw	f0, 0(s4)	! block 77
	flw	f1, 0(s3)	! block 77
	fmul	f0, f0, f1	! block 77
	flw	f1, 4(s4)	! block 77
	flw	f2, 4(s3)	! block 77
	fmul	f1, f1, f2	! block 77
	fadd	f0, f0, f1	! block 77
	flw	f1, 8(s4)	! block 77
	flw	f2, 8(s3)	! block 77
	fmul	f1, f1, f2	! block 77
	fadd	f0, f0, f1	! block 77
	fneg	f1, f0	! block 77
	flw	f0, -164(sp)	! block 77
	fmul	f3, f1, f0	! block 77
	flw	f0, 0(s0)	! block 77
	flw	f1, 0(s3)	! block 77
	fmul	f0, f0, f1	! block 77
	flw	f1, 4(s0)	! block 77
	flw	f2, 4(s3)	! block 77
	fmul	f1, f1, f2	! block 77
	fadd	f0, f0, f1	! block 77
	flw	f1, 8(s0)	! block 77
	flw	f2, 8(s3)	! block 77
	fmul	f1, f1, f2	! block 77
	fadd	f0, f0, f1	! block 77
	fneg	f2, f0	! block 77
	fispos	t0, f3	! block 77
	bne	t0, zero, beq_else.25126
	jal	zero, beq_cont.25127
beq_else.25126:
	lw	t0, -100(sp)	! block 80
	flw	f0, 0(t0)	! block 80
	flw	f1, 0(s6)	! block 80
	fmul	f1, f1, f3	! block 80
	fadd	f0, f0, f1	! block 80
	lw	t0, -100(sp)	! block 80
	fsw	f0, 0(t0)	! block 80
	lw	t0, -100(sp)	! block 80
	flw	f0, 4(t0)	! block 80
	flw	f1, 4(s6)	! block 80
	fmul	f1, f1, f3	! block 80
	fadd	f0, f0, f1	! block 80
	lw	t0, -100(sp)	! block 80
	fsw	f0, 4(t0)	! block 80
	lw	t0, -100(sp)	! block 80
	flw	f0, 8(t0)	! block 80
	flw	f1, 8(s6)	! block 80
	fmul	f1, f1, f3	! block 80
	fadd	f0, f0, f1	! block 80
	lw	t0, -100(sp)	! block 80
	fsw	f0, 8(t0)	! block 80
beq_cont.25127:
	fispos	t0, f2	! block 81
	bne	t0, zero, beq_else.25128
	jal	zero, beq_cont.25129
beq_else.25128:
	fsqr	f0, f2	! block 83
	fsqr	f1, f0	! block 83
	flw	f0, -172(sp)	! block 83
	fmul	f1, f1, f0	! block 83
	lw	t0, -100(sp)	! block 83
	flw	f0, 0(t0)	! block 83
	fadd	f0, f0, f1	! block 83
	lw	t0, -100(sp)	! block 83
	fsw	f0, 0(t0)	! block 83
	lw	t0, -100(sp)	! block 83
	flw	f0, 4(t0)	! block 83
	fadd	f0, f0, f1	! block 83
	lw	t0, -100(sp)	! block 83
	fsw	f0, 4(t0)	! block 83
	lw	t0, -100(sp)	! block 83
	flw	f0, 8(t0)	! block 83
	fadd	f0, f0, f1	! block 83
	lw	t0, -100(sp)	! block 83
	fsw	f0, 8(t0)	! block 83
beq_cont.25129:
	jal	zero, beq_cont.25125
beq_else.25124:
beq_cont.25125:
	flw	f0, 0(s2)	! block 85
	lw	t0, -60(sp)	! block 85
	fsw	f0, 0(t0)	! block 85
	flw	f0, 4(s2)	! block 85
	lw	t0, -60(sp)	! block 85
	fsw	f0, 4(t0)	! block 85
	flw	f0, 8(s2)	! block 85
	lw	t0, -60(sp)	! block 85
	fsw	f0, 8(t0)	! block 85
	lw	t0, -120(sp)	! block 85
	lw	t0, 0(t0)	! block 85
	subi	a1, t0, 1	! block 85
	lw	a6, -96(sp)	! block 85
	mv	a0, s2	! block 85
	subi	sp, sp, 208	! block 85
	sw	ra, 0(sp)	! block 85
	lw	tmp, 0(a6)	! block 85
	jalr	ra, tmp, 0	! block 85
	lw	ra, 0(sp)	! block 85
	addi	sp, sp, 208	! block 85
	lw	t0, -116(sp)	! block 85
	lw	t0, 0(t0)	! block 85
	subi	t0, t0, 1	! block 85
	sw	t0, -204(sp)	! block 85
	flw	f0, -164(sp)	! block 85
	fsw	f0, -208(sp)	! block 85
	flw	f0, -172(sp)	! block 85
	fsw	f0, -212(sp)	! block 85
	mv	s9, s0	! block 85
loop.19739:
	lw	t0, -204(sp)	! block 86
	blt	t0, zero, bge_else.25130
	lw	t0, -204(sp)	! block 87
	slli	t1, t0, 2	! block 87
	lw	t0, -104(sp)	! block 87
	add	t0, t0, t1	! block 87
	lw	t0, 0(t0)	! block 87
	sw	t0, -216(sp)	! block 87
	lw	t0, -216(sp)	! block 87
	lw	t0, 4(t0)	! block 87
	sw	t0, -220(sp)	! block 87
	la	tmp, l.19574
	flw	f0, 0(tmp)	! block 87
	fsw	f0, 0(s10)	! block 87
	li	t0, 0	! block 87
	sw	t0, -224(sp)	! block 87
	lw	t0, -108(sp)	! block 87
	lw	t0, 0(t0)	! block 87
	li	t1, 0	! block 87
	sw	t1, -228(sp)	! block 87
	sw	t0, -232(sp)	! block 87
	lw	s8, -220(sp)	! block 87
loop.19743:
	lw	t0, -228(sp)	! block 89
	slli	t1, t0, 2	! block 89
	lw	t0, -232(sp)	! block 89
	add	t0, t0, t1	! block 89
	lw	t0, 0(t0)	! block 89
	sw	t0, -236(sp)	! block 89
	lw	t0, -236(sp)	! block 89
	lw	a0, 0(t0)	! block 89
	li	t0, -1	! block 89
	sw	t0, -240(sp)	! block 89
	lw	t0, -240(sp)	! block 89
	bne	a0, t0, beq_else.25132
	jal	zero, beq_cont.25133
beq_else.25132:
	li	t0, 99	! block 91
	bne	a0, t0, beq_else.25134
	li	t0, 1	! block 92
	sw	t0, -244(sp)	! block 92
	lw	t0, -236(sp)	! block 92
	sw	t0, -248(sp)	! block 92
	sw	s8, -252(sp)	! block 92
loop.19759:
	lw	t0, -244(sp)	! block 94
	slli	t1, t0, 2	! block 94
	lw	t0, -248(sp)	! block 94
	add	t0, t0, t1	! block 94
	lw	t1, 0(t0)	! block 94
	lw	t0, -240(sp)	! block 94
	bne	t1, t0, beq_else.25136
	jal	zero, beq_cont.25137
beq_else.25136:
	slli	t1, t1, 2	! block 96
	lw	t0, -144(sp)	! block 96
	add	t0, t0, t1	! block 96
	lw	a1, 0(t0)	! block 96
	lw	a6, -84(sp)	! block 96
	lw	a0, -224(sp)	! block 96
	lw	a2, -252(sp)	! block 96
	subi	sp, sp, 256	! block 96
	sw	ra, 0(sp)	! block 96
	lw	tmp, 0(a6)	! block 96
	jalr	ra, tmp, 0	! block 96
	lw	ra, 0(sp)	! block 96
	addi	sp, sp, 256	! block 96
	lw	t0, -244(sp)	! block 96
	addi	t0, t0, 1	! block 96
	lw	t1, -248(sp)	! block 96
	lw	t2, -252(sp)	! block 96
	sw	t0, -244(sp)	! block 96
	sw	t1, -248(sp)	! block 96
	sw	t2, -252(sp)	! block 96
	beq zero, zero, 	loop.19759
beq_cont.25137:
	jal	zero, beq_cont.25135
beq_else.25134:
	lw	a6, -76(sp)	! block 93
	mv	a1, s8	! block 93
	subi	sp, sp, 256	! block 93
	sw	ra, 0(sp)	! block 93
	lw	tmp, 0(a6)	! block 93
	jalr	ra, tmp, 0	! block 93
	lw	ra, 0(sp)	! block 93
	addi	sp, sp, 256	! block 93
	bne	a0, zero, beq_else.25138
	jal	zero, beq_cont.25139
beq_else.25138:
	lw	t0, -80(sp)	! block 100
	flw	f1, 0(t0)	! block 100
	flw	f0, 0(s10)	! block 100
	fless	t0, f1, f0	! block 100
	li	t1, 0	! block 100
	sw	t1, -256(sp)	! block 100
	bne	t0, zero, beq_else.25140
	jal	zero, beq_cont.25141
beq_else.25140:
	li	t0, 1	! block 102
	sw	t0, -260(sp)	! block 102
	lw	t0, -236(sp)	! block 102
	sw	t0, -264(sp)	! block 102
	sw	s8, -268(sp)	! block 102
loop.19750:
	lw	t0, -260(sp)	! block 103
	slli	t1, t0, 2	! block 103
	lw	t0, -264(sp)	! block 103
	add	t0, t0, t1	! block 103
	lw	t1, 0(t0)	! block 103
	li	t0, -1	! block 103
	bne	t1, t0, beq_else.25142
	jal	zero, beq_cont.25143
beq_else.25142:
	slli	t1, t1, 2	! block 105
	lw	t0, -144(sp)	! block 105
	add	t0, t0, t1	! block 105
	lw	a1, 0(t0)	! block 105
	lw	a6, -84(sp)	! block 105
	lw	a0, -256(sp)	! block 105
	lw	a2, -268(sp)	! block 105
	subi	sp, sp, 272	! block 105
	sw	ra, 0(sp)	! block 105
	lw	tmp, 0(a6)	! block 105
	jalr	ra, tmp, 0	! block 105
	lw	ra, 0(sp)	! block 105
	addi	sp, sp, 272	! block 105
	lw	t0, -260(sp)	! block 105
	addi	t0, t0, 1	! block 105
	lw	t1, -264(sp)	! block 105
	lw	t2, -268(sp)	! block 105
	sw	t0, -260(sp)	! block 105
	sw	t1, -264(sp)	! block 105
	sw	t2, -268(sp)	! block 105
	beq zero, zero, 	loop.19750
beq_cont.25143:
beq_cont.25141:
beq_cont.25139:
beq_cont.25135:
	lw	t0, -228(sp)	! block 110
	addi	t1, t0, 1	! block 110
	lw	t2, -232(sp)	! block 110
	mv	t0, s8	! block 110
	sw	t1, -228(sp)	! block 110
	sw	t2, -232(sp)	! block 110
	mv	s8, t0	! block 110
	beq zero, zero, 	loop.19743
beq_cont.25133:
	flw	f1, 0(s10)	! block 112
	la	tmp, l.19154
	flw	f0, 0(tmp)	! block 112
	fless	t0, f0, f1	! block 112
	bne	t0, zero, beq_else.25144
	li	t0, 0	! block 113
	jal	zero, beq_cont.25145
beq_else.25144:
	la	tmp, l.19581
	flw	f0, 0(tmp)	! block 114
	fless	t0, f1, f0	! block 114
beq_cont.25145:
	li	a0, 0	! block 115
	bne	t0, zero, beq_else.25146
	jal	zero, beq_cont.25147
beq_else.25146:
	lw	t0, -128(sp)	! block 117
	lw	t0, 0(t0)	! block 117
	slli	t1, t0, 2	! block 117
	lw	t0, -124(sp)	! block 117
	lw	t0, 0(t0)	! block 117
	add	t1, t1, t0	! block 117
	lw	t0, -216(sp)	! block 117
	lw	t0, 0(t0)	! block 117
	bne	t1, t0, beq_else.25148
	lw	t0, -108(sp)	! block 118
	lw	a1, 0(t0)	! block 118
	lw	a6, -88(sp)	! block 118
	subi	sp, sp, 272	! block 118
	sw	ra, 0(sp)	! block 118
	lw	tmp, 0(a6)	! block 118
	jalr	ra, tmp, 0	! block 118
	lw	ra, 0(sp)	! block 118
	addi	sp, sp, 272	! block 118
	bne	a0, zero, beq_else.25150
	lw	t0, -220(sp)	! block 120
	lw	t0, 0(t0)	! block 120
	flw	f0, 0(s4)	! block 120
	flw	f1, 0(t0)	! block 120
	fmul	f0, f0, f1	! block 120
	flw	f1, 4(s4)	! block 120
	flw	f2, 4(t0)	! block 120
	fmul	f1, f1, f2	! block 120
	fadd	f0, f0, f1	! block 120
	flw	f1, 8(s4)	! block 120
	flw	f2, 8(t0)	! block 120
	fmul	f1, f1, f2	! block 120
	fadd	f1, f0, f1	! block 120
	lw	t0, -216(sp)	! block 120
	flw	f4, 8(t0)	! block 120
	flw	f0, -208(sp)	! block 120
	fmul	f0, f0, f4	! block 120
	fmul	f3, f0, f1	! block 120
	lw	t0, -220(sp)	! block 120
	lw	t0, 0(t0)	! block 120
	flw	f0, 0(s9)	! block 120
	flw	f1, 0(t0)	! block 120
	fmul	f0, f0, f1	! block 120
	flw	f1, 4(s9)	! block 120
	flw	f2, 4(t0)	! block 120
	fmul	f1, f1, f2	! block 120
	fadd	f0, f0, f1	! block 120
	flw	f1, 8(s9)	! block 120
	flw	f2, 8(t0)	! block 120
	fmul	f1, f1, f2	! block 120
	fadd	f0, f0, f1	! block 120
	fmul	f2, f0, f4	! block 120
	fispos	t0, f3	! block 120
	bne	t0, zero, beq_else.25152
	jal	zero, beq_cont.25153
beq_else.25152:
	lw	t0, -100(sp)	! block 123
	flw	f0, 0(t0)	! block 123
	flw	f1, 0(s6)	! block 123
	fmul	f1, f1, f3	! block 123
	fadd	f0, f0, f1	! block 123
	lw	t0, -100(sp)	! block 123
	fsw	f0, 0(t0)	! block 123
	lw	t0, -100(sp)	! block 123
	flw	f0, 4(t0)	! block 123
	flw	f1, 4(s6)	! block 123
	fmul	f1, f1, f3	! block 123
	fadd	f0, f0, f1	! block 123
	lw	t0, -100(sp)	! block 123
	fsw	f0, 4(t0)	! block 123
	lw	t0, -100(sp)	! block 123
	flw	f0, 8(t0)	! block 123
	flw	f1, 8(s6)	! block 123
	fmul	f1, f1, f3	! block 123
	fadd	f0, f0, f1	! block 123
	lw	t0, -100(sp)	! block 123
	fsw	f0, 8(t0)	! block 123
beq_cont.25153:
	fispos	t0, f2	! block 124
	bne	t0, zero, beq_else.25154
	jal	zero, beq_cont.25155
beq_else.25154:
	fsqr	f0, f2	! block 126
	fsqr	f1, f0	! block 126
	flw	f0, -212(sp)	! block 126
	fmul	f1, f1, f0	! block 126
	lw	t0, -100(sp)	! block 126
	flw	f0, 0(t0)	! block 126
	fadd	f0, f0, f1	! block 126
	lw	t0, -100(sp)	! block 126
	fsw	f0, 0(t0)	! block 126
	lw	t0, -100(sp)	! block 126
	flw	f0, 4(t0)	! block 126
	fadd	f0, f0, f1	! block 126
	lw	t0, -100(sp)	! block 126
	fsw	f0, 4(t0)	! block 126
	lw	t0, -100(sp)	! block 126
	flw	f0, 8(t0)	! block 126
	fadd	f0, f0, f1	! block 126
	lw	t0, -100(sp)	! block 126
	fsw	f0, 8(t0)	! block 126
beq_cont.25155:
	jal	zero, beq_cont.25151
beq_else.25150:
beq_cont.25151:
	jal	zero, beq_cont.25149
beq_else.25148:
beq_cont.25149:
beq_cont.25147:
	lw	t0, -204(sp)	! block 130
	subi	t1, t0, 1	! block 130
	flw	f0, -208(sp)	! block 130
	flw	f1, -212(sp)	! block 130
	mv	t0, s9	! block 130
	sw	t1, -204(sp)	! block 130
	fsw	f0, -208(sp)	! block 130
	fsw	f1, -212(sp)	! block 130
	mv	s9, t0	! block 130
	beq zero, zero, 	loop.19739
	jal	zero, bge_cont.25131
bge_else.25130:
bge_cont.25131:
	la	tmp, l.19808
	flw	f1, 0(tmp)	! block 132
	flw	f0, -148(sp)	! block 132
	fless	t0, f1, f0	! block 132
	bne	t0, zero, beq_else.25156
	lw	s0, -4(sp)	! block 133
	lw	s1, -8(sp)	! block 133
	lw	s2, -12(sp)	! block 133
	lw	s3, -16(sp)	! block 133
	lw	s4, -20(sp)	! block 133
	lw	s5, -24(sp)	! block 133
	lw	s6, -28(sp)	! block 133
	lw	s7, -32(sp)	! block 133
	lw	s8, -36(sp)	! block 133
	lw	s9, -40(sp)	! block 133
	lw	s10, -44(sp)	! block 133
	ret
beq_else.25156:
	li	t0, 4	! block 134
	blt	s1, t0, bge_else.25157
	jal	zero, bge_cont.25158
bge_else.25157:
	addi	t0, s1, 1	! block 136
	li	t1, -1	! block 136
	slli	t2, t0, 2	! block 136
	lw	t0, -156(sp)	! block 136
	add	t0, t0, t2	! block 136
	sw	t1, 0(t0)	! block 136
bge_cont.25158:
	li	t1, 2	! block 137
	lw	t0, -160(sp)	! block 137
	bne	t0, t1, beq_else.25159
	la	tmp, l.18137
	flw	f0, 0(tmp)	! block 138
	lw	t0, 28(s5)	! block 138
	flw	f1, 0(t0)	! block 138
	fsub	f1, f0, f1	! block 138
	flw	f0, -148(sp)	! block 138
	fmul	f1, f1, f0	! block 138
	addi	t2, s1, 1	! block 138
	flw	f2, 0(s10)	! block 138
	flw	f0, -152(sp)	! block 138
	fadd	f0, f2, f0	! block 138
	mv	t1, s0	! block 138
	mv	t0, s7	! block 138
	mv	s1, t2	! block 138
	fsw	f1, -148(sp)	! block 138
	mv	s0, t1	! block 138
	mv	s7, t0	! block 138
	fsw	f0, -152(sp)	! block 138
	beq zero, zero, 	loop.19573
beq_else.25159:
	lw	s0, -4(sp)	! block 139
	lw	s1, -8(sp)	! block 139
	lw	s2, -12(sp)	! block 139
	lw	s3, -16(sp)	! block 139
	lw	s4, -20(sp)	! block 139
	lw	s5, -24(sp)	! block 139
	lw	s6, -28(sp)	! block 139
	lw	s7, -32(sp)	! block 139
	lw	s8, -36(sp)	! block 139
	lw	s9, -40(sp)	! block 139
	lw	s10, -44(sp)	! block 139
	ret
bge_else.25080:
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
trace_diffuse_ray.2871:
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
	mv	t0, a6	! block 1
	mv	s3, a0	! block 1
	fsw	f8, -48(sp)	! block 1
	lw	t1, 80(t0)	! block 1
	sw	t1, -52(sp)	! block 1
	lw	t1, 76(t0)	! block 1
	sw	t1, -56(sp)	! block 1
	lw	a6, 72(t0)	! block 1
	lw	s2, 68(t0)	! block 1
	lw	t1, 64(t0)	! block 1
	sw	t1, -60(sp)	! block 1
	lw	t1, 60(t0)	! block 1
	sw	t1, -64(sp)	! block 1
	lw	t1, 56(t0)	! block 1
	sw	t1, -68(sp)	! block 1
	lw	s6, 52(t0)	! block 1
	lw	s8, 48(t0)	! block 1
	lw	s0, 44(t0)	! block 1
	lw	s10, 40(t0)	! block 1
	lw	t1, 36(t0)	! block 1
	sw	t1, -72(sp)	! block 1
	lw	t1, 32(t0)	! block 1
	sw	t1, -76(sp)	! block 1
	lw	s4, 28(t0)	! block 1
	lw	s1, 24(t0)	! block 1
	lw	s5, 20(t0)	! block 1
	lw	s7, 16(t0)	! block 1
	lw	t1, 12(t0)	! block 1
	sw	t1, -80(sp)	! block 1
	lw	t1, 8(t0)	! block 1
	sw	t1, -84(sp)	! block 1
	lw	s9, 4(t0)	! block 1
	la	tmp, l.19574
	flw	f0, 0(tmp)	! block 1
	fsw	f0, 0(s2)	! block 1
	lw	a1, 0(s0)	! block 1
	mv	a0, zero	! block 1
	mv	a2, s3	! block 1
	subi	sp, sp, 88	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(a6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 88	! block 1
	flw	f1, 0(s2)	! block 1
	la	tmp, l.19154
	flw	f0, 0(tmp)	! block 1
	fless	t0, f0, f1	! block 1
	bne	t0, zero, beq_else.25160
	li	t0, 0	! block 2
	jal	zero, beq_cont.25161
beq_else.25160:
	la	tmp, l.19581
	flw	f0, 0(tmp)	! block 3
	fless	t0, f1, f0	! block 3
beq_cont.25161:
	bne	t0, zero, beq_else.25162
	lw	s0, -4(sp)	! block 5
	lw	s1, -8(sp)	! block 5
	lw	s2, -12(sp)	! block 5
	lw	s3, -16(sp)	! block 5
	lw	s4, -20(sp)	! block 5
	lw	s5, -24(sp)	! block 5
	lw	s6, -28(sp)	! block 5
	lw	s7, -32(sp)	! block 5
	lw	s8, -36(sp)	! block 5
	lw	s9, -40(sp)	! block 5
	lw	s10, -44(sp)	! block 5
	ret
beq_else.25162:
	lw	t0, 0(s5)	! block 6
	slli	t0, t0, 2	! block 6
	add	t0, s10, t0	! block 6
	lw	t0, 0(t0)	! block 6
	sw	t0, -88(sp)	! block 6
	lw	t2, 0(s3)	! block 6
	lw	t0, -88(sp)	! block 6
	lw	t1, 4(t0)	! block 6
	li	t0, 1	! block 6
	bne	t1, t0, beq_else.25163
	lw	t1, 0(s4)	! block 7
	la	tmp, l.18240
	flw	f0, 0(tmp)	! block 7
	lw	t0, -72(sp)	! block 7
	fsw	f0, 0(t0)	! block 7
	lw	t0, -72(sp)	! block 7
	fsw	f0, 4(t0)	! block 7
	lw	t0, -72(sp)	! block 7
	fsw	f0, 8(t0)	! block 7
	subi	t1, t1, 1	! block 7
	slli	t0, t1, 2	! block 7
	add	t0, t2, t0	! block 7
	flw	f0, 0(t0)	! block 7
	fiszero	t0, f0	! block 7
	bne	t0, zero, beq_else.25165
	fispos	t0, f0	! block 9
	bne	t0, zero, beq_else.25167
	la	tmp, l.18755
	flw	f0, 0(tmp)	! block 11
	jal	zero, beq_cont.25168
beq_else.25167:
	la	tmp, l.18137
	flw	f0, 0(tmp)	! block 12
beq_cont.25168:
	jal	zero, beq_cont.25166
beq_else.25165:
	la	tmp, l.18240
	flw	f0, 0(tmp)	! block 10
beq_cont.25166:
	fneg	f0, f0	! block 14
	slli	t1, t1, 2	! block 14
	lw	t0, -72(sp)	! block 14
	add	t0, t0, t1	! block 14
	fsw	f0, 0(t0)	! block 14
	jal	zero, beq_cont.25164
beq_else.25163:
	li	t0, 2	! block 8
	bne	t1, t0, beq_else.25169
	lw	t0, -88(sp)	! block 15
	lw	t0, 16(t0)	! block 15
	flw	f0, 0(t0)	! block 15
	fneg	f0, f0	! block 15
	lw	t0, -72(sp)	! block 15
	fsw	f0, 0(t0)	! block 15
	lw	t0, -88(sp)	! block 15
	lw	t0, 16(t0)	! block 15
	flw	f0, 4(t0)	! block 15
	fneg	f0, f0	! block 15
	lw	t0, -72(sp)	! block 15
	fsw	f0, 4(t0)	! block 15
	lw	t0, -88(sp)	! block 15
	lw	t0, 16(t0)	! block 15
	flw	f0, 8(t0)	! block 15
	fneg	f0, f0	! block 15
	lw	t0, -72(sp)	! block 15
	fsw	f0, 8(t0)	! block 15
	jal	zero, beq_cont.25170
beq_else.25169:
	mv	a6, s7	! block 16
	lw	a0, -88(sp)	! block 16
	subi	sp, sp, 96	! block 16
	sw	ra, 0(sp)	! block 16
	lw	tmp, 0(a6)	! block 16
	jalr	ra, tmp, 0	! block 16
	lw	ra, 0(sp)	! block 16
	addi	sp, sp, 96	! block 16
beq_cont.25170:
beq_cont.25164:
	lw	a6, -56(sp)	! block 18
	lw	a0, -88(sp)	! block 18
	mv	a1, s1	! block 18
	subi	sp, sp, 96	! block 18
	sw	ra, 0(sp)	! block 18
	lw	tmp, 0(a6)	! block 18
	jalr	ra, tmp, 0	! block 18
	lw	ra, 0(sp)	! block 18
	addi	sp, sp, 96	! block 18
	lw	t0, 0(s0)	! block 18
	li	s2, 0	! block 18
	mv	s5, t0	! block 18
loop.19855:
	slli	t0, s2, 2	! block 19
	add	t0, s5, t0	! block 19
	lw	s0, 0(t0)	! block 19
	lw	t3, 0(s0)	! block 19
	li	t0, -1	! block 19
	bne	t3, t0, beq_else.25171
	li	t0, 0	! block 20
	jal	zero, beq_cont.25172
beq_else.25171:
	li	t0, 99	! block 21
	bne	t3, t0, beq_else.25173
	li	t0, 1	! block 22
	jal	zero, beq_cont.25174
beq_else.25173:
	slli	t0, t3, 2	! block 23
	add	t0, s10, t0	! block 23
	lw	a0, 0(t0)	! block 23
	flw	f0, 0(s1)	! block 23
	lw	t0, 20(a0)	! block 23
	flw	f1, 0(t0)	! block 23
	fsub	f8, f0, f1	! block 23
	li	t1, 1	! block 23
	flw	f0, 4(s1)	! block 23
	lw	t0, 20(a0)	! block 23
	flw	f1, 4(t0)	! block 23
	fsub	f9, f0, f1	! block 23
	li	t2, 2	! block 23
	flw	f0, 8(s1)	! block 23
	lw	t0, 20(a0)	! block 23
	flw	f1, 8(t0)	! block 23
	fsub	f10, f0, f1	! block 23
	slli	t3, t3, 2	! block 23
	lw	t0, -84(sp)	! block 23
	add	t0, t0, t3	! block 23
	lw	a2, 0(t0)	! block 23
	lw	t0, 4(a0)	! block 23
	bne	t0, t1, beq_else.25175
	lw	a6, -68(sp)	! block 24
	lw	a1, -52(sp)	! block 24
	subi	sp, sp, 96	! block 24
	sw	ra, 0(sp)	! block 24
	lw	tmp, 0(a6)	! block 24
	jalr	ra, tmp, 0	! block 24
	lw	ra, 0(sp)	! block 24
	addi	sp, sp, 96	! block 24
	jal	zero, beq_cont.25176
beq_else.25175:
	bne	t0, t2, beq_else.25177
	flw	f0, 0(a2)	! block 26
	fisneg	t0, f0	! block 26
	bne	t0, zero, beq_else.25179
	li	a0, 0	! block 28
	jal	zero, beq_cont.25180
beq_else.25179:
	flw	f0, 4(a2)	! block 29
	fmul	f0, f0, f8	! block 29
	flw	f1, 8(a2)	! block 29
	fmul	f1, f1, f9	! block 29
	fadd	f0, f0, f1	! block 29
	flw	f1, 12(a2)	! block 29
	fmul	f1, f1, f10	! block 29
	fadd	f0, f0, f1	! block 29
	fsw	f0, 0(s6)	! block 29
	li	a0, 1	! block 29
beq_cont.25180:
	jal	zero, beq_cont.25178
beq_else.25177:
	lw	a6, -64(sp)	! block 27
	mv	a1, a2	! block 27
	subi	sp, sp, 96	! block 27
	sw	ra, 0(sp)	! block 27
	lw	tmp, 0(a6)	! block 27
	jalr	ra, tmp, 0	! block 27
	lw	ra, 0(sp)	! block 27
	addi	sp, sp, 96	! block 27
beq_cont.25178:
beq_cont.25176:
	bne	a0, zero, beq_else.25181
	li	t0, 0	! block 33
	jal	zero, beq_cont.25182
beq_else.25181:
	flw	f0, 0(s6)	! block 34
	la	tmp, l.19154
	flw	f1, 0(tmp)	! block 34
	fless	t0, f0, f1	! block 34
	li	s7, 0	! block 34
	bne	t0, zero, beq_else.25183
	li	t0, 0	! block 35
	jal	zero, beq_cont.25184
beq_else.25183:
	li	s3, 1	! block 36
	mv	s4, s0	! block 36
loop.19883:
	slli	t0, s3, 2	! block 37
	add	t0, s4, t0	! block 37
	lw	t1, 0(t0)	! block 37
	li	t0, -1	! block 37
	bne	t1, t0, beq_else.25185
	li	t0, 0	! block 38
	jal	zero, beq_cont.25186
beq_else.25185:
	slli	t0, t1, 2	! block 39
	add	t0, s9, t0	! block 39
	lw	a1, 0(t0)	! block 39
	mv	a6, s8	! block 39
	mv	a0, s7	! block 39
	subi	sp, sp, 96	! block 39
	sw	ra, 0(sp)	! block 39
	lw	tmp, 0(a6)	! block 39
	jalr	ra, tmp, 0	! block 39
	lw	ra, 0(sp)	! block 39
	addi	sp, sp, 96	! block 39
	bne	a0, zero, beq_else.25187
	addi	t1, s3, 1	! block 40
	mv	t0, s4	! block 40
	mv	s3, t1	! block 40
	mv	s4, t0	! block 40
	beq zero, zero, 	loop.19883
	jal	zero, beq_cont.25188
beq_else.25187:
	li	t0, 1	! block 41
beq_cont.25188:
beq_cont.25186:
	bne	t0, zero, beq_else.25189
	li	t0, 0	! block 45
	jal	zero, beq_cont.25190
beq_else.25189:
	li	t0, 1	! block 46
beq_cont.25190:
beq_cont.25184:
beq_cont.25182:
beq_cont.25174:
	li	s3, 0	! block 50
	bne	t0, zero, beq_else.25191
	addi	t1, s2, 1	! block 51
	mv	t0, s5	! block 51
	mv	s2, t1	! block 51
	mv	s5, t0	! block 51
	beq zero, zero, 	loop.19855
	jal	zero, beq_cont.25192
beq_else.25191:
	li	s4, 1	! block 52
loop.19890:
	slli	t0, s4, 2	! block 53
	add	t0, s0, t0	! block 53
	lw	t1, 0(t0)	! block 53
	li	t0, -1	! block 53
	bne	t1, t0, beq_else.25193
	li	t0, 0	! block 54
	jal	zero, beq_cont.25194
beq_else.25193:
	slli	t0, t1, 2	! block 55
	add	t0, s9, t0	! block 55
	lw	a1, 0(t0)	! block 55
	mv	a6, s8	! block 55
	mv	a0, s3	! block 55
	subi	sp, sp, 96	! block 55
	sw	ra, 0(sp)	! block 55
	lw	tmp, 0(a6)	! block 55
	jalr	ra, tmp, 0	! block 55
	lw	ra, 0(sp)	! block 55
	addi	sp, sp, 96	! block 55
	bne	a0, zero, beq_else.25195
	addi	t1, s4, 1	! block 56
	mv	t0, s0	! block 56
	mv	s4, t1	! block 56
	mv	s0, t0	! block 56
	beq zero, zero, 	loop.19890
	jal	zero, beq_cont.25196
beq_else.25195:
	li	t0, 1	! block 57
beq_cont.25196:
beq_cont.25194:
	bne	t0, zero, beq_else.25197
	addi	t1, s2, 1	! block 61
	mv	t0, s5	! block 61
	mv	s2, t1	! block 61
	mv	s5, t0	! block 61
	beq zero, zero, 	loop.19855
	jal	zero, beq_cont.25198
beq_else.25197:
	li	t0, 1	! block 62
beq_cont.25198:
beq_cont.25192:
beq_cont.25172:
	bne	t0, zero, beq_else.25199
	lw	t0, -72(sp)	! block 67
	flw	f0, 0(t0)	! block 67
	lw	t0, -76(sp)	! block 67
	flw	f1, 0(t0)	! block 67
	fmul	f0, f0, f1	! block 67
	lw	t0, -72(sp)	! block 67
	flw	f1, 4(t0)	! block 67
	lw	t0, -76(sp)	! block 67
	flw	f2, 4(t0)	! block 67
	fmul	f1, f1, f2	! block 67
	fadd	f0, f0, f1	! block 67
	lw	t0, -72(sp)	! block 67
	flw	f1, 8(t0)	! block 67
	lw	t0, -76(sp)	! block 67
	flw	f2, 8(t0)	! block 67
	fmul	f1, f1, f2	! block 67
	fadd	f0, f0, f1	! block 67
	fneg	f0, f0	! block 67
	fispos	t0, f0	! block 67
	bne	t0, zero, beq_else.25200
	la	tmp, l.18240
	flw	f0, 0(tmp)	! block 69
	jal	zero, beq_cont.25201
beq_else.25200:
beq_cont.25201:
	flw	f1, -48(sp)	! block 71
	fmul	f0, f0, f1	! block 71
	lw	t0, -88(sp)	! block 71
	lw	t0, 28(t0)	! block 71
	flw	f1, 0(t0)	! block 71
	fmul	f2, f0, f1	! block 71
	lw	t0, -80(sp)	! block 71
	flw	f0, 0(t0)	! block 71
	lw	t0, -60(sp)	! block 71
	flw	f1, 0(t0)	! block 71
	fmul	f1, f1, f2	! block 71
	fadd	f0, f0, f1	! block 71
	lw	t0, -80(sp)	! block 71
	fsw	f0, 0(t0)	! block 71
	lw	t0, -80(sp)	! block 71
	flw	f0, 4(t0)	! block 71
	lw	t0, -60(sp)	! block 71
	flw	f1, 4(t0)	! block 71
	fmul	f1, f1, f2	! block 71
	fadd	f0, f0, f1	! block 71
	lw	t0, -80(sp)	! block 71
	fsw	f0, 4(t0)	! block 71
	lw	t0, -80(sp)	! block 71
	flw	f0, 8(t0)	! block 71
	lw	t0, -60(sp)	! block 71
	flw	f1, 8(t0)	! block 71
	fmul	f1, f1, f2	! block 71
	fadd	f0, f0, f1	! block 71
	lw	s0, -4(sp)	! block 71
	lw	s1, -8(sp)	! block 71
	lw	s2, -12(sp)	! block 71
	lw	s3, -16(sp)	! block 71
	lw	s4, -20(sp)	! block 71
	lw	s5, -24(sp)	! block 71
	lw	s6, -28(sp)	! block 71
	lw	s7, -32(sp)	! block 71
	lw	s8, -36(sp)	! block 71
	lw	s9, -40(sp)	! block 71
	lw	s10, -44(sp)	! block 71
	lw	t0, -80(sp)	! block 71
	fsw	f0, 8(t0)	! block 71
	ret
beq_else.25199:
	lw	s0, -4(sp)	! block 68
	lw	s1, -8(sp)	! block 68
	lw	s2, -12(sp)	! block 68
	lw	s3, -16(sp)	! block 68
	lw	s4, -20(sp)	! block 68
	lw	s5, -24(sp)	! block 68
	lw	s6, -28(sp)	! block 68
	lw	s7, -32(sp)	! block 68
	lw	s8, -36(sp)	! block 68
	lw	s9, -40(sp)	! block 68
	lw	s10, -44(sp)	! block 68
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
	lw	t0, 68(a6)	! block 1
	sw	t0, -48(sp)	! block 1
	lw	s6, 64(a6)	! block 1
	lw	s5, 60(a6)	! block 1
	lw	t0, 56(a6)	! block 1
	sw	t0, -52(sp)	! block 1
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
	lw	s4, 32(a6)	! block 1
	lw	s3, 28(a6)	! block 1
	lw	t0, 24(a6)	! block 1
	sw	t0, -76(sp)	! block 1
	lw	t0, 20(a6)	! block 1
	sw	t0, -80(sp)	! block 1
	lw	t0, 16(a6)	! block 1
	sw	t0, -84(sp)	! block 1
	lw	t0, 12(a6)	! block 1
	sw	t0, -88(sp)	! block 1
	lw	s0, 8(a6)	! block 1
	lw	t0, 4(a6)	! block 1
	sw	t0, -92(sp)	! block 1
	sw	a0, -96(sp)	! block 1
	sw	a1, -100(sp)	! block 1
	sw	a2, -104(sp)	! block 1
	mv	s2, a3	! block 1
loop.19917:
	blt	s2, zero, bge_else.25202
	slli	t1, s2, 2	! block 3
	lw	t0, -96(sp)	! block 3
	add	t0, t0, t1	! block 3
	lw	t0, 0(t0)	! block 3
	lw	t1, 0(t0)	! block 3
	flw	f0, 0(t1)	! block 3
	lw	t0, -100(sp)	! block 3
	flw	f1, 0(t0)	! block 3
	fmul	f0, f0, f1	! block 3
	flw	f1, 4(t1)	! block 3
	lw	t0, -100(sp)	! block 3
	flw	f2, 4(t0)	! block 3
	fmul	f1, f1, f2	! block 3
	fadd	f0, f0, f1	! block 3
	flw	f1, 8(t1)	! block 3
	lw	t0, -100(sp)	! block 3
	flw	f2, 8(t0)	! block 3
	fmul	f1, f1, f2	! block 3
	fadd	f1, f0, f1	! block 3
	fisneg	t0, f1	! block 3
	bne	t0, zero, beq_else.25203
	slli	t1, s2, 2	! block 5
	lw	t0, -96(sp)	! block 5
	add	t0, t0, t1	! block 5
	lw	t0, 0(t0)	! block 5
	sw	t0, -108(sp)	! block 5
	la	tmp, l.19996
	flw	f0, 0(tmp)	! block 5
	finv	f0, f0	! block 5
	fmul	f0, f1, f0	! block 5
	fsw	f0, -112(sp)	! block 5
	la	tmp, l.19574
	flw	f0, 0(tmp)	! block 5
	fsw	f0, 0(s6)	! block 5
	li	t0, 0	! block 5
	sw	t0, -116(sp)	! block 5
	lw	t0, -68(sp)	! block 5
	lw	t0, 0(t0)	! block 5
	li	t1, 0	! block 5
	sw	t1, -120(sp)	! block 5
	mv	s10, t0	! block 5
	lw	s1, -108(sp)	! block 5
loop.20000:
	lw	t0, -120(sp)	! block 7
	slli	t0, t0, 2	! block 7
	add	t0, s10, t0	! block 7
	lw	s7, 0(t0)	! block 7
	lw	a0, 0(s7)	! block 7
	li	t0, -1	! block 7
	sw	t0, -124(sp)	! block 7
	lw	t0, -124(sp)	! block 7
	bne	a0, t0, beq_else.25205
	jal	zero, beq_cont.25206
beq_else.25205:
	li	t0, 99	! block 9
	bne	a0, t0, beq_else.25207
	li	s9, 1	! block 10
	mv	s8, s1	! block 10
loop.20016:
	slli	t0, s9, 2	! block 12
	add	t0, s7, t0	! block 12
	lw	t1, 0(t0)	! block 12
	lw	t0, -124(sp)	! block 12
	bne	t1, t0, beq_else.25209
	jal	zero, beq_cont.25210
beq_else.25209:
	slli	t1, t1, 2	! block 14
	lw	t0, -92(sp)	! block 14
	add	t0, t0, t1	! block 14
	lw	a1, 0(t0)	! block 14
	lw	a6, -60(sp)	! block 14
	lw	a0, -116(sp)	! block 14
	mv	a2, s8	! block 14
	subi	sp, sp, 128	! block 14
	sw	ra, 0(sp)	! block 14
	lw	tmp, 0(a6)	! block 14
	jalr	ra, tmp, 0	! block 14
	lw	ra, 0(sp)	! block 14
	addi	sp, sp, 128	! block 14
	addi	t2, s9, 1	! block 14
	mv	t1, s7	! block 14
	mv	t0, s8	! block 14
	mv	s9, t2	! block 14
	mv	s7, t1	! block 14
	mv	s8, t0	! block 14
	beq zero, zero, 	loop.20016
beq_cont.25210:
	jal	zero, beq_cont.25208
beq_else.25207:
	lw	a6, -52(sp)	! block 11
	mv	a1, s1	! block 11
	subi	sp, sp, 128	! block 11
	sw	ra, 0(sp)	! block 11
	lw	tmp, 0(a6)	! block 11
	jalr	ra, tmp, 0	! block 11
	lw	ra, 0(sp)	! block 11
	addi	sp, sp, 128	! block 11
	bne	a0, zero, beq_else.25211
	jal	zero, beq_cont.25212
beq_else.25211:
	lw	t0, -56(sp)	! block 18
	flw	f1, 0(t0)	! block 18
	flw	f0, 0(s6)	! block 18
	fless	t0, f1, f0	! block 18
	li	t1, 0	! block 18
	sw	t1, -128(sp)	! block 18
	bne	t0, zero, beq_else.25213
	jal	zero, beq_cont.25214
beq_else.25213:
	li	s9, 1	! block 20
	mv	s8, s1	! block 20
loop.20007:
	slli	t0, s9, 2	! block 21
	add	t0, s7, t0	! block 21
	lw	t1, 0(t0)	! block 21
	li	t0, -1	! block 21
	bne	t1, t0, beq_else.25215
	jal	zero, beq_cont.25216
beq_else.25215:
	slli	t1, t1, 2	! block 23
	lw	t0, -92(sp)	! block 23
	add	t0, t0, t1	! block 23
	lw	a1, 0(t0)	! block 23
	lw	a6, -60(sp)	! block 23
	lw	a0, -128(sp)	! block 23
	mv	a2, s8	! block 23
	subi	sp, sp, 136	! block 23
	sw	ra, 0(sp)	! block 23
	lw	tmp, 0(a6)	! block 23
	jalr	ra, tmp, 0	! block 23
	lw	ra, 0(sp)	! block 23
	addi	sp, sp, 136	! block 23
	addi	t2, s9, 1	! block 23
	mv	t1, s7	! block 23
	mv	t0, s8	! block 23
	mv	s9, t2	! block 23
	mv	s7, t1	! block 23
	mv	s8, t0	! block 23
	beq zero, zero, 	loop.20007
beq_cont.25216:
beq_cont.25214:
beq_cont.25212:
beq_cont.25208:
	lw	t0, -120(sp)	! block 28
	addi	t2, t0, 1	! block 28
	mv	t1, s10	! block 28
	mv	t0, s1	! block 28
	sw	t2, -120(sp)	! block 28
	mv	s10, t1	! block 28
	mv	s1, t0	! block 28
	beq zero, zero, 	loop.20000
beq_cont.25206:
	flw	f1, 0(s6)	! block 30
	la	tmp, l.19154
	flw	f0, 0(tmp)	! block 30
	fless	t0, f0, f1	! block 30
	bne	t0, zero, beq_else.25217
	li	t0, 0	! block 31
	jal	zero, beq_cont.25218
beq_else.25217:
	la	tmp, l.19581
	flw	f0, 0(tmp)	! block 32
	fless	t0, f1, f0	! block 32
beq_cont.25218:
	bne	t0, zero, beq_else.25219
	jal	zero, beq_cont.25220
beq_else.25219:
	lw	t0, -84(sp)	! block 35
	lw	t0, 0(t0)	! block 35
	slli	t1, t0, 2	! block 35
	lw	t0, -72(sp)	! block 35
	add	t0, t0, t1	! block 35
	lw	s1, 0(t0)	! block 35
	lw	t0, -108(sp)	! block 35
	lw	t2, 0(t0)	! block 35
	lw	t1, 4(s1)	! block 35
	li	t0, 1	! block 35
	bne	t1, t0, beq_else.25221
	lw	t0, -76(sp)	! block 36
	lw	t0, 0(t0)	! block 36
	la	tmp, l.18240
	flw	f0, 0(tmp)	! block 36
	fsw	f0, 0(s4)	! block 36
	fsw	f0, 4(s4)	! block 36
	fsw	f0, 8(s4)	! block 36
	subi	t1, t0, 1	! block 36
	slli	t0, t1, 2	! block 36
	add	t0, t2, t0	! block 36
	flw	f0, 0(t0)	! block 36
	fiszero	t0, f0	! block 36
	bne	t0, zero, beq_else.25223
	fispos	t0, f0	! block 38
	bne	t0, zero, beq_else.25225
	la	tmp, l.18755
	flw	f0, 0(tmp)	! block 40
	jal	zero, beq_cont.25226
beq_else.25225:
	la	tmp, l.18137
	flw	f0, 0(tmp)	! block 41
beq_cont.25226:
	jal	zero, beq_cont.25224
beq_else.25223:
	la	tmp, l.18240
	flw	f0, 0(tmp)	! block 39
beq_cont.25224:
	fneg	f0, f0	! block 43
	slli	t0, t1, 2	! block 43
	add	t0, s4, t0	! block 43
	fsw	f0, 0(t0)	! block 43
	jal	zero, beq_cont.25222
beq_else.25221:
	li	t0, 2	! block 37
	bne	t1, t0, beq_else.25227
	lw	t0, 16(s1)	! block 44
	flw	f0, 0(t0)	! block 44
	fneg	f0, f0	! block 44
	fsw	f0, 0(s4)	! block 44
	lw	t0, 16(s1)	! block 44
	flw	f0, 4(t0)	! block 44
	fneg	f0, f0	! block 44
	fsw	f0, 4(s4)	! block 44
	lw	t0, 16(s1)	! block 44
	flw	f0, 8(t0)	! block 44
	fneg	f0, f0	! block 44
	fsw	f0, 8(s4)	! block 44
	jal	zero, beq_cont.25228
beq_else.25227:
	lw	a6, -88(sp)	! block 45
	mv	a0, s1	! block 45
	subi	sp, sp, 136	! block 45
	sw	ra, 0(sp)	! block 45
	lw	tmp, 0(a6)	! block 45
	jalr	ra, tmp, 0	! block 45
	lw	ra, 0(sp)	! block 45
	addi	sp, sp, 136	! block 45
beq_cont.25228:
beq_cont.25222:
	lw	a6, -48(sp)	! block 47
	mv	a0, s1	! block 47
	lw	a1, -80(sp)	! block 47
	subi	sp, sp, 136	! block 47
	sw	ra, 0(sp)	! block 47
	lw	tmp, 0(a6)	! block 47
	jalr	ra, tmp, 0	! block 47
	lw	ra, 0(sp)	! block 47
	addi	sp, sp, 136	! block 47
	lw	t0, -68(sp)	! block 47
	lw	a1, 0(t0)	! block 47
	lw	a6, -64(sp)	! block 47
	mv	a0, zero	! block 47
	subi	sp, sp, 136	! block 47
	sw	ra, 0(sp)	! block 47
	lw	tmp, 0(a6)	! block 47
	jalr	ra, tmp, 0	! block 47
	lw	ra, 0(sp)	! block 47
	addi	sp, sp, 136	! block 47
	bne	a0, zero, beq_else.25229
	flw	f0, 0(s4)	! block 48
	flw	f1, 0(s3)	! block 48
	fmul	f0, f0, f1	! block 48
	flw	f1, 4(s4)	! block 48
	flw	f2, 4(s3)	! block 48
	fmul	f1, f1, f2	! block 48
	fadd	f0, f0, f1	! block 48
	flw	f1, 8(s4)	! block 48
	flw	f2, 8(s3)	! block 48
	fmul	f1, f1, f2	! block 48
	fadd	f0, f0, f1	! block 48
	fneg	f0, f0	! block 48
	fispos	t0, f0	! block 48
	bne	t0, zero, beq_else.25231
	la	tmp, l.18240
	flw	f0, 0(tmp)	! block 50
	jal	zero, beq_cont.25232
beq_else.25231:
beq_cont.25232:
	flw	f1, -112(sp)	! block 52
	fmul	f0, f1, f0	! block 52
	lw	t0, 28(s1)	! block 52
	flw	f1, 0(t0)	! block 52
	fmul	f2, f0, f1	! block 52
	flw	f0, 0(s0)	! block 52
	flw	f1, 0(s5)	! block 52
	fmul	f1, f1, f2	! block 52
	fadd	f0, f0, f1	! block 52
	fsw	f0, 0(s0)	! block 52
	flw	f0, 4(s0)	! block 52
	flw	f1, 4(s5)	! block 52
	fmul	f1, f1, f2	! block 52
	fadd	f0, f0, f1	! block 52
	fsw	f0, 4(s0)	! block 52
	flw	f0, 8(s0)	! block 52
	flw	f1, 8(s5)	! block 52
	fmul	f1, f1, f2	! block 52
	fadd	f0, f0, f1	! block 52
	fsw	f0, 8(s0)	! block 52
	jal	zero, beq_cont.25230
beq_else.25229:
beq_cont.25230:
beq_cont.25220:
	jal	zero, beq_cont.25204
beq_else.25203:
	addi	t0, s2, 1	! block 6
	slli	t1, t0, 2	! block 6
	lw	t0, -96(sp)	! block 6
	add	t0, t0, t1	! block 6
	lw	t0, 0(t0)	! block 6
	sw	t0, -132(sp)	! block 6
	la	tmp, l.19926
	flw	f0, 0(tmp)	! block 6
	finv	f0, f0	! block 6
	fmul	f0, f1, f0	! block 6
	fsw	f0, -136(sp)	! block 6
	la	tmp, l.19574
	flw	f0, 0(tmp)	! block 6
	fsw	f0, 0(s6)	! block 6
	li	t0, 0	! block 6
	sw	t0, -140(sp)	! block 6
	lw	t0, -68(sp)	! block 6
	lw	t0, 0(t0)	! block 6
	li	t1, 0	! block 6
	sw	t1, -144(sp)	! block 6
	mv	s10, t0	! block 6
	lw	s1, -132(sp)	! block 6
loop.19930:
	lw	t0, -144(sp)	! block 55
	slli	t0, t0, 2	! block 55
	add	t0, s10, t0	! block 55
	lw	s7, 0(t0)	! block 55
	lw	a0, 0(s7)	! block 55
	li	t0, -1	! block 55
	sw	t0, -148(sp)	! block 55
	lw	t0, -148(sp)	! block 55
	bne	a0, t0, beq_else.25233
	jal	zero, beq_cont.25234
beq_else.25233:
	li	t0, 99	! block 57
	bne	a0, t0, beq_else.25235
	li	s9, 1	! block 58
	mv	s8, s1	! block 58
loop.19946:
	slli	t0, s9, 2	! block 60
	add	t0, s7, t0	! block 60
	lw	t1, 0(t0)	! block 60
	lw	t0, -148(sp)	! block 60
	bne	t1, t0, beq_else.25237
	jal	zero, beq_cont.25238
beq_else.25237:
	slli	t1, t1, 2	! block 62
	lw	t0, -92(sp)	! block 62
	add	t0, t0, t1	! block 62
	lw	a1, 0(t0)	! block 62
	lw	a6, -60(sp)	! block 62
	lw	a0, -140(sp)	! block 62
	mv	a2, s8	! block 62
	subi	sp, sp, 152	! block 62
	sw	ra, 0(sp)	! block 62
	lw	tmp, 0(a6)	! block 62
	jalr	ra, tmp, 0	! block 62
	lw	ra, 0(sp)	! block 62
	addi	sp, sp, 152	! block 62
	addi	t2, s9, 1	! block 62
	mv	t1, s7	! block 62
	mv	t0, s8	! block 62
	mv	s9, t2	! block 62
	mv	s7, t1	! block 62
	mv	s8, t0	! block 62
	beq zero, zero, 	loop.19946
beq_cont.25238:
	jal	zero, beq_cont.25236
beq_else.25235:
	lw	a6, -52(sp)	! block 59
	mv	a1, s1	! block 59
	subi	sp, sp, 152	! block 59
	sw	ra, 0(sp)	! block 59
	lw	tmp, 0(a6)	! block 59
	jalr	ra, tmp, 0	! block 59
	lw	ra, 0(sp)	! block 59
	addi	sp, sp, 152	! block 59
	bne	a0, zero, beq_else.25239
	jal	zero, beq_cont.25240
beq_else.25239:
	lw	t0, -56(sp)	! block 66
	flw	f1, 0(t0)	! block 66
	flw	f0, 0(s6)	! block 66
	fless	t0, f1, f0	! block 66
	li	t1, 0	! block 66
	sw	t1, -152(sp)	! block 66
	bne	t0, zero, beq_else.25241
	jal	zero, beq_cont.25242
beq_else.25241:
	li	s9, 1	! block 68
	mv	s8, s1	! block 68
loop.19937:
	slli	t0, s9, 2	! block 69
	add	t0, s7, t0	! block 69
	lw	t1, 0(t0)	! block 69
	li	t0, -1	! block 69
	bne	t1, t0, beq_else.25243
	jal	zero, beq_cont.25244
beq_else.25243:
	slli	t1, t1, 2	! block 71
	lw	t0, -92(sp)	! block 71
	add	t0, t0, t1	! block 71
	lw	a1, 0(t0)	! block 71
	lw	a6, -60(sp)	! block 71
	lw	a0, -152(sp)	! block 71
	mv	a2, s8	! block 71
	subi	sp, sp, 160	! block 71
	sw	ra, 0(sp)	! block 71
	lw	tmp, 0(a6)	! block 71
	jalr	ra, tmp, 0	! block 71
	lw	ra, 0(sp)	! block 71
	addi	sp, sp, 160	! block 71
	addi	t2, s9, 1	! block 71
	mv	t1, s7	! block 71
	mv	t0, s8	! block 71
	mv	s9, t2	! block 71
	mv	s7, t1	! block 71
	mv	s8, t0	! block 71
	beq zero, zero, 	loop.19937
beq_cont.25244:
beq_cont.25242:
beq_cont.25240:
beq_cont.25236:
	lw	t0, -144(sp)	! block 76
	addi	t2, t0, 1	! block 76
	mv	t1, s10	! block 76
	mv	t0, s1	! block 76
	sw	t2, -144(sp)	! block 76
	mv	s10, t1	! block 76
	mv	s1, t0	! block 76
	beq zero, zero, 	loop.19930
beq_cont.25234:
	flw	f1, 0(s6)	! block 78
	la	tmp, l.19154
	flw	f0, 0(tmp)	! block 78
	fless	t0, f0, f1	! block 78
	bne	t0, zero, beq_else.25245
	li	t0, 0	! block 79
	jal	zero, beq_cont.25246
beq_else.25245:
	la	tmp, l.19581
	flw	f0, 0(tmp)	! block 80
	fless	t0, f1, f0	! block 80
beq_cont.25246:
	bne	t0, zero, beq_else.25247
	jal	zero, beq_cont.25248
beq_else.25247:
	lw	t0, -84(sp)	! block 83
	lw	t0, 0(t0)	! block 83
	slli	t1, t0, 2	! block 83
	lw	t0, -72(sp)	! block 83
	add	t0, t0, t1	! block 83
	lw	s1, 0(t0)	! block 83
	lw	t0, -132(sp)	! block 83
	lw	t2, 0(t0)	! block 83
	lw	t1, 4(s1)	! block 83
	li	t0, 1	! block 83
	bne	t1, t0, beq_else.25249
	lw	t0, -76(sp)	! block 84
	lw	t0, 0(t0)	! block 84
	la	tmp, l.18240
	flw	f0, 0(tmp)	! block 84
	fsw	f0, 0(s4)	! block 84
	fsw	f0, 4(s4)	! block 84
	fsw	f0, 8(s4)	! block 84
	subi	t1, t0, 1	! block 84
	slli	t0, t1, 2	! block 84
	add	t0, t2, t0	! block 84
	flw	f0, 0(t0)	! block 84
	fiszero	t0, f0	! block 84
	bne	t0, zero, beq_else.25251
	fispos	t0, f0	! block 86
	bne	t0, zero, beq_else.25253
	la	tmp, l.18755
	flw	f0, 0(tmp)	! block 88
	jal	zero, beq_cont.25254
beq_else.25253:
	la	tmp, l.18137
	flw	f0, 0(tmp)	! block 89
beq_cont.25254:
	jal	zero, beq_cont.25252
beq_else.25251:
	la	tmp, l.18240
	flw	f0, 0(tmp)	! block 87
beq_cont.25252:
	fneg	f0, f0	! block 91
	slli	t0, t1, 2	! block 91
	add	t0, s4, t0	! block 91
	fsw	f0, 0(t0)	! block 91
	jal	zero, beq_cont.25250
beq_else.25249:
	li	t0, 2	! block 85
	bne	t1, t0, beq_else.25255
	lw	t0, 16(s1)	! block 92
	flw	f0, 0(t0)	! block 92
	fneg	f0, f0	! block 92
	fsw	f0, 0(s4)	! block 92
	lw	t0, 16(s1)	! block 92
	flw	f0, 4(t0)	! block 92
	fneg	f0, f0	! block 92
	fsw	f0, 4(s4)	! block 92
	lw	t0, 16(s1)	! block 92
	flw	f0, 8(t0)	! block 92
	fneg	f0, f0	! block 92
	fsw	f0, 8(s4)	! block 92
	jal	zero, beq_cont.25256
beq_else.25255:
	lw	a6, -88(sp)	! block 93
	mv	a0, s1	! block 93
	subi	sp, sp, 160	! block 93
	sw	ra, 0(sp)	! block 93
	lw	tmp, 0(a6)	! block 93
	jalr	ra, tmp, 0	! block 93
	lw	ra, 0(sp)	! block 93
	addi	sp, sp, 160	! block 93
beq_cont.25256:
beq_cont.25250:
	lw	a6, -48(sp)	! block 95
	mv	a0, s1	! block 95
	lw	a1, -80(sp)	! block 95
	subi	sp, sp, 160	! block 95
	sw	ra, 0(sp)	! block 95
	lw	tmp, 0(a6)	! block 95
	jalr	ra, tmp, 0	! block 95
	lw	ra, 0(sp)	! block 95
	addi	sp, sp, 160	! block 95
	lw	t0, -68(sp)	! block 95
	lw	a1, 0(t0)	! block 95
	lw	a6, -64(sp)	! block 95
	mv	a0, zero	! block 95
	subi	sp, sp, 160	! block 95
	sw	ra, 0(sp)	! block 95
	lw	tmp, 0(a6)	! block 95
	jalr	ra, tmp, 0	! block 95
	lw	ra, 0(sp)	! block 95
	addi	sp, sp, 160	! block 95
	bne	a0, zero, beq_else.25257
	flw	f0, 0(s4)	! block 96
	flw	f1, 0(s3)	! block 96
	fmul	f0, f0, f1	! block 96
	flw	f1, 4(s4)	! block 96
	flw	f2, 4(s3)	! block 96
	fmul	f1, f1, f2	! block 96
	fadd	f0, f0, f1	! block 96
	flw	f1, 8(s4)	! block 96
	flw	f2, 8(s3)	! block 96
	fmul	f1, f1, f2	! block 96
	fadd	f0, f0, f1	! block 96
	fneg	f0, f0	! block 96
	fispos	t0, f0	! block 96
	bne	t0, zero, beq_else.25259
	la	tmp, l.18240
	flw	f0, 0(tmp)	! block 98
	jal	zero, beq_cont.25260
beq_else.25259:
beq_cont.25260:
	flw	f1, -136(sp)	! block 100
	fmul	f0, f1, f0	! block 100
	lw	t0, 28(s1)	! block 100
	flw	f1, 0(t0)	! block 100
	fmul	f2, f0, f1	! block 100
	flw	f0, 0(s0)	! block 100
	flw	f1, 0(s5)	! block 100
	fmul	f1, f1, f2	! block 100
	fadd	f0, f0, f1	! block 100
	fsw	f0, 0(s0)	! block 100
	flw	f0, 4(s0)	! block 100
	flw	f1, 4(s5)	! block 100
	fmul	f1, f1, f2	! block 100
	fadd	f0, f0, f1	! block 100
	fsw	f0, 4(s0)	! block 100
	flw	f0, 8(s0)	! block 100
	flw	f1, 8(s5)	! block 100
	fmul	f1, f1, f2	! block 100
	fadd	f0, f0, f1	! block 100
	fsw	f0, 8(s0)	! block 100
	jal	zero, beq_cont.25258
beq_else.25257:
beq_cont.25258:
beq_cont.25248:
beq_cont.25204:
	subi	t0, s2, 2	! block 103
	lw	t1, -96(sp)	! block 103
	lw	t2, -100(sp)	! block 103
	lw	t3, -104(sp)	! block 103
	sw	t1, -96(sp)	! block 103
	sw	t2, -100(sp)	! block 103
	sw	t3, -104(sp)	! block 103
	mv	s2, t0	! block 103
	beq zero, zero, 	loop.19917
bge_else.25202:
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
	bne	s0, zero, beq_else.25261
	jal	zero, beq_cont.25262
beq_else.25261:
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
beq_cont.25262:
	li	t0, 1	! block 4
	bne	s0, t0, beq_else.25263
	jal	zero, beq_cont.25264
beq_else.25263:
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
beq_cont.25264:
	li	t0, 2	! block 7
	bne	s0, t0, beq_else.25265
	jal	zero, beq_cont.25266
beq_else.25265:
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
beq_cont.25266:
	li	t0, 3	! block 10
	bne	s0, t0, beq_else.25267
	jal	zero, beq_cont.25268
beq_else.25267:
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
beq_cont.25268:
	li	t0, 4	! block 13
	bne	s0, t0, beq_else.25269
	lw	s0, -4(sp)	! block 14
	lw	s1, -8(sp)	! block 14
	lw	s2, -12(sp)	! block 14
	lw	s3, -16(sp)	! block 14
	lw	s4, -20(sp)	! block 14
	lw	s5, -24(sp)	! block 14
	lw	s6, -28(sp)	! block 14
	lw	s7, -32(sp)	! block 14
	ret
beq_else.25269:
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
	bne	t0, zero, beq_else.25270
	jal	zero, beq_cont.25271
beq_else.25270:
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
loop.20159:
	blt	s4, zero, bge_else.25272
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
	bne	t0, zero, beq_else.25274
	slli	t0, s4, 2	! block 7
	add	t0, s0, t0	! block 7
	lw	a0, 0(t0)	! block 7
	la	tmp, l.19996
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
	jal	zero, beq_cont.25275
beq_else.25274:
	addi	t0, s4, 1	! block 8
	slli	t0, t0, 2	! block 8
	add	t0, s0, t0	! block 8
	lw	a0, 0(t0)	! block 8
	la	tmp, l.19926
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
beq_cont.25275:
	subi	t0, s4, 2	! block 9
	mv	t3, s0	! block 9
	mv	t2, s5	! block 9
	mv	t1, s6	! block 9
	mv	s0, t3	! block 9
	mv	s5, t2	! block 9
	mv	s6, t1	! block 9
	mv	s4, t0	! block 9
	beq zero, zero, 	loop.20159
	jal	zero, bge_cont.25273
bge_else.25272:
bge_cont.25273:
beq_cont.25271:
	li	t1, 1	! block 12
	lw	t0, -60(sp)	! block 12
	bne	t0, t1, beq_else.25276
	jal	zero, beq_cont.25277
beq_else.25276:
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
loop.20189:
	blt	s4, zero, bge_else.25278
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
	bne	t0, zero, beq_else.25280
	slli	t0, s4, 2	! block 18
	add	t0, s0, t0	! block 18
	lw	a0, 0(t0)	! block 18
	la	tmp, l.19996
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
	jal	zero, beq_cont.25281
beq_else.25280:
	addi	t0, s4, 1	! block 19
	slli	t0, t0, 2	! block 19
	add	t0, s0, t0	! block 19
	lw	a0, 0(t0)	! block 19
	la	tmp, l.19926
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
beq_cont.25281:
	subi	t0, s4, 2	! block 20
	mv	t3, s0	! block 20
	mv	t2, s5	! block 20
	mv	t1, s6	! block 20
	mv	s0, t3	! block 20
	mv	s5, t2	! block 20
	mv	s6, t1	! block 20
	mv	s4, t0	! block 20
	beq zero, zero, 	loop.20189
	jal	zero, bge_cont.25279
bge_else.25278:
bge_cont.25279:
beq_cont.25277:
	li	t1, 2	! block 23
	lw	t0, -60(sp)	! block 23
	bne	t0, t1, beq_else.25282
	jal	zero, beq_cont.25283
beq_else.25282:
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
loop.20219:
	blt	s4, zero, bge_else.25284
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
	bne	t0, zero, beq_else.25286
	slli	t0, s4, 2	! block 29
	add	t0, s0, t0	! block 29
	lw	a0, 0(t0)	! block 29
	la	tmp, l.19996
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
	jal	zero, beq_cont.25287
beq_else.25286:
	addi	t0, s4, 1	! block 30
	slli	t0, t0, 2	! block 30
	add	t0, s0, t0	! block 30
	lw	a0, 0(t0)	! block 30
	la	tmp, l.19926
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
beq_cont.25287:
	subi	t0, s4, 2	! block 31
	mv	t3, s0	! block 31
	mv	t2, s5	! block 31
	mv	t1, s6	! block 31
	mv	s0, t3	! block 31
	mv	s5, t2	! block 31
	mv	s6, t1	! block 31
	mv	s4, t0	! block 31
	beq zero, zero, 	loop.20219
	jal	zero, bge_cont.25285
bge_else.25284:
bge_cont.25285:
beq_cont.25283:
	li	t1, 3	! block 34
	lw	t0, -60(sp)	! block 34
	bne	t0, t1, beq_else.25288
	jal	zero, beq_cont.25289
beq_else.25288:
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
loop.20249:
	blt	s4, zero, bge_else.25290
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
	bne	t0, zero, beq_else.25292
	slli	t0, s4, 2	! block 40
	add	t0, s0, t0	! block 40
	lw	a0, 0(t0)	! block 40
	la	tmp, l.19996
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
	jal	zero, beq_cont.25293
beq_else.25292:
	addi	t0, s4, 1	! block 41
	slli	t0, t0, 2	! block 41
	add	t0, s0, t0	! block 41
	lw	a0, 0(t0)	! block 41
	la	tmp, l.19926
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
beq_cont.25293:
	subi	t0, s4, 2	! block 42
	mv	t3, s0	! block 42
	mv	t2, s5	! block 42
	mv	t1, s6	! block 42
	mv	s0, t3	! block 42
	mv	s5, t2	! block 42
	mv	s6, t1	! block 42
	mv	s4, t0	! block 42
	beq zero, zero, 	loop.20249
	jal	zero, bge_cont.25291
bge_else.25290:
bge_cont.25291:
beq_cont.25289:
	li	t1, 4	! block 45
	lw	t0, -60(sp)	! block 45
	bne	t0, t1, beq_else.25294
	jal	zero, beq_cont.25295
beq_else.25294:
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
loop.20279:
	blt	s4, zero, bge_else.25296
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
	bne	t0, zero, beq_else.25298
	slli	t0, s4, 2	! block 51
	add	t0, s0, t0	! block 51
	lw	a0, 0(t0)	! block 51
	la	tmp, l.19996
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
	jal	zero, beq_cont.25299
beq_else.25298:
	addi	t0, s4, 1	! block 52
	slli	t0, t0, 2	! block 52
	add	t0, s0, t0	! block 52
	lw	a0, 0(t0)	! block 52
	la	tmp, l.19926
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
beq_cont.25299:
	subi	s4, s4, 2	! block 53
	beq zero, zero, 	loop.20279
	jal	zero, bge_cont.25297
bge_else.25296:
bge_cont.25297:
beq_cont.25295:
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
loop.20378:
	blt	s0, zero, bge_else.25300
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
	bne	t0, zero, beq_else.25301
	la	tmp, l.18137
	flw	f0, 0(tmp)	! block 5
	finv	f1, f1	! block 5
	fmul	f1, f0, f1	! block 5
	jal	zero, beq_cont.25302
beq_else.25301:
	la	tmp, l.18137
	flw	f1, 0(tmp)	! block 6
beq_cont.25302:
	flw	f0, 0(s5)	! block 7
	fmul	f0, f0, f1	! block 7
	fsw	f0, 0(s5)	! block 7
	flw	f0, 4(s5)	! block 7
	fmul	f0, f0, f1	! block 7
	fsw	f0, 4(s5)	! block 7
	flw	f0, 8(s5)	! block 7
	fmul	f0, f0, f1	! block 7
	fsw	f0, 8(s5)	! block 7
	la	tmp, l.18240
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
	la	tmp, l.18137
	flw	f8, 0(tmp)	! block 7
	slli	t0, s0, 2	! block 7
	add	t0, s1, t0	! block 7
	lw	a2, 0(t0)	! block 7
	la	tmp, l.18240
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
loop.20422:
	li	t0, 4	! block 8
	blt	t0, s3, bge_else.25303
	lw	t0, 8(s4)	! block 9
	slli	t1, s3, 2	! block 9
	add	t0, t0, t1	! block 9
	lw	t0, 0(t0)	! block 9
	blt	t0, zero, bge_else.25305
	lw	t0, 12(s4)	! block 11
	slli	t1, s3, 2	! block 11
	add	t0, t0, t1	! block 11
	lw	t0, 0(t0)	! block 11
	bne	t0, zero, beq_else.25307
	jal	zero, beq_cont.25308
beq_else.25307:
	lw	t0, 24(s4)	! block 14
	lw	t0, 0(t0)	! block 14
	la	tmp, l.18240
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
loop.20441:
	blt	s2, zero, bge_else.25309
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
	bne	t0, zero, beq_else.25311
	slli	t0, s2, 2	! block 18
	add	t0, s9, t0	! block 18
	lw	a0, 0(t0)	! block 18
	la	tmp, l.19996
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
	jal	zero, beq_cont.25312
beq_else.25311:
	addi	t0, s2, 1	! block 19
	slli	t0, t0, 2	! block 19
	add	t0, s9, t0	! block 19
	lw	a0, 0(t0)	! block 19
	la	tmp, l.19926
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
beq_cont.25312:
	subi	t0, s2, 2	! block 20
	mv	t2, s9	! block 20
	mv	t1, s8	! block 20
	lw	t3, -108(sp)	! block 20
	mv	s9, t2	! block 20
	mv	s8, t1	! block 20
	sw	t3, -108(sp)	! block 20
	mv	s2, t0	! block 20
	beq zero, zero, 	loop.20441
	jal	zero, bge_cont.25310
bge_else.25309:
bge_cont.25310:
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
beq_cont.25308:
	addi	t0, s3, 1	! block 23
	mv	t1, s4	! block 23
	mv	s4, t1	! block 23
	mv	s3, t0	! block 23
	beq zero, zero, 	loop.20422
	jal	zero, bge_cont.25306
bge_else.25305:
bge_cont.25306:
	jal	zero, bge_cont.25304
bge_else.25303:
bge_cont.25304:
	subi	t0, s0, 1	! block 26
	lw	t1, -96(sp)	! block 26
	addi	t2, t1, 1	! block 26
	li	t1, 5	! block 26
	blt	t2, t1, bge_else.25313
	subi	t2, t2, 5	! block 27
	jal	zero, bge_cont.25314
bge_else.25313:
bge_cont.25314:
	mv	t1, s1	! block 29
	flw	f0, -100(sp)	! block 29
	mv	s1, t1	! block 29
	mv	s0, t0	! block 29
	sw	t2, -96(sp)	! block 29
	fsw	f0, -100(sp)	! block 29
	beq zero, zero, 	loop.20378
bge_else.25300:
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
loop.20476:
	lw	t0, -52(sp)	! block 2
	lw	t0, 0(t0)	! block 2
	blt	s4, t0, bge_else.25315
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
bge_else.25315:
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
	blt	t1, t0, bge_else.25316
	li	t0, 0	! block 5
	jal	zero, bge_cont.25317
bge_else.25316:
	blt	zero, s6, bge_else.25318
	li	t0, 0	! block 7
	jal	zero, bge_cont.25319
bge_else.25318:
	lw	t0, -52(sp)	! block 8
	lw	t0, 0(t0)	! block 8
	addi	t1, s4, 1	! block 8
	blt	t1, t0, bge_else.25320
	li	t0, 0	! block 9
	jal	zero, bge_cont.25321
bge_else.25320:
	blt	zero, s4, bge_else.25322
	li	t0, 0	! block 11
	jal	zero, bge_cont.25323
bge_else.25322:
	li	t0, 1	! block 12
bge_cont.25323:
bge_cont.25321:
bge_cont.25319:
bge_cont.25317:
	bne	t0, zero, beq_else.25324
	slli	t0, s4, 2	! block 17
	add	t0, s7, t0	! block 17
	lw	s2, 0(t0)	! block 17
	li	s0, 0	! block 17
loop.20543:
	li	t0, 4	! block 19
	blt	t0, s0, bge_else.25326
	lw	t0, 8(s2)	! block 20
	slli	t1, s0, 2	! block 20
	add	t0, t0, t1	! block 20
	lw	t0, 0(t0)	! block 20
	blt	t0, zero, bge_else.25328
	lw	t0, 12(s2)	! block 22
	slli	t1, s0, 2	! block 22
	add	t0, t0, t1	! block 22
	lw	t0, 0(t0)	! block 22
	bne	t0, zero, beq_else.25330
	jal	zero, beq_cont.25331
beq_else.25330:
	lw	a6, -60(sp)	! block 25
	mv	a0, s2	! block 25
	mv	a1, s0	! block 25
	subi	sp, sp, 80	! block 25
	sw	ra, 0(sp)	! block 25
	lw	tmp, 0(a6)	! block 25
	jalr	ra, tmp, 0	! block 25
	lw	ra, 0(sp)	! block 25
	addi	sp, sp, 80	! block 25
beq_cont.25331:
	addi	s0, s0, 1	! block 26
	beq zero, zero, 	loop.20543
	jal	zero, bge_cont.25329
bge_else.25328:
bge_cont.25329:
	jal	zero, bge_cont.25327
bge_else.25326:
bge_cont.25327:
	jal	zero, beq_cont.25325
beq_else.25324:
	mv	s5, s4	! block 18
	mv	s10, s6	! block 18
	lw	s8, -64(sp)	! block 18
	mv	s0, s7	! block 18
	lw	s9, -68(sp)	! block 18
	li	s2, 0	! block 18
loop.20487:
	slli	t0, s5, 2	! block 30
	add	t0, s0, t0	! block 30
	lw	t0, 0(t0)	! block 30
	li	t1, 4	! block 30
	sw	t1, -76(sp)	! block 30
	lw	t1, -76(sp)	! block 30
	blt	t1, s2, bge_else.25332
	lw	t1, 8(t0)	! block 31
	slli	t2, s2, 2	! block 31
	add	t1, t1, t2	! block 31
	lw	t1, 0(t1)	! block 31
	blt	t1, zero, bge_else.25334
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
	bne	t1, t2, beq_else.25336
	slli	t1, s5, 2	! block 35
	add	t1, s9, t1	! block 35
	lw	t1, 0(t1)	! block 35
	lw	t1, 8(t1)	! block 35
	slli	t3, s2, 2	! block 35
	add	t1, t1, t3	! block 35
	lw	t1, 0(t1)	! block 35
	bne	t1, t2, beq_else.25338
	subi	t1, s5, 1	! block 37
	slli	t1, t1, 2	! block 37
	add	t1, s0, t1	! block 37
	lw	t1, 0(t1)	! block 37
	lw	t1, 8(t1)	! block 37
	slli	t3, s2, 2	! block 37
	add	t1, t1, t3	! block 37
	lw	t1, 0(t1)	! block 37
	bne	t1, t2, beq_else.25340
	addi	t1, s5, 1	! block 39
	slli	t1, t1, 2	! block 39
	add	t1, s0, t1	! block 39
	lw	t1, 0(t1)	! block 39
	lw	t1, 8(t1)	! block 39
	slli	t3, s2, 2	! block 39
	add	t1, t1, t3	! block 39
	lw	t1, 0(t1)	! block 39
	bne	t1, t2, beq_else.25342
	li	t1, 1	! block 41
	jal	zero, beq_cont.25343
beq_else.25342:
	li	t1, 0	! block 42
beq_cont.25343:
	jal	zero, beq_cont.25341
beq_else.25340:
	li	t1, 0	! block 40
beq_cont.25341:
	jal	zero, beq_cont.25339
beq_else.25338:
	li	t1, 0	! block 38
beq_cont.25339:
	jal	zero, beq_cont.25337
beq_else.25336:
	li	t1, 0	! block 36
beq_cont.25337:
	bne	t1, zero, beq_else.25344
	mv	s0, t0	! block 47
loop.20511:
	lw	t0, -76(sp)	! block 49
	blt	t0, s2, bge_else.25346
	lw	t0, 8(s0)	! block 50
	slli	t1, s2, 2	! block 50
	add	t0, t0, t1	! block 50
	lw	t0, 0(t0)	! block 50
	blt	t0, zero, bge_else.25348
	lw	t0, 12(s0)	! block 52
	slli	t1, s2, 2	! block 52
	add	t0, t0, t1	! block 52
	lw	t0, 0(t0)	! block 52
	bne	t0, zero, beq_else.25350
	jal	zero, beq_cont.25351
beq_else.25350:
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
beq_cont.25351:
	addi	t0, s2, 1	! block 56
	mv	t1, s0	! block 56
	mv	s0, t1	! block 56
	mv	s2, t0	! block 56
	beq zero, zero, 	loop.20511
	jal	zero, bge_cont.25349
bge_else.25348:
bge_cont.25349:
	jal	zero, bge_cont.25347
bge_else.25346:
bge_cont.25347:
	jal	zero, beq_cont.25345
beq_else.25344:
	lw	t0, 12(t0)	! block 48
	slli	t1, s2, 2	! block 48
	add	t0, t0, t1	! block 48
	lw	t0, 0(t0)	! block 48
	bne	t0, zero, beq_else.25352
	jal	zero, beq_cont.25353
beq_else.25352:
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
beq_cont.25353:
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
	beq zero, zero, 	loop.20487
beq_cont.25345:
	jal	zero, bge_cont.25335
bge_else.25334:
bge_cont.25335:
	jal	zero, bge_cont.25333
bge_else.25332:
bge_cont.25333:
beq_cont.25325:
	li	t1, 3	! block 67
	lw	t0, -72(sp)	! block 67
	bne	t0, t1, beq_else.25354
	flw	f0, 0(s3)	! block 68
	ftoi	t1, f0	! block 68
	li	t0, 255	! block 68
	blt	t0, t1, bge_else.25356
	blt	t1, zero, bge_else.25358
	jal	zero, bge_cont.25359
bge_else.25358:
	li	t1, 0	! block 73
bge_cont.25359:
	jal	zero, bge_cont.25357
bge_else.25356:
	li	t1, 255	! block 71
bge_cont.25357:
	li	t2, 0	! block 75
	li	t0, 0	! block 75
loop.20554:
	li	t3, 100	! block 76
	blt	t1, t3, bge_else.25360
	addi	t2, t2, 1	! block 77
	subi	t1, t1, 100	! block 77
	li	t0, 1	! block 77
	beq zero, zero, 	loop.20554
	jal	zero, bge_cont.25361
bge_else.25360:
	blt	zero, t2, bge_else.25362
	jal	zero, bge_cont.25363
bge_else.25362:
	addi	t2, t2, 48	! block 80
	print_char	t2	! block 80
bge_cont.25363:
	li	t2, 0	! block 81
loop.20555:
	li	t3, 10	! block 82
	blt	t1, t3, bge_else.25364
	addi	t2, t2, 1	! block 83
	subi	t1, t1, 10	! block 83
	beq zero, zero, 	loop.20555
	jal	zero, bge_cont.25365
bge_else.25364:
	bne	t0, zero, beq_else.25366
	blt	zero, t2, bge_else.25368
	jal	zero, bge_cont.25369
bge_else.25368:
	addi	t0, t2, 48	! block 88
	print_char	t0	! block 88
bge_cont.25369:
	jal	zero, beq_cont.25367
beq_else.25366:
	addi	t0, t2, 48	! block 86
	print_char	t0	! block 86
beq_cont.25367:
	addi	t0, t1, 48	! block 90
	print_char	t0	! block 90
bge_cont.25365:
bge_cont.25361:
	li	t0, 32	! block 94
	print_char	t0	! block 94
	flw	f0, 4(s3)	! block 94
	ftoi	t1, f0	! block 94
	li	t0, 255	! block 94
	blt	t0, t1, bge_else.25370
	blt	t1, zero, bge_else.25372
	jal	zero, bge_cont.25373
bge_else.25372:
	li	t1, 0	! block 98
bge_cont.25373:
	jal	zero, bge_cont.25371
bge_else.25370:
	li	t1, 255	! block 96
bge_cont.25371:
	li	t2, 0	! block 100
	li	t0, 0	! block 100
loop.20563:
	li	t3, 100	! block 101
	blt	t1, t3, bge_else.25374
	addi	t2, t2, 1	! block 102
	subi	t1, t1, 100	! block 102
	li	t0, 1	! block 102
	beq zero, zero, 	loop.20563
	jal	zero, bge_cont.25375
bge_else.25374:
	blt	zero, t2, bge_else.25376
	jal	zero, bge_cont.25377
bge_else.25376:
	addi	t2, t2, 48	! block 105
	print_char	t2	! block 105
bge_cont.25377:
	li	t2, 0	! block 106
loop.20564:
	li	t3, 10	! block 107
	blt	t1, t3, bge_else.25378
	addi	t2, t2, 1	! block 108
	subi	t1, t1, 10	! block 108
	beq zero, zero, 	loop.20564
	jal	zero, bge_cont.25379
bge_else.25378:
	bne	t0, zero, beq_else.25380
	blt	zero, t2, bge_else.25382
	jal	zero, bge_cont.25383
bge_else.25382:
	addi	t0, t2, 48	! block 113
	print_char	t0	! block 113
bge_cont.25383:
	jal	zero, beq_cont.25381
beq_else.25380:
	addi	t0, t2, 48	! block 111
	print_char	t0	! block 111
beq_cont.25381:
	addi	t0, t1, 48	! block 115
	print_char	t0	! block 115
bge_cont.25379:
bge_cont.25375:
	li	t0, 32	! block 119
	print_char	t0	! block 119
	flw	f0, 8(s3)	! block 119
	ftoi	t1, f0	! block 119
	li	t0, 255	! block 119
	blt	t0, t1, bge_else.25384
	blt	t1, zero, bge_else.25386
	jal	zero, bge_cont.25387
bge_else.25386:
	li	t1, 0	! block 123
bge_cont.25387:
	jal	zero, bge_cont.25385
bge_else.25384:
	li	t1, 255	! block 121
bge_cont.25385:
	li	t2, 0	! block 125
	li	t0, 0	! block 125
loop.20572:
	li	t3, 100	! block 126
	blt	t1, t3, bge_else.25388
	addi	t2, t2, 1	! block 127
	subi	t1, t1, 100	! block 127
	li	t0, 1	! block 127
	beq zero, zero, 	loop.20572
	jal	zero, bge_cont.25389
bge_else.25388:
	blt	zero, t2, bge_else.25390
	jal	zero, bge_cont.25391
bge_else.25390:
	addi	t2, t2, 48	! block 130
	print_char	t2	! block 130
bge_cont.25391:
	li	t2, 0	! block 131
loop.20573:
	li	t3, 10	! block 132
	blt	t1, t3, bge_else.25392
	addi	t2, t2, 1	! block 133
	subi	t1, t1, 10	! block 133
	beq zero, zero, 	loop.20573
	jal	zero, bge_cont.25393
bge_else.25392:
	bne	t0, zero, beq_else.25394
	blt	zero, t2, bge_else.25396
	jal	zero, bge_cont.25397
bge_else.25396:
	addi	t0, t2, 48	! block 138
	print_char	t0	! block 138
bge_cont.25397:
	jal	zero, beq_cont.25395
beq_else.25394:
	addi	t0, t2, 48	! block 136
	print_char	t0	! block 136
beq_cont.25395:
	addi	t0, t1, 48	! block 140
	print_char	t0	! block 140
bge_cont.25393:
bge_cont.25389:
	li	t0, 10	! block 144
	print_char	t0	! block 144
	jal	zero, beq_cont.25355
beq_else.25354:
	flw	f0, 0(s3)	! block 69
	ftoi	t0, f0	! block 69
	li	t1, 255	! block 69
	blt	t1, t0, bge_else.25398
	blt	t0, zero, bge_else.25400
	jal	zero, bge_cont.25401
bge_else.25400:
	li	t0, 0	! block 148
bge_cont.25401:
	jal	zero, bge_cont.25399
bge_else.25398:
	li	t0, 255	! block 146
bge_cont.25399:
	print_char	t0	! block 150
	flw	f0, 4(s3)	! block 150
	ftoi	t0, f0	! block 150
	li	t1, 255	! block 150
	blt	t1, t0, bge_else.25402
	blt	t0, zero, bge_else.25404
	jal	zero, bge_cont.25405
bge_else.25404:
	li	t0, 0	! block 154
bge_cont.25405:
	jal	zero, bge_cont.25403
bge_else.25402:
	li	t0, 255	! block 152
bge_cont.25403:
	print_char	t0	! block 156
	flw	f0, 8(s3)	! block 156
	ftoi	t0, f0	! block 156
	li	t1, 255	! block 156
	blt	t1, t0, bge_else.25406
	blt	t0, zero, bge_else.25408
	jal	zero, bge_cont.25409
bge_else.25408:
	li	t0, 0	! block 160
bge_cont.25409:
	jal	zero, bge_cont.25407
bge_else.25406:
	li	t0, 255	! block 158
bge_cont.25407:
	print_char	t0	! block 162
beq_cont.25355:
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
	beq zero, zero, 	loop.20476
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
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	mv	s5, a0	! block 1
	li	a0, 3	! block 1
	la	tmp, l.18240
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
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	sw	a0, 4(s3)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	sw	a0, 8(s3)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	sw	a0, 12(s3)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.18240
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
	la	tmp, l.18240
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
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	sw	a0, 4(s2)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	sw	a0, 8(s2)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	sw	a0, 12(s2)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	sw	a0, 16(s2)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.18240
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
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	sw	a0, 4(s1)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	sw	a0, 8(s1)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	sw	a0, 12(s1)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.18240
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
	la	tmp, l.18240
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
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	sw	a0, 4(s0)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	sw	a0, 8(s0)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	sw	a0, 12(s0)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.18240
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
	sw	s4, -20(sp)	! block 1
	sw	s5, -24(sp)	! block 1
	fsw	f20, -28(sp)	! block 1
	fsw	f21, -32(sp)	! block 1
	lw	s5, 12(a6)	! block 1
	lw	s4, 8(a6)	! block 1
	lw	s3, 4(a6)	! block 1
	mv	s2, a0	! block 1
	fsw	f10, -36(sp)	! block 1
	fsw	f11, -40(sp)	! block 1
	mv	s1, a1	! block 1
	mv	s0, a2	! block 1
loop.20667:
	li	t0, 5	! block 2
	blt	s2, t0, bge_else.25410
	fsqr	f0, f8	! block 3
	fsqr	f1, f9	! block 3
	fadd	f0, f0, f1	! block 3
	la	tmp, l.18137
	flw	f1, 0(tmp)	! block 3
	fadd	f0, f0, f1	! block 3
	fsqrt	f1, f0	! block 3
	finv	f0, f1	! block 3
	fmul	f4, f8, f0	! block 3
	finv	f0, f1	! block 3
	fmul	f3, f9, f0	! block 3
	la	tmp, l.18137
	flw	f0, 0(tmp)	! block 3
	finv	f1, f1	! block 3
	fmul	f5, f0, f1	! block 3
	slli	t0, s1, 2	! block 3
	add	t0, s4, t0	! block 3
	lw	t1, 0(t0)	! block 3
	slli	t0, s0, 2	! block 3
	add	t0, t1, t0	! block 3
	lw	t0, 0(t0)	! block 3
	lw	t0, 0(t0)	! block 3
	fsw	f4, 0(t0)	! block 3
	fsw	f3, 4(t0)	! block 3
	fsw	f5, 8(t0)	! block 3
	addi	t0, s0, 40	! block 3
	slli	t0, t0, 2	! block 3
	add	t0, t1, t0	! block 3
	lw	t0, 0(t0)	! block 3
	lw	t0, 0(t0)	! block 3
	fneg	f0, f3	! block 3
	fsw	f4, 0(t0)	! block 3
	fsw	f5, 4(t0)	! block 3
	fsw	f0, 8(t0)	! block 3
	addi	t0, s0, 80	! block 3
	slli	t0, t0, 2	! block 3
	add	t0, t1, t0	! block 3
	lw	t0, 0(t0)	! block 3
	lw	t0, 0(t0)	! block 3
	fneg	f0, f4	! block 3
	fneg	f1, f3	! block 3
	fsw	f5, 0(t0)	! block 3
	fsw	f0, 4(t0)	! block 3
	fsw	f1, 8(t0)	! block 3
	addi	t0, s0, 1	! block 3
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
	addi	t0, s0, 41	! block 3
	slli	t0, t0, 2	! block 3
	add	t0, t1, t0	! block 3
	lw	t0, 0(t0)	! block 3
	lw	t0, 0(t0)	! block 3
	fneg	f0, f4	! block 3
	fneg	f1, f5	! block 3
	fsw	f0, 0(t0)	! block 3
	fsw	f1, 4(t0)	! block 3
	fsw	f3, 8(t0)	! block 3
	addi	t0, s0, 81	! block 3
	slli	t0, t0, 2	! block 3
	add	t0, t1, t0	! block 3
	lw	t0, 0(t0)	! block 3
	lw	t0, 0(t0)	! block 3
	fneg	f0, f5	! block 3
	fsw	f0, 0(t0)	! block 3
	fsw	f4, 4(t0)	! block 3
	lw	s0, -4(sp)	! block 3
	lw	s1, -8(sp)	! block 3
	lw	s2, -12(sp)	! block 3
	lw	s3, -16(sp)	! block 3
	lw	s4, -20(sp)	! block 3
	lw	s5, -24(sp)	! block 3
	flw	f20, -28(sp)	! block 3
	flw	f21, -32(sp)	! block 3
	fsw	f3, 8(t0)	! block 3
	ret
bge_else.25410:
	fmul	f0, f9, f9	! block 4
	la	tmp, l.19808
	flw	f1, 0(tmp)	! block 4
	fadd	f0, f0, f1	! block 4
	fsqrt	f0, f0	! block 4
	fsw	f0, -44(sp)	! block 4
	la	tmp, l.18137
	flw	f3, 0(tmp)	! block 4
	flw	f0, -44(sp)	! block 4
	finv	f0, f0	! block 4
	fmul	f1, f3, f0	! block 4
	la	tmp, l.18240
	flw	f2, 0(tmp)	! block 4
	fless	t0, f2, f1	! block 4
	bne	t0, zero, beq_else.25411
	fneg	f0, f1	! block 5
	la	tmp, l.18213
	flw	f1, 0(tmp)	! block 5
	fless	t0, f0, f1	! block 5
	bne	t0, zero, beq_else.25413
	la	tmp, l.18125
	flw	f4, 0(tmp)	! block 7
	finv	f0, f0	! block 7
	fmul	f0, f3, f0	! block 7
	fmul	f1, f0, f0	! block 7
	fmul	f3, f0, f1	! block 7
	fmul	f5, f1, f3	! block 7
	fmul	f6, f1, f5	! block 7
	fmul	f7, f1, f6	! block 7
	la	tmp, l.18217
	flw	f1, 0(tmp)	! block 7
	finv	f1, f1	! block 7
	fmul	f1, f3, f1	! block 7
	fsub	f0, f0, f1	! block 7
	la	tmp, l.18219
	flw	f1, 0(tmp)	! block 7
	finv	f1, f1	! block 7
	fmul	f1, f5, f1	! block 7
	fadd	f0, f0, f1	! block 7
	la	tmp, l.18221
	flw	f1, 0(tmp)	! block 7
	finv	f1, f1	! block 7
	fmul	f1, f6, f1	! block 7
	fsub	f0, f0, f1	! block 7
	la	tmp, l.18223
	flw	f1, 0(tmp)	! block 7
	finv	f1, f1	! block 7
	fmul	f1, f7, f1	! block 7
	fadd	f0, f0, f1	! block 7
	fsub	f0, f4, f0	! block 7
	jal	zero, beq_cont.25414
beq_else.25413:
	la	tmp, l.18215
	flw	f1, 0(tmp)	! block 8
	fless	t0, f0, f1	! block 8
	bne	t0, zero, beq_else.25415
	la	tmp, l.18127
	flw	f4, 0(tmp)	! block 9
	fsub	f1, f0, f3	! block 9
	fadd	f0, f0, f3	! block 9
	finv	f0, f0	! block 9
	fmul	f0, f1, f0	! block 9
	fmul	f1, f0, f0	! block 9
	fmul	f3, f0, f1	! block 9
	fmul	f5, f1, f3	! block 9
	fmul	f6, f1, f5	! block 9
	fmul	f7, f1, f6	! block 9
	la	tmp, l.18217
	flw	f1, 0(tmp)	! block 9
	finv	f1, f1	! block 9
	fmul	f1, f3, f1	! block 9
	fsub	f0, f0, f1	! block 9
	la	tmp, l.18219
	flw	f1, 0(tmp)	! block 9
	finv	f1, f1	! block 9
	fmul	f1, f5, f1	! block 9
	fadd	f0, f0, f1	! block 9
	la	tmp, l.18221
	flw	f1, 0(tmp)	! block 9
	finv	f1, f1	! block 9
	fmul	f1, f6, f1	! block 9
	fsub	f0, f0, f1	! block 9
	la	tmp, l.18223
	flw	f1, 0(tmp)	! block 9
	finv	f1, f1	! block 9
	fmul	f1, f7, f1	! block 9
	fadd	f0, f0, f1	! block 9
	fadd	f0, f4, f0	! block 9
	jal	zero, beq_cont.25416
beq_else.25415:
	fmul	f1, f0, f0	! block 10
	fmul	f3, f0, f1	! block 10
	fmul	f4, f1, f3	! block 10
	fmul	f5, f1, f4	! block 10
	fmul	f6, f1, f5	! block 10
	la	tmp, l.18217
	flw	f1, 0(tmp)	! block 10
	finv	f1, f1	! block 10
	fmul	f1, f3, f1	! block 10
	fsub	f0, f0, f1	! block 10
	la	tmp, l.18219
	flw	f1, 0(tmp)	! block 10
	finv	f1, f1	! block 10
	fmul	f1, f4, f1	! block 10
	fadd	f0, f0, f1	! block 10
	la	tmp, l.18221
	flw	f1, 0(tmp)	! block 10
	finv	f1, f1	! block 10
	fmul	f1, f5, f1	! block 10
	fsub	f0, f0, f1	! block 10
	la	tmp, l.18223
	flw	f1, 0(tmp)	! block 10
	finv	f1, f1	! block 10
	fmul	f1, f6, f1	! block 10
	fadd	f0, f0, f1	! block 10
beq_cont.25416:
beq_cont.25414:
	fneg	f1, f0	! block 12
	jal	zero, beq_cont.25412
beq_else.25411:
	la	tmp, l.18213
	flw	f0, 0(tmp)	! block 6
	fless	t0, f1, f0	! block 6
	bne	t0, zero, beq_else.25417
	la	tmp, l.18125
	flw	f4, 0(tmp)	! block 13
	finv	f0, f1	! block 13
	fmul	f0, f3, f0	! block 13
	fmul	f1, f0, f0	! block 13
	fmul	f3, f0, f1	! block 13
	fmul	f5, f1, f3	! block 13
	fmul	f6, f1, f5	! block 13
	fmul	f7, f1, f6	! block 13
	la	tmp, l.18217
	flw	f1, 0(tmp)	! block 13
	finv	f1, f1	! block 13
	fmul	f1, f3, f1	! block 13
	fsub	f0, f0, f1	! block 13
	la	tmp, l.18219
	flw	f1, 0(tmp)	! block 13
	finv	f1, f1	! block 13
	fmul	f1, f5, f1	! block 13
	fadd	f0, f0, f1	! block 13
	la	tmp, l.18221
	flw	f1, 0(tmp)	! block 13
	finv	f1, f1	! block 13
	fmul	f1, f6, f1	! block 13
	fsub	f0, f0, f1	! block 13
	la	tmp, l.18223
	flw	f1, 0(tmp)	! block 13
	finv	f1, f1	! block 13
	fmul	f1, f7, f1	! block 13
	fadd	f0, f0, f1	! block 13
	fsub	f1, f4, f0	! block 13
	jal	zero, beq_cont.25418
beq_else.25417:
	la	tmp, l.18215
	flw	f0, 0(tmp)	! block 14
	fless	t0, f1, f0	! block 14
	bne	t0, zero, beq_else.25419
	la	tmp, l.18127
	flw	f4, 0(tmp)	! block 15
	fsub	f0, f1, f3	! block 15
	fadd	f1, f3, f1	! block 15
	finv	f1, f1	! block 15
	fmul	f0, f0, f1	! block 15
	fmul	f1, f0, f0	! block 15
	fmul	f3, f0, f1	! block 15
	fmul	f5, f1, f3	! block 15
	fmul	f6, f1, f5	! block 15
	fmul	f7, f1, f6	! block 15
	la	tmp, l.18217
	flw	f1, 0(tmp)	! block 15
	finv	f1, f1	! block 15
	fmul	f1, f3, f1	! block 15
	fsub	f0, f0, f1	! block 15
	la	tmp, l.18219
	flw	f1, 0(tmp)	! block 15
	finv	f1, f1	! block 15
	fmul	f1, f5, f1	! block 15
	fadd	f0, f0, f1	! block 15
	la	tmp, l.18221
	flw	f1, 0(tmp)	! block 15
	finv	f1, f1	! block 15
	fmul	f1, f6, f1	! block 15
	fsub	f0, f0, f1	! block 15
	la	tmp, l.18223
	flw	f1, 0(tmp)	! block 15
	finv	f1, f1	! block 15
	fmul	f1, f7, f1	! block 15
	fadd	f0, f0, f1	! block 15
	fadd	f1, f4, f0	! block 15
	jal	zero, beq_cont.25420
beq_else.25419:
	fmul	f0, f1, f1	! block 16
	fmul	f3, f1, f0	! block 16
	fmul	f4, f0, f3	! block 16
	fmul	f5, f0, f4	! block 16
	fmul	f6, f0, f5	! block 16
	la	tmp, l.18217
	flw	f0, 0(tmp)	! block 16
	finv	f0, f0	! block 16
	fmul	f0, f3, f0	! block 16
	fsub	f0, f1, f0	! block 16
	la	tmp, l.18219
	flw	f1, 0(tmp)	! block 16
	finv	f1, f1	! block 16
	fmul	f1, f4, f1	! block 16
	fadd	f0, f0, f1	! block 16
	la	tmp, l.18221
	flw	f1, 0(tmp)	! block 16
	finv	f1, f1	! block 16
	fmul	f1, f5, f1	! block 16
	fsub	f0, f0, f1	! block 16
	la	tmp, l.18223
	flw	f1, 0(tmp)	! block 16
	finv	f1, f1	! block 16
	fmul	f1, f6, f1	! block 16
	fadd	f1, f0, f1	! block 16
beq_cont.25420:
beq_cont.25418:
beq_cont.25412:
	flw	f0, -36(sp)	! block 19
	fmul	f21, f0, f1	! block 19
	fmv	f8, f21	! block 19
loop.20702:
	fless	t0, f2, f8	! block 20
	bne	t0, zero, beq_else.25421
	la	tmp, l.18242
	flw	f0, 0(tmp)	! block 21
	fadd	f8, f0, f8	! block 21
	beq zero, zero, 	loop.20702
	jal	zero, beq_cont.25422
beq_else.25421:
	la	tmp, l.18242
	flw	f0, 0(tmp)	! block 22
	fless	t0, f0, f8	! block 22
	bne	t0, zero, beq_else.25423
	jal	zero, beq_cont.25424
beq_else.25423:
	fsub	f8, f8, f0	! block 24
	beq zero, zero, 	loop.20702
beq_cont.25424:
beq_cont.25422:
	mv	a6, s5	! block 27
	subi	sp, sp, 48	! block 27
	sw	ra, 0(sp)	! block 27
	lw	tmp, 0(a6)	! block 27
	jalr	ra, tmp, 0	! block 27
	lw	ra, 0(sp)	! block 27
	addi	sp, sp, 48	! block 27
	fmv	f20, f8	! block 27
loop.20708:
	la	tmp, l.18240
	flw	f0, 0(tmp)	! block 28
	fless	t0, f0, f21	! block 28
	bne	t0, zero, beq_else.25425
	la	tmp, l.18242
	flw	f0, 0(tmp)	! block 29
	fadd	f21, f0, f21	! block 29
	beq zero, zero, 	loop.20708
	jal	zero, beq_cont.25426
beq_else.25425:
	la	tmp, l.18242
	flw	f0, 0(tmp)	! block 30
	fless	t0, f0, f21	! block 30
	bne	t0, zero, beq_else.25427
	jal	zero, beq_cont.25428
beq_else.25427:
	fsub	f21, f21, f0	! block 32
	beq zero, zero, 	loop.20708
beq_cont.25428:
beq_cont.25426:
	mv	a6, s3	! block 35
	fmv	f8, f21	! block 35
	subi	sp, sp, 48	! block 35
	sw	ra, 0(sp)	! block 35
	lw	tmp, 0(a6)	! block 35
	jalr	ra, tmp, 0	! block 35
	lw	ra, 0(sp)	! block 35
	addi	sp, sp, 48	! block 35
	finv	f0, f8	! block 35
	fmul	f1, f20, f0	! block 35
	flw	f0, -44(sp)	! block 35
	fmul	f0, f0, f1	! block 35
	fsw	f0, -48(sp)	! block 35
	addi	s2, s2, 1	! block 35
	flw	f0, -48(sp)	! block 35
	fmul	f0, f0, f0	! block 35
	la	tmp, l.19808
	flw	f1, 0(tmp)	! block 35
	fadd	f0, f0, f1	! block 35
	fsqrt	f0, f0	! block 35
	fsw	f0, -52(sp)	! block 35
	la	tmp, l.18137
	flw	f3, 0(tmp)	! block 35
	flw	f0, -52(sp)	! block 35
	finv	f0, f0	! block 35
	fmul	f1, f3, f0	! block 35
	la	tmp, l.18240
	flw	f2, 0(tmp)	! block 35
	fless	t0, f2, f1	! block 35
	bne	t0, zero, beq_else.25429
	fneg	f0, f1	! block 36
	la	tmp, l.18213
	flw	f1, 0(tmp)	! block 36
	fless	t0, f0, f1	! block 36
	bne	t0, zero, beq_else.25431
	la	tmp, l.18125
	flw	f4, 0(tmp)	! block 38
	finv	f0, f0	! block 38
	fmul	f0, f3, f0	! block 38
	fmul	f1, f0, f0	! block 38
	fmul	f3, f0, f1	! block 38
	fmul	f5, f1, f3	! block 38
	fmul	f6, f1, f5	! block 38
	fmul	f7, f1, f6	! block 38
	la	tmp, l.18217
	flw	f1, 0(tmp)	! block 38
	finv	f1, f1	! block 38
	fmul	f1, f3, f1	! block 38
	fsub	f0, f0, f1	! block 38
	la	tmp, l.18219
	flw	f1, 0(tmp)	! block 38
	finv	f1, f1	! block 38
	fmul	f1, f5, f1	! block 38
	fadd	f0, f0, f1	! block 38
	la	tmp, l.18221
	flw	f1, 0(tmp)	! block 38
	finv	f1, f1	! block 38
	fmul	f1, f6, f1	! block 38
	fsub	f0, f0, f1	! block 38
	la	tmp, l.18223
	flw	f1, 0(tmp)	! block 38
	finv	f1, f1	! block 38
	fmul	f1, f7, f1	! block 38
	fadd	f0, f0, f1	! block 38
	fsub	f0, f4, f0	! block 38
	jal	zero, beq_cont.25432
beq_else.25431:
	la	tmp, l.18215
	flw	f1, 0(tmp)	! block 39
	fless	t0, f0, f1	! block 39
	bne	t0, zero, beq_else.25433
	la	tmp, l.18127
	flw	f4, 0(tmp)	! block 40
	fsub	f1, f0, f3	! block 40
	fadd	f0, f0, f3	! block 40
	finv	f0, f0	! block 40
	fmul	f0, f1, f0	! block 40
	fmul	f1, f0, f0	! block 40
	fmul	f3, f0, f1	! block 40
	fmul	f5, f1, f3	! block 40
	fmul	f6, f1, f5	! block 40
	fmul	f7, f1, f6	! block 40
	la	tmp, l.18217
	flw	f1, 0(tmp)	! block 40
	finv	f1, f1	! block 40
	fmul	f1, f3, f1	! block 40
	fsub	f0, f0, f1	! block 40
	la	tmp, l.18219
	flw	f1, 0(tmp)	! block 40
	finv	f1, f1	! block 40
	fmul	f1, f5, f1	! block 40
	fadd	f0, f0, f1	! block 40
	la	tmp, l.18221
	flw	f1, 0(tmp)	! block 40
	finv	f1, f1	! block 40
	fmul	f1, f6, f1	! block 40
	fsub	f0, f0, f1	! block 40
	la	tmp, l.18223
	flw	f1, 0(tmp)	! block 40
	finv	f1, f1	! block 40
	fmul	f1, f7, f1	! block 40
	fadd	f0, f0, f1	! block 40
	fadd	f0, f4, f0	! block 40
	jal	zero, beq_cont.25434
beq_else.25433:
	fmul	f1, f0, f0	! block 41
	fmul	f3, f0, f1	! block 41
	fmul	f4, f1, f3	! block 41
	fmul	f5, f1, f4	! block 41
	fmul	f6, f1, f5	! block 41
	la	tmp, l.18217
	flw	f1, 0(tmp)	! block 41
	finv	f1, f1	! block 41
	fmul	f1, f3, f1	! block 41
	fsub	f0, f0, f1	! block 41
	la	tmp, l.18219
	flw	f1, 0(tmp)	! block 41
	finv	f1, f1	! block 41
	fmul	f1, f4, f1	! block 41
	fadd	f0, f0, f1	! block 41
	la	tmp, l.18221
	flw	f1, 0(tmp)	! block 41
	finv	f1, f1	! block 41
	fmul	f1, f5, f1	! block 41
	fsub	f0, f0, f1	! block 41
	la	tmp, l.18223
	flw	f1, 0(tmp)	! block 41
	finv	f1, f1	! block 41
	fmul	f1, f6, f1	! block 41
	fadd	f0, f0, f1	! block 41
beq_cont.25434:
beq_cont.25432:
	fneg	f1, f0	! block 43
	jal	zero, beq_cont.25430
beq_else.25429:
	la	tmp, l.18213
	flw	f0, 0(tmp)	! block 37
	fless	t0, f1, f0	! block 37
	bne	t0, zero, beq_else.25435
	la	tmp, l.18125
	flw	f4, 0(tmp)	! block 44
	finv	f0, f1	! block 44
	fmul	f0, f3, f0	! block 44
	fmul	f1, f0, f0	! block 44
	fmul	f3, f0, f1	! block 44
	fmul	f5, f1, f3	! block 44
	fmul	f6, f1, f5	! block 44
	fmul	f7, f1, f6	! block 44
	la	tmp, l.18217
	flw	f1, 0(tmp)	! block 44
	finv	f1, f1	! block 44
	fmul	f1, f3, f1	! block 44
	fsub	f0, f0, f1	! block 44
	la	tmp, l.18219
	flw	f1, 0(tmp)	! block 44
	finv	f1, f1	! block 44
	fmul	f1, f5, f1	! block 44
	fadd	f0, f0, f1	! block 44
	la	tmp, l.18221
	flw	f1, 0(tmp)	! block 44
	finv	f1, f1	! block 44
	fmul	f1, f6, f1	! block 44
	fsub	f0, f0, f1	! block 44
	la	tmp, l.18223
	flw	f1, 0(tmp)	! block 44
	finv	f1, f1	! block 44
	fmul	f1, f7, f1	! block 44
	fadd	f0, f0, f1	! block 44
	fsub	f1, f4, f0	! block 44
	jal	zero, beq_cont.25436
beq_else.25435:
	la	tmp, l.18215
	flw	f0, 0(tmp)	! block 45
	fless	t0, f1, f0	! block 45
	bne	t0, zero, beq_else.25437
	la	tmp, l.18127
	flw	f4, 0(tmp)	! block 46
	fsub	f0, f1, f3	! block 46
	fadd	f1, f3, f1	! block 46
	finv	f1, f1	! block 46
	fmul	f0, f0, f1	! block 46
	fmul	f1, f0, f0	! block 46
	fmul	f3, f0, f1	! block 46
	fmul	f5, f1, f3	! block 46
	fmul	f6, f1, f5	! block 46
	fmul	f7, f1, f6	! block 46
	la	tmp, l.18217
	flw	f1, 0(tmp)	! block 46
	finv	f1, f1	! block 46
	fmul	f1, f3, f1	! block 46
	fsub	f0, f0, f1	! block 46
	la	tmp, l.18219
	flw	f1, 0(tmp)	! block 46
	finv	f1, f1	! block 46
	fmul	f1, f5, f1	! block 46
	fadd	f0, f0, f1	! block 46
	la	tmp, l.18221
	flw	f1, 0(tmp)	! block 46
	finv	f1, f1	! block 46
	fmul	f1, f6, f1	! block 46
	fsub	f0, f0, f1	! block 46
	la	tmp, l.18223
	flw	f1, 0(tmp)	! block 46
	finv	f1, f1	! block 46
	fmul	f1, f7, f1	! block 46
	fadd	f0, f0, f1	! block 46
	fadd	f1, f4, f0	! block 46
	jal	zero, beq_cont.25438
beq_else.25437:
	fmul	f0, f1, f1	! block 47
	fmul	f3, f1, f0	! block 47
	fmul	f4, f0, f3	! block 47
	fmul	f5, f0, f4	! block 47
	fmul	f6, f0, f5	! block 47
	la	tmp, l.18217
	flw	f0, 0(tmp)	! block 47
	finv	f0, f0	! block 47
	fmul	f0, f3, f0	! block 47
	fsub	f0, f1, f0	! block 47
	la	tmp, l.18219
	flw	f1, 0(tmp)	! block 47
	finv	f1, f1	! block 47
	fmul	f1, f4, f1	! block 47
	fadd	f0, f0, f1	! block 47
	la	tmp, l.18221
	flw	f1, 0(tmp)	! block 47
	finv	f1, f1	! block 47
	fmul	f1, f5, f1	! block 47
	fsub	f0, f0, f1	! block 47
	la	tmp, l.18223
	flw	f1, 0(tmp)	! block 47
	finv	f1, f1	! block 47
	fmul	f1, f6, f1	! block 47
	fadd	f1, f0, f1	! block 47
beq_cont.25438:
beq_cont.25436:
beq_cont.25430:
	flw	f0, -40(sp)	! block 50
	fmul	f21, f0, f1	! block 50
	fmv	f8, f21	! block 50
loop.20749:
	fless	t0, f2, f8	! block 51
	bne	t0, zero, beq_else.25439
	la	tmp, l.18242
	flw	f0, 0(tmp)	! block 52
	fadd	f8, f0, f8	! block 52
	beq zero, zero, 	loop.20749
	jal	zero, beq_cont.25440
beq_else.25439:
	la	tmp, l.18242
	flw	f0, 0(tmp)	! block 53
	fless	t0, f0, f8	! block 53
	bne	t0, zero, beq_else.25441
	jal	zero, beq_cont.25442
beq_else.25441:
	fsub	f8, f8, f0	! block 55
	beq zero, zero, 	loop.20749
beq_cont.25442:
beq_cont.25440:
	mv	a6, s5	! block 58
	subi	sp, sp, 56	! block 58
	sw	ra, 0(sp)	! block 58
	lw	tmp, 0(a6)	! block 58
	jalr	ra, tmp, 0	! block 58
	lw	ra, 0(sp)	! block 58
	addi	sp, sp, 56	! block 58
	fmv	f20, f8	! block 58
loop.20755:
	la	tmp, l.18240
	flw	f0, 0(tmp)	! block 59
	fless	t0, f0, f21	! block 59
	bne	t0, zero, beq_else.25443
	la	tmp, l.18242
	flw	f0, 0(tmp)	! block 60
	fadd	f21, f0, f21	! block 60
	beq zero, zero, 	loop.20755
	jal	zero, beq_cont.25444
beq_else.25443:
	la	tmp, l.18242
	flw	f0, 0(tmp)	! block 61
	fless	t0, f0, f21	! block 61
	bne	t0, zero, beq_else.25445
	jal	zero, beq_cont.25446
beq_else.25445:
	fsub	f21, f21, f0	! block 63
	beq zero, zero, 	loop.20755
beq_cont.25446:
beq_cont.25444:
	mv	a6, s3	! block 66
	fmv	f8, f21	! block 66
	subi	sp, sp, 56	! block 66
	sw	ra, 0(sp)	! block 66
	lw	tmp, 0(a6)	! block 66
	jalr	ra, tmp, 0	! block 66
	lw	ra, 0(sp)	! block 66
	addi	sp, sp, 56	! block 66
	finv	f0, f8	! block 66
	fmul	f1, f20, f0	! block 66
	flw	f0, -52(sp)	! block 66
	fmul	f9, f0, f1	! block 66
	mv	t2, s2	! block 66
	flw	f8, -48(sp)	! block 66
	flw	f0, -36(sp)	! block 66
	flw	f1, -40(sp)	! block 66
	mv	t1, s1	! block 66
	mv	t0, s0	! block 66
	mv	s2, t2	! block 66
	fsw	f0, -36(sp)	! block 66
	fsw	f1, -40(sp)	! block 66
	mv	s1, t1	! block 66
	mv	s0, t0	! block 66
	beq zero, zero, 	loop.20667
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
loop.20797:
	blt	s2, zero, bge_else.25447
	itof	f0, s2	! block 3
	la	tmp, l.20798
	flw	f1, 0(tmp)	! block 3
	fmul	f0, f0, f1	! block 3
	la	tmp, l.20799
	flw	f1, 0(tmp)	! block 3
	fsub	f20, f0, f1	! block 3
	li	s4, 4	! block 3
	mv	s5, s1	! block 3
	mv	s6, s0	! block 3
loop.20800:
	blt	s4, zero, bge_else.25448
	itof	f0, s4	! block 6
	la	tmp, l.20798
	flw	f1, 0(tmp)	! block 6
	fmul	f0, f0, f1	! block 6
	la	tmp, l.20799
	flw	f1, 0(tmp)	! block 6
	fsub	f10, f0, f1	! block 6
	la	tmp, l.18240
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
	la	tmp, l.20798
	flw	f1, 0(tmp)	! block 6
	fmul	f0, f0, f1	! block 6
	la	tmp, l.19808
	flw	f1, 0(tmp)	! block 6
	fadd	f10, f0, f1	! block 6
	la	tmp, l.18240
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
	blt	t1, t0, bge_else.25450
	subi	t1, t1, 5	! block 8
	jal	zero, bge_cont.25451
bge_else.25450:
bge_cont.25451:
	mv	t0, s6	! block 10
	mv	s4, t2	! block 10
	mv	s5, t1	! block 10
	mv	s6, t0	! block 10
	beq zero, zero, 	loop.20800
	jal	zero, bge_cont.25449
bge_else.25448:
bge_cont.25449:
	subi	t2, s2, 1	! block 12
	addi	t1, s1, 2	! block 12
	li	t0, 5	! block 12
	blt	t1, t0, bge_else.25452
	subi	t1, t1, 5	! block 13
	jal	zero, bge_cont.25453
bge_else.25452:
bge_cont.25453:
	addi	t0, s0, 4	! block 15
	mv	s2, t2	! block 15
	mv	s1, t1	! block 15
	mv	s0, t0	! block 15
	beq zero, zero, 	loop.20797
bge_else.25447:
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
	la	tmp, l.18137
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
	la	tmp, l.18240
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
loop.20840:
	blt	s5, zero, bge_else.25454
	slli	t0, s5, 2	! block 3
	add	t0, s4, t0	! block 3
	lw	a1, 0(t0)	! block 3
	lw	s6, 4(s1)	! block 3
	lw	a0, 0(s1)	! block 3
	lw	t1, 4(a1)	! block 3
	bne	t1, s0, beq_else.25456
	subi	sp, sp, 80	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, setup_rect_table.2762	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 80	! block 5
	slli	t0, s5, 2	! block 5
	add	t0, s6, t0	! block 5
	sw	a0, 0(t0)	! block 5
	jal	zero, beq_cont.25457
beq_else.25456:
	li	t0, 2	! block 6
	bne	t1, t0, beq_else.25458
	subi	sp, sp, 80	! block 7
	sw	ra, 0(sp)	! block 7
	jal	ra, setup_surface_table.2765	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 80	! block 7
	slli	t0, s5, 2	! block 7
	add	t0, s6, t0	! block 7
	sw	a0, 0(t0)	! block 7
	jal	zero, beq_cont.25459
beq_else.25458:
	subi	sp, sp, 80	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, setup_second_table.2768	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 80	! block 8
	slli	t0, s5, 2	! block 8
	add	t0, s6, t0	! block 8
	sw	a0, 0(t0)	! block 8
beq_cont.25459:
beq_cont.25457:
	subi	t0, s5, 1	! block 10
	mv	t1, s1	! block 10
	mv	s1, t1	! block 10
	mv	s5, t0	! block 10
	beq zero, zero, 	loop.20840
	jal	zero, bge_cont.25455
bge_else.25454:
bge_cont.25455:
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
	la	tmp, l.18240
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
loop.20871:
	blt	s5, zero, bge_else.25460
	slli	t0, s5, 2	! block 14
	add	t0, s4, t0	! block 14
	lw	a1, 0(t0)	! block 14
	lw	s6, 4(s1)	! block 14
	lw	a0, 0(s1)	! block 14
	lw	t1, 4(a1)	! block 14
	bne	t1, s0, beq_else.25462
	subi	sp, sp, 88	! block 16
	sw	ra, 0(sp)	! block 16
	jal	ra, setup_rect_table.2762	! block 16
	lw	ra, 0(sp)	! block 16
	addi	sp, sp, 88	! block 16
	slli	t0, s5, 2	! block 16
	add	t0, s6, t0	! block 16
	sw	a0, 0(t0)	! block 16
	jal	zero, beq_cont.25463
beq_else.25462:
	li	t0, 2	! block 17
	bne	t1, t0, beq_else.25464
	subi	sp, sp, 88	! block 18
	sw	ra, 0(sp)	! block 18
	jal	ra, setup_surface_table.2765	! block 18
	lw	ra, 0(sp)	! block 18
	addi	sp, sp, 88	! block 18
	slli	t0, s5, 2	! block 18
	add	t0, s6, t0	! block 18
	sw	a0, 0(t0)	! block 18
	jal	zero, beq_cont.25465
beq_else.25464:
	subi	sp, sp, 88	! block 19
	sw	ra, 0(sp)	! block 19
	jal	ra, setup_second_table.2768	! block 19
	lw	ra, 0(sp)	! block 19
	addi	sp, sp, 88	! block 19
	slli	t0, s5, 2	! block 19
	add	t0, s6, t0	! block 19
	sw	a0, 0(t0)	! block 19
beq_cont.25465:
beq_cont.25463:
	subi	t0, s5, 1	! block 21
	mv	t1, s1	! block 21
	mv	s1, t1	! block 21
	mv	s5, t0	! block 21
	beq zero, zero, 	loop.20871
	jal	zero, bge_cont.25461
bge_else.25460:
bge_cont.25461:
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
	la	tmp, l.18240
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
loop.20902:
	blt	s2, zero, bge_else.25466
	slli	t0, s2, 2	! block 25
	add	t0, s4, t0	! block 25
	lw	a1, 0(t0)	! block 25
	lw	s3, 4(s1)	! block 25
	lw	a0, 0(s1)	! block 25
	lw	t1, 4(a1)	! block 25
	bne	t1, s0, beq_else.25468
	subi	sp, sp, 88	! block 27
	sw	ra, 0(sp)	! block 27
	jal	ra, setup_rect_table.2762	! block 27
	lw	ra, 0(sp)	! block 27
	addi	sp, sp, 88	! block 27
	slli	t0, s2, 2	! block 27
	add	t0, s3, t0	! block 27
	sw	a0, 0(t0)	! block 27
	jal	zero, beq_cont.25469
beq_else.25468:
	li	t0, 2	! block 28
	bne	t1, t0, beq_else.25470
	subi	sp, sp, 88	! block 29
	sw	ra, 0(sp)	! block 29
	jal	ra, setup_surface_table.2765	! block 29
	lw	ra, 0(sp)	! block 29
	addi	sp, sp, 88	! block 29
	slli	t0, s2, 2	! block 29
	add	t0, s3, t0	! block 29
	sw	a0, 0(t0)	! block 29
	jal	zero, beq_cont.25471
beq_else.25470:
	subi	sp, sp, 88	! block 30
	sw	ra, 0(sp)	! block 30
	jal	ra, setup_second_table.2768	! block 30
	lw	ra, 0(sp)	! block 30
	addi	sp, sp, 88	! block 30
	slli	t0, s2, 2	! block 30
	add	t0, s3, t0	! block 30
	sw	a0, 0(t0)	! block 30
beq_cont.25471:
beq_cont.25469:
	subi	t0, s2, 1	! block 32
	mv	t1, s1	! block 32
	mv	s1, t1	! block 32
	mv	s2, t0	! block 32
	beq zero, zero, 	loop.20902
	jal	zero, bge_cont.25467
bge_else.25466:
bge_cont.25467:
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
	la	tmp, l.18137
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
	la	tmp, l.18138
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
	la	tmp, l.18240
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
loop.20944:
	blt	s3, zero, bge_else.25472
	slli	t0, s3, 2	! block 3
	add	t0, s6, t0	! block 3
	lw	a1, 0(t0)	! block 3
	lw	s4, 4(s1)	! block 3
	lw	a0, 0(s1)	! block 3
	lw	t1, 4(a1)	! block 3
	bne	t1, s0, beq_else.25474
	subi	sp, sp, 64	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, setup_rect_table.2762	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 64	! block 5
	slli	t0, s3, 2	! block 5
	add	t0, s4, t0	! block 5
	sw	a0, 0(t0)	! block 5
	jal	zero, beq_cont.25475
beq_else.25474:
	li	t0, 2	! block 6
	bne	t1, t0, beq_else.25476
	subi	sp, sp, 64	! block 7
	sw	ra, 0(sp)	! block 7
	jal	ra, setup_surface_table.2765	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 64	! block 7
	slli	t0, s3, 2	! block 7
	add	t0, s4, t0	! block 7
	sw	a0, 0(t0)	! block 7
	jal	zero, beq_cont.25477
beq_else.25476:
	subi	sp, sp, 64	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, setup_second_table.2768	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 64	! block 8
	slli	t0, s3, 2	! block 8
	add	t0, s4, t0	! block 8
	sw	a0, 0(t0)	! block 8
beq_cont.25477:
beq_cont.25475:
	subi	t0, s3, 1	! block 10
	mv	t1, s1	! block 10
	mv	s1, t1	! block 10
	mv	s3, t0	! block 10
	beq zero, zero, 	loop.20944
	jal	zero, bge_cont.25473
bge_else.25472:
bge_cont.25473:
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
	lw	t0, 92(a6)	! block 1
	sw	t0, -52(sp)	! block 1
	lw	t0, 88(a6)	! block 1
	sw	t0, -56(sp)	! block 1
	lw	t0, 84(a6)	! block 1
	sw	t0, -60(sp)	! block 1
	lw	t0, 80(a6)	! block 1
	sw	t0, -64(sp)	! block 1
	lw	t0, 76(a6)	! block 1
	sw	t0, -68(sp)	! block 1
	lw	t0, 72(a6)	! block 1
	sw	t0, -72(sp)	! block 1
	lw	t0, 68(a6)	! block 1
	sw	t0, -76(sp)	! block 1
	lw	t0, 64(a6)	! block 1
	sw	t0, -80(sp)	! block 1
	lw	t0, 60(a6)	! block 1
	sw	t0, -84(sp)	! block 1
	lw	t0, 56(a6)	! block 1
	sw	t0, -88(sp)	! block 1
	lw	t0, 52(a6)	! block 1
	sw	t0, -92(sp)	! block 1
	lw	t0, 48(a6)	! block 1
	sw	t0, -96(sp)	! block 1
	lw	t0, 44(a6)	! block 1
	sw	t0, -100(sp)	! block 1
	lw	s6, 40(a6)	! block 1
	lw	t0, 36(a6)	! block 1
	sw	t0, -104(sp)	! block 1
	lw	t0, 32(a6)	! block 1
	sw	t0, -108(sp)	! block 1
	lw	t0, 28(a6)	! block 1
	sw	t0, -112(sp)	! block 1
	lw	t0, 24(a6)	! block 1
	sw	t0, -116(sp)	! block 1
	lw	t0, 20(a6)	! block 1
	sw	t0, -120(sp)	! block 1
	lw	t0, 16(a6)	! block 1
	sw	t0, -124(sp)	! block 1
	lw	t0, 12(a6)	! block 1
	sw	t0, -128(sp)	! block 1
	lw	t0, 8(a6)	! block 1
	sw	t0, -132(sp)	! block 1
	lw	t0, 4(a6)	! block 1
	sw	t0, -136(sp)	! block 1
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
	la	tmp, l.20967
	flw	f0, 0(tmp)	! block 1
	itof	f1, a0	! block 1
	finv	f1, f1	! block 1
	fmul	f0, f0, f1	! block 1
	lw	t0, -80(sp)	! block 1
	fsw	f0, 0(t0)	! block 1
	lw	t0, -112(sp)	! block 1
	lw	s0, 0(t0)	! block 1
	subi	sp, sp, 144	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, create_pixel.2957	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 144	! block 1
	mv	a1, a0	! block 1
	mv	a0, s0	! block 1
	subi	sp, sp, 144	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 144	! block 1
	lw	t0, -112(sp)	! block 1
	lw	t0, 0(t0)	! block 1
	subi	t0, t0, 2	! block 1
	mv	s4, a0	! block 1
	mv	s5, t0	! block 1
loop.20975:
	blt	s5, zero, bge_else.25478
	li	a0, 3	! block 3
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 144	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 144	! block 3
	mv	s8, a0	! block 3
	li	a0, 3	! block 3
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 144	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 144	! block 3
	mv	a1, a0	! block 3
	li	a0, 5	! block 3
	subi	sp, sp, 144	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 144	! block 3
	mv	s3, a0	! block 3
	li	a0, 3	! block 3
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 144	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 144	! block 3
	sw	a0, 4(s3)	! block 3
	li	a0, 3	! block 3
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 144	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 144	! block 3
	sw	a0, 8(s3)	! block 3
	li	a0, 3	! block 3
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 144	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 144	! block 3
	sw	a0, 12(s3)	! block 3
	li	a0, 3	! block 3
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 144	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 144	! block 3
	sw	a0, 16(s3)	! block 3
	li	a0, 5	! block 3
	mv	a1, zero	! block 3
	subi	sp, sp, 144	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 144	! block 3
	mv	s7, a0	! block 3
	li	a0, 5	! block 3
	mv	a1, zero	! block 3
	subi	sp, sp, 144	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 144	! block 3
	mv	s10, a0	! block 3
	li	a0, 3	! block 3
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 144	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 144	! block 3
	mv	a1, a0	! block 3
	li	a0, 5	! block 3
	subi	sp, sp, 144	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 144	! block 3
	mv	s2, a0	! block 3
	li	a0, 3	! block 3
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 144	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 144	! block 3
	sw	a0, 4(s2)	! block 3
	li	a0, 3	! block 3
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 144	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 144	! block 3
	sw	a0, 8(s2)	! block 3
	li	a0, 3	! block 3
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 144	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 144	! block 3
	sw	a0, 12(s2)	! block 3
	li	a0, 3	! block 3
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 144	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 144	! block 3
	sw	a0, 16(s2)	! block 3
	li	a0, 3	! block 3
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 144	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 144	! block 3
	mv	a1, a0	! block 3
	li	a0, 5	! block 3
	subi	sp, sp, 144	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 144	! block 3
	mv	s1, a0	! block 3
	li	a0, 3	! block 3
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 144	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 144	! block 3
	sw	a0, 4(s1)	! block 3
	li	a0, 3	! block 3
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 144	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 144	! block 3
	sw	a0, 8(s1)	! block 3
	li	a0, 3	! block 3
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 144	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 144	! block 3
	sw	a0, 12(s1)	! block 3
	li	a0, 3	! block 3
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 144	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 144	! block 3
	sw	a0, 16(s1)	! block 3
	li	a0, 1	! block 3
	mv	a1, zero	! block 3
	subi	sp, sp, 144	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 144	! block 3
	mv	s9, a0	! block 3
	li	a0, 3	! block 3
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 144	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 144	! block 3
	mv	a1, a0	! block 3
	li	a0, 5	! block 3
	subi	sp, sp, 144	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 144	! block 3
	mv	s0, a0	! block 3
	li	a0, 3	! block 3
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 144	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 144	! block 3
	sw	a0, 4(s0)	! block 3
	li	a0, 3	! block 3
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 144	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 144	! block 3
	sw	a0, 8(s0)	! block 3
	li	a0, 3	! block 3
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 144	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 144	! block 3
	sw	a0, 12(s0)	! block 3
	li	a0, 3	! block 3
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 144	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 144	! block 3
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
	beq zero, zero, 	loop.20975
	jal	zero, bge_cont.25479
bge_else.25478:
	sw	s4, -140(sp)	! block 4
bge_cont.25479:
	lw	t0, -112(sp)	! block 6
	lw	s0, 0(t0)	! block 6
	subi	sp, sp, 144	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, create_pixel.2957	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 144	! block 6
	mv	a1, a0	! block 6
	mv	a0, s0	! block 6
	subi	sp, sp, 144	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, min_caml_create_array	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 144	! block 6
	lw	t0, -112(sp)	! block 6
	lw	t0, 0(t0)	! block 6
	subi	t0, t0, 2	! block 6
	mv	s4, a0	! block 6
	mv	s5, t0	! block 6
loop.21065:
	blt	s5, zero, bge_else.25480
	li	a0, 3	! block 8
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 8
	subi	sp, sp, 144	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 144	! block 8
	mv	s8, a0	! block 8
	li	a0, 3	! block 8
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 8
	subi	sp, sp, 144	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 144	! block 8
	mv	a1, a0	! block 8
	li	a0, 5	! block 8
	subi	sp, sp, 144	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 144	! block 8
	mv	s3, a0	! block 8
	li	a0, 3	! block 8
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 8
	subi	sp, sp, 144	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 144	! block 8
	sw	a0, 4(s3)	! block 8
	li	a0, 3	! block 8
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 8
	subi	sp, sp, 144	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 144	! block 8
	sw	a0, 8(s3)	! block 8
	li	a0, 3	! block 8
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 8
	subi	sp, sp, 144	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 144	! block 8
	sw	a0, 12(s3)	! block 8
	li	a0, 3	! block 8
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 8
	subi	sp, sp, 144	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 144	! block 8
	sw	a0, 16(s3)	! block 8
	li	a0, 5	! block 8
	mv	a1, zero	! block 8
	subi	sp, sp, 144	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 144	! block 8
	mv	s7, a0	! block 8
	li	a0, 5	! block 8
	mv	a1, zero	! block 8
	subi	sp, sp, 144	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 144	! block 8
	mv	s10, a0	! block 8
	li	a0, 3	! block 8
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 8
	subi	sp, sp, 144	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 144	! block 8
	mv	a1, a0	! block 8
	li	a0, 5	! block 8
	subi	sp, sp, 144	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 144	! block 8
	mv	s2, a0	! block 8
	li	a0, 3	! block 8
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 8
	subi	sp, sp, 144	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 144	! block 8
	sw	a0, 4(s2)	! block 8
	li	a0, 3	! block 8
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 8
	subi	sp, sp, 144	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 144	! block 8
	sw	a0, 8(s2)	! block 8
	li	a0, 3	! block 8
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 8
	subi	sp, sp, 144	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 144	! block 8
	sw	a0, 12(s2)	! block 8
	li	a0, 3	! block 8
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 8
	subi	sp, sp, 144	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 144	! block 8
	sw	a0, 16(s2)	! block 8
	li	a0, 3	! block 8
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 8
	subi	sp, sp, 144	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 144	! block 8
	mv	a1, a0	! block 8
	li	a0, 5	! block 8
	subi	sp, sp, 144	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 144	! block 8
	mv	s1, a0	! block 8
	li	a0, 3	! block 8
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 8
	subi	sp, sp, 144	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 144	! block 8
	sw	a0, 4(s1)	! block 8
	li	a0, 3	! block 8
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 8
	subi	sp, sp, 144	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 144	! block 8
	sw	a0, 8(s1)	! block 8
	li	a0, 3	! block 8
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 8
	subi	sp, sp, 144	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 144	! block 8
	sw	a0, 12(s1)	! block 8
	li	a0, 3	! block 8
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 8
	subi	sp, sp, 144	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 144	! block 8
	sw	a0, 16(s1)	! block 8
	li	a0, 1	! block 8
	mv	a1, zero	! block 8
	subi	sp, sp, 144	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 144	! block 8
	mv	s9, a0	! block 8
	li	a0, 3	! block 8
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 8
	subi	sp, sp, 144	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 144	! block 8
	mv	a1, a0	! block 8
	li	a0, 5	! block 8
	subi	sp, sp, 144	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 144	! block 8
	mv	s0, a0	! block 8
	li	a0, 3	! block 8
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 8
	subi	sp, sp, 144	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 144	! block 8
	sw	a0, 4(s0)	! block 8
	li	a0, 3	! block 8
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 8
	subi	sp, sp, 144	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 144	! block 8
	sw	a0, 8(s0)	! block 8
	li	a0, 3	! block 8
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 8
	subi	sp, sp, 144	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 144	! block 8
	sw	a0, 12(s0)	! block 8
	li	a0, 3	! block 8
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 8
	subi	sp, sp, 144	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 144	! block 8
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
	beq zero, zero, 	loop.21065
	jal	zero, bge_cont.25481
bge_else.25480:
	sw	s4, -144(sp)	! block 9
bge_cont.25481:
	lw	t0, -112(sp)	! block 11
	lw	s0, 0(t0)	! block 11
	subi	sp, sp, 152	! block 11
	sw	ra, 0(sp)	! block 11
	jal	ra, create_pixel.2957	! block 11
	lw	ra, 0(sp)	! block 11
	addi	sp, sp, 152	! block 11
	mv	a1, a0	! block 11
	mv	a0, s0	! block 11
	subi	sp, sp, 152	! block 11
	sw	ra, 0(sp)	! block 11
	jal	ra, min_caml_create_array	! block 11
	lw	ra, 0(sp)	! block 11
	addi	sp, sp, 152	! block 11
	lw	t0, -112(sp)	! block 11
	lw	t0, 0(t0)	! block 11
	subi	t0, t0, 2	! block 11
	mv	s4, a0	! block 11
	mv	s5, t0	! block 11
loop.21155:
	blt	s5, zero, bge_else.25482
	li	a0, 3	! block 13
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 13
	subi	sp, sp, 152	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 152	! block 13
	mv	s8, a0	! block 13
	li	a0, 3	! block 13
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 13
	subi	sp, sp, 152	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 152	! block 13
	mv	a1, a0	! block 13
	li	a0, 5	! block 13
	subi	sp, sp, 152	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 152	! block 13
	mv	s3, a0	! block 13
	li	a0, 3	! block 13
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 13
	subi	sp, sp, 152	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 152	! block 13
	sw	a0, 4(s3)	! block 13
	li	a0, 3	! block 13
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 13
	subi	sp, sp, 152	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 152	! block 13
	sw	a0, 8(s3)	! block 13
	li	a0, 3	! block 13
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 13
	subi	sp, sp, 152	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 152	! block 13
	sw	a0, 12(s3)	! block 13
	li	a0, 3	! block 13
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 13
	subi	sp, sp, 152	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 152	! block 13
	sw	a0, 16(s3)	! block 13
	li	a0, 5	! block 13
	mv	a1, zero	! block 13
	subi	sp, sp, 152	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 152	! block 13
	mv	s7, a0	! block 13
	li	a0, 5	! block 13
	mv	a1, zero	! block 13
	subi	sp, sp, 152	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 152	! block 13
	mv	s10, a0	! block 13
	li	a0, 3	! block 13
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 13
	subi	sp, sp, 152	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 152	! block 13
	mv	a1, a0	! block 13
	li	a0, 5	! block 13
	subi	sp, sp, 152	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 152	! block 13
	mv	s2, a0	! block 13
	li	a0, 3	! block 13
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 13
	subi	sp, sp, 152	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 152	! block 13
	sw	a0, 4(s2)	! block 13
	li	a0, 3	! block 13
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 13
	subi	sp, sp, 152	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 152	! block 13
	sw	a0, 8(s2)	! block 13
	li	a0, 3	! block 13
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 13
	subi	sp, sp, 152	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 152	! block 13
	sw	a0, 12(s2)	! block 13
	li	a0, 3	! block 13
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 13
	subi	sp, sp, 152	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 152	! block 13
	sw	a0, 16(s2)	! block 13
	li	a0, 3	! block 13
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 13
	subi	sp, sp, 152	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 152	! block 13
	mv	a1, a0	! block 13
	li	a0, 5	! block 13
	subi	sp, sp, 152	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 152	! block 13
	mv	s1, a0	! block 13
	li	a0, 3	! block 13
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 13
	subi	sp, sp, 152	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 152	! block 13
	sw	a0, 4(s1)	! block 13
	li	a0, 3	! block 13
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 13
	subi	sp, sp, 152	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 152	! block 13
	sw	a0, 8(s1)	! block 13
	li	a0, 3	! block 13
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 13
	subi	sp, sp, 152	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 152	! block 13
	sw	a0, 12(s1)	! block 13
	li	a0, 3	! block 13
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 13
	subi	sp, sp, 152	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 152	! block 13
	sw	a0, 16(s1)	! block 13
	li	a0, 1	! block 13
	mv	a1, zero	! block 13
	subi	sp, sp, 152	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 152	! block 13
	mv	s9, a0	! block 13
	li	a0, 3	! block 13
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 13
	subi	sp, sp, 152	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 152	! block 13
	mv	a1, a0	! block 13
	li	a0, 5	! block 13
	subi	sp, sp, 152	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 152	! block 13
	mv	s0, a0	! block 13
	li	a0, 3	! block 13
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 13
	subi	sp, sp, 152	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 152	! block 13
	sw	a0, 4(s0)	! block 13
	li	a0, 3	! block 13
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 13
	subi	sp, sp, 152	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 152	! block 13
	sw	a0, 8(s0)	! block 13
	li	a0, 3	! block 13
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 13
	subi	sp, sp, 152	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 152	! block 13
	sw	a0, 12(s0)	! block 13
	li	a0, 3	! block 13
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 13
	subi	sp, sp, 152	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 152	! block 13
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
	beq zero, zero, 	loop.21155
	jal	zero, bge_cont.25483
bge_else.25482:
	mv	s8, s4	! block 14
bge_cont.25483:
	lw	a6, -84(sp)	! block 16
	subi	sp, sp, 152	! block 16
	sw	ra, 0(sp)	! block 16
	lw	tmp, 0(a6)	! block 16
	jalr	ra, tmp, 0	! block 16
	lw	ra, 0(sp)	! block 16
	addi	sp, sp, 152	! block 16
	read_int	t0	! block 16
	read_float	f0	! block 16
	la	tmp, l.18238
	flw	f1, 0(tmp)	! block 16
	fmul	f0, f0, f1	! block 16
	fsw	f0, -148(sp)	! block 16
	flw	f8, -148(sp)	! block 16
loop.21241:
	la	tmp, l.18240
	flw	f0, 0(tmp)	! block 17
	fless	t0, f0, f8	! block 17
	bne	t0, zero, beq_else.25484
	la	tmp, l.18242
	flw	f0, 0(tmp)	! block 18
	fadd	f8, f0, f8	! block 18
	beq zero, zero, 	loop.21241
	jal	zero, beq_cont.25485
beq_else.25484:
	la	tmp, l.18242
	flw	f0, 0(tmp)	! block 19
	fless	t0, f0, f8	! block 19
	bne	t0, zero, beq_else.25486
	jal	zero, beq_cont.25487
beq_else.25486:
	fsub	f8, f8, f0	! block 21
	beq zero, zero, 	loop.21241
beq_cont.25487:
beq_cont.25485:
	lw	a6, -56(sp)	! block 24
	subi	sp, sp, 152	! block 24
	sw	ra, 0(sp)	! block 24
	lw	tmp, 0(a6)	! block 24
	jalr	ra, tmp, 0	! block 24
	lw	ra, 0(sp)	! block 24
	addi	sp, sp, 152	! block 24
	fneg	f0, f8	! block 24
	lw	t0, -108(sp)	! block 24
	fsw	f0, 4(t0)	! block 24
	read_float	f0	! block 24
	la	tmp, l.18238
	flw	f1, 0(tmp)	! block 24
	fmul	f0, f0, f1	! block 24
	fsw	f0, -152(sp)	! block 24
	flw	f8, -148(sp)	! block 24
loop.21248:
	la	tmp, l.18240
	flw	f0, 0(tmp)	! block 25
	fless	t0, f0, f8	! block 25
	bne	t0, zero, beq_else.25488
	la	tmp, l.18242
	flw	f0, 0(tmp)	! block 26
	fadd	f8, f0, f8	! block 26
	beq zero, zero, 	loop.21248
	jal	zero, beq_cont.25489
beq_else.25488:
	la	tmp, l.18242
	flw	f0, 0(tmp)	! block 27
	fless	t0, f0, f8	! block 27
	bne	t0, zero, beq_else.25490
	jal	zero, beq_cont.25491
beq_else.25490:
	fsub	f8, f8, f0	! block 29
	beq zero, zero, 	loop.21248
beq_cont.25491:
beq_cont.25489:
	lw	a6, -124(sp)	! block 32
	subi	sp, sp, 160	! block 32
	sw	ra, 0(sp)	! block 32
	lw	tmp, 0(a6)	! block 32
	jalr	ra, tmp, 0	! block 32
	lw	ra, 0(sp)	! block 32
	addi	sp, sp, 160	! block 32
	fsw	f8, -156(sp)	! block 32
	flw	f8, -152(sp)	! block 32
loop.21254:
	la	tmp, l.18240
	flw	f0, 0(tmp)	! block 33
	fless	t0, f0, f8	! block 33
	bne	t0, zero, beq_else.25492
	la	tmp, l.18242
	flw	f0, 0(tmp)	! block 34
	fadd	f8, f0, f8	! block 34
	beq zero, zero, 	loop.21254
	jal	zero, beq_cont.25493
beq_else.25492:
	la	tmp, l.18242
	flw	f0, 0(tmp)	! block 35
	fless	t0, f0, f8	! block 35
	bne	t0, zero, beq_else.25494
	jal	zero, beq_cont.25495
beq_else.25494:
	fsub	f8, f8, f0	! block 37
	beq zero, zero, 	loop.21254
beq_cont.25495:
beq_cont.25493:
	lw	a6, -56(sp)	! block 40
	subi	sp, sp, 160	! block 40
	sw	ra, 0(sp)	! block 40
	lw	tmp, 0(a6)	! block 40
	jalr	ra, tmp, 0	! block 40
	lw	ra, 0(sp)	! block 40
	addi	sp, sp, 160	! block 40
	flw	f0, -156(sp)	! block 40
	fmul	f0, f0, f8	! block 40
	lw	t0, -108(sp)	! block 40
	fsw	f0, 0(t0)	! block 40
	flw	f8, -152(sp)	! block 40
loop.21261:
	la	tmp, l.18240
	flw	f0, 0(tmp)	! block 41
	fless	t0, f0, f8	! block 41
	bne	t0, zero, beq_else.25496
	la	tmp, l.18242
	flw	f0, 0(tmp)	! block 42
	fadd	f8, f0, f8	! block 42
	beq zero, zero, 	loop.21261
	jal	zero, beq_cont.25497
beq_else.25496:
	la	tmp, l.18242
	flw	f0, 0(tmp)	! block 43
	fless	t0, f0, f8	! block 43
	bne	t0, zero, beq_else.25498
	jal	zero, beq_cont.25499
beq_else.25498:
	fsub	f8, f8, f0	! block 45
	beq zero, zero, 	loop.21261
beq_cont.25499:
beq_cont.25497:
	lw	a6, -124(sp)	! block 48
	subi	sp, sp, 160	! block 48
	sw	ra, 0(sp)	! block 48
	lw	tmp, 0(a6)	! block 48
	jalr	ra, tmp, 0	! block 48
	lw	ra, 0(sp)	! block 48
	addi	sp, sp, 160	! block 48
	flw	f0, -156(sp)	! block 48
	fmul	f0, f0, f8	! block 48
	lw	t0, -108(sp)	! block 48
	fsw	f0, 8(t0)	! block 48
	read_float	f0	! block 48
	lw	t0, -132(sp)	! block 48
	fsw	f0, 0(t0)	! block 48
	li	s0, 0	! block 48
loop.21269:
	li	t0, 60	! block 49
	blt	s0, t0, bge_else.25500
	jal	zero, bge_cont.25501
bge_else.25500:
	lw	a6, -88(sp)	! block 51
	mv	a0, s0	! block 51
	subi	sp, sp, 160	! block 51
	sw	ra, 0(sp)	! block 51
	lw	tmp, 0(a6)	! block 51
	jalr	ra, tmp, 0	! block 51
	lw	ra, 0(sp)	! block 51
	addi	sp, sp, 160	! block 51
	bne	a0, zero, beq_else.25502
	sw	s0, 0(s6)	! block 52
	jal	zero, beq_cont.25503
beq_else.25502:
	addi	s0, s0, 1	! block 53
	beq zero, zero, 	loop.21269
beq_cont.25503:
bge_cont.25501:
	li	s0, 0	! block 56
loop.21273:
	read_int	s1	! block 57
	li	a1, -1	! block 57
	bne	s1, a1, beq_else.25504
	li	a0, 1	! block 58
	subi	sp, sp, 160	! block 58
	sw	ra, 0(sp)	! block 58
	jal	ra, min_caml_create_array	! block 58
	lw	ra, 0(sp)	! block 58
	addi	sp, sp, 160	! block 58
	jal	zero, beq_cont.25505
beq_else.25504:
	li	a0, 1	! block 59
	subi	sp, sp, 160	! block 59
	sw	ra, 0(sp)	! block 59
	jal	ra, read_net_item.2670	! block 59
	lw	ra, 0(sp)	! block 59
	addi	sp, sp, 160	! block 59
	sw	s1, 0(a0)	! block 59
beq_cont.25505:
	lw	t0, 0(a0)	! block 60
	li	t1, -1	! block 60
	bne	t0, t1, beq_else.25506
	jal	zero, beq_cont.25507
beq_else.25506:
	slli	t1, s0, 2	! block 62
	lw	t0, -136(sp)	! block 62
	add	t0, t0, t1	! block 62
	sw	a0, 0(t0)	! block 62
	addi	s0, s0, 1	! block 62
	beq zero, zero, 	loop.21273
beq_cont.25507:
	read_int	s0	! block 64
	li	a1, -1	! block 64
	bne	s0, a1, beq_else.25508
	li	a0, 1	! block 65
	subi	sp, sp, 160	! block 65
	sw	ra, 0(sp)	! block 65
	jal	ra, min_caml_create_array	! block 65
	lw	ra, 0(sp)	! block 65
	addi	sp, sp, 160	! block 65
	mv	s1, a0	! block 65
	jal	zero, beq_cont.25509
beq_else.25508:
	li	a0, 1	! block 66
	subi	sp, sp, 160	! block 66
	sw	ra, 0(sp)	! block 66
	jal	ra, read_net_item.2670	! block 66
	lw	ra, 0(sp)	! block 66
	addi	sp, sp, 160	! block 66
	mv	s1, a0	! block 66
	sw	s0, 0(s1)	! block 66
beq_cont.25509:
	li	a0, 0	! block 67
	lw	t0, 0(s1)	! block 67
	li	t1, -1	! block 67
	bne	t0, t1, beq_else.25510
	li	a0, 1	! block 68
	mv	a1, s1	! block 68
	subi	sp, sp, 160	! block 68
	sw	ra, 0(sp)	! block 68
	jal	ra, min_caml_create_array	! block 68
	lw	ra, 0(sp)	! block 68
	addi	sp, sp, 160	! block 68
	jal	zero, beq_cont.25511
beq_else.25510:
	subi	sp, sp, 160	! block 69
	sw	ra, 0(sp)	! block 69
	jal	ra, read_net_item.2670	! block 69
	lw	ra, 0(sp)	! block 69
	addi	sp, sp, 160	! block 69
	mv	s0, a0	! block 69
	lw	t0, 0(s0)	! block 69
	li	t1, -1	! block 69
	bne	t0, t1, beq_else.25512
	li	a0, 2	! block 70
	mv	a1, s0	! block 70
	subi	sp, sp, 160	! block 70
	sw	ra, 0(sp)	! block 70
	jal	ra, min_caml_create_array	! block 70
	lw	ra, 0(sp)	! block 70
	addi	sp, sp, 160	! block 70
	jal	zero, beq_cont.25513
beq_else.25512:
	li	a0, 2	! block 71
	subi	sp, sp, 160	! block 71
	sw	ra, 0(sp)	! block 71
	jal	ra, read_or_network.2672	! block 71
	lw	ra, 0(sp)	! block 71
	addi	sp, sp, 160	! block 71
	sw	s0, 4(a0)	! block 71
beq_cont.25513:
	sw	s1, 0(a0)	! block 72
beq_cont.25511:
	lw	t0, -96(sp)	! block 73
	sw	a0, 0(t0)	! block 73
	li	t0, 80	! block 73
	print_char	t0	! block 73
	lw	t0, -48(sp)	! block 73
	addi	t0, t0, 48	! block 73
	print_char	t0	! block 73
	li	t0, 10	! block 73
	print_char	t0	! block 73
	lw	t0, -112(sp)	! block 73
	lw	t1, 0(t0)	! block 73
	li	t2, 0	! block 73
	li	t0, 0	! block 73
loop.21297:
	li	t3, 100	! block 74
	blt	t1, t3, bge_else.25514
	addi	t2, t2, 1	! block 75
	subi	t1, t1, 100	! block 75
	li	t0, 1	! block 75
	beq zero, zero, 	loop.21297
	jal	zero, bge_cont.25515
bge_else.25514:
	blt	zero, t2, bge_else.25516
	jal	zero, bge_cont.25517
bge_else.25516:
	addi	t2, t2, 48	! block 78
	print_char	t2	! block 78
bge_cont.25517:
	li	t2, 0	! block 79
loop.21298:
	li	t3, 10	! block 80
	blt	t1, t3, bge_else.25518
	addi	t2, t2, 1	! block 81
	subi	t1, t1, 10	! block 81
	beq zero, zero, 	loop.21298
	jal	zero, bge_cont.25519
bge_else.25518:
	bne	t0, zero, beq_else.25520
	blt	zero, t2, bge_else.25522
	jal	zero, bge_cont.25523
bge_else.25522:
	addi	t0, t2, 48	! block 86
	print_char	t0	! block 86
bge_cont.25523:
	jal	zero, beq_cont.25521
beq_else.25520:
	addi	t0, t2, 48	! block 84
	print_char	t0	! block 84
beq_cont.25521:
	addi	t0, t1, 48	! block 88
	print_char	t0	! block 88
bge_cont.25519:
bge_cont.25515:
	li	t0, 32	! block 92
	print_char	t0	! block 92
	lw	t0, -112(sp)	! block 92
	lw	t1, 4(t0)	! block 92
	li	t2, 0	! block 92
	li	t0, 0	! block 92
loop.21306:
	li	t3, 100	! block 93
	blt	t1, t3, bge_else.25524
	addi	t2, t2, 1	! block 94
	subi	t1, t1, 100	! block 94
	li	t0, 1	! block 94
	beq zero, zero, 	loop.21306
	jal	zero, bge_cont.25525
bge_else.25524:
	blt	zero, t2, bge_else.25526
	jal	zero, bge_cont.25527
bge_else.25526:
	addi	t2, t2, 48	! block 97
	print_char	t2	! block 97
bge_cont.25527:
	li	t2, 0	! block 98
loop.21307:
	li	t3, 10	! block 99
	blt	t1, t3, bge_else.25528
	addi	t2, t2, 1	! block 100
	subi	t1, t1, 10	! block 100
	beq zero, zero, 	loop.21307
	jal	zero, bge_cont.25529
bge_else.25528:
	bne	t0, zero, beq_else.25530
	blt	zero, t2, bge_else.25532
	jal	zero, bge_cont.25533
bge_else.25532:
	addi	t0, t2, 48	! block 105
	print_char	t0	! block 105
bge_cont.25533:
	jal	zero, beq_cont.25531
beq_else.25530:
	addi	t0, t2, 48	! block 103
	print_char	t0	! block 103
beq_cont.25531:
	addi	t0, t1, 48	! block 107
	print_char	t0	! block 107
bge_cont.25529:
bge_cont.25525:
	li	t0, 32	! block 111
	print_char	t0	! block 111
	li	t2, 0	! block 111
	li	t1, 255	! block 111
	li	t0, 0	! block 111
loop.21314:
	li	t3, 100	! block 112
	blt	t1, t3, bge_else.25534
	addi	t2, t2, 1	! block 113
	subi	t1, t1, 100	! block 113
	li	t0, 1	! block 113
	beq zero, zero, 	loop.21314
	jal	zero, bge_cont.25535
bge_else.25534:
	blt	zero, t2, bge_else.25536
	jal	zero, bge_cont.25537
bge_else.25536:
	addi	t2, t2, 48	! block 116
	print_char	t2	! block 116
bge_cont.25537:
	li	t2, 0	! block 117
loop.21315:
	li	t3, 10	! block 118
	blt	t1, t3, bge_else.25538
	addi	t2, t2, 1	! block 119
	subi	t1, t1, 10	! block 119
	beq zero, zero, 	loop.21315
	jal	zero, bge_cont.25539
bge_else.25538:
	bne	t0, zero, beq_else.25540
	blt	zero, t2, bge_else.25542
	jal	zero, bge_cont.25543
bge_else.25542:
	addi	t0, t2, 48	! block 124
	print_char	t0	! block 124
bge_cont.25543:
	jal	zero, beq_cont.25541
beq_else.25540:
	addi	t0, t2, 48	! block 122
	print_char	t0	! block 122
beq_cont.25541:
	addi	t0, t1, 48	! block 126
	print_char	t0	! block 126
bge_cont.25539:
bge_cont.25535:
	li	t0, 10	! block 130
	print_char	t0	! block 130
	li	s1, 4	! block 130
loop.21322:
	blt	s1, zero, bge_else.25544
	li	s0, 120	! block 132
	li	a0, 3	! block 132
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 132
	subi	sp, sp, 160	! block 132
	sw	ra, 0(sp)	! block 132
	jal	ra, min_caml_create_float_array	! block 132
	lw	ra, 0(sp)	! block 132
	addi	sp, sp, 160	! block 132
	mv	s2, a0	! block 132
	lw	a0, 0(s6)	! block 132
	mv	a1, s2	! block 132
	subi	sp, sp, 160	! block 132
	sw	ra, 0(sp)	! block 132
	jal	ra, min_caml_create_array	! block 132
	lw	ra, 0(sp)	! block 132
	addi	sp, sp, 160	! block 132
	mv	a1, hp	! block 132
	addi	hp, hp, 8	! block 132
	sw	a0, 4(a1)	! block 132
	sw	s2, 0(a1)	! block 132
	mv	a0, s0	! block 132
	subi	sp, sp, 160	! block 132
	sw	ra, 0(sp)	! block 132
	jal	ra, min_caml_create_array	! block 132
	lw	ra, 0(sp)	! block 132
	addi	sp, sp, 160	! block 132
	slli	t1, s1, 2	! block 132
	lw	t0, -120(sp)	! block 132
	add	t0, t0, t1	! block 132
	sw	a0, 0(t0)	! block 132
	slli	t1, s1, 2	! block 132
	lw	t0, -120(sp)	! block 132
	add	t0, t0, t1	! block 132
	lw	s3, 0(t0)	! block 132
	li	s2, 118	! block 132
loop.21335:
	blt	s2, zero, bge_else.25546
	li	a0, 3	! block 135
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 135
	subi	sp, sp, 160	! block 135
	sw	ra, 0(sp)	! block 135
	jal	ra, min_caml_create_float_array	! block 135
	lw	ra, 0(sp)	! block 135
	addi	sp, sp, 160	! block 135
	mv	s0, a0	! block 135
	lw	a0, 0(s6)	! block 135
	mv	a1, s0	! block 135
	subi	sp, sp, 160	! block 135
	sw	ra, 0(sp)	! block 135
	jal	ra, min_caml_create_array	! block 135
	lw	ra, 0(sp)	! block 135
	addi	sp, sp, 160	! block 135
	mv	t0, hp	! block 135
	addi	hp, hp, 8	! block 135
	sw	a0, 4(t0)	! block 135
	sw	s0, 0(t0)	! block 135
	slli	t1, s2, 2	! block 135
	add	t1, s3, t1	! block 135
	sw	t0, 0(t1)	! block 135
	subi	s2, s2, 1	! block 135
	beq zero, zero, 	loop.21335
	jal	zero, bge_cont.25547
bge_else.25546:
bge_cont.25547:
	subi	s1, s1, 1	! block 138
	beq zero, zero, 	loop.21322
	jal	zero, bge_cont.25545
bge_else.25544:
bge_cont.25545:
	li	a0, 9	! block 140
	lw	a6, -128(sp)	! block 140
	mv	a1, zero	! block 140
	mv	a2, zero	! block 140
	subi	sp, sp, 160	! block 140
	sw	ra, 0(sp)	! block 140
	lw	tmp, 0(a6)	! block 140
	jalr	ra, tmp, 0	! block 140
	lw	ra, 0(sp)	! block 140
	addi	sp, sp, 160	! block 140
	li	s1, 4	! block 140
loop.21351:
	blt	s1, zero, bge_else.25548
	slli	t1, s1, 2	! block 142
	lw	t0, -120(sp)	! block 142
	add	t0, t0, t1	! block 142
	lw	t0, 0(t0)	! block 142
	mv	s5, t0	! block 142
	li	s2, 119	! block 142
loop.21353:
	blt	s2, zero, bge_else.25550
	slli	t0, s2, 2	! block 145
	add	t0, s5, t0	! block 145
	lw	t0, 0(t0)	! block 145
	lw	t1, 0(s6)	! block 145
	li	s7, 1	! block 145
	subi	t1, t1, 1	! block 145
	mv	s0, t0	! block 145
	mv	s3, t1	! block 145
loop.21356:
	blt	s3, zero, bge_else.25552
	slli	t1, s3, 2	! block 148
	lw	t0, -100(sp)	! block 148
	add	t0, t0, t1	! block 148
	lw	a1, 0(t0)	! block 148
	lw	s4, 4(s0)	! block 148
	lw	a0, 0(s0)	! block 148
	lw	t1, 4(a1)	! block 148
	bne	t1, s7, beq_else.25554
	subi	sp, sp, 160	! block 150
	sw	ra, 0(sp)	! block 150
	jal	ra, setup_rect_table.2762	! block 150
	lw	ra, 0(sp)	! block 150
	addi	sp, sp, 160	! block 150
	slli	t0, s3, 2	! block 150
	add	t0, s4, t0	! block 150
	sw	a0, 0(t0)	! block 150
	jal	zero, beq_cont.25555
beq_else.25554:
	li	t0, 2	! block 151
	bne	t1, t0, beq_else.25556
	subi	sp, sp, 160	! block 152
	sw	ra, 0(sp)	! block 152
	jal	ra, setup_surface_table.2765	! block 152
	lw	ra, 0(sp)	! block 152
	addi	sp, sp, 160	! block 152
	slli	t0, s3, 2	! block 152
	add	t0, s4, t0	! block 152
	sw	a0, 0(t0)	! block 152
	jal	zero, beq_cont.25557
beq_else.25556:
	subi	sp, sp, 160	! block 153
	sw	ra, 0(sp)	! block 153
	jal	ra, setup_second_table.2768	! block 153
	lw	ra, 0(sp)	! block 153
	addi	sp, sp, 160	! block 153
	slli	t0, s3, 2	! block 153
	add	t0, s4, t0	! block 153
	sw	a0, 0(t0)	! block 153
beq_cont.25557:
beq_cont.25555:
	subi	t0, s3, 1	! block 155
	mv	t1, s0	! block 155
	mv	s0, t1	! block 155
	mv	s3, t0	! block 155
	beq zero, zero, 	loop.21356
	jal	zero, bge_cont.25553
bge_else.25552:
bge_cont.25553:
	subi	t0, s2, 1	! block 157
	mv	t1, s5	! block 157
	mv	s5, t1	! block 157
	mv	s2, t0	! block 157
	beq zero, zero, 	loop.21353
	jal	zero, bge_cont.25551
bge_else.25550:
bge_cont.25551:
	subi	t0, s1, 1	! block 159
	mv	s1, t0	! block 159
	beq zero, zero, 	loop.21351
	jal	zero, bge_cont.25549
bge_else.25548:
bge_cont.25549:
	lw	t0, -108(sp)	! block 161
	flw	f0, 0(t0)	! block 161
	lw	t0, -52(sp)	! block 161
	fsw	f0, 0(t0)	! block 161
	lw	t0, -108(sp)	! block 161
	flw	f0, 4(t0)	! block 161
	lw	t0, -52(sp)	! block 161
	fsw	f0, 4(t0)	! block 161
	lw	t0, -108(sp)	! block 161
	flw	f0, 8(t0)	! block 161
	lw	t0, -52(sp)	! block 161
	fsw	f0, 8(t0)	! block 161
	lw	t0, 0(s6)	! block 161
	li	s0, 1	! block 161
	subi	s1, t0, 1	! block 161
	lw	s3, -104(sp)	! block 161
loop.21379:
	blt	s1, zero, bge_else.25558
	slli	t1, s1, 2	! block 163
	lw	t0, -100(sp)	! block 163
	add	t0, t0, t1	! block 163
	lw	a1, 0(t0)	! block 163
	lw	s2, 4(s3)	! block 163
	lw	a0, 0(s3)	! block 163
	lw	t1, 4(a1)	! block 163
	bne	t1, s0, beq_else.25560
	subi	sp, sp, 160	! block 165
	sw	ra, 0(sp)	! block 165
	jal	ra, setup_rect_table.2762	! block 165
	lw	ra, 0(sp)	! block 165
	addi	sp, sp, 160	! block 165
	slli	t0, s1, 2	! block 165
	add	t0, s2, t0	! block 165
	sw	a0, 0(t0)	! block 165
	jal	zero, beq_cont.25561
beq_else.25560:
	li	t0, 2	! block 166
	bne	t1, t0, beq_else.25562
	subi	sp, sp, 160	! block 167
	sw	ra, 0(sp)	! block 167
	jal	ra, setup_surface_table.2765	! block 167
	lw	ra, 0(sp)	! block 167
	addi	sp, sp, 160	! block 167
	slli	t0, s1, 2	! block 167
	add	t0, s2, t0	! block 167
	sw	a0, 0(t0)	! block 167
	jal	zero, beq_cont.25563
beq_else.25562:
	subi	sp, sp, 160	! block 168
	sw	ra, 0(sp)	! block 168
	jal	ra, setup_second_table.2768	! block 168
	lw	ra, 0(sp)	! block 168
	addi	sp, sp, 160	! block 168
	slli	t0, s1, 2	! block 168
	add	t0, s2, t0	! block 168
	sw	a0, 0(t0)	! block 168
beq_cont.25563:
beq_cont.25561:
	subi	s1, s1, 1	! block 170
	beq zero, zero, 	loop.21379
	jal	zero, bge_cont.25559
bge_else.25558:
bge_cont.25559:
	lw	t0, 0(s6)	! block 172
	subi	a0, t0, 1	! block 172
	blt	a0, zero, bge_else.25564
	slli	t1, a0, 2	! block 173
	lw	t0, -100(sp)	! block 173
	add	t0, t0, t1	! block 173
	lw	a1, 0(t0)	! block 173
	lw	t1, 8(a1)	! block 173
	li	t0, 2	! block 173
	bne	t1, t0, beq_else.25566
	lw	t0, 28(a1)	! block 175
	flw	f0, 0(t0)	! block 175
	la	tmp, l.18137
	flw	f1, 0(tmp)	! block 175
	fless	t0, f0, f1	! block 175
	bne	t0, zero, beq_else.25568
	jal	zero, beq_cont.25569
beq_else.25568:
	lw	t1, 4(a1)	! block 178
	li	t0, 1	! block 178
	bne	t1, t0, beq_else.25570
	lw	a6, -64(sp)	! block 179
	subi	sp, sp, 160	! block 179
	sw	ra, 0(sp)	! block 179
	lw	tmp, 0(a6)	! block 179
	jalr	ra, tmp, 0	! block 179
	lw	ra, 0(sp)	! block 179
	addi	sp, sp, 160	! block 179
	jal	zero, beq_cont.25571
beq_else.25570:
	li	t0, 2	! block 180
	bne	t1, t0, beq_else.25572
	lw	a6, -60(sp)	! block 181
	subi	sp, sp, 160	! block 181
	sw	ra, 0(sp)	! block 181
	lw	tmp, 0(a6)	! block 181
	jalr	ra, tmp, 0	! block 181
	lw	ra, 0(sp)	! block 181
	addi	sp, sp, 160	! block 181
	jal	zero, beq_cont.25573
beq_else.25572:
beq_cont.25573:
beq_cont.25571:
beq_cont.25569:
	jal	zero, beq_cont.25567
beq_else.25566:
beq_cont.25567:
	jal	zero, bge_cont.25565
bge_else.25564:
bge_cont.25565:
	lw	t0, -80(sp)	! block 187
	flw	f0, 0(t0)	! block 187
	lw	t0, -116(sp)	! block 187
	lw	t0, 4(t0)	! block 187
	sub	t0, zero, t0	! block 187
	itof	f1, t0	! block 187
	fmul	f2, f0, f1	! block 187
	lw	t0, -72(sp)	! block 187
	flw	f0, 0(t0)	! block 187
	fmul	f0, f0, f2	! block 187
	lw	t0, -68(sp)	! block 187
	flw	f1, 0(t0)	! block 187
	fadd	f8, f0, f1	! block 187
	lw	t0, -72(sp)	! block 187
	flw	f0, 4(t0)	! block 187
	fmul	f0, f0, f2	! block 187
	lw	t0, -68(sp)	! block 187
	flw	f1, 4(t0)	! block 187
	fadd	f9, f0, f1	! block 187
	lw	t0, -72(sp)	! block 187
	flw	f0, 8(t0)	! block 187
	fmul	f0, f0, f2	! block 187
	lw	t0, -68(sp)	! block 187
	flw	f1, 8(t0)	! block 187
	fadd	f10, f0, f1	! block 187
	lw	t0, -112(sp)	! block 187
	lw	t0, 0(t0)	! block 187
	subi	a1, t0, 1	! block 187
	lw	a6, -92(sp)	! block 187
	lw	a0, -144(sp)	! block 187
	mv	a2, zero	! block 187
	subi	sp, sp, 160	! block 187
	sw	ra, 0(sp)	! block 187
	lw	tmp, 0(a6)	! block 187
	jalr	ra, tmp, 0	! block 187
	lw	ra, 0(sp)	! block 187
	addi	sp, sp, 160	! block 187
	li	s4, 0	! block 187
	lw	s3, -140(sp)	! block 187
	lw	s2, -144(sp)	! block 187
	mv	s0, s8	! block 187
	li	s5, 2	! block 187
	lw	s1, -48(sp)	! block 187
loop.21414:
	lw	t0, -112(sp)	! block 188
	lw	t0, 4(t0)	! block 188
	blt	s4, t0, bge_else.25574
	lw	s0, -4(sp)	! block 189
	lw	s1, -8(sp)	! block 189
	lw	s2, -12(sp)	! block 189
	lw	s3, -16(sp)	! block 189
	lw	s4, -20(sp)	! block 189
	lw	s5, -24(sp)	! block 189
	lw	s6, -28(sp)	! block 189
	lw	s7, -32(sp)	! block 189
	lw	s8, -36(sp)	! block 189
	lw	s9, -40(sp)	! block 189
	lw	s10, -44(sp)	! block 189
	ret
bge_else.25574:
	subi	t0, t0, 1	! block 190
	blt	s4, t0, bge_else.25575
	jal	zero, bge_cont.25576
bge_else.25575:
	addi	t1, s4, 1	! block 192
	lw	t0, -80(sp)	! block 192
	flw	f0, 0(t0)	! block 192
	lw	t0, -116(sp)	! block 192
	lw	t0, 4(t0)	! block 192
	sub	t0, t1, t0	! block 192
	itof	f1, t0	! block 192
	fmul	f2, f0, f1	! block 192
	lw	t0, -72(sp)	! block 192
	flw	f0, 0(t0)	! block 192
	fmul	f0, f0, f2	! block 192
	lw	t0, -68(sp)	! block 192
	flw	f1, 0(t0)	! block 192
	fadd	f8, f0, f1	! block 192
	lw	t0, -72(sp)	! block 192
	flw	f0, 4(t0)	! block 192
	fmul	f0, f0, f2	! block 192
	lw	t0, -68(sp)	! block 192
	flw	f1, 4(t0)	! block 192
	fadd	f9, f0, f1	! block 192
	lw	t0, -72(sp)	! block 192
	flw	f0, 8(t0)	! block 192
	fmul	f0, f0, f2	! block 192
	lw	t0, -68(sp)	! block 192
	flw	f1, 8(t0)	! block 192
	fadd	f10, f0, f1	! block 192
	lw	t0, -112(sp)	! block 192
	lw	t0, 0(t0)	! block 192
	subi	a1, t0, 1	! block 192
	lw	a6, -92(sp)	! block 192
	mv	a0, s0	! block 192
	mv	a2, s5	! block 192
	subi	sp, sp, 160	! block 192
	sw	ra, 0(sp)	! block 192
	lw	tmp, 0(a6)	! block 192
	jalr	ra, tmp, 0	! block 192
	lw	ra, 0(sp)	! block 192
	addi	sp, sp, 160	! block 192
bge_cont.25576:
	lw	a6, -76(sp)	! block 193
	mv	a0, zero	! block 193
	mv	a1, s4	! block 193
	mv	a2, s3	! block 193
	mv	a3, s2	! block 193
	mv	a4, s0	! block 193
	mv	a5, s1	! block 193
	subi	sp, sp, 160	! block 193
	sw	ra, 0(sp)	! block 193
	lw	tmp, 0(a6)	! block 193
	jalr	ra, tmp, 0	! block 193
	lw	ra, 0(sp)	! block 193
	addi	sp, sp, 160	! block 193
	addi	s4, s4, 1	! block 193
	addi	s5, s5, 2	! block 193
	li	t0, 5	! block 193
	blt	s5, t0, bge_else.25577
	subi	s5, s5, 5	! block 194
	jal	zero, bge_cont.25578
bge_else.25577:
bge_cont.25578:
	mv	t0, s3	! block 196
	mv	s3, s2	! block 196
	mv	s2, s0	! block 196
	mv	s0, t0	! block 196
	beq zero, zero, 	loop.21414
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
	mv	s3, a0	! block 1
	la	tmp, l.18240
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
	mv	s4, a0	! block 1
	li	a0, 3	! block 1
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	sw	a0, -4(sp)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	sw	a0, -8(sp)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	mv	s2, a0	! block 1
	li	a0, 1	! block 1
	la	tmp, l.19462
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
	mv	s0, a0	! block 1
	li	s1, 1	! block 1
	lw	a1, 0(s0)	! block 1
	mv	a0, s1	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	mv	a1, a0	! block 1
	mv	a0, s1	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	sw	a0, -16(sp)	! block 1
	li	a0, 1	! block 1
	la	tmp, l.18240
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
	sw	a0, -20(sp)	! block 1
	li	a0, 1	! block 1
	la	tmp, l.19574
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	mv	s6, a0	! block 1
	li	a0, 3	! block 1
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	mv	s1, a0	! block 1
	li	a0, 1	! block 1
	mv	a1, zero	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	sw	a0, -24(sp)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	sw	a0, -28(sp)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	sw	a0, -32(sp)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	mv	s10, a0	! block 1
	li	a0, 3	! block 1
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	sw	a0, -36(sp)	! block 1
	li	a0, 2	! block 1
	mv	a1, zero	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	sw	a0, -40(sp)	! block 1
	li	a0, 2	! block 1
	mv	a1, zero	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	sw	a0, -44(sp)	! block 1
	li	a0, 1	! block 1
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	sw	a0, -48(sp)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 56	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 56	! block 1
	sw	a0, -52(sp)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 56	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 56	! block 1
	sw	a0, -56(sp)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 64	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 64	! block 1
	sw	a0, -60(sp)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 64	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 64	! block 1
	sw	a0, -64(sp)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 72	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 72	! block 1
	sw	a0, -68(sp)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 72	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 72	! block 1
	sw	a0, -72(sp)	! block 1
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 1
	mv	a0, zero	! block 1
	subi	sp, sp, 80	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 80	! block 1
	mv	s7, a0	! block 1
	mv	a0, zero	! block 1
	mv	a1, s7	! block 1
	subi	sp, sp, 80	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 80	! block 1
	mv	a1, hp	! block 1
	addi	hp, hp, 8	! block 1
	sw	a0, 4(a1)	! block 1
	sw	s7, 0(a1)	! block 1
	mv	a0, zero	! block 1
	subi	sp, sp, 80	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 80	! block 1
	mv	a1, a0	! block 1
	li	a0, 5	! block 1
	subi	sp, sp, 80	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 80	! block 1
	sw	a0, -76(sp)	! block 1
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 1
	mv	a0, zero	! block 1
	subi	sp, sp, 80	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 80	! block 1
	mv	s7, a0	! block 1
	li	a0, 3	! block 1
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 80	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 80	! block 1
	mv	s9, a0	! block 1
	li	a0, 60	! block 1
	mv	a1, s7	! block 1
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
	sw	s9, 0(t0)	! block 1
	sw	t0, -84(sp)	! block 1
	la	tmp, l.18240
	flw	f8, 0(tmp)	! block 1
	mv	a0, zero	! block 1
	subi	sp, sp, 88	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 88	! block 1
	mv	s7, a0	! block 1
	mv	a0, zero	! block 1
	mv	a1, s7	! block 1
	subi	sp, sp, 88	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 88	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 8	! block 1
	sw	a0, 4(t0)	! block 1
	sw	s7, 0(t0)	! block 1
	li	a0, 180	! block 1
	la	tmp, l.18240
	flw	f0, 0(tmp)	! block 1
	mv	a1, hp	! block 1
	addi	hp, hp, 16	! block 1
	fsw	f0, 8(a1)	! block 1
	sw	t0, 4(a1)	! block 1
	sw	zero, 0(a1)	! block 1
	subi	sp, sp, 88	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 88	! block 1
	sw	a0, -88(sp)	! block 1
	li	a0, 1	! block 1
	mv	a1, zero	! block 1
	subi	sp, sp, 96	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 96	! block 1
	sw	a0, -92(sp)	! block 1
	la	tmp, l.21549
	flw	f0, 0(tmp)	! block 1
	mv	t6, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t0, sin_reduce_to_pi.2520
	sw	t0, 0(t6)	! block 1
	fsw	f0, 8(t6)	! block 1
	mv	s8, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t0, cos_reduce_to_pi.2528
	sw	t0, 0(s8)	! block 1
	fsw	f0, 8(s8)	! block 1
	mv	t2, hp	! block 1
	addi	hp, hp, 32	! block 1
	la	t0, read_screen_settings.2657
	sw	t0, 0(t2)	! block 1
	lw	t0, -8(sp)	! block 1
	sw	t0, 28(t2)	! block 1
	lw	t0, -68(sp)	! block 1
	sw	t0, 24(t2)	! block 1
	lw	t0, -64(sp)	! block 1
	sw	t0, 20(t2)	! block 1
	lw	t0, -60(sp)	! block 1
	sw	t0, 16(t2)	! block 1
	lw	t0, -4(sp)	! block 1
	sw	t0, 12(t2)	! block 1
	fsw	f0, 8(t2)	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t1, rotate_quadratic_matrix.2661
	sw	t1, 0(t0)	! block 1
	fsw	f0, 8(t0)	! block 1
	mv	s7, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t1, read_nth_object.2664
	sw	t1, 0(s7)	! block 1
	sw	t0, 8(s7)	! block 1
	sw	s4, 4(s7)	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t0, solver_rect.2687
	sw	t0, 0(t1)	! block 1
	sw	s5, 4(t1)	! block 1
	mv	t7, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t0, solver_second.2712
	sw	t0, 0(t7)	! block 1
	sw	s5, 4(t7)	! block 1
	mv	a1, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t0, solver_rect_fast.2722
	sw	t0, 0(a1)	! block 1
	sw	s5, 4(a1)	! block 1
	mv	a2, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t0, solver_second_fast.2735
	sw	t0, 0(a2)	! block 1
	sw	s5, 4(a2)	! block 1
	mv	a0, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t0, solver_fast2.2759
	sw	t0, 0(a0)	! block 1
	sw	a1, 12(a0)	! block 1
	sw	s5, 8(a0)	! block 1
	sw	s4, 4(a0)	! block 1
	mv	t3, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t0, setup_startp_constants.2776
	sw	t0, 0(t3)	! block 1
	sw	s4, 4(t3)	! block 1
	mv	t4, hp	! block 1
	addi	hp, hp, 40	! block 1
	la	t0, shadow_check_and_group.2807
	sw	t0, 0(t4)	! block 1
	sw	s9, 32(t4)	! block 1
	sw	a2, 28(t4)	! block 1
	sw	a1, 24(t4)	! block 1
	sw	s5, 20(t4)	! block 1
	sw	s4, 16(t4)	! block 1
	sw	s2, 12(t4)	! block 1
	sw	s1, 8(t4)	! block 1
	lw	t0, -80(sp)	! block 1
	sw	t0, 4(t4)	! block 1
	mv	t5, hp	! block 1
	addi	hp, hp, 40	! block 1
	la	t0, shadow_check_one_or_matrix.2813
	sw	t0, 0(t5)	! block 1
	sw	s9, 36(t5)	! block 1
	sw	a2, 32(t5)	! block 1
	sw	a1, 28(t5)	! block 1
	sw	s5, 24(t5)	! block 1
	sw	t4, 20(t5)	! block 1
	sw	s4, 16(t5)	! block 1
	sw	s1, 12(t5)	! block 1
	lw	t0, -80(sp)	! block 1
	sw	t0, 8(t5)	! block 1
	sw	s0, 4(t5)	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 40	! block 1
	la	a3, solve_each_element.2816
	sw	a3, 0(t0)	! block 1
	sw	s6, 36(t0)	! block 1
	lw	a3, -52(sp)	! block 1
	sw	a3, 32(t0)	! block 1
	sw	t7, 28(t0)	! block 1
	sw	t1, 24(t0)	! block 1
	sw	s5, 20(t0)	! block 1
	sw	s4, 16(t0)	! block 1
	lw	a3, -20(sp)	! block 1
	sw	a3, 12(t0)	! block 1
	sw	s1, 8(t0)	! block 1
	lw	a3, -24(sp)	! block 1
	sw	a3, 4(t0)	! block 1
	mv	a6, hp	! block 1
	addi	hp, hp, 40	! block 1
	la	a3, trace_or_matrix.2824
	sw	a3, 0(a6)	! block 1
	sw	s6, 32(a6)	! block 1
	lw	a3, -52(sp)	! block 1
	sw	a3, 28(a6)	! block 1
	sw	t7, 24(a6)	! block 1
	sw	t1, 20(a6)	! block 1
	sw	s5, 16(a6)	! block 1
	sw	t0, 12(a6)	! block 1
	sw	s4, 8(a6)	! block 1
	sw	s0, 4(a6)	! block 1
	mv	t7, hp	! block 1
	addi	hp, hp, 40	! block 1
	la	t0, solve_each_element_fast.2830
	sw	t0, 0(t7)	! block 1
	sw	s6, 32(t7)	! block 1
	lw	t0, -56(sp)	! block 1
	sw	t0, 28(t7)	! block 1
	sw	a1, 24(t7)	! block 1
	sw	s5, 20(t7)	! block 1
	sw	s4, 16(t7)	! block 1
	lw	t0, -20(sp)	! block 1
	sw	t0, 12(t7)	! block 1
	sw	s1, 8(t7)	! block 1
	lw	t0, -24(sp)	! block 1
	sw	t0, 4(t7)	! block 1
	mv	a3, hp	! block 1
	addi	hp, hp, 32	! block 1
	la	t0, trace_or_matrix_fast.2838
	sw	t0, 0(a3)	! block 1
	sw	s6, 24(a3)	! block 1
	sw	a1, 20(a3)	! block 1
	sw	s5, 16(a3)	! block 1
	sw	t7, 12(a3)	! block 1
	sw	s4, 8(a3)	! block 1
	sw	s0, 4(a3)	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t0, get_nvector_second.2848
	sw	t0, 0(t1)	! block 1
	lw	t0, -28(sp)	! block 1
	sw	t0, 8(t1)	! block 1
	sw	s1, 4(t1)	! block 1
	mv	a5, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t0, utexture.2853
	sw	t0, 0(a5)	! block 1
	lw	t0, -32(sp)	! block 1
	sw	t0, 12(a5)	! block 1
	fsw	f0, 8(a5)	! block 1
	mv	a4, hp	! block 1
	addi	hp, hp, 128	! block 1
	la	t0, trace_ray.2865
	sw	t0, -96(sp)	! block 1
	lw	t0, -96(sp)	! block 1
	sw	t0, 0(a4)	! block 1
	sw	s9, 120(a4)	! block 1
	sw	a5, 116(a4)	! block 1
	sw	a6, 112(a4)	! block 1
	sw	s6, 108(a4)	! block 1
	lw	t0, -32(sp)	! block 1
	sw	t0, 104(a4)	! block 1
	lw	t0, -56(sp)	! block 1
	sw	t0, 100(a4)	! block 1
	lw	t0, -52(sp)	! block 1
	sw	t0, 96(a4)	! block 1
	sw	a2, 92(a4)	! block 1
	sw	a1, 88(a4)	! block 1
	sw	a0, 84(a4)	! block 1
	sw	s5, 80(a4)	! block 1
	sw	t7, 76(a4)	! block 1
	sw	t5, 72(a4)	! block 1
	sw	t4, 68(a4)	! block 1
	sw	t3, 64(a4)	! block 1
	lw	t0, -36(sp)	! block 1
	sw	t0, 60(a4)	! block 1
	lw	t0, -88(sp)	! block 1
	sw	t0, 56(a4)	! block 1
	lw	t0, -16(sp)	! block 1
	sw	t0, 52(a4)	! block 1
	sw	s4, 48(a4)	! block 1
	lw	t0, -28(sp)	! block 1
	sw	t0, 44(a4)	! block 1
	lw	t0, -92(sp)	! block 1
	sw	t0, 40(a4)	! block 1
	sw	s3, 36(a4)	! block 1
	sw	s2, 32(a4)	! block 1
	lw	t0, -20(sp)	! block 1
	sw	t0, 28(a4)	! block 1
	sw	s1, 24(a4)	! block 1
	lw	t0, -24(sp)	! block 1
	sw	t0, 20(a4)	! block 1
	sw	t1, 16(a4)	! block 1
	lw	t0, -80(sp)	! block 1
	sw	t0, 12(a4)	! block 1
	lw	t0, -12(sp)	! block 1
	sw	t0, 8(a4)	! block 1
	sw	s0, 4(a4)	! block 1
	mv	a6, hp	! block 1
	addi	hp, hp, 88	! block 1
	la	t0, trace_diffuse_ray.2871
	sw	t0, -100(sp)	! block 1
	lw	t0, -100(sp)	! block 1
	sw	t0, 0(a6)	! block 1
	sw	s9, 80(a6)	! block 1
	sw	a5, 76(a6)	! block 1
	sw	a3, 72(a6)	! block 1
	sw	s6, 68(a6)	! block 1
	lw	t0, -32(sp)	! block 1
	sw	t0, 64(a6)	! block 1
	sw	a2, 60(a6)	! block 1
	sw	a1, 56(a6)	! block 1
	sw	s5, 52(a6)	! block 1
	sw	t4, 48(a6)	! block 1
	lw	t0, -16(sp)	! block 1
	sw	t0, 44(a6)	! block 1
	sw	s4, 40(a6)	! block 1
	lw	t0, -28(sp)	! block 1
	sw	t0, 36(a6)	! block 1
	sw	s2, 32(a6)	! block 1
	lw	t0, -20(sp)	! block 1
	sw	t0, 28(a6)	! block 1
	sw	s1, 24(a6)	! block 1
	lw	t0, -24(sp)	! block 1
	sw	t0, 20(a6)	! block 1
	sw	t1, 16(a6)	! block 1
	sw	s10, 12(a6)	! block 1
	lw	t0, -80(sp)	! block 1
	sw	t0, 8(a6)	! block 1
	sw	s0, 4(a6)	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 72	! block 1
	la	t4, iter_trace_diffuse_rays.2874
	sw	t4, 0(t0)	! block 1
	sw	a5, 68(t0)	! block 1
	sw	s6, 64(t0)	! block 1
	lw	t4, -32(sp)	! block 1
	sw	t4, 60(t0)	! block 1
	sw	a0, 56(t0)	! block 1
	sw	s5, 52(t0)	! block 1
	sw	t7, 48(t0)	! block 1
	sw	t5, 44(t0)	! block 1
	lw	t4, -16(sp)	! block 1
	sw	t4, 40(t0)	! block 1
	sw	s4, 36(t0)	! block 1
	lw	t4, -28(sp)	! block 1
	sw	t4, 32(t0)	! block 1
	sw	s2, 28(t0)	! block 1
	lw	t4, -20(sp)	! block 1
	sw	t4, 24(t0)	! block 1
	sw	s1, 20(t0)	! block 1
	lw	t4, -24(sp)	! block 1
	sw	t4, 16(t0)	! block 1
	sw	t1, 12(t0)	! block 1
	sw	s10, 8(t0)	! block 1
	sw	s0, 4(t0)	! block 1
	mv	t4, hp	! block 1
	addi	hp, hp, 24	! block 1
	la	t1, trace_diffuse_ray_80percent.2883
	sw	t1, 0(t4)	! block 1
	lw	t1, -56(sp)	! block 1
	sw	t1, 20(t4)	! block 1
	sw	t3, 16(t4)	! block 1
	sw	s3, 12(t4)	! block 1
	sw	t0, 8(t4)	! block 1
	lw	t0, -76(sp)	! block 1
	sw	t0, 4(t4)	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 32	! block 1
	la	t0, calc_diffuse_using_1point.2887
	sw	t0, 0(t1)	! block 1
	sw	a6, 28(t1)	! block 1
	lw	t0, -56(sp)	! block 1
	sw	t0, 24(t1)	! block 1
	sw	t3, 20(t1)	! block 1
	lw	t0, -36(sp)	! block 1
	sw	t0, 16(t1)	! block 1
	sw	s3, 12(t1)	! block 1
	lw	t0, -76(sp)	! block 1
	sw	t0, 8(t1)	! block 1
	sw	s10, 4(t1)	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t5, calc_diffuse_using_5points.2890
	sw	t5, 0(t0)	! block 1
	lw	t5, -36(sp)	! block 1
	sw	t5, 8(t0)	! block 1
	sw	s10, 4(t0)	! block 1
	mv	t7, hp	! block 1
	addi	hp, hp, 64	! block 1
	la	t5, pretrace_pixels.2930
	sw	t5, 0(t7)	! block 1
	lw	t5, -8(sp)	! block 1
	sw	t5, 56(t7)	! block 1
	sw	a4, 52(t7)	! block 1
	sw	a6, 48(t7)	! block 1
	lw	t5, -56(sp)	! block 1
	sw	t5, 44(t7)	! block 1
	lw	t5, -52(sp)	! block 1
	sw	t5, 40(t7)	! block 1
	sw	t3, 36(t7)	! block 1
	lw	t3, -60(sp)	! block 1
	sw	t3, 32(t7)	! block 1
	lw	t3, -48(sp)	! block 1
	sw	t3, 28(t7)	! block 1
	lw	t3, -36(sp)	! block 1
	sw	t3, 24(t7)	! block 1
	lw	t3, -72(sp)	! block 1
	sw	t3, 20(t7)	! block 1
	sw	s3, 16(t7)	! block 1
	lw	t3, -44(sp)	! block 1
	sw	t3, 12(t7)	! block 1
	lw	t3, -76(sp)	! block 1
	sw	t3, 8(t7)	! block 1
	sw	s10, 4(t7)	! block 1
	mv	t5, hp	! block 1
	addi	hp, hp, 32	! block 1
	la	t3, scan_pixel.2941
	sw	t3, 0(t5)	! block 1
	sw	t4, 24(t5)	! block 1
	lw	t3, -36(sp)	! block 1
	sw	t3, 20(t5)	! block 1
	lw	t3, -40(sp)	! block 1
	sw	t3, 16(t5)	! block 1
	sw	s10, 12(t5)	! block 1
	sw	t0, 8(t5)	! block 1
	sw	t1, 4(t5)	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t1, calc_dirvec.2969
	sw	t1, 0(t0)	! block 1
	sw	t6, 12(t0)	! block 1
	lw	t1, -76(sp)	! block 1
	sw	t1, 8(t0)	! block 1
	sw	s8, 4(t0)	! block 1
	mv	t4, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t1, calc_dirvec_rows.2982
	sw	t1, 0(t4)	! block 1
	sw	t0, 4(t4)	! block 1
	mv	t3, hp	! block 1
	addi	hp, hp, 24	! block 1
	la	t0, setup_rect_reflection.3007
	sw	t0, 0(t3)	! block 1
	lw	t0, -88(sp)	! block 1
	sw	t0, 20(t3)	! block 1
	sw	s4, 16(t3)	! block 1
	lw	t0, -92(sp)	! block 1
	sw	t0, 12(t3)	! block 1
	sw	s3, 8(t3)	! block 1
	sw	s2, 4(t3)	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 24	! block 1
	la	t0, setup_surface_reflection.3010
	sw	t0, 0(t1)	! block 1
	lw	t0, -88(sp)	! block 1
	sw	t0, 20(t1)	! block 1
	sw	s4, 16(t1)	! block 1
	lw	t0, -92(sp)	! block 1
	sw	t0, 12(t1)	! block 1
	sw	s3, 8(t1)	! block 1
	sw	s2, 4(t1)	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 96	! block 1
	la	a0, rt.3015
	sw	a0, 0(t0)	! block 1
	sw	s9, 92(t0)	! block 1
	sw	t6, 88(t0)	! block 1
	sw	t1, 84(t0)	! block 1
	sw	t3, 80(t0)	! block 1
	lw	t1, -68(sp)	! block 1
	sw	t1, 76(t0)	! block 1
	lw	t1, -64(sp)	! block 1
	sw	t1, 72(t0)	! block 1
	sw	t5, 68(t0)	! block 1
	lw	t1, -48(sp)	! block 1
	sw	t1, 64(t0)	! block 1
	sw	t2, 60(t0)	! block 1
	sw	s7, 56(t0)	! block 1
	sw	t7, 52(t0)	! block 1
	lw	t1, -16(sp)	! block 1
	sw	t1, 48(t0)	! block 1
	sw	s4, 44(t0)	! block 1
	sw	s3, 40(t0)	! block 1
	lw	t1, -84(sp)	! block 1
	sw	t1, 36(t0)	! block 1
	sw	s2, 32(t0)	! block 1
	lw	t1, -40(sp)	! block 1
	sw	t1, 28(t0)	! block 1
	lw	t1, -44(sp)	! block 1
	sw	t1, 24(t0)	! block 1
	lw	t1, -76(sp)	! block 1
	sw	t1, 20(t0)	! block 1
	sw	s8, 16(t0)	! block 1
	sw	t4, 12(t0)	! block 1
	lw	t1, -12(sp)	! block 1
	sw	t1, 8(t0)	! block 1
	sw	s0, 4(t0)	! block 1
	li	a0, 256	! block 1
	li	a2, 3	! block 1
	mv	a6, t0	! block 1
	mv	a1, a0	! block 1
	subi	sp, sp, 104	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(a6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 104	! block 1
#	main program ends
	lw ra, 0(sp)
	addi sp, sp, 4
	ret
