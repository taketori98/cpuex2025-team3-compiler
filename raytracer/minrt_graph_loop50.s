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
l.15447:	 # 3.141593
	.word	1078530011
	.align 2
l.14955:	 # 128.000000
	.word	1124073472
	.align 2
l.14765:	 # 0.900000
	.word	1063675494
	.align 2
l.14764:	 # 0.200000
	.word	1045220557
	.align 2
l.14195:	 # 150.000000
	.word	1125515264
	.align 2
l.14166:	 # -150.000000
	.word	-1021968384
	.align 2
l.14092:	 # 0.100000
	.word	1036831949
	.align 2
l.14033:	 # -2.000000
	.word	-1073741824
	.align 2
l.14019:	 # 0.003906
	.word	998244352
	.align 2
l.13920:	 # 20.000000
	.word	1101004800
	.align 2
l.13919:	 # 0.050000
	.word	1028443341
	.align 2
l.13902:	 # 0.250000
	.word	1048576000
	.align 2
l.13885:	 # 10.000000
	.word	1092616192
	.align 2
l.13878:	 # 0.300000
	.word	1050253722
	.align 2
l.13877:	 # 255.000000
	.word	1132396544
	.align 2
l.13876:	 # 0.500000
	.word	1056964608
	.align 2
l.13875:	 # 0.150000
	.word	1041865114
	.align 2
l.13865:	 # 3.141593
	.word	1078530011
	.align 2
l.13864:	 # 30.000000
	.word	1106247680
	.align 2
l.13859:	 # 15.000000
	.word	1097859072
	.align 2
l.13858:	 # 0.000100
	.word	953267991
	.align 2
l.13809:	 # 100000000.000000
	.word	1287568416
	.align 2
l.13758:	 # 1000000000.000000
	.word	1315859240
	.align 2
l.13493:	 # -0.100000
	.word	-1110651699
	.align 2
l.13441:	 # 0.010000
	.word	1008981770
	.align 2
l.13440:	 # -0.200000
	.word	-1102263091
	.align 2
l.12941:	 # -200.000000
	.word	-1018691584
	.align 2
l.12939:	 # 200.000000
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
sin_reduce_to_pi_quarter.2516:
	la	tmp, l.12781	
	flw	f0, 0(tmp)	! block 1
	fless	t0, f8, f0	! block 1
	bne	t0, zero, beq_else.18513	
	la	tmp, l.12791	
	flw	f0, 0(tmp)	! block 2
	fsub	f0, f0, f8	! block 2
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
	fsub	f1, f1, f0	! block 2
	la	tmp, l.12799	
	flw	f0, 0(tmp)	! block 2
	finv	f0, f0	! block 2
	fmul	f0, f2, f0	! block 2
	fadd	f8, f1, f0	! block 2
	ret
beq_else.18513:
	fmul	f0, f8, f8	! block 3
	fmul	f1, f8, f0	! block 3
	fmul	f4, f0, f1	! block 3
	fmul	f3, f0, f4	! block 3
	fmul	f2, f0, f3	! block 3
	la	tmp, l.12783	
	flw	f0, 0(tmp)	! block 3
	finv	f0, f0	! block 3
	fmul	f0, f1, f0	! block 3
	fsub	f1, f8, f0	! block 3
	la	tmp, l.12785	
	flw	f0, 0(tmp)	! block 3
	finv	f0, f0	! block 3
	fmul	f0, f4, f0	! block 3
	fadd	f1, f1, f0	! block 3
	la	tmp, l.12787	
	flw	f0, 0(tmp)	! block 3
	finv	f0, f0	! block 3
	fmul	f0, f3, f0	! block 3
	fsub	f1, f1, f0	! block 3
	la	tmp, l.12789	
	flw	f0, 0(tmp)	! block 3
	finv	f0, f0	! block 3
	fmul	f0, f2, f0	! block 3
	fadd	f8, f1, f0	! block 3
	ret
cos_reduce_to_pi_quarter.2524:
	la	tmp, l.12781	
	flw	f0, 0(tmp)	! block 1
	fless	t0, f8, f0	! block 1
	bne	t0, zero, beq_else.18514	
	la	tmp, l.12791	
	flw	f0, 0(tmp)	! block 2
	fsub	f5, f0, f8	! block 2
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
	fsub	f1, f1, f0	! block 2
	la	tmp, l.12789	
	flw	f0, 0(tmp)	! block 2
	finv	f0, f0	! block 2
	fmul	f0, f2, f0	! block 2
	fadd	f8, f1, f0	! block 2
	ret
beq_else.18514:
	fmul	f5, f8, f8	! block 3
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
	fsub	f1, f1, f0	! block 3
	la	tmp, l.12799	
	flw	f0, 0(tmp)	! block 3
	finv	f0, f0	! block 3
	fmul	f0, f2, f0	! block 3
	fadd	f8, f1, f0	! block 3
	ret
atan_reduce.2532:
	la	tmp, l.12810	
	flw	f0, 0(tmp)	! block 1
	fless	t0, f8, f0	! block 1
	bne	t0, zero, beq_else.18515	
	la	tmp, l.12791	
	flw	f2, 0(tmp)	! block 2
	la	tmp, l.12792	
	flw	f1, 0(tmp)	! block 2
	finv	f0, f8	! block 2
	fmul	f6, f1, f0	! block 2
	fmul	f0, f6, f6	! block 2
	fmul	f1, f6, f0	! block 2
	fmul	f5, f0, f1	! block 2
	fmul	f4, f0, f5	! block 2
	fmul	f3, f0, f4	! block 2
	la	tmp, l.12814	
	flw	f0, 0(tmp)	! block 2
	finv	f0, f0	! block 2
	fmul	f0, f1, f0	! block 2
	fsub	f1, f6, f0	! block 2
	la	tmp, l.12816	
	flw	f0, 0(tmp)	! block 2
	finv	f0, f0	! block 2
	fmul	f0, f5, f0	! block 2
	fadd	f1, f1, f0	! block 2
	la	tmp, l.12818	
	flw	f0, 0(tmp)	! block 2
	finv	f0, f0	! block 2
	fmul	f0, f4, f0	! block 2
	fsub	f1, f1, f0	! block 2
	la	tmp, l.12820	
	flw	f0, 0(tmp)	! block 2
	finv	f0, f0	! block 2
	fmul	f0, f3, f0	! block 2
	fadd	f0, f1, f0	! block 2
	fsub	f8, f2, f0	! block 2
	ret
beq_else.18515:
	la	tmp, l.12812	
	flw	f0, 0(tmp)	! block 3
	fless	t0, f8, f0	! block 3
	bne	t0, zero, beq_else.18516	
	la	tmp, l.12781	
	flw	f2, 0(tmp)	! block 4
	la	tmp, l.12792	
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
	la	tmp, l.12814	
	flw	f0, 0(tmp)	! block 4
	finv	f0, f0	! block 4
	fmul	f0, f1, f0	! block 4
	fsub	f1, f6, f0	! block 4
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
	fadd	f8, f2, f0	! block 4
	ret
beq_else.18516:
	fmul	f0, f8, f8	! block 5
	fmul	f1, f8, f0	! block 5
	fmul	f4, f0, f1	! block 5
	fmul	f3, f0, f4	! block 5
	fmul	f2, f0, f3	! block 5
	la	tmp, l.12814	
	flw	f0, 0(tmp)	! block 5
	finv	f0, f0	! block 5
	fmul	f0, f1, f0	! block 5
	fsub	f1, f8, f0	! block 5
	la	tmp, l.12816	
	flw	f0, 0(tmp)	! block 5
	finv	f0, f0	! block 5
	fmul	f0, f4, f0	! block 5
	fadd	f1, f1, f0	! block 5
	la	tmp, l.12818	
	flw	f0, 0(tmp)	! block 5
	finv	f0, f0	! block 5
	fmul	f0, f3, f0	! block 5
	fsub	f1, f1, f0	! block 5
	la	tmp, l.12820	
	flw	f0, 0(tmp)	! block 5
	finv	f0, f0	! block 5
	fmul	f0, f2, f0	! block 5
	fadd	f8, f1, f0	! block 5
	ret
atan.2534:
	la	tmp, l.12832	
	flw	f0, 0(tmp)	! block 1
	fless	t0, f0, f8	! block 1
	bne	t0, zero, beq_else.18517	
	fneg	f6, f8	! block 2
	la	tmp, l.12810	
	flw	f0, 0(tmp)	! block 2
	fless	t0, f6, f0	! block 2
	bne	t0, zero, beq_else.18518	
	la	tmp, l.12791	
	flw	f5, 0(tmp)	! block 4
	la	tmp, l.12792	
	flw	f1, 0(tmp)	! block 4
	finv	f0, f6	! block 4
	fmul	f6, f1, f0	! block 4
	fmul	f0, f6, f6	! block 4
	fmul	f1, f6, f0	! block 4
	fmul	f4, f0, f1	! block 4
	fmul	f3, f0, f4	! block 4
	fmul	f2, f0, f3	! block 4
	la	tmp, l.12814	
	flw	f0, 0(tmp)	! block 4
	finv	f0, f0	! block 4
	fmul	f0, f1, f0	! block 4
	fsub	f1, f6, f0	! block 4
	la	tmp, l.12816	
	flw	f0, 0(tmp)	! block 4
	finv	f0, f0	! block 4
	fmul	f0, f4, f0	! block 4
	fadd	f1, f1, f0	! block 4
	la	tmp, l.12818	
	flw	f0, 0(tmp)	! block 4
	finv	f0, f0	! block 4
	fmul	f0, f3, f0	! block 4
	fsub	f1, f1, f0	! block 4
	la	tmp, l.12820	
	flw	f0, 0(tmp)	! block 4
	finv	f0, f0	! block 4
	fmul	f0, f2, f0	! block 4
	fadd	f0, f1, f0	! block 4
	fsub	f0, f5, f0	! block 4
	jal	zero, beq_cont.18519	
beq_else.18518:
	la	tmp, l.12812	
	flw	f0, 0(tmp)	! block 5
	fless	t0, f6, f0	! block 5
	bne	t0, zero, beq_else.18520	
	la	tmp, l.12781	
	flw	f5, 0(tmp)	! block 6
	la	tmp, l.12792	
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
	la	tmp, l.12814	
	flw	f0, 0(tmp)	! block 6
	finv	f0, f0	! block 6
	fmul	f0, f1, f0	! block 6
	fsub	f1, f6, f0	! block 6
	la	tmp, l.12816	
	flw	f0, 0(tmp)	! block 6
	finv	f0, f0	! block 6
	fmul	f0, f4, f0	! block 6
	fadd	f1, f1, f0	! block 6
	la	tmp, l.12818	
	flw	f0, 0(tmp)	! block 6
	finv	f0, f0	! block 6
	fmul	f0, f3, f0	! block 6
	fsub	f1, f1, f0	! block 6
	la	tmp, l.12820	
	flw	f0, 0(tmp)	! block 6
	finv	f0, f0	! block 6
	fmul	f0, f2, f0	! block 6
	fadd	f0, f1, f0	! block 6
	fadd	f0, f5, f0	! block 6
	jal	zero, beq_cont.18521	
beq_else.18520:
	fmul	f0, f6, f6	! block 7
	fmul	f1, f6, f0	! block 7
	fmul	f4, f0, f1	! block 7
	fmul	f3, f0, f4	! block 7
	fmul	f2, f0, f3	! block 7
	la	tmp, l.12814	
	flw	f0, 0(tmp)	! block 7
	finv	f0, f0	! block 7
	fmul	f0, f1, f0	! block 7
	fsub	f1, f6, f0	! block 7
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
beq_cont.18521:
beq_cont.18519:
	fneg	f8, f0	! block 9
	ret
beq_else.18517:
	la	tmp, l.12810	
	flw	f0, 0(tmp)	! block 3
	fless	t0, f8, f0	! block 3
	bne	t0, zero, beq_else.18522	
	la	tmp, l.12791	
	flw	f2, 0(tmp)	! block 10
	la	tmp, l.12792	
	flw	f1, 0(tmp)	! block 10
	finv	f0, f8	! block 10
	fmul	f6, f1, f0	! block 10
	fmul	f0, f6, f6	! block 10
	fmul	f1, f6, f0	! block 10
	fmul	f5, f0, f1	! block 10
	fmul	f4, f0, f5	! block 10
	fmul	f3, f0, f4	! block 10
	la	tmp, l.12814	
	flw	f0, 0(tmp)	! block 10
	finv	f0, f0	! block 10
	fmul	f0, f1, f0	! block 10
	fsub	f1, f6, f0	! block 10
	la	tmp, l.12816	
	flw	f0, 0(tmp)	! block 10
	finv	f0, f0	! block 10
	fmul	f0, f5, f0	! block 10
	fadd	f1, f1, f0	! block 10
	la	tmp, l.12818	
	flw	f0, 0(tmp)	! block 10
	finv	f0, f0	! block 10
	fmul	f0, f4, f0	! block 10
	fsub	f1, f1, f0	! block 10
	la	tmp, l.12820	
	flw	f0, 0(tmp)	! block 10
	finv	f0, f0	! block 10
	fmul	f0, f3, f0	! block 10
	fadd	f0, f1, f0	! block 10
	fsub	f8, f2, f0	! block 10
	ret
beq_else.18522:
	la	tmp, l.12812	
	flw	f0, 0(tmp)	! block 11
	fless	t0, f8, f0	! block 11
	bne	t0, zero, beq_else.18523	
	la	tmp, l.12781	
	flw	f2, 0(tmp)	! block 12
	la	tmp, l.12792	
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
	la	tmp, l.12814	
	flw	f0, 0(tmp)	! block 12
	finv	f0, f0	! block 12
	fmul	f0, f1, f0	! block 12
	fsub	f1, f6, f0	! block 12
	la	tmp, l.12816	
	flw	f0, 0(tmp)	! block 12
	finv	f0, f0	! block 12
	fmul	f0, f5, f0	! block 12
	fadd	f1, f1, f0	! block 12
	la	tmp, l.12818	
	flw	f0, 0(tmp)	! block 12
	finv	f0, f0	! block 12
	fmul	f0, f4, f0	! block 12
	fsub	f1, f1, f0	! block 12
	la	tmp, l.12820	
	flw	f0, 0(tmp)	! block 12
	finv	f0, f0	! block 12
	fmul	f0, f3, f0	! block 12
	fadd	f0, f1, f0	! block 12
	fadd	f8, f2, f0	! block 12
	ret
beq_else.18523:
	fmul	f0, f8, f8	! block 13
	fmul	f1, f8, f0	! block 13
	fmul	f4, f0, f1	! block 13
	fmul	f3, f0, f4	! block 13
	fmul	f2, f0, f3	! block 13
	la	tmp, l.12814	
	flw	f0, 0(tmp)	! block 13
	finv	f0, f0	! block 13
	fmul	f0, f1, f0	! block 13
	fsub	f1, f8, f0	! block 13
	la	tmp, l.12816	
	flw	f0, 0(tmp)	! block 13
	finv	f0, f0	! block 13
	fmul	f0, f4, f0	! block 13
	fadd	f1, f1, f0	! block 13
	la	tmp, l.12818	
	flw	f0, 0(tmp)	! block 13
	finv	f0, f0	! block 13
	fmul	f0, f3, f0	! block 13
	fsub	f1, f1, f0	! block 13
	la	tmp, l.12820	
	flw	f0, 0(tmp)	! block 13
	finv	f0, f0	! block 13
	fmul	f0, f2, f0	! block 13
	fadd	f8, f1, f0	! block 13
	ret
print_int.2536:
	li	t1, 0	! block 1
	li	t0, 0	! block 1
loop.12866:
	li	t2, 100	! block 2
	blt	a0, t2, bge_else.18524	
	addi	t1, t1, 1	! block 3
	subi	a0, a0, 100	! block 3
	li	t0, 1	! block 3
	beq zero, zero, 	loop.12866
bge_else.18524:
	blt	zero, t1, bge_else.18525	
	jal	zero, bge_cont.18526	
bge_else.18525:
	addi	t1, t1, 48	! block 6
	print_char	t1	! block 6
bge_cont.18526:
	li	t1, 0	! block 7
loop.12867:
	li	t2, 10	! block 8
	blt	a0, t2, bge_else.18527	
	addi	t1, t1, 1	! block 9
	subi	a0, a0, 10	! block 9
	beq zero, zero, 	loop.12867
bge_else.18527:
	bne	t0, zero, beq_else.18528	
	blt	zero, t1, bge_else.18530	
	jal	zero, bge_cont.18531	
bge_else.18530:
	addi	t0, t1, 48	! block 14
	print_char	t0	! block 14
bge_cont.18531:
	jal	zero, beq_cont.18529	
beq_else.18528:
	addi	t0, t1, 48	! block 12
	print_char	t0	! block 12
beq_cont.18529:
	addi	t0, a0, 48	! block 16
	print_char	t0	! block 16
	ret
vecunit_sgn.2559:
	flw	f0, 0(a0)	! block 1
	fsqr	f1, f0	! block 1
	flw	f0, 4(a0)	! block 1
	fsqr	f0, f0	! block 1
	fadd	f1, f1, f0	! block 1
	flw	f0, 8(a0)	! block 1
	fsqr	f0, f0	! block 1
	fadd	f0, f1, f0	! block 1
	fsqrt	f0, f0	! block 1
	fiszero	t0, f0	! block 1
	bne	t0, zero, beq_else.18532	
	bne	a1, zero, beq_else.18534	
	la	tmp, l.12792	
	flw	f1, 0(tmp)	! block 4
	finv	f0, f0	! block 4
	fmul	f1, f1, f0	! block 4
	jal	zero, beq_cont.18535	
beq_else.18534:
	la	tmp, l.12877	
	flw	f1, 0(tmp)	! block 5
	finv	f0, f0	! block 5
	fmul	f1, f1, f0	! block 5
beq_cont.18535:
	jal	zero, beq_cont.18533	
beq_else.18532:
	la	tmp, l.12792	
	flw	f1, 0(tmp)	! block 3
beq_cont.18533:
	flw	f0, 0(a0)	! block 7
	fmul	f0, f0, f1	! block 7
	fsw	f0, 0(a0)	! block 7
	flw	f0, 4(a0)	! block 7
	fmul	f0, f0, f1	! block 7
	fsw	f0, 4(a0)	! block 7
	flw	f0, 8(a0)	! block 7
	fmul	f0, f0, f1	! block 7
	fsw	f0, 8(a0)	! block 7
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
	la	tmp, l.12889	
	flw	f1, 0(tmp)	! block 1
	fmul	f20, f0, f1	! block 1
	fmv	f8, f20	! block 1
loop.12890:
	la	tmp, l.12832	
	flw	f0, 0(tmp)	! block 2
	fless	t0, f0, f8	! block 2
	bne	t0, zero, beq_else.18536	
	la	tmp, l.12892	
	flw	f0, 0(tmp)	! block 3
	fadd	f8, f0, f8	! block 3
	beq zero, zero, 	loop.12890
	jal	zero, beq_cont.18537	
beq_else.18536:
	la	tmp, l.12892	
	flw	f0, 0(tmp)	! block 4
	fless	t0, f0, f8	! block 4
	bne	t0, zero, beq_else.18538	
	jal	zero, beq_cont.18539	
beq_else.18538:
	fsub	f8, f8, f0	! block 6
	beq zero, zero, 	loop.12890
beq_cont.18539:
beq_cont.18537:
	fless	t0, f8, f24	! block 9
	bne	t0, zero, beq_else.18540	
	fsub	f8, f8, f24	! block 10
	la	tmp, l.12791	
	flw	f0, 0(tmp)	! block 10
	fless	t0, f8, f0	! block 10
	bne	t0, zero, beq_else.18542	
	fsub	f8, f24, f8	! block 12
	subi	sp, sp, 48	! block 12
	sw	ra, 0(sp)	! block 12
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 12
	lw	ra, 0(sp)	! block 12
	addi	sp, sp, 48	! block 12
	fneg	f8, f8	! block 12
	jal	zero, beq_cont.18543	
beq_else.18542:
	subi	sp, sp, 48	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 48	! block 13
beq_cont.18543:
	fneg	f21, f8	! block 14
	jal	zero, beq_cont.18541	
beq_else.18540:
	la	tmp, l.12791	
	flw	f0, 0(tmp)	! block 11
	fless	t0, f8, f0	! block 11
	bne	t0, zero, beq_else.18544	
	fsub	f8, f24, f8	! block 15
	subi	sp, sp, 48	! block 15
	sw	ra, 0(sp)	! block 15
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 48	! block 15
	fneg	f21, f8	! block 15
	jal	zero, beq_cont.18545	
beq_else.18544:
	subi	sp, sp, 48	! block 16
	sw	ra, 0(sp)	! block 16
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 16
	lw	ra, 0(sp)	! block 16
	addi	sp, sp, 48	! block 16
	fmv	f21, f8	! block 16
beq_cont.18545:
beq_cont.18541:
loop.12903:
	la	tmp, l.12832	
	flw	f0, 0(tmp)	! block 19
	fless	t0, f0, f20	! block 19
	bne	t0, zero, beq_else.18546	
	la	tmp, l.12892	
	flw	f0, 0(tmp)	! block 20
	fadd	f20, f0, f20	! block 20
	beq zero, zero, 	loop.12903
	jal	zero, beq_cont.18547	
beq_else.18546:
	la	tmp, l.12892	
	flw	f0, 0(tmp)	! block 21
	fless	t0, f0, f20	! block 21
	bne	t0, zero, beq_else.18548	
	jal	zero, beq_cont.18549	
beq_else.18548:
	fsub	f20, f20, f0	! block 23
	beq zero, zero, 	loop.12903
beq_cont.18549:
beq_cont.18547:
	fless	t0, f20, f24	! block 26
	bne	t0, zero, beq_else.18550	
	fsub	f8, f20, f24	! block 27
	la	tmp, l.12791	
	flw	f0, 0(tmp)	! block 27
	fless	t0, f8, f0	! block 27
	bne	t0, zero, beq_else.18552	
	fsub	f8, f24, f8	! block 29
	subi	sp, sp, 48	! block 29
	sw	ra, 0(sp)	! block 29
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 29
	lw	ra, 0(sp)	! block 29
	addi	sp, sp, 48	! block 29
	jal	zero, beq_cont.18553	
beq_else.18552:
	subi	sp, sp, 48	! block 30
	sw	ra, 0(sp)	! block 30
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 30
	lw	ra, 0(sp)	! block 30
	addi	sp, sp, 48	! block 30
beq_cont.18553:
	fneg	f23, f8	! block 31
	jal	zero, beq_cont.18551	
beq_else.18550:
	la	tmp, l.12791	
	flw	f0, 0(tmp)	! block 28
	fless	t0, f20, f0	! block 28
	bne	t0, zero, beq_else.18554	
	fsub	f8, f24, f20	! block 32
	subi	sp, sp, 48	! block 32
	sw	ra, 0(sp)	! block 32
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 32
	lw	ra, 0(sp)	! block 32
	addi	sp, sp, 48	! block 32
	fmv	f23, f8	! block 32
	jal	zero, beq_cont.18555	
beq_else.18554:
	fmv	f8, f20	! block 33
	subi	sp, sp, 48	! block 33
	sw	ra, 0(sp)	! block 33
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 33
	lw	ra, 0(sp)	! block 33
	addi	sp, sp, 48	! block 33
	fmv	f23, f8	! block 33
beq_cont.18555:
beq_cont.18551:
	read_float	f0	! block 35
	la	tmp, l.12889	
	flw	f1, 0(tmp)	! block 35
	fmul	f20, f0, f1	! block 35
	fmv	f8, f20	! block 35
loop.12915:
	la	tmp, l.12832	
	flw	f0, 0(tmp)	! block 36
	fless	t0, f0, f8	! block 36
	bne	t0, zero, beq_else.18556	
	la	tmp, l.12892	
	flw	f0, 0(tmp)	! block 37
	fadd	f8, f0, f8	! block 37
	beq zero, zero, 	loop.12915
	jal	zero, beq_cont.18557	
beq_else.18556:
	la	tmp, l.12892	
	flw	f0, 0(tmp)	! block 38
	fless	t0, f0, f8	! block 38
	bne	t0, zero, beq_else.18558	
	jal	zero, beq_cont.18559	
beq_else.18558:
	fsub	f8, f8, f0	! block 40
	beq zero, zero, 	loop.12915
beq_cont.18559:
beq_cont.18557:
	fless	t0, f8, f24	! block 43
	bne	t0, zero, beq_else.18560	
	fsub	f8, f8, f24	! block 44
	la	tmp, l.12791	
	flw	f0, 0(tmp)	! block 44
	fless	t0, f8, f0	! block 44
	bne	t0, zero, beq_else.18562	
	fsub	f8, f24, f8	! block 46
	subi	sp, sp, 48	! block 46
	sw	ra, 0(sp)	! block 46
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 46
	lw	ra, 0(sp)	! block 46
	addi	sp, sp, 48	! block 46
	fneg	f8, f8	! block 46
	jal	zero, beq_cont.18563	
beq_else.18562:
	subi	sp, sp, 48	! block 47
	sw	ra, 0(sp)	! block 47
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 47
	lw	ra, 0(sp)	! block 47
	addi	sp, sp, 48	! block 47
beq_cont.18563:
	fneg	f22, f8	! block 48
	jal	zero, beq_cont.18561	
beq_else.18560:
	la	tmp, l.12791	
	flw	f0, 0(tmp)	! block 45
	fless	t0, f8, f0	! block 45
	bne	t0, zero, beq_else.18564	
	fsub	f8, f24, f8	! block 49
	subi	sp, sp, 48	! block 49
	sw	ra, 0(sp)	! block 49
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 49
	lw	ra, 0(sp)	! block 49
	addi	sp, sp, 48	! block 49
	fneg	f22, f8	! block 49
	jal	zero, beq_cont.18565	
beq_else.18564:
	subi	sp, sp, 48	! block 50
	sw	ra, 0(sp)	! block 50
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 50
	lw	ra, 0(sp)	! block 50
	addi	sp, sp, 48	! block 50
	fmv	f22, f8	! block 50
beq_cont.18565:
beq_cont.18561:
loop.12927:
	la	tmp, l.12832	
	flw	f0, 0(tmp)	! block 53
	fless	t0, f0, f20	! block 53
	bne	t0, zero, beq_else.18566	
	la	tmp, l.12892	
	flw	f0, 0(tmp)	! block 54
	fadd	f20, f0, f20	! block 54
	beq zero, zero, 	loop.12927
	jal	zero, beq_cont.18567	
beq_else.18566:
	la	tmp, l.12892	
	flw	f0, 0(tmp)	! block 55
	fless	t0, f0, f20	! block 55
	bne	t0, zero, beq_else.18568	
	jal	zero, beq_cont.18569	
beq_else.18568:
	fsub	f20, f20, f0	! block 57
	beq zero, zero, 	loop.12927
beq_cont.18569:
beq_cont.18567:
	fless	t0, f20, f24	! block 60
	bne	t0, zero, beq_else.18570	
	fsub	f8, f20, f24	! block 61
	la	tmp, l.12791	
	flw	f0, 0(tmp)	! block 61
	fless	t0, f8, f0	! block 61
	bne	t0, zero, beq_else.18572	
	fsub	f8, f24, f8	! block 63
	subi	sp, sp, 48	! block 63
	sw	ra, 0(sp)	! block 63
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 63
	lw	ra, 0(sp)	! block 63
	addi	sp, sp, 48	! block 63
	jal	zero, beq_cont.18573	
beq_else.18572:
	subi	sp, sp, 48	! block 64
	sw	ra, 0(sp)	! block 64
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 64
	lw	ra, 0(sp)	! block 64
	addi	sp, sp, 48	! block 64
beq_cont.18573:
	fneg	f8, f8	! block 65
	jal	zero, beq_cont.18571	
beq_else.18570:
	la	tmp, l.12791	
	flw	f0, 0(tmp)	! block 62
	fless	t0, f20, f0	! block 62
	bne	t0, zero, beq_else.18574	
	fsub	f8, f24, f20	! block 66
	subi	sp, sp, 48	! block 66
	sw	ra, 0(sp)	! block 66
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 66
	lw	ra, 0(sp)	! block 66
	addi	sp, sp, 48	! block 66
	jal	zero, beq_cont.18575	
beq_else.18574:
	fmv	f8, f20	! block 67
	subi	sp, sp, 48	! block 67
	sw	ra, 0(sp)	! block 67
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 67
	lw	ra, 0(sp)	! block 67
	addi	sp, sp, 48	! block 67
beq_cont.18575:
beq_cont.18571:
	fmul	f0, f21, f8	! block 69
	la	tmp, l.12939	
	flw	f1, 0(tmp)	! block 69
	fmul	f0, f0, f1	! block 69
	fsw	f0, 0(s3)	! block 69
	la	tmp, l.12941	
	flw	f0, 0(tmp)	! block 69
	fmul	f0, f0, f23	! block 69
	fsw	f0, 4(s3)	! block 69
	fmul	f0, f21, f22	! block 69
	la	tmp, l.12939	
	flw	f1, 0(tmp)	! block 69
	fmul	f0, f0, f1	! block 69
	fsw	f0, 8(s3)	! block 69
	fsw	f22, 0(s1)	! block 69
	la	tmp, l.12832	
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
	la	tmp, l.12889	
	flw	f1, 0(tmp)	! block 1
	fmul	f21, f0, f1	! block 1
	fmv	f8, f21	! block 1
loop.12959:
	la	tmp, l.12832	
	flw	f0, 0(tmp)	! block 2
	fless	t0, f0, f8	! block 2
	bne	t0, zero, beq_else.18576	
	la	tmp, l.12892	
	flw	f0, 0(tmp)	! block 3
	fadd	f8, f0, f8	! block 3
	beq zero, zero, 	loop.12959
	jal	zero, beq_cont.18577	
beq_else.18576:
	la	tmp, l.12892	
	flw	f0, 0(tmp)	! block 4
	fless	t0, f0, f8	! block 4
	bne	t0, zero, beq_else.18578	
	jal	zero, beq_cont.18579	
beq_else.18578:
	fsub	f8, f8, f0	! block 6
	beq zero, zero, 	loop.12959
beq_cont.18579:
beq_cont.18577:
	fless	t0, f8, f22	! block 9
	bne	t0, zero, beq_else.18580	
	fsub	f8, f8, f22	! block 10
	la	tmp, l.12791	
	flw	f0, 0(tmp)	! block 10
	fless	t0, f8, f0	! block 10
	bne	t0, zero, beq_else.18582	
	fsub	f8, f22, f8	! block 12
	subi	sp, sp, 24	! block 12
	sw	ra, 0(sp)	! block 12
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 12
	lw	ra, 0(sp)	! block 12
	addi	sp, sp, 24	! block 12
	jal	zero, beq_cont.18583	
beq_else.18582:
	subi	sp, sp, 24	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 24	! block 13
beq_cont.18583:
	fneg	f8, f8	! block 14
	jal	zero, beq_cont.18581	
beq_else.18580:
	la	tmp, l.12791	
	flw	f0, 0(tmp)	! block 11
	fless	t0, f8, f0	! block 11
	bne	t0, zero, beq_else.18584	
	fsub	f8, f22, f8	! block 15
	subi	sp, sp, 24	! block 15
	sw	ra, 0(sp)	! block 15
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 24	! block 15
	jal	zero, beq_cont.18585	
beq_else.18584:
	subi	sp, sp, 24	! block 16
	sw	ra, 0(sp)	! block 16
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 16
	lw	ra, 0(sp)	! block 16
	addi	sp, sp, 24	! block 16
beq_cont.18585:
beq_cont.18581:
	fneg	f0, f8	! block 18
	fsw	f0, 4(s0)	! block 18
	read_float	f0	! block 18
	la	tmp, l.12889	
	flw	f1, 0(tmp)	! block 18
	fmul	f20, f0, f1	! block 18
loop.12972:
	la	tmp, l.12832	
	flw	f0, 0(tmp)	! block 19
	fless	t0, f0, f21	! block 19
	bne	t0, zero, beq_else.18586	
	la	tmp, l.12892	
	flw	f0, 0(tmp)	! block 20
	fadd	f21, f0, f21	! block 20
	beq zero, zero, 	loop.12972
	jal	zero, beq_cont.18587	
beq_else.18586:
	la	tmp, l.12892	
	flw	f0, 0(tmp)	! block 21
	fless	t0, f0, f21	! block 21
	bne	t0, zero, beq_else.18588	
	jal	zero, beq_cont.18589	
beq_else.18588:
	fsub	f21, f21, f0	! block 23
	beq zero, zero, 	loop.12972
beq_cont.18589:
beq_cont.18587:
	fless	t0, f21, f22	! block 26
	bne	t0, zero, beq_else.18590	
	fsub	f8, f21, f22	! block 27
	la	tmp, l.12791	
	flw	f0, 0(tmp)	! block 27
	fless	t0, f8, f0	! block 27
	bne	t0, zero, beq_else.18592	
	fsub	f8, f22, f8	! block 29
	subi	sp, sp, 24	! block 29
	sw	ra, 0(sp)	! block 29
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 29
	lw	ra, 0(sp)	! block 29
	addi	sp, sp, 24	! block 29
	fneg	f8, f8	! block 29
	jal	zero, beq_cont.18593	
