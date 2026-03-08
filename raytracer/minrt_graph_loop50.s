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
l.14549:	 # 3.141593
	.word	1078530011
	.align 2
l.14392:	 # 128.000000
	.word	1124073472
	.align 2
l.14266:	 # 0.900000
	.word	1063675494
	.align 2
l.14265:	 # 0.200000
	.word	1045220557
	.align 2
l.13851:	 # 150.000000
	.word	1125515264
	.align 2
l.13829:	 # -150.000000
	.word	-1021968384
	.align 2
l.13763:	 # 0.100000
	.word	1036831949
	.align 2
l.13712:	 # -2.000000
	.word	-1073741824
	.align 2
l.13698:	 # 0.003906
	.word	998244352
	.align 2
l.13610:	 # 20.000000
	.word	1101004800
	.align 2
l.13609:	 # 0.050000
	.word	1028443341
	.align 2
l.13596:	 # 0.250000
	.word	1048576000
	.align 2
l.13583:	 # 10.000000
	.word	1092616192
	.align 2
l.13576:	 # 0.300000
	.word	1050253722
	.align 2
l.13575:	 # 255.000000
	.word	1132396544
	.align 2
l.13574:	 # 0.500000
	.word	1056964608
	.align 2
l.13573:	 # 0.150000
	.word	1041865114
	.align 2
l.13565:	 # 3.141593
	.word	1078530011
	.align 2
l.13564:	 # 30.000000
	.word	1106247680
	.align 2
l.13561:	 # 15.000000
	.word	1097859072
	.align 2
l.13560:	 # 0.000100
	.word	953267991
	.align 2
l.13514:	 # 100000000.000000
	.word	1287568416
	.align 2
l.13481:	 # 1000000000.000000
	.word	1315859240
	.align 2
l.13332:	 # -0.100000
	.word	-1110651699
	.align 2
l.13295:	 # 0.010000
	.word	1008981770
	.align 2
l.13294:	 # -0.200000
	.word	-1102263091
	.align 2
l.12925:	 # -200.000000
	.word	-1018691584
	.align 2
l.12923:	 # 200.000000
	.word	1128792064
	.align 2
l.12892:	 # 6.283185
	.word	1086918619
	.align 2
l.12889:	 # 0.017453
	.word	1016003125
	.align 2
l.12877:	 # -1.000000
	.word	-1082130432
	.align 2
l.12832:	 # 0.000000
	.word	0
	.align 2
l.12820:	 # 9.000000
	.word	1091567616
	.align 2
l.12818:	 # 7.000000
	.word	1088421888
	.align 2
l.12816:	 # 5.000000
	.word	1084227584
	.align 2
l.12814:	 # 3.000000
	.word	1077936128
	.align 2
l.12812:	 # 0.437500
	.word	1054867456
	.align 2
l.12810:	 # 2.437500
	.word	1075576832
	.align 2
l.12799:	 # 40320.000000
	.word	1193115648
	.align 2
l.12797:	 # 720.000000
	.word	1144258560
	.align 2
l.12795:	 # 24.000000
	.word	1103101952
	.align 2
l.12793:	 # 2.000000
	.word	1073741824
	.align 2
l.12792:	 # 1.000000
	.word	1065353216
	.align 2
l.12791:	 # 1.570796
	.word	1070141403
	.align 2
l.12789:	 # 362880.000000
	.word	1219571712
	.align 2
l.12787:	 # 5040.000000
	.word	1167949824
	.align 2
l.12785:	 # 120.000000
	.word	1123024896
	.align 2
l.12783:	 # 6.000000
	.word	1086324736
	.align 2
l.12781:	 # 0.785398
	.word	1061752795
	.text
	.global _min_caml_start
	.align 2
sin_reduce_to_pi_quarter.2486:
	la	tmp, l.12781
	flw	f1, 0(tmp)	! block 1
	fless	t0, f0, f1	! block 1
	bne	t0, zero, beq_else.17847
	la	tmp, l.12791
	flw	f1, 0(tmp)	! block 2
	fsub	f0, f1, f0	! block 2
	fmul	f5, f0, f0	! block 2
	fmul	f4, f5, f5	! block 2
	fmul	f3, f5, f4	! block 2
	fmul	f2, f4, f4	! block 2
	la	tmp, l.12792
	flw	f1, 0(tmp)	! block 2
	la	tmp, l.12793
	flw	f0, 0(tmp)	! block 2
	finv	f0, f0	! block 2
	fmul	f0, f5, f0	! block 2
	fsub	f1, f1, f0	! block 2
	la	tmp, l.12795
	flw	f0, 0(tmp)	! block 2
	finv	f0, f0	! block 2
	fmul	f0, f4, f0	! block 2
	fadd	f1, f1, f0	! block 2
	la	tmp, l.12797
	flw	f0, 0(tmp)	! block 2
	finv	f0, f0	! block 2
	fmul	f0, f3, f0	! block 2
	fsub	f0, f1, f0	! block 2
	la	tmp, l.12799
	flw	f1, 0(tmp)	! block 2
	finv	f1, f1	! block 2
	fmul	f1, f2, f1	! block 2
	fadd	f0, f0, f1	! block 2
	ret
beq_else.17847:
	fmul	f1, f0, f0	! block 3
	fmul	f5, f0, f1	! block 3
	fmul	f4, f1, f5	! block 3
	fmul	f3, f1, f4	! block 3
	fmul	f2, f1, f3	! block 3
	la	tmp, l.12783
	flw	f1, 0(tmp)	! block 3
	finv	f1, f1	! block 3
	fmul	f1, f5, f1	! block 3
	fsub	f1, f0, f1	! block 3
	la	tmp, l.12785
	flw	f0, 0(tmp)	! block 3
	finv	f0, f0	! block 3
	fmul	f0, f4, f0	! block 3
	fadd	f1, f1, f0	! block 3
	la	tmp, l.12787
	flw	f0, 0(tmp)	! block 3
	finv	f0, f0	! block 3
	fmul	f0, f3, f0	! block 3
	fsub	f0, f1, f0	! block 3
	la	tmp, l.12789
	flw	f1, 0(tmp)	! block 3
	finv	f1, f1	! block 3
	fmul	f1, f2, f1	! block 3
	fadd	f0, f0, f1	! block 3
	ret
cos_reduce_to_pi_quarter.2494:
	la	tmp, l.12781
	flw	f1, 0(tmp)	! block 1
	fless	t0, f0, f1	! block 1
	bne	t0, zero, beq_else.17848
	la	tmp, l.12791
	flw	f1, 0(tmp)	! block 2
	fsub	f5, f1, f0	! block 2
	fmul	f0, f5, f5	! block 2
	fmul	f1, f5, f0	! block 2
	fmul	f4, f0, f1	! block 2
	fmul	f3, f0, f4	! block 2
	fmul	f2, f0, f3	! block 2
	la	tmp, l.12783
	flw	f0, 0(tmp)	! block 2
	finv	f0, f0	! block 2
	fmul	f0, f1, f0	! block 2
	fsub	f1, f5, f0	! block 2
	la	tmp, l.12785
	flw	f0, 0(tmp)	! block 2
	finv	f0, f0	! block 2
	fmul	f0, f4, f0	! block 2
	fadd	f1, f1, f0	! block 2
	la	tmp, l.12787
	flw	f0, 0(tmp)	! block 2
	finv	f0, f0	! block 2
	fmul	f0, f3, f0	! block 2
	fsub	f0, f1, f0	! block 2
	la	tmp, l.12789
	flw	f1, 0(tmp)	! block 2
	finv	f1, f1	! block 2
	fmul	f1, f2, f1	! block 2
	fadd	f0, f0, f1	! block 2
	ret
beq_else.17848:
	fmul	f5, f0, f0	! block 3
	fmul	f4, f5, f5	! block 3
	fmul	f3, f5, f4	! block 3
	fmul	f2, f4, f4	! block 3
	la	tmp, l.12792
	flw	f1, 0(tmp)	! block 3
	la	tmp, l.12793
	flw	f0, 0(tmp)	! block 3
	finv	f0, f0	! block 3
	fmul	f0, f5, f0	! block 3
	fsub	f1, f1, f0	! block 3
	la	tmp, l.12795
	flw	f0, 0(tmp)	! block 3
	finv	f0, f0	! block 3
	fmul	f0, f4, f0	! block 3
	fadd	f1, f1, f0	! block 3
	la	tmp, l.12797
	flw	f0, 0(tmp)	! block 3
	finv	f0, f0	! block 3
	fmul	f0, f3, f0	! block 3
	fsub	f0, f1, f0	! block 3
	la	tmp, l.12799
	flw	f1, 0(tmp)	! block 3
	finv	f1, f1	! block 3
	fmul	f1, f2, f1	! block 3
	fadd	f0, f0, f1	! block 3
	ret
atan_reduce.2502:
	la	tmp, l.12810
	flw	f1, 0(tmp)	! block 1
	fless	t0, f0, f1	! block 1
	bne	t0, zero, beq_else.17849
	la	tmp, l.12791
	flw	f1, 0(tmp)	! block 2
	la	tmp, l.12792
	flw	f2, 0(tmp)	! block 2
	finv	f0, f0	! block 2
	fmul	f2, f2, f0	! block 2
	fmul	f0, f2, f2	! block 2
	fmul	f6, f2, f0	! block 2
	fmul	f5, f0, f6	! block 2
	fmul	f4, f0, f5	! block 2
	fmul	f3, f0, f4	! block 2
	la	tmp, l.12814
	flw	f0, 0(tmp)	! block 2
	finv	f0, f0	! block 2
	fmul	f0, f6, f0	! block 2
	fsub	f2, f2, f0	! block 2
	la	tmp, l.12816
	flw	f0, 0(tmp)	! block 2
	finv	f0, f0	! block 2
	fmul	f0, f5, f0	! block 2
	fadd	f2, f2, f0	! block 2
	la	tmp, l.12818
	flw	f0, 0(tmp)	! block 2
	finv	f0, f0	! block 2
	fmul	f0, f4, f0	! block 2
	fsub	f2, f2, f0	! block 2
	la	tmp, l.12820
	flw	f0, 0(tmp)	! block 2
	finv	f0, f0	! block 2
	fmul	f0, f3, f0	! block 2
	fadd	f0, f2, f0	! block 2
	fsub	f0, f1, f0	! block 2
	ret
beq_else.17849:
	la	tmp, l.12812
	flw	f1, 0(tmp)	! block 3
	fless	t0, f0, f1	! block 3
	bne	t0, zero, beq_else.17850
	la	tmp, l.12781
	flw	f1, 0(tmp)	! block 4
	la	tmp, l.12792
	flw	f3, 0(tmp)	! block 4
	fsub	f2, f0, f3	! block 4
	fadd	f0, f3, f0	! block 4
	finv	f0, f0	! block 4
	fmul	f2, f2, f0	! block 4
	fmul	f0, f2, f2	! block 4
	fmul	f6, f2, f0	! block 4
	fmul	f5, f0, f6	! block 4
	fmul	f4, f0, f5	! block 4
	fmul	f3, f0, f4	! block 4
	la	tmp, l.12814
	flw	f0, 0(tmp)	! block 4
	finv	f0, f0	! block 4
	fmul	f0, f6, f0	! block 4
	fsub	f2, f2, f0	! block 4
	la	tmp, l.12816
	flw	f0, 0(tmp)	! block 4
	finv	f0, f0	! block 4
	fmul	f0, f5, f0	! block 4
	fadd	f2, f2, f0	! block 4
	la	tmp, l.12818
	flw	f0, 0(tmp)	! block 4
	finv	f0, f0	! block 4
	fmul	f0, f4, f0	! block 4
	fsub	f2, f2, f0	! block 4
	la	tmp, l.12820
	flw	f0, 0(tmp)	! block 4
	finv	f0, f0	! block 4
	fmul	f0, f3, f0	! block 4
	fadd	f0, f2, f0	! block 4
	fadd	f0, f1, f0	! block 4
	ret
beq_else.17850:
	fmul	f1, f0, f0	! block 5
	fmul	f5, f0, f1	! block 5
	fmul	f4, f1, f5	! block 5
	fmul	f3, f1, f4	! block 5
	fmul	f2, f1, f3	! block 5
	la	tmp, l.12814
	flw	f1, 0(tmp)	! block 5
	finv	f1, f1	! block 5
	fmul	f1, f5, f1	! block 5
	fsub	f1, f0, f1	! block 5
	la	tmp, l.12816
	flw	f0, 0(tmp)	! block 5
	finv	f0, f0	! block 5
	fmul	f0, f4, f0	! block 5
	fadd	f1, f1, f0	! block 5
	la	tmp, l.12818
	flw	f0, 0(tmp)	! block 5
	finv	f0, f0	! block 5
	fmul	f0, f3, f0	! block 5
	fsub	f0, f1, f0	! block 5
	la	tmp, l.12820
	flw	f1, 0(tmp)	! block 5
	finv	f1, f1	! block 5
	fmul	f1, f2, f1	! block 5
	fadd	f0, f0, f1	! block 5
	ret
atan.2504:
	la	tmp, l.12832
	flw	f1, 0(tmp)	! block 1
	fless	t0, f1, f0	! block 1
	bne	t0, zero, beq_else.17851
	fneg	f5, f0	! block 2
	la	tmp, l.12810
	flw	f0, 0(tmp)	! block 2
	fless	t0, f5, f0	! block 2
	bne	t0, zero, beq_else.17852
	la	tmp, l.12791
	flw	f2, 0(tmp)	! block 4
	la	tmp, l.12792
	flw	f1, 0(tmp)	! block 4
	finv	f0, f5	! block 4
	fmul	f1, f1, f0	! block 4
	fmul	f0, f1, f1	! block 4
	fmul	f6, f1, f0	! block 4
	fmul	f5, f0, f6	! block 4
	fmul	f4, f0, f5	! block 4
	fmul	f3, f0, f4	! block 4
	la	tmp, l.12814
	flw	f0, 0(tmp)	! block 4
	finv	f0, f0	! block 4
	fmul	f0, f6, f0	! block 4
	fsub	f1, f1, f0	! block 4
	la	tmp, l.12816
	flw	f0, 0(tmp)	! block 4
	finv	f0, f0	! block 4
	fmul	f0, f5, f0	! block 4
	fadd	f1, f1, f0	! block 4
	la	tmp, l.12818
	flw	f0, 0(tmp)	! block 4
	finv	f0, f0	! block 4
	fmul	f0, f4, f0	! block 4
	fsub	f1, f1, f0	! block 4
	la	tmp, l.12820
	flw	f0, 0(tmp)	! block 4
	finv	f0, f0	! block 4
	fmul	f0, f3, f0	! block 4
	fadd	f0, f1, f0	! block 4
	fsub	f0, f2, f0	! block 4
	jal	zero, beq_cont.17853
beq_else.17852:
	la	tmp, l.12812
	flw	f0, 0(tmp)	! block 5
	fless	t0, f5, f0	! block 5
	bne	t0, zero, beq_else.17854
	la	tmp, l.12781
	flw	f2, 0(tmp)	! block 6
	la	tmp, l.12792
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
	la	tmp, l.12814
	flw	f0, 0(tmp)	! block 6
	finv	f0, f0	! block 6
	fmul	f0, f6, f0	! block 6
	fsub	f1, f1, f0	! block 6
	la	tmp, l.12816
	flw	f0, 0(tmp)	! block 6
	finv	f0, f0	! block 6
	fmul	f0, f5, f0	! block 6
	fadd	f1, f1, f0	! block 6
	la	tmp, l.12818
	flw	f0, 0(tmp)	! block 6
	finv	f0, f0	! block 6
	fmul	f0, f4, f0	! block 6
	fsub	f1, f1, f0	! block 6
	la	tmp, l.12820
	flw	f0, 0(tmp)	! block 6
	finv	f0, f0	! block 6
	fmul	f0, f3, f0	! block 6
	fadd	f0, f1, f0	! block 6
	fadd	f0, f2, f0	! block 6
	jal	zero, beq_cont.17855
beq_else.17854:
	fmul	f0, f5, f5	! block 7
	fmul	f1, f5, f0	! block 7
	fmul	f4, f0, f1	! block 7
	fmul	f3, f0, f4	! block 7
	fmul	f2, f0, f3	! block 7
	la	tmp, l.12814
	flw	f0, 0(tmp)	! block 7
	finv	f0, f0	! block 7
	fmul	f0, f1, f0	! block 7
	fsub	f1, f5, f0	! block 7
	la	tmp, l.12816
	flw	f0, 0(tmp)	! block 7
	finv	f0, f0	! block 7
	fmul	f0, f4, f0	! block 7
	fadd	f1, f1, f0	! block 7
	la	tmp, l.12818
	flw	f0, 0(tmp)	! block 7
	finv	f0, f0	! block 7
	fmul	f0, f3, f0	! block 7
	fsub	f1, f1, f0	! block 7
	la	tmp, l.12820
	flw	f0, 0(tmp)	! block 7
	finv	f0, f0	! block 7
	fmul	f0, f2, f0	! block 7
	fadd	f0, f1, f0	! block 7
beq_cont.17855:
beq_cont.17853:
	fneg	f0, f0	! block 9
	ret
beq_else.17851:
	la	tmp, l.12810
	flw	f1, 0(tmp)	! block 3
	fless	t0, f0, f1	! block 3
	bne	t0, zero, beq_else.17856
	la	tmp, l.12791
	flw	f1, 0(tmp)	! block 10
	la	tmp, l.12792
	flw	f2, 0(tmp)	! block 10
	finv	f0, f0	! block 10
	fmul	f2, f2, f0	! block 10
	fmul	f0, f2, f2	! block 10
	fmul	f6, f2, f0	! block 10
	fmul	f5, f0, f6	! block 10
	fmul	f4, f0, f5	! block 10
	fmul	f3, f0, f4	! block 10
	la	tmp, l.12814
	flw	f0, 0(tmp)	! block 10
	finv	f0, f0	! block 10
	fmul	f0, f6, f0	! block 10
	fsub	f2, f2, f0	! block 10
	la	tmp, l.12816
	flw	f0, 0(tmp)	! block 10
	finv	f0, f0	! block 10
	fmul	f0, f5, f0	! block 10
	fadd	f2, f2, f0	! block 10
	la	tmp, l.12818
	flw	f0, 0(tmp)	! block 10
	finv	f0, f0	! block 10
	fmul	f0, f4, f0	! block 10
	fsub	f2, f2, f0	! block 10
	la	tmp, l.12820
	flw	f0, 0(tmp)	! block 10
	finv	f0, f0	! block 10
	fmul	f0, f3, f0	! block 10
	fadd	f0, f2, f0	! block 10
	fsub	f0, f1, f0	! block 10
	ret
beq_else.17856:
	la	tmp, l.12812
	flw	f1, 0(tmp)	! block 11
	fless	t0, f0, f1	! block 11
	bne	t0, zero, beq_else.17857
	la	tmp, l.12781
	flw	f1, 0(tmp)	! block 12
	la	tmp, l.12792
	flw	f3, 0(tmp)	! block 12
	fsub	f2, f0, f3	! block 12
	fadd	f0, f3, f0	! block 12
	finv	f0, f0	! block 12
	fmul	f2, f2, f0	! block 12
	fmul	f0, f2, f2	! block 12
	fmul	f6, f2, f0	! block 12
	fmul	f5, f0, f6	! block 12
	fmul	f4, f0, f5	! block 12
	fmul	f3, f0, f4	! block 12
	la	tmp, l.12814
	flw	f0, 0(tmp)	! block 12
	finv	f0, f0	! block 12
	fmul	f0, f6, f0	! block 12
	fsub	f2, f2, f0	! block 12
	la	tmp, l.12816
	flw	f0, 0(tmp)	! block 12
	finv	f0, f0	! block 12
	fmul	f0, f5, f0	! block 12
	fadd	f2, f2, f0	! block 12
	la	tmp, l.12818
	flw	f0, 0(tmp)	! block 12
	finv	f0, f0	! block 12
	fmul	f0, f4, f0	! block 12
	fsub	f2, f2, f0	! block 12
	la	tmp, l.12820
	flw	f0, 0(tmp)	! block 12
	finv	f0, f0	! block 12
	fmul	f0, f3, f0	! block 12
	fadd	f0, f2, f0	! block 12
	fadd	f0, f1, f0	! block 12
	ret
beq_else.17857:
	fmul	f1, f0, f0	! block 13
	fmul	f5, f0, f1	! block 13
	fmul	f4, f1, f5	! block 13
	fmul	f3, f1, f4	! block 13
	fmul	f2, f1, f3	! block 13
	la	tmp, l.12814
	flw	f1, 0(tmp)	! block 13
	finv	f1, f1	! block 13
	fmul	f1, f5, f1	! block 13
	fsub	f1, f0, f1	! block 13
	la	tmp, l.12816
	flw	f0, 0(tmp)	! block 13
	finv	f0, f0	! block 13
	fmul	f0, f4, f0	! block 13
	fadd	f1, f1, f0	! block 13
	la	tmp, l.12818
	flw	f0, 0(tmp)	! block 13
	finv	f0, f0	! block 13
	fmul	f0, f3, f0	! block 13
	fsub	f0, f1, f0	! block 13
	la	tmp, l.12820
	flw	f1, 0(tmp)	! block 13
	finv	f1, f1	! block 13
	fmul	f1, f2, f1	! block 13
	fadd	f0, f0, f1	! block 13
	ret
print_int.2506:
	mv	t4, s0	! block 1
	li	t3, 0	! block 1
	mv	t1, t0	! block 1
	li	t0, 0	! block 1
loop.12866:
	li	t2, 100	! block 2
	blt	t1, t2, bge_else.17858
	addi	t2, t3, 1	! block 3
	subi	t0, t1, 100	! block 3
	mv	t3, t2	! block 3
	mv	t1, t0	! block 3
	li	t0, 1	! block 3
	beq zero, zero, 	loop.12866
bge_else.17858:
	blt	zero, t3, bge_else.17859
	jal	zero, bge_cont.17860
bge_else.17859:
	addi	t2, t3, 48	! block 6
	print_char	t2	! block 6
bge_cont.17860:
	li	t2, 0	! block 7
loop.12867:
	li	t3, 10	! block 8
	blt	t1, t3, bge_else.17861
	addi	t2, t2, 1	! block 9
	subi	t1, t1, 10	! block 9
	beq zero, zero, 	loop.12867
bge_else.17861:
	bne	t0, zero, beq_else.17862
	blt	zero, t2, bge_else.17864
	jal	zero, bge_cont.17865
bge_else.17864:
	addi	t0, t2, 48	! block 14
	print_char	t0	! block 14
bge_cont.17865:
	jal	zero, beq_cont.17863
beq_else.17862:
	addi	t0, t2, 48	! block 12
	print_char	t0	! block 12
beq_cont.17863:
	addi	t0, t1, 48	! block 16
	mv	s0, t4	! block 16
	print_char	t0	! block 16
	ret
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
	fiszero	t2, f0	! block 1
	bne	t2, zero, beq_else.17866
	bne	t1, zero, beq_else.17868
	la	tmp, l.12792
	flw	f1, 0(tmp)	! block 4
	finv	f0, f0	! block 4
	fmul	f1, f1, f0	! block 4
	jal	zero, beq_cont.17869
beq_else.17868:
	la	tmp, l.12877
	flw	f1, 0(tmp)	! block 5
	finv	f0, f0	! block 5
	fmul	f1, f1, f0	! block 5
beq_cont.17869:
	jal	zero, beq_cont.17867
beq_else.17866:
	la	tmp, l.12792
	flw	f1, 0(tmp)	! block 3
beq_cont.17867:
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
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	fsw	f8, -16(sp)	! block 1
	fsw	f9, -20(sp)	! block 1
	fsw	f10, -24(sp)	! block 1
	fsw	f11, -28(sp)	! block 1
	fsw	f12, -32(sp)	! block 1
	lw	t0, 28(t6)	! block 1
	sw	t0, -36(sp)	! block 1
	lw	s0, 24(t6)	! block 1
	lw	s2, 20(t6)	! block 1
	lw	t0, 16(t6)	! block 1
	sw	t0, -40(sp)	! block 1
	lw	s1, 12(t6)	! block 1
	flw	f12, 8(t6)	! block 1
	read_float	f0	! block 1
	fsw	f0, 0(s1)	! block 1
	read_float	f0	! block 1
	fsw	f0, 4(s1)	! block 1
	read_float	f0	! block 1
	fsw	f0, 8(s1)	! block 1
	read_float	f0	! block 1
	la	tmp, l.12889
	flw	f1, 0(tmp)	! block 1
	fmul	f8, f0, f1	! block 1
	fmv	f0, f8	! block 1
loop.12890:
	la	tmp, l.12832
	flw	f1, 0(tmp)	! block 2
	fless	t0, f1, f0	! block 2
	bne	t0, zero, beq_else.17870
	la	tmp, l.12892
	flw	f1, 0(tmp)	! block 3
	fadd	f0, f1, f0	! block 3
	beq zero, zero, 	loop.12890
	jal	zero, beq_cont.17871
beq_else.17870:
	la	tmp, l.12892
	flw	f1, 0(tmp)	! block 4
	fless	t0, f1, f0	! block 4
	bne	t0, zero, beq_else.17872
	jal	zero, beq_cont.17873
beq_else.17872:
	fsub	f0, f0, f1	! block 6
	beq zero, zero, 	loop.12890
beq_cont.17873:
beq_cont.17871:
	fless	t0, f0, f12	! block 9
	bne	t0, zero, beq_else.17874
	fsub	f0, f0, f12	! block 10
	la	tmp, l.12791
	flw	f1, 0(tmp)	! block 10
	fless	t0, f0, f1	! block 10
	bne	t0, zero, beq_else.17876
	fsub	f0, f12, f0	! block 12
	subi	sp, sp, 48	! block 12
	sw	ra, 0(sp)	! block 12
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 12
	lw	ra, 0(sp)	! block 12
	addi	sp, sp, 48	! block 12
	fneg	f0, f0	! block 12
	jal	zero, beq_cont.17877
beq_else.17876:
	subi	sp, sp, 48	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 48	! block 13
beq_cont.17877:
	fneg	f9, f0	! block 14
	jal	zero, beq_cont.17875
beq_else.17874:
	la	tmp, l.12791
	flw	f1, 0(tmp)	! block 11
	fless	t0, f0, f1	! block 11
	bne	t0, zero, beq_else.17878
	fsub	f0, f12, f0	! block 15
	subi	sp, sp, 48	! block 15
	sw	ra, 0(sp)	! block 15
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 48	! block 15
	fneg	f9, f0	! block 15
	jal	zero, beq_cont.17879
beq_else.17878:
	subi	sp, sp, 48	! block 16
	sw	ra, 0(sp)	! block 16
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 16
	lw	ra, 0(sp)	! block 16
	addi	sp, sp, 48	! block 16
	fmv	f9, f0	! block 16
beq_cont.17879:
beq_cont.17875:
loop.12899:
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 19
	fless	t0, f0, f8	! block 19
	bne	t0, zero, beq_else.17880
	la	tmp, l.12892
	flw	f0, 0(tmp)	! block 20
	fadd	f8, f0, f8	! block 20
	beq zero, zero, 	loop.12899
	jal	zero, beq_cont.17881
beq_else.17880:
	la	tmp, l.12892
	flw	f0, 0(tmp)	! block 21
	fless	t0, f0, f8	! block 21
	bne	t0, zero, beq_else.17882
	jal	zero, beq_cont.17883
beq_else.17882:
	fsub	f8, f8, f0	! block 23
	beq zero, zero, 	loop.12899
beq_cont.17883:
beq_cont.17881:
	fless	t0, f8, f12	! block 26
	bne	t0, zero, beq_else.17884
	fsub	f0, f8, f12	! block 27
	la	tmp, l.12791
	flw	f1, 0(tmp)	! block 27
	fless	t0, f0, f1	! block 27
	bne	t0, zero, beq_else.17886
	fsub	f0, f12, f0	! block 29
	subi	sp, sp, 48	! block 29
	sw	ra, 0(sp)	! block 29
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 29
	lw	ra, 0(sp)	! block 29
	addi	sp, sp, 48	! block 29
	jal	zero, beq_cont.17887
beq_else.17886:
	subi	sp, sp, 48	! block 30
	sw	ra, 0(sp)	! block 30
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 30
	lw	ra, 0(sp)	! block 30
	addi	sp, sp, 48	! block 30
beq_cont.17887:
	fneg	f11, f0	! block 31
	jal	zero, beq_cont.17885
beq_else.17884:
	la	tmp, l.12791
	flw	f0, 0(tmp)	! block 28
	fless	t0, f8, f0	! block 28
	bne	t0, zero, beq_else.17888
	fsub	f0, f12, f8	! block 32
	subi	sp, sp, 48	! block 32
	sw	ra, 0(sp)	! block 32
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 32
	lw	ra, 0(sp)	! block 32
	addi	sp, sp, 48	! block 32
	fmv	f11, f0	! block 32
	jal	zero, beq_cont.17889
beq_else.17888:
	fmv	f0, f8	! block 33
	subi	sp, sp, 48	! block 33
	sw	ra, 0(sp)	! block 33
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 33
	lw	ra, 0(sp)	! block 33
	addi	sp, sp, 48	! block 33
	fmv	f11, f0	! block 33
beq_cont.17889:
beq_cont.17885:
	read_float	f0	! block 35
	la	tmp, l.12889
	flw	f1, 0(tmp)	! block 35
	fmul	f8, f0, f1	! block 35
	fmv	f0, f8	! block 35
loop.12907:
	la	tmp, l.12832
	flw	f1, 0(tmp)	! block 36
	fless	t0, f1, f0	! block 36
	bne	t0, zero, beq_else.17890
	la	tmp, l.12892
	flw	f1, 0(tmp)	! block 37
	fadd	f0, f1, f0	! block 37
	beq zero, zero, 	loop.12907
	jal	zero, beq_cont.17891
beq_else.17890:
	la	tmp, l.12892
	flw	f1, 0(tmp)	! block 38
	fless	t0, f1, f0	! block 38
	bne	t0, zero, beq_else.17892
	jal	zero, beq_cont.17893
beq_else.17892:
	fsub	f0, f0, f1	! block 40
	beq zero, zero, 	loop.12907
beq_cont.17893:
beq_cont.17891:
	fless	t0, f0, f12	! block 43
	bne	t0, zero, beq_else.17894
	fsub	f0, f0, f12	! block 44
	la	tmp, l.12791
	flw	f1, 0(tmp)	! block 44
	fless	t0, f0, f1	! block 44
	bne	t0, zero, beq_else.17896
	fsub	f0, f12, f0	! block 46
	subi	sp, sp, 48	! block 46
	sw	ra, 0(sp)	! block 46
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 46
	lw	ra, 0(sp)	! block 46
	addi	sp, sp, 48	! block 46
	fneg	f0, f0	! block 46
	jal	zero, beq_cont.17897
beq_else.17896:
	subi	sp, sp, 48	! block 47
	sw	ra, 0(sp)	! block 47
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 47
	lw	ra, 0(sp)	! block 47
	addi	sp, sp, 48	! block 47
beq_cont.17897:
	fneg	f10, f0	! block 48
	jal	zero, beq_cont.17895
beq_else.17894:
	la	tmp, l.12791
	flw	f1, 0(tmp)	! block 45
	fless	t0, f0, f1	! block 45
	bne	t0, zero, beq_else.17898
	fsub	f0, f12, f0	! block 49
	subi	sp, sp, 48	! block 49
	sw	ra, 0(sp)	! block 49
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 49
	lw	ra, 0(sp)	! block 49
	addi	sp, sp, 48	! block 49
	fneg	f10, f0	! block 49
	jal	zero, beq_cont.17899
beq_else.17898:
	subi	sp, sp, 48	! block 50
	sw	ra, 0(sp)	! block 50
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 50
	lw	ra, 0(sp)	! block 50
	addi	sp, sp, 48	! block 50
	fmv	f10, f0	! block 50
beq_cont.17899:
beq_cont.17895:
loop.12915:
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 53
	fless	t0, f0, f8	! block 53
	bne	t0, zero, beq_else.17900
	la	tmp, l.12892
	flw	f0, 0(tmp)	! block 54
	fadd	f8, f0, f8	! block 54
	beq zero, zero, 	loop.12915
	jal	zero, beq_cont.17901
beq_else.17900:
	la	tmp, l.12892
	flw	f0, 0(tmp)	! block 55
	fless	t0, f0, f8	! block 55
	bne	t0, zero, beq_else.17902
	jal	zero, beq_cont.17903
beq_else.17902:
	fsub	f8, f8, f0	! block 57
	beq zero, zero, 	loop.12915
beq_cont.17903:
beq_cont.17901:
	fless	t0, f8, f12	! block 60
	bne	t0, zero, beq_else.17904
	fsub	f0, f8, f12	! block 61
	la	tmp, l.12791
	flw	f1, 0(tmp)	! block 61
	fless	t0, f0, f1	! block 61
	bne	t0, zero, beq_else.17906
	fsub	f0, f12, f0	! block 63
	subi	sp, sp, 48	! block 63
	sw	ra, 0(sp)	! block 63
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 63
	lw	ra, 0(sp)	! block 63
	addi	sp, sp, 48	! block 63
	jal	zero, beq_cont.17907
beq_else.17906:
	subi	sp, sp, 48	! block 64
	sw	ra, 0(sp)	! block 64
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 64
	lw	ra, 0(sp)	! block 64
	addi	sp, sp, 48	! block 64
beq_cont.17907:
	fneg	f0, f0	! block 65
	jal	zero, beq_cont.17905
beq_else.17904:
	la	tmp, l.12791
	flw	f0, 0(tmp)	! block 62
	fless	t0, f8, f0	! block 62
	bne	t0, zero, beq_else.17908
	fsub	f0, f12, f8	! block 66
	subi	sp, sp, 48	! block 66
	sw	ra, 0(sp)	! block 66
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 66
	lw	ra, 0(sp)	! block 66
	addi	sp, sp, 48	! block 66
	jal	zero, beq_cont.17909
beq_else.17908:
	fmv	f0, f8	! block 67
	subi	sp, sp, 48	! block 67
	sw	ra, 0(sp)	! block 67
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 67
	lw	ra, 0(sp)	! block 67
	addi	sp, sp, 48	! block 67
beq_cont.17909:
beq_cont.17905:
	fmul	f1, f9, f0	! block 69
	la	tmp, l.12923
	flw	f2, 0(tmp)	! block 69
	fmul	f1, f1, f2	! block 69
	fsw	f1, 0(s0)	! block 69
	la	tmp, l.12925
	flw	f1, 0(tmp)	! block 69
	fmul	f1, f1, f11	! block 69
	fsw	f1, 4(s0)	! block 69
	fmul	f1, f9, f10	! block 69
	la	tmp, l.12923
	flw	f2, 0(tmp)	! block 69
	fmul	f1, f1, f2	! block 69
	fsw	f1, 8(s0)	! block 69
	lw	t0, -40(sp)	! block 69
	fsw	f10, 0(t0)	! block 69
	la	tmp, l.12832
	flw	f1, 0(tmp)	! block 69
	lw	t0, -40(sp)	! block 69
	fsw	f1, 4(t0)	! block 69
	fneg	f1, f0	! block 69
	lw	t0, -40(sp)	! block 69
	fsw	f1, 8(t0)	! block 69
	fneg	f1, f11	! block 69
	fmul	f0, f1, f0	! block 69
	fsw	f0, 0(s2)	! block 69
	fneg	f0, f9	! block 69
	fsw	f0, 4(s2)	! block 69
	fneg	f0, f11	! block 69
	fmul	f0, f0, f10	! block 69
	fsw	f0, 8(s2)	! block 69
	flw	f0, 0(s1)	! block 69
	flw	f1, 0(s0)	! block 69
	fsub	f0, f0, f1	! block 69
	lw	t0, -36(sp)	! block 69
	fsw	f0, 0(t0)	! block 69
	flw	f0, 4(s1)	! block 69
	flw	f1, 4(s0)	! block 69
	fsub	f0, f0, f1	! block 69
	lw	t0, -36(sp)	! block 69
	fsw	f0, 4(t0)	! block 69
	flw	f0, 8(s1)	! block 69
	flw	f1, 8(s0)	! block 69
	fsub	f0, f0, f1	! block 69
	lw	s0, -4(sp)	! block 69
	lw	s1, -8(sp)	! block 69
	lw	s2, -12(sp)	! block 69
	flw	f8, -16(sp)	! block 69
	flw	f9, -20(sp)	! block 69
	flw	f10, -24(sp)	! block 69
	flw	f11, -28(sp)	! block 69
	flw	f12, -32(sp)	! block 69
	lw	t0, -36(sp)	! block 69
	fsw	f0, 8(t0)	! block 69
	ret
read_light.2659:
	sw	s0, -4(sp)	! block 1
	fsw	f8, -8(sp)	! block 1
	fsw	f9, -12(sp)	! block 1
	fsw	f10, -16(sp)	! block 1
	flw	f10, 16(t6)	! block 1
	lw	s0, 8(t6)	! block 1
	lw	t0, 4(t6)	! block 1
	sw	t0, -20(sp)	! block 1
	read_int	t0	! block 1
	read_float	f0	! block 1
	la	tmp, l.12889
	flw	f1, 0(tmp)	! block 1
	fmul	f9, f0, f1	! block 1
	fmv	f0, f9	! block 1
loop.12943:
	la	tmp, l.12832
	flw	f1, 0(tmp)	! block 2
	fless	t0, f1, f0	! block 2
	bne	t0, zero, beq_else.17910
	la	tmp, l.12892
	flw	f1, 0(tmp)	! block 3
	fadd	f0, f1, f0	! block 3
	beq zero, zero, 	loop.12943
	jal	zero, beq_cont.17911
beq_else.17910:
	la	tmp, l.12892
	flw	f1, 0(tmp)	! block 4
	fless	t0, f1, f0	! block 4
	bne	t0, zero, beq_else.17912
	jal	zero, beq_cont.17913
beq_else.17912:
	fsub	f0, f0, f1	! block 6
	beq zero, zero, 	loop.12943
beq_cont.17913:
beq_cont.17911:
	fless	t0, f0, f10	! block 9
	bne	t0, zero, beq_else.17914
	fsub	f0, f0, f10	! block 10
	la	tmp, l.12791
	flw	f1, 0(tmp)	! block 10
	fless	t0, f0, f1	! block 10
	bne	t0, zero, beq_else.17916
	fsub	f0, f10, f0	! block 12
	subi	sp, sp, 24	! block 12
	sw	ra, 0(sp)	! block 12
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 12
	lw	ra, 0(sp)	! block 12
	addi	sp, sp, 24	! block 12
	jal	zero, beq_cont.17917
beq_else.17916:
	subi	sp, sp, 24	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 24	! block 13
beq_cont.17917:
	fneg	f0, f0	! block 14
	jal	zero, beq_cont.17915
beq_else.17914:
	la	tmp, l.12791
	flw	f1, 0(tmp)	! block 11
	fless	t0, f0, f1	! block 11
	bne	t0, zero, beq_else.17918
	fsub	f0, f10, f0	! block 15
	subi	sp, sp, 24	! block 15
	sw	ra, 0(sp)	! block 15
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 24	! block 15
	jal	zero, beq_cont.17919
beq_else.17918:
	subi	sp, sp, 24	! block 16
	sw	ra, 0(sp)	! block 16
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 16
	lw	ra, 0(sp)	! block 16
	addi	sp, sp, 24	! block 16
beq_cont.17919:
beq_cont.17915:
	fneg	f0, f0	! block 18
	fsw	f0, 4(s0)	! block 18
	read_float	f0	! block 18
	la	tmp, l.12889
	flw	f1, 0(tmp)	! block 18
	fmul	f8, f0, f1	! block 18
loop.12952:
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 19
	fless	t0, f0, f9	! block 19
	bne	t0, zero, beq_else.17920
	la	tmp, l.12892
	flw	f0, 0(tmp)	! block 20
	fadd	f9, f0, f9	! block 20
	beq zero, zero, 	loop.12952
	jal	zero, beq_cont.17921
beq_else.17920:
	la	tmp, l.12892
	flw	f0, 0(tmp)	! block 21
	fless	t0, f0, f9	! block 21
	bne	t0, zero, beq_else.17922
	jal	zero, beq_cont.17923
beq_else.17922:
	fsub	f9, f9, f0	! block 23
	beq zero, zero, 	loop.12952
beq_cont.17923:
beq_cont.17921:
	fless	t0, f9, f10	! block 26
	bne	t0, zero, beq_else.17924
	fsub	f0, f9, f10	! block 27
	la	tmp, l.12791
	flw	f1, 0(tmp)	! block 27
	fless	t0, f0, f1	! block 27
	bne	t0, zero, beq_else.17926
	fsub	f0, f10, f0	! block 29
	subi	sp, sp, 24	! block 29
	sw	ra, 0(sp)	! block 29
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 29
	lw	ra, 0(sp)	! block 29
	addi	sp, sp, 24	! block 29
	fneg	f0, f0	! block 29
	jal	zero, beq_cont.17927
beq_else.17926:
	subi	sp, sp, 24	! block 30
	sw	ra, 0(sp)	! block 30
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 30
	lw	ra, 0(sp)	! block 30
	addi	sp, sp, 24	! block 30
beq_cont.17927:
	fneg	f9, f0	! block 31
	jal	zero, beq_cont.17925
beq_else.17924:
	la	tmp, l.12791
	flw	f0, 0(tmp)	! block 28
	fless	t0, f9, f0	! block 28
	bne	t0, zero, beq_else.17928
	fsub	f0, f10, f9	! block 32
	subi	sp, sp, 24	! block 32
	sw	ra, 0(sp)	! block 32
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 32
	lw	ra, 0(sp)	! block 32
	addi	sp, sp, 24	! block 32
	fneg	f9, f0	! block 32
	jal	zero, beq_cont.17929
beq_else.17928:
	fmv	f0, f9	! block 33
	subi	sp, sp, 24	! block 33
	sw	ra, 0(sp)	! block 33
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 33
	lw	ra, 0(sp)	! block 33
	addi	sp, sp, 24	! block 33
	fmv	f9, f0	! block 33
beq_cont.17929:
beq_cont.17925:
	fmv	f0, f8	! block 35
loop.12960:
	la	tmp, l.12832
	flw	f1, 0(tmp)	! block 36
	fless	t0, f1, f0	! block 36
	bne	t0, zero, beq_else.17930
	la	tmp, l.12892
	flw	f1, 0(tmp)	! block 37
	fadd	f0, f1, f0	! block 37
	beq zero, zero, 	loop.12960
	jal	zero, beq_cont.17931
beq_else.17930:
	la	tmp, l.12892
	flw	f1, 0(tmp)	! block 38
	fless	t0, f1, f0	! block 38
	bne	t0, zero, beq_else.17932
	jal	zero, beq_cont.17933
beq_else.17932:
	fsub	f0, f0, f1	! block 40
	beq zero, zero, 	loop.12960
beq_cont.17933:
beq_cont.17931:
	fless	t0, f0, f10	! block 43
	bne	t0, zero, beq_else.17934
	fsub	f0, f0, f10	! block 44
	la	tmp, l.12791
	flw	f1, 0(tmp)	! block 44
	fless	t0, f0, f1	! block 44
	bne	t0, zero, beq_else.17936
	fsub	f0, f10, f0	! block 46
	subi	sp, sp, 24	! block 46
	sw	ra, 0(sp)	! block 46
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 46
	lw	ra, 0(sp)	! block 46
	addi	sp, sp, 24	! block 46
	jal	zero, beq_cont.17937
beq_else.17936:
	subi	sp, sp, 24	! block 47
	sw	ra, 0(sp)	! block 47
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 47
	lw	ra, 0(sp)	! block 47
	addi	sp, sp, 24	! block 47
beq_cont.17937:
	fneg	f0, f0	! block 48
	jal	zero, beq_cont.17935
beq_else.17934:
	la	tmp, l.12791
	flw	f1, 0(tmp)	! block 45
	fless	t0, f0, f1	! block 45
	bne	t0, zero, beq_else.17938
	fsub	f0, f10, f0	! block 49
	subi	sp, sp, 24	! block 49
	sw	ra, 0(sp)	! block 49
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 49
	lw	ra, 0(sp)	! block 49
	addi	sp, sp, 24	! block 49
	jal	zero, beq_cont.17939
beq_else.17938:
	subi	sp, sp, 24	! block 50
	sw	ra, 0(sp)	! block 50
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 50
	lw	ra, 0(sp)	! block 50
	addi	sp, sp, 24	! block 50
beq_cont.17939:
beq_cont.17935:
	fmul	f0, f9, f0	! block 52
	fsw	f0, 0(s0)	! block 52
loop.12969:
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 53
	fless	t0, f0, f8	! block 53
	bne	t0, zero, beq_else.17940
	la	tmp, l.12892
	flw	f0, 0(tmp)	! block 54
	fadd	f8, f0, f8	! block 54
	beq zero, zero, 	loop.12969
	jal	zero, beq_cont.17941
beq_else.17940:
	la	tmp, l.12892
	flw	f0, 0(tmp)	! block 55
	fless	t0, f0, f8	! block 55
	bne	t0, zero, beq_else.17942
	jal	zero, beq_cont.17943
beq_else.17942:
	fsub	f8, f8, f0	! block 57
	beq zero, zero, 	loop.12969
beq_cont.17943:
beq_cont.17941:
	fless	t0, f8, f10	! block 60
	bne	t0, zero, beq_else.17944
	fsub	f0, f8, f10	! block 61
	la	tmp, l.12791
	flw	f1, 0(tmp)	! block 61
	fless	t0, f0, f1	! block 61
	bne	t0, zero, beq_else.17946
	fsub	f0, f10, f0	! block 63
	subi	sp, sp, 24	! block 63
	sw	ra, 0(sp)	! block 63
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 63
	lw	ra, 0(sp)	! block 63
	addi	sp, sp, 24	! block 63
	fneg	f0, f0	! block 63
	jal	zero, beq_cont.17947
beq_else.17946:
	subi	sp, sp, 24	! block 64
	sw	ra, 0(sp)	! block 64
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 64
	lw	ra, 0(sp)	! block 64
	addi	sp, sp, 24	! block 64
beq_cont.17947:
	fneg	f0, f0	! block 65
	jal	zero, beq_cont.17945
beq_else.17944:
	la	tmp, l.12791
	flw	f0, 0(tmp)	! block 62
	fless	t0, f8, f0	! block 62
	bne	t0, zero, beq_else.17948
	fsub	f0, f10, f8	! block 66
	subi	sp, sp, 24	! block 66
	sw	ra, 0(sp)	! block 66
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 66
	lw	ra, 0(sp)	! block 66
	addi	sp, sp, 24	! block 66
	fneg	f0, f0	! block 66
	jal	zero, beq_cont.17949
beq_else.17948:
	fmv	f0, f8	! block 67
	subi	sp, sp, 24	! block 67
	sw	ra, 0(sp)	! block 67
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 67
	lw	ra, 0(sp)	! block 67
	addi	sp, sp, 24	! block 67
beq_cont.17949:
beq_cont.17945:
	fmul	f0, f9, f0	! block 69
	fsw	f0, 8(s0)	! block 69
	read_float	f0	! block 69
	lw	s0, -4(sp)	! block 69
	flw	f8, -8(sp)	! block 69
	flw	f9, -12(sp)	! block 69
	flw	f10, -16(sp)	! block 69
	lw	t0, -20(sp)	! block 69
	fsw	f0, 0(t0)	! block 69
	ret
rotate_quadratic_matrix.2661:
	sw	s0, -4(sp)	! block 1
	fsw	f8, -8(sp)	! block 1
	fsw	f9, -12(sp)	! block 1
	fsw	f10, -16(sp)	! block 1
	fsw	f11, -20(sp)	! block 1
	fsw	f12, -24(sp)	! block 1
	fsw	f13, -28(sp)	! block 1
	fsw	f14, -32(sp)	! block 1
	mv	s0, t0	! block 1
	sw	t1, -36(sp)	! block 1
	flw	f13, 8(t6)	! block 1
	lw	t0, -36(sp)	! block 1
	flw	f0, 0(t0)	! block 1
loop.12980:
	la	tmp, l.12832
	flw	f1, 0(tmp)	! block 2
	fless	t0, f1, f0	! block 2
	bne	t0, zero, beq_else.17950
	la	tmp, l.12892
	flw	f1, 0(tmp)	! block 3
	fadd	f0, f1, f0	! block 3
	beq zero, zero, 	loop.12980
	jal	zero, beq_cont.17951
beq_else.17950:
	la	tmp, l.12892
	flw	f1, 0(tmp)	! block 4
	fless	t0, f1, f0	! block 4
	bne	t0, zero, beq_else.17952
	jal	zero, beq_cont.17953
beq_else.17952:
	fsub	f0, f0, f1	! block 6
	beq zero, zero, 	loop.12980
beq_cont.17953:
beq_cont.17951:
	fless	t0, f0, f13	! block 9
	bne	t0, zero, beq_else.17954
	fsub	f0, f0, f13	! block 10
	la	tmp, l.12791
	flw	f1, 0(tmp)	! block 10
	fless	t0, f0, f1	! block 10
	bne	t0, zero, beq_else.17956
	fsub	f0, f13, f0	! block 12
	subi	sp, sp, 40	! block 12
	sw	ra, 0(sp)	! block 12
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 12
	lw	ra, 0(sp)	! block 12
	addi	sp, sp, 40	! block 12
	fneg	f0, f0	! block 12
	jal	zero, beq_cont.17957
beq_else.17956:
	subi	sp, sp, 40	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 40	! block 13
beq_cont.17957:
	fneg	f8, f0	! block 14
	jal	zero, beq_cont.17955
beq_else.17954:
	la	tmp, l.12791
	flw	f1, 0(tmp)	! block 11
	fless	t0, f0, f1	! block 11
	bne	t0, zero, beq_else.17958
	fsub	f0, f13, f0	! block 15
	subi	sp, sp, 40	! block 15
	sw	ra, 0(sp)	! block 15
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 40	! block 15
	fneg	f8, f0	! block 15
	jal	zero, beq_cont.17959
beq_else.17958:
	subi	sp, sp, 40	! block 16
	sw	ra, 0(sp)	! block 16
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 16
	lw	ra, 0(sp)	! block 16
	addi	sp, sp, 40	! block 16
	fmv	f8, f0	! block 16
beq_cont.17959:
beq_cont.17955:
	lw	t0, -36(sp)	! block 18
	flw	f0, 0(t0)	! block 18
loop.12989:
	la	tmp, l.12832
	flw	f1, 0(tmp)	! block 19
	fless	t0, f1, f0	! block 19
	bne	t0, zero, beq_else.17960
	la	tmp, l.12892
	flw	f1, 0(tmp)	! block 20
	fadd	f0, f1, f0	! block 20
	beq zero, zero, 	loop.12989
	jal	zero, beq_cont.17961
beq_else.17960:
	la	tmp, l.12892
	flw	f1, 0(tmp)	! block 21
	fless	t0, f1, f0	! block 21
	bne	t0, zero, beq_else.17962
	jal	zero, beq_cont.17963
beq_else.17962:
	fsub	f0, f0, f1	! block 23
	beq zero, zero, 	loop.12989
beq_cont.17963:
beq_cont.17961:
	fless	t0, f0, f13	! block 26
	bne	t0, zero, beq_else.17964
	fsub	f0, f0, f13	! block 27
	la	tmp, l.12791
	flw	f1, 0(tmp)	! block 27
	fless	t0, f0, f1	! block 27
	bne	t0, zero, beq_else.17966
	fsub	f0, f13, f0	! block 29
	subi	sp, sp, 40	! block 29
	sw	ra, 0(sp)	! block 29
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 29
	lw	ra, 0(sp)	! block 29
	addi	sp, sp, 40	! block 29
	jal	zero, beq_cont.17967
beq_else.17966:
	subi	sp, sp, 40	! block 30
	sw	ra, 0(sp)	! block 30
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 30
	lw	ra, 0(sp)	! block 30
	addi	sp, sp, 40	! block 30
beq_cont.17967:
	fneg	f11, f0	! block 31
	jal	zero, beq_cont.17965
beq_else.17964:
	la	tmp, l.12791
	flw	f1, 0(tmp)	! block 28
	fless	t0, f0, f1	! block 28
	bne	t0, zero, beq_else.17968
	fsub	f0, f13, f0	! block 32
	subi	sp, sp, 40	! block 32
	sw	ra, 0(sp)	! block 32
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 32
	lw	ra, 0(sp)	! block 32
	addi	sp, sp, 40	! block 32
	fmv	f11, f0	! block 32
	jal	zero, beq_cont.17969
beq_else.17968:
	subi	sp, sp, 40	! block 33
	sw	ra, 0(sp)	! block 33
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 33
	lw	ra, 0(sp)	! block 33
	addi	sp, sp, 40	! block 33
	fmv	f11, f0	! block 33
beq_cont.17969:
beq_cont.17965:
	lw	t0, -36(sp)	! block 35
	flw	f0, 4(t0)	! block 35
loop.12998:
	la	tmp, l.12832
	flw	f1, 0(tmp)	! block 36
	fless	t0, f1, f0	! block 36
	bne	t0, zero, beq_else.17970
	la	tmp, l.12892
	flw	f1, 0(tmp)	! block 37
	fadd	f0, f1, f0	! block 37
	beq zero, zero, 	loop.12998
	jal	zero, beq_cont.17971
beq_else.17970:
	la	tmp, l.12892
	flw	f1, 0(tmp)	! block 38
	fless	t0, f1, f0	! block 38
	bne	t0, zero, beq_else.17972
	jal	zero, beq_cont.17973
beq_else.17972:
	fsub	f0, f0, f1	! block 40
	beq zero, zero, 	loop.12998
beq_cont.17973:
beq_cont.17971:
	fless	t0, f0, f13	! block 43
	bne	t0, zero, beq_else.17974
	fsub	f0, f0, f13	! block 44
	la	tmp, l.12791
	flw	f1, 0(tmp)	! block 44
	fless	t0, f0, f1	! block 44
	bne	t0, zero, beq_else.17976
	fsub	f0, f13, f0	! block 46
	subi	sp, sp, 40	! block 46
	sw	ra, 0(sp)	! block 46
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 46
	lw	ra, 0(sp)	! block 46
	addi	sp, sp, 40	! block 46
	fneg	f0, f0	! block 46
	jal	zero, beq_cont.17977
beq_else.17976:
	subi	sp, sp, 40	! block 47
	sw	ra, 0(sp)	! block 47
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 47
	lw	ra, 0(sp)	! block 47
	addi	sp, sp, 40	! block 47
beq_cont.17977:
	fneg	f9, f0	! block 48
	jal	zero, beq_cont.17975
beq_else.17974:
	la	tmp, l.12791
	flw	f1, 0(tmp)	! block 45
	fless	t0, f0, f1	! block 45
	bne	t0, zero, beq_else.17978
	fsub	f0, f13, f0	! block 49
	subi	sp, sp, 40	! block 49
	sw	ra, 0(sp)	! block 49
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 49
	lw	ra, 0(sp)	! block 49
	addi	sp, sp, 40	! block 49
	fneg	f9, f0	! block 49
	jal	zero, beq_cont.17979
beq_else.17978:
	subi	sp, sp, 40	! block 50
	sw	ra, 0(sp)	! block 50
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 50
	lw	ra, 0(sp)	! block 50
	addi	sp, sp, 40	! block 50
	fmv	f9, f0	! block 50
beq_cont.17979:
beq_cont.17975:
	lw	t0, -36(sp)	! block 52
	flw	f0, 4(t0)	! block 52
loop.13007:
	la	tmp, l.12832
	flw	f1, 0(tmp)	! block 53
	fless	t0, f1, f0	! block 53
	bne	t0, zero, beq_else.17980
	la	tmp, l.12892
	flw	f1, 0(tmp)	! block 54
	fadd	f0, f1, f0	! block 54
	beq zero, zero, 	loop.13007
	jal	zero, beq_cont.17981
beq_else.17980:
	la	tmp, l.12892
	flw	f1, 0(tmp)	! block 55
	fless	t0, f1, f0	! block 55
	bne	t0, zero, beq_else.17982
	jal	zero, beq_cont.17983
beq_else.17982:
	fsub	f0, f0, f1	! block 57
	beq zero, zero, 	loop.13007
beq_cont.17983:
beq_cont.17981:
	fless	t0, f0, f13	! block 60
	bne	t0, zero, beq_else.17984
	fsub	f0, f0, f13	! block 61
	la	tmp, l.12791
	flw	f1, 0(tmp)	! block 61
	fless	t0, f0, f1	! block 61
	bne	t0, zero, beq_else.17986
	fsub	f0, f13, f0	! block 63
	subi	sp, sp, 40	! block 63
	sw	ra, 0(sp)	! block 63
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 63
	lw	ra, 0(sp)	! block 63
	addi	sp, sp, 40	! block 63
	jal	zero, beq_cont.17987
beq_else.17986:
	subi	sp, sp, 40	! block 64
	sw	ra, 0(sp)	! block 64
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 64
	lw	ra, 0(sp)	! block 64
	addi	sp, sp, 40	! block 64
beq_cont.17987:
	fneg	f12, f0	! block 65
	jal	zero, beq_cont.17985
beq_else.17984:
	la	tmp, l.12791
	flw	f1, 0(tmp)	! block 62
	fless	t0, f0, f1	! block 62
	bne	t0, zero, beq_else.17988
	fsub	f0, f13, f0	! block 66
	subi	sp, sp, 40	! block 66
	sw	ra, 0(sp)	! block 66
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 66
	lw	ra, 0(sp)	! block 66
	addi	sp, sp, 40	! block 66
	fmv	f12, f0	! block 66
	jal	zero, beq_cont.17989
beq_else.17988:
	subi	sp, sp, 40	! block 67
	sw	ra, 0(sp)	! block 67
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 67
	lw	ra, 0(sp)	! block 67
	addi	sp, sp, 40	! block 67
	fmv	f12, f0	! block 67
beq_cont.17989:
beq_cont.17985:
	lw	t0, -36(sp)	! block 69
	flw	f0, 8(t0)	! block 69
loop.13016:
	la	tmp, l.12832
	flw	f1, 0(tmp)	! block 70
	fless	t0, f1, f0	! block 70
	bne	t0, zero, beq_else.17990
	la	tmp, l.12892
	flw	f1, 0(tmp)	! block 71
	fadd	f0, f1, f0	! block 71
	beq zero, zero, 	loop.13016
	jal	zero, beq_cont.17991
beq_else.17990:
	la	tmp, l.12892
	flw	f1, 0(tmp)	! block 72
	fless	t0, f1, f0	! block 72
	bne	t0, zero, beq_else.17992
	jal	zero, beq_cont.17993
beq_else.17992:
	fsub	f0, f0, f1	! block 74
	beq zero, zero, 	loop.13016
beq_cont.17993:
beq_cont.17991:
	fless	t0, f0, f13	! block 77
	bne	t0, zero, beq_else.17994
	fsub	f0, f0, f13	! block 78
	la	tmp, l.12791
	flw	f1, 0(tmp)	! block 78
	fless	t0, f0, f1	! block 78
	bne	t0, zero, beq_else.17996
	fsub	f0, f13, f0	! block 80
	subi	sp, sp, 40	! block 80
	sw	ra, 0(sp)	! block 80
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 80
	lw	ra, 0(sp)	! block 80
	addi	sp, sp, 40	! block 80
	fneg	f0, f0	! block 80
	jal	zero, beq_cont.17997
beq_else.17996:
	subi	sp, sp, 40	! block 81
	sw	ra, 0(sp)	! block 81
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 81
	lw	ra, 0(sp)	! block 81
	addi	sp, sp, 40	! block 81
beq_cont.17997:
	fneg	f10, f0	! block 82
	jal	zero, beq_cont.17995
beq_else.17994:
	la	tmp, l.12791
	flw	f1, 0(tmp)	! block 79
	fless	t0, f0, f1	! block 79
	bne	t0, zero, beq_else.17998
	fsub	f0, f13, f0	! block 83
	subi	sp, sp, 40	! block 83
	sw	ra, 0(sp)	! block 83
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 83
	lw	ra, 0(sp)	! block 83
	addi	sp, sp, 40	! block 83
	fneg	f10, f0	! block 83
	jal	zero, beq_cont.17999
beq_else.17998:
	subi	sp, sp, 40	! block 84
	sw	ra, 0(sp)	! block 84
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 84
	lw	ra, 0(sp)	! block 84
	addi	sp, sp, 40	! block 84
	fmv	f10, f0	! block 84
beq_cont.17999:
beq_cont.17995:
	lw	t0, -36(sp)	! block 86
	flw	f0, 8(t0)	! block 86
loop.13025:
	la	tmp, l.12832
	flw	f1, 0(tmp)	! block 87
	fless	t0, f1, f0	! block 87
	bne	t0, zero, beq_else.18000
	la	tmp, l.12892
	flw	f1, 0(tmp)	! block 88
	fadd	f0, f1, f0	! block 88
	beq zero, zero, 	loop.13025
	jal	zero, beq_cont.18001
beq_else.18000:
	la	tmp, l.12892
	flw	f1, 0(tmp)	! block 89
	fless	t0, f1, f0	! block 89
	bne	t0, zero, beq_else.18002
	jal	zero, beq_cont.18003
beq_else.18002:
	fsub	f0, f0, f1	! block 91
	beq zero, zero, 	loop.13025
beq_cont.18003:
beq_cont.18001:
	fless	t0, f0, f13	! block 94
	bne	t0, zero, beq_else.18004
	fsub	f0, f0, f13	! block 95
	la	tmp, l.12791
	flw	f1, 0(tmp)	! block 95
	fless	t0, f0, f1	! block 95
	bne	t0, zero, beq_else.18006
	fsub	f0, f13, f0	! block 97
	subi	sp, sp, 40	! block 97
	sw	ra, 0(sp)	! block 97
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 97
	lw	ra, 0(sp)	! block 97
	addi	sp, sp, 40	! block 97
	jal	zero, beq_cont.18007
beq_else.18006:
	subi	sp, sp, 40	! block 98
	sw	ra, 0(sp)	! block 98
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 98
	lw	ra, 0(sp)	! block 98
	addi	sp, sp, 40	! block 98
beq_cont.18007:
	fneg	f0, f0	! block 99
	jal	zero, beq_cont.18005
beq_else.18004:
	la	tmp, l.12791
	flw	f1, 0(tmp)	! block 96
	fless	t0, f0, f1	! block 96
	bne	t0, zero, beq_else.18008
	fsub	f0, f13, f0	! block 100
	subi	sp, sp, 40	! block 100
	sw	ra, 0(sp)	! block 100
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 100
	lw	ra, 0(sp)	! block 100
	addi	sp, sp, 40	! block 100
	jal	zero, beq_cont.18009
beq_else.18008:
	subi	sp, sp, 40	! block 101
	sw	ra, 0(sp)	! block 101
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 101
	lw	ra, 0(sp)	! block 101
	addi	sp, sp, 40	! block 101
beq_cont.18009:
beq_cont.18005:
	fmul	f4, f9, f10	! block 103
	fmul	f5, f11, f12	! block 103
	fmul	f1, f5, f10	! block 103
	fmul	f2, f8, f0	! block 103
	fsub	f6, f1, f2	! block 103
	fmul	f7, f8, f12	! block 103
	fmul	f1, f7, f10	! block 103
	fmul	f2, f11, f0	! block 103
	fadd	f3, f1, f2	! block 103
	fmul	f13, f9, f0	! block 103
	fmul	f1, f5, f0	! block 103
	fmul	f2, f8, f10	! block 103
	fadd	f2, f1, f2	! block 103
	fmul	f0, f7, f0	! block 103
	fmul	f1, f10, f11	! block 103
	fsub	f10, f0, f1	! block 103
	fneg	f12, f12	! block 103
	fmul	f11, f9, f11	! block 103
	fmul	f9, f8, f9	! block 103
	flw	f5, 0(s0)	! block 103
	flw	f7, 4(s0)	! block 103
	flw	f8, 8(s0)	! block 103
	fsqr	f0, f4	! block 103
	fmul	f0, f0, f5	! block 103
	fsqr	f1, f13	! block 103
	fmul	f1, f1, f7	! block 103
	fadd	f0, f0, f1	! block 103
	fsqr	f1, f12	! block 103
	fmul	f1, f1, f8	! block 103
	fadd	f0, f0, f1	! block 103
	fsw	f0, 0(s0)	! block 103
	fsqr	f0, f6	! block 103
	fmul	f0, f0, f5	! block 103
	fsqr	f1, f2	! block 103
	fmul	f1, f1, f7	! block 103
	fadd	f0, f0, f1	! block 103
	fsqr	f1, f11	! block 103
	fmul	f1, f1, f8	! block 103
	fadd	f0, f0, f1	! block 103
	fsw	f0, 4(s0)	! block 103
	fsqr	f0, f3	! block 103
	fmul	f0, f0, f5	! block 103
	fsqr	f1, f10	! block 103
	fmul	f1, f1, f7	! block 103
	fadd	f0, f0, f1	! block 103
	fsqr	f1, f9	! block 103
	fmul	f1, f1, f8	! block 103
	fadd	f0, f0, f1	! block 103
	fsw	f0, 8(s0)	! block 103
	la	tmp, l.12793
	flw	f1, 0(tmp)	! block 103
	fmul	f0, f5, f6	! block 103
	fmul	f14, f0, f3	! block 103
	fmul	f0, f7, f2	! block 103
	fmul	f0, f0, f10	! block 103
	fadd	f14, f14, f0	! block 103
	fmul	f0, f8, f11	! block 103
	fmul	f0, f0, f9	! block 103
	fadd	f0, f14, f0	! block 103
	fmul	f0, f1, f0	! block 103
	lw	t0, -36(sp)	! block 103
	fsw	f0, 0(t0)	! block 103
	la	tmp, l.12793
	flw	f1, 0(tmp)	! block 103
	fmul	f0, f5, f4	! block 103
	fmul	f0, f0, f3	! block 103
	fmul	f3, f7, f13	! block 103
	fmul	f3, f3, f10	! block 103
	fadd	f0, f0, f3	! block 103
	fmul	f3, f8, f12	! block 103
	fmul	f3, f3, f9	! block 103
	fadd	f0, f0, f3	! block 103
	fmul	f0, f1, f0	! block 103
	lw	t0, -36(sp)	! block 103
	fsw	f0, 4(t0)	! block 103
	la	tmp, l.12793
	flw	f3, 0(tmp)	! block 103
	fmul	f0, f5, f4	! block 103
	fmul	f0, f0, f6	! block 103
	fmul	f1, f7, f13	! block 103
	fmul	f1, f1, f2	! block 103
	fadd	f0, f0, f1	! block 103
	fmul	f1, f8, f12	! block 103
	fmul	f1, f1, f11	! block 103
	fadd	f0, f0, f1	! block 103
	fmul	f0, f3, f0	! block 103
	lw	s0, -4(sp)	! block 103
	flw	f8, -8(sp)	! block 103
	flw	f9, -12(sp)	! block 103
	flw	f10, -16(sp)	! block 103
	flw	f11, -20(sp)	! block 103
	flw	f12, -24(sp)	! block 103
	flw	f13, -28(sp)	! block 103
	flw	f14, -32(sp)	! block 103
	lw	t0, -36(sp)	! block 103
	fsw	f0, 8(t0)	! block 103
	ret
read_nth_object.2664:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	sw	t0, -16(sp)	! block 1
	lw	t0, 8(t6)	! block 1
	sw	t0, -20(sp)	! block 1
	lw	t0, 4(t6)	! block 1
	sw	t0, -24(sp)	! block 1
	read_int	t0	! block 1
	sw	t0, -28(sp)	! block 1
	li	t1, -1	! block 1
	lw	t0, -28(sp)	! block 1
	bne	t0, t1, beq_else.18010
	lw	s0, -4(sp)	! block 2
	lw	s1, -8(sp)	! block 2
	lw	s2, -12(sp)	! block 2
	li	t0, 0	! block 2
	ret
beq_else.18010:
	read_int	t0	! block 3
	sw	t0, -32(sp)	! block 3
	read_int	t0	! block 3
	sw	t0, -36(sp)	! block 3
	read_int	t0	! block 3
	sw	t0, -40(sp)	! block 3
	li	t0, 3	! block 3
	la	tmp, l.12832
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
	la	tmp, l.12832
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
	la	tmp, l.12832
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
	la	tmp, l.12832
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
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 56	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 56	! block 3
	mv	s1, t0	! block 3
	lw	t0, -40(sp)	! block 3
	bne	t0, zero, beq_else.18011
	jal	zero, beq_cont.18012
beq_else.18011:
	read_float	f0	! block 5
	la	tmp, l.12889
	flw	f1, 0(tmp)	! block 5
	fmul	f0, f0, f1	! block 5
	fsw	f0, 0(s1)	! block 5
	read_float	f0	! block 5
	la	tmp, l.12889
	flw	f1, 0(tmp)	! block 5
	fmul	f0, f0, f1	! block 5
	fsw	f0, 4(s1)	! block 5
	read_float	f0	! block 5
	la	tmp, l.12889
	flw	f1, 0(tmp)	! block 5
	fmul	f0, f0, f1	! block 5
	fsw	f0, 8(s1)	! block 5
beq_cont.18012:
	li	t1, 2	! block 6
	lw	t0, -32(sp)	! block 6
	bne	t0, t1, beq_else.18013
	li	t0, 1	! block 7
	sw	t0, -56(sp)	! block 7
	jal	zero, beq_cont.18014
beq_else.18013:
	lw	t0, -44(sp)	! block 8
	sw	t0, -56(sp)	! block 8
beq_cont.18014:
	li	t0, 4	! block 9
	la	tmp, l.12832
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
	bne	t0, t1, beq_else.18015
	flw	f1, 0(s0)	! block 10
	fiszero	t0, f1	! block 10
	bne	t0, zero, beq_else.18017
	fiszero	t0, f1	! block 12
	bne	t0, zero, beq_else.18019
	fispos	t0, f1	! block 14
	bne	t0, zero, beq_else.18021
	la	tmp, l.12877
	flw	f0, 0(tmp)	! block 16
	jal	zero, beq_cont.18022
beq_else.18021:
	la	tmp, l.12792
	flw	f0, 0(tmp)	! block 17
beq_cont.18022:
	jal	zero, beq_cont.18020
beq_else.18019:
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 15
beq_cont.18020:
	fsqr	f1, f1	! block 19
	finv	f1, f1	! block 19
	fmul	f0, f0, f1	! block 19
	jal	zero, beq_cont.18018
beq_else.18017:
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 13
beq_cont.18018:
	fsw	f0, 0(s0)	! block 20
	flw	f1, 4(s0)	! block 20
	fiszero	t0, f1	! block 20
	bne	t0, zero, beq_else.18023
	fiszero	t0, f1	! block 21
	bne	t0, zero, beq_else.18025
	fispos	t0, f1	! block 23
	bne	t0, zero, beq_else.18027
	la	tmp, l.12877
	flw	f0, 0(tmp)	! block 25
	jal	zero, beq_cont.18028
beq_else.18027:
	la	tmp, l.12792
	flw	f0, 0(tmp)	! block 26
beq_cont.18028:
	jal	zero, beq_cont.18026
beq_else.18025:
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 24
beq_cont.18026:
	fsqr	f1, f1	! block 28
	finv	f1, f1	! block 28
	fmul	f0, f0, f1	! block 28
	jal	zero, beq_cont.18024
beq_else.18023:
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 22
beq_cont.18024:
	fsw	f0, 4(s0)	! block 29
	flw	f1, 8(s0)	! block 29
	fiszero	t0, f1	! block 29
	bne	t0, zero, beq_else.18029
	fiszero	t0, f1	! block 30
	bne	t0, zero, beq_else.18031
	fispos	t0, f1	! block 32
	bne	t0, zero, beq_else.18033
	la	tmp, l.12877
	flw	f0, 0(tmp)	! block 34
	jal	zero, beq_cont.18034
beq_else.18033:
	la	tmp, l.12792
	flw	f0, 0(tmp)	! block 35
beq_cont.18034:
	jal	zero, beq_cont.18032
beq_else.18031:
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 33
beq_cont.18032:
	fsqr	f1, f1	! block 37
	finv	f1, f1	! block 37
	fmul	f0, f0, f1	! block 37
	jal	zero, beq_cont.18030
beq_else.18029:
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 31
beq_cont.18030:
	fsw	f0, 8(s0)	! block 38
	jal	zero, beq_cont.18016
beq_else.18015:
	li	t1, 2	! block 11
	lw	t0, -32(sp)	! block 11
	bne	t0, t1, beq_else.18035
	lw	t0, -44(sp)	! block 39
	xori	t1, t0, 1	! block 39
	mv	t0, s0	! block 39
	subi	sp, sp, 64	! block 39
	sw	ra, 0(sp)	! block 39
	jal	ra, vecunit_sgn.2559	! block 39
	lw	ra, 0(sp)	! block 39
	addi	sp, sp, 64	! block 39
	jal	zero, beq_cont.18036
beq_else.18035:
beq_cont.18036:
beq_cont.18016:
	lw	t0, -40(sp)	! block 42
	bne	t0, zero, beq_else.18037
	jal	zero, beq_cont.18038
beq_else.18037:
	lw	t6, -20(sp)	! block 44
	mv	t0, s0	! block 44
	mv	t1, s1	! block 44
	subi	sp, sp, 64	! block 44
	sw	ra, 0(sp)	! block 44
	lw	tmp, 0(t6)	! block 44
	jalr	ra, tmp, 0	! block 44
	lw	ra, 0(sp)	! block 44
	addi	sp, sp, 64	! block 44
beq_cont.18038:
	lw	s0, -4(sp)	! block 45
	lw	s1, -8(sp)	! block 45
	lw	s2, -12(sp)	! block 45
	li	t0, 1	! block 45
	ret
read_net_item.2670:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	mv	s0, t0	! block 1
	read_int	t0	! block 1
	sw	t0, -16(sp)	! block 1
	li	t1, -1	! block 1
	lw	t0, -16(sp)	! block 1
	bne	t0, t1, beq_else.18039
	addi	t0, s0, 1	! block 2
	lw	s0, -4(sp)	! block 2
	lw	s1, -8(sp)	! block 2
	lw	s2, -12(sp)	! block 2
	jal	zero, min_caml_create_array	! block 2
beq_else.18039:
	addi	t0, s0, 1	! block 3
	sw	t0, -20(sp)	! block 3
	read_int	t0	! block 3
	sw	t0, -24(sp)	! block 3
	li	t1, -1	! block 3
	lw	t0, -24(sp)	! block 3
	bne	t0, t1, beq_else.18040
	lw	t0, -20(sp)	! block 4
	addi	t0, t0, 1	! block 4
	subi	sp, sp, 32	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, min_caml_create_array	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 32	! block 4
	jal	zero, beq_cont.18041
beq_else.18040:
	lw	t0, -20(sp)	! block 5
	addi	s1, t0, 1	! block 5
	read_int	t0	! block 5
	sw	t0, -28(sp)	! block 5
	li	t1, -1	! block 5
	lw	t0, -28(sp)	! block 5
	bne	t0, t1, beq_else.18042
	addi	t0, s1, 1	! block 6
	subi	sp, sp, 32	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, min_caml_create_array	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 32	! block 6
	jal	zero, beq_cont.18043
beq_else.18042:
	addi	s2, s1, 1	! block 7
	read_int	t0	! block 7
	sw	t0, -32(sp)	! block 7
	li	t1, -1	! block 7
	lw	t0, -32(sp)	! block 7
	bne	t0, t1, beq_else.18044
	addi	t0, s2, 1	! block 8
	subi	sp, sp, 40	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 40	! block 8
	jal	zero, beq_cont.18045
beq_else.18044:
	addi	t0, s2, 1	! block 9
	subi	sp, sp, 40	! block 9
	sw	ra, 0(sp)	! block 9
	jal	ra, read_net_item.2670	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 40	! block 9
	slli	t1, s2, 2	! block 9
	add	t2, t0, t1	! block 9
	lw	t1, -32(sp)	! block 9
	sw	t1, 0(t2)	! block 9
beq_cont.18045:
	slli	t1, s1, 2	! block 10
	add	t2, t0, t1	! block 10
	lw	t1, -28(sp)	! block 10
	sw	t1, 0(t2)	! block 10
beq_cont.18043:
	lw	t1, -20(sp)	! block 11
	slli	t1, t1, 2	! block 11
	add	t2, t0, t1	! block 11
	lw	t1, -24(sp)	! block 11
	sw	t1, 0(t2)	! block 11
beq_cont.18041:
	slli	t1, s0, 2	! block 12
	add	t2, t0, t1	! block 12
	lw	t1, -16(sp)	! block 12
	sw	t1, 0(t2)	! block 12
	lw	s0, -4(sp)	! block 12
	lw	s1, -8(sp)	! block 12
	lw	s2, -12(sp)	! block 12
	ret
read_or_network.2672:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	mv	s2, t0	! block 1
	read_int	s1	! block 1
	li	t1, -1	! block 1
	bne	s1, t1, beq_else.18046
	li	t0, 1	! block 2
	subi	sp, sp, 16	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, min_caml_create_array	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 16	! block 2
	mv	s1, t0	! block 2
	jal	zero, beq_cont.18047
beq_else.18046:
	read_int	t0	! block 3
	sw	t0, -16(sp)	! block 3
	li	t1, -1	! block 3
	lw	t0, -16(sp)	! block 3
	bne	t0, t1, beq_else.18048
	li	t0, 2	! block 4
	subi	sp, sp, 24	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, min_caml_create_array	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 24	! block 4
	jal	zero, beq_cont.18049
beq_else.18048:
	read_int	s0	! block 5
	li	t1, -1	! block 5
	bne	s0, t1, beq_else.18050
	li	t0, 3	! block 6
	subi	sp, sp, 24	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, min_caml_create_array	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 24	! block 6
	jal	zero, beq_cont.18051
beq_else.18050:
	li	t0, 3	! block 7
	subi	sp, sp, 24	! block 7
	sw	ra, 0(sp)	! block 7
	jal	ra, read_net_item.2670	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 24	! block 7
	sw	s0, 8(t0)	! block 7
beq_cont.18051:
	lw	t1, -16(sp)	! block 8
	sw	t1, 4(t0)	! block 8
beq_cont.18049:
	sw	s1, 0(t0)	! block 9
	mv	s1, t0	! block 9
beq_cont.18047:
	lw	t0, 0(s1)	! block 10
	li	t1, -1	! block 10
	bne	t0, t1, beq_else.18052
	addi	t0, s2, 1	! block 11
	mv	t1, s1	! block 11
	lw	s0, -4(sp)	! block 11
	lw	s1, -8(sp)	! block 11
	lw	s2, -12(sp)	! block 11
	jal	zero, min_caml_create_array	! block 11
beq_else.18052:
	addi	t0, s2, 1	! block 12
	sw	t0, -20(sp)	! block 12
	read_int	t0	! block 12
	sw	t0, -24(sp)	! block 12
	li	t1, -1	! block 12
	lw	t0, -24(sp)	! block 12
	bne	t0, t1, beq_else.18053
	li	t0, 1	! block 13
	subi	sp, sp, 32	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 32	! block 13
	mv	s0, t0	! block 13
	jal	zero, beq_cont.18054
beq_else.18053:
	read_int	s0	! block 14
	li	t1, -1	! block 14
	bne	s0, t1, beq_else.18055
	li	t0, 2	! block 15
	subi	sp, sp, 32	! block 15
	sw	ra, 0(sp)	! block 15
	jal	ra, min_caml_create_array	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 32	! block 15
	jal	zero, beq_cont.18056
beq_else.18055:
	li	t0, 2	! block 16
	subi	sp, sp, 32	! block 16
	sw	ra, 0(sp)	! block 16
	jal	ra, read_net_item.2670	! block 16
	lw	ra, 0(sp)	! block 16
	addi	sp, sp, 32	! block 16
	sw	s0, 4(t0)	! block 16
beq_cont.18056:
	lw	t1, -24(sp)	! block 17
	sw	t1, 0(t0)	! block 17
	mv	s0, t0	! block 17
beq_cont.18054:
	lw	t0, 0(s0)	! block 18
	li	t1, -1	! block 18
	bne	t0, t1, beq_else.18057
	lw	t0, -20(sp)	! block 19
	addi	t0, t0, 1	! block 19
	mv	t1, s0	! block 19
	subi	sp, sp, 32	! block 19
	sw	ra, 0(sp)	! block 19
	jal	ra, min_caml_create_array	! block 19
	lw	ra, 0(sp)	! block 19
	addi	sp, sp, 32	! block 19
	jal	zero, beq_cont.18058
beq_else.18057:
	lw	t0, -20(sp)	! block 20
	addi	t0, t0, 1	! block 20
	subi	sp, sp, 32	! block 20
	sw	ra, 0(sp)	! block 20
	jal	ra, read_or_network.2672	! block 20
	lw	ra, 0(sp)	! block 20
	addi	sp, sp, 32	! block 20
	lw	t1, -20(sp)	! block 20
	slli	t1, t1, 2	! block 20
	add	t1, t0, t1	! block 20
	sw	s0, 0(t1)	! block 20
beq_cont.18058:
	slli	t1, s2, 2	! block 21
	add	t1, t0, t1	! block 21
	sw	s1, 0(t1)	! block 21
	lw	s0, -4(sp)	! block 21
	lw	s1, -8(sp)	! block 21
	lw	s2, -12(sp)	! block 21
	ret
solver_rect_surface.2678:
	mv	t5, s0	! block 1
	mv	s0, t6	! block 1
	mv	t6, t0	! block 1
	sw	t3, -4(sp)	! block 1
	sw	t4, -8(sp)	! block 1
	lw	s0, 4(s0)	! block 1
	slli	t0, t2, 2	! block 1
	add	t0, t1, t0	! block 1
	flw	f3, 0(t0)	! block 1
	fiszero	t0, f3	! block 1
	bne	t0, zero, beq_else.18059
	lw	t0, 16(t6)	! block 2
	lw	t4, 24(t6)	! block 2
	slli	t3, t2, 2	! block 2
	add	t3, t1, t3	! block 2
	flw	f3, 0(t3)	! block 2
	fisneg	t3, f3	! block 2
	xor	t4, t4, t3	! block 2
	slli	t3, t2, 2	! block 2
	add	t3, t0, t3	! block 2
	flw	f3, 0(t3)	! block 2
	bne	t4, zero, beq_else.18060
	fneg	f3, f3	! block 4
	jal	zero, beq_cont.18061
beq_else.18060:
beq_cont.18061:
	fsub	f0, f3, f0	! block 6
	slli	t2, t2, 2	! block 6
	add	t2, t1, t2	! block 6
	flw	f3, 0(t2)	! block 6
	finv	f3, f3	! block 6
	fmul	f3, f0, f3	! block 6
	lw	t2, -4(sp)	! block 6
	slli	t2, t2, 2	! block 6
	add	t2, t1, t2	! block 6
	flw	f0, 0(t2)	! block 6
	fmul	f0, f0, f3	! block 6
	fadd	f0, f0, f1	! block 6
	fabs	f0, f0	! block 6
	lw	t2, -4(sp)	! block 6
	slli	t2, t2, 2	! block 6
	add	t2, t0, t2	! block 6
	flw	f1, 0(t2)	! block 6
	fless	t2, f0, f1	! block 6
	bne	t2, zero, beq_else.18062
	mv	s0, t5	! block 7
	li	t0, 0	! block 7
	ret
beq_else.18062:
	lw	t2, -8(sp)	! block 8
	slli	t2, t2, 2	! block 8
	add	t1, t1, t2	! block 8
	flw	f0, 0(t1)	! block 8
	fmul	f0, f0, f3	! block 8
	fadd	f0, f0, f2	! block 8
	fabs	f0, f0	! block 8
	lw	t1, -8(sp)	! block 8
	slli	t1, t1, 2	! block 8
	add	t0, t0, t1	! block 8
	flw	f1, 0(t0)	! block 8
	fless	t0, f0, f1	! block 8
	bne	t0, zero, beq_else.18063
	mv	s0, t5	! block 9
	li	t0, 0	! block 9
	ret
beq_else.18063:
	fsw	f3, 0(s0)	! block 10
	mv	s0, t5	! block 10
	li	t0, 1	! block 10
	ret
beq_else.18059:
	mv	s0, t5	! block 3
	li	t0, 0	! block 3
	ret
solver_surface.2693:
	lw	t2, 4(t6)	! block 1
	lw	t0, 16(t0)	! block 1
	flw	f4, 0(t1)	! block 1
	flw	f3, 0(t0)	! block 1
	fmul	f5, f4, f3	! block 1
	flw	f4, 4(t1)	! block 1
	flw	f3, 4(t0)	! block 1
	fmul	f3, f4, f3	! block 1
	fadd	f5, f5, f3	! block 1
	flw	f4, 8(t1)	! block 1
	flw	f3, 8(t0)	! block 1
	fmul	f3, f4, f3	! block 1
	fadd	f3, f5, f3	! block 1
	fispos	t1, f3	! block 1
	bne	t1, zero, beq_else.18064
	li	t0, 0	! block 2
	ret
beq_else.18064:
	flw	f4, 0(t0)	! block 3
	fmul	f4, f4, f0	! block 3
	flw	f0, 4(t0)	! block 3
	fmul	f0, f0, f1	! block 3
	fadd	f1, f4, f0	! block 3
	flw	f0, 8(t0)	! block 3
	fmul	f0, f0, f2	! block 3
	fadd	f0, f1, f0	! block 3
	fneg	f1, f0	! block 3
	finv	f0, f3	! block 3
	fmul	f0, f1, f0	! block 3
	fsw	f0, 0(t2)	! block 3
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
	lw	t1, 12(t0)	! block 1
	bne	t1, zero, beq_else.18065
	fmv	f0, f3	! block 2
	ret
beq_else.18065:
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
	fsw	f8, -4(sp)	! block 1
	fmv	f6, f1	! block 1
	fmul	f1, f0, f3	! block 1
	lw	t1, 16(t0)	! block 1
	flw	f7, 0(t1)	! block 1
	fmul	f8, f1, f7	! block 1
	fmul	f1, f6, f4	! block 1
	lw	t1, 16(t0)	! block 1
	flw	f7, 4(t1)	! block 1
	fmul	f1, f1, f7	! block 1
	fadd	f8, f8, f1	! block 1
	fmul	f1, f2, f5	! block 1
	lw	t1, 16(t0)	! block 1
	flw	f7, 8(t1)	! block 1
	fmul	f1, f1, f7	! block 1
	fadd	f1, f8, f1	! block 1
	lw	t1, 12(t0)	! block 1
	bne	t1, zero, beq_else.18066
	flw	f8, -4(sp)	! block 2
	fmv	f0, f1	! block 2
	ret
beq_else.18066:
	fmul	f7, f2, f4	! block 3
	fmul	f8, f6, f5	! block 3
	fadd	f7, f7, f8	! block 3
	lw	t1, 36(t0)	! block 3
	flw	f8, 0(t1)	! block 3
	fmul	f7, f7, f8	! block 3
	fmul	f5, f0, f5	! block 3
	fmul	f2, f2, f3	! block 3
	fadd	f2, f5, f2	! block 3
	lw	t1, 36(t0)	! block 3
	flw	f5, 4(t1)	! block 3
	fmul	f2, f2, f5	! block 3
	fadd	f5, f7, f2	! block 3
	fmul	f0, f0, f4	! block 3
	fmul	f2, f6, f3	! block 3
	fadd	f0, f0, f2	! block 3
	lw	t0, 36(t0)	! block 3
	flw	f2, 8(t0)	! block 3
	fmul	f0, f0, f2	! block 3
	fadd	f0, f5, f0	! block 3
	fhalf	f0, f0	! block 3
	flw	f8, -4(sp)	! block 3
	fadd	f0, f1, f0	! block 3
	ret
solver_second.2712:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	fsw	f8, -12(sp)	! block 1
	fsw	f9, -16(sp)	! block 1
	fsw	f10, -20(sp)	! block 1
	fsw	f11, -24(sp)	! block 1
	fsw	f12, -28(sp)	! block 1
	mv	s1, t0	! block 1
	mv	s0, t1	! block 1
	fmv	f10, f0	! block 1
	fmv	f9, f1	! block 1
	fmv	f8, f2	! block 1
	lw	t0, 4(t6)	! block 1
	sw	t0, -32(sp)	! block 1
	flw	f0, 0(s0)	! block 1
	flw	f1, 4(s0)	! block 1
	flw	f2, 8(s0)	! block 1
	mv	t0, s1	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, quadratic.2699	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	fmv	f11, f0	! block 1
	fiszero	t0, f11	! block 1
	bne	t0, zero, beq_else.18067
	flw	f0, 0(s0)	! block 2
	flw	f1, 4(s0)	! block 2
	flw	f2, 8(s0)	! block 2
	mv	t0, s1	! block 2
	fmv	f3, f10	! block 2
	fmv	f4, f9	! block 2
	fmv	f5, f8	! block 2
	subi	sp, sp, 40	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, bilinear.2704	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 40	! block 2
	fmv	f12, f0	! block 2
	mv	t0, s1	! block 2
	fmv	f0, f10	! block 2
	fmv	f1, f9	! block 2
	fmv	f2, f8	! block 2
	subi	sp, sp, 40	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, quadratic.2699	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 40	! block 2
	lw	t1, 4(s1)	! block 2
	li	t0, 3	! block 2
	bne	t1, t0, beq_else.18068
	la	tmp, l.12792
	flw	f1, 0(tmp)	! block 4
	fsub	f0, f0, f1	! block 4
	jal	zero, beq_cont.18069
beq_else.18068:
beq_cont.18069:
	fsqr	f1, f12	! block 6
	fmul	f0, f11, f0	! block 6
	fsub	f0, f1, f0	! block 6
	fispos	t0, f0	! block 6
	bne	t0, zero, beq_else.18070
	lw	s0, -4(sp)	! block 7
	lw	s1, -8(sp)	! block 7
	flw	f8, -12(sp)	! block 7
	flw	f9, -16(sp)	! block 7
	flw	f10, -20(sp)	! block 7
	flw	f11, -24(sp)	! block 7
	flw	f12, -28(sp)	! block 7
	li	t0, 0	! block 7
	ret
beq_else.18070:
	fsqrt	f0, f0	! block 8
	lw	t0, 24(s1)	! block 8
	bne	t0, zero, beq_else.18071
	fneg	f0, f0	! block 9
	jal	zero, beq_cont.18072
beq_else.18071:
beq_cont.18072:
	fsub	f0, f0, f12	! block 11
	finv	f1, f11	! block 11
	fmul	f0, f0, f1	! block 11
	lw	t0, -32(sp)	! block 11
	fsw	f0, 0(t0)	! block 11
	lw	s0, -4(sp)	! block 11
	lw	s1, -8(sp)	! block 11
	flw	f8, -12(sp)	! block 11
	flw	f9, -16(sp)	! block 11
	flw	f10, -20(sp)	! block 11
	flw	f11, -24(sp)	! block 11
	flw	f12, -28(sp)	! block 11
	li	t0, 1	! block 11
	ret
beq_else.18067:
	lw	s0, -4(sp)	! block 3
	lw	s1, -8(sp)	! block 3
	flw	f8, -12(sp)	! block 3
	flw	f9, -16(sp)	! block 3
	flw	f10, -20(sp)	! block 3
	flw	f11, -24(sp)	! block 3
	flw	f12, -28(sp)	! block 3
	li	t0, 0	! block 3
	ret
solver_rect_fast.2722:
	mv	t5, s1	! block 1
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
	bne	t3, zero, beq_else.18073
	li	t3, 0	! block 2
	jal	zero, beq_cont.18074
beq_else.18073:
	flw	f3, 8(t1)	! block 3
	fmul	f3, f3, f5	! block 3
	fadd	f3, f3, f2	! block 3
	fabs	f4, f3	! block 3
	lw	t3, 16(t0)	! block 3
	flw	f3, 8(t3)	! block 3
	fless	t3, f4, f3	! block 3
	bne	t3, zero, beq_else.18075
	li	t3, 0	! block 4
	jal	zero, beq_cont.18076
beq_else.18075:
	flw	f3, 4(t2)	! block 5
	fiszero	t3, f3	! block 5
	xori	t3, t3, 1	! block 5
beq_cont.18076:
beq_cont.18074:
	bne	t3, zero, beq_else.18077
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
	bne	t3, zero, beq_else.18078
	li	t3, 0	! block 10
	jal	zero, beq_cont.18079
beq_else.18078:
	flw	f3, 8(t1)	! block 11
	fmul	f3, f3, f5	! block 11
	fadd	f3, f3, f2	! block 11
	fabs	f4, f3	! block 11
	lw	t3, 16(t0)	! block 11
	flw	f3, 8(t3)	! block 11
	fless	t3, f4, f3	! block 11
	bne	t3, zero, beq_else.18080
	li	t3, 0	! block 12
	jal	zero, beq_cont.18081
beq_else.18080:
	flw	f3, 12(t2)	! block 13
	fiszero	t3, f3	! block 13
	xori	t3, t3, 1	! block 13
beq_cont.18081:
beq_cont.18079:
	bne	t3, zero, beq_else.18082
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
	fless	t3, f3, f0	! block 16
	bne	t3, zero, beq_else.18083
	li	t0, 0	! block 18
	jal	zero, beq_cont.18084
beq_else.18083:
	flw	f0, 4(t1)	! block 19
	fmul	f0, f0, f2	! block 19
	fadd	f0, f0, f1	! block 19
	fabs	f1, f0	! block 19
	lw	t0, 16(t0)	! block 19
	flw	f0, 4(t0)	! block 19
	fless	t0, f1, f0	! block 19
	bne	t0, zero, beq_else.18085
	li	t0, 0	! block 20
	jal	zero, beq_cont.18086
beq_else.18085:
	flw	f0, 20(t2)	! block 21
	fiszero	t0, f0	! block 21
	xori	t0, t0, 1	! block 21
beq_cont.18086:
beq_cont.18084:
	bne	t0, zero, beq_else.18087
	mv	s1, t5	! block 24
	li	t0, 0	! block 24
	ret
beq_else.18087:
	fsw	f2, 0(t4)	! block 25
	mv	s1, t5	! block 25
	li	t0, 3	! block 25
	ret
beq_else.18082:
	fsw	f5, 0(t4)	! block 17
	mv	s1, t5	! block 17
	li	t0, 2	! block 17
	ret
beq_else.18077:
	fsw	f5, 0(t4)	! block 9
	mv	s1, t5	! block 9
	li	t0, 1	! block 9
	ret
solver_second_fast.2735:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	fsw	f8, -12(sp)	! block 1
	fsw	f9, -16(sp)	! block 1
	mv	s1, t0	! block 1
	mv	s0, t1	! block 1
	lw	t0, 4(t6)	! block 1
	sw	t0, -20(sp)	! block 1
	flw	f8, 0(s0)	! block 1
	fiszero	t0, f8	! block 1
	bne	t0, zero, beq_else.18088
	flw	f3, 4(s0)	! block 2
	fmul	f3, f3, f0	! block 2
	flw	f4, 8(s0)	! block 2
	fmul	f4, f4, f1	! block 2
	fadd	f3, f3, f4	! block 2
	flw	f4, 12(s0)	! block 2
	fmul	f4, f4, f2	! block 2
	fadd	f9, f3, f4	! block 2
	mv	t0, s1	! block 2
	subi	sp, sp, 24	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, quadratic.2699	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 24	! block 2
	lw	t1, 4(s1)	! block 2
	li	t0, 3	! block 2
	bne	t1, t0, beq_else.18089
	la	tmp, l.12792
	flw	f1, 0(tmp)	! block 4
	fsub	f0, f0, f1	! block 4
	jal	zero, beq_cont.18090
beq_else.18089:
beq_cont.18090:
	fsqr	f1, f9	! block 6
	fmul	f0, f8, f0	! block 6
	fsub	f0, f1, f0	! block 6
	fispos	t0, f0	! block 6
	bne	t0, zero, beq_else.18091
	lw	s0, -4(sp)	! block 7
	lw	s1, -8(sp)	! block 7
	flw	f8, -12(sp)	! block 7
	flw	f9, -16(sp)	! block 7
	li	t0, 0	! block 7
	ret
beq_else.18091:
	lw	t0, 24(s1)	! block 8
	bne	t0, zero, beq_else.18092
	fsqrt	f0, f0	! block 9
	fsub	f0, f9, f0	! block 9
	flw	f1, 16(s0)	! block 9
	fmul	f0, f0, f1	! block 9
	lw	t0, -20(sp)	! block 9
	fsw	f0, 0(t0)	! block 9
	jal	zero, beq_cont.18093
beq_else.18092:
	fsqrt	f0, f0	! block 10
	fadd	f0, f0, f9	! block 10
	flw	f1, 16(s0)	! block 10
	fmul	f0, f0, f1	! block 10
	lw	t0, -20(sp)	! block 10
	fsw	f0, 0(t0)	! block 10
beq_cont.18093:
	lw	s0, -4(sp)	! block 11
	lw	s1, -8(sp)	! block 11
	flw	f8, -12(sp)	! block 11
	flw	f9, -16(sp)	! block 11
	li	t0, 1	! block 11
	ret
beq_else.18088:
	lw	s0, -4(sp)	! block 3
	lw	s1, -8(sp)	! block 3
	flw	f8, -12(sp)	! block 3
	flw	f9, -16(sp)	! block 3
	li	t0, 0	! block 3
	ret
solver_second_fast2.2752:
	mv	t3, t6	! block 1
	mv	t4, t0	! block 1
	lw	t0, 4(t3)	! block 1
	flw	f3, 0(t1)	! block 1
	fiszero	t3, f3	! block 1
	bne	t3, zero, beq_else.18094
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
	fispos	t2, f0	! block 2
	bne	t2, zero, beq_else.18095
	li	t0, 0	! block 4
	ret
beq_else.18095:
	lw	t2, 24(t4)	! block 5
	bne	t2, zero, beq_else.18096
	fsqrt	f0, f0	! block 6
	fsub	f1, f2, f0	! block 6
	flw	f0, 16(t1)	! block 6
	fmul	f0, f1, f0	! block 6
	fsw	f0, 0(t0)	! block 6
	jal	zero, beq_cont.18097
beq_else.18096:
	fsqrt	f0, f0	! block 7
	fadd	f1, f0, f2	! block 7
	flw	f0, 16(t1)	! block 7
	fmul	f0, f1, f0	! block 7
	fsw	f0, 0(t0)	! block 7
beq_cont.18097:
	li	t0, 1	! block 8
	ret
beq_else.18094:
	li	t0, 0	! block 3
	ret
setup_rect_table.2762:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	mv	s0, t0	! block 1
	mv	s1, t1	! block 1
	li	t0, 6	! block 1
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	flw	f0, 0(s0)	! block 1
	fiszero	t1, f0	! block 1
	bne	t1, zero, beq_else.18098
	lw	t2, 24(s1)	! block 2
	flw	f0, 0(s0)	! block 2
	fisneg	t1, f0	! block 2
	xor	t1, t2, t1	! block 2
	lw	t2, 16(s1)	! block 2
	flw	f0, 0(t2)	! block 2
	bne	t1, zero, beq_else.18100
	fneg	f0, f0	! block 4
	jal	zero, beq_cont.18101
beq_else.18100:
beq_cont.18101:
	fsw	f0, 0(t0)	! block 6
	la	tmp, l.12792
	flw	f0, 0(tmp)	! block 6
	flw	f1, 0(s0)	! block 6
	finv	f1, f1	! block 6
	fmul	f0, f0, f1	! block 6
	fsw	f0, 4(t0)	! block 6
	jal	zero, beq_cont.18099
beq_else.18098:
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 3
	fsw	f0, 4(t0)	! block 3
beq_cont.18099:
	flw	f0, 4(s0)	! block 7
	fiszero	t1, f0	! block 7
	bne	t1, zero, beq_else.18102
	lw	t2, 24(s1)	! block 8
	flw	f0, 4(s0)	! block 8
	fisneg	t1, f0	! block 8
	xor	t1, t2, t1	! block 8
	lw	t2, 16(s1)	! block 8
	flw	f0, 4(t2)	! block 8
	bne	t1, zero, beq_else.18104
	fneg	f0, f0	! block 10
	jal	zero, beq_cont.18105
beq_else.18104:
beq_cont.18105:
	fsw	f0, 8(t0)	! block 12
	la	tmp, l.12792
	flw	f0, 0(tmp)	! block 12
	flw	f1, 4(s0)	! block 12
	finv	f1, f1	! block 12
	fmul	f0, f0, f1	! block 12
	fsw	f0, 12(t0)	! block 12
	jal	zero, beq_cont.18103
beq_else.18102:
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 9
	fsw	f0, 12(t0)	! block 9
beq_cont.18103:
	flw	f0, 8(s0)	! block 13
	fiszero	t1, f0	! block 13
	bne	t1, zero, beq_else.18106
	lw	t2, 24(s1)	! block 14
	flw	f0, 8(s0)	! block 14
	fisneg	t1, f0	! block 14
	xor	t1, t2, t1	! block 14
	lw	t2, 16(s1)	! block 14
	flw	f0, 8(t2)	! block 14
	bne	t1, zero, beq_else.18108
	fneg	f0, f0	! block 16
	jal	zero, beq_cont.18109
beq_else.18108:
beq_cont.18109:
	fsw	f0, 16(t0)	! block 18
	la	tmp, l.12792
	flw	f0, 0(tmp)	! block 18
	flw	f1, 8(s0)	! block 18
	finv	f1, f1	! block 18
	fmul	f0, f0, f1	! block 18
	fsw	f0, 20(t0)	! block 18
	jal	zero, beq_cont.18107
beq_else.18106:
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 15
	fsw	f0, 20(t0)	! block 15
beq_cont.18107:
	lw	s0, -4(sp)	! block 19
	lw	s1, -8(sp)	! block 19
	ret
setup_surface_table.2765:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	mv	s1, t0	! block 1
	mv	s0, t1	! block 1
	li	t0, 4	! block 1
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	flw	f0, 0(s1)	! block 1
	lw	t1, 16(s0)	! block 1
	flw	f1, 0(t1)	! block 1
	fmul	f0, f0, f1	! block 1
	flw	f1, 4(s1)	! block 1
	lw	t1, 16(s0)	! block 1
	flw	f2, 4(t1)	! block 1
	fmul	f1, f1, f2	! block 1
	fadd	f0, f0, f1	! block 1
	flw	f1, 8(s1)	! block 1
	lw	t1, 16(s0)	! block 1
	flw	f2, 8(t1)	! block 1
	fmul	f1, f1, f2	! block 1
	fadd	f1, f0, f1	! block 1
	fispos	t1, f1	! block 1
	bne	t1, zero, beq_else.18110
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 2
	fsw	f0, 0(t0)	! block 2
	jal	zero, beq_cont.18111
beq_else.18110:
	la	tmp, l.12877
	flw	f0, 0(tmp)	! block 3
	finv	f2, f1	! block 3
	fmul	f0, f0, f2	! block 3
	fsw	f0, 0(t0)	! block 3
	lw	t1, 16(s0)	! block 3
	flw	f0, 0(t1)	! block 3
	finv	f2, f1	! block 3
	fmul	f0, f0, f2	! block 3
	fneg	f0, f0	! block 3
	fsw	f0, 4(t0)	! block 3
	lw	t1, 16(s0)	! block 3
	flw	f0, 4(t1)	! block 3
	finv	f2, f1	! block 3
	fmul	f0, f0, f2	! block 3
	fneg	f0, f0	! block 3
	fsw	f0, 8(t0)	! block 3
	lw	t1, 16(s0)	! block 3
	flw	f0, 8(t1)	! block 3
	finv	f1, f1	! block 3
	fmul	f0, f0, f1	! block 3
	fneg	f0, f0	! block 3
	fsw	f0, 12(t0)	! block 3
beq_cont.18111:
	lw	s0, -4(sp)	! block 4
	lw	s1, -8(sp)	! block 4
	ret
setup_second_table.2768:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	mv	s0, t0	! block 1
	mv	s1, t1	! block 1
	li	t0, 5	! block 1
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	sw	t0, -12(sp)	! block 1
	flw	f0, 0(s0)	! block 1
	flw	f1, 4(s0)	! block 1
	flw	f2, 8(s0)	! block 1
	mv	t0, s1	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, quadratic.2699	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	flw	f1, 0(s0)	! block 1
	lw	t0, 16(s1)	! block 1
	flw	f2, 0(t0)	! block 1
	fmul	f1, f1, f2	! block 1
	fneg	f3, f1	! block 1
	flw	f1, 4(s0)	! block 1
	lw	t0, 16(s1)	! block 1
	flw	f2, 4(t0)	! block 1
	fmul	f1, f1, f2	! block 1
	fneg	f4, f1	! block 1
	flw	f1, 8(s0)	! block 1
	lw	t0, 16(s1)	! block 1
	flw	f2, 8(t0)	! block 1
	fmul	f1, f1, f2	! block 1
	fneg	f5, f1	! block 1
	lw	t0, -12(sp)	! block 1
	fsw	f0, 0(t0)	! block 1
	lw	t0, 12(s1)	! block 1
	bne	t0, zero, beq_else.18112
	lw	t0, -12(sp)	! block 2
	fsw	f3, 4(t0)	! block 2
	lw	t0, -12(sp)	! block 2
	fsw	f4, 8(t0)	! block 2
	lw	t0, -12(sp)	! block 2
	fsw	f5, 12(t0)	! block 2
	jal	zero, beq_cont.18113
beq_else.18112:
	flw	f1, 8(s0)	! block 3
	lw	t0, 36(s1)	! block 3
	flw	f2, 4(t0)	! block 3
	fmul	f1, f1, f2	! block 3
	flw	f2, 4(s0)	! block 3
	lw	t0, 36(s1)	! block 3
	flw	f6, 8(t0)	! block 3
	fmul	f2, f2, f6	! block 3
	fadd	f1, f1, f2	! block 3
	fhalf	f1, f1	! block 3
	fsub	f1, f3, f1	! block 3
	lw	t0, -12(sp)	! block 3
	fsw	f1, 4(t0)	! block 3
	flw	f1, 8(s0)	! block 3
	lw	t0, 36(s1)	! block 3
	flw	f2, 0(t0)	! block 3
	fmul	f1, f1, f2	! block 3
	flw	f2, 0(s0)	! block 3
	lw	t0, 36(s1)	! block 3
	flw	f3, 8(t0)	! block 3
	fmul	f2, f2, f3	! block 3
	fadd	f1, f1, f2	! block 3
	fhalf	f1, f1	! block 3
	fsub	f1, f4, f1	! block 3
	lw	t0, -12(sp)	! block 3
	fsw	f1, 8(t0)	! block 3
	flw	f1, 4(s0)	! block 3
	lw	t0, 36(s1)	! block 3
	flw	f2, 0(t0)	! block 3
	fmul	f1, f1, f2	! block 3
	flw	f2, 0(s0)	! block 3
	lw	t0, 36(s1)	! block 3
	flw	f3, 4(t0)	! block 3
	fmul	f2, f2, f3	! block 3
	fadd	f1, f1, f2	! block 3
	fhalf	f1, f1	! block 3
	fsub	f1, f5, f1	! block 3
	lw	t0, -12(sp)	! block 3
	fsw	f1, 12(t0)	! block 3
beq_cont.18113:
	fiszero	t0, f0	! block 4
	bne	t0, zero, beq_else.18114
	la	tmp, l.12792
	flw	f1, 0(tmp)	! block 5
	finv	f0, f0	! block 5
	fmul	f0, f1, f0	! block 5
	lw	t0, -12(sp)	! block 5
	fsw	f0, 16(t0)	! block 5
	jal	zero, beq_cont.18115
beq_else.18114:
beq_cont.18115:
	lw	s0, -4(sp)	! block 7
	lw	s1, -8(sp)	! block 7
	lw	t0, -12(sp)	! block 7
	ret
setup_startp_constants.2776:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	lw	t2, 4(t6)	! block 1
	sw	t2, -16(sp)	! block 1
	mv	s1, t0	! block 1
	mv	s2, t1	! block 1
loop.13245:
	blt	s2, zero, bge_else.18116
	slli	t1, s2, 2	! block 3
	lw	t0, -16(sp)	! block 3
	add	t0, t0, t1	! block 3
	lw	t0, 0(t0)	! block 3
	lw	s0, 40(t0)	! block 3
	lw	t1, 4(t0)	! block 3
	sw	t1, -20(sp)	! block 3
	flw	f0, 0(s1)	! block 3
	lw	t1, 20(t0)	! block 3
	flw	f1, 0(t1)	! block 3
	fsub	f0, f0, f1	! block 3
	fsw	f0, 0(s0)	! block 3
	flw	f0, 4(s1)	! block 3
	lw	t1, 20(t0)	! block 3
	flw	f1, 4(t1)	! block 3
	fsub	f0, f0, f1	! block 3
	fsw	f0, 4(s0)	! block 3
	flw	f0, 8(s1)	! block 3
	lw	t1, 20(t0)	! block 3
	flw	f1, 8(t1)	! block 3
	fsub	f0, f0, f1	! block 3
	fsw	f0, 8(s0)	! block 3
	li	t2, 2	! block 3
	lw	t1, -20(sp)	! block 3
	bne	t1, t2, beq_else.18117
	lw	t0, 16(t0)	! block 5
	flw	f0, 0(s0)	! block 5
	flw	f1, 4(s0)	! block 5
	flw	f3, 8(s0)	! block 5
	flw	f2, 0(t0)	! block 5
	fmul	f0, f0, f2	! block 5
	flw	f2, 4(t0)	! block 5
	fmul	f1, f1, f2	! block 5
	fadd	f0, f0, f1	! block 5
	flw	f1, 8(t0)	! block 5
	fmul	f1, f3, f1	! block 5
	fadd	f0, f0, f1	! block 5
	fsw	f0, 12(s0)	! block 5
	jal	zero, beq_cont.18118
beq_else.18117:
	lw	t1, -20(sp)	! block 6
	blt	t2, t1, bge_else.18119
	jal	zero, bge_cont.18120
bge_else.18119:
	flw	f0, 0(s0)	! block 8
	flw	f1, 4(s0)	! block 8
	flw	f2, 8(s0)	! block 8
	subi	sp, sp, 24	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, quadratic.2699	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 24	! block 8
	li	t0, 3	! block 8
	lw	t1, -20(sp)	! block 8
	bne	t1, t0, beq_else.18121
	la	tmp, l.12792
	flw	f1, 0(tmp)	! block 9
	fsub	f0, f0, f1	! block 9
	jal	zero, beq_cont.18122
beq_else.18121:
beq_cont.18122:
	fsw	f0, 12(s0)	! block 11
bge_cont.18120:
beq_cont.18118:
	subi	t0, s2, 1	! block 13
	mv	t1, s1	! block 13
	mv	s1, t1	! block 13
	mv	s2, t0	! block 13
	beq zero, zero, 	loop.13245
bge_else.18116:
	lw	s0, -4(sp)	! block 4
	lw	s1, -8(sp)	! block 4
	lw	s2, -12(sp)	! block 4
	ret
is_outside.2796:
	sw	s0, -4(sp)	! block 1
	mv	s0, t0	! block 1
	lw	t0, 20(s0)	! block 1
	flw	f3, 0(t0)	! block 1
	fsub	f0, f0, f3	! block 1
	lw	t0, 20(s0)	! block 1
	li	t2, 1	! block 1
	flw	f3, 4(t0)	! block 1
	fsub	f1, f1, f3	! block 1
	lw	t0, 20(s0)	! block 1
	li	t1, 2	! block 1
	flw	f3, 8(t0)	! block 1
	fsub	f2, f2, f3	! block 1
	lw	t0, 4(s0)	! block 1
	bne	t0, t2, beq_else.18123
	fabs	f0, f0	! block 2
	lw	t0, 16(s0)	! block 2
	flw	f3, 0(t0)	! block 2
	fless	t0, f0, f3	! block 2
	bne	t0, zero, beq_else.18124
	li	t0, 0	! block 4
	jal	zero, beq_cont.18125
beq_else.18124:
	fabs	f0, f1	! block 5
	lw	t0, 16(s0)	! block 5
	flw	f1, 4(t0)	! block 5
	fless	t0, f0, f1	! block 5
	bne	t0, zero, beq_else.18126
	li	t0, 0	! block 6
	jal	zero, beq_cont.18127
beq_else.18126:
	fabs	f0, f2	! block 7
	lw	t0, 16(s0)	! block 7
	flw	f1, 8(t0)	! block 7
	fless	t0, f0, f1	! block 7
beq_cont.18127:
beq_cont.18125:
	bne	t0, zero, beq_else.18128
	lw	t0, 24(s0)	! block 10
	lw	s0, -4(sp)	! block 10
	xori	t0, t0, 1	! block 10
	ret
beq_else.18128:
	lw	t0, 24(s0)	! block 11
	lw	s0, -4(sp)	! block 11
	ret
beq_else.18123:
	bne	t0, t1, beq_else.18129
	lw	t0, 16(s0)	! block 12
	flw	f3, 0(t0)	! block 12
	fmul	f0, f3, f0	! block 12
	flw	f3, 4(t0)	! block 12
	fmul	f1, f3, f1	! block 12
	fadd	f0, f0, f1	! block 12
	flw	f1, 8(t0)	! block 12
	fmul	f1, f1, f2	! block 12
	fadd	f0, f0, f1	! block 12
	lw	t1, 24(s0)	! block 12
	fisneg	t0, f0	! block 12
	xor	t0, t1, t0	! block 12
	lw	s0, -4(sp)	! block 12
	xori	t0, t0, 1	! block 12
	ret
beq_else.18129:
	mv	t0, s0	! block 13
	subi	sp, sp, 8	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, quadratic.2699	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 8	! block 13
	lw	t1, 4(s0)	! block 13
	li	t0, 3	! block 13
	bne	t1, t0, beq_else.18130
	la	tmp, l.12792
	flw	f1, 0(tmp)	! block 14
	fsub	f0, f0, f1	! block 14
	jal	zero, beq_cont.18131
beq_else.18130:
beq_cont.18131:
	lw	t1, 24(s0)	! block 16
	fisneg	t0, f0	! block 16
	xor	t0, t1, t0	! block 16
	lw	s0, -4(sp)	! block 16
	xori	t0, t0, 1	! block 16
	ret
shadow_check_and_group.2807:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	fsw	f8, -16(sp)	! block 1
	fsw	f9, -20(sp)	! block 1
	fsw	f10, -24(sp)	! block 1
	lw	t2, 32(t6)	! block 1
	sw	t2, -28(sp)	! block 1
	lw	t2, 28(t6)	! block 1
	sw	t2, -32(sp)	! block 1
	lw	t2, 24(t6)	! block 1
	sw	t2, -36(sp)	! block 1
	lw	t2, 20(t6)	! block 1
	sw	t2, -40(sp)	! block 1
	lw	t2, 16(t6)	! block 1
	sw	t2, -44(sp)	! block 1
	lw	t2, 12(t6)	! block 1
	sw	t2, -48(sp)	! block 1
	lw	s0, 8(t6)	! block 1
	lw	t2, 4(t6)	! block 1
	sw	t2, -52(sp)	! block 1
	sw	t0, -56(sp)	! block 1
	mv	s1, t1	! block 1
loop.13278:
	lw	t0, -56(sp)	! block 2
	slli	t0, t0, 2	! block 2
	add	t0, s1, t0	! block 2
	lw	s2, 0(t0)	! block 2
	li	t0, -1	! block 2
	bne	s2, t0, beq_else.18132
	lw	s0, -4(sp)	! block 3
	lw	s1, -8(sp)	! block 3
	lw	s2, -12(sp)	! block 3
	flw	f8, -16(sp)	! block 3
	flw	f9, -20(sp)	! block 3
	flw	f10, -24(sp)	! block 3
	li	t0, 0	! block 3
	ret
beq_else.18132:
	slli	t1, s2, 2	! block 4
	lw	t0, -44(sp)	! block 4
	add	t0, t0, t1	! block 4
	lw	t0, 0(t0)	! block 4
	flw	f0, 0(s0)	! block 4
	lw	t1, 20(t0)	! block 4
	flw	f1, 0(t1)	! block 4
	fsub	f0, f0, f1	! block 4
	li	t4, 1	! block 4
	flw	f1, 4(s0)	! block 4
	lw	t1, 20(t0)	! block 4
	flw	f2, 4(t1)	! block 4
	fsub	f1, f1, f2	! block 4
	li	t3, 2	! block 4
	flw	f2, 8(s0)	! block 4
	lw	t1, 20(t0)	! block 4
	flw	f3, 8(t1)	! block 4
	fsub	f2, f2, f3	! block 4
	slli	t2, s2, 2	! block 4
	lw	t1, -52(sp)	! block 4
	add	t1, t1, t2	! block 4
	lw	t2, 0(t1)	! block 4
	lw	t1, 4(t0)	! block 4
	bne	t1, t4, beq_else.18133
	lw	t6, -36(sp)	! block 5
	lw	t1, -28(sp)	! block 5
	subi	sp, sp, 64	! block 5
	sw	ra, 0(sp)	! block 5
	lw	tmp, 0(t6)	! block 5
	jalr	ra, tmp, 0	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 64	! block 5
	jal	zero, beq_cont.18134
beq_else.18133:
	bne	t1, t3, beq_else.18135
	flw	f3, 0(t2)	! block 7
	fisneg	t0, f3	! block 7
	bne	t0, zero, beq_else.18137
	li	t0, 0	! block 9
	jal	zero, beq_cont.18138
beq_else.18137:
	flw	f3, 4(t2)	! block 10
	fmul	f0, f3, f0	! block 10
	flw	f3, 8(t2)	! block 10
	fmul	f1, f3, f1	! block 10
	fadd	f0, f0, f1	! block 10
	flw	f1, 12(t2)	! block 10
	fmul	f1, f1, f2	! block 10
	fadd	f0, f0, f1	! block 10
	lw	t0, -40(sp)	! block 10
	fsw	f0, 0(t0)	! block 10
	li	t0, 1	! block 10
beq_cont.18138:
	jal	zero, beq_cont.18136
beq_else.18135:
	lw	t6, -32(sp)	! block 8
	mv	t1, t2	! block 8
	subi	sp, sp, 64	! block 8
	sw	ra, 0(sp)	! block 8
	lw	tmp, 0(t6)	! block 8
	jalr	ra, tmp, 0	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 64	! block 8
beq_cont.18136:
beq_cont.18134:
	lw	t1, -40(sp)	! block 13
	flw	f1, 0(t1)	! block 13
	bne	t0, zero, beq_else.18139
	li	t0, 0	! block 14
	jal	zero, beq_cont.18140
beq_else.18139:
	la	tmp, l.13294
	flw	f0, 0(tmp)	! block 15
	fless	t0, f1, f0	! block 15
beq_cont.18140:
	bne	t0, zero, beq_else.18141
	slli	t1, s2, 2	! block 17
	lw	t0, -44(sp)	! block 17
	add	t0, t0, t1	! block 17
	lw	t0, 0(t0)	! block 17
	lw	t0, 24(t0)	! block 17
	bne	t0, zero, beq_else.18142
	lw	s0, -4(sp)	! block 19
	lw	s1, -8(sp)	! block 19
	lw	s2, -12(sp)	! block 19
	flw	f8, -16(sp)	! block 19
	flw	f9, -20(sp)	! block 19
	flw	f10, -24(sp)	! block 19
	li	t0, 0	! block 19
	ret
beq_else.18142:
	lw	t0, -56(sp)	! block 20
	addi	t1, t0, 1	! block 20
	mv	t0, s1	! block 20
	sw	t1, -56(sp)	! block 20
	mv	s1, t0	! block 20
	beq zero, zero, 	loop.13278
beq_else.18141:
	la	tmp, l.13295
	flw	f0, 0(tmp)	! block 18
	fadd	f2, f0, f1	! block 18
	lw	t0, -48(sp)	! block 18
	flw	f0, 0(t0)	! block 18
	fmul	f0, f0, f2	! block 18
	flw	f1, 0(s0)	! block 18
	fadd	f10, f0, f1	! block 18
	lw	t0, -48(sp)	! block 18
	flw	f0, 4(t0)	! block 18
	fmul	f0, f0, f2	! block 18
	flw	f1, 4(s0)	! block 18
	fadd	f9, f0, f1	! block 18
	lw	t0, -48(sp)	! block 18
	flw	f0, 8(t0)	! block 18
	fmul	f0, f0, f2	! block 18
	flw	f1, 8(s0)	! block 18
	fadd	f8, f0, f1	! block 18
	li	s2, 0	! block 18
	sw	s1, -60(sp)	! block 18
loop.13302:
	slli	t1, s2, 2	! block 21
	lw	t0, -60(sp)	! block 21
	add	t0, t0, t1	! block 21
	lw	t1, 0(t0)	! block 21
	li	t0, -1	! block 21
	bne	t1, t0, beq_else.18143
	li	t0, 1	! block 22
	jal	zero, beq_cont.18144
beq_else.18143:
	slli	t1, t1, 2	! block 23
	lw	t0, -44(sp)	! block 23
	add	t0, t0, t1	! block 23
	lw	t0, 0(t0)	! block 23
	fmv	f0, f10	! block 23
	fmv	f1, f9	! block 23
	fmv	f2, f8	! block 23
	subi	sp, sp, 64	! block 23
	sw	ra, 0(sp)	! block 23
	jal	ra, is_outside.2796	! block 23
	lw	ra, 0(sp)	! block 23
	addi	sp, sp, 64	! block 23
	bne	t0, zero, beq_else.18145
	addi	t0, s2, 1	! block 24
	lw	t1, -60(sp)	! block 24
	mv	s2, t0	! block 24
	sw	t1, -60(sp)	! block 24
	beq zero, zero, 	loop.13302
	jal	zero, beq_cont.18146
beq_else.18145:
	li	t0, 0	! block 25
beq_cont.18146:
beq_cont.18144:
	bne	t0, zero, beq_else.18147
	lw	t0, -56(sp)	! block 29
	addi	t1, t0, 1	! block 29
	mv	t0, s1	! block 29
	sw	t1, -56(sp)	! block 29
	mv	s1, t0	! block 29
	beq zero, zero, 	loop.13278
beq_else.18147:
	lw	s0, -4(sp)	! block 30
	lw	s1, -8(sp)	! block 30
	lw	s2, -12(sp)	! block 30
	flw	f8, -16(sp)	! block 30
	flw	f9, -20(sp)	! block 30
	flw	f10, -24(sp)	! block 30
	li	t0, 1	! block 30
	ret
shadow_check_one_or_matrix.2813:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	lw	t2, 36(t6)	! block 1
	sw	t2, -16(sp)	! block 1
	lw	t2, 32(t6)	! block 1
	sw	t2, -20(sp)	! block 1
	lw	t2, 28(t6)	! block 1
	sw	t2, -24(sp)	! block 1
	lw	t2, 24(t6)	! block 1
	sw	t2, -28(sp)	! block 1
	lw	t2, 20(t6)	! block 1
	sw	t2, -32(sp)	! block 1
	lw	t2, 16(t6)	! block 1
	sw	t2, -36(sp)	! block 1
	lw	t2, 12(t6)	! block 1
	sw	t2, -40(sp)	! block 1
	lw	t2, 8(t6)	! block 1
	sw	t2, -44(sp)	! block 1
	lw	t2, 4(t6)	! block 1
	sw	t2, -48(sp)	! block 1
	mv	s1, t0	! block 1
	mv	s0, t1	! block 1
loop.13315:
	slli	t0, s1, 2	! block 2
	add	t0, s0, t0	! block 2
	lw	t0, 0(t0)	! block 2
	sw	t0, -52(sp)	! block 2
	lw	t0, -52(sp)	! block 2
	lw	t2, 0(t0)	! block 2
	li	t0, -1	! block 2
	bne	t2, t0, beq_else.18148
	lw	s0, -4(sp)	! block 3
	lw	s1, -8(sp)	! block 3
	lw	s2, -12(sp)	! block 3
	li	t0, 0	! block 3
	ret
beq_else.18148:
	li	t0, 99	! block 4
	bne	t2, t0, beq_else.18149
	li	t0, 1	! block 5
	jal	zero, beq_cont.18150
beq_else.18149:
	slli	t1, t2, 2	! block 6
	lw	t0, -36(sp)	! block 6
	add	t0, t0, t1	! block 6
	lw	t0, 0(t0)	! block 6
	lw	t1, -40(sp)	! block 6
	flw	f0, 0(t1)	! block 6
	lw	t1, 20(t0)	! block 6
	flw	f1, 0(t1)	! block 6
	fsub	f0, f0, f1	! block 6
	li	t4, 1	! block 6
	lw	t1, -40(sp)	! block 6
	flw	f1, 4(t1)	! block 6
	lw	t1, 20(t0)	! block 6
	flw	f2, 4(t1)	! block 6
	fsub	f1, f1, f2	! block 6
	li	t3, 2	! block 6
	lw	t1, -40(sp)	! block 6
	flw	f2, 8(t1)	! block 6
	lw	t1, 20(t0)	! block 6
	flw	f3, 8(t1)	! block 6
	fsub	f2, f2, f3	! block 6
	slli	t2, t2, 2	! block 6
	lw	t1, -44(sp)	! block 6
	add	t1, t1, t2	! block 6
	lw	t2, 0(t1)	! block 6
	lw	t1, 4(t0)	! block 6
	bne	t1, t4, beq_else.18151
	lw	t6, -24(sp)	! block 7
	lw	t1, -16(sp)	! block 7
	subi	sp, sp, 56	! block 7
	sw	ra, 0(sp)	! block 7
	lw	tmp, 0(t6)	! block 7
	jalr	ra, tmp, 0	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 56	! block 7
	jal	zero, beq_cont.18152
beq_else.18151:
	bne	t1, t3, beq_else.18153
	flw	f3, 0(t2)	! block 9
	fisneg	t0, f3	! block 9
	bne	t0, zero, beq_else.18155
	li	t0, 0	! block 11
	jal	zero, beq_cont.18156
beq_else.18155:
	flw	f3, 4(t2)	! block 12
	fmul	f0, f3, f0	! block 12
	flw	f3, 8(t2)	! block 12
	fmul	f1, f3, f1	! block 12
	fadd	f0, f0, f1	! block 12
	flw	f1, 12(t2)	! block 12
	fmul	f1, f1, f2	! block 12
	fadd	f0, f0, f1	! block 12
	lw	t0, -28(sp)	! block 12
	fsw	f0, 0(t0)	! block 12
	li	t0, 1	! block 12
beq_cont.18156:
	jal	zero, beq_cont.18154
beq_else.18153:
	lw	t6, -20(sp)	! block 10
	mv	t1, t2	! block 10
	subi	sp, sp, 56	! block 10
	sw	ra, 0(sp)	! block 10
	lw	tmp, 0(t6)	! block 10
	jalr	ra, tmp, 0	! block 10
	lw	ra, 0(sp)	! block 10
	addi	sp, sp, 56	! block 10
beq_cont.18154:
beq_cont.18152:
	bne	t0, zero, beq_else.18157
	li	t0, 0	! block 16
	jal	zero, beq_cont.18158
beq_else.18157:
	lw	t0, -28(sp)	! block 17
	flw	f0, 0(t0)	! block 17
	la	tmp, l.13332
	flw	f1, 0(tmp)	! block 17
	fless	t0, f0, f1	! block 17
	li	t1, 0	! block 17
	sw	t1, -56(sp)	! block 17
	bne	t0, zero, beq_else.18159
	li	t0, 0	! block 18
	jal	zero, beq_cont.18160
beq_else.18159:
	li	t0, 1	! block 19
	sw	t0, -60(sp)	! block 19
	lw	s2, -52(sp)	! block 19
loop.13333:
	lw	t0, -60(sp)	! block 20
	slli	t0, t0, 2	! block 20
	add	t0, s2, t0	! block 20
	lw	t1, 0(t0)	! block 20
	li	t0, -1	! block 20
	bne	t1, t0, beq_else.18161
	li	t0, 0	! block 21
	jal	zero, beq_cont.18162
beq_else.18161:
	slli	t1, t1, 2	! block 22
	lw	t0, -48(sp)	! block 22
	add	t0, t0, t1	! block 22
	lw	t1, 0(t0)	! block 22
	lw	t6, -32(sp)	! block 22
	lw	t0, -56(sp)	! block 22
	subi	sp, sp, 64	! block 22
	sw	ra, 0(sp)	! block 22
	lw	tmp, 0(t6)	! block 22
	jalr	ra, tmp, 0	! block 22
	lw	ra, 0(sp)	! block 22
	addi	sp, sp, 64	! block 22
	bne	t0, zero, beq_else.18163
	lw	t0, -60(sp)	! block 23
	addi	t1, t0, 1	! block 23
	mv	t0, s2	! block 23
	sw	t1, -60(sp)	! block 23
	mv	s2, t0	! block 23
	beq zero, zero, 	loop.13333
	jal	zero, beq_cont.18164
beq_else.18163:
	li	t0, 1	! block 24
beq_cont.18164:
beq_cont.18162:
	bne	t0, zero, beq_else.18165
	li	t0, 0	! block 28
	jal	zero, beq_cont.18166
beq_else.18165:
	li	t0, 1	! block 29
beq_cont.18166:
beq_cont.18160:
beq_cont.18158:
beq_cont.18150:
	li	t1, 0	! block 33
	sw	t1, -64(sp)	! block 33
	bne	t0, zero, beq_else.18167
	addi	t1, s1, 1	! block 34
	mv	t0, s0	! block 34
	mv	s1, t1	! block 34
	mv	s0, t0	! block 34
	beq zero, zero, 	loop.13315
beq_else.18167:
	li	t0, 1	! block 35
	sw	t0, -68(sp)	! block 35
	lw	s2, -52(sp)	! block 35
loop.13338:
	lw	t0, -68(sp)	! block 36
	slli	t0, t0, 2	! block 36
	add	t0, s2, t0	! block 36
	lw	t1, 0(t0)	! block 36
	li	t0, -1	! block 36
	bne	t1, t0, beq_else.18168
	li	t0, 0	! block 37
	jal	zero, beq_cont.18169
beq_else.18168:
	slli	t1, t1, 2	! block 38
	lw	t0, -48(sp)	! block 38
	add	t0, t0, t1	! block 38
	lw	t1, 0(t0)	! block 38
	lw	t6, -32(sp)	! block 38
	lw	t0, -64(sp)	! block 38
	subi	sp, sp, 72	! block 38
	sw	ra, 0(sp)	! block 38
	lw	tmp, 0(t6)	! block 38
	jalr	ra, tmp, 0	! block 38
	lw	ra, 0(sp)	! block 38
	addi	sp, sp, 72	! block 38
	bne	t0, zero, beq_else.18170
	lw	t0, -68(sp)	! block 39
	addi	t1, t0, 1	! block 39
	mv	t0, s2	! block 39
	sw	t1, -68(sp)	! block 39
	mv	s2, t0	! block 39
	beq zero, zero, 	loop.13338
	jal	zero, beq_cont.18171
beq_else.18170:
	li	t0, 1	! block 40
beq_cont.18171:
beq_cont.18169:
	bne	t0, zero, beq_else.18172
	addi	t1, s1, 1	! block 44
	mv	t0, s0	! block 44
	mv	s1, t1	! block 44
	mv	s0, t0	! block 44
	beq zero, zero, 	loop.13315
beq_else.18172:
	lw	s0, -4(sp)	! block 45
	lw	s1, -8(sp)	! block 45
	lw	s2, -12(sp)	! block 45
	li	t0, 1	! block 45
	ret
solve_each_element.2816:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	fsw	f8, -16(sp)	! block 1
	fsw	f9, -20(sp)	! block 1
	fsw	f10, -24(sp)	! block 1
	fsw	f11, -28(sp)	! block 1
	fsw	f12, -32(sp)	! block 1
	fsw	f13, -36(sp)	! block 1
	fsw	f14, -40(sp)	! block 1
	lw	t3, 40(t6)	! block 1
	sw	t3, -44(sp)	! block 1
	lw	s2, 36(t6)	! block 1
	lw	t3, 32(t6)	! block 1
	sw	t3, -48(sp)	! block 1
	lw	t3, 28(t6)	! block 1
	sw	t3, -52(sp)	! block 1
	lw	t3, 24(t6)	! block 1
	sw	t3, -56(sp)	! block 1
	lw	t3, 20(t6)	! block 1
	sw	t3, -60(sp)	! block 1
	lw	t3, 16(t6)	! block 1
	sw	t3, -64(sp)	! block 1
	lw	t3, 12(t6)	! block 1
	sw	t3, -68(sp)	! block 1
	lw	t3, 8(t6)	! block 1
	sw	t3, -72(sp)	! block 1
	lw	t3, 4(t6)	! block 1
	sw	t3, -76(sp)	! block 1
	sw	t0, -80(sp)	! block 1
	sw	t1, -84(sp)	! block 1
	mv	s0, t2	! block 1
loop.13347:
	lw	t0, -80(sp)	! block 2
	slli	t1, t0, 2	! block 2
	lw	t0, -84(sp)	! block 2
	add	t0, t0, t1	! block 2
	lw	t0, 0(t0)	! block 2
	sw	t0, -88(sp)	! block 2
	li	t0, -1	! block 2
	lw	t1, -88(sp)	! block 2
	bne	t1, t0, beq_else.18173
	lw	s0, -4(sp)	! block 3
	lw	s1, -8(sp)	! block 3
	lw	s2, -12(sp)	! block 3
	flw	f8, -16(sp)	! block 3
	flw	f9, -20(sp)	! block 3
	flw	f10, -24(sp)	! block 3
	flw	f11, -28(sp)	! block 3
	flw	f12, -32(sp)	! block 3
	flw	f13, -36(sp)	! block 3
	flw	f14, -40(sp)	! block 3
	ret
beq_else.18173:
	lw	t0, -88(sp)	! block 4
	slli	t1, t0, 2	! block 4
	lw	t0, -64(sp)	! block 4
	add	t0, t0, t1	! block 4
	lw	s1, 0(t0)	! block 4
	li	t2, 0	! block 4
	flw	f0, 0(s2)	! block 4
	lw	t0, 20(s1)	! block 4
	flw	f1, 0(t0)	! block 4
	fsub	f10, f0, f1	! block 4
	li	t3, 1	! block 4
	flw	f0, 4(s2)	! block 4
	lw	t0, 20(s1)	! block 4
	flw	f1, 4(t0)	! block 4
	fsub	f9, f0, f1	! block 4
	li	t4, 2	! block 4
	flw	f0, 8(s2)	! block 4
	lw	t0, 20(s1)	! block 4
	flw	f1, 8(t0)	! block 4
	fsub	f8, f0, f1	! block 4
	lw	t0, 4(s1)	! block 4
	bne	t0, t3, beq_else.18174
	lw	t6, -56(sp)	! block 5
	mv	t0, s1	! block 5
	mv	t1, s0	! block 5
	fmv	f0, f10	! block 5
	fmv	f1, f9	! block 5
	fmv	f2, f8	! block 5
	subi	sp, sp, 96	! block 5
	sw	ra, 0(sp)	! block 5
	lw	tmp, 0(t6)	! block 5
	jalr	ra, tmp, 0	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 96	! block 5
	li	t4, 0	! block 5
	bne	t0, zero, beq_else.18176
	li	t2, 1	! block 7
	li	t3, 2	! block 7
	lw	t6, -56(sp)	! block 7
	mv	t0, s1	! block 7
	mv	t1, s0	! block 7
	fmv	f0, f9	! block 7
	fmv	f1, f8	! block 7
	fmv	f2, f10	! block 7
	subi	sp, sp, 96	! block 7
	sw	ra, 0(sp)	! block 7
	lw	tmp, 0(t6)	! block 7
	jalr	ra, tmp, 0	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 96	! block 7
	li	t3, 0	! block 7
	bne	t0, zero, beq_else.18178
	li	t2, 2	! block 9
	li	t4, 1	! block 9
	lw	t6, -56(sp)	! block 9
	mv	t0, s1	! block 9
	mv	t1, s0	! block 9
	fmv	f0, f8	! block 9
	fmv	f1, f10	! block 9
	fmv	f2, f9	! block 9
	subi	sp, sp, 96	! block 9
	sw	ra, 0(sp)	! block 9
	lw	tmp, 0(t6)	! block 9
	jalr	ra, tmp, 0	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 96	! block 9
	bne	t0, zero, beq_else.18180
	li	s1, 0	! block 11
	jal	zero, beq_cont.18181
beq_else.18180:
	li	s1, 3	! block 12
beq_cont.18181:
	jal	zero, beq_cont.18179
beq_else.18178:
	li	s1, 2	! block 10
beq_cont.18179:
	jal	zero, beq_cont.18177
beq_else.18176:
	li	s1, 1	! block 8
beq_cont.18177:
	jal	zero, beq_cont.18175
beq_else.18174:
	bne	t0, t4, beq_else.18182
	lw	t6, -48(sp)	! block 16
	mv	t0, s1	! block 16
	mv	t1, s0	! block 16
	fmv	f0, f10	! block 16
	fmv	f1, f9	! block 16
	fmv	f2, f8	! block 16
	subi	sp, sp, 96	! block 16
	sw	ra, 0(sp)	! block 16
	lw	tmp, 0(t6)	! block 16
	jalr	ra, tmp, 0	! block 16
	lw	ra, 0(sp)	! block 16
	addi	sp, sp, 96	! block 16
	mv	s1, t0	! block 16
	jal	zero, beq_cont.18183
beq_else.18182:
	lw	t6, -52(sp)	! block 17
	mv	t0, s1	! block 17
	mv	t1, s0	! block 17
	fmv	f0, f10	! block 17
	fmv	f1, f9	! block 17
	fmv	f2, f8	! block 17
	subi	sp, sp, 96	! block 17
	sw	ra, 0(sp)	! block 17
	lw	tmp, 0(t6)	! block 17
	jalr	ra, tmp, 0	! block 17
	lw	ra, 0(sp)	! block 17
	addi	sp, sp, 96	! block 17
	mv	s1, t0	! block 17
beq_cont.18183:
beq_cont.18175:
	bne	s1, zero, beq_else.18184
	lw	t0, -88(sp)	! block 20
	slli	t1, t0, 2	! block 20
	lw	t0, -64(sp)	! block 20
	add	t0, t0, t1	! block 20
	lw	t0, 0(t0)	! block 20
	lw	t0, 24(t0)	! block 20
	bne	t0, zero, beq_else.18185
	lw	s0, -4(sp)	! block 22
	lw	s1, -8(sp)	! block 22
	lw	s2, -12(sp)	! block 22
	flw	f8, -16(sp)	! block 22
	flw	f9, -20(sp)	! block 22
	flw	f10, -24(sp)	! block 22
	flw	f11, -28(sp)	! block 22
	flw	f12, -32(sp)	! block 22
	flw	f13, -36(sp)	! block 22
	flw	f14, -40(sp)	! block 22
	ret
beq_else.18185:
	lw	t0, -80(sp)	! block 23
	addi	t1, t0, 1	! block 23
	lw	t2, -84(sp)	! block 23
	mv	t0, s0	! block 23
	sw	t1, -80(sp)	! block 23
	sw	t2, -84(sp)	! block 23
	mv	s0, t0	! block 23
	beq zero, zero, 	loop.13347
beq_else.18184:
	lw	t0, -60(sp)	! block 21
	flw	f1, 0(t0)	! block 21
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 21
	fless	t0, f0, f1	! block 21
	bne	t0, zero, beq_else.18186
	jal	zero, beq_cont.18187
beq_else.18186:
	lw	t0, -44(sp)	! block 25
	flw	f0, 0(t0)	! block 25
	fless	t0, f1, f0	! block 25
	bne	t0, zero, beq_else.18188
	jal	zero, beq_cont.18189
beq_else.18188:
	la	tmp, l.13295
	flw	f0, 0(tmp)	! block 27
	fadd	f14, f0, f1	! block 27
	flw	f0, 0(s0)	! block 27
	fmul	f0, f0, f14	! block 27
	flw	f1, 0(s2)	! block 27
	fadd	f11, f0, f1	! block 27
	flw	f0, 4(s0)	! block 27
	fmul	f0, f0, f14	! block 27
	flw	f1, 4(s2)	! block 27
	fadd	f12, f0, f1	! block 27
	flw	f0, 8(s0)	! block 27
	fmul	f0, f0, f14	! block 27
	flw	f1, 8(s2)	! block 27
	fadd	f13, f0, f1	! block 27
	li	t0, 0	! block 27
	sw	t0, -92(sp)	! block 27
	lw	t0, -84(sp)	! block 27
	sw	t0, -96(sp)	! block 27
	fmv	f10, f11	! block 27
	fmv	f9, f12	! block 27
	fmv	f8, f13	! block 27
loop.13364:
	lw	t0, -92(sp)	! block 28
	slli	t1, t0, 2	! block 28
	lw	t0, -96(sp)	! block 28
	add	t0, t0, t1	! block 28
	lw	t1, 0(t0)	! block 28
	li	t0, -1	! block 28
	bne	t1, t0, beq_else.18190
	li	t0, 1	! block 29
	jal	zero, beq_cont.18191
beq_else.18190:
	slli	t1, t1, 2	! block 30
	lw	t0, -64(sp)	! block 30
	add	t0, t0, t1	! block 30
	lw	t0, 0(t0)	! block 30
	fmv	f0, f10	! block 30
	fmv	f1, f9	! block 30
	fmv	f2, f8	! block 30
	subi	sp, sp, 104	! block 30
	sw	ra, 0(sp)	! block 30
	jal	ra, is_outside.2796	! block 30
	lw	ra, 0(sp)	! block 30
	addi	sp, sp, 104	! block 30
	bne	t0, zero, beq_else.18192
	lw	t0, -92(sp)	! block 31
	addi	t0, t0, 1	! block 31
	lw	t1, -96(sp)	! block 31
	sw	t0, -92(sp)	! block 31
	sw	t1, -96(sp)	! block 31
	beq zero, zero, 	loop.13364
	jal	zero, beq_cont.18193
beq_else.18192:
	li	t0, 0	! block 32
beq_cont.18193:
beq_cont.18191:
	bne	t0, zero, beq_else.18194
	jal	zero, beq_cont.18195
beq_else.18194:
	lw	t0, -44(sp)	! block 37
	fsw	f14, 0(t0)	! block 37
	lw	t0, -72(sp)	! block 37
	fsw	f11, 0(t0)	! block 37
	lw	t0, -72(sp)	! block 37
	fsw	f12, 4(t0)	! block 37
	lw	t0, -72(sp)	! block 37
	fsw	f13, 8(t0)	! block 37
	lw	t1, -88(sp)	! block 37
	lw	t0, -76(sp)	! block 37
	sw	t1, 0(t0)	! block 37
	lw	t0, -68(sp)	! block 37
	sw	s1, 0(t0)	! block 37
beq_cont.18195:
beq_cont.18189:
beq_cont.18187:
	lw	t0, -80(sp)	! block 40
	addi	t1, t0, 1	! block 40
	lw	t2, -84(sp)	! block 40
	mv	t0, s0	! block 40
	sw	t1, -80(sp)	! block 40
	sw	t2, -84(sp)	! block 40
	mv	s0, t0	! block 40
	beq zero, zero, 	loop.13347
trace_or_matrix.2824:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	fsw	f8, -16(sp)	! block 1
	fsw	f9, -20(sp)	! block 1
	fsw	f10, -24(sp)	! block 1
	lw	t3, 36(t6)	! block 1
	sw	t3, -28(sp)	! block 1
	lw	t3, 32(t6)	! block 1
	sw	t3, -32(sp)	! block 1
	lw	t3, 28(t6)	! block 1
	sw	t3, -36(sp)	! block 1
	lw	t3, 24(t6)	! block 1
	sw	t3, -40(sp)	! block 1
	lw	t3, 20(t6)	! block 1
	sw	t3, -44(sp)	! block 1
	lw	t3, 16(t6)	! block 1
	sw	t3, -48(sp)	! block 1
	lw	t3, 12(t6)	! block 1
	sw	t3, -52(sp)	! block 1
	lw	t3, 8(t6)	! block 1
	sw	t3, -56(sp)	! block 1
	lw	t3, 4(t6)	! block 1
	sw	t3, -60(sp)	! block 1
	sw	t0, -64(sp)	! block 1
	sw	t1, -68(sp)	! block 1
	mv	s1, t2	! block 1
loop.13385:
	lw	t0, -64(sp)	! block 2
	slli	t1, t0, 2	! block 2
	lw	t0, -68(sp)	! block 2
	add	t0, t0, t1	! block 2
	lw	t0, 0(t0)	! block 2
	sw	t0, -72(sp)	! block 2
	li	t0, 0	! block 2
	sw	t0, -76(sp)	! block 2
	lw	t0, -72(sp)	! block 2
	lw	t1, 0(t0)	! block 2
	li	t0, -1	! block 2
	sw	t0, -80(sp)	! block 2
	lw	t0, -80(sp)	! block 2
	bne	t1, t0, beq_else.18196
	lw	s0, -4(sp)	! block 3
	lw	s1, -8(sp)	! block 3
	lw	s2, -12(sp)	! block 3
	flw	f8, -16(sp)	! block 3
	flw	f9, -20(sp)	! block 3
	flw	f10, -24(sp)	! block 3
	ret
beq_else.18196:
	li	t0, 99	! block 4
	bne	t1, t0, beq_else.18197
	li	s2, 1	! block 5
	lw	s0, -72(sp)	! block 5
	sw	s1, -84(sp)	! block 5
loop.13403:
	slli	t0, s2, 2	! block 7
	add	t0, s0, t0	! block 7
	lw	t1, 0(t0)	! block 7
	lw	t0, -80(sp)	! block 7
	bne	t1, t0, beq_else.18199
	jal	zero, beq_cont.18200
beq_else.18199:
	slli	t1, t1, 2	! block 9
	lw	t0, -60(sp)	! block 9
	add	t0, t0, t1	! block 9
	lw	t1, 0(t0)	! block 9
	lw	t6, -52(sp)	! block 9
	lw	t0, -76(sp)	! block 9
	lw	t2, -84(sp)	! block 9
	subi	sp, sp, 88	! block 9
	sw	ra, 0(sp)	! block 9
	lw	tmp, 0(t6)	! block 9
	jalr	ra, tmp, 0	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 88	! block 9
	addi	t1, s2, 1	! block 9
	mv	t0, s0	! block 9
	lw	t2, -84(sp)	! block 9
	mv	s2, t1	! block 9
	mv	s0, t0	! block 9
	sw	t2, -84(sp)	! block 9
	beq zero, zero, 	loop.13403
beq_cont.18200:
	jal	zero, beq_cont.18198
beq_else.18197:
	slli	t1, t1, 2	! block 6
	lw	t0, -56(sp)	! block 6
	add	t0, t0, t1	! block 6
	lw	s0, 0(t0)	! block 6
	lw	t0, -32(sp)	! block 6
	flw	f0, 0(t0)	! block 6
	lw	t0, 20(s0)	! block 6
	flw	f1, 0(t0)	! block 6
	fsub	f10, f0, f1	! block 6
	li	t3, 1	! block 6
	lw	t0, -32(sp)	! block 6
	flw	f0, 4(t0)	! block 6
	lw	t0, 20(s0)	! block 6
	flw	f1, 4(t0)	! block 6
	fsub	f9, f0, f1	! block 6
	li	t4, 2	! block 6
	lw	t0, -32(sp)	! block 6
	flw	f0, 8(t0)	! block 6
	lw	t0, 20(s0)	! block 6
	flw	f1, 8(t0)	! block 6
	fsub	f8, f0, f1	! block 6
	lw	t0, 4(s0)	! block 6
	bne	t0, t3, beq_else.18201
	lw	t6, -44(sp)	! block 12
	mv	t0, s0	! block 12
	mv	t1, s1	! block 12
	lw	t2, -76(sp)	! block 12
	fmv	f0, f10	! block 12
	fmv	f1, f9	! block 12
	fmv	f2, f8	! block 12
	subi	sp, sp, 88	! block 12
	sw	ra, 0(sp)	! block 12
	lw	tmp, 0(t6)	! block 12
	jalr	ra, tmp, 0	! block 12
	lw	ra, 0(sp)	! block 12
	addi	sp, sp, 88	! block 12
	li	t4, 0	! block 12
	bne	t0, zero, beq_else.18203
	li	t2, 1	! block 14
	li	t3, 2	! block 14
	lw	t6, -44(sp)	! block 14
	mv	t0, s0	! block 14
	mv	t1, s1	! block 14
	fmv	f0, f9	! block 14
	fmv	f1, f8	! block 14
	fmv	f2, f10	! block 14
	subi	sp, sp, 88	! block 14
	sw	ra, 0(sp)	! block 14
	lw	tmp, 0(t6)	! block 14
	jalr	ra, tmp, 0	! block 14
	lw	ra, 0(sp)	! block 14
	addi	sp, sp, 88	! block 14
	li	t3, 0	! block 14
	bne	t0, zero, beq_else.18205
	li	t2, 2	! block 16
	li	t4, 1	! block 16
	lw	t6, -44(sp)	! block 16
	mv	t0, s0	! block 16
	mv	t1, s1	! block 16
	fmv	f0, f8	! block 16
	fmv	f1, f10	! block 16
	fmv	f2, f9	! block 16
	subi	sp, sp, 88	! block 16
	sw	ra, 0(sp)	! block 16
	lw	tmp, 0(t6)	! block 16
	jalr	ra, tmp, 0	! block 16
	lw	ra, 0(sp)	! block 16
	addi	sp, sp, 88	! block 16
	bne	t0, zero, beq_else.18207
	li	t0, 0	! block 18
	jal	zero, beq_cont.18208
beq_else.18207:
	li	t0, 3	! block 19
beq_cont.18208:
	jal	zero, beq_cont.18206
beq_else.18205:
	li	t0, 2	! block 17
beq_cont.18206:
	jal	zero, beq_cont.18204
beq_else.18203:
	li	t0, 1	! block 15
beq_cont.18204:
	jal	zero, beq_cont.18202
beq_else.18201:
	bne	t0, t4, beq_else.18209
	lw	t6, -36(sp)	! block 23
	mv	t0, s0	! block 23
	mv	t1, s1	! block 23
	fmv	f0, f10	! block 23
	fmv	f1, f9	! block 23
	fmv	f2, f8	! block 23
	subi	sp, sp, 88	! block 23
	sw	ra, 0(sp)	! block 23
	lw	tmp, 0(t6)	! block 23
	jalr	ra, tmp, 0	! block 23
	lw	ra, 0(sp)	! block 23
	addi	sp, sp, 88	! block 23
	jal	zero, beq_cont.18210
beq_else.18209:
	lw	t6, -40(sp)	! block 24
	mv	t0, s0	! block 24
	mv	t1, s1	! block 24
	fmv	f0, f10	! block 24
	fmv	f1, f9	! block 24
	fmv	f2, f8	! block 24
	subi	sp, sp, 88	! block 24
	sw	ra, 0(sp)	! block 24
	lw	tmp, 0(t6)	! block 24
	jalr	ra, tmp, 0	! block 24
	lw	ra, 0(sp)	! block 24
	addi	sp, sp, 88	! block 24
beq_cont.18210:
beq_cont.18202:
	bne	t0, zero, beq_else.18211
	jal	zero, beq_cont.18212
beq_else.18211:
	lw	t0, -48(sp)	! block 28
	flw	f1, 0(t0)	! block 28
	lw	t0, -28(sp)	! block 28
	flw	f0, 0(t0)	! block 28
	fless	t0, f1, f0	! block 28
	li	t1, 0	! block 28
	sw	t1, -88(sp)	! block 28
	bne	t0, zero, beq_else.18213
	jal	zero, beq_cont.18214
beq_else.18213:
	li	s2, 1	! block 30
	lw	s0, -72(sp)	! block 30
	sw	s1, -92(sp)	! block 30
loop.13397:
	slli	t0, s2, 2	! block 31
	add	t0, s0, t0	! block 31
	lw	t1, 0(t0)	! block 31
	li	t0, -1	! block 31
	bne	t1, t0, beq_else.18215
	jal	zero, beq_cont.18216
beq_else.18215:
	slli	t1, t1, 2	! block 33
	lw	t0, -60(sp)	! block 33
	add	t0, t0, t1	! block 33
	lw	t1, 0(t0)	! block 33
	lw	t6, -52(sp)	! block 33
	lw	t0, -88(sp)	! block 33
	lw	t2, -92(sp)	! block 33
	subi	sp, sp, 96	! block 33
	sw	ra, 0(sp)	! block 33
	lw	tmp, 0(t6)	! block 33
	jalr	ra, tmp, 0	! block 33
	lw	ra, 0(sp)	! block 33
	addi	sp, sp, 96	! block 33
	addi	t1, s2, 1	! block 33
	mv	t0, s0	! block 33
	lw	t2, -92(sp)	! block 33
	mv	s2, t1	! block 33
	mv	s0, t0	! block 33
	sw	t2, -92(sp)	! block 33
	beq zero, zero, 	loop.13397
beq_cont.18216:
beq_cont.18214:
beq_cont.18212:
beq_cont.18198:
	lw	t0, -64(sp)	! block 38
	addi	t1, t0, 1	! block 38
	lw	t2, -68(sp)	! block 38
	mv	t0, s1	! block 38
	sw	t1, -64(sp)	! block 38
	sw	t2, -68(sp)	! block 38
	mv	s1, t0	! block 38
	beq zero, zero, 	loop.13385
solve_each_element_fast.2830:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	fsw	f8, -16(sp)	! block 1
	fsw	f9, -20(sp)	! block 1
	fsw	f10, -24(sp)	! block 1
	fsw	f11, -28(sp)	! block 1
	fsw	f12, -32(sp)	! block 1
	fsw	f13, -36(sp)	! block 1
	fsw	f14, -40(sp)	! block 1
	lw	t3, 36(t6)	! block 1
	sw	t3, -44(sp)	! block 1
	lw	t3, 32(t6)	! block 1
	sw	t3, -48(sp)	! block 1
	lw	t3, 28(t6)	! block 1
	sw	t3, -52(sp)	! block 1
	lw	t3, 24(t6)	! block 1
	sw	t3, -56(sp)	! block 1
	lw	t3, 20(t6)	! block 1
	sw	t3, -60(sp)	! block 1
	lw	t3, 16(t6)	! block 1
	sw	t3, -64(sp)	! block 1
	lw	t3, 12(t6)	! block 1
	sw	t3, -68(sp)	! block 1
	lw	t3, 8(t6)	! block 1
	sw	t3, -72(sp)	! block 1
	lw	t3, 4(t6)	! block 1
	sw	t3, -76(sp)	! block 1
	sw	t0, -80(sp)	! block 1
	mv	s2, t1	! block 1
	mv	s0, t2	! block 1
loop.13412:
	lw	t0, 0(s0)	! block 2
	sw	t0, -84(sp)	! block 2
	lw	t0, -80(sp)	! block 2
	slli	t0, t0, 2	! block 2
	add	t0, s2, t0	! block 2
	lw	t0, 0(t0)	! block 2
	sw	t0, -88(sp)	! block 2
	li	t0, -1	! block 2
	lw	t1, -88(sp)	! block 2
	bne	t1, t0, beq_else.18217
	lw	s0, -4(sp)	! block 3
	lw	s1, -8(sp)	! block 3
	lw	s2, -12(sp)	! block 3
	flw	f8, -16(sp)	! block 3
	flw	f9, -20(sp)	! block 3
	flw	f10, -24(sp)	! block 3
	flw	f11, -28(sp)	! block 3
	flw	f12, -32(sp)	! block 3
	flw	f13, -36(sp)	! block 3
	flw	f14, -40(sp)	! block 3
	ret
beq_else.18217:
	lw	t0, -88(sp)	! block 4
	slli	t1, t0, 2	! block 4
	lw	t0, -64(sp)	! block 4
	add	t0, t0, t1	! block 4
	lw	t0, 0(t0)	! block 4
	lw	t3, 40(t0)	! block 4
	flw	f0, 0(t3)	! block 4
	li	t5, 1	! block 4
	flw	f1, 4(t3)	! block 4
	li	t4, 2	! block 4
	flw	f2, 8(t3)	! block 4
	lw	t2, 4(s0)	! block 4
	lw	t1, -88(sp)	! block 4
	slli	t1, t1, 2	! block 4
	add	t1, t2, t1	! block 4
	lw	t2, 0(t1)	! block 4
	lw	t1, 4(t0)	! block 4
	bne	t1, t5, beq_else.18218
	lw	t1, 0(s0)	! block 5
	lw	t6, -56(sp)	! block 5
	subi	sp, sp, 96	! block 5
	sw	ra, 0(sp)	! block 5
	lw	tmp, 0(t6)	! block 5
	jalr	ra, tmp, 0	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 96	! block 5
	mv	s1, t0	! block 5
	jal	zero, beq_cont.18219
beq_else.18218:
	bne	t1, t4, beq_else.18220
	flw	f0, 0(t2)	! block 7
	fisneg	t0, f0	! block 7
	bne	t0, zero, beq_else.18222
	li	s1, 0	! block 9
	jal	zero, beq_cont.18223
beq_else.18222:
	flw	f0, 0(t2)	! block 10
	flw	f1, 12(t3)	! block 10
	fmul	f0, f0, f1	! block 10
	lw	t0, -60(sp)	! block 10
	fsw	f0, 0(t0)	! block 10
	li	s1, 1	! block 10
beq_cont.18223:
	jal	zero, beq_cont.18221
beq_else.18220:
	lw	t6, -52(sp)	! block 8
	mv	t1, t2	! block 8
	mv	t2, t3	! block 8
	subi	sp, sp, 96	! block 8
	sw	ra, 0(sp)	! block 8
	lw	tmp, 0(t6)	! block 8
	jalr	ra, tmp, 0	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 96	! block 8
	mv	s1, t0	! block 8
beq_cont.18221:
beq_cont.18219:
	bne	s1, zero, beq_else.18224
	lw	t0, -88(sp)	! block 14
	slli	t1, t0, 2	! block 14
	lw	t0, -64(sp)	! block 14
	add	t0, t0, t1	! block 14
	lw	t0, 0(t0)	! block 14
	lw	t0, 24(t0)	! block 14
	bne	t0, zero, beq_else.18225
	lw	s0, -4(sp)	! block 16
	lw	s1, -8(sp)	! block 16
	lw	s2, -12(sp)	! block 16
	flw	f8, -16(sp)	! block 16
	flw	f9, -20(sp)	! block 16
	flw	f10, -24(sp)	! block 16
	flw	f11, -28(sp)	! block 16
	flw	f12, -32(sp)	! block 16
	flw	f13, -36(sp)	! block 16
	flw	f14, -40(sp)	! block 16
	ret
beq_else.18225:
	lw	t0, -80(sp)	! block 17
	addi	t2, t0, 1	! block 17
	mv	t1, s2	! block 17
	mv	t0, s0	! block 17
	sw	t2, -80(sp)	! block 17
	mv	s2, t1	! block 17
	mv	s0, t0	! block 17
	beq zero, zero, 	loop.13412
beq_else.18224:
	lw	t0, -60(sp)	! block 15
	flw	f1, 0(t0)	! block 15
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 15
	fless	t0, f0, f1	! block 15
	bne	t0, zero, beq_else.18226
	jal	zero, beq_cont.18227
beq_else.18226:
	lw	t0, -44(sp)	! block 19
	flw	f0, 0(t0)	! block 19
	fless	t0, f1, f0	! block 19
	bne	t0, zero, beq_else.18228
	jal	zero, beq_cont.18229
beq_else.18228:
	la	tmp, l.13295
	flw	f0, 0(tmp)	! block 21
	fadd	f14, f0, f1	! block 21
	lw	t0, -84(sp)	! block 21
	flw	f0, 0(t0)	! block 21
	fmul	f0, f0, f14	! block 21
	lw	t0, -48(sp)	! block 21
	flw	f1, 0(t0)	! block 21
	fadd	f11, f0, f1	! block 21
	lw	t0, -84(sp)	! block 21
	flw	f0, 4(t0)	! block 21
	fmul	f0, f0, f14	! block 21
	lw	t0, -48(sp)	! block 21
	flw	f1, 4(t0)	! block 21
	fadd	f12, f0, f1	! block 21
	lw	t0, -84(sp)	! block 21
	flw	f0, 8(t0)	! block 21
	fmul	f0, f0, f14	! block 21
	lw	t0, -48(sp)	! block 21
	flw	f1, 8(t0)	! block 21
	fadd	f13, f0, f1	! block 21
	li	t0, 0	! block 21
	sw	t0, -92(sp)	! block 21
	sw	s2, -96(sp)	! block 21
	fmv	f10, f11	! block 21
	fmv	f9, f12	! block 21
	fmv	f8, f13	! block 21
loop.13431:
	lw	t0, -92(sp)	! block 22
	slli	t1, t0, 2	! block 22
	lw	t0, -96(sp)	! block 22
	add	t0, t0, t1	! block 22
	lw	t1, 0(t0)	! block 22
	li	t0, -1	! block 22
	bne	t1, t0, beq_else.18230
	li	t0, 1	! block 23
	jal	zero, beq_cont.18231
beq_else.18230:
	slli	t1, t1, 2	! block 24
	lw	t0, -64(sp)	! block 24
	add	t0, t0, t1	! block 24
	lw	t0, 0(t0)	! block 24
	fmv	f0, f10	! block 24
	fmv	f1, f9	! block 24
	fmv	f2, f8	! block 24
	subi	sp, sp, 104	! block 24
	sw	ra, 0(sp)	! block 24
	jal	ra, is_outside.2796	! block 24
	lw	ra, 0(sp)	! block 24
	addi	sp, sp, 104	! block 24
	bne	t0, zero, beq_else.18232
	lw	t0, -92(sp)	! block 25
	addi	t0, t0, 1	! block 25
	lw	t1, -96(sp)	! block 25
	sw	t0, -92(sp)	! block 25
	sw	t1, -96(sp)	! block 25
	beq zero, zero, 	loop.13431
	jal	zero, beq_cont.18233
beq_else.18232:
	li	t0, 0	! block 26
beq_cont.18233:
beq_cont.18231:
	bne	t0, zero, beq_else.18234
	jal	zero, beq_cont.18235
beq_else.18234:
	lw	t0, -44(sp)	! block 31
	fsw	f14, 0(t0)	! block 31
	lw	t0, -72(sp)	! block 31
	fsw	f11, 0(t0)	! block 31
	lw	t0, -72(sp)	! block 31
	fsw	f12, 4(t0)	! block 31
	lw	t0, -72(sp)	! block 31
	fsw	f13, 8(t0)	! block 31
	lw	t1, -88(sp)	! block 31
	lw	t0, -76(sp)	! block 31
	sw	t1, 0(t0)	! block 31
	lw	t0, -68(sp)	! block 31
	sw	s1, 0(t0)	! block 31
beq_cont.18235:
beq_cont.18229:
beq_cont.18227:
	lw	t0, -80(sp)	! block 34
	addi	t2, t0, 1	! block 34
	mv	t1, s2	! block 34
	mv	t0, s0	! block 34
	sw	t2, -80(sp)	! block 34
	mv	s2, t1	! block 34
	mv	s0, t0	! block 34
	beq zero, zero, 	loop.13412
trace_or_matrix_fast.2838:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	lw	t3, 28(t6)	! block 1
	sw	t3, -16(sp)	! block 1
	lw	t3, 24(t6)	! block 1
	sw	t3, -20(sp)	! block 1
	lw	t3, 20(t6)	! block 1
	sw	t3, -24(sp)	! block 1
	lw	t3, 16(t6)	! block 1
	sw	t3, -28(sp)	! block 1
	lw	t3, 12(t6)	! block 1
	sw	t3, -32(sp)	! block 1
	lw	t3, 8(t6)	! block 1
	sw	t3, -36(sp)	! block 1
	lw	t3, 4(t6)	! block 1
	sw	t3, -40(sp)	! block 1
	sw	t0, -44(sp)	! block 1
	sw	t1, -48(sp)	! block 1
	mv	s0, t2	! block 1
loop.13452:
	lw	t0, -44(sp)	! block 2
	slli	t1, t0, 2	! block 2
	lw	t0, -48(sp)	! block 2
	add	t0, t0, t1	! block 2
	lw	s1, 0(t0)	! block 2
	li	t0, 0	! block 2
	sw	t0, -52(sp)	! block 2
	lw	t1, 0(s1)	! block 2
	li	t0, -1	! block 2
	sw	t0, -56(sp)	! block 2
	lw	t0, -56(sp)	! block 2
	bne	t1, t0, beq_else.18236
	lw	s0, -4(sp)	! block 3
	lw	s1, -8(sp)	! block 3
	lw	s2, -12(sp)	! block 3
	ret
beq_else.18236:
	li	t0, 99	! block 4
	bne	t1, t0, beq_else.18237
	li	s2, 1	! block 5
	sw	s0, -60(sp)	! block 5
loop.13472:
	slli	t0, s2, 2	! block 7
	add	t0, s1, t0	! block 7
	lw	t1, 0(t0)	! block 7
	lw	t0, -56(sp)	! block 7
	bne	t1, t0, beq_else.18239
	jal	zero, beq_cont.18240
beq_else.18239:
	slli	t1, t1, 2	! block 9
	lw	t0, -40(sp)	! block 9
	add	t0, t0, t1	! block 9
	lw	t1, 0(t0)	! block 9
	lw	t6, -32(sp)	! block 9
	lw	t0, -52(sp)	! block 9
	lw	t2, -60(sp)	! block 9
	subi	sp, sp, 64	! block 9
	sw	ra, 0(sp)	! block 9
	lw	tmp, 0(t6)	! block 9
	jalr	ra, tmp, 0	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 64	! block 9
	addi	t1, s2, 1	! block 9
	mv	t0, s1	! block 9
	lw	t2, -60(sp)	! block 9
	mv	s2, t1	! block 9
	mv	s1, t0	! block 9
	sw	t2, -60(sp)	! block 9
	beq zero, zero, 	loop.13472
beq_cont.18240:
	jal	zero, beq_cont.18238
beq_else.18237:
	slli	t2, t1, 2	! block 6
	lw	t0, -36(sp)	! block 6
	add	t0, t0, t2	! block 6
	lw	t0, 0(t0)	! block 6
	lw	t3, 40(t0)	! block 6
	flw	f0, 0(t3)	! block 6
	li	t5, 1	! block 6
	flw	f1, 4(t3)	! block 6
	li	t4, 2	! block 6
	flw	f2, 8(t3)	! block 6
	lw	t2, 4(s0)	! block 6
	slli	t1, t1, 2	! block 6
	add	t1, t2, t1	! block 6
	lw	t2, 0(t1)	! block 6
	lw	t1, 4(t0)	! block 6
	bne	t1, t5, beq_else.18241
	lw	t1, 0(s0)	! block 12
	lw	t6, -24(sp)	! block 12
	subi	sp, sp, 64	! block 12
	sw	ra, 0(sp)	! block 12
	lw	tmp, 0(t6)	! block 12
	jalr	ra, tmp, 0	! block 12
	lw	ra, 0(sp)	! block 12
	addi	sp, sp, 64	! block 12
	jal	zero, beq_cont.18242
beq_else.18241:
	bne	t1, t4, beq_else.18243
	flw	f0, 0(t2)	! block 14
	fisneg	t0, f0	! block 14
	bne	t0, zero, beq_else.18245
	li	t0, 0	! block 16
	jal	zero, beq_cont.18246
beq_else.18245:
	flw	f0, 0(t2)	! block 17
	flw	f1, 12(t3)	! block 17
	fmul	f0, f0, f1	! block 17
	lw	t0, -28(sp)	! block 17
	fsw	f0, 0(t0)	! block 17
	li	t0, 1	! block 17
beq_cont.18246:
	jal	zero, beq_cont.18244
beq_else.18243:
	lw	t6, -20(sp)	! block 15
	mv	t1, t2	! block 15
	mv	t2, t3	! block 15
	subi	sp, sp, 64	! block 15
	sw	ra, 0(sp)	! block 15
	lw	tmp, 0(t6)	! block 15
	jalr	ra, tmp, 0	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 64	! block 15
beq_cont.18244:
beq_cont.18242:
	bne	t0, zero, beq_else.18247
	jal	zero, beq_cont.18248
beq_else.18247:
	lw	t0, -28(sp)	! block 22
	flw	f1, 0(t0)	! block 22
	lw	t0, -16(sp)	! block 22
	flw	f0, 0(t0)	! block 22
	fless	t0, f1, f0	! block 22
	li	t1, 0	! block 22
	sw	t1, -64(sp)	! block 22
	bne	t0, zero, beq_else.18249
	jal	zero, beq_cont.18250
beq_else.18249:
	li	s2, 1	! block 24
	sw	s0, -68(sp)	! block 24
loop.13466:
	slli	t0, s2, 2	! block 25
	add	t0, s1, t0	! block 25
	lw	t1, 0(t0)	! block 25
	li	t0, -1	! block 25
	bne	t1, t0, beq_else.18251
	jal	zero, beq_cont.18252
beq_else.18251:
	slli	t1, t1, 2	! block 27
	lw	t0, -40(sp)	! block 27
	add	t0, t0, t1	! block 27
	lw	t1, 0(t0)	! block 27
	lw	t6, -32(sp)	! block 27
	lw	t0, -64(sp)	! block 27
	lw	t2, -68(sp)	! block 27
	subi	sp, sp, 72	! block 27
	sw	ra, 0(sp)	! block 27
	lw	tmp, 0(t6)	! block 27
	jalr	ra, tmp, 0	! block 27
	lw	ra, 0(sp)	! block 27
	addi	sp, sp, 72	! block 27
	addi	t1, s2, 1	! block 27
	mv	t0, s1	! block 27
	lw	t2, -68(sp)	! block 27
	mv	s2, t1	! block 27
	mv	s1, t0	! block 27
	sw	t2, -68(sp)	! block 27
	beq zero, zero, 	loop.13466
beq_cont.18252:
beq_cont.18250:
beq_cont.18248:
beq_cont.18238:
	lw	t0, -44(sp)	! block 32
	addi	t1, t0, 1	! block 32
	lw	t2, -48(sp)	! block 32
	mv	t0, s0	! block 32
	sw	t1, -44(sp)	! block 32
	sw	t2, -48(sp)	! block 32
	mv	s0, t0	! block 32
	beq zero, zero, 	loop.13452
judge_intersection_fast.2842:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	lw	t1, 32(t6)	! block 1
	sw	t1, -16(sp)	! block 1
	lw	t1, 28(t6)	! block 1
	sw	t1, -20(sp)	! block 1
	lw	t1, 24(t6)	! block 1
	sw	t1, -24(sp)	! block 1
	lw	t1, 20(t6)	! block 1
	sw	t1, -28(sp)	! block 1
	lw	t1, 16(t6)	! block 1
	sw	t1, -32(sp)	! block 1
	lw	t2, 12(t6)	! block 1
	lw	t1, 8(t6)	! block 1
	sw	t1, -36(sp)	! block 1
	lw	t1, 4(t6)	! block 1
	sw	t1, -40(sp)	! block 1
	la	tmp, l.13481
	flw	f0, 0(tmp)	! block 1
	lw	t1, -16(sp)	! block 1
	fsw	f0, 0(t1)	! block 1
	li	t1, 0	! block 1
	sw	t1, -44(sp)	! block 1
	lw	t1, 0(t2)	! block 1
	li	t2, 0	! block 1
	sw	t2, -48(sp)	! block 1
	sw	t1, -52(sp)	! block 1
	mv	s0, t0	! block 1
loop.13484:
	lw	t0, -48(sp)	! block 2
	slli	t1, t0, 2	! block 2
	lw	t0, -52(sp)	! block 2
	add	t0, t0, t1	! block 2
	lw	s1, 0(t0)	! block 2
	lw	t1, 0(s1)	! block 2
	li	t0, -1	! block 2
	sw	t0, -56(sp)	! block 2
	lw	t0, -56(sp)	! block 2
	bne	t1, t0, beq_else.18253
	jal	zero, beq_cont.18254
beq_else.18253:
	li	t0, 99	! block 4
	bne	t1, t0, beq_else.18255
	li	s2, 1	! block 5
	sw	s0, -60(sp)	! block 5
loop.13504:
	slli	t0, s2, 2	! block 7
	add	t0, s1, t0	! block 7
	lw	t1, 0(t0)	! block 7
	lw	t0, -56(sp)	! block 7
	bne	t1, t0, beq_else.18257
	jal	zero, beq_cont.18258
beq_else.18257:
	slli	t1, t1, 2	! block 9
	lw	t0, -40(sp)	! block 9
	add	t0, t0, t1	! block 9
	lw	t1, 0(t0)	! block 9
	lw	t6, -32(sp)	! block 9
	lw	t0, -44(sp)	! block 9
	lw	t2, -60(sp)	! block 9
	subi	sp, sp, 64	! block 9
	sw	ra, 0(sp)	! block 9
	lw	tmp, 0(t6)	! block 9
	jalr	ra, tmp, 0	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 64	! block 9
	addi	t1, s2, 1	! block 9
	mv	t0, s1	! block 9
	lw	t2, -60(sp)	! block 9
	mv	s2, t1	! block 9
	mv	s1, t0	! block 9
	sw	t2, -60(sp)	! block 9
	beq zero, zero, 	loop.13504
beq_cont.18258:
	jal	zero, beq_cont.18256
beq_else.18255:
	slli	t2, t1, 2	! block 6
	lw	t0, -36(sp)	! block 6
	add	t0, t0, t2	! block 6
	lw	t0, 0(t0)	! block 6
	lw	t3, 40(t0)	! block 6
	flw	f0, 0(t3)	! block 6
	li	t5, 1	! block 6
	flw	f1, 4(t3)	! block 6
	li	t4, 2	! block 6
	flw	f2, 8(t3)	! block 6
	lw	t2, 4(s0)	! block 6
	slli	t1, t1, 2	! block 6
	add	t1, t2, t1	! block 6
	lw	t2, 0(t1)	! block 6
	lw	t1, 4(t0)	! block 6
	bne	t1, t5, beq_else.18259
	lw	t1, 0(s0)	! block 12
	lw	t6, -24(sp)	! block 12
	subi	sp, sp, 64	! block 12
	sw	ra, 0(sp)	! block 12
	lw	tmp, 0(t6)	! block 12
	jalr	ra, tmp, 0	! block 12
	lw	ra, 0(sp)	! block 12
	addi	sp, sp, 64	! block 12
	jal	zero, beq_cont.18260
beq_else.18259:
	bne	t1, t4, beq_else.18261
	flw	f0, 0(t2)	! block 14
	fisneg	t0, f0	! block 14
	bne	t0, zero, beq_else.18263
	li	t0, 0	! block 16
	jal	zero, beq_cont.18264
beq_else.18263:
	flw	f0, 0(t2)	! block 17
	flw	f1, 12(t3)	! block 17
	fmul	f0, f0, f1	! block 17
	lw	t0, -28(sp)	! block 17
	fsw	f0, 0(t0)	! block 17
	li	t0, 1	! block 17
beq_cont.18264:
	jal	zero, beq_cont.18262
beq_else.18261:
	lw	t6, -20(sp)	! block 15
	mv	t1, t2	! block 15
	mv	t2, t3	! block 15
	subi	sp, sp, 64	! block 15
	sw	ra, 0(sp)	! block 15
	lw	tmp, 0(t6)	! block 15
	jalr	ra, tmp, 0	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 64	! block 15
beq_cont.18262:
beq_cont.18260:
	bne	t0, zero, beq_else.18265
	jal	zero, beq_cont.18266
beq_else.18265:
	lw	t0, -28(sp)	! block 22
	flw	f1, 0(t0)	! block 22
	lw	t0, -16(sp)	! block 22
	flw	f0, 0(t0)	! block 22
	fless	t0, f1, f0	! block 22
	li	t1, 0	! block 22
	sw	t1, -64(sp)	! block 22
	bne	t0, zero, beq_else.18267
	jal	zero, beq_cont.18268
beq_else.18267:
	li	s2, 1	! block 24
	sw	s0, -68(sp)	! block 24
loop.13498:
	slli	t0, s2, 2	! block 25
	add	t0, s1, t0	! block 25
	lw	t1, 0(t0)	! block 25
	li	t0, -1	! block 25
	bne	t1, t0, beq_else.18269
	jal	zero, beq_cont.18270
beq_else.18269:
	slli	t1, t1, 2	! block 27
	lw	t0, -40(sp)	! block 27
	add	t0, t0, t1	! block 27
	lw	t1, 0(t0)	! block 27
	lw	t6, -32(sp)	! block 27
	lw	t0, -64(sp)	! block 27
	lw	t2, -68(sp)	! block 27
	subi	sp, sp, 72	! block 27
	sw	ra, 0(sp)	! block 27
	lw	tmp, 0(t6)	! block 27
	jalr	ra, tmp, 0	! block 27
	lw	ra, 0(sp)	! block 27
	addi	sp, sp, 72	! block 27
	addi	t1, s2, 1	! block 27
	mv	t0, s1	! block 27
	lw	t2, -68(sp)	! block 27
	mv	s2, t1	! block 27
	mv	s1, t0	! block 27
	sw	t2, -68(sp)	! block 27
	beq zero, zero, 	loop.13498
beq_cont.18270:
beq_cont.18268:
beq_cont.18266:
beq_cont.18256:
	lw	t0, -48(sp)	! block 32
	addi	t1, t0, 1	! block 32
	lw	t2, -52(sp)	! block 32
	mv	t0, s0	! block 32
	sw	t1, -48(sp)	! block 32
	sw	t2, -52(sp)	! block 32
	mv	s0, t0	! block 32
	beq zero, zero, 	loop.13484
beq_cont.18254:
	lw	t0, -16(sp)	! block 34
	flw	f1, 0(t0)	! block 34
	la	tmp, l.13332
	flw	f0, 0(tmp)	! block 34
	fless	t0, f0, f1	! block 34
	bne	t0, zero, beq_else.18271
	lw	s0, -4(sp)	! block 35
	lw	s1, -8(sp)	! block 35
	lw	s2, -12(sp)	! block 35
	li	t0, 0	! block 35
	ret
beq_else.18271:
	la	tmp, l.13514
	flw	f0, 0(tmp)	! block 36
	lw	s0, -4(sp)	! block 36
	lw	s1, -8(sp)	! block 36
	lw	s2, -12(sp)	! block 36
	fless	t0, f1, f0	! block 36
	ret
get_nvector_second.2848:
	mv	t4, s0	! block 1
	mv	t1, t0	! block 1
	lw	t0, 8(t6)	! block 1
	lw	t3, 4(t6)	! block 1
	flw	f1, 0(t3)	! block 1
	lw	t2, 20(t1)	! block 1
	flw	f0, 0(t2)	! block 1
	fsub	f1, f1, f0	! block 1
	flw	f2, 4(t3)	! block 1
	lw	t2, 20(t1)	! block 1
	flw	f0, 4(t2)	! block 1
	fsub	f3, f2, f0	! block 1
	flw	f2, 8(t3)	! block 1
	lw	t2, 20(t1)	! block 1
	flw	f0, 8(t2)	! block 1
	fsub	f6, f2, f0	! block 1
	lw	t2, 16(t1)	! block 1
	flw	f0, 0(t2)	! block 1
	fmul	f5, f0, f1	! block 1
	lw	t2, 16(t1)	! block 1
	flw	f0, 4(t2)	! block 1
	fmul	f4, f0, f3	! block 1
	lw	t2, 16(t1)	! block 1
	flw	f0, 8(t2)	! block 1
	fmul	f2, f0, f6	! block 1
	lw	t2, 12(t1)	! block 1
	bne	t2, zero, beq_else.18272
	fsw	f5, 0(t0)	! block 2
	fsw	f4, 4(t0)	! block 2
	fsw	f2, 8(t0)	! block 2
	jal	zero, beq_cont.18273
beq_else.18272:
	lw	t2, 36(t1)	! block 3
	flw	f0, 8(t2)	! block 3
	fmul	f7, f0, f3	! block 3
	lw	t2, 36(t1)	! block 3
	flw	f0, 4(t2)	! block 3
	fmul	f0, f0, f6	! block 3
	fadd	f0, f7, f0	! block 3
	fhalf	f0, f0	! block 3
	fadd	f0, f0, f5	! block 3
	fsw	f0, 0(t0)	! block 3
	lw	t2, 36(t1)	! block 3
	flw	f0, 8(t2)	! block 3
	fmul	f5, f0, f1	! block 3
	lw	t2, 36(t1)	! block 3
	flw	f0, 0(t2)	! block 3
	fmul	f0, f0, f6	! block 3
	fadd	f0, f5, f0	! block 3
	fhalf	f0, f0	! block 3
	fadd	f0, f0, f4	! block 3
	fsw	f0, 4(t0)	! block 3
	lw	t2, 36(t1)	! block 3
	flw	f0, 4(t2)	! block 3
	fmul	f1, f0, f1	! block 3
	lw	t2, 36(t1)	! block 3
	flw	f0, 0(t2)	! block 3
	fmul	f0, f0, f3	! block 3
	fadd	f0, f1, f0	! block 3
	fhalf	f0, f0	! block 3
	fadd	f0, f0, f2	! block 3
	fsw	f0, 8(t0)	! block 3
beq_cont.18273:
	lw	t1, 24(t1)	! block 4
	mv	s0, t4	! block 4
	jal	zero, vecunit_sgn.2559	! block 4
get_nvector.2850:
	mv	t3, s0	! block 1
	mv	t2, s1	! block 1
	mv	s1, t1	! block 1
	lw	t1, 12(t6)	! block 1
	lw	s0, 8(t6)	! block 1
	lw	t6, 4(t6)	! block 1
	lw	t4, 4(t0)	! block 1
	li	t5, 1	! block 1
	bne	t4, t5, beq_else.18274
	lw	t0, 0(s0)	! block 2
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 2
	fsw	f0, 0(t1)	! block 2
	fsw	f0, 4(t1)	! block 2
	fsw	f0, 8(t1)	! block 2
	subi	t0, t0, 1	! block 2
	slli	t4, t0, 2	! block 2
	add	t4, s1, t4	! block 2
	flw	f0, 0(t4)	! block 2
	fiszero	t4, f0	! block 2
	bne	t4, zero, beq_else.18275
	fispos	t4, f0	! block 4
	bne	t4, zero, beq_else.18277
	la	tmp, l.12877
	flw	f0, 0(tmp)	! block 6
	jal	zero, beq_cont.18278
beq_else.18277:
	la	tmp, l.12792
	flw	f0, 0(tmp)	! block 7
beq_cont.18278:
	jal	zero, beq_cont.18276
beq_else.18275:
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 5
beq_cont.18276:
	fneg	f0, f0	! block 9
	slli	t0, t0, 2	! block 9
	add	t0, t1, t0	! block 9
	mv	s0, t3	! block 9
	mv	s1, t2	! block 9
	fsw	f0, 0(t0)	! block 9
	ret
beq_else.18274:
	li	t5, 2	! block 3
	bne	t4, t5, beq_else.18279
	lw	t4, 16(t0)	! block 10
	flw	f0, 0(t4)	! block 10
	fneg	f0, f0	! block 10
	fsw	f0, 0(t1)	! block 10
	lw	t4, 16(t0)	! block 10
	flw	f0, 4(t4)	! block 10
	fneg	f0, f0	! block 10
	fsw	f0, 4(t1)	! block 10
	lw	t0, 16(t0)	! block 10
	flw	f0, 8(t0)	! block 10
	fneg	f0, f0	! block 10
	mv	s0, t3	! block 10
	mv	s1, t2	! block 10
	fsw	f0, 8(t1)	! block 10
	ret
beq_else.18279:
	mv	s0, t3	! block 11
	mv	s1, t2	! block 11
	lw	tmp, 0(t6)	! block 11
	jalr	zero, tmp, 0	! block 11
utexture.2853:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	mv	s0, t0	! block 1
	mv	s1, t1	! block 1
	lw	t0, 12(t6)	! block 1
	sw	t0, -12(sp)	! block 1
	flw	f1, 8(t6)	! block 1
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
	bne	t1, t0, beq_else.18280
	flw	f0, 0(s1)	! block 2
	lw	t0, 20(s0)	! block 2
	flw	f1, 0(t0)	! block 2
	fsub	f2, f0, f1	! block 2
	la	tmp, l.13609
	flw	f0, 0(tmp)	! block 2
	fmul	f0, f0, f2	! block 2
	floor	f0, f0	! block 2
	la	tmp, l.13610
	flw	f1, 0(tmp)	! block 2
	fmul	f0, f0, f1	! block 2
	fsub	f0, f2, f0	! block 2
	la	tmp, l.13583
	flw	f1, 0(tmp)	! block 2
	fless	t0, f0, f1	! block 2
	flw	f0, 8(s1)	! block 2
	lw	t1, 20(s0)	! block 2
	flw	f1, 8(t1)	! block 2
	fsub	f2, f0, f1	! block 2
	la	tmp, l.13609
	flw	f0, 0(tmp)	! block 2
	fmul	f0, f0, f2	! block 2
	floor	f0, f0	! block 2
	la	tmp, l.13610
	flw	f1, 0(tmp)	! block 2
	fmul	f0, f0, f1	! block 2
	fsub	f0, f2, f0	! block 2
	la	tmp, l.13583
	flw	f1, 0(tmp)	! block 2
	fless	t1, f0, f1	! block 2
	bne	t0, zero, beq_else.18281
	bne	t1, zero, beq_else.18283
	la	tmp, l.13575
	flw	f0, 0(tmp)	! block 6
	jal	zero, beq_cont.18284
beq_else.18283:
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 7
beq_cont.18284:
	jal	zero, beq_cont.18282
beq_else.18281:
	bne	t1, zero, beq_else.18285
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 9
	jal	zero, beq_cont.18286
beq_else.18285:
	la	tmp, l.13575
	flw	f0, 0(tmp)	! block 10
beq_cont.18286:
beq_cont.18282:
	lw	s0, -4(sp)	! block 12
	lw	s1, -8(sp)	! block 12
	lw	t0, -12(sp)	! block 12
	fsw	f0, 4(t0)	! block 12
	ret
beq_else.18280:
	li	t0, 2	! block 3
	bne	t1, t0, beq_else.18287
	flw	f0, 4(s1)	! block 13
	la	tmp, l.13596
	flw	f2, 0(tmp)	! block 13
	fmul	f0, f0, f2	! block 13
loop.13597:
	la	tmp, l.12832
	flw	f2, 0(tmp)	! block 15
	fless	t0, f2, f0	! block 15
	bne	t0, zero, beq_else.18288
	la	tmp, l.12892
	flw	f2, 0(tmp)	! block 16
	fadd	f0, f2, f0	! block 16
	beq zero, zero, 	loop.13597
	jal	zero, beq_cont.18289
beq_else.18288:
	la	tmp, l.12892
	flw	f2, 0(tmp)	! block 17
	fless	t0, f2, f0	! block 17
	bne	t0, zero, beq_else.18290
	jal	zero, beq_cont.18291
beq_else.18290:
	fsub	f0, f0, f2	! block 19
	beq zero, zero, 	loop.13597
beq_cont.18291:
beq_cont.18289:
	fless	t0, f0, f1	! block 22
	bne	t0, zero, beq_else.18292
	fsub	f0, f0, f1	! block 23
	la	tmp, l.12791
	flw	f2, 0(tmp)	! block 23
	fless	t0, f0, f2	! block 23
	bne	t0, zero, beq_else.18294
	fsub	f0, f1, f0	! block 25
	subi	sp, sp, 16	! block 25
	sw	ra, 0(sp)	! block 25
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 25
	lw	ra, 0(sp)	! block 25
	addi	sp, sp, 16	! block 25
	jal	zero, beq_cont.18295
beq_else.18294:
	subi	sp, sp, 16	! block 26
	sw	ra, 0(sp)	! block 26
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 26
	lw	ra, 0(sp)	! block 26
	addi	sp, sp, 16	! block 26
beq_cont.18295:
	fneg	f0, f0	! block 27
	jal	zero, beq_cont.18293
beq_else.18292:
	la	tmp, l.12791
	flw	f2, 0(tmp)	! block 24
	fless	t0, f0, f2	! block 24
	bne	t0, zero, beq_else.18296
	fsub	f0, f1, f0	! block 28
	subi	sp, sp, 16	! block 28
	sw	ra, 0(sp)	! block 28
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 28
	lw	ra, 0(sp)	! block 28
	addi	sp, sp, 16	! block 28
	jal	zero, beq_cont.18297
beq_else.18296:
	subi	sp, sp, 16	! block 29
	sw	ra, 0(sp)	! block 29
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 29
	lw	ra, 0(sp)	! block 29
	addi	sp, sp, 16	! block 29
beq_cont.18297:
beq_cont.18293:
	fsqr	f2, f0	! block 31
	la	tmp, l.13575
	flw	f0, 0(tmp)	! block 31
	fmul	f0, f0, f2	! block 31
	lw	t0, -12(sp)	! block 31
	fsw	f0, 0(t0)	! block 31
	la	tmp, l.13575
	flw	f0, 0(tmp)	! block 31
	la	tmp, l.12792
	flw	f1, 0(tmp)	! block 31
	fsub	f1, f1, f2	! block 31
	fmul	f0, f0, f1	! block 31
	lw	s0, -4(sp)	! block 31
	lw	s1, -8(sp)	! block 31
	lw	t0, -12(sp)	! block 31
	fsw	f0, 4(t0)	! block 31
	ret
beq_else.18287:
	li	t0, 3	! block 14
	bne	t1, t0, beq_else.18298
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
	la	tmp, l.13583
	flw	f0, 0(tmp)	! block 32
	finv	f0, f0	! block 32
	fmul	f2, f2, f0	! block 32
	floor	f0, f2	! block 32
	fsub	f0, f2, f0	! block 32
	la	tmp, l.13565
	flw	f2, 0(tmp)	! block 32
	fmul	f0, f0, f2	! block 32
loop.13585:
	la	tmp, l.12832
	flw	f2, 0(tmp)	! block 34
	fless	t0, f2, f0	! block 34
	bne	t0, zero, beq_else.18299
	la	tmp, l.12892
	flw	f2, 0(tmp)	! block 35
	fadd	f0, f2, f0	! block 35
	beq zero, zero, 	loop.13585
	jal	zero, beq_cont.18300
beq_else.18299:
	la	tmp, l.12892
	flw	f2, 0(tmp)	! block 36
	fless	t0, f2, f0	! block 36
	bne	t0, zero, beq_else.18301
	jal	zero, beq_cont.18302
beq_else.18301:
	fsub	f0, f0, f2	! block 38
	beq zero, zero, 	loop.13585
beq_cont.18302:
beq_cont.18300:
	fless	t0, f0, f1	! block 41
	bne	t0, zero, beq_else.18303
	fsub	f0, f0, f1	! block 42
	la	tmp, l.12791
	flw	f2, 0(tmp)	! block 42
	fless	t0, f0, f2	! block 42
	bne	t0, zero, beq_else.18305
	fsub	f0, f1, f0	! block 44
	subi	sp, sp, 16	! block 44
	sw	ra, 0(sp)	! block 44
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 44
	lw	ra, 0(sp)	! block 44
	addi	sp, sp, 16	! block 44
	fneg	f0, f0	! block 44
	jal	zero, beq_cont.18306
beq_else.18305:
	subi	sp, sp, 16	! block 45
	sw	ra, 0(sp)	! block 45
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 45
	lw	ra, 0(sp)	! block 45
	addi	sp, sp, 16	! block 45
beq_cont.18306:
	fneg	f0, f0	! block 46
	jal	zero, beq_cont.18304
beq_else.18303:
	la	tmp, l.12791
	flw	f2, 0(tmp)	! block 43
	fless	t0, f0, f2	! block 43
	bne	t0, zero, beq_else.18307
	fsub	f0, f1, f0	! block 47
	subi	sp, sp, 16	! block 47
	sw	ra, 0(sp)	! block 47
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 47
	lw	ra, 0(sp)	! block 47
	addi	sp, sp, 16	! block 47
	fneg	f0, f0	! block 47
	jal	zero, beq_cont.18308
beq_else.18307:
	subi	sp, sp, 16	! block 48
	sw	ra, 0(sp)	! block 48
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 48
	lw	ra, 0(sp)	! block 48
	addi	sp, sp, 16	! block 48
beq_cont.18308:
beq_cont.18304:
	fsqr	f1, f0	! block 50
	la	tmp, l.13575
	flw	f0, 0(tmp)	! block 50
	fmul	f0, f0, f1	! block 50
	lw	t0, -12(sp)	! block 50
	fsw	f0, 4(t0)	! block 50
	la	tmp, l.12792
	flw	f0, 0(tmp)	! block 50
	fsub	f0, f0, f1	! block 50
	la	tmp, l.13575
	flw	f1, 0(tmp)	! block 50
	fmul	f0, f0, f1	! block 50
	lw	s0, -4(sp)	! block 50
	lw	s1, -8(sp)	! block 50
	lw	t0, -12(sp)	! block 50
	fsw	f0, 8(t0)	! block 50
	ret
beq_else.18298:
	li	t0, 4	! block 33
	bne	t1, t0, beq_else.18309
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
	la	tmp, l.13560
	flw	f1, 0(tmp)	! block 51
	fless	t0, f0, f1	! block 51
	bne	t0, zero, beq_else.18310
	finv	f0, f2	! block 53
	fmul	f0, f3, f0	! block 53
	fabs	f0, f0	! block 53
	la	tmp, l.12832
	flw	f1, 0(tmp)	! block 53
	fless	t0, f1, f0	! block 53
	bne	t0, zero, beq_else.18312
	fneg	f0, f0	! block 55
	subi	sp, sp, 24	! block 55
	sw	ra, 0(sp)	! block 55
	jal	ra, atan_reduce.2502	! block 55
	lw	ra, 0(sp)	! block 55
	addi	sp, sp, 24	! block 55
	fneg	f0, f0	! block 55
	jal	zero, beq_cont.18313
beq_else.18312:
	subi	sp, sp, 24	! block 56
	sw	ra, 0(sp)	! block 56
	jal	ra, atan_reduce.2502	! block 56
	lw	ra, 0(sp)	! block 56
	addi	sp, sp, 24	! block 56
beq_cont.18313:
	la	tmp, l.13564
	flw	f1, 0(tmp)	! block 57
	fmul	f0, f0, f1	! block 57
	la	tmp, l.13565
	flw	f1, 0(tmp)	! block 57
	finv	f1, f1	! block 57
	fmul	f1, f0, f1	! block 57
	jal	zero, beq_cont.18311
beq_else.18310:
	la	tmp, l.13561
	flw	f1, 0(tmp)	! block 54
beq_cont.18311:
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
	la	tmp, l.13560
	flw	f1, 0(tmp)	! block 58
	fless	t0, f0, f1	! block 58
	bne	t0, zero, beq_else.18314
	flw	f0, -16(sp)	! block 59
	finv	f0, f0	! block 59
	fmul	f0, f2, f0	! block 59
	fabs	f0, f0	! block 59
	la	tmp, l.12832
	flw	f1, 0(tmp)	! block 59
	fless	t0, f1, f0	! block 59
	bne	t0, zero, beq_else.18316
	fneg	f0, f0	! block 61
	subi	sp, sp, 24	! block 61
	sw	ra, 0(sp)	! block 61
	jal	ra, atan_reduce.2502	! block 61
	lw	ra, 0(sp)	! block 61
	addi	sp, sp, 24	! block 61
	fneg	f0, f0	! block 61
	jal	zero, beq_cont.18317
beq_else.18316:
	subi	sp, sp, 24	! block 62
	sw	ra, 0(sp)	! block 62
	jal	ra, atan_reduce.2502	! block 62
	lw	ra, 0(sp)	! block 62
	addi	sp, sp, 24	! block 62
beq_cont.18317:
	la	tmp, l.13564
	flw	f1, 0(tmp)	! block 63
	fmul	f0, f0, f1	! block 63
	la	tmp, l.13565
	flw	f1, 0(tmp)	! block 63
	finv	f1, f1	! block 63
	fmul	f1, f0, f1	! block 63
	jal	zero, beq_cont.18315
beq_else.18314:
	la	tmp, l.13561
	flw	f1, 0(tmp)	! block 60
beq_cont.18315:
	floor	f0, f1	! block 64
	fsub	f3, f1, f0	! block 64
	la	tmp, l.13573
	flw	f0, 0(tmp)	! block 64
	la	tmp, l.13574
	flw	f1, 0(tmp)	! block 64
	flw	f2, -20(sp)	! block 64
	fsub	f1, f1, f2	! block 64
	fsqr	f1, f1	! block 64
	fsub	f0, f0, f1	! block 64
	la	tmp, l.13574
	flw	f1, 0(tmp)	! block 64
	fsub	f1, f1, f3	! block 64
	fsqr	f1, f1	! block 64
	fsub	f0, f0, f1	! block 64
	fisneg	t0, f0	! block 64
	bne	t0, zero, beq_else.18318
	jal	zero, beq_cont.18319
beq_else.18318:
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 66
beq_cont.18319:
	la	tmp, l.13575
	flw	f1, 0(tmp)	! block 67
	fmul	f0, f1, f0	! block 67
	la	tmp, l.13576
	flw	f1, 0(tmp)	! block 67
	finv	f1, f1	! block 67
	fmul	f0, f0, f1	! block 67
	lw	s0, -4(sp)	! block 67
	lw	s1, -8(sp)	! block 67
	lw	t0, -12(sp)	! block 67
	fsw	f0, 8(t0)	! block 67
	ret
beq_else.18309:
	lw	s0, -4(sp)	! block 52
	lw	s1, -8(sp)	! block 52
	ret
trace_reflections.2860:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	fsw	f8, -16(sp)	! block 1
	fsw	f9, -20(sp)	! block 1
	fmv	f9, f0	! block 1
	fmv	f8, f1	! block 1
	lw	t2, 40(t6)	! block 1
	sw	t2, -24(sp)	! block 1
	lw	t2, 36(t6)	! block 1
	sw	t2, -28(sp)	! block 1
	lw	t2, 32(t6)	! block 1
	sw	t2, -32(sp)	! block 1
	lw	t2, 28(t6)	! block 1
	sw	t2, -36(sp)	! block 1
	lw	s0, 24(t6)	! block 1
	lw	t2, 20(t6)	! block 1
	sw	t2, -40(sp)	! block 1
	lw	t2, 16(t6)	! block 1
	sw	t2, -44(sp)	! block 1
	lw	t2, 12(t6)	! block 1
	sw	t2, -48(sp)	! block 1
	lw	t2, 8(t6)	! block 1
	sw	t2, -52(sp)	! block 1
	lw	t2, 4(t6)	! block 1
	sw	t2, -56(sp)	! block 1
	mv	s2, t0	! block 1
	mv	s1, t1	! block 1
loop.13614:
	blt	s2, zero, bge_else.18320
	slli	t1, s2, 2	! block 3
	lw	t0, -40(sp)	! block 3
	add	t0, t0, t1	! block 3
	lw	t0, 0(t0)	! block 3
	sw	t0, -60(sp)	! block 3
	lw	t0, -60(sp)	! block 3
	lw	t0, 4(t0)	! block 3
	sw	t0, -64(sp)	! block 3
	la	tmp, l.13481
	flw	f0, 0(tmp)	! block 3
	lw	t0, -28(sp)	! block 3
	fsw	f0, 0(t0)	! block 3
	lw	t0, -44(sp)	! block 3
	lw	t1, 0(t0)	! block 3
	lw	t6, -24(sp)	! block 3
	mv	t0, zero	! block 3
	lw	t2, -64(sp)	! block 3
	subi	sp, sp, 72	! block 3
	sw	ra, 0(sp)	! block 3
	lw	tmp, 0(t6)	! block 3
	jalr	ra, tmp, 0	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 72	! block 3
	lw	t0, -28(sp)	! block 3
	flw	f1, 0(t0)	! block 3
	la	tmp, l.13332
	flw	f0, 0(tmp)	! block 3
	fless	t0, f0, f1	! block 3
	bne	t0, zero, beq_else.18321
	li	t1, 0	! block 5
	jal	zero, beq_cont.18322
beq_else.18321:
	la	tmp, l.13514
	flw	f0, 0(tmp)	! block 6
	fless	t1, f1, f0	! block 6
beq_cont.18322:
	li	t0, 0	! block 7
	bne	t1, zero, beq_else.18323
	jal	zero, beq_cont.18324
beq_else.18323:
	lw	t1, -56(sp)	! block 9
	lw	t1, 0(t1)	! block 9
	slli	t2, t1, 2	! block 9
	lw	t1, -52(sp)	! block 9
	lw	t1, 0(t1)	! block 9
	add	t2, t2, t1	! block 9
	lw	t1, -60(sp)	! block 9
	lw	t1, 0(t1)	! block 9
	bne	t2, t1, beq_else.18325
	lw	t1, -44(sp)	! block 10
	lw	t1, 0(t1)	! block 10
	lw	t6, -36(sp)	! block 10
	subi	sp, sp, 72	! block 10
	sw	ra, 0(sp)	! block 10
	lw	tmp, 0(t6)	! block 10
	jalr	ra, tmp, 0	! block 10
	lw	ra, 0(sp)	! block 10
	addi	sp, sp, 72	! block 10
	bne	t0, zero, beq_else.18327
	lw	t0, -64(sp)	! block 12
	lw	t1, 0(t0)	! block 12
	lw	t0, -48(sp)	! block 12
	flw	f0, 0(t0)	! block 12
	flw	f1, 0(t1)	! block 12
	fmul	f0, f0, f1	! block 12
	lw	t0, -48(sp)	! block 12
	flw	f1, 4(t0)	! block 12
	flw	f2, 4(t1)	! block 12
	fmul	f1, f1, f2	! block 12
	fadd	f0, f0, f1	! block 12
	lw	t0, -48(sp)	! block 12
	flw	f1, 8(t0)	! block 12
	flw	f2, 8(t1)	! block 12
	fmul	f1, f1, f2	! block 12
	fadd	f1, f0, f1	! block 12
	lw	t0, -60(sp)	! block 12
	flw	f4, 8(t0)	! block 12
	fmul	f0, f9, f4	! block 12
	fmul	f2, f0, f1	! block 12
	lw	t0, -64(sp)	! block 12
	lw	t0, 0(t0)	! block 12
	flw	f0, 0(s1)	! block 12
	flw	f1, 0(t0)	! block 12
	fmul	f0, f0, f1	! block 12
	flw	f1, 4(s1)	! block 12
	flw	f3, 4(t0)	! block 12
	fmul	f1, f1, f3	! block 12
	fadd	f0, f0, f1	! block 12
	flw	f1, 8(s1)	! block 12
	flw	f3, 8(t0)	! block 12
	fmul	f1, f1, f3	! block 12
	fadd	f0, f0, f1	! block 12
	fmul	f3, f0, f4	! block 12
	fispos	t0, f2	! block 12
	bne	t0, zero, beq_else.18329
	jal	zero, beq_cont.18330
beq_else.18329:
	flw	f0, 0(s0)	! block 15
	lw	t0, -32(sp)	! block 15
	flw	f1, 0(t0)	! block 15
	fmul	f1, f1, f2	! block 15
	fadd	f0, f0, f1	! block 15
	fsw	f0, 0(s0)	! block 15
	flw	f0, 4(s0)	! block 15
	lw	t0, -32(sp)	! block 15
	flw	f1, 4(t0)	! block 15
	fmul	f1, f1, f2	! block 15
	fadd	f0, f0, f1	! block 15
	fsw	f0, 4(s0)	! block 15
	flw	f0, 8(s0)	! block 15
	lw	t0, -32(sp)	! block 15
	flw	f1, 8(t0)	! block 15
	fmul	f1, f1, f2	! block 15
	fadd	f0, f0, f1	! block 15
	fsw	f0, 8(s0)	! block 15
beq_cont.18330:
	fispos	t0, f3	! block 16
	bne	t0, zero, beq_else.18331
	jal	zero, beq_cont.18332
beq_else.18331:
	fsqr	f0, f3	! block 18
	fsqr	f0, f0	! block 18
	fmul	f1, f0, f8	! block 18
	flw	f0, 0(s0)	! block 18
	fadd	f0, f0, f1	! block 18
	fsw	f0, 0(s0)	! block 18
	flw	f0, 4(s0)	! block 18
	fadd	f0, f0, f1	! block 18
	fsw	f0, 4(s0)	! block 18
	flw	f0, 8(s0)	! block 18
	fadd	f0, f0, f1	! block 18
	fsw	f0, 8(s0)	! block 18
beq_cont.18332:
	jal	zero, beq_cont.18328
beq_else.18327:
beq_cont.18328:
	jal	zero, beq_cont.18326
beq_else.18325:
beq_cont.18326:
beq_cont.18324:
	subi	t1, s2, 1	! block 22
	mv	t0, s1	! block 22
	mv	s2, t1	! block 22
	mv	s1, t0	! block 22
	beq zero, zero, 	loop.13614
bge_else.18320:
	lw	s0, -4(sp)	! block 4
	lw	s1, -8(sp)	! block 4
	lw	s2, -12(sp)	! block 4
	flw	f8, -16(sp)	! block 4
	flw	f9, -20(sp)	! block 4
	ret
trace_ray.2865:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	lw	t3, 84(t6)	! block 1
	sw	t3, -16(sp)	! block 1
	lw	t3, 80(t6)	! block 1
	sw	t3, -20(sp)	! block 1
	lw	t3, 76(t6)	! block 1
	sw	t3, -24(sp)	! block 1
	lw	t3, 72(t6)	! block 1
	sw	t3, -28(sp)	! block 1
	lw	t3, 68(t6)	! block 1
	sw	t3, -32(sp)	! block 1
	lw	t3, 64(t6)	! block 1
	sw	t3, -36(sp)	! block 1
	lw	t3, 60(t6)	! block 1
	sw	t3, -40(sp)	! block 1
	lw	t3, 56(t6)	! block 1
	sw	t3, -44(sp)	! block 1
	lw	t3, 52(t6)	! block 1
	sw	t3, -48(sp)	! block 1
	lw	t3, 48(t6)	! block 1
	sw	t3, -52(sp)	! block 1
	lw	t3, 44(t6)	! block 1
	sw	t3, -56(sp)	! block 1
	lw	t3, 40(t6)	! block 1
	sw	t3, -60(sp)	! block 1
	lw	s1, 36(t6)	! block 1
	lw	t3, 32(t6)	! block 1
	sw	t3, -64(sp)	! block 1
	lw	t3, 28(t6)	! block 1
	sw	t3, -68(sp)	! block 1
	lw	t3, 24(t6)	! block 1
	sw	t3, -72(sp)	! block 1
	lw	t3, 20(t6)	! block 1
	sw	t3, -76(sp)	! block 1
	lw	t3, 16(t6)	! block 1
	sw	t3, -80(sp)	! block 1
	lw	t3, 12(t6)	! block 1
	sw	t3, -84(sp)	! block 1
	lw	t3, 8(t6)	! block 1
	sw	t3, -88(sp)	! block 1
	lw	t3, 4(t6)	! block 1
	sw	t3, -92(sp)	! block 1
	mv	s2, t0	! block 1
	fsw	f0, -96(sp)	! block 1
	mv	s0, t1	! block 1
	sw	t2, -100(sp)	! block 1
	fsw	f1, -104(sp)	! block 1
loop.13653:
	li	t0, 4	! block 2
	blt	t0, s2, bge_else.18333
	lw	t0, -100(sp)	! block 3
	lw	t0, 8(t0)	! block 3
	sw	t0, -108(sp)	! block 3
	la	tmp, l.13481
	flw	f0, 0(tmp)	! block 3
	lw	t0, -28(sp)	! block 3
	fsw	f0, 0(t0)	! block 3
	lw	t0, -56(sp)	! block 3
	lw	t1, 0(t0)	! block 3
	lw	t6, -24(sp)	! block 3
	mv	t0, zero	! block 3
	mv	t2, s0	! block 3
	subi	sp, sp, 112	! block 3
	sw	ra, 0(sp)	! block 3
	lw	tmp, 0(t6)	! block 3
	jalr	ra, tmp, 0	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 112	! block 3
	lw	t0, -28(sp)	! block 3
	flw	f1, 0(t0)	! block 3
	la	tmp, l.13332
	flw	f0, 0(tmp)	! block 3
	fless	t0, f0, f1	! block 3
	bne	t0, zero, beq_else.18334
	li	t0, 0	! block 5
	jal	zero, beq_cont.18335
beq_else.18334:
	la	tmp, l.13514
	flw	f0, 0(tmp)	! block 6
	fless	t0, f1, f0	! block 6
beq_cont.18335:
	bne	t0, zero, beq_else.18336
	li	t1, -1	! block 8
	slli	t2, s2, 2	! block 8
	lw	t0, -108(sp)	! block 8
	add	t0, t0, t2	! block 8
	sw	t1, 0(t0)	! block 8
	bne	s2, zero, beq_else.18337
	lw	s0, -4(sp)	! block 10
	lw	s1, -8(sp)	! block 10
	lw	s2, -12(sp)	! block 10
	ret
beq_else.18337:
	flw	f0, 0(s0)	! block 11
	lw	t0, -72(sp)	! block 11
	flw	f1, 0(t0)	! block 11
	fmul	f0, f0, f1	! block 11
	flw	f1, 4(s0)	! block 11
	lw	t0, -72(sp)	! block 11
	flw	f2, 4(t0)	! block 11
	fmul	f1, f1, f2	! block 11
	fadd	f0, f0, f1	! block 11
	flw	f1, 8(s0)	! block 11
	lw	t0, -72(sp)	! block 11
	flw	f2, 8(t0)	! block 11
	fmul	f1, f1, f2	! block 11
	fadd	f0, f0, f1	! block 11
	fneg	f1, f0	! block 11
	fispos	t0, f1	! block 11
	bne	t0, zero, beq_else.18338
	lw	s0, -4(sp)	! block 12
	lw	s1, -8(sp)	! block 12
	lw	s2, -12(sp)	! block 12
	ret
beq_else.18338:
	fsqr	f0, f1	! block 13
	fmul	f1, f0, f1	! block 13
	flw	f0, -96(sp)	! block 13
	fmul	f0, f1, f0	! block 13
	lw	t0, -92(sp)	! block 13
	flw	f1, 0(t0)	! block 13
	fmul	f1, f0, f1	! block 13
	lw	t0, -52(sp)	! block 13
	flw	f0, 0(t0)	! block 13
	fadd	f0, f0, f1	! block 13
	lw	t0, -52(sp)	! block 13
	fsw	f0, 0(t0)	! block 13
	lw	t0, -52(sp)	! block 13
	flw	f0, 4(t0)	! block 13
	fadd	f0, f0, f1	! block 13
	lw	t0, -52(sp)	! block 13
	fsw	f0, 4(t0)	! block 13
	lw	t0, -52(sp)	! block 13
	flw	f0, 8(t0)	! block 13
	fadd	f0, f0, f1	! block 13
	lw	s0, -4(sp)	! block 13
	lw	s1, -8(sp)	! block 13
	lw	s2, -12(sp)	! block 13
	lw	t0, -52(sp)	! block 13
	fsw	f0, 8(t0)	! block 13
	ret
beq_else.18336:
	lw	t0, -84(sp)	! block 9
	lw	t0, 0(t0)	! block 9
	sw	t0, -112(sp)	! block 9
	lw	t0, -112(sp)	! block 9
	slli	t1, t0, 2	! block 9
	lw	t0, -60(sp)	! block 9
	add	t0, t0, t1	! block 9
	lw	t0, 0(t0)	! block 9
	sw	t0, -116(sp)	! block 9
	lw	t0, -116(sp)	! block 9
	lw	t0, 8(t0)	! block 9
	sw	t0, -120(sp)	! block 9
	lw	t0, -116(sp)	! block 9
	lw	t0, 28(t0)	! block 9
	flw	f1, 0(t0)	! block 9
	flw	f0, -96(sp)	! block 9
	fmul	f0, f1, f0	! block 9
	fsw	f0, -124(sp)	! block 9
	lw	t0, -116(sp)	! block 9
	lw	t1, 4(t0)	! block 9
	li	t0, 1	! block 9
	bne	t1, t0, beq_else.18339
	lw	t0, -76(sp)	! block 14
	lw	t0, 0(t0)	! block 14
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 14
	fsw	f0, 0(s1)	! block 14
	fsw	f0, 4(s1)	! block 14
	fsw	f0, 8(s1)	! block 14
	subi	t1, t0, 1	! block 14
	slli	t0, t1, 2	! block 14
	add	t0, s0, t0	! block 14
	flw	f0, 0(t0)	! block 14
	fiszero	t0, f0	! block 14
	bne	t0, zero, beq_else.18341
	fispos	t0, f0	! block 16
	bne	t0, zero, beq_else.18343
	la	tmp, l.12877
	flw	f0, 0(tmp)	! block 18
	jal	zero, beq_cont.18344
beq_else.18343:
	la	tmp, l.12792
	flw	f0, 0(tmp)	! block 19
beq_cont.18344:
	jal	zero, beq_cont.18342
beq_else.18341:
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 17
beq_cont.18342:
	fneg	f0, f0	! block 21
	slli	t0, t1, 2	! block 21
	add	t0, s1, t0	! block 21
	fsw	f0, 0(t0)	! block 21
	jal	zero, beq_cont.18340
beq_else.18339:
	li	t0, 2	! block 15
	bne	t1, t0, beq_else.18345
	lw	t0, -116(sp)	! block 22
	lw	t0, 16(t0)	! block 22
	flw	f0, 0(t0)	! block 22
	fneg	f0, f0	! block 22
	fsw	f0, 0(s1)	! block 22
	lw	t0, -116(sp)	! block 22
	lw	t0, 16(t0)	! block 22
	flw	f0, 4(t0)	! block 22
	fneg	f0, f0	! block 22
	fsw	f0, 4(s1)	! block 22
	lw	t0, -116(sp)	! block 22
	lw	t0, 16(t0)	! block 22
	flw	f0, 8(t0)	! block 22
	fneg	f0, f0	! block 22
	fsw	f0, 8(s1)	! block 22
	jal	zero, beq_cont.18346
beq_else.18345:
	lw	t6, -88(sp)	! block 23
	lw	t0, -116(sp)	! block 23
	subi	sp, sp, 128	! block 23
	sw	ra, 0(sp)	! block 23
	lw	tmp, 0(t6)	! block 23
	jalr	ra, tmp, 0	! block 23
	lw	ra, 0(sp)	! block 23
	addi	sp, sp, 128	! block 23
beq_cont.18346:
beq_cont.18340:
	lw	t0, -80(sp)	! block 25
	flw	f0, 0(t0)	! block 25
	lw	t0, -40(sp)	! block 25
	fsw	f0, 0(t0)	! block 25
	lw	t0, -80(sp)	! block 25
	flw	f0, 4(t0)	! block 25
	lw	t0, -40(sp)	! block 25
	fsw	f0, 4(t0)	! block 25
	lw	t0, -80(sp)	! block 25
	flw	f0, 8(t0)	! block 25
	lw	t0, -40(sp)	! block 25
	fsw	f0, 8(t0)	! block 25
	lw	t6, -16(sp)	! block 25
	lw	t0, -116(sp)	! block 25
	lw	t1, -80(sp)	! block 25
	subi	sp, sp, 128	! block 25
	sw	ra, 0(sp)	! block 25
	lw	tmp, 0(t6)	! block 25
	jalr	ra, tmp, 0	! block 25
	lw	ra, 0(sp)	! block 25
	addi	sp, sp, 128	! block 25
	lw	t0, -112(sp)	! block 25
	slli	t1, t0, 2	! block 25
	lw	t0, -76(sp)	! block 25
	lw	t0, 0(t0)	! block 25
	add	t2, t1, t0	! block 25
	slli	t1, s2, 2	! block 25
	lw	t0, -108(sp)	! block 25
	add	t0, t0, t1	! block 25
	sw	t2, 0(t0)	! block 25
	lw	t0, -100(sp)	! block 25
	lw	t0, 4(t0)	! block 25
	slli	t1, s2, 2	! block 25
	add	t0, t0, t1	! block 25
	lw	t1, 0(t0)	! block 25
	lw	t0, -80(sp)	! block 25
	flw	f0, 0(t0)	! block 25
	fsw	f0, 0(t1)	! block 25
	lw	t0, -80(sp)	! block 25
	flw	f0, 4(t0)	! block 25
	fsw	f0, 4(t1)	! block 25
	lw	t0, -80(sp)	! block 25
	flw	f0, 8(t0)	! block 25
	fsw	f0, 8(t1)	! block 25
	lw	t0, -100(sp)	! block 25
	lw	t1, 12(t0)	! block 25
	lw	t0, -116(sp)	! block 25
	lw	t0, 28(t0)	! block 25
	flw	f0, 0(t0)	! block 25
	la	tmp, l.13574
	flw	f1, 0(tmp)	! block 25
	fless	t0, f0, f1	! block 25
	li	t2, 0	! block 25
	bne	t0, zero, beq_else.18347
	li	t2, 1	! block 26
	slli	t0, s2, 2	! block 26
	add	t0, t1, t0	! block 26
	sw	t2, 0(t0)	! block 26
	lw	t0, -100(sp)	! block 26
	lw	t2, 16(t0)	! block 26
	slli	t0, s2, 2	! block 26
	add	t0, t2, t0	! block 26
	lw	t1, 0(t0)	! block 26
	lw	t0, -32(sp)	! block 26
	flw	f0, 0(t0)	! block 26
	fsw	f0, 0(t1)	! block 26
	lw	t0, -32(sp)	! block 26
	flw	f0, 4(t0)	! block 26
	fsw	f0, 4(t1)	! block 26
	lw	t0, -32(sp)	! block 26
	flw	f0, 8(t0)	! block 26
	fsw	f0, 8(t1)	! block 26
	slli	t0, s2, 2	! block 26
	add	t0, t2, t0	! block 26
	lw	t0, 0(t0)	! block 26
	la	tmp, l.13698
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
	lw	t0, 28(t0)	! block 26
	slli	t1, s2, 2	! block 26
	add	t0, t0, t1	! block 26
	lw	t0, 0(t0)	! block 26
	flw	f0, 0(s1)	! block 26
	fsw	f0, 0(t0)	! block 26
	flw	f0, 4(s1)	! block 26
	fsw	f0, 4(t0)	! block 26
	flw	f0, 8(s1)	! block 26
	fsw	f0, 8(t0)	! block 26
	jal	zero, beq_cont.18348
beq_else.18347:
	slli	t0, s2, 2	! block 27
	add	t0, t1, t0	! block 27
	sw	t2, 0(t0)	! block 27
beq_cont.18348:
	la	tmp, l.13712
	flw	f5, 0(tmp)	! block 28
	flw	f3, 0(s0)	! block 28
	flw	f4, 0(s1)	! block 28
	fmul	f0, f3, f4	! block 28
	flw	f1, 4(s0)	! block 28
	flw	f2, 4(s1)	! block 28
	fmul	f1, f1, f2	! block 28
	fadd	f0, f0, f1	! block 28
	flw	f1, 8(s0)	! block 28
	flw	f2, 8(s1)	! block 28
	fmul	f1, f1, f2	! block 28
	fadd	f0, f0, f1	! block 28
	fmul	f2, f5, f0	! block 28
	fmul	f0, f4, f2	! block 28
	fadd	f0, f0, f3	! block 28
	fsw	f0, 0(s0)	! block 28
	flw	f0, 4(s0)	! block 28
	flw	f1, 4(s1)	! block 28
	fmul	f1, f1, f2	! block 28
	fadd	f0, f0, f1	! block 28
	fsw	f0, 4(s0)	! block 28
	flw	f0, 8(s0)	! block 28
	flw	f1, 8(s1)	! block 28
	fmul	f1, f1, f2	! block 28
	fadd	f0, f0, f1	! block 28
	fsw	f0, 8(s0)	! block 28
	lw	t0, -116(sp)	! block 28
	lw	t0, 28(t0)	! block 28
	flw	f1, 4(t0)	! block 28
	flw	f0, -96(sp)	! block 28
	fmul	f0, f1, f0	! block 28
	fsw	f0, -128(sp)	! block 28
	lw	t0, -56(sp)	! block 28
	lw	t1, 0(t0)	! block 28
	lw	t6, -44(sp)	! block 28
	mv	t0, zero	! block 28
	subi	sp, sp, 136	! block 28
	sw	ra, 0(sp)	! block 28
	lw	tmp, 0(t6)	! block 28
	jalr	ra, tmp, 0	! block 28
	lw	ra, 0(sp)	! block 28
	addi	sp, sp, 136	! block 28
	bne	t0, zero, beq_else.18349
	flw	f0, 0(s1)	! block 29
	lw	t0, -72(sp)	! block 29
	flw	f1, 0(t0)	! block 29
	fmul	f0, f0, f1	! block 29
	flw	f1, 4(s1)	! block 29
	lw	t0, -72(sp)	! block 29
	flw	f2, 4(t0)	! block 29
	fmul	f1, f1, f2	! block 29
	fadd	f0, f0, f1	! block 29
	flw	f1, 8(s1)	! block 29
	lw	t0, -72(sp)	! block 29
	flw	f2, 8(t0)	! block 29
	fmul	f1, f1, f2	! block 29
	fadd	f0, f0, f1	! block 29
	fneg	f1, f0	! block 29
	flw	f0, -124(sp)	! block 29
	fmul	f2, f1, f0	! block 29
	flw	f0, 0(s0)	! block 29
	lw	t0, -72(sp)	! block 29
	flw	f1, 0(t0)	! block 29
	fmul	f0, f0, f1	! block 29
	flw	f1, 4(s0)	! block 29
	lw	t0, -72(sp)	! block 29
	flw	f3, 4(t0)	! block 29
	fmul	f1, f1, f3	! block 29
	fadd	f0, f0, f1	! block 29
	flw	f1, 8(s0)	! block 29
	lw	t0, -72(sp)	! block 29
	flw	f3, 8(t0)	! block 29
	fmul	f1, f1, f3	! block 29
	fadd	f0, f0, f1	! block 29
	fneg	f3, f0	! block 29
	fispos	t0, f2	! block 29
	bne	t0, zero, beq_else.18351
	jal	zero, beq_cont.18352
beq_else.18351:
	lw	t0, -52(sp)	! block 32
	flw	f0, 0(t0)	! block 32
	lw	t0, -32(sp)	! block 32
	flw	f1, 0(t0)	! block 32
	fmul	f1, f1, f2	! block 32
	fadd	f0, f0, f1	! block 32
	lw	t0, -52(sp)	! block 32
	fsw	f0, 0(t0)	! block 32
	lw	t0, -52(sp)	! block 32
	flw	f0, 4(t0)	! block 32
	lw	t0, -32(sp)	! block 32
	flw	f1, 4(t0)	! block 32
	fmul	f1, f1, f2	! block 32
	fadd	f0, f0, f1	! block 32
	lw	t0, -52(sp)	! block 32
	fsw	f0, 4(t0)	! block 32
	lw	t0, -52(sp)	! block 32
	flw	f0, 8(t0)	! block 32
	lw	t0, -32(sp)	! block 32
	flw	f1, 8(t0)	! block 32
	fmul	f1, f1, f2	! block 32
	fadd	f0, f0, f1	! block 32
	lw	t0, -52(sp)	! block 32
	fsw	f0, 8(t0)	! block 32
beq_cont.18352:
	fispos	t0, f3	! block 33
	bne	t0, zero, beq_else.18353
	jal	zero, beq_cont.18354
beq_else.18353:
	fsqr	f0, f3	! block 35
	fsqr	f1, f0	! block 35
	flw	f0, -128(sp)	! block 35
	fmul	f1, f1, f0	! block 35
	lw	t0, -52(sp)	! block 35
	flw	f0, 0(t0)	! block 35
	fadd	f0, f0, f1	! block 35
	lw	t0, -52(sp)	! block 35
	fsw	f0, 0(t0)	! block 35
	lw	t0, -52(sp)	! block 35
	flw	f0, 4(t0)	! block 35
	fadd	f0, f0, f1	! block 35
	lw	t0, -52(sp)	! block 35
	fsw	f0, 4(t0)	! block 35
	lw	t0, -52(sp)	! block 35
	flw	f0, 8(t0)	! block 35
	fadd	f0, f0, f1	! block 35
	lw	t0, -52(sp)	! block 35
	fsw	f0, 8(t0)	! block 35
beq_cont.18354:
	jal	zero, beq_cont.18350
beq_else.18349:
beq_cont.18350:
	lw	t0, -80(sp)	! block 37
	flw	f0, 0(t0)	! block 37
	lw	t0, -36(sp)	! block 37
	fsw	f0, 0(t0)	! block 37
	lw	t0, -80(sp)	! block 37
	flw	f0, 4(t0)	! block 37
	lw	t0, -36(sp)	! block 37
	fsw	f0, 4(t0)	! block 37
	lw	t0, -80(sp)	! block 37
	flw	f0, 8(t0)	! block 37
	lw	t0, -36(sp)	! block 37
	fsw	f0, 8(t0)	! block 37
	lw	t0, -68(sp)	! block 37
	lw	t0, 0(t0)	! block 37
	subi	t1, t0, 1	! block 37
	lw	t6, -48(sp)	! block 37
	lw	t0, -80(sp)	! block 37
	subi	sp, sp, 136	! block 37
	sw	ra, 0(sp)	! block 37
	lw	tmp, 0(t6)	! block 37
	jalr	ra, tmp, 0	! block 37
	lw	ra, 0(sp)	! block 37
	addi	sp, sp, 136	! block 37
	lw	t0, -64(sp)	! block 37
	lw	t0, 0(t0)	! block 37
	subi	t0, t0, 1	! block 37
	lw	t6, -20(sp)	! block 37
	mv	t1, s0	! block 37
	flw	f0, -124(sp)	! block 37
	flw	f1, -128(sp)	! block 37
	subi	sp, sp, 136	! block 37
	sw	ra, 0(sp)	! block 37
	lw	tmp, 0(t6)	! block 37
	jalr	ra, tmp, 0	! block 37
	lw	ra, 0(sp)	! block 37
	addi	sp, sp, 136	! block 37
	la	tmp, l.13763
	flw	f1, 0(tmp)	! block 37
	flw	f0, -96(sp)	! block 37
	fless	t0, f1, f0	! block 37
	bne	t0, zero, beq_else.18355
	lw	s0, -4(sp)	! block 38
	lw	s1, -8(sp)	! block 38
	lw	s2, -12(sp)	! block 38
	ret
beq_else.18355:
	li	t0, 4	! block 39
	blt	s2, t0, bge_else.18356
	jal	zero, bge_cont.18357
bge_else.18356:
	addi	t0, s2, 1	! block 41
	li	t1, -1	! block 41
	slli	t2, t0, 2	! block 41
	lw	t0, -108(sp)	! block 41
	add	t0, t0, t2	! block 41
	sw	t1, 0(t0)	! block 41
bge_cont.18357:
	li	t1, 2	! block 42
	lw	t0, -120(sp)	! block 42
	bne	t0, t1, beq_else.18358
	la	tmp, l.12792
	flw	f0, 0(tmp)	! block 43
	lw	t0, -116(sp)	! block 43
	lw	t0, 28(t0)	! block 43
	flw	f1, 0(t0)	! block 43
	fsub	f1, f0, f1	! block 43
	flw	f0, -96(sp)	! block 43
	fmul	f1, f1, f0	! block 43
	addi	t1, s2, 1	! block 43
	lw	t0, -28(sp)	! block 43
	flw	f2, 0(t0)	! block 43
	flw	f0, -104(sp)	! block 43
	fadd	f0, f2, f0	! block 43
	mv	t0, s0	! block 43
	lw	t2, -100(sp)	! block 43
	mv	s2, t1	! block 43
	fsw	f1, -96(sp)	! block 43
	mv	s0, t0	! block 43
	sw	t2, -100(sp)	! block 43
	fsw	f0, -104(sp)	! block 43
	beq zero, zero, 	loop.13653
beq_else.18358:
	lw	s0, -4(sp)	! block 44
	lw	s1, -8(sp)	! block 44
	lw	s2, -12(sp)	! block 44
	ret
bge_else.18333:
	lw	s0, -4(sp)	! block 4
	lw	s1, -8(sp)	! block 4
	lw	s2, -12(sp)	! block 4
	ret
trace_diffuse_ray.2871:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	mv	t1, t6	! block 1
	sw	t0, -16(sp)	! block 1
	fsw	f0, -20(sp)	! block 1
	lw	t0, 56(t1)	! block 1
	sw	t0, -24(sp)	! block 1
	lw	t6, 52(t1)	! block 1
	lw	s1, 48(t1)	! block 1
	lw	s2, 44(t1)	! block 1
	lw	t0, 40(t1)	! block 1
	sw	t0, -28(sp)	! block 1
	lw	t0, 36(t1)	! block 1
	sw	t0, -32(sp)	! block 1
	lw	t0, 32(t1)	! block 1
	sw	t0, -36(sp)	! block 1
	lw	s0, 28(t1)	! block 1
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
	la	tmp, l.13481
	flw	f0, 0(tmp)	! block 1
	fsw	f0, 0(s1)	! block 1
	lw	t0, -32(sp)	! block 1
	lw	t1, 0(t0)	! block 1
	mv	t0, zero	! block 1
	lw	t2, -16(sp)	! block 1
	subi	sp, sp, 64	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 64	! block 1
	flw	f1, 0(s1)	! block 1
	la	tmp, l.13332
	flw	f0, 0(tmp)	! block 1
	fless	t0, f0, f1	! block 1
	bne	t0, zero, beq_else.18359
	li	t0, 0	! block 2
	jal	zero, beq_cont.18360
beq_else.18359:
	la	tmp, l.13514
	flw	f0, 0(tmp)	! block 3
	fless	t0, f1, f0	! block 3
beq_cont.18360:
	bne	t0, zero, beq_else.18361
	lw	s0, -4(sp)	! block 5
	lw	s1, -8(sp)	! block 5
	lw	s2, -12(sp)	! block 5
	ret
beq_else.18361:
	lw	t0, -52(sp)	! block 6
	lw	t0, 0(t0)	! block 6
	slli	t1, t0, 2	! block 6
	lw	t0, -36(sp)	! block 6
	add	t0, t0, t1	! block 6
	lw	s1, 0(t0)	! block 6
	lw	t0, -16(sp)	! block 6
	lw	t2, 0(t0)	! block 6
	lw	t1, 4(s1)	! block 6
	li	t0, 1	! block 6
	bne	t1, t0, beq_else.18362
	lw	t0, -44(sp)	! block 7
	lw	t0, 0(t0)	! block 7
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 7
	fsw	f0, 0(s0)	! block 7
	fsw	f0, 4(s0)	! block 7
	fsw	f0, 8(s0)	! block 7
	subi	t1, t0, 1	! block 7
	slli	t0, t1, 2	! block 7
	add	t0, t2, t0	! block 7
	flw	f0, 0(t0)	! block 7
	fiszero	t0, f0	! block 7
	bne	t0, zero, beq_else.18364
	fispos	t0, f0	! block 9
	bne	t0, zero, beq_else.18366
	la	tmp, l.12877
	flw	f0, 0(tmp)	! block 11
	jal	zero, beq_cont.18367
beq_else.18366:
	la	tmp, l.12792
	flw	f0, 0(tmp)	! block 12
beq_cont.18367:
	jal	zero, beq_cont.18365
beq_else.18364:
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 10
beq_cont.18365:
	fneg	f0, f0	! block 14
	slli	t0, t1, 2	! block 14
	add	t0, s0, t0	! block 14
	fsw	f0, 0(t0)	! block 14
	jal	zero, beq_cont.18363
beq_else.18362:
	li	t0, 2	! block 8
	bne	t1, t0, beq_else.18368
	lw	t0, 16(s1)	! block 15
	flw	f0, 0(t0)	! block 15
	fneg	f0, f0	! block 15
	fsw	f0, 0(s0)	! block 15
	lw	t0, 16(s1)	! block 15
	flw	f0, 4(t0)	! block 15
	fneg	f0, f0	! block 15
	fsw	f0, 4(s0)	! block 15
	lw	t0, 16(s1)	! block 15
	flw	f0, 8(t0)	! block 15
	fneg	f0, f0	! block 15
	fsw	f0, 8(s0)	! block 15
	jal	zero, beq_cont.18369
beq_else.18368:
	lw	t6, -56(sp)	! block 16
	mv	t0, s1	! block 16
	subi	sp, sp, 64	! block 16
	sw	ra, 0(sp)	! block 16
	lw	tmp, 0(t6)	! block 16
	jalr	ra, tmp, 0	! block 16
	lw	ra, 0(sp)	! block 16
	addi	sp, sp, 64	! block 16
beq_cont.18369:
beq_cont.18363:
	lw	t6, -24(sp)	! block 18
	mv	t0, s1	! block 18
	lw	t1, -48(sp)	! block 18
	subi	sp, sp, 64	! block 18
	sw	ra, 0(sp)	! block 18
	lw	tmp, 0(t6)	! block 18
	jalr	ra, tmp, 0	! block 18
	lw	ra, 0(sp)	! block 18
	addi	sp, sp, 64	! block 18
	lw	t0, -32(sp)	! block 18
	lw	t1, 0(t0)	! block 18
	lw	t6, -28(sp)	! block 18
	mv	t0, zero	! block 18
	subi	sp, sp, 64	! block 18
	sw	ra, 0(sp)	! block 18
	lw	tmp, 0(t6)	! block 18
	jalr	ra, tmp, 0	! block 18
	lw	ra, 0(sp)	! block 18
	addi	sp, sp, 64	! block 18
	bne	t0, zero, beq_else.18370
	flw	f0, 0(s0)	! block 19
	lw	t0, -40(sp)	! block 19
	flw	f1, 0(t0)	! block 19
	fmul	f0, f0, f1	! block 19
	flw	f1, 4(s0)	! block 19
	lw	t0, -40(sp)	! block 19
	flw	f2, 4(t0)	! block 19
	fmul	f1, f1, f2	! block 19
	fadd	f0, f0, f1	! block 19
	flw	f1, 8(s0)	! block 19
	lw	t0, -40(sp)	! block 19
	flw	f2, 8(t0)	! block 19
	fmul	f1, f1, f2	! block 19
	fadd	f0, f0, f1	! block 19
	fneg	f0, f0	! block 19
	fispos	t0, f0	! block 19
	bne	t0, zero, beq_else.18371
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 21
	jal	zero, beq_cont.18372
beq_else.18371:
beq_cont.18372:
	flw	f1, -20(sp)	! block 23
	fmul	f0, f0, f1	! block 23
	lw	t0, 28(s1)	! block 23
	flw	f1, 0(t0)	! block 23
	fmul	f2, f0, f1	! block 23
	lw	t0, -60(sp)	! block 23
	flw	f0, 0(t0)	! block 23
	flw	f1, 0(s2)	! block 23
	fmul	f1, f1, f2	! block 23
	fadd	f0, f0, f1	! block 23
	lw	t0, -60(sp)	! block 23
	fsw	f0, 0(t0)	! block 23
	lw	t0, -60(sp)	! block 23
	flw	f0, 4(t0)	! block 23
	flw	f1, 4(s2)	! block 23
	fmul	f1, f1, f2	! block 23
	fadd	f0, f0, f1	! block 23
	lw	t0, -60(sp)	! block 23
	fsw	f0, 4(t0)	! block 23
	lw	t0, -60(sp)	! block 23
	flw	f0, 8(t0)	! block 23
	flw	f1, 8(s2)	! block 23
	fmul	f1, f1, f2	! block 23
	fadd	f0, f0, f1	! block 23
	lw	s0, -4(sp)	! block 23
	lw	s1, -8(sp)	! block 23
	lw	s2, -12(sp)	! block 23
	lw	t0, -60(sp)	! block 23
	fsw	f0, 8(t0)	! block 23
	ret
beq_else.18370:
	lw	s0, -4(sp)	! block 20
	lw	s1, -8(sp)	! block 20
	lw	s2, -12(sp)	! block 20
	ret
iter_trace_diffuse_rays.2874:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	fsw	f8, -16(sp)	! block 1
	mv	t4, t0	! block 1
	lw	t0, 48(t6)	! block 1
	sw	t0, -20(sp)	! block 1
	lw	s1, 44(t6)	! block 1
	lw	t0, 40(t6)	! block 1
	sw	t0, -24(sp)	! block 1
	lw	t0, 36(t6)	! block 1
	sw	t0, -28(sp)	! block 1
	lw	t0, 32(t6)	! block 1
	sw	t0, -32(sp)	! block 1
	lw	s2, 28(t6)	! block 1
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
	lw	s0, 4(t6)	! block 1
	sw	t4, -56(sp)	! block 1
	sw	t1, -60(sp)	! block 1
	sw	t2, -64(sp)	! block 1
	sw	t3, -68(sp)	! block 1
loop.13820:
	lw	t0, -68(sp)	! block 2
	blt	t0, zero, bge_else.18373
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
	bne	t0, zero, beq_else.18374
	lw	t0, -68(sp)	! block 5
	slli	t1, t0, 2	! block 5
	lw	t0, -56(sp)	! block 5
	add	t0, t0, t1	! block 5
	lw	t0, 0(t0)	! block 5
	sw	t0, -72(sp)	! block 5
	la	tmp, l.13851
	flw	f0, 0(tmp)	! block 5
	finv	f0, f0	! block 5
	fmul	f8, f1, f0	! block 5
	lw	t6, -40(sp)	! block 5
	lw	t0, -72(sp)	! block 5
	subi	sp, sp, 80	! block 5
	sw	ra, 0(sp)	! block 5
	lw	tmp, 0(t6)	! block 5
	jalr	ra, tmp, 0	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 80	! block 5
	bne	t0, zero, beq_else.18376
	jal	zero, beq_cont.18377
beq_else.18376:
	lw	t0, -48(sp)	! block 8
	lw	t0, 0(t0)	! block 8
	slli	t1, t0, 2	! block 8
	lw	t0, -32(sp)	! block 8
	add	t0, t0, t1	! block 8
	lw	t0, 0(t0)	! block 8
	sw	t0, -76(sp)	! block 8
	lw	t0, -72(sp)	! block 8
	lw	t1, 0(t0)	! block 8
	lw	t6, -52(sp)	! block 8
	lw	t0, -76(sp)	! block 8
	subi	sp, sp, 80	! block 8
	sw	ra, 0(sp)	! block 8
	lw	tmp, 0(t6)	! block 8
	jalr	ra, tmp, 0	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 80	! block 8
	lw	t6, -20(sp)	! block 8
	lw	t0, -76(sp)	! block 8
	lw	t1, -44(sp)	! block 8
	subi	sp, sp, 80	! block 8
	sw	ra, 0(sp)	! block 8
	lw	tmp, 0(t6)	! block 8
	jalr	ra, tmp, 0	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 80	! block 8
	lw	t0, -28(sp)	! block 8
	lw	t1, 0(t0)	! block 8
	lw	t6, -24(sp)	! block 8
	mv	t0, zero	! block 8
	subi	sp, sp, 80	! block 8
	sw	ra, 0(sp)	! block 8
	lw	tmp, 0(t6)	! block 8
	jalr	ra, tmp, 0	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 80	! block 8
	bne	t0, zero, beq_else.18378
	flw	f0, 0(s2)	! block 9
	lw	t0, -36(sp)	! block 9
	flw	f1, 0(t0)	! block 9
	fmul	f0, f0, f1	! block 9
	flw	f1, 4(s2)	! block 9
	lw	t0, -36(sp)	! block 9
	flw	f2, 4(t0)	! block 9
	fmul	f1, f1, f2	! block 9
	fadd	f0, f0, f1	! block 9
	flw	f1, 8(s2)	! block 9
	lw	t0, -36(sp)	! block 9
	flw	f2, 8(t0)	! block 9
	fmul	f1, f1, f2	! block 9
	fadd	f0, f0, f1	! block 9
	fneg	f0, f0	! block 9
	fispos	t0, f0	! block 9
	bne	t0, zero, beq_else.18380
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 11
	jal	zero, beq_cont.18381
beq_else.18380:
beq_cont.18381:
	fmul	f0, f8, f0	! block 13
	lw	t0, -76(sp)	! block 13
	lw	t0, 28(t0)	! block 13
	flw	f1, 0(t0)	! block 13
	fmul	f2, f0, f1	! block 13
	flw	f0, 0(s0)	! block 13
	flw	f1, 0(s1)	! block 13
	fmul	f1, f1, f2	! block 13
	fadd	f0, f0, f1	! block 13
	fsw	f0, 0(s0)	! block 13
	flw	f0, 4(s0)	! block 13
	flw	f1, 4(s1)	! block 13
	fmul	f1, f1, f2	! block 13
	fadd	f0, f0, f1	! block 13
	fsw	f0, 4(s0)	! block 13
	flw	f0, 8(s0)	! block 13
	flw	f1, 8(s1)	! block 13
	fmul	f1, f1, f2	! block 13
	fadd	f0, f0, f1	! block 13
	fsw	f0, 8(s0)	! block 13
	jal	zero, beq_cont.18379
beq_else.18378:
beq_cont.18379:
beq_cont.18377:
	jal	zero, beq_cont.18375
beq_else.18374:
	lw	t0, -68(sp)	! block 6
	addi	t0, t0, 1	! block 6
	slli	t1, t0, 2	! block 6
	lw	t0, -56(sp)	! block 6
	add	t0, t0, t1	! block 6
	lw	t0, 0(t0)	! block 6
	sw	t0, -80(sp)	! block 6
	la	tmp, l.13829
	flw	f0, 0(tmp)	! block 6
	finv	f0, f0	! block 6
	fmul	f8, f1, f0	! block 6
	lw	t6, -40(sp)	! block 6
	lw	t0, -80(sp)	! block 6
	subi	sp, sp, 88	! block 6
	sw	ra, 0(sp)	! block 6
	lw	tmp, 0(t6)	! block 6
	jalr	ra, tmp, 0	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 88	! block 6
	bne	t0, zero, beq_else.18382
	jal	zero, beq_cont.18383
beq_else.18382:
	lw	t0, -48(sp)	! block 17
	lw	t0, 0(t0)	! block 17
	slli	t1, t0, 2	! block 17
	lw	t0, -32(sp)	! block 17
	add	t0, t0, t1	! block 17
	lw	t0, 0(t0)	! block 17
	sw	t0, -84(sp)	! block 17
	lw	t0, -80(sp)	! block 17
	lw	t1, 0(t0)	! block 17
	lw	t6, -52(sp)	! block 17
	lw	t0, -84(sp)	! block 17
	subi	sp, sp, 88	! block 17
	sw	ra, 0(sp)	! block 17
	lw	tmp, 0(t6)	! block 17
	jalr	ra, tmp, 0	! block 17
	lw	ra, 0(sp)	! block 17
	addi	sp, sp, 88	! block 17
	lw	t6, -20(sp)	! block 17
	lw	t0, -84(sp)	! block 17
	lw	t1, -44(sp)	! block 17
	subi	sp, sp, 88	! block 17
	sw	ra, 0(sp)	! block 17
	lw	tmp, 0(t6)	! block 17
	jalr	ra, tmp, 0	! block 17
	lw	ra, 0(sp)	! block 17
	addi	sp, sp, 88	! block 17
	lw	t0, -28(sp)	! block 17
	lw	t1, 0(t0)	! block 17
	lw	t6, -24(sp)	! block 17
	mv	t0, zero	! block 17
	subi	sp, sp, 88	! block 17
	sw	ra, 0(sp)	! block 17
	lw	tmp, 0(t6)	! block 17
	jalr	ra, tmp, 0	! block 17
	lw	ra, 0(sp)	! block 17
	addi	sp, sp, 88	! block 17
	bne	t0, zero, beq_else.18384
	flw	f0, 0(s2)	! block 18
	lw	t0, -36(sp)	! block 18
	flw	f1, 0(t0)	! block 18
	fmul	f0, f0, f1	! block 18
	flw	f1, 4(s2)	! block 18
	lw	t0, -36(sp)	! block 18
	flw	f2, 4(t0)	! block 18
	fmul	f1, f1, f2	! block 18
	fadd	f0, f0, f1	! block 18
	flw	f1, 8(s2)	! block 18
	lw	t0, -36(sp)	! block 18
	flw	f2, 8(t0)	! block 18
	fmul	f1, f1, f2	! block 18
	fadd	f0, f0, f1	! block 18
	fneg	f0, f0	! block 18
	fispos	t0, f0	! block 18
	bne	t0, zero, beq_else.18386
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 20
	jal	zero, beq_cont.18387
beq_else.18386:
beq_cont.18387:
	fmul	f0, f8, f0	! block 22
	lw	t0, -84(sp)	! block 22
	lw	t0, 28(t0)	! block 22
	flw	f1, 0(t0)	! block 22
	fmul	f2, f0, f1	! block 22
	flw	f0, 0(s0)	! block 22
	flw	f1, 0(s1)	! block 22
	fmul	f1, f1, f2	! block 22
	fadd	f0, f0, f1	! block 22
	fsw	f0, 0(s0)	! block 22
	flw	f0, 4(s0)	! block 22
	flw	f1, 4(s1)	! block 22
	fmul	f1, f1, f2	! block 22
	fadd	f0, f0, f1	! block 22
	fsw	f0, 4(s0)	! block 22
	flw	f0, 8(s0)	! block 22
	flw	f1, 8(s1)	! block 22
	fmul	f1, f1, f2	! block 22
	fadd	f0, f0, f1	! block 22
	fsw	f0, 8(s0)	! block 22
	jal	zero, beq_cont.18385
beq_else.18384:
beq_cont.18385:
beq_cont.18383:
beq_cont.18375:
	lw	t0, -68(sp)	! block 25
	subi	t2, t0, 2	! block 25
	lw	t3, -56(sp)	! block 25
	lw	t0, -60(sp)	! block 25
	lw	t1, -64(sp)	! block 25
	sw	t3, -56(sp)	! block 25
	sw	t0, -60(sp)	! block 25
	sw	t1, -64(sp)	! block 25
	sw	t2, -68(sp)	! block 25
	beq zero, zero, 	loop.13820
bge_else.18373:
	lw	s0, -4(sp)	! block 4
	lw	s1, -8(sp)	! block 4
	lw	s2, -12(sp)	! block 4
	flw	f8, -16(sp)	! block 4
	ret
trace_diffuse_rays.2879:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	mv	s1, t0	! block 1
	sw	t1, -16(sp)	! block 1
	mv	s0, t2	! block 1
	lw	t0, 16(t6)	! block 1
	sw	t0, -20(sp)	! block 1
	lw	t2, 12(t6)	! block 1
	lw	t0, 8(t6)	! block 1
	lw	t1, 4(t6)	! block 1
	flw	f0, 0(s0)	! block 1
	fsw	f0, 0(t2)	! block 1
	flw	f0, 4(s0)	! block 1
	fsw	f0, 4(t2)	! block 1
	flw	f0, 8(s0)	! block 1
	fsw	f0, 8(t2)	! block 1
	lw	t1, 0(t1)	! block 1
	subi	t1, t1, 1	! block 1
	mv	t6, t0	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	mv	s2, s1	! block 1
	lw	s1, -16(sp)	! block 1
	sw	s0, -24(sp)	! block 1
	li	s0, 118	! block 1
loop.13883:
	blt	s0, zero, bge_else.18388
	slli	t0, s0, 2	! block 3
	add	t0, s2, t0	! block 3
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
	bne	t0, zero, beq_else.18389
	slli	t0, s0, 2	! block 5
	add	t0, s2, t0	! block 5
	lw	t0, 0(t0)	! block 5
	la	tmp, l.13851
	flw	f0, 0(tmp)	! block 5
	finv	f0, f0	! block 5
	fmul	f0, f1, f0	! block 5
	lw	t6, -20(sp)	! block 5
	subi	sp, sp, 32	! block 5
	sw	ra, 0(sp)	! block 5
	lw	tmp, 0(t6)	! block 5
	jalr	ra, tmp, 0	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 32	! block 5
	jal	zero, beq_cont.18390
beq_else.18389:
	addi	t0, s0, 1	! block 6
	slli	t0, t0, 2	! block 6
	add	t0, s2, t0	! block 6
	lw	t0, 0(t0)	! block 6
	la	tmp, l.13829
	flw	f0, 0(tmp)	! block 6
	finv	f0, f0	! block 6
	fmul	f0, f1, f0	! block 6
	lw	t6, -20(sp)	! block 6
	subi	sp, sp, 32	! block 6
	sw	ra, 0(sp)	! block 6
	lw	tmp, 0(t6)	! block 6
	jalr	ra, tmp, 0	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 32	! block 6
beq_cont.18390:
	subi	t0, s0, 2	! block 7
	mv	t2, s2	! block 7
	mv	t1, s1	! block 7
	lw	t3, -24(sp)	! block 7
	mv	s2, t2	! block 7
	mv	s1, t1	! block 7
	sw	t3, -24(sp)	! block 7
	mv	s0, t0	! block 7
	beq zero, zero, 	loop.13883
bge_else.18388:
	lw	s0, -4(sp)	! block 4
	lw	s1, -8(sp)	! block 4
	lw	s2, -12(sp)	! block 4
	ret
trace_diffuse_ray_80percent.2883:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	sw	t0, -16(sp)	! block 1
	sw	t1, -20(sp)	! block 1
	mv	s0, t2	! block 1
	lw	s1, 20(t6)	! block 1
	lw	s2, 16(t6)	! block 1
	lw	t0, 12(t6)	! block 1
	sw	t0, -24(sp)	! block 1
	lw	t0, 8(t6)	! block 1
	sw	t0, -28(sp)	! block 1
	lw	t0, 4(t6)	! block 1
	sw	t0, -32(sp)	! block 1
	lw	t0, -16(sp)	! block 1
	bne	t0, zero, beq_else.18391
	jal	zero, beq_cont.18392
beq_else.18391:
	lw	t0, -32(sp)	! block 3
	lw	t0, 0(t0)	! block 3
	sw	t0, -36(sp)	! block 3
	flw	f0, 0(s0)	! block 3
	fsw	f0, 0(s1)	! block 3
	flw	f0, 4(s0)	! block 3
	fsw	f0, 4(s1)	! block 3
	flw	f0, 8(s0)	! block 3
	fsw	f0, 8(s1)	! block 3
	lw	t0, -24(sp)	! block 3
	lw	t0, 0(t0)	! block 3
	subi	t1, t0, 1	! block 3
	mv	t6, s2	! block 3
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
	lw	t1, -20(sp)	! block 3
	mv	t2, s0	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	lw	tmp, 0(t6)	! block 3
	jalr	ra, tmp, 0	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
beq_cont.18392:
	li	t1, 1	! block 4
	lw	t0, -16(sp)	! block 4
	bne	t0, t1, beq_else.18393
	jal	zero, beq_cont.18394
beq_else.18393:
	lw	t0, -32(sp)	! block 6
	lw	t0, 4(t0)	! block 6
	sw	t0, -40(sp)	! block 6
	flw	f0, 0(s0)	! block 6
	fsw	f0, 0(s1)	! block 6
	flw	f0, 4(s0)	! block 6
	fsw	f0, 4(s1)	! block 6
	flw	f0, 8(s0)	! block 6
	fsw	f0, 8(s1)	! block 6
	lw	t0, -24(sp)	! block 6
	lw	t0, 0(t0)	! block 6
	subi	t1, t0, 1	! block 6
	mv	t6, s2	! block 6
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
	lw	t1, -20(sp)	! block 6
	mv	t2, s0	! block 6
	subi	sp, sp, 48	! block 6
	sw	ra, 0(sp)	! block 6
	lw	tmp, 0(t6)	! block 6
	jalr	ra, tmp, 0	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 48	! block 6
beq_cont.18394:
	li	t1, 2	! block 7
	lw	t0, -16(sp)	! block 7
	bne	t0, t1, beq_else.18395
	jal	zero, beq_cont.18396
beq_else.18395:
	lw	t0, -32(sp)	! block 9
	lw	t0, 8(t0)	! block 9
	sw	t0, -44(sp)	! block 9
	flw	f0, 0(s0)	! block 9
	fsw	f0, 0(s1)	! block 9
	flw	f0, 4(s0)	! block 9
	fsw	f0, 4(s1)	! block 9
	flw	f0, 8(s0)	! block 9
	fsw	f0, 8(s1)	! block 9
	lw	t0, -24(sp)	! block 9
	lw	t0, 0(t0)	! block 9
	subi	t1, t0, 1	! block 9
	mv	t6, s2	! block 9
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
	lw	t1, -20(sp)	! block 9
	mv	t2, s0	! block 9
	subi	sp, sp, 48	! block 9
	sw	ra, 0(sp)	! block 9
	lw	tmp, 0(t6)	! block 9
	jalr	ra, tmp, 0	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 48	! block 9
beq_cont.18396:
	li	t1, 3	! block 10
	lw	t0, -16(sp)	! block 10
	bne	t0, t1, beq_else.18397
	jal	zero, beq_cont.18398
beq_else.18397:
	lw	t0, -32(sp)	! block 12
	lw	t0, 12(t0)	! block 12
	sw	t0, -48(sp)	! block 12
	flw	f0, 0(s0)	! block 12
	fsw	f0, 0(s1)	! block 12
	flw	f0, 4(s0)	! block 12
	fsw	f0, 4(s1)	! block 12
	flw	f0, 8(s0)	! block 12
	fsw	f0, 8(s1)	! block 12
	lw	t0, -24(sp)	! block 12
	lw	t0, 0(t0)	! block 12
	subi	t1, t0, 1	! block 12
	mv	t6, s2	! block 12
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
	lw	t1, -20(sp)	! block 12
	mv	t2, s0	! block 12
	subi	sp, sp, 56	! block 12
	sw	ra, 0(sp)	! block 12
	lw	tmp, 0(t6)	! block 12
	jalr	ra, tmp, 0	! block 12
	lw	ra, 0(sp)	! block 12
	addi	sp, sp, 56	! block 12
beq_cont.18398:
	li	t1, 4	! block 13
	lw	t0, -16(sp)	! block 13
	bne	t0, t1, beq_else.18399
	lw	s0, -4(sp)	! block 14
	lw	s1, -8(sp)	! block 14
	lw	s2, -12(sp)	! block 14
	ret
beq_else.18399:
	lw	t0, -32(sp)	! block 15
	lw	t0, 16(t0)	! block 15
	sw	t0, -52(sp)	! block 15
	flw	f0, 0(s0)	! block 15
	fsw	f0, 0(s1)	! block 15
	flw	f0, 4(s0)	! block 15
	fsw	f0, 4(s1)	! block 15
	flw	f0, 8(s0)	! block 15
	fsw	f0, 8(s1)	! block 15
	lw	t0, -24(sp)	! block 15
	lw	t0, 0(t0)	! block 15
	subi	t1, t0, 1	! block 15
	mv	t6, s2	! block 15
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
	lw	t1, -20(sp)	! block 15
	mv	t2, s0	! block 15
	lw	s0, -4(sp)	! block 15
	lw	s1, -8(sp)	! block 15
	lw	s2, -12(sp)	! block 15
	lw	tmp, 0(t6)	! block 15
	jalr	zero, tmp, 0	! block 15
calc_diffuse_using_1point.2887:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	mv	t2, t6	! block 1
	sw	t1, -16(sp)	! block 1
	lw	s1, 16(t2)	! block 1
	lw	t1, 12(t2)	! block 1
	sw	t1, -20(sp)	! block 1
	lw	s2, 8(t2)	! block 1
	lw	s0, 4(t2)	! block 1
	lw	t2, 20(t0)	! block 1
	lw	t3, 28(t0)	! block 1
	lw	t4, 4(t0)	! block 1
	lw	t1, 16(t0)	! block 1
	sw	t1, -24(sp)	! block 1
	lw	t1, -16(sp)	! block 1
	slli	t1, t1, 2	! block 1
	add	t1, t2, t1	! block 1
	lw	t1, 0(t1)	! block 1
	flw	f0, 0(t1)	! block 1
	fsw	f0, 0(s0)	! block 1
	flw	f0, 4(t1)	! block 1
	fsw	f0, 4(s0)	! block 1
	flw	f0, 8(t1)	! block 1
	fsw	f0, 8(s0)	! block 1
	lw	t0, 24(t0)	! block 1
	lw	t0, 0(t0)	! block 1
	sw	t0, -28(sp)	! block 1
	lw	t0, -16(sp)	! block 1
	slli	t0, t0, 2	! block 1
	add	t0, t3, t0	! block 1
	lw	t0, 0(t0)	! block 1
	sw	t0, -32(sp)	! block 1
	lw	t0, -16(sp)	! block 1
	slli	t0, t0, 2	! block 1
	add	t0, t4, t0	! block 1
	lw	t0, 0(t0)	! block 1
	sw	t0, -36(sp)	! block 1
	lw	t0, -28(sp)	! block 1
	bne	t0, zero, beq_else.18400
	jal	zero, beq_cont.18401
beq_else.18400:
	lw	t0, 0(s2)	! block 3
	mv	t6, s1	! block 3
	lw	t1, -32(sp)	! block 3
	lw	t2, -36(sp)	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	lw	tmp, 0(t6)	! block 3
	jalr	ra, tmp, 0	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
beq_cont.18401:
	li	t1, 1	! block 4
	lw	t0, -28(sp)	! block 4
	bne	t0, t1, beq_else.18402
	jal	zero, beq_cont.18403
beq_else.18402:
	lw	t0, 4(s2)	! block 6
	mv	t6, s1	! block 6
	lw	t1, -32(sp)	! block 6
	lw	t2, -36(sp)	! block 6
	subi	sp, sp, 40	! block 6
	sw	ra, 0(sp)	! block 6
	lw	tmp, 0(t6)	! block 6
	jalr	ra, tmp, 0	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 40	! block 6
beq_cont.18403:
	li	t1, 2	! block 7
	lw	t0, -28(sp)	! block 7
	bne	t0, t1, beq_else.18404
	jal	zero, beq_cont.18405
beq_else.18404:
	lw	t0, 8(s2)	! block 9
	mv	t6, s1	! block 9
	lw	t1, -32(sp)	! block 9
	lw	t2, -36(sp)	! block 9
	subi	sp, sp, 40	! block 9
	sw	ra, 0(sp)	! block 9
	lw	tmp, 0(t6)	! block 9
	jalr	ra, tmp, 0	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 40	! block 9
beq_cont.18405:
	li	t1, 3	! block 10
	lw	t0, -28(sp)	! block 10
	bne	t0, t1, beq_else.18406
	jal	zero, beq_cont.18407
beq_else.18406:
	lw	t0, 12(s2)	! block 12
	mv	t6, s1	! block 12
	lw	t1, -32(sp)	! block 12
	lw	t2, -36(sp)	! block 12
	subi	sp, sp, 40	! block 12
	sw	ra, 0(sp)	! block 12
	lw	tmp, 0(t6)	! block 12
	jalr	ra, tmp, 0	! block 12
	lw	ra, 0(sp)	! block 12
	addi	sp, sp, 40	! block 12
beq_cont.18407:
	li	t1, 4	! block 13
	lw	t0, -28(sp)	! block 13
	bne	t0, t1, beq_else.18408
	jal	zero, beq_cont.18409
beq_else.18408:
	lw	t0, 16(s2)	! block 15
	mv	t6, s1	! block 15
	lw	t1, -32(sp)	! block 15
	lw	t2, -36(sp)	! block 15
	subi	sp, sp, 40	! block 15
	sw	ra, 0(sp)	! block 15
	lw	tmp, 0(t6)	! block 15
	jalr	ra, tmp, 0	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 40	! block 15
beq_cont.18409:
	lw	t0, -16(sp)	! block 16
	slli	t1, t0, 2	! block 16
	lw	t0, -24(sp)	! block 16
	add	t0, t0, t1	! block 16
	lw	t1, 0(t0)	! block 16
	lw	t0, -20(sp)	! block 16
	flw	f0, 0(t0)	! block 16
	flw	f1, 0(t1)	! block 16
	flw	f2, 0(s0)	! block 16
	fmul	f1, f1, f2	! block 16
	fadd	f0, f0, f1	! block 16
	lw	t0, -20(sp)	! block 16
	fsw	f0, 0(t0)	! block 16
	lw	t0, -20(sp)	! block 16
	flw	f0, 4(t0)	! block 16
	flw	f1, 4(t1)	! block 16
	flw	f2, 4(s0)	! block 16
	fmul	f1, f1, f2	! block 16
	fadd	f0, f0, f1	! block 16
	lw	t0, -20(sp)	! block 16
	fsw	f0, 4(t0)	! block 16
	lw	t0, -20(sp)	! block 16
	flw	f0, 8(t0)	! block 16
	flw	f1, 8(t1)	! block 16
	flw	f2, 8(s0)	! block 16
	fmul	f1, f1, f2	! block 16
	fadd	f0, f0, f1	! block 16
	lw	s0, -4(sp)	! block 16
	lw	s1, -8(sp)	! block 16
	lw	s2, -12(sp)	! block 16
	lw	t0, -20(sp)	! block 16
	fsw	f0, 8(t0)	! block 16
	ret
calc_diffuse_using_5points.2890:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	mv	s0, t1	! block 1
	sw	t3, -16(sp)	! block 1
	mv	t3, t4	! block 1
	lw	t1, 8(t6)	! block 1
	lw	t4, 4(t6)	! block 1
	slli	t5, t0, 2	! block 1
	add	t5, s0, t5	! block 1
	lw	t5, 0(t5)	! block 1
	lw	t5, 20(t5)	! block 1
	sw	t5, -20(sp)	! block 1
	subi	t5, t0, 1	! block 1
	slli	t5, t5, 2	! block 1
	add	t5, t2, t5	! block 1
	lw	t5, 0(t5)	! block 1
	lw	s2, 20(t5)	! block 1
	slli	t5, t0, 2	! block 1
	add	t5, t2, t5	! block 1
	lw	t5, 0(t5)	! block 1
	lw	t5, 20(t5)	! block 1
	sw	t5, -24(sp)	! block 1
	addi	t5, t0, 1	! block 1
	slli	t5, t5, 2	! block 1
	add	t5, t2, t5	! block 1
	lw	t5, 0(t5)	! block 1
	lw	s1, 20(t5)	! block 1
	slli	t5, t0, 2	! block 1
	lw	t6, -16(sp)	! block 1
	add	t5, t6, t5	! block 1
	lw	t5, 0(t5)	! block 1
	lw	s0, 20(t5)	! block 1
	slli	t5, t3, 2	! block 1
	lw	t6, -20(sp)	! block 1
	add	t5, t6, t5	! block 1
	lw	t5, 0(t5)	! block 1
	flw	f0, 0(t5)	! block 1
	fsw	f0, 0(t4)	! block 1
	flw	f0, 4(t5)	! block 1
	fsw	f0, 4(t4)	! block 1
	flw	f0, 8(t5)	! block 1
	fsw	f0, 8(t4)	! block 1
	slli	t5, t3, 2	! block 1
	add	t5, s2, t5	! block 1
	lw	t5, 0(t5)	! block 1
	flw	f0, 0(t4)	! block 1
	flw	f1, 0(t5)	! block 1
	fadd	f0, f0, f1	! block 1
	fsw	f0, 0(t4)	! block 1
	flw	f0, 4(t4)	! block 1
	flw	f1, 4(t5)	! block 1
	fadd	f0, f0, f1	! block 1
	fsw	f0, 4(t4)	! block 1
	flw	f0, 8(t4)	! block 1
	flw	f1, 8(t5)	! block 1
	fadd	f0, f0, f1	! block 1
	fsw	f0, 8(t4)	! block 1
	slli	t5, t3, 2	! block 1
	lw	t6, -24(sp)	! block 1
	add	t5, t6, t5	! block 1
	lw	t5, 0(t5)	! block 1
	flw	f0, 0(t4)	! block 1
	flw	f1, 0(t5)	! block 1
	fadd	f0, f0, f1	! block 1
	fsw	f0, 0(t4)	! block 1
	flw	f0, 4(t4)	! block 1
	flw	f1, 4(t5)	! block 1
	fadd	f0, f0, f1	! block 1
	fsw	f0, 4(t4)	! block 1
	flw	f0, 8(t4)	! block 1
	flw	f1, 8(t5)	! block 1
	fadd	f0, f0, f1	! block 1
	fsw	f0, 8(t4)	! block 1
	slli	t5, t3, 2	! block 1
	add	t5, s1, t5	! block 1
	lw	t5, 0(t5)	! block 1
	flw	f0, 0(t4)	! block 1
	flw	f1, 0(t5)	! block 1
	fadd	f0, f0, f1	! block 1
	fsw	f0, 0(t4)	! block 1
	flw	f0, 4(t4)	! block 1
	flw	f1, 4(t5)	! block 1
	fadd	f0, f0, f1	! block 1
	fsw	f0, 4(t4)	! block 1
	flw	f0, 8(t4)	! block 1
	flw	f1, 8(t5)	! block 1
	fadd	f0, f0, f1	! block 1
	fsw	f0, 8(t4)	! block 1
	slli	t5, t3, 2	! block 1
	add	t5, s0, t5	! block 1
	lw	t5, 0(t5)	! block 1
	flw	f0, 0(t4)	! block 1
	flw	f1, 0(t5)	! block 1
	fadd	f0, f0, f1	! block 1
	fsw	f0, 0(t4)	! block 1
	flw	f0, 4(t4)	! block 1
	flw	f1, 4(t5)	! block 1
	fadd	f0, f0, f1	! block 1
	fsw	f0, 4(t4)	! block 1
	flw	f0, 8(t4)	! block 1
	flw	f1, 8(t5)	! block 1
	fadd	f0, f0, f1	! block 1
	fsw	f0, 8(t4)	! block 1
	slli	t0, t0, 2	! block 1
	add	t0, t2, t0	! block 1
	lw	t0, 0(t0)	! block 1
	lw	t0, 16(t0)	! block 1
	slli	t2, t3, 2	! block 1
	add	t0, t0, t2	! block 1
	lw	t0, 0(t0)	! block 1
	flw	f0, 0(t1)	! block 1
	flw	f1, 0(t0)	! block 1
	flw	f2, 0(t4)	! block 1
	fmul	f1, f1, f2	! block 1
	fadd	f0, f0, f1	! block 1
	fsw	f0, 0(t1)	! block 1
	flw	f0, 4(t1)	! block 1
	flw	f1, 4(t0)	! block 1
	flw	f2, 4(t4)	! block 1
	fmul	f1, f1, f2	! block 1
	fadd	f0, f0, f1	! block 1
	fsw	f0, 4(t1)	! block 1
	flw	f0, 8(t1)	! block 1
	flw	f1, 8(t0)	! block 1
	flw	f2, 8(t4)	! block 1
	fmul	f1, f1, f2	! block 1
	fadd	f0, f0, f1	! block 1
	lw	s0, -4(sp)	! block 1
	lw	s1, -8(sp)	! block 1
	lw	s2, -12(sp)	! block 1
	fsw	f0, 8(t1)	! block 1
	ret
pretrace_pixels.2930:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	fsw	f8, -16(sp)	! block 1
	fsw	f9, -20(sp)	! block 1
	fsw	f10, -24(sp)	! block 1
	fmv	f10, f0	! block 1
	fmv	f9, f1	! block 1
	fmv	f8, f2	! block 1
	lw	t3, 44(t6)	! block 1
	sw	t3, -28(sp)	! block 1
	lw	t3, 40(t6)	! block 1
	sw	t3, -32(sp)	! block 1
	lw	t3, 36(t6)	! block 1
	sw	t3, -36(sp)	! block 1
	lw	t3, 32(t6)	! block 1
	sw	t3, -40(sp)	! block 1
	lw	t3, 28(t6)	! block 1
	sw	t3, -44(sp)	! block 1
	lw	t3, 24(t6)	! block 1
	sw	t3, -48(sp)	! block 1
	lw	t3, 20(t6)	! block 1
	sw	t3, -52(sp)	! block 1
	lw	t3, 16(t6)	! block 1
	sw	t3, -56(sp)	! block 1
	lw	t3, 12(t6)	! block 1
	sw	t3, -60(sp)	! block 1
	lw	t3, 8(t6)	! block 1
	sw	t3, -64(sp)	! block 1
	lw	t3, 4(t6)	! block 1
	sw	t3, -68(sp)	! block 1
	sw	t0, -72(sp)	! block 1
	mv	s2, t1	! block 1
	sw	t2, -76(sp)	! block 1
loop.14033:
	blt	s2, zero, bge_else.18410
	lw	t0, -48(sp)	! block 3
	flw	f0, 0(t0)	! block 3
	lw	t0, -60(sp)	! block 3
	lw	t0, 0(t0)	! block 3
	sub	t0, s2, t0	! block 3
	itof	f1, t0	! block 3
	fmul	f1, f0, f1	! block 3
	lw	t0, -44(sp)	! block 3
	flw	f0, 0(t0)	! block 3
	fmul	f0, f0, f1	! block 3
	fadd	f0, f0, f10	! block 3
	lw	t0, -56(sp)	! block 3
	fsw	f0, 0(t0)	! block 3
	lw	t0, -44(sp)	! block 3
	flw	f0, 4(t0)	! block 3
	fmul	f0, f0, f1	! block 3
	fadd	f0, f0, f9	! block 3
	lw	t0, -56(sp)	! block 3
	fsw	f0, 4(t0)	! block 3
	lw	t0, -44(sp)	! block 3
	flw	f0, 8(t0)	! block 3
	fmul	f0, f0, f1	! block 3
	fadd	f0, f0, f8	! block 3
	lw	t0, -56(sp)	! block 3
	fsw	f0, 8(t0)	! block 3
	lw	t0, -56(sp)	! block 3
	mv	t1, zero	! block 3
	subi	sp, sp, 80	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, vecunit_sgn.2559	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 80	! block 3
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 3
	lw	t0, -52(sp)	! block 3
	fsw	f0, 0(t0)	! block 3
	lw	t0, -52(sp)	! block 3
	fsw	f0, 4(t0)	! block 3
	lw	t0, -52(sp)	! block 3
	fsw	f0, 8(t0)	! block 3
	lw	t0, -28(sp)	! block 3
	flw	f0, 0(t0)	! block 3
	lw	t0, -40(sp)	! block 3
	fsw	f0, 0(t0)	! block 3
	lw	t0, -28(sp)	! block 3
	flw	f0, 4(t0)	! block 3
	lw	t0, -40(sp)	! block 3
	fsw	f0, 4(t0)	! block 3
	lw	t0, -28(sp)	! block 3
	flw	f0, 8(t0)	! block 3
	lw	t0, -40(sp)	! block 3
	fsw	f0, 8(t0)	! block 3
	la	tmp, l.12792
	flw	f0, 0(tmp)	! block 3
	slli	t1, s2, 2	! block 3
	lw	t0, -72(sp)	! block 3
	add	t0, t0, t1	! block 3
	lw	t2, 0(t0)	! block 3
	la	tmp, l.12832
	flw	f1, 0(tmp)	! block 3
	lw	t6, -32(sp)	! block 3
	mv	t0, zero	! block 3
	lw	t1, -56(sp)	! block 3
	subi	sp, sp, 80	! block 3
	sw	ra, 0(sp)	! block 3
	lw	tmp, 0(t6)	! block 3
	jalr	ra, tmp, 0	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 80	! block 3
	slli	t1, s2, 2	! block 3
	lw	t0, -72(sp)	! block 3
	add	t0, t0, t1	! block 3
	lw	t0, 0(t0)	! block 3
	lw	t1, 0(t0)	! block 3
	lw	t0, -52(sp)	! block 3
	flw	f0, 0(t0)	! block 3
	fsw	f0, 0(t1)	! block 3
	lw	t0, -52(sp)	! block 3
	flw	f0, 4(t0)	! block 3
	fsw	f0, 4(t1)	! block 3
	lw	t0, -52(sp)	! block 3
	flw	f0, 8(t0)	! block 3
	fsw	f0, 8(t1)	! block 3
	slli	t1, s2, 2	! block 3
	lw	t0, -72(sp)	! block 3
	add	t0, t0, t1	! block 3
	lw	t0, 0(t0)	! block 3
	lw	t1, 24(t0)	! block 3
	lw	t0, -76(sp)	! block 3
	sw	t0, 0(t1)	! block 3
	slli	t1, s2, 2	! block 3
	lw	t0, -72(sp)	! block 3
	add	t0, t0, t1	! block 3
	lw	t0, 0(t0)	! block 3
	mv	s0, t0	! block 3
	li	s1, 0	! block 3
loop.14062:
	li	t0, 4	! block 5
	blt	t0, s1, bge_else.18411
	lw	t0, 8(s0)	! block 6
	slli	t1, s1, 2	! block 6
	add	t0, t0, t1	! block 6
	lw	t0, 0(t0)	! block 6
	blt	t0, zero, bge_else.18413
	lw	t0, 12(s0)	! block 8
	slli	t1, s1, 2	! block 8
	add	t0, t0, t1	! block 8
	lw	t0, 0(t0)	! block 8
	bne	t0, zero, beq_else.18415
	jal	zero, beq_cont.18416
beq_else.18415:
	lw	t0, 24(s0)	! block 11
	lw	t2, 0(t0)	! block 11
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 11
	lw	t0, -68(sp)	! block 11
	fsw	f0, 0(t0)	! block 11
	lw	t0, -68(sp)	! block 11
	fsw	f0, 4(t0)	! block 11
	lw	t0, -68(sp)	! block 11
	fsw	f0, 8(t0)	! block 11
	lw	t1, 28(s0)	! block 11
	lw	t0, 4(s0)	! block 11
	slli	t2, t2, 2	! block 11
	lw	t3, -64(sp)	! block 11
	add	t2, t3, t2	! block 11
	lw	t3, 0(t2)	! block 11
	slli	t2, s1, 2	! block 11
	add	t1, t1, t2	! block 11
	lw	t1, 0(t1)	! block 11
	slli	t2, s1, 2	! block 11
	add	t0, t0, t2	! block 11
	lw	t2, 0(t0)	! block 11
	lw	t6, -36(sp)	! block 11
	mv	t0, t3	! block 11
	subi	sp, sp, 80	! block 11
	sw	ra, 0(sp)	! block 11
	lw	tmp, 0(t6)	! block 11
	jalr	ra, tmp, 0	! block 11
	lw	ra, 0(sp)	! block 11
	addi	sp, sp, 80	! block 11
	lw	t0, 20(s0)	! block 11
	slli	t1, s1, 2	! block 11
	add	t0, t0, t1	! block 11
	lw	t1, 0(t0)	! block 11
	lw	t0, -68(sp)	! block 11
	flw	f0, 0(t0)	! block 11
	fsw	f0, 0(t1)	! block 11
	lw	t0, -68(sp)	! block 11
	flw	f0, 4(t0)	! block 11
	fsw	f0, 4(t1)	! block 11
	lw	t0, -68(sp)	! block 11
	flw	f0, 8(t0)	! block 11
	fsw	f0, 8(t1)	! block 11
beq_cont.18416:
	addi	t0, s1, 1	! block 12
	mv	t1, s0	! block 12
	mv	s0, t1	! block 12
	mv	s1, t0	! block 12
	beq zero, zero, 	loop.14062
	jal	zero, bge_cont.18414
bge_else.18413:
bge_cont.18414:
	jal	zero, bge_cont.18412
bge_else.18411:
bge_cont.18412:
	subi	t0, s2, 1	! block 15
	lw	t1, -76(sp)	! block 15
	addi	t1, t1, 1	! block 15
	li	t2, 5	! block 15
	blt	t1, t2, bge_else.18417
	subi	t1, t1, 5	! block 16
	jal	zero, bge_cont.18418
bge_else.18417:
bge_cont.18418:
	lw	t2, -72(sp)	! block 18
	sw	t2, -72(sp)	! block 18
	mv	s2, t0	! block 18
	sw	t1, -76(sp)	! block 18
	beq zero, zero, 	loop.14033
bge_else.18410:
	lw	s0, -4(sp)	! block 4
	lw	s1, -8(sp)	! block 4
	lw	s2, -12(sp)	! block 4
	flw	f8, -16(sp)	! block 4
	flw	f9, -20(sp)	! block 4
	flw	f10, -24(sp)	! block 4
	ret
scan_pixel.2941:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	mv	s2, t0	! block 1
	mv	s1, t1	! block 1
	mv	t1, t2	! block 1
	lw	t0, 24(t6)	! block 1
	sw	t0, -16(sp)	! block 1
	lw	s0, 20(t6)	! block 1
	lw	t0, 16(t6)	! block 1
	sw	t0, -20(sp)	! block 1
	lw	t0, 12(t6)	! block 1
	sw	t0, -24(sp)	! block 1
	lw	t0, 8(t6)	! block 1
	sw	t0, -28(sp)	! block 1
	lw	t0, 4(t6)	! block 1
	sw	t0, -32(sp)	! block 1
	sw	s2, -36(sp)	! block 1
	sw	s1, -40(sp)	! block 1
	sw	t1, -44(sp)	! block 1
	sw	t3, -48(sp)	! block 1
	sw	t4, -52(sp)	! block 1
	sw	t5, -56(sp)	! block 1
loop.14087:
	lw	t0, -20(sp)	! block 2
	lw	t1, 0(t0)	! block 2
	lw	t0, -36(sp)	! block 2
	blt	t0, t1, bge_else.18419
	lw	s0, -4(sp)	! block 3
	lw	s1, -8(sp)	! block 3
	lw	s2, -12(sp)	! block 3
	ret
bge_else.18419:
	lw	t0, -36(sp)	! block 4
	slli	t1, t0, 2	! block 4
	lw	t0, -48(sp)	! block 4
	add	t0, t0, t1	! block 4
	lw	t0, 0(t0)	! block 4
	lw	t0, 0(t0)	! block 4
	flw	f0, 0(t0)	! block 4
	fsw	f0, 0(s0)	! block 4
	flw	f0, 4(t0)	! block 4
	fsw	f0, 4(s0)	! block 4
	flw	f0, 8(t0)	! block 4
	fsw	f0, 8(s0)	! block 4
	lw	t0, -20(sp)	! block 4
	lw	t1, 4(t0)	! block 4
	lw	t0, -40(sp)	! block 4
	addi	t0, t0, 1	! block 4
	blt	t0, t1, bge_else.18420
	li	t0, 0	! block 5
	jal	zero, bge_cont.18421
bge_else.18420:
	lw	t0, -40(sp)	! block 6
	blt	zero, t0, bge_else.18422
	li	t0, 0	! block 7
	jal	zero, bge_cont.18423
bge_else.18422:
	lw	t0, -20(sp)	! block 8
	lw	t1, 0(t0)	! block 8
	lw	t0, -36(sp)	! block 8
	addi	t0, t0, 1	! block 8
	blt	t0, t1, bge_else.18424
	li	t0, 0	! block 9
	jal	zero, bge_cont.18425
bge_else.18424:
	lw	t0, -36(sp)	! block 10
	blt	zero, t0, bge_else.18426
	li	t0, 0	! block 11
	jal	zero, bge_cont.18427
bge_else.18426:
	li	t0, 1	! block 12
bge_cont.18427:
bge_cont.18425:
bge_cont.18423:
bge_cont.18421:
	bne	t0, zero, beq_else.18428
	lw	t0, -36(sp)	! block 17
	slli	t1, t0, 2	! block 17
	lw	t0, -48(sp)	! block 17
	add	t0, t0, t1	! block 17
	lw	t0, 0(t0)	! block 17
	mv	s2, t0	! block 17
	li	s1, 0	! block 17
loop.14146:
	li	t0, 4	! block 19
	blt	t0, s1, bge_else.18430
	lw	t0, 8(s2)	! block 20
	slli	t1, s1, 2	! block 20
	add	t0, t0, t1	! block 20
	lw	t0, 0(t0)	! block 20
	blt	t0, zero, bge_else.18432
	lw	t0, 12(s2)	! block 22
	slli	t1, s1, 2	! block 22
	add	t0, t0, t1	! block 22
	lw	t0, 0(t0)	! block 22
	bne	t0, zero, beq_else.18434
	jal	zero, beq_cont.18435
beq_else.18434:
	lw	t6, -32(sp)	! block 25
	mv	t0, s2	! block 25
	mv	t1, s1	! block 25
	subi	sp, sp, 64	! block 25
	sw	ra, 0(sp)	! block 25
	lw	tmp, 0(t6)	! block 25
	jalr	ra, tmp, 0	! block 25
	lw	ra, 0(sp)	! block 25
	addi	sp, sp, 64	! block 25
beq_cont.18435:
	addi	t0, s1, 1	! block 26
	mv	t1, s2	! block 26
	mv	s2, t1	! block 26
	mv	s1, t0	! block 26
	beq zero, zero, 	loop.14146
	jal	zero, bge_cont.18433
bge_else.18432:
bge_cont.18433:
	jal	zero, bge_cont.18431
bge_else.18430:
bge_cont.18431:
	jal	zero, beq_cont.18429
beq_else.18428:
	lw	s2, -36(sp)	! block 18
	lw	t0, -40(sp)	! block 18
	sw	t0, -60(sp)	! block 18
	lw	t0, -44(sp)	! block 18
	sw	t0, -64(sp)	! block 18
	lw	t0, -48(sp)	! block 18
	sw	t0, -68(sp)	! block 18
	lw	t0, -52(sp)	! block 18
	sw	t0, -72(sp)	! block 18
	li	s1, 0	! block 18
loop.14098:
	slli	t1, s2, 2	! block 30
	lw	t0, -68(sp)	! block 30
	add	t0, t0, t1	! block 30
	lw	t0, 0(t0)	! block 30
	li	t1, 4	! block 30
	sw	t1, -76(sp)	! block 30
	lw	t1, -76(sp)	! block 30
	blt	t1, s1, bge_else.18436
	lw	t1, 8(t0)	! block 31
	slli	t2, s1, 2	! block 31
	add	t1, t1, t2	! block 31
	lw	t1, 0(t1)	! block 31
	blt	t1, zero, bge_else.18438
	lw	t1, 8(t0)	! block 33
	slli	t2, s1, 2	! block 33
	add	t1, t1, t2	! block 33
	lw	t2, 0(t1)	! block 33
	slli	t1, s2, 2	! block 33
	lw	t3, -64(sp)	! block 33
	add	t1, t3, t1	! block 33
	lw	t1, 0(t1)	! block 33
	lw	t3, 8(t1)	! block 33
	slli	t1, s1, 2	! block 33
	add	t1, t3, t1	! block 33
	lw	t1, 0(t1)	! block 33
	bne	t1, t2, beq_else.18440
	slli	t1, s2, 2	! block 35
	lw	t3, -72(sp)	! block 35
	add	t1, t3, t1	! block 35
	lw	t1, 0(t1)	! block 35
	lw	t3, 8(t1)	! block 35
	slli	t1, s1, 2	! block 35
	add	t1, t3, t1	! block 35
	lw	t1, 0(t1)	! block 35
	bne	t1, t2, beq_else.18442
	subi	t1, s2, 1	! block 37
	slli	t1, t1, 2	! block 37
	lw	t3, -68(sp)	! block 37
	add	t1, t3, t1	! block 37
	lw	t1, 0(t1)	! block 37
	lw	t3, 8(t1)	! block 37
	slli	t1, s1, 2	! block 37
	add	t1, t3, t1	! block 37
	lw	t1, 0(t1)	! block 37
	bne	t1, t2, beq_else.18444
	addi	t1, s2, 1	! block 39
	slli	t1, t1, 2	! block 39
	lw	t3, -68(sp)	! block 39
	add	t1, t3, t1	! block 39
	lw	t1, 0(t1)	! block 39
	lw	t3, 8(t1)	! block 39
	slli	t1, s1, 2	! block 39
	add	t1, t3, t1	! block 39
	lw	t1, 0(t1)	! block 39
	bne	t1, t2, beq_else.18446
	li	t1, 1	! block 41
	jal	zero, beq_cont.18447
beq_else.18446:
	li	t1, 0	! block 42
beq_cont.18447:
	jal	zero, beq_cont.18445
beq_else.18444:
	li	t1, 0	! block 40
beq_cont.18445:
	jal	zero, beq_cont.18443
beq_else.18442:
	li	t1, 0	! block 38
beq_cont.18443:
	jal	zero, beq_cont.18441
beq_else.18440:
	li	t1, 0	! block 36
beq_cont.18441:
	bne	t1, zero, beq_else.18448
	mv	s2, t0	! block 47
loop.14117:
	lw	t0, -76(sp)	! block 49
	blt	t0, s1, bge_else.18450
	lw	t0, 8(s2)	! block 50
	slli	t1, s1, 2	! block 50
	add	t0, t0, t1	! block 50
	lw	t0, 0(t0)	! block 50
	blt	t0, zero, bge_else.18452
	lw	t0, 12(s2)	! block 52
	slli	t1, s1, 2	! block 52
	add	t0, t0, t1	! block 52
	lw	t0, 0(t0)	! block 52
	bne	t0, zero, beq_else.18454
	jal	zero, beq_cont.18455
beq_else.18454:
	lw	t2, 20(s2)	! block 55
	lw	t1, 28(s2)	! block 55
	lw	t3, 4(s2)	! block 55
	lw	t0, 16(s2)	! block 55
	sw	t0, -80(sp)	! block 55
	slli	t0, s1, 2	! block 55
	add	t0, t2, t0	! block 55
	lw	t2, 0(t0)	! block 55
	flw	f0, 0(t2)	! block 55
	lw	t0, -24(sp)	! block 55
	fsw	f0, 0(t0)	! block 55
	flw	f0, 4(t2)	! block 55
	lw	t0, -24(sp)	! block 55
	fsw	f0, 4(t0)	! block 55
	flw	f0, 8(t2)	! block 55
	lw	t0, -24(sp)	! block 55
	fsw	f0, 8(t0)	! block 55
	lw	t0, 24(s2)	! block 55
	lw	t0, 0(t0)	! block 55
	slli	t2, s1, 2	! block 55
	add	t1, t1, t2	! block 55
	lw	t1, 0(t1)	! block 55
	slli	t2, s1, 2	! block 55
	add	t2, t3, t2	! block 55
	lw	t2, 0(t2)	! block 55
	lw	t6, -16(sp)	! block 55
	subi	sp, sp, 88	! block 55
	sw	ra, 0(sp)	! block 55
	lw	tmp, 0(t6)	! block 55
	jalr	ra, tmp, 0	! block 55
	lw	ra, 0(sp)	! block 55
	addi	sp, sp, 88	! block 55
	slli	t1, s1, 2	! block 55
	lw	t0, -80(sp)	! block 55
	add	t0, t0, t1	! block 55
	lw	t1, 0(t0)	! block 55
	flw	f0, 0(s0)	! block 55
	flw	f1, 0(t1)	! block 55
	lw	t0, -24(sp)	! block 55
	flw	f2, 0(t0)	! block 55
	fmul	f1, f1, f2	! block 55
	fadd	f0, f0, f1	! block 55
	fsw	f0, 0(s0)	! block 55
	flw	f0, 4(s0)	! block 55
	flw	f1, 4(t1)	! block 55
	lw	t0, -24(sp)	! block 55
	flw	f2, 4(t0)	! block 55
	fmul	f1, f1, f2	! block 55
	fadd	f0, f0, f1	! block 55
	fsw	f0, 4(s0)	! block 55
	flw	f0, 8(s0)	! block 55
	flw	f1, 8(t1)	! block 55
	lw	t0, -24(sp)	! block 55
	flw	f2, 8(t0)	! block 55
	fmul	f1, f1, f2	! block 55
	fadd	f0, f0, f1	! block 55
	fsw	f0, 8(s0)	! block 55
beq_cont.18455:
	addi	t0, s1, 1	! block 56
	mv	t1, s2	! block 56
	mv	s2, t1	! block 56
	mv	s1, t0	! block 56
	beq zero, zero, 	loop.14117
	jal	zero, bge_cont.18453
bge_else.18452:
bge_cont.18453:
	jal	zero, bge_cont.18451
bge_else.18450:
bge_cont.18451:
	jal	zero, beq_cont.18449
beq_else.18448:
	lw	t0, 12(t0)	! block 48
	slli	t1, s1, 2	! block 48
	add	t0, t0, t1	! block 48
	lw	t0, 0(t0)	! block 48
	bne	t0, zero, beq_else.18456
	jal	zero, beq_cont.18457
beq_else.18456:
	lw	t6, -28(sp)	! block 61
	mv	t0, s2	! block 61
	lw	t1, -64(sp)	! block 61
	lw	t2, -68(sp)	! block 61
	lw	t3, -72(sp)	! block 61
	mv	t4, s1	! block 61
	subi	sp, sp, 88	! block 61
	sw	ra, 0(sp)	! block 61
	lw	tmp, 0(t6)	! block 61
	jalr	ra, tmp, 0	! block 61
	lw	ra, 0(sp)	! block 61
	addi	sp, sp, 88	! block 61
beq_cont.18457:
	addi	t0, s1, 1	! block 62
	mv	t1, s2	! block 62
	lw	t5, -60(sp)	! block 62
	lw	t4, -64(sp)	! block 62
	lw	t2, -68(sp)	! block 62
	lw	t3, -72(sp)	! block 62
	mv	s2, t1	! block 62
	sw	t5, -60(sp)	! block 62
	sw	t4, -64(sp)	! block 62
	sw	t2, -68(sp)	! block 62
	sw	t3, -72(sp)	! block 62
	mv	s1, t0	! block 62
	beq zero, zero, 	loop.14098
beq_cont.18449:
	jal	zero, bge_cont.18439
bge_else.18438:
bge_cont.18439:
	jal	zero, bge_cont.18437
bge_else.18436:
bge_cont.18437:
beq_cont.18429:
	li	t1, 3	! block 67
	lw	t0, -56(sp)	! block 67
	bne	t0, t1, beq_else.18458
	flw	f0, 0(s0)	! block 68
	ftoi	t0, f0	! block 68
	li	t1, 255	! block 68
	blt	t1, t0, bge_else.18460
	blt	t0, zero, bge_else.18462
	jal	zero, bge_cont.18463
bge_else.18462:
	li	t0, 0	! block 73
bge_cont.18463:
	jal	zero, bge_cont.18461
bge_else.18460:
	li	t0, 255	! block 71
bge_cont.18461:
	subi	sp, sp, 88	! block 75
	sw	ra, 0(sp)	! block 75
	jal	ra, print_int.2506	! block 75
	lw	ra, 0(sp)	! block 75
	addi	sp, sp, 88	! block 75
	li	t0, 32	! block 75
	print_char	t0	! block 75
	flw	f0, 4(s0)	! block 75
	ftoi	t0, f0	! block 75
	li	t1, 255	! block 75
	blt	t1, t0, bge_else.18464
	blt	t0, zero, bge_else.18466
	jal	zero, bge_cont.18467
bge_else.18466:
	li	t0, 0	! block 79
bge_cont.18467:
	jal	zero, bge_cont.18465
bge_else.18464:
	li	t0, 255	! block 77
bge_cont.18465:
	subi	sp, sp, 88	! block 81
	sw	ra, 0(sp)	! block 81
	jal	ra, print_int.2506	! block 81
	lw	ra, 0(sp)	! block 81
	addi	sp, sp, 88	! block 81
	li	t0, 32	! block 81
	print_char	t0	! block 81
	flw	f0, 8(s0)	! block 81
	ftoi	t0, f0	! block 81
	li	t1, 255	! block 81
	blt	t1, t0, bge_else.18468
	blt	t0, zero, bge_else.18470
	jal	zero, bge_cont.18471
bge_else.18470:
	li	t0, 0	! block 85
bge_cont.18471:
	jal	zero, bge_cont.18469
bge_else.18468:
	li	t0, 255	! block 83
bge_cont.18469:
	subi	sp, sp, 88	! block 87
	sw	ra, 0(sp)	! block 87
	jal	ra, print_int.2506	! block 87
	lw	ra, 0(sp)	! block 87
	addi	sp, sp, 88	! block 87
	li	t0, 10	! block 87
	print_char	t0	! block 87
	jal	zero, beq_cont.18459
beq_else.18458:
	flw	f0, 0(s0)	! block 69
	ftoi	t0, f0	! block 69
	li	t1, 255	! block 69
	blt	t1, t0, bge_else.18472
	blt	t0, zero, bge_else.18474
	jal	zero, bge_cont.18475
bge_else.18474:
	li	t0, 0	! block 91
bge_cont.18475:
	jal	zero, bge_cont.18473
bge_else.18472:
	li	t0, 255	! block 89
bge_cont.18473:
	print_char	t0	! block 93
	flw	f0, 4(s0)	! block 93
	ftoi	t0, f0	! block 93
	li	t1, 255	! block 93
	blt	t1, t0, bge_else.18476
	blt	t0, zero, bge_else.18478
	jal	zero, bge_cont.18479
bge_else.18478:
	li	t0, 0	! block 97
bge_cont.18479:
	jal	zero, bge_cont.18477
bge_else.18476:
	li	t0, 255	! block 95
bge_cont.18477:
	print_char	t0	! block 99
	flw	f0, 8(s0)	! block 99
	ftoi	t0, f0	! block 99
	li	t1, 255	! block 99
	blt	t1, t0, bge_else.18480
	blt	t0, zero, bge_else.18482
	jal	zero, bge_cont.18483
bge_else.18482:
	li	t0, 0	! block 103
bge_cont.18483:
	jal	zero, bge_cont.18481
bge_else.18480:
	li	t0, 255	! block 101
bge_cont.18481:
	print_char	t0	! block 105
beq_cont.18459:
	lw	t0, -36(sp)	! block 106
	addi	t0, t0, 1	! block 106
	mv	t5, t0	! block 106
	lw	t0, -40(sp)	! block 106
	lw	t1, -44(sp)	! block 106
	lw	t2, -48(sp)	! block 106
	lw	t3, -52(sp)	! block 106
	lw	t4, -56(sp)	! block 106
	sw	t5, -36(sp)	! block 106
	sw	t0, -40(sp)	! block 106
	sw	t1, -44(sp)	! block 106
	sw	t2, -48(sp)	! block 106
	sw	t3, -52(sp)	! block 106
	sw	t4, -56(sp)	! block 106
	beq zero, zero, 	loop.14087
init_line_elements.2959:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	sw	t0, -16(sp)	! block 1
	sw	t1, -20(sp)	! block 1
loop.14163:
	lw	t0, -20(sp)	! block 2
	blt	t0, zero, bge_else.18484
	li	t0, 3	! block 3
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 24	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 24	! block 3
	sw	t0, -24(sp)	! block 3
	li	t0, 3	! block 3
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 32	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 32	! block 3
	mv	t1, t0	! block 3
	li	t0, 5	! block 3
	subi	sp, sp, 32	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 32	! block 3
	mv	s0, t0	! block 3
	li	t0, 3	! block 3
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 32	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 32	! block 3
	sw	t0, 4(s0)	! block 3
	li	t0, 3	! block 3
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 32	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 32	! block 3
	sw	t0, 8(s0)	! block 3
	li	t0, 3	! block 3
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 32	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 32	! block 3
	sw	t0, 12(s0)	! block 3
	li	t0, 3	! block 3
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 32	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 32	! block 3
	sw	t0, 16(s0)	! block 3
	li	t0, 5	! block 3
	mv	t1, zero	! block 3
	subi	sp, sp, 32	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 32	! block 3
	sw	t0, -28(sp)	! block 3
	li	t0, 5	! block 3
	mv	t1, zero	! block 3
	subi	sp, sp, 32	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 32	! block 3
	sw	t0, -32(sp)	! block 3
	li	t0, 3	! block 3
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
	mv	t1, t0	! block 3
	li	t0, 5	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
	mv	s1, t0	! block 3
	li	t0, 3	! block 3
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
	sw	t0, 4(s1)	! block 3
	li	t0, 3	! block 3
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
	sw	t0, 8(s1)	! block 3
	li	t0, 3	! block 3
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
	sw	t0, 12(s1)	! block 3
	li	t0, 3	! block 3
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
	sw	t0, 16(s1)	! block 3
	li	t0, 3	! block 3
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
	mv	t1, t0	! block 3
	li	t0, 5	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
	mv	s2, t0	! block 3
	li	t0, 3	! block 3
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
	sw	t0, 4(s2)	! block 3
	li	t0, 3	! block 3
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
	sw	t0, 8(s2)	! block 3
	li	t0, 3	! block 3
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
	sw	t0, 12(s2)	! block 3
	li	t0, 3	! block 3
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
	sw	t0, 16(s2)	! block 3
	li	t0, 1	! block 3
	mv	t1, zero	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
	sw	t0, -36(sp)	! block 3
	li	t0, 3	! block 3
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
	mv	t1, t0	! block 3
	li	t0, 5	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
	sw	t0, -40(sp)	! block 3
	li	t0, 3	! block 3
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 48	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 48	! block 3
	lw	t1, -40(sp)	! block 3
	sw	t0, 4(t1)	! block 3
	li	t0, 3	! block 3
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 48	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 48	! block 3
	lw	t1, -40(sp)	! block 3
	sw	t0, 8(t1)	! block 3
	li	t0, 3	! block 3
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 48	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 48	! block 3
	lw	t1, -40(sp)	! block 3
	sw	t0, 12(t1)	! block 3
	li	t0, 3	! block 3
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 48	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 48	! block 3
	lw	t1, -40(sp)	! block 3
	sw	t0, 16(t1)	! block 3
	mv	t0, hp	! block 3
	addi	hp, hp, 32	! block 3
	lw	t1, -40(sp)	! block 3
	sw	t1, 28(t0)	! block 3
	lw	t1, -36(sp)	! block 3
	sw	t1, 24(t0)	! block 3
	sw	s2, 20(t0)	! block 3
	sw	s1, 16(t0)	! block 3
	lw	t1, -32(sp)	! block 3
	sw	t1, 12(t0)	! block 3
	lw	t1, -28(sp)	! block 3
	sw	t1, 8(t0)	! block 3
	sw	s0, 4(t0)	! block 3
	lw	t1, -24(sp)	! block 3
	sw	t1, 0(t0)	! block 3
	lw	t1, -20(sp)	! block 3
	slli	t2, t1, 2	! block 3
	lw	t1, -16(sp)	! block 3
	add	t1, t1, t2	! block 3
	sw	t0, 0(t1)	! block 3
	lw	t0, -20(sp)	! block 3
	subi	t0, t0, 1	! block 3
	lw	t1, -16(sp)	! block 3
	sw	t1, -16(sp)	! block 3
	sw	t0, -20(sp)	! block 3
	beq zero, zero, 	loop.14163
bge_else.18484:
	lw	s0, -4(sp)	! block 4
	lw	s1, -8(sp)	! block 4
	lw	s2, -12(sp)	! block 4
	lw	t0, -16(sp)	! block 4
	ret
calc_dirvec.2969:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	fsw	f8, -16(sp)	! block 1
	fsw	f9, -20(sp)	! block 1
	fsw	f10, -24(sp)	! block 1
	fsw	f11, -28(sp)	! block 1
	fsw	f12, -32(sp)	! block 1
	fsw	f13, -36(sp)	! block 1
	fsw	f14, -40(sp)	! block 1
	fmv	f10, f0	! block 1
	fmv	f9, f2	! block 1
	fmv	f8, f3	! block 1
	flw	f12, 8(t6)	! block 1
	lw	t3, 4(t6)	! block 1
	sw	t3, -44(sp)	! block 1
	mv	s1, t0	! block 1
	mv	s2, t1	! block 1
	mv	s0, t2	! block 1
loop.14192:
	li	t0, 5	! block 2
	blt	s1, t0, bge_else.18485
	fsqr	f0, f10	! block 3
	fsqr	f2, f1	! block 3
	fadd	f0, f0, f2	! block 3
	la	tmp, l.12792
	flw	f2, 0(tmp)	! block 3
	fadd	f0, f0, f2	! block 3
	fsqrt	f3, f0	! block 3
	finv	f0, f3	! block 3
	fmul	f4, f10, f0	! block 3
	finv	f0, f3	! block 3
	fmul	f2, f1, f0	! block 3
	la	tmp, l.12792
	flw	f0, 0(tmp)	! block 3
	finv	f1, f3	! block 3
	fmul	f5, f0, f1	! block 3
	slli	t1, s2, 2	! block 3
	lw	t0, -44(sp)	! block 3
	add	t0, t0, t1	! block 3
	lw	t1, 0(t0)	! block 3
	slli	t0, s0, 2	! block 3
	add	t0, t1, t0	! block 3
	lw	t0, 0(t0)	! block 3
	lw	t0, 0(t0)	! block 3
	fsw	f4, 0(t0)	! block 3
	fsw	f2, 4(t0)	! block 3
	fsw	f5, 8(t0)	! block 3
	addi	t0, s0, 40	! block 3
	slli	t0, t0, 2	! block 3
	add	t0, t1, t0	! block 3
	lw	t0, 0(t0)	! block 3
	lw	t0, 0(t0)	! block 3
	fneg	f0, f2	! block 3
	fsw	f4, 0(t0)	! block 3
	fsw	f5, 4(t0)	! block 3
	fsw	f0, 8(t0)	! block 3
	addi	t0, s0, 80	! block 3
	slli	t0, t0, 2	! block 3
	add	t0, t1, t0	! block 3
	lw	t0, 0(t0)	! block 3
	lw	t0, 0(t0)	! block 3
	fneg	f0, f4	! block 3
	fneg	f1, f2	! block 3
	fsw	f5, 0(t0)	! block 3
	fsw	f0, 4(t0)	! block 3
	fsw	f1, 8(t0)	! block 3
	addi	t0, s0, 1	! block 3
	slli	t0, t0, 2	! block 3
	add	t0, t1, t0	! block 3
	lw	t0, 0(t0)	! block 3
	lw	t0, 0(t0)	! block 3
	fneg	f0, f4	! block 3
	fneg	f1, f2	! block 3
	fneg	f3, f5	! block 3
	fsw	f0, 0(t0)	! block 3
	fsw	f1, 4(t0)	! block 3
	fsw	f3, 8(t0)	! block 3
	addi	t0, s0, 41	! block 3
	slli	t0, t0, 2	! block 3
	add	t0, t1, t0	! block 3
	lw	t0, 0(t0)	! block 3
	lw	t0, 0(t0)	! block 3
	fneg	f0, f4	! block 3
	fneg	f1, f5	! block 3
	fsw	f0, 0(t0)	! block 3
	fsw	f1, 4(t0)	! block 3
	fsw	f2, 8(t0)	! block 3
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
	flw	f8, -16(sp)	! block 3
	flw	f9, -20(sp)	! block 3
	flw	f10, -24(sp)	! block 3
	flw	f11, -28(sp)	! block 3
	flw	f12, -32(sp)	! block 3
	flw	f13, -36(sp)	! block 3
	flw	f14, -40(sp)	! block 3
	fsw	f2, 8(t0)	! block 3
	ret
bge_else.18485:
	fmul	f0, f1, f1	! block 4
	la	tmp, l.13763
	flw	f1, 0(tmp)	! block 4
	fadd	f0, f0, f1	! block 4
	fsqrt	f13, f0	! block 4
	la	tmp, l.12792
	flw	f0, 0(tmp)	! block 4
	finv	f1, f13	! block 4
	fmul	f0, f0, f1	! block 4
	subi	sp, sp, 48	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, atan.2504	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 48	! block 4
	fmul	f10, f9, f0	! block 4
	fmv	f0, f10	! block 4
loop.14194:
	la	tmp, l.12832
	flw	f1, 0(tmp)	! block 5
	fless	t0, f1, f0	! block 5
	bne	t0, zero, beq_else.18486
	la	tmp, l.12892
	flw	f1, 0(tmp)	! block 6
	fadd	f0, f1, f0	! block 6
	beq zero, zero, 	loop.14194
	jal	zero, beq_cont.18487
beq_else.18486:
	la	tmp, l.12892
	flw	f1, 0(tmp)	! block 7
	fless	t0, f1, f0	! block 7
	bne	t0, zero, beq_else.18488
	jal	zero, beq_cont.18489
beq_else.18488:
	fsub	f0, f0, f1	! block 9
	beq zero, zero, 	loop.14194
beq_cont.18489:
beq_cont.18487:
	fless	t0, f0, f12	! block 12
	bne	t0, zero, beq_else.18490
	fsub	f0, f0, f12	! block 13
	la	tmp, l.12791
	flw	f1, 0(tmp)	! block 13
	fless	t0, f0, f1	! block 13
	bne	t0, zero, beq_else.18492
	fsub	f0, f12, f0	! block 15
	subi	sp, sp, 48	! block 15
	sw	ra, 0(sp)	! block 15
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 48	! block 15
	jal	zero, beq_cont.18493
beq_else.18492:
	subi	sp, sp, 48	! block 16
	sw	ra, 0(sp)	! block 16
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 16
	lw	ra, 0(sp)	! block 16
	addi	sp, sp, 48	! block 16
beq_cont.18493:
	fneg	f11, f0	! block 17
	jal	zero, beq_cont.18491
beq_else.18490:
	la	tmp, l.12791
	flw	f1, 0(tmp)	! block 14
	fless	t0, f0, f1	! block 14
	bne	t0, zero, beq_else.18494
	fsub	f0, f12, f0	! block 18
	subi	sp, sp, 48	! block 18
	sw	ra, 0(sp)	! block 18
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 18
	lw	ra, 0(sp)	! block 18
	addi	sp, sp, 48	! block 18
	fmv	f11, f0	! block 18
	jal	zero, beq_cont.18495
beq_else.18494:
	subi	sp, sp, 48	! block 19
	sw	ra, 0(sp)	! block 19
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 19
	lw	ra, 0(sp)	! block 19
	addi	sp, sp, 48	! block 19
	fmv	f11, f0	! block 19
beq_cont.18495:
beq_cont.18491:
loop.14202:
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 22
	fless	t0, f0, f10	! block 22
	bne	t0, zero, beq_else.18496
	la	tmp, l.12892
	flw	f0, 0(tmp)	! block 23
	fadd	f10, f0, f10	! block 23
	beq zero, zero, 	loop.14202
	jal	zero, beq_cont.18497
beq_else.18496:
	la	tmp, l.12892
	flw	f0, 0(tmp)	! block 24
	fless	t0, f0, f10	! block 24
	bne	t0, zero, beq_else.18498
	jal	zero, beq_cont.18499
beq_else.18498:
	fsub	f10, f10, f0	! block 26
	beq zero, zero, 	loop.14202
beq_cont.18499:
beq_cont.18497:
	fless	t0, f10, f12	! block 29
	bne	t0, zero, beq_else.18500
	fsub	f0, f10, f12	! block 30
	la	tmp, l.12791
	flw	f1, 0(tmp)	! block 30
	fless	t0, f0, f1	! block 30
	bne	t0, zero, beq_else.18502
	fsub	f0, f12, f0	! block 32
	subi	sp, sp, 48	! block 32
	sw	ra, 0(sp)	! block 32
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 32
	lw	ra, 0(sp)	! block 32
	addi	sp, sp, 48	! block 32
	fneg	f0, f0	! block 32
	jal	zero, beq_cont.18503
beq_else.18502:
	subi	sp, sp, 48	! block 33
	sw	ra, 0(sp)	! block 33
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 33
	lw	ra, 0(sp)	! block 33
	addi	sp, sp, 48	! block 33
beq_cont.18503:
	fneg	f0, f0	! block 34
	jal	zero, beq_cont.18501
beq_else.18500:
	la	tmp, l.12791
	flw	f0, 0(tmp)	! block 31
	fless	t0, f10, f0	! block 31
	bne	t0, zero, beq_else.18504
	fsub	f0, f12, f10	! block 35
	subi	sp, sp, 48	! block 35
	sw	ra, 0(sp)	! block 35
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 35
	lw	ra, 0(sp)	! block 35
	addi	sp, sp, 48	! block 35
	fneg	f0, f0	! block 35
	jal	zero, beq_cont.18505
beq_else.18504:
	fmv	f0, f10	! block 36
	subi	sp, sp, 48	! block 36
	sw	ra, 0(sp)	! block 36
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 36
	lw	ra, 0(sp)	! block 36
	addi	sp, sp, 48	! block 36
beq_cont.18505:
beq_cont.18501:
	finv	f0, f0	! block 38
	fmul	f0, f11, f0	! block 38
	fmul	f10, f13, f0	! block 38
	addi	s1, s1, 1	! block 38
	fmul	f0, f10, f10	! block 38
	la	tmp, l.13763
	flw	f1, 0(tmp)	! block 38
	fadd	f0, f0, f1	! block 38
	fsqrt	f13, f0	! block 38
	la	tmp, l.12792
	flw	f0, 0(tmp)	! block 38
	finv	f1, f13	! block 38
	fmul	f0, f0, f1	! block 38
	subi	sp, sp, 48	! block 38
	sw	ra, 0(sp)	! block 38
	jal	ra, atan.2504	! block 38
	lw	ra, 0(sp)	! block 38
	addi	sp, sp, 48	! block 38
	fmul	f14, f8, f0	! block 38
	fmv	f0, f14	! block 38
loop.14212:
	la	tmp, l.12832
	flw	f1, 0(tmp)	! block 39
	fless	t0, f1, f0	! block 39
	bne	t0, zero, beq_else.18506
	la	tmp, l.12892
	flw	f1, 0(tmp)	! block 40
	fadd	f0, f1, f0	! block 40
	beq zero, zero, 	loop.14212
	jal	zero, beq_cont.18507
beq_else.18506:
	la	tmp, l.12892
	flw	f1, 0(tmp)	! block 41
	fless	t0, f1, f0	! block 41
	bne	t0, zero, beq_else.18508
	jal	zero, beq_cont.18509
beq_else.18508:
	fsub	f0, f0, f1	! block 43
	beq zero, zero, 	loop.14212
beq_cont.18509:
beq_cont.18507:
	fless	t0, f0, f12	! block 46
	bne	t0, zero, beq_else.18510
	fsub	f0, f0, f12	! block 47
	la	tmp, l.12791
	flw	f1, 0(tmp)	! block 47
	fless	t0, f0, f1	! block 47
	bne	t0, zero, beq_else.18512
	fsub	f0, f12, f0	! block 49
	subi	sp, sp, 48	! block 49
	sw	ra, 0(sp)	! block 49
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 49
	lw	ra, 0(sp)	! block 49
	addi	sp, sp, 48	! block 49
	jal	zero, beq_cont.18513
beq_else.18512:
	subi	sp, sp, 48	! block 50
	sw	ra, 0(sp)	! block 50
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 50
	lw	ra, 0(sp)	! block 50
	addi	sp, sp, 48	! block 50
beq_cont.18513:
	fneg	f11, f0	! block 51
	jal	zero, beq_cont.18511
beq_else.18510:
	la	tmp, l.12791
	flw	f1, 0(tmp)	! block 48
	fless	t0, f0, f1	! block 48
	bne	t0, zero, beq_else.18514
	fsub	f0, f12, f0	! block 52
	subi	sp, sp, 48	! block 52
	sw	ra, 0(sp)	! block 52
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 52
	lw	ra, 0(sp)	! block 52
	addi	sp, sp, 48	! block 52
	fmv	f11, f0	! block 52
	jal	zero, beq_cont.18515
beq_else.18514:
	subi	sp, sp, 48	! block 53
	sw	ra, 0(sp)	! block 53
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 53
	lw	ra, 0(sp)	! block 53
	addi	sp, sp, 48	! block 53
	fmv	f11, f0	! block 53
beq_cont.18515:
beq_cont.18511:
loop.14220:
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 56
	fless	t0, f0, f14	! block 56
	bne	t0, zero, beq_else.18516
	la	tmp, l.12892
	flw	f0, 0(tmp)	! block 57
	fadd	f14, f0, f14	! block 57
	beq zero, zero, 	loop.14220
	jal	zero, beq_cont.18517
beq_else.18516:
	la	tmp, l.12892
	flw	f0, 0(tmp)	! block 58
	fless	t0, f0, f14	! block 58
	bne	t0, zero, beq_else.18518
	jal	zero, beq_cont.18519
beq_else.18518:
	fsub	f14, f14, f0	! block 60
	beq zero, zero, 	loop.14220
beq_cont.18519:
beq_cont.18517:
	fless	t0, f14, f12	! block 63
	bne	t0, zero, beq_else.18520
	fsub	f0, f14, f12	! block 64
	la	tmp, l.12791
	flw	f1, 0(tmp)	! block 64
	fless	t0, f0, f1	! block 64
	bne	t0, zero, beq_else.18522
	fsub	f0, f12, f0	! block 66
	subi	sp, sp, 48	! block 66
	sw	ra, 0(sp)	! block 66
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 66
	lw	ra, 0(sp)	! block 66
	addi	sp, sp, 48	! block 66
	fneg	f0, f0	! block 66
	jal	zero, beq_cont.18523
beq_else.18522:
	subi	sp, sp, 48	! block 67
	sw	ra, 0(sp)	! block 67
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 67
	lw	ra, 0(sp)	! block 67
	addi	sp, sp, 48	! block 67
beq_cont.18523:
	fneg	f0, f0	! block 68
	jal	zero, beq_cont.18521
beq_else.18520:
	la	tmp, l.12791
	flw	f0, 0(tmp)	! block 65
	fless	t0, f14, f0	! block 65
	bne	t0, zero, beq_else.18524
	fsub	f0, f12, f14	! block 69
	subi	sp, sp, 48	! block 69
	sw	ra, 0(sp)	! block 69
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 69
	lw	ra, 0(sp)	! block 69
	addi	sp, sp, 48	! block 69
	fneg	f0, f0	! block 69
	jal	zero, beq_cont.18525
beq_else.18524:
	fmv	f0, f14	! block 70
	subi	sp, sp, 48	! block 70
	sw	ra, 0(sp)	! block 70
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 70
	lw	ra, 0(sp)	! block 70
	addi	sp, sp, 48	! block 70
beq_cont.18525:
beq_cont.18521:
	finv	f0, f0	! block 72
	fmul	f0, f11, f0	! block 72
	fmul	f1, f13, f0	! block 72
	mv	t2, s1	! block 72
	mv	t1, s2	! block 72
	mv	t0, s0	! block 72
	mv	s1, t2	! block 72
	mv	s2, t1	! block 72
	mv	s0, t0	! block 72
	beq zero, zero, 	loop.14192
calc_dirvecs.2977:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	fsw	f8, -16(sp)	! block 1
	fmv	f8, f0	! block 1
	lw	t3, 4(t6)	! block 1
	sw	t3, -20(sp)	! block 1
	mv	s0, t0	! block 1
	mv	s2, t1	! block 1
	mv	s1, t2	! block 1
loop.14264:
	blt	s0, zero, bge_else.18526
	itof	f0, s0	! block 3
	la	tmp, l.14265
	flw	f1, 0(tmp)	! block 3
	fmul	f0, f0, f1	! block 3
	la	tmp, l.14266
	flw	f1, 0(tmp)	! block 3
	fsub	f2, f0, f1	! block 3
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 3
	lw	t6, -20(sp)	! block 3
	mv	t0, zero	! block 3
	mv	t1, s2	! block 3
	mv	t2, s1	! block 3
	fmv	f1, f0	! block 3
	fmv	f3, f8	! block 3
	subi	sp, sp, 24	! block 3
	sw	ra, 0(sp)	! block 3
	lw	tmp, 0(t6)	! block 3
	jalr	ra, tmp, 0	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 24	! block 3
	itof	f0, s0	! block 3
	la	tmp, l.14265
	flw	f1, 0(tmp)	! block 3
	fmul	f0, f0, f1	! block 3
	la	tmp, l.13763
	flw	f1, 0(tmp)	! block 3
	fadd	f2, f0, f1	! block 3
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 3
	addi	t2, s1, 2	! block 3
	lw	t6, -20(sp)	! block 3
	mv	t0, zero	! block 3
	mv	t1, s2	! block 3
	fmv	f1, f0	! block 3
	fmv	f3, f8	! block 3
	subi	sp, sp, 24	! block 3
	sw	ra, 0(sp)	! block 3
	lw	tmp, 0(t6)	! block 3
	jalr	ra, tmp, 0	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 24	! block 3
	subi	t2, s0, 1	! block 3
	addi	t1, s2, 1	! block 3
	li	t0, 5	! block 3
	blt	t1, t0, bge_else.18527
	subi	t1, t1, 5	! block 5
	jal	zero, bge_cont.18528
bge_else.18527:
bge_cont.18528:
	mv	t0, s1	! block 7
	mv	s0, t2	! block 7
	mv	s2, t1	! block 7
	mv	s1, t0	! block 7
	beq zero, zero, 	loop.14264
bge_else.18526:
	lw	s0, -4(sp)	! block 4
	lw	s1, -8(sp)	! block 4
	lw	s2, -12(sp)	! block 4
	flw	f8, -16(sp)	! block 4
	ret
create_dirvecs.2991:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	lw	t1, 8(t6)	! block 1
	sw	t1, -16(sp)	! block 1
	lw	t1, 4(t6)	! block 1
	sw	t1, -20(sp)	! block 1
	mv	s0, t0	! block 1
loop.14271:
	blt	s0, zero, bge_else.18529
	li	s2, 120	! block 3
	li	t0, 3	! block 3
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 24	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 24	! block 3
	mv	s1, t0	! block 3
	lw	t0, -16(sp)	! block 3
	lw	t0, 0(t0)	! block 3
	mv	t1, s1	! block 3
	subi	sp, sp, 24	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 24	! block 3
	mv	t1, hp	! block 3
	addi	hp, hp, 8	! block 3
	sw	t0, 4(t1)	! block 3
	sw	s1, 0(t1)	! block 3
	mv	t0, s2	! block 3
	subi	sp, sp, 24	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 24	! block 3
	slli	t2, s0, 2	! block 3
	lw	t1, -20(sp)	! block 3
	add	t1, t1, t2	! block 3
	sw	t0, 0(t1)	! block 3
	slli	t1, s0, 2	! block 3
	lw	t0, -20(sp)	! block 3
	add	t0, t0, t1	! block 3
	lw	t0, 0(t0)	! block 3
	mv	s2, t0	! block 3
	li	s1, 118	! block 3
loop.14278:
	blt	s1, zero, bge_else.18530
	li	t0, 3	! block 6
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 6
	subi	sp, sp, 24	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, min_caml_create_float_array	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 24	! block 6
	sw	t0, -24(sp)	! block 6
	lw	t0, -16(sp)	! block 6
	lw	t0, 0(t0)	! block 6
	lw	t1, -24(sp)	! block 6
	subi	sp, sp, 32	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, min_caml_create_array	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 32	! block 6
	mv	t1, hp	! block 6
	addi	hp, hp, 8	! block 6
	sw	t0, 4(t1)	! block 6
	lw	t0, -24(sp)	! block 6
	sw	t0, 0(t1)	! block 6
	slli	t0, s1, 2	! block 6
	add	t0, s2, t0	! block 6
	sw	t1, 0(t0)	! block 6
	subi	t0, s1, 1	! block 6
	mv	t1, s2	! block 6
	mv	s2, t1	! block 6
	mv	s1, t0	! block 6
	beq zero, zero, 	loop.14278
	jal	zero, bge_cont.18531
bge_else.18530:
bge_cont.18531:
	subi	t0, s0, 1	! block 9
	mv	s0, t0	! block 9
	beq zero, zero, 	loop.14271
bge_else.18529:
	lw	s0, -4(sp)	! block 4
	lw	s1, -8(sp)	! block 4
	lw	s2, -12(sp)	! block 4
	ret
setup_rect_reflection.3007:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	fsw	f8, -16(sp)	! block 1
	fsw	f9, -20(sp)	! block 1
	fsw	f10, -24(sp)	! block 1
	fsw	f11, -28(sp)	! block 1
	fsw	f12, -32(sp)	! block 1
	lw	t2, 20(t6)	! block 1
	sw	t2, -36(sp)	! block 1
	lw	t2, 16(t6)	! block 1
	sw	t2, -40(sp)	! block 1
	lw	t2, 12(t6)	! block 1
	sw	t2, -44(sp)	! block 1
	lw	t2, 8(t6)	! block 1
	sw	t2, -48(sp)	! block 1
	lw	t2, 4(t6)	! block 1
	sw	t2, -52(sp)	! block 1
	slli	t0, t0, 2	! block 1
	sw	t0, -56(sp)	! block 1
	lw	t0, -44(sp)	! block 1
	lw	t0, 0(t0)	! block 1
	sw	t0, -60(sp)	! block 1
	la	tmp, l.12792
	flw	f0, 0(tmp)	! block 1
	lw	t0, 28(t1)	! block 1
	flw	f1, 0(t0)	! block 1
	fsub	f9, f0, f1	! block 1
	lw	t0, -52(sp)	! block 1
	flw	f0, 0(t0)	! block 1
	fneg	f10, f0	! block 1
	lw	t0, -52(sp)	! block 1
	flw	f0, 4(t0)	! block 1
	fneg	f11, f0	! block 1
	lw	t0, -52(sp)	! block 1
	flw	f0, 8(t0)	! block 1
	fneg	f12, f0	! block 1
	lw	t0, -56(sp)	! block 1
	addi	t0, t0, 1	! block 1
	sw	t0, -64(sp)	! block 1
	lw	t0, -52(sp)	! block 1
	flw	f8, 0(t0)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 72	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 72	! block 1
	mv	s0, t0	! block 1
	lw	t0, -48(sp)	! block 1
	lw	t0, 0(t0)	! block 1
	mv	t1, s0	! block 1
	subi	sp, sp, 72	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 72	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 8	! block 1
	sw	t0, 4(t1)	! block 1
	sw	s0, 0(t1)	! block 1
	sw	t1, -68(sp)	! block 1
	fsw	f8, 0(s0)	! block 1
	fsw	f11, 4(s0)	! block 1
	fsw	f12, 8(s0)	! block 1
	lw	t0, -48(sp)	! block 1
	lw	t0, 0(t0)	! block 1
	li	t1, 1	! block 1
	sw	t1, -72(sp)	! block 1
	subi	t0, t0, 1	! block 1
	lw	s1, -68(sp)	! block 1
	mv	s0, t0	! block 1
loop.14301:
	blt	s0, zero, bge_else.18532
	slli	t1, s0, 2	! block 3
	lw	t0, -40(sp)	! block 3
	add	t0, t0, t1	! block 3
	lw	t1, 0(t0)	! block 3
	lw	s2, 4(s1)	! block 3
	lw	t0, 0(s1)	! block 3
	lw	t2, 4(t1)	! block 3
	lw	t3, -72(sp)	! block 3
	bne	t2, t3, beq_else.18534
	subi	sp, sp, 80	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, setup_rect_table.2762	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 80	! block 5
	slli	t1, s0, 2	! block 5
	add	t1, s2, t1	! block 5
	sw	t0, 0(t1)	! block 5
	jal	zero, beq_cont.18535
beq_else.18534:
	li	t3, 2	! block 6
	bne	t2, t3, beq_else.18536
	subi	sp, sp, 80	! block 7
	sw	ra, 0(sp)	! block 7
	jal	ra, setup_surface_table.2765	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 80	! block 7
	slli	t1, s0, 2	! block 7
	add	t1, s2, t1	! block 7
	sw	t0, 0(t1)	! block 7
	jal	zero, beq_cont.18537
beq_else.18536:
	subi	sp, sp, 80	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, setup_second_table.2768	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 80	! block 8
	slli	t1, s0, 2	! block 8
	add	t1, s2, t1	! block 8
	sw	t0, 0(t1)	! block 8
beq_cont.18537:
beq_cont.18535:
	subi	t0, s0, 1	! block 10
	mv	t1, s1	! block 10
	mv	s1, t1	! block 10
	mv	s0, t0	! block 10
	beq zero, zero, 	loop.14301
	jal	zero, bge_cont.18533
bge_else.18532:
bge_cont.18533:
	mv	t0, hp	! block 12
	addi	hp, hp, 16	! block 12
	fsw	f9, 8(t0)	! block 12
	lw	t1, -68(sp)	! block 12
	sw	t1, 4(t0)	! block 12
	lw	t1, -64(sp)	! block 12
	sw	t1, 0(t0)	! block 12
	lw	t1, -60(sp)	! block 12
	slli	t2, t1, 2	! block 12
	lw	t1, -36(sp)	! block 12
	add	t1, t1, t2	! block 12
	sw	t0, 0(t1)	! block 12
	lw	t0, -60(sp)	! block 12
	addi	t0, t0, 1	! block 12
	sw	t0, -76(sp)	! block 12
	lw	t0, -56(sp)	! block 12
	addi	t0, t0, 2	! block 12
	sw	t0, -80(sp)	! block 12
	lw	t0, -52(sp)	! block 12
	flw	f8, 4(t0)	! block 12
	li	t0, 3	! block 12
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 12
	subi	sp, sp, 88	! block 12
	sw	ra, 0(sp)	! block 12
	jal	ra, min_caml_create_float_array	! block 12
	lw	ra, 0(sp)	! block 12
	addi	sp, sp, 88	! block 12
	mv	s0, t0	! block 12
	lw	t0, -48(sp)	! block 12
	lw	t0, 0(t0)	! block 12
	mv	t1, s0	! block 12
	subi	sp, sp, 88	! block 12
	sw	ra, 0(sp)	! block 12
	jal	ra, min_caml_create_array	! block 12
	lw	ra, 0(sp)	! block 12
	addi	sp, sp, 88	! block 12
	mv	t1, hp	! block 12
	addi	hp, hp, 8	! block 12
	sw	t0, 4(t1)	! block 12
	sw	s0, 0(t1)	! block 12
	sw	t1, -84(sp)	! block 12
	fsw	f10, 0(s0)	! block 12
	fsw	f8, 4(s0)	! block 12
	fsw	f12, 8(s0)	! block 12
	lw	t0, -48(sp)	! block 12
	lw	t0, 0(t0)	! block 12
	li	t1, 1	! block 12
	sw	t1, -88(sp)	! block 12
	subi	t0, t0, 1	! block 12
	lw	s1, -84(sp)	! block 12
	mv	s0, t0	! block 12
loop.14322:
	blt	s0, zero, bge_else.18538
	slli	t1, s0, 2	! block 14
	lw	t0, -40(sp)	! block 14
	add	t0, t0, t1	! block 14
	lw	t1, 0(t0)	! block 14
	lw	s2, 4(s1)	! block 14
	lw	t0, 0(s1)	! block 14
	lw	t2, 4(t1)	! block 14
	lw	t3, -88(sp)	! block 14
	bne	t2, t3, beq_else.18540
	subi	sp, sp, 96	! block 16
	sw	ra, 0(sp)	! block 16
	jal	ra, setup_rect_table.2762	! block 16
	lw	ra, 0(sp)	! block 16
	addi	sp, sp, 96	! block 16
	slli	t1, s0, 2	! block 16
	add	t1, s2, t1	! block 16
	sw	t0, 0(t1)	! block 16
	jal	zero, beq_cont.18541
beq_else.18540:
	li	t3, 2	! block 17
	bne	t2, t3, beq_else.18542
	subi	sp, sp, 96	! block 18
	sw	ra, 0(sp)	! block 18
	jal	ra, setup_surface_table.2765	! block 18
	lw	ra, 0(sp)	! block 18
	addi	sp, sp, 96	! block 18
	slli	t1, s0, 2	! block 18
	add	t1, s2, t1	! block 18
	sw	t0, 0(t1)	! block 18
	jal	zero, beq_cont.18543
beq_else.18542:
	subi	sp, sp, 96	! block 19
	sw	ra, 0(sp)	! block 19
	jal	ra, setup_second_table.2768	! block 19
	lw	ra, 0(sp)	! block 19
	addi	sp, sp, 96	! block 19
	slli	t1, s0, 2	! block 19
	add	t1, s2, t1	! block 19
	sw	t0, 0(t1)	! block 19
beq_cont.18543:
beq_cont.18541:
	subi	t0, s0, 1	! block 21
	mv	t1, s1	! block 21
	mv	s1, t1	! block 21
	mv	s0, t0	! block 21
	beq zero, zero, 	loop.14322
	jal	zero, bge_cont.18539
bge_else.18538:
bge_cont.18539:
	mv	t0, hp	! block 23
	addi	hp, hp, 16	! block 23
	fsw	f9, 8(t0)	! block 23
	lw	t1, -84(sp)	! block 23
	sw	t1, 4(t0)	! block 23
	lw	t1, -80(sp)	! block 23
	sw	t1, 0(t0)	! block 23
	lw	t1, -76(sp)	! block 23
	slli	t2, t1, 2	! block 23
	lw	t1, -36(sp)	! block 23
	add	t1, t1, t2	! block 23
	sw	t0, 0(t1)	! block 23
	lw	t0, -60(sp)	! block 23
	addi	t0, t0, 2	! block 23
	sw	t0, -92(sp)	! block 23
	li	t0, 3	! block 23
	lw	t1, -56(sp)	! block 23
	addi	t1, t1, 3	! block 23
	sw	t1, -96(sp)	! block 23
	lw	t1, -52(sp)	! block 23
	flw	f8, 8(t1)	! block 23
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 23
	subi	sp, sp, 104	! block 23
	sw	ra, 0(sp)	! block 23
	jal	ra, min_caml_create_float_array	! block 23
	lw	ra, 0(sp)	! block 23
	addi	sp, sp, 104	! block 23
	mv	s0, t0	! block 23
	lw	t0, -48(sp)	! block 23
	lw	t0, 0(t0)	! block 23
	mv	t1, s0	! block 23
	subi	sp, sp, 104	! block 23
	sw	ra, 0(sp)	! block 23
	jal	ra, min_caml_create_array	! block 23
	lw	ra, 0(sp)	! block 23
	addi	sp, sp, 104	! block 23
	mv	t1, hp	! block 23
	addi	hp, hp, 8	! block 23
	sw	t0, 4(t1)	! block 23
	sw	s0, 0(t1)	! block 23
	sw	t1, -100(sp)	! block 23
	fsw	f10, 0(s0)	! block 23
	fsw	f11, 4(s0)	! block 23
	fsw	f8, 8(s0)	! block 23
	lw	t0, -48(sp)	! block 23
	lw	t0, 0(t0)	! block 23
	li	t1, 1	! block 23
	sw	t1, -104(sp)	! block 23
	subi	t0, t0, 1	! block 23
	lw	s1, -100(sp)	! block 23
	mv	s0, t0	! block 23
loop.14343:
	blt	s0, zero, bge_else.18544
	slli	t1, s0, 2	! block 25
	lw	t0, -40(sp)	! block 25
	add	t0, t0, t1	! block 25
	lw	t1, 0(t0)	! block 25
	lw	s2, 4(s1)	! block 25
	lw	t0, 0(s1)	! block 25
	lw	t2, 4(t1)	! block 25
	lw	t3, -104(sp)	! block 25
	bne	t2, t3, beq_else.18546
	subi	sp, sp, 112	! block 27
	sw	ra, 0(sp)	! block 27
	jal	ra, setup_rect_table.2762	! block 27
	lw	ra, 0(sp)	! block 27
	addi	sp, sp, 112	! block 27
	slli	t1, s0, 2	! block 27
	add	t1, s2, t1	! block 27
	sw	t0, 0(t1)	! block 27
	jal	zero, beq_cont.18547
beq_else.18546:
	li	t3, 2	! block 28
	bne	t2, t3, beq_else.18548
	subi	sp, sp, 112	! block 29
	sw	ra, 0(sp)	! block 29
	jal	ra, setup_surface_table.2765	! block 29
	lw	ra, 0(sp)	! block 29
	addi	sp, sp, 112	! block 29
	slli	t1, s0, 2	! block 29
	add	t1, s2, t1	! block 29
	sw	t0, 0(t1)	! block 29
	jal	zero, beq_cont.18549
beq_else.18548:
	subi	sp, sp, 112	! block 30
	sw	ra, 0(sp)	! block 30
	jal	ra, setup_second_table.2768	! block 30
	lw	ra, 0(sp)	! block 30
	addi	sp, sp, 112	! block 30
	slli	t1, s0, 2	! block 30
	add	t1, s2, t1	! block 30
	sw	t0, 0(t1)	! block 30
beq_cont.18549:
beq_cont.18547:
	subi	t0, s0, 1	! block 32
	mv	t1, s1	! block 32
	mv	s1, t1	! block 32
	mv	s0, t0	! block 32
	beq zero, zero, 	loop.14343
	jal	zero, bge_cont.18545
bge_else.18544:
bge_cont.18545:
	mv	t0, hp	! block 34
	addi	hp, hp, 16	! block 34
	fsw	f9, 8(t0)	! block 34
	lw	t1, -100(sp)	! block 34
	sw	t1, 4(t0)	! block 34
	lw	t1, -96(sp)	! block 34
	sw	t1, 0(t0)	! block 34
	lw	t1, -92(sp)	! block 34
	slli	t2, t1, 2	! block 34
	lw	t1, -36(sp)	! block 34
	add	t1, t1, t2	! block 34
	sw	t0, 0(t1)	! block 34
	lw	t0, -60(sp)	! block 34
	addi	t1, t0, 3	! block 34
	lw	s0, -4(sp)	! block 34
	lw	s1, -8(sp)	! block 34
	lw	s2, -12(sp)	! block 34
	flw	f8, -16(sp)	! block 34
	flw	f9, -20(sp)	! block 34
	flw	f10, -24(sp)	! block 34
	flw	f11, -28(sp)	! block 34
	flw	f12, -32(sp)	! block 34
	lw	t0, -44(sp)	! block 34
	sw	t1, 0(t0)	! block 34
	ret
setup_surface_reflection.3010:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	fsw	f8, -16(sp)	! block 1
	fsw	f9, -20(sp)	! block 1
	fsw	f10, -24(sp)	! block 1
	fsw	f11, -28(sp)	! block 1
	lw	t2, 20(t6)	! block 1
	sw	t2, -32(sp)	! block 1
	lw	t2, 16(t6)	! block 1
	sw	t2, -36(sp)	! block 1
	lw	t2, 12(t6)	! block 1
	sw	t2, -40(sp)	! block 1
	lw	s1, 8(t6)	! block 1
	lw	t2, 4(t6)	! block 1
	slli	t0, t0, 2	! block 1
	addi	t0, t0, 1	! block 1
	sw	t0, -44(sp)	! block 1
	lw	t0, -40(sp)	! block 1
	lw	t0, 0(t0)	! block 1
	sw	t0, -48(sp)	! block 1
	la	tmp, l.12792
	flw	f0, 0(tmp)	! block 1
	lw	t0, 28(t1)	! block 1
	flw	f1, 0(t0)	! block 1
	fsub	f11, f0, f1	! block 1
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
	la	tmp, l.12793
	flw	f1, 0(tmp)	! block 1
	lw	t0, 16(t1)	! block 1
	flw	f0, 0(t0)	! block 1
	fmul	f0, f1, f0	! block 1
	fmul	f0, f0, f5	! block 1
	fsub	f8, f0, f2	! block 1
	lw	t0, 16(t1)	! block 1
	flw	f0, 4(t0)	! block 1
	fmul	f0, f1, f0	! block 1
	fmul	f0, f0, f5	! block 1
	fsub	f9, f0, f3	! block 1
	lw	t0, 16(t1)	! block 1
	flw	f0, 8(t0)	! block 1
	fmul	f0, f1, f0	! block 1
	fmul	f0, f0, f5	! block 1
	fsub	f10, f0, f4	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 56	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 56	! block 1
	mv	s0, t0	! block 1
	lw	t0, 0(s1)	! block 1
	mv	t1, s0	! block 1
	subi	sp, sp, 56	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 56	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 8	! block 1
	sw	t0, 4(t1)	! block 1
	sw	s0, 0(t1)	! block 1
	sw	t1, -52(sp)	! block 1
	fsw	f8, 0(s0)	! block 1
	fsw	f9, 4(s0)	! block 1
	fsw	f10, 8(s0)	! block 1
	lw	t0, 0(s1)	! block 1
	li	t1, 1	! block 1
	sw	t1, -56(sp)	! block 1
	subi	t0, t0, 1	! block 1
	lw	s1, -52(sp)	! block 1
	mv	s0, t0	! block 1
loop.14375:
	blt	s0, zero, bge_else.18550
	slli	t1, s0, 2	! block 3
	lw	t0, -36(sp)	! block 3
	add	t0, t0, t1	! block 3
	lw	t1, 0(t0)	! block 3
	lw	s2, 4(s1)	! block 3
	lw	t0, 0(s1)	! block 3
	lw	t2, 4(t1)	! block 3
	lw	t3, -56(sp)	! block 3
	bne	t2, t3, beq_else.18552
	subi	sp, sp, 64	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, setup_rect_table.2762	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 64	! block 5
	slli	t1, s0, 2	! block 5
	add	t1, s2, t1	! block 5
	sw	t0, 0(t1)	! block 5
	jal	zero, beq_cont.18553
beq_else.18552:
	li	t3, 2	! block 6
	bne	t2, t3, beq_else.18554
	subi	sp, sp, 64	! block 7
	sw	ra, 0(sp)	! block 7
	jal	ra, setup_surface_table.2765	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 64	! block 7
	slli	t1, s0, 2	! block 7
	add	t1, s2, t1	! block 7
	sw	t0, 0(t1)	! block 7
	jal	zero, beq_cont.18555
beq_else.18554:
	subi	sp, sp, 64	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, setup_second_table.2768	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 64	! block 8
	slli	t1, s0, 2	! block 8
	add	t1, s2, t1	! block 8
	sw	t0, 0(t1)	! block 8
beq_cont.18555:
beq_cont.18553:
	subi	t0, s0, 1	! block 10
	mv	t1, s1	! block 10
	mv	s1, t1	! block 10
	mv	s0, t0	! block 10
	beq zero, zero, 	loop.14375
	jal	zero, bge_cont.18551
bge_else.18550:
bge_cont.18551:
	mv	t0, hp	! block 12
	addi	hp, hp, 16	! block 12
	fsw	f11, 8(t0)	! block 12
	lw	t1, -52(sp)	! block 12
	sw	t1, 4(t0)	! block 12
	lw	t1, -44(sp)	! block 12
	sw	t1, 0(t0)	! block 12
	lw	t1, -48(sp)	! block 12
	slli	t2, t1, 2	! block 12
	lw	t1, -32(sp)	! block 12
	add	t1, t1, t2	! block 12
	sw	t0, 0(t1)	! block 12
	lw	t0, -48(sp)	! block 12
	addi	t1, t0, 1	! block 12
	lw	s0, -4(sp)	! block 12
	lw	s1, -8(sp)	! block 12
	lw	s2, -12(sp)	! block 12
	flw	f8, -16(sp)	! block 12
	flw	f9, -20(sp)	! block 12
	flw	f10, -24(sp)	! block 12
	flw	f11, -28(sp)	! block 12
	lw	t0, -40(sp)	! block 12
	sw	t1, 0(t0)	! block 12
	ret
rt.3015:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	sw	t2, -16(sp)	! block 1
	lw	t2, 88(t6)	! block 1
	sw	t2, -20(sp)	! block 1
	lw	t2, 84(t6)	! block 1
	sw	t2, -24(sp)	! block 1
	lw	t2, 80(t6)	! block 1
	sw	t2, -28(sp)	! block 1
	lw	t2, 76(t6)	! block 1
	sw	t2, -32(sp)	! block 1
	lw	t2, 72(t6)	! block 1
	sw	t2, -36(sp)	! block 1
	lw	t2, 68(t6)	! block 1
	sw	t2, -40(sp)	! block 1
	lw	t2, 64(t6)	! block 1
	sw	t2, -44(sp)	! block 1
	lw	t2, 60(t6)	! block 1
	sw	t2, -48(sp)	! block 1
	lw	s1, 56(t6)	! block 1
	lw	t2, 52(t6)	! block 1
	sw	t2, -52(sp)	! block 1
	lw	t2, 48(t6)	! block 1
	sw	t2, -56(sp)	! block 1
	lw	t2, 44(t6)	! block 1
	sw	t2, -60(sp)	! block 1
	lw	t2, 40(t6)	! block 1
	sw	t2, -64(sp)	! block 1
	lw	t2, 36(t6)	! block 1
	sw	t2, -68(sp)	! block 1
	lw	t2, 32(t6)	! block 1
	sw	t2, -72(sp)	! block 1
	lw	t2, 28(t6)	! block 1
	sw	t2, -76(sp)	! block 1
	lw	t2, 24(t6)	! block 1
	sw	t2, -80(sp)	! block 1
	lw	t2, 20(t6)	! block 1
	sw	t2, -84(sp)	! block 1
	lw	t2, 16(t6)	! block 1
	sw	t2, -88(sp)	! block 1
	lw	t2, 12(t6)	! block 1
	sw	t2, -92(sp)	! block 1
	lw	t2, 8(t6)	! block 1
	sw	t2, -96(sp)	! block 1
	lw	s2, 4(t6)	! block 1
	lw	t2, -80(sp)	! block 1
	sw	t0, 0(t2)	! block 1
	lw	t2, -80(sp)	! block 1
	sw	t1, 4(t2)	! block 1
	srai	t3, t0, 1	! block 1
	lw	t2, -84(sp)	! block 1
	sw	t3, 0(t2)	! block 1
	srai	t2, t1, 1	! block 1
	lw	t1, -84(sp)	! block 1
	sw	t2, 4(t1)	! block 1
	la	tmp, l.14392
	flw	f0, 0(tmp)	! block 1
	itof	f1, t0	! block 1
	finv	f1, f1	! block 1
	fmul	f0, f0, f1	! block 1
	lw	t0, -44(sp)	! block 1
	fsw	f0, 0(t0)	! block 1
	lw	t0, -80(sp)	! block 1
	lw	t0, 0(t0)	! block 1
	sw	t0, -100(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 104	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 104	! block 1
	sw	t0, -104(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 112	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 112	! block 1
	mv	t1, t0	! block 1
	li	t0, 5	! block 1
	subi	sp, sp, 112	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 112	! block 1
	mv	s0, t0	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 112	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 112	! block 1
	sw	t0, 4(s0)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 112	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 112	! block 1
	sw	t0, 8(s0)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 112	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 112	! block 1
	sw	t0, 12(s0)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 112	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 112	! block 1
	sw	t0, 16(s0)	! block 1
	li	t0, 5	! block 1
	mv	t1, zero	! block 1
	subi	sp, sp, 112	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 112	! block 1
	sw	t0, -108(sp)	! block 1
	li	t0, 5	! block 1
	mv	t1, zero	! block 1
	subi	sp, sp, 112	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 112	! block 1
	sw	t0, -112(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 120	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 120	! block 1
	mv	t1, t0	! block 1
	li	t0, 5	! block 1
	subi	sp, sp, 120	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 120	! block 1
	sw	t0, -116(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 120	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 120	! block 1
	lw	t1, -116(sp)	! block 1
	sw	t0, 4(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 120	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 120	! block 1
	lw	t1, -116(sp)	! block 1
	sw	t0, 8(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 120	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 120	! block 1
	lw	t1, -116(sp)	! block 1
	sw	t0, 12(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 120	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 120	! block 1
	lw	t1, -116(sp)	! block 1
	sw	t0, 16(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 120	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 120	! block 1
	mv	t1, t0	! block 1
	li	t0, 5	! block 1
	subi	sp, sp, 120	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 120	! block 1
	sw	t0, -120(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 128	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 128	! block 1
	lw	t1, -120(sp)	! block 1
	sw	t0, 4(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 128	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 128	! block 1
	lw	t1, -120(sp)	! block 1
	sw	t0, 8(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 128	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 128	! block 1
	lw	t1, -120(sp)	! block 1
	sw	t0, 12(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 128	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 128	! block 1
	lw	t1, -120(sp)	! block 1
	sw	t0, 16(t1)	! block 1
	li	t0, 1	! block 1
	mv	t1, zero	! block 1
	subi	sp, sp, 128	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 128	! block 1
	sw	t0, -124(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 128	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 128	! block 1
	mv	t1, t0	! block 1
	li	t0, 5	! block 1
	subi	sp, sp, 128	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 128	! block 1
	sw	t0, -128(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 136	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 136	! block 1
	lw	t1, -128(sp)	! block 1
	sw	t0, 4(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 136	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 136	! block 1
	lw	t1, -128(sp)	! block 1
	sw	t0, 8(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 136	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 136	! block 1
	lw	t1, -128(sp)	! block 1
	sw	t0, 12(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 136	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 136	! block 1
	lw	t1, -128(sp)	! block 1
	sw	t0, 16(t1)	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 32	! block 1
	lw	t0, -128(sp)	! block 1
	sw	t0, 28(t1)	! block 1
	lw	t0, -124(sp)	! block 1
	sw	t0, 24(t1)	! block 1
	lw	t0, -120(sp)	! block 1
	sw	t0, 20(t1)	! block 1
	lw	t0, -116(sp)	! block 1
	sw	t0, 16(t1)	! block 1
	lw	t0, -112(sp)	! block 1
	sw	t0, 12(t1)	! block 1
	lw	t0, -108(sp)	! block 1
	sw	t0, 8(t1)	! block 1
	sw	s0, 4(t1)	! block 1
	lw	t0, -104(sp)	! block 1
	sw	t0, 0(t1)	! block 1
	lw	t0, -100(sp)	! block 1
	subi	sp, sp, 136	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 136	! block 1
	lw	t1, -80(sp)	! block 1
	lw	t1, 0(t1)	! block 1
	subi	t1, t1, 2	! block 1
	subi	sp, sp, 136	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, init_line_elements.2959	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 136	! block 1
	sw	t0, -132(sp)	! block 1
	lw	t0, -80(sp)	! block 1
	lw	t0, 0(t0)	! block 1
	sw	t0, -136(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 144	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 144	! block 1
	sw	t0, -140(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12832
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
	mv	s0, t0	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 144	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 144	! block 1
	sw	t0, 4(s0)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 144	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 144	! block 1
	sw	t0, 8(s0)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 144	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 144	! block 1
	sw	t0, 12(s0)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 144	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 144	! block 1
	sw	t0, 16(s0)	! block 1
	li	t0, 5	! block 1
	mv	t1, zero	! block 1
	subi	sp, sp, 144	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 144	! block 1
	sw	t0, -144(sp)	! block 1
	li	t0, 5	! block 1
	mv	t1, zero	! block 1
	subi	sp, sp, 152	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 152	! block 1
	sw	t0, -148(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12832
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
	sw	t0, -152(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 160	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 160	! block 1
	lw	t1, -152(sp)	! block 1
	sw	t0, 4(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 160	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 160	! block 1
	lw	t1, -152(sp)	! block 1
	sw	t0, 8(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 160	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 160	! block 1
	lw	t1, -152(sp)	! block 1
	sw	t0, 12(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 160	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 160	! block 1
	lw	t1, -152(sp)	! block 1
	sw	t0, 16(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 160	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 160	! block 1
	mv	t1, t0	! block 1
	li	t0, 5	! block 1
	subi	sp, sp, 160	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 160	! block 1
	sw	t0, -156(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 160	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 160	! block 1
	lw	t1, -156(sp)	! block 1
	sw	t0, 4(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 160	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 160	! block 1
	lw	t1, -156(sp)	! block 1
	sw	t0, 8(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 160	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 160	! block 1
	lw	t1, -156(sp)	! block 1
	sw	t0, 12(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 160	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 160	! block 1
	lw	t1, -156(sp)	! block 1
	sw	t0, 16(t1)	! block 1
	li	t0, 1	! block 1
	mv	t1, zero	! block 1
	subi	sp, sp, 160	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 160	! block 1
	sw	t0, -160(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12832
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
	sw	t0, -164(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 168	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 168	! block 1
	lw	t1, -164(sp)	! block 1
	sw	t0, 4(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 168	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 168	! block 1
	lw	t1, -164(sp)	! block 1
	sw	t0, 8(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 168	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 168	! block 1
	lw	t1, -164(sp)	! block 1
	sw	t0, 12(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 168	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 168	! block 1
	lw	t1, -164(sp)	! block 1
	sw	t0, 16(t1)	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 32	! block 1
	lw	t0, -164(sp)	! block 1
	sw	t0, 28(t1)	! block 1
	lw	t0, -160(sp)	! block 1
	sw	t0, 24(t1)	! block 1
	lw	t0, -156(sp)	! block 1
	sw	t0, 20(t1)	! block 1
	lw	t0, -152(sp)	! block 1
	sw	t0, 16(t1)	! block 1
	lw	t0, -148(sp)	! block 1
	sw	t0, 12(t1)	! block 1
	lw	t0, -144(sp)	! block 1
	sw	t0, 8(t1)	! block 1
	sw	s0, 4(t1)	! block 1
	lw	t0, -140(sp)	! block 1
	sw	t0, 0(t1)	! block 1
	lw	t0, -136(sp)	! block 1
	subi	sp, sp, 168	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 168	! block 1
	lw	t1, -80(sp)	! block 1
	lw	t1, 0(t1)	! block 1
	subi	t1, t1, 2	! block 1
	subi	sp, sp, 168	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, init_line_elements.2959	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 168	! block 1
	sw	t0, -168(sp)	! block 1
	lw	t0, -80(sp)	! block 1
	lw	t0, 0(t0)	! block 1
	sw	t0, -172(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 176	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 176	! block 1
	sw	t0, -176(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12832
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
	mv	s0, t0	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 184	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 184	! block 1
	sw	t0, 4(s0)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 184	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 184	! block 1
	sw	t0, 8(s0)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 184	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 184	! block 1
	sw	t0, 12(s0)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 184	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 184	! block 1
	sw	t0, 16(s0)	! block 1
	li	t0, 5	! block 1
	mv	t1, zero	! block 1
	subi	sp, sp, 184	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 184	! block 1
	sw	t0, -180(sp)	! block 1
	li	t0, 5	! block 1
	mv	t1, zero	! block 1
	subi	sp, sp, 184	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 184	! block 1
	sw	t0, -184(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 192	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 192	! block 1
	mv	t1, t0	! block 1
	li	t0, 5	! block 1
	subi	sp, sp, 192	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 192	! block 1
	sw	t0, -188(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 192	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 192	! block 1
	lw	t1, -188(sp)	! block 1
	sw	t0, 4(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 192	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 192	! block 1
	lw	t1, -188(sp)	! block 1
	sw	t0, 8(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 192	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 192	! block 1
	lw	t1, -188(sp)	! block 1
	sw	t0, 12(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 192	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 192	! block 1
	lw	t1, -188(sp)	! block 1
	sw	t0, 16(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 192	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 192	! block 1
	mv	t1, t0	! block 1
	li	t0, 5	! block 1
	subi	sp, sp, 192	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 192	! block 1
	sw	t0, -192(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 200	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 200	! block 1
	lw	t1, -192(sp)	! block 1
	sw	t0, 4(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 200	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 200	! block 1
	lw	t1, -192(sp)	! block 1
	sw	t0, 8(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 200	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 200	! block 1
	lw	t1, -192(sp)	! block 1
	sw	t0, 12(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 200	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 200	! block 1
	lw	t1, -192(sp)	! block 1
	sw	t0, 16(t1)	! block 1
	li	t0, 1	! block 1
	mv	t1, zero	! block 1
	subi	sp, sp, 200	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 200	! block 1
	sw	t0, -196(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12832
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
	sw	t0, -200(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 208	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 208	! block 1
	lw	t1, -200(sp)	! block 1
	sw	t0, 4(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 208	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 208	! block 1
	lw	t1, -200(sp)	! block 1
	sw	t0, 8(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 208	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 208	! block 1
	lw	t1, -200(sp)	! block 1
	sw	t0, 12(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 208	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 208	! block 1
	lw	t1, -200(sp)	! block 1
	sw	t0, 16(t1)	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 32	! block 1
	lw	t0, -200(sp)	! block 1
	sw	t0, 28(t1)	! block 1
	lw	t0, -196(sp)	! block 1
	sw	t0, 24(t1)	! block 1
	lw	t0, -192(sp)	! block 1
	sw	t0, 20(t1)	! block 1
	lw	t0, -188(sp)	! block 1
	sw	t0, 16(t1)	! block 1
	lw	t0, -184(sp)	! block 1
	sw	t0, 12(t1)	! block 1
	lw	t0, -180(sp)	! block 1
	sw	t0, 8(t1)	! block 1
	sw	s0, 4(t1)	! block 1
	lw	t0, -176(sp)	! block 1
	sw	t0, 0(t1)	! block 1
	lw	t0, -172(sp)	! block 1
	subi	sp, sp, 208	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 208	! block 1
	lw	t1, -80(sp)	! block 1
	lw	t1, 0(t1)	! block 1
	subi	t1, t1, 2	! block 1
	subi	sp, sp, 208	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, init_line_elements.2959	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 208	! block 1
	sw	t0, -204(sp)	! block 1
	lw	t6, -48(sp)	! block 1
	subi	sp, sp, 208	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 208	! block 1
	lw	t6, -52(sp)	! block 1
	subi	sp, sp, 208	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 208	! block 1
	li	s0, 0	! block 1
loop.14476:
	li	t0, 60	! block 2
	blt	s0, t0, bge_else.18556
	jal	zero, bge_cont.18557
bge_else.18556:
	mv	t6, s1	! block 4
	mv	t0, s0	! block 4
	subi	sp, sp, 208	! block 4
	sw	ra, 0(sp)	! block 4
	lw	tmp, 0(t6)	! block 4
	jalr	ra, tmp, 0	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 208	! block 4
	bne	t0, zero, beq_else.18558
	lw	t0, -68(sp)	! block 5
	sw	s0, 0(t0)	! block 5
	jal	zero, beq_cont.18559
beq_else.18558:
	addi	t0, s0, 1	! block 6
	mv	s0, t0	! block 6
	beq zero, zero, 	loop.14476
beq_cont.18559:
bge_cont.18557:
	li	s0, 0	! block 9
loop.14479:
	read_int	s1	! block 10
	li	t1, -1	! block 10
	bne	s1, t1, beq_else.18560
	li	t0, 1	! block 11
	subi	sp, sp, 208	! block 11
	sw	ra, 0(sp)	! block 11
	jal	ra, min_caml_create_array	! block 11
	lw	ra, 0(sp)	! block 11
	addi	sp, sp, 208	! block 11
	jal	zero, beq_cont.18561
beq_else.18560:
	li	t0, 1	! block 12
	subi	sp, sp, 208	! block 12
	sw	ra, 0(sp)	! block 12
	jal	ra, read_net_item.2670	! block 12
	lw	ra, 0(sp)	! block 12
	addi	sp, sp, 208	! block 12
	sw	s1, 0(t0)	! block 12
beq_cont.18561:
	lw	t1, 0(t0)	! block 13
	li	t2, -1	! block 13
	bne	t1, t2, beq_else.18562
	jal	zero, beq_cont.18563
beq_else.18562:
	slli	t1, s0, 2	! block 15
	add	t1, s2, t1	! block 15
	sw	t0, 0(t1)	! block 15
	addi	t0, s0, 1	! block 15
	mv	s0, t0	! block 15
	beq zero, zero, 	loop.14479
beq_cont.18563:
	mv	t0, zero	! block 17
	subi	sp, sp, 208	! block 17
	sw	ra, 0(sp)	! block 17
	jal	ra, read_or_network.2672	! block 17
	lw	ra, 0(sp)	! block 17
	addi	sp, sp, 208	! block 17
	lw	t1, -60(sp)	! block 17
	sw	t0, 0(t1)	! block 17
	li	t0, 80	! block 17
	print_char	t0	! block 17
	lw	t0, -16(sp)	! block 17
	addi	t0, t0, 48	! block 17
	print_char	t0	! block 17
	li	t0, 10	! block 17
	print_char	t0	! block 17
	lw	t0, -80(sp)	! block 17
	lw	t0, 0(t0)	! block 17
	subi	sp, sp, 208	! block 17
	sw	ra, 0(sp)	! block 17
	jal	ra, print_int.2506	! block 17
	lw	ra, 0(sp)	! block 17
	addi	sp, sp, 208	! block 17
	li	t0, 32	! block 17
	print_char	t0	! block 17
	lw	t0, -80(sp)	! block 17
	lw	t0, 4(t0)	! block 17
	subi	sp, sp, 208	! block 17
	sw	ra, 0(sp)	! block 17
	jal	ra, print_int.2506	! block 17
	lw	ra, 0(sp)	! block 17
	addi	sp, sp, 208	! block 17
	li	t0, 32	! block 17
	print_char	t0	! block 17
	li	t0, 255	! block 17
	subi	sp, sp, 208	! block 17
	sw	ra, 0(sp)	! block 17
	jal	ra, print_int.2506	! block 17
	lw	ra, 0(sp)	! block 17
	addi	sp, sp, 208	! block 17
	li	t0, 10	! block 17
	print_char	t0	! block 17
	li	t0, 4	! block 17
	lw	t6, -92(sp)	! block 17
	subi	sp, sp, 208	! block 17
	sw	ra, 0(sp)	! block 17
	lw	tmp, 0(t6)	! block 17
	jalr	ra, tmp, 0	! block 17
	lw	ra, 0(sp)	! block 17
	addi	sp, sp, 208	! block 17
	li	s0, 9	! block 17
	li	s2, 0	! block 17
	li	s1, 0	! block 17
loop.14487:
	blt	s0, zero, bge_else.18564
	itof	f0, s0	! block 19
	la	tmp, l.14265
	flw	f1, 0(tmp)	! block 19
	fmul	f0, f0, f1	! block 19
	la	tmp, l.14266
	flw	f1, 0(tmp)	! block 19
	fsub	f0, f0, f1	! block 19
	li	t0, 4	! block 19
	lw	t6, -96(sp)	! block 19
	mv	t1, s2	! block 19
	mv	t2, s1	! block 19
	subi	sp, sp, 208	! block 19
	sw	ra, 0(sp)	! block 19
	lw	tmp, 0(t6)	! block 19
	jalr	ra, tmp, 0	! block 19
	lw	ra, 0(sp)	! block 19
	addi	sp, sp, 208	! block 19
	subi	t2, s0, 1	! block 19
	addi	t1, s2, 2	! block 19
	li	t0, 5	! block 19
	blt	t1, t0, bge_else.18566
	subi	t1, t1, 5	! block 21
	jal	zero, bge_cont.18567
bge_else.18566:
bge_cont.18567:
	addi	t0, s1, 4	! block 23
	mv	s0, t2	! block 23
	mv	s2, t1	! block 23
	mv	s1, t0	! block 23
	beq zero, zero, 	loop.14487
	jal	zero, bge_cont.18565
bge_else.18564:
bge_cont.18565:
	li	t0, 4	! block 25
	sw	t0, -208(sp)	! block 25
loop.14491:
	lw	t0, -208(sp)	! block 26
	blt	t0, zero, bge_else.18568
	lw	t0, -208(sp)	! block 27
	slli	t1, t0, 2	! block 27
	lw	t0, -88(sp)	! block 27
	add	t0, t0, t1	! block 27
	lw	t0, 0(t0)	! block 27
	sw	t0, -212(sp)	! block 27
	li	s1, 119	! block 27
loop.14493:
	blt	s1, zero, bge_else.18570
	slli	t1, s1, 2	! block 30
	lw	t0, -212(sp)	! block 30
	add	t0, t0, t1	! block 30
	lw	t0, 0(t0)	! block 30
	lw	t1, -68(sp)	! block 30
	lw	t1, 0(t1)	! block 30
	li	t2, 1	! block 30
	sw	t2, -216(sp)	! block 30
	subi	t1, t1, 1	! block 30
	mv	s2, t0	! block 30
	mv	s0, t1	! block 30
loop.14496:
	blt	s0, zero, bge_else.18572
	slli	t1, s0, 2	! block 33
	lw	t0, -64(sp)	! block 33
	add	t0, t0, t1	! block 33
	lw	t1, 0(t0)	! block 33
	lw	t0, 4(s2)	! block 33
	sw	t0, -220(sp)	! block 33
	lw	t0, 0(s2)	! block 33
	lw	t2, 4(t1)	! block 33
	lw	t3, -216(sp)	! block 33
	bne	t2, t3, beq_else.18574
	subi	sp, sp, 224	! block 35
	sw	ra, 0(sp)	! block 35
	jal	ra, setup_rect_table.2762	! block 35
	lw	ra, 0(sp)	! block 35
	addi	sp, sp, 224	! block 35
	slli	t2, s0, 2	! block 35
	lw	t1, -220(sp)	! block 35
	add	t1, t1, t2	! block 35
	sw	t0, 0(t1)	! block 35
	jal	zero, beq_cont.18575
beq_else.18574:
	li	t3, 2	! block 36
	bne	t2, t3, beq_else.18576
	subi	sp, sp, 224	! block 37
	sw	ra, 0(sp)	! block 37
	jal	ra, setup_surface_table.2765	! block 37
	lw	ra, 0(sp)	! block 37
	addi	sp, sp, 224	! block 37
	slli	t2, s0, 2	! block 37
	lw	t1, -220(sp)	! block 37
	add	t1, t1, t2	! block 37
	sw	t0, 0(t1)	! block 37
	jal	zero, beq_cont.18577
beq_else.18576:
	subi	sp, sp, 224	! block 38
	sw	ra, 0(sp)	! block 38
	jal	ra, setup_second_table.2768	! block 38
	lw	ra, 0(sp)	! block 38
	addi	sp, sp, 224	! block 38
	slli	t2, s0, 2	! block 38
	lw	t1, -220(sp)	! block 38
	add	t1, t1, t2	! block 38
	sw	t0, 0(t1)	! block 38
beq_cont.18577:
beq_cont.18575:
	subi	t0, s0, 1	! block 40
	mv	t1, s2	! block 40
	mv	s2, t1	! block 40
	mv	s0, t0	! block 40
	beq zero, zero, 	loop.14496
	jal	zero, bge_cont.18573
bge_else.18572:
bge_cont.18573:
	subi	t0, s1, 1	! block 42
	lw	t1, -212(sp)	! block 42
	sw	t1, -212(sp)	! block 42
	mv	s1, t0	! block 42
	beq zero, zero, 	loop.14493
	jal	zero, bge_cont.18571
bge_else.18570:
bge_cont.18571:
	lw	t0, -208(sp)	! block 44
	subi	t0, t0, 1	! block 44
	sw	t0, -208(sp)	! block 44
	beq zero, zero, 	loop.14491
	jal	zero, bge_cont.18569
bge_else.18568:
bge_cont.18569:
	lw	t0, -76(sp)	! block 46
	flw	f0, 0(t0)	! block 46
	lw	t0, -20(sp)	! block 46
	fsw	f0, 0(t0)	! block 46
	lw	t0, -76(sp)	! block 46
	flw	f0, 4(t0)	! block 46
	lw	t0, -20(sp)	! block 46
	fsw	f0, 4(t0)	! block 46
	lw	t0, -76(sp)	! block 46
	flw	f0, 8(t0)	! block 46
	lw	t0, -20(sp)	! block 46
	fsw	f0, 8(t0)	! block 46
	lw	t0, -68(sp)	! block 46
	lw	t0, 0(t0)	! block 46
	li	t1, 1	! block 46
	sw	t1, -224(sp)	! block 46
	subi	t0, t0, 1	! block 46
	lw	s1, -72(sp)	! block 46
	mv	s0, t0	! block 46
loop.14513:
	blt	s0, zero, bge_else.18578
	slli	t1, s0, 2	! block 48
	lw	t0, -64(sp)	! block 48
	add	t0, t0, t1	! block 48
	lw	t1, 0(t0)	! block 48
	lw	s2, 4(s1)	! block 48
	lw	t0, 0(s1)	! block 48
	lw	t2, 4(t1)	! block 48
	lw	t3, -224(sp)	! block 48
	bne	t2, t3, beq_else.18580
	subi	sp, sp, 232	! block 50
	sw	ra, 0(sp)	! block 50
	jal	ra, setup_rect_table.2762	! block 50
	lw	ra, 0(sp)	! block 50
	addi	sp, sp, 232	! block 50
	slli	t1, s0, 2	! block 50
	add	t1, s2, t1	! block 50
	sw	t0, 0(t1)	! block 50
	jal	zero, beq_cont.18581
beq_else.18580:
	li	t3, 2	! block 51
	bne	t2, t3, beq_else.18582
	subi	sp, sp, 232	! block 52
	sw	ra, 0(sp)	! block 52
	jal	ra, setup_surface_table.2765	! block 52
	lw	ra, 0(sp)	! block 52
	addi	sp, sp, 232	! block 52
	slli	t1, s0, 2	! block 52
	add	t1, s2, t1	! block 52
	sw	t0, 0(t1)	! block 52
	jal	zero, beq_cont.18583
beq_else.18582:
	subi	sp, sp, 232	! block 53
	sw	ra, 0(sp)	! block 53
	jal	ra, setup_second_table.2768	! block 53
	lw	ra, 0(sp)	! block 53
	addi	sp, sp, 232	! block 53
	slli	t1, s0, 2	! block 53
	add	t1, s2, t1	! block 53
	sw	t0, 0(t1)	! block 53
beq_cont.18583:
beq_cont.18581:
	subi	t0, s0, 1	! block 55
	mv	t1, s1	! block 55
	mv	s1, t1	! block 55
	mv	s0, t0	! block 55
	beq zero, zero, 	loop.14513
	jal	zero, bge_cont.18579
bge_else.18578:
bge_cont.18579:
	lw	t0, -68(sp)	! block 57
	lw	t0, 0(t0)	! block 57
	subi	t0, t0, 1	! block 57
	blt	t0, zero, bge_else.18584
	slli	t2, t0, 2	! block 58
	lw	t1, -64(sp)	! block 58
	add	t1, t1, t2	! block 58
	lw	t1, 0(t1)	! block 58
	lw	t3, 8(t1)	! block 58
	li	t2, 2	! block 58
	bne	t3, t2, beq_else.18586
	lw	t2, 28(t1)	! block 60
	flw	f0, 0(t2)	! block 60
	la	tmp, l.12792
	flw	f1, 0(tmp)	! block 60
	fless	t2, f0, f1	! block 60
	bne	t2, zero, beq_else.18588
	jal	zero, beq_cont.18589
beq_else.18588:
	lw	t3, 4(t1)	! block 63
	li	t2, 1	! block 63
	bne	t3, t2, beq_else.18590
	lw	t6, -28(sp)	! block 64
	subi	sp, sp, 232	! block 64
	sw	ra, 0(sp)	! block 64
	lw	tmp, 0(t6)	! block 64
	jalr	ra, tmp, 0	! block 64
	lw	ra, 0(sp)	! block 64
	addi	sp, sp, 232	! block 64
	jal	zero, beq_cont.18591
beq_else.18590:
	li	t2, 2	! block 65
	bne	t3, t2, beq_else.18592
	lw	t6, -24(sp)	! block 66
	subi	sp, sp, 232	! block 66
	sw	ra, 0(sp)	! block 66
	lw	tmp, 0(t6)	! block 66
	jalr	ra, tmp, 0	! block 66
	lw	ra, 0(sp)	! block 66
	addi	sp, sp, 232	! block 66
	jal	zero, beq_cont.18593
beq_else.18592:
beq_cont.18593:
beq_cont.18591:
beq_cont.18589:
	jal	zero, beq_cont.18587
beq_else.18586:
beq_cont.18587:
	jal	zero, bge_cont.18585
bge_else.18584:
bge_cont.18585:
	lw	t0, -44(sp)	! block 72
	flw	f0, 0(t0)	! block 72
	lw	t0, -84(sp)	! block 72
	lw	t0, 4(t0)	! block 72
	sub	t0, zero, t0	! block 72
	itof	f1, t0	! block 72
	fmul	f2, f0, f1	! block 72
	lw	t0, -36(sp)	! block 72
	flw	f0, 0(t0)	! block 72
	fmul	f0, f0, f2	! block 72
	lw	t0, -32(sp)	! block 72
	flw	f1, 0(t0)	! block 72
	fadd	f0, f0, f1	! block 72
	lw	t0, -36(sp)	! block 72
	flw	f1, 4(t0)	! block 72
	fmul	f1, f1, f2	! block 72
	lw	t0, -32(sp)	! block 72
	flw	f3, 4(t0)	! block 72
	fadd	f1, f1, f3	! block 72
	lw	t0, -36(sp)	! block 72
	flw	f3, 8(t0)	! block 72
	fmul	f2, f3, f2	! block 72
	lw	t0, -32(sp)	! block 72
	flw	f3, 8(t0)	! block 72
	fadd	f2, f2, f3	! block 72
	lw	t0, -80(sp)	! block 72
	lw	t0, 0(t0)	! block 72
	subi	t1, t0, 1	! block 72
	lw	t6, -56(sp)	! block 72
	lw	t0, -168(sp)	! block 72
	mv	t2, zero	! block 72
	subi	sp, sp, 232	! block 72
	sw	ra, 0(sp)	! block 72
	lw	tmp, 0(t6)	! block 72
	jalr	ra, tmp, 0	! block 72
	lw	ra, 0(sp)	! block 72
	addi	sp, sp, 232	! block 72
	li	s0, 0	! block 72
	lw	t0, -132(sp)	! block 72
	sw	t0, -228(sp)	! block 72
	lw	t0, -168(sp)	! block 72
	sw	t0, -232(sp)	! block 72
	lw	s1, -204(sp)	! block 72
	li	s2, 2	! block 72
	lw	t0, -16(sp)	! block 72
	sw	t0, -236(sp)	! block 72
loop.14532:
	lw	t0, -80(sp)	! block 73
	lw	t0, 4(t0)	! block 73
	blt	s0, t0, bge_else.18594
	lw	s0, -4(sp)	! block 74
	lw	s1, -8(sp)	! block 74
	lw	s2, -12(sp)	! block 74
	ret
bge_else.18594:
	subi	t0, t0, 1	! block 75
	blt	s0, t0, bge_else.18595
	jal	zero, bge_cont.18596
bge_else.18595:
	addi	t1, s0, 1	! block 77
	lw	t0, -44(sp)	! block 77
	flw	f0, 0(t0)	! block 77
	lw	t0, -84(sp)	! block 77
	lw	t0, 4(t0)	! block 77
	sub	t0, t1, t0	! block 77
	itof	f1, t0	! block 77
	fmul	f2, f0, f1	! block 77
	lw	t0, -36(sp)	! block 77
	flw	f0, 0(t0)	! block 77
	fmul	f0, f0, f2	! block 77
	lw	t0, -32(sp)	! block 77
	flw	f1, 0(t0)	! block 77
	fadd	f0, f0, f1	! block 77
	lw	t0, -36(sp)	! block 77
	flw	f1, 4(t0)	! block 77
	fmul	f1, f1, f2	! block 77
	lw	t0, -32(sp)	! block 77
	flw	f3, 4(t0)	! block 77
	fadd	f1, f1, f3	! block 77
	lw	t0, -36(sp)	! block 77
	flw	f3, 8(t0)	! block 77
	fmul	f2, f3, f2	! block 77
	lw	t0, -32(sp)	! block 77
	flw	f3, 8(t0)	! block 77
	fadd	f2, f2, f3	! block 77
	lw	t0, -80(sp)	! block 77
	lw	t0, 0(t0)	! block 77
	subi	t1, t0, 1	! block 77
	lw	t6, -56(sp)	! block 77
	mv	t0, s1	! block 77
	mv	t2, s2	! block 77
	subi	sp, sp, 240	! block 77
	sw	ra, 0(sp)	! block 77
	lw	tmp, 0(t6)	! block 77
	jalr	ra, tmp, 0	! block 77
	lw	ra, 0(sp)	! block 77
	addi	sp, sp, 240	! block 77
bge_cont.18596:
	lw	t6, -40(sp)	! block 78
	mv	t0, zero	! block 78
	mv	t1, s0	! block 78
	lw	t2, -228(sp)	! block 78
	lw	t3, -232(sp)	! block 78
	mv	t4, s1	! block 78
	lw	t5, -236(sp)	! block 78
	subi	sp, sp, 240	! block 78
	sw	ra, 0(sp)	! block 78
	lw	tmp, 0(t6)	! block 78
	jalr	ra, tmp, 0	! block 78
	lw	ra, 0(sp)	! block 78
	addi	sp, sp, 240	! block 78
	addi	t1, s0, 1	! block 78
	addi	t0, s2, 2	! block 78
	li	t2, 5	! block 78
	blt	t0, t2, bge_else.18597
	subi	t0, t0, 5	! block 79
	jal	zero, bge_cont.18598
bge_else.18597:
bge_cont.18598:
	mv	t4, t1	! block 81
	lw	t3, -232(sp)	! block 81
	mv	t2, s1	! block 81
	lw	t1, -228(sp)	! block 81
	lw	t5, -236(sp)	! block 81
	mv	s0, t4	! block 81
	sw	t3, -228(sp)	! block 81
	sw	t2, -232(sp)	! block 81
	mv	s1, t1	! block 81
	mv	s2, t0	! block 81
	sw	t5, -236(sp)	! block 81
	beq zero, zero, 	loop.14532
_min_caml_start: # main entry point
	subi sp, sp, 4
	sw ra, 0(sp)
#	main program starts
	la	tmp, l.14549
	flw	f8, 0(tmp)	! block 1
	li	t0, 1	! block 1
	mv	t1, zero	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	sw	t0, -4(sp)	! block 1
	la	tmp, l.12832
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
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	sw	t0, -8(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	sw	t0, -12(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	sw	t0, -16(sp)	! block 1
	li	t0, 1	! block 1
	la	tmp, l.13575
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
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	mv	s0, t0	! block 1
	li	t0, 1	! block 1
	mv	t1, zero	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	sw	t0, -32(sp)	! block 1
	li	t0, 1	! block 1
	la	tmp, l.13481
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	sw	t0, -36(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12832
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
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	sw	t0, -48(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 56	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 56	! block 1
	sw	t0, -52(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 56	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 56	! block 1
	sw	t0, -56(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12832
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
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 72	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 72	! block 1
	sw	t0, -72(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 80	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 80	! block 1
	sw	t0, -76(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 80	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 80	! block 1
	sw	t0, -80(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 88	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 88	! block 1
	sw	t0, -84(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 88	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 88	! block 1
	sw	t0, -88(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 96	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 96	! block 1
	sw	t0, -92(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 96	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 96	! block 1
	sw	t0, -96(sp)	! block 1
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 1
	mv	t0, zero	! block 1
	subi	sp, sp, 104	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 104	! block 1
	mv	s1, t0	! block 1
	mv	t0, zero	! block 1
	mv	t1, s1	! block 1
	subi	sp, sp, 104	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 104	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 8	! block 1
	sw	t0, 4(t1)	! block 1
	sw	s1, 0(t1)	! block 1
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
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 1
	mv	t0, zero	! block 1
	subi	sp, sp, 104	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 104	! block 1
	mv	s1, t0	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 104	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 104	! block 1
	sw	t0, -104(sp)	! block 1
	li	t0, 60	! block 1
	mv	t1, s1	! block 1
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
	la	tmp, l.12832
	flw	f0, 0(tmp)	! block 1
	mv	t0, zero	! block 1
	subi	sp, sp, 120	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 120	! block 1
	mv	s1, t0	! block 1
	mv	t0, zero	! block 1
	mv	t1, s1	! block 1
	subi	sp, sp, 120	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 120	! block 1
	mv	t2, hp	! block 1
	addi	hp, hp, 8	! block 1
	sw	t0, 4(t2)	! block 1
	sw	s1, 0(t2)	! block 1
	li	t0, 180	! block 1
	la	tmp, l.12832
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
	sw	s2, 4(t0)	! block 1
	sw	hp, -136(sp)	! block 1
	addi	hp, hp, 8	! block 1
	la	t1, solver_rect_surface.2678
	lw	t0, -136(sp)	! block 1
	sw	t1, 0(t0)	! block 1
	lw	t0, -136(sp)	! block 1
	sw	s0, 4(t0)	! block 1
	mv	t3, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t0, solver_surface.2693
	sw	t0, 0(t3)	! block 1
	sw	s0, 4(t3)	! block 1
	mv	t6, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t0, solver_second.2712
	sw	t0, 0(t6)	! block 1
	sw	s0, 4(t6)	! block 1
	mv	t4, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t0, solver_rect_fast.2722
	sw	t0, 0(t4)	! block 1
	sw	s0, 4(t4)	! block 1
	mv	t2, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t0, solver_second_fast.2735
	sw	t0, 0(t2)	! block 1
	sw	s0, 4(t2)	! block 1
	mv	s1, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t0, solver_second_fast2.2752
	sw	t0, 0(s1)	! block 1
	sw	s0, 4(s1)	! block 1
	sw	hp, -140(sp)	! block 1
	addi	hp, hp, 8	! block 1
	la	t1, setup_startp_constants.2776
	lw	t0, -140(sp)	! block 1
	sw	t1, 0(t0)	! block 1
	lw	t0, -140(sp)	! block 1
	sw	s2, 4(t0)	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 40	! block 1
	la	t0, shadow_check_and_group.2807
	sw	t0, 0(t1)	! block 1
	lw	t0, -104(sp)	! block 1
	sw	t0, 32(t1)	! block 1
	sw	t2, 28(t1)	! block 1
	sw	t4, 24(t1)	! block 1
	sw	s0, 20(t1)	! block 1
	sw	s2, 16(t1)	! block 1
	lw	t0, -16(sp)	! block 1
	sw	t0, 12(t1)	! block 1
	lw	t0, -40(sp)	! block 1
	sw	t0, 8(t1)	! block 1
	lw	t0, -108(sp)	! block 1
	sw	t0, 4(t1)	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 40	! block 1
	la	t5, shadow_check_one_or_matrix.2813
	sw	t5, 0(t0)	! block 1
	lw	t5, -104(sp)	! block 1
	sw	t5, 36(t0)	! block 1
	sw	t2, 32(t0)	! block 1
	sw	t4, 28(t0)	! block 1
	sw	s0, 24(t0)	! block 1
	sw	t1, 20(t0)	! block 1
	sw	s2, 16(t0)	! block 1
	lw	t1, -40(sp)	! block 1
	sw	t1, 12(t0)	! block 1
	lw	t1, -108(sp)	! block 1
	sw	t1, 8(t0)	! block 1
	lw	t1, -24(sp)	! block 1
	sw	t1, 4(t0)	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 48	! block 1
	la	t2, solve_each_element.2816
	sw	t2, 0(t1)	! block 1
	lw	t2, -36(sp)	! block 1
	sw	t2, 40(t1)	! block 1
	lw	t2, -76(sp)	! block 1
	sw	t2, 36(t1)	! block 1
	sw	t3, 32(t1)	! block 1
	sw	t6, 28(t1)	! block 1
	lw	t2, -136(sp)	! block 1
	sw	t2, 24(t1)	! block 1
	sw	s0, 20(t1)	! block 1
	sw	s2, 16(t1)	! block 1
	lw	t2, -32(sp)	! block 1
	sw	t2, 12(t1)	! block 1
	lw	t2, -40(sp)	! block 1
	sw	t2, 8(t1)	! block 1
	lw	t2, -44(sp)	! block 1
	sw	t2, 4(t1)	! block 1
	mv	t2, hp	! block 1
	addi	hp, hp, 40	! block 1
	la	t5, trace_or_matrix.2824
	sw	t5, 0(t2)	! block 1
	lw	t5, -36(sp)	! block 1
	sw	t5, 36(t2)	! block 1
	lw	t5, -76(sp)	! block 1
	sw	t5, 32(t2)	! block 1
	sw	t3, 28(t2)	! block 1
	sw	t6, 24(t2)	! block 1
	lw	t3, -136(sp)	! block 1
	sw	t3, 20(t2)	! block 1
	sw	s0, 16(t2)	! block 1
	sw	t1, 12(t2)	! block 1
	sw	s2, 8(t2)	! block 1
	lw	t1, -24(sp)	! block 1
	sw	t1, 4(t2)	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 40	! block 1
	la	t3, solve_each_element_fast.2830
	sw	t3, 0(t1)	! block 1
	lw	t3, -36(sp)	! block 1
	sw	t3, 36(t1)	! block 1
	lw	t3, -80(sp)	! block 1
	sw	t3, 32(t1)	! block 1
	sw	s1, 28(t1)	! block 1
	sw	t4, 24(t1)	! block 1
	sw	s0, 20(t1)	! block 1
	sw	s2, 16(t1)	! block 1
	lw	t3, -32(sp)	! block 1
	sw	t3, 12(t1)	! block 1
	lw	t3, -40(sp)	! block 1
	sw	t3, 8(t1)	! block 1
	lw	t3, -44(sp)	! block 1
	sw	t3, 4(t1)	! block 1
	mv	t3, hp	! block 1
	addi	hp, hp, 32	! block 1
	la	t5, trace_or_matrix_fast.2838
	sw	t5, 0(t3)	! block 1
	lw	t5, -36(sp)	! block 1
	sw	t5, 28(t3)	! block 1
	sw	s1, 24(t3)	! block 1
	sw	t4, 20(t3)	! block 1
	sw	s0, 16(t3)	! block 1
	sw	t1, 12(t3)	! block 1
	sw	s2, 8(t3)	! block 1
	lw	t5, -24(sp)	! block 1
	sw	t5, 4(t3)	! block 1
	mv	t6, hp	! block 1
	addi	hp, hp, 40	! block 1
	la	t5, judge_intersection_fast.2842
	sw	t5, 0(t6)	! block 1
	lw	t5, -36(sp)	! block 1
	sw	t5, 32(t6)	! block 1
	sw	s1, 28(t6)	! block 1
	sw	t4, 24(t6)	! block 1
	sw	s0, 20(t6)	! block 1
	sw	t1, 16(t6)	! block 1
	lw	t1, -28(sp)	! block 1
	sw	t1, 12(t6)	! block 1
	sw	s2, 8(t6)	! block 1
	lw	t1, -24(sp)	! block 1
	sw	t1, 4(t6)	! block 1
	mv	s1, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t1, get_nvector_second.2848
	sw	t1, 0(s1)	! block 1
	lw	t1, -48(sp)	! block 1
	sw	t1, 8(s1)	! block 1
	lw	t1, -40(sp)	! block 1
	sw	t1, 4(s1)	! block 1
	sw	hp, -144(sp)	! block 1
	addi	hp, hp, 16	! block 1
	la	t4, get_nvector.2850
	lw	t1, -144(sp)	! block 1
	sw	t4, 0(t1)	! block 1
	lw	t1, -48(sp)	! block 1
	lw	t4, -144(sp)	! block 1
	sw	t1, 12(t4)	! block 1
	lw	t1, -32(sp)	! block 1
	lw	t4, -144(sp)	! block 1
	sw	t1, 8(t4)	! block 1
	lw	t1, -144(sp)	! block 1
	sw	s1, 4(t1)	! block 1
	mv	s0, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t1, utexture.2853
	sw	t1, 0(s0)	! block 1
	lw	t1, -52(sp)	! block 1
	sw	t1, 12(s0)	! block 1
	fsw	f8, 8(s0)	! block 1
	mv	t5, hp	! block 1
	addi	hp, hp, 48	! block 1
	la	t1, trace_reflections.2860
	sw	t1, 0(t5)	! block 1
	sw	t3, 40(t5)	! block 1
	lw	t1, -36(sp)	! block 1
	sw	t1, 36(t5)	! block 1
	lw	t1, -52(sp)	! block 1
	sw	t1, 32(t5)	! block 1
	sw	t0, 28(t5)	! block 1
	lw	t1, -60(sp)	! block 1
	sw	t1, 24(t5)	! block 1
	lw	t1, -116(sp)	! block 1
	sw	t1, 20(t5)	! block 1
	lw	t1, -28(sp)	! block 1
	sw	t1, 16(t5)	! block 1
	lw	t1, -48(sp)	! block 1
	sw	t1, 12(t5)	! block 1
	lw	t1, -32(sp)	! block 1
	sw	t1, 8(t5)	! block 1
	lw	t1, -44(sp)	! block 1
	sw	t1, 4(t5)	! block 1
	mv	t4, hp	! block 1
	addi	hp, hp, 88	! block 1
	la	t1, trace_ray.2865
	sw	t1, -148(sp)	! block 1
	lw	t1, -148(sp)	! block 1
	sw	t1, 0(t4)	! block 1
	sw	s0, 84(t4)	! block 1
	sw	t5, 80(t4)	! block 1
	sw	t2, 76(t4)	! block 1
	lw	t1, -36(sp)	! block 1
	sw	t1, 72(t4)	! block 1
	lw	t1, -52(sp)	! block 1
	sw	t1, 68(t4)	! block 1
	lw	t1, -80(sp)	! block 1
	sw	t1, 64(t4)	! block 1
	lw	t1, -76(sp)	! block 1
	sw	t1, 60(t4)	! block 1
	sw	t0, 56(t4)	! block 1
	lw	t1, -140(sp)	! block 1
	sw	t1, 52(t4)	! block 1
	lw	t1, -60(sp)	! block 1
	sw	t1, 48(t4)	! block 1
	lw	t1, -28(sp)	! block 1
	sw	t1, 44(t4)	! block 1
	sw	s2, 40(t4)	! block 1
	lw	t1, -48(sp)	! block 1
	sw	t1, 36(t4)	! block 1
	lw	t1, -120(sp)	! block 1
	sw	t1, 32(t4)	! block 1
	lw	t1, -4(sp)	! block 1
	sw	t1, 28(t4)	! block 1
	lw	t1, -16(sp)	! block 1
	sw	t1, 24(t4)	! block 1
	lw	t1, -32(sp)	! block 1
	sw	t1, 20(t4)	! block 1
	lw	t1, -40(sp)	! block 1
	sw	t1, 16(t4)	! block 1
	lw	t1, -44(sp)	! block 1
	sw	t1, 12(t4)	! block 1
	sw	s1, 8(t4)	! block 1
	lw	t1, -20(sp)	! block 1
	sw	t1, 4(t4)	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 64	! block 1
	la	t2, trace_diffuse_ray.2871
	sw	t2, 0(t1)	! block 1
	sw	s0, 56(t1)	! block 1
	sw	t3, 52(t1)	! block 1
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
	la	t3, iter_trace_diffuse_rays.2874
	sw	t3, 0(t2)	! block 1
	sw	s0, 48(t2)	! block 1
	lw	t3, -52(sp)	! block 1
	sw	t3, 44(t2)	! block 1
	sw	t0, 40(t2)	! block 1
	lw	t0, -28(sp)	! block 1
	sw	t0, 36(t2)	! block 1
	sw	s2, 32(t2)	! block 1
	lw	t0, -48(sp)	! block 1
	sw	t0, 28(t2)	! block 1
	lw	t0, -16(sp)	! block 1
	sw	t0, 24(t2)	! block 1
	sw	t6, 20(t2)	! block 1
	lw	t0, -40(sp)	! block 1
	sw	t0, 16(t2)	! block 1
	lw	t0, -44(sp)	! block 1
	sw	t0, 12(t2)	! block 1
	lw	t0, -144(sp)	! block 1
	sw	t0, 8(t2)	! block 1
	lw	t0, -56(sp)	! block 1
	sw	t0, 4(t2)	! block 1
	mv	t3, hp	! block 1
	addi	hp, hp, 24	! block 1
	la	t0, trace_diffuse_rays.2879
	sw	t0, 0(t3)	! block 1
	sw	t1, 16(t3)	! block 1
	lw	t0, -80(sp)	! block 1
	sw	t0, 12(t3)	! block 1
	lw	t0, -140(sp)	! block 1
	sw	t0, 8(t3)	! block 1
	lw	t0, -4(sp)	! block 1
	sw	t0, 4(t3)	! block 1
	mv	t5, hp	! block 1
	addi	hp, hp, 24	! block 1
	la	t0, trace_diffuse_ray_80percent.2883
	sw	t0, 0(t5)	! block 1
	lw	t0, -80(sp)	! block 1
	sw	t0, 20(t5)	! block 1
	lw	t0, -140(sp)	! block 1
	sw	t0, 16(t5)	! block 1
	lw	t0, -4(sp)	! block 1
	sw	t0, 12(t5)	! block 1
	sw	t2, 8(t5)	! block 1
	lw	t0, -100(sp)	! block 1
	sw	t0, 4(t5)	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 24	! block 1
	la	t1, calc_diffuse_using_1point.2887
	sw	t1, 0(t0)	! block 1
	sw	t3, 16(t0)	! block 1
	lw	t1, -60(sp)	! block 1
	sw	t1, 12(t0)	! block 1
	lw	t1, -100(sp)	! block 1
	sw	t1, 8(t0)	! block 1
	lw	t1, -56(sp)	! block 1
	sw	t1, 4(t0)	! block 1
	mv	t2, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t1, calc_diffuse_using_5points.2890
	sw	t1, 0(t2)	! block 1
	lw	t1, -60(sp)	! block 1
	sw	t1, 8(t2)	! block 1
	lw	t1, -56(sp)	! block 1
	sw	t1, 4(t2)	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 48	! block 1
	la	t6, pretrace_pixels.2930
	sw	t6, 0(t1)	! block 1
	lw	t6, -12(sp)	! block 1
	sw	t6, 44(t1)	! block 1
	sw	t4, 40(t1)	! block 1
	sw	t3, 36(t1)	! block 1
	lw	t3, -76(sp)	! block 1
	sw	t3, 32(t1)	! block 1
	lw	t3, -84(sp)	! block 1
	sw	t3, 28(t1)	! block 1
	lw	t3, -72(sp)	! block 1
	sw	t3, 24(t1)	! block 1
	lw	t3, -60(sp)	! block 1
	sw	t3, 20(t1)	! block 1
	lw	t3, -96(sp)	! block 1
	sw	t3, 16(t1)	! block 1
	lw	t3, -68(sp)	! block 1
	sw	t3, 12(t1)	! block 1
	lw	t3, -100(sp)	! block 1
	sw	t3, 8(t1)	! block 1
	lw	t3, -56(sp)	! block 1
	sw	t3, 4(t1)	! block 1
	mv	t3, hp	! block 1
	addi	hp, hp, 32	! block 1
	la	t4, scan_pixel.2941
	sw	t4, 0(t3)	! block 1
	sw	t5, 24(t3)	! block 1
	lw	t4, -60(sp)	! block 1
	sw	t4, 20(t3)	! block 1
	lw	t4, -64(sp)	! block 1
	sw	t4, 16(t3)	! block 1
	lw	t4, -56(sp)	! block 1
	sw	t4, 12(t3)	! block 1
	sw	t2, 8(t3)	! block 1
	sw	t0, 4(t3)	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t2, calc_dirvec.2969
	sw	t2, 0(t0)	! block 1
	fsw	f8, 8(t0)	! block 1
	lw	t2, -100(sp)	! block 1
	sw	t2, 4(t0)	! block 1
	mv	t5, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t2, calc_dirvecs.2977
	sw	t2, 0(t5)	! block 1
	sw	t0, 4(t5)	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t2, create_dirvecs.2991
	sw	t2, 0(t0)	! block 1
	lw	t2, -4(sp)	! block 1
	sw	t2, 8(t0)	! block 1
	lw	t2, -100(sp)	! block 1
	sw	t2, 4(t0)	! block 1
	mv	t2, hp	! block 1
	addi	hp, hp, 24	! block 1
	la	t4, setup_rect_reflection.3007
	sw	t4, 0(t2)	! block 1
	lw	t4, -116(sp)	! block 1
	sw	t4, 20(t2)	! block 1
	sw	s2, 16(t2)	! block 1
	lw	t4, -120(sp)	! block 1
	sw	t4, 12(t2)	! block 1
	lw	t4, -4(sp)	! block 1
	sw	t4, 8(t2)	! block 1
	lw	t4, -16(sp)	! block 1
	sw	t4, 4(t2)	! block 1
	mv	t4, hp	! block 1
	addi	hp, hp, 24	! block 1
	la	t6, setup_surface_reflection.3010
	sw	t6, 0(t4)	! block 1
	lw	t6, -116(sp)	! block 1
	sw	t6, 20(t4)	! block 1
	sw	s2, 16(t4)	! block 1
	lw	t6, -120(sp)	! block 1
	sw	t6, 12(t4)	! block 1
	lw	t6, -4(sp)	! block 1
	sw	t6, 8(t4)	! block 1
	lw	t6, -16(sp)	! block 1
	sw	t6, 4(t4)	! block 1
	mv	t6, hp	! block 1
	addi	hp, hp, 96	! block 1
	la	s0, rt.3015
	sw	s0, 0(t6)	! block 1
	lw	s0, -104(sp)	! block 1
	sw	s0, 88(t6)	! block 1
	sw	t4, 84(t6)	! block 1
	sw	t2, 80(t6)	! block 1
	lw	t2, -92(sp)	! block 1
	sw	t2, 76(t6)	! block 1
	lw	t2, -88(sp)	! block 1
	sw	t2, 72(t6)	! block 1
	sw	t3, 68(t6)	! block 1
	lw	t2, -72(sp)	! block 1
	sw	t2, 64(t6)	! block 1
	lw	t2, -124(sp)	! block 1
	sw	t2, 60(t6)	! block 1
	lw	t2, -132(sp)	! block 1
	sw	t2, 56(t6)	! block 1
	lw	t2, -128(sp)	! block 1
	sw	t2, 52(t6)	! block 1
	sw	t1, 48(t6)	! block 1
	lw	t1, -28(sp)	! block 1
	sw	t1, 44(t6)	! block 1
	sw	s2, 40(t6)	! block 1
	lw	t1, -4(sp)	! block 1
	sw	t1, 36(t6)	! block 1
	lw	t1, -112(sp)	! block 1
	sw	t1, 32(t6)	! block 1
	lw	t1, -16(sp)	! block 1
	sw	t1, 28(t6)	! block 1
	lw	t1, -64(sp)	! block 1
	sw	t1, 24(t6)	! block 1
	lw	t1, -68(sp)	! block 1
	sw	t1, 20(t6)	! block 1
	lw	t1, -100(sp)	! block 1
	sw	t1, 16(t6)	! block 1
	sw	t0, 12(t6)	! block 1
	sw	t5, 8(t6)	! block 1
	lw	t0, -24(sp)	! block 1
	sw	t0, 4(t6)	! block 1
	li	t0, 256	! block 1
	li	t2, 3	! block 1
	mv	t1, t0	! block 1
	subi	sp, sp, 152	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 152	! block 1
#	main program ends
	lw ra, 0(sp)
	addi sp, sp, 4
	ret
