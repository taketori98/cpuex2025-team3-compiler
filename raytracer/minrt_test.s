	.text
	jal	x0, _min_caml_start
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
l.18054:	 # 3.141593
	.word	1078530011
	.align 2
l.17587:	 # 128.000000
	.word	1124073472
	.align 2
l.17189:	 # 0.900000
	.word	1063675494
	.align 2
l.17188:	 # 0.200000
	.word	1045220557
	.align 2
l.16198:	 # 150.000000
	.word	1125515264
	.align 2
l.16169:	 # -150.000000
	.word	-1021968384
	.align 2
l.16096:	 # 0.100000
	.word	1036831949
	.align 2
l.16037:	 # -2.000000
	.word	-1073741824
	.align 2
l.16023:	 # 0.003906
	.word	998244352
	.align 2
l.15926:	 # 20.000000
	.word	1101004800
	.align 2
l.15925:	 # 0.050000
	.word	1028443341
	.align 2
l.15903:	 # 0.250000
	.word	1048576000
	.align 2
l.15881:	 # 10.000000
	.word	1092616192
	.align 2
l.15874:	 # 0.300000
	.word	1050253722
	.align 2
l.15873:	 # 255.000000
	.word	1132396544
	.align 2
l.15872:	 # 0.500000
	.word	1056964608
	.align 2
l.15871:	 # 0.150000
	.word	1041865114
	.align 2
l.15861:	 # 3.141593
	.word	1078530011
	.align 2
l.15860:	 # 30.000000
	.word	1106247680
	.align 2
l.15855:	 # 15.000000
	.word	1097859072
	.align 2
l.15854:	 # 0.000100
	.word	953267991
	.align 2
l.15805:	 # 100000000.000000
	.word	1287568416
	.align 2
l.15747:	 # 1000000000.000000
	.word	1315859240
	.align 2
l.15308:	 # -0.100000
	.word	-1110651699
	.align 2
l.15240:	 # 0.010000
	.word	1008981770
	.align 2
l.15239:	 # -0.200000
	.word	-1102263091
	.align 2
l.14566:	 # -200.000000
	.word	-1018691584
	.align 2
l.14564:	 # 200.000000
	.word	1128792064
	.align 2
l.14495:	 # 0.017453
	.word	1016003125
	.align 2
l.14483:	 # -1.000000
	.word	-1082130432
	.align 2
l.14417:	 # 9.000000
	.word	1091567616
	.align 2
l.14415:	 # 7.000000
	.word	1088421888
	.align 2
l.14413:	 # 5.000000
	.word	1084227584
	.align 2
l.14411:	 # 3.000000
	.word	1077936128
	.align 2
l.14409:	 # 0.437500
	.word	1054867456
	.align 2
l.14407:	 # 2.437500
	.word	1075576832
	.align 2
l.14396:	 # 40320.000000
	.word	1193115648
	.align 2
l.14394:	 # 720.000000
	.word	1144258560
	.align 2
l.14392:	 # 24.000000
	.word	1103101952
	.align 2
l.14390:	 # 2.000000
	.word	1073741824
	.align 2
l.14389:	 # 1.000000
	.word	1065353216
	.align 2
l.14388:	 # 1.570796
	.word	1070141403
	.align 2
l.14386:	 # 362880.000000
	.word	1219571712
	.align 2
l.14384:	 # 5040.000000
	.word	1167949824
	.align 2
l.14382:	 # 120.000000
	.word	1123024896
	.align 2
l.14380:	 # 6.000000
	.word	1086324736
	.align 2
l.14378:	 # 0.785398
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
normalize.2514:
	la	tmp, l.14330
	flw	f1, 0(tmp)	! line 28
	fless	t0, f1, f0	! line 28-30
	bne	t0, zero, beq_else.21683	! line 28-30
	la	tmp, l.14332
	flw	f2, 0(tmp)	! line 28
	fadd	f0, f2, f0	! line 28
	fless	t0, f1, f0	! line 28
	bne	t0, zero, beq_else.21684	! line 28
	fadd	f0, f2, f0	! line 28
	fless	t0, f1, f0	! line 28
	bne	t0, zero, beq_else.21685	! line 28
	fadd	f0, f2, f0	! line 28
	fless	t0, f1, f0	! line 28
	bne	t0, zero, beq_else.21686	! line 28
	fadd	f0, f2, f0	! line 28
	mv	zero, f0	! line 28
	fmv	f8, f0	! line 28
	jal	%zero, 	normalize.2514	! line 28
beq_else.21686:
	fless	t0, f2, f0	! line 29-30
	bne	t0, zero, beq_else.21687	! line 29-30
	fmv	f8, f0	! line 30
	ret
beq_else.21687:
	fsub	f0, f0, f2	! line 29
	mv	zero, f0	! line 29
	fmv	f8, f0	! line 29
	jal	%zero, 	normalize.2514	! line 29
beq_else.21685:
	fless	t0, f2, f0	! line 29-30
	bne	t0, zero, beq_else.21688	! line 29-30
	fmv	f8, f0	! line 30
	ret
beq_else.21688:
	fsub	f0, f0, f2	! line 29
	fless	t0, f1, f0	! line 29
	bne	t0, zero, beq_else.21689	! line 29
	fadd	f0, f0, f2	! line 28
	mv	zero, f0	! line 28
	fmv	f8, f0	! line 28
	jal	%zero, 	normalize.2514	! line 28
beq_else.21689:
	fless	t0, f2, f0	! line 29-30
	bne	t0, zero, beq_else.21690	! line 29-30
	fmv	f8, f0	! line 30
	ret
beq_else.21690:
	fsub	f0, f0, f2	! line 29
	mv	zero, f0	! line 29
	fmv	f8, f0	! line 29
	jal	%zero, 	normalize.2514	! line 29
beq_else.21684:
	fless	t0, f2, f0	! line 29-30
	bne	t0, zero, beq_else.21691	! line 29-30
	fmv	f8, f0	! line 30
	ret
beq_else.21691:
	fsub	f0, f0, f2	! line 29
	fless	t0, f1, f0	! line 29
	bne	t0, zero, beq_else.21692	! line 29
	fadd	f0, f0, f2	! line 28
	fless	t0, f1, f0	! line 28
	bne	t0, zero, beq_else.21693	! line 28
	fadd	f0, f2, f0	! line 28
	mv	zero, f0	! line 28
	fmv	f8, f0	! line 28
	jal	%zero, 	normalize.2514	! line 28
beq_else.21693:
	fless	t0, f2, f0	! line 29-30
	bne	t0, zero, beq_else.21694	! line 29-30
	fmv	f8, f0	! line 30
	ret
beq_else.21694:
	fsub	f0, f0, f2	! line 29
	mv	zero, f0	! line 29
	fmv	f8, f0	! line 29
	jal	%zero, 	normalize.2514	! line 29
beq_else.21692:
	fless	t0, f2, f0	! line 29-30
	bne	t0, zero, beq_else.21695	! line 29-30
	fmv	f8, f0	! line 30
	ret
beq_else.21695:
	fsub	f0, f0, f2	! line 29
	fless	t0, f1, f0	! line 29
	bne	t0, zero, beq_else.21696	! line 29
	fadd	f0, f0, f2	! line 28
	mv	zero, f0	! line 28
	fmv	f8, f0	! line 28
	jal	%zero, 	normalize.2514	! line 28
beq_else.21696:
	fless	t0, f2, f0	! line 29-30
	bne	t0, zero, beq_else.21697	! line 29-30
	fmv	f8, f0	! line 30
	ret
beq_else.21697:
	fsub	f0, f0, f2	! line 29
	mv	zero, f0	! line 29
	fmv	f8, f0	! line 29
	jal	%zero, 	normalize.2514	! line 29
beq_else.21683:
	la	tmp, l.14332
	flw	f2, 0(tmp)	! line 29
	fless	t0, f2, f0	! line 29-30
	bne	t0, zero, beq_else.21698	! line 29-30
	fmv	f8, f0	! line 30
	ret
beq_else.21698:
	fsub	f0, f0, f2	! line 29
	fless	t0, f1, f0	! line 29
	bne	t0, zero, beq_else.21699	! line 29
	fadd	f0, f2, f0	! line 28
	fless	t0, f1, f0	! line 28
	bne	t0, zero, beq_else.21700	! line 28
	fadd	f0, f2, f0	! line 28
	fless	t0, f1, f0	! line 28
	bne	t0, zero, beq_else.21701	! line 28
	fadd	f0, f2, f0	! line 28
	mv	zero, f0	! line 28
	fmv	f8, f0	! line 28
	jal	%zero, 	normalize.2514	! line 28
beq_else.21701:
	fless	t0, f2, f0	! line 29-30
	bne	t0, zero, beq_else.21702	! line 29-30
	fmv	f8, f0	! line 30
	ret
beq_else.21702:
	fsub	f0, f0, f2	! line 29
	mv	zero, f0	! line 29
	fmv	f8, f0	! line 29
	jal	%zero, 	normalize.2514	! line 29
beq_else.21700:
	fless	t0, f2, f0	! line 29-30
	bne	t0, zero, beq_else.21703	! line 29-30
	fmv	f8, f0	! line 30
	ret
beq_else.21703:
	fsub	f0, f0, f2	! line 29
	fless	t0, f1, f0	! line 29
	bne	t0, zero, beq_else.21704	! line 29
	fadd	f0, f2, f0	! line 28
	mv	zero, f0	! line 28
	fmv	f8, f0	! line 28
	jal	%zero, 	normalize.2514	! line 28
beq_else.21704:
	fless	t0, f2, f0	! line 29-30
	bne	t0, zero, beq_else.21705	! line 29-30
	fmv	f8, f0	! line 30
	ret
beq_else.21705:
	fsub	f0, f0, f2	! line 29
	mv	zero, f0	! line 29
	fmv	f8, f0	! line 29
	jal	%zero, 	normalize.2514	! line 29
beq_else.21699:
	fless	t0, f2, f0	! line 29-30
	bne	t0, zero, beq_else.21706	! line 29-30
	fmv	f8, f0	! line 30
	ret
beq_else.21706:
	fsub	f0, f0, f2	! line 29
	fless	t0, f1, f0	! line 29
	bne	t0, zero, beq_else.21707	! line 29
	fadd	f0, f2, f0	! line 28
	fless	t0, f1, f0	! line 28
	bne	t0, zero, beq_else.21708	! line 28
	fadd	f0, f2, f0	! line 28
	mv	zero, f0	! line 28
	fmv	f8, f0	! line 28
	jal	%zero, 	normalize.2514	! line 28
beq_else.21708:
	fless	t0, f2, f0	! line 29-30
	bne	t0, zero, beq_else.21709	! line 29-30
	fmv	f8, f0	! line 30
	ret
beq_else.21709:
	fsub	f0, f0, f2	! line 29
	mv	zero, f0	! line 29
	fmv	f8, f0	! line 29
	jal	%zero, 	normalize.2514	! line 29
beq_else.21707:
	fless	t0, f2, f0	! line 29-30
	bne	t0, zero, beq_else.21710	! line 29-30
	fmv	f8, f0	! line 30
	ret
beq_else.21710:
	fsub	f0, f0, f2	! line 29
	fless	t0, f1, f0	! line 29
	bne	t0, zero, beq_else.21711	! line 29
	fadd	f0, f2, f0	! line 28
	mv	zero, f0	! line 28
	fmv	f8, f0	! line 28
	jal	%zero, 	normalize.2514	! line 28
beq_else.21711:
	fless	t0, f2, f0	! line 29-30
	bne	t0, zero, beq_else.21712	! line 29-30
	fmv	f8, f0	! line 30
	ret
beq_else.21712:
	fsub	f0, f0, f2	! line 29
	mv	zero, f0	! line 29
	fmv	f8, f0	! line 29
	jal	%zero, 	normalize.2514	! line 29
sin_reduce_to_pi_quarter.2516:
	la	tmp, l.14378
	flw	f1, 0(tmp)	! line 33
	fless	t0, f0, f1	! line 33-34
	bne	t0, zero, beq_else.21713	! line 33-34
	la	tmp, l.14388
	flw	f1, 0(tmp)	! line 33
	fsub	f0, f1, f0	! line 33
	fmul	f0, f0, f0	! line 12
	fmul	f1, f0, f0	! line 13
	fmul	f2, f0, f1	! line 14
	fmul	f3, f1, f1	! line 15
	la	tmp, l.14389
	flw	f4, 0(tmp)	! line 16
	la	tmp, l.14390
	flw	f5, 0(tmp)	! line 16
	finv	f5, f5	! line 16
	fmul	f0, f0, f5	! line 16
	fsub	f0, f4, f0	! line 16
	la	tmp, l.14392
	flw	f4, 0(tmp)	! line 16
	finv	f4, f4	! line 16
	fmul	f1, f1, f4	! line 16
	fadd	f0, f0, f1	! line 16
	la	tmp, l.14394
	flw	f1, 0(tmp)	! line 16
	finv	f1, f1	! line 16
	fmul	f1, f2, f1	! line 16
	fsub	f0, f0, f1	! line 16
	la	tmp, l.14396
	flw	f1, 0(tmp)	! line 16
	finv	f1, f1	! line 16
	fmul	f1, f3, f1	! line 16
	fadd	f8, f0, f1	! line 16
	ret
beq_else.21713:
	fmul	f1, f0, f0	! line 4
	fmul	f2, f0, f1	! line 5
	fmul	f3, f1, f2	! line 6
	fmul	f4, f1, f3	! line 7
	fmul	f1, f1, f4	! line 8
	la	tmp, l.14380
	flw	f5, 0(tmp)	! line 9
	finv	f5, f5	! line 9
	fmul	f2, f2, f5	! line 9
	fsub	f0, f0, f2	! line 9
	la	tmp, l.14382
	flw	f2, 0(tmp)	! line 9
	finv	f2, f2	! line 9
	fmul	f2, f3, f2	! line 9
	fadd	f0, f0, f2	! line 9
	la	tmp, l.14384
	flw	f2, 0(tmp)	! line 9
	finv	f2, f2	! line 9
	fmul	f2, f4, f2	! line 9
	fsub	f0, f0, f2	! line 9
	la	tmp, l.14386
	flw	f2, 0(tmp)	! line 9
	finv	f2, f2	! line 9
	fmul	f1, f1, f2	! line 9
	fadd	f8, f0, f1	! line 9
	ret
cos_reduce_to_pi_quarter.2524:
	la	tmp, l.14378
	flw	f1, 0(tmp)	! line 49
	fless	t0, f0, f1	! line 49-50
	bne	t0, zero, beq_else.21714	! line 49-50
	la	tmp, l.14388
	flw	f1, 0(tmp)	! line 49
	fsub	f0, f1, f0	! line 49
	fmul	f1, f0, f0	! line 4
	fmul	f2, f0, f1	! line 5
	fmul	f3, f1, f2	! line 6
	fmul	f4, f1, f3	! line 7
	fmul	f1, f1, f4	! line 8
	la	tmp, l.14380
	flw	f5, 0(tmp)	! line 9
	finv	f5, f5	! line 9
	fmul	f2, f2, f5	! line 9
	fsub	f0, f0, f2	! line 9
	la	tmp, l.14382
	flw	f2, 0(tmp)	! line 9
	finv	f2, f2	! line 9
	fmul	f2, f3, f2	! line 9
	fadd	f0, f0, f2	! line 9
	la	tmp, l.14384
	flw	f2, 0(tmp)	! line 9
	finv	f2, f2	! line 9
	fmul	f2, f4, f2	! line 9
	fsub	f0, f0, f2	! line 9
	la	tmp, l.14386
	flw	f2, 0(tmp)	! line 9
	finv	f2, f2	! line 9
	fmul	f1, f1, f2	! line 9
	fadd	f8, f0, f1	! line 9
	ret
beq_else.21714:
	fmul	f0, f0, f0	! line 12
	fmul	f1, f0, f0	! line 13
	fmul	f2, f0, f1	! line 14
	fmul	f3, f1, f1	! line 15
	la	tmp, l.14389
	flw	f4, 0(tmp)	! line 16
	la	tmp, l.14390
	flw	f5, 0(tmp)	! line 16
	finv	f5, f5	! line 16
	fmul	f0, f0, f5	! line 16
	fsub	f0, f4, f0	! line 16
	la	tmp, l.14392
	flw	f4, 0(tmp)	! line 16
	finv	f4, f4	! line 16
	fmul	f1, f1, f4	! line 16
	fadd	f0, f0, f1	! line 16
	la	tmp, l.14394
	flw	f1, 0(tmp)	! line 16
	finv	f1, f1	! line 16
	fmul	f1, f2, f1	! line 16
	fsub	f0, f0, f1	! line 16
	la	tmp, l.14396
	flw	f1, 0(tmp)	! line 16
	finv	f1, f1	! line 16
	fmul	f1, f3, f1	! line 16
	fadd	f8, f0, f1	! line 16
	ret
atan_reduce.2532:
	la	tmp, l.14407
	flw	f1, 0(tmp)	! line 65
	fless	t0, f0, f1	! line 65-67
	bne	t0, zero, beq_else.21715	! line 65-67
	la	tmp, l.14388
	flw	f1, 0(tmp)	! line 65
	la	tmp, l.14389
	flw	f2, 0(tmp)	! line 65
	finv	f0, f0	! line 65
	fmul	f0, f2, f0	! line 65
	fmul	f2, f0, f0	! line 19
	fmul	f3, f0, f2	! line 20
	fmul	f4, f2, f3	! line 21
	fmul	f5, f2, f4	! line 22
	fmul	f2, f2, f5	! line 23
	la	tmp, l.14411
	flw	f6, 0(tmp)	! line 24
	finv	f6, f6	! line 24
	fmul	f3, f3, f6	! line 24
	fsub	f0, f0, f3	! line 24
	la	tmp, l.14413
	flw	f3, 0(tmp)	! line 24
	finv	f3, f3	! line 24
	fmul	f3, f4, f3	! line 24
	fadd	f0, f0, f3	! line 24
	la	tmp, l.14415
	flw	f3, 0(tmp)	! line 24
	finv	f3, f3	! line 24
	fmul	f3, f5, f3	! line 24
	fsub	f0, f0, f3	! line 24
	la	tmp, l.14417
	flw	f3, 0(tmp)	! line 24
	finv	f3, f3	! line 24
	fmul	f2, f2, f3	! line 24
	fadd	f0, f0, f2	! line 65
	fsub	f8, f1, f0	! line 65
	ret
beq_else.21715:
	la	tmp, l.14409
	flw	f1, 0(tmp)	! line 66
	fless	t0, f0, f1	! line 66-67
	bne	t0, zero, beq_else.21716	! line 66-67
	la	tmp, l.14378
	flw	f1, 0(tmp)	! line 66
	la	tmp, l.14389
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
	la	tmp, l.14411
	flw	f6, 0(tmp)	! line 24
	finv	f6, f6	! line 24
	fmul	f3, f3, f6	! line 24
	fsub	f0, f0, f3	! line 24
	la	tmp, l.14413
	flw	f3, 0(tmp)	! line 24
	finv	f3, f3	! line 24
	fmul	f3, f4, f3	! line 24
	fadd	f0, f0, f3	! line 24
	la	tmp, l.14415
	flw	f3, 0(tmp)	! line 24
	finv	f3, f3	! line 24
	fmul	f3, f5, f3	! line 24
	fsub	f0, f0, f3	! line 24
	la	tmp, l.14417
	flw	f3, 0(tmp)	! line 24
	finv	f3, f3	! line 24
	fmul	f2, f2, f3	! line 24
	fadd	f0, f0, f2	! line 66
	fadd	f8, f1, f0	! line 66
	ret
beq_else.21716:
	fmul	f1, f0, f0	! line 19
	fmul	f2, f0, f1	! line 20
	fmul	f3, f1, f2	! line 21
	fmul	f4, f1, f3	! line 22
	fmul	f1, f1, f4	! line 23
	la	tmp, l.14411
	flw	f5, 0(tmp)	! line 24
	finv	f5, f5	! line 24
	fmul	f2, f2, f5	! line 24
	fsub	f0, f0, f2	! line 24
	la	tmp, l.14413
	flw	f2, 0(tmp)	! line 24
	finv	f2, f2	! line 24
	fmul	f2, f3, f2	! line 24
	fadd	f0, f0, f2	! line 24
	la	tmp, l.14415
	flw	f2, 0(tmp)	! line 24
	finv	f2, f2	! line 24
	fmul	f2, f4, f2	! line 24
	fsub	f0, f0, f2	! line 24
	la	tmp, l.14417
	flw	f2, 0(tmp)	! line 24
	finv	f2, f2	! line 24
	fmul	f1, f1, f2	! line 24
	fadd	f8, f0, f1	! line 24
	ret
atan.2534:
	la	tmp, l.14330
	flw	f1, 0(tmp)	! line 70
	fless	t0, f1, f0	! line 70-71
	bne	t0, zero, beq_else.21717	! line 70-71
	fneg	f0, f0	! line 70
	la	tmp, l.14407
	flw	f1, 0(tmp)	! line 65
	fless	t0, f0, f1	! line 70
	bne	t0, zero, beq_else.21718	! line 70
	la	tmp, l.14388
	flw	f1, 0(tmp)	! line 65
	la	tmp, l.14389
	flw	f2, 0(tmp)	! line 65
	finv	f0, f0	! line 65
	fmul	f0, f2, f0	! line 65
	fmul	f2, f0, f0	! line 19
	fmul	f3, f0, f2	! line 20
	fmul	f4, f2, f3	! line 21
	fmul	f5, f2, f4	! line 22
	fmul	f2, f2, f5	! line 23
	la	tmp, l.14411
	flw	f6, 0(tmp)	! line 24
	finv	f6, f6	! line 24
	fmul	f3, f3, f6	! line 24
	fsub	f0, f0, f3	! line 24
	la	tmp, l.14413
	flw	f3, 0(tmp)	! line 24
	finv	f3, f3	! line 24
	fmul	f3, f4, f3	! line 24
	fadd	f0, f0, f3	! line 24
	la	tmp, l.14415
	flw	f3, 0(tmp)	! line 24
	finv	f3, f3	! line 24
	fmul	f3, f5, f3	! line 24
	fsub	f0, f0, f3	! line 24
	la	tmp, l.14417
	flw	f3, 0(tmp)	! line 24
	finv	f3, f3	! line 24
	fmul	f2, f2, f3	! line 24
	fadd	f0, f0, f2	! line 65
	fsub	f0, f1, f0	! line 65
	jal	%zero, beq_cont.21719	! line 70
beq_else.21718:
	la	tmp, l.14409
	flw	f1, 0(tmp)	! line 66
	fless	t0, f0, f1	! line 66-67
	bne	t0, zero, beq_else.21720	! line 66-67
	la	tmp, l.14378
	flw	f1, 0(tmp)	! line 66
	la	tmp, l.14389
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
	la	tmp, l.14411
	flw	f6, 0(tmp)	! line 24
	finv	f6, f6	! line 24
	fmul	f3, f3, f6	! line 24
	fsub	f0, f0, f3	! line 24
	la	tmp, l.14413
	flw	f3, 0(tmp)	! line 24
	finv	f3, f3	! line 24
	fmul	f3, f4, f3	! line 24
	fadd	f0, f0, f3	! line 24
	la	tmp, l.14415
	flw	f3, 0(tmp)	! line 24
	finv	f3, f3	! line 24
	fmul	f3, f5, f3	! line 24
	fsub	f0, f0, f3	! line 24
	la	tmp, l.14417
	flw	f3, 0(tmp)	! line 24
	finv	f3, f3	! line 24
	fmul	f2, f2, f3	! line 24
	fadd	f0, f0, f2	! line 66
	fadd	f0, f1, f0	! line 66
	jal	%zero, beq_cont.21721	! line 66-67
beq_else.21720:
	fmul	f1, f0, f0	! line 19
	fmul	f2, f0, f1	! line 20
	fmul	f3, f1, f2	! line 21
	fmul	f4, f1, f3	! line 22
	fmul	f1, f1, f4	! line 23
	la	tmp, l.14411
	flw	f5, 0(tmp)	! line 24
	finv	f5, f5	! line 24
	fmul	f2, f2, f5	! line 24
	fsub	f0, f0, f2	! line 24
	la	tmp, l.14413
	flw	f2, 0(tmp)	! line 24
	finv	f2, f2	! line 24
	fmul	f2, f3, f2	! line 24
	fadd	f0, f0, f2	! line 24
	la	tmp, l.14415
	flw	f2, 0(tmp)	! line 24
	finv	f2, f2	! line 24
	fmul	f2, f4, f2	! line 24
	fsub	f0, f0, f2	! line 24
	la	tmp, l.14417
	flw	f2, 0(tmp)	! line 24
	finv	f2, f2	! line 24
	fmul	f1, f1, f2	! line 24
	fadd	f0, f0, f1	! line 24
beq_cont.21721:
beq_cont.21719:
	fneg	f8, f0	! line 70
	ret
beq_else.21717:
	la	tmp, l.14407
	flw	f1, 0(tmp)	! line 65
	fless	t0, f0, f1	! line 65-67
	bne	t0, zero, beq_else.21722	! line 65-67
	la	tmp, l.14388
	flw	f1, 0(tmp)	! line 65
	la	tmp, l.14389
	flw	f2, 0(tmp)	! line 65
	finv	f0, f0	! line 65
	fmul	f0, f2, f0	! line 65
	fmul	f2, f0, f0	! line 19
	fmul	f3, f0, f2	! line 20
	fmul	f4, f2, f3	! line 21
	fmul	f5, f2, f4	! line 22
	fmul	f2, f2, f5	! line 23
	la	tmp, l.14411
	flw	f6, 0(tmp)	! line 24
	finv	f6, f6	! line 24
	fmul	f3, f3, f6	! line 24
	fsub	f0, f0, f3	! line 24
	la	tmp, l.14413
	flw	f3, 0(tmp)	! line 24
	finv	f3, f3	! line 24
	fmul	f3, f4, f3	! line 24
	fadd	f0, f0, f3	! line 24
	la	tmp, l.14415
	flw	f3, 0(tmp)	! line 24
	finv	f3, f3	! line 24
	fmul	f3, f5, f3	! line 24
	fsub	f0, f0, f3	! line 24
	la	tmp, l.14417
	flw	f3, 0(tmp)	! line 24
	finv	f3, f3	! line 24
	fmul	f2, f2, f3	! line 24
	fadd	f0, f0, f2	! line 65
	fsub	f8, f1, f0	! line 65
	ret
beq_else.21722:
	la	tmp, l.14409
	flw	f1, 0(tmp)	! line 66
	fless	t0, f0, f1	! line 66-67
	bne	t0, zero, beq_else.21723	! line 66-67
	la	tmp, l.14378
	flw	f1, 0(tmp)	! line 66
	la	tmp, l.14389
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
	la	tmp, l.14411
	flw	f6, 0(tmp)	! line 24
	finv	f6, f6	! line 24
	fmul	f3, f3, f6	! line 24
	fsub	f0, f0, f3	! line 24
	la	tmp, l.14413
	flw	f3, 0(tmp)	! line 24
	finv	f3, f3	! line 24
	fmul	f3, f4, f3	! line 24
	fadd	f0, f0, f3	! line 24
	la	tmp, l.14415
	flw	f3, 0(tmp)	! line 24
	finv	f3, f3	! line 24
	fmul	f3, f5, f3	! line 24
	fsub	f0, f0, f3	! line 24
	la	tmp, l.14417
	flw	f3, 0(tmp)	! line 24
	finv	f3, f3	! line 24
	fmul	f2, f2, f3	! line 24
	fadd	f0, f0, f2	! line 66
	fadd	f8, f1, f0	! line 66
	ret
beq_else.21723:
	fmul	f1, f0, f0	! line 19
	fmul	f2, f0, f1	! line 20
	fmul	f3, f1, f2	! line 21
	fmul	f4, f1, f3	! line 22
	fmul	f1, f1, f4	! line 23
	la	tmp, l.14411
	flw	f5, 0(tmp)	! line 24
	finv	f5, f5	! line 24
	fmul	f2, f2, f5	! line 24
	fsub	f0, f0, f2	! line 24
	la	tmp, l.14413
	flw	f2, 0(tmp)	! line 24
	finv	f2, f2	! line 24
	fmul	f2, f3, f2	! line 24
	fadd	f0, f0, f2	! line 24
	la	tmp, l.14415
	flw	f2, 0(tmp)	! line 24
	finv	f2, f2	! line 24
	fmul	f2, f4, f2	! line 24
	fsub	f0, f0, f2	! line 24
	la	tmp, l.14417
	flw	f2, 0(tmp)	! line 24
	finv	f2, f2	! line 24
	fmul	f1, f1, f2	! line 24
	fadd	f8, f0, f1	! line 24
	ret
rest.5913:
	li	t3, 10	! line 80
	blt	t1, t3, bge_else.21724	! line 80-84
	addi	t0, t0, 1	! line 80
	subi	t1, t1, 10	! line 80
	blt	t1, t3, bge_else.21725	! line 80
	addi	t0, t0, 1	! line 80
	subi	t1, t1, 10	! line 80
	mv	zero, t0	! line 80
	mv	zero, t1	! line 80
	mv	zero, t2	! line 80
	mv	a2, t2	! line 80
	mv	a1, t1	! line 80
	mv	a0, t0	! line 80
	jal	%zero, 	rest.5913	! line 80
bge_else.21725:
	bne	t2, zero, beq_else.21726	! line 82-83
	blt	zero, t0, bge_else.21728	! line 83
	jal	%zero, bge_cont.21729	! line 83
bge_else.21728:
	addi	t0, t0, 48	! line 83
	print_char t0	! line 83
bge_cont.21729:
	jal	%zero, beq_cont.21727	! line 82-83
beq_else.21726:
	addi	t0, t0, 48	! line 82
	print_char t0	! line 82
beq_cont.21727:
	addi	t0, t1, 48	! line 84
	print_char t0	! line 84
	ret
bge_else.21724:
	bne	t2, zero, beq_else.21730	! line 82-83
	blt	zero, t0, bge_else.21732	! line 83
	jal	%zero, bge_cont.21733	! line 83
bge_else.21732:
	addi	t0, t0, 48	! line 83
	print_char t0	! line 83
bge_cont.21733:
	jal	%zero, beq_cont.21731	! line 82-83
beq_else.21730:
	addi	t0, t0, 48	! line 82
	print_char t0	! line 82
beq_cont.21731:
	addi	t0, t1, 48	! line 84
	print_char t0	! line 84
	ret
hundred.5917:
	li	t3, 100	! line 87
	blt	t1, t3, bge_else.21734	! line 87-90
	li	t2, 1	! line 87
	addi	t0, t0, 1	! line 87
	subi	t1, t1, 100	! line 87
	blt	t1, t3, bge_else.21735	! line 87
	addi	t0, t0, 1	! line 87
	subi	t1, t1, 100	! line 87
	mv	zero, t0	! line 87
	mv	zero, t1	! line 87
	mv	zero, t2	! line 87
	mv	a2, t2	! line 87
	mv	a1, t1	! line 87
	mv	a0, t0	! line 87
	jal	%zero, 	hundred.5917	! line 87
bge_else.21735:
	blt	zero, t0, bge_else.21736	! line 89
	jal	%zero, bge_cont.21737	! line 89
bge_else.21736:
	addi	t0, t0, 48	! line 89
	print_char t0	! line 89
bge_cont.21737:
	mv	zero, t1	! line 90
	mv	zero, t2	! line 90
	mv	a2, t2	! line 90
	mv	a1, t1	! line 90
	mv	a0, zero	! line 90
	jal	%zero, 	rest.5913	! line 90
bge_else.21734:
	blt	zero, t0, bge_else.21738	! line 89
	jal	%zero, bge_cont.21739	! line 89
bge_else.21738:
	addi	t0, t0, 48	! line 89
	print_char t0	! line 89
bge_cont.21739:
	li	t0, 10	! line 80
	blt	t1, t0, bge_else.21740	! line 80-84
	li	t0, 1	! line 80
	subi	t1, t1, 10	! line 80
	mv	zero, t0	! line 80
	mv	zero, t1	! line 80
	mv	zero, t2	! line 80
	mv	a2, t2	! line 80
	mv	a1, t1	! line 80
	mv	a0, t0	! line 80
	jal	%zero, 	rest.5913	! line 80
bge_else.21740:
	bne	t2, zero, beq_else.21741	! line 82-83
	jal	%zero, beq_cont.21742	! line 82-83
beq_else.21741:
	li	t0, 48	! line 82
	print_char t0	! line 82
beq_cont.21742:
	addi	t0, t1, 48	! line 84
	print_char t0	! line 84
	ret
print_int.2536:
	li	t1, 100	! line 87
	blt	t0, t1, bge_else.21743	! line 87-90
	li	t2, 1	! line 87
	subi	t1, t0, 100	! line 87
	mv	zero, t2	! line 87
	mv	zero, t1	! line 87
	mv	zero, t2	! line 87
	mv	a2, t2	! line 87
	mv	a1, t1	! line 87
	mv	a0, t2	! line 87
	jal	%zero, 	hundred.5917	! line 87
bge_else.21743:
	mv	zero, t0	! line 89-90
	mv	a2, zero	! line 89-90
	mv	a1, t0	! line 89-90
	mv	a0, zero	! line 89-90
	jal	%zero, 	rest.5913	! line 89-90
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
	bne	t2, zero, beq_else.21744	! line 73
	bne	t1, zero, beq_else.21746	! line 73
	la	tmp, l.14389
	flw	f1, 0(tmp)	! line 73
	finv	f0, f0	! line 73
	fmul	f0, f1, f0	! line 73
	jal	%zero, beq_cont.21747	! line 73
beq_else.21746:
	la	tmp, l.14483
	flw	f1, 0(tmp)	! line 73
	finv	f0, f0	! line 73
	fmul	f0, f1, f0	! line 73
beq_cont.21747:
	jal	%zero, beq_cont.21745	! line 73
beq_else.21744:
	la	tmp, l.14389
	flw	f0, 0(tmp)	! line 73
beq_cont.21745:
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
	lw	t0, 28(a6)	! line 0
	lw	t1, 24(a6)	! line 0
	lw	t2, 20(a6)	! line 0
	lw	t3, 16(a6)	! line 0
	lw	t4, 12(a6)	! line 0
	flw	f0, 8(a6)	! line 0
	read_float f1	! line 443
	fsw	f1, 0(t4)	! line 443
	read_float f1	! line 444
	fsw	f1, 4(t4)	! line 444
	read_float f1	! line 445
	fsw	f1, 8(t4)	! line 445
	read_float f1	! line 447
	la	tmp, l.14495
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
	bne	t5, zero, beq_else.21749	! line 61
	la	tmp, l.14332
	flw	f3, 0(tmp)	! line 28
	fadd	f4, f3, f1	! line 28
	fless	t5, f2, f4	! line 28
	bne	t5, zero, beq_else.21751	! line 28
	fadd	f2, f3, f4	! line 28
	mv	zero, f2	! line 28
	mv	tmp, ra	! line 28
	fmv	f8, f2	! line 28
	subi	sp, sp, 32	! line 28
	sw	ra, 0(sp)	! line 28
	jal	ra, normalize.2514	! line 28
	lw	ra, 0(sp)	! line 28
	addi	sp, sp, 32	! line 28
	fmv	f0, f8	! line 28
	jal	%zero, beq_cont.21752	! line 28
beq_else.21751:
	fless	t5, f3, f4	! line 29-30
	bne	t5, zero, beq_else.21753	! line 29-30
	fmv	f0, f4	! line 30
	jal	%zero, beq_cont.21754	! line 29-30
beq_else.21753:
	fsub	f2, f4, f3	! line 29
	mv	zero, f2	! line 29
	mv	tmp, ra	! line 29
	fmv	f8, f2	! line 29
	subi	sp, sp, 32	! line 29
	sw	ra, 0(sp)	! line 29
	jal	ra, normalize.2514	! line 29
	lw	ra, 0(sp)	! line 29
	addi	sp, sp, 32	! line 29
	fmv	f0, f8	! line 29
beq_cont.21754:
beq_cont.21752:
	jal	%zero, beq_cont.21750	! line 61
beq_else.21749:
	la	tmp, l.14332
	flw	f3, 0(tmp)	! line 29
	fless	t5, f3, f1	! line 29-30
	bne	t5, zero, beq_else.21755	! line 29-30
	fmv	f0, f1	! line 30
	jal	%zero, beq_cont.21756	! line 29-30
beq_else.21755:
	fsub	f4, f1, f3	! line 29
	fless	t5, f2, f4	! line 29
	bne	t5, zero, beq_else.21757	! line 29
	fadd	f2, f3, f4	! line 28
	mv	zero, f2	! line 28
	mv	tmp, ra	! line 28
	fmv	f8, f2	! line 28
	subi	sp, sp, 32	! line 28
	sw	ra, 0(sp)	! line 28
	jal	ra, normalize.2514	! line 28
	lw	ra, 0(sp)	! line 28
	addi	sp, sp, 32	! line 28
	fmv	f0, f8	! line 28
	jal	%zero, beq_cont.21758	! line 29
beq_else.21757:
	fless	t5, f3, f4	! line 29-30
	bne	t5, zero, beq_else.21759	! line 29-30
	fmv	f0, f4	! line 30
	jal	%zero, beq_cont.21760	! line 29-30
beq_else.21759:
	fsub	f2, f4, f3	! line 29
	mv	zero, f2	! line 29
	mv	tmp, ra	! line 29
	fmv	f8, f2	! line 29
	subi	sp, sp, 32	! line 29
	sw	ra, 0(sp)	! line 29
	jal	ra, normalize.2514	! line 29
	lw	ra, 0(sp)	! line 29
	addi	sp, sp, 32	! line 29
	fmv	f0, f8	! line 29
beq_cont.21760:
beq_cont.21758:
beq_cont.21756:
beq_cont.21750:
	flw	f1, -28(sp)	! line 448
	fless	t0, f0, f1	! line 448
	bne	t0, zero, beq_else.21761	! line 448
	fsub	f0, f0, f1	! line 57
	la	tmp, l.14388
	flw	f2, 0(tmp)	! line 53
	fless	t0, f0, f2	! line 57
	bne	t0, zero, beq_else.21763	! line 57
	fsub	f0, f1, f0	! line 53
	mv	zero, f0	! line 53
	mv	tmp, ra	! line 53
	fmv	f8, f0	! line 53
	subi	sp, sp, 32	! line 53
	sw	ra, 0(sp)	! line 53
	jal	ra, cos_reduce_to_pi_quarter.2524	! line 53
	lw	ra, 0(sp)	! line 53
	addi	sp, sp, 32	! line 53
	fmv	f0, f8	! line 53
	fneg	f0, f0	! line 53
	jal	%zero, beq_cont.21764	! line 57
beq_else.21763:
	mv	zero, f0	! line 54
	mv	tmp, ra	! line 54
	fmv	f8, f0	! line 54
	subi	sp, sp, 32	! line 54
	sw	ra, 0(sp)	! line 54
	jal	ra, cos_reduce_to_pi_quarter.2524	! line 54
	lw	ra, 0(sp)	! line 54
	addi	sp, sp, 32	! line 54
	fmv	f0, f8	! line 54
beq_cont.21764:
	fneg	f0, f0	! line 57
	jal	%zero, beq_cont.21762	! line 448
beq_else.21761:
	la	tmp, l.14388
	flw	f2, 0(tmp)	! line 53
	fless	t0, f0, f2	! line 53-54
	bne	t0, zero, beq_else.21765	! line 53-54
	fsub	f0, f1, f0	! line 53
	mv	zero, f0	! line 53
	mv	tmp, ra	! line 53
	fmv	f8, f0	! line 53
	subi	sp, sp, 32	! line 53
	sw	ra, 0(sp)	! line 53
	jal	ra, cos_reduce_to_pi_quarter.2524	! line 53
	lw	ra, 0(sp)	! line 53
	addi	sp, sp, 32	! line 53
	fmv	f0, f8	! line 53
	fneg	f0, f0	! line 53
	jal	%zero, beq_cont.21766	! line 53-54
beq_else.21765:
	mv	zero, f0	! line 54
	mv	tmp, ra	! line 54
	fmv	f8, f0	! line 54
	subi	sp, sp, 32	! line 54
	sw	ra, 0(sp)	! line 54
	jal	ra, cos_reduce_to_pi_quarter.2524	! line 54
	lw	ra, 0(sp)	! line 54
	addi	sp, sp, 32	! line 54
	fmv	f0, f8	! line 54
beq_cont.21766:
beq_cont.21762:
	la	tmp, l.14330
	flw	f1, 0(tmp)	! line 28
	flw	f2, -24(sp)	! line 45
	fless	t0, f1, f2	! line 45
	fsw	f0, -32(sp)	! line 45
	bne	t0, zero, beq_else.21767	! line 45
	la	tmp, l.14332
	flw	f3, 0(tmp)	! line 28
	fadd	f2, f3, f2	! line 28
	fless	t0, f1, f2	! line 28
	bne	t0, zero, beq_else.21769	! line 28
	fadd	f1, f3, f2	! line 28
	mv	zero, f1	! line 28
	mv	tmp, ra	! line 28
	fmv	f8, f1	! line 28
	subi	sp, sp, 40	! line 28
	sw	ra, 0(sp)	! line 28
	jal	ra, normalize.2514	! line 28
	lw	ra, 0(sp)	! line 28
	addi	sp, sp, 40	! line 28
	fmv	f0, f8	! line 28
	jal	%zero, beq_cont.21770	! line 28
beq_else.21769:
	fless	t0, f3, f2	! line 29-30
	bne	t0, zero, beq_else.21771	! line 29-30
	fmv	f0, f2	! line 30
	jal	%zero, beq_cont.21772	! line 29-30
beq_else.21771:
	fsub	f1, f2, f3	! line 29
	mv	zero, f1	! line 29
	mv	tmp, ra	! line 29
	fmv	f8, f1	! line 29
	subi	sp, sp, 40	! line 29
	sw	ra, 0(sp)	! line 29
	jal	ra, normalize.2514	! line 29
	lw	ra, 0(sp)	! line 29
	addi	sp, sp, 40	! line 29
	fmv	f0, f8	! line 29
beq_cont.21772:
beq_cont.21770:
	jal	%zero, beq_cont.21768	! line 45
beq_else.21767:
	la	tmp, l.14332
	flw	f3, 0(tmp)	! line 29
	fless	t0, f3, f2	! line 29-30
	bne	t0, zero, beq_else.21773	! line 29-30
	fmv	f0, f2	! line 30
	jal	%zero, beq_cont.21774	! line 29-30
beq_else.21773:
	fsub	f2, f2, f3	! line 29
	fless	t0, f1, f2	! line 29
	bne	t0, zero, beq_else.21775	! line 29
	fadd	f1, f3, f2	! line 28
	mv	zero, f1	! line 28
	mv	tmp, ra	! line 28
	fmv	f8, f1	! line 28
	subi	sp, sp, 40	! line 28
	sw	ra, 0(sp)	! line 28
	jal	ra, normalize.2514	! line 28
	lw	ra, 0(sp)	! line 28
	addi	sp, sp, 40	! line 28
	fmv	f0, f8	! line 28
	jal	%zero, beq_cont.21776	! line 29
beq_else.21775:
	fless	t0, f3, f2	! line 29-30
	bne	t0, zero, beq_else.21777	! line 29-30
	fmv	f0, f2	! line 30
	jal	%zero, beq_cont.21778	! line 29-30
beq_else.21777:
	fsub	f1, f2, f3	! line 29
	mv	zero, f1	! line 29
	mv	tmp, ra	! line 29
	fmv	f8, f1	! line 29
	subi	sp, sp, 40	! line 29
	sw	ra, 0(sp)	! line 29
	jal	ra, normalize.2514	! line 29
	lw	ra, 0(sp)	! line 29
	addi	sp, sp, 40	! line 29
	fmv	f0, f8	! line 29
beq_cont.21778:
beq_cont.21776:
beq_cont.21774:
beq_cont.21768:
	flw	f1, -28(sp)	! line 449
	fless	t0, f0, f1	! line 449
	bne	t0, zero, beq_else.21779	! line 449
	fsub	f0, f0, f1	! line 41
	la	tmp, l.14388
	flw	f2, 0(tmp)	! line 37
	fless	t0, f0, f2	! line 41
	bne	t0, zero, beq_else.21781	! line 41
	fsub	f0, f1, f0	! line 37
	mv	zero, f0	! line 37
	mv	tmp, ra	! line 37
	fmv	f8, f0	! line 37
	subi	sp, sp, 40	! line 37
	sw	ra, 0(sp)	! line 37
	jal	ra, sin_reduce_to_pi_quarter.2516	! line 37
	lw	ra, 0(sp)	! line 37
	addi	sp, sp, 40	! line 37
	fmv	f0, f8	! line 37
	jal	%zero, beq_cont.21782	! line 41
beq_else.21781:
	mv	zero, f0	! line 38
	mv	tmp, ra	! line 38
	fmv	f8, f0	! line 38
	subi	sp, sp, 40	! line 38
	sw	ra, 0(sp)	! line 38
	jal	ra, sin_reduce_to_pi_quarter.2516	! line 38
	lw	ra, 0(sp)	! line 38
	addi	sp, sp, 40	! line 38
	fmv	f0, f8	! line 38
beq_cont.21782:
	fneg	f0, f0	! line 41
	jal	%zero, beq_cont.21780	! line 449
beq_else.21779:
	la	tmp, l.14388
	flw	f2, 0(tmp)	! line 37
	fless	t0, f0, f2	! line 37-38
	bne	t0, zero, beq_else.21783	! line 37-38
	fsub	f0, f1, f0	! line 37
	mv	zero, f0	! line 37
	mv	tmp, ra	! line 37
	fmv	f8, f0	! line 37
	subi	sp, sp, 40	! line 37
	sw	ra, 0(sp)	! line 37
	jal	ra, sin_reduce_to_pi_quarter.2516	! line 37
	lw	ra, 0(sp)	! line 37
	addi	sp, sp, 40	! line 37
	fmv	f0, f8	! line 37
	jal	%zero, beq_cont.21784	! line 37-38
beq_else.21783:
	mv	zero, f0	! line 38
	mv	tmp, ra	! line 38
	fmv	f8, f0	! line 38
	subi	sp, sp, 40	! line 38
	sw	ra, 0(sp)	! line 38
	jal	ra, sin_reduce_to_pi_quarter.2516	! line 38
	lw	ra, 0(sp)	! line 38
	addi	sp, sp, 40	! line 38
	fmv	f0, f8	! line 38
beq_cont.21784:
beq_cont.21780:
	read_float f1	! line 450
	la	tmp, l.14495
	flw	f2, 0(tmp)	! line 436
	fmul	f1, f1, f2	! line 450
	la	tmp, l.14330
	flw	f2, 0(tmp)	! line 28
	fless	t0, f2, f1	! line 61
	fsw	f0, -36(sp)	! line 61
	fsw	f1, -40(sp)	! line 61
	bne	t0, zero, beq_else.21785	! line 61
	la	tmp, l.14332
	flw	f3, 0(tmp)	! line 28
	fadd	f4, f3, f1	! line 28
	fless	t0, f2, f4	! line 28
	bne	t0, zero, beq_else.21787	! line 28
	fadd	f2, f3, f4	! line 28
	mv	zero, f2	! line 28
	mv	tmp, ra	! line 28
	fmv	f8, f2	! line 28
	subi	sp, sp, 48	! line 28
	sw	ra, 0(sp)	! line 28
	jal	ra, normalize.2514	! line 28
	lw	ra, 0(sp)	! line 28
	addi	sp, sp, 48	! line 28
	fmv	f0, f8	! line 28
	jal	%zero, beq_cont.21788	! line 28
beq_else.21787:
	fless	t0, f3, f4	! line 29-30
	bne	t0, zero, beq_else.21789	! line 29-30
	fmv	f0, f4	! line 30
	jal	%zero, beq_cont.21790	! line 29-30
beq_else.21789:
	fsub	f2, f4, f3	! line 29
	mv	zero, f2	! line 29
	mv	tmp, ra	! line 29
	fmv	f8, f2	! line 29
	subi	sp, sp, 48	! line 29
	sw	ra, 0(sp)	! line 29
	jal	ra, normalize.2514	! line 29
	lw	ra, 0(sp)	! line 29
	addi	sp, sp, 48	! line 29
	fmv	f0, f8	! line 29
beq_cont.21790:
beq_cont.21788:
	jal	%zero, beq_cont.21786	! line 61
beq_else.21785:
	la	tmp, l.14332
	flw	f3, 0(tmp)	! line 29
	fless	t0, f3, f1	! line 29-30
	bne	t0, zero, beq_else.21791	! line 29-30
	fmv	f0, f1	! line 30
	jal	%zero, beq_cont.21792	! line 29-30
beq_else.21791:
	fsub	f4, f1, f3	! line 29
	fless	t0, f2, f4	! line 29
	bne	t0, zero, beq_else.21793	! line 29
	fadd	f2, f3, f4	! line 28
	mv	zero, f2	! line 28
	mv	tmp, ra	! line 28
	fmv	f8, f2	! line 28
	subi	sp, sp, 48	! line 28
	sw	ra, 0(sp)	! line 28
	jal	ra, normalize.2514	! line 28
	lw	ra, 0(sp)	! line 28
	addi	sp, sp, 48	! line 28
	fmv	f0, f8	! line 28
	jal	%zero, beq_cont.21794	! line 29
beq_else.21793:
	fless	t0, f3, f4	! line 29-30
	bne	t0, zero, beq_else.21795	! line 29-30
	fmv	f0, f4	! line 30
	jal	%zero, beq_cont.21796	! line 29-30
beq_else.21795:
	fsub	f2, f4, f3	! line 29
	mv	zero, f2	! line 29
	mv	tmp, ra	! line 29
	fmv	f8, f2	! line 29
	subi	sp, sp, 48	! line 29
	sw	ra, 0(sp)	! line 29
	jal	ra, normalize.2514	! line 29
	lw	ra, 0(sp)	! line 29
	addi	sp, sp, 48	! line 29
	fmv	f0, f8	! line 29
beq_cont.21796:
beq_cont.21794:
beq_cont.21792:
beq_cont.21786:
	flw	f1, -28(sp)	! line 451
	fless	t0, f0, f1	! line 451
	bne	t0, zero, beq_else.21797	! line 451
	fsub	f0, f0, f1	! line 57
	la	tmp, l.14388
	flw	f2, 0(tmp)	! line 53
	fless	t0, f0, f2	! line 57
	bne	t0, zero, beq_else.21799	! line 57
	fsub	f0, f1, f0	! line 53
	mv	zero, f0	! line 53
	mv	tmp, ra	! line 53
	fmv	f8, f0	! line 53
	subi	sp, sp, 48	! line 53
	sw	ra, 0(sp)	! line 53
	jal	ra, cos_reduce_to_pi_quarter.2524	! line 53
	lw	ra, 0(sp)	! line 53
	addi	sp, sp, 48	! line 53
	fmv	f0, f8	! line 53
	fneg	f0, f0	! line 53
	jal	%zero, beq_cont.21800	! line 57
beq_else.21799:
	mv	zero, f0	! line 54
	mv	tmp, ra	! line 54
	fmv	f8, f0	! line 54
	subi	sp, sp, 48	! line 54
	sw	ra, 0(sp)	! line 54
	jal	ra, cos_reduce_to_pi_quarter.2524	! line 54
	lw	ra, 0(sp)	! line 54
	addi	sp, sp, 48	! line 54
	fmv	f0, f8	! line 54
beq_cont.21800:
	fneg	f0, f0	! line 57
	jal	%zero, beq_cont.21798	! line 451
beq_else.21797:
	la	tmp, l.14388
	flw	f2, 0(tmp)	! line 53
	fless	t0, f0, f2	! line 53-54
	bne	t0, zero, beq_else.21801	! line 53-54
	fsub	f0, f1, f0	! line 53
	mv	zero, f0	! line 53
	mv	tmp, ra	! line 53
	fmv	f8, f0	! line 53
	subi	sp, sp, 48	! line 53
	sw	ra, 0(sp)	! line 53
	jal	ra, cos_reduce_to_pi_quarter.2524	! line 53
	lw	ra, 0(sp)	! line 53
	addi	sp, sp, 48	! line 53
	fmv	f0, f8	! line 53
	fneg	f0, f0	! line 53
	jal	%zero, beq_cont.21802	! line 53-54
beq_else.21801:
	mv	zero, f0	! line 54
	mv	tmp, ra	! line 54
	fmv	f8, f0	! line 54
	subi	sp, sp, 48	! line 54
	sw	ra, 0(sp)	! line 54
	jal	ra, cos_reduce_to_pi_quarter.2524	! line 54
	lw	ra, 0(sp)	! line 54
	addi	sp, sp, 48	! line 54
	fmv	f0, f8	! line 54
beq_cont.21802:
beq_cont.21798:
	la	tmp, l.14330
	flw	f1, 0(tmp)	! line 28
	flw	f2, -40(sp)	! line 45
	fless	t0, f1, f2	! line 45
	fsw	f0, -44(sp)	! line 45
	bne	t0, zero, beq_else.21803	! line 45
	la	tmp, l.14332
	flw	f3, 0(tmp)	! line 28
	fadd	f2, f3, f2	! line 28
	fless	t0, f1, f2	! line 28
	bne	t0, zero, beq_else.21805	! line 28
	fadd	f1, f3, f2	! line 28
	mv	zero, f1	! line 28
	mv	tmp, ra	! line 28
	fmv	f8, f1	! line 28
	subi	sp, sp, 48	! line 28
	sw	ra, 0(sp)	! line 28
	jal	ra, normalize.2514	! line 28
	lw	ra, 0(sp)	! line 28
	addi	sp, sp, 48	! line 28
	fmv	f0, f8	! line 28
	jal	%zero, beq_cont.21806	! line 28
beq_else.21805:
	fless	t0, f3, f2	! line 29-30
	bne	t0, zero, beq_else.21807	! line 29-30
	fmv	f0, f2	! line 30
	jal	%zero, beq_cont.21808	! line 29-30
beq_else.21807:
	fsub	f1, f2, f3	! line 29
	mv	zero, f1	! line 29
	mv	tmp, ra	! line 29
	fmv	f8, f1	! line 29
	subi	sp, sp, 48	! line 29
	sw	ra, 0(sp)	! line 29
	jal	ra, normalize.2514	! line 29
	lw	ra, 0(sp)	! line 29
	addi	sp, sp, 48	! line 29
	fmv	f0, f8	! line 29
beq_cont.21808:
beq_cont.21806:
	jal	%zero, beq_cont.21804	! line 45
beq_else.21803:
	la	tmp, l.14332
	flw	f3, 0(tmp)	! line 29
	fless	t0, f3, f2	! line 29-30
	bne	t0, zero, beq_else.21809	! line 29-30
	fmv	f0, f2	! line 30
	jal	%zero, beq_cont.21810	! line 29-30
beq_else.21809:
	fsub	f2, f2, f3	! line 29
	fless	t0, f1, f2	! line 29
	bne	t0, zero, beq_else.21811	! line 29
	fadd	f1, f3, f2	! line 28
	mv	zero, f1	! line 28
	mv	tmp, ra	! line 28
	fmv	f8, f1	! line 28
	subi	sp, sp, 48	! line 28
	sw	ra, 0(sp)	! line 28
	jal	ra, normalize.2514	! line 28
	lw	ra, 0(sp)	! line 28
	addi	sp, sp, 48	! line 28
	fmv	f0, f8	! line 28
	jal	%zero, beq_cont.21812	! line 29
beq_else.21811:
	fless	t0, f3, f2	! line 29-30
	bne	t0, zero, beq_else.21813	! line 29-30
	fmv	f0, f2	! line 30
	jal	%zero, beq_cont.21814	! line 29-30
beq_else.21813:
	fsub	f1, f2, f3	! line 29
	mv	zero, f1	! line 29
	mv	tmp, ra	! line 29
	fmv	f8, f1	! line 29
	subi	sp, sp, 48	! line 29
	sw	ra, 0(sp)	! line 29
	jal	ra, normalize.2514	! line 29
	lw	ra, 0(sp)	! line 29
	addi	sp, sp, 48	! line 29
	fmv	f0, f8	! line 29
beq_cont.21814:
beq_cont.21812:
beq_cont.21810:
beq_cont.21804:
	flw	f1, -28(sp)	! line 452
	fless	t0, f0, f1	! line 452
	bne	t0, zero, beq_else.21815	! line 452
	fsub	f0, f0, f1	! line 41
	la	tmp, l.14388
	flw	f2, 0(tmp)	! line 37
	fless	t0, f0, f2	! line 41
	bne	t0, zero, beq_else.21817	! line 41
	fsub	f0, f1, f0	! line 37
	mv	zero, f0	! line 37
	mv	tmp, ra	! line 37
	fmv	f8, f0	! line 37
	subi	sp, sp, 48	! line 37
	sw	ra, 0(sp)	! line 37
	jal	ra, sin_reduce_to_pi_quarter.2516	! line 37
	lw	ra, 0(sp)	! line 37
	addi	sp, sp, 48	! line 37
	fmv	f0, f8	! line 37
	jal	%zero, beq_cont.21818	! line 41
beq_else.21817:
	mv	zero, f0	! line 38
	mv	tmp, ra	! line 38
	fmv	f8, f0	! line 38
	subi	sp, sp, 48	! line 38
	sw	ra, 0(sp)	! line 38
	jal	ra, sin_reduce_to_pi_quarter.2516	! line 38
	lw	ra, 0(sp)	! line 38
	addi	sp, sp, 48	! line 38
	fmv	f0, f8	! line 38
beq_cont.21818:
	fneg	f0, f0	! line 41
	jal	%zero, beq_cont.21816	! line 452
beq_else.21815:
	la	tmp, l.14388
	flw	f2, 0(tmp)	! line 37
	fless	t0, f0, f2	! line 37-38
	bne	t0, zero, beq_else.21819	! line 37-38
	fsub	f0, f1, f0	! line 37
	mv	zero, f0	! line 37
	mv	tmp, ra	! line 37
	fmv	f8, f0	! line 37
	subi	sp, sp, 48	! line 37
	sw	ra, 0(sp)	! line 37
	jal	ra, sin_reduce_to_pi_quarter.2516	! line 37
	lw	ra, 0(sp)	! line 37
	addi	sp, sp, 48	! line 37
	fmv	f0, f8	! line 37
	jal	%zero, beq_cont.21820	! line 37-38
beq_else.21819:
	mv	zero, f0	! line 38
	mv	tmp, ra	! line 38
	fmv	f8, f0	! line 38
	subi	sp, sp, 48	! line 38
	sw	ra, 0(sp)	! line 38
	jal	ra, sin_reduce_to_pi_quarter.2516	! line 38
	lw	ra, 0(sp)	! line 38
	addi	sp, sp, 48	! line 38
	fmv	f0, f8	! line 38
beq_cont.21820:
beq_cont.21816:
	flw	f1, -32(sp)	! line 454
	fmul	f2, f1, f0	! line 454
	la	tmp, l.14564
	flw	f3, 0(tmp)	! line 454
	fmul	f2, f2, f3	! line 454
	lw	t0, -20(sp)	! line 454
	fsw	f2, 0(t0)	! line 454
	la	tmp, l.14566
	flw	f2, 0(tmp)	! line 455
	flw	f3, -36(sp)	! line 455
	fmul	f2, f2, f3	! line 455
	fsw	f2, 4(t0)	! line 455
	flw	f2, -44(sp)	! line 456
	fmul	f4, f1, f2	! line 456
	la	tmp, l.14564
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
	flw	f0, 16(a6)	! line 0
	lw	t0, 8(a6)	! line 0
	lw	t1, 4(a6)	! line 0
	read_int t2	! line 475
	read_float f1	! line 478
	la	tmp, l.14495
	flw	f2, 0(tmp)	! line 436
	fmul	f1, f1, f2	! line 478
	la	tmp, l.14330
	flw	f2, 0(tmp)	! line 28
	fless	t2, f2, f1	! line 45
	sw	t1, -4(sp)	! line 45
	fsw	f1, -8(sp)	! line 45
	sw	t0, -12(sp)	! line 45
	fsw	f0, -16(sp)	! line 45
	bne	t2, zero, beq_else.21822	! line 45
	la	tmp, l.14332
	flw	f3, 0(tmp)	! line 28
	fadd	f4, f3, f1	! line 28
	fless	t2, f2, f4	! line 28
	bne	t2, zero, beq_else.21824	! line 28
	fadd	f2, f3, f4	! line 28
	mv	zero, f2	! line 28
	mv	tmp, ra	! line 28
	fmv	f8, f2	! line 28
	subi	sp, sp, 24	! line 28
	sw	ra, 0(sp)	! line 28
	jal	ra, normalize.2514	! line 28
	lw	ra, 0(sp)	! line 28
	addi	sp, sp, 24	! line 28
	fmv	f0, f8	! line 28
	jal	%zero, beq_cont.21825	! line 28
beq_else.21824:
	fless	t2, f3, f4	! line 29-30
	bne	t2, zero, beq_else.21826	! line 29-30
	fmv	f0, f4	! line 30
	jal	%zero, beq_cont.21827	! line 29-30
beq_else.21826:
	fsub	f2, f4, f3	! line 29
	mv	zero, f2	! line 29
	mv	tmp, ra	! line 29
	fmv	f8, f2	! line 29
	subi	sp, sp, 24	! line 29
	sw	ra, 0(sp)	! line 29
	jal	ra, normalize.2514	! line 29
	lw	ra, 0(sp)	! line 29
	addi	sp, sp, 24	! line 29
	fmv	f0, f8	! line 29
beq_cont.21827:
beq_cont.21825:
	jal	%zero, beq_cont.21823	! line 45
beq_else.21822:
	la	tmp, l.14332
	flw	f3, 0(tmp)	! line 29
	fless	t2, f3, f1	! line 29-30
	bne	t2, zero, beq_else.21828	! line 29-30
	fmv	f0, f1	! line 30
	jal	%zero, beq_cont.21829	! line 29-30
beq_else.21828:
	fsub	f4, f1, f3	! line 29
	fless	t2, f2, f4	! line 29
	bne	t2, zero, beq_else.21830	! line 29
	fadd	f2, f3, f4	! line 28
	mv	zero, f2	! line 28
	mv	tmp, ra	! line 28
	fmv	f8, f2	! line 28
	subi	sp, sp, 24	! line 28
	sw	ra, 0(sp)	! line 28
	jal	ra, normalize.2514	! line 28
	lw	ra, 0(sp)	! line 28
	addi	sp, sp, 24	! line 28
	fmv	f0, f8	! line 28
	jal	%zero, beq_cont.21831	! line 29
beq_else.21830:
	fless	t2, f3, f4	! line 29-30
	bne	t2, zero, beq_else.21832	! line 29-30
	fmv	f0, f4	! line 30
	jal	%zero, beq_cont.21833	! line 29-30
beq_else.21832:
	fsub	f2, f4, f3	! line 29
	mv	zero, f2	! line 29
	mv	tmp, ra	! line 29
	fmv	f8, f2	! line 29
	subi	sp, sp, 24	! line 29
	sw	ra, 0(sp)	! line 29
	jal	ra, normalize.2514	! line 29
	lw	ra, 0(sp)	! line 29
	addi	sp, sp, 24	! line 29
	fmv	f0, f8	! line 29
beq_cont.21833:
beq_cont.21831:
beq_cont.21829:
beq_cont.21823:
	flw	f1, -16(sp)	! line 479
	fless	t0, f0, f1	! line 479
	bne	t0, zero, beq_else.21834	! line 479
	fsub	f0, f0, f1	! line 41
	la	tmp, l.14388
	flw	f2, 0(tmp)	! line 37
	fless	t0, f0, f2	! line 41
	bne	t0, zero, beq_else.21836	! line 41
	fsub	f0, f1, f0	! line 37
	mv	zero, f0	! line 37
	mv	tmp, ra	! line 37
	fmv	f8, f0	! line 37
	subi	sp, sp, 24	! line 37
	sw	ra, 0(sp)	! line 37
	jal	ra, sin_reduce_to_pi_quarter.2516	! line 37
	lw	ra, 0(sp)	! line 37
	addi	sp, sp, 24	! line 37
	fmv	f0, f8	! line 37
	jal	%zero, beq_cont.21837	! line 41
beq_else.21836:
	mv	zero, f0	! line 38
	mv	tmp, ra	! line 38
	fmv	f8, f0	! line 38
	subi	sp, sp, 24	! line 38
	sw	ra, 0(sp)	! line 38
	jal	ra, sin_reduce_to_pi_quarter.2516	! line 38
	lw	ra, 0(sp)	! line 38
	addi	sp, sp, 24	! line 38
	fmv	f0, f8	! line 38
beq_cont.21837:
	fneg	f0, f0	! line 41
	jal	%zero, beq_cont.21835	! line 479
beq_else.21834:
	la	tmp, l.14388
	flw	f2, 0(tmp)	! line 37
	fless	t0, f0, f2	! line 37-38
	bne	t0, zero, beq_else.21838	! line 37-38
	fsub	f0, f1, f0	! line 37
	mv	zero, f0	! line 37
	mv	tmp, ra	! line 37
	fmv	f8, f0	! line 37
	subi	sp, sp, 24	! line 37
	sw	ra, 0(sp)	! line 37
	jal	ra, sin_reduce_to_pi_quarter.2516	! line 37
	lw	ra, 0(sp)	! line 37
	addi	sp, sp, 24	! line 37
	fmv	f0, f8	! line 37
	jal	%zero, beq_cont.21839	! line 37-38
beq_else.21838:
	mv	zero, f0	! line 38
	mv	tmp, ra	! line 38
	fmv	f8, f0	! line 38
	subi	sp, sp, 24	! line 38
	sw	ra, 0(sp)	! line 38
	jal	ra, sin_reduce_to_pi_quarter.2516	! line 38
	lw	ra, 0(sp)	! line 38
	addi	sp, sp, 24	! line 38
	fmv	f0, f8	! line 38
beq_cont.21839:
beq_cont.21835:
	fneg	f0, f0	! line 480
	lw	t0, -12(sp)	! line 480
	fsw	f0, 4(t0)	! line 480
	read_float f0	! line 481
	la	tmp, l.14495
	flw	f1, 0(tmp)	! line 436
	fmul	f0, f0, f1	! line 481
	la	tmp, l.14330
	flw	f1, 0(tmp)	! line 28
	flw	f2, -8(sp)	! line 61
	fless	t1, f1, f2	! line 61
	fsw	f0, -20(sp)	! line 61
	bne	t1, zero, beq_else.21840	! line 61
	la	tmp, l.14332
	flw	f3, 0(tmp)	! line 28
	fadd	f2, f3, f2	! line 28
	fless	t1, f1, f2	! line 28
	bne	t1, zero, beq_else.21842	! line 28
	fadd	f1, f3, f2	! line 28
	mv	zero, f1	! line 28
	mv	tmp, ra	! line 28
	fmv	f8, f1	! line 28
	subi	sp, sp, 24	! line 28
	sw	ra, 0(sp)	! line 28
	jal	ra, normalize.2514	! line 28
	lw	ra, 0(sp)	! line 28
	addi	sp, sp, 24	! line 28
	fmv	f0, f8	! line 28
	jal	%zero, beq_cont.21843	! line 28
beq_else.21842:
	fless	t1, f3, f2	! line 29-30
	bne	t1, zero, beq_else.21844	! line 29-30
	fmv	f0, f2	! line 30
	jal	%zero, beq_cont.21845	! line 29-30
beq_else.21844:
	fsub	f1, f2, f3	! line 29
	mv	zero, f1	! line 29
	mv	tmp, ra	! line 29
	fmv	f8, f1	! line 29
	subi	sp, sp, 24	! line 29
	sw	ra, 0(sp)	! line 29
	jal	ra, normalize.2514	! line 29
	lw	ra, 0(sp)	! line 29
	addi	sp, sp, 24	! line 29
	fmv	f0, f8	! line 29
beq_cont.21845:
beq_cont.21843:
	jal	%zero, beq_cont.21841	! line 61
beq_else.21840:
	la	tmp, l.14332
	flw	f3, 0(tmp)	! line 29
	fless	t1, f3, f2	! line 29-30
	bne	t1, zero, beq_else.21846	! line 29-30
	fmv	f0, f2	! line 30
	jal	%zero, beq_cont.21847	! line 29-30
beq_else.21846:
	fsub	f2, f2, f3	! line 29
	fless	t1, f1, f2	! line 29
	bne	t1, zero, beq_else.21848	! line 29
	fadd	f1, f3, f2	! line 28
	mv	zero, f1	! line 28
	mv	tmp, ra	! line 28
	fmv	f8, f1	! line 28
	subi	sp, sp, 24	! line 28
	sw	ra, 0(sp)	! line 28
	jal	ra, normalize.2514	! line 28
	lw	ra, 0(sp)	! line 28
	addi	sp, sp, 24	! line 28
	fmv	f0, f8	! line 28
	jal	%zero, beq_cont.21849	! line 29
beq_else.21848:
	fless	t1, f3, f2	! line 29-30
	bne	t1, zero, beq_else.21850	! line 29-30
	fmv	f0, f2	! line 30
	jal	%zero, beq_cont.21851	! line 29-30
beq_else.21850:
	fsub	f1, f2, f3	! line 29
	mv	zero, f1	! line 29
	mv	tmp, ra	! line 29
	fmv	f8, f1	! line 29
	subi	sp, sp, 24	! line 29
	sw	ra, 0(sp)	! line 29
	jal	ra, normalize.2514	! line 29
	lw	ra, 0(sp)	! line 29
	addi	sp, sp, 24	! line 29
	fmv	f0, f8	! line 29
beq_cont.21851:
beq_cont.21849:
beq_cont.21847:
beq_cont.21841:
	flw	f1, -16(sp)	! line 482
	fless	t0, f0, f1	! line 482
	bne	t0, zero, beq_else.21852	! line 482
	fsub	f0, f0, f1	! line 57
	la	tmp, l.14388
	flw	f2, 0(tmp)	! line 53
	fless	t0, f0, f2	! line 57
	bne	t0, zero, beq_else.21854	! line 57
	fsub	f0, f1, f0	! line 53
	mv	zero, f0	! line 53
	mv	tmp, ra	! line 53
	fmv	f8, f0	! line 53
	subi	sp, sp, 24	! line 53
	sw	ra, 0(sp)	! line 53
	jal	ra, cos_reduce_to_pi_quarter.2524	! line 53
	lw	ra, 0(sp)	! line 53
	addi	sp, sp, 24	! line 53
	fmv	f0, f8	! line 53
	fneg	f0, f0	! line 53
	jal	%zero, beq_cont.21855	! line 57
beq_else.21854:
	mv	zero, f0	! line 54
	mv	tmp, ra	! line 54
	fmv	f8, f0	! line 54
	subi	sp, sp, 24	! line 54
	sw	ra, 0(sp)	! line 54
	jal	ra, cos_reduce_to_pi_quarter.2524	! line 54
	lw	ra, 0(sp)	! line 54
	addi	sp, sp, 24	! line 54
	fmv	f0, f8	! line 54
beq_cont.21855:
	fneg	f0, f0	! line 57
	jal	%zero, beq_cont.21853	! line 482
beq_else.21852:
	la	tmp, l.14388
	flw	f2, 0(tmp)	! line 53
	fless	t0, f0, f2	! line 53-54
	bne	t0, zero, beq_else.21856	! line 53-54
	fsub	f0, f1, f0	! line 53
	mv	zero, f0	! line 53
	mv	tmp, ra	! line 53
	fmv	f8, f0	! line 53
	subi	sp, sp, 24	! line 53
	sw	ra, 0(sp)	! line 53
	jal	ra, cos_reduce_to_pi_quarter.2524	! line 53
	lw	ra, 0(sp)	! line 53
	addi	sp, sp, 24	! line 53
	fmv	f0, f8	! line 53
	fneg	f0, f0	! line 53
	jal	%zero, beq_cont.21857	! line 53-54
beq_else.21856:
	mv	zero, f0	! line 54
	mv	tmp, ra	! line 54
	fmv	f8, f0	! line 54
	subi	sp, sp, 24	! line 54
	sw	ra, 0(sp)	! line 54
	jal	ra, cos_reduce_to_pi_quarter.2524	! line 54
	lw	ra, 0(sp)	! line 54
	addi	sp, sp, 24	! line 54
	fmv	f0, f8	! line 54
beq_cont.21857:
beq_cont.21853:
	la	tmp, l.14330
	flw	f1, 0(tmp)	! line 28
	flw	f2, -20(sp)	! line 45
	fless	t0, f1, f2	! line 45
	fsw	f0, -24(sp)	! line 45
	bne	t0, zero, beq_else.21858	! line 45
	la	tmp, l.14332
	flw	f3, 0(tmp)	! line 28
	fadd	f4, f3, f2	! line 28
	fless	t0, f1, f4	! line 28
	bne	t0, zero, beq_else.21860	! line 28
	fadd	f1, f3, f4	! line 28
	mv	zero, f1	! line 28
	mv	tmp, ra	! line 28
	fmv	f8, f1	! line 28
	subi	sp, sp, 32	! line 28
	sw	ra, 0(sp)	! line 28
	jal	ra, normalize.2514	! line 28
	lw	ra, 0(sp)	! line 28
	addi	sp, sp, 32	! line 28
	fmv	f0, f8	! line 28
	jal	%zero, beq_cont.21861	! line 28
beq_else.21860:
	fless	t0, f3, f4	! line 29-30
	bne	t0, zero, beq_else.21862	! line 29-30
	fmv	f0, f4	! line 30
	jal	%zero, beq_cont.21863	! line 29-30
beq_else.21862:
	fsub	f1, f4, f3	! line 29
	mv	zero, f1	! line 29
	mv	tmp, ra	! line 29
	fmv	f8, f1	! line 29
	subi	sp, sp, 32	! line 29
	sw	ra, 0(sp)	! line 29
	jal	ra, normalize.2514	! line 29
	lw	ra, 0(sp)	! line 29
	addi	sp, sp, 32	! line 29
	fmv	f0, f8	! line 29
beq_cont.21863:
beq_cont.21861:
	jal	%zero, beq_cont.21859	! line 45
beq_else.21858:
	la	tmp, l.14332
	flw	f3, 0(tmp)	! line 29
	fless	t0, f3, f2	! line 29-30
	bne	t0, zero, beq_else.21864	! line 29-30
	fmv	f0, f2	! line 30
	jal	%zero, beq_cont.21865	! line 29-30
beq_else.21864:
	fsub	f4, f2, f3	! line 29
	fless	t0, f1, f4	! line 29
	bne	t0, zero, beq_else.21866	! line 29
	fadd	f1, f3, f4	! line 28
	mv	zero, f1	! line 28
	mv	tmp, ra	! line 28
	fmv	f8, f1	! line 28
	subi	sp, sp, 32	! line 28
	sw	ra, 0(sp)	! line 28
	jal	ra, normalize.2514	! line 28
	lw	ra, 0(sp)	! line 28
	addi	sp, sp, 32	! line 28
	fmv	f0, f8	! line 28
	jal	%zero, beq_cont.21867	! line 29
beq_else.21866:
	fless	t0, f3, f4	! line 29-30
	bne	t0, zero, beq_else.21868	! line 29-30
	fmv	f0, f4	! line 30
	jal	%zero, beq_cont.21869	! line 29-30
beq_else.21868:
	fsub	f1, f4, f3	! line 29
	mv	zero, f1	! line 29
	mv	tmp, ra	! line 29
	fmv	f8, f1	! line 29
	subi	sp, sp, 32	! line 29
	sw	ra, 0(sp)	! line 29
	jal	ra, normalize.2514	! line 29
	lw	ra, 0(sp)	! line 29
	addi	sp, sp, 32	! line 29
	fmv	f0, f8	! line 29
beq_cont.21869:
beq_cont.21867:
beq_cont.21865:
beq_cont.21859:
	flw	f1, -16(sp)	! line 483
	fless	t0, f0, f1	! line 483
	bne	t0, zero, beq_else.21870	! line 483
	fsub	f0, f0, f1	! line 41
	la	tmp, l.14388
	flw	f2, 0(tmp)	! line 37
	fless	t0, f0, f2	! line 41
	bne	t0, zero, beq_else.21872	! line 41
	fsub	f0, f1, f0	! line 37
	mv	zero, f0	! line 37
	mv	tmp, ra	! line 37
	fmv	f8, f0	! line 37
	subi	sp, sp, 32	! line 37
	sw	ra, 0(sp)	! line 37
	jal	ra, sin_reduce_to_pi_quarter.2516	! line 37
	lw	ra, 0(sp)	! line 37
	addi	sp, sp, 32	! line 37
	fmv	f0, f8	! line 37
	jal	%zero, beq_cont.21873	! line 41
beq_else.21872:
	mv	zero, f0	! line 38
	mv	tmp, ra	! line 38
	fmv	f8, f0	! line 38
	subi	sp, sp, 32	! line 38
	sw	ra, 0(sp)	! line 38
	jal	ra, sin_reduce_to_pi_quarter.2516	! line 38
	lw	ra, 0(sp)	! line 38
	addi	sp, sp, 32	! line 38
	fmv	f0, f8	! line 38
beq_cont.21873:
	fneg	f0, f0	! line 41
	jal	%zero, beq_cont.21871	! line 483
beq_else.21870:
	la	tmp, l.14388
	flw	f2, 0(tmp)	! line 37
	fless	t0, f0, f2	! line 37-38
	bne	t0, zero, beq_else.21874	! line 37-38
	fsub	f0, f1, f0	! line 37
	mv	zero, f0	! line 37
	mv	tmp, ra	! line 37
	fmv	f8, f0	! line 37
	subi	sp, sp, 32	! line 37
	sw	ra, 0(sp)	! line 37
	jal	ra, sin_reduce_to_pi_quarter.2516	! line 37
	lw	ra, 0(sp)	! line 37
	addi	sp, sp, 32	! line 37
	fmv	f0, f8	! line 37
	jal	%zero, beq_cont.21875	! line 37-38
beq_else.21874:
	mv	zero, f0	! line 38
	mv	tmp, ra	! line 38
	fmv	f8, f0	! line 38
	subi	sp, sp, 32	! line 38
	sw	ra, 0(sp)	! line 38
	jal	ra, sin_reduce_to_pi_quarter.2516	! line 38
	lw	ra, 0(sp)	! line 38
	addi	sp, sp, 32	! line 38
	fmv	f0, f8	! line 38
beq_cont.21875:
beq_cont.21871:
	flw	f1, -24(sp)	! line 484
	fmul	f0, f1, f0	! line 484
	lw	t0, -12(sp)	! line 484
	fsw	f0, 0(t0)	! line 484
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 28
	flw	f2, -20(sp)	! line 61
	fless	t1, f0, f2	! line 61
	bne	t1, zero, beq_else.21876	! line 61
	la	tmp, l.14332
	flw	f3, 0(tmp)	! line 28
	fadd	f2, f3, f2	! line 28
	fless	t1, f0, f2	! line 28
	bne	t1, zero, beq_else.21878	! line 28
	fadd	f0, f3, f2	! line 28
	mv	zero, f0	! line 28
	mv	tmp, ra	! line 28
	fmv	f8, f0	! line 28
	subi	sp, sp, 32	! line 28
	sw	ra, 0(sp)	! line 28
	jal	ra, normalize.2514	! line 28
	lw	ra, 0(sp)	! line 28
	addi	sp, sp, 32	! line 28
	fmv	f0, f8	! line 28
	jal	%zero, beq_cont.21879	! line 28
beq_else.21878:
	fless	t1, f3, f2	! line 29-30
	bne	t1, zero, beq_else.21880	! line 29-30
	fmv	f0, f2	! line 30
	jal	%zero, beq_cont.21881	! line 29-30
beq_else.21880:
	fsub	f0, f2, f3	! line 29
	mv	zero, f0	! line 29
	mv	tmp, ra	! line 29
	fmv	f8, f0	! line 29
	subi	sp, sp, 32	! line 29
	sw	ra, 0(sp)	! line 29
	jal	ra, normalize.2514	! line 29
	lw	ra, 0(sp)	! line 29
	addi	sp, sp, 32	! line 29
	fmv	f0, f8	! line 29
beq_cont.21881:
beq_cont.21879:
	jal	%zero, beq_cont.21877	! line 61
beq_else.21876:
	la	tmp, l.14332
	flw	f3, 0(tmp)	! line 29
	fless	t1, f3, f2	! line 29-30
	bne	t1, zero, beq_else.21882	! line 29-30
	fmv	f0, f2	! line 30
	jal	%zero, beq_cont.21883	! line 29-30
beq_else.21882:
	fsub	f2, f2, f3	! line 29
	fless	t1, f0, f2	! line 29
	bne	t1, zero, beq_else.21884	! line 29
	fadd	f0, f3, f2	! line 28
	mv	zero, f0	! line 28
	mv	tmp, ra	! line 28
	fmv	f8, f0	! line 28
	subi	sp, sp, 32	! line 28
	sw	ra, 0(sp)	! line 28
	jal	ra, normalize.2514	! line 28
	lw	ra, 0(sp)	! line 28
	addi	sp, sp, 32	! line 28
	fmv	f0, f8	! line 28
	jal	%zero, beq_cont.21885	! line 29
beq_else.21884:
	fless	t1, f3, f2	! line 29-30
	bne	t1, zero, beq_else.21886	! line 29-30
	fmv	f0, f2	! line 30
	jal	%zero, beq_cont.21887	! line 29-30
beq_else.21886:
	fsub	f0, f2, f3	! line 29
	mv	zero, f0	! line 29
	mv	tmp, ra	! line 29
	fmv	f8, f0	! line 29
	subi	sp, sp, 32	! line 29
	sw	ra, 0(sp)	! line 29
	jal	ra, normalize.2514	! line 29
	lw	ra, 0(sp)	! line 29
	addi	sp, sp, 32	! line 29
	fmv	f0, f8	! line 29
beq_cont.21887:
beq_cont.21885:
beq_cont.21883:
beq_cont.21877:
	flw	f1, -16(sp)	! line 485
	fless	t0, f0, f1	! line 485
	bne	t0, zero, beq_else.21888	! line 485
	fsub	f0, f0, f1	! line 57
	la	tmp, l.14388
	flw	f2, 0(tmp)	! line 53
	fless	t0, f0, f2	! line 57
	bne	t0, zero, beq_else.21890	! line 57
	fsub	f0, f1, f0	! line 53
	mv	zero, f0	! line 53
	mv	tmp, ra	! line 53
	fmv	f8, f0	! line 53
	subi	sp, sp, 32	! line 53
	sw	ra, 0(sp)	! line 53
	jal	ra, cos_reduce_to_pi_quarter.2524	! line 53
	lw	ra, 0(sp)	! line 53
	addi	sp, sp, 32	! line 53
	fmv	f0, f8	! line 53
	fneg	f0, f0	! line 53
	jal	%zero, beq_cont.21891	! line 57
beq_else.21890:
	mv	zero, f0	! line 54
	mv	tmp, ra	! line 54
	fmv	f8, f0	! line 54
	subi	sp, sp, 32	! line 54
	sw	ra, 0(sp)	! line 54
	jal	ra, cos_reduce_to_pi_quarter.2524	! line 54
	lw	ra, 0(sp)	! line 54
	addi	sp, sp, 32	! line 54
	fmv	f0, f8	! line 54
beq_cont.21891:
	fneg	f0, f0	! line 57
	jal	%zero, beq_cont.21889	! line 485
beq_else.21888:
	la	tmp, l.14388
	flw	f2, 0(tmp)	! line 53
	fless	t0, f0, f2	! line 53-54
	bne	t0, zero, beq_else.21892	! line 53-54
	fsub	f0, f1, f0	! line 53
	mv	zero, f0	! line 53
	mv	tmp, ra	! line 53
	fmv	f8, f0	! line 53
	subi	sp, sp, 32	! line 53
	sw	ra, 0(sp)	! line 53
	jal	ra, cos_reduce_to_pi_quarter.2524	! line 53
	lw	ra, 0(sp)	! line 53
	addi	sp, sp, 32	! line 53
	fmv	f0, f8	! line 53
	fneg	f0, f0	! line 53
	jal	%zero, beq_cont.21893	! line 53-54
beq_else.21892:
	mv	zero, f0	! line 54
	mv	tmp, ra	! line 54
	fmv	f8, f0	! line 54
	subi	sp, sp, 32	! line 54
	sw	ra, 0(sp)	! line 54
	jal	ra, cos_reduce_to_pi_quarter.2524	! line 54
	lw	ra, 0(sp)	! line 54
	addi	sp, sp, 32	! line 54
	fmv	f0, f8	! line 54
beq_cont.21893:
beq_cont.21889:
	flw	f1, -24(sp)	! line 486
	fmul	f0, f1, f0	! line 486
	lw	t0, -12(sp)	! line 486
	fsw	f0, 8(t0)	! line 486
	read_float f0	! line 487
	lw	t0, -4(sp)	! line 487
	fsw	f0, 0(t0)	! line 487
	ret
rotate_quadratic_matrix.2661:
	flw	f0, 8(a6)	! line 0
	flw	f1, 0(t1)	! line 497
	la	tmp, l.14330
	flw	f2, 0(tmp)	! line 28
	fless	t2, f2, f1	! line 61
	sw	t0, -4(sp)	! line 61
	sw	t1, -8(sp)	! line 61
	fsw	f0, -12(sp)	! line 61
	bne	t2, zero, beq_else.21895	! line 61
	la	tmp, l.14332
	flw	f3, 0(tmp)	! line 28
	fadd	f1, f1, f3	! line 28
	fless	t2, f2, f1	! line 28
	bne	t2, zero, beq_else.21897	! line 28
	fadd	f1, f3, f1	! line 28
	mv	zero, f1	! line 28
	mv	tmp, ra	! line 28
	fmv	f8, f1	! line 28
	subi	sp, sp, 16	! line 28
	sw	ra, 0(sp)	! line 28
	jal	ra, normalize.2514	! line 28
	lw	ra, 0(sp)	! line 28
	addi	sp, sp, 16	! line 28
	fmv	f0, f8	! line 28
	jal	%zero, beq_cont.21898	! line 28
beq_else.21897:
	fless	t2, f3, f1	! line 29-30
	bne	t2, zero, beq_else.21899	! line 29-30
	fmv	f0, f1	! line 30
	jal	%zero, beq_cont.21900	! line 29-30
beq_else.21899:
	fsub	f1, f1, f3	! line 29
	mv	zero, f1	! line 29
	mv	tmp, ra	! line 29
	fmv	f8, f1	! line 29
	subi	sp, sp, 16	! line 29
	sw	ra, 0(sp)	! line 29
	jal	ra, normalize.2514	! line 29
	lw	ra, 0(sp)	! line 29
	addi	sp, sp, 16	! line 29
	fmv	f0, f8	! line 29
beq_cont.21900:
beq_cont.21898:
	jal	%zero, beq_cont.21896	! line 61
beq_else.21895:
	la	tmp, l.14332
	flw	f3, 0(tmp)	! line 29
	fless	t2, f3, f1	! line 29-30
	bne	t2, zero, beq_else.21901	! line 29-30
	fmv	f0, f1	! line 30
	jal	%zero, beq_cont.21902	! line 29-30
beq_else.21901:
	fsub	f1, f1, f3	! line 29
	fless	t2, f2, f1	! line 29
	bne	t2, zero, beq_else.21903	! line 29
	fadd	f1, f3, f1	! line 28
	mv	zero, f1	! line 28
	mv	tmp, ra	! line 28
	fmv	f8, f1	! line 28
	subi	sp, sp, 16	! line 28
	sw	ra, 0(sp)	! line 28
	jal	ra, normalize.2514	! line 28
	lw	ra, 0(sp)	! line 28
	addi	sp, sp, 16	! line 28
	fmv	f0, f8	! line 28
	jal	%zero, beq_cont.21904	! line 29
beq_else.21903:
	fless	t2, f3, f1	! line 29-30
	bne	t2, zero, beq_else.21905	! line 29-30
	fmv	f0, f1	! line 30
	jal	%zero, beq_cont.21906	! line 29-30
beq_else.21905:
	fsub	f1, f1, f3	! line 29
	mv	zero, f1	! line 29
	mv	tmp, ra	! line 29
	fmv	f8, f1	! line 29
	subi	sp, sp, 16	! line 29
	sw	ra, 0(sp)	! line 29
	jal	ra, normalize.2514	! line 29
	lw	ra, 0(sp)	! line 29
	addi	sp, sp, 16	! line 29
	fmv	f0, f8	! line 29
beq_cont.21906:
beq_cont.21904:
beq_cont.21902:
beq_cont.21896:
	flw	f1, -12(sp)	! line 497
	fless	t0, f0, f1	! line 497
	bne	t0, zero, beq_else.21907	! line 497
	fsub	f0, f0, f1	! line 57
	la	tmp, l.14388
	flw	f2, 0(tmp)	! line 53
	fless	t0, f0, f2	! line 57
	bne	t0, zero, beq_else.21909	! line 57
	fsub	f0, f1, f0	! line 53
	mv	zero, f0	! line 53
	mv	tmp, ra	! line 53
	fmv	f8, f0	! line 53
	subi	sp, sp, 16	! line 53
	sw	ra, 0(sp)	! line 53
	jal	ra, cos_reduce_to_pi_quarter.2524	! line 53
	lw	ra, 0(sp)	! line 53
	addi	sp, sp, 16	! line 53
	fmv	f0, f8	! line 53
	fneg	f0, f0	! line 53
	jal	%zero, beq_cont.21910	! line 57
beq_else.21909:
	mv	zero, f0	! line 54
	mv	tmp, ra	! line 54
	fmv	f8, f0	! line 54
	subi	sp, sp, 16	! line 54
	sw	ra, 0(sp)	! line 54
	jal	ra, cos_reduce_to_pi_quarter.2524	! line 54
	lw	ra, 0(sp)	! line 54
	addi	sp, sp, 16	! line 54
	fmv	f0, f8	! line 54
beq_cont.21910:
	fneg	f0, f0	! line 57
	jal	%zero, beq_cont.21908	! line 497
beq_else.21907:
	la	tmp, l.14388
	flw	f2, 0(tmp)	! line 53
	fless	t0, f0, f2	! line 53-54
	bne	t0, zero, beq_else.21911	! line 53-54
	fsub	f0, f1, f0	! line 53
	mv	zero, f0	! line 53
	mv	tmp, ra	! line 53
	fmv	f8, f0	! line 53
	subi	sp, sp, 16	! line 53
	sw	ra, 0(sp)	! line 53
	jal	ra, cos_reduce_to_pi_quarter.2524	! line 53
	lw	ra, 0(sp)	! line 53
	addi	sp, sp, 16	! line 53
	fmv	f0, f8	! line 53
	fneg	f0, f0	! line 53
	jal	%zero, beq_cont.21912	! line 53-54
beq_else.21911:
	mv	zero, f0	! line 54
	mv	tmp, ra	! line 54
	fmv	f8, f0	! line 54
	subi	sp, sp, 16	! line 54
	sw	ra, 0(sp)	! line 54
	jal	ra, cos_reduce_to_pi_quarter.2524	! line 54
	lw	ra, 0(sp)	! line 54
	addi	sp, sp, 16	! line 54
	fmv	f0, f8	! line 54
beq_cont.21912:
beq_cont.21908:
	lw	t0, -8(sp)	! line 498
	flw	f1, 0(t0)	! line 498
	la	tmp, l.14330
	flw	f2, 0(tmp)	! line 28
	fless	t1, f2, f1	! line 45
	fsw	f0, -16(sp)	! line 45
	bne	t1, zero, beq_else.21913	! line 45
	la	tmp, l.14332
	flw	f3, 0(tmp)	! line 28
	fadd	f1, f1, f3	! line 28
	fless	t1, f2, f1	! line 28
	bne	t1, zero, beq_else.21915	! line 28
	fadd	f1, f3, f1	! line 28
	mv	zero, f1	! line 28
	mv	tmp, ra	! line 28
	fmv	f8, f1	! line 28
	subi	sp, sp, 24	! line 28
	sw	ra, 0(sp)	! line 28
	jal	ra, normalize.2514	! line 28
	lw	ra, 0(sp)	! line 28
	addi	sp, sp, 24	! line 28
	fmv	f0, f8	! line 28
	jal	%zero, beq_cont.21916	! line 28
beq_else.21915:
	fless	t1, f3, f1	! line 29-30
	bne	t1, zero, beq_else.21917	! line 29-30
	fmv	f0, f1	! line 30
	jal	%zero, beq_cont.21918	! line 29-30
beq_else.21917:
	fsub	f1, f1, f3	! line 29
	mv	zero, f1	! line 29
	mv	tmp, ra	! line 29
	fmv	f8, f1	! line 29
	subi	sp, sp, 24	! line 29
	sw	ra, 0(sp)	! line 29
	jal	ra, normalize.2514	! line 29
	lw	ra, 0(sp)	! line 29
	addi	sp, sp, 24	! line 29
	fmv	f0, f8	! line 29
beq_cont.21918:
beq_cont.21916:
	jal	%zero, beq_cont.21914	! line 45
beq_else.21913:
	la	tmp, l.14332
	flw	f3, 0(tmp)	! line 29
	fless	t1, f3, f1	! line 29-30
	bne	t1, zero, beq_else.21919	! line 29-30
	fmv	f0, f1	! line 30
	jal	%zero, beq_cont.21920	! line 29-30
beq_else.21919:
	fsub	f1, f1, f3	! line 29
	fless	t1, f2, f1	! line 29
	bne	t1, zero, beq_else.21921	! line 29
	fadd	f1, f3, f1	! line 28
	mv	zero, f1	! line 28
	mv	tmp, ra	! line 28
	fmv	f8, f1	! line 28
	subi	sp, sp, 24	! line 28
	sw	ra, 0(sp)	! line 28
	jal	ra, normalize.2514	! line 28
	lw	ra, 0(sp)	! line 28
	addi	sp, sp, 24	! line 28
	fmv	f0, f8	! line 28
	jal	%zero, beq_cont.21922	! line 29
beq_else.21921:
	fless	t1, f3, f1	! line 29-30
	bne	t1, zero, beq_else.21923	! line 29-30
	fmv	f0, f1	! line 30
	jal	%zero, beq_cont.21924	! line 29-30
beq_else.21923:
	fsub	f1, f1, f3	! line 29
	mv	zero, f1	! line 29
	mv	tmp, ra	! line 29
	fmv	f8, f1	! line 29
	subi	sp, sp, 24	! line 29
	sw	ra, 0(sp)	! line 29
	jal	ra, normalize.2514	! line 29
	lw	ra, 0(sp)	! line 29
	addi	sp, sp, 24	! line 29
	fmv	f0, f8	! line 29
beq_cont.21924:
beq_cont.21922:
beq_cont.21920:
beq_cont.21914:
	flw	f1, -12(sp)	! line 498
	fless	t0, f0, f1	! line 498
	bne	t0, zero, beq_else.21925	! line 498
	fsub	f0, f0, f1	! line 41
	la	tmp, l.14388
	flw	f2, 0(tmp)	! line 37
	fless	t0, f0, f2	! line 41
	bne	t0, zero, beq_else.21927	! line 41
	fsub	f0, f1, f0	! line 37
	mv	zero, f0	! line 37
	mv	tmp, ra	! line 37
	fmv	f8, f0	! line 37
	subi	sp, sp, 24	! line 37
	sw	ra, 0(sp)	! line 37
	jal	ra, sin_reduce_to_pi_quarter.2516	! line 37
	lw	ra, 0(sp)	! line 37
	addi	sp, sp, 24	! line 37
	fmv	f0, f8	! line 37
	jal	%zero, beq_cont.21928	! line 41
beq_else.21927:
	mv	zero, f0	! line 38
	mv	tmp, ra	! line 38
	fmv	f8, f0	! line 38
	subi	sp, sp, 24	! line 38
	sw	ra, 0(sp)	! line 38
	jal	ra, sin_reduce_to_pi_quarter.2516	! line 38
	lw	ra, 0(sp)	! line 38
	addi	sp, sp, 24	! line 38
	fmv	f0, f8	! line 38
beq_cont.21928:
	fneg	f0, f0	! line 41
	jal	%zero, beq_cont.21926	! line 498
beq_else.21925:
	la	tmp, l.14388
	flw	f2, 0(tmp)	! line 37
	fless	t0, f0, f2	! line 37-38
	bne	t0, zero, beq_else.21929	! line 37-38
	fsub	f0, f1, f0	! line 37
	mv	zero, f0	! line 37
	mv	tmp, ra	! line 37
	fmv	f8, f0	! line 37
	subi	sp, sp, 24	! line 37
	sw	ra, 0(sp)	! line 37
	jal	ra, sin_reduce_to_pi_quarter.2516	! line 37
	lw	ra, 0(sp)	! line 37
	addi	sp, sp, 24	! line 37
	fmv	f0, f8	! line 37
	jal	%zero, beq_cont.21930	! line 37-38
beq_else.21929:
	mv	zero, f0	! line 38
	mv	tmp, ra	! line 38
	fmv	f8, f0	! line 38
	subi	sp, sp, 24	! line 38
	sw	ra, 0(sp)	! line 38
	jal	ra, sin_reduce_to_pi_quarter.2516	! line 38
	lw	ra, 0(sp)	! line 38
	addi	sp, sp, 24	! line 38
	fmv	f0, f8	! line 38
beq_cont.21930:
beq_cont.21926:
	lw	t0, -8(sp)	! line 499
	flw	f1, 4(t0)	! line 499
	la	tmp, l.14330
	flw	f2, 0(tmp)	! line 28
	fless	t1, f2, f1	! line 61
	fsw	f0, -20(sp)	! line 61
	bne	t1, zero, beq_else.21931	! line 61
	la	tmp, l.14332
	flw	f3, 0(tmp)	! line 28
	fadd	f1, f1, f3	! line 28
	fless	t1, f2, f1	! line 28
	bne	t1, zero, beq_else.21933	! line 28
	fadd	f1, f3, f1	! line 28
	mv	zero, f1	! line 28
	mv	tmp, ra	! line 28
	fmv	f8, f1	! line 28
	subi	sp, sp, 24	! line 28
	sw	ra, 0(sp)	! line 28
	jal	ra, normalize.2514	! line 28
	lw	ra, 0(sp)	! line 28
	addi	sp, sp, 24	! line 28
	fmv	f0, f8	! line 28
	jal	%zero, beq_cont.21934	! line 28
beq_else.21933:
	fless	t1, f3, f1	! line 29-30
	bne	t1, zero, beq_else.21935	! line 29-30
	fmv	f0, f1	! line 30
	jal	%zero, beq_cont.21936	! line 29-30
beq_else.21935:
	fsub	f1, f1, f3	! line 29
	mv	zero, f1	! line 29
	mv	tmp, ra	! line 29
	fmv	f8, f1	! line 29
	subi	sp, sp, 24	! line 29
	sw	ra, 0(sp)	! line 29
	jal	ra, normalize.2514	! line 29
	lw	ra, 0(sp)	! line 29
	addi	sp, sp, 24	! line 29
	fmv	f0, f8	! line 29
beq_cont.21936:
beq_cont.21934:
	jal	%zero, beq_cont.21932	! line 61
beq_else.21931:
	la	tmp, l.14332
	flw	f3, 0(tmp)	! line 29
	fless	t1, f3, f1	! line 29-30
	bne	t1, zero, beq_else.21937	! line 29-30
	fmv	f0, f1	! line 30
	jal	%zero, beq_cont.21938	! line 29-30
beq_else.21937:
	fsub	f1, f1, f3	! line 29
	fless	t1, f2, f1	! line 29
	bne	t1, zero, beq_else.21939	! line 29
	fadd	f1, f3, f1	! line 28
	mv	zero, f1	! line 28
	mv	tmp, ra	! line 28
	fmv	f8, f1	! line 28
	subi	sp, sp, 24	! line 28
	sw	ra, 0(sp)	! line 28
	jal	ra, normalize.2514	! line 28
	lw	ra, 0(sp)	! line 28
	addi	sp, sp, 24	! line 28
	fmv	f0, f8	! line 28
	jal	%zero, beq_cont.21940	! line 29
beq_else.21939:
	fless	t1, f3, f1	! line 29-30
	bne	t1, zero, beq_else.21941	! line 29-30
	fmv	f0, f1	! line 30
	jal	%zero, beq_cont.21942	! line 29-30
beq_else.21941:
	fsub	f1, f1, f3	! line 29
	mv	zero, f1	! line 29
	mv	tmp, ra	! line 29
	fmv	f8, f1	! line 29
	subi	sp, sp, 24	! line 29
	sw	ra, 0(sp)	! line 29
	jal	ra, normalize.2514	! line 29
	lw	ra, 0(sp)	! line 29
	addi	sp, sp, 24	! line 29
	fmv	f0, f8	! line 29
beq_cont.21942:
beq_cont.21940:
beq_cont.21938:
beq_cont.21932:
	flw	f1, -12(sp)	! line 499
	fless	t0, f0, f1	! line 499
	bne	t0, zero, beq_else.21943	! line 499
	fsub	f0, f0, f1	! line 57
	la	tmp, l.14388
	flw	f2, 0(tmp)	! line 53
	fless	t0, f0, f2	! line 57
	bne	t0, zero, beq_else.21945	! line 57
	fsub	f0, f1, f0	! line 53
	mv	zero, f0	! line 53
	mv	tmp, ra	! line 53
	fmv	f8, f0	! line 53
	subi	sp, sp, 24	! line 53
	sw	ra, 0(sp)	! line 53
	jal	ra, cos_reduce_to_pi_quarter.2524	! line 53
	lw	ra, 0(sp)	! line 53
	addi	sp, sp, 24	! line 53
	fmv	f0, f8	! line 53
	fneg	f0, f0	! line 53
	jal	%zero, beq_cont.21946	! line 57
beq_else.21945:
	mv	zero, f0	! line 54
	mv	tmp, ra	! line 54
	fmv	f8, f0	! line 54
	subi	sp, sp, 24	! line 54
	sw	ra, 0(sp)	! line 54
	jal	ra, cos_reduce_to_pi_quarter.2524	! line 54
	lw	ra, 0(sp)	! line 54
	addi	sp, sp, 24	! line 54
	fmv	f0, f8	! line 54
beq_cont.21946:
	fneg	f0, f0	! line 57
	jal	%zero, beq_cont.21944	! line 499
beq_else.21943:
	la	tmp, l.14388
	flw	f2, 0(tmp)	! line 53
	fless	t0, f0, f2	! line 53-54
	bne	t0, zero, beq_else.21947	! line 53-54
	fsub	f0, f1, f0	! line 53
	mv	zero, f0	! line 53
	mv	tmp, ra	! line 53
	fmv	f8, f0	! line 53
	subi	sp, sp, 24	! line 53
	sw	ra, 0(sp)	! line 53
	jal	ra, cos_reduce_to_pi_quarter.2524	! line 53
	lw	ra, 0(sp)	! line 53
	addi	sp, sp, 24	! line 53
	fmv	f0, f8	! line 53
	fneg	f0, f0	! line 53
	jal	%zero, beq_cont.21948	! line 53-54
beq_else.21947:
	mv	zero, f0	! line 54
	mv	tmp, ra	! line 54
	fmv	f8, f0	! line 54
	subi	sp, sp, 24	! line 54
	sw	ra, 0(sp)	! line 54
	jal	ra, cos_reduce_to_pi_quarter.2524	! line 54
	lw	ra, 0(sp)	! line 54
	addi	sp, sp, 24	! line 54
	fmv	f0, f8	! line 54
beq_cont.21948:
beq_cont.21944:
	lw	t0, -8(sp)	! line 500
	flw	f1, 4(t0)	! line 500
	la	tmp, l.14330
	flw	f2, 0(tmp)	! line 28
	fless	t1, f2, f1	! line 45
	fsw	f0, -24(sp)	! line 45
	bne	t1, zero, beq_else.21949	! line 45
	la	tmp, l.14332
	flw	f3, 0(tmp)	! line 28
	fadd	f1, f1, f3	! line 28
	fless	t1, f2, f1	! line 28
	bne	t1, zero, beq_else.21951	! line 28
	fadd	f1, f3, f1	! line 28
	mv	zero, f1	! line 28
	mv	tmp, ra	! line 28
	fmv	f8, f1	! line 28
	subi	sp, sp, 32	! line 28
	sw	ra, 0(sp)	! line 28
	jal	ra, normalize.2514	! line 28
	lw	ra, 0(sp)	! line 28
	addi	sp, sp, 32	! line 28
	fmv	f0, f8	! line 28
	jal	%zero, beq_cont.21952	! line 28
beq_else.21951:
	fless	t1, f3, f1	! line 29-30
	bne	t1, zero, beq_else.21953	! line 29-30
	fmv	f0, f1	! line 30
	jal	%zero, beq_cont.21954	! line 29-30
beq_else.21953:
	fsub	f1, f1, f3	! line 29
	mv	zero, f1	! line 29
	mv	tmp, ra	! line 29
	fmv	f8, f1	! line 29
	subi	sp, sp, 32	! line 29
	sw	ra, 0(sp)	! line 29
	jal	ra, normalize.2514	! line 29
	lw	ra, 0(sp)	! line 29
	addi	sp, sp, 32	! line 29
	fmv	f0, f8	! line 29
beq_cont.21954:
beq_cont.21952:
	jal	%zero, beq_cont.21950	! line 45
beq_else.21949:
	la	tmp, l.14332
	flw	f3, 0(tmp)	! line 29
	fless	t1, f3, f1	! line 29-30
	bne	t1, zero, beq_else.21955	! line 29-30
	fmv	f0, f1	! line 30
	jal	%zero, beq_cont.21956	! line 29-30
beq_else.21955:
	fsub	f1, f1, f3	! line 29
	fless	t1, f2, f1	! line 29
	bne	t1, zero, beq_else.21957	! line 29
	fadd	f1, f3, f1	! line 28
	mv	zero, f1	! line 28
	mv	tmp, ra	! line 28
	fmv	f8, f1	! line 28
	subi	sp, sp, 32	! line 28
	sw	ra, 0(sp)	! line 28
	jal	ra, normalize.2514	! line 28
	lw	ra, 0(sp)	! line 28
	addi	sp, sp, 32	! line 28
	fmv	f0, f8	! line 28
	jal	%zero, beq_cont.21958	! line 29
beq_else.21957:
	fless	t1, f3, f1	! line 29-30
	bne	t1, zero, beq_else.21959	! line 29-30
	fmv	f0, f1	! line 30
	jal	%zero, beq_cont.21960	! line 29-30
beq_else.21959:
	fsub	f1, f1, f3	! line 29
	mv	zero, f1	! line 29
	mv	tmp, ra	! line 29
	fmv	f8, f1	! line 29
	subi	sp, sp, 32	! line 29
	sw	ra, 0(sp)	! line 29
	jal	ra, normalize.2514	! line 29
	lw	ra, 0(sp)	! line 29
	addi	sp, sp, 32	! line 29
	fmv	f0, f8	! line 29
beq_cont.21960:
beq_cont.21958:
beq_cont.21956:
beq_cont.21950:
	flw	f1, -12(sp)	! line 500
	fless	t0, f0, f1	! line 500
	bne	t0, zero, beq_else.21961	! line 500
	fsub	f0, f0, f1	! line 41
	la	tmp, l.14388
	flw	f2, 0(tmp)	! line 37
	fless	t0, f0, f2	! line 41
	bne	t0, zero, beq_else.21963	! line 41
	fsub	f0, f1, f0	! line 37
	mv	zero, f0	! line 37
	mv	tmp, ra	! line 37
	fmv	f8, f0	! line 37
	subi	sp, sp, 32	! line 37
	sw	ra, 0(sp)	! line 37
	jal	ra, sin_reduce_to_pi_quarter.2516	! line 37
	lw	ra, 0(sp)	! line 37
	addi	sp, sp, 32	! line 37
	fmv	f0, f8	! line 37
	jal	%zero, beq_cont.21964	! line 41
beq_else.21963:
	mv	zero, f0	! line 38
	mv	tmp, ra	! line 38
	fmv	f8, f0	! line 38
	subi	sp, sp, 32	! line 38
	sw	ra, 0(sp)	! line 38
	jal	ra, sin_reduce_to_pi_quarter.2516	! line 38
	lw	ra, 0(sp)	! line 38
	addi	sp, sp, 32	! line 38
	fmv	f0, f8	! line 38
beq_cont.21964:
	fneg	f0, f0	! line 41
	jal	%zero, beq_cont.21962	! line 500
beq_else.21961:
	la	tmp, l.14388
	flw	f2, 0(tmp)	! line 37
	fless	t0, f0, f2	! line 37-38
	bne	t0, zero, beq_else.21965	! line 37-38
	fsub	f0, f1, f0	! line 37
	mv	zero, f0	! line 37
	mv	tmp, ra	! line 37
	fmv	f8, f0	! line 37
	subi	sp, sp, 32	! line 37
	sw	ra, 0(sp)	! line 37
	jal	ra, sin_reduce_to_pi_quarter.2516	! line 37
	lw	ra, 0(sp)	! line 37
	addi	sp, sp, 32	! line 37
	fmv	f0, f8	! line 37
	jal	%zero, beq_cont.21966	! line 37-38
beq_else.21965:
	mv	zero, f0	! line 38
	mv	tmp, ra	! line 38
	fmv	f8, f0	! line 38
	subi	sp, sp, 32	! line 38
	sw	ra, 0(sp)	! line 38
	jal	ra, sin_reduce_to_pi_quarter.2516	! line 38
	lw	ra, 0(sp)	! line 38
	addi	sp, sp, 32	! line 38
	fmv	f0, f8	! line 38
beq_cont.21966:
beq_cont.21962:
	lw	t0, -8(sp)	! line 501
	flw	f1, 8(t0)	! line 501
	la	tmp, l.14330
	flw	f2, 0(tmp)	! line 28
	fless	t1, f2, f1	! line 61
	fsw	f0, -28(sp)	! line 61
	bne	t1, zero, beq_else.21967	! line 61
	la	tmp, l.14332
	flw	f3, 0(tmp)	! line 28
	fadd	f1, f1, f3	! line 28
	fless	t1, f2, f1	! line 28
	bne	t1, zero, beq_else.21969	! line 28
	fadd	f1, f3, f1	! line 28
	mv	zero, f1	! line 28
	mv	tmp, ra	! line 28
	fmv	f8, f1	! line 28
	subi	sp, sp, 32	! line 28
	sw	ra, 0(sp)	! line 28
	jal	ra, normalize.2514	! line 28
	lw	ra, 0(sp)	! line 28
	addi	sp, sp, 32	! line 28
	fmv	f0, f8	! line 28
	jal	%zero, beq_cont.21970	! line 28
beq_else.21969:
	fless	t1, f3, f1	! line 29-30
	bne	t1, zero, beq_else.21971	! line 29-30
	fmv	f0, f1	! line 30
	jal	%zero, beq_cont.21972	! line 29-30
beq_else.21971:
	fsub	f1, f1, f3	! line 29
	mv	zero, f1	! line 29
	mv	tmp, ra	! line 29
	fmv	f8, f1	! line 29
	subi	sp, sp, 32	! line 29
	sw	ra, 0(sp)	! line 29
	jal	ra, normalize.2514	! line 29
	lw	ra, 0(sp)	! line 29
	addi	sp, sp, 32	! line 29
	fmv	f0, f8	! line 29
beq_cont.21972:
beq_cont.21970:
	jal	%zero, beq_cont.21968	! line 61
beq_else.21967:
	la	tmp, l.14332
	flw	f3, 0(tmp)	! line 29
	fless	t1, f3, f1	! line 29-30
	bne	t1, zero, beq_else.21973	! line 29-30
	fmv	f0, f1	! line 30
	jal	%zero, beq_cont.21974	! line 29-30
beq_else.21973:
	fsub	f1, f1, f3	! line 29
	fless	t1, f2, f1	! line 29
	bne	t1, zero, beq_else.21975	! line 29
	fadd	f1, f3, f1	! line 28
	mv	zero, f1	! line 28
	mv	tmp, ra	! line 28
	fmv	f8, f1	! line 28
	subi	sp, sp, 32	! line 28
	sw	ra, 0(sp)	! line 28
	jal	ra, normalize.2514	! line 28
	lw	ra, 0(sp)	! line 28
	addi	sp, sp, 32	! line 28
	fmv	f0, f8	! line 28
	jal	%zero, beq_cont.21976	! line 29
beq_else.21975:
	fless	t1, f3, f1	! line 29-30
	bne	t1, zero, beq_else.21977	! line 29-30
	fmv	f0, f1	! line 30
	jal	%zero, beq_cont.21978	! line 29-30
beq_else.21977:
	fsub	f1, f1, f3	! line 29
	mv	zero, f1	! line 29
	mv	tmp, ra	! line 29
	fmv	f8, f1	! line 29
	subi	sp, sp, 32	! line 29
	sw	ra, 0(sp)	! line 29
	jal	ra, normalize.2514	! line 29
	lw	ra, 0(sp)	! line 29
	addi	sp, sp, 32	! line 29
	fmv	f0, f8	! line 29
beq_cont.21978:
beq_cont.21976:
beq_cont.21974:
beq_cont.21968:
	flw	f1, -12(sp)	! line 501
	fless	t0, f0, f1	! line 501
	bne	t0, zero, beq_else.21979	! line 501
	fsub	f0, f0, f1	! line 57
	la	tmp, l.14388
	flw	f2, 0(tmp)	! line 53
	fless	t0, f0, f2	! line 57
	bne	t0, zero, beq_else.21981	! line 57
	fsub	f0, f1, f0	! line 53
	mv	zero, f0	! line 53
	mv	tmp, ra	! line 53
	fmv	f8, f0	! line 53
	subi	sp, sp, 32	! line 53
	sw	ra, 0(sp)	! line 53
	jal	ra, cos_reduce_to_pi_quarter.2524	! line 53
	lw	ra, 0(sp)	! line 53
	addi	sp, sp, 32	! line 53
	fmv	f0, f8	! line 53
	fneg	f0, f0	! line 53
	jal	%zero, beq_cont.21982	! line 57
beq_else.21981:
	mv	zero, f0	! line 54
	mv	tmp, ra	! line 54
	fmv	f8, f0	! line 54
	subi	sp, sp, 32	! line 54
	sw	ra, 0(sp)	! line 54
	jal	ra, cos_reduce_to_pi_quarter.2524	! line 54
	lw	ra, 0(sp)	! line 54
	addi	sp, sp, 32	! line 54
	fmv	f0, f8	! line 54
beq_cont.21982:
	fneg	f0, f0	! line 57
	jal	%zero, beq_cont.21980	! line 501
beq_else.21979:
	la	tmp, l.14388
	flw	f2, 0(tmp)	! line 53
	fless	t0, f0, f2	! line 53-54
	bne	t0, zero, beq_else.21983	! line 53-54
	fsub	f0, f1, f0	! line 53
	mv	zero, f0	! line 53
	mv	tmp, ra	! line 53
	fmv	f8, f0	! line 53
	subi	sp, sp, 32	! line 53
	sw	ra, 0(sp)	! line 53
	jal	ra, cos_reduce_to_pi_quarter.2524	! line 53
	lw	ra, 0(sp)	! line 53
	addi	sp, sp, 32	! line 53
	fmv	f0, f8	! line 53
	fneg	f0, f0	! line 53
	jal	%zero, beq_cont.21984	! line 53-54
beq_else.21983:
	mv	zero, f0	! line 54
	mv	tmp, ra	! line 54
	fmv	f8, f0	! line 54
	subi	sp, sp, 32	! line 54
	sw	ra, 0(sp)	! line 54
	jal	ra, cos_reduce_to_pi_quarter.2524	! line 54
	lw	ra, 0(sp)	! line 54
	addi	sp, sp, 32	! line 54
	fmv	f0, f8	! line 54
beq_cont.21984:
beq_cont.21980:
	lw	t0, -8(sp)	! line 502
	flw	f1, 8(t0)	! line 502
	la	tmp, l.14330
	flw	f2, 0(tmp)	! line 28
	fless	t1, f2, f1	! line 45
	fsw	f0, -32(sp)	! line 45
	bne	t1, zero, beq_else.21985	! line 45
	la	tmp, l.14332
	flw	f3, 0(tmp)	! line 28
	fadd	f1, f1, f3	! line 28
	fless	t1, f2, f1	! line 28
	bne	t1, zero, beq_else.21987	! line 28
	fadd	f1, f3, f1	! line 28
	mv	zero, f1	! line 28
	mv	tmp, ra	! line 28
	fmv	f8, f1	! line 28
	subi	sp, sp, 40	! line 28
	sw	ra, 0(sp)	! line 28
	jal	ra, normalize.2514	! line 28
	lw	ra, 0(sp)	! line 28
	addi	sp, sp, 40	! line 28
	fmv	f0, f8	! line 28
	jal	%zero, beq_cont.21988	! line 28
beq_else.21987:
	fless	t1, f3, f1	! line 29-30
	bne	t1, zero, beq_else.21989	! line 29-30
	fmv	f0, f1	! line 30
	jal	%zero, beq_cont.21990	! line 29-30
beq_else.21989:
	fsub	f1, f1, f3	! line 29
	mv	zero, f1	! line 29
	mv	tmp, ra	! line 29
	fmv	f8, f1	! line 29
	subi	sp, sp, 40	! line 29
	sw	ra, 0(sp)	! line 29
	jal	ra, normalize.2514	! line 29
	lw	ra, 0(sp)	! line 29
	addi	sp, sp, 40	! line 29
	fmv	f0, f8	! line 29
beq_cont.21990:
beq_cont.21988:
	jal	%zero, beq_cont.21986	! line 45
beq_else.21985:
	la	tmp, l.14332
	flw	f3, 0(tmp)	! line 29
	fless	t1, f3, f1	! line 29-30
	bne	t1, zero, beq_else.21991	! line 29-30
	fmv	f0, f1	! line 30
	jal	%zero, beq_cont.21992	! line 29-30
beq_else.21991:
	fsub	f1, f1, f3	! line 29
	fless	t1, f2, f1	! line 29
	bne	t1, zero, beq_else.21993	! line 29
	fadd	f1, f3, f1	! line 28
	mv	zero, f1	! line 28
	mv	tmp, ra	! line 28
	fmv	f8, f1	! line 28
	subi	sp, sp, 40	! line 28
	sw	ra, 0(sp)	! line 28
	jal	ra, normalize.2514	! line 28
	lw	ra, 0(sp)	! line 28
	addi	sp, sp, 40	! line 28
	fmv	f0, f8	! line 28
	jal	%zero, beq_cont.21994	! line 29
beq_else.21993:
	fless	t1, f3, f1	! line 29-30
	bne	t1, zero, beq_else.21995	! line 29-30
	fmv	f0, f1	! line 30
	jal	%zero, beq_cont.21996	! line 29-30
beq_else.21995:
	fsub	f1, f1, f3	! line 29
	mv	zero, f1	! line 29
	mv	tmp, ra	! line 29
	fmv	f8, f1	! line 29
	subi	sp, sp, 40	! line 29
	sw	ra, 0(sp)	! line 29
	jal	ra, normalize.2514	! line 29
	lw	ra, 0(sp)	! line 29
	addi	sp, sp, 40	! line 29
	fmv	f0, f8	! line 29
beq_cont.21996:
beq_cont.21994:
beq_cont.21992:
beq_cont.21986:
	flw	f1, -12(sp)	! line 502
	fless	t0, f0, f1	! line 502
	bne	t0, zero, beq_else.21997	! line 502
	fsub	f0, f0, f1	! line 41
	la	tmp, l.14388
	flw	f2, 0(tmp)	! line 37
	fless	t0, f0, f2	! line 41
	bne	t0, zero, beq_else.21999	! line 41
	fsub	f0, f1, f0	! line 37
	mv	zero, f0	! line 37
	mv	tmp, ra	! line 37
	fmv	f8, f0	! line 37
	subi	sp, sp, 40	! line 37
	sw	ra, 0(sp)	! line 37
	jal	ra, sin_reduce_to_pi_quarter.2516	! line 37
	lw	ra, 0(sp)	! line 37
	addi	sp, sp, 40	! line 37
	fmv	f0, f8	! line 37
	jal	%zero, beq_cont.22000	! line 41
beq_else.21999:
	mv	zero, f0	! line 38
	mv	tmp, ra	! line 38
	fmv	f8, f0	! line 38
	subi	sp, sp, 40	! line 38
	sw	ra, 0(sp)	! line 38
	jal	ra, sin_reduce_to_pi_quarter.2516	! line 38
	lw	ra, 0(sp)	! line 38
	addi	sp, sp, 40	! line 38
	fmv	f0, f8	! line 38
beq_cont.22000:
	fneg	f0, f0	! line 41
	jal	%zero, beq_cont.21998	! line 502
beq_else.21997:
	la	tmp, l.14388
	flw	f2, 0(tmp)	! line 37
	fless	t0, f0, f2	! line 37-38
	bne	t0, zero, beq_else.22001	! line 37-38
	fsub	f0, f1, f0	! line 37
	mv	zero, f0	! line 37
	mv	tmp, ra	! line 37
	fmv	f8, f0	! line 37
	subi	sp, sp, 40	! line 37
	sw	ra, 0(sp)	! line 37
	jal	ra, sin_reduce_to_pi_quarter.2516	! line 37
	lw	ra, 0(sp)	! line 37
	addi	sp, sp, 40	! line 37
	fmv	f0, f8	! line 37
	jal	%zero, beq_cont.22002	! line 37-38
beq_else.22001:
	mv	zero, f0	! line 38
	mv	tmp, ra	! line 38
	fmv	f8, f0	! line 38
	subi	sp, sp, 40	! line 38
	sw	ra, 0(sp)	! line 38
	jal	ra, sin_reduce_to_pi_quarter.2516	! line 38
	lw	ra, 0(sp)	! line 38
	addi	sp, sp, 40	! line 38
	fmv	f0, f8	! line 38
beq_cont.22002:
beq_cont.21998:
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
	la	tmp, l.14390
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
	la	tmp, l.14390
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
	la	tmp, l.14390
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
	lw	t1, 8(a6)	! line 0
	lw	t2, 4(a6)	! line 0
	read_int t3	! line 538
	li	t4, -1	! line 539
	bne	t3, t4, beq_else.22004	! line 539-615
	li	a0, 0	! line 615
	ret
beq_else.22004:
	read_int t4	! line 541
	read_int t5	! line 542
	read_int t6	! line 543
	li	t7, 3	! line 545
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 545
	mv	zero, t7	! line 545
	mv	zero, f0	! line 545
	sw	t1, -4(sp)	! line 545
	sw	t2, -8(sp)	! line 545
	sw	t0, -12(sp)	! line 545
	sw	t3, -16(sp)	! line 545
	sw	t5, -20(sp)	! line 545
	sw	t4, -24(sp)	! line 545
	sw	t6, -28(sp)	! line 545
	mv	tmp, ra	! line 545
	mv	a0, t7	! line 545
	fmv	f8, f0	! line 545
	subi	sp, sp, 32	! line 545
	sw	ra, 0(sp)	! line 545
	jal	ra, min_caml_create_float_array	! line 545
	lw	ra, 0(sp)	! line 545
	addi	sp, sp, 32	! line 545
	mv	t0, a0	! line 545
	read_float f0	! line 546
	fsw	f0, 0(t0)	! line 546
	read_float f0	! line 547
	fsw	f0, 4(t0)	! line 547
	read_float f0	! line 548
	fsw	f0, 8(t0)	! line 548
	li	t1, 3	! line 550
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 550
	mv	zero, t1	! line 550
	mv	zero, f0	! line 550
	sw	t0, -32(sp)	! line 550
	mv	tmp, ra	! line 550
	mv	a0, t1	! line 550
	fmv	f8, f0	! line 550
	subi	sp, sp, 40	! line 550
	sw	ra, 0(sp)	! line 550
	jal	ra, min_caml_create_float_array	! line 550
	lw	ra, 0(sp)	! line 550
	addi	sp, sp, 40	! line 550
	mv	t0, a0	! line 550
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
	mv	zero, t2	! line 557
	mv	zero, f0	! line 557
	sw	t0, -36(sp)	! line 557
	sw	t1, -40(sp)	! line 557
	mv	tmp, ra	! line 557
	mv	a0, t2	! line 557
	fmv	f8, f0	! line 557
	subi	sp, sp, 48	! line 557
	sw	ra, 0(sp)	! line 557
	jal	ra, min_caml_create_float_array	! line 557
	lw	ra, 0(sp)	! line 557
	addi	sp, sp, 48	! line 557
	mv	t0, a0	! line 557
	read_float f0	! line 558
	fsw	f0, 0(t0)	! line 558
	read_float f0	! line 559
	fsw	f0, 4(t0)	! line 559
	li	t1, 3	! line 561
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 561
	mv	zero, t1	! line 561
	mv	zero, f0	! line 561
	sw	t0, -44(sp)	! line 561
	mv	tmp, ra	! line 561
	mv	a0, t1	! line 561
	fmv	f8, f0	! line 561
	subi	sp, sp, 48	! line 561
	sw	ra, 0(sp)	! line 561
	jal	ra, min_caml_create_float_array	! line 561
	lw	ra, 0(sp)	! line 561
	addi	sp, sp, 48	! line 561
	mv	t0, a0	! line 561
	read_float f0	! line 562
	fsw	f0, 0(t0)	! line 562
	read_float f0	! line 563
	fsw	f0, 4(t0)	! line 563
	read_float f0	! line 564
	fsw	f0, 8(t0)	! line 564
	li	t1, 3	! line 566
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 566
	mv	zero, t1	! line 566
	mv	zero, f0	! line 566
	sw	t0, -48(sp)	! line 566
	mv	tmp, ra	! line 566
	mv	a0, t1	! line 566
	fmv	f8, f0	! line 566
	subi	sp, sp, 56	! line 566
	sw	ra, 0(sp)	! line 566
	jal	ra, min_caml_create_float_array	! line 566
	lw	ra, 0(sp)	! line 566
	addi	sp, sp, 56	! line 566
	mv	t0, a0	! line 566
	lw	t1, -28(sp)	! line 567-573
	bne	t1, zero, beq_else.22005	! line 567-573
	jal	%zero, beq_cont.22006	! line 567-573
beq_else.22005:
	read_float f0	! line 569
	la	tmp, l.14495
	flw	f1, 0(tmp)	! line 436
	fmul	f0, f0, f1	! line 569
	fsw	f0, 0(t0)	! line 569
	read_float f0	! line 570
	la	tmp, l.14495
	flw	f1, 0(tmp)	! line 436
	fmul	f0, f0, f1	! line 570
	fsw	f0, 4(t0)	! line 570
	read_float f0	! line 571
	la	tmp, l.14495
	flw	f1, 0(tmp)	! line 436
	fmul	f0, f0, f1	! line 571
	fsw	f0, 8(t0)	! line 571
beq_cont.22006:
	li	t2, 2	! line 578
	lw	t3, -24(sp)	! line 578
	bne	t3, t2, beq_else.22007	! line 578
	li	t2, 1	! line 578
	jal	%zero, beq_cont.22008	! line 578
beq_else.22007:
	lw	t2, -40(sp)	! line 578
beq_cont.22008:
	li	t4, 4	! line 579
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 579
	mv	zero, t4	! line 579
	mv	zero, f0	! line 579
	sw	t2, -52(sp)	! line 579
	sw	t0, -56(sp)	! line 579
	mv	tmp, ra	! line 579
	mv	a0, t4	! line 579
	fmv	f8, f0	! line 579
	subi	sp, sp, 64	! line 579
	sw	ra, 0(sp)	! line 579
	jal	ra, min_caml_create_float_array	! line 579
	lw	ra, 0(sp)	! line 579
	addi	sp, sp, 64	! line 579
	mv	t0, a0	! line 579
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
	bne	t4, t1, beq_else.22009	! line 592-605
	flw	f0, 0(t2)	! line 595
	fiszero	t1, f0	! line 596
	bne	t1, zero, beq_else.22011	! line 596
	fiszero	t1, f0	! line 20
	bne	t1, zero, beq_else.22013	! line 596
	fispos	t1, f0	! line 21
	bne	t1, zero, beq_else.22015	! line 21-22
	la	tmp, l.14483
	flw	f1, 0(tmp)	! line 22
	jal	%zero, beq_cont.22016	! line 21-22
beq_else.22015:
	la	tmp, l.14389
	flw	f1, 0(tmp)	! line 21
beq_cont.22016:
	jal	%zero, beq_cont.22014	! line 596
beq_else.22013:
	la	tmp, l.14330
	flw	f1, 0(tmp)	! line 20
beq_cont.22014:
	fsqr	f0, f0	! line 596
	finv	f0, f0	! line 596
	fmul	f0, f1, f0	! line 596
	jal	%zero, beq_cont.22012	! line 596
beq_else.22011:
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 596
beq_cont.22012:
	fsw	f0, 0(t2)	! line 596
	flw	f0, 4(t2)	! line 597
	fiszero	t1, f0	! line 598
	bne	t1, zero, beq_else.22017	! line 598
	fiszero	t1, f0	! line 20
	bne	t1, zero, beq_else.22019	! line 598
	fispos	t1, f0	! line 21
	bne	t1, zero, beq_else.22021	! line 21-22
	la	tmp, l.14483
	flw	f1, 0(tmp)	! line 22
	jal	%zero, beq_cont.22022	! line 21-22
beq_else.22021:
	la	tmp, l.14389
	flw	f1, 0(tmp)	! line 21
beq_cont.22022:
	jal	%zero, beq_cont.22020	! line 598
beq_else.22019:
	la	tmp, l.14330
	flw	f1, 0(tmp)	! line 20
beq_cont.22020:
	fsqr	f0, f0	! line 598
	finv	f0, f0	! line 598
	fmul	f0, f1, f0	! line 598
	jal	%zero, beq_cont.22018	! line 598
beq_else.22017:
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 598
beq_cont.22018:
	fsw	f0, 4(t2)	! line 598
	flw	f0, 8(t2)	! line 599
	fiszero	t1, f0	! line 600
	bne	t1, zero, beq_else.22023	! line 600
	fiszero	t1, f0	! line 20
	bne	t1, zero, beq_else.22025	! line 600
	fispos	t1, f0	! line 21
	bne	t1, zero, beq_else.22027	! line 21-22
	la	tmp, l.14483
	flw	f1, 0(tmp)	! line 22
	jal	%zero, beq_cont.22028	! line 21-22
beq_else.22027:
	la	tmp, l.14389
	flw	f1, 0(tmp)	! line 21
beq_cont.22028:
	jal	%zero, beq_cont.22026	! line 600
beq_else.22025:
	la	tmp, l.14330
	flw	f1, 0(tmp)	! line 20
beq_cont.22026:
	fsqr	f0, f0	! line 600
	finv	f0, f0	! line 600
	fmul	f0, f1, f0	! line 600
	jal	%zero, beq_cont.22024	! line 600
beq_else.22023:
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 600
beq_cont.22024:
	fsw	f0, 8(t2)	! line 600
	jal	%zero, beq_cont.22010	! line 592-605
beq_else.22009:
	li	t1, 2	! line 602
	bne	t4, t1, beq_else.22029	! line 602-605
	lw	t1, -40(sp)	! line 604
	xori	t1, t1, 1	! line 604
	mv	zero, t2	! line 604
	mv	zero, t1	! line 604
	mv	tmp, ra	! line 604
	mv	a1, t1	! line 604
	mv	a0, t2	! line 604
	subi	sp, sp, 64	! line 604
	sw	ra, 0(sp)	! line 604
	jal	ra, vecunit_sgn.2559	! line 604
	lw	ra, 0(sp)	! line 604
	addi	sp, sp, 64	! line 604
	jal	%zero, beq_cont.22030	! line 602-605
beq_else.22029:
beq_cont.22030:
beq_cont.22010:
	lw	t0, -28(sp)	! line 608-610
	bne	t0, zero, beq_else.22031	! line 608-610
	jal	%zero, beq_cont.22032	! line 608-610
beq_else.22031:
	lw	t0, -32(sp)	! line 609
	mv	zero, t0	! line 609
	lw	t1, -56(sp)	! line 609
	mv	zero, t1	! line 609
	lw	a6, -4(sp)	! line 609
	mv	a1, t1	! line 609
	mv	a0, t0	! line 609
	subi	sp, sp, 64	! line 609
	sw	ra, 0(sp)	! line 609
	lw	tmp, 0(a6)	! line 609
	jalr	ra, tmp, 0	! line 609
	lw	ra, 0(sp)	! line 609
	addi	sp, sp, 64	! line 609
beq_cont.22032:
	li	a0, 1	! line 612
	ret
read_object.2666:
	lw	t1, 8(a6)	! line 0
	lw	t2, 4(a6)	! line 0
	li	t3, 60	! line 620
	blt	t0, t3, bge_else.22033	! line 620-625
	ret
bge_else.22033:
	mv	zero, t0	! line 621
	sw	a6, -4(sp)	! line 621
	sw	t1, -8(sp)	! line 621
	sw	t2, -12(sp)	! line 621
	sw	t0, -16(sp)	! line 621
	mv	a0, t0	! line 621
	mv	a6, t1	! line 621
	subi	sp, sp, 24	! line 621
	sw	ra, 0(sp)	! line 621
	lw	tmp, 0(a6)	! line 621
	jalr	ra, tmp, 0	! line 621
	lw	ra, 0(sp)	! line 621
	addi	sp, sp, 24	! line 621
	mv	t0, a0	! line 621
	bne	t0, zero, beq_else.22035	! line 621-624
	lw	t0, -12(sp)	! line 624
	lw	t1, -16(sp)	! line 624
	sw	t1, 0(t0)	! line 624
	ret
beq_else.22035:
	lw	t0, -16(sp)	! line 622
	addi	t0, t0, 1	! line 622
	li	t1, 60	! line 620
	blt	t0, t1, bge_else.22037	! line 620-625
	ret
bge_else.22037:
	mv	zero, t0	! line 621
	lw	a6, -8(sp)	! line 621
	sw	t0, -20(sp)	! line 621
	mv	a0, t0	! line 621
	subi	sp, sp, 24	! line 621
	sw	ra, 0(sp)	! line 621
	lw	tmp, 0(a6)	! line 621
	jalr	ra, tmp, 0	! line 621
	lw	ra, 0(sp)	! line 621
	addi	sp, sp, 24	! line 621
	mv	t0, a0	! line 621
	bne	t0, zero, beq_else.22039	! line 621-624
	lw	t0, -12(sp)	! line 624
	lw	t1, -20(sp)	! line 624
	sw	t1, 0(t0)	! line 624
	ret
beq_else.22039:
	lw	t0, -20(sp)	! line 622
	addi	t0, t0, 1	! line 622
	li	t1, 60	! line 620
	blt	t0, t1, bge_else.22041	! line 620-625
	ret
bge_else.22041:
	mv	zero, t0	! line 621
	lw	a6, -8(sp)	! line 621
	sw	t0, -24(sp)	! line 621
	mv	a0, t0	! line 621
	subi	sp, sp, 32	! line 621
	sw	ra, 0(sp)	! line 621
	lw	tmp, 0(a6)	! line 621
	jalr	ra, tmp, 0	! line 621
	lw	ra, 0(sp)	! line 621
	addi	sp, sp, 32	! line 621
	mv	t0, a0	! line 621
	bne	t0, zero, beq_else.22043	! line 621-624
	lw	t0, -12(sp)	! line 624
	lw	t1, -24(sp)	! line 624
	sw	t1, 0(t0)	! line 624
	ret
beq_else.22043:
	lw	t0, -24(sp)	! line 622
	addi	t0, t0, 1	! line 622
	li	t1, 60	! line 620
	blt	t0, t1, bge_else.22045	! line 620-625
	ret
bge_else.22045:
	mv	zero, t0	! line 621
	lw	a6, -8(sp)	! line 621
	sw	t0, -28(sp)	! line 621
	mv	a0, t0	! line 621
	subi	sp, sp, 32	! line 621
	sw	ra, 0(sp)	! line 621
	lw	tmp, 0(a6)	! line 621
	jalr	ra, tmp, 0	! line 621
	lw	ra, 0(sp)	! line 621
	addi	sp, sp, 32	! line 621
	mv	t0, a0	! line 621
	bne	t0, zero, beq_else.22047	! line 621-624
	lw	t0, -12(sp)	! line 624
	lw	t1, -28(sp)	! line 624
	sw	t1, 0(t0)	! line 624
	ret
beq_else.22047:
	lw	t0, -28(sp)	! line 622
	addi	t0, t0, 1	! line 622
	mv	zero, t0	! line 622
	lw	a6, -4(sp)	! line 622
	mv	a0, t0	! line 622
	lw	tmp, 0(a6)	! line 622
	jalr	%zero, tmp, 0	! line 622
read_net_item.2670:
	read_int t1	! line 636
	li	t2, -1	! line 637
	bne	t1, t2, beq_else.22049	! line 637-640
	addi	t0, t0, 1	! line 637
	mv	zero, t0	! line 637
	mv	zero, t2	! line 637
	mv	a1, t2	! line 637
	mv	a0, t0	! line 637
	jal	%zero, 	min_caml_create_array	! line 637
beq_else.22049:
	addi	t2, t0, 1	! line 639
	read_int t3	! line 636
	li	t4, -1	! line 637
	sw	t1, -4(sp)	! line 639
	sw	t0, -8(sp)	! line 639
	bne	t3, t4, beq_else.22050	! line 639
	addi	t2, t2, 1	! line 637
	mv	zero, t2	! line 637
	mv	zero, t4	! line 637
	mv	tmp, ra	! line 637
	mv	a1, t4	! line 637
	mv	a0, t2	! line 637
	subi	sp, sp, 16	! line 637
	sw	ra, 0(sp)	! line 637
	jal	ra, min_caml_create_array	! line 637
	lw	ra, 0(sp)	! line 637
	addi	sp, sp, 16	! line 637
	mv	t0, a0	! line 637
	jal	%zero, beq_cont.22051	! line 639
beq_else.22050:
	addi	t4, t2, 1	! line 639
	read_int t5	! line 636
	li	t6, -1	! line 637
	sw	t3, -12(sp)	! line 639
	sw	t2, -16(sp)	! line 639
	bne	t5, t6, beq_else.22052	! line 639
	addi	t4, t4, 1	! line 637
	mv	zero, t4	! line 637
	mv	zero, t6	! line 637
	mv	tmp, ra	! line 637
	mv	a1, t6	! line 637
	mv	a0, t4	! line 637
	subi	sp, sp, 24	! line 637
	sw	ra, 0(sp)	! line 637
	jal	ra, min_caml_create_array	! line 637
	lw	ra, 0(sp)	! line 637
	addi	sp, sp, 24	! line 637
	mv	t0, a0	! line 637
	jal	%zero, beq_cont.22053	! line 639
beq_else.22052:
	addi	t6, t4, 1	! line 639
	read_int t7	! line 636
	li	a0, -1	! line 637
	sw	t5, -20(sp)	! line 639
	sw	t4, -24(sp)	! line 639
	bne	t7, a0, beq_else.22054	! line 639
	addi	t6, t6, 1	! line 637
	mv	zero, t6	! line 637
	mv	zero, a0	! line 637
	mv	tmp, ra	! line 637
	mv	a1, a0	! line 637
	mv	a0, t6	! line 637
	subi	sp, sp, 32	! line 637
	sw	ra, 0(sp)	! line 637
	jal	ra, min_caml_create_array	! line 637
	lw	ra, 0(sp)	! line 637
	addi	sp, sp, 32	! line 637
	mv	t0, a0	! line 637
	jal	%zero, beq_cont.22055	! line 639
beq_else.22054:
	addi	a0, t6, 1	! line 639
	mv	zero, a0	! line 639
	sw	t7, -28(sp)	! line 639
	sw	t6, -32(sp)	! line 639
	mv	tmp, ra	! line 639
	subi	sp, sp, 40	! line 639
	sw	ra, 0(sp)	! line 639
	jal	ra, read_net_item.2670	! line 639
	lw	ra, 0(sp)	! line 639
	addi	sp, sp, 40	! line 639
	mv	t0, a0	! line 639
	lw	t1, -32(sp)	! line 640
	slli	t1, t1, 2	! line 640
	add	t1, t0, t1	! line 640
	lw	t2, -28(sp)	! line 640
	sw	t2, 0(t1)	! line 640
beq_cont.22055:
	lw	t1, -24(sp)	! line 640
	slli	t1, t1, 2	! line 640
	add	t1, t0, t1	! line 640
	lw	t2, -20(sp)	! line 640
	sw	t2, 0(t1)	! line 640
beq_cont.22053:
	lw	t1, -16(sp)	! line 640
	slli	t1, t1, 2	! line 640
	add	t1, t0, t1	! line 640
	lw	t2, -12(sp)	! line 640
	sw	t2, 0(t1)	! line 640
beq_cont.22051:
	lw	t1, -8(sp)	! line 640
	slli	t1, t1, 2	! line 640
	add	t1, t0, t1	! line 640
	lw	t2, -4(sp)	! line 640
	sw	t2, 0(t1)	! line 640
	mv	a0, t0	! line 640
	ret
read_or_network.2672:
	read_int t1	! line 636
	li	t2, -1	! line 637
	sw	t0, -4(sp)	! line 644
	bne	t1, t2, beq_else.22056	! line 644
	li	t1, 1	! line 637
	mv	zero, t1	! line 637
	mv	zero, t2	! line 637
	mv	tmp, ra	! line 637
	mv	a1, t2	! line 637
	mv	a0, t1	! line 637
	subi	sp, sp, 8	! line 637
	sw	ra, 0(sp)	! line 637
	jal	ra, min_caml_create_array	! line 637
	lw	ra, 0(sp)	! line 637
	addi	sp, sp, 8	! line 637
	mv	t1, a0	! line 637
	jal	%zero, beq_cont.22057	! line 644
beq_else.22056:
	read_int t2	! line 636
	li	t3, -1	! line 637
	sw	t1, -8(sp)	! line 639
	bne	t2, t3, beq_else.22058	! line 639
	li	t2, 2	! line 637
	mv	zero, t2	! line 637
	mv	zero, t3	! line 637
	mv	tmp, ra	! line 637
	mv	a1, t3	! line 637
	mv	a0, t2	! line 637
	subi	sp, sp, 16	! line 637
	sw	ra, 0(sp)	! line 637
	jal	ra, min_caml_create_array	! line 637
	lw	ra, 0(sp)	! line 637
	addi	sp, sp, 16	! line 637
	mv	t0, a0	! line 637
	jal	%zero, beq_cont.22059	! line 639
beq_else.22058:
	read_int t3	! line 636
	li	t4, -1	! line 637
	sw	t2, -12(sp)	! line 639
	bne	t3, t4, beq_else.22060	! line 639
	li	t3, 3	! line 637
	mv	zero, t3	! line 637
	mv	zero, t4	! line 637
	mv	tmp, ra	! line 637
	mv	a1, t4	! line 637
	mv	a0, t3	! line 637
	subi	sp, sp, 16	! line 637
	sw	ra, 0(sp)	! line 637
	jal	ra, min_caml_create_array	! line 637
	lw	ra, 0(sp)	! line 637
	addi	sp, sp, 16	! line 637
	mv	t0, a0	! line 637
	jal	%zero, beq_cont.22061	! line 639
beq_else.22060:
	li	t4, 3	! line 639
	mv	zero, t4	! line 639
	sw	t3, -16(sp)	! line 639
	mv	tmp, ra	! line 639
	mv	a0, t4	! line 639
	subi	sp, sp, 24	! line 639
	sw	ra, 0(sp)	! line 639
	jal	ra, read_net_item.2670	! line 639
	lw	ra, 0(sp)	! line 639
	addi	sp, sp, 24	! line 639
	mv	t0, a0	! line 639
	lw	t1, -16(sp)	! line 640
	sw	t1, 8(t0)	! line 640
beq_cont.22061:
	lw	t1, -12(sp)	! line 640
	sw	t1, 4(t0)	! line 640
beq_cont.22059:
	lw	t1, -8(sp)	! line 640
	sw	t1, 0(t0)	! line 640
	mv	t1, t0	! line 640
beq_cont.22057:
	lw	t0, 0(t1)	! line 645
	li	t2, -1	! line 645
	bne	t0, t2, beq_else.22062	! line 645-649
	lw	t0, -4(sp)	! line 646
	addi	t0, t0, 1	! line 646
	mv	zero, t0	! line 646
	mv	zero, t1	! line 646
	mv	a1, t1	! line 646
	mv	a0, t0	! line 646
	jal	%zero, 	min_caml_create_array	! line 646
beq_else.22062:
	lw	t0, -4(sp)	! line 648
	addi	t2, t0, 1	! line 648
	read_int t3	! line 636
	li	t4, -1	! line 637
	sw	t1, -20(sp)	! line 644
	sw	t2, -24(sp)	! line 644
	bne	t3, t4, beq_else.22063	! line 644
	li	t3, 1	! line 637
	mv	zero, t3	! line 637
	mv	zero, t4	! line 637
	mv	tmp, ra	! line 637
	mv	a1, t4	! line 637
	mv	a0, t3	! line 637
	subi	sp, sp, 32	! line 637
	sw	ra, 0(sp)	! line 637
	jal	ra, min_caml_create_array	! line 637
	lw	ra, 0(sp)	! line 637
	addi	sp, sp, 32	! line 637
	mv	t1, a0	! line 637
	jal	%zero, beq_cont.22064	! line 644
beq_else.22063:
	read_int t4	! line 636
	li	t5, -1	! line 637
	sw	t3, -28(sp)	! line 639
	bne	t4, t5, beq_else.22065	! line 639
	li	t4, 2	! line 637
	mv	zero, t4	! line 637
	mv	zero, t5	! line 637
	mv	tmp, ra	! line 637
	mv	a1, t5	! line 637
	mv	a0, t4	! line 637
	subi	sp, sp, 32	! line 637
	sw	ra, 0(sp)	! line 637
	jal	ra, min_caml_create_array	! line 637
	lw	ra, 0(sp)	! line 637
	addi	sp, sp, 32	! line 637
	mv	t0, a0	! line 637
	jal	%zero, beq_cont.22066	! line 639
beq_else.22065:
	li	t5, 2	! line 639
	mv	zero, t5	! line 639
	sw	t4, -32(sp)	! line 639
	mv	tmp, ra	! line 639
	mv	a0, t5	! line 639
	subi	sp, sp, 40	! line 639
	sw	ra, 0(sp)	! line 639
	jal	ra, read_net_item.2670	! line 639
	lw	ra, 0(sp)	! line 639
	addi	sp, sp, 40	! line 639
	mv	t0, a0	! line 639
	lw	t1, -32(sp)	! line 640
	sw	t1, 4(t0)	! line 640
beq_cont.22066:
	lw	t1, -28(sp)	! line 640
	sw	t1, 0(t0)	! line 640
	mv	t1, t0	! line 640
beq_cont.22064:
	lw	t0, 0(t1)	! line 645
	li	t2, -1	! line 645
	bne	t0, t2, beq_else.22067	! line 648
	lw	t0, -24(sp)	! line 646
	addi	t0, t0, 1	! line 646
	mv	zero, t0	! line 646
	mv	zero, t1	! line 646
	mv	tmp, ra	! line 646
	mv	a1, t1	! line 646
	mv	a0, t0	! line 646
	subi	sp, sp, 40	! line 646
	sw	ra, 0(sp)	! line 646
	jal	ra, min_caml_create_array	! line 646
	lw	ra, 0(sp)	! line 646
	addi	sp, sp, 40	! line 646
	mv	t0, a0	! line 646
	jal	%zero, beq_cont.22068	! line 648
beq_else.22067:
	lw	t0, -24(sp)	! line 648
	addi	t2, t0, 1	! line 648
	mv	zero, t2	! line 648
	sw	t1, -36(sp)	! line 648
	mv	tmp, ra	! line 648
	mv	a0, t2	! line 648
	subi	sp, sp, 40	! line 648
	sw	ra, 0(sp)	! line 648
	jal	ra, read_or_network.2672	! line 648
	lw	ra, 0(sp)	! line 648
	addi	sp, sp, 40	! line 648
	mv	t0, a0	! line 648
	lw	t1, -24(sp)	! line 649
	slli	t1, t1, 2	! line 649
	add	t1, t0, t1	! line 649
	lw	t2, -36(sp)	! line 649
	sw	t2, 0(t1)	! line 649
beq_cont.22068:
	lw	t1, -4(sp)	! line 649
	slli	t1, t1, 2	! line 649
	add	t1, t0, t1	! line 649
	lw	t2, -20(sp)	! line 649
	sw	t2, 0(t1)	! line 649
	mv	a0, t0	! line 649
	ret
read_and_network.2674:
	lw	t1, 4(a6)	! line 0
	read_int t2	! line 636
	li	t3, -1	! line 637
	sw	a6, -4(sp)	! line 653
	sw	t1, -8(sp)	! line 653
	sw	t0, -12(sp)	! line 653
	bne	t2, t3, beq_else.22069	! line 653
	li	t2, 1	! line 637
	mv	zero, t2	! line 637
	mv	zero, t3	! line 637
	mv	tmp, ra	! line 637
	mv	a1, t3	! line 637
	mv	a0, t2	! line 637
	subi	sp, sp, 16	! line 637
	sw	ra, 0(sp)	! line 637
	jal	ra, min_caml_create_array	! line 637
	lw	ra, 0(sp)	! line 637
	addi	sp, sp, 16	! line 637
	mv	t0, a0	! line 637
	jal	%zero, beq_cont.22070	! line 653
beq_else.22069:
	read_int t3	! line 636
	li	t4, -1	! line 637
	sw	t2, -16(sp)	! line 639
	bne	t3, t4, beq_else.22071	! line 639
	li	t3, 2	! line 637
	mv	zero, t3	! line 637
	mv	zero, t4	! line 637
	mv	tmp, ra	! line 637
	mv	a1, t4	! line 637
	mv	a0, t3	! line 637
	subi	sp, sp, 24	! line 637
	sw	ra, 0(sp)	! line 637
	jal	ra, min_caml_create_array	! line 637
	lw	ra, 0(sp)	! line 637
	addi	sp, sp, 24	! line 637
	mv	t0, a0	! line 637
	jal	%zero, beq_cont.22072	! line 639
beq_else.22071:
	read_int t4	! line 636
	li	t5, -1	! line 637
	sw	t3, -20(sp)	! line 639
	bne	t4, t5, beq_else.22073	! line 639
	li	t4, 3	! line 637
	mv	zero, t4	! line 637
	mv	zero, t5	! line 637
	mv	tmp, ra	! line 637
	mv	a1, t5	! line 637
	mv	a0, t4	! line 637
	subi	sp, sp, 24	! line 637
	sw	ra, 0(sp)	! line 637
	jal	ra, min_caml_create_array	! line 637
	lw	ra, 0(sp)	! line 637
	addi	sp, sp, 24	! line 637
	mv	t0, a0	! line 637
	jal	%zero, beq_cont.22074	! line 639
beq_else.22073:
	li	t5, 3	! line 639
	mv	zero, t5	! line 639
	sw	t4, -24(sp)	! line 639
	mv	tmp, ra	! line 639
	mv	a0, t5	! line 639
	subi	sp, sp, 32	! line 639
	sw	ra, 0(sp)	! line 639
	jal	ra, read_net_item.2670	! line 639
	lw	ra, 0(sp)	! line 639
	addi	sp, sp, 32	! line 639
	mv	t0, a0	! line 639
	lw	t1, -24(sp)	! line 640
	sw	t1, 8(t0)	! line 640
beq_cont.22074:
	lw	t1, -20(sp)	! line 640
	sw	t1, 4(t0)	! line 640
beq_cont.22072:
	lw	t1, -16(sp)	! line 640
	sw	t1, 0(t0)	! line 640
beq_cont.22070:
	lw	t1, 0(t0)	! line 654
	li	t2, -1	! line 654
	bne	t1, t2, beq_else.22075	! line 654-658
	ret
beq_else.22075:
	lw	t1, -12(sp)	! line 656
	slli	t2, t1, 2	! line 656
	lw	t3, -8(sp)	! line 656
	add	t2, t3, t2	! line 656
	sw	t0, 0(t2)	! line 656
	addi	t0, t1, 1	! line 657
	read_int t1	! line 636
	li	t2, -1	! line 637
	sw	t0, -28(sp)	! line 653
	bne	t1, t2, beq_else.22077	! line 653
	li	t1, 1	! line 637
	mv	zero, t1	! line 637
	mv	zero, t2	! line 637
	mv	tmp, ra	! line 637
	mv	a1, t2	! line 637
	mv	a0, t1	! line 637
	subi	sp, sp, 32	! line 637
	sw	ra, 0(sp)	! line 637
	jal	ra, min_caml_create_array	! line 637
	lw	ra, 0(sp)	! line 637
	addi	sp, sp, 32	! line 637
	mv	t0, a0	! line 637
	jal	%zero, beq_cont.22078	! line 653
beq_else.22077:
	read_int t2	! line 636
	li	t4, -1	! line 637
	sw	t1, -32(sp)	! line 639
	bne	t2, t4, beq_else.22079	! line 639
	li	t2, 2	! line 637
	mv	zero, t2	! line 637
	mv	zero, t4	! line 637
	mv	tmp, ra	! line 637
	mv	a1, t4	! line 637
	mv	a0, t2	! line 637
	subi	sp, sp, 40	! line 637
	sw	ra, 0(sp)	! line 637
	jal	ra, min_caml_create_array	! line 637
	lw	ra, 0(sp)	! line 637
	addi	sp, sp, 40	! line 637
	mv	t0, a0	! line 637
	jal	%zero, beq_cont.22080	! line 639
beq_else.22079:
	li	t4, 2	! line 639
	mv	zero, t4	! line 639
	sw	t2, -36(sp)	! line 639
	mv	tmp, ra	! line 639
	mv	a0, t4	! line 639
	subi	sp, sp, 40	! line 639
	sw	ra, 0(sp)	! line 639
	jal	ra, read_net_item.2670	! line 639
	lw	ra, 0(sp)	! line 639
	addi	sp, sp, 40	! line 639
	mv	t0, a0	! line 639
	lw	t1, -36(sp)	! line 640
	sw	t1, 4(t0)	! line 640
beq_cont.22080:
	lw	t1, -32(sp)	! line 640
	sw	t1, 0(t0)	! line 640
beq_cont.22078:
	lw	t1, 0(t0)	! line 654
	li	t2, -1	! line 654
	bne	t1, t2, beq_else.22081	! line 654-658
	ret
beq_else.22081:
	lw	t1, -28(sp)	! line 656
	slli	t2, t1, 2	! line 656
	lw	t3, -8(sp)	! line 656
	add	t2, t3, t2	! line 656
	sw	t0, 0(t2)	! line 656
	addi	t0, t1, 1	! line 657
	mv	zero, t0	! line 657
	lw	a6, -4(sp)	! line 657
	mv	a0, t0	! line 657
	lw	tmp, 0(a6)	! line 657
	jalr	%zero, tmp, 0	! line 657
solver_rect_surface.2678:
	lw	t5, 4(a6)	! line 0
	slli	t6, t2, 2	! line 678
	add	t6, t1, t6	! line 678
	flw	f3, 0(t6)	! line 678
	fiszero	t6, f3	! line 678
	bne	t6, zero, beq_else.22083	! line 678-687
	lw	t6, 16(t0)	! line 679-687
	lw	t0, 24(t0)	! line 206
	slli	t7, t2, 2	! line 680
	add	t7, t1, t7	! line 680
	flw	f3, 0(t7)	! line 680
	fisneg	t7, f3	! line 680
	xor	t0, t0, t7	! line 680
	slli	t7, t2, 2	! line 680
	add	t7, t6, t7	! line 680
	flw	f3, 0(t7)	! line 680
	bne	t0, zero, beq_else.22084	! line 680
	fneg	f3, f3	! line 27
	jal	%zero, beq_cont.22085	! line 680
beq_else.22084:
beq_cont.22085:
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
	bne	t0, zero, beq_else.22086	! line 683-687
	li	a0, 0	! line 687
	ret
beq_else.22086:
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
	bne	t0, zero, beq_else.22087	! line 684-686
	li	a0, 0	! line 686
	ret
beq_else.22087:
	fsw	f0, 0(t5)	! line 685
	li	a0, 1	! line 685
	ret
beq_else.22083:
	li	a0, 0	! line 678
	ret
solver_surface.2693:
	lw	t2, 4(a6)	! line 0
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
	bne	t1, zero, beq_else.22088	! line 706-709
	li	a0, 0	! line 709
	ret
beq_else.22088:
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
	li	a0, 1	! line 708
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
	bne	t1, zero, beq_else.22089	! line 719-725
	fmv	f8, f3	! line 720
	ret
beq_else.22089:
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
	fadd	f8, f2, f0	! line 722-725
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
	bne	t1, zero, beq_else.22090	! line 166
	fmv	f8, f6	! line 736
	ret
beq_else.22090:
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
	fadd	f8, f6, f0	! line 738-741
	ret
solver_second.2712:
	lw	t2, 4(a6)	! line 0
	flw	f3, 0(t1)	! line 752
	flw	f4, 4(t1)	! line 752
	flw	f5, 8(t1)	! line 752
	mv	zero, t0	! line 752
	mv	zero, f3	! line 752
	mv	zero, f4	! line 752
	mv	zero, f5	! line 752
	sw	t2, -4(sp)	! line 752
	fsw	f2, -8(sp)	! line 752
	fsw	f1, -12(sp)	! line 752
	fsw	f0, -16(sp)	! line 752
	sw	t0, -20(sp)	! line 752
	sw	t1, -24(sp)	! line 752
	mv	tmp, ra	! line 752
	mv	a0, t0	! line 752
	fmv	f10, f5	! line 752
	fmv	f9, f4	! line 752
	fmv	f8, f3	! line 752
	subi	sp, sp, 32	! line 752
	sw	ra, 0(sp)	! line 752
	jal	ra, quadratic.2699	! line 752
	lw	ra, 0(sp)	! line 752
	addi	sp, sp, 32	! line 752
	fmv	f0, f8	! line 752
	fiszero	t0, f0	! line 754
	bne	t0, zero, beq_else.22091	! line 754-773
	lw	t0, -24(sp)	! line 759
	flw	f1, 0(t0)	! line 759
	flw	f2, 4(t0)	! line 759
	flw	f3, 8(t0)	! line 759
	lw	t0, -20(sp)	! line 759
	mv	zero, t0	! line 759
	mv	zero, f1	! line 759
	mv	zero, f2	! line 759
	mv	zero, f3	! line 759
	lw	t1, -16(sp)	! line 759
	mv	zero, t1	! line 759
	flw	f4, -12(sp)	! line 759
	mv	zero, f4	! line 759
	flw	f5, -8(sp)	! line 759
	mv	zero, f5	! line 759
	fsw	f0, -28(sp)	! line 759
	mv	tmp, ra	! line 759
	mv	a0, t0	! line 759
	fmv	f13, f5	! line 759
	fmv	f12, f4	! line 759
	fmv	f11, t1	! line 759
	fmv	f10, f3	! line 759
	fmv	f9, f2	! line 759
	fmv	f8, f1	! line 759
	subi	sp, sp, 32	! line 759
	sw	ra, 0(sp)	! line 759
	jal	ra, bilinear.2704	! line 759
	lw	ra, 0(sp)	! line 759
	addi	sp, sp, 32	! line 759
	fmv	f0, f8	! line 759
	lw	t0, -20(sp)	! line 761
	mv	zero, t0	! line 761
	lw	t1, -16(sp)	! line 761
	mv	zero, t1	! line 761
	flw	f1, -12(sp)	! line 761
	mv	zero, f1	! line 761
	flw	f2, -8(sp)	! line 761
	mv	zero, f2	! line 761
	fsw	f0, -32(sp)	! line 761
	mv	tmp, ra	! line 761
	mv	a0, t0	! line 761
	fmv	f10, f2	! line 761
	fmv	f9, f1	! line 761
	fmv	f8, t1	! line 761
	subi	sp, sp, 40	! line 761
	sw	ra, 0(sp)	! line 761
	jal	ra, quadratic.2699	! line 761
	lw	ra, 0(sp)	! line 761
	addi	sp, sp, 40	! line 761
	fmv	f0, f8	! line 761
	lw	t0, -20(sp)	! line 762-772
	lw	t1, 4(t0)	! line 762-772
	li	t2, 3	! line 762
	bne	t1, t2, beq_else.22092	! line 762
	la	tmp, l.14389
	flw	f1, 0(tmp)	! line 762
	fsub	f0, f0, f1	! line 762
	jal	%zero, beq_cont.22093	! line 762
beq_else.22092:
beq_cont.22093:
	flw	f1, -32(sp)	! line 764
	fsqr	f2, f1	! line 764
	flw	f3, -28(sp)	! line 764
	fmul	f0, f3, f0	! line 764
	fsub	f0, f2, f0	! line 764
	fispos	t1, f0	! line 766
	bne	t1, zero, beq_else.22094	! line 766-772
	li	a0, 0	! line 772
	ret
beq_else.22094:
	fsqrt	f0, f0	! line 767
	lw	t0, 24(t0)	! line 768-769
	bne	t0, zero, beq_else.22095	! line 768
	fneg	f0, f0	! line 768
	jal	%zero, beq_cont.22096	! line 768
beq_else.22095:
beq_cont.22096:
	fsub	f0, f0, f1	! line 769
	finv	f1, f3	! line 769
	fmul	f0, f0, f1	! line 769
	lw	t0, -4(sp)	! line 769
	fsw	f0, 0(t0)	! line 769
	li	a0, 1	! line 769
	ret
beq_else.22091:
	li	a0, 0	! line 755
	ret
solver.2718:
	lw	t3, 16(a6)	! line 0
	lw	t4, 12(a6)	! line 0
	lw	t5, 8(a6)	! line 0
	lw	t6, 4(a6)	! line 0
	slli	t0, t0, 2	! line 778
	add	t0, t6, t0	! line 778
	lw	t0, 0(t0)	! line 778
	flw	f0, 0(t2)	! line 780
	lw	t6, 20(t0)	! line 780
	flw	f1, 0(t6)	! line 780
	fsub	f0, f0, f1	! line 780
	li	t6, 1	! line 781
	flw	f1, 4(t2)	! line 781
	lw	t7, 20(t0)	! line 781
	flw	f2, 4(t7)	! line 781
	fsub	f1, f1, f2	! line 781
	li	t7, 2	! line 782
	flw	f2, 8(t2)	! line 782
	lw	t2, 20(t0)	! line 782
	flw	f3, 8(t2)	! line 782
	fsub	f2, f2, f3	! line 782
	lw	t2, 4(t0)	! line 783-787
	bne	t2, t6, beq_else.22097	! line 138
	mv	zero, t0	! line 693
	mv	zero, t1	! line 693
	mv	zero, f0	! line 693
	mv	zero, f1	! line 693
	mv	zero, f2	! line 693
	mv	zero, t6	! line 693
	mv	zero, t7	! line 693
	sw	t4, -4(sp)	! line 693
	fsw	f0, -8(sp)	! line 693
	fsw	f2, -12(sp)	! line 693
	fsw	f1, -16(sp)	! line 693
	sw	t1, -20(sp)	! line 693
	sw	t0, -24(sp)	! line 693
	mv	a4, t7	! line 693
	mv	a3, t6	! line 693
	mv	a2, zero	! line 693
	mv	a1, t1	! line 693
	mv	a0, t0	! line 693
	mv	a6, t4	! line 693
	fmv	f10, f2	! line 693
	fmv	f9, f1	! line 693
	fmv	f8, f0	! line 693
	subi	sp, sp, 32	! line 693
	sw	ra, 0(sp)	! line 693
	lw	tmp, 0(a6)	! line 693
	jalr	ra, tmp, 0	! line 693
	lw	ra, 0(sp)	! line 693
	addi	sp, sp, 32	! line 693
	mv	t0, a0	! line 693
	bne	t0, zero, beq_else.22098	! line 693-696
	li	t2, 1	! line 694
	li	t3, 2	! line 694
	lw	t0, -24(sp)	! line 694
	mv	zero, t0	! line 694
	lw	t1, -20(sp)	! line 694
	mv	zero, t1	! line 694
	flw	f0, -16(sp)	! line 694
	mv	zero, f0	! line 694
	flw	f1, -12(sp)	! line 694
	mv	zero, f1	! line 694
	flw	f2, -8(sp)	! line 694
	mv	zero, f2	! line 694
	mv	zero, t2	! line 694
	mv	zero, t3	! line 694
	lw	a6, -4(sp)	! line 694
	mv	a4, zero	! line 694
	mv	a3, t3	! line 694
	mv	a2, t2	! line 694
	mv	a1, t1	! line 694
	mv	a0, t0	! line 694
	fmv	f10, f2	! line 694
	fmv	f9, f1	! line 694
	fmv	f8, f0	! line 694
	subi	sp, sp, 32	! line 694
	sw	ra, 0(sp)	! line 694
	lw	tmp, 0(a6)	! line 694
	jalr	ra, tmp, 0	! line 694
	lw	ra, 0(sp)	! line 694
	addi	sp, sp, 32	! line 694
	mv	t0, a0	! line 694
	bne	t0, zero, beq_else.22099	! line 694-696
	li	t2, 2	! line 695
	li	t4, 1	! line 695
	lw	t0, -24(sp)	! line 695
	mv	zero, t0	! line 695
	lw	t1, -20(sp)	! line 695
	mv	zero, t1	! line 695
	flw	f0, -12(sp)	! line 695
	mv	zero, f0	! line 695
	flw	f1, -8(sp)	! line 695
	mv	zero, f1	! line 695
	flw	f2, -16(sp)	! line 695
	mv	zero, f2	! line 695
	mv	zero, t2	! line 695
	mv	zero, t4	! line 695
	lw	a6, -4(sp)	! line 695
	mv	a4, t4	! line 695
	mv	a3, zero	! line 695
	mv	a2, t2	! line 695
	mv	a1, t1	! line 695
	mv	a0, t0	! line 695
	fmv	f10, f2	! line 695
	fmv	f9, f1	! line 695
	fmv	f8, f0	! line 695
	subi	sp, sp, 32	! line 695
	sw	ra, 0(sp)	! line 695
	lw	tmp, 0(a6)	! line 695
	jalr	ra, tmp, 0	! line 695
	lw	ra, 0(sp)	! line 695
	addi	sp, sp, 32	! line 695
	mv	t0, a0	! line 695
	bne	t0, zero, beq_else.22100	! line 695-696
	li	a0, 0	! line 696
	ret
beq_else.22100:
	li	a0, 3	! line 695
	ret
beq_else.22099:
	li	a0, 2	! line 694
	ret
beq_else.22098:
	li	a0, 1	! line 693
	ret
beq_else.22097:
	bne	t2, t7, beq_else.22101	! line 786-787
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
	bne	t1, zero, beq_else.22102	! line 706-709
	li	a0, 0	! line 709
	ret
beq_else.22102:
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
	li	a0, 1	! line 708
	ret
beq_else.22101:
	mv	zero, t0	! line 787
	mv	zero, t1	! line 787
	mv	zero, f0	! line 787
	mv	zero, f1	! line 787
	mv	zero, f2	! line 787
	mv	a1, t1	! line 787
	mv	a0, t0	! line 787
	mv	a6, t3	! line 787
	fmv	f10, f2	! line 787
	fmv	f9, f1	! line 787
	fmv	f8, f0	! line 787
	lw	tmp, 0(a6)	! line 787
	jalr	%zero, tmp, 0	! line 787
solver_rect_fast.2722:
	lw	t3, 4(a6)	! line 0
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
	bne	t4, zero, beq_else.22103	! line 797-801
	li	t4, 0	! line 801
	jal	%zero, beq_cont.22104	! line 797-801
beq_else.22103:
	flw	f4, 8(t1)	! line 798
	fmul	f4, f4, f3	! line 798
	fadd	f4, f4, f2	! line 798
	fabs	f4, f4	! line 798
	lw	t4, 16(t0)	! line 798
	flw	f5, 8(t4)	! line 798
	fless	t4, f4, f5	! line 798
	bne	t4, zero, beq_else.22105	! line 798-800
	li	t4, 0	! line 800
	jal	%zero, beq_cont.22106	! line 798-800
beq_else.22105:
	flw	f4, 4(t2)	! line 799
	fiszero	t4, f4	! line 799
	xori	t4, t4, 1	! line 799
beq_cont.22106:
beq_cont.22104:
	bne	t4, zero, beq_else.22107	! line 796-823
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
	bne	t4, zero, beq_else.22108	! line 806-810
	li	t4, 0	! line 810
	jal	%zero, beq_cont.22109	! line 806-810
beq_else.22108:
	flw	f4, 8(t1)	! line 807
	fmul	f4, f4, f3	! line 807
	fadd	f4, f4, f2	! line 807
	fabs	f4, f4	! line 807
	lw	t4, 16(t0)	! line 807
	flw	f5, 8(t4)	! line 807
	fless	t4, f4, f5	! line 807
	bne	t4, zero, beq_else.22110	! line 807-809
	li	t4, 0	! line 809
	jal	%zero, beq_cont.22111	! line 807-809
beq_else.22110:
	flw	f4, 12(t2)	! line 808
	fiszero	t4, f4	! line 808
	xori	t4, t4, 1	! line 808
beq_cont.22111:
beq_cont.22109:
	bne	t4, zero, beq_else.22112	! line 805-823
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
	bne	t4, zero, beq_else.22113	! line 815-819
	li	t0, 0	! line 819
	jal	%zero, beq_cont.22114	! line 815-819
beq_else.22113:
	flw	f0, 4(t1)	! line 816
	fmul	f0, f0, f2	! line 816
	fadd	f0, f0, f1	! line 816
	fabs	f0, f0	! line 816
	lw	t0, 16(t0)	! line 816
	flw	f1, 4(t0)	! line 816
	fless	t0, f0, f1	! line 816
	bne	t0, zero, beq_else.22115	! line 816-818
	li	t0, 0	! line 818
	jal	%zero, beq_cont.22116	! line 816-818
beq_else.22115:
	flw	f0, 20(t2)	! line 817
	fiszero	t0, f0	! line 817
	xori	t0, t0, 1	! line 817
beq_cont.22116:
beq_cont.22114:
	bne	t0, zero, beq_else.22117	! line 814-823
	li	a0, 0	! line 823
	ret
beq_else.22117:
	fsw	f2, 0(t3)	! line 821
	li	a0, 3	! line 821
	ret
beq_else.22112:
	fsw	f3, 0(t3)	! line 812
	li	a0, 2	! line 812
	ret
beq_else.22107:
	fsw	f3, 0(t3)	! line 803
	li	a0, 1	! line 803
	ret
solver_second_fast.2735:
	lw	t2, 4(a6)	! line 0
	flw	f3, 0(t1)	! line 838
	fiszero	t3, f3	! line 839
	bne	t3, zero, beq_else.22118	! line 839-852
	flw	f4, 4(t1)	! line 842
	fmul	f4, f4, f0	! line 842
	flw	f5, 8(t1)	! line 842
	fmul	f5, f5, f1	! line 842
	fadd	f4, f4, f5	! line 842
	flw	f5, 12(t1)	! line 842
	fmul	f5, f5, f2	! line 842
	fadd	f4, f4, f5	! line 842
	mv	zero, t0	! line 843
	mv	zero, f0	! line 843
	mv	zero, f1	! line 843
	mv	zero, f2	! line 843
	sw	t2, -4(sp)	! line 843
	sw	t1, -8(sp)	! line 843
	fsw	f3, -12(sp)	! line 843
	fsw	f4, -16(sp)	! line 843
	sw	t0, -20(sp)	! line 843
	mv	tmp, ra	! line 843
	mv	a0, t0	! line 843
	fmv	f10, f2	! line 843
	fmv	f9, f1	! line 843
	fmv	f8, f0	! line 843
	subi	sp, sp, 24	! line 843
	sw	ra, 0(sp)	! line 843
	jal	ra, quadratic.2699	! line 843
	lw	ra, 0(sp)	! line 843
	addi	sp, sp, 24	! line 843
	fmv	f0, f8	! line 843
	lw	t0, -20(sp)	! line 844-852
	lw	t1, 4(t0)	! line 844-852
	li	t2, 3	! line 844
	bne	t1, t2, beq_else.22119	! line 844
	la	tmp, l.14389
	flw	f1, 0(tmp)	! line 844
	fsub	f0, f0, f1	! line 844
	jal	%zero, beq_cont.22120	! line 844
beq_else.22119:
beq_cont.22120:
	flw	f1, -16(sp)	! line 845
	fsqr	f2, f1	! line 845
	flw	f3, -12(sp)	! line 845
	fmul	f0, f3, f0	! line 845
	fsub	f0, f2, f0	! line 845
	fispos	t1, f0	! line 846
	bne	t1, zero, beq_else.22121	! line 846-852
	li	a0, 0	! line 852
	ret
beq_else.22121:
	lw	t0, 24(t0)	! line 847-851
	bne	t0, zero, beq_else.22122	! line 847-850
	fsqrt	f0, f0	! line 850
	fsub	f0, f1, f0	! line 850
	lw	t0, -8(sp)	! line 850
	flw	f1, 16(t0)	! line 850
	fmul	f0, f0, f1	! line 850
	lw	t0, -4(sp)	! line 850
	fsw	f0, 0(t0)	! line 850
	jal	%zero, beq_cont.22123	! line 847-850
beq_else.22122:
	fsqrt	f0, f0	! line 848
	fadd	f0, f0, f1	! line 848
	lw	t0, -8(sp)	! line 848
	flw	f1, 16(t0)	! line 848
	fmul	f0, f0, f1	! line 848
	lw	t0, -4(sp)	! line 848
	fsw	f0, 0(t0)	! line 848
beq_cont.22123:
	li	a0, 1	! line 851
	ret
beq_else.22118:
	li	a0, 0	! line 840
	ret
solver_second_fast2.2752:
	lw	t3, 4(a6)	! line 0
	flw	f3, 0(t1)	! line 886
	fiszero	t4, f3	! line 887
	bne	t4, zero, beq_else.22124	! line 887-899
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
	bne	t2, zero, beq_else.22125	! line 893-899
	li	a0, 0	! line 899
	ret
beq_else.22125:
	lw	t0, 24(t0)	! line 894-898
	bne	t0, zero, beq_else.22126	! line 894-897
	fsqrt	f1, f1	! line 897
	fsub	f0, f0, f1	! line 897
	flw	f1, 16(t1)	! line 897
	fmul	f0, f0, f1	! line 897
	fsw	f0, 0(t3)	! line 897
	jal	%zero, beq_cont.22127	! line 894-897
beq_else.22126:
	fsqrt	f1, f1	! line 895
	fadd	f0, f1, f0	! line 895
	flw	f1, 16(t1)	! line 895
	fmul	f0, f0, f1	! line 895
	fsw	f0, 0(t3)	! line 895
beq_cont.22127:
	li	a0, 1	! line 898
	ret
beq_else.22124:
	li	a0, 0	! line 888
	ret
setup_rect_table.2762:
	li	t2, 6	! line 924
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 924
	mv	zero, t2	! line 924
	mv	zero, f0	! line 924
	sw	t1, -4(sp)	! line 924
	sw	t0, -8(sp)	! line 924
	mv	tmp, ra	! line 924
	mv	a0, t2	! line 924
	fmv	f8, f0	! line 924
	subi	sp, sp, 16	! line 924
	sw	ra, 0(sp)	! line 924
	jal	ra, min_caml_create_float_array	! line 924
	lw	ra, 0(sp)	! line 924
	addi	sp, sp, 16	! line 924
	mv	t0, a0	! line 924
	lw	t1, -8(sp)	! line 926
	flw	f0, 0(t1)	! line 926
	fiszero	t2, f0	! line 926
	bne	t2, zero, beq_else.22128	! line 926-933
	lw	t2, -4(sp)	! line 930-932
	lw	t3, 24(t2)	! line 930-932
	flw	f0, 0(t1)	! line 930
	fisneg	t4, f0	! line 930
	xor	t3, t3, t4	! line 930
	lw	t4, 16(t2)	! line 930
	flw	f0, 0(t4)	! line 930
	bne	t3, zero, beq_else.22130	! line 930
	fneg	f0, f0	! line 27
	jal	%zero, beq_cont.22131	! line 930
beq_else.22130:
beq_cont.22131:
	fsw	f0, 0(t0)	! line 930
	la	tmp, l.14389
	flw	f0, 0(tmp)	! line 932
	flw	f1, 0(t1)	! line 932
	finv	f1, f1	! line 932
	fmul	f0, f0, f1	! line 932
	fsw	f0, 4(t0)	! line 932
	jal	%zero, beq_cont.22129	! line 926-933
beq_else.22128:
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 927
	fsw	f0, 4(t0)	! line 927
beq_cont.22129:
	flw	f0, 4(t1)	! line 934
	fiszero	t2, f0	! line 934
	bne	t2, zero, beq_else.22132	! line 934-939
	lw	t2, -4(sp)	! line 937
	lw	t3, 24(t2)	! line 937
	flw	f0, 4(t1)	! line 937
	fisneg	t4, f0	! line 937
	xor	t3, t3, t4	! line 937
	lw	t4, 16(t2)	! line 937
	flw	f0, 4(t4)	! line 937
	bne	t3, zero, beq_else.22134	! line 937
	fneg	f0, f0	! line 27
	jal	%zero, beq_cont.22135	! line 937
beq_else.22134:
beq_cont.22135:
	fsw	f0, 8(t0)	! line 937
	la	tmp, l.14389
	flw	f0, 0(tmp)	! line 938
	flw	f1, 4(t1)	! line 938
	finv	f1, f1	! line 938
	fmul	f0, f0, f1	! line 938
	fsw	f0, 12(t0)	! line 938
	jal	%zero, beq_cont.22133	! line 934-939
beq_else.22132:
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 935
	fsw	f0, 12(t0)	! line 935
beq_cont.22133:
	flw	f0, 8(t1)	! line 940
	fiszero	t2, f0	! line 940
	bne	t2, zero, beq_else.22136	! line 940-945
	lw	t2, -4(sp)	! line 943
	lw	t3, 24(t2)	! line 943
	flw	f0, 8(t1)	! line 943
	fisneg	t4, f0	! line 943
	xor	t3, t3, t4	! line 943
	lw	t2, 16(t2)	! line 943
	flw	f0, 8(t2)	! line 943
	bne	t3, zero, beq_else.22138	! line 943
	fneg	f0, f0	! line 27
	jal	%zero, beq_cont.22139	! line 943
beq_else.22138:
beq_cont.22139:
	fsw	f0, 16(t0)	! line 943
	la	tmp, l.14389
	flw	f0, 0(tmp)	! line 944
	flw	f1, 8(t1)	! line 944
	finv	f1, f1	! line 944
	fmul	f0, f0, f1	! line 944
	fsw	f0, 20(t0)	! line 944
	jal	%zero, beq_cont.22137	! line 940-945
beq_else.22136:
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 941
	fsw	f0, 20(t0)	! line 941
beq_cont.22137:
	mv	a0, t0	! line 946
	ret
setup_surface_table.2765:
	li	t2, 4	! line 951
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 951
	mv	zero, t2	! line 951
	mv	zero, f0	! line 951
	sw	t1, -4(sp)	! line 951
	sw	t0, -8(sp)	! line 951
	mv	tmp, ra	! line 951
	mv	a0, t2	! line 951
	fmv	f8, f0	! line 951
	subi	sp, sp, 16	! line 951
	sw	ra, 0(sp)	! line 951
	jal	ra, min_caml_create_float_array	! line 951
	lw	ra, 0(sp)	! line 951
	addi	sp, sp, 16	! line 951
	mv	t0, a0	! line 951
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
	bne	t1, zero, beq_else.22140	! line 955-963
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 963
	fsw	f0, 0(t0)	! line 963
	jal	%zero, beq_cont.22141	! line 955-963
beq_else.22140:
	la	tmp, l.14483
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
beq_cont.22141:
	mv	a0, t0	! line 964
	ret
setup_second_table.2768:
	li	t2, 5	! line 970
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 970
	mv	zero, t2	! line 970
	mv	zero, f0	! line 970
	sw	t1, -4(sp)	! line 970
	sw	t0, -8(sp)	! line 970
	mv	tmp, ra	! line 970
	mv	a0, t2	! line 970
	fmv	f8, f0	! line 970
	subi	sp, sp, 16	! line 970
	sw	ra, 0(sp)	! line 970
	jal	ra, min_caml_create_float_array	! line 970
	lw	ra, 0(sp)	! line 970
	addi	sp, sp, 16	! line 970
	mv	t0, a0	! line 970
	lw	t1, -8(sp)	! line 972
	flw	f0, 0(t1)	! line 972
	flw	f1, 4(t1)	! line 972
	flw	f2, 8(t1)	! line 972
	lw	t2, -4(sp)	! line 972
	mv	zero, t2	! line 972
	mv	zero, f0	! line 972
	mv	zero, f1	! line 972
	mv	zero, f2	! line 972
	sw	t0, -12(sp)	! line 972
	mv	tmp, ra	! line 972
	mv	a0, t2	! line 972
	fmv	f10, f2	! line 972
	fmv	f9, f1	! line 972
	fmv	f8, f0	! line 972
	subi	sp, sp, 16	! line 972
	sw	ra, 0(sp)	! line 972
	jal	ra, quadratic.2699	! line 972
	lw	ra, 0(sp)	! line 972
	addi	sp, sp, 16	! line 972
	fmv	f0, f8	! line 972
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
	bne	t3, zero, beq_else.22142	! line 980-988
	fsw	f1, 4(t2)	! line 985
	fsw	f2, 8(t2)	! line 986
	fsw	f3, 12(t2)	! line 987
	jal	%zero, beq_cont.22143	! line 980-988
beq_else.22142:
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
beq_cont.22143:
	fiszero	t0, f0	! line 989
	bne	t0, zero, beq_else.22144	! line 989-991
	la	tmp, l.14389
	flw	f1, 0(tmp)	! line 990
	finv	f0, f0	! line 990
	fmul	f0, f1, f0	! line 990
	fsw	f0, 16(t2)	! line 990
	jal	%zero, beq_cont.22145	! line 989-991
beq_else.22144:
beq_cont.22145:
	mv	a0, t2	! line 992
	ret
iter_setup_dirvec_constants.2771:
	lw	t2, 4(a6)	! line 0
	blt	t1, zero, bge_else.22146	! line 998-1011
	slli	t3, t1, 2	! line 999
	add	t3, t2, t3	! line 999
	lw	t3, 0(t3)	! line 999
	lw	t4, 4(t0)	! line 1000-1010
	lw	t5, 0(t0)	! line 409
	lw	t6, 4(t3)	! line 403
	li	t7, 1	! line 1003
	sw	a6, -4(sp)	! line 1003-1008
	sw	t0, -8(sp)	! line 1003-1008
	sw	t2, -12(sp)	! line 1003-1008
	bne	t6, t7, beq_else.22147	! line 1003-1008
	mv	zero, t5	! line 1004
	mv	zero, t3	! line 1004
	sw	t4, -16(sp)	! line 1004
	sw	t1, -20(sp)	! line 1004
	mv	tmp, ra	! line 1004
	mv	a1, t3	! line 1004
	mv	a0, t5	! line 1004
	subi	sp, sp, 24	! line 1004
	sw	ra, 0(sp)	! line 1004
	jal	ra, setup_rect_table.2762	! line 1004
	lw	ra, 0(sp)	! line 1004
	addi	sp, sp, 24	! line 1004
	mv	t0, a0	! line 1004
	lw	t1, -20(sp)	! line 1004
	slli	t2, t1, 2	! line 1004
	lw	t3, -16(sp)	! line 1004
	add	t2, t3, t2	! line 1004
	sw	t0, 0(t2)	! line 1004
	jal	%zero, beq_cont.22148	! line 1003-1008
beq_else.22147:
	li	t7, 2	! line 1005
	bne	t6, t7, beq_else.22149	! line 1005-1008
	mv	zero, t5	! line 1006
	mv	zero, t3	! line 1006
	sw	t4, -16(sp)	! line 1006
	sw	t1, -20(sp)	! line 1006
	mv	tmp, ra	! line 1006
	mv	a1, t3	! line 1006
	mv	a0, t5	! line 1006
	subi	sp, sp, 24	! line 1006
	sw	ra, 0(sp)	! line 1006
	jal	ra, setup_surface_table.2765	! line 1006
	lw	ra, 0(sp)	! line 1006
	addi	sp, sp, 24	! line 1006
	mv	t0, a0	! line 1006
	lw	t1, -20(sp)	! line 1006
	slli	t2, t1, 2	! line 1006
	lw	t3, -16(sp)	! line 1006
	add	t2, t3, t2	! line 1006
	sw	t0, 0(t2)	! line 1006
	jal	%zero, beq_cont.22150	! line 1005-1008
beq_else.22149:
	mv	zero, t5	! line 1008
	mv	zero, t3	! line 1008
	sw	t4, -16(sp)	! line 1008
	sw	t1, -20(sp)	! line 1008
	mv	tmp, ra	! line 1008
	mv	a1, t3	! line 1008
	mv	a0, t5	! line 1008
	subi	sp, sp, 24	! line 1008
	sw	ra, 0(sp)	! line 1008
	jal	ra, setup_second_table.2768	! line 1008
	lw	ra, 0(sp)	! line 1008
	addi	sp, sp, 24	! line 1008
	mv	t0, a0	! line 1008
	lw	t1, -20(sp)	! line 1008
	slli	t2, t1, 2	! line 1008
	lw	t3, -16(sp)	! line 1008
	add	t2, t3, t2	! line 1008
	sw	t0, 0(t2)	! line 1008
beq_cont.22150:
beq_cont.22148:
	li	t0, 1	! line 1010
	subi	t1, t1, 1	! line 1010
	blt	t1, zero, bge_else.22151	! line 998-1011
	slli	t2, t1, 2	! line 999
	lw	t3, -12(sp)	! line 999
	add	t2, t3, t2	! line 999
	lw	t2, 0(t2)	! line 999
	lw	t3, -8(sp)	! line 1000-1010
	lw	t4, 4(t3)	! line 1000-1010
	lw	t5, 0(t3)	! line 409
	lw	t6, 4(t2)	! line 403
	bne	t6, t0, beq_else.22152	! line 1003-1008
	mv	zero, t5	! line 1004
	mv	zero, t2	! line 1004
	sw	t4, -24(sp)	! line 1004
	sw	t1, -28(sp)	! line 1004
	mv	tmp, ra	! line 1004
	mv	a1, t2	! line 1004
	mv	a0, t5	! line 1004
	subi	sp, sp, 32	! line 1004
	sw	ra, 0(sp)	! line 1004
	jal	ra, setup_rect_table.2762	! line 1004
	lw	ra, 0(sp)	! line 1004
	addi	sp, sp, 32	! line 1004
	mv	t0, a0	! line 1004
	lw	t1, -28(sp)	! line 1004
	slli	t2, t1, 2	! line 1004
	lw	t3, -24(sp)	! line 1004
	add	t2, t3, t2	! line 1004
	sw	t0, 0(t2)	! line 1004
	jal	%zero, beq_cont.22153	! line 1003-1008
beq_else.22152:
	li	t0, 2	! line 1005
	bne	t6, t0, beq_else.22154	! line 1005-1008
	mv	zero, t5	! line 1006
	mv	zero, t2	! line 1006
	sw	t4, -24(sp)	! line 1006
	sw	t1, -28(sp)	! line 1006
	mv	tmp, ra	! line 1006
	mv	a1, t2	! line 1006
	mv	a0, t5	! line 1006
	subi	sp, sp, 32	! line 1006
	sw	ra, 0(sp)	! line 1006
	jal	ra, setup_surface_table.2765	! line 1006
	lw	ra, 0(sp)	! line 1006
	addi	sp, sp, 32	! line 1006
	mv	t0, a0	! line 1006
	lw	t1, -28(sp)	! line 1006
	slli	t2, t1, 2	! line 1006
	lw	t3, -24(sp)	! line 1006
	add	t2, t3, t2	! line 1006
	sw	t0, 0(t2)	! line 1006
	jal	%zero, beq_cont.22155	! line 1005-1008
beq_else.22154:
	mv	zero, t5	! line 1008
	mv	zero, t2	! line 1008
	sw	t4, -24(sp)	! line 1008
	sw	t1, -28(sp)	! line 1008
	mv	tmp, ra	! line 1008
	mv	a1, t2	! line 1008
	mv	a0, t5	! line 1008
	subi	sp, sp, 32	! line 1008
	sw	ra, 0(sp)	! line 1008
	jal	ra, setup_second_table.2768	! line 1008
	lw	ra, 0(sp)	! line 1008
	addi	sp, sp, 32	! line 1008
	mv	t0, a0	! line 1008
	lw	t1, -28(sp)	! line 1008
	slli	t2, t1, 2	! line 1008
	lw	t3, -24(sp)	! line 1008
	add	t2, t3, t2	! line 1008
	sw	t0, 0(t2)	! line 1008
beq_cont.22155:
beq_cont.22153:
	subi	t1, t1, 1	! line 1010
	lw	t0, -8(sp)	! line 1010
	mv	zero, t0	! line 1010
	mv	zero, t1	! line 1010
	lw	a6, -4(sp)	! line 1010
	mv	a1, t1	! line 1010
	mv	a0, t0	! line 1010
	lw	tmp, 0(a6)	! line 1010
	jalr	%zero, tmp, 0	! line 1010
bge_else.22151:
	ret
bge_else.22146:
	ret
setup_startp_constants.2776:
	lw	t2, 4(a6)	! line 0
	blt	t1, zero, bge_else.22158	! line 1021-1036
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
	sw	a6, -4(sp)	! line 1028-1034
	sw	t0, -8(sp)	! line 1028-1034
	sw	t1, -12(sp)	! line 1028-1034
	bne	t4, t5, beq_else.22159	! line 1028-1034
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
	jal	%zero, beq_cont.22160	! line 1028-1034
beq_else.22159:
	blt	t5, t4, bge_else.22161	! line 1031-1034
	jal	%zero, bge_cont.22162	! line 1031-1034
bge_else.22161:
	flw	f0, 0(t3)	! line 1032
	flw	f1, 4(t3)	! line 1032
	flw	f2, 8(t3)	! line 1032
	mv	zero, t2	! line 1032
	mv	zero, f0	! line 1032
	mv	zero, f1	! line 1032
	mv	zero, f2	! line 1032
	sw	t3, -16(sp)	! line 1032
	sw	t4, -20(sp)	! line 1032
	mv	tmp, ra	! line 1032
	mv	a0, t2	! line 1032
	fmv	f10, f2	! line 1032
	fmv	f9, f1	! line 1032
	fmv	f8, f0	! line 1032
	subi	sp, sp, 24	! line 1032
	sw	ra, 0(sp)	! line 1032
	jal	ra, quadratic.2699	! line 1032
	lw	ra, 0(sp)	! line 1032
	addi	sp, sp, 24	! line 1032
	fmv	f0, f8	! line 1032
	li	t0, 3	! line 1033
	lw	t1, -20(sp)	! line 1033
	bne	t1, t0, beq_else.22163	! line 1033
	la	tmp, l.14389
	flw	f1, 0(tmp)	! line 1033
	fsub	f0, f0, f1	! line 1033
	jal	%zero, beq_cont.22164	! line 1033
beq_else.22163:
beq_cont.22164:
	lw	t0, -16(sp)	! line 1033
	fsw	f0, 12(t0)	! line 1033
bge_cont.22162:
beq_cont.22160:
	lw	t0, -12(sp)	! line 1035
	subi	t1, t0, 1	! line 1035
	lw	t0, -8(sp)	! line 1035
	mv	zero, t0	! line 1035
	mv	zero, t1	! line 1035
	lw	a6, -4(sp)	! line 1035
	mv	a1, t1	! line 1035
	mv	a0, t0	! line 1035
	lw	tmp, 0(a6)	! line 1035
	jalr	%zero, tmp, 0	! line 1035
bge_else.22158:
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
	bne	t1, t2, beq_else.22166	! line 138
	fabs	f0, f0	! line 1051
	lw	t1, 16(t0)	! line 1051
	flw	f3, 0(t1)	! line 1051
	fless	t1, f0, f3	! line 1051
	bne	t1, zero, beq_else.22167	! line 1051-1055
	li	t1, 0	! line 1055
	jal	%zero, beq_cont.22168	! line 1051-1055
beq_else.22167:
	fabs	f0, f1	! line 1052
	lw	t1, 16(t0)	! line 1052
	flw	f1, 4(t1)	! line 1052
	fless	t1, f0, f1	! line 1052
	bne	t1, zero, beq_else.22169	! line 1052-1054
	li	t1, 0	! line 1054
	jal	%zero, beq_cont.22170	! line 1052-1054
beq_else.22169:
	fabs	f0, f2	! line 1053
	lw	t1, 16(t0)	! line 1053
	flw	f1, 8(t1)	! line 1053
	fless	t1, f0, f1	! line 1053
beq_cont.22170:
beq_cont.22168:
	bne	t1, zero, beq_else.22171	! line 1050-1056
	lw	t0, 24(t0)	! line 1056
	xori	a0, t0, 1	! line 1056
	ret
beq_else.22171:
	lw	t0, 24(t0)	! line 1056
	mv	a0, t0	! line 157
	ret
beq_else.22166:
	bne	t1, t3, beq_else.22172	! line 1080-1083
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
	xori	a0, t0, 1	! line 1062
	ret
beq_else.22172:
	mv	zero, t0	! line 1067
	mv	zero, f0	! line 1067
	mv	zero, f1	! line 1067
	mv	zero, f2	! line 1067
	sw	t0, -4(sp)	! line 1067
	mv	tmp, ra	! line 1067
	mv	a0, t0	! line 1067
	fmv	f10, f2	! line 1067
	fmv	f9, f1	! line 1067
	fmv	f8, f0	! line 1067
	subi	sp, sp, 8	! line 1067
	sw	ra, 0(sp)	! line 1067
	jal	ra, quadratic.2699	! line 1067
	lw	ra, 0(sp)	! line 1067
	addi	sp, sp, 8	! line 1067
	fmv	f0, f8	! line 1067
	lw	t0, -4(sp)	! line 1068-1069
	lw	t1, 4(t0)	! line 1068-1069
	li	t2, 3	! line 1068
	bne	t1, t2, beq_else.22173	! line 1068
	la	tmp, l.14389
	flw	f1, 0(tmp)	! line 1068
	fsub	f0, f0, f1	! line 1068
	jal	%zero, beq_cont.22174	! line 1068
beq_else.22173:
beq_cont.22174:
	lw	t0, 24(t0)	! line 1069
	fisneg	t1, f0	! line 1069
	xor	t0, t0, t1	! line 1069
	xori	a0, t0, 1	! line 1069
	ret
check_all_inside.2801:
	lw	t2, 4(a6)	! line 0
	slli	t3, t0, 2	! line 1088
	add	t3, t1, t3	! line 1088
	lw	t3, 0(t3)	! line 1088
	li	t4, -1	! line 1089
	bne	t3, t4, beq_else.22175	! line 1089-1096
	li	a0, 1	! line 1090
	ret
beq_else.22175:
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
	li	t6, 2	! line 236
	flw	f5, 8(t4)	! line 1076
	fsub	f5, f2, f5	! line 1076
	lw	t4, 4(t3)	! line 1077-1083
	sw	a6, -4(sp)	! line 1092
	fsw	f2, -8(sp)	! line 1092
	fsw	f1, -12(sp)	! line 1092
	fsw	f0, -16(sp)	! line 1092
	sw	t2, -20(sp)	! line 1092
	sw	t1, -24(sp)	! line 1092
	sw	t0, -28(sp)	! line 1092
	bne	t4, t5, beq_else.22176	! line 1092
	fabs	f3, f3	! line 1051
	lw	t4, 16(t3)	! line 1051
	flw	f6, 0(t4)	! line 1051
	fless	t4, f3, f6	! line 1051
	bne	t4, zero, beq_else.22178	! line 1051-1055
	li	t4, 0	! line 1055
	jal	%zero, beq_cont.22179	! line 1051-1055
beq_else.22178:
	fabs	f3, f4	! line 1052
	lw	t4, 16(t3)	! line 1052
	flw	f4, 4(t4)	! line 1052
	fless	t4, f3, f4	! line 1052
	bne	t4, zero, beq_else.22180	! line 1052-1054
	li	t4, 0	! line 1054
	jal	%zero, beq_cont.22181	! line 1052-1054
beq_else.22180:
	fabs	f3, f5	! line 1053
	lw	t4, 16(t3)	! line 1053
	flw	f4, 8(t4)	! line 1053
	fless	t4, f3, f4	! line 1053
beq_cont.22181:
beq_cont.22179:
	bne	t4, zero, beq_else.22182	! line 1050-1056
	lw	t3, 24(t3)	! line 1056
	xori	t0, t3, 1	! line 1056
	jal	%zero, beq_cont.22183	! line 1050-1056
beq_else.22182:
	lw	t3, 24(t3)	! line 1056
	mv	t0, t3	! line 157
beq_cont.22183:
	jal	%zero, beq_cont.22177	! line 1092
beq_else.22176:
	bne	t4, t6, beq_else.22184	! line 1080-1083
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
	jal	%zero, beq_cont.22185	! line 1080-1083
beq_else.22184:
	mv	zero, t3	! line 1067
	mv	zero, f3	! line 1067
	mv	zero, f4	! line 1067
	mv	zero, f5	! line 1067
	sw	t3, -32(sp)	! line 1067
	mv	tmp, ra	! line 1067
	mv	a0, t3	! line 1067
	fmv	f10, f5	! line 1067
	fmv	f9, f4	! line 1067
	fmv	f8, f3	! line 1067
	subi	sp, sp, 40	! line 1067
	sw	ra, 0(sp)	! line 1067
	jal	ra, quadratic.2699	! line 1067
	lw	ra, 0(sp)	! line 1067
	addi	sp, sp, 40	! line 1067
	fmv	f0, f8	! line 1067
	lw	t0, -32(sp)	! line 1068-1069
	lw	t1, 4(t0)	! line 1068-1069
	li	t2, 3	! line 1068
	bne	t1, t2, beq_else.22186	! line 1068
	la	tmp, l.14389
	flw	f1, 0(tmp)	! line 1068
	fsub	f0, f0, f1	! line 1068
	jal	%zero, beq_cont.22187	! line 1068
beq_else.22186:
beq_cont.22187:
	lw	t0, 24(t0)	! line 1069
	fisneg	t1, f0	! line 1069
	xor	t0, t0, t1	! line 1069
	xori	t0, t0, 1	! line 1069
beq_cont.22185:
beq_cont.22177:
	bne	t0, zero, beq_else.22188	! line 1092-1095
	lw	t0, -28(sp)	! line 1095
	addi	t0, t0, 1	! line 1095
	slli	t1, t0, 2	! line 1088
	lw	t2, -24(sp)	! line 1088
	add	t1, t2, t1	! line 1088
	lw	t1, 0(t1)	! line 1088
	li	t3, -1	! line 1089
	bne	t1, t3, beq_else.22189	! line 1089-1096
	li	a0, 1	! line 1090
	ret
beq_else.22189:
	slli	t1, t1, 2	! line 1092
	lw	t3, -20(sp)	! line 1092
	add	t1, t3, t1	! line 1092
	lw	t1, 0(t1)	! line 1092
	mv	zero, t1	! line 1092
	flw	f0, -16(sp)	! line 1092
	mv	zero, f0	! line 1092
	flw	f1, -12(sp)	! line 1092
	mv	zero, f1	! line 1092
	flw	f2, -8(sp)	! line 1092
	mv	zero, f2	! line 1092
	sw	t0, -36(sp)	! line 1092
	mv	tmp, ra	! line 1092
	mv	a0, t1	! line 1092
	fmv	f10, f2	! line 1092
	fmv	f9, f1	! line 1092
	fmv	f8, f0	! line 1092
	subi	sp, sp, 40	! line 1092
	sw	ra, 0(sp)	! line 1092
	jal	ra, is_outside.2796	! line 1092
	lw	ra, 0(sp)	! line 1092
	addi	sp, sp, 40	! line 1092
	mv	t0, a0	! line 1092
	bne	t0, zero, beq_else.22190	! line 1092-1095
	lw	t0, -36(sp)	! line 1095
	addi	t0, t0, 1	! line 1095
	mv	zero, t0	! line 1095
	lw	t1, -24(sp)	! line 1095
	mv	zero, t1	! line 1095
	flw	f0, -16(sp)	! line 1095
	mv	zero, f0	! line 1095
	flw	f1, -12(sp)	! line 1095
	mv	zero, f1	! line 1095
	flw	f2, -8(sp)	! line 1095
	mv	zero, f2	! line 1095
	lw	a6, -4(sp)	! line 1095
	mv	a1, t1	! line 1095
	mv	a0, t0	! line 1095
	fmv	f10, f2	! line 1095
	fmv	f9, f1	! line 1095
	fmv	f8, f0	! line 1095
	lw	tmp, 0(a6)	! line 1095
	jalr	%zero, tmp, 0	! line 1095
beq_else.22190:
	li	a0, 0	! line 1093
	ret
beq_else.22188:
	li	a0, 0	! line 1093
	ret
shadow_check_and_group.2807:
	lw	t2, 36(a6)	! line 0
	lw	t3, 32(a6)	! line 0
	lw	t4, 28(a6)	! line 0
	lw	t5, 24(a6)	! line 0
	lw	t6, 20(a6)	! line 0
	lw	t7, 16(a6)	! line 0
	lw	a0, 12(a6)	! line 0
	lw	a1, 8(a6)	! line 0
	lw	a2, 4(a6)	! line 0
	slli	a3, t0, 2	! line 1106
	add	a3, t1, a3	! line 1106
	lw	a3, 0(a3)	! line 1106
	li	a4, -1	! line 1106
	bne	a3, a4, beq_else.22191	! line 1106-1131
	li	a0, 0	! line 1107
	ret
beq_else.22191:
	slli	a4, a3, 2	! line 857
	add	a4, t6, a4	! line 857
	lw	a4, 0(a4)	! line 857
	flw	f0, 0(a0)	! line 858
	lw	a5, 20(a4)	! line 858
	flw	f1, 0(a5)	! line 858
	fsub	f0, f0, f1	! line 858
	li	a5, 1	! line 859
	flw	f1, 4(a0)	! line 859
	lw	s0, 20(a4)	! line 859
	flw	f2, 4(s0)	! line 859
	fsub	f1, f1, f2	! line 859
	li	s0, 2	! line 860
	flw	f2, 8(a0)	! line 860
	lw	s1, 20(a4)	! line 860
	flw	f3, 8(s1)	! line 860
	fsub	f2, f2, f3	! line 860
	slli	s1, a3, 2	! line 862
	add	a1, a1, s1	! line 862
	lw	a1, 0(a1)	! line 862
	lw	s1, 4(a4)	! line 863-869
	sw	a2, -4(sp)	! line 1110
	sw	a0, -8(sp)	! line 1110
	sw	t7, -12(sp)	! line 1110
	sw	a6, -16(sp)	! line 1110
	sw	t1, -20(sp)	! line 1110
	sw	t0, -24(sp)	! line 1110
	sw	t6, -28(sp)	! line 1110
	sw	a3, -32(sp)	! line 1110
	sw	t5, -36(sp)	! line 1110
	bne	s1, a5, beq_else.22192	! line 1110
	mv	zero, a4	! line 865
	mv	zero, t2	! line 865
	mv	zero, a1	! line 865
	mv	zero, f0	! line 865
	mv	zero, f1	! line 865
	mv	zero, f2	! line 865
	mv	a2, a1	! line 865
	mv	a0, a4	! line 865
	mv	a6, t4	! line 865
	mv	a1, t2	! line 865
	fmv	f10, f2	! line 865
	fmv	f9, f1	! line 865
	fmv	f8, f0	! line 865
	subi	sp, sp, 40	! line 865
	sw	ra, 0(sp)	! line 865
	lw	tmp, 0(a6)	! line 865
	jalr	ra, tmp, 0	! line 865
	lw	ra, 0(sp)	! line 865
	addi	sp, sp, 40	! line 865
	mv	t0, a0	! line 865
	jal	%zero, beq_cont.22193	! line 1110
beq_else.22192:
	bne	s1, s0, beq_else.22194	! line 866-869
	flw	f3, 0(a1)	! line 828
	fisneg	t2, f3	! line 828
	bne	t2, zero, beq_else.22196	! line 828-832
	li	t0, 0	! line 832
	jal	%zero, beq_cont.22197	! line 828-832
beq_else.22196:
	flw	f3, 4(a1)	! line 830
	fmul	f0, f3, f0	! line 830
	flw	f3, 8(a1)	! line 830
	fmul	f1, f3, f1	! line 830
	fadd	f0, f0, f1	! line 830
	flw	f1, 12(a1)	! line 830
	fmul	f1, f1, f2	! line 830
	fadd	f0, f0, f1	! line 830
	fsw	f0, 0(t5)	! line 829-830
	li	t0, 1	! line 831
beq_cont.22197:
	jal	%zero, beq_cont.22195	! line 866-869
beq_else.22194:
	mv	zero, a4	! line 869
	mv	zero, a1	! line 869
	mv	zero, f0	! line 869
	mv	zero, f1	! line 869
	mv	zero, f2	! line 869
	mv	a0, a4	! line 869
	mv	a6, t3	! line 869
	fmv	f10, f2	! line 869
	fmv	f9, f1	! line 869
	fmv	f8, f0	! line 869
	subi	sp, sp, 40	! line 869
	sw	ra, 0(sp)	! line 869
	lw	tmp, 0(a6)	! line 869
	jalr	ra, tmp, 0	! line 869
	lw	ra, 0(sp)	! line 869
	addi	sp, sp, 40	! line 869
	mv	t0, a0	! line 869
beq_cont.22195:
beq_cont.22193:
	lw	t1, -36(sp)	! line 1111
	flw	f0, 0(t1)	! line 1111
	bne	t0, zero, beq_else.22198	! line 1112
	li	t0, 0	! line 1112
	jal	%zero, beq_cont.22199	! line 1112
beq_else.22198:
	la	tmp, l.15239
	flw	f1, 0(tmp)	! line 1112
	fless	t0, f0, f1	! line 1112
beq_cont.22199:
	bne	t0, zero, beq_else.22200	! line 1112-1131
	lw	t0, -32(sp)	! line 1128
	slli	t0, t0, 2	! line 1128
	lw	t1, -28(sp)	! line 1128
	add	t0, t1, t0	! line 1128
	lw	t0, 0(t0)	! line 1128
	lw	t0, 24(t0)	! line 1128
	bne	t0, zero, beq_else.22201	! line 157
	li	a0, 0	! line 1131
	ret
beq_else.22201:
	lw	t0, -24(sp)	! line 1129
	addi	t0, t0, 1	! line 1129
	mv	zero, t0	! line 1129
	lw	t1, -20(sp)	! line 1129
	mv	zero, t1	! line 1129
	lw	a6, -16(sp)	! line 1129
	mv	a1, t1	! line 1129
	mv	a0, t0	! line 1129
	lw	tmp, 0(a6)	! line 1129
	jalr	%zero, tmp, 0	! line 1129
beq_else.22200:
	la	tmp, l.15240
	flw	f1, 0(tmp)	! line 1115
	fadd	f0, f1, f0	! line 1115
	lw	t0, -12(sp)	! line 1116
	flw	f1, 0(t0)	! line 1116
	fmul	f1, f1, f0	! line 1116
	lw	t1, -8(sp)	! line 1116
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
	lw	t1, -20(sp)	! line 1088
	lw	t0, 0(t1)	! line 1088
	li	t2, -1	! line 1089
	bne	t0, t2, beq_else.22202	! line 1119
	li	t0, 1	! line 1090
	jal	%zero, beq_cont.22203	! line 1119
beq_else.22202:
	slli	t0, t0, 2	! line 1092
	lw	t2, -28(sp)	! line 1092
	add	t0, t2, t0	! line 1092
	lw	t0, 0(t0)	! line 1092
	mv	zero, t0	! line 1092
	mv	zero, f1	! line 1092
	mv	zero, f2	! line 1092
	mv	zero, f0	! line 1092
	fsw	f0, -40(sp)	! line 1092
	fsw	f2, -44(sp)	! line 1092
	fsw	f1, -48(sp)	! line 1092
	mv	tmp, ra	! line 1092
	mv	a0, t0	! line 1092
	fmv	f10, f0	! line 1092
	fmv	f9, f2	! line 1092
	fmv	f8, f1	! line 1092
	subi	sp, sp, 56	! line 1092
	sw	ra, 0(sp)	! line 1092
	jal	ra, is_outside.2796	! line 1092
	lw	ra, 0(sp)	! line 1092
	addi	sp, sp, 56	! line 1092
	mv	t0, a0	! line 1092
	bne	t0, zero, beq_else.22204	! line 1092-1095
	li	t0, 1	! line 1095
	mv	zero, t0	! line 1095
	lw	t1, -20(sp)	! line 1095
	mv	zero, t1	! line 1095
	flw	f0, -48(sp)	! line 1095
	mv	zero, f0	! line 1095
	flw	f1, -44(sp)	! line 1095
	mv	zero, f1	! line 1095
	flw	f2, -40(sp)	! line 1095
	mv	zero, f2	! line 1095
	lw	a6, -4(sp)	! line 1095
	mv	a1, t1	! line 1095
	mv	a0, t0	! line 1095
	fmv	f10, f2	! line 1095
	fmv	f9, f1	! line 1095
	fmv	f8, f0	! line 1095
	subi	sp, sp, 56	! line 1095
	sw	ra, 0(sp)	! line 1095
	lw	tmp, 0(a6)	! line 1095
	jalr	ra, tmp, 0	! line 1095
	lw	ra, 0(sp)	! line 1095
	addi	sp, sp, 56	! line 1095
	mv	t0, a0	! line 1095
	jal	%zero, beq_cont.22205	! line 1092-1095
beq_else.22204:
	li	t0, 0	! line 1093
beq_cont.22205:
beq_cont.22203:
	bne	t0, zero, beq_else.22206	! line 1119-1122
	lw	t0, -24(sp)	! line 1122
	addi	t0, t0, 1	! line 1122
	mv	zero, t0	! line 1122
	lw	t1, -20(sp)	! line 1122
	mv	zero, t1	! line 1122
	lw	a6, -16(sp)	! line 1122
	mv	a1, t1	! line 1122
	mv	a0, t0	! line 1122
	lw	tmp, 0(a6)	! line 1122
	jalr	%zero, tmp, 0	! line 1122
beq_else.22206:
	li	a0, 1	! line 1120
	ret
shadow_check_one_or_group.2810:
	lw	t2, 8(a6)	! line 0
	lw	t3, 4(a6)	! line 0
	slli	t4, t0, 2	! line 1136
	add	t4, t1, t4	! line 1136
	lw	t4, 0(t4)	! line 1136
	li	t5, -1	! line 1137
	bne	t4, t5, beq_else.22207	! line 1137-1146
	li	a0, 0	! line 1138
	ret
beq_else.22207:
	slli	t4, t4, 2	! line 1140
	add	t4, t3, t4	! line 1140
	lw	t4, 0(t4)	! line 1140
	mv	zero, t4	! line 1141
	sw	a6, -4(sp)	! line 1141
	sw	t2, -8(sp)	! line 1141
	sw	t3, -12(sp)	! line 1141
	sw	t1, -16(sp)	! line 1141
	sw	t0, -20(sp)	! line 1141
	mv	a1, t4	! line 1141
	mv	a0, zero	! line 1141
	mv	a6, t2	! line 1141
	subi	sp, sp, 24	! line 1141
	sw	ra, 0(sp)	! line 1141
	lw	tmp, 0(a6)	! line 1141
	jalr	ra, tmp, 0	! line 1141
	lw	ra, 0(sp)	! line 1141
	addi	sp, sp, 24	! line 1141
	mv	t0, a0	! line 1141
	bne	t0, zero, beq_else.22208	! line 1142-1145
	lw	t0, -20(sp)	! line 1145
	addi	t0, t0, 1	! line 1145
	slli	t1, t0, 2	! line 1136
	lw	t2, -16(sp)	! line 1136
	add	t1, t2, t1	! line 1136
	lw	t1, 0(t1)	! line 1136
	li	t3, -1	! line 1137
	bne	t1, t3, beq_else.22209	! line 1137-1146
	li	a0, 0	! line 1138
	ret
beq_else.22209:
	slli	t1, t1, 2	! line 1140
	lw	t3, -12(sp)	! line 1140
	add	t1, t3, t1	! line 1140
	lw	t1, 0(t1)	! line 1140
	mv	zero, t1	! line 1141
	lw	a6, -8(sp)	! line 1141
	sw	t0, -24(sp)	! line 1141
	mv	a1, t1	! line 1141
	mv	a0, zero	! line 1141
	subi	sp, sp, 32	! line 1141
	sw	ra, 0(sp)	! line 1141
	lw	tmp, 0(a6)	! line 1141
	jalr	ra, tmp, 0	! line 1141
	lw	ra, 0(sp)	! line 1141
	addi	sp, sp, 32	! line 1141
	mv	t0, a0	! line 1141
	bne	t0, zero, beq_else.22210	! line 1142-1145
	lw	t0, -24(sp)	! line 1145
	addi	t0, t0, 1	! line 1145
	slli	t1, t0, 2	! line 1136
	lw	t2, -16(sp)	! line 1136
	add	t1, t2, t1	! line 1136
	lw	t1, 0(t1)	! line 1136
	li	t3, -1	! line 1137
	bne	t1, t3, beq_else.22211	! line 1137-1146
	li	a0, 0	! line 1138
	ret
beq_else.22211:
	slli	t1, t1, 2	! line 1140
	lw	t3, -12(sp)	! line 1140
	add	t1, t3, t1	! line 1140
	lw	t1, 0(t1)	! line 1140
	mv	zero, t1	! line 1141
	lw	a6, -8(sp)	! line 1141
	sw	t0, -28(sp)	! line 1141
	mv	a1, t1	! line 1141
	mv	a0, zero	! line 1141
	subi	sp, sp, 32	! line 1141
	sw	ra, 0(sp)	! line 1141
	lw	tmp, 0(a6)	! line 1141
	jalr	ra, tmp, 0	! line 1141
	lw	ra, 0(sp)	! line 1141
	addi	sp, sp, 32	! line 1141
	mv	t0, a0	! line 1141
	bne	t0, zero, beq_else.22212	! line 1142-1145
	lw	t0, -28(sp)	! line 1145
	addi	t0, t0, 1	! line 1145
	slli	t1, t0, 2	! line 1136
	lw	t2, -16(sp)	! line 1136
	add	t1, t2, t1	! line 1136
	lw	t1, 0(t1)	! line 1136
	li	t3, -1	! line 1137
	bne	t1, t3, beq_else.22213	! line 1137-1146
	li	a0, 0	! line 1138
	ret
beq_else.22213:
	slli	t1, t1, 2	! line 1140
	lw	t3, -12(sp)	! line 1140
	add	t1, t3, t1	! line 1140
	lw	t1, 0(t1)	! line 1140
	mv	zero, t1	! line 1141
	lw	a6, -8(sp)	! line 1141
	sw	t0, -32(sp)	! line 1141
	mv	a1, t1	! line 1141
	mv	a0, zero	! line 1141
	subi	sp, sp, 40	! line 1141
	sw	ra, 0(sp)	! line 1141
	lw	tmp, 0(a6)	! line 1141
	jalr	ra, tmp, 0	! line 1141
	lw	ra, 0(sp)	! line 1141
	addi	sp, sp, 40	! line 1141
	mv	t0, a0	! line 1141
	bne	t0, zero, beq_else.22214	! line 1142-1145
	lw	t0, -32(sp)	! line 1145
	addi	t0, t0, 1	! line 1145
	mv	zero, t0	! line 1145
	lw	t1, -16(sp)	! line 1145
	mv	zero, t1	! line 1145
	lw	a6, -4(sp)	! line 1145
	mv	a1, t1	! line 1145
	mv	a0, t0	! line 1145
	lw	tmp, 0(a6)	! line 1145
	jalr	%zero, tmp, 0	! line 1145
beq_else.22214:
	li	a0, 1	! line 1143
	ret
beq_else.22212:
	li	a0, 1	! line 1143
	ret
beq_else.22210:
	li	a0, 1	! line 1143
	ret
beq_else.22208:
	li	a0, 1	! line 1143
	ret
shadow_check_one_or_matrix.2813:
	lw	t2, 40(a6)	! line 0
	lw	t3, 36(a6)	! line 0
	lw	t4, 32(a6)	! line 0
	lw	t5, 28(a6)	! line 0
	lw	t6, 24(a6)	! line 0
	lw	t7, 20(a6)	! line 0
	lw	a0, 16(a6)	! line 0
	lw	a1, 12(a6)	! line 0
	lw	a2, 8(a6)	! line 0
	lw	a3, 4(a6)	! line 0
	slli	a4, t0, 2	! line 1151
	add	a4, t1, a4	! line 1151
	lw	a4, 0(a4)	! line 1151
	lw	a5, 0(a4)	! line 1152
	li	s0, -1	! line 1153
	bne	a5, s0, beq_else.22215	! line 1153-1176
	li	a0, 0	! line 1154
	ret
beq_else.22215:
	li	s0, 99	! line 1157
	sw	t6, -4(sp)	! line 1157-1169
	sw	t7, -8(sp)	! line 1157-1169
	sw	a3, -12(sp)	! line 1157-1169
	sw	a4, -16(sp)	! line 1157-1169
	sw	a6, -20(sp)	! line 1157-1169
	sw	t1, -24(sp)	! line 1157-1169
	sw	t0, -28(sp)	! line 1157-1169
	bne	a5, s0, beq_else.22216	! line 1157-1169
	li	t0, 1	! line 1158
	jal	%zero, beq_cont.22217	! line 1157-1169
beq_else.22216:
	slli	s0, a5, 2	! line 857
	add	a0, a0, s0	! line 857
	lw	a0, 0(a0)	! line 857
	flw	f0, 0(a1)	! line 858
	lw	s0, 20(a0)	! line 858
	flw	f1, 0(s0)	! line 858
	fsub	f0, f0, f1	! line 858
	li	s0, 1	! line 859
	flw	f1, 4(a1)	! line 859
	lw	s1, 20(a0)	! line 859
	flw	f2, 4(s1)	! line 859
	fsub	f1, f1, f2	! line 859
	li	s1, 2	! line 860
	flw	f2, 8(a1)	! line 860
	lw	a1, 20(a0)	! line 860
	flw	f3, 8(a1)	! line 860
	fsub	f2, f2, f3	! line 860
	slli	a1, a5, 2	! line 862
	add	a1, a2, a1	! line 862
	lw	a1, 0(a1)	! line 862
	lw	a2, 4(a0)	! line 863-869
	sw	t5, -32(sp)	! line 1160
	bne	a2, s0, beq_else.22218	! line 1160
	mv	zero, a0	! line 865
	mv	zero, t2	! line 865
	mv	zero, a1	! line 865
	mv	zero, f0	! line 865
	mv	zero, f1	! line 865
	mv	zero, f2	! line 865
	mv	a2, a1	! line 865
	mv	a6, t4	! line 865
	mv	a1, t2	! line 865
	fmv	f10, f2	! line 865
	fmv	f9, f1	! line 865
	fmv	f8, f0	! line 865
	subi	sp, sp, 40	! line 865
	sw	ra, 0(sp)	! line 865
	lw	tmp, 0(a6)	! line 865
	jalr	ra, tmp, 0	! line 865
	lw	ra, 0(sp)	! line 865
	addi	sp, sp, 40	! line 865
	mv	t0, a0	! line 865
	jal	%zero, beq_cont.22219	! line 1160
beq_else.22218:
	bne	a2, s1, beq_else.22220	! line 866-869
	flw	f3, 0(a1)	! line 828
	fisneg	t2, f3	! line 828
	bne	t2, zero, beq_else.22222	! line 828-832
	li	t0, 0	! line 832
	jal	%zero, beq_cont.22223	! line 828-832
beq_else.22222:
	flw	f3, 4(a1)	! line 830
	fmul	f0, f3, f0	! line 830
	flw	f3, 8(a1)	! line 830
	fmul	f1, f3, f1	! line 830
	fadd	f0, f0, f1	! line 830
	flw	f1, 12(a1)	! line 830
	fmul	f1, f1, f2	! line 830
	fadd	f0, f0, f1	! line 830
	fsw	f0, 0(t5)	! line 829-830
	li	t0, 1	! line 831
beq_cont.22223:
	jal	%zero, beq_cont.22221	! line 866-869
beq_else.22220:
	mv	zero, a0	! line 869
	mv	zero, a1	! line 869
	mv	zero, f0	! line 869
	mv	zero, f1	! line 869
	mv	zero, f2	! line 869
	mv	a6, t3	! line 869
	fmv	f10, f2	! line 869
	fmv	f9, f1	! line 869
	fmv	f8, f0	! line 869
	subi	sp, sp, 40	! line 869
	sw	ra, 0(sp)	! line 869
	lw	tmp, 0(a6)	! line 869
	jalr	ra, tmp, 0	! line 869
	lw	ra, 0(sp)	! line 869
	addi	sp, sp, 40	! line 869
	mv	t0, a0	! line 869
beq_cont.22221:
beq_cont.22219:
	bne	t0, zero, beq_else.22224	! line 1163-1169
	li	t0, 0	! line 1169
	jal	%zero, beq_cont.22225	! line 1163-1169
beq_else.22224:
	lw	t0, -32(sp)	! line 1164
	flw	f0, 0(t0)	! line 1164
	la	tmp, l.15308
	flw	f1, 0(tmp)	! line 1164
	fless	t0, f0, f1	! line 1164
	bne	t0, zero, beq_else.22226	! line 1164-1168
	li	t0, 0	! line 1168
	jal	%zero, beq_cont.22227	! line 1164-1168
beq_else.22226:
	lw	t0, -16(sp)	! line 1136
	lw	t1, 4(t0)	! line 1136
	li	t2, -1	! line 1137
	bne	t1, t2, beq_else.22228	! line 1165
	li	t0, 0	! line 1138
	jal	%zero, beq_cont.22229	! line 1165
beq_else.22228:
	slli	t1, t1, 2	! line 1140
	lw	t2, -12(sp)	! line 1140
	add	t1, t2, t1	! line 1140
	lw	t1, 0(t1)	! line 1140
	mv	zero, t1	! line 1141
	lw	a6, -8(sp)	! line 1141
	mv	a1, t1	! line 1141
	mv	a0, zero	! line 1141
	subi	sp, sp, 40	! line 1141
	sw	ra, 0(sp)	! line 1141
	lw	tmp, 0(a6)	! line 1141
	jalr	ra, tmp, 0	! line 1141
	lw	ra, 0(sp)	! line 1141
	addi	sp, sp, 40	! line 1141
	mv	t0, a0	! line 1141
	bne	t0, zero, beq_else.22230	! line 1142-1145
	lw	t0, -16(sp)	! line 1136
	lw	t1, 8(t0)	! line 1136
	li	t2, -1	! line 1137
	bne	t1, t2, beq_else.22232	! line 1137-1146
	li	t0, 0	! line 1138
	jal	%zero, beq_cont.22233	! line 1137-1146
beq_else.22232:
	slli	t1, t1, 2	! line 1140
	lw	t2, -12(sp)	! line 1140
	add	t1, t2, t1	! line 1140
	lw	t1, 0(t1)	! line 1140
	mv	zero, t1	! line 1141
	lw	a6, -8(sp)	! line 1141
	mv	a1, t1	! line 1141
	mv	a0, zero	! line 1141
	subi	sp, sp, 40	! line 1141
	sw	ra, 0(sp)	! line 1141
	lw	tmp, 0(a6)	! line 1141
	jalr	ra, tmp, 0	! line 1141
	lw	ra, 0(sp)	! line 1141
	addi	sp, sp, 40	! line 1141
	mv	t0, a0	! line 1141
	bne	t0, zero, beq_else.22234	! line 1142-1145
	lw	t0, -16(sp)	! line 1136
	lw	t1, 12(t0)	! line 1136
	li	t2, -1	! line 1137
	bne	t1, t2, beq_else.22236	! line 1137-1146
	li	t0, 0	! line 1138
	jal	%zero, beq_cont.22237	! line 1137-1146
beq_else.22236:
	slli	t1, t1, 2	! line 1140
	lw	t2, -12(sp)	! line 1140
	add	t1, t2, t1	! line 1140
	lw	t1, 0(t1)	! line 1140
	mv	zero, t1	! line 1141
	lw	a6, -8(sp)	! line 1141
	mv	a1, t1	! line 1141
	mv	a0, zero	! line 1141
	subi	sp, sp, 40	! line 1141
	sw	ra, 0(sp)	! line 1141
	lw	tmp, 0(a6)	! line 1141
	jalr	ra, tmp, 0	! line 1141
	lw	ra, 0(sp)	! line 1141
	addi	sp, sp, 40	! line 1141
	mv	t0, a0	! line 1141
	bne	t0, zero, beq_else.22238	! line 1142-1145
	li	t0, 4	! line 1145
	mv	zero, t0	! line 1145
	lw	t1, -16(sp)	! line 1145
	mv	zero, t1	! line 1145
	lw	a6, -4(sp)	! line 1145
	mv	a1, t1	! line 1145
	mv	a0, t0	! line 1145
	subi	sp, sp, 40	! line 1145
	sw	ra, 0(sp)	! line 1145
	lw	tmp, 0(a6)	! line 1145
	jalr	ra, tmp, 0	! line 1145
	lw	ra, 0(sp)	! line 1145
	addi	sp, sp, 40	! line 1145
	mv	t0, a0	! line 1145
	jal	%zero, beq_cont.22239	! line 1142-1145
beq_else.22238:
	li	t0, 1	! line 1143
beq_cont.22239:
beq_cont.22237:
	jal	%zero, beq_cont.22235	! line 1142-1145
beq_else.22234:
	li	t0, 1	! line 1143
beq_cont.22235:
beq_cont.22233:
	jal	%zero, beq_cont.22231	! line 1142-1145
beq_else.22230:
	li	t0, 1	! line 1143
beq_cont.22231:
beq_cont.22229:
	bne	t0, zero, beq_else.22240	! line 1165-1167
	li	t0, 0	! line 1167
	jal	%zero, beq_cont.22241	! line 1165-1167
beq_else.22240:
	li	t0, 1	! line 1166
beq_cont.22241:
beq_cont.22227:
beq_cont.22225:
beq_cont.22217:
	bne	t0, zero, beq_else.22242	! line 1156-1176
	lw	t0, -28(sp)	! line 1176
	addi	t0, t0, 1	! line 1176
	mv	zero, t0	! line 1176
	lw	t1, -24(sp)	! line 1176
	mv	zero, t1	! line 1176
	lw	a6, -20(sp)	! line 1176
	mv	a1, t1	! line 1176
	mv	a0, t0	! line 1176
	lw	tmp, 0(a6)	! line 1176
	jalr	%zero, tmp, 0	! line 1176
beq_else.22242:
	lw	t0, -16(sp)	! line 1136
	lw	t1, 4(t0)	! line 1136
	li	t2, -1	! line 1137
	bne	t1, t2, beq_else.22243	! line 1171
	li	t0, 0	! line 1138
	jal	%zero, beq_cont.22244	! line 1171
beq_else.22243:
	slli	t1, t1, 2	! line 1140
	lw	t2, -12(sp)	! line 1140
	add	t1, t2, t1	! line 1140
	lw	t1, 0(t1)	! line 1140
	mv	zero, t1	! line 1141
	lw	a6, -8(sp)	! line 1141
	mv	a1, t1	! line 1141
	mv	a0, zero	! line 1141
	subi	sp, sp, 40	! line 1141
	sw	ra, 0(sp)	! line 1141
	lw	tmp, 0(a6)	! line 1141
	jalr	ra, tmp, 0	! line 1141
	lw	ra, 0(sp)	! line 1141
	addi	sp, sp, 40	! line 1141
	mv	t0, a0	! line 1141
	bne	t0, zero, beq_else.22245	! line 1142-1145
	lw	t0, -16(sp)	! line 1136
	lw	t1, 8(t0)	! line 1136
	li	t2, -1	! line 1137
	bne	t1, t2, beq_else.22247	! line 1137-1146
	li	t0, 0	! line 1138
	jal	%zero, beq_cont.22248	! line 1137-1146
beq_else.22247:
	slli	t1, t1, 2	! line 1140
	lw	t2, -12(sp)	! line 1140
	add	t1, t2, t1	! line 1140
	lw	t1, 0(t1)	! line 1140
	mv	zero, t1	! line 1141
	lw	a6, -8(sp)	! line 1141
	mv	a1, t1	! line 1141
	mv	a0, zero	! line 1141
	subi	sp, sp, 40	! line 1141
	sw	ra, 0(sp)	! line 1141
	lw	tmp, 0(a6)	! line 1141
	jalr	ra, tmp, 0	! line 1141
	lw	ra, 0(sp)	! line 1141
	addi	sp, sp, 40	! line 1141
	mv	t0, a0	! line 1141
	bne	t0, zero, beq_else.22249	! line 1142-1145
	lw	t0, -16(sp)	! line 1136
	lw	t1, 12(t0)	! line 1136
	li	t2, -1	! line 1137
	bne	t1, t2, beq_else.22251	! line 1137-1146
	li	t0, 0	! line 1138
	jal	%zero, beq_cont.22252	! line 1137-1146
beq_else.22251:
	slli	t1, t1, 2	! line 1140
	lw	t2, -12(sp)	! line 1140
	add	t1, t2, t1	! line 1140
	lw	t1, 0(t1)	! line 1140
	mv	zero, t1	! line 1141
	lw	a6, -8(sp)	! line 1141
	mv	a1, t1	! line 1141
	mv	a0, zero	! line 1141
	subi	sp, sp, 40	! line 1141
	sw	ra, 0(sp)	! line 1141
	lw	tmp, 0(a6)	! line 1141
	jalr	ra, tmp, 0	! line 1141
	lw	ra, 0(sp)	! line 1141
	addi	sp, sp, 40	! line 1141
	mv	t0, a0	! line 1141
	bne	t0, zero, beq_else.22253	! line 1142-1145
	li	t0, 4	! line 1145
	mv	zero, t0	! line 1145
	lw	t1, -16(sp)	! line 1145
	mv	zero, t1	! line 1145
	lw	a6, -4(sp)	! line 1145
	mv	a1, t1	! line 1145
	mv	a0, t0	! line 1145
	subi	sp, sp, 40	! line 1145
	sw	ra, 0(sp)	! line 1145
	lw	tmp, 0(a6)	! line 1145
	jalr	ra, tmp, 0	! line 1145
	lw	ra, 0(sp)	! line 1145
	addi	sp, sp, 40	! line 1145
	mv	t0, a0	! line 1145
	jal	%zero, beq_cont.22254	! line 1142-1145
beq_else.22253:
	li	t0, 1	! line 1143
beq_cont.22254:
beq_cont.22252:
	jal	%zero, beq_cont.22250	! line 1142-1145
beq_else.22249:
	li	t0, 1	! line 1143
beq_cont.22250:
beq_cont.22248:
	jal	%zero, beq_cont.22246	! line 1142-1145
beq_else.22245:
	li	t0, 1	! line 1143
beq_cont.22246:
beq_cont.22244:
	bne	t0, zero, beq_else.22255	! line 1171-1174
	lw	t0, -28(sp)	! line 1174
	addi	t0, t0, 1	! line 1174
	mv	zero, t0	! line 1174
	lw	t1, -24(sp)	! line 1174
	mv	zero, t1	! line 1174
	lw	a6, -20(sp)	! line 1174
	mv	a1, t1	! line 1174
	mv	a0, t0	! line 1174
	lw	tmp, 0(a6)	! line 1174
	jalr	%zero, tmp, 0	! line 1174
beq_else.22255:
	li	a0, 1	! line 1172
	ret
solve_each_element.2816:
	lw	t3, 44(a6)	! line 0
	lw	t4, 40(a6)	! line 0
	lw	t5, 36(a6)	! line 0
	lw	t6, 32(a6)	! line 0
	lw	t7, 28(a6)	! line 0
	lw	a0, 24(a6)	! line 0
	lw	a1, 20(a6)	! line 0
	lw	a2, 16(a6)	! line 0
	lw	a3, 12(a6)	! line 0
	lw	a4, 8(a6)	! line 0
	lw	a5, 4(a6)	! line 0
	slli	s0, t0, 2	! line 1185
	add	s0, t1, s0	! line 1185
	lw	s0, 0(s0)	! line 1185
	li	s1, -1	! line 1186
	bne	s0, s1, beq_else.22256	! line 1186-1221
	ret
beq_else.22256:
	slli	s1, s0, 2	! line 778
	add	s1, a1, s1	! line 778
	lw	s1, 0(s1)	! line 778
	flw	f0, 0(t4)	! line 780
	lw	s2, 20(s1)	! line 780
	flw	f1, 0(s2)	! line 780
	fsub	f0, f0, f1	! line 780
	li	s2, 1	! line 781
	flw	f1, 4(t4)	! line 781
	lw	s3, 20(s1)	! line 781
	flw	f2, 4(s3)	! line 781
	fsub	f1, f1, f2	! line 781
	li	s3, 2	! line 782
	flw	f2, 8(t4)	! line 782
	lw	s4, 20(s1)	! line 782
	flw	f3, 8(s4)	! line 782
	fsub	f2, f2, f3	! line 782
	lw	s4, 4(s1)	! line 783-787
	sw	a2, -4(sp)	! line 1188
	sw	a4, -8(sp)	! line 1188
	sw	a3, -12(sp)	! line 1188
	sw	a5, -16(sp)	! line 1188
	sw	t4, -20(sp)	! line 1188
	sw	t3, -24(sp)	! line 1188
	sw	a0, -28(sp)	! line 1188
	sw	a6, -32(sp)	! line 1188
	sw	t2, -36(sp)	! line 1188
	sw	t1, -40(sp)	! line 1188
	sw	t0, -44(sp)	! line 1188
	sw	a1, -48(sp)	! line 1188
	sw	s0, -52(sp)	! line 1188
	bne	s4, s2, beq_else.22258	! line 1188
	mv	zero, s1	! line 693
	mv	zero, t2	! line 693
	mv	zero, f0	! line 693
	mv	zero, f1	! line 693
	mv	zero, f2	! line 693
	mv	zero, s2	! line 693
	mv	zero, s3	! line 693
	sw	t7, -56(sp)	! line 693
	fsw	f0, -60(sp)	! line 693
	fsw	f2, -64(sp)	! line 693
	fsw	f1, -68(sp)	! line 693
	sw	s1, -72(sp)	! line 693
	mv	a4, s3	! line 693
	mv	a3, s2	! line 693
	mv	a2, zero	! line 693
	mv	a1, t2	! line 693
	mv	a0, s1	! line 693
	mv	a6, t7	! line 693
	fmv	f10, f2	! line 693
	fmv	f9, f1	! line 693
	fmv	f8, f0	! line 693
	subi	sp, sp, 80	! line 693
	sw	ra, 0(sp)	! line 693
	lw	tmp, 0(a6)	! line 693
	jalr	ra, tmp, 0	! line 693
	lw	ra, 0(sp)	! line 693
	addi	sp, sp, 80	! line 693
	mv	t0, a0	! line 693
	bne	t0, zero, beq_else.22260	! line 693-696
	li	t2, 1	! line 694
	li	t3, 2	! line 694
	lw	t0, -72(sp)	! line 694
	mv	zero, t0	! line 694
	lw	t1, -36(sp)	! line 694
	mv	zero, t1	! line 694
	flw	f0, -68(sp)	! line 694
	mv	zero, f0	! line 694
	flw	f1, -64(sp)	! line 694
	mv	zero, f1	! line 694
	flw	f2, -60(sp)	! line 694
	mv	zero, f2	! line 694
	mv	zero, t2	! line 694
	mv	zero, t3	! line 694
	lw	a6, -56(sp)	! line 694
	mv	a4, zero	! line 694
	mv	a3, t3	! line 694
	mv	a2, t2	! line 694
	mv	a1, t1	! line 694
	mv	a0, t0	! line 694
	fmv	f10, f2	! line 694
	fmv	f9, f1	! line 694
	fmv	f8, f0	! line 694
	subi	sp, sp, 80	! line 694
	sw	ra, 0(sp)	! line 694
	lw	tmp, 0(a6)	! line 694
	jalr	ra, tmp, 0	! line 694
	lw	ra, 0(sp)	! line 694
	addi	sp, sp, 80	! line 694
	mv	t0, a0	! line 694
	bne	t0, zero, beq_else.22262	! line 694-696
	li	t2, 2	! line 695
	li	t4, 1	! line 695
	lw	t0, -72(sp)	! line 695
	mv	zero, t0	! line 695
	lw	t1, -36(sp)	! line 695
	mv	zero, t1	! line 695
	flw	f0, -64(sp)	! line 695
	mv	zero, f0	! line 695
	flw	f1, -60(sp)	! line 695
	mv	zero, f1	! line 695
	flw	f2, -68(sp)	! line 695
	mv	zero, f2	! line 695
	mv	zero, t2	! line 695
	mv	zero, t4	! line 695
	lw	a6, -56(sp)	! line 695
	mv	a4, t4	! line 695
	mv	a3, zero	! line 695
	mv	a2, t2	! line 695
	mv	a1, t1	! line 695
	mv	a0, t0	! line 695
	fmv	f10, f2	! line 695
	fmv	f9, f1	! line 695
	fmv	f8, f0	! line 695
	subi	sp, sp, 80	! line 695
	sw	ra, 0(sp)	! line 695
	lw	tmp, 0(a6)	! line 695
	jalr	ra, tmp, 0	! line 695
	lw	ra, 0(sp)	! line 695
	addi	sp, sp, 80	! line 695
	mv	t0, a0	! line 695
	bne	t0, zero, beq_else.22264	! line 695-696
	li	t0, 0	! line 696
	jal	%zero, beq_cont.22265	! line 695-696
beq_else.22264:
	li	t0, 3	! line 695
beq_cont.22265:
	jal	%zero, beq_cont.22263	! line 694-696
beq_else.22262:
	li	t0, 2	! line 694
beq_cont.22263:
	jal	%zero, beq_cont.22261	! line 693-696
beq_else.22260:
	li	t0, 1	! line 693
beq_cont.22261:
	jal	%zero, beq_cont.22259	! line 1188
beq_else.22258:
	bne	s4, s3, beq_else.22266	! line 786-787
	mv	zero, s1	! line 786
	mv	zero, t2	! line 786
	mv	zero, f0	! line 786
	mv	zero, f1	! line 786
	mv	zero, f2	! line 786
	mv	a1, t2	! line 786
	mv	a0, s1	! line 786
	mv	a6, t5	! line 786
	fmv	f10, f2	! line 786
	fmv	f9, f1	! line 786
	fmv	f8, f0	! line 786
	subi	sp, sp, 80	! line 786
	sw	ra, 0(sp)	! line 786
	lw	tmp, 0(a6)	! line 786
	jalr	ra, tmp, 0	! line 786
	lw	ra, 0(sp)	! line 786
	addi	sp, sp, 80	! line 786
	mv	t0, a0	! line 786
	jal	%zero, beq_cont.22267	! line 786-787
beq_else.22266:
	mv	zero, s1	! line 787
	mv	zero, t2	! line 787
	mv	zero, f0	! line 787
	mv	zero, f1	! line 787
	mv	zero, f2	! line 787
	mv	a1, t2	! line 787
	mv	a0, s1	! line 787
	mv	a6, t6	! line 787
	fmv	f10, f2	! line 787
	fmv	f9, f1	! line 787
	fmv	f8, f0	! line 787
	subi	sp, sp, 80	! line 787
	sw	ra, 0(sp)	! line 787
	lw	tmp, 0(a6)	! line 787
	jalr	ra, tmp, 0	! line 787
	lw	ra, 0(sp)	! line 787
	addi	sp, sp, 80	! line 787
	mv	t0, a0	! line 787
beq_cont.22267:
beq_cont.22259:
	bne	t0, zero, beq_else.22268	! line 1189-1219
	lw	t0, -52(sp)	! line 1217
	slli	t0, t0, 2	! line 1217
	lw	t1, -48(sp)	! line 1217
	add	t0, t1, t0	! line 1217
	lw	t0, 0(t0)	! line 1217
	lw	t0, 24(t0)	! line 1217
	bne	t0, zero, beq_else.22269	! line 157
	ret
beq_else.22269:
	lw	t0, -44(sp)	! line 1218
	addi	t0, t0, 1	! line 1218
	mv	zero, t0	! line 1218
	lw	t1, -40(sp)	! line 1218
	mv	zero, t1	! line 1218
	lw	t2, -36(sp)	! line 1218
	mv	zero, t2	! line 1218
	lw	a6, -32(sp)	! line 1218
	mv	a2, t2	! line 1218
	mv	a1, t1	! line 1218
	mv	a0, t0	! line 1218
	lw	tmp, 0(a6)	! line 1218
	jalr	%zero, tmp, 0	! line 1218
beq_else.22268:
	lw	t1, -28(sp)	! line 1193
	flw	f0, 0(t1)	! line 1193
	la	tmp, l.14330
	flw	f1, 0(tmp)	! line 1195
	fless	t1, f1, f0	! line 1195
	bne	t1, zero, beq_else.22271	! line 1195-1212
	jal	%zero, beq_cont.22272	! line 1195-1212
beq_else.22271:
	lw	t1, -24(sp)	! line 1196
	flw	f1, 0(t1)	! line 1196
	fless	t2, f0, f1	! line 1196
	bne	t2, zero, beq_else.22273	! line 1196-1211
	jal	%zero, beq_cont.22274	! line 1196-1211
beq_else.22273:
	la	tmp, l.15240
	flw	f1, 0(tmp)	! line 1198
	fadd	f0, f1, f0	! line 1198
	lw	t2, -36(sp)	! line 1199
	flw	f1, 0(t2)	! line 1199
	fmul	f1, f1, f0	! line 1199
	lw	t3, -20(sp)	! line 1199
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
	lw	t3, -40(sp)	! line 1088
	lw	t4, 0(t3)	! line 1088
	li	t5, -1	! line 1089
	sw	t0, -76(sp)	! line 1202
	fsw	f3, -80(sp)	! line 1202
	fsw	f2, -84(sp)	! line 1202
	fsw	f1, -88(sp)	! line 1202
	fsw	f0, -92(sp)	! line 1202
	bne	t4, t5, beq_else.22275	! line 1202
	li	t0, 1	! line 1090
	jal	%zero, beq_cont.22276	! line 1202
beq_else.22275:
	slli	t4, t4, 2	! line 1092
	lw	t5, -48(sp)	! line 1092
	add	t4, t5, t4	! line 1092
	lw	t4, 0(t4)	! line 1092
	mv	zero, t4	! line 1092
	mv	zero, f1	! line 1092
	mv	zero, f2	! line 1092
	mv	zero, f3	! line 1092
	mv	tmp, ra	! line 1092
	mv	a0, t4	! line 1092
	fmv	f10, f3	! line 1092
	fmv	f9, f2	! line 1092
	fmv	f8, f1	! line 1092
	subi	sp, sp, 96	! line 1092
	sw	ra, 0(sp)	! line 1092
	jal	ra, is_outside.2796	! line 1092
	lw	ra, 0(sp)	! line 1092
	addi	sp, sp, 96	! line 1092
	mv	t0, a0	! line 1092
	bne	t0, zero, beq_else.22277	! line 1092-1095
	li	t0, 1	! line 1095
	mv	zero, t0	! line 1095
	lw	t1, -40(sp)	! line 1095
	mv	zero, t1	! line 1095
	flw	f0, -88(sp)	! line 1095
	mv	zero, f0	! line 1095
	flw	f1, -84(sp)	! line 1095
	mv	zero, f1	! line 1095
	flw	f2, -80(sp)	! line 1095
	mv	zero, f2	! line 1095
	lw	a6, -16(sp)	! line 1095
	mv	a1, t1	! line 1095
	mv	a0, t0	! line 1095
	fmv	f10, f2	! line 1095
	fmv	f9, f1	! line 1095
	fmv	f8, f0	! line 1095
	subi	sp, sp, 96	! line 1095
	sw	ra, 0(sp)	! line 1095
	lw	tmp, 0(a6)	! line 1095
	jalr	ra, tmp, 0	! line 1095
	lw	ra, 0(sp)	! line 1095
	addi	sp, sp, 96	! line 1095
	mv	t0, a0	! line 1095
	jal	%zero, beq_cont.22278	! line 1092-1095
beq_else.22277:
	li	t0, 0	! line 1093
beq_cont.22278:
beq_cont.22276:
	bne	t0, zero, beq_else.22279	! line 1202-1209
	jal	%zero, beq_cont.22280	! line 1202-1209
beq_else.22279:
	lw	t0, -24(sp)	! line 1204
	flw	f0, -92(sp)	! line 1204
	fsw	f0, 0(t0)	! line 1204
	lw	t0, -12(sp)	! line 42
	flw	f0, -88(sp)	! line 42
	fsw	f0, 0(t0)	! line 42
	flw	f0, -84(sp)	! line 43
	fsw	f0, 4(t0)	! line 43
	flw	f0, -80(sp)	! line 1205
	fsw	f0, 8(t0)	! line 1205
	lw	t0, -8(sp)	! line 1206
	lw	t1, -52(sp)	! line 1206
	sw	t1, 0(t0)	! line 1206
	lw	t0, -4(sp)	! line 1207
	lw	t1, -76(sp)	! line 1207
	sw	t1, 0(t0)	! line 1207
beq_cont.22280:
beq_cont.22274:
beq_cont.22272:
	lw	t0, -44(sp)	! line 1213
	addi	t0, t0, 1	! line 1213
	mv	zero, t0	! line 1213
	lw	t1, -40(sp)	! line 1213
	mv	zero, t1	! line 1213
	lw	t2, -36(sp)	! line 1213
	mv	zero, t2	! line 1213
	lw	a6, -32(sp)	! line 1213
	mv	a2, t2	! line 1213
	mv	a1, t1	! line 1213
	mv	a0, t0	! line 1213
	lw	tmp, 0(a6)	! line 1213
	jalr	%zero, tmp, 0	! line 1213
solve_one_or_network.2820:
	lw	t3, 8(a6)	! line 0
	lw	t4, 4(a6)	! line 0
	slli	t5, t0, 2	! line 1226
	add	t5, t1, t5	! line 1226
	lw	t5, 0(t5)	! line 1226
	li	t6, -1	! line 1227
	bne	t5, t6, beq_else.22281	! line 1227-1231
	ret
beq_else.22281:
	slli	t5, t5, 2	! line 1228
	add	t5, t4, t5	! line 1228
	lw	t5, 0(t5)	! line 1228
	mv	zero, t5	! line 1229
	mv	zero, t2	! line 1229
	sw	a6, -4(sp)	! line 1229
	sw	t3, -8(sp)	! line 1229
	sw	t2, -12(sp)	! line 1229
	sw	t4, -16(sp)	! line 1229
	sw	t1, -20(sp)	! line 1229
	sw	t0, -24(sp)	! line 1229
	mv	a2, t2	! line 1229
	mv	a1, t5	! line 1229
	mv	a0, zero	! line 1229
	mv	a6, t3	! line 1229
	subi	sp, sp, 32	! line 1229
	sw	ra, 0(sp)	! line 1229
	lw	tmp, 0(a6)	! line 1229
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
	bne	t1, t3, beq_else.22283	! line 1227-1231
	ret
beq_else.22283:
	slli	t1, t1, 2	! line 1228
	lw	t3, -16(sp)	! line 1228
	add	t1, t3, t1	! line 1228
	lw	t1, 0(t1)	! line 1228
	mv	zero, t1	! line 1229
	lw	t4, -12(sp)	! line 1229
	mv	zero, t4	! line 1229
	lw	a6, -8(sp)	! line 1229
	sw	t0, -28(sp)	! line 1229
	mv	a2, t4	! line 1229
	mv	a1, t1	! line 1229
	mv	a0, zero	! line 1229
	subi	sp, sp, 32	! line 1229
	sw	ra, 0(sp)	! line 1229
	lw	tmp, 0(a6)	! line 1229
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
	bne	t1, t3, beq_else.22285	! line 1227-1231
	ret
beq_else.22285:
	slli	t1, t1, 2	! line 1228
	lw	t3, -16(sp)	! line 1228
	add	t1, t3, t1	! line 1228
	lw	t1, 0(t1)	! line 1228
	mv	zero, t1	! line 1229
	lw	t4, -12(sp)	! line 1229
	mv	zero, t4	! line 1229
	lw	a6, -8(sp)	! line 1229
	sw	t0, -32(sp)	! line 1229
	mv	a2, t4	! line 1229
	mv	a1, t1	! line 1229
	mv	a0, zero	! line 1229
	subi	sp, sp, 40	! line 1229
	sw	ra, 0(sp)	! line 1229
	lw	tmp, 0(a6)	! line 1229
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
	bne	t1, t3, beq_else.22287	! line 1227-1231
	ret
beq_else.22287:
	slli	t1, t1, 2	! line 1228
	lw	t3, -16(sp)	! line 1228
	add	t1, t3, t1	! line 1228
	lw	t1, 0(t1)	! line 1228
	mv	zero, t1	! line 1229
	lw	t3, -12(sp)	! line 1229
	mv	zero, t3	! line 1229
	lw	a6, -8(sp)	! line 1229
	sw	t0, -36(sp)	! line 1229
	mv	a2, t3	! line 1229
	mv	a1, t1	! line 1229
	mv	a0, zero	! line 1229
	subi	sp, sp, 40	! line 1229
	sw	ra, 0(sp)	! line 1229
	lw	tmp, 0(a6)	! line 1229
	jalr	ra, tmp, 0	! line 1229
	lw	ra, 0(sp)	! line 1229
	addi	sp, sp, 40	! line 1229
	lw	t0, -36(sp)	! line 1230
	addi	t0, t0, 1	! line 1230
	mv	zero, t0	! line 1230
	lw	t1, -20(sp)	! line 1230
	mv	zero, t1	! line 1230
	lw	t2, -12(sp)	! line 1230
	mv	zero, t2	! line 1230
	lw	a6, -4(sp)	! line 1230
	mv	a2, t2	! line 1230
	mv	a1, t1	! line 1230
	mv	a0, t0	! line 1230
	lw	tmp, 0(a6)	! line 1230
	jalr	%zero, tmp, 0	! line 1230
trace_or_matrix.2824:
	lw	t3, 44(a6)	! line 0
	lw	t4, 40(a6)	! line 0
	lw	t5, 36(a6)	! line 0
	lw	t6, 32(a6)	! line 0
	lw	t7, 28(a6)	! line 0
	lw	a0, 24(a6)	! line 0
	lw	a1, 20(a6)	! line 0
	lw	a2, 16(a6)	! line 0
	lw	a3, 12(a6)	! line 0
	lw	a4, 8(a6)	! line 0
	lw	a5, 4(a6)	! line 0
	slli	s0, t0, 2	! line 1236
	add	s0, t1, s0	! line 1236
	lw	s0, 0(s0)	! line 1236
	lw	s1, 0(s0)	! line 1237
	li	s2, -1	! line 1238
	bne	s1, s2, beq_else.22289	! line 1238-1255
	ret
beq_else.22289:
	li	s3, 99	! line 1241
	sw	a6, -4(sp)	! line 1241-1253
	sw	t3, -8(sp)	! line 1241-1253
	sw	a0, -12(sp)	! line 1241-1253
	sw	a1, -16(sp)	! line 1241-1253
	sw	t4, -20(sp)	! line 1241-1253
	sw	a2, -24(sp)	! line 1241-1253
	sw	a3, -28(sp)	! line 1241-1253
	sw	t2, -32(sp)	! line 1241-1253
	sw	a5, -36(sp)	! line 1241-1253
	sw	t1, -40(sp)	! line 1241-1253
	sw	t0, -44(sp)	! line 1241-1253
	bne	s1, s3, beq_else.22291	! line 1241-1253
	lw	t5, 4(s0)	! line 1226
	bne	t5, s2, beq_else.22293	! line 1227-1231
	jal	%zero, beq_cont.22294	! line 1227-1231
beq_else.22293:
	slli	t5, t5, 2	! line 1228
	add	t5, a5, t5	! line 1228
	lw	t5, 0(t5)	! line 1228
	mv	zero, t5	! line 1229
	mv	zero, t2	! line 1229
	sw	s0, -48(sp)	! line 1229
	mv	a2, t2	! line 1229
	mv	a1, t5	! line 1229
	mv	a0, zero	! line 1229
	mv	a6, a3	! line 1229
	subi	sp, sp, 56	! line 1229
	sw	ra, 0(sp)	! line 1229
	lw	tmp, 0(a6)	! line 1229
	jalr	ra, tmp, 0	! line 1229
	lw	ra, 0(sp)	! line 1229
	addi	sp, sp, 56	! line 1229
	lw	t0, -48(sp)	! line 1226
	lw	t1, 8(t0)	! line 1226
	li	t2, -1	! line 1227
	bne	t1, t2, beq_else.22295	! line 1227-1231
	jal	%zero, beq_cont.22296	! line 1227-1231
beq_else.22295:
	slli	t1, t1, 2	! line 1228
	lw	t2, -36(sp)	! line 1228
	add	t1, t2, t1	! line 1228
	lw	t1, 0(t1)	! line 1228
	mv	zero, t1	! line 1229
	lw	t3, -32(sp)	! line 1229
	mv	zero, t3	! line 1229
	lw	a6, -28(sp)	! line 1229
	mv	a2, t3	! line 1229
	mv	a1, t1	! line 1229
	mv	a0, zero	! line 1229
	subi	sp, sp, 56	! line 1229
	sw	ra, 0(sp)	! line 1229
	lw	tmp, 0(a6)	! line 1229
	jalr	ra, tmp, 0	! line 1229
	lw	ra, 0(sp)	! line 1229
	addi	sp, sp, 56	! line 1229
	lw	t0, -48(sp)	! line 1226
	lw	t1, 12(t0)	! line 1226
	li	t2, -1	! line 1227
	bne	t1, t2, beq_else.22297	! line 1227-1231
	jal	%zero, beq_cont.22298	! line 1227-1231
beq_else.22297:
	slli	t1, t1, 2	! line 1228
	lw	t2, -36(sp)	! line 1228
	add	t1, t2, t1	! line 1228
	lw	t1, 0(t1)	! line 1228
	mv	zero, t1	! line 1229
	lw	t3, -32(sp)	! line 1229
	mv	zero, t3	! line 1229
	lw	a6, -28(sp)	! line 1229
	mv	a2, t3	! line 1229
	mv	a1, t1	! line 1229
	mv	a0, zero	! line 1229
	subi	sp, sp, 56	! line 1229
	sw	ra, 0(sp)	! line 1229
	lw	tmp, 0(a6)	! line 1229
	jalr	ra, tmp, 0	! line 1229
	lw	ra, 0(sp)	! line 1229
	addi	sp, sp, 56	! line 1229
	li	t0, 4	! line 1230
	mv	zero, t0	! line 1230
	lw	t1, -48(sp)	! line 1230
	mv	zero, t1	! line 1230
	lw	t2, -32(sp)	! line 1230
	mv	zero, t2	! line 1230
	lw	a6, -24(sp)	! line 1230
	mv	a2, t2	! line 1230
	mv	a1, t1	! line 1230
	mv	a0, t0	! line 1230
	subi	sp, sp, 56	! line 1230
	sw	ra, 0(sp)	! line 1230
	lw	tmp, 0(a6)	! line 1230
	jalr	ra, tmp, 0	! line 1230
	lw	ra, 0(sp)	! line 1230
	addi	sp, sp, 56	! line 1230
beq_cont.22298:
beq_cont.22296:
beq_cont.22294:
	jal	%zero, beq_cont.22292	! line 1241-1253
beq_else.22291:
	slli	s1, s1, 2	! line 778
	add	a4, a4, s1	! line 778
	lw	a4, 0(a4)	! line 778
	flw	f0, 0(t4)	! line 780
	lw	s1, 20(a4)	! line 780
	flw	f1, 0(s1)	! line 780
	fsub	f0, f0, f1	! line 780
	li	s1, 1	! line 781
	flw	f1, 4(t4)	! line 781
	lw	s2, 20(a4)	! line 781
	flw	f2, 4(s2)	! line 781
	fsub	f1, f1, f2	! line 781
	li	s2, 2	! line 782
	flw	f2, 8(t4)	! line 782
	lw	s3, 20(a4)	! line 782
	flw	f3, 8(s3)	! line 782
	fsub	f2, f2, f3	! line 782
	lw	s3, 4(a4)	! line 783-787
	sw	s0, -48(sp)	! line 1246
	bne	s3, s1, beq_else.22299	! line 1246
	mv	zero, a4	! line 693
	mv	zero, t2	! line 693
	mv	zero, f0	! line 693
	mv	zero, f1	! line 693
	mv	zero, f2	! line 693
	mv	zero, s1	! line 693
	mv	zero, s2	! line 693
	sw	t7, -52(sp)	! line 693
	fsw	f0, -56(sp)	! line 693
	fsw	f2, -60(sp)	! line 693
	fsw	f1, -64(sp)	! line 693
	sw	a4, -68(sp)	! line 693
	mv	a3, s1	! line 693
	mv	a2, zero	! line 693
	mv	a1, t2	! line 693
	mv	a0, a4	! line 693
	mv	a6, t7	! line 693
	mv	a4, s2	! line 693
	fmv	f10, f2	! line 693
	fmv	f9, f1	! line 693
	fmv	f8, f0	! line 693
	subi	sp, sp, 72	! line 693
	sw	ra, 0(sp)	! line 693
	lw	tmp, 0(a6)	! line 693
	jalr	ra, tmp, 0	! line 693
	lw	ra, 0(sp)	! line 693
	addi	sp, sp, 72	! line 693
	mv	t0, a0	! line 693
	bne	t0, zero, beq_else.22301	! line 693-696
	li	t2, 1	! line 694
	li	t3, 2	! line 694
	lw	t0, -68(sp)	! line 694
	mv	zero, t0	! line 694
	lw	t1, -32(sp)	! line 694
	mv	zero, t1	! line 694
	flw	f0, -64(sp)	! line 694
	mv	zero, f0	! line 694
	flw	f1, -60(sp)	! line 694
	mv	zero, f1	! line 694
	flw	f2, -56(sp)	! line 694
	mv	zero, f2	! line 694
	mv	zero, t2	! line 694
	mv	zero, t3	! line 694
	lw	a6, -52(sp)	! line 694
	mv	a4, zero	! line 694
	mv	a3, t3	! line 694
	mv	a2, t2	! line 694
	mv	a1, t1	! line 694
	mv	a0, t0	! line 694
	fmv	f10, f2	! line 694
	fmv	f9, f1	! line 694
	fmv	f8, f0	! line 694
	subi	sp, sp, 72	! line 694
	sw	ra, 0(sp)	! line 694
	lw	tmp, 0(a6)	! line 694
	jalr	ra, tmp, 0	! line 694
	lw	ra, 0(sp)	! line 694
	addi	sp, sp, 72	! line 694
	mv	t0, a0	! line 694
	bne	t0, zero, beq_else.22303	! line 694-696
	li	t2, 2	! line 695
	li	t4, 1	! line 695
	lw	t0, -68(sp)	! line 695
	mv	zero, t0	! line 695
	lw	t1, -32(sp)	! line 695
	mv	zero, t1	! line 695
	flw	f0, -60(sp)	! line 695
	mv	zero, f0	! line 695
	flw	f1, -56(sp)	! line 695
	mv	zero, f1	! line 695
	flw	f2, -64(sp)	! line 695
	mv	zero, f2	! line 695
	mv	zero, t2	! line 695
	mv	zero, t4	! line 695
	lw	a6, -52(sp)	! line 695
	mv	a4, t4	! line 695
	mv	a3, zero	! line 695
	mv	a2, t2	! line 695
	mv	a1, t1	! line 695
	mv	a0, t0	! line 695
	fmv	f10, f2	! line 695
	fmv	f9, f1	! line 695
	fmv	f8, f0	! line 695
	subi	sp, sp, 72	! line 695
	sw	ra, 0(sp)	! line 695
	lw	tmp, 0(a6)	! line 695
	jalr	ra, tmp, 0	! line 695
	lw	ra, 0(sp)	! line 695
	addi	sp, sp, 72	! line 695
	mv	t0, a0	! line 695
	bne	t0, zero, beq_else.22305	! line 695-696
	li	t0, 0	! line 696
	jal	%zero, beq_cont.22306	! line 695-696
beq_else.22305:
	li	t0, 3	! line 695
beq_cont.22306:
	jal	%zero, beq_cont.22304	! line 694-696
beq_else.22303:
	li	t0, 2	! line 694
beq_cont.22304:
	jal	%zero, beq_cont.22302	! line 693-696
beq_else.22301:
	li	t0, 1	! line 693
beq_cont.22302:
	jal	%zero, beq_cont.22300	! line 1246
beq_else.22299:
	bne	s3, s2, beq_else.22307	! line 786-787
	mv	zero, a4	! line 786
	mv	zero, t2	! line 786
	mv	zero, f0	! line 786
	mv	zero, f1	! line 786
	mv	zero, f2	! line 786
	mv	a1, t2	! line 786
	mv	a0, a4	! line 786
	mv	a6, t5	! line 786
	fmv	f10, f2	! line 786
	fmv	f9, f1	! line 786
	fmv	f8, f0	! line 786
	subi	sp, sp, 72	! line 786
	sw	ra, 0(sp)	! line 786
	lw	tmp, 0(a6)	! line 786
	jalr	ra, tmp, 0	! line 786
	lw	ra, 0(sp)	! line 786
	addi	sp, sp, 72	! line 786
	mv	t0, a0	! line 786
	jal	%zero, beq_cont.22308	! line 786-787
beq_else.22307:
	mv	zero, a4	! line 787
	mv	zero, t2	! line 787
	mv	zero, f0	! line 787
	mv	zero, f1	! line 787
	mv	zero, f2	! line 787
	mv	a1, t2	! line 787
	mv	a0, a4	! line 787
	mv	a6, t6	! line 787
	fmv	f10, f2	! line 787
	fmv	f9, f1	! line 787
	fmv	f8, f0	! line 787
	subi	sp, sp, 72	! line 787
	sw	ra, 0(sp)	! line 787
	lw	tmp, 0(a6)	! line 787
	jalr	ra, tmp, 0	! line 787
	lw	ra, 0(sp)	! line 787
	addi	sp, sp, 72	! line 787
	mv	t0, a0	! line 787
beq_cont.22308:
beq_cont.22300:
	bne	t0, zero, beq_else.22309	! line 1247-1252
	jal	%zero, beq_cont.22310	! line 1247-1252
beq_else.22309:
	lw	t0, -12(sp)	! line 1248
	flw	f0, 0(t0)	! line 1248
	lw	t1, -8(sp)	! line 1249
	flw	f1, 0(t1)	! line 1249
	fless	t2, f0, f1	! line 1249
	bne	t2, zero, beq_else.22311	! line 1249-1251
	jal	%zero, beq_cont.22312	! line 1249-1251
beq_else.22311:
	lw	t2, -48(sp)	! line 1226
	lw	t3, 4(t2)	! line 1226
	li	t4, -1	! line 1227
	bne	t3, t4, beq_else.22313	! line 1227-1231
	jal	%zero, beq_cont.22314	! line 1227-1231
beq_else.22313:
	slli	t3, t3, 2	! line 1228
	lw	t4, -36(sp)	! line 1228
	add	t3, t4, t3	! line 1228
	lw	t3, 0(t3)	! line 1228
	mv	zero, t3	! line 1229
	lw	t5, -32(sp)	! line 1229
	mv	zero, t5	! line 1229
	lw	a6, -28(sp)	! line 1229
	mv	a2, t5	! line 1229
	mv	a1, t3	! line 1229
	mv	a0, zero	! line 1229
	subi	sp, sp, 72	! line 1229
	sw	ra, 0(sp)	! line 1229
	lw	tmp, 0(a6)	! line 1229
	jalr	ra, tmp, 0	! line 1229
	lw	ra, 0(sp)	! line 1229
	addi	sp, sp, 72	! line 1229
	lw	t0, -48(sp)	! line 1226
	lw	t1, 8(t0)	! line 1226
	li	t2, -1	! line 1227
	bne	t1, t2, beq_else.22315	! line 1227-1231
	jal	%zero, beq_cont.22316	! line 1227-1231
beq_else.22315:
	slli	t1, t1, 2	! line 1228
	lw	t2, -36(sp)	! line 1228
	add	t1, t2, t1	! line 1228
	lw	t1, 0(t1)	! line 1228
	mv	zero, t1	! line 1229
	lw	t3, -32(sp)	! line 1229
	mv	zero, t3	! line 1229
	lw	a6, -28(sp)	! line 1229
	mv	a2, t3	! line 1229
	mv	a1, t1	! line 1229
	mv	a0, zero	! line 1229
	subi	sp, sp, 72	! line 1229
	sw	ra, 0(sp)	! line 1229
	lw	tmp, 0(a6)	! line 1229
	jalr	ra, tmp, 0	! line 1229
	lw	ra, 0(sp)	! line 1229
	addi	sp, sp, 72	! line 1229
	lw	t0, -48(sp)	! line 1226
	lw	t1, 12(t0)	! line 1226
	li	t2, -1	! line 1227
	bne	t1, t2, beq_else.22317	! line 1227-1231
	jal	%zero, beq_cont.22318	! line 1227-1231
beq_else.22317:
	slli	t1, t1, 2	! line 1228
	lw	t2, -36(sp)	! line 1228
	add	t1, t2, t1	! line 1228
	lw	t1, 0(t1)	! line 1228
	mv	zero, t1	! line 1229
	lw	t3, -32(sp)	! line 1229
	mv	zero, t3	! line 1229
	lw	a6, -28(sp)	! line 1229
	mv	a2, t3	! line 1229
	mv	a1, t1	! line 1229
	mv	a0, zero	! line 1229
	subi	sp, sp, 72	! line 1229
	sw	ra, 0(sp)	! line 1229
	lw	tmp, 0(a6)	! line 1229
	jalr	ra, tmp, 0	! line 1229
	lw	ra, 0(sp)	! line 1229
	addi	sp, sp, 72	! line 1229
	li	t0, 4	! line 1230
	mv	zero, t0	! line 1230
	lw	t1, -48(sp)	! line 1230
	mv	zero, t1	! line 1230
	lw	t2, -32(sp)	! line 1230
	mv	zero, t2	! line 1230
	lw	a6, -24(sp)	! line 1230
	mv	a2, t2	! line 1230
	mv	a1, t1	! line 1230
	mv	a0, t0	! line 1230
	subi	sp, sp, 72	! line 1230
	sw	ra, 0(sp)	! line 1230
	lw	tmp, 0(a6)	! line 1230
	jalr	ra, tmp, 0	! line 1230
	lw	ra, 0(sp)	! line 1230
	addi	sp, sp, 72	! line 1230
beq_cont.22318:
beq_cont.22316:
beq_cont.22314:
beq_cont.22312:
beq_cont.22310:
beq_cont.22292:
	lw	t0, -44(sp)	! line 1254
	addi	t0, t0, 1	! line 1254
	slli	t1, t0, 2	! line 1236
	lw	t2, -40(sp)	! line 1236
	add	t1, t2, t1	! line 1236
	lw	t1, 0(t1)	! line 1236
	lw	t3, 0(t1)	! line 1237
	li	t4, -1	! line 1238
	bne	t3, t4, beq_else.22319	! line 1238-1255
	ret
beq_else.22319:
	li	t5, 99	! line 1241
	sw	t0, -72(sp)	! line 1241-1253
	bne	t3, t5, beq_else.22321	! line 1241-1253
	lw	t3, 4(t1)	! line 1226
	bne	t3, t4, beq_else.22323	! line 1227-1231
	jal	%zero, beq_cont.22324	! line 1227-1231
beq_else.22323:
	slli	t3, t3, 2	! line 1228
	lw	t4, -36(sp)	! line 1228
	add	t3, t4, t3	! line 1228
	lw	t3, 0(t3)	! line 1228
	mv	zero, t3	! line 1229
	lw	t5, -32(sp)	! line 1229
	mv	zero, t5	! line 1229
	lw	a6, -28(sp)	! line 1229
	sw	t1, -76(sp)	! line 1229
	mv	a2, t5	! line 1229
	mv	a1, t3	! line 1229
	mv	a0, zero	! line 1229
	subi	sp, sp, 80	! line 1229
	sw	ra, 0(sp)	! line 1229
	lw	tmp, 0(a6)	! line 1229
	jalr	ra, tmp, 0	! line 1229
	lw	ra, 0(sp)	! line 1229
	addi	sp, sp, 80	! line 1229
	lw	t0, -76(sp)	! line 1226
	lw	t1, 8(t0)	! line 1226
	li	t2, -1	! line 1227
	bne	t1, t2, beq_else.22325	! line 1227-1231
	jal	%zero, beq_cont.22326	! line 1227-1231
beq_else.22325:
	slli	t1, t1, 2	! line 1228
	lw	t2, -36(sp)	! line 1228
	add	t1, t2, t1	! line 1228
	lw	t1, 0(t1)	! line 1228
	mv	zero, t1	! line 1229
	lw	t2, -32(sp)	! line 1229
	mv	zero, t2	! line 1229
	lw	a6, -28(sp)	! line 1229
	mv	a2, t2	! line 1229
	mv	a1, t1	! line 1229
	mv	a0, zero	! line 1229
	subi	sp, sp, 80	! line 1229
	sw	ra, 0(sp)	! line 1229
	lw	tmp, 0(a6)	! line 1229
	jalr	ra, tmp, 0	! line 1229
	lw	ra, 0(sp)	! line 1229
	addi	sp, sp, 80	! line 1229
	li	t0, 3	! line 1230
	mv	zero, t0	! line 1230
	lw	t1, -76(sp)	! line 1230
	mv	zero, t1	! line 1230
	lw	t2, -32(sp)	! line 1230
	mv	zero, t2	! line 1230
	lw	a6, -24(sp)	! line 1230
	mv	a2, t2	! line 1230
	mv	a1, t1	! line 1230
	mv	a0, t0	! line 1230
	subi	sp, sp, 80	! line 1230
	sw	ra, 0(sp)	! line 1230
	lw	tmp, 0(a6)	! line 1230
	jalr	ra, tmp, 0	! line 1230
	lw	ra, 0(sp)	! line 1230
	addi	sp, sp, 80	! line 1230
beq_cont.22326:
beq_cont.22324:
	jal	%zero, beq_cont.22322	! line 1241-1253
beq_else.22321:
	mv	zero, t3	! line 1246
	lw	t4, -32(sp)	! line 1246
	mv	zero, t4	! line 1246
	lw	t5, -20(sp)	! line 1246
	mv	zero, t5	! line 1246
	lw	a6, -16(sp)	! line 1246
	sw	t1, -76(sp)	! line 1246
	mv	a2, t5	! line 1246
	mv	a1, t4	! line 1246
	mv	a0, t3	! line 1246
	subi	sp, sp, 80	! line 1246
	sw	ra, 0(sp)	! line 1246
	lw	tmp, 0(a6)	! line 1246
	jalr	ra, tmp, 0	! line 1246
	lw	ra, 0(sp)	! line 1246
	addi	sp, sp, 80	! line 1246
	mv	t0, a0	! line 1246
	bne	t0, zero, beq_else.22327	! line 1247-1252
	jal	%zero, beq_cont.22328	! line 1247-1252
beq_else.22327:
	lw	t0, -12(sp)	! line 1248
	flw	f0, 0(t0)	! line 1248
	lw	t0, -8(sp)	! line 1249
	flw	f1, 0(t0)	! line 1249
	fless	t0, f0, f1	! line 1249
	bne	t0, zero, beq_else.22329	! line 1249-1251
	jal	%zero, beq_cont.22330	! line 1249-1251
beq_else.22329:
	lw	t0, -76(sp)	! line 1226
	lw	t1, 4(t0)	! line 1226
	li	t2, -1	! line 1227
	bne	t1, t2, beq_else.22331	! line 1227-1231
	jal	%zero, beq_cont.22332	! line 1227-1231
beq_else.22331:
	slli	t1, t1, 2	! line 1228
	lw	t2, -36(sp)	! line 1228
	add	t1, t2, t1	! line 1228
	lw	t1, 0(t1)	! line 1228
	mv	zero, t1	! line 1229
	lw	t3, -32(sp)	! line 1229
	mv	zero, t3	! line 1229
	lw	a6, -28(sp)	! line 1229
	mv	a2, t3	! line 1229
	mv	a1, t1	! line 1229
	mv	a0, zero	! line 1229
	subi	sp, sp, 80	! line 1229
	sw	ra, 0(sp)	! line 1229
	lw	tmp, 0(a6)	! line 1229
	jalr	ra, tmp, 0	! line 1229
	lw	ra, 0(sp)	! line 1229
	addi	sp, sp, 80	! line 1229
	lw	t0, -76(sp)	! line 1226
	lw	t1, 8(t0)	! line 1226
	li	t2, -1	! line 1227
	bne	t1, t2, beq_else.22333	! line 1227-1231
	jal	%zero, beq_cont.22334	! line 1227-1231
beq_else.22333:
	slli	t1, t1, 2	! line 1228
	lw	t2, -36(sp)	! line 1228
	add	t1, t2, t1	! line 1228
	lw	t1, 0(t1)	! line 1228
	mv	zero, t1	! line 1229
	lw	t2, -32(sp)	! line 1229
	mv	zero, t2	! line 1229
	lw	a6, -28(sp)	! line 1229
	mv	a2, t2	! line 1229
	mv	a1, t1	! line 1229
	mv	a0, zero	! line 1229
	subi	sp, sp, 80	! line 1229
	sw	ra, 0(sp)	! line 1229
	lw	tmp, 0(a6)	! line 1229
	jalr	ra, tmp, 0	! line 1229
	lw	ra, 0(sp)	! line 1229
	addi	sp, sp, 80	! line 1229
	li	t0, 3	! line 1230
	mv	zero, t0	! line 1230
	lw	t1, -76(sp)	! line 1230
	mv	zero, t1	! line 1230
	lw	t2, -32(sp)	! line 1230
	mv	zero, t2	! line 1230
	lw	a6, -24(sp)	! line 1230
	mv	a2, t2	! line 1230
	mv	a1, t1	! line 1230
	mv	a0, t0	! line 1230
	subi	sp, sp, 80	! line 1230
	sw	ra, 0(sp)	! line 1230
	lw	tmp, 0(a6)	! line 1230
	jalr	ra, tmp, 0	! line 1230
	lw	ra, 0(sp)	! line 1230
	addi	sp, sp, 80	! line 1230
beq_cont.22334:
beq_cont.22332:
beq_cont.22330:
beq_cont.22328:
beq_cont.22322:
	lw	t0, -72(sp)	! line 1254
	addi	t0, t0, 1	! line 1254
	mv	zero, t0	! line 1254
	lw	t1, -40(sp)	! line 1254
	mv	zero, t1	! line 1254
	lw	t2, -32(sp)	! line 1254
	mv	zero, t2	! line 1254
	lw	a6, -4(sp)	! line 1254
	mv	a2, t2	! line 1254
	mv	a1, t1	! line 1254
	mv	a0, t0	! line 1254
	lw	tmp, 0(a6)	! line 1254
	jalr	%zero, tmp, 0	! line 1254
solve_each_element_fast.2830:
	lw	t3, 40(a6)	! line 0
	lw	t4, 36(a6)	! line 0
	lw	t5, 32(a6)	! line 0
	lw	t6, 28(a6)	! line 0
	lw	t7, 24(a6)	! line 0
	lw	a0, 20(a6)	! line 0
	lw	a1, 16(a6)	! line 0
	lw	a2, 12(a6)	! line 0
	lw	a3, 8(a6)	! line 0
	lw	a4, 4(a6)	! line 0
	lw	a5, 0(t2)	! line 1276-1312
	slli	s0, t0, 2	! line 1277
	add	s0, t1, s0	! line 1277
	lw	s0, 0(s0)	! line 1277
	li	s1, -1	! line 1278
	bne	s0, s1, beq_else.22335	! line 1278-1312
	ret
beq_else.22335:
	slli	s1, s0, 2	! line 904
	add	s1, a0, s1	! line 904
	lw	s1, 0(s1)	! line 904
	lw	s2, 40(s1)	! line 905-917
	flw	f0, 0(s2)	! line 906
	li	s3, 1	! line 907
	flw	f1, 4(s2)	! line 907
	li	s4, 2	! line 908
	flw	f2, 8(s2)	! line 908
	lw	s5, 4(t2)	! line 909-917
	slli	s6, s0, 2	! line 910
	add	s5, s5, s6	! line 910
	lw	s5, 0(s5)	! line 910
	lw	s6, 4(s1)	! line 911-917
	sw	a1, -4(sp)	! line 1280
	sw	a3, -8(sp)	! line 1280
	sw	a2, -12(sp)	! line 1280
	sw	a4, -16(sp)	! line 1280
	sw	t4, -20(sp)	! line 1280
	sw	a5, -24(sp)	! line 1280
	sw	t3, -28(sp)	! line 1280
	sw	t7, -32(sp)	! line 1280
	sw	a6, -36(sp)	! line 1280
	sw	t2, -40(sp)	! line 1280
	sw	t1, -44(sp)	! line 1280
	sw	t0, -48(sp)	! line 1280
	sw	a0, -52(sp)	! line 1280
	sw	s0, -56(sp)	! line 1280
	bne	s6, s3, beq_else.22337	! line 1280
	lw	t5, 0(t2)	! line 913
	mv	zero, s1	! line 403
	mv	zero, t5	! line 403
	mv	zero, s5	! line 403
	mv	zero, f0	! line 403
	mv	zero, f1	! line 403
	mv	zero, f2	! line 403
	mv	a2, s5	! line 403
	mv	a1, t5	! line 403
	mv	a0, s1	! line 403
	mv	a6, t6	! line 403
	fmv	f10, f2	! line 403
	fmv	f9, f1	! line 403
	fmv	f8, f0	! line 403
	subi	sp, sp, 64	! line 403
	sw	ra, 0(sp)	! line 403
	lw	tmp, 0(a6)	! line 403
	jalr	ra, tmp, 0	! line 403
	lw	ra, 0(sp)	! line 403
	addi	sp, sp, 64	! line 403
	mv	t0, a0	! line 403
	jal	%zero, beq_cont.22338	! line 1280
beq_else.22337:
	bne	s6, s4, beq_else.22339	! line 914-917
	flw	f0, 0(s5)	! line 877
	fisneg	t5, f0	! line 877
	bne	t5, zero, beq_else.22341	! line 877-880
	li	t0, 0	! line 880
	jal	%zero, beq_cont.22342	! line 877-880
beq_else.22341:
	flw	f0, 0(s5)	! line 878
	flw	f1, 12(s2)	! line 878
	fmul	f0, f0, f1	! line 878
	fsw	f0, 0(t7)	! line 878
	li	t0, 1	! line 879
beq_cont.22342:
	jal	%zero, beq_cont.22340	! line 914-917
beq_else.22339:
	mv	zero, s1	! line 917
	mv	zero, s5	! line 917
	mv	zero, s2	! line 917
	mv	zero, f0	! line 917
	mv	zero, f1	! line 917
	mv	zero, f2	! line 917
	mv	a2, s2	! line 917
	mv	a1, s5	! line 917
	mv	a0, s1	! line 917
	mv	a6, t5	! line 917
	fmv	f10, f2	! line 917
	fmv	f9, f1	! line 917
	fmv	f8, f0	! line 917
	subi	sp, sp, 64	! line 917
	sw	ra, 0(sp)	! line 917
	lw	tmp, 0(a6)	! line 917
	jalr	ra, tmp, 0	! line 917
	lw	ra, 0(sp)	! line 917
	addi	sp, sp, 64	! line 917
	mv	t0, a0	! line 917
beq_cont.22340:
beq_cont.22338:
	bne	t0, zero, beq_else.22343	! line 1281-1311
	lw	t0, -56(sp)	! line 1309
	slli	t0, t0, 2	! line 1309
	lw	t1, -52(sp)	! line 1309
	add	t0, t1, t0	! line 1309
	lw	t0, 0(t0)	! line 1309
	lw	t0, 24(t0)	! line 1309
	bne	t0, zero, beq_else.22344	! line 157
	ret
beq_else.22344:
	lw	t0, -48(sp)	! line 1310
	addi	t0, t0, 1	! line 1310
	mv	zero, t0	! line 1310
	lw	t1, -44(sp)	! line 1310
	mv	zero, t1	! line 1310
	lw	t2, -40(sp)	! line 1310
	mv	zero, t2	! line 1310
	lw	a6, -36(sp)	! line 1310
	mv	a2, t2	! line 1310
	mv	a1, t1	! line 1310
	mv	a0, t0	! line 1310
	lw	tmp, 0(a6)	! line 1310
	jalr	%zero, tmp, 0	! line 1310
beq_else.22343:
	lw	t1, -32(sp)	! line 1285
	flw	f0, 0(t1)	! line 1285
	la	tmp, l.14330
	flw	f1, 0(tmp)	! line 1287
	fless	t1, f1, f0	! line 1287
	bne	t1, zero, beq_else.22346	! line 1287-1304
	jal	%zero, beq_cont.22347	! line 1287-1304
beq_else.22346:
	lw	t1, -28(sp)	! line 1288
	flw	f1, 0(t1)	! line 1288
	fless	t2, f0, f1	! line 1288
	bne	t2, zero, beq_else.22348	! line 1288-1303
	jal	%zero, beq_cont.22349	! line 1288-1303
beq_else.22348:
	la	tmp, l.15240
	flw	f1, 0(tmp)	! line 1290
	fadd	f0, f1, f0	! line 1290
	lw	t2, -24(sp)	! line 1291
	flw	f1, 0(t2)	! line 1291
	fmul	f1, f1, f0	! line 1291
	lw	t3, -20(sp)	! line 1291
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
	lw	t2, -44(sp)	! line 1088
	lw	t3, 0(t2)	! line 1088
	li	t4, -1	! line 1089
	sw	t0, -60(sp)	! line 1294
	fsw	f3, -64(sp)	! line 1294
	fsw	f2, -68(sp)	! line 1294
	fsw	f1, -72(sp)	! line 1294
	fsw	f0, -76(sp)	! line 1294
	bne	t3, t4, beq_else.22350	! line 1294
	li	t0, 1	! line 1090
	jal	%zero, beq_cont.22351	! line 1294
beq_else.22350:
	slli	t3, t3, 2	! line 1092
	lw	t4, -52(sp)	! line 1092
	add	t3, t4, t3	! line 1092
	lw	t3, 0(t3)	! line 1092
	mv	zero, t3	! line 1092
	mv	zero, f1	! line 1092
	mv	zero, f2	! line 1092
	mv	zero, f3	! line 1092
	mv	tmp, ra	! line 1092
	mv	a0, t3	! line 1092
	fmv	f10, f3	! line 1092
	fmv	f9, f2	! line 1092
	fmv	f8, f1	! line 1092
	subi	sp, sp, 80	! line 1092
	sw	ra, 0(sp)	! line 1092
	jal	ra, is_outside.2796	! line 1092
	lw	ra, 0(sp)	! line 1092
	addi	sp, sp, 80	! line 1092
	mv	t0, a0	! line 1092
	bne	t0, zero, beq_else.22352	! line 1092-1095
	li	t0, 1	! line 1095
	mv	zero, t0	! line 1095
	lw	t1, -44(sp)	! line 1095
	mv	zero, t1	! line 1095
	flw	f0, -72(sp)	! line 1095
	mv	zero, f0	! line 1095
	flw	f1, -68(sp)	! line 1095
	mv	zero, f1	! line 1095
	flw	f2, -64(sp)	! line 1095
	mv	zero, f2	! line 1095
	lw	a6, -16(sp)	! line 1095
	mv	a1, t1	! line 1095
	mv	a0, t0	! line 1095
	fmv	f10, f2	! line 1095
	fmv	f9, f1	! line 1095
	fmv	f8, f0	! line 1095
	subi	sp, sp, 80	! line 1095
	sw	ra, 0(sp)	! line 1095
	lw	tmp, 0(a6)	! line 1095
	jalr	ra, tmp, 0	! line 1095
	lw	ra, 0(sp)	! line 1095
	addi	sp, sp, 80	! line 1095
	mv	t0, a0	! line 1095
	jal	%zero, beq_cont.22353	! line 1092-1095
beq_else.22352:
	li	t0, 0	! line 1093
beq_cont.22353:
beq_cont.22351:
	bne	t0, zero, beq_else.22354	! line 1294-1301
	jal	%zero, beq_cont.22355	! line 1294-1301
beq_else.22354:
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
	lw	t0, -8(sp)	! line 1298
	lw	t1, -56(sp)	! line 1298
	sw	t1, 0(t0)	! line 1298
	lw	t0, -4(sp)	! line 1299
	lw	t1, -60(sp)	! line 1299
	sw	t1, 0(t0)	! line 1299
beq_cont.22355:
beq_cont.22349:
beq_cont.22347:
	lw	t0, -48(sp)	! line 1305
	addi	t0, t0, 1	! line 1305
	mv	zero, t0	! line 1305
	lw	t1, -44(sp)	! line 1305
	mv	zero, t1	! line 1305
	lw	t2, -40(sp)	! line 1305
	mv	zero, t2	! line 1305
	lw	a6, -36(sp)	! line 1305
	mv	a2, t2	! line 1305
	mv	a1, t1	! line 1305
	mv	a0, t0	! line 1305
	lw	tmp, 0(a6)	! line 1305
	jalr	%zero, tmp, 0	! line 1305
solve_one_or_network_fast.2834:
	lw	t3, 8(a6)	! line 0
	lw	t4, 4(a6)	! line 0
	slli	t5, t0, 2	! line 1317
	add	t5, t1, t5	! line 1317
	lw	t5, 0(t5)	! line 1317
	li	t6, -1	! line 1318
	bne	t5, t6, beq_else.22356	! line 1318-1322
	ret
beq_else.22356:
	slli	t5, t5, 2	! line 1319
	add	t5, t4, t5	! line 1319
	lw	t5, 0(t5)	! line 1319
	mv	zero, t5	! line 1320
	mv	zero, t2	! line 1320
	sw	a6, -4(sp)	! line 1320
	sw	t3, -8(sp)	! line 1320
	sw	t2, -12(sp)	! line 1320
	sw	t4, -16(sp)	! line 1320
	sw	t1, -20(sp)	! line 1320
	sw	t0, -24(sp)	! line 1320
	mv	a2, t2	! line 1320
	mv	a1, t5	! line 1320
	mv	a0, zero	! line 1320
	mv	a6, t3	! line 1320
	subi	sp, sp, 32	! line 1320
	sw	ra, 0(sp)	! line 1320
	lw	tmp, 0(a6)	! line 1320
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
	bne	t1, t3, beq_else.22358	! line 1318-1322
	ret
beq_else.22358:
	slli	t1, t1, 2	! line 1319
	lw	t3, -16(sp)	! line 1319
	add	t1, t3, t1	! line 1319
	lw	t1, 0(t1)	! line 1319
	mv	zero, t1	! line 1320
	lw	t4, -12(sp)	! line 1320
	mv	zero, t4	! line 1320
	lw	a6, -8(sp)	! line 1320
	sw	t0, -28(sp)	! line 1320
	mv	a2, t4	! line 1320
	mv	a1, t1	! line 1320
	mv	a0, zero	! line 1320
	subi	sp, sp, 32	! line 1320
	sw	ra, 0(sp)	! line 1320
	lw	tmp, 0(a6)	! line 1320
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
	bne	t1, t3, beq_else.22360	! line 1318-1322
	ret
beq_else.22360:
	slli	t1, t1, 2	! line 1319
	lw	t3, -16(sp)	! line 1319
	add	t1, t3, t1	! line 1319
	lw	t1, 0(t1)	! line 1319
	mv	zero, t1	! line 1320
	lw	t4, -12(sp)	! line 1320
	mv	zero, t4	! line 1320
	lw	a6, -8(sp)	! line 1320
	sw	t0, -32(sp)	! line 1320
	mv	a2, t4	! line 1320
	mv	a1, t1	! line 1320
	mv	a0, zero	! line 1320
	subi	sp, sp, 40	! line 1320
	sw	ra, 0(sp)	! line 1320
	lw	tmp, 0(a6)	! line 1320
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
	bne	t1, t3, beq_else.22362	! line 1318-1322
	ret
beq_else.22362:
	slli	t1, t1, 2	! line 1319
	lw	t3, -16(sp)	! line 1319
	add	t1, t3, t1	! line 1319
	lw	t1, 0(t1)	! line 1319
	mv	zero, t1	! line 1320
	lw	t3, -12(sp)	! line 1320
	mv	zero, t3	! line 1320
	lw	a6, -8(sp)	! line 1320
	sw	t0, -36(sp)	! line 1320
	mv	a2, t3	! line 1320
	mv	a1, t1	! line 1320
	mv	a0, zero	! line 1320
	subi	sp, sp, 40	! line 1320
	sw	ra, 0(sp)	! line 1320
	lw	tmp, 0(a6)	! line 1320
	jalr	ra, tmp, 0	! line 1320
	lw	ra, 0(sp)	! line 1320
	addi	sp, sp, 40	! line 1320
	lw	t0, -36(sp)	! line 1321
	addi	t0, t0, 1	! line 1321
	mv	zero, t0	! line 1321
	lw	t1, -20(sp)	! line 1321
	mv	zero, t1	! line 1321
	lw	t2, -12(sp)	! line 1321
	mv	zero, t2	! line 1321
	lw	a6, -4(sp)	! line 1321
	mv	a2, t2	! line 1321
	mv	a1, t1	! line 1321
	mv	a0, t0	! line 1321
	lw	tmp, 0(a6)	! line 1321
	jalr	%zero, tmp, 0	! line 1321
trace_or_matrix_fast.2838:
	lw	t3, 32(a6)	! line 0
	lw	t4, 28(a6)	! line 0
	lw	t5, 24(a6)	! line 0
	lw	t6, 20(a6)	! line 0
	lw	t7, 16(a6)	! line 0
	lw	a0, 12(a6)	! line 0
	lw	a1, 8(a6)	! line 0
	lw	a2, 4(a6)	! line 0
	slli	a3, t0, 2	! line 1327
	add	a3, t1, a3	! line 1327
	lw	a3, 0(a3)	! line 1327
	lw	a4, 0(a3)	! line 1328
	li	a5, -1	! line 1329
	bne	a4, a5, beq_else.22364	! line 1329-1346
	ret
beq_else.22364:
	li	s0, 99	! line 1332
	sw	a6, -4(sp)	! line 1332-1344
	sw	t3, -8(sp)	! line 1332-1344
	sw	t4, -12(sp)	! line 1332-1344
	sw	t6, -16(sp)	! line 1332-1344
	sw	t5, -20(sp)	! line 1332-1344
	sw	a1, -24(sp)	! line 1332-1344
	sw	t7, -28(sp)	! line 1332-1344
	sw	a0, -32(sp)	! line 1332-1344
	sw	t2, -36(sp)	! line 1332-1344
	sw	a2, -40(sp)	! line 1332-1344
	sw	t1, -44(sp)	! line 1332-1344
	sw	t0, -48(sp)	! line 1332-1344
	bne	a4, s0, beq_else.22366	! line 1332-1344
	lw	a4, 4(a3)	! line 1317
	bne	a4, a5, beq_else.22368	! line 1318-1322
	jal	%zero, beq_cont.22369	! line 1318-1322
beq_else.22368:
	slli	a4, a4, 2	! line 1319
	add	a4, a2, a4	! line 1319
	lw	a4, 0(a4)	! line 1319
	mv	zero, a4	! line 1320
	mv	zero, t2	! line 1320
	sw	a3, -52(sp)	! line 1320
	mv	a2, t2	! line 1320
	mv	a1, a4	! line 1320
	mv	a6, a0	! line 1320
	mv	a0, zero	! line 1320
	subi	sp, sp, 56	! line 1320
	sw	ra, 0(sp)	! line 1320
	lw	tmp, 0(a6)	! line 1320
	jalr	ra, tmp, 0	! line 1320
	lw	ra, 0(sp)	! line 1320
	addi	sp, sp, 56	! line 1320
	lw	t0, -52(sp)	! line 1317
	lw	t1, 8(t0)	! line 1317
	li	t2, -1	! line 1318
	bne	t1, t2, beq_else.22370	! line 1318-1322
	jal	%zero, beq_cont.22371	! line 1318-1322
beq_else.22370:
	slli	t1, t1, 2	! line 1319
	lw	t2, -40(sp)	! line 1319
	add	t1, t2, t1	! line 1319
	lw	t1, 0(t1)	! line 1319
	mv	zero, t1	! line 1320
	lw	t3, -36(sp)	! line 1320
	mv	zero, t3	! line 1320
	lw	a6, -32(sp)	! line 1320
	mv	a2, t3	! line 1320
	mv	a1, t1	! line 1320
	mv	a0, zero	! line 1320
	subi	sp, sp, 56	! line 1320
	sw	ra, 0(sp)	! line 1320
	lw	tmp, 0(a6)	! line 1320
	jalr	ra, tmp, 0	! line 1320
	lw	ra, 0(sp)	! line 1320
	addi	sp, sp, 56	! line 1320
	lw	t0, -52(sp)	! line 1317
	lw	t1, 12(t0)	! line 1317
	li	t2, -1	! line 1318
	bne	t1, t2, beq_else.22372	! line 1318-1322
	jal	%zero, beq_cont.22373	! line 1318-1322
beq_else.22372:
	slli	t1, t1, 2	! line 1319
	lw	t2, -40(sp)	! line 1319
	add	t1, t2, t1	! line 1319
	lw	t1, 0(t1)	! line 1319
	mv	zero, t1	! line 1320
	lw	t3, -36(sp)	! line 1320
	mv	zero, t3	! line 1320
	lw	a6, -32(sp)	! line 1320
	mv	a2, t3	! line 1320
	mv	a1, t1	! line 1320
	mv	a0, zero	! line 1320
	subi	sp, sp, 56	! line 1320
	sw	ra, 0(sp)	! line 1320
	lw	tmp, 0(a6)	! line 1320
	jalr	ra, tmp, 0	! line 1320
	lw	ra, 0(sp)	! line 1320
	addi	sp, sp, 56	! line 1320
	li	t0, 4	! line 1321
	mv	zero, t0	! line 1321
	lw	t1, -52(sp)	! line 1321
	mv	zero, t1	! line 1321
	lw	t2, -36(sp)	! line 1321
	mv	zero, t2	! line 1321
	lw	a6, -28(sp)	! line 1321
	mv	a2, t2	! line 1321
	mv	a1, t1	! line 1321
	mv	a0, t0	! line 1321
	subi	sp, sp, 56	! line 1321
	sw	ra, 0(sp)	! line 1321
	lw	tmp, 0(a6)	! line 1321
	jalr	ra, tmp, 0	! line 1321
	lw	ra, 0(sp)	! line 1321
	addi	sp, sp, 56	! line 1321
beq_cont.22373:
beq_cont.22371:
beq_cont.22369:
	jal	%zero, beq_cont.22367	! line 1332-1344
beq_else.22366:
	slli	a5, a4, 2	! line 904
	add	a5, a1, a5	! line 904
	lw	a5, 0(a5)	! line 904
	lw	s0, 40(a5)	! line 905-917
	flw	f0, 0(s0)	! line 906
	li	s1, 1	! line 907
	flw	f1, 4(s0)	! line 907
	li	s2, 2	! line 908
	flw	f2, 8(s0)	! line 908
	lw	s3, 4(t2)	! line 909-917
	slli	a4, a4, 2	! line 910
	add	a4, s3, a4	! line 910
	lw	a4, 0(a4)	! line 910
	lw	s3, 4(a5)	! line 911-917
	sw	a3, -52(sp)	! line 1337
	bne	s3, s1, beq_else.22374	! line 1337
	lw	s0, 0(t2)	! line 913
	mv	zero, a5	! line 403
	mv	zero, s0	! line 403
	mv	zero, a4	! line 403
	mv	zero, f0	! line 403
	mv	zero, f1	! line 403
	mv	zero, f2	! line 403
	mv	a2, a4	! line 403
	mv	a1, s0	! line 403
	mv	a0, a5	! line 403
	mv	a6, t5	! line 403
	fmv	f10, f2	! line 403
	fmv	f9, f1	! line 403
	fmv	f8, f0	! line 403
	subi	sp, sp, 56	! line 403
	sw	ra, 0(sp)	! line 403
	lw	tmp, 0(a6)	! line 403
	jalr	ra, tmp, 0	! line 403
	lw	ra, 0(sp)	! line 403
	addi	sp, sp, 56	! line 403
	mv	t0, a0	! line 403
	jal	%zero, beq_cont.22375	! line 1337
beq_else.22374:
	bne	s3, s2, beq_else.22376	! line 914-917
	flw	f0, 0(a4)	! line 877
	fisneg	a5, f0	! line 877
	bne	a5, zero, beq_else.22378	! line 877-880
	li	t0, 0	! line 880
	jal	%zero, beq_cont.22379	! line 877-880
beq_else.22378:
	flw	f0, 0(a4)	! line 878
	flw	f1, 12(s0)	! line 878
	fmul	f0, f0, f1	! line 878
	fsw	f0, 0(t6)	! line 878
	li	t0, 1	! line 879
beq_cont.22379:
	jal	%zero, beq_cont.22377	! line 914-917
beq_else.22376:
	mv	zero, a5	! line 917
	mv	zero, a4	! line 917
	mv	zero, s0	! line 917
	mv	zero, f0	! line 917
	mv	zero, f1	! line 917
	mv	zero, f2	! line 917
	mv	a2, s0	! line 917
	mv	a1, a4	! line 917
	mv	a0, a5	! line 917
	mv	a6, t4	! line 917
	fmv	f10, f2	! line 917
	fmv	f9, f1	! line 917
	fmv	f8, f0	! line 917
	subi	sp, sp, 56	! line 917
	sw	ra, 0(sp)	! line 917
	lw	tmp, 0(a6)	! line 917
	jalr	ra, tmp, 0	! line 917
	lw	ra, 0(sp)	! line 917
	addi	sp, sp, 56	! line 917
	mv	t0, a0	! line 917
beq_cont.22377:
beq_cont.22375:
	bne	t0, zero, beq_else.22380	! line 1338-1343
	jal	%zero, beq_cont.22381	! line 1338-1343
beq_else.22380:
	lw	t0, -16(sp)	! line 1339
	flw	f0, 0(t0)	! line 1339
	lw	t1, -8(sp)	! line 1340
	flw	f1, 0(t1)	! line 1340
	fless	t2, f0, f1	! line 1340
	bne	t2, zero, beq_else.22382	! line 1340-1342
	jal	%zero, beq_cont.22383	! line 1340-1342
beq_else.22382:
	lw	t2, -52(sp)	! line 1317
	lw	t3, 4(t2)	! line 1317
	li	t4, -1	! line 1318
	bne	t3, t4, beq_else.22384	! line 1318-1322
	jal	%zero, beq_cont.22385	! line 1318-1322
beq_else.22384:
	slli	t3, t3, 2	! line 1319
	lw	t4, -40(sp)	! line 1319
	add	t3, t4, t3	! line 1319
	lw	t3, 0(t3)	! line 1319
	mv	zero, t3	! line 1320
	lw	t5, -36(sp)	! line 1320
	mv	zero, t5	! line 1320
	lw	a6, -32(sp)	! line 1320
	mv	a2, t5	! line 1320
	mv	a1, t3	! line 1320
	mv	a0, zero	! line 1320
	subi	sp, sp, 56	! line 1320
	sw	ra, 0(sp)	! line 1320
	lw	tmp, 0(a6)	! line 1320
	jalr	ra, tmp, 0	! line 1320
	lw	ra, 0(sp)	! line 1320
	addi	sp, sp, 56	! line 1320
	lw	t0, -52(sp)	! line 1317
	lw	t1, 8(t0)	! line 1317
	li	t2, -1	! line 1318
	bne	t1, t2, beq_else.22386	! line 1318-1322
	jal	%zero, beq_cont.22387	! line 1318-1322
beq_else.22386:
	slli	t1, t1, 2	! line 1319
	lw	t2, -40(sp)	! line 1319
	add	t1, t2, t1	! line 1319
	lw	t1, 0(t1)	! line 1319
	mv	zero, t1	! line 1320
	lw	t3, -36(sp)	! line 1320
	mv	zero, t3	! line 1320
	lw	a6, -32(sp)	! line 1320
	mv	a2, t3	! line 1320
	mv	a1, t1	! line 1320
	mv	a0, zero	! line 1320
	subi	sp, sp, 56	! line 1320
	sw	ra, 0(sp)	! line 1320
	lw	tmp, 0(a6)	! line 1320
	jalr	ra, tmp, 0	! line 1320
	lw	ra, 0(sp)	! line 1320
	addi	sp, sp, 56	! line 1320
	lw	t0, -52(sp)	! line 1317
	lw	t1, 12(t0)	! line 1317
	li	t2, -1	! line 1318
	bne	t1, t2, beq_else.22388	! line 1318-1322
	jal	%zero, beq_cont.22389	! line 1318-1322
beq_else.22388:
	slli	t1, t1, 2	! line 1319
	lw	t2, -40(sp)	! line 1319
	add	t1, t2, t1	! line 1319
	lw	t1, 0(t1)	! line 1319
	mv	zero, t1	! line 1320
	lw	t3, -36(sp)	! line 1320
	mv	zero, t3	! line 1320
	lw	a6, -32(sp)	! line 1320
	mv	a2, t3	! line 1320
	mv	a1, t1	! line 1320
	mv	a0, zero	! line 1320
	subi	sp, sp, 56	! line 1320
	sw	ra, 0(sp)	! line 1320
	lw	tmp, 0(a6)	! line 1320
	jalr	ra, tmp, 0	! line 1320
	lw	ra, 0(sp)	! line 1320
	addi	sp, sp, 56	! line 1320
	li	t0, 4	! line 1321
	mv	zero, t0	! line 1321
	lw	t1, -52(sp)	! line 1321
	mv	zero, t1	! line 1321
	lw	t2, -36(sp)	! line 1321
	mv	zero, t2	! line 1321
	lw	a6, -28(sp)	! line 1321
	mv	a2, t2	! line 1321
	mv	a1, t1	! line 1321
	mv	a0, t0	! line 1321
	subi	sp, sp, 56	! line 1321
	sw	ra, 0(sp)	! line 1321
	lw	tmp, 0(a6)	! line 1321
	jalr	ra, tmp, 0	! line 1321
	lw	ra, 0(sp)	! line 1321
	addi	sp, sp, 56	! line 1321
beq_cont.22389:
beq_cont.22387:
beq_cont.22385:
beq_cont.22383:
beq_cont.22381:
beq_cont.22367:
	li	t0, 1	! line 1345
	lw	t1, -48(sp)	! line 1345
	addi	t1, t1, 1	! line 1345
	slli	t2, t1, 2	! line 1327
	lw	t3, -44(sp)	! line 1327
	add	t2, t3, t2	! line 1327
	lw	t2, 0(t2)	! line 1327
	lw	t4, 0(t2)	! line 1328
	li	t5, -1	! line 1329
	bne	t4, t5, beq_else.22390	! line 1329-1346
	ret
beq_else.22390:
	li	t6, 99	! line 1332
	sw	t1, -56(sp)	! line 1332-1344
	bne	t4, t6, beq_else.22392	! line 1332-1344
	lw	t0, 4(t2)	! line 1317
	bne	t0, t5, beq_else.22394	! line 1318-1322
	jal	%zero, beq_cont.22395	! line 1318-1322
beq_else.22394:
	slli	t0, t0, 2	! line 1319
	lw	t4, -40(sp)	! line 1319
	add	t0, t4, t0	! line 1319
	lw	t0, 0(t0)	! line 1319
	mv	zero, t0	! line 1320
	lw	t5, -36(sp)	! line 1320
	mv	zero, t5	! line 1320
	lw	a6, -32(sp)	! line 1320
	sw	t2, -60(sp)	! line 1320
	mv	a2, t5	! line 1320
	mv	a1, t0	! line 1320
	mv	a0, zero	! line 1320
	subi	sp, sp, 64	! line 1320
	sw	ra, 0(sp)	! line 1320
	lw	tmp, 0(a6)	! line 1320
	jalr	ra, tmp, 0	! line 1320
	lw	ra, 0(sp)	! line 1320
	addi	sp, sp, 64	! line 1320
	lw	t0, -60(sp)	! line 1317
	lw	t1, 8(t0)	! line 1317
	li	t2, -1	! line 1318
	bne	t1, t2, beq_else.22396	! line 1318-1322
	jal	%zero, beq_cont.22397	! line 1318-1322
beq_else.22396:
	slli	t1, t1, 2	! line 1319
	lw	t2, -40(sp)	! line 1319
	add	t1, t2, t1	! line 1319
	lw	t1, 0(t1)	! line 1319
	mv	zero, t1	! line 1320
	lw	t2, -36(sp)	! line 1320
	mv	zero, t2	! line 1320
	lw	a6, -32(sp)	! line 1320
	mv	a2, t2	! line 1320
	mv	a1, t1	! line 1320
	mv	a0, zero	! line 1320
	subi	sp, sp, 64	! line 1320
	sw	ra, 0(sp)	! line 1320
	lw	tmp, 0(a6)	! line 1320
	jalr	ra, tmp, 0	! line 1320
	lw	ra, 0(sp)	! line 1320
	addi	sp, sp, 64	! line 1320
	li	t0, 3	! line 1321
	mv	zero, t0	! line 1321
	lw	t1, -60(sp)	! line 1321
	mv	zero, t1	! line 1321
	lw	t2, -36(sp)	! line 1321
	mv	zero, t2	! line 1321
	lw	a6, -28(sp)	! line 1321
	mv	a2, t2	! line 1321
	mv	a1, t1	! line 1321
	mv	a0, t0	! line 1321
	subi	sp, sp, 64	! line 1321
	sw	ra, 0(sp)	! line 1321
	lw	tmp, 0(a6)	! line 1321
	jalr	ra, tmp, 0	! line 1321
	lw	ra, 0(sp)	! line 1321
	addi	sp, sp, 64	! line 1321
beq_cont.22397:
beq_cont.22395:
	jal	%zero, beq_cont.22393	! line 1332-1344
beq_else.22392:
	slli	t5, t4, 2	! line 904
	lw	t6, -24(sp)	! line 904
	add	t5, t6, t5	! line 904
	lw	t5, 0(t5)	! line 904
	lw	t6, 40(t5)	! line 905-917
	flw	f0, 0(t6)	! line 906
	flw	f1, 4(t6)	! line 907
	li	t7, 2	! line 908
	flw	f2, 8(t6)	! line 908
	lw	a0, -36(sp)	! line 909-917
	lw	a1, 4(a0)	! line 909-917
	slli	t4, t4, 2	! line 910
	add	t4, a1, t4	! line 910
	lw	t4, 0(t4)	! line 910
	lw	a1, 4(t5)	! line 911-917
	sw	t2, -60(sp)	! line 1337
	bne	a1, t0, beq_else.22398	! line 1337
	lw	t0, 0(a0)	! line 913
	mv	zero, t5	! line 403
	mv	zero, t0	! line 403
	mv	zero, t4	! line 403
	mv	zero, f0	! line 403
	mv	zero, f1	! line 403
	mv	zero, f2	! line 403
	lw	a6, -20(sp)	! line 403
	mv	a2, t4	! line 403
	mv	a1, t0	! line 403
	mv	a0, t5	! line 403
	fmv	f10, f2	! line 403
	fmv	f9, f1	! line 403
	fmv	f8, f0	! line 403
	subi	sp, sp, 64	! line 403
	sw	ra, 0(sp)	! line 403
	lw	tmp, 0(a6)	! line 403
	jalr	ra, tmp, 0	! line 403
	lw	ra, 0(sp)	! line 403
	addi	sp, sp, 64	! line 403
	mv	t0, a0	! line 403
	jal	%zero, beq_cont.22399	! line 1337
beq_else.22398:
	bne	a1, t7, beq_else.22400	! line 914-917
	flw	f0, 0(t4)	! line 877
	fisneg	t0, f0	! line 877
	bne	t0, zero, beq_else.22402	! line 877-880
	li	t0, 0	! line 880
	jal	%zero, beq_cont.22403	! line 877-880
beq_else.22402:
	flw	f0, 0(t4)	! line 878
	flw	f1, 12(t6)	! line 878
	fmul	f0, f0, f1	! line 878
	lw	t0, -16(sp)	! line 878
	fsw	f0, 0(t0)	! line 878
	li	t0, 1	! line 879
beq_cont.22403:
	jal	%zero, beq_cont.22401	! line 914-917
beq_else.22400:
	mv	zero, t5	! line 917
	mv	zero, t4	! line 917
	mv	zero, t6	! line 917
	mv	zero, f0	! line 917
	mv	zero, f1	! line 917
	mv	zero, f2	! line 917
	lw	a6, -12(sp)	! line 917
	mv	a2, t6	! line 917
	mv	a1, t4	! line 917
	mv	a0, t5	! line 917
	fmv	f10, f2	! line 917
	fmv	f9, f1	! line 917
	fmv	f8, f0	! line 917
	subi	sp, sp, 64	! line 917
	sw	ra, 0(sp)	! line 917
	lw	tmp, 0(a6)	! line 917
	jalr	ra, tmp, 0	! line 917
	lw	ra, 0(sp)	! line 917
	addi	sp, sp, 64	! line 917
	mv	t0, a0	! line 917
beq_cont.22401:
beq_cont.22399:
	bne	t0, zero, beq_else.22404	! line 1338-1343
	jal	%zero, beq_cont.22405	! line 1338-1343
beq_else.22404:
	lw	t0, -16(sp)	! line 1339
	flw	f0, 0(t0)	! line 1339
	lw	t0, -8(sp)	! line 1340
	flw	f1, 0(t0)	! line 1340
	fless	t0, f0, f1	! line 1340
	bne	t0, zero, beq_else.22406	! line 1340-1342
	jal	%zero, beq_cont.22407	! line 1340-1342
beq_else.22406:
	lw	t0, -60(sp)	! line 1317
	lw	t1, 4(t0)	! line 1317
	li	t2, -1	! line 1318
	bne	t1, t2, beq_else.22408	! line 1318-1322
	jal	%zero, beq_cont.22409	! line 1318-1322
beq_else.22408:
	slli	t1, t1, 2	! line 1319
	lw	t2, -40(sp)	! line 1319
	add	t1, t2, t1	! line 1319
	lw	t1, 0(t1)	! line 1319
	mv	zero, t1	! line 1320
	lw	t3, -36(sp)	! line 1320
	mv	zero, t3	! line 1320
	lw	a6, -32(sp)	! line 1320
	mv	a2, t3	! line 1320
	mv	a1, t1	! line 1320
	mv	a0, zero	! line 1320
	subi	sp, sp, 64	! line 1320
	sw	ra, 0(sp)	! line 1320
	lw	tmp, 0(a6)	! line 1320
	jalr	ra, tmp, 0	! line 1320
	lw	ra, 0(sp)	! line 1320
	addi	sp, sp, 64	! line 1320
	lw	t0, -60(sp)	! line 1317
	lw	t1, 8(t0)	! line 1317
	li	t2, -1	! line 1318
	bne	t1, t2, beq_else.22410	! line 1318-1322
	jal	%zero, beq_cont.22411	! line 1318-1322
beq_else.22410:
	slli	t1, t1, 2	! line 1319
	lw	t2, -40(sp)	! line 1319
	add	t1, t2, t1	! line 1319
	lw	t1, 0(t1)	! line 1319
	mv	zero, t1	! line 1320
	lw	t2, -36(sp)	! line 1320
	mv	zero, t2	! line 1320
	lw	a6, -32(sp)	! line 1320
	mv	a2, t2	! line 1320
	mv	a1, t1	! line 1320
	mv	a0, zero	! line 1320
	subi	sp, sp, 64	! line 1320
	sw	ra, 0(sp)	! line 1320
	lw	tmp, 0(a6)	! line 1320
	jalr	ra, tmp, 0	! line 1320
	lw	ra, 0(sp)	! line 1320
	addi	sp, sp, 64	! line 1320
	li	t0, 3	! line 1321
	mv	zero, t0	! line 1321
	lw	t1, -60(sp)	! line 1321
	mv	zero, t1	! line 1321
	lw	t2, -36(sp)	! line 1321
	mv	zero, t2	! line 1321
	lw	a6, -28(sp)	! line 1321
	mv	a2, t2	! line 1321
	mv	a1, t1	! line 1321
	mv	a0, t0	! line 1321
	subi	sp, sp, 64	! line 1321
	sw	ra, 0(sp)	! line 1321
	lw	tmp, 0(a6)	! line 1321
	jalr	ra, tmp, 0	! line 1321
	lw	ra, 0(sp)	! line 1321
	addi	sp, sp, 64	! line 1321
beq_cont.22411:
beq_cont.22409:
beq_cont.22407:
beq_cont.22405:
beq_cont.22393:
	lw	t0, -56(sp)	! line 1345
	addi	t0, t0, 1	! line 1345
	mv	zero, t0	! line 1345
	lw	t1, -44(sp)	! line 1345
	mv	zero, t1	! line 1345
	lw	t2, -36(sp)	! line 1345
	mv	zero, t2	! line 1345
	lw	a6, -4(sp)	! line 1345
	mv	a2, t2	! line 1345
	mv	a1, t1	! line 1345
	mv	a0, t0	! line 1345
	lw	tmp, 0(a6)	! line 1345
	jalr	%zero, tmp, 0	! line 1345
judge_intersection_fast.2842:
	lw	t1, 40(a6)	! line 0
	lw	t2, 36(a6)	! line 0
	lw	t3, 32(a6)	! line 0
	lw	t4, 28(a6)	! line 0
	lw	t5, 24(a6)	! line 0
	lw	t6, 20(a6)	! line 0
	lw	t7, 16(a6)	! line 0
	lw	a0, 12(a6)	! line 0
	lw	a1, 8(a6)	! line 0
	lw	a2, 4(a6)	! line 0
	la	tmp, l.15747
	flw	f0, 0(tmp)	! line 1352
	fsw	f0, 0(t2)	! line 1352
	lw	a0, 0(a0)	! line 1353
	lw	a3, 0(a0)	! line 1327
	lw	a4, 0(a3)	! line 1328
	li	a5, -1	! line 1329
	sw	t2, -4(sp)	! line 1353
	bne	a4, a5, beq_else.22412	! line 1353
	jal	%zero, beq_cont.22413	! line 1353
beq_else.22412:
	li	a6, 99	! line 1332
	sw	t1, -8(sp)	! line 1332-1344
	sw	t0, -12(sp)	! line 1332-1344
	sw	a0, -16(sp)	! line 1332-1344
	bne	a4, a6, beq_else.22414	! line 1332-1344
	lw	t3, 4(a3)	! line 1317
	bne	t3, a5, beq_else.22416	! line 1318-1322
	jal	%zero, beq_cont.22417	! line 1318-1322
beq_else.22416:
	slli	t3, t3, 2	! line 1319
	add	t3, a2, t3	! line 1319
	lw	t3, 0(t3)	! line 1319
	mv	zero, t3	! line 1320
	mv	zero, t0	! line 1320
	sw	t6, -20(sp)	! line 1320
	sw	t7, -24(sp)	! line 1320
	sw	a2, -28(sp)	! line 1320
	sw	a3, -32(sp)	! line 1320
	mv	a2, t0	! line 1320
	mv	a1, t3	! line 1320
	mv	a0, zero	! line 1320
	mv	a6, t7	! line 1320
	subi	sp, sp, 40	! line 1320
	sw	ra, 0(sp)	! line 1320
	lw	tmp, 0(a6)	! line 1320
	jalr	ra, tmp, 0	! line 1320
	lw	ra, 0(sp)	! line 1320
	addi	sp, sp, 40	! line 1320
	lw	t0, -32(sp)	! line 1317
	lw	t1, 8(t0)	! line 1317
	li	t2, -1	! line 1318
	bne	t1, t2, beq_else.22418	! line 1318-1322
	jal	%zero, beq_cont.22419	! line 1318-1322
beq_else.22418:
	slli	t1, t1, 2	! line 1319
	lw	t2, -28(sp)	! line 1319
	add	t1, t2, t1	! line 1319
	lw	t1, 0(t1)	! line 1319
	mv	zero, t1	! line 1320
	lw	t2, -12(sp)	! line 1320
	mv	zero, t2	! line 1320
	lw	a6, -24(sp)	! line 1320
	mv	a2, t2	! line 1320
	mv	a1, t1	! line 1320
	mv	a0, zero	! line 1320
	subi	sp, sp, 40	! line 1320
	sw	ra, 0(sp)	! line 1320
	lw	tmp, 0(a6)	! line 1320
	jalr	ra, tmp, 0	! line 1320
	lw	ra, 0(sp)	! line 1320
	addi	sp, sp, 40	! line 1320
	li	t0, 3	! line 1321
	mv	zero, t0	! line 1321
	lw	t1, -32(sp)	! line 1321
	mv	zero, t1	! line 1321
	lw	t2, -12(sp)	! line 1321
	mv	zero, t2	! line 1321
	lw	a6, -20(sp)	! line 1321
	mv	a2, t2	! line 1321
	mv	a1, t1	! line 1321
	mv	a0, t0	! line 1321
	subi	sp, sp, 40	! line 1321
	sw	ra, 0(sp)	! line 1321
	lw	tmp, 0(a6)	! line 1321
	jalr	ra, tmp, 0	! line 1321
	lw	ra, 0(sp)	! line 1321
	addi	sp, sp, 40	! line 1321
beq_cont.22419:
beq_cont.22417:
	jal	%zero, beq_cont.22415	! line 1332-1344
beq_else.22414:
	slli	a5, a4, 2	! line 904
	add	a1, a1, a5	! line 904
	lw	a1, 0(a1)	! line 904
	lw	a5, 40(a1)	! line 905-917
	flw	f0, 0(a5)	! line 906
	li	a6, 1	! line 907
	flw	f1, 4(a5)	! line 907
	li	s0, 2	! line 908
	flw	f2, 8(a5)	! line 908
	lw	s1, 4(t0)	! line 909-917
	slli	a4, a4, 2	! line 910
	add	a4, s1, a4	! line 910
	lw	a4, 0(a4)	! line 910
	lw	s1, 4(a1)	! line 911-917
	sw	t6, -20(sp)	! line 1337
	sw	t7, -24(sp)	! line 1337
	sw	a2, -28(sp)	! line 1337
	sw	a3, -32(sp)	! line 1337
	sw	t5, -36(sp)	! line 1337
	bne	s1, a6, beq_else.22420	! line 1337
	lw	t3, 0(t0)	! line 913
	mv	zero, a1	! line 403
	mv	zero, t3	! line 403
	mv	zero, a4	! line 403
	mv	zero, f0	! line 403
	mv	zero, f1	! line 403
	mv	zero, f2	! line 403
	mv	a2, a4	! line 403
	mv	a0, a1	! line 403
	mv	a6, t4	! line 403
	mv	a1, t3	! line 403
	fmv	f10, f2	! line 403
	fmv	f9, f1	! line 403
	fmv	f8, f0	! line 403
	subi	sp, sp, 40	! line 403
	sw	ra, 0(sp)	! line 403
	lw	tmp, 0(a6)	! line 403
	jalr	ra, tmp, 0	! line 403
	lw	ra, 0(sp)	! line 403
	addi	sp, sp, 40	! line 403
	mv	t0, a0	! line 403
	jal	%zero, beq_cont.22421	! line 1337
beq_else.22420:
	bne	s1, s0, beq_else.22422	! line 914-917
	flw	f0, 0(a4)	! line 877
	fisneg	t3, f0	! line 877
	bne	t3, zero, beq_else.22424	! line 877-880
	li	t0, 0	! line 880
	jal	%zero, beq_cont.22425	! line 877-880
beq_else.22424:
	flw	f0, 0(a4)	! line 878
	flw	f1, 12(a5)	! line 878
	fmul	f0, f0, f1	! line 878
	fsw	f0, 0(t5)	! line 878
	li	t0, 1	! line 879
beq_cont.22425:
	jal	%zero, beq_cont.22423	! line 914-917
beq_else.22422:
	mv	zero, a1	! line 917
	mv	zero, a4	! line 917
	mv	zero, a5	! line 917
	mv	zero, f0	! line 917
	mv	zero, f1	! line 917
	mv	zero, f2	! line 917
	mv	a2, a5	! line 917
	mv	a0, a1	! line 917
	mv	a6, t3	! line 917
	mv	a1, a4	! line 917
	fmv	f10, f2	! line 917
	fmv	f9, f1	! line 917
	fmv	f8, f0	! line 917
	subi	sp, sp, 40	! line 917
	sw	ra, 0(sp)	! line 917
	lw	tmp, 0(a6)	! line 917
	jalr	ra, tmp, 0	! line 917
	lw	ra, 0(sp)	! line 917
	addi	sp, sp, 40	! line 917
	mv	t0, a0	! line 917
beq_cont.22423:
beq_cont.22421:
	bne	t0, zero, beq_else.22426	! line 1338-1343
	jal	%zero, beq_cont.22427	! line 1338-1343
beq_else.22426:
	lw	t0, -36(sp)	! line 1339
	flw	f0, 0(t0)	! line 1339
	lw	t0, -4(sp)	! line 1340
	flw	f1, 0(t0)	! line 1340
	fless	t1, f0, f1	! line 1340
	bne	t1, zero, beq_else.22428	! line 1340-1342
	jal	%zero, beq_cont.22429	! line 1340-1342
beq_else.22428:
	lw	t1, -32(sp)	! line 1317
	lw	t2, 4(t1)	! line 1317
	li	t3, -1	! line 1318
	bne	t2, t3, beq_else.22430	! line 1318-1322
	jal	%zero, beq_cont.22431	! line 1318-1322
beq_else.22430:
	slli	t2, t2, 2	! line 1319
	lw	t3, -28(sp)	! line 1319
	add	t2, t3, t2	! line 1319
	lw	t2, 0(t2)	! line 1319
	mv	zero, t2	! line 1320
	lw	t4, -12(sp)	! line 1320
	mv	zero, t4	! line 1320
	lw	a6, -24(sp)	! line 1320
	mv	a2, t4	! line 1320
	mv	a1, t2	! line 1320
	mv	a0, zero	! line 1320
	subi	sp, sp, 40	! line 1320
	sw	ra, 0(sp)	! line 1320
	lw	tmp, 0(a6)	! line 1320
	jalr	ra, tmp, 0	! line 1320
	lw	ra, 0(sp)	! line 1320
	addi	sp, sp, 40	! line 1320
	lw	t0, -32(sp)	! line 1317
	lw	t1, 8(t0)	! line 1317
	li	t2, -1	! line 1318
	bne	t1, t2, beq_else.22432	! line 1318-1322
	jal	%zero, beq_cont.22433	! line 1318-1322
beq_else.22432:
	slli	t1, t1, 2	! line 1319
	lw	t2, -28(sp)	! line 1319
	add	t1, t2, t1	! line 1319
	lw	t1, 0(t1)	! line 1319
	mv	zero, t1	! line 1320
	lw	t2, -12(sp)	! line 1320
	mv	zero, t2	! line 1320
	lw	a6, -24(sp)	! line 1320
	mv	a2, t2	! line 1320
	mv	a1, t1	! line 1320
	mv	a0, zero	! line 1320
	subi	sp, sp, 40	! line 1320
	sw	ra, 0(sp)	! line 1320
	lw	tmp, 0(a6)	! line 1320
	jalr	ra, tmp, 0	! line 1320
	lw	ra, 0(sp)	! line 1320
	addi	sp, sp, 40	! line 1320
	li	t0, 3	! line 1321
	mv	zero, t0	! line 1321
	lw	t1, -32(sp)	! line 1321
	mv	zero, t1	! line 1321
	lw	t2, -12(sp)	! line 1321
	mv	zero, t2	! line 1321
	lw	a6, -20(sp)	! line 1321
	mv	a2, t2	! line 1321
	mv	a1, t1	! line 1321
	mv	a0, t0	! line 1321
	subi	sp, sp, 40	! line 1321
	sw	ra, 0(sp)	! line 1321
	lw	tmp, 0(a6)	! line 1321
	jalr	ra, tmp, 0	! line 1321
	lw	ra, 0(sp)	! line 1321
	addi	sp, sp, 40	! line 1321
beq_cont.22433:
beq_cont.22431:
beq_cont.22429:
beq_cont.22427:
beq_cont.22415:
	li	t0, 1	! line 1345
	mv	zero, t0	! line 1345
	lw	t1, -16(sp)	! line 1345
	mv	zero, t1	! line 1345
	lw	t2, -12(sp)	! line 1345
	mv	zero, t2	! line 1345
	lw	a6, -8(sp)	! line 1345
	mv	a2, t2	! line 1345
	mv	a1, t1	! line 1345
	mv	a0, t0	! line 1345
	subi	sp, sp, 40	! line 1345
	sw	ra, 0(sp)	! line 1345
	lw	tmp, 0(a6)	! line 1345
	jalr	ra, tmp, 0	! line 1345
	lw	ra, 0(sp)	! line 1345
	addi	sp, sp, 40	! line 1345
beq_cont.22413:
	lw	t0, -4(sp)	! line 1354
	flw	f0, 0(t0)	! line 1354
	la	tmp, l.15308
	flw	f1, 0(tmp)	! line 1356
	fless	t0, f1, f0	! line 1356
	bne	t0, zero, beq_else.22434	! line 1356-1358
	li	a0, 0	! line 1358
	ret
beq_else.22434:
	la	tmp, l.15805
	flw	f1, 0(tmp)	! line 1357
	fless	a0, f0, f1	! line 1357
	ret
get_nvector_second.2848:
	lw	t1, 8(a6)	! line 0
	lw	t2, 4(a6)	! line 0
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
	bne	t2, zero, beq_else.22435	! line 1394-1402
	fsw	f3, 0(t1)	! line 1395
	fsw	f4, 4(t1)	! line 1396
	fsw	f5, 8(t1)	! line 1397
	jal	%zero, beq_cont.22436	! line 1394-1402
beq_else.22435:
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
beq_cont.22436:
	lw	t0, 24(t0)	! line 1403
	mv	zero, t1	! line 157
	mv	zero, t0	! line 157
	mv	a1, t0	! line 157
	mv	a0, t1	! line 157
	jal	%zero, 	vecunit_sgn.2559	! line 157
get_nvector.2850:
	lw	t2, 12(a6)	! line 0
	lw	t3, 8(a6)	! line 0
	lw	a6, 4(a6)	! line 0
	lw	t4, 4(t0)	! line 1408-1414
	li	t5, 1	! line 1409
	bne	t4, t5, beq_else.22437	! line 1409-1414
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
	bne	t1, zero, beq_else.22438	! line 1373
	fispos	t1, f0	! line 21
	bne	t1, zero, beq_else.22440	! line 21-22
	la	tmp, l.14483
	flw	f0, 0(tmp)	! line 22
	jal	%zero, beq_cont.22441	! line 21-22
beq_else.22440:
	la	tmp, l.14389
	flw	f0, 0(tmp)	! line 21
beq_cont.22441:
	jal	%zero, beq_cont.22439	! line 1373
beq_else.22438:
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 20
beq_cont.22439:
	fneg	f0, f0	! line 1373
	slli	t0, t0, 2	! line 1373
	add	t0, t2, t0	! line 1373
	fsw	f0, 0(t0)	! line 1373
	ret
beq_else.22437:
	li	t1, 2	! line 1411
	bne	t4, t1, beq_else.22443	! line 1411-1414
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
beq_else.22443:
	mv	zero, t0	! line 1414
	mv	a0, t0	! line 1414
	lw	tmp, 0(a6)	! line 1414
	jalr	%zero, tmp, 0	! line 1414
utexture.2853:
	lw	t2, 12(a6)	! line 0
	flw	f0, 8(a6)	! line 0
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
	bne	t3, t4, beq_else.22445	! line 1427-1491
	flw	f0, 0(t1)	! line 1430
	lw	t3, 20(t0)	! line 1430
	flw	f1, 0(t3)	! line 1430
	fsub	f0, f0, f1	! line 1430
	la	tmp, l.15925
	flw	f1, 0(tmp)	! line 1432
	fmul	f1, f1, f0	! line 1432
	floor	f1, f1	! line 1432
	la	tmp, l.15926
	flw	f2, 0(tmp)	! line 1432
	fmul	f1, f1, f2	! line 1432
	fsub	f0, f0, f1	! line 1433
	la	tmp, l.15881
	flw	f1, 0(tmp)	! line 1433
	fless	t3, f0, f1	! line 1432-1433
	flw	f0, 8(t1)	! line 1435
	lw	t0, 20(t0)	! line 1435
	flw	f1, 8(t0)	! line 1435
	fsub	f0, f0, f1	! line 1435
	la	tmp, l.15925
	flw	f1, 0(tmp)	! line 1437
	fmul	f1, f1, f0	! line 1437
	floor	f1, f1	! line 1437
	la	tmp, l.15926
	flw	f2, 0(tmp)	! line 1437
	fmul	f1, f1, f2	! line 1437
	fsub	f0, f0, f1	! line 1438
	la	tmp, l.15881
	flw	f1, 0(tmp)	! line 1438
	fless	t0, f0, f1	! line 1437-1438
	bne	t3, zero, beq_else.22446	! line 1441-1443
	bne	t0, zero, beq_else.22448	! line 1443
	la	tmp, l.15873
	flw	f0, 0(tmp)	! line 1443
	jal	%zero, beq_cont.22449	! line 1443
beq_else.22448:
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1443
beq_cont.22449:
	jal	%zero, beq_cont.22447	! line 1441-1443
beq_else.22446:
	bne	t0, zero, beq_else.22450	! line 1442
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1442
	jal	%zero, beq_cont.22451	! line 1442
beq_else.22450:
	la	tmp, l.15873
	flw	f0, 0(tmp)	! line 1442
beq_cont.22451:
beq_cont.22447:
	fsw	f0, 4(t2)	! line 1440-1443
	ret
beq_else.22445:
	li	t4, 2	! line 1445
	bne	t3, t4, beq_else.22453	! line 1445-1491
	flw	f1, 4(t1)	! line 1448
	la	tmp, l.15903
	flw	f2, 0(tmp)	! line 1448
	fmul	f1, f1, f2	! line 1448
	la	tmp, l.14330
	flw	f2, 0(tmp)	! line 28
	fless	t0, f2, f1	! line 45
	sw	t2, -4(sp)	! line 45
	fsw	f0, -8(sp)	! line 45
	bne	t0, zero, beq_else.22454	! line 45
	la	tmp, l.14332
	flw	f3, 0(tmp)	! line 28
	fadd	f1, f3, f1	! line 28
	fless	t0, f2, f1	! line 28
	bne	t0, zero, beq_else.22456	! line 28
	fadd	f1, f3, f1	! line 28
	mv	zero, f1	! line 28
	mv	tmp, ra	! line 28
	fmv	f8, f1	! line 28
	subi	sp, sp, 16	! line 28
	sw	ra, 0(sp)	! line 28
	jal	ra, normalize.2514	! line 28
	lw	ra, 0(sp)	! line 28
	addi	sp, sp, 16	! line 28
	fmv	f0, f8	! line 28
	jal	%zero, beq_cont.22457	! line 28
beq_else.22456:
	fless	t0, f3, f1	! line 29-30
	bne	t0, zero, beq_else.22458	! line 29-30
	fmv	f0, f1	! line 30
	jal	%zero, beq_cont.22459	! line 29-30
beq_else.22458:
	fsub	f1, f1, f3	! line 29
	mv	zero, f1	! line 29
	mv	tmp, ra	! line 29
	fmv	f8, f1	! line 29
	subi	sp, sp, 16	! line 29
	sw	ra, 0(sp)	! line 29
	jal	ra, normalize.2514	! line 29
	lw	ra, 0(sp)	! line 29
	addi	sp, sp, 16	! line 29
	fmv	f0, f8	! line 29
beq_cont.22459:
beq_cont.22457:
	jal	%zero, beq_cont.22455	! line 45
beq_else.22454:
	la	tmp, l.14332
	flw	f3, 0(tmp)	! line 29
	fless	t0, f3, f1	! line 29-30
	bne	t0, zero, beq_else.22460	! line 29-30
	fmv	f0, f1	! line 30
	jal	%zero, beq_cont.22461	! line 29-30
beq_else.22460:
	fsub	f1, f1, f3	! line 29
	fless	t0, f2, f1	! line 29
	bne	t0, zero, beq_else.22462	! line 29
	fadd	f1, f3, f1	! line 28
	mv	zero, f1	! line 28
	mv	tmp, ra	! line 28
	fmv	f8, f1	! line 28
	subi	sp, sp, 16	! line 28
	sw	ra, 0(sp)	! line 28
	jal	ra, normalize.2514	! line 28
	lw	ra, 0(sp)	! line 28
	addi	sp, sp, 16	! line 28
	fmv	f0, f8	! line 28
	jal	%zero, beq_cont.22463	! line 29
beq_else.22462:
	fless	t0, f3, f1	! line 29-30
	bne	t0, zero, beq_else.22464	! line 29-30
	fmv	f0, f1	! line 30
	jal	%zero, beq_cont.22465	! line 29-30
beq_else.22464:
	fsub	f1, f1, f3	! line 29
	mv	zero, f1	! line 29
	mv	tmp, ra	! line 29
	fmv	f8, f1	! line 29
	subi	sp, sp, 16	! line 29
	sw	ra, 0(sp)	! line 29
	jal	ra, normalize.2514	! line 29
	lw	ra, 0(sp)	! line 29
	addi	sp, sp, 16	! line 29
	fmv	f0, f8	! line 29
beq_cont.22465:
beq_cont.22463:
beq_cont.22461:
beq_cont.22455:
	flw	f1, -8(sp)	! line 1448
	fless	t0, f0, f1	! line 1448
	bne	t0, zero, beq_else.22466	! line 1448
	fsub	f0, f0, f1	! line 41
	la	tmp, l.14388
	flw	f2, 0(tmp)	! line 37
	fless	t0, f0, f2	! line 41
	bne	t0, zero, beq_else.22468	! line 41
	fsub	f0, f1, f0	! line 37
	mv	zero, f0	! line 37
	mv	tmp, ra	! line 37
	fmv	f8, f0	! line 37
	subi	sp, sp, 16	! line 37
	sw	ra, 0(sp)	! line 37
	jal	ra, sin_reduce_to_pi_quarter.2516	! line 37
	lw	ra, 0(sp)	! line 37
	addi	sp, sp, 16	! line 37
	fmv	f0, f8	! line 37
	jal	%zero, beq_cont.22469	! line 41
beq_else.22468:
	mv	zero, f0	! line 38
	mv	tmp, ra	! line 38
	fmv	f8, f0	! line 38
	subi	sp, sp, 16	! line 38
	sw	ra, 0(sp)	! line 38
	jal	ra, sin_reduce_to_pi_quarter.2516	! line 38
	lw	ra, 0(sp)	! line 38
	addi	sp, sp, 16	! line 38
	fmv	f0, f8	! line 38
beq_cont.22469:
	fneg	f0, f0	! line 41
	jal	%zero, beq_cont.22467	! line 1448
beq_else.22466:
	la	tmp, l.14388
	flw	f2, 0(tmp)	! line 37
	fless	t0, f0, f2	! line 37-38
	bne	t0, zero, beq_else.22470	! line 37-38
	fsub	f0, f1, f0	! line 37
	mv	zero, f0	! line 37
	mv	tmp, ra	! line 37
	fmv	f8, f0	! line 37
	subi	sp, sp, 16	! line 37
	sw	ra, 0(sp)	! line 37
	jal	ra, sin_reduce_to_pi_quarter.2516	! line 37
	lw	ra, 0(sp)	! line 37
	addi	sp, sp, 16	! line 37
	fmv	f0, f8	! line 37
	jal	%zero, beq_cont.22471	! line 37-38
beq_else.22470:
	mv	zero, f0	! line 38
	mv	tmp, ra	! line 38
	fmv	f8, f0	! line 38
	subi	sp, sp, 16	! line 38
	sw	ra, 0(sp)	! line 38
	jal	ra, sin_reduce_to_pi_quarter.2516	! line 38
	lw	ra, 0(sp)	! line 38
	addi	sp, sp, 16	! line 38
	fmv	f0, f8	! line 38
beq_cont.22471:
beq_cont.22467:
	fsqr	f0, f0	! line 1448
	la	tmp, l.15873
	flw	f1, 0(tmp)	! line 1449
	fmul	f1, f1, f0	! line 1449
	lw	t0, -4(sp)	! line 1449
	fsw	f1, 0(t0)	! line 1449
	la	tmp, l.15873
	flw	f1, 0(tmp)	! line 1450
	la	tmp, l.14389
	flw	f2, 0(tmp)	! line 1450
	fsub	f0, f2, f0	! line 1450
	fmul	f0, f1, f0	! line 1450
	fsw	f0, 4(t0)	! line 1450
	ret
beq_else.22453:
	li	t4, 3	! line 1452
	bne	t3, t4, beq_else.22473	! line 1452-1491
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
	la	tmp, l.15881
	flw	f2, 0(tmp)	! line 1457
	finv	f2, f2	! line 1457
	fmul	f1, f1, f2	! line 1457
	floor	f2, f1	! line 1458
	fsub	f1, f1, f2	! line 1458
	la	tmp, l.15861
	flw	f2, 0(tmp)	! line 1458
	fmul	f1, f1, f2	! line 1458
	la	tmp, l.14330
	flw	f2, 0(tmp)	! line 28
	fless	t0, f2, f1	! line 61
	sw	t2, -4(sp)	! line 61
	fsw	f0, -8(sp)	! line 61
	bne	t0, zero, beq_else.22474	! line 61
	la	tmp, l.14332
	flw	f3, 0(tmp)	! line 28
	fadd	f1, f3, f1	! line 28
	fless	t0, f2, f1	! line 28
	bne	t0, zero, beq_else.22476	! line 28
	fadd	f1, f3, f1	! line 28
	mv	zero, f1	! line 28
	mv	tmp, ra	! line 28
	fmv	f8, f1	! line 28
	subi	sp, sp, 16	! line 28
	sw	ra, 0(sp)	! line 28
	jal	ra, normalize.2514	! line 28
	lw	ra, 0(sp)	! line 28
	addi	sp, sp, 16	! line 28
	fmv	f0, f8	! line 28
	jal	%zero, beq_cont.22477	! line 28
beq_else.22476:
	fless	t0, f3, f1	! line 29-30
	bne	t0, zero, beq_else.22478	! line 29-30
	fmv	f0, f1	! line 30
	jal	%zero, beq_cont.22479	! line 29-30
beq_else.22478:
	fsub	f1, f1, f3	! line 29
	mv	zero, f1	! line 29
	mv	tmp, ra	! line 29
	fmv	f8, f1	! line 29
	subi	sp, sp, 16	! line 29
	sw	ra, 0(sp)	! line 29
	jal	ra, normalize.2514	! line 29
	lw	ra, 0(sp)	! line 29
	addi	sp, sp, 16	! line 29
	fmv	f0, f8	! line 29
beq_cont.22479:
beq_cont.22477:
	jal	%zero, beq_cont.22475	! line 61
beq_else.22474:
	la	tmp, l.14332
	flw	f3, 0(tmp)	! line 29
	fless	t0, f3, f1	! line 29-30
	bne	t0, zero, beq_else.22480	! line 29-30
	fmv	f0, f1	! line 30
	jal	%zero, beq_cont.22481	! line 29-30
beq_else.22480:
	fsub	f1, f1, f3	! line 29
	fless	t0, f2, f1	! line 29
	bne	t0, zero, beq_else.22482	! line 29
	fadd	f1, f3, f1	! line 28
	mv	zero, f1	! line 28
	mv	tmp, ra	! line 28
	fmv	f8, f1	! line 28
	subi	sp, sp, 16	! line 28
	sw	ra, 0(sp)	! line 28
	jal	ra, normalize.2514	! line 28
	lw	ra, 0(sp)	! line 28
	addi	sp, sp, 16	! line 28
	fmv	f0, f8	! line 28
	jal	%zero, beq_cont.22483	! line 29
beq_else.22482:
	fless	t0, f3, f1	! line 29-30
	bne	t0, zero, beq_else.22484	! line 29-30
	fmv	f0, f1	! line 30
	jal	%zero, beq_cont.22485	! line 29-30
beq_else.22484:
	fsub	f1, f1, f3	! line 29
	mv	zero, f1	! line 29
	mv	tmp, ra	! line 29
	fmv	f8, f1	! line 29
	subi	sp, sp, 16	! line 29
	sw	ra, 0(sp)	! line 29
	jal	ra, normalize.2514	! line 29
	lw	ra, 0(sp)	! line 29
	addi	sp, sp, 16	! line 29
	fmv	f0, f8	! line 29
beq_cont.22485:
beq_cont.22483:
beq_cont.22481:
beq_cont.22475:
	flw	f1, -8(sp)	! line 1459
	fless	t0, f0, f1	! line 1459
	bne	t0, zero, beq_else.22486	! line 1459
	fsub	f0, f0, f1	! line 57
	la	tmp, l.14388
	flw	f2, 0(tmp)	! line 53
	fless	t0, f0, f2	! line 57
	bne	t0, zero, beq_else.22488	! line 57
	fsub	f0, f1, f0	! line 53
	mv	zero, f0	! line 53
	mv	tmp, ra	! line 53
	fmv	f8, f0	! line 53
	subi	sp, sp, 16	! line 53
	sw	ra, 0(sp)	! line 53
	jal	ra, cos_reduce_to_pi_quarter.2524	! line 53
	lw	ra, 0(sp)	! line 53
	addi	sp, sp, 16	! line 53
	fmv	f0, f8	! line 53
	fneg	f0, f0	! line 53
	jal	%zero, beq_cont.22489	! line 57
beq_else.22488:
	mv	zero, f0	! line 54
	mv	tmp, ra	! line 54
	fmv	f8, f0	! line 54
	subi	sp, sp, 16	! line 54
	sw	ra, 0(sp)	! line 54
	jal	ra, cos_reduce_to_pi_quarter.2524	! line 54
	lw	ra, 0(sp)	! line 54
	addi	sp, sp, 16	! line 54
	fmv	f0, f8	! line 54
beq_cont.22489:
	fneg	f0, f0	! line 57
	jal	%zero, beq_cont.22487	! line 1459
beq_else.22486:
	la	tmp, l.14388
	flw	f2, 0(tmp)	! line 53
	fless	t0, f0, f2	! line 53-54
	bne	t0, zero, beq_else.22490	! line 53-54
	fsub	f0, f1, f0	! line 53
	mv	zero, f0	! line 53
	mv	tmp, ra	! line 53
	fmv	f8, f0	! line 53
	subi	sp, sp, 16	! line 53
	sw	ra, 0(sp)	! line 53
	jal	ra, cos_reduce_to_pi_quarter.2524	! line 53
	lw	ra, 0(sp)	! line 53
	addi	sp, sp, 16	! line 53
	fmv	f0, f8	! line 53
	fneg	f0, f0	! line 53
	jal	%zero, beq_cont.22491	! line 53-54
beq_else.22490:
	mv	zero, f0	! line 54
	mv	tmp, ra	! line 54
	fmv	f8, f0	! line 54
	subi	sp, sp, 16	! line 54
	sw	ra, 0(sp)	! line 54
	jal	ra, cos_reduce_to_pi_quarter.2524	! line 54
	lw	ra, 0(sp)	! line 54
	addi	sp, sp, 16	! line 54
	fmv	f0, f8	! line 54
beq_cont.22491:
beq_cont.22487:
	fsqr	f0, f0	! line 1459
	la	tmp, l.15873
	flw	f1, 0(tmp)	! line 1460
	fmul	f1, f1, f0	! line 1460
	lw	t0, -4(sp)	! line 1460
	fsw	f1, 4(t0)	! line 1460
	la	tmp, l.14389
	flw	f1, 0(tmp)	! line 1461
	fsub	f0, f1, f0	! line 1461
	la	tmp, l.15873
	flw	f1, 0(tmp)	! line 1461
	fmul	f0, f0, f1	! line 1461
	fsw	f0, 8(t0)	! line 1461
	ret
beq_else.22473:
	li	t4, 4	! line 1463
	bne	t3, t4, beq_else.22493	! line 1463-1491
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
	la	tmp, l.15854
	flw	f4, 0(tmp)	! line 1469
	fless	t3, f3, f4	! line 1469
	sw	t2, -4(sp)	! line 1469-1474
	fsw	f2, -12(sp)	! line 1469-1474
	sw	t0, -16(sp)	! line 1469-1474
	sw	t1, -20(sp)	! line 1469-1474
	bne	t3, zero, beq_else.22494	! line 1469-1474
	finv	f0, f0	! line 1472
	fmul	f0, f1, f0	! line 1472
	fabs	f0, f0	! line 1472
	la	tmp, l.14330
	flw	f1, 0(tmp)	! line 70
	fless	t3, f1, f0	! line 1474
	bne	t3, zero, beq_else.22496	! line 1474
	fneg	f0, f0	! line 70
	mv	zero, f0	! line 70
	mv	tmp, ra	! line 70
	fmv	f8, f0	! line 70
	subi	sp, sp, 24	! line 70
	sw	ra, 0(sp)	! line 70
	jal	ra, atan_reduce.2532	! line 70
	lw	ra, 0(sp)	! line 70
	addi	sp, sp, 24	! line 70
	fmv	f0, f8	! line 70
	fneg	f0, f0	! line 70
	jal	%zero, beq_cont.22497	! line 1474
beq_else.22496:
	mv	zero, f0	! line 71
	mv	tmp, ra	! line 71
	fmv	f8, f0	! line 71
	subi	sp, sp, 24	! line 71
	sw	ra, 0(sp)	! line 71
	jal	ra, atan_reduce.2532	! line 71
	lw	ra, 0(sp)	! line 71
	addi	sp, sp, 24	! line 71
	fmv	f0, f8	! line 71
beq_cont.22497:
	la	tmp, l.15860
	flw	f1, 0(tmp)	! line 1474
	fmul	f0, f0, f1	! line 1474
	la	tmp, l.15861
	flw	f1, 0(tmp)	! line 1474
	finv	f1, f1	! line 1474
	fmul	f0, f0, f1	! line 1474
	jal	%zero, beq_cont.22495	! line 1469-1474
beq_else.22494:
	la	tmp, l.15855
	flw	f0, 0(tmp)	! line 1470
beq_cont.22495:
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
	la	tmp, l.15854
	flw	f4, 0(tmp)	! line 1480
	fless	t0, f3, f4	! line 1480
	fsw	f0, -24(sp)	! line 1480-1484
	bne	t0, zero, beq_else.22498	! line 1480-1484
	finv	f2, f2	! line 1483
	fmul	f1, f1, f2	! line 1483
	fabs	f1, f1	! line 1483
	la	tmp, l.14330
	flw	f2, 0(tmp)	! line 70
	fless	t0, f2, f1	! line 1484
	bne	t0, zero, beq_else.22500	! line 1484
	fneg	f1, f1	! line 70
	mv	zero, f1	! line 70
	mv	tmp, ra	! line 70
	fmv	f8, f1	! line 70
	subi	sp, sp, 32	! line 70
	sw	ra, 0(sp)	! line 70
	jal	ra, atan_reduce.2532	! line 70
	lw	ra, 0(sp)	! line 70
	addi	sp, sp, 32	! line 70
	fmv	f0, f8	! line 70
	fneg	f0, f0	! line 70
	jal	%zero, beq_cont.22501	! line 1484
beq_else.22500:
	mv	zero, f1	! line 71
	mv	tmp, ra	! line 71
	fmv	f8, f1	! line 71
	subi	sp, sp, 32	! line 71
	sw	ra, 0(sp)	! line 71
	jal	ra, atan_reduce.2532	! line 71
	lw	ra, 0(sp)	! line 71
	addi	sp, sp, 32	! line 71
	fmv	f0, f8	! line 71
beq_cont.22501:
	la	tmp, l.15860
	flw	f1, 0(tmp)	! line 1484
	fmul	f0, f0, f1	! line 1484
	la	tmp, l.15861
	flw	f1, 0(tmp)	! line 1484
	finv	f1, f1	! line 1484
	fmul	f0, f0, f1	! line 1484
	jal	%zero, beq_cont.22499	! line 1480-1484
beq_else.22498:
	la	tmp, l.15855
	flw	f0, 0(tmp)	! line 1481
beq_cont.22499:
	floor	f1, f0	! line 1486
	fsub	f0, f0, f1	! line 1486
	la	tmp, l.15871
	flw	f1, 0(tmp)	! line 1487
	la	tmp, l.15872
	flw	f2, 0(tmp)	! line 1487
	flw	f3, -24(sp)	! line 1487
	fsub	f2, f2, f3	! line 1487
	fsqr	f2, f2	! line 1487
	fsub	f1, f1, f2	! line 1487
	la	tmp, l.15872
	flw	f2, 0(tmp)	! line 1487
	fsub	f0, f2, f0	! line 1487
	fsqr	f0, f0	! line 1487
	fsub	f0, f1, f0	! line 1487
	fisneg	t0, f0	! line 1488
	bne	t0, zero, beq_else.22502	! line 1488
	jal	%zero, beq_cont.22503	! line 1488
beq_else.22502:
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1488
beq_cont.22503:
	la	tmp, l.15873
	flw	f1, 0(tmp)	! line 1489
	fmul	f0, f1, f0	! line 1489
	la	tmp, l.15874
	flw	f1, 0(tmp)	! line 1489
	finv	f1, f1	! line 1489
	fmul	f0, f0, f1	! line 1489
	lw	t0, -4(sp)	! line 1489
	fsw	f0, 8(t0)	! line 1489
	ret
beq_else.22493:
	ret
trace_reflections.2860:
	lw	t2, 40(a6)	! line 0
	lw	t3, 36(a6)	! line 0
	lw	t4, 32(a6)	! line 0
	lw	t5, 28(a6)	! line 0
	lw	t6, 24(a6)	! line 0
	lw	t7, 20(a6)	! line 0
	lw	a0, 16(a6)	! line 0
	lw	a1, 12(a6)	! line 0
	lw	a2, 8(a6)	! line 0
	lw	a3, 4(a6)	! line 0
	blt	t0, zero, bge_else.22506	! line 1516-1536
	slli	a4, t0, 2	! line 1517
	add	t7, t7, a4	! line 1517
	lw	t7, 0(t7)	! line 1517
	lw	a4, 4(t7)	! line 1518-1535
	la	tmp, l.15747
	flw	f2, 0(tmp)	! line 1352
	fsw	f2, 0(t3)	! line 1352
	lw	a5, 0(a0)	! line 1353
	mv	zero, a5	! line 1353
	mv	zero, a4	! line 1353
	sw	a6, -4(sp)	! line 1353
	sw	t0, -8(sp)	! line 1353
	fsw	f1, -12(sp)	! line 1353
	sw	t4, -16(sp)	! line 1353
	sw	t6, -20(sp)	! line 1353
	sw	t1, -24(sp)	! line 1353
	fsw	f0, -28(sp)	! line 1353
	sw	a1, -32(sp)	! line 1353
	sw	a4, -36(sp)	! line 1353
	sw	t5, -40(sp)	! line 1353
	sw	a0, -44(sp)	! line 1353
	sw	t7, -48(sp)	! line 1353
	sw	a2, -52(sp)	! line 1353
	sw	a3, -56(sp)	! line 1353
	sw	t3, -60(sp)	! line 1353
	mv	a2, a4	! line 1353
	mv	a1, a5	! line 1353
	mv	a0, zero	! line 1353
	mv	a6, t2	! line 1353
	subi	sp, sp, 64	! line 1353
	sw	ra, 0(sp)	! line 1353
	lw	tmp, 0(a6)	! line 1353
	jalr	ra, tmp, 0	! line 1353
	lw	ra, 0(sp)	! line 1353
	addi	sp, sp, 64	! line 1353
	lw	t0, -60(sp)	! line 1354
	flw	f0, 0(t0)	! line 1354
	la	tmp, l.15308
	flw	f1, 0(tmp)	! line 1356
	fless	t0, f1, f0	! line 1356
	bne	t0, zero, beq_else.22507	! line 1521
	li	t0, 0	! line 1358
	jal	%zero, beq_cont.22508	! line 1521
beq_else.22507:
	la	tmp, l.15805
	flw	f1, 0(tmp)	! line 1357
	fless	t0, f0, f1	! line 1357
beq_cont.22508:
	bne	t0, zero, beq_else.22509	! line 1521-1534
	jal	%zero, beq_cont.22510	! line 1521-1534
beq_else.22509:
	lw	t0, -56(sp)	! line 1522
	lw	t0, 0(t0)	! line 1522
	slli	t0, t0, 2	! line 1522
	lw	t1, -52(sp)	! line 1522
	lw	t1, 0(t1)	! line 1522
	add	t0, t0, t1	! line 1522
	lw	t1, -48(sp)	! line 1523-1533
	lw	t2, 0(t1)	! line 1523-1533
	bne	t0, t2, beq_else.22511	! line 417
	lw	t0, -44(sp)	! line 1525
	lw	t0, 0(t0)	! line 1525
	mv	zero, t0	! line 1525
	lw	a6, -40(sp)	! line 1525
	mv	a1, t0	! line 1525
	mv	a0, zero	! line 1525
	subi	sp, sp, 64	! line 1525
	sw	ra, 0(sp)	! line 1525
	lw	tmp, 0(a6)	! line 1525
	jalr	ra, tmp, 0	! line 1525
	lw	ra, 0(sp)	! line 1525
	addi	sp, sp, 64	! line 1525
	mv	t0, a0	! line 1525
	bne	t0, zero, beq_else.22513	! line 1525-1532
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
	lw	t1, -24(sp)	! line 81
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
	bne	t0, zero, beq_else.22515	! line 1500-1502
	jal	%zero, beq_cont.22516	! line 1500-1502
beq_else.22515:
	lw	t0, -20(sp)	! line 91
	flw	f3, 0(t0)	! line 91
	lw	t2, -16(sp)	! line 91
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
beq_cont.22516:
	fispos	t0, f1	! line 1505
	bne	t0, zero, beq_else.22517	! line 1505-1510
	jal	%zero, beq_cont.22518	! line 1505-1510
beq_else.22517:
	fsqr	f0, f1	! line 1506
	fsqr	f0, f0	! line 1506
	flw	f1, -12(sp)	! line 1506
	fmul	f0, f0, f1	! line 1506
	lw	t0, -20(sp)	! line 1507
	flw	f3, 0(t0)	! line 1507
	fadd	f3, f3, f0	! line 1507
	fsw	f3, 0(t0)	! line 1507
	flw	f3, 4(t0)	! line 1508
	fadd	f3, f3, f0	! line 1508
	fsw	f3, 4(t0)	! line 1508
	flw	f3, 8(t0)	! line 1509
	fadd	f0, f3, f0	! line 1509
	fsw	f0, 8(t0)	! line 1509
beq_cont.22518:
	jal	%zero, beq_cont.22514	! line 1525-1532
beq_else.22513:
beq_cont.22514:
	jal	%zero, beq_cont.22512	! line 417
beq_else.22511:
beq_cont.22512:
beq_cont.22510:
	lw	t0, -8(sp)	! line 1535
	subi	t0, t0, 1	! line 1535
	mv	zero, t0	! line 1535
	flw	f0, -28(sp)	! line 1535
	mv	zero, f0	! line 1535
	flw	f1, -12(sp)	! line 1535
	mv	zero, f1	! line 1535
	lw	t1, -24(sp)	! line 1535
	mv	zero, t1	! line 1535
	lw	a6, -4(sp)	! line 1535
	mv	a1, t1	! line 1535
	mv	a0, t0	! line 1535
	fmv	f9, f1	! line 1535
	fmv	f8, f0	! line 1535
	lw	tmp, 0(a6)	! line 1535
	jalr	%zero, tmp, 0	! line 1535
bge_else.22506:
	ret
trace_ray.2865:
	lw	t3, 84(a6)	! line 0
	lw	t4, 80(a6)	! line 0
	lw	t5, 76(a6)	! line 0
	lw	t6, 72(a6)	! line 0
	lw	t7, 68(a6)	! line 0
	lw	a0, 64(a6)	! line 0
	lw	a1, 60(a6)	! line 0
	lw	a2, 56(a6)	! line 0
	lw	a3, 52(a6)	! line 0
	lw	a4, 48(a6)	! line 0
	lw	a5, 44(a6)	! line 0
	lw	s0, 40(a6)	! line 0
	lw	s1, 36(a6)	! line 0
	lw	s2, 32(a6)	! line 0
	lw	s3, 28(a6)	! line 0
	lw	s4, 24(a6)	! line 0
	lw	s5, 20(a6)	! line 0
	lw	s6, 16(a6)	! line 0
	lw	s7, 12(a6)	! line 0
	lw	s8, 8(a6)	! line 0
	lw	s9, 4(a6)	! line 0
	li	s10, 4	! line 1542
	blt	s10, t0, bge_else.22520	! line 1542-1623
	lw	s10, 8(t2)	! line 1543-1622
	la	tmp, l.15747
	flw	f2, 0(tmp)	! line 1263
	fsw	f2, 0(t6)	! line 1263
	sw	a6, -4(sp)	! line 1264
	lw	a6, 0(a5)	! line 1264
	mv	zero, a6	! line 1264
	mv	zero, t1	! line 1264
	fsw	f1, -8(sp)	! line 1264
	sw	t4, -12(sp)	! line 1264
	sw	s2, -16(sp)	! line 1264
	sw	a3, -20(sp)	! line 1264
	sw	s3, -24(sp)	! line 1264
	sw	a0, -28(sp)	! line 1264
	sw	a2, -32(sp)	! line 1264
	sw	a5, -36(sp)	! line 1264
	sw	t7, -40(sp)	! line 1264
	sw	t2, -44(sp)	! line 1264
	sw	t3, -48(sp)	! line 1264
	sw	a1, -52(sp)	! line 1264
	sw	s6, -56(sp)	! line 1264
	sw	s8, -60(sp)	! line 1264
	sw	s1, -64(sp)	! line 1264
	sw	s5, -68(sp)	! line 1264
	sw	s0, -72(sp)	! line 1264
	sw	s7, -76(sp)	! line 1264
	sw	a4, -80(sp)	! line 1264
	sw	s9, -84(sp)	! line 1264
	fsw	f0, -88(sp)	! line 1264
	sw	s4, -92(sp)	! line 1264
	sw	t1, -96(sp)	! line 1264
	sw	s10, -100(sp)	! line 1264
	sw	t0, -104(sp)	! line 1264
	sw	t6, -108(sp)	! line 1264
	mv	a2, t1	! line 1264
	mv	a1, a6	! line 1264
	mv	a0, zero	! line 1264
	mv	a6, t5	! line 1264
	subi	sp, sp, 112	! line 1264
	sw	ra, 0(sp)	! line 1264
	lw	tmp, 0(a6)	! line 1264
	jalr	ra, tmp, 0	! line 1264
	lw	ra, 0(sp)	! line 1264
	addi	sp, sp, 112	! line 1264
	lw	t0, -108(sp)	! line 1265
	flw	f0, 0(t0)	! line 1265
	la	tmp, l.15308
	flw	f1, 0(tmp)	! line 1267
	fless	t1, f1, f0	! line 1267
	bne	t1, zero, beq_else.22521	! line 1544
	li	t1, 0	! line 1269
	jal	%zero, beq_cont.22522	! line 1544
beq_else.22521:
	la	tmp, l.15805
	flw	f1, 0(tmp)	! line 1268
	fless	t1, f0, f1	! line 1268
beq_cont.22522:
	bne	t1, zero, beq_else.22523	! line 1544-1622
	li	t0, -1	! line 1607
	lw	t1, -104(sp)	! line 1607
	slli	t2, t1, 2	! line 1607
	lw	t3, -100(sp)	! line 1607
	add	t2, t3, t2	! line 1607
	sw	t0, 0(t2)	! line 1607
	bne	t1, zero, beq_else.22524	! line 1609-1621
	ret
beq_else.22524:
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
	bne	t0, zero, beq_else.22526	! line 1612-1620
	ret
beq_else.22526:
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
beq_else.22523:
	lw	t1, -76(sp)	! line 1546
	lw	t1, 0(t1)	! line 1546
	slli	t2, t1, 2	! line 1547
	lw	t3, -72(sp)	! line 1547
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
	bne	t4, t5, beq_else.22529	! line 1551
	lw	t4, -68(sp)	! line 1370
	lw	t5, 0(t4)	! line 1370
	la	tmp, l.14330
	flw	f2, 0(tmp)	! line 56
	lw	t6, -64(sp)	! line 49
	fsw	f2, 0(t6)	! line 49
	fsw	f2, 4(t6)	! line 50
	fsw	f2, 8(t6)	! line 1372
	subi	t5, t5, 1	! line 1373
	slli	t7, t5, 2	! line 1373
	lw	a0, -96(sp)	! line 1373
	add	t7, a0, t7	! line 1373
	flw	f2, 0(t7)	! line 1373
	fiszero	t7, f2	! line 20
	bne	t7, zero, beq_else.22531	! line 1373
	fispos	t7, f2	! line 21
	bne	t7, zero, beq_else.22533	! line 21-22
	la	tmp, l.14483
	flw	f2, 0(tmp)	! line 22
	jal	%zero, beq_cont.22534	! line 21-22
beq_else.22533:
	la	tmp, l.14389
	flw	f2, 0(tmp)	! line 21
beq_cont.22534:
	jal	%zero, beq_cont.22532	! line 1373
beq_else.22531:
	la	tmp, l.14330
	flw	f2, 0(tmp)	! line 20
beq_cont.22532:
	fneg	f2, f2	! line 1373
	slli	t5, t5, 2	! line 1373
	add	t5, t6, t5	! line 1373
	fsw	f2, 0(t5)	! line 1373
	jal	%zero, beq_cont.22530	! line 1551
beq_else.22529:
	li	t5, 2	! line 1411
	bne	t4, t5, beq_else.22535	! line 1411-1414
	lw	t4, 16(t2)	! line 1412
	flw	f2, 0(t4)	! line 1379
	fneg	f2, f2	! line 1379
	lw	t4, -64(sp)	! line 1379
	fsw	f2, 0(t4)	! line 1379
	lw	t5, 16(t2)	! line 1380
	flw	f2, 4(t5)	! line 1380
	fneg	f2, f2	! line 1380
	fsw	f2, 4(t4)	! line 1380
	lw	t5, 16(t2)	! line 1381
	flw	f2, 8(t5)	! line 1381
	fneg	f2, f2	! line 1381
	fsw	f2, 8(t4)	! line 1381
	jal	%zero, beq_cont.22536	! line 1411-1414
beq_else.22535:
	mv	zero, t2	! line 1414
	lw	a6, -60(sp)	! line 1414
	mv	a0, t2	! line 1414
	subi	sp, sp, 128	! line 1414
	sw	ra, 0(sp)	! line 1414
	lw	tmp, 0(a6)	! line 1414
	jalr	ra, tmp, 0	! line 1414
	lw	ra, 0(sp)	! line 1414
	addi	sp, sp, 128	! line 1414
beq_cont.22536:
beq_cont.22530:
	lw	t1, -56(sp)	! line 61
	flw	f0, 0(t1)	! line 61
	lw	t0, -52(sp)	! line 61
	fsw	f0, 0(t0)	! line 61
	flw	f0, 4(t1)	! line 62
	fsw	f0, 4(t0)	! line 62
	flw	f0, 8(t1)	! line 63
	fsw	f0, 8(t0)	! line 1552
	lw	t0, -124(sp)	! line 1553
	mv	zero, t0	! line 1553
	mv	zero, t1	! line 1553
	lw	a6, -48(sp)	! line 1553
	mv	a1, t1	! line 1553
	mv	a0, t0	! line 1553
	subi	sp, sp, 128	! line 1553
	sw	ra, 0(sp)	! line 1553
	lw	tmp, 0(a6)	! line 1553
	jalr	ra, tmp, 0	! line 1553
	lw	ra, 0(sp)	! line 1553
	addi	sp, sp, 128	! line 1553
	lw	t0, -120(sp)	! line 1556
	slli	t0, t0, 2	! line 1556
	lw	t1, -68(sp)	! line 1556
	lw	t1, 0(t1)	! line 1556
	add	t0, t0, t1	! line 1556
	lw	t1, -104(sp)	! line 1556
	slli	t2, t1, 2	! line 1556
	lw	t3, -100(sp)	! line 1556
	add	t2, t3, t2	! line 1556
	sw	t0, 0(t2)	! line 1556
	lw	t0, -44(sp)	! line 1557-1602
	lw	t2, 4(t0)	! line 1557-1602
	slli	t4, t1, 2	! line 1558
	add	t2, t2, t4	! line 1558
	lw	t2, 0(t2)	! line 1558
	lw	t4, -56(sp)	! line 61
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
	la	tmp, l.15872
	flw	f1, 0(tmp)	! line 1562
	fless	t6, f0, f1	! line 1562
	bne	t6, zero, beq_else.22537	! line 1562-1571
	li	t6, 1	! line 1565
	slli	t7, t1, 2	! line 1565
	add	t2, t2, t7	! line 1565
	sw	t6, 0(t2)	! line 1565
	lw	t2, 16(t0)	! line 1566-1570
	slli	t6, t1, 2	! line 1567
	add	t6, t2, t6	! line 1567
	lw	t6, 0(t6)	! line 1567
	lw	t7, -40(sp)	! line 61
	flw	f0, 0(t7)	! line 61
	fsw	f0, 0(t6)	! line 61
	flw	f0, 4(t7)	! line 62
	fsw	f0, 4(t6)	! line 62
	flw	f0, 8(t7)	! line 63
	fsw	f0, 8(t6)	! line 1567
	slli	t6, t1, 2	! line 1568
	add	t2, t2, t6	! line 1568
	lw	t2, 0(t2)	! line 1568
	la	tmp, l.16023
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
	lw	t6, -64(sp)	! line 61
	flw	f0, 0(t6)	! line 61
	fsw	f0, 0(t2)	! line 61
	flw	f0, 4(t6)	! line 62
	fsw	f0, 4(t2)	! line 62
	flw	f0, 8(t6)	! line 63
	fsw	f0, 8(t2)	! line 63
	jal	%zero, beq_cont.22538	! line 1562-1571
beq_else.22537:
	slli	t6, t1, 2	! line 1563
	add	t2, t2, t6	! line 1563
	sw	zero, 0(t2)	! line 1563
beq_cont.22538:
	la	tmp, l.16037
	flw	f0, 0(tmp)	! line 1573
	lw	t2, -96(sp)	! line 81
	flw	f1, 0(t2)	! line 81
	lw	t6, -64(sp)	! line 81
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
	lw	t7, 28(t5)	! line 1577-1602
	flw	f0, 4(t7)	! line 1577
	flw	f1, -88(sp)	! line 1577
	fmul	f0, f0, f1	! line 1577
	lw	t7, -36(sp)	! line 1580
	lw	t7, 0(t7)	! line 1580
	mv	zero, t7	! line 1580
	lw	a6, -32(sp)	! line 1580
	fsw	f0, -128(sp)	! line 1580
	mv	a1, t7	! line 1580
	mv	a0, zero	! line 1580
	subi	sp, sp, 136	! line 1580
	sw	ra, 0(sp)	! line 1580
	lw	tmp, 0(a6)	! line 1580
	jalr	ra, tmp, 0	! line 1580
	lw	ra, 0(sp)	! line 1580
	addi	sp, sp, 136	! line 1580
	mv	t0, a0	! line 1580
	bne	t0, zero, beq_else.22539	! line 1580-1584
	lw	t0, -64(sp)	! line 81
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
	bne	t1, zero, beq_else.22541	! line 1500-1502
	jal	%zero, beq_cont.22542	! line 1500-1502
beq_else.22541:
	lw	t1, -80(sp)	! line 91
	flw	f3, 0(t1)	! line 91
	lw	t2, -40(sp)	! line 91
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
beq_cont.22542:
	fispos	t1, f2	! line 1505
	bne	t1, zero, beq_else.22543	! line 1505-1510
	jal	%zero, beq_cont.22544	! line 1505-1510
beq_else.22543:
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
beq_cont.22544:
	jal	%zero, beq_cont.22540	! line 1580-1584
beq_else.22539:
beq_cont.22540:
	lw	t0, -56(sp)	! line 61
	flw	f0, 0(t0)	! line 61
	lw	t1, -28(sp)	! line 61
	fsw	f0, 0(t1)	! line 61
	flw	f0, 4(t0)	! line 62
	fsw	f0, 4(t1)	! line 62
	flw	f0, 8(t0)	! line 63
	fsw	f0, 8(t1)	! line 1040
	lw	t1, -24(sp)	! line 1041
	lw	t1, 0(t1)	! line 1041
	subi	t1, t1, 1	! line 1041
	mv	zero, t0	! line 1587
	mv	zero, t1	! line 1587
	lw	a6, -20(sp)	! line 1587
	mv	a1, t1	! line 1587
	mv	a0, t0	! line 1587
	subi	sp, sp, 136	! line 1587
	sw	ra, 0(sp)	! line 1587
	lw	tmp, 0(a6)	! line 1587
	jalr	ra, tmp, 0	! line 1587
	lw	ra, 0(sp)	! line 1587
	addi	sp, sp, 136	! line 1587
	lw	t0, -16(sp)	! line 1588
	lw	t0, 0(t0)	! line 1588
	subi	t0, t0, 1	! line 1588
	mv	zero, t0	! line 1588
	flw	f0, -116(sp)	! line 1588
	mv	zero, f0	! line 1588
	flw	f1, -128(sp)	! line 1588
	mv	zero, f1	! line 1588
	lw	t1, -96(sp)	! line 1588
	mv	zero, t1	! line 1588
	lw	a6, -12(sp)	! line 1588
	mv	a1, t1	! line 1588
	mv	a0, t0	! line 1588
	fmv	f9, f1	! line 1588
	fmv	f8, f0	! line 1588
	subi	sp, sp, 136	! line 1588
	sw	ra, 0(sp)	! line 1588
	lw	tmp, 0(a6)	! line 1588
	jalr	ra, tmp, 0	! line 1588
	lw	ra, 0(sp)	! line 1588
	addi	sp, sp, 136	! line 1588
	la	tmp, l.16096
	flw	f0, 0(tmp)	! line 1591
	flw	f1, -88(sp)	! line 1591
	fless	t0, f0, f1	! line 1591
	bne	t0, zero, beq_else.22545	! line 1591-1602
	ret
beq_else.22545:
	li	t0, 4	! line 1593
	lw	t1, -104(sp)	! line 1593-1595
	blt	t1, t0, bge_else.22547	! line 1593-1595
	jal	%zero, bge_cont.22548	! line 1593-1595
bge_else.22547:
	addi	t0, t1, 1	! line 1594
	li	t2, -1	! line 1594
	slli	t0, t0, 2	! line 1594
	lw	t3, -100(sp)	! line 1594
	add	t0, t3, t0	! line 1594
	sw	t2, 0(t0)	! line 1594
bge_cont.22548:
	li	t0, 2	! line 1597
	lw	t2, -112(sp)	! line 1597-1600
	bne	t2, t0, beq_else.22549	! line 1597-1600
	la	tmp, l.14389
	flw	f0, 0(tmp)	! line 1598
	lw	t0, -124(sp)	! line 1598
	lw	t0, 28(t0)	! line 1598
	flw	f2, 0(t0)	! line 1598
	fsub	f0, f0, f2	! line 1598
	fmul	f0, f0, f1	! line 1598
	addi	t0, t1, 1	! line 1599
	lw	t1, -108(sp)	! line 1599
	flw	f1, 0(t1)	! line 1599
	flw	f2, -8(sp)	! line 1599
	fadd	f1, f1, f2	! line 1599
	mv	zero, t0	! line 1599
	mv	zero, f0	! line 1599
	lw	t1, -96(sp)	! line 1599
	mv	zero, t1	! line 1599
	lw	t2, -44(sp)	! line 1599
	mv	zero, t2	! line 1599
	mv	zero, f1	! line 1599
	lw	a6, -4(sp)	! line 1599
	mv	a2, t2	! line 1599
	mv	a1, t1	! line 1599
	mv	a0, t0	! line 1599
	fmv	f9, f1	! line 1599
	fmv	f8, f0	! line 1599
	lw	tmp, 0(a6)	! line 1599
	jalr	%zero, tmp, 0	! line 1599
beq_else.22549:
	ret
bge_else.22520:
	ret
trace_diffuse_ray.2871:
	lw	t1, 56(a6)	! line 0
	lw	t2, 52(a6)	! line 0
	lw	t3, 48(a6)	! line 0
	lw	t4, 44(a6)	! line 0
	lw	t5, 40(a6)	! line 0
	lw	t6, 36(a6)	! line 0
	lw	t7, 32(a6)	! line 0
	lw	a0, 28(a6)	! line 0
	lw	a1, 24(a6)	! line 0
	lw	a2, 20(a6)	! line 0
	lw	a3, 16(a6)	! line 0
	lw	a4, 12(a6)	! line 0
	lw	a5, 8(a6)	! line 0
	lw	a6, 4(a6)	! line 0
	la	tmp, l.15747
	flw	f1, 0(tmp)	! line 1352
	fsw	f1, 0(t3)	! line 1352
	lw	s0, 0(t6)	! line 1353
	mv	zero, s0	! line 1353
	mv	zero, t0	! line 1353
	sw	t4, -4(sp)	! line 1353
	sw	a6, -8(sp)	! line 1353
	fsw	f0, -12(sp)	! line 1353
	sw	a1, -16(sp)	! line 1353
	sw	t5, -20(sp)	! line 1353
	sw	t6, -24(sp)	! line 1353
	sw	t1, -28(sp)	! line 1353
	sw	a3, -32(sp)	! line 1353
	sw	a5, -36(sp)	! line 1353
	sw	a0, -40(sp)	! line 1353
	sw	a2, -44(sp)	! line 1353
	sw	t0, -48(sp)	! line 1353
	sw	t7, -52(sp)	! line 1353
	sw	a4, -56(sp)	! line 1353
	sw	t3, -60(sp)	! line 1353
	mv	a2, t0	! line 1353
	mv	a1, s0	! line 1353
	mv	a0, zero	! line 1353
	mv	a6, t2	! line 1353
	subi	sp, sp, 64	! line 1353
	sw	ra, 0(sp)	! line 1353
	lw	tmp, 0(a6)	! line 1353
	jalr	ra, tmp, 0	! line 1353
	lw	ra, 0(sp)	! line 1353
	addi	sp, sp, 64	! line 1353
	lw	t0, -60(sp)	! line 1354
	flw	f0, 0(t0)	! line 1354
	la	tmp, l.15308
	flw	f1, 0(tmp)	! line 1356
	fless	t0, f1, f0	! line 1356
	bne	t0, zero, beq_else.22552	! line 1634
	li	t0, 0	! line 1358
	jal	%zero, beq_cont.22553	! line 1634
beq_else.22552:
	la	tmp, l.15805
	flw	f1, 0(tmp)	! line 1357
	fless	t0, f0, f1	! line 1357
beq_cont.22553:
	bne	t0, zero, beq_else.22554	! line 1634-1645
	ret
beq_else.22554:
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
	bne	t2, t3, beq_else.22556	! line 1636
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
	bne	t1, zero, beq_else.22558	! line 1373
	fispos	t1, f0	! line 21
	bne	t1, zero, beq_else.22560	! line 21-22
	la	tmp, l.14483
	flw	f0, 0(tmp)	! line 22
	jal	%zero, beq_cont.22561	! line 21-22
beq_else.22560:
	la	tmp, l.14389
	flw	f0, 0(tmp)	! line 21
beq_cont.22561:
	jal	%zero, beq_cont.22559	! line 1373
beq_else.22558:
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 20
beq_cont.22559:
	fneg	f0, f0	! line 1373
	slli	t1, t2, 2	! line 1373
	add	t1, t3, t1	! line 1373
	fsw	f0, 0(t1)	! line 1373
	jal	%zero, beq_cont.22557	! line 1636
beq_else.22556:
	li	t1, 2	! line 1411
	bne	t2, t1, beq_else.22562	! line 1411-1414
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
	jal	%zero, beq_cont.22563	! line 1411-1414
beq_else.22562:
	mv	zero, t0	! line 1414
	lw	a6, -36(sp)	! line 1414
	mv	a0, t0	! line 1414
	subi	sp, sp, 72	! line 1414
	sw	ra, 0(sp)	! line 1414
	lw	tmp, 0(a6)	! line 1414
	jalr	ra, tmp, 0	! line 1414
	lw	ra, 0(sp)	! line 1414
	addi	sp, sp, 72	! line 1414
beq_cont.22563:
beq_cont.22557:
	lw	t0, -64(sp)	! line 1637
	mv	zero, t0	! line 1637
	lw	t1, -32(sp)	! line 1637
	mv	zero, t1	! line 1637
	lw	a6, -28(sp)	! line 1637
	mv	a1, t1	! line 1637
	mv	a0, t0	! line 1637
	subi	sp, sp, 72	! line 1637
	sw	ra, 0(sp)	! line 1637
	lw	tmp, 0(a6)	! line 1637
	jalr	ra, tmp, 0	! line 1637
	lw	ra, 0(sp)	! line 1637
	addi	sp, sp, 72	! line 1637
	lw	t0, -24(sp)	! line 1640
	lw	t1, 0(t0)	! line 1640
	mv	zero, t1	! line 1640
	lw	a6, -20(sp)	! line 1640
	mv	a1, t1	! line 1640
	mv	a0, zero	! line 1640
	subi	sp, sp, 72	! line 1640
	sw	ra, 0(sp)	! line 1640
	lw	tmp, 0(a6)	! line 1640
	jalr	ra, tmp, 0	! line 1640
	lw	ra, 0(sp)	! line 1640
	addi	sp, sp, 72	! line 1640
	mv	t0, a0	! line 1640
	bne	t0, zero, beq_else.22564	! line 1640-1644
	lw	t0, -40(sp)	! line 81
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
	bne	t0, zero, beq_else.22565	! line 1642
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1642
	jal	%zero, beq_cont.22566	! line 1642
beq_else.22565:
beq_cont.22566:
	flw	f1, -12(sp)	! line 1643
	fmul	f0, f0, f1	! line 1643
	lw	t0, -64(sp)	! line 1643
	lw	t0, 28(t0)	! line 1643
	flw	f1, 0(t0)	! line 1643
	fmul	f0, f0, f1	! line 1643
	lw	t0, -8(sp)	! line 91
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
beq_else.22564:
	ret
iter_trace_diffuse_rays.2874:
	lw	t4, 52(a6)	! line 0
	lw	t5, 48(a6)	! line 0
	lw	t6, 44(a6)	! line 0
	lw	t7, 40(a6)	! line 0
	lw	a0, 36(a6)	! line 0
	lw	a1, 32(a6)	! line 0
	lw	a2, 28(a6)	! line 0
	lw	a3, 24(a6)	! line 0
	lw	a4, 20(a6)	! line 0
	lw	a5, 16(a6)	! line 0
	lw	s0, 12(a6)	! line 0
	lw	s1, 8(a6)	! line 0
	lw	s2, 4(a6)	! line 0
	blt	t3, zero, bge_else.22569	! line 1650-1660
	slli	s3, t3, 2	! line 1651
	add	s3, t0, s3	! line 1651
	lw	s3, 0(s3)	! line 1651
	lw	s3, 0(s3)	! line 1651
	flw	f0, 0(s3)	! line 81
	flw	f1, 0(t1)	! line 81
	fmul	f0, f0, f1	! line 81
	flw	f1, 4(s3)	! line 81
	flw	f2, 4(t1)	! line 81
	fmul	f1, f1, f2	! line 81
	fadd	f0, f0, f1	! line 81
	flw	f1, 8(s3)	! line 81
	flw	f2, 8(t1)	! line 81
	fmul	f1, f1, f2	! line 81
	fadd	f0, f0, f1	! line 1651
	fisneg	s3, f0	! line 1654
	sw	a6, -4(sp)	! line 1654-1657
	sw	t2, -8(sp)	! line 1654-1657
	sw	t5, -12(sp)	! line 1654-1657
	sw	t1, -16(sp)	! line 1654-1657
	sw	t0, -20(sp)	! line 1654-1657
	sw	t3, -24(sp)	! line 1654-1657
	bne	s3, zero, beq_else.22570	! line 1654-1657
	slli	s3, t3, 2	! line 1657
	add	s3, t0, s3	! line 1657
	lw	s3, 0(s3)	! line 1657
	la	tmp, l.16198
	flw	f1, 0(tmp)	! line 1657
	finv	f1, f1	! line 1657
	fmul	f0, f0, f1	! line 1657
	mv	zero, s3	! line 1634
	sw	t6, -28(sp)	! line 1634
	sw	s2, -32(sp)	! line 1634
	fsw	f0, -36(sp)	! line 1634
	sw	a3, -40(sp)	! line 1634
	sw	a2, -44(sp)	! line 1634
	sw	t7, -48(sp)	! line 1634
	sw	a0, -52(sp)	! line 1634
	sw	t4, -56(sp)	! line 1634
	sw	a5, -60(sp)	! line 1634
	sw	s1, -64(sp)	! line 1634
	sw	s3, -68(sp)	! line 1634
	sw	a1, -72(sp)	! line 1634
	sw	s0, -76(sp)	! line 1634
	mv	a0, s3	! line 1634
	mv	a6, a4	! line 1634
	subi	sp, sp, 80	! line 1634
	sw	ra, 0(sp)	! line 1634
	lw	tmp, 0(a6)	! line 1634
	jalr	ra, tmp, 0	! line 1634
	lw	ra, 0(sp)	! line 1634
	addi	sp, sp, 80	! line 1634
	mv	t0, a0	! line 1634
	bne	t0, zero, beq_else.22572	! line 1634-1645
	jal	%zero, beq_cont.22573	! line 1634-1645
beq_else.22572:
	lw	t0, -76(sp)	! line 1635
	lw	t0, 0(t0)	! line 1635
	slli	t0, t0, 2	! line 1635
	lw	t1, -72(sp)	! line 1635
	add	t0, t1, t0	! line 1635
	lw	t0, 0(t0)	! line 1635
	lw	t1, -68(sp)	! line 1636-1644
	lw	t1, 0(t1)	! line 1636-1644
	mv	zero, t0	! line 1636
	mv	zero, t1	! line 1636
	lw	a6, -64(sp)	! line 1636
	sw	t0, -80(sp)	! line 1636
	mv	a1, t1	! line 1636
	mv	a0, t0	! line 1636
	subi	sp, sp, 88	! line 1636
	sw	ra, 0(sp)	! line 1636
	lw	tmp, 0(a6)	! line 1636
	jalr	ra, tmp, 0	! line 1636
	lw	ra, 0(sp)	! line 1636
	addi	sp, sp, 88	! line 1636
	lw	t0, -80(sp)	! line 1637
	mv	zero, t0	! line 1637
	lw	t1, -60(sp)	! line 1637
	mv	zero, t1	! line 1637
	lw	a6, -56(sp)	! line 1637
	mv	a1, t1	! line 1637
	mv	a0, t0	! line 1637
	subi	sp, sp, 88	! line 1637
	sw	ra, 0(sp)	! line 1637
	lw	tmp, 0(a6)	! line 1637
	jalr	ra, tmp, 0	! line 1637
	lw	ra, 0(sp)	! line 1637
	addi	sp, sp, 88	! line 1637
	lw	t0, -52(sp)	! line 1640
	lw	t1, 0(t0)	! line 1640
	mv	zero, t1	! line 1640
	lw	a6, -48(sp)	! line 1640
	mv	a1, t1	! line 1640
	mv	a0, zero	! line 1640
	subi	sp, sp, 88	! line 1640
	sw	ra, 0(sp)	! line 1640
	lw	tmp, 0(a6)	! line 1640
	jalr	ra, tmp, 0	! line 1640
	lw	ra, 0(sp)	! line 1640
	addi	sp, sp, 88	! line 1640
	mv	t0, a0	! line 1640
	bne	t0, zero, beq_else.22574	! line 1640-1644
	lw	t0, -44(sp)	! line 81
	flw	f0, 0(t0)	! line 81
	lw	t1, -40(sp)	! line 81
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
	bne	t0, zero, beq_else.22576	! line 1642
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1642
	jal	%zero, beq_cont.22577	! line 1642
beq_else.22576:
beq_cont.22577:
	flw	f1, -36(sp)	! line 1643
	fmul	f0, f1, f0	! line 1643
	lw	t0, -80(sp)	! line 1643
	lw	t0, 28(t0)	! line 1643
	flw	f1, 0(t0)	! line 1643
	fmul	f0, f0, f1	! line 1643
	lw	t0, -32(sp)	! line 91
	flw	f1, 0(t0)	! line 91
	lw	t1, -28(sp)	! line 91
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
	jal	%zero, beq_cont.22575	! line 1640-1644
beq_else.22574:
beq_cont.22575:
beq_cont.22573:
	jal	%zero, beq_cont.22571	! line 1654-1657
beq_else.22570:
	addi	s3, t3, 1	! line 1655
	slli	s3, s3, 2	! line 1655
	add	s3, t0, s3	! line 1655
	lw	s3, 0(s3)	! line 1655
	la	tmp, l.16169
	flw	f1, 0(tmp)	! line 1655
	finv	f1, f1	! line 1655
	fmul	f0, f0, f1	! line 1655
	mv	zero, s3	! line 1634
	sw	t6, -28(sp)	! line 1634
	sw	s2, -32(sp)	! line 1634
	fsw	f0, -84(sp)	! line 1634
	sw	a3, -40(sp)	! line 1634
	sw	a2, -44(sp)	! line 1634
	sw	t7, -48(sp)	! line 1634
	sw	a0, -52(sp)	! line 1634
	sw	t4, -56(sp)	! line 1634
	sw	a5, -60(sp)	! line 1634
	sw	s1, -64(sp)	! line 1634
	sw	s3, -88(sp)	! line 1634
	sw	a1, -72(sp)	! line 1634
	sw	s0, -76(sp)	! line 1634
	mv	a0, s3	! line 1634
	mv	a6, a4	! line 1634
	subi	sp, sp, 96	! line 1634
	sw	ra, 0(sp)	! line 1634
	lw	tmp, 0(a6)	! line 1634
	jalr	ra, tmp, 0	! line 1634
	lw	ra, 0(sp)	! line 1634
	addi	sp, sp, 96	! line 1634
	mv	t0, a0	! line 1634
	bne	t0, zero, beq_else.22578	! line 1634-1645
	jal	%zero, beq_cont.22579	! line 1634-1645
beq_else.22578:
	lw	t0, -76(sp)	! line 1635
	lw	t0, 0(t0)	! line 1635
	slli	t0, t0, 2	! line 1635
	lw	t1, -72(sp)	! line 1635
	add	t0, t1, t0	! line 1635
	lw	t0, 0(t0)	! line 1635
	lw	t1, -88(sp)	! line 1636-1644
	lw	t1, 0(t1)	! line 1636-1644
	mv	zero, t0	! line 1636
	mv	zero, t1	! line 1636
	lw	a6, -64(sp)	! line 1636
	sw	t0, -92(sp)	! line 1636
	mv	a1, t1	! line 1636
	mv	a0, t0	! line 1636
	subi	sp, sp, 96	! line 1636
	sw	ra, 0(sp)	! line 1636
	lw	tmp, 0(a6)	! line 1636
	jalr	ra, tmp, 0	! line 1636
	lw	ra, 0(sp)	! line 1636
	addi	sp, sp, 96	! line 1636
	lw	t0, -92(sp)	! line 1637
	mv	zero, t0	! line 1637
	lw	t1, -60(sp)	! line 1637
	mv	zero, t1	! line 1637
	lw	a6, -56(sp)	! line 1637
	mv	a1, t1	! line 1637
	mv	a0, t0	! line 1637
	subi	sp, sp, 96	! line 1637
	sw	ra, 0(sp)	! line 1637
	lw	tmp, 0(a6)	! line 1637
	jalr	ra, tmp, 0	! line 1637
	lw	ra, 0(sp)	! line 1637
	addi	sp, sp, 96	! line 1637
	lw	t0, -52(sp)	! line 1640
	lw	t1, 0(t0)	! line 1640
	mv	zero, t1	! line 1640
	lw	a6, -48(sp)	! line 1640
	mv	a1, t1	! line 1640
	mv	a0, zero	! line 1640
	subi	sp, sp, 96	! line 1640
	sw	ra, 0(sp)	! line 1640
	lw	tmp, 0(a6)	! line 1640
	jalr	ra, tmp, 0	! line 1640
	lw	ra, 0(sp)	! line 1640
	addi	sp, sp, 96	! line 1640
	mv	t0, a0	! line 1640
	bne	t0, zero, beq_else.22580	! line 1640-1644
	lw	t0, -44(sp)	! line 81
	flw	f0, 0(t0)	! line 81
	lw	t1, -40(sp)	! line 81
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
	bne	t0, zero, beq_else.22582	! line 1642
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1642
	jal	%zero, beq_cont.22583	! line 1642
beq_else.22582:
beq_cont.22583:
	flw	f1, -84(sp)	! line 1643
	fmul	f0, f1, f0	! line 1643
	lw	t0, -92(sp)	! line 1643
	lw	t0, 28(t0)	! line 1643
	flw	f1, 0(t0)	! line 1643
	fmul	f0, f0, f1	! line 1643
	lw	t0, -32(sp)	! line 91
	flw	f1, 0(t0)	! line 91
	lw	t1, -28(sp)	! line 91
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
	jal	%zero, beq_cont.22581	! line 1640-1644
beq_else.22580:
beq_cont.22581:
beq_cont.22579:
beq_cont.22571:
	lw	t0, -24(sp)	! line 1659
	subi	t0, t0, 2	! line 1659
	blt	t0, zero, bge_else.22584	! line 1650-1660
	slli	t1, t0, 2	! line 1651
	lw	t2, -20(sp)	! line 1651
	add	t1, t2, t1	! line 1651
	lw	t1, 0(t1)	! line 1651
	lw	t1, 0(t1)	! line 1651
	flw	f0, 0(t1)	! line 81
	lw	t3, -16(sp)	! line 81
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
	bne	t1, zero, beq_else.22585	! line 1654-1657
	slli	t1, t0, 2	! line 1657
	add	t1, t2, t1	! line 1657
	lw	t1, 0(t1)	! line 1657
	la	tmp, l.16198
	flw	f1, 0(tmp)	! line 1657
	finv	f1, f1	! line 1657
	fmul	f0, f0, f1	! line 1657
	mv	zero, t1	! line 1657
	mv	zero, f0	! line 1657
	lw	a6, -12(sp)	! line 1657
	mv	a0, t1	! line 1657
	fmv	f8, f0	! line 1657
	subi	sp, sp, 104	! line 1657
	sw	ra, 0(sp)	! line 1657
	lw	tmp, 0(a6)	! line 1657
	jalr	ra, tmp, 0	! line 1657
	lw	ra, 0(sp)	! line 1657
	addi	sp, sp, 104	! line 1657
	jal	%zero, beq_cont.22586	! line 1654-1657
beq_else.22585:
	addi	t1, t0, 1	! line 1655
	slli	t1, t1, 2	! line 1655
	add	t1, t2, t1	! line 1655
	lw	t1, 0(t1)	! line 1655
	la	tmp, l.16169
	flw	f1, 0(tmp)	! line 1655
	finv	f1, f1	! line 1655
	fmul	f0, f0, f1	! line 1655
	mv	zero, t1	! line 1655
	mv	zero, f0	! line 1655
	lw	a6, -12(sp)	! line 1655
	mv	a0, t1	! line 1655
	fmv	f8, f0	! line 1655
	subi	sp, sp, 104	! line 1655
	sw	ra, 0(sp)	! line 1655
	lw	tmp, 0(a6)	! line 1655
	jalr	ra, tmp, 0	! line 1655
	lw	ra, 0(sp)	! line 1655
	addi	sp, sp, 104	! line 1655
beq_cont.22586:
	lw	t0, -96(sp)	! line 1659
	subi	t3, t0, 2	! line 1659
	lw	t0, -20(sp)	! line 1659
	mv	zero, t0	! line 1659
	lw	t1, -16(sp)	! line 1659
	mv	zero, t1	! line 1659
	lw	t2, -8(sp)	! line 1659
	mv	zero, t2	! line 1659
	mv	zero, t3	! line 1659
	lw	a6, -4(sp)	! line 1659
	mv	a3, t3	! line 1659
	mv	a2, t2	! line 1659
	mv	a1, t1	! line 1659
	mv	a0, t0	! line 1659
	lw	tmp, 0(a6)	! line 1659
	jalr	%zero, tmp, 0	! line 1659
bge_else.22584:
	ret
bge_else.22569:
	ret
trace_diffuse_ray_80percent.2883:
	lw	t3, 20(a6)	! line 0
	lw	t4, 16(a6)	! line 0
	lw	t5, 12(a6)	! line 0
	lw	t6, 8(a6)	! line 0
	lw	t7, 4(a6)	! line 0
	sw	t6, -4(sp)	! line 1674-1676
	sw	t1, -8(sp)	! line 1674-1676
	sw	t4, -12(sp)	! line 1674-1676
	sw	t5, -16(sp)	! line 1674-1676
	sw	t3, -20(sp)	! line 1674-1676
	sw	t2, -24(sp)	! line 1674-1676
	sw	t7, -28(sp)	! line 1674-1676
	sw	t0, -32(sp)	! line 1674-1676
	bne	t0, zero, beq_else.22589	! line 1674-1676
	jal	%zero, beq_cont.22590	! line 1674-1676
beq_else.22589:
	lw	a0, 0(t7)	! line 1675
	flw	f0, 0(t2)	! line 61
	fsw	f0, 0(t3)	! line 61
	flw	f0, 4(t2)	! line 62
	fsw	f0, 4(t3)	! line 62
	flw	f0, 8(t2)	! line 63
	fsw	f0, 8(t3)	! line 1040
	lw	a1, 0(t5)	! line 1041
	subi	a1, a1, 1	! line 1041
	mv	zero, t2	! line 1665
	mv	zero, a1	! line 1665
	sw	a0, -36(sp)	! line 1665
	mv	a0, t2	! line 1665
	mv	a6, t4	! line 1665
	subi	sp, sp, 40	! line 1665
	sw	ra, 0(sp)	! line 1665
	lw	tmp, 0(a6)	! line 1665
	jalr	ra, tmp, 0	! line 1665
	lw	ra, 0(sp)	! line 1665
	addi	sp, sp, 40	! line 1665
	li	t3, 118	! line 1668
	lw	t0, -36(sp)	! line 1668
	mv	zero, t0	! line 1668
	lw	t1, -8(sp)	! line 1668
	mv	zero, t1	! line 1668
	lw	t2, -24(sp)	! line 1668
	mv	zero, t2	! line 1668
	mv	zero, t3	! line 1668
	lw	a6, -4(sp)	! line 1668
	mv	a3, t3	! line 1668
	mv	a2, t2	! line 1668
	mv	a1, t1	! line 1668
	mv	a0, t0	! line 1668
	subi	sp, sp, 40	! line 1668
	sw	ra, 0(sp)	! line 1668
	lw	tmp, 0(a6)	! line 1668
	jalr	ra, tmp, 0	! line 1668
	lw	ra, 0(sp)	! line 1668
	addi	sp, sp, 40	! line 1668
beq_cont.22590:
	li	t0, 1	! line 1678
	lw	t1, -32(sp)	! line 1678-1680
	bne	t1, t0, beq_else.22591	! line 1678-1680
	jal	%zero, beq_cont.22592	! line 1678-1680
beq_else.22591:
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
	mv	zero, t3	! line 1665
	mv	zero, t6	! line 1665
	lw	a6, -12(sp)	! line 1665
	sw	t2, -40(sp)	! line 1665
	mv	a1, t6	! line 1665
	mv	a0, t3	! line 1665
	subi	sp, sp, 48	! line 1665
	sw	ra, 0(sp)	! line 1665
	lw	tmp, 0(a6)	! line 1665
	jalr	ra, tmp, 0	! line 1665
	lw	ra, 0(sp)	! line 1665
	addi	sp, sp, 48	! line 1665
	li	t3, 118	! line 1668
	lw	t0, -40(sp)	! line 1668
	mv	zero, t0	! line 1668
	lw	t1, -8(sp)	! line 1668
	mv	zero, t1	! line 1668
	lw	t2, -24(sp)	! line 1668
	mv	zero, t2	! line 1668
	mv	zero, t3	! line 1668
	lw	a6, -4(sp)	! line 1668
	mv	a3, t3	! line 1668
	mv	a2, t2	! line 1668
	mv	a1, t1	! line 1668
	mv	a0, t0	! line 1668
	subi	sp, sp, 48	! line 1668
	sw	ra, 0(sp)	! line 1668
	lw	tmp, 0(a6)	! line 1668
	jalr	ra, tmp, 0	! line 1668
	lw	ra, 0(sp)	! line 1668
	addi	sp, sp, 48	! line 1668
beq_cont.22592:
	li	t0, 2	! line 1682
	lw	t1, -32(sp)	! line 1682-1684
	bne	t1, t0, beq_else.22593	! line 1682-1684
	jal	%zero, beq_cont.22594	! line 1682-1684
beq_else.22593:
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
	mv	zero, t3	! line 1665
	mv	zero, t6	! line 1665
	lw	a6, -12(sp)	! line 1665
	sw	t2, -44(sp)	! line 1665
	mv	a1, t6	! line 1665
	mv	a0, t3	! line 1665
	subi	sp, sp, 48	! line 1665
	sw	ra, 0(sp)	! line 1665
	lw	tmp, 0(a6)	! line 1665
	jalr	ra, tmp, 0	! line 1665
	lw	ra, 0(sp)	! line 1665
	addi	sp, sp, 48	! line 1665
	li	t3, 118	! line 1668
	lw	t0, -44(sp)	! line 1668
	mv	zero, t0	! line 1668
	lw	t1, -8(sp)	! line 1668
	mv	zero, t1	! line 1668
	lw	t2, -24(sp)	! line 1668
	mv	zero, t2	! line 1668
	mv	zero, t3	! line 1668
	lw	a6, -4(sp)	! line 1668
	mv	a3, t3	! line 1668
	mv	a2, t2	! line 1668
	mv	a1, t1	! line 1668
	mv	a0, t0	! line 1668
	subi	sp, sp, 48	! line 1668
	sw	ra, 0(sp)	! line 1668
	lw	tmp, 0(a6)	! line 1668
	jalr	ra, tmp, 0	! line 1668
	lw	ra, 0(sp)	! line 1668
	addi	sp, sp, 48	! line 1668
beq_cont.22594:
	li	t0, 3	! line 1686
	lw	t1, -32(sp)	! line 1686-1688
	bne	t1, t0, beq_else.22595	! line 1686-1688
	jal	%zero, beq_cont.22596	! line 1686-1688
beq_else.22595:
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
	mv	zero, t3	! line 1665
	mv	zero, t6	! line 1665
	lw	a6, -12(sp)	! line 1665
	sw	t2, -48(sp)	! line 1665
	mv	a1, t6	! line 1665
	mv	a0, t3	! line 1665
	subi	sp, sp, 56	! line 1665
	sw	ra, 0(sp)	! line 1665
	lw	tmp, 0(a6)	! line 1665
	jalr	ra, tmp, 0	! line 1665
	lw	ra, 0(sp)	! line 1665
	addi	sp, sp, 56	! line 1665
	li	t3, 118	! line 1668
	lw	t0, -48(sp)	! line 1668
	mv	zero, t0	! line 1668
	lw	t1, -8(sp)	! line 1668
	mv	zero, t1	! line 1668
	lw	t2, -24(sp)	! line 1668
	mv	zero, t2	! line 1668
	mv	zero, t3	! line 1668
	lw	a6, -4(sp)	! line 1668
	mv	a3, t3	! line 1668
	mv	a2, t2	! line 1668
	mv	a1, t1	! line 1668
	mv	a0, t0	! line 1668
	subi	sp, sp, 56	! line 1668
	sw	ra, 0(sp)	! line 1668
	lw	tmp, 0(a6)	! line 1668
	jalr	ra, tmp, 0	! line 1668
	lw	ra, 0(sp)	! line 1668
	addi	sp, sp, 56	! line 1668
beq_cont.22596:
	li	t0, 4	! line 1690
	lw	t1, -32(sp)	! line 1690-1692
	bne	t1, t0, beq_else.22597	! line 1690-1692
	ret
beq_else.22597:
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
	mv	zero, t1	! line 1665
	mv	zero, t2	! line 1665
	lw	a6, -12(sp)	! line 1665
	sw	t0, -52(sp)	! line 1665
	mv	a1, t2	! line 1665
	mv	a0, t1	! line 1665
	subi	sp, sp, 56	! line 1665
	sw	ra, 0(sp)	! line 1665
	lw	tmp, 0(a6)	! line 1665
	jalr	ra, tmp, 0	! line 1665
	lw	ra, 0(sp)	! line 1665
	addi	sp, sp, 56	! line 1665
	li	t3, 118	! line 1668
	lw	t0, -52(sp)	! line 1668
	mv	zero, t0	! line 1668
	lw	t1, -8(sp)	! line 1668
	mv	zero, t1	! line 1668
	lw	t2, -24(sp)	! line 1668
	mv	zero, t2	! line 1668
	mv	zero, t3	! line 1668
	lw	a6, -4(sp)	! line 1668
	mv	a3, t3	! line 1668
	mv	a2, t2	! line 1668
	mv	a1, t1	! line 1668
	mv	a0, t0	! line 1668
	lw	tmp, 0(a6)	! line 1668
	jalr	%zero, tmp, 0	! line 1668
calc_diffuse_using_1point.2887:
	lw	t2, 32(a6)	! line 0
	lw	t3, 28(a6)	! line 0
	lw	t4, 24(a6)	! line 0
	lw	t5, 20(a6)	! line 0
	lw	t6, 16(a6)	! line 0
	lw	t7, 12(a6)	! line 0
	lw	a0, 8(a6)	! line 0
	lw	a1, 4(a6)	! line 0
	lw	a2, 20(t0)	! line 1699-1709
	lw	a3, 28(t0)	! line 372
	lw	a4, 4(t0)	! line 395
	lw	a5, 16(t0)	! line 343
	slli	a6, t1, 2	! line 1704
	add	a2, a2, a6	! line 1704
	lw	a2, 0(a2)	! line 1704
	flw	f0, 0(a2)	! line 61
	fsw	f0, 0(a1)	! line 61
	flw	f0, 4(a2)	! line 62
	fsw	f0, 4(a1)	! line 62
	flw	f0, 8(a2)	! line 63
	fsw	f0, 8(a1)	! line 1704
	lw	t0, 24(t0)	! line 1705-1709
	lw	t0, 0(t0)	! line 1706
	slli	a2, t1, 2	! line 1707
	add	a2, a3, a2	! line 1707
	lw	a2, 0(a2)	! line 1707
	slli	a3, t1, 2	! line 1708
	add	a3, a4, a3	! line 1708
	lw	a3, 0(a3)	! line 1708
	sw	a1, -4(sp)	! line 1674-1676
	sw	t5, -8(sp)	! line 1674-1676
	sw	a5, -12(sp)	! line 1674-1676
	sw	t1, -16(sp)	! line 1674-1676
	sw	t7, -20(sp)	! line 1674-1676
	sw	t2, -24(sp)	! line 1674-1676
	sw	a2, -28(sp)	! line 1674-1676
	sw	t4, -32(sp)	! line 1674-1676
	sw	t6, -36(sp)	! line 1674-1676
	sw	t3, -40(sp)	! line 1674-1676
	sw	a3, -44(sp)	! line 1674-1676
	sw	a0, -48(sp)	! line 1674-1676
	sw	t0, -52(sp)	! line 1674-1676
	bne	t0, zero, beq_else.22599	! line 1674-1676
	jal	%zero, beq_cont.22600	! line 1674-1676
beq_else.22599:
	lw	a4, 0(a0)	! line 1675
	flw	f0, 0(a3)	! line 61
	fsw	f0, 0(t3)	! line 61
	flw	f0, 4(a3)	! line 62
	fsw	f0, 4(t3)	! line 62
	flw	f0, 8(a3)	! line 63
	fsw	f0, 8(t3)	! line 1040
	lw	a6, 0(t6)	! line 1041
	subi	a6, a6, 1	! line 1041
	mv	zero, a3	! line 1665
	mv	zero, a6	! line 1665
	sw	a4, -56(sp)	! line 1665
	mv	a1, a6	! line 1665
	mv	a0, a3	! line 1665
	mv	a6, t4	! line 1665
	subi	sp, sp, 64	! line 1665
	sw	ra, 0(sp)	! line 1665
	lw	tmp, 0(a6)	! line 1665
	jalr	ra, tmp, 0	! line 1665
	lw	ra, 0(sp)	! line 1665
	addi	sp, sp, 64	! line 1665
	lw	t0, -56(sp)	! line 1651
	lw	t1, 472(t0)	! line 1651
	lw	t1, 0(t1)	! line 1651
	flw	f0, 0(t1)	! line 81
	lw	t2, -28(sp)	! line 81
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
	bne	t1, zero, beq_else.22601	! line 1654-1657
	lw	t1, 472(t0)	! line 1657
	la	tmp, l.16198
	flw	f1, 0(tmp)	! line 1657
	finv	f1, f1	! line 1657
	fmul	f0, f0, f1	! line 1657
	mv	zero, t1	! line 1657
	mv	zero, f0	! line 1657
	lw	a6, -24(sp)	! line 1657
	mv	a0, t1	! line 1657
	fmv	f8, f0	! line 1657
	subi	sp, sp, 64	! line 1657
	sw	ra, 0(sp)	! line 1657
	lw	tmp, 0(a6)	! line 1657
	jalr	ra, tmp, 0	! line 1657
	lw	ra, 0(sp)	! line 1657
	addi	sp, sp, 64	! line 1657
	jal	%zero, beq_cont.22602	! line 1654-1657
beq_else.22601:
	lw	t1, 476(t0)	! line 1655
	la	tmp, l.16169
	flw	f1, 0(tmp)	! line 1655
	finv	f1, f1	! line 1655
	fmul	f0, f0, f1	! line 1655
	mv	zero, t1	! line 1655
	mv	zero, f0	! line 1655
	lw	a6, -24(sp)	! line 1655
	mv	a0, t1	! line 1655
	fmv	f8, f0	! line 1655
	subi	sp, sp, 64	! line 1655
	sw	ra, 0(sp)	! line 1655
	lw	tmp, 0(a6)	! line 1655
	jalr	ra, tmp, 0	! line 1655
	lw	ra, 0(sp)	! line 1655
	addi	sp, sp, 64	! line 1655
beq_cont.22602:
	li	t3, 116	! line 1659
	lw	t0, -56(sp)	! line 1659
	mv	zero, t0	! line 1659
	lw	t1, -28(sp)	! line 1659
	mv	zero, t1	! line 1659
	lw	t2, -44(sp)	! line 1659
	mv	zero, t2	! line 1659
	mv	zero, t3	! line 1659
	lw	a6, -20(sp)	! line 1659
	mv	a3, t3	! line 1659
	mv	a2, t2	! line 1659
	mv	a1, t1	! line 1659
	mv	a0, t0	! line 1659
	subi	sp, sp, 64	! line 1659
	sw	ra, 0(sp)	! line 1659
	lw	tmp, 0(a6)	! line 1659
	jalr	ra, tmp, 0	! line 1659
	lw	ra, 0(sp)	! line 1659
	addi	sp, sp, 64	! line 1659
beq_cont.22600:
	li	t0, 1	! line 1678
	lw	t1, -52(sp)	! line 1678-1680
	bne	t1, t0, beq_else.22603	! line 1678-1680
	jal	%zero, beq_cont.22604	! line 1678-1680
beq_else.22603:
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
	mv	zero, t3	! line 1665
	mv	zero, t6	! line 1665
	lw	a6, -32(sp)	! line 1665
	sw	t2, -60(sp)	! line 1665
	mv	a1, t6	! line 1665
	mv	a0, t3	! line 1665
	subi	sp, sp, 64	! line 1665
	sw	ra, 0(sp)	! line 1665
	lw	tmp, 0(a6)	! line 1665
	jalr	ra, tmp, 0	! line 1665
	lw	ra, 0(sp)	! line 1665
	addi	sp, sp, 64	! line 1665
	lw	t0, -60(sp)	! line 1651
	lw	t1, 472(t0)	! line 1651
	lw	t1, 0(t1)	! line 1651
	flw	f0, 0(t1)	! line 81
	lw	t2, -28(sp)	! line 81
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
	bne	t1, zero, beq_else.22605	! line 1654-1657
	lw	t1, 472(t0)	! line 1657
	la	tmp, l.16198
	flw	f1, 0(tmp)	! line 1657
	finv	f1, f1	! line 1657
	fmul	f0, f0, f1	! line 1657
	mv	zero, t1	! line 1657
	mv	zero, f0	! line 1657
	lw	a6, -24(sp)	! line 1657
	mv	a0, t1	! line 1657
	fmv	f8, f0	! line 1657
	subi	sp, sp, 64	! line 1657
	sw	ra, 0(sp)	! line 1657
	lw	tmp, 0(a6)	! line 1657
	jalr	ra, tmp, 0	! line 1657
	lw	ra, 0(sp)	! line 1657
	addi	sp, sp, 64	! line 1657
	jal	%zero, beq_cont.22606	! line 1654-1657
beq_else.22605:
	lw	t1, 476(t0)	! line 1655
	la	tmp, l.16169
	flw	f1, 0(tmp)	! line 1655
	finv	f1, f1	! line 1655
	fmul	f0, f0, f1	! line 1655
	mv	zero, t1	! line 1655
	mv	zero, f0	! line 1655
	lw	a6, -24(sp)	! line 1655
	mv	a0, t1	! line 1655
	fmv	f8, f0	! line 1655
	subi	sp, sp, 64	! line 1655
	sw	ra, 0(sp)	! line 1655
	lw	tmp, 0(a6)	! line 1655
	jalr	ra, tmp, 0	! line 1655
	lw	ra, 0(sp)	! line 1655
	addi	sp, sp, 64	! line 1655
beq_cont.22606:
	li	t3, 116	! line 1659
	lw	t0, -60(sp)	! line 1659
	mv	zero, t0	! line 1659
	lw	t1, -28(sp)	! line 1659
	mv	zero, t1	! line 1659
	lw	t2, -44(sp)	! line 1659
	mv	zero, t2	! line 1659
	mv	zero, t3	! line 1659
	lw	a6, -20(sp)	! line 1659
	mv	a3, t3	! line 1659
	mv	a2, t2	! line 1659
	mv	a1, t1	! line 1659
	mv	a0, t0	! line 1659
	subi	sp, sp, 64	! line 1659
	sw	ra, 0(sp)	! line 1659
	lw	tmp, 0(a6)	! line 1659
	jalr	ra, tmp, 0	! line 1659
	lw	ra, 0(sp)	! line 1659
	addi	sp, sp, 64	! line 1659
beq_cont.22604:
	li	t0, 2	! line 1682
	lw	t1, -52(sp)	! line 1682-1684
	bne	t1, t0, beq_else.22607	! line 1682-1684
	jal	%zero, beq_cont.22608	! line 1682-1684
beq_else.22607:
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
	mv	zero, t3	! line 1665
	mv	zero, t6	! line 1665
	lw	a6, -32(sp)	! line 1665
	sw	t2, -64(sp)	! line 1665
	mv	a1, t6	! line 1665
	mv	a0, t3	! line 1665
	subi	sp, sp, 72	! line 1665
	sw	ra, 0(sp)	! line 1665
	lw	tmp, 0(a6)	! line 1665
	jalr	ra, tmp, 0	! line 1665
	lw	ra, 0(sp)	! line 1665
	addi	sp, sp, 72	! line 1665
	lw	t0, -64(sp)	! line 1651
	lw	t1, 472(t0)	! line 1651
	lw	t1, 0(t1)	! line 1651
	flw	f0, 0(t1)	! line 81
	lw	t2, -28(sp)	! line 81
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
	bne	t1, zero, beq_else.22609	! line 1654-1657
	lw	t1, 472(t0)	! line 1657
	la	tmp, l.16198
	flw	f1, 0(tmp)	! line 1657
	finv	f1, f1	! line 1657
	fmul	f0, f0, f1	! line 1657
	mv	zero, t1	! line 1657
	mv	zero, f0	! line 1657
	lw	a6, -24(sp)	! line 1657
	mv	a0, t1	! line 1657
	fmv	f8, f0	! line 1657
	subi	sp, sp, 72	! line 1657
	sw	ra, 0(sp)	! line 1657
	lw	tmp, 0(a6)	! line 1657
	jalr	ra, tmp, 0	! line 1657
	lw	ra, 0(sp)	! line 1657
	addi	sp, sp, 72	! line 1657
	jal	%zero, beq_cont.22610	! line 1654-1657
beq_else.22609:
	lw	t1, 476(t0)	! line 1655
	la	tmp, l.16169
	flw	f1, 0(tmp)	! line 1655
	finv	f1, f1	! line 1655
	fmul	f0, f0, f1	! line 1655
	mv	zero, t1	! line 1655
	mv	zero, f0	! line 1655
	lw	a6, -24(sp)	! line 1655
	mv	a0, t1	! line 1655
	fmv	f8, f0	! line 1655
	subi	sp, sp, 72	! line 1655
	sw	ra, 0(sp)	! line 1655
	lw	tmp, 0(a6)	! line 1655
	jalr	ra, tmp, 0	! line 1655
	lw	ra, 0(sp)	! line 1655
	addi	sp, sp, 72	! line 1655
beq_cont.22610:
	li	t3, 116	! line 1659
	lw	t0, -64(sp)	! line 1659
	mv	zero, t0	! line 1659
	lw	t1, -28(sp)	! line 1659
	mv	zero, t1	! line 1659
	lw	t2, -44(sp)	! line 1659
	mv	zero, t2	! line 1659
	mv	zero, t3	! line 1659
	lw	a6, -20(sp)	! line 1659
	mv	a3, t3	! line 1659
	mv	a2, t2	! line 1659
	mv	a1, t1	! line 1659
	mv	a0, t0	! line 1659
	subi	sp, sp, 72	! line 1659
	sw	ra, 0(sp)	! line 1659
	lw	tmp, 0(a6)	! line 1659
	jalr	ra, tmp, 0	! line 1659
	lw	ra, 0(sp)	! line 1659
	addi	sp, sp, 72	! line 1659
beq_cont.22608:
	li	t0, 3	! line 1686
	lw	t1, -52(sp)	! line 1686-1688
	bne	t1, t0, beq_else.22611	! line 1686-1688
	jal	%zero, beq_cont.22612	! line 1686-1688
beq_else.22611:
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
	mv	zero, t3	! line 1665
	mv	zero, t6	! line 1665
	lw	a6, -32(sp)	! line 1665
	sw	t2, -68(sp)	! line 1665
	mv	a1, t6	! line 1665
	mv	a0, t3	! line 1665
	subi	sp, sp, 72	! line 1665
	sw	ra, 0(sp)	! line 1665
	lw	tmp, 0(a6)	! line 1665
	jalr	ra, tmp, 0	! line 1665
	lw	ra, 0(sp)	! line 1665
	addi	sp, sp, 72	! line 1665
	lw	t0, -68(sp)	! line 1651
	lw	t1, 472(t0)	! line 1651
	lw	t1, 0(t1)	! line 1651
	flw	f0, 0(t1)	! line 81
	lw	t2, -28(sp)	! line 81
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
	bne	t1, zero, beq_else.22613	! line 1654-1657
	lw	t1, 472(t0)	! line 1657
	la	tmp, l.16198
	flw	f1, 0(tmp)	! line 1657
	finv	f1, f1	! line 1657
	fmul	f0, f0, f1	! line 1657
	mv	zero, t1	! line 1657
	mv	zero, f0	! line 1657
	lw	a6, -24(sp)	! line 1657
	mv	a0, t1	! line 1657
	fmv	f8, f0	! line 1657
	subi	sp, sp, 72	! line 1657
	sw	ra, 0(sp)	! line 1657
	lw	tmp, 0(a6)	! line 1657
	jalr	ra, tmp, 0	! line 1657
	lw	ra, 0(sp)	! line 1657
	addi	sp, sp, 72	! line 1657
	jal	%zero, beq_cont.22614	! line 1654-1657
beq_else.22613:
	lw	t1, 476(t0)	! line 1655
	la	tmp, l.16169
	flw	f1, 0(tmp)	! line 1655
	finv	f1, f1	! line 1655
	fmul	f0, f0, f1	! line 1655
	mv	zero, t1	! line 1655
	mv	zero, f0	! line 1655
	lw	a6, -24(sp)	! line 1655
	mv	a0, t1	! line 1655
	fmv	f8, f0	! line 1655
	subi	sp, sp, 72	! line 1655
	sw	ra, 0(sp)	! line 1655
	lw	tmp, 0(a6)	! line 1655
	jalr	ra, tmp, 0	! line 1655
	lw	ra, 0(sp)	! line 1655
	addi	sp, sp, 72	! line 1655
beq_cont.22614:
	li	t3, 116	! line 1659
	lw	t0, -68(sp)	! line 1659
	mv	zero, t0	! line 1659
	lw	t1, -28(sp)	! line 1659
	mv	zero, t1	! line 1659
	lw	t2, -44(sp)	! line 1659
	mv	zero, t2	! line 1659
	mv	zero, t3	! line 1659
	lw	a6, -20(sp)	! line 1659
	mv	a3, t3	! line 1659
	mv	a2, t2	! line 1659
	mv	a1, t1	! line 1659
	mv	a0, t0	! line 1659
	subi	sp, sp, 72	! line 1659
	sw	ra, 0(sp)	! line 1659
	lw	tmp, 0(a6)	! line 1659
	jalr	ra, tmp, 0	! line 1659
	lw	ra, 0(sp)	! line 1659
	addi	sp, sp, 72	! line 1659
beq_cont.22612:
	li	t0, 4	! line 1690
	lw	t1, -52(sp)	! line 1705-1708
	bne	t1, t0, beq_else.22615	! line 1705-1708
	jal	%zero, beq_cont.22616	! line 1705-1708
beq_else.22615:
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
	mv	zero, t1	! line 1665
	mv	zero, t2	! line 1665
	lw	a6, -32(sp)	! line 1665
	sw	t0, -72(sp)	! line 1665
	mv	a1, t2	! line 1665
	mv	a0, t1	! line 1665
	subi	sp, sp, 80	! line 1665
	sw	ra, 0(sp)	! line 1665
	lw	tmp, 0(a6)	! line 1665
	jalr	ra, tmp, 0	! line 1665
	lw	ra, 0(sp)	! line 1665
	addi	sp, sp, 80	! line 1665
	lw	t0, -72(sp)	! line 1651
	lw	t1, 472(t0)	! line 1651
	lw	t1, 0(t1)	! line 1651
	flw	f0, 0(t1)	! line 81
	lw	t2, -28(sp)	! line 81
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
	bne	t1, zero, beq_else.22617	! line 1654-1657
	lw	t1, 472(t0)	! line 1657
	la	tmp, l.16198
	flw	f1, 0(tmp)	! line 1657
	finv	f1, f1	! line 1657
	fmul	f0, f0, f1	! line 1657
	mv	zero, t1	! line 1657
	mv	zero, f0	! line 1657
	lw	a6, -24(sp)	! line 1657
	mv	a0, t1	! line 1657
	fmv	f8, f0	! line 1657
	subi	sp, sp, 80	! line 1657
	sw	ra, 0(sp)	! line 1657
	lw	tmp, 0(a6)	! line 1657
	jalr	ra, tmp, 0	! line 1657
	lw	ra, 0(sp)	! line 1657
	addi	sp, sp, 80	! line 1657
	jal	%zero, beq_cont.22618	! line 1654-1657
beq_else.22617:
	lw	t1, 476(t0)	! line 1655
	la	tmp, l.16169
	flw	f1, 0(tmp)	! line 1655
	finv	f1, f1	! line 1655
	fmul	f0, f0, f1	! line 1655
	mv	zero, t1	! line 1655
	mv	zero, f0	! line 1655
	lw	a6, -24(sp)	! line 1655
	mv	a0, t1	! line 1655
	fmv	f8, f0	! line 1655
	subi	sp, sp, 80	! line 1655
	sw	ra, 0(sp)	! line 1655
	lw	tmp, 0(a6)	! line 1655
	jalr	ra, tmp, 0	! line 1655
	lw	ra, 0(sp)	! line 1655
	addi	sp, sp, 80	! line 1655
beq_cont.22618:
	li	t3, 116	! line 1659
	lw	t0, -72(sp)	! line 1659
	mv	zero, t0	! line 1659
	lw	t1, -28(sp)	! line 1659
	mv	zero, t1	! line 1659
	lw	t2, -44(sp)	! line 1659
	mv	zero, t2	! line 1659
	mv	zero, t3	! line 1659
	lw	a6, -20(sp)	! line 1659
	mv	a3, t3	! line 1659
	mv	a2, t2	! line 1659
	mv	a1, t1	! line 1659
	mv	a0, t0	! line 1659
	subi	sp, sp, 80	! line 1659
	sw	ra, 0(sp)	! line 1659
	lw	tmp, 0(a6)	! line 1659
	jalr	ra, tmp, 0	! line 1659
	lw	ra, 0(sp)	! line 1659
	addi	sp, sp, 80	! line 1659
beq_cont.22616:
	lw	t0, -16(sp)	! line 1709
	slli	t0, t0, 2	! line 1709
	lw	t1, -12(sp)	! line 1709
	add	t0, t1, t0	! line 1709
	lw	t0, 0(t0)	! line 1709
	lw	t1, -8(sp)	! line 114
	flw	f0, 0(t1)	! line 114
	flw	f1, 0(t0)	! line 114
	lw	t2, -4(sp)	! line 114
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
	lw	t5, 8(a6)	! line 0
	lw	t6, 4(a6)	! line 0
	slli	t7, t0, 2	! line 1717
	add	t1, t1, t7	! line 1717
	lw	t1, 0(t1)	! line 1717
	lw	t1, 20(t1)	! line 1717
	subi	t7, t0, 1	! line 1718
	slli	t7, t7, 2	! line 1718
	add	t7, t2, t7	! line 1718
	lw	t7, 0(t7)	! line 1718
	lw	t7, 20(t7)	! line 1718
	slli	a0, t0, 2	! line 1719
	add	a0, t2, a0	! line 1719
	lw	a0, 0(a0)	! line 1719
	lw	a0, 20(a0)	! line 1719
	addi	a1, t0, 1	! line 1720
	slli	a1, a1, 2	! line 1720
	add	a1, t2, a1	! line 1720
	lw	a1, 0(a1)	! line 1720
	lw	a1, 20(a1)	! line 1720
	slli	a2, t0, 2	! line 1721
	add	t3, t3, a2	! line 1721
	lw	t3, 0(t3)	! line 1721
	lw	t3, 20(t3)	! line 1721
	slli	a2, t4, 2	! line 1723
	add	t1, t1, a2	! line 1723
	lw	t1, 0(t1)	! line 1723
	flw	f0, 0(t1)	! line 61
	fsw	f0, 0(t6)	! line 61
	flw	f0, 4(t1)	! line 62
	fsw	f0, 4(t6)	! line 62
	flw	f0, 8(t1)	! line 63
	fsw	f0, 8(t6)	! line 1723
	slli	t1, t4, 2	! line 1724
	add	t1, t7, t1	! line 1724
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
	add	t1, a0, t1	! line 1725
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
	add	t1, a1, t1	! line 1726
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
	flw	f0, 0(t5)	! line 114
	flw	f1, 0(t0)	! line 114
	flw	f2, 0(t6)	! line 114
	fmul	f1, f1, f2	! line 114
	fadd	f0, f0, f1	! line 114
	fsw	f0, 0(t5)	! line 114
	flw	f0, 4(t5)	! line 115
	flw	f1, 4(t0)	! line 115
	flw	f2, 4(t6)	! line 115
	fmul	f1, f1, f2	! line 115
	fadd	f0, f0, f1	! line 115
	fsw	f0, 4(t5)	! line 115
	flw	f0, 8(t5)	! line 116
	flw	f1, 8(t0)	! line 116
	flw	f2, 8(t6)	! line 116
	fmul	f1, f1, f2	! line 116
	fadd	f0, f0, f1	! line 116
	fsw	f0, 8(t5)	! line 116
	ret
do_without_neighbors.2896:
	lw	t2, 16(a6)	! line 0
	lw	t3, 12(a6)	! line 0
	lw	t4, 8(a6)	! line 0
	lw	t5, 4(a6)	! line 0
	li	t6, 4	! line 1736
	blt	t6, t1, bge_else.22621	! line 1736-1746
	lw	t6, 8(t0)	! line 1738-1745
	slli	t7, t1, 2	! line 1739
	add	t6, t6, t7	! line 1739
	lw	t6, 0(t6)	! line 1739
	blt	t6, zero, bge_else.22622	! line 1739-1745
	lw	t6, 12(t0)	! line 1740-1744
	slli	t7, t1, 2	! line 1741
	add	t6, t6, t7	! line 1741
	lw	t6, 0(t6)	! line 1741
	sw	a6, -4(sp)	! line 1741-1743
	sw	t5, -8(sp)	! line 1741-1743
	sw	t0, -12(sp)	! line 1741-1743
	sw	t1, -16(sp)	! line 1741-1743
	bne	t6, zero, beq_else.22623	! line 1741-1743
	jal	%zero, beq_cont.22624	! line 1741-1743
beq_else.22623:
	lw	t6, 20(t0)	! line 1742
	lw	t7, 28(t0)	! line 372
	lw	a0, 4(t0)	! line 395
	lw	a1, 16(t0)	! line 343
	slli	a2, t1, 2	! line 1704
	add	t6, t6, a2	! line 1704
	lw	t6, 0(t6)	! line 1704
	flw	f0, 0(t6)	! line 61
	fsw	f0, 0(t4)	! line 61
	flw	f0, 4(t6)	! line 62
	fsw	f0, 4(t4)	! line 62
	flw	f0, 8(t6)	! line 63
	fsw	f0, 8(t4)	! line 1704
	lw	t6, 24(t0)	! line 1705-1709
	lw	t6, 0(t6)	! line 1706
	slli	a2, t1, 2	! line 1707
	add	t7, t7, a2	! line 1707
	lw	t7, 0(t7)	! line 1707
	slli	a2, t1, 2	! line 1708
	add	a0, a0, a2	! line 1708
	lw	a0, 0(a0)	! line 1708
	mv	zero, t6	! line 1705-1708
	mv	zero, t7	! line 1705-1708
	mv	zero, a0	! line 1705-1708
	sw	t4, -20(sp)	! line 1705-1708
	sw	t3, -24(sp)	! line 1705-1708
	sw	a1, -28(sp)	! line 1705-1708
	mv	a2, a0	! line 1705-1708
	mv	a1, t7	! line 1705-1708
	mv	a6, t2	! line 1705-1708
	mv	a0, t6	! line 1705-1708
	subi	sp, sp, 32	! line 1705-1708
	sw	ra, 0(sp)	! line 1705-1708
	lw	tmp, 0(a6)	! line 1705-1708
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
beq_cont.22624:
	lw	t0, -16(sp)	! line 1744
	addi	t1, t0, 1	! line 1744
	li	t0, 4	! line 1736
	blt	t0, t1, bge_else.22625	! line 1736-1746
	lw	t0, -12(sp)	! line 1738-1745
	lw	t2, 8(t0)	! line 1738-1745
	slli	t3, t1, 2	! line 1739
	add	t2, t2, t3	! line 1739
	lw	t2, 0(t2)	! line 1739
	blt	t2, zero, bge_else.22626	! line 1739-1745
	lw	t2, 12(t0)	! line 1740-1744
	slli	t3, t1, 2	! line 1741
	add	t2, t2, t3	! line 1741
	lw	t2, 0(t2)	! line 1741
	sw	t1, -32(sp)	! line 1741-1743
	bne	t2, zero, beq_else.22627	! line 1741-1743
	jal	%zero, beq_cont.22628	! line 1741-1743
beq_else.22627:
	mv	zero, t0	! line 1742
	mv	zero, t1	! line 1742
	lw	a6, -8(sp)	! line 1742
	mv	a1, t1	! line 1742
	mv	a0, t0	! line 1742
	subi	sp, sp, 40	! line 1742
	sw	ra, 0(sp)	! line 1742
	lw	tmp, 0(a6)	! line 1742
	jalr	ra, tmp, 0	! line 1742
	lw	ra, 0(sp)	! line 1742
	addi	sp, sp, 40	! line 1742
beq_cont.22628:
	lw	t0, -32(sp)	! line 1744
	addi	t1, t0, 1	! line 1744
	lw	t0, -12(sp)	! line 1744
	mv	zero, t0	! line 1744
	mv	zero, t1	! line 1744
	lw	a6, -4(sp)	! line 1744
	mv	a1, t1	! line 1744
	mv	a0, t0	! line 1744
	lw	tmp, 0(a6)	! line 1744
	jalr	%zero, tmp, 0	! line 1744
bge_else.22626:
	ret
bge_else.22625:
	ret
bge_else.22622:
	ret
bge_else.22621:
	ret
try_exploit_neighbors.2912:
	lw	t6, 12(a6)	! line 0
	lw	t7, 8(a6)	! line 0
	lw	a0, 4(a6)	! line 0
	slli	a1, t0, 2	! line 1785
	add	a1, t3, a1	! line 1785
	lw	a1, 0(a1)	! line 1785
	li	a2, 4	! line 1786
	blt	a2, t5, bge_else.22633	! line 1786-1805
	lw	a3, 8(a1)	! line 1789-1804
	slli	a4, t5, 2	! line 1789
	add	a3, a3, a4	! line 1789
	lw	a3, 0(a3)	! line 1789
	blt	a3, zero, bge_else.22634	! line 1789-1804
	lw	a3, 8(a1)	! line 1791-1803
	slli	a4, t5, 2	! line 1769
	add	a3, a3, a4	! line 1769
	lw	a3, 0(a3)	! line 1769
	slli	a4, t0, 2	! line 1771
	add	a4, t2, a4	! line 1771
	lw	a4, 0(a4)	! line 1771
	lw	a4, 8(a4)	! line 1771
	slli	a5, t5, 2	! line 1771
	add	a4, a4, a5	! line 1771
	lw	a4, 0(a4)	! line 1771
	bne	a4, a3, beq_else.22635	! line 1791
	slli	a4, t0, 2	! line 1772
	add	a4, t4, a4	! line 1772
	lw	a4, 0(a4)	! line 1772
	lw	a4, 8(a4)	! line 1772
	slli	a5, t5, 2	! line 1772
	add	a4, a4, a5	! line 1772
	lw	a4, 0(a4)	! line 1772
	bne	a4, a3, beq_else.22637	! line 1772-1778
	subi	a4, t0, 1	! line 1773
	slli	a4, a4, 2	! line 1773
	add	a4, t3, a4	! line 1773
	lw	a4, 0(a4)	! line 1773
	lw	a4, 8(a4)	! line 1773
	slli	a5, t5, 2	! line 1773
	add	a4, a4, a5	! line 1773
	lw	a4, 0(a4)	! line 1773
	bne	a4, a3, beq_else.22639	! line 1773-1777
	addi	a4, t0, 1	! line 1774
	slli	a4, a4, 2	! line 1774
	add	a4, t3, a4	! line 1774
	lw	a4, 0(a4)	! line 1774
	lw	a4, 8(a4)	! line 1774
	slli	a5, t5, 2	! line 1774
	add	a4, a4, a5	! line 1774
	lw	a4, 0(a4)	! line 1774
	bne	a4, a3, beq_else.22641	! line 1774-1776
	li	a3, 1	! line 1775
	jal	%zero, beq_cont.22642	! line 1774-1776
beq_else.22641:
	li	a3, 0	! line 1776
beq_cont.22642:
	jal	%zero, beq_cont.22640	! line 1773-1777
beq_else.22639:
	li	a3, 0	! line 1777
beq_cont.22640:
	jal	%zero, beq_cont.22638	! line 1772-1778
beq_else.22637:
	li	a3, 0	! line 1778
beq_cont.22638:
	jal	%zero, beq_cont.22636	! line 1791
beq_else.22635:
	li	a3, 0	! line 1779
beq_cont.22636:
	bne	a3, zero, beq_else.22643	! line 1791-1803
	blt	a2, t5, bge_else.22644	! line 1803
	lw	t0, 8(a1)	! line 1738-1745
	slli	t1, t5, 2	! line 1739
	add	t0, t0, t1	! line 1739
	lw	t0, 0(t0)	! line 1739
	blt	t0, zero, bge_else.22645	! line 1739-1745
	lw	t0, 12(a1)	! line 1740-1744
	slli	t1, t5, 2	! line 1741
	add	t0, t0, t1	! line 1741
	lw	t0, 0(t0)	! line 1741
	sw	t6, -4(sp)	! line 1741-1743
	sw	a1, -8(sp)	! line 1741-1743
	sw	t5, -12(sp)	! line 1741-1743
	bne	t0, zero, beq_else.22646	! line 1741-1743
	jal	%zero, beq_cont.22647	! line 1741-1743
beq_else.22646:
	mv	zero, a1	! line 1742
	mv	zero, t5	! line 1742
	mv	a6, a0	! line 1742
	mv	a0, a1	! line 1742
	mv	a1, t5	! line 1742
	subi	sp, sp, 16	! line 1742
	sw	ra, 0(sp)	! line 1742
	lw	tmp, 0(a6)	! line 1742
	jalr	ra, tmp, 0	! line 1742
	lw	ra, 0(sp)	! line 1742
	addi	sp, sp, 16	! line 1742
beq_cont.22647:
	lw	t0, -12(sp)	! line 1744
	addi	t1, t0, 1	! line 1744
	lw	t0, -8(sp)	! line 1744
	mv	zero, t0	! line 1744
	mv	zero, t1	! line 1744
	lw	a6, -4(sp)	! line 1744
	mv	a1, t1	! line 1744
	mv	a0, t0	! line 1744
	lw	tmp, 0(a6)	! line 1744
	jalr	%zero, tmp, 0	! line 1744
bge_else.22645:
	ret
bge_else.22644:
	ret
beq_else.22643:
	lw	a0, 12(a1)	! line 1794-1800
	slli	a1, t5, 2	! line 1795
	add	a0, a0, a1	! line 1795
	lw	a0, 0(a0)	! line 1795
	sw	a6, -16(sp)	! line 1795-1797
	sw	t1, -20(sp)	! line 1795-1797
	sw	t7, -24(sp)	! line 1795-1797
	sw	t6, -4(sp)	! line 1795-1797
	sw	t4, -28(sp)	! line 1795-1797
	sw	t2, -32(sp)	! line 1795-1797
	sw	t3, -36(sp)	! line 1795-1797
	sw	t0, -40(sp)	! line 1795-1797
	sw	t5, -12(sp)	! line 1795-1797
	bne	a0, zero, beq_else.22650	! line 1795-1797
	jal	%zero, beq_cont.22651	! line 1795-1797
beq_else.22650:
	mv	zero, t0	! line 1796
	mv	zero, t2	! line 1796
	mv	zero, t3	! line 1796
	mv	zero, t4	! line 1796
	mv	zero, t5	! line 1796
	mv	a4, t5	! line 1796
	mv	a3, t4	! line 1796
	mv	a2, t3	! line 1796
	mv	a1, t2	! line 1796
	mv	a0, t0	! line 1796
	mv	a6, t7	! line 1796
	subi	sp, sp, 48	! line 1796
	sw	ra, 0(sp)	! line 1796
	lw	tmp, 0(a6)	! line 1796
	jalr	ra, tmp, 0	! line 1796
	lw	ra, 0(sp)	! line 1796
	addi	sp, sp, 48	! line 1796
beq_cont.22651:
	lw	t0, -12(sp)	! line 1800
	addi	t1, t0, 1	! line 1800
	lw	t0, -40(sp)	! line 1785
	slli	t2, t0, 2	! line 1785
	lw	t3, -36(sp)	! line 1785
	add	t2, t3, t2	! line 1785
	lw	t2, 0(t2)	! line 1785
	li	t4, 4	! line 1786
	blt	t4, t1, bge_else.22652	! line 1786-1805
	lw	t4, 8(t2)	! line 1789-1804
	slli	t5, t1, 2	! line 1789
	add	t4, t4, t5	! line 1789
	lw	t4, 0(t4)	! line 1789
	blt	t4, zero, bge_else.22653	! line 1789-1804
	lw	t4, 8(t2)	! line 1791-1803
	slli	t5, t1, 2	! line 1769
	add	t4, t4, t5	! line 1769
	lw	t4, 0(t4)	! line 1769
	slli	t5, t0, 2	! line 1771
	lw	t6, -32(sp)	! line 1771
	add	t5, t6, t5	! line 1771
	lw	t5, 0(t5)	! line 1771
	lw	t5, 8(t5)	! line 1771
	slli	t7, t1, 2	! line 1771
	add	t5, t5, t7	! line 1771
	lw	t5, 0(t5)	! line 1771
	bne	t5, t4, beq_else.22654	! line 1791
	slli	t5, t0, 2	! line 1772
	lw	t7, -28(sp)	! line 1772
	add	t5, t7, t5	! line 1772
	lw	t5, 0(t5)	! line 1772
	lw	t5, 8(t5)	! line 1772
	slli	a0, t1, 2	! line 1772
	add	t5, t5, a0	! line 1772
	lw	t5, 0(t5)	! line 1772
	bne	t5, t4, beq_else.22656	! line 1772-1778
	subi	t5, t0, 1	! line 1773
	slli	t5, t5, 2	! line 1773
	add	t5, t3, t5	! line 1773
	lw	t5, 0(t5)	! line 1773
	lw	t5, 8(t5)	! line 1773
	slli	a0, t1, 2	! line 1773
	add	t5, t5, a0	! line 1773
	lw	t5, 0(t5)	! line 1773
	bne	t5, t4, beq_else.22658	! line 1773-1777
	addi	t5, t0, 1	! line 1774
	slli	t5, t5, 2	! line 1774
	add	t5, t3, t5	! line 1774
	lw	t5, 0(t5)	! line 1774
	lw	t5, 8(t5)	! line 1774
	slli	a0, t1, 2	! line 1774
	add	t5, t5, a0	! line 1774
	lw	t5, 0(t5)	! line 1774
	bne	t5, t4, beq_else.22660	! line 1774-1776
	li	t4, 1	! line 1775
	jal	%zero, beq_cont.22661	! line 1774-1776
beq_else.22660:
	li	t4, 0	! line 1776
beq_cont.22661:
	jal	%zero, beq_cont.22659	! line 1773-1777
beq_else.22658:
	li	t4, 0	! line 1777
beq_cont.22659:
	jal	%zero, beq_cont.22657	! line 1772-1778
beq_else.22656:
	li	t4, 0	! line 1778
beq_cont.22657:
	jal	%zero, beq_cont.22655	! line 1791
beq_else.22654:
	li	t4, 0	! line 1779
beq_cont.22655:
	bne	t4, zero, beq_else.22662	! line 1791-1803
	mv	zero, t2	! line 1803
	mv	zero, t1	! line 1803
	lw	a6, -4(sp)	! line 1803
	mv	a1, t1	! line 1803
	mv	a0, t2	! line 1803
	lw	tmp, 0(a6)	! line 1803
	jalr	%zero, tmp, 0	! line 1803
beq_else.22662:
	lw	t2, 12(t2)	! line 1794-1800
	slli	t4, t1, 2	! line 1795
	add	t2, t2, t4	! line 1795
	lw	t2, 0(t2)	! line 1795
	sw	t1, -44(sp)	! line 1795-1797
	bne	t2, zero, beq_else.22663	! line 1795-1797
	jal	%zero, beq_cont.22664	! line 1795-1797
beq_else.22663:
	mv	zero, t0	! line 1796
	mv	zero, t6	! line 1796
	mv	zero, t3	! line 1796
	lw	t2, -28(sp)	! line 1796
	mv	zero, t2	! line 1796
	mv	zero, t1	! line 1796
	lw	a6, -24(sp)	! line 1796
	mv	a4, t1	! line 1796
	mv	a3, t2	! line 1796
	mv	a2, t3	! line 1796
	mv	a1, t6	! line 1796
	mv	a0, t0	! line 1796
	subi	sp, sp, 48	! line 1796
	sw	ra, 0(sp)	! line 1796
	lw	tmp, 0(a6)	! line 1796
	jalr	ra, tmp, 0	! line 1796
	lw	ra, 0(sp)	! line 1796
	addi	sp, sp, 48	! line 1796
beq_cont.22664:
	lw	t0, -44(sp)	! line 1800
	addi	t5, t0, 1	! line 1800
	lw	t0, -40(sp)	! line 1800
	mv	zero, t0	! line 1800
	lw	t1, -20(sp)	! line 1800
	mv	zero, t1	! line 1800
	lw	t2, -32(sp)	! line 1800
	mv	zero, t2	! line 1800
	lw	t3, -36(sp)	! line 1800
	mv	zero, t3	! line 1800
	lw	t4, -28(sp)	! line 1800
	mv	zero, t4	! line 1800
	mv	zero, t5	! line 1800
	lw	a6, -16(sp)	! line 1800
	mv	a5, t5	! line 1800
	mv	a4, t4	! line 1800
	mv	a3, t3	! line 1800
	mv	a2, t2	! line 1800
	mv	a1, t1	! line 1800
	mv	a0, t0	! line 1800
	lw	tmp, 0(a6)	! line 1800
	jalr	%zero, tmp, 0	! line 1800
bge_else.22653:
	ret
bge_else.22652:
	ret
bge_else.22634:
	ret
bge_else.22633:
	ret
write_rgb.2925:
	lw	t1, 4(a6)	! line 0
	li	t2, 3	! line 1836
	bne	t0, t2, beq_else.22669	! line 1836-1847
	flw	f0, 0(t1)	! line 1837
	ftoi	t0, f0	! line 1824
	li	t2, 255	! line 1825
	blt	t2, t0, bge_else.22670	! line 1825
	blt	t0, zero, bge_else.22672	! line 1825
	jal	%zero, bge_cont.22673	! line 1825
bge_else.22672:
	li	t0, 0	! line 1825
bge_cont.22673:
	jal	%zero, bge_cont.22671	! line 1825
bge_else.22670:
	li	t0, 255	! line 1825
bge_cont.22671:
	mv	zero, t0	! line 1837
	sw	t1, -4(sp)	! line 1837
	mv	tmp, ra	! line 1837
	mv	a0, t0	! line 1837
	subi	sp, sp, 8	! line 1837
	sw	ra, 0(sp)	! line 1837
	jal	ra, print_int.2536	! line 1837
	lw	ra, 0(sp)	! line 1837
	addi	sp, sp, 8	! line 1837
	li	t0, 32	! line 1838
	print_char t0	! line 1838
	lw	t0, -4(sp)	! line 1839
	flw	f0, 4(t0)	! line 1839
	ftoi	t1, f0	! line 1824
	li	t2, 255	! line 1825
	blt	t2, t1, bge_else.22674	! line 1825
	blt	t1, zero, bge_else.22676	! line 1825
	jal	%zero, bge_cont.22677	! line 1825
bge_else.22676:
	li	t1, 0	! line 1825
bge_cont.22677:
	jal	%zero, bge_cont.22675	! line 1825
bge_else.22674:
	li	t1, 255	! line 1825
bge_cont.22675:
	mv	zero, t1	! line 1839
	mv	tmp, ra	! line 1839
	mv	a0, t1	! line 1839
	subi	sp, sp, 8	! line 1839
	sw	ra, 0(sp)	! line 1839
	jal	ra, print_int.2536	! line 1839
	lw	ra, 0(sp)	! line 1839
	addi	sp, sp, 8	! line 1839
	li	t0, 32	! line 1840
	print_char t0	! line 1840
	lw	t0, -4(sp)	! line 1841
	flw	f0, 8(t0)	! line 1841
	ftoi	t0, f0	! line 1824
	li	t1, 255	! line 1825
	blt	t1, t0, bge_else.22678	! line 1825
	blt	t0, zero, bge_else.22680	! line 1825
	jal	%zero, bge_cont.22681	! line 1825
bge_else.22680:
	li	t0, 0	! line 1825
bge_cont.22681:
	jal	%zero, bge_cont.22679	! line 1825
bge_else.22678:
	li	t0, 255	! line 1825
bge_cont.22679:
	mv	zero, t0	! line 1841
	mv	tmp, ra	! line 1841
	mv	a0, t0	! line 1841
	subi	sp, sp, 8	! line 1841
	sw	ra, 0(sp)	! line 1841
	jal	ra, print_int.2536	! line 1841
	lw	ra, 0(sp)	! line 1841
	addi	sp, sp, 8	! line 1841
	li	t0, 10	! line 1842
	print_char t0	! line 1842
	ret
beq_else.22669:
	flw	f0, 0(t1)	! line 1844
	ftoi	t0, f0	! line 1830
	li	t2, 255	! line 1831
	blt	t2, t0, bge_else.22682	! line 1831
	blt	t0, zero, bge_else.22684	! line 1831
	jal	%zero, bge_cont.22685	! line 1831
bge_else.22684:
	li	t0, 0	! line 1831
bge_cont.22685:
	jal	%zero, bge_cont.22683	! line 1831
bge_else.22682:
	li	t0, 255	! line 1831
bge_cont.22683:
	print_char t0	! line 1844
	flw	f0, 4(t1)	! line 1845
	ftoi	t0, f0	! line 1830
	li	t2, 255	! line 1831
	blt	t2, t0, bge_else.22686	! line 1831
	blt	t0, zero, bge_else.22688	! line 1831
	jal	%zero, bge_cont.22689	! line 1831
bge_else.22688:
	li	t0, 0	! line 1831
bge_cont.22689:
	jal	%zero, bge_cont.22687	! line 1831
bge_else.22686:
	li	t0, 255	! line 1831
bge_cont.22687:
	print_char t0	! line 1845
	flw	f0, 8(t1)	! line 1846
	ftoi	t0, f0	! line 1830
	li	t1, 255	! line 1831
	blt	t1, t0, bge_else.22690	! line 1831
	blt	t0, zero, bge_else.22692	! line 1831
	jal	%zero, bge_cont.22693	! line 1831
bge_else.22692:
	li	t0, 0	! line 1831
bge_cont.22693:
	jal	%zero, bge_cont.22691	! line 1831
bge_else.22690:
	li	t0, 255	! line 1831
bge_cont.22691:
	print_char t0	! line 1832
	ret
pretrace_diffuse_rays.2927:
	lw	t2, 28(a6)	! line 0
	lw	t3, 24(a6)	! line 0
	lw	t4, 20(a6)	! line 0
	lw	t5, 16(a6)	! line 0
	lw	t6, 12(a6)	! line 0
	lw	t7, 8(a6)	! line 0
	lw	a0, 4(a6)	! line 0
	li	a1, 4	! line 1856
	blt	a1, t1, bge_else.22694	! line 1856-1879
	lw	a1, 8(t0)	! line 1859-1878
	slli	a2, t1, 2	! line 1859
	add	a1, a1, a2	! line 1859
	lw	a1, 0(a1)	! line 1859
	blt	a1, zero, bge_else.22695	! line 1860-1878
	lw	a1, 12(t0)	! line 1862-1877
	slli	a2, t1, 2	! line 1863
	add	a1, a1, a2	! line 1863
	lw	a1, 0(a1)	! line 1863
	sw	a6, -4(sp)	! line 1863-1876
	sw	t6, -8(sp)	! line 1863-1876
	sw	t2, -12(sp)	! line 1863-1876
	sw	t4, -16(sp)	! line 1863-1876
	sw	t5, -20(sp)	! line 1863-1876
	sw	t3, -24(sp)	! line 1863-1876
	sw	t7, -28(sp)	! line 1863-1876
	sw	a0, -32(sp)	! line 1863-1876
	sw	t1, -36(sp)	! line 1863-1876
	bne	a1, zero, beq_else.22696	! line 1863-1876
	jal	%zero, beq_cont.22697	! line 1863-1876
beq_else.22696:
	lw	a1, 24(t0)	! line 1864-1875
	lw	a1, 0(a1)	! line 1864
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 56
	fsw	f0, 0(a0)	! line 49
	fsw	f0, 4(a0)	! line 50
	fsw	f0, 8(a0)	! line 1865
	lw	a2, 28(t0)	! line 1868-1875
	lw	a3, 4(t0)	! line 395
	slli	a1, a1, 2	! line 1871
	add	a1, t7, a1	! line 1871
	lw	a1, 0(a1)	! line 1871
	slli	a4, t1, 2	! line 1872
	add	a2, a2, a4	! line 1872
	lw	a2, 0(a2)	! line 1872
	slli	a4, t1, 2	! line 1873
	add	a3, a3, a4	! line 1873
	lw	a3, 0(a3)	! line 1873
	flw	f0, 0(a3)	! line 61
	fsw	f0, 0(t3)	! line 61
	flw	f0, 4(a3)	! line 62
	fsw	f0, 4(t3)	! line 62
	flw	f0, 8(a3)	! line 63
	fsw	f0, 8(t3)	! line 1040
	lw	a4, 0(t5)	! line 1041
	subi	a4, a4, 1	! line 1041
	mv	zero, a3	! line 1665
	mv	zero, a4	! line 1665
	sw	t0, -40(sp)	! line 1665
	sw	a3, -44(sp)	! line 1665
	sw	a2, -48(sp)	! line 1665
	sw	a1, -52(sp)	! line 1665
	mv	a1, a4	! line 1665
	mv	a0, a3	! line 1665
	mv	a6, t4	! line 1665
	subi	sp, sp, 56	! line 1665
	sw	ra, 0(sp)	! line 1665
	lw	tmp, 0(a6)	! line 1665
	jalr	ra, tmp, 0	! line 1665
	lw	ra, 0(sp)	! line 1665
	addi	sp, sp, 56	! line 1665
	li	t3, 118	! line 1668
	lw	t0, -52(sp)	! line 1870-1873
	mv	zero, t0	! line 1870-1873
	lw	t1, -48(sp)	! line 1870-1873
	mv	zero, t1	! line 1870-1873
	lw	t2, -44(sp)	! line 1870-1873
	mv	zero, t2	! line 1870-1873
	mv	zero, t3	! line 1870-1873
	lw	a6, -8(sp)	! line 1870-1873
	mv	a3, t3	! line 1870-1873
	mv	a2, t2	! line 1870-1873
	mv	a1, t1	! line 1870-1873
	mv	a0, t0	! line 1870-1873
	subi	sp, sp, 56	! line 1870-1873
	sw	ra, 0(sp)	! line 1870-1873
	lw	tmp, 0(a6)	! line 1870-1873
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
beq_cont.22697:
	lw	t1, -36(sp)	! line 1877
	addi	t1, t1, 1	! line 1877
	li	t2, 4	! line 1856
	blt	t2, t1, bge_else.22698	! line 1856-1879
	lw	t2, 8(t0)	! line 1859-1878
	slli	t3, t1, 2	! line 1859
	add	t2, t2, t3	! line 1859
	lw	t2, 0(t2)	! line 1859
	blt	t2, zero, bge_else.22699	! line 1860-1878
	lw	t2, 12(t0)	! line 1862-1877
	slli	t3, t1, 2	! line 1863
	add	t2, t2, t3	! line 1863
	lw	t2, 0(t2)	! line 1863
	sw	t1, -56(sp)	! line 1863-1876
	bne	t2, zero, beq_else.22700	! line 1863-1876
	jal	%zero, beq_cont.22701	! line 1863-1876
beq_else.22700:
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
	mv	zero, t5	! line 1665
	mv	zero, t6	! line 1665
	lw	a6, -16(sp)	! line 1665
	sw	t0, -40(sp)	! line 1665
	sw	t5, -60(sp)	! line 1665
	sw	t4, -64(sp)	! line 1665
	sw	t2, -68(sp)	! line 1665
	mv	a1, t6	! line 1665
	mv	a0, t5	! line 1665
	subi	sp, sp, 72	! line 1665
	sw	ra, 0(sp)	! line 1665
	lw	tmp, 0(a6)	! line 1665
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
	bne	t1, zero, beq_else.22702	! line 1654-1657
	lw	t1, 472(t0)	! line 1657
	la	tmp, l.16198
	flw	f1, 0(tmp)	! line 1657
	finv	f1, f1	! line 1657
	fmul	f0, f0, f1	! line 1657
	mv	zero, t1	! line 1657
	mv	zero, f0	! line 1657
	lw	a6, -12(sp)	! line 1657
	mv	a0, t1	! line 1657
	fmv	f8, f0	! line 1657
	subi	sp, sp, 72	! line 1657
	sw	ra, 0(sp)	! line 1657
	lw	tmp, 0(a6)	! line 1657
	jalr	ra, tmp, 0	! line 1657
	lw	ra, 0(sp)	! line 1657
	addi	sp, sp, 72	! line 1657
	jal	%zero, beq_cont.22703	! line 1654-1657
beq_else.22702:
	lw	t1, 476(t0)	! line 1655
	la	tmp, l.16169
	flw	f1, 0(tmp)	! line 1655
	finv	f1, f1	! line 1655
	fmul	f0, f0, f1	! line 1655
	mv	zero, t1	! line 1655
	mv	zero, f0	! line 1655
	lw	a6, -12(sp)	! line 1655
	mv	a0, t1	! line 1655
	fmv	f8, f0	! line 1655
	subi	sp, sp, 72	! line 1655
	sw	ra, 0(sp)	! line 1655
	lw	tmp, 0(a6)	! line 1655
	jalr	ra, tmp, 0	! line 1655
	lw	ra, 0(sp)	! line 1655
	addi	sp, sp, 72	! line 1655
beq_cont.22703:
	li	t3, 116	! line 1659
	lw	t0, -68(sp)	! line 1870-1873
	mv	zero, t0	! line 1870-1873
	lw	t1, -64(sp)	! line 1870-1873
	mv	zero, t1	! line 1870-1873
	lw	t2, -60(sp)	! line 1870-1873
	mv	zero, t2	! line 1870-1873
	mv	zero, t3	! line 1870-1873
	lw	a6, -8(sp)	! line 1870-1873
	mv	a3, t3	! line 1870-1873
	mv	a2, t2	! line 1870-1873
	mv	a1, t1	! line 1870-1873
	mv	a0, t0	! line 1870-1873
	subi	sp, sp, 72	! line 1870-1873
	sw	ra, 0(sp)	! line 1870-1873
	lw	tmp, 0(a6)	! line 1870-1873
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
beq_cont.22701:
	lw	t1, -56(sp)	! line 1877
	addi	t1, t1, 1	! line 1877
	mv	zero, t0	! line 1877
	mv	zero, t1	! line 1877
	lw	a6, -4(sp)	! line 1877
	mv	a1, t1	! line 1877
	mv	a0, t0	! line 1877
	lw	tmp, 0(a6)	! line 1877
	jalr	%zero, tmp, 0	! line 1877
bge_else.22699:
	ret
bge_else.22698:
	ret
bge_else.22695:
	ret
bge_else.22694:
	ret
pretrace_pixels.2930:
	lw	t3, 64(a6)	! line 0
	lw	t4, 60(a6)	! line 0
	lw	t5, 56(a6)	! line 0
	lw	t6, 52(a6)	! line 0
	lw	t7, 48(a6)	! line 0
	lw	a0, 44(a6)	! line 0
	lw	a1, 40(a6)	! line 0
	lw	a2, 36(a6)	! line 0
	lw	a3, 32(a6)	! line 0
	lw	a4, 28(a6)	! line 0
	lw	a5, 24(a6)	! line 0
	lw	s0, 20(a6)	! line 0
	lw	s1, 16(a6)	! line 0
	lw	s2, 12(a6)	! line 0
	lw	s3, 8(a6)	! line 0
	lw	s4, 4(a6)	! line 0
	blt	t1, zero, bge_else.22708	! line 1885-1905
	flw	f3, 0(a2)	! line 1887
	lw	a2, 0(s2)	! line 1887
	sub	a2, t1, a2	! line 1887
	itof	f4, a2	! line 1887
	fmul	f3, f3, f4	! line 1887
	flw	f4, 0(a1)	! line 1888
	fmul	f4, f4, f3	! line 1888
	fadd	f4, f4, f0	! line 1888
	fsw	f4, 0(a4)	! line 1888
	flw	f4, 4(a1)	! line 1889
	fmul	f4, f4, f3	! line 1889
	fadd	f4, f4, f1	! line 1889
	fsw	f4, 4(a4)	! line 1889
	flw	f4, 8(a1)	! line 1890
	fmul	f3, f4, f3	! line 1890
	fadd	f3, f3, f2	! line 1890
	fsw	f3, 8(a4)	! line 1890
	mv	zero, a4	! line 1891
	sw	a6, -4(sp)	! line 1891
	fsw	f2, -8(sp)	! line 1891
	fsw	f1, -12(sp)	! line 1891
	fsw	f0, -16(sp)	! line 1891
	sw	a5, -20(sp)	! line 1891
	sw	s1, -24(sp)	! line 1891
	sw	t5, -28(sp)	! line 1891
	sw	a0, -32(sp)	! line 1891
	sw	s0, -36(sp)	! line 1891
	sw	t6, -40(sp)	! line 1891
	sw	s3, -44(sp)	! line 1891
	sw	s4, -48(sp)	! line 1891
	sw	t2, -52(sp)	! line 1891
	sw	t4, -56(sp)	! line 1891
	sw	a4, -60(sp)	! line 1891
	sw	t0, -64(sp)	! line 1891
	sw	t1, -68(sp)	! line 1891
	sw	t7, -72(sp)	! line 1891
	sw	t3, -76(sp)	! line 1891
	sw	a3, -80(sp)	! line 1891
	mv	tmp, ra	! line 1891
	mv	a1, zero	! line 1891
	mv	a0, a4	! line 1891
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
	la	tmp, l.14389
	flw	f0, 0(tmp)	! line 1896
	lw	t1, -68(sp)	! line 1896
	slli	t2, t1, 2	! line 1896
	lw	t3, -64(sp)	! line 1896
	add	t2, t3, t2	! line 1896
	lw	t2, 0(t2)	! line 1896
	la	tmp, l.14330
	flw	f1, 0(tmp)	! line 1896
	mv	zero, f0	! line 1896
	lw	t4, -60(sp)	! line 1896
	mv	zero, t4	! line 1896
	mv	zero, t2	! line 1896
	mv	zero, f1	! line 1896
	lw	a6, -56(sp)	! line 1896
	mv	a2, t2	! line 1896
	mv	a1, t4	! line 1896
	mv	a0, zero	! line 1896
	fmv	f9, f1	! line 1896
	fmv	f8, f0	! line 1896
	subi	sp, sp, 88	! line 1896
	sw	ra, 0(sp)	! line 1896
	lw	tmp, 0(a6)	! line 1896
	jalr	ra, tmp, 0	! line 1896
	lw	ra, 0(sp)	! line 1896
	addi	sp, sp, 88	! line 1896
	lw	t0, -68(sp)	! line 1897
	slli	t1, t0, 2	! line 1897
	lw	t2, -64(sp)	! line 1897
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
	lw	t3, -52(sp)	! line 1898
	sw	t3, 0(t1)	! line 1898
	slli	t1, t0, 2	! line 1901
	add	t1, t2, t1	! line 1901
	lw	t1, 0(t1)	! line 1901
	lw	t4, 8(t1)	! line 1901
	lw	t4, 0(t4)	! line 1859
	blt	t4, zero, bge_else.22709	! line 1901
	lw	t4, 12(t1)	! line 1862-1877
	lw	t4, 0(t4)	! line 1863
	sw	t1, -84(sp)	! line 1863-1876
	bne	t4, zero, beq_else.22711	! line 1863-1876
	jal	%zero, beq_cont.22712	! line 1863-1876
beq_else.22711:
	lw	t4, 24(t1)	! line 1864-1875
	lw	t4, 0(t4)	! line 1864
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 56
	lw	t5, -48(sp)	! line 49
	fsw	f0, 0(t5)	! line 49
	fsw	f0, 4(t5)	! line 50
	fsw	f0, 8(t5)	! line 1865
	lw	t6, 28(t1)	! line 1868-1875
	lw	t7, 4(t1)	! line 395
	slli	t4, t4, 2	! line 1871
	lw	a0, -44(sp)	! line 1871
	add	t4, a0, t4	! line 1871
	lw	t4, 0(t4)	! line 1871
	lw	t6, 0(t6)	! line 1872
	lw	t7, 0(t7)	! line 1873
	flw	f0, 0(t7)	! line 61
	lw	a0, -40(sp)	! line 61
	fsw	f0, 0(a0)	! line 61
	flw	f0, 4(t7)	! line 62
	fsw	f0, 4(a0)	! line 62
	flw	f0, 8(t7)	! line 63
	fsw	f0, 8(a0)	! line 1040
	lw	a0, -36(sp)	! line 1041
	lw	a0, 0(a0)	! line 1041
	subi	a0, a0, 1	! line 1041
	mv	zero, t7	! line 1665
	mv	zero, a0	! line 1665
	lw	a6, -32(sp)	! line 1665
	sw	t7, -88(sp)	! line 1665
	sw	t6, -92(sp)	! line 1665
	sw	t4, -96(sp)	! line 1665
	mv	a1, a0	! line 1665
	mv	a0, t7	! line 1665
	subi	sp, sp, 104	! line 1665
	sw	ra, 0(sp)	! line 1665
	lw	tmp, 0(a6)	! line 1665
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
	bne	t1, zero, beq_else.22713	! line 1654-1657
	lw	t1, 472(t0)	! line 1657
	la	tmp, l.16198
	flw	f1, 0(tmp)	! line 1657
	finv	f1, f1	! line 1657
	fmul	f0, f0, f1	! line 1657
	mv	zero, t1	! line 1657
	mv	zero, f0	! line 1657
	lw	a6, -28(sp)	! line 1657
	mv	a0, t1	! line 1657
	fmv	f8, f0	! line 1657
	subi	sp, sp, 104	! line 1657
	sw	ra, 0(sp)	! line 1657
	lw	tmp, 0(a6)	! line 1657
	jalr	ra, tmp, 0	! line 1657
	lw	ra, 0(sp)	! line 1657
	addi	sp, sp, 104	! line 1657
	jal	%zero, beq_cont.22714	! line 1654-1657
beq_else.22713:
	lw	t1, 476(t0)	! line 1655
	la	tmp, l.16169
	flw	f1, 0(tmp)	! line 1655
	finv	f1, f1	! line 1655
	fmul	f0, f0, f1	! line 1655
	mv	zero, t1	! line 1655
	mv	zero, f0	! line 1655
	lw	a6, -28(sp)	! line 1655
	mv	a0, t1	! line 1655
	fmv	f8, f0	! line 1655
	subi	sp, sp, 104	! line 1655
	sw	ra, 0(sp)	! line 1655
	lw	tmp, 0(a6)	! line 1655
	jalr	ra, tmp, 0	! line 1655
	lw	ra, 0(sp)	! line 1655
	addi	sp, sp, 104	! line 1655
beq_cont.22714:
	li	t3, 116	! line 1659
	lw	t0, -96(sp)	! line 1870-1873
	mv	zero, t0	! line 1870-1873
	lw	t1, -92(sp)	! line 1870-1873
	mv	zero, t1	! line 1870-1873
	lw	t2, -88(sp)	! line 1870-1873
	mv	zero, t2	! line 1870-1873
	mv	zero, t3	! line 1870-1873
	lw	a6, -24(sp)	! line 1870-1873
	mv	a3, t3	! line 1870-1873
	mv	a2, t2	! line 1870-1873
	mv	a1, t1	! line 1870-1873
	mv	a0, t0	! line 1870-1873
	subi	sp, sp, 104	! line 1870-1873
	sw	ra, 0(sp)	! line 1870-1873
	lw	tmp, 0(a6)	! line 1870-1873
	jalr	ra, tmp, 0	! line 1870-1873
	lw	ra, 0(sp)	! line 1870-1873
	addi	sp, sp, 104	! line 1870-1873
	lw	t0, -84(sp)	! line 1874-1875
	lw	t1, 20(t0)	! line 1874-1875
	lw	t1, 0(t1)	! line 1875
	lw	t2, -48(sp)	! line 61
	flw	f0, 0(t2)	! line 61
	fsw	f0, 0(t1)	! line 61
	flw	f0, 4(t2)	! line 62
	fsw	f0, 4(t1)	! line 62
	flw	f0, 8(t2)	! line 63
	fsw	f0, 8(t1)	! line 63
beq_cont.22712:
	li	t1, 1	! line 1877
	lw	t0, -84(sp)	! line 1877
	mv	zero, t0	! line 1877
	mv	zero, t1	! line 1877
	lw	a6, -20(sp)	! line 1877
	mv	a1, t1	! line 1877
	mv	a0, t0	! line 1877
	subi	sp, sp, 104	! line 1877
	sw	ra, 0(sp)	! line 1877
	lw	tmp, 0(a6)	! line 1877
	jalr	ra, tmp, 0	! line 1877
	lw	ra, 0(sp)	! line 1877
	addi	sp, sp, 104	! line 1877
	jal	%zero, bge_cont.22710	! line 1901
bge_else.22709:
bge_cont.22710:
	lw	t0, -68(sp)	! line 1903
	subi	t1, t0, 1	! line 1903
	lw	t0, -52(sp)	! line 32
	addi	t0, t0, 1	! line 32
	li	t2, 5	! line 33
	blt	t0, t2, bge_else.22715	! line 1903
	subi	t2, t0, 5	! line 33
	jal	%zero, bge_cont.22716	! line 1903
bge_else.22715:
	mv	t2, t0	! line 33
bge_cont.22716:
	lw	t0, -64(sp)	! line 1903
	mv	zero, t0	! line 1903
	mv	zero, t1	! line 1903
	mv	zero, t2	! line 1903
	flw	f0, -16(sp)	! line 1903
	mv	zero, f0	! line 1903
	flw	f1, -12(sp)	! line 1903
	mv	zero, f1	! line 1903
	flw	f2, -8(sp)	! line 1903
	mv	zero, f2	! line 1903
	lw	a6, -4(sp)	! line 1903
	mv	a2, t2	! line 1903
	mv	a1, t1	! line 1903
	mv	a0, t0	! line 1903
	fmv	f10, f2	! line 1903
	fmv	f9, f1	! line 1903
	fmv	f8, f0	! line 1903
	lw	tmp, 0(a6)	! line 1903
	jalr	%zero, tmp, 0	! line 1903
bge_else.22708:
	ret
scan_pixel.2941:
	lw	t6, 28(a6)	! line 0
	lw	t7, 24(a6)	! line 0
	lw	a0, 20(a6)	! line 0
	lw	a1, 16(a6)	! line 0
	lw	a2, 12(a6)	! line 0
	lw	a3, 8(a6)	! line 0
	lw	a4, 4(a6)	! line 0
	lw	a5, 0(a1)	! line 1924
	blt	t0, a5, bge_else.22718	! line 1924-1939
	ret
bge_else.22718:
	slli	a5, t0, 2	! line 1927
	add	a5, t3, a5	! line 1927
	lw	a5, 0(a5)	! line 1927
	lw	a5, 0(a5)	! line 1927
	flw	f0, 0(a5)	! line 61
	fsw	f0, 0(a0)	! line 61
	flw	f0, 4(a5)	! line 62
	fsw	f0, 4(a0)	! line 62
	flw	f0, 8(a5)	! line 63
	fsw	f0, 8(a0)	! line 1927
	lw	a5, 4(a1)	! line 1751
	addi	s0, t1, 1	! line 1751
	blt	s0, a5, bge_else.22720	! line 1930
	li	a5, 0	! line 1759
	jal	%zero, bge_cont.22721	! line 1930
bge_else.22720:
	blt	zero, t1, bge_else.22722	! line 1752-1758
	li	a5, 0	! line 1758
	jal	%zero, bge_cont.22723	! line 1752-1758
bge_else.22722:
	lw	a5, 0(a1)	! line 1753
	addi	s0, t0, 1	! line 1753
	blt	s0, a5, bge_else.22724	! line 1753-1757
	li	a5, 0	! line 1757
	jal	%zero, bge_cont.22725	! line 1753-1757
bge_else.22724:
	blt	zero, t0, bge_else.22726	! line 1754-1756
	li	a5, 0	! line 1756
	jal	%zero, bge_cont.22727	! line 1754-1756
bge_else.22726:
	li	a5, 1	! line 1755
bge_cont.22727:
bge_cont.22725:
bge_cont.22723:
bge_cont.22721:
	sw	a6, -4(sp)	! line 1930-1933
	sw	t6, -8(sp)	! line 1930-1933
	sw	t7, -12(sp)	! line 1930-1933
	sw	t4, -16(sp)	! line 1930-1933
	sw	t2, -20(sp)	! line 1930-1933
	sw	a2, -24(sp)	! line 1930-1933
	sw	t1, -28(sp)	! line 1930-1933
	sw	t3, -32(sp)	! line 1930-1933
	sw	a1, -36(sp)	! line 1930-1933
	sw	t0, -40(sp)	! line 1930-1933
	sw	a0, -44(sp)	! line 1930-1933
	sw	t5, -48(sp)	! line 1930-1933
	bne	a5, zero, beq_else.22728	! line 1930-1933
	slli	a3, t0, 2	! line 1933
	add	a3, t3, a3	! line 1933
	lw	a3, 0(a3)	! line 1933
	lw	a5, 8(a3)	! line 1933
	lw	a5, 0(a5)	! line 1739
	blt	a5, zero, bge_else.22730	! line 1739-1745
	lw	a5, 12(a3)	! line 1740-1744
	lw	a5, 0(a5)	! line 1741
	sw	a3, -52(sp)	! line 1741-1743
	bne	a5, zero, beq_else.22732	! line 1741-1743
	jal	%zero, beq_cont.22733	! line 1741-1743
beq_else.22732:
	mv	zero, a3	! line 1742
	mv	a1, zero	! line 1742
	mv	a0, a3	! line 1742
	mv	a6, a4	! line 1742
	subi	sp, sp, 56	! line 1742
	sw	ra, 0(sp)	! line 1742
	lw	tmp, 0(a6)	! line 1742
	jalr	ra, tmp, 0	! line 1742
	lw	ra, 0(sp)	! line 1742
	addi	sp, sp, 56	! line 1742
beq_cont.22733:
	li	t1, 1	! line 1744
	lw	t0, -52(sp)	! line 1744
	mv	zero, t0	! line 1744
	mv	zero, t1	! line 1744
	lw	a6, -24(sp)	! line 1744
	mv	a1, t1	! line 1744
	mv	a0, t0	! line 1744
	subi	sp, sp, 56	! line 1744
	sw	ra, 0(sp)	! line 1744
	lw	tmp, 0(a6)	! line 1744
	jalr	ra, tmp, 0	! line 1744
	lw	ra, 0(sp)	! line 1744
	addi	sp, sp, 56	! line 1744
	jal	%zero, bge_cont.22731	! line 1739-1745
bge_else.22730:
bge_cont.22731:
	jal	%zero, beq_cont.22729	! line 1930-1933
beq_else.22728:
	slli	a4, t0, 2	! line 1785
	add	a4, t3, a4	! line 1785
	lw	a4, 0(a4)	! line 1785
	lw	a5, 8(a4)	! line 1786-1805
	lw	a5, 0(a5)	! line 1789
	blt	a5, zero, bge_else.22734	! line 1789-1804
	lw	a5, 8(a4)	! line 1791-1803
	lw	a5, 0(a5)	! line 1769
	slli	s0, t0, 2	! line 1771
	add	s0, t2, s0	! line 1771
	lw	s0, 0(s0)	! line 1771
	lw	s0, 8(s0)	! line 1771
	lw	s0, 0(s0)	! line 1771
	bne	s0, a5, beq_else.22736	! line 1791
	slli	s0, t0, 2	! line 1772
	add	s0, t4, s0	! line 1772
	lw	s0, 0(s0)	! line 1772
	lw	s0, 8(s0)	! line 1772
	lw	s0, 0(s0)	! line 1772
	bne	s0, a5, beq_else.22738	! line 1772-1778
	subi	s0, t0, 1	! line 1773
	slli	s0, s0, 2	! line 1773
	add	s0, t3, s0	! line 1773
	lw	s0, 0(s0)	! line 1773
	lw	s0, 8(s0)	! line 1773
	lw	s0, 0(s0)	! line 1773
	bne	s0, a5, beq_else.22740	! line 1773-1777
	addi	s0, t0, 1	! line 1774
	slli	s0, s0, 2	! line 1774
	add	s0, t3, s0	! line 1774
	lw	s0, 0(s0)	! line 1774
	lw	s0, 8(s0)	! line 1774
	lw	s0, 0(s0)	! line 1774
	bne	s0, a5, beq_else.22742	! line 1774-1776
	li	a5, 1	! line 1775
	jal	%zero, beq_cont.22743	! line 1774-1776
beq_else.22742:
	li	a5, 0	! line 1776
beq_cont.22743:
	jal	%zero, beq_cont.22741	! line 1773-1777
beq_else.22740:
	li	a5, 0	! line 1777
beq_cont.22741:
	jal	%zero, beq_cont.22739	! line 1772-1778
beq_else.22738:
	li	a5, 0	! line 1778
beq_cont.22739:
	jal	%zero, beq_cont.22737	! line 1791
beq_else.22736:
	li	a5, 0	! line 1779
beq_cont.22737:
	bne	a5, zero, beq_else.22744	! line 1791-1803
	mv	zero, a4	! line 1803
	mv	a1, zero	! line 1803
	mv	a0, a4	! line 1803
	mv	a6, a2	! line 1803
	subi	sp, sp, 56	! line 1803
	sw	ra, 0(sp)	! line 1803
	lw	tmp, 0(a6)	! line 1803
	jalr	ra, tmp, 0	! line 1803
	lw	ra, 0(sp)	! line 1803
	addi	sp, sp, 56	! line 1803
	jal	%zero, beq_cont.22745	! line 1791-1803
beq_else.22744:
	lw	a4, 12(a4)	! line 1794-1800
	lw	a4, 0(a4)	! line 1795
	bne	a4, zero, beq_else.22746	! line 1795-1797
	jal	%zero, beq_cont.22747	! line 1795-1797
beq_else.22746:
	mv	zero, t0	! line 1796
	mv	zero, t2	! line 1796
	mv	zero, t3	! line 1796
	mv	zero, t4	! line 1796
	mv	a4, zero	! line 1796
	mv	a2, t3	! line 1796
	mv	a1, t2	! line 1796
	mv	a0, t0	! line 1796
	mv	a6, a3	! line 1796
	mv	a3, t4	! line 1796
	subi	sp, sp, 56	! line 1796
	sw	ra, 0(sp)	! line 1796
	lw	tmp, 0(a6)	! line 1796
	jalr	ra, tmp, 0	! line 1796
	lw	ra, 0(sp)	! line 1796
	addi	sp, sp, 56	! line 1796
beq_cont.22747:
	li	t5, 1	! line 1800
	lw	t0, -40(sp)	! line 1800
	mv	zero, t0	! line 1800
	lw	t1, -28(sp)	! line 1800
	mv	zero, t1	! line 1800
	lw	t2, -20(sp)	! line 1800
	mv	zero, t2	! line 1800
	lw	t3, -32(sp)	! line 1800
	mv	zero, t3	! line 1800
	lw	t4, -16(sp)	! line 1800
	mv	zero, t4	! line 1800
	mv	zero, t5	! line 1800
	lw	a6, -12(sp)	! line 1800
	mv	a5, t5	! line 1800
	mv	a4, t4	! line 1800
	mv	a3, t3	! line 1800
	mv	a2, t2	! line 1800
	mv	a1, t1	! line 1800
	mv	a0, t0	! line 1800
	subi	sp, sp, 56	! line 1800
	sw	ra, 0(sp)	! line 1800
	lw	tmp, 0(a6)	! line 1800
	jalr	ra, tmp, 0	! line 1800
	lw	ra, 0(sp)	! line 1800
	addi	sp, sp, 56	! line 1800
beq_cont.22745:
	jal	%zero, bge_cont.22735	! line 1789-1804
bge_else.22734:
bge_cont.22735:
beq_cont.22729:
	li	t0, 3	! line 1836
	lw	t1, -48(sp)	! line 1936
	bne	t1, t0, beq_else.22748	! line 1936
	lw	t0, -44(sp)	! line 1837
	flw	f0, 0(t0)	! line 1837
	ftoi	t2, f0	! line 1824
	li	t3, 255	! line 1825
	blt	t3, t2, bge_else.22750	! line 1825
	blt	t2, zero, bge_else.22752	! line 1825
	jal	%zero, bge_cont.22753	! line 1825
bge_else.22752:
	li	t2, 0	! line 1825
bge_cont.22753:
	jal	%zero, bge_cont.22751	! line 1825
bge_else.22750:
	li	t2, 255	! line 1825
bge_cont.22751:
	mv	zero, t2	! line 1837
	mv	tmp, ra	! line 1837
	mv	a0, t2	! line 1837
	subi	sp, sp, 56	! line 1837
	sw	ra, 0(sp)	! line 1837
	jal	ra, print_int.2536	! line 1837
	lw	ra, 0(sp)	! line 1837
	addi	sp, sp, 56	! line 1837
	li	t0, 32	! line 1838
	print_char t0	! line 1838
	lw	t0, -44(sp)	! line 1839
	flw	f0, 4(t0)	! line 1839
	ftoi	t1, f0	! line 1824
	li	t2, 255	! line 1825
	blt	t2, t1, bge_else.22754	! line 1825
	blt	t1, zero, bge_else.22756	! line 1825
	jal	%zero, bge_cont.22757	! line 1825
bge_else.22756:
	li	t1, 0	! line 1825
bge_cont.22757:
	jal	%zero, bge_cont.22755	! line 1825
bge_else.22754:
	li	t1, 255	! line 1825
bge_cont.22755:
	mv	zero, t1	! line 1839
	mv	tmp, ra	! line 1839
	mv	a0, t1	! line 1839
	subi	sp, sp, 56	! line 1839
	sw	ra, 0(sp)	! line 1839
	jal	ra, print_int.2536	! line 1839
	lw	ra, 0(sp)	! line 1839
	addi	sp, sp, 56	! line 1839
	li	t0, 32	! line 1840
	print_char t0	! line 1840
	lw	t0, -44(sp)	! line 1841
	flw	f0, 8(t0)	! line 1841
	ftoi	t1, f0	! line 1824
	li	t2, 255	! line 1825
	blt	t2, t1, bge_else.22758	! line 1825
	blt	t1, zero, bge_else.22760	! line 1825
	jal	%zero, bge_cont.22761	! line 1825
bge_else.22760:
	li	t1, 0	! line 1825
bge_cont.22761:
	jal	%zero, bge_cont.22759	! line 1825
bge_else.22758:
	li	t1, 255	! line 1825
bge_cont.22759:
	mv	zero, t1	! line 1841
	mv	tmp, ra	! line 1841
	mv	a0, t1	! line 1841
	subi	sp, sp, 56	! line 1841
	sw	ra, 0(sp)	! line 1841
	jal	ra, print_int.2536	! line 1841
	lw	ra, 0(sp)	! line 1841
	addi	sp, sp, 56	! line 1841
	li	t0, 10	! line 1842
	print_char t0	! line 1842
	jal	%zero, beq_cont.22749	! line 1936
beq_else.22748:
	lw	t0, -44(sp)	! line 1844
	flw	f0, 0(t0)	! line 1844
	ftoi	t2, f0	! line 1830
	li	t3, 255	! line 1831
	blt	t3, t2, bge_else.22762	! line 1831
	blt	t2, zero, bge_else.22764	! line 1831
	jal	%zero, bge_cont.22765	! line 1831
bge_else.22764:
	li	t2, 0	! line 1831
bge_cont.22765:
	jal	%zero, bge_cont.22763	! line 1831
bge_else.22762:
	li	t2, 255	! line 1831
bge_cont.22763:
	print_char t2	! line 1844
	flw	f0, 4(t0)	! line 1845
	ftoi	t2, f0	! line 1830
	li	t3, 255	! line 1831
	blt	t3, t2, bge_else.22766	! line 1831
	blt	t2, zero, bge_else.22768	! line 1831
	jal	%zero, bge_cont.22769	! line 1831
bge_else.22768:
	li	t2, 0	! line 1831
bge_cont.22769:
	jal	%zero, bge_cont.22767	! line 1831
bge_else.22766:
	li	t2, 255	! line 1831
bge_cont.22767:
	print_char t2	! line 1845
	flw	f0, 8(t0)	! line 1846
	ftoi	t2, f0	! line 1830
	li	t3, 255	! line 1831
	blt	t3, t2, bge_else.22770	! line 1831
	blt	t2, zero, bge_else.22772	! line 1831
	jal	%zero, bge_cont.22773	! line 1831
bge_else.22772:
	li	t2, 0	! line 1831
bge_cont.22773:
	jal	%zero, bge_cont.22771	! line 1831
bge_else.22770:
	li	t2, 255	! line 1831
bge_cont.22771:
	print_char t2	! line 1832
beq_cont.22749:
	lw	t0, -40(sp)	! line 1938
	addi	t0, t0, 1	! line 1938
	lw	t1, -36(sp)	! line 1924
	lw	t2, 0(t1)	! line 1924
	blt	t0, t2, bge_else.22774	! line 1924-1939
	ret
bge_else.22774:
	slli	t2, t0, 2	! line 1927
	lw	t3, -32(sp)	! line 1927
	add	t2, t3, t2	! line 1927
	lw	t2, 0(t2)	! line 1927
	lw	t2, 0(t2)	! line 1927
	flw	f0, 0(t2)	! line 61
	lw	t4, -44(sp)	! line 61
	fsw	f0, 0(t4)	! line 61
	flw	f0, 4(t2)	! line 62
	fsw	f0, 4(t4)	! line 62
	flw	f0, 8(t2)	! line 63
	fsw	f0, 8(t4)	! line 1927
	lw	t2, 4(t1)	! line 1751
	lw	t4, -28(sp)	! line 1751
	addi	t5, t4, 1	! line 1751
	blt	t5, t2, bge_else.22776	! line 1930
	li	t1, 0	! line 1759
	jal	%zero, bge_cont.22777	! line 1930
bge_else.22776:
	blt	zero, t4, bge_else.22778	! line 1752-1758
	li	t1, 0	! line 1758
	jal	%zero, bge_cont.22779	! line 1752-1758
bge_else.22778:
	lw	t1, 0(t1)	! line 1753
	addi	t2, t0, 1	! line 1753
	blt	t2, t1, bge_else.22780	! line 1753-1757
	li	t1, 0	! line 1757
	jal	%zero, bge_cont.22781	! line 1753-1757
bge_else.22780:
	blt	zero, t0, bge_else.22782	! line 1754-1756
	li	t1, 0	! line 1756
	jal	%zero, bge_cont.22783	! line 1754-1756
bge_else.22782:
	li	t1, 1	! line 1755
bge_cont.22783:
bge_cont.22781:
bge_cont.22779:
bge_cont.22777:
	sw	t0, -56(sp)	! line 1930-1933
	bne	t1, zero, beq_else.22784	! line 1930-1933
	slli	t1, t0, 2	! line 1933
	add	t1, t3, t1	! line 1933
	lw	t1, 0(t1)	! line 1933
	mv	zero, t1	! line 1933
	lw	a6, -24(sp)	! line 1933
	mv	a1, zero	! line 1933
	mv	a0, t1	! line 1933
	subi	sp, sp, 64	! line 1933
	sw	ra, 0(sp)	! line 1933
	lw	tmp, 0(a6)	! line 1933
	jalr	ra, tmp, 0	! line 1933
	lw	ra, 0(sp)	! line 1933
	addi	sp, sp, 64	! line 1933
	jal	%zero, beq_cont.22785	! line 1930-1933
beq_else.22784:
	mv	zero, t0	! line 1931
	mv	zero, t4	! line 1931
	lw	t2, -20(sp)	! line 1931
	mv	zero, t2	! line 1931
	mv	zero, t3	! line 1931
	lw	t1, -16(sp)	! line 1931
	mv	zero, t1	! line 1931
	lw	a6, -12(sp)	! line 1931
	mv	a5, zero	! line 1931
	mv	a4, t1	! line 1931
	mv	a3, t3	! line 1931
	mv	a2, t2	! line 1931
	mv	a1, t4	! line 1931
	mv	a0, t0	! line 1931
	subi	sp, sp, 64	! line 1931
	sw	ra, 0(sp)	! line 1931
	lw	tmp, 0(a6)	! line 1931
	jalr	ra, tmp, 0	! line 1931
	lw	ra, 0(sp)	! line 1931
	addi	sp, sp, 64	! line 1931
beq_cont.22785:
	lw	t0, -48(sp)	! line 1936
	mv	zero, t0	! line 1936
	lw	a6, -8(sp)	! line 1936
	mv	a0, t0	! line 1936
	subi	sp, sp, 64	! line 1936
	sw	ra, 0(sp)	! line 1936
	lw	tmp, 0(a6)	! line 1936
	jalr	ra, tmp, 0	! line 1936
	lw	ra, 0(sp)	! line 1936
	addi	sp, sp, 64	! line 1936
	lw	t0, -56(sp)	! line 1938
	addi	t0, t0, 1	! line 1938
	mv	zero, t0	! line 1938
	lw	t1, -28(sp)	! line 1938
	mv	zero, t1	! line 1938
	lw	t2, -20(sp)	! line 1938
	mv	zero, t2	! line 1938
	lw	t3, -32(sp)	! line 1938
	mv	zero, t3	! line 1938
	lw	t4, -16(sp)	! line 1938
	mv	zero, t4	! line 1938
	lw	t5, -48(sp)	! line 1938
	mv	zero, t5	! line 1938
	lw	a6, -4(sp)	! line 1938
	mv	a5, t5	! line 1938
	mv	a4, t4	! line 1938
	mv	a3, t3	! line 1938
	mv	a2, t2	! line 1938
	mv	a1, t1	! line 1938
	mv	a0, t0	! line 1938
	lw	tmp, 0(a6)	! line 1938
	jalr	%zero, tmp, 0	! line 1938
scan_line.2948:
	lw	t6, 44(a6)	! line 0
	lw	t7, 40(a6)	! line 0
	lw	a0, 36(a6)	! line 0
	lw	a1, 32(a6)	! line 0
	lw	a2, 28(a6)	! line 0
	lw	a3, 24(a6)	! line 0
	lw	a4, 20(a6)	! line 0
	lw	a5, 16(a6)	! line 0
	lw	s0, 12(a6)	! line 0
	lw	s1, 8(a6)	! line 0
	lw	s2, 4(a6)	! line 0
	lw	s3, 4(s0)	! line 1945
	blt	t0, s3, bge_else.22786	! line 1945-1952
	ret
bge_else.22786:
	subi	s3, s3, 1	! line 1947
	sw	a6, -4(sp)	! line 1947-1949
	sw	a5, -8(sp)	! line 1947-1949
	sw	a0, -12(sp)	! line 1947-1949
	sw	a1, -16(sp)	! line 1947-1949
	sw	s1, -20(sp)	! line 1947-1949
	sw	a3, -24(sp)	! line 1947-1949
	sw	t4, -28(sp)	! line 1947-1949
	sw	a2, -32(sp)	! line 1947-1949
	sw	t6, -36(sp)	! line 1947-1949
	sw	t5, -40(sp)	! line 1947-1949
	sw	t7, -44(sp)	! line 1947-1949
	sw	t3, -48(sp)	! line 1947-1949
	sw	t1, -52(sp)	! line 1947-1949
	sw	s2, -56(sp)	! line 1947-1949
	sw	t0, -60(sp)	! line 1947-1949
	sw	a4, -64(sp)	! line 1947-1949
	sw	t2, -68(sp)	! line 1947-1949
	sw	s0, -72(sp)	! line 1947-1949
	blt	t0, s3, bge_else.22788	! line 1947-1949
	jal	%zero, bge_cont.22789	! line 1947-1949
bge_else.22788:
	addi	s3, t0, 1	! line 1948
	flw	f0, 0(a3)	! line 1910
	lw	s4, 4(s1)	! line 1910
	sub	s3, s3, s4	! line 1910
	itof	f1, s3	! line 1910
	fmul	f0, f0, f1	! line 1910
	flw	f1, 0(a1)	! line 1913
	fmul	f1, f1, f0	! line 1913
	flw	f2, 0(a0)	! line 1913
	fadd	f1, f1, f2	! line 1913
	flw	f2, 4(a1)	! line 1914
	fmul	f2, f2, f0	! line 1914
	flw	f3, 4(a0)	! line 1914
	fadd	f2, f2, f3	! line 1914
	flw	f3, 8(a1)	! line 1915
	fmul	f0, f3, f0	! line 1915
	flw	f3, 8(a0)	! line 1915
	fadd	f0, f0, f3	! line 1915
	lw	s3, 0(s0)	! line 1916
	subi	s3, s3, 1	! line 1916
	mv	zero, t3	! line 1916
	mv	zero, s3	! line 1916
	mv	zero, t4	! line 1916
	mv	zero, f1	! line 1916
	mv	zero, f2	! line 1916
	mv	zero, f0	! line 1916
	mv	a2, t4	! line 1916
	mv	a1, s3	! line 1916
	mv	a0, t3	! line 1916
	mv	a6, a5	! line 1916
	fmv	f10, f0	! line 1916
	fmv	f9, f2	! line 1916
	fmv	f8, f1	! line 1916
	subi	sp, sp, 80	! line 1916
	sw	ra, 0(sp)	! line 1916
	lw	tmp, 0(a6)	! line 1916
	jalr	ra, tmp, 0	! line 1916
	lw	ra, 0(sp)	! line 1916
	addi	sp, sp, 80	! line 1916
bge_cont.22789:
	lw	t0, -72(sp)	! line 1924
	lw	t1, 0(t0)	! line 1924
	blt	zero, t1, bge_else.22790	! line 1950
	jal	%zero, bge_cont.22791	! line 1950
bge_else.22790:
	lw	t3, -68(sp)	! line 1927
	lw	t1, 0(t3)	! line 1927
	lw	t1, 0(t1)	! line 1927
	flw	f0, 0(t1)	! line 61
	lw	t2, -64(sp)	! line 61
	fsw	f0, 0(t2)	! line 61
	flw	f0, 4(t1)	! line 62
	fsw	f0, 4(t2)	! line 62
	flw	f0, 8(t1)	! line 63
	fsw	f0, 8(t2)	! line 1927
	li	t1, 1	! line 1751
	lw	t2, 4(t0)	! line 1751
	lw	t4, -60(sp)	! line 1751
	addi	t5, t4, 1	! line 1751
	blt	t5, t2, bge_else.22792	! line 1930
	li	t1, 0	! line 1759
	jal	%zero, bge_cont.22793	! line 1930
bge_else.22792:
	blt	zero, t4, bge_else.22794	! line 1752-1758
	li	t1, 0	! line 1758
	jal	%zero, bge_cont.22795	! line 1752-1758
bge_else.22794:
	lw	t2, 0(t0)	! line 1753
	blt	t1, t2, bge_else.22796	! line 1753-1757
	li	t1, 0	! line 1757
	jal	%zero, bge_cont.22797	! line 1753-1757
bge_else.22796:
	li	t1, 0	! line 1754-1756
bge_cont.22797:
bge_cont.22795:
bge_cont.22793:
	bne	t1, zero, beq_else.22798	! line 1930-1933
	lw	t1, 0(t3)	! line 1933
	mv	zero, t1	! line 1933
	lw	a6, -56(sp)	! line 1933
	mv	a1, zero	! line 1933
	mv	a0, t1	! line 1933
	subi	sp, sp, 80	! line 1933
	sw	ra, 0(sp)	! line 1933
	lw	tmp, 0(a6)	! line 1933
	jalr	ra, tmp, 0	! line 1933
	lw	ra, 0(sp)	! line 1933
	addi	sp, sp, 80	! line 1933
	jal	%zero, beq_cont.22799	! line 1930-1933
beq_else.22798:
	mv	zero, t4	! line 1931
	lw	t2, -52(sp)	! line 1931
	mv	zero, t2	! line 1931
	mv	zero, t3	! line 1931
	lw	t1, -48(sp)	! line 1931
	mv	zero, t1	! line 1931
	lw	a6, -44(sp)	! line 1931
	mv	a5, zero	! line 1931
	mv	a4, t1	! line 1931
	mv	a3, t3	! line 1931
	mv	a2, t2	! line 1931
	mv	a1, t4	! line 1931
	mv	a0, zero	! line 1931
	subi	sp, sp, 80	! line 1931
	sw	ra, 0(sp)	! line 1931
	lw	tmp, 0(a6)	! line 1931
	jalr	ra, tmp, 0	! line 1931
	lw	ra, 0(sp)	! line 1931
	addi	sp, sp, 80	! line 1931
beq_cont.22799:
	lw	t0, -40(sp)	! line 1936
	mv	zero, t0	! line 1936
	lw	a6, -36(sp)	! line 1936
	mv	a0, t0	! line 1936
	subi	sp, sp, 80	! line 1936
	sw	ra, 0(sp)	! line 1936
	lw	tmp, 0(a6)	! line 1936
	jalr	ra, tmp, 0	! line 1936
	lw	ra, 0(sp)	! line 1936
	addi	sp, sp, 80	! line 1936
	li	t0, 1	! line 1938
	mv	zero, t0	! line 1938
	lw	t1, -60(sp)	! line 1938
	mv	zero, t1	! line 1938
	lw	t2, -52(sp)	! line 1938
	mv	zero, t2	! line 1938
	lw	t3, -68(sp)	! line 1938
	mv	zero, t3	! line 1938
	lw	t4, -48(sp)	! line 1938
	mv	zero, t4	! line 1938
	lw	t5, -40(sp)	! line 1938
	mv	zero, t5	! line 1938
	lw	a6, -32(sp)	! line 1938
	mv	a5, t5	! line 1938
	mv	a4, t4	! line 1938
	mv	a3, t3	! line 1938
	mv	a2, t2	! line 1938
	mv	a1, t1	! line 1938
	mv	a0, t0	! line 1938
	subi	sp, sp, 80	! line 1938
	sw	ra, 0(sp)	! line 1938
	lw	tmp, 0(a6)	! line 1938
	jalr	ra, tmp, 0	! line 1938
	lw	ra, 0(sp)	! line 1938
	addi	sp, sp, 80	! line 1938
bge_cont.22791:
	lw	t0, -60(sp)	! line 1951
	addi	t1, t0, 1	! line 1951
	lw	t0, -28(sp)	! line 32
	addi	t0, t0, 2	! line 32
	li	t2, 5	! line 33
	blt	t0, t2, bge_else.22800	! line 1951
	subi	t2, t0, 5	! line 33
	jal	%zero, bge_cont.22801	! line 1951
bge_else.22800:
	mv	t2, t0	! line 33
bge_cont.22801:
	lw	t0, -72(sp)	! line 1945
	lw	t3, 4(t0)	! line 1945
	blt	t1, t3, bge_else.22802	! line 1945-1952
	ret
bge_else.22802:
	subi	t3, t3, 1	! line 1947
	sw	t2, -76(sp)	! line 1947-1949
	sw	t1, -80(sp)	! line 1947-1949
	blt	t1, t3, bge_else.22804	! line 1947-1949
	jal	%zero, bge_cont.22805	! line 1947-1949
bge_else.22804:
	addi	t3, t1, 1	! line 1948
	lw	t4, -24(sp)	! line 1910
	flw	f0, 0(t4)	! line 1910
	lw	t4, -20(sp)	! line 1910
	lw	t4, 4(t4)	! line 1910
	sub	t3, t3, t4	! line 1910
	itof	f1, t3	! line 1910
	fmul	f0, f0, f1	! line 1910
	lw	t3, -16(sp)	! line 1913
	flw	f1, 0(t3)	! line 1913
	fmul	f1, f1, f0	! line 1913
	lw	t4, -12(sp)	! line 1913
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
	lw	t3, -52(sp)	! line 1916
	mv	zero, t3	! line 1916
	mv	zero, t0	! line 1916
	mv	zero, t2	! line 1916
	mv	zero, f1	! line 1916
	mv	zero, f2	! line 1916
	mv	zero, f0	! line 1916
	lw	a6, -8(sp)	! line 1916
	mv	a2, t2	! line 1916
	mv	a1, t0	! line 1916
	mv	a0, t3	! line 1916
	fmv	f10, f0	! line 1916
	fmv	f9, f2	! line 1916
	fmv	f8, f1	! line 1916
	subi	sp, sp, 88	! line 1916
	sw	ra, 0(sp)	! line 1916
	lw	tmp, 0(a6)	! line 1916
	jalr	ra, tmp, 0	! line 1916
	lw	ra, 0(sp)	! line 1916
	addi	sp, sp, 88	! line 1916
bge_cont.22805:
	lw	t1, -80(sp)	! line 1950
	mv	zero, t1	! line 1950
	lw	t2, -68(sp)	! line 1950
	mv	zero, t2	! line 1950
	lw	t3, -48(sp)	! line 1950
	mv	zero, t3	! line 1950
	lw	t4, -52(sp)	! line 1950
	mv	zero, t4	! line 1950
	lw	t5, -40(sp)	! line 1950
	mv	zero, t5	! line 1950
	lw	a6, -32(sp)	! line 1950
	mv	a5, t5	! line 1950
	mv	a4, t4	! line 1950
	mv	a3, t3	! line 1950
	mv	a2, t2	! line 1950
	mv	a1, t1	! line 1950
	mv	a0, zero	! line 1950
	subi	sp, sp, 88	! line 1950
	sw	ra, 0(sp)	! line 1950
	lw	tmp, 0(a6)	! line 1950
	jalr	ra, tmp, 0	! line 1950
	lw	ra, 0(sp)	! line 1950
	addi	sp, sp, 88	! line 1950
	lw	t0, -80(sp)	! line 1951
	addi	t0, t0, 1	! line 1951
	lw	t1, -76(sp)	! line 32
	addi	t1, t1, 2	! line 32
	li	t2, 5	! line 33
	blt	t1, t2, bge_else.22806	! line 1951
	subi	t4, t1, 5	! line 33
	jal	%zero, bge_cont.22807	! line 1951
bge_else.22806:
	mv	t4, t1	! line 33
bge_cont.22807:
	mv	zero, t0	! line 1951
	lw	t1, -48(sp)	! line 1951
	mv	zero, t1	! line 1951
	lw	t2, -52(sp)	! line 1951
	mv	zero, t2	! line 1951
	lw	t3, -68(sp)	! line 1951
	mv	zero, t3	! line 1951
	mv	zero, t4	! line 1951
	lw	t5, -40(sp)	! line 1951
	mv	zero, t5	! line 1951
	lw	a6, -4(sp)	! line 1951
	mv	a5, t5	! line 1951
	mv	a4, t4	! line 1951
	mv	a3, t3	! line 1951
	mv	a2, t2	! line 1951
	mv	a1, t1	! line 1951
	mv	a0, t0	! line 1951
	lw	tmp, 0(a6)	! line 1951
	jalr	%zero, tmp, 0	! line 1951
init_line_elements.2959:
	blt	t1, zero, bge_else.22808	! line 1985-1989
	li	t2, 3	! line 1972
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1972
	mv	zero, t2	! line 1972
	mv	zero, f0	! line 1972
	sw	t0, -4(sp)	! line 1972
	sw	t1, -8(sp)	! line 1972
	mv	tmp, ra	! line 1972
	mv	a0, t2	! line 1972
	fmv	f8, f0	! line 1972
	subi	sp, sp, 16	! line 1972
	sw	ra, 0(sp)	! line 1972
	jal	ra, min_caml_create_float_array	! line 1972
	lw	ra, 0(sp)	! line 1972
	addi	sp, sp, 16	! line 1972
	mv	t0, a0	! line 1972
	li	t1, 3	! line 1960
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1960
	mv	zero, t1	! line 1960
	mv	zero, f0	! line 1960
	sw	t0, -12(sp)	! line 1960
	mv	tmp, ra	! line 1960
	mv	a0, t1	! line 1960
	fmv	f8, f0	! line 1960
	subi	sp, sp, 16	! line 1960
	sw	ra, 0(sp)	! line 1960
	jal	ra, min_caml_create_float_array	! line 1960
	lw	ra, 0(sp)	! line 1960
	addi	sp, sp, 16	! line 1960
	mv	t1, a0	! line 1960
	li	t0, 5	! line 1961
	mv	zero, t0	! line 1961
	mv	zero, t1	! line 1961
	mv	tmp, ra	! line 1961
	mv	a1, t1	! line 1961
	mv	a0, t0	! line 1961
	subi	sp, sp, 16	! line 1961
	sw	ra, 0(sp)	! line 1961
	jal	ra, min_caml_create_array	! line 1961
	lw	ra, 0(sp)	! line 1961
	addi	sp, sp, 16	! line 1961
	mv	t0, a0	! line 1961
	li	t1, 3	! line 1962
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1962
	mv	zero, t1	! line 1962
	mv	zero, f0	! line 1962
	sw	t0, -16(sp)	! line 1962
	mv	tmp, ra	! line 1962
	mv	a0, t1	! line 1962
	fmv	f8, f0	! line 1962
	subi	sp, sp, 24	! line 1962
	sw	ra, 0(sp)	! line 1962
	jal	ra, min_caml_create_float_array	! line 1962
	lw	ra, 0(sp)	! line 1962
	addi	sp, sp, 24	! line 1962
	mv	t0, a0	! line 1962
	lw	t1, -16(sp)	! line 1962
	sw	t0, 4(t1)	! line 1962
	li	t0, 3	! line 1963
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1963
	mv	zero, t0	! line 1963
	mv	zero, f0	! line 1963
	mv	tmp, ra	! line 1963
	mv	a0, t0	! line 1963
	fmv	f8, f0	! line 1963
	subi	sp, sp, 24	! line 1963
	sw	ra, 0(sp)	! line 1963
	jal	ra, min_caml_create_float_array	! line 1963
	lw	ra, 0(sp)	! line 1963
	addi	sp, sp, 24	! line 1963
	mv	t0, a0	! line 1963
	lw	t1, -16(sp)	! line 1963
	sw	t0, 8(t1)	! line 1963
	li	t0, 3	! line 1964
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1964
	mv	zero, t0	! line 1964
	mv	zero, f0	! line 1964
	mv	tmp, ra	! line 1964
	mv	a0, t0	! line 1964
	fmv	f8, f0	! line 1964
	subi	sp, sp, 24	! line 1964
	sw	ra, 0(sp)	! line 1964
	jal	ra, min_caml_create_float_array	! line 1964
	lw	ra, 0(sp)	! line 1964
	addi	sp, sp, 24	! line 1964
	mv	t0, a0	! line 1964
	lw	t1, -16(sp)	! line 1964
	sw	t0, 12(t1)	! line 1964
	li	t0, 3	! line 1965
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1965
	mv	zero, t0	! line 1965
	mv	zero, f0	! line 1965
	mv	tmp, ra	! line 1965
	mv	a0, t0	! line 1965
	fmv	f8, f0	! line 1965
	subi	sp, sp, 24	! line 1965
	sw	ra, 0(sp)	! line 1965
	jal	ra, min_caml_create_float_array	! line 1965
	lw	ra, 0(sp)	! line 1965
	addi	sp, sp, 24	! line 1965
	mv	t0, a0	! line 1965
	lw	t1, -16(sp)	! line 1965
	sw	t0, 16(t1)	! line 1965
	li	t0, 5	! line 1974
	mv	zero, t0	! line 1974
	mv	tmp, ra	! line 1974
	mv	a1, zero	! line 1974
	mv	a0, t0	! line 1974
	subi	sp, sp, 24	! line 1974
	sw	ra, 0(sp)	! line 1974
	jal	ra, min_caml_create_array	! line 1974
	lw	ra, 0(sp)	! line 1974
	addi	sp, sp, 24	! line 1974
	mv	t0, a0	! line 1974
	li	t1, 5	! line 1975
	mv	zero, t1	! line 1975
	sw	t0, -20(sp)	! line 1975
	mv	tmp, ra	! line 1975
	mv	a1, zero	! line 1975
	mv	a0, t1	! line 1975
	subi	sp, sp, 24	! line 1975
	sw	ra, 0(sp)	! line 1975
	jal	ra, min_caml_create_array	! line 1975
	lw	ra, 0(sp)	! line 1975
	addi	sp, sp, 24	! line 1975
	mv	t0, a0	! line 1975
	li	t1, 3	! line 1960
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1960
	mv	zero, t1	! line 1960
	mv	zero, f0	! line 1960
	sw	t0, -24(sp)	! line 1960
	mv	tmp, ra	! line 1960
	mv	a0, t1	! line 1960
	fmv	f8, f0	! line 1960
	subi	sp, sp, 32	! line 1960
	sw	ra, 0(sp)	! line 1960
	jal	ra, min_caml_create_float_array	! line 1960
	lw	ra, 0(sp)	! line 1960
	addi	sp, sp, 32	! line 1960
	mv	t1, a0	! line 1960
	li	t0, 5	! line 1961
	mv	zero, t0	! line 1961
	mv	zero, t1	! line 1961
	mv	tmp, ra	! line 1961
	mv	a1, t1	! line 1961
	mv	a0, t0	! line 1961
	subi	sp, sp, 32	! line 1961
	sw	ra, 0(sp)	! line 1961
	jal	ra, min_caml_create_array	! line 1961
	lw	ra, 0(sp)	! line 1961
	addi	sp, sp, 32	! line 1961
	mv	t0, a0	! line 1961
	li	t1, 3	! line 1962
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1962
	mv	zero, t1	! line 1962
	mv	zero, f0	! line 1962
	sw	t0, -28(sp)	! line 1962
	mv	tmp, ra	! line 1962
	mv	a0, t1	! line 1962
	fmv	f8, f0	! line 1962
	subi	sp, sp, 32	! line 1962
	sw	ra, 0(sp)	! line 1962
	jal	ra, min_caml_create_float_array	! line 1962
	lw	ra, 0(sp)	! line 1962
	addi	sp, sp, 32	! line 1962
	mv	t0, a0	! line 1962
	lw	t1, -28(sp)	! line 1962
	sw	t0, 4(t1)	! line 1962
	li	t0, 3	! line 1963
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1963
	mv	zero, t0	! line 1963
	mv	zero, f0	! line 1963
	mv	tmp, ra	! line 1963
	mv	a0, t0	! line 1963
	fmv	f8, f0	! line 1963
	subi	sp, sp, 32	! line 1963
	sw	ra, 0(sp)	! line 1963
	jal	ra, min_caml_create_float_array	! line 1963
	lw	ra, 0(sp)	! line 1963
	addi	sp, sp, 32	! line 1963
	mv	t0, a0	! line 1963
	lw	t1, -28(sp)	! line 1963
	sw	t0, 8(t1)	! line 1963
	li	t0, 3	! line 1964
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1964
	mv	zero, t0	! line 1964
	mv	zero, f0	! line 1964
	mv	tmp, ra	! line 1964
	mv	a0, t0	! line 1964
	fmv	f8, f0	! line 1964
	subi	sp, sp, 32	! line 1964
	sw	ra, 0(sp)	! line 1964
	jal	ra, min_caml_create_float_array	! line 1964
	lw	ra, 0(sp)	! line 1964
	addi	sp, sp, 32	! line 1964
	mv	t0, a0	! line 1964
	lw	t1, -28(sp)	! line 1964
	sw	t0, 12(t1)	! line 1964
	li	t0, 3	! line 1965
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1965
	mv	zero, t0	! line 1965
	mv	zero, f0	! line 1965
	mv	tmp, ra	! line 1965
	mv	a0, t0	! line 1965
	fmv	f8, f0	! line 1965
	subi	sp, sp, 32	! line 1965
	sw	ra, 0(sp)	! line 1965
	jal	ra, min_caml_create_float_array	! line 1965
	lw	ra, 0(sp)	! line 1965
	addi	sp, sp, 32	! line 1965
	mv	t0, a0	! line 1965
	lw	t1, -28(sp)	! line 1965
	sw	t0, 16(t1)	! line 1965
	li	t0, 3	! line 1960
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1960
	mv	zero, t0	! line 1960
	mv	zero, f0	! line 1960
	mv	tmp, ra	! line 1960
	mv	a0, t0	! line 1960
	fmv	f8, f0	! line 1960
	subi	sp, sp, 32	! line 1960
	sw	ra, 0(sp)	! line 1960
	jal	ra, min_caml_create_float_array	! line 1960
	lw	ra, 0(sp)	! line 1960
	addi	sp, sp, 32	! line 1960
	mv	t1, a0	! line 1960
	li	t0, 5	! line 1961
	mv	zero, t0	! line 1961
	mv	zero, t1	! line 1961
	mv	tmp, ra	! line 1961
	mv	a1, t1	! line 1961
	mv	a0, t0	! line 1961
	subi	sp, sp, 32	! line 1961
	sw	ra, 0(sp)	! line 1961
	jal	ra, min_caml_create_array	! line 1961
	lw	ra, 0(sp)	! line 1961
	addi	sp, sp, 32	! line 1961
	mv	t0, a0	! line 1961
	li	t1, 3	! line 1962
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1962
	mv	zero, t1	! line 1962
	mv	zero, f0	! line 1962
	sw	t0, -32(sp)	! line 1962
	mv	tmp, ra	! line 1962
	mv	a0, t1	! line 1962
	fmv	f8, f0	! line 1962
	subi	sp, sp, 40	! line 1962
	sw	ra, 0(sp)	! line 1962
	jal	ra, min_caml_create_float_array	! line 1962
	lw	ra, 0(sp)	! line 1962
	addi	sp, sp, 40	! line 1962
	mv	t0, a0	! line 1962
	lw	t1, -32(sp)	! line 1962
	sw	t0, 4(t1)	! line 1962
	li	t0, 3	! line 1963
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1963
	mv	zero, t0	! line 1963
	mv	zero, f0	! line 1963
	mv	tmp, ra	! line 1963
	mv	a0, t0	! line 1963
	fmv	f8, f0	! line 1963
	subi	sp, sp, 40	! line 1963
	sw	ra, 0(sp)	! line 1963
	jal	ra, min_caml_create_float_array	! line 1963
	lw	ra, 0(sp)	! line 1963
	addi	sp, sp, 40	! line 1963
	mv	t0, a0	! line 1963
	lw	t1, -32(sp)	! line 1963
	sw	t0, 8(t1)	! line 1963
	li	t0, 3	! line 1964
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1964
	mv	zero, t0	! line 1964
	mv	zero, f0	! line 1964
	mv	tmp, ra	! line 1964
	mv	a0, t0	! line 1964
	fmv	f8, f0	! line 1964
	subi	sp, sp, 40	! line 1964
	sw	ra, 0(sp)	! line 1964
	jal	ra, min_caml_create_float_array	! line 1964
	lw	ra, 0(sp)	! line 1964
	addi	sp, sp, 40	! line 1964
	mv	t0, a0	! line 1964
	lw	t1, -32(sp)	! line 1964
	sw	t0, 12(t1)	! line 1964
	li	t0, 3	! line 1965
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1965
	mv	zero, t0	! line 1965
	mv	zero, f0	! line 1965
	mv	tmp, ra	! line 1965
	mv	a0, t0	! line 1965
	fmv	f8, f0	! line 1965
	subi	sp, sp, 40	! line 1965
	sw	ra, 0(sp)	! line 1965
	jal	ra, min_caml_create_float_array	! line 1965
	lw	ra, 0(sp)	! line 1965
	addi	sp, sp, 40	! line 1965
	mv	t0, a0	! line 1965
	lw	t1, -32(sp)	! line 1965
	sw	t0, 16(t1)	! line 1965
	li	t0, 1	! line 1978
	mv	zero, t0	! line 1978
	mv	tmp, ra	! line 1978
	mv	a1, zero	! line 1978
	mv	a0, t0	! line 1978
	subi	sp, sp, 40	! line 1978
	sw	ra, 0(sp)	! line 1978
	jal	ra, min_caml_create_array	! line 1978
	lw	ra, 0(sp)	! line 1978
	addi	sp, sp, 40	! line 1978
	mv	t0, a0	! line 1978
	li	t1, 3	! line 1960
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1960
	mv	zero, t1	! line 1960
	mv	zero, f0	! line 1960
	sw	t0, -36(sp)	! line 1960
	mv	tmp, ra	! line 1960
	mv	a0, t1	! line 1960
	fmv	f8, f0	! line 1960
	subi	sp, sp, 40	! line 1960
	sw	ra, 0(sp)	! line 1960
	jal	ra, min_caml_create_float_array	! line 1960
	lw	ra, 0(sp)	! line 1960
	addi	sp, sp, 40	! line 1960
	mv	t1, a0	! line 1960
	li	t0, 5	! line 1961
	mv	zero, t0	! line 1961
	mv	zero, t1	! line 1961
	mv	tmp, ra	! line 1961
	mv	a1, t1	! line 1961
	mv	a0, t0	! line 1961
	subi	sp, sp, 40	! line 1961
	sw	ra, 0(sp)	! line 1961
	jal	ra, min_caml_create_array	! line 1961
	lw	ra, 0(sp)	! line 1961
	addi	sp, sp, 40	! line 1961
	mv	t0, a0	! line 1961
	li	t1, 3	! line 1962
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1962
	mv	zero, t1	! line 1962
	mv	zero, f0	! line 1962
	sw	t0, -40(sp)	! line 1962
	mv	tmp, ra	! line 1962
	mv	a0, t1	! line 1962
	fmv	f8, f0	! line 1962
	subi	sp, sp, 48	! line 1962
	sw	ra, 0(sp)	! line 1962
	jal	ra, min_caml_create_float_array	! line 1962
	lw	ra, 0(sp)	! line 1962
	addi	sp, sp, 48	! line 1962
	mv	t0, a0	! line 1962
	lw	t1, -40(sp)	! line 1962
	sw	t0, 4(t1)	! line 1962
	li	t0, 3	! line 1963
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1963
	mv	zero, t0	! line 1963
	mv	zero, f0	! line 1963
	mv	tmp, ra	! line 1963
	mv	a0, t0	! line 1963
	fmv	f8, f0	! line 1963
	subi	sp, sp, 48	! line 1963
	sw	ra, 0(sp)	! line 1963
	jal	ra, min_caml_create_float_array	! line 1963
	lw	ra, 0(sp)	! line 1963
	addi	sp, sp, 48	! line 1963
	mv	t0, a0	! line 1963
	lw	t1, -40(sp)	! line 1963
	sw	t0, 8(t1)	! line 1963
	li	t0, 3	! line 1964
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1964
	mv	zero, t0	! line 1964
	mv	zero, f0	! line 1964
	mv	tmp, ra	! line 1964
	mv	a0, t0	! line 1964
	fmv	f8, f0	! line 1964
	subi	sp, sp, 48	! line 1964
	sw	ra, 0(sp)	! line 1964
	jal	ra, min_caml_create_float_array	! line 1964
	lw	ra, 0(sp)	! line 1964
	addi	sp, sp, 48	! line 1964
	mv	t0, a0	! line 1964
	lw	t1, -40(sp)	! line 1964
	sw	t0, 12(t1)	! line 1964
	li	t0, 3	! line 1965
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1965
	mv	zero, t0	! line 1965
	mv	zero, f0	! line 1965
	mv	tmp, ra	! line 1965
	mv	a0, t0	! line 1965
	fmv	f8, f0	! line 1965
	subi	sp, sp, 48	! line 1965
	sw	ra, 0(sp)	! line 1965
	jal	ra, min_caml_create_float_array	! line 1965
	lw	ra, 0(sp)	! line 1965
	addi	sp, sp, 48	! line 1965
	mv	t0, a0	! line 1965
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
	blt	t0, zero, bge_else.22809	! line 1985-1989
	li	t1, 3	! line 1972
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1972
	mv	zero, t1	! line 1972
	mv	zero, f0	! line 1972
	sw	t0, -44(sp)	! line 1972
	mv	tmp, ra	! line 1972
	mv	a0, t1	! line 1972
	fmv	f8, f0	! line 1972
	subi	sp, sp, 48	! line 1972
	sw	ra, 0(sp)	! line 1972
	jal	ra, min_caml_create_float_array	! line 1972
	lw	ra, 0(sp)	! line 1972
	addi	sp, sp, 48	! line 1972
	mv	t0, a0	! line 1972
	li	t1, 3	! line 1960
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1960
	mv	zero, t1	! line 1960
	mv	zero, f0	! line 1960
	sw	t0, -48(sp)	! line 1960
	mv	tmp, ra	! line 1960
	mv	a0, t1	! line 1960
	fmv	f8, f0	! line 1960
	subi	sp, sp, 56	! line 1960
	sw	ra, 0(sp)	! line 1960
	jal	ra, min_caml_create_float_array	! line 1960
	lw	ra, 0(sp)	! line 1960
	addi	sp, sp, 56	! line 1960
	mv	t1, a0	! line 1960
	li	t0, 5	! line 1961
	mv	zero, t0	! line 1961
	mv	zero, t1	! line 1961
	mv	tmp, ra	! line 1961
	mv	a1, t1	! line 1961
	mv	a0, t0	! line 1961
	subi	sp, sp, 56	! line 1961
	sw	ra, 0(sp)	! line 1961
	jal	ra, min_caml_create_array	! line 1961
	lw	ra, 0(sp)	! line 1961
	addi	sp, sp, 56	! line 1961
	mv	t0, a0	! line 1961
	li	t1, 3	! line 1962
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1962
	mv	zero, t1	! line 1962
	mv	zero, f0	! line 1962
	sw	t0, -52(sp)	! line 1962
	mv	tmp, ra	! line 1962
	mv	a0, t1	! line 1962
	fmv	f8, f0	! line 1962
	subi	sp, sp, 56	! line 1962
	sw	ra, 0(sp)	! line 1962
	jal	ra, min_caml_create_float_array	! line 1962
	lw	ra, 0(sp)	! line 1962
	addi	sp, sp, 56	! line 1962
	mv	t0, a0	! line 1962
	lw	t1, -52(sp)	! line 1962
	sw	t0, 4(t1)	! line 1962
	li	t0, 3	! line 1963
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1963
	mv	zero, t0	! line 1963
	mv	zero, f0	! line 1963
	mv	tmp, ra	! line 1963
	mv	a0, t0	! line 1963
	fmv	f8, f0	! line 1963
	subi	sp, sp, 56	! line 1963
	sw	ra, 0(sp)	! line 1963
	jal	ra, min_caml_create_float_array	! line 1963
	lw	ra, 0(sp)	! line 1963
	addi	sp, sp, 56	! line 1963
	mv	t0, a0	! line 1963
	lw	t1, -52(sp)	! line 1963
	sw	t0, 8(t1)	! line 1963
	li	t0, 3	! line 1964
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1964
	mv	zero, t0	! line 1964
	mv	zero, f0	! line 1964
	mv	tmp, ra	! line 1964
	mv	a0, t0	! line 1964
	fmv	f8, f0	! line 1964
	subi	sp, sp, 56	! line 1964
	sw	ra, 0(sp)	! line 1964
	jal	ra, min_caml_create_float_array	! line 1964
	lw	ra, 0(sp)	! line 1964
	addi	sp, sp, 56	! line 1964
	mv	t0, a0	! line 1964
	lw	t1, -52(sp)	! line 1964
	sw	t0, 12(t1)	! line 1964
	li	t0, 3	! line 1965
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1965
	mv	zero, t0	! line 1965
	mv	zero, f0	! line 1965
	mv	tmp, ra	! line 1965
	mv	a0, t0	! line 1965
	fmv	f8, f0	! line 1965
	subi	sp, sp, 56	! line 1965
	sw	ra, 0(sp)	! line 1965
	jal	ra, min_caml_create_float_array	! line 1965
	lw	ra, 0(sp)	! line 1965
	addi	sp, sp, 56	! line 1965
	mv	t0, a0	! line 1965
	lw	t1, -52(sp)	! line 1965
	sw	t0, 16(t1)	! line 1965
	li	t0, 5	! line 1974
	mv	zero, t0	! line 1974
	mv	tmp, ra	! line 1974
	mv	a1, zero	! line 1974
	mv	a0, t0	! line 1974
	subi	sp, sp, 56	! line 1974
	sw	ra, 0(sp)	! line 1974
	jal	ra, min_caml_create_array	! line 1974
	lw	ra, 0(sp)	! line 1974
	addi	sp, sp, 56	! line 1974
	mv	t0, a0	! line 1974
	li	t1, 5	! line 1975
	mv	zero, t1	! line 1975
	sw	t0, -56(sp)	! line 1975
	mv	tmp, ra	! line 1975
	mv	a1, zero	! line 1975
	mv	a0, t1	! line 1975
	subi	sp, sp, 64	! line 1975
	sw	ra, 0(sp)	! line 1975
	jal	ra, min_caml_create_array	! line 1975
	lw	ra, 0(sp)	! line 1975
	addi	sp, sp, 64	! line 1975
	mv	t0, a0	! line 1975
	li	t1, 3	! line 1960
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1960
	mv	zero, t1	! line 1960
	mv	zero, f0	! line 1960
	sw	t0, -60(sp)	! line 1960
	mv	tmp, ra	! line 1960
	mv	a0, t1	! line 1960
	fmv	f8, f0	! line 1960
	subi	sp, sp, 64	! line 1960
	sw	ra, 0(sp)	! line 1960
	jal	ra, min_caml_create_float_array	! line 1960
	lw	ra, 0(sp)	! line 1960
	addi	sp, sp, 64	! line 1960
	mv	t1, a0	! line 1960
	li	t0, 5	! line 1961
	mv	zero, t0	! line 1961
	mv	zero, t1	! line 1961
	mv	tmp, ra	! line 1961
	mv	a1, t1	! line 1961
	mv	a0, t0	! line 1961
	subi	sp, sp, 64	! line 1961
	sw	ra, 0(sp)	! line 1961
	jal	ra, min_caml_create_array	! line 1961
	lw	ra, 0(sp)	! line 1961
	addi	sp, sp, 64	! line 1961
	mv	t0, a0	! line 1961
	li	t1, 3	! line 1962
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1962
	mv	zero, t1	! line 1962
	mv	zero, f0	! line 1962
	sw	t0, -64(sp)	! line 1962
	mv	tmp, ra	! line 1962
	mv	a0, t1	! line 1962
	fmv	f8, f0	! line 1962
	subi	sp, sp, 72	! line 1962
	sw	ra, 0(sp)	! line 1962
	jal	ra, min_caml_create_float_array	! line 1962
	lw	ra, 0(sp)	! line 1962
	addi	sp, sp, 72	! line 1962
	mv	t0, a0	! line 1962
	lw	t1, -64(sp)	! line 1962
	sw	t0, 4(t1)	! line 1962
	li	t0, 3	! line 1963
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1963
	mv	zero, t0	! line 1963
	mv	zero, f0	! line 1963
	mv	tmp, ra	! line 1963
	mv	a0, t0	! line 1963
	fmv	f8, f0	! line 1963
	subi	sp, sp, 72	! line 1963
	sw	ra, 0(sp)	! line 1963
	jal	ra, min_caml_create_float_array	! line 1963
	lw	ra, 0(sp)	! line 1963
	addi	sp, sp, 72	! line 1963
	mv	t0, a0	! line 1963
	lw	t1, -64(sp)	! line 1963
	sw	t0, 8(t1)	! line 1963
	li	t0, 3	! line 1964
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1964
	mv	zero, t0	! line 1964
	mv	zero, f0	! line 1964
	mv	tmp, ra	! line 1964
	mv	a0, t0	! line 1964
	fmv	f8, f0	! line 1964
	subi	sp, sp, 72	! line 1964
	sw	ra, 0(sp)	! line 1964
	jal	ra, min_caml_create_float_array	! line 1964
	lw	ra, 0(sp)	! line 1964
	addi	sp, sp, 72	! line 1964
	mv	t0, a0	! line 1964
	lw	t1, -64(sp)	! line 1964
	sw	t0, 12(t1)	! line 1964
	li	t0, 3	! line 1965
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1965
	mv	zero, t0	! line 1965
	mv	zero, f0	! line 1965
	mv	tmp, ra	! line 1965
	mv	a0, t0	! line 1965
	fmv	f8, f0	! line 1965
	subi	sp, sp, 72	! line 1965
	sw	ra, 0(sp)	! line 1965
	jal	ra, min_caml_create_float_array	! line 1965
	lw	ra, 0(sp)	! line 1965
	addi	sp, sp, 72	! line 1965
	mv	t0, a0	! line 1965
	lw	t1, -64(sp)	! line 1965
	sw	t0, 16(t1)	! line 1965
	li	t0, 3	! line 1960
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1960
	mv	zero, t0	! line 1960
	mv	zero, f0	! line 1960
	mv	tmp, ra	! line 1960
	mv	a0, t0	! line 1960
	fmv	f8, f0	! line 1960
	subi	sp, sp, 72	! line 1960
	sw	ra, 0(sp)	! line 1960
	jal	ra, min_caml_create_float_array	! line 1960
	lw	ra, 0(sp)	! line 1960
	addi	sp, sp, 72	! line 1960
	mv	t1, a0	! line 1960
	li	t0, 5	! line 1961
	mv	zero, t0	! line 1961
	mv	zero, t1	! line 1961
	mv	tmp, ra	! line 1961
	mv	a1, t1	! line 1961
	mv	a0, t0	! line 1961
	subi	sp, sp, 72	! line 1961
	sw	ra, 0(sp)	! line 1961
	jal	ra, min_caml_create_array	! line 1961
	lw	ra, 0(sp)	! line 1961
	addi	sp, sp, 72	! line 1961
	mv	t0, a0	! line 1961
	li	t1, 3	! line 1962
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1962
	mv	zero, t1	! line 1962
	mv	zero, f0	! line 1962
	sw	t0, -68(sp)	! line 1962
	mv	tmp, ra	! line 1962
	mv	a0, t1	! line 1962
	fmv	f8, f0	! line 1962
	subi	sp, sp, 72	! line 1962
	sw	ra, 0(sp)	! line 1962
	jal	ra, min_caml_create_float_array	! line 1962
	lw	ra, 0(sp)	! line 1962
	addi	sp, sp, 72	! line 1962
	mv	t0, a0	! line 1962
	lw	t1, -68(sp)	! line 1962
	sw	t0, 4(t1)	! line 1962
	li	t0, 3	! line 1963
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1963
	mv	zero, t0	! line 1963
	mv	zero, f0	! line 1963
	mv	tmp, ra	! line 1963
	mv	a0, t0	! line 1963
	fmv	f8, f0	! line 1963
	subi	sp, sp, 72	! line 1963
	sw	ra, 0(sp)	! line 1963
	jal	ra, min_caml_create_float_array	! line 1963
	lw	ra, 0(sp)	! line 1963
	addi	sp, sp, 72	! line 1963
	mv	t0, a0	! line 1963
	lw	t1, -68(sp)	! line 1963
	sw	t0, 8(t1)	! line 1963
	li	t0, 3	! line 1964
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1964
	mv	zero, t0	! line 1964
	mv	zero, f0	! line 1964
	mv	tmp, ra	! line 1964
	mv	a0, t0	! line 1964
	fmv	f8, f0	! line 1964
	subi	sp, sp, 72	! line 1964
	sw	ra, 0(sp)	! line 1964
	jal	ra, min_caml_create_float_array	! line 1964
	lw	ra, 0(sp)	! line 1964
	addi	sp, sp, 72	! line 1964
	mv	t0, a0	! line 1964
	lw	t1, -68(sp)	! line 1964
	sw	t0, 12(t1)	! line 1964
	li	t0, 3	! line 1965
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1965
	mv	zero, t0	! line 1965
	mv	zero, f0	! line 1965
	mv	tmp, ra	! line 1965
	mv	a0, t0	! line 1965
	fmv	f8, f0	! line 1965
	subi	sp, sp, 72	! line 1965
	sw	ra, 0(sp)	! line 1965
	jal	ra, min_caml_create_float_array	! line 1965
	lw	ra, 0(sp)	! line 1965
	addi	sp, sp, 72	! line 1965
	mv	t0, a0	! line 1965
	lw	t1, -68(sp)	! line 1965
	sw	t0, 16(t1)	! line 1965
	li	t0, 1	! line 1978
	mv	zero, t0	! line 1978
	mv	tmp, ra	! line 1978
	mv	a1, zero	! line 1978
	mv	a0, t0	! line 1978
	subi	sp, sp, 72	! line 1978
	sw	ra, 0(sp)	! line 1978
	jal	ra, min_caml_create_array	! line 1978
	lw	ra, 0(sp)	! line 1978
	addi	sp, sp, 72	! line 1978
	mv	t0, a0	! line 1978
	li	t1, 3	! line 1960
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1960
	mv	zero, t1	! line 1960
	mv	zero, f0	! line 1960
	sw	t0, -72(sp)	! line 1960
	mv	tmp, ra	! line 1960
	mv	a0, t1	! line 1960
	fmv	f8, f0	! line 1960
	subi	sp, sp, 80	! line 1960
	sw	ra, 0(sp)	! line 1960
	jal	ra, min_caml_create_float_array	! line 1960
	lw	ra, 0(sp)	! line 1960
	addi	sp, sp, 80	! line 1960
	mv	t1, a0	! line 1960
	li	t0, 5	! line 1961
	mv	zero, t0	! line 1961
	mv	zero, t1	! line 1961
	mv	tmp, ra	! line 1961
	mv	a1, t1	! line 1961
	mv	a0, t0	! line 1961
	subi	sp, sp, 80	! line 1961
	sw	ra, 0(sp)	! line 1961
	jal	ra, min_caml_create_array	! line 1961
	lw	ra, 0(sp)	! line 1961
	addi	sp, sp, 80	! line 1961
	mv	t0, a0	! line 1961
	li	t1, 3	! line 1962
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1962
	mv	zero, t1	! line 1962
	mv	zero, f0	! line 1962
	sw	t0, -76(sp)	! line 1962
	mv	tmp, ra	! line 1962
	mv	a0, t1	! line 1962
	fmv	f8, f0	! line 1962
	subi	sp, sp, 80	! line 1962
	sw	ra, 0(sp)	! line 1962
	jal	ra, min_caml_create_float_array	! line 1962
	lw	ra, 0(sp)	! line 1962
	addi	sp, sp, 80	! line 1962
	mv	t0, a0	! line 1962
	lw	t1, -76(sp)	! line 1962
	sw	t0, 4(t1)	! line 1962
	li	t0, 3	! line 1963
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1963
	mv	zero, t0	! line 1963
	mv	zero, f0	! line 1963
	mv	tmp, ra	! line 1963
	mv	a0, t0	! line 1963
	fmv	f8, f0	! line 1963
	subi	sp, sp, 80	! line 1963
	sw	ra, 0(sp)	! line 1963
	jal	ra, min_caml_create_float_array	! line 1963
	lw	ra, 0(sp)	! line 1963
	addi	sp, sp, 80	! line 1963
	mv	t0, a0	! line 1963
	lw	t1, -76(sp)	! line 1963
	sw	t0, 8(t1)	! line 1963
	li	t0, 3	! line 1964
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1964
	mv	zero, t0	! line 1964
	mv	zero, f0	! line 1964
	mv	tmp, ra	! line 1964
	mv	a0, t0	! line 1964
	fmv	f8, f0	! line 1964
	subi	sp, sp, 80	! line 1964
	sw	ra, 0(sp)	! line 1964
	jal	ra, min_caml_create_float_array	! line 1964
	lw	ra, 0(sp)	! line 1964
	addi	sp, sp, 80	! line 1964
	mv	t0, a0	! line 1964
	lw	t1, -76(sp)	! line 1964
	sw	t0, 12(t1)	! line 1964
	li	t0, 3	! line 1965
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1965
	mv	zero, t0	! line 1965
	mv	zero, f0	! line 1965
	mv	tmp, ra	! line 1965
	mv	a0, t0	! line 1965
	fmv	f8, f0	! line 1965
	subi	sp, sp, 80	! line 1965
	sw	ra, 0(sp)	! line 1965
	jal	ra, min_caml_create_float_array	! line 1965
	lw	ra, 0(sp)	! line 1965
	addi	sp, sp, 80	! line 1965
	mv	t0, a0	! line 1965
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
	mv	zero, t3	! line 1987
	mv	zero, t1	! line 1987
	mv	a1, t1	! line 1987
	mv	a0, t3	! line 1987
	jal	%zero, 	init_line_elements.2959	! line 1987
bge_else.22809:
	mv	a0, t3	! line 1989
	ret
bge_else.22808:
	mv	a0, t0	! line 1989
	ret
calc_dirvec.2969:
	flw	f4, 8(a6)	! line 0
	lw	t3, 4(a6)	! line 0
	li	t4, 5	! line 2017
	blt	t0, t4, bge_else.22810	! line 2017-2033
	fsqr	f2, f0	! line 2018
	fsqr	f3, f1	! line 2018
	fadd	f2, f2, f3	! line 2018
	la	tmp, l.14389
	flw	f3, 0(tmp)	! line 2018
	fadd	f2, f2, f3	! line 2018
	fsqrt	f2, f2	! line 2018
	finv	f3, f2	! line 2019
	fmul	f0, f0, f3	! line 2019
	finv	f3, f2	! line 2020
	fmul	f1, f1, f3	! line 2020
	la	tmp, l.14389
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
bge_else.22810:
	fmul	f0, f1, f1	! line 2008
	la	tmp, l.16096
	flw	f1, 0(tmp)	! line 2008
	fadd	f0, f0, f1	! line 2008
	fsqrt	f0, f0	! line 2008
	la	tmp, l.14389
	flw	f1, 0(tmp)	! line 2009
	finv	f5, f0	! line 2009
	fmul	f1, f1, f5	! line 2009
	mv	zero, f1	! line 2010
	sw	a6, -4(sp)	! line 2010
	sw	t2, -8(sp)	! line 2010
	sw	t1, -12(sp)	! line 2010
	fsw	f3, -16(sp)	! line 2010
	sw	t0, -20(sp)	! line 2010
	fsw	f0, -24(sp)	! line 2010
	fsw	f4, -28(sp)	! line 2010
	fsw	f2, -32(sp)	! line 2010
	mv	tmp, ra	! line 2010
	fmv	f8, f1	! line 2010
	subi	sp, sp, 40	! line 2010
	sw	ra, 0(sp)	! line 2010
	jal	ra, atan.2534	! line 2010
	lw	ra, 0(sp)	! line 2010
	addi	sp, sp, 40	! line 2010
	fmv	f0, f8	! line 2010
	flw	f1, -32(sp)	! line 2011
	fmul	f0, f1, f0	! line 2011
	mv	zero, f0	! line 45
	fsw	f0, -36(sp)	! line 45
	mv	tmp, ra	! line 45
	fmv	f8, f0	! line 45
	subi	sp, sp, 40	! line 45
	sw	ra, 0(sp)	! line 45
	jal	ra, normalize.2514	! line 45
	lw	ra, 0(sp)	! line 45
	addi	sp, sp, 40	! line 45
	fmv	f0, f8	! line 45
	flw	f1, -28(sp)	! line 2003
	fless	t0, f0, f1	! line 2003
	bne	t0, zero, beq_else.22812	! line 2003
	fsub	f0, f0, f1	! line 41
	la	tmp, l.14388
	flw	f2, 0(tmp)	! line 37
	fless	t0, f0, f2	! line 41
	bne	t0, zero, beq_else.22814	! line 41
	fsub	f0, f1, f0	! line 37
	mv	zero, f0	! line 37
	mv	tmp, ra	! line 37
	fmv	f8, f0	! line 37
	subi	sp, sp, 40	! line 37
	sw	ra, 0(sp)	! line 37
	jal	ra, sin_reduce_to_pi_quarter.2516	! line 37
	lw	ra, 0(sp)	! line 37
	addi	sp, sp, 40	! line 37
	fmv	f0, f8	! line 37
	jal	%zero, beq_cont.22815	! line 41
beq_else.22814:
	mv	zero, f0	! line 38
	mv	tmp, ra	! line 38
	fmv	f8, f0	! line 38
	subi	sp, sp, 40	! line 38
	sw	ra, 0(sp)	! line 38
	jal	ra, sin_reduce_to_pi_quarter.2516	! line 38
	lw	ra, 0(sp)	! line 38
	addi	sp, sp, 40	! line 38
	fmv	f0, f8	! line 38
beq_cont.22815:
	fneg	f0, f0	! line 41
	jal	%zero, beq_cont.22813	! line 2003
beq_else.22812:
	la	tmp, l.14388
	flw	f2, 0(tmp)	! line 37
	fless	t0, f0, f2	! line 37-38
	bne	t0, zero, beq_else.22816	! line 37-38
	fsub	f0, f1, f0	! line 37
	mv	zero, f0	! line 37
	mv	tmp, ra	! line 37
	fmv	f8, f0	! line 37
	subi	sp, sp, 40	! line 37
	sw	ra, 0(sp)	! line 37
	jal	ra, sin_reduce_to_pi_quarter.2516	! line 37
	lw	ra, 0(sp)	! line 37
	addi	sp, sp, 40	! line 37
	fmv	f0, f8	! line 37
	jal	%zero, beq_cont.22817	! line 37-38
beq_else.22816:
	mv	zero, f0	! line 38
	mv	tmp, ra	! line 38
	fmv	f8, f0	! line 38
	subi	sp, sp, 40	! line 38
	sw	ra, 0(sp)	! line 38
	jal	ra, sin_reduce_to_pi_quarter.2516	! line 38
	lw	ra, 0(sp)	! line 38
	addi	sp, sp, 40	! line 38
	fmv	f0, f8	! line 38
beq_cont.22817:
beq_cont.22813:
	lw	t0, -36(sp)	! line 61
	mv	zero, t0	! line 61
	fsw	f0, -40(sp)	! line 61
	mv	tmp, ra	! line 61
	fmv	f8, t0	! line 61
	subi	sp, sp, 48	! line 61
	sw	ra, 0(sp)	! line 61
	jal	ra, normalize.2514	! line 61
	lw	ra, 0(sp)	! line 61
	addi	sp, sp, 48	! line 61
	fmv	f0, f8	! line 61
	flw	f1, -28(sp)	! line 2003
	fless	t0, f0, f1	! line 2003
	bne	t0, zero, beq_else.22818	! line 2003
	fsub	f0, f0, f1	! line 57
	la	tmp, l.14388
	flw	f2, 0(tmp)	! line 53
	fless	t0, f0, f2	! line 57
	bne	t0, zero, beq_else.22820	! line 57
	fsub	f0, f1, f0	! line 53
	mv	zero, f0	! line 53
	mv	tmp, ra	! line 53
	fmv	f8, f0	! line 53
	subi	sp, sp, 48	! line 53
	sw	ra, 0(sp)	! line 53
	jal	ra, cos_reduce_to_pi_quarter.2524	! line 53
	lw	ra, 0(sp)	! line 53
	addi	sp, sp, 48	! line 53
	fmv	f0, f8	! line 53
	fneg	f0, f0	! line 53
	jal	%zero, beq_cont.22821	! line 57
beq_else.22820:
	mv	zero, f0	! line 54
	mv	tmp, ra	! line 54
	fmv	f8, f0	! line 54
	subi	sp, sp, 48	! line 54
	sw	ra, 0(sp)	! line 54
	jal	ra, cos_reduce_to_pi_quarter.2524	! line 54
	lw	ra, 0(sp)	! line 54
	addi	sp, sp, 48	! line 54
	fmv	f0, f8	! line 54
beq_cont.22821:
	fneg	f0, f0	! line 57
	jal	%zero, beq_cont.22819	! line 2003
beq_else.22818:
	la	tmp, l.14388
	flw	f2, 0(tmp)	! line 53
	fless	t0, f0, f2	! line 53-54
	bne	t0, zero, beq_else.22822	! line 53-54
	fsub	f0, f1, f0	! line 53
	mv	zero, f0	! line 53
	mv	tmp, ra	! line 53
	fmv	f8, f0	! line 53
	subi	sp, sp, 48	! line 53
	sw	ra, 0(sp)	! line 53
	jal	ra, cos_reduce_to_pi_quarter.2524	! line 53
	lw	ra, 0(sp)	! line 53
	addi	sp, sp, 48	! line 53
	fmv	f0, f8	! line 53
	fneg	f0, f0	! line 53
	jal	%zero, beq_cont.22823	! line 53-54
beq_else.22822:
	mv	zero, f0	! line 54
	mv	tmp, ra	! line 54
	fmv	f8, f0	! line 54
	subi	sp, sp, 48	! line 54
	sw	ra, 0(sp)	! line 54
	jal	ra, cos_reduce_to_pi_quarter.2524	! line 54
	lw	ra, 0(sp)	! line 54
	addi	sp, sp, 48	! line 54
	fmv	f0, f8	! line 54
beq_cont.22823:
beq_cont.22819:
	finv	f0, f0	! line 2011
	flw	f1, -40(sp)	! line 2011
	fmul	f0, f1, f0	! line 2011
	flw	f1, -24(sp)	! line 2032
	fmul	f0, f1, f0	! line 2032
	lw	t0, -20(sp)	! line 2033
	addi	t0, t0, 1	! line 2033
	fmul	f1, f0, f0	! line 2008
	la	tmp, l.16096
	flw	f2, 0(tmp)	! line 2008
	fadd	f1, f1, f2	! line 2008
	fsqrt	f1, f1	! line 2008
	la	tmp, l.14389
	flw	f2, 0(tmp)	! line 2009
	finv	f3, f1	! line 2009
	fmul	f2, f2, f3	! line 2009
	mv	zero, f2	! line 2010
	fsw	f0, -44(sp)	! line 2010
	sw	t0, -48(sp)	! line 2010
	fsw	f1, -52(sp)	! line 2010
	mv	tmp, ra	! line 2010
	fmv	f8, f2	! line 2010
	subi	sp, sp, 56	! line 2010
	sw	ra, 0(sp)	! line 2010
	jal	ra, atan.2534	! line 2010
	lw	ra, 0(sp)	! line 2010
	addi	sp, sp, 56	! line 2010
	fmv	f0, f8	! line 2010
	flw	f1, -16(sp)	! line 2011
	fmul	f0, f1, f0	! line 2011
	mv	zero, f0	! line 45
	fsw	f0, -56(sp)	! line 45
	mv	tmp, ra	! line 45
	fmv	f8, f0	! line 45
	subi	sp, sp, 64	! line 45
	sw	ra, 0(sp)	! line 45
	jal	ra, normalize.2514	! line 45
	lw	ra, 0(sp)	! line 45
	addi	sp, sp, 64	! line 45
	fmv	f0, f8	! line 45
	flw	f1, -28(sp)	! line 2003
	fless	t0, f0, f1	! line 2003
	bne	t0, zero, beq_else.22824	! line 2003
	fsub	f0, f0, f1	! line 41
	la	tmp, l.14388
	flw	f2, 0(tmp)	! line 37
	fless	t0, f0, f2	! line 41
	bne	t0, zero, beq_else.22826	! line 41
	fsub	f0, f1, f0	! line 37
	mv	zero, f0	! line 37
	mv	tmp, ra	! line 37
	fmv	f8, f0	! line 37
	subi	sp, sp, 64	! line 37
	sw	ra, 0(sp)	! line 37
	jal	ra, sin_reduce_to_pi_quarter.2516	! line 37
	lw	ra, 0(sp)	! line 37
	addi	sp, sp, 64	! line 37
	fmv	f0, f8	! line 37
	jal	%zero, beq_cont.22827	! line 41
beq_else.22826:
	mv	zero, f0	! line 38
	mv	tmp, ra	! line 38
	fmv	f8, f0	! line 38
	subi	sp, sp, 64	! line 38
	sw	ra, 0(sp)	! line 38
	jal	ra, sin_reduce_to_pi_quarter.2516	! line 38
	lw	ra, 0(sp)	! line 38
	addi	sp, sp, 64	! line 38
	fmv	f0, f8	! line 38
beq_cont.22827:
	fneg	f0, f0	! line 41
	jal	%zero, beq_cont.22825	! line 2003
beq_else.22824:
	la	tmp, l.14388
	flw	f2, 0(tmp)	! line 37
	fless	t0, f0, f2	! line 37-38
	bne	t0, zero, beq_else.22828	! line 37-38
	fsub	f0, f1, f0	! line 37
	mv	zero, f0	! line 37
	mv	tmp, ra	! line 37
	fmv	f8, f0	! line 37
	subi	sp, sp, 64	! line 37
	sw	ra, 0(sp)	! line 37
	jal	ra, sin_reduce_to_pi_quarter.2516	! line 37
	lw	ra, 0(sp)	! line 37
	addi	sp, sp, 64	! line 37
	fmv	f0, f8	! line 37
	jal	%zero, beq_cont.22829	! line 37-38
beq_else.22828:
	mv	zero, f0	! line 38
	mv	tmp, ra	! line 38
	fmv	f8, f0	! line 38
	subi	sp, sp, 64	! line 38
	sw	ra, 0(sp)	! line 38
	jal	ra, sin_reduce_to_pi_quarter.2516	! line 38
	lw	ra, 0(sp)	! line 38
	addi	sp, sp, 64	! line 38
	fmv	f0, f8	! line 38
beq_cont.22829:
beq_cont.22825:
	lw	t0, -56(sp)	! line 61
	mv	zero, t0	! line 61
	fsw	f0, -60(sp)	! line 61
	mv	tmp, ra	! line 61
	fmv	f8, t0	! line 61
	subi	sp, sp, 64	! line 61
	sw	ra, 0(sp)	! line 61
	jal	ra, normalize.2514	! line 61
	lw	ra, 0(sp)	! line 61
	addi	sp, sp, 64	! line 61
	fmv	f0, f8	! line 61
	flw	f1, -28(sp)	! line 2003
	fless	t0, f0, f1	! line 2003
	bne	t0, zero, beq_else.22830	! line 2003
	fsub	f0, f0, f1	! line 57
	la	tmp, l.14388
	flw	f2, 0(tmp)	! line 53
	fless	t0, f0, f2	! line 57
	bne	t0, zero, beq_else.22832	! line 57
	fsub	f0, f1, f0	! line 53
	mv	zero, f0	! line 53
	mv	tmp, ra	! line 53
	fmv	f8, f0	! line 53
	subi	sp, sp, 64	! line 53
	sw	ra, 0(sp)	! line 53
	jal	ra, cos_reduce_to_pi_quarter.2524	! line 53
	lw	ra, 0(sp)	! line 53
	addi	sp, sp, 64	! line 53
	fmv	f0, f8	! line 53
	fneg	f0, f0	! line 53
	jal	%zero, beq_cont.22833	! line 57
beq_else.22832:
	mv	zero, f0	! line 54
	mv	tmp, ra	! line 54
	fmv	f8, f0	! line 54
	subi	sp, sp, 64	! line 54
	sw	ra, 0(sp)	! line 54
	jal	ra, cos_reduce_to_pi_quarter.2524	! line 54
	lw	ra, 0(sp)	! line 54
	addi	sp, sp, 64	! line 54
	fmv	f0, f8	! line 54
beq_cont.22833:
	fneg	f0, f0	! line 57
	jal	%zero, beq_cont.22831	! line 2003
beq_else.22830:
	la	tmp, l.14388
	flw	f2, 0(tmp)	! line 53
	fless	t0, f0, f2	! line 53-54
	bne	t0, zero, beq_else.22834	! line 53-54
	fsub	f0, f1, f0	! line 53
	mv	zero, f0	! line 53
	mv	tmp, ra	! line 53
	fmv	f8, f0	! line 53
	subi	sp, sp, 64	! line 53
	sw	ra, 0(sp)	! line 53
	jal	ra, cos_reduce_to_pi_quarter.2524	! line 53
	lw	ra, 0(sp)	! line 53
	addi	sp, sp, 64	! line 53
	fmv	f0, f8	! line 53
	fneg	f0, f0	! line 53
	jal	%zero, beq_cont.22835	! line 53-54
beq_else.22834:
	mv	zero, f0	! line 54
	mv	tmp, ra	! line 54
	fmv	f8, f0	! line 54
	subi	sp, sp, 64	! line 54
	sw	ra, 0(sp)	! line 54
	jal	ra, cos_reduce_to_pi_quarter.2524	! line 54
	lw	ra, 0(sp)	! line 54
	addi	sp, sp, 64	! line 54
	fmv	f0, f8	! line 54
beq_cont.22835:
beq_cont.22831:
	finv	f0, f0	! line 2011
	flw	f1, -60(sp)	! line 2011
	fmul	f0, f1, f0	! line 2011
	flw	f1, -52(sp)	! line 2033
	fmul	f1, f1, f0	! line 2033
	lw	t0, -48(sp)	! line 2033
	mv	zero, t0	! line 2033
	flw	f0, -44(sp)	! line 2033
	mv	zero, f0	! line 2033
	mv	zero, f1	! line 2033
	flw	f2, -32(sp)	! line 2033
	mv	zero, f2	! line 2033
	flw	f3, -16(sp)	! line 2033
	mv	zero, f3	! line 2033
	lw	t1, -12(sp)	! line 2033
	mv	zero, t1	! line 2033
	lw	t2, -8(sp)	! line 2033
	mv	zero, t2	! line 2033
	lw	a6, -4(sp)	! line 2033
	mv	a2, t2	! line 2033
	mv	a1, t1	! line 2033
	mv	a0, t0	! line 2033
	fmv	f11, f3	! line 2033
	fmv	f10, f2	! line 2033
	fmv	f9, f1	! line 2033
	fmv	f8, f0	! line 2033
	lw	tmp, 0(a6)	! line 2033
	jalr	%zero, tmp, 0	! line 2033
calc_dirvecs.2977:
	lw	t3, 4(a6)	! line 0
	blt	t0, zero, bge_else.22836	! line 2038-2047
	itof	f1, t0	! line 2040
	la	tmp, l.17188
	flw	f2, 0(tmp)	! line 2040
	fmul	f1, f1, f2	! line 2040
	la	tmp, l.17189
	flw	f2, 0(tmp)	! line 2040
	fsub	f2, f1, f2	! line 2040
	la	tmp, l.14330
	flw	f1, 0(tmp)	! line 2041
	mv	zero, f1	! line 2041
	mv	zero, f1	! line 2041
	mv	zero, f2	! line 2041
	mv	zero, f0	! line 2041
	mv	zero, t1	! line 2041
	mv	zero, t2	! line 2041
	sw	a6, -4(sp)	! line 2041
	sw	t3, -8(sp)	! line 2041
	sw	t1, -12(sp)	! line 2041
	fsw	f0, -16(sp)	! line 2041
	sw	t2, -20(sp)	! line 2041
	sw	t0, -24(sp)	! line 2041
	mv	a2, t2	! line 2041
	mv	a1, t1	! line 2041
	mv	a0, zero	! line 2041
	mv	a6, t3	! line 2041
	fmv	f11, f0	! line 2041
	fmv	f10, f2	! line 2041
	fmv	f9, f1	! line 2041
	fmv	f8, f1	! line 2041
	subi	sp, sp, 32	! line 2041
	sw	ra, 0(sp)	! line 2041
	lw	tmp, 0(a6)	! line 2041
	jalr	ra, tmp, 0	! line 2041
	lw	ra, 0(sp)	! line 2041
	addi	sp, sp, 32	! line 2041
	lw	t0, -24(sp)	! line 2043
	itof	f0, t0	! line 2043
	la	tmp, l.17188
	flw	f1, 0(tmp)	! line 2043
	fmul	f0, f0, f1	! line 2043
	la	tmp, l.16096
	flw	f1, 0(tmp)	! line 2043
	fadd	f2, f0, f1	! line 2043
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 2044
	lw	t1, -20(sp)	! line 2044
	addi	t2, t1, 2	! line 2044
	mv	zero, f0	! line 2044
	mv	zero, f0	! line 2044
	mv	zero, f2	! line 2044
	flw	f3, -16(sp)	! line 2044
	mv	zero, f3	! line 2044
	lw	t3, -12(sp)	! line 2044
	mv	zero, t3	! line 2044
	mv	zero, t2	! line 2044
	lw	a6, -8(sp)	! line 2044
	mv	a2, t2	! line 2044
	mv	a1, t3	! line 2044
	mv	a0, zero	! line 2044
	fmv	f11, f3	! line 2044
	fmv	f10, f2	! line 2044
	fmv	f9, f0	! line 2044
	fmv	f8, f0	! line 2044
	subi	sp, sp, 32	! line 2044
	sw	ra, 0(sp)	! line 2044
	lw	tmp, 0(a6)	! line 2044
	jalr	ra, tmp, 0	! line 2044
	lw	ra, 0(sp)	! line 2044
	addi	sp, sp, 32	! line 2044
	lw	t0, -24(sp)	! line 2046
	subi	t0, t0, 1	! line 2046
	lw	t1, -12(sp)	! line 32
	addi	t1, t1, 1	! line 32
	li	t2, 5	! line 33
	blt	t1, t2, bge_else.22837	! line 2046
	subi	t1, t1, 5	! line 33
	jal	%zero, bge_cont.22838	! line 2046
bge_else.22837:
bge_cont.22838:
	mv	zero, t0	! line 2046
	flw	f0, -16(sp)	! line 2046
	mv	zero, f0	! line 2046
	mv	zero, t1	! line 2046
	lw	t2, -20(sp)	! line 2046
	mv	zero, t2	! line 2046
	lw	a6, -4(sp)	! line 2046
	mv	a2, t2	! line 2046
	mv	a1, t1	! line 2046
	mv	a0, t0	! line 2046
	fmv	f8, f0	! line 2046
	lw	tmp, 0(a6)	! line 2046
	jalr	%zero, tmp, 0	! line 2046
bge_else.22836:
	ret
calc_dirvec_rows.2982:
	lw	t3, 4(a6)	! line 0
	blt	t0, zero, bge_else.22840	! line 2052-2056
	itof	f0, t0	! line 2053
	la	tmp, l.17188
	flw	f1, 0(tmp)	! line 2053
	fmul	f0, f0, f1	! line 2053
	la	tmp, l.17189
	flw	f1, 0(tmp)	! line 2053
	fsub	f0, f0, f1	! line 2053
	li	t4, 4	! line 2054
	mv	zero, t4	! line 2054
	mv	zero, f0	! line 2054
	mv	zero, t1	! line 2054
	mv	zero, t2	! line 2054
	sw	a6, -4(sp)	! line 2054
	sw	t3, -8(sp)	! line 2054
	sw	t2, -12(sp)	! line 2054
	sw	t1, -16(sp)	! line 2054
	sw	t0, -20(sp)	! line 2054
	mv	a2, t2	! line 2054
	mv	a1, t1	! line 2054
	mv	a0, t4	! line 2054
	mv	a6, t3	! line 2054
	fmv	f8, f0	! line 2054
	subi	sp, sp, 24	! line 2054
	sw	ra, 0(sp)	! line 2054
	lw	tmp, 0(a6)	! line 2054
	jalr	ra, tmp, 0	! line 2054
	lw	ra, 0(sp)	! line 2054
	addi	sp, sp, 24	! line 2054
	lw	t0, -20(sp)	! line 2055
	subi	t0, t0, 1	! line 2055
	lw	t1, -16(sp)	! line 32
	addi	t1, t1, 2	! line 32
	li	t2, 5	! line 33
	blt	t1, t2, bge_else.22841	! line 2055
	subi	t1, t1, 5	! line 33
	jal	%zero, bge_cont.22842	! line 2055
bge_else.22841:
bge_cont.22842:
	lw	t2, -12(sp)	! line 2055
	addi	t2, t2, 4	! line 2055
	blt	t0, zero, bge_else.22843	! line 2052-2056
	itof	f0, t0	! line 2053
	la	tmp, l.17188
	flw	f1, 0(tmp)	! line 2053
	fmul	f0, f0, f1	! line 2053
	la	tmp, l.17189
	flw	f1, 0(tmp)	! line 2053
	fsub	f0, f0, f1	! line 2053
	li	t3, 4	! line 2054
	mv	zero, t3	! line 2054
	mv	zero, f0	! line 2054
	mv	zero, t1	! line 2054
	mv	zero, t2	! line 2054
	lw	a6, -8(sp)	! line 2054
	sw	t2, -24(sp)	! line 2054
	sw	t1, -28(sp)	! line 2054
	sw	t0, -32(sp)	! line 2054
	mv	a2, t2	! line 2054
	mv	a1, t1	! line 2054
	mv	a0, t3	! line 2054
	fmv	f8, f0	! line 2054
	subi	sp, sp, 40	! line 2054
	sw	ra, 0(sp)	! line 2054
	lw	tmp, 0(a6)	! line 2054
	jalr	ra, tmp, 0	! line 2054
	lw	ra, 0(sp)	! line 2054
	addi	sp, sp, 40	! line 2054
	lw	t0, -32(sp)	! line 2055
	subi	t0, t0, 1	! line 2055
	lw	t1, -28(sp)	! line 32
	addi	t1, t1, 2	! line 32
	li	t2, 5	! line 33
	blt	t1, t2, bge_else.22844	! line 2055
	subi	t1, t1, 5	! line 33
	jal	%zero, bge_cont.22845	! line 2055
bge_else.22844:
bge_cont.22845:
	lw	t2, -24(sp)	! line 2055
	addi	t2, t2, 4	! line 2055
	mv	zero, t0	! line 2055
	mv	zero, t1	! line 2055
	mv	zero, t2	! line 2055
	lw	a6, -4(sp)	! line 2055
	mv	a2, t2	! line 2055
	mv	a1, t1	! line 2055
	mv	a0, t0	! line 2055
	lw	tmp, 0(a6)	! line 2055
	jalr	%zero, tmp, 0	! line 2055
bge_else.22843:
	ret
bge_else.22840:
	ret
create_dirvec_elements.2988:
	lw	t2, 4(a6)	! line 0
	blt	t1, zero, bge_else.22848	! line 2069-2072
	li	t3, 3	! line 2063
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 2063
	mv	zero, t3	! line 2063
	mv	zero, f0	! line 2063
	sw	a6, -4(sp)	! line 2063
	sw	t0, -8(sp)	! line 2063
	sw	t1, -12(sp)	! line 2063
	sw	t2, -16(sp)	! line 2063
	mv	tmp, ra	! line 2063
	mv	a0, t3	! line 2063
	fmv	f8, f0	! line 2063
	subi	sp, sp, 24	! line 2063
	sw	ra, 0(sp)	! line 2063
	jal	ra, min_caml_create_float_array	! line 2063
	lw	ra, 0(sp)	! line 2063
	addi	sp, sp, 24	! line 2063
	mv	t1, a0	! line 2063
	lw	t0, -16(sp)	! line 2064
	lw	t2, 0(t0)	! line 2064
	mv	zero, t2	! line 2064
	mv	zero, t1	! line 2064
	sw	t1, -20(sp)	! line 2064
	mv	tmp, ra	! line 2064
	mv	a1, t1	! line 2064
	mv	a0, t2	! line 2064
	subi	sp, sp, 24	! line 2064
	sw	ra, 0(sp)	! line 2064
	jal	ra, min_caml_create_array	! line 2064
	lw	ra, 0(sp)	! line 2064
	addi	sp, sp, 24	! line 2064
	mv	t0, a0	! line 2064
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
	blt	t0, zero, bge_else.22849	! line 2069-2072
	li	t1, 3	! line 2063
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 2063
	mv	zero, t1	! line 2063
	mv	zero, f0	! line 2063
	sw	t0, -24(sp)	! line 2063
	mv	tmp, ra	! line 2063
	mv	a0, t1	! line 2063
	fmv	f8, f0	! line 2063
	subi	sp, sp, 32	! line 2063
	sw	ra, 0(sp)	! line 2063
	jal	ra, min_caml_create_float_array	! line 2063
	lw	ra, 0(sp)	! line 2063
	addi	sp, sp, 32	! line 2063
	mv	t1, a0	! line 2063
	lw	t0, -16(sp)	! line 2064
	lw	t2, 0(t0)	! line 2064
	mv	zero, t2	! line 2064
	mv	zero, t1	! line 2064
	sw	t1, -28(sp)	! line 2064
	mv	tmp, ra	! line 2064
	mv	a1, t1	! line 2064
	mv	a0, t2	! line 2064
	subi	sp, sp, 32	! line 2064
	sw	ra, 0(sp)	! line 2064
	jal	ra, min_caml_create_array	! line 2064
	lw	ra, 0(sp)	! line 2064
	addi	sp, sp, 32	! line 2064
	mv	t0, a0	! line 2064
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
	blt	t0, zero, bge_else.22850	! line 2069-2072
	li	t1, 3	! line 2063
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 2063
	mv	zero, t1	! line 2063
	mv	zero, f0	! line 2063
	sw	t0, -32(sp)	! line 2063
	mv	tmp, ra	! line 2063
	mv	a0, t1	! line 2063
	fmv	f8, f0	! line 2063
	subi	sp, sp, 40	! line 2063
	sw	ra, 0(sp)	! line 2063
	jal	ra, min_caml_create_float_array	! line 2063
	lw	ra, 0(sp)	! line 2063
	addi	sp, sp, 40	! line 2063
	mv	t1, a0	! line 2063
	lw	t0, -16(sp)	! line 2064
	lw	t2, 0(t0)	! line 2064
	mv	zero, t2	! line 2064
	mv	zero, t1	! line 2064
	sw	t1, -36(sp)	! line 2064
	mv	tmp, ra	! line 2064
	mv	a1, t1	! line 2064
	mv	a0, t2	! line 2064
	subi	sp, sp, 40	! line 2064
	sw	ra, 0(sp)	! line 2064
	jal	ra, min_caml_create_array	! line 2064
	lw	ra, 0(sp)	! line 2064
	addi	sp, sp, 40	! line 2064
	mv	t0, a0	! line 2064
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
	blt	t0, zero, bge_else.22851	! line 2069-2072
	li	t1, 3	! line 2063
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 2063
	mv	zero, t1	! line 2063
	mv	zero, f0	! line 2063
	sw	t0, -40(sp)	! line 2063
	mv	tmp, ra	! line 2063
	mv	a0, t1	! line 2063
	fmv	f8, f0	! line 2063
	subi	sp, sp, 48	! line 2063
	sw	ra, 0(sp)	! line 2063
	jal	ra, min_caml_create_float_array	! line 2063
	lw	ra, 0(sp)	! line 2063
	addi	sp, sp, 48	! line 2063
	mv	t1, a0	! line 2063
	lw	t0, -16(sp)	! line 2064
	lw	t0, 0(t0)	! line 2064
	mv	zero, t0	! line 2064
	mv	zero, t1	! line 2064
	sw	t1, -44(sp)	! line 2064
	mv	tmp, ra	! line 2064
	mv	a1, t1	! line 2064
	mv	a0, t0	! line 2064
	subi	sp, sp, 48	! line 2064
	sw	ra, 0(sp)	! line 2064
	jal	ra, min_caml_create_array	! line 2064
	lw	ra, 0(sp)	! line 2064
	addi	sp, sp, 48	! line 2064
	mv	t0, a0	! line 2064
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
	mv	zero, t3	! line 2071
	mv	zero, t1	! line 2071
	lw	a6, -4(sp)	! line 2071
	mv	a1, t1	! line 2071
	mv	a0, t3	! line 2071
	lw	tmp, 0(a6)	! line 2071
	jalr	%zero, tmp, 0	! line 2071
bge_else.22851:
	ret
bge_else.22850:
	ret
bge_else.22849:
	ret
bge_else.22848:
	ret
create_dirvecs.2991:
	lw	t1, 12(a6)	! line 0
	lw	t2, 8(a6)	! line 0
	lw	t3, 4(a6)	! line 0
	blt	t0, zero, bge_else.22856	! line 2076-2080
	li	t4, 120	! line 2077
	li	t5, 3	! line 2063
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 2063
	mv	zero, t5	! line 2063
	mv	zero, f0	! line 2063
	sw	a6, -4(sp)	! line 2063
	sw	t3, -8(sp)	! line 2063
	sw	t2, -12(sp)	! line 2063
	sw	t0, -16(sp)	! line 2063
	sw	t4, -20(sp)	! line 2063
	sw	t1, -24(sp)	! line 2063
	mv	tmp, ra	! line 2063
	mv	a0, t5	! line 2063
	fmv	f8, f0	! line 2063
	subi	sp, sp, 32	! line 2063
	sw	ra, 0(sp)	! line 2063
	jal	ra, min_caml_create_float_array	! line 2063
	lw	ra, 0(sp)	! line 2063
	addi	sp, sp, 32	! line 2063
	mv	t1, a0	! line 2063
	lw	t0, -24(sp)	! line 2064
	lw	t2, 0(t0)	! line 2064
	mv	zero, t2	! line 2064
	mv	zero, t1	! line 2064
	sw	t1, -28(sp)	! line 2064
	mv	tmp, ra	! line 2064
	mv	a1, t1	! line 2064
	mv	a0, t2	! line 2064
	subi	sp, sp, 32	! line 2064
	sw	ra, 0(sp)	! line 2064
	jal	ra, min_caml_create_array	! line 2064
	lw	ra, 0(sp)	! line 2064
	addi	sp, sp, 32	! line 2064
	mv	t0, a0	! line 2064
	mv	t1, hp	! line 2077
	addi	hp, hp, 8	! line 2077
	sw	t0, 4(t1)	! line 2077
	lw	t0, -28(sp)	! line 2077
	sw	t0, 0(t1)	! line 2077
	lw	t0, -20(sp)	! line 2077
	mv	zero, t0	! line 2077
	mv	zero, t1	! line 2077
	mv	tmp, ra	! line 2077
	mv	a1, t1	! line 2077
	mv	a0, t0	! line 2077
	subi	sp, sp, 32	! line 2077
	sw	ra, 0(sp)	! line 2077
	jal	ra, min_caml_create_array	! line 2077
	lw	ra, 0(sp)	! line 2077
	addi	sp, sp, 32	! line 2077
	mv	t0, a0	! line 2077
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
	mv	zero, t2	! line 2063
	mv	zero, f0	! line 2063
	sw	t0, -32(sp)	! line 2063
	mv	tmp, ra	! line 2063
	mv	a0, t2	! line 2063
	fmv	f8, f0	! line 2063
	subi	sp, sp, 40	! line 2063
	sw	ra, 0(sp)	! line 2063
	jal	ra, min_caml_create_float_array	! line 2063
	lw	ra, 0(sp)	! line 2063
	addi	sp, sp, 40	! line 2063
	mv	t1, a0	! line 2063
	lw	t0, -24(sp)	! line 2064
	lw	t2, 0(t0)	! line 2064
	mv	zero, t2	! line 2064
	mv	zero, t1	! line 2064
	sw	t1, -36(sp)	! line 2064
	mv	tmp, ra	! line 2064
	mv	a1, t1	! line 2064
	mv	a0, t2	! line 2064
	subi	sp, sp, 40	! line 2064
	sw	ra, 0(sp)	! line 2064
	jal	ra, min_caml_create_array	! line 2064
	lw	ra, 0(sp)	! line 2064
	addi	sp, sp, 40	! line 2064
	mv	t0, a0	! line 2064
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
	mv	zero, t0	! line 2063
	mv	zero, f0	! line 2063
	mv	tmp, ra	! line 2063
	mv	a0, t0	! line 2063
	fmv	f8, f0	! line 2063
	subi	sp, sp, 40	! line 2063
	sw	ra, 0(sp)	! line 2063
	jal	ra, min_caml_create_float_array	! line 2063
	lw	ra, 0(sp)	! line 2063
	addi	sp, sp, 40	! line 2063
	mv	t1, a0	! line 2063
	lw	t0, -24(sp)	! line 2064
	lw	t2, 0(t0)	! line 2064
	mv	zero, t2	! line 2064
	mv	zero, t1	! line 2064
	sw	t1, -40(sp)	! line 2064
	mv	tmp, ra	! line 2064
	mv	a1, t1	! line 2064
	mv	a0, t2	! line 2064
	subi	sp, sp, 48	! line 2064
	sw	ra, 0(sp)	! line 2064
	jal	ra, min_caml_create_array	! line 2064
	lw	ra, 0(sp)	! line 2064
	addi	sp, sp, 48	! line 2064
	mv	t0, a0	! line 2064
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
	mv	zero, t0	! line 2063
	mv	zero, f0	! line 2063
	mv	tmp, ra	! line 2063
	mv	a0, t0	! line 2063
	fmv	f8, f0	! line 2063
	subi	sp, sp, 48	! line 2063
	sw	ra, 0(sp)	! line 2063
	jal	ra, min_caml_create_float_array	! line 2063
	lw	ra, 0(sp)	! line 2063
	addi	sp, sp, 48	! line 2063
	mv	t1, a0	! line 2063
	lw	t0, -24(sp)	! line 2064
	lw	t2, 0(t0)	! line 2064
	mv	zero, t2	! line 2064
	mv	zero, t1	! line 2064
	sw	t1, -44(sp)	! line 2064
	mv	tmp, ra	! line 2064
	mv	a1, t1	! line 2064
	mv	a0, t2	! line 2064
	subi	sp, sp, 48	! line 2064
	sw	ra, 0(sp)	! line 2064
	jal	ra, min_caml_create_array	! line 2064
	lw	ra, 0(sp)	! line 2064
	addi	sp, sp, 48	! line 2064
	mv	t0, a0	! line 2064
	mv	t1, hp	! line 2070
	addi	hp, hp, 8	! line 2070
	sw	t0, 4(t1)	! line 2070
	lw	t0, -44(sp)	! line 2070
	sw	t0, 0(t1)	! line 2070
	mv	t0, t1	! line 2070
	lw	t1, -32(sp)	! line 2070
	sw	t0, 464(t1)	! line 2070
	li	t0, 115	! line 2071
	mv	zero, t1	! line 2078
	mv	zero, t0	! line 2078
	lw	a6, -8(sp)	! line 2078
	mv	a1, t0	! line 2078
	mv	a0, t1	! line 2078
	subi	sp, sp, 48	! line 2078
	sw	ra, 0(sp)	! line 2078
	lw	tmp, 0(a6)	! line 2078
	jalr	ra, tmp, 0	! line 2078
	lw	ra, 0(sp)	! line 2078
	addi	sp, sp, 48	! line 2078
	lw	t0, -16(sp)	! line 2079
	subi	t0, t0, 1	! line 2079
	blt	t0, zero, bge_else.22857	! line 2076-2080
	li	t1, 120	! line 2077
	li	t2, 3	! line 2063
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 2063
	mv	zero, t2	! line 2063
	mv	zero, f0	! line 2063
	sw	t0, -48(sp)	! line 2063
	sw	t1, -52(sp)	! line 2063
	mv	tmp, ra	! line 2063
	mv	a0, t2	! line 2063
	fmv	f8, f0	! line 2063
	subi	sp, sp, 56	! line 2063
	sw	ra, 0(sp)	! line 2063
	jal	ra, min_caml_create_float_array	! line 2063
	lw	ra, 0(sp)	! line 2063
	addi	sp, sp, 56	! line 2063
	mv	t1, a0	! line 2063
	lw	t0, -24(sp)	! line 2064
	lw	t2, 0(t0)	! line 2064
	mv	zero, t2	! line 2064
	mv	zero, t1	! line 2064
	sw	t1, -56(sp)	! line 2064
	mv	tmp, ra	! line 2064
	mv	a1, t1	! line 2064
	mv	a0, t2	! line 2064
	subi	sp, sp, 64	! line 2064
	sw	ra, 0(sp)	! line 2064
	jal	ra, min_caml_create_array	! line 2064
	lw	ra, 0(sp)	! line 2064
	addi	sp, sp, 64	! line 2064
	mv	t0, a0	! line 2064
	mv	t1, hp	! line 2077
	addi	hp, hp, 8	! line 2077
	sw	t0, 4(t1)	! line 2077
	lw	t0, -56(sp)	! line 2077
	sw	t0, 0(t1)	! line 2077
	lw	t0, -52(sp)	! line 2077
	mv	zero, t0	! line 2077
	mv	zero, t1	! line 2077
	mv	tmp, ra	! line 2077
	mv	a1, t1	! line 2077
	mv	a0, t0	! line 2077
	subi	sp, sp, 64	! line 2077
	sw	ra, 0(sp)	! line 2077
	jal	ra, min_caml_create_array	! line 2077
	lw	ra, 0(sp)	! line 2077
	addi	sp, sp, 64	! line 2077
	mv	t0, a0	! line 2077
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
	mv	zero, t2	! line 2063
	mv	zero, f0	! line 2063
	sw	t0, -60(sp)	! line 2063
	mv	tmp, ra	! line 2063
	mv	a0, t2	! line 2063
	fmv	f8, f0	! line 2063
	subi	sp, sp, 64	! line 2063
	sw	ra, 0(sp)	! line 2063
	jal	ra, min_caml_create_float_array	! line 2063
	lw	ra, 0(sp)	! line 2063
	addi	sp, sp, 64	! line 2063
	mv	t1, a0	! line 2063
	lw	t0, -24(sp)	! line 2064
	lw	t2, 0(t0)	! line 2064
	mv	zero, t2	! line 2064
	mv	zero, t1	! line 2064
	sw	t1, -64(sp)	! line 2064
	mv	tmp, ra	! line 2064
	mv	a1, t1	! line 2064
	mv	a0, t2	! line 2064
	subi	sp, sp, 72	! line 2064
	sw	ra, 0(sp)	! line 2064
	jal	ra, min_caml_create_array	! line 2064
	lw	ra, 0(sp)	! line 2064
	addi	sp, sp, 72	! line 2064
	mv	t0, a0	! line 2064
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
	mv	zero, t0	! line 2063
	mv	zero, f0	! line 2063
	mv	tmp, ra	! line 2063
	mv	a0, t0	! line 2063
	fmv	f8, f0	! line 2063
	subi	sp, sp, 72	! line 2063
	sw	ra, 0(sp)	! line 2063
	jal	ra, min_caml_create_float_array	! line 2063
	lw	ra, 0(sp)	! line 2063
	addi	sp, sp, 72	! line 2063
	mv	t1, a0	! line 2063
	lw	t0, -24(sp)	! line 2064
	lw	t0, 0(t0)	! line 2064
	mv	zero, t0	! line 2064
	mv	zero, t1	! line 2064
	sw	t1, -68(sp)	! line 2064
	mv	tmp, ra	! line 2064
	mv	a1, t1	! line 2064
	mv	a0, t0	! line 2064
	subi	sp, sp, 72	! line 2064
	sw	ra, 0(sp)	! line 2064
	jal	ra, min_caml_create_array	! line 2064
	lw	ra, 0(sp)	! line 2064
	addi	sp, sp, 72	! line 2064
	mv	t0, a0	! line 2064
	mv	t1, hp	! line 2070
	addi	hp, hp, 8	! line 2070
	sw	t0, 4(t1)	! line 2070
	lw	t0, -68(sp)	! line 2070
	sw	t0, 0(t1)	! line 2070
	mv	t0, t1	! line 2070
	lw	t1, -60(sp)	! line 2070
	sw	t0, 468(t1)	! line 2070
	li	t0, 116	! line 2071
	mv	zero, t1	! line 2078
	mv	zero, t0	! line 2078
	lw	a6, -8(sp)	! line 2078
	mv	a1, t0	! line 2078
	mv	a0, t1	! line 2078
	subi	sp, sp, 72	! line 2078
	sw	ra, 0(sp)	! line 2078
	lw	tmp, 0(a6)	! line 2078
	jalr	ra, tmp, 0	! line 2078
	lw	ra, 0(sp)	! line 2078
	addi	sp, sp, 72	! line 2078
	lw	t0, -48(sp)	! line 2079
	subi	t0, t0, 1	! line 2079
	mv	zero, t0	! line 2079
	lw	a6, -4(sp)	! line 2079
	mv	a0, t0	! line 2079
	lw	tmp, 0(a6)	! line 2079
	jalr	%zero, tmp, 0	! line 2079
bge_else.22857:
	ret
bge_else.22856:
	ret
init_dirvec_constants.2993:
	lw	t2, 12(a6)	! line 0
	lw	t3, 8(a6)	! line 0
	lw	t4, 4(a6)	! line 0
	blt	t1, zero, bge_else.22860	! line 2086-2089
	slli	t5, t1, 2	! line 2087
	add	t5, t0, t5	! line 2087
	lw	t5, 0(t5)	! line 2087
	lw	t6, 0(t3)	! line 1015
	subi	t6, t6, 1	! line 1015
	mv	zero, t5	! line 2087
	mv	zero, t6	! line 2087
	sw	a6, -4(sp)	! line 2087
	sw	t4, -8(sp)	! line 2087
	sw	t2, -12(sp)	! line 2087
	sw	t3, -16(sp)	! line 2087
	sw	t0, -20(sp)	! line 2087
	sw	t1, -24(sp)	! line 2087
	mv	a1, t6	! line 2087
	mv	a0, t5	! line 2087
	mv	a6, t4	! line 2087
	subi	sp, sp, 32	! line 2087
	sw	ra, 0(sp)	! line 2087
	lw	tmp, 0(a6)	! line 2087
	jalr	ra, tmp, 0	! line 2087
	lw	ra, 0(sp)	! line 2087
	addi	sp, sp, 32	! line 2087
	li	t0, 1	! line 2088
	lw	t1, -24(sp)	! line 2088
	subi	t1, t1, 1	! line 2088
	blt	t1, zero, bge_else.22861	! line 2086-2089
	slli	t2, t1, 2	! line 2087
	lw	t3, -20(sp)	! line 2087
	add	t2, t3, t2	! line 2087
	lw	t2, 0(t2)	! line 2087
	lw	t4, -16(sp)	! line 1015
	lw	t5, 0(t4)	! line 1015
	subi	t5, t5, 1	! line 1015
	sw	t1, -28(sp)	! line 2087
	blt	t5, zero, bge_else.22862	! line 2087
	slli	t6, t5, 2	! line 999
	lw	t7, -12(sp)	! line 999
	add	t6, t7, t6	! line 999
	lw	t6, 0(t6)	! line 999
	lw	a0, 4(t2)	! line 1000-1010
	lw	a1, 0(t2)	! line 409
	lw	a2, 4(t6)	! line 403
	sw	t2, -32(sp)	! line 1003-1008
	bne	a2, t0, beq_else.22864	! line 1003-1008
	mv	zero, a1	! line 1004
	mv	zero, t6	! line 1004
	sw	a0, -36(sp)	! line 1004
	sw	t5, -40(sp)	! line 1004
	mv	tmp, ra	! line 1004
	mv	a0, a1	! line 1004
	mv	a1, t6	! line 1004
	subi	sp, sp, 48	! line 1004
	sw	ra, 0(sp)	! line 1004
	jal	ra, setup_rect_table.2762	! line 1004
	lw	ra, 0(sp)	! line 1004
	addi	sp, sp, 48	! line 1004
	mv	t0, a0	! line 1004
	lw	t1, -40(sp)	! line 1004
	slli	t2, t1, 2	! line 1004
	lw	t3, -36(sp)	! line 1004
	add	t2, t3, t2	! line 1004
	sw	t0, 0(t2)	! line 1004
	jal	%zero, beq_cont.22865	! line 1003-1008
beq_else.22864:
	li	t0, 2	! line 1005
	bne	a2, t0, beq_else.22866	! line 1005-1008
	mv	zero, a1	! line 1006
	mv	zero, t6	! line 1006
	sw	a0, -36(sp)	! line 1006
	sw	t5, -40(sp)	! line 1006
	mv	tmp, ra	! line 1006
	mv	a0, a1	! line 1006
	mv	a1, t6	! line 1006
	subi	sp, sp, 48	! line 1006
	sw	ra, 0(sp)	! line 1006
	jal	ra, setup_surface_table.2765	! line 1006
	lw	ra, 0(sp)	! line 1006
	addi	sp, sp, 48	! line 1006
	mv	t0, a0	! line 1006
	lw	t1, -40(sp)	! line 1006
	slli	t2, t1, 2	! line 1006
	lw	t3, -36(sp)	! line 1006
	add	t2, t3, t2	! line 1006
	sw	t0, 0(t2)	! line 1006
	jal	%zero, beq_cont.22867	! line 1005-1008
beq_else.22866:
	mv	zero, a1	! line 1008
	mv	zero, t6	! line 1008
	sw	a0, -36(sp)	! line 1008
	sw	t5, -40(sp)	! line 1008
	mv	tmp, ra	! line 1008
	mv	a0, a1	! line 1008
	mv	a1, t6	! line 1008
	subi	sp, sp, 48	! line 1008
	sw	ra, 0(sp)	! line 1008
	jal	ra, setup_second_table.2768	! line 1008
	lw	ra, 0(sp)	! line 1008
	addi	sp, sp, 48	! line 1008
	mv	t0, a0	! line 1008
	lw	t1, -40(sp)	! line 1008
	slli	t2, t1, 2	! line 1008
	lw	t3, -36(sp)	! line 1008
	add	t2, t3, t2	! line 1008
	sw	t0, 0(t2)	! line 1008
beq_cont.22867:
beq_cont.22865:
	subi	t1, t1, 1	! line 1010
	lw	t0, -32(sp)	! line 1010
	mv	zero, t0	! line 1010
	mv	zero, t1	! line 1010
	lw	a6, -8(sp)	! line 1010
	mv	a1, t1	! line 1010
	mv	a0, t0	! line 1010
	subi	sp, sp, 48	! line 1010
	sw	ra, 0(sp)	! line 1010
	lw	tmp, 0(a6)	! line 1010
	jalr	ra, tmp, 0	! line 1010
	lw	ra, 0(sp)	! line 1010
	addi	sp, sp, 48	! line 1010
	jal	%zero, bge_cont.22863	! line 2087
bge_else.22862:
bge_cont.22863:
	lw	t0, -28(sp)	! line 2088
	subi	t0, t0, 1	! line 2088
	blt	t0, zero, bge_else.22868	! line 2086-2089
	slli	t1, t0, 2	! line 2087
	lw	t2, -20(sp)	! line 2087
	add	t1, t2, t1	! line 2087
	lw	t1, 0(t1)	! line 2087
	lw	t3, -16(sp)	! line 1015
	lw	t4, 0(t3)	! line 1015
	subi	t4, t4, 1	! line 1015
	mv	zero, t1	! line 2087
	mv	zero, t4	! line 2087
	lw	a6, -8(sp)	! line 2087
	sw	t0, -44(sp)	! line 2087
	mv	a1, t4	! line 2087
	mv	a0, t1	! line 2087
	subi	sp, sp, 48	! line 2087
	sw	ra, 0(sp)	! line 2087
	lw	tmp, 0(a6)	! line 2087
	jalr	ra, tmp, 0	! line 2087
	lw	ra, 0(sp)	! line 2087
	addi	sp, sp, 48	! line 2087
	li	t0, 1	! line 2088
	lw	t1, -44(sp)	! line 2088
	subi	t1, t1, 1	! line 2088
	blt	t1, zero, bge_else.22869	! line 2086-2089
	slli	t2, t1, 2	! line 2087
	lw	t3, -20(sp)	! line 2087
	add	t2, t3, t2	! line 2087
	lw	t2, 0(t2)	! line 2087
	lw	t4, -16(sp)	! line 1015
	lw	t4, 0(t4)	! line 1015
	subi	t4, t4, 1	! line 1015
	sw	t1, -48(sp)	! line 2087
	blt	t4, zero, bge_else.22870	! line 2087
	slli	t5, t4, 2	! line 999
	lw	t6, -12(sp)	! line 999
	add	t5, t6, t5	! line 999
	lw	t5, 0(t5)	! line 999
	lw	t6, 4(t2)	! line 1000-1010
	lw	t7, 0(t2)	! line 409
	lw	a0, 4(t5)	! line 403
	sw	t2, -52(sp)	! line 1003-1008
	bne	a0, t0, beq_else.22872	! line 1003-1008
	mv	zero, t7	! line 1004
	mv	zero, t5	! line 1004
	sw	t6, -56(sp)	! line 1004
	sw	t4, -60(sp)	! line 1004
	mv	tmp, ra	! line 1004
	mv	a1, t5	! line 1004
	mv	a0, t7	! line 1004
	subi	sp, sp, 64	! line 1004
	sw	ra, 0(sp)	! line 1004
	jal	ra, setup_rect_table.2762	! line 1004
	lw	ra, 0(sp)	! line 1004
	addi	sp, sp, 64	! line 1004
	mv	t0, a0	! line 1004
	lw	t1, -60(sp)	! line 1004
	slli	t2, t1, 2	! line 1004
	lw	t3, -56(sp)	! line 1004
	add	t2, t3, t2	! line 1004
	sw	t0, 0(t2)	! line 1004
	jal	%zero, beq_cont.22873	! line 1003-1008
beq_else.22872:
	li	t0, 2	! line 1005
	bne	a0, t0, beq_else.22874	! line 1005-1008
	mv	zero, t7	! line 1006
	mv	zero, t5	! line 1006
	sw	t6, -56(sp)	! line 1006
	sw	t4, -60(sp)	! line 1006
	mv	tmp, ra	! line 1006
	mv	a1, t5	! line 1006
	mv	a0, t7	! line 1006
	subi	sp, sp, 64	! line 1006
	sw	ra, 0(sp)	! line 1006
	jal	ra, setup_surface_table.2765	! line 1006
	lw	ra, 0(sp)	! line 1006
	addi	sp, sp, 64	! line 1006
	mv	t0, a0	! line 1006
	lw	t1, -60(sp)	! line 1006
	slli	t2, t1, 2	! line 1006
	lw	t3, -56(sp)	! line 1006
	add	t2, t3, t2	! line 1006
	sw	t0, 0(t2)	! line 1006
	jal	%zero, beq_cont.22875	! line 1005-1008
beq_else.22874:
	mv	zero, t7	! line 1008
	mv	zero, t5	! line 1008
	sw	t6, -56(sp)	! line 1008
	sw	t4, -60(sp)	! line 1008
	mv	tmp, ra	! line 1008
	mv	a1, t5	! line 1008
	mv	a0, t7	! line 1008
	subi	sp, sp, 64	! line 1008
	sw	ra, 0(sp)	! line 1008
	jal	ra, setup_second_table.2768	! line 1008
	lw	ra, 0(sp)	! line 1008
	addi	sp, sp, 64	! line 1008
	mv	t0, a0	! line 1008
	lw	t1, -60(sp)	! line 1008
	slli	t2, t1, 2	! line 1008
	lw	t3, -56(sp)	! line 1008
	add	t2, t3, t2	! line 1008
	sw	t0, 0(t2)	! line 1008
beq_cont.22875:
beq_cont.22873:
	subi	t1, t1, 1	! line 1010
	lw	t0, -52(sp)	! line 1010
	mv	zero, t0	! line 1010
	mv	zero, t1	! line 1010
	lw	a6, -8(sp)	! line 1010
	mv	a1, t1	! line 1010
	mv	a0, t0	! line 1010
	subi	sp, sp, 64	! line 1010
	sw	ra, 0(sp)	! line 1010
	lw	tmp, 0(a6)	! line 1010
	jalr	ra, tmp, 0	! line 1010
	lw	ra, 0(sp)	! line 1010
	addi	sp, sp, 64	! line 1010
	jal	%zero, bge_cont.22871	! line 2087
bge_else.22870:
bge_cont.22871:
	lw	t0, -48(sp)	! line 2088
	subi	t1, t0, 1	! line 2088
	lw	t0, -20(sp)	! line 2088
	mv	zero, t0	! line 2088
	mv	zero, t1	! line 2088
	lw	a6, -4(sp)	! line 2088
	mv	a1, t1	! line 2088
	mv	a0, t0	! line 2088
	lw	tmp, 0(a6)	! line 2088
	jalr	%zero, tmp, 0	! line 2088
bge_else.22869:
	ret
bge_else.22868:
	ret
bge_else.22861:
	ret
bge_else.22860:
	ret
init_vecset_constants.2996:
	lw	t1, 20(a6)	! line 0
	lw	t2, 16(a6)	! line 0
	lw	t3, 12(a6)	! line 0
	lw	t4, 8(a6)	! line 0
	lw	t5, 4(a6)	! line 0
	blt	t0, zero, bge_else.22880	! line 2093-2096
	slli	t6, t0, 2	! line 2094
	add	t6, t5, t6	! line 2094
	lw	t6, 0(t6)	! line 2094
	lw	t7, 476(t6)	! line 2087
	lw	a0, 0(t2)	! line 1015
	li	a1, 1	! line 1015
	subi	a0, a0, 1	! line 1015
	sw	a6, -4(sp)	! line 2087
	sw	t5, -8(sp)	! line 2087
	sw	t0, -12(sp)	! line 2087
	sw	t4, -16(sp)	! line 2087
	sw	t1, -20(sp)	! line 2087
	sw	t3, -24(sp)	! line 2087
	sw	t2, -28(sp)	! line 2087
	sw	t6, -32(sp)	! line 2087
	blt	a0, zero, bge_else.22881	! line 2087
	slli	a2, a0, 2	! line 999
	add	a2, t1, a2	! line 999
	lw	a2, 0(a2)	! line 999
	lw	a3, 4(t7)	! line 1000-1010
	lw	a4, 0(t7)	! line 409
	lw	a5, 4(a2)	! line 403
	sw	t7, -36(sp)	! line 1003-1008
	bne	a5, a1, beq_else.22883	! line 1003-1008
	mv	zero, a4	! line 1004
	mv	zero, a2	! line 1004
	sw	a3, -40(sp)	! line 1004
	sw	a0, -44(sp)	! line 1004
	mv	tmp, ra	! line 1004
	mv	a1, a2	! line 1004
	mv	a0, a4	! line 1004
	subi	sp, sp, 48	! line 1004
	sw	ra, 0(sp)	! line 1004
	jal	ra, setup_rect_table.2762	! line 1004
	lw	ra, 0(sp)	! line 1004
	addi	sp, sp, 48	! line 1004
	mv	t0, a0	! line 1004
	lw	t1, -44(sp)	! line 1004
	slli	t2, t1, 2	! line 1004
	lw	t3, -40(sp)	! line 1004
	add	t2, t3, t2	! line 1004
	sw	t0, 0(t2)	! line 1004
	jal	%zero, beq_cont.22884	! line 1003-1008
beq_else.22883:
	li	a1, 2	! line 1005
	bne	a5, a1, beq_else.22885	! line 1005-1008
	mv	zero, a4	! line 1006
	mv	zero, a2	! line 1006
	sw	a3, -40(sp)	! line 1006
	sw	a0, -44(sp)	! line 1006
	mv	tmp, ra	! line 1006
	mv	a1, a2	! line 1006
	mv	a0, a4	! line 1006
	subi	sp, sp, 48	! line 1006
	sw	ra, 0(sp)	! line 1006
	jal	ra, setup_surface_table.2765	! line 1006
	lw	ra, 0(sp)	! line 1006
	addi	sp, sp, 48	! line 1006
	mv	t0, a0	! line 1006
	lw	t1, -44(sp)	! line 1006
	slli	t2, t1, 2	! line 1006
	lw	t3, -40(sp)	! line 1006
	add	t2, t3, t2	! line 1006
	sw	t0, 0(t2)	! line 1006
	jal	%zero, beq_cont.22886	! line 1005-1008
beq_else.22885:
	mv	zero, a4	! line 1008
	mv	zero, a2	! line 1008
	sw	a3, -40(sp)	! line 1008
	sw	a0, -44(sp)	! line 1008
	mv	tmp, ra	! line 1008
	mv	a1, a2	! line 1008
	mv	a0, a4	! line 1008
	subi	sp, sp, 48	! line 1008
	sw	ra, 0(sp)	! line 1008
	jal	ra, setup_second_table.2768	! line 1008
	lw	ra, 0(sp)	! line 1008
	addi	sp, sp, 48	! line 1008
	mv	t0, a0	! line 1008
	lw	t1, -44(sp)	! line 1008
	slli	t2, t1, 2	! line 1008
	lw	t3, -40(sp)	! line 1008
	add	t2, t3, t2	! line 1008
	sw	t0, 0(t2)	! line 1008
beq_cont.22886:
beq_cont.22884:
	subi	t1, t1, 1	! line 1010
	lw	t0, -36(sp)	! line 1010
	mv	zero, t0	! line 1010
	mv	zero, t1	! line 1010
	lw	a6, -24(sp)	! line 1010
	mv	a1, t1	! line 1010
	mv	a0, t0	! line 1010
	subi	sp, sp, 48	! line 1010
	sw	ra, 0(sp)	! line 1010
	lw	tmp, 0(a6)	! line 1010
	jalr	ra, tmp, 0	! line 1010
	lw	ra, 0(sp)	! line 1010
	addi	sp, sp, 48	! line 1010
	jal	%zero, bge_cont.22882	! line 2087
bge_else.22881:
bge_cont.22882:
	lw	t0, -32(sp)	! line 2087
	lw	t1, 472(t0)	! line 2087
	lw	t2, -28(sp)	! line 1015
	lw	t3, 0(t2)	! line 1015
	subi	t3, t3, 1	! line 1015
	mv	zero, t1	! line 2087
	mv	zero, t3	! line 2087
	lw	a6, -24(sp)	! line 2087
	mv	a1, t3	! line 2087
	mv	a0, t1	! line 2087
	subi	sp, sp, 48	! line 2087
	sw	ra, 0(sp)	! line 2087
	lw	tmp, 0(a6)	! line 2087
	jalr	ra, tmp, 0	! line 2087
	lw	ra, 0(sp)	! line 2087
	addi	sp, sp, 48	! line 2087
	lw	t0, -32(sp)	! line 2087
	lw	t1, 468(t0)	! line 2087
	lw	t2, -28(sp)	! line 1015
	lw	t3, 0(t2)	! line 1015
	li	t4, 1	! line 1015
	subi	t3, t3, 1	! line 1015
	blt	t3, zero, bge_else.22887	! line 2087
	slli	t5, t3, 2	! line 999
	lw	t6, -20(sp)	! line 999
	add	t5, t6, t5	! line 999
	lw	t5, 0(t5)	! line 999
	lw	t7, 4(t1)	! line 1000-1010
	lw	a0, 0(t1)	! line 409
	lw	a1, 4(t5)	! line 403
	sw	t1, -48(sp)	! line 1003-1008
	bne	a1, t4, beq_else.22889	! line 1003-1008
	mv	zero, a0	! line 1004
	mv	zero, t5	! line 1004
	sw	t7, -52(sp)	! line 1004
	sw	t3, -56(sp)	! line 1004
	mv	tmp, ra	! line 1004
	mv	a1, t5	! line 1004
	subi	sp, sp, 64	! line 1004
	sw	ra, 0(sp)	! line 1004
	jal	ra, setup_rect_table.2762	! line 1004
	lw	ra, 0(sp)	! line 1004
	addi	sp, sp, 64	! line 1004
	mv	t0, a0	! line 1004
	lw	t1, -56(sp)	! line 1004
	slli	t2, t1, 2	! line 1004
	lw	t3, -52(sp)	! line 1004
	add	t2, t3, t2	! line 1004
	sw	t0, 0(t2)	! line 1004
	jal	%zero, beq_cont.22890	! line 1003-1008
beq_else.22889:
	li	t4, 2	! line 1005
	bne	a1, t4, beq_else.22891	! line 1005-1008
	mv	zero, a0	! line 1006
	mv	zero, t5	! line 1006
	sw	t7, -52(sp)	! line 1006
	sw	t3, -56(sp)	! line 1006
	mv	tmp, ra	! line 1006
	mv	a1, t5	! line 1006
	subi	sp, sp, 64	! line 1006
	sw	ra, 0(sp)	! line 1006
	jal	ra, setup_surface_table.2765	! line 1006
	lw	ra, 0(sp)	! line 1006
	addi	sp, sp, 64	! line 1006
	mv	t0, a0	! line 1006
	lw	t1, -56(sp)	! line 1006
	slli	t2, t1, 2	! line 1006
	lw	t3, -52(sp)	! line 1006
	add	t2, t3, t2	! line 1006
	sw	t0, 0(t2)	! line 1006
	jal	%zero, beq_cont.22892	! line 1005-1008
beq_else.22891:
	mv	zero, a0	! line 1008
	mv	zero, t5	! line 1008
	sw	t7, -52(sp)	! line 1008
	sw	t3, -56(sp)	! line 1008
	mv	tmp, ra	! line 1008
	mv	a1, t5	! line 1008
	subi	sp, sp, 64	! line 1008
	sw	ra, 0(sp)	! line 1008
	jal	ra, setup_second_table.2768	! line 1008
	lw	ra, 0(sp)	! line 1008
	addi	sp, sp, 64	! line 1008
	mv	t0, a0	! line 1008
	lw	t1, -56(sp)	! line 1008
	slli	t2, t1, 2	! line 1008
	lw	t3, -52(sp)	! line 1008
	add	t2, t3, t2	! line 1008
	sw	t0, 0(t2)	! line 1008
beq_cont.22892:
beq_cont.22890:
	subi	t1, t1, 1	! line 1010
	lw	t0, -48(sp)	! line 1010
	mv	zero, t0	! line 1010
	mv	zero, t1	! line 1010
	lw	a6, -24(sp)	! line 1010
	mv	a1, t1	! line 1010
	mv	a0, t0	! line 1010
	subi	sp, sp, 64	! line 1010
	sw	ra, 0(sp)	! line 1010
	lw	tmp, 0(a6)	! line 1010
	jalr	ra, tmp, 0	! line 1010
	lw	ra, 0(sp)	! line 1010
	addi	sp, sp, 64	! line 1010
	jal	%zero, bge_cont.22888	! line 2087
bge_else.22887:
bge_cont.22888:
	li	t1, 116	! line 2088
	lw	t0, -32(sp)	! line 2094
	mv	zero, t0	! line 2094
	mv	zero, t1	! line 2094
	lw	a6, -16(sp)	! line 2094
	mv	a1, t1	! line 2094
	mv	a0, t0	! line 2094
	subi	sp, sp, 64	! line 2094
	sw	ra, 0(sp)	! line 2094
	lw	tmp, 0(a6)	! line 2094
	jalr	ra, tmp, 0	! line 2094
	lw	ra, 0(sp)	! line 2094
	addi	sp, sp, 64	! line 2094
	lw	t0, -12(sp)	! line 2095
	subi	t0, t0, 1	! line 2095
	blt	t0, zero, bge_else.22893	! line 2093-2096
	slli	t1, t0, 2	! line 2094
	lw	t2, -8(sp)	! line 2094
	add	t1, t2, t1	! line 2094
	lw	t1, 0(t1)	! line 2094
	lw	t3, 476(t1)	! line 2087
	lw	t4, -28(sp)	! line 1015
	lw	t5, 0(t4)	! line 1015
	subi	t5, t5, 1	! line 1015
	mv	zero, t3	! line 2087
	mv	zero, t5	! line 2087
	lw	a6, -24(sp)	! line 2087
	sw	t0, -60(sp)	! line 2087
	sw	t1, -64(sp)	! line 2087
	mv	a1, t5	! line 2087
	mv	a0, t3	! line 2087
	subi	sp, sp, 72	! line 2087
	sw	ra, 0(sp)	! line 2087
	lw	tmp, 0(a6)	! line 2087
	jalr	ra, tmp, 0	! line 2087
	lw	ra, 0(sp)	! line 2087
	addi	sp, sp, 72	! line 2087
	lw	t0, -64(sp)	! line 2087
	lw	t1, 472(t0)	! line 2087
	lw	t2, -28(sp)	! line 1015
	lw	t3, 0(t2)	! line 1015
	li	t4, 1	! line 1015
	subi	t3, t3, 1	! line 1015
	blt	t3, zero, bge_else.22894	! line 2087
	slli	t5, t3, 2	! line 999
	lw	t6, -20(sp)	! line 999
	add	t5, t6, t5	! line 999
	lw	t5, 0(t5)	! line 999
	lw	t7, 4(t1)	! line 1000-1010
	lw	a0, 0(t1)	! line 409
	lw	a1, 4(t5)	! line 403
	sw	t1, -68(sp)	! line 1003-1008
	bne	a1, t4, beq_else.22896	! line 1003-1008
	mv	zero, a0	! line 1004
	mv	zero, t5	! line 1004
	sw	t7, -72(sp)	! line 1004
	sw	t3, -76(sp)	! line 1004
	mv	tmp, ra	! line 1004
	mv	a1, t5	! line 1004
	subi	sp, sp, 80	! line 1004
	sw	ra, 0(sp)	! line 1004
	jal	ra, setup_rect_table.2762	! line 1004
	lw	ra, 0(sp)	! line 1004
	addi	sp, sp, 80	! line 1004
	mv	t0, a0	! line 1004
	lw	t1, -76(sp)	! line 1004
	slli	t2, t1, 2	! line 1004
	lw	t3, -72(sp)	! line 1004
	add	t2, t3, t2	! line 1004
	sw	t0, 0(t2)	! line 1004
	jal	%zero, beq_cont.22897	! line 1003-1008
beq_else.22896:
	li	t4, 2	! line 1005
	bne	a1, t4, beq_else.22898	! line 1005-1008
	mv	zero, a0	! line 1006
	mv	zero, t5	! line 1006
	sw	t7, -72(sp)	! line 1006
	sw	t3, -76(sp)	! line 1006
	mv	tmp, ra	! line 1006
	mv	a1, t5	! line 1006
	subi	sp, sp, 80	! line 1006
	sw	ra, 0(sp)	! line 1006
	jal	ra, setup_surface_table.2765	! line 1006
	lw	ra, 0(sp)	! line 1006
	addi	sp, sp, 80	! line 1006
	mv	t0, a0	! line 1006
	lw	t1, -76(sp)	! line 1006
	slli	t2, t1, 2	! line 1006
	lw	t3, -72(sp)	! line 1006
	add	t2, t3, t2	! line 1006
	sw	t0, 0(t2)	! line 1006
	jal	%zero, beq_cont.22899	! line 1005-1008
beq_else.22898:
	mv	zero, a0	! line 1008
	mv	zero, t5	! line 1008
	sw	t7, -72(sp)	! line 1008
	sw	t3, -76(sp)	! line 1008
	mv	tmp, ra	! line 1008
	mv	a1, t5	! line 1008
	subi	sp, sp, 80	! line 1008
	sw	ra, 0(sp)	! line 1008
	jal	ra, setup_second_table.2768	! line 1008
	lw	ra, 0(sp)	! line 1008
	addi	sp, sp, 80	! line 1008
	mv	t0, a0	! line 1008
	lw	t1, -76(sp)	! line 1008
	slli	t2, t1, 2	! line 1008
	lw	t3, -72(sp)	! line 1008
	add	t2, t3, t2	! line 1008
	sw	t0, 0(t2)	! line 1008
beq_cont.22899:
beq_cont.22897:
	subi	t1, t1, 1	! line 1010
	lw	t0, -68(sp)	! line 1010
	mv	zero, t0	! line 1010
	mv	zero, t1	! line 1010
	lw	a6, -24(sp)	! line 1010
	mv	a1, t1	! line 1010
	mv	a0, t0	! line 1010
	subi	sp, sp, 80	! line 1010
	sw	ra, 0(sp)	! line 1010
	lw	tmp, 0(a6)	! line 1010
	jalr	ra, tmp, 0	! line 1010
	lw	ra, 0(sp)	! line 1010
	addi	sp, sp, 80	! line 1010
	jal	%zero, bge_cont.22895	! line 2087
bge_else.22894:
bge_cont.22895:
	li	t1, 117	! line 2088
	lw	t0, -64(sp)	! line 2094
	mv	zero, t0	! line 2094
	mv	zero, t1	! line 2094
	lw	a6, -16(sp)	! line 2094
	mv	a1, t1	! line 2094
	mv	a0, t0	! line 2094
	subi	sp, sp, 80	! line 2094
	sw	ra, 0(sp)	! line 2094
	lw	tmp, 0(a6)	! line 2094
	jalr	ra, tmp, 0	! line 2094
	lw	ra, 0(sp)	! line 2094
	addi	sp, sp, 80	! line 2094
	li	t0, 1	! line 2095
	lw	t1, -60(sp)	! line 2095
	subi	t1, t1, 1	! line 2095
	blt	t1, zero, bge_else.22900	! line 2093-2096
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
	blt	t5, zero, bge_else.22901	! line 2087
	slli	t6, t5, 2	! line 999
	lw	t7, -20(sp)	! line 999
	add	t6, t7, t6	! line 999
	lw	t6, 0(t6)	! line 999
	lw	t7, 4(t4)	! line 1000-1010
	lw	a0, 0(t4)	! line 409
	lw	a1, 4(t6)	! line 403
	sw	t4, -88(sp)	! line 1003-1008
	bne	a1, t0, beq_else.22903	! line 1003-1008
	mv	zero, a0	! line 1004
	mv	zero, t6	! line 1004
	sw	t7, -92(sp)	! line 1004
	sw	t5, -96(sp)	! line 1004
	mv	tmp, ra	! line 1004
	mv	a1, t6	! line 1004
	subi	sp, sp, 104	! line 1004
	sw	ra, 0(sp)	! line 1004
	jal	ra, setup_rect_table.2762	! line 1004
	lw	ra, 0(sp)	! line 1004
	addi	sp, sp, 104	! line 1004
	mv	t0, a0	! line 1004
	lw	t1, -96(sp)	! line 1004
	slli	t2, t1, 2	! line 1004
	lw	t3, -92(sp)	! line 1004
	add	t2, t3, t2	! line 1004
	sw	t0, 0(t2)	! line 1004
	jal	%zero, beq_cont.22904	! line 1003-1008
beq_else.22903:
	li	t0, 2	! line 1005
	bne	a1, t0, beq_else.22905	! line 1005-1008
	mv	zero, a0	! line 1006
	mv	zero, t6	! line 1006
	sw	t7, -92(sp)	! line 1006
	sw	t5, -96(sp)	! line 1006
	mv	tmp, ra	! line 1006
	mv	a1, t6	! line 1006
	subi	sp, sp, 104	! line 1006
	sw	ra, 0(sp)	! line 1006
	jal	ra, setup_surface_table.2765	! line 1006
	lw	ra, 0(sp)	! line 1006
	addi	sp, sp, 104	! line 1006
	mv	t0, a0	! line 1006
	lw	t1, -96(sp)	! line 1006
	slli	t2, t1, 2	! line 1006
	lw	t3, -92(sp)	! line 1006
	add	t2, t3, t2	! line 1006
	sw	t0, 0(t2)	! line 1006
	jal	%zero, beq_cont.22906	! line 1005-1008
beq_else.22905:
	mv	zero, a0	! line 1008
	mv	zero, t6	! line 1008
	sw	t7, -92(sp)	! line 1008
	sw	t5, -96(sp)	! line 1008
	mv	tmp, ra	! line 1008
	mv	a1, t6	! line 1008
	subi	sp, sp, 104	! line 1008
	sw	ra, 0(sp)	! line 1008
	jal	ra, setup_second_table.2768	! line 1008
	lw	ra, 0(sp)	! line 1008
	addi	sp, sp, 104	! line 1008
	mv	t0, a0	! line 1008
	lw	t1, -96(sp)	! line 1008
	slli	t2, t1, 2	! line 1008
	lw	t3, -92(sp)	! line 1008
	add	t2, t3, t2	! line 1008
	sw	t0, 0(t2)	! line 1008
beq_cont.22906:
beq_cont.22904:
	subi	t1, t1, 1	! line 1010
	lw	t0, -88(sp)	! line 1010
	mv	zero, t0	! line 1010
	mv	zero, t1	! line 1010
	lw	a6, -24(sp)	! line 1010
	mv	a1, t1	! line 1010
	mv	a0, t0	! line 1010
	subi	sp, sp, 104	! line 1010
	sw	ra, 0(sp)	! line 1010
	lw	tmp, 0(a6)	! line 1010
	jalr	ra, tmp, 0	! line 1010
	lw	ra, 0(sp)	! line 1010
	addi	sp, sp, 104	! line 1010
	jal	%zero, bge_cont.22902	! line 2087
bge_else.22901:
bge_cont.22902:
	li	t1, 118	! line 2088
	lw	t0, -84(sp)	! line 2094
	mv	zero, t0	! line 2094
	mv	zero, t1	! line 2094
	lw	a6, -16(sp)	! line 2094
	mv	a1, t1	! line 2094
	mv	a0, t0	! line 2094
	subi	sp, sp, 104	! line 2094
	sw	ra, 0(sp)	! line 2094
	lw	tmp, 0(a6)	! line 2094
	jalr	ra, tmp, 0	! line 2094
	lw	ra, 0(sp)	! line 2094
	addi	sp, sp, 104	! line 2094
	lw	t0, -80(sp)	! line 2095
	subi	t0, t0, 1	! line 2095
	blt	t0, zero, bge_else.22907	! line 2093-2096
	slli	t1, t0, 2	! line 2094
	lw	t2, -8(sp)	! line 2094
	add	t1, t2, t1	! line 2094
	lw	t1, 0(t1)	! line 2094
	li	t2, 119	! line 2094
	mv	zero, t1	! line 2094
	mv	zero, t2	! line 2094
	lw	a6, -16(sp)	! line 2094
	sw	t0, -100(sp)	! line 2094
	mv	a1, t2	! line 2094
	mv	a0, t1	! line 2094
	subi	sp, sp, 104	! line 2094
	sw	ra, 0(sp)	! line 2094
	lw	tmp, 0(a6)	! line 2094
	jalr	ra, tmp, 0	! line 2094
	lw	ra, 0(sp)	! line 2094
	addi	sp, sp, 104	! line 2094
	lw	t0, -100(sp)	! line 2095
	subi	t0, t0, 1	! line 2095
	mv	zero, t0	! line 2095
	lw	a6, -4(sp)	! line 2095
	mv	a0, t0	! line 2095
	lw	tmp, 0(a6)	! line 2095
	jalr	%zero, tmp, 0	! line 2095
bge_else.22907:
	ret
bge_else.22900:
	ret
bge_else.22893:
	ret
bge_else.22880:
	ret
setup_rect_reflection.3007:
	lw	t2, 24(a6)	! line 0
	lw	t3, 20(a6)	! line 0
	lw	t4, 16(a6)	! line 0
	lw	t5, 12(a6)	! line 0
	lw	t6, 8(a6)	! line 0
	lw	t7, 4(a6)	! line 0
	slli	t0, t0, 2	! line 2118
	lw	a0, 0(t4)	! line 2119
	la	tmp, l.14389
	flw	f0, 0(tmp)	! line 2120
	lw	t1, 28(t1)	! line 2120
	flw	f1, 0(t1)	! line 2120
	fsub	f0, f0, f1	! line 2120
	flw	f1, 0(t6)	! line 2121
	fneg	f1, f1	! line 2121
	flw	f2, 4(t6)	! line 2122
	fneg	f2, f2	! line 2122
	flw	f3, 8(t6)	! line 2123
	fneg	f3, f3	! line 2123
	addi	t1, t0, 1	! line 2124
	flw	f4, 0(t6)	! line 2124
	li	a1, 3	! line 2063
	la	tmp, l.14330
	flw	f5, 0(tmp)	! line 2063
	mv	zero, a1	! line 2063
	mv	zero, f5	! line 2063
	sw	t4, -4(sp)	! line 2063
	fsw	f1, -8(sp)	! line 2063
	sw	t6, -12(sp)	! line 2063
	sw	t0, -16(sp)	! line 2063
	sw	t2, -20(sp)	! line 2063
	sw	a0, -24(sp)	! line 2063
	sw	t1, -28(sp)	! line 2063
	fsw	f0, -32(sp)	! line 2063
	sw	t7, -36(sp)	! line 2063
	sw	t3, -40(sp)	! line 2063
	fsw	f3, -44(sp)	! line 2063
	fsw	f2, -48(sp)	! line 2063
	fsw	f4, -52(sp)	! line 2063
	sw	t5, -56(sp)	! line 2063
	mv	tmp, ra	! line 2063
	mv	a0, a1	! line 2063
	fmv	f8, f5	! line 2063
	subi	sp, sp, 64	! line 2063
	sw	ra, 0(sp)	! line 2063
	jal	ra, min_caml_create_float_array	! line 2063
	lw	ra, 0(sp)	! line 2063
	addi	sp, sp, 64	! line 2063
	mv	t1, a0	! line 2063
	lw	t0, -56(sp)	! line 2064
	lw	t2, 0(t0)	! line 2064
	mv	zero, t2	! line 2064
	mv	zero, t1	! line 2064
	sw	t1, -60(sp)	! line 2064
	mv	tmp, ra	! line 2064
	mv	a1, t1	! line 2064
	mv	a0, t2	! line 2064
	subi	sp, sp, 64	! line 2064
	sw	ra, 0(sp)	! line 2064
	jal	ra, min_caml_create_array	! line 2064
	lw	ra, 0(sp)	! line 2064
	addi	sp, sp, 64	! line 2064
	mv	t0, a0	! line 2064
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
	blt	t4, zero, bge_else.22912	! line 2111
	slli	t6, t4, 2	! line 999
	lw	t7, -40(sp)	! line 999
	add	t6, t7, t6	! line 999
	lw	t6, 0(t6)	! line 999
	lw	a0, 4(t6)	! line 1000-1010
	bne	a0, t5, beq_else.22914	! line 1003-1008
	mv	zero, t2	! line 1004
	mv	zero, t6	! line 1004
	sw	t0, -68(sp)	! line 1004
	sw	t4, -72(sp)	! line 1004
	mv	tmp, ra	! line 1004
	mv	a1, t6	! line 1004
	mv	a0, t2	! line 1004
	subi	sp, sp, 80	! line 1004
	sw	ra, 0(sp)	! line 1004
	jal	ra, setup_rect_table.2762	! line 1004
	lw	ra, 0(sp)	! line 1004
	addi	sp, sp, 80	! line 1004
	mv	t0, a0	! line 1004
	lw	t1, -72(sp)	! line 1004
	slli	t2, t1, 2	! line 1004
	lw	t3, -68(sp)	! line 1004
	add	t2, t3, t2	! line 1004
	sw	t0, 0(t2)	! line 1004
	jal	%zero, beq_cont.22915	! line 1003-1008
beq_else.22914:
	li	t5, 2	! line 1005
	bne	a0, t5, beq_else.22916	! line 1005-1008
	mv	zero, t2	! line 1006
	mv	zero, t6	! line 1006
	sw	t0, -68(sp)	! line 1006
	sw	t4, -72(sp)	! line 1006
	mv	tmp, ra	! line 1006
	mv	a1, t6	! line 1006
	mv	a0, t2	! line 1006
	subi	sp, sp, 80	! line 1006
	sw	ra, 0(sp)	! line 1006
	jal	ra, setup_surface_table.2765	! line 1006
	lw	ra, 0(sp)	! line 1006
	addi	sp, sp, 80	! line 1006
	mv	t0, a0	! line 1006
	lw	t1, -72(sp)	! line 1006
	slli	t2, t1, 2	! line 1006
	lw	t3, -68(sp)	! line 1006
	add	t2, t3, t2	! line 1006
	sw	t0, 0(t2)	! line 1006
	jal	%zero, beq_cont.22917	! line 1005-1008
beq_else.22916:
	mv	zero, t2	! line 1008
	mv	zero, t6	! line 1008
	sw	t0, -68(sp)	! line 1008
	sw	t4, -72(sp)	! line 1008
	mv	tmp, ra	! line 1008
	mv	a1, t6	! line 1008
	mv	a0, t2	! line 1008
	subi	sp, sp, 80	! line 1008
	sw	ra, 0(sp)	! line 1008
	jal	ra, setup_second_table.2768	! line 1008
	lw	ra, 0(sp)	! line 1008
	addi	sp, sp, 80	! line 1008
	mv	t0, a0	! line 1008
	lw	t1, -72(sp)	! line 1008
	slli	t2, t1, 2	! line 1008
	lw	t3, -68(sp)	! line 1008
	add	t2, t3, t2	! line 1008
	sw	t0, 0(t2)	! line 1008
beq_cont.22917:
beq_cont.22915:
	subi	t1, t1, 1	! line 1010
	lw	t0, -64(sp)	! line 1010
	mv	zero, t0	! line 1010
	mv	zero, t1	! line 1010
	lw	a6, -36(sp)	! line 1010
	mv	a1, t1	! line 1010
	mv	a0, t0	! line 1010
	subi	sp, sp, 80	! line 1010
	sw	ra, 0(sp)	! line 1010
	lw	tmp, 0(a6)	! line 1010
	jalr	ra, tmp, 0	! line 1010
	lw	ra, 0(sp)	! line 1010
	addi	sp, sp, 80	! line 1010
	jal	%zero, bge_cont.22913	! line 2111
bge_else.22912:
bge_cont.22913:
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
	mv	zero, t6	! line 2063
	mv	zero, f2	! line 2063
	sw	t0, -76(sp)	! line 2063
	sw	t4, -80(sp)	! line 2063
	fsw	f1, -84(sp)	! line 2063
	mv	tmp, ra	! line 2063
	mv	a0, t6	! line 2063
	fmv	f8, f2	! line 2063
	subi	sp, sp, 88	! line 2063
	sw	ra, 0(sp)	! line 2063
	jal	ra, min_caml_create_float_array	! line 2063
	lw	ra, 0(sp)	! line 2063
	addi	sp, sp, 88	! line 2063
	mv	t1, a0	! line 2063
	lw	t0, -56(sp)	! line 2064
	lw	t2, 0(t0)	! line 2064
	mv	zero, t2	! line 2064
	mv	zero, t1	! line 2064
	sw	t1, -88(sp)	! line 2064
	mv	tmp, ra	! line 2064
	mv	a1, t1	! line 2064
	mv	a0, t2	! line 2064
	subi	sp, sp, 96	! line 2064
	sw	ra, 0(sp)	! line 2064
	jal	ra, min_caml_create_array	! line 2064
	lw	ra, 0(sp)	! line 2064
	addi	sp, sp, 96	! line 2064
	mv	t0, a0	! line 2064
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
	blt	t4, zero, bge_else.22918	! line 2111
	slli	t6, t4, 2	! line 999
	lw	t7, -40(sp)	! line 999
	add	t6, t7, t6	! line 999
	lw	t6, 0(t6)	! line 999
	lw	a0, 4(t6)	! line 1000-1010
	bne	a0, t5, beq_else.22920	! line 1003-1008
	mv	zero, t2	! line 1004
	mv	zero, t6	! line 1004
	sw	t0, -96(sp)	! line 1004
	sw	t4, -100(sp)	! line 1004
	mv	tmp, ra	! line 1004
	mv	a1, t6	! line 1004
	mv	a0, t2	! line 1004
	subi	sp, sp, 104	! line 1004
	sw	ra, 0(sp)	! line 1004
	jal	ra, setup_rect_table.2762	! line 1004
	lw	ra, 0(sp)	! line 1004
	addi	sp, sp, 104	! line 1004
	mv	t0, a0	! line 1004
	lw	t1, -100(sp)	! line 1004
	slli	t2, t1, 2	! line 1004
	lw	t3, -96(sp)	! line 1004
	add	t2, t3, t2	! line 1004
	sw	t0, 0(t2)	! line 1004
	jal	%zero, beq_cont.22921	! line 1003-1008
beq_else.22920:
	li	t5, 2	! line 1005
	bne	a0, t5, beq_else.22922	! line 1005-1008
	mv	zero, t2	! line 1006
	mv	zero, t6	! line 1006
	sw	t0, -96(sp)	! line 1006
	sw	t4, -100(sp)	! line 1006
	mv	tmp, ra	! line 1006
	mv	a1, t6	! line 1006
	mv	a0, t2	! line 1006
	subi	sp, sp, 104	! line 1006
	sw	ra, 0(sp)	! line 1006
	jal	ra, setup_surface_table.2765	! line 1006
	lw	ra, 0(sp)	! line 1006
	addi	sp, sp, 104	! line 1006
	mv	t0, a0	! line 1006
	lw	t1, -100(sp)	! line 1006
	slli	t2, t1, 2	! line 1006
	lw	t3, -96(sp)	! line 1006
	add	t2, t3, t2	! line 1006
	sw	t0, 0(t2)	! line 1006
	jal	%zero, beq_cont.22923	! line 1005-1008
beq_else.22922:
	mv	zero, t2	! line 1008
	mv	zero, t6	! line 1008
	sw	t0, -96(sp)	! line 1008
	sw	t4, -100(sp)	! line 1008
	mv	tmp, ra	! line 1008
	mv	a1, t6	! line 1008
	mv	a0, t2	! line 1008
	subi	sp, sp, 104	! line 1008
	sw	ra, 0(sp)	! line 1008
	jal	ra, setup_second_table.2768	! line 1008
	lw	ra, 0(sp)	! line 1008
	addi	sp, sp, 104	! line 1008
	mv	t0, a0	! line 1008
	lw	t1, -100(sp)	! line 1008
	slli	t2, t1, 2	! line 1008
	lw	t3, -96(sp)	! line 1008
	add	t2, t3, t2	! line 1008
	sw	t0, 0(t2)	! line 1008
beq_cont.22923:
beq_cont.22921:
	subi	t1, t1, 1	! line 1010
	lw	t0, -92(sp)	! line 1010
	mv	zero, t0	! line 1010
	mv	zero, t1	! line 1010
	lw	a6, -36(sp)	! line 1010
	mv	a1, t1	! line 1010
	mv	a0, t0	! line 1010
	subi	sp, sp, 104	! line 1010
	sw	ra, 0(sp)	! line 1010
	lw	tmp, 0(a6)	! line 1010
	jalr	ra, tmp, 0	! line 1010
	lw	ra, 0(sp)	! line 1010
	addi	sp, sp, 104	! line 1010
	jal	%zero, bge_cont.22919	! line 2111
bge_else.22918:
bge_cont.22919:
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
	mv	zero, t3	! line 2063
	mv	zero, f2	! line 2063
	sw	t1, -104(sp)	! line 2063
	sw	t4, -108(sp)	! line 2063
	fsw	f1, -112(sp)	! line 2063
	mv	tmp, ra	! line 2063
	mv	a0, t3	! line 2063
	fmv	f8, f2	! line 2063
	subi	sp, sp, 120	! line 2063
	sw	ra, 0(sp)	! line 2063
	jal	ra, min_caml_create_float_array	! line 2063
	lw	ra, 0(sp)	! line 2063
	addi	sp, sp, 120	! line 2063
	mv	t1, a0	! line 2063
	lw	t0, -56(sp)	! line 2064
	lw	t2, 0(t0)	! line 2064
	mv	zero, t2	! line 2064
	mv	zero, t1	! line 2064
	sw	t1, -116(sp)	! line 2064
	mv	tmp, ra	! line 2064
	mv	a1, t1	! line 2064
	mv	a0, t2	! line 2064
	subi	sp, sp, 120	! line 2064
	sw	ra, 0(sp)	! line 2064
	jal	ra, min_caml_create_array	! line 2064
	lw	ra, 0(sp)	! line 2064
	addi	sp, sp, 120	! line 2064
	mv	t0, a0	! line 2064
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
	blt	t3, zero, bge_else.22924	! line 2111
	slli	t5, t3, 2	! line 999
	lw	t6, -40(sp)	! line 999
	add	t5, t6, t5	! line 999
	lw	t5, 0(t5)	! line 999
	lw	t6, 4(t5)	! line 1000-1010
	bne	t6, t4, beq_else.22926	! line 1003-1008
	mv	zero, t2	! line 1004
	mv	zero, t5	! line 1004
	sw	t0, -124(sp)	! line 1004
	sw	t3, -128(sp)	! line 1004
	mv	tmp, ra	! line 1004
	mv	a1, t5	! line 1004
	mv	a0, t2	! line 1004
	subi	sp, sp, 136	! line 1004
	sw	ra, 0(sp)	! line 1004
	jal	ra, setup_rect_table.2762	! line 1004
	lw	ra, 0(sp)	! line 1004
	addi	sp, sp, 136	! line 1004
	mv	t0, a0	! line 1004
	lw	t1, -128(sp)	! line 1004
	slli	t2, t1, 2	! line 1004
	lw	t3, -124(sp)	! line 1004
	add	t2, t3, t2	! line 1004
	sw	t0, 0(t2)	! line 1004
	jal	%zero, beq_cont.22927	! line 1003-1008
beq_else.22926:
	li	t4, 2	! line 1005
	bne	t6, t4, beq_else.22928	! line 1005-1008
	mv	zero, t2	! line 1006
	mv	zero, t5	! line 1006
	sw	t0, -124(sp)	! line 1006
	sw	t3, -128(sp)	! line 1006
	mv	tmp, ra	! line 1006
	mv	a1, t5	! line 1006
	mv	a0, t2	! line 1006
	subi	sp, sp, 136	! line 1006
	sw	ra, 0(sp)	! line 1006
	jal	ra, setup_surface_table.2765	! line 1006
	lw	ra, 0(sp)	! line 1006
	addi	sp, sp, 136	! line 1006
	mv	t0, a0	! line 1006
	lw	t1, -128(sp)	! line 1006
	slli	t2, t1, 2	! line 1006
	lw	t3, -124(sp)	! line 1006
	add	t2, t3, t2	! line 1006
	sw	t0, 0(t2)	! line 1006
	jal	%zero, beq_cont.22929	! line 1005-1008
beq_else.22928:
	mv	zero, t2	! line 1008
	mv	zero, t5	! line 1008
	sw	t0, -124(sp)	! line 1008
	sw	t3, -128(sp)	! line 1008
	mv	tmp, ra	! line 1008
	mv	a1, t5	! line 1008
	mv	a0, t2	! line 1008
	subi	sp, sp, 136	! line 1008
	sw	ra, 0(sp)	! line 1008
	jal	ra, setup_second_table.2768	! line 1008
	lw	ra, 0(sp)	! line 1008
	addi	sp, sp, 136	! line 1008
	mv	t0, a0	! line 1008
	lw	t1, -128(sp)	! line 1008
	slli	t2, t1, 2	! line 1008
	lw	t3, -124(sp)	! line 1008
	add	t2, t3, t2	! line 1008
	sw	t0, 0(t2)	! line 1008
beq_cont.22929:
beq_cont.22927:
	subi	t1, t1, 1	! line 1010
	lw	t0, -120(sp)	! line 1010
	mv	zero, t0	! line 1010
	mv	zero, t1	! line 1010
	lw	a6, -36(sp)	! line 1010
	mv	a1, t1	! line 1010
	mv	a0, t0	! line 1010
	subi	sp, sp, 136	! line 1010
	sw	ra, 0(sp)	! line 1010
	lw	tmp, 0(a6)	! line 1010
	jalr	ra, tmp, 0	! line 1010
	lw	ra, 0(sp)	! line 1010
	addi	sp, sp, 136	! line 1010
	jal	%zero, bge_cont.22925	! line 2111
bge_else.22924:
bge_cont.22925:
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
	lw	t2, 24(a6)	! line 0
	lw	t3, 20(a6)	! line 0
	lw	t4, 16(a6)	! line 0
	lw	t5, 12(a6)	! line 0
	lw	t6, 8(a6)	! line 0
	lw	t7, 4(a6)	! line 0
	slli	t0, t0, 2	! line 2132
	addi	t0, t0, 1	! line 2132
	lw	a0, 0(t4)	! line 2133
	la	tmp, l.14389
	flw	f0, 0(tmp)	! line 2134
	lw	a1, 28(t1)	! line 2134
	flw	f1, 0(a1)	! line 2134
	fsub	f0, f0, f1	! line 2134
	lw	a1, 16(t1)	! line 2135-2141
	flw	f1, 0(t6)	! line 81
	flw	f2, 0(a1)	! line 81
	fmul	f2, f1, f2	! line 81
	flw	f3, 4(t6)	! line 81
	flw	f4, 4(a1)	! line 81
	fmul	f4, f3, f4	! line 81
	fadd	f2, f2, f4	! line 81
	flw	f4, 8(t6)	! line 81
	flw	f5, 8(a1)	! line 81
	fmul	f5, f4, f5	! line 81
	fadd	f2, f2, f5	! line 2135
	la	tmp, l.14390
	flw	f5, 0(tmp)	! line 2138
	lw	t6, 16(t1)	! line 2138
	flw	f6, 0(t6)	! line 2138
	fmul	f6, f5, f6	! line 2138
	fmul	f6, f6, f2	! line 2138
	fsub	f1, f6, f1	! line 2138
	lw	t6, 16(t1)	! line 2137-2140
	flw	f6, 4(t6)	! line 2139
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
	mv	zero, t1	! line 2063
	mv	zero, f4	! line 2063
	sw	t4, -4(sp)	! line 2063
	sw	t2, -8(sp)	! line 2063
	sw	a0, -12(sp)	! line 2063
	sw	t0, -16(sp)	! line 2063
	fsw	f0, -20(sp)	! line 2063
	sw	t7, -24(sp)	! line 2063
	sw	t3, -28(sp)	! line 2063
	fsw	f2, -32(sp)	! line 2063
	fsw	f3, -36(sp)	! line 2063
	fsw	f1, -40(sp)	! line 2063
	sw	t5, -44(sp)	! line 2063
	mv	tmp, ra	! line 2063
	mv	a0, t1	! line 2063
	fmv	f8, f4	! line 2063
	subi	sp, sp, 48	! line 2063
	sw	ra, 0(sp)	! line 2063
	jal	ra, min_caml_create_float_array	! line 2063
	lw	ra, 0(sp)	! line 2063
	addi	sp, sp, 48	! line 2063
	mv	t1, a0	! line 2063
	lw	t0, -44(sp)	! line 2064
	lw	t2, 0(t0)	! line 2064
	mv	zero, t2	! line 2064
	mv	zero, t1	! line 2064
	sw	t1, -48(sp)	! line 2064
	mv	tmp, ra	! line 2064
	mv	a1, t1	! line 2064
	mv	a0, t2	! line 2064
	subi	sp, sp, 56	! line 2064
	sw	ra, 0(sp)	! line 2064
	jal	ra, min_caml_create_array	! line 2064
	lw	ra, 0(sp)	! line 2064
	addi	sp, sp, 56	! line 2064
	mv	t0, a0	! line 2064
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
	blt	t3, zero, bge_else.22931	! line 2111
	slli	t5, t3, 2	! line 999
	lw	t6, -28(sp)	! line 999
	add	t5, t6, t5	! line 999
	lw	t5, 0(t5)	! line 999
	lw	t6, 4(t5)	! line 1000-1010
	bne	t6, t4, beq_else.22933	! line 1003-1008
	mv	zero, t2	! line 1004
	mv	zero, t5	! line 1004
	sw	t0, -56(sp)	! line 1004
	sw	t3, -60(sp)	! line 1004
	mv	tmp, ra	! line 1004
	mv	a1, t5	! line 1004
	mv	a0, t2	! line 1004
	subi	sp, sp, 64	! line 1004
	sw	ra, 0(sp)	! line 1004
	jal	ra, setup_rect_table.2762	! line 1004
	lw	ra, 0(sp)	! line 1004
	addi	sp, sp, 64	! line 1004
	mv	t0, a0	! line 1004
	lw	t1, -60(sp)	! line 1004
	slli	t2, t1, 2	! line 1004
	lw	t3, -56(sp)	! line 1004
	add	t2, t3, t2	! line 1004
	sw	t0, 0(t2)	! line 1004
	jal	%zero, beq_cont.22934	! line 1003-1008
beq_else.22933:
	li	t4, 2	! line 1005
	bne	t6, t4, beq_else.22935	! line 1005-1008
	mv	zero, t2	! line 1006
	mv	zero, t5	! line 1006
	sw	t0, -56(sp)	! line 1006
	sw	t3, -60(sp)	! line 1006
	mv	tmp, ra	! line 1006
	mv	a1, t5	! line 1006
	mv	a0, t2	! line 1006
	subi	sp, sp, 64	! line 1006
	sw	ra, 0(sp)	! line 1006
	jal	ra, setup_surface_table.2765	! line 1006
	lw	ra, 0(sp)	! line 1006
	addi	sp, sp, 64	! line 1006
	mv	t0, a0	! line 1006
	lw	t1, -60(sp)	! line 1006
	slli	t2, t1, 2	! line 1006
	lw	t3, -56(sp)	! line 1006
	add	t2, t3, t2	! line 1006
	sw	t0, 0(t2)	! line 1006
	jal	%zero, beq_cont.22936	! line 1005-1008
beq_else.22935:
	mv	zero, t2	! line 1008
	mv	zero, t5	! line 1008
	sw	t0, -56(sp)	! line 1008
	sw	t3, -60(sp)	! line 1008
	mv	tmp, ra	! line 1008
	mv	a1, t5	! line 1008
	mv	a0, t2	! line 1008
	subi	sp, sp, 64	! line 1008
	sw	ra, 0(sp)	! line 1008
	jal	ra, setup_second_table.2768	! line 1008
	lw	ra, 0(sp)	! line 1008
	addi	sp, sp, 64	! line 1008
	mv	t0, a0	! line 1008
	lw	t1, -60(sp)	! line 1008
	slli	t2, t1, 2	! line 1008
	lw	t3, -56(sp)	! line 1008
	add	t2, t3, t2	! line 1008
	sw	t0, 0(t2)	! line 1008
beq_cont.22936:
beq_cont.22934:
	subi	t1, t1, 1	! line 1010
	lw	t0, -52(sp)	! line 1010
	mv	zero, t0	! line 1010
	mv	zero, t1	! line 1010
	lw	a6, -24(sp)	! line 1010
	mv	a1, t1	! line 1010
	mv	a0, t0	! line 1010
	subi	sp, sp, 64	! line 1010
	sw	ra, 0(sp)	! line 1010
	lw	tmp, 0(a6)	! line 1010
	jalr	ra, tmp, 0	! line 1010
	lw	ra, 0(sp)	! line 1010
	addi	sp, sp, 64	! line 1010
	jal	%zero, bge_cont.22932	! line 2111
bge_else.22931:
bge_cont.22932:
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
	lw	t3, 108(a6)	! line 0
	lw	t4, 104(a6)	! line 0
	lw	t5, 100(a6)	! line 0
	lw	t6, 96(a6)	! line 0
	lw	t7, 92(a6)	! line 0
	lw	a0, 88(a6)	! line 0
	lw	a1, 84(a6)	! line 0
	lw	a2, 80(a6)	! line 0
	lw	a3, 76(a6)	! line 0
	lw	a4, 72(a6)	! line 0
	lw	a5, 68(a6)	! line 0
	lw	s0, 64(a6)	! line 0
	lw	s1, 60(a6)	! line 0
	lw	s2, 56(a6)	! line 0
	lw	s3, 52(a6)	! line 0
	lw	s4, 48(a6)	! line 0
	lw	s5, 44(a6)	! line 0
	lw	s6, 40(a6)	! line 0
	lw	s7, 36(a6)	! line 0
	lw	s8, 32(a6)	! line 0
	lw	s9, 28(a6)	! line 0
	lw	s10, 24(a6)	! line 0
	sw	a2, -4(sp)	! line 0
	lw	a2, 20(a6)	! line 0
	sw	a0, -8(sp)	! line 0
	lw	a0, 16(a6)	! line 0
	sw	s2, -12(sp)	! line 0
	lw	s2, 12(a6)	! line 0
	sw	t6, -16(sp)	! line 0
	lw	t6, 8(a6)	! line 0
	lw	a6, 4(a6)	! line 0
	sw	t0, 0(a2)	! line 2167
	sw	t1, 4(a2)	! line 2168
	sw	t7, -20(sp)	! line 2169
	srli	t7, t0, 1	! line 2169
	sw	t7, 0(a0)	! line 2169
	srli	t1, t1, 1	! line 2170
	sw	t1, 4(a0)	! line 2170
	la	tmp, l.17587
	flw	f0, 0(tmp)	! line 2171
	itof	f1, t0	! line 2171
	finv	f1, f1	! line 2171
	fmul	f0, f0, f1	! line 2171
	fsw	f0, 0(a1)	! line 2171
	lw	t0, 0(a2)	! line 1994
	li	t1, 3	! line 1972
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1972
	mv	zero, t1	! line 1972
	mv	zero, f0	! line 1972
	sw	a0, -24(sp)	! line 1972
	sw	a1, -28(sp)	! line 1972
	sw	t4, -32(sp)	! line 1972
	sw	t5, -36(sp)	! line 1972
	sw	s6, -40(sp)	! line 1972
	sw	t3, -44(sp)	! line 1972
	sw	s7, -48(sp)	! line 1972
	sw	s9, -52(sp)	! line 1972
	sw	s10, -56(sp)	! line 1972
	sw	s8, -60(sp)	! line 1972
	sw	s4, -64(sp)	! line 1972
	sw	s2, -68(sp)	! line 1972
	sw	a6, -72(sp)	! line 1972
	sw	t6, -76(sp)	! line 1972
	sw	t2, -80(sp)	! line 1972
	sw	s3, -84(sp)	! line 1972
	sw	s1, -88(sp)	! line 1972
	sw	a4, -92(sp)	! line 1972
	sw	s5, -96(sp)	! line 1972
	sw	a5, -100(sp)	! line 1972
	sw	s0, -104(sp)	! line 1972
	sw	a3, -108(sp)	! line 1972
	sw	a2, -112(sp)	! line 1972
	sw	t0, -116(sp)	! line 1972
	mv	tmp, ra	! line 1972
	mv	a0, t1	! line 1972
	fmv	f8, f0	! line 1972
	subi	sp, sp, 120	! line 1972
	sw	ra, 0(sp)	! line 1972
	jal	ra, min_caml_create_float_array	! line 1972
	lw	ra, 0(sp)	! line 1972
	addi	sp, sp, 120	! line 1972
	mv	t0, a0	! line 1972
	li	t1, 3	! line 1960
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1960
	mv	zero, t1	! line 1960
	mv	zero, f0	! line 1960
	sw	t0, -120(sp)	! line 1960
	mv	tmp, ra	! line 1960
	mv	a0, t1	! line 1960
	fmv	f8, f0	! line 1960
	subi	sp, sp, 128	! line 1960
	sw	ra, 0(sp)	! line 1960
	jal	ra, min_caml_create_float_array	! line 1960
	lw	ra, 0(sp)	! line 1960
	addi	sp, sp, 128	! line 1960
	mv	t1, a0	! line 1960
	li	t0, 5	! line 1961
	mv	zero, t0	! line 1961
	mv	zero, t1	! line 1961
	mv	tmp, ra	! line 1961
	mv	a1, t1	! line 1961
	mv	a0, t0	! line 1961
	subi	sp, sp, 128	! line 1961
	sw	ra, 0(sp)	! line 1961
	jal	ra, min_caml_create_array	! line 1961
	lw	ra, 0(sp)	! line 1961
	addi	sp, sp, 128	! line 1961
	mv	t0, a0	! line 1961
	li	t1, 3	! line 1962
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1962
	mv	zero, t1	! line 1962
	mv	zero, f0	! line 1962
	sw	t0, -124(sp)	! line 1962
	mv	tmp, ra	! line 1962
	mv	a0, t1	! line 1962
	fmv	f8, f0	! line 1962
	subi	sp, sp, 128	! line 1962
	sw	ra, 0(sp)	! line 1962
	jal	ra, min_caml_create_float_array	! line 1962
	lw	ra, 0(sp)	! line 1962
	addi	sp, sp, 128	! line 1962
	mv	t0, a0	! line 1962
	lw	t1, -124(sp)	! line 1962
	sw	t0, 4(t1)	! line 1962
	li	t0, 3	! line 1963
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1963
	mv	zero, t0	! line 1963
	mv	zero, f0	! line 1963
	mv	tmp, ra	! line 1963
	mv	a0, t0	! line 1963
	fmv	f8, f0	! line 1963
	subi	sp, sp, 128	! line 1963
	sw	ra, 0(sp)	! line 1963
	jal	ra, min_caml_create_float_array	! line 1963
	lw	ra, 0(sp)	! line 1963
	addi	sp, sp, 128	! line 1963
	mv	t0, a0	! line 1963
	lw	t1, -124(sp)	! line 1963
	sw	t0, 8(t1)	! line 1963
	li	t0, 3	! line 1964
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1964
	mv	zero, t0	! line 1964
	mv	zero, f0	! line 1964
	mv	tmp, ra	! line 1964
	mv	a0, t0	! line 1964
	fmv	f8, f0	! line 1964
	subi	sp, sp, 128	! line 1964
	sw	ra, 0(sp)	! line 1964
	jal	ra, min_caml_create_float_array	! line 1964
	lw	ra, 0(sp)	! line 1964
	addi	sp, sp, 128	! line 1964
	mv	t0, a0	! line 1964
	lw	t1, -124(sp)	! line 1964
	sw	t0, 12(t1)	! line 1964
	li	t0, 3	! line 1965
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1965
	mv	zero, t0	! line 1965
	mv	zero, f0	! line 1965
	mv	tmp, ra	! line 1965
	mv	a0, t0	! line 1965
	fmv	f8, f0	! line 1965
	subi	sp, sp, 128	! line 1965
	sw	ra, 0(sp)	! line 1965
	jal	ra, min_caml_create_float_array	! line 1965
	lw	ra, 0(sp)	! line 1965
	addi	sp, sp, 128	! line 1965
	mv	t0, a0	! line 1965
	lw	t1, -124(sp)	! line 1965
	sw	t0, 16(t1)	! line 1965
	li	t0, 5	! line 1974
	mv	zero, t0	! line 1974
	mv	tmp, ra	! line 1974
	mv	a1, zero	! line 1974
	mv	a0, t0	! line 1974
	subi	sp, sp, 128	! line 1974
	sw	ra, 0(sp)	! line 1974
	jal	ra, min_caml_create_array	! line 1974
	lw	ra, 0(sp)	! line 1974
	addi	sp, sp, 128	! line 1974
	mv	t0, a0	! line 1974
	li	t1, 5	! line 1975
	mv	zero, t1	! line 1975
	sw	t0, -128(sp)	! line 1975
	mv	tmp, ra	! line 1975
	mv	a1, zero	! line 1975
	mv	a0, t1	! line 1975
	subi	sp, sp, 136	! line 1975
	sw	ra, 0(sp)	! line 1975
	jal	ra, min_caml_create_array	! line 1975
	lw	ra, 0(sp)	! line 1975
	addi	sp, sp, 136	! line 1975
	mv	t0, a0	! line 1975
	li	t1, 3	! line 1960
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1960
	mv	zero, t1	! line 1960
	mv	zero, f0	! line 1960
	sw	t0, -132(sp)	! line 1960
	mv	tmp, ra	! line 1960
	mv	a0, t1	! line 1960
	fmv	f8, f0	! line 1960
	subi	sp, sp, 136	! line 1960
	sw	ra, 0(sp)	! line 1960
	jal	ra, min_caml_create_float_array	! line 1960
	lw	ra, 0(sp)	! line 1960
	addi	sp, sp, 136	! line 1960
	mv	t1, a0	! line 1960
	li	t0, 5	! line 1961
	mv	zero, t0	! line 1961
	mv	zero, t1	! line 1961
	mv	tmp, ra	! line 1961
	mv	a1, t1	! line 1961
	mv	a0, t0	! line 1961
	subi	sp, sp, 136	! line 1961
	sw	ra, 0(sp)	! line 1961
	jal	ra, min_caml_create_array	! line 1961
	lw	ra, 0(sp)	! line 1961
	addi	sp, sp, 136	! line 1961
	mv	t0, a0	! line 1961
	li	t1, 3	! line 1962
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1962
	mv	zero, t1	! line 1962
	mv	zero, f0	! line 1962
	sw	t0, -136(sp)	! line 1962
	mv	tmp, ra	! line 1962
	mv	a0, t1	! line 1962
	fmv	f8, f0	! line 1962
	subi	sp, sp, 144	! line 1962
	sw	ra, 0(sp)	! line 1962
	jal	ra, min_caml_create_float_array	! line 1962
	lw	ra, 0(sp)	! line 1962
	addi	sp, sp, 144	! line 1962
	mv	t0, a0	! line 1962
	lw	t1, -136(sp)	! line 1962
	sw	t0, 4(t1)	! line 1962
	li	t0, 3	! line 1963
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1963
	mv	zero, t0	! line 1963
	mv	zero, f0	! line 1963
	mv	tmp, ra	! line 1963
	mv	a0, t0	! line 1963
	fmv	f8, f0	! line 1963
	subi	sp, sp, 144	! line 1963
	sw	ra, 0(sp)	! line 1963
	jal	ra, min_caml_create_float_array	! line 1963
	lw	ra, 0(sp)	! line 1963
	addi	sp, sp, 144	! line 1963
	mv	t0, a0	! line 1963
	lw	t1, -136(sp)	! line 1963
	sw	t0, 8(t1)	! line 1963
	li	t0, 3	! line 1964
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1964
	mv	zero, t0	! line 1964
	mv	zero, f0	! line 1964
	mv	tmp, ra	! line 1964
	mv	a0, t0	! line 1964
	fmv	f8, f0	! line 1964
	subi	sp, sp, 144	! line 1964
	sw	ra, 0(sp)	! line 1964
	jal	ra, min_caml_create_float_array	! line 1964
	lw	ra, 0(sp)	! line 1964
	addi	sp, sp, 144	! line 1964
	mv	t0, a0	! line 1964
	lw	t1, -136(sp)	! line 1964
	sw	t0, 12(t1)	! line 1964
	li	t0, 3	! line 1965
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1965
	mv	zero, t0	! line 1965
	mv	zero, f0	! line 1965
	mv	tmp, ra	! line 1965
	mv	a0, t0	! line 1965
	fmv	f8, f0	! line 1965
	subi	sp, sp, 144	! line 1965
	sw	ra, 0(sp)	! line 1965
	jal	ra, min_caml_create_float_array	! line 1965
	lw	ra, 0(sp)	! line 1965
	addi	sp, sp, 144	! line 1965
	mv	t0, a0	! line 1965
	lw	t1, -136(sp)	! line 1965
	sw	t0, 16(t1)	! line 1965
	li	t0, 3	! line 1960
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1960
	mv	zero, t0	! line 1960
	mv	zero, f0	! line 1960
	mv	tmp, ra	! line 1960
	mv	a0, t0	! line 1960
	fmv	f8, f0	! line 1960
	subi	sp, sp, 144	! line 1960
	sw	ra, 0(sp)	! line 1960
	jal	ra, min_caml_create_float_array	! line 1960
	lw	ra, 0(sp)	! line 1960
	addi	sp, sp, 144	! line 1960
	mv	t1, a0	! line 1960
	li	t0, 5	! line 1961
	mv	zero, t0	! line 1961
	mv	zero, t1	! line 1961
	mv	tmp, ra	! line 1961
	mv	a1, t1	! line 1961
	mv	a0, t0	! line 1961
	subi	sp, sp, 144	! line 1961
	sw	ra, 0(sp)	! line 1961
	jal	ra, min_caml_create_array	! line 1961
	lw	ra, 0(sp)	! line 1961
	addi	sp, sp, 144	! line 1961
	mv	t0, a0	! line 1961
	li	t1, 3	! line 1962
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1962
	mv	zero, t1	! line 1962
	mv	zero, f0	! line 1962
	sw	t0, -140(sp)	! line 1962
	mv	tmp, ra	! line 1962
	mv	a0, t1	! line 1962
	fmv	f8, f0	! line 1962
	subi	sp, sp, 144	! line 1962
	sw	ra, 0(sp)	! line 1962
	jal	ra, min_caml_create_float_array	! line 1962
	lw	ra, 0(sp)	! line 1962
	addi	sp, sp, 144	! line 1962
	mv	t0, a0	! line 1962
	lw	t1, -140(sp)	! line 1962
	sw	t0, 4(t1)	! line 1962
	li	t0, 3	! line 1963
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1963
	mv	zero, t0	! line 1963
	mv	zero, f0	! line 1963
	mv	tmp, ra	! line 1963
	mv	a0, t0	! line 1963
	fmv	f8, f0	! line 1963
	subi	sp, sp, 144	! line 1963
	sw	ra, 0(sp)	! line 1963
	jal	ra, min_caml_create_float_array	! line 1963
	lw	ra, 0(sp)	! line 1963
	addi	sp, sp, 144	! line 1963
	mv	t0, a0	! line 1963
	lw	t1, -140(sp)	! line 1963
	sw	t0, 8(t1)	! line 1963
	li	t0, 3	! line 1964
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1964
	mv	zero, t0	! line 1964
	mv	zero, f0	! line 1964
	mv	tmp, ra	! line 1964
	mv	a0, t0	! line 1964
	fmv	f8, f0	! line 1964
	subi	sp, sp, 144	! line 1964
	sw	ra, 0(sp)	! line 1964
	jal	ra, min_caml_create_float_array	! line 1964
	lw	ra, 0(sp)	! line 1964
	addi	sp, sp, 144	! line 1964
	mv	t0, a0	! line 1964
	lw	t1, -140(sp)	! line 1964
	sw	t0, 12(t1)	! line 1964
	li	t0, 3	! line 1965
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1965
	mv	zero, t0	! line 1965
	mv	zero, f0	! line 1965
	mv	tmp, ra	! line 1965
	mv	a0, t0	! line 1965
	fmv	f8, f0	! line 1965
	subi	sp, sp, 144	! line 1965
	sw	ra, 0(sp)	! line 1965
	jal	ra, min_caml_create_float_array	! line 1965
	lw	ra, 0(sp)	! line 1965
	addi	sp, sp, 144	! line 1965
	mv	t0, a0	! line 1965
	lw	t1, -140(sp)	! line 1965
	sw	t0, 16(t1)	! line 1965
	li	t0, 1	! line 1978
	mv	zero, t0	! line 1978
	mv	tmp, ra	! line 1978
	mv	a1, zero	! line 1978
	mv	a0, t0	! line 1978
	subi	sp, sp, 144	! line 1978
	sw	ra, 0(sp)	! line 1978
	jal	ra, min_caml_create_array	! line 1978
	lw	ra, 0(sp)	! line 1978
	addi	sp, sp, 144	! line 1978
	mv	t0, a0	! line 1978
	li	t1, 3	! line 1960
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1960
	mv	zero, t1	! line 1960
	mv	zero, f0	! line 1960
	sw	t0, -144(sp)	! line 1960
	mv	tmp, ra	! line 1960
	mv	a0, t1	! line 1960
	fmv	f8, f0	! line 1960
	subi	sp, sp, 152	! line 1960
	sw	ra, 0(sp)	! line 1960
	jal	ra, min_caml_create_float_array	! line 1960
	lw	ra, 0(sp)	! line 1960
	addi	sp, sp, 152	! line 1960
	mv	t1, a0	! line 1960
	li	t0, 5	! line 1961
	mv	zero, t0	! line 1961
	mv	zero, t1	! line 1961
	mv	tmp, ra	! line 1961
	mv	a1, t1	! line 1961
	mv	a0, t0	! line 1961
	subi	sp, sp, 152	! line 1961
	sw	ra, 0(sp)	! line 1961
	jal	ra, min_caml_create_array	! line 1961
	lw	ra, 0(sp)	! line 1961
	addi	sp, sp, 152	! line 1961
	mv	t0, a0	! line 1961
	li	t1, 3	! line 1962
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1962
	mv	zero, t1	! line 1962
	mv	zero, f0	! line 1962
	sw	t0, -148(sp)	! line 1962
	mv	tmp, ra	! line 1962
	mv	a0, t1	! line 1962
	fmv	f8, f0	! line 1962
	subi	sp, sp, 152	! line 1962
	sw	ra, 0(sp)	! line 1962
	jal	ra, min_caml_create_float_array	! line 1962
	lw	ra, 0(sp)	! line 1962
	addi	sp, sp, 152	! line 1962
	mv	t0, a0	! line 1962
	lw	t1, -148(sp)	! line 1962
	sw	t0, 4(t1)	! line 1962
	li	t0, 3	! line 1963
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1963
	mv	zero, t0	! line 1963
	mv	zero, f0	! line 1963
	mv	tmp, ra	! line 1963
	mv	a0, t0	! line 1963
	fmv	f8, f0	! line 1963
	subi	sp, sp, 152	! line 1963
	sw	ra, 0(sp)	! line 1963
	jal	ra, min_caml_create_float_array	! line 1963
	lw	ra, 0(sp)	! line 1963
	addi	sp, sp, 152	! line 1963
	mv	t0, a0	! line 1963
	lw	t1, -148(sp)	! line 1963
	sw	t0, 8(t1)	! line 1963
	li	t0, 3	! line 1964
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1964
	mv	zero, t0	! line 1964
	mv	zero, f0	! line 1964
	mv	tmp, ra	! line 1964
	mv	a0, t0	! line 1964
	fmv	f8, f0	! line 1964
	subi	sp, sp, 152	! line 1964
	sw	ra, 0(sp)	! line 1964
	jal	ra, min_caml_create_float_array	! line 1964
	lw	ra, 0(sp)	! line 1964
	addi	sp, sp, 152	! line 1964
	mv	t0, a0	! line 1964
	lw	t1, -148(sp)	! line 1964
	sw	t0, 12(t1)	! line 1964
	li	t0, 3	! line 1965
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1965
	mv	zero, t0	! line 1965
	mv	zero, f0	! line 1965
	mv	tmp, ra	! line 1965
	mv	a0, t0	! line 1965
	fmv	f8, f0	! line 1965
	subi	sp, sp, 152	! line 1965
	sw	ra, 0(sp)	! line 1965
	jal	ra, min_caml_create_float_array	! line 1965
	lw	ra, 0(sp)	! line 1965
	addi	sp, sp, 152	! line 1965
	mv	t0, a0	! line 1965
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
	mv	zero, t0	! line 1994
	mv	zero, t1	! line 1994
	mv	tmp, ra	! line 1994
	mv	a1, t1	! line 1994
	mv	a0, t0	! line 1994
	subi	sp, sp, 152	! line 1994
	sw	ra, 0(sp)	! line 1994
	jal	ra, min_caml_create_array	! line 1994
	lw	ra, 0(sp)	! line 1994
	addi	sp, sp, 152	! line 1994
	mv	t0, a0	! line 1994
	lw	t1, -112(sp)	! line 1995
	lw	t2, 0(t1)	! line 1995
	subi	t2, t2, 2	! line 1995
	mv	zero, t0	! line 2172
	mv	zero, t2	! line 2172
	mv	tmp, ra	! line 2172
	mv	a1, t2	! line 2172
	mv	a0, t0	! line 2172
	subi	sp, sp, 152	! line 2172
	sw	ra, 0(sp)	! line 2172
	jal	ra, init_line_elements.2959	! line 2172
	lw	ra, 0(sp)	! line 2172
	addi	sp, sp, 152	! line 2172
	mv	t0, a0	! line 2172
	lw	t1, -112(sp)	! line 1994
	lw	t2, 0(t1)	! line 1994
	li	t3, 3	! line 1972
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1972
	mv	zero, t3	! line 1972
	mv	zero, f0	! line 1972
	sw	t0, -152(sp)	! line 1972
	sw	t2, -156(sp)	! line 1972
	mv	tmp, ra	! line 1972
	mv	a0, t3	! line 1972
	fmv	f8, f0	! line 1972
	subi	sp, sp, 160	! line 1972
	sw	ra, 0(sp)	! line 1972
	jal	ra, min_caml_create_float_array	! line 1972
	lw	ra, 0(sp)	! line 1972
	addi	sp, sp, 160	! line 1972
	mv	t0, a0	! line 1972
	li	t1, 3	! line 1960
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1960
	mv	zero, t1	! line 1960
	mv	zero, f0	! line 1960
	sw	t0, -160(sp)	! line 1960
	mv	tmp, ra	! line 1960
	mv	a0, t1	! line 1960
	fmv	f8, f0	! line 1960
	subi	sp, sp, 168	! line 1960
	sw	ra, 0(sp)	! line 1960
	jal	ra, min_caml_create_float_array	! line 1960
	lw	ra, 0(sp)	! line 1960
	addi	sp, sp, 168	! line 1960
	mv	t1, a0	! line 1960
	li	t0, 5	! line 1961
	mv	zero, t0	! line 1961
	mv	zero, t1	! line 1961
	mv	tmp, ra	! line 1961
	mv	a1, t1	! line 1961
	mv	a0, t0	! line 1961
	subi	sp, sp, 168	! line 1961
	sw	ra, 0(sp)	! line 1961
	jal	ra, min_caml_create_array	! line 1961
	lw	ra, 0(sp)	! line 1961
	addi	sp, sp, 168	! line 1961
	mv	t0, a0	! line 1961
	li	t1, 3	! line 1962
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1962
	mv	zero, t1	! line 1962
	mv	zero, f0	! line 1962
	sw	t0, -164(sp)	! line 1962
	mv	tmp, ra	! line 1962
	mv	a0, t1	! line 1962
	fmv	f8, f0	! line 1962
	subi	sp, sp, 168	! line 1962
	sw	ra, 0(sp)	! line 1962
	jal	ra, min_caml_create_float_array	! line 1962
	lw	ra, 0(sp)	! line 1962
	addi	sp, sp, 168	! line 1962
	mv	t0, a0	! line 1962
	lw	t1, -164(sp)	! line 1962
	sw	t0, 4(t1)	! line 1962
	li	t0, 3	! line 1963
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1963
	mv	zero, t0	! line 1963
	mv	zero, f0	! line 1963
	mv	tmp, ra	! line 1963
	mv	a0, t0	! line 1963
	fmv	f8, f0	! line 1963
	subi	sp, sp, 168	! line 1963
	sw	ra, 0(sp)	! line 1963
	jal	ra, min_caml_create_float_array	! line 1963
	lw	ra, 0(sp)	! line 1963
	addi	sp, sp, 168	! line 1963
	mv	t0, a0	! line 1963
	lw	t1, -164(sp)	! line 1963
	sw	t0, 8(t1)	! line 1963
	li	t0, 3	! line 1964
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1964
	mv	zero, t0	! line 1964
	mv	zero, f0	! line 1964
	mv	tmp, ra	! line 1964
	mv	a0, t0	! line 1964
	fmv	f8, f0	! line 1964
	subi	sp, sp, 168	! line 1964
	sw	ra, 0(sp)	! line 1964
	jal	ra, min_caml_create_float_array	! line 1964
	lw	ra, 0(sp)	! line 1964
	addi	sp, sp, 168	! line 1964
	mv	t0, a0	! line 1964
	lw	t1, -164(sp)	! line 1964
	sw	t0, 12(t1)	! line 1964
	li	t0, 3	! line 1965
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1965
	mv	zero, t0	! line 1965
	mv	zero, f0	! line 1965
	mv	tmp, ra	! line 1965
	mv	a0, t0	! line 1965
	fmv	f8, f0	! line 1965
	subi	sp, sp, 168	! line 1965
	sw	ra, 0(sp)	! line 1965
	jal	ra, min_caml_create_float_array	! line 1965
	lw	ra, 0(sp)	! line 1965
	addi	sp, sp, 168	! line 1965
	mv	t0, a0	! line 1965
	lw	t1, -164(sp)	! line 1965
	sw	t0, 16(t1)	! line 1965
	li	t0, 5	! line 1974
	mv	zero, t0	! line 1974
	mv	tmp, ra	! line 1974
	mv	a1, zero	! line 1974
	mv	a0, t0	! line 1974
	subi	sp, sp, 168	! line 1974
	sw	ra, 0(sp)	! line 1974
	jal	ra, min_caml_create_array	! line 1974
	lw	ra, 0(sp)	! line 1974
	addi	sp, sp, 168	! line 1974
	mv	t0, a0	! line 1974
	li	t1, 5	! line 1975
	mv	zero, t1	! line 1975
	sw	t0, -168(sp)	! line 1975
	mv	tmp, ra	! line 1975
	mv	a1, zero	! line 1975
	mv	a0, t1	! line 1975
	subi	sp, sp, 176	! line 1975
	sw	ra, 0(sp)	! line 1975
	jal	ra, min_caml_create_array	! line 1975
	lw	ra, 0(sp)	! line 1975
	addi	sp, sp, 176	! line 1975
	mv	t0, a0	! line 1975
	li	t1, 3	! line 1960
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1960
	mv	zero, t1	! line 1960
	mv	zero, f0	! line 1960
	sw	t0, -172(sp)	! line 1960
	mv	tmp, ra	! line 1960
	mv	a0, t1	! line 1960
	fmv	f8, f0	! line 1960
	subi	sp, sp, 176	! line 1960
	sw	ra, 0(sp)	! line 1960
	jal	ra, min_caml_create_float_array	! line 1960
	lw	ra, 0(sp)	! line 1960
	addi	sp, sp, 176	! line 1960
	mv	t1, a0	! line 1960
	li	t0, 5	! line 1961
	mv	zero, t0	! line 1961
	mv	zero, t1	! line 1961
	mv	tmp, ra	! line 1961
	mv	a1, t1	! line 1961
	mv	a0, t0	! line 1961
	subi	sp, sp, 176	! line 1961
	sw	ra, 0(sp)	! line 1961
	jal	ra, min_caml_create_array	! line 1961
	lw	ra, 0(sp)	! line 1961
	addi	sp, sp, 176	! line 1961
	mv	t0, a0	! line 1961
	li	t1, 3	! line 1962
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1962
	mv	zero, t1	! line 1962
	mv	zero, f0	! line 1962
	sw	t0, -176(sp)	! line 1962
	mv	tmp, ra	! line 1962
	mv	a0, t1	! line 1962
	fmv	f8, f0	! line 1962
	subi	sp, sp, 184	! line 1962
	sw	ra, 0(sp)	! line 1962
	jal	ra, min_caml_create_float_array	! line 1962
	lw	ra, 0(sp)	! line 1962
	addi	sp, sp, 184	! line 1962
	mv	t0, a0	! line 1962
	lw	t1, -176(sp)	! line 1962
	sw	t0, 4(t1)	! line 1962
	li	t0, 3	! line 1963
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1963
	mv	zero, t0	! line 1963
	mv	zero, f0	! line 1963
	mv	tmp, ra	! line 1963
	mv	a0, t0	! line 1963
	fmv	f8, f0	! line 1963
	subi	sp, sp, 184	! line 1963
	sw	ra, 0(sp)	! line 1963
	jal	ra, min_caml_create_float_array	! line 1963
	lw	ra, 0(sp)	! line 1963
	addi	sp, sp, 184	! line 1963
	mv	t0, a0	! line 1963
	lw	t1, -176(sp)	! line 1963
	sw	t0, 8(t1)	! line 1963
	li	t0, 3	! line 1964
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1964
	mv	zero, t0	! line 1964
	mv	zero, f0	! line 1964
	mv	tmp, ra	! line 1964
	mv	a0, t0	! line 1964
	fmv	f8, f0	! line 1964
	subi	sp, sp, 184	! line 1964
	sw	ra, 0(sp)	! line 1964
	jal	ra, min_caml_create_float_array	! line 1964
	lw	ra, 0(sp)	! line 1964
	addi	sp, sp, 184	! line 1964
	mv	t0, a0	! line 1964
	lw	t1, -176(sp)	! line 1964
	sw	t0, 12(t1)	! line 1964
	li	t0, 3	! line 1965
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1965
	mv	zero, t0	! line 1965
	mv	zero, f0	! line 1965
	mv	tmp, ra	! line 1965
	mv	a0, t0	! line 1965
	fmv	f8, f0	! line 1965
	subi	sp, sp, 184	! line 1965
	sw	ra, 0(sp)	! line 1965
	jal	ra, min_caml_create_float_array	! line 1965
	lw	ra, 0(sp)	! line 1965
	addi	sp, sp, 184	! line 1965
	mv	t0, a0	! line 1965
	lw	t1, -176(sp)	! line 1965
	sw	t0, 16(t1)	! line 1965
	li	t0, 3	! line 1960
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1960
	mv	zero, t0	! line 1960
	mv	zero, f0	! line 1960
	mv	tmp, ra	! line 1960
	mv	a0, t0	! line 1960
	fmv	f8, f0	! line 1960
	subi	sp, sp, 184	! line 1960
	sw	ra, 0(sp)	! line 1960
	jal	ra, min_caml_create_float_array	! line 1960
	lw	ra, 0(sp)	! line 1960
	addi	sp, sp, 184	! line 1960
	mv	t1, a0	! line 1960
	li	t0, 5	! line 1961
	mv	zero, t0	! line 1961
	mv	zero, t1	! line 1961
	mv	tmp, ra	! line 1961
	mv	a1, t1	! line 1961
	mv	a0, t0	! line 1961
	subi	sp, sp, 184	! line 1961
	sw	ra, 0(sp)	! line 1961
	jal	ra, min_caml_create_array	! line 1961
	lw	ra, 0(sp)	! line 1961
	addi	sp, sp, 184	! line 1961
	mv	t0, a0	! line 1961
	li	t1, 3	! line 1962
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1962
	mv	zero, t1	! line 1962
	mv	zero, f0	! line 1962
	sw	t0, -180(sp)	! line 1962
	mv	tmp, ra	! line 1962
	mv	a0, t1	! line 1962
	fmv	f8, f0	! line 1962
	subi	sp, sp, 184	! line 1962
	sw	ra, 0(sp)	! line 1962
	jal	ra, min_caml_create_float_array	! line 1962
	lw	ra, 0(sp)	! line 1962
	addi	sp, sp, 184	! line 1962
	mv	t0, a0	! line 1962
	lw	t1, -180(sp)	! line 1962
	sw	t0, 4(t1)	! line 1962
	li	t0, 3	! line 1963
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1963
	mv	zero, t0	! line 1963
	mv	zero, f0	! line 1963
	mv	tmp, ra	! line 1963
	mv	a0, t0	! line 1963
	fmv	f8, f0	! line 1963
	subi	sp, sp, 184	! line 1963
	sw	ra, 0(sp)	! line 1963
	jal	ra, min_caml_create_float_array	! line 1963
	lw	ra, 0(sp)	! line 1963
	addi	sp, sp, 184	! line 1963
	mv	t0, a0	! line 1963
	lw	t1, -180(sp)	! line 1963
	sw	t0, 8(t1)	! line 1963
	li	t0, 3	! line 1964
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1964
	mv	zero, t0	! line 1964
	mv	zero, f0	! line 1964
	mv	tmp, ra	! line 1964
	mv	a0, t0	! line 1964
	fmv	f8, f0	! line 1964
	subi	sp, sp, 184	! line 1964
	sw	ra, 0(sp)	! line 1964
	jal	ra, min_caml_create_float_array	! line 1964
	lw	ra, 0(sp)	! line 1964
	addi	sp, sp, 184	! line 1964
	mv	t0, a0	! line 1964
	lw	t1, -180(sp)	! line 1964
	sw	t0, 12(t1)	! line 1964
	li	t0, 3	! line 1965
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1965
	mv	zero, t0	! line 1965
	mv	zero, f0	! line 1965
	mv	tmp, ra	! line 1965
	mv	a0, t0	! line 1965
	fmv	f8, f0	! line 1965
	subi	sp, sp, 184	! line 1965
	sw	ra, 0(sp)	! line 1965
	jal	ra, min_caml_create_float_array	! line 1965
	lw	ra, 0(sp)	! line 1965
	addi	sp, sp, 184	! line 1965
	mv	t0, a0	! line 1965
	lw	t1, -180(sp)	! line 1965
	sw	t0, 16(t1)	! line 1965
	li	t0, 1	! line 1978
	mv	zero, t0	! line 1978
	mv	tmp, ra	! line 1978
	mv	a1, zero	! line 1978
	mv	a0, t0	! line 1978
	subi	sp, sp, 184	! line 1978
	sw	ra, 0(sp)	! line 1978
	jal	ra, min_caml_create_array	! line 1978
	lw	ra, 0(sp)	! line 1978
	addi	sp, sp, 184	! line 1978
	mv	t0, a0	! line 1978
	li	t1, 3	! line 1960
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1960
	mv	zero, t1	! line 1960
	mv	zero, f0	! line 1960
	sw	t0, -184(sp)	! line 1960
	mv	tmp, ra	! line 1960
	mv	a0, t1	! line 1960
	fmv	f8, f0	! line 1960
	subi	sp, sp, 192	! line 1960
	sw	ra, 0(sp)	! line 1960
	jal	ra, min_caml_create_float_array	! line 1960
	lw	ra, 0(sp)	! line 1960
	addi	sp, sp, 192	! line 1960
	mv	t1, a0	! line 1960
	li	t0, 5	! line 1961
	mv	zero, t0	! line 1961
	mv	zero, t1	! line 1961
	mv	tmp, ra	! line 1961
	mv	a1, t1	! line 1961
	mv	a0, t0	! line 1961
	subi	sp, sp, 192	! line 1961
	sw	ra, 0(sp)	! line 1961
	jal	ra, min_caml_create_array	! line 1961
	lw	ra, 0(sp)	! line 1961
	addi	sp, sp, 192	! line 1961
	mv	t0, a0	! line 1961
	li	t1, 3	! line 1962
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1962
	mv	zero, t1	! line 1962
	mv	zero, f0	! line 1962
	sw	t0, -188(sp)	! line 1962
	mv	tmp, ra	! line 1962
	mv	a0, t1	! line 1962
	fmv	f8, f0	! line 1962
	subi	sp, sp, 192	! line 1962
	sw	ra, 0(sp)	! line 1962
	jal	ra, min_caml_create_float_array	! line 1962
	lw	ra, 0(sp)	! line 1962
	addi	sp, sp, 192	! line 1962
	mv	t0, a0	! line 1962
	lw	t1, -188(sp)	! line 1962
	sw	t0, 4(t1)	! line 1962
	li	t0, 3	! line 1963
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1963
	mv	zero, t0	! line 1963
	mv	zero, f0	! line 1963
	mv	tmp, ra	! line 1963
	mv	a0, t0	! line 1963
	fmv	f8, f0	! line 1963
	subi	sp, sp, 192	! line 1963
	sw	ra, 0(sp)	! line 1963
	jal	ra, min_caml_create_float_array	! line 1963
	lw	ra, 0(sp)	! line 1963
	addi	sp, sp, 192	! line 1963
	mv	t0, a0	! line 1963
	lw	t1, -188(sp)	! line 1963
	sw	t0, 8(t1)	! line 1963
	li	t0, 3	! line 1964
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1964
	mv	zero, t0	! line 1964
	mv	zero, f0	! line 1964
	mv	tmp, ra	! line 1964
	mv	a0, t0	! line 1964
	fmv	f8, f0	! line 1964
	subi	sp, sp, 192	! line 1964
	sw	ra, 0(sp)	! line 1964
	jal	ra, min_caml_create_float_array	! line 1964
	lw	ra, 0(sp)	! line 1964
	addi	sp, sp, 192	! line 1964
	mv	t0, a0	! line 1964
	lw	t1, -188(sp)	! line 1964
	sw	t0, 12(t1)	! line 1964
	li	t0, 3	! line 1965
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1965
	mv	zero, t0	! line 1965
	mv	zero, f0	! line 1965
	mv	tmp, ra	! line 1965
	mv	a0, t0	! line 1965
	fmv	f8, f0	! line 1965
	subi	sp, sp, 192	! line 1965
	sw	ra, 0(sp)	! line 1965
	jal	ra, min_caml_create_float_array	! line 1965
	lw	ra, 0(sp)	! line 1965
	addi	sp, sp, 192	! line 1965
	mv	t0, a0	! line 1965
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
	mv	zero, t0	! line 1994
	mv	zero, t1	! line 1994
	mv	tmp, ra	! line 1994
	mv	a1, t1	! line 1994
	mv	a0, t0	! line 1994
	subi	sp, sp, 192	! line 1994
	sw	ra, 0(sp)	! line 1994
	jal	ra, min_caml_create_array	! line 1994
	lw	ra, 0(sp)	! line 1994
	addi	sp, sp, 192	! line 1994
	mv	t0, a0	! line 1994
	lw	t1, -112(sp)	! line 1995
	lw	t2, 0(t1)	! line 1995
	subi	t2, t2, 2	! line 1995
	mv	zero, t0	! line 2173
	mv	zero, t2	! line 2173
	mv	tmp, ra	! line 2173
	mv	a1, t2	! line 2173
	mv	a0, t0	! line 2173
	subi	sp, sp, 192	! line 2173
	sw	ra, 0(sp)	! line 2173
	jal	ra, init_line_elements.2959	! line 2173
	lw	ra, 0(sp)	! line 2173
	addi	sp, sp, 192	! line 2173
	mv	t0, a0	! line 2173
	lw	t1, -112(sp)	! line 1994
	lw	t2, 0(t1)	! line 1994
	li	t3, 3	! line 1972
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1972
	mv	zero, t3	! line 1972
	mv	zero, f0	! line 1972
	sw	t0, -192(sp)	! line 1972
	sw	t2, -196(sp)	! line 1972
	mv	tmp, ra	! line 1972
	mv	a0, t3	! line 1972
	fmv	f8, f0	! line 1972
	subi	sp, sp, 200	! line 1972
	sw	ra, 0(sp)	! line 1972
	jal	ra, min_caml_create_float_array	! line 1972
	lw	ra, 0(sp)	! line 1972
	addi	sp, sp, 200	! line 1972
	mv	t0, a0	! line 1972
	li	t1, 3	! line 1960
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1960
	mv	zero, t1	! line 1960
	mv	zero, f0	! line 1960
	sw	t0, -200(sp)	! line 1960
	mv	tmp, ra	! line 1960
	mv	a0, t1	! line 1960
	fmv	f8, f0	! line 1960
	subi	sp, sp, 208	! line 1960
	sw	ra, 0(sp)	! line 1960
	jal	ra, min_caml_create_float_array	! line 1960
	lw	ra, 0(sp)	! line 1960
	addi	sp, sp, 208	! line 1960
	mv	t1, a0	! line 1960
	li	t0, 5	! line 1961
	mv	zero, t0	! line 1961
	mv	zero, t1	! line 1961
	mv	tmp, ra	! line 1961
	mv	a1, t1	! line 1961
	mv	a0, t0	! line 1961
	subi	sp, sp, 208	! line 1961
	sw	ra, 0(sp)	! line 1961
	jal	ra, min_caml_create_array	! line 1961
	lw	ra, 0(sp)	! line 1961
	addi	sp, sp, 208	! line 1961
	mv	t0, a0	! line 1961
	li	t1, 3	! line 1962
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1962
	mv	zero, t1	! line 1962
	mv	zero, f0	! line 1962
	sw	t0, -204(sp)	! line 1962
	mv	tmp, ra	! line 1962
	mv	a0, t1	! line 1962
	fmv	f8, f0	! line 1962
	subi	sp, sp, 208	! line 1962
	sw	ra, 0(sp)	! line 1962
	jal	ra, min_caml_create_float_array	! line 1962
	lw	ra, 0(sp)	! line 1962
	addi	sp, sp, 208	! line 1962
	mv	t0, a0	! line 1962
	lw	t1, -204(sp)	! line 1962
	sw	t0, 4(t1)	! line 1962
	li	t0, 3	! line 1963
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1963
	mv	zero, t0	! line 1963
	mv	zero, f0	! line 1963
	mv	tmp, ra	! line 1963
	mv	a0, t0	! line 1963
	fmv	f8, f0	! line 1963
	subi	sp, sp, 208	! line 1963
	sw	ra, 0(sp)	! line 1963
	jal	ra, min_caml_create_float_array	! line 1963
	lw	ra, 0(sp)	! line 1963
	addi	sp, sp, 208	! line 1963
	mv	t0, a0	! line 1963
	lw	t1, -204(sp)	! line 1963
	sw	t0, 8(t1)	! line 1963
	li	t0, 3	! line 1964
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1964
	mv	zero, t0	! line 1964
	mv	zero, f0	! line 1964
	mv	tmp, ra	! line 1964
	mv	a0, t0	! line 1964
	fmv	f8, f0	! line 1964
	subi	sp, sp, 208	! line 1964
	sw	ra, 0(sp)	! line 1964
	jal	ra, min_caml_create_float_array	! line 1964
	lw	ra, 0(sp)	! line 1964
	addi	sp, sp, 208	! line 1964
	mv	t0, a0	! line 1964
	lw	t1, -204(sp)	! line 1964
	sw	t0, 12(t1)	! line 1964
	li	t0, 3	! line 1965
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1965
	mv	zero, t0	! line 1965
	mv	zero, f0	! line 1965
	mv	tmp, ra	! line 1965
	mv	a0, t0	! line 1965
	fmv	f8, f0	! line 1965
	subi	sp, sp, 208	! line 1965
	sw	ra, 0(sp)	! line 1965
	jal	ra, min_caml_create_float_array	! line 1965
	lw	ra, 0(sp)	! line 1965
	addi	sp, sp, 208	! line 1965
	mv	t0, a0	! line 1965
	lw	t1, -204(sp)	! line 1965
	sw	t0, 16(t1)	! line 1965
	li	t0, 5	! line 1974
	mv	zero, t0	! line 1974
	mv	tmp, ra	! line 1974
	mv	a1, zero	! line 1974
	mv	a0, t0	! line 1974
	subi	sp, sp, 208	! line 1974
	sw	ra, 0(sp)	! line 1974
	jal	ra, min_caml_create_array	! line 1974
	lw	ra, 0(sp)	! line 1974
	addi	sp, sp, 208	! line 1974
	mv	t0, a0	! line 1974
	li	t1, 5	! line 1975
	mv	zero, t1	! line 1975
	sw	t0, -208(sp)	! line 1975
	mv	tmp, ra	! line 1975
	mv	a1, zero	! line 1975
	mv	a0, t1	! line 1975
	subi	sp, sp, 216	! line 1975
	sw	ra, 0(sp)	! line 1975
	jal	ra, min_caml_create_array	! line 1975
	lw	ra, 0(sp)	! line 1975
	addi	sp, sp, 216	! line 1975
	mv	t0, a0	! line 1975
	li	t1, 3	! line 1960
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1960
	mv	zero, t1	! line 1960
	mv	zero, f0	! line 1960
	sw	t0, -212(sp)	! line 1960
	mv	tmp, ra	! line 1960
	mv	a0, t1	! line 1960
	fmv	f8, f0	! line 1960
	subi	sp, sp, 216	! line 1960
	sw	ra, 0(sp)	! line 1960
	jal	ra, min_caml_create_float_array	! line 1960
	lw	ra, 0(sp)	! line 1960
	addi	sp, sp, 216	! line 1960
	mv	t1, a0	! line 1960
	li	t0, 5	! line 1961
	mv	zero, t0	! line 1961
	mv	zero, t1	! line 1961
	mv	tmp, ra	! line 1961
	mv	a1, t1	! line 1961
	mv	a0, t0	! line 1961
	subi	sp, sp, 216	! line 1961
	sw	ra, 0(sp)	! line 1961
	jal	ra, min_caml_create_array	! line 1961
	lw	ra, 0(sp)	! line 1961
	addi	sp, sp, 216	! line 1961
	mv	t0, a0	! line 1961
	li	t1, 3	! line 1962
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1962
	mv	zero, t1	! line 1962
	mv	zero, f0	! line 1962
	sw	t0, -216(sp)	! line 1962
	mv	tmp, ra	! line 1962
	mv	a0, t1	! line 1962
	fmv	f8, f0	! line 1962
	subi	sp, sp, 224	! line 1962
	sw	ra, 0(sp)	! line 1962
	jal	ra, min_caml_create_float_array	! line 1962
	lw	ra, 0(sp)	! line 1962
	addi	sp, sp, 224	! line 1962
	mv	t0, a0	! line 1962
	lw	t1, -216(sp)	! line 1962
	sw	t0, 4(t1)	! line 1962
	li	t0, 3	! line 1963
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1963
	mv	zero, t0	! line 1963
	mv	zero, f0	! line 1963
	mv	tmp, ra	! line 1963
	mv	a0, t0	! line 1963
	fmv	f8, f0	! line 1963
	subi	sp, sp, 224	! line 1963
	sw	ra, 0(sp)	! line 1963
	jal	ra, min_caml_create_float_array	! line 1963
	lw	ra, 0(sp)	! line 1963
	addi	sp, sp, 224	! line 1963
	mv	t0, a0	! line 1963
	lw	t1, -216(sp)	! line 1963
	sw	t0, 8(t1)	! line 1963
	li	t0, 3	! line 1964
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1964
	mv	zero, t0	! line 1964
	mv	zero, f0	! line 1964
	mv	tmp, ra	! line 1964
	mv	a0, t0	! line 1964
	fmv	f8, f0	! line 1964
	subi	sp, sp, 224	! line 1964
	sw	ra, 0(sp)	! line 1964
	jal	ra, min_caml_create_float_array	! line 1964
	lw	ra, 0(sp)	! line 1964
	addi	sp, sp, 224	! line 1964
	mv	t0, a0	! line 1964
	lw	t1, -216(sp)	! line 1964
	sw	t0, 12(t1)	! line 1964
	li	t0, 3	! line 1965
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1965
	mv	zero, t0	! line 1965
	mv	zero, f0	! line 1965
	mv	tmp, ra	! line 1965
	mv	a0, t0	! line 1965
	fmv	f8, f0	! line 1965
	subi	sp, sp, 224	! line 1965
	sw	ra, 0(sp)	! line 1965
	jal	ra, min_caml_create_float_array	! line 1965
	lw	ra, 0(sp)	! line 1965
	addi	sp, sp, 224	! line 1965
	mv	t0, a0	! line 1965
	lw	t1, -216(sp)	! line 1965
	sw	t0, 16(t1)	! line 1965
	li	t0, 3	! line 1960
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1960
	mv	zero, t0	! line 1960
	mv	zero, f0	! line 1960
	mv	tmp, ra	! line 1960
	mv	a0, t0	! line 1960
	fmv	f8, f0	! line 1960
	subi	sp, sp, 224	! line 1960
	sw	ra, 0(sp)	! line 1960
	jal	ra, min_caml_create_float_array	! line 1960
	lw	ra, 0(sp)	! line 1960
	addi	sp, sp, 224	! line 1960
	mv	t1, a0	! line 1960
	li	t0, 5	! line 1961
	mv	zero, t0	! line 1961
	mv	zero, t1	! line 1961
	mv	tmp, ra	! line 1961
	mv	a1, t1	! line 1961
	mv	a0, t0	! line 1961
	subi	sp, sp, 224	! line 1961
	sw	ra, 0(sp)	! line 1961
	jal	ra, min_caml_create_array	! line 1961
	lw	ra, 0(sp)	! line 1961
	addi	sp, sp, 224	! line 1961
	mv	t0, a0	! line 1961
	li	t1, 3	! line 1962
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1962
	mv	zero, t1	! line 1962
	mv	zero, f0	! line 1962
	sw	t0, -220(sp)	! line 1962
	mv	tmp, ra	! line 1962
	mv	a0, t1	! line 1962
	fmv	f8, f0	! line 1962
	subi	sp, sp, 224	! line 1962
	sw	ra, 0(sp)	! line 1962
	jal	ra, min_caml_create_float_array	! line 1962
	lw	ra, 0(sp)	! line 1962
	addi	sp, sp, 224	! line 1962
	mv	t0, a0	! line 1962
	lw	t1, -220(sp)	! line 1962
	sw	t0, 4(t1)	! line 1962
	li	t0, 3	! line 1963
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1963
	mv	zero, t0	! line 1963
	mv	zero, f0	! line 1963
	mv	tmp, ra	! line 1963
	mv	a0, t0	! line 1963
	fmv	f8, f0	! line 1963
	subi	sp, sp, 224	! line 1963
	sw	ra, 0(sp)	! line 1963
	jal	ra, min_caml_create_float_array	! line 1963
	lw	ra, 0(sp)	! line 1963
	addi	sp, sp, 224	! line 1963
	mv	t0, a0	! line 1963
	lw	t1, -220(sp)	! line 1963
	sw	t0, 8(t1)	! line 1963
	li	t0, 3	! line 1964
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1964
	mv	zero, t0	! line 1964
	mv	zero, f0	! line 1964
	mv	tmp, ra	! line 1964
	mv	a0, t0	! line 1964
	fmv	f8, f0	! line 1964
	subi	sp, sp, 224	! line 1964
	sw	ra, 0(sp)	! line 1964
	jal	ra, min_caml_create_float_array	! line 1964
	lw	ra, 0(sp)	! line 1964
	addi	sp, sp, 224	! line 1964
	mv	t0, a0	! line 1964
	lw	t1, -220(sp)	! line 1964
	sw	t0, 12(t1)	! line 1964
	li	t0, 3	! line 1965
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1965
	mv	zero, t0	! line 1965
	mv	zero, f0	! line 1965
	mv	tmp, ra	! line 1965
	mv	a0, t0	! line 1965
	fmv	f8, f0	! line 1965
	subi	sp, sp, 224	! line 1965
	sw	ra, 0(sp)	! line 1965
	jal	ra, min_caml_create_float_array	! line 1965
	lw	ra, 0(sp)	! line 1965
	addi	sp, sp, 224	! line 1965
	mv	t0, a0	! line 1965
	lw	t1, -220(sp)	! line 1965
	sw	t0, 16(t1)	! line 1965
	li	t0, 1	! line 1978
	mv	zero, t0	! line 1978
	mv	tmp, ra	! line 1978
	mv	a1, zero	! line 1978
	mv	a0, t0	! line 1978
	subi	sp, sp, 224	! line 1978
	sw	ra, 0(sp)	! line 1978
	jal	ra, min_caml_create_array	! line 1978
	lw	ra, 0(sp)	! line 1978
	addi	sp, sp, 224	! line 1978
	mv	t0, a0	! line 1978
	li	t1, 3	! line 1960
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1960
	mv	zero, t1	! line 1960
	mv	zero, f0	! line 1960
	sw	t0, -224(sp)	! line 1960
	mv	tmp, ra	! line 1960
	mv	a0, t1	! line 1960
	fmv	f8, f0	! line 1960
	subi	sp, sp, 232	! line 1960
	sw	ra, 0(sp)	! line 1960
	jal	ra, min_caml_create_float_array	! line 1960
	lw	ra, 0(sp)	! line 1960
	addi	sp, sp, 232	! line 1960
	mv	t1, a0	! line 1960
	li	t0, 5	! line 1961
	mv	zero, t0	! line 1961
	mv	zero, t1	! line 1961
	mv	tmp, ra	! line 1961
	mv	a1, t1	! line 1961
	mv	a0, t0	! line 1961
	subi	sp, sp, 232	! line 1961
	sw	ra, 0(sp)	! line 1961
	jal	ra, min_caml_create_array	! line 1961
	lw	ra, 0(sp)	! line 1961
	addi	sp, sp, 232	! line 1961
	mv	t0, a0	! line 1961
	li	t1, 3	! line 1962
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1962
	mv	zero, t1	! line 1962
	mv	zero, f0	! line 1962
	sw	t0, -228(sp)	! line 1962
	mv	tmp, ra	! line 1962
	mv	a0, t1	! line 1962
	fmv	f8, f0	! line 1962
	subi	sp, sp, 232	! line 1962
	sw	ra, 0(sp)	! line 1962
	jal	ra, min_caml_create_float_array	! line 1962
	lw	ra, 0(sp)	! line 1962
	addi	sp, sp, 232	! line 1962
	mv	t0, a0	! line 1962
	lw	t1, -228(sp)	! line 1962
	sw	t0, 4(t1)	! line 1962
	li	t0, 3	! line 1963
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1963
	mv	zero, t0	! line 1963
	mv	zero, f0	! line 1963
	mv	tmp, ra	! line 1963
	mv	a0, t0	! line 1963
	fmv	f8, f0	! line 1963
	subi	sp, sp, 232	! line 1963
	sw	ra, 0(sp)	! line 1963
	jal	ra, min_caml_create_float_array	! line 1963
	lw	ra, 0(sp)	! line 1963
	addi	sp, sp, 232	! line 1963
	mv	t0, a0	! line 1963
	lw	t1, -228(sp)	! line 1963
	sw	t0, 8(t1)	! line 1963
	li	t0, 3	! line 1964
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1964
	mv	zero, t0	! line 1964
	mv	zero, f0	! line 1964
	mv	tmp, ra	! line 1964
	mv	a0, t0	! line 1964
	fmv	f8, f0	! line 1964
	subi	sp, sp, 232	! line 1964
	sw	ra, 0(sp)	! line 1964
	jal	ra, min_caml_create_float_array	! line 1964
	lw	ra, 0(sp)	! line 1964
	addi	sp, sp, 232	! line 1964
	mv	t0, a0	! line 1964
	lw	t1, -228(sp)	! line 1964
	sw	t0, 12(t1)	! line 1964
	li	t0, 3	! line 1965
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 1965
	mv	zero, t0	! line 1965
	mv	zero, f0	! line 1965
	mv	tmp, ra	! line 1965
	mv	a0, t0	! line 1965
	fmv	f8, f0	! line 1965
	subi	sp, sp, 232	! line 1965
	sw	ra, 0(sp)	! line 1965
	jal	ra, min_caml_create_float_array	! line 1965
	lw	ra, 0(sp)	! line 1965
	addi	sp, sp, 232	! line 1965
	mv	t0, a0	! line 1965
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
	mv	zero, t0	! line 1994
	mv	zero, t1	! line 1994
	mv	tmp, ra	! line 1994
	mv	a1, t1	! line 1994
	mv	a0, t0	! line 1994
	subi	sp, sp, 232	! line 1994
	sw	ra, 0(sp)	! line 1994
	jal	ra, min_caml_create_array	! line 1994
	lw	ra, 0(sp)	! line 1994
	addi	sp, sp, 232	! line 1994
	mv	t0, a0	! line 1994
	lw	t1, -112(sp)	! line 1995
	lw	t2, 0(t1)	! line 1995
	subi	t2, t2, 2	! line 1995
	mv	zero, t0	! line 2174
	mv	zero, t2	! line 2174
	mv	tmp, ra	! line 2174
	mv	a1, t2	! line 2174
	mv	a0, t0	! line 2174
	subi	sp, sp, 232	! line 2174
	sw	ra, 0(sp)	! line 2174
	jal	ra, init_line_elements.2959	! line 2174
	lw	ra, 0(sp)	! line 2174
	addi	sp, sp, 232	! line 2174
	mv	t0, a0	! line 2174
	lw	a6, -108(sp)	! line 663
	sw	t0, -232(sp)	! line 663
	subi	sp, sp, 240	! line 663
	sw	ra, 0(sp)	! line 663
	lw	tmp, 0(a6)	! line 663
	jalr	ra, tmp, 0	! line 663
	lw	ra, 0(sp)	! line 663
	addi	sp, sp, 240	! line 663
	lw	a6, -104(sp)	! line 664
	subi	sp, sp, 240	! line 664
	sw	ra, 0(sp)	! line 664
	lw	tmp, 0(a6)	! line 664
	jalr	ra, tmp, 0	! line 664
	lw	ra, 0(sp)	! line 664
	addi	sp, sp, 240	! line 664
	lw	a6, -100(sp)	! line 621
	mv	a0, zero	! line 621
	subi	sp, sp, 240	! line 621
	sw	ra, 0(sp)	! line 621
	lw	tmp, 0(a6)	! line 621
	jalr	ra, tmp, 0	! line 621
	lw	ra, 0(sp)	! line 621
	addi	sp, sp, 240	! line 621
	mv	t0, a0	! line 621
	bne	t0, zero, beq_else.22938	! line 665
	lw	t0, -96(sp)	! line 624
	sw	zero, 0(t0)	! line 624
	jal	%zero, beq_cont.22939	! line 665
beq_else.22938:
	li	t0, 1	! line 622
	mv	zero, t0	! line 622
	lw	a6, -92(sp)	! line 622
	mv	a0, t0	! line 622
	subi	sp, sp, 240	! line 622
	sw	ra, 0(sp)	! line 622
	lw	tmp, 0(a6)	! line 622
	jalr	ra, tmp, 0	! line 622
	lw	ra, 0(sp)	! line 622
	addi	sp, sp, 240	! line 622
beq_cont.22939:
	lw	a6, -88(sp)	! line 666
	mv	a0, zero	! line 666
	subi	sp, sp, 240	! line 666
	sw	ra, 0(sp)	! line 666
	lw	tmp, 0(a6)	! line 666
	jalr	ra, tmp, 0	! line 666
	lw	ra, 0(sp)	! line 666
	addi	sp, sp, 240	! line 666
	mv	tmp, ra	! line 667
	mv	a0, zero	! line 667
	subi	sp, sp, 240	! line 667
	sw	ra, 0(sp)	! line 667
	jal	ra, read_or_network.2672	! line 667
	lw	ra, 0(sp)	! line 667
	addi	sp, sp, 240	! line 667
	mv	t0, a0	! line 667
	lw	t1, -84(sp)	! line 2175
	sw	t0, 0(t1)	! line 2175
	li	t0, 80	! line 1811
	print_char t0	! line 1811
	lw	t0, -80(sp)	! line 1812
	addi	t1, t0, 48	! line 1812
	print_char t1	! line 1812
	li	t1, 10	! line 1813
	print_char t1	! line 1813
	lw	t1, -112(sp)	! line 1814
	lw	t2, 0(t1)	! line 1814
	mv	zero, t2	! line 1814
	mv	tmp, ra	! line 1814
	mv	a0, t2	! line 1814
	subi	sp, sp, 240	! line 1814
	sw	ra, 0(sp)	! line 1814
	jal	ra, print_int.2536	! line 1814
	lw	ra, 0(sp)	! line 1814
	addi	sp, sp, 240	! line 1814
	li	t0, 32	! line 1815
	print_char t0	! line 1815
	lw	t0, -112(sp)	! line 1816
	lw	t1, 4(t0)	! line 1816
	mv	zero, t1	! line 1816
	mv	tmp, ra	! line 1816
	mv	a0, t1	! line 1816
	subi	sp, sp, 240	! line 1816
	sw	ra, 0(sp)	! line 1816
	jal	ra, print_int.2536	! line 1816
	lw	ra, 0(sp)	! line 1816
	addi	sp, sp, 240	! line 1816
	li	t0, 32	! line 1817
	print_char t0	! line 1817
	li	t0, 255	! line 1818
	mv	zero, t0	! line 1818
	mv	tmp, ra	! line 1818
	mv	a0, t0	! line 1818
	subi	sp, sp, 240	! line 1818
	sw	ra, 0(sp)	! line 1818
	jal	ra, print_int.2536	! line 1818
	lw	ra, 0(sp)	! line 1818
	addi	sp, sp, 240	! line 1818
	li	t0, 10	! line 1819
	print_char t0	! line 2176
	li	t0, 4	! line 2100
	mv	zero, t0	! line 2100
	lw	a6, -76(sp)	! line 2100
	mv	a0, t0	! line 2100
	subi	sp, sp, 240	! line 2100
	sw	ra, 0(sp)	! line 2100
	lw	tmp, 0(a6)	! line 2100
	jalr	ra, tmp, 0	! line 2100
	lw	ra, 0(sp)	! line 2100
	addi	sp, sp, 240	! line 2100
	li	t0, 9	! line 2101
	mv	zero, t0	! line 2101
	lw	a6, -72(sp)	! line 2101
	mv	a2, zero	! line 2101
	mv	a1, zero	! line 2101
	mv	a0, t0	! line 2101
	subi	sp, sp, 240	! line 2101
	sw	ra, 0(sp)	! line 2101
	lw	tmp, 0(a6)	! line 2101
	jalr	ra, tmp, 0	! line 2101
	lw	ra, 0(sp)	! line 2101
	addi	sp, sp, 240	! line 2101
	lw	t0, -68(sp)	! line 2094
	lw	t1, 16(t0)	! line 2094
	lw	t2, 476(t1)	! line 2087
	lw	t3, -96(sp)	! line 1015
	lw	t4, 0(t3)	! line 1015
	li	t5, 1	! line 1015
	subi	t4, t4, 1	! line 1015
	sw	t1, -236(sp)	! line 2087
	blt	t4, zero, bge_else.22940	! line 2087
	slli	t6, t4, 2	! line 999
	lw	t7, -64(sp)	! line 999
	add	t6, t7, t6	! line 999
	lw	t6, 0(t6)	! line 999
	lw	a0, 4(t2)	! line 1000-1010
	lw	a1, 0(t2)	! line 409
	lw	a2, 4(t6)	! line 403
	sw	t2, -240(sp)	! line 1003-1008
	bne	a2, t5, beq_else.22942	! line 1003-1008
	mv	zero, a1	! line 1004
	mv	zero, t6	! line 1004
	sw	a0, -244(sp)	! line 1004
	sw	t4, -248(sp)	! line 1004
	mv	tmp, ra	! line 1004
	mv	a0, a1	! line 1004
	mv	a1, t6	! line 1004
	subi	sp, sp, 256	! line 1004
	sw	ra, 0(sp)	! line 1004
	jal	ra, setup_rect_table.2762	! line 1004
	lw	ra, 0(sp)	! line 1004
	addi	sp, sp, 256	! line 1004
	mv	t0, a0	! line 1004
	lw	t1, -248(sp)	! line 1004
	slli	t2, t1, 2	! line 1004
	lw	t3, -244(sp)	! line 1004
	add	t2, t3, t2	! line 1004
	sw	t0, 0(t2)	! line 1004
	jal	%zero, beq_cont.22943	! line 1003-1008
beq_else.22942:
	li	t5, 2	! line 1005
	bne	a2, t5, beq_else.22944	! line 1005-1008
	mv	zero, a1	! line 1006
	mv	zero, t6	! line 1006
	sw	a0, -244(sp)	! line 1006
	sw	t4, -248(sp)	! line 1006
	mv	tmp, ra	! line 1006
	mv	a0, a1	! line 1006
	mv	a1, t6	! line 1006
	subi	sp, sp, 256	! line 1006
	sw	ra, 0(sp)	! line 1006
	jal	ra, setup_surface_table.2765	! line 1006
	lw	ra, 0(sp)	! line 1006
	addi	sp, sp, 256	! line 1006
	mv	t0, a0	! line 1006
	lw	t1, -248(sp)	! line 1006
	slli	t2, t1, 2	! line 1006
	lw	t3, -244(sp)	! line 1006
	add	t2, t3, t2	! line 1006
	sw	t0, 0(t2)	! line 1006
	jal	%zero, beq_cont.22945	! line 1005-1008
beq_else.22944:
	mv	zero, a1	! line 1008
	mv	zero, t6	! line 1008
	sw	a0, -244(sp)	! line 1008
	sw	t4, -248(sp)	! line 1008
	mv	tmp, ra	! line 1008
	mv	a0, a1	! line 1008
	mv	a1, t6	! line 1008
	subi	sp, sp, 256	! line 1008
	sw	ra, 0(sp)	! line 1008
	jal	ra, setup_second_table.2768	! line 1008
	lw	ra, 0(sp)	! line 1008
	addi	sp, sp, 256	! line 1008
	mv	t0, a0	! line 1008
	lw	t1, -248(sp)	! line 1008
	slli	t2, t1, 2	! line 1008
	lw	t3, -244(sp)	! line 1008
	add	t2, t3, t2	! line 1008
	sw	t0, 0(t2)	! line 1008
beq_cont.22945:
beq_cont.22943:
	subi	t1, t1, 1	! line 1010
	lw	t0, -240(sp)	! line 1010
	mv	zero, t0	! line 1010
	mv	zero, t1	! line 1010
	lw	a6, -60(sp)	! line 1010
	mv	a1, t1	! line 1010
	mv	a0, t0	! line 1010
	subi	sp, sp, 256	! line 1010
	sw	ra, 0(sp)	! line 1010
	lw	tmp, 0(a6)	! line 1010
	jalr	ra, tmp, 0	! line 1010
	lw	ra, 0(sp)	! line 1010
	addi	sp, sp, 256	! line 1010
	jal	%zero, bge_cont.22941	! line 2087
bge_else.22940:
bge_cont.22941:
	li	t1, 118	! line 2088
	lw	t0, -236(sp)	! line 2094
	mv	zero, t0	! line 2094
	mv	zero, t1	! line 2094
	lw	a6, -56(sp)	! line 2094
	mv	a1, t1	! line 2094
	mv	a0, t0	! line 2094
	subi	sp, sp, 256	! line 2094
	sw	ra, 0(sp)	! line 2094
	lw	tmp, 0(a6)	! line 2094
	jalr	ra, tmp, 0	! line 2094
	lw	ra, 0(sp)	! line 2094
	addi	sp, sp, 256	! line 2094
	lw	t0, -68(sp)	! line 2094
	lw	t0, 12(t0)	! line 2094
	li	t1, 119	! line 2094
	mv	zero, t0	! line 2094
	mv	zero, t1	! line 2094
	lw	a6, -56(sp)	! line 2094
	mv	a1, t1	! line 2094
	mv	a0, t0	! line 2094
	subi	sp, sp, 256	! line 2094
	sw	ra, 0(sp)	! line 2094
	lw	tmp, 0(a6)	! line 2094
	jalr	ra, tmp, 0	! line 2094
	lw	ra, 0(sp)	! line 2094
	addi	sp, sp, 256	! line 2094
	li	t0, 2	! line 2095
	mv	zero, t0	! line 2177
	lw	a6, -52(sp)	! line 2177
	mv	a0, t0	! line 2177
	subi	sp, sp, 256	! line 2177
	sw	ra, 0(sp)	! line 2177
	lw	tmp, 0(a6)	! line 2177
	jalr	ra, tmp, 0	! line 2177
	lw	ra, 0(sp)	! line 2177
	addi	sp, sp, 256	! line 2177
	lw	t0, -48(sp)	! line 61
	flw	f0, 0(t0)	! line 61
	lw	t1, -44(sp)	! line 61
	fsw	f0, 0(t1)	! line 61
	flw	f0, 4(t0)	! line 62
	fsw	f0, 4(t1)	! line 62
	flw	f0, 8(t0)	! line 63
	fsw	f0, 8(t1)	! line 2178
	lw	t0, -96(sp)	! line 1015
	lw	t1, 0(t0)	! line 1015
	subi	t1, t1, 1	! line 1015
	lw	t2, -40(sp)	! line 2179
	mv	zero, t2	! line 2179
	mv	zero, t1	! line 2179
	lw	a6, -60(sp)	! line 2179
	mv	a1, t1	! line 2179
	mv	a0, t2	! line 2179
	subi	sp, sp, 256	! line 2179
	sw	ra, 0(sp)	! line 2179
	lw	tmp, 0(a6)	! line 2179
	jalr	ra, tmp, 0	! line 2179
	lw	ra, 0(sp)	! line 2179
	addi	sp, sp, 256	! line 2179
	lw	t0, -96(sp)	! line 2180
	lw	t0, 0(t0)	! line 2180
	subi	t0, t0, 1	! line 2180
	blt	t0, zero, bge_else.22946	! line 2180
	slli	t1, t0, 2	! line 2148
	lw	t2, -64(sp)	! line 2148
	add	t1, t2, t1	! line 2148
	lw	t1, 0(t1)	! line 2148
	lw	t2, 8(t1)	! line 2149-2159
	li	t3, 2	! line 2149
	bne	t2, t3, beq_else.22948	! line 2149-2159
	lw	t2, 28(t1)	! line 2150-2158
	flw	f0, 0(t2)	! line 2150
	la	tmp, l.14389
	flw	f1, 0(tmp)	! line 2150
	fless	t2, f0, f1	! line 2150
	bne	t2, zero, beq_else.22950	! line 2150-2158
	jal	%zero, beq_cont.22951	! line 2150-2158
beq_else.22950:
	lw	t2, 4(t1)	! line 2151-2157
	li	t3, 1	! line 2153
	bne	t2, t3, beq_else.22952	! line 2153-2157
	mv	zero, t0	! line 2154
	mv	zero, t1	! line 2154
	lw	a6, -36(sp)	! line 2154
	mv	a1, t1	! line 2154
	mv	a0, t0	! line 2154
	subi	sp, sp, 256	! line 2154
	sw	ra, 0(sp)	! line 2154
	lw	tmp, 0(a6)	! line 2154
	jalr	ra, tmp, 0	! line 2154
	lw	ra, 0(sp)	! line 2154
	addi	sp, sp, 256	! line 2154
	jal	%zero, beq_cont.22953	! line 2153-2157
beq_else.22952:
	li	t3, 2	! line 2155
	bne	t2, t3, beq_else.22954	! line 2155-2157
	mv	zero, t0	! line 2156
	mv	zero, t1	! line 2156
	lw	a6, -32(sp)	! line 2156
	mv	a1, t1	! line 2156
	mv	a0, t0	! line 2156
	subi	sp, sp, 256	! line 2156
	sw	ra, 0(sp)	! line 2156
	lw	tmp, 0(a6)	! line 2156
	jalr	ra, tmp, 0	! line 2156
	lw	ra, 0(sp)	! line 2156
	addi	sp, sp, 256	! line 2156
	jal	%zero, beq_cont.22955	! line 2155-2157
beq_else.22954:
beq_cont.22955:
beq_cont.22953:
beq_cont.22951:
	jal	%zero, beq_cont.22949	! line 2149-2159
beq_else.22948:
beq_cont.22949:
	jal	%zero, bge_cont.22947	! line 2180
bge_else.22946:
bge_cont.22947:
	lw	t0, -28(sp)	! line 1910
	flw	f0, 0(t0)	! line 1910
	lw	t1, -24(sp)	! line 1910
	lw	t2, 4(t1)	! line 1910
	sub	t2, zero, t2	! line 1910
	itof	f1, t2	! line 1910
	fmul	f0, f0, f1	! line 1910
	lw	t2, -20(sp)	! line 1913
	flw	f1, 0(t2)	! line 1913
	fmul	f1, f1, f0	! line 1913
	lw	t3, -16(sp)	! line 1913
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
	mv	zero, t6	! line 2181
	mv	zero, t5	! line 2181
	mv	zero, f1	! line 2181
	mv	zero, f2	! line 2181
	mv	zero, f0	! line 2181
	lw	a6, -12(sp)	! line 2181
	mv	a2, zero	! line 2181
	mv	a1, t5	! line 2181
	mv	a0, t6	! line 2181
	fmv	f10, f0	! line 2181
	fmv	f9, f2	! line 2181
	fmv	f8, f1	! line 2181
	subi	sp, sp, 256	! line 2181
	sw	ra, 0(sp)	! line 2181
	lw	tmp, 0(a6)	! line 2181
	jalr	ra, tmp, 0	! line 2181
	lw	ra, 0(sp)	! line 2181
	addi	sp, sp, 256	! line 2181
	li	t2, 2	! line 2182
	li	t0, 1	! line 1945
	lw	t1, -112(sp)	! line 1945
	lw	t3, 4(t1)	! line 1945
	blt	zero, t3, bge_else.22956	! line 1945-1952
	ret
bge_else.22956:
	subi	t3, t3, 1	! line 1947
	blt	zero, t3, bge_else.22958	! line 1947-1949
	jal	%zero, bge_cont.22959	! line 1947-1949
bge_else.22958:
	lw	t3, -28(sp)	! line 1910
	flw	f0, 0(t3)	! line 1910
	lw	t3, -24(sp)	! line 1910
	lw	t3, 4(t3)	! line 1910
	sub	t0, t0, t3	! line 1910
	itof	f1, t0	! line 1910
	fmul	f0, f0, f1	! line 1910
	lw	t0, -20(sp)	! line 1913
	flw	f1, 0(t0)	! line 1913
	fmul	f1, f1, f0	! line 1913
	lw	t3, -16(sp)	! line 1913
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
	mv	zero, t0	! line 1916
	mv	zero, t1	! line 1916
	mv	zero, t2	! line 1916
	mv	zero, f1	! line 1916
	mv	zero, f2	! line 1916
	mv	zero, f0	! line 1916
	lw	a6, -12(sp)	! line 1916
	mv	a2, t2	! line 1916
	mv	a1, t1	! line 1916
	mv	a0, t0	! line 1916
	fmv	f10, f0	! line 1916
	fmv	f9, f2	! line 1916
	fmv	f8, f1	! line 1916
	subi	sp, sp, 256	! line 1916
	sw	ra, 0(sp)	! line 1916
	lw	tmp, 0(a6)	! line 1916
	jalr	ra, tmp, 0	! line 1916
	lw	ra, 0(sp)	! line 1916
	addi	sp, sp, 256	! line 1916
bge_cont.22959:
	lw	t2, -152(sp)	! line 1950
	mv	zero, t2	! line 1950
	lw	t3, -192(sp)	! line 1950
	mv	zero, t3	! line 1950
	lw	t4, -232(sp)	! line 1950
	mv	zero, t4	! line 1950
	lw	t5, -80(sp)	! line 1950
	mv	zero, t5	! line 1950
	lw	a6, -8(sp)	! line 1950
	mv	a5, t5	! line 1950
	mv	a4, t4	! line 1950
	mv	a3, t3	! line 1950
	mv	a2, t2	! line 1950
	mv	a1, zero	! line 1950
	mv	a0, zero	! line 1950
	subi	sp, sp, 256	! line 1950
	sw	ra, 0(sp)	! line 1950
	lw	tmp, 0(a6)	! line 1950
	jalr	ra, tmp, 0	! line 1950
	lw	ra, 0(sp)	! line 1950
	addi	sp, sp, 256	! line 1950
	li	t0, 1	! line 1951
	li	t4, 4	! line 1951
	mv	zero, t0	! line 1951
	lw	t1, -192(sp)	! line 1951
	mv	zero, t1	! line 1951
	lw	t2, -232(sp)	! line 1951
	mv	zero, t2	! line 1951
	lw	t3, -152(sp)	! line 1951
	mv	zero, t3	! line 1951
	mv	zero, t4	! line 1951
	lw	t5, -80(sp)	! line 1951
	mv	zero, t5	! line 1951
	lw	a6, -4(sp)	! line 1951
	mv	a5, t5	! line 1951
	mv	a4, t4	! line 1951
	mv	a3, t3	! line 1951
	mv	a2, t2	! line 1951
	mv	a1, t1	! line 1951
	mv	a0, t0	! line 1951
	lw	tmp, 0(a6)	! line 1951
	jalr	%zero, tmp, 0	! line 1951
_min_caml_start: # main entry point
	subi sp, sp, 4
	sw ra, 0(sp)
#	main program starts
	li	t0, 1	! line 6
	mv	zero, t0	! line 6
	mv	tmp, ra	! line 6
	mv	a1, zero	! line 6
	mv	a0, t0	! line 6
	subi	sp, sp, 8	! line 6
	sw	ra, 0(sp)	! line 6
	jal	ra, min_caml_create_array	! line 6
	lw	ra, 0(sp)	! line 6
	addi	sp, sp, 8	! line 6
	mv	t0, a0	! line 6
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 11
	mv	zero, f0	! line 11
	sw	t0, -4(sp)	! line 11
	mv	tmp, ra	! line 11
	mv	a0, zero	! line 11
	fmv	f8, f0	! line 11
	subi	sp, sp, 8	! line 11
	sw	ra, 0(sp)	! line 11
	jal	ra, min_caml_create_float_array	! line 11
	lw	ra, 0(sp)	! line 11
	addi	sp, sp, 8	! line 11
	mv	t0, a0	! line 11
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
	mv	zero, t1	! line 11-12
	mv	zero, t0	! line 11-12
	mv	tmp, ra	! line 11-12
	mv	a1, t0	! line 11-12
	mv	a0, t1	! line 11-12
	subi	sp, sp, 8	! line 11-12
	sw	ra, 0(sp)	! line 11-12
	jal	ra, min_caml_create_array	! line 11-12
	lw	ra, 0(sp)	! line 11-12
	addi	sp, sp, 8	! line 11-12
	mv	t0, a0	! line 11-12
	li	t1, 3	! line 16
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 16
	mv	zero, t1	! line 16
	mv	zero, f0	! line 16
	sw	t0, -8(sp)	! line 16
	mv	tmp, ra	! line 16
	mv	a0, t1	! line 16
	fmv	f8, f0	! line 16
	subi	sp, sp, 16	! line 16
	sw	ra, 0(sp)	! line 16
	jal	ra, min_caml_create_float_array	! line 16
	lw	ra, 0(sp)	! line 16
	addi	sp, sp, 16	! line 16
	mv	t0, a0	! line 16
	li	t1, 3	! line 19
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 19
	mv	zero, t1	! line 19
	mv	zero, f0	! line 19
	sw	t0, -12(sp)	! line 19
	mv	tmp, ra	! line 19
	mv	a0, t1	! line 19
	fmv	f8, f0	! line 19
	subi	sp, sp, 16	! line 19
	sw	ra, 0(sp)	! line 19
	jal	ra, min_caml_create_float_array	! line 19
	lw	ra, 0(sp)	! line 19
	addi	sp, sp, 16	! line 19
	mv	t0, a0	! line 19
	li	t1, 3	! line 22
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 22
	mv	zero, t1	! line 22
	mv	zero, f0	! line 22
	sw	t0, -16(sp)	! line 22
	mv	tmp, ra	! line 22
	mv	a0, t1	! line 22
	fmv	f8, f0	! line 22
	subi	sp, sp, 24	! line 22
	sw	ra, 0(sp)	! line 22
	jal	ra, min_caml_create_float_array	! line 22
	lw	ra, 0(sp)	! line 22
	addi	sp, sp, 24	! line 22
	mv	t0, a0	! line 22
	li	t1, 1	! line 25
	la	tmp, l.15873
	flw	f0, 0(tmp)	! line 25
	mv	zero, t1	! line 25
	mv	zero, f0	! line 25
	sw	t0, -20(sp)	! line 25
	mv	tmp, ra	! line 25
	mv	a0, t1	! line 25
	fmv	f8, f0	! line 25
	subi	sp, sp, 24	! line 25
	sw	ra, 0(sp)	! line 25
	jal	ra, min_caml_create_float_array	! line 25
	lw	ra, 0(sp)	! line 25
	addi	sp, sp, 24	! line 25
	mv	t0, a0	! line 25
	li	t1, 50	! line 28
	li	t2, 1	! line 28
	li	t3, -1	! line 28
	mv	zero, t2	! line 28
	mv	zero, t3	! line 28
	sw	t0, -24(sp)	! line 28
	sw	t1, -28(sp)	! line 28
	mv	tmp, ra	! line 28
	mv	a1, t3	! line 28
	mv	a0, t2	! line 28
	subi	sp, sp, 32	! line 28
	sw	ra, 0(sp)	! line 28
	jal	ra, min_caml_create_array	! line 28
	lw	ra, 0(sp)	! line 28
	addi	sp, sp, 32	! line 28
	mv	t1, a0	! line 28
	lw	t0, -28(sp)	! line 28
	mv	zero, t0	! line 28
	mv	zero, t1	! line 28
	mv	tmp, ra	! line 28
	mv	a1, t1	! line 28
	mv	a0, t0	! line 28
	subi	sp, sp, 32	! line 28
	sw	ra, 0(sp)	! line 28
	jal	ra, min_caml_create_array	! line 28
	lw	ra, 0(sp)	! line 28
	addi	sp, sp, 32	! line 28
	mv	t0, a0	! line 28
	li	t1, 1	! line 31
	lw	t2, 0(t0)	! line 31
	mv	zero, t1	! line 31
	mv	zero, t2	! line 31
	sw	t0, -32(sp)	! line 31
	sw	t1, -36(sp)	! line 31
	mv	tmp, ra	! line 31
	mv	a1, t2	! line 31
	mv	a0, t1	! line 31
	subi	sp, sp, 40	! line 31
	sw	ra, 0(sp)	! line 31
	jal	ra, min_caml_create_array	! line 31
	lw	ra, 0(sp)	! line 31
	addi	sp, sp, 40	! line 31
	mv	t1, a0	! line 31
	lw	t0, -36(sp)	! line 31
	mv	zero, t0	! line 31
	mv	zero, t1	! line 31
	mv	tmp, ra	! line 31
	mv	a1, t1	! line 31
	mv	a0, t0	! line 31
	subi	sp, sp, 40	! line 31
	sw	ra, 0(sp)	! line 31
	jal	ra, min_caml_create_array	! line 31
	lw	ra, 0(sp)	! line 31
	addi	sp, sp, 40	! line 31
	mv	t0, a0	! line 31
	li	t1, 1	! line 36
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 36
	mv	zero, t1	! line 36
	mv	zero, f0	! line 36
	sw	t0, -40(sp)	! line 36
	mv	tmp, ra	! line 36
	mv	a0, t1	! line 36
	fmv	f8, f0	! line 36
	subi	sp, sp, 48	! line 36
	sw	ra, 0(sp)	! line 36
	jal	ra, min_caml_create_float_array	! line 36
	lw	ra, 0(sp)	! line 36
	addi	sp, sp, 48	! line 36
	mv	t0, a0	! line 36
	li	t1, 1	! line 39
	mv	zero, t1	! line 39
	sw	t0, -44(sp)	! line 39
	mv	tmp, ra	! line 39
	mv	a1, zero	! line 39
	mv	a0, t1	! line 39
	subi	sp, sp, 48	! line 39
	sw	ra, 0(sp)	! line 39
	jal	ra, min_caml_create_array	! line 39
	lw	ra, 0(sp)	! line 39
	addi	sp, sp, 48	! line 39
	mv	t0, a0	! line 39
	li	t1, 1	! line 42
	la	tmp, l.15747
	flw	f0, 0(tmp)	! line 42
	mv	zero, t1	! line 42
	mv	zero, f0	! line 42
	sw	t0, -48(sp)	! line 42
	mv	tmp, ra	! line 42
	mv	a0, t1	! line 42
	fmv	f8, f0	! line 42
	subi	sp, sp, 56	! line 42
	sw	ra, 0(sp)	! line 42
	jal	ra, min_caml_create_float_array	! line 42
	lw	ra, 0(sp)	! line 42
	addi	sp, sp, 56	! line 42
	mv	t0, a0	! line 42
	li	t1, 3	! line 45
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 45
	mv	zero, t1	! line 45
	mv	zero, f0	! line 45
	sw	t0, -52(sp)	! line 45
	mv	tmp, ra	! line 45
	mv	a0, t1	! line 45
	fmv	f8, f0	! line 45
	subi	sp, sp, 56	! line 45
	sw	ra, 0(sp)	! line 45
	jal	ra, min_caml_create_float_array	! line 45
	lw	ra, 0(sp)	! line 45
	addi	sp, sp, 56	! line 45
	mv	t0, a0	! line 45
	li	t1, 1	! line 48
	mv	zero, t1	! line 48
	sw	t0, -56(sp)	! line 48
	mv	tmp, ra	! line 48
	mv	a1, zero	! line 48
	mv	a0, t1	! line 48
	subi	sp, sp, 64	! line 48
	sw	ra, 0(sp)	! line 48
	jal	ra, min_caml_create_array	! line 48
	lw	ra, 0(sp)	! line 48
	addi	sp, sp, 64	! line 48
	mv	t0, a0	! line 48
	li	t1, 3	! line 51
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 51
	mv	zero, t1	! line 51
	mv	zero, f0	! line 51
	sw	t0, -60(sp)	! line 51
	mv	tmp, ra	! line 51
	mv	a0, t1	! line 51
	fmv	f8, f0	! line 51
	subi	sp, sp, 64	! line 51
	sw	ra, 0(sp)	! line 51
	jal	ra, min_caml_create_float_array	! line 51
	lw	ra, 0(sp)	! line 51
	addi	sp, sp, 64	! line 51
	mv	t0, a0	! line 51
	li	t1, 3	! line 54
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 54
	mv	zero, t1	! line 54
	mv	zero, f0	! line 54
	sw	t0, -64(sp)	! line 54
	mv	tmp, ra	! line 54
	mv	a0, t1	! line 54
	fmv	f8, f0	! line 54
	subi	sp, sp, 72	! line 54
	sw	ra, 0(sp)	! line 54
	jal	ra, min_caml_create_float_array	! line 54
	lw	ra, 0(sp)	! line 54
	addi	sp, sp, 72	! line 54
	mv	t0, a0	! line 54
	li	t1, 3	! line 58
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 58
	mv	zero, t1	! line 58
	mv	zero, f0	! line 58
	sw	t0, -68(sp)	! line 58
	mv	tmp, ra	! line 58
	mv	a0, t1	! line 58
	fmv	f8, f0	! line 58
	subi	sp, sp, 72	! line 58
	sw	ra, 0(sp)	! line 58
	jal	ra, min_caml_create_float_array	! line 58
	lw	ra, 0(sp)	! line 58
	addi	sp, sp, 72	! line 58
	mv	t0, a0	! line 58
	li	t1, 3	! line 61
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 61
	mv	zero, t1	! line 61
	mv	zero, f0	! line 61
	sw	t0, -72(sp)	! line 61
	mv	tmp, ra	! line 61
	mv	a0, t1	! line 61
	fmv	f8, f0	! line 61
	subi	sp, sp, 80	! line 61
	sw	ra, 0(sp)	! line 61
	jal	ra, min_caml_create_float_array	! line 61
	lw	ra, 0(sp)	! line 61
	addi	sp, sp, 80	! line 61
	mv	t0, a0	! line 61
	li	t1, 2	! line 65
	mv	zero, t1	! line 65
	sw	t0, -76(sp)	! line 65
	mv	tmp, ra	! line 65
	mv	a1, zero	! line 65
	mv	a0, t1	! line 65
	subi	sp, sp, 80	! line 65
	sw	ra, 0(sp)	! line 65
	jal	ra, min_caml_create_array	! line 65
	lw	ra, 0(sp)	! line 65
	addi	sp, sp, 80	! line 65
	mv	t0, a0	! line 65
	li	t1, 2	! line 68
	mv	zero, t1	! line 68
	sw	t0, -80(sp)	! line 68
	mv	tmp, ra	! line 68
	mv	a1, zero	! line 68
	mv	a0, t1	! line 68
	subi	sp, sp, 88	! line 68
	sw	ra, 0(sp)	! line 68
	jal	ra, min_caml_create_array	! line 68
	lw	ra, 0(sp)	! line 68
	addi	sp, sp, 88	! line 68
	mv	t0, a0	! line 68
	li	t1, 1	! line 71
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 71
	mv	zero, t1	! line 71
	mv	zero, f0	! line 71
	sw	t0, -84(sp)	! line 71
	mv	tmp, ra	! line 71
	mv	a0, t1	! line 71
	fmv	f8, f0	! line 71
	subi	sp, sp, 88	! line 71
	sw	ra, 0(sp)	! line 71
	jal	ra, min_caml_create_float_array	! line 71
	lw	ra, 0(sp)	! line 71
	addi	sp, sp, 88	! line 71
	mv	t0, a0	! line 71
	li	t1, 3	! line 75
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 75
	mv	zero, t1	! line 75
	mv	zero, f0	! line 75
	sw	t0, -88(sp)	! line 75
	mv	tmp, ra	! line 75
	mv	a0, t1	! line 75
	fmv	f8, f0	! line 75
	subi	sp, sp, 96	! line 75
	sw	ra, 0(sp)	! line 75
	jal	ra, min_caml_create_float_array	! line 75
	lw	ra, 0(sp)	! line 75
	addi	sp, sp, 96	! line 75
	mv	t0, a0	! line 75
	li	t1, 3	! line 78
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 78
	mv	zero, t1	! line 78
	mv	zero, f0	! line 78
	sw	t0, -92(sp)	! line 78
	mv	tmp, ra	! line 78
	mv	a0, t1	! line 78
	fmv	f8, f0	! line 78
	subi	sp, sp, 96	! line 78
	sw	ra, 0(sp)	! line 78
	jal	ra, min_caml_create_float_array	! line 78
	lw	ra, 0(sp)	! line 78
	addi	sp, sp, 96	! line 78
	mv	t0, a0	! line 78
	li	t1, 3	! line 82
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 82
	mv	zero, t1	! line 82
	mv	zero, f0	! line 82
	sw	t0, -96(sp)	! line 82
	mv	tmp, ra	! line 82
	mv	a0, t1	! line 82
	fmv	f8, f0	! line 82
	subi	sp, sp, 104	! line 82
	sw	ra, 0(sp)	! line 82
	jal	ra, min_caml_create_float_array	! line 82
	lw	ra, 0(sp)	! line 82
	addi	sp, sp, 104	! line 82
	mv	t0, a0	! line 82
	li	t1, 3	! line 84
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 84
	mv	zero, t1	! line 84
	mv	zero, f0	! line 84
	sw	t0, -100(sp)	! line 84
	mv	tmp, ra	! line 84
	mv	a0, t1	! line 84
	fmv	f8, f0	! line 84
	subi	sp, sp, 104	! line 84
	sw	ra, 0(sp)	! line 84
	jal	ra, min_caml_create_float_array	! line 84
	lw	ra, 0(sp)	! line 84
	addi	sp, sp, 104	! line 84
	mv	t0, a0	! line 84
	li	t1, 3	! line 86
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 86
	mv	zero, t1	! line 86
	mv	zero, f0	! line 86
	sw	t0, -104(sp)	! line 86
	mv	tmp, ra	! line 86
	mv	a0, t1	! line 86
	fmv	f8, f0	! line 86
	subi	sp, sp, 112	! line 86
	sw	ra, 0(sp)	! line 86
	jal	ra, min_caml_create_float_array	! line 86
	lw	ra, 0(sp)	! line 86
	addi	sp, sp, 112	! line 86
	mv	t0, a0	! line 86
	li	t1, 3	! line 90
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 90
	mv	zero, t1	! line 90
	mv	zero, f0	! line 90
	sw	t0, -108(sp)	! line 90
	mv	tmp, ra	! line 90
	mv	a0, t1	! line 90
	fmv	f8, f0	! line 90
	subi	sp, sp, 112	! line 90
	sw	ra, 0(sp)	! line 90
	jal	ra, min_caml_create_float_array	! line 90
	lw	ra, 0(sp)	! line 90
	addi	sp, sp, 112	! line 90
	mv	t0, a0	! line 90
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 95
	mv	zero, f0	! line 95
	sw	t0, -112(sp)	! line 95
	mv	tmp, ra	! line 95
	mv	a0, zero	! line 95
	fmv	f8, f0	! line 95
	subi	sp, sp, 120	! line 95
	sw	ra, 0(sp)	! line 95
	jal	ra, min_caml_create_float_array	! line 95
	lw	ra, 0(sp)	! line 95
	addi	sp, sp, 120	! line 95
	mv	t1, a0	! line 95
	mv	zero, t1	! line 96
	sw	t1, -116(sp)	! line 96
	mv	tmp, ra	! line 96
	mv	a1, t1	! line 96
	mv	a0, zero	! line 96
	subi	sp, sp, 120	! line 96
	sw	ra, 0(sp)	! line 96
	jal	ra, min_caml_create_array	! line 96
	lw	ra, 0(sp)	! line 96
	addi	sp, sp, 120	! line 96
	mv	t0, a0	! line 96
	mv	t1, hp	! line 97
	addi	hp, hp, 8	! line 97
	sw	t0, 4(t1)	! line 97
	lw	t0, -116(sp)	! line 97
	sw	t0, 0(t1)	! line 97
	mv	zero, t1	! line 97
	mv	tmp, ra	! line 97
	mv	a1, t1	! line 97
	mv	a0, zero	! line 97
	subi	sp, sp, 120	! line 97
	sw	ra, 0(sp)	! line 97
	jal	ra, min_caml_create_array	! line 97
	lw	ra, 0(sp)	! line 97
	addi	sp, sp, 120	! line 97
	mv	t1, a0	! line 97
	li	t0, 5	! line 98
	mv	zero, t0	! line 95-98
	mv	zero, t1	! line 95-98
	mv	tmp, ra	! line 95-98
	mv	a1, t1	! line 95-98
	mv	a0, t0	! line 95-98
	subi	sp, sp, 120	! line 95-98
	sw	ra, 0(sp)	! line 95-98
	jal	ra, min_caml_create_array	! line 95-98
	lw	ra, 0(sp)	! line 95-98
	addi	sp, sp, 120	! line 95-98
	mv	t0, a0	! line 95-98
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 103
	mv	zero, f0	! line 103
	sw	t0, -120(sp)	! line 103
	mv	tmp, ra	! line 103
	mv	a0, zero	! line 103
	fmv	f8, f0	! line 103
	subi	sp, sp, 128	! line 103
	sw	ra, 0(sp)	! line 103
	jal	ra, min_caml_create_float_array	! line 103
	lw	ra, 0(sp)	! line 103
	addi	sp, sp, 128	! line 103
	mv	t0, a0	! line 103
	li	t1, 3	! line 104
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 104
	mv	zero, t1	! line 104
	mv	zero, f0	! line 104
	sw	t0, -124(sp)	! line 104
	mv	tmp, ra	! line 104
	mv	a0, t1	! line 104
	fmv	f8, f0	! line 104
	subi	sp, sp, 128	! line 104
	sw	ra, 0(sp)	! line 104
	jal	ra, min_caml_create_float_array	! line 104
	lw	ra, 0(sp)	! line 104
	addi	sp, sp, 128	! line 104
	mv	t0, a0	! line 104
	li	t1, 60	! line 105
	mv	zero, t1	! line 105
	lw	t2, -124(sp)	! line 105
	mv	zero, t2	! line 105
	sw	t0, -128(sp)	! line 105
	mv	tmp, ra	! line 105
	mv	a1, t2	! line 105
	mv	a0, t1	! line 105
	subi	sp, sp, 136	! line 105
	sw	ra, 0(sp)	! line 105
	jal	ra, min_caml_create_array	! line 105
	lw	ra, 0(sp)	! line 105
	addi	sp, sp, 136	! line 105
	mv	t0, a0	! line 105
	mv	t1, hp	! line 103-106
	addi	hp, hp, 8	! line 103-106
	sw	t0, 4(t1)	! line 103-106
	lw	t2, -128(sp)	! line 103-106
	sw	t2, 0(t1)	! line 103-106
	la	tmp, l.14330
	flw	f0, 0(tmp)	! line 111
	mv	zero, f0	! line 111
	sw	t1, -132(sp)	! line 111
	sw	t0, -136(sp)	! line 111
	mv	tmp, ra	! line 111
	mv	a0, zero	! line 111
	fmv	f8, f0	! line 111
	subi	sp, sp, 144	! line 111
	sw	ra, 0(sp)	! line 111
	jal	ra, min_caml_create_float_array	! line 111
	lw	ra, 0(sp)	! line 111
	addi	sp, sp, 144	! line 111
	mv	t1, a0	! line 111
	mv	zero, t1	! line 112
	sw	t1, -140(sp)	! line 112
	mv	tmp, ra	! line 112
	mv	a1, t1	! line 112
	mv	a0, zero	! line 112
	subi	sp, sp, 144	! line 112
	sw	ra, 0(sp)	! line 112
	jal	ra, min_caml_create_array	! line 112
	lw	ra, 0(sp)	! line 112
	addi	sp, sp, 144	! line 112
	mv	t0, a0	! line 112
	mv	t1, hp	! line 113
	addi	hp, hp, 8	! line 113
	sw	t0, 4(t1)	! line 113
	lw	t0, -140(sp)	! line 113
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
	mv	zero, t1	! line 111-114
	mv	zero, t0	! line 111-114
	mv	tmp, ra	! line 111-114
	mv	a1, t0	! line 111-114
	mv	a0, t1	! line 111-114
	subi	sp, sp, 144	! line 111-114
	sw	ra, 0(sp)	! line 111-114
	jal	ra, min_caml_create_array	! line 111-114
	lw	ra, 0(sp)	! line 111-114
	addi	sp, sp, 144	! line 111-114
	mv	t0, a0	! line 111-114
	li	t1, 1	! line 118
	mv	zero, t1	! line 118
	sw	t0, -144(sp)	! line 118
	mv	tmp, ra	! line 118
	mv	a1, zero	! line 118
	mv	a0, t1	! line 118
	subi	sp, sp, 152	! line 118
	sw	ra, 0(sp)	! line 118
	jal	ra, min_caml_create_array	! line 118
	lw	ra, 0(sp)	! line 118
	addi	sp, sp, 152	! line 118
	mv	t0, a0	! line 118
	la	tmp, l.18054
	flw	f0, 0(tmp)	! line 2
	mv	t1, hp	! line 3-93
	addi	hp, hp, 32	! line 3-93
	la	t2, read_screen_settings.2657
	sw	t2, 0(t1)	! line 3-93
	lw	t2, -16(sp)	! line 3-93
	sw	t2, 28(t1)	! line 3-93
	lw	t3, -108(sp)	! line 3-93
	sw	t3, 24(t1)	! line 3-93
	lw	t4, -104(sp)	! line 3-93
	sw	t4, 20(t1)	! line 3-93
	lw	t5, -100(sp)	! line 3-93
	sw	t5, 16(t1)	! line 3-93
	lw	t6, -12(sp)	! line 3-93
	sw	t6, 12(t1)	! line 3-93
	fsw	f0, 8(t1)	! line 3-93
	mv	t6, hp	! line 473-2189
	addi	hp, hp, 24	! line 473-2189
	la	t7, read_light.2659
	sw	t7, 0(t6)	! line 473-2189
	fsw	f0, 16(t6)	! line 473-2189
	lw	t7, -20(sp)	! line 473-2189
	sw	t7, 8(t6)	! line 473-2189
	lw	a0, -24(sp)	! line 473-2189
	sw	a0, 4(t6)	! line 473-2189
	mv	a1, hp	! line 495-2189
	addi	hp, hp, 16	! line 495-2189
	la	a2, rotate_quadratic_matrix.2661
	sw	a2, 0(a1)	! line 495-2189
	fsw	f0, 8(a1)	! line 495-2189
	mv	a2, hp	! line 536-2189
	addi	hp, hp, 16	! line 536-2189
	la	a3, read_nth_object.2664
	sw	a3, 0(a2)	! line 536-2189
	sw	a1, 8(a2)	! line 536-2189
	lw	a1, -8(sp)	! line 536-2189
	sw	a1, 4(a2)	! line 536-2189
	mv	a3, hp	! line 619-2189
	addi	hp, hp, 16	! line 619-2189
	la	a4, read_object.2666
	sw	a4, 0(a3)	! line 619-2189
	sw	a2, 8(a3)	! line 619-2189
	lw	a4, -4(sp)	! line 619-2189
	sw	a4, 4(a3)	! line 619-2189
	mv	a5, hp	! line 628-2189
	addi	hp, hp, 8	! line 628-2189
	la	a6, read_and_network.2674
	sw	a6, 0(a5)	! line 628-2189
	lw	a6, -32(sp)	! line 628-2189
	sw	a6, 4(a5)	! line 628-2189
	mv	s0, hp	! line 661-2189
	addi	hp, hp, 8	! line 661-2189
	la	s1, solver_rect_surface.2678
	sw	s1, 0(s0)	! line 661-2189
	lw	s1, -44(sp)	! line 661-2189
	sw	s1, 4(s0)	! line 661-2189
	mv	s2, hp	! line 692-2189
	addi	hp, hp, 8	! line 692-2189
	la	s3, solver_surface.2693
	sw	s3, 0(s2)	! line 692-2189
	sw	s1, 4(s2)	! line 692-2189
	mv	s3, hp	! line 715-2189
	addi	hp, hp, 8	! line 715-2189
	la	s4, solver_second.2712
	sw	s4, 0(s3)	! line 715-2189
	sw	s1, 4(s3)	! line 715-2189
	mv	s4, hp	! line 777-2189
	addi	hp, hp, 24	! line 777-2189
	la	s5, solver.2718
	sw	s5, 0(s4)	! line 777-2189
	sw	s3, 16(s4)	! line 777-2189
	sw	s0, 12(s4)	! line 777-2189
	sw	s1, 8(s4)	! line 777-2189
	sw	a1, 4(s4)	! line 777-2189
	mv	s5, hp	! line 794-2189
	addi	hp, hp, 8	! line 794-2189
	la	s6, solver_rect_fast.2722
	sw	s6, 0(s5)	! line 794-2189
	sw	s1, 4(s5)	! line 794-2189
	mv	s6, hp	! line 827-2189
	addi	hp, hp, 8	! line 827-2189
	la	s7, solver_second_fast.2735
	sw	s7, 0(s6)	! line 827-2189
	sw	s1, 4(s6)	! line 827-2189
	mv	s7, hp	! line 856-2189
	addi	hp, hp, 8	! line 856-2189
	la	s8, solver_second_fast2.2752
	sw	s8, 0(s7)	! line 856-2189
	sw	s1, 4(s7)	! line 856-2189
	mv	s8, hp	! line 903-2189
	addi	hp, hp, 8	! line 903-2189
	la	s9, iter_setup_dirvec_constants.2771
	sw	s9, 0(s8)	! line 903-2189
	sw	a1, 4(s8)	! line 903-2189
	mv	s9, hp	! line 1014-2189
	addi	hp, hp, 8	! line 1014-2189
	la	s10, setup_startp_constants.2776
	sw	s10, 0(s9)	! line 1014-2189
	sw	a1, 4(s9)	! line 1014-2189
	mv	s10, hp	! line 1039-2189
	addi	hp, hp, 8	! line 1039-2189
	sw	a5, -148(sp)	! line 1039-2189
	la	a5, check_all_inside.2801
	sw	a5, 0(s10)	! line 1039-2189
	sw	a1, 4(s10)	! line 1039-2189
	mv	a5, hp	! line 1105-2189
	addi	hp, hp, 40	! line 1105-2189
	sw	t6, -152(sp)	! line 1105-2189
	la	t6, shadow_check_and_group.2807
	sw	t6, 0(a5)	! line 1105-2189
	lw	t6, -128(sp)	! line 1105-2189
	sw	t6, 36(a5)	! line 1105-2189
	sw	s6, 32(a5)	! line 1105-2189
	sw	s5, 28(a5)	! line 1105-2189
	sw	s1, 24(a5)	! line 1105-2189
	sw	a1, 20(a5)	! line 1105-2189
	sw	t7, 16(a5)	! line 1105-2189
	sw	a2, -156(sp)	! line 1105-2189
	lw	a2, -56(sp)	! line 1105-2189
	sw	a2, 12(a5)	! line 1105-2189
	sw	a3, -160(sp)	! line 1105-2189
	lw	a3, -136(sp)	! line 1105-2189
	sw	a3, 8(a5)	! line 1105-2189
	sw	s10, 4(a5)	! line 1105-2189
	sw	t1, -164(sp)	! line 1135-2189
	mv	t1, hp	! line 1135-2189
	addi	hp, hp, 16	! line 1135-2189
	sw	s8, -168(sp)	! line 1135-2189
	la	s8, shadow_check_one_or_group.2810
	sw	s8, 0(t1)	! line 1135-2189
	sw	a5, 8(t1)	! line 1135-2189
	sw	a6, 4(t1)	! line 1135-2189
	mv	s8, hp	! line 1150-2189
	addi	hp, hp, 48	! line 1150-2189
	la	t4, shadow_check_one_or_matrix.2813
	sw	t4, 0(s8)	! line 1150-2189
	sw	t6, 40(s8)	! line 1150-2189
	sw	s6, 36(s8)	! line 1150-2189
	sw	s5, 32(s8)	! line 1150-2189
	sw	s1, 28(s8)	! line 1150-2189
	sw	t1, 24(s8)	! line 1150-2189
	sw	a5, 20(s8)	! line 1150-2189
	sw	a1, 16(s8)	! line 1150-2189
	sw	a2, 12(s8)	! line 1150-2189
	sw	a3, 8(s8)	! line 1150-2189
	sw	a6, 4(s8)	! line 1150-2189
	mv	t1, hp	! line 1184-2189
	addi	hp, hp, 48	! line 1184-2189
	la	t4, solve_each_element.2816
	sw	t4, 0(t1)	! line 1184-2189
	lw	t4, -52(sp)	! line 1184-2189
	sw	t4, 44(t1)	! line 1184-2189
	lw	a3, -92(sp)	! line 1184-2189
	sw	a3, 40(t1)	! line 1184-2189
	sw	s2, 36(t1)	! line 1184-2189
	sw	s3, 32(t1)	! line 1184-2189
	sw	s0, 28(t1)	! line 1184-2189
	sw	s1, 24(t1)	! line 1184-2189
	sw	a1, 20(t1)	! line 1184-2189
	lw	a5, -48(sp)	! line 1184-2189
	sw	a5, 16(t1)	! line 1184-2189
	sw	a2, 12(t1)	! line 1184-2189
	lw	s6, -60(sp)	! line 1184-2189
	sw	s6, 8(t1)	! line 1184-2189
	sw	s10, 4(t1)	! line 1184-2189
	mv	t6, hp	! line 1225-2189
	addi	hp, hp, 16	! line 1225-2189
	la	t3, solve_one_or_network.2820
	sw	t3, 0(t6)	! line 1225-2189
	sw	t1, 8(t6)	! line 1225-2189
	sw	a6, 4(t6)	! line 1225-2189
	mv	t3, hp	! line 1235-2189
	addi	hp, hp, 48	! line 1235-2189
	la	t5, trace_or_matrix.2824
	sw	t5, 0(t3)	! line 1235-2189
	sw	t4, 44(t3)	! line 1235-2189
	sw	a3, 40(t3)	! line 1235-2189
	sw	s2, 36(t3)	! line 1235-2189
	sw	s3, 32(t3)	! line 1235-2189
	sw	s0, 28(t3)	! line 1235-2189
	sw	s1, 24(t3)	! line 1235-2189
	sw	s4, 20(t3)	! line 1235-2189
	sw	t6, 16(t3)	! line 1235-2189
	sw	t1, 12(t3)	! line 1235-2189
	sw	a1, 8(t3)	! line 1235-2189
	sw	a6, 4(t3)	! line 1235-2189
	mv	t1, hp	! line 1262-2189
	addi	hp, hp, 48	! line 1262-2189
	la	t5, solve_each_element_fast.2830
	sw	t5, 0(t1)	! line 1262-2189
	sw	t4, 40(t1)	! line 1262-2189
	lw	t5, -96(sp)	! line 1262-2189
	sw	t5, 36(t1)	! line 1262-2189
	sw	s7, 32(t1)	! line 1262-2189
	sw	s5, 28(t1)	! line 1262-2189
	sw	s1, 24(t1)	! line 1262-2189
	sw	a1, 20(t1)	! line 1262-2189
	sw	a5, 16(t1)	! line 1262-2189
	sw	a2, 12(t1)	! line 1262-2189
	sw	s6, 8(t1)	! line 1262-2189
	sw	s10, 4(t1)	! line 1262-2189
	mv	t6, hp	! line 1316-2189
	addi	hp, hp, 16	! line 1316-2189
	la	s0, solve_one_or_network_fast.2834
	sw	s0, 0(t6)	! line 1316-2189
	sw	t1, 8(t6)	! line 1316-2189
	sw	a6, 4(t6)	! line 1316-2189
	mv	s0, hp	! line 1326-2189
	addi	hp, hp, 40	! line 1326-2189
	la	s2, trace_or_matrix_fast.2838
	sw	s2, 0(s0)	! line 1326-2189
	sw	t4, 32(s0)	! line 1326-2189
	sw	s7, 28(s0)	! line 1326-2189
	sw	s5, 24(s0)	! line 1326-2189
	sw	s1, 20(s0)	! line 1326-2189
	sw	t6, 16(s0)	! line 1326-2189
	sw	t1, 12(s0)	! line 1326-2189
	sw	a1, 8(s0)	! line 1326-2189
	sw	a6, 4(s0)	! line 1326-2189
	mv	s2, hp	! line 1350-2189
	addi	hp, hp, 48	! line 1350-2189
	la	s3, judge_intersection_fast.2842
	sw	s3, 0(s2)	! line 1350-2189
	sw	s0, 40(s2)	! line 1350-2189
	sw	t4, 36(s2)	! line 1350-2189
	sw	s7, 32(s2)	! line 1350-2189
	sw	s5, 28(s2)	! line 1350-2189
	sw	s1, 24(s2)	! line 1350-2189
	sw	t6, 20(s2)	! line 1350-2189
	sw	t1, 16(s2)	! line 1350-2189
	lw	t1, -40(sp)	! line 1350-2189
	sw	t1, 12(s2)	! line 1350-2189
	sw	a1, 8(s2)	! line 1350-2189
	sw	a6, 4(s2)	! line 1350-2189
	mv	t6, hp	! line 1369-2189
	addi	hp, hp, 16	! line 1369-2189
	la	a6, get_nvector_second.2848
	sw	a6, 0(t6)	! line 1369-2189
	lw	a6, -64(sp)	! line 1369-2189
	sw	a6, 8(t6)	! line 1369-2189
	sw	a2, 4(t6)	! line 1369-2189
	mv	s1, hp	! line 1407-2189
	addi	hp, hp, 16	! line 1407-2189
	la	s3, get_nvector.2850
	sw	s3, 0(s1)	! line 1407-2189
	sw	a6, 12(s1)	! line 1407-2189
	sw	a5, 8(s1)	! line 1407-2189
	sw	t6, 4(s1)	! line 1407-2189
	mv	s3, hp	! line 1421-2189
	addi	hp, hp, 16	! line 1421-2189
	la	s4, utexture.2853
	sw	s4, 0(s3)	! line 1421-2189
	lw	s4, -68(sp)	! line 1421-2189
	sw	s4, 12(s3)	! line 1421-2189
	fsw	f0, 8(s3)	! line 1421-2189
	mv	s5, hp	! line 1497-2189
	addi	hp, hp, 48	! line 1497-2189
	la	s7, trace_reflections.2860
	sw	s7, 0(s5)	! line 1497-2189
	sw	s0, 40(s5)	! line 1497-2189
	sw	t4, 36(s5)	! line 1497-2189
	sw	s4, 32(s5)	! line 1497-2189
	sw	s8, 28(s5)	! line 1497-2189
	lw	s7, -76(sp)	! line 1497-2189
	sw	s7, 24(s5)	! line 1497-2189
	lw	s10, -144(sp)	! line 1497-2189
	sw	s10, 20(s5)	! line 1497-2189
	sw	t1, 16(s5)	! line 1497-2189
	sw	a6, 12(s5)	! line 1497-2189
	sw	a5, 8(s5)	! line 1497-2189
	sw	s6, 4(s5)	! line 1497-2189
	mv	s10, hp	! line 1541-2189
	addi	hp, hp, 88	! line 1541-2189
	la	t2, trace_ray.2865
	sw	t2, 0(s10)	! line 1541-2189
	sw	s3, 84(s10)	! line 1541-2189
	sw	s5, 80(s10)	! line 1541-2189
	sw	t3, 76(s10)	! line 1541-2189
	sw	t4, 72(s10)	! line 1541-2189
	sw	s4, 68(s10)	! line 1541-2189
	sw	t5, 64(s10)	! line 1541-2189
	sw	a3, 60(s10)	! line 1541-2189
	sw	s8, 56(s10)	! line 1541-2189
	sw	s9, 52(s10)	! line 1541-2189
	sw	s7, 48(s10)	! line 1541-2189
	sw	t1, 44(s10)	! line 1541-2189
	sw	a1, 40(s10)	! line 1541-2189
	sw	a6, 36(s10)	! line 1541-2189
	sw	t0, 32(s10)	! line 1541-2189
	sw	a4, 28(s10)	! line 1541-2189
	sw	t7, 24(s10)	! line 1541-2189
	sw	a5, 20(s10)	! line 1541-2189
	sw	a2, 16(s10)	! line 1541-2189
	sw	s6, 12(s10)	! line 1541-2189
	sw	t6, 8(s10)	! line 1541-2189
	sw	a0, 4(s10)	! line 1541-2189
	mv	t2, hp	! line 1631-2189
	addi	hp, hp, 64	! line 1631-2189
	la	t3, trace_diffuse_ray.2871
	sw	t3, 0(t2)	! line 1631-2189
	sw	s3, 56(t2)	! line 1631-2189
	sw	s0, 52(t2)	! line 1631-2189
	sw	t4, 48(t2)	! line 1631-2189
	sw	s4, 44(t2)	! line 1631-2189
	sw	s8, 40(t2)	! line 1631-2189
	sw	t1, 36(t2)	! line 1631-2189
	sw	a1, 32(t2)	! line 1631-2189
	sw	a6, 28(t2)	! line 1631-2189
	sw	t7, 24(t2)	! line 1631-2189
	sw	a5, 20(t2)	! line 1631-2189
	sw	a2, 16(t2)	! line 1631-2189
	sw	s6, 12(t2)	! line 1631-2189
	sw	t6, 8(t2)	! line 1631-2189
	lw	t3, -72(sp)	! line 1631-2189
	sw	t3, 4(t2)	! line 1631-2189
	mv	t4, hp	! line 1649-2189
	addi	hp, hp, 56	! line 1649-2189
	la	t6, iter_trace_diffuse_rays.2874
	sw	t6, 0(t4)	! line 1649-2189
	sw	s3, 52(t4)	! line 1649-2189
	sw	t2, 48(t4)	! line 1649-2189
	sw	s4, 44(t4)	! line 1649-2189
	sw	s8, 40(t4)	! line 1649-2189
	sw	t1, 36(t4)	! line 1649-2189
	sw	a1, 32(t4)	! line 1649-2189
	sw	a6, 28(t4)	! line 1649-2189
	sw	t7, 24(t4)	! line 1649-2189
	sw	s2, 20(t4)	! line 1649-2189
	sw	a2, 16(t4)	! line 1649-2189
	sw	s6, 12(t4)	! line 1649-2189
	sw	s1, 8(t4)	! line 1649-2189
	sw	t3, 4(t4)	! line 1649-2189
	mv	t6, hp	! line 1664-2189
	addi	hp, hp, 24	! line 1664-2189
	la	a0, trace_diffuse_ray_80percent.2883
	sw	a0, 0(t6)	! line 1664-2189
	sw	t5, 20(t6)	! line 1664-2189
	sw	s9, 16(t6)	! line 1664-2189
	sw	a4, 12(t6)	! line 1664-2189
	sw	t4, 8(t6)	! line 1664-2189
	lw	a0, -120(sp)	! line 1664-2189
	sw	a0, 4(t6)	! line 1664-2189
	mv	a2, hp	! line 1697-2189
	addi	hp, hp, 40	! line 1697-2189
	la	a5, calc_diffuse_using_1point.2887
	sw	a5, 0(a2)	! line 1697-2189
	sw	t2, 32(a2)	! line 1697-2189
	sw	t5, 28(a2)	! line 1697-2189
	sw	s9, 24(a2)	! line 1697-2189
	sw	s7, 20(a2)	! line 1697-2189
	sw	a4, 16(a2)	! line 1697-2189
	sw	t4, 12(a2)	! line 1697-2189
	sw	a0, 8(a2)	! line 1697-2189
	sw	t3, 4(a2)	! line 1697-2189
	mv	a5, hp	! line 1715-2189
	addi	hp, hp, 16	! line 1715-2189
	la	a6, calc_diffuse_using_5points.2890
	sw	a6, 0(a5)	! line 1715-2189
	sw	s7, 8(a5)	! line 1715-2189
	sw	t3, 4(a5)	! line 1715-2189
	mv	a6, hp	! line 1735-2189
	addi	hp, hp, 24	! line 1735-2189
	la	s0, do_without_neighbors.2896
	sw	s0, 0(a6)	! line 1735-2189
	sw	t6, 16(a6)	! line 1735-2189
	sw	s7, 12(a6)	! line 1735-2189
	sw	t3, 8(a6)	! line 1735-2189
	sw	a2, 4(a6)	! line 1735-2189
	mv	t6, hp	! line 1750-2189
	addi	hp, hp, 16	! line 1750-2189
	la	s0, try_exploit_neighbors.2912
	sw	s0, 0(t6)	! line 1750-2189
	sw	a6, 12(t6)	! line 1750-2189
	sw	a5, 8(t6)	! line 1750-2189
	sw	a2, 4(t6)	! line 1750-2189
	mv	s0, hp	! line 1809-2189
	addi	hp, hp, 8	! line 1809-2189
	la	s1, write_rgb.2925
	sw	s1, 0(s0)	! line 1809-2189
	sw	s7, 4(s0)	! line 1809-2189
	mv	s1, hp	! line 1855-2189
	addi	hp, hp, 32	! line 1855-2189
	la	s2, pretrace_diffuse_rays.2927
	sw	s2, 0(s1)	! line 1855-2189
	sw	t2, 28(s1)	! line 1855-2189
	sw	t5, 24(s1)	! line 1855-2189
	sw	s9, 20(s1)	! line 1855-2189
	sw	a4, 16(s1)	! line 1855-2189
	sw	t4, 12(s1)	! line 1855-2189
	sw	a0, 8(s1)	! line 1855-2189
	sw	t3, 4(s1)	! line 1855-2189
	mv	s2, hp	! line 1884-2189
	addi	hp, hp, 72	! line 1884-2189
	la	s3, pretrace_pixels.2930
	sw	s3, 0(s2)	! line 1884-2189
	lw	s3, -16(sp)	! line 1884-2189
	sw	s3, 64(s2)	! line 1884-2189
	sw	s10, 60(s2)	! line 1884-2189
	sw	t2, 56(s2)	! line 1884-2189
	sw	t5, 52(s2)	! line 1884-2189
	sw	a3, 48(s2)	! line 1884-2189
	sw	s9, 44(s2)	! line 1884-2189
	lw	t2, -100(sp)	! line 1884-2189
	sw	t2, 40(s2)	! line 1884-2189
	lw	t2, -88(sp)	! line 1884-2189
	sw	t2, 36(s2)	! line 1884-2189
	sw	s7, 32(s2)	! line 1884-2189
	lw	t5, -112(sp)	! line 1884-2189
	sw	t5, 28(s2)	! line 1884-2189
	sw	s1, 24(s2)	! line 1884-2189
	sw	a4, 20(s2)	! line 1884-2189
	sw	t4, 16(s2)	! line 1884-2189
	lw	t4, -84(sp)	! line 1884-2189
	sw	t4, 12(s2)	! line 1884-2189
	sw	a0, 8(s2)	! line 1884-2189
	sw	t3, 4(s2)	! line 1884-2189
	mv	t3, hp	! line 1909-2189
	addi	hp, hp, 32	! line 1909-2189
	la	t5, scan_pixel.2941
	sw	t5, 0(t3)	! line 1909-2189
	sw	s0, 28(t3)	! line 1909-2189
	sw	t6, 24(t3)	! line 1909-2189
	sw	s7, 20(t3)	! line 1909-2189
	lw	t5, -80(sp)	! line 1909-2189
	sw	t5, 16(t3)	! line 1909-2189
	sw	a6, 12(t3)	! line 1909-2189
	sw	a5, 8(t3)	! line 1909-2189
	sw	a2, 4(t3)	! line 1909-2189
	mv	a2, hp	! line 1943-2189
	addi	hp, hp, 48	! line 1943-2189
	la	a3, scan_line.2948
	sw	a3, 0(a2)	! line 1943-2189
	sw	s0, 44(a2)	! line 1943-2189
	sw	t6, 40(a2)	! line 1943-2189
	lw	t6, -108(sp)	! line 1943-2189
	sw	t6, 36(a2)	! line 1943-2189
	lw	a3, -104(sp)	! line 1943-2189
	sw	a3, 32(a2)	! line 1943-2189
	sw	t3, 28(a2)	! line 1943-2189
	sw	t2, 24(a2)	! line 1943-2189
	sw	s7, 20(a2)	! line 1943-2189
	sw	s2, 16(a2)	! line 1943-2189
	sw	t5, 12(a2)	! line 1943-2189
	sw	t4, 8(a2)	! line 1943-2189
	sw	a6, 4(a2)	! line 1943-2189
	mv	a5, hp	! line 1959-2189
	addi	hp, hp, 16	! line 1959-2189
	la	a6, calc_dirvec.2969
	sw	a6, 0(a5)	! line 1959-2189
	fsw	f0, 8(a5)	! line 1959-2189
	sw	a0, 4(a5)	! line 1959-2189
	mv	a6, hp	! line 2037-2189
	addi	hp, hp, 8	! line 2037-2189
	la	s0, calc_dirvecs.2977
	sw	s0, 0(a6)	! line 2037-2189
	sw	a5, 4(a6)	! line 2037-2189
	mv	a5, hp	! line 2051-2189
	addi	hp, hp, 8	! line 2051-2189
	la	s0, calc_dirvec_rows.2982
	sw	s0, 0(a5)	! line 2051-2189
	sw	a6, 4(a5)	! line 2051-2189
	mv	a6, hp	! line 2062-2189
	addi	hp, hp, 8	! line 2062-2189
	la	s0, create_dirvec_elements.2988
	sw	s0, 0(a6)	! line 2062-2189
	sw	a4, 4(a6)	! line 2062-2189
	mv	s0, hp	! line 2075-2189
	addi	hp, hp, 16	! line 2075-2189
	la	s1, create_dirvecs.2991
	sw	s1, 0(s0)	! line 2075-2189
	sw	a4, 12(s0)	! line 2075-2189
	sw	a0, 8(s0)	! line 2075-2189
	sw	a6, 4(s0)	! line 2075-2189
	mv	a6, hp	! line 2085-2189
	addi	hp, hp, 16	! line 2085-2189
	la	s1, init_dirvec_constants.2993
	sw	s1, 0(a6)	! line 2085-2189
	sw	a1, 12(a6)	! line 2085-2189
	sw	a4, 8(a6)	! line 2085-2189
	lw	s1, -168(sp)	! line 2085-2189
	sw	s1, 4(a6)	! line 2085-2189
	mv	s3, hp	! line 2092-2189
	addi	hp, hp, 24	! line 2092-2189
	la	s4, init_vecset_constants.2996
	sw	s4, 0(s3)	! line 2092-2189
	sw	a1, 20(s3)	! line 2092-2189
	sw	a4, 16(s3)	! line 2092-2189
	sw	s1, 12(s3)	! line 2092-2189
	sw	a6, 8(s3)	! line 2092-2189
	sw	a0, 4(s3)	! line 2092-2189
	mv	s4, hp	! line 2099-2189
	addi	hp, hp, 32	! line 2099-2189
	la	s5, setup_rect_reflection.3007
	sw	s5, 0(s4)	! line 2099-2189
	lw	s5, -144(sp)	! line 2099-2189
	sw	s5, 24(s4)	! line 2099-2189
	sw	a1, 20(s4)	! line 2099-2189
	sw	t0, 16(s4)	! line 2099-2189
	sw	a4, 12(s4)	! line 2099-2189
	sw	t7, 8(s4)	! line 2099-2189
	sw	s1, 4(s4)	! line 2099-2189
	mv	s6, hp	! line 2131-2189
	addi	hp, hp, 32	! line 2131-2189
	la	s7, setup_surface_reflection.3010
	sw	s7, 0(s6)	! line 2131-2189
	sw	s5, 24(s6)	! line 2131-2189
	sw	a1, 20(s6)	! line 2131-2189
	sw	t0, 16(s6)	! line 2131-2189
	sw	a4, 12(s6)	! line 2131-2189
	sw	t7, 8(s6)	! line 2131-2189
	sw	s1, 4(s6)	! line 2131-2189
	mv	t0, hp	! line 2146-2189
	addi	hp, hp, 112	! line 2146-2189
	la	s5, rt.3015
	sw	s5, 0(t0)	! line 2146-2189
	lw	s5, -128(sp)	! line 2146-2189
	sw	s5, 108(t0)	! line 2146-2189
	sw	s6, 104(t0)	! line 2146-2189
	sw	s4, 100(t0)	! line 2146-2189
	sw	t6, 96(t0)	! line 2146-2189
	sw	a3, 92(t0)	! line 2146-2189
	sw	t3, 88(t0)	! line 2146-2189
	sw	t2, 84(t0)	! line 2146-2189
	sw	a2, 80(t0)	! line 2146-2189
	lw	t2, -164(sp)	! line 2146-2189
	sw	t2, 76(t0)	! line 2146-2189
	lw	t2, -160(sp)	! line 2146-2189
	sw	t2, 72(t0)	! line 2146-2189
	lw	t2, -156(sp)	! line 2146-2189
	sw	t2, 68(t0)	! line 2146-2189
	lw	t2, -152(sp)	! line 2146-2189
	sw	t2, 64(t0)	! line 2146-2189
	lw	t2, -148(sp)	! line 2146-2189
	sw	t2, 60(t0)	! line 2146-2189
	sw	s2, 56(t0)	! line 2146-2189
	sw	t1, 52(t0)	! line 2146-2189
	sw	a1, 48(t0)	! line 2146-2189
	sw	a4, 44(t0)	! line 2146-2189
	lw	t1, -132(sp)	! line 2146-2189
	sw	t1, 40(t0)	! line 2146-2189
	sw	t7, 36(t0)	! line 2146-2189
	sw	s1, 32(t0)	! line 2146-2189
	sw	s3, 28(t0)	! line 2146-2189
	sw	a6, 24(t0)	! line 2146-2189
	sw	t5, 20(t0)	! line 2146-2189
	sw	t4, 16(t0)	! line 2146-2189
	sw	a0, 12(t0)	! line 2146-2189
	sw	s0, 8(t0)	! line 2146-2189
	sw	a5, 4(t0)	! line 2146-2189
	li	t1, 32	! line 2187
	li	t2, 3	! line 2187
	mv	zero, t1	! line 2187
	mv	zero, t1	! line 2187
	mv	zero, t2	! line 2187
	mv	a2, t2	! line 2187
	mv	a1, t1	! line 2187
	mv	a0, t1	! line 2187
	mv	a6, t0	! line 2187
	subi	sp, sp, 176	! line 2187
	sw	ra, 0(sp)	! line 2187
	lw	tmp, 0(a6)	! line 2187
	jalr	ra, tmp, 0	! line 2187
	lw	ra, 0(sp)	! line 2187
	addi	sp, sp, 176	! line 2187
#	main program ends
	lw ra, 0(sp)
	addi sp, sp, 4
	ret