beq_else.18592:
	subi	sp, sp, 24	! block 30
	sw	ra, 0(sp)	! block 30
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 30
	lw	ra, 0(sp)	! block 30
	addi	sp, sp, 24	! block 30
beq_cont.18593:
	fneg	f21, f8	! block 31
	jal	zero, beq_cont.18591	
beq_else.18590:
	la	tmp, l.12791	
	flw	f0, 0(tmp)	! block 28
	fless	t0, f21, f0	! block 28
	bne	t0, zero, beq_else.18594	
	fsub	f8, f22, f21	! block 32
	subi	sp, sp, 24	! block 32
	sw	ra, 0(sp)	! block 32
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 32
	lw	ra, 0(sp)	! block 32
	addi	sp, sp, 24	! block 32
	fneg	f21, f8	! block 32
	jal	zero, beq_cont.18595	
beq_else.18594:
	fmv	f8, f21	! block 33
	subi	sp, sp, 24	! block 33
	sw	ra, 0(sp)	! block 33
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 33
	lw	ra, 0(sp)	! block 33
	addi	sp, sp, 24	! block 33
	fmv	f21, f8	! block 33
beq_cont.18595:
beq_cont.18591:
	fmv	f8, f20	! block 35
loop.12984:
	la	tmp, l.12832	
	flw	f0, 0(tmp)	! block 36
	fless	t0, f0, f8	! block 36
	bne	t0, zero, beq_else.18596	
	la	tmp, l.12892	
	flw	f0, 0(tmp)	! block 37
	fadd	f8, f0, f8	! block 37
	beq zero, zero, 	loop.12984
	jal	zero, beq_cont.18597	
beq_else.18596:
	la	tmp, l.12892	
	flw	f0, 0(tmp)	! block 38
	fless	t0, f0, f8	! block 38
	bne	t0, zero, beq_else.18598	
	jal	zero, beq_cont.18599	
beq_else.18598:
	fsub	f8, f8, f0	! block 40
	beq zero, zero, 	loop.12984
beq_cont.18599:
beq_cont.18597:
	fless	t0, f8, f22	! block 43
	bne	t0, zero, beq_else.18600	
	fsub	f8, f8, f22	! block 44
	la	tmp, l.12791	
	flw	f0, 0(tmp)	! block 44
	fless	t0, f8, f0	! block 44
	bne	t0, zero, beq_else.18602	
	fsub	f8, f22, f8	! block 46
	subi	sp, sp, 24	! block 46
	sw	ra, 0(sp)	! block 46
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 46
	lw	ra, 0(sp)	! block 46
	addi	sp, sp, 24	! block 46
	jal	zero, beq_cont.18603	
beq_else.18602:
	subi	sp, sp, 24	! block 47
	sw	ra, 0(sp)	! block 47
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 47
	lw	ra, 0(sp)	! block 47
	addi	sp, sp, 24	! block 47
beq_cont.18603:
	fneg	f8, f8	! block 48
	jal	zero, beq_cont.18601	
beq_else.18600:
	la	tmp, l.12791	
	flw	f0, 0(tmp)	! block 45
	fless	t0, f8, f0	! block 45
	bne	t0, zero, beq_else.18604	
	fsub	f8, f22, f8	! block 49
	subi	sp, sp, 24	! block 49
	sw	ra, 0(sp)	! block 49
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 49
	lw	ra, 0(sp)	! block 49
	addi	sp, sp, 24	! block 49
	jal	zero, beq_cont.18605	
beq_else.18604:
	subi	sp, sp, 24	! block 50
	sw	ra, 0(sp)	! block 50
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 50
	lw	ra, 0(sp)	! block 50
	addi	sp, sp, 24	! block 50
beq_cont.18605:
beq_cont.18601:
	fmul	f0, f21, f8	! block 52
	fsw	f0, 0(s0)	! block 52
loop.12997:
	la	tmp, l.12832	
	flw	f0, 0(tmp)	! block 53
	fless	t0, f0, f20	! block 53
	bne	t0, zero, beq_else.18606	
	la	tmp, l.12892	
	flw	f0, 0(tmp)	! block 54
	fadd	f20, f0, f20	! block 54
	beq zero, zero, 	loop.12997
	jal	zero, beq_cont.18607	
beq_else.18606:
	la	tmp, l.12892	
	flw	f0, 0(tmp)	! block 55
	fless	t0, f0, f20	! block 55
	bne	t0, zero, beq_else.18608	
	jal	zero, beq_cont.18609	
beq_else.18608:
	fsub	f20, f20, f0	! block 57
	beq zero, zero, 	loop.12997
beq_cont.18609:
beq_cont.18607:
	fless	t0, f20, f22	! block 60
	bne	t0, zero, beq_else.18610	
	fsub	f8, f20, f22	! block 61
	la	tmp, l.12791	
	flw	f0, 0(tmp)	! block 61
	fless	t0, f8, f0	! block 61
	bne	t0, zero, beq_else.18612	
	fsub	f8, f22, f8	! block 63
	subi	sp, sp, 24	! block 63
	sw	ra, 0(sp)	! block 63
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 63
	lw	ra, 0(sp)	! block 63
	addi	sp, sp, 24	! block 63
	fneg	f8, f8	! block 63
	jal	zero, beq_cont.18613	
beq_else.18612:
	subi	sp, sp, 24	! block 64
	sw	ra, 0(sp)	! block 64
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 64
	lw	ra, 0(sp)	! block 64
	addi	sp, sp, 24	! block 64
beq_cont.18613:
	fneg	f8, f8	! block 65
	jal	zero, beq_cont.18611	
beq_else.18610:
	la	tmp, l.12791	
	flw	f0, 0(tmp)	! block 62
	fless	t0, f20, f0	! block 62
	bne	t0, zero, beq_else.18614	
	fsub	f8, f22, f20	! block 66
	subi	sp, sp, 24	! block 66
	sw	ra, 0(sp)	! block 66
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 66
	lw	ra, 0(sp)	! block 66
	addi	sp, sp, 24	! block 66
	fneg	f8, f8	! block 66
	jal	zero, beq_cont.18615	
beq_else.18614:
	fmv	f8, f20	! block 67
	subi	sp, sp, 24	! block 67
	sw	ra, 0(sp)	! block 67
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 67
	lw	ra, 0(sp)	! block 67
	addi	sp, sp, 24	! block 67
beq_cont.18615:
beq_cont.18611:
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
loop.13012:
	la	tmp, l.12832	
	flw	f0, 0(tmp)	! block 2
	fless	t0, f0, f8	! block 2
	bne	t0, zero, beq_else.18616	
	la	tmp, l.12892	
	flw	f0, 0(tmp)	! block 3
	fadd	f8, f0, f8	! block 3
	beq zero, zero, 	loop.13012
	jal	zero, beq_cont.18617	
beq_else.18616:
	la	tmp, l.12892	
	flw	f0, 0(tmp)	! block 4
	fless	t0, f0, f8	! block 4
	bne	t0, zero, beq_else.18618	
	jal	zero, beq_cont.18619	
beq_else.18618:
	fsub	f8, f8, f0	! block 6
	beq zero, zero, 	loop.13012
beq_cont.18619:
beq_cont.18617:
	fless	t0, f8, f23	! block 9
	bne	t0, zero, beq_else.18620	
	fsub	f8, f8, f23	! block 10
	la	tmp, l.12791	
	flw	f0, 0(tmp)	! block 10
	fless	t0, f8, f0	! block 10
	bne	t0, zero, beq_else.18622	
	fsub	f8, f23, f8	! block 12
	subi	sp, sp, 40	! block 12
	sw	ra, 0(sp)	! block 12
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 12
	lw	ra, 0(sp)	! block 12
	addi	sp, sp, 40	! block 12
	fneg	f8, f8	! block 12
	jal	zero, beq_cont.18623	
beq_else.18622:
	subi	sp, sp, 40	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 40	! block 13
beq_cont.18623:
	fneg	f20, f8	! block 14
	jal	zero, beq_cont.18621	
beq_else.18620:
	la	tmp, l.12791	
	flw	f0, 0(tmp)	! block 11
	fless	t0, f8, f0	! block 11
	bne	t0, zero, beq_else.18624	
	fsub	f8, f23, f8	! block 15
	subi	sp, sp, 40	! block 15
	sw	ra, 0(sp)	! block 15
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 40	! block 15
	fneg	f20, f8	! block 15
	jal	zero, beq_cont.18625	
beq_else.18624:
	subi	sp, sp, 40	! block 16
	sw	ra, 0(sp)	! block 16
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 16
	lw	ra, 0(sp)	! block 16
	addi	sp, sp, 40	! block 16
	fmv	f20, f8	! block 16
beq_cont.18625:
beq_cont.18621:
	lw	t0, -32(sp)	! block 18
	flw	f8, 0(t0)	! block 18
loop.13025:
	la	tmp, l.12832	
	flw	f0, 0(tmp)	! block 19
	fless	t0, f0, f8	! block 19
	bne	t0, zero, beq_else.18626	
	la	tmp, l.12892	
	flw	f0, 0(tmp)	! block 20
	fadd	f8, f0, f8	! block 20
	beq zero, zero, 	loop.13025
	jal	zero, beq_cont.18627	
beq_else.18626:
	la	tmp, l.12892	
	flw	f0, 0(tmp)	! block 21
	fless	t0, f0, f8	! block 21
	bne	t0, zero, beq_else.18628	
	jal	zero, beq_cont.18629	
beq_else.18628:
	fsub	f8, f8, f0	! block 23
	beq zero, zero, 	loop.13025
beq_cont.18629:
beq_cont.18627:
	fless	t0, f8, f23	! block 26
	bne	t0, zero, beq_else.18630	
	fsub	f8, f8, f23	! block 27
	la	tmp, l.12791	
	flw	f0, 0(tmp)	! block 27
	fless	t0, f8, f0	! block 27
	bne	t0, zero, beq_else.18632	
	fsub	f8, f23, f8	! block 29
	subi	sp, sp, 40	! block 29
	sw	ra, 0(sp)	! block 29
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 29
	lw	ra, 0(sp)	! block 29
	addi	sp, sp, 40	! block 29
	jal	zero, beq_cont.18633	
beq_else.18632:
	subi	sp, sp, 40	! block 30
	sw	ra, 0(sp)	! block 30
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 30
	lw	ra, 0(sp)	! block 30
	addi	sp, sp, 40	! block 30
beq_cont.18633:
	fneg	f24, f8	! block 31
	jal	zero, beq_cont.18631	
beq_else.18630:
	la	tmp, l.12791	
	flw	f0, 0(tmp)	! block 28
	fless	t0, f8, f0	! block 28
	bne	t0, zero, beq_else.18634	
	fsub	f8, f23, f8	! block 32
	subi	sp, sp, 40	! block 32
	sw	ra, 0(sp)	! block 32
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 32
	lw	ra, 0(sp)	! block 32
	addi	sp, sp, 40	! block 32
	fmv	f24, f8	! block 32
	jal	zero, beq_cont.18635	
beq_else.18634:
	subi	sp, sp, 40	! block 33
	sw	ra, 0(sp)	! block 33
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 33
	lw	ra, 0(sp)	! block 33
	addi	sp, sp, 40	! block 33
	fmv	f24, f8	! block 33
beq_cont.18635:
beq_cont.18631:
	lw	t0, -32(sp)	! block 35
	flw	f8, 4(t0)	! block 35
loop.13038:
	la	tmp, l.12832	
	flw	f0, 0(tmp)	! block 36
	fless	t0, f0, f8	! block 36
	bne	t0, zero, beq_else.18636	
	la	tmp, l.12892	
	flw	f0, 0(tmp)	! block 37
	fadd	f8, f0, f8	! block 37
	beq zero, zero, 	loop.13038
	jal	zero, beq_cont.18637	
beq_else.18636:
	la	tmp, l.12892	
	flw	f0, 0(tmp)	! block 38
	fless	t0, f0, f8	! block 38
	bne	t0, zero, beq_else.18638	
	jal	zero, beq_cont.18639	
beq_else.18638:
	fsub	f8, f8, f0	! block 40
	beq zero, zero, 	loop.13038
beq_cont.18639:
beq_cont.18637:
	fless	t0, f8, f23	! block 43
	bne	t0, zero, beq_else.18640	
	fsub	f8, f8, f23	! block 44
	la	tmp, l.12791	
	flw	f0, 0(tmp)	! block 44
	fless	t0, f8, f0	! block 44
	bne	t0, zero, beq_else.18642	
	fsub	f8, f23, f8	! block 46
	subi	sp, sp, 40	! block 46
	sw	ra, 0(sp)	! block 46
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 46
	lw	ra, 0(sp)	! block 46
	addi	sp, sp, 40	! block 46
	fneg	f8, f8	! block 46
	jal	zero, beq_cont.18643	
beq_else.18642:
	subi	sp, sp, 40	! block 47
	sw	ra, 0(sp)	! block 47
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 47
	lw	ra, 0(sp)	! block 47
	addi	sp, sp, 40	! block 47
beq_cont.18643:
	fneg	f21, f8	! block 48
	jal	zero, beq_cont.18641	
beq_else.18640:
	la	tmp, l.12791	
	flw	f0, 0(tmp)	! block 45
	fless	t0, f8, f0	! block 45
	bne	t0, zero, beq_else.18644	
	fsub	f8, f23, f8	! block 49
	subi	sp, sp, 40	! block 49
	sw	ra, 0(sp)	! block 49
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 49
	lw	ra, 0(sp)	! block 49
	addi	sp, sp, 40	! block 49
	fneg	f21, f8	! block 49
	jal	zero, beq_cont.18645	
beq_else.18644:
	subi	sp, sp, 40	! block 50
	sw	ra, 0(sp)	! block 50
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 50
	lw	ra, 0(sp)	! block 50
	addi	sp, sp, 40	! block 50
	fmv	f21, f8	! block 50
beq_cont.18645:
beq_cont.18641:
	lw	t0, -32(sp)	! block 52
	flw	f8, 4(t0)	! block 52
loop.13051:
	la	tmp, l.12832	
	flw	f0, 0(tmp)	! block 53
	fless	t0, f0, f8	! block 53
	bne	t0, zero, beq_else.18646	
	la	tmp, l.12892	
	flw	f0, 0(tmp)	! block 54
	fadd	f8, f0, f8	! block 54
	beq zero, zero, 	loop.13051
	jal	zero, beq_cont.18647	
beq_else.18646:
	la	tmp, l.12892	
	flw	f0, 0(tmp)	! block 55
	fless	t0, f0, f8	! block 55
	bne	t0, zero, beq_else.18648	
	jal	zero, beq_cont.18649	
beq_else.18648:
	fsub	f8, f8, f0	! block 57
	beq zero, zero, 	loop.13051
beq_cont.18649:
beq_cont.18647:
	fless	t0, f8, f23	! block 60
	bne	t0, zero, beq_else.18650	
	fsub	f8, f8, f23	! block 61
	la	tmp, l.12791	
	flw	f0, 0(tmp)	! block 61
	fless	t0, f8, f0	! block 61
	bne	t0, zero, beq_else.18652	
	fsub	f8, f23, f8	! block 63
	subi	sp, sp, 40	! block 63
	sw	ra, 0(sp)	! block 63
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 63
	lw	ra, 0(sp)	! block 63
	addi	sp, sp, 40	! block 63
	jal	zero, beq_cont.18653	
beq_else.18652:
	subi	sp, sp, 40	! block 64
	sw	ra, 0(sp)	! block 64
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 64
	lw	ra, 0(sp)	! block 64
	addi	sp, sp, 40	! block 64
beq_cont.18653:
	fneg	f25, f8	! block 65
	jal	zero, beq_cont.18651	
beq_else.18650:
	la	tmp, l.12791	
	flw	f0, 0(tmp)	! block 62
	fless	t0, f8, f0	! block 62
	bne	t0, zero, beq_else.18654	
	fsub	f8, f23, f8	! block 66
	subi	sp, sp, 40	! block 66
	sw	ra, 0(sp)	! block 66
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 66
	lw	ra, 0(sp)	! block 66
	addi	sp, sp, 40	! block 66
	fmv	f25, f8	! block 66
	jal	zero, beq_cont.18655	
beq_else.18654:
	subi	sp, sp, 40	! block 67
	sw	ra, 0(sp)	! block 67
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 67
	lw	ra, 0(sp)	! block 67
	addi	sp, sp, 40	! block 67
	fmv	f25, f8	! block 67
beq_cont.18655:
beq_cont.18651:
	lw	t0, -32(sp)	! block 69
	flw	f8, 8(t0)	! block 69
loop.13064:
	la	tmp, l.12832	
	flw	f0, 0(tmp)	! block 70
	fless	t0, f0, f8	! block 70
	bne	t0, zero, beq_else.18656	
	la	tmp, l.12892	
	flw	f0, 0(tmp)	! block 71
	fadd	f8, f0, f8	! block 71
	beq zero, zero, 	loop.13064
	jal	zero, beq_cont.18657	
beq_else.18656:
	la	tmp, l.12892	
	flw	f0, 0(tmp)	! block 72
	fless	t0, f0, f8	! block 72
	bne	t0, zero, beq_else.18658	
	jal	zero, beq_cont.18659	
beq_else.18658:
	fsub	f8, f8, f0	! block 74
	beq zero, zero, 	loop.13064
beq_cont.18659:
beq_cont.18657:
	fless	t0, f8, f23	! block 77
	bne	t0, zero, beq_else.18660	
	fsub	f8, f8, f23	! block 78
	la	tmp, l.12791	
	flw	f0, 0(tmp)	! block 78
	fless	t0, f8, f0	! block 78
	bne	t0, zero, beq_else.18662	
	fsub	f8, f23, f8	! block 80
	subi	sp, sp, 40	! block 80
	sw	ra, 0(sp)	! block 80
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 80
	lw	ra, 0(sp)	! block 80
	addi	sp, sp, 40	! block 80
	fneg	f8, f8	! block 80
	jal	zero, beq_cont.18663	
beq_else.18662:
	subi	sp, sp, 40	! block 81
	sw	ra, 0(sp)	! block 81
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 81
	lw	ra, 0(sp)	! block 81
	addi	sp, sp, 40	! block 81
beq_cont.18663:
	fneg	f22, f8	! block 82
	jal	zero, beq_cont.18661	
beq_else.18660:
	la	tmp, l.12791	
	flw	f0, 0(tmp)	! block 79
	fless	t0, f8, f0	! block 79
	bne	t0, zero, beq_else.18664	
	fsub	f8, f23, f8	! block 83
	subi	sp, sp, 40	! block 83
	sw	ra, 0(sp)	! block 83
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 83
	lw	ra, 0(sp)	! block 83
	addi	sp, sp, 40	! block 83
	fneg	f22, f8	! block 83
	jal	zero, beq_cont.18665	
beq_else.18664:
	subi	sp, sp, 40	! block 84
	sw	ra, 0(sp)	! block 84
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 84
	lw	ra, 0(sp)	! block 84
	addi	sp, sp, 40	! block 84
	fmv	f22, f8	! block 84
beq_cont.18665:
beq_cont.18661:
	lw	t0, -32(sp)	! block 86
	flw	f8, 8(t0)	! block 86
loop.13077:
	la	tmp, l.12832	
	flw	f0, 0(tmp)	! block 87
	fless	t0, f0, f8	! block 87
	bne	t0, zero, beq_else.18666	
	la	tmp, l.12892	
	flw	f0, 0(tmp)	! block 88
	fadd	f8, f0, f8	! block 88
	beq zero, zero, 	loop.13077
	jal	zero, beq_cont.18667	
beq_else.18666:
	la	tmp, l.12892	
	flw	f0, 0(tmp)	! block 89
	fless	t0, f0, f8	! block 89
	bne	t0, zero, beq_else.18668	
	jal	zero, beq_cont.18669	
beq_else.18668:
	fsub	f8, f8, f0	! block 91
	beq zero, zero, 	loop.13077
beq_cont.18669:
beq_cont.18667:
	fless	t0, f8, f23	! block 94
	bne	t0, zero, beq_else.18670	
	fsub	f8, f8, f23	! block 95
	la	tmp, l.12791	
	flw	f0, 0(tmp)	! block 95
	fless	t0, f8, f0	! block 95
	bne	t0, zero, beq_else.18672	
	fsub	f8, f23, f8	! block 97
	subi	sp, sp, 40	! block 97
	sw	ra, 0(sp)	! block 97
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 97
	lw	ra, 0(sp)	! block 97
	addi	sp, sp, 40	! block 97
	jal	zero, beq_cont.18673	
beq_else.18672:
	subi	sp, sp, 40	! block 98
	sw	ra, 0(sp)	! block 98
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 98
	lw	ra, 0(sp)	! block 98
	addi	sp, sp, 40	! block 98
beq_cont.18673:
	fneg	f8, f8	! block 99
	jal	zero, beq_cont.18671	
beq_else.18670:
	la	tmp, l.12791	
	flw	f0, 0(tmp)	! block 96
	fless	t0, f8, f0	! block 96
	bne	t0, zero, beq_else.18674	
	fsub	f8, f23, f8	! block 100
	subi	sp, sp, 40	! block 100
	sw	ra, 0(sp)	! block 100
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 100
	lw	ra, 0(sp)	! block 100
	addi	sp, sp, 40	! block 100
	jal	zero, beq_cont.18675	
beq_else.18674:
	subi	sp, sp, 40	! block 101
	sw	ra, 0(sp)	! block 101
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 101
	lw	ra, 0(sp)	! block 101
	addi	sp, sp, 40	! block 101
beq_cont.18675:
beq_cont.18671:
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
	la	tmp, l.12793	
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
	la	tmp, l.12793	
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
	la	tmp, l.12793	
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
	bne	s7, t0, beq_else.18676	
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
beq_else.18676:
	read_int	s2	! block 3
	read_int	t0	! block 3
	sw	t0, -56(sp)	! block 3
	read_int	s3	! block 3
	li	a0, 3	! block 3
	la	tmp, l.12832	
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
	la	tmp, l.12832	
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
	la	tmp, l.12832	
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
	la	tmp, l.12832	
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
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 64	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 64	! block 3
	mv	s5, a0	! block 3
	bne	s3, zero, beq_else.18677	
	jal	zero, beq_cont.18678	
beq_else.18677:
	read_float	f0	! block 5
	la	tmp, l.12889	
	flw	f1, 0(tmp)	! block 5
	fmul	f0, f0, f1	! block 5
	fsw	f0, 0(s5)	! block 5
	read_float	f0	! block 5
	la	tmp, l.12889	
	flw	f1, 0(tmp)	! block 5
	fmul	f0, f0, f1	! block 5
	fsw	f0, 4(s5)	! block 5
	read_float	f0	! block 5
	la	tmp, l.12889	
	flw	f1, 0(tmp)	! block 5
	fmul	f0, f0, f1	! block 5
	fsw	f0, 8(s5)	! block 5
beq_cont.18678:
	li	t0, 2	! block 6
	bne	s2, t0, beq_else.18679	
	li	s8, 1	! block 7
	jal	zero, beq_cont.18680	
beq_else.18679:
	mv	s8, s9	! block 8
beq_cont.18680:
	li	a0, 4	! block 9
	la	tmp, l.12832	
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
	bne	s2, t0, beq_else.18681	
	flw	f1, 0(s0)	! block 10
	fiszero	t0, f1	! block 10
	bne	t0, zero, beq_else.18683	
	fiszero	t0, f1	! block 12
	bne	t0, zero, beq_else.18685	
	fispos	t0, f1	! block 14
	bne	t0, zero, beq_else.18687	
	la	tmp, l.12877	
	flw	f0, 0(tmp)	! block 16
	jal	zero, beq_cont.18688	
beq_else.18687:
	la	tmp, l.12792	
	flw	f0, 0(tmp)	! block 17
beq_cont.18688:
	jal	zero, beq_cont.18686	
beq_else.18685:
	la	tmp, l.12832	
	flw	f0, 0(tmp)	! block 15
beq_cont.18686:
	fsqr	f1, f1	! block 19
	finv	f1, f1	! block 19
	fmul	f0, f0, f1	! block 19
	jal	zero, beq_cont.18684	
beq_else.18683:
	la	tmp, l.12832	
	flw	f0, 0(tmp)	! block 13
beq_cont.18684:
	fsw	f0, 0(s0)	! block 20
	flw	f1, 4(s0)	! block 20
	fiszero	t0, f1	! block 20
	bne	t0, zero, beq_else.18689	
	fiszero	t0, f1	! block 21
	bne	t0, zero, beq_else.18691	
	fispos	t0, f1	! block 23
	bne	t0, zero, beq_else.18693	
	la	tmp, l.12877	
	flw	f0, 0(tmp)	! block 25
	jal	zero, beq_cont.18694	
beq_else.18693:
	la	tmp, l.12792	
	flw	f0, 0(tmp)	! block 26
beq_cont.18694:
	jal	zero, beq_cont.18692	
beq_else.18691:
	la	tmp, l.12832	
	flw	f0, 0(tmp)	! block 24
beq_cont.18692:
	fsqr	f1, f1	! block 28
	finv	f1, f1	! block 28
	fmul	f0, f0, f1	! block 28
	jal	zero, beq_cont.18690	
beq_else.18689:
	la	tmp, l.12832	
	flw	f0, 0(tmp)	! block 22
beq_cont.18690:
	fsw	f0, 4(s0)	! block 29
	flw	f1, 8(s0)	! block 29
	fiszero	t0, f1	! block 29
	bne	t0, zero, beq_else.18695	
	fiszero	t0, f1	! block 30
	bne	t0, zero, beq_else.18697	
	fispos	t0, f1	! block 32
	bne	t0, zero, beq_else.18699	
	la	tmp, l.12877	
	flw	f0, 0(tmp)	! block 34
	jal	zero, beq_cont.18700	
beq_else.18699:
	la	tmp, l.12792	
	flw	f0, 0(tmp)	! block 35
beq_cont.18700:
	jal	zero, beq_cont.18698	
beq_else.18697:
	la	tmp, l.12832	
	flw	f0, 0(tmp)	! block 33
beq_cont.18698:
	fsqr	f1, f1	! block 37
	finv	f1, f1	! block 37
	fmul	f0, f0, f1	! block 37
	jal	zero, beq_cont.18696	
beq_else.18695:
	la	tmp, l.12832	
	flw	f0, 0(tmp)	! block 31
beq_cont.18696:
	fsw	f0, 8(s0)	! block 38
	jal	zero, beq_cont.18682	
beq_else.18681:
	li	t0, 2	! block 11
	bne	s2, t0, beq_else.18701	
	xori	a1, s9, 1	! block 39
	mv	a0, s0	! block 39
	subi	sp, sp, 64	! block 39
	sw	ra, 0(sp)	! block 39
	jal	ra, vecunit_sgn.2559	! block 39
	lw	ra, 0(sp)	! block 39
	addi	sp, sp, 64	! block 39
	jal	zero, beq_cont.18702	
beq_else.18701:
beq_cont.18702:
beq_cont.18682:
	bne	s3, zero, beq_else.18703	
	jal	zero, beq_cont.18704	
beq_else.18703:
	lw	a6, -48(sp)	! block 44
	mv	a0, s0	! block 44
	mv	a1, s5	! block 44
	subi	sp, sp, 64	! block 44
	sw	ra, 0(sp)	! block 44
	lw	tmp, 0(a6)	! block 44
	jalr	ra, tmp, 0	! block 44
	lw	ra, 0(sp)	! block 44
	addi	sp, sp, 64	! block 44
beq_cont.18704:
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
	bne	s7, a1, beq_else.18705	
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
beq_else.18705:
	addi	s0, s6, 1	! block 3
	read_int	s4	! block 3
	li	a1, -1	! block 3
	bne	s4, a1, beq_else.18706	
	addi	a0, s0, 1	! block 4
	subi	sp, sp, 40	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, min_caml_create_array	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 40	! block 4
	jal	zero, beq_cont.18707	
beq_else.18706:
	addi	s2, s0, 1	! block 5
	read_int	s3	! block 5
	li	a1, -1	! block 5
	bne	s3, a1, beq_else.18708	
	addi	a0, s2, 1	! block 6
	subi	sp, sp, 40	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, min_caml_create_array	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 40	! block 6
	jal	zero, beq_cont.18709	
beq_else.18708:
	addi	s1, s2, 1	! block 7
	read_int	s5	! block 7
	li	a1, -1	! block 7
	bne	s5, a1, beq_else.18710	
	addi	a0, s1, 1	! block 8
	subi	sp, sp, 40	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 40	! block 8
	jal	zero, beq_cont.18711	
beq_else.18710:
	addi	a0, s1, 1	! block 9
	subi	sp, sp, 40	! block 9
	sw	ra, 0(sp)	! block 9
	jal	ra, read_net_item.2670	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 40	! block 9
	slli	t0, s1, 2	! block 9
	add	t0, a0, t0	! block 9
	sw	s5, 0(t0)	! block 9
beq_cont.18711:
	slli	t0, s2, 2	! block 10
	add	t0, a0, t0	! block 10
	sw	s3, 0(t0)	! block 10
beq_cont.18709:
	slli	t0, s0, 2	! block 11
	add	t0, a0, t0	! block 11
	sw	s4, 0(t0)	! block 11
beq_cont.18707:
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
	read_int	s1	! block 1
	li	a1, -1	! block 1
	bne	s1, a1, beq_else.18712	
	li	a0, 1	! block 2
	subi	sp, sp, 24	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, min_caml_create_array	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 24	! block 2
	mv	s4, a0	! block 2
	jal	zero, beq_cont.18713	
beq_else.18712:
	read_int	s0	! block 3
	li	a1, -1	! block 3
	bne	s0, a1, beq_else.18714	
	li	a0, 2	! block 4
	subi	sp, sp, 24	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, min_caml_create_array	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 24	! block 4
	jal	zero, beq_cont.18715	
beq_else.18714:
	read_int	s2	! block 5
	li	a1, -1	! block 5
	bne	s2, a1, beq_else.18716	
	li	a0, 3	! block 6
	subi	sp, sp, 24	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, min_caml_create_array	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 24	! block 6
	jal	zero, beq_cont.18717	
beq_else.18716:
	li	a0, 3	! block 7
	subi	sp, sp, 24	! block 7
	sw	ra, 0(sp)	! block 7
	jal	ra, read_net_item.2670	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 24	! block 7
	sw	s2, 8(a0)	! block 7
beq_cont.18717:
	sw	s0, 4(a0)	! block 8
beq_cont.18715:
	sw	s1, 0(a0)	! block 9
	mv	s4, a0	! block 9
beq_cont.18713:
	lw	t0, 0(s4)	! block 10
	li	t1, -1	! block 10
	bne	t0, t1, beq_else.18718	
	addi	a0, s3, 1	! block 11
	mv	a1, s4	! block 11
	lw	s0, -4(sp)	! block 11
	lw	s1, -8(sp)	! block 11
	lw	s2, -12(sp)	! block 11
	lw	s3, -16(sp)	! block 11
	lw	s4, -20(sp)	! block 11
	jal	zero, min_caml_create_array	! block 11
beq_else.18718:
	addi	s0, s3, 1	! block 12
	read_int	s1	! block 12
	li	a1, -1	! block 12
	bne	s1, a1, beq_else.18719	
	li	a0, 1	! block 13
	subi	sp, sp, 24	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 24	! block 13
	mv	s1, a0	! block 13
	jal	zero, beq_cont.18720	
beq_else.18719:
	read_int	s2	! block 14
	li	a1, -1	! block 14
	bne	s2, a1, beq_else.18721	
	li	a0, 2	! block 15
	subi	sp, sp, 24	! block 15
	sw	ra, 0(sp)	! block 15
	jal	ra, min_caml_create_array	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 24	! block 15
	jal	zero, beq_cont.18722	
beq_else.18721:
	li	a0, 2	! block 16
	subi	sp, sp, 24	! block 16
	sw	ra, 0(sp)	! block 16
	jal	ra, read_net_item.2670	! block 16
	lw	ra, 0(sp)	! block 16
	addi	sp, sp, 24	! block 16
	sw	s2, 4(a0)	! block 16
beq_cont.18722:
	sw	s1, 0(a0)	! block 17
	mv	s1, a0	! block 17
beq_cont.18720:
	lw	t0, 0(s1)	! block 18
	li	t1, -1	! block 18
	bne	t0, t1, beq_else.18723	
	addi	a0, s0, 1	! block 19
	mv	a1, s1	! block 19
	subi	sp, sp, 24	! block 19
	sw	ra, 0(sp)	! block 19
	jal	ra, min_caml_create_array	! block 19
	lw	ra, 0(sp)	! block 19
	addi	sp, sp, 24	! block 19
	jal	zero, beq_cont.18724	
beq_else.18723:
	addi	a0, s0, 1	! block 20
	subi	sp, sp, 24	! block 20
	sw	ra, 0(sp)	! block 20
	jal	ra, read_or_network.2672	! block 20
	lw	ra, 0(sp)	! block 20
	addi	sp, sp, 24	! block 20
	slli	t0, s0, 2	! block 20
	add	t0, a0, t0	! block 20
	sw	s1, 0(t0)	! block 20
