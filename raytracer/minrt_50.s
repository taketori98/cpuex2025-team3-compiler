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
l.16404:	 # 3.141593
	.word	1078530011
	.align 2
l.16279:	 # 128.000000
	.word	1124073472
	.align 2
l.16080:	 # 0.900000
	.word	1063675494
	.align 2
l.16079:	 # 0.200000
	.word	1045220557
	.align 2
l.15476:	 # 150.000000
	.word	1125515264
	.align 2
l.15454:	 # -150.000000
	.word	-1021968384
	.align 2
l.15394:	 # 0.100000
	.word	1036831949
	.align 2
l.15343:	 # -2.000000
	.word	-1073741824
	.align 2
l.15329:	 # 0.003906
	.word	998244352
	.align 2
l.15247:	 # 20.000000
	.word	1101004800
	.align 2
l.15246:	 # 0.050000
	.word	1028443341
	.align 2
l.15232:	 # 0.250000
	.word	1048576000
	.align 2
l.15218:	 # 10.000000
	.word	1092616192
	.align 2
l.15211:	 # 0.300000
	.word	1050253722
	.align 2
l.15210:	 # 255.000000
	.word	1132396544
	.align 2
l.15209:	 # 0.500000
	.word	1056964608
	.align 2
l.15208:	 # 0.150000
	.word	1041865114
	.align 2
l.15200:	 # 3.141593
	.word	1078530011
	.align 2
l.15199:	 # 30.000000
	.word	1106247680
	.align 2
l.15196:	 # 15.000000
	.word	1097859072
	.align 2
l.15195:	 # 0.000100
	.word	953267991
	.align 2
l.15149:	 # 100000000.000000
	.word	1287568416
	.align 2
l.15124:	 # 1000000000.000000
	.word	1315859240
	.align 2
l.14962:	 # -0.100000
	.word	-1110651699
	.align 2
l.14928:	 # 0.010000
	.word	1008981770
	.align 2
l.14927:	 # -0.200000
	.word	-1102263091
	.align 2
l.14500:	 # -200.000000
	.word	-1018691584
	.align 2
l.14498:	 # 200.000000
	.word	1128792064
	.align 2
l.14461:	 # 0.017453
	.word	1016003125
	.align 2
l.14449:	 # -1.000000
	.word	-1082130432
	.align 2
l.14401:	 # 9.000000
	.word	1091567616
	.align 2
l.14399:	 # 7.000000
	.word	1088421888
	.align 2
l.14397:	 # 5.000000
	.word	1084227584
	.align 2
l.14395:	 # 3.000000
	.word	1077936128
	.align 2
l.14393:	 # 0.437500
	.word	1054867456
	.align 2
l.14391:	 # 2.437500
	.word	1075576832
	.align 2
l.14380:	 # 40320.000000
	.word	1193115648
	.align 2
l.14378:	 # 720.000000
	.word	1144258560
	.align 2
l.14376:	 # 24.000000
	.word	1103101952
	.align 2
l.14374:	 # 2.000000
	.word	1073741824
	.align 2
l.14373:	 # 1.000000
	.word	1065353216
	.align 2
l.14372:	 # 1.570796
	.word	1070141403
	.align 2
l.14370:	 # 362880.000000
	.word	1219571712
	.align 2
l.14368:	 # 5040.000000
	.word	1167949824
	.align 2
l.14366:	 # 120.000000
	.word	1123024896
	.align 2
l.14364:	 # 6.000000
	.word	1086324736
	.align 2
l.14362:	 # 0.785398
	.word	1061752795
	.align 2
l.14332:	 # 6.283185
	.word	1086918619
	.align 2
l.14330:	 # 0.000000
	.word	0
	.text
	.global _min_caml_start
	.align 2
normalize.2484:
	la	tmp, l.14330
	flw	f1, 0(tmp)	! line 28
	fless	t0, f1, f0	! line 28-30
	bne	t0, zero, beq_else.19801	! line 28-30
	la	tmp, l.14332
	flw	f2, 0(tmp)	! line 28
	fadd	f0, f2, f0	! line 28
	fless	t0, f1, f0	! line 28
	bne	t0, zero, beq_else.19802	! line 28
	fadd	f0, f2, f0	! line 28
	fless	t0, f1, f0	! line 28
	bne	t0, zero, beq_else.19803	! line 28
	fadd	f0, f2, f0	! line 28
	fless	t0, f1, f0	! line 28
	bne	t0, zero, beq_else.19804	! line 28
	fadd	f0, f2, f0	! line 28
	jal	%zero, 	normalize.2484	! line 28
beq_else.19804:
	fless	t0, f2, f0	! line 29-30
	bne	t0, zero, beq_else.19805	! line 29-30
	ret
beq_else.19805:
	fsub	f0, f0, f2	! line 29
	jal	%zero, 	normalize.2484	! line 29
beq_else.19803:
	fless	t0, f2, f0	! line 29-30
	bne	t0, zero, beq_else.19806	! line 29-30
	ret
beq_else.19806:
	fsub	f0, f0, f2	! line 29
	fless	t0, f1, f0	! line 29
	bne	t0, zero, beq_else.19807	! line 29
	fadd	f0, f0, f2	! line 28
	jal	%zero, 	normalize.2484	! line 28
beq_else.19807:
	fless	t0, f2, f0	! line 29-30
	bne	t0, zero, beq_else.19808	! line 29-30
	ret
beq_else.19808:
	fsub	f0, f0, f2	! line 29
	jal	%zero, 	normalize.2484	! line 29
beq_else.19802:
	fless	t0, f2, f0	! line 29-30
	bne	t0, zero, beq_else.19809	! line 29-30
	ret
beq_else.19809:
	fsub	f0, f0, f2	! line 29
	fless	t0, f1, f0	! line 29
	bne	t0, zero, beq_else.19810	! line 29
	fadd	f0, f0, f2	! line 28
	fless	t0, f1, f0	! line 28
	bne	t0, zero, beq_else.19811	! line 28
	fadd	f0, f2, f0	! line 28
	jal	%zero, 	normalize.2484	! line 28
beq_else.19811:
	fless	t0, f2, f0	! line 29-30
	bne	t0, zero, beq_else.19812	! line 29-30
	ret
beq_else.19812:
	fsub	f0, f0, f2	! line 29
	jal	%zero, 	normalize.2484	! line 29
beq_else.19810:
	fless	t0, f2, f0	! line 29-30
	bne	t0, zero, beq_else.19813	! line 29-30
	ret
beq_else.19813:
	fsub	f0, f0, f2	! line 29
	fless	t0, f1, f0	! line 29
	bne	t0, zero, beq_else.19814	! line 29
	fadd	f0, f0, f2	! line 28
	jal	%zero, 	normalize.2484	! line 28
beq_else.19814:
	fless	t0, f2, f0	! line 29-30
	bne	t0, zero, beq_else.19815	! line 29-30
	ret
beq_else.19815:
	fsub	f0, f0, f2	! line 29
	jal	%zero, 	normalize.2484	! line 29
beq_else.19801:
	la	tmp, l.14332
	flw	f2, 0(tmp)	! line 29
	fless	t0, f2, f0	! line 29-30
	bne	t0, zero, beq_else.19816	! line 29-30
	ret
beq_else.19816:
	fsub	f0, f0, f2	! line 29
	fless	t0, f1, f0	! line 29
	bne	t0, zero, beq_else.19817	! line 29
	fadd	f0, f2, f0	! line 28
	fless	t0, f1, f0	! line 28
	bne	t0, zero, beq_else.19818	! line 28
	fadd	f0, f2, f0	! line 28
	fless	t0, f1, f0	! line 28
	bne	t0, zero, beq_else.19819	! line 28
	fadd	f0, f2, f0	! line 28
	jal	%zero, 	normalize.2484	! line 28
beq_else.19819:
	fless	t0, f2, f0	! line 29-30
	bne	t0, zero, beq_else.19820	! line 29-30
	ret
beq_else.19820:
	fsub	f0, f0, f2	! line 29
	jal	%zero, 	normalize.2484	! line 29
beq_else.19818:
	fless	t0, f2, f0	! line 29-30
	bne	t0, zero, beq_else.19821	! line 29-30
	ret
beq_else.19821:
	fsub	f0, f0, f2	! line 29
	fless	t0, f1, f0	! line 29
	bne	t0, zero, beq_else.19822	! line 29
	fadd	f0, f2, f0	! line 28
	jal	%zero, 	normalize.2484	! line 28
beq_else.19822:
	fless	t0, f2, f0	! line 29-30
	bne	t0, zero, beq_else.19823	! line 29-30
	ret
beq_else.19823:
	fsub	f0, f0, f2	! line 29
	jal	%zero, 	normalize.2484	! line 29
beq_else.19817:
	fless	t0, f2, f0	! line 29-30
	bne	t0, zero, beq_else.19824	! line 29-30
	ret
beq_else.19824:
	fsub	f0, f0, f2	! line 29
	fless	t0, f1, f0	! line 29
	bne	t0, zero, beq_else.19825	! line 29
	fadd	f0, f2, f0	! line 28
	fless	t0, f1, f0	! line 28
	bne	t0, zero, beq_else.19826	! line 28
	fadd	f0, f2, f0	! line 28
	jal	%zero, 	normalize.2484	! line 28
beq_else.19826:
	fless	t0, f2, f0	! line 29-30
	bne	t0, zero, beq_else.19827	! line 29-30
	ret
beq_else.19827:
	fsub	f0, f0, f2	! line 29
	jal	%zero, 	normalize.2484	! line 29
beq_else.19825:
	fless	t0, f2, f0	! line 29-30
	bne	t0, zero, beq_else.19828	! line 29-30
	ret
beq_else.19828:
	fsub	f0, f0, f2	! line 29
	fless	t0, f1, f0	! line 29
	bne	t0, zero, beq_else.19829	! line 29
	fadd	f0, f2, f0	! line 28
	jal	%zero, 	normalize.2484	! line 28
beq_else.19829:
	fless	t0, f2, f0	! line 29-30
	bne	t0, zero, beq_else.19830	! line 29-30
	ret
beq_else.19830:
	fsub	f0, f0, f2	! line 29
	jal	%zero, 	normalize.2484	! line 29
sin_reduce_to_pi_quarter.2486:
	la	tmp, l.14362
	flw	f1, 0(tmp)	! line 33
	fless	t0, f0, f1	! line 33-34
	bne	t0, zero, beq_else.19831	! line 33-34
	la	tmp, l.14372
	flw	f1, 0(tmp)	! line 33
	fsub	f0, f1, f0	! line 33
	fmul	f0, f0, f0	! line 12
	fmul	f1, f0, f0	! line 13
	fmul	f2, f0, f1	! line 14
	fmul	f3, f1, f1	! line 15
	la	tmp, l.14373
	flw	f4, 0(tmp)	! line 16
	la	tmp, l.14374
	flw	f5, 0(tmp)	! line 16
	finv	f5, f5	! line 16
	fmul	f0, f0, f5	! line 16
	fsub	f0, f4, f0	! line 16
	la	tmp, l.14376
	flw	f4, 0(tmp)	! line 16
	finv	f4, f4	! line 16
	fmul	f1, f1, f4	! line 16
	fadd	f0, f0, f1	! line 16
	la	tmp, l.14378
	flw	f1, 0(tmp)	! line 16
	finv	f1, f1	! line 16
	fmul	f1, f2, f1	! line 16
	fsub	f0, f0, f1	! line 16
	la	tmp, l.14380
	flw	f1, 0(tmp)	! line 16
	finv	f1, f1	! line 16
	fmul	f1, f3, f1	! line 16
	fadd	f0, f0, f1	! line 16
	ret
beq_else.19831:
	fmul	f1, f0, f0	! line 4
	fmul	f2, f0, f1	! line 5
	fmul	f3, f1, f2	! line 6
	fmul	f4, f1, f3	! line 7
	fmul	f1, f1, f4	! line 8
	la	tmp, l.14364
	flw	f5, 0(tmp)	! line 9
	finv	f5, f5	! line 9
	fmul	f2, f2, f5	! line 9
	fsub	f0, f0, f2	! line 9
	la	tmp, l.14366
	flw	f2, 0(tmp)	! line 9
	finv	f2, f2	! line 9
	fmul	f2, f3, f2	! line 9
	fadd	f0, f0, f2	! line 9
	la	tmp, l.14368
	flw	f2, 0(tmp)	! line 9
	finv	f2, f2	! line 9
	fmul	f2, f4, f2	! line 9
	fsub	f0, f0, f2	! line 9
	la	tmp, l.14370
	flw	f2, 0(tmp)	! line 9
	finv	f2, f2	! line 9
	fmul	f1, f1, f2	! line 9
	fadd	f0, f0, f1	! line 9
	ret
cos_reduce_to_pi_quarter.2494:
	la	tmp, l.14362
	flw	f1, 0(tmp)	! line 49
	fless	t0, f0, f1	! line 49-50
	bne	t0, zero, beq_else.19832	! line 49-50
	la	tmp, l.14372
	flw	f1, 0(tmp)	! line 49
	fsub	f0, f1, f0	! line 49
	fmul	f1, f0, f0	! line 4
	fmul	f2, f0, f1	! line 5
	fmul	f3, f1, f2	! line 6
	fmul	f4, f1, f3	! line 7
	fmul	f1, f1, f4	! line 8
	la	tmp, l.14364
	flw	f5, 0(tmp)	! line 9
	finv	f5, f5	! line 9
	fmul	f2, f2, f5	! line 9
	fsub	f0, f0, f2	! line 9
	la	tmp, l.14366
	flw	f2, 0(tmp)	! line 9
	finv	f2, f2	! line 9
	fmul	f2, f3, f2	! line 9
	fadd	f0, f0, f2	! line 9
	la	tmp, l.14368
	flw	f2, 0(tmp)	! line 9
	finv	f2, f2	! line 9
	fmul	f2, f4, f2	! line 9
	fsub	f0, f0, f2	! line 9
	la	tmp, l.14370
	flw	f2, 0(tmp)	! line 9
	finv	f2, f2	! line 9
	fmul	f1, f1, f2	! line 9
	fadd	f0, f0, f1	! line 9
	ret
beq_else.19832:
	fmul	f0, f0, f0	! line 12
	fmul	f1, f0, f0	! line 13
	fmul	f2, f0, f1	! line 14
	fmul	f3, f1, f1	! line 15
	la	tmp, l.14373
	flw	f4, 0(tmp)	! line 16
	la	tmp, l.14374
	flw	f5, 0(tmp)	! line 16
	finv	f5, f5	! line 16
	fmul	f0, f0, f5	! line 16
	fsub	f0, f4, f0	! line 16
	la	tmp, l.14376
	flw	f4, 0(tmp)	! line 16
	finv	f4, f4	! line 16
	fmul	f1, f1, f4	! line 16
	fadd	f0, f0, f1	! line 16
	la	tmp, l.14378
	flw	f1, 0(tmp)	! line 16
	finv	f1, f1	! line 16
	fmul	f1, f2, f1	! line 16
	fsub	f0, f0, f1	! line 16
	la	tmp, l.14380
	flw	f1, 0(tmp)	! line 16
	finv	f1, f1	! line 16
	fmul	f1, f3, f1	! line 16
	fadd	f0, f0, f1	! line 16
	ret
atan_reduce.2502:
	la	tmp, l.14391
	flw	f1, 0(tmp)	! line 65
	fless	t0, f0, f1	! line 65-67
	bne	t0, zero, beq_else.19833	! line 65-67
	la	tmp, l.14372
	flw	f1, 0(tmp)	! line 65
	la	tmp, l.14373
	flw	f2, 0(tmp)	! line 65
	finv	f0, f0	! line 65
	fmul	f0, f2, f0	! line 65
	fmul	f2, f0, f0	! line 19
	fmul	f3, f0, f2	! line 20
	fmul	f4, f2, f3	! line 21
	fmul	f5, f2, f4	! line 22
	fmul	f2, f2, f5	! line 23
	la	tmp, l.14395
	flw	f6, 0(tmp)	! line 24
	finv	f6, f6	! line 24
	fmul	f3, f3, f6	! line 24
	fsub	f0, f0, f3	! line 24
	la	tmp, l.14397
	flw	f3, 0(tmp)	! line 24
	finv	f3, f3	! line 24
	fmul	f3, f4, f3	! line 24
	fadd	f0, f0, f3	! line 24
	la	tmp, l.14399
	flw	f3, 0(tmp)	! line 24
	finv	f3, f3	! line 24
	fmul	f3, f5, f3	! line 24
	fsub	f0, f0, f3	! line 24
	la	tmp, l.14401
	flw	f3, 0(tmp)	! line 24
	finv	f3, f3	! line 24
	fmul	f2, f2, f3	! line 24
	fadd	f0, f0, f2	! line 65
	fsub	f0, f1, f0	! line 65
	ret
beq_else.19833:
	la	tmp, l.14393
	flw	f1, 0(tmp)	! line 66
	fless	t0, f0, f1	! line 66-67
	bne	t0, zero, beq_else.19834	! line 66-67
	la	tmp, l.14362
	flw	f1, 0(tmp)	! line 66
	la	tmp, l.14373
	flw	f2, 0(tmp)	! line 66
	fsub	f3, f0, f2	! line 66
	fadd	f0, f2, f0	! line 66
	finv	f0, f0	! line 66
	fmul	f0, f3, f0	! line 66
	fmul	f2, f0, f0	! line 19
	fmul	f3, f0, f2	! line 20
	fmul	f4, f2, f3	! line 21
	fmul	f5, f2, f4	! line 22
	fmul	f2, f2, f5	! line 23
	la	tmp, l.14395
	flw	f6, 0(tmp)	! line 24
	finv	f6, f6	! line 24
	fmul	f3, f3, f6	! line 24
	fsub	f0, f0, f3	! line 24
	la	tmp, l.14397
	flw	f3, 0(tmp)	! line 24
	finv	f3, f3	! line 24
	fmul	f3, f4, f3	! line 24
	fadd	f0, f0, f3	! line 24
	la	tmp, l.14399
	flw	f3, 0(tmp)	! line 24
	finv	f3, f3	! line 24
	fmul	f3, f5, f3	! line 24
	fsub	f0, f0, f3	! line 24
	la	tmp, l.14401
	flw	f3, 0(tmp)	! line 24
	finv	f3, f3	! line 24
	fmul	f2, f2, f3	! line 24
	fadd	f0, f0, f2	! line 66
	fadd	f0, f1, f0	! line 66
	ret
beq_else.19834:
	fmul	f1, f0, f0	! line 19
	fmul	f2, f0, f1	! line 20
	fmul	f3, f1, f2	! line 21
	fmul	f4, f1, f3	! line 22
	fmul	f1, f1, f4	! line 23
	la	tmp, l.14395
	flw	f5, 0(tmp)	! line 24
	finv	f5, f5	! line 24
	fmul	f2, f2, f5	! line 24
	fsub	f0, f0, f2	! line 24
	la	tmp, l.14397
	flw	f2, 0(tmp)	! line 24
	finv	f2, f2	! line 24
	fmul	f2, f3, f2	! line 24
	fadd	f0, f0, f2	! line 24
	la	tmp, l.14399
	flw	f2, 0(tmp)	! line 24
	finv	f2, f2	! line 24
	fmul	f2, f4, f2	! line 24
	fsub	f0, f0, f2	! line 24
	la	tmp, l.14401
	flw	f2, 0(tmp)	! line 24
	finv	f2, f2	! line 24
	fmul	f1, f1, f2	! line 24
	fadd	f0, f0, f1	! line 24
	ret
atan.2504:
	la	tmp, l.14330
	flw	f1, 0(tmp)	! line 70
	fless	t0, f1, f0	! line 70-71
	bne	t0, zero, beq_else.19835	! line 70-71
	fneg	f0, f0	! line 70
	la	tmp, l.14391
	flw	f1, 0(tmp)	! line 65
	fless	t0, f0, f1	! line 70
	bne	t0, zero, beq_else.19836	! line 70
	la	tmp, l.14372
	flw	f1, 0(tmp)	! line 65
	la	tmp, l.14373
	flw	f2, 0(tmp)	! line 65
	finv	f0, f0	! line 65
	fmul	f0, f2, f0	! line 65
	fmul	f2, f0, f0	! line 19
	fmul	f3, f0, f2	! line 20
	fmul	f4, f2, f3	! line 21
	fmul	f5, f2, f4	! line 22
	fmul	f2, f2, f5	! line 23
	la	tmp, l.14395
	flw	f6, 0(tmp)	! line 24
	finv	f6, f6	! line 24
	fmul	f3, f3, f6	! line 24
	fsub	f0, f0, f3	! line 24
	la	tmp, l.14397
	flw	f3, 0(tmp)	! line 24
	finv	f3, f3	! line 24
	fmul	f3, f4, f3	! line 24
	fadd	f0, f0, f3	! line 24
	la	tmp, l.14399
	flw	f3, 0(tmp)	! line 24
	finv	f3, f3	! line 24
	fmul	f3, f5, f3	! line 24
	fsub	f0, f0, f3	! line 24
	la	tmp, l.14401
	flw	f3, 0(tmp)	! line 24
	finv	f3, f3	! line 24
	fmul	f2, f2, f3	! line 24
	fadd	f0, f0, f2	! line 65
	fsub	f0, f1, f0	! line 65
	jal	%zero, beq_cont.19837	! line 70
beq_else.19836:
	la	tmp, l.14393
	flw	f1, 0(tmp)	! line 66
	fless	t0, f0, f1	! line 66-67
	bne	t0, zero, beq_else.19838	! line 66-67
	la	tmp, l.14362
	flw	f1, 0(tmp)	! line 66
	la	tmp, l.14373
	flw	f2, 0(tmp)	! line 66
	fsub	f3, f0, f2	! line 66
	fadd	f0, f0, f2	! line 66
	finv	f0, f0	! line 66
	fmul	f0, f3, f0	! line 66
	fmul	f2, f0, f0	! line 19
	fmul	f3, f0, f2	! line 20
	fmul	f4, f2, f3	! line 21
	fmul	f5, f2, f4	! line 22
	fmul	f2, f2, f5	! line 23
	la	tmp, l.14395
	flw	f6, 0(tmp)	! line 24
	finv	f6, f6	! line 24
	fmul	f3, f3, f6	! line 24
	fsub	f0, f0, f3	! line 24
	la	tmp, l.14397
	flw	f3, 0(tmp)	! line 24
	finv	f3, f3	! line 24
	fmul	f3, f4, f3	! line 24
	fadd	f0, f0, f3	! line 24
	la	tmp, l.14399
	flw	f3, 0(tmp)	! line 24
	finv	f3, f3	! line 24
	fmul	f3, f5, f3	! line 24
	fsub	f0, f0, f3	! line 24
	la	tmp, l.14401
	flw	f3, 0(tmp)	! line 24
	finv	f3, f3	! line 24
	fmul	f2, f2, f3	! line 24
	fadd	f0, f0, f2	! line 66
	fadd	f0, f1, f0	! line 66
	jal	%zero, beq_cont.19839	! line 66-67
beq_else.19838:
	fmul	f1, f0, f0	! line 19
	fmul	f2, f0, f1	! line 20
	fmul	f3, f1, f2	! line 21
	fmul	f4, f1, f3	! line 22
	fmul	f1, f1, f4	! line 23
	la	tmp, l.14395
	flw	f5, 0(tmp)	! line 24
	finv	f5, f5	! line 24
	fmul	f2, f2, f5	! line 24
	fsub	f0, f0, f2	! line 24
	la	tmp, l.14397
	flw	f2, 0(tmp)	! line 24
	finv	f2, f2	! line 24
	fmul	f2, f3, f2	! line 24
	fadd	f0, f0, f2	! line 24
	la	tmp, l.14399
	flw	f2, 0(tmp)	! line 24
	finv	f2, f2	! line 24
	fmul	f2, f4, f2	! line 24
	fsub	f0, f0, f2	! line 24
	la	tmp, l.14401
	flw	f2, 0(tmp)	! line 24
	finv	f2, f2	! line 24
	fmul	f1, f1, f2	! line 24
	fadd	f0, f0, f1	! line 24
beq_cont.19839:
beq_cont.19837:
	fneg	f0, f0	! line 70
	ret
beq_else.19835:
	la	tmp, l.14391
	flw	f1, 0(tmp)	! line 65
	fless	t0, f0, f1	! line 65-67
	bne	t0, zero, beq_else.19840	! line 65-67
	la	tmp, l.14372
	flw	f1, 0(tmp)	! line 65
	la	tmp, l.14373
	flw	f2, 0(tmp)	! line 65
	finv	f0, f0	! line 65
	fmul	f0, f2, f0	! line 65
	fmul	f2, f0, f0	! line 19
	fmul	f3, f0, f2	! line 20
	fmul	f4, f2, f3	! line 21
	fmul	f5, f2, f4	! line 22
	fmul	f2, f2, f5	! line 23
	la	tmp, l.14395
	flw	f6, 0(tmp)	! line 24
	finv	f6, f6	! line 24
	fmul	f3, f3, f6	! line 24
	fsub	f0, f0, f3	! line 24
	la	tmp, l.14397
	flw	f3, 0(tmp)	! line 24
	finv	f3, f3	! line 24
	fmul	f3, f4, f3	! line 24
	fadd	f0, f0, f3	! line 24
	la	tmp, l.14399
	flw	f3, 0(tmp)	! line 24
	finv	f3, f3	! line 24
	fmul	f3, f5, f3	! line 24
	fsub	f0, f0, f3	! line 24
	la	tmp, l.14401
	flw	f3, 0(tmp)	! line 24
	finv	f3, f3	! line 24
	fmul	f2, f2, f3	! line 24
	fadd	f0, f0, f2	! line 65
	fsub	f0, f1, f0	! line 65
	ret
beq_else.19840:
	la	tmp, l.14393
	flw	f1, 0(tmp)	! line 66
	fless	t0, f0, f1	! line 66-67
	bne	t0, zero, beq_else.19841	! line 66-67
	la	tmp, l.14362
	flw	f1, 0(tmp)	! line 66
	la	tmp, l.14373
	flw	f2, 0(tmp)	! line 66
	fsub	f3, f0, f2	! line 66
	fadd	f0, f2, f0	! line 66
	finv	f0, f0	! line 66
	fmul	f0, f3, f0	! line 66
	fmul	f2, f0, f0	! line 19
	fmul	f3, f0, f2	! line 20
	fmul	f4, f2, f3	! line 21
	fmul	f5, f2, f4	! line 22
	fmul	f2, f2, f5	! line 23
	la	tmp, l.14395
	flw	f6, 0(tmp)	! line 24
	finv	f6, f6	! line 24
	fmul	f3, f3, f6	! line 24
	fsub	f0, f0, f3	! line 24
	la	tmp, l.14397
	flw	f3, 0(tmp)	! line 24
	finv	f3, f3	! line 24
	fmul	f3, f4, f3	! line 24
	fadd	f0, f0, f3	! line 24
	la	tmp, l.14399
	flw	f3, 0(tmp)	! line 24
	finv	f3, f3	! line 24
	fmul	f3, f5, f3	! line 24
	fsub	f0, f0, f3	! line 24
	la	tmp, l.14401
	flw	f3, 0(tmp)	! line 24
	finv	f3, f3	! line 24
	fmul	f2, f2, f3	! line 24
	fadd	f0, f0, f2	! line 66
	fadd	f0, f1, f0	! line 66
	ret
beq_else.19841:
	fmul	f1, f0, f0	! line 19
	fmul	f2, f0, f1	! line 20
	fmul	f3, f1, f2	! line 21
	fmul	f4, f1, f3	! line 22
	fmul	f1, f1, f4	! line 23
	la	tmp, l.14395
	flw	f5, 0(tmp)	! line 24
	finv	f5, f5	! line 24
	fmul	f2, f2, f5	! line 24
	fsub	f0, f0, f2	! line 24
	la	tmp, l.14397
	flw	f2, 0(tmp)	! line 24
	finv	f2, f2	! line 24
	fmul	f2, f3, f2	! line 24
	fadd	f0, f0, f2	! line 24
	la	tmp, l.14399
	flw	f2, 0(tmp)	! line 24
	finv	f2, f2	! line 24
	fmul	f2, f4, f2	! line 24
	fsub	f0, f0, f2	! line 24
	la	tmp, l.14401
	flw	f2, 0(tmp)	! line 24
	finv	f2, f2	! line 24
	fmul	f1, f1, f2	! line 24
	fadd	f0, f0, f1	! line 24
	ret
rest.6008:
	li	t3, 10	! line 80
	blt	t1, t3, bge_else.19842	! line 80-84
	addi	t0, t0, 1	! line 80
	subi	t1, t1, 10	! line 80
	blt	t1, t3, bge_else.19843	! line 80
	addi	t0, t0, 1	! line 80
	subi	t1, t1, 10	! line 80
	jal	%zero, 	rest.6008	! line 80
bge_else.19843:
	bne	t2, zero, beq_else.19844	! line 82-83
	blt	zero, t0, bge_else.19846	! line 83
	jal	%zero, bge_cont.19847	! line 83
bge_else.19846:
	addi	t0, t0, 48	! line 83
	print_char t0	! line 83
bge_cont.19847:
	jal	%zero, beq_cont.19845	! line 82-83
beq_else.19844:
	addi	t0, t0, 48	! line 82
	print_char t0	! line 82
beq_cont.19845:
	addi	t0, t1, 48	! line 84
	print_char t0	! line 84
	ret
bge_else.19842:
	bne	t2, zero, beq_else.19848	! line 82-83
	blt	zero, t0, bge_else.19850	! line 83
	jal	%zero, bge_cont.19851	! line 83
bge_else.19850:
	addi	t0, t0, 48	! line 83
	print_char t0	! line 83
bge_cont.19851:
	jal	%zero, beq_cont.19849	! line 82-83
beq_else.19848:
	addi	t0, t0, 48	! line 82
	print_char t0	! line 82
beq_cont.19849:
	addi	t0, t1, 48	! line 84
	print_char t0	! line 84
	ret
hundred.6012:
	li	t3, 100	! line 87
	blt	t1, t3, bge_else.19852	! line 87-90
	li	t2, 1	! line 87
	addi	t0, t0, 1	! line 87
	subi	t1, t1, 100	! line 87
	blt	t1, t3, bge_else.19853	! line 87
	addi	t0, t0, 1	! line 87
	subi	t1, t1, 100	! line 87
	jal	%zero, 	hundred.6012	! line 87
bge_else.19853:
	blt	zero, t0, bge_else.19854	! line 89
	jal	%zero, bge_cont.19855	! line 89
bge_else.19854:
	addi	t0, t0, 48	! line 89
	print_char t0	! line 89
bge_cont.19855:
	mv	t0, zero	! line 90
	jal	%zero, 	rest.6008	! line 90
bge_else.19852:
	blt	zero, t0, bge_else.19856	! line 89
	jal	%zero, bge_cont.19857	! line 89
bge_else.19856:
	addi	t0, t0, 48	! line 89
	print_char t0	! line 89
bge_cont.19857:
	li	t0, 10	! line 80
	blt	t1, t0, bge_else.19858	! line 80-84
	li	t0, 1	! line 80
	subi	t1, t1, 10	! line 80
	jal	%zero, 	rest.6008	! line 80
bge_else.19858:
	bne	t2, zero, beq_else.19859	! line 82-83
	jal	%zero, beq_cont.19860	! line 82-83
beq_else.19859:
	li	t0, 48	! line 82
	print_char t0	! line 82
beq_cont.19860:
	addi	t0, t1, 48	! line 84
	print_char t0	! line 84
	ret
print_int.2506:
	li	t1, 100	! line 87
	blt	t0, t1, bge_else.19861	! line 87-90
	li	t2, 1	! line 87
	subi	t1, t0, 100	! line 87
	mv	t0, t2	! line 87
	jal	%zero, 	hundred.6012	! line 87
bge_else.19861:
	mv	t2, zero	! line 89-90
	mv	t1, t0	! line 89-90
	mv	t0, zero	! line 89-90
	jal	%zero, 	rest.6008	! line 89-90
vecunit_sgn.2559:
	flw	f0, 0(t0)	! line 72
	fsqr	f0, f0	! line 72
	flw	f1, 4(t0)	! line 72
	fsqr	f1, f1	! line 72
	fadd	f0, f0, f1	! line 72
	flw	f1, 8(t0)	! line 72
	fsqr	f1, f1	! line 72
	fadd	f0, f0, f1	! line 72
	fsqrt	f0, f0	! line 72
	fiszero	t2, f0	! line 73
	bne	t2, zero, beq_else.19862	! line 73
	bne	t1, zero, beq_else.19864	! line 73
	la	tmp, l.14373
	flw	f1, 0(tmp)	! line 73
	finv	f0, f0	! line 73
	fmul	f0, f1, f0	! line 73
	jal	%zero, beq_cont.19865	! line 73
beq_else.19864:
	la	tmp, l.14449
	flw	f1, 0(tmp)	! line 73
	finv	f0, f0	! line 73
	fmul	f0, f1, f0	! line 73
beq_cont.19865:
	jal	%zero, beq_cont.19863	! line 73
beq_else.19862:
	la	tmp, l.14373
	flw	f0, 0(tmp)	! line 73
beq_cont.19863:
	flw	f1, 0(t0)	! line 74
	fmul	f1, f1, f0	! line 74
	fsw	f1, 0(t0)	! line 74
	flw	f1, 4(t0)	! line 75
	fmul	f1, f1, f0	! line 75
	fsw	f1, 4(t0)	! line 75
	flw	f1, 8(t0)	! line 76
	fmul	f0, f1, f0	! line 76
	fsw	f0, 8(t0)	! line 76
	ret
read_screen_settings.2657:
	lw	t0, 28(t6)	! line 0
	lw	t1, 24(t6)	! line 0
	lw	t2, 20(t6)	! line 0
	lw	t3, 16(t6)	! line 0
	lw	t4, 12(t6)	! line 0
	flw	f0, 8(t6)	! line 0
	read_float f1	! line 443
	fsw	f1, 0(t4)	! line 443
	read_float f1	! line 444
	fsw	f1, 4(t4)	! line 444
	read_float f1	! line 445
	fsw	f1, 8(t4)	! line 445
	read_float f1	! line 447
	la	tmp, l.14461
	flw	f2, 0(tmp)	! line 436
	fmul	f1, f1, f2	! line 447
	la	tmp, l.14330
	flw	f2, 0(tmp)	! line 28
	fless	t5, f2, f1	! line 61
	sw	t0, -4(sp)	! line 61
	sw	t4, -8(sp)	! line 61
	sw	t2, -12(sp)	! line 61
	sw	t3, -16(sp)	! line 61
	sw	t1, -20(sp)	! line 61
	fsw	f1, -24(sp)	! line 61
	fsw	f0, -28(sp)	! line 61
	bne	t5, zero, beq_else.19867	! line 61
	la	tmp, l.14332
	flw	f3, 0(tmp)	! line 28
	fadd	f4, f3, f1	! line 28
	fless	t5, f2, f4	! line 28
	bne	t5, zero, beq_else.19869	! line 28
	fadd	f2, f3, f4	! line 28
	mv	tmp, ra	! line 28
	fmv	f0, f2	! line 28
	subi	sp, sp, 32	! line 28
	sw	ra, 0(sp)	! line 28
	jal	ra, normalize.2484	! line 28
	lw	ra, 0(sp)	! line 28
	addi	sp, sp, 32	! line 28
	jal	%zero, beq_cont.19870	! line 28
beq_else.19869:
	fless	t5, f3, f4	! line 29-30
	bne	t5, zero, beq_else.19871	! line 29-30
	fmv	f0, f4	! line 30
	jal	%zero, beq_cont.19872	! line 29-30
beq_else.19871:
	fsub	f2, f4, f3	! line 29
	mv	tmp, ra	! line 29
	fmv	f0, f2	! line 29
	subi	sp, sp, 32	! line 29
	sw	ra, 0(sp)	! line 29
	jal	ra, normalize.2484	! line 29
	lw	ra, 0(sp)	! line 29
	addi	sp, sp, 32	! line 29
beq_cont.19872:
beq_cont.19870:
	jal	%zero, beq_cont.19868	! line 61
beq_else.19867:
	la	tmp, l.14332
	flw	f3, 0(tmp)	! line 29
	fless	t5, f3, f1	! line 29-30
	bne	t5, zero, beq_else.19873	! line 29-30
	fmv	f0, f1	! line 30
	jal	%zero, beq_cont.19874	! line 29-30
beq_else.19873:
	fsub	f4, f1, f3	! line 29
	fless	t5, f2, f4	! line 29
	bne	t5, zero, beq_else.19875	! line 29
	fadd	f2, f3, f4	! line 28
	mv	tmp, ra	! line 28
	fmv	f0, f2	! line 28
	subi	sp, sp, 32	! line 28
	sw	ra, 0(sp)	! line 28
	jal	ra, normalize.2484	! line 28
	lw	ra, 0(sp)	! line 28
	addi	sp, sp, 32	! line 28
	jal	%zero, beq_cont.19876	! line 29
beq_else.19875:
	fless	t5, f3, f4	! line 29-30
	bne	t5, zero, beq_else.19877	! line 29-30
	fmv	f0, f4	! line 30
	jal	%zero, beq_cont.19878	! line 29-30
beq_else.19877:
	fsub	f2, f4, f3	! line 29
	mv	tmp, ra	! line 29
	fmv	f0, f2	! line 29
	subi	sp, sp, 32	! line 29
	sw	ra, 0(sp)	! line 29
	jal	ra, normalize.2484	! line 29
	lw	ra, 0(sp)	! line 29
	addi	sp, sp, 32	! line 29
beq_cont.19878:
beq_cont.19876:
beq_cont.19874:
beq_cont.19868:
	flw	f1, -28(sp)	! line 448
	fless	t0, f0, f1	! line 448
	bne	t0, zero, beq_else.19879	! line 448
	fsub	f0, f0, f1	! line 57
	la	tmp, l.14372
	flw	f2, 0(tmp)	! line 53
	fless	t0, f0, f2	! line 57
	bne	t0, zero, beq_else.19881	! line 57
	fsub	f0, f1, f0	! line 53
	mv	tmp, ra	! line 53
	subi	sp, sp, 32	! line 53
	sw	ra, 0(sp)	! line 53
	jal	ra, cos_reduce_to_pi_quarter.2494	! line 53
	lw	ra, 0(sp)	! line 53
	addi	sp, sp, 32	! line 53
	fneg	f0, f0	! line 53
	jal	%zero, beq_cont.19882	! line 57
beq_else.19881:
	mv	tmp, ra	! line 54
	subi	sp, sp, 32	! line 54
	sw	ra, 0(sp)	! line 54
	jal	ra, cos_reduce_to_pi_quarter.2494	! line 54
	lw	ra, 0(sp)	! line 54
	addi	sp, sp, 32	! line 54
beq_cont.19882:
	fneg	f0, f0	! line 57
	jal	%zero, beq_cont.19880	! line 448
beq_else.19879:
	la	tmp, l.14372
	flw	f2, 0(tmp)	! line 53
	fless	t0, f0, f2	! line 53-54
	bne	t0, zero, beq_else.19883	! line 53-54
	fsub	f0, f1, f0	! line 53
	mv	tmp, ra	! line 53
	subi	sp, sp, 32	! line 53
	sw	ra, 0(sp)	! line 53
	jal	ra, cos_reduce_to_pi_quarter.2494	! line 53
	lw	ra, 0(sp)	! line 53
	addi	sp, sp, 32	! line 53
	fneg	f0, f0	! line 53
	jal	%zero, beq_cont.19884	! line 53-54
beq_else.19883:
	mv	tmp, ra	! line 54
	subi	sp, sp, 32	! line 54
	sw	ra, 0(sp)	! line 54
	jal	ra, cos_reduce_to_pi_quarter.2494	! line 54
	lw	ra, 0(sp)	! line 54
	addi	sp, sp, 32	! line 54
beq_cont.19884:
beq_cont.19880:
	la	tmp, l.14330
	flw	f1, 0(tmp)	! line 28
	flw	f2, -24(sp)	! line 45
	fless	t0, f1, f2	! line 45
	fsw	f0, -32(sp)	! line 45
	bne	t0, zero, beq_else.19885	! line 45
	la	tmp, l.14332
	flw	f3, 0(tmp)	! line 28
	fadd	f2, f3, f2	! line 28
	fless	t0, f1, f2	! line 28
	bne	t0, zero, beq_else.19887	! line 28
	fadd	f1, f3, f2	! line 28
	mv	tmp, ra	! line 28
	fmv	f0, f1	! line 28
	subi	sp, sp, 40	! line 28
	sw	ra, 0(sp)	! line 28
	jal	ra, normalize.2484	! line 28
	lw	ra, 0(sp)	! line 28
	addi	sp, sp, 40	! line 28
	jal	%zero, beq_cont.19888	! line 28
beq_else.19887:
	fless	t0, f3, f2	! line 29-30
	bne	t0, zero, beq_else.19889	! line 29-30
	fmv	f0, f2	! line 30
	jal	%zero, beq_cont.19890	! line 29-30
beq_else.19889:
	fsub	f1, f2, f3	! line 29
	mv	tmp, ra	! line 29
	fmv	f0, f1	! line 29
	subi	sp, sp, 40	! line 29
	sw	ra, 0(sp)	! line 29
	jal	ra, normalize.2484	! line 29
	lw	ra, 0(sp)	! line 29
	addi	sp, sp, 40	! line 29
beq_cont.19890:
beq_cont.19888:
	jal	%zero, beq_cont.19886	! line 45
beq_else.19885:
	la	tmp, l.14332
	flw	f3, 0(tmp)	! line 29
	fless	t0, f3, f2	! line 29-30
	bne	t0, zero, beq_else.19891	! line 29-30
	fmv	f0, f2	! line 30
	jal	%zero, beq_cont.19892	! line 29-30
beq_else.19891:
	fsub	f2, f2, f3	! line 29
	fless	t0, f1, f2	! line 29
	bne	t0, zero, beq_else.19893	! line 29
	fadd	f1, f3, f2	! line 28
	mv	tmp, ra	! line 28
	fmv	f0, f1	! line 28
	subi	sp, sp, 40	! line 28
	sw	ra, 0(sp)	! line 28
	jal	ra, normalize.2484	! line 28
	lw	ra, 0(sp)	! line 28
	addi	sp, sp, 40	! line 28
	jal	%zero, beq_cont.19894	! line 29
beq_else.19893:
	fless	t0, f3, f2	! line 29-30
	bne	t0, zero, beq_else.19895	! line 29-30
	fmv	f0, f2	! line 30
	jal	%zero, beq_cont.19896	! line 29-30
beq_else.19895:
	fsub	f1, f2, f3	! line 29
	mv	tmp, ra	! line 29
	fmv	f0, f1	! line 29
	subi	sp, sp, 40	! line 29
	sw	ra, 0(sp)	! line 29
	jal	ra, normalize.2484	! line 29
	lw	ra, 0(sp)	! line 29
	addi	sp, sp, 40	! line 29
beq_cont.19896:
beq_cont.19894:
beq_cont.19892:
beq_cont.19886:
	flw	f1, -28(sp)	! line 449
	fless	t0, f0, f1	! line 449
	bne	t0, zero, beq_else.19897	! line 449
	fsub	f0, f0, f1	! line 41
	la	tmp, l.14372
	flw	f2, 0(tmp)	! line 37
	fless	t0, f0, f2	! line 41
	bne	t0, zero, beq_else.19899	! line 41
	fsub	f0, f1, f0	! line 37
	mv	tmp, ra	! line 37
	subi	sp, sp, 40	! line 37
	sw	ra, 0(sp)	! line 37
	jal	ra, sin_reduce_to_pi_quarter.2486	! line 37
	lw	ra, 0(sp)	! line 37
	addi	sp, sp, 40	! line 37
	jal	%zero, beq_cont.19900	! line 41
beq_else.19899:
	mv	tmp, ra	! line 38
	subi	sp, sp, 40	! line 38
	sw	ra, 0(sp)	! line 38
	jal	ra, sin_reduce_to_pi_quarter.2486	! line 38
	lw	ra, 0(sp)	! line 38
	addi	sp, sp, 40	! line 38
beq_cont.19900:
	fneg	f0, f0	! line 41
	jal	%zero, beq_cont.19898	! line 449
beq_else.19897:
	la	tmp, l.14372
	flw	f2, 0(tmp)	! line 37
	fless	t0, f0, f2	! line 37-38
	bne	t0, zero, beq_else.19901	! line 37-38
	fsub	f0, f1, f0	! line 37
	mv	tmp, ra	! line 37
	subi	sp, sp, 40	! line 37
	sw	ra, 0(sp)	! line 37
	jal	ra, sin_reduce_to_pi_quarter.2486	! line 37
	lw	ra, 0(sp)	! line 37
	addi	sp, sp, 40	! line 37
	jal	%zero, beq_cont.19902	! line 37-38
beq_else.19901:
	mv	tmp, ra	! line 38
	subi	sp, sp, 40	! line 38
	sw	ra, 0(sp)	! line 38
	jal	ra, sin_reduce_to_pi_quarter.2486	! line 38
	lw	ra, 0(sp)	! line 38
	addi	sp, sp, 40	! line 38
beq_cont.19902:
beq_cont.19898:
	read_float f1	! line 450
	la	tmp, l.14461
	flw	f2, 0(tmp)	! line 436
	fmul	f1, f1, f2	! line 450
	la	tmp, l.14330
	flw	f2, 0(tmp)	! line 28
	fless	t0, f2, f1	! line 61
	fsw	f0, -36(sp)	! line 61
	fsw	f1, -40(sp)	! line 61
	bne	t0, zero, beq_else.19903	! line 61
	la	tmp, l.14332
	flw	f3, 0(tmp)	! line 28
	fadd	f4, f3, f1	! line 28
	fless	t0, f2, f4	! line 28
	bne	t0, zero, beq_else.19905	! line 28
	fadd	f2, f3, f4	! line 28
	mv	tmp, ra	! line 28
	fmv	f0, f2	! line 28
	subi	sp, sp, 48	! line 28
	sw	ra, 0(sp)	! line 28
	jal	ra, normalize.2484	! line 28
	lw	ra, 0(sp)	! line 28
	addi	sp, sp, 48	! line 28
	jal	%zero, beq_cont.19906	! line 28
beq_else.19905:
	fless	t0, f3, f4	! line 29-30
	bne	t0, zero, beq_else.19907	! line 29-30
	fmv	f0, f4	! line 30
	jal	%zero, beq_cont.19908	! line 29-30
beq_else.19907:
	fsub	f2, f4, f3	! line 29
	mv	tmp, ra	! line 29
	fmv	f0, f2	! line 29
	subi	sp, sp, 48	! line 29
	sw	ra, 0(sp)	! line 29
	jal	ra, normalize.2484	! line 29
	lw	ra, 0(sp)	! line 29
	addi	sp, sp, 48	! line 29
beq_cont.19908:
beq_cont.19906:
	jal	%zero, beq_cont.19904	! line 61
beq_else.19903:
	la	tmp, l.14332
	flw	f3, 0(tmp)	! line 29
	fless	t0, f3, f1	! line 29-30
	bne	t0, zero, beq_else.19909	! line 29-30
	fmv	f0, f1	! line 30
	jal	%zero, beq_cont.19910	! line 29-30
beq_else.19909:
	fsub	f4, f1, f3	! line 29
	fless	t0, f2, f4	! line 29
	bne	t0, zero, beq_else.19911	! line 29
	fadd	f2, f3, f4	! line 28
	mv	tmp, ra	! line 28
	fmv	f0, f2	! line 28
	subi	sp, sp, 48	! line 28
	sw	ra, 0(sp)	! line 28
	jal	ra, normalize.2484	! line 28
	lw	ra, 0(sp)	! line 28
	addi	sp, sp, 48	! line 28
	jal	%zero, beq_cont.19912	! line 29
beq_else.19911:
	fless	t0, f3, f4	! line 29-30
	bne	t0, zero, beq_else.19913	! line 29-30
	fmv	f0, f4	! line 30
	jal	%zero, beq_cont.19914	! line 29-30
beq_else.19913:
	fsub	f2, f4, f3	! line 29
	mv	tmp, ra	! line 29
	fmv	f0, f2	! line 29
	subi	sp, sp, 48	! line 29
	sw	ra, 0(sp)	! line 29
	jal	ra, normalize.2484	! line 29
	lw	ra, 0(sp)	! line 29
	addi	sp, sp, 48	! line 29
beq_cont.19914:
beq_cont.19912:
beq_cont.19910:
beq_cont.19904:
	flw	f1, -28(sp)	! line 451
	fless	t0, f0, f1	! line 451
	bne	t0, zero, beq_else.19915	! line 451
	fsub	f0, f0, f1	! line 57
	la	tmp, l.14372
	flw	f2, 0(tmp)	! line 53
	fless	t0, f0, f2	! line 57
	bne	t0, zero, beq_else.19917	! line 57
	fsub	f0, f1, f0	! line 53
	mv	tmp, ra	! line 53
	subi	sp, sp, 48	! line 53
	sw	ra, 0(sp)	! line 53
	jal	ra, cos_reduce_to_pi_quarter.2494	! line 53
	lw	ra, 0(sp)	! line 53
	addi	sp, sp, 48	! line 53
	fneg	f0, f0	! line 53
	jal	%zero, beq_cont.19918	! line 57
beq_else.19917:
	mv	tmp, ra	! line 54
	subi	sp, sp, 48	! line 54
	sw	ra, 0(sp)	! line 54
	jal	ra, cos_reduce_to_pi_quarter.2494	! line 54
	lw	ra, 0(sp)	! line 54
	addi	sp, sp, 48	! line 54
beq_cont.19918:
	fneg	f0, f0	! line 57
	jal	%zero, beq_cont.19916	! line 451
beq_else.19915:
	la	tmp, l.14372
	flw	f2, 0(tmp)	! line 53
	fless	t0, f0, f2	! line 53-54
	bne	t0, zero, beq_else.19919	! line 53-54
	fsub	f0, f1, f0	! line 53
	mv	tmp, ra	! line 53
	subi	sp, sp, 48	! line 53
	sw	ra, 0(sp)	! line 53
	jal	ra, cos_reduce_to_pi_quarter.2494	! line 53
	lw	ra, 0(sp)	! line 53
	addi	sp, sp, 48	! line 53
	fneg	f0, f0	! line 53
	jal	%zero, beq_cont.19920	! line 53-54
beq_else.19919:
	mv	tmp, ra	! line 54
	subi	sp, sp, 48	! line 54
	sw	ra, 0(sp)	! line 54
	jal	ra, cos_reduce_to_pi_quarter.2494	! line 54
	lw	ra, 0(sp)	! line 54
	addi	sp, sp, 48	! line 54
beq_cont.19920:
beq_cont.19916:
	la	tmp, l.14330
	flw	f1, 0(tmp)	! line 28
	flw	f2, -40(sp)	! line 45
	fless	t0, f1, f2	! line 45
	fsw	f0, -44(sp)	! line 45
	bne	t0, zero, beq_else.19921	! line 45
	la	tmp, l.14332
	flw	f3, 0(tmp)	! line 28
	fadd	f2, f3, f2	! line 28
	fless	t0, f1, f2	! line 28
	bne	t0, zero, beq_else.19923	! line 28
	fadd	f1, f3, f2	! line 28
	mv	tmp, ra	! line 28
	fmv	f0, f1	! line 28
	subi	sp, sp, 48	! line 28
	sw	ra, 0(sp)	! line 28
	jal	ra, normalize.2484	! line 28
	lw	ra, 0(sp)	! line 28
	addi	sp, sp, 48	! line 28
	jal	%zero, beq_cont.19924	! line 28
beq_else.19923:
	fless	t0, f3, f2	! line 29-30
	bne	t0, zero, beq_else.19925	! line 29-30
	fmv	f0, f2	! line 30
	jal	%zero, beq_cont.19926	! line 29-30
beq_else.19925:
	fsub	f1, f2, f3	! line 29
	mv	tmp, ra	! line 29
	fmv	f0, f1	! line 29
	subi	sp, sp, 48	! line 29
	sw	ra, 0(sp)	! line 29
	jal	ra, normalize.2484	! line 29
	lw	ra, 0(sp)	! line 29
	addi	sp, sp, 48	! line 29
beq_cont.19926:
beq_cont.19924:
	jal	%zero, beq_cont.19922	! line 45
beq_else.19921:
	la	tmp, l.14332
	flw	f3, 0(tmp)	! line 29
	fless	t0, f3, f2	! line 29-30
	bne	t0, zero, beq_else.19927	! line 29-30
	fmv	f0, f2	! line 30
	jal	%zero, beq_cont.19928	! line 29-30
beq_else.19927:
	fsub	f2, f2, f3	! line 29
	fless	t0, f1, f2	! line 29
	bne	t0, zero, beq_else.19929	! line 29
	fadd	f1, f3, f2	! line 28
	mv	tmp, ra	! line 28
	fmv	f0, f1	! line 28
	subi	sp, sp, 48	! line 28
	sw	ra, 0(sp)	! line 28
	jal	ra, normalize.2484	! line 28
	lw	ra, 0(sp)	! line 28
	addi	sp, sp, 48	! line 28
	jal	%zero, beq_cont.19930	! line 29
beq_else.19929:
	fless	t0, f3, f2	! line 29-30
	bne	t0, zero, beq_else.19931	! line 29-30
	fmv	f0, f2	! line 30
	jal	%zero, beq_cont.19932	! line 29-30
beq_else.19931:
	fsub	f1, f2, f3	! line 29
	mv	tmp, ra	! line 29
	fmv	f0, f1	! line 29
	subi	sp, sp, 48	! line 29
	sw	ra, 0(sp)	! line 29
	jal	ra, normalize.2484	! line 29
	lw	ra, 0(sp)	! line 29
	addi	sp, sp, 48	! line 29
beq_cont.19932:
beq_cont.19930:
beq_cont.19928:
beq_cont.19922:
	flw	f1, -28(sp)	! line 452
	fless	t0, f0, f1	! line 452
	bne	t0, zero, beq_else.19933	! line 452
	fsub	f0, f0, f1	! line 41
	la	tmp, l.14372
	flw	f2, 0(tmp)	! line 37
	fless	t0, f0, f2	! line 41
	bne	t0, zero, beq_else.19935	! line 41
	fsub	f0, f1, f0	! line 37
	mv	tmp, ra	! line 37
	subi	sp, sp, 48	! line 37
	sw	ra, 0(sp)	! line 37
	jal	ra, sin_reduce_to_pi_quarter.2486	! line 37
	lw	ra, 0(sp)	! line 37
	addi	sp, sp, 48	! line 37
	jal	%zero, beq_cont.19936	! line 41
beq_else.19935:
	mv	tmp, ra	! line 38
	subi	sp, sp, 48	! line 38
	sw	ra, 0(sp)	! line 38
	jal	ra, sin_reduce_to_pi_quarter.2486	! line 38
	lw	ra, 0(sp)	! line 38
	addi	sp, sp, 48	! line 38
beq_cont.19936:
	fneg	f0, f0	! line 41
	jal	%zero, beq_cont.19934	! line 452
beq_else.19933:
	la	tmp, l.14372
	flw	f2, 0(tmp)	! line 37
	fless	t0, f0, f2	! line 37-38
	bne	t0, zero, beq_else.19937	! line 37-38
	fsub	f0, f1, f0	! line 37
	mv	tmp, ra	! line 37
	subi	sp, sp, 48	! line 37
	sw	ra, 0(sp)	! line 37
	jal	ra, sin_reduce_to_pi_quarter.2486	! line 37
	lw	ra, 0(sp)	! line 37
	addi	sp, sp, 48	! line 37
	jal	%zero, beq_cont.19938	! line 37-38
beq_else.19937:
	mv	tmp, ra	! line 38
	subi	sp, sp, 48	! line 38
	sw	ra, 0(sp)	! line 38
	jal	ra, sin_reduce_to_pi_quarter.2486	! line 38
	lw	ra, 0(sp)	! line 38
	addi	sp, sp, 48	! line 38
beq_cont.19938:
beq_cont.19934:
	flw	f1, -32(sp)	! line 454
	fmul	f2, f1, f0	! line 454
	la	tmp, l.14498
	flw	f3, 0(tmp)	! line 454
	fmul	f2, f2, f3	! line 454
	lw	t0, -20(sp)	! line 454
	fsw	f2, 0(t0)	! line 454
	la	tmp, l.14500
	flw	f2, 0(tmp)	! line 455
	flw	f3, -36(sp)	! line 455
	fmul	f2, f2, f3	! line 455
	fsw	f2, 4(t0)	! line 455
	flw	f2, -44(sp)	! line 456
	fmul	f4, f1, f2	! line 456
	la	tmp, l.14498
	flw	f5, 0(tmp)	! line 456
	fmul	f4, f4, f5	! line 456
	fsw	f4, 8(t0)	! line 456
	lw	t1, -16(sp)	! line 458
	fsw	f2, 0(t1)	! line 458
	la	tmp, l.14330
	flw	f4, 0(tmp)	! line 459
	fsw	f4, 4(t1)	! line 459
	fneg	f4, f0	! line 460
	fsw	f4, 8(t1)	! line 460
	fneg	f4, f3	! line 462
	fmul	f0, f4, f0	! line 462
	lw	t1, -12(sp)	! line 462
	fsw	f0, 0(t1)	! line 462
	fneg	f0, f1	! line 463
	fsw	f0, 4(t1)	! line 463
	fneg	f0, f3	! line 464
	fmul	f0, f0, f2	! line 464
	fsw	f0, 8(t1)	! line 464
	lw	t1, -8(sp)	! line 466
	flw	f0, 0(t1)	! line 466
	flw	f1, 0(t0)	! line 466
	fsub	f0, f0, f1	! line 466
	lw	t2, -4(sp)	! line 466
	fsw	f0, 0(t2)	! line 466
	flw	f0, 4(t1)	! line 467
	flw	f1, 4(t0)	! line 467
	fsub	f0, f0, f1	! line 467
	fsw	f0, 4(t2)	! line 467
	flw	f0, 8(t1)	! line 468
	flw	f1, 8(t0)	! line 468
	fsub	f0, f0, f1	! line 468
	fsw	f0, 8(t2)	! line 468
	ret
read_light.2659:
	flw	f0, 16(t6)	! line 0
	lw	t0, 8(t6)	! line 0
	lw	t1, 4(t6)	! line 0
	read_int t2	! line 475
	read_float f1	! line 478
	la	tmp, l.14461
	flw	f2, 0(tmp)	! line 436
	fmul	f1, f1, f2	! line 478
	la	tmp, l.14330
	flw	f2, 0(tmp)	! line 28
	fless	t2, f2, f1	! line 45
	sw	t1, -4(sp)	! line 45
	fsw	f1, -8(sp)	! line 45
	sw	t0, -12(sp)	! line 45
	fsw	f0, -16(sp)	! line 45
	bne	t2, zero, beq_else.19940	! line 45
	la	tmp, l.14332
	flw	f3, 0(tmp)	! line 28
	fadd	f4, f3, f1	! line 28
	fless	t2, f2, f4	! line 28
	bne	t2, zero, beq_else.19942	! line 28
	fadd	f2, f3, f4	! line 28
	mv	tmp, ra	! line 28
	fmv	f0, f2	! line 28
	subi	sp, sp, 24	! line 28
	sw	ra, 0(sp)	! line 28
	jal	ra, normalize.2484	! line 28
	lw	ra, 0(sp)	! line 28
	addi	sp, sp, 24	! line 28
	jal	%zero, beq_cont.19943	! line 28
beq_else.19942:
	fless	t2, f3, f4	! line 29-30
	bne	t2, zero, beq_else.19944	! line 29-30
	fmv	f0, f4	! line 30
	jal	%zero, beq_cont.19945	! line 29-30
beq_else.19944:
	fsub	f2, f4, f3	! line 29
	mv	tmp, ra	! line 29
	fmv	f0, f2	! line 29
	subi	sp, sp, 24	! line 29
	sw	ra, 0(sp)	! line 29
	jal	ra, normalize.2484	! line 29
	lw	ra, 0(sp)	! line 29
	addi	sp, sp, 24	! line 29
beq_cont.19945:
beq_cont.19943:
	jal	%zero, beq_cont.19941	! line 45
beq_else.19940:
	la	tmp, l.14332
	flw	f3, 0(tmp)	! line 29
	fless	t2, f3, f1	! line 29-30
	bne	t2, zero, beq_else.19946	! line 29-30
	fmv	f0, f1	! line 30
	jal	%zero, beq_cont.19947	! line 29-30
beq_else.19946:
	fsub	f4, f1, f3	! line 29
	fless	t2, f2, f4	! line 29
	bne	t2, zero, beq_else.19948	! line 29
	fadd	f2, f3, f4	! line 28
	mv	tmp, ra	! line 28
	fmv	f0, f2	! line 28
	subi	sp, sp, 24	! line 28
	sw	ra, 0(sp)	! line 28
	jal	ra, normalize.2484	! line 28
	lw	ra, 0(sp)	! line 28
	addi	sp, sp, 24	! line 28
	jal	%zero, beq_cont.19949	! line 29
beq_else.19948:
	fless	t2, f3, f4	! line 29-30
	bne	t2, zero, beq_else.19950	! line 29-30
	fmv	f0, f4	! line 30
	jal	%zero, beq_cont.19951	! line 29-30
beq_else.19950:
	fsub	f2, f4, f3	! line 29
	mv	tmp, ra	! line 29
	fmv	f0, f2	! line 29
	subi	sp, sp, 24	! line 29
	sw	ra, 0(sp)	! line 29
	jal	ra, normalize.2484	! line 29
	lw	ra, 0(sp)	! line 29
	addi	sp, sp, 24	! line 29
beq_cont.19951:
beq_cont.19949:
beq_cont.19947:
beq_cont.19941:
	flw	f1, -16(sp)	! line 479
	fless	t0, f0, f1	! line 479
	bne	t0, zero, beq_else.19952	! line 479
	fsub	f0, f0, f1	! line 41
	la	tmp, l.14372
	flw	f2, 0(tmp)	! line 37
	fless	t0, f0, f2	! line 41
	bne	t0, zero, beq_else.19954	! line 41
	fsub	f0, f1, f0	! line 37
	mv	tmp, ra	! line 37
	subi	sp, sp, 24	! line 37
	sw	ra, 0(sp)	! line 37
	jal	ra, sin_reduce_to_pi_quarter.2486	! line 37
	lw	ra, 0(sp)	! line 37
	addi	sp, sp, 24	! line 37
	jal	%zero, beq_cont.19955	! line 41
beq_else.19954:
	mv	tmp, ra	! line 38
	subi	sp, sp, 24	! line 38
	sw	ra, 0(sp)	! line 38
	jal	ra, sin_reduce_to_pi_quarter.2486	! line 38
	lw	ra, 0(sp)	! line 38
	addi	sp, sp, 24	! line 38
beq_cont.19955:
	fneg	f0, f0	! line 41
	jal	%zero, beq_cont.19953	! line 479
beq_else.19952:
	la	tmp, l.14372
	flw	f2, 0(tmp)	! line 37
	fless	t0, f0, f2	! line 37-38
	bne	t0, zero, beq_else.19956	! line 37-38
	fsub	f0, f1, f0	! line 37
	mv	tmp, ra	! line 37
	subi	sp, sp, 24	! line 37
	sw	ra, 0(sp)	! line 37
	jal	ra, sin_reduce_to_pi_quarter.2486	! line 37
	lw	ra, 0(sp)	! line 37
	addi	sp, sp, 24	! line 37
	jal	%zero, beq_cont.19957	! line 37-38
beq_else.19956:
	mv	tmp, ra	! line 38
	subi	sp, sp, 24	! line 38
	sw	ra, 0(sp)	! line 38
	jal	ra, sin_reduce_to_pi_quarter.2486	! line 38
	lw	ra, 0(sp)	! line 38
	addi	sp, sp, 24	! line 38
beq_cont.19957:
beq_cont.19953:
	fneg	f0, f0	! line 480
	lw	t0, -12(sp)	! line 480
	fsw	f0, 4(t0)	! line 480
	read_float f0	! line 481
	la	tmp, l.14461
	flw	f1, 0(tmp)	! line 436
	fmul	f0, f0, f1	! line 481
	la	tmp, l.14330
	flw	f1, 0(tmp)	! line 28
	flw	f2, -8(sp)	! line 61
	fless	t1, f1, f2	! line 61
	fsw	f0, -20(sp)	! line 61
	bne	t1, zero, beq_else.19958	! line 61
	la	tmp, l.14332
	flw	f3, 0(tmp)	! line 28
	fadd	f2, f3, f2	! line 28
	fless	t1, f1, f2	! line 28
	bne	t1, zero, beq_else.19960	! line 28
	fadd	f1, f3, f2	! line 28
	mv	tmp, ra	! line 28
	fmv	f0, f1	! line 28
	subi	sp, sp, 24	! line 28
	sw	ra, 0(sp)	! line 28
	jal	ra, normalize.2484	! line 28
	lw	ra, 0(sp)	! line 28
	addi	sp, sp, 24	! line 28
	jal	%zero, beq_cont.19961	! line 28
beq_else.19960:
	fless	t1, f3, f2	! line 29-30
	bne	t1, zero, beq_else.19962	! line 29-30
	fmv	f0, f2	! line 30
	jal	%zero, beq_cont.19963	! line 29-30
beq_else.19962:
	fsub	f1, f2, f3	! line 29
	mv	tmp, ra	! line 29
	fmv	f0, f1	! line 29
	subi	sp, sp, 24	! line 29
	sw	ra, 0(sp)	! line 29
	jal	ra, normalize.2484	! line 29
	lw	ra, 0(sp)	! line 29
	addi	sp, sp, 24	! line 29
beq_cont.19963:
beq_cont.19961:
	jal	%zero, beq_cont.19959	! line 61
beq_else.19958:
	la	tmp, l.14332
	flw	f3, 0(tmp)	! line 29
	fless	t1, f3, f2	! line 29-30
	bne	t1, zero, beq_else.19964	! line 29-30
	fmv	f0, f2	! line 30
	jal	%zero, beq_cont.19965	! line 29-30
beq_else.19964:
	fsub	f2, f2, f3	! line 29
	fless	t1, f1, f2	! line 29
	bne	t1, zero, beq_else.19966	! line 29
	fadd	f1, f3, f2	! line 28
	mv	tmp, ra	! line 28
	fmv	f0, f1	! line 28
	subi	sp, sp, 24	! line 28
	sw	ra, 0(sp)	! line 28
	jal	ra, normalize.2484	! line 28
	lw	ra, 0(sp)	! line 28
	addi	sp, sp, 24	! line 28
	jal	%zero, beq_cont.19967	! line 29
beq_else.19966:
	fless	t1, f3, f2	! line 29-30
	bne	t1, zero, beq_else.19968	! line 29-30
	fmv	f0, f2	! line 30
	jal	%zero, beq_cont.19969	! line 29-30
beq_else.19968:
	fsub	f1, f2, f3	! line 29
	mv	tmp, ra	! line 29
	fmv	f0, f1	! line 29
	subi	sp, sp, 24	! line 29
	sw	ra, 0(sp)	! line 29
	jal	ra, normalize.2484	! line 29
	lw	ra, 0(sp)	! line 29
	addi	sp, sp, 24	! line 29
beq_cont.19969:
beq_cont.19967:
beq_cont.19965:
beq_cont.19959:
	flw	f1, -16(sp)	! line 482
	fless	t0, f0, f1	! line 482
	bne	t0, zero, beq_else.19970	! line 482
	fsub	f0, f0, f1	! line 57
	la	tmp, l.14372
	flw	f2, 0(tmp)	! line 53
	fless	t0, f0, f2	! line 57
	bne	t0, zero, beq_else.19972	! line 57
	fsub	f0, f1, f0	! line 53
	mv	tmp, ra	! line 53
	subi	sp, sp, 24	! line 53
	sw	ra, 0(sp)	! line 53
	jal	ra, cos_reduce_to_pi_quarter.2494	! line 53
	lw	ra, 0(sp)	! line 53
	addi	sp, sp, 24	! line 53
	fneg	f0, f0	! line 53
	jal	%zero, beq_cont.19973	! line 57
beq_else.19972:
	mv	tmp, ra	! line 54
	subi	sp, sp, 24	! line 54
	sw	ra, 0(sp)	! line 54
	jal	ra, cos_reduce_to_pi_quarter.2494	! line 54
	lw	ra, 0(sp)	! line 54
	addi	sp, sp, 24	! line 54
beq_cont.19973:
	fneg	f0, f0	! line 57
	jal	%zero, beq_cont.19971	! line 482
beq_else.19970:
	la	tmp, l.14372
	flw	f2, 0(tmp)	! line 53
	fless	t0, f0, f2	! line 53-54
	bne	t0, zero, beq_else.19974	! line 53-54
	fsub	f0, f1, f0	! line 53
	mv	tmp, ra	! line 53
	subi	sp, sp, 24	! line 53
	sw	ra, 0(sp)	! line 53
	jal	ra, cos_reduce_to_pi_quarter.2494	! line 53
	lw	ra, 0(sp)	! line 53
	addi	sp, sp, 24	! line 53
	fneg	f0, f0	! line 53
	jal	%zero, beq_cont.19975	! line 53-54
beq_else.19974:
	mv	tmp, ra	! line 54
	subi	sp, sp, 24	! line 54
	sw	ra, 0(sp)	! line 54
	jal	ra, cos_reduce_to_pi_quarter.2494	! line 54
	lw	ra, 0(sp)	! line 54
	addi	sp, sp, 24	! line 54
beq_cont.19975:
beq_cont.19971:
	la	tmp, l.14330
	flw	f1, 0(tmp)	! line 28
	flw	f2, -20(sp)	! line 45
	fless	t0, f1, f2	! line 45
	fsw	f0, -24(sp)	! line 45
	bne	t0, zero, beq_else.19976	! line 45
	la	tmp, l.14332
	flw	f3, 0(tmp)	! line 28
	fadd	f4, f3, f2	! line 28
	fless	t0, f1, f4	! line 28
	bne	t0, zero, beq_else.19978	! line 28
	fadd	f1, f3, f4	! line 28
	mv	tmp, ra	! line 28
	fmv	f0, f1	! line 28
	subi	sp, sp, 32	! line 28
	sw	ra, 0(sp)	! line 28
	jal	ra, normalize.2484	! line 28
	lw	ra, 0(sp)	! line 28
	addi	sp, sp, 32	! line 28
	jal	%zero, beq_cont.19979	! line 28
beq_else.19978:
	fless	t0, f3, f4	! line 29-30
	bne	t0, zero, beq_else.19980	! line 29-30
	fmv	f0, f4	! line 30
	jal	%zero, beq_cont.19981	! line 29-30
beq_else.19980:
	fsub	f1, f4, f3	! line 29
	mv	tmp, ra	! line 29
	fmv	f0, f1	! line 29
	subi	sp, sp, 32	! line 29
	sw	ra, 0(sp)	! line 29
	jal	ra, normalize.2484	! line 29
	lw	ra, 0(sp)	! line 29
	addi	sp, sp, 32	! line 29
beq_cont.19981:
beq_cont.19979:
	jal	%zero, beq_cont.19977	! line 45
beq_else.19976:
	la	tmp, l.14332
	flw	f3, 0(tmp)	! line 29
	fless	t0, f3, f2	! line 29-30
	bne	t0, zero, beq_else.19982	! line 29-30
	fmv	f0, f2	! line 30
	jal	%zero, beq_cont.19983	! line 29-30
beq_else.19982:
	fsub	f4, f2, f3	! line 29
	fless	t0, f1, f4	! line 29
	bne	t0, zero, beq_else.19984	! line 29
	fadd	f1, f3, f4	! line 28
	mv	tmp, ra	! line 28
	fmv	f0, f1	! line 28
	subi	sp, sp, 32	! line 28
	sw	ra, 0(sp)	! line 28
	jal	ra, normalize.2484	! line 28
	lw	ra, 0(sp)	! line 28
	addi	sp, sp, 32	! line 28
	jal	%zero, beq_cont.19985	! line 29
beq_else.19984:
	fless	t0, f3, f4	! line 29-30
	bne	t0, zero, beq_else.19986	! line 29-30
	fmv	f0, f4	! line 30
	jal	%zero, beq_cont.19987	! line 29-30
beq_else.19986:
	fsub	f1, f4, f3	! line 29
	mv	tmp, ra	! line 29
	fmv	f0, f1	! line 29
	subi	sp, sp, 32	! line 29
	sw	ra, 0(sp)	! line 29
	jal	ra, normalize.2484	! line 29
	lw	ra, 0(sp)	! line 29
	addi	sp, sp, 32	! line 29
beq_cont.19987:
beq_cont.19985:
beq_cont.19983:
beq_cont.19977:
	flw	f1, -16(sp)	! line 483
	fless	t0, f0, f1	! line 483
	bne	t0, zero, beq_else.19988	! line 483
	fsub	f0, f0, f1	! line 41
	la	tmp, l.14372
	flw	f2, 0(tmp)	! line 37
	fless	t0, f0, f2	! line 41
	bne	t0, zero, beq_else.19990	! line 41
	fsub	f0, f1, f0	! line 37
	mv	tmp, ra	! line 37
	subi	sp, sp, 32	! line 37
	sw	ra, 0(sp)	! line 37
	jal	ra, sin_reduce_to_pi_quarter.2486	! line 37
	lw	ra, 0(sp)	! line 37
	addi	sp, sp, 32	! line 37
	jal	%zero, beq_cont.19991	! line 41
beq_else.19990:
	mv	tmp, ra	! line 38
	subi	sp, sp, 32	! line 38
	sw	ra, 0(sp)	! line 38
	jal	ra, sin_reduce_to_pi_quarter.2486	! line 38
	lw	ra, 0(sp)	! line 38
	addi	sp, sp, 32	! line 38
beq_cont.19991:
	fneg	f0, f0	! line 41
	jal	%zero, beq_cont.19989	! line 483
beq_else.19988:
	la	tmp, l.14372
	flw	f2, 0(tmp)	! line 37
	fless	t0, f0, f2	! line 37-38
	bne	t0, zero, beq_else.19992	! line 37-38
	fsub	f0, f1, f0	! line 37
	mv	tmp, ra	! line 37
	subi	sp, sp, 32	! line 37
	sw	ra, 0(sp)	! line 37
	jal	ra, sin_reduce_to_pi_quarter.2486	! line 37
	lw	ra, 0(sp)	! line 37
	addi	sp, sp, 32	! line 37
	jal	%zero, beq_cont.19993	! line 37-38
beq_else.19992:
	mv	tmp, ra	! line 38
	subi	sp, sp, 32	! line 38
	sw	ra, 0(sp)	! line 38
	jal	ra, sin_reduce_to_pi_quarter.2486	! line 38
	lw	ra, 0(sp)	! line 38
	addi	sp, sp, 32	! line 38
beq_cont.19993:
beq_cont.19989:
	flw	f1, -24(sp)	! line 484
	fmul	f0, f1, f0	! line 484
	lw	t0, -12(sp)	! line 484
	fsw	f0, 0(t0)	! line 484
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 28
	flw	f2, -20(sp)	! line 61
	fless	t1, f0, f2	! line 61
	bne	t1, zero, beq_else.19994	! line 61
	la	tmp, l.14332
	flw	f3, 0(tmp)	! line 28
	fadd	f2, f3, f2	! line 28
	fless	t1, f0, f2	! line 28
	bne	t1, zero, beq_else.19996	! line 28
	fadd	f0, f3, f2	! line 28
	mv	tmp, ra	! line 28
	subi	sp, sp, 32	! line 28
	sw	ra, 0(sp)	! line 28
	jal	ra, normalize.2484	! line 28
	lw	ra, 0(sp)	! line 28
	addi	sp, sp, 32	! line 28
	jal	%zero, beq_cont.19997	! line 28
beq_else.19996:
	fless	t1, f3, f2	! line 29-30
	bne	t1, zero, beq_else.19998	! line 29-30
	fmv	f0, f2	! line 30
	jal	%zero, beq_cont.19999	! line 29-30
beq_else.19998:
	fsub	f0, f2, f3	! line 29
	mv	tmp, ra	! line 29
	subi	sp, sp, 32	! line 29
	sw	ra, 0(sp)	! line 29
	jal	ra, normalize.2484	! line 29
	lw	ra, 0(sp)	! line 29
	addi	sp, sp, 32	! line 29
beq_cont.19999:
beq_cont.19997:
	jal	%zero, beq_cont.19995	! line 61
beq_else.19994:
	la	tmp, l.14332
	flw	f3, 0(tmp)	! line 29
	fless	t1, f3, f2	! line 29-30
	bne	t1, zero, beq_else.20000	! line 29-30
	fmv	f0, f2	! line 30
	jal	%zero, beq_cont.20001	! line 29-30
beq_else.20000:
	fsub	f2, f2, f3	! line 29
	fless	t1, f0, f2	! line 29
	bne	t1, zero, beq_else.20002	! line 29
	fadd	f0, f3, f2	! line 28
	mv	tmp, ra	! line 28
	subi	sp, sp, 32	! line 28
	sw	ra, 0(sp)	! line 28
	jal	ra, normalize.2484	! line 28
	lw	ra, 0(sp)	! line 28
	addi	sp, sp, 32	! line 28
	jal	%zero, beq_cont.20003	! line 29
beq_else.20002:
	fless	t1, f3, f2	! line 29-30
	bne	t1, zero, beq_else.20004	! line 29-30
	fmv	f0, f2	! line 30
	jal	%zero, beq_cont.20005	! line 29-30
beq_else.20004:
	fsub	f0, f2, f3	! line 29
	mv	tmp, ra	! line 29
	subi	sp, sp, 32	! line 29
	sw	ra, 0(sp)	! line 29
	jal	ra, normalize.2484	! line 29
	lw	ra, 0(sp)	! line 29
	addi	sp, sp, 32	! line 29
beq_cont.20005:
beq_cont.20003:
beq_cont.20001:
beq_cont.19995:
	flw	f1, -16(sp)	! line 485
	fless	t0, f0, f1	! line 485
	bne	t0, zero, beq_else.20006	! line 485
	fsub	f0, f0, f1	! line 57
	la	tmp, l.14372
	flw	f2, 0(tmp)	! line 53
	fless	t0, f0, f2	! line 57
	bne	t0, zero, beq_else.20008	! line 57
	fsub	f0, f1, f0	! line 53
	mv	tmp, ra	! line 53
	subi	sp, sp, 32	! line 53
	sw	ra, 0(sp)	! line 53
	jal	ra, cos_reduce_to_pi_quarter.2494	! line 53
	lw	ra, 0(sp)	! line 53
	addi	sp, sp, 32	! line 53
	fneg	f0, f0	! line 53
	jal	%zero, beq_cont.20009	! line 57
beq_else.20008:
	mv	tmp, ra	! line 54
	subi	sp, sp, 32	! line 54
	sw	ra, 0(sp)	! line 54
	jal	ra, cos_reduce_to_pi_quarter.2494	! line 54
	lw	ra, 0(sp)	! line 54
	addi	sp, sp, 32	! line 54
beq_cont.20009:
	fneg	f0, f0	! line 57
	jal	%zero, beq_cont.20007	! line 485
beq_else.20006:
	la	tmp, l.14372
	flw	f2, 0(tmp)	! line 53
	fless	t0, f0, f2	! line 53-54
	bne	t0, zero, beq_else.20010	! line 53-54
	fsub	f0, f1, f0	! line 53
	mv	tmp, ra	! line 53
	subi	sp, sp, 32	! line 53
	sw	ra, 0(sp)	! line 53
	jal	ra, cos_reduce_to_pi_quarter.2494	! line 53
	lw	ra, 0(sp)	! line 53
	addi	sp, sp, 32	! line 53
	fneg	f0, f0	! line 53
	jal	%zero, beq_cont.20011	! line 53-54
beq_else.20010:
	mv	tmp, ra	! line 54
	subi	sp, sp, 32	! line 54
	sw	ra, 0(sp)	! line 54
	jal	ra, cos_reduce_to_pi_quarter.2494	! line 54
	lw	ra, 0(sp)	! line 54
	addi	sp, sp, 32	! line 54
beq_cont.20011:
beq_cont.20007:
	flw	f1, -24(sp)	! line 486
	fmul	f0, f1, f0	! line 486
	lw	t0, -12(sp)	! line 486
	fsw	f0, 8(t0)	! line 486
	read_float f0	! line 487
	lw	t0, -4(sp)	! line 487
	fsw	f0, 0(t0)	! line 487
	ret
rotate_quadratic_matrix.2661:
	flw	f0, 8(t6)	! line 0
	flw	f1, 0(t1)	! line 497
	la	tmp, l.14330
	flw	f2, 0(tmp)	! line 28
	fless	t2, f2, f1	! line 61
	sw	t0, -4(sp)	! line 61
	sw	t1, -8(sp)	! line 61
	fsw	f0, -12(sp)	! line 61
	bne	t2, zero, beq_else.20013	! line 61
	la	tmp, l.14332
	flw	f3, 0(tmp)	! line 28
	fadd	f1, f1, f3	! line 28
	fless	t2, f2, f1	! line 28
	bne	t2, zero, beq_else.20015	! line 28
	fadd	f1, f3, f1	! line 28
	mv	tmp, ra	! line 28
	fmv	f0, f1	! line 28
	subi	sp, sp, 16	! line 28
	sw	ra, 0(sp)	! line 28
	jal	ra, normalize.2484	! line 28
	lw	ra, 0(sp)	! line 28
	addi	sp, sp, 16	! line 28
	jal	%zero, beq_cont.20016	! line 28
beq_else.20015:
	fless	t2, f3, f1	! line 29-30
	bne	t2, zero, beq_else.20017	! line 29-30
	fmv	f0, f1	! line 30
	jal	%zero, beq_cont.20018	! line 29-30
beq_else.20017:
	fsub	f1, f1, f3	! line 29
	mv	tmp, ra	! line 29
	fmv	f0, f1	! line 29
	subi	sp, sp, 16	! line 29
	sw	ra, 0(sp)	! line 29
	jal	ra, normalize.2484	! line 29
	lw	ra, 0(sp)	! line 29
	addi	sp, sp, 16	! line 29
beq_cont.20018:
beq_cont.20016:
	jal	%zero, beq_cont.20014	! line 61
beq_else.20013:
	la	tmp, l.14332
	flw	f3, 0(tmp)	! line 29
	fless	t2, f3, f1	! line 29-30
	bne	t2, zero, beq_else.20019	! line 29-30
	fmv	f0, f1	! line 30
	jal	%zero, beq_cont.20020	! line 29-30
beq_else.20019:
	fsub	f1, f1, f3	! line 29
	fless	t2, f2, f1	! line 29
	bne	t2, zero, beq_else.20021	! line 29
	fadd	f1, f3, f1	! line 28
	mv	tmp, ra	! line 28
	fmv	f0, f1	! line 28
	subi	sp, sp, 16	! line 28
	sw	ra, 0(sp)	! line 28
	jal	ra, normalize.2484	! line 28
	lw	ra, 0(sp)	! line 28
	addi	sp, sp, 16	! line 28
	jal	%zero, beq_cont.20022	! line 29
beq_else.20021:
	fless	t2, f3, f1	! line 29-30
	bne	t2, zero, beq_else.20023	! line 29-30
	fmv	f0, f1	! line 30
	jal	%zero, beq_cont.20024	! line 29-30
beq_else.20023:
	fsub	f1, f1, f3	! line 29
	mv	tmp, ra	! line 29
	fmv	f0, f1	! line 29
	subi	sp, sp, 16	! line 29
	sw	ra, 0(sp)	! line 29
	jal	ra, normalize.2484	! line 29
	lw	ra, 0(sp)	! line 29
	addi	sp, sp, 16	! line 29
beq_cont.20024:
beq_cont.20022:
beq_cont.20020:
beq_cont.20014:
	flw	f1, -12(sp)	! line 497
	fless	t0, f0, f1	! line 497
	bne	t0, zero, beq_else.20025	! line 497
	fsub	f0, f0, f1	! line 57
	la	tmp, l.14372
	flw	f2, 0(tmp)	! line 53
	fless	t0, f0, f2	! line 57
	bne	t0, zero, beq_else.20027	! line 57
	fsub	f0, f1, f0	! line 53
	mv	tmp, ra	! line 53
	subi	sp, sp, 16	! line 53
	sw	ra, 0(sp)	! line 53
	jal	ra, cos_reduce_to_pi_quarter.2494	! line 53
	lw	ra, 0(sp)	! line 53
	addi	sp, sp, 16	! line 53
	fneg	f0, f0	! line 53
	jal	%zero, beq_cont.20028	! line 57
beq_else.20027:
	mv	tmp, ra	! line 54
	subi	sp, sp, 16	! line 54
	sw	ra, 0(sp)	! line 54
	jal	ra, cos_reduce_to_pi_quarter.2494	! line 54
	lw	ra, 0(sp)	! line 54
	addi	sp, sp, 16	! line 54
beq_cont.20028:
	fneg	f0, f0	! line 57
	jal	%zero, beq_cont.20026	! line 497
beq_else.20025:
	la	tmp, l.14372
	flw	f2, 0(tmp)	! line 53
	fless	t0, f0, f2	! line 53-54
	bne	t0, zero, beq_else.20029	! line 53-54
	fsub	f0, f1, f0	! line 53
	mv	tmp, ra	! line 53
	subi	sp, sp, 16	! line 53
	sw	ra, 0(sp)	! line 53
	jal	ra, cos_reduce_to_pi_quarter.2494	! line 53
	lw	ra, 0(sp)	! line 53
	addi	sp, sp, 16	! line 53
	fneg	f0, f0	! line 53
	jal	%zero, beq_cont.20030	! line 53-54
beq_else.20029:
	mv	tmp, ra	! line 54
	subi	sp, sp, 16	! line 54
	sw	ra, 0(sp)	! line 54
	jal	ra, cos_reduce_to_pi_quarter.2494	! line 54
	lw	ra, 0(sp)	! line 54
	addi	sp, sp, 16	! line 54
beq_cont.20030:
beq_cont.20026:
	lw	t0, -8(sp)	! line 498
	flw	f1, 0(t0)	! line 498
	la	tmp, l.14330
	flw	f2, 0(tmp)	! line 28
	fless	t1, f2, f1	! line 45
	fsw	f0, -16(sp)	! line 45
	bne	t1, zero, beq_else.20031	! line 45
	la	tmp, l.14332
	flw	f3, 0(tmp)	! line 28
	fadd	f1, f1, f3	! line 28
	fless	t1, f2, f1	! line 28
	bne	t1, zero, beq_else.20033	! line 28
	fadd	f1, f3, f1	! line 28
	mv	tmp, ra	! line 28
	fmv	f0, f1	! line 28
	subi	sp, sp, 24	! line 28
	sw	ra, 0(sp)	! line 28
	jal	ra, normalize.2484	! line 28
	lw	ra, 0(sp)	! line 28
	addi	sp, sp, 24	! line 28
	jal	%zero, beq_cont.20034	! line 28
beq_else.20033:
	fless	t1, f3, f1	! line 29-30
	bne	t1, zero, beq_else.20035	! line 29-30
	fmv	f0, f1	! line 30
	jal	%zero, beq_cont.20036	! line 29-30
beq_else.20035:
	fsub	f1, f1, f3	! line 29
	mv	tmp, ra	! line 29
	fmv	f0, f1	! line 29
	subi	sp, sp, 24	! line 29
	sw	ra, 0(sp)	! line 29
	jal	ra, normalize.2484	! line 29
	lw	ra, 0(sp)	! line 29
	addi	sp, sp, 24	! line 29
beq_cont.20036:
beq_cont.20034:
	jal	%zero, beq_cont.20032	! line 45
beq_else.20031:
	la	tmp, l.14332
	flw	f3, 0(tmp)	! line 29
	fless	t1, f3, f1	! line 29-30
	bne	t1, zero, beq_else.20037	! line 29-30
	fmv	f0, f1	! line 30
	jal	%zero, beq_cont.20038	! line 29-30
beq_else.20037:
	fsub	f1, f1, f3	! line 29
	fless	t1, f2, f1	! line 29
	bne	t1, zero, beq_else.20039	! line 29
	fadd	f1, f3, f1	! line 28
	mv	tmp, ra	! line 28
	fmv	f0, f1	! line 28
	subi	sp, sp, 24	! line 28
	sw	ra, 0(sp)	! line 28
	jal	ra, normalize.2484	! line 28
	lw	ra, 0(sp)	! line 28
	addi	sp, sp, 24	! line 28
	jal	%zero, beq_cont.20040	! line 29
beq_else.20039:
	fless	t1, f3, f1	! line 29-30
	bne	t1, zero, beq_else.20041	! line 29-30
	fmv	f0, f1	! line 30
	jal	%zero, beq_cont.20042	! line 29-30
beq_else.20041:
	fsub	f1, f1, f3	! line 29
	mv	tmp, ra	! line 29
	fmv	f0, f1	! line 29
	subi	sp, sp, 24	! line 29
	sw	ra, 0(sp)	! line 29
	jal	ra, normalize.2484	! line 29
	lw	ra, 0(sp)	! line 29
	addi	sp, sp, 24	! line 29
beq_cont.20042:
beq_cont.20040:
beq_cont.20038:
beq_cont.20032:
	flw	f1, -12(sp)	! line 498
	fless	t0, f0, f1	! line 498
	bne	t0, zero, beq_else.20043	! line 498
	fsub	f0, f0, f1	! line 41
	la	tmp, l.14372
	flw	f2, 0(tmp)	! line 37
	fless	t0, f0, f2	! line 41
	bne	t0, zero, beq_else.20045	! line 41
	fsub	f0, f1, f0	! line 37
	mv	tmp, ra	! line 37
	subi	sp, sp, 24	! line 37
	sw	ra, 0(sp)	! line 37
	jal	ra, sin_reduce_to_pi_quarter.2486	! line 37
	lw	ra, 0(sp)	! line 37
	addi	sp, sp, 24	! line 37
	jal	%zero, beq_cont.20046	! line 41
beq_else.20045:
	mv	tmp, ra	! line 38
	subi	sp, sp, 24	! line 38
	sw	ra, 0(sp)	! line 38
	jal	ra, sin_reduce_to_pi_quarter.2486	! line 38
	lw	ra, 0(sp)	! line 38
	addi	sp, sp, 24	! line 38
beq_cont.20046:
	fneg	f0, f0	! line 41
	jal	%zero, beq_cont.20044	! line 498
beq_else.20043:
	la	tmp, l.14372
	flw	f2, 0(tmp)	! line 37
	fless	t0, f0, f2	! line 37-38
	bne	t0, zero, beq_else.20047	! line 37-38
	fsub	f0, f1, f0	! line 37
	mv	tmp, ra	! line 37
	subi	sp, sp, 24	! line 37
	sw	ra, 0(sp)	! line 37
	jal	ra, sin_reduce_to_pi_quarter.2486	! line 37
	lw	ra, 0(sp)	! line 37
	addi	sp, sp, 24	! line 37
	jal	%zero, beq_cont.20048	! line 37-38
beq_else.20047:
	mv	tmp, ra	! line 38
	subi	sp, sp, 24	! line 38
	sw	ra, 0(sp)	! line 38
	jal	ra, sin_reduce_to_pi_quarter.2486	! line 38
	lw	ra, 0(sp)	! line 38
	addi	sp, sp, 24	! line 38
beq_cont.20048:
beq_cont.20044:
	lw	t0, -8(sp)	! line 499
	flw	f1, 4(t0)	! line 499
	la	tmp, l.14330
	flw	f2, 0(tmp)	! line 28
	fless	t1, f2, f1	! line 61
	fsw	f0, -20(sp)	! line 61
	bne	t1, zero, beq_else.20049	! line 61
	la	tmp, l.14332
	flw	f3, 0(tmp)	! line 28
	fadd	f1, f1, f3	! line 28
	fless	t1, f2, f1	! line 28
	bne	t1, zero, beq_else.20051	! line 28
	fadd	f1, f3, f1	! line 28
	mv	tmp, ra	! line 28
	fmv	f0, f1	! line 28
	subi	sp, sp, 24	! line 28
	sw	ra, 0(sp)	! line 28
	jal	ra, normalize.2484	! line 28
	lw	ra, 0(sp)	! line 28
	addi	sp, sp, 24	! line 28
	jal	%zero, beq_cont.20052	! line 28
beq_else.20051:
	fless	t1, f3, f1	! line 29-30
	bne	t1, zero, beq_else.20053	! line 29-30
	fmv	f0, f1	! line 30
	jal	%zero, beq_cont.20054	! line 29-30
beq_else.20053:
	fsub	f1, f1, f3	! line 29
	mv	tmp, ra	! line 29
	fmv	f0, f1	! line 29
	subi	sp, sp, 24	! line 29
	sw	ra, 0(sp)	! line 29
	jal	ra, normalize.2484	! line 29
	lw	ra, 0(sp)	! line 29
	addi	sp, sp, 24	! line 29
beq_cont.20054:
beq_cont.20052:
	jal	%zero, beq_cont.20050	! line 61
beq_else.20049:
	la	tmp, l.14332
	flw	f3, 0(tmp)	! line 29
	fless	t1, f3, f1	! line 29-30
	bne	t1, zero, beq_else.20055	! line 29-30
	fmv	f0, f1	! line 30
	jal	%zero, beq_cont.20056	! line 29-30
beq_else.20055:
	fsub	f1, f1, f3	! line 29
	fless	t1, f2, f1	! line 29
	bne	t1, zero, beq_else.20057	! line 29
	fadd	f1, f3, f1	! line 28
	mv	tmp, ra	! line 28
	fmv	f0, f1	! line 28
	subi	sp, sp, 24	! line 28
	sw	ra, 0(sp)	! line 28
	jal	ra, normalize.2484	! line 28
	lw	ra, 0(sp)	! line 28
	addi	sp, sp, 24	! line 28
	jal	%zero, beq_cont.20058	! line 29
beq_else.20057:
	fless	t1, f3, f1	! line 29-30
	bne	t1, zero, beq_else.20059	! line 29-30
	fmv	f0, f1	! line 30
	jal	%zero, beq_cont.20060	! line 29-30
beq_else.20059:
	fsub	f1, f1, f3	! line 29
	mv	tmp, ra	! line 29
	fmv	f0, f1	! line 29
	subi	sp, sp, 24	! line 29
	sw	ra, 0(sp)	! line 29
	jal	ra, normalize.2484	! line 29
	lw	ra, 0(sp)	! line 29
	addi	sp, sp, 24	! line 29
beq_cont.20060:
beq_cont.20058:
beq_cont.20056:
beq_cont.20050:
	flw	f1, -12(sp)	! line 499
	fless	t0, f0, f1	! line 499
	bne	t0, zero, beq_else.20061	! line 499
	fsub	f0, f0, f1	! line 57
	la	tmp, l.14372
	flw	f2, 0(tmp)	! line 53
	fless	t0, f0, f2	! line 57
	bne	t0, zero, beq_else.20063	! line 57
	fsub	f0, f1, f0	! line 53
	mv	tmp, ra	! line 53
	subi	sp, sp, 24	! line 53
	sw	ra, 0(sp)	! line 53
	jal	ra, cos_reduce_to_pi_quarter.2494	! line 53
	lw	ra, 0(sp)	! line 53
	addi	sp, sp, 24	! line 53
	fneg	f0, f0	! line 53
	jal	%zero, beq_cont.20064	! line 57
beq_else.20063:
	mv	tmp, ra	! line 54
	subi	sp, sp, 24	! line 54
	sw	ra, 0(sp)	! line 54
	jal	ra, cos_reduce_to_pi_quarter.2494	! line 54
	lw	ra, 0(sp)	! line 54
	addi	sp, sp, 24	! line 54
beq_cont.20064:
	fneg	f0, f0	! line 57
	jal	%zero, beq_cont.20062	! line 499
beq_else.20061:
	la	tmp, l.14372
	flw	f2, 0(tmp)	! line 53
	fless	t0, f0, f2	! line 53-54
	bne	t0, zero, beq_else.20065	! line 53-54
	fsub	f0, f1, f0	! line 53
	mv	tmp, ra	! line 53
	subi	sp, sp, 24	! line 53
	sw	ra, 0(sp)	! line 53
	jal	ra, cos_reduce_to_pi_quarter.2494	! line 53
	lw	ra, 0(sp)	! line 53
	addi	sp, sp, 24	! line 53
	fneg	f0, f0	! line 53
	jal	%zero, beq_cont.20066	! line 53-54
beq_else.20065:
	mv	tmp, ra	! line 54
	subi	sp, sp, 24	! line 54
	sw	ra, 0(sp)	! line 54
	jal	ra, cos_reduce_to_pi_quarter.2494	! line 54
	lw	ra, 0(sp)	! line 54
	addi	sp, sp, 24	! line 54
beq_cont.20066:
beq_cont.20062:
	lw	t0, -8(sp)	! line 500
	flw	f1, 4(t0)	! line 500
	la	tmp, l.14330
	flw	f2, 0(tmp)	! line 28
	fless	t1, f2, f1	! line 45
	fsw	f0, -24(sp)	! line 45
	bne	t1, zero, beq_else.20067	! line 45
	la	tmp, l.14332
	flw	f3, 0(tmp)	! line 28
	fadd	f1, f1, f3	! line 28
	fless	t1, f2, f1	! line 28
	bne	t1, zero, beq_else.20069	! line 28
	fadd	f1, f3, f1	! line 28
	mv	tmp, ra	! line 28
	fmv	f0, f1	! line 28
	subi	sp, sp, 32	! line 28
	sw	ra, 0(sp)	! line 28
	jal	ra, normalize.2484	! line 28
	lw	ra, 0(sp)	! line 28
	addi	sp, sp, 32	! line 28
	jal	%zero, beq_cont.20070	! line 28
beq_else.20069:
	fless	t1, f3, f1	! line 29-30
	bne	t1, zero, beq_else.20071	! line 29-30
	fmv	f0, f1	! line 30
	jal	%zero, beq_cont.20072	! line 29-30
beq_else.20071:
	fsub	f1, f1, f3	! line 29
	mv	tmp, ra	! line 29
	fmv	f0, f1	! line 29
	subi	sp, sp, 32	! line 29
	sw	ra, 0(sp)	! line 29
	jal	ra, normalize.2484	! line 29
	lw	ra, 0(sp)	! line 29
	addi	sp, sp, 32	! line 29
beq_cont.20072:
beq_cont.20070:
	jal	%zero, beq_cont.20068	! line 45
beq_else.20067:
	la	tmp, l.14332
	flw	f3, 0(tmp)	! line 29
	fless	t1, f3, f1	! line 29-30
	bne	t1, zero, beq_else.20073	! line 29-30
	fmv	f0, f1	! line 30
	jal	%zero, beq_cont.20074	! line 29-30
beq_else.20073:
	fsub	f1, f1, f3	! line 29
	fless	t1, f2, f1	! line 29
	bne	t1, zero, beq_else.20075	! line 29
	fadd	f1, f3, f1	! line 28
	mv	tmp, ra	! line 28
	fmv	f0, f1	! line 28
	subi	sp, sp, 32	! line 28
	sw	ra, 0(sp)	! line 28
	jal	ra, normalize.2484	! line 28
	lw	ra, 0(sp)	! line 28
	addi	sp, sp, 32	! line 28
	jal	%zero, beq_cont.20076	! line 29
beq_else.20075:
	fless	t1, f3, f1	! line 29-30
	bne	t1, zero, beq_else.20077	! line 29-30
	fmv	f0, f1	! line 30
	jal	%zero, beq_cont.20078	! line 29-30
beq_else.20077:
	fsub	f1, f1, f3	! line 29
	mv	tmp, ra	! line 29
	fmv	f0, f1	! line 29
	subi	sp, sp, 32	! line 29
	sw	ra, 0(sp)	! line 29
	jal	ra, normalize.2484	! line 29
	lw	ra, 0(sp)	! line 29
	addi	sp, sp, 32	! line 29
beq_cont.20078:
beq_cont.20076:
beq_cont.20074:
beq_cont.20068:
	flw	f1, -12(sp)	! line 500
	fless	t0, f0, f1	! line 500
	bne	t0, zero, beq_else.20079	! line 500
	fsub	f0, f0, f1	! line 41
	la	tmp, l.14372
	flw	f2, 0(tmp)	! line 37
	fless	t0, f0, f2	! line 41
	bne	t0, zero, beq_else.20081	! line 41
	fsub	f0, f1, f0	! line 37
	mv	tmp, ra	! line 37
	subi	sp, sp, 32	! line 37
	sw	ra, 0(sp)	! line 37
	jal	ra, sin_reduce_to_pi_quarter.2486	! line 37
	lw	ra, 0(sp)	! line 37
	addi	sp, sp, 32	! line 37
	jal	%zero, beq_cont.20082	! line 41
beq_else.20081:
	mv	tmp, ra	! line 38
	subi	sp, sp, 32	! line 38
	sw	ra, 0(sp)	! line 38
	jal	ra, sin_reduce_to_pi_quarter.2486	! line 38
	lw	ra, 0(sp)	! line 38
	addi	sp, sp, 32	! line 38
beq_cont.20082:
	fneg	f0, f0	! line 41
	jal	%zero, beq_cont.20080	! line 500
beq_else.20079:
	la	tmp, l.14372
	flw	f2, 0(tmp)	! line 37
	fless	t0, f0, f2	! line 37-38
	bne	t0, zero, beq_else.20083	! line 37-38
	fsub	f0, f1, f0	! line 37
	mv	tmp, ra	! line 37
	subi	sp, sp, 32	! line 37
	sw	ra, 0(sp)	! line 37
	jal	ra, sin_reduce_to_pi_quarter.2486	! line 37
	lw	ra, 0(sp)	! line 37
	addi	sp, sp, 32	! line 37
	jal	%zero, beq_cont.20084	! line 37-38
beq_else.20083:
	mv	tmp, ra	! line 38
	subi	sp, sp, 32	! line 38
	sw	ra, 0(sp)	! line 38
	jal	ra, sin_reduce_to_pi_quarter.2486	! line 38
	lw	ra, 0(sp)	! line 38
	addi	sp, sp, 32	! line 38
beq_cont.20084:
beq_cont.20080:
	lw	t0, -8(sp)	! line 501
	flw	f1, 8(t0)	! line 501
	la	tmp, l.14330
	flw	f2, 0(tmp)	! line 28
	fless	t1, f2, f1	! line 61
	fsw	f0, -28(sp)	! line 61
	bne	t1, zero, beq_else.20085	! line 61
	la	tmp, l.14332
	flw	f3, 0(tmp)	! line 28
	fadd	f1, f1, f3	! line 28
	fless	t1, f2, f1	! line 28
	bne	t1, zero, beq_else.20087	! line 28
	fadd	f1, f3, f1	! line 28
	mv	tmp, ra	! line 28
	fmv	f0, f1	! line 28
	subi	sp, sp, 32	! line 28
	sw	ra, 0(sp)	! line 28
	jal	ra, normalize.2484	! line 28
	lw	ra, 0(sp)	! line 28
	addi	sp, sp, 32	! line 28
	jal	%zero, beq_cont.20088	! line 28
beq_else.20087:
	fless	t1, f3, f1	! line 29-30
	bne	t1, zero, beq_else.20089	! line 29-30
	fmv	f0, f1	! line 30
	jal	%zero, beq_cont.20090	! line 29-30
beq_else.20089:
	fsub	f1, f1, f3	! line 29
	mv	tmp, ra	! line 29
	fmv	f0, f1	! line 29
	subi	sp, sp, 32	! line 29
	sw	ra, 0(sp)	! line 29
	jal	ra, normalize.2484	! line 29
	lw	ra, 0(sp)	! line 29
	addi	sp, sp, 32	! line 29
beq_cont.20090:
beq_cont.20088:
	jal	%zero, beq_cont.20086	! line 61
beq_else.20085:
	la	tmp, l.14332
	flw	f3, 0(tmp)	! line 29
	fless	t1, f3, f1	! line 29-30
	bne	t1, zero, beq_else.20091	! line 29-30
	fmv	f0, f1	! line 30
	jal	%zero, beq_cont.20092	! line 29-30
beq_else.20091:
	fsub	f1, f1, f3	! line 29
	fless	t1, f2, f1	! line 29
	bne	t1, zero, beq_else.20093	! line 29
	fadd	f1, f3, f1	! line 28
	mv	tmp, ra	! line 28
	fmv	f0, f1	! line 28
	subi	sp, sp, 32	! line 28
	sw	ra, 0(sp)	! line 28
	jal	ra, normalize.2484	! line 28
	lw	ra, 0(sp)	! line 28
	addi	sp, sp, 32	! line 28
	jal	%zero, beq_cont.20094	! line 29
beq_else.20093:
	fless	t1, f3, f1	! line 29-30
	bne	t1, zero, beq_else.20095	! line 29-30
	fmv	f0, f1	! line 30
	jal	%zero, beq_cont.20096	! line 29-30
beq_else.20095:
	fsub	f1, f1, f3	! line 29
	mv	tmp, ra	! line 29
	fmv	f0, f1	! line 29
	subi	sp, sp, 32	! line 29
	sw	ra, 0(sp)	! line 29
	jal	ra, normalize.2484	! line 29
	lw	ra, 0(sp)	! line 29
	addi	sp, sp, 32	! line 29
beq_cont.20096:
beq_cont.20094:
beq_cont.20092:
beq_cont.20086:
	flw	f1, -12(sp)	! line 501
	fless	t0, f0, f1	! line 501
	bne	t0, zero, beq_else.20097	! line 501
	fsub	f0, f0, f1	! line 57
	la	tmp, l.14372
	flw	f2, 0(tmp)	! line 53
	fless	t0, f0, f2	! line 57
	bne	t0, zero, beq_else.20099	! line 57
	fsub	f0, f1, f0	! line 53
	mv	tmp, ra	! line 53
	subi	sp, sp, 32	! line 53
	sw	ra, 0(sp)	! line 53
	jal	ra, cos_reduce_to_pi_quarter.2494	! line 53
	lw	ra, 0(sp)	! line 53
	addi	sp, sp, 32	! line 53
	fneg	f0, f0	! line 53
	jal	%zero, beq_cont.20100	! line 57
beq_else.20099:
	mv	tmp, ra	! line 54
	subi	sp, sp, 32	! line 54
	sw	ra, 0(sp)	! line 54
	jal	ra, cos_reduce_to_pi_quarter.2494	! line 54
	lw	ra, 0(sp)	! line 54
	addi	sp, sp, 32	! line 54
beq_cont.20100:
	fneg	f0, f0	! line 57
	jal	%zero, beq_cont.20098	! line 501
beq_else.20097:
	la	tmp, l.14372
	flw	f2, 0(tmp)	! line 53
	fless	t0, f0, f2	! line 53-54
	bne	t0, zero, beq_else.20101	! line 53-54
	fsub	f0, f1, f0	! line 53
	mv	tmp, ra	! line 53
	subi	sp, sp, 32	! line 53
	sw	ra, 0(sp)	! line 53
	jal	ra, cos_reduce_to_pi_quarter.2494	! line 53
	lw	ra, 0(sp)	! line 53
	addi	sp, sp, 32	! line 53
	fneg	f0, f0	! line 53
	jal	%zero, beq_cont.20102	! line 53-54
beq_else.20101:
	mv	tmp, ra	! line 54
	subi	sp, sp, 32	! line 54
	sw	ra, 0(sp)	! line 54
	jal	ra, cos_reduce_to_pi_quarter.2494	! line 54
	lw	ra, 0(sp)	! line 54
	addi	sp, sp, 32	! line 54
beq_cont.20102:
beq_cont.20098:
	lw	t0, -8(sp)	! line 502
	flw	f1, 8(t0)	! line 502
	la	tmp, l.14330
	flw	f2, 0(tmp)	! line 28
	fless	t1, f2, f1	! line 45
	fsw	f0, -32(sp)	! line 45
	bne	t1, zero, beq_else.20103	! line 45
	la	tmp, l.14332
	flw	f3, 0(tmp)	! line 28
	fadd	f1, f1, f3	! line 28
	fless	t1, f2, f1	! line 28
	bne	t1, zero, beq_else.20105	! line 28
	fadd	f1, f3, f1	! line 28
	mv	tmp, ra	! line 28
	fmv	f0, f1	! line 28
	subi	sp, sp, 40	! line 28
	sw	ra, 0(sp)	! line 28
	jal	ra, normalize.2484	! line 28
	lw	ra, 0(sp)	! line 28
	addi	sp, sp, 40	! line 28
	jal	%zero, beq_cont.20106	! line 28
beq_else.20105:
	fless	t1, f3, f1	! line 29-30
	bne	t1, zero, beq_else.20107	! line 29-30
	fmv	f0, f1	! line 30
	jal	%zero, beq_cont.20108	! line 29-30
beq_else.20107:
	fsub	f1, f1, f3	! line 29
	mv	tmp, ra	! line 29
	fmv	f0, f1	! line 29
	subi	sp, sp, 40	! line 29
	sw	ra, 0(sp)	! line 29
	jal	ra, normalize.2484	! line 29
	lw	ra, 0(sp)	! line 29
	addi	sp, sp, 40	! line 29
beq_cont.20108:
beq_cont.20106:
	jal	%zero, beq_cont.20104	! line 45
beq_else.20103:
	la	tmp, l.14332
	flw	f3, 0(tmp)	! line 29
	fless	t1, f3, f1	! line 29-30
	bne	t1, zero, beq_else.20109	! line 29-30
	fmv	f0, f1	! line 30
	jal	%zero, beq_cont.20110	! line 29-30
beq_else.20109:
	fsub	f1, f1, f3	! line 29
	fless	t1, f2, f1	! line 29
	bne	t1, zero, beq_else.20111	! line 29
	fadd	f1, f3, f1	! line 28
	mv	tmp, ra	! line 28
	fmv	f0, f1	! line 28
	subi	sp, sp, 40	! line 28
	sw	ra, 0(sp)	! line 28
	jal	ra, normalize.2484	! line 28
	lw	ra, 0(sp)	! line 28
	addi	sp, sp, 40	! line 28
	jal	%zero, beq_cont.20112	! line 29
beq_else.20111:
	fless	t1, f3, f1	! line 29-30
	bne	t1, zero, beq_else.20113	! line 29-30
	fmv	f0, f1	! line 30
	jal	%zero, beq_cont.20114	! line 29-30
beq_else.20113:
	fsub	f1, f1, f3	! line 29
	mv	tmp, ra	! line 29
	fmv	f0, f1	! line 29
	subi	sp, sp, 40	! line 29
	sw	ra, 0(sp)	! line 29
	jal	ra, normalize.2484	! line 29
	lw	ra, 0(sp)	! line 29
	addi	sp, sp, 40	! line 29
beq_cont.20114:
beq_cont.20112:
beq_cont.20110:
beq_cont.20104:
	flw	f1, -12(sp)	! line 502
	fless	t0, f0, f1	! line 502
	bne	t0, zero, beq_else.20115	! line 502
	fsub	f0, f0, f1	! line 41
	la	tmp, l.14372
	flw	f2, 0(tmp)	! line 37
	fless	t0, f0, f2	! line 41
	bne	t0, zero, beq_else.20117	! line 41
	fsub	f0, f1, f0	! line 37
	mv	tmp, ra	! line 37
	subi	sp, sp, 40	! line 37
	sw	ra, 0(sp)	! line 37
	jal	ra, sin_reduce_to_pi_quarter.2486	! line 37
	lw	ra, 0(sp)	! line 37
	addi	sp, sp, 40	! line 37
	jal	%zero, beq_cont.20118	! line 41
beq_else.20117:
	mv	tmp, ra	! line 38
	subi	sp, sp, 40	! line 38
	sw	ra, 0(sp)	! line 38
	jal	ra, sin_reduce_to_pi_quarter.2486	! line 38
	lw	ra, 0(sp)	! line 38
	addi	sp, sp, 40	! line 38
beq_cont.20118:
	fneg	f0, f0	! line 41
	jal	%zero, beq_cont.20116	! line 502
beq_else.20115:
	la	tmp, l.14372
	flw	f2, 0(tmp)	! line 37
	fless	t0, f0, f2	! line 37-38
	bne	t0, zero, beq_else.20119	! line 37-38
	fsub	f0, f1, f0	! line 37
	mv	tmp, ra	! line 37
	subi	sp, sp, 40	! line 37
	sw	ra, 0(sp)	! line 37
	jal	ra, sin_reduce_to_pi_quarter.2486	! line 37
	lw	ra, 0(sp)	! line 37
	addi	sp, sp, 40	! line 37
	jal	%zero, beq_cont.20120	! line 37-38
beq_else.20119:
	mv	tmp, ra	! line 38
	subi	sp, sp, 40	! line 38
	sw	ra, 0(sp)	! line 38
	jal	ra, sin_reduce_to_pi_quarter.2486	! line 38
	lw	ra, 0(sp)	! line 38
	addi	sp, sp, 40	! line 38
beq_cont.20120:
beq_cont.20116:
	flw	f1, -32(sp)	! line 504
	flw	f2, -24(sp)	! line 504
	fmul	f3, f2, f1	! line 504
	flw	f4, -28(sp)	! line 505
	flw	f5, -20(sp)	! line 505
	fmul	f6, f5, f4	! line 505
	fmul	f7, f6, f1	! line 505
	flw	f8, -16(sp)	! line 505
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
	lw	t0, -4(sp)	! line 517
	flw	f5, 0(t0)	! line 517
	flw	f8, 4(t0)	! line 518
	flw	f9, 8(t0)	! line 519
	fsqr	f12, f3	! line 524
	fmul	f12, f12, f5	! line 524
	fsqr	f13, f11	! line 524
	fmul	f13, f13, f8	! line 524
	fadd	f12, f12, f13	! line 524
	fsqr	f13, f1	! line 524
	fmul	f13, f13, f9	! line 524
	fadd	f12, f12, f13	! line 524
	fsw	f12, 0(t0)	! line 524
	fsqr	f12, f7	! line 525
	fmul	f12, f12, f5	! line 525
	fsqr	f13, f6	! line 525
	fmul	f13, f13, f8	! line 525
	fadd	f12, f12, f13	! line 525
	fsqr	f13, f4	! line 525
	fmul	f13, f13, f9	! line 525
	fadd	f12, f12, f13	! line 525
	fsw	f12, 4(t0)	! line 525
	fsqr	f12, f10	! line 526
	fmul	f12, f12, f5	! line 526
	fsqr	f13, f0	! line 526
	fmul	f13, f13, f8	! line 526
	fadd	f12, f12, f13	! line 526
	fsqr	f13, f2	! line 526
	fmul	f13, f13, f9	! line 526
	fadd	f12, f12, f13	! line 526
	fsw	f12, 8(t0)	! line 526
	la	tmp, l.14374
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
	lw	t0, -8(sp)	! line 529
	fsw	f12, 0(t0)	! line 529
	la	tmp, l.14374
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
	fsw	f0, 4(t0)	! line 530
	la	tmp, l.14374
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
	fsw	f0, 8(t0)	! line 531
	ret
read_nth_object.2664:
	lw	t1, 8(t6)	! line 0
	lw	t2, 4(t6)	! line 0
	read_int t3	! line 538
	li	t4, -1	! line 539
	bne	t3, t4, beq_else.20122	! line 539-615
	li	t0, 0	! line 615
	ret
beq_else.20122:
	read_int t4	! line 541
	read_int t5	! line 542
	read_int t6	! line 543
	li	s0, 3	! line 545
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 545
	sw	t1, -4(sp)	! line 545
	sw	t2, -8(sp)	! line 545
	sw	t0, -12(sp)	! line 545
	sw	t3, -16(sp)	! line 545
	sw	t5, -20(sp)	! line 545
	sw	t4, -24(sp)	! line 545
	sw	t6, -28(sp)	! line 545
	mv	tmp, ra	! line 545
	mv	t0, s0	! line 545
	subi	sp, sp, 32	! line 545
	sw	ra, 0(sp)	! line 545
	jal	ra, min_caml_create_float_array	! line 545
	lw	ra, 0(sp)	! line 545
	addi	sp, sp, 32	! line 545
	read_float f0	! line 546
	fsw	f0, 0(t0)	! line 546
	read_float f0	! line 547
	fsw	f0, 4(t0)	! line 547
	read_float f0	! line 548
	fsw	f0, 8(t0)	! line 548
	li	t1, 3	! line 550
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 550
	sw	t0, -32(sp)	! line 550
	mv	tmp, ra	! line 550
	mv	t0, t1	! line 550
	subi	sp, sp, 40	! line 550
	sw	ra, 0(sp)	! line 550
	jal	ra, min_caml_create_float_array	! line 550
	lw	ra, 0(sp)	! line 550
	addi	sp, sp, 40	! line 550
	read_float f0	! line 551
	fsw	f0, 0(t0)	! line 551
	read_float f0	! line 552
	fsw	f0, 4(t0)	! line 552
	read_float f0	! line 553
	fsw	f0, 8(t0)	! line 553
	read_float f0	! line 555
	fisneg	t1, f0	! line 555
	li	t2, 2	! line 557
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 557
	sw	t0, -36(sp)	! line 557
	sw	t1, -40(sp)	! line 557
	mv	tmp, ra	! line 557
	mv	t0, t2	! line 557
	subi	sp, sp, 48	! line 557
	sw	ra, 0(sp)	! line 557
	jal	ra, min_caml_create_float_array	! line 557
	lw	ra, 0(sp)	! line 557
	addi	sp, sp, 48	! line 557
	read_float f0	! line 558
	fsw	f0, 0(t0)	! line 558
	read_float f0	! line 559
	fsw	f0, 4(t0)	! line 559
	li	t1, 3	! line 561
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 561
	sw	t0, -44(sp)	! line 561
	mv	tmp, ra	! line 561
	mv	t0, t1	! line 561
	subi	sp, sp, 48	! line 561
	sw	ra, 0(sp)	! line 561
	jal	ra, min_caml_create_float_array	! line 561
	lw	ra, 0(sp)	! line 561
	addi	sp, sp, 48	! line 561
	read_float f0	! line 562
	fsw	f0, 0(t0)	! line 562
	read_float f0	! line 563
	fsw	f0, 4(t0)	! line 563
	read_float f0	! line 564
	fsw	f0, 8(t0)	! line 564
	li	t1, 3	! line 566
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 566
	sw	t0, -48(sp)	! line 566
	mv	tmp, ra	! line 566
	mv	t0, t1	! line 566
	subi	sp, sp, 56	! line 566
	sw	ra, 0(sp)	! line 566
	jal	ra, min_caml_create_float_array	! line 566
	lw	ra, 0(sp)	! line 566
	addi	sp, sp, 56	! line 566
	lw	t1, -28(sp)	! line 567-573
	bne	t1, zero, beq_else.20123	! line 567-573
	jal	%zero, beq_cont.20124	! line 567-573
beq_else.20123:
	read_float f0	! line 569
	la	tmp, l.14461
	flw	f1, 0(tmp)	! line 436
	fmul	f0, f0, f1	! line 569
	fsw	f0, 0(t0)	! line 569
	read_float f0	! line 570
	la	tmp, l.14461
	flw	f1, 0(tmp)	! line 436
	fmul	f0, f0, f1	! line 570
	fsw	f0, 4(t0)	! line 570
	read_float f0	! line 571
	la	tmp, l.14461
	flw	f1, 0(tmp)	! line 436
	fmul	f0, f0, f1	! line 571
	fsw	f0, 8(t0)	! line 571
beq_cont.20124:
	li	t2, 2	! line 578
	lw	t3, -24(sp)	! line 578
	bne	t3, t2, beq_else.20125	! line 578
	li	t2, 1	! line 578
	jal	%zero, beq_cont.20126	! line 578
beq_else.20125:
	lw	t2, -40(sp)	! line 578
beq_cont.20126:
	li	t4, 4	! line 579
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 579
	sw	t2, -52(sp)	! line 579
	sw	t0, -56(sp)	! line 579
	mv	tmp, ra	! line 579
	mv	t0, t4	! line 579
	subi	sp, sp, 64	! line 579
	sw	ra, 0(sp)	! line 579
	jal	ra, min_caml_create_float_array	! line 579
	lw	ra, 0(sp)	! line 579
	addi	sp, sp, 64	! line 579
	mv	t1, hp	! line 582-588
	addi	hp, hp, 48	! line 582-588
	sw	t0, 40(t1)	! line 582-588
	lw	t0, -56(sp)	! line 582-588
	sw	t0, 36(t1)	! line 582-588
	lw	t2, -48(sp)	! line 582-588
	sw	t2, 32(t1)	! line 582-588
	lw	t2, -44(sp)	! line 582-588
	sw	t2, 28(t1)	! line 582-588
	lw	t2, -52(sp)	! line 582-588
	sw	t2, 24(t1)	! line 582-588
	lw	t2, -36(sp)	! line 582-588
	sw	t2, 20(t1)	! line 582-588
	lw	t2, -32(sp)	! line 582-588
	sw	t2, 16(t1)	! line 582-588
	lw	t3, -28(sp)	! line 582-588
	sw	t3, 12(t1)	! line 582-588
	lw	t4, -20(sp)	! line 582-588
	sw	t4, 8(t1)	! line 582-588
	lw	t4, -24(sp)	! line 582-588
	sw	t4, 4(t1)	! line 582-588
	lw	t5, -16(sp)	! line 582-588
	sw	t5, 0(t1)	! line 582-588
	lw	t5, -12(sp)	! line 590
	slli	t5, t5, 2	! line 590
	lw	t6, -8(sp)	! line 590
	add	t5, t6, t5	! line 590
	sw	t1, 0(t5)	! line 590
	li	t1, 3	! line 592
	bne	t4, t1, beq_else.20127	! line 592-605
	flw	f0, 0(t2)	! line 595
	fiszero	t1, f0	! line 596
	bne	t1, zero, beq_else.20129	! line 596
	fiszero	t1, f0	! line 20
	bne	t1, zero, beq_else.20131	! line 596
	fispos	t1, f0	! line 21
	bne	t1, zero, beq_else.20133	! line 21-22
	la	tmp, l.14449
	flw	f1, 0(tmp)	! line 22
	jal	%zero, beq_cont.20134	! line 21-22
beq_else.20133:
	la	tmp, l.14373
	flw	f1, 0(tmp)	! line 21
beq_cont.20134:
	jal	%zero, beq_cont.20132	! line 596
beq_else.20131:
	la	tmp, l.14330
	flw	f1, 0(tmp)	! line 20
beq_cont.20132:
	fsqr	f0, f0	! line 596
	finv	f0, f0	! line 596
	fmul	f0, f1, f0	! line 596
	jal	%zero, beq_cont.20130	! line 596
beq_else.20129:
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 596
beq_cont.20130:
	fsw	f0, 0(t2)	! line 596
	flw	f0, 4(t2)	! line 597
	fiszero	t1, f0	! line 598
	bne	t1, zero, beq_else.20135	! line 598
	fiszero	t1, f0	! line 20
	bne	t1, zero, beq_else.20137	! line 598
	fispos	t1, f0	! line 21
	bne	t1, zero, beq_else.20139	! line 21-22
	la	tmp, l.14449
	flw	f1, 0(tmp)	! line 22
	jal	%zero, beq_cont.20140	! line 21-22
beq_else.20139:
	la	tmp, l.14373
	flw	f1, 0(tmp)	! line 21
beq_cont.20140:
	jal	%zero, beq_cont.20138	! line 598
beq_else.20137:
	la	tmp, l.14330
	flw	f1, 0(tmp)	! line 20
beq_cont.20138:
	fsqr	f0, f0	! line 598
	finv	f0, f0	! line 598
	fmul	f0, f1, f0	! line 598
	jal	%zero, beq_cont.20136	! line 598
beq_else.20135:
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 598
beq_cont.20136:
	fsw	f0, 4(t2)	! line 598
	flw	f0, 8(t2)	! line 599
	fiszero	t1, f0	! line 600
	bne	t1, zero, beq_else.20141	! line 600
	fiszero	t1, f0	! line 20
	bne	t1, zero, beq_else.20143	! line 600
	fispos	t1, f0	! line 21
	bne	t1, zero, beq_else.20145	! line 21-22
	la	tmp, l.14449
	flw	f1, 0(tmp)	! line 22
	jal	%zero, beq_cont.20146	! line 21-22
beq_else.20145:
	la	tmp, l.14373
	flw	f1, 0(tmp)	! line 21
beq_cont.20146:
	jal	%zero, beq_cont.20144	! line 600
beq_else.20143:
	la	tmp, l.14330
	flw	f1, 0(tmp)	! line 20
beq_cont.20144:
	fsqr	f0, f0	! line 600
	finv	f0, f0	! line 600
	fmul	f0, f1, f0	! line 600
	jal	%zero, beq_cont.20142	! line 600
beq_else.20141:
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 600
beq_cont.20142:
	fsw	f0, 8(t2)	! line 600
	jal	%zero, beq_cont.20128	! line 592-605
beq_else.20127:
	li	t1, 2	! line 602
	bne	t4, t1, beq_else.20147	! line 602-605
	lw	t1, -40(sp)	! line 604
	xori	t1, t1, 1	! line 604
	mv	tmp, ra	! line 604
	mv	t0, t2	! line 604
	subi	sp, sp, 64	! line 604
	sw	ra, 0(sp)	! line 604
	jal	ra, vecunit_sgn.2559	! line 604
	lw	ra, 0(sp)	! line 604
	addi	sp, sp, 64	! line 604
	jal	%zero, beq_cont.20148	! line 602-605
beq_else.20147:
beq_cont.20148:
beq_cont.20128:
	lw	t0, -28(sp)	! line 608-610
	bne	t0, zero, beq_else.20149	! line 608-610
	jal	%zero, beq_cont.20150	! line 608-610
beq_else.20149:
	lw	t0, -32(sp)	! line 609
	lw	t1, -56(sp)	! line 609
	lw	t6, -4(sp)	! line 609
	subi	sp, sp, 64	! line 609
	sw	ra, 0(sp)	! line 609
	lw	tmp, 0(t6)	! line 609
	jalr	ra, tmp, 0	! line 609
	lw	ra, 0(sp)	! line 609
	addi	sp, sp, 64	! line 609
beq_cont.20150:
	li	t0, 1	! line 612
	ret
read_object.2666:
	lw	t1, 8(t6)	! line 0
	lw	t2, 4(t6)	! line 0
	li	t3, 60	! line 620
	blt	t0, t3, bge_else.20151	! line 620-625
	ret
bge_else.20151:
	sw	t6, -4(sp)	! line 621
	sw	t1, -8(sp)	! line 621
	sw	t2, -12(sp)	! line 621
	sw	t0, -16(sp)	! line 621
	mv	t6, t1	! line 621
	subi	sp, sp, 24	! line 621
	sw	ra, 0(sp)	! line 621
	lw	tmp, 0(t6)	! line 621
	jalr	ra, tmp, 0	! line 621
	lw	ra, 0(sp)	! line 621
	addi	sp, sp, 24	! line 621
	bne	t0, zero, beq_else.20153	! line 621-624
	lw	t0, -12(sp)	! line 624
	lw	t1, -16(sp)	! line 624
	sw	t1, 0(t0)	! line 624
	ret
beq_else.20153:
	lw	t0, -16(sp)	! line 622
	addi	t0, t0, 1	! line 622
	li	t1, 60	! line 620
	blt	t0, t1, bge_else.20155	! line 620-625
	ret
bge_else.20155:
	lw	t6, -8(sp)	! line 621
	sw	t0, -20(sp)	! line 621
	subi	sp, sp, 24	! line 621
	sw	ra, 0(sp)	! line 621
	lw	tmp, 0(t6)	! line 621
	jalr	ra, tmp, 0	! line 621
	lw	ra, 0(sp)	! line 621
	addi	sp, sp, 24	! line 621
	bne	t0, zero, beq_else.20157	! line 621-624
	lw	t0, -12(sp)	! line 624
	lw	t1, -20(sp)	! line 624
	sw	t1, 0(t0)	! line 624
	ret
beq_else.20157:
	lw	t0, -20(sp)	! line 622
	addi	t0, t0, 1	! line 622
	li	t1, 60	! line 620
	blt	t0, t1, bge_else.20159	! line 620-625
	ret
bge_else.20159:
	lw	t6, -8(sp)	! line 621
	sw	t0, -24(sp)	! line 621
	subi	sp, sp, 32	! line 621
	sw	ra, 0(sp)	! line 621
	lw	tmp, 0(t6)	! line 621
	jalr	ra, tmp, 0	! line 621
	lw	ra, 0(sp)	! line 621
	addi	sp, sp, 32	! line 621
	bne	t0, zero, beq_else.20161	! line 621-624
	lw	t0, -12(sp)	! line 624
	lw	t1, -24(sp)	! line 624
	sw	t1, 0(t0)	! line 624
	ret
beq_else.20161:
	lw	t0, -24(sp)	! line 622
	addi	t0, t0, 1	! line 622
	li	t1, 60	! line 620
	blt	t0, t1, bge_else.20163	! line 620-625
	ret
bge_else.20163:
	lw	t6, -8(sp)	! line 621
	sw	t0, -28(sp)	! line 621
	subi	sp, sp, 32	! line 621
	sw	ra, 0(sp)	! line 621
	lw	tmp, 0(t6)	! line 621
	jalr	ra, tmp, 0	! line 621
	lw	ra, 0(sp)	! line 621
	addi	sp, sp, 32	! line 621
	bne	t0, zero, beq_else.20165	! line 621-624
	lw	t0, -12(sp)	! line 624
	lw	t1, -28(sp)	! line 624
	sw	t1, 0(t0)	! line 624
	ret
beq_else.20165:
	lw	t0, -28(sp)	! line 622
	addi	t0, t0, 1	! line 622
	lw	t6, -4(sp)	! line 622
	lw	tmp, 0(t6)	! line 622
	jalr	%zero, tmp, 0	! line 622
read_net_item.2670:
	read_int t1	! line 636
	li	t2, -1	! line 637
	bne	t1, t2, beq_else.20167	! line 637-640
	addi	t0, t0, 1	! line 637
	mv	t1, t2	! line 637
	jal	%zero, 	min_caml_create_array	! line 637
beq_else.20167:
	addi	t2, t0, 1	! line 639
	read_int t3	! line 636
	li	t4, -1	! line 637
	sw	t1, -4(sp)	! line 639
	sw	t0, -8(sp)	! line 639
	bne	t3, t4, beq_else.20168	! line 639
	addi	t2, t2, 1	! line 637
	mv	tmp, ra	! line 637
	mv	t1, t4	! line 637
	mv	t0, t2	! line 637
	subi	sp, sp, 16	! line 637
	sw	ra, 0(sp)	! line 637
	jal	ra, min_caml_create_array	! line 637
	lw	ra, 0(sp)	! line 637
	addi	sp, sp, 16	! line 637
	jal	%zero, beq_cont.20169	! line 639
beq_else.20168:
	addi	t4, t2, 1	! line 639
	read_int t5	! line 636
	li	t6, -1	! line 637
	sw	t3, -12(sp)	! line 639
	sw	t2, -16(sp)	! line 639
	bne	t5, t6, beq_else.20170	! line 639
	addi	t4, t4, 1	! line 637
	mv	tmp, ra	! line 637
	mv	t1, t6	! line 637
	mv	t0, t4	! line 637
	subi	sp, sp, 24	! line 637
	sw	ra, 0(sp)	! line 637
	jal	ra, min_caml_create_array	! line 637
	lw	ra, 0(sp)	! line 637
	addi	sp, sp, 24	! line 637
	jal	%zero, beq_cont.20171	! line 639
beq_else.20170:
	addi	t6, t4, 1	! line 639
	read_int s0	! line 636
	li	s1, -1	! line 637
	sw	t5, -20(sp)	! line 639
	sw	t4, -24(sp)	! line 639
	bne	s0, s1, beq_else.20172	! line 639
	addi	t6, t6, 1	! line 637
	mv	tmp, ra	! line 637
	mv	t1, s1	! line 637
	mv	t0, t6	! line 637
	subi	sp, sp, 32	! line 637
	sw	ra, 0(sp)	! line 637
	jal	ra, min_caml_create_array	! line 637
	lw	ra, 0(sp)	! line 637
	addi	sp, sp, 32	! line 637
	jal	%zero, beq_cont.20173	! line 639
beq_else.20172:
	addi	s1, t6, 1	! line 639
	sw	s0, -28(sp)	! line 639
	sw	t6, -32(sp)	! line 639
	mv	tmp, ra	! line 639
	mv	t0, s1	! line 639
	subi	sp, sp, 40	! line 639
	sw	ra, 0(sp)	! line 639
	jal	ra, read_net_item.2670	! line 639
	lw	ra, 0(sp)	! line 639
	addi	sp, sp, 40	! line 639
	lw	t1, -32(sp)	! line 640
	slli	t1, t1, 2	! line 640
	add	t1, t0, t1	! line 640
	lw	t2, -28(sp)	! line 640
	sw	t2, 0(t1)	! line 640
beq_cont.20173:
	lw	t1, -24(sp)	! line 640
	slli	t1, t1, 2	! line 640
	add	t1, t0, t1	! line 640
	lw	t2, -20(sp)	! line 640
	sw	t2, 0(t1)	! line 640
beq_cont.20171:
	lw	t1, -16(sp)	! line 640
	slli	t1, t1, 2	! line 640
	add	t1, t0, t1	! line 640
	lw	t2, -12(sp)	! line 640
	sw	t2, 0(t1)	! line 640
beq_cont.20169:
	lw	t1, -8(sp)	! line 640
	slli	t1, t1, 2	! line 640
	add	t1, t0, t1	! line 640
	lw	t2, -4(sp)	! line 640
	sw	t2, 0(t1)	! line 640
	ret
read_or_network.2672:
	read_int t1	! line 636
	li	t2, -1	! line 637
	sw	t0, -4(sp)	! line 644
	bne	t1, t2, beq_else.20174	! line 644
	li	t1, 1	! line 637
	mv	tmp, ra	! line 637
	mv	t0, t1	! line 637
	mv	t1, t2	! line 637
	subi	sp, sp, 8	! line 637
	sw	ra, 0(sp)	! line 637
	jal	ra, min_caml_create_array	! line 637
	lw	ra, 0(sp)	! line 637
	addi	sp, sp, 8	! line 637
	mv	t1, t0	! line 637
	jal	%zero, beq_cont.20175	! line 644
beq_else.20174:
	read_int t2	! line 636
	li	t3, -1	! line 637
	sw	t1, -8(sp)	! line 639
	bne	t2, t3, beq_else.20176	! line 639
	li	t2, 2	! line 637
	mv	tmp, ra	! line 637
	mv	t1, t3	! line 637
	mv	t0, t2	! line 637
	subi	sp, sp, 16	! line 637
	sw	ra, 0(sp)	! line 637
	jal	ra, min_caml_create_array	! line 637
	lw	ra, 0(sp)	! line 637
	addi	sp, sp, 16	! line 637
	jal	%zero, beq_cont.20177	! line 639
beq_else.20176:
	read_int t3	! line 636
	li	t4, -1	! line 637
	sw	t2, -12(sp)	! line 639
	bne	t3, t4, beq_else.20178	! line 639
	li	t3, 3	! line 637
	mv	tmp, ra	! line 637
	mv	t1, t4	! line 637
	mv	t0, t3	! line 637
	subi	sp, sp, 16	! line 637
	sw	ra, 0(sp)	! line 637
	jal	ra, min_caml_create_array	! line 637
	lw	ra, 0(sp)	! line 637
	addi	sp, sp, 16	! line 637
	jal	%zero, beq_cont.20179	! line 639
beq_else.20178:
	li	t4, 3	! line 639
	sw	t3, -16(sp)	! line 639
	mv	tmp, ra	! line 639
	mv	t0, t4	! line 639
	subi	sp, sp, 24	! line 639
	sw	ra, 0(sp)	! line 639
	jal	ra, read_net_item.2670	! line 639
	lw	ra, 0(sp)	! line 639
	addi	sp, sp, 24	! line 639
	lw	t1, -16(sp)	! line 640
	sw	t1, 8(t0)	! line 640
beq_cont.20179:
	lw	t1, -12(sp)	! line 640
	sw	t1, 4(t0)	! line 640
beq_cont.20177:
	lw	t1, -8(sp)	! line 640
	sw	t1, 0(t0)	! line 640
	mv	t1, t0	! line 640
beq_cont.20175:
	lw	t0, 0(t1)	! line 645
	li	t2, -1	! line 645
	bne	t0, t2, beq_else.20180	! line 645-649
	lw	t0, -4(sp)	! line 646
	addi	t0, t0, 1	! line 646
	jal	%zero, 	min_caml_create_array	! line 646
beq_else.20180:
	lw	t0, -4(sp)	! line 648
	addi	t2, t0, 1	! line 648
	read_int t3	! line 636
	li	t4, -1	! line 637
	sw	t1, -20(sp)	! line 644
	sw	t2, -24(sp)	! line 644
	bne	t3, t4, beq_else.20181	! line 644
	li	t3, 1	! line 637
	mv	tmp, ra	! line 637
	mv	t1, t4	! line 637
	mv	t0, t3	! line 637
	subi	sp, sp, 32	! line 637
	sw	ra, 0(sp)	! line 637
	jal	ra, min_caml_create_array	! line 637
	lw	ra, 0(sp)	! line 637
	addi	sp, sp, 32	! line 637
	mv	t1, t0	! line 637
	jal	%zero, beq_cont.20182	! line 644
beq_else.20181:
	read_int t4	! line 636
	li	t5, -1	! line 637
	sw	t3, -28(sp)	! line 639
	bne	t4, t5, beq_else.20183	! line 639
	li	t4, 2	! line 637
	mv	tmp, ra	! line 637
	mv	t1, t5	! line 637
	mv	t0, t4	! line 637
	subi	sp, sp, 32	! line 637
	sw	ra, 0(sp)	! line 637
	jal	ra, min_caml_create_array	! line 637
	lw	ra, 0(sp)	! line 637
	addi	sp, sp, 32	! line 637
	jal	%zero, beq_cont.20184	! line 639
beq_else.20183:
	li	t5, 2	! line 639
	sw	t4, -32(sp)	! line 639
	mv	tmp, ra	! line 639
	mv	t0, t5	! line 639
	subi	sp, sp, 40	! line 639
	sw	ra, 0(sp)	! line 639
	jal	ra, read_net_item.2670	! line 639
	lw	ra, 0(sp)	! line 639
	addi	sp, sp, 40	! line 639
	lw	t1, -32(sp)	! line 640
	sw	t1, 4(t0)	! line 640
beq_cont.20184:
	lw	t1, -28(sp)	! line 640
	sw	t1, 0(t0)	! line 640
	mv	t1, t0	! line 640
beq_cont.20182:
	lw	t0, 0(t1)	! line 645
	li	t2, -1	! line 645
	bne	t0, t2, beq_else.20185	! line 648
	lw	t0, -24(sp)	! line 646
	addi	t0, t0, 1	! line 646
	mv	tmp, ra	! line 646
	subi	sp, sp, 40	! line 646
	sw	ra, 0(sp)	! line 646
	jal	ra, min_caml_create_array	! line 646
	lw	ra, 0(sp)	! line 646
	addi	sp, sp, 40	! line 646
	jal	%zero, beq_cont.20186	! line 648
beq_else.20185:
	lw	t0, -24(sp)	! line 648
	addi	t2, t0, 1	! line 648
	sw	t1, -36(sp)	! line 648
	mv	tmp, ra	! line 648
	mv	t0, t2	! line 648
	subi	sp, sp, 40	! line 648
	sw	ra, 0(sp)	! line 648
	jal	ra, read_or_network.2672	! line 648
	lw	ra, 0(sp)	! line 648
	addi	sp, sp, 40	! line 648
	lw	t1, -24(sp)	! line 649
	slli	t1, t1, 2	! line 649
	add	t1, t0, t1	! line 649
	lw	t2, -36(sp)	! line 649
	sw	t2, 0(t1)	! line 649
beq_cont.20186:
	lw	t1, -4(sp)	! line 649
	slli	t1, t1, 2	! line 649
	add	t1, t0, t1	! line 649
	lw	t2, -20(sp)	! line 649
	sw	t2, 0(t1)	! line 649
	ret
read_and_network.2674:
	lw	t1, 4(t6)	! line 0
	read_int t2	! line 636
	li	t3, -1	! line 637
	sw	t6, -4(sp)	! line 653
	sw	t1, -8(sp)	! line 653
	sw	t0, -12(sp)	! line 653
	bne	t2, t3, beq_else.20187	! line 653
	li	t2, 1	! line 637
	mv	tmp, ra	! line 637
	mv	t1, t3	! line 637
	mv	t0, t2	! line 637
	subi	sp, sp, 16	! line 637
	sw	ra, 0(sp)	! line 637
	jal	ra, min_caml_create_array	! line 637
	lw	ra, 0(sp)	! line 637
	addi	sp, sp, 16	! line 637
	jal	%zero, beq_cont.20188	! line 653
beq_else.20187:
	read_int t3	! line 636
	li	t4, -1	! line 637
	sw	t2, -16(sp)	! line 639
	bne	t3, t4, beq_else.20189	! line 639
	li	t3, 2	! line 637
	mv	tmp, ra	! line 637
	mv	t1, t4	! line 637
	mv	t0, t3	! line 637
	subi	sp, sp, 24	! line 637
	sw	ra, 0(sp)	! line 637
	jal	ra, min_caml_create_array	! line 637
	lw	ra, 0(sp)	! line 637
	addi	sp, sp, 24	! line 637
	jal	%zero, beq_cont.20190	! line 639
beq_else.20189:
	read_int t4	! line 636
	li	t5, -1	! line 637
	sw	t3, -20(sp)	! line 639
	bne	t4, t5, beq_else.20191	! line 639
	li	t4, 3	! line 637
	mv	tmp, ra	! line 637
	mv	t1, t5	! line 637
	mv	t0, t4	! line 637
	subi	sp, sp, 24	! line 637
	sw	ra, 0(sp)	! line 637
	jal	ra, min_caml_create_array	! line 637
	lw	ra, 0(sp)	! line 637
	addi	sp, sp, 24	! line 637
	jal	%zero, beq_cont.20192	! line 639
beq_else.20191:
	li	t5, 3	! line 639
	sw	t4, -24(sp)	! line 639
	mv	tmp, ra	! line 639
	mv	t0, t5	! line 639
	subi	sp, sp, 32	! line 639
	sw	ra, 0(sp)	! line 639
	jal	ra, read_net_item.2670	! line 639
	lw	ra, 0(sp)	! line 639
	addi	sp, sp, 32	! line 639
	lw	t1, -24(sp)	! line 640
	sw	t1, 8(t0)	! line 640
beq_cont.20192:
	lw	t1, -20(sp)	! line 640
	sw	t1, 4(t0)	! line 640
beq_cont.20190:
	lw	t1, -16(sp)	! line 640
	sw	t1, 0(t0)	! line 640
beq_cont.20188:
	lw	t1, 0(t0)	! line 654
	li	t2, -1	! line 654
	bne	t1, t2, beq_else.20193	! line 654-658
	ret
beq_else.20193:
	lw	t1, -12(sp)	! line 656
	slli	t2, t1, 2	! line 656
	lw	t3, -8(sp)	! line 656
	add	t2, t3, t2	! line 656
	sw	t0, 0(t2)	! line 656
	addi	t0, t1, 1	! line 657
	read_int t1	! line 636
	li	t2, -1	! line 637
	sw	t0, -28(sp)	! line 653
	bne	t1, t2, beq_else.20195	! line 653
	li	t1, 1	! line 637
	mv	tmp, ra	! line 637
	mv	t0, t1	! line 637
	mv	t1, t2	! line 637
	subi	sp, sp, 32	! line 637
	sw	ra, 0(sp)	! line 637
	jal	ra, min_caml_create_array	! line 637
	lw	ra, 0(sp)	! line 637
	addi	sp, sp, 32	! line 637
	jal	%zero, beq_cont.20196	! line 653
beq_else.20195:
	read_int t2	! line 636
	li	t4, -1	! line 637
	sw	t1, -32(sp)	! line 639
	bne	t2, t4, beq_else.20197	! line 639
	li	t2, 2	! line 637
	mv	tmp, ra	! line 637
	mv	t1, t4	! line 637
	mv	t0, t2	! line 637
	subi	sp, sp, 40	! line 637
	sw	ra, 0(sp)	! line 637
	jal	ra, min_caml_create_array	! line 637
	lw	ra, 0(sp)	! line 637
	addi	sp, sp, 40	! line 637
	jal	%zero, beq_cont.20198	! line 639
beq_else.20197:
	li	t4, 2	! line 639
	sw	t2, -36(sp)	! line 639
	mv	tmp, ra	! line 639
	mv	t0, t4	! line 639
	subi	sp, sp, 40	! line 639
	sw	ra, 0(sp)	! line 639
	jal	ra, read_net_item.2670	! line 639
	lw	ra, 0(sp)	! line 639
	addi	sp, sp, 40	! line 639
	lw	t1, -36(sp)	! line 640
	sw	t1, 4(t0)	! line 640
beq_cont.20198:
	lw	t1, -32(sp)	! line 640
	sw	t1, 0(t0)	! line 640
beq_cont.20196:
	lw	t1, 0(t0)	! line 654
	li	t2, -1	! line 654
	bne	t1, t2, beq_else.20199	! line 654-658
	ret
beq_else.20199:
	lw	t1, -28(sp)	! line 656
	slli	t2, t1, 2	! line 656
	lw	t3, -8(sp)	! line 656
	add	t2, t3, t2	! line 656
	sw	t0, 0(t2)	! line 656
	addi	t0, t1, 1	! line 657
	lw	t6, -4(sp)	! line 657
	lw	tmp, 0(t6)	! line 657
	jalr	%zero, tmp, 0	! line 657
solver_rect_surface.2678:
	lw	t5, 4(t6)	! line 0
	slli	t6, t2, 2	! line 678
	add	t6, t1, t6	! line 678
	flw	f3, 0(t6)	! line 678
	fiszero	t6, f3	! line 678
	bne	t6, zero, beq_else.20201	! line 678-687
	lw	t6, 16(t0)	! line 679-687
	lw	t0, 24(t0)	! line 206
	slli	s0, t2, 2	! line 680
	add	s0, t1, s0	! line 680
	flw	f3, 0(s0)	! line 680
	fisneg	s0, f3	! line 680
	xor	t0, t0, s0	! line 680
	slli	s0, t2, 2	! line 680
	add	s0, t6, s0	! line 680
	flw	f3, 0(s0)	! line 680
	bne	t0, zero, beq_else.20202	! line 680
	fneg	f3, f3	! line 27
	jal	%zero, beq_cont.20203	! line 680
beq_else.20202:
beq_cont.20203:
	fsub	f0, f3, f0	! line 682
	slli	t0, t2, 2	! line 682
	add	t0, t1, t0	! line 682
	flw	f3, 0(t0)	! line 682
	finv	f3, f3	! line 682
	fmul	f0, f0, f3	! line 682
	slli	t0, t3, 2	! line 683
	add	t0, t1, t0	! line 683
	flw	f3, 0(t0)	! line 683
	fmul	f3, f3, f0	! line 683
	fadd	f1, f3, f1	! line 683
	fabs	f1, f1	! line 683
	slli	t0, t3, 2	! line 683
	add	t0, t6, t0	! line 683
	flw	f3, 0(t0)	! line 683
	fless	t0, f1, f3	! line 683
	bne	t0, zero, beq_else.20204	! line 683-687
	li	t0, 0	! line 687
	ret
beq_else.20204:
	slli	t0, t4, 2	! line 684
	add	t0, t1, t0	! line 684
	flw	f1, 0(t0)	! line 684
	fmul	f1, f1, f0	! line 684
	fadd	f1, f1, f2	! line 684
	fabs	f1, f1	! line 684
	slli	t0, t4, 2	! line 684
	add	t0, t6, t0	! line 684
	flw	f2, 0(t0)	! line 684
	fless	t0, f1, f2	! line 684
	bne	t0, zero, beq_else.20205	! line 684-686
	li	t0, 0	! line 686
	ret
beq_else.20205:
	fsw	f0, 0(t5)	! line 685
	li	t0, 1	! line 685
	ret
beq_else.20201:
	li	t0, 0	! line 678
	ret
solver_surface.2693:
	lw	t2, 4(t6)	! line 0
	lw	t0, 16(t0)	! line 704-709
	flw	f3, 0(t1)	! line 81
	flw	f4, 0(t0)	! line 81
	fmul	f3, f3, f4	! line 81
	flw	f4, 4(t1)	! line 81
	flw	f5, 4(t0)	! line 81
	fmul	f4, f4, f5	! line 81
	fadd	f3, f3, f4	! line 81
	flw	f4, 8(t1)	! line 81
	flw	f5, 8(t0)	! line 81
	fmul	f4, f4, f5	! line 81
	fadd	f3, f3, f4	! line 705
	fispos	t1, f3	! line 706
	bne	t1, zero, beq_else.20206	! line 706-709
	li	t0, 0	! line 709
	ret
beq_else.20206:
	flw	f4, 0(t0)	! line 86
	fmul	f0, f4, f0	! line 86
	flw	f4, 4(t0)	! line 86
	fmul	f1, f4, f1	! line 86
	fadd	f0, f0, f1	! line 86
	flw	f1, 8(t0)	! line 86
	fmul	f1, f1, f2	! line 86
	fadd	f0, f0, f1	! line 707
	fneg	f0, f0	! line 707
	finv	f1, f3	! line 707
	fmul	f0, f0, f1	! line 707
	fsw	f0, 0(t2)	! line 707
	li	t0, 1	! line 708
	ret
quadratic.2699:
	fsqr	f3, f0	! line 717
	lw	t1, 16(t0)	! line 717
	flw	f4, 0(t1)	! line 717
	fmul	f3, f3, f4	! line 717
	fsqr	f4, f1	! line 717
	lw	t1, 16(t0)	! line 717
	flw	f5, 4(t1)	! line 717
	fmul	f4, f4, f5	! line 717
	fadd	f3, f3, f4	! line 717
	fsqr	f4, f2	! line 717
	lw	t1, 16(t0)	! line 717
	flw	f5, 8(t1)	! line 717
	fmul	f4, f4, f5	! line 717
	fadd	f3, f3, f4	! line 717
	lw	t1, 12(t0)	! line 719-725
	bne	t1, zero, beq_else.20207	! line 719-725
	fmv	f0, f3	! line 720
	ret
beq_else.20207:
	fmul	f4, f1, f2	! line 723
	lw	t1, 36(t0)	! line 723
	flw	f5, 0(t1)	! line 723
	fmul	f4, f4, f5	! line 723
	fadd	f3, f4, f3	! line 722-723
	fmul	f2, f0, f2	! line 724
	lw	t1, 36(t0)	! line 724
	flw	f4, 4(t1)	! line 724
	fmul	f2, f2, f4	! line 724
	fadd	f2, f3, f2	! line 722-724
	fmul	f0, f0, f1	! line 725
	lw	t0, 36(t0)	! line 725
	flw	f1, 8(t0)	! line 725
	fmul	f0, f0, f1	! line 725
	fadd	f0, f2, f0	! line 722-725
	ret
bilinear.2704:
	fmul	f6, f0, f3	! line 731
	lw	t1, 16(t0)	! line 731
	flw	f7, 0(t1)	! line 731
	fmul	f6, f6, f7	! line 731
	fmul	f7, f1, f4	! line 732
	lw	t1, 16(t0)	! line 732
	flw	f8, 4(t1)	! line 732
	fmul	f7, f7, f8	! line 732
	fadd	f6, f6, f7	! line 731-732
	fmul	f7, f2, f5	! line 733
	lw	t1, 16(t0)	! line 733
	flw	f8, 8(t1)	! line 733
	fmul	f7, f7, f8	! line 733
	fadd	f6, f6, f7	! line 731-733
	lw	t1, 12(t0)	! line 735-741
	bne	t1, zero, beq_else.20208	! line 166
	fmv	f0, f6	! line 736
	ret
beq_else.20208:
	fmul	f7, f2, f4	! line 739
	fmul	f8, f1, f5	! line 739
	fadd	f7, f7, f8	! line 739
	lw	t1, 36(t0)	! line 739
	flw	f8, 0(t1)	! line 739
	fmul	f7, f7, f8	! line 739
	fmul	f5, f0, f5	! line 740
	fmul	f2, f2, f3	! line 740
	fadd	f2, f5, f2	! line 740
	lw	t1, 36(t0)	! line 740
	flw	f5, 4(t1)	! line 740
	fmul	f2, f2, f5	! line 740
	fadd	f2, f7, f2	! line 739-740
	fmul	f0, f0, f4	! line 741
	fmul	f1, f1, f3	! line 741
	fadd	f0, f0, f1	! line 741
	lw	t0, 36(t0)	! line 741
	flw	f1, 8(t0)	! line 741
	fmul	f0, f0, f1	! line 741
	fadd	f0, f2, f0	! line 739-741
	fhalf	f0, f0	! line 738-741
	fadd	f0, f6, f0	! line 738-741
	ret
solver_second.2712:
	lw	t2, 4(t6)	! line 0
	flw	f3, 0(t1)	! line 752
	flw	f4, 4(t1)	! line 752
	flw	f5, 8(t1)	! line 752
	sw	t2, -4(sp)	! line 752
	fsw	f2, -8(sp)	! line 752
	fsw	f1, -12(sp)	! line 752
	fsw	f0, -16(sp)	! line 752
	sw	t0, -20(sp)	! line 752
	sw	t1, -24(sp)	! line 752
	mv	tmp, ra	! line 752
	fmv	f2, f5	! line 752
	fmv	f1, f4	! line 752
	fmv	f0, f3	! line 752
	subi	sp, sp, 32	! line 752
	sw	ra, 0(sp)	! line 752
	jal	ra, quadratic.2699	! line 752
	lw	ra, 0(sp)	! line 752
	addi	sp, sp, 32	! line 752
	fiszero	t0, f0	! line 754
	bne	t0, zero, beq_else.20209	! line 754-773
	lw	t0, -24(sp)	! line 759
	flw	f1, 0(t0)	! line 759
	flw	f2, 4(t0)	! line 759
	flw	f3, 8(t0)	! line 759
	flw	f4, -16(sp)	! line 759
	flw	f5, -12(sp)	! line 759
	flw	f6, -8(sp)	! line 759
	lw	t0, -20(sp)	! line 759
	fsw	f0, -28(sp)	! line 759
	mv	tmp, ra	! line 759
	fmv	f0, f1	! line 759
	fmv	f1, f2	! line 759
	fmv	f2, f3	! line 759
	fmv	f3, f4	! line 759
	fmv	f4, f5	! line 759
	fmv	f5, f6	! line 759
	subi	sp, sp, 32	! line 759
	sw	ra, 0(sp)	! line 759
	jal	ra, bilinear.2704	! line 759
	lw	ra, 0(sp)	! line 759
	addi	sp, sp, 32	! line 759
	flw	f1, -16(sp)	! line 761
	flw	f2, -12(sp)	! line 761
	flw	f3, -8(sp)	! line 761
	lw	t0, -20(sp)	! line 761
	fsw	f0, -32(sp)	! line 761
	mv	tmp, ra	! line 761
	fmv	f0, f1	! line 761
	fmv	f1, f2	! line 761
	fmv	f2, f3	! line 761
	subi	sp, sp, 40	! line 761
	sw	ra, 0(sp)	! line 761
	jal	ra, quadratic.2699	! line 761
	lw	ra, 0(sp)	! line 761
	addi	sp, sp, 40	! line 761
	lw	t0, -20(sp)	! line 762-772
	lw	t1, 4(t0)	! line 762-772
	li	t2, 3	! line 762
	bne	t1, t2, beq_else.20210	! line 762
	la	tmp, l.14373
	flw	f1, 0(tmp)	! line 762
	fsub	f0, f0, f1	! line 762
	jal	%zero, beq_cont.20211	! line 762
beq_else.20210:
beq_cont.20211:
	flw	f1, -32(sp)	! line 764
	fsqr	f2, f1	! line 764
	flw	f3, -28(sp)	! line 764
	fmul	f0, f3, f0	! line 764
	fsub	f0, f2, f0	! line 764
	fispos	t1, f0	! line 766
	bne	t1, zero, beq_else.20212	! line 766-772
	li	t0, 0	! line 772
	ret
beq_else.20212:
	fsqrt	f0, f0	! line 767
	lw	t0, 24(t0)	! line 768-769
	bne	t0, zero, beq_else.20213	! line 768
	fneg	f0, f0	! line 768
	jal	%zero, beq_cont.20214	! line 768
beq_else.20213:
beq_cont.20214:
	fsub	f0, f0, f1	! line 769
	finv	f1, f3	! line 769
	fmul	f0, f0, f1	! line 769
	lw	t0, -4(sp)	! line 769
	fsw	f0, 0(t0)	! line 769
	li	t0, 1	! line 769
	ret
beq_else.20209:
	li	t0, 0	! line 755
	ret
solver.2718:
	lw	t3, 16(t6)	! line 0
	lw	t4, 12(t6)	! line 0
	lw	t5, 8(t6)	! line 0
	lw	t6, 4(t6)	! line 0
	slli	t0, t0, 2	! line 778
	add	t0, t6, t0	! line 778
	lw	t0, 0(t0)	! line 778
	flw	f0, 0(t2)	! line 780
	lw	t6, 20(t0)	! line 780
	flw	f1, 0(t6)	! line 780
	fsub	f0, f0, f1	! line 780
	li	t6, 1	! line 781
	flw	f1, 4(t2)	! line 781
	lw	s0, 20(t0)	! line 781
	flw	f2, 4(s0)	! line 781
	fsub	f1, f1, f2	! line 781
	li	s0, 2	! line 782
	flw	f2, 8(t2)	! line 782
	lw	t2, 20(t0)	! line 782
	flw	f3, 8(t2)	! line 782
	fsub	f2, f2, f3	! line 782
	lw	t2, 4(t0)	! line 783-787
	bne	t2, t6, beq_else.20215	! line 138
	fsw	f0, -4(sp)	! line 693
	fsw	f2, -8(sp)	! line 693
	fsw	f1, -12(sp)	! line 693
	sw	t1, -16(sp)	! line 693
	sw	t0, -20(sp)	! line 693
	sw	t4, -24(sp)	! line 693
	mv	t3, t6	! line 693
	mv	t2, zero	! line 693
	mv	t6, t4	! line 693
	mv	t4, s0	! line 693
	subi	sp, sp, 32	! line 693
	sw	ra, 0(sp)	! line 693
	lw	tmp, 0(t6)	! line 693
	jalr	ra, tmp, 0	! line 693
	lw	ra, 0(sp)	! line 693
	addi	sp, sp, 32	! line 693
	bne	t0, zero, beq_else.20216	! line 693-696
	li	t2, 1	! line 694
	li	t3, 2	! line 694
	flw	f0, -12(sp)	! line 694
	flw	f1, -8(sp)	! line 694
	flw	f2, -4(sp)	! line 694
	lw	t0, -20(sp)	! line 694
	lw	t1, -16(sp)	! line 694
	lw	t6, -24(sp)	! line 694
	mv	t4, zero	! line 694
	subi	sp, sp, 32	! line 694
	sw	ra, 0(sp)	! line 694
	lw	tmp, 0(t6)	! line 694
	jalr	ra, tmp, 0	! line 694
	lw	ra, 0(sp)	! line 694
	addi	sp, sp, 32	! line 694
	bne	t0, zero, beq_else.20217	! line 694-696
	li	t2, 2	! line 695
	li	t4, 1	! line 695
	flw	f0, -8(sp)	! line 695
	flw	f1, -4(sp)	! line 695
	flw	f2, -12(sp)	! line 695
	lw	t0, -20(sp)	! line 695
	lw	t1, -16(sp)	! line 695
	lw	t6, -24(sp)	! line 695
	mv	t3, zero	! line 695
	subi	sp, sp, 32	! line 695
	sw	ra, 0(sp)	! line 695
	lw	tmp, 0(t6)	! line 695
	jalr	ra, tmp, 0	! line 695
	lw	ra, 0(sp)	! line 695
	addi	sp, sp, 32	! line 695
	bne	t0, zero, beq_else.20218	! line 695-696
	li	t0, 0	! line 696
	ret
beq_else.20218:
	li	t0, 3	! line 695
	ret
beq_else.20217:
	li	t0, 2	! line 694
	ret
beq_else.20216:
	li	t0, 1	! line 693
	ret
beq_else.20215:
	bne	t2, s0, beq_else.20219	! line 786-787
	lw	t0, 16(t0)	! line 786
	flw	f3, 0(t1)	! line 81
	flw	f4, 0(t0)	! line 81
	fmul	f3, f3, f4	! line 81
	flw	f4, 4(t1)	! line 81
	flw	f5, 4(t0)	! line 81
	fmul	f4, f4, f5	! line 81
	fadd	f3, f3, f4	! line 81
	flw	f4, 8(t1)	! line 81
	flw	f5, 8(t0)	! line 81
	fmul	f4, f4, f5	! line 81
	fadd	f3, f3, f4	! line 705
	fispos	t1, f3	! line 706
	bne	t1, zero, beq_else.20220	! line 706-709
	li	t0, 0	! line 709
	ret
beq_else.20220:
	flw	f4, 0(t0)	! line 86
	fmul	f0, f4, f0	! line 86
	flw	f4, 4(t0)	! line 86
	fmul	f1, f4, f1	! line 86
	fadd	f0, f0, f1	! line 86
	flw	f1, 8(t0)	! line 86
	fmul	f1, f1, f2	! line 86
	fadd	f0, f0, f1	! line 707
	fneg	f0, f0	! line 707
	finv	f1, f3	! line 707
	fmul	f0, f0, f1	! line 707
	fsw	f0, 0(t5)	! line 707
	li	t0, 1	! line 708
	ret
beq_else.20219:
	mv	t6, t3	! line 787
	lw	tmp, 0(t6)	! line 787
	jalr	%zero, tmp, 0	! line 787
solver_rect_fast.2722:
	lw	t3, 4(t6)	! line 0
	flw	f3, 0(t2)	! line 795
	fsub	f3, f3, f0	! line 795
	flw	f4, 4(t2)	! line 795
	fmul	f3, f3, f4	! line 795
	flw	f4, 4(t1)	! line 797
	fmul	f4, f4, f3	! line 797
	fadd	f4, f4, f1	! line 797
	fabs	f4, f4	! line 797
	lw	t4, 16(t0)	! line 797
	flw	f5, 4(t4)	! line 797
	fless	t4, f4, f5	! line 797
	bne	t4, zero, beq_else.20221	! line 797-801
	li	t4, 0	! line 801
	jal	%zero, beq_cont.20222	! line 797-801
beq_else.20221:
	flw	f4, 8(t1)	! line 798
	fmul	f4, f4, f3	! line 798
	fadd	f4, f4, f2	! line 798
	fabs	f4, f4	! line 798
	lw	t4, 16(t0)	! line 798
	flw	f5, 8(t4)	! line 798
	fless	t4, f4, f5	! line 798
	bne	t4, zero, beq_else.20223	! line 798-800
	li	t4, 0	! line 800
	jal	%zero, beq_cont.20224	! line 798-800
beq_else.20223:
	flw	f4, 4(t2)	! line 799
	fiszero	t4, f4	! line 799
	xori	t4, t4, 1	! line 799
beq_cont.20224:
beq_cont.20222:
	bne	t4, zero, beq_else.20225	! line 796-823
	flw	f3, 8(t2)	! line 804
	fsub	f3, f3, f1	! line 804
	flw	f4, 12(t2)	! line 804
	fmul	f3, f3, f4	! line 804
	flw	f4, 0(t1)	! line 806
	fmul	f4, f4, f3	! line 806
	fadd	f4, f4, f0	! line 806
	fabs	f4, f4	! line 806
	lw	t4, 16(t0)	! line 806
	flw	f5, 0(t4)	! line 806
	fless	t4, f4, f5	! line 806
	bne	t4, zero, beq_else.20226	! line 806-810
	li	t4, 0	! line 810
	jal	%zero, beq_cont.20227	! line 806-810
beq_else.20226:
	flw	f4, 8(t1)	! line 807
	fmul	f4, f4, f3	! line 807
	fadd	f4, f4, f2	! line 807
	fabs	f4, f4	! line 807
	lw	t4, 16(t0)	! line 807
	flw	f5, 8(t4)	! line 807
	fless	t4, f4, f5	! line 807
	bne	t4, zero, beq_else.20228	! line 807-809
	li	t4, 0	! line 809
	jal	%zero, beq_cont.20229	! line 807-809
beq_else.20228:
	flw	f4, 12(t2)	! line 808
	fiszero	t4, f4	! line 808
	xori	t4, t4, 1	! line 808
beq_cont.20229:
beq_cont.20227:
	bne	t4, zero, beq_else.20230	! line 805-823
	flw	f3, 16(t2)	! line 813
	fsub	f2, f3, f2	! line 813
	flw	f3, 20(t2)	! line 813
	fmul	f2, f2, f3	! line 813
	flw	f3, 0(t1)	! line 815
	fmul	f3, f3, f2	! line 815
	fadd	f0, f3, f0	! line 815
	fabs	f0, f0	! line 815
	lw	t4, 16(t0)	! line 815
	flw	f3, 0(t4)	! line 815
	fless	t4, f0, f3	! line 815
	bne	t4, zero, beq_else.20231	! line 815-819
	li	t0, 0	! line 819
	jal	%zero, beq_cont.20232	! line 815-819
beq_else.20231:
	flw	f0, 4(t1)	! line 816
	fmul	f0, f0, f2	! line 816
	fadd	f0, f0, f1	! line 816
	fabs	f0, f0	! line 816
	lw	t0, 16(t0)	! line 816
	flw	f1, 4(t0)	! line 816
	fless	t0, f0, f1	! line 816
	bne	t0, zero, beq_else.20233	! line 816-818
	li	t0, 0	! line 818
	jal	%zero, beq_cont.20234	! line 816-818
beq_else.20233:
	flw	f0, 20(t2)	! line 817
	fiszero	t0, f0	! line 817
	xori	t0, t0, 1	! line 817
beq_cont.20234:
beq_cont.20232:
	bne	t0, zero, beq_else.20235	! line 814-823
	li	t0, 0	! line 823
	ret
beq_else.20235:
	fsw	f2, 0(t3)	! line 821
	li	t0, 3	! line 821
	ret
beq_else.20230:
	fsw	f3, 0(t3)	! line 812
	li	t0, 2	! line 812
	ret
beq_else.20225:
	fsw	f3, 0(t3)	! line 803
	li	t0, 1	! line 803
	ret
solver_second_fast.2735:
	lw	t2, 4(t6)	! line 0
	flw	f3, 0(t1)	! line 838
	fiszero	t3, f3	! line 839
	bne	t3, zero, beq_else.20236	! line 839-852
	flw	f4, 4(t1)	! line 842
	fmul	f4, f4, f0	! line 842
	flw	f5, 8(t1)	! line 842
	fmul	f5, f5, f1	! line 842
	fadd	f4, f4, f5	! line 842
	flw	f5, 12(t1)	! line 842
	fmul	f5, f5, f2	! line 842
	fadd	f4, f4, f5	! line 842
	sw	t2, -4(sp)	! line 843
	sw	t1, -8(sp)	! line 843
	fsw	f3, -12(sp)	! line 843
	fsw	f4, -16(sp)	! line 843
	sw	t0, -20(sp)	! line 843
	mv	tmp, ra	! line 843
	subi	sp, sp, 24	! line 843
	sw	ra, 0(sp)	! line 843
	jal	ra, quadratic.2699	! line 843
	lw	ra, 0(sp)	! line 843
	addi	sp, sp, 24	! line 843
	lw	t0, -20(sp)	! line 844-852
	lw	t1, 4(t0)	! line 844-852
	li	t2, 3	! line 844
	bne	t1, t2, beq_else.20237	! line 844
	la	tmp, l.14373
	flw	f1, 0(tmp)	! line 844
	fsub	f0, f0, f1	! line 844
	jal	%zero, beq_cont.20238	! line 844
beq_else.20237:
beq_cont.20238:
	flw	f1, -16(sp)	! line 845
	fsqr	f2, f1	! line 845
	flw	f3, -12(sp)	! line 845
	fmul	f0, f3, f0	! line 845
	fsub	f0, f2, f0	! line 845
	fispos	t1, f0	! line 846
	bne	t1, zero, beq_else.20239	! line 846-852
	li	t0, 0	! line 852
	ret
beq_else.20239:
	lw	t0, 24(t0)	! line 847-851
	bne	t0, zero, beq_else.20240	! line 847-850
	fsqrt	f0, f0	! line 850
	fsub	f0, f1, f0	! line 850
	lw	t0, -8(sp)	! line 850
	flw	f1, 16(t0)	! line 850
	fmul	f0, f0, f1	! line 850
	lw	t0, -4(sp)	! line 850
	fsw	f0, 0(t0)	! line 850
	jal	%zero, beq_cont.20241	! line 847-850
beq_else.20240:
	fsqrt	f0, f0	! line 848
	fadd	f0, f0, f1	! line 848
	lw	t0, -8(sp)	! line 848
	flw	f1, 16(t0)	! line 848
	fmul	f0, f0, f1	! line 848
	lw	t0, -4(sp)	! line 848
	fsw	f0, 0(t0)	! line 848
beq_cont.20241:
	li	t0, 1	! line 851
	ret
beq_else.20236:
	li	t0, 0	! line 840
	ret
solver_second_fast2.2752:
	lw	t3, 4(t6)	! line 0
	flw	f3, 0(t1)	! line 886
	fiszero	t4, f3	! line 887
	bne	t4, zero, beq_else.20242	! line 887-899
	flw	f4, 4(t1)	! line 890
	fmul	f0, f4, f0	! line 890
	flw	f4, 8(t1)	! line 890
	fmul	f1, f4, f1	! line 890
	fadd	f0, f0, f1	! line 890
	flw	f1, 12(t1)	! line 890
	fmul	f1, f1, f2	! line 890
	fadd	f0, f0, f1	! line 890
	flw	f1, 12(t2)	! line 891
	fsqr	f2, f0	! line 892
	fmul	f1, f3, f1	! line 892
	fsub	f1, f2, f1	! line 892
	fispos	t2, f1	! line 893
	bne	t2, zero, beq_else.20243	! line 893-899
	li	t0, 0	! line 899
	ret
beq_else.20243:
	lw	t0, 24(t0)	! line 894-898
	bne	t0, zero, beq_else.20244	! line 894-897
	fsqrt	f1, f1	! line 897
	fsub	f0, f0, f1	! line 897
	flw	f1, 16(t1)	! line 897
	fmul	f0, f0, f1	! line 897
	fsw	f0, 0(t3)	! line 897
	jal	%zero, beq_cont.20245	! line 894-897
beq_else.20244:
	fsqrt	f1, f1	! line 895
	fadd	f0, f1, f0	! line 895
	flw	f1, 16(t1)	! line 895
	fmul	f0, f0, f1	! line 895
	fsw	f0, 0(t3)	! line 895
beq_cont.20245:
	li	t0, 1	! line 898
	ret
beq_else.20242:
	li	t0, 0	! line 888
	ret
setup_rect_table.2762:
	li	t2, 6	! line 924
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 924
	sw	t1, -4(sp)	! line 924
	sw	t0, -8(sp)	! line 924
	mv	tmp, ra	! line 924
	mv	t0, t2	! line 924
	subi	sp, sp, 16	! line 924
	sw	ra, 0(sp)	! line 924
	jal	ra, min_caml_create_float_array	! line 924
	lw	ra, 0(sp)	! line 924
	addi	sp, sp, 16	! line 924
	lw	t1, -8(sp)	! line 926
	flw	f0, 0(t1)	! line 926
	fiszero	t2, f0	! line 926
	bne	t2, zero, beq_else.20246	! line 926-933
	lw	t2, -4(sp)	! line 930-932
	lw	t3, 24(t2)	! line 930-932
	flw	f0, 0(t1)	! line 930
	fisneg	t4, f0	! line 930
	xor	t3, t3, t4	! line 930
	lw	t4, 16(t2)	! line 930
	flw	f0, 0(t4)	! line 930
	bne	t3, zero, beq_else.20248	! line 930
	fneg	f0, f0	! line 27
	jal	%zero, beq_cont.20249	! line 930
beq_else.20248:
beq_cont.20249:
	fsw	f0, 0(t0)	! line 930
	la	tmp, l.14373
	flw	f0, 0(tmp)	! line 932
	flw	f1, 0(t1)	! line 932
	finv	f1, f1	! line 932
	fmul	f0, f0, f1	! line 932
	fsw	f0, 4(t0)	! line 932
	jal	%zero, beq_cont.20247	! line 926-933
beq_else.20246:
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 927
	fsw	f0, 4(t0)	! line 927
beq_cont.20247:
	flw	f0, 4(t1)	! line 934
	fiszero	t2, f0	! line 934
	bne	t2, zero, beq_else.20250	! line 934-939
	lw	t2, -4(sp)	! line 937
	lw	t3, 24(t2)	! line 937
	flw	f0, 4(t1)	! line 937
	fisneg	t4, f0	! line 937
	xor	t3, t3, t4	! line 937
	lw	t4, 16(t2)	! line 937
	flw	f0, 4(t4)	! line 937
	bne	t3, zero, beq_else.20252	! line 937
	fneg	f0, f0	! line 27
	jal	%zero, beq_cont.20253	! line 937
beq_else.20252:
beq_cont.20253:
	fsw	f0, 8(t0)	! line 937
	la	tmp, l.14373
	flw	f0, 0(tmp)	! line 938
	flw	f1, 4(t1)	! line 938
	finv	f1, f1	! line 938
	fmul	f0, f0, f1	! line 938
	fsw	f0, 12(t0)	! line 938
	jal	%zero, beq_cont.20251	! line 934-939
beq_else.20250:
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 935
	fsw	f0, 12(t0)	! line 935
beq_cont.20251:
	flw	f0, 8(t1)	! line 940
	fiszero	t2, f0	! line 940
	bne	t2, zero, beq_else.20254	! line 940-945
	lw	t2, -4(sp)	! line 943
	lw	t3, 24(t2)	! line 943
	flw	f0, 8(t1)	! line 943
	fisneg	t4, f0	! line 943
	xor	t3, t3, t4	! line 943
	lw	t2, 16(t2)	! line 943
	flw	f0, 8(t2)	! line 943
	bne	t3, zero, beq_else.20256	! line 943
	fneg	f0, f0	! line 27
	jal	%zero, beq_cont.20257	! line 943
beq_else.20256:
beq_cont.20257:
	fsw	f0, 16(t0)	! line 943
	la	tmp, l.14373
	flw	f0, 0(tmp)	! line 944
	flw	f1, 8(t1)	! line 944
	finv	f1, f1	! line 944
	fmul	f0, f0, f1	! line 944
	fsw	f0, 20(t0)	! line 944
	jal	%zero, beq_cont.20255	! line 940-945
beq_else.20254:
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 941
	fsw	f0, 20(t0)	! line 941
beq_cont.20255:
	ret
setup_surface_table.2765:
	li	t2, 4	! line 951
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 951
	sw	t1, -4(sp)	! line 951
	sw	t0, -8(sp)	! line 951
	mv	tmp, ra	! line 951
	mv	t0, t2	! line 951
	subi	sp, sp, 16	! line 951
	sw	ra, 0(sp)	! line 951
	jal	ra, min_caml_create_float_array	! line 951
	lw	ra, 0(sp)	! line 951
	addi	sp, sp, 16	! line 951
	lw	t1, -8(sp)	! line 953
	flw	f0, 0(t1)	! line 953
	lw	t2, -4(sp)	! line 953
	lw	t3, 16(t2)	! line 953
	flw	f1, 0(t3)	! line 953
	fmul	f0, f0, f1	! line 953
	flw	f1, 4(t1)	! line 953
	lw	t3, 16(t2)	! line 953
	flw	f2, 4(t3)	! line 953
	fmul	f1, f1, f2	! line 953
	fadd	f0, f0, f1	! line 953
	flw	f1, 8(t1)	! line 953
	lw	t1, 16(t2)	! line 953
	flw	f2, 8(t1)	! line 953
	fmul	f1, f1, f2	! line 953
	fadd	f0, f0, f1	! line 953
	fispos	t1, f0	! line 955
	bne	t1, zero, beq_else.20258	! line 955-963
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 963
	fsw	f0, 0(t0)	! line 963
	jal	%zero, beq_cont.20259	! line 955-963
beq_else.20258:
	la	tmp, l.14449
	flw	f1, 0(tmp)	! line 957
	finv	f2, f0	! line 957
	fmul	f1, f1, f2	! line 957
	fsw	f1, 0(t0)	! line 957
	lw	t1, 16(t2)	! line 959
	flw	f1, 0(t1)	! line 959
	finv	f2, f0	! line 959
	fmul	f1, f1, f2	! line 959
	fneg	f1, f1	! line 959
	fsw	f1, 4(t0)	! line 959
	lw	t1, 16(t2)	! line 960
	flw	f1, 4(t1)	! line 960
	finv	f2, f0	! line 960
	fmul	f1, f1, f2	! line 960
	fneg	f1, f1	! line 960
	fsw	f1, 8(t0)	! line 960
	lw	t1, 16(t2)	! line 961
	flw	f1, 8(t1)	! line 961
	finv	f0, f0	! line 961
	fmul	f0, f1, f0	! line 961
	fneg	f0, f0	! line 961
	fsw	f0, 12(t0)	! line 961
beq_cont.20259:
	ret
setup_second_table.2768:
	li	t2, 5	! line 970
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 970
	sw	t1, -4(sp)	! line 970
	sw	t0, -8(sp)	! line 970
	mv	tmp, ra	! line 970
	mv	t0, t2	! line 970
	subi	sp, sp, 16	! line 970
	sw	ra, 0(sp)	! line 970
	jal	ra, min_caml_create_float_array	! line 970
	lw	ra, 0(sp)	! line 970
	addi	sp, sp, 16	! line 970
	lw	t1, -8(sp)	! line 972
	flw	f0, 0(t1)	! line 972
	flw	f1, 4(t1)	! line 972
	flw	f2, 8(t1)	! line 972
	lw	t2, -4(sp)	! line 972
	sw	t0, -12(sp)	! line 972
	mv	tmp, ra	! line 972
	mv	t0, t2	! line 972
	subi	sp, sp, 16	! line 972
	sw	ra, 0(sp)	! line 972
	jal	ra, quadratic.2699	! line 972
	lw	ra, 0(sp)	! line 972
	addi	sp, sp, 16	! line 972
	lw	t0, -8(sp)	! line 973
	flw	f1, 0(t0)	! line 973
	lw	t1, -4(sp)	! line 973
	lw	t2, 16(t1)	! line 973
	flw	f2, 0(t2)	! line 973
	fmul	f1, f1, f2	! line 973
	fneg	f1, f1	! line 973
	flw	f2, 4(t0)	! line 974
	lw	t2, 16(t1)	! line 974
	flw	f3, 4(t2)	! line 974
	fmul	f2, f2, f3	! line 974
	fneg	f2, f2	! line 974
	flw	f3, 8(t0)	! line 975
	lw	t2, 16(t1)	! line 975
	flw	f4, 8(t2)	! line 975
	fmul	f3, f3, f4	! line 975
	fneg	f3, f3	! line 975
	lw	t2, -12(sp)	! line 977
	fsw	f0, 0(t2)	! line 977
	lw	t3, 12(t1)	! line 980-992
	bne	t3, zero, beq_else.20260	! line 980-988
	fsw	f1, 4(t2)	! line 985
	fsw	f2, 8(t2)	! line 986
	fsw	f3, 12(t2)	! line 987
	jal	%zero, beq_cont.20261	! line 980-988
beq_else.20260:
	flw	f4, 8(t0)	! line 981
	lw	t3, 36(t1)	! line 981
	flw	f5, 4(t3)	! line 981
	fmul	f4, f4, f5	! line 981
	flw	f5, 4(t0)	! line 981
	lw	t3, 36(t1)	! line 981
	flw	f6, 8(t3)	! line 981
	fmul	f5, f5, f6	! line 981
	fadd	f4, f4, f5	! line 981
	fhalf	f4, f4	! line 981
	fsub	f1, f1, f4	! line 981
	fsw	f1, 4(t2)	! line 981
	flw	f1, 8(t0)	! line 982
	lw	t3, 36(t1)	! line 982
	flw	f4, 0(t3)	! line 982
	fmul	f1, f1, f4	! line 982
	flw	f4, 0(t0)	! line 982
	lw	t3, 36(t1)	! line 982
	flw	f5, 8(t3)	! line 982
	fmul	f4, f4, f5	! line 982
	fadd	f1, f1, f4	! line 982
	fhalf	f1, f1	! line 982
	fsub	f1, f2, f1	! line 982
	fsw	f1, 8(t2)	! line 982
	flw	f1, 4(t0)	! line 983
	lw	t3, 36(t1)	! line 983
	flw	f2, 0(t3)	! line 983
	fmul	f1, f1, f2	! line 983
	flw	f2, 0(t0)	! line 983
	lw	t0, 36(t1)	! line 983
	flw	f4, 4(t0)	! line 983
	fmul	f2, f2, f4	! line 983
	fadd	f1, f1, f2	! line 983
	fhalf	f1, f1	! line 983
	fsub	f1, f3, f1	! line 983
	fsw	f1, 12(t2)	! line 983
beq_cont.20261:
	fiszero	t0, f0	! line 989
	bne	t0, zero, beq_else.20262	! line 989-991
	la	tmp, l.14373
	flw	f1, 0(tmp)	! line 990
	finv	f0, f0	! line 990
	fmul	f0, f1, f0	! line 990
	fsw	f0, 16(t2)	! line 990
	jal	%zero, beq_cont.20263	! line 989-991
beq_else.20262:
beq_cont.20263:
	mv	t0, t2	! line 992
	ret
iter_setup_dirvec_constants.2771:
	lw	t2, 4(t6)	! line 0
	blt	t1, zero, bge_else.20264	! line 998-1011
	slli	t3, t1, 2	! line 999
	add	t3, t2, t3	! line 999
	lw	t3, 0(t3)	! line 999
	lw	t4, 4(t0)	! line 1000-1010
	lw	t5, 0(t0)	! line 409
	lw	s0, 4(t3)	! line 403
	li	s1, 1	! line 1003
	sw	t6, -4(sp)	! line 1003-1008
	sw	t0, -8(sp)	! line 1003-1008
	sw	t2, -12(sp)	! line 1003-1008
	bne	s0, s1, beq_else.20265	! line 1003-1008
	sw	t4, -16(sp)	! line 1004
	sw	t1, -20(sp)	! line 1004
	mv	tmp, ra	! line 1004
	mv	t1, t3	! line 1004
	mv	t0, t5	! line 1004
	subi	sp, sp, 24	! line 1004
	sw	ra, 0(sp)	! line 1004
	jal	ra, setup_rect_table.2762	! line 1004
	lw	ra, 0(sp)	! line 1004
	addi	sp, sp, 24	! line 1004
	lw	t1, -20(sp)	! line 1004
	slli	t2, t1, 2	! line 1004
	lw	t3, -16(sp)	! line 1004
	add	t2, t3, t2	! line 1004
	sw	t0, 0(t2)	! line 1004
	jal	%zero, beq_cont.20266	! line 1003-1008
beq_else.20265:
	li	s1, 2	! line 1005
	bne	s0, s1, beq_else.20267	! line 1005-1008
	sw	t4, -16(sp)	! line 1006
	sw	t1, -20(sp)	! line 1006
	mv	tmp, ra	! line 1006
	mv	t1, t3	! line 1006
	mv	t0, t5	! line 1006
	subi	sp, sp, 24	! line 1006
	sw	ra, 0(sp)	! line 1006
	jal	ra, setup_surface_table.2765	! line 1006
	lw	ra, 0(sp)	! line 1006
	addi	sp, sp, 24	! line 1006
	lw	t1, -20(sp)	! line 1006
	slli	t2, t1, 2	! line 1006
	lw	t3, -16(sp)	! line 1006
	add	t2, t3, t2	! line 1006
	sw	t0, 0(t2)	! line 1006
	jal	%zero, beq_cont.20268	! line 1005-1008
beq_else.20267:
	sw	t4, -16(sp)	! line 1008
	sw	t1, -20(sp)	! line 1008
	mv	tmp, ra	! line 1008
	mv	t1, t3	! line 1008
	mv	t0, t5	! line 1008
	subi	sp, sp, 24	! line 1008
	sw	ra, 0(sp)	! line 1008
	jal	ra, setup_second_table.2768	! line 1008
	lw	ra, 0(sp)	! line 1008
	addi	sp, sp, 24	! line 1008
	lw	t1, -20(sp)	! line 1008
	slli	t2, t1, 2	! line 1008
	lw	t3, -16(sp)	! line 1008
	add	t2, t3, t2	! line 1008
	sw	t0, 0(t2)	! line 1008
beq_cont.20268:
beq_cont.20266:
	li	t0, 1	! line 1010
	subi	t1, t1, 1	! line 1010
	blt	t1, zero, bge_else.20269	! line 998-1011
	slli	t2, t1, 2	! line 999
	lw	t3, -12(sp)	! line 999
	add	t2, t3, t2	! line 999
	lw	t2, 0(t2)	! line 999
	lw	t3, -8(sp)	! line 1000-1010
	lw	t4, 4(t3)	! line 1000-1010
	lw	t5, 0(t3)	! line 409
	lw	t6, 4(t2)	! line 403
	bne	t6, t0, beq_else.20270	! line 1003-1008
	sw	t4, -24(sp)	! line 1004
	sw	t1, -28(sp)	! line 1004
	mv	tmp, ra	! line 1004
	mv	t1, t2	! line 1004
	mv	t0, t5	! line 1004
	subi	sp, sp, 32	! line 1004
	sw	ra, 0(sp)	! line 1004
	jal	ra, setup_rect_table.2762	! line 1004
	lw	ra, 0(sp)	! line 1004
	addi	sp, sp, 32	! line 1004
	lw	t1, -28(sp)	! line 1004
	slli	t2, t1, 2	! line 1004
	lw	t3, -24(sp)	! line 1004
	add	t2, t3, t2	! line 1004
	sw	t0, 0(t2)	! line 1004
	jal	%zero, beq_cont.20271	! line 1003-1008
beq_else.20270:
	li	t0, 2	! line 1005
	bne	t6, t0, beq_else.20272	! line 1005-1008
	sw	t4, -24(sp)	! line 1006
	sw	t1, -28(sp)	! line 1006
	mv	tmp, ra	! line 1006
	mv	t1, t2	! line 1006
	mv	t0, t5	! line 1006
	subi	sp, sp, 32	! line 1006
	sw	ra, 0(sp)	! line 1006
	jal	ra, setup_surface_table.2765	! line 1006
	lw	ra, 0(sp)	! line 1006
	addi	sp, sp, 32	! line 1006
	lw	t1, -28(sp)	! line 1006
	slli	t2, t1, 2	! line 1006
	lw	t3, -24(sp)	! line 1006
	add	t2, t3, t2	! line 1006
	sw	t0, 0(t2)	! line 1006
	jal	%zero, beq_cont.20273	! line 1005-1008
beq_else.20272:
	sw	t4, -24(sp)	! line 1008
	sw	t1, -28(sp)	! line 1008
	mv	tmp, ra	! line 1008
	mv	t1, t2	! line 1008
	mv	t0, t5	! line 1008
	subi	sp, sp, 32	! line 1008
	sw	ra, 0(sp)	! line 1008
	jal	ra, setup_second_table.2768	! line 1008
	lw	ra, 0(sp)	! line 1008
	addi	sp, sp, 32	! line 1008
	lw	t1, -28(sp)	! line 1008
	slli	t2, t1, 2	! line 1008
	lw	t3, -24(sp)	! line 1008
	add	t2, t3, t2	! line 1008
	sw	t0, 0(t2)	! line 1008
beq_cont.20273:
beq_cont.20271:
	subi	t1, t1, 1	! line 1010
	lw	t0, -8(sp)	! line 1010
	lw	t6, -4(sp)	! line 1010
	lw	tmp, 0(t6)	! line 1010
	jalr	%zero, tmp, 0	! line 1010
bge_else.20269:
	ret
bge_else.20264:
	ret
setup_startp_constants.2776:
	lw	t2, 4(t6)	! line 0
	blt	t1, zero, bge_else.20276	! line 1021-1036
	slli	t3, t1, 2	! line 1022
	add	t2, t2, t3	! line 1022
	lw	t2, 0(t2)	! line 1022
	lw	t3, 40(t2)	! line 1023-1035
	lw	t4, 4(t2)	! line 327
	flw	f0, 0(t0)	! line 1025
	lw	t5, 20(t2)	! line 1025
	flw	f1, 0(t5)	! line 1025
	fsub	f0, f0, f1	! line 1025
	fsw	f0, 0(t3)	! line 1025
	flw	f0, 4(t0)	! line 1026
	lw	t5, 20(t2)	! line 1026
	flw	f1, 4(t5)	! line 1026
	fsub	f0, f0, f1	! line 1026
	fsw	f0, 4(t3)	! line 1026
	flw	f0, 8(t0)	! line 1027
	lw	t5, 20(t2)	! line 1027
	flw	f1, 8(t5)	! line 1027
	fsub	f0, f0, f1	! line 1027
	fsw	f0, 8(t3)	! line 1027
	li	t5, 2	! line 1028
	sw	t0, -4(sp)	! line 1028-1034
	sw	t6, -8(sp)	! line 1028-1034
	sw	t1, -12(sp)	! line 1028-1034
	bne	t4, t5, beq_else.20277	! line 1028-1034
	lw	t2, 16(t2)	! line 1029-1030
	flw	f0, 0(t3)	! line 1030
	flw	f1, 4(t3)	! line 1030
	flw	f2, 8(t3)	! line 1030
	flw	f3, 0(t2)	! line 86
	fmul	f0, f0, f3	! line 86
	flw	f3, 4(t2)	! line 86
	fmul	f1, f1, f3	! line 86
	fadd	f0, f0, f1	! line 86
	flw	f1, 8(t2)	! line 86
	fmul	f1, f2, f1	! line 86
	fadd	f0, f0, f1	! line 1030
	fsw	f0, 12(t3)	! line 1029-1030
	jal	%zero, beq_cont.20278	! line 1028-1034
beq_else.20277:
	blt	t5, t4, bge_else.20279	! line 1031-1034
	jal	%zero, bge_cont.20280	! line 1031-1034
bge_else.20279:
	flw	f0, 0(t3)	! line 1032
	flw	f1, 4(t3)	! line 1032
	flw	f2, 8(t3)	! line 1032
	sw	t3, -16(sp)	! line 1032
	sw	t4, -20(sp)	! line 1032
	mv	tmp, ra	! line 1032
	mv	t0, t2	! line 1032
	subi	sp, sp, 24	! line 1032
	sw	ra, 0(sp)	! line 1032
	jal	ra, quadratic.2699	! line 1032
	lw	ra, 0(sp)	! line 1032
	addi	sp, sp, 24	! line 1032
	li	t0, 3	! line 1033
	lw	t1, -20(sp)	! line 1033
	bne	t1, t0, beq_else.20281	! line 1033
	la	tmp, l.14373
	flw	f1, 0(tmp)	! line 1033
	fsub	f0, f0, f1	! line 1033
	jal	%zero, beq_cont.20282	! line 1033
beq_else.20281:
beq_cont.20282:
	lw	t0, -16(sp)	! line 1033
	fsw	f0, 12(t0)	! line 1033
bge_cont.20280:
beq_cont.20278:
	lw	t0, -12(sp)	! line 1035
	subi	t1, t0, 1	! line 1035
	lw	t0, -4(sp)	! line 1035
	lw	t6, -8(sp)	! line 1035
	lw	tmp, 0(t6)	! line 1035
	jalr	%zero, tmp, 0	! line 1035
bge_else.20276:
	ret
is_outside.2796:
	lw	t1, 20(t0)	! line 1074-1083
	flw	f3, 0(t1)	! line 1074
	fsub	f0, f0, f3	! line 1074
	lw	t1, 20(t0)	! line 1075-1083
	li	t2, 1	! line 226
	flw	f3, 4(t1)	! line 1075
	fsub	f1, f1, f3	! line 1075
	lw	t1, 20(t0)	! line 1076-1083
	li	t3, 2	! line 236
	flw	f3, 8(t1)	! line 1076
	fsub	f2, f2, f3	! line 1076
	lw	t1, 4(t0)	! line 1077-1083
	bne	t1, t2, beq_else.20284	! line 138
	fabs	f0, f0	! line 1051
	lw	t1, 16(t0)	! line 1051
	flw	f3, 0(t1)	! line 1051
	fless	t1, f0, f3	! line 1051
	bne	t1, zero, beq_else.20285	! line 1051-1055
	li	t1, 0	! line 1055
	jal	%zero, beq_cont.20286	! line 1051-1055
beq_else.20285:
	fabs	f0, f1	! line 1052
	lw	t1, 16(t0)	! line 1052
	flw	f1, 4(t1)	! line 1052
	fless	t1, f0, f1	! line 1052
	bne	t1, zero, beq_else.20287	! line 1052-1054
	li	t1, 0	! line 1054
	jal	%zero, beq_cont.20288	! line 1052-1054
beq_else.20287:
	fabs	f0, f2	! line 1053
	lw	t1, 16(t0)	! line 1053
	flw	f1, 8(t1)	! line 1053
	fless	t1, f0, f1	! line 1053
beq_cont.20288:
beq_cont.20286:
	bne	t1, zero, beq_else.20289	! line 1050-1056
	lw	t0, 24(t0)	! line 1056
	xori	t0, t0, 1	! line 1056
	ret
beq_else.20289:
	lw	t0, 24(t0)	! line 1056
	ret
beq_else.20284:
	bne	t1, t3, beq_else.20290	! line 1080-1083
	lw	t1, 16(t0)	! line 1081
	flw	f3, 0(t1)	! line 86
	fmul	f0, f3, f0	! line 86
	flw	f3, 4(t1)	! line 86
	fmul	f1, f3, f1	! line 86
	fadd	f0, f0, f1	! line 86
	flw	f1, 8(t1)	! line 86
	fmul	f1, f1, f2	! line 86
	fadd	f0, f0, f1	! line 1061
	lw	t0, 24(t0)	! line 1062
	fisneg	t1, f0	! line 1062
	xor	t0, t0, t1	! line 1062
	xori	t0, t0, 1	! line 1062
	ret
beq_else.20290:
	sw	t0, -4(sp)	! line 1067
	mv	tmp, ra	! line 1067
	subi	sp, sp, 8	! line 1067
	sw	ra, 0(sp)	! line 1067
	jal	ra, quadratic.2699	! line 1067
	lw	ra, 0(sp)	! line 1067
	addi	sp, sp, 8	! line 1067
	lw	t0, -4(sp)	! line 1068-1069
	lw	t1, 4(t0)	! line 1068-1069
	li	t2, 3	! line 1068
	bne	t1, t2, beq_else.20291	! line 1068
	la	tmp, l.14373
	flw	f1, 0(tmp)	! line 1068
	fsub	f0, f0, f1	! line 1068
	jal	%zero, beq_cont.20292	! line 1068
beq_else.20291:
beq_cont.20292:
	lw	t0, 24(t0)	! line 1069
	fisneg	t1, f0	! line 1069
	xor	t0, t0, t1	! line 1069
	xori	t0, t0, 1	! line 1069
	ret
check_all_inside.2801:
	lw	t2, 4(t6)	! line 0
	slli	t3, t0, 2	! line 1088
	add	t3, t1, t3	! line 1088
	lw	t3, 0(t3)	! line 1088
	li	t4, -1	! line 1089
	bne	t3, t4, beq_else.20293	! line 1089-1096
	li	t0, 1	! line 1090
	ret
beq_else.20293:
	slli	t3, t3, 2	! line 1092
	add	t3, t2, t3	! line 1092
	lw	t3, 0(t3)	! line 1092
	lw	t4, 20(t3)	! line 1092
	flw	f3, 0(t4)	! line 1074
	fsub	f3, f0, f3	! line 1074
	lw	t4, 20(t3)	! line 1075-1083
	li	t5, 1	! line 226
	flw	f4, 4(t4)	! line 1075
	fsub	f4, f1, f4	! line 1075
	lw	t4, 20(t3)	! line 1076-1083
	li	s0, 2	! line 236
	flw	f5, 8(t4)	! line 1076
	fsub	f5, f2, f5	! line 1076
	lw	t4, 4(t3)	! line 1077-1083
	sw	t6, -4(sp)	! line 1092
	fsw	f2, -8(sp)	! line 1092
	fsw	f1, -12(sp)	! line 1092
	fsw	f0, -16(sp)	! line 1092
	sw	t2, -20(sp)	! line 1092
	sw	t1, -24(sp)	! line 1092
	sw	t0, -28(sp)	! line 1092
	bne	t4, t5, beq_else.20294	! line 1092
	fabs	f3, f3	! line 1051
	lw	t4, 16(t3)	! line 1051
	flw	f6, 0(t4)	! line 1051
	fless	t4, f3, f6	! line 1051
	bne	t4, zero, beq_else.20296	! line 1051-1055
	li	t4, 0	! line 1055
	jal	%zero, beq_cont.20297	! line 1051-1055
beq_else.20296:
	fabs	f3, f4	! line 1052
	lw	t4, 16(t3)	! line 1052
	flw	f4, 4(t4)	! line 1052
	fless	t4, f3, f4	! line 1052
	bne	t4, zero, beq_else.20298	! line 1052-1054
	li	t4, 0	! line 1054
	jal	%zero, beq_cont.20299	! line 1052-1054
beq_else.20298:
	fabs	f3, f5	! line 1053
	lw	t4, 16(t3)	! line 1053
	flw	f4, 8(t4)	! line 1053
	fless	t4, f3, f4	! line 1053
beq_cont.20299:
beq_cont.20297:
	bne	t4, zero, beq_else.20300	! line 1050-1056
	lw	t3, 24(t3)	! line 1056
	xori	t0, t3, 1	! line 1056
	jal	%zero, beq_cont.20301	! line 1050-1056
beq_else.20300:
	lw	t3, 24(t3)	! line 1056
	mv	t0, t3	! line 157
beq_cont.20301:
	jal	%zero, beq_cont.20295	! line 1092
beq_else.20294:
	bne	t4, s0, beq_else.20302	! line 1080-1083
	lw	t4, 16(t3)	! line 1081
	flw	f6, 0(t4)	! line 86
	fmul	f3, f6, f3	! line 86
	flw	f6, 4(t4)	! line 86
	fmul	f4, f6, f4	! line 86
	fadd	f3, f3, f4	! line 86
	flw	f4, 8(t4)	! line 86
	fmul	f4, f4, f5	! line 86
	fadd	f3, f3, f4	! line 1061
	lw	t3, 24(t3)	! line 1062
	fisneg	t4, f3	! line 1062
	xor	t3, t3, t4	! line 1062
	xori	t0, t3, 1	! line 1062
	jal	%zero, beq_cont.20303	! line 1080-1083
beq_else.20302:
	sw	t3, -32(sp)	! line 1067
	mv	tmp, ra	! line 1067
	mv	t0, t3	! line 1067
	fmv	f2, f5	! line 1067
	fmv	f1, f4	! line 1067
	fmv	f0, f3	! line 1067
	subi	sp, sp, 40	! line 1067
	sw	ra, 0(sp)	! line 1067
	jal	ra, quadratic.2699	! line 1067
	lw	ra, 0(sp)	! line 1067
	addi	sp, sp, 40	! line 1067
	lw	t0, -32(sp)	! line 1068-1069
	lw	t1, 4(t0)	! line 1068-1069
	li	t2, 3	! line 1068
	bne	t1, t2, beq_else.20304	! line 1068
	la	tmp, l.14373
	flw	f1, 0(tmp)	! line 1068
	fsub	f0, f0, f1	! line 1068
	jal	%zero, beq_cont.20305	! line 1068
beq_else.20304:
beq_cont.20305:
	lw	t0, 24(t0)	! line 1069
	fisneg	t1, f0	! line 1069
	xor	t0, t0, t1	! line 1069
	xori	t0, t0, 1	! line 1069
beq_cont.20303:
beq_cont.20295:
	bne	t0, zero, beq_else.20306	! line 1092-1095
	lw	t0, -28(sp)	! line 1095
	addi	t0, t0, 1	! line 1095
	slli	t1, t0, 2	! line 1088
	lw	t2, -24(sp)	! line 1088
	add	t1, t2, t1	! line 1088
	lw	t1, 0(t1)	! line 1088
	li	t3, -1	! line 1089
	bne	t1, t3, beq_else.20307	! line 1089-1096
	li	t0, 1	! line 1090
	ret
beq_else.20307:
	slli	t1, t1, 2	! line 1092
	lw	t3, -20(sp)	! line 1092
	add	t1, t3, t1	! line 1092
	lw	t1, 0(t1)	! line 1092
	flw	f0, -16(sp)	! line 1092
	flw	f1, -12(sp)	! line 1092
	flw	f2, -8(sp)	! line 1092
	sw	t0, -36(sp)	! line 1092
	mv	tmp, ra	! line 1092
	mv	t0, t1	! line 1092
	subi	sp, sp, 40	! line 1092
	sw	ra, 0(sp)	! line 1092
	jal	ra, is_outside.2796	! line 1092
	lw	ra, 0(sp)	! line 1092
	addi	sp, sp, 40	! line 1092
	bne	t0, zero, beq_else.20308	! line 1092-1095
	lw	t0, -36(sp)	! line 1095
	addi	t0, t0, 1	! line 1095
	flw	f0, -16(sp)	! line 1095
	flw	f1, -12(sp)	! line 1095
	flw	f2, -8(sp)	! line 1095
	lw	t1, -24(sp)	! line 1095
	lw	t6, -4(sp)	! line 1095
	lw	tmp, 0(t6)	! line 1095
	jalr	%zero, tmp, 0	! line 1095
beq_else.20308:
	li	t0, 0	! line 1093
	ret
beq_else.20306:
	li	t0, 0	! line 1093
	ret
shadow_check_and_group.2807:
	lw	t2, 36(t6)	! line 0
	lw	t3, 32(t6)	! line 0
	lw	t4, 28(t6)	! line 0
	lw	t5, 24(t6)	! line 0
	lw	s0, 20(t6)	! line 0
	lw	s1, 16(t6)	! line 0
	lw	s2, 12(t6)	! line 0
	sw	s1, -4(sp)	! line 0
	lw	s1, 8(t6)	! line 0
	sw	t6, -8(sp)	! line 0
	lw	t6, 4(t6)	! line 0
	sw	t6, -12(sp)	! line 1106
	slli	t6, t0, 2	! line 1106
	add	t6, t1, t6	! line 1106
	lw	t6, 0(t6)	! line 1106
	sw	t1, -16(sp)	! line 1106
	li	t1, -1	! line 1106
	bne	t6, t1, beq_else.20309	! line 1106-1131
	li	t0, 0	! line 1107
	ret
beq_else.20309:
	slli	t1, t6, 2	! line 857
	add	t1, s0, t1	! line 857
	lw	t1, 0(t1)	! line 857
	flw	f0, 0(s2)	! line 858
	sw	t0, -20(sp)	! line 858
	lw	t0, 20(t1)	! line 858
	flw	f1, 0(t0)	! line 858
	fsub	f0, f0, f1	! line 858
	li	t0, 1	! line 859
	flw	f1, 4(s2)	! line 859
	sw	s0, -24(sp)	! line 859
	lw	s0, 20(t1)	! line 859
	flw	f2, 4(s0)	! line 859
	fsub	f1, f1, f2	! line 859
	li	s0, 2	! line 860
	flw	f2, 8(s2)	! line 860
	sw	s2, -28(sp)	! line 860
	lw	s2, 20(t1)	! line 860
	flw	f3, 8(s2)	! line 860
	fsub	f2, f2, f3	! line 860
	slli	s2, t6, 2	! line 862
	add	s1, s1, s2	! line 862
	lw	s1, 0(s1)	! line 862
	lw	s2, 4(t1)	! line 863-869
	sw	t6, -32(sp)	! line 1110
	sw	t5, -36(sp)	! line 1110
	bne	s2, t0, beq_else.20310	! line 1110
	mv	t0, t1	! line 865
	mv	t6, t4	! line 865
	mv	t1, t2	! line 865
	mv	t2, s1	! line 865
	subi	sp, sp, 40	! line 865
	sw	ra, 0(sp)	! line 865
	lw	tmp, 0(t6)	! line 865
	jalr	ra, tmp, 0	! line 865
	lw	ra, 0(sp)	! line 865
	addi	sp, sp, 40	! line 865
	jal	%zero, beq_cont.20311	! line 1110
beq_else.20310:
	bne	s2, s0, beq_else.20312	! line 866-869
	flw	f3, 0(s1)	! line 828
	fisneg	t0, f3	! line 828
	bne	t0, zero, beq_else.20314	! line 828-832
	li	t0, 0	! line 832
	jal	%zero, beq_cont.20315	! line 828-832
beq_else.20314:
	flw	f3, 4(s1)	! line 830
	fmul	f0, f3, f0	! line 830
	flw	f3, 8(s1)	! line 830
	fmul	f1, f3, f1	! line 830
	fadd	f0, f0, f1	! line 830
	flw	f1, 12(s1)	! line 830
	fmul	f1, f1, f2	! line 830
	fadd	f0, f0, f1	! line 830
	fsw	f0, 0(t5)	! line 829-830
	li	t0, 1	! line 831
beq_cont.20315:
	jal	%zero, beq_cont.20313	! line 866-869
beq_else.20312:
	mv	t0, t1	! line 869
	mv	t6, t3	! line 869
	mv	t1, s1	! line 869
	subi	sp, sp, 40	! line 869
	sw	ra, 0(sp)	! line 869
	lw	tmp, 0(t6)	! line 869
	jalr	ra, tmp, 0	! line 869
	lw	ra, 0(sp)	! line 869
	addi	sp, sp, 40	! line 869
beq_cont.20313:
beq_cont.20311:
	lw	t1, -36(sp)	! line 1111
	flw	f0, 0(t1)	! line 1111
	bne	t0, zero, beq_else.20316	! line 1112
	li	t0, 0	! line 1112
	jal	%zero, beq_cont.20317	! line 1112
beq_else.20316:
	la	tmp, l.14927
	flw	f1, 0(tmp)	! line 1112
	fless	t0, f0, f1	! line 1112
beq_cont.20317:
	bne	t0, zero, beq_else.20318	! line 1112-1131
	lw	t0, -32(sp)	! line 1128
	slli	t0, t0, 2	! line 1128
	lw	t1, -24(sp)	! line 1128
	add	t0, t1, t0	! line 1128
	lw	t0, 0(t0)	! line 1128
	lw	t0, 24(t0)	! line 1128
	bne	t0, zero, beq_else.20319	! line 157
	li	t0, 0	! line 1131
	ret
beq_else.20319:
	lw	t0, -20(sp)	! line 1129
	addi	t0, t0, 1	! line 1129
	lw	t1, -16(sp)	! line 1129
	lw	t6, -8(sp)	! line 1129
	lw	tmp, 0(t6)	! line 1129
	jalr	%zero, tmp, 0	! line 1129
beq_else.20318:
	la	tmp, l.14928
	flw	f1, 0(tmp)	! line 1115
	fadd	f0, f1, f0	! line 1115
	lw	t0, -4(sp)	! line 1116
	flw	f1, 0(t0)	! line 1116
	fmul	f1, f1, f0	! line 1116
	lw	t1, -28(sp)	! line 1116
	flw	f2, 0(t1)	! line 1116
	fadd	f1, f1, f2	! line 1116
	flw	f2, 4(t0)	! line 1117
	fmul	f2, f2, f0	! line 1117
	flw	f3, 4(t1)	! line 1117
	fadd	f2, f2, f3	! line 1117
	flw	f3, 8(t0)	! line 1118
	fmul	f0, f3, f0	! line 1118
	flw	f3, 8(t1)	! line 1118
	fadd	f0, f0, f3	! line 1118
	lw	t1, -16(sp)	! line 1088
	lw	t0, 0(t1)	! line 1088
	li	t2, -1	! line 1089
	bne	t0, t2, beq_else.20320	! line 1119
	li	t0, 1	! line 1090
	jal	%zero, beq_cont.20321	! line 1119
beq_else.20320:
	slli	t0, t0, 2	! line 1092
	lw	t2, -24(sp)	! line 1092
	add	t0, t2, t0	! line 1092
	lw	t0, 0(t0)	! line 1092
	fsw	f0, -40(sp)	! line 1092
	fsw	f2, -44(sp)	! line 1092
	fsw	f1, -48(sp)	! line 1092
	mv	tmp, ra	! line 1092
	fmv	f7, f2	! line 1092
	fmv	f2, f0	! line 1092
	fmv	f0, f1	! line 1092
	fmv	f1, f7	! line 1092
	subi	sp, sp, 56	! line 1092
	sw	ra, 0(sp)	! line 1092
	jal	ra, is_outside.2796	! line 1092
	lw	ra, 0(sp)	! line 1092
	addi	sp, sp, 56	! line 1092
	bne	t0, zero, beq_else.20322	! line 1092-1095
	li	t0, 1	! line 1095
	flw	f0, -48(sp)	! line 1095
	flw	f1, -44(sp)	! line 1095
	flw	f2, -40(sp)	! line 1095
	lw	t1, -16(sp)	! line 1095
	lw	t6, -12(sp)	! line 1095
	subi	sp, sp, 56	! line 1095
	sw	ra, 0(sp)	! line 1095
	lw	tmp, 0(t6)	! line 1095
	jalr	ra, tmp, 0	! line 1095
	lw	ra, 0(sp)	! line 1095
	addi	sp, sp, 56	! line 1095
	jal	%zero, beq_cont.20323	! line 1092-1095
beq_else.20322:
	li	t0, 0	! line 1093
beq_cont.20323:
beq_cont.20321:
	bne	t0, zero, beq_else.20324	! line 1119-1122
	lw	t0, -20(sp)	! line 1122
	addi	t0, t0, 1	! line 1122
	lw	t1, -16(sp)	! line 1122
	lw	t6, -8(sp)	! line 1122
	lw	tmp, 0(t6)	! line 1122
	jalr	%zero, tmp, 0	! line 1122
beq_else.20324:
	li	t0, 1	! line 1120
	ret
shadow_check_one_or_group.2810:
	lw	t2, 8(t6)	! line 0
	lw	t3, 4(t6)	! line 0
	slli	t4, t0, 2	! line 1136
	add	t4, t1, t4	! line 1136
	lw	t4, 0(t4)	! line 1136
	li	t5, -1	! line 1137
	bne	t4, t5, beq_else.20325	! line 1137-1146
	li	t0, 0	! line 1138
	ret
beq_else.20325:
	slli	t4, t4, 2	! line 1140
	add	t4, t3, t4	! line 1140
	lw	t4, 0(t4)	! line 1140
	sw	t6, -4(sp)	! line 1141
	sw	t2, -8(sp)	! line 1141
	sw	t3, -12(sp)	! line 1141
	sw	t1, -16(sp)	! line 1141
	sw	t0, -20(sp)	! line 1141
	mv	t1, t4	! line 1141
	mv	t0, zero	! line 1141
	mv	t6, t2	! line 1141
	subi	sp, sp, 24	! line 1141
	sw	ra, 0(sp)	! line 1141
	lw	tmp, 0(t6)	! line 1141
	jalr	ra, tmp, 0	! line 1141
	lw	ra, 0(sp)	! line 1141
	addi	sp, sp, 24	! line 1141
	bne	t0, zero, beq_else.20326	! line 1142-1145
	lw	t0, -20(sp)	! line 1145
	addi	t0, t0, 1	! line 1145
	slli	t1, t0, 2	! line 1136
	lw	t2, -16(sp)	! line 1136
	add	t1, t2, t1	! line 1136
	lw	t1, 0(t1)	! line 1136
	li	t3, -1	! line 1137
	bne	t1, t3, beq_else.20327	! line 1137-1146
	li	t0, 0	! line 1138
	ret
beq_else.20327:
	slli	t1, t1, 2	! line 1140
	lw	t3, -12(sp)	! line 1140
	add	t1, t3, t1	! line 1140
	lw	t1, 0(t1)	! line 1140
	lw	t6, -8(sp)	! line 1141
	sw	t0, -24(sp)	! line 1141
	mv	t0, zero	! line 1141
	subi	sp, sp, 32	! line 1141
	sw	ra, 0(sp)	! line 1141
	lw	tmp, 0(t6)	! line 1141
	jalr	ra, tmp, 0	! line 1141
	lw	ra, 0(sp)	! line 1141
	addi	sp, sp, 32	! line 1141
	bne	t0, zero, beq_else.20328	! line 1142-1145
	lw	t0, -24(sp)	! line 1145
	addi	t0, t0, 1	! line 1145
	slli	t1, t0, 2	! line 1136
	lw	t2, -16(sp)	! line 1136
	add	t1, t2, t1	! line 1136
	lw	t1, 0(t1)	! line 1136
	li	t3, -1	! line 1137
	bne	t1, t3, beq_else.20329	! line 1137-1146
	li	t0, 0	! line 1138
	ret
beq_else.20329:
	slli	t1, t1, 2	! line 1140
	lw	t3, -12(sp)	! line 1140
	add	t1, t3, t1	! line 1140
	lw	t1, 0(t1)	! line 1140
	lw	t6, -8(sp)	! line 1141
	sw	t0, -28(sp)	! line 1141
	mv	t0, zero	! line 1141
	subi	sp, sp, 32	! line 1141
	sw	ra, 0(sp)	! line 1141
	lw	tmp, 0(t6)	! line 1141
	jalr	ra, tmp, 0	! line 1141
	lw	ra, 0(sp)	! line 1141
	addi	sp, sp, 32	! line 1141
	bne	t0, zero, beq_else.20330	! line 1142-1145
	lw	t0, -28(sp)	! line 1145
	addi	t0, t0, 1	! line 1145
	slli	t1, t0, 2	! line 1136
	lw	t2, -16(sp)	! line 1136
	add	t1, t2, t1	! line 1136
	lw	t1, 0(t1)	! line 1136
	li	t3, -1	! line 1137
	bne	t1, t3, beq_else.20331	! line 1137-1146
	li	t0, 0	! line 1138
	ret
beq_else.20331:
	slli	t1, t1, 2	! line 1140
	lw	t3, -12(sp)	! line 1140
	add	t1, t3, t1	! line 1140
	lw	t1, 0(t1)	! line 1140
	lw	t6, -8(sp)	! line 1141
	sw	t0, -32(sp)	! line 1141
	mv	t0, zero	! line 1141
	subi	sp, sp, 40	! line 1141
	sw	ra, 0(sp)	! line 1141
	lw	tmp, 0(t6)	! line 1141
	jalr	ra, tmp, 0	! line 1141
	lw	ra, 0(sp)	! line 1141
	addi	sp, sp, 40	! line 1141
	bne	t0, zero, beq_else.20332	! line 1142-1145
	lw	t0, -32(sp)	! line 1145
	addi	t0, t0, 1	! line 1145
	lw	t1, -16(sp)	! line 1145
	lw	t6, -4(sp)	! line 1145
	lw	tmp, 0(t6)	! line 1145
	jalr	%zero, tmp, 0	! line 1145
beq_else.20332:
	li	t0, 1	! line 1143
	ret
beq_else.20330:
	li	t0, 1	! line 1143
	ret
beq_else.20328:
	li	t0, 1	! line 1143
	ret
beq_else.20326:
	li	t0, 1	! line 1143
	ret
shadow_check_one_or_matrix.2813:
	lw	t2, 40(t6)	! line 0
	lw	t3, 36(t6)	! line 0
	lw	t4, 32(t6)	! line 0
	lw	t5, 28(t6)	! line 0
	lw	s0, 24(t6)	! line 0
	lw	s1, 20(t6)	! line 0
	lw	s2, 16(t6)	! line 0
	sw	s0, -4(sp)	! line 0
	lw	s0, 12(t6)	! line 0
	sw	s1, -8(sp)	! line 0
	lw	s1, 8(t6)	! line 0
	sw	t6, -12(sp)	! line 0
	lw	t6, 4(t6)	! line 0
	sw	t0, -16(sp)	! line 1151
	slli	t0, t0, 2	! line 1151
	add	t0, t1, t0	! line 1151
	lw	t0, 0(t0)	! line 1151
	sw	t1, -20(sp)	! line 1152
	lw	t1, 0(t0)	! line 1152
	sw	t6, -24(sp)	! line 1153
	li	t6, -1	! line 1153
	bne	t1, t6, beq_else.20333	! line 1153-1176
	li	t0, 0	! line 1154
	ret
beq_else.20333:
	li	t6, 99	! line 1157
	sw	t0, -28(sp)	! line 1157-1169
	bne	t1, t6, beq_else.20334	! line 1157-1169
	li	t0, 1	! line 1158
	jal	%zero, beq_cont.20335	! line 1157-1169
beq_else.20334:
	slli	t6, t1, 2	! line 857
	add	t6, s2, t6	! line 857
	lw	t6, 0(t6)	! line 857
	flw	f0, 0(s0)	! line 858
	lw	s2, 20(t6)	! line 858
	flw	f1, 0(s2)	! line 858
	fsub	f0, f0, f1	! line 858
	li	s2, 1	! line 859
	flw	f1, 4(s0)	! line 859
	lw	t0, 20(t6)	! line 859
	flw	f2, 4(t0)	! line 859
	fsub	f1, f1, f2	! line 859
	li	t0, 2	! line 860
	flw	f2, 8(s0)	! line 860
	lw	s0, 20(t6)	! line 860
	flw	f3, 8(s0)	! line 860
	fsub	f2, f2, f3	! line 860
	slli	t1, t1, 2	! line 862
	add	t1, s1, t1	! line 862
	lw	t1, 0(t1)	! line 862
	lw	s0, 4(t6)	! line 863-869
	sw	t5, -32(sp)	! line 1160
	bne	s0, s2, beq_else.20336	! line 1160
	mv	t0, t6	! line 865
	mv	t6, t4	! line 865
	mv	t5, t2	! line 865
	mv	t2, t1	! line 865
	mv	t1, t5	! line 865
	subi	sp, sp, 40	! line 865
	sw	ra, 0(sp)	! line 865
	lw	tmp, 0(t6)	! line 865
	jalr	ra, tmp, 0	! line 865
	lw	ra, 0(sp)	! line 865
	addi	sp, sp, 40	! line 865
	jal	%zero, beq_cont.20337	! line 1160
beq_else.20336:
	bne	s0, t0, beq_else.20338	! line 866-869
	flw	f3, 0(t1)	! line 828
	fisneg	t0, f3	! line 828
	bne	t0, zero, beq_else.20340	! line 828-832
	li	t0, 0	! line 832
	jal	%zero, beq_cont.20341	! line 828-832
beq_else.20340:
	flw	f3, 4(t1)	! line 830
	fmul	f0, f3, f0	! line 830
	flw	f3, 8(t1)	! line 830
	fmul	f1, f3, f1	! line 830
	fadd	f0, f0, f1	! line 830
	flw	f1, 12(t1)	! line 830
	fmul	f1, f1, f2	! line 830
	fadd	f0, f0, f1	! line 830
	fsw	f0, 0(t5)	! line 829-830
	li	t0, 1	! line 831
beq_cont.20341:
	jal	%zero, beq_cont.20339	! line 866-869
beq_else.20338:
	mv	t0, t6	! line 869
	mv	t6, t3	! line 869
	subi	sp, sp, 40	! line 869
	sw	ra, 0(sp)	! line 869
	lw	tmp, 0(t6)	! line 869
	jalr	ra, tmp, 0	! line 869
	lw	ra, 0(sp)	! line 869
	addi	sp, sp, 40	! line 869
beq_cont.20339:
beq_cont.20337:
	bne	t0, zero, beq_else.20342	! line 1163-1169
	li	t0, 0	! line 1169
	jal	%zero, beq_cont.20343	! line 1163-1169
beq_else.20342:
	lw	t0, -32(sp)	! line 1164
	flw	f0, 0(t0)	! line 1164
	la	tmp, l.14962
	flw	f1, 0(tmp)	! line 1164
	fless	t0, f0, f1	! line 1164
	bne	t0, zero, beq_else.20344	! line 1164-1168
	li	t0, 0	! line 1168
	jal	%zero, beq_cont.20345	! line 1164-1168
beq_else.20344:
	lw	t0, -28(sp)	! line 1136
	lw	t1, 4(t0)	! line 1136
	li	t2, -1	! line 1137
	bne	t1, t2, beq_else.20346	! line 1165
	li	t0, 0	! line 1138
	jal	%zero, beq_cont.20347	! line 1165
beq_else.20346:
	slli	t1, t1, 2	! line 1140
	lw	t2, -24(sp)	! line 1140
	add	t1, t2, t1	! line 1140
	lw	t1, 0(t1)	! line 1140
	lw	t6, -8(sp)	! line 1141
	mv	t0, zero	! line 1141
	subi	sp, sp, 40	! line 1141
	sw	ra, 0(sp)	! line 1141
	lw	tmp, 0(t6)	! line 1141
	jalr	ra, tmp, 0	! line 1141
	lw	ra, 0(sp)	! line 1141
	addi	sp, sp, 40	! line 1141
	bne	t0, zero, beq_else.20348	! line 1142-1145
	lw	t0, -28(sp)	! line 1136
	lw	t1, 8(t0)	! line 1136
	li	t2, -1	! line 1137
	bne	t1, t2, beq_else.20350	! line 1137-1146
	li	t0, 0	! line 1138
	jal	%zero, beq_cont.20351	! line 1137-1146
beq_else.20350:
	slli	t1, t1, 2	! line 1140
	lw	t2, -24(sp)	! line 1140
	add	t1, t2, t1	! line 1140
	lw	t1, 0(t1)	! line 1140
	lw	t6, -8(sp)	! line 1141
	mv	t0, zero	! line 1141
	subi	sp, sp, 40	! line 1141
	sw	ra, 0(sp)	! line 1141
	lw	tmp, 0(t6)	! line 1141
	jalr	ra, tmp, 0	! line 1141
	lw	ra, 0(sp)	! line 1141
	addi	sp, sp, 40	! line 1141
	bne	t0, zero, beq_else.20352	! line 1142-1145
	lw	t0, -28(sp)	! line 1136
	lw	t1, 12(t0)	! line 1136
	li	t2, -1	! line 1137
	bne	t1, t2, beq_else.20354	! line 1137-1146
	li	t0, 0	! line 1138
	jal	%zero, beq_cont.20355	! line 1137-1146
beq_else.20354:
	slli	t1, t1, 2	! line 1140
	lw	t2, -24(sp)	! line 1140
	add	t1, t2, t1	! line 1140
	lw	t1, 0(t1)	! line 1140
	lw	t6, -8(sp)	! line 1141
	mv	t0, zero	! line 1141
	subi	sp, sp, 40	! line 1141
	sw	ra, 0(sp)	! line 1141
	lw	tmp, 0(t6)	! line 1141
	jalr	ra, tmp, 0	! line 1141
	lw	ra, 0(sp)	! line 1141
	addi	sp, sp, 40	! line 1141
	bne	t0, zero, beq_else.20356	! line 1142-1145
	li	t0, 4	! line 1145
	lw	t1, -28(sp)	! line 1145
	lw	t6, -4(sp)	! line 1145
	subi	sp, sp, 40	! line 1145
	sw	ra, 0(sp)	! line 1145
	lw	tmp, 0(t6)	! line 1145
	jalr	ra, tmp, 0	! line 1145
	lw	ra, 0(sp)	! line 1145
	addi	sp, sp, 40	! line 1145
	jal	%zero, beq_cont.20357	! line 1142-1145
beq_else.20356:
	li	t0, 1	! line 1143
beq_cont.20357:
beq_cont.20355:
	jal	%zero, beq_cont.20353	! line 1142-1145
beq_else.20352:
	li	t0, 1	! line 1143
beq_cont.20353:
beq_cont.20351:
	jal	%zero, beq_cont.20349	! line 1142-1145
beq_else.20348:
	li	t0, 1	! line 1143
beq_cont.20349:
beq_cont.20347:
	bne	t0, zero, beq_else.20358	! line 1165-1167
	li	t0, 0	! line 1167
	jal	%zero, beq_cont.20359	! line 1165-1167
beq_else.20358:
	li	t0, 1	! line 1166
beq_cont.20359:
beq_cont.20345:
beq_cont.20343:
beq_cont.20335:
	bne	t0, zero, beq_else.20360	! line 1156-1176
	lw	t0, -16(sp)	! line 1176
	addi	t0, t0, 1	! line 1176
	lw	t1, -20(sp)	! line 1176
	lw	t6, -12(sp)	! line 1176
	lw	tmp, 0(t6)	! line 1176
	jalr	%zero, tmp, 0	! line 1176
beq_else.20360:
	lw	t0, -28(sp)	! line 1136
	lw	t1, 4(t0)	! line 1136
	li	t2, -1	! line 1137
	bne	t1, t2, beq_else.20361	! line 1171
	li	t0, 0	! line 1138
	jal	%zero, beq_cont.20362	! line 1171
beq_else.20361:
	slli	t1, t1, 2	! line 1140
	lw	t2, -24(sp)	! line 1140
	add	t1, t2, t1	! line 1140
	lw	t1, 0(t1)	! line 1140
	lw	t6, -8(sp)	! line 1141
	mv	t0, zero	! line 1141
	subi	sp, sp, 40	! line 1141
	sw	ra, 0(sp)	! line 1141
	lw	tmp, 0(t6)	! line 1141
	jalr	ra, tmp, 0	! line 1141
	lw	ra, 0(sp)	! line 1141
	addi	sp, sp, 40	! line 1141
	bne	t0, zero, beq_else.20363	! line 1142-1145
	lw	t0, -28(sp)	! line 1136
	lw	t1, 8(t0)	! line 1136
	li	t2, -1	! line 1137
	bne	t1, t2, beq_else.20365	! line 1137-1146
	li	t0, 0	! line 1138
	jal	%zero, beq_cont.20366	! line 1137-1146
beq_else.20365:
	slli	t1, t1, 2	! line 1140
	lw	t2, -24(sp)	! line 1140
	add	t1, t2, t1	! line 1140
	lw	t1, 0(t1)	! line 1140
	lw	t6, -8(sp)	! line 1141
	mv	t0, zero	! line 1141
	subi	sp, sp, 40	! line 1141
	sw	ra, 0(sp)	! line 1141
	lw	tmp, 0(t6)	! line 1141
	jalr	ra, tmp, 0	! line 1141
	lw	ra, 0(sp)	! line 1141
	addi	sp, sp, 40	! line 1141
	bne	t0, zero, beq_else.20367	! line 1142-1145
	lw	t0, -28(sp)	! line 1136
	lw	t1, 12(t0)	! line 1136
	li	t2, -1	! line 1137
	bne	t1, t2, beq_else.20369	! line 1137-1146
	li	t0, 0	! line 1138
	jal	%zero, beq_cont.20370	! line 1137-1146
beq_else.20369:
	slli	t1, t1, 2	! line 1140
	lw	t2, -24(sp)	! line 1140
	add	t1, t2, t1	! line 1140
	lw	t1, 0(t1)	! line 1140
	lw	t6, -8(sp)	! line 1141
	mv	t0, zero	! line 1141
	subi	sp, sp, 40	! line 1141
	sw	ra, 0(sp)	! line 1141
	lw	tmp, 0(t6)	! line 1141
	jalr	ra, tmp, 0	! line 1141
	lw	ra, 0(sp)	! line 1141
	addi	sp, sp, 40	! line 1141
	bne	t0, zero, beq_else.20371	! line 1142-1145
	li	t0, 4	! line 1145
	lw	t1, -28(sp)	! line 1145
	lw	t6, -4(sp)	! line 1145
	subi	sp, sp, 40	! line 1145
	sw	ra, 0(sp)	! line 1145
	lw	tmp, 0(t6)	! line 1145
	jalr	ra, tmp, 0	! line 1145
	lw	ra, 0(sp)	! line 1145
	addi	sp, sp, 40	! line 1145
	jal	%zero, beq_cont.20372	! line 1142-1145
beq_else.20371:
	li	t0, 1	! line 1143
beq_cont.20372:
beq_cont.20370:
	jal	%zero, beq_cont.20368	! line 1142-1145
beq_else.20367:
	li	t0, 1	! line 1143
beq_cont.20368:
beq_cont.20366:
	jal	%zero, beq_cont.20364	! line 1142-1145
beq_else.20363:
	li	t0, 1	! line 1143
beq_cont.20364:
beq_cont.20362:
	bne	t0, zero, beq_else.20373	! line 1171-1174
	lw	t0, -16(sp)	! line 1174
	addi	t0, t0, 1	! line 1174
	lw	t1, -20(sp)	! line 1174
	lw	t6, -12(sp)	! line 1174
	lw	tmp, 0(t6)	! line 1174
	jalr	%zero, tmp, 0	! line 1174
beq_else.20373:
	li	t0, 1	! line 1172
	ret
solve_each_element.2816:
	lw	t3, 44(t6)	! line 0
	lw	t4, 40(t6)	! line 0
	lw	t5, 36(t6)	! line 0
	lw	s0, 32(t6)	! line 0
	lw	s1, 28(t6)	! line 0
	lw	s2, 24(t6)	! line 0
	sw	t3, -4(sp)	! line 0
	lw	t3, 20(t6)	! line 0
	sw	s2, -8(sp)	! line 0
	lw	s2, 16(t6)	! line 0
	sw	s2, -12(sp)	! line 0
	lw	s2, 12(t6)	! line 0
	sw	s2, -16(sp)	! line 0
	lw	s2, 8(t6)	! line 0
	sw	s2, -20(sp)	! line 0
	lw	s2, 4(t6)	! line 0
	sw	s2, -24(sp)	! line 1185
	slli	s2, t0, 2	! line 1185
	add	s2, t1, s2	! line 1185
	lw	s2, 0(s2)	! line 1185
	sw	t1, -28(sp)	! line 1186
	li	t1, -1	! line 1186
	bne	s2, t1, beq_else.20374	! line 1186-1221
	ret
beq_else.20374:
	slli	t1, s2, 2	! line 778
	add	t1, t3, t1	! line 778
	lw	t1, 0(t1)	! line 778
	flw	f0, 0(t4)	! line 780
	sw	t6, -32(sp)	! line 780
	lw	t6, 20(t1)	! line 780
	flw	f1, 0(t6)	! line 780
	fsub	f0, f0, f1	! line 780
	li	t6, 1	! line 781
	flw	f1, 4(t4)	! line 781
	sw	t0, -36(sp)	! line 781
	lw	t0, 20(t1)	! line 781
	flw	f2, 4(t0)	! line 781
	fsub	f1, f1, f2	! line 781
	li	t0, 2	! line 782
	flw	f2, 8(t4)	! line 782
	sw	t4, -40(sp)	! line 782
	lw	t4, 20(t1)	! line 782
	flw	f3, 8(t4)	! line 782
	fsub	f2, f2, f3	! line 782
	lw	t4, 4(t1)	! line 783-787
	sw	t2, -44(sp)	! line 1188
	sw	t3, -48(sp)	! line 1188
	sw	s2, -52(sp)	! line 1188
	bne	t4, t6, beq_else.20376	! line 1188
	fsw	f0, -56(sp)	! line 693
	fsw	f2, -60(sp)	! line 693
	fsw	f1, -64(sp)	! line 693
	sw	t1, -68(sp)	! line 693
	sw	s1, -72(sp)	! line 693
	mv	t4, t0	! line 693
	mv	t3, t6	! line 693
	mv	t0, t1	! line 693
	mv	t6, s1	! line 693
	mv	t1, t2	! line 693
	mv	t2, zero	! line 693
	subi	sp, sp, 80	! line 693
	sw	ra, 0(sp)	! line 693
	lw	tmp, 0(t6)	! line 693
	jalr	ra, tmp, 0	! line 693
	lw	ra, 0(sp)	! line 693
	addi	sp, sp, 80	! line 693
	bne	t0, zero, beq_else.20378	! line 693-696
	li	t2, 1	! line 694
	li	t3, 2	! line 694
	flw	f0, -64(sp)	! line 694
	flw	f1, -60(sp)	! line 694
	flw	f2, -56(sp)	! line 694
	lw	t0, -68(sp)	! line 694
	lw	t1, -44(sp)	! line 694
	lw	t6, -72(sp)	! line 694
	mv	t4, zero	! line 694
	subi	sp, sp, 80	! line 694
	sw	ra, 0(sp)	! line 694
	lw	tmp, 0(t6)	! line 694
	jalr	ra, tmp, 0	! line 694
	lw	ra, 0(sp)	! line 694
	addi	sp, sp, 80	! line 694
	bne	t0, zero, beq_else.20380	! line 694-696
	li	t2, 2	! line 695
	li	t4, 1	! line 695
	flw	f0, -60(sp)	! line 695
	flw	f1, -56(sp)	! line 695
	flw	f2, -64(sp)	! line 695
	lw	t0, -68(sp)	! line 695
	lw	t1, -44(sp)	! line 695
	lw	t6, -72(sp)	! line 695
	mv	t3, zero	! line 695
	subi	sp, sp, 80	! line 695
	sw	ra, 0(sp)	! line 695
	lw	tmp, 0(t6)	! line 695
	jalr	ra, tmp, 0	! line 695
	lw	ra, 0(sp)	! line 695
	addi	sp, sp, 80	! line 695
	bne	t0, zero, beq_else.20382	! line 695-696
	li	t0, 0	! line 696
	jal	%zero, beq_cont.20383	! line 695-696
beq_else.20382:
	li	t0, 3	! line 695
beq_cont.20383:
	jal	%zero, beq_cont.20381	! line 694-696
beq_else.20380:
	li	t0, 2	! line 694
beq_cont.20381:
	jal	%zero, beq_cont.20379	! line 693-696
beq_else.20378:
	li	t0, 1	! line 693
beq_cont.20379:
	jal	%zero, beq_cont.20377	! line 1188
beq_else.20376:
	bne	t4, t0, beq_else.20384	! line 786-787
	mv	t0, t1	! line 786
	mv	t6, t5	! line 786
	mv	t1, t2	! line 786
	subi	sp, sp, 80	! line 786
	sw	ra, 0(sp)	! line 786
	lw	tmp, 0(t6)	! line 786
	jalr	ra, tmp, 0	! line 786
	lw	ra, 0(sp)	! line 786
	addi	sp, sp, 80	! line 786
	jal	%zero, beq_cont.20385	! line 786-787
beq_else.20384:
	mv	t0, t1	! line 787
	mv	t6, s0	! line 787
	mv	t1, t2	! line 787
	subi	sp, sp, 80	! line 787
	sw	ra, 0(sp)	! line 787
	lw	tmp, 0(t6)	! line 787
	jalr	ra, tmp, 0	! line 787
	lw	ra, 0(sp)	! line 787
	addi	sp, sp, 80	! line 787
beq_cont.20385:
beq_cont.20377:
	bne	t0, zero, beq_else.20386	! line 1189-1219
	lw	t0, -52(sp)	! line 1217
	slli	t0, t0, 2	! line 1217
	lw	t1, -48(sp)	! line 1217
	add	t0, t1, t0	! line 1217
	lw	t0, 0(t0)	! line 1217
	lw	t0, 24(t0)	! line 1217
	bne	t0, zero, beq_else.20387	! line 157
	ret
beq_else.20387:
	lw	t0, -36(sp)	! line 1218
	addi	t0, t0, 1	! line 1218
	lw	t1, -28(sp)	! line 1218
	lw	t2, -44(sp)	! line 1218
	lw	t6, -32(sp)	! line 1218
	lw	tmp, 0(t6)	! line 1218
	jalr	%zero, tmp, 0	! line 1218
beq_else.20386:
	lw	t1, -8(sp)	! line 1193
	flw	f0, 0(t1)	! line 1193
	la	tmp, l.14330
	flw	f1, 0(tmp)	! line 1195
	fless	t1, f1, f0	! line 1195
	bne	t1, zero, beq_else.20389	! line 1195-1212
	jal	%zero, beq_cont.20390	! line 1195-1212
beq_else.20389:
	lw	t1, -4(sp)	! line 1196
	flw	f1, 0(t1)	! line 1196
	fless	t2, f0, f1	! line 1196
	bne	t2, zero, beq_else.20391	! line 1196-1211
	jal	%zero, beq_cont.20392	! line 1196-1211
beq_else.20391:
	la	tmp, l.14928
	flw	f1, 0(tmp)	! line 1198
	fadd	f0, f1, f0	! line 1198
	lw	t2, -44(sp)	! line 1199
	flw	f1, 0(t2)	! line 1199
	fmul	f1, f1, f0	! line 1199
	lw	t3, -40(sp)	! line 1199
	flw	f2, 0(t3)	! line 1199
	fadd	f1, f1, f2	! line 1199
	flw	f2, 4(t2)	! line 1200
	fmul	f2, f2, f0	! line 1200
	flw	f3, 4(t3)	! line 1200
	fadd	f2, f2, f3	! line 1200
	flw	f3, 8(t2)	! line 1201
	fmul	f3, f3, f0	! line 1201
	flw	f4, 8(t3)	! line 1201
	fadd	f3, f3, f4	! line 1201
	lw	t3, -28(sp)	! line 1088
	lw	t4, 0(t3)	! line 1088
	li	t5, -1	! line 1089
	sw	t0, -76(sp)	! line 1202
	fsw	f3, -80(sp)	! line 1202
	fsw	f2, -84(sp)	! line 1202
	fsw	f1, -88(sp)	! line 1202
	fsw	f0, -92(sp)	! line 1202
	bne	t4, t5, beq_else.20393	! line 1202
	li	t0, 1	! line 1090
	jal	%zero, beq_cont.20394	! line 1202
beq_else.20393:
	slli	t4, t4, 2	! line 1092
	lw	t5, -48(sp)	! line 1092
	add	t4, t5, t4	! line 1092
	lw	t4, 0(t4)	! line 1092
	mv	tmp, ra	! line 1092
	mv	t0, t4	! line 1092
	fmv	f0, f1	! line 1092
	fmv	f1, f2	! line 1092
	fmv	f2, f3	! line 1092
	subi	sp, sp, 96	! line 1092
	sw	ra, 0(sp)	! line 1092
	jal	ra, is_outside.2796	! line 1092
	lw	ra, 0(sp)	! line 1092
	addi	sp, sp, 96	! line 1092
	bne	t0, zero, beq_else.20395	! line 1092-1095
	li	t0, 1	! line 1095
	flw	f0, -88(sp)	! line 1095
	flw	f1, -84(sp)	! line 1095
	flw	f2, -80(sp)	! line 1095
	lw	t1, -28(sp)	! line 1095
	lw	t6, -24(sp)	! line 1095
	subi	sp, sp, 96	! line 1095
	sw	ra, 0(sp)	! line 1095
	lw	tmp, 0(t6)	! line 1095
	jalr	ra, tmp, 0	! line 1095
	lw	ra, 0(sp)	! line 1095
	addi	sp, sp, 96	! line 1095
	jal	%zero, beq_cont.20396	! line 1092-1095
beq_else.20395:
	li	t0, 0	! line 1093
beq_cont.20396:
beq_cont.20394:
	bne	t0, zero, beq_else.20397	! line 1202-1209
	jal	%zero, beq_cont.20398	! line 1202-1209
beq_else.20397:
	lw	t0, -4(sp)	! line 1204
	flw	f0, -92(sp)	! line 1204
	fsw	f0, 0(t0)	! line 1204
	lw	t0, -16(sp)	! line 42
	flw	f0, -88(sp)	! line 42
	fsw	f0, 0(t0)	! line 42
	flw	f0, -84(sp)	! line 43
	fsw	f0, 4(t0)	! line 43
	flw	f0, -80(sp)	! line 1205
	fsw	f0, 8(t0)	! line 1205
	lw	t0, -20(sp)	! line 1206
	lw	t1, -52(sp)	! line 1206
	sw	t1, 0(t0)	! line 1206
	lw	t0, -12(sp)	! line 1207
	lw	t1, -76(sp)	! line 1207
	sw	t1, 0(t0)	! line 1207
beq_cont.20398:
beq_cont.20392:
beq_cont.20390:
	lw	t0, -36(sp)	! line 1213
	addi	t0, t0, 1	! line 1213
	lw	t1, -28(sp)	! line 1213
	lw	t2, -44(sp)	! line 1213
	lw	t6, -32(sp)	! line 1213
	lw	tmp, 0(t6)	! line 1213
	jalr	%zero, tmp, 0	! line 1213
solve_one_or_network.2820:
	lw	t3, 8(t6)	! line 0
	lw	t4, 4(t6)	! line 0
	slli	t5, t0, 2	! line 1226
	add	t5, t1, t5	! line 1226
	lw	t5, 0(t5)	! line 1226
	li	s0, -1	! line 1227
	bne	t5, s0, beq_else.20399	! line 1227-1231
	ret
beq_else.20399:
	slli	t5, t5, 2	! line 1228
	add	t5, t4, t5	! line 1228
	lw	t5, 0(t5)	! line 1228
	sw	t6, -4(sp)	! line 1229
	sw	t2, -8(sp)	! line 1229
	sw	t3, -12(sp)	! line 1229
	sw	t4, -16(sp)	! line 1229
	sw	t1, -20(sp)	! line 1229
	sw	t0, -24(sp)	! line 1229
	mv	t1, t5	! line 1229
	mv	t0, zero	! line 1229
	mv	t6, t3	! line 1229
	subi	sp, sp, 32	! line 1229
	sw	ra, 0(sp)	! line 1229
	lw	tmp, 0(t6)	! line 1229
	jalr	ra, tmp, 0	! line 1229
	lw	ra, 0(sp)	! line 1229
	addi	sp, sp, 32	! line 1229
	lw	t0, -24(sp)	! line 1230
	addi	t0, t0, 1	! line 1230
	slli	t1, t0, 2	! line 1226
	lw	t2, -20(sp)	! line 1226
	add	t1, t2, t1	! line 1226
	lw	t1, 0(t1)	! line 1226
	li	t3, -1	! line 1227
	bne	t1, t3, beq_else.20401	! line 1227-1231
	ret
beq_else.20401:
	slli	t1, t1, 2	! line 1228
	lw	t3, -16(sp)	! line 1228
	add	t1, t3, t1	! line 1228
	lw	t1, 0(t1)	! line 1228
	lw	t4, -8(sp)	! line 1229
	lw	t6, -12(sp)	! line 1229
	sw	t0, -28(sp)	! line 1229
	mv	t2, t4	! line 1229
	mv	t0, zero	! line 1229
	subi	sp, sp, 32	! line 1229
	sw	ra, 0(sp)	! line 1229
	lw	tmp, 0(t6)	! line 1229
	jalr	ra, tmp, 0	! line 1229
	lw	ra, 0(sp)	! line 1229
	addi	sp, sp, 32	! line 1229
	lw	t0, -28(sp)	! line 1230
	addi	t0, t0, 1	! line 1230
	slli	t1, t0, 2	! line 1226
	lw	t2, -20(sp)	! line 1226
	add	t1, t2, t1	! line 1226
	lw	t1, 0(t1)	! line 1226
	li	t3, -1	! line 1227
	bne	t1, t3, beq_else.20403	! line 1227-1231
	ret
beq_else.20403:
	slli	t1, t1, 2	! line 1228
	lw	t3, -16(sp)	! line 1228
	add	t1, t3, t1	! line 1228
	lw	t1, 0(t1)	! line 1228
	lw	t4, -8(sp)	! line 1229
	lw	t6, -12(sp)	! line 1229
	sw	t0, -32(sp)	! line 1229
	mv	t2, t4	! line 1229
	mv	t0, zero	! line 1229
	subi	sp, sp, 40	! line 1229
	sw	ra, 0(sp)	! line 1229
	lw	tmp, 0(t6)	! line 1229
	jalr	ra, tmp, 0	! line 1229
	lw	ra, 0(sp)	! line 1229
	addi	sp, sp, 40	! line 1229
	lw	t0, -32(sp)	! line 1230
	addi	t0, t0, 1	! line 1230
	slli	t1, t0, 2	! line 1226
	lw	t2, -20(sp)	! line 1226
	add	t1, t2, t1	! line 1226
	lw	t1, 0(t1)	! line 1226
	li	t3, -1	! line 1227
	bne	t1, t3, beq_else.20405	! line 1227-1231
	ret
beq_else.20405:
	slli	t1, t1, 2	! line 1228
	lw	t3, -16(sp)	! line 1228
	add	t1, t3, t1	! line 1228
	lw	t1, 0(t1)	! line 1228
	lw	t3, -8(sp)	! line 1229
	lw	t6, -12(sp)	! line 1229
	sw	t0, -36(sp)	! line 1229
	mv	t2, t3	! line 1229
	mv	t0, zero	! line 1229
	subi	sp, sp, 40	! line 1229
	sw	ra, 0(sp)	! line 1229
	lw	tmp, 0(t6)	! line 1229
	jalr	ra, tmp, 0	! line 1229
	lw	ra, 0(sp)	! line 1229
	addi	sp, sp, 40	! line 1229
	lw	t0, -36(sp)	! line 1230
	addi	t0, t0, 1	! line 1230
	lw	t1, -20(sp)	! line 1230
	lw	t2, -8(sp)	! line 1230
	lw	t6, -4(sp)	! line 1230
	lw	tmp, 0(t6)	! line 1230
	jalr	%zero, tmp, 0	! line 1230
trace_or_matrix.2824:
	lw	t3, 44(t6)	! line 0
	lw	t4, 40(t6)	! line 0
	lw	t5, 36(t6)	! line 0
	lw	s0, 32(t6)	! line 0
	lw	s1, 28(t6)	! line 0
	lw	s2, 24(t6)	! line 0
	sw	t3, -4(sp)	! line 0
	lw	t3, 20(t6)	! line 0
	sw	t3, -8(sp)	! line 0
	lw	t3, 16(t6)	! line 0
	sw	s2, -12(sp)	! line 0
	lw	s2, 12(t6)	! line 0
	sw	s0, -16(sp)	! line 0
	lw	s0, 8(t6)	! line 0
	sw	t6, -20(sp)	! line 0
	lw	t6, 4(t6)	! line 0
	sw	t0, -24(sp)	! line 1236
	slli	t0, t0, 2	! line 1236
	add	t0, t1, t0	! line 1236
	lw	t0, 0(t0)	! line 1236
	sw	t1, -28(sp)	! line 1237
	lw	t1, 0(t0)	! line 1237
	sw	t5, -32(sp)	! line 1238
	li	t5, -1	! line 1238
	bne	t1, t5, beq_else.20407	! line 1238-1255
	ret
beq_else.20407:
	sw	s1, -36(sp)	! line 1241
	li	s1, 99	! line 1241
	sw	t4, -40(sp)	! line 1241-1253
	sw	t3, -44(sp)	! line 1241-1253
	sw	t2, -48(sp)	! line 1241-1253
	sw	s2, -52(sp)	! line 1241-1253
	sw	t6, -56(sp)	! line 1241-1253
	bne	t1, s1, beq_else.20409	! line 1241-1253
	lw	t1, 4(t0)	! line 1226
	bne	t1, t5, beq_else.20411	! line 1227-1231
	jal	%zero, beq_cont.20412	! line 1227-1231
beq_else.20411:
	slli	t1, t1, 2	! line 1228
	add	t1, t6, t1	! line 1228
	lw	t1, 0(t1)	! line 1228
	sw	t0, -60(sp)	! line 1229
	mv	t0, zero	! line 1229
	mv	t6, s2	! line 1229
	subi	sp, sp, 64	! line 1229
	sw	ra, 0(sp)	! line 1229
	lw	tmp, 0(t6)	! line 1229
	jalr	ra, tmp, 0	! line 1229
	lw	ra, 0(sp)	! line 1229
	addi	sp, sp, 64	! line 1229
	lw	t0, -60(sp)	! line 1226
	lw	t1, 8(t0)	! line 1226
	li	t2, -1	! line 1227
	bne	t1, t2, beq_else.20413	! line 1227-1231
	jal	%zero, beq_cont.20414	! line 1227-1231
beq_else.20413:
	slli	t1, t1, 2	! line 1228
	lw	t2, -56(sp)	! line 1228
	add	t1, t2, t1	! line 1228
	lw	t1, 0(t1)	! line 1228
	lw	t3, -48(sp)	! line 1229
	lw	t6, -52(sp)	! line 1229
	mv	t2, t3	! line 1229
	mv	t0, zero	! line 1229
	subi	sp, sp, 64	! line 1229
	sw	ra, 0(sp)	! line 1229
	lw	tmp, 0(t6)	! line 1229
	jalr	ra, tmp, 0	! line 1229
	lw	ra, 0(sp)	! line 1229
	addi	sp, sp, 64	! line 1229
	lw	t0, -60(sp)	! line 1226
	lw	t1, 12(t0)	! line 1226
	li	t2, -1	! line 1227
	bne	t1, t2, beq_else.20415	! line 1227-1231
	jal	%zero, beq_cont.20416	! line 1227-1231
beq_else.20415:
	slli	t1, t1, 2	! line 1228
	lw	t2, -56(sp)	! line 1228
	add	t1, t2, t1	! line 1228
	lw	t1, 0(t1)	! line 1228
	lw	t3, -48(sp)	! line 1229
	lw	t6, -52(sp)	! line 1229
	mv	t2, t3	! line 1229
	mv	t0, zero	! line 1229
	subi	sp, sp, 64	! line 1229
	sw	ra, 0(sp)	! line 1229
	lw	tmp, 0(t6)	! line 1229
	jalr	ra, tmp, 0	! line 1229
	lw	ra, 0(sp)	! line 1229
	addi	sp, sp, 64	! line 1229
	li	t0, 4	! line 1230
	lw	t1, -60(sp)	! line 1230
	lw	t2, -48(sp)	! line 1230
	lw	t6, -44(sp)	! line 1230
	subi	sp, sp, 64	! line 1230
	sw	ra, 0(sp)	! line 1230
	lw	tmp, 0(t6)	! line 1230
	jalr	ra, tmp, 0	! line 1230
	lw	ra, 0(sp)	! line 1230
	addi	sp, sp, 64	! line 1230
beq_cont.20416:
beq_cont.20414:
beq_cont.20412:
	jal	%zero, beq_cont.20410	! line 1241-1253
beq_else.20409:
	slli	t1, t1, 2	! line 778
	add	t1, s0, t1	! line 778
	lw	t1, 0(t1)	! line 778
	flw	f0, 0(t4)	! line 780
	lw	t5, 20(t1)	! line 780
	flw	f1, 0(t5)	! line 780
	fsub	f0, f0, f1	! line 780
	li	t5, 1	! line 781
	flw	f1, 4(t4)	! line 781
	lw	s0, 20(t1)	! line 781
	flw	f2, 4(s0)	! line 781
	fsub	f1, f1, f2	! line 781
	li	s0, 2	! line 782
	flw	f2, 8(t4)	! line 782
	lw	s1, 20(t1)	! line 782
	flw	f3, 8(s1)	! line 782
	fsub	f2, f2, f3	! line 782
	lw	s1, 4(t1)	! line 783-787
	sw	t0, -60(sp)	! line 1246
	bne	s1, t5, beq_else.20417	! line 1246
	lw	s1, -36(sp)	! line 693
	fsw	f0, -64(sp)	! line 693
	fsw	f2, -68(sp)	! line 693
	fsw	f1, -72(sp)	! line 693
	sw	t1, -76(sp)	! line 693
	mv	t4, s0	! line 693
	mv	t3, t5	! line 693
	mv	t0, t1	! line 693
	mv	t6, s1	! line 693
	mv	t1, t2	! line 693
	mv	t2, zero	! line 693
	subi	sp, sp, 80	! line 693
	sw	ra, 0(sp)	! line 693
	lw	tmp, 0(t6)	! line 693
	jalr	ra, tmp, 0	! line 693
	lw	ra, 0(sp)	! line 693
	addi	sp, sp, 80	! line 693
	bne	t0, zero, beq_else.20419	! line 693-696
	li	t2, 1	! line 694
	li	t3, 2	! line 694
	flw	f0, -72(sp)	! line 694
	flw	f1, -68(sp)	! line 694
	flw	f2, -64(sp)	! line 694
	lw	t0, -76(sp)	! line 694
	lw	t1, -48(sp)	! line 694
	lw	t6, -36(sp)	! line 694
	mv	t4, zero	! line 694
	subi	sp, sp, 80	! line 694
	sw	ra, 0(sp)	! line 694
	lw	tmp, 0(t6)	! line 694
	jalr	ra, tmp, 0	! line 694
	lw	ra, 0(sp)	! line 694
	addi	sp, sp, 80	! line 694
	bne	t0, zero, beq_else.20421	! line 694-696
	li	t2, 2	! line 695
	li	t4, 1	! line 695
	flw	f0, -68(sp)	! line 695
	flw	f1, -64(sp)	! line 695
	flw	f2, -72(sp)	! line 695
	lw	t0, -76(sp)	! line 695
	lw	t1, -48(sp)	! line 695
	lw	t6, -36(sp)	! line 695
	mv	t3, zero	! line 695
	subi	sp, sp, 80	! line 695
	sw	ra, 0(sp)	! line 695
	lw	tmp, 0(t6)	! line 695
	jalr	ra, tmp, 0	! line 695
	lw	ra, 0(sp)	! line 695
	addi	sp, sp, 80	! line 695
	bne	t0, zero, beq_else.20423	! line 695-696
	li	t0, 0	! line 696
	jal	%zero, beq_cont.20424	! line 695-696
beq_else.20423:
	li	t0, 3	! line 695
beq_cont.20424:
	jal	%zero, beq_cont.20422	! line 694-696
beq_else.20421:
	li	t0, 2	! line 694
beq_cont.20422:
	jal	%zero, beq_cont.20420	! line 693-696
beq_else.20419:
	li	t0, 1	! line 693
beq_cont.20420:
	jal	%zero, beq_cont.20418	! line 1246
beq_else.20417:
	bne	s1, s0, beq_else.20425	! line 786-787
	lw	t5, -32(sp)	! line 786
	mv	t0, t1	! line 786
	mv	t6, t5	! line 786
	mv	t1, t2	! line 786
	subi	sp, sp, 80	! line 786
	sw	ra, 0(sp)	! line 786
	lw	tmp, 0(t6)	! line 786
	jalr	ra, tmp, 0	! line 786
	lw	ra, 0(sp)	! line 786
	addi	sp, sp, 80	! line 786
	jal	%zero, beq_cont.20426	! line 786-787
beq_else.20425:
	lw	t5, -16(sp)	! line 787
	mv	t0, t1	! line 787
	mv	t6, t5	! line 787
	mv	t1, t2	! line 787
	subi	sp, sp, 80	! line 787
	sw	ra, 0(sp)	! line 787
	lw	tmp, 0(t6)	! line 787
	jalr	ra, tmp, 0	! line 787
	lw	ra, 0(sp)	! line 787
	addi	sp, sp, 80	! line 787
beq_cont.20426:
beq_cont.20418:
	bne	t0, zero, beq_else.20427	! line 1247-1252
	jal	%zero, beq_cont.20428	! line 1247-1252
beq_else.20427:
	lw	t0, -12(sp)	! line 1248
	flw	f0, 0(t0)	! line 1248
	lw	t1, -4(sp)	! line 1249
	flw	f1, 0(t1)	! line 1249
	fless	t2, f0, f1	! line 1249
	bne	t2, zero, beq_else.20429	! line 1249-1251
	jal	%zero, beq_cont.20430	! line 1249-1251
beq_else.20429:
	lw	t2, -60(sp)	! line 1226
	lw	t3, 4(t2)	! line 1226
	li	t4, -1	! line 1227
	bne	t3, t4, beq_else.20431	! line 1227-1231
	jal	%zero, beq_cont.20432	! line 1227-1231
beq_else.20431:
	slli	t3, t3, 2	! line 1228
	lw	t4, -56(sp)	! line 1228
	add	t3, t4, t3	! line 1228
	lw	t3, 0(t3)	! line 1228
	lw	t5, -48(sp)	! line 1229
	lw	t6, -52(sp)	! line 1229
	mv	t2, t5	! line 1229
	mv	t1, t3	! line 1229
	mv	t0, zero	! line 1229
	subi	sp, sp, 80	! line 1229
	sw	ra, 0(sp)	! line 1229
	lw	tmp, 0(t6)	! line 1229
	jalr	ra, tmp, 0	! line 1229
	lw	ra, 0(sp)	! line 1229
	addi	sp, sp, 80	! line 1229
	lw	t0, -60(sp)	! line 1226
	lw	t1, 8(t0)	! line 1226
	li	t2, -1	! line 1227
	bne	t1, t2, beq_else.20433	! line 1227-1231
	jal	%zero, beq_cont.20434	! line 1227-1231
beq_else.20433:
	slli	t1, t1, 2	! line 1228
	lw	t2, -56(sp)	! line 1228
	add	t1, t2, t1	! line 1228
	lw	t1, 0(t1)	! line 1228
	lw	t3, -48(sp)	! line 1229
	lw	t6, -52(sp)	! line 1229
	mv	t2, t3	! line 1229
	mv	t0, zero	! line 1229
	subi	sp, sp, 80	! line 1229
	sw	ra, 0(sp)	! line 1229
	lw	tmp, 0(t6)	! line 1229
	jalr	ra, tmp, 0	! line 1229
	lw	ra, 0(sp)	! line 1229
	addi	sp, sp, 80	! line 1229
	lw	t0, -60(sp)	! line 1226
	lw	t1, 12(t0)	! line 1226
	li	t2, -1	! line 1227
	bne	t1, t2, beq_else.20435	! line 1227-1231
	jal	%zero, beq_cont.20436	! line 1227-1231
beq_else.20435:
	slli	t1, t1, 2	! line 1228
	lw	t2, -56(sp)	! line 1228
	add	t1, t2, t1	! line 1228
	lw	t1, 0(t1)	! line 1228
	lw	t3, -48(sp)	! line 1229
	lw	t6, -52(sp)	! line 1229
	mv	t2, t3	! line 1229
	mv	t0, zero	! line 1229
	subi	sp, sp, 80	! line 1229
	sw	ra, 0(sp)	! line 1229
	lw	tmp, 0(t6)	! line 1229
	jalr	ra, tmp, 0	! line 1229
	lw	ra, 0(sp)	! line 1229
	addi	sp, sp, 80	! line 1229
	li	t0, 4	! line 1230
	lw	t1, -60(sp)	! line 1230
	lw	t2, -48(sp)	! line 1230
	lw	t6, -44(sp)	! line 1230
	subi	sp, sp, 80	! line 1230
	sw	ra, 0(sp)	! line 1230
	lw	tmp, 0(t6)	! line 1230
	jalr	ra, tmp, 0	! line 1230
	lw	ra, 0(sp)	! line 1230
	addi	sp, sp, 80	! line 1230
beq_cont.20436:
beq_cont.20434:
beq_cont.20432:
beq_cont.20430:
beq_cont.20428:
beq_cont.20410:
	lw	t0, -24(sp)	! line 1254
	addi	t0, t0, 1	! line 1254
	slli	t1, t0, 2	! line 1236
	lw	t2, -28(sp)	! line 1236
	add	t1, t2, t1	! line 1236
	lw	t1, 0(t1)	! line 1236
	lw	t3, 0(t1)	! line 1237
	li	t4, -1	! line 1238
	bne	t3, t4, beq_else.20437	! line 1238-1255
	ret
beq_else.20437:
	li	t5, 99	! line 1241
	sw	t0, -80(sp)	! line 1241-1253
	bne	t3, t5, beq_else.20439	! line 1241-1253
	lw	t3, 4(t1)	! line 1226
	bne	t3, t4, beq_else.20441	! line 1227-1231
	jal	%zero, beq_cont.20442	! line 1227-1231
beq_else.20441:
	slli	t3, t3, 2	! line 1228
	lw	t4, -56(sp)	! line 1228
	add	t3, t4, t3	! line 1228
	lw	t3, 0(t3)	! line 1228
	lw	t5, -48(sp)	! line 1229
	lw	t6, -52(sp)	! line 1229
	sw	t1, -84(sp)	! line 1229
	mv	t2, t5	! line 1229
	mv	t1, t3	! line 1229
	mv	t0, zero	! line 1229
	subi	sp, sp, 88	! line 1229
	sw	ra, 0(sp)	! line 1229
	lw	tmp, 0(t6)	! line 1229
	jalr	ra, tmp, 0	! line 1229
	lw	ra, 0(sp)	! line 1229
	addi	sp, sp, 88	! line 1229
	lw	t0, -84(sp)	! line 1226
	lw	t1, 8(t0)	! line 1226
	li	t2, -1	! line 1227
	bne	t1, t2, beq_else.20443	! line 1227-1231
	jal	%zero, beq_cont.20444	! line 1227-1231
beq_else.20443:
	slli	t1, t1, 2	! line 1228
	lw	t2, -56(sp)	! line 1228
	add	t1, t2, t1	! line 1228
	lw	t1, 0(t1)	! line 1228
	lw	t2, -48(sp)	! line 1229
	lw	t6, -52(sp)	! line 1229
	mv	t0, zero	! line 1229
	subi	sp, sp, 88	! line 1229
	sw	ra, 0(sp)	! line 1229
	lw	tmp, 0(t6)	! line 1229
	jalr	ra, tmp, 0	! line 1229
	lw	ra, 0(sp)	! line 1229
	addi	sp, sp, 88	! line 1229
	li	t0, 3	! line 1230
	lw	t1, -84(sp)	! line 1230
	lw	t2, -48(sp)	! line 1230
	lw	t6, -44(sp)	! line 1230
	subi	sp, sp, 88	! line 1230
	sw	ra, 0(sp)	! line 1230
	lw	tmp, 0(t6)	! line 1230
	jalr	ra, tmp, 0	! line 1230
	lw	ra, 0(sp)	! line 1230
	addi	sp, sp, 88	! line 1230
beq_cont.20444:
beq_cont.20442:
	jal	%zero, beq_cont.20440	! line 1241-1253
beq_else.20439:
	lw	t4, -48(sp)	! line 1246
	lw	t5, -40(sp)	! line 1246
	lw	t6, -8(sp)	! line 1246
	sw	t1, -84(sp)	! line 1246
	mv	t2, t5	! line 1246
	mv	t1, t4	! line 1246
	mv	t0, t3	! line 1246
	subi	sp, sp, 88	! line 1246
	sw	ra, 0(sp)	! line 1246
	lw	tmp, 0(t6)	! line 1246
	jalr	ra, tmp, 0	! line 1246
	lw	ra, 0(sp)	! line 1246
	addi	sp, sp, 88	! line 1246
	bne	t0, zero, beq_else.20445	! line 1247-1252
	jal	%zero, beq_cont.20446	! line 1247-1252
beq_else.20445:
	lw	t0, -12(sp)	! line 1248
	flw	f0, 0(t0)	! line 1248
	lw	t0, -4(sp)	! line 1249
	flw	f1, 0(t0)	! line 1249
	fless	t0, f0, f1	! line 1249
	bne	t0, zero, beq_else.20447	! line 1249-1251
	jal	%zero, beq_cont.20448	! line 1249-1251
beq_else.20447:
	lw	t0, -84(sp)	! line 1226
	lw	t1, 4(t0)	! line 1226
	li	t2, -1	! line 1227
	bne	t1, t2, beq_else.20449	! line 1227-1231
	jal	%zero, beq_cont.20450	! line 1227-1231
beq_else.20449:
	slli	t1, t1, 2	! line 1228
	lw	t2, -56(sp)	! line 1228
	add	t1, t2, t1	! line 1228
	lw	t1, 0(t1)	! line 1228
	lw	t3, -48(sp)	! line 1229
	lw	t6, -52(sp)	! line 1229
	mv	t2, t3	! line 1229
	mv	t0, zero	! line 1229
	subi	sp, sp, 88	! line 1229
	sw	ra, 0(sp)	! line 1229
	lw	tmp, 0(t6)	! line 1229
	jalr	ra, tmp, 0	! line 1229
	lw	ra, 0(sp)	! line 1229
	addi	sp, sp, 88	! line 1229
	lw	t0, -84(sp)	! line 1226
	lw	t1, 8(t0)	! line 1226
	li	t2, -1	! line 1227
	bne	t1, t2, beq_else.20451	! line 1227-1231
	jal	%zero, beq_cont.20452	! line 1227-1231
beq_else.20451:
	slli	t1, t1, 2	! line 1228
	lw	t2, -56(sp)	! line 1228
	add	t1, t2, t1	! line 1228
	lw	t1, 0(t1)	! line 1228
	lw	t2, -48(sp)	! line 1229
	lw	t6, -52(sp)	! line 1229
	mv	t0, zero	! line 1229
	subi	sp, sp, 88	! line 1229
	sw	ra, 0(sp)	! line 1229
	lw	tmp, 0(t6)	! line 1229
	jalr	ra, tmp, 0	! line 1229
	lw	ra, 0(sp)	! line 1229
	addi	sp, sp, 88	! line 1229
	li	t0, 3	! line 1230
	lw	t1, -84(sp)	! line 1230
	lw	t2, -48(sp)	! line 1230
	lw	t6, -44(sp)	! line 1230
	subi	sp, sp, 88	! line 1230
	sw	ra, 0(sp)	! line 1230
	lw	tmp, 0(t6)	! line 1230
	jalr	ra, tmp, 0	! line 1230
	lw	ra, 0(sp)	! line 1230
	addi	sp, sp, 88	! line 1230
beq_cont.20452:
beq_cont.20450:
beq_cont.20448:
beq_cont.20446:
beq_cont.20440:
	lw	t0, -80(sp)	! line 1254
	addi	t0, t0, 1	! line 1254
	lw	t1, -28(sp)	! line 1254
	lw	t2, -48(sp)	! line 1254
	lw	t6, -20(sp)	! line 1254
	lw	tmp, 0(t6)	! line 1254
	jalr	%zero, tmp, 0	! line 1254
solve_each_element_fast.2830:
	lw	t3, 40(t6)	! line 0
	lw	t4, 36(t6)	! line 0
	lw	t5, 32(t6)	! line 0
	lw	s0, 28(t6)	! line 0
	lw	s1, 24(t6)	! line 0
	lw	s2, 20(t6)	! line 0
	sw	t4, -4(sp)	! line 0
	lw	t4, 16(t6)	! line 0
	sw	t4, -8(sp)	! line 0
	lw	t4, 12(t6)	! line 0
	sw	t4, -12(sp)	! line 0
	lw	t4, 8(t6)	! line 0
	sw	t4, -16(sp)	! line 0
	lw	t4, 4(t6)	! line 0
	sw	t4, -20(sp)	! line 1276-1312
	lw	t4, 0(t2)	! line 1276-1312
	sw	t4, -24(sp)	! line 1277
	slli	t4, t0, 2	! line 1277
	add	t4, t1, t4	! line 1277
	lw	t4, 0(t4)	! line 1277
	sw	t3, -28(sp)	! line 1278
	li	t3, -1	! line 1278
	bne	t4, t3, beq_else.20453	! line 1278-1312
	ret
beq_else.20453:
	slli	t3, t4, 2	! line 904
	add	t3, s2, t3	! line 904
	lw	t3, 0(t3)	! line 904
	sw	t1, -32(sp)	! line 905-917
	lw	t1, 40(t3)	! line 905-917
	flw	f0, 0(t1)	! line 906
	sw	t6, -36(sp)	! line 907
	li	t6, 1	! line 907
	flw	f1, 4(t1)	! line 907
	sw	t0, -40(sp)	! line 908
	li	t0, 2	! line 908
	flw	f2, 8(t1)	! line 908
	sw	s2, -44(sp)	! line 909-917
	lw	s2, 4(t2)	! line 909-917
	sw	t4, -48(sp)	! line 910
	slli	t4, t4, 2	! line 910
	add	t4, s2, t4	! line 910
	lw	t4, 0(t4)	! line 910
	lw	s2, 4(t3)	! line 911-917
	sw	s1, -52(sp)	! line 1280
	sw	t2, -56(sp)	! line 1280
	bne	s2, t6, beq_else.20455	! line 1280
	lw	t1, 0(t2)	! line 913
	mv	t2, t4	! line 403
	mv	t0, t3	! line 403
	mv	t6, s0	! line 403
	subi	sp, sp, 64	! line 403
	sw	ra, 0(sp)	! line 403
	lw	tmp, 0(t6)	! line 403
	jalr	ra, tmp, 0	! line 403
	lw	ra, 0(sp)	! line 403
	addi	sp, sp, 64	! line 403
	jal	%zero, beq_cont.20456	! line 1280
beq_else.20455:
	bne	s2, t0, beq_else.20457	! line 914-917
	flw	f0, 0(t4)	! line 877
	fisneg	t0, f0	! line 877
	bne	t0, zero, beq_else.20459	! line 877-880
	li	t0, 0	! line 880
	jal	%zero, beq_cont.20460	! line 877-880
beq_else.20459:
	flw	f0, 0(t4)	! line 878
	flw	f1, 12(t1)	! line 878
	fmul	f0, f0, f1	! line 878
	fsw	f0, 0(s1)	! line 878
	li	t0, 1	! line 879
beq_cont.20460:
	jal	%zero, beq_cont.20458	! line 914-917
beq_else.20457:
	mv	t2, t1	! line 917
	mv	t0, t3	! line 917
	mv	t6, t5	! line 917
	mv	t1, t4	! line 917
	subi	sp, sp, 64	! line 917
	sw	ra, 0(sp)	! line 917
	lw	tmp, 0(t6)	! line 917
	jalr	ra, tmp, 0	! line 917
	lw	ra, 0(sp)	! line 917
	addi	sp, sp, 64	! line 917
beq_cont.20458:
beq_cont.20456:
	bne	t0, zero, beq_else.20461	! line 1281-1311
	lw	t0, -48(sp)	! line 1309
	slli	t0, t0, 2	! line 1309
	lw	t1, -44(sp)	! line 1309
	add	t0, t1, t0	! line 1309
	lw	t0, 0(t0)	! line 1309
	lw	t0, 24(t0)	! line 1309
	bne	t0, zero, beq_else.20462	! line 157
	ret
beq_else.20462:
	lw	t0, -40(sp)	! line 1310
	addi	t0, t0, 1	! line 1310
	lw	t1, -32(sp)	! line 1310
	lw	t2, -56(sp)	! line 1310
	lw	t6, -36(sp)	! line 1310
	lw	tmp, 0(t6)	! line 1310
	jalr	%zero, tmp, 0	! line 1310
beq_else.20461:
	lw	t1, -52(sp)	! line 1285
	flw	f0, 0(t1)	! line 1285
	la	tmp, l.14330
	flw	f1, 0(tmp)	! line 1287
	fless	t1, f1, f0	! line 1287
	bne	t1, zero, beq_else.20464	! line 1287-1304
	jal	%zero, beq_cont.20465	! line 1287-1304
beq_else.20464:
	lw	t1, -28(sp)	! line 1288
	flw	f1, 0(t1)	! line 1288
	fless	t2, f0, f1	! line 1288
	bne	t2, zero, beq_else.20466	! line 1288-1303
	jal	%zero, beq_cont.20467	! line 1288-1303
beq_else.20466:
	la	tmp, l.14928
	flw	f1, 0(tmp)	! line 1290
	fadd	f0, f1, f0	! line 1290
	lw	t2, -24(sp)	! line 1291
	flw	f1, 0(t2)	! line 1291
	fmul	f1, f1, f0	! line 1291
	lw	t3, -4(sp)	! line 1291
	flw	f2, 0(t3)	! line 1291
	fadd	f1, f1, f2	! line 1291
	flw	f2, 4(t2)	! line 1292
	fmul	f2, f2, f0	! line 1292
	flw	f3, 4(t3)	! line 1292
	fadd	f2, f2, f3	! line 1292
	flw	f3, 8(t2)	! line 1293
	fmul	f3, f3, f0	! line 1293
	flw	f4, 8(t3)	! line 1293
	fadd	f3, f3, f4	! line 1293
	lw	t2, -32(sp)	! line 1088
	lw	t3, 0(t2)	! line 1088
	li	t4, -1	! line 1089
	sw	t0, -60(sp)	! line 1294
	fsw	f3, -64(sp)	! line 1294
	fsw	f2, -68(sp)	! line 1294
	fsw	f1, -72(sp)	! line 1294
	fsw	f0, -76(sp)	! line 1294
	bne	t3, t4, beq_else.20468	! line 1294
	li	t0, 1	! line 1090
	jal	%zero, beq_cont.20469	! line 1294
beq_else.20468:
	slli	t3, t3, 2	! line 1092
	lw	t4, -44(sp)	! line 1092
	add	t3, t4, t3	! line 1092
	lw	t3, 0(t3)	! line 1092
	mv	tmp, ra	! line 1092
	mv	t0, t3	! line 1092
	fmv	f0, f1	! line 1092
	fmv	f1, f2	! line 1092
	fmv	f2, f3	! line 1092
	subi	sp, sp, 80	! line 1092
	sw	ra, 0(sp)	! line 1092
	jal	ra, is_outside.2796	! line 1092
	lw	ra, 0(sp)	! line 1092
	addi	sp, sp, 80	! line 1092
	bne	t0, zero, beq_else.20470	! line 1092-1095
	li	t0, 1	! line 1095
	flw	f0, -72(sp)	! line 1095
	flw	f1, -68(sp)	! line 1095
	flw	f2, -64(sp)	! line 1095
	lw	t1, -32(sp)	! line 1095
	lw	t6, -20(sp)	! line 1095
	subi	sp, sp, 80	! line 1095
	sw	ra, 0(sp)	! line 1095
	lw	tmp, 0(t6)	! line 1095
	jalr	ra, tmp, 0	! line 1095
	lw	ra, 0(sp)	! line 1095
	addi	sp, sp, 80	! line 1095
	jal	%zero, beq_cont.20471	! line 1092-1095
beq_else.20470:
	li	t0, 0	! line 1093
beq_cont.20471:
beq_cont.20469:
	bne	t0, zero, beq_else.20472	! line 1294-1301
	jal	%zero, beq_cont.20473	! line 1294-1301
beq_else.20472:
	lw	t0, -28(sp)	! line 1296
	flw	f0, -76(sp)	! line 1296
	fsw	f0, 0(t0)	! line 1296
	lw	t0, -12(sp)	! line 42
	flw	f0, -72(sp)	! line 42
	fsw	f0, 0(t0)	! line 42
	flw	f0, -68(sp)	! line 43
	fsw	f0, 4(t0)	! line 43
	flw	f0, -64(sp)	! line 1297
	fsw	f0, 8(t0)	! line 1297
	lw	t0, -16(sp)	! line 1298
	lw	t1, -48(sp)	! line 1298
	sw	t1, 0(t0)	! line 1298
	lw	t0, -8(sp)	! line 1299
	lw	t1, -60(sp)	! line 1299
	sw	t1, 0(t0)	! line 1299
beq_cont.20473:
beq_cont.20467:
beq_cont.20465:
	lw	t0, -40(sp)	! line 1305
	addi	t0, t0, 1	! line 1305
	lw	t1, -32(sp)	! line 1305
	lw	t2, -56(sp)	! line 1305
	lw	t6, -36(sp)	! line 1305
	lw	tmp, 0(t6)	! line 1305
	jalr	%zero, tmp, 0	! line 1305
solve_one_or_network_fast.2834:
	lw	t3, 8(t6)	! line 0
	lw	t4, 4(t6)	! line 0
	slli	t5, t0, 2	! line 1317
	add	t5, t1, t5	! line 1317
	lw	t5, 0(t5)	! line 1317
	li	s0, -1	! line 1318
	bne	t5, s0, beq_else.20474	! line 1318-1322
	ret
beq_else.20474:
	slli	t5, t5, 2	! line 1319
	add	t5, t4, t5	! line 1319
	lw	t5, 0(t5)	! line 1319
	sw	t6, -4(sp)	! line 1320
	sw	t2, -8(sp)	! line 1320
	sw	t3, -12(sp)	! line 1320
	sw	t4, -16(sp)	! line 1320
	sw	t1, -20(sp)	! line 1320
	sw	t0, -24(sp)	! line 1320
	mv	t1, t5	! line 1320
	mv	t0, zero	! line 1320
	mv	t6, t3	! line 1320
	subi	sp, sp, 32	! line 1320
	sw	ra, 0(sp)	! line 1320
	lw	tmp, 0(t6)	! line 1320
	jalr	ra, tmp, 0	! line 1320
	lw	ra, 0(sp)	! line 1320
	addi	sp, sp, 32	! line 1320
	lw	t0, -24(sp)	! line 1321
	addi	t0, t0, 1	! line 1321
	slli	t1, t0, 2	! line 1317
	lw	t2, -20(sp)	! line 1317
	add	t1, t2, t1	! line 1317
	lw	t1, 0(t1)	! line 1317
	li	t3, -1	! line 1318
	bne	t1, t3, beq_else.20476	! line 1318-1322
	ret
beq_else.20476:
	slli	t1, t1, 2	! line 1319
	lw	t3, -16(sp)	! line 1319
	add	t1, t3, t1	! line 1319
	lw	t1, 0(t1)	! line 1319
	lw	t4, -8(sp)	! line 1320
	lw	t6, -12(sp)	! line 1320
	sw	t0, -28(sp)	! line 1320
	mv	t2, t4	! line 1320
	mv	t0, zero	! line 1320
	subi	sp, sp, 32	! line 1320
	sw	ra, 0(sp)	! line 1320
	lw	tmp, 0(t6)	! line 1320
	jalr	ra, tmp, 0	! line 1320
	lw	ra, 0(sp)	! line 1320
	addi	sp, sp, 32	! line 1320
	lw	t0, -28(sp)	! line 1321
	addi	t0, t0, 1	! line 1321
	slli	t1, t0, 2	! line 1317
	lw	t2, -20(sp)	! line 1317
	add	t1, t2, t1	! line 1317
	lw	t1, 0(t1)	! line 1317
	li	t3, -1	! line 1318
	bne	t1, t3, beq_else.20478	! line 1318-1322
	ret
beq_else.20478:
	slli	t1, t1, 2	! line 1319
	lw	t3, -16(sp)	! line 1319
	add	t1, t3, t1	! line 1319
	lw	t1, 0(t1)	! line 1319
	lw	t4, -8(sp)	! line 1320
	lw	t6, -12(sp)	! line 1320
	sw	t0, -32(sp)	! line 1320
	mv	t2, t4	! line 1320
	mv	t0, zero	! line 1320
	subi	sp, sp, 40	! line 1320
	sw	ra, 0(sp)	! line 1320
	lw	tmp, 0(t6)	! line 1320
	jalr	ra, tmp, 0	! line 1320
	lw	ra, 0(sp)	! line 1320
	addi	sp, sp, 40	! line 1320
	lw	t0, -32(sp)	! line 1321
	addi	t0, t0, 1	! line 1321
	slli	t1, t0, 2	! line 1317
	lw	t2, -20(sp)	! line 1317
	add	t1, t2, t1	! line 1317
	lw	t1, 0(t1)	! line 1317
	li	t3, -1	! line 1318
	bne	t1, t3, beq_else.20480	! line 1318-1322
	ret
beq_else.20480:
	slli	t1, t1, 2	! line 1319
	lw	t3, -16(sp)	! line 1319
	add	t1, t3, t1	! line 1319
	lw	t1, 0(t1)	! line 1319
	lw	t3, -8(sp)	! line 1320
	lw	t6, -12(sp)	! line 1320
	sw	t0, -36(sp)	! line 1320
	mv	t2, t3	! line 1320
	mv	t0, zero	! line 1320
	subi	sp, sp, 40	! line 1320
	sw	ra, 0(sp)	! line 1320
	lw	tmp, 0(t6)	! line 1320
	jalr	ra, tmp, 0	! line 1320
	lw	ra, 0(sp)	! line 1320
	addi	sp, sp, 40	! line 1320
	lw	t0, -36(sp)	! line 1321
	addi	t0, t0, 1	! line 1321
	lw	t1, -20(sp)	! line 1321
	lw	t2, -8(sp)	! line 1321
	lw	t6, -4(sp)	! line 1321
	lw	tmp, 0(t6)	! line 1321
	jalr	%zero, tmp, 0	! line 1321
trace_or_matrix_fast.2838:
	lw	t3, 32(t6)	! line 0
	lw	t4, 28(t6)	! line 0
	lw	t5, 24(t6)	! line 0
	lw	s0, 20(t6)	! line 0
	lw	s1, 16(t6)	! line 0
	lw	s2, 12(t6)	! line 0
	sw	t3, -4(sp)	! line 0
	lw	t3, 8(t6)	! line 0
	sw	t6, -8(sp)	! line 0
	lw	t6, 4(t6)	! line 0
	sw	t0, -12(sp)	! line 1327
	slli	t0, t0, 2	! line 1327
	add	t0, t1, t0	! line 1327
	lw	t0, 0(t0)	! line 1327
	sw	t1, -16(sp)	! line 1328
	lw	t1, 0(t0)	! line 1328
	sw	t4, -20(sp)	! line 1329
	li	t4, -1	! line 1329
	bne	t1, t4, beq_else.20482	! line 1329-1346
	ret
beq_else.20482:
	sw	s0, -24(sp)	! line 1332
	li	s0, 99	! line 1332
	sw	t5, -28(sp)	! line 1332-1344
	sw	t3, -32(sp)	! line 1332-1344
	sw	s1, -36(sp)	! line 1332-1344
	sw	t2, -40(sp)	! line 1332-1344
	sw	s2, -44(sp)	! line 1332-1344
	sw	t6, -48(sp)	! line 1332-1344
	bne	t1, s0, beq_else.20484	! line 1332-1344
	lw	t1, 4(t0)	! line 1317
	bne	t1, t4, beq_else.20486	! line 1318-1322
	jal	%zero, beq_cont.20487	! line 1318-1322
beq_else.20486:
	slli	t1, t1, 2	! line 1319
	add	t1, t6, t1	! line 1319
	lw	t1, 0(t1)	! line 1319
	sw	t0, -52(sp)	! line 1320
	mv	t0, zero	! line 1320
	mv	t6, s2	! line 1320
	subi	sp, sp, 56	! line 1320
	sw	ra, 0(sp)	! line 1320
	lw	tmp, 0(t6)	! line 1320
	jalr	ra, tmp, 0	! line 1320
	lw	ra, 0(sp)	! line 1320
	addi	sp, sp, 56	! line 1320
	lw	t0, -52(sp)	! line 1317
	lw	t1, 8(t0)	! line 1317
	li	t2, -1	! line 1318
	bne	t1, t2, beq_else.20488	! line 1318-1322
	jal	%zero, beq_cont.20489	! line 1318-1322
beq_else.20488:
	slli	t1, t1, 2	! line 1319
	lw	t2, -48(sp)	! line 1319
	add	t1, t2, t1	! line 1319
	lw	t1, 0(t1)	! line 1319
	lw	t3, -40(sp)	! line 1320
	lw	t6, -44(sp)	! line 1320
	mv	t2, t3	! line 1320
	mv	t0, zero	! line 1320
	subi	sp, sp, 56	! line 1320
	sw	ra, 0(sp)	! line 1320
	lw	tmp, 0(t6)	! line 1320
	jalr	ra, tmp, 0	! line 1320
	lw	ra, 0(sp)	! line 1320
	addi	sp, sp, 56	! line 1320
	lw	t0, -52(sp)	! line 1317
	lw	t1, 12(t0)	! line 1317
	li	t2, -1	! line 1318
	bne	t1, t2, beq_else.20490	! line 1318-1322
	jal	%zero, beq_cont.20491	! line 1318-1322
beq_else.20490:
	slli	t1, t1, 2	! line 1319
	lw	t2, -48(sp)	! line 1319
	add	t1, t2, t1	! line 1319
	lw	t1, 0(t1)	! line 1319
	lw	t3, -40(sp)	! line 1320
	lw	t6, -44(sp)	! line 1320
	mv	t2, t3	! line 1320
	mv	t0, zero	! line 1320
	subi	sp, sp, 56	! line 1320
	sw	ra, 0(sp)	! line 1320
	lw	tmp, 0(t6)	! line 1320
	jalr	ra, tmp, 0	! line 1320
	lw	ra, 0(sp)	! line 1320
	addi	sp, sp, 56	! line 1320
	li	t0, 4	! line 1321
	lw	t1, -52(sp)	! line 1321
	lw	t2, -40(sp)	! line 1321
	lw	t6, -36(sp)	! line 1321
	subi	sp, sp, 56	! line 1321
	sw	ra, 0(sp)	! line 1321
	lw	tmp, 0(t6)	! line 1321
	jalr	ra, tmp, 0	! line 1321
	lw	ra, 0(sp)	! line 1321
	addi	sp, sp, 56	! line 1321
beq_cont.20491:
beq_cont.20489:
beq_cont.20487:
	jal	%zero, beq_cont.20485	! line 1332-1344
beq_else.20484:
	slli	t4, t1, 2	! line 904
	add	t4, t3, t4	! line 904
	lw	t4, 0(t4)	! line 904
	lw	s0, 40(t4)	! line 905-917
	flw	f0, 0(s0)	! line 906
	li	t3, 1	! line 907
	flw	f1, 4(s0)	! line 907
	li	s1, 2	! line 908
	flw	f2, 8(s0)	! line 908
	lw	s2, 4(t2)	! line 909-917
	slli	t1, t1, 2	! line 910
	add	t1, s2, t1	! line 910
	lw	t1, 0(t1)	! line 910
	lw	s2, 4(t4)	! line 911-917
	sw	t0, -52(sp)	! line 1337
	bne	s2, t3, beq_else.20492	! line 1337
	lw	t3, 0(t2)	! line 913
	mv	t2, t1	! line 403
	mv	t0, t4	! line 403
	mv	t6, t5	! line 403
	mv	t1, t3	! line 403
	subi	sp, sp, 56	! line 403
	sw	ra, 0(sp)	! line 403
	lw	tmp, 0(t6)	! line 403
	jalr	ra, tmp, 0	! line 403
	lw	ra, 0(sp)	! line 403
	addi	sp, sp, 56	! line 403
	jal	%zero, beq_cont.20493	! line 1337
beq_else.20492:
	bne	s2, s1, beq_else.20494	! line 914-917
	flw	f0, 0(t1)	! line 877
	fisneg	t3, f0	! line 877
	bne	t3, zero, beq_else.20496	! line 877-880
	li	t0, 0	! line 880
	jal	%zero, beq_cont.20497	! line 877-880
beq_else.20496:
	flw	f0, 0(t1)	! line 878
	flw	f1, 12(s0)	! line 878
	fmul	f0, f0, f1	! line 878
	lw	t1, -24(sp)	! line 878
	fsw	f0, 0(t1)	! line 878
	li	t0, 1	! line 879
beq_cont.20497:
	jal	%zero, beq_cont.20495	! line 914-917
beq_else.20494:
	lw	t3, -20(sp)	! line 917
	mv	t2, s0	! line 917
	mv	t0, t4	! line 917
	mv	t6, t3	! line 917
	subi	sp, sp, 56	! line 917
	sw	ra, 0(sp)	! line 917
	lw	tmp, 0(t6)	! line 917
	jalr	ra, tmp, 0	! line 917
	lw	ra, 0(sp)	! line 917
	addi	sp, sp, 56	! line 917
beq_cont.20495:
beq_cont.20493:
	bne	t0, zero, beq_else.20498	! line 1338-1343
	jal	%zero, beq_cont.20499	! line 1338-1343
beq_else.20498:
	lw	t0, -24(sp)	! line 1339
	flw	f0, 0(t0)	! line 1339
	lw	t1, -4(sp)	! line 1340
	flw	f1, 0(t1)	! line 1340
	fless	t2, f0, f1	! line 1340
	bne	t2, zero, beq_else.20500	! line 1340-1342
	jal	%zero, beq_cont.20501	! line 1340-1342
beq_else.20500:
	lw	t2, -52(sp)	! line 1317
	lw	t3, 4(t2)	! line 1317
	li	t4, -1	! line 1318
	bne	t3, t4, beq_else.20502	! line 1318-1322
	jal	%zero, beq_cont.20503	! line 1318-1322
beq_else.20502:
	slli	t3, t3, 2	! line 1319
	lw	t4, -48(sp)	! line 1319
	add	t3, t4, t3	! line 1319
	lw	t3, 0(t3)	! line 1319
	lw	t5, -40(sp)	! line 1320
	lw	t6, -44(sp)	! line 1320
	mv	t2, t5	! line 1320
	mv	t1, t3	! line 1320
	mv	t0, zero	! line 1320
	subi	sp, sp, 56	! line 1320
	sw	ra, 0(sp)	! line 1320
	lw	tmp, 0(t6)	! line 1320
	jalr	ra, tmp, 0	! line 1320
	lw	ra, 0(sp)	! line 1320
	addi	sp, sp, 56	! line 1320
	lw	t0, -52(sp)	! line 1317
	lw	t1, 8(t0)	! line 1317
	li	t2, -1	! line 1318
	bne	t1, t2, beq_else.20504	! line 1318-1322
	jal	%zero, beq_cont.20505	! line 1318-1322
beq_else.20504:
	slli	t1, t1, 2	! line 1319
	lw	t2, -48(sp)	! line 1319
	add	t1, t2, t1	! line 1319
	lw	t1, 0(t1)	! line 1319
	lw	t3, -40(sp)	! line 1320
	lw	t6, -44(sp)	! line 1320
	mv	t2, t3	! line 1320
	mv	t0, zero	! line 1320
	subi	sp, sp, 56	! line 1320
	sw	ra, 0(sp)	! line 1320
	lw	tmp, 0(t6)	! line 1320
	jalr	ra, tmp, 0	! line 1320
	lw	ra, 0(sp)	! line 1320
	addi	sp, sp, 56	! line 1320
	lw	t0, -52(sp)	! line 1317
	lw	t1, 12(t0)	! line 1317
	li	t2, -1	! line 1318
	bne	t1, t2, beq_else.20506	! line 1318-1322
	jal	%zero, beq_cont.20507	! line 1318-1322
beq_else.20506:
	slli	t1, t1, 2	! line 1319
	lw	t2, -48(sp)	! line 1319
	add	t1, t2, t1	! line 1319
	lw	t1, 0(t1)	! line 1319
	lw	t3, -40(sp)	! line 1320
	lw	t6, -44(sp)	! line 1320
	mv	t2, t3	! line 1320
	mv	t0, zero	! line 1320
	subi	sp, sp, 56	! line 1320
	sw	ra, 0(sp)	! line 1320
	lw	tmp, 0(t6)	! line 1320
	jalr	ra, tmp, 0	! line 1320
	lw	ra, 0(sp)	! line 1320
	addi	sp, sp, 56	! line 1320
	li	t0, 4	! line 1321
	lw	t1, -52(sp)	! line 1321
	lw	t2, -40(sp)	! line 1321
	lw	t6, -36(sp)	! line 1321
	subi	sp, sp, 56	! line 1321
	sw	ra, 0(sp)	! line 1321
	lw	tmp, 0(t6)	! line 1321
	jalr	ra, tmp, 0	! line 1321
	lw	ra, 0(sp)	! line 1321
	addi	sp, sp, 56	! line 1321
beq_cont.20507:
beq_cont.20505:
beq_cont.20503:
beq_cont.20501:
beq_cont.20499:
beq_cont.20485:
	li	t0, 1	! line 1345
	lw	t1, -12(sp)	! line 1345
	addi	t1, t1, 1	! line 1345
	slli	t2, t1, 2	! line 1327
	lw	t3, -16(sp)	! line 1327
	add	t2, t3, t2	! line 1327
	lw	t2, 0(t2)	! line 1327
	lw	t4, 0(t2)	! line 1328
	li	t5, -1	! line 1329
	bne	t4, t5, beq_else.20508	! line 1329-1346
	ret
beq_else.20508:
	li	t6, 99	! line 1332
	sw	t1, -56(sp)	! line 1332-1344
	bne	t4, t6, beq_else.20510	! line 1332-1344
	lw	t0, 4(t2)	! line 1317
	bne	t0, t5, beq_else.20512	! line 1318-1322
	jal	%zero, beq_cont.20513	! line 1318-1322
beq_else.20512:
	slli	t0, t0, 2	! line 1319
	lw	t4, -48(sp)	! line 1319
	add	t0, t4, t0	! line 1319
	lw	t0, 0(t0)	! line 1319
	lw	t5, -40(sp)	! line 1320
	lw	t6, -44(sp)	! line 1320
	sw	t2, -60(sp)	! line 1320
	mv	t2, t5	! line 1320
	mv	t1, t0	! line 1320
	mv	t0, zero	! line 1320
	subi	sp, sp, 64	! line 1320
	sw	ra, 0(sp)	! line 1320
	lw	tmp, 0(t6)	! line 1320
	jalr	ra, tmp, 0	! line 1320
	lw	ra, 0(sp)	! line 1320
	addi	sp, sp, 64	! line 1320
	lw	t0, -60(sp)	! line 1317
	lw	t1, 8(t0)	! line 1317
	li	t2, -1	! line 1318
	bne	t1, t2, beq_else.20514	! line 1318-1322
	jal	%zero, beq_cont.20515	! line 1318-1322
beq_else.20514:
	slli	t1, t1, 2	! line 1319
	lw	t2, -48(sp)	! line 1319
	add	t1, t2, t1	! line 1319
	lw	t1, 0(t1)	! line 1319
	lw	t2, -40(sp)	! line 1320
	lw	t6, -44(sp)	! line 1320
	mv	t0, zero	! line 1320
	subi	sp, sp, 64	! line 1320
	sw	ra, 0(sp)	! line 1320
	lw	tmp, 0(t6)	! line 1320
	jalr	ra, tmp, 0	! line 1320
	lw	ra, 0(sp)	! line 1320
	addi	sp, sp, 64	! line 1320
	li	t0, 3	! line 1321
	lw	t1, -60(sp)	! line 1321
	lw	t2, -40(sp)	! line 1321
	lw	t6, -36(sp)	! line 1321
	subi	sp, sp, 64	! line 1321
	sw	ra, 0(sp)	! line 1321
	lw	tmp, 0(t6)	! line 1321
	jalr	ra, tmp, 0	! line 1321
	lw	ra, 0(sp)	! line 1321
	addi	sp, sp, 64	! line 1321
beq_cont.20515:
beq_cont.20513:
	jal	%zero, beq_cont.20511	! line 1332-1344
beq_else.20510:
	slli	t5, t4, 2	! line 904
	lw	t6, -32(sp)	! line 904
	add	t5, t6, t5	! line 904
	lw	t5, 0(t5)	! line 904
	lw	t6, 40(t5)	! line 905-917
	flw	f0, 0(t6)	! line 906
	flw	f1, 4(t6)	! line 907
	li	s0, 2	! line 908
	flw	f2, 8(t6)	! line 908
	lw	s1, -40(sp)	! line 909-917
	lw	s2, 4(s1)	! line 909-917
	slli	t4, t4, 2	! line 910
	add	t4, s2, t4	! line 910
	lw	t4, 0(t4)	! line 910
	lw	s2, 4(t5)	! line 911-917
	sw	t2, -60(sp)	! line 1337
	bne	s2, t0, beq_else.20516	! line 1337
	lw	t0, 0(s1)	! line 913
	lw	t6, -28(sp)	! line 403
	mv	t2, t4	! line 403
	mv	t1, t0	! line 403
	mv	t0, t5	! line 403
	subi	sp, sp, 64	! line 403
	sw	ra, 0(sp)	! line 403
	lw	tmp, 0(t6)	! line 403
	jalr	ra, tmp, 0	! line 403
	lw	ra, 0(sp)	! line 403
	addi	sp, sp, 64	! line 403
	jal	%zero, beq_cont.20517	! line 1337
beq_else.20516:
	bne	s2, s0, beq_else.20518	! line 914-917
	flw	f0, 0(t4)	! line 877
	fisneg	t0, f0	! line 877
	bne	t0, zero, beq_else.20520	! line 877-880
	li	t0, 0	! line 880
	jal	%zero, beq_cont.20521	! line 877-880
beq_else.20520:
	flw	f0, 0(t4)	! line 878
	flw	f1, 12(t6)	! line 878
	fmul	f0, f0, f1	! line 878
	lw	t0, -24(sp)	! line 878
	fsw	f0, 0(t0)	! line 878
	li	t0, 1	! line 879
beq_cont.20521:
	jal	%zero, beq_cont.20519	! line 914-917
beq_else.20518:
	lw	t0, -20(sp)	! line 917
	mv	t2, t6	! line 917
	mv	t1, t4	! line 917
	mv	t6, t0	! line 917
	mv	t0, t5	! line 917
	subi	sp, sp, 64	! line 917
	sw	ra, 0(sp)	! line 917
	lw	tmp, 0(t6)	! line 917
	jalr	ra, tmp, 0	! line 917
	lw	ra, 0(sp)	! line 917
	addi	sp, sp, 64	! line 917
beq_cont.20519:
beq_cont.20517:
	bne	t0, zero, beq_else.20522	! line 1338-1343
	jal	%zero, beq_cont.20523	! line 1338-1343
beq_else.20522:
	lw	t0, -24(sp)	! line 1339
	flw	f0, 0(t0)	! line 1339
	lw	t0, -4(sp)	! line 1340
	flw	f1, 0(t0)	! line 1340
	fless	t0, f0, f1	! line 1340
	bne	t0, zero, beq_else.20524	! line 1340-1342
	jal	%zero, beq_cont.20525	! line 1340-1342
beq_else.20524:
	lw	t0, -60(sp)	! line 1317
	lw	t1, 4(t0)	! line 1317
	li	t2, -1	! line 1318
	bne	t1, t2, beq_else.20526	! line 1318-1322
	jal	%zero, beq_cont.20527	! line 1318-1322
beq_else.20526:
	slli	t1, t1, 2	! line 1319
	lw	t2, -48(sp)	! line 1319
	add	t1, t2, t1	! line 1319
	lw	t1, 0(t1)	! line 1319
	lw	t3, -40(sp)	! line 1320
	lw	t6, -44(sp)	! line 1320
	mv	t2, t3	! line 1320
	mv	t0, zero	! line 1320
	subi	sp, sp, 64	! line 1320
	sw	ra, 0(sp)	! line 1320
	lw	tmp, 0(t6)	! line 1320
	jalr	ra, tmp, 0	! line 1320
	lw	ra, 0(sp)	! line 1320
	addi	sp, sp, 64	! line 1320
	lw	t0, -60(sp)	! line 1317
	lw	t1, 8(t0)	! line 1317
	li	t2, -1	! line 1318
	bne	t1, t2, beq_else.20528	! line 1318-1322
	jal	%zero, beq_cont.20529	! line 1318-1322
beq_else.20528:
	slli	t1, t1, 2	! line 1319
	lw	t2, -48(sp)	! line 1319
	add	t1, t2, t1	! line 1319
	lw	t1, 0(t1)	! line 1319
	lw	t2, -40(sp)	! line 1320
	lw	t6, -44(sp)	! line 1320
	mv	t0, zero	! line 1320
	subi	sp, sp, 64	! line 1320
	sw	ra, 0(sp)	! line 1320
	lw	tmp, 0(t6)	! line 1320
	jalr	ra, tmp, 0	! line 1320
	lw	ra, 0(sp)	! line 1320
	addi	sp, sp, 64	! line 1320
	li	t0, 3	! line 1321
	lw	t1, -60(sp)	! line 1321
	lw	t2, -40(sp)	! line 1321
	lw	t6, -36(sp)	! line 1321
	subi	sp, sp, 64	! line 1321
	sw	ra, 0(sp)	! line 1321
	lw	tmp, 0(t6)	! line 1321
	jalr	ra, tmp, 0	! line 1321
	lw	ra, 0(sp)	! line 1321
	addi	sp, sp, 64	! line 1321
beq_cont.20529:
beq_cont.20527:
beq_cont.20525:
beq_cont.20523:
beq_cont.20511:
	lw	t0, -56(sp)	! line 1345
	addi	t0, t0, 1	! line 1345
	lw	t1, -16(sp)	! line 1345
	lw	t2, -40(sp)	! line 1345
	lw	t6, -8(sp)	! line 1345
	lw	tmp, 0(t6)	! line 1345
	jalr	%zero, tmp, 0	! line 1345
judge_intersection_fast.2842:
	lw	t1, 40(t6)	! line 0
	lw	t2, 36(t6)	! line 0
	lw	t3, 32(t6)	! line 0
	lw	t4, 28(t6)	! line 0
	lw	t5, 24(t6)	! line 0
	lw	s0, 20(t6)	! line 0
	lw	s1, 16(t6)	! line 0
	lw	s2, 12(t6)	! line 0
	sw	t1, -4(sp)	! line 0
	lw	t1, 8(t6)	! line 0
	lw	t6, 4(t6)	! line 0
	la	tmp, l.15124
	flw	f0, 0(tmp)	! line 1352
	fsw	f0, 0(t2)	! line 1352
	lw	s2, 0(s2)	! line 1353
	sw	s2, -8(sp)	! line 1327
	lw	s2, 0(s2)	! line 1327
	sw	t2, -12(sp)	! line 1328
	lw	t2, 0(s2)	! line 1328
	sw	t3, -16(sp)	! line 1329
	li	t3, -1	! line 1329
	bne	t2, t3, beq_else.20530	! line 1353
	jal	%zero, beq_cont.20531	! line 1353
beq_else.20530:
	sw	t5, -20(sp)	! line 1332
	li	t5, 99	! line 1332
	sw	t0, -24(sp)	! line 1332-1344
	bne	t2, t5, beq_else.20532	! line 1332-1344
	lw	t1, 4(s2)	! line 1317
	bne	t1, t3, beq_else.20534	! line 1318-1322
	jal	%zero, beq_cont.20535	! line 1318-1322
beq_else.20534:
	slli	t1, t1, 2	! line 1319
	add	t1, t6, t1	! line 1319
	lw	t1, 0(t1)	! line 1319
	sw	s0, -28(sp)	! line 1320
	sw	s1, -32(sp)	! line 1320
	sw	t6, -36(sp)	! line 1320
	sw	s2, -40(sp)	! line 1320
	mv	t2, t0	! line 1320
	mv	t6, s1	! line 1320
	mv	t0, zero	! line 1320
	subi	sp, sp, 48	! line 1320
	sw	ra, 0(sp)	! line 1320
	lw	tmp, 0(t6)	! line 1320
	jalr	ra, tmp, 0	! line 1320
	lw	ra, 0(sp)	! line 1320
	addi	sp, sp, 48	! line 1320
	lw	t0, -40(sp)	! line 1317
	lw	t1, 8(t0)	! line 1317
	li	t2, -1	! line 1318
	bne	t1, t2, beq_else.20536	! line 1318-1322
	jal	%zero, beq_cont.20537	! line 1318-1322
beq_else.20536:
	slli	t1, t1, 2	! line 1319
	lw	t2, -36(sp)	! line 1319
	add	t1, t2, t1	! line 1319
	lw	t1, 0(t1)	! line 1319
	lw	t2, -24(sp)	! line 1320
	lw	t6, -32(sp)	! line 1320
	mv	t0, zero	! line 1320
	subi	sp, sp, 48	! line 1320
	sw	ra, 0(sp)	! line 1320
	lw	tmp, 0(t6)	! line 1320
	jalr	ra, tmp, 0	! line 1320
	lw	ra, 0(sp)	! line 1320
	addi	sp, sp, 48	! line 1320
	li	t0, 3	! line 1321
	lw	t1, -40(sp)	! line 1321
	lw	t2, -24(sp)	! line 1321
	lw	t6, -28(sp)	! line 1321
	subi	sp, sp, 48	! line 1321
	sw	ra, 0(sp)	! line 1321
	lw	tmp, 0(t6)	! line 1321
	jalr	ra, tmp, 0	! line 1321
	lw	ra, 0(sp)	! line 1321
	addi	sp, sp, 48	! line 1321
beq_cont.20537:
beq_cont.20535:
	jal	%zero, beq_cont.20533	! line 1332-1344
beq_else.20532:
	slli	t3, t2, 2	! line 904
	add	t1, t1, t3	! line 904
	lw	t1, 0(t1)	! line 904
	lw	t3, 40(t1)	! line 905-917
	flw	f0, 0(t3)	! line 906
	li	t5, 1	! line 907
	flw	f1, 4(t3)	! line 907
	sw	s0, -28(sp)	! line 908
	li	s0, 2	! line 908
	flw	f2, 8(t3)	! line 908
	sw	s1, -32(sp)	! line 909-917
	lw	s1, 4(t0)	! line 909-917
	slli	t2, t2, 2	! line 910
	add	t2, s1, t2	! line 910
	lw	t2, 0(t2)	! line 910
	lw	s1, 4(t1)	! line 911-917
	sw	t6, -36(sp)	! line 1337
	sw	s2, -40(sp)	! line 1337
	bne	s1, t5, beq_else.20538	! line 1337
	lw	t3, 0(t0)	! line 913
	mv	t0, t1	! line 403
	mv	t6, t4	! line 403
	mv	t1, t3	! line 403
	subi	sp, sp, 48	! line 403
	sw	ra, 0(sp)	! line 403
	lw	tmp, 0(t6)	! line 403
	jalr	ra, tmp, 0	! line 403
	lw	ra, 0(sp)	! line 403
	addi	sp, sp, 48	! line 403
	jal	%zero, beq_cont.20539	! line 1337
beq_else.20538:
	bne	s1, s0, beq_else.20540	! line 914-917
	flw	f0, 0(t2)	! line 877
	fisneg	t1, f0	! line 877
	bne	t1, zero, beq_else.20542	! line 877-880
	li	t0, 0	! line 880
	jal	%zero, beq_cont.20543	! line 877-880
beq_else.20542:
	flw	f0, 0(t2)	! line 878
	flw	f1, 12(t3)	! line 878
	fmul	f0, f0, f1	! line 878
	lw	t1, -20(sp)	! line 878
	fsw	f0, 0(t1)	! line 878
	li	t0, 1	! line 879
beq_cont.20543:
	jal	%zero, beq_cont.20541	! line 914-917
beq_else.20540:
	lw	t4, -16(sp)	! line 917
	mv	t0, t1	! line 917
	mv	t6, t4	! line 917
	mv	t1, t2	! line 917
	mv	t2, t3	! line 917
	subi	sp, sp, 48	! line 917
	sw	ra, 0(sp)	! line 917
	lw	tmp, 0(t6)	! line 917
	jalr	ra, tmp, 0	! line 917
	lw	ra, 0(sp)	! line 917
	addi	sp, sp, 48	! line 917
beq_cont.20541:
beq_cont.20539:
	bne	t0, zero, beq_else.20544	! line 1338-1343
	jal	%zero, beq_cont.20545	! line 1338-1343
beq_else.20544:
	lw	t0, -20(sp)	! line 1339
	flw	f0, 0(t0)	! line 1339
	lw	t0, -12(sp)	! line 1340
	flw	f1, 0(t0)	! line 1340
	fless	t1, f0, f1	! line 1340
	bne	t1, zero, beq_else.20546	! line 1340-1342
	jal	%zero, beq_cont.20547	! line 1340-1342
beq_else.20546:
	lw	t1, -40(sp)	! line 1317
	lw	t2, 4(t1)	! line 1317
	li	t3, -1	! line 1318
	bne	t2, t3, beq_else.20548	! line 1318-1322
	jal	%zero, beq_cont.20549	! line 1318-1322
beq_else.20548:
	slli	t2, t2, 2	! line 1319
	lw	t3, -36(sp)	! line 1319
	add	t2, t3, t2	! line 1319
	lw	t2, 0(t2)	! line 1319
	lw	t4, -24(sp)	! line 1320
	lw	t6, -32(sp)	! line 1320
	mv	t1, t2	! line 1320
	mv	t0, zero	! line 1320
	mv	t2, t4	! line 1320
	subi	sp, sp, 48	! line 1320
	sw	ra, 0(sp)	! line 1320
	lw	tmp, 0(t6)	! line 1320
	jalr	ra, tmp, 0	! line 1320
	lw	ra, 0(sp)	! line 1320
	addi	sp, sp, 48	! line 1320
	lw	t0, -40(sp)	! line 1317
	lw	t1, 8(t0)	! line 1317
	li	t2, -1	! line 1318
	bne	t1, t2, beq_else.20550	! line 1318-1322
	jal	%zero, beq_cont.20551	! line 1318-1322
beq_else.20550:
	slli	t1, t1, 2	! line 1319
	lw	t2, -36(sp)	! line 1319
	add	t1, t2, t1	! line 1319
	lw	t1, 0(t1)	! line 1319
	lw	t2, -24(sp)	! line 1320
	lw	t6, -32(sp)	! line 1320
	mv	t0, zero	! line 1320
	subi	sp, sp, 48	! line 1320
	sw	ra, 0(sp)	! line 1320
	lw	tmp, 0(t6)	! line 1320
	jalr	ra, tmp, 0	! line 1320
	lw	ra, 0(sp)	! line 1320
	addi	sp, sp, 48	! line 1320
	li	t0, 3	! line 1321
	lw	t1, -40(sp)	! line 1321
	lw	t2, -24(sp)	! line 1321
	lw	t6, -28(sp)	! line 1321
	subi	sp, sp, 48	! line 1321
	sw	ra, 0(sp)	! line 1321
	lw	tmp, 0(t6)	! line 1321
	jalr	ra, tmp, 0	! line 1321
	lw	ra, 0(sp)	! line 1321
	addi	sp, sp, 48	! line 1321
beq_cont.20551:
beq_cont.20549:
beq_cont.20547:
beq_cont.20545:
beq_cont.20533:
	li	t0, 1	! line 1345
	lw	t1, -8(sp)	! line 1345
	lw	t2, -24(sp)	! line 1345
	lw	t6, -4(sp)	! line 1345
	subi	sp, sp, 48	! line 1345
	sw	ra, 0(sp)	! line 1345
	lw	tmp, 0(t6)	! line 1345
	jalr	ra, tmp, 0	! line 1345
	lw	ra, 0(sp)	! line 1345
	addi	sp, sp, 48	! line 1345
beq_cont.20531:
	lw	t0, -12(sp)	! line 1354
	flw	f0, 0(t0)	! line 1354
	la	tmp, l.14962
	flw	f1, 0(tmp)	! line 1356
	fless	t0, f1, f0	! line 1356
	bne	t0, zero, beq_else.20552	! line 1356-1358
	li	t0, 0	! line 1358
	ret
beq_else.20552:
	la	tmp, l.15149
	flw	f1, 0(tmp)	! line 1357
	fless	t0, f0, f1	! line 1357
	ret
get_nvector_second.2848:
	lw	t1, 8(t6)	! line 0
	lw	t2, 4(t6)	! line 0
	flw	f0, 0(t2)	! line 1386
	lw	t3, 20(t0)	! line 1386
	flw	f1, 0(t3)	! line 1386
	fsub	f0, f0, f1	! line 1386
	flw	f1, 4(t2)	! line 1387
	lw	t3, 20(t0)	! line 1387
	flw	f2, 4(t3)	! line 1387
	fsub	f1, f1, f2	! line 1387
	flw	f2, 8(t2)	! line 1388
	lw	t2, 20(t0)	! line 1388
	flw	f3, 8(t2)	! line 1388
	fsub	f2, f2, f3	! line 1388
	lw	t2, 16(t0)	! line 1390-1403
	flw	f3, 0(t2)	! line 1390
	fmul	f3, f3, f0	! line 1390
	lw	t2, 16(t0)	! line 1391-1403
	flw	f4, 4(t2)	! line 1391
	fmul	f4, f4, f1	! line 1391
	lw	t2, 16(t0)	! line 1392-1403
	flw	f5, 8(t2)	! line 1392
	fmul	f5, f5, f2	! line 1392
	lw	t2, 12(t0)	! line 1394-1403
	bne	t2, zero, beq_else.20553	! line 1394-1402
	fsw	f3, 0(t1)	! line 1395
	fsw	f4, 4(t1)	! line 1396
	fsw	f5, 8(t1)	! line 1397
	jal	%zero, beq_cont.20554	! line 1394-1402
beq_else.20553:
	lw	t2, 36(t0)	! line 1399-1401
	flw	f6, 8(t2)	! line 1399
	fmul	f6, f6, f1	! line 1399
	lw	t2, 36(t0)	! line 1399
	flw	f7, 4(t2)	! line 1399
	fmul	f7, f7, f2	! line 1399
	fadd	f6, f6, f7	! line 1399
	fhalf	f6, f6	! line 1399
	fadd	f3, f6, f3	! line 1399
	fsw	f3, 0(t1)	! line 1399
	lw	t2, 36(t0)	! line 1400
	flw	f3, 8(t2)	! line 1400
	fmul	f3, f3, f0	! line 1400
	lw	t2, 36(t0)	! line 1400
	flw	f6, 0(t2)	! line 1400
	fmul	f2, f6, f2	! line 1400
	fadd	f2, f3, f2	! line 1400
	fhalf	f2, f2	! line 1400
	fadd	f2, f2, f4	! line 1400
	fsw	f2, 4(t1)	! line 1400
	lw	t2, 36(t0)	! line 1401
	flw	f2, 4(t2)	! line 1401
	fmul	f0, f2, f0	! line 1401
	lw	t2, 36(t0)	! line 1401
	flw	f2, 0(t2)	! line 1401
	fmul	f1, f2, f1	! line 1401
	fadd	f0, f0, f1	! line 1401
	fhalf	f0, f0	! line 1401
	fadd	f0, f0, f5	! line 1401
	fsw	f0, 8(t1)	! line 1401
beq_cont.20554:
	lw	t0, 24(t0)	! line 1403
	mv	t5, t1	! line 157
	mv	t1, t0	! line 157
	mv	t0, t5	! line 157
	jal	%zero, 	vecunit_sgn.2559	! line 157
get_nvector.2850:
	lw	t2, 12(t6)	! line 0
	lw	t3, 8(t6)	! line 0
	lw	t6, 4(t6)	! line 0
	lw	t4, 4(t0)	! line 1408-1414
	li	t5, 1	! line 1409
	bne	t4, t5, beq_else.20555	! line 1409-1414
	lw	t0, 0(t3)	! line 1370
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 56
	fsw	f0, 0(t2)	! line 49
	fsw	f0, 4(t2)	! line 50
	fsw	f0, 8(t2)	! line 1372
	subi	t0, t0, 1	! line 1373
	slli	t3, t0, 2	! line 1373
	add	t1, t1, t3	! line 1373
	flw	f0, 0(t1)	! line 1373
	fiszero	t1, f0	! line 20
	bne	t1, zero, beq_else.20556	! line 1373
	fispos	t1, f0	! line 21
	bne	t1, zero, beq_else.20558	! line 21-22
	la	tmp, l.14449
	flw	f0, 0(tmp)	! line 22
	jal	%zero, beq_cont.20559	! line 21-22
beq_else.20558:
	la	tmp, l.14373
	flw	f0, 0(tmp)	! line 21
beq_cont.20559:
	jal	%zero, beq_cont.20557	! line 1373
beq_else.20556:
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 20
beq_cont.20557:
	fneg	f0, f0	! line 1373
	slli	t0, t0, 2	! line 1373
	add	t0, t2, t0	! line 1373
	fsw	f0, 0(t0)	! line 1373
	ret
beq_else.20555:
	li	t1, 2	! line 1411
	bne	t4, t1, beq_else.20561	! line 1411-1414
	lw	t1, 16(t0)	! line 1379
	flw	f0, 0(t1)	! line 1379
	fneg	f0, f0	! line 1379
	fsw	f0, 0(t2)	! line 1379
	lw	t1, 16(t0)	! line 1380
	flw	f0, 4(t1)	! line 1380
	fneg	f0, f0	! line 1380
	fsw	f0, 4(t2)	! line 1380
	lw	t0, 16(t0)	! line 1381
	flw	f0, 8(t0)	! line 1381
	fneg	f0, f0	! line 1381
	fsw	f0, 8(t2)	! line 1381
	ret
beq_else.20561:
	lw	tmp, 0(t6)	! line 1414
	jalr	%zero, tmp, 0	! line 1414
utexture.2853:
	lw	t2, 12(t6)	! line 0
	flw	f0, 8(t6)	! line 0
	lw	t3, 0(t0)	! line 1422-1491
	lw	t4, 32(t0)	! line 1424
	flw	f1, 0(t4)	! line 1424
	fsw	f1, 0(t2)	! line 1424
	lw	t4, 32(t0)	! line 1425
	flw	f1, 4(t4)	! line 1425
	fsw	f1, 4(t2)	! line 1425
	lw	t4, 32(t0)	! line 1426
	flw	f1, 8(t4)	! line 1426
	fsw	f1, 8(t2)	! line 1426
	li	t4, 1	! line 1427
	bne	t3, t4, beq_else.20563	! line 1427-1491
	flw	f0, 0(t1)	! line 1430
	lw	t3, 20(t0)	! line 1430
	flw	f1, 0(t3)	! line 1430
	fsub	f0, f0, f1	! line 1430
	la	tmp, l.15246
	flw	f1, 0(tmp)	! line 1432
	fmul	f1, f1, f0	! line 1432
	floor	f1, f1	! line 1432
	la	tmp, l.15247
	flw	f2, 0(tmp)	! line 1432
	fmul	f1, f1, f2	! line 1432
	fsub	f0, f0, f1	! line 1433
	la	tmp, l.15218
	flw	f1, 0(tmp)	! line 1433
	fless	t3, f0, f1	! line 1432-1433
	flw	f0, 8(t1)	! line 1435
	lw	t0, 20(t0)	! line 1435
	flw	f1, 8(t0)	! line 1435
	fsub	f0, f0, f1	! line 1435
	la	tmp, l.15246
	flw	f1, 0(tmp)	! line 1437
	fmul	f1, f1, f0	! line 1437
	floor	f1, f1	! line 1437
	la	tmp, l.15247
	flw	f2, 0(tmp)	! line 1437
	fmul	f1, f1, f2	! line 1437
	fsub	f0, f0, f1	! line 1438
	la	tmp, l.15218
	flw	f1, 0(tmp)	! line 1438
	fless	t0, f0, f1	! line 1437-1438
	bne	t3, zero, beq_else.20564	! line 1441-1443
	bne	t0, zero, beq_else.20566	! line 1443
	la	tmp, l.15210
	flw	f0, 0(tmp)	! line 1443
	jal	%zero, beq_cont.20567	! line 1443
beq_else.20566:
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1443
beq_cont.20567:
	jal	%zero, beq_cont.20565	! line 1441-1443
beq_else.20564:
	bne	t0, zero, beq_else.20568	! line 1442
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1442
	jal	%zero, beq_cont.20569	! line 1442
beq_else.20568:
	la	tmp, l.15210
	flw	f0, 0(tmp)	! line 1442
beq_cont.20569:
beq_cont.20565:
	fsw	f0, 4(t2)	! line 1440-1443
	ret
beq_else.20563:
	li	t4, 2	! line 1445
	bne	t3, t4, beq_else.20571	! line 1445-1491
	flw	f1, 4(t1)	! line 1448
	la	tmp, l.15232
	flw	f2, 0(tmp)	! line 1448
	fmul	f1, f1, f2	! line 1448
	la	tmp, l.14330
	flw	f2, 0(tmp)	! line 28
	fless	t0, f2, f1	! line 45
	sw	t2, -4(sp)	! line 45
	fsw	f0, -8(sp)	! line 45
	bne	t0, zero, beq_else.20572	! line 45
	la	tmp, l.14332
	flw	f3, 0(tmp)	! line 28
	fadd	f1, f3, f1	! line 28
	fless	t0, f2, f1	! line 28
	bne	t0, zero, beq_else.20574	! line 28
	fadd	f1, f3, f1	! line 28
	mv	tmp, ra	! line 28
	fmv	f0, f1	! line 28
	subi	sp, sp, 16	! line 28
	sw	ra, 0(sp)	! line 28
	jal	ra, normalize.2484	! line 28
	lw	ra, 0(sp)	! line 28
	addi	sp, sp, 16	! line 28
	jal	%zero, beq_cont.20575	! line 28
beq_else.20574:
	fless	t0, f3, f1	! line 29-30
	bne	t0, zero, beq_else.20576	! line 29-30
	fmv	f0, f1	! line 30
	jal	%zero, beq_cont.20577	! line 29-30
beq_else.20576:
	fsub	f1, f1, f3	! line 29
	mv	tmp, ra	! line 29
	fmv	f0, f1	! line 29
	subi	sp, sp, 16	! line 29
	sw	ra, 0(sp)	! line 29
	jal	ra, normalize.2484	! line 29
	lw	ra, 0(sp)	! line 29
	addi	sp, sp, 16	! line 29
beq_cont.20577:
beq_cont.20575:
	jal	%zero, beq_cont.20573	! line 45
beq_else.20572:
	la	tmp, l.14332
	flw	f3, 0(tmp)	! line 29
	fless	t0, f3, f1	! line 29-30
	bne	t0, zero, beq_else.20578	! line 29-30
	fmv	f0, f1	! line 30
	jal	%zero, beq_cont.20579	! line 29-30
beq_else.20578:
	fsub	f1, f1, f3	! line 29
	fless	t0, f2, f1	! line 29
	bne	t0, zero, beq_else.20580	! line 29
	fadd	f1, f3, f1	! line 28
	mv	tmp, ra	! line 28
	fmv	f0, f1	! line 28
	subi	sp, sp, 16	! line 28
	sw	ra, 0(sp)	! line 28
	jal	ra, normalize.2484	! line 28
	lw	ra, 0(sp)	! line 28
	addi	sp, sp, 16	! line 28
	jal	%zero, beq_cont.20581	! line 29
beq_else.20580:
	fless	t0, f3, f1	! line 29-30
	bne	t0, zero, beq_else.20582	! line 29-30
	fmv	f0, f1	! line 30
	jal	%zero, beq_cont.20583	! line 29-30
beq_else.20582:
	fsub	f1, f1, f3	! line 29
	mv	tmp, ra	! line 29
	fmv	f0, f1	! line 29
	subi	sp, sp, 16	! line 29
	sw	ra, 0(sp)	! line 29
	jal	ra, normalize.2484	! line 29
	lw	ra, 0(sp)	! line 29
	addi	sp, sp, 16	! line 29
beq_cont.20583:
beq_cont.20581:
beq_cont.20579:
beq_cont.20573:
	flw	f1, -8(sp)	! line 1448
	fless	t0, f0, f1	! line 1448
	bne	t0, zero, beq_else.20584	! line 1448
	fsub	f0, f0, f1	! line 41
	la	tmp, l.14372
	flw	f2, 0(tmp)	! line 37
	fless	t0, f0, f2	! line 41
	bne	t0, zero, beq_else.20586	! line 41
	fsub	f0, f1, f0	! line 37
	mv	tmp, ra	! line 37
	subi	sp, sp, 16	! line 37
	sw	ra, 0(sp)	! line 37
	jal	ra, sin_reduce_to_pi_quarter.2486	! line 37
	lw	ra, 0(sp)	! line 37
	addi	sp, sp, 16	! line 37
	jal	%zero, beq_cont.20587	! line 41
beq_else.20586:
	mv	tmp, ra	! line 38
	subi	sp, sp, 16	! line 38
	sw	ra, 0(sp)	! line 38
	jal	ra, sin_reduce_to_pi_quarter.2486	! line 38
	lw	ra, 0(sp)	! line 38
	addi	sp, sp, 16	! line 38
beq_cont.20587:
	fneg	f0, f0	! line 41
	jal	%zero, beq_cont.20585	! line 1448
beq_else.20584:
	la	tmp, l.14372
	flw	f2, 0(tmp)	! line 37
	fless	t0, f0, f2	! line 37-38
	bne	t0, zero, beq_else.20588	! line 37-38
	fsub	f0, f1, f0	! line 37
	mv	tmp, ra	! line 37
	subi	sp, sp, 16	! line 37
	sw	ra, 0(sp)	! line 37
	jal	ra, sin_reduce_to_pi_quarter.2486	! line 37
	lw	ra, 0(sp)	! line 37
	addi	sp, sp, 16	! line 37
	jal	%zero, beq_cont.20589	! line 37-38
beq_else.20588:
	mv	tmp, ra	! line 38
	subi	sp, sp, 16	! line 38
	sw	ra, 0(sp)	! line 38
	jal	ra, sin_reduce_to_pi_quarter.2486	! line 38
	lw	ra, 0(sp)	! line 38
	addi	sp, sp, 16	! line 38
beq_cont.20589:
beq_cont.20585:
	fsqr	f0, f0	! line 1448
	la	tmp, l.15210
	flw	f1, 0(tmp)	! line 1449
	fmul	f1, f1, f0	! line 1449
	lw	t0, -4(sp)	! line 1449
	fsw	f1, 0(t0)	! line 1449
	la	tmp, l.15210
	flw	f1, 0(tmp)	! line 1450
	la	tmp, l.14373
	flw	f2, 0(tmp)	! line 1450
	fsub	f0, f2, f0	! line 1450
	fmul	f0, f1, f0	! line 1450
	fsw	f0, 4(t0)	! line 1450
	ret
beq_else.20571:
	li	t4, 3	! line 1452
	bne	t3, t4, beq_else.20591	! line 1452-1491
	flw	f1, 0(t1)	! line 1455
	lw	t3, 20(t0)	! line 1455
	flw	f2, 0(t3)	! line 1455
	fsub	f1, f1, f2	! line 1455
	flw	f2, 8(t1)	! line 1456
	lw	t0, 20(t0)	! line 1456
	flw	f3, 8(t0)	! line 1456
	fsub	f2, f2, f3	! line 1456
	fsqr	f1, f1	! line 1457
	fsqr	f2, f2	! line 1457
	fadd	f1, f1, f2	! line 1457
	fsqrt	f1, f1	! line 1457
	la	tmp, l.15218
	flw	f2, 0(tmp)	! line 1457
	finv	f2, f2	! line 1457
	fmul	f1, f1, f2	! line 1457
	floor	f2, f1	! line 1458
	fsub	f1, f1, f2	! line 1458
	la	tmp, l.15200
	flw	f2, 0(tmp)	! line 1458
	fmul	f1, f1, f2	! line 1458
	la	tmp, l.14330
	flw	f2, 0(tmp)	! line 28
	fless	t0, f2, f1	! line 61
	sw	t2, -4(sp)	! line 61
	fsw	f0, -8(sp)	! line 61
	bne	t0, zero, beq_else.20592	! line 61
	la	tmp, l.14332
	flw	f3, 0(tmp)	! line 28
	fadd	f1, f3, f1	! line 28
	fless	t0, f2, f1	! line 28
	bne	t0, zero, beq_else.20594	! line 28
	fadd	f1, f3, f1	! line 28
	mv	tmp, ra	! line 28
	fmv	f0, f1	! line 28
	subi	sp, sp, 16	! line 28
	sw	ra, 0(sp)	! line 28
	jal	ra, normalize.2484	! line 28
	lw	ra, 0(sp)	! line 28
	addi	sp, sp, 16	! line 28
	jal	%zero, beq_cont.20595	! line 28
beq_else.20594:
	fless	t0, f3, f1	! line 29-30
	bne	t0, zero, beq_else.20596	! line 29-30
	fmv	f0, f1	! line 30
	jal	%zero, beq_cont.20597	! line 29-30
beq_else.20596:
	fsub	f1, f1, f3	! line 29
	mv	tmp, ra	! line 29
	fmv	f0, f1	! line 29
	subi	sp, sp, 16	! line 29
	sw	ra, 0(sp)	! line 29
	jal	ra, normalize.2484	! line 29
	lw	ra, 0(sp)	! line 29
	addi	sp, sp, 16	! line 29
beq_cont.20597:
beq_cont.20595:
	jal	%zero, beq_cont.20593	! line 61
beq_else.20592:
	la	tmp, l.14332
	flw	f3, 0(tmp)	! line 29
	fless	t0, f3, f1	! line 29-30
	bne	t0, zero, beq_else.20598	! line 29-30
	fmv	f0, f1	! line 30
	jal	%zero, beq_cont.20599	! line 29-30
beq_else.20598:
	fsub	f1, f1, f3	! line 29
	fless	t0, f2, f1	! line 29
	bne	t0, zero, beq_else.20600	! line 29
	fadd	f1, f3, f1	! line 28
	mv	tmp, ra	! line 28
	fmv	f0, f1	! line 28
	subi	sp, sp, 16	! line 28
	sw	ra, 0(sp)	! line 28
	jal	ra, normalize.2484	! line 28
	lw	ra, 0(sp)	! line 28
	addi	sp, sp, 16	! line 28
	jal	%zero, beq_cont.20601	! line 29
beq_else.20600:
	fless	t0, f3, f1	! line 29-30
	bne	t0, zero, beq_else.20602	! line 29-30
	fmv	f0, f1	! line 30
	jal	%zero, beq_cont.20603	! line 29-30
beq_else.20602:
	fsub	f1, f1, f3	! line 29
	mv	tmp, ra	! line 29
	fmv	f0, f1	! line 29
	subi	sp, sp, 16	! line 29
	sw	ra, 0(sp)	! line 29
	jal	ra, normalize.2484	! line 29
	lw	ra, 0(sp)	! line 29
	addi	sp, sp, 16	! line 29
beq_cont.20603:
beq_cont.20601:
beq_cont.20599:
beq_cont.20593:
	flw	f1, -8(sp)	! line 1459
	fless	t0, f0, f1	! line 1459
	bne	t0, zero, beq_else.20604	! line 1459
	fsub	f0, f0, f1	! line 57
	la	tmp, l.14372
	flw	f2, 0(tmp)	! line 53
	fless	t0, f0, f2	! line 57
	bne	t0, zero, beq_else.20606	! line 57
	fsub	f0, f1, f0	! line 53
	mv	tmp, ra	! line 53
	subi	sp, sp, 16	! line 53
	sw	ra, 0(sp)	! line 53
	jal	ra, cos_reduce_to_pi_quarter.2494	! line 53
	lw	ra, 0(sp)	! line 53
	addi	sp, sp, 16	! line 53
	fneg	f0, f0	! line 53
	jal	%zero, beq_cont.20607	! line 57
beq_else.20606:
	mv	tmp, ra	! line 54
	subi	sp, sp, 16	! line 54
	sw	ra, 0(sp)	! line 54
	jal	ra, cos_reduce_to_pi_quarter.2494	! line 54
	lw	ra, 0(sp)	! line 54
	addi	sp, sp, 16	! line 54
beq_cont.20607:
	fneg	f0, f0	! line 57
	jal	%zero, beq_cont.20605	! line 1459
beq_else.20604:
	la	tmp, l.14372
	flw	f2, 0(tmp)	! line 53
	fless	t0, f0, f2	! line 53-54
	bne	t0, zero, beq_else.20608	! line 53-54
	fsub	f0, f1, f0	! line 53
	mv	tmp, ra	! line 53
	subi	sp, sp, 16	! line 53
	sw	ra, 0(sp)	! line 53
	jal	ra, cos_reduce_to_pi_quarter.2494	! line 53
	lw	ra, 0(sp)	! line 53
	addi	sp, sp, 16	! line 53
	fneg	f0, f0	! line 53
	jal	%zero, beq_cont.20609	! line 53-54
beq_else.20608:
	mv	tmp, ra	! line 54
	subi	sp, sp, 16	! line 54
	sw	ra, 0(sp)	! line 54
	jal	ra, cos_reduce_to_pi_quarter.2494	! line 54
	lw	ra, 0(sp)	! line 54
	addi	sp, sp, 16	! line 54
beq_cont.20609:
beq_cont.20605:
	fsqr	f0, f0	! line 1459
	la	tmp, l.15210
	flw	f1, 0(tmp)	! line 1460
	fmul	f1, f1, f0	! line 1460
	lw	t0, -4(sp)	! line 1460
	fsw	f1, 4(t0)	! line 1460
	la	tmp, l.14373
	flw	f1, 0(tmp)	! line 1461
	fsub	f0, f1, f0	! line 1461
	la	tmp, l.15210
	flw	f1, 0(tmp)	! line 1461
	fmul	f0, f0, f1	! line 1461
	fsw	f0, 8(t0)	! line 1461
	ret
beq_else.20591:
	li	t4, 4	! line 1463
	bne	t3, t4, beq_else.20611	! line 1463-1491
	flw	f0, 0(t1)	! line 1465
	lw	t3, 20(t0)	! line 1465
	flw	f1, 0(t3)	! line 1465
	fsub	f0, f0, f1	! line 1465
	lw	t3, 16(t0)	! line 1465
	flw	f1, 0(t3)	! line 1465
	fsqrt	f1, f1	! line 1465
	fmul	f0, f0, f1	! line 1465
	flw	f1, 8(t1)	! line 1466
	lw	t3, 20(t0)	! line 1466
	flw	f2, 8(t3)	! line 1466
	fsub	f1, f1, f2	! line 1466
	lw	t3, 16(t0)	! line 1466
	flw	f2, 8(t3)	! line 1466
	fsqrt	f2, f2	! line 1466
	fmul	f1, f1, f2	! line 1466
	fsqr	f2, f0	! line 1467
	fsqr	f3, f1	! line 1467
	fadd	f2, f2, f3	! line 1467
	fabs	f3, f0	! line 1469
	la	tmp, l.15195
	flw	f4, 0(tmp)	! line 1469
	fless	t3, f3, f4	! line 1469
	sw	t2, -4(sp)	! line 1469-1474
	fsw	f2, -12(sp)	! line 1469-1474
	sw	t0, -16(sp)	! line 1469-1474
	sw	t1, -20(sp)	! line 1469-1474
	bne	t3, zero, beq_else.20612	! line 1469-1474
	finv	f0, f0	! line 1472
	fmul	f0, f1, f0	! line 1472
	fabs	f0, f0	! line 1472
	la	tmp, l.14330
	flw	f1, 0(tmp)	! line 70
	fless	t3, f1, f0	! line 1474
	bne	t3, zero, beq_else.20614	! line 1474
	fneg	f0, f0	! line 70
	mv	tmp, ra	! line 70
	subi	sp, sp, 24	! line 70
	sw	ra, 0(sp)	! line 70
	jal	ra, atan_reduce.2502	! line 70
	lw	ra, 0(sp)	! line 70
	addi	sp, sp, 24	! line 70
	fneg	f0, f0	! line 70
	jal	%zero, beq_cont.20615	! line 1474
beq_else.20614:
	mv	tmp, ra	! line 71
	subi	sp, sp, 24	! line 71
	sw	ra, 0(sp)	! line 71
	jal	ra, atan_reduce.2502	! line 71
	lw	ra, 0(sp)	! line 71
	addi	sp, sp, 24	! line 71
beq_cont.20615:
	la	tmp, l.15199
	flw	f1, 0(tmp)	! line 1474
	fmul	f0, f0, f1	! line 1474
	la	tmp, l.15200
	flw	f1, 0(tmp)	! line 1474
	finv	f1, f1	! line 1474
	fmul	f0, f0, f1	! line 1474
	jal	%zero, beq_cont.20613	! line 1469-1474
beq_else.20612:
	la	tmp, l.15196
	flw	f0, 0(tmp)	! line 1470
beq_cont.20613:
	floor	f1, f0	! line 1476
	fsub	f0, f0, f1	! line 1476
	lw	t0, -20(sp)	! line 1478
	flw	f1, 4(t0)	! line 1478
	lw	t0, -16(sp)	! line 1478
	lw	t1, 20(t0)	! line 1478
	flw	f2, 4(t1)	! line 1478
	fsub	f1, f1, f2	! line 1478
	lw	t0, 16(t0)	! line 1478
	flw	f2, 4(t0)	! line 1478
	fsqrt	f2, f2	! line 1478
	fmul	f1, f1, f2	! line 1478
	flw	f2, -12(sp)	! line 1480
	fabs	f3, f2	! line 1480
	la	tmp, l.15195
	flw	f4, 0(tmp)	! line 1480
	fless	t0, f3, f4	! line 1480
	fsw	f0, -24(sp)	! line 1480-1484
	bne	t0, zero, beq_else.20616	! line 1480-1484
	finv	f2, f2	! line 1483
	fmul	f1, f1, f2	! line 1483
	fabs	f1, f1	! line 1483
	la	tmp, l.14330
	flw	f2, 0(tmp)	! line 70
	fless	t0, f2, f1	! line 1484
	bne	t0, zero, beq_else.20618	! line 1484
	fneg	f1, f1	! line 70
	mv	tmp, ra	! line 70
	fmv	f0, f1	! line 70
	subi	sp, sp, 32	! line 70
	sw	ra, 0(sp)	! line 70
	jal	ra, atan_reduce.2502	! line 70
	lw	ra, 0(sp)	! line 70
	addi	sp, sp, 32	! line 70
	fneg	f0, f0	! line 70
	jal	%zero, beq_cont.20619	! line 1484
beq_else.20618:
	mv	tmp, ra	! line 71
	fmv	f0, f1	! line 71
	subi	sp, sp, 32	! line 71
	sw	ra, 0(sp)	! line 71
	jal	ra, atan_reduce.2502	! line 71
	lw	ra, 0(sp)	! line 71
	addi	sp, sp, 32	! line 71
beq_cont.20619:
	la	tmp, l.15199
	flw	f1, 0(tmp)	! line 1484
	fmul	f0, f0, f1	! line 1484
	la	tmp, l.15200
	flw	f1, 0(tmp)	! line 1484
	finv	f1, f1	! line 1484
	fmul	f0, f0, f1	! line 1484
	jal	%zero, beq_cont.20617	! line 1480-1484
beq_else.20616:
	la	tmp, l.15196
	flw	f0, 0(tmp)	! line 1481
beq_cont.20617:
	floor	f1, f0	! line 1486
	fsub	f0, f0, f1	! line 1486
	la	tmp, l.15208
	flw	f1, 0(tmp)	! line 1487
	la	tmp, l.15209
	flw	f2, 0(tmp)	! line 1487
	flw	f3, -24(sp)	! line 1487
	fsub	f2, f2, f3	! line 1487
	fsqr	f2, f2	! line 1487
	fsub	f1, f1, f2	! line 1487
	la	tmp, l.15209
	flw	f2, 0(tmp)	! line 1487
	fsub	f0, f2, f0	! line 1487
	fsqr	f0, f0	! line 1487
	fsub	f0, f1, f0	! line 1487
	fisneg	t0, f0	! line 1488
	bne	t0, zero, beq_else.20620	! line 1488
	jal	%zero, beq_cont.20621	! line 1488
beq_else.20620:
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1488
beq_cont.20621:
	la	tmp, l.15210
	flw	f1, 0(tmp)	! line 1489
	fmul	f0, f1, f0	! line 1489
	la	tmp, l.15211
	flw	f1, 0(tmp)	! line 1489
	finv	f1, f1	! line 1489
	fmul	f0, f0, f1	! line 1489
	lw	t0, -4(sp)	! line 1489
	fsw	f0, 8(t0)	! line 1489
	ret
beq_else.20611:
	ret
trace_reflections.2860:
	lw	t2, 40(t6)	! line 0
	lw	t3, 36(t6)	! line 0
	lw	t4, 32(t6)	! line 0
	lw	t5, 28(t6)	! line 0
	lw	s0, 24(t6)	! line 0
	lw	s1, 20(t6)	! line 0
	lw	s2, 16(t6)	! line 0
	sw	t4, -4(sp)	! line 0
	lw	t4, 12(t6)	! line 0
	sw	s0, -8(sp)	! line 0
	lw	s0, 8(t6)	! line 0
	sw	t6, -12(sp)	! line 0
	lw	t6, 4(t6)	! line 0
	blt	t0, zero, bge_else.20624	! line 1516-1536
	sw	t0, -16(sp)	! line 1517
	slli	t0, t0, 2	! line 1517
	add	t0, s1, t0	! line 1517
	lw	t0, 0(t0)	! line 1517
	lw	s1, 4(t0)	! line 1518-1535
	la	tmp, l.15124
	flw	f2, 0(tmp)	! line 1352
	fsw	f2, 0(t3)	! line 1352
	sw	t1, -20(sp)	! line 1353
	lw	t1, 0(s2)	! line 1353
	fsw	f1, -24(sp)	! line 1353
	fsw	f0, -28(sp)	! line 1353
	sw	t4, -32(sp)	! line 1353
	sw	s1, -36(sp)	! line 1353
	sw	t5, -40(sp)	! line 1353
	sw	s2, -44(sp)	! line 1353
	sw	t0, -48(sp)	! line 1353
	sw	s0, -52(sp)	! line 1353
	sw	t6, -56(sp)	! line 1353
	sw	t3, -60(sp)	! line 1353
	mv	t0, zero	! line 1353
	mv	t6, t2	! line 1353
	mv	t2, s1	! line 1353
	subi	sp, sp, 64	! line 1353
	sw	ra, 0(sp)	! line 1353
	lw	tmp, 0(t6)	! line 1353
	jalr	ra, tmp, 0	! line 1353
	lw	ra, 0(sp)	! line 1353
	addi	sp, sp, 64	! line 1353
	lw	t0, -60(sp)	! line 1354
	flw	f0, 0(t0)	! line 1354
	la	tmp, l.14962
	flw	f1, 0(tmp)	! line 1356
	fless	t0, f1, f0	! line 1356
	bne	t0, zero, beq_else.20625	! line 1521
	li	t0, 0	! line 1358
	jal	%zero, beq_cont.20626	! line 1521
beq_else.20625:
	la	tmp, l.15149
	flw	f1, 0(tmp)	! line 1357
	fless	t0, f0, f1	! line 1357
beq_cont.20626:
	bne	t0, zero, beq_else.20627	! line 1521-1534
	jal	%zero, beq_cont.20628	! line 1521-1534
beq_else.20627:
	lw	t0, -56(sp)	! line 1522
	lw	t0, 0(t0)	! line 1522
	slli	t0, t0, 2	! line 1522
	lw	t1, -52(sp)	! line 1522
	lw	t1, 0(t1)	! line 1522
	add	t0, t0, t1	! line 1522
	lw	t1, -48(sp)	! line 1523-1533
	lw	t2, 0(t1)	! line 1523-1533
	bne	t0, t2, beq_else.20629	! line 417
	lw	t0, -44(sp)	! line 1525
	lw	t0, 0(t0)	! line 1525
	lw	t6, -40(sp)	! line 1525
	mv	t1, t0	! line 1525
	mv	t0, zero	! line 1525
	subi	sp, sp, 64	! line 1525
	sw	ra, 0(sp)	! line 1525
	lw	tmp, 0(t6)	! line 1525
	jalr	ra, tmp, 0	! line 1525
	lw	ra, 0(sp)	! line 1525
	addi	sp, sp, 64	! line 1525
	bne	t0, zero, beq_else.20631	! line 1525-1532
	lw	t0, -36(sp)	! line 1527-1531
	lw	t1, 0(t0)	! line 1527-1531
	lw	t2, -32(sp)	! line 81
	flw	f0, 0(t2)	! line 81
	flw	f1, 0(t1)	! line 81
	fmul	f0, f0, f1	! line 81
	flw	f1, 4(t2)	! line 81
	flw	f2, 4(t1)	! line 81
	fmul	f1, f1, f2	! line 81
	fadd	f0, f0, f1	! line 81
	flw	f1, 8(t2)	! line 81
	flw	f2, 8(t1)	! line 81
	fmul	f1, f1, f2	! line 81
	fadd	f0, f0, f1	! line 1527
	lw	t1, -48(sp)	! line 1528-1531
	flw	f1, 8(t1)	! line 1528-1531
	flw	f2, -28(sp)	! line 1529
	fmul	f3, f2, f1	! line 1529
	fmul	f0, f3, f0	! line 1529
	lw	t0, 0(t0)	! line 1530-1531
	lw	t1, -20(sp)	! line 81
	flw	f3, 0(t1)	! line 81
	flw	f4, 0(t0)	! line 81
	fmul	f3, f3, f4	! line 81
	flw	f4, 4(t1)	! line 81
	flw	f5, 4(t0)	! line 81
	fmul	f4, f4, f5	! line 81
	fadd	f3, f3, f4	! line 81
	flw	f4, 8(t1)	! line 81
	flw	f5, 8(t0)	! line 81
	fmul	f4, f4, f5	! line 81
	fadd	f3, f3, f4	! line 1530
	fmul	f1, f3, f1	! line 1530
	fispos	t0, f0	! line 1500
	bne	t0, zero, beq_else.20633	! line 1500-1502
	jal	%zero, beq_cont.20634	! line 1500-1502
beq_else.20633:
	lw	t0, -8(sp)	! line 91
	flw	f3, 0(t0)	! line 91
	lw	t2, -4(sp)	! line 91
	flw	f4, 0(t2)	! line 91
	fmul	f4, f4, f0	! line 91
	fadd	f3, f3, f4	! line 91
	fsw	f3, 0(t0)	! line 91
	flw	f3, 4(t0)	! line 92
	flw	f4, 4(t2)	! line 92
	fmul	f4, f4, f0	! line 92
	fadd	f3, f3, f4	! line 92
	fsw	f3, 4(t0)	! line 92
	flw	f3, 8(t0)	! line 93
	flw	f4, 8(t2)	! line 93
	fmul	f0, f4, f0	! line 93
	fadd	f0, f3, f0	! line 93
	fsw	f0, 8(t0)	! line 93
beq_cont.20634:
	fispos	t0, f1	! line 1505
	bne	t0, zero, beq_else.20635	! line 1505-1510
	jal	%zero, beq_cont.20636	! line 1505-1510
beq_else.20635:
	fsqr	f0, f1	! line 1506
	fsqr	f0, f0	! line 1506
	flw	f1, -24(sp)	! line 1506
	fmul	f0, f0, f1	! line 1506
	lw	t0, -8(sp)	! line 1507
	flw	f3, 0(t0)	! line 1507
	fadd	f3, f3, f0	! line 1507
	fsw	f3, 0(t0)	! line 1507
	flw	f3, 4(t0)	! line 1508
	fadd	f3, f3, f0	! line 1508
	fsw	f3, 4(t0)	! line 1508
	flw	f3, 8(t0)	! line 1509
	fadd	f0, f3, f0	! line 1509
	fsw	f0, 8(t0)	! line 1509
beq_cont.20636:
	jal	%zero, beq_cont.20632	! line 1525-1532
beq_else.20631:
beq_cont.20632:
	jal	%zero, beq_cont.20630	! line 417
beq_else.20629:
beq_cont.20630:
beq_cont.20628:
	lw	t0, -16(sp)	! line 1535
	subi	t0, t0, 1	! line 1535
	flw	f0, -28(sp)	! line 1535
	flw	f1, -24(sp)	! line 1535
	lw	t1, -20(sp)	! line 1535
	lw	t6, -12(sp)	! line 1535
	lw	tmp, 0(t6)	! line 1535
	jalr	%zero, tmp, 0	! line 1535
bge_else.20624:
	ret
trace_ray.2865:
	lw	t3, 84(t6)	! line 0
	lw	t4, 80(t6)	! line 0
	lw	t5, 76(t6)	! line 0
	lw	s0, 72(t6)	! line 0
	lw	s1, 68(t6)	! line 0
	lw	s2, 64(t6)	! line 0
	sw	t4, -4(sp)	! line 0
	lw	t4, 60(t6)	! line 0
	sw	s2, -8(sp)	! line 0
	lw	s2, 56(t6)	! line 0
	sw	s2, -12(sp)	! line 0
	lw	s2, 52(t6)	! line 0
	sw	s2, -16(sp)	! line 0
	lw	s2, 48(t6)	! line 0
	sw	s1, -20(sp)	! line 0
	lw	s1, 44(t6)	! line 0
	sw	t3, -24(sp)	! line 0
	lw	t3, 40(t6)	! line 0
	sw	t4, -28(sp)	! line 0
	lw	t4, 36(t6)	! line 0
	sw	t4, -32(sp)	! line 0
	lw	t4, 32(t6)	! line 0
	sw	t4, -36(sp)	! line 0
	lw	t4, 28(t6)	! line 0
	sw	t4, -40(sp)	! line 0
	lw	t4, 24(t6)	! line 0
	sw	t3, -44(sp)	! line 0
	lw	t3, 20(t6)	! line 0
	sw	t3, -48(sp)	! line 0
	lw	t3, 16(t6)	! line 0
	sw	t3, -52(sp)	! line 0
	lw	t3, 12(t6)	! line 0
	sw	t3, -56(sp)	! line 0
	lw	t3, 8(t6)	! line 0
	sw	t6, -60(sp)	! line 0
	lw	t6, 4(t6)	! line 0
	sw	t3, -64(sp)	! line 1542
	li	t3, 4	! line 1542
	blt	t3, t0, bge_else.20638	! line 1542-1623
	lw	t3, 8(t2)	! line 1543-1622
	la	tmp, l.15124
	flw	f2, 0(tmp)	! line 1263
	fsw	f2, 0(s0)	! line 1263
	sw	s1, -68(sp)	! line 1264
	lw	s1, 0(s1)	! line 1264
	fsw	f1, -72(sp)	! line 1264
	sw	t2, -76(sp)	! line 1264
	sw	s2, -80(sp)	! line 1264
	sw	t6, -84(sp)	! line 1264
	fsw	f0, -88(sp)	! line 1264
	sw	t4, -92(sp)	! line 1264
	sw	t1, -96(sp)	! line 1264
	sw	t3, -100(sp)	! line 1264
	sw	t0, -104(sp)	! line 1264
	sw	s0, -108(sp)	! line 1264
	mv	t2, t1	! line 1264
	mv	t0, zero	! line 1264
	mv	t6, t5	! line 1264
	mv	t1, s1	! line 1264
	subi	sp, sp, 112	! line 1264
	sw	ra, 0(sp)	! line 1264
	lw	tmp, 0(t6)	! line 1264
	jalr	ra, tmp, 0	! line 1264
	lw	ra, 0(sp)	! line 1264
	addi	sp, sp, 112	! line 1264
	lw	t0, -108(sp)	! line 1265
	flw	f0, 0(t0)	! line 1265
	la	tmp, l.14962
	flw	f1, 0(tmp)	! line 1267
	fless	t1, f1, f0	! line 1267
	bne	t1, zero, beq_else.20639	! line 1544
	li	t1, 0	! line 1269
	jal	%zero, beq_cont.20640	! line 1544
beq_else.20639:
	la	tmp, l.15149
	flw	f1, 0(tmp)	! line 1268
	fless	t1, f0, f1	! line 1268
beq_cont.20640:
	bne	t1, zero, beq_else.20641	! line 1544-1622
	li	t0, -1	! line 1607
	lw	t1, -104(sp)	! line 1607
	slli	t2, t1, 2	! line 1607
	lw	t3, -100(sp)	! line 1607
	add	t2, t3, t2	! line 1607
	sw	t0, 0(t2)	! line 1607
	bne	t1, zero, beq_else.20642	! line 1609-1621
	ret
beq_else.20642:
	lw	t0, -96(sp)	! line 81
	flw	f0, 0(t0)	! line 81
	lw	t1, -92(sp)	! line 81
	flw	f1, 0(t1)	! line 81
	fmul	f0, f0, f1	! line 81
	flw	f1, 4(t0)	! line 81
	flw	f2, 4(t1)	! line 81
	fmul	f1, f1, f2	! line 81
	fadd	f0, f0, f1	! line 81
	flw	f1, 8(t0)	! line 81
	flw	f2, 8(t1)	! line 81
	fmul	f1, f1, f2	! line 81
	fadd	f0, f0, f1	! line 1610
	fneg	f0, f0	! line 1610
	fispos	t0, f0	! line 1612
	bne	t0, zero, beq_else.20644	! line 1612-1620
	ret
beq_else.20644:
	fsqr	f1, f0	! line 1615
	fmul	f0, f1, f0	! line 1615
	flw	f1, -88(sp)	! line 1615
	fmul	f0, f0, f1	! line 1615
	lw	t0, -84(sp)	! line 1615
	flw	f1, 0(t0)	! line 1615
	fmul	f0, f0, f1	! line 1615
	lw	t0, -80(sp)	! line 1616
	flw	f1, 0(t0)	! line 1616
	fadd	f1, f1, f0	! line 1616
	fsw	f1, 0(t0)	! line 1616
	flw	f1, 4(t0)	! line 1617
	fadd	f1, f1, f0	! line 1617
	fsw	f1, 4(t0)	! line 1617
	flw	f1, 8(t0)	! line 1618
	fadd	f0, f1, f0	! line 1618
	fsw	f0, 8(t0)	! line 1618
	ret
beq_else.20641:
	lw	t1, -56(sp)	! line 1546
	lw	t1, 0(t1)	! line 1546
	slli	t2, t1, 2	! line 1547
	lw	t3, -44(sp)	! line 1547
	add	t2, t3, t2	! line 1547
	lw	t2, 0(t2)	! line 1547
	lw	t3, 8(t2)	! line 1548-1602
	lw	t4, 28(t2)	! line 148
	flw	f0, 0(t4)	! line 1549
	flw	f1, -88(sp)	! line 1549
	fmul	f0, f0, f1	! line 1549
	lw	t4, 4(t2)	! line 1551-1602
	li	t5, 1	! line 1409
	sw	t3, -112(sp)	! line 1551
	fsw	f0, -116(sp)	! line 1551
	sw	t1, -120(sp)	! line 1551
	sw	t2, -124(sp)	! line 1551
	bne	t4, t5, beq_else.20647	! line 1551
	lw	t4, -48(sp)	! line 1370
	lw	t5, 0(t4)	! line 1370
	la	tmp, l.14330
	flw	f2, 0(tmp)	! line 56
	lw	t6, -32(sp)	! line 49
	fsw	f2, 0(t6)	! line 49
	fsw	f2, 4(t6)	! line 50
	fsw	f2, 8(t6)	! line 1372
	subi	t5, t5, 1	! line 1373
	slli	s0, t5, 2	! line 1373
	lw	s1, -96(sp)	! line 1373
	add	s0, s1, s0	! line 1373
	flw	f2, 0(s0)	! line 1373
	fiszero	s0, f2	! line 20
	bne	s0, zero, beq_else.20649	! line 1373
	fispos	s0, f2	! line 21
	bne	s0, zero, beq_else.20651	! line 21-22
	la	tmp, l.14449
	flw	f2, 0(tmp)	! line 22
	jal	%zero, beq_cont.20652	! line 21-22
beq_else.20651:
	la	tmp, l.14373
	flw	f2, 0(tmp)	! line 21
beq_cont.20652:
	jal	%zero, beq_cont.20650	! line 1373
beq_else.20649:
	la	tmp, l.14330
	flw	f2, 0(tmp)	! line 20
beq_cont.20650:
	fneg	f2, f2	! line 1373
	slli	t5, t5, 2	! line 1373
	add	t5, t6, t5	! line 1373
	fsw	f2, 0(t5)	! line 1373
	jal	%zero, beq_cont.20648	! line 1551
beq_else.20647:
	li	t5, 2	! line 1411
	bne	t4, t5, beq_else.20653	! line 1411-1414
	lw	t4, 16(t2)	! line 1412
	flw	f2, 0(t4)	! line 1379
	fneg	f2, f2	! line 1379
	lw	t4, -32(sp)	! line 1379
	fsw	f2, 0(t4)	! line 1379
	lw	t5, 16(t2)	! line 1380
	flw	f2, 4(t5)	! line 1380
	fneg	f2, f2	! line 1380
	fsw	f2, 4(t4)	! line 1380
	lw	t5, 16(t2)	! line 1381
	flw	f2, 8(t5)	! line 1381
	fneg	f2, f2	! line 1381
	fsw	f2, 8(t4)	! line 1381
	jal	%zero, beq_cont.20654	! line 1411-1414
beq_else.20653:
	lw	t6, -64(sp)	! line 1414
	mv	t0, t2	! line 1414
	subi	sp, sp, 128	! line 1414
	sw	ra, 0(sp)	! line 1414
	lw	tmp, 0(t6)	! line 1414
	jalr	ra, tmp, 0	! line 1414
	lw	ra, 0(sp)	! line 1414
	addi	sp, sp, 128	! line 1414
beq_cont.20654:
beq_cont.20648:
	lw	t1, -52(sp)	! line 61
	flw	f0, 0(t1)	! line 61
	lw	t0, -28(sp)	! line 61
	fsw	f0, 0(t0)	! line 61
	flw	f0, 4(t1)	! line 62
	fsw	f0, 4(t0)	! line 62
	flw	f0, 8(t1)	! line 63
	fsw	f0, 8(t0)	! line 1552
	lw	t0, -124(sp)	! line 1553
	lw	t6, -24(sp)	! line 1553
	subi	sp, sp, 128	! line 1553
	sw	ra, 0(sp)	! line 1553
	lw	tmp, 0(t6)	! line 1553
	jalr	ra, tmp, 0	! line 1553
	lw	ra, 0(sp)	! line 1553
	addi	sp, sp, 128	! line 1553
	lw	t0, -120(sp)	! line 1556
	slli	t0, t0, 2	! line 1556
	lw	t1, -48(sp)	! line 1556
	lw	t1, 0(t1)	! line 1556
	add	t0, t0, t1	! line 1556
	lw	t1, -104(sp)	! line 1556
	slli	t2, t1, 2	! line 1556
	lw	t3, -100(sp)	! line 1556
	add	t2, t3, t2	! line 1556
	sw	t0, 0(t2)	! line 1556
	lw	t0, -76(sp)	! line 1557-1602
	lw	t2, 4(t0)	! line 1557-1602
	slli	t4, t1, 2	! line 1558
	add	t2, t2, t4	! line 1558
	lw	t2, 0(t2)	! line 1558
	lw	t4, -52(sp)	! line 61
	flw	f0, 0(t4)	! line 61
	fsw	f0, 0(t2)	! line 61
	flw	f0, 4(t4)	! line 62
	fsw	f0, 4(t2)	! line 62
	flw	f0, 8(t4)	! line 63
	fsw	f0, 8(t2)	! line 1558
	lw	t2, 12(t0)	! line 1561-1602
	lw	t5, -124(sp)	! line 358
	lw	t6, 28(t5)	! line 358
	flw	f0, 0(t6)	! line 1562
	la	tmp, l.15209
	flw	f1, 0(tmp)	! line 1562
	fless	t6, f0, f1	! line 1562
	bne	t6, zero, beq_else.20655	! line 1562-1571
	li	t6, 1	! line 1565
	slli	s0, t1, 2	! line 1565
	add	t2, t2, s0	! line 1565
	sw	t6, 0(t2)	! line 1565
	lw	t2, 16(t0)	! line 1566-1570
	slli	t6, t1, 2	! line 1567
	add	t6, t2, t6	! line 1567
	lw	t6, 0(t6)	! line 1567
	lw	s0, -20(sp)	! line 61
	flw	f0, 0(s0)	! line 61
	fsw	f0, 0(t6)	! line 61
	flw	f0, 4(s0)	! line 62
	fsw	f0, 4(t6)	! line 62
	flw	f0, 8(s0)	! line 63
	fsw	f0, 8(t6)	! line 1567
	slli	t6, t1, 2	! line 1568
	add	t2, t2, t6	! line 1568
	lw	t2, 0(t2)	! line 1568
	la	tmp, l.15329
	flw	f0, 0(tmp)	! line 1568
	flw	f1, -116(sp)	! line 1568
	fmul	f0, f0, f1	! line 1568
	flw	f2, 0(t2)	! line 107
	fmul	f2, f2, f0	! line 107
	fsw	f2, 0(t2)	! line 107
	flw	f2, 4(t2)	! line 108
	fmul	f2, f2, f0	! line 108
	fsw	f2, 4(t2)	! line 108
	flw	f2, 8(t2)	! line 109
	fmul	f0, f2, f0	! line 109
	fsw	f0, 8(t2)	! line 1568
	lw	t2, 28(t0)	! line 1569-1570
	slli	t6, t1, 2	! line 1570
	add	t2, t2, t6	! line 1570
	lw	t2, 0(t2)	! line 1570
	lw	t6, -32(sp)	! line 61
	flw	f0, 0(t6)	! line 61
	fsw	f0, 0(t2)	! line 61
	flw	f0, 4(t6)	! line 62
	fsw	f0, 4(t2)	! line 62
	flw	f0, 8(t6)	! line 63
	fsw	f0, 8(t2)	! line 63
	jal	%zero, beq_cont.20656	! line 1562-1571
beq_else.20655:
	slli	t6, t1, 2	! line 1563
	add	t2, t2, t6	! line 1563
	sw	zero, 0(t2)	! line 1563
beq_cont.20656:
	la	tmp, l.15343
	flw	f0, 0(tmp)	! line 1573
	lw	t2, -96(sp)	! line 81
	flw	f1, 0(t2)	! line 81
	lw	t6, -32(sp)	! line 81
	flw	f2, 0(t6)	! line 81
	fmul	f3, f1, f2	! line 81
	flw	f4, 4(t2)	! line 81
	flw	f5, 4(t6)	! line 81
	fmul	f4, f4, f5	! line 81
	fadd	f3, f3, f4	! line 81
	flw	f4, 8(t2)	! line 81
	flw	f5, 8(t6)	! line 81
	fmul	f4, f4, f5	! line 81
	fadd	f3, f3, f4	! line 1573
	fmul	f0, f0, f3	! line 1573
	fmul	f2, f2, f0	! line 91
	fadd	f1, f2, f1	! line 91
	fsw	f1, 0(t2)	! line 91
	flw	f1, 4(t2)	! line 92
	flw	f2, 4(t6)	! line 92
	fmul	f2, f2, f0	! line 92
	fadd	f1, f1, f2	! line 92
	fsw	f1, 4(t2)	! line 92
	flw	f1, 8(t2)	! line 93
	flw	f2, 8(t6)	! line 93
	fmul	f0, f2, f0	! line 93
	fadd	f0, f1, f0	! line 93
	fsw	f0, 8(t2)	! line 1575
	lw	s0, 28(t5)	! line 1577-1602
	flw	f0, 4(s0)	! line 1577
	flw	f1, -88(sp)	! line 1577
	fmul	f0, f0, f1	! line 1577
	lw	s0, -68(sp)	! line 1580
	lw	s0, 0(s0)	! line 1580
	lw	s1, -12(sp)	! line 1580
	fsw	f0, -128(sp)	! line 1580
	mv	t1, s0	! line 1580
	mv	t0, zero	! line 1580
	mv	t6, s1	! line 1580
	subi	sp, sp, 136	! line 1580
	sw	ra, 0(sp)	! line 1580
	lw	tmp, 0(t6)	! line 1580
	jalr	ra, tmp, 0	! line 1580
	lw	ra, 0(sp)	! line 1580
	addi	sp, sp, 136	! line 1580
	bne	t0, zero, beq_else.20657	! line 1580-1584
	lw	t0, -32(sp)	! line 81
	flw	f0, 0(t0)	! line 81
	lw	t1, -92(sp)	! line 81
	flw	f1, 0(t1)	! line 81
	fmul	f0, f0, f1	! line 81
	flw	f1, 4(t0)	! line 81
	flw	f2, 4(t1)	! line 81
	fmul	f1, f1, f2	! line 81
	fadd	f0, f0, f1	! line 81
	flw	f1, 8(t0)	! line 81
	flw	f2, 8(t1)	! line 81
	fmul	f1, f1, f2	! line 81
	fadd	f0, f0, f1	! line 1581
	fneg	f0, f0	! line 1581
	flw	f1, -116(sp)	! line 1581
	fmul	f0, f0, f1	! line 1581
	lw	t0, -96(sp)	! line 81
	flw	f2, 0(t0)	! line 81
	flw	f3, 0(t1)	! line 81
	fmul	f2, f2, f3	! line 81
	flw	f3, 4(t0)	! line 81
	flw	f4, 4(t1)	! line 81
	fmul	f3, f3, f4	! line 81
	fadd	f2, f2, f3	! line 81
	flw	f3, 8(t0)	! line 81
	flw	f4, 8(t1)	! line 81
	fmul	f3, f3, f4	! line 81
	fadd	f2, f2, f3	! line 1582
	fneg	f2, f2	! line 1582
	fispos	t1, f0	! line 1500
	bne	t1, zero, beq_else.20659	! line 1500-1502
	jal	%zero, beq_cont.20660	! line 1500-1502
beq_else.20659:
	lw	t1, -80(sp)	! line 91
	flw	f3, 0(t1)	! line 91
	lw	t2, -20(sp)	! line 91
	flw	f4, 0(t2)	! line 91
	fmul	f4, f4, f0	! line 91
	fadd	f3, f3, f4	! line 91
	fsw	f3, 0(t1)	! line 91
	flw	f3, 4(t1)	! line 92
	flw	f4, 4(t2)	! line 92
	fmul	f4, f4, f0	! line 92
	fadd	f3, f3, f4	! line 92
	fsw	f3, 4(t1)	! line 92
	flw	f3, 8(t1)	! line 93
	flw	f4, 8(t2)	! line 93
	fmul	f0, f4, f0	! line 93
	fadd	f0, f3, f0	! line 93
	fsw	f0, 8(t1)	! line 93
beq_cont.20660:
	fispos	t1, f2	! line 1505
	bne	t1, zero, beq_else.20661	! line 1505-1510
	jal	%zero, beq_cont.20662	! line 1505-1510
beq_else.20661:
	fsqr	f0, f2	! line 1506
	fsqr	f0, f0	! line 1506
	flw	f2, -128(sp)	! line 1506
	fmul	f0, f0, f2	! line 1506
	lw	t1, -80(sp)	! line 1507
	flw	f3, 0(t1)	! line 1507
	fadd	f3, f3, f0	! line 1507
	fsw	f3, 0(t1)	! line 1507
	flw	f3, 4(t1)	! line 1508
	fadd	f3, f3, f0	! line 1508
	fsw	f3, 4(t1)	! line 1508
	flw	f3, 8(t1)	! line 1509
	fadd	f0, f3, f0	! line 1509
	fsw	f0, 8(t1)	! line 1509
beq_cont.20662:
	jal	%zero, beq_cont.20658	! line 1580-1584
beq_else.20657:
beq_cont.20658:
	lw	t0, -52(sp)	! line 61
	flw	f0, 0(t0)	! line 61
	lw	t1, -8(sp)	! line 61
	fsw	f0, 0(t1)	! line 61
	flw	f0, 4(t0)	! line 62
	fsw	f0, 4(t1)	! line 62
	flw	f0, 8(t0)	! line 63
	fsw	f0, 8(t1)	! line 1040
	lw	t1, -40(sp)	! line 1041
	lw	t1, 0(t1)	! line 1041
	subi	t1, t1, 1	! line 1041
	lw	t6, -16(sp)	! line 1587
	subi	sp, sp, 136	! line 1587
	sw	ra, 0(sp)	! line 1587
	lw	tmp, 0(t6)	! line 1587
	jalr	ra, tmp, 0	! line 1587
	lw	ra, 0(sp)	! line 1587
	addi	sp, sp, 136	! line 1587
	lw	t0, -36(sp)	! line 1588
	lw	t0, 0(t0)	! line 1588
	subi	t0, t0, 1	! line 1588
	flw	f0, -116(sp)	! line 1588
	flw	f1, -128(sp)	! line 1588
	lw	t1, -96(sp)	! line 1588
	lw	t6, -4(sp)	! line 1588
	subi	sp, sp, 136	! line 1588
	sw	ra, 0(sp)	! line 1588
	lw	tmp, 0(t6)	! line 1588
	jalr	ra, tmp, 0	! line 1588
	lw	ra, 0(sp)	! line 1588
	addi	sp, sp, 136	! line 1588
	la	tmp, l.15394
	flw	f0, 0(tmp)	! line 1591
	flw	f1, -88(sp)	! line 1591
	fless	t0, f0, f1	! line 1591
	bne	t0, zero, beq_else.20663	! line 1591-1602
	ret
beq_else.20663:
	li	t0, 4	! line 1593
	lw	t1, -104(sp)	! line 1593-1595
	blt	t1, t0, bge_else.20665	! line 1593-1595
	jal	%zero, bge_cont.20666	! line 1593-1595
bge_else.20665:
	addi	t0, t1, 1	! line 1594
	li	t2, -1	! line 1594
	slli	t0, t0, 2	! line 1594
	lw	t3, -100(sp)	! line 1594
	add	t0, t3, t0	! line 1594
	sw	t2, 0(t0)	! line 1594
bge_cont.20666:
	li	t0, 2	! line 1597
	lw	t2, -112(sp)	! line 1597-1600
	bne	t2, t0, beq_else.20667	! line 1597-1600
	la	tmp, l.14373
	flw	f0, 0(tmp)	! line 1598
	lw	t0, -124(sp)	! line 1598
	lw	t0, 28(t0)	! line 1598
	flw	f2, 0(t0)	! line 1598
	fsub	f0, f0, f2	! line 1598
	fmul	f0, f0, f1	! line 1598
	addi	t0, t1, 1	! line 1599
	lw	t1, -108(sp)	! line 1599
	flw	f1, 0(t1)	! line 1599
	flw	f2, -72(sp)	! line 1599
	fadd	f1, f1, f2	! line 1599
	lw	t1, -96(sp)	! line 1599
	lw	t2, -76(sp)	! line 1599
	lw	t6, -60(sp)	! line 1599
	lw	tmp, 0(t6)	! line 1599
	jalr	%zero, tmp, 0	! line 1599
beq_else.20667:
	ret
bge_else.20638:
	ret
trace_diffuse_ray.2871:
	lw	t1, 56(t6)	! line 0
	lw	t2, 52(t6)	! line 0
	lw	t3, 48(t6)	! line 0
	lw	t4, 44(t6)	! line 0
	lw	t5, 40(t6)	! line 0
	lw	s0, 36(t6)	! line 0
	lw	s1, 32(t6)	! line 0
	lw	s2, 28(t6)	! line 0
	sw	t4, -4(sp)	! line 0
	lw	t4, 24(t6)	! line 0
	sw	t4, -8(sp)	! line 0
	lw	t4, 20(t6)	! line 0
	sw	t5, -12(sp)	! line 0
	lw	t5, 16(t6)	! line 0
	sw	t5, -16(sp)	! line 0
	lw	t5, 12(t6)	! line 0
	sw	t1, -20(sp)	! line 0
	lw	t1, 8(t6)	! line 0
	lw	t6, 4(t6)	! line 0
	la	tmp, l.15124
	flw	f1, 0(tmp)	! line 1352
	fsw	f1, 0(t3)	! line 1352
	sw	t6, -24(sp)	! line 1353
	lw	t6, 0(s0)	! line 1353
	fsw	f0, -28(sp)	! line 1353
	sw	s0, -32(sp)	! line 1353
	sw	t1, -36(sp)	! line 1353
	sw	s2, -40(sp)	! line 1353
	sw	t4, -44(sp)	! line 1353
	sw	t0, -48(sp)	! line 1353
	sw	s1, -52(sp)	! line 1353
	sw	t5, -56(sp)	! line 1353
	sw	t3, -60(sp)	! line 1353
	mv	t1, t6	! line 1353
	mv	t6, t2	! line 1353
	mv	t2, t0	! line 1353
	mv	t0, zero	! line 1353
	subi	sp, sp, 64	! line 1353
	sw	ra, 0(sp)	! line 1353
	lw	tmp, 0(t6)	! line 1353
	jalr	ra, tmp, 0	! line 1353
	lw	ra, 0(sp)	! line 1353
	addi	sp, sp, 64	! line 1353
	lw	t0, -60(sp)	! line 1354
	flw	f0, 0(t0)	! line 1354
	la	tmp, l.14962
	flw	f1, 0(tmp)	! line 1356
	fless	t0, f1, f0	! line 1356
	bne	t0, zero, beq_else.20670	! line 1634
	li	t0, 0	! line 1358
	jal	%zero, beq_cont.20671	! line 1634
beq_else.20670:
	la	tmp, l.15149
	flw	f1, 0(tmp)	! line 1357
	fless	t0, f0, f1	! line 1357
beq_cont.20671:
	bne	t0, zero, beq_else.20672	! line 1634-1645
	ret
beq_else.20672:
	lw	t0, -56(sp)	! line 1635
	lw	t0, 0(t0)	! line 1635
	slli	t0, t0, 2	! line 1635
	lw	t1, -52(sp)	! line 1635
	add	t0, t1, t0	! line 1635
	lw	t0, 0(t0)	! line 1635
	lw	t1, -48(sp)	! line 1636-1644
	lw	t1, 0(t1)	! line 1636-1644
	lw	t2, 4(t0)	! line 403
	li	t3, 1	! line 1409
	sw	t0, -64(sp)	! line 1636
	bne	t2, t3, beq_else.20674	! line 1636
	lw	t2, -44(sp)	! line 1370
	lw	t2, 0(t2)	! line 1370
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 56
	lw	t3, -40(sp)	! line 49
	fsw	f0, 0(t3)	! line 49
	fsw	f0, 4(t3)	! line 50
	fsw	f0, 8(t3)	! line 1372
	subi	t2, t2, 1	! line 1373
	slli	t4, t2, 2	! line 1373
	add	t1, t1, t4	! line 1373
	flw	f0, 0(t1)	! line 1373
	fiszero	t1, f0	! line 20
	bne	t1, zero, beq_else.20676	! line 1373
	fispos	t1, f0	! line 21
	bne	t1, zero, beq_else.20678	! line 21-22
	la	tmp, l.14449
	flw	f0, 0(tmp)	! line 22
	jal	%zero, beq_cont.20679	! line 21-22
beq_else.20678:
	la	tmp, l.14373
	flw	f0, 0(tmp)	! line 21
beq_cont.20679:
	jal	%zero, beq_cont.20677	! line 1373
beq_else.20676:
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 20
beq_cont.20677:
	fneg	f0, f0	! line 1373
	slli	t1, t2, 2	! line 1373
	add	t1, t3, t1	! line 1373
	fsw	f0, 0(t1)	! line 1373
	jal	%zero, beq_cont.20675	! line 1636
beq_else.20674:
	li	t1, 2	! line 1411
	bne	t2, t1, beq_else.20680	! line 1411-1414
	lw	t1, 16(t0)	! line 1412
	flw	f0, 0(t1)	! line 1379
	fneg	f0, f0	! line 1379
	lw	t1, -40(sp)	! line 1379
	fsw	f0, 0(t1)	! line 1379
	lw	t2, 16(t0)	! line 1380
	flw	f0, 4(t2)	! line 1380
	fneg	f0, f0	! line 1380
	fsw	f0, 4(t1)	! line 1380
	lw	t2, 16(t0)	! line 1381
	flw	f0, 8(t2)	! line 1381
	fneg	f0, f0	! line 1381
	fsw	f0, 8(t1)	! line 1381
	jal	%zero, beq_cont.20681	! line 1411-1414
beq_else.20680:
	lw	t6, -36(sp)	! line 1414
	subi	sp, sp, 72	! line 1414
	sw	ra, 0(sp)	! line 1414
	lw	tmp, 0(t6)	! line 1414
	jalr	ra, tmp, 0	! line 1414
	lw	ra, 0(sp)	! line 1414
	addi	sp, sp, 72	! line 1414
beq_cont.20681:
beq_cont.20675:
	lw	t0, -64(sp)	! line 1637
	lw	t1, -16(sp)	! line 1637
	lw	t6, -20(sp)	! line 1637
	subi	sp, sp, 72	! line 1637
	sw	ra, 0(sp)	! line 1637
	lw	tmp, 0(t6)	! line 1637
	jalr	ra, tmp, 0	! line 1637
	lw	ra, 0(sp)	! line 1637
	addi	sp, sp, 72	! line 1637
	lw	t0, -32(sp)	! line 1640
	lw	t1, 0(t0)	! line 1640
	lw	t6, -12(sp)	! line 1640
	mv	t0, zero	! line 1640
	subi	sp, sp, 72	! line 1640
	sw	ra, 0(sp)	! line 1640
	lw	tmp, 0(t6)	! line 1640
	jalr	ra, tmp, 0	! line 1640
	lw	ra, 0(sp)	! line 1640
	addi	sp, sp, 72	! line 1640
	bne	t0, zero, beq_else.20682	! line 1640-1644
	lw	t0, -40(sp)	! line 81
	flw	f0, 0(t0)	! line 81
	lw	t1, -8(sp)	! line 81
	flw	f1, 0(t1)	! line 81
	fmul	f0, f0, f1	! line 81
	flw	f1, 4(t0)	! line 81
	flw	f2, 4(t1)	! line 81
	fmul	f1, f1, f2	! line 81
	fadd	f0, f0, f1	! line 81
	flw	f1, 8(t0)	! line 81
	flw	f2, 8(t1)	! line 81
	fmul	f1, f1, f2	! line 81
	fadd	f0, f0, f1	! line 1641
	fneg	f0, f0	! line 1641
	fispos	t0, f0	! line 1642
	bne	t0, zero, beq_else.20683	! line 1642
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1642
	jal	%zero, beq_cont.20684	! line 1642
beq_else.20683:
beq_cont.20684:
	flw	f1, -28(sp)	! line 1643
	fmul	f0, f0, f1	! line 1643
	lw	t0, -64(sp)	! line 1643
	lw	t0, 28(t0)	! line 1643
	flw	f1, 0(t0)	! line 1643
	fmul	f0, f0, f1	! line 1643
	lw	t0, -24(sp)	! line 91
	flw	f1, 0(t0)	! line 91
	lw	t1, -4(sp)	! line 91
	flw	f2, 0(t1)	! line 91
	fmul	f2, f2, f0	! line 91
	fadd	f1, f1, f2	! line 91
	fsw	f1, 0(t0)	! line 91
	flw	f1, 4(t0)	! line 92
	flw	f2, 4(t1)	! line 92
	fmul	f2, f2, f0	! line 92
	fadd	f1, f1, f2	! line 92
	fsw	f1, 4(t0)	! line 92
	flw	f1, 8(t0)	! line 93
	flw	f2, 8(t1)	! line 93
	fmul	f0, f2, f0	! line 93
	fadd	f0, f1, f0	! line 93
	fsw	f0, 8(t0)	! line 93
	ret
beq_else.20682:
	ret
iter_trace_diffuse_rays.2874:
	lw	t4, 52(t6)	! line 0
	lw	t5, 48(t6)	! line 0
	lw	s0, 44(t6)	! line 0
	lw	s1, 40(t6)	! line 0
	lw	s2, 36(t6)	! line 0
	sw	t2, -4(sp)	! line 0
	lw	t2, 32(t6)	! line 0
	sw	t5, -8(sp)	! line 0
	lw	t5, 28(t6)	! line 0
	sw	s0, -12(sp)	! line 0
	lw	s0, 24(t6)	! line 0
	sw	s0, -16(sp)	! line 0
	lw	s0, 20(t6)	! line 0
	sw	t5, -20(sp)	! line 0
	lw	t5, 16(t6)	! line 0
	sw	s1, -24(sp)	! line 0
	lw	s1, 12(t6)	! line 0
	sw	s2, -28(sp)	! line 0
	lw	s2, 8(t6)	! line 0
	sw	t6, -32(sp)	! line 0
	lw	t6, 4(t6)	! line 0
	blt	t3, zero, bge_else.20687	! line 1650-1660
	sw	t6, -36(sp)	! line 1651
	slli	t6, t3, 2	! line 1651
	add	t6, t0, t6	! line 1651
	lw	t6, 0(t6)	! line 1651
	lw	t6, 0(t6)	! line 1651
	flw	f0, 0(t6)	! line 81
	flw	f1, 0(t1)	! line 81
	fmul	f0, f0, f1	! line 81
	flw	f1, 4(t6)	! line 81
	flw	f2, 4(t1)	! line 81
	fmul	f1, f1, f2	! line 81
	fadd	f0, f0, f1	! line 81
	flw	f1, 8(t6)	! line 81
	flw	f2, 8(t1)	! line 81
	fmul	f1, f1, f2	! line 81
	fadd	f0, f0, f1	! line 1651
	fisneg	t6, f0	! line 1654
	sw	t1, -40(sp)	! line 1654-1657
	sw	t0, -44(sp)	! line 1654-1657
	sw	t3, -48(sp)	! line 1654-1657
	bne	t6, zero, beq_else.20688	! line 1654-1657
	slli	t6, t3, 2	! line 1657
	add	t6, t0, t6	! line 1657
	lw	t6, 0(t6)	! line 1657
	la	tmp, l.15476
	flw	f1, 0(tmp)	! line 1657
	finv	f1, f1	! line 1657
	fmul	f0, f0, f1	! line 1657
	fsw	f0, -52(sp)	! line 1634
	sw	t5, -56(sp)	! line 1634
	sw	t4, -60(sp)	! line 1634
	sw	s2, -64(sp)	! line 1634
	sw	t6, -68(sp)	! line 1634
	sw	t2, -72(sp)	! line 1634
	sw	s1, -76(sp)	! line 1634
	mv	t0, t6	! line 1634
	mv	t6, s0	! line 1634
	subi	sp, sp, 80	! line 1634
	sw	ra, 0(sp)	! line 1634
	lw	tmp, 0(t6)	! line 1634
	jalr	ra, tmp, 0	! line 1634
	lw	ra, 0(sp)	! line 1634
	addi	sp, sp, 80	! line 1634
	bne	t0, zero, beq_else.20690	! line 1634-1645
	jal	%zero, beq_cont.20691	! line 1634-1645
beq_else.20690:
	lw	t0, -76(sp)	! line 1635
	lw	t0, 0(t0)	! line 1635
	slli	t0, t0, 2	! line 1635
	lw	t1, -72(sp)	! line 1635
	add	t0, t1, t0	! line 1635
	lw	t0, 0(t0)	! line 1635
	lw	t1, -68(sp)	! line 1636-1644
	lw	t1, 0(t1)	! line 1636-1644
	lw	t6, -64(sp)	! line 1636
	sw	t0, -80(sp)	! line 1636
	subi	sp, sp, 88	! line 1636
	sw	ra, 0(sp)	! line 1636
	lw	tmp, 0(t6)	! line 1636
	jalr	ra, tmp, 0	! line 1636
	lw	ra, 0(sp)	! line 1636
	addi	sp, sp, 88	! line 1636
	lw	t0, -80(sp)	! line 1637
	lw	t1, -56(sp)	! line 1637
	lw	t6, -60(sp)	! line 1637
	subi	sp, sp, 88	! line 1637
	sw	ra, 0(sp)	! line 1637
	lw	tmp, 0(t6)	! line 1637
	jalr	ra, tmp, 0	! line 1637
	lw	ra, 0(sp)	! line 1637
	addi	sp, sp, 88	! line 1637
	lw	t0, -28(sp)	! line 1640
	lw	t1, 0(t0)	! line 1640
	lw	t6, -24(sp)	! line 1640
	mv	t0, zero	! line 1640
	subi	sp, sp, 88	! line 1640
	sw	ra, 0(sp)	! line 1640
	lw	tmp, 0(t6)	! line 1640
	jalr	ra, tmp, 0	! line 1640
	lw	ra, 0(sp)	! line 1640
	addi	sp, sp, 88	! line 1640
	bne	t0, zero, beq_else.20692	! line 1640-1644
	lw	t0, -20(sp)	! line 81
	flw	f0, 0(t0)	! line 81
	lw	t1, -16(sp)	! line 81
	flw	f1, 0(t1)	! line 81
	fmul	f0, f0, f1	! line 81
	flw	f1, 4(t0)	! line 81
	flw	f2, 4(t1)	! line 81
	fmul	f1, f1, f2	! line 81
	fadd	f0, f0, f1	! line 81
	flw	f1, 8(t0)	! line 81
	flw	f2, 8(t1)	! line 81
	fmul	f1, f1, f2	! line 81
	fadd	f0, f0, f1	! line 1641
	fneg	f0, f0	! line 1641
	fispos	t0, f0	! line 1642
	bne	t0, zero, beq_else.20694	! line 1642
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1642
	jal	%zero, beq_cont.20695	! line 1642
beq_else.20694:
beq_cont.20695:
	flw	f1, -52(sp)	! line 1643
	fmul	f0, f1, f0	! line 1643
	lw	t0, -80(sp)	! line 1643
	lw	t0, 28(t0)	! line 1643
	flw	f1, 0(t0)	! line 1643
	fmul	f0, f0, f1	! line 1643
	lw	t0, -36(sp)	! line 91
	flw	f1, 0(t0)	! line 91
	lw	t1, -12(sp)	! line 91
	flw	f2, 0(t1)	! line 91
	fmul	f2, f2, f0	! line 91
	fadd	f1, f1, f2	! line 91
	fsw	f1, 0(t0)	! line 91
	flw	f1, 4(t0)	! line 92
	flw	f2, 4(t1)	! line 92
	fmul	f2, f2, f0	! line 92
	fadd	f1, f1, f2	! line 92
	fsw	f1, 4(t0)	! line 92
	flw	f1, 8(t0)	! line 93
	flw	f2, 8(t1)	! line 93
	fmul	f0, f2, f0	! line 93
	fadd	f0, f1, f0	! line 93
	fsw	f0, 8(t0)	! line 93
	jal	%zero, beq_cont.20693	! line 1640-1644
beq_else.20692:
beq_cont.20693:
beq_cont.20691:
	jal	%zero, beq_cont.20689	! line 1654-1657
beq_else.20688:
	addi	t6, t3, 1	! line 1655
	slli	t6, t6, 2	! line 1655
	add	t6, t0, t6	! line 1655
	lw	t6, 0(t6)	! line 1655
	la	tmp, l.15454
	flw	f1, 0(tmp)	! line 1655
	finv	f1, f1	! line 1655
	fmul	f0, f0, f1	! line 1655
	fsw	f0, -84(sp)	! line 1634
	sw	t5, -56(sp)	! line 1634
	sw	t4, -60(sp)	! line 1634
	sw	s2, -64(sp)	! line 1634
	sw	t6, -88(sp)	! line 1634
	sw	t2, -72(sp)	! line 1634
	sw	s1, -76(sp)	! line 1634
	mv	t0, t6	! line 1634
	mv	t6, s0	! line 1634
	subi	sp, sp, 96	! line 1634
	sw	ra, 0(sp)	! line 1634
	lw	tmp, 0(t6)	! line 1634
	jalr	ra, tmp, 0	! line 1634
	lw	ra, 0(sp)	! line 1634
	addi	sp, sp, 96	! line 1634
	bne	t0, zero, beq_else.20696	! line 1634-1645
	jal	%zero, beq_cont.20697	! line 1634-1645
beq_else.20696:
	lw	t0, -76(sp)	! line 1635
	lw	t0, 0(t0)	! line 1635
	slli	t0, t0, 2	! line 1635
	lw	t1, -72(sp)	! line 1635
	add	t0, t1, t0	! line 1635
	lw	t0, 0(t0)	! line 1635
	lw	t1, -88(sp)	! line 1636-1644
	lw	t1, 0(t1)	! line 1636-1644
	lw	t6, -64(sp)	! line 1636
	sw	t0, -92(sp)	! line 1636
	subi	sp, sp, 96	! line 1636
	sw	ra, 0(sp)	! line 1636
	lw	tmp, 0(t6)	! line 1636
	jalr	ra, tmp, 0	! line 1636
	lw	ra, 0(sp)	! line 1636
	addi	sp, sp, 96	! line 1636
	lw	t0, -92(sp)	! line 1637
	lw	t1, -56(sp)	! line 1637
	lw	t6, -60(sp)	! line 1637
	subi	sp, sp, 96	! line 1637
	sw	ra, 0(sp)	! line 1637
	lw	tmp, 0(t6)	! line 1637
	jalr	ra, tmp, 0	! line 1637
	lw	ra, 0(sp)	! line 1637
	addi	sp, sp, 96	! line 1637
	lw	t0, -28(sp)	! line 1640
	lw	t1, 0(t0)	! line 1640
	lw	t6, -24(sp)	! line 1640
	mv	t0, zero	! line 1640
	subi	sp, sp, 96	! line 1640
	sw	ra, 0(sp)	! line 1640
	lw	tmp, 0(t6)	! line 1640
	jalr	ra, tmp, 0	! line 1640
	lw	ra, 0(sp)	! line 1640
	addi	sp, sp, 96	! line 1640
	bne	t0, zero, beq_else.20698	! line 1640-1644
	lw	t0, -20(sp)	! line 81
	flw	f0, 0(t0)	! line 81
	lw	t1, -16(sp)	! line 81
	flw	f1, 0(t1)	! line 81
	fmul	f0, f0, f1	! line 81
	flw	f1, 4(t0)	! line 81
	flw	f2, 4(t1)	! line 81
	fmul	f1, f1, f2	! line 81
	fadd	f0, f0, f1	! line 81
	flw	f1, 8(t0)	! line 81
	flw	f2, 8(t1)	! line 81
	fmul	f1, f1, f2	! line 81
	fadd	f0, f0, f1	! line 1641
	fneg	f0, f0	! line 1641
	fispos	t0, f0	! line 1642
	bne	t0, zero, beq_else.20700	! line 1642
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1642
	jal	%zero, beq_cont.20701	! line 1642
beq_else.20700:
beq_cont.20701:
	flw	f1, -84(sp)	! line 1643
	fmul	f0, f1, f0	! line 1643
	lw	t0, -92(sp)	! line 1643
	lw	t0, 28(t0)	! line 1643
	flw	f1, 0(t0)	! line 1643
	fmul	f0, f0, f1	! line 1643
	lw	t0, -36(sp)	! line 91
	flw	f1, 0(t0)	! line 91
	lw	t1, -12(sp)	! line 91
	flw	f2, 0(t1)	! line 91
	fmul	f2, f2, f0	! line 91
	fadd	f1, f1, f2	! line 91
	fsw	f1, 0(t0)	! line 91
	flw	f1, 4(t0)	! line 92
	flw	f2, 4(t1)	! line 92
	fmul	f2, f2, f0	! line 92
	fadd	f1, f1, f2	! line 92
	fsw	f1, 4(t0)	! line 92
	flw	f1, 8(t0)	! line 93
	flw	f2, 8(t1)	! line 93
	fmul	f0, f2, f0	! line 93
	fadd	f0, f1, f0	! line 93
	fsw	f0, 8(t0)	! line 93
	jal	%zero, beq_cont.20699	! line 1640-1644
beq_else.20698:
beq_cont.20699:
beq_cont.20697:
beq_cont.20689:
	lw	t0, -48(sp)	! line 1659
	subi	t0, t0, 2	! line 1659
	blt	t0, zero, bge_else.20702	! line 1650-1660
	slli	t1, t0, 2	! line 1651
	lw	t2, -44(sp)	! line 1651
	add	t1, t2, t1	! line 1651
	lw	t1, 0(t1)	! line 1651
	lw	t1, 0(t1)	! line 1651
	flw	f0, 0(t1)	! line 81
	lw	t3, -40(sp)	! line 81
	flw	f1, 0(t3)	! line 81
	fmul	f0, f0, f1	! line 81
	flw	f1, 4(t1)	! line 81
	flw	f2, 4(t3)	! line 81
	fmul	f1, f1, f2	! line 81
	fadd	f0, f0, f1	! line 81
	flw	f1, 8(t1)	! line 81
	flw	f2, 8(t3)	! line 81
	fmul	f1, f1, f2	! line 81
	fadd	f0, f0, f1	! line 1651
	fisneg	t1, f0	! line 1654
	sw	t0, -96(sp)	! line 1654-1657
	bne	t1, zero, beq_else.20703	! line 1654-1657
	slli	t1, t0, 2	! line 1657
	add	t1, t2, t1	! line 1657
	lw	t1, 0(t1)	! line 1657
	la	tmp, l.15476
	flw	f1, 0(tmp)	! line 1657
	finv	f1, f1	! line 1657
	fmul	f0, f0, f1	! line 1657
	lw	t6, -8(sp)	! line 1657
	mv	t0, t1	! line 1657
	subi	sp, sp, 104	! line 1657
	sw	ra, 0(sp)	! line 1657
	lw	tmp, 0(t6)	! line 1657
	jalr	ra, tmp, 0	! line 1657
	lw	ra, 0(sp)	! line 1657
	addi	sp, sp, 104	! line 1657
	jal	%zero, beq_cont.20704	! line 1654-1657
beq_else.20703:
	addi	t1, t0, 1	! line 1655
	slli	t1, t1, 2	! line 1655
	add	t1, t2, t1	! line 1655
	lw	t1, 0(t1)	! line 1655
	la	tmp, l.15454
	flw	f1, 0(tmp)	! line 1655
	finv	f1, f1	! line 1655
	fmul	f0, f0, f1	! line 1655
	lw	t6, -8(sp)	! line 1655
	mv	t0, t1	! line 1655
	subi	sp, sp, 104	! line 1655
	sw	ra, 0(sp)	! line 1655
	lw	tmp, 0(t6)	! line 1655
	jalr	ra, tmp, 0	! line 1655
	lw	ra, 0(sp)	! line 1655
	addi	sp, sp, 104	! line 1655
beq_cont.20704:
	lw	t0, -96(sp)	! line 1659
	subi	t3, t0, 2	! line 1659
	lw	t0, -44(sp)	! line 1659
	lw	t1, -40(sp)	! line 1659
	lw	t2, -4(sp)	! line 1659
	lw	t6, -32(sp)	! line 1659
	lw	tmp, 0(t6)	! line 1659
	jalr	%zero, tmp, 0	! line 1659
bge_else.20702:
	ret
bge_else.20687:
	ret
trace_diffuse_ray_80percent.2883:
	lw	t3, 20(t6)	! line 0
	lw	t4, 16(t6)	! line 0
	lw	t5, 12(t6)	! line 0
	lw	s0, 8(t6)	! line 0
	lw	t6, 4(t6)	! line 0
	sw	t1, -4(sp)	! line 1674-1676
	sw	s0, -8(sp)	! line 1674-1676
	sw	t4, -12(sp)	! line 1674-1676
	sw	t5, -16(sp)	! line 1674-1676
	sw	t3, -20(sp)	! line 1674-1676
	sw	t2, -24(sp)	! line 1674-1676
	sw	t6, -28(sp)	! line 1674-1676
	sw	t0, -32(sp)	! line 1674-1676
	bne	t0, zero, beq_else.20707	! line 1674-1676
	jal	%zero, beq_cont.20708	! line 1674-1676
beq_else.20707:
	lw	s1, 0(t6)	! line 1675
	flw	f0, 0(t2)	! line 61
	fsw	f0, 0(t3)	! line 61
	flw	f0, 4(t2)	! line 62
	fsw	f0, 4(t3)	! line 62
	flw	f0, 8(t2)	! line 63
	fsw	f0, 8(t3)	! line 1040
	lw	s2, 0(t5)	! line 1041
	subi	s2, s2, 1	! line 1041
	sw	s1, -36(sp)	! line 1665
	mv	t1, s2	! line 1665
	mv	t0, t2	! line 1665
	mv	t6, t4	! line 1665
	subi	sp, sp, 40	! line 1665
	sw	ra, 0(sp)	! line 1665
	lw	tmp, 0(t6)	! line 1665
	jalr	ra, tmp, 0	! line 1665
	lw	ra, 0(sp)	! line 1665
	addi	sp, sp, 40	! line 1665
	li	t3, 118	! line 1668
	lw	t0, -36(sp)	! line 1668
	lw	t1, -4(sp)	! line 1668
	lw	t2, -24(sp)	! line 1668
	lw	t6, -8(sp)	! line 1668
	subi	sp, sp, 40	! line 1668
	sw	ra, 0(sp)	! line 1668
	lw	tmp, 0(t6)	! line 1668
	jalr	ra, tmp, 0	! line 1668
	lw	ra, 0(sp)	! line 1668
	addi	sp, sp, 40	! line 1668
beq_cont.20708:
	li	t0, 1	! line 1678
	lw	t1, -32(sp)	! line 1678-1680
	bne	t1, t0, beq_else.20709	! line 1678-1680
	jal	%zero, beq_cont.20710	! line 1678-1680
beq_else.20709:
	lw	t0, -28(sp)	! line 1679
	lw	t2, 4(t0)	! line 1679
	lw	t3, -24(sp)	! line 61
	flw	f0, 0(t3)	! line 61
	lw	t4, -20(sp)	! line 61
	fsw	f0, 0(t4)	! line 61
	flw	f0, 4(t3)	! line 62
	fsw	f0, 4(t4)	! line 62
	flw	f0, 8(t3)	! line 63
	fsw	f0, 8(t4)	! line 1040
	lw	t5, -16(sp)	! line 1041
	lw	t6, 0(t5)	! line 1041
	subi	t6, t6, 1	! line 1041
	lw	s0, -12(sp)	! line 1665
	sw	t2, -40(sp)	! line 1665
	mv	t1, t6	! line 1665
	mv	t0, t3	! line 1665
	mv	t6, s0	! line 1665
	subi	sp, sp, 48	! line 1665
	sw	ra, 0(sp)	! line 1665
	lw	tmp, 0(t6)	! line 1665
	jalr	ra, tmp, 0	! line 1665
	lw	ra, 0(sp)	! line 1665
	addi	sp, sp, 48	! line 1665
	li	t3, 118	! line 1668
	lw	t0, -40(sp)	! line 1668
	lw	t1, -4(sp)	! line 1668
	lw	t2, -24(sp)	! line 1668
	lw	t6, -8(sp)	! line 1668
	subi	sp, sp, 48	! line 1668
	sw	ra, 0(sp)	! line 1668
	lw	tmp, 0(t6)	! line 1668
	jalr	ra, tmp, 0	! line 1668
	lw	ra, 0(sp)	! line 1668
	addi	sp, sp, 48	! line 1668
beq_cont.20710:
	li	t0, 2	! line 1682
	lw	t1, -32(sp)	! line 1682-1684
	bne	t1, t0, beq_else.20711	! line 1682-1684
	jal	%zero, beq_cont.20712	! line 1682-1684
beq_else.20711:
	lw	t0, -28(sp)	! line 1683
	lw	t2, 8(t0)	! line 1683
	lw	t3, -24(sp)	! line 61
	flw	f0, 0(t3)	! line 61
	lw	t4, -20(sp)	! line 61
	fsw	f0, 0(t4)	! line 61
	flw	f0, 4(t3)	! line 62
	fsw	f0, 4(t4)	! line 62
	flw	f0, 8(t3)	! line 63
	fsw	f0, 8(t4)	! line 1040
	lw	t5, -16(sp)	! line 1041
	lw	t6, 0(t5)	! line 1041
	subi	t6, t6, 1	! line 1041
	lw	s0, -12(sp)	! line 1665
	sw	t2, -44(sp)	! line 1665
	mv	t1, t6	! line 1665
	mv	t0, t3	! line 1665
	mv	t6, s0	! line 1665
	subi	sp, sp, 48	! line 1665
	sw	ra, 0(sp)	! line 1665
	lw	tmp, 0(t6)	! line 1665
	jalr	ra, tmp, 0	! line 1665
	lw	ra, 0(sp)	! line 1665
	addi	sp, sp, 48	! line 1665
	li	t3, 118	! line 1668
	lw	t0, -44(sp)	! line 1668
	lw	t1, -4(sp)	! line 1668
	lw	t2, -24(sp)	! line 1668
	lw	t6, -8(sp)	! line 1668
	subi	sp, sp, 48	! line 1668
	sw	ra, 0(sp)	! line 1668
	lw	tmp, 0(t6)	! line 1668
	jalr	ra, tmp, 0	! line 1668
	lw	ra, 0(sp)	! line 1668
	addi	sp, sp, 48	! line 1668
beq_cont.20712:
	li	t0, 3	! line 1686
	lw	t1, -32(sp)	! line 1686-1688
	bne	t1, t0, beq_else.20713	! line 1686-1688
	jal	%zero, beq_cont.20714	! line 1686-1688
beq_else.20713:
	lw	t0, -28(sp)	! line 1687
	lw	t2, 12(t0)	! line 1687
	lw	t3, -24(sp)	! line 61
	flw	f0, 0(t3)	! line 61
	lw	t4, -20(sp)	! line 61
	fsw	f0, 0(t4)	! line 61
	flw	f0, 4(t3)	! line 62
	fsw	f0, 4(t4)	! line 62
	flw	f0, 8(t3)	! line 63
	fsw	f0, 8(t4)	! line 1040
	lw	t5, -16(sp)	! line 1041
	lw	t6, 0(t5)	! line 1041
	subi	t6, t6, 1	! line 1041
	lw	s0, -12(sp)	! line 1665
	sw	t2, -48(sp)	! line 1665
	mv	t1, t6	! line 1665
	mv	t0, t3	! line 1665
	mv	t6, s0	! line 1665
	subi	sp, sp, 56	! line 1665
	sw	ra, 0(sp)	! line 1665
	lw	tmp, 0(t6)	! line 1665
	jalr	ra, tmp, 0	! line 1665
	lw	ra, 0(sp)	! line 1665
	addi	sp, sp, 56	! line 1665
	li	t3, 118	! line 1668
	lw	t0, -48(sp)	! line 1668
	lw	t1, -4(sp)	! line 1668
	lw	t2, -24(sp)	! line 1668
	lw	t6, -8(sp)	! line 1668
	subi	sp, sp, 56	! line 1668
	sw	ra, 0(sp)	! line 1668
	lw	tmp, 0(t6)	! line 1668
	jalr	ra, tmp, 0	! line 1668
	lw	ra, 0(sp)	! line 1668
	addi	sp, sp, 56	! line 1668
beq_cont.20714:
	li	t0, 4	! line 1690
	lw	t1, -32(sp)	! line 1690-1692
	bne	t1, t0, beq_else.20715	! line 1690-1692
	ret
beq_else.20715:
	lw	t0, -28(sp)	! line 1691
	lw	t0, 16(t0)	! line 1691
	lw	t1, -24(sp)	! line 61
	flw	f0, 0(t1)	! line 61
	lw	t2, -20(sp)	! line 61
	fsw	f0, 0(t2)	! line 61
	flw	f0, 4(t1)	! line 62
	fsw	f0, 4(t2)	! line 62
	flw	f0, 8(t1)	! line 63
	fsw	f0, 8(t2)	! line 1040
	lw	t2, -16(sp)	! line 1041
	lw	t2, 0(t2)	! line 1041
	subi	t2, t2, 1	! line 1041
	lw	t6, -12(sp)	! line 1665
	sw	t0, -52(sp)	! line 1665
	mv	t0, t1	! line 1665
	mv	t1, t2	! line 1665
	subi	sp, sp, 56	! line 1665
	sw	ra, 0(sp)	! line 1665
	lw	tmp, 0(t6)	! line 1665
	jalr	ra, tmp, 0	! line 1665
	lw	ra, 0(sp)	! line 1665
	addi	sp, sp, 56	! line 1665
	li	t3, 118	! line 1668
	lw	t0, -52(sp)	! line 1668
	lw	t1, -4(sp)	! line 1668
	lw	t2, -24(sp)	! line 1668
	lw	t6, -8(sp)	! line 1668
	lw	tmp, 0(t6)	! line 1668
	jalr	%zero, tmp, 0	! line 1668
calc_diffuse_using_1point.2887:
	lw	t2, 32(t6)	! line 0
	lw	t3, 28(t6)	! line 0
	lw	t4, 24(t6)	! line 0
	lw	t5, 20(t6)	! line 0
	lw	s0, 16(t6)	! line 0
	lw	s1, 12(t6)	! line 0
	lw	s2, 8(t6)	! line 0
	lw	t6, 4(t6)	! line 0
	sw	t5, -4(sp)	! line 1699-1709
	lw	t5, 20(t0)	! line 1699-1709
	sw	s1, -8(sp)	! line 372
	lw	s1, 28(t0)	! line 372
	sw	t2, -12(sp)	! line 395
	lw	t2, 4(t0)	! line 395
	sw	t4, -16(sp)	! line 343
	lw	t4, 16(t0)	! line 343
	sw	t4, -20(sp)	! line 1704
	slli	t4, t1, 2	! line 1704
	add	t4, t5, t4	! line 1704
	lw	t4, 0(t4)	! line 1704
	flw	f0, 0(t4)	! line 61
	fsw	f0, 0(t6)	! line 61
	flw	f0, 4(t4)	! line 62
	fsw	f0, 4(t6)	! line 62
	flw	f0, 8(t4)	! line 63
	fsw	f0, 8(t6)	! line 1704
	lw	t0, 24(t0)	! line 1705-1709
	lw	t0, 0(t0)	! line 1706
	slli	t4, t1, 2	! line 1707
	add	t4, s1, t4	! line 1707
	lw	t4, 0(t4)	! line 1707
	slli	t5, t1, 2	! line 1708
	add	t2, t2, t5	! line 1708
	lw	t2, 0(t2)	! line 1708
	sw	t6, -24(sp)	! line 1674-1676
	sw	t1, -28(sp)	! line 1674-1676
	sw	t4, -32(sp)	! line 1674-1676
	sw	s0, -36(sp)	! line 1674-1676
	sw	t3, -40(sp)	! line 1674-1676
	sw	t2, -44(sp)	! line 1674-1676
	sw	s2, -48(sp)	! line 1674-1676
	sw	t0, -52(sp)	! line 1674-1676
	bne	t0, zero, beq_else.20717	! line 1674-1676
	jal	%zero, beq_cont.20718	! line 1674-1676
beq_else.20717:
	lw	t5, 0(s2)	! line 1675
	flw	f0, 0(t2)	! line 61
	fsw	f0, 0(t3)	! line 61
	flw	f0, 4(t2)	! line 62
	fsw	f0, 4(t3)	! line 62
	flw	f0, 8(t2)	! line 63
	fsw	f0, 8(t3)	! line 1040
	lw	s1, 0(s0)	! line 1041
	subi	s1, s1, 1	! line 1041
	lw	t6, -16(sp)	! line 1665
	sw	t5, -56(sp)	! line 1665
	mv	t1, s1	! line 1665
	mv	t0, t2	! line 1665
	subi	sp, sp, 64	! line 1665
	sw	ra, 0(sp)	! line 1665
	lw	tmp, 0(t6)	! line 1665
	jalr	ra, tmp, 0	! line 1665
	lw	ra, 0(sp)	! line 1665
	addi	sp, sp, 64	! line 1665
	lw	t0, -56(sp)	! line 1651
	lw	t1, 472(t0)	! line 1651
	lw	t1, 0(t1)	! line 1651
	flw	f0, 0(t1)	! line 81
	lw	t2, -32(sp)	! line 81
	flw	f1, 0(t2)	! line 81
	fmul	f0, f0, f1	! line 81
	flw	f1, 4(t1)	! line 81
	flw	f2, 4(t2)	! line 81
	fmul	f1, f1, f2	! line 81
	fadd	f0, f0, f1	! line 81
	flw	f1, 8(t1)	! line 81
	flw	f2, 8(t2)	! line 81
	fmul	f1, f1, f2	! line 81
	fadd	f0, f0, f1	! line 1651
	fisneg	t1, f0	! line 1654
	bne	t1, zero, beq_else.20719	! line 1654-1657
	lw	t1, 472(t0)	! line 1657
	la	tmp, l.15476
	flw	f1, 0(tmp)	! line 1657
	finv	f1, f1	! line 1657
	fmul	f0, f0, f1	! line 1657
	lw	t6, -12(sp)	! line 1657
	mv	t0, t1	! line 1657
	subi	sp, sp, 64	! line 1657
	sw	ra, 0(sp)	! line 1657
	lw	tmp, 0(t6)	! line 1657
	jalr	ra, tmp, 0	! line 1657
	lw	ra, 0(sp)	! line 1657
	addi	sp, sp, 64	! line 1657
	jal	%zero, beq_cont.20720	! line 1654-1657
beq_else.20719:
	lw	t1, 476(t0)	! line 1655
	la	tmp, l.15454
	flw	f1, 0(tmp)	! line 1655
	finv	f1, f1	! line 1655
	fmul	f0, f0, f1	! line 1655
	lw	t6, -12(sp)	! line 1655
	mv	t0, t1	! line 1655
	subi	sp, sp, 64	! line 1655
	sw	ra, 0(sp)	! line 1655
	lw	tmp, 0(t6)	! line 1655
	jalr	ra, tmp, 0	! line 1655
	lw	ra, 0(sp)	! line 1655
	addi	sp, sp, 64	! line 1655
beq_cont.20720:
	li	t3, 116	! line 1659
	lw	t0, -56(sp)	! line 1659
	lw	t1, -32(sp)	! line 1659
	lw	t2, -44(sp)	! line 1659
	lw	t6, -8(sp)	! line 1659
	subi	sp, sp, 64	! line 1659
	sw	ra, 0(sp)	! line 1659
	lw	tmp, 0(t6)	! line 1659
	jalr	ra, tmp, 0	! line 1659
	lw	ra, 0(sp)	! line 1659
	addi	sp, sp, 64	! line 1659
beq_cont.20718:
	li	t0, 1	! line 1678
	lw	t1, -52(sp)	! line 1678-1680
	bne	t1, t0, beq_else.20721	! line 1678-1680
	jal	%zero, beq_cont.20722	! line 1678-1680
beq_else.20721:
	lw	t0, -48(sp)	! line 1679
	lw	t2, 4(t0)	! line 1679
	lw	t3, -44(sp)	! line 61
	flw	f0, 0(t3)	! line 61
	lw	t4, -40(sp)	! line 61
	fsw	f0, 0(t4)	! line 61
	flw	f0, 4(t3)	! line 62
	fsw	f0, 4(t4)	! line 62
	flw	f0, 8(t3)	! line 63
	fsw	f0, 8(t4)	! line 1040
	lw	t5, -36(sp)	! line 1041
	lw	t6, 0(t5)	! line 1041
	subi	t6, t6, 1	! line 1041
	lw	s0, -16(sp)	! line 1665
	sw	t2, -60(sp)	! line 1665
	mv	t1, t6	! line 1665
	mv	t0, t3	! line 1665
	mv	t6, s0	! line 1665
	subi	sp, sp, 64	! line 1665
	sw	ra, 0(sp)	! line 1665
	lw	tmp, 0(t6)	! line 1665
	jalr	ra, tmp, 0	! line 1665
	lw	ra, 0(sp)	! line 1665
	addi	sp, sp, 64	! line 1665
	lw	t0, -60(sp)	! line 1651
	lw	t1, 472(t0)	! line 1651
	lw	t1, 0(t1)	! line 1651
	flw	f0, 0(t1)	! line 81
	lw	t2, -32(sp)	! line 81
	flw	f1, 0(t2)	! line 81
	fmul	f0, f0, f1	! line 81
	flw	f1, 4(t1)	! line 81
	flw	f2, 4(t2)	! line 81
	fmul	f1, f1, f2	! line 81
	fadd	f0, f0, f1	! line 81
	flw	f1, 8(t1)	! line 81
	flw	f2, 8(t2)	! line 81
	fmul	f1, f1, f2	! line 81
	fadd	f0, f0, f1	! line 1651
	fisneg	t1, f0	! line 1654
	bne	t1, zero, beq_else.20723	! line 1654-1657
	lw	t1, 472(t0)	! line 1657
	la	tmp, l.15476
	flw	f1, 0(tmp)	! line 1657
	finv	f1, f1	! line 1657
	fmul	f0, f0, f1	! line 1657
	lw	t6, -12(sp)	! line 1657
	mv	t0, t1	! line 1657
	subi	sp, sp, 64	! line 1657
	sw	ra, 0(sp)	! line 1657
	lw	tmp, 0(t6)	! line 1657
	jalr	ra, tmp, 0	! line 1657
	lw	ra, 0(sp)	! line 1657
	addi	sp, sp, 64	! line 1657
	jal	%zero, beq_cont.20724	! line 1654-1657
beq_else.20723:
	lw	t1, 476(t0)	! line 1655
	la	tmp, l.15454
	flw	f1, 0(tmp)	! line 1655
	finv	f1, f1	! line 1655
	fmul	f0, f0, f1	! line 1655
	lw	t6, -12(sp)	! line 1655
	mv	t0, t1	! line 1655
	subi	sp, sp, 64	! line 1655
	sw	ra, 0(sp)	! line 1655
	lw	tmp, 0(t6)	! line 1655
	jalr	ra, tmp, 0	! line 1655
	lw	ra, 0(sp)	! line 1655
	addi	sp, sp, 64	! line 1655
beq_cont.20724:
	li	t3, 116	! line 1659
	lw	t0, -60(sp)	! line 1659
	lw	t1, -32(sp)	! line 1659
	lw	t2, -44(sp)	! line 1659
	lw	t6, -8(sp)	! line 1659
	subi	sp, sp, 64	! line 1659
	sw	ra, 0(sp)	! line 1659
	lw	tmp, 0(t6)	! line 1659
	jalr	ra, tmp, 0	! line 1659
	lw	ra, 0(sp)	! line 1659
	addi	sp, sp, 64	! line 1659
beq_cont.20722:
	li	t0, 2	! line 1682
	lw	t1, -52(sp)	! line 1682-1684
	bne	t1, t0, beq_else.20725	! line 1682-1684
	jal	%zero, beq_cont.20726	! line 1682-1684
beq_else.20725:
	lw	t0, -48(sp)	! line 1683
	lw	t2, 8(t0)	! line 1683
	lw	t3, -44(sp)	! line 61
	flw	f0, 0(t3)	! line 61
	lw	t4, -40(sp)	! line 61
	fsw	f0, 0(t4)	! line 61
	flw	f0, 4(t3)	! line 62
	fsw	f0, 4(t4)	! line 62
	flw	f0, 8(t3)	! line 63
	fsw	f0, 8(t4)	! line 1040
	lw	t5, -36(sp)	! line 1041
	lw	t6, 0(t5)	! line 1041
	subi	t6, t6, 1	! line 1041
	lw	s0, -16(sp)	! line 1665
	sw	t2, -64(sp)	! line 1665
	mv	t1, t6	! line 1665
	mv	t0, t3	! line 1665
	mv	t6, s0	! line 1665
	subi	sp, sp, 72	! line 1665
	sw	ra, 0(sp)	! line 1665
	lw	tmp, 0(t6)	! line 1665
	jalr	ra, tmp, 0	! line 1665
	lw	ra, 0(sp)	! line 1665
	addi	sp, sp, 72	! line 1665
	lw	t0, -64(sp)	! line 1651
	lw	t1, 472(t0)	! line 1651
	lw	t1, 0(t1)	! line 1651
	flw	f0, 0(t1)	! line 81
	lw	t2, -32(sp)	! line 81
	flw	f1, 0(t2)	! line 81
	fmul	f0, f0, f1	! line 81
	flw	f1, 4(t1)	! line 81
	flw	f2, 4(t2)	! line 81
	fmul	f1, f1, f2	! line 81
	fadd	f0, f0, f1	! line 81
	flw	f1, 8(t1)	! line 81
	flw	f2, 8(t2)	! line 81
	fmul	f1, f1, f2	! line 81
	fadd	f0, f0, f1	! line 1651
	fisneg	t1, f0	! line 1654
	bne	t1, zero, beq_else.20727	! line 1654-1657
	lw	t1, 472(t0)	! line 1657
	la	tmp, l.15476
	flw	f1, 0(tmp)	! line 1657
	finv	f1, f1	! line 1657
	fmul	f0, f0, f1	! line 1657
	lw	t6, -12(sp)	! line 1657
	mv	t0, t1	! line 1657
	subi	sp, sp, 72	! line 1657
	sw	ra, 0(sp)	! line 1657
	lw	tmp, 0(t6)	! line 1657
	jalr	ra, tmp, 0	! line 1657
	lw	ra, 0(sp)	! line 1657
	addi	sp, sp, 72	! line 1657
	jal	%zero, beq_cont.20728	! line 1654-1657
beq_else.20727:
	lw	t1, 476(t0)	! line 1655
	la	tmp, l.15454
	flw	f1, 0(tmp)	! line 1655
	finv	f1, f1	! line 1655
	fmul	f0, f0, f1	! line 1655
	lw	t6, -12(sp)	! line 1655
	mv	t0, t1	! line 1655
	subi	sp, sp, 72	! line 1655
	sw	ra, 0(sp)	! line 1655
	lw	tmp, 0(t6)	! line 1655
	jalr	ra, tmp, 0	! line 1655
	lw	ra, 0(sp)	! line 1655
	addi	sp, sp, 72	! line 1655
beq_cont.20728:
	li	t3, 116	! line 1659
	lw	t0, -64(sp)	! line 1659
	lw	t1, -32(sp)	! line 1659
	lw	t2, -44(sp)	! line 1659
	lw	t6, -8(sp)	! line 1659
	subi	sp, sp, 72	! line 1659
	sw	ra, 0(sp)	! line 1659
	lw	tmp, 0(t6)	! line 1659
	jalr	ra, tmp, 0	! line 1659
	lw	ra, 0(sp)	! line 1659
	addi	sp, sp, 72	! line 1659
beq_cont.20726:
	li	t0, 3	! line 1686
	lw	t1, -52(sp)	! line 1686-1688
	bne	t1, t0, beq_else.20729	! line 1686-1688
	jal	%zero, beq_cont.20730	! line 1686-1688
beq_else.20729:
	lw	t0, -48(sp)	! line 1687
	lw	t2, 12(t0)	! line 1687
	lw	t3, -44(sp)	! line 61
	flw	f0, 0(t3)	! line 61
	lw	t4, -40(sp)	! line 61
	fsw	f0, 0(t4)	! line 61
	flw	f0, 4(t3)	! line 62
	fsw	f0, 4(t4)	! line 62
	flw	f0, 8(t3)	! line 63
	fsw	f0, 8(t4)	! line 1040
	lw	t5, -36(sp)	! line 1041
	lw	t6, 0(t5)	! line 1041
	subi	t6, t6, 1	! line 1041
	lw	s0, -16(sp)	! line 1665
	sw	t2, -68(sp)	! line 1665
	mv	t1, t6	! line 1665
	mv	t0, t3	! line 1665
	mv	t6, s0	! line 1665
	subi	sp, sp, 72	! line 1665
	sw	ra, 0(sp)	! line 1665
	lw	tmp, 0(t6)	! line 1665
	jalr	ra, tmp, 0	! line 1665
	lw	ra, 0(sp)	! line 1665
	addi	sp, sp, 72	! line 1665
	lw	t0, -68(sp)	! line 1651
	lw	t1, 472(t0)	! line 1651
	lw	t1, 0(t1)	! line 1651
	flw	f0, 0(t1)	! line 81
	lw	t2, -32(sp)	! line 81
	flw	f1, 0(t2)	! line 81
	fmul	f0, f0, f1	! line 81
	flw	f1, 4(t1)	! line 81
	flw	f2, 4(t2)	! line 81
	fmul	f1, f1, f2	! line 81
	fadd	f0, f0, f1	! line 81
	flw	f1, 8(t1)	! line 81
	flw	f2, 8(t2)	! line 81
	fmul	f1, f1, f2	! line 81
	fadd	f0, f0, f1	! line 1651
	fisneg	t1, f0	! line 1654
	bne	t1, zero, beq_else.20731	! line 1654-1657
	lw	t1, 472(t0)	! line 1657
	la	tmp, l.15476
	flw	f1, 0(tmp)	! line 1657
	finv	f1, f1	! line 1657
	fmul	f0, f0, f1	! line 1657
	lw	t6, -12(sp)	! line 1657
	mv	t0, t1	! line 1657
	subi	sp, sp, 72	! line 1657
	sw	ra, 0(sp)	! line 1657
	lw	tmp, 0(t6)	! line 1657
	jalr	ra, tmp, 0	! line 1657
	lw	ra, 0(sp)	! line 1657
	addi	sp, sp, 72	! line 1657
	jal	%zero, beq_cont.20732	! line 1654-1657
beq_else.20731:
	lw	t1, 476(t0)	! line 1655
	la	tmp, l.15454
	flw	f1, 0(tmp)	! line 1655
	finv	f1, f1	! line 1655
	fmul	f0, f0, f1	! line 1655
	lw	t6, -12(sp)	! line 1655
	mv	t0, t1	! line 1655
	subi	sp, sp, 72	! line 1655
	sw	ra, 0(sp)	! line 1655
	lw	tmp, 0(t6)	! line 1655
	jalr	ra, tmp, 0	! line 1655
	lw	ra, 0(sp)	! line 1655
	addi	sp, sp, 72	! line 1655
beq_cont.20732:
	li	t3, 116	! line 1659
	lw	t0, -68(sp)	! line 1659
	lw	t1, -32(sp)	! line 1659
	lw	t2, -44(sp)	! line 1659
	lw	t6, -8(sp)	! line 1659
	subi	sp, sp, 72	! line 1659
	sw	ra, 0(sp)	! line 1659
	lw	tmp, 0(t6)	! line 1659
	jalr	ra, tmp, 0	! line 1659
	lw	ra, 0(sp)	! line 1659
	addi	sp, sp, 72	! line 1659
beq_cont.20730:
	li	t0, 4	! line 1690
	lw	t1, -52(sp)	! line 1705-1708
	bne	t1, t0, beq_else.20733	! line 1705-1708
	jal	%zero, beq_cont.20734	! line 1705-1708
beq_else.20733:
	lw	t0, -48(sp)	! line 1691
	lw	t0, 16(t0)	! line 1691
	lw	t1, -44(sp)	! line 61
	flw	f0, 0(t1)	! line 61
	lw	t2, -40(sp)	! line 61
	fsw	f0, 0(t2)	! line 61
	flw	f0, 4(t1)	! line 62
	fsw	f0, 4(t2)	! line 62
	flw	f0, 8(t1)	! line 63
	fsw	f0, 8(t2)	! line 1040
	lw	t2, -36(sp)	! line 1041
	lw	t2, 0(t2)	! line 1041
	subi	t2, t2, 1	! line 1041
	lw	t6, -16(sp)	! line 1665
	sw	t0, -72(sp)	! line 1665
	mv	t0, t1	! line 1665
	mv	t1, t2	! line 1665
	subi	sp, sp, 80	! line 1665
	sw	ra, 0(sp)	! line 1665
	lw	tmp, 0(t6)	! line 1665
	jalr	ra, tmp, 0	! line 1665
	lw	ra, 0(sp)	! line 1665
	addi	sp, sp, 80	! line 1665
	lw	t0, -72(sp)	! line 1651
	lw	t1, 472(t0)	! line 1651
	lw	t1, 0(t1)	! line 1651
	flw	f0, 0(t1)	! line 81
	lw	t2, -32(sp)	! line 81
	flw	f1, 0(t2)	! line 81
	fmul	f0, f0, f1	! line 81
	flw	f1, 4(t1)	! line 81
	flw	f2, 4(t2)	! line 81
	fmul	f1, f1, f2	! line 81
	fadd	f0, f0, f1	! line 81
	flw	f1, 8(t1)	! line 81
	flw	f2, 8(t2)	! line 81
	fmul	f1, f1, f2	! line 81
	fadd	f0, f0, f1	! line 1651
	fisneg	t1, f0	! line 1654
	bne	t1, zero, beq_else.20735	! line 1654-1657
	lw	t1, 472(t0)	! line 1657
	la	tmp, l.15476
	flw	f1, 0(tmp)	! line 1657
	finv	f1, f1	! line 1657
	fmul	f0, f0, f1	! line 1657
	lw	t6, -12(sp)	! line 1657
	mv	t0, t1	! line 1657
	subi	sp, sp, 80	! line 1657
	sw	ra, 0(sp)	! line 1657
	lw	tmp, 0(t6)	! line 1657
	jalr	ra, tmp, 0	! line 1657
	lw	ra, 0(sp)	! line 1657
	addi	sp, sp, 80	! line 1657
	jal	%zero, beq_cont.20736	! line 1654-1657
beq_else.20735:
	lw	t1, 476(t0)	! line 1655
	la	tmp, l.15454
	flw	f1, 0(tmp)	! line 1655
	finv	f1, f1	! line 1655
	fmul	f0, f0, f1	! line 1655
	lw	t6, -12(sp)	! line 1655
	mv	t0, t1	! line 1655
	subi	sp, sp, 80	! line 1655
	sw	ra, 0(sp)	! line 1655
	lw	tmp, 0(t6)	! line 1655
	jalr	ra, tmp, 0	! line 1655
	lw	ra, 0(sp)	! line 1655
	addi	sp, sp, 80	! line 1655
beq_cont.20736:
	li	t3, 116	! line 1659
	lw	t0, -72(sp)	! line 1659
	lw	t1, -32(sp)	! line 1659
	lw	t2, -44(sp)	! line 1659
	lw	t6, -8(sp)	! line 1659
	subi	sp, sp, 80	! line 1659
	sw	ra, 0(sp)	! line 1659
	lw	tmp, 0(t6)	! line 1659
	jalr	ra, tmp, 0	! line 1659
	lw	ra, 0(sp)	! line 1659
	addi	sp, sp, 80	! line 1659
beq_cont.20734:
	lw	t0, -28(sp)	! line 1709
	slli	t0, t0, 2	! line 1709
	lw	t1, -20(sp)	! line 1709
	add	t0, t1, t0	! line 1709
	lw	t0, 0(t0)	! line 1709
	lw	t1, -4(sp)	! line 114
	flw	f0, 0(t1)	! line 114
	flw	f1, 0(t0)	! line 114
	lw	t2, -24(sp)	! line 114
	flw	f2, 0(t2)	! line 114
	fmul	f1, f1, f2	! line 114
	fadd	f0, f0, f1	! line 114
	fsw	f0, 0(t1)	! line 114
	flw	f0, 4(t1)	! line 115
	flw	f1, 4(t0)	! line 115
	flw	f2, 4(t2)	! line 115
	fmul	f1, f1, f2	! line 115
	fadd	f0, f0, f1	! line 115
	fsw	f0, 4(t1)	! line 115
	flw	f0, 8(t1)	! line 116
	flw	f1, 8(t0)	! line 116
	flw	f2, 8(t2)	! line 116
	fmul	f1, f1, f2	! line 116
	fadd	f0, f0, f1	! line 116
	fsw	f0, 8(t1)	! line 116
	ret
calc_diffuse_using_5points.2890:
	lw	t5, 8(t6)	! line 0
	lw	t6, 4(t6)	! line 0
	slli	s0, t0, 2	! line 1717
	add	t1, t1, s0	! line 1717
	lw	t1, 0(t1)	! line 1717
	lw	t1, 20(t1)	! line 1717
	subi	s0, t0, 1	! line 1718
	slli	s0, s0, 2	! line 1718
	add	s0, t2, s0	! line 1718
	lw	s0, 0(s0)	! line 1718
	lw	s0, 20(s0)	! line 1718
	slli	s1, t0, 2	! line 1719
	add	s1, t2, s1	! line 1719
	lw	s1, 0(s1)	! line 1719
	lw	s1, 20(s1)	! line 1719
	addi	s2, t0, 1	! line 1720
	slli	s2, s2, 2	! line 1720
	add	s2, t2, s2	! line 1720
	lw	s2, 0(s2)	! line 1720
	lw	s2, 20(s2)	! line 1720
	sw	t5, -4(sp)	! line 1721
	slli	t5, t0, 2	! line 1721
	add	t3, t3, t5	! line 1721
	lw	t3, 0(t3)	! line 1721
	lw	t3, 20(t3)	! line 1721
	slli	t5, t4, 2	! line 1723
	add	t1, t1, t5	! line 1723
	lw	t1, 0(t1)	! line 1723
	flw	f0, 0(t1)	! line 61
	fsw	f0, 0(t6)	! line 61
	flw	f0, 4(t1)	! line 62
	fsw	f0, 4(t6)	! line 62
	flw	f0, 8(t1)	! line 63
	fsw	f0, 8(t6)	! line 1723
	slli	t1, t4, 2	! line 1724
	add	t1, s0, t1	! line 1724
	lw	t1, 0(t1)	! line 1724
	flw	f0, 0(t6)	! line 98
	flw	f1, 0(t1)	! line 98
	fadd	f0, f0, f1	! line 98
	fsw	f0, 0(t6)	! line 98
	flw	f0, 4(t6)	! line 99
	flw	f1, 4(t1)	! line 99
	fadd	f0, f0, f1	! line 99
	fsw	f0, 4(t6)	! line 99
	flw	f0, 8(t6)	! line 100
	flw	f1, 8(t1)	! line 100
	fadd	f0, f0, f1	! line 100
	fsw	f0, 8(t6)	! line 1724
	slli	t1, t4, 2	! line 1725
	add	t1, s1, t1	! line 1725
	lw	t1, 0(t1)	! line 1725
	flw	f0, 0(t6)	! line 98
	flw	f1, 0(t1)	! line 98
	fadd	f0, f0, f1	! line 98
	fsw	f0, 0(t6)	! line 98
	flw	f0, 4(t6)	! line 99
	flw	f1, 4(t1)	! line 99
	fadd	f0, f0, f1	! line 99
	fsw	f0, 4(t6)	! line 99
	flw	f0, 8(t6)	! line 100
	flw	f1, 8(t1)	! line 100
	fadd	f0, f0, f1	! line 100
	fsw	f0, 8(t6)	! line 1725
	slli	t1, t4, 2	! line 1726
	add	t1, s2, t1	! line 1726
	lw	t1, 0(t1)	! line 1726
	flw	f0, 0(t6)	! line 98
	flw	f1, 0(t1)	! line 98
	fadd	f0, f0, f1	! line 98
	fsw	f0, 0(t6)	! line 98
	flw	f0, 4(t6)	! line 99
	flw	f1, 4(t1)	! line 99
	fadd	f0, f0, f1	! line 99
	fsw	f0, 4(t6)	! line 99
	flw	f0, 8(t6)	! line 100
	flw	f1, 8(t1)	! line 100
	fadd	f0, f0, f1	! line 100
	fsw	f0, 8(t6)	! line 1726
	slli	t1, t4, 2	! line 1727
	add	t1, t3, t1	! line 1727
	lw	t1, 0(t1)	! line 1727
	flw	f0, 0(t6)	! line 98
	flw	f1, 0(t1)	! line 98
	fadd	f0, f0, f1	! line 98
	fsw	f0, 0(t6)	! line 98
	flw	f0, 4(t6)	! line 99
	flw	f1, 4(t1)	! line 99
	fadd	f0, f0, f1	! line 99
	fsw	f0, 4(t6)	! line 99
	flw	f0, 8(t6)	! line 100
	flw	f1, 8(t1)	! line 100
	fadd	f0, f0, f1	! line 100
	fsw	f0, 8(t6)	! line 1727
	slli	t0, t0, 2	! line 1729
	add	t0, t2, t0	! line 1729
	lw	t0, 0(t0)	! line 1729
	lw	t0, 16(t0)	! line 1729
	slli	t1, t4, 2	! line 1730
	add	t0, t0, t1	! line 1730
	lw	t0, 0(t0)	! line 1730
	lw	t1, -4(sp)	! line 114
	flw	f0, 0(t1)	! line 114
	flw	f1, 0(t0)	! line 114
	flw	f2, 0(t6)	! line 114
	fmul	f1, f1, f2	! line 114
	fadd	f0, f0, f1	! line 114
	fsw	f0, 0(t1)	! line 114
	flw	f0, 4(t1)	! line 115
	flw	f1, 4(t0)	! line 115
	flw	f2, 4(t6)	! line 115
	fmul	f1, f1, f2	! line 115
	fadd	f0, f0, f1	! line 115
	fsw	f0, 4(t1)	! line 115
	flw	f0, 8(t1)	! line 116
	flw	f1, 8(t0)	! line 116
	flw	f2, 8(t6)	! line 116
	fmul	f1, f1, f2	! line 116
	fadd	f0, f0, f1	! line 116
	fsw	f0, 8(t1)	! line 116
	ret
do_without_neighbors.2896:
	lw	t2, 16(t6)	! line 0
	lw	t3, 12(t6)	! line 0
	lw	t4, 8(t6)	! line 0
	lw	t5, 4(t6)	! line 0
	li	s0, 4	! line 1736
	blt	s0, t1, bge_else.20739	! line 1736-1746
	lw	s0, 8(t0)	! line 1738-1745
	slli	s1, t1, 2	! line 1739
	add	s0, s0, s1	! line 1739
	lw	s0, 0(s0)	! line 1739
	blt	s0, zero, bge_else.20740	! line 1739-1745
	lw	s0, 12(t0)	! line 1740-1744
	slli	s1, t1, 2	! line 1741
	add	s0, s0, s1	! line 1741
	lw	s0, 0(s0)	! line 1741
	sw	t6, -4(sp)	! line 1741-1743
	sw	t5, -8(sp)	! line 1741-1743
	sw	t0, -12(sp)	! line 1741-1743
	sw	t1, -16(sp)	! line 1741-1743
	bne	s0, zero, beq_else.20741	! line 1741-1743
	jal	%zero, beq_cont.20742	! line 1741-1743
beq_else.20741:
	lw	s0, 20(t0)	! line 1742
	lw	s1, 28(t0)	! line 372
	lw	s2, 4(t0)	! line 395
	lw	t6, 16(t0)	! line 343
	slli	t5, t1, 2	! line 1704
	add	t5, s0, t5	! line 1704
	lw	t5, 0(t5)	! line 1704
	flw	f0, 0(t5)	! line 61
	fsw	f0, 0(t4)	! line 61
	flw	f0, 4(t5)	! line 62
	fsw	f0, 4(t4)	! line 62
	flw	f0, 8(t5)	! line 63
	fsw	f0, 8(t4)	! line 1704
	lw	t5, 24(t0)	! line 1705-1709
	lw	t5, 0(t5)	! line 1706
	slli	s0, t1, 2	! line 1707
	add	s0, s1, s0	! line 1707
	lw	s0, 0(s0)	! line 1707
	slli	s1, t1, 2	! line 1708
	add	s1, s2, s1	! line 1708
	lw	s1, 0(s1)	! line 1708
	sw	t4, -20(sp)	! line 1705-1708
	sw	t3, -24(sp)	! line 1705-1708
	sw	t6, -28(sp)	! line 1705-1708
	mv	t1, s0	! line 1705-1708
	mv	t0, t5	! line 1705-1708
	mv	t6, t2	! line 1705-1708
	mv	t2, s1	! line 1705-1708
	subi	sp, sp, 32	! line 1705-1708
	sw	ra, 0(sp)	! line 1705-1708
	lw	tmp, 0(t6)	! line 1705-1708
	jalr	ra, tmp, 0	! line 1705-1708
	lw	ra, 0(sp)	! line 1705-1708
	addi	sp, sp, 32	! line 1705-1708
	lw	t0, -16(sp)	! line 1709
	slli	t1, t0, 2	! line 1709
	lw	t2, -28(sp)	! line 1709
	add	t1, t2, t1	! line 1709
	lw	t1, 0(t1)	! line 1709
	lw	t2, -24(sp)	! line 114
	flw	f0, 0(t2)	! line 114
	flw	f1, 0(t1)	! line 114
	lw	t3, -20(sp)	! line 114
	flw	f2, 0(t3)	! line 114
	fmul	f1, f1, f2	! line 114
	fadd	f0, f0, f1	! line 114
	fsw	f0, 0(t2)	! line 114
	flw	f0, 4(t2)	! line 115
	flw	f1, 4(t1)	! line 115
	flw	f2, 4(t3)	! line 115
	fmul	f1, f1, f2	! line 115
	fadd	f0, f0, f1	! line 115
	fsw	f0, 4(t2)	! line 115
	flw	f0, 8(t2)	! line 116
	flw	f1, 8(t1)	! line 116
	flw	f2, 8(t3)	! line 116
	fmul	f1, f1, f2	! line 116
	fadd	f0, f0, f1	! line 116
	fsw	f0, 8(t2)	! line 116
beq_cont.20742:
	lw	t0, -16(sp)	! line 1744
	addi	t1, t0, 1	! line 1744
	li	t0, 4	! line 1736
	blt	t0, t1, bge_else.20743	! line 1736-1746
	lw	t0, -12(sp)	! line 1738-1745
	lw	t2, 8(t0)	! line 1738-1745
	slli	t3, t1, 2	! line 1739
	add	t2, t2, t3	! line 1739
	lw	t2, 0(t2)	! line 1739
	blt	t2, zero, bge_else.20744	! line 1739-1745
	lw	t2, 12(t0)	! line 1740-1744
	slli	t3, t1, 2	! line 1741
	add	t2, t2, t3	! line 1741
	lw	t2, 0(t2)	! line 1741
	sw	t1, -32(sp)	! line 1741-1743
	bne	t2, zero, beq_else.20745	! line 1741-1743
	jal	%zero, beq_cont.20746	! line 1741-1743
beq_else.20745:
	lw	t6, -8(sp)	! line 1742
	subi	sp, sp, 40	! line 1742
	sw	ra, 0(sp)	! line 1742
	lw	tmp, 0(t6)	! line 1742
	jalr	ra, tmp, 0	! line 1742
	lw	ra, 0(sp)	! line 1742
	addi	sp, sp, 40	! line 1742
beq_cont.20746:
	lw	t0, -32(sp)	! line 1744
	addi	t1, t0, 1	! line 1744
	lw	t0, -12(sp)	! line 1744
	lw	t6, -4(sp)	! line 1744
	lw	tmp, 0(t6)	! line 1744
	jalr	%zero, tmp, 0	! line 1744
bge_else.20744:
	ret
bge_else.20743:
	ret
bge_else.20740:
	ret
bge_else.20739:
	ret
try_exploit_neighbors.2912:
	lw	s0, 12(t6)	! line 0
	lw	s1, 8(t6)	! line 0
	lw	s2, 4(t6)	! line 0
	sw	t1, -4(sp)	! line 1785
	slli	t1, t0, 2	! line 1785
	add	t1, t3, t1	! line 1785
	lw	t1, 0(t1)	! line 1785
	sw	t6, -8(sp)	! line 1786
	li	t6, 4	! line 1786
	blt	t6, t5, bge_else.20751	! line 1786-1805
	sw	s1, -12(sp)	! line 1789-1804
	lw	s1, 8(t1)	! line 1789-1804
	sw	s0, -16(sp)	! line 1789
	slli	s0, t5, 2	! line 1789
	add	s0, s1, s0	! line 1789
	lw	s0, 0(s0)	! line 1789
	blt	s0, zero, bge_else.20752	! line 1789-1804
	lw	s0, 8(t1)	! line 1791-1803
	slli	s1, t5, 2	! line 1769
	add	s0, s0, s1	! line 1769
	lw	s0, 0(s0)	! line 1769
	slli	s1, t0, 2	! line 1771
	add	s1, t2, s1	! line 1771
	lw	s1, 0(s1)	! line 1771
	lw	s1, 8(s1)	! line 1771
	sw	t2, -20(sp)	! line 1771
	slli	t2, t5, 2	! line 1771
	add	t2, s1, t2	! line 1771
	lw	t2, 0(t2)	! line 1771
	bne	t2, s0, beq_else.20753	! line 1791
	slli	t2, t0, 2	! line 1772
	add	t2, t4, t2	! line 1772
	lw	t2, 0(t2)	! line 1772
	lw	t2, 8(t2)	! line 1772
	slli	s1, t5, 2	! line 1772
	add	t2, t2, s1	! line 1772
	lw	t2, 0(t2)	! line 1772
	bne	t2, s0, beq_else.20755	! line 1772-1778
	subi	t2, t0, 1	! line 1773
	slli	t2, t2, 2	! line 1773
	add	t2, t3, t2	! line 1773
	lw	t2, 0(t2)	! line 1773
	lw	t2, 8(t2)	! line 1773
	slli	s1, t5, 2	! line 1773
	add	t2, t2, s1	! line 1773
	lw	t2, 0(t2)	! line 1773
	bne	t2, s0, beq_else.20757	! line 1773-1777
	addi	t2, t0, 1	! line 1774
	slli	t2, t2, 2	! line 1774
	add	t2, t3, t2	! line 1774
	lw	t2, 0(t2)	! line 1774
	lw	t2, 8(t2)	! line 1774
	slli	s1, t5, 2	! line 1774
	add	t2, t2, s1	! line 1774
	lw	t2, 0(t2)	! line 1774
	bne	t2, s0, beq_else.20759	! line 1774-1776
	li	t2, 1	! line 1775
	jal	%zero, beq_cont.20760	! line 1774-1776
beq_else.20759:
	li	t2, 0	! line 1776
beq_cont.20760:
	jal	%zero, beq_cont.20758	! line 1773-1777
beq_else.20757:
	li	t2, 0	! line 1777
beq_cont.20758:
	jal	%zero, beq_cont.20756	! line 1772-1778
beq_else.20755:
	li	t2, 0	! line 1778
beq_cont.20756:
	jal	%zero, beq_cont.20754	! line 1791
beq_else.20753:
	li	t2, 0	! line 1779
beq_cont.20754:
	bne	t2, zero, beq_else.20761	! line 1791-1803
	blt	t6, t5, bge_else.20762	! line 1803
	lw	t0, 8(t1)	! line 1738-1745
	slli	t2, t5, 2	! line 1739
	add	t0, t0, t2	! line 1739
	lw	t0, 0(t0)	! line 1739
	blt	t0, zero, bge_else.20763	! line 1739-1745
	lw	t0, 12(t1)	! line 1740-1744
	slli	t2, t5, 2	! line 1741
	add	t0, t0, t2	! line 1741
	lw	t0, 0(t0)	! line 1741
	sw	t1, -24(sp)	! line 1741-1743
	sw	t5, -28(sp)	! line 1741-1743
	bne	t0, zero, beq_else.20764	! line 1741-1743
	jal	%zero, beq_cont.20765	! line 1741-1743
beq_else.20764:
	mv	t0, t1	! line 1742
	mv	t6, s2	! line 1742
	mv	t1, t5	! line 1742
	subi	sp, sp, 32	! line 1742
	sw	ra, 0(sp)	! line 1742
	lw	tmp, 0(t6)	! line 1742
	jalr	ra, tmp, 0	! line 1742
	lw	ra, 0(sp)	! line 1742
	addi	sp, sp, 32	! line 1742
beq_cont.20765:
	lw	t0, -28(sp)	! line 1744
	addi	t1, t0, 1	! line 1744
	lw	t0, -24(sp)	! line 1744
	lw	t6, -16(sp)	! line 1744
	lw	tmp, 0(t6)	! line 1744
	jalr	%zero, tmp, 0	! line 1744
bge_else.20763:
	ret
bge_else.20762:
	ret
beq_else.20761:
	lw	t1, 12(t1)	! line 1794-1800
	slli	t2, t5, 2	! line 1795
	add	t1, t1, t2	! line 1795
	lw	t1, 0(t1)	! line 1795
	sw	t4, -32(sp)	! line 1795-1797
	sw	t3, -36(sp)	! line 1795-1797
	sw	t0, -40(sp)	! line 1795-1797
	sw	t5, -28(sp)	! line 1795-1797
	bne	t1, zero, beq_else.20768	! line 1795-1797
	jal	%zero, beq_cont.20769	! line 1795-1797
beq_else.20768:
	lw	t1, -20(sp)	! line 1796
	lw	t6, -12(sp)	! line 1796
	mv	t2, t3	! line 1796
	mv	t3, t4	! line 1796
	mv	t4, t5	! line 1796
	subi	sp, sp, 48	! line 1796
	sw	ra, 0(sp)	! line 1796
	lw	tmp, 0(t6)	! line 1796
	jalr	ra, tmp, 0	! line 1796
	lw	ra, 0(sp)	! line 1796
	addi	sp, sp, 48	! line 1796
beq_cont.20769:
	lw	t0, -28(sp)	! line 1800
	addi	t1, t0, 1	! line 1800
	lw	t0, -40(sp)	! line 1785
	slli	t2, t0, 2	! line 1785
	lw	t3, -36(sp)	! line 1785
	add	t2, t3, t2	! line 1785
	lw	t2, 0(t2)	! line 1785
	li	t4, 4	! line 1786
	blt	t4, t1, bge_else.20770	! line 1786-1805
	lw	t4, 8(t2)	! line 1789-1804
	slli	t5, t1, 2	! line 1789
	add	t4, t4, t5	! line 1789
	lw	t4, 0(t4)	! line 1789
	blt	t4, zero, bge_else.20771	! line 1789-1804
	lw	t4, 8(t2)	! line 1791-1803
	slli	t5, t1, 2	! line 1769
	add	t4, t4, t5	! line 1769
	lw	t4, 0(t4)	! line 1769
	slli	t5, t0, 2	! line 1771
	lw	t6, -20(sp)	! line 1771
	add	t5, t6, t5	! line 1771
	lw	t5, 0(t5)	! line 1771
	lw	t5, 8(t5)	! line 1771
	slli	s0, t1, 2	! line 1771
	add	t5, t5, s0	! line 1771
	lw	t5, 0(t5)	! line 1771
	bne	t5, t4, beq_else.20772	! line 1791
	slli	t5, t0, 2	! line 1772
	lw	s0, -32(sp)	! line 1772
	add	t5, s0, t5	! line 1772
	lw	t5, 0(t5)	! line 1772
	lw	t5, 8(t5)	! line 1772
	slli	s1, t1, 2	! line 1772
	add	t5, t5, s1	! line 1772
	lw	t5, 0(t5)	! line 1772
	bne	t5, t4, beq_else.20774	! line 1772-1778
	subi	t5, t0, 1	! line 1773
	slli	t5, t5, 2	! line 1773
	add	t5, t3, t5	! line 1773
	lw	t5, 0(t5)	! line 1773
	lw	t5, 8(t5)	! line 1773
	slli	s1, t1, 2	! line 1773
	add	t5, t5, s1	! line 1773
	lw	t5, 0(t5)	! line 1773
	bne	t5, t4, beq_else.20776	! line 1773-1777
	addi	t5, t0, 1	! line 1774
	slli	t5, t5, 2	! line 1774
	add	t5, t3, t5	! line 1774
	lw	t5, 0(t5)	! line 1774
	lw	t5, 8(t5)	! line 1774
	slli	s1, t1, 2	! line 1774
	add	t5, t5, s1	! line 1774
	lw	t5, 0(t5)	! line 1774
	bne	t5, t4, beq_else.20778	! line 1774-1776
	li	t4, 1	! line 1775
	jal	%zero, beq_cont.20779	! line 1774-1776
beq_else.20778:
	li	t4, 0	! line 1776
beq_cont.20779:
	jal	%zero, beq_cont.20777	! line 1773-1777
beq_else.20776:
	li	t4, 0	! line 1777
beq_cont.20777:
	jal	%zero, beq_cont.20775	! line 1772-1778
beq_else.20774:
	li	t4, 0	! line 1778
beq_cont.20775:
	jal	%zero, beq_cont.20773	! line 1791
beq_else.20772:
	li	t4, 0	! line 1779
beq_cont.20773:
	bne	t4, zero, beq_else.20780	! line 1791-1803
	lw	t6, -16(sp)	! line 1803
	mv	t0, t2	! line 1803
	lw	tmp, 0(t6)	! line 1803
	jalr	%zero, tmp, 0	! line 1803
beq_else.20780:
	lw	t2, 12(t2)	! line 1794-1800
	slli	t4, t1, 2	! line 1795
	add	t2, t2, t4	! line 1795
	lw	t2, 0(t2)	! line 1795
	sw	t1, -44(sp)	! line 1795-1797
	bne	t2, zero, beq_else.20781	! line 1795-1797
	jal	%zero, beq_cont.20782	! line 1795-1797
beq_else.20781:
	lw	t2, -32(sp)	! line 1796
	lw	t4, -12(sp)	! line 1796
	mv	t5, t4	! line 1796
	mv	t4, t1	! line 1796
	mv	t1, t6	! line 1796
	mv	t6, t5	! line 1796
	mv	t5, t3	! line 1796
	mv	t3, t2	! line 1796
	mv	t2, t5	! line 1796
	subi	sp, sp, 48	! line 1796
	sw	ra, 0(sp)	! line 1796
	lw	tmp, 0(t6)	! line 1796
	jalr	ra, tmp, 0	! line 1796
	lw	ra, 0(sp)	! line 1796
	addi	sp, sp, 48	! line 1796
beq_cont.20782:
	lw	t0, -44(sp)	! line 1800
	addi	t5, t0, 1	! line 1800
	lw	t0, -40(sp)	! line 1800
	lw	t1, -4(sp)	! line 1800
	lw	t2, -20(sp)	! line 1800
	lw	t3, -36(sp)	! line 1800
	lw	t4, -32(sp)	! line 1800
	lw	t6, -8(sp)	! line 1800
	lw	tmp, 0(t6)	! line 1800
	jalr	%zero, tmp, 0	! line 1800
bge_else.20771:
	ret
bge_else.20770:
	ret
bge_else.20752:
	ret
bge_else.20751:
	ret
write_rgb.2925:
	lw	t1, 4(t6)	! line 0
	li	t2, 3	! line 1836
	bne	t0, t2, beq_else.20787	! line 1836-1847
	flw	f0, 0(t1)	! line 1837
	ftoi	t0, f0	! line 1824
	li	t2, 255	! line 1825
	blt	t2, t0, bge_else.20788	! line 1825
	blt	t0, zero, bge_else.20790	! line 1825
	jal	%zero, bge_cont.20791	! line 1825
bge_else.20790:
	li	t0, 0	! line 1825
bge_cont.20791:
	jal	%zero, bge_cont.20789	! line 1825
bge_else.20788:
	li	t0, 255	! line 1825
bge_cont.20789:
	sw	t1, -4(sp)	! line 1837
	mv	tmp, ra	! line 1837
	subi	sp, sp, 8	! line 1837
	sw	ra, 0(sp)	! line 1837
	jal	ra, print_int.2506	! line 1837
	lw	ra, 0(sp)	! line 1837
	addi	sp, sp, 8	! line 1837
	li	t0, 32	! line 1838
	print_char t0	! line 1838
	lw	t0, -4(sp)	! line 1839
	flw	f0, 4(t0)	! line 1839
	ftoi	t1, f0	! line 1824
	li	t2, 255	! line 1825
	blt	t2, t1, bge_else.20792	! line 1825
	blt	t1, zero, bge_else.20794	! line 1825
	jal	%zero, bge_cont.20795	! line 1825
bge_else.20794:
	li	t1, 0	! line 1825
bge_cont.20795:
	jal	%zero, bge_cont.20793	! line 1825
bge_else.20792:
	li	t1, 255	! line 1825
bge_cont.20793:
	mv	tmp, ra	! line 1839
	mv	t0, t1	! line 1839
	subi	sp, sp, 8	! line 1839
	sw	ra, 0(sp)	! line 1839
	jal	ra, print_int.2506	! line 1839
	lw	ra, 0(sp)	! line 1839
	addi	sp, sp, 8	! line 1839
	li	t0, 32	! line 1840
	print_char t0	! line 1840
	lw	t0, -4(sp)	! line 1841
	flw	f0, 8(t0)	! line 1841
	ftoi	t0, f0	! line 1824
	li	t1, 255	! line 1825
	blt	t1, t0, bge_else.20796	! line 1825
	blt	t0, zero, bge_else.20798	! line 1825
	jal	%zero, bge_cont.20799	! line 1825
bge_else.20798:
	li	t0, 0	! line 1825
bge_cont.20799:
	jal	%zero, bge_cont.20797	! line 1825
bge_else.20796:
	li	t0, 255	! line 1825
bge_cont.20797:
	mv	tmp, ra	! line 1841
	subi	sp, sp, 8	! line 1841
	sw	ra, 0(sp)	! line 1841
	jal	ra, print_int.2506	! line 1841
	lw	ra, 0(sp)	! line 1841
	addi	sp, sp, 8	! line 1841
	li	t0, 10	! line 1842
	print_char t0	! line 1842
	ret
beq_else.20787:
	flw	f0, 0(t1)	! line 1844
	ftoi	t0, f0	! line 1830
	li	t2, 255	! line 1831
	blt	t2, t0, bge_else.20800	! line 1831
	blt	t0, zero, bge_else.20802	! line 1831
	jal	%zero, bge_cont.20803	! line 1831
bge_else.20802:
	li	t0, 0	! line 1831
bge_cont.20803:
	jal	%zero, bge_cont.20801	! line 1831
bge_else.20800:
	li	t0, 255	! line 1831
bge_cont.20801:
	print_char t0	! line 1844
	flw	f0, 4(t1)	! line 1845
	ftoi	t0, f0	! line 1830
	li	t2, 255	! line 1831
	blt	t2, t0, bge_else.20804	! line 1831
	blt	t0, zero, bge_else.20806	! line 1831
	jal	%zero, bge_cont.20807	! line 1831
bge_else.20806:
	li	t0, 0	! line 1831
bge_cont.20807:
	jal	%zero, bge_cont.20805	! line 1831
bge_else.20804:
	li	t0, 255	! line 1831
bge_cont.20805:
	print_char t0	! line 1845
	flw	f0, 8(t1)	! line 1846
	ftoi	t0, f0	! line 1830
	li	t1, 255	! line 1831
	blt	t1, t0, bge_else.20808	! line 1831
	blt	t0, zero, bge_else.20810	! line 1831
	jal	%zero, bge_cont.20811	! line 1831
bge_else.20810:
	li	t0, 0	! line 1831
bge_cont.20811:
	jal	%zero, bge_cont.20809	! line 1831
bge_else.20808:
	li	t0, 255	! line 1831
bge_cont.20809:
	print_char t0	! line 1832
	ret
pretrace_diffuse_rays.2927:
	lw	t2, 28(t6)	! line 0
	lw	t3, 24(t6)	! line 0
	lw	t4, 20(t6)	! line 0
	lw	t5, 16(t6)	! line 0
	lw	s0, 12(t6)	! line 0
	lw	s1, 8(t6)	! line 0
	lw	s2, 4(t6)	! line 0
	sw	t6, -4(sp)	! line 1856
	li	t6, 4	! line 1856
	blt	t6, t1, bge_else.20812	! line 1856-1879
	lw	t6, 8(t0)	! line 1859-1878
	sw	t2, -8(sp)	! line 1859
	slli	t2, t1, 2	! line 1859
	add	t2, t6, t2	! line 1859
	lw	t2, 0(t2)	! line 1859
	blt	t2, zero, bge_else.20813	! line 1860-1878
	lw	t2, 12(t0)	! line 1862-1877
	slli	t6, t1, 2	! line 1863
	add	t2, t2, t6	! line 1863
	lw	t2, 0(t2)	! line 1863
	sw	s0, -12(sp)	! line 1863-1876
	sw	t4, -16(sp)	! line 1863-1876
	sw	t5, -20(sp)	! line 1863-1876
	sw	t3, -24(sp)	! line 1863-1876
	sw	s1, -28(sp)	! line 1863-1876
	sw	s2, -32(sp)	! line 1863-1876
	sw	t1, -36(sp)	! line 1863-1876
	bne	t2, zero, beq_else.20814	! line 1863-1876
	jal	%zero, beq_cont.20815	! line 1863-1876
beq_else.20814:
	lw	t2, 24(t0)	! line 1864-1875
	lw	t2, 0(t2)	! line 1864
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 56
	fsw	f0, 0(s2)	! line 49
	fsw	f0, 4(s2)	! line 50
	fsw	f0, 8(s2)	! line 1865
	lw	t6, 28(t0)	! line 1868-1875
	lw	s2, 4(t0)	! line 395
	slli	t2, t2, 2	! line 1871
	add	t2, s1, t2	! line 1871
	lw	t2, 0(t2)	! line 1871
	slli	s1, t1, 2	! line 1872
	add	t6, t6, s1	! line 1872
	lw	t6, 0(t6)	! line 1872
	slli	s1, t1, 2	! line 1873
	add	s1, s2, s1	! line 1873
	lw	s1, 0(s1)	! line 1873
	flw	f0, 0(s1)	! line 61
	fsw	f0, 0(t3)	! line 61
	flw	f0, 4(s1)	! line 62
	fsw	f0, 4(t3)	! line 62
	flw	f0, 8(s1)	! line 63
	fsw	f0, 8(t3)	! line 1040
	lw	s2, 0(t5)	! line 1041
	subi	s2, s2, 1	! line 1041
	sw	t0, -40(sp)	! line 1665
	sw	s1, -44(sp)	! line 1665
	sw	t6, -48(sp)	! line 1665
	sw	t2, -52(sp)	! line 1665
	mv	t1, s2	! line 1665
	mv	t0, s1	! line 1665
	mv	t6, t4	! line 1665
	subi	sp, sp, 56	! line 1665
	sw	ra, 0(sp)	! line 1665
	lw	tmp, 0(t6)	! line 1665
	jalr	ra, tmp, 0	! line 1665
	lw	ra, 0(sp)	! line 1665
	addi	sp, sp, 56	! line 1665
	li	t3, 118	! line 1668
	lw	t0, -52(sp)	! line 1870-1873
	lw	t1, -48(sp)	! line 1870-1873
	lw	t2, -44(sp)	! line 1870-1873
	lw	t6, -12(sp)	! line 1870-1873
	subi	sp, sp, 56	! line 1870-1873
	sw	ra, 0(sp)	! line 1870-1873
	lw	tmp, 0(t6)	! line 1870-1873
	jalr	ra, tmp, 0	! line 1870-1873
	lw	ra, 0(sp)	! line 1870-1873
	addi	sp, sp, 56	! line 1870-1873
	lw	t0, -40(sp)	! line 1874-1875
	lw	t1, 20(t0)	! line 1874-1875
	lw	t2, -36(sp)	! line 1875
	slli	t3, t2, 2	! line 1875
	add	t1, t1, t3	! line 1875
	lw	t1, 0(t1)	! line 1875
	lw	t3, -32(sp)	! line 61
	flw	f0, 0(t3)	! line 61
	fsw	f0, 0(t1)	! line 61
	flw	f0, 4(t3)	! line 62
	fsw	f0, 4(t1)	! line 62
	flw	f0, 8(t3)	! line 63
	fsw	f0, 8(t1)	! line 63
beq_cont.20815:
	lw	t1, -36(sp)	! line 1877
	addi	t1, t1, 1	! line 1877
	li	t2, 4	! line 1856
	blt	t2, t1, bge_else.20816	! line 1856-1879
	lw	t2, 8(t0)	! line 1859-1878
	slli	t3, t1, 2	! line 1859
	add	t2, t2, t3	! line 1859
	lw	t2, 0(t2)	! line 1859
	blt	t2, zero, bge_else.20817	! line 1860-1878
	lw	t2, 12(t0)	! line 1862-1877
	slli	t3, t1, 2	! line 1863
	add	t2, t2, t3	! line 1863
	lw	t2, 0(t2)	! line 1863
	sw	t1, -56(sp)	! line 1863-1876
	bne	t2, zero, beq_else.20818	! line 1863-1876
	jal	%zero, beq_cont.20819	! line 1863-1876
beq_else.20818:
	lw	t2, 24(t0)	! line 1864-1875
	lw	t2, 0(t2)	! line 1864
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 56
	lw	t3, -32(sp)	! line 49
	fsw	f0, 0(t3)	! line 49
	fsw	f0, 4(t3)	! line 50
	fsw	f0, 8(t3)	! line 1865
	lw	t4, 28(t0)	! line 1868-1875
	lw	t5, 4(t0)	! line 395
	slli	t2, t2, 2	! line 1871
	lw	t6, -28(sp)	! line 1871
	add	t2, t6, t2	! line 1871
	lw	t2, 0(t2)	! line 1871
	slli	t6, t1, 2	! line 1872
	add	t4, t4, t6	! line 1872
	lw	t4, 0(t4)	! line 1872
	slli	t6, t1, 2	! line 1873
	add	t5, t5, t6	! line 1873
	lw	t5, 0(t5)	! line 1873
	flw	f0, 0(t5)	! line 61
	lw	t6, -24(sp)	! line 61
	fsw	f0, 0(t6)	! line 61
	flw	f0, 4(t5)	! line 62
	fsw	f0, 4(t6)	! line 62
	flw	f0, 8(t5)	! line 63
	fsw	f0, 8(t6)	! line 1040
	lw	t6, -20(sp)	! line 1041
	lw	t6, 0(t6)	! line 1041
	subi	t6, t6, 1	! line 1041
	lw	s0, -16(sp)	! line 1665
	sw	t0, -40(sp)	! line 1665
	sw	t5, -60(sp)	! line 1665
	sw	t4, -64(sp)	! line 1665
	sw	t2, -68(sp)	! line 1665
	mv	t1, t6	! line 1665
	mv	t0, t5	! line 1665
	mv	t6, s0	! line 1665
	subi	sp, sp, 72	! line 1665
	sw	ra, 0(sp)	! line 1665
	lw	tmp, 0(t6)	! line 1665
	jalr	ra, tmp, 0	! line 1665
	lw	ra, 0(sp)	! line 1665
	addi	sp, sp, 72	! line 1665
	lw	t0, -68(sp)	! line 1651
	lw	t1, 472(t0)	! line 1651
	lw	t1, 0(t1)	! line 1651
	flw	f0, 0(t1)	! line 81
	lw	t2, -64(sp)	! line 81
	flw	f1, 0(t2)	! line 81
	fmul	f0, f0, f1	! line 81
	flw	f1, 4(t1)	! line 81
	flw	f2, 4(t2)	! line 81
	fmul	f1, f1, f2	! line 81
	fadd	f0, f0, f1	! line 81
	flw	f1, 8(t1)	! line 81
	flw	f2, 8(t2)	! line 81
	fmul	f1, f1, f2	! line 81
	fadd	f0, f0, f1	! line 1651
	fisneg	t1, f0	! line 1654
	bne	t1, zero, beq_else.20820	! line 1654-1657
	lw	t1, 472(t0)	! line 1657
	la	tmp, l.15476
	flw	f1, 0(tmp)	! line 1657
	finv	f1, f1	! line 1657
	fmul	f0, f0, f1	! line 1657
	lw	t6, -8(sp)	! line 1657
	mv	t0, t1	! line 1657
	subi	sp, sp, 72	! line 1657
	sw	ra, 0(sp)	! line 1657
	lw	tmp, 0(t6)	! line 1657
	jalr	ra, tmp, 0	! line 1657
	lw	ra, 0(sp)	! line 1657
	addi	sp, sp, 72	! line 1657
	jal	%zero, beq_cont.20821	! line 1654-1657
beq_else.20820:
	lw	t1, 476(t0)	! line 1655
	la	tmp, l.15454
	flw	f1, 0(tmp)	! line 1655
	finv	f1, f1	! line 1655
	fmul	f0, f0, f1	! line 1655
	lw	t6, -8(sp)	! line 1655
	mv	t0, t1	! line 1655
	subi	sp, sp, 72	! line 1655
	sw	ra, 0(sp)	! line 1655
	lw	tmp, 0(t6)	! line 1655
	jalr	ra, tmp, 0	! line 1655
	lw	ra, 0(sp)	! line 1655
	addi	sp, sp, 72	! line 1655
beq_cont.20821:
	li	t3, 116	! line 1659
	lw	t0, -68(sp)	! line 1870-1873
	lw	t1, -64(sp)	! line 1870-1873
	lw	t2, -60(sp)	! line 1870-1873
	lw	t6, -12(sp)	! line 1870-1873
	subi	sp, sp, 72	! line 1870-1873
	sw	ra, 0(sp)	! line 1870-1873
	lw	tmp, 0(t6)	! line 1870-1873
	jalr	ra, tmp, 0	! line 1870-1873
	lw	ra, 0(sp)	! line 1870-1873
	addi	sp, sp, 72	! line 1870-1873
	lw	t0, -40(sp)	! line 1874-1875
	lw	t1, 20(t0)	! line 1874-1875
	lw	t2, -56(sp)	! line 1875
	slli	t3, t2, 2	! line 1875
	add	t1, t1, t3	! line 1875
	lw	t1, 0(t1)	! line 1875
	lw	t3, -32(sp)	! line 61
	flw	f0, 0(t3)	! line 61
	fsw	f0, 0(t1)	! line 61
	flw	f0, 4(t3)	! line 62
	fsw	f0, 4(t1)	! line 62
	flw	f0, 8(t3)	! line 63
	fsw	f0, 8(t1)	! line 63
beq_cont.20819:
	lw	t1, -56(sp)	! line 1877
	addi	t1, t1, 1	! line 1877
	lw	t6, -4(sp)	! line 1877
	lw	tmp, 0(t6)	! line 1877
	jalr	%zero, tmp, 0	! line 1877
bge_else.20817:
	ret
bge_else.20816:
	ret
bge_else.20813:
	ret
bge_else.20812:
	ret
pretrace_pixels.2930:
	lw	t3, 64(t6)	! line 0
	lw	t4, 60(t6)	! line 0
	lw	t5, 56(t6)	! line 0
	lw	s0, 52(t6)	! line 0
	lw	s1, 48(t6)	! line 0
	lw	s2, 44(t6)	! line 0
	sw	t5, -4(sp)	! line 0
	lw	t5, 40(t6)	! line 0
	sw	s2, -8(sp)	! line 0
	lw	s2, 36(t6)	! line 0
	sw	s0, -12(sp)	! line 0
	lw	s0, 32(t6)	! line 0
	sw	t2, -16(sp)	! line 0
	lw	t2, 28(t6)	! line 0
	sw	t4, -20(sp)	! line 0
	lw	t4, 24(t6)	! line 0
	sw	t4, -24(sp)	! line 0
	lw	t4, 20(t6)	! line 0
	sw	t4, -28(sp)	! line 0
	lw	t4, 16(t6)	! line 0
	sw	t4, -32(sp)	! line 0
	lw	t4, 12(t6)	! line 0
	sw	t0, -36(sp)	! line 0
	lw	t0, 8(t6)	! line 0
	sw	t6, -40(sp)	! line 0
	lw	t6, 4(t6)	! line 0
	blt	t1, zero, bge_else.20826	! line 1885-1905
	flw	f3, 0(s2)	! line 1887
	lw	t4, 0(t4)	! line 1887
	sub	t4, t1, t4	! line 1887
	itof	f4, t4	! line 1887
	fmul	f3, f3, f4	! line 1887
	flw	f4, 0(t5)	! line 1888
	fmul	f4, f4, f3	! line 1888
	fadd	f4, f4, f0	! line 1888
	fsw	f4, 0(t2)	! line 1888
	flw	f4, 4(t5)	! line 1889
	fmul	f4, f4, f3	! line 1889
	fadd	f4, f4, f1	! line 1889
	fsw	f4, 4(t2)	! line 1889
	flw	f4, 8(t5)	! line 1890
	fmul	f3, f4, f3	! line 1890
	fadd	f3, f3, f2	! line 1890
	fsw	f3, 8(t2)	! line 1890
	fsw	f2, -44(sp)	! line 1891
	fsw	f1, -48(sp)	! line 1891
	fsw	f0, -52(sp)	! line 1891
	sw	t0, -56(sp)	! line 1891
	sw	t6, -60(sp)	! line 1891
	sw	t2, -64(sp)	! line 1891
	sw	t1, -68(sp)	! line 1891
	sw	s1, -72(sp)	! line 1891
	sw	t3, -76(sp)	! line 1891
	sw	s0, -80(sp)	! line 1891
	mv	tmp, ra	! line 1891
	mv	t1, zero	! line 1891
	mv	t0, t2	! line 1891
	subi	sp, sp, 88	! line 1891
	sw	ra, 0(sp)	! line 1891
	jal	ra, vecunit_sgn.2559	! line 1891
	lw	ra, 0(sp)	! line 1891
	addi	sp, sp, 88	! line 1891
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 56
	lw	t0, -80(sp)	! line 49
	fsw	f0, 0(t0)	! line 49
	fsw	f0, 4(t0)	! line 50
	fsw	f0, 8(t0)	! line 1892
	lw	t1, -76(sp)	! line 61
	flw	f0, 0(t1)	! line 61
	lw	t2, -72(sp)	! line 61
	fsw	f0, 0(t2)	! line 61
	flw	f0, 4(t1)	! line 62
	fsw	f0, 4(t2)	! line 62
	flw	f0, 8(t1)	! line 63
	fsw	f0, 8(t2)	! line 1893
	la	tmp, l.14373
	flw	f0, 0(tmp)	! line 1896
	lw	t1, -68(sp)	! line 1896
	slli	t2, t1, 2	! line 1896
	lw	t3, -36(sp)	! line 1896
	add	t2, t3, t2	! line 1896
	lw	t2, 0(t2)	! line 1896
	la	tmp, l.14330
	flw	f1, 0(tmp)	! line 1896
	lw	t4, -64(sp)	! line 1896
	lw	t6, -20(sp)	! line 1896
	mv	t1, t4	! line 1896
	mv	t0, zero	! line 1896
	subi	sp, sp, 88	! line 1896
	sw	ra, 0(sp)	! line 1896
	lw	tmp, 0(t6)	! line 1896
	jalr	ra, tmp, 0	! line 1896
	lw	ra, 0(sp)	! line 1896
	addi	sp, sp, 88	! line 1896
	lw	t0, -68(sp)	! line 1897
	slli	t1, t0, 2	! line 1897
	lw	t2, -36(sp)	! line 1897
	add	t1, t2, t1	! line 1897
	lw	t1, 0(t1)	! line 1897
	lw	t1, 0(t1)	! line 1897
	lw	t3, -80(sp)	! line 61
	flw	f0, 0(t3)	! line 61
	fsw	f0, 0(t1)	! line 61
	flw	f0, 4(t3)	! line 62
	fsw	f0, 4(t1)	! line 62
	flw	f0, 8(t3)	! line 63
	fsw	f0, 8(t1)	! line 1897
	slli	t1, t0, 2	! line 1898
	add	t1, t2, t1	! line 1898
	lw	t1, 0(t1)	! line 1898
	lw	t1, 24(t1)	! line 1898
	lw	t3, -16(sp)	! line 1898
	sw	t3, 0(t1)	! line 1898
	slli	t1, t0, 2	! line 1901
	add	t1, t2, t1	! line 1901
	lw	t1, 0(t1)	! line 1901
	lw	t4, 8(t1)	! line 1901
	lw	t4, 0(t4)	! line 1859
	blt	t4, zero, bge_else.20827	! line 1901
	lw	t4, 12(t1)	! line 1862-1877
	lw	t4, 0(t4)	! line 1863
	sw	t1, -84(sp)	! line 1863-1876
	bne	t4, zero, beq_else.20829	! line 1863-1876
	jal	%zero, beq_cont.20830	! line 1863-1876
beq_else.20829:
	lw	t4, 24(t1)	! line 1864-1875
	lw	t4, 0(t4)	! line 1864
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 56
	lw	t5, -60(sp)	! line 49
	fsw	f0, 0(t5)	! line 49
	fsw	f0, 4(t5)	! line 50
	fsw	f0, 8(t5)	! line 1865
	lw	t6, 28(t1)	! line 1868-1875
	lw	s0, 4(t1)	! line 395
	slli	t4, t4, 2	! line 1871
	lw	s1, -56(sp)	! line 1871
	add	t4, s1, t4	! line 1871
	lw	t4, 0(t4)	! line 1871
	lw	t6, 0(t6)	! line 1872
	lw	s0, 0(s0)	! line 1873
	flw	f0, 0(s0)	! line 61
	lw	s1, -12(sp)	! line 61
	fsw	f0, 0(s1)	! line 61
	flw	f0, 4(s0)	! line 62
	fsw	f0, 4(s1)	! line 62
	flw	f0, 8(s0)	! line 63
	fsw	f0, 8(s1)	! line 1040
	lw	s1, -28(sp)	! line 1041
	lw	s1, 0(s1)	! line 1041
	subi	s1, s1, 1	! line 1041
	lw	s2, -8(sp)	! line 1665
	sw	s0, -88(sp)	! line 1665
	sw	t6, -92(sp)	! line 1665
	sw	t4, -96(sp)	! line 1665
	mv	t1, s1	! line 1665
	mv	t0, s0	! line 1665
	mv	t6, s2	! line 1665
	subi	sp, sp, 104	! line 1665
	sw	ra, 0(sp)	! line 1665
	lw	tmp, 0(t6)	! line 1665
	jalr	ra, tmp, 0	! line 1665
	lw	ra, 0(sp)	! line 1665
	addi	sp, sp, 104	! line 1665
	lw	t0, -96(sp)	! line 1651
	lw	t1, 472(t0)	! line 1651
	lw	t1, 0(t1)	! line 1651
	flw	f0, 0(t1)	! line 81
	lw	t2, -92(sp)	! line 81
	flw	f1, 0(t2)	! line 81
	fmul	f0, f0, f1	! line 81
	flw	f1, 4(t1)	! line 81
	flw	f2, 4(t2)	! line 81
	fmul	f1, f1, f2	! line 81
	fadd	f0, f0, f1	! line 81
	flw	f1, 8(t1)	! line 81
	flw	f2, 8(t2)	! line 81
	fmul	f1, f1, f2	! line 81
	fadd	f0, f0, f1	! line 1651
	fisneg	t1, f0	! line 1654
	bne	t1, zero, beq_else.20831	! line 1654-1657
	lw	t1, 472(t0)	! line 1657
	la	tmp, l.15476
	flw	f1, 0(tmp)	! line 1657
	finv	f1, f1	! line 1657
	fmul	f0, f0, f1	! line 1657
	lw	t6, -4(sp)	! line 1657
	mv	t0, t1	! line 1657
	subi	sp, sp, 104	! line 1657
	sw	ra, 0(sp)	! line 1657
	lw	tmp, 0(t6)	! line 1657
	jalr	ra, tmp, 0	! line 1657
	lw	ra, 0(sp)	! line 1657
	addi	sp, sp, 104	! line 1657
	jal	%zero, beq_cont.20832	! line 1654-1657
beq_else.20831:
	lw	t1, 476(t0)	! line 1655
	la	tmp, l.15454
	flw	f1, 0(tmp)	! line 1655
	finv	f1, f1	! line 1655
	fmul	f0, f0, f1	! line 1655
	lw	t6, -4(sp)	! line 1655
	mv	t0, t1	! line 1655
	subi	sp, sp, 104	! line 1655
	sw	ra, 0(sp)	! line 1655
	lw	tmp, 0(t6)	! line 1655
	jalr	ra, tmp, 0	! line 1655
	lw	ra, 0(sp)	! line 1655
	addi	sp, sp, 104	! line 1655
beq_cont.20832:
	li	t3, 116	! line 1659
	lw	t0, -96(sp)	! line 1870-1873
	lw	t1, -92(sp)	! line 1870-1873
	lw	t2, -88(sp)	! line 1870-1873
	lw	t6, -32(sp)	! line 1870-1873
	subi	sp, sp, 104	! line 1870-1873
	sw	ra, 0(sp)	! line 1870-1873
	lw	tmp, 0(t6)	! line 1870-1873
	jalr	ra, tmp, 0	! line 1870-1873
	lw	ra, 0(sp)	! line 1870-1873
	addi	sp, sp, 104	! line 1870-1873
	lw	t0, -84(sp)	! line 1874-1875
	lw	t1, 20(t0)	! line 1874-1875
	lw	t1, 0(t1)	! line 1875
	lw	t2, -60(sp)	! line 61
	flw	f0, 0(t2)	! line 61
	fsw	f0, 0(t1)	! line 61
	flw	f0, 4(t2)	! line 62
	fsw	f0, 4(t1)	! line 62
	flw	f0, 8(t2)	! line 63
	fsw	f0, 8(t1)	! line 63
beq_cont.20830:
	li	t1, 1	! line 1877
	lw	t0, -84(sp)	! line 1877
	lw	t6, -24(sp)	! line 1877
	subi	sp, sp, 104	! line 1877
	sw	ra, 0(sp)	! line 1877
	lw	tmp, 0(t6)	! line 1877
	jalr	ra, tmp, 0	! line 1877
	lw	ra, 0(sp)	! line 1877
	addi	sp, sp, 104	! line 1877
	jal	%zero, bge_cont.20828	! line 1901
bge_else.20827:
bge_cont.20828:
	lw	t0, -68(sp)	! line 1903
	subi	t1, t0, 1	! line 1903
	lw	t0, -16(sp)	! line 32
	addi	t0, t0, 1	! line 32
	li	t2, 5	! line 33
	blt	t0, t2, bge_else.20833	! line 1903
	subi	t2, t0, 5	! line 33
	jal	%zero, bge_cont.20834	! line 1903
bge_else.20833:
	mv	t2, t0	! line 33
bge_cont.20834:
	flw	f0, -52(sp)	! line 1903
	flw	f1, -48(sp)	! line 1903
	flw	f2, -44(sp)	! line 1903
	lw	t0, -36(sp)	! line 1903
	lw	t6, -40(sp)	! line 1903
	lw	tmp, 0(t6)	! line 1903
	jalr	%zero, tmp, 0	! line 1903
bge_else.20826:
	ret
scan_pixel.2941:
	lw	s0, 28(t6)	! line 0
	lw	s1, 24(t6)	! line 0
	lw	s2, 20(t6)	! line 0
	sw	s0, -4(sp)	! line 0
	lw	s0, 16(t6)	! line 0
	sw	t5, -8(sp)	! line 0
	lw	t5, 12(t6)	! line 0
	sw	s1, -12(sp)	! line 0
	lw	s1, 8(t6)	! line 0
	sw	t6, -16(sp)	! line 0
	lw	t6, 4(t6)	! line 0
	sw	s1, -20(sp)	! line 1924
	lw	s1, 0(s0)	! line 1924
	blt	t0, s1, bge_else.20836	! line 1924-1939
	ret
bge_else.20836:
	slli	s1, t0, 2	! line 1927
	add	s1, t3, s1	! line 1927
	lw	s1, 0(s1)	! line 1927
	lw	s1, 0(s1)	! line 1927
	flw	f0, 0(s1)	! line 61
	fsw	f0, 0(s2)	! line 61
	flw	f0, 4(s1)	! line 62
	fsw	f0, 4(s2)	! line 62
	flw	f0, 8(s1)	! line 63
	fsw	f0, 8(s2)	! line 1927
	lw	s1, 4(s0)	! line 1751
	sw	s2, -24(sp)	! line 1751
	addi	s2, t1, 1	! line 1751
	blt	s2, s1, bge_else.20838	! line 1930
	li	s1, 0	! line 1759
	jal	%zero, bge_cont.20839	! line 1930
bge_else.20838:
	blt	zero, t1, bge_else.20840	! line 1752-1758
	li	s1, 0	! line 1758
	jal	%zero, bge_cont.20841	! line 1752-1758
bge_else.20840:
	lw	s1, 0(s0)	! line 1753
	addi	s2, t0, 1	! line 1753
	blt	s2, s1, bge_else.20842	! line 1753-1757
	li	s1, 0	! line 1757
	jal	%zero, bge_cont.20843	! line 1753-1757
bge_else.20842:
	blt	zero, t0, bge_else.20844	! line 1754-1756
	li	s1, 0	! line 1756
	jal	%zero, bge_cont.20845	! line 1754-1756
bge_else.20844:
	li	s1, 1	! line 1755
bge_cont.20845:
bge_cont.20843:
bge_cont.20841:
bge_cont.20839:
	sw	t4, -28(sp)	! line 1930-1933
	sw	t2, -32(sp)	! line 1930-1933
	sw	t5, -36(sp)	! line 1930-1933
	sw	t1, -40(sp)	! line 1930-1933
	sw	t3, -44(sp)	! line 1930-1933
	sw	s0, -48(sp)	! line 1930-1933
	sw	t0, -52(sp)	! line 1930-1933
	bne	s1, zero, beq_else.20846	! line 1930-1933
	slli	s1, t0, 2	! line 1933
	add	s1, t3, s1	! line 1933
	lw	s1, 0(s1)	! line 1933
	lw	s2, 8(s1)	! line 1933
	lw	s2, 0(s2)	! line 1739
	blt	s2, zero, bge_else.20848	! line 1739-1745
	lw	s2, 12(s1)	! line 1740-1744
	lw	s2, 0(s2)	! line 1741
	sw	s1, -56(sp)	! line 1741-1743
	bne	s2, zero, beq_else.20850	! line 1741-1743
	jal	%zero, beq_cont.20851	! line 1741-1743
beq_else.20850:
	mv	t1, zero	! line 1742
	mv	t0, s1	! line 1742
	subi	sp, sp, 64	! line 1742
	sw	ra, 0(sp)	! line 1742
	lw	tmp, 0(t6)	! line 1742
	jalr	ra, tmp, 0	! line 1742
	lw	ra, 0(sp)	! line 1742
	addi	sp, sp, 64	! line 1742
beq_cont.20851:
	li	t1, 1	! line 1744
	lw	t0, -56(sp)	! line 1744
	lw	t6, -36(sp)	! line 1744
	subi	sp, sp, 64	! line 1744
	sw	ra, 0(sp)	! line 1744
	lw	tmp, 0(t6)	! line 1744
	jalr	ra, tmp, 0	! line 1744
	lw	ra, 0(sp)	! line 1744
	addi	sp, sp, 64	! line 1744
	jal	%zero, bge_cont.20849	! line 1739-1745
bge_else.20848:
bge_cont.20849:
	jal	%zero, beq_cont.20847	! line 1930-1933
beq_else.20846:
	slli	t6, t0, 2	! line 1785
	add	t6, t3, t6	! line 1785
	lw	t6, 0(t6)	! line 1785
	lw	s1, 8(t6)	! line 1786-1805
	lw	s1, 0(s1)	! line 1789
	blt	s1, zero, bge_else.20852	! line 1789-1804
	lw	s1, 8(t6)	! line 1791-1803
	lw	s1, 0(s1)	! line 1769
	slli	s2, t0, 2	! line 1771
	add	s2, t2, s2	! line 1771
	lw	s2, 0(s2)	! line 1771
	lw	s2, 8(s2)	! line 1771
	lw	s2, 0(s2)	! line 1771
	bne	s2, s1, beq_else.20854	! line 1791
	slli	s2, t0, 2	! line 1772
	add	s2, t4, s2	! line 1772
	lw	s2, 0(s2)	! line 1772
	lw	s2, 8(s2)	! line 1772
	lw	s2, 0(s2)	! line 1772
	bne	s2, s1, beq_else.20856	! line 1772-1778
	subi	s2, t0, 1	! line 1773
	slli	s2, s2, 2	! line 1773
	add	s2, t3, s2	! line 1773
	lw	s2, 0(s2)	! line 1773
	lw	s2, 8(s2)	! line 1773
	lw	s2, 0(s2)	! line 1773
	bne	s2, s1, beq_else.20858	! line 1773-1777
	addi	s2, t0, 1	! line 1774
	slli	s2, s2, 2	! line 1774
	add	s2, t3, s2	! line 1774
	lw	s2, 0(s2)	! line 1774
	lw	s2, 8(s2)	! line 1774
	lw	s2, 0(s2)	! line 1774
	bne	s2, s1, beq_else.20860	! line 1774-1776
	li	s1, 1	! line 1775
	jal	%zero, beq_cont.20861	! line 1774-1776
beq_else.20860:
	li	s1, 0	! line 1776
beq_cont.20861:
	jal	%zero, beq_cont.20859	! line 1773-1777
beq_else.20858:
	li	s1, 0	! line 1777
beq_cont.20859:
	jal	%zero, beq_cont.20857	! line 1772-1778
beq_else.20856:
	li	s1, 0	! line 1778
beq_cont.20857:
	jal	%zero, beq_cont.20855	! line 1791
beq_else.20854:
	li	s1, 0	! line 1779
beq_cont.20855:
	bne	s1, zero, beq_else.20862	! line 1791-1803
	mv	t1, zero	! line 1803
	mv	t0, t6	! line 1803
	mv	t6, t5	! line 1803
	subi	sp, sp, 64	! line 1803
	sw	ra, 0(sp)	! line 1803
	lw	tmp, 0(t6)	! line 1803
	jalr	ra, tmp, 0	! line 1803
	lw	ra, 0(sp)	! line 1803
	addi	sp, sp, 64	! line 1803
	jal	%zero, beq_cont.20863	! line 1791-1803
beq_else.20862:
	lw	t6, 12(t6)	! line 1794-1800
	lw	t6, 0(t6)	! line 1795
	bne	t6, zero, beq_else.20864	! line 1795-1797
	jal	%zero, beq_cont.20865	! line 1795-1797
beq_else.20864:
	lw	t6, -20(sp)	! line 1796
	mv	t1, t2	! line 1796
	mv	t2, t3	! line 1796
	mv	t3, t4	! line 1796
	mv	t4, zero	! line 1796
	subi	sp, sp, 64	! line 1796
	sw	ra, 0(sp)	! line 1796
	lw	tmp, 0(t6)	! line 1796
	jalr	ra, tmp, 0	! line 1796
	lw	ra, 0(sp)	! line 1796
	addi	sp, sp, 64	! line 1796
beq_cont.20865:
	li	t5, 1	! line 1800
	lw	t0, -52(sp)	! line 1800
	lw	t1, -40(sp)	! line 1800
	lw	t2, -32(sp)	! line 1800
	lw	t3, -44(sp)	! line 1800
	lw	t4, -28(sp)	! line 1800
	lw	t6, -12(sp)	! line 1800
	subi	sp, sp, 64	! line 1800
	sw	ra, 0(sp)	! line 1800
	lw	tmp, 0(t6)	! line 1800
	jalr	ra, tmp, 0	! line 1800
	lw	ra, 0(sp)	! line 1800
	addi	sp, sp, 64	! line 1800
beq_cont.20863:
	jal	%zero, bge_cont.20853	! line 1789-1804
bge_else.20852:
bge_cont.20853:
beq_cont.20847:
	li	t0, 3	! line 1836
	lw	t1, -8(sp)	! line 1936
	bne	t1, t0, beq_else.20866	! line 1936
	lw	t0, -24(sp)	! line 1837
	flw	f0, 0(t0)	! line 1837
	ftoi	t2, f0	! line 1824
	li	t3, 255	! line 1825
	blt	t3, t2, bge_else.20868	! line 1825
	blt	t2, zero, bge_else.20870	! line 1825
	jal	%zero, bge_cont.20871	! line 1825
bge_else.20870:
	li	t2, 0	! line 1825
bge_cont.20871:
	jal	%zero, bge_cont.20869	! line 1825
bge_else.20868:
	li	t2, 255	! line 1825
bge_cont.20869:
	mv	tmp, ra	! line 1837
	mv	t0, t2	! line 1837
	subi	sp, sp, 64	! line 1837
	sw	ra, 0(sp)	! line 1837
	jal	ra, print_int.2506	! line 1837
	lw	ra, 0(sp)	! line 1837
	addi	sp, sp, 64	! line 1837
	li	t0, 32	! line 1838
	print_char t0	! line 1838
	lw	t0, -24(sp)	! line 1839
	flw	f0, 4(t0)	! line 1839
	ftoi	t1, f0	! line 1824
	li	t2, 255	! line 1825
	blt	t2, t1, bge_else.20872	! line 1825
	blt	t1, zero, bge_else.20874	! line 1825
	jal	%zero, bge_cont.20875	! line 1825
bge_else.20874:
	li	t1, 0	! line 1825
bge_cont.20875:
	jal	%zero, bge_cont.20873	! line 1825
bge_else.20872:
	li	t1, 255	! line 1825
bge_cont.20873:
	mv	tmp, ra	! line 1839
	mv	t0, t1	! line 1839
	subi	sp, sp, 64	! line 1839
	sw	ra, 0(sp)	! line 1839
	jal	ra, print_int.2506	! line 1839
	lw	ra, 0(sp)	! line 1839
	addi	sp, sp, 64	! line 1839
	li	t0, 32	! line 1840
	print_char t0	! line 1840
	lw	t0, -24(sp)	! line 1841
	flw	f0, 8(t0)	! line 1841
	ftoi	t1, f0	! line 1824
	li	t2, 255	! line 1825
	blt	t2, t1, bge_else.20876	! line 1825
	blt	t1, zero, bge_else.20878	! line 1825
	jal	%zero, bge_cont.20879	! line 1825
bge_else.20878:
	li	t1, 0	! line 1825
bge_cont.20879:
	jal	%zero, bge_cont.20877	! line 1825
bge_else.20876:
	li	t1, 255	! line 1825
bge_cont.20877:
	mv	tmp, ra	! line 1841
	mv	t0, t1	! line 1841
	subi	sp, sp, 64	! line 1841
	sw	ra, 0(sp)	! line 1841
	jal	ra, print_int.2506	! line 1841
	lw	ra, 0(sp)	! line 1841
	addi	sp, sp, 64	! line 1841
	li	t0, 10	! line 1842
	print_char t0	! line 1842
	jal	%zero, beq_cont.20867	! line 1936
beq_else.20866:
	lw	t0, -24(sp)	! line 1844
	flw	f0, 0(t0)	! line 1844
	ftoi	t2, f0	! line 1830
	li	t3, 255	! line 1831
	blt	t3, t2, bge_else.20880	! line 1831
	blt	t2, zero, bge_else.20882	! line 1831
	jal	%zero, bge_cont.20883	! line 1831
bge_else.20882:
	li	t2, 0	! line 1831
bge_cont.20883:
	jal	%zero, bge_cont.20881	! line 1831
bge_else.20880:
	li	t2, 255	! line 1831
bge_cont.20881:
	print_char t2	! line 1844
	flw	f0, 4(t0)	! line 1845
	ftoi	t2, f0	! line 1830
	li	t3, 255	! line 1831
	blt	t3, t2, bge_else.20884	! line 1831
	blt	t2, zero, bge_else.20886	! line 1831
	jal	%zero, bge_cont.20887	! line 1831
bge_else.20886:
	li	t2, 0	! line 1831
bge_cont.20887:
	jal	%zero, bge_cont.20885	! line 1831
bge_else.20884:
	li	t2, 255	! line 1831
bge_cont.20885:
	print_char t2	! line 1845
	flw	f0, 8(t0)	! line 1846
	ftoi	t2, f0	! line 1830
	li	t3, 255	! line 1831
	blt	t3, t2, bge_else.20888	! line 1831
	blt	t2, zero, bge_else.20890	! line 1831
	jal	%zero, bge_cont.20891	! line 1831
bge_else.20890:
	li	t2, 0	! line 1831
bge_cont.20891:
	jal	%zero, bge_cont.20889	! line 1831
bge_else.20888:
	li	t2, 255	! line 1831
bge_cont.20889:
	print_char t2	! line 1832
beq_cont.20867:
	lw	t0, -52(sp)	! line 1938
	addi	t0, t0, 1	! line 1938
	lw	t1, -48(sp)	! line 1924
	lw	t2, 0(t1)	! line 1924
	blt	t0, t2, bge_else.20892	! line 1924-1939
	ret
bge_else.20892:
	slli	t2, t0, 2	! line 1927
	lw	t3, -44(sp)	! line 1927
	add	t2, t3, t2	! line 1927
	lw	t2, 0(t2)	! line 1927
	lw	t2, 0(t2)	! line 1927
	flw	f0, 0(t2)	! line 61
	lw	t4, -24(sp)	! line 61
	fsw	f0, 0(t4)	! line 61
	flw	f0, 4(t2)	! line 62
	fsw	f0, 4(t4)	! line 62
	flw	f0, 8(t2)	! line 63
	fsw	f0, 8(t4)	! line 1927
	lw	t2, 4(t1)	! line 1751
	lw	t4, -40(sp)	! line 1751
	addi	t5, t4, 1	! line 1751
	blt	t5, t2, bge_else.20894	! line 1930
	li	t1, 0	! line 1759
	jal	%zero, bge_cont.20895	! line 1930
bge_else.20894:
	blt	zero, t4, bge_else.20896	! line 1752-1758
	li	t1, 0	! line 1758
	jal	%zero, bge_cont.20897	! line 1752-1758
bge_else.20896:
	lw	t1, 0(t1)	! line 1753
	addi	t2, t0, 1	! line 1753
	blt	t2, t1, bge_else.20898	! line 1753-1757
	li	t1, 0	! line 1757
	jal	%zero, bge_cont.20899	! line 1753-1757
bge_else.20898:
	blt	zero, t0, bge_else.20900	! line 1754-1756
	li	t1, 0	! line 1756
	jal	%zero, bge_cont.20901	! line 1754-1756
bge_else.20900:
	li	t1, 1	! line 1755
bge_cont.20901:
bge_cont.20899:
bge_cont.20897:
bge_cont.20895:
	sw	t0, -60(sp)	! line 1930-1933
	bne	t1, zero, beq_else.20902	! line 1930-1933
	slli	t1, t0, 2	! line 1933
	add	t1, t3, t1	! line 1933
	lw	t1, 0(t1)	! line 1933
	lw	t6, -36(sp)	! line 1933
	mv	t0, t1	! line 1933
	mv	t1, zero	! line 1933
	subi	sp, sp, 64	! line 1933
	sw	ra, 0(sp)	! line 1933
	lw	tmp, 0(t6)	! line 1933
	jalr	ra, tmp, 0	! line 1933
	lw	ra, 0(sp)	! line 1933
	addi	sp, sp, 64	! line 1933
	jal	%zero, beq_cont.20903	! line 1930-1933
beq_else.20902:
	lw	t2, -32(sp)	! line 1931
	lw	t1, -28(sp)	! line 1931
	lw	t6, -12(sp)	! line 1931
	mv	t5, zero	! line 1931
	mv	t5, t4	! line 1931
	mv	t4, t1	! line 1931
	mv	t1, t5	! line 1931
	subi	sp, sp, 64	! line 1931
	sw	ra, 0(sp)	! line 1931
	lw	tmp, 0(t6)	! line 1931
	jalr	ra, tmp, 0	! line 1931
	lw	ra, 0(sp)	! line 1931
	addi	sp, sp, 64	! line 1931
beq_cont.20903:
	lw	t0, -8(sp)	! line 1936
	lw	t6, -4(sp)	! line 1936
	subi	sp, sp, 64	! line 1936
	sw	ra, 0(sp)	! line 1936
	lw	tmp, 0(t6)	! line 1936
	jalr	ra, tmp, 0	! line 1936
	lw	ra, 0(sp)	! line 1936
	addi	sp, sp, 64	! line 1936
	lw	t0, -60(sp)	! line 1938
	addi	t0, t0, 1	! line 1938
	lw	t1, -40(sp)	! line 1938
	lw	t2, -32(sp)	! line 1938
	lw	t3, -44(sp)	! line 1938
	lw	t4, -28(sp)	! line 1938
	lw	t5, -8(sp)	! line 1938
	lw	t6, -16(sp)	! line 1938
	lw	tmp, 0(t6)	! line 1938
	jalr	%zero, tmp, 0	! line 1938
scan_line.2948:
	lw	s0, 44(t6)	! line 0
	lw	s1, 40(t6)	! line 0
	lw	s2, 36(t6)	! line 0
	sw	t5, -4(sp)	! line 0
	lw	t5, 32(t6)	! line 0
	sw	s0, -8(sp)	! line 0
	lw	s0, 28(t6)	! line 0
	sw	s0, -12(sp)	! line 0
	lw	s0, 24(t6)	! line 0
	sw	t1, -16(sp)	! line 0
	lw	t1, 20(t6)	! line 0
	sw	s1, -20(sp)	! line 0
	lw	s1, 16(t6)	! line 0
	sw	t1, -24(sp)	! line 0
	lw	t1, 12(t6)	! line 0
	sw	t2, -28(sp)	! line 0
	lw	t2, 8(t6)	! line 0
	sw	t6, -32(sp)	! line 0
	lw	t6, 4(t6)	! line 0
	sw	t6, -36(sp)	! line 1945
	lw	t6, 4(t1)	! line 1945
	blt	t0, t6, bge_else.20904	! line 1945-1952
	ret
bge_else.20904:
	subi	t6, t6, 1	! line 1947
	sw	s1, -40(sp)	! line 1947-1949
	sw	s2, -44(sp)	! line 1947-1949
	sw	t5, -48(sp)	! line 1947-1949
	sw	t2, -52(sp)	! line 1947-1949
	sw	s0, -56(sp)	! line 1947-1949
	sw	t4, -60(sp)	! line 1947-1949
	sw	t3, -64(sp)	! line 1947-1949
	sw	t0, -68(sp)	! line 1947-1949
	sw	t1, -72(sp)	! line 1947-1949
	blt	t0, t6, bge_else.20906	! line 1947-1949
	jal	%zero, bge_cont.20907	! line 1947-1949
bge_else.20906:
	addi	t6, t0, 1	! line 1948
	flw	f0, 0(s0)	! line 1910
	lw	t2, 4(t2)	! line 1910
	sub	t2, t6, t2	! line 1910
	itof	f1, t2	! line 1910
	fmul	f0, f0, f1	! line 1910
	flw	f1, 0(t5)	! line 1913
	fmul	f1, f1, f0	! line 1913
	flw	f2, 0(s2)	! line 1913
	fadd	f1, f1, f2	! line 1913
	flw	f2, 4(t5)	! line 1914
	fmul	f2, f2, f0	! line 1914
	flw	f3, 4(s2)	! line 1914
	fadd	f2, f2, f3	! line 1914
	flw	f3, 8(t5)	! line 1915
	fmul	f0, f3, f0	! line 1915
	flw	f3, 8(s2)	! line 1915
	fadd	f0, f0, f3	! line 1915
	lw	t2, 0(t1)	! line 1916
	subi	t2, t2, 1	! line 1916
	mv	t1, t2	! line 1916
	mv	t0, t3	! line 1916
	mv	t6, s1	! line 1916
	mv	t2, t4	! line 1916
	fmv	f7, f2	! line 1916
	fmv	f2, f0	! line 1916
	fmv	f0, f1	! line 1916
	fmv	f1, f7	! line 1916
	subi	sp, sp, 80	! line 1916
	sw	ra, 0(sp)	! line 1916
	lw	tmp, 0(t6)	! line 1916
	jalr	ra, tmp, 0	! line 1916
	lw	ra, 0(sp)	! line 1916
	addi	sp, sp, 80	! line 1916
bge_cont.20907:
	lw	t0, -72(sp)	! line 1924
	lw	t1, 0(t0)	! line 1924
	blt	zero, t1, bge_else.20908	! line 1950
	jal	%zero, bge_cont.20909	! line 1950
bge_else.20908:
	lw	t3, -28(sp)	! line 1927
	lw	t1, 0(t3)	! line 1927
	lw	t1, 0(t1)	! line 1927
	flw	f0, 0(t1)	! line 61
	lw	t2, -24(sp)	! line 61
	fsw	f0, 0(t2)	! line 61
	flw	f0, 4(t1)	! line 62
	fsw	f0, 4(t2)	! line 62
	flw	f0, 8(t1)	! line 63
	fsw	f0, 8(t2)	! line 1927
	li	t1, 1	! line 1751
	lw	t2, 4(t0)	! line 1751
	lw	t4, -68(sp)	! line 1751
	addi	t5, t4, 1	! line 1751
	blt	t5, t2, bge_else.20910	! line 1930
	li	t1, 0	! line 1759
	jal	%zero, bge_cont.20911	! line 1930
bge_else.20910:
	blt	zero, t4, bge_else.20912	! line 1752-1758
	li	t1, 0	! line 1758
	jal	%zero, bge_cont.20913	! line 1752-1758
bge_else.20912:
	lw	t2, 0(t0)	! line 1753
	blt	t1, t2, bge_else.20914	! line 1753-1757
	li	t1, 0	! line 1757
	jal	%zero, bge_cont.20915	! line 1753-1757
bge_else.20914:
	li	t1, 0	! line 1754-1756
bge_cont.20915:
bge_cont.20913:
bge_cont.20911:
	bne	t1, zero, beq_else.20916	! line 1930-1933
	lw	t1, 0(t3)	! line 1933
	lw	t6, -36(sp)	! line 1933
	mv	t0, t1	! line 1933
	mv	t1, zero	! line 1933
	subi	sp, sp, 80	! line 1933
	sw	ra, 0(sp)	! line 1933
	lw	tmp, 0(t6)	! line 1933
	jalr	ra, tmp, 0	! line 1933
	lw	ra, 0(sp)	! line 1933
	addi	sp, sp, 80	! line 1933
	jal	%zero, beq_cont.20917	! line 1930-1933
beq_else.20916:
	lw	t2, -16(sp)	! line 1931
	lw	t1, -64(sp)	! line 1931
	lw	t6, -20(sp)	! line 1931
	mv	t5, zero	! line 1931
	mv	t0, zero	! line 1931
	mv	t5, t4	! line 1931
	mv	t4, t1	! line 1931
	mv	t1, t5	! line 1931
	subi	sp, sp, 80	! line 1931
	sw	ra, 0(sp)	! line 1931
	lw	tmp, 0(t6)	! line 1931
	jalr	ra, tmp, 0	! line 1931
	lw	ra, 0(sp)	! line 1931
	addi	sp, sp, 80	! line 1931
beq_cont.20917:
	lw	t0, -4(sp)	! line 1936
	lw	t6, -8(sp)	! line 1936
	subi	sp, sp, 80	! line 1936
	sw	ra, 0(sp)	! line 1936
	lw	tmp, 0(t6)	! line 1936
	jalr	ra, tmp, 0	! line 1936
	lw	ra, 0(sp)	! line 1936
	addi	sp, sp, 80	! line 1936
	li	t0, 1	! line 1938
	lw	t1, -68(sp)	! line 1938
	lw	t2, -16(sp)	! line 1938
	lw	t3, -28(sp)	! line 1938
	lw	t4, -64(sp)	! line 1938
	lw	t5, -4(sp)	! line 1938
	lw	t6, -12(sp)	! line 1938
	subi	sp, sp, 80	! line 1938
	sw	ra, 0(sp)	! line 1938
	lw	tmp, 0(t6)	! line 1938
	jalr	ra, tmp, 0	! line 1938
	lw	ra, 0(sp)	! line 1938
	addi	sp, sp, 80	! line 1938
bge_cont.20909:
	lw	t0, -68(sp)	! line 1951
	addi	t1, t0, 1	! line 1951
	lw	t0, -60(sp)	! line 32
	addi	t0, t0, 2	! line 32
	li	t2, 5	! line 33
	blt	t0, t2, bge_else.20918	! line 1951
	subi	t2, t0, 5	! line 33
	jal	%zero, bge_cont.20919	! line 1951
bge_else.20918:
	mv	t2, t0	! line 33
bge_cont.20919:
	lw	t0, -72(sp)	! line 1945
	lw	t3, 4(t0)	! line 1945
	blt	t1, t3, bge_else.20920	! line 1945-1952
	ret
bge_else.20920:
	subi	t3, t3, 1	! line 1947
	sw	t2, -76(sp)	! line 1947-1949
	sw	t1, -80(sp)	! line 1947-1949
	blt	t1, t3, bge_else.20922	! line 1947-1949
	jal	%zero, bge_cont.20923	! line 1947-1949
bge_else.20922:
	addi	t3, t1, 1	! line 1948
	lw	t4, -56(sp)	! line 1910
	flw	f0, 0(t4)	! line 1910
	lw	t4, -52(sp)	! line 1910
	lw	t4, 4(t4)	! line 1910
	sub	t3, t3, t4	! line 1910
	itof	f1, t3	! line 1910
	fmul	f0, f0, f1	! line 1910
	lw	t3, -48(sp)	! line 1913
	flw	f1, 0(t3)	! line 1913
	fmul	f1, f1, f0	! line 1913
	lw	t4, -44(sp)	! line 1913
	flw	f2, 0(t4)	! line 1913
	fadd	f1, f1, f2	! line 1913
	flw	f2, 4(t3)	! line 1914
	fmul	f2, f2, f0	! line 1914
	flw	f3, 4(t4)	! line 1914
	fadd	f2, f2, f3	! line 1914
	flw	f3, 8(t3)	! line 1915
	fmul	f0, f3, f0	! line 1915
	flw	f3, 8(t4)	! line 1915
	fadd	f0, f0, f3	! line 1915
	lw	t0, 0(t0)	! line 1916
	subi	t0, t0, 1	! line 1916
	lw	t3, -16(sp)	! line 1916
	lw	t6, -40(sp)	! line 1916
	mv	t1, t0	! line 1916
	mv	t0, t3	! line 1916
	fmv	f7, f2	! line 1916
	fmv	f2, f0	! line 1916
	fmv	f0, f1	! line 1916
	fmv	f1, f7	! line 1916
	subi	sp, sp, 88	! line 1916
	sw	ra, 0(sp)	! line 1916
	lw	tmp, 0(t6)	! line 1916
	jalr	ra, tmp, 0	! line 1916
	lw	ra, 0(sp)	! line 1916
	addi	sp, sp, 88	! line 1916
bge_cont.20923:
	lw	t1, -80(sp)	! line 1950
	lw	t2, -28(sp)	! line 1950
	lw	t3, -64(sp)	! line 1950
	lw	t4, -16(sp)	! line 1950
	lw	t5, -4(sp)	! line 1950
	lw	t6, -12(sp)	! line 1950
	mv	t0, zero	! line 1950
	subi	sp, sp, 88	! line 1950
	sw	ra, 0(sp)	! line 1950
	lw	tmp, 0(t6)	! line 1950
	jalr	ra, tmp, 0	! line 1950
	lw	ra, 0(sp)	! line 1950
	addi	sp, sp, 88	! line 1950
	lw	t0, -80(sp)	! line 1951
	addi	t0, t0, 1	! line 1951
	lw	t1, -76(sp)	! line 32
	addi	t1, t1, 2	! line 32
	li	t2, 5	! line 33
	blt	t1, t2, bge_else.20924	! line 1951
	subi	t4, t1, 5	! line 33
	jal	%zero, bge_cont.20925	! line 1951
bge_else.20924:
	mv	t4, t1	! line 33
bge_cont.20925:
	lw	t1, -64(sp)	! line 1951
	lw	t2, -16(sp)	! line 1951
	lw	t3, -28(sp)	! line 1951
	lw	t5, -4(sp)	! line 1951
	lw	t6, -32(sp)	! line 1951
	lw	tmp, 0(t6)	! line 1951
	jalr	%zero, tmp, 0	! line 1951
init_line_elements.2959:
	blt	t1, zero, bge_else.20926	! line 1985-1989
	li	t2, 3	! line 1972
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1972
	sw	t0, -4(sp)	! line 1972
	sw	t1, -8(sp)	! line 1972
	mv	tmp, ra	! line 1972
	mv	t0, t2	! line 1972
	subi	sp, sp, 16	! line 1972
	sw	ra, 0(sp)	! line 1972
	jal	ra, min_caml_create_float_array	! line 1972
	lw	ra, 0(sp)	! line 1972
	addi	sp, sp, 16	! line 1972
	li	t1, 3	! line 1960
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1960
	sw	t0, -12(sp)	! line 1960
	mv	tmp, ra	! line 1960
	mv	t0, t1	! line 1960
	subi	sp, sp, 16	! line 1960
	sw	ra, 0(sp)	! line 1960
	jal	ra, min_caml_create_float_array	! line 1960
	lw	ra, 0(sp)	! line 1960
	addi	sp, sp, 16	! line 1960
	mv	t1, t0	! line 1960
	li	t0, 5	! line 1961
	mv	tmp, ra	! line 1961
	subi	sp, sp, 16	! line 1961
	sw	ra, 0(sp)	! line 1961
	jal	ra, min_caml_create_array	! line 1961
	lw	ra, 0(sp)	! line 1961
	addi	sp, sp, 16	! line 1961
	li	t1, 3	! line 1962
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1962
	sw	t0, -16(sp)	! line 1962
	mv	tmp, ra	! line 1962
	mv	t0, t1	! line 1962
	subi	sp, sp, 24	! line 1962
	sw	ra, 0(sp)	! line 1962
	jal	ra, min_caml_create_float_array	! line 1962
	lw	ra, 0(sp)	! line 1962
	addi	sp, sp, 24	! line 1962
	lw	t1, -16(sp)	! line 1962
	sw	t0, 4(t1)	! line 1962
	li	t0, 3	! line 1963
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1963
	mv	tmp, ra	! line 1963
	subi	sp, sp, 24	! line 1963
	sw	ra, 0(sp)	! line 1963
	jal	ra, min_caml_create_float_array	! line 1963
	lw	ra, 0(sp)	! line 1963
	addi	sp, sp, 24	! line 1963
	lw	t1, -16(sp)	! line 1963
	sw	t0, 8(t1)	! line 1963
	li	t0, 3	! line 1964
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1964
	mv	tmp, ra	! line 1964
	subi	sp, sp, 24	! line 1964
	sw	ra, 0(sp)	! line 1964
	jal	ra, min_caml_create_float_array	! line 1964
	lw	ra, 0(sp)	! line 1964
	addi	sp, sp, 24	! line 1964
	lw	t1, -16(sp)	! line 1964
	sw	t0, 12(t1)	! line 1964
	li	t0, 3	! line 1965
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1965
	mv	tmp, ra	! line 1965
	subi	sp, sp, 24	! line 1965
	sw	ra, 0(sp)	! line 1965
	jal	ra, min_caml_create_float_array	! line 1965
	lw	ra, 0(sp)	! line 1965
	addi	sp, sp, 24	! line 1965
	lw	t1, -16(sp)	! line 1965
	sw	t0, 16(t1)	! line 1965
	li	t0, 5	! line 1974
	mv	tmp, ra	! line 1974
	mv	t1, zero	! line 1974
	subi	sp, sp, 24	! line 1974
	sw	ra, 0(sp)	! line 1974
	jal	ra, min_caml_create_array	! line 1974
	lw	ra, 0(sp)	! line 1974
	addi	sp, sp, 24	! line 1974
	li	t1, 5	! line 1975
	sw	t0, -20(sp)	! line 1975
	mv	tmp, ra	! line 1975
	mv	t0, t1	! line 1975
	mv	t1, zero	! line 1975
	subi	sp, sp, 24	! line 1975
	sw	ra, 0(sp)	! line 1975
	jal	ra, min_caml_create_array	! line 1975
	lw	ra, 0(sp)	! line 1975
	addi	sp, sp, 24	! line 1975
	li	t1, 3	! line 1960
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1960
	sw	t0, -24(sp)	! line 1960
	mv	tmp, ra	! line 1960
	mv	t0, t1	! line 1960
	subi	sp, sp, 32	! line 1960
	sw	ra, 0(sp)	! line 1960
	jal	ra, min_caml_create_float_array	! line 1960
	lw	ra, 0(sp)	! line 1960
	addi	sp, sp, 32	! line 1960
	mv	t1, t0	! line 1960
	li	t0, 5	! line 1961
	mv	tmp, ra	! line 1961
	subi	sp, sp, 32	! line 1961
	sw	ra, 0(sp)	! line 1961
	jal	ra, min_caml_create_array	! line 1961
	lw	ra, 0(sp)	! line 1961
	addi	sp, sp, 32	! line 1961
	li	t1, 3	! line 1962
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1962
	sw	t0, -28(sp)	! line 1962
	mv	tmp, ra	! line 1962
	mv	t0, t1	! line 1962
	subi	sp, sp, 32	! line 1962
	sw	ra, 0(sp)	! line 1962
	jal	ra, min_caml_create_float_array	! line 1962
	lw	ra, 0(sp)	! line 1962
	addi	sp, sp, 32	! line 1962
	lw	t1, -28(sp)	! line 1962
	sw	t0, 4(t1)	! line 1962
	li	t0, 3	! line 1963
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1963
	mv	tmp, ra	! line 1963
	subi	sp, sp, 32	! line 1963
	sw	ra, 0(sp)	! line 1963
	jal	ra, min_caml_create_float_array	! line 1963
	lw	ra, 0(sp)	! line 1963
	addi	sp, sp, 32	! line 1963
	lw	t1, -28(sp)	! line 1963
	sw	t0, 8(t1)	! line 1963
	li	t0, 3	! line 1964
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1964
	mv	tmp, ra	! line 1964
	subi	sp, sp, 32	! line 1964
	sw	ra, 0(sp)	! line 1964
	jal	ra, min_caml_create_float_array	! line 1964
	lw	ra, 0(sp)	! line 1964
	addi	sp, sp, 32	! line 1964
	lw	t1, -28(sp)	! line 1964
	sw	t0, 12(t1)	! line 1964
	li	t0, 3	! line 1965
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1965
	mv	tmp, ra	! line 1965
	subi	sp, sp, 32	! line 1965
	sw	ra, 0(sp)	! line 1965
	jal	ra, min_caml_create_float_array	! line 1965
	lw	ra, 0(sp)	! line 1965
	addi	sp, sp, 32	! line 1965
	lw	t1, -28(sp)	! line 1965
	sw	t0, 16(t1)	! line 1965
	li	t0, 3	! line 1960
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1960
	mv	tmp, ra	! line 1960
	subi	sp, sp, 32	! line 1960
	sw	ra, 0(sp)	! line 1960
	jal	ra, min_caml_create_float_array	! line 1960
	lw	ra, 0(sp)	! line 1960
	addi	sp, sp, 32	! line 1960
	mv	t1, t0	! line 1960
	li	t0, 5	! line 1961
	mv	tmp, ra	! line 1961
	subi	sp, sp, 32	! line 1961
	sw	ra, 0(sp)	! line 1961
	jal	ra, min_caml_create_array	! line 1961
	lw	ra, 0(sp)	! line 1961
	addi	sp, sp, 32	! line 1961
	li	t1, 3	! line 1962
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1962
	sw	t0, -32(sp)	! line 1962
	mv	tmp, ra	! line 1962
	mv	t0, t1	! line 1962
	subi	sp, sp, 40	! line 1962
	sw	ra, 0(sp)	! line 1962
	jal	ra, min_caml_create_float_array	! line 1962
	lw	ra, 0(sp)	! line 1962
	addi	sp, sp, 40	! line 1962
	lw	t1, -32(sp)	! line 1962
	sw	t0, 4(t1)	! line 1962
	li	t0, 3	! line 1963
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1963
	mv	tmp, ra	! line 1963
	subi	sp, sp, 40	! line 1963
	sw	ra, 0(sp)	! line 1963
	jal	ra, min_caml_create_float_array	! line 1963
	lw	ra, 0(sp)	! line 1963
	addi	sp, sp, 40	! line 1963
	lw	t1, -32(sp)	! line 1963
	sw	t0, 8(t1)	! line 1963
	li	t0, 3	! line 1964
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1964
	mv	tmp, ra	! line 1964
	subi	sp, sp, 40	! line 1964
	sw	ra, 0(sp)	! line 1964
	jal	ra, min_caml_create_float_array	! line 1964
	lw	ra, 0(sp)	! line 1964
	addi	sp, sp, 40	! line 1964
	lw	t1, -32(sp)	! line 1964
	sw	t0, 12(t1)	! line 1964
	li	t0, 3	! line 1965
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1965
	mv	tmp, ra	! line 1965
	subi	sp, sp, 40	! line 1965
	sw	ra, 0(sp)	! line 1965
	jal	ra, min_caml_create_float_array	! line 1965
	lw	ra, 0(sp)	! line 1965
	addi	sp, sp, 40	! line 1965
	lw	t1, -32(sp)	! line 1965
	sw	t0, 16(t1)	! line 1965
	li	t0, 1	! line 1978
	mv	tmp, ra	! line 1978
	mv	t1, zero	! line 1978
	subi	sp, sp, 40	! line 1978
	sw	ra, 0(sp)	! line 1978
	jal	ra, min_caml_create_array	! line 1978
	lw	ra, 0(sp)	! line 1978
	addi	sp, sp, 40	! line 1978
	li	t1, 3	! line 1960
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1960
	sw	t0, -36(sp)	! line 1960
	mv	tmp, ra	! line 1960
	mv	t0, t1	! line 1960
	subi	sp, sp, 40	! line 1960
	sw	ra, 0(sp)	! line 1960
	jal	ra, min_caml_create_float_array	! line 1960
	lw	ra, 0(sp)	! line 1960
	addi	sp, sp, 40	! line 1960
	mv	t1, t0	! line 1960
	li	t0, 5	! line 1961
	mv	tmp, ra	! line 1961
	subi	sp, sp, 40	! line 1961
	sw	ra, 0(sp)	! line 1961
	jal	ra, min_caml_create_array	! line 1961
	lw	ra, 0(sp)	! line 1961
	addi	sp, sp, 40	! line 1961
	li	t1, 3	! line 1962
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1962
	sw	t0, -40(sp)	! line 1962
	mv	tmp, ra	! line 1962
	mv	t0, t1	! line 1962
	subi	sp, sp, 48	! line 1962
	sw	ra, 0(sp)	! line 1962
	jal	ra, min_caml_create_float_array	! line 1962
	lw	ra, 0(sp)	! line 1962
	addi	sp, sp, 48	! line 1962
	lw	t1, -40(sp)	! line 1962
	sw	t0, 4(t1)	! line 1962
	li	t0, 3	! line 1963
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1963
	mv	tmp, ra	! line 1963
	subi	sp, sp, 48	! line 1963
	sw	ra, 0(sp)	! line 1963
	jal	ra, min_caml_create_float_array	! line 1963
	lw	ra, 0(sp)	! line 1963
	addi	sp, sp, 48	! line 1963
	lw	t1, -40(sp)	! line 1963
	sw	t0, 8(t1)	! line 1963
	li	t0, 3	! line 1964
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1964
	mv	tmp, ra	! line 1964
	subi	sp, sp, 48	! line 1964
	sw	ra, 0(sp)	! line 1964
	jal	ra, min_caml_create_float_array	! line 1964
	lw	ra, 0(sp)	! line 1964
	addi	sp, sp, 48	! line 1964
	lw	t1, -40(sp)	! line 1964
	sw	t0, 12(t1)	! line 1964
	li	t0, 3	! line 1965
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1965
	mv	tmp, ra	! line 1965
	subi	sp, sp, 48	! line 1965
	sw	ra, 0(sp)	! line 1965
	jal	ra, min_caml_create_float_array	! line 1965
	lw	ra, 0(sp)	! line 1965
	addi	sp, sp, 48	! line 1965
	lw	t1, -40(sp)	! line 1965
	sw	t0, 16(t1)	! line 1965
	mv	t0, hp	! line 1986
	addi	hp, hp, 32	! line 1986
	sw	t1, 28(t0)	! line 1986
	lw	t1, -36(sp)	! line 1986
	sw	t1, 24(t0)	! line 1986
	lw	t1, -32(sp)	! line 1986
	sw	t1, 20(t0)	! line 1986
	lw	t1, -28(sp)	! line 1986
	sw	t1, 16(t0)	! line 1986
	lw	t1, -24(sp)	! line 1986
	sw	t1, 12(t0)	! line 1986
	lw	t1, -20(sp)	! line 1986
	sw	t1, 8(t0)	! line 1986
	lw	t1, -16(sp)	! line 1986
	sw	t1, 4(t0)	! line 1986
	lw	t1, -12(sp)	! line 1986
	sw	t1, 0(t0)	! line 1986
	lw	t1, -8(sp)	! line 1986
	slli	t2, t1, 2	! line 1986
	lw	t3, -4(sp)	! line 1986
	add	t2, t3, t2	! line 1986
	sw	t0, 0(t2)	! line 1986
	subi	t0, t1, 1	! line 1987
	blt	t0, zero, bge_else.20927	! line 1985-1989
	li	t1, 3	! line 1972
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1972
	sw	t0, -44(sp)	! line 1972
	mv	tmp, ra	! line 1972
	mv	t0, t1	! line 1972
	subi	sp, sp, 48	! line 1972
	sw	ra, 0(sp)	! line 1972
	jal	ra, min_caml_create_float_array	! line 1972
	lw	ra, 0(sp)	! line 1972
	addi	sp, sp, 48	! line 1972
	li	t1, 3	! line 1960
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1960
	sw	t0, -48(sp)	! line 1960
	mv	tmp, ra	! line 1960
	mv	t0, t1	! line 1960
	subi	sp, sp, 56	! line 1960
	sw	ra, 0(sp)	! line 1960
	jal	ra, min_caml_create_float_array	! line 1960
	lw	ra, 0(sp)	! line 1960
	addi	sp, sp, 56	! line 1960
	mv	t1, t0	! line 1960
	li	t0, 5	! line 1961
	mv	tmp, ra	! line 1961
	subi	sp, sp, 56	! line 1961
	sw	ra, 0(sp)	! line 1961
	jal	ra, min_caml_create_array	! line 1961
	lw	ra, 0(sp)	! line 1961
	addi	sp, sp, 56	! line 1961
	li	t1, 3	! line 1962
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1962
	sw	t0, -52(sp)	! line 1962
	mv	tmp, ra	! line 1962
	mv	t0, t1	! line 1962
	subi	sp, sp, 56	! line 1962
	sw	ra, 0(sp)	! line 1962
	jal	ra, min_caml_create_float_array	! line 1962
	lw	ra, 0(sp)	! line 1962
	addi	sp, sp, 56	! line 1962
	lw	t1, -52(sp)	! line 1962
	sw	t0, 4(t1)	! line 1962
	li	t0, 3	! line 1963
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1963
	mv	tmp, ra	! line 1963
	subi	sp, sp, 56	! line 1963
	sw	ra, 0(sp)	! line 1963
	jal	ra, min_caml_create_float_array	! line 1963
	lw	ra, 0(sp)	! line 1963
	addi	sp, sp, 56	! line 1963
	lw	t1, -52(sp)	! line 1963
	sw	t0, 8(t1)	! line 1963
	li	t0, 3	! line 1964
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1964
	mv	tmp, ra	! line 1964
	subi	sp, sp, 56	! line 1964
	sw	ra, 0(sp)	! line 1964
	jal	ra, min_caml_create_float_array	! line 1964
	lw	ra, 0(sp)	! line 1964
	addi	sp, sp, 56	! line 1964
	lw	t1, -52(sp)	! line 1964
	sw	t0, 12(t1)	! line 1964
	li	t0, 3	! line 1965
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1965
	mv	tmp, ra	! line 1965
	subi	sp, sp, 56	! line 1965
	sw	ra, 0(sp)	! line 1965
	jal	ra, min_caml_create_float_array	! line 1965
	lw	ra, 0(sp)	! line 1965
	addi	sp, sp, 56	! line 1965
	lw	t1, -52(sp)	! line 1965
	sw	t0, 16(t1)	! line 1965
	li	t0, 5	! line 1974
	mv	tmp, ra	! line 1974
	mv	t1, zero	! line 1974
	subi	sp, sp, 56	! line 1974
	sw	ra, 0(sp)	! line 1974
	jal	ra, min_caml_create_array	! line 1974
	lw	ra, 0(sp)	! line 1974
	addi	sp, sp, 56	! line 1974
	li	t1, 5	! line 1975
	sw	t0, -56(sp)	! line 1975
	mv	tmp, ra	! line 1975
	mv	t0, t1	! line 1975
	mv	t1, zero	! line 1975
	subi	sp, sp, 64	! line 1975
	sw	ra, 0(sp)	! line 1975
	jal	ra, min_caml_create_array	! line 1975
	lw	ra, 0(sp)	! line 1975
	addi	sp, sp, 64	! line 1975
	li	t1, 3	! line 1960
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1960
	sw	t0, -60(sp)	! line 1960
	mv	tmp, ra	! line 1960
	mv	t0, t1	! line 1960
	subi	sp, sp, 64	! line 1960
	sw	ra, 0(sp)	! line 1960
	jal	ra, min_caml_create_float_array	! line 1960
	lw	ra, 0(sp)	! line 1960
	addi	sp, sp, 64	! line 1960
	mv	t1, t0	! line 1960
	li	t0, 5	! line 1961
	mv	tmp, ra	! line 1961
	subi	sp, sp, 64	! line 1961
	sw	ra, 0(sp)	! line 1961
	jal	ra, min_caml_create_array	! line 1961
	lw	ra, 0(sp)	! line 1961
	addi	sp, sp, 64	! line 1961
	li	t1, 3	! line 1962
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1962
	sw	t0, -64(sp)	! line 1962
	mv	tmp, ra	! line 1962
	mv	t0, t1	! line 1962
	subi	sp, sp, 72	! line 1962
	sw	ra, 0(sp)	! line 1962
	jal	ra, min_caml_create_float_array	! line 1962
	lw	ra, 0(sp)	! line 1962
	addi	sp, sp, 72	! line 1962
	lw	t1, -64(sp)	! line 1962
	sw	t0, 4(t1)	! line 1962
	li	t0, 3	! line 1963
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1963
	mv	tmp, ra	! line 1963
	subi	sp, sp, 72	! line 1963
	sw	ra, 0(sp)	! line 1963
	jal	ra, min_caml_create_float_array	! line 1963
	lw	ra, 0(sp)	! line 1963
	addi	sp, sp, 72	! line 1963
	lw	t1, -64(sp)	! line 1963
	sw	t0, 8(t1)	! line 1963
	li	t0, 3	! line 1964
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1964
	mv	tmp, ra	! line 1964
	subi	sp, sp, 72	! line 1964
	sw	ra, 0(sp)	! line 1964
	jal	ra, min_caml_create_float_array	! line 1964
	lw	ra, 0(sp)	! line 1964
	addi	sp, sp, 72	! line 1964
	lw	t1, -64(sp)	! line 1964
	sw	t0, 12(t1)	! line 1964
	li	t0, 3	! line 1965
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1965
	mv	tmp, ra	! line 1965
	subi	sp, sp, 72	! line 1965
	sw	ra, 0(sp)	! line 1965
	jal	ra, min_caml_create_float_array	! line 1965
	lw	ra, 0(sp)	! line 1965
	addi	sp, sp, 72	! line 1965
	lw	t1, -64(sp)	! line 1965
	sw	t0, 16(t1)	! line 1965
	li	t0, 3	! line 1960
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1960
	mv	tmp, ra	! line 1960
	subi	sp, sp, 72	! line 1960
	sw	ra, 0(sp)	! line 1960
	jal	ra, min_caml_create_float_array	! line 1960
	lw	ra, 0(sp)	! line 1960
	addi	sp, sp, 72	! line 1960
	mv	t1, t0	! line 1960
	li	t0, 5	! line 1961
	mv	tmp, ra	! line 1961
	subi	sp, sp, 72	! line 1961
	sw	ra, 0(sp)	! line 1961
	jal	ra, min_caml_create_array	! line 1961
	lw	ra, 0(sp)	! line 1961
	addi	sp, sp, 72	! line 1961
	li	t1, 3	! line 1962
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1962
	sw	t0, -68(sp)	! line 1962
	mv	tmp, ra	! line 1962
	mv	t0, t1	! line 1962
	subi	sp, sp, 72	! line 1962
	sw	ra, 0(sp)	! line 1962
	jal	ra, min_caml_create_float_array	! line 1962
	lw	ra, 0(sp)	! line 1962
	addi	sp, sp, 72	! line 1962
	lw	t1, -68(sp)	! line 1962
	sw	t0, 4(t1)	! line 1962
	li	t0, 3	! line 1963
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1963
	mv	tmp, ra	! line 1963
	subi	sp, sp, 72	! line 1963
	sw	ra, 0(sp)	! line 1963
	jal	ra, min_caml_create_float_array	! line 1963
	lw	ra, 0(sp)	! line 1963
	addi	sp, sp, 72	! line 1963
	lw	t1, -68(sp)	! line 1963
	sw	t0, 8(t1)	! line 1963
	li	t0, 3	! line 1964
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1964
	mv	tmp, ra	! line 1964
	subi	sp, sp, 72	! line 1964
	sw	ra, 0(sp)	! line 1964
	jal	ra, min_caml_create_float_array	! line 1964
	lw	ra, 0(sp)	! line 1964
	addi	sp, sp, 72	! line 1964
	lw	t1, -68(sp)	! line 1964
	sw	t0, 12(t1)	! line 1964
	li	t0, 3	! line 1965
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1965
	mv	tmp, ra	! line 1965
	subi	sp, sp, 72	! line 1965
	sw	ra, 0(sp)	! line 1965
	jal	ra, min_caml_create_float_array	! line 1965
	lw	ra, 0(sp)	! line 1965
	addi	sp, sp, 72	! line 1965
	lw	t1, -68(sp)	! line 1965
	sw	t0, 16(t1)	! line 1965
	li	t0, 1	! line 1978
	mv	tmp, ra	! line 1978
	mv	t1, zero	! line 1978
	subi	sp, sp, 72	! line 1978
	sw	ra, 0(sp)	! line 1978
	jal	ra, min_caml_create_array	! line 1978
	lw	ra, 0(sp)	! line 1978
	addi	sp, sp, 72	! line 1978
	li	t1, 3	! line 1960
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1960
	sw	t0, -72(sp)	! line 1960
	mv	tmp, ra	! line 1960
	mv	t0, t1	! line 1960
	subi	sp, sp, 80	! line 1960
	sw	ra, 0(sp)	! line 1960
	jal	ra, min_caml_create_float_array	! line 1960
	lw	ra, 0(sp)	! line 1960
	addi	sp, sp, 80	! line 1960
	mv	t1, t0	! line 1960
	li	t0, 5	! line 1961
	mv	tmp, ra	! line 1961
	subi	sp, sp, 80	! line 1961
	sw	ra, 0(sp)	! line 1961
	jal	ra, min_caml_create_array	! line 1961
	lw	ra, 0(sp)	! line 1961
	addi	sp, sp, 80	! line 1961
	li	t1, 3	! line 1962
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1962
	sw	t0, -76(sp)	! line 1962
	mv	tmp, ra	! line 1962
	mv	t0, t1	! line 1962
	subi	sp, sp, 80	! line 1962
	sw	ra, 0(sp)	! line 1962
	jal	ra, min_caml_create_float_array	! line 1962
	lw	ra, 0(sp)	! line 1962
	addi	sp, sp, 80	! line 1962
	lw	t1, -76(sp)	! line 1962
	sw	t0, 4(t1)	! line 1962
	li	t0, 3	! line 1963
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1963
	mv	tmp, ra	! line 1963
	subi	sp, sp, 80	! line 1963
	sw	ra, 0(sp)	! line 1963
	jal	ra, min_caml_create_float_array	! line 1963
	lw	ra, 0(sp)	! line 1963
	addi	sp, sp, 80	! line 1963
	lw	t1, -76(sp)	! line 1963
	sw	t0, 8(t1)	! line 1963
	li	t0, 3	! line 1964
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1964
	mv	tmp, ra	! line 1964
	subi	sp, sp, 80	! line 1964
	sw	ra, 0(sp)	! line 1964
	jal	ra, min_caml_create_float_array	! line 1964
	lw	ra, 0(sp)	! line 1964
	addi	sp, sp, 80	! line 1964
	lw	t1, -76(sp)	! line 1964
	sw	t0, 12(t1)	! line 1964
	li	t0, 3	! line 1965
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1965
	mv	tmp, ra	! line 1965
	subi	sp, sp, 80	! line 1965
	sw	ra, 0(sp)	! line 1965
	jal	ra, min_caml_create_float_array	! line 1965
	lw	ra, 0(sp)	! line 1965
	addi	sp, sp, 80	! line 1965
	lw	t1, -76(sp)	! line 1965
	sw	t0, 16(t1)	! line 1965
	mv	t0, hp	! line 1986
	addi	hp, hp, 32	! line 1986
	sw	t1, 28(t0)	! line 1986
	lw	t1, -72(sp)	! line 1986
	sw	t1, 24(t0)	! line 1986
	lw	t1, -68(sp)	! line 1986
	sw	t1, 20(t0)	! line 1986
	lw	t1, -64(sp)	! line 1986
	sw	t1, 16(t0)	! line 1986
	lw	t1, -60(sp)	! line 1986
	sw	t1, 12(t0)	! line 1986
	lw	t1, -56(sp)	! line 1986
	sw	t1, 8(t0)	! line 1986
	lw	t1, -52(sp)	! line 1986
	sw	t1, 4(t0)	! line 1986
	lw	t1, -48(sp)	! line 1986
	sw	t1, 0(t0)	! line 1986
	lw	t1, -44(sp)	! line 1986
	slli	t2, t1, 2	! line 1986
	lw	t3, -4(sp)	! line 1986
	add	t2, t3, t2	! line 1986
	sw	t0, 0(t2)	! line 1986
	subi	t1, t1, 1	! line 1987
	mv	t0, t3	! line 1987
	jal	%zero, 	init_line_elements.2959	! line 1987
bge_else.20927:
	mv	t0, t3	! line 1989
	ret
bge_else.20926:
	ret
calc_dirvec.2969:
	flw	f4, 8(t6)	! line 0
	lw	t3, 4(t6)	! line 0
	li	t4, 5	! line 2017
	blt	t0, t4, bge_else.20928	! line 2017-2033
	fsqr	f2, f0	! line 2018
	fsqr	f3, f1	! line 2018
	fadd	f2, f2, f3	! line 2018
	la	tmp, l.14373
	flw	f3, 0(tmp)	! line 2018
	fadd	f2, f2, f3	! line 2018
	fsqrt	f2, f2	! line 2018
	finv	f3, f2	! line 2019
	fmul	f0, f0, f3	! line 2019
	finv	f3, f2	! line 2020
	fmul	f1, f1, f3	! line 2020
	la	tmp, l.14373
	flw	f3, 0(tmp)	! line 2021
	finv	f2, f2	! line 2021
	fmul	f2, f3, f2	! line 2021
	slli	t0, t1, 2	! line 2024
	add	t0, t3, t0	! line 2024
	lw	t0, 0(t0)	! line 2024
	slli	t1, t2, 2	! line 2025
	add	t1, t0, t1	! line 2025
	lw	t1, 0(t1)	! line 2025
	lw	t1, 0(t1)	! line 2025
	fsw	f0, 0(t1)	! line 42
	fsw	f1, 4(t1)	! line 43
	fsw	f2, 8(t1)	! line 2025
	addi	t1, t2, 40	! line 2026
	slli	t1, t1, 2	! line 2026
	add	t1, t0, t1	! line 2026
	lw	t1, 0(t1)	! line 2026
	lw	t1, 0(t1)	! line 2026
	fneg	f3, f1	! line 2026
	fsw	f0, 0(t1)	! line 42
	fsw	f2, 4(t1)	! line 43
	fsw	f3, 8(t1)	! line 2026
	addi	t1, t2, 80	! line 2027
	slli	t1, t1, 2	! line 2027
	add	t1, t0, t1	! line 2027
	lw	t1, 0(t1)	! line 2027
	lw	t1, 0(t1)	! line 2027
	fneg	f3, f0	! line 2027
	fneg	f4, f1	! line 2027
	fsw	f2, 0(t1)	! line 42
	fsw	f3, 4(t1)	! line 43
	fsw	f4, 8(t1)	! line 2027
	addi	t1, t2, 1	! line 2028
	slli	t1, t1, 2	! line 2028
	add	t1, t0, t1	! line 2028
	lw	t1, 0(t1)	! line 2028
	lw	t1, 0(t1)	! line 2028
	fneg	f3, f0	! line 2028
	fneg	f4, f1	! line 2028
	fneg	f5, f2	! line 2028
	fsw	f3, 0(t1)	! line 42
	fsw	f4, 4(t1)	! line 43
	fsw	f5, 8(t1)	! line 2028
	addi	t1, t2, 41	! line 2029
	slli	t1, t1, 2	! line 2029
	add	t1, t0, t1	! line 2029
	lw	t1, 0(t1)	! line 2029
	lw	t1, 0(t1)	! line 2029
	fneg	f3, f0	! line 2029
	fneg	f4, f2	! line 2029
	fsw	f3, 0(t1)	! line 42
	fsw	f4, 4(t1)	! line 43
	fsw	f1, 8(t1)	! line 2029
	addi	t1, t2, 81	! line 2030
	slli	t1, t1, 2	! line 2030
	add	t0, t0, t1	! line 2030
	lw	t0, 0(t0)	! line 2030
	lw	t0, 0(t0)	! line 2030
	fneg	f2, f2	! line 2030
	fsw	f2, 0(t0)	! line 42
	fsw	f0, 4(t0)	! line 43
	fsw	f1, 8(t0)	! line 44
	ret
bge_else.20928:
	fmul	f0, f1, f1	! line 2008
	la	tmp, l.15394
	flw	f1, 0(tmp)	! line 2008
	fadd	f0, f0, f1	! line 2008
	fsqrt	f0, f0	! line 2008
	la	tmp, l.14373
	flw	f1, 0(tmp)	! line 2009
	finv	f5, f0	! line 2009
	fmul	f1, f1, f5	! line 2009
	sw	t2, -4(sp)	! line 2010
	sw	t1, -8(sp)	! line 2010
	sw	t6, -12(sp)	! line 2010
	fsw	f3, -16(sp)	! line 2010
	sw	t0, -20(sp)	! line 2010
	fsw	f0, -24(sp)	! line 2010
	fsw	f4, -28(sp)	! line 2010
	fsw	f2, -32(sp)	! line 2010
	mv	tmp, ra	! line 2010
	fmv	f0, f1	! line 2010
	subi	sp, sp, 40	! line 2010
	sw	ra, 0(sp)	! line 2010
	jal	ra, atan.2504	! line 2010
	lw	ra, 0(sp)	! line 2010
	addi	sp, sp, 40	! line 2010
	flw	f1, -32(sp)	! line 2011
	fmul	f0, f1, f0	! line 2011
	fsw	f0, -36(sp)	! line 45
	mv	tmp, ra	! line 45
	subi	sp, sp, 40	! line 45
	sw	ra, 0(sp)	! line 45
	jal	ra, normalize.2484	! line 45
	lw	ra, 0(sp)	! line 45
	addi	sp, sp, 40	! line 45
	flw	f1, -28(sp)	! line 2003
	fless	t0, f0, f1	! line 2003
	bne	t0, zero, beq_else.20930	! line 2003
	fsub	f0, f0, f1	! line 41
	la	tmp, l.14372
	flw	f2, 0(tmp)	! line 37
	fless	t0, f0, f2	! line 41
	bne	t0, zero, beq_else.20932	! line 41
	fsub	f0, f1, f0	! line 37
	mv	tmp, ra	! line 37
	subi	sp, sp, 40	! line 37
	sw	ra, 0(sp)	! line 37
	jal	ra, sin_reduce_to_pi_quarter.2486	! line 37
	lw	ra, 0(sp)	! line 37
	addi	sp, sp, 40	! line 37
	jal	%zero, beq_cont.20933	! line 41
beq_else.20932:
	mv	tmp, ra	! line 38
	subi	sp, sp, 40	! line 38
	sw	ra, 0(sp)	! line 38
	jal	ra, sin_reduce_to_pi_quarter.2486	! line 38
	lw	ra, 0(sp)	! line 38
	addi	sp, sp, 40	! line 38
beq_cont.20933:
	fneg	f0, f0	! line 41
	jal	%zero, beq_cont.20931	! line 2003
beq_else.20930:
	la	tmp, l.14372
	flw	f2, 0(tmp)	! line 37
	fless	t0, f0, f2	! line 37-38
	bne	t0, zero, beq_else.20934	! line 37-38
	fsub	f0, f1, f0	! line 37
	mv	tmp, ra	! line 37
	subi	sp, sp, 40	! line 37
	sw	ra, 0(sp)	! line 37
	jal	ra, sin_reduce_to_pi_quarter.2486	! line 37
	lw	ra, 0(sp)	! line 37
	addi	sp, sp, 40	! line 37
	jal	%zero, beq_cont.20935	! line 37-38
beq_else.20934:
	mv	tmp, ra	! line 38
	subi	sp, sp, 40	! line 38
	sw	ra, 0(sp)	! line 38
	jal	ra, sin_reduce_to_pi_quarter.2486	! line 38
	lw	ra, 0(sp)	! line 38
	addi	sp, sp, 40	! line 38
beq_cont.20935:
beq_cont.20931:
	flw	f1, -36(sp)	! line 61
	fsw	f0, -40(sp)	! line 61
	mv	tmp, ra	! line 61
	fmv	f0, f1	! line 61
	subi	sp, sp, 48	! line 61
	sw	ra, 0(sp)	! line 61
	jal	ra, normalize.2484	! line 61
	lw	ra, 0(sp)	! line 61
	addi	sp, sp, 48	! line 61
	flw	f1, -28(sp)	! line 2003
	fless	t0, f0, f1	! line 2003
	bne	t0, zero, beq_else.20936	! line 2003
	fsub	f0, f0, f1	! line 57
	la	tmp, l.14372
	flw	f2, 0(tmp)	! line 53
	fless	t0, f0, f2	! line 57
	bne	t0, zero, beq_else.20938	! line 57
	fsub	f0, f1, f0	! line 53
	mv	tmp, ra	! line 53
	subi	sp, sp, 48	! line 53
	sw	ra, 0(sp)	! line 53
	jal	ra, cos_reduce_to_pi_quarter.2494	! line 53
	lw	ra, 0(sp)	! line 53
	addi	sp, sp, 48	! line 53
	fneg	f0, f0	! line 53
	jal	%zero, beq_cont.20939	! line 57
beq_else.20938:
	mv	tmp, ra	! line 54
	subi	sp, sp, 48	! line 54
	sw	ra, 0(sp)	! line 54
	jal	ra, cos_reduce_to_pi_quarter.2494	! line 54
	lw	ra, 0(sp)	! line 54
	addi	sp, sp, 48	! line 54
beq_cont.20939:
	fneg	f0, f0	! line 57
	jal	%zero, beq_cont.20937	! line 2003
beq_else.20936:
	la	tmp, l.14372
	flw	f2, 0(tmp)	! line 53
	fless	t0, f0, f2	! line 53-54
	bne	t0, zero, beq_else.20940	! line 53-54
	fsub	f0, f1, f0	! line 53
	mv	tmp, ra	! line 53
	subi	sp, sp, 48	! line 53
	sw	ra, 0(sp)	! line 53
	jal	ra, cos_reduce_to_pi_quarter.2494	! line 53
	lw	ra, 0(sp)	! line 53
	addi	sp, sp, 48	! line 53
	fneg	f0, f0	! line 53
	jal	%zero, beq_cont.20941	! line 53-54
beq_else.20940:
	mv	tmp, ra	! line 54
	subi	sp, sp, 48	! line 54
	sw	ra, 0(sp)	! line 54
	jal	ra, cos_reduce_to_pi_quarter.2494	! line 54
	lw	ra, 0(sp)	! line 54
	addi	sp, sp, 48	! line 54
beq_cont.20941:
beq_cont.20937:
	finv	f0, f0	! line 2011
	flw	f1, -40(sp)	! line 2011
	fmul	f0, f1, f0	! line 2011
	flw	f1, -24(sp)	! line 2032
	fmul	f0, f1, f0	! line 2032
	lw	t0, -20(sp)	! line 2033
	addi	t0, t0, 1	! line 2033
	fmul	f1, f0, f0	! line 2008
	la	tmp, l.15394
	flw	f2, 0(tmp)	! line 2008
	fadd	f1, f1, f2	! line 2008
	fsqrt	f1, f1	! line 2008
	la	tmp, l.14373
	flw	f2, 0(tmp)	! line 2009
	finv	f3, f1	! line 2009
	fmul	f2, f2, f3	! line 2009
	fsw	f0, -44(sp)	! line 2010
	sw	t0, -48(sp)	! line 2010
	fsw	f1, -52(sp)	! line 2010
	mv	tmp, ra	! line 2010
	fmv	f0, f2	! line 2010
	subi	sp, sp, 56	! line 2010
	sw	ra, 0(sp)	! line 2010
	jal	ra, atan.2504	! line 2010
	lw	ra, 0(sp)	! line 2010
	addi	sp, sp, 56	! line 2010
	flw	f1, -16(sp)	! line 2011
	fmul	f0, f1, f0	! line 2011
	fsw	f0, -56(sp)	! line 45
	mv	tmp, ra	! line 45
	subi	sp, sp, 64	! line 45
	sw	ra, 0(sp)	! line 45
	jal	ra, normalize.2484	! line 45
	lw	ra, 0(sp)	! line 45
	addi	sp, sp, 64	! line 45
	flw	f1, -28(sp)	! line 2003
	fless	t0, f0, f1	! line 2003
	bne	t0, zero, beq_else.20942	! line 2003
	fsub	f0, f0, f1	! line 41
	la	tmp, l.14372
	flw	f2, 0(tmp)	! line 37
	fless	t0, f0, f2	! line 41
	bne	t0, zero, beq_else.20944	! line 41
	fsub	f0, f1, f0	! line 37
	mv	tmp, ra	! line 37
	subi	sp, sp, 64	! line 37
	sw	ra, 0(sp)	! line 37
	jal	ra, sin_reduce_to_pi_quarter.2486	! line 37
	lw	ra, 0(sp)	! line 37
	addi	sp, sp, 64	! line 37
	jal	%zero, beq_cont.20945	! line 41
beq_else.20944:
	mv	tmp, ra	! line 38
	subi	sp, sp, 64	! line 38
	sw	ra, 0(sp)	! line 38
	jal	ra, sin_reduce_to_pi_quarter.2486	! line 38
	lw	ra, 0(sp)	! line 38
	addi	sp, sp, 64	! line 38
beq_cont.20945:
	fneg	f0, f0	! line 41
	jal	%zero, beq_cont.20943	! line 2003
beq_else.20942:
	la	tmp, l.14372
	flw	f2, 0(tmp)	! line 37
	fless	t0, f0, f2	! line 37-38
	bne	t0, zero, beq_else.20946	! line 37-38
	fsub	f0, f1, f0	! line 37
	mv	tmp, ra	! line 37
	subi	sp, sp, 64	! line 37
	sw	ra, 0(sp)	! line 37
	jal	ra, sin_reduce_to_pi_quarter.2486	! line 37
	lw	ra, 0(sp)	! line 37
	addi	sp, sp, 64	! line 37
	jal	%zero, beq_cont.20947	! line 37-38
beq_else.20946:
	mv	tmp, ra	! line 38
	subi	sp, sp, 64	! line 38
	sw	ra, 0(sp)	! line 38
	jal	ra, sin_reduce_to_pi_quarter.2486	! line 38
	lw	ra, 0(sp)	! line 38
	addi	sp, sp, 64	! line 38
beq_cont.20947:
beq_cont.20943:
	flw	f1, -56(sp)	! line 61
	fsw	f0, -60(sp)	! line 61
	mv	tmp, ra	! line 61
	fmv	f0, f1	! line 61
	subi	sp, sp, 64	! line 61
	sw	ra, 0(sp)	! line 61
	jal	ra, normalize.2484	! line 61
	lw	ra, 0(sp)	! line 61
	addi	sp, sp, 64	! line 61
	flw	f1, -28(sp)	! line 2003
	fless	t0, f0, f1	! line 2003
	bne	t0, zero, beq_else.20948	! line 2003
	fsub	f0, f0, f1	! line 57
	la	tmp, l.14372
	flw	f2, 0(tmp)	! line 53
	fless	t0, f0, f2	! line 57
	bne	t0, zero, beq_else.20950	! line 57
	fsub	f0, f1, f0	! line 53
	mv	tmp, ra	! line 53
	subi	sp, sp, 64	! line 53
	sw	ra, 0(sp)	! line 53
	jal	ra, cos_reduce_to_pi_quarter.2494	! line 53
	lw	ra, 0(sp)	! line 53
	addi	sp, sp, 64	! line 53
	fneg	f0, f0	! line 53
	jal	%zero, beq_cont.20951	! line 57
beq_else.20950:
	mv	tmp, ra	! line 54
	subi	sp, sp, 64	! line 54
	sw	ra, 0(sp)	! line 54
	jal	ra, cos_reduce_to_pi_quarter.2494	! line 54
	lw	ra, 0(sp)	! line 54
	addi	sp, sp, 64	! line 54
beq_cont.20951:
	fneg	f0, f0	! line 57
	jal	%zero, beq_cont.20949	! line 2003
beq_else.20948:
	la	tmp, l.14372
	flw	f2, 0(tmp)	! line 53
	fless	t0, f0, f2	! line 53-54
	bne	t0, zero, beq_else.20952	! line 53-54
	fsub	f0, f1, f0	! line 53
	mv	tmp, ra	! line 53
	subi	sp, sp, 64	! line 53
	sw	ra, 0(sp)	! line 53
	jal	ra, cos_reduce_to_pi_quarter.2494	! line 53
	lw	ra, 0(sp)	! line 53
	addi	sp, sp, 64	! line 53
	fneg	f0, f0	! line 53
	jal	%zero, beq_cont.20953	! line 53-54
beq_else.20952:
	mv	tmp, ra	! line 54
	subi	sp, sp, 64	! line 54
	sw	ra, 0(sp)	! line 54
	jal	ra, cos_reduce_to_pi_quarter.2494	! line 54
	lw	ra, 0(sp)	! line 54
	addi	sp, sp, 64	! line 54
beq_cont.20953:
beq_cont.20949:
	finv	f0, f0	! line 2011
	flw	f1, -60(sp)	! line 2011
	fmul	f0, f1, f0	! line 2011
	flw	f1, -52(sp)	! line 2033
	fmul	f1, f1, f0	! line 2033
	flw	f0, -44(sp)	! line 2033
	flw	f2, -32(sp)	! line 2033
	flw	f3, -16(sp)	! line 2033
	lw	t0, -48(sp)	! line 2033
	lw	t1, -8(sp)	! line 2033
	lw	t2, -4(sp)	! line 2033
	lw	t6, -12(sp)	! line 2033
	lw	tmp, 0(t6)	! line 2033
	jalr	%zero, tmp, 0	! line 2033
calc_dirvecs.2977:
	lw	t3, 4(t6)	! line 0
	blt	t0, zero, bge_else.20954	! line 2038-2047
	itof	f1, t0	! line 2040
	la	tmp, l.16079
	flw	f2, 0(tmp)	! line 2040
	fmul	f1, f1, f2	! line 2040
	la	tmp, l.16080
	flw	f2, 0(tmp)	! line 2040
	fsub	f2, f1, f2	! line 2040
	la	tmp, l.14330
	flw	f1, 0(tmp)	! line 2041
	sw	t6, -4(sp)	! line 2041
	fsw	f0, -8(sp)	! line 2041
	sw	t1, -12(sp)	! line 2041
	sw	t3, -16(sp)	! line 2041
	sw	t2, -20(sp)	! line 2041
	sw	t0, -24(sp)	! line 2041
	mv	t0, zero	! line 2041
	mv	t6, t3	! line 2041
	fmv	f3, f0	! line 2041
	fmv	f0, f1	! line 2041
	subi	sp, sp, 32	! line 2041
	sw	ra, 0(sp)	! line 2041
	lw	tmp, 0(t6)	! line 2041
	jalr	ra, tmp, 0	! line 2041
	lw	ra, 0(sp)	! line 2041
	addi	sp, sp, 32	! line 2041
	lw	t0, -24(sp)	! line 2043
	itof	f0, t0	! line 2043
	la	tmp, l.16079
	flw	f1, 0(tmp)	! line 2043
	fmul	f0, f0, f1	! line 2043
	la	tmp, l.15394
	flw	f1, 0(tmp)	! line 2043
	fadd	f2, f0, f1	! line 2043
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 2044
	lw	t1, -20(sp)	! line 2044
	addi	t2, t1, 2	! line 2044
	flw	f3, -8(sp)	! line 2044
	lw	t3, -12(sp)	! line 2044
	lw	t6, -16(sp)	! line 2044
	mv	t1, t3	! line 2044
	mv	t0, zero	! line 2044
	fmv	f1, f0	! line 2044
	subi	sp, sp, 32	! line 2044
	sw	ra, 0(sp)	! line 2044
	lw	tmp, 0(t6)	! line 2044
	jalr	ra, tmp, 0	! line 2044
	lw	ra, 0(sp)	! line 2044
	addi	sp, sp, 32	! line 2044
	lw	t0, -24(sp)	! line 2046
	subi	t0, t0, 1	! line 2046
	lw	t1, -12(sp)	! line 32
	addi	t1, t1, 1	! line 32
	li	t2, 5	! line 33
	blt	t1, t2, bge_else.20955	! line 2046
	subi	t1, t1, 5	! line 33
	jal	%zero, bge_cont.20956	! line 2046
bge_else.20955:
bge_cont.20956:
	flw	f0, -8(sp)	! line 2046
	lw	t2, -20(sp)	! line 2046
	lw	t6, -4(sp)	! line 2046
	lw	tmp, 0(t6)	! line 2046
	jalr	%zero, tmp, 0	! line 2046
bge_else.20954:
	ret
calc_dirvec_rows.2982:
	lw	t3, 4(t6)	! line 0
	blt	t0, zero, bge_else.20958	! line 2052-2056
	itof	f0, t0	! line 2053
	la	tmp, l.16079
	flw	f1, 0(tmp)	! line 2053
	fmul	f0, f0, f1	! line 2053
	la	tmp, l.16080
	flw	f1, 0(tmp)	! line 2053
	fsub	f0, f0, f1	! line 2053
	li	t4, 4	! line 2054
	sw	t6, -4(sp)	! line 2054
	sw	t3, -8(sp)	! line 2054
	sw	t2, -12(sp)	! line 2054
	sw	t1, -16(sp)	! line 2054
	sw	t0, -20(sp)	! line 2054
	mv	t0, t4	! line 2054
	mv	t6, t3	! line 2054
	subi	sp, sp, 24	! line 2054
	sw	ra, 0(sp)	! line 2054
	lw	tmp, 0(t6)	! line 2054
	jalr	ra, tmp, 0	! line 2054
	lw	ra, 0(sp)	! line 2054
	addi	sp, sp, 24	! line 2054
	lw	t0, -20(sp)	! line 2055
	subi	t0, t0, 1	! line 2055
	lw	t1, -16(sp)	! line 32
	addi	t1, t1, 2	! line 32
	li	t2, 5	! line 33
	blt	t1, t2, bge_else.20959	! line 2055
	subi	t1, t1, 5	! line 33
	jal	%zero, bge_cont.20960	! line 2055
bge_else.20959:
bge_cont.20960:
	lw	t2, -12(sp)	! line 2055
	addi	t2, t2, 4	! line 2055
	blt	t0, zero, bge_else.20961	! line 2052-2056
	itof	f0, t0	! line 2053
	la	tmp, l.16079
	flw	f1, 0(tmp)	! line 2053
	fmul	f0, f0, f1	! line 2053
	la	tmp, l.16080
	flw	f1, 0(tmp)	! line 2053
	fsub	f0, f0, f1	! line 2053
	li	t3, 4	! line 2054
	lw	t6, -8(sp)	! line 2054
	sw	t2, -24(sp)	! line 2054
	sw	t1, -28(sp)	! line 2054
	sw	t0, -32(sp)	! line 2054
	mv	t0, t3	! line 2054
	subi	sp, sp, 40	! line 2054
	sw	ra, 0(sp)	! line 2054
	lw	tmp, 0(t6)	! line 2054
	jalr	ra, tmp, 0	! line 2054
	lw	ra, 0(sp)	! line 2054
	addi	sp, sp, 40	! line 2054
	lw	t0, -32(sp)	! line 2055
	subi	t0, t0, 1	! line 2055
	lw	t1, -28(sp)	! line 32
	addi	t1, t1, 2	! line 32
	li	t2, 5	! line 33
	blt	t1, t2, bge_else.20962	! line 2055
	subi	t1, t1, 5	! line 33
	jal	%zero, bge_cont.20963	! line 2055
bge_else.20962:
bge_cont.20963:
	lw	t2, -24(sp)	! line 2055
	addi	t2, t2, 4	! line 2055
	lw	t6, -4(sp)	! line 2055
	lw	tmp, 0(t6)	! line 2055
	jalr	%zero, tmp, 0	! line 2055
bge_else.20961:
	ret
bge_else.20958:
	ret
create_dirvec_elements.2988:
	lw	t2, 4(t6)	! line 0
	blt	t1, zero, bge_else.20966	! line 2069-2072
	li	t3, 3	! line 2063
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 2063
	sw	t6, -4(sp)	! line 2063
	sw	t0, -8(sp)	! line 2063
	sw	t1, -12(sp)	! line 2063
	sw	t2, -16(sp)	! line 2063
	mv	tmp, ra	! line 2063
	mv	t0, t3	! line 2063
	subi	sp, sp, 24	! line 2063
	sw	ra, 0(sp)	! line 2063
	jal	ra, min_caml_create_float_array	! line 2063
	lw	ra, 0(sp)	! line 2063
	addi	sp, sp, 24	! line 2063
	mv	t1, t0	! line 2063
	lw	t0, -16(sp)	! line 2064
	lw	t2, 0(t0)	! line 2064
	sw	t1, -20(sp)	! line 2064
	mv	tmp, ra	! line 2064
	mv	t0, t2	! line 2064
	subi	sp, sp, 24	! line 2064
	sw	ra, 0(sp)	! line 2064
	jal	ra, min_caml_create_array	! line 2064
	lw	ra, 0(sp)	! line 2064
	addi	sp, sp, 24	! line 2064
	mv	t1, hp	! line 2070
	addi	hp, hp, 8	! line 2070
	sw	t0, 4(t1)	! line 2070
	lw	t0, -20(sp)	! line 2070
	sw	t0, 0(t1)	! line 2070
	mv	t0, t1	! line 2070
	lw	t1, -12(sp)	! line 2070
	slli	t2, t1, 2	! line 2070
	lw	t3, -8(sp)	! line 2070
	add	t2, t3, t2	! line 2070
	sw	t0, 0(t2)	! line 2070
	subi	t0, t1, 1	! line 2071
	blt	t0, zero, bge_else.20967	! line 2069-2072
	li	t1, 3	! line 2063
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 2063
	sw	t0, -24(sp)	! line 2063
	mv	tmp, ra	! line 2063
	mv	t0, t1	! line 2063
	subi	sp, sp, 32	! line 2063
	sw	ra, 0(sp)	! line 2063
	jal	ra, min_caml_create_float_array	! line 2063
	lw	ra, 0(sp)	! line 2063
	addi	sp, sp, 32	! line 2063
	mv	t1, t0	! line 2063
	lw	t0, -16(sp)	! line 2064
	lw	t2, 0(t0)	! line 2064
	sw	t1, -28(sp)	! line 2064
	mv	tmp, ra	! line 2064
	mv	t0, t2	! line 2064
	subi	sp, sp, 32	! line 2064
	sw	ra, 0(sp)	! line 2064
	jal	ra, min_caml_create_array	! line 2064
	lw	ra, 0(sp)	! line 2064
	addi	sp, sp, 32	! line 2064
	mv	t1, hp	! line 2070
	addi	hp, hp, 8	! line 2070
	sw	t0, 4(t1)	! line 2070
	lw	t0, -28(sp)	! line 2070
	sw	t0, 0(t1)	! line 2070
	mv	t0, t1	! line 2070
	lw	t1, -24(sp)	! line 2070
	slli	t2, t1, 2	! line 2070
	lw	t3, -8(sp)	! line 2070
	add	t2, t3, t2	! line 2070
	sw	t0, 0(t2)	! line 2070
	subi	t0, t1, 1	! line 2071
	blt	t0, zero, bge_else.20968	! line 2069-2072
	li	t1, 3	! line 2063
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 2063
	sw	t0, -32(sp)	! line 2063
	mv	tmp, ra	! line 2063
	mv	t0, t1	! line 2063
	subi	sp, sp, 40	! line 2063
	sw	ra, 0(sp)	! line 2063
	jal	ra, min_caml_create_float_array	! line 2063
	lw	ra, 0(sp)	! line 2063
	addi	sp, sp, 40	! line 2063
	mv	t1, t0	! line 2063
	lw	t0, -16(sp)	! line 2064
	lw	t2, 0(t0)	! line 2064
	sw	t1, -36(sp)	! line 2064
	mv	tmp, ra	! line 2064
	mv	t0, t2	! line 2064
	subi	sp, sp, 40	! line 2064
	sw	ra, 0(sp)	! line 2064
	jal	ra, min_caml_create_array	! line 2064
	lw	ra, 0(sp)	! line 2064
	addi	sp, sp, 40	! line 2064
	mv	t1, hp	! line 2070
	addi	hp, hp, 8	! line 2070
	sw	t0, 4(t1)	! line 2070
	lw	t0, -36(sp)	! line 2070
	sw	t0, 0(t1)	! line 2070
	mv	t0, t1	! line 2070
	lw	t1, -32(sp)	! line 2070
	slli	t2, t1, 2	! line 2070
	lw	t3, -8(sp)	! line 2070
	add	t2, t3, t2	! line 2070
	sw	t0, 0(t2)	! line 2070
	subi	t0, t1, 1	! line 2071
	blt	t0, zero, bge_else.20969	! line 2069-2072
	li	t1, 3	! line 2063
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 2063
	sw	t0, -40(sp)	! line 2063
	mv	tmp, ra	! line 2063
	mv	t0, t1	! line 2063
	subi	sp, sp, 48	! line 2063
	sw	ra, 0(sp)	! line 2063
	jal	ra, min_caml_create_float_array	! line 2063
	lw	ra, 0(sp)	! line 2063
	addi	sp, sp, 48	! line 2063
	mv	t1, t0	! line 2063
	lw	t0, -16(sp)	! line 2064
	lw	t0, 0(t0)	! line 2064
	sw	t1, -44(sp)	! line 2064
	mv	tmp, ra	! line 2064
	subi	sp, sp, 48	! line 2064
	sw	ra, 0(sp)	! line 2064
	jal	ra, min_caml_create_array	! line 2064
	lw	ra, 0(sp)	! line 2064
	addi	sp, sp, 48	! line 2064
	mv	t1, hp	! line 2070
	addi	hp, hp, 8	! line 2070
	sw	t0, 4(t1)	! line 2070
	lw	t0, -44(sp)	! line 2070
	sw	t0, 0(t1)	! line 2070
	mv	t0, t1	! line 2070
	lw	t1, -40(sp)	! line 2070
	slli	t2, t1, 2	! line 2070
	lw	t3, -8(sp)	! line 2070
	add	t2, t3, t2	! line 2070
	sw	t0, 0(t2)	! line 2070
	subi	t1, t1, 1	! line 2071
	lw	t6, -4(sp)	! line 2071
	mv	t0, t3	! line 2071
	lw	tmp, 0(t6)	! line 2071
	jalr	%zero, tmp, 0	! line 2071
bge_else.20969:
	ret
bge_else.20968:
	ret
bge_else.20967:
	ret
bge_else.20966:
	ret
create_dirvecs.2991:
	lw	t1, 12(t6)	! line 0
	lw	t2, 8(t6)	! line 0
	lw	t3, 4(t6)	! line 0
	blt	t0, zero, bge_else.20974	! line 2076-2080
	li	t4, 120	! line 2077
	li	t5, 3	! line 2063
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 2063
	sw	t6, -4(sp)	! line 2063
	sw	t3, -8(sp)	! line 2063
	sw	t2, -12(sp)	! line 2063
	sw	t0, -16(sp)	! line 2063
	sw	t4, -20(sp)	! line 2063
	sw	t1, -24(sp)	! line 2063
	mv	tmp, ra	! line 2063
	mv	t0, t5	! line 2063
	subi	sp, sp, 32	! line 2063
	sw	ra, 0(sp)	! line 2063
	jal	ra, min_caml_create_float_array	! line 2063
	lw	ra, 0(sp)	! line 2063
	addi	sp, sp, 32	! line 2063
	mv	t1, t0	! line 2063
	lw	t0, -24(sp)	! line 2064
	lw	t2, 0(t0)	! line 2064
	sw	t1, -28(sp)	! line 2064
	mv	tmp, ra	! line 2064
	mv	t0, t2	! line 2064
	subi	sp, sp, 32	! line 2064
	sw	ra, 0(sp)	! line 2064
	jal	ra, min_caml_create_array	! line 2064
	lw	ra, 0(sp)	! line 2064
	addi	sp, sp, 32	! line 2064
	mv	t1, hp	! line 2077
	addi	hp, hp, 8	! line 2077
	sw	t0, 4(t1)	! line 2077
	lw	t0, -28(sp)	! line 2077
	sw	t0, 0(t1)	! line 2077
	lw	t0, -20(sp)	! line 2077
	mv	tmp, ra	! line 2077
	subi	sp, sp, 32	! line 2077
	sw	ra, 0(sp)	! line 2077
	jal	ra, min_caml_create_array	! line 2077
	lw	ra, 0(sp)	! line 2077
	addi	sp, sp, 32	! line 2077
	lw	t1, -16(sp)	! line 2077
	slli	t2, t1, 2	! line 2077
	lw	t3, -12(sp)	! line 2077
	add	t2, t3, t2	! line 2077
	sw	t0, 0(t2)	! line 2077
	slli	t0, t1, 2	! line 2078
	add	t0, t3, t0	! line 2078
	lw	t0, 0(t0)	! line 2078
	li	t2, 3	! line 2063
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 2063
	sw	t0, -32(sp)	! line 2063
	mv	tmp, ra	! line 2063
	mv	t0, t2	! line 2063
	subi	sp, sp, 40	! line 2063
	sw	ra, 0(sp)	! line 2063
	jal	ra, min_caml_create_float_array	! line 2063
	lw	ra, 0(sp)	! line 2063
	addi	sp, sp, 40	! line 2063
	mv	t1, t0	! line 2063
	lw	t0, -24(sp)	! line 2064
	lw	t2, 0(t0)	! line 2064
	sw	t1, -36(sp)	! line 2064
	mv	tmp, ra	! line 2064
	mv	t0, t2	! line 2064
	subi	sp, sp, 40	! line 2064
	sw	ra, 0(sp)	! line 2064
	jal	ra, min_caml_create_array	! line 2064
	lw	ra, 0(sp)	! line 2064
	addi	sp, sp, 40	! line 2064
	mv	t1, hp	! line 2070
	addi	hp, hp, 8	! line 2070
	sw	t0, 4(t1)	! line 2070
	lw	t0, -36(sp)	! line 2070
	sw	t0, 0(t1)	! line 2070
	mv	t0, t1	! line 2070
	lw	t1, -32(sp)	! line 2070
	sw	t0, 472(t1)	! line 2070
	li	t0, 3	! line 2063
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 2063
	mv	tmp, ra	! line 2063
	subi	sp, sp, 40	! line 2063
	sw	ra, 0(sp)	! line 2063
	jal	ra, min_caml_create_float_array	! line 2063
	lw	ra, 0(sp)	! line 2063
	addi	sp, sp, 40	! line 2063
	mv	t1, t0	! line 2063
	lw	t0, -24(sp)	! line 2064
	lw	t2, 0(t0)	! line 2064
	sw	t1, -40(sp)	! line 2064
	mv	tmp, ra	! line 2064
	mv	t0, t2	! line 2064
	subi	sp, sp, 48	! line 2064
	sw	ra, 0(sp)	! line 2064
	jal	ra, min_caml_create_array	! line 2064
	lw	ra, 0(sp)	! line 2064
	addi	sp, sp, 48	! line 2064
	mv	t1, hp	! line 2070
	addi	hp, hp, 8	! line 2070
	sw	t0, 4(t1)	! line 2070
	lw	t0, -40(sp)	! line 2070
	sw	t0, 0(t1)	! line 2070
	mv	t0, t1	! line 2070
	lw	t1, -32(sp)	! line 2070
	sw	t0, 468(t1)	! line 2070
	li	t0, 3	! line 2063
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 2063
	mv	tmp, ra	! line 2063
	subi	sp, sp, 48	! line 2063
	sw	ra, 0(sp)	! line 2063
	jal	ra, min_caml_create_float_array	! line 2063
	lw	ra, 0(sp)	! line 2063
	addi	sp, sp, 48	! line 2063
	mv	t1, t0	! line 2063
	lw	t0, -24(sp)	! line 2064
	lw	t2, 0(t0)	! line 2064
	sw	t1, -44(sp)	! line 2064
	mv	tmp, ra	! line 2064
	mv	t0, t2	! line 2064
	subi	sp, sp, 48	! line 2064
	sw	ra, 0(sp)	! line 2064
	jal	ra, min_caml_create_array	! line 2064
	lw	ra, 0(sp)	! line 2064
	addi	sp, sp, 48	! line 2064
	mv	t1, hp	! line 2070
	addi	hp, hp, 8	! line 2070
	sw	t0, 4(t1)	! line 2070
	lw	t0, -44(sp)	! line 2070
	sw	t0, 0(t1)	! line 2070
	mv	t0, t1	! line 2070
	lw	t1, -32(sp)	! line 2070
	sw	t0, 464(t1)	! line 2070
	li	t0, 115	! line 2071
	lw	t6, -8(sp)	! line 2078
	mv	t5, t1	! line 2078
	mv	t1, t0	! line 2078
	mv	t0, t5	! line 2078
	subi	sp, sp, 48	! line 2078
	sw	ra, 0(sp)	! line 2078
	lw	tmp, 0(t6)	! line 2078
	jalr	ra, tmp, 0	! line 2078
	lw	ra, 0(sp)	! line 2078
	addi	sp, sp, 48	! line 2078
	lw	t0, -16(sp)	! line 2079
	subi	t0, t0, 1	! line 2079
	blt	t0, zero, bge_else.20975	! line 2076-2080
	li	t1, 120	! line 2077
	li	t2, 3	! line 2063
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 2063
	sw	t0, -48(sp)	! line 2063
	sw	t1, -52(sp)	! line 2063
	mv	tmp, ra	! line 2063
	mv	t0, t2	! line 2063
	subi	sp, sp, 56	! line 2063
	sw	ra, 0(sp)	! line 2063
	jal	ra, min_caml_create_float_array	! line 2063
	lw	ra, 0(sp)	! line 2063
	addi	sp, sp, 56	! line 2063
	mv	t1, t0	! line 2063
	lw	t0, -24(sp)	! line 2064
	lw	t2, 0(t0)	! line 2064
	sw	t1, -56(sp)	! line 2064
	mv	tmp, ra	! line 2064
	mv	t0, t2	! line 2064
	subi	sp, sp, 64	! line 2064
	sw	ra, 0(sp)	! line 2064
	jal	ra, min_caml_create_array	! line 2064
	lw	ra, 0(sp)	! line 2064
	addi	sp, sp, 64	! line 2064
	mv	t1, hp	! line 2077
	addi	hp, hp, 8	! line 2077
	sw	t0, 4(t1)	! line 2077
	lw	t0, -56(sp)	! line 2077
	sw	t0, 0(t1)	! line 2077
	lw	t0, -52(sp)	! line 2077
	mv	tmp, ra	! line 2077
	subi	sp, sp, 64	! line 2077
	sw	ra, 0(sp)	! line 2077
	jal	ra, min_caml_create_array	! line 2077
	lw	ra, 0(sp)	! line 2077
	addi	sp, sp, 64	! line 2077
	lw	t1, -48(sp)	! line 2077
	slli	t2, t1, 2	! line 2077
	lw	t3, -12(sp)	! line 2077
	add	t2, t3, t2	! line 2077
	sw	t0, 0(t2)	! line 2077
	slli	t0, t1, 2	! line 2078
	add	t0, t3, t0	! line 2078
	lw	t0, 0(t0)	! line 2078
	li	t2, 3	! line 2063
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 2063
	sw	t0, -60(sp)	! line 2063
	mv	tmp, ra	! line 2063
	mv	t0, t2	! line 2063
	subi	sp, sp, 64	! line 2063
	sw	ra, 0(sp)	! line 2063
	jal	ra, min_caml_create_float_array	! line 2063
	lw	ra, 0(sp)	! line 2063
	addi	sp, sp, 64	! line 2063
	mv	t1, t0	! line 2063
	lw	t0, -24(sp)	! line 2064
	lw	t2, 0(t0)	! line 2064
	sw	t1, -64(sp)	! line 2064
	mv	tmp, ra	! line 2064
	mv	t0, t2	! line 2064
	subi	sp, sp, 72	! line 2064
	sw	ra, 0(sp)	! line 2064
	jal	ra, min_caml_create_array	! line 2064
	lw	ra, 0(sp)	! line 2064
	addi	sp, sp, 72	! line 2064
	mv	t1, hp	! line 2070
	addi	hp, hp, 8	! line 2070
	sw	t0, 4(t1)	! line 2070
	lw	t0, -64(sp)	! line 2070
	sw	t0, 0(t1)	! line 2070
	mv	t0, t1	! line 2070
	lw	t1, -60(sp)	! line 2070
	sw	t0, 472(t1)	! line 2070
	li	t0, 3	! line 2063
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 2063
	mv	tmp, ra	! line 2063
	subi	sp, sp, 72	! line 2063
	sw	ra, 0(sp)	! line 2063
	jal	ra, min_caml_create_float_array	! line 2063
	lw	ra, 0(sp)	! line 2063
	addi	sp, sp, 72	! line 2063
	mv	t1, t0	! line 2063
	lw	t0, -24(sp)	! line 2064
	lw	t0, 0(t0)	! line 2064
	sw	t1, -68(sp)	! line 2064
	mv	tmp, ra	! line 2064
	subi	sp, sp, 72	! line 2064
	sw	ra, 0(sp)	! line 2064
	jal	ra, min_caml_create_array	! line 2064
	lw	ra, 0(sp)	! line 2064
	addi	sp, sp, 72	! line 2064
	mv	t1, hp	! line 2070
	addi	hp, hp, 8	! line 2070
	sw	t0, 4(t1)	! line 2070
	lw	t0, -68(sp)	! line 2070
	sw	t0, 0(t1)	! line 2070
	mv	t0, t1	! line 2070
	lw	t1, -60(sp)	! line 2070
	sw	t0, 468(t1)	! line 2070
	li	t0, 116	! line 2071
	lw	t6, -8(sp)	! line 2078
	mv	t5, t1	! line 2078
	mv	t1, t0	! line 2078
	mv	t0, t5	! line 2078
	subi	sp, sp, 72	! line 2078
	sw	ra, 0(sp)	! line 2078
	lw	tmp, 0(t6)	! line 2078
	jalr	ra, tmp, 0	! line 2078
	lw	ra, 0(sp)	! line 2078
	addi	sp, sp, 72	! line 2078
	lw	t0, -48(sp)	! line 2079
	subi	t0, t0, 1	! line 2079
	lw	t6, -4(sp)	! line 2079
	lw	tmp, 0(t6)	! line 2079
	jalr	%zero, tmp, 0	! line 2079
bge_else.20975:
	ret
bge_else.20974:
	ret
init_dirvec_constants.2993:
	lw	t2, 12(t6)	! line 0
	lw	t3, 8(t6)	! line 0
	lw	t4, 4(t6)	! line 0
	blt	t1, zero, bge_else.20978	! line 2086-2089
	slli	t5, t1, 2	! line 2087
	add	t5, t0, t5	! line 2087
	lw	t5, 0(t5)	! line 2087
	lw	s0, 0(t3)	! line 1015
	subi	s0, s0, 1	! line 1015
	sw	t6, -4(sp)	! line 2087
	sw	t4, -8(sp)	! line 2087
	sw	t2, -12(sp)	! line 2087
	sw	t3, -16(sp)	! line 2087
	sw	t0, -20(sp)	! line 2087
	sw	t1, -24(sp)	! line 2087
	mv	t1, s0	! line 2087
	mv	t0, t5	! line 2087
	mv	t6, t4	! line 2087
	subi	sp, sp, 32	! line 2087
	sw	ra, 0(sp)	! line 2087
	lw	tmp, 0(t6)	! line 2087
	jalr	ra, tmp, 0	! line 2087
	lw	ra, 0(sp)	! line 2087
	addi	sp, sp, 32	! line 2087
	li	t0, 1	! line 2088
	lw	t1, -24(sp)	! line 2088
	subi	t1, t1, 1	! line 2088
	blt	t1, zero, bge_else.20979	! line 2086-2089
	slli	t2, t1, 2	! line 2087
	lw	t3, -20(sp)	! line 2087
	add	t2, t3, t2	! line 2087
	lw	t2, 0(t2)	! line 2087
	lw	t4, -16(sp)	! line 1015
	lw	t5, 0(t4)	! line 1015
	subi	t5, t5, 1	! line 1015
	sw	t1, -28(sp)	! line 2087
	blt	t5, zero, bge_else.20980	! line 2087
	slli	t6, t5, 2	! line 999
	lw	s0, -12(sp)	! line 999
	add	t6, s0, t6	! line 999
	lw	t6, 0(t6)	! line 999
	lw	s1, 4(t2)	! line 1000-1010
	lw	s2, 0(t2)	! line 409
	lw	s0, 4(t6)	! line 403
	sw	t2, -32(sp)	! line 1003-1008
	bne	s0, t0, beq_else.20982	! line 1003-1008
	sw	s1, -36(sp)	! line 1004
	sw	t5, -40(sp)	! line 1004
	mv	tmp, ra	! line 1004
	mv	t1, t6	! line 1004
	mv	t0, s2	! line 1004
	subi	sp, sp, 48	! line 1004
	sw	ra, 0(sp)	! line 1004
	jal	ra, setup_rect_table.2762	! line 1004
	lw	ra, 0(sp)	! line 1004
	addi	sp, sp, 48	! line 1004
	lw	t1, -40(sp)	! line 1004
	slli	t2, t1, 2	! line 1004
	lw	t3, -36(sp)	! line 1004
	add	t2, t3, t2	! line 1004
	sw	t0, 0(t2)	! line 1004
	jal	%zero, beq_cont.20983	! line 1003-1008
beq_else.20982:
	li	t0, 2	! line 1005
	bne	s0, t0, beq_else.20984	! line 1005-1008
	sw	s1, -36(sp)	! line 1006
	sw	t5, -40(sp)	! line 1006
	mv	tmp, ra	! line 1006
	mv	t1, t6	! line 1006
	mv	t0, s2	! line 1006
	subi	sp, sp, 48	! line 1006
	sw	ra, 0(sp)	! line 1006
	jal	ra, setup_surface_table.2765	! line 1006
	lw	ra, 0(sp)	! line 1006
	addi	sp, sp, 48	! line 1006
	lw	t1, -40(sp)	! line 1006
	slli	t2, t1, 2	! line 1006
	lw	t3, -36(sp)	! line 1006
	add	t2, t3, t2	! line 1006
	sw	t0, 0(t2)	! line 1006
	jal	%zero, beq_cont.20985	! line 1005-1008
beq_else.20984:
	sw	s1, -36(sp)	! line 1008
	sw	t5, -40(sp)	! line 1008
	mv	tmp, ra	! line 1008
	mv	t1, t6	! line 1008
	mv	t0, s2	! line 1008
	subi	sp, sp, 48	! line 1008
	sw	ra, 0(sp)	! line 1008
	jal	ra, setup_second_table.2768	! line 1008
	lw	ra, 0(sp)	! line 1008
	addi	sp, sp, 48	! line 1008
	lw	t1, -40(sp)	! line 1008
	slli	t2, t1, 2	! line 1008
	lw	t3, -36(sp)	! line 1008
	add	t2, t3, t2	! line 1008
	sw	t0, 0(t2)	! line 1008
beq_cont.20985:
beq_cont.20983:
	subi	t1, t1, 1	! line 1010
	lw	t0, -32(sp)	! line 1010
	lw	t6, -8(sp)	! line 1010
	subi	sp, sp, 48	! line 1010
	sw	ra, 0(sp)	! line 1010
	lw	tmp, 0(t6)	! line 1010
	jalr	ra, tmp, 0	! line 1010
	lw	ra, 0(sp)	! line 1010
	addi	sp, sp, 48	! line 1010
	jal	%zero, bge_cont.20981	! line 2087
bge_else.20980:
bge_cont.20981:
	lw	t0, -28(sp)	! line 2088
	subi	t0, t0, 1	! line 2088
	blt	t0, zero, bge_else.20986	! line 2086-2089
	slli	t1, t0, 2	! line 2087
	lw	t2, -20(sp)	! line 2087
	add	t1, t2, t1	! line 2087
	lw	t1, 0(t1)	! line 2087
	lw	t3, -16(sp)	! line 1015
	lw	t4, 0(t3)	! line 1015
	subi	t4, t4, 1	! line 1015
	lw	t6, -8(sp)	! line 2087
	sw	t0, -44(sp)	! line 2087
	mv	t0, t1	! line 2087
	mv	t1, t4	! line 2087
	subi	sp, sp, 48	! line 2087
	sw	ra, 0(sp)	! line 2087
	lw	tmp, 0(t6)	! line 2087
	jalr	ra, tmp, 0	! line 2087
	lw	ra, 0(sp)	! line 2087
	addi	sp, sp, 48	! line 2087
	li	t0, 1	! line 2088
	lw	t1, -44(sp)	! line 2088
	subi	t1, t1, 1	! line 2088
	blt	t1, zero, bge_else.20987	! line 2086-2089
	slli	t2, t1, 2	! line 2087
	lw	t3, -20(sp)	! line 2087
	add	t2, t3, t2	! line 2087
	lw	t2, 0(t2)	! line 2087
	lw	t4, -16(sp)	! line 1015
	lw	t4, 0(t4)	! line 1015
	subi	t4, t4, 1	! line 1015
	sw	t1, -48(sp)	! line 2087
	blt	t4, zero, bge_else.20988	! line 2087
	slli	t5, t4, 2	! line 999
	lw	t6, -12(sp)	! line 999
	add	t5, t6, t5	! line 999
	lw	t5, 0(t5)	! line 999
	lw	t6, 4(t2)	! line 1000-1010
	lw	s0, 0(t2)	! line 409
	lw	s1, 4(t5)	! line 403
	sw	t2, -52(sp)	! line 1003-1008
	bne	s1, t0, beq_else.20990	! line 1003-1008
	sw	t6, -56(sp)	! line 1004
	sw	t4, -60(sp)	! line 1004
	mv	tmp, ra	! line 1004
	mv	t1, t5	! line 1004
	mv	t0, s0	! line 1004
	subi	sp, sp, 64	! line 1004
	sw	ra, 0(sp)	! line 1004
	jal	ra, setup_rect_table.2762	! line 1004
	lw	ra, 0(sp)	! line 1004
	addi	sp, sp, 64	! line 1004
	lw	t1, -60(sp)	! line 1004
	slli	t2, t1, 2	! line 1004
	lw	t3, -56(sp)	! line 1004
	add	t2, t3, t2	! line 1004
	sw	t0, 0(t2)	! line 1004
	jal	%zero, beq_cont.20991	! line 1003-1008
beq_else.20990:
	li	t0, 2	! line 1005
	bne	s1, t0, beq_else.20992	! line 1005-1008
	sw	t6, -56(sp)	! line 1006
	sw	t4, -60(sp)	! line 1006
	mv	tmp, ra	! line 1006
	mv	t1, t5	! line 1006
	mv	t0, s0	! line 1006
	subi	sp, sp, 64	! line 1006
	sw	ra, 0(sp)	! line 1006
	jal	ra, setup_surface_table.2765	! line 1006
	lw	ra, 0(sp)	! line 1006
	addi	sp, sp, 64	! line 1006
	lw	t1, -60(sp)	! line 1006
	slli	t2, t1, 2	! line 1006
	lw	t3, -56(sp)	! line 1006
	add	t2, t3, t2	! line 1006
	sw	t0, 0(t2)	! line 1006
	jal	%zero, beq_cont.20993	! line 1005-1008
beq_else.20992:
	sw	t6, -56(sp)	! line 1008
	sw	t4, -60(sp)	! line 1008
	mv	tmp, ra	! line 1008
	mv	t1, t5	! line 1008
	mv	t0, s0	! line 1008
	subi	sp, sp, 64	! line 1008
	sw	ra, 0(sp)	! line 1008
	jal	ra, setup_second_table.2768	! line 1008
	lw	ra, 0(sp)	! line 1008
	addi	sp, sp, 64	! line 1008
	lw	t1, -60(sp)	! line 1008
	slli	t2, t1, 2	! line 1008
	lw	t3, -56(sp)	! line 1008
	add	t2, t3, t2	! line 1008
	sw	t0, 0(t2)	! line 1008
beq_cont.20993:
beq_cont.20991:
	subi	t1, t1, 1	! line 1010
	lw	t0, -52(sp)	! line 1010
	lw	t6, -8(sp)	! line 1010
	subi	sp, sp, 64	! line 1010
	sw	ra, 0(sp)	! line 1010
	lw	tmp, 0(t6)	! line 1010
	jalr	ra, tmp, 0	! line 1010
	lw	ra, 0(sp)	! line 1010
	addi	sp, sp, 64	! line 1010
	jal	%zero, bge_cont.20989	! line 2087
bge_else.20988:
bge_cont.20989:
	lw	t0, -48(sp)	! line 2088
	subi	t1, t0, 1	! line 2088
	lw	t0, -20(sp)	! line 2088
	lw	t6, -4(sp)	! line 2088
	lw	tmp, 0(t6)	! line 2088
	jalr	%zero, tmp, 0	! line 2088
bge_else.20987:
	ret
bge_else.20986:
	ret
bge_else.20979:
	ret
bge_else.20978:
	ret
init_vecset_constants.2996:
	lw	t1, 20(t6)	! line 0
	lw	t2, 16(t6)	! line 0
	lw	t3, 12(t6)	! line 0
	lw	t4, 8(t6)	! line 0
	lw	t5, 4(t6)	! line 0
	blt	t0, zero, bge_else.20998	! line 2093-2096
	slli	s0, t0, 2	! line 2094
	add	s0, t5, s0	! line 2094
	lw	s0, 0(s0)	! line 2094
	lw	s1, 476(s0)	! line 2087
	lw	s2, 0(t2)	! line 1015
	sw	t6, -4(sp)	! line 1015
	li	t6, 1	! line 1015
	subi	s2, s2, 1	! line 1015
	sw	t5, -8(sp)	! line 2087
	sw	t0, -12(sp)	! line 2087
	sw	t4, -16(sp)	! line 2087
	sw	t1, -20(sp)	! line 2087
	sw	t3, -24(sp)	! line 2087
	sw	t2, -28(sp)	! line 2087
	sw	s0, -32(sp)	! line 2087
	blt	s2, zero, bge_else.20999	! line 2087
	slli	t5, s2, 2	! line 999
	add	t5, t1, t5	! line 999
	lw	t5, 0(t5)	! line 999
	lw	t0, 4(s1)	! line 1000-1010
	lw	t4, 0(s1)	! line 409
	lw	t1, 4(t5)	! line 403
	sw	s1, -36(sp)	! line 1003-1008
	bne	t1, t6, beq_else.21001	! line 1003-1008
	sw	t0, -40(sp)	! line 1004
	sw	s2, -44(sp)	! line 1004
	mv	tmp, ra	! line 1004
	mv	t1, t5	! line 1004
	mv	t0, t4	! line 1004
	subi	sp, sp, 48	! line 1004
	sw	ra, 0(sp)	! line 1004
	jal	ra, setup_rect_table.2762	! line 1004
	lw	ra, 0(sp)	! line 1004
	addi	sp, sp, 48	! line 1004
	lw	t1, -44(sp)	! line 1004
	slli	t2, t1, 2	! line 1004
	lw	t3, -40(sp)	! line 1004
	add	t2, t3, t2	! line 1004
	sw	t0, 0(t2)	! line 1004
	jal	%zero, beq_cont.21002	! line 1003-1008
beq_else.21001:
	li	t6, 2	! line 1005
	bne	t1, t6, beq_else.21003	! line 1005-1008
	sw	t0, -40(sp)	! line 1006
	sw	s2, -44(sp)	! line 1006
	mv	tmp, ra	! line 1006
	mv	t1, t5	! line 1006
	mv	t0, t4	! line 1006
	subi	sp, sp, 48	! line 1006
	sw	ra, 0(sp)	! line 1006
	jal	ra, setup_surface_table.2765	! line 1006
	lw	ra, 0(sp)	! line 1006
	addi	sp, sp, 48	! line 1006
	lw	t1, -44(sp)	! line 1006
	slli	t2, t1, 2	! line 1006
	lw	t3, -40(sp)	! line 1006
	add	t2, t3, t2	! line 1006
	sw	t0, 0(t2)	! line 1006
	jal	%zero, beq_cont.21004	! line 1005-1008
beq_else.21003:
	sw	t0, -40(sp)	! line 1008
	sw	s2, -44(sp)	! line 1008
	mv	tmp, ra	! line 1008
	mv	t1, t5	! line 1008
	mv	t0, t4	! line 1008
	subi	sp, sp, 48	! line 1008
	sw	ra, 0(sp)	! line 1008
	jal	ra, setup_second_table.2768	! line 1008
	lw	ra, 0(sp)	! line 1008
	addi	sp, sp, 48	! line 1008
	lw	t1, -44(sp)	! line 1008
	slli	t2, t1, 2	! line 1008
	lw	t3, -40(sp)	! line 1008
	add	t2, t3, t2	! line 1008
	sw	t0, 0(t2)	! line 1008
beq_cont.21004:
beq_cont.21002:
	subi	t1, t1, 1	! line 1010
	lw	t0, -36(sp)	! line 1010
	lw	t6, -24(sp)	! line 1010
	subi	sp, sp, 48	! line 1010
	sw	ra, 0(sp)	! line 1010
	lw	tmp, 0(t6)	! line 1010
	jalr	ra, tmp, 0	! line 1010
	lw	ra, 0(sp)	! line 1010
	addi	sp, sp, 48	! line 1010
	jal	%zero, bge_cont.21000	! line 2087
bge_else.20999:
bge_cont.21000:
	lw	t0, -32(sp)	! line 2087
	lw	t1, 472(t0)	! line 2087
	lw	t2, -28(sp)	! line 1015
	lw	t3, 0(t2)	! line 1015
	subi	t3, t3, 1	! line 1015
	lw	t6, -24(sp)	! line 2087
	mv	t0, t1	! line 2087
	mv	t1, t3	! line 2087
	subi	sp, sp, 48	! line 2087
	sw	ra, 0(sp)	! line 2087
	lw	tmp, 0(t6)	! line 2087
	jalr	ra, tmp, 0	! line 2087
	lw	ra, 0(sp)	! line 2087
	addi	sp, sp, 48	! line 2087
	lw	t0, -32(sp)	! line 2087
	lw	t1, 468(t0)	! line 2087
	lw	t2, -28(sp)	! line 1015
	lw	t3, 0(t2)	! line 1015
	li	t4, 1	! line 1015
	subi	t3, t3, 1	! line 1015
	blt	t3, zero, bge_else.21005	! line 2087
	slli	t5, t3, 2	! line 999
	lw	t6, -20(sp)	! line 999
	add	t5, t6, t5	! line 999
	lw	t5, 0(t5)	! line 999
	lw	s0, 4(t1)	! line 1000-1010
	lw	s1, 0(t1)	! line 409
	lw	s2, 4(t5)	! line 403
	sw	t1, -48(sp)	! line 1003-1008
	bne	s2, t4, beq_else.21007	! line 1003-1008
	sw	s0, -52(sp)	! line 1004
	sw	t3, -56(sp)	! line 1004
	mv	tmp, ra	! line 1004
	mv	t1, t5	! line 1004
	mv	t0, s1	! line 1004
	subi	sp, sp, 64	! line 1004
	sw	ra, 0(sp)	! line 1004
	jal	ra, setup_rect_table.2762	! line 1004
	lw	ra, 0(sp)	! line 1004
	addi	sp, sp, 64	! line 1004
	lw	t1, -56(sp)	! line 1004
	slli	t2, t1, 2	! line 1004
	lw	t3, -52(sp)	! line 1004
	add	t2, t3, t2	! line 1004
	sw	t0, 0(t2)	! line 1004
	jal	%zero, beq_cont.21008	! line 1003-1008
beq_else.21007:
	li	t4, 2	! line 1005
	bne	s2, t4, beq_else.21009	! line 1005-1008
	sw	s0, -52(sp)	! line 1006
	sw	t3, -56(sp)	! line 1006
	mv	tmp, ra	! line 1006
	mv	t1, t5	! line 1006
	mv	t0, s1	! line 1006
	subi	sp, sp, 64	! line 1006
	sw	ra, 0(sp)	! line 1006
	jal	ra, setup_surface_table.2765	! line 1006
	lw	ra, 0(sp)	! line 1006
	addi	sp, sp, 64	! line 1006
	lw	t1, -56(sp)	! line 1006
	slli	t2, t1, 2	! line 1006
	lw	t3, -52(sp)	! line 1006
	add	t2, t3, t2	! line 1006
	sw	t0, 0(t2)	! line 1006
	jal	%zero, beq_cont.21010	! line 1005-1008
beq_else.21009:
	sw	s0, -52(sp)	! line 1008
	sw	t3, -56(sp)	! line 1008
	mv	tmp, ra	! line 1008
	mv	t1, t5	! line 1008
	mv	t0, s1	! line 1008
	subi	sp, sp, 64	! line 1008
	sw	ra, 0(sp)	! line 1008
	jal	ra, setup_second_table.2768	! line 1008
	lw	ra, 0(sp)	! line 1008
	addi	sp, sp, 64	! line 1008
	lw	t1, -56(sp)	! line 1008
	slli	t2, t1, 2	! line 1008
	lw	t3, -52(sp)	! line 1008
	add	t2, t3, t2	! line 1008
	sw	t0, 0(t2)	! line 1008
beq_cont.21010:
beq_cont.21008:
	subi	t1, t1, 1	! line 1010
	lw	t0, -48(sp)	! line 1010
	lw	t6, -24(sp)	! line 1010
	subi	sp, sp, 64	! line 1010
	sw	ra, 0(sp)	! line 1010
	lw	tmp, 0(t6)	! line 1010
	jalr	ra, tmp, 0	! line 1010
	lw	ra, 0(sp)	! line 1010
	addi	sp, sp, 64	! line 1010
	jal	%zero, bge_cont.21006	! line 2087
bge_else.21005:
bge_cont.21006:
	li	t1, 116	! line 2088
	lw	t0, -32(sp)	! line 2094
	lw	t6, -16(sp)	! line 2094
	subi	sp, sp, 64	! line 2094
	sw	ra, 0(sp)	! line 2094
	lw	tmp, 0(t6)	! line 2094
	jalr	ra, tmp, 0	! line 2094
	lw	ra, 0(sp)	! line 2094
	addi	sp, sp, 64	! line 2094
	lw	t0, -12(sp)	! line 2095
	subi	t0, t0, 1	! line 2095
	blt	t0, zero, bge_else.21011	! line 2093-2096
	slli	t1, t0, 2	! line 2094
	lw	t2, -8(sp)	! line 2094
	add	t1, t2, t1	! line 2094
	lw	t1, 0(t1)	! line 2094
	lw	t3, 476(t1)	! line 2087
	lw	t4, -28(sp)	! line 1015
	lw	t5, 0(t4)	! line 1015
	subi	t5, t5, 1	! line 1015
	lw	t6, -24(sp)	! line 2087
	sw	t0, -60(sp)	! line 2087
	sw	t1, -64(sp)	! line 2087
	mv	t1, t5	! line 2087
	mv	t0, t3	! line 2087
	subi	sp, sp, 72	! line 2087
	sw	ra, 0(sp)	! line 2087
	lw	tmp, 0(t6)	! line 2087
	jalr	ra, tmp, 0	! line 2087
	lw	ra, 0(sp)	! line 2087
	addi	sp, sp, 72	! line 2087
	lw	t0, -64(sp)	! line 2087
	lw	t1, 472(t0)	! line 2087
	lw	t2, -28(sp)	! line 1015
	lw	t3, 0(t2)	! line 1015
	li	t4, 1	! line 1015
	subi	t3, t3, 1	! line 1015
	blt	t3, zero, bge_else.21012	! line 2087
	slli	t5, t3, 2	! line 999
	lw	t6, -20(sp)	! line 999
	add	t5, t6, t5	! line 999
	lw	t5, 0(t5)	! line 999
	lw	s0, 4(t1)	! line 1000-1010
	lw	s1, 0(t1)	! line 409
	lw	s2, 4(t5)	! line 403
	sw	t1, -68(sp)	! line 1003-1008
	bne	s2, t4, beq_else.21014	! line 1003-1008
	sw	s0, -72(sp)	! line 1004
	sw	t3, -76(sp)	! line 1004
	mv	tmp, ra	! line 1004
	mv	t1, t5	! line 1004
	mv	t0, s1	! line 1004
	subi	sp, sp, 80	! line 1004
	sw	ra, 0(sp)	! line 1004
	jal	ra, setup_rect_table.2762	! line 1004
	lw	ra, 0(sp)	! line 1004
	addi	sp, sp, 80	! line 1004
	lw	t1, -76(sp)	! line 1004
	slli	t2, t1, 2	! line 1004
	lw	t3, -72(sp)	! line 1004
	add	t2, t3, t2	! line 1004
	sw	t0, 0(t2)	! line 1004
	jal	%zero, beq_cont.21015	! line 1003-1008
beq_else.21014:
	li	t4, 2	! line 1005
	bne	s2, t4, beq_else.21016	! line 1005-1008
	sw	s0, -72(sp)	! line 1006
	sw	t3, -76(sp)	! line 1006
	mv	tmp, ra	! line 1006
	mv	t1, t5	! line 1006
	mv	t0, s1	! line 1006
	subi	sp, sp, 80	! line 1006
	sw	ra, 0(sp)	! line 1006
	jal	ra, setup_surface_table.2765	! line 1006
	lw	ra, 0(sp)	! line 1006
	addi	sp, sp, 80	! line 1006
	lw	t1, -76(sp)	! line 1006
	slli	t2, t1, 2	! line 1006
	lw	t3, -72(sp)	! line 1006
	add	t2, t3, t2	! line 1006
	sw	t0, 0(t2)	! line 1006
	jal	%zero, beq_cont.21017	! line 1005-1008
beq_else.21016:
	sw	s0, -72(sp)	! line 1008
	sw	t3, -76(sp)	! line 1008
	mv	tmp, ra	! line 1008
	mv	t1, t5	! line 1008
	mv	t0, s1	! line 1008
	subi	sp, sp, 80	! line 1008
	sw	ra, 0(sp)	! line 1008
	jal	ra, setup_second_table.2768	! line 1008
	lw	ra, 0(sp)	! line 1008
	addi	sp, sp, 80	! line 1008
	lw	t1, -76(sp)	! line 1008
	slli	t2, t1, 2	! line 1008
	lw	t3, -72(sp)	! line 1008
	add	t2, t3, t2	! line 1008
	sw	t0, 0(t2)	! line 1008
beq_cont.21017:
beq_cont.21015:
	subi	t1, t1, 1	! line 1010
	lw	t0, -68(sp)	! line 1010
	lw	t6, -24(sp)	! line 1010
	subi	sp, sp, 80	! line 1010
	sw	ra, 0(sp)	! line 1010
	lw	tmp, 0(t6)	! line 1010
	jalr	ra, tmp, 0	! line 1010
	lw	ra, 0(sp)	! line 1010
	addi	sp, sp, 80	! line 1010
	jal	%zero, bge_cont.21013	! line 2087
bge_else.21012:
bge_cont.21013:
	li	t1, 117	! line 2088
	lw	t0, -64(sp)	! line 2094
	lw	t6, -16(sp)	! line 2094
	subi	sp, sp, 80	! line 2094
	sw	ra, 0(sp)	! line 2094
	lw	tmp, 0(t6)	! line 2094
	jalr	ra, tmp, 0	! line 2094
	lw	ra, 0(sp)	! line 2094
	addi	sp, sp, 80	! line 2094
	li	t0, 1	! line 2095
	lw	t1, -60(sp)	! line 2095
	subi	t1, t1, 1	! line 2095
	blt	t1, zero, bge_else.21018	! line 2093-2096
	slli	t2, t1, 2	! line 2094
	lw	t3, -8(sp)	! line 2094
	add	t2, t3, t2	! line 2094
	lw	t2, 0(t2)	! line 2094
	lw	t4, 476(t2)	! line 2087
	lw	t5, -28(sp)	! line 1015
	lw	t5, 0(t5)	! line 1015
	subi	t5, t5, 1	! line 1015
	sw	t1, -80(sp)	! line 2087
	sw	t2, -84(sp)	! line 2087
	blt	t5, zero, bge_else.21019	! line 2087
	slli	t6, t5, 2	! line 999
	lw	s0, -20(sp)	! line 999
	add	t6, s0, t6	! line 999
	lw	t6, 0(t6)	! line 999
	lw	s0, 4(t4)	! line 1000-1010
	lw	s1, 0(t4)	! line 409
	lw	s2, 4(t6)	! line 403
	sw	t4, -88(sp)	! line 1003-1008
	bne	s2, t0, beq_else.21021	! line 1003-1008
	sw	s0, -92(sp)	! line 1004
	sw	t5, -96(sp)	! line 1004
	mv	tmp, ra	! line 1004
	mv	t1, t6	! line 1004
	mv	t0, s1	! line 1004
	subi	sp, sp, 104	! line 1004
	sw	ra, 0(sp)	! line 1004
	jal	ra, setup_rect_table.2762	! line 1004
	lw	ra, 0(sp)	! line 1004
	addi	sp, sp, 104	! line 1004
	lw	t1, -96(sp)	! line 1004
	slli	t2, t1, 2	! line 1004
	lw	t3, -92(sp)	! line 1004
	add	t2, t3, t2	! line 1004
	sw	t0, 0(t2)	! line 1004
	jal	%zero, beq_cont.21022	! line 1003-1008
beq_else.21021:
	li	t0, 2	! line 1005
	bne	s2, t0, beq_else.21023	! line 1005-1008
	sw	s0, -92(sp)	! line 1006
	sw	t5, -96(sp)	! line 1006
	mv	tmp, ra	! line 1006
	mv	t1, t6	! line 1006
	mv	t0, s1	! line 1006
	subi	sp, sp, 104	! line 1006
	sw	ra, 0(sp)	! line 1006
	jal	ra, setup_surface_table.2765	! line 1006
	lw	ra, 0(sp)	! line 1006
	addi	sp, sp, 104	! line 1006
	lw	t1, -96(sp)	! line 1006
	slli	t2, t1, 2	! line 1006
	lw	t3, -92(sp)	! line 1006
	add	t2, t3, t2	! line 1006
	sw	t0, 0(t2)	! line 1006
	jal	%zero, beq_cont.21024	! line 1005-1008
beq_else.21023:
	sw	s0, -92(sp)	! line 1008
	sw	t5, -96(sp)	! line 1008
	mv	tmp, ra	! line 1008
	mv	t1, t6	! line 1008
	mv	t0, s1	! line 1008
	subi	sp, sp, 104	! line 1008
	sw	ra, 0(sp)	! line 1008
	jal	ra, setup_second_table.2768	! line 1008
	lw	ra, 0(sp)	! line 1008
	addi	sp, sp, 104	! line 1008
	lw	t1, -96(sp)	! line 1008
	slli	t2, t1, 2	! line 1008
	lw	t3, -92(sp)	! line 1008
	add	t2, t3, t2	! line 1008
	sw	t0, 0(t2)	! line 1008
beq_cont.21024:
beq_cont.21022:
	subi	t1, t1, 1	! line 1010
	lw	t0, -88(sp)	! line 1010
	lw	t6, -24(sp)	! line 1010
	subi	sp, sp, 104	! line 1010
	sw	ra, 0(sp)	! line 1010
	lw	tmp, 0(t6)	! line 1010
	jalr	ra, tmp, 0	! line 1010
	lw	ra, 0(sp)	! line 1010
	addi	sp, sp, 104	! line 1010
	jal	%zero, bge_cont.21020	! line 2087
bge_else.21019:
bge_cont.21020:
	li	t1, 118	! line 2088
	lw	t0, -84(sp)	! line 2094
	lw	t6, -16(sp)	! line 2094
	subi	sp, sp, 104	! line 2094
	sw	ra, 0(sp)	! line 2094
	lw	tmp, 0(t6)	! line 2094
	jalr	ra, tmp, 0	! line 2094
	lw	ra, 0(sp)	! line 2094
	addi	sp, sp, 104	! line 2094
	lw	t0, -80(sp)	! line 2095
	subi	t0, t0, 1	! line 2095
	blt	t0, zero, bge_else.21025	! line 2093-2096
	slli	t1, t0, 2	! line 2094
	lw	t2, -8(sp)	! line 2094
	add	t1, t2, t1	! line 2094
	lw	t1, 0(t1)	! line 2094
	li	t2, 119	! line 2094
	lw	t6, -16(sp)	! line 2094
	sw	t0, -100(sp)	! line 2094
	mv	t0, t1	! line 2094
	mv	t1, t2	! line 2094
	subi	sp, sp, 104	! line 2094
	sw	ra, 0(sp)	! line 2094
	lw	tmp, 0(t6)	! line 2094
	jalr	ra, tmp, 0	! line 2094
	lw	ra, 0(sp)	! line 2094
	addi	sp, sp, 104	! line 2094
	lw	t0, -100(sp)	! line 2095
	subi	t0, t0, 1	! line 2095
	lw	t6, -4(sp)	! line 2095
	lw	tmp, 0(t6)	! line 2095
	jalr	%zero, tmp, 0	! line 2095
bge_else.21025:
	ret
bge_else.21018:
	ret
bge_else.21011:
	ret
bge_else.20998:
	ret
setup_rect_reflection.3007:
	lw	t2, 24(t6)	! line 0
	lw	t3, 20(t6)	! line 0
	lw	t4, 16(t6)	! line 0
	lw	t5, 12(t6)	! line 0
	lw	s0, 8(t6)	! line 0
	lw	t6, 4(t6)	! line 0
	slli	t0, t0, 2	! line 2118
	lw	s1, 0(t4)	! line 2119
	la	tmp, l.14373
	flw	f0, 0(tmp)	! line 2120
	lw	t1, 28(t1)	! line 2120
	flw	f1, 0(t1)	! line 2120
	fsub	f0, f0, f1	! line 2120
	flw	f1, 0(s0)	! line 2121
	fneg	f1, f1	! line 2121
	flw	f2, 4(s0)	! line 2122
	fneg	f2, f2	! line 2122
	flw	f3, 8(s0)	! line 2123
	fneg	f3, f3	! line 2123
	addi	t1, t0, 1	! line 2124
	flw	f4, 0(s0)	! line 2124
	li	s2, 3	! line 2063
	la	tmp, l.14330
	flw	f5, 0(tmp)	! line 2063
	sw	t4, -4(sp)	! line 2063
	fsw	f1, -8(sp)	! line 2063
	sw	s0, -12(sp)	! line 2063
	sw	t0, -16(sp)	! line 2063
	sw	t2, -20(sp)	! line 2063
	sw	s1, -24(sp)	! line 2063
	sw	t1, -28(sp)	! line 2063
	fsw	f0, -32(sp)	! line 2063
	sw	t6, -36(sp)	! line 2063
	sw	t3, -40(sp)	! line 2063
	fsw	f3, -44(sp)	! line 2063
	fsw	f2, -48(sp)	! line 2063
	fsw	f4, -52(sp)	! line 2063
	sw	t5, -56(sp)	! line 2063
	mv	tmp, ra	! line 2063
	mv	t0, s2	! line 2063
	fmv	f0, f5	! line 2063
	subi	sp, sp, 64	! line 2063
	sw	ra, 0(sp)	! line 2063
	jal	ra, min_caml_create_float_array	! line 2063
	lw	ra, 0(sp)	! line 2063
	addi	sp, sp, 64	! line 2063
	mv	t1, t0	! line 2063
	lw	t0, -56(sp)	! line 2064
	lw	t2, 0(t0)	! line 2064
	sw	t1, -60(sp)	! line 2064
	mv	tmp, ra	! line 2064
	mv	t0, t2	! line 2064
	subi	sp, sp, 64	! line 2064
	sw	ra, 0(sp)	! line 2064
	jal	ra, min_caml_create_array	! line 2064
	lw	ra, 0(sp)	! line 2064
	addi	sp, sp, 64	! line 2064
	mv	t1, hp	! line 2109
	addi	hp, hp, 8	! line 2109
	sw	t0, 4(t1)	! line 2109
	lw	t2, -60(sp)	! line 2109
	sw	t2, 0(t1)	! line 2109
	flw	f0, -52(sp)	! line 42
	fsw	f0, 0(t2)	! line 42
	flw	f0, -48(sp)	! line 43
	fsw	f0, 4(t2)	! line 43
	flw	f1, -44(sp)	! line 2110
	fsw	f1, 8(t2)	! line 2110
	lw	t3, -56(sp)	! line 1015
	lw	t4, 0(t3)	! line 1015
	li	t5, 1	! line 1015
	subi	t4, t4, 1	! line 1015
	sw	t1, -64(sp)	! line 2111
	blt	t4, zero, bge_else.21030	! line 2111
	slli	t6, t4, 2	! line 999
	lw	s0, -40(sp)	! line 999
	add	t6, s0, t6	! line 999
	lw	t6, 0(t6)	! line 999
	lw	s1, 4(t6)	! line 1000-1010
	bne	s1, t5, beq_else.21032	! line 1003-1008
	sw	t0, -68(sp)	! line 1004
	sw	t4, -72(sp)	! line 1004
	mv	tmp, ra	! line 1004
	mv	t1, t6	! line 1004
	mv	t0, t2	! line 1004
	subi	sp, sp, 80	! line 1004
	sw	ra, 0(sp)	! line 1004
	jal	ra, setup_rect_table.2762	! line 1004
	lw	ra, 0(sp)	! line 1004
	addi	sp, sp, 80	! line 1004
	lw	t1, -72(sp)	! line 1004
	slli	t2, t1, 2	! line 1004
	lw	t3, -68(sp)	! line 1004
	add	t2, t3, t2	! line 1004
	sw	t0, 0(t2)	! line 1004
	jal	%zero, beq_cont.21033	! line 1003-1008
beq_else.21032:
	li	t5, 2	! line 1005
	bne	s1, t5, beq_else.21034	! line 1005-1008
	sw	t0, -68(sp)	! line 1006
	sw	t4, -72(sp)	! line 1006
	mv	tmp, ra	! line 1006
	mv	t1, t6	! line 1006
	mv	t0, t2	! line 1006
	subi	sp, sp, 80	! line 1006
	sw	ra, 0(sp)	! line 1006
	jal	ra, setup_surface_table.2765	! line 1006
	lw	ra, 0(sp)	! line 1006
	addi	sp, sp, 80	! line 1006
	lw	t1, -72(sp)	! line 1006
	slli	t2, t1, 2	! line 1006
	lw	t3, -68(sp)	! line 1006
	add	t2, t3, t2	! line 1006
	sw	t0, 0(t2)	! line 1006
	jal	%zero, beq_cont.21035	! line 1005-1008
beq_else.21034:
	sw	t0, -68(sp)	! line 1008
	sw	t4, -72(sp)	! line 1008
	mv	tmp, ra	! line 1008
	mv	t1, t6	! line 1008
	mv	t0, t2	! line 1008
	subi	sp, sp, 80	! line 1008
	sw	ra, 0(sp)	! line 1008
	jal	ra, setup_second_table.2768	! line 1008
	lw	ra, 0(sp)	! line 1008
	addi	sp, sp, 80	! line 1008
	lw	t1, -72(sp)	! line 1008
	slli	t2, t1, 2	! line 1008
	lw	t3, -68(sp)	! line 1008
	add	t2, t3, t2	! line 1008
	sw	t0, 0(t2)	! line 1008
beq_cont.21035:
beq_cont.21033:
	subi	t1, t1, 1	! line 1010
	lw	t0, -64(sp)	! line 1010
	lw	t6, -36(sp)	! line 1010
	subi	sp, sp, 80	! line 1010
	sw	ra, 0(sp)	! line 1010
	lw	tmp, 0(t6)	! line 1010
	jalr	ra, tmp, 0	! line 1010
	lw	ra, 0(sp)	! line 1010
	addi	sp, sp, 80	! line 1010
	jal	%zero, bge_cont.21031	! line 2111
bge_else.21030:
bge_cont.21031:
	mv	t0, hp	! line 2113
	addi	hp, hp, 16	! line 2113
	flw	f0, -32(sp)	! line 2113
	fsw	f0, 8(t0)	! line 2113
	lw	t1, -64(sp)	! line 2113
	sw	t1, 4(t0)	! line 2113
	lw	t1, -28(sp)	! line 2113
	sw	t1, 0(t0)	! line 2113
	lw	t1, -24(sp)	! line 2124
	slli	t2, t1, 2	! line 2124
	lw	t3, -20(sp)	! line 2124
	add	t2, t3, t2	! line 2124
	sw	t0, 0(t2)	! line 2124
	addi	t0, t1, 1	! line 2125
	lw	t2, -16(sp)	! line 2125
	addi	t4, t2, 2	! line 2125
	lw	t5, -12(sp)	! line 2125
	flw	f1, 4(t5)	! line 2125
	li	t6, 3	! line 2063
	la	tmp, l.14330
	flw	f2, 0(tmp)	! line 2063
	sw	t0, -76(sp)	! line 2063
	sw	t4, -80(sp)	! line 2063
	fsw	f1, -84(sp)	! line 2063
	mv	tmp, ra	! line 2063
	mv	t0, t6	! line 2063
	fmv	f0, f2	! line 2063
	subi	sp, sp, 88	! line 2063
	sw	ra, 0(sp)	! line 2063
	jal	ra, min_caml_create_float_array	! line 2063
	lw	ra, 0(sp)	! line 2063
	addi	sp, sp, 88	! line 2063
	mv	t1, t0	! line 2063
	lw	t0, -56(sp)	! line 2064
	lw	t2, 0(t0)	! line 2064
	sw	t1, -88(sp)	! line 2064
	mv	tmp, ra	! line 2064
	mv	t0, t2	! line 2064
	subi	sp, sp, 96	! line 2064
	sw	ra, 0(sp)	! line 2064
	jal	ra, min_caml_create_array	! line 2064
	lw	ra, 0(sp)	! line 2064
	addi	sp, sp, 96	! line 2064
	mv	t1, hp	! line 2109
	addi	hp, hp, 8	! line 2109
	sw	t0, 4(t1)	! line 2109
	lw	t2, -88(sp)	! line 2109
	sw	t2, 0(t1)	! line 2109
	flw	f0, -8(sp)	! line 42
	fsw	f0, 0(t2)	! line 42
	flw	f1, -84(sp)	! line 43
	fsw	f1, 4(t2)	! line 43
	flw	f1, -44(sp)	! line 2110
	fsw	f1, 8(t2)	! line 2110
	lw	t3, -56(sp)	! line 1015
	lw	t4, 0(t3)	! line 1015
	li	t5, 1	! line 1015
	subi	t4, t4, 1	! line 1015
	sw	t1, -92(sp)	! line 2111
	blt	t4, zero, bge_else.21036	! line 2111
	slli	t6, t4, 2	! line 999
	lw	s0, -40(sp)	! line 999
	add	t6, s0, t6	! line 999
	lw	t6, 0(t6)	! line 999
	lw	s1, 4(t6)	! line 1000-1010
	bne	s1, t5, beq_else.21038	! line 1003-1008
	sw	t0, -96(sp)	! line 1004
	sw	t4, -100(sp)	! line 1004
	mv	tmp, ra	! line 1004
	mv	t1, t6	! line 1004
	mv	t0, t2	! line 1004
	subi	sp, sp, 104	! line 1004
	sw	ra, 0(sp)	! line 1004
	jal	ra, setup_rect_table.2762	! line 1004
	lw	ra, 0(sp)	! line 1004
	addi	sp, sp, 104	! line 1004
	lw	t1, -100(sp)	! line 1004
	slli	t2, t1, 2	! line 1004
	lw	t3, -96(sp)	! line 1004
	add	t2, t3, t2	! line 1004
	sw	t0, 0(t2)	! line 1004
	jal	%zero, beq_cont.21039	! line 1003-1008
beq_else.21038:
	li	t5, 2	! line 1005
	bne	s1, t5, beq_else.21040	! line 1005-1008
	sw	t0, -96(sp)	! line 1006
	sw	t4, -100(sp)	! line 1006
	mv	tmp, ra	! line 1006
	mv	t1, t6	! line 1006
	mv	t0, t2	! line 1006
	subi	sp, sp, 104	! line 1006
	sw	ra, 0(sp)	! line 1006
	jal	ra, setup_surface_table.2765	! line 1006
	lw	ra, 0(sp)	! line 1006
	addi	sp, sp, 104	! line 1006
	lw	t1, -100(sp)	! line 1006
	slli	t2, t1, 2	! line 1006
	lw	t3, -96(sp)	! line 1006
	add	t2, t3, t2	! line 1006
	sw	t0, 0(t2)	! line 1006
	jal	%zero, beq_cont.21041	! line 1005-1008
beq_else.21040:
	sw	t0, -96(sp)	! line 1008
	sw	t4, -100(sp)	! line 1008
	mv	tmp, ra	! line 1008
	mv	t1, t6	! line 1008
	mv	t0, t2	! line 1008
	subi	sp, sp, 104	! line 1008
	sw	ra, 0(sp)	! line 1008
	jal	ra, setup_second_table.2768	! line 1008
	lw	ra, 0(sp)	! line 1008
	addi	sp, sp, 104	! line 1008
	lw	t1, -100(sp)	! line 1008
	slli	t2, t1, 2	! line 1008
	lw	t3, -96(sp)	! line 1008
	add	t2, t3, t2	! line 1008
	sw	t0, 0(t2)	! line 1008
beq_cont.21041:
beq_cont.21039:
	subi	t1, t1, 1	! line 1010
	lw	t0, -92(sp)	! line 1010
	lw	t6, -36(sp)	! line 1010
	subi	sp, sp, 104	! line 1010
	sw	ra, 0(sp)	! line 1010
	lw	tmp, 0(t6)	! line 1010
	jalr	ra, tmp, 0	! line 1010
	lw	ra, 0(sp)	! line 1010
	addi	sp, sp, 104	! line 1010
	jal	%zero, bge_cont.21037	! line 2111
bge_else.21036:
bge_cont.21037:
	mv	t0, hp	! line 2113
	addi	hp, hp, 16	! line 2113
	flw	f0, -32(sp)	! line 2113
	fsw	f0, 8(t0)	! line 2113
	lw	t1, -92(sp)	! line 2113
	sw	t1, 4(t0)	! line 2113
	lw	t1, -80(sp)	! line 2113
	sw	t1, 0(t0)	! line 2113
	lw	t1, -76(sp)	! line 2125
	slli	t1, t1, 2	! line 2125
	lw	t2, -20(sp)	! line 2125
	add	t1, t2, t1	! line 2125
	sw	t0, 0(t1)	! line 2125
	lw	t0, -24(sp)	! line 2126
	addi	t1, t0, 2	! line 2126
	li	t3, 3	! line 2126
	lw	t4, -16(sp)	! line 2126
	addi	t4, t4, 3	! line 2126
	lw	t5, -12(sp)	! line 2126
	flw	f1, 8(t5)	! line 2126
	la	tmp, l.14330
	flw	f2, 0(tmp)	! line 2063
	sw	t1, -104(sp)	! line 2063
	sw	t4, -108(sp)	! line 2063
	fsw	f1, -112(sp)	! line 2063
	mv	tmp, ra	! line 2063
	mv	t0, t3	! line 2063
	fmv	f0, f2	! line 2063
	subi	sp, sp, 120	! line 2063
	sw	ra, 0(sp)	! line 2063
	jal	ra, min_caml_create_float_array	! line 2063
	lw	ra, 0(sp)	! line 2063
	addi	sp, sp, 120	! line 2063
	mv	t1, t0	! line 2063
	lw	t0, -56(sp)	! line 2064
	lw	t2, 0(t0)	! line 2064
	sw	t1, -116(sp)	! line 2064
	mv	tmp, ra	! line 2064
	mv	t0, t2	! line 2064
	subi	sp, sp, 120	! line 2064
	sw	ra, 0(sp)	! line 2064
	jal	ra, min_caml_create_array	! line 2064
	lw	ra, 0(sp)	! line 2064
	addi	sp, sp, 120	! line 2064
	mv	t1, hp	! line 2109
	addi	hp, hp, 8	! line 2109
	sw	t0, 4(t1)	! line 2109
	lw	t2, -116(sp)	! line 2109
	sw	t2, 0(t1)	! line 2109
	flw	f0, -8(sp)	! line 42
	fsw	f0, 0(t2)	! line 42
	flw	f0, -48(sp)	! line 43
	fsw	f0, 4(t2)	! line 43
	flw	f0, -112(sp)	! line 2110
	fsw	f0, 8(t2)	! line 2110
	lw	t3, -56(sp)	! line 1015
	lw	t3, 0(t3)	! line 1015
	li	t4, 1	! line 1015
	subi	t3, t3, 1	! line 1015
	sw	t1, -120(sp)	! line 2111
	blt	t3, zero, bge_else.21042	! line 2111
	slli	t5, t3, 2	! line 999
	lw	t6, -40(sp)	! line 999
	add	t5, t6, t5	! line 999
	lw	t5, 0(t5)	! line 999
	lw	t6, 4(t5)	! line 1000-1010
	bne	t6, t4, beq_else.21044	! line 1003-1008
	sw	t0, -124(sp)	! line 1004
	sw	t3, -128(sp)	! line 1004
	mv	tmp, ra	! line 1004
	mv	t1, t5	! line 1004
	mv	t0, t2	! line 1004
	subi	sp, sp, 136	! line 1004
	sw	ra, 0(sp)	! line 1004
	jal	ra, setup_rect_table.2762	! line 1004
	lw	ra, 0(sp)	! line 1004
	addi	sp, sp, 136	! line 1004
	lw	t1, -128(sp)	! line 1004
	slli	t2, t1, 2	! line 1004
	lw	t3, -124(sp)	! line 1004
	add	t2, t3, t2	! line 1004
	sw	t0, 0(t2)	! line 1004
	jal	%zero, beq_cont.21045	! line 1003-1008
beq_else.21044:
	li	t4, 2	! line 1005
	bne	t6, t4, beq_else.21046	! line 1005-1008
	sw	t0, -124(sp)	! line 1006
	sw	t3, -128(sp)	! line 1006
	mv	tmp, ra	! line 1006
	mv	t1, t5	! line 1006
	mv	t0, t2	! line 1006
	subi	sp, sp, 136	! line 1006
	sw	ra, 0(sp)	! line 1006
	jal	ra, setup_surface_table.2765	! line 1006
	lw	ra, 0(sp)	! line 1006
	addi	sp, sp, 136	! line 1006
	lw	t1, -128(sp)	! line 1006
	slli	t2, t1, 2	! line 1006
	lw	t3, -124(sp)	! line 1006
	add	t2, t3, t2	! line 1006
	sw	t0, 0(t2)	! line 1006
	jal	%zero, beq_cont.21047	! line 1005-1008
beq_else.21046:
	sw	t0, -124(sp)	! line 1008
	sw	t3, -128(sp)	! line 1008
	mv	tmp, ra	! line 1008
	mv	t1, t5	! line 1008
	mv	t0, t2	! line 1008
	subi	sp, sp, 136	! line 1008
	sw	ra, 0(sp)	! line 1008
	jal	ra, setup_second_table.2768	! line 1008
	lw	ra, 0(sp)	! line 1008
	addi	sp, sp, 136	! line 1008
	lw	t1, -128(sp)	! line 1008
	slli	t2, t1, 2	! line 1008
	lw	t3, -124(sp)	! line 1008
	add	t2, t3, t2	! line 1008
	sw	t0, 0(t2)	! line 1008
beq_cont.21047:
beq_cont.21045:
	subi	t1, t1, 1	! line 1010
	lw	t0, -120(sp)	! line 1010
	lw	t6, -36(sp)	! line 1010
	subi	sp, sp, 136	! line 1010
	sw	ra, 0(sp)	! line 1010
	lw	tmp, 0(t6)	! line 1010
	jalr	ra, tmp, 0	! line 1010
	lw	ra, 0(sp)	! line 1010
	addi	sp, sp, 136	! line 1010
	jal	%zero, bge_cont.21043	! line 2111
bge_else.21042:
bge_cont.21043:
	mv	t0, hp	! line 2113
	addi	hp, hp, 16	! line 2113
	flw	f0, -32(sp)	! line 2113
	fsw	f0, 8(t0)	! line 2113
	lw	t1, -120(sp)	! line 2113
	sw	t1, 4(t0)	! line 2113
	lw	t1, -108(sp)	! line 2113
	sw	t1, 0(t0)	! line 2113
	lw	t1, -104(sp)	! line 2126
	slli	t1, t1, 2	! line 2126
	lw	t2, -20(sp)	! line 2126
	add	t1, t2, t1	! line 2126
	sw	t0, 0(t1)	! line 2126
	lw	t0, -24(sp)	! line 2127
	addi	t0, t0, 3	! line 2127
	lw	t1, -4(sp)	! line 2127
	sw	t0, 0(t1)	! line 2127
	ret
setup_surface_reflection.3010:
	lw	t2, 24(t6)	! line 0
	lw	t3, 20(t6)	! line 0
	lw	t4, 16(t6)	! line 0
	lw	t5, 12(t6)	! line 0
	lw	s0, 8(t6)	! line 0
	lw	t6, 4(t6)	! line 0
	slli	t0, t0, 2	! line 2132
	addi	t0, t0, 1	! line 2132
	lw	s1, 0(t4)	! line 2133
	la	tmp, l.14373
	flw	f0, 0(tmp)	! line 2134
	lw	s2, 28(t1)	! line 2134
	flw	f1, 0(s2)	! line 2134
	fsub	f0, f0, f1	! line 2134
	lw	s2, 16(t1)	! line 2135-2141
	flw	f1, 0(s0)	! line 81
	flw	f2, 0(s2)	! line 81
	fmul	f2, f1, f2	! line 81
	flw	f3, 4(s0)	! line 81
	flw	f4, 4(s2)	! line 81
	fmul	f4, f3, f4	! line 81
	fadd	f2, f2, f4	! line 81
	flw	f4, 8(s0)	! line 81
	flw	f5, 8(s2)	! line 81
	fmul	f5, f4, f5	! line 81
	fadd	f2, f2, f5	! line 2135
	la	tmp, l.14374
	flw	f5, 0(tmp)	! line 2138
	lw	s0, 16(t1)	! line 2138
	flw	f6, 0(s0)	! line 2138
	fmul	f6, f5, f6	! line 2138
	fmul	f6, f6, f2	! line 2138
	fsub	f1, f6, f1	! line 2138
	lw	s0, 16(t1)	! line 2137-2140
	flw	f6, 4(s0)	! line 2139
	fmul	f6, f5, f6	! line 2139
	fmul	f6, f6, f2	! line 2139
	fsub	f3, f6, f3	! line 2139
	lw	t1, 16(t1)	! line 2137-2140
	flw	f6, 8(t1)	! line 2140
	fmul	f5, f5, f6	! line 2140
	fmul	f2, f5, f2	! line 2140
	fsub	f2, f2, f4	! line 2140
	li	t1, 3	! line 2063
	la	tmp, l.14330
	flw	f4, 0(tmp)	! line 2063
	sw	t4, -4(sp)	! line 2063
	sw	t2, -8(sp)	! line 2063
	sw	s1, -12(sp)	! line 2063
	sw	t0, -16(sp)	! line 2063
	fsw	f0, -20(sp)	! line 2063
	sw	t6, -24(sp)	! line 2063
	sw	t3, -28(sp)	! line 2063
	fsw	f2, -32(sp)	! line 2063
	fsw	f3, -36(sp)	! line 2063
	fsw	f1, -40(sp)	! line 2063
	sw	t5, -44(sp)	! line 2063
	mv	tmp, ra	! line 2063
	mv	t0, t1	! line 2063
	fmv	f0, f4	! line 2063
	subi	sp, sp, 48	! line 2063
	sw	ra, 0(sp)	! line 2063
	jal	ra, min_caml_create_float_array	! line 2063
	lw	ra, 0(sp)	! line 2063
	addi	sp, sp, 48	! line 2063
	mv	t1, t0	! line 2063
	lw	t0, -44(sp)	! line 2064
	lw	t2, 0(t0)	! line 2064
	sw	t1, -48(sp)	! line 2064
	mv	tmp, ra	! line 2064
	mv	t0, t2	! line 2064
	subi	sp, sp, 56	! line 2064
	sw	ra, 0(sp)	! line 2064
	jal	ra, min_caml_create_array	! line 2064
	lw	ra, 0(sp)	! line 2064
	addi	sp, sp, 56	! line 2064
	mv	t1, hp	! line 2109
	addi	hp, hp, 8	! line 2109
	sw	t0, 4(t1)	! line 2109
	lw	t2, -48(sp)	! line 2109
	sw	t2, 0(t1)	! line 2109
	flw	f0, -40(sp)	! line 42
	fsw	f0, 0(t2)	! line 42
	flw	f0, -36(sp)	! line 43
	fsw	f0, 4(t2)	! line 43
	flw	f0, -32(sp)	! line 2110
	fsw	f0, 8(t2)	! line 2110
	lw	t3, -44(sp)	! line 1015
	lw	t3, 0(t3)	! line 1015
	li	t4, 1	! line 1015
	subi	t3, t3, 1	! line 1015
	sw	t1, -52(sp)	! line 2111
	blt	t3, zero, bge_else.21049	! line 2111
	slli	t5, t3, 2	! line 999
	lw	t6, -28(sp)	! line 999
	add	t5, t6, t5	! line 999
	lw	t5, 0(t5)	! line 999
	lw	t6, 4(t5)	! line 1000-1010
	bne	t6, t4, beq_else.21051	! line 1003-1008
	sw	t0, -56(sp)	! line 1004
	sw	t3, -60(sp)	! line 1004
	mv	tmp, ra	! line 1004
	mv	t1, t5	! line 1004
	mv	t0, t2	! line 1004
	subi	sp, sp, 64	! line 1004
	sw	ra, 0(sp)	! line 1004
	jal	ra, setup_rect_table.2762	! line 1004
	lw	ra, 0(sp)	! line 1004
	addi	sp, sp, 64	! line 1004
	lw	t1, -60(sp)	! line 1004
	slli	t2, t1, 2	! line 1004
	lw	t3, -56(sp)	! line 1004
	add	t2, t3, t2	! line 1004
	sw	t0, 0(t2)	! line 1004
	jal	%zero, beq_cont.21052	! line 1003-1008
beq_else.21051:
	li	t4, 2	! line 1005
	bne	t6, t4, beq_else.21053	! line 1005-1008
	sw	t0, -56(sp)	! line 1006
	sw	t3, -60(sp)	! line 1006
	mv	tmp, ra	! line 1006
	mv	t1, t5	! line 1006
	mv	t0, t2	! line 1006
	subi	sp, sp, 64	! line 1006
	sw	ra, 0(sp)	! line 1006
	jal	ra, setup_surface_table.2765	! line 1006
	lw	ra, 0(sp)	! line 1006
	addi	sp, sp, 64	! line 1006
	lw	t1, -60(sp)	! line 1006
	slli	t2, t1, 2	! line 1006
	lw	t3, -56(sp)	! line 1006
	add	t2, t3, t2	! line 1006
	sw	t0, 0(t2)	! line 1006
	jal	%zero, beq_cont.21054	! line 1005-1008
beq_else.21053:
	sw	t0, -56(sp)	! line 1008
	sw	t3, -60(sp)	! line 1008
	mv	tmp, ra	! line 1008
	mv	t1, t5	! line 1008
	mv	t0, t2	! line 1008
	subi	sp, sp, 64	! line 1008
	sw	ra, 0(sp)	! line 1008
	jal	ra, setup_second_table.2768	! line 1008
	lw	ra, 0(sp)	! line 1008
	addi	sp, sp, 64	! line 1008
	lw	t1, -60(sp)	! line 1008
	slli	t2, t1, 2	! line 1008
	lw	t3, -56(sp)	! line 1008
	add	t2, t3, t2	! line 1008
	sw	t0, 0(t2)	! line 1008
beq_cont.21054:
beq_cont.21052:
	subi	t1, t1, 1	! line 1010
	lw	t0, -52(sp)	! line 1010
	lw	t6, -24(sp)	! line 1010
	subi	sp, sp, 64	! line 1010
	sw	ra, 0(sp)	! line 1010
	lw	tmp, 0(t6)	! line 1010
	jalr	ra, tmp, 0	! line 1010
	lw	ra, 0(sp)	! line 1010
	addi	sp, sp, 64	! line 1010
	jal	%zero, bge_cont.21050	! line 2111
bge_else.21049:
bge_cont.21050:
	mv	t0, hp	! line 2113
	addi	hp, hp, 16	! line 2113
	flw	f0, -20(sp)	! line 2113
	fsw	f0, 8(t0)	! line 2113
	lw	t1, -52(sp)	! line 2113
	sw	t1, 4(t0)	! line 2113
	lw	t1, -16(sp)	! line 2113
	sw	t1, 0(t0)	! line 2113
	lw	t1, -12(sp)	! line 2137-2140
	slli	t2, t1, 2	! line 2137-2140
	lw	t3, -8(sp)	! line 2137-2140
	add	t2, t3, t2	! line 2137-2140
	sw	t0, 0(t2)	! line 2137-2140
	addi	t0, t1, 1	! line 2141
	lw	t1, -4(sp)	! line 2141
	sw	t0, 0(t1)	! line 2141
	ret
rt.3015:
	lw	t3, 108(t6)	! line 0
	lw	t4, 104(t6)	! line 0
	lw	t5, 100(t6)	! line 0
	lw	s0, 96(t6)	! line 0
	lw	s1, 92(t6)	! line 0
	lw	s2, 88(t6)	! line 0
	sw	s2, -4(sp)	! line 0
	lw	s2, 84(t6)	! line 0
	sw	s0, -8(sp)	! line 0
	lw	s0, 80(t6)	! line 0
	sw	s0, -12(sp)	! line 0
	lw	s0, 76(t6)	! line 0
	sw	s1, -16(sp)	! line 0
	lw	s1, 72(t6)	! line 0
	sw	t4, -20(sp)	! line 0
	lw	t4, 68(t6)	! line 0
	sw	t5, -24(sp)	! line 0
	lw	t5, 64(t6)	! line 0
	sw	t3, -28(sp)	! line 0
	lw	t3, 60(t6)	! line 0
	sw	t2, -32(sp)	! line 0
	lw	t2, 56(t6)	! line 0
	sw	t2, -36(sp)	! line 0
	lw	t2, 52(t6)	! line 0
	sw	t2, -40(sp)	! line 0
	lw	t2, 48(t6)	! line 0
	sw	t2, -44(sp)	! line 0
	lw	t2, 44(t6)	! line 0
	sw	t3, -48(sp)	! line 0
	lw	t3, 40(t6)	! line 0
	sw	t3, -52(sp)	! line 0
	lw	t3, 36(t6)	! line 0
	sw	t3, -56(sp)	! line 0
	lw	t3, 32(t6)	! line 0
	sw	t3, -60(sp)	! line 0
	lw	t3, 28(t6)	! line 0
	sw	t3, -64(sp)	! line 0
	lw	t3, 24(t6)	! line 0
	sw	t3, -68(sp)	! line 0
	lw	t3, 20(t6)	! line 0
	sw	s1, -72(sp)	! line 0
	lw	s1, 16(t6)	! line 0
	sw	t2, -76(sp)	! line 0
	lw	t2, 12(t6)	! line 0
	sw	t2, -80(sp)	! line 0
	lw	t2, 8(t6)	! line 0
	lw	t6, 4(t6)	! line 0
	sw	t0, 0(t3)	! line 2167
	sw	t1, 4(t3)	! line 2168
	sw	t6, -84(sp)	! line 2169
	li	t6, 1	! line 2169
	srl	t6, t0, t6	! line 2169
	sw	t6, 0(s1)	! line 2169
	li	t6, 1	! line 2170
	srl	t1, t1, t6	! line 2170
	sw	t1, 4(s1)	! line 2170
	la	tmp, l.16279
	flw	f0, 0(tmp)	! line 2171
	itof	f1, t0	! line 2171
	finv	f1, f1	! line 2171
	fmul	f0, f0, f1	! line 2171
	fsw	f0, 0(s2)	! line 2171
	lw	t0, 0(t3)	! line 1994
	li	t1, 3	! line 1972
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1972
	sw	s1, -88(sp)	! line 1972
	sw	s2, -92(sp)	! line 1972
	sw	t2, -96(sp)	! line 1972
	sw	t4, -100(sp)	! line 1972
	sw	t5, -104(sp)	! line 1972
	sw	s0, -108(sp)	! line 1972
	sw	t3, -112(sp)	! line 1972
	sw	t0, -116(sp)	! line 1972
	mv	tmp, ra	! line 1972
	mv	t0, t1	! line 1972
	subi	sp, sp, 120	! line 1972
	sw	ra, 0(sp)	! line 1972
	jal	ra, min_caml_create_float_array	! line 1972
	lw	ra, 0(sp)	! line 1972
	addi	sp, sp, 120	! line 1972
	li	t1, 3	! line 1960
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1960
	sw	t0, -120(sp)	! line 1960
	mv	tmp, ra	! line 1960
	mv	t0, t1	! line 1960
	subi	sp, sp, 128	! line 1960
	sw	ra, 0(sp)	! line 1960
	jal	ra, min_caml_create_float_array	! line 1960
	lw	ra, 0(sp)	! line 1960
	addi	sp, sp, 128	! line 1960
	mv	t1, t0	! line 1960
	li	t0, 5	! line 1961
	mv	tmp, ra	! line 1961
	subi	sp, sp, 128	! line 1961
	sw	ra, 0(sp)	! line 1961
	jal	ra, min_caml_create_array	! line 1961
	lw	ra, 0(sp)	! line 1961
	addi	sp, sp, 128	! line 1961
	li	t1, 3	! line 1962
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1962
	sw	t0, -124(sp)	! line 1962
	mv	tmp, ra	! line 1962
	mv	t0, t1	! line 1962
	subi	sp, sp, 128	! line 1962
	sw	ra, 0(sp)	! line 1962
	jal	ra, min_caml_create_float_array	! line 1962
	lw	ra, 0(sp)	! line 1962
	addi	sp, sp, 128	! line 1962
	lw	t1, -124(sp)	! line 1962
	sw	t0, 4(t1)	! line 1962
	li	t0, 3	! line 1963
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1963
	mv	tmp, ra	! line 1963
	subi	sp, sp, 128	! line 1963
	sw	ra, 0(sp)	! line 1963
	jal	ra, min_caml_create_float_array	! line 1963
	lw	ra, 0(sp)	! line 1963
	addi	sp, sp, 128	! line 1963
	lw	t1, -124(sp)	! line 1963
	sw	t0, 8(t1)	! line 1963
	li	t0, 3	! line 1964
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1964
	mv	tmp, ra	! line 1964
	subi	sp, sp, 128	! line 1964
	sw	ra, 0(sp)	! line 1964
	jal	ra, min_caml_create_float_array	! line 1964
	lw	ra, 0(sp)	! line 1964
	addi	sp, sp, 128	! line 1964
	lw	t1, -124(sp)	! line 1964
	sw	t0, 12(t1)	! line 1964
	li	t0, 3	! line 1965
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1965
	mv	tmp, ra	! line 1965
	subi	sp, sp, 128	! line 1965
	sw	ra, 0(sp)	! line 1965
	jal	ra, min_caml_create_float_array	! line 1965
	lw	ra, 0(sp)	! line 1965
	addi	sp, sp, 128	! line 1965
	lw	t1, -124(sp)	! line 1965
	sw	t0, 16(t1)	! line 1965
	li	t0, 5	! line 1974
	mv	tmp, ra	! line 1974
	mv	t1, zero	! line 1974
	subi	sp, sp, 128	! line 1974
	sw	ra, 0(sp)	! line 1974
	jal	ra, min_caml_create_array	! line 1974
	lw	ra, 0(sp)	! line 1974
	addi	sp, sp, 128	! line 1974
	li	t1, 5	! line 1975
	sw	t0, -128(sp)	! line 1975
	mv	tmp, ra	! line 1975
	mv	t0, t1	! line 1975
	mv	t1, zero	! line 1975
	subi	sp, sp, 136	! line 1975
	sw	ra, 0(sp)	! line 1975
	jal	ra, min_caml_create_array	! line 1975
	lw	ra, 0(sp)	! line 1975
	addi	sp, sp, 136	! line 1975
	li	t1, 3	! line 1960
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1960
	sw	t0, -132(sp)	! line 1960
	mv	tmp, ra	! line 1960
	mv	t0, t1	! line 1960
	subi	sp, sp, 136	! line 1960
	sw	ra, 0(sp)	! line 1960
	jal	ra, min_caml_create_float_array	! line 1960
	lw	ra, 0(sp)	! line 1960
	addi	sp, sp, 136	! line 1960
	mv	t1, t0	! line 1960
	li	t0, 5	! line 1961
	mv	tmp, ra	! line 1961
	subi	sp, sp, 136	! line 1961
	sw	ra, 0(sp)	! line 1961
	jal	ra, min_caml_create_array	! line 1961
	lw	ra, 0(sp)	! line 1961
	addi	sp, sp, 136	! line 1961
	li	t1, 3	! line 1962
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1962
	sw	t0, -136(sp)	! line 1962
	mv	tmp, ra	! line 1962
	mv	t0, t1	! line 1962
	subi	sp, sp, 144	! line 1962
	sw	ra, 0(sp)	! line 1962
	jal	ra, min_caml_create_float_array	! line 1962
	lw	ra, 0(sp)	! line 1962
	addi	sp, sp, 144	! line 1962
	lw	t1, -136(sp)	! line 1962
	sw	t0, 4(t1)	! line 1962
	li	t0, 3	! line 1963
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1963
	mv	tmp, ra	! line 1963
	subi	sp, sp, 144	! line 1963
	sw	ra, 0(sp)	! line 1963
	jal	ra, min_caml_create_float_array	! line 1963
	lw	ra, 0(sp)	! line 1963
	addi	sp, sp, 144	! line 1963
	lw	t1, -136(sp)	! line 1963
	sw	t0, 8(t1)	! line 1963
	li	t0, 3	! line 1964
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1964
	mv	tmp, ra	! line 1964
	subi	sp, sp, 144	! line 1964
	sw	ra, 0(sp)	! line 1964
	jal	ra, min_caml_create_float_array	! line 1964
	lw	ra, 0(sp)	! line 1964
	addi	sp, sp, 144	! line 1964
	lw	t1, -136(sp)	! line 1964
	sw	t0, 12(t1)	! line 1964
	li	t0, 3	! line 1965
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1965
	mv	tmp, ra	! line 1965
	subi	sp, sp, 144	! line 1965
	sw	ra, 0(sp)	! line 1965
	jal	ra, min_caml_create_float_array	! line 1965
	lw	ra, 0(sp)	! line 1965
	addi	sp, sp, 144	! line 1965
	lw	t1, -136(sp)	! line 1965
	sw	t0, 16(t1)	! line 1965
	li	t0, 3	! line 1960
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1960
	mv	tmp, ra	! line 1960
	subi	sp, sp, 144	! line 1960
	sw	ra, 0(sp)	! line 1960
	jal	ra, min_caml_create_float_array	! line 1960
	lw	ra, 0(sp)	! line 1960
	addi	sp, sp, 144	! line 1960
	mv	t1, t0	! line 1960
	li	t0, 5	! line 1961
	mv	tmp, ra	! line 1961
	subi	sp, sp, 144	! line 1961
	sw	ra, 0(sp)	! line 1961
	jal	ra, min_caml_create_array	! line 1961
	lw	ra, 0(sp)	! line 1961
	addi	sp, sp, 144	! line 1961
	li	t1, 3	! line 1962
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1962
	sw	t0, -140(sp)	! line 1962
	mv	tmp, ra	! line 1962
	mv	t0, t1	! line 1962
	subi	sp, sp, 144	! line 1962
	sw	ra, 0(sp)	! line 1962
	jal	ra, min_caml_create_float_array	! line 1962
	lw	ra, 0(sp)	! line 1962
	addi	sp, sp, 144	! line 1962
	lw	t1, -140(sp)	! line 1962
	sw	t0, 4(t1)	! line 1962
	li	t0, 3	! line 1963
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1963
	mv	tmp, ra	! line 1963
	subi	sp, sp, 144	! line 1963
	sw	ra, 0(sp)	! line 1963
	jal	ra, min_caml_create_float_array	! line 1963
	lw	ra, 0(sp)	! line 1963
	addi	sp, sp, 144	! line 1963
	lw	t1, -140(sp)	! line 1963
	sw	t0, 8(t1)	! line 1963
	li	t0, 3	! line 1964
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1964
	mv	tmp, ra	! line 1964
	subi	sp, sp, 144	! line 1964
	sw	ra, 0(sp)	! line 1964
	jal	ra, min_caml_create_float_array	! line 1964
	lw	ra, 0(sp)	! line 1964
	addi	sp, sp, 144	! line 1964
	lw	t1, -140(sp)	! line 1964
	sw	t0, 12(t1)	! line 1964
	li	t0, 3	! line 1965
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1965
	mv	tmp, ra	! line 1965
	subi	sp, sp, 144	! line 1965
	sw	ra, 0(sp)	! line 1965
	jal	ra, min_caml_create_float_array	! line 1965
	lw	ra, 0(sp)	! line 1965
	addi	sp, sp, 144	! line 1965
	lw	t1, -140(sp)	! line 1965
	sw	t0, 16(t1)	! line 1965
	li	t0, 1	! line 1978
	mv	tmp, ra	! line 1978
	mv	t1, zero	! line 1978
	subi	sp, sp, 144	! line 1978
	sw	ra, 0(sp)	! line 1978
	jal	ra, min_caml_create_array	! line 1978
	lw	ra, 0(sp)	! line 1978
	addi	sp, sp, 144	! line 1978
	li	t1, 3	! line 1960
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1960
	sw	t0, -144(sp)	! line 1960
	mv	tmp, ra	! line 1960
	mv	t0, t1	! line 1960
	subi	sp, sp, 152	! line 1960
	sw	ra, 0(sp)	! line 1960
	jal	ra, min_caml_create_float_array	! line 1960
	lw	ra, 0(sp)	! line 1960
	addi	sp, sp, 152	! line 1960
	mv	t1, t0	! line 1960
	li	t0, 5	! line 1961
	mv	tmp, ra	! line 1961
	subi	sp, sp, 152	! line 1961
	sw	ra, 0(sp)	! line 1961
	jal	ra, min_caml_create_array	! line 1961
	lw	ra, 0(sp)	! line 1961
	addi	sp, sp, 152	! line 1961
	li	t1, 3	! line 1962
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1962
	sw	t0, -148(sp)	! line 1962
	mv	tmp, ra	! line 1962
	mv	t0, t1	! line 1962
	subi	sp, sp, 152	! line 1962
	sw	ra, 0(sp)	! line 1962
	jal	ra, min_caml_create_float_array	! line 1962
	lw	ra, 0(sp)	! line 1962
	addi	sp, sp, 152	! line 1962
	lw	t1, -148(sp)	! line 1962
	sw	t0, 4(t1)	! line 1962
	li	t0, 3	! line 1963
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1963
	mv	tmp, ra	! line 1963
	subi	sp, sp, 152	! line 1963
	sw	ra, 0(sp)	! line 1963
	jal	ra, min_caml_create_float_array	! line 1963
	lw	ra, 0(sp)	! line 1963
	addi	sp, sp, 152	! line 1963
	lw	t1, -148(sp)	! line 1963
	sw	t0, 8(t1)	! line 1963
	li	t0, 3	! line 1964
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1964
	mv	tmp, ra	! line 1964
	subi	sp, sp, 152	! line 1964
	sw	ra, 0(sp)	! line 1964
	jal	ra, min_caml_create_float_array	! line 1964
	lw	ra, 0(sp)	! line 1964
	addi	sp, sp, 152	! line 1964
	lw	t1, -148(sp)	! line 1964
	sw	t0, 12(t1)	! line 1964
	li	t0, 3	! line 1965
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1965
	mv	tmp, ra	! line 1965
	subi	sp, sp, 152	! line 1965
	sw	ra, 0(sp)	! line 1965
	jal	ra, min_caml_create_float_array	! line 1965
	lw	ra, 0(sp)	! line 1965
	addi	sp, sp, 152	! line 1965
	lw	t1, -148(sp)	! line 1965
	sw	t0, 16(t1)	! line 1965
	mv	t0, hp	! line 1994
	addi	hp, hp, 32	! line 1994
	sw	t1, 28(t0)	! line 1994
	lw	t1, -144(sp)	! line 1994
	sw	t1, 24(t0)	! line 1994
	lw	t1, -140(sp)	! line 1994
	sw	t1, 20(t0)	! line 1994
	lw	t1, -136(sp)	! line 1994
	sw	t1, 16(t0)	! line 1994
	lw	t1, -132(sp)	! line 1994
	sw	t1, 12(t0)	! line 1994
	lw	t1, -128(sp)	! line 1994
	sw	t1, 8(t0)	! line 1994
	lw	t1, -124(sp)	! line 1994
	sw	t1, 4(t0)	! line 1994
	lw	t1, -120(sp)	! line 1994
	sw	t1, 0(t0)	! line 1994
	mv	t1, t0	! line 1994
	lw	t0, -116(sp)	! line 1994
	mv	tmp, ra	! line 1994
	subi	sp, sp, 152	! line 1994
	sw	ra, 0(sp)	! line 1994
	jal	ra, min_caml_create_array	! line 1994
	lw	ra, 0(sp)	! line 1994
	addi	sp, sp, 152	! line 1994
	lw	t1, -112(sp)	! line 1995
	lw	t2, 0(t1)	! line 1995
	subi	t2, t2, 2	! line 1995
	mv	tmp, ra	! line 2172
	mv	t1, t2	! line 2172
	subi	sp, sp, 152	! line 2172
	sw	ra, 0(sp)	! line 2172
	jal	ra, init_line_elements.2959	! line 2172
	lw	ra, 0(sp)	! line 2172
	addi	sp, sp, 152	! line 2172
	lw	t1, -112(sp)	! line 1994
	lw	t2, 0(t1)	! line 1994
	li	t3, 3	! line 1972
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1972
	sw	t0, -152(sp)	! line 1972
	sw	t2, -156(sp)	! line 1972
	mv	tmp, ra	! line 1972
	mv	t0, t3	! line 1972
	subi	sp, sp, 160	! line 1972
	sw	ra, 0(sp)	! line 1972
	jal	ra, min_caml_create_float_array	! line 1972
	lw	ra, 0(sp)	! line 1972
	addi	sp, sp, 160	! line 1972
	li	t1, 3	! line 1960
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1960
	sw	t0, -160(sp)	! line 1960
	mv	tmp, ra	! line 1960
	mv	t0, t1	! line 1960
	subi	sp, sp, 168	! line 1960
	sw	ra, 0(sp)	! line 1960
	jal	ra, min_caml_create_float_array	! line 1960
	lw	ra, 0(sp)	! line 1960
	addi	sp, sp, 168	! line 1960
	mv	t1, t0	! line 1960
	li	t0, 5	! line 1961
	mv	tmp, ra	! line 1961
	subi	sp, sp, 168	! line 1961
	sw	ra, 0(sp)	! line 1961
	jal	ra, min_caml_create_array	! line 1961
	lw	ra, 0(sp)	! line 1961
	addi	sp, sp, 168	! line 1961
	li	t1, 3	! line 1962
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1962
	sw	t0, -164(sp)	! line 1962
	mv	tmp, ra	! line 1962
	mv	t0, t1	! line 1962
	subi	sp, sp, 168	! line 1962
	sw	ra, 0(sp)	! line 1962
	jal	ra, min_caml_create_float_array	! line 1962
	lw	ra, 0(sp)	! line 1962
	addi	sp, sp, 168	! line 1962
	lw	t1, -164(sp)	! line 1962
	sw	t0, 4(t1)	! line 1962
	li	t0, 3	! line 1963
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1963
	mv	tmp, ra	! line 1963
	subi	sp, sp, 168	! line 1963
	sw	ra, 0(sp)	! line 1963
	jal	ra, min_caml_create_float_array	! line 1963
	lw	ra, 0(sp)	! line 1963
	addi	sp, sp, 168	! line 1963
	lw	t1, -164(sp)	! line 1963
	sw	t0, 8(t1)	! line 1963
	li	t0, 3	! line 1964
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1964
	mv	tmp, ra	! line 1964
	subi	sp, sp, 168	! line 1964
	sw	ra, 0(sp)	! line 1964
	jal	ra, min_caml_create_float_array	! line 1964
	lw	ra, 0(sp)	! line 1964
	addi	sp, sp, 168	! line 1964
	lw	t1, -164(sp)	! line 1964
	sw	t0, 12(t1)	! line 1964
	li	t0, 3	! line 1965
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1965
	mv	tmp, ra	! line 1965
	subi	sp, sp, 168	! line 1965
	sw	ra, 0(sp)	! line 1965
	jal	ra, min_caml_create_float_array	! line 1965
	lw	ra, 0(sp)	! line 1965
	addi	sp, sp, 168	! line 1965
	lw	t1, -164(sp)	! line 1965
	sw	t0, 16(t1)	! line 1965
	li	t0, 5	! line 1974
	mv	tmp, ra	! line 1974
	mv	t1, zero	! line 1974
	subi	sp, sp, 168	! line 1974
	sw	ra, 0(sp)	! line 1974
	jal	ra, min_caml_create_array	! line 1974
	lw	ra, 0(sp)	! line 1974
	addi	sp, sp, 168	! line 1974
	li	t1, 5	! line 1975
	sw	t0, -168(sp)	! line 1975
	mv	tmp, ra	! line 1975
	mv	t0, t1	! line 1975
	mv	t1, zero	! line 1975
	subi	sp, sp, 176	! line 1975
	sw	ra, 0(sp)	! line 1975
	jal	ra, min_caml_create_array	! line 1975
	lw	ra, 0(sp)	! line 1975
	addi	sp, sp, 176	! line 1975
	li	t1, 3	! line 1960
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1960
	sw	t0, -172(sp)	! line 1960
	mv	tmp, ra	! line 1960
	mv	t0, t1	! line 1960
	subi	sp, sp, 176	! line 1960
	sw	ra, 0(sp)	! line 1960
	jal	ra, min_caml_create_float_array	! line 1960
	lw	ra, 0(sp)	! line 1960
	addi	sp, sp, 176	! line 1960
	mv	t1, t0	! line 1960
	li	t0, 5	! line 1961
	mv	tmp, ra	! line 1961
	subi	sp, sp, 176	! line 1961
	sw	ra, 0(sp)	! line 1961
	jal	ra, min_caml_create_array	! line 1961
	lw	ra, 0(sp)	! line 1961
	addi	sp, sp, 176	! line 1961
	li	t1, 3	! line 1962
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1962
	sw	t0, -176(sp)	! line 1962
	mv	tmp, ra	! line 1962
	mv	t0, t1	! line 1962
	subi	sp, sp, 184	! line 1962
	sw	ra, 0(sp)	! line 1962
	jal	ra, min_caml_create_float_array	! line 1962
	lw	ra, 0(sp)	! line 1962
	addi	sp, sp, 184	! line 1962
	lw	t1, -176(sp)	! line 1962
	sw	t0, 4(t1)	! line 1962
	li	t0, 3	! line 1963
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1963
	mv	tmp, ra	! line 1963
	subi	sp, sp, 184	! line 1963
	sw	ra, 0(sp)	! line 1963
	jal	ra, min_caml_create_float_array	! line 1963
	lw	ra, 0(sp)	! line 1963
	addi	sp, sp, 184	! line 1963
	lw	t1, -176(sp)	! line 1963
	sw	t0, 8(t1)	! line 1963
	li	t0, 3	! line 1964
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1964
	mv	tmp, ra	! line 1964
	subi	sp, sp, 184	! line 1964
	sw	ra, 0(sp)	! line 1964
	jal	ra, min_caml_create_float_array	! line 1964
	lw	ra, 0(sp)	! line 1964
	addi	sp, sp, 184	! line 1964
	lw	t1, -176(sp)	! line 1964
	sw	t0, 12(t1)	! line 1964
	li	t0, 3	! line 1965
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1965
	mv	tmp, ra	! line 1965
	subi	sp, sp, 184	! line 1965
	sw	ra, 0(sp)	! line 1965
	jal	ra, min_caml_create_float_array	! line 1965
	lw	ra, 0(sp)	! line 1965
	addi	sp, sp, 184	! line 1965
	lw	t1, -176(sp)	! line 1965
	sw	t0, 16(t1)	! line 1965
	li	t0, 3	! line 1960
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1960
	mv	tmp, ra	! line 1960
	subi	sp, sp, 184	! line 1960
	sw	ra, 0(sp)	! line 1960
	jal	ra, min_caml_create_float_array	! line 1960
	lw	ra, 0(sp)	! line 1960
	addi	sp, sp, 184	! line 1960
	mv	t1, t0	! line 1960
	li	t0, 5	! line 1961
	mv	tmp, ra	! line 1961
	subi	sp, sp, 184	! line 1961
	sw	ra, 0(sp)	! line 1961
	jal	ra, min_caml_create_array	! line 1961
	lw	ra, 0(sp)	! line 1961
	addi	sp, sp, 184	! line 1961
	li	t1, 3	! line 1962
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1962
	sw	t0, -180(sp)	! line 1962
	mv	tmp, ra	! line 1962
	mv	t0, t1	! line 1962
	subi	sp, sp, 184	! line 1962
	sw	ra, 0(sp)	! line 1962
	jal	ra, min_caml_create_float_array	! line 1962
	lw	ra, 0(sp)	! line 1962
	addi	sp, sp, 184	! line 1962
	lw	t1, -180(sp)	! line 1962
	sw	t0, 4(t1)	! line 1962
	li	t0, 3	! line 1963
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1963
	mv	tmp, ra	! line 1963
	subi	sp, sp, 184	! line 1963
	sw	ra, 0(sp)	! line 1963
	jal	ra, min_caml_create_float_array	! line 1963
	lw	ra, 0(sp)	! line 1963
	addi	sp, sp, 184	! line 1963
	lw	t1, -180(sp)	! line 1963
	sw	t0, 8(t1)	! line 1963
	li	t0, 3	! line 1964
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1964
	mv	tmp, ra	! line 1964
	subi	sp, sp, 184	! line 1964
	sw	ra, 0(sp)	! line 1964
	jal	ra, min_caml_create_float_array	! line 1964
	lw	ra, 0(sp)	! line 1964
	addi	sp, sp, 184	! line 1964
	lw	t1, -180(sp)	! line 1964
	sw	t0, 12(t1)	! line 1964
	li	t0, 3	! line 1965
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1965
	mv	tmp, ra	! line 1965
	subi	sp, sp, 184	! line 1965
	sw	ra, 0(sp)	! line 1965
	jal	ra, min_caml_create_float_array	! line 1965
	lw	ra, 0(sp)	! line 1965
	addi	sp, sp, 184	! line 1965
	lw	t1, -180(sp)	! line 1965
	sw	t0, 16(t1)	! line 1965
	li	t0, 1	! line 1978
	mv	tmp, ra	! line 1978
	mv	t1, zero	! line 1978
	subi	sp, sp, 184	! line 1978
	sw	ra, 0(sp)	! line 1978
	jal	ra, min_caml_create_array	! line 1978
	lw	ra, 0(sp)	! line 1978
	addi	sp, sp, 184	! line 1978
	li	t1, 3	! line 1960
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1960
	sw	t0, -184(sp)	! line 1960
	mv	tmp, ra	! line 1960
	mv	t0, t1	! line 1960
	subi	sp, sp, 192	! line 1960
	sw	ra, 0(sp)	! line 1960
	jal	ra, min_caml_create_float_array	! line 1960
	lw	ra, 0(sp)	! line 1960
	addi	sp, sp, 192	! line 1960
	mv	t1, t0	! line 1960
	li	t0, 5	! line 1961
	mv	tmp, ra	! line 1961
	subi	sp, sp, 192	! line 1961
	sw	ra, 0(sp)	! line 1961
	jal	ra, min_caml_create_array	! line 1961
	lw	ra, 0(sp)	! line 1961
	addi	sp, sp, 192	! line 1961
	li	t1, 3	! line 1962
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1962
	sw	t0, -188(sp)	! line 1962
	mv	tmp, ra	! line 1962
	mv	t0, t1	! line 1962
	subi	sp, sp, 192	! line 1962
	sw	ra, 0(sp)	! line 1962
	jal	ra, min_caml_create_float_array	! line 1962
	lw	ra, 0(sp)	! line 1962
	addi	sp, sp, 192	! line 1962
	lw	t1, -188(sp)	! line 1962
	sw	t0, 4(t1)	! line 1962
	li	t0, 3	! line 1963
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1963
	mv	tmp, ra	! line 1963
	subi	sp, sp, 192	! line 1963
	sw	ra, 0(sp)	! line 1963
	jal	ra, min_caml_create_float_array	! line 1963
	lw	ra, 0(sp)	! line 1963
	addi	sp, sp, 192	! line 1963
	lw	t1, -188(sp)	! line 1963
	sw	t0, 8(t1)	! line 1963
	li	t0, 3	! line 1964
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1964
	mv	tmp, ra	! line 1964
	subi	sp, sp, 192	! line 1964
	sw	ra, 0(sp)	! line 1964
	jal	ra, min_caml_create_float_array	! line 1964
	lw	ra, 0(sp)	! line 1964
	addi	sp, sp, 192	! line 1964
	lw	t1, -188(sp)	! line 1964
	sw	t0, 12(t1)	! line 1964
	li	t0, 3	! line 1965
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1965
	mv	tmp, ra	! line 1965
	subi	sp, sp, 192	! line 1965
	sw	ra, 0(sp)	! line 1965
	jal	ra, min_caml_create_float_array	! line 1965
	lw	ra, 0(sp)	! line 1965
	addi	sp, sp, 192	! line 1965
	lw	t1, -188(sp)	! line 1965
	sw	t0, 16(t1)	! line 1965
	mv	t0, hp	! line 1994
	addi	hp, hp, 32	! line 1994
	sw	t1, 28(t0)	! line 1994
	lw	t1, -184(sp)	! line 1994
	sw	t1, 24(t0)	! line 1994
	lw	t1, -180(sp)	! line 1994
	sw	t1, 20(t0)	! line 1994
	lw	t1, -176(sp)	! line 1994
	sw	t1, 16(t0)	! line 1994
	lw	t1, -172(sp)	! line 1994
	sw	t1, 12(t0)	! line 1994
	lw	t1, -168(sp)	! line 1994
	sw	t1, 8(t0)	! line 1994
	lw	t1, -164(sp)	! line 1994
	sw	t1, 4(t0)	! line 1994
	lw	t1, -160(sp)	! line 1994
	sw	t1, 0(t0)	! line 1994
	mv	t1, t0	! line 1994
	lw	t0, -156(sp)	! line 1994
	mv	tmp, ra	! line 1994
	subi	sp, sp, 192	! line 1994
	sw	ra, 0(sp)	! line 1994
	jal	ra, min_caml_create_array	! line 1994
	lw	ra, 0(sp)	! line 1994
	addi	sp, sp, 192	! line 1994
	lw	t1, -112(sp)	! line 1995
	lw	t2, 0(t1)	! line 1995
	subi	t2, t2, 2	! line 1995
	mv	tmp, ra	! line 2173
	mv	t1, t2	! line 2173
	subi	sp, sp, 192	! line 2173
	sw	ra, 0(sp)	! line 2173
	jal	ra, init_line_elements.2959	! line 2173
	lw	ra, 0(sp)	! line 2173
	addi	sp, sp, 192	! line 2173
	lw	t1, -112(sp)	! line 1994
	lw	t2, 0(t1)	! line 1994
	li	t3, 3	! line 1972
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1972
	sw	t0, -192(sp)	! line 1972
	sw	t2, -196(sp)	! line 1972
	mv	tmp, ra	! line 1972
	mv	t0, t3	! line 1972
	subi	sp, sp, 200	! line 1972
	sw	ra, 0(sp)	! line 1972
	jal	ra, min_caml_create_float_array	! line 1972
	lw	ra, 0(sp)	! line 1972
	addi	sp, sp, 200	! line 1972
	li	t1, 3	! line 1960
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1960
	sw	t0, -200(sp)	! line 1960
	mv	tmp, ra	! line 1960
	mv	t0, t1	! line 1960
	subi	sp, sp, 208	! line 1960
	sw	ra, 0(sp)	! line 1960
	jal	ra, min_caml_create_float_array	! line 1960
	lw	ra, 0(sp)	! line 1960
	addi	sp, sp, 208	! line 1960
	mv	t1, t0	! line 1960
	li	t0, 5	! line 1961
	mv	tmp, ra	! line 1961
	subi	sp, sp, 208	! line 1961
	sw	ra, 0(sp)	! line 1961
	jal	ra, min_caml_create_array	! line 1961
	lw	ra, 0(sp)	! line 1961
	addi	sp, sp, 208	! line 1961
	li	t1, 3	! line 1962
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1962
	sw	t0, -204(sp)	! line 1962
	mv	tmp, ra	! line 1962
	mv	t0, t1	! line 1962
	subi	sp, sp, 208	! line 1962
	sw	ra, 0(sp)	! line 1962
	jal	ra, min_caml_create_float_array	! line 1962
	lw	ra, 0(sp)	! line 1962
	addi	sp, sp, 208	! line 1962
	lw	t1, -204(sp)	! line 1962
	sw	t0, 4(t1)	! line 1962
	li	t0, 3	! line 1963
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1963
	mv	tmp, ra	! line 1963
	subi	sp, sp, 208	! line 1963
	sw	ra, 0(sp)	! line 1963
	jal	ra, min_caml_create_float_array	! line 1963
	lw	ra, 0(sp)	! line 1963
	addi	sp, sp, 208	! line 1963
	lw	t1, -204(sp)	! line 1963
	sw	t0, 8(t1)	! line 1963
	li	t0, 3	! line 1964
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1964
	mv	tmp, ra	! line 1964
	subi	sp, sp, 208	! line 1964
	sw	ra, 0(sp)	! line 1964
	jal	ra, min_caml_create_float_array	! line 1964
	lw	ra, 0(sp)	! line 1964
	addi	sp, sp, 208	! line 1964
	lw	t1, -204(sp)	! line 1964
	sw	t0, 12(t1)	! line 1964
	li	t0, 3	! line 1965
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1965
	mv	tmp, ra	! line 1965
	subi	sp, sp, 208	! line 1965
	sw	ra, 0(sp)	! line 1965
	jal	ra, min_caml_create_float_array	! line 1965
	lw	ra, 0(sp)	! line 1965
	addi	sp, sp, 208	! line 1965
	lw	t1, -204(sp)	! line 1965
	sw	t0, 16(t1)	! line 1965
	li	t0, 5	! line 1974
	mv	tmp, ra	! line 1974
	mv	t1, zero	! line 1974
	subi	sp, sp, 208	! line 1974
	sw	ra, 0(sp)	! line 1974
	jal	ra, min_caml_create_array	! line 1974
	lw	ra, 0(sp)	! line 1974
	addi	sp, sp, 208	! line 1974
	li	t1, 5	! line 1975
	sw	t0, -208(sp)	! line 1975
	mv	tmp, ra	! line 1975
	mv	t0, t1	! line 1975
	mv	t1, zero	! line 1975
	subi	sp, sp, 216	! line 1975
	sw	ra, 0(sp)	! line 1975
	jal	ra, min_caml_create_array	! line 1975
	lw	ra, 0(sp)	! line 1975
	addi	sp, sp, 216	! line 1975
	li	t1, 3	! line 1960
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1960
	sw	t0, -212(sp)	! line 1960
	mv	tmp, ra	! line 1960
	mv	t0, t1	! line 1960
	subi	sp, sp, 216	! line 1960
	sw	ra, 0(sp)	! line 1960
	jal	ra, min_caml_create_float_array	! line 1960
	lw	ra, 0(sp)	! line 1960
	addi	sp, sp, 216	! line 1960
	mv	t1, t0	! line 1960
	li	t0, 5	! line 1961
	mv	tmp, ra	! line 1961
	subi	sp, sp, 216	! line 1961
	sw	ra, 0(sp)	! line 1961
	jal	ra, min_caml_create_array	! line 1961
	lw	ra, 0(sp)	! line 1961
	addi	sp, sp, 216	! line 1961
	li	t1, 3	! line 1962
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1962
	sw	t0, -216(sp)	! line 1962
	mv	tmp, ra	! line 1962
	mv	t0, t1	! line 1962
	subi	sp, sp, 224	! line 1962
	sw	ra, 0(sp)	! line 1962
	jal	ra, min_caml_create_float_array	! line 1962
	lw	ra, 0(sp)	! line 1962
	addi	sp, sp, 224	! line 1962
	lw	t1, -216(sp)	! line 1962
	sw	t0, 4(t1)	! line 1962
	li	t0, 3	! line 1963
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1963
	mv	tmp, ra	! line 1963
	subi	sp, sp, 224	! line 1963
	sw	ra, 0(sp)	! line 1963
	jal	ra, min_caml_create_float_array	! line 1963
	lw	ra, 0(sp)	! line 1963
	addi	sp, sp, 224	! line 1963
	lw	t1, -216(sp)	! line 1963
	sw	t0, 8(t1)	! line 1963
	li	t0, 3	! line 1964
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1964
	mv	tmp, ra	! line 1964
	subi	sp, sp, 224	! line 1964
	sw	ra, 0(sp)	! line 1964
	jal	ra, min_caml_create_float_array	! line 1964
	lw	ra, 0(sp)	! line 1964
	addi	sp, sp, 224	! line 1964
	lw	t1, -216(sp)	! line 1964
	sw	t0, 12(t1)	! line 1964
	li	t0, 3	! line 1965
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1965
	mv	tmp, ra	! line 1965
	subi	sp, sp, 224	! line 1965
	sw	ra, 0(sp)	! line 1965
	jal	ra, min_caml_create_float_array	! line 1965
	lw	ra, 0(sp)	! line 1965
	addi	sp, sp, 224	! line 1965
	lw	t1, -216(sp)	! line 1965
	sw	t0, 16(t1)	! line 1965
	li	t0, 3	! line 1960
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1960
	mv	tmp, ra	! line 1960
	subi	sp, sp, 224	! line 1960
	sw	ra, 0(sp)	! line 1960
	jal	ra, min_caml_create_float_array	! line 1960
	lw	ra, 0(sp)	! line 1960
	addi	sp, sp, 224	! line 1960
	mv	t1, t0	! line 1960
	li	t0, 5	! line 1961
	mv	tmp, ra	! line 1961
	subi	sp, sp, 224	! line 1961
	sw	ra, 0(sp)	! line 1961
	jal	ra, min_caml_create_array	! line 1961
	lw	ra, 0(sp)	! line 1961
	addi	sp, sp, 224	! line 1961
	li	t1, 3	! line 1962
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1962
	sw	t0, -220(sp)	! line 1962
	mv	tmp, ra	! line 1962
	mv	t0, t1	! line 1962
	subi	sp, sp, 224	! line 1962
	sw	ra, 0(sp)	! line 1962
	jal	ra, min_caml_create_float_array	! line 1962
	lw	ra, 0(sp)	! line 1962
	addi	sp, sp, 224	! line 1962
	lw	t1, -220(sp)	! line 1962
	sw	t0, 4(t1)	! line 1962
	li	t0, 3	! line 1963
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1963
	mv	tmp, ra	! line 1963
	subi	sp, sp, 224	! line 1963
	sw	ra, 0(sp)	! line 1963
	jal	ra, min_caml_create_float_array	! line 1963
	lw	ra, 0(sp)	! line 1963
	addi	sp, sp, 224	! line 1963
	lw	t1, -220(sp)	! line 1963
	sw	t0, 8(t1)	! line 1963
	li	t0, 3	! line 1964
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1964
	mv	tmp, ra	! line 1964
	subi	sp, sp, 224	! line 1964
	sw	ra, 0(sp)	! line 1964
	jal	ra, min_caml_create_float_array	! line 1964
	lw	ra, 0(sp)	! line 1964
	addi	sp, sp, 224	! line 1964
	lw	t1, -220(sp)	! line 1964
	sw	t0, 12(t1)	! line 1964
	li	t0, 3	! line 1965
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1965
	mv	tmp, ra	! line 1965
	subi	sp, sp, 224	! line 1965
	sw	ra, 0(sp)	! line 1965
	jal	ra, min_caml_create_float_array	! line 1965
	lw	ra, 0(sp)	! line 1965
	addi	sp, sp, 224	! line 1965
	lw	t1, -220(sp)	! line 1965
	sw	t0, 16(t1)	! line 1965
	li	t0, 1	! line 1978
	mv	tmp, ra	! line 1978
	mv	t1, zero	! line 1978
	subi	sp, sp, 224	! line 1978
	sw	ra, 0(sp)	! line 1978
	jal	ra, min_caml_create_array	! line 1978
	lw	ra, 0(sp)	! line 1978
	addi	sp, sp, 224	! line 1978
	li	t1, 3	! line 1960
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1960
	sw	t0, -224(sp)	! line 1960
	mv	tmp, ra	! line 1960
	mv	t0, t1	! line 1960
	subi	sp, sp, 232	! line 1960
	sw	ra, 0(sp)	! line 1960
	jal	ra, min_caml_create_float_array	! line 1960
	lw	ra, 0(sp)	! line 1960
	addi	sp, sp, 232	! line 1960
	mv	t1, t0	! line 1960
	li	t0, 5	! line 1961
	mv	tmp, ra	! line 1961
	subi	sp, sp, 232	! line 1961
	sw	ra, 0(sp)	! line 1961
	jal	ra, min_caml_create_array	! line 1961
	lw	ra, 0(sp)	! line 1961
	addi	sp, sp, 232	! line 1961
	li	t1, 3	! line 1962
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1962
	sw	t0, -228(sp)	! line 1962
	mv	tmp, ra	! line 1962
	mv	t0, t1	! line 1962
	subi	sp, sp, 232	! line 1962
	sw	ra, 0(sp)	! line 1962
	jal	ra, min_caml_create_float_array	! line 1962
	lw	ra, 0(sp)	! line 1962
	addi	sp, sp, 232	! line 1962
	lw	t1, -228(sp)	! line 1962
	sw	t0, 4(t1)	! line 1962
	li	t0, 3	! line 1963
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1963
	mv	tmp, ra	! line 1963
	subi	sp, sp, 232	! line 1963
	sw	ra, 0(sp)	! line 1963
	jal	ra, min_caml_create_float_array	! line 1963
	lw	ra, 0(sp)	! line 1963
	addi	sp, sp, 232	! line 1963
	lw	t1, -228(sp)	! line 1963
	sw	t0, 8(t1)	! line 1963
	li	t0, 3	! line 1964
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1964
	mv	tmp, ra	! line 1964
	subi	sp, sp, 232	! line 1964
	sw	ra, 0(sp)	! line 1964
	jal	ra, min_caml_create_float_array	! line 1964
	lw	ra, 0(sp)	! line 1964
	addi	sp, sp, 232	! line 1964
	lw	t1, -228(sp)	! line 1964
	sw	t0, 12(t1)	! line 1964
	li	t0, 3	! line 1965
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1965
	mv	tmp, ra	! line 1965
	subi	sp, sp, 232	! line 1965
	sw	ra, 0(sp)	! line 1965
	jal	ra, min_caml_create_float_array	! line 1965
	lw	ra, 0(sp)	! line 1965
	addi	sp, sp, 232	! line 1965
	lw	t1, -228(sp)	! line 1965
	sw	t0, 16(t1)	! line 1965
	mv	t0, hp	! line 1994
	addi	hp, hp, 32	! line 1994
	sw	t1, 28(t0)	! line 1994
	lw	t1, -224(sp)	! line 1994
	sw	t1, 24(t0)	! line 1994
	lw	t1, -220(sp)	! line 1994
	sw	t1, 20(t0)	! line 1994
	lw	t1, -216(sp)	! line 1994
	sw	t1, 16(t0)	! line 1994
	lw	t1, -212(sp)	! line 1994
	sw	t1, 12(t0)	! line 1994
	lw	t1, -208(sp)	! line 1994
	sw	t1, 8(t0)	! line 1994
	lw	t1, -204(sp)	! line 1994
	sw	t1, 4(t0)	! line 1994
	lw	t1, -200(sp)	! line 1994
	sw	t1, 0(t0)	! line 1994
	mv	t1, t0	! line 1994
	lw	t0, -196(sp)	! line 1994
	mv	tmp, ra	! line 1994
	subi	sp, sp, 232	! line 1994
	sw	ra, 0(sp)	! line 1994
	jal	ra, min_caml_create_array	! line 1994
	lw	ra, 0(sp)	! line 1994
	addi	sp, sp, 232	! line 1994
	lw	t1, -112(sp)	! line 1995
	lw	t2, 0(t1)	! line 1995
	subi	t2, t2, 2	! line 1995
	mv	tmp, ra	! line 2174
	mv	t1, t2	! line 2174
	subi	sp, sp, 232	! line 2174
	sw	ra, 0(sp)	! line 2174
	jal	ra, init_line_elements.2959	! line 2174
	lw	ra, 0(sp)	! line 2174
	addi	sp, sp, 232	! line 2174
	lw	t6, -108(sp)	! line 663
	sw	t0, -232(sp)	! line 663
	subi	sp, sp, 240	! line 663
	sw	ra, 0(sp)	! line 663
	lw	tmp, 0(t6)	! line 663
	jalr	ra, tmp, 0	! line 663
	lw	ra, 0(sp)	! line 663
	addi	sp, sp, 240	! line 663
	lw	t6, -104(sp)	! line 664
	subi	sp, sp, 240	! line 664
	sw	ra, 0(sp)	! line 664
	lw	tmp, 0(t6)	! line 664
	jalr	ra, tmp, 0	! line 664
	lw	ra, 0(sp)	! line 664
	addi	sp, sp, 240	! line 664
	lw	t6, -100(sp)	! line 621
	mv	t0, zero	! line 621
	subi	sp, sp, 240	! line 621
	sw	ra, 0(sp)	! line 621
	lw	tmp, 0(t6)	! line 621
	jalr	ra, tmp, 0	! line 621
	lw	ra, 0(sp)	! line 621
	addi	sp, sp, 240	! line 621
	bne	t0, zero, beq_else.21056	! line 665
	lw	t0, -76(sp)	! line 624
	sw	zero, 0(t0)	! line 624
	jal	%zero, beq_cont.21057	! line 665
beq_else.21056:
	li	t0, 1	! line 622
	lw	t6, -72(sp)	! line 622
	subi	sp, sp, 240	! line 622
	sw	ra, 0(sp)	! line 622
	lw	tmp, 0(t6)	! line 622
	jalr	ra, tmp, 0	! line 622
	lw	ra, 0(sp)	! line 622
	addi	sp, sp, 240	! line 622
beq_cont.21057:
	lw	t6, -48(sp)	! line 666
	mv	t0, zero	! line 666
	subi	sp, sp, 240	! line 666
	sw	ra, 0(sp)	! line 666
	lw	tmp, 0(t6)	! line 666
	jalr	ra, tmp, 0	! line 666
	lw	ra, 0(sp)	! line 666
	addi	sp, sp, 240	! line 666
	mv	tmp, ra	! line 667
	mv	t0, zero	! line 667
	subi	sp, sp, 240	! line 667
	sw	ra, 0(sp)	! line 667
	jal	ra, read_or_network.2672	! line 667
	lw	ra, 0(sp)	! line 667
	addi	sp, sp, 240	! line 667
	lw	t1, -40(sp)	! line 2175
	sw	t0, 0(t1)	! line 2175
	li	t0, 80	! line 1811
	print_char t0	! line 1811
	lw	t0, -32(sp)	! line 1812
	addi	t1, t0, 48	! line 1812
	print_char t1	! line 1812
	li	t1, 10	! line 1813
	print_char t1	! line 1813
	lw	t1, -112(sp)	! line 1814
	lw	t2, 0(t1)	! line 1814
	mv	tmp, ra	! line 1814
	mv	t0, t2	! line 1814
	subi	sp, sp, 240	! line 1814
	sw	ra, 0(sp)	! line 1814
	jal	ra, print_int.2506	! line 1814
	lw	ra, 0(sp)	! line 1814
	addi	sp, sp, 240	! line 1814
	li	t0, 32	! line 1815
	print_char t0	! line 1815
	lw	t0, -112(sp)	! line 1816
	lw	t1, 4(t0)	! line 1816
	mv	tmp, ra	! line 1816
	mv	t0, t1	! line 1816
	subi	sp, sp, 240	! line 1816
	sw	ra, 0(sp)	! line 1816
	jal	ra, print_int.2506	! line 1816
	lw	ra, 0(sp)	! line 1816
	addi	sp, sp, 240	! line 1816
	li	t0, 32	! line 1817
	print_char t0	! line 1817
	li	t0, 255	! line 1818
	mv	tmp, ra	! line 1818
	subi	sp, sp, 240	! line 1818
	sw	ra, 0(sp)	! line 1818
	jal	ra, print_int.2506	! line 1818
	lw	ra, 0(sp)	! line 1818
	addi	sp, sp, 240	! line 1818
	li	t0, 10	! line 1819
	print_char t0	! line 2176
	li	t0, 4	! line 2100
	lw	t6, -96(sp)	! line 2100
	subi	sp, sp, 240	! line 2100
	sw	ra, 0(sp)	! line 2100
	lw	tmp, 0(t6)	! line 2100
	jalr	ra, tmp, 0	! line 2100
	lw	ra, 0(sp)	! line 2100
	addi	sp, sp, 240	! line 2100
	li	t0, 9	! line 2101
	lw	t6, -84(sp)	! line 2101
	mv	t2, zero	! line 2101
	mv	t1, zero	! line 2101
	subi	sp, sp, 240	! line 2101
	sw	ra, 0(sp)	! line 2101
	lw	tmp, 0(t6)	! line 2101
	jalr	ra, tmp, 0	! line 2101
	lw	ra, 0(sp)	! line 2101
	addi	sp, sp, 240	! line 2101
	lw	t0, -80(sp)	! line 2094
	lw	t1, 16(t0)	! line 2094
	lw	t2, 476(t1)	! line 2087
	lw	t3, -76(sp)	! line 1015
	lw	t4, 0(t3)	! line 1015
	li	t5, 1	! line 1015
	subi	t4, t4, 1	! line 1015
	sw	t1, -236(sp)	! line 2087
	blt	t4, zero, bge_else.21058	! line 2087
	slli	t6, t4, 2	! line 999
	lw	s0, -44(sp)	! line 999
	add	t6, s0, t6	! line 999
	lw	t6, 0(t6)	! line 999
	lw	s1, 4(t2)	! line 1000-1010
	lw	s2, 0(t2)	! line 409
	lw	s0, 4(t6)	! line 403
	sw	t2, -240(sp)	! line 1003-1008
	bne	s0, t5, beq_else.21060	! line 1003-1008
	sw	s1, -244(sp)	! line 1004
	sw	t4, -248(sp)	! line 1004
	mv	tmp, ra	! line 1004
	mv	t1, t6	! line 1004
	mv	t0, s2	! line 1004
	subi	sp, sp, 256	! line 1004
	sw	ra, 0(sp)	! line 1004
	jal	ra, setup_rect_table.2762	! line 1004
	lw	ra, 0(sp)	! line 1004
	addi	sp, sp, 256	! line 1004
	lw	t1, -248(sp)	! line 1004
	slli	t2, t1, 2	! line 1004
	lw	t3, -244(sp)	! line 1004
	add	t2, t3, t2	! line 1004
	sw	t0, 0(t2)	! line 1004
	jal	%zero, beq_cont.21061	! line 1003-1008
beq_else.21060:
	li	t5, 2	! line 1005
	bne	s0, t5, beq_else.21062	! line 1005-1008
	sw	s1, -244(sp)	! line 1006
	sw	t4, -248(sp)	! line 1006
	mv	tmp, ra	! line 1006
	mv	t1, t6	! line 1006
	mv	t0, s2	! line 1006
	subi	sp, sp, 256	! line 1006
	sw	ra, 0(sp)	! line 1006
	jal	ra, setup_surface_table.2765	! line 1006
	lw	ra, 0(sp)	! line 1006
	addi	sp, sp, 256	! line 1006
	lw	t1, -248(sp)	! line 1006
	slli	t2, t1, 2	! line 1006
	lw	t3, -244(sp)	! line 1006
	add	t2, t3, t2	! line 1006
	sw	t0, 0(t2)	! line 1006
	jal	%zero, beq_cont.21063	! line 1005-1008
beq_else.21062:
	sw	s1, -244(sp)	! line 1008
	sw	t4, -248(sp)	! line 1008
	mv	tmp, ra	! line 1008
	mv	t1, t6	! line 1008
	mv	t0, s2	! line 1008
	subi	sp, sp, 256	! line 1008
	sw	ra, 0(sp)	! line 1008
	jal	ra, setup_second_table.2768	! line 1008
	lw	ra, 0(sp)	! line 1008
	addi	sp, sp, 256	! line 1008
	lw	t1, -248(sp)	! line 1008
	slli	t2, t1, 2	! line 1008
	lw	t3, -244(sp)	! line 1008
	add	t2, t3, t2	! line 1008
	sw	t0, 0(t2)	! line 1008
beq_cont.21063:
beq_cont.21061:
	subi	t1, t1, 1	! line 1010
	lw	t0, -240(sp)	! line 1010
	lw	t6, -60(sp)	! line 1010
	subi	sp, sp, 256	! line 1010
	sw	ra, 0(sp)	! line 1010
	lw	tmp, 0(t6)	! line 1010
	jalr	ra, tmp, 0	! line 1010
	lw	ra, 0(sp)	! line 1010
	addi	sp, sp, 256	! line 1010
	jal	%zero, bge_cont.21059	! line 2087
bge_else.21058:
bge_cont.21059:
	li	t1, 118	! line 2088
	lw	t0, -236(sp)	! line 2094
	lw	t6, -68(sp)	! line 2094
	subi	sp, sp, 256	! line 2094
	sw	ra, 0(sp)	! line 2094
	lw	tmp, 0(t6)	! line 2094
	jalr	ra, tmp, 0	! line 2094
	lw	ra, 0(sp)	! line 2094
	addi	sp, sp, 256	! line 2094
	lw	t0, -80(sp)	! line 2094
	lw	t0, 12(t0)	! line 2094
	li	t1, 119	! line 2094
	lw	t6, -68(sp)	! line 2094
	subi	sp, sp, 256	! line 2094
	sw	ra, 0(sp)	! line 2094
	lw	tmp, 0(t6)	! line 2094
	jalr	ra, tmp, 0	! line 2094
	lw	ra, 0(sp)	! line 2094
	addi	sp, sp, 256	! line 2094
	li	t0, 2	! line 2095
	lw	t6, -64(sp)	! line 2177
	subi	sp, sp, 256	! line 2177
	sw	ra, 0(sp)	! line 2177
	lw	tmp, 0(t6)	! line 2177
	jalr	ra, tmp, 0	! line 2177
	lw	ra, 0(sp)	! line 2177
	addi	sp, sp, 256	! line 2177
	lw	t0, -56(sp)	! line 61
	flw	f0, 0(t0)	! line 61
	lw	t1, -28(sp)	! line 61
	fsw	f0, 0(t1)	! line 61
	flw	f0, 4(t0)	! line 62
	fsw	f0, 4(t1)	! line 62
	flw	f0, 8(t0)	! line 63
	fsw	f0, 8(t1)	! line 2178
	lw	t0, -76(sp)	! line 1015
	lw	t1, 0(t0)	! line 1015
	subi	t1, t1, 1	! line 1015
	lw	t2, -52(sp)	! line 2179
	lw	t6, -60(sp)	! line 2179
	mv	t0, t2	! line 2179
	subi	sp, sp, 256	! line 2179
	sw	ra, 0(sp)	! line 2179
	lw	tmp, 0(t6)	! line 2179
	jalr	ra, tmp, 0	! line 2179
	lw	ra, 0(sp)	! line 2179
	addi	sp, sp, 256	! line 2179
	lw	t0, -76(sp)	! line 2180
	lw	t0, 0(t0)	! line 2180
	subi	t0, t0, 1	! line 2180
	blt	t0, zero, bge_else.21064	! line 2180
	slli	t1, t0, 2	! line 2148
	lw	t2, -44(sp)	! line 2148
	add	t1, t2, t1	! line 2148
	lw	t1, 0(t1)	! line 2148
	lw	t2, 8(t1)	! line 2149-2159
	li	t3, 2	! line 2149
	bne	t2, t3, beq_else.21066	! line 2149-2159
	lw	t2, 28(t1)	! line 2150-2158
	flw	f0, 0(t2)	! line 2150
	la	tmp, l.14373
	flw	f1, 0(tmp)	! line 2150
	fless	t2, f0, f1	! line 2150
	bne	t2, zero, beq_else.21068	! line 2150-2158
	jal	%zero, beq_cont.21069	! line 2150-2158
beq_else.21068:
	lw	t2, 4(t1)	! line 2151-2157
	li	t3, 1	! line 2153
	bne	t2, t3, beq_else.21070	! line 2153-2157
	lw	t6, -24(sp)	! line 2154
	subi	sp, sp, 256	! line 2154
	sw	ra, 0(sp)	! line 2154
	lw	tmp, 0(t6)	! line 2154
	jalr	ra, tmp, 0	! line 2154
	lw	ra, 0(sp)	! line 2154
	addi	sp, sp, 256	! line 2154
	jal	%zero, beq_cont.21071	! line 2153-2157
beq_else.21070:
	li	t3, 2	! line 2155
	bne	t2, t3, beq_else.21072	! line 2155-2157
	lw	t6, -20(sp)	! line 2156
	subi	sp, sp, 256	! line 2156
	sw	ra, 0(sp)	! line 2156
	lw	tmp, 0(t6)	! line 2156
	jalr	ra, tmp, 0	! line 2156
	lw	ra, 0(sp)	! line 2156
	addi	sp, sp, 256	! line 2156
	jal	%zero, beq_cont.21073	! line 2155-2157
beq_else.21072:
beq_cont.21073:
beq_cont.21071:
beq_cont.21069:
	jal	%zero, beq_cont.21067	! line 2149-2159
beq_else.21066:
beq_cont.21067:
	jal	%zero, bge_cont.21065	! line 2180
bge_else.21064:
bge_cont.21065:
	lw	t0, -92(sp)	! line 1910
	flw	f0, 0(t0)	! line 1910
	lw	t1, -88(sp)	! line 1910
	lw	t2, 4(t1)	! line 1910
	sub	t2, zero, t2	! line 1910
	itof	f1, t2	! line 1910
	fmul	f0, f0, f1	! line 1910
	lw	t2, -16(sp)	! line 1913
	flw	f1, 0(t2)	! line 1913
	fmul	f1, f1, f0	! line 1913
	lw	t3, -8(sp)	! line 1913
	flw	f2, 0(t3)	! line 1913
	fadd	f1, f1, f2	! line 1913
	flw	f2, 4(t2)	! line 1914
	fmul	f2, f2, f0	! line 1914
	flw	f3, 4(t3)	! line 1914
	fadd	f2, f2, f3	! line 1914
	flw	f3, 8(t2)	! line 1915
	fmul	f0, f3, f0	! line 1915
	flw	f3, 8(t3)	! line 1915
	fadd	f0, f0, f3	! line 1915
	lw	t4, -112(sp)	! line 1916
	lw	t5, 0(t4)	! line 1916
	subi	t5, t5, 1	! line 1916
	lw	t6, -192(sp)	! line 2181
	lw	s0, -36(sp)	! line 2181
	mv	t2, zero	! line 2181
	mv	t1, t5	! line 2181
	mv	t0, t6	! line 2181
	mv	t6, s0	! line 2181
	fmv	f7, f2	! line 2181
	fmv	f2, f0	! line 2181
	fmv	f0, f1	! line 2181
	fmv	f1, f7	! line 2181
	subi	sp, sp, 256	! line 2181
	sw	ra, 0(sp)	! line 2181
	lw	tmp, 0(t6)	! line 2181
	jalr	ra, tmp, 0	! line 2181
	lw	ra, 0(sp)	! line 2181
	addi	sp, sp, 256	! line 2181
	li	t2, 2	! line 2182
	li	t0, 1	! line 1945
	lw	t1, -112(sp)	! line 1945
	lw	t3, 4(t1)	! line 1945
	blt	zero, t3, bge_else.21074	! line 1945-1952
	ret
bge_else.21074:
	subi	t3, t3, 1	! line 1947
	blt	zero, t3, bge_else.21076	! line 1947-1949
	jal	%zero, bge_cont.21077	! line 1947-1949
bge_else.21076:
	lw	t3, -92(sp)	! line 1910
	flw	f0, 0(t3)	! line 1910
	lw	t3, -88(sp)	! line 1910
	lw	t3, 4(t3)	! line 1910
	sub	t0, t0, t3	! line 1910
	itof	f1, t0	! line 1910
	fmul	f0, f0, f1	! line 1910
	lw	t0, -16(sp)	! line 1913
	flw	f1, 0(t0)	! line 1913
	fmul	f1, f1, f0	! line 1913
	lw	t3, -8(sp)	! line 1913
	flw	f2, 0(t3)	! line 1913
	fadd	f1, f1, f2	! line 1913
	flw	f2, 4(t0)	! line 1914
	fmul	f2, f2, f0	! line 1914
	flw	f3, 4(t3)	! line 1914
	fadd	f2, f2, f3	! line 1914
	flw	f3, 8(t0)	! line 1915
	fmul	f0, f3, f0	! line 1915
	flw	f3, 8(t3)	! line 1915
	fadd	f0, f0, f3	! line 1915
	lw	t0, 0(t1)	! line 1916
	subi	t1, t0, 1	! line 1916
	lw	t0, -232(sp)	! line 1916
	lw	t6, -36(sp)	! line 1916
	fmv	f7, f2	! line 1916
	fmv	f2, f0	! line 1916
	fmv	f0, f1	! line 1916
	fmv	f1, f7	! line 1916
	subi	sp, sp, 256	! line 1916
	sw	ra, 0(sp)	! line 1916
	lw	tmp, 0(t6)	! line 1916
	jalr	ra, tmp, 0	! line 1916
	lw	ra, 0(sp)	! line 1916
	addi	sp, sp, 256	! line 1916
bge_cont.21077:
	lw	t2, -152(sp)	! line 1950
	lw	t3, -192(sp)	! line 1950
	lw	t4, -232(sp)	! line 1950
	lw	t5, -32(sp)	! line 1950
	lw	t6, -4(sp)	! line 1950
	mv	t1, zero	! line 1950
	mv	t0, zero	! line 1950
	subi	sp, sp, 256	! line 1950
	sw	ra, 0(sp)	! line 1950
	lw	tmp, 0(t6)	! line 1950
	jalr	ra, tmp, 0	! line 1950
	lw	ra, 0(sp)	! line 1950
	addi	sp, sp, 256	! line 1950
	li	t0, 1	! line 1951
	li	t4, 4	! line 1951
	lw	t1, -192(sp)	! line 1951
	lw	t2, -232(sp)	! line 1951
	lw	t3, -152(sp)	! line 1951
	lw	t5, -32(sp)	! line 1951
	lw	t6, -12(sp)	! line 1951
	lw	tmp, 0(t6)	! line 1951
	jalr	%zero, tmp, 0	! line 1951
_min_caml_start: # main entry point
	subi sp, sp, 4
	sw ra, 0(sp)
#	main program starts
	la	tmp, l.16404
	flw	f0, 0(tmp)	! line 2
	li	t0, 1	! line 6
	fsw	f0, -4(sp)	! line 6
	mv	tmp, ra	! line 6
	mv	t1, zero	! line 6
	subi	sp, sp, 8	! line 6
	sw	ra, 0(sp)	! line 6
	jal	ra, min_caml_create_array	! line 6
	lw	ra, 0(sp)	! line 6
	addi	sp, sp, 8	! line 6
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 11
	sw	t0, -8(sp)	! line 11
	mv	tmp, ra	! line 11
	mv	t0, zero	! line 11
	subi	sp, sp, 16	! line 11
	sw	ra, 0(sp)	! line 11
	jal	ra, min_caml_create_float_array	! line 11
	lw	ra, 0(sp)	! line 11
	addi	sp, sp, 16	! line 11
	li	t1, 60	! line 12
	mv	t2, hp	! line 12
	addi	hp, hp, 48	! line 12
	sw	t0, 40(t2)	! line 12
	sw	t0, 36(t2)	! line 12
	sw	t0, 32(t2)	! line 12
	sw	t0, 28(t2)	! line 12
	sw	zero, 24(t2)	! line 12
	sw	t0, 20(t2)	! line 12
	sw	t0, 16(t2)	! line 12
	sw	zero, 12(t2)	! line 12
	sw	zero, 8(t2)	! line 12
	sw	zero, 4(t2)	! line 12
	sw	zero, 0(t2)	! line 12
	mv	t0, t2	! line 12
	mv	tmp, ra	! line 11-12
	mv	t5, t1	! line 11-12
	mv	t1, t0	! line 11-12
	mv	t0, t5	! line 11-12
	subi	sp, sp, 16	! line 11-12
	sw	ra, 0(sp)	! line 11-12
	jal	ra, min_caml_create_array	! line 11-12
	lw	ra, 0(sp)	! line 11-12
	addi	sp, sp, 16	! line 11-12
	li	t1, 3	! line 16
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 16
	sw	t0, -12(sp)	! line 16
	mv	tmp, ra	! line 16
	mv	t0, t1	! line 16
	subi	sp, sp, 16	! line 16
	sw	ra, 0(sp)	! line 16
	jal	ra, min_caml_create_float_array	! line 16
	lw	ra, 0(sp)	! line 16
	addi	sp, sp, 16	! line 16
	li	t1, 3	! line 19
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 19
	sw	t0, -16(sp)	! line 19
	mv	tmp, ra	! line 19
	mv	t0, t1	! line 19
	subi	sp, sp, 24	! line 19
	sw	ra, 0(sp)	! line 19
	jal	ra, min_caml_create_float_array	! line 19
	lw	ra, 0(sp)	! line 19
	addi	sp, sp, 24	! line 19
	li	t1, 3	! line 22
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 22
	sw	t0, -20(sp)	! line 22
	mv	tmp, ra	! line 22
	mv	t0, t1	! line 22
	subi	sp, sp, 24	! line 22
	sw	ra, 0(sp)	! line 22
	jal	ra, min_caml_create_float_array	! line 22
	lw	ra, 0(sp)	! line 22
	addi	sp, sp, 24	! line 22
	li	t1, 1	! line 25
	la	tmp, l.15210
	flw	f0, 0(tmp)	! line 25
	sw	t0, -24(sp)	! line 25
	mv	tmp, ra	! line 25
	mv	t0, t1	! line 25
	subi	sp, sp, 32	! line 25
	sw	ra, 0(sp)	! line 25
	jal	ra, min_caml_create_float_array	! line 25
	lw	ra, 0(sp)	! line 25
	addi	sp, sp, 32	! line 25
	li	t1, 50	! line 28
	li	t2, 1	! line 28
	li	t3, -1	! line 28
	sw	t0, -28(sp)	! line 28
	sw	t1, -32(sp)	! line 28
	mv	tmp, ra	! line 28
	mv	t1, t3	! line 28
	mv	t0, t2	! line 28
	subi	sp, sp, 40	! line 28
	sw	ra, 0(sp)	! line 28
	jal	ra, min_caml_create_array	! line 28
	lw	ra, 0(sp)	! line 28
	addi	sp, sp, 40	! line 28
	mv	t1, t0	! line 28
	lw	t0, -32(sp)	! line 28
	mv	tmp, ra	! line 28
	subi	sp, sp, 40	! line 28
	sw	ra, 0(sp)	! line 28
	jal	ra, min_caml_create_array	! line 28
	lw	ra, 0(sp)	! line 28
	addi	sp, sp, 40	! line 28
	li	t1, 1	! line 31
	lw	t2, 0(t0)	! line 31
	sw	t0, -36(sp)	! line 31
	sw	t1, -40(sp)	! line 31
	mv	tmp, ra	! line 31
	mv	t0, t1	! line 31
	mv	t1, t2	! line 31
	subi	sp, sp, 48	! line 31
	sw	ra, 0(sp)	! line 31
	jal	ra, min_caml_create_array	! line 31
	lw	ra, 0(sp)	! line 31
	addi	sp, sp, 48	! line 31
	mv	t1, t0	! line 31
	lw	t0, -40(sp)	! line 31
	mv	tmp, ra	! line 31
	subi	sp, sp, 48	! line 31
	sw	ra, 0(sp)	! line 31
	jal	ra, min_caml_create_array	! line 31
	lw	ra, 0(sp)	! line 31
	addi	sp, sp, 48	! line 31
	li	t1, 1	! line 36
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 36
	sw	t0, -44(sp)	! line 36
	mv	tmp, ra	! line 36
	mv	t0, t1	! line 36
	subi	sp, sp, 48	! line 36
	sw	ra, 0(sp)	! line 36
	jal	ra, min_caml_create_float_array	! line 36
	lw	ra, 0(sp)	! line 36
	addi	sp, sp, 48	! line 36
	li	t1, 1	! line 39
	sw	t0, -48(sp)	! line 39
	mv	tmp, ra	! line 39
	mv	t0, t1	! line 39
	mv	t1, zero	! line 39
	subi	sp, sp, 56	! line 39
	sw	ra, 0(sp)	! line 39
	jal	ra, min_caml_create_array	! line 39
	lw	ra, 0(sp)	! line 39
	addi	sp, sp, 56	! line 39
	li	t1, 1	! line 42
	la	tmp, l.15124
	flw	f0, 0(tmp)	! line 42
	sw	t0, -52(sp)	! line 42
	mv	tmp, ra	! line 42
	mv	t0, t1	! line 42
	subi	sp, sp, 56	! line 42
	sw	ra, 0(sp)	! line 42
	jal	ra, min_caml_create_float_array	! line 42
	lw	ra, 0(sp)	! line 42
	addi	sp, sp, 56	! line 42
	li	t1, 3	! line 45
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 45
	sw	t0, -56(sp)	! line 45
	mv	tmp, ra	! line 45
	mv	t0, t1	! line 45
	subi	sp, sp, 64	! line 45
	sw	ra, 0(sp)	! line 45
	jal	ra, min_caml_create_float_array	! line 45
	lw	ra, 0(sp)	! line 45
	addi	sp, sp, 64	! line 45
	li	t1, 1	! line 48
	sw	t0, -60(sp)	! line 48
	mv	tmp, ra	! line 48
	mv	t0, t1	! line 48
	mv	t1, zero	! line 48
	subi	sp, sp, 64	! line 48
	sw	ra, 0(sp)	! line 48
	jal	ra, min_caml_create_array	! line 48
	lw	ra, 0(sp)	! line 48
	addi	sp, sp, 64	! line 48
	li	t1, 3	! line 51
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 51
	sw	t0, -64(sp)	! line 51
	mv	tmp, ra	! line 51
	mv	t0, t1	! line 51
	subi	sp, sp, 72	! line 51
	sw	ra, 0(sp)	! line 51
	jal	ra, min_caml_create_float_array	! line 51
	lw	ra, 0(sp)	! line 51
	addi	sp, sp, 72	! line 51
	li	t1, 3	! line 54
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 54
	sw	t0, -68(sp)	! line 54
	mv	tmp, ra	! line 54
	mv	t0, t1	! line 54
	subi	sp, sp, 72	! line 54
	sw	ra, 0(sp)	! line 54
	jal	ra, min_caml_create_float_array	! line 54
	lw	ra, 0(sp)	! line 54
	addi	sp, sp, 72	! line 54
	li	t1, 3	! line 58
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 58
	sw	t0, -72(sp)	! line 58
	mv	tmp, ra	! line 58
	mv	t0, t1	! line 58
	subi	sp, sp, 80	! line 58
	sw	ra, 0(sp)	! line 58
	jal	ra, min_caml_create_float_array	! line 58
	lw	ra, 0(sp)	! line 58
	addi	sp, sp, 80	! line 58
	li	t1, 3	! line 61
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 61
	sw	t0, -76(sp)	! line 61
	mv	tmp, ra	! line 61
	mv	t0, t1	! line 61
	subi	sp, sp, 80	! line 61
	sw	ra, 0(sp)	! line 61
	jal	ra, min_caml_create_float_array	! line 61
	lw	ra, 0(sp)	! line 61
	addi	sp, sp, 80	! line 61
	li	t1, 2	! line 65
	sw	t0, -80(sp)	! line 65
	mv	tmp, ra	! line 65
	mv	t0, t1	! line 65
	mv	t1, zero	! line 65
	subi	sp, sp, 88	! line 65
	sw	ra, 0(sp)	! line 65
	jal	ra, min_caml_create_array	! line 65
	lw	ra, 0(sp)	! line 65
	addi	sp, sp, 88	! line 65
	li	t1, 2	! line 68
	sw	t0, -84(sp)	! line 68
	mv	tmp, ra	! line 68
	mv	t0, t1	! line 68
	mv	t1, zero	! line 68
	subi	sp, sp, 88	! line 68
	sw	ra, 0(sp)	! line 68
	jal	ra, min_caml_create_array	! line 68
	lw	ra, 0(sp)	! line 68
	addi	sp, sp, 88	! line 68
	li	t1, 1	! line 71
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 71
	sw	t0, -88(sp)	! line 71
	mv	tmp, ra	! line 71
	mv	t0, t1	! line 71
	subi	sp, sp, 96	! line 71
	sw	ra, 0(sp)	! line 71
	jal	ra, min_caml_create_float_array	! line 71
	lw	ra, 0(sp)	! line 71
	addi	sp, sp, 96	! line 71
	li	t1, 3	! line 75
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 75
	sw	t0, -92(sp)	! line 75
	mv	tmp, ra	! line 75
	mv	t0, t1	! line 75
	subi	sp, sp, 96	! line 75
	sw	ra, 0(sp)	! line 75
	jal	ra, min_caml_create_float_array	! line 75
	lw	ra, 0(sp)	! line 75
	addi	sp, sp, 96	! line 75
	li	t1, 3	! line 78
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 78
	sw	t0, -96(sp)	! line 78
	mv	tmp, ra	! line 78
	mv	t0, t1	! line 78
	subi	sp, sp, 104	! line 78
	sw	ra, 0(sp)	! line 78
	jal	ra, min_caml_create_float_array	! line 78
	lw	ra, 0(sp)	! line 78
	addi	sp, sp, 104	! line 78
	li	t1, 3	! line 82
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 82
	sw	t0, -100(sp)	! line 82
	mv	tmp, ra	! line 82
	mv	t0, t1	! line 82
	subi	sp, sp, 104	! line 82
	sw	ra, 0(sp)	! line 82
	jal	ra, min_caml_create_float_array	! line 82
	lw	ra, 0(sp)	! line 82
	addi	sp, sp, 104	! line 82
	li	t1, 3	! line 84
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 84
	sw	t0, -104(sp)	! line 84
	mv	tmp, ra	! line 84
	mv	t0, t1	! line 84
	subi	sp, sp, 112	! line 84
	sw	ra, 0(sp)	! line 84
	jal	ra, min_caml_create_float_array	! line 84
	lw	ra, 0(sp)	! line 84
	addi	sp, sp, 112	! line 84
	li	t1, 3	! line 86
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 86
	sw	t0, -108(sp)	! line 86
	mv	tmp, ra	! line 86
	mv	t0, t1	! line 86
	subi	sp, sp, 112	! line 86
	sw	ra, 0(sp)	! line 86
	jal	ra, min_caml_create_float_array	! line 86
	lw	ra, 0(sp)	! line 86
	addi	sp, sp, 112	! line 86
	li	t1, 3	! line 90
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 90
	sw	t0, -112(sp)	! line 90
	mv	tmp, ra	! line 90
	mv	t0, t1	! line 90
	subi	sp, sp, 120	! line 90
	sw	ra, 0(sp)	! line 90
	jal	ra, min_caml_create_float_array	! line 90
	lw	ra, 0(sp)	! line 90
	addi	sp, sp, 120	! line 90
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 95
	sw	t0, -116(sp)	! line 95
	mv	tmp, ra	! line 95
	mv	t0, zero	! line 95
	subi	sp, sp, 120	! line 95
	sw	ra, 0(sp)	! line 95
	jal	ra, min_caml_create_float_array	! line 95
	lw	ra, 0(sp)	! line 95
	addi	sp, sp, 120	! line 95
	mv	t1, t0	! line 95
	sw	t1, -120(sp)	! line 96
	mv	tmp, ra	! line 96
	mv	t0, zero	! line 96
	subi	sp, sp, 128	! line 96
	sw	ra, 0(sp)	! line 96
	jal	ra, min_caml_create_array	! line 96
	lw	ra, 0(sp)	! line 96
	addi	sp, sp, 128	! line 96
	mv	t1, hp	! line 97
	addi	hp, hp, 8	! line 97
	sw	t0, 4(t1)	! line 97
	lw	t0, -120(sp)	! line 97
	sw	t0, 0(t1)	! line 97
	mv	tmp, ra	! line 97
	mv	t0, zero	! line 97
	subi	sp, sp, 128	! line 97
	sw	ra, 0(sp)	! line 97
	jal	ra, min_caml_create_array	! line 97
	lw	ra, 0(sp)	! line 97
	addi	sp, sp, 128	! line 97
	mv	t1, t0	! line 97
	li	t0, 5	! line 98
	mv	tmp, ra	! line 95-98
	subi	sp, sp, 128	! line 95-98
	sw	ra, 0(sp)	! line 95-98
	jal	ra, min_caml_create_array	! line 95-98
	lw	ra, 0(sp)	! line 95-98
	addi	sp, sp, 128	! line 95-98
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 103
	sw	t0, -124(sp)	! line 103
	mv	tmp, ra	! line 103
	mv	t0, zero	! line 103
	subi	sp, sp, 128	! line 103
	sw	ra, 0(sp)	! line 103
	jal	ra, min_caml_create_float_array	! line 103
	lw	ra, 0(sp)	! line 103
	addi	sp, sp, 128	! line 103
	li	t1, 3	! line 104
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 104
	sw	t0, -128(sp)	! line 104
	mv	tmp, ra	! line 104
	mv	t0, t1	! line 104
	subi	sp, sp, 136	! line 104
	sw	ra, 0(sp)	! line 104
	jal	ra, min_caml_create_float_array	! line 104
	lw	ra, 0(sp)	! line 104
	addi	sp, sp, 136	! line 104
	li	t1, 60	! line 105
	lw	t2, -128(sp)	! line 105
	sw	t0, -132(sp)	! line 105
	mv	tmp, ra	! line 105
	mv	t0, t1	! line 105
	mv	t1, t2	! line 105
	subi	sp, sp, 136	! line 105
	sw	ra, 0(sp)	! line 105
	jal	ra, min_caml_create_array	! line 105
	lw	ra, 0(sp)	! line 105
	addi	sp, sp, 136	! line 105
	mv	t1, hp	! line 103-106
	addi	hp, hp, 8	! line 103-106
	sw	t0, 4(t1)	! line 103-106
	lw	t2, -132(sp)	! line 103-106
	sw	t2, 0(t1)	! line 103-106
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 111
	sw	t1, -136(sp)	! line 111
	sw	t0, -140(sp)	! line 111
	mv	tmp, ra	! line 111
	mv	t0, zero	! line 111
	subi	sp, sp, 144	! line 111
	sw	ra, 0(sp)	! line 111
	jal	ra, min_caml_create_float_array	! line 111
	lw	ra, 0(sp)	! line 111
	addi	sp, sp, 144	! line 111
	mv	t1, t0	! line 111
	sw	t1, -144(sp)	! line 112
	mv	tmp, ra	! line 112
	mv	t0, zero	! line 112
	subi	sp, sp, 152	! line 112
	sw	ra, 0(sp)	! line 112
	jal	ra, min_caml_create_array	! line 112
	lw	ra, 0(sp)	! line 112
	addi	sp, sp, 152	! line 112
	mv	t1, hp	! line 113
	addi	hp, hp, 8	! line 113
	sw	t0, 4(t1)	! line 113
	lw	t0, -144(sp)	! line 113
	sw	t0, 0(t1)	! line 113
	mv	t0, t1	! line 113
	li	t1, 180	! line 114
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 114
	mv	t2, hp	! line 114
	addi	hp, hp, 16	! line 114
	fsw	f0, 8(t2)	! line 114
	sw	t0, 4(t2)	! line 114
	sw	zero, 0(t2)	! line 114
	mv	t0, t2	! line 114
	mv	tmp, ra	! line 111-114
	mv	t5, t1	! line 111-114
	mv	t1, t0	! line 111-114
	mv	t0, t5	! line 111-114
	subi	sp, sp, 152	! line 111-114
	sw	ra, 0(sp)	! line 111-114
	jal	ra, min_caml_create_array	! line 111-114
	lw	ra, 0(sp)	! line 111-114
	addi	sp, sp, 152	! line 111-114
	li	t1, 1	! line 118
	sw	t0, -148(sp)	! line 118
	mv	tmp, ra	! line 118
	mv	t0, t1	! line 118
	mv	t1, zero	! line 118
	subi	sp, sp, 152	! line 118
	sw	ra, 0(sp)	! line 118
	jal	ra, min_caml_create_array	! line 118
	lw	ra, 0(sp)	! line 118
	addi	sp, sp, 152	! line 118
	mv	t1, hp	! line 19-2189
	addi	hp, hp, 32	! line 19-2189
	la	t2, read_screen_settings.2657
	sw	t2, 0(t1)	! line 19-2189
	lw	t2, -20(sp)	! line 19-2189
	sw	t2, 28(t1)	! line 19-2189
	lw	t3, -112(sp)	! line 19-2189
	sw	t3, 24(t1)	! line 19-2189
	lw	t4, -108(sp)	! line 19-2189
	sw	t4, 20(t1)	! line 19-2189
	lw	t5, -104(sp)	! line 19-2189
	sw	t5, 16(t1)	! line 19-2189
	lw	t6, -16(sp)	! line 19-2189
	sw	t6, 12(t1)	! line 19-2189
	flw	f0, -4(sp)	! line 19-2189
	fsw	f0, 8(t1)	! line 19-2189
	mv	t6, hp	! line 473-2189
	addi	hp, hp, 24	! line 473-2189
	la	s0, read_light.2659
	sw	s0, 0(t6)	! line 473-2189
	fsw	f0, 16(t6)	! line 473-2189
	lw	s0, -24(sp)	! line 473-2189
	sw	s0, 8(t6)	! line 473-2189
	lw	s1, -28(sp)	! line 473-2189
	sw	s1, 4(t6)	! line 473-2189
	mv	s2, hp	! line 495-2189
	addi	hp, hp, 16	! line 495-2189
	sw	t6, -152(sp)	! line 495-2189
	la	t6, rotate_quadratic_matrix.2661
	sw	t6, 0(s2)	! line 495-2189
	fsw	f0, 8(s2)	! line 495-2189
	mv	t6, hp	! line 536-2189
	addi	hp, hp, 16	! line 536-2189
	sw	t1, -156(sp)	! line 536-2189
	la	t1, read_nth_object.2664
	sw	t1, 0(t6)	! line 536-2189
	sw	s2, 8(t6)	! line 536-2189
	lw	t1, -12(sp)	! line 536-2189
	sw	t1, 4(t6)	! line 536-2189
	mv	s2, hp	! line 619-2189
	addi	hp, hp, 16	! line 619-2189
	la	t4, read_object.2666
	sw	t4, 0(s2)	! line 619-2189
	sw	t6, 8(s2)	! line 619-2189
	lw	t4, -8(sp)	! line 619-2189
	sw	t4, 4(s2)	! line 619-2189
	sw	t6, -160(sp)	! line 628-2189
	mv	t6, hp	! line 628-2189
	addi	hp, hp, 8	! line 628-2189
	sw	s2, -164(sp)	! line 628-2189
	la	s2, read_and_network.2674
	sw	s2, 0(t6)	! line 628-2189
	lw	s2, -36(sp)	! line 628-2189
	sw	s2, 4(t6)	! line 628-2189
	sw	t6, -168(sp)	! line 661-2189
	mv	t6, hp	! line 661-2189
	addi	hp, hp, 8	! line 661-2189
	la	t3, solver_rect_surface.2678
	sw	t3, 0(t6)	! line 661-2189
	lw	t3, -48(sp)	! line 661-2189
	sw	t3, 4(t6)	! line 661-2189
	mv	t5, hp	! line 692-2189
	addi	hp, hp, 8	! line 692-2189
	la	t2, solver_surface.2693
	sw	t2, 0(t5)	! line 692-2189
	sw	t3, 4(t5)	! line 692-2189
	mv	t2, hp	! line 715-2189
	addi	hp, hp, 8	! line 715-2189
	la	s1, solver_second.2712
	sw	s1, 0(t2)	! line 715-2189
	sw	t3, 4(t2)	! line 715-2189
	mv	s1, hp	! line 777-2189
	addi	hp, hp, 24	! line 777-2189
	la	t4, solver.2718
	sw	t4, 0(s1)	! line 777-2189
	sw	t2, 16(s1)	! line 777-2189
	sw	t6, 12(s1)	! line 777-2189
	sw	t3, 8(s1)	! line 777-2189
	sw	t1, 4(s1)	! line 777-2189
	mv	t4, hp	! line 794-2189
	addi	hp, hp, 8	! line 794-2189
	sw	t0, -172(sp)	! line 794-2189
	la	t0, solver_rect_fast.2722
	sw	t0, 0(t4)	! line 794-2189
	sw	t3, 4(t4)	! line 794-2189
	mv	t0, hp	! line 827-2189
	addi	hp, hp, 8	! line 827-2189
	sw	s1, -176(sp)	! line 827-2189
	la	s1, solver_second_fast.2735
	sw	s1, 0(t0)	! line 827-2189
	sw	t3, 4(t0)	! line 827-2189
	mv	s1, hp	! line 856-2189
	addi	hp, hp, 8	! line 856-2189
	sw	t6, -180(sp)	! line 856-2189
	la	t6, solver_second_fast2.2752
	sw	t6, 0(s1)	! line 856-2189
	sw	t3, 4(s1)	! line 856-2189
	mv	t6, hp	! line 903-2189
	addi	hp, hp, 8	! line 903-2189
	sw	s1, -184(sp)	! line 903-2189
	la	s1, iter_setup_dirvec_constants.2771
	sw	s1, 0(t6)	! line 903-2189
	sw	t1, 4(t6)	! line 903-2189
	mv	s1, hp	! line 1014-2189
	addi	hp, hp, 8	! line 1014-2189
	sw	t6, -188(sp)	! line 1014-2189
	la	t6, setup_startp_constants.2776
	sw	t6, 0(s1)	! line 1014-2189
	sw	t1, 4(s1)	! line 1014-2189
	mv	t6, hp	! line 1039-2189
	addi	hp, hp, 8	! line 1039-2189
	sw	s1, -192(sp)	! line 1039-2189
	la	s1, check_all_inside.2801
	sw	s1, 0(t6)	! line 1039-2189
	sw	t1, 4(t6)	! line 1039-2189
	mv	s1, hp	! line 1105-2189
	addi	hp, hp, 40	! line 1105-2189
	sw	t2, -196(sp)	! line 1105-2189
	la	t2, shadow_check_and_group.2807
	sw	t2, 0(s1)	! line 1105-2189
	lw	t2, -132(sp)	! line 1105-2189
	sw	t2, 36(s1)	! line 1105-2189
	sw	t0, 32(s1)	! line 1105-2189
	sw	t4, 28(s1)	! line 1105-2189
	sw	t3, 24(s1)	! line 1105-2189
	sw	t1, 20(s1)	! line 1105-2189
	sw	s0, 16(s1)	! line 1105-2189
	lw	s0, -60(sp)	! line 1105-2189
	sw	s0, 12(s1)	! line 1105-2189
	sw	t5, -200(sp)	! line 1105-2189
	lw	t5, -140(sp)	! line 1105-2189
	sw	t5, 8(s1)	! line 1105-2189
	sw	t6, 4(s1)	! line 1105-2189
	sw	t6, -204(sp)	! line 1135-2189
	mv	t6, hp	! line 1135-2189
	addi	hp, hp, 16	! line 1135-2189
	la	t5, shadow_check_one_or_group.2810
	sw	t5, 0(t6)	! line 1135-2189
	sw	s1, 8(t6)	! line 1135-2189
	sw	s2, 4(t6)	! line 1135-2189
	mv	t5, hp	! line 1150-2189
	addi	hp, hp, 48	! line 1150-2189
	la	s2, shadow_check_one_or_matrix.2813
	sw	s2, 0(t5)	! line 1150-2189
	sw	t2, 40(t5)	! line 1150-2189
	sw	t0, 36(t5)	! line 1150-2189
	sw	t4, 32(t5)	! line 1150-2189
	sw	t3, 28(t5)	! line 1150-2189
	sw	t6, 24(t5)	! line 1150-2189
	sw	s1, 20(t5)	! line 1150-2189
	sw	t1, 16(t5)	! line 1150-2189
	sw	s0, 12(t5)	! line 1150-2189
	lw	t0, -140(sp)	! line 1150-2189
	sw	t0, 8(t5)	! line 1150-2189
	lw	t0, -36(sp)	! line 1150-2189
	sw	t0, 4(t5)	! line 1150-2189
	mv	t6, hp	! line 1184-2189
	addi	hp, hp, 48	! line 1184-2189
	la	s1, solve_each_element.2816
	sw	s1, 0(t6)	! line 1184-2189
	lw	s1, -56(sp)	! line 1184-2189
	sw	s1, 44(t6)	! line 1184-2189
	lw	s2, -96(sp)	! line 1184-2189
	sw	s2, 40(t6)	! line 1184-2189
	lw	t2, -200(sp)	! line 1184-2189
	sw	t2, 36(t6)	! line 1184-2189
	sw	t5, -208(sp)	! line 1184-2189
	lw	t5, -196(sp)	! line 1184-2189
	sw	t5, 32(t6)	! line 1184-2189
	sw	t4, -212(sp)	! line 1184-2189
	lw	t4, -180(sp)	! line 1184-2189
	sw	t4, 28(t6)	! line 1184-2189
	sw	t3, 24(t6)	! line 1184-2189
	sw	t1, 20(t6)	! line 1184-2189
	lw	t1, -52(sp)	! line 1184-2189
	sw	t1, 16(t6)	! line 1184-2189
	sw	s0, 12(t6)	! line 1184-2189
	lw	s0, -64(sp)	! line 1184-2189
	sw	s0, 8(t6)	! line 1184-2189
	lw	s0, -204(sp)	! line 1184-2189
	sw	s0, 4(t6)	! line 1184-2189
	mv	s0, hp	! line 1225-2189
	addi	hp, hp, 16	! line 1225-2189
	la	t1, solve_one_or_network.2820
	sw	t1, 0(s0)	! line 1225-2189
	sw	t6, 8(s0)	! line 1225-2189
	sw	t0, 4(s0)	! line 1225-2189
	mv	t1, hp	! line 1235-2189
	addi	hp, hp, 48	! line 1235-2189
	la	t0, trace_or_matrix.2824
	sw	t0, 0(t1)	! line 1235-2189
	sw	s1, 44(t1)	! line 1235-2189
	sw	s2, 40(t1)	! line 1235-2189
	sw	t2, 36(t1)	! line 1235-2189
	sw	t5, 32(t1)	! line 1235-2189
	sw	t4, 28(t1)	! line 1235-2189
	sw	t3, 24(t1)	! line 1235-2189
	lw	t0, -176(sp)	! line 1235-2189
	sw	t0, 20(t1)	! line 1235-2189
	sw	s0, 16(t1)	! line 1235-2189
	sw	t6, 12(t1)	! line 1235-2189
	lw	t0, -12(sp)	! line 1235-2189
	sw	t0, 8(t1)	! line 1235-2189
	lw	t2, -36(sp)	! line 1235-2189
	sw	t2, 4(t1)	! line 1235-2189
	mv	t4, hp	! line 1262-2189
	addi	hp, hp, 48	! line 1262-2189
	la	t5, solve_each_element_fast.2830
	sw	t5, 0(t4)	! line 1262-2189
	sw	s1, 40(t4)	! line 1262-2189
	lw	t5, -100(sp)	! line 1262-2189
	sw	t5, 36(t4)	! line 1262-2189
	lw	t6, -184(sp)	! line 1262-2189
	sw	t6, 32(t4)	! line 1262-2189
	lw	s0, -212(sp)	! line 1262-2189
	sw	s0, 28(t4)	! line 1262-2189
	sw	t3, 24(t4)	! line 1262-2189
	sw	t0, 20(t4)	! line 1262-2189
	lw	s2, -52(sp)	! line 1262-2189
	sw	s2, 16(t4)	! line 1262-2189
	lw	t5, -60(sp)	! line 1262-2189
	sw	t5, 12(t4)	! line 1262-2189
	sw	t1, -216(sp)	! line 1262-2189
	lw	t1, -64(sp)	! line 1262-2189
	sw	t1, 8(t4)	! line 1262-2189
	lw	t1, -204(sp)	! line 1262-2189
	sw	t1, 4(t4)	! line 1262-2189
	mv	t1, hp	! line 1316-2189
	addi	hp, hp, 16	! line 1316-2189
	la	s2, solve_one_or_network_fast.2834
	sw	s2, 0(t1)	! line 1316-2189
	sw	t4, 8(t1)	! line 1316-2189
	sw	t2, 4(t1)	! line 1316-2189
	mv	s2, hp	! line 1326-2189
	addi	hp, hp, 40	! line 1326-2189
	la	t5, trace_or_matrix_fast.2838
	sw	t5, 0(s2)	! line 1326-2189
	sw	s1, 32(s2)	! line 1326-2189
	sw	t6, 28(s2)	! line 1326-2189
	sw	s0, 24(s2)	! line 1326-2189
	sw	t3, 20(s2)	! line 1326-2189
	sw	t1, 16(s2)	! line 1326-2189
	sw	t4, 12(s2)	! line 1326-2189
	sw	t0, 8(s2)	! line 1326-2189
	sw	t2, 4(s2)	! line 1326-2189
	mv	t5, hp	! line 1350-2189
	addi	hp, hp, 48	! line 1350-2189
	la	t2, judge_intersection_fast.2842
	sw	t2, 0(t5)	! line 1350-2189
	sw	s2, 40(t5)	! line 1350-2189
	sw	s1, 36(t5)	! line 1350-2189
	sw	t6, 32(t5)	! line 1350-2189
	sw	s0, 28(t5)	! line 1350-2189
	sw	t3, 24(t5)	! line 1350-2189
	sw	t1, 20(t5)	! line 1350-2189
	sw	t4, 16(t5)	! line 1350-2189
	lw	t1, -44(sp)	! line 1350-2189
	sw	t1, 12(t5)	! line 1350-2189
	sw	t0, 8(t5)	! line 1350-2189
	lw	t2, -36(sp)	! line 1350-2189
	sw	t2, 4(t5)	! line 1350-2189
	mv	t2, hp	! line 1369-2189
	addi	hp, hp, 16	! line 1369-2189
	la	t3, get_nvector_second.2848
	sw	t3, 0(t2)	! line 1369-2189
	lw	t3, -68(sp)	! line 1369-2189
	sw	t3, 8(t2)	! line 1369-2189
	lw	t4, -60(sp)	! line 1369-2189
	sw	t4, 4(t2)	! line 1369-2189
	mv	t6, hp	! line 1407-2189
	addi	hp, hp, 16	! line 1407-2189
	la	s0, get_nvector.2850
	sw	s0, 0(t6)	! line 1407-2189
	sw	t3, 12(t6)	! line 1407-2189
	lw	s0, -52(sp)	! line 1407-2189
	sw	s0, 8(t6)	! line 1407-2189
	sw	t2, 4(t6)	! line 1407-2189
	sw	t6, -220(sp)	! line 1421-2189
	mv	t6, hp	! line 1421-2189
	addi	hp, hp, 16	! line 1421-2189
	sw	t5, -224(sp)	! line 1421-2189
	la	t5, utexture.2853
	sw	t5, 0(t6)	! line 1421-2189
	lw	t5, -72(sp)	! line 1421-2189
	sw	t5, 12(t6)	! line 1421-2189
	fsw	f0, 8(t6)	! line 1421-2189
	sw	t2, -228(sp)	! line 1497-2189
	mv	t2, hp	! line 1497-2189
	addi	hp, hp, 48	! line 1497-2189
	la	t4, trace_reflections.2860
	sw	t4, 0(t2)	! line 1497-2189
	sw	s2, 40(t2)	! line 1497-2189
	sw	s1, 36(t2)	! line 1497-2189
	sw	t5, 32(t2)	! line 1497-2189
	lw	t4, -208(sp)	! line 1497-2189
	sw	t4, 28(t2)	! line 1497-2189
	sw	s2, -232(sp)	! line 1497-2189
	lw	s2, -80(sp)	! line 1497-2189
	sw	s2, 24(t2)	! line 1497-2189
	lw	t0, -148(sp)	! line 1497-2189
	sw	t0, 20(t2)	! line 1497-2189
	sw	t1, 16(t2)	! line 1497-2189
	sw	t3, 12(t2)	! line 1497-2189
	sw	s0, 8(t2)	! line 1497-2189
	lw	t0, -64(sp)	! line 1497-2189
	sw	t0, 4(t2)	! line 1497-2189
	mv	t0, hp	! line 1541-2189
	addi	hp, hp, 88	! line 1541-2189
	la	s0, trace_ray.2865
	sw	s0, 0(t0)	! line 1541-2189
	sw	t6, 84(t0)	! line 1541-2189
	sw	t2, 80(t0)	! line 1541-2189
	lw	t2, -216(sp)	! line 1541-2189
	sw	t2, 76(t0)	! line 1541-2189
	sw	s1, 72(t0)	! line 1541-2189
	sw	t5, 68(t0)	! line 1541-2189
	lw	t2, -100(sp)	! line 1541-2189
	sw	t2, 64(t0)	! line 1541-2189
	lw	s0, -96(sp)	! line 1541-2189
	sw	s0, 60(t0)	! line 1541-2189
	sw	t4, 56(t0)	! line 1541-2189
	lw	s0, -192(sp)	! line 1541-2189
	sw	s0, 52(t0)	! line 1541-2189
	sw	s2, 48(t0)	! line 1541-2189
	sw	t1, 44(t0)	! line 1541-2189
	lw	s2, -12(sp)	! line 1541-2189
	sw	s2, 40(t0)	! line 1541-2189
	sw	t3, 36(t0)	! line 1541-2189
	lw	s0, -172(sp)	! line 1541-2189
	sw	s0, 32(t0)	! line 1541-2189
	lw	s0, -8(sp)	! line 1541-2189
	sw	s0, 28(t0)	! line 1541-2189
	lw	s0, -24(sp)	! line 1541-2189
	sw	s0, 24(t0)	! line 1541-2189
	lw	t2, -52(sp)	! line 1541-2189
	sw	t2, 20(t0)	! line 1541-2189
	lw	t2, -60(sp)	! line 1541-2189
	sw	t2, 16(t0)	! line 1541-2189
	lw	t2, -64(sp)	! line 1541-2189
	sw	t2, 12(t0)	! line 1541-2189
	lw	t2, -228(sp)	! line 1541-2189
	sw	t2, 8(t0)	! line 1541-2189
	lw	t2, -28(sp)	! line 1541-2189
	sw	t2, 4(t0)	! line 1541-2189
	mv	t2, hp	! line 1631-2189
	addi	hp, hp, 64	! line 1631-2189
	sw	t0, -236(sp)	! line 1631-2189
	la	t0, trace_diffuse_ray.2871
	sw	t0, 0(t2)	! line 1631-2189
	sw	t6, 56(t2)	! line 1631-2189
	lw	t0, -232(sp)	! line 1631-2189
	sw	t0, 52(t2)	! line 1631-2189
	sw	s1, 48(t2)	! line 1631-2189
	sw	t5, 44(t2)	! line 1631-2189
	sw	t4, 40(t2)	! line 1631-2189
	sw	t1, 36(t2)	! line 1631-2189
	sw	s2, 32(t2)	! line 1631-2189
	sw	t3, 28(t2)	! line 1631-2189
	sw	s0, 24(t2)	! line 1631-2189
	lw	t0, -52(sp)	! line 1631-2189
	sw	t0, 20(t2)	! line 1631-2189
	lw	t0, -60(sp)	! line 1631-2189
	sw	t0, 16(t2)	! line 1631-2189
	lw	s1, -64(sp)	! line 1631-2189
	sw	s1, 12(t2)	! line 1631-2189
	lw	s1, -228(sp)	! line 1631-2189
	sw	s1, 8(t2)	! line 1631-2189
	lw	s1, -76(sp)	! line 1631-2189
	sw	s1, 4(t2)	! line 1631-2189
	mv	s1, hp	! line 1649-2189
	addi	hp, hp, 56	! line 1649-2189
	la	t0, iter_trace_diffuse_rays.2874
	sw	t0, 0(s1)	! line 1649-2189
	sw	t6, 52(s1)	! line 1649-2189
	sw	t2, 48(s1)	! line 1649-2189
	sw	t5, 44(s1)	! line 1649-2189
	sw	t4, 40(s1)	! line 1649-2189
	sw	t1, 36(s1)	! line 1649-2189
	sw	s2, 32(s1)	! line 1649-2189
	sw	t3, 28(s1)	! line 1649-2189
	sw	s0, 24(s1)	! line 1649-2189
	lw	t0, -224(sp)	! line 1649-2189
	sw	t0, 20(s1)	! line 1649-2189
	lw	t0, -60(sp)	! line 1649-2189
	sw	t0, 16(s1)	! line 1649-2189
	lw	t0, -64(sp)	! line 1649-2189
	sw	t0, 12(s1)	! line 1649-2189
	lw	t0, -220(sp)	! line 1649-2189
	sw	t0, 8(s1)	! line 1649-2189
	lw	t0, -76(sp)	! line 1649-2189
	sw	t0, 4(s1)	! line 1649-2189
	mv	t3, hp	! line 1664-2189
	addi	hp, hp, 24	! line 1664-2189
	la	t4, trace_diffuse_ray_80percent.2883
	sw	t4, 0(t3)	! line 1664-2189
	lw	t4, -100(sp)	! line 1664-2189
	sw	t4, 20(t3)	! line 1664-2189
	lw	t5, -192(sp)	! line 1664-2189
	sw	t5, 16(t3)	! line 1664-2189
	lw	t6, -8(sp)	! line 1664-2189
	sw	t6, 12(t3)	! line 1664-2189
	sw	s1, 8(t3)	! line 1664-2189
	lw	t1, -124(sp)	! line 1664-2189
	sw	t1, 4(t3)	! line 1664-2189
	mv	s0, hp	! line 1697-2189
	addi	hp, hp, 40	! line 1697-2189
	la	s2, calc_diffuse_using_1point.2887
	sw	s2, 0(s0)	! line 1697-2189
	sw	t2, 32(s0)	! line 1697-2189
	sw	t4, 28(s0)	! line 1697-2189
	sw	t5, 24(s0)	! line 1697-2189
	lw	s2, -80(sp)	! line 1697-2189
	sw	s2, 20(s0)	! line 1697-2189
	sw	t6, 16(s0)	! line 1697-2189
	sw	s1, 12(s0)	! line 1697-2189
	sw	t1, 8(s0)	! line 1697-2189
	sw	t0, 4(s0)	! line 1697-2189
	mv	t1, hp	! line 1715-2189
	addi	hp, hp, 16	! line 1715-2189
	sw	s1, -240(sp)	! line 1715-2189
	la	s1, calc_diffuse_using_5points.2890
	sw	s1, 0(t1)	! line 1715-2189
	sw	s2, 8(t1)	! line 1715-2189
	sw	t0, 4(t1)	! line 1715-2189
	mv	s1, hp	! line 1735-2189
	addi	hp, hp, 24	! line 1735-2189
	la	t6, do_without_neighbors.2896
	sw	t6, 0(s1)	! line 1735-2189
	sw	t3, 16(s1)	! line 1735-2189
	sw	s2, 12(s1)	! line 1735-2189
	sw	t0, 8(s1)	! line 1735-2189
	sw	s0, 4(s1)	! line 1735-2189
	mv	t3, hp	! line 1750-2189
	addi	hp, hp, 16	! line 1750-2189
	la	t6, try_exploit_neighbors.2912
	sw	t6, 0(t3)	! line 1750-2189
	sw	s1, 12(t3)	! line 1750-2189
	sw	t1, 8(t3)	! line 1750-2189
	sw	s0, 4(t3)	! line 1750-2189
	mv	t6, hp	! line 1809-2189
	addi	hp, hp, 8	! line 1809-2189
	sw	s0, -244(sp)	! line 1809-2189
	la	s0, write_rgb.2925
	sw	s0, 0(t6)	! line 1809-2189
	sw	s2, 4(t6)	! line 1809-2189
	mv	s0, hp	! line 1855-2189
	addi	hp, hp, 32	! line 1855-2189
	sw	t1, -248(sp)	! line 1855-2189
	la	t1, pretrace_diffuse_rays.2927
	sw	t1, 0(s0)	! line 1855-2189
	sw	t2, 28(s0)	! line 1855-2189
	sw	t4, 24(s0)	! line 1855-2189
	sw	t5, 20(s0)	! line 1855-2189
	lw	t1, -8(sp)	! line 1855-2189
	sw	t1, 16(s0)	! line 1855-2189
	sw	s1, -252(sp)	! line 1855-2189
	lw	s1, -240(sp)	! line 1855-2189
	sw	s1, 12(s0)	! line 1855-2189
	sw	t3, -256(sp)	! line 1855-2189
	lw	t3, -124(sp)	! line 1855-2189
	sw	t3, 8(s0)	! line 1855-2189
	sw	t0, 4(s0)	! line 1855-2189
	sw	t6, -260(sp)	! line 1884-2189
	mv	t6, hp	! line 1884-2189
	addi	hp, hp, 72	! line 1884-2189
	la	t0, pretrace_pixels.2930
	sw	t0, 0(t6)	! line 1884-2189
	lw	t0, -20(sp)	! line 1884-2189
	sw	t0, 64(t6)	! line 1884-2189
	lw	t0, -236(sp)	! line 1884-2189
	sw	t0, 60(t6)	! line 1884-2189
	sw	t2, 56(t6)	! line 1884-2189
	sw	t4, 52(t6)	! line 1884-2189
	lw	t0, -96(sp)	! line 1884-2189
	sw	t0, 48(t6)	! line 1884-2189
	sw	t5, 44(t6)	! line 1884-2189
	lw	t0, -104(sp)	! line 1884-2189
	sw	t0, 40(t6)	! line 1884-2189
	lw	t0, -92(sp)	! line 1884-2189
	sw	t0, 36(t6)	! line 1884-2189
	sw	s2, 32(t6)	! line 1884-2189
	lw	t2, -116(sp)	! line 1884-2189
	sw	t2, 28(t6)	! line 1884-2189
	sw	s0, 24(t6)	! line 1884-2189
	sw	t1, 20(t6)	! line 1884-2189
	sw	s1, 16(t6)	! line 1884-2189
	lw	t2, -88(sp)	! line 1884-2189
	sw	t2, 12(t6)	! line 1884-2189
	sw	t3, 8(t6)	! line 1884-2189
	lw	t4, -76(sp)	! line 1884-2189
	sw	t4, 4(t6)	! line 1884-2189
	mv	t4, hp	! line 1909-2189
	addi	hp, hp, 32	! line 1909-2189
	la	t5, scan_pixel.2941
	sw	t5, 0(t4)	! line 1909-2189
	lw	t5, -260(sp)	! line 1909-2189
	sw	t5, 28(t4)	! line 1909-2189
	lw	s0, -256(sp)	! line 1909-2189
	sw	s0, 24(t4)	! line 1909-2189
	sw	s2, 20(t4)	! line 1909-2189
	lw	s1, -84(sp)	! line 1909-2189
	sw	s1, 16(t4)	! line 1909-2189
	lw	t1, -252(sp)	! line 1909-2189
	sw	t1, 12(t4)	! line 1909-2189
	lw	t3, -248(sp)	! line 1909-2189
	sw	t3, 8(t4)	! line 1909-2189
	lw	t3, -244(sp)	! line 1909-2189
	sw	t3, 4(t4)	! line 1909-2189
	mv	t3, hp	! line 1943-2189
	addi	hp, hp, 48	! line 1943-2189
	la	t1, scan_line.2948
	sw	t1, 0(t3)	! line 1943-2189
	sw	t5, 44(t3)	! line 1943-2189
	sw	s0, 40(t3)	! line 1943-2189
	lw	t1, -112(sp)	! line 1943-2189
	sw	t1, 36(t3)	! line 1943-2189
	lw	t5, -108(sp)	! line 1943-2189
	sw	t5, 32(t3)	! line 1943-2189
	sw	t4, 28(t3)	! line 1943-2189
	sw	t0, 24(t3)	! line 1943-2189
	sw	s2, 20(t3)	! line 1943-2189
	sw	t6, 16(t3)	! line 1943-2189
	sw	s1, 12(t3)	! line 1943-2189
	sw	t2, 8(t3)	! line 1943-2189
	lw	s0, -252(sp)	! line 1943-2189
	sw	s0, 4(t3)	! line 1943-2189
	mv	s0, hp	! line 1959-2189
	addi	hp, hp, 16	! line 1959-2189
	la	s2, calc_dirvec.2969
	sw	s2, 0(s0)	! line 1959-2189
	fsw	f0, 8(s0)	! line 1959-2189
	lw	s2, -124(sp)	! line 1959-2189
	sw	s2, 4(s0)	! line 1959-2189
	mv	t2, hp	! line 2037-2189
	addi	hp, hp, 8	! line 2037-2189
	la	s1, calc_dirvecs.2977
	sw	s1, 0(t2)	! line 2037-2189
	sw	s0, 4(t2)	! line 2037-2189
	mv	s0, hp	! line 2051-2189
	addi	hp, hp, 8	! line 2051-2189
	la	s1, calc_dirvec_rows.2982
	sw	s1, 0(s0)	! line 2051-2189
	sw	t2, 4(s0)	! line 2051-2189
	mv	t2, hp	! line 2062-2189
	addi	hp, hp, 8	! line 2062-2189
	la	s1, create_dirvec_elements.2988
	sw	s1, 0(t2)	! line 2062-2189
	lw	s1, -8(sp)	! line 2062-2189
	sw	s1, 4(t2)	! line 2062-2189
	sw	s0, -264(sp)	! line 2075-2189
	mv	s0, hp	! line 2075-2189
	addi	hp, hp, 16	! line 2075-2189
	sw	t6, -268(sp)	! line 2075-2189
	la	t6, create_dirvecs.2991
	sw	t6, 0(s0)	! line 2075-2189
	sw	s1, 12(s0)	! line 2075-2189
	sw	s2, 8(s0)	! line 2075-2189
	sw	t2, 4(s0)	! line 2075-2189
	mv	t2, hp	! line 2085-2189
	addi	hp, hp, 16	! line 2085-2189
	la	t6, init_dirvec_constants.2993
	sw	t6, 0(t2)	! line 2085-2189
	lw	t6, -12(sp)	! line 2085-2189
	sw	t6, 12(t2)	! line 2085-2189
	sw	s1, 8(t2)	! line 2085-2189
	sw	s0, -272(sp)	! line 2085-2189
	lw	s0, -188(sp)	! line 2085-2189
	sw	s0, 4(t2)	! line 2085-2189
	sw	t3, -276(sp)	! line 2092-2189
	mv	t3, hp	! line 2092-2189
	addi	hp, hp, 24	! line 2092-2189
	la	t0, init_vecset_constants.2996
	sw	t0, 0(t3)	! line 2092-2189
	sw	t6, 20(t3)	! line 2092-2189
	sw	s1, 16(t3)	! line 2092-2189
	sw	s0, 12(t3)	! line 2092-2189
	sw	t2, 8(t3)	! line 2092-2189
	sw	s2, 4(t3)	! line 2092-2189
	mv	t0, hp	! line 2099-2189
	addi	hp, hp, 32	! line 2099-2189
	la	s2, setup_rect_reflection.3007
	sw	s2, 0(t0)	! line 2099-2189
	lw	s2, -148(sp)	! line 2099-2189
	sw	s2, 24(t0)	! line 2099-2189
	sw	t6, 20(t0)	! line 2099-2189
	sw	t2, -280(sp)	! line 2099-2189
	lw	t2, -172(sp)	! line 2099-2189
	sw	t2, 16(t0)	! line 2099-2189
	sw	s1, 12(t0)	! line 2099-2189
	sw	t3, -284(sp)	! line 2099-2189
	lw	t3, -24(sp)	! line 2099-2189
	sw	t3, 8(t0)	! line 2099-2189
	sw	s0, 4(t0)	! line 2099-2189
	sw	t4, -288(sp)	! line 2131-2189
	mv	t4, hp	! line 2131-2189
	addi	hp, hp, 32	! line 2131-2189
	la	t5, setup_surface_reflection.3010
	sw	t5, 0(t4)	! line 2131-2189
	sw	s2, 24(t4)	! line 2131-2189
	sw	t6, 20(t4)	! line 2131-2189
	sw	t2, 16(t4)	! line 2131-2189
	sw	s1, 12(t4)	! line 2131-2189
	sw	t3, 8(t4)	! line 2131-2189
	sw	s0, 4(t4)	! line 2131-2189
	mv	t2, hp	! line 2146-2189
	addi	hp, hp, 112	! line 2146-2189
	la	t5, rt.3015
	sw	t5, 0(t2)	! line 2146-2189
	lw	t5, -132(sp)	! line 2146-2189
	sw	t5, 108(t2)	! line 2146-2189
	sw	t4, 104(t2)	! line 2146-2189
	sw	t0, 100(t2)	! line 2146-2189
	sw	t1, 96(t2)	! line 2146-2189
	lw	t0, -108(sp)	! line 2146-2189
	sw	t0, 92(t2)	! line 2146-2189
	lw	t0, -288(sp)	! line 2146-2189
	sw	t0, 88(t2)	! line 2146-2189
	lw	t0, -92(sp)	! line 2146-2189
	sw	t0, 84(t2)	! line 2146-2189
	lw	t0, -276(sp)	! line 2146-2189
	sw	t0, 80(t2)	! line 2146-2189
	lw	t0, -156(sp)	! line 2146-2189
	sw	t0, 76(t2)	! line 2146-2189
	lw	t0, -164(sp)	! line 2146-2189
	sw	t0, 72(t2)	! line 2146-2189
	lw	t0, -160(sp)	! line 2146-2189
	sw	t0, 68(t2)	! line 2146-2189
	lw	t0, -152(sp)	! line 2146-2189
	sw	t0, 64(t2)	! line 2146-2189
	lw	t0, -168(sp)	! line 2146-2189
	sw	t0, 60(t2)	! line 2146-2189
	lw	t0, -268(sp)	! line 2146-2189
	sw	t0, 56(t2)	! line 2146-2189
	lw	t0, -44(sp)	! line 2146-2189
	sw	t0, 52(t2)	! line 2146-2189
	sw	t6, 48(t2)	! line 2146-2189
	sw	s1, 44(t2)	! line 2146-2189
	lw	t0, -136(sp)	! line 2146-2189
	sw	t0, 40(t2)	! line 2146-2189
	sw	t3, 36(t2)	! line 2146-2189
	sw	s0, 32(t2)	! line 2146-2189
	lw	t0, -284(sp)	! line 2146-2189
	sw	t0, 28(t2)	! line 2146-2189
	lw	t0, -280(sp)	! line 2146-2189
	sw	t0, 24(t2)	! line 2146-2189
	lw	t0, -84(sp)	! line 2146-2189
	sw	t0, 20(t2)	! line 2146-2189
	lw	t0, -88(sp)	! line 2146-2189
	sw	t0, 16(t2)	! line 2146-2189
	lw	t0, -124(sp)	! line 2146-2189
	sw	t0, 12(t2)	! line 2146-2189
	lw	t0, -272(sp)	! line 2146-2189
	sw	t0, 8(t2)	! line 2146-2189
	lw	t0, -264(sp)	! line 2146-2189
	sw	t0, 4(t2)	! line 2146-2189
	li	t0, 256	! line 2187
	li	t1, 3	! line 2187
	mv	t6, t2	! line 2187
	mv	t2, t1	! line 2187
	mv	t1, t0	! line 2187
	subi	sp, sp, 296	! line 2187
	sw	ra, 0(sp)	! line 2187
	lw	tmp, 0(t6)	! line 2187
	jalr	ra, tmp, 0	! line 2187
	lw	ra, 0(sp)	! line 2187
	addi	sp, sp, 296	! line 2187
#	main program ends
	lw ra, 0(sp)
	addi sp, sp, 4
	ret