beq_cont.18724:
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
	bne	t0, zero, beq_else.18725	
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
	bne	t3, zero, beq_else.18726	
	fneg	f0, f0	! block 4
	jal	zero, beq_cont.18727	
beq_else.18726:
beq_cont.18727:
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
	bne	t0, zero, beq_else.18728	
	li	a0, 0	! block 7
	ret
beq_else.18728:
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
	bne	t0, zero, beq_else.18729	
	li	a0, 0	! block 9
	ret
beq_else.18729:
	fsw	f2, 0(t1)	! block 10
	li	a0, 1	! block 10
	ret
beq_else.18725:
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
	bne	t0, zero, beq_else.18730	
	li	a0, 0	! block 2
	ret
beq_else.18730:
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
	bne	t0, zero, beq_else.18731	
	fmv	f8, f0	! block 2
	ret
beq_else.18731:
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
	bne	t0, zero, beq_else.18732	
	fmv	f8, f0	! block 2
	ret
beq_else.18732:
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
	sw	s1, -8(sp)	! block 1
	fsw	f20, -12(sp)	! block 1
	mv	s1, a0	! block 1
	mv	s0, a1	! block 1
	fsw	f8, -16(sp)	! block 1
	fsw	f9, -20(sp)	! block 1
	fsw	f10, -24(sp)	! block 1
	lw	t0, 4(a6)	! block 1
	sw	t0, -28(sp)	! block 1
	flw	f8, 0(s0)	! block 1
	flw	f9, 4(s0)	! block 1
	flw	f10, 8(s0)	! block 1
	mv	a0, s1	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, quadratic.2699	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	fmv	f20, f8	! block 1
	fiszero	t0, f20	! block 1
	bne	t0, zero, beq_else.18733	
	flw	f8, 0(s0)	! block 2
	flw	f9, 4(s0)	! block 2
	flw	f10, 8(s0)	! block 2
	mv	a0, s1	! block 2
	flw	f11, -16(sp)	! block 2
	flw	f12, -20(sp)	! block 2
	flw	f13, -24(sp)	! block 2
	subi	sp, sp, 32	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, bilinear.2704	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 32	! block 2
	fsw	f8, -32(sp)	! block 2
	mv	a0, s1	! block 2
	flw	f8, -16(sp)	! block 2
	flw	f9, -20(sp)	! block 2
	flw	f10, -24(sp)	! block 2
	subi	sp, sp, 40	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, quadratic.2699	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 40	! block 2
	lw	t1, 4(s1)	! block 2
	li	t0, 3	! block 2
	bne	t1, t0, beq_else.18734	
	la	tmp, l.12792	
	flw	f0, 0(tmp)	! block 4
	fsub	f8, f8, f0	! block 4
	jal	zero, beq_cont.18735	
beq_else.18734:
beq_cont.18735:
	flw	f0, -32(sp)	! block 6
	fsqr	f0, f0	! block 6
	fmul	f1, f20, f8	! block 6
	fsub	f0, f0, f1	! block 6
	fispos	t0, f0	! block 6
	bne	t0, zero, beq_else.18736	
	lw	s0, -4(sp)	! block 7
	lw	s1, -8(sp)	! block 7
	flw	f20, -12(sp)	! block 7
	li	a0, 0	! block 7
	ret
beq_else.18736:
	fsqrt	f0, f0	! block 8
	lw	t0, 24(s1)	! block 8
	bne	t0, zero, beq_else.18737	
	fneg	f0, f0	! block 9
	jal	zero, beq_cont.18738	
beq_else.18737:
beq_cont.18738:
	flw	f1, -32(sp)	! block 11
	fsub	f0, f0, f1	! block 11
	finv	f1, f20	! block 11
	fmul	f0, f0, f1	! block 11
	lw	t0, -28(sp)	! block 11
	fsw	f0, 0(t0)	! block 11
	lw	s0, -4(sp)	! block 11
	lw	s1, -8(sp)	! block 11
	flw	f20, -12(sp)	! block 11
	li	a0, 1	! block 11
	ret
beq_else.18733:
	lw	s0, -4(sp)	! block 3
	lw	s1, -8(sp)	! block 3
	flw	f20, -12(sp)	! block 3
	li	a0, 0	! block 3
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
	bne	t0, zero, beq_else.18739	
	li	t0, 0	! block 2
	jal	zero, beq_cont.18740	
beq_else.18739:
	flw	f0, 8(a1)	! block 3
	fmul	f0, f0, f2	! block 3
	fadd	f0, f0, f10	! block 3
	fabs	f1, f0	! block 3
	lw	t0, 16(a0)	! block 3
	flw	f0, 8(t0)	! block 3
	fless	t0, f1, f0	! block 3
	bne	t0, zero, beq_else.18741	
	li	t0, 0	! block 4
	jal	zero, beq_cont.18742	
beq_else.18741:
	flw	f0, 4(a2)	! block 5
	fiszero	t0, f0	! block 5
	xori	t0, t0, 1	! block 5
beq_cont.18742:
beq_cont.18740:
	bne	t0, zero, beq_else.18743	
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
	bne	t0, zero, beq_else.18744	
	li	t0, 0	! block 10
	jal	zero, beq_cont.18745	
beq_else.18744:
	flw	f0, 8(a1)	! block 11
	fmul	f0, f0, f2	! block 11
	fadd	f0, f0, f10	! block 11
	fabs	f1, f0	! block 11
	lw	t0, 16(a0)	! block 11
	flw	f0, 8(t0)	! block 11
	fless	t0, f1, f0	! block 11
	bne	t0, zero, beq_else.18746	
	li	t0, 0	! block 12
	jal	zero, beq_cont.18747	
beq_else.18746:
	flw	f0, 12(a2)	! block 13
	fiszero	t0, f0	! block 13
	xori	t0, t0, 1	! block 13
beq_cont.18747:
beq_cont.18745:
	bne	t0, zero, beq_else.18748	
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
	bne	t0, zero, beq_else.18749	
	li	t0, 0	! block 18
	jal	zero, beq_cont.18750	
beq_else.18749:
	flw	f0, 4(a1)	! block 19
	fmul	f0, f0, f2	! block 19
	fadd	f0, f0, f9	! block 19
	fabs	f1, f0	! block 19
	lw	t0, 16(a0)	! block 19
	flw	f0, 4(t0)	! block 19
	fless	t0, f1, f0	! block 19
	bne	t0, zero, beq_else.18751	
	li	t0, 0	! block 20
	jal	zero, beq_cont.18752	
beq_else.18751:
	flw	f0, 20(a2)	! block 21
	fiszero	t0, f0	! block 21
	xori	t0, t0, 1	! block 21
beq_cont.18752:
beq_cont.18750:
	bne	t0, zero, beq_else.18753	
	li	a0, 0	! block 24
	ret
beq_else.18753:
	fsw	f2, 0(t1)	! block 25
	li	a0, 3	! block 25
	ret
beq_else.18748:
	fsw	f2, 0(t1)	! block 17
	li	a0, 2	! block 17
	ret
beq_else.18743:
	fsw	f2, 0(t1)	! block 9
	li	a0, 1	! block 9
	ret
solver_second_fast.2735:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	fsw	f20, -12(sp)	! block 1
	mv	s1, a0	! block 1
	mv	s0, a1	! block 1
	lw	t0, 4(a6)	! block 1
	sw	t0, -16(sp)	! block 1
	flw	f0, 0(s0)	! block 1
	fsw	f0, -20(sp)	! block 1
	flw	f0, -20(sp)	! block 1
	fiszero	t0, f0	! block 1
	bne	t0, zero, beq_else.18754	
	flw	f0, 4(s0)	! block 2
	fmul	f0, f0, f8	! block 2
	flw	f1, 8(s0)	! block 2
	fmul	f1, f1, f9	! block 2
	fadd	f0, f0, f1	! block 2
	flw	f1, 12(s0)	! block 2
	fmul	f1, f1, f10	! block 2
	fadd	f20, f0, f1	! block 2
	mv	a0, s1	! block 2
	subi	sp, sp, 24	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, quadratic.2699	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 24	! block 2
	lw	t1, 4(s1)	! block 2
	li	t0, 3	! block 2
	bne	t1, t0, beq_else.18755	
	la	tmp, l.12792	
	flw	f0, 0(tmp)	! block 4
	fsub	f8, f8, f0	! block 4
	jal	zero, beq_cont.18756	
beq_else.18755:
beq_cont.18756:
	fsqr	f1, f20	! block 6
	flw	f0, -20(sp)	! block 6
	fmul	f0, f0, f8	! block 6
	fsub	f0, f1, f0	! block 6
	fispos	t0, f0	! block 6
	bne	t0, zero, beq_else.18757	
	lw	s0, -4(sp)	! block 7
	lw	s1, -8(sp)	! block 7
	flw	f20, -12(sp)	! block 7
	li	a0, 0	! block 7
	ret
beq_else.18757:
	lw	t0, 24(s1)	! block 8
	bne	t0, zero, beq_else.18758	
	fsqrt	f0, f0	! block 9
	fsub	f0, f20, f0	! block 9
	flw	f1, 16(s0)	! block 9
	fmul	f0, f0, f1	! block 9
	lw	t0, -16(sp)	! block 9
	fsw	f0, 0(t0)	! block 9
	jal	zero, beq_cont.18759	
beq_else.18758:
	fsqrt	f0, f0	! block 10
	fadd	f0, f0, f20	! block 10
	flw	f1, 16(s0)	! block 10
	fmul	f0, f0, f1	! block 10
	lw	t0, -16(sp)	! block 10
	fsw	f0, 0(t0)	! block 10
beq_cont.18759:
	lw	s0, -4(sp)	! block 11
	lw	s1, -8(sp)	! block 11
	flw	f20, -12(sp)	! block 11
	li	a0, 1	! block 11
	ret
beq_else.18754:
	lw	s0, -4(sp)	! block 3
	lw	s1, -8(sp)	! block 3
	flw	f20, -12(sp)	! block 3
	li	a0, 0	! block 3
	ret
solver_second_fast2.2752:
	lw	t1, 4(a6)	! block 1
	flw	f3, 0(a1)	! block 1
	fiszero	t0, f3	! block 1
	bne	t0, zero, beq_else.18760	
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
	bne	t0, zero, beq_else.18761	
	li	a0, 0	! block 4
	ret
beq_else.18761:
	lw	t0, 24(a0)	! block 5
	bne	t0, zero, beq_else.18762	
	fsqrt	f0, f0	! block 6
	fsub	f1, f2, f0	! block 6
	flw	f0, 16(a1)	! block 6
	fmul	f0, f1, f0	! block 6
	fsw	f0, 0(t1)	! block 6
	jal	zero, beq_cont.18763	
beq_else.18762:
	fsqrt	f0, f0	! block 7
	fadd	f1, f0, f2	! block 7
	flw	f0, 16(a1)	! block 7
	fmul	f0, f1, f0	! block 7
	fsw	f0, 0(t1)	! block 7
beq_cont.18763:
	li	a0, 1	! block 8
	ret
beq_else.18760:
	li	a0, 0	! block 3
	ret
setup_rect_table.2762:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	mv	s1, a0	! block 1
	mv	s0, a1	! block 1
	li	a0, 6	! block 1
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	flw	f0, 0(s1)	! block 1
	fiszero	t0, f0	! block 1
	bne	t0, zero, beq_else.18764	
	lw	t1, 24(s0)	! block 2
	flw	f0, 0(s1)	! block 2
	fisneg	t0, f0	! block 2
	xor	t0, t1, t0	! block 2
	lw	t1, 16(s0)	! block 2
	flw	f0, 0(t1)	! block 2
	bne	t0, zero, beq_else.18766	
	fneg	f0, f0	! block 4
	jal	zero, beq_cont.18767	
beq_else.18766:
beq_cont.18767:
	fsw	f0, 0(a0)	! block 6
	la	tmp, l.12792	
	flw	f0, 0(tmp)	! block 6
	flw	f1, 0(s1)	! block 6
	finv	f1, f1	! block 6
	fmul	f0, f0, f1	! block 6
	fsw	f0, 4(a0)	! block 6
	jal	zero, beq_cont.18765	
beq_else.18764:
	la	tmp, l.12832	
	flw	f0, 0(tmp)	! block 3
	fsw	f0, 4(a0)	! block 3
beq_cont.18765:
	flw	f0, 4(s1)	! block 7
	fiszero	t0, f0	! block 7
	bne	t0, zero, beq_else.18768	
	lw	t1, 24(s0)	! block 8
	flw	f0, 4(s1)	! block 8
	fisneg	t0, f0	! block 8
	xor	t0, t1, t0	! block 8
	lw	t1, 16(s0)	! block 8
	flw	f0, 4(t1)	! block 8
	bne	t0, zero, beq_else.18770	
	fneg	f0, f0	! block 10
	jal	zero, beq_cont.18771	
beq_else.18770:
beq_cont.18771:
	fsw	f0, 8(a0)	! block 12
	la	tmp, l.12792	
	flw	f0, 0(tmp)	! block 12
	flw	f1, 4(s1)	! block 12
	finv	f1, f1	! block 12
	fmul	f0, f0, f1	! block 12
	fsw	f0, 12(a0)	! block 12
	jal	zero, beq_cont.18769	
beq_else.18768:
	la	tmp, l.12832	
	flw	f0, 0(tmp)	! block 9
	fsw	f0, 12(a0)	! block 9
beq_cont.18769:
	flw	f0, 8(s1)	! block 13
	fiszero	t0, f0	! block 13
	bne	t0, zero, beq_else.18772	
	lw	t1, 24(s0)	! block 14
	flw	f0, 8(s1)	! block 14
	fisneg	t0, f0	! block 14
	xor	t0, t1, t0	! block 14
	lw	t1, 16(s0)	! block 14
	flw	f0, 8(t1)	! block 14
	bne	t0, zero, beq_else.18774	
	fneg	f0, f0	! block 16
	jal	zero, beq_cont.18775	
beq_else.18774:
beq_cont.18775:
	fsw	f0, 16(a0)	! block 18
	la	tmp, l.12792	
	flw	f0, 0(tmp)	! block 18
	flw	f1, 8(s1)	! block 18
	finv	f1, f1	! block 18
	fmul	f0, f0, f1	! block 18
	fsw	f0, 20(a0)	! block 18
	jal	zero, beq_cont.18773	
beq_else.18772:
	la	tmp, l.12832	
	flw	f0, 0(tmp)	! block 15
	fsw	f0, 20(a0)	! block 15
beq_cont.18773:
	lw	s0, -4(sp)	! block 19
	lw	s1, -8(sp)	! block 19
	ret
setup_surface_table.2765:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	mv	s1, a0	! block 1
	mv	s0, a1	! block 1
	li	a0, 4	! block 1
	la	tmp, l.12832	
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
	bne	t0, zero, beq_else.18776	
	la	tmp, l.12832	
	flw	f0, 0(tmp)	! block 2
	fsw	f0, 0(a0)	! block 2
	jal	zero, beq_cont.18777	
beq_else.18776:
	la	tmp, l.12877	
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
beq_cont.18777:
	lw	s0, -4(sp)	! block 4
	lw	s1, -8(sp)	! block 4
	ret
setup_second_table.2768:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	mv	s1, a0	! block 1
	mv	s0, a1	! block 1
	li	a0, 5	! block 1
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	sw	a0, -12(sp)	! block 1
	flw	f8, 0(s1)	! block 1
	flw	f9, 4(s1)	! block 1
	flw	f10, 8(s1)	! block 1
	mv	a0, s0	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, quadratic.2699	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	flw	f0, 0(s1)	! block 1
	lw	t0, 16(s0)	! block 1
	flw	f1, 0(t0)	! block 1
	fmul	f0, f0, f1	! block 1
	fneg	f5, f0	! block 1
	flw	f0, 4(s1)	! block 1
	lw	t0, 16(s0)	! block 1
	flw	f1, 4(t0)	! block 1
	fmul	f0, f0, f1	! block 1
	fneg	f3, f0	! block 1
	flw	f0, 8(s1)	! block 1
	lw	t0, 16(s0)	! block 1
	flw	f1, 8(t0)	! block 1
	fmul	f0, f0, f1	! block 1
	fneg	f4, f0	! block 1
	lw	t0, -12(sp)	! block 1
	fsw	f8, 0(t0)	! block 1
	lw	t0, 12(s0)	! block 1
	bne	t0, zero, beq_else.18778	
	lw	t0, -12(sp)	! block 2
	fsw	f5, 4(t0)	! block 2
	lw	t0, -12(sp)	! block 2
	fsw	f3, 8(t0)	! block 2
	lw	t0, -12(sp)	! block 2
	fsw	f4, 12(t0)	! block 2
	jal	zero, beq_cont.18779	
beq_else.18778:
	flw	f0, 8(s1)	! block 3
	lw	t0, 36(s0)	! block 3
	flw	f1, 4(t0)	! block 3
	fmul	f0, f0, f1	! block 3
	flw	f1, 4(s1)	! block 3
	lw	t0, 36(s0)	! block 3
	flw	f2, 8(t0)	! block 3
	fmul	f1, f1, f2	! block 3
	fadd	f0, f0, f1	! block 3
	fhalf	f0, f0	! block 3
	fsub	f0, f5, f0	! block 3
	lw	t0, -12(sp)	! block 3
	fsw	f0, 4(t0)	! block 3
	flw	f0, 8(s1)	! block 3
	lw	t0, 36(s0)	! block 3
	flw	f1, 0(t0)	! block 3
	fmul	f0, f0, f1	! block 3
	flw	f1, 0(s1)	! block 3
	lw	t0, 36(s0)	! block 3
	flw	f2, 8(t0)	! block 3
	fmul	f1, f1, f2	! block 3
	fadd	f0, f0, f1	! block 3
	fhalf	f0, f0	! block 3
	fsub	f0, f3, f0	! block 3
	lw	t0, -12(sp)	! block 3
	fsw	f0, 8(t0)	! block 3
	flw	f0, 4(s1)	! block 3
	lw	t0, 36(s0)	! block 3
	flw	f1, 0(t0)	! block 3
	fmul	f0, f0, f1	! block 3
	flw	f1, 0(s1)	! block 3
	lw	t0, 36(s0)	! block 3
	flw	f2, 4(t0)	! block 3
	fmul	f1, f1, f2	! block 3
	fadd	f0, f0, f1	! block 3
	fhalf	f0, f0	! block 3
	fsub	f0, f4, f0	! block 3
	lw	t0, -12(sp)	! block 3
	fsw	f0, 12(t0)	! block 3
beq_cont.18779:
	fiszero	t0, f8	! block 4
	bne	t0, zero, beq_else.18780	
	la	tmp, l.12792	
	flw	f0, 0(tmp)	! block 5
	finv	f1, f8	! block 5
	fmul	f0, f0, f1	! block 5
	lw	t0, -12(sp)	! block 5
	fsw	f0, 16(t0)	! block 5
	jal	zero, beq_cont.18781	
beq_else.18780:
beq_cont.18781:
	lw	s0, -4(sp)	! block 7
	lw	s1, -8(sp)	! block 7
	lw	a0, -12(sp)	! block 7
	ret
setup_startp_constants.2776:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	sw	s3, -16(sp)	! block 1
	sw	s4, -20(sp)	! block 1
	lw	s4, 4(a6)	! block 1
	mv	s1, a0	! block 1
	mv	s0, a1	! block 1
loop.13372:
	blt	s0, zero, bge_else.18782	
	slli	t0, s0, 2	! block 3
	add	t0, s4, t0	! block 3
	lw	a0, 0(t0)	! block 3
	lw	s2, 40(a0)	! block 3
	lw	s3, 4(a0)	! block 3
	flw	f0, 0(s1)	! block 3
	lw	t0, 20(a0)	! block 3
	flw	f1, 0(t0)	! block 3
	fsub	f0, f0, f1	! block 3
	fsw	f0, 0(s2)	! block 3
	flw	f0, 4(s1)	! block 3
	lw	t0, 20(a0)	! block 3
	flw	f1, 4(t0)	! block 3
	fsub	f0, f0, f1	! block 3
	fsw	f0, 4(s2)	! block 3
	flw	f0, 8(s1)	! block 3
	lw	t0, 20(a0)	! block 3
	flw	f1, 8(t0)	! block 3
	fsub	f0, f0, f1	! block 3
	fsw	f0, 8(s2)	! block 3
	li	t0, 2	! block 3
	bne	s3, t0, beq_else.18783	
	lw	t0, 16(a0)	! block 5
	flw	f0, 0(s2)	! block 5
	flw	f1, 4(s2)	! block 5
	flw	f2, 8(s2)	! block 5
	flw	f3, 0(t0)	! block 5
	fmul	f0, f0, f3	! block 5
	flw	f3, 4(t0)	! block 5
	fmul	f1, f1, f3	! block 5
	fadd	f0, f0, f1	! block 5
	flw	f1, 8(t0)	! block 5
	fmul	f1, f2, f1	! block 5
	fadd	f0, f0, f1	! block 5
	fsw	f0, 12(s2)	! block 5
	jal	zero, beq_cont.18784	
beq_else.18783:
	blt	t0, s3, bge_else.18785	
	jal	zero, bge_cont.18786	
bge_else.18785:
	flw	f8, 0(s2)	! block 8
	flw	f9, 4(s2)	! block 8
	flw	f10, 8(s2)	! block 8
	subi	sp, sp, 24	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, quadratic.2699	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 24	! block 8
	li	t0, 3	! block 8
	bne	s3, t0, beq_else.18787	
	la	tmp, l.12792	
	flw	f0, 0(tmp)	! block 9
	fsub	f8, f8, f0	! block 9
	jal	zero, beq_cont.18788	
beq_else.18787:
beq_cont.18788:
	fsw	f8, 12(s2)	! block 11
bge_cont.18786:
beq_cont.18784:
	subi	t0, s0, 1	! block 13
	mv	t1, s1	! block 13
	mv	s1, t1	! block 13
	mv	s0, t0	! block 13
	beq zero, zero, 	loop.13372
bge_else.18782:
	lw	s0, -4(sp)	! block 4
	lw	s1, -8(sp)	! block 4
	lw	s2, -12(sp)	! block 4
	lw	s3, -16(sp)	! block 4
	lw	s4, -20(sp)	! block 4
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
	bne	t2, t1, beq_else.18789	
	fabs	f0, f8	! block 2
	lw	t0, 16(s0)	! block 2
	flw	f1, 0(t0)	! block 2
	fless	t0, f0, f1	! block 2
	bne	t0, zero, beq_else.18790	
	li	t0, 0	! block 4
	jal	zero, beq_cont.18791	
beq_else.18790:
	fabs	f0, f9	! block 5
	lw	t0, 16(s0)	! block 5
	flw	f1, 4(t0)	! block 5
	fless	t0, f0, f1	! block 5
	bne	t0, zero, beq_else.18792	
	li	t0, 0	! block 6
	jal	zero, beq_cont.18793	
beq_else.18792:
	fabs	f0, f10	! block 7
	lw	t0, 16(s0)	! block 7
	flw	f1, 8(t0)	! block 7
	fless	t0, f0, f1	! block 7
beq_cont.18793:
beq_cont.18791:
	bne	t0, zero, beq_else.18794	
	lw	t0, 24(s0)	! block 10
	lw	s0, -4(sp)	! block 10
	xori	a0, t0, 1	! block 10
	ret
beq_else.18794:
	lw	a0, 24(s0)	! block 11
	lw	s0, -4(sp)	! block 11
	ret
beq_else.18789:
	bne	t2, t0, beq_else.18795	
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
beq_else.18795:
	mv	a0, s0	! block 13
	subi	sp, sp, 8	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, quadratic.2699	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 8	! block 13
	lw	t1, 4(s0)	! block 13
	li	t0, 3	! block 13
	bne	t1, t0, beq_else.18796	
	la	tmp, l.12792	
	flw	f0, 0(tmp)	! block 14
	fsub	f8, f8, f0	! block 14
	jal	zero, beq_cont.18797	
beq_else.18796:
beq_cont.18797:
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
loop.13413:
	slli	t0, s2, 2	! block 2
	add	t0, s0, t0	! block 2
	lw	s1, 0(t0)	! block 2
	li	t0, -1	! block 2
	bne	s1, t0, beq_else.18798	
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
beq_else.18798:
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
	bne	t0, t1, beq_else.18799	
	lw	a6, -52(sp)	! block 5
	lw	a1, -44(sp)	! block 5
	subi	sp, sp, 64	! block 5
	sw	ra, 0(sp)	! block 5
	lw	tmp, 0(a6)	! block 5
	jalr	ra, tmp, 0	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 64	! block 5
	jal	zero, beq_cont.18800	
beq_else.18799:
	bne	t0, t2, beq_else.18801	
	flw	f0, 0(a2)	! block 7
	fisneg	t0, f0	! block 7
	bne	t0, zero, beq_else.18803	
	li	a0, 0	! block 9
	jal	zero, beq_cont.18804	
beq_else.18803:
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
beq_cont.18804:
	jal	zero, beq_cont.18802	
beq_else.18801:
	lw	a6, -48(sp)	! block 8
	mv	a1, a2	! block 8
	subi	sp, sp, 64	! block 8
	sw	ra, 0(sp)	! block 8
	lw	tmp, 0(a6)	! block 8
	jalr	ra, tmp, 0	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 64	! block 8
beq_cont.18802:
beq_cont.18800:
	lw	t0, -56(sp)	! block 13
	flw	f1, 0(t0)	! block 13
	bne	a0, zero, beq_else.18805	
	li	t0, 0	! block 14
	jal	zero, beq_cont.18806	
beq_else.18805:
	la	tmp, l.13440	
	flw	f0, 0(tmp)	! block 15
	fless	t0, f1, f0	! block 15
beq_cont.18806:
	bne	t0, zero, beq_else.18807	
	slli	t0, s1, 2	! block 17
	add	t0, s5, t0	! block 17
	lw	t0, 0(t0)	! block 17
	lw	t0, 24(t0)	! block 17
	bne	t0, zero, beq_else.18808	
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
beq_else.18808:
	addi	t1, s2, 1	! block 20
	mv	t0, s0	! block 20
	mv	s2, t1	! block 20
	mv	s0, t0	! block 20
	beq zero, zero, 	loop.13413
beq_else.18807:
	la	tmp, l.13441	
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
loop.13448:
	slli	t0, s6, 2	! block 21
	add	t0, s1, t0	! block 21
	lw	t1, 0(t0)	! block 21
	li	t0, -1	! block 21
	bne	t1, t0, beq_else.18809	
	li	t0, 1	! block 22
	jal	zero, beq_cont.18810	
beq_else.18809:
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
	bne	a0, zero, beq_else.18811	
	addi	t1, s6, 1	! block 24
	mv	t0, s1	! block 24
	mv	s6, t1	! block 24
	mv	s1, t0	! block 24
	beq zero, zero, 	loop.13448
	jal	zero, beq_cont.18812	
beq_else.18811:
	li	t0, 0	! block 25
beq_cont.18812:
beq_cont.18810:
	bne	t0, zero, beq_else.18813	
	addi	t1, s2, 1	! block 29
	mv	t0, s0	! block 29
	mv	s2, t1	! block 29
	mv	s0, t0	! block 29
	beq zero, zero, 	loop.13413
beq_else.18813:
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
loop.13465:
	slli	t0, s2, 2	! block 2
	add	t0, s5, t0	! block 2
	lw	s0, 0(t0)	! block 2
	lw	t3, 0(s0)	! block 2
	li	t0, -1	! block 2
	bne	t3, t0, beq_else.18814	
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
beq_else.18814:
	li	t0, 99	! block 4
	bne	t3, t0, beq_else.18815	
	li	t0, 1	! block 5
	jal	zero, beq_cont.18816	
beq_else.18815:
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
	bne	t0, t1, beq_else.18817	
	lw	a6, -52(sp)	! block 7
	lw	a1, -44(sp)	! block 7
	subi	sp, sp, 64	! block 7
	sw	ra, 0(sp)	! block 7
	lw	tmp, 0(a6)	! block 7
	jalr	ra, tmp, 0	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 64	! block 7
	jal	zero, beq_cont.18818	
beq_else.18817:
	bne	t0, t2, beq_else.18819	
	flw	f0, 0(a2)	! block 9
	fisneg	t0, f0	! block 9
	bne	t0, zero, beq_else.18821	
	li	a0, 0	! block 11
	jal	zero, beq_cont.18822	
beq_else.18821:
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
beq_cont.18822:
	jal	zero, beq_cont.18820	
beq_else.18819:
	lw	a6, -48(sp)	! block 10
	mv	a1, a2	! block 10
	subi	sp, sp, 64	! block 10
	sw	ra, 0(sp)	! block 10
	lw	tmp, 0(a6)	! block 10
	jalr	ra, tmp, 0	! block 10
	lw	ra, 0(sp)	! block 10
	addi	sp, sp, 64	! block 10
beq_cont.18820:
beq_cont.18818:
	bne	a0, zero, beq_else.18823	
	li	t0, 0	! block 16
	jal	zero, beq_cont.18824	
beq_else.18823:
	flw	f0, 0(s6)	! block 17
	la	tmp, l.13493	
	flw	f1, 0(tmp)	! block 17
	fless	t0, f0, f1	! block 17
	li	s7, 0	! block 17
	bne	t0, zero, beq_else.18825	
	li	t0, 0	! block 18
	jal	zero, beq_cont.18826	
beq_else.18825:
	li	s3, 1	! block 19
	mv	s4, s0	! block 19
loop.13494:
	slli	t0, s3, 2	! block 20
	add	t0, s4, t0	! block 20
	lw	t1, 0(t0)	! block 20
	li	t0, -1	! block 20
	bne	t1, t0, beq_else.18827	
	li	t0, 0	! block 21
	jal	zero, beq_cont.18828	
beq_else.18827:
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
	bne	a0, zero, beq_else.18829	
	addi	t1, s3, 1	! block 23
	mv	t0, s4	! block 23
	mv	s3, t1	! block 23
	mv	s4, t0	! block 23
	beq zero, zero, 	loop.13494
	jal	zero, beq_cont.18830	
beq_else.18829:
	li	t0, 1	! block 24
beq_cont.18830:
beq_cont.18828:
	bne	t0, zero, beq_else.18831	
	li	t0, 0	! block 28
	jal	zero, beq_cont.18832	
beq_else.18831:
	li	t0, 1	! block 29
beq_cont.18832:
beq_cont.18826:
beq_cont.18824:
beq_cont.18816:
	li	s3, 0	! block 33
	bne	t0, zero, beq_else.18833	
	addi	t1, s2, 1	! block 34
	mv	t0, s5	! block 34
	mv	s2, t1	! block 34
	mv	s5, t0	! block 34
	beq zero, zero, 	loop.13465
beq_else.18833:
	li	s4, 1	! block 35
loop.13501:
	slli	t0, s4, 2	! block 36
	add	t0, s0, t0	! block 36
	lw	t1, 0(t0)	! block 36
	li	t0, -1	! block 36
	bne	t1, t0, beq_else.18834	
	li	t0, 0	! block 37
	jal	zero, beq_cont.18835	
beq_else.18834:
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
	bne	a0, zero, beq_else.18836	
	addi	t1, s4, 1	! block 39
	mv	t0, s0	! block 39
	mv	s4, t1	! block 39
	mv	s0, t0	! block 39
	beq zero, zero, 	loop.13501
	jal	zero, beq_cont.18837	
beq_else.18836:
	li	t0, 1	! block 40
beq_cont.18837:
beq_cont.18835:
	bne	t0, zero, beq_else.18838	
	addi	t1, s2, 1	! block 44
	mv	t0, s5	! block 44
	mv	s2, t1	! block 44
	mv	s5, t0	! block 44
	beq zero, zero, 	loop.13465
beq_else.18838:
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
loop.13512:
	slli	t0, s2, 2	! block 2
	add	t0, s0, t0	! block 2
	lw	s3, 0(t0)	! block 2
	li	t0, -1	! block 2
	bne	s3, t0, beq_else.18839	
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
beq_else.18839:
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
	bne	t0, a3, beq_else.18840	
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
	bne	a0, zero, beq_else.18842	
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
	bne	a0, zero, beq_else.18844	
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
	bne	a0, zero, beq_else.18846	
	li	s6, 0	! block 11
	jal	zero, beq_cont.18847	
beq_else.18846:
	li	s6, 3	! block 12
beq_cont.18847:
	jal	zero, beq_cont.18845	
beq_else.18844:
	li	s6, 2	! block 10
beq_cont.18845:
	jal	zero, beq_cont.18843	
beq_else.18842:
	li	s6, 1	! block 8
beq_cont.18843:
	jal	zero, beq_cont.18841	
beq_else.18840:
	bne	t0, a4, beq_else.18848	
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
	jal	zero, beq_cont.18849	
beq_else.18848:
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
beq_cont.18849:
beq_cont.18841:
	bne	s6, zero, beq_else.18850	
	slli	t0, s3, 2	! block 20
	add	t0, s9, t0	! block 20
	lw	t0, 0(t0)	! block 20
	lw	t0, 24(t0)	! block 20
	bne	t0, zero, beq_else.18851	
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
beq_else.18851:
	addi	t2, s2, 1	! block 23
	mv	t1, s0	! block 23
	mv	t0, s1	! block 23
	mv	s2, t2	! block 23
	mv	s0, t1	! block 23
	mv	s1, t0	! block 23
	beq zero, zero, 	loop.13512
beq_else.18850:
	lw	t0, -88(sp)	! block 21
	flw	f1, 0(t0)	! block 21
	la	tmp, l.12832	
	flw	f0, 0(tmp)	! block 21
	fless	t0, f0, f1	! block 21
	bne	t0, zero, beq_else.18852	
	jal	zero, beq_cont.18853	
beq_else.18852:
	lw	t0, -76(sp)	! block 25
	flw	f0, 0(t0)	! block 25
	fless	t0, f1, f0	! block 25
	bne	t0, zero, beq_else.18854	
	jal	zero, beq_cont.18855	
beq_else.18854:
	la	tmp, l.13441	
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
loop.13563:
	slli	t0, s4, 2	! block 28
	add	t0, s7, t0	! block 28
	lw	t1, 0(t0)	! block 28
	li	t0, -1	! block 28
	bne	t1, t0, beq_else.18856	
	li	t0, 1	! block 29
	jal	zero, beq_cont.18857	
beq_else.18856:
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
	bne	a0, zero, beq_else.18858	
	addi	t1, s4, 1	! block 31
	mv	t0, s7	! block 31
	mv	s4, t1	! block 31
	mv	s7, t0	! block 31
	beq zero, zero, 	loop.13563
	jal	zero, beq_cont.18859	
beq_else.18858:
	li	t0, 0	! block 32
beq_cont.18859:
beq_cont.18857:
	bne	t0, zero, beq_else.18860	
	jal	zero, beq_cont.18861	
beq_else.18860:
	lw	t0, -76(sp)	! block 37
	fsw	f26, 0(t0)	! block 37
	fsw	f23, 0(s10)	! block 37
	fsw	f24, 4(s10)	! block 37
	fsw	f25, 8(s10)	! block 37
	lw	t0, -96(sp)	! block 37
	sw	s3, 0(t0)	! block 37
	lw	t0, -92(sp)	! block 37
	sw	s6, 0(t0)	! block 37
beq_cont.18861:
beq_cont.18855:
beq_cont.18853:
	addi	t2, s2, 1	! block 40
	mv	t1, s0	! block 40
	mv	t0, s1	! block 40
	mv	s2, t2	! block 40
	mv	s0, t1	! block 40
	mv	s1, t0	! block 40
	beq zero, zero, 	loop.13512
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
loop.13588:
	slli	t0, s9, 2	! block 2
	add	t0, s4, t0	! block 2
	lw	s1, 0(t0)	! block 2
	li	s8, 0	! block 2
	lw	t1, 0(s1)	! block 2
	li	s7, -1	! block 2
	bne	t1, s7, beq_else.18862	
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
beq_else.18862:
	li	t0, 99	! block 4
	bne	t1, t0, beq_else.18863	
	li	s2, 1	! block 5
	mv	s3, s1	! block 5
	mv	s1, s0	! block 5
loop.13643:
	slli	t0, s2, 2	! block 7
	add	t0, s3, t0	! block 7
	lw	t0, 0(t0)	! block 7
	bne	t0, s7, beq_else.18865	
	jal	zero, beq_cont.18866	
beq_else.18865:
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
	beq zero, zero, 	loop.13643
beq_cont.18866:
	jal	zero, beq_cont.18864	
beq_else.18863:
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
	bne	t0, a3, beq_else.18867	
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
	bne	a0, zero, beq_else.18869	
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
	bne	a0, zero, beq_else.18871	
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
	bne	a0, zero, beq_else.18873	
	li	a0, 0	! block 18
	jal	zero, beq_cont.18874	
beq_else.18873:
	li	a0, 3	! block 19
beq_cont.18874:
	jal	zero, beq_cont.18872	
beq_else.18871:
	li	a0, 2	! block 17
beq_cont.18872:
	jal	zero, beq_cont.18870	
beq_else.18869:
	li	a0, 1	! block 15
beq_cont.18870:
	jal	zero, beq_cont.18868	
beq_else.18867:
	bne	t0, a4, beq_else.18875	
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
	jal	zero, beq_cont.18876	
beq_else.18875:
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
beq_cont.18876:
beq_cont.18868:
	bne	a0, zero, beq_else.18877	
	jal	zero, beq_cont.18878	
beq_else.18877:
	lw	t0, -72(sp)	! block 28
	flw	f1, 0(t0)	! block 28
	lw	t0, -60(sp)	! block 28
	flw	f0, 0(t0)	! block 28
	fless	t0, f1, f0	! block 28
	li	s7, 0	! block 28
	bne	t0, zero, beq_else.18879	
	jal	zero, beq_cont.18880	
beq_else.18879:
	li	s2, 1	! block 30
	mv	s3, s0	! block 30
loop.13634:
	slli	t0, s2, 2	! block 31
	add	t0, s1, t0	! block 31
	lw	t1, 0(t0)	! block 31
	li	t0, -1	! block 31
	bne	t1, t0, beq_else.18881	
	jal	zero, beq_cont.18882	
beq_else.18881:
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
	beq zero, zero, 	loop.13634
beq_cont.18882:
beq_cont.18880:
beq_cont.18878:
beq_cont.18864:
	addi	t2, s9, 1	! block 38
	mv	t1, s4	! block 38
	mv	t0, s0	! block 38
	mv	s9, t2	! block 38
	mv	s4, t1	! block 38
	mv	s0, t0	! block 38
	beq zero, zero, 	loop.13588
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
loop.13655:
	lw	s2, 0(s1)	! block 2
	slli	t0, s3, 2	! block 2
	add	t0, s0, t0	! block 2
	lw	s4, 0(t0)	! block 2
	li	t0, -1	! block 2
	bne	s4, t0, beq_else.18883	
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
beq_else.18883:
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
	bne	t3, t1, beq_else.18884	
	lw	a1, 0(s1)	! block 5
	lw	a6, -80(sp)	! block 5
	subi	sp, sp, 96	! block 5
	sw	ra, 0(sp)	! block 5
	lw	tmp, 0(a6)	! block 5
	jalr	ra, tmp, 0	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 96	! block 5
	mv	s6, a0	! block 5
	jal	zero, beq_cont.18885	
beq_else.18884:
	bne	t3, t2, beq_else.18886	
	flw	f0, 0(a2)	! block 7
	fisneg	t1, f0	! block 7
	bne	t1, zero, beq_else.18888	
	li	s6, 0	! block 9
	jal	zero, beq_cont.18889	
beq_else.18888:
	flw	f0, 0(a2)	! block 10
	flw	f1, 12(t0)	! block 10
	fmul	f0, f0, f1	! block 10
	lw	t0, -84(sp)	! block 10
	fsw	f0, 0(t0)	! block 10
	li	s6, 1	! block 10
beq_cont.18889:
	jal	zero, beq_cont.18887	
beq_else.18886:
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
beq_cont.18887:
beq_cont.18885:
	bne	s6, zero, beq_else.18890	
	slli	t0, s4, 2	! block 14
	add	t0, s8, t0	! block 14
	lw	t0, 0(t0)	! block 14
	lw	t0, 24(t0)	! block 14
	bne	t0, zero, beq_else.18891	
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
beq_else.18891:
	addi	t2, s3, 1	! block 17
	mv	t1, s0	! block 17
	mv	t0, s1	! block 17
	mv	s3, t2	! block 17
	mv	s0, t1	! block 17
	mv	s1, t0	! block 17
	beq zero, zero, 	loop.13655
beq_else.18890:
	lw	t0, -84(sp)	! block 15
	flw	f1, 0(t0)	! block 15
	la	tmp, l.12832	
	flw	f0, 0(tmp)	! block 15
	fless	t0, f0, f1	! block 15
	bne	t0, zero, beq_else.18892	
	jal	zero, beq_cont.18893	
beq_else.18892:
	flw	f0, 0(s10)	! block 19
	fless	t0, f1, f0	! block 19
	bne	t0, zero, beq_else.18894	
	jal	zero, beq_cont.18895	
beq_else.18894:
	la	tmp, l.13441	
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
loop.13686:
	slli	t0, s5, 2	! block 22
	add	t0, s2, t0	! block 22
	lw	t1, 0(t0)	! block 22
	li	t0, -1	! block 22
	bne	t1, t0, beq_else.18896	
	li	t0, 1	! block 23
	jal	zero, beq_cont.18897	
beq_else.18896:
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
	bne	a0, zero, beq_else.18898	
	addi	t1, s5, 1	! block 25
	mv	t0, s2	! block 25
	mv	s5, t1	! block 25
	mv	s2, t0	! block 25
	beq zero, zero, 	loop.13686
	jal	zero, beq_cont.18899	
beq_else.18898:
	li	t0, 0	! block 26
beq_cont.18899:
beq_cont.18897:
	bne	t0, zero, beq_else.18900	
	jal	zero, beq_cont.18901	
beq_else.18900:
	fsw	f26, 0(s10)	! block 31
	fsw	f23, 0(s9)	! block 31
	fsw	f24, 4(s9)	! block 31
	fsw	f25, 8(s9)	! block 31
	lw	t0, -92(sp)	! block 31
	sw	s4, 0(t0)	! block 31
	lw	t0, -88(sp)	! block 31
	sw	s6, 0(t0)	! block 31
beq_cont.18901:
beq_cont.18895:
beq_cont.18893:
	addi	t2, s3, 1	! block 34
	mv	t1, s0	! block 34
	mv	t0, s1	! block 34
	mv	s3, t2	! block 34
	mv	s0, t1	! block 34
	mv	s1, t0	! block 34
	beq zero, zero, 	loop.13655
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
loop.13711:
	slli	t0, s3, 2	! block 2
	add	t0, s6, t0	! block 2
	lw	s2, 0(t0)	! block 2
	li	s7, 0	! block 2
	lw	t4, 0(s2)	! block 2
	li	s0, -1	! block 2
	bne	t4, s0, beq_else.18902	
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
beq_else.18902:
	li	t0, 99	! block 4
	bne	t4, t0, beq_else.18903	
	li	s4, 1	! block 5
	mv	s5, s2	! block 5
	mv	s2, s1	! block 5
loop.13746:
	slli	t0, s4, 2	! block 7
	add	t0, s5, t0	! block 7
	lw	t0, 0(t0)	! block 7
	bne	t0, s0, beq_else.18905	
	jal	zero, beq_cont.18906	
beq_else.18905:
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
	beq zero, zero, 	loop.13746
beq_cont.18906:
	jal	zero, beq_cont.18904	
beq_else.18903:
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
	bne	t3, t1, beq_else.18907	
	lw	a1, 0(s1)	! block 12
	lw	a6, -56(sp)	! block 12
	subi	sp, sp, 64	! block 12
	sw	ra, 0(sp)	! block 12
	lw	tmp, 0(a6)	! block 12
	jalr	ra, tmp, 0	! block 12
	lw	ra, 0(sp)	! block 12
	addi	sp, sp, 64	! block 12
	jal	zero, beq_cont.18908	
beq_else.18907:
	bne	t3, t2, beq_else.18909	
	flw	f0, 0(a2)	! block 14
	fisneg	t1, f0	! block 14
	bne	t1, zero, beq_else.18911	
	li	a0, 0	! block 16
	jal	zero, beq_cont.18912	
beq_else.18911:
	flw	f0, 0(a2)	! block 17
	flw	f1, 12(t0)	! block 17
	fmul	f0, f0, f1	! block 17
	fsw	f0, 0(s8)	! block 17
	li	a0, 1	! block 17
beq_cont.18912:
	jal	zero, beq_cont.18910	
beq_else.18909:
	lw	a6, -52(sp)	! block 15
	mv	a1, a2	! block 15
	mv	a2, t0	! block 15
	subi	sp, sp, 64	! block 15
	sw	ra, 0(sp)	! block 15
	lw	tmp, 0(a6)	! block 15
	jalr	ra, tmp, 0	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 64	! block 15
beq_cont.18910:
beq_cont.18908:
	bne	a0, zero, beq_else.18913	
	jal	zero, beq_cont.18914	
beq_else.18913:
	flw	f1, 0(s8)	! block 22
	lw	t0, -48(sp)	! block 22
	flw	f0, 0(t0)	! block 22
	fless	t0, f1, f0	! block 22
	li	s0, 0	! block 22
	bne	t0, zero, beq_else.18915	
	jal	zero, beq_cont.18916	
beq_else.18915:
	li	s4, 1	! block 24
	mv	s5, s1	! block 24
loop.13737:
	slli	t0, s4, 2	! block 25
	add	t0, s2, t0	! block 25
	lw	t1, 0(t0)	! block 25
	li	t0, -1	! block 25
	bne	t1, t0, beq_else.18917	
	jal	zero, beq_cont.18918	
beq_else.18917:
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
	beq zero, zero, 	loop.13737
beq_cont.18918:
beq_cont.18916:
beq_cont.18914:
beq_cont.18904:
	addi	t2, s3, 1	! block 32
	mv	t1, s6	! block 32
	mv	t0, s1	! block 32
	mv	s3, t2	! block 32
	mv	s6, t1	! block 32
	mv	s1, t0	! block 32
	beq zero, zero, 	loop.13711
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
	la	tmp, l.13758	
	flw	f0, 0(tmp)	! block 1
	fsw	f0, 0(s10)	! block 1
	li	t1, 0	! block 1
	sw	t1, -60(sp)	! block 1
	lw	t0, 0(t0)	! block 1
	li	s3, 0	! block 1
	mv	s4, t0	! block 1
	mv	s1, a0	! block 1
loop.13761:
	slli	t0, s3, 2	! block 2
	add	t0, s4, t0	! block 2
	lw	s0, 0(t0)	! block 2
	lw	t4, 0(s0)	! block 2
	li	s2, -1	! block 2
	bne	t4, s2, beq_else.18919	
	jal	zero, beq_cont.18920	
beq_else.18919:
	li	t0, 99	! block 4
	bne	t4, t0, beq_else.18921	
	li	s5, 1	! block 5
	mv	s6, s1	! block 5
loop.13796:
	slli	t0, s5, 2	! block 7
	add	t0, s0, t0	! block 7
	lw	t0, 0(t0)	! block 7
	bne	t0, s2, beq_else.18923	
	jal	zero, beq_cont.18924	
beq_else.18923:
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
	beq zero, zero, 	loop.13796
beq_cont.18924:
	jal	zero, beq_cont.18922	
beq_else.18921:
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
	bne	t3, t1, beq_else.18925	
	lw	a1, 0(s1)	! block 12
	lw	a6, -52(sp)	! block 12
	subi	sp, sp, 64	! block 12
	sw	ra, 0(sp)	! block 12
	lw	tmp, 0(a6)	! block 12
	jalr	ra, tmp, 0	! block 12
	lw	ra, 0(sp)	! block 12
	addi	sp, sp, 64	! block 12
	jal	zero, beq_cont.18926	
beq_else.18925:
	bne	t3, t2, beq_else.18927	
	flw	f0, 0(a2)	! block 14
	fisneg	t1, f0	! block 14
	bne	t1, zero, beq_else.18929	
	li	a0, 0	! block 16
	jal	zero, beq_cont.18930	
beq_else.18929:
	flw	f0, 0(a2)	! block 17
	flw	f1, 12(t0)	! block 17
	fmul	f0, f0, f1	! block 17
	fsw	f0, 0(s7)	! block 17
	li	a0, 1	! block 17
beq_cont.18930:
	jal	zero, beq_cont.18928	
beq_else.18927:
	lw	a6, -48(sp)	! block 15
	mv	a1, a2	! block 15
	mv	a2, t0	! block 15
	subi	sp, sp, 64	! block 15
	sw	ra, 0(sp)	! block 15
	lw	tmp, 0(a6)	! block 15
	jalr	ra, tmp, 0	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 64	! block 15
beq_cont.18928:
beq_cont.18926:
	bne	a0, zero, beq_else.18931	
	jal	zero, beq_cont.18932	
beq_else.18931:
	flw	f1, 0(s7)	! block 22
	flw	f0, 0(s10)	! block 22
	fless	t0, f1, f0	! block 22
	li	s2, 0	! block 22
	bne	t0, zero, beq_else.18933	
	jal	zero, beq_cont.18934	
beq_else.18933:
	li	s5, 1	! block 24
	mv	s6, s1	! block 24
loop.13787:
	slli	t0, s5, 2	! block 25
	add	t0, s0, t0	! block 25
	lw	t1, 0(t0)	! block 25
	li	t0, -1	! block 25
	bne	t1, t0, beq_else.18935	
	jal	zero, beq_cont.18936	
beq_else.18935:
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
	beq zero, zero, 	loop.13787
beq_cont.18936:
beq_cont.18934:
beq_cont.18932:
beq_cont.18922:
	addi	t2, s3, 1	! block 32
	mv	t1, s4	! block 32
	mv	t0, s1	! block 32
	mv	s3, t2	! block 32
	mv	s4, t1	! block 32
	mv	s1, t0	! block 32
	beq zero, zero, 	loop.13761
beq_cont.18920:
	flw	f1, 0(s10)	! block 34
	la	tmp, l.13493	
	flw	f0, 0(tmp)	! block 34
	fless	t0, f0, f1	! block 34
	bne	t0, zero, beq_else.18937	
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
beq_else.18937:
	la	tmp, l.13809	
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
	mv	t0, a0	! block 1
	lw	a0, 8(a6)	! block 1
	lw	t2, 4(a6)	! block 1
	flw	f1, 0(t2)	! block 1
	lw	t1, 20(t0)	! block 1
	flw	f0, 0(t1)	! block 1
	fsub	f5, f1, f0	! block 1
	flw	f1, 4(t2)	! block 1
	lw	t1, 20(t0)	! block 1
	flw	f0, 4(t1)	! block 1
	fsub	f3, f1, f0	! block 1
	flw	f1, 8(t2)	! block 1
	lw	t1, 20(t0)	! block 1
	flw	f0, 8(t1)	! block 1
	fsub	f7, f1, f0	! block 1
	lw	t1, 16(t0)	! block 1
	flw	f0, 0(t1)	! block 1
	fmul	f6, f0, f5	! block 1
	lw	t1, 16(t0)	! block 1
	flw	f0, 4(t1)	! block 1
	fmul	f4, f0, f3	! block 1
	lw	t1, 16(t0)	! block 1
	flw	f0, 8(t1)	! block 1
	fmul	f2, f0, f7	! block 1
	lw	t1, 12(t0)	! block 1
	bne	t1, zero, beq_else.18938	
	fsw	f6, 0(a0)	! block 2
	fsw	f4, 4(a0)	! block 2
	fsw	f2, 8(a0)	! block 2
	jal	zero, beq_cont.18939	
beq_else.18938:
	lw	t1, 36(t0)	! block 3
	flw	f0, 8(t1)	! block 3
	fmul	f1, f0, f3	! block 3
	lw	t1, 36(t0)	! block 3
	flw	f0, 4(t1)	! block 3
	fmul	f0, f0, f7	! block 3
	fadd	f0, f1, f0	! block 3
	fhalf	f0, f0	! block 3
	fadd	f0, f0, f6	! block 3
	fsw	f0, 0(a0)	! block 3
	lw	t1, 36(t0)	! block 3
	flw	f0, 8(t1)	! block 3
	fmul	f1, f0, f5	! block 3
	lw	t1, 36(t0)	! block 3
	flw	f0, 0(t1)	! block 3
	fmul	f0, f0, f7	! block 3
	fadd	f0, f1, f0	! block 3
	fhalf	f0, f0	! block 3
	fadd	f0, f0, f4	! block 3
	fsw	f0, 4(a0)	! block 3
	lw	t1, 36(t0)	! block 3
	flw	f0, 4(t1)	! block 3
	fmul	f1, f0, f5	! block 3
	lw	t1, 36(t0)	! block 3
	flw	f0, 0(t1)	! block 3
	fmul	f0, f0, f3	! block 3
	fadd	f0, f1, f0	! block 3
	fhalf	f0, f0	! block 3
	fadd	f0, f0, f2	! block 3
	fsw	f0, 8(a0)	! block 3
beq_cont.18939:
	lw	a1, 24(t0)	! block 4
	jal	zero, vecunit_sgn.2559	! block 4
get_nvector.2850:
	lw	t0, 12(a6)	! block 1
	lw	t3, 8(a6)	! block 1
	lw	a6, 4(a6)	! block 1
	lw	t2, 4(a0)	! block 1
	li	t1, 1	! block 1
	bne	t2, t1, beq_else.18940	
	lw	t1, 0(t3)	! block 2
	la	tmp, l.12832	
	flw	f0, 0(tmp)	! block 2
	fsw	f0, 0(t0)	! block 2
	fsw	f0, 4(t0)	! block 2
	fsw	f0, 8(t0)	! block 2
	subi	t2, t1, 1	! block 2
	slli	t1, t2, 2	! block 2
	add	t1, a1, t1	! block 2
	flw	f0, 0(t1)	! block 2
	fiszero	t1, f0	! block 2
	bne	t1, zero, beq_else.18941	
	fispos	t1, f0	! block 4
	bne	t1, zero, beq_else.18943	
	la	tmp, l.12877	
	flw	f0, 0(tmp)	! block 6
	jal	zero, beq_cont.18944	
beq_else.18943:
	la	tmp, l.12792	
	flw	f0, 0(tmp)	! block 7
beq_cont.18944:
	jal	zero, beq_cont.18942	
beq_else.18941:
	la	tmp, l.12832	
	flw	f0, 0(tmp)	! block 5
beq_cont.18942:
	fneg	f0, f0	! block 9
	slli	t1, t2, 2	! block 9
	add	t0, t0, t1	! block 9
	fsw	f0, 0(t0)	! block 9
	ret
beq_else.18940:
	li	t1, 2	! block 3
	bne	t2, t1, beq_else.18945	
	lw	t1, 16(a0)	! block 10
	flw	f0, 0(t1)	! block 10
	fneg	f0, f0	! block 10
	fsw	f0, 0(t0)	! block 10
	lw	t1, 16(a0)	! block 10
	flw	f0, 4(t1)	! block 10
	fneg	f0, f0	! block 10
	fsw	f0, 4(t0)	! block 10
	lw	t1, 16(a0)	! block 10
	flw	f0, 8(t1)	! block 10
	fneg	f0, f0	! block 10
	fsw	f0, 8(t0)	! block 10
	ret
beq_else.18945:
	lw	tmp, 0(a6)	! block 11
	jalr	zero, tmp, 0	! block 11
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
	bne	t1, t0, beq_else.18946	
	flw	f0, 0(s1)	! block 2
	lw	t0, 20(s0)	! block 2
	flw	f1, 0(t0)	! block 2
	fsub	f2, f0, f1	! block 2
	la	tmp, l.13919	
	flw	f0, 0(tmp)	! block 2
	fmul	f0, f0, f2	! block 2
	floor	f0, f0	! block 2
	la	tmp, l.13920	
	flw	f1, 0(tmp)	! block 2
	fmul	f0, f0, f1	! block 2
	fsub	f0, f2, f0	! block 2
	la	tmp, l.13885	
	flw	f1, 0(tmp)	! block 2
	fless	t0, f0, f1	! block 2
	flw	f0, 8(s1)	! block 2
	lw	t1, 20(s0)	! block 2
	flw	f1, 8(t1)	! block 2
	fsub	f2, f0, f1	! block 2
	la	tmp, l.13919	
	flw	f0, 0(tmp)	! block 2
	fmul	f0, f0, f2	! block 2
	floor	f0, f0	! block 2
	la	tmp, l.13920	
	flw	f1, 0(tmp)	! block 2
	fmul	f0, f0, f1	! block 2
	fsub	f0, f2, f0	! block 2
	la	tmp, l.13885	
	flw	f1, 0(tmp)	! block 2
	fless	t1, f0, f1	! block 2
	bne	t0, zero, beq_else.18947	
	bne	t1, zero, beq_else.18949	
	la	tmp, l.13877	
	flw	f0, 0(tmp)	! block 6
	jal	zero, beq_cont.18950	
beq_else.18949:
	la	tmp, l.12832	
	flw	f0, 0(tmp)	! block 7
beq_cont.18950:
	jal	zero, beq_cont.18948	
beq_else.18947:
	bne	t1, zero, beq_else.18951	
	la	tmp, l.12832	
	flw	f0, 0(tmp)	! block 9
	jal	zero, beq_cont.18952	
beq_else.18951:
	la	tmp, l.13877	
	flw	f0, 0(tmp)	! block 10
beq_cont.18952:
beq_cont.18948:
	lw	s0, -4(sp)	! block 12
	lw	s1, -8(sp)	! block 12
	lw	t0, -12(sp)	! block 12
	fsw	f0, 4(t0)	! block 12
	ret
beq_else.18946:
	li	t0, 2	! block 3
	bne	t1, t0, beq_else.18953	
	flw	f0, 4(s1)	! block 13
	la	tmp, l.13902	
	flw	f2, 0(tmp)	! block 13
	fmul	f8, f0, f2	! block 13
loop.13903:
	la	tmp, l.12832	
	flw	f0, 0(tmp)	! block 15
	fless	t0, f0, f8	! block 15
	bne	t0, zero, beq_else.18954	
	la	tmp, l.12892	
	flw	f0, 0(tmp)	! block 16
	fadd	f8, f0, f8	! block 16
	beq zero, zero, 	loop.13903
	jal	zero, beq_cont.18955	
beq_else.18954:
	la	tmp, l.12892	
	flw	f0, 0(tmp)	! block 17
	fless	t0, f0, f8	! block 17
	bne	t0, zero, beq_else.18956	
	jal	zero, beq_cont.18957	
beq_else.18956:
	fsub	f8, f8, f0	! block 19
	beq zero, zero, 	loop.13903
beq_cont.18957:
beq_cont.18955:
	fless	t0, f8, f1	! block 22
	bne	t0, zero, beq_else.18958	
	fsub	f8, f8, f1	! block 23
	la	tmp, l.12791	
	flw	f0, 0(tmp)	! block 23
	fless	t0, f8, f0	! block 23
	bne	t0, zero, beq_else.18960	
	fsub	f8, f1, f8	! block 25
	subi	sp, sp, 16	! block 25
	sw	ra, 0(sp)	! block 25
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 25
	lw	ra, 0(sp)	! block 25
	addi	sp, sp, 16	! block 25
	jal	zero, beq_cont.18961	
beq_else.18960:
	subi	sp, sp, 16	! block 26
	sw	ra, 0(sp)	! block 26
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 26
	lw	ra, 0(sp)	! block 26
	addi	sp, sp, 16	! block 26
beq_cont.18961:
	fneg	f8, f8	! block 27
	jal	zero, beq_cont.18959	
beq_else.18958:
	la	tmp, l.12791	
	flw	f0, 0(tmp)	! block 24
	fless	t0, f8, f0	! block 24
	bne	t0, zero, beq_else.18962	
	fsub	f8, f1, f8	! block 28
	subi	sp, sp, 16	! block 28
	sw	ra, 0(sp)	! block 28
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 28
	lw	ra, 0(sp)	! block 28
	addi	sp, sp, 16	! block 28
	jal	zero, beq_cont.18963	
beq_else.18962:
	subi	sp, sp, 16	! block 29
	sw	ra, 0(sp)	! block 29
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 29
	lw	ra, 0(sp)	! block 29
	addi	sp, sp, 16	! block 29
beq_cont.18963:
beq_cont.18959:
	fsqr	f2, f8	! block 31
	la	tmp, l.13877	
	flw	f0, 0(tmp)	! block 31
	fmul	f0, f0, f2	! block 31
	lw	t0, -12(sp)	! block 31
	fsw	f0, 0(t0)	! block 31
	la	tmp, l.13877	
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
beq_else.18953:
	li	t0, 3	! block 14
	bne	t1, t0, beq_else.18964	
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
	la	tmp, l.13885	
	flw	f0, 0(tmp)	! block 32
	finv	f0, f0	! block 32
	fmul	f2, f2, f0	! block 32
	floor	f0, f2	! block 32
	fsub	f0, f2, f0	! block 32
	la	tmp, l.13865	
	flw	f2, 0(tmp)	! block 32
	fmul	f8, f0, f2	! block 32
loop.13887:
	la	tmp, l.12832	
	flw	f0, 0(tmp)	! block 34
	fless	t0, f0, f8	! block 34
	bne	t0, zero, beq_else.18965	
	la	tmp, l.12892	
	flw	f0, 0(tmp)	! block 35
	fadd	f8, f0, f8	! block 35
	beq zero, zero, 	loop.13887
	jal	zero, beq_cont.18966	
beq_else.18965:
	la	tmp, l.12892	
	flw	f0, 0(tmp)	! block 36
	fless	t0, f0, f8	! block 36
	bne	t0, zero, beq_else.18967	
	jal	zero, beq_cont.18968	
beq_else.18967:
	fsub	f8, f8, f0	! block 38
	beq zero, zero, 	loop.13887
beq_cont.18968:
beq_cont.18966:
	fless	t0, f8, f1	! block 41
	bne	t0, zero, beq_else.18969	
	fsub	f8, f8, f1	! block 42
	la	tmp, l.12791	
	flw	f0, 0(tmp)	! block 42
	fless	t0, f8, f0	! block 42
	bne	t0, zero, beq_else.18971	
	fsub	f8, f1, f8	! block 44
	subi	sp, sp, 16	! block 44
	sw	ra, 0(sp)	! block 44
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 44
	lw	ra, 0(sp)	! block 44
	addi	sp, sp, 16	! block 44
	fneg	f8, f8	! block 44
	jal	zero, beq_cont.18972	
beq_else.18971:
	subi	sp, sp, 16	! block 45
	sw	ra, 0(sp)	! block 45
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 45
	lw	ra, 0(sp)	! block 45
	addi	sp, sp, 16	! block 45
beq_cont.18972:
	fneg	f8, f8	! block 46
	jal	zero, beq_cont.18970	
beq_else.18969:
	la	tmp, l.12791	
	flw	f0, 0(tmp)	! block 43
	fless	t0, f8, f0	! block 43
	bne	t0, zero, beq_else.18973	
	fsub	f8, f1, f8	! block 47
	subi	sp, sp, 16	! block 47
	sw	ra, 0(sp)	! block 47
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 47
	lw	ra, 0(sp)	! block 47
	addi	sp, sp, 16	! block 47
	fneg	f8, f8	! block 47
	jal	zero, beq_cont.18974	
beq_else.18973:
	subi	sp, sp, 16	! block 48
	sw	ra, 0(sp)	! block 48
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 48
	lw	ra, 0(sp)	! block 48
	addi	sp, sp, 16	! block 48
beq_cont.18974:
beq_cont.18970:
	fsqr	f1, f8	! block 50
	la	tmp, l.13877	
	flw	f0, 0(tmp)	! block 50
	fmul	f0, f0, f1	! block 50
	lw	t0, -12(sp)	! block 50
	fsw	f0, 4(t0)	! block 50
	la	tmp, l.12792	
	flw	f0, 0(tmp)	! block 50
	fsub	f0, f0, f1	! block 50
	la	tmp, l.13877	
	flw	f1, 0(tmp)	! block 50
	fmul	f0, f0, f1	! block 50
	lw	s0, -4(sp)	! block 50
	lw	s1, -8(sp)	! block 50
	lw	t0, -12(sp)	! block 50
	fsw	f0, 8(t0)	! block 50
	ret
beq_else.18964:
	li	t0, 4	! block 33
	bne	t1, t0, beq_else.18975	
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
	la	tmp, l.13858	
	flw	f1, 0(tmp)	! block 51
	fless	t0, f0, f1	! block 51
	bne	t0, zero, beq_else.18976	
	finv	f0, f2	! block 53
	fmul	f0, f3, f0	! block 53
	fabs	f8, f0	! block 53
	la	tmp, l.12832	
	flw	f0, 0(tmp)	! block 53
	fless	t0, f0, f8	! block 53
	bne	t0, zero, beq_else.18978	
	fneg	f8, f8	! block 55
	subi	sp, sp, 24	! block 55
	sw	ra, 0(sp)	! block 55
	jal	ra, atan_reduce.2532	! block 55
	lw	ra, 0(sp)	! block 55
	addi	sp, sp, 24	! block 55
	fneg	f8, f8	! block 55
	jal	zero, beq_cont.18979	
beq_else.18978:
	subi	sp, sp, 24	! block 56
	sw	ra, 0(sp)	! block 56
	jal	ra, atan_reduce.2532	! block 56
	lw	ra, 0(sp)	! block 56
	addi	sp, sp, 24	! block 56
beq_cont.18979:
	la	tmp, l.13864	
	flw	f0, 0(tmp)	! block 57
	fmul	f0, f8, f0	! block 57
	la	tmp, l.13865	
	flw	f1, 0(tmp)	! block 57
	finv	f1, f1	! block 57
	fmul	f1, f0, f1	! block 57
	jal	zero, beq_cont.18977	
beq_else.18976:
	la	tmp, l.13859	
	flw	f1, 0(tmp)	! block 54
beq_cont.18977:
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
	la	tmp, l.13858	
	flw	f1, 0(tmp)	! block 58
	fless	t0, f0, f1	! block 58
	bne	t0, zero, beq_else.18980	
	flw	f0, -16(sp)	! block 59
	finv	f0, f0	! block 59
	fmul	f0, f2, f0	! block 59
	fabs	f8, f0	! block 59
	la	tmp, l.12832	
	flw	f0, 0(tmp)	! block 59
	fless	t0, f0, f8	! block 59
	bne	t0, zero, beq_else.18982	
	fneg	f8, f8	! block 61
	subi	sp, sp, 24	! block 61
	sw	ra, 0(sp)	! block 61
	jal	ra, atan_reduce.2532	! block 61
	lw	ra, 0(sp)	! block 61
	addi	sp, sp, 24	! block 61
	fneg	f8, f8	! block 61
	jal	zero, beq_cont.18983	
beq_else.18982:
	subi	sp, sp, 24	! block 62
	sw	ra, 0(sp)	! block 62
	jal	ra, atan_reduce.2532	! block 62
	lw	ra, 0(sp)	! block 62
	addi	sp, sp, 24	! block 62
beq_cont.18983:
	la	tmp, l.13864	
	flw	f0, 0(tmp)	! block 63
	fmul	f0, f8, f0	! block 63
	la	tmp, l.13865	
	flw	f1, 0(tmp)	! block 63
	finv	f1, f1	! block 63
	fmul	f1, f0, f1	! block 63
	jal	zero, beq_cont.18981	
beq_else.18980:
	la	tmp, l.13859	
	flw	f1, 0(tmp)	! block 60
beq_cont.18981:
	floor	f0, f1	! block 64
	fsub	f3, f1, f0	! block 64
	la	tmp, l.13875	
	flw	f0, 0(tmp)	! block 64
	la	tmp, l.13876	
	flw	f1, 0(tmp)	! block 64
	flw	f2, -20(sp)	! block 64
	fsub	f1, f1, f2	! block 64
	fsqr	f1, f1	! block 64
	fsub	f0, f0, f1	! block 64
	la	tmp, l.13876	
	flw	f1, 0(tmp)	! block 64
	fsub	f1, f1, f3	! block 64
	fsqr	f1, f1	! block 64
	fsub	f0, f0, f1	! block 64
	fisneg	t0, f0	! block 64
	bne	t0, zero, beq_else.18984	
	jal	zero, beq_cont.18985	
beq_else.18984:
	la	tmp, l.12832	
	flw	f0, 0(tmp)	! block 66
beq_cont.18985:
	la	tmp, l.13877	
	flw	f1, 0(tmp)	! block 67
	fmul	f0, f1, f0	! block 67
	la	tmp, l.13878	
	flw	f1, 0(tmp)	! block 67
	finv	f1, f1	! block 67
	fmul	f0, f0, f1	! block 67
	lw	s0, -4(sp)	! block 67
	lw	s1, -8(sp)	! block 67
	lw	t0, -12(sp)	! block 67
	fsw	f0, 8(t0)	! block 67
	ret
beq_else.18975:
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
loop.13924:
	blt	s1, zero, bge_else.18986	
	slli	t1, s1, 2	! block 3
	lw	t0, -56(sp)	! block 3
	add	t0, t0, t1	! block 3
	lw	s5, 0(t0)	! block 3
	lw	s2, 4(s5)	! block 3
	la	tmp, l.13758	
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
	la	tmp, l.13493	
	flw	f0, 0(tmp)	! block 3
	fless	t0, f0, f1	! block 3
	bne	t0, zero, beq_else.18987	
	li	t0, 0	! block 5
	jal	zero, beq_cont.18988	
beq_else.18987:
	la	tmp, l.13809	
	flw	f0, 0(tmp)	! block 6
	fless	t0, f1, f0	! block 6
beq_cont.18988:
	li	a0, 0	! block 7
	bne	t0, zero, beq_else.18989	
	jal	zero, beq_cont.18990	
beq_else.18989:
	lw	t0, -64(sp)	! block 9
	lw	t0, 0(t0)	! block 9
	slli	t1, t0, 2	! block 9
	lw	t0, -60(sp)	! block 9
	lw	t0, 0(t0)	! block 9
	add	t1, t1, t0	! block 9
	lw	t0, 0(s5)	! block 9
	bne	t1, t0, beq_else.18991	
	lw	a1, 0(s8)	! block 10
	mv	a6, s10	! block 10
	subi	sp, sp, 72	! block 10
	sw	ra, 0(sp)	! block 10
	lw	tmp, 0(a6)	! block 10
	jalr	ra, tmp, 0	! block 10
	lw	ra, 0(sp)	! block 10
	addi	sp, sp, 72	! block 10
	bne	a0, zero, beq_else.18993	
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
	bne	t0, zero, beq_else.18995	
	jal	zero, beq_cont.18996	
beq_else.18995:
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
beq_cont.18996:
	fispos	t0, f2	! block 16
	bne	t0, zero, beq_else.18997	
	jal	zero, beq_cont.18998	
beq_else.18997:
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
beq_cont.18998:
	jal	zero, beq_cont.18994	
beq_else.18993:
beq_cont.18994:
	jal	zero, beq_cont.18992	
beq_else.18991:
beq_cont.18992:
beq_cont.18990:
	subi	t1, s1, 1	! block 22
	mv	t0, s0	! block 22
	mv	s1, t1	! block 22
	mv	s0, t0	! block 22
	beq zero, zero, 	loop.13924
bge_else.18986:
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
loop.13968:
	li	t0, 4	! block 2
	blt	t0, s2, bge_else.18999	
	lw	t0, 8(s0)	! block 3
	sw	t0, -112(sp)	! block 3
	la	tmp, l.13758	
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
	la	tmp, l.13493	
	flw	f0, 0(tmp)	! block 3
	fless	t0, f0, f1	! block 3
	bne	t0, zero, beq_else.19000	
	li	t0, 0	! block 5
	jal	zero, beq_cont.19001	
beq_else.19000:
	la	tmp, l.13809	
	flw	f0, 0(tmp)	! block 6
	fless	t0, f1, f0	! block 6
beq_cont.19001:
	bne	t0, zero, beq_else.19002	
	li	t1, -1	! block 8
	slli	t2, s2, 2	! block 8
	lw	t0, -112(sp)	! block 8
	add	t0, t0, t2	! block 8
	sw	t1, 0(t0)	! block 8
	bne	s2, zero, beq_else.19003	
	lw	s0, -4(sp)	! block 10
	lw	s1, -8(sp)	! block 10
	lw	s2, -12(sp)	! block 10
	lw	s3, -16(sp)	! block 10
	lw	s4, -20(sp)	! block 10
	lw	s5, -24(sp)	! block 10
	lw	s6, -28(sp)	! block 10
	lw	s7, -32(sp)	! block 10
	ret
beq_else.19003:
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
	bne	t0, zero, beq_else.19004	
	lw	s0, -4(sp)	! block 12
	lw	s1, -8(sp)	! block 12
	lw	s2, -12(sp)	! block 12
	lw	s3, -16(sp)	! block 12
	lw	s4, -20(sp)	! block 12
	lw	s5, -24(sp)	! block 12
	lw	s6, -28(sp)	! block 12
	lw	s7, -32(sp)	! block 12
	ret
beq_else.19004:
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
beq_else.19002:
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
	bne	t1, t0, beq_else.19005	
	lw	t0, -88(sp)	! block 14
	lw	t0, 0(t0)	! block 14
	la	tmp, l.12832	
	flw	f0, 0(tmp)	! block 14
	fsw	f0, 0(s5)	! block 14
	fsw	f0, 4(s5)	! block 14
	fsw	f0, 8(s5)	! block 14
	subi	t1, t0, 1	! block 14
	slli	t0, t1, 2	! block 14
	add	t0, s1, t0	! block 14
	flw	f0, 0(t0)	! block 14
	fiszero	t0, f0	! block 14
	bne	t0, zero, beq_else.19007	
	fispos	t0, f0	! block 16
	bne	t0, zero, beq_else.19009	
	la	tmp, l.12877	
	flw	f0, 0(tmp)	! block 18
	jal	zero, beq_cont.19010	
beq_else.19009:
	la	tmp, l.12792	
	flw	f0, 0(tmp)	! block 19
beq_cont.19010:
	jal	zero, beq_cont.19008	
beq_else.19007:
	la	tmp, l.12832	
	flw	f0, 0(tmp)	! block 17
beq_cont.19008:
	fneg	f0, f0	! block 21
	slli	t0, t1, 2	! block 21
	add	t0, s5, t0	! block 21
	fsw	f0, 0(t0)	! block 21
	jal	zero, beq_cont.19006	
beq_else.19005:
	li	t0, 2	! block 15
	bne	t1, t0, beq_else.19011	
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
	jal	zero, beq_cont.19012	
beq_else.19011:
	lw	a6, -96(sp)	! block 23
	mv	a0, s6	! block 23
	subi	sp, sp, 128	! block 23
	sw	ra, 0(sp)	! block 23
	lw	tmp, 0(a6)	! block 23
	jalr	ra, tmp, 0	! block 23
	lw	ra, 0(sp)	! block 23
	addi	sp, sp, 128	! block 23
beq_cont.19012:
beq_cont.19006:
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
	la	tmp, l.13876	
	flw	f1, 0(tmp)	! block 25
	fless	t0, f0, f1	! block 25
	li	t1, 0	! block 25
	bne	t0, zero, beq_else.19013	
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
	la	tmp, l.14019	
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
	jal	zero, beq_cont.19014	
beq_else.19013:
	slli	t0, s2, 2	! block 27
	add	t0, t2, t0	! block 27
	sw	t1, 0(t0)	! block 27
beq_cont.19014:
	la	tmp, l.14033	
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
	bne	a0, zero, beq_else.19015	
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
	bne	t0, zero, beq_else.19017	
	jal	zero, beq_cont.19018	
beq_else.19017:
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
beq_cont.19018:
	fispos	t0, f2	! block 33
	bne	t0, zero, beq_else.19019	
	jal	zero, beq_cont.19020	
beq_else.19019:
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
beq_cont.19020:
	jal	zero, beq_cont.19016	
beq_else.19015:
beq_cont.19016:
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
	la	tmp, l.14092	
	flw	f1, 0(tmp)	! block 37
	flw	f0, -104(sp)	! block 37
	fless	t0, f1, f0	! block 37
	bne	t0, zero, beq_else.19021	
	lw	s0, -4(sp)	! block 38
	lw	s1, -8(sp)	! block 38
	lw	s2, -12(sp)	! block 38
	lw	s3, -16(sp)	! block 38
	lw	s4, -20(sp)	! block 38
	lw	s5, -24(sp)	! block 38
	lw	s6, -28(sp)	! block 38
	lw	s7, -32(sp)	! block 38
	ret
beq_else.19021:
	li	t0, 4	! block 39
	blt	s2, t0, bge_else.19022	
	jal	zero, bge_cont.19023	
bge_else.19022:
	addi	t0, s2, 1	! block 41
	li	t1, -1	! block 41
	slli	t2, t0, 2	! block 41
	lw	t0, -112(sp)	! block 41
	add	t0, t0, t2	! block 41
	sw	t1, 0(t0)	! block 41
bge_cont.19023:
	li	t1, 2	! block 42
	lw	t0, -120(sp)	! block 42
	bne	t0, t1, beq_else.19024	
	la	tmp, l.12792	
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
	beq zero, zero, 	loop.13968
beq_else.19024:
	lw	s0, -4(sp)	! block 44
	lw	s1, -8(sp)	! block 44
	lw	s2, -12(sp)	! block 44
	lw	s3, -16(sp)	! block 44
	lw	s4, -20(sp)	! block 44
	lw	s5, -24(sp)	! block 44
	lw	s6, -28(sp)	! block 44
	lw	s7, -32(sp)	! block 44
	ret
bge_else.18999:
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
	la	tmp, l.13758	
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
	la	tmp, l.13493	
	flw	f0, 0(tmp)	! block 1
	fless	t0, f0, f1	! block 1
	bne	t0, zero, beq_else.19025	
	li	t0, 0	! block 2
	jal	zero, beq_cont.19026	
beq_else.19025:
	la	tmp, l.13809	
	flw	f0, 0(tmp)	! block 3
	fless	t0, f1, f0	! block 3
beq_cont.19026:
	bne	t0, zero, beq_else.19027	
	lw	s0, -4(sp)	! block 5
	lw	s1, -8(sp)	! block 5
	lw	s2, -12(sp)	! block 5
	lw	s3, -16(sp)	! block 5
	ret
beq_else.19027:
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
	bne	t1, t0, beq_else.19028	
	lw	t0, -44(sp)	! block 7
	lw	t0, 0(t0)	! block 7
	la	tmp, l.12832	
	flw	f0, 0(tmp)	! block 7
	fsw	f0, 0(s2)	! block 7
	fsw	f0, 4(s2)	! block 7
	fsw	f0, 8(s2)	! block 7
	subi	t1, t0, 1	! block 7
	slli	t0, t1, 2	! block 7
	add	t0, t2, t0	! block 7
	flw	f0, 0(t0)	! block 7
	fiszero	t0, f0	! block 7
	bne	t0, zero, beq_else.19030	
	fispos	t0, f0	! block 9
	bne	t0, zero, beq_else.19032	
	la	tmp, l.12877	
	flw	f0, 0(tmp)	! block 11
	jal	zero, beq_cont.19033	
beq_else.19032:
	la	tmp, l.12792	
	flw	f0, 0(tmp)	! block 12
beq_cont.19033:
	jal	zero, beq_cont.19031	
beq_else.19030:
	la	tmp, l.12832	
	flw	f0, 0(tmp)	! block 10
beq_cont.19031:
	fneg	f0, f0	! block 14
	slli	t0, t1, 2	! block 14
	add	t0, s2, t0	! block 14
	fsw	f0, 0(t0)	! block 14
	jal	zero, beq_cont.19029	
beq_else.19028:
	li	t0, 2	! block 8
	bne	t1, t0, beq_else.19034	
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
	jal	zero, beq_cont.19035	
beq_else.19034:
	lw	a6, -56(sp)	! block 16
	mv	a0, s0	! block 16
	subi	sp, sp, 64	! block 16
	sw	ra, 0(sp)	! block 16
	lw	tmp, 0(a6)	! block 16
	jalr	ra, tmp, 0	! block 16
	lw	ra, 0(sp)	! block 16
	addi	sp, sp, 64	! block 16
beq_cont.19035:
beq_cont.19029:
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
	bne	a0, zero, beq_else.19036	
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
	bne	t0, zero, beq_else.19037	
	la	tmp, l.12832	
	flw	f0, 0(tmp)	! block 21
	jal	zero, beq_cont.19038	
beq_else.19037:
beq_cont.19038:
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
beq_else.19036:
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
	fsw	f20, -48(sp)	! block 1
	lw	s9, 48(a6)	! block 1
	lw	s6, 44(a6)	! block 1
	lw	s10, 40(a6)	! block 1
	lw	t0, 36(a6)	! block 1
	sw	t0, -52(sp)	! block 1
	lw	t0, 32(a6)	! block 1
	sw	t0, -56(sp)	! block 1
	lw	s5, 28(a6)	! block 1
	lw	s4, 24(a6)	! block 1
	lw	t0, 20(a6)	! block 1
	sw	t0, -60(sp)	! block 1
	lw	t0, 16(a6)	! block 1
	sw	t0, -64(sp)	! block 1
	lw	t0, 12(a6)	! block 1
	sw	t0, -68(sp)	! block 1
	lw	t0, 8(a6)	! block 1
	sw	t0, -72(sp)	! block 1
	lw	s3, 4(a6)	! block 1
	mv	s2, a0	! block 1
	mv	s1, a1	! block 1
	sw	a2, -76(sp)	! block 1
	mv	s0, a3	! block 1
loop.14157:
	blt	s0, zero, bge_else.19039	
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
	bne	t0, zero, beq_else.19040	
	slli	t0, s0, 2	! block 5
	add	t0, s2, t0	! block 5
	lw	s8, 0(t0)	! block 5
	la	tmp, l.14195	
	flw	f0, 0(tmp)	! block 5
	finv	f0, f0	! block 5
	fmul	f20, f1, f0	! block 5
	lw	a6, -60(sp)	! block 5
	mv	a0, s8	! block 5
	subi	sp, sp, 80	! block 5
	sw	ra, 0(sp)	! block 5
	lw	tmp, 0(a6)	! block 5
	jalr	ra, tmp, 0	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 80	! block 5
	bne	a0, zero, beq_else.19042	
	jal	zero, beq_cont.19043	
beq_else.19042:
	lw	t0, -68(sp)	! block 8
	lw	t0, 0(t0)	! block 8
	slli	t1, t0, 2	! block 8
	lw	t0, -56(sp)	! block 8
	add	t0, t0, t1	! block 8
	lw	s7, 0(t0)	! block 8
	lw	a1, 0(s8)	! block 8
	lw	a6, -72(sp)	! block 8
	mv	a0, s7	! block 8
	subi	sp, sp, 80	! block 8
	sw	ra, 0(sp)	! block 8
	lw	tmp, 0(a6)	! block 8
	jalr	ra, tmp, 0	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 80	! block 8
	mv	a6, s9	! block 8
	mv	a0, s7	! block 8
	lw	a1, -64(sp)	! block 8
	subi	sp, sp, 80	! block 8
	sw	ra, 0(sp)	! block 8
	lw	tmp, 0(a6)	! block 8
	jalr	ra, tmp, 0	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 80	! block 8
	lw	t0, -52(sp)	! block 8
	lw	a1, 0(t0)	! block 8
	mv	a6, s10	! block 8
	mv	a0, zero	! block 8
	subi	sp, sp, 80	! block 8
	sw	ra, 0(sp)	! block 8
	lw	tmp, 0(a6)	! block 8
	jalr	ra, tmp, 0	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 80	! block 8
	bne	a0, zero, beq_else.19044	
	flw	f0, 0(s5)	! block 9
	flw	f1, 0(s4)	! block 9
	fmul	f0, f0, f1	! block 9
	flw	f1, 4(s5)	! block 9
	flw	f2, 4(s4)	! block 9
	fmul	f1, f1, f2	! block 9
	fadd	f0, f0, f1	! block 9
	flw	f1, 8(s5)	! block 9
	flw	f2, 8(s4)	! block 9
	fmul	f1, f1, f2	! block 9
	fadd	f0, f0, f1	! block 9
	fneg	f0, f0	! block 9
	fispos	t0, f0	! block 9
	bne	t0, zero, beq_else.19046	
	la	tmp, l.12832	
	flw	f0, 0(tmp)	! block 11
	jal	zero, beq_cont.19047	
beq_else.19046:
beq_cont.19047:
	fmul	f0, f20, f0	! block 13
	lw	t0, 28(s7)	! block 13
	flw	f1, 0(t0)	! block 13
	fmul	f2, f0, f1	! block 13
	flw	f0, 0(s3)	! block 13
	flw	f1, 0(s6)	! block 13
	fmul	f1, f1, f2	! block 13
	fadd	f0, f0, f1	! block 13
	fsw	f0, 0(s3)	! block 13
	flw	f0, 4(s3)	! block 13
	flw	f1, 4(s6)	! block 13
	fmul	f1, f1, f2	! block 13
	fadd	f0, f0, f1	! block 13
	fsw	f0, 4(s3)	! block 13
	flw	f0, 8(s3)	! block 13
	flw	f1, 8(s6)	! block 13
	fmul	f1, f1, f2	! block 13
	fadd	f0, f0, f1	! block 13
	fsw	f0, 8(s3)	! block 13
	jal	zero, beq_cont.19045	
beq_else.19044:
beq_cont.19045:
beq_cont.19043:
	jal	zero, beq_cont.19041	
beq_else.19040:
	addi	t0, s0, 1	! block 6
	slli	t0, t0, 2	! block 6
	add	t0, s2, t0	! block 6
	lw	s8, 0(t0)	! block 6
	la	tmp, l.14166	
	flw	f0, 0(tmp)	! block 6
	finv	f0, f0	! block 6
	fmul	f20, f1, f0	! block 6
	lw	a6, -60(sp)	! block 6
	mv	a0, s8	! block 6
	subi	sp, sp, 80	! block 6
	sw	ra, 0(sp)	! block 6
	lw	tmp, 0(a6)	! block 6
	jalr	ra, tmp, 0	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 80	! block 6
	bne	a0, zero, beq_else.19048	
	jal	zero, beq_cont.19049	
beq_else.19048:
	lw	t0, -68(sp)	! block 17
	lw	t0, 0(t0)	! block 17
	slli	t1, t0, 2	! block 17
	lw	t0, -56(sp)	! block 17
	add	t0, t0, t1	! block 17
	lw	s7, 0(t0)	! block 17
	lw	a1, 0(s8)	! block 17
	lw	a6, -72(sp)	! block 17
	mv	a0, s7	! block 17
	subi	sp, sp, 80	! block 17
	sw	ra, 0(sp)	! block 17
	lw	tmp, 0(a6)	! block 17
	jalr	ra, tmp, 0	! block 17
	lw	ra, 0(sp)	! block 17
	addi	sp, sp, 80	! block 17
	mv	a6, s9	! block 17
	mv	a0, s7	! block 17
	lw	a1, -64(sp)	! block 17
	subi	sp, sp, 80	! block 17
	sw	ra, 0(sp)	! block 17
	lw	tmp, 0(a6)	! block 17
	jalr	ra, tmp, 0	! block 17
	lw	ra, 0(sp)	! block 17
	addi	sp, sp, 80	! block 17
	lw	t0, -52(sp)	! block 17
	lw	a1, 0(t0)	! block 17
	mv	a6, s10	! block 17
	mv	a0, zero	! block 17
	subi	sp, sp, 80	! block 17
	sw	ra, 0(sp)	! block 17
	lw	tmp, 0(a6)	! block 17
	jalr	ra, tmp, 0	! block 17
	lw	ra, 0(sp)	! block 17
	addi	sp, sp, 80	! block 17
	bne	a0, zero, beq_else.19050	
	flw	f0, 0(s5)	! block 18
	flw	f1, 0(s4)	! block 18
	fmul	f0, f0, f1	! block 18
	flw	f1, 4(s5)	! block 18
	flw	f2, 4(s4)	! block 18
	fmul	f1, f1, f2	! block 18
	fadd	f0, f0, f1	! block 18
	flw	f1, 8(s5)	! block 18
	flw	f2, 8(s4)	! block 18
	fmul	f1, f1, f2	! block 18
	fadd	f0, f0, f1	! block 18
	fneg	f0, f0	! block 18
	fispos	t0, f0	! block 18
	bne	t0, zero, beq_else.19052	
	la	tmp, l.12832	
	flw	f0, 0(tmp)	! block 20
	jal	zero, beq_cont.19053	
beq_else.19052:
beq_cont.19053:
	fmul	f0, f20, f0	! block 22
	lw	t0, 28(s7)	! block 22
	flw	f1, 0(t0)	! block 22
	fmul	f2, f0, f1	! block 22
	flw	f0, 0(s3)	! block 22
	flw	f1, 0(s6)	! block 22
	fmul	f1, f1, f2	! block 22
	fadd	f0, f0, f1	! block 22
	fsw	f0, 0(s3)	! block 22
	flw	f0, 4(s3)	! block 22
	flw	f1, 4(s6)	! block 22
	fmul	f1, f1, f2	! block 22
	fadd	f0, f0, f1	! block 22
	fsw	f0, 4(s3)	! block 22
	flw	f0, 8(s3)	! block 22
	flw	f1, 8(s6)	! block 22
	fmul	f1, f1, f2	! block 22
	fadd	f0, f0, f1	! block 22
	fsw	f0, 8(s3)	! block 22
	jal	zero, beq_cont.19051	
beq_else.19050:
beq_cont.19051:
beq_cont.19049:
beq_cont.19041:
	subi	t0, s0, 2	! block 25
	mv	t2, s2	! block 25
	mv	t1, s1	! block 25
	lw	t3, -76(sp)	! block 25
	mv	s2, t2	! block 25
	mv	s1, t1	! block 25
	sw	t3, -76(sp)	! block 25
	mv	s0, t0	! block 25
	beq zero, zero, 	loop.14157
bge_else.19039:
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
	ret
trace_diffuse_rays.2879:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	sw	s3, -16(sp)	! block 1
	sw	s4, -20(sp)	! block 1
	mv	t0, a6	! block 1
	mv	s0, a0	! block 1
	mv	s2, a1	! block 1
	mv	s1, a2	! block 1
	lw	s4, 16(t0)	! block 1
	lw	t1, 12(t0)	! block 1
	lw	a6, 8(t0)	! block 1
	lw	t0, 4(t0)	! block 1
	flw	f0, 0(s1)	! block 1
	fsw	f0, 0(t1)	! block 1
	flw	f0, 4(s1)	! block 1
	fsw	f0, 4(t1)	! block 1
	flw	f0, 8(s1)	! block 1
	fsw	f0, 8(t1)	! block 1
	lw	t0, 0(t0)	! block 1
	subi	a1, t0, 1	! block 1
	mv	a0, s1	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(a6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	mv	s3, s1	! block 1
	li	s1, 118	! block 1
loop.14236:
	blt	s1, zero, bge_else.19054	
	slli	t0, s1, 2	! block 3
	add	t0, s0, t0	! block 3
	lw	t0, 0(t0)	! block 3
	lw	t0, 0(t0)	! block 3
	flw	f0, 0(t0)	! block 3
	flw	f1, 0(s2)	! block 3
	fmul	f0, f0, f1	! block 3
	flw	f1, 4(t0)	! block 3
	flw	f2, 4(s2)	! block 3
	fmul	f1, f1, f2	! block 3
	fadd	f0, f0, f1	! block 3
	flw	f1, 8(t0)	! block 3
	flw	f2, 8(s2)	! block 3
	fmul	f1, f1, f2	! block 3
	fadd	f1, f0, f1	! block 3
	fisneg	t0, f1	! block 3
	bne	t0, zero, beq_else.19055	
	slli	t0, s1, 2	! block 5
	add	t0, s0, t0	! block 5
	lw	a0, 0(t0)	! block 5
	la	tmp, l.14195	
	flw	f0, 0(tmp)	! block 5
	finv	f0, f0	! block 5
	fmul	f8, f1, f0	! block 5
	mv	a6, s4	! block 5
	subi	sp, sp, 24	! block 5
	sw	ra, 0(sp)	! block 5
	lw	tmp, 0(a6)	! block 5
	jalr	ra, tmp, 0	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 24	! block 5
	jal	zero, beq_cont.19056	
beq_else.19055:
	addi	t0, s1, 1	! block 6
	slli	t0, t0, 2	! block 6
	add	t0, s0, t0	! block 6
	lw	a0, 0(t0)	! block 6
	la	tmp, l.14166	
	flw	f0, 0(tmp)	! block 6
	finv	f0, f0	! block 6
	fmul	f8, f1, f0	! block 6
	mv	a6, s4	! block 6
	subi	sp, sp, 24	! block 6
	sw	ra, 0(sp)	! block 6
	lw	tmp, 0(a6)	! block 6
	jalr	ra, tmp, 0	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 24	! block 6
beq_cont.19056:
	subi	t0, s1, 2	! block 7
	mv	t3, s0	! block 7
	mv	t2, s2	! block 7
	mv	t1, s3	! block 7
	mv	s0, t3	! block 7
	mv	s2, t2	! block 7
	mv	s3, t1	! block 7
	mv	s1, t0	! block 7
	beq zero, zero, 	loop.14236
bge_else.19054:
	lw	s0, -4(sp)	! block 4
	lw	s1, -8(sp)	! block 4
	lw	s2, -12(sp)	! block 4
	lw	s3, -16(sp)	! block 4
	lw	s4, -20(sp)	! block 4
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
	bne	s0, zero, beq_else.19057	
	jal	zero, beq_cont.19058	
beq_else.19057:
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
beq_cont.19058:
	li	t0, 1	! block 4
	bne	s0, t0, beq_else.19059	
	jal	zero, beq_cont.19060	
beq_else.19059:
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
beq_cont.19060:
	li	t0, 2	! block 7
	bne	s0, t0, beq_else.19061	
	jal	zero, beq_cont.19062	
beq_else.19061:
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
beq_cont.19062:
	li	t0, 3	! block 10
	bne	s0, t0, beq_else.19063	
	jal	zero, beq_cont.19064	
beq_else.19063:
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
beq_cont.19064:
	li	t0, 4	! block 13
	bne	s0, t0, beq_else.19065	
	lw	s0, -4(sp)	! block 14
	lw	s1, -8(sp)	! block 14
	lw	s2, -12(sp)	! block 14
	lw	s3, -16(sp)	! block 14
	lw	s4, -20(sp)	! block 14
	lw	s5, -24(sp)	! block 14
	lw	s6, -28(sp)	! block 14
	lw	s7, -32(sp)	! block 14
	ret
beq_else.19065:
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
	mv	s5, a1	! block 1
	lw	s6, 16(a6)	! block 1
	lw	t0, 12(a6)	! block 1
	sw	t0, -36(sp)	! block 1
	lw	s4, 8(a6)	! block 1
	lw	s3, 4(a6)	! block 1
	lw	t0, 20(a0)	! block 1
	lw	t2, 28(a0)	! block 1
	lw	t1, 4(a0)	! block 1
	lw	s7, 16(a0)	! block 1
	slli	t3, s5, 2	! block 1
	add	t0, t0, t3	! block 1
	lw	t0, 0(t0)	! block 1
	flw	f0, 0(t0)	! block 1
	fsw	f0, 0(s3)	! block 1
	flw	f0, 4(t0)	! block 1
	fsw	f0, 4(s3)	! block 1
	flw	f0, 8(t0)	! block 1
	fsw	f0, 8(s3)	! block 1
	lw	t0, 24(a0)	! block 1
	lw	s2, 0(t0)	! block 1
	slli	t0, s5, 2	! block 1
	add	t0, t2, t0	! block 1
	lw	s0, 0(t0)	! block 1
	slli	t0, s5, 2	! block 1
	add	t0, t1, t0	! block 1
	lw	s1, 0(t0)	! block 1
	bne	s2, zero, beq_else.19066	
	jal	zero, beq_cont.19067	
beq_else.19066:
	lw	a0, 0(s4)	! block 3
	mv	a6, s6	! block 3
	mv	a1, s0	! block 3
	mv	a2, s1	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	lw	tmp, 0(a6)	! block 3
	jalr	ra, tmp, 0	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
beq_cont.19067:
	li	t0, 1	! block 4
	bne	s2, t0, beq_else.19068	
	jal	zero, beq_cont.19069	
beq_else.19068:
	lw	a0, 4(s4)	! block 6
	mv	a6, s6	! block 6
	mv	a1, s0	! block 6
	mv	a2, s1	! block 6
	subi	sp, sp, 40	! block 6
	sw	ra, 0(sp)	! block 6
	lw	tmp, 0(a6)	! block 6
	jalr	ra, tmp, 0	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 40	! block 6
beq_cont.19069:
	li	t0, 2	! block 7
	bne	s2, t0, beq_else.19070	
	jal	zero, beq_cont.19071	
beq_else.19070:
	lw	a0, 8(s4)	! block 9
	mv	a6, s6	! block 9
	mv	a1, s0	! block 9
	mv	a2, s1	! block 9
	subi	sp, sp, 40	! block 9
	sw	ra, 0(sp)	! block 9
	lw	tmp, 0(a6)	! block 9
	jalr	ra, tmp, 0	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 40	! block 9
beq_cont.19071:
	li	t0, 3	! block 10
	bne	s2, t0, beq_else.19072	
	jal	zero, beq_cont.19073	
beq_else.19072:
	lw	a0, 12(s4)	! block 12
	mv	a6, s6	! block 12
	mv	a1, s0	! block 12
	mv	a2, s1	! block 12
	subi	sp, sp, 40	! block 12
	sw	ra, 0(sp)	! block 12
	lw	tmp, 0(a6)	! block 12
	jalr	ra, tmp, 0	! block 12
	lw	ra, 0(sp)	! block 12
	addi	sp, sp, 40	! block 12
beq_cont.19073:
	li	t0, 4	! block 13
	bne	s2, t0, beq_else.19074	
	jal	zero, beq_cont.19075	
beq_else.19074:
	lw	a0, 16(s4)	! block 15
	mv	a6, s6	! block 15
	mv	a1, s0	! block 15
	mv	a2, s1	! block 15
	subi	sp, sp, 40	! block 15
	sw	ra, 0(sp)	! block 15
	lw	tmp, 0(a6)	! block 15
	jalr	ra, tmp, 0	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 40	! block 15
beq_cont.19075:
	slli	t0, s5, 2	! block 16
	add	t0, s7, t0	! block 16
	lw	t1, 0(t0)	! block 16
	lw	t0, -36(sp)	! block 16
	flw	f0, 0(t0)	! block 16
	flw	f1, 0(t1)	! block 16
	flw	f2, 0(s3)	! block 16
	fmul	f1, f1, f2	! block 16
	fadd	f0, f0, f1	! block 16
	lw	t0, -36(sp)	! block 16
	fsw	f0, 0(t0)	! block 16
	lw	t0, -36(sp)	! block 16
	flw	f0, 4(t0)	! block 16
	flw	f1, 4(t1)	! block 16
	flw	f2, 4(s3)	! block 16
	fmul	f1, f1, f2	! block 16
	fadd	f0, f0, f1	! block 16
	lw	t0, -36(sp)	! block 16
	fsw	f0, 4(t0)	! block 16
	lw	t0, -36(sp)	! block 16
	flw	f0, 8(t0)	! block 16
	flw	f1, 8(t1)	! block 16
	flw	f2, 8(s3)	! block 16
	fmul	f1, f1, f2	! block 16
	fadd	f0, f0, f1	! block 16
	lw	s0, -4(sp)	! block 16
	lw	s1, -8(sp)	! block 16
	lw	s2, -12(sp)	! block 16
	lw	s3, -16(sp)	! block 16
	lw	s4, -20(sp)	! block 16
	lw	s5, -24(sp)	! block 16
	lw	s6, -28(sp)	! block 16
	lw	s7, -32(sp)	! block 16
	lw	t0, -36(sp)	! block 16
	fsw	f0, 8(t0)	! block 16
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
	fsw	f22, -56(sp)	! block 1
	fmv	f22, f8	! block 1
	fmv	f21, f9	! block 1
	fmv	f20, f10	! block 1
	lw	s7, 44(a6)	! block 1
	lw	t0, 40(a6)	! block 1
	sw	t0, -60(sp)	! block 1
	lw	t0, 36(a6)	! block 1
	sw	t0, -64(sp)	! block 1
	lw	s8, 32(a6)	! block 1
	lw	s9, 28(a6)	! block 1
	lw	t0, 24(a6)	! block 1
	sw	t0, -68(sp)	! block 1
	lw	s6, 20(a6)	! block 1
	lw	s5, 16(a6)	! block 1
	lw	t0, 12(a6)	! block 1
	sw	t0, -72(sp)	! block 1
	lw	t0, 8(a6)	! block 1
	sw	t0, -76(sp)	! block 1
	lw	s2, 4(a6)	! block 1
	mv	s1, a0	! block 1
	mv	s0, a1	! block 1
	mv	s10, a2	! block 1
loop.14435:
	blt	s0, zero, bge_else.19076	
	lw	t0, -68(sp)	! block 3
	flw	f0, 0(t0)	! block 3
	lw	t0, -72(sp)	! block 3
	lw	t0, 0(t0)	! block 3
	sub	t0, s0, t0	! block 3
	itof	f1, t0	! block 3
	fmul	f1, f0, f1	! block 3
	flw	f0, 0(s9)	! block 3
	fmul	f0, f0, f1	! block 3
	fadd	f0, f0, f22	! block 3
	fsw	f0, 0(s5)	! block 3
	flw	f0, 4(s9)	! block 3
	fmul	f0, f0, f1	! block 3
	fadd	f0, f0, f21	! block 3
	fsw	f0, 4(s5)	! block 3
	flw	f0, 8(s9)	! block 3
	fmul	f0, f0, f1	! block 3
	fadd	f0, f0, f20	! block 3
	fsw	f0, 8(s5)	! block 3
	mv	a0, s5	! block 3
	mv	a1, zero	! block 3
	subi	sp, sp, 80	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, vecunit_sgn.2559	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 80	! block 3
	la	tmp, l.12832	
	flw	f0, 0(tmp)	! block 3
	fsw	f0, 0(s6)	! block 3
	fsw	f0, 4(s6)	! block 3
	fsw	f0, 8(s6)	! block 3
	flw	f0, 0(s7)	! block 3
	fsw	f0, 0(s8)	! block 3
	flw	f0, 4(s7)	! block 3
	fsw	f0, 4(s8)	! block 3
	flw	f0, 8(s7)	! block 3
	fsw	f0, 8(s8)	! block 3
	la	tmp, l.12792	
	flw	f8, 0(tmp)	! block 3
	slli	t0, s0, 2	! block 3
	add	t0, s1, t0	! block 3
	lw	a2, 0(t0)	! block 3
	la	tmp, l.12832	
	flw	f9, 0(tmp)	! block 3
	lw	a6, -60(sp)	! block 3
	mv	a0, zero	! block 3
	mv	a1, s5	! block 3
	subi	sp, sp, 80	! block 3
	sw	ra, 0(sp)	! block 3
	lw	tmp, 0(a6)	! block 3
	jalr	ra, tmp, 0	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 80	! block 3
	slli	t0, s0, 2	! block 3
	add	t0, s1, t0	! block 3
	lw	t0, 0(t0)	! block 3
	lw	t0, 0(t0)	! block 3
	flw	f0, 0(s6)	! block 3
	fsw	f0, 0(t0)	! block 3
	flw	f0, 4(s6)	! block 3
	fsw	f0, 4(t0)	! block 3
	flw	f0, 8(s6)	! block 3
	fsw	f0, 8(t0)	! block 3
	slli	t0, s0, 2	! block 3
	add	t0, s1, t0	! block 3
	lw	t0, 0(t0)	! block 3
	lw	t0, 24(t0)	! block 3
	sw	s10, 0(t0)	! block 3
	slli	t0, s0, 2	! block 3
	add	t0, s1, t0	! block 3
	lw	t0, 0(t0)	! block 3
	mv	s4, t0	! block 3
	li	s3, 0	! block 3
loop.14471:
	li	t0, 4	! block 5
	blt	t0, s3, bge_else.19077	
	lw	t0, 8(s4)	! block 6
	slli	t1, s3, 2	! block 6
	add	t0, t0, t1	! block 6
	lw	t0, 0(t0)	! block 6
	blt	t0, zero, bge_else.19079	
	lw	t0, 12(s4)	! block 8
	slli	t1, s3, 2	! block 8
	add	t0, t0, t1	! block 8
	lw	t0, 0(t0)	! block 8
	bne	t0, zero, beq_else.19081	
	jal	zero, beq_cont.19082	
beq_else.19081:
	lw	t0, 24(s4)	! block 11
	lw	t0, 0(t0)	! block 11
	la	tmp, l.12832	
	flw	f0, 0(tmp)	! block 11
	fsw	f0, 0(s2)	! block 11
	fsw	f0, 4(s2)	! block 11
	fsw	f0, 8(s2)	! block 11
	lw	t2, 28(s4)	! block 11
	lw	t1, 4(s4)	! block 11
	slli	t3, t0, 2	! block 11
	lw	t0, -76(sp)	! block 11
	add	t0, t0, t3	! block 11
	lw	a0, 0(t0)	! block 11
	slli	t0, s3, 2	! block 11
	add	t0, t2, t0	! block 11
	lw	a1, 0(t0)	! block 11
	slli	t0, s3, 2	! block 11
	add	t0, t1, t0	! block 11
	lw	a2, 0(t0)	! block 11
	lw	a6, -64(sp)	! block 11
	subi	sp, sp, 80	! block 11
	sw	ra, 0(sp)	! block 11
	lw	tmp, 0(a6)	! block 11
	jalr	ra, tmp, 0	! block 11
	lw	ra, 0(sp)	! block 11
	addi	sp, sp, 80	! block 11
	lw	t0, 20(s4)	! block 11
	slli	t1, s3, 2	! block 11
	add	t0, t0, t1	! block 11
	lw	t0, 0(t0)	! block 11
	flw	f0, 0(s2)	! block 11
	fsw	f0, 0(t0)	! block 11
	flw	f0, 4(s2)	! block 11
	fsw	f0, 4(t0)	! block 11
	flw	f0, 8(s2)	! block 11
	fsw	f0, 8(t0)	! block 11
beq_cont.19082:
	addi	t0, s3, 1	! block 12
	mv	t1, s4	! block 12
	mv	s4, t1	! block 12
	mv	s3, t0	! block 12
	beq zero, zero, 	loop.14471
	jal	zero, bge_cont.19080	
bge_else.19079:
bge_cont.19080:
	jal	zero, bge_cont.19078	
bge_else.19077:
bge_cont.19078:
	subi	t1, s0, 1	! block 15
	addi	t0, s10, 1	! block 15
	li	t2, 5	! block 15
	blt	t0, t2, bge_else.19083	
	subi	t0, t0, 5	! block 16
	jal	zero, bge_cont.19084	
bge_else.19083:
bge_cont.19084:
	mv	t2, s1	! block 18
	mv	s1, t2	! block 18
	mv	s0, t1	! block 18
	mv	s10, t0	! block 18
	beq zero, zero, 	loop.14435
bge_else.19076:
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
	flw	f22, -56(sp)	! block 4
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
loop.14499:
	lw	t0, -52(sp)	! block 2
	lw	t0, 0(t0)	! block 2
	blt	s4, t0, bge_else.19085	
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
bge_else.19085:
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
	blt	t1, t0, bge_else.19086	
	li	t0, 0	! block 5
	jal	zero, bge_cont.19087	
bge_else.19086:
	blt	zero, s6, bge_else.19088	
	li	t0, 0	! block 7
	jal	zero, bge_cont.19089	
bge_else.19088:
	lw	t0, -52(sp)	! block 8
	lw	t0, 0(t0)	! block 8
	addi	t1, s4, 1	! block 8
	blt	t1, t0, bge_else.19090	
	li	t0, 0	! block 9
	jal	zero, bge_cont.19091	
bge_else.19090:
	blt	zero, s4, bge_else.19092	
	li	t0, 0	! block 11
	jal	zero, bge_cont.19093	
bge_else.19092:
	li	t0, 1	! block 12
bge_cont.19093:
bge_cont.19091:
bge_cont.19089:
bge_cont.19087:
	bne	t0, zero, beq_else.19094	
	slli	t0, s4, 2	! block 17
	add	t0, s7, t0	! block 17
	lw	s2, 0(t0)	! block 17
	li	s0, 0	! block 17
loop.14566:
	li	t0, 4	! block 19
	blt	t0, s0, bge_else.19096	
	lw	t0, 8(s2)	! block 20
	slli	t1, s0, 2	! block 20
	add	t0, t0, t1	! block 20
	lw	t0, 0(t0)	! block 20
	blt	t0, zero, bge_else.19098	
	lw	t0, 12(s2)	! block 22
	slli	t1, s0, 2	! block 22
	add	t0, t0, t1	! block 22
	lw	t0, 0(t0)	! block 22
	bne	t0, zero, beq_else.19100	
	jal	zero, beq_cont.19101	
beq_else.19100:
	lw	a6, -60(sp)	! block 25
	mv	a0, s2	! block 25
	mv	a1, s0	! block 25
	subi	sp, sp, 80	! block 25
	sw	ra, 0(sp)	! block 25
	lw	tmp, 0(a6)	! block 25
	jalr	ra, tmp, 0	! block 25
	lw	ra, 0(sp)	! block 25
	addi	sp, sp, 80	! block 25
beq_cont.19101:
	addi	s0, s0, 1	! block 26
	beq zero, zero, 	loop.14566
	jal	zero, bge_cont.19099	
bge_else.19098:
bge_cont.19099:
	jal	zero, bge_cont.19097	
bge_else.19096:
bge_cont.19097:
	jal	zero, beq_cont.19095	
beq_else.19094:
	mv	s5, s4	! block 18
	mv	s10, s6	! block 18
	lw	s8, -64(sp)	! block 18
	mv	s0, s7	! block 18
	lw	s9, -68(sp)	! block 18
	li	s2, 0	! block 18
loop.14510:
	slli	t0, s5, 2	! block 30
	add	t0, s0, t0	! block 30
	lw	t0, 0(t0)	! block 30
	li	t1, 4	! block 30
	sw	t1, -76(sp)	! block 30
	lw	t1, -76(sp)	! block 30
	blt	t1, s2, bge_else.19102	
	lw	t1, 8(t0)	! block 31
	slli	t2, s2, 2	! block 31
	add	t1, t1, t2	! block 31
	lw	t1, 0(t1)	! block 31
	blt	t1, zero, bge_else.19104	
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
	bne	t1, t2, beq_else.19106	
	slli	t1, s5, 2	! block 35
	add	t1, s9, t1	! block 35
	lw	t1, 0(t1)	! block 35
	lw	t1, 8(t1)	! block 35
	slli	t3, s2, 2	! block 35
	add	t1, t1, t3	! block 35
	lw	t1, 0(t1)	! block 35
	bne	t1, t2, beq_else.19108	
	subi	t1, s5, 1	! block 37
	slli	t1, t1, 2	! block 37
	add	t1, s0, t1	! block 37
	lw	t1, 0(t1)	! block 37
	lw	t1, 8(t1)	! block 37
	slli	t3, s2, 2	! block 37
	add	t1, t1, t3	! block 37
	lw	t1, 0(t1)	! block 37
	bne	t1, t2, beq_else.19110	
	addi	t1, s5, 1	! block 39
	slli	t1, t1, 2	! block 39
	add	t1, s0, t1	! block 39
	lw	t1, 0(t1)	! block 39
	lw	t1, 8(t1)	! block 39
	slli	t3, s2, 2	! block 39
	add	t1, t1, t3	! block 39
	lw	t1, 0(t1)	! block 39
	bne	t1, t2, beq_else.19112	
	li	t1, 1	! block 41
	jal	zero, beq_cont.19113	
beq_else.19112:
	li	t1, 0	! block 42
beq_cont.19113:
	jal	zero, beq_cont.19111	
beq_else.19110:
	li	t1, 0	! block 40
beq_cont.19111:
	jal	zero, beq_cont.19109	
beq_else.19108:
	li	t1, 0	! block 38
beq_cont.19109:
	jal	zero, beq_cont.19107	
beq_else.19106:
	li	t1, 0	! block 36
beq_cont.19107:
	bne	t1, zero, beq_else.19114	
	mv	s0, t0	! block 47
loop.14534:
	lw	t0, -76(sp)	! block 49
	blt	t0, s2, bge_else.19116	
	lw	t0, 8(s0)	! block 50
	slli	t1, s2, 2	! block 50
	add	t0, t0, t1	! block 50
	lw	t0, 0(t0)	! block 50
	blt	t0, zero, bge_else.19118	
	lw	t0, 12(s0)	! block 52
	slli	t1, s2, 2	! block 52
	add	t0, t0, t1	! block 52
	lw	t0, 0(t0)	! block 52
	bne	t0, zero, beq_else.19120	
	jal	zero, beq_cont.19121	
beq_else.19120:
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
beq_cont.19121:
	addi	t0, s2, 1	! block 56
	mv	t1, s0	! block 56
	mv	s0, t1	! block 56
	mv	s2, t0	! block 56
	beq zero, zero, 	loop.14534
	jal	zero, bge_cont.19119	
bge_else.19118:
bge_cont.19119:
	jal	zero, bge_cont.19117	
bge_else.19116:
bge_cont.19117:
	jal	zero, beq_cont.19115	
beq_else.19114:
	lw	t0, 12(t0)	! block 48
	slli	t1, s2, 2	! block 48
	add	t0, t0, t1	! block 48
	lw	t0, 0(t0)	! block 48
	bne	t0, zero, beq_else.19122	
	jal	zero, beq_cont.19123	
beq_else.19122:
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
beq_cont.19123:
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
	beq zero, zero, 	loop.14510
beq_cont.19115:
	jal	zero, bge_cont.19105	
bge_else.19104:
bge_cont.19105:
	jal	zero, bge_cont.19103	
bge_else.19102:
bge_cont.19103:
beq_cont.19095:
	li	t1, 3	! block 67
	lw	t0, -72(sp)	! block 67
	bne	t0, t1, beq_else.19124	
	flw	f0, 0(s3)	! block 68
	ftoi	a0, f0	! block 68
	li	t0, 255	! block 68
	blt	t0, a0, bge_else.19126	
	blt	a0, zero, bge_else.19128	
	jal	zero, bge_cont.19129	
bge_else.19128:
	li	a0, 0	! block 73
bge_cont.19129:
	jal	zero, bge_cont.19127	
bge_else.19126:
	li	a0, 255	! block 71
bge_cont.19127:
	subi	sp, sp, 80	! block 75
	sw	ra, 0(sp)	! block 75
	jal	ra, print_int.2536	! block 75
	lw	ra, 0(sp)	! block 75
	addi	sp, sp, 80	! block 75
	li	t0, 32	! block 75
	print_char	t0	! block 75
	flw	f0, 4(s3)	! block 75
	ftoi	a0, f0	! block 75
	li	t0, 255	! block 75
	blt	t0, a0, bge_else.19130	
	blt	a0, zero, bge_else.19132	
	jal	zero, bge_cont.19133	
bge_else.19132:
	li	a0, 0	! block 79
bge_cont.19133:
	jal	zero, bge_cont.19131	
bge_else.19130:
	li	a0, 255	! block 77
bge_cont.19131:
	subi	sp, sp, 80	! block 81
	sw	ra, 0(sp)	! block 81
	jal	ra, print_int.2536	! block 81
	lw	ra, 0(sp)	! block 81
	addi	sp, sp, 80	! block 81
	li	t0, 32	! block 81
	print_char	t0	! block 81
	flw	f0, 8(s3)	! block 81
	ftoi	a0, f0	! block 81
	li	t0, 255	! block 81
	blt	t0, a0, bge_else.19134	
	blt	a0, zero, bge_else.19136	
	jal	zero, bge_cont.19137	
bge_else.19136:
	li	a0, 0	! block 85
bge_cont.19137:
	jal	zero, bge_cont.19135	
bge_else.19134:
	li	a0, 255	! block 83
bge_cont.19135:
	subi	sp, sp, 80	! block 87
	sw	ra, 0(sp)	! block 87
	jal	ra, print_int.2536	! block 87
	lw	ra, 0(sp)	! block 87
	addi	sp, sp, 80	! block 87
	li	t0, 10	! block 87
	print_char	t0	! block 87
	jal	zero, beq_cont.19125	
beq_else.19124:
	flw	f0, 0(s3)	! block 69
	ftoi	t0, f0	! block 69
	li	t1, 255	! block 69
	blt	t1, t0, bge_else.19138	
	blt	t0, zero, bge_else.19140	
	jal	zero, bge_cont.19141	
bge_else.19140:
	li	t0, 0	! block 91
bge_cont.19141:
	jal	zero, bge_cont.19139	
bge_else.19138:
	li	t0, 255	! block 89
bge_cont.19139:
	print_char	t0	! block 93
	flw	f0, 4(s3)	! block 93
	ftoi	t0, f0	! block 93
	li	t1, 255	! block 93
	blt	t1, t0, bge_else.19142	
	blt	t0, zero, bge_else.19144	
	jal	zero, bge_cont.19145	
bge_else.19144:
	li	t0, 0	! block 97
bge_cont.19145:
	jal	zero, bge_cont.19143	
bge_else.19142:
	li	t0, 255	! block 95
bge_cont.19143:
	print_char	t0	! block 99
	flw	f0, 8(s3)	! block 99
	ftoi	t0, f0	! block 99
	li	t1, 255	! block 99
	blt	t1, t0, bge_else.19146	
	blt	t0, zero, bge_else.19148	
	jal	zero, bge_cont.19149	
bge_else.19148:
	li	t0, 0	! block 103
bge_cont.19149:
	jal	zero, bge_cont.19147	
bge_else.19146:
	li	t0, 255	! block 101
bge_cont.19147:
	print_char	t0	! block 105
beq_cont.19125:
	addi	t2, s4, 1	! block 106
	mv	t1, s6	! block 106
	lw	t3, -64(sp)	! block 106
	mv	t0, s7	! block 106
	lw	t4, -68(sp)	! block 106
	lw	t5, -72(sp)	! block 106
	mv	s4, t2	! block 106
	mv	s6, t1	! block 106
	sw	t3, -64(sp)	! block 106
	mv	s7, t0	! block 106
	sw	t4, -68(sp)	! block 106
	sw	t5, -72(sp)	! block 106
	beq zero, zero, 	loop.14499
init_line_elements.2959:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	sw	s3, -16(sp)	! block 1
	sw	s4, -20(sp)	! block 1
	sw	s5, -24(sp)	! block 1
	sw	s6, -28(sp)	! block 1
	sw	s7, -32(sp)	! block 1
	sw	s8, -36(sp)	! block 1
	sw	a0, -40(sp)	! block 1
	mv	s0, a1	! block 1
loop.14588:
	blt	s0, zero, bge_else.19150	
	li	a0, 3	! block 3
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 48	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 48	! block 3
	mv	s5, a0	! block 3
	li	a0, 3	! block 3
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 48	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 48	! block 3
	mv	a1, a0	! block 3
	li	a0, 5	! block 3
	subi	sp, sp, 48	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 48	! block 3
	mv	s4, a0	! block 3
	li	a0, 3	! block 3
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 48	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 48	! block 3
	sw	a0, 4(s4)	! block 3
	li	a0, 3	! block 3
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 48	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 48	! block 3
	sw	a0, 8(s4)	! block 3
	li	a0, 3	! block 3
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 48	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 48	! block 3
	sw	a0, 12(s4)	! block 3
	li	a0, 3	! block 3
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 48	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 48	! block 3
	sw	a0, 16(s4)	! block 3
	li	a0, 5	! block 3
	mv	a1, zero	! block 3
	subi	sp, sp, 48	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 48	! block 3
	mv	s6, a0	! block 3
	li	a0, 5	! block 3
	mv	a1, zero	! block 3
	subi	sp, sp, 48	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 48	! block 3
	mv	s8, a0	! block 3
	li	a0, 3	! block 3
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 48	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 48	! block 3
	mv	a1, a0	! block 3
	li	a0, 5	! block 3
	subi	sp, sp, 48	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 48	! block 3
	mv	s3, a0	! block 3
	li	a0, 3	! block 3
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 48	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 48	! block 3
	sw	a0, 4(s3)	! block 3
	li	a0, 3	! block 3
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 48	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 48	! block 3
	sw	a0, 8(s3)	! block 3
	li	a0, 3	! block 3
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 48	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 48	! block 3
	sw	a0, 12(s3)	! block 3
	li	a0, 3	! block 3
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 48	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 48	! block 3
	sw	a0, 16(s3)	! block 3
	li	a0, 3	! block 3
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 48	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 48	! block 3
	mv	a1, a0	! block 3
	li	a0, 5	! block 3
	subi	sp, sp, 48	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 48	! block 3
	mv	s2, a0	! block 3
	li	a0, 3	! block 3
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 48	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 48	! block 3
	sw	a0, 4(s2)	! block 3
	li	a0, 3	! block 3
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 48	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 48	! block 3
	sw	a0, 8(s2)	! block 3
	li	a0, 3	! block 3
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 48	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 48	! block 3
	sw	a0, 12(s2)	! block 3
	li	a0, 3	! block 3
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 48	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 48	! block 3
	sw	a0, 16(s2)	! block 3
	li	a0, 1	! block 3
	mv	a1, zero	! block 3
	subi	sp, sp, 48	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 48	! block 3
	mv	s7, a0	! block 3
	li	a0, 3	! block 3
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 48	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 48	! block 3
	mv	a1, a0	! block 3
	li	a0, 5	! block 3
	subi	sp, sp, 48	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 48	! block 3
	mv	s1, a0	! block 3
	li	a0, 3	! block 3
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 48	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 48	! block 3
	sw	a0, 4(s1)	! block 3
	li	a0, 3	! block 3
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 48	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 48	! block 3
	sw	a0, 8(s1)	! block 3
	li	a0, 3	! block 3
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 48	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 48	! block 3
	sw	a0, 12(s1)	! block 3
	li	a0, 3	! block 3
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 48	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 48	! block 3
	sw	a0, 16(s1)	! block 3
	mv	t0, hp	! block 3
	addi	hp, hp, 32	! block 3
	sw	s1, 28(t0)	! block 3
	sw	s7, 24(t0)	! block 3
	sw	s2, 20(t0)	! block 3
	sw	s3, 16(t0)	! block 3
	sw	s8, 12(t0)	! block 3
	sw	s6, 8(t0)	! block 3
	sw	s4, 4(t0)	! block 3
	sw	s5, 0(t0)	! block 3
	slli	t2, s0, 2	! block 3
	lw	t1, -40(sp)	! block 3
	add	t1, t1, t2	! block 3
	sw	t0, 0(t1)	! block 3
	subi	t0, s0, 1	! block 3
	lw	t1, -40(sp)	! block 3
	sw	t1, -40(sp)	! block 3
	mv	s0, t0	! block 3
	beq zero, zero, 	loop.14588
bge_else.19150:
	lw	s0, -4(sp)	! block 4
	lw	s1, -8(sp)	! block 4
	lw	s2, -12(sp)	! block 4
	lw	s3, -16(sp)	! block 4
	lw	s4, -20(sp)	! block 4
	lw	s5, -24(sp)	! block 4
	lw	s6, -28(sp)	! block 4
	lw	s7, -32(sp)	! block 4
	lw	s8, -36(sp)	! block 4
	lw	a0, -40(sp)	! block 4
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
loop.14673:
	li	t0, 5	! block 2
	blt	s2, t0, bge_else.19151	
	fsqr	f0, f22	! block 3
	fsqr	f1, f9	! block 3
	fadd	f0, f0, f1	! block 3
	la	tmp, l.12792	
	flw	f1, 0(tmp)	! block 3
	fadd	f0, f0, f1	! block 3
	fsqrt	f1, f0	! block 3
	finv	f0, f1	! block 3
	fmul	f3, f22, f0	! block 3
	finv	f0, f1	! block 3
	fmul	f4, f9, f0	! block 3
	la	tmp, l.12792	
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
bge_else.19151:
	fmul	f0, f9, f9	! block 4
	la	tmp, l.14092	
	flw	f1, 0(tmp)	! block 4
	fadd	f0, f0, f1	! block 4
	fsqrt	f25, f0	! block 4
	la	tmp, l.12792	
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
loop.14676:
	la	tmp, l.12832	
	flw	f0, 0(tmp)	! block 5
	fless	t0, f0, f8	! block 5
	bne	t0, zero, beq_else.19152	
	la	tmp, l.12892	
	flw	f0, 0(tmp)	! block 6
	fadd	f8, f0, f8	! block 6
	beq zero, zero, 	loop.14676
	jal	zero, beq_cont.19153	
beq_else.19152:
	la	tmp, l.12892	
	flw	f0, 0(tmp)	! block 7
	fless	t0, f0, f8	! block 7
	bne	t0, zero, beq_else.19154	
	jal	zero, beq_cont.19155	
beq_else.19154:
	fsub	f8, f8, f0	! block 9
	beq zero, zero, 	loop.14676
beq_cont.19155:
beq_cont.19153:
	fless	t0, f8, f24	! block 12
	bne	t0, zero, beq_else.19156	
	fsub	f8, f8, f24	! block 13
	la	tmp, l.12791	
	flw	f0, 0(tmp)	! block 13
	fless	t0, f8, f0	! block 13
	bne	t0, zero, beq_else.19158	
	fsub	f8, f24, f8	! block 15
	subi	sp, sp, 48	! block 15
	sw	ra, 0(sp)	! block 15
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 48	! block 15
	jal	zero, beq_cont.19159	
beq_else.19158:
	subi	sp, sp, 48	! block 16
	sw	ra, 0(sp)	! block 16
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 16
	lw	ra, 0(sp)	! block 16
	addi	sp, sp, 48	! block 16
beq_cont.19159:
	fneg	f23, f8	! block 17
	jal	zero, beq_cont.19157	
beq_else.19156:
	la	tmp, l.12791	
	flw	f0, 0(tmp)	! block 14
	fless	t0, f8, f0	! block 14
	bne	t0, zero, beq_else.19160	
	fsub	f8, f24, f8	! block 18
	subi	sp, sp, 48	! block 18
	sw	ra, 0(sp)	! block 18
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 18
	lw	ra, 0(sp)	! block 18
	addi	sp, sp, 48	! block 18
	fmv	f23, f8	! block 18
	jal	zero, beq_cont.19161	
beq_else.19160:
	subi	sp, sp, 48	! block 19
	sw	ra, 0(sp)	! block 19
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 19
	lw	ra, 0(sp)	! block 19
	addi	sp, sp, 48	! block 19
	fmv	f23, f8	! block 19
beq_cont.19161:
beq_cont.19157:
loop.14688:
	la	tmp, l.12832	
	flw	f0, 0(tmp)	! block 22
	fless	t0, f0, f22	! block 22
	bne	t0, zero, beq_else.19162	
	la	tmp, l.12892	
	flw	f0, 0(tmp)	! block 23
	fadd	f22, f0, f22	! block 23
	beq zero, zero, 	loop.14688
	jal	zero, beq_cont.19163	
beq_else.19162:
	la	tmp, l.12892	
	flw	f0, 0(tmp)	! block 24
	fless	t0, f0, f22	! block 24
	bne	t0, zero, beq_else.19164	
	jal	zero, beq_cont.19165	
beq_else.19164:
	fsub	f22, f22, f0	! block 26
	beq zero, zero, 	loop.14688
beq_cont.19165:
beq_cont.19163:
	fless	t0, f22, f24	! block 29
	bne	t0, zero, beq_else.19166	
	fsub	f8, f22, f24	! block 30
	la	tmp, l.12791	
	flw	f0, 0(tmp)	! block 30
	fless	t0, f8, f0	! block 30
	bne	t0, zero, beq_else.19168	
	fsub	f8, f24, f8	! block 32
	subi	sp, sp, 48	! block 32
	sw	ra, 0(sp)	! block 32
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 32
	lw	ra, 0(sp)	! block 32
	addi	sp, sp, 48	! block 32
	fneg	f8, f8	! block 32
	jal	zero, beq_cont.19169	
beq_else.19168:
	subi	sp, sp, 48	! block 33
	sw	ra, 0(sp)	! block 33
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 33
	lw	ra, 0(sp)	! block 33
	addi	sp, sp, 48	! block 33
beq_cont.19169:
	fneg	f8, f8	! block 34
	jal	zero, beq_cont.19167	
beq_else.19166:
	la	tmp, l.12791	
	flw	f0, 0(tmp)	! block 31
	fless	t0, f22, f0	! block 31
	bne	t0, zero, beq_else.19170	
	fsub	f8, f24, f22	! block 35
	subi	sp, sp, 48	! block 35
	sw	ra, 0(sp)	! block 35
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 35
	lw	ra, 0(sp)	! block 35
	addi	sp, sp, 48	! block 35
	fneg	f8, f8	! block 35
	jal	zero, beq_cont.19171	
beq_else.19170:
	fmv	f8, f22	! block 36
	subi	sp, sp, 48	! block 36
	sw	ra, 0(sp)	! block 36
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 36
	lw	ra, 0(sp)	! block 36
	addi	sp, sp, 48	! block 36
beq_cont.19171:
beq_cont.19167:
	finv	f0, f8	! block 38
	fmul	f0, f23, f0	! block 38
	fmul	f22, f25, f0	! block 38
	addi	s2, s2, 1	! block 38
	fmul	f0, f22, f22	! block 38
	la	tmp, l.14092	
	flw	f1, 0(tmp)	! block 38
	fadd	f0, f0, f1	! block 38
	fsqrt	f25, f0	! block 38
	la	tmp, l.12792	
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
loop.14703:
	la	tmp, l.12832	
	flw	f0, 0(tmp)	! block 39
	fless	t0, f0, f8	! block 39
	bne	t0, zero, beq_else.19172	
	la	tmp, l.12892	
	flw	f0, 0(tmp)	! block 40
	fadd	f8, f0, f8	! block 40
	beq zero, zero, 	loop.14703
	jal	zero, beq_cont.19173	
beq_else.19172:
	la	tmp, l.12892	
	flw	f0, 0(tmp)	! block 41
	fless	t0, f0, f8	! block 41
	bne	t0, zero, beq_else.19174	
	jal	zero, beq_cont.19175	
beq_else.19174:
	fsub	f8, f8, f0	! block 43
	beq zero, zero, 	loop.14703
beq_cont.19175:
beq_cont.19173:
	fless	t0, f8, f24	! block 46
	bne	t0, zero, beq_else.19176	
	fsub	f8, f8, f24	! block 47
	la	tmp, l.12791	
	flw	f0, 0(tmp)	! block 47
	fless	t0, f8, f0	! block 47
	bne	t0, zero, beq_else.19178	
	fsub	f8, f24, f8	! block 49
	subi	sp, sp, 48	! block 49
	sw	ra, 0(sp)	! block 49
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 49
	lw	ra, 0(sp)	! block 49
	addi	sp, sp, 48	! block 49
	jal	zero, beq_cont.19179	
beq_else.19178:
	subi	sp, sp, 48	! block 50
	sw	ra, 0(sp)	! block 50
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 50
	lw	ra, 0(sp)	! block 50
	addi	sp, sp, 48	! block 50
beq_cont.19179:
	fneg	f23, f8	! block 51
	jal	zero, beq_cont.19177	
beq_else.19176:
	la	tmp, l.12791	
	flw	f0, 0(tmp)	! block 48
	fless	t0, f8, f0	! block 48
	bne	t0, zero, beq_else.19180	
	fsub	f8, f24, f8	! block 52
	subi	sp, sp, 48	! block 52
	sw	ra, 0(sp)	! block 52
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 52
	lw	ra, 0(sp)	! block 52
	addi	sp, sp, 48	! block 52
	fmv	f23, f8	! block 52
	jal	zero, beq_cont.19181	
beq_else.19180:
	subi	sp, sp, 48	! block 53
	sw	ra, 0(sp)	! block 53
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 53
	lw	ra, 0(sp)	! block 53
	addi	sp, sp, 48	! block 53
	fmv	f23, f8	! block 53
beq_cont.19181:
beq_cont.19177:
loop.14715:
	la	tmp, l.12832	
	flw	f0, 0(tmp)	! block 56
	fless	t0, f0, f26	! block 56
	bne	t0, zero, beq_else.19182	
	la	tmp, l.12892	
	flw	f0, 0(tmp)	! block 57
	fadd	f26, f0, f26	! block 57
	beq zero, zero, 	loop.14715
	jal	zero, beq_cont.19183	
beq_else.19182:
	la	tmp, l.12892	
	flw	f0, 0(tmp)	! block 58
	fless	t0, f0, f26	! block 58
	bne	t0, zero, beq_else.19184	
	jal	zero, beq_cont.19185	
beq_else.19184:
	fsub	f26, f26, f0	! block 60
	beq zero, zero, 	loop.14715
beq_cont.19185:
beq_cont.19183:
	fless	t0, f26, f24	! block 63
	bne	t0, zero, beq_else.19186	
	fsub	f8, f26, f24	! block 64
	la	tmp, l.12791	
	flw	f0, 0(tmp)	! block 64
	fless	t0, f8, f0	! block 64
	bne	t0, zero, beq_else.19188	
	fsub	f8, f24, f8	! block 66
	subi	sp, sp, 48	! block 66
	sw	ra, 0(sp)	! block 66
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 66
	lw	ra, 0(sp)	! block 66
	addi	sp, sp, 48	! block 66
	fneg	f8, f8	! block 66
	jal	zero, beq_cont.19189	
beq_else.19188:
	subi	sp, sp, 48	! block 67
	sw	ra, 0(sp)	! block 67
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 67
	lw	ra, 0(sp)	! block 67
	addi	sp, sp, 48	! block 67
beq_cont.19189:
	fneg	f8, f8	! block 68
	jal	zero, beq_cont.19187	
beq_else.19186:
	la	tmp, l.12791	
	flw	f0, 0(tmp)	! block 65
	fless	t0, f26, f0	! block 65
	bne	t0, zero, beq_else.19190	
	fsub	f8, f24, f26	! block 69
	subi	sp, sp, 48	! block 69
	sw	ra, 0(sp)	! block 69
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 69
	lw	ra, 0(sp)	! block 69
	addi	sp, sp, 48	! block 69
	fneg	f8, f8	! block 69
	jal	zero, beq_cont.19191	
beq_else.19190:
	fmv	f8, f26	! block 70
	subi	sp, sp, 48	! block 70
	sw	ra, 0(sp)	! block 70
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 70
	lw	ra, 0(sp)	! block 70
	addi	sp, sp, 48	! block 70
beq_cont.19191:
beq_cont.19187:
	finv	f0, f8	! block 72
	fmul	f0, f23, f0	! block 72
	fmul	f9, f25, f0	! block 72
	mv	t2, s2	! block 72
	mv	t1, s1	! block 72
	mv	t0, s0	! block 72
	mv	s2, t2	! block 72
	mv	s1, t1	! block 72
	mv	s0, t0	! block 72
	beq zero, zero, 	loop.14673
calc_dirvecs.2977:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	sw	s3, -16(sp)	! block 1
	fsw	f20, -20(sp)	! block 1
	fmv	f20, f8	! block 1
	lw	s3, 4(a6)	! block 1
	mv	s2, a0	! block 1
	mv	s1, a1	! block 1
	mv	s0, a2	! block 1
loop.14763:
	blt	s2, zero, bge_else.19192	
	itof	f0, s2	! block 3
	la	tmp, l.14764	
	flw	f1, 0(tmp)	! block 3
	fmul	f0, f0, f1	! block 3
	la	tmp, l.14765	
	flw	f1, 0(tmp)	! block 3
	fsub	f10, f0, f1	! block 3
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 3
	mv	a6, s3	! block 3
	mv	a0, zero	! block 3
	mv	a1, s1	! block 3
	mv	a2, s0	! block 3
	fmv	f9, f8	! block 3
	fmv	f11, f20	! block 3
	subi	sp, sp, 24	! block 3
	sw	ra, 0(sp)	! block 3
	lw	tmp, 0(a6)	! block 3
	jalr	ra, tmp, 0	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 24	! block 3
	itof	f0, s2	! block 3
	la	tmp, l.14764	
	flw	f1, 0(tmp)	! block 3
	fmul	f0, f0, f1	! block 3
	la	tmp, l.14092	
	flw	f1, 0(tmp)	! block 3
	fadd	f10, f0, f1	! block 3
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 3
	addi	a2, s0, 2	! block 3
	mv	a6, s3	! block 3
	mv	a0, zero	! block 3
	mv	a1, s1	! block 3
	fmv	f9, f8	! block 3
	fmv	f11, f20	! block 3
	subi	sp, sp, 24	! block 3
	sw	ra, 0(sp)	! block 3
	lw	tmp, 0(a6)	! block 3
	jalr	ra, tmp, 0	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 24	! block 3
	subi	t2, s2, 1	! block 3
	addi	t1, s1, 1	! block 3
	li	t0, 5	! block 3
	blt	t1, t0, bge_else.19193	
	subi	t1, t1, 5	! block 5
	jal	zero, bge_cont.19194	
bge_else.19193:
bge_cont.19194:
	mv	t0, s0	! block 7
	mv	s2, t2	! block 7
	mv	s1, t1	! block 7
	mv	s0, t0	! block 7
	beq zero, zero, 	loop.14763
bge_else.19192:
	lw	s0, -4(sp)	! block 4
	lw	s1, -8(sp)	! block 4
	lw	s2, -12(sp)	! block 4
	lw	s3, -16(sp)	! block 4
	flw	f20, -20(sp)	! block 4
	ret
create_dirvecs.2991:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	sw	s3, -16(sp)	! block 1
	sw	s4, -20(sp)	! block 1
	sw	s5, -24(sp)	! block 1
	lw	s4, 8(a6)	! block 1
	lw	s1, 4(a6)	! block 1
	mv	s2, a0	! block 1
loop.14784:
	blt	s2, zero, bge_else.19195	
	li	s0, 120	! block 3
	li	a0, 3	! block 3
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 32	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 32	! block 3
	mv	s3, a0	! block 3
	lw	a0, 0(s4)	! block 3
	mv	a1, s3	! block 3
	subi	sp, sp, 32	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 32	! block 3
	mv	a1, hp	! block 3
	addi	hp, hp, 8	! block 3
	sw	a0, 4(a1)	! block 3
	sw	s3, 0(a1)	! block 3
	mv	a0, s0	! block 3
	subi	sp, sp, 32	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 32	! block 3
	slli	t0, s2, 2	! block 3
	add	t0, s1, t0	! block 3
	sw	a0, 0(t0)	! block 3
	slli	t0, s2, 2	! block 3
	add	t0, s1, t0	! block 3
	lw	t0, 0(t0)	! block 3
	mv	s0, t0	! block 3
	li	s3, 118	! block 3
loop.14797:
	blt	s3, zero, bge_else.19196	
	li	a0, 3	! block 6
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 6
	subi	sp, sp, 32	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, min_caml_create_float_array	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 32	! block 6
	mv	s5, a0	! block 6
	lw	a0, 0(s4)	! block 6
	mv	a1, s5	! block 6
	subi	sp, sp, 32	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, min_caml_create_array	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 32	! block 6
	mv	t0, hp	! block 6
	addi	hp, hp, 8	! block 6
	sw	a0, 4(t0)	! block 6
	sw	s5, 0(t0)	! block 6
	slli	t1, s3, 2	! block 6
	add	t1, s0, t1	! block 6
	sw	t0, 0(t1)	! block 6
	subi	t0, s3, 1	! block 6
	mv	t1, s0	! block 6
	mv	s0, t1	! block 6
	mv	s3, t0	! block 6
	beq zero, zero, 	loop.14797
	jal	zero, bge_cont.19197	
bge_else.19196:
bge_cont.19197:
	subi	t0, s2, 1	! block 9
	mv	s2, t0	! block 9
	beq zero, zero, 	loop.14784
bge_else.19195:
	lw	s0, -4(sp)	! block 4
	lw	s1, -8(sp)	! block 4
	lw	s2, -12(sp)	! block 4
	lw	s3, -16(sp)	! block 4
	lw	s4, -20(sp)	! block 4
	lw	s5, -24(sp)	! block 4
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
	la	tmp, l.12792	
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
	la	tmp, l.12832	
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
loop.14828:
	blt	s5, zero, bge_else.19198	
	slli	t0, s5, 2	! block 3
	add	t0, s4, t0	! block 3
	lw	a1, 0(t0)	! block 3
	lw	s6, 4(s1)	! block 3
	lw	a0, 0(s1)	! block 3
	lw	t1, 4(a1)	! block 3
	bne	t1, s0, beq_else.19200	
	subi	sp, sp, 80	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, setup_rect_table.2762	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 80	! block 5
	slli	t0, s5, 2	! block 5
	add	t0, s6, t0	! block 5
	sw	a0, 0(t0)	! block 5
	jal	zero, beq_cont.19201	
beq_else.19200:
	li	t0, 2	! block 6
	bne	t1, t0, beq_else.19202	
	subi	sp, sp, 80	! block 7
	sw	ra, 0(sp)	! block 7
	jal	ra, setup_surface_table.2765	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 80	! block 7
	slli	t0, s5, 2	! block 7
	add	t0, s6, t0	! block 7
	sw	a0, 0(t0)	! block 7
	jal	zero, beq_cont.19203	
beq_else.19202:
	subi	sp, sp, 80	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, setup_second_table.2768	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 80	! block 8
	slli	t0, s5, 2	! block 8
	add	t0, s6, t0	! block 8
	sw	a0, 0(t0)	! block 8
beq_cont.19203:
beq_cont.19201:
	subi	t0, s5, 1	! block 10
	mv	t1, s1	! block 10
	mv	s1, t1	! block 10
	mv	s5, t0	! block 10
	beq zero, zero, 	loop.14828
	jal	zero, bge_cont.19199	
bge_else.19198:
bge_cont.19199:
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
	la	tmp, l.12832	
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
loop.14859:
	blt	s5, zero, bge_else.19204	
	slli	t0, s5, 2	! block 14
	add	t0, s4, t0	! block 14
	lw	a1, 0(t0)	! block 14
	lw	s6, 4(s1)	! block 14
	lw	a0, 0(s1)	! block 14
	lw	t1, 4(a1)	! block 14
	bne	t1, s0, beq_else.19206	
	subi	sp, sp, 88	! block 16
	sw	ra, 0(sp)	! block 16
	jal	ra, setup_rect_table.2762	! block 16
	lw	ra, 0(sp)	! block 16
	addi	sp, sp, 88	! block 16
	slli	t0, s5, 2	! block 16
	add	t0, s6, t0	! block 16
	sw	a0, 0(t0)	! block 16
	jal	zero, beq_cont.19207	
beq_else.19206:
	li	t0, 2	! block 17
	bne	t1, t0, beq_else.19208	
	subi	sp, sp, 88	! block 18
	sw	ra, 0(sp)	! block 18
	jal	ra, setup_surface_table.2765	! block 18
	lw	ra, 0(sp)	! block 18
	addi	sp, sp, 88	! block 18
	slli	t0, s5, 2	! block 18
	add	t0, s6, t0	! block 18
	sw	a0, 0(t0)	! block 18
	jal	zero, beq_cont.19209	
beq_else.19208:
	subi	sp, sp, 88	! block 19
	sw	ra, 0(sp)	! block 19
	jal	ra, setup_second_table.2768	! block 19
	lw	ra, 0(sp)	! block 19
	addi	sp, sp, 88	! block 19
	slli	t0, s5, 2	! block 19
	add	t0, s6, t0	! block 19
	sw	a0, 0(t0)	! block 19
beq_cont.19209:
beq_cont.19207:
	subi	t0, s5, 1	! block 21
	mv	t1, s1	! block 21
	mv	s1, t1	! block 21
	mv	s5, t0	! block 21
	beq zero, zero, 	loop.14859
	jal	zero, bge_cont.19205	
bge_else.19204:
bge_cont.19205:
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
	la	tmp, l.12832	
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
loop.14890:
	blt	s2, zero, bge_else.19210	
	slli	t0, s2, 2	! block 25
	add	t0, s4, t0	! block 25
	lw	a1, 0(t0)	! block 25
	lw	s3, 4(s1)	! block 25
	lw	a0, 0(s1)	! block 25
	lw	t1, 4(a1)	! block 25
	bne	t1, s0, beq_else.19212	
	subi	sp, sp, 88	! block 27
	sw	ra, 0(sp)	! block 27
	jal	ra, setup_rect_table.2762	! block 27
	lw	ra, 0(sp)	! block 27
	addi	sp, sp, 88	! block 27
	slli	t0, s2, 2	! block 27
	add	t0, s3, t0	! block 27
	sw	a0, 0(t0)	! block 27
	jal	zero, beq_cont.19213	
beq_else.19212:
	li	t0, 2	! block 28
	bne	t1, t0, beq_else.19214	
	subi	sp, sp, 88	! block 29
	sw	ra, 0(sp)	! block 29
	jal	ra, setup_surface_table.2765	! block 29
	lw	ra, 0(sp)	! block 29
	addi	sp, sp, 88	! block 29
	slli	t0, s2, 2	! block 29
	add	t0, s3, t0	! block 29
	sw	a0, 0(t0)	! block 29
	jal	zero, beq_cont.19215	
beq_else.19214:
	subi	sp, sp, 88	! block 30
	sw	ra, 0(sp)	! block 30
	jal	ra, setup_second_table.2768	! block 30
	lw	ra, 0(sp)	! block 30
	addi	sp, sp, 88	! block 30
	slli	t0, s2, 2	! block 30
	add	t0, s3, t0	! block 30
	sw	a0, 0(t0)	! block 30
beq_cont.19215:
beq_cont.19213:
	subi	t0, s2, 1	! block 32
	mv	t1, s1	! block 32
	mv	s1, t1	! block 32
	mv	s2, t0	! block 32
	beq zero, zero, 	loop.14890
	jal	zero, bge_cont.19211	
bge_else.19210:
bge_cont.19211:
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
	la	tmp, l.12792	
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
	la	tmp, l.12793	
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
	la	tmp, l.12832	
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
loop.14932:
	blt	s3, zero, bge_else.19216	
	slli	t0, s3, 2	! block 3
	add	t0, s6, t0	! block 3
	lw	a1, 0(t0)	! block 3
	lw	s4, 4(s1)	! block 3
	lw	a0, 0(s1)	! block 3
	lw	t1, 4(a1)	! block 3
	bne	t1, s0, beq_else.19218	
	subi	sp, sp, 64	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, setup_rect_table.2762	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 64	! block 5
	slli	t0, s3, 2	! block 5
	add	t0, s4, t0	! block 5
	sw	a0, 0(t0)	! block 5
	jal	zero, beq_cont.19219	
beq_else.19218:
	li	t0, 2	! block 6
	bne	t1, t0, beq_else.19220	
	subi	sp, sp, 64	! block 7
	sw	ra, 0(sp)	! block 7
	jal	ra, setup_surface_table.2765	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 64	! block 7
	slli	t0, s3, 2	! block 7
	add	t0, s4, t0	! block 7
	sw	a0, 0(t0)	! block 7
	jal	zero, beq_cont.19221	
beq_else.19220:
	subi	sp, sp, 64	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, setup_second_table.2768	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 64	! block 8
	slli	t0, s3, 2	! block 8
	add	t0, s4, t0	! block 8
	sw	a0, 0(t0)	! block 8
beq_cont.19221:
beq_cont.19219:
	subi	t0, s3, 1	! block 10
	mv	t1, s1	! block 10
	mv	s1, t1	! block 10
	mv	s3, t0	! block 10
	beq zero, zero, 	loop.14932
	jal	zero, bge_cont.19217	
bge_else.19216:
bge_cont.19217:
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
	lw	t0, 88(a6)	! block 1
	sw	t0, -52(sp)	! block 1
	lw	t0, 84(a6)	! block 1
	sw	t0, -56(sp)	! block 1
	lw	t0, 80(a6)	! block 1
	sw	t0, -60(sp)	! block 1
	lw	s4, 76(a6)	! block 1
	lw	s7, 72(a6)	! block 1
	lw	t0, 68(a6)	! block 1
	sw	t0, -64(sp)	! block 1
	lw	t0, 64(a6)	! block 1
	sw	t0, -68(sp)	! block 1
	lw	t0, 60(a6)	! block 1
	sw	t0, -72(sp)	! block 1
	lw	s1, 56(a6)	! block 1
	lw	t0, 52(a6)	! block 1
	sw	t0, -76(sp)	! block 1
	lw	t0, 48(a6)	! block 1
	sw	t0, -80(sp)	! block 1
	lw	t0, 44(a6)	! block 1
	sw	t0, -84(sp)	! block 1
	lw	t0, 40(a6)	! block 1
	sw	t0, -88(sp)	! block 1
	lw	s9, 36(a6)	! block 1
	lw	t0, 32(a6)	! block 1
	sw	t0, -92(sp)	! block 1
	lw	t0, 28(a6)	! block 1
	sw	t0, -96(sp)	! block 1
	lw	s8, 24(a6)	! block 1
	lw	t0, 20(a6)	! block 1
	sw	t0, -100(sp)	! block 1
	lw	t0, 16(a6)	! block 1
	sw	t0, -104(sp)	! block 1
	lw	t0, 12(a6)	! block 1
	sw	t0, -108(sp)	! block 1
	lw	s3, 8(a6)	! block 1
	lw	s2, 4(a6)	! block 1
	sw	a0, 0(s8)	! block 1
	sw	a1, 4(s8)	! block 1
	srai	t1, a0, 1	! block 1
	lw	t0, -100(sp)	! block 1
	sw	t1, 0(t0)	! block 1
	srai	t1, a1, 1	! block 1
	lw	t0, -100(sp)	! block 1
	sw	t1, 4(t0)	! block 1
	la	tmp, l.14955	
	flw	f0, 0(tmp)	! block 1
	itof	f1, a0	! block 1
	finv	f1, f1	! block 1
	fmul	f0, f0, f1	! block 1
	lw	t0, -68(sp)	! block 1
	fsw	f0, 0(t0)	! block 1
	lw	t0, 0(s8)	! block 1
	sw	t0, -112(sp)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 120	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 120	! block 1
	sw	a0, -116(sp)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 120	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 120	! block 1
	mv	a1, a0	! block 1
	li	a0, 5	! block 1
	subi	sp, sp, 120	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 120	! block 1
	mv	s0, a0	! block 1
	li	a0, 3	! block 1
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 120	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 120	! block 1
	sw	a0, 4(s0)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 120	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 120	! block 1
	sw	a0, 8(s0)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 120	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 120	! block 1
	sw	a0, 12(s0)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 120	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 120	! block 1
	sw	a0, 16(s0)	! block 1
	li	a0, 5	! block 1
	mv	a1, zero	! block 1
	subi	sp, sp, 120	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 120	! block 1
	sw	a0, -120(sp)	! block 1
	li	a0, 5	! block 1
	mv	a1, zero	! block 1
	subi	sp, sp, 128	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 128	! block 1
	sw	a0, -124(sp)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 128	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 128	! block 1
	mv	a1, a0	! block 1
	li	a0, 5	! block 1
	subi	sp, sp, 128	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 128	! block 1
	mv	s5, a0	! block 1
	li	a0, 3	! block 1
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 128	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 128	! block 1
	sw	a0, 4(s5)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 128	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 128	! block 1
	sw	a0, 8(s5)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 128	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 128	! block 1
	sw	a0, 12(s5)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 128	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 128	! block 1
	sw	a0, 16(s5)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 128	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 128	! block 1
	mv	a1, a0	! block 1
	li	a0, 5	! block 1
	subi	sp, sp, 128	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 128	! block 1
	mv	s6, a0	! block 1
	li	a0, 3	! block 1
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 128	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 128	! block 1
	sw	a0, 4(s6)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 128	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 128	! block 1
	sw	a0, 8(s6)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 128	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 128	! block 1
	sw	a0, 12(s6)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 128	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 128	! block 1
	sw	a0, 16(s6)	! block 1
	li	a0, 1	! block 1
	mv	a1, zero	! block 1
	subi	sp, sp, 128	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 128	! block 1
	sw	a0, -128(sp)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 136	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 136	! block 1
	mv	a1, a0	! block 1
	li	a0, 5	! block 1
	subi	sp, sp, 136	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 136	! block 1
	mv	s10, a0	! block 1
	li	a0, 3	! block 1
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 136	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 136	! block 1
	sw	a0, 4(s10)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 136	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 136	! block 1
	sw	a0, 8(s10)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 136	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 136	! block 1
	sw	a0, 12(s10)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 136	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 136	! block 1
	sw	a0, 16(s10)	! block 1
	mv	a1, hp	! block 1
	addi	hp, hp, 32	! block 1
	sw	s10, 28(a1)	! block 1
	lw	t0, -128(sp)	! block 1
	sw	t0, 24(a1)	! block 1
	sw	s6, 20(a1)	! block 1
	sw	s5, 16(a1)	! block 1
	lw	t0, -124(sp)	! block 1
	sw	t0, 12(a1)	! block 1
	lw	t0, -120(sp)	! block 1
	sw	t0, 8(a1)	! block 1
	sw	s0, 4(a1)	! block 1
	lw	t0, -116(sp)	! block 1
	sw	t0, 0(a1)	! block 1
	lw	a0, -112(sp)	! block 1
	subi	sp, sp, 136	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 136	! block 1
	lw	t0, 0(s8)	! block 1
	subi	a1, t0, 2	! block 1
	subi	sp, sp, 136	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, init_line_elements.2959	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 136	! block 1
	sw	a0, -132(sp)	! block 1
	lw	t0, 0(s8)	! block 1
	sw	t0, -136(sp)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 144	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 144	! block 1
	sw	a0, -140(sp)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 144	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 144	! block 1
	mv	a1, a0	! block 1
	li	a0, 5	! block 1
	subi	sp, sp, 144	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 144	! block 1
	mv	s0, a0	! block 1
	li	a0, 3	! block 1
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 144	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 144	! block 1
	sw	a0, 4(s0)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 144	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 144	! block 1
	sw	a0, 8(s0)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 144	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 144	! block 1
	sw	a0, 12(s0)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 144	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 144	! block 1
	sw	a0, 16(s0)	! block 1
	li	a0, 5	! block 1
	mv	a1, zero	! block 1
	subi	sp, sp, 144	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 144	! block 1
	sw	a0, -144(sp)	! block 1
	li	a0, 5	! block 1
	mv	a1, zero	! block 1
	subi	sp, sp, 152	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 152	! block 1
	sw	a0, -148(sp)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 152	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 152	! block 1
	mv	a1, a0	! block 1
	li	a0, 5	! block 1
	subi	sp, sp, 152	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 152	! block 1
	mv	s5, a0	! block 1
	li	a0, 3	! block 1
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 152	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 152	! block 1
	sw	a0, 4(s5)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 152	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 152	! block 1
	sw	a0, 8(s5)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 152	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 152	! block 1
	sw	a0, 12(s5)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 152	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 152	! block 1
	sw	a0, 16(s5)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 152	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 152	! block 1
	mv	a1, a0	! block 1
	li	a0, 5	! block 1
	subi	sp, sp, 152	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 152	! block 1
	mv	s6, a0	! block 1
	li	a0, 3	! block 1
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 152	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 152	! block 1
	sw	a0, 4(s6)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 152	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 152	! block 1
	sw	a0, 8(s6)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 152	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 152	! block 1
	sw	a0, 12(s6)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 152	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 152	! block 1
	sw	a0, 16(s6)	! block 1
	li	a0, 1	! block 1
	mv	a1, zero	! block 1
	subi	sp, sp, 152	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 152	! block 1
	sw	a0, -152(sp)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 160	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 160	! block 1
	mv	a1, a0	! block 1
	li	a0, 5	! block 1
	subi	sp, sp, 160	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 160	! block 1
	mv	s10, a0	! block 1
	li	a0, 3	! block 1
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 160	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 160	! block 1
	sw	a0, 4(s10)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 160	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 160	! block 1
	sw	a0, 8(s10)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 160	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 160	! block 1
	sw	a0, 12(s10)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 160	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 160	! block 1
	sw	a0, 16(s10)	! block 1
	mv	a1, hp	! block 1
	addi	hp, hp, 32	! block 1
	sw	s10, 28(a1)	! block 1
	lw	t0, -152(sp)	! block 1
	sw	t0, 24(a1)	! block 1
	sw	s6, 20(a1)	! block 1
	sw	s5, 16(a1)	! block 1
	lw	t0, -148(sp)	! block 1
	sw	t0, 12(a1)	! block 1
	lw	t0, -144(sp)	! block 1
	sw	t0, 8(a1)	! block 1
	sw	s0, 4(a1)	! block 1
	lw	t0, -140(sp)	! block 1
	sw	t0, 0(a1)	! block 1
	lw	a0, -136(sp)	! block 1
	subi	sp, sp, 160	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 160	! block 1
	lw	t0, 0(s8)	! block 1
	subi	a1, t0, 2	! block 1
	subi	sp, sp, 160	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, init_line_elements.2959	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 160	! block 1
	sw	a0, -156(sp)	! block 1
	lw	t0, 0(s8)	! block 1
	sw	t0, -160(sp)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 168	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 168	! block 1
	sw	a0, -164(sp)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 168	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 168	! block 1
	mv	a1, a0	! block 1
	li	a0, 5	! block 1
	subi	sp, sp, 168	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 168	! block 1
	mv	s0, a0	! block 1
	li	a0, 3	! block 1
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 168	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 168	! block 1
	sw	a0, 4(s0)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 168	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 168	! block 1
	sw	a0, 8(s0)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 168	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 168	! block 1
	sw	a0, 12(s0)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 168	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 168	! block 1
	sw	a0, 16(s0)	! block 1
	li	a0, 5	! block 1
	mv	a1, zero	! block 1
	subi	sp, sp, 168	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 168	! block 1
	sw	a0, -168(sp)	! block 1
	li	a0, 5	! block 1
	mv	a1, zero	! block 1
	subi	sp, sp, 176	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 176	! block 1
	sw	a0, -172(sp)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 176	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 176	! block 1
	mv	a1, a0	! block 1
	li	a0, 5	! block 1
	subi	sp, sp, 176	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 176	! block 1
	mv	s5, a0	! block 1
	li	a0, 3	! block 1
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 176	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 176	! block 1
	sw	a0, 4(s5)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 176	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 176	! block 1
	sw	a0, 8(s5)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 176	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 176	! block 1
	sw	a0, 12(s5)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 176	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 176	! block 1
	sw	a0, 16(s5)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 176	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 176	! block 1
	mv	a1, a0	! block 1
	li	a0, 5	! block 1
	subi	sp, sp, 176	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 176	! block 1
	mv	s6, a0	! block 1
	li	a0, 3	! block 1
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 176	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 176	! block 1
	sw	a0, 4(s6)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 176	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 176	! block 1
	sw	a0, 8(s6)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 176	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 176	! block 1
	sw	a0, 12(s6)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 176	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 176	! block 1
	sw	a0, 16(s6)	! block 1
	li	a0, 1	! block 1
	mv	a1, zero	! block 1
	subi	sp, sp, 176	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 176	! block 1
	sw	a0, -176(sp)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 184	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 184	! block 1
	mv	a1, a0	! block 1
	li	a0, 5	! block 1
	subi	sp, sp, 184	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 184	! block 1
	mv	s10, a0	! block 1
	li	a0, 3	! block 1
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 184	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 184	! block 1
	sw	a0, 4(s10)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 184	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 184	! block 1
	sw	a0, 8(s10)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 184	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 184	! block 1
	sw	a0, 12(s10)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 184	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 184	! block 1
	sw	a0, 16(s10)	! block 1
	mv	a1, hp	! block 1
	addi	hp, hp, 32	! block 1
	sw	s10, 28(a1)	! block 1
	lw	t0, -176(sp)	! block 1
	sw	t0, 24(a1)	! block 1
	sw	s6, 20(a1)	! block 1
	sw	s5, 16(a1)	! block 1
	lw	t0, -172(sp)	! block 1
	sw	t0, 12(a1)	! block 1
	lw	t0, -168(sp)	! block 1
	sw	t0, 8(a1)	! block 1
	sw	s0, 4(a1)	! block 1
	lw	t0, -164(sp)	! block 1
	sw	t0, 0(a1)	! block 1
	lw	a0, -160(sp)	! block 1
	subi	sp, sp, 184	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 184	! block 1
	lw	t0, 0(s8)	! block 1
	subi	a1, t0, 2	! block 1
	subi	sp, sp, 184	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, init_line_elements.2959	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 184	! block 1
	sw	a0, -180(sp)	! block 1
	lw	a6, -72(sp)	! block 1
	subi	sp, sp, 184	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(a6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 184	! block 1
	lw	a6, -76(sp)	! block 1
	subi	sp, sp, 184	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(a6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 184	! block 1
	li	s0, 0	! block 1
loop.15221:
	li	t0, 60	! block 2
	blt	s0, t0, bge_else.19222	
	jal	zero, bge_cont.19223	
bge_else.19222:
	mv	a6, s1	! block 4
	mv	a0, s0	! block 4
	subi	sp, sp, 184	! block 4
	sw	ra, 0(sp)	! block 4
	lw	tmp, 0(a6)	! block 4
	jalr	ra, tmp, 0	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 184	! block 4
	bne	a0, zero, beq_else.19224	
	sw	s0, 0(s9)	! block 5
	jal	zero, beq_cont.19225	
beq_else.19224:
	addi	t0, s0, 1	! block 6
	mv	s0, t0	! block 6
	beq zero, zero, 	loop.15221
beq_cont.19225:
bge_cont.19223:
	li	s1, 0	! block 9
loop.15225:
	read_int	s0	! block 10
	li	a1, -1	! block 10
	bne	s0, a1, beq_else.19226	
	li	a0, 1	! block 11
	subi	sp, sp, 184	! block 11
	sw	ra, 0(sp)	! block 11
	jal	ra, min_caml_create_array	! block 11
	lw	ra, 0(sp)	! block 11
	addi	sp, sp, 184	! block 11
	jal	zero, beq_cont.19227	
beq_else.19226:
	li	a0, 1	! block 12
	subi	sp, sp, 184	! block 12
	sw	ra, 0(sp)	! block 12
	jal	ra, read_net_item.2670	! block 12
	lw	ra, 0(sp)	! block 12
	addi	sp, sp, 184	! block 12
	sw	s0, 0(a0)	! block 12
beq_cont.19227:
	lw	t0, 0(a0)	! block 13
	li	t1, -1	! block 13
	bne	t0, t1, beq_else.19228	
	jal	zero, beq_cont.19229	
beq_else.19228:
	slli	t0, s1, 2	! block 15
	add	t0, s2, t0	! block 15
	sw	a0, 0(t0)	! block 15
	addi	t0, s1, 1	! block 15
	mv	s1, t0	! block 15
	beq zero, zero, 	loop.15225
beq_cont.19229:
	mv	a0, zero	! block 17
	subi	sp, sp, 184	! block 17
	sw	ra, 0(sp)	! block 17
	jal	ra, read_or_network.2672	! block 17
	lw	ra, 0(sp)	! block 17
	addi	sp, sp, 184	! block 17
	lw	t0, -84(sp)	! block 17
	sw	a0, 0(t0)	! block 17
	li	t0, 80	! block 17
	print_char	t0	! block 17
	lw	t0, -48(sp)	! block 17
	addi	t0, t0, 48	! block 17
	print_char	t0	! block 17
	li	t0, 10	! block 17
	print_char	t0	! block 17
	lw	a0, 0(s8)	! block 17
	subi	sp, sp, 184	! block 17
	sw	ra, 0(sp)	! block 17
	jal	ra, print_int.2536	! block 17
	lw	ra, 0(sp)	! block 17
	addi	sp, sp, 184	! block 17
	li	t0, 32	! block 17
	print_char	t0	! block 17
	lw	a0, 4(s8)	! block 17
	subi	sp, sp, 184	! block 17
	sw	ra, 0(sp)	! block 17
	jal	ra, print_int.2536	! block 17
	lw	ra, 0(sp)	! block 17
	addi	sp, sp, 184	! block 17
	li	t0, 32	! block 17
	print_char	t0	! block 17
	li	a0, 255	! block 17
	subi	sp, sp, 184	! block 17
	sw	ra, 0(sp)	! block 17
	jal	ra, print_int.2536	! block 17
	lw	ra, 0(sp)	! block 17
	addi	sp, sp, 184	! block 17
	li	t0, 10	! block 17
	print_char	t0	! block 17
	li	a0, 4	! block 17
	lw	a6, -108(sp)	! block 17
	subi	sp, sp, 184	! block 17
	sw	ra, 0(sp)	! block 17
	lw	tmp, 0(a6)	! block 17
	jalr	ra, tmp, 0	! block 17
	lw	ra, 0(sp)	! block 17
	addi	sp, sp, 184	! block 17
	li	s2, 9	! block 17
	li	s0, 0	! block 17
	li	s1, 0	! block 17
loop.15241:
	blt	s2, zero, bge_else.19230	
	itof	f0, s2	! block 19
	la	tmp, l.14764	
	flw	f1, 0(tmp)	! block 19
	fmul	f0, f0, f1	! block 19
	la	tmp, l.14765	
	flw	f1, 0(tmp)	! block 19
	fsub	f8, f0, f1	! block 19
	li	a0, 4	! block 19
	mv	a6, s3	! block 19
	mv	a1, s0	! block 19
	mv	a2, s1	! block 19
	subi	sp, sp, 184	! block 19
	sw	ra, 0(sp)	! block 19
	lw	tmp, 0(a6)	! block 19
	jalr	ra, tmp, 0	! block 19
	lw	ra, 0(sp)	! block 19
	addi	sp, sp, 184	! block 19
	subi	t2, s2, 1	! block 19
	addi	t1, s0, 2	! block 19
	li	t0, 5	! block 19
	blt	t1, t0, bge_else.19232	
	subi	t1, t1, 5	! block 21
	jal	zero, bge_cont.19233	
bge_else.19232:
bge_cont.19233:
	addi	t0, s1, 4	! block 23
	mv	s2, t2	! block 23
	mv	s0, t1	! block 23
	mv	s1, t0	! block 23
	beq zero, zero, 	loop.15241
	jal	zero, bge_cont.19231	
bge_else.19230:
bge_cont.19231:
	li	s1, 4	! block 25
loop.15249:
	blt	s1, zero, bge_else.19234	
	slli	t1, s1, 2	! block 27
	lw	t0, -104(sp)	! block 27
	add	t0, t0, t1	! block 27
	lw	t0, 0(t0)	! block 27
	mv	s6, t0	! block 27
	li	s2, 119	! block 27
loop.15251:
	blt	s2, zero, bge_else.19236	
	slli	t0, s2, 2	! block 30
	add	t0, s6, t0	! block 30
	lw	t0, 0(t0)	! block 30
	lw	t1, 0(s9)	! block 30
	li	s10, 1	! block 30
	subi	t1, t1, 1	! block 30
	mv	s0, t0	! block 30
	mv	s3, t1	! block 30
loop.15254:
	blt	s3, zero, bge_else.19238	
	slli	t1, s3, 2	! block 33
	lw	t0, -88(sp)	! block 33
	add	t0, t0, t1	! block 33
	lw	a1, 0(t0)	! block 33
	lw	s5, 4(s0)	! block 33
	lw	a0, 0(s0)	! block 33
	lw	t1, 4(a1)	! block 33
	bne	t1, s10, beq_else.19240	
	subi	sp, sp, 184	! block 35
	sw	ra, 0(sp)	! block 35
	jal	ra, setup_rect_table.2762	! block 35
	lw	ra, 0(sp)	! block 35
	addi	sp, sp, 184	! block 35
	slli	t0, s3, 2	! block 35
	add	t0, s5, t0	! block 35
	sw	a0, 0(t0)	! block 35
	jal	zero, beq_cont.19241	
beq_else.19240:
	li	t0, 2	! block 36
	bne	t1, t0, beq_else.19242	
	subi	sp, sp, 184	! block 37
	sw	ra, 0(sp)	! block 37
	jal	ra, setup_surface_table.2765	! block 37
	lw	ra, 0(sp)	! block 37
	addi	sp, sp, 184	! block 37
	slli	t0, s3, 2	! block 37
	add	t0, s5, t0	! block 37
	sw	a0, 0(t0)	! block 37
	jal	zero, beq_cont.19243	
beq_else.19242:
	subi	sp, sp, 184	! block 38
	sw	ra, 0(sp)	! block 38
	jal	ra, setup_second_table.2768	! block 38
	lw	ra, 0(sp)	! block 38
	addi	sp, sp, 184	! block 38
	slli	t0, s3, 2	! block 38
	add	t0, s5, t0	! block 38
	sw	a0, 0(t0)	! block 38
beq_cont.19243:
beq_cont.19241:
	subi	t0, s3, 1	! block 40
	mv	t1, s0	! block 40
	mv	s0, t1	! block 40
	mv	s3, t0	! block 40
	beq zero, zero, 	loop.15254
	jal	zero, bge_cont.19239	
bge_else.19238:
bge_cont.19239:
	subi	t0, s2, 1	! block 42
	mv	t1, s6	! block 42
	mv	s6, t1	! block 42
	mv	s2, t0	! block 42
	beq zero, zero, 	loop.15251
	jal	zero, bge_cont.19237	
bge_else.19236:
bge_cont.19237:
	subi	t0, s1, 1	! block 44
	mv	s1, t0	! block 44
	beq zero, zero, 	loop.15249
	jal	zero, bge_cont.19235	
bge_else.19234:
bge_cont.19235:
	lw	t0, -96(sp)	! block 46
	flw	f0, 0(t0)	! block 46
	lw	t0, -52(sp)	! block 46
	fsw	f0, 0(t0)	! block 46
	lw	t0, -96(sp)	! block 46
	flw	f0, 4(t0)	! block 46
	lw	t0, -52(sp)	! block 46
	fsw	f0, 4(t0)	! block 46
	lw	t0, -96(sp)	! block 46
	flw	f0, 8(t0)	! block 46
	lw	t0, -52(sp)	! block 46
	fsw	f0, 8(t0)	! block 46
	lw	t0, 0(s9)	! block 46
	li	s3, 1	! block 46
	subi	t0, t0, 1	! block 46
	lw	s0, -92(sp)	! block 46
	mv	s1, t0	! block 46
loop.15277:
	blt	s1, zero, bge_else.19244	
	slli	t1, s1, 2	! block 48
	lw	t0, -88(sp)	! block 48
	add	t0, t0, t1	! block 48
	lw	a1, 0(t0)	! block 48
	lw	s2, 4(s0)	! block 48
	lw	a0, 0(s0)	! block 48
	lw	t1, 4(a1)	! block 48
	bne	t1, s3, beq_else.19246	
	subi	sp, sp, 184	! block 50
	sw	ra, 0(sp)	! block 50
	jal	ra, setup_rect_table.2762	! block 50
	lw	ra, 0(sp)	! block 50
	addi	sp, sp, 184	! block 50
	slli	t0, s1, 2	! block 50
	add	t0, s2, t0	! block 50
	sw	a0, 0(t0)	! block 50
	jal	zero, beq_cont.19247	
beq_else.19246:
	li	t0, 2	! block 51
	bne	t1, t0, beq_else.19248	
	subi	sp, sp, 184	! block 52
	sw	ra, 0(sp)	! block 52
	jal	ra, setup_surface_table.2765	! block 52
	lw	ra, 0(sp)	! block 52
	addi	sp, sp, 184	! block 52
	slli	t0, s1, 2	! block 52
	add	t0, s2, t0	! block 52
	sw	a0, 0(t0)	! block 52
	jal	zero, beq_cont.19249	
beq_else.19248:
	subi	sp, sp, 184	! block 53
	sw	ra, 0(sp)	! block 53
	jal	ra, setup_second_table.2768	! block 53
	lw	ra, 0(sp)	! block 53
	addi	sp, sp, 184	! block 53
	slli	t0, s1, 2	! block 53
	add	t0, s2, t0	! block 53
	sw	a0, 0(t0)	! block 53
beq_cont.19249:
beq_cont.19247:
	subi	t0, s1, 1	! block 55
	mv	t1, s0	! block 55
	mv	s0, t1	! block 55
	mv	s1, t0	! block 55
	beq zero, zero, 	loop.15277
	jal	zero, bge_cont.19245	
bge_else.19244:
bge_cont.19245:
	lw	t0, 0(s9)	! block 57
	subi	a0, t0, 1	! block 57
	blt	a0, zero, bge_else.19250	
	slli	t1, a0, 2	! block 58
	lw	t0, -88(sp)	! block 58
	add	t0, t0, t1	! block 58
	lw	a1, 0(t0)	! block 58
	lw	t1, 8(a1)	! block 58
	li	t0, 2	! block 58
	bne	t1, t0, beq_else.19252	
	lw	t0, 28(a1)	! block 60
	flw	f0, 0(t0)	! block 60
	la	tmp, l.12792	
	flw	f1, 0(tmp)	! block 60
	fless	t0, f0, f1	! block 60
	bne	t0, zero, beq_else.19254	
	jal	zero, beq_cont.19255	
beq_else.19254:
	lw	t1, 4(a1)	! block 63
	li	t0, 1	! block 63
	bne	t1, t0, beq_else.19256	
	lw	a6, -60(sp)	! block 64
	subi	sp, sp, 184	! block 64
	sw	ra, 0(sp)	! block 64
	lw	tmp, 0(a6)	! block 64
	jalr	ra, tmp, 0	! block 64
	lw	ra, 0(sp)	! block 64
	addi	sp, sp, 184	! block 64
	jal	zero, beq_cont.19257	
beq_else.19256:
	li	t0, 2	! block 65
	bne	t1, t0, beq_else.19258	
	lw	a6, -56(sp)	! block 66
	subi	sp, sp, 184	! block 66
	sw	ra, 0(sp)	! block 66
	lw	tmp, 0(a6)	! block 66
	jalr	ra, tmp, 0	! block 66
	lw	ra, 0(sp)	! block 66
	addi	sp, sp, 184	! block 66
	jal	zero, beq_cont.19259	
beq_else.19258:
beq_cont.19259:
beq_cont.19257:
beq_cont.19255:
	jal	zero, beq_cont.19253	
beq_else.19252:
beq_cont.19253:
	jal	zero, bge_cont.19251	
bge_else.19250:
bge_cont.19251:
	lw	t0, -68(sp)	! block 72
	flw	f0, 0(t0)	! block 72
	lw	t0, -100(sp)	! block 72
	lw	t0, 4(t0)	! block 72
	sub	t0, zero, t0	! block 72
	itof	f1, t0	! block 72
	fmul	f2, f0, f1	! block 72
	flw	f0, 0(s7)	! block 72
	fmul	f0, f0, f2	! block 72
	flw	f1, 0(s4)	! block 72
	fadd	f8, f0, f1	! block 72
	flw	f0, 4(s7)	! block 72
	fmul	f0, f0, f2	! block 72
	flw	f1, 4(s4)	! block 72
	fadd	f9, f0, f1	! block 72
	flw	f0, 8(s7)	! block 72
	fmul	f0, f0, f2	! block 72
	flw	f1, 8(s4)	! block 72
	fadd	f10, f0, f1	! block 72
	lw	t0, 0(s8)	! block 72
	subi	a1, t0, 1	! block 72
	lw	a6, -80(sp)	! block 72
	lw	a0, -156(sp)	! block 72
	mv	a2, zero	! block 72
	subi	sp, sp, 184	! block 72
	sw	ra, 0(sp)	! block 72
	lw	tmp, 0(a6)	! block 72
	jalr	ra, tmp, 0	! block 72
	lw	ra, 0(sp)	! block 72
	addi	sp, sp, 184	! block 72
	li	s6, 0	! block 72
	lw	s3, -132(sp)	! block 72
	lw	s0, -156(sp)	! block 72
	lw	s2, -180(sp)	! block 72
	li	s1, 2	! block 72
	lw	s5, -48(sp)	! block 72
loop.15312:
	lw	t0, 4(s8)	! block 73
	blt	s6, t0, bge_else.19260	
	lw	s0, -4(sp)	! block 74
	lw	s1, -8(sp)	! block 74
	lw	s2, -12(sp)	! block 74
	lw	s3, -16(sp)	! block 74
	lw	s4, -20(sp)	! block 74
	lw	s5, -24(sp)	! block 74
	lw	s6, -28(sp)	! block 74
	lw	s7, -32(sp)	! block 74
	lw	s8, -36(sp)	! block 74
	lw	s9, -40(sp)	! block 74
	lw	s10, -44(sp)	! block 74
	ret
bge_else.19260:
	subi	t0, t0, 1	! block 75
	blt	s6, t0, bge_else.19261	
	jal	zero, bge_cont.19262	
bge_else.19261:
	addi	t1, s6, 1	! block 77
	lw	t0, -68(sp)	! block 77
	flw	f0, 0(t0)	! block 77
	lw	t0, -100(sp)	! block 77
	lw	t0, 4(t0)	! block 77
	sub	t0, t1, t0	! block 77
	itof	f1, t0	! block 77
	fmul	f2, f0, f1	! block 77
	flw	f0, 0(s7)	! block 77
	fmul	f0, f0, f2	! block 77
	flw	f1, 0(s4)	! block 77
	fadd	f8, f0, f1	! block 77
	flw	f0, 4(s7)	! block 77
	fmul	f0, f0, f2	! block 77
	flw	f1, 4(s4)	! block 77
	fadd	f9, f0, f1	! block 77
	flw	f0, 8(s7)	! block 77
	fmul	f0, f0, f2	! block 77
	flw	f1, 8(s4)	! block 77
	fadd	f10, f0, f1	! block 77
	lw	t0, 0(s8)	! block 77
	subi	a1, t0, 1	! block 77
	lw	a6, -80(sp)	! block 77
	mv	a0, s2	! block 77
	mv	a2, s1	! block 77
	subi	sp, sp, 184	! block 77
	sw	ra, 0(sp)	! block 77
	lw	tmp, 0(a6)	! block 77
	jalr	ra, tmp, 0	! block 77
	lw	ra, 0(sp)	! block 77
	addi	sp, sp, 184	! block 77
bge_cont.19262:
	lw	a6, -64(sp)	! block 78
	mv	a0, zero	! block 78
	mv	a1, s6	! block 78
	mv	a2, s3	! block 78
	mv	a3, s0	! block 78
	mv	a4, s2	! block 78
	mv	a5, s5	! block 78
	subi	sp, sp, 184	! block 78
	sw	ra, 0(sp)	! block 78
	lw	tmp, 0(a6)	! block 78
	jalr	ra, tmp, 0	! block 78
	lw	ra, 0(sp)	! block 78
	addi	sp, sp, 184	! block 78
	addi	t5, s6, 1	! block 78
	addi	t1, s1, 2	! block 78
	li	t0, 5	! block 78
	blt	t1, t0, bge_else.19263	
	subi	t1, t1, 5	! block 79
	jal	zero, bge_cont.19264	
bge_else.19263:
bge_cont.19264:
	mv	t4, s0	! block 81
	mv	t3, s2	! block 81
	mv	t2, s3	! block 81
	mv	t0, s5	! block 81
	mv	s6, t5	! block 81
	mv	s3, t4	! block 81
	mv	s0, t3	! block 81
	mv	s2, t2	! block 81
	mv	s1, t1	! block 81
	mv	s5, t0	! block 81
	beq zero, zero, 	loop.15312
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
	la	tmp, l.12832	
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
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	sw	a0, -4(sp)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	sw	a0, -8(sp)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	mv	s1, a0	! block 1
	li	a0, 1	! block 1
	la	tmp, l.13877	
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
	la	tmp, l.12832	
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
	mv	s9, a0	! block 1
	li	a0, 1	! block 1
	la	tmp, l.13758	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	mv	s6, a0	! block 1
	li	a0, 3	! block 1
	la	tmp, l.12832	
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
	mv	s10, a0	! block 1
	li	a0, 3	! block 1
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	mv	s8, a0	! block 1
	li	a0, 3	! block 1
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	sw	a0, -20(sp)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	sw	a0, -24(sp)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.12832	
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
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	sw	a0, -36(sp)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	sw	a0, -40(sp)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	sw	a0, -44(sp)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	sw	a0, -48(sp)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 56	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 56	! block 1
	sw	a0, -52(sp)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 56	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 56	! block 1
	sw	a0, -56(sp)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 64	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 64	! block 1
	sw	a0, -60(sp)	! block 1
	la	tmp, l.12832	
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
	la	tmp, l.12832	
	flw	f8, 0(tmp)	! block 1
	mv	a0, zero	! block 1
	subi	sp, sp, 72	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 72	! block 1
	sw	a0, -72(sp)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.12832	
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
	la	tmp, l.12832	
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
	la	tmp, l.12832	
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
	mv	a6, a0	! block 1
	la	tmp, l.15447	
	flw	f0, 0(tmp)	! block 1
	mv	t7, hp	! block 1
	addi	hp, hp, 32	! block 1
	la	t0, read_screen_settings.2657	
	sw	t0, 0(t7)	! block 1
	lw	t0, -8(sp)	! block 1
	sw	t0, 28(t7)	! block 1
	lw	t0, -56(sp)	! block 1
	sw	t0, 24(t7)	! block 1
	lw	t0, -52(sp)	! block 1
	sw	t0, 20(t7)	! block 1
	lw	t0, -48(sp)	! block 1
	sw	t0, 16(t7)	! block 1
	lw	t0, -4(sp)	! block 1
	sw	t0, 12(t7)	! block 1
	fsw	f0, 8(t7)	! block 1
	mv	t5, hp	! block 1
	addi	hp, hp, 24	! block 1
	la	t0, read_light.2659	
	sw	t0, 0(t5)	! block 1
	fsw	f0, 16(t5)	! block 1
	sw	s1, 8(t5)	! block 1
	lw	t0, -12(sp)	! block 1
	sw	t0, 4(t5)	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t1, rotate_quadratic_matrix.2661	
	sw	t1, 0(t0)	! block 1
	fsw	f0, 8(t0)	! block 1
	mv	t6, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t1, read_nth_object.2664	
	sw	t1, 0(t6)	! block 1
	sw	t0, 8(t6)	! block 1
	sw	s3, 4(t6)	! block 1
	mv	t2, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t0, solver_rect_surface.2678	
	sw	t0, 0(t2)	! block 1
	sw	s5, 4(t2)	! block 1
	mv	a3, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t0, solver_surface.2693	
	sw	t0, 0(a3)	! block 1
	sw	s5, 4(a3)	! block 1
	mv	t3, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t0, solver_second.2712	
	sw	t0, 0(t3)	! block 1
	sw	s5, 4(t3)	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t0, solver_rect_fast.2722	
	sw	t0, 0(t1)	! block 1
	sw	s5, 4(t1)	! block 1
	mv	a2, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t0, solver_second_fast.2735	
	sw	t0, 0(a2)	! block 1
	sw	s5, 4(a2)	! block 1
	mv	t4, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t0, solver_second_fast2.2752	
	sw	t0, 0(t4)	! block 1
	sw	s5, 4(t4)	! block 1
	mv	a0, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t0, setup_startp_constants.2776	
	sw	t0, 0(a0)	! block 1
	sw	s3, 4(a0)	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 40	! block 1
	la	a1, shadow_check_and_group.2807	
	sw	a1, 0(t0)	! block 1
	lw	a1, -76(sp)	! block 1
	sw	a1, 32(t0)	! block 1
	sw	a2, 28(t0)	! block 1
	sw	t1, 24(t0)	! block 1
	sw	s5, 20(t0)	! block 1
	sw	s3, 16(t0)	! block 1
	sw	s1, 12(t0)	! block 1
	sw	s0, 8(t0)	! block 1
	lw	a1, -80(sp)	! block 1
	sw	a1, 4(t0)	! block 1
	mv	a1, hp	! block 1
	addi	hp, hp, 40	! block 1
	la	a4, shadow_check_one_or_matrix.2813	
	sw	a4, 0(a1)	! block 1
	lw	a4, -76(sp)	! block 1
	sw	a4, 36(a1)	! block 1
	sw	a2, 32(a1)	! block 1
	sw	t1, 28(a1)	! block 1
	sw	s5, 24(a1)	! block 1
	sw	t0, 20(a1)	! block 1
	sw	s3, 16(a1)	! block 1
	sw	s0, 12(a1)	! block 1
	lw	t0, -80(sp)	! block 1
	sw	t0, 8(a1)	! block 1
	lw	t0, -16(sp)	! block 1
	sw	t0, 4(a1)	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 48	! block 1
	la	a2, solve_each_element.2816	
	sw	a2, 0(t0)	! block 1
	sw	s6, 40(t0)	! block 1
	lw	a2, -40(sp)	! block 1
	sw	a2, 36(t0)	! block 1
	sw	a3, 32(t0)	! block 1
	sw	t3, 28(t0)	! block 1
	sw	t2, 24(t0)	! block 1
	sw	s5, 20(t0)	! block 1
	sw	s3, 16(t0)	! block 1
	sw	s9, 12(t0)	! block 1
	sw	s0, 8(t0)	! block 1
	sw	s10, 4(t0)	! block 1
	mv	a2, hp	! block 1
	addi	hp, hp, 40	! block 1
	la	a4, trace_or_matrix.2824	
	sw	a4, 0(a2)	! block 1
	sw	s6, 36(a2)	! block 1
	lw	a4, -40(sp)	! block 1
	sw	a4, 32(a2)	! block 1
	sw	a3, 28(a2)	! block 1
	sw	t3, 24(a2)	! block 1
	sw	t2, 20(a2)	! block 1
	sw	s5, 16(a2)	! block 1
	sw	t0, 12(a2)	! block 1
	sw	s3, 8(a2)	! block 1
	lw	t0, -16(sp)	! block 1
	sw	t0, 4(a2)	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 40	! block 1
	la	t2, solve_each_element_fast.2830	
	sw	t2, 0(t0)	! block 1
	sw	s6, 36(t0)	! block 1
	lw	t2, -44(sp)	! block 1
	sw	t2, 32(t0)	! block 1
	sw	t4, 28(t0)	! block 1
	sw	t1, 24(t0)	! block 1
	sw	s5, 20(t0)	! block 1
	sw	s3, 16(t0)	! block 1
	sw	s9, 12(t0)	! block 1
	sw	s0, 8(t0)	! block 1
	sw	s10, 4(t0)	! block 1
	mv	t3, hp	! block 1
	addi	hp, hp, 32	! block 1
	la	t2, trace_or_matrix_fast.2838	
	sw	t2, 0(t3)	! block 1
	sw	s6, 28(t3)	! block 1
	sw	t4, 24(t3)	! block 1
	sw	t1, 20(t3)	! block 1
	sw	s5, 16(t3)	! block 1
	sw	t0, 12(t3)	! block 1
	sw	s3, 8(t3)	! block 1
	lw	t2, -16(sp)	! block 1
	sw	t2, 4(t3)	! block 1
	mv	t2, hp	! block 1
	addi	hp, hp, 40	! block 1
	la	a3, judge_intersection_fast.2842	
	sw	a3, 0(t2)	! block 1
	sw	s6, 32(t2)	! block 1
	sw	t4, 28(t2)	! block 1
	sw	t1, 24(t2)	! block 1
	sw	s5, 20(t2)	! block 1
	sw	t0, 16(t2)	! block 1
	sw	s7, 12(t2)	! block 1
	sw	s3, 8(t2)	! block 1
	lw	t0, -16(sp)	! block 1
	sw	t0, 4(t2)	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t0, get_nvector_second.2848	
	sw	t0, 0(t1)	! block 1
	sw	s8, 8(t1)	! block 1
	sw	s0, 4(t1)	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t4, get_nvector.2850	
	sw	t4, 0(t0)	! block 1
	sw	s8, 12(t0)	! block 1
	sw	s9, 8(t0)	! block 1
	sw	t1, 4(t0)	! block 1
	mv	a4, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t4, utexture.2853	
	sw	t4, 0(a4)	! block 1
	lw	t4, -20(sp)	! block 1
	sw	t4, 12(a4)	! block 1
	fsw	f0, 8(a4)	! block 1
	mv	a3, hp	! block 1
	addi	hp, hp, 48	! block 1
	la	t4, trace_reflections.2860	
	sw	t4, 0(a3)	! block 1
	sw	t3, 40(a3)	! block 1
	sw	s6, 36(a3)	! block 1
	lw	t4, -20(sp)	! block 1
	sw	t4, 32(a3)	! block 1
	sw	a1, 28(a3)	! block 1
	sw	s4, 24(a3)	! block 1
	lw	t4, -92(sp)	! block 1
	sw	t4, 20(a3)	! block 1
	sw	s7, 16(a3)	! block 1
	sw	s8, 12(a3)	! block 1
	sw	s9, 8(a3)	! block 1
	sw	s10, 4(a3)	! block 1
	mv	t4, hp	! block 1
	addi	hp, hp, 88	! block 1
	la	a5, trace_ray.2865	
	sw	a5, 0(t4)	! block 1
	sw	a4, 84(t4)	! block 1
	sw	a3, 80(t4)	! block 1
	sw	a2, 76(t4)	! block 1
	sw	s6, 72(t4)	! block 1
	lw	a2, -20(sp)	! block 1
	sw	a2, 68(t4)	! block 1
	lw	a2, -44(sp)	! block 1
	sw	a2, 64(t4)	! block 1
	lw	a2, -40(sp)	! block 1
	sw	a2, 60(t4)	! block 1
	sw	a1, 56(t4)	! block 1
	sw	a0, 52(t4)	! block 1
	sw	s4, 48(t4)	! block 1
	sw	s7, 44(t4)	! block 1
	sw	s3, 40(t4)	! block 1
	sw	s8, 36(t4)	! block 1
	sw	a6, 32(t4)	! block 1
	sw	s2, 28(t4)	! block 1
	sw	s1, 24(t4)	! block 1
	sw	s9, 20(t4)	! block 1
	sw	s0, 16(t4)	! block 1
	sw	s10, 12(t4)	! block 1
	sw	t1, 8(t4)	! block 1
	lw	a2, -12(sp)	! block 1
	sw	a2, 4(t4)	! block 1
	mv	a2, hp	! block 1
	addi	hp, hp, 64	! block 1
	la	a3, trace_diffuse_ray.2871	
	sw	a3, 0(a2)	! block 1
	sw	a4, 56(a2)	! block 1
	sw	t3, 52(a2)	! block 1
	sw	s6, 48(a2)	! block 1
	lw	t3, -20(sp)	! block 1
	sw	t3, 44(a2)	! block 1
	sw	a1, 40(a2)	! block 1
	sw	s7, 36(a2)	! block 1
	sw	s3, 32(a2)	! block 1
	sw	s8, 28(a2)	! block 1
	sw	s1, 24(a2)	! block 1
	sw	s9, 20(a2)	! block 1
	sw	s0, 16(a2)	! block 1
	sw	s10, 12(a2)	! block 1
	sw	t1, 8(a2)	! block 1
	lw	t1, -24(sp)	! block 1
	sw	t1, 4(a2)	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 56	! block 1
	la	t3, iter_trace_diffuse_rays.2874	
	sw	t3, 0(t1)	! block 1
	sw	a4, 48(t1)	! block 1
	lw	t3, -20(sp)	! block 1
	sw	t3, 44(t1)	! block 1
	sw	a1, 40(t1)	! block 1
	sw	s7, 36(t1)	! block 1
	sw	s3, 32(t1)	! block 1
	sw	s8, 28(t1)	! block 1
	sw	s1, 24(t1)	! block 1
	sw	t2, 20(t1)	! block 1
	sw	s0, 16(t1)	! block 1
	sw	s10, 12(t1)	! block 1
	sw	t0, 8(t1)	! block 1
	lw	t0, -24(sp)	! block 1
	sw	t0, 4(t1)	! block 1
	mv	t3, hp	! block 1
	addi	hp, hp, 24	! block 1
	la	t0, trace_diffuse_rays.2879	
	sw	t0, 0(t3)	! block 1
	sw	a2, 16(t3)	! block 1
	lw	t0, -44(sp)	! block 1
	sw	t0, 12(t3)	! block 1
	sw	a0, 8(t3)	! block 1
	sw	s2, 4(t3)	! block 1
	mv	t2, hp	! block 1
	addi	hp, hp, 24	! block 1
	la	t0, trace_diffuse_ray_80percent.2883	
	sw	t0, 0(t2)	! block 1
	lw	t0, -44(sp)	! block 1
	sw	t0, 20(t2)	! block 1
	sw	a0, 16(t2)	! block 1
	sw	s2, 12(t2)	! block 1
	sw	t1, 8(t2)	! block 1
	lw	t0, -68(sp)	! block 1
	sw	t0, 4(t2)	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 24	! block 1
	la	t0, calc_diffuse_using_1point.2887	
	sw	t0, 0(t1)	! block 1
	sw	t3, 16(t1)	! block 1
	sw	s4, 12(t1)	! block 1
	lw	t0, -68(sp)	! block 1
	sw	t0, 8(t1)	! block 1
	lw	t0, -24(sp)	! block 1
	sw	t0, 4(t1)	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	a0, calc_diffuse_using_5points.2890	
	sw	a0, 0(t0)	! block 1
	sw	s4, 8(t0)	! block 1
	lw	a0, -24(sp)	! block 1
	sw	a0, 4(t0)	! block 1
	mv	a1, hp	! block 1
	addi	hp, hp, 48	! block 1
	la	a0, pretrace_pixels.2930	
	sw	a0, 0(a1)	! block 1
	lw	a0, -8(sp)	! block 1
	sw	a0, 44(a1)	! block 1
	sw	t4, 40(a1)	! block 1
	sw	t3, 36(a1)	! block 1
	lw	t3, -40(sp)	! block 1
	sw	t3, 32(a1)	! block 1
	lw	t3, -48(sp)	! block 1
	sw	t3, 28(a1)	! block 1
	lw	t3, -36(sp)	! block 1
	sw	t3, 24(a1)	! block 1
	sw	s4, 20(a1)	! block 1
	lw	t3, -60(sp)	! block 1
	sw	t3, 16(a1)	! block 1
	lw	t3, -32(sp)	! block 1
	sw	t3, 12(a1)	! block 1
	lw	t3, -68(sp)	! block 1
	sw	t3, 8(a1)	! block 1
	lw	t3, -24(sp)	! block 1
	sw	t3, 4(a1)	! block 1
	mv	a0, hp	! block 1
	addi	hp, hp, 32	! block 1
	la	t3, scan_pixel.2941	
	sw	t3, 0(a0)	! block 1
	sw	t2, 24(a0)	! block 1
	sw	s4, 20(a0)	! block 1
	lw	t2, -28(sp)	! block 1
	sw	t2, 16(a0)	! block 1
	lw	t2, -24(sp)	! block 1
	sw	t2, 12(a0)	! block 1
	sw	t0, 8(a0)	! block 1
	sw	t1, 4(a0)	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t1, calc_dirvec.2969	
	sw	t1, 0(t0)	! block 1
	fsw	f0, 8(t0)	! block 1
	lw	t1, -68(sp)	! block 1
	sw	t1, 4(t0)	! block 1
	mv	t4, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t1, calc_dirvecs.2977	
	sw	t1, 0(t4)	! block 1
	sw	t0, 4(t4)	! block 1
	mv	t3, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t0, create_dirvecs.2991	
	sw	t0, 0(t3)	! block 1
	sw	s2, 8(t3)	! block 1
	lw	t0, -68(sp)	! block 1
	sw	t0, 4(t3)	! block 1
	mv	t2, hp	! block 1
	addi	hp, hp, 24	! block 1
	la	t0, setup_rect_reflection.3007	
	sw	t0, 0(t2)	! block 1
	lw	t0, -92(sp)	! block 1
	sw	t0, 20(t2)	! block 1
	sw	s3, 16(t2)	! block 1
	sw	a6, 12(t2)	! block 1
	sw	s2, 8(t2)	! block 1
	sw	s1, 4(t2)	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 24	! block 1
	la	t0, setup_surface_reflection.3010	
	sw	t0, 0(t1)	! block 1
	lw	t0, -92(sp)	! block 1
	sw	t0, 20(t1)	! block 1
	sw	s3, 16(t1)	! block 1
	sw	a6, 12(t1)	! block 1
	sw	s2, 8(t1)	! block 1
	sw	s1, 4(t1)	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 96	! block 1
	la	a2, rt.3015	
	sw	a2, 0(t0)	! block 1
	lw	a2, -76(sp)	! block 1
	sw	a2, 88(t0)	! block 1
	sw	t1, 84(t0)	! block 1
	sw	t2, 80(t0)	! block 1
	lw	t1, -56(sp)	! block 1
	sw	t1, 76(t0)	! block 1
	lw	t1, -52(sp)	! block 1
	sw	t1, 72(t0)	! block 1
	sw	a0, 68(t0)	! block 1
	lw	t1, -36(sp)	! block 1
	sw	t1, 64(t0)	! block 1
	sw	t7, 60(t0)	! block 1
	sw	t6, 56(t0)	! block 1
	sw	t5, 52(t0)	! block 1
	sw	a1, 48(t0)	! block 1
	sw	s7, 44(t0)	! block 1
	sw	s3, 40(t0)	! block 1
	sw	s2, 36(t0)	! block 1
	lw	t1, -84(sp)	! block 1
	sw	t1, 32(t0)	! block 1
	sw	s1, 28(t0)	! block 1
	lw	t1, -28(sp)	! block 1
	sw	t1, 24(t0)	! block 1
	lw	t1, -32(sp)	! block 1
	sw	t1, 20(t0)	! block 1
	lw	t1, -68(sp)	! block 1
	sw	t1, 16(t0)	! block 1
	sw	t3, 12(t0)	! block 1
	sw	t4, 8(t0)	! block 1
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
