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
	flw	f1, 0(tmp)	! block 1
	fless	t0, f1, f0	! block 1
	bne	t0, zero, beq_else.20915	
	la	tmp, l.14332	
	flw	f2, 0(tmp)	! block 2
	fadd	f0, f2, f0	! block 2
	fless	t0, f1, f0	! block 2
	bne	t0, zero, beq_else.20916	
	fadd	f0, f2, f0	! block 4
	fless	t0, f1, f0	! block 4
	bne	t0, zero, beq_else.20917	
	fadd	f0, f2, f0	! block 6
	fless	t0, f1, f0	! block 6
	bne	t0, zero, beq_else.20918	
	fadd	f0, f2, f0	! block 8
	jal	zero, normalize.2484	! block 8
beq_else.20918:
	fless	t0, f2, f0	! block 9
	bne	t0, zero, beq_else.20919	
	ret
beq_else.20919:
	fsub	f0, f0, f2	! block 11
	jal	zero, normalize.2484	! block 11
beq_else.20917:
	fless	t0, f2, f0	! block 7
	bne	t0, zero, beq_else.20920	
	ret
beq_else.20920:
	fsub	f0, f0, f2	! block 13
	fless	t0, f1, f0	! block 13
	bne	t0, zero, beq_else.20921	
	fadd	f0, f0, f2	! block 14
	jal	zero, normalize.2484	! block 14
beq_else.20921:
	fless	t0, f2, f0	! block 15
	bne	t0, zero, beq_else.20922	
	ret
beq_else.20922:
	fsub	f0, f0, f2	! block 17
	jal	zero, normalize.2484	! block 17
beq_else.20916:
	fless	t0, f2, f0	! block 5
	bne	t0, zero, beq_else.20923	
	ret
beq_else.20923:
	fsub	f0, f0, f2	! block 19
	fless	t0, f1, f0	! block 19
	bne	t0, zero, beq_else.20924	
	fadd	f0, f0, f2	! block 20
	fless	t0, f1, f0	! block 20
	bne	t0, zero, beq_else.20925	
	fadd	f0, f2, f0	! block 22
	jal	zero, normalize.2484	! block 22
beq_else.20925:
	fless	t0, f2, f0	! block 23
	bne	t0, zero, beq_else.20926	
	ret
beq_else.20926:
	fsub	f0, f0, f2	! block 25
	jal	zero, normalize.2484	! block 25
beq_else.20924:
	fless	t0, f2, f0	! block 21
	bne	t0, zero, beq_else.20927	
	ret
beq_else.20927:
	fsub	f0, f0, f2	! block 27
	fless	t0, f1, f0	! block 27
	bne	t0, zero, beq_else.20928	
	fadd	f0, f0, f2	! block 28
	jal	zero, normalize.2484	! block 28
beq_else.20928:
	fless	t0, f2, f0	! block 29
	bne	t0, zero, beq_else.20929	
	ret
beq_else.20929:
	fsub	f0, f0, f2	! block 31
	jal	zero, normalize.2484	! block 31
beq_else.20915:
	la	tmp, l.14332	
	flw	f2, 0(tmp)	! block 3
	fless	t0, f2, f0	! block 3
	bne	t0, zero, beq_else.20930	
	ret
beq_else.20930:
	fsub	f0, f0, f2	! block 33
	fless	t0, f1, f0	! block 33
	bne	t0, zero, beq_else.20931	
	fadd	f0, f2, f0	! block 34
	fless	t0, f1, f0	! block 34
	bne	t0, zero, beq_else.20932	
	fadd	f0, f2, f0	! block 36
	fless	t0, f1, f0	! block 36
	bne	t0, zero, beq_else.20933	
	fadd	f0, f2, f0	! block 38
	jal	zero, normalize.2484	! block 38
beq_else.20933:
	fless	t0, f2, f0	! block 39
	bne	t0, zero, beq_else.20934	
	ret
beq_else.20934:
	fsub	f0, f0, f2	! block 41
	jal	zero, normalize.2484	! block 41
beq_else.20932:
	fless	t0, f2, f0	! block 37
	bne	t0, zero, beq_else.20935	
	ret
beq_else.20935:
	fsub	f0, f0, f2	! block 43
	fless	t0, f1, f0	! block 43
	bne	t0, zero, beq_else.20936	
	fadd	f0, f2, f0	! block 44
	jal	zero, normalize.2484	! block 44
beq_else.20936:
	fless	t0, f2, f0	! block 45
	bne	t0, zero, beq_else.20937	
	ret
beq_else.20937:
	fsub	f0, f0, f2	! block 47
	jal	zero, normalize.2484	! block 47
beq_else.20931:
	fless	t0, f2, f0	! block 35
	bne	t0, zero, beq_else.20938	
	ret
beq_else.20938:
	fsub	f0, f0, f2	! block 49
	fless	t0, f1, f0	! block 49
	bne	t0, zero, beq_else.20939	
	fadd	f0, f2, f0	! block 50
	fless	t0, f1, f0	! block 50
	bne	t0, zero, beq_else.20940	
	fadd	f0, f2, f0	! block 52
	jal	zero, normalize.2484	! block 52
beq_else.20940:
	fless	t0, f2, f0	! block 53
	bne	t0, zero, beq_else.20941	
	ret
beq_else.20941:
	fsub	f0, f0, f2	! block 55
	jal	zero, normalize.2484	! block 55
beq_else.20939:
	fless	t0, f2, f0	! block 51
	bne	t0, zero, beq_else.20942	
	ret
beq_else.20942:
	fsub	f0, f0, f2	! block 57
	fless	t0, f1, f0	! block 57
	bne	t0, zero, beq_else.20943	
	fadd	f0, f2, f0	! block 58
	jal	zero, normalize.2484	! block 58
beq_else.20943:
	fless	t0, f2, f0	! block 59
	bne	t0, zero, beq_else.20944	
	ret
beq_else.20944:
	fsub	f0, f0, f2	! block 61
	jal	zero, normalize.2484	! block 61
sin_reduce_to_pi_quarter.2486:
	la	tmp, l.14362	
	flw	f1, 0(tmp)	! block 1
	fless	t0, f0, f1	! block 1
	bne	t0, zero, beq_else.20945	
	la	tmp, l.14372	
	flw	f1, 0(tmp)	! block 2
	fsub	f0, f1, f0	! block 2
	fmul	f5, f0, f0	! block 2
	fmul	f4, f5, f5	! block 2
	fmul	f3, f5, f4	! block 2
	fmul	f2, f4, f4	! block 2
	la	tmp, l.14373	
	flw	f1, 0(tmp)	! block 2
	la	tmp, l.14374	
	flw	f0, 0(tmp)	! block 2
	finv	f0, f0	! block 2
	fmul	f0, f5, f0	! block 2
	fsub	f1, f1, f0	! block 2
	la	tmp, l.14376	
	flw	f0, 0(tmp)	! block 2
	finv	f0, f0	! block 2
	fmul	f0, f4, f0	! block 2
	fadd	f1, f1, f0	! block 2
	la	tmp, l.14378	
	flw	f0, 0(tmp)	! block 2
	finv	f0, f0	! block 2
	fmul	f0, f3, f0	! block 2
	fsub	f1, f1, f0	! block 2
	la	tmp, l.14380	
	flw	f0, 0(tmp)	! block 2
	finv	f0, f0	! block 2
	fmul	f0, f2, f0	! block 2
	fadd	f0, f1, f0	! block 2
	ret
beq_else.20945:
	fmul	f1, f0, f0	! block 3
	fmul	f5, f0, f1	! block 3
	fmul	f4, f1, f5	! block 3
	fmul	f3, f1, f4	! block 3
	fmul	f2, f1, f3	! block 3
	la	tmp, l.14364	
	flw	f1, 0(tmp)	! block 3
	finv	f1, f1	! block 3
	fmul	f1, f5, f1	! block 3
	fsub	f1, f0, f1	! block 3
	la	tmp, l.14366	
	flw	f0, 0(tmp)	! block 3
	finv	f0, f0	! block 3
	fmul	f0, f4, f0	! block 3
	fadd	f1, f1, f0	! block 3
	la	tmp, l.14368	
	flw	f0, 0(tmp)	! block 3
	finv	f0, f0	! block 3
	fmul	f0, f3, f0	! block 3
	fsub	f1, f1, f0	! block 3
	la	tmp, l.14370	
	flw	f0, 0(tmp)	! block 3
	finv	f0, f0	! block 3
	fmul	f0, f2, f0	! block 3
	fadd	f0, f1, f0	! block 3
	ret
cos_reduce_to_pi_quarter.2494:
	la	tmp, l.14362	
	flw	f1, 0(tmp)	! block 1
	fless	t0, f0, f1	! block 1
	bne	t0, zero, beq_else.20946	
	la	tmp, l.14372	
	flw	f1, 0(tmp)	! block 2
	fsub	f5, f1, f0	! block 2
	fmul	f0, f5, f5	! block 2
	fmul	f1, f5, f0	! block 2
	fmul	f4, f0, f1	! block 2
	fmul	f3, f0, f4	! block 2
	fmul	f2, f0, f3	! block 2
	la	tmp, l.14364	
	flw	f0, 0(tmp)	! block 2
	finv	f0, f0	! block 2
	fmul	f0, f1, f0	! block 2
	fsub	f1, f5, f0	! block 2
	la	tmp, l.14366	
	flw	f0, 0(tmp)	! block 2
	finv	f0, f0	! block 2
	fmul	f0, f4, f0	! block 2
	fadd	f1, f1, f0	! block 2
	la	tmp, l.14368	
	flw	f0, 0(tmp)	! block 2
	finv	f0, f0	! block 2
	fmul	f0, f3, f0	! block 2
	fsub	f1, f1, f0	! block 2
	la	tmp, l.14370	
	flw	f0, 0(tmp)	! block 2
	finv	f0, f0	! block 2
	fmul	f0, f2, f0	! block 2
	fadd	f0, f1, f0	! block 2
	ret
beq_else.20946:
	fmul	f5, f0, f0	! block 3
	fmul	f4, f5, f5	! block 3
	fmul	f3, f5, f4	! block 3
	fmul	f2, f4, f4	! block 3
	la	tmp, l.14373	
	flw	f1, 0(tmp)	! block 3
	la	tmp, l.14374	
	flw	f0, 0(tmp)	! block 3
	finv	f0, f0	! block 3
	fmul	f0, f5, f0	! block 3
	fsub	f1, f1, f0	! block 3
	la	tmp, l.14376	
	flw	f0, 0(tmp)	! block 3
	finv	f0, f0	! block 3
	fmul	f0, f4, f0	! block 3
	fadd	f1, f1, f0	! block 3
	la	tmp, l.14378	
	flw	f0, 0(tmp)	! block 3
	finv	f0, f0	! block 3
	fmul	f0, f3, f0	! block 3
	fsub	f1, f1, f0	! block 3
	la	tmp, l.14380	
	flw	f0, 0(tmp)	! block 3
	finv	f0, f0	! block 3
	fmul	f0, f2, f0	! block 3
	fadd	f0, f1, f0	! block 3
	ret
atan_reduce.2502:
	la	tmp, l.14391	
	flw	f1, 0(tmp)	! block 1
	fless	t0, f0, f1	! block 1
	bne	t0, zero, beq_else.20947	
	la	tmp, l.14372	
	flw	f2, 0(tmp)	! block 2
	la	tmp, l.14373	
	flw	f1, 0(tmp)	! block 2
	finv	f0, f0	! block 2
	fmul	f1, f1, f0	! block 2
	fmul	f0, f1, f1	! block 2
	fmul	f6, f1, f0	! block 2
	fmul	f5, f0, f6	! block 2
	fmul	f4, f0, f5	! block 2
	fmul	f3, f0, f4	! block 2
	la	tmp, l.14395	
	flw	f0, 0(tmp)	! block 2
	finv	f0, f0	! block 2
	fmul	f0, f6, f0	! block 2
	fsub	f1, f1, f0	! block 2
	la	tmp, l.14397	
	flw	f0, 0(tmp)	! block 2
	finv	f0, f0	! block 2
	fmul	f0, f5, f0	! block 2
	fadd	f1, f1, f0	! block 2
	la	tmp, l.14399	
	flw	f0, 0(tmp)	! block 2
	finv	f0, f0	! block 2
	fmul	f0, f4, f0	! block 2
	fsub	f1, f1, f0	! block 2
	la	tmp, l.14401	
	flw	f0, 0(tmp)	! block 2
	finv	f0, f0	! block 2
	fmul	f0, f3, f0	! block 2
	fadd	f0, f1, f0	! block 2
	fsub	f0, f2, f0	! block 2
	ret
beq_else.20947:
	la	tmp, l.14393	
	flw	f1, 0(tmp)	! block 3
	fless	t0, f0, f1	! block 3
	bne	t0, zero, beq_else.20948	
	la	tmp, l.14362	
	flw	f2, 0(tmp)	! block 4
	la	tmp, l.14373	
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
	la	tmp, l.14395	
	flw	f0, 0(tmp)	! block 4
	finv	f0, f0	! block 4
	fmul	f0, f6, f0	! block 4
	fsub	f1, f1, f0	! block 4
	la	tmp, l.14397	
	flw	f0, 0(tmp)	! block 4
	finv	f0, f0	! block 4
	fmul	f0, f5, f0	! block 4
	fadd	f1, f1, f0	! block 4
	la	tmp, l.14399	
	flw	f0, 0(tmp)	! block 4
	finv	f0, f0	! block 4
	fmul	f0, f4, f0	! block 4
	fsub	f1, f1, f0	! block 4
	la	tmp, l.14401	
	flw	f0, 0(tmp)	! block 4
	finv	f0, f0	! block 4
	fmul	f0, f3, f0	! block 4
	fadd	f0, f1, f0	! block 4
	fadd	f0, f2, f0	! block 4
	ret
beq_else.20948:
	fmul	f1, f0, f0	! block 5
	fmul	f5, f0, f1	! block 5
	fmul	f4, f1, f5	! block 5
	fmul	f3, f1, f4	! block 5
	fmul	f2, f1, f3	! block 5
	la	tmp, l.14395	
	flw	f1, 0(tmp)	! block 5
	finv	f1, f1	! block 5
	fmul	f1, f5, f1	! block 5
	fsub	f1, f0, f1	! block 5
	la	tmp, l.14397	
	flw	f0, 0(tmp)	! block 5
	finv	f0, f0	! block 5
	fmul	f0, f4, f0	! block 5
	fadd	f1, f1, f0	! block 5
	la	tmp, l.14399	
	flw	f0, 0(tmp)	! block 5
	finv	f0, f0	! block 5
	fmul	f0, f3, f0	! block 5
	fsub	f1, f1, f0	! block 5
	la	tmp, l.14401	
	flw	f0, 0(tmp)	! block 5
	finv	f0, f0	! block 5
	fmul	f0, f2, f0	! block 5
	fadd	f0, f1, f0	! block 5
	ret
atan.2504:
	la	tmp, l.14330	
	flw	f1, 0(tmp)	! block 1
	fless	t0, f1, f0	! block 1
	bne	t0, zero, beq_else.20949	
	fneg	f5, f0	! block 2
	la	tmp, l.14391	
	flw	f0, 0(tmp)	! block 2
	fless	t0, f5, f0	! block 2
	bne	t0, zero, beq_else.20950	
	la	tmp, l.14372	
	flw	f2, 0(tmp)	! block 4
	la	tmp, l.14373	
	flw	f1, 0(tmp)	! block 4
	finv	f0, f5	! block 4
	fmul	f1, f1, f0	! block 4
	fmul	f0, f1, f1	! block 4
	fmul	f6, f1, f0	! block 4
	fmul	f5, f0, f6	! block 4
	fmul	f4, f0, f5	! block 4
	fmul	f3, f0, f4	! block 4
	la	tmp, l.14395	
	flw	f0, 0(tmp)	! block 4
	finv	f0, f0	! block 4
	fmul	f0, f6, f0	! block 4
	fsub	f1, f1, f0	! block 4
	la	tmp, l.14397	
	flw	f0, 0(tmp)	! block 4
	finv	f0, f0	! block 4
	fmul	f0, f5, f0	! block 4
	fadd	f1, f1, f0	! block 4
	la	tmp, l.14399	
	flw	f0, 0(tmp)	! block 4
	finv	f0, f0	! block 4
	fmul	f0, f4, f0	! block 4
	fsub	f1, f1, f0	! block 4
	la	tmp, l.14401	
	flw	f0, 0(tmp)	! block 4
	finv	f0, f0	! block 4
	fmul	f0, f3, f0	! block 4
	fadd	f0, f1, f0	! block 4
	fsub	f0, f2, f0	! block 4
	jal	zero, beq_cont.20951	
beq_else.20950:
	la	tmp, l.14393	
	flw	f0, 0(tmp)	! block 5
	fless	t0, f5, f0	! block 5
	bne	t0, zero, beq_else.20952	
	la	tmp, l.14362	
	flw	f2, 0(tmp)	! block 6
	la	tmp, l.14373	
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
	la	tmp, l.14395	
	flw	f0, 0(tmp)	! block 6
	finv	f0, f0	! block 6
	fmul	f0, f6, f0	! block 6
	fsub	f1, f1, f0	! block 6
	la	tmp, l.14397	
	flw	f0, 0(tmp)	! block 6
	finv	f0, f0	! block 6
	fmul	f0, f5, f0	! block 6
	fadd	f1, f1, f0	! block 6
	la	tmp, l.14399	
	flw	f0, 0(tmp)	! block 6
	finv	f0, f0	! block 6
	fmul	f0, f4, f0	! block 6
	fsub	f1, f1, f0	! block 6
	la	tmp, l.14401	
	flw	f0, 0(tmp)	! block 6
	finv	f0, f0	! block 6
	fmul	f0, f3, f0	! block 6
	fadd	f0, f1, f0	! block 6
	fadd	f0, f2, f0	! block 6
	jal	zero, beq_cont.20953	
beq_else.20952:
	fmul	f0, f5, f5	! block 7
	fmul	f1, f5, f0	! block 7
	fmul	f4, f0, f1	! block 7
	fmul	f3, f0, f4	! block 7
	fmul	f2, f0, f3	! block 7
	la	tmp, l.14395	
	flw	f0, 0(tmp)	! block 7
	finv	f0, f0	! block 7
	fmul	f0, f1, f0	! block 7
	fsub	f1, f5, f0	! block 7
	la	tmp, l.14397	
	flw	f0, 0(tmp)	! block 7
	finv	f0, f0	! block 7
	fmul	f0, f4, f0	! block 7
	fadd	f1, f1, f0	! block 7
	la	tmp, l.14399	
	flw	f0, 0(tmp)	! block 7
	finv	f0, f0	! block 7
	fmul	f0, f3, f0	! block 7
	fsub	f1, f1, f0	! block 7
	la	tmp, l.14401	
	flw	f0, 0(tmp)	! block 7
	finv	f0, f0	! block 7
	fmul	f0, f2, f0	! block 7
	fadd	f0, f1, f0	! block 7
beq_cont.20953:
beq_cont.20951:
	fneg	f0, f0	! block 9
	ret
beq_else.20949:
	la	tmp, l.14391	
	flw	f1, 0(tmp)	! block 3
	fless	t0, f0, f1	! block 3
	bne	t0, zero, beq_else.20954	
	la	tmp, l.14372	
	flw	f2, 0(tmp)	! block 10
	la	tmp, l.14373	
	flw	f1, 0(tmp)	! block 10
	finv	f0, f0	! block 10
	fmul	f1, f1, f0	! block 10
	fmul	f0, f1, f1	! block 10
	fmul	f6, f1, f0	! block 10
	fmul	f5, f0, f6	! block 10
	fmul	f4, f0, f5	! block 10
	fmul	f3, f0, f4	! block 10
	la	tmp, l.14395	
	flw	f0, 0(tmp)	! block 10
	finv	f0, f0	! block 10
	fmul	f0, f6, f0	! block 10
	fsub	f1, f1, f0	! block 10
	la	tmp, l.14397	
	flw	f0, 0(tmp)	! block 10
	finv	f0, f0	! block 10
	fmul	f0, f5, f0	! block 10
	fadd	f1, f1, f0	! block 10
	la	tmp, l.14399	
	flw	f0, 0(tmp)	! block 10
	finv	f0, f0	! block 10
	fmul	f0, f4, f0	! block 10
	fsub	f1, f1, f0	! block 10
	la	tmp, l.14401	
	flw	f0, 0(tmp)	! block 10
	finv	f0, f0	! block 10
	fmul	f0, f3, f0	! block 10
	fadd	f0, f1, f0	! block 10
	fsub	f0, f2, f0	! block 10
	ret
beq_else.20954:
	la	tmp, l.14393	
	flw	f1, 0(tmp)	! block 11
	fless	t0, f0, f1	! block 11
	bne	t0, zero, beq_else.20955	
	la	tmp, l.14362	
	flw	f2, 0(tmp)	! block 12
	la	tmp, l.14373	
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
	la	tmp, l.14395	
	flw	f0, 0(tmp)	! block 12
	finv	f0, f0	! block 12
	fmul	f0, f6, f0	! block 12
	fsub	f1, f1, f0	! block 12
	la	tmp, l.14397	
	flw	f0, 0(tmp)	! block 12
	finv	f0, f0	! block 12
	fmul	f0, f5, f0	! block 12
	fadd	f1, f1, f0	! block 12
	la	tmp, l.14399	
	flw	f0, 0(tmp)	! block 12
	finv	f0, f0	! block 12
	fmul	f0, f4, f0	! block 12
	fsub	f1, f1, f0	! block 12
	la	tmp, l.14401	
	flw	f0, 0(tmp)	! block 12
	finv	f0, f0	! block 12
	fmul	f0, f3, f0	! block 12
	fadd	f0, f1, f0	! block 12
	fadd	f0, f2, f0	! block 12
	ret
beq_else.20955:
	fmul	f1, f0, f0	! block 13
	fmul	f5, f0, f1	! block 13
	fmul	f4, f1, f5	! block 13
	fmul	f3, f1, f4	! block 13
	fmul	f2, f1, f3	! block 13
	la	tmp, l.14395	
	flw	f1, 0(tmp)	! block 13
	finv	f1, f1	! block 13
	fmul	f1, f5, f1	! block 13
	fsub	f1, f0, f1	! block 13
	la	tmp, l.14397	
	flw	f0, 0(tmp)	! block 13
	finv	f0, f0	! block 13
	fmul	f0, f4, f0	! block 13
	fadd	f1, f1, f0	! block 13
	la	tmp, l.14399	
	flw	f0, 0(tmp)	! block 13
	finv	f0, f0	! block 13
	fmul	f0, f3, f0	! block 13
	fsub	f1, f1, f0	! block 13
	la	tmp, l.14401	
	flw	f0, 0(tmp)	! block 13
	finv	f0, f0	! block 13
	fmul	f0, f2, f0	! block 13
	fadd	f0, f1, f0	! block 13
	ret
rest.6008:
	li	t3, 10	! block 1
	blt	t1, t3, bge_else.20956	
	addi	t0, t0, 1	! block 2
	subi	t1, t1, 10	! block 2
	blt	t1, t3, bge_else.20957	
	addi	t0, t0, 1	! block 4
	subi	t1, t1, 10	! block 4
	jal	zero, rest.6008	! block 4
bge_else.20957:
	bne	t2, zero, beq_else.20958	
	blt	zero, t0, bge_else.20960	
	jal	zero, bge_cont.20961	
bge_else.20960:
	addi	t0, t0, 48	! block 9
	print_char	t0	! block 9
bge_cont.20961:
	jal	zero, beq_cont.20959	
beq_else.20958:
	addi	t0, t0, 48	! block 7
	print_char	t0	! block 7
beq_cont.20959:
	addi	t0, t1, 48	! block 11
	print_char	t0	! block 11
	ret
bge_else.20956:
	bne	t2, zero, beq_else.20962	
	blt	zero, t0, bge_else.20964	
	jal	zero, bge_cont.20965	
bge_else.20964:
	addi	t0, t0, 48	! block 15
	print_char	t0	! block 15
bge_cont.20965:
	jal	zero, beq_cont.20963	
beq_else.20962:
	addi	t0, t0, 48	! block 13
	print_char	t0	! block 13
beq_cont.20963:
	addi	t0, t1, 48	! block 17
	print_char	t0	! block 17
	ret
hundred.6012:
	li	t3, 100	! block 1
	blt	t1, t3, bge_else.20966	
	li	t2, 1	! block 2
	addi	t0, t0, 1	! block 2
	subi	t1, t1, 100	! block 2
	blt	t1, t3, bge_else.20967	
	addi	t0, t0, 1	! block 4
	subi	t1, t1, 100	! block 4
	jal	zero, hundred.6012	! block 4
bge_else.20967:
	blt	zero, t0, bge_else.20968	
	jal	zero, bge_cont.20969	
bge_else.20968:
	addi	t0, t0, 48	! block 7
	print_char	t0	! block 7
bge_cont.20969:
	mv	t0, zero	! block 8
	jal	zero, rest.6008	! block 8
bge_else.20966:
	blt	zero, t0, bge_else.20970	
	jal	zero, bge_cont.20971	
bge_else.20970:
	addi	t0, t0, 48	! block 10
	print_char	t0	! block 10
bge_cont.20971:
	li	t0, 10	! block 11
	blt	t1, t0, bge_else.20972	
	li	t0, 1	! block 12
	subi	t1, t1, 10	! block 12
	jal	zero, rest.6008	! block 12
bge_else.20972:
	bne	t2, zero, beq_else.20973	
	jal	zero, beq_cont.20974	
beq_else.20973:
	li	t0, 48	! block 15
	print_char	t0	! block 15
beq_cont.20974:
	addi	t0, t1, 48	! block 16
	print_char	t0	! block 16
	ret
print_int.2506:
	mv	t1, t0	! block 1
	li	t0, 100	! block 1
	blt	t1, t0, bge_else.20975	
	li	t0, 1	! block 2
	subi	t1, t1, 100	! block 2
	mv	t2, t0	! block 2
	jal	zero, hundred.6012	! block 2
bge_else.20975:
	mv	t0, zero	! block 3
	mv	t2, zero	! block 3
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
	fiszero	t2, f0	! block 1
	bne	t2, zero, beq_else.20976	
	bne	t1, zero, beq_else.20978	
	la	tmp, l.14373	
	flw	f1, 0(tmp)	! block 4
	finv	f0, f0	! block 4
	fmul	f1, f1, f0	! block 4
	jal	zero, beq_cont.20979	
beq_else.20978:
	la	tmp, l.14449	
	flw	f1, 0(tmp)	! block 5
	finv	f0, f0	! block 5
	fmul	f1, f1, f0	! block 5
beq_cont.20979:
	jal	zero, beq_cont.20977	
beq_else.20976:
	la	tmp, l.14373	
	flw	f1, 0(tmp)	! block 3
beq_cont.20977:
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
	la	tmp, l.14461	
	flw	f1, 0(tmp)	! block 1
	fmul	f12, f0, f1	! block 1
	la	tmp, l.14330	
	flw	f1, 0(tmp)	! block 1
	fless	t0, f1, f12	! block 1
	bne	t0, zero, beq_else.20980	
	la	tmp, l.14332	
	flw	f2, 0(tmp)	! block 2
	fadd	f0, f2, f12	! block 2
	fless	t0, f1, f0	! block 2
	bne	t0, zero, beq_else.20982	
	fadd	f0, f2, f0	! block 4
	subi	sp, sp, 48	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, normalize.2484	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 48	! block 4
	jal	zero, beq_cont.20983	
beq_else.20982:
	fless	t0, f2, f0	! block 5
	bne	t0, zero, beq_else.20984	
	jal	zero, beq_cont.20985	
beq_else.20984:
	fsub	f0, f0, f2	! block 7
	subi	sp, sp, 48	! block 7
	sw	ra, 0(sp)	! block 7
	jal	ra, normalize.2484	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 48	! block 7
beq_cont.20985:
beq_cont.20983:
	jal	zero, beq_cont.20981	
beq_else.20980:
	la	tmp, l.14332	
	flw	f2, 0(tmp)	! block 3
	fless	t0, f2, f12	! block 3
	bne	t0, zero, beq_else.20986	
	fmv	f0, f12	! block 10
	jal	zero, beq_cont.20987	
beq_else.20986:
	fsub	f0, f12, f2	! block 11
	fless	t0, f1, f0	! block 11
	bne	t0, zero, beq_else.20988	
	fadd	f0, f2, f0	! block 12
	subi	sp, sp, 48	! block 12
	sw	ra, 0(sp)	! block 12
	jal	ra, normalize.2484	! block 12
	lw	ra, 0(sp)	! block 12
	addi	sp, sp, 48	! block 12
	jal	zero, beq_cont.20989	
beq_else.20988:
	fless	t0, f2, f0	! block 13
	bne	t0, zero, beq_else.20990	
	jal	zero, beq_cont.20991	
beq_else.20990:
	fsub	f0, f0, f2	! block 15
	subi	sp, sp, 48	! block 15
	sw	ra, 0(sp)	! block 15
	jal	ra, normalize.2484	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 48	! block 15
beq_cont.20991:
beq_cont.20989:
beq_cont.20987:
beq_cont.20981:
	fless	t0, f0, f14	! block 19
	bne	t0, zero, beq_else.20992	
	fsub	f0, f0, f14	! block 20
	la	tmp, l.14372	
	flw	f1, 0(tmp)	! block 20
	fless	t0, f0, f1	! block 20
	bne	t0, zero, beq_else.20994	
	fsub	f0, f14, f0	! block 22
	subi	sp, sp, 48	! block 22
	sw	ra, 0(sp)	! block 22
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 22
	lw	ra, 0(sp)	! block 22
	addi	sp, sp, 48	! block 22
	fneg	f0, f0	! block 22
	jal	zero, beq_cont.20995	
beq_else.20994:
	subi	sp, sp, 48	! block 23
	sw	ra, 0(sp)	! block 23
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 23
	lw	ra, 0(sp)	! block 23
	addi	sp, sp, 48	! block 23
beq_cont.20995:
	fneg	f11, f0	! block 24
	jal	zero, beq_cont.20993	
beq_else.20992:
	la	tmp, l.14372	
	flw	f1, 0(tmp)	! block 21
	fless	t0, f0, f1	! block 21
	bne	t0, zero, beq_else.20996	
	fsub	f0, f14, f0	! block 25
	subi	sp, sp, 48	! block 25
	sw	ra, 0(sp)	! block 25
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 25
	lw	ra, 0(sp)	! block 25
	addi	sp, sp, 48	! block 25
	fneg	f11, f0	! block 25
	jal	zero, beq_cont.20997	
beq_else.20996:
	subi	sp, sp, 48	! block 26
	sw	ra, 0(sp)	! block 26
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 26
	lw	ra, 0(sp)	! block 26
	addi	sp, sp, 48	! block 26
	fmv	f11, f0	! block 26
beq_cont.20997:
beq_cont.20993:
	la	tmp, l.14330	
	flw	f1, 0(tmp)	! block 28
	fless	t0, f1, f12	! block 28
	bne	t0, zero, beq_else.20998	
	la	tmp, l.14332	
	flw	f2, 0(tmp)	! block 29
	fadd	f0, f2, f12	! block 29
	fless	t0, f1, f0	! block 29
	bne	t0, zero, beq_else.21000	
	fadd	f0, f2, f0	! block 31
	subi	sp, sp, 48	! block 31
	sw	ra, 0(sp)	! block 31
	jal	ra, normalize.2484	! block 31
	lw	ra, 0(sp)	! block 31
	addi	sp, sp, 48	! block 31
	jal	zero, beq_cont.21001	
beq_else.21000:
	fless	t0, f2, f0	! block 32
	bne	t0, zero, beq_else.21002	
	jal	zero, beq_cont.21003	
beq_else.21002:
	fsub	f0, f0, f2	! block 34
	subi	sp, sp, 48	! block 34
	sw	ra, 0(sp)	! block 34
	jal	ra, normalize.2484	! block 34
	lw	ra, 0(sp)	! block 34
	addi	sp, sp, 48	! block 34
beq_cont.21003:
beq_cont.21001:
	jal	zero, beq_cont.20999	
beq_else.20998:
	la	tmp, l.14332	
	flw	f2, 0(tmp)	! block 30
	fless	t0, f2, f12	! block 30
	bne	t0, zero, beq_else.21004	
	fmv	f0, f12	! block 37
	jal	zero, beq_cont.21005	
beq_else.21004:
	fsub	f0, f12, f2	! block 38
	fless	t0, f1, f0	! block 38
	bne	t0, zero, beq_else.21006	
	fadd	f0, f2, f0	! block 39
	subi	sp, sp, 48	! block 39
	sw	ra, 0(sp)	! block 39
	jal	ra, normalize.2484	! block 39
	lw	ra, 0(sp)	! block 39
	addi	sp, sp, 48	! block 39
	jal	zero, beq_cont.21007	
beq_else.21006:
	fless	t0, f2, f0	! block 40
	bne	t0, zero, beq_else.21008	
	jal	zero, beq_cont.21009	
beq_else.21008:
	fsub	f0, f0, f2	! block 42
	subi	sp, sp, 48	! block 42
	sw	ra, 0(sp)	! block 42
	jal	ra, normalize.2484	! block 42
	lw	ra, 0(sp)	! block 42
	addi	sp, sp, 48	! block 42
beq_cont.21009:
beq_cont.21007:
beq_cont.21005:
beq_cont.20999:
	fless	t0, f0, f14	! block 46
	bne	t0, zero, beq_else.21010	
	fsub	f0, f0, f14	! block 47
	la	tmp, l.14372	
	flw	f1, 0(tmp)	! block 47
	fless	t0, f0, f1	! block 47
	bne	t0, zero, beq_else.21012	
	fsub	f0, f14, f0	! block 49
	subi	sp, sp, 48	! block 49
	sw	ra, 0(sp)	! block 49
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 49
	lw	ra, 0(sp)	! block 49
	addi	sp, sp, 48	! block 49
	jal	zero, beq_cont.21013	
beq_else.21012:
	subi	sp, sp, 48	! block 50
	sw	ra, 0(sp)	! block 50
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 50
	lw	ra, 0(sp)	! block 50
	addi	sp, sp, 48	! block 50
beq_cont.21013:
	fneg	f13, f0	! block 51
	jal	zero, beq_cont.21011	
beq_else.21010:
	la	tmp, l.14372	
	flw	f1, 0(tmp)	! block 48
	fless	t0, f0, f1	! block 48
	bne	t0, zero, beq_else.21014	
	fsub	f0, f14, f0	! block 52
	subi	sp, sp, 48	! block 52
	sw	ra, 0(sp)	! block 52
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 52
	lw	ra, 0(sp)	! block 52
	addi	sp, sp, 48	! block 52
	fmv	f13, f0	! block 52
	jal	zero, beq_cont.21015	
beq_else.21014:
	subi	sp, sp, 48	! block 53
	sw	ra, 0(sp)	! block 53
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 53
	lw	ra, 0(sp)	! block 53
	addi	sp, sp, 48	! block 53
	fmv	f13, f0	! block 53
beq_cont.21015:
beq_cont.21011:
	read_float	f0	! block 55
	la	tmp, l.14461	
	flw	f1, 0(tmp)	! block 55
	fmul	f15, f0, f1	! block 55
	la	tmp, l.14330	
	flw	f1, 0(tmp)	! block 55
	fless	t0, f1, f15	! block 55
	bne	t0, zero, beq_else.21016	
	la	tmp, l.14332	
	flw	f2, 0(tmp)	! block 56
	fadd	f0, f2, f15	! block 56
	fless	t0, f1, f0	! block 56
	bne	t0, zero, beq_else.21018	
	fadd	f0, f2, f0	! block 58
	subi	sp, sp, 48	! block 58
	sw	ra, 0(sp)	! block 58
	jal	ra, normalize.2484	! block 58
	lw	ra, 0(sp)	! block 58
	addi	sp, sp, 48	! block 58
	jal	zero, beq_cont.21019	
beq_else.21018:
	fless	t0, f2, f0	! block 59
	bne	t0, zero, beq_else.21020	
	jal	zero, beq_cont.21021	
beq_else.21020:
	fsub	f0, f0, f2	! block 61
	subi	sp, sp, 48	! block 61
	sw	ra, 0(sp)	! block 61
	jal	ra, normalize.2484	! block 61
	lw	ra, 0(sp)	! block 61
	addi	sp, sp, 48	! block 61
beq_cont.21021:
beq_cont.21019:
	jal	zero, beq_cont.21017	
beq_else.21016:
	la	tmp, l.14332	
	flw	f2, 0(tmp)	! block 57
	fless	t0, f2, f15	! block 57
	bne	t0, zero, beq_else.21022	
	fmv	f0, f15	! block 64
	jal	zero, beq_cont.21023	
beq_else.21022:
	fsub	f0, f15, f2	! block 65
	fless	t0, f1, f0	! block 65
	bne	t0, zero, beq_else.21024	
	fadd	f0, f2, f0	! block 66
	subi	sp, sp, 48	! block 66
	sw	ra, 0(sp)	! block 66
	jal	ra, normalize.2484	! block 66
	lw	ra, 0(sp)	! block 66
	addi	sp, sp, 48	! block 66
	jal	zero, beq_cont.21025	
beq_else.21024:
	fless	t0, f2, f0	! block 67
	bne	t0, zero, beq_else.21026	
	jal	zero, beq_cont.21027	
beq_else.21026:
	fsub	f0, f0, f2	! block 69
	subi	sp, sp, 48	! block 69
	sw	ra, 0(sp)	! block 69
	jal	ra, normalize.2484	! block 69
	lw	ra, 0(sp)	! block 69
	addi	sp, sp, 48	! block 69
beq_cont.21027:
beq_cont.21025:
beq_cont.21023:
beq_cont.21017:
	fless	t0, f0, f14	! block 73
	bne	t0, zero, beq_else.21028	
	fsub	f0, f0, f14	! block 74
	la	tmp, l.14372	
	flw	f1, 0(tmp)	! block 74
	fless	t0, f0, f1	! block 74
	bne	t0, zero, beq_else.21030	
	fsub	f0, f14, f0	! block 76
	subi	sp, sp, 48	! block 76
	sw	ra, 0(sp)	! block 76
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 76
	lw	ra, 0(sp)	! block 76
	addi	sp, sp, 48	! block 76
	fneg	f0, f0	! block 76
	jal	zero, beq_cont.21031	
beq_else.21030:
	subi	sp, sp, 48	! block 77
	sw	ra, 0(sp)	! block 77
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 77
	lw	ra, 0(sp)	! block 77
	addi	sp, sp, 48	! block 77
beq_cont.21031:
	fneg	f12, f0	! block 78
	jal	zero, beq_cont.21029	
beq_else.21028:
	la	tmp, l.14372	
	flw	f1, 0(tmp)	! block 75
	fless	t0, f0, f1	! block 75
	bne	t0, zero, beq_else.21032	
	fsub	f0, f14, f0	! block 79
	subi	sp, sp, 48	! block 79
	sw	ra, 0(sp)	! block 79
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 79
	lw	ra, 0(sp)	! block 79
	addi	sp, sp, 48	! block 79
	fneg	f12, f0	! block 79
	jal	zero, beq_cont.21033	
beq_else.21032:
	subi	sp, sp, 48	! block 80
	sw	ra, 0(sp)	! block 80
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 80
	lw	ra, 0(sp)	! block 80
	addi	sp, sp, 48	! block 80
	fmv	f12, f0	! block 80
beq_cont.21033:
beq_cont.21029:
	la	tmp, l.14330	
	flw	f1, 0(tmp)	! block 82
	fless	t0, f1, f15	! block 82
	bne	t0, zero, beq_else.21034	
	la	tmp, l.14332	
	flw	f2, 0(tmp)	! block 83
	fadd	f0, f2, f15	! block 83
	fless	t0, f1, f0	! block 83
	bne	t0, zero, beq_else.21036	
	fadd	f0, f2, f0	! block 85
	subi	sp, sp, 48	! block 85
	sw	ra, 0(sp)	! block 85
	jal	ra, normalize.2484	! block 85
	lw	ra, 0(sp)	! block 85
	addi	sp, sp, 48	! block 85
	jal	zero, beq_cont.21037	
beq_else.21036:
	fless	t0, f2, f0	! block 86
	bne	t0, zero, beq_else.21038	
	jal	zero, beq_cont.21039	
beq_else.21038:
	fsub	f0, f0, f2	! block 88
	subi	sp, sp, 48	! block 88
	sw	ra, 0(sp)	! block 88
	jal	ra, normalize.2484	! block 88
	lw	ra, 0(sp)	! block 88
	addi	sp, sp, 48	! block 88
beq_cont.21039:
beq_cont.21037:
	jal	zero, beq_cont.21035	
beq_else.21034:
	la	tmp, l.14332	
	flw	f2, 0(tmp)	! block 84
	fless	t0, f2, f15	! block 84
	bne	t0, zero, beq_else.21040	
	fmv	f0, f15	! block 91
	jal	zero, beq_cont.21041	
beq_else.21040:
	fsub	f0, f15, f2	! block 92
	fless	t0, f1, f0	! block 92
	bne	t0, zero, beq_else.21042	
	fadd	f0, f2, f0	! block 93
	subi	sp, sp, 48	! block 93
	sw	ra, 0(sp)	! block 93
	jal	ra, normalize.2484	! block 93
	lw	ra, 0(sp)	! block 93
	addi	sp, sp, 48	! block 93
	jal	zero, beq_cont.21043	
beq_else.21042:
	fless	t0, f2, f0	! block 94
	bne	t0, zero, beq_else.21044	
	jal	zero, beq_cont.21045	
beq_else.21044:
	fsub	f0, f0, f2	! block 96
	subi	sp, sp, 48	! block 96
	sw	ra, 0(sp)	! block 96
	jal	ra, normalize.2484	! block 96
	lw	ra, 0(sp)	! block 96
	addi	sp, sp, 48	! block 96
beq_cont.21045:
beq_cont.21043:
beq_cont.21041:
beq_cont.21035:
	fless	t0, f0, f14	! block 100
	bne	t0, zero, beq_else.21046	
	fsub	f0, f0, f14	! block 101
	la	tmp, l.14372	
	flw	f1, 0(tmp)	! block 101
	fless	t0, f0, f1	! block 101
	bne	t0, zero, beq_else.21048	
	fsub	f0, f14, f0	! block 103
	subi	sp, sp, 48	! block 103
	sw	ra, 0(sp)	! block 103
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 103
	lw	ra, 0(sp)	! block 103
	addi	sp, sp, 48	! block 103
	jal	zero, beq_cont.21049	
beq_else.21048:
	subi	sp, sp, 48	! block 104
	sw	ra, 0(sp)	! block 104
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 104
	lw	ra, 0(sp)	! block 104
	addi	sp, sp, 48	! block 104
beq_cont.21049:
	fneg	f0, f0	! block 105
	jal	zero, beq_cont.21047	
beq_else.21046:
	la	tmp, l.14372	
	flw	f1, 0(tmp)	! block 102
	fless	t0, f0, f1	! block 102
	bne	t0, zero, beq_else.21050	
	fsub	f0, f14, f0	! block 106
	subi	sp, sp, 48	! block 106
	sw	ra, 0(sp)	! block 106
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 106
	lw	ra, 0(sp)	! block 106
	addi	sp, sp, 48	! block 106
	jal	zero, beq_cont.21051	
beq_else.21050:
	subi	sp, sp, 48	! block 107
	sw	ra, 0(sp)	! block 107
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 107
	lw	ra, 0(sp)	! block 107
	addi	sp, sp, 48	! block 107
beq_cont.21051:
beq_cont.21047:
	fmul	f1, f11, f0	! block 109
	la	tmp, l.14498	
	flw	f2, 0(tmp)	! block 109
	fmul	f1, f1, f2	! block 109
	fsw	f1, 0(s1)	! block 109
	la	tmp, l.14500	
	flw	f1, 0(tmp)	! block 109
	fmul	f1, f1, f13	! block 109
	fsw	f1, 4(s1)	! block 109
	fmul	f1, f11, f12	! block 109
	la	tmp, l.14498	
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
	la	tmp, l.14461	
	flw	f1, 0(tmp)	! block 1
	fmul	f13, f0, f1	! block 1
	la	tmp, l.14330	
	flw	f1, 0(tmp)	! block 1
	fless	t0, f1, f13	! block 1
	bne	t0, zero, beq_else.21052	
	la	tmp, l.14332	
	flw	f2, 0(tmp)	! block 2
	fadd	f0, f2, f13	! block 2
	fless	t0, f1, f0	! block 2
	bne	t0, zero, beq_else.21054	
	fadd	f0, f2, f0	! block 4
	subi	sp, sp, 24	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, normalize.2484	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 24	! block 4
	jal	zero, beq_cont.21055	
beq_else.21054:
	fless	t0, f2, f0	! block 5
	bne	t0, zero, beq_else.21056	
	jal	zero, beq_cont.21057	
beq_else.21056:
	fsub	f0, f0, f2	! block 7
	subi	sp, sp, 24	! block 7
	sw	ra, 0(sp)	! block 7
	jal	ra, normalize.2484	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 24	! block 7
beq_cont.21057:
beq_cont.21055:
	jal	zero, beq_cont.21053	
beq_else.21052:
	la	tmp, l.14332	
	flw	f2, 0(tmp)	! block 3
	fless	t0, f2, f13	! block 3
	bne	t0, zero, beq_else.21058	
	fmv	f0, f13	! block 10
	jal	zero, beq_cont.21059	
beq_else.21058:
	fsub	f0, f13, f2	! block 11
	fless	t0, f1, f0	! block 11
	bne	t0, zero, beq_else.21060	
	fadd	f0, f2, f0	! block 12
	subi	sp, sp, 24	! block 12
	sw	ra, 0(sp)	! block 12
	jal	ra, normalize.2484	! block 12
	lw	ra, 0(sp)	! block 12
	addi	sp, sp, 24	! block 12
	jal	zero, beq_cont.21061	
beq_else.21060:
	fless	t0, f2, f0	! block 13
	bne	t0, zero, beq_else.21062	
	jal	zero, beq_cont.21063	
beq_else.21062:
	fsub	f0, f0, f2	! block 15
	subi	sp, sp, 24	! block 15
	sw	ra, 0(sp)	! block 15
	jal	ra, normalize.2484	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 24	! block 15
beq_cont.21063:
beq_cont.21061:
beq_cont.21059:
beq_cont.21053:
	fless	t0, f0, f14	! block 19
	bne	t0, zero, beq_else.21064	
	fsub	f0, f0, f14	! block 20
	la	tmp, l.14372	
	flw	f1, 0(tmp)	! block 20
	fless	t0, f0, f1	! block 20
	bne	t0, zero, beq_else.21066	
	fsub	f0, f14, f0	! block 22
	subi	sp, sp, 24	! block 22
	sw	ra, 0(sp)	! block 22
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 22
	lw	ra, 0(sp)	! block 22
	addi	sp, sp, 24	! block 22
	jal	zero, beq_cont.21067	
beq_else.21066:
	subi	sp, sp, 24	! block 23
	sw	ra, 0(sp)	! block 23
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 23
	lw	ra, 0(sp)	! block 23
	addi	sp, sp, 24	! block 23
beq_cont.21067:
	fneg	f0, f0	! block 24
	jal	zero, beq_cont.21065	
beq_else.21064:
	la	tmp, l.14372	
	flw	f1, 0(tmp)	! block 21
	fless	t0, f0, f1	! block 21
	bne	t0, zero, beq_else.21068	
	fsub	f0, f14, f0	! block 25
	subi	sp, sp, 24	! block 25
	sw	ra, 0(sp)	! block 25
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 25
	lw	ra, 0(sp)	! block 25
	addi	sp, sp, 24	! block 25
	jal	zero, beq_cont.21069	
beq_else.21068:
	subi	sp, sp, 24	! block 26
	sw	ra, 0(sp)	! block 26
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 26
	lw	ra, 0(sp)	! block 26
	addi	sp, sp, 24	! block 26
beq_cont.21069:
beq_cont.21065:
	fneg	f0, f0	! block 28
	fsw	f0, 4(s1)	! block 28
	read_float	f0	! block 28
	la	tmp, l.14461	
	flw	f1, 0(tmp)	! block 28
	fmul	f15, f0, f1	! block 28
	la	tmp, l.14330	
	flw	f1, 0(tmp)	! block 28
	fless	t0, f1, f13	! block 28
	bne	t0, zero, beq_else.21070	
	la	tmp, l.14332	
	flw	f2, 0(tmp)	! block 29
	fadd	f0, f2, f13	! block 29
	fless	t0, f1, f0	! block 29
	bne	t0, zero, beq_else.21072	
	fadd	f0, f2, f0	! block 31
	subi	sp, sp, 24	! block 31
	sw	ra, 0(sp)	! block 31
	jal	ra, normalize.2484	! block 31
	lw	ra, 0(sp)	! block 31
	addi	sp, sp, 24	! block 31
	jal	zero, beq_cont.21073	
beq_else.21072:
	fless	t0, f2, f0	! block 32
	bne	t0, zero, beq_else.21074	
	jal	zero, beq_cont.21075	
beq_else.21074:
	fsub	f0, f0, f2	! block 34
	subi	sp, sp, 24	! block 34
	sw	ra, 0(sp)	! block 34
	jal	ra, normalize.2484	! block 34
	lw	ra, 0(sp)	! block 34
	addi	sp, sp, 24	! block 34
beq_cont.21075:
beq_cont.21073:
	jal	zero, beq_cont.21071	
beq_else.21070:
	la	tmp, l.14332	
	flw	f2, 0(tmp)	! block 30
	fless	t0, f2, f13	! block 30
	bne	t0, zero, beq_else.21076	
	fmv	f0, f13	! block 37
	jal	zero, beq_cont.21077	
beq_else.21076:
	fsub	f0, f13, f2	! block 38
	fless	t0, f1, f0	! block 38
	bne	t0, zero, beq_else.21078	
	fadd	f0, f2, f0	! block 39
	subi	sp, sp, 24	! block 39
	sw	ra, 0(sp)	! block 39
	jal	ra, normalize.2484	! block 39
	lw	ra, 0(sp)	! block 39
	addi	sp, sp, 24	! block 39
	jal	zero, beq_cont.21079	
beq_else.21078:
	fless	t0, f2, f0	! block 40
	bne	t0, zero, beq_else.21080	
	jal	zero, beq_cont.21081	
beq_else.21080:
	fsub	f0, f0, f2	! block 42
	subi	sp, sp, 24	! block 42
	sw	ra, 0(sp)	! block 42
	jal	ra, normalize.2484	! block 42
	lw	ra, 0(sp)	! block 42
	addi	sp, sp, 24	! block 42
beq_cont.21081:
beq_cont.21079:
beq_cont.21077:
beq_cont.21071:
	fless	t0, f0, f14	! block 46
	bne	t0, zero, beq_else.21082	
	fsub	f0, f0, f14	! block 47
	la	tmp, l.14372	
	flw	f1, 0(tmp)	! block 47
	fless	t0, f0, f1	! block 47
	bne	t0, zero, beq_else.21084	
	fsub	f0, f14, f0	! block 49
	subi	sp, sp, 24	! block 49
	sw	ra, 0(sp)	! block 49
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 49
	lw	ra, 0(sp)	! block 49
	addi	sp, sp, 24	! block 49
	fneg	f0, f0	! block 49
	jal	zero, beq_cont.21085	
beq_else.21084:
	subi	sp, sp, 24	! block 50
	sw	ra, 0(sp)	! block 50
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 50
	lw	ra, 0(sp)	! block 50
	addi	sp, sp, 24	! block 50
beq_cont.21085:
	fneg	f13, f0	! block 51
	jal	zero, beq_cont.21083	
beq_else.21082:
	la	tmp, l.14372	
	flw	f1, 0(tmp)	! block 48
	fless	t0, f0, f1	! block 48
	bne	t0, zero, beq_else.21086	
	fsub	f0, f14, f0	! block 52
	subi	sp, sp, 24	! block 52
	sw	ra, 0(sp)	! block 52
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 52
	lw	ra, 0(sp)	! block 52
	addi	sp, sp, 24	! block 52
	fneg	f13, f0	! block 52
	jal	zero, beq_cont.21087	
beq_else.21086:
	subi	sp, sp, 24	! block 53
	sw	ra, 0(sp)	! block 53
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 53
	lw	ra, 0(sp)	! block 53
	addi	sp, sp, 24	! block 53
	fmv	f13, f0	! block 53
beq_cont.21087:
beq_cont.21083:
	la	tmp, l.14330	
	flw	f1, 0(tmp)	! block 55
	fless	t0, f1, f15	! block 55
	bne	t0, zero, beq_else.21088	
	la	tmp, l.14332	
	flw	f2, 0(tmp)	! block 56
	fadd	f0, f2, f15	! block 56
	fless	t0, f1, f0	! block 56
	bne	t0, zero, beq_else.21090	
	fadd	f0, f2, f0	! block 58
	subi	sp, sp, 24	! block 58
	sw	ra, 0(sp)	! block 58
	jal	ra, normalize.2484	! block 58
	lw	ra, 0(sp)	! block 58
	addi	sp, sp, 24	! block 58
	jal	zero, beq_cont.21091	
beq_else.21090:
	fless	t0, f2, f0	! block 59
	bne	t0, zero, beq_else.21092	
	jal	zero, beq_cont.21093	
beq_else.21092:
	fsub	f0, f0, f2	! block 61
	subi	sp, sp, 24	! block 61
	sw	ra, 0(sp)	! block 61
	jal	ra, normalize.2484	! block 61
	lw	ra, 0(sp)	! block 61
	addi	sp, sp, 24	! block 61
beq_cont.21093:
beq_cont.21091:
	jal	zero, beq_cont.21089	
beq_else.21088:
	la	tmp, l.14332	
	flw	f2, 0(tmp)	! block 57
	fless	t0, f2, f15	! block 57
	bne	t0, zero, beq_else.21094	
	fmv	f0, f15	! block 64
	jal	zero, beq_cont.21095	
beq_else.21094:
	fsub	f0, f15, f2	! block 65
	fless	t0, f1, f0	! block 65
	bne	t0, zero, beq_else.21096	
	fadd	f0, f2, f0	! block 66
	subi	sp, sp, 24	! block 66
	sw	ra, 0(sp)	! block 66
	jal	ra, normalize.2484	! block 66
	lw	ra, 0(sp)	! block 66
	addi	sp, sp, 24	! block 66
	jal	zero, beq_cont.21097	
beq_else.21096:
	fless	t0, f2, f0	! block 67
	bne	t0, zero, beq_else.21098	
	jal	zero, beq_cont.21099	
beq_else.21098:
	fsub	f0, f0, f2	! block 69
	subi	sp, sp, 24	! block 69
	sw	ra, 0(sp)	! block 69
	jal	ra, normalize.2484	! block 69
	lw	ra, 0(sp)	! block 69
	addi	sp, sp, 24	! block 69
beq_cont.21099:
beq_cont.21097:
beq_cont.21095:
beq_cont.21089:
	fless	t0, f0, f14	! block 73
	bne	t0, zero, beq_else.21100	
	fsub	f0, f0, f14	! block 74
	la	tmp, l.14372	
	flw	f1, 0(tmp)	! block 74
	fless	t0, f0, f1	! block 74
	bne	t0, zero, beq_else.21102	
	fsub	f0, f14, f0	! block 76
	subi	sp, sp, 24	! block 76
	sw	ra, 0(sp)	! block 76
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 76
	lw	ra, 0(sp)	! block 76
	addi	sp, sp, 24	! block 76
	jal	zero, beq_cont.21103	
beq_else.21102:
	subi	sp, sp, 24	! block 77
	sw	ra, 0(sp)	! block 77
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 77
	lw	ra, 0(sp)	! block 77
	addi	sp, sp, 24	! block 77
beq_cont.21103:
	fneg	f0, f0	! block 78
	jal	zero, beq_cont.21101	
beq_else.21100:
	la	tmp, l.14372	
	flw	f1, 0(tmp)	! block 75
	fless	t0, f0, f1	! block 75
	bne	t0, zero, beq_else.21104	
	fsub	f0, f14, f0	! block 79
	subi	sp, sp, 24	! block 79
	sw	ra, 0(sp)	! block 79
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 79
	lw	ra, 0(sp)	! block 79
	addi	sp, sp, 24	! block 79
	jal	zero, beq_cont.21105	
beq_else.21104:
	subi	sp, sp, 24	! block 80
	sw	ra, 0(sp)	! block 80
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 80
	lw	ra, 0(sp)	! block 80
	addi	sp, sp, 24	! block 80
beq_cont.21105:
beq_cont.21101:
	fmul	f0, f13, f0	! block 82
	fsw	f0, 0(s1)	! block 82
	la	tmp, l.14330	
	flw	f1, 0(tmp)	! block 82
	fless	t0, f1, f15	! block 82
	bne	t0, zero, beq_else.21106	
	la	tmp, l.14332	
	flw	f2, 0(tmp)	! block 83
	fadd	f0, f2, f15	! block 83
	fless	t0, f1, f0	! block 83
	bne	t0, zero, beq_else.21108	
	fadd	f0, f2, f0	! block 85
	subi	sp, sp, 24	! block 85
	sw	ra, 0(sp)	! block 85
	jal	ra, normalize.2484	! block 85
	lw	ra, 0(sp)	! block 85
	addi	sp, sp, 24	! block 85
	jal	zero, beq_cont.21109	
beq_else.21108:
	fless	t0, f2, f0	! block 86
	bne	t0, zero, beq_else.21110	
	jal	zero, beq_cont.21111	
beq_else.21110:
	fsub	f0, f0, f2	! block 88
	subi	sp, sp, 24	! block 88
	sw	ra, 0(sp)	! block 88
	jal	ra, normalize.2484	! block 88
	lw	ra, 0(sp)	! block 88
	addi	sp, sp, 24	! block 88
beq_cont.21111:
beq_cont.21109:
	jal	zero, beq_cont.21107	
beq_else.21106:
	la	tmp, l.14332	
	flw	f2, 0(tmp)	! block 84
	fless	t0, f2, f15	! block 84
	bne	t0, zero, beq_else.21112	
	fmv	f0, f15	! block 91
	jal	zero, beq_cont.21113	
beq_else.21112:
	fsub	f0, f15, f2	! block 92
	fless	t0, f1, f0	! block 92
	bne	t0, zero, beq_else.21114	
	fadd	f0, f2, f0	! block 93
	subi	sp, sp, 24	! block 93
	sw	ra, 0(sp)	! block 93
	jal	ra, normalize.2484	! block 93
	lw	ra, 0(sp)	! block 93
	addi	sp, sp, 24	! block 93
	jal	zero, beq_cont.21115	
beq_else.21114:
	fless	t0, f2, f0	! block 94
	bne	t0, zero, beq_else.21116	
	jal	zero, beq_cont.21117	
beq_else.21116:
	fsub	f0, f0, f2	! block 96
	subi	sp, sp, 24	! block 96
	sw	ra, 0(sp)	! block 96
	jal	ra, normalize.2484	! block 96
	lw	ra, 0(sp)	! block 96
	addi	sp, sp, 24	! block 96
beq_cont.21117:
beq_cont.21115:
beq_cont.21113:
beq_cont.21107:
	fless	t0, f0, f14	! block 100
	bne	t0, zero, beq_else.21118	
	fsub	f0, f0, f14	! block 101
	la	tmp, l.14372	
	flw	f1, 0(tmp)	! block 101
	fless	t0, f0, f1	! block 101
	bne	t0, zero, beq_else.21120	
	fsub	f0, f14, f0	! block 103
	subi	sp, sp, 24	! block 103
	sw	ra, 0(sp)	! block 103
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 103
	lw	ra, 0(sp)	! block 103
	addi	sp, sp, 24	! block 103
	fneg	f0, f0	! block 103
	jal	zero, beq_cont.21121	
beq_else.21120:
	subi	sp, sp, 24	! block 104
	sw	ra, 0(sp)	! block 104
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 104
	lw	ra, 0(sp)	! block 104
	addi	sp, sp, 24	! block 104
beq_cont.21121:
	fneg	f0, f0	! block 105
	jal	zero, beq_cont.21119	
beq_else.21118:
	la	tmp, l.14372	
	flw	f1, 0(tmp)	! block 102
	fless	t0, f0, f1	! block 102
	bne	t0, zero, beq_else.21122	
	fsub	f0, f14, f0	! block 106
	subi	sp, sp, 24	! block 106
	sw	ra, 0(sp)	! block 106
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 106
	lw	ra, 0(sp)	! block 106
	addi	sp, sp, 24	! block 106
	fneg	f0, f0	! block 106
	jal	zero, beq_cont.21123	
beq_else.21122:
	subi	sp, sp, 24	! block 107
	sw	ra, 0(sp)	! block 107
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 107
	lw	ra, 0(sp)	! block 107
	addi	sp, sp, 24	! block 107
beq_cont.21123:
beq_cont.21119:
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
	bne	t0, zero, beq_else.21124	
	la	tmp, l.14332	
	flw	f2, 0(tmp)	! block 2
	fadd	f0, f0, f2	! block 2
	fless	t0, f1, f0	! block 2
	bne	t0, zero, beq_else.21126	
	fadd	f0, f2, f0	! block 4
	subi	sp, sp, 40	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, normalize.2484	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 40	! block 4
	jal	zero, beq_cont.21127	
beq_else.21126:
	fless	t0, f2, f0	! block 5
	bne	t0, zero, beq_else.21128	
	jal	zero, beq_cont.21129	
beq_else.21128:
	fsub	f0, f0, f2	! block 7
	subi	sp, sp, 40	! block 7
	sw	ra, 0(sp)	! block 7
	jal	ra, normalize.2484	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 40	! block 7
beq_cont.21129:
beq_cont.21127:
	jal	zero, beq_cont.21125	
beq_else.21124:
	la	tmp, l.14332	
	flw	f2, 0(tmp)	! block 3
	fless	t0, f2, f0	! block 3
	bne	t0, zero, beq_else.21130	
	jal	zero, beq_cont.21131	
beq_else.21130:
	fsub	f0, f0, f2	! block 11
	fless	t0, f1, f0	! block 11
	bne	t0, zero, beq_else.21132	
	fadd	f0, f2, f0	! block 12
	subi	sp, sp, 40	! block 12
	sw	ra, 0(sp)	! block 12
	jal	ra, normalize.2484	! block 12
	lw	ra, 0(sp)	! block 12
	addi	sp, sp, 40	! block 12
	jal	zero, beq_cont.21133	
beq_else.21132:
	fless	t0, f2, f0	! block 13
	bne	t0, zero, beq_else.21134	
	jal	zero, beq_cont.21135	
beq_else.21134:
	fsub	f0, f0, f2	! block 15
	subi	sp, sp, 40	! block 15
	sw	ra, 0(sp)	! block 15
	jal	ra, normalize.2484	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 40	! block 15
beq_cont.21135:
beq_cont.21133:
beq_cont.21131:
beq_cont.21125:
	fless	t0, f0, f14	! block 19
	bne	t0, zero, beq_else.21136	
	fsub	f0, f0, f14	! block 20
	la	tmp, l.14372	
	flw	f1, 0(tmp)	! block 20
	fless	t0, f0, f1	! block 20
	bne	t0, zero, beq_else.21138	
	fsub	f0, f14, f0	! block 22
	subi	sp, sp, 40	! block 22
	sw	ra, 0(sp)	! block 22
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 22
	lw	ra, 0(sp)	! block 22
	addi	sp, sp, 40	! block 22
	fneg	f0, f0	! block 22
	jal	zero, beq_cont.21139	
beq_else.21138:
	subi	sp, sp, 40	! block 23
	sw	ra, 0(sp)	! block 23
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 23
	lw	ra, 0(sp)	! block 23
	addi	sp, sp, 40	! block 23
beq_cont.21139:
	fneg	f9, f0	! block 24
	jal	zero, beq_cont.21137	
beq_else.21136:
	la	tmp, l.14372	
	flw	f1, 0(tmp)	! block 21
	fless	t0, f0, f1	! block 21
	bne	t0, zero, beq_else.21140	
	fsub	f0, f14, f0	! block 25
	subi	sp, sp, 40	! block 25
	sw	ra, 0(sp)	! block 25
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 25
	lw	ra, 0(sp)	! block 25
	addi	sp, sp, 40	! block 25
	fneg	f9, f0	! block 25
	jal	zero, beq_cont.21141	
beq_else.21140:
	subi	sp, sp, 40	! block 26
	sw	ra, 0(sp)	! block 26
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 26
	lw	ra, 0(sp)	! block 26
	addi	sp, sp, 40	! block 26
	fmv	f9, f0	! block 26
beq_cont.21141:
beq_cont.21137:
	flw	f0, 0(s2)	! block 28
	la	tmp, l.14330	
	flw	f1, 0(tmp)	! block 28
	fless	t0, f1, f0	! block 28
	bne	t0, zero, beq_else.21142	
	la	tmp, l.14332	
	flw	f2, 0(tmp)	! block 29
	fadd	f0, f0, f2	! block 29
	fless	t0, f1, f0	! block 29
	bne	t0, zero, beq_else.21144	
	fadd	f0, f2, f0	! block 31
	subi	sp, sp, 40	! block 31
	sw	ra, 0(sp)	! block 31
	jal	ra, normalize.2484	! block 31
	lw	ra, 0(sp)	! block 31
	addi	sp, sp, 40	! block 31
	jal	zero, beq_cont.21145	
beq_else.21144:
	fless	t0, f2, f0	! block 32
	bne	t0, zero, beq_else.21146	
	jal	zero, beq_cont.21147	
beq_else.21146:
	fsub	f0, f0, f2	! block 34
	subi	sp, sp, 40	! block 34
	sw	ra, 0(sp)	! block 34
	jal	ra, normalize.2484	! block 34
	lw	ra, 0(sp)	! block 34
	addi	sp, sp, 40	! block 34
beq_cont.21147:
beq_cont.21145:
	jal	zero, beq_cont.21143	
beq_else.21142:
	la	tmp, l.14332	
	flw	f2, 0(tmp)	! block 30
	fless	t0, f2, f0	! block 30
	bne	t0, zero, beq_else.21148	
	jal	zero, beq_cont.21149	
beq_else.21148:
	fsub	f0, f0, f2	! block 38
	fless	t0, f1, f0	! block 38
	bne	t0, zero, beq_else.21150	
	fadd	f0, f2, f0	! block 39
	subi	sp, sp, 40	! block 39
	sw	ra, 0(sp)	! block 39
	jal	ra, normalize.2484	! block 39
	lw	ra, 0(sp)	! block 39
	addi	sp, sp, 40	! block 39
	jal	zero, beq_cont.21151	
beq_else.21150:
	fless	t0, f2, f0	! block 40
	bne	t0, zero, beq_else.21152	
	jal	zero, beq_cont.21153	
beq_else.21152:
	fsub	f0, f0, f2	! block 42
	subi	sp, sp, 40	! block 42
	sw	ra, 0(sp)	! block 42
	jal	ra, normalize.2484	! block 42
	lw	ra, 0(sp)	! block 42
	addi	sp, sp, 40	! block 42
beq_cont.21153:
beq_cont.21151:
beq_cont.21149:
beq_cont.21143:
	fless	t0, f0, f14	! block 46
	bne	t0, zero, beq_else.21154	
	fsub	f0, f0, f14	! block 47
	la	tmp, l.14372	
	flw	f1, 0(tmp)	! block 47
	fless	t0, f0, f1	! block 47
	bne	t0, zero, beq_else.21156	
	fsub	f0, f14, f0	! block 49
	subi	sp, sp, 40	! block 49
	sw	ra, 0(sp)	! block 49
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 49
	lw	ra, 0(sp)	! block 49
	addi	sp, sp, 40	! block 49
	jal	zero, beq_cont.21157	
beq_else.21156:
	subi	sp, sp, 40	! block 50
	sw	ra, 0(sp)	! block 50
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 50
	lw	ra, 0(sp)	! block 50
	addi	sp, sp, 40	! block 50
beq_cont.21157:
	fneg	f12, f0	! block 51
	jal	zero, beq_cont.21155	
beq_else.21154:
	la	tmp, l.14372	
	flw	f1, 0(tmp)	! block 48
	fless	t0, f0, f1	! block 48
	bne	t0, zero, beq_else.21158	
	fsub	f0, f14, f0	! block 52
	subi	sp, sp, 40	! block 52
	sw	ra, 0(sp)	! block 52
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 52
	lw	ra, 0(sp)	! block 52
	addi	sp, sp, 40	! block 52
	fmv	f12, f0	! block 52
	jal	zero, beq_cont.21159	
beq_else.21158:
	subi	sp, sp, 40	! block 53
	sw	ra, 0(sp)	! block 53
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 53
	lw	ra, 0(sp)	! block 53
	addi	sp, sp, 40	! block 53
	fmv	f12, f0	! block 53
beq_cont.21159:
beq_cont.21155:
	flw	f0, 4(s2)	! block 55
	la	tmp, l.14330	
	flw	f1, 0(tmp)	! block 55
	fless	t0, f1, f0	! block 55
	bne	t0, zero, beq_else.21160	
	la	tmp, l.14332	
	flw	f2, 0(tmp)	! block 56
	fadd	f0, f0, f2	! block 56
	fless	t0, f1, f0	! block 56
	bne	t0, zero, beq_else.21162	
	fadd	f0, f2, f0	! block 58
	subi	sp, sp, 40	! block 58
	sw	ra, 0(sp)	! block 58
	jal	ra, normalize.2484	! block 58
	lw	ra, 0(sp)	! block 58
	addi	sp, sp, 40	! block 58
	jal	zero, beq_cont.21163	
beq_else.21162:
	fless	t0, f2, f0	! block 59
	bne	t0, zero, beq_else.21164	
	jal	zero, beq_cont.21165	
beq_else.21164:
	fsub	f0, f0, f2	! block 61
	subi	sp, sp, 40	! block 61
	sw	ra, 0(sp)	! block 61
	jal	ra, normalize.2484	! block 61
	lw	ra, 0(sp)	! block 61
	addi	sp, sp, 40	! block 61
beq_cont.21165:
beq_cont.21163:
	jal	zero, beq_cont.21161	
beq_else.21160:
	la	tmp, l.14332	
	flw	f2, 0(tmp)	! block 57
	fless	t0, f2, f0	! block 57
	bne	t0, zero, beq_else.21166	
	jal	zero, beq_cont.21167	
beq_else.21166:
	fsub	f0, f0, f2	! block 65
	fless	t0, f1, f0	! block 65
	bne	t0, zero, beq_else.21168	
	fadd	f0, f2, f0	! block 66
	subi	sp, sp, 40	! block 66
	sw	ra, 0(sp)	! block 66
	jal	ra, normalize.2484	! block 66
	lw	ra, 0(sp)	! block 66
	addi	sp, sp, 40	! block 66
	jal	zero, beq_cont.21169	
beq_else.21168:
	fless	t0, f2, f0	! block 67
	bne	t0, zero, beq_else.21170	
	jal	zero, beq_cont.21171	
beq_else.21170:
	fsub	f0, f0, f2	! block 69
	subi	sp, sp, 40	! block 69
	sw	ra, 0(sp)	! block 69
	jal	ra, normalize.2484	! block 69
	lw	ra, 0(sp)	! block 69
	addi	sp, sp, 40	! block 69
beq_cont.21171:
beq_cont.21169:
beq_cont.21167:
beq_cont.21161:
	fless	t0, f0, f14	! block 73
	bne	t0, zero, beq_else.21172	
	fsub	f0, f0, f14	! block 74
	la	tmp, l.14372	
	flw	f1, 0(tmp)	! block 74
	fless	t0, f0, f1	! block 74
	bne	t0, zero, beq_else.21174	
	fsub	f0, f14, f0	! block 76
	subi	sp, sp, 40	! block 76
	sw	ra, 0(sp)	! block 76
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 76
	lw	ra, 0(sp)	! block 76
	addi	sp, sp, 40	! block 76
	fneg	f0, f0	! block 76
	jal	zero, beq_cont.21175	
beq_else.21174:
	subi	sp, sp, 40	! block 77
	sw	ra, 0(sp)	! block 77
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 77
	lw	ra, 0(sp)	! block 77
	addi	sp, sp, 40	! block 77
beq_cont.21175:
	fneg	f10, f0	! block 78
	jal	zero, beq_cont.21173	
beq_else.21172:
	la	tmp, l.14372	
	flw	f1, 0(tmp)	! block 75
	fless	t0, f0, f1	! block 75
	bne	t0, zero, beq_else.21176	
	fsub	f0, f14, f0	! block 79
	subi	sp, sp, 40	! block 79
	sw	ra, 0(sp)	! block 79
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 79
	lw	ra, 0(sp)	! block 79
	addi	sp, sp, 40	! block 79
	fneg	f10, f0	! block 79
	jal	zero, beq_cont.21177	
beq_else.21176:
	subi	sp, sp, 40	! block 80
	sw	ra, 0(sp)	! block 80
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 80
	lw	ra, 0(sp)	! block 80
	addi	sp, sp, 40	! block 80
	fmv	f10, f0	! block 80
beq_cont.21177:
beq_cont.21173:
	flw	f0, 4(s2)	! block 82
	la	tmp, l.14330	
	flw	f1, 0(tmp)	! block 82
	fless	t0, f1, f0	! block 82
	bne	t0, zero, beq_else.21178	
	la	tmp, l.14332	
	flw	f2, 0(tmp)	! block 83
	fadd	f0, f0, f2	! block 83
	fless	t0, f1, f0	! block 83
	bne	t0, zero, beq_else.21180	
	fadd	f0, f2, f0	! block 85
	subi	sp, sp, 40	! block 85
	sw	ra, 0(sp)	! block 85
	jal	ra, normalize.2484	! block 85
	lw	ra, 0(sp)	! block 85
	addi	sp, sp, 40	! block 85
	jal	zero, beq_cont.21181	
beq_else.21180:
	fless	t0, f2, f0	! block 86
	bne	t0, zero, beq_else.21182	
	jal	zero, beq_cont.21183	
beq_else.21182:
	fsub	f0, f0, f2	! block 88
	subi	sp, sp, 40	! block 88
	sw	ra, 0(sp)	! block 88
	jal	ra, normalize.2484	! block 88
	lw	ra, 0(sp)	! block 88
	addi	sp, sp, 40	! block 88
beq_cont.21183:
beq_cont.21181:
	jal	zero, beq_cont.21179	
beq_else.21178:
	la	tmp, l.14332	
	flw	f2, 0(tmp)	! block 84
	fless	t0, f2, f0	! block 84
	bne	t0, zero, beq_else.21184	
	jal	zero, beq_cont.21185	
beq_else.21184:
	fsub	f0, f0, f2	! block 92
	fless	t0, f1, f0	! block 92
	bne	t0, zero, beq_else.21186	
	fadd	f0, f2, f0	! block 93
	subi	sp, sp, 40	! block 93
	sw	ra, 0(sp)	! block 93
	jal	ra, normalize.2484	! block 93
	lw	ra, 0(sp)	! block 93
	addi	sp, sp, 40	! block 93
	jal	zero, beq_cont.21187	
beq_else.21186:
	fless	t0, f2, f0	! block 94
	bne	t0, zero, beq_else.21188	
	jal	zero, beq_cont.21189	
beq_else.21188:
	fsub	f0, f0, f2	! block 96
	subi	sp, sp, 40	! block 96
	sw	ra, 0(sp)	! block 96
	jal	ra, normalize.2484	! block 96
	lw	ra, 0(sp)	! block 96
	addi	sp, sp, 40	! block 96
beq_cont.21189:
beq_cont.21187:
beq_cont.21185:
beq_cont.21179:
	fless	t0, f0, f14	! block 100
	bne	t0, zero, beq_else.21190	
	fsub	f0, f0, f14	! block 101
	la	tmp, l.14372	
	flw	f1, 0(tmp)	! block 101
	fless	t0, f0, f1	! block 101
	bne	t0, zero, beq_else.21192	
	fsub	f0, f14, f0	! block 103
	subi	sp, sp, 40	! block 103
	sw	ra, 0(sp)	! block 103
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 103
	lw	ra, 0(sp)	! block 103
	addi	sp, sp, 40	! block 103
	jal	zero, beq_cont.21193	
beq_else.21192:
	subi	sp, sp, 40	! block 104
	sw	ra, 0(sp)	! block 104
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 104
	lw	ra, 0(sp)	! block 104
	addi	sp, sp, 40	! block 104
beq_cont.21193:
	fneg	f13, f0	! block 105
	jal	zero, beq_cont.21191	
beq_else.21190:
	la	tmp, l.14372	
	flw	f1, 0(tmp)	! block 102
	fless	t0, f0, f1	! block 102
	bne	t0, zero, beq_else.21194	
	fsub	f0, f14, f0	! block 106
	subi	sp, sp, 40	! block 106
	sw	ra, 0(sp)	! block 106
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 106
	lw	ra, 0(sp)	! block 106
	addi	sp, sp, 40	! block 106
	fmv	f13, f0	! block 106
	jal	zero, beq_cont.21195	
beq_else.21194:
	subi	sp, sp, 40	! block 107
	sw	ra, 0(sp)	! block 107
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 107
	lw	ra, 0(sp)	! block 107
	addi	sp, sp, 40	! block 107
	fmv	f13, f0	! block 107
beq_cont.21195:
beq_cont.21191:
	flw	f0, 8(s2)	! block 109
	la	tmp, l.14330	
	flw	f1, 0(tmp)	! block 109
	fless	t0, f1, f0	! block 109
	bne	t0, zero, beq_else.21196	
	la	tmp, l.14332	
	flw	f2, 0(tmp)	! block 110
	fadd	f0, f0, f2	! block 110
	fless	t0, f1, f0	! block 110
	bne	t0, zero, beq_else.21198	
	fadd	f0, f2, f0	! block 112
	subi	sp, sp, 40	! block 112
	sw	ra, 0(sp)	! block 112
	jal	ra, normalize.2484	! block 112
	lw	ra, 0(sp)	! block 112
	addi	sp, sp, 40	! block 112
	jal	zero, beq_cont.21199	
beq_else.21198:
	fless	t0, f2, f0	! block 113
	bne	t0, zero, beq_else.21200	
	jal	zero, beq_cont.21201	
beq_else.21200:
	fsub	f0, f0, f2	! block 115
	subi	sp, sp, 40	! block 115
	sw	ra, 0(sp)	! block 115
	jal	ra, normalize.2484	! block 115
	lw	ra, 0(sp)	! block 115
	addi	sp, sp, 40	! block 115
beq_cont.21201:
beq_cont.21199:
	jal	zero, beq_cont.21197	
beq_else.21196:
	la	tmp, l.14332	
	flw	f2, 0(tmp)	! block 111
	fless	t0, f2, f0	! block 111
	bne	t0, zero, beq_else.21202	
	jal	zero, beq_cont.21203	
beq_else.21202:
	fsub	f0, f0, f2	! block 119
	fless	t0, f1, f0	! block 119
	bne	t0, zero, beq_else.21204	
	fadd	f0, f2, f0	! block 120
	subi	sp, sp, 40	! block 120
	sw	ra, 0(sp)	! block 120
	jal	ra, normalize.2484	! block 120
	lw	ra, 0(sp)	! block 120
	addi	sp, sp, 40	! block 120
	jal	zero, beq_cont.21205	
beq_else.21204:
	fless	t0, f2, f0	! block 121
	bne	t0, zero, beq_else.21206	
	jal	zero, beq_cont.21207	
beq_else.21206:
	fsub	f0, f0, f2	! block 123
	subi	sp, sp, 40	! block 123
	sw	ra, 0(sp)	! block 123
	jal	ra, normalize.2484	! block 123
	lw	ra, 0(sp)	! block 123
	addi	sp, sp, 40	! block 123
beq_cont.21207:
beq_cont.21205:
beq_cont.21203:
beq_cont.21197:
	fless	t0, f0, f14	! block 127
	bne	t0, zero, beq_else.21208	
	fsub	f0, f0, f14	! block 128
	la	tmp, l.14372	
	flw	f1, 0(tmp)	! block 128
	fless	t0, f0, f1	! block 128
	bne	t0, zero, beq_else.21210	
	fsub	f0, f14, f0	! block 130
	subi	sp, sp, 40	! block 130
	sw	ra, 0(sp)	! block 130
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 130
	lw	ra, 0(sp)	! block 130
	addi	sp, sp, 40	! block 130
	fneg	f0, f0	! block 130
	jal	zero, beq_cont.21211	
beq_else.21210:
	subi	sp, sp, 40	! block 131
	sw	ra, 0(sp)	! block 131
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 131
	lw	ra, 0(sp)	! block 131
	addi	sp, sp, 40	! block 131
beq_cont.21211:
	fneg	f11, f0	! block 132
	jal	zero, beq_cont.21209	
beq_else.21208:
	la	tmp, l.14372	
	flw	f1, 0(tmp)	! block 129
	fless	t0, f0, f1	! block 129
	bne	t0, zero, beq_else.21212	
	fsub	f0, f14, f0	! block 133
	subi	sp, sp, 40	! block 133
	sw	ra, 0(sp)	! block 133
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 133
	lw	ra, 0(sp)	! block 133
	addi	sp, sp, 40	! block 133
	fneg	f11, f0	! block 133
	jal	zero, beq_cont.21213	
beq_else.21212:
	subi	sp, sp, 40	! block 134
	sw	ra, 0(sp)	! block 134
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 134
	lw	ra, 0(sp)	! block 134
	addi	sp, sp, 40	! block 134
	fmv	f11, f0	! block 134
beq_cont.21213:
beq_cont.21209:
	flw	f0, 8(s2)	! block 136
	la	tmp, l.14330	
	flw	f1, 0(tmp)	! block 136
	fless	t0, f1, f0	! block 136
	bne	t0, zero, beq_else.21214	
	la	tmp, l.14332	
	flw	f2, 0(tmp)	! block 137
	fadd	f0, f0, f2	! block 137
	fless	t0, f1, f0	! block 137
	bne	t0, zero, beq_else.21216	
	fadd	f0, f2, f0	! block 139
	subi	sp, sp, 40	! block 139
	sw	ra, 0(sp)	! block 139
	jal	ra, normalize.2484	! block 139
	lw	ra, 0(sp)	! block 139
	addi	sp, sp, 40	! block 139
	jal	zero, beq_cont.21217	
beq_else.21216:
	fless	t0, f2, f0	! block 140
	bne	t0, zero, beq_else.21218	
	jal	zero, beq_cont.21219	
beq_else.21218:
	fsub	f0, f0, f2	! block 142
	subi	sp, sp, 40	! block 142
	sw	ra, 0(sp)	! block 142
	jal	ra, normalize.2484	! block 142
	lw	ra, 0(sp)	! block 142
	addi	sp, sp, 40	! block 142
beq_cont.21219:
beq_cont.21217:
	jal	zero, beq_cont.21215	
beq_else.21214:
	la	tmp, l.14332	
	flw	f2, 0(tmp)	! block 138
	fless	t0, f2, f0	! block 138
	bne	t0, zero, beq_else.21220	
	jal	zero, beq_cont.21221	
beq_else.21220:
	fsub	f0, f0, f2	! block 146
	fless	t0, f1, f0	! block 146
	bne	t0, zero, beq_else.21222	
	fadd	f0, f2, f0	! block 147
	subi	sp, sp, 40	! block 147
	sw	ra, 0(sp)	! block 147
	jal	ra, normalize.2484	! block 147
	lw	ra, 0(sp)	! block 147
	addi	sp, sp, 40	! block 147
	jal	zero, beq_cont.21223	
beq_else.21222:
	fless	t0, f2, f0	! block 148
	bne	t0, zero, beq_else.21224	
	jal	zero, beq_cont.21225	
beq_else.21224:
	fsub	f0, f0, f2	! block 150
	subi	sp, sp, 40	! block 150
	sw	ra, 0(sp)	! block 150
	jal	ra, normalize.2484	! block 150
	lw	ra, 0(sp)	! block 150
	addi	sp, sp, 40	! block 150
beq_cont.21225:
beq_cont.21223:
beq_cont.21221:
beq_cont.21215:
	fless	t0, f0, f14	! block 154
	bne	t0, zero, beq_else.21226	
	fsub	f0, f0, f14	! block 155
	la	tmp, l.14372	
	flw	f1, 0(tmp)	! block 155
	fless	t0, f0, f1	! block 155
	bne	t0, zero, beq_else.21228	
	fsub	f0, f14, f0	! block 157
	subi	sp, sp, 40	! block 157
	sw	ra, 0(sp)	! block 157
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 157
	lw	ra, 0(sp)	! block 157
	addi	sp, sp, 40	! block 157
	jal	zero, beq_cont.21229	
beq_else.21228:
	subi	sp, sp, 40	! block 158
	sw	ra, 0(sp)	! block 158
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 158
	lw	ra, 0(sp)	! block 158
	addi	sp, sp, 40	! block 158
beq_cont.21229:
	fneg	f0, f0	! block 159
	jal	zero, beq_cont.21227	
beq_else.21226:
	la	tmp, l.14372	
	flw	f1, 0(tmp)	! block 156
	fless	t0, f0, f1	! block 156
	bne	t0, zero, beq_else.21230	
	fsub	f0, f14, f0	! block 160
	subi	sp, sp, 40	! block 160
	sw	ra, 0(sp)	! block 160
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 160
	lw	ra, 0(sp)	! block 160
	addi	sp, sp, 40	! block 160
	jal	zero, beq_cont.21231	
beq_else.21230:
	subi	sp, sp, 40	! block 161
	sw	ra, 0(sp)	! block 161
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 161
	lw	ra, 0(sp)	! block 161
	addi	sp, sp, 40	! block 161
beq_cont.21231:
beq_cont.21227:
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
	la	tmp, l.14374	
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
	la	tmp, l.14374	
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
	la	tmp, l.14374	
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
	bne	t0, t1, beq_else.21232	
	li	t0, 0	! block 2
	lw	s0, -12(sp)	! block 2
	lw	s1, -8(sp)	! block 2
	lw	s2, -4(sp)	! block 2
	ret
beq_else.21232:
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
	lw	t0, -40(sp)	! block 3
	bne	t0, zero, beq_else.21233	
	jal	zero, beq_cont.21234	
beq_else.21233:
	read_float	f0	! block 5
	la	tmp, l.14461	
	flw	f1, 0(tmp)	! block 5
	fmul	f0, f0, f1	! block 5
	fsw	f0, 0(s1)	! block 5
	read_float	f0	! block 5
	la	tmp, l.14461	
	flw	f1, 0(tmp)	! block 5
	fmul	f0, f0, f1	! block 5
	fsw	f0, 4(s1)	! block 5
	read_float	f0	! block 5
	la	tmp, l.14461	
	flw	f1, 0(tmp)	! block 5
	fmul	f0, f0, f1	! block 5
	fsw	f0, 8(s1)	! block 5
beq_cont.21234:
	li	t1, 2	! block 6
	lw	t0, -32(sp)	! block 6
	bne	t0, t1, beq_else.21235	
	li	t0, 1	! block 7
	sw	t0, -56(sp)	! block 7
	jal	zero, beq_cont.21236	
beq_else.21235:
	lw	t0, -44(sp)	! block 8
	sw	t0, -56(sp)	! block 8
beq_cont.21236:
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
	bne	t0, t1, beq_else.21237	
	flw	f1, 0(s0)	! block 10
	fiszero	t0, f1	! block 10
	bne	t0, zero, beq_else.21239	
	fiszero	t0, f1	! block 12
	bne	t0, zero, beq_else.21241	
	fispos	t0, f1	! block 14
	bne	t0, zero, beq_else.21243	
	la	tmp, l.14449	
	flw	f0, 0(tmp)	! block 16
	jal	zero, beq_cont.21244	
beq_else.21243:
	la	tmp, l.14373	
	flw	f0, 0(tmp)	! block 17
beq_cont.21244:
	jal	zero, beq_cont.21242	
beq_else.21241:
	la	tmp, l.14330	
	flw	f0, 0(tmp)	! block 15
beq_cont.21242:
	fsqr	f1, f1	! block 19
	finv	f1, f1	! block 19
	fmul	f0, f0, f1	! block 19
	jal	zero, beq_cont.21240	
beq_else.21239:
	la	tmp, l.14330	
	flw	f0, 0(tmp)	! block 13
beq_cont.21240:
	fsw	f0, 0(s0)	! block 20
	flw	f1, 4(s0)	! block 20
	fiszero	t0, f1	! block 20
	bne	t0, zero, beq_else.21245	
	fiszero	t0, f1	! block 21
	bne	t0, zero, beq_else.21247	
	fispos	t0, f1	! block 23
	bne	t0, zero, beq_else.21249	
	la	tmp, l.14449	
	flw	f0, 0(tmp)	! block 25
	jal	zero, beq_cont.21250	
beq_else.21249:
	la	tmp, l.14373	
	flw	f0, 0(tmp)	! block 26
beq_cont.21250:
	jal	zero, beq_cont.21248	
beq_else.21247:
	la	tmp, l.14330	
	flw	f0, 0(tmp)	! block 24
beq_cont.21248:
	fsqr	f1, f1	! block 28
	finv	f1, f1	! block 28
	fmul	f0, f0, f1	! block 28
	jal	zero, beq_cont.21246	
beq_else.21245:
	la	tmp, l.14330	
	flw	f0, 0(tmp)	! block 22
beq_cont.21246:
	fsw	f0, 4(s0)	! block 29
	flw	f1, 8(s0)	! block 29
	fiszero	t0, f1	! block 29
	bne	t0, zero, beq_else.21251	
	fiszero	t0, f1	! block 30
	bne	t0, zero, beq_else.21253	
	fispos	t0, f1	! block 32
	bne	t0, zero, beq_else.21255	
	la	tmp, l.14449	
	flw	f0, 0(tmp)	! block 34
	jal	zero, beq_cont.21256	
beq_else.21255:
	la	tmp, l.14373	
	flw	f0, 0(tmp)	! block 35
beq_cont.21256:
	jal	zero, beq_cont.21254	
beq_else.21253:
	la	tmp, l.14330	
	flw	f0, 0(tmp)	! block 33
beq_cont.21254:
	fsqr	f1, f1	! block 37
	finv	f1, f1	! block 37
	fmul	f0, f0, f1	! block 37
	jal	zero, beq_cont.21252	
beq_else.21251:
	la	tmp, l.14330	
	flw	f0, 0(tmp)	! block 31
beq_cont.21252:
	fsw	f0, 8(s0)	! block 38
	jal	zero, beq_cont.21238	
beq_else.21237:
	li	t1, 2	! block 11
	lw	t0, -32(sp)	! block 11
	bne	t0, t1, beq_else.21257	
	lw	t0, -44(sp)	! block 39
	xori	t1, t0, 1	! block 39
	mv	t0, s0	! block 39
	subi	sp, sp, 64	! block 39
	sw	ra, 0(sp)	! block 39
	jal	ra, vecunit_sgn.2559	! block 39
	lw	ra, 0(sp)	! block 39
	addi	sp, sp, 64	! block 39
	jal	zero, beq_cont.21258	
beq_else.21257:
beq_cont.21258:
beq_cont.21238:
	lw	t0, -40(sp)	! block 42
	bne	t0, zero, beq_else.21259	
	jal	zero, beq_cont.21260	
beq_else.21259:
	lw	t6, -20(sp)	! block 44
	mv	t0, s0	! block 44
	mv	t1, s1	! block 44
	subi	sp, sp, 64	! block 44
	sw	ra, 0(sp)	! block 44
	lw	tmp, 0(t6)	! block 44
	jalr	ra, tmp, 0	! block 44
	lw	ra, 0(sp)	! block 44
	addi	sp, sp, 64	! block 44
beq_cont.21260:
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
	blt	t0, t1, bge_else.21261	
	ret
bge_else.21261:
	lw	t6, -12(sp)	! block 3
	lw	t0, -4(sp)	! block 3
	subi	sp, sp, 24	! block 3
	sw	ra, 0(sp)	! block 3
	lw	tmp, 0(t6)	! block 3
	jalr	ra, tmp, 0	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 24	! block 3
	bne	t0, zero, beq_else.21262	
	lw	t0, -16(sp)	! block 4
	lw	t1, -4(sp)	! block 4
	sw	t1, 0(t0)	! block 4
	ret
beq_else.21262:
	lw	t0, -4(sp)	! block 5
	addi	t0, t0, 1	! block 5
	sw	t0, -20(sp)	! block 5
	li	t1, 60	! block 5
	lw	t0, -20(sp)	! block 5
	blt	t0, t1, bge_else.21263	
	ret
bge_else.21263:
	lw	t6, -12(sp)	! block 7
	lw	t0, -20(sp)	! block 7
	subi	sp, sp, 24	! block 7
	sw	ra, 0(sp)	! block 7
	lw	tmp, 0(t6)	! block 7
	jalr	ra, tmp, 0	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 24	! block 7
	bne	t0, zero, beq_else.21264	
	lw	t0, -16(sp)	! block 8
	lw	t1, -20(sp)	! block 8
	sw	t1, 0(t0)	! block 8
	ret
beq_else.21264:
	lw	t0, -20(sp)	! block 9
	addi	t0, t0, 1	! block 9
	sw	t0, -24(sp)	! block 9
	li	t1, 60	! block 9
	lw	t0, -24(sp)	! block 9
	blt	t0, t1, bge_else.21265	
	ret
bge_else.21265:
	lw	t6, -12(sp)	! block 11
	lw	t0, -24(sp)	! block 11
	subi	sp, sp, 32	! block 11
	sw	ra, 0(sp)	! block 11
	lw	tmp, 0(t6)	! block 11
	jalr	ra, tmp, 0	! block 11
	lw	ra, 0(sp)	! block 11
	addi	sp, sp, 32	! block 11
	bne	t0, zero, beq_else.21266	
	lw	t0, -16(sp)	! block 12
	lw	t1, -24(sp)	! block 12
	sw	t1, 0(t0)	! block 12
	ret
beq_else.21266:
	lw	t0, -24(sp)	! block 13
	addi	t0, t0, 1	! block 13
	sw	t0, -28(sp)	! block 13
	li	t1, 60	! block 13
	lw	t0, -28(sp)	! block 13
	blt	t0, t1, bge_else.21267	
	ret
bge_else.21267:
	lw	t6, -12(sp)	! block 15
	lw	t0, -28(sp)	! block 15
	subi	sp, sp, 32	! block 15
	sw	ra, 0(sp)	! block 15
	lw	tmp, 0(t6)	! block 15
	jalr	ra, tmp, 0	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 32	! block 15
	bne	t0, zero, beq_else.21268	
	lw	t0, -16(sp)	! block 16
	lw	t1, -28(sp)	! block 16
	sw	t1, 0(t0)	! block 16
	ret
beq_else.21268:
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
	bne	t0, t1, beq_else.21269	
	addi	t0, s2, 1	! block 2
	lw	s0, -12(sp)	! block 2
	lw	s1, -8(sp)	! block 2
	lw	s2, -4(sp)	! block 2
	jal	zero, min_caml_create_array	! block 2
beq_else.21269:
	addi	t0, s2, 1	! block 3
	sw	t0, -20(sp)	! block 3
	read_int	t0	! block 3
	sw	t0, -24(sp)	! block 3
	li	t1, -1	! block 3
	lw	t0, -24(sp)	! block 3
	bne	t0, t1, beq_else.21270	
	lw	t0, -20(sp)	! block 4
	addi	t0, t0, 1	! block 4
	subi	sp, sp, 32	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, min_caml_create_array	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 32	! block 4
	jal	zero, beq_cont.21271	
beq_else.21270:
	lw	t0, -20(sp)	! block 5
	addi	s1, t0, 1	! block 5
	read_int	t0	! block 5
	sw	t0, -28(sp)	! block 5
	li	t1, -1	! block 5
	lw	t0, -28(sp)	! block 5
	bne	t0, t1, beq_else.21272	
	addi	t0, s1, 1	! block 6
	subi	sp, sp, 32	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, min_caml_create_array	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 32	! block 6
	jal	zero, beq_cont.21273	
beq_else.21272:
	addi	s0, s1, 1	! block 7
	read_int	t0	! block 7
	sw	t0, -32(sp)	! block 7
	li	t1, -1	! block 7
	lw	t0, -32(sp)	! block 7
	bne	t0, t1, beq_else.21274	
	addi	t0, s0, 1	! block 8
	subi	sp, sp, 40	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 40	! block 8
	jal	zero, beq_cont.21275	
beq_else.21274:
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
beq_cont.21275:
	slli	t1, s1, 2	! block 10
	add	t2, t0, t1	! block 10
	lw	t1, -28(sp)	! block 10
	sw	t1, 0(t2)	! block 10
beq_cont.21273:
	lw	t1, -20(sp)	! block 11
	slli	t1, t1, 2	! block 11
	add	t2, t0, t1	! block 11
	lw	t1, -24(sp)	! block 11
	sw	t1, 0(t2)	! block 11
beq_cont.21271:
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
	bne	s1, t1, beq_else.21276	
	li	t0, 1	! block 2
	subi	sp, sp, 24	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, min_caml_create_array	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 24	! block 2
	mv	s1, t0	! block 2
	jal	zero, beq_cont.21277	
beq_else.21276:
	read_int	s0	! block 3
	li	t1, -1	! block 3
	bne	s0, t1, beq_else.21278	
	li	t0, 2	! block 4
	subi	sp, sp, 24	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, min_caml_create_array	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 24	! block 4
	jal	zero, beq_cont.21279	
beq_else.21278:
	read_int	s2	! block 5
	li	t1, -1	! block 5
	bne	s2, t1, beq_else.21280	
	li	t0, 3	! block 6
	subi	sp, sp, 24	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, min_caml_create_array	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 24	! block 6
	jal	zero, beq_cont.21281	
beq_else.21280:
	li	t0, 3	! block 7
	subi	sp, sp, 24	! block 7
	sw	ra, 0(sp)	! block 7
	jal	ra, read_net_item.2670	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 24	! block 7
	sw	s2, 8(t0)	! block 7
beq_cont.21281:
	sw	s0, 4(t0)	! block 8
beq_cont.21279:
	sw	s1, 0(t0)	! block 9
	mv	s1, t0	! block 9
beq_cont.21277:
	lw	t0, 0(s1)	! block 10
	li	t1, -1	! block 10
	bne	t0, t1, beq_else.21282	
	lw	t0, -16(sp)	! block 11
	addi	t0, t0, 1	! block 11
	mv	t1, s1	! block 11
	lw	s0, -12(sp)	! block 11
	lw	s1, -8(sp)	! block 11
	lw	s2, -4(sp)	! block 11
	jal	zero, min_caml_create_array	! block 11
beq_else.21282:
	lw	t0, -16(sp)	! block 12
	addi	s0, t0, 1	! block 12
	read_int	t0	! block 12
	sw	t0, -20(sp)	! block 12
	li	t1, -1	! block 12
	lw	t0, -20(sp)	! block 12
	bne	t0, t1, beq_else.21283	
	li	t0, 1	! block 13
	subi	sp, sp, 24	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 24	! block 13
	mv	s2, t0	! block 13
	jal	zero, beq_cont.21284	
beq_else.21283:
	read_int	s2	! block 14
	li	t1, -1	! block 14
	bne	s2, t1, beq_else.21285	
	li	t0, 2	! block 15
	subi	sp, sp, 24	! block 15
	sw	ra, 0(sp)	! block 15
	jal	ra, min_caml_create_array	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 24	! block 15
	jal	zero, beq_cont.21286	
beq_else.21285:
	li	t0, 2	! block 16
	subi	sp, sp, 24	! block 16
	sw	ra, 0(sp)	! block 16
	jal	ra, read_net_item.2670	! block 16
	lw	ra, 0(sp)	! block 16
	addi	sp, sp, 24	! block 16
	sw	s2, 4(t0)	! block 16
beq_cont.21286:
	lw	t1, -20(sp)	! block 17
	sw	t1, 0(t0)	! block 17
	mv	s2, t0	! block 17
beq_cont.21284:
	lw	t0, 0(s2)	! block 18
	li	t1, -1	! block 18
	bne	t0, t1, beq_else.21287	
	addi	t0, s0, 1	! block 19
	mv	t1, s2	! block 19
	subi	sp, sp, 24	! block 19
	sw	ra, 0(sp)	! block 19
	jal	ra, min_caml_create_array	! block 19
	lw	ra, 0(sp)	! block 19
	addi	sp, sp, 24	! block 19
	jal	zero, beq_cont.21288	
beq_else.21287:
	addi	t0, s0, 1	! block 20
	subi	sp, sp, 24	! block 20
	sw	ra, 0(sp)	! block 20
	jal	ra, read_or_network.2672	! block 20
	lw	ra, 0(sp)	! block 20
	addi	sp, sp, 24	! block 20
	slli	t1, s0, 2	! block 20
	add	t1, t0, t1	! block 20
	sw	s2, 0(t1)	! block 20
beq_cont.21288:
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
	bne	t0, t1, beq_else.21289	
	li	t0, 1	! block 2
	subi	sp, sp, 24	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, min_caml_create_array	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 24	! block 2
	jal	zero, beq_cont.21290	
beq_else.21289:
	read_int	t0	! block 3
	sw	t0, -24(sp)	! block 3
	li	t1, -1	! block 3
	lw	t0, -24(sp)	! block 3
	bne	t0, t1, beq_else.21291	
	li	t0, 2	! block 4
	subi	sp, sp, 32	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, min_caml_create_array	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 32	! block 4
	jal	zero, beq_cont.21292	
beq_else.21291:
	read_int	s1	! block 5
	li	t1, -1	! block 5
	bne	s1, t1, beq_else.21293	
	li	t0, 3	! block 6
	subi	sp, sp, 32	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, min_caml_create_array	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 32	! block 6
	jal	zero, beq_cont.21294	
beq_else.21293:
	li	t0, 3	! block 7
	subi	sp, sp, 32	! block 7
	sw	ra, 0(sp)	! block 7
	jal	ra, read_net_item.2670	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 32	! block 7
	sw	s1, 8(t0)	! block 7
beq_cont.21294:
	lw	t1, -24(sp)	! block 8
	sw	t1, 4(t0)	! block 8
beq_cont.21292:
	lw	t1, -20(sp)	! block 9
	sw	t1, 0(t0)	! block 9
beq_cont.21290:
	lw	t1, 0(t0)	! block 10
	li	t2, -1	! block 10
	bne	t1, t2, beq_else.21295	
	lw	s1, -8(sp)	! block 11
	lw	s2, -4(sp)	! block 11
	ret
beq_else.21295:
	slli	t2, s2, 2	! block 12
	lw	t1, -16(sp)	! block 12
	add	t1, t1, t2	! block 12
	sw	t0, 0(t1)	! block 12
	addi	t0, s2, 1	! block 12
	sw	t0, -28(sp)	! block 12
	read_int	s1	! block 12
	li	t1, -1	! block 12
	bne	s1, t1, beq_else.21296	
	li	t0, 1	! block 13
	subi	sp, sp, 32	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 32	! block 13
	jal	zero, beq_cont.21297	
beq_else.21296:
	read_int	s2	! block 14
	li	t1, -1	! block 14
	bne	s2, t1, beq_else.21298	
	li	t0, 2	! block 15
	subi	sp, sp, 32	! block 15
	sw	ra, 0(sp)	! block 15
	jal	ra, min_caml_create_array	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 32	! block 15
	jal	zero, beq_cont.21299	
beq_else.21298:
	li	t0, 2	! block 16
	subi	sp, sp, 32	! block 16
	sw	ra, 0(sp)	! block 16
	jal	ra, read_net_item.2670	! block 16
	lw	ra, 0(sp)	! block 16
	addi	sp, sp, 32	! block 16
	sw	s2, 4(t0)	! block 16
beq_cont.21299:
	sw	s1, 0(t0)	! block 17
beq_cont.21297:
	lw	t1, 0(t0)	! block 18
	li	t2, -1	! block 18
	bne	t1, t2, beq_else.21300	
	lw	s1, -8(sp)	! block 19
	lw	s2, -4(sp)	! block 19
	ret
beq_else.21300:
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
	bne	t5, zero, beq_else.21301	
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
	bne	t6, zero, beq_else.21302	
	fneg	f3, f3	! block 4
	jal	zero, beq_cont.21303	
beq_else.21302:
beq_cont.21303:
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
	bne	t0, zero, beq_else.21304	
	li	t0, 0	! block 7
	ret
beq_else.21304:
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
	bne	t0, zero, beq_else.21305	
	li	t0, 0	! block 9
	ret
beq_else.21305:
	lw	t0, -4(sp)	! block 10
	fsw	f3, 0(t0)	! block 10
	li	t0, 1	! block 10
	ret
beq_else.21301:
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
	fispos	t0, f3	! block 1
	bne	t0, zero, beq_else.21306	
	li	t0, 0	! block 2
	ret
beq_else.21306:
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
	lw	t1, 12(t0)	! block 1
	bne	t1, zero, beq_else.21307	
	fmv	f0, f3	! block 2
	ret
beq_else.21307:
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
	lw	t1, 16(t0)	! block 1
	flw	f7, 0(t1)	! block 1
	fmul	f15, f6, f7	! block 1
	fmul	f6, f1, f4	! block 1
	lw	t1, 16(t0)	! block 1
	flw	f7, 4(t1)	! block 1
	fmul	f6, f6, f7	! block 1
	fadd	f15, f15, f6	! block 1
	fmul	f6, f2, f5	! block 1
	lw	t1, 16(t0)	! block 1
	flw	f7, 8(t1)	! block 1
	fmul	f6, f6, f7	! block 1
	fadd	f6, f15, f6	! block 1
	lw	t1, 12(t0)	! block 1
	bne	t1, zero, beq_else.21308	
	fmv	f0, f6	! block 2
	flw	f15, -4(sp)	! block 2
	ret
beq_else.21308:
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
	bne	t0, zero, beq_else.21309	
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
	bne	t1, t0, beq_else.21310	
	la	tmp, l.14373	
	flw	f1, 0(tmp)	! block 4
	fsub	f0, f0, f1	! block 4
	jal	zero, beq_cont.21311	
beq_else.21310:
beq_cont.21311:
	fsqr	f1, f15	! block 6
	fmul	f0, f14, f0	! block 6
	fsub	f0, f1, f0	! block 6
	fispos	t0, f0	! block 6
	bne	t0, zero, beq_else.21312	
	li	t0, 0	! block 7
	flw	f14, -8(sp)	! block 7
	flw	f15, -4(sp)	! block 7
	lw	s1, -16(sp)	! block 7
	lw	s2, -12(sp)	! block 7
	ret
beq_else.21312:
	fsqrt	f0, f0	! block 8
	lw	t0, 24(s1)	! block 8
	bne	t0, zero, beq_else.21313	
	fneg	f0, f0	! block 9
	jal	zero, beq_cont.21314	
beq_else.21313:
beq_cont.21314:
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
beq_else.21309:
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
	lw	t1, 16(t6)	! block 1
	lw	t3, 12(t6)	! block 1
	sw	t3, -20(sp)	! block 1
	lw	t5, 8(t6)	! block 1
	lw	t3, 4(t6)	! block 1
	slli	t0, t0, 2	! block 1
	add	t0, t3, t0	! block 1
	lw	s2, 0(t0)	! block 1
	flw	f0, 0(t2)	! block 1
	lw	t0, 20(s2)	! block 1
	flw	f1, 0(t0)	! block 1
	fsub	f0, f0, f1	! block 1
	fsw	f0, -24(sp)	! block 1
	li	t3, 1	! block 1
	flw	f0, 4(t2)	! block 1
	lw	t0, 20(s2)	! block 1
	flw	f1, 4(t0)	! block 1
	fsub	f15, f0, f1	! block 1
	li	t4, 2	! block 1
	flw	f0, 8(t2)	! block 1
	lw	t0, 20(s2)	! block 1
	flw	f1, 8(t0)	! block 1
	fsub	f14, f0, f1	! block 1
	lw	t0, 4(s2)	! block 1
	bne	t0, t3, beq_else.21315	
	lw	t6, -20(sp)	! block 2
	mv	t0, s2	! block 2
	mv	t1, s1	! block 2
	mv	t2, zero	! block 2
	flw	f0, -24(sp)	! block 2
	fmv	f1, f15	! block 2
	fmv	f2, f14	! block 2
	subi	sp, sp, 32	! block 2
	sw	ra, 0(sp)	! block 2
	lw	tmp, 0(t6)	! block 2
	jalr	ra, tmp, 0	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 32	! block 2
	bne	t0, zero, beq_else.21316	
	li	t2, 1	! block 4
	li	t3, 2	! block 4
	lw	t6, -20(sp)	! block 4
	mv	t0, s2	! block 4
	mv	t1, s1	! block 4
	mv	t4, zero	! block 4
	fmv	f0, f15	! block 4
	fmv	f1, f14	! block 4
	flw	f2, -24(sp)	! block 4
	subi	sp, sp, 32	! block 4
	sw	ra, 0(sp)	! block 4
	lw	tmp, 0(t6)	! block 4
	jalr	ra, tmp, 0	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 32	! block 4
	bne	t0, zero, beq_else.21317	
	li	t2, 2	! block 6
	li	t4, 1	! block 6
	lw	t6, -20(sp)	! block 6
	mv	t0, s2	! block 6
	mv	t1, s1	! block 6
	mv	t3, zero	! block 6
	fmv	f0, f14	! block 6
	flw	f1, -24(sp)	! block 6
	fmv	f2, f15	! block 6
	subi	sp, sp, 32	! block 6
	sw	ra, 0(sp)	! block 6
	lw	tmp, 0(t6)	! block 6
	jalr	ra, tmp, 0	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 32	! block 6
	bne	t0, zero, beq_else.21318	
	li	t0, 0	! block 8
	flw	f14, -8(sp)	! block 8
	flw	f15, -4(sp)	! block 8
	lw	s1, -16(sp)	! block 8
	lw	s2, -12(sp)	! block 8
	ret
beq_else.21318:
	li	t0, 3	! block 9
	flw	f14, -8(sp)	! block 9
	flw	f15, -4(sp)	! block 9
	lw	s1, -16(sp)	! block 9
	lw	s2, -12(sp)	! block 9
	ret
beq_else.21317:
	li	t0, 2	! block 7
	flw	f14, -8(sp)	! block 7
	flw	f15, -4(sp)	! block 7
	lw	s1, -16(sp)	! block 7
	lw	s2, -12(sp)	! block 7
	ret
beq_else.21316:
	li	t0, 1	! block 5
	flw	f14, -8(sp)	! block 5
	flw	f15, -4(sp)	! block 5
	lw	s1, -16(sp)	! block 5
	lw	s2, -12(sp)	! block 5
	ret
beq_else.21315:
	bne	t0, t4, beq_else.21319	
	lw	t1, 16(s2)	! block 10
	flw	f0, 0(s1)	! block 10
	flw	f1, 0(t1)	! block 10
	fmul	f0, f0, f1	! block 10
	flw	f1, 4(s1)	! block 10
	flw	f2, 4(t1)	! block 10
	fmul	f1, f1, f2	! block 10
	fadd	f0, f0, f1	! block 10
	flw	f1, 8(s1)	! block 10
	flw	f2, 8(t1)	! block 10
	fmul	f1, f1, f2	! block 10
	fadd	f2, f0, f1	! block 10
	fispos	t0, f2	! block 10
	bne	t0, zero, beq_else.21320	
	li	t0, 0	! block 12
	flw	f14, -8(sp)	! block 12
	flw	f15, -4(sp)	! block 12
	lw	s1, -16(sp)	! block 12
	lw	s2, -12(sp)	! block 12
	ret
beq_else.21320:
	flw	f1, 0(t1)	! block 13
	flw	f0, -24(sp)	! block 13
	fmul	f0, f1, f0	! block 13
	flw	f1, 4(t1)	! block 13
	fmul	f1, f1, f15	! block 13
	fadd	f0, f0, f1	! block 13
	flw	f1, 8(t1)	! block 13
	fmul	f1, f1, f14	! block 13
	fadd	f0, f0, f1	! block 13
	fneg	f0, f0	! block 13
	finv	f1, f2	! block 13
	fmul	f0, f0, f1	! block 13
	fsw	f0, 0(t5)	! block 13
	li	t0, 1	! block 13
	flw	f14, -8(sp)	! block 13
	flw	f15, -4(sp)	! block 13
	lw	s1, -16(sp)	! block 13
	lw	s2, -12(sp)	! block 13
	ret
beq_else.21319:
	mv	t6, t1	! block 11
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
	fless	t3, f4, f3	! block 1
	bne	t3, zero, beq_else.21321	
	li	t3, 0	! block 2
	jal	zero, beq_cont.21322	
beq_else.21321:
	flw	f3, 8(t1)	! block 3
	fmul	f3, f3, f5	! block 3
	fadd	f3, f3, f2	! block 3
	fabs	f4, f3	! block 3
	lw	t3, 16(t0)	! block 3
	flw	f3, 8(t3)	! block 3
	fless	t3, f4, f3	! block 3
	bne	t3, zero, beq_else.21323	
	li	t3, 0	! block 4
	jal	zero, beq_cont.21324	
beq_else.21323:
	flw	f3, 4(t2)	! block 5
	fiszero	t3, f3	! block 5
	xori	t3, t3, 1	! block 5
beq_cont.21324:
beq_cont.21322:
	bne	t3, zero, beq_else.21325	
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
	bne	t3, zero, beq_else.21326	
	li	t3, 0	! block 10
	jal	zero, beq_cont.21327	
beq_else.21326:
	flw	f3, 8(t1)	! block 11
	fmul	f3, f3, f5	! block 11
	fadd	f3, f3, f2	! block 11
	fabs	f4, f3	! block 11
	lw	t3, 16(t0)	! block 11
	flw	f3, 8(t3)	! block 11
	fless	t3, f4, f3	! block 11
	bne	t3, zero, beq_else.21328	
	li	t3, 0	! block 12
	jal	zero, beq_cont.21329	
beq_else.21328:
	flw	f3, 12(t2)	! block 13
	fiszero	t3, f3	! block 13
	xori	t3, t3, 1	! block 13
beq_cont.21329:
beq_cont.21327:
	bne	t3, zero, beq_else.21330	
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
	bne	t3, zero, beq_else.21331	
	li	t0, 0	! block 18
	jal	zero, beq_cont.21332	
beq_else.21331:
	flw	f0, 4(t1)	! block 19
	fmul	f0, f0, f2	! block 19
	fadd	f0, f0, f1	! block 19
	fabs	f1, f0	! block 19
	lw	t0, 16(t0)	! block 19
	flw	f0, 4(t0)	! block 19
	fless	t0, f1, f0	! block 19
	bne	t0, zero, beq_else.21333	
	li	t0, 0	! block 20
	jal	zero, beq_cont.21334	
beq_else.21333:
	flw	f0, 20(t2)	! block 21
	fiszero	t0, f0	! block 21
	xori	t0, t0, 1	! block 21
beq_cont.21334:
beq_cont.21332:
	bne	t0, zero, beq_else.21335	
	li	t0, 0	! block 24
	ret
beq_else.21335:
	fsw	f2, 0(t4)	! block 25
	li	t0, 3	! block 25
	ret
beq_else.21330:
	fsw	f5, 0(t4)	! block 17
	li	t0, 2	! block 17
	ret
beq_else.21325:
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
	bne	t0, zero, beq_else.21336	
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
	bne	t1, t0, beq_else.21337	
	la	tmp, l.14373	
	flw	f1, 0(tmp)	! block 4
	fsub	f0, f0, f1	! block 4
	jal	zero, beq_cont.21338	
beq_else.21337:
beq_cont.21338:
	fsqr	f1, f15	! block 6
	fmul	f0, f14, f0	! block 6
	fsub	f0, f1, f0	! block 6
	fispos	t0, f0	! block 6
	bne	t0, zero, beq_else.21339	
	li	t0, 0	! block 7
	flw	f14, -8(sp)	! block 7
	flw	f15, -4(sp)	! block 7
	lw	s1, -16(sp)	! block 7
	lw	s2, -12(sp)	! block 7
	ret
beq_else.21339:
	lw	t0, 24(s1)	! block 8
	bne	t0, zero, beq_else.21340	
	fsqrt	f0, f0	! block 9
	fsub	f0, f15, f0	! block 9
	flw	f1, 16(s2)	! block 9
	fmul	f0, f0, f1	! block 9
	lw	t0, -20(sp)	! block 9
	fsw	f0, 0(t0)	! block 9
	jal	zero, beq_cont.21341	
beq_else.21340:
	fsqrt	f0, f0	! block 10
	fadd	f0, f0, f15	! block 10
	flw	f1, 16(s2)	! block 10
	fmul	f0, f0, f1	! block 10
	lw	t0, -20(sp)	! block 10
	fsw	f0, 0(t0)	! block 10
beq_cont.21341:
	li	t0, 1	! block 11
	flw	f14, -8(sp)	! block 11
	flw	f15, -4(sp)	! block 11
	lw	s1, -16(sp)	! block 11
	lw	s2, -12(sp)	! block 11
	ret
beq_else.21336:
	li	t0, 0	! block 3
	flw	f14, -8(sp)	! block 3
	flw	f15, -4(sp)	! block 3
	lw	s1, -16(sp)	! block 3
	lw	s2, -12(sp)	! block 3
	ret
solver_second_fast2.2752:
	lw	t4, 4(t6)	! block 1
	flw	f3, 0(t1)	! block 1
	fiszero	t3, f3	! block 1
	bne	t3, zero, beq_else.21342	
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
	bne	t2, zero, beq_else.21343	
	li	t0, 0	! block 4
	ret
beq_else.21343:
	lw	t0, 24(t0)	! block 5
	bne	t0, zero, beq_else.21344	
	fsqrt	f0, f0	! block 6
	fsub	f1, f2, f0	! block 6
	flw	f0, 16(t1)	! block 6
	fmul	f0, f1, f0	! block 6
	fsw	f0, 0(t4)	! block 6
	jal	zero, beq_cont.21345	
beq_else.21344:
	fsqrt	f0, f0	! block 7
	fadd	f1, f0, f2	! block 7
	flw	f0, 16(t1)	! block 7
	fmul	f0, f1, f0	! block 7
	fsw	f0, 0(t4)	! block 7
beq_cont.21345:
	li	t0, 1	! block 8
	ret
beq_else.21342:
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
	bne	t1, zero, beq_else.21346	
	lw	t2, 24(s1)	! block 2
	flw	f0, 0(s2)	! block 2
	fisneg	t1, f0	! block 2
	xor	t1, t2, t1	! block 2
	lw	t2, 16(s1)	! block 2
	flw	f0, 0(t2)	! block 2
	bne	t1, zero, beq_else.21348	
	fneg	f0, f0	! block 4
	jal	zero, beq_cont.21349	
beq_else.21348:
beq_cont.21349:
	fsw	f0, 0(t0)	! block 6
	la	tmp, l.14373	
	flw	f0, 0(tmp)	! block 6
	flw	f1, 0(s2)	! block 6
	finv	f1, f1	! block 6
	fmul	f0, f0, f1	! block 6
	fsw	f0, 4(t0)	! block 6
	jal	zero, beq_cont.21347	
beq_else.21346:
	la	tmp, l.14330	
	flw	f0, 0(tmp)	! block 3
	fsw	f0, 4(t0)	! block 3
beq_cont.21347:
	flw	f0, 4(s2)	! block 7
	fiszero	t1, f0	! block 7
	bne	t1, zero, beq_else.21350	
	lw	t2, 24(s1)	! block 8
	flw	f0, 4(s2)	! block 8
	fisneg	t1, f0	! block 8
	xor	t1, t2, t1	! block 8
	lw	t2, 16(s1)	! block 8
	flw	f0, 4(t2)	! block 8
	bne	t1, zero, beq_else.21352	
	fneg	f0, f0	! block 10
	jal	zero, beq_cont.21353	
beq_else.21352:
beq_cont.21353:
	fsw	f0, 8(t0)	! block 12
	la	tmp, l.14373	
	flw	f0, 0(tmp)	! block 12
	flw	f1, 4(s2)	! block 12
	finv	f1, f1	! block 12
	fmul	f0, f0, f1	! block 12
	fsw	f0, 12(t0)	! block 12
	jal	zero, beq_cont.21351	
beq_else.21350:
	la	tmp, l.14330	
	flw	f0, 0(tmp)	! block 9
	fsw	f0, 12(t0)	! block 9
beq_cont.21351:
	flw	f0, 8(s2)	! block 13
	fiszero	t1, f0	! block 13
	bne	t1, zero, beq_else.21354	
	lw	t2, 24(s1)	! block 14
	flw	f0, 8(s2)	! block 14
	fisneg	t1, f0	! block 14
	xor	t1, t2, t1	! block 14
	lw	t2, 16(s1)	! block 14
	flw	f0, 8(t2)	! block 14
	bne	t1, zero, beq_else.21356	
	fneg	f0, f0	! block 16
	jal	zero, beq_cont.21357	
beq_else.21356:
beq_cont.21357:
	fsw	f0, 16(t0)	! block 18
	la	tmp, l.14373	
	flw	f0, 0(tmp)	! block 18
	flw	f1, 8(s2)	! block 18
	finv	f1, f1	! block 18
	fmul	f0, f0, f1	! block 18
	fsw	f0, 20(t0)	! block 18
	jal	zero, beq_cont.21355	
beq_else.21354:
	la	tmp, l.14330	
	flw	f0, 0(tmp)	! block 15
	fsw	f0, 20(t0)	! block 15
beq_cont.21355:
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
	bne	t1, zero, beq_else.21358	
	la	tmp, l.14330	
	flw	f0, 0(tmp)	! block 2
	fsw	f0, 0(t0)	! block 2
	jal	zero, beq_cont.21359	
beq_else.21358:
	la	tmp, l.14449	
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
beq_cont.21359:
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
	lw	t0, 12(s1)	! block 1
	bne	t0, zero, beq_else.21360	
	fsw	f3, 4(s0)	! block 2
	fsw	f4, 8(s0)	! block 2
	fsw	f5, 12(s0)	! block 2
	jal	zero, beq_cont.21361	
beq_else.21360:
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
beq_cont.21361:
	fiszero	t0, f0	! block 4
	bne	t0, zero, beq_else.21362	
	la	tmp, l.14373	
	flw	f1, 0(tmp)	! block 5
	finv	f0, f0	! block 5
	fmul	f0, f1, f0	! block 5
	fsw	f0, 16(s0)	! block 5
	jal	zero, beq_cont.21363	
beq_else.21362:
beq_cont.21363:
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
	blt	s1, zero, bge_else.21364	
	slli	t1, s1, 2	! block 2
	lw	t0, -20(sp)	! block 2
	add	t0, t0, t1	! block 2
	lw	t1, 0(t0)	! block 2
	lw	s2, 4(s0)	! block 2
	lw	t0, 0(s0)	! block 2
	lw	t3, 4(t1)	! block 2
	li	t2, 1	! block 2
	bne	t3, t2, beq_else.21365	
	subi	sp, sp, 24	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, setup_rect_table.2762	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 24	! block 4
	slli	t1, s1, 2	! block 4
	add	t1, s2, t1	! block 4
	sw	t0, 0(t1)	! block 4
	jal	zero, beq_cont.21366	
beq_else.21365:
	li	t2, 2	! block 5
	bne	t3, t2, beq_else.21367	
	subi	sp, sp, 24	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, setup_surface_table.2765	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 24	! block 6
	slli	t1, s1, 2	! block 6
	add	t1, s2, t1	! block 6
	sw	t0, 0(t1)	! block 6
	jal	zero, beq_cont.21368	
beq_else.21367:
	subi	sp, sp, 24	! block 7
	sw	ra, 0(sp)	! block 7
	jal	ra, setup_second_table.2768	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 24	! block 7
	slli	t1, s1, 2	! block 7
	add	t1, s2, t1	! block 7
	sw	t0, 0(t1)	! block 7
beq_cont.21368:
beq_cont.21366:
	li	t2, 1	! block 9
	subi	s1, s1, 1	! block 9
	blt	s1, zero, bge_else.21369	
	slli	t1, s1, 2	! block 10
	lw	t0, -20(sp)	! block 10
	add	t0, t0, t1	! block 10
	lw	t1, 0(t0)	! block 10
	lw	s2, 4(s0)	! block 10
	lw	t0, 0(s0)	! block 10
	lw	t3, 4(t1)	! block 10
	bne	t3, t2, beq_else.21370	
	subi	sp, sp, 24	! block 12
	sw	ra, 0(sp)	! block 12
	jal	ra, setup_rect_table.2762	! block 12
	lw	ra, 0(sp)	! block 12
	addi	sp, sp, 24	! block 12
	slli	t1, s1, 2	! block 12
	add	t1, s2, t1	! block 12
	sw	t0, 0(t1)	! block 12
	jal	zero, beq_cont.21371	
beq_else.21370:
	li	t2, 2	! block 13
	bne	t3, t2, beq_else.21372	
	subi	sp, sp, 24	! block 14
	sw	ra, 0(sp)	! block 14
	jal	ra, setup_surface_table.2765	! block 14
	lw	ra, 0(sp)	! block 14
	addi	sp, sp, 24	! block 14
	slli	t1, s1, 2	! block 14
	add	t1, s2, t1	! block 14
	sw	t0, 0(t1)	! block 14
	jal	zero, beq_cont.21373	
beq_else.21372:
	subi	sp, sp, 24	! block 15
	sw	ra, 0(sp)	! block 15
	jal	ra, setup_second_table.2768	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 24	! block 15
	slli	t1, s1, 2	! block 15
	add	t1, s2, t1	! block 15
	sw	t0, 0(t1)	! block 15
beq_cont.21373:
beq_cont.21371:
	subi	t1, s1, 1	! block 17
	lw	t6, -16(sp)	! block 17
	mv	t0, s0	! block 17
	lw	s0, -12(sp)	! block 17
	lw	s1, -8(sp)	! block 17
	lw	s2, -4(sp)	! block 17
	lw	tmp, 0(t6)	! block 17
	jalr	zero, tmp, 0	! block 17
bge_else.21369:
	lw	s0, -12(sp)	! block 11
	lw	s1, -8(sp)	! block 11
	lw	s2, -4(sp)	! block 11
	ret
bge_else.21364:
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
	lw	t1, 4(t0)	! block 1
	lw	t0, -16(sp)	! block 1
	blt	t0, zero, bge_else.21374	
	lw	t0, -16(sp)	! block 2
	slli	t0, t0, 2	! block 2
	add	t0, t1, t0	! block 2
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
	bne	s2, t1, beq_else.21375	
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
	jal	zero, beq_cont.21376	
beq_else.21375:
	blt	t1, s2, bge_else.21377	
	jal	zero, bge_cont.21378	
bge_else.21377:
	flw	f0, 0(s1)	! block 7
	flw	f1, 4(s1)	! block 7
	flw	f2, 8(s1)	! block 7
	subi	sp, sp, 24	! block 7
	sw	ra, 0(sp)	! block 7
	jal	ra, quadratic.2699	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 24	! block 7
	li	t0, 3	! block 7
	bne	s2, t0, beq_else.21379	
	la	tmp, l.14373	
	flw	f1, 0(tmp)	! block 8
	fsub	f0, f0, f1	! block 8
	jal	zero, beq_cont.21380	
beq_else.21379:
beq_cont.21380:
	fsw	f0, 12(s1)	! block 10
bge_cont.21378:
beq_cont.21376:
	lw	t0, -16(sp)	! block 12
	subi	t1, t0, 1	! block 12
	lw	t6, -20(sp)	! block 12
	mv	t0, s0	! block 12
	lw	s0, -12(sp)	! block 12
	lw	s1, -8(sp)	! block 12
	lw	s2, -4(sp)	! block 12
	lw	tmp, 0(t6)	! block 12
	jalr	zero, tmp, 0	! block 12
bge_else.21374:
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
	bne	t0, t2, beq_else.21381	
	fabs	f0, f0	! block 2
	lw	t0, -4(sp)	! block 2
	lw	t0, 16(t0)	! block 2
	flw	f3, 0(t0)	! block 2
	fless	t0, f0, f3	! block 2
	bne	t0, zero, beq_else.21382	
	li	t0, 0	! block 4
	jal	zero, beq_cont.21383	
beq_else.21382:
	fabs	f0, f1	! block 5
	lw	t0, -4(sp)	! block 5
	lw	t0, 16(t0)	! block 5
	flw	f1, 4(t0)	! block 5
	fless	t0, f0, f1	! block 5
	bne	t0, zero, beq_else.21384	
	li	t0, 0	! block 6
	jal	zero, beq_cont.21385	
beq_else.21384:
	fabs	f0, f2	! block 7
	lw	t0, -4(sp)	! block 7
	lw	t0, 16(t0)	! block 7
	flw	f1, 8(t0)	! block 7
	fless	t0, f0, f1	! block 7
beq_cont.21385:
beq_cont.21383:
	bne	t0, zero, beq_else.21386	
	lw	t0, -4(sp)	! block 10
	lw	t0, 24(t0)	! block 10
	xori	t0, t0, 1	! block 10
	ret
beq_else.21386:
	lw	t0, -4(sp)	! block 11
	lw	t0, 24(t0)	! block 11
	ret
beq_else.21381:
	bne	t0, t1, beq_else.21387	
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
beq_else.21387:
	lw	t0, -4(sp)	! block 13
	subi	sp, sp, 8	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, quadratic.2699	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 8	! block 13
	lw	t0, -4(sp)	! block 13
	lw	t1, 4(t0)	! block 13
	li	t0, 3	! block 13
	bne	t1, t0, beq_else.21388	
	la	tmp, l.14373	
	flw	f1, 0(tmp)	! block 14
	fsub	f0, f0, f1	! block 14
	jal	zero, beq_cont.21389	
beq_else.21388:
beq_cont.21389:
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
	bne	t1, t0, beq_else.21390	
	li	t0, 1	! block 2
	ret
beq_else.21390:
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
	bne	t2, t1, beq_else.21391	
	fabs	f0, f0	! block 4
	lw	t0, -32(sp)	! block 4
	lw	t0, 16(t0)	! block 4
	flw	f3, 0(t0)	! block 4
	fless	t0, f0, f3	! block 4
	bne	t0, zero, beq_else.21393	
	li	t0, 0	! block 6
	jal	zero, beq_cont.21394	
beq_else.21393:
	fabs	f0, f1	! block 7
	lw	t0, -32(sp)	! block 7
	lw	t0, 16(t0)	! block 7
	flw	f1, 4(t0)	! block 7
	fless	t0, f0, f1	! block 7
	bne	t0, zero, beq_else.21395	
	li	t0, 0	! block 8
	jal	zero, beq_cont.21396	
beq_else.21395:
	fabs	f0, f2	! block 9
	lw	t0, -32(sp)	! block 9
	lw	t0, 16(t0)	! block 9
	flw	f1, 8(t0)	! block 9
	fless	t0, f0, f1	! block 9
beq_cont.21396:
beq_cont.21394:
	bne	t0, zero, beq_else.21397	
	lw	t0, -32(sp)	! block 12
	lw	t0, 24(t0)	! block 12
	xori	t0, t0, 1	! block 12
	jal	zero, beq_cont.21398	
beq_else.21397:
	lw	t0, -32(sp)	! block 13
	lw	t0, 24(t0)	! block 13
beq_cont.21398:
	jal	zero, beq_cont.21392	
beq_else.21391:
	bne	t2, t0, beq_else.21399	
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
	jal	zero, beq_cont.21400	
beq_else.21399:
	lw	t0, -32(sp)	! block 16
	subi	sp, sp, 40	! block 16
	sw	ra, 0(sp)	! block 16
	jal	ra, quadratic.2699	! block 16
	lw	ra, 0(sp)	! block 16
	addi	sp, sp, 40	! block 16
	lw	t0, -32(sp)	! block 16
	lw	t1, 4(t0)	! block 16
	li	t0, 3	! block 16
	bne	t1, t0, beq_else.21401	
	la	tmp, l.14373	
	flw	f1, 0(tmp)	! block 17
	fsub	f0, f0, f1	! block 17
	jal	zero, beq_cont.21402	
beq_else.21401:
beq_cont.21402:
	lw	t0, -32(sp)	! block 19
	lw	t1, 24(t0)	! block 19
	fisneg	t0, f0	! block 19
	xor	t0, t1, t0	! block 19
	xori	t0, t0, 1	! block 19
beq_cont.21400:
beq_cont.21392:
	bne	t0, zero, beq_else.21403	
	lw	t0, -20(sp)	! block 22
	addi	t0, t0, 1	! block 22
	sw	t0, -36(sp)	! block 22
	lw	t0, -36(sp)	! block 22
	slli	t1, t0, 2	! block 22
	lw	t0, -16(sp)	! block 22
	add	t0, t0, t1	! block 22
	lw	t1, 0(t0)	! block 22
	li	t0, -1	! block 22
	bne	t1, t0, beq_else.21404	
	li	t0, 1	! block 24
	ret
beq_else.21404:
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
	bne	t0, zero, beq_else.21405	
	lw	t0, -36(sp)	! block 26
	addi	t0, t0, 1	! block 26
	lw	t6, -24(sp)	! block 26
	lw	t1, -16(sp)	! block 26
	flw	f0, -12(sp)	! block 26
	flw	f1, -8(sp)	! block 26
	flw	f2, -4(sp)	! block 26
	lw	tmp, 0(t6)	! block 26
	jalr	zero, tmp, 0	! block 26
beq_else.21405:
	li	t0, 0	! block 27
	ret
beq_else.21403:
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
	bne	t3, t0, beq_else.21406	
	li	t0, 0	! block 2
	lw	s1, -8(sp)	! block 2
	lw	s2, -4(sp)	! block 2
	ret
beq_else.21406:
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
	bne	t5, t3, beq_else.21407	
	lw	t1, -20(sp)	! block 4
	subi	sp, sp, 48	! block 4
	sw	ra, 0(sp)	! block 4
	lw	tmp, 0(t6)	! block 4
	jalr	ra, tmp, 0	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 48	! block 4
	jal	zero, beq_cont.21408	
beq_else.21407:
	bne	t5, t4, beq_else.21409	
	flw	f3, 0(t2)	! block 6
	fisneg	t0, f3	! block 6
	bne	t0, zero, beq_else.21411	
	li	t0, 0	! block 8
	jal	zero, beq_cont.21412	
beq_else.21411:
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
beq_cont.21412:
	jal	zero, beq_cont.21410	
beq_else.21409:
	mv	t6, t1	! block 7
	mv	t1, t2	! block 7
	subi	sp, sp, 48	! block 7
	sw	ra, 0(sp)	! block 7
	lw	tmp, 0(t6)	! block 7
	jalr	ra, tmp, 0	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 48	! block 7
beq_cont.21410:
beq_cont.21408:
	lw	t1, -24(sp)	! block 12
	flw	f1, 0(t1)	! block 12
	bne	t0, zero, beq_else.21413	
	li	t0, 0	! block 13
	jal	zero, beq_cont.21414	
beq_else.21413:
	la	tmp, l.14927	
	flw	f0, 0(tmp)	! block 14
	fless	t0, f1, f0	! block 14
beq_cont.21414:
	bne	t0, zero, beq_else.21415	
	lw	t0, -40(sp)	! block 16
	slli	t1, t0, 2	! block 16
	lw	t0, -28(sp)	! block 16
	add	t0, t0, t1	! block 16
	lw	t0, 0(t0)	! block 16
	lw	t0, 24(t0)	! block 16
	bne	t0, zero, beq_else.21416	
	li	t0, 0	! block 18
	lw	s1, -8(sp)	! block 18
	lw	s2, -4(sp)	! block 18
	ret
beq_else.21416:
	lw	t0, -16(sp)	! block 19
	addi	t0, t0, 1	! block 19
	mv	t6, s1	! block 19
	lw	t1, -12(sp)	! block 19
	lw	s1, -8(sp)	! block 19
	lw	s2, -4(sp)	! block 19
	lw	tmp, 0(t6)	! block 19
	jalr	zero, tmp, 0	! block 19
beq_else.21415:
	la	tmp, l.14928	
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
	bne	t1, t0, beq_else.21417	
	li	t0, 1	! block 20
	jal	zero, beq_cont.21418	
beq_else.21417:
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
	bne	t0, zero, beq_else.21419	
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
	jal	zero, beq_cont.21420	
beq_else.21419:
	li	t0, 0	! block 23
beq_cont.21420:
beq_cont.21418:
	bne	t0, zero, beq_else.21421	
	lw	t0, -16(sp)	! block 26
	addi	t0, t0, 1	! block 26
	mv	t6, s1	! block 26
	lw	t1, -12(sp)	! block 26
	lw	s1, -8(sp)	! block 26
	lw	s2, -4(sp)	! block 26
	lw	tmp, 0(t6)	! block 26
	jalr	zero, tmp, 0	! block 26
beq_else.21421:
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
	bne	t1, t0, beq_else.21422	
	li	t0, 0	! block 2
	ret
beq_else.21422:
	slli	t1, t1, 2	! block 3
	lw	t0, -20(sp)	! block 3
	add	t0, t0, t1	! block 3
	lw	t1, 0(t0)	! block 3
	lw	t6, -16(sp)	! block 3
	mv	t0, zero	! block 3
	subi	sp, sp, 24	! block 3
	sw	ra, 0(sp)	! block 3
	lw	tmp, 0(t6)	! block 3
	jalr	ra, tmp, 0	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 24	! block 3
	bne	t0, zero, beq_else.21423	
	lw	t0, -8(sp)	! block 4
	addi	t0, t0, 1	! block 4
	sw	t0, -24(sp)	! block 4
	lw	t0, -24(sp)	! block 4
	slli	t1, t0, 2	! block 4
	lw	t0, -4(sp)	! block 4
	add	t0, t0, t1	! block 4
	lw	t1, 0(t0)	! block 4
	li	t0, -1	! block 4
	bne	t1, t0, beq_else.21424	
	li	t0, 0	! block 6
	ret
beq_else.21424:
	slli	t1, t1, 2	! block 7
	lw	t0, -20(sp)	! block 7
	add	t0, t0, t1	! block 7
	lw	t1, 0(t0)	! block 7
	lw	t6, -16(sp)	! block 7
	mv	t0, zero	! block 7
	subi	sp, sp, 32	! block 7
	sw	ra, 0(sp)	! block 7
	lw	tmp, 0(t6)	! block 7
	jalr	ra, tmp, 0	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 32	! block 7
	bne	t0, zero, beq_else.21425	
	lw	t0, -24(sp)	! block 8
	addi	t0, t0, 1	! block 8
	sw	t0, -28(sp)	! block 8
	lw	t0, -28(sp)	! block 8
	slli	t1, t0, 2	! block 8
	lw	t0, -4(sp)	! block 8
	add	t0, t0, t1	! block 8
	lw	t1, 0(t0)	! block 8
	li	t0, -1	! block 8
	bne	t1, t0, beq_else.21426	
	li	t0, 0	! block 10
	ret
beq_else.21426:
	slli	t1, t1, 2	! block 11
	lw	t0, -20(sp)	! block 11
	add	t0, t0, t1	! block 11
	lw	t1, 0(t0)	! block 11
	lw	t6, -16(sp)	! block 11
	mv	t0, zero	! block 11
	subi	sp, sp, 32	! block 11
	sw	ra, 0(sp)	! block 11
	lw	tmp, 0(t6)	! block 11
	jalr	ra, tmp, 0	! block 11
	lw	ra, 0(sp)	! block 11
	addi	sp, sp, 32	! block 11
	bne	t0, zero, beq_else.21427	
	lw	t0, -28(sp)	! block 12
	addi	t0, t0, 1	! block 12
	sw	t0, -32(sp)	! block 12
	lw	t0, -32(sp)	! block 12
	slli	t1, t0, 2	! block 12
	lw	t0, -4(sp)	! block 12
	add	t0, t0, t1	! block 12
	lw	t1, 0(t0)	! block 12
	li	t0, -1	! block 12
	bne	t1, t0, beq_else.21428	
	li	t0, 0	! block 14
	ret
beq_else.21428:
	slli	t1, t1, 2	! block 15
	lw	t0, -20(sp)	! block 15
	add	t0, t0, t1	! block 15
	lw	t1, 0(t0)	! block 15
	lw	t6, -16(sp)	! block 15
	mv	t0, zero	! block 15
	subi	sp, sp, 40	! block 15
	sw	ra, 0(sp)	! block 15
	lw	tmp, 0(t6)	! block 15
	jalr	ra, tmp, 0	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 40	! block 15
	bne	t0, zero, beq_else.21429	
	lw	t0, -32(sp)	! block 16
	addi	t0, t0, 1	! block 16
	lw	t6, -12(sp)	! block 16
	lw	t1, -4(sp)	! block 16
	lw	tmp, 0(t6)	! block 16
	jalr	zero, tmp, 0	! block 16
beq_else.21429:
	li	t0, 1	! block 17
	ret
beq_else.21427:
	li	t0, 1	! block 13
	ret
beq_else.21425:
	li	t0, 1	! block 9
	ret
beq_else.21423:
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
	bne	t5, t0, beq_else.21430	
	li	t0, 0	! block 2
	lw	s0, -12(sp)	! block 2
	lw	s1, -8(sp)	! block 2
	lw	s2, -4(sp)	! block 2
	ret
beq_else.21430:
	li	t0, 99	! block 3
	bne	t5, t0, beq_else.21431	
	li	t0, 1	! block 4
	jal	zero, beq_cont.21432	
beq_else.21431:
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
	bne	t1, t3, beq_else.21433	
	lw	t6, -28(sp)	! block 6
	lw	t1, -24(sp)	! block 6
	subi	sp, sp, 48	! block 6
	sw	ra, 0(sp)	! block 6
	lw	tmp, 0(t6)	! block 6
	jalr	ra, tmp, 0	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 48	! block 6
	jal	zero, beq_cont.21434	
beq_else.21433:
	bne	t1, t4, beq_else.21435	
	flw	f3, 0(t2)	! block 8
	fisneg	t0, f3	! block 8
	bne	t0, zero, beq_else.21437	
	li	t0, 0	! block 10
	jal	zero, beq_cont.21438	
beq_else.21437:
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
beq_cont.21438:
	jal	zero, beq_cont.21436	
beq_else.21435:
	mv	t1, t2	! block 9
	subi	sp, sp, 48	! block 9
	sw	ra, 0(sp)	! block 9
	lw	tmp, 0(t6)	! block 9
	jalr	ra, tmp, 0	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 48	! block 9
beq_cont.21436:
beq_cont.21434:
	bne	t0, zero, beq_else.21439	
	li	t0, 0	! block 15
	jal	zero, beq_cont.21440	
beq_else.21439:
	lw	t0, -32(sp)	! block 16
	flw	f0, 0(t0)	! block 16
	la	tmp, l.14962	
	flw	f1, 0(tmp)	! block 16
	fless	t0, f0, f1	! block 16
	bne	t0, zero, beq_else.21441	
	li	t0, 0	! block 17
	jal	zero, beq_cont.21442	
beq_else.21441:
	lw	t1, 4(s1)	! block 18
	li	t0, -1	! block 18
	bne	t1, t0, beq_else.21443	
	li	t0, 0	! block 19
	jal	zero, beq_cont.21444	
beq_else.21443:
	slli	t1, t1, 2	! block 20
	lw	t0, -40(sp)	! block 20
	add	t0, t0, t1	! block 20
	lw	t1, 0(t0)	! block 20
	mv	t6, s2	! block 20
	mv	t0, zero	! block 20
	subi	sp, sp, 48	! block 20
	sw	ra, 0(sp)	! block 20
	lw	tmp, 0(t6)	! block 20
	jalr	ra, tmp, 0	! block 20
	lw	ra, 0(sp)	! block 20
	addi	sp, sp, 48	! block 20
	bne	t0, zero, beq_else.21445	
	lw	t1, 8(s1)	! block 21
	li	t0, -1	! block 21
	bne	t1, t0, beq_else.21447	
	li	t0, 0	! block 23
	jal	zero, beq_cont.21448	
beq_else.21447:
	slli	t1, t1, 2	! block 24
	lw	t0, -40(sp)	! block 24
	add	t0, t0, t1	! block 24
	lw	t1, 0(t0)	! block 24
	mv	t6, s2	! block 24
	mv	t0, zero	! block 24
	subi	sp, sp, 48	! block 24
	sw	ra, 0(sp)	! block 24
	lw	tmp, 0(t6)	! block 24
	jalr	ra, tmp, 0	! block 24
	lw	ra, 0(sp)	! block 24
	addi	sp, sp, 48	! block 24
	bne	t0, zero, beq_else.21449	
	lw	t1, 12(s1)	! block 25
	li	t0, -1	! block 25
	bne	t1, t0, beq_else.21451	
	li	t0, 0	! block 27
	jal	zero, beq_cont.21452	
beq_else.21451:
	slli	t1, t1, 2	! block 28
	lw	t0, -40(sp)	! block 28
	add	t0, t0, t1	! block 28
	lw	t1, 0(t0)	! block 28
	mv	t6, s2	! block 28
	mv	t0, zero	! block 28
	subi	sp, sp, 48	! block 28
	sw	ra, 0(sp)	! block 28
	lw	tmp, 0(t6)	! block 28
	jalr	ra, tmp, 0	! block 28
	lw	ra, 0(sp)	! block 28
	addi	sp, sp, 48	! block 28
	bne	t0, zero, beq_else.21453	
	li	t0, 4	! block 29
	lw	t6, -36(sp)	! block 29
	mv	t1, s1	! block 29
	subi	sp, sp, 48	! block 29
	sw	ra, 0(sp)	! block 29
	lw	tmp, 0(t6)	! block 29
	jalr	ra, tmp, 0	! block 29
	lw	ra, 0(sp)	! block 29
	addi	sp, sp, 48	! block 29
	jal	zero, beq_cont.21454	
beq_else.21453:
	li	t0, 1	! block 30
beq_cont.21454:
beq_cont.21452:
	jal	zero, beq_cont.21450	
beq_else.21449:
	li	t0, 1	! block 26
beq_cont.21450:
beq_cont.21448:
	jal	zero, beq_cont.21446	
beq_else.21445:
	li	t0, 1	! block 22
beq_cont.21446:
beq_cont.21444:
	bne	t0, zero, beq_else.21455	
	li	t0, 0	! block 37
	jal	zero, beq_cont.21456	
beq_else.21455:
	li	t0, 1	! block 38
beq_cont.21456:
beq_cont.21442:
beq_cont.21440:
beq_cont.21432:
	bne	t0, zero, beq_else.21457	
	lw	t0, -20(sp)	! block 43
	addi	t0, t0, 1	! block 43
	mv	t6, s0	! block 43
	lw	t1, -16(sp)	! block 43
	lw	s0, -12(sp)	! block 43
	lw	s1, -8(sp)	! block 43
	lw	s2, -4(sp)	! block 43
	lw	tmp, 0(t6)	! block 43
	jalr	zero, tmp, 0	! block 43
beq_else.21457:
	lw	t1, 4(s1)	! block 44
	li	t0, -1	! block 44
	bne	t1, t0, beq_else.21458	
	li	t0, 0	! block 45
	jal	zero, beq_cont.21459	
beq_else.21458:
	slli	t1, t1, 2	! block 46
	lw	t0, -40(sp)	! block 46
	add	t0, t0, t1	! block 46
	lw	t1, 0(t0)	! block 46
	mv	t6, s2	! block 46
	mv	t0, zero	! block 46
	subi	sp, sp, 48	! block 46
	sw	ra, 0(sp)	! block 46
	lw	tmp, 0(t6)	! block 46
	jalr	ra, tmp, 0	! block 46
	lw	ra, 0(sp)	! block 46
	addi	sp, sp, 48	! block 46
	bne	t0, zero, beq_else.21460	
	lw	t1, 8(s1)	! block 47
	li	t0, -1	! block 47
	bne	t1, t0, beq_else.21462	
	li	t0, 0	! block 49
	jal	zero, beq_cont.21463	
beq_else.21462:
	slli	t1, t1, 2	! block 50
	lw	t0, -40(sp)	! block 50
	add	t0, t0, t1	! block 50
	lw	t1, 0(t0)	! block 50
	mv	t6, s2	! block 50
	mv	t0, zero	! block 50
	subi	sp, sp, 48	! block 50
	sw	ra, 0(sp)	! block 50
	lw	tmp, 0(t6)	! block 50
	jalr	ra, tmp, 0	! block 50
	lw	ra, 0(sp)	! block 50
	addi	sp, sp, 48	! block 50
	bne	t0, zero, beq_else.21464	
	lw	t1, 12(s1)	! block 51
	li	t0, -1	! block 51
	bne	t1, t0, beq_else.21466	
	li	t0, 0	! block 53
	jal	zero, beq_cont.21467	
beq_else.21466:
	slli	t1, t1, 2	! block 54
	lw	t0, -40(sp)	! block 54
	add	t0, t0, t1	! block 54
	lw	t1, 0(t0)	! block 54
	mv	t6, s2	! block 54
	mv	t0, zero	! block 54
	subi	sp, sp, 48	! block 54
	sw	ra, 0(sp)	! block 54
	lw	tmp, 0(t6)	! block 54
	jalr	ra, tmp, 0	! block 54
	lw	ra, 0(sp)	! block 54
	addi	sp, sp, 48	! block 54
	bne	t0, zero, beq_else.21468	
	li	t0, 4	! block 55
	lw	t6, -36(sp)	! block 55
	mv	t1, s1	! block 55
	subi	sp, sp, 48	! block 55
	sw	ra, 0(sp)	! block 55
	lw	tmp, 0(t6)	! block 55
	jalr	ra, tmp, 0	! block 55
	lw	ra, 0(sp)	! block 55
	addi	sp, sp, 48	! block 55
	jal	zero, beq_cont.21469	
beq_else.21468:
	li	t0, 1	! block 56
beq_cont.21469:
beq_cont.21467:
	jal	zero, beq_cont.21465	
beq_else.21464:
	li	t0, 1	! block 52
beq_cont.21465:
beq_cont.21463:
	jal	zero, beq_cont.21461	
beq_else.21460:
	li	t0, 1	! block 48
beq_cont.21461:
beq_cont.21459:
	bne	t0, zero, beq_else.21470	
	lw	t0, -20(sp)	! block 63
	addi	t0, t0, 1	! block 63
	mv	t6, s0	! block 63
	lw	t1, -16(sp)	! block 63
	lw	s0, -12(sp)	! block 63
	lw	s1, -8(sp)	! block 63
	lw	s2, -4(sp)	! block 63
	lw	tmp, 0(t6)	! block 63
	jalr	zero, tmp, 0	! block 63
beq_else.21470:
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
	bne	t2, t1, beq_else.21471	
	flw	f12, -16(sp)	! block 2
	flw	f13, -12(sp)	! block 2
	flw	f14, -8(sp)	! block 2
	flw	f15, -4(sp)	! block 2
	lw	s0, -28(sp)	! block 2
	lw	s1, -24(sp)	! block 2
	lw	s2, -20(sp)	! block 2
	ret
beq_else.21471:
	lw	t1, -76(sp)	! block 3
	slli	t2, t1, 2	! block 3
	lw	t1, -56(sp)	! block 3
	add	t1, t1, t2	! block 3
	lw	s2, 0(t1)	! block 3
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
	bne	t1, t3, beq_else.21472	
	lw	t6, -48(sp)	! block 4
	mv	t0, s2	! block 4
	mv	t1, s0	! block 4
	mv	t2, zero	! block 4
	fmv	f0, f14	! block 4
	fmv	f1, f13	! block 4
	fmv	f2, f12	! block 4
	subi	sp, sp, 80	! block 4
	sw	ra, 0(sp)	! block 4
	lw	tmp, 0(t6)	! block 4
	jalr	ra, tmp, 0	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 80	! block 4
	bne	t0, zero, beq_else.21474	
	li	t2, 1	! block 6
	li	t3, 2	! block 6
	lw	t6, -48(sp)	! block 6
	mv	t0, s2	! block 6
	mv	t1, s0	! block 6
	mv	t4, zero	! block 6
	fmv	f0, f13	! block 6
	fmv	f1, f12	! block 6
	fmv	f2, f14	! block 6
	subi	sp, sp, 80	! block 6
	sw	ra, 0(sp)	! block 6
	lw	tmp, 0(t6)	! block 6
	jalr	ra, tmp, 0	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 80	! block 6
	bne	t0, zero, beq_else.21476	
	li	t2, 2	! block 8
	li	t4, 1	! block 8
	lw	t6, -48(sp)	! block 8
	mv	t0, s2	! block 8
	mv	t1, s0	! block 8
	mv	t3, zero	! block 8
	fmv	f0, f12	! block 8
	fmv	f1, f14	! block 8
	fmv	f2, f13	! block 8
	subi	sp, sp, 80	! block 8
	sw	ra, 0(sp)	! block 8
	lw	tmp, 0(t6)	! block 8
	jalr	ra, tmp, 0	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 80	! block 8
	bne	t0, zero, beq_else.21478	
	li	s2, 0	! block 10
	jal	zero, beq_cont.21479	
beq_else.21478:
	li	s2, 3	! block 11
beq_cont.21479:
	jal	zero, beq_cont.21477	
beq_else.21476:
	li	s2, 2	! block 9
beq_cont.21477:
	jal	zero, beq_cont.21475	
beq_else.21474:
	li	s2, 1	! block 7
beq_cont.21475:
	jal	zero, beq_cont.21473	
beq_else.21472:
	bne	t1, t4, beq_else.21480	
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
	jal	zero, beq_cont.21481	
beq_else.21480:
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
beq_cont.21481:
beq_cont.21473:
	bne	s2, zero, beq_else.21482	
	lw	t0, -76(sp)	! block 19
	slli	t1, t0, 2	! block 19
	lw	t0, -56(sp)	! block 19
	add	t0, t0, t1	! block 19
	lw	t0, 0(t0)	! block 19
	lw	t0, 24(t0)	! block 19
	bne	t0, zero, beq_else.21483	
	flw	f12, -16(sp)	! block 21
	flw	f13, -12(sp)	! block 21
	flw	f14, -8(sp)	! block 21
	flw	f15, -4(sp)	! block 21
	lw	s0, -28(sp)	! block 21
	lw	s1, -24(sp)	! block 21
	lw	s2, -20(sp)	! block 21
	ret
beq_else.21483:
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
beq_else.21482:
	lw	t0, -52(sp)	! block 20
	flw	f1, 0(t0)	! block 20
	la	tmp, l.14330	
	flw	f0, 0(tmp)	! block 20
	fless	t0, f0, f1	! block 20
	bne	t0, zero, beq_else.21484	
	jal	zero, beq_cont.21485	
beq_else.21484:
	lw	t0, -40(sp)	! block 24
	flw	f0, 0(t0)	! block 24
	fless	t0, f1, f0	! block 24
	bne	t0, zero, beq_else.21486	
	jal	zero, beq_cont.21487	
beq_else.21486:
	la	tmp, l.14928	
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
	bne	t1, t0, beq_else.21488	
	li	t0, 1	! block 27
	jal	zero, beq_cont.21489	
beq_else.21488:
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
	bne	t0, zero, beq_else.21490	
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
	jal	zero, beq_cont.21491	
beq_else.21490:
	li	t0, 0	! block 30
beq_cont.21491:
beq_cont.21489:
	bne	t0, zero, beq_else.21492	
	jal	zero, beq_cont.21493	
beq_else.21492:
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
beq_cont.21493:
beq_cont.21487:
beq_cont.21485:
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
	bne	t1, t0, beq_else.21494	
	lw	s1, -8(sp)	! block 2
	lw	s2, -4(sp)	! block 2
	ret
beq_else.21494:
	slli	t1, t1, 2	! block 3
	lw	t0, -24(sp)	! block 3
	add	t0, t0, t1	! block 3
	lw	t1, 0(t0)	! block 3
	lw	t6, -20(sp)	! block 3
	mv	t0, zero	! block 3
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
	bne	t1, t0, beq_else.21495	
	lw	s1, -8(sp)	! block 4
	lw	s2, -4(sp)	! block 4
	ret
beq_else.21495:
	slli	t1, t1, 2	! block 5
	lw	t0, -24(sp)	! block 5
	add	t0, t0, t1	! block 5
	lw	t1, 0(t0)	! block 5
	lw	t6, -20(sp)	! block 5
	mv	t0, zero	! block 5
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
	bne	t1, t0, beq_else.21496	
	lw	s1, -8(sp)	! block 6
	lw	s2, -4(sp)	! block 6
	ret
beq_else.21496:
	slli	t1, t1, 2	! block 7
	lw	t0, -24(sp)	! block 7
	add	t0, t0, t1	! block 7
	lw	t1, 0(t0)	! block 7
	lw	t6, -20(sp)	! block 7
	mv	t0, zero	! block 7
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
	bne	t1, t0, beq_else.21497	
	lw	s1, -8(sp)	! block 8
	lw	s2, -4(sp)	! block 8
	ret
beq_else.21497:
	slli	t1, t1, 2	! block 9
	lw	t0, -24(sp)	! block 9
	add	t0, t0, t1	! block 9
	lw	t1, 0(t0)	! block 9
	lw	t6, -20(sp)	! block 9
	mv	t0, zero	! block 9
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
	lw	t1, 28(s1)	! block 1
	sw	t1, -44(sp)	! block 1
	lw	t1, 24(s1)	! block 1
	sw	t1, -48(sp)	! block 1
	lw	t1, 20(s1)	! block 1
	sw	t1, -52(sp)	! block 1
	lw	t1, 16(s1)	! block 1
	sw	t1, -56(sp)	! block 1
	lw	s2, 12(s1)	! block 1
	lw	t2, 8(s1)	! block 1
	lw	t1, 4(s1)	! block 1
	sw	t1, -60(sp)	! block 1
	lw	t1, -32(sp)	! block 1
	slli	t3, t1, 2	! block 1
	lw	t1, -28(sp)	! block 1
	add	t1, t1, t3	! block 1
	lw	t1, 0(t1)	! block 1
	sw	t1, -64(sp)	! block 1
	lw	t1, -64(sp)	! block 1
	lw	t4, 0(t1)	! block 1
	li	t3, -1	! block 1
	bne	t4, t3, beq_else.21498	
	flw	f13, -12(sp)	! block 2
	flw	f14, -8(sp)	! block 2
	flw	f15, -4(sp)	! block 2
	lw	s0, -24(sp)	! block 2
	lw	s1, -20(sp)	! block 2
	lw	s2, -16(sp)	! block 2
	ret
beq_else.21498:
	li	t1, 99	! block 3
	bne	t4, t1, beq_else.21499	
	lw	t0, -64(sp)	! block 4
	lw	t0, 4(t0)	! block 4
	bne	t0, t3, beq_else.21501	
	jal	zero, beq_cont.21502	
beq_else.21501:
	slli	t1, t0, 2	! block 7
	lw	t0, -60(sp)	! block 7
	add	t0, t0, t1	! block 7
	lw	t1, 0(t0)	! block 7
	mv	t6, s2	! block 7
	mv	t0, zero	! block 7
	mv	t2, s0	! block 7
	subi	sp, sp, 72	! block 7
	sw	ra, 0(sp)	! block 7
	lw	tmp, 0(t6)	! block 7
	jalr	ra, tmp, 0	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 72	! block 7
	lw	t0, -64(sp)	! block 7
	lw	t1, 8(t0)	! block 7
	li	t0, -1	! block 7
	bne	t1, t0, beq_else.21503	
	jal	zero, beq_cont.21504	
beq_else.21503:
	slli	t1, t1, 2	! block 9
	lw	t0, -60(sp)	! block 9
	add	t0, t0, t1	! block 9
	lw	t1, 0(t0)	! block 9
	mv	t6, s2	! block 9
	mv	t0, zero	! block 9
	mv	t2, s0	! block 9
	subi	sp, sp, 72	! block 9
	sw	ra, 0(sp)	! block 9
	lw	tmp, 0(t6)	! block 9
	jalr	ra, tmp, 0	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 72	! block 9
	lw	t0, -64(sp)	! block 9
	lw	t1, 12(t0)	! block 9
	li	t0, -1	! block 9
	bne	t1, t0, beq_else.21505	
	jal	zero, beq_cont.21506	
beq_else.21505:
	slli	t1, t1, 2	! block 11
	lw	t0, -60(sp)	! block 11
	add	t0, t0, t1	! block 11
	lw	t1, 0(t0)	! block 11
	mv	t6, s2	! block 11
	mv	t0, zero	! block 11
	mv	t2, s0	! block 11
	subi	sp, sp, 72	! block 11
	sw	ra, 0(sp)	! block 11
	lw	tmp, 0(t6)	! block 11
	jalr	ra, tmp, 0	! block 11
	lw	ra, 0(sp)	! block 11
	addi	sp, sp, 72	! block 11
	li	t0, 4	! block 11
	lw	t6, -56(sp)	! block 11
	lw	t1, -64(sp)	! block 11
	mv	t2, s0	! block 11
	subi	sp, sp, 72	! block 11
	sw	ra, 0(sp)	! block 11
	lw	tmp, 0(t6)	! block 11
	jalr	ra, tmp, 0	! block 11
	lw	ra, 0(sp)	! block 11
	addi	sp, sp, 72	! block 11
beq_cont.21506:
beq_cont.21504:
beq_cont.21502:
	jal	zero, beq_cont.21500	
beq_else.21499:
	slli	t1, t4, 2	! block 5
	add	t1, t2, t1	! block 5
	lw	t1, 0(t1)	! block 5
	sw	t1, -68(sp)	! block 5
	lw	t1, -40(sp)	! block 5
	flw	f0, 0(t1)	! block 5
	lw	t1, -68(sp)	! block 5
	lw	t1, 20(t1)	! block 5
	flw	f1, 0(t1)	! block 5
	fsub	f15, f0, f1	! block 5
	li	t3, 1	! block 5
	lw	t1, -40(sp)	! block 5
	flw	f0, 4(t1)	! block 5
	lw	t1, -68(sp)	! block 5
	lw	t1, 20(t1)	! block 5
	flw	f1, 4(t1)	! block 5
	fsub	f14, f0, f1	! block 5
	li	t4, 2	! block 5
	lw	t1, -40(sp)	! block 5
	flw	f0, 8(t1)	! block 5
	lw	t1, -68(sp)	! block 5
	lw	t1, 20(t1)	! block 5
	flw	f1, 8(t1)	! block 5
	fsub	f13, f0, f1	! block 5
	lw	t1, -68(sp)	! block 5
	lw	t1, 4(t1)	! block 5
	bne	t1, t3, beq_else.21507	
	lw	t6, -44(sp)	! block 15
	lw	t0, -68(sp)	! block 15
	mv	t1, s0	! block 15
	mv	t2, zero	! block 15
	fmv	f0, f15	! block 15
	fmv	f1, f14	! block 15
	fmv	f2, f13	! block 15
	subi	sp, sp, 72	! block 15
	sw	ra, 0(sp)	! block 15
	lw	tmp, 0(t6)	! block 15
	jalr	ra, tmp, 0	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 72	! block 15
	bne	t0, zero, beq_else.21509	
	li	t2, 1	! block 17
	li	t3, 2	! block 17
	lw	t6, -44(sp)	! block 17
	lw	t0, -68(sp)	! block 17
	mv	t1, s0	! block 17
	mv	t4, zero	! block 17
	fmv	f0, f14	! block 17
	fmv	f1, f13	! block 17
	fmv	f2, f15	! block 17
	subi	sp, sp, 72	! block 17
	sw	ra, 0(sp)	! block 17
	lw	tmp, 0(t6)	! block 17
	jalr	ra, tmp, 0	! block 17
	lw	ra, 0(sp)	! block 17
	addi	sp, sp, 72	! block 17
	bne	t0, zero, beq_else.21511	
	li	t2, 2	! block 19
	li	t4, 1	! block 19
	lw	t6, -44(sp)	! block 19
	lw	t0, -68(sp)	! block 19
	mv	t1, s0	! block 19
	mv	t3, zero	! block 19
	fmv	f0, f13	! block 19
	fmv	f1, f15	! block 19
	fmv	f2, f14	! block 19
	subi	sp, sp, 72	! block 19
	sw	ra, 0(sp)	! block 19
	lw	tmp, 0(t6)	! block 19
	jalr	ra, tmp, 0	! block 19
	lw	ra, 0(sp)	! block 19
	addi	sp, sp, 72	! block 19
	bne	t0, zero, beq_else.21513	
	li	t0, 0	! block 21
	jal	zero, beq_cont.21514	
beq_else.21513:
	li	t0, 3	! block 22
beq_cont.21514:
	jal	zero, beq_cont.21512	
beq_else.21511:
	li	t0, 2	! block 20
beq_cont.21512:
	jal	zero, beq_cont.21510	
beq_else.21509:
	li	t0, 1	! block 18
beq_cont.21510:
	jal	zero, beq_cont.21508	
beq_else.21507:
	bne	t1, t4, beq_else.21515	
	lw	t0, -68(sp)	! block 26
	mv	t1, s0	! block 26
	fmv	f0, f15	! block 26
	fmv	f1, f14	! block 26
	fmv	f2, f13	! block 26
	subi	sp, sp, 72	! block 26
	sw	ra, 0(sp)	! block 26
	lw	tmp, 0(t6)	! block 26
	jalr	ra, tmp, 0	! block 26
	lw	ra, 0(sp)	! block 26
	addi	sp, sp, 72	! block 26
	jal	zero, beq_cont.21516	
beq_else.21515:
	mv	t6, t0	! block 27
	lw	t0, -68(sp)	! block 27
	mv	t1, s0	! block 27
	fmv	f0, f15	! block 27
	fmv	f1, f14	! block 27
	fmv	f2, f13	! block 27
	subi	sp, sp, 72	! block 27
	sw	ra, 0(sp)	! block 27
	lw	tmp, 0(t6)	! block 27
	jalr	ra, tmp, 0	! block 27
	lw	ra, 0(sp)	! block 27
	addi	sp, sp, 72	! block 27
beq_cont.21516:
beq_cont.21508:
	bne	t0, zero, beq_else.21517	
	jal	zero, beq_cont.21518	
beq_else.21517:
	lw	t0, -48(sp)	! block 31
	flw	f1, 0(t0)	! block 31
	lw	t0, -36(sp)	! block 31
	flw	f0, 0(t0)	! block 31
	fless	t0, f1, f0	! block 31
	bne	t0, zero, beq_else.21519	
	jal	zero, beq_cont.21520	
beq_else.21519:
	lw	t0, -64(sp)	! block 33
	lw	t1, 4(t0)	! block 33
	li	t0, -1	! block 33
	bne	t1, t0, beq_else.21521	
	jal	zero, beq_cont.21522	
beq_else.21521:
	slli	t1, t1, 2	! block 35
	lw	t0, -60(sp)	! block 35
	add	t0, t0, t1	! block 35
	lw	t1, 0(t0)	! block 35
	mv	t6, s2	! block 35
	mv	t0, zero	! block 35
	mv	t2, s0	! block 35
	subi	sp, sp, 72	! block 35
	sw	ra, 0(sp)	! block 35
	lw	tmp, 0(t6)	! block 35
	jalr	ra, tmp, 0	! block 35
	lw	ra, 0(sp)	! block 35
	addi	sp, sp, 72	! block 35
	lw	t0, -64(sp)	! block 35
	lw	t1, 8(t0)	! block 35
	li	t0, -1	! block 35
	bne	t1, t0, beq_else.21523	
	jal	zero, beq_cont.21524	
beq_else.21523:
	slli	t1, t1, 2	! block 37
	lw	t0, -60(sp)	! block 37
	add	t0, t0, t1	! block 37
	lw	t1, 0(t0)	! block 37
	mv	t6, s2	! block 37
	mv	t0, zero	! block 37
	mv	t2, s0	! block 37
	subi	sp, sp, 72	! block 37
	sw	ra, 0(sp)	! block 37
	lw	tmp, 0(t6)	! block 37
	jalr	ra, tmp, 0	! block 37
	lw	ra, 0(sp)	! block 37
	addi	sp, sp, 72	! block 37
	lw	t0, -64(sp)	! block 37
	lw	t1, 12(t0)	! block 37
	li	t0, -1	! block 37
	bne	t1, t0, beq_else.21525	
	jal	zero, beq_cont.21526	
beq_else.21525:
	slli	t1, t1, 2	! block 39
	lw	t0, -60(sp)	! block 39
	add	t0, t0, t1	! block 39
	lw	t1, 0(t0)	! block 39
	mv	t6, s2	! block 39
	mv	t0, zero	! block 39
	mv	t2, s0	! block 39
	subi	sp, sp, 72	! block 39
	sw	ra, 0(sp)	! block 39
	lw	tmp, 0(t6)	! block 39
	jalr	ra, tmp, 0	! block 39
	lw	ra, 0(sp)	! block 39
	addi	sp, sp, 72	! block 39
	li	t0, 4	! block 39
	lw	t6, -56(sp)	! block 39
	lw	t1, -64(sp)	! block 39
	mv	t2, s0	! block 39
	subi	sp, sp, 72	! block 39
	sw	ra, 0(sp)	! block 39
	lw	tmp, 0(t6)	! block 39
	jalr	ra, tmp, 0	! block 39
	lw	ra, 0(sp)	! block 39
	addi	sp, sp, 72	! block 39
beq_cont.21526:
beq_cont.21524:
beq_cont.21522:
beq_cont.21520:
beq_cont.21518:
beq_cont.21500:
	lw	t0, -32(sp)	! block 45
	addi	t0, t0, 1	! block 45
	sw	t0, -72(sp)	! block 45
	lw	t0, -72(sp)	! block 45
	slli	t1, t0, 2	! block 45
	lw	t0, -28(sp)	! block 45
	add	t0, t0, t1	! block 45
	lw	t0, 0(t0)	! block 45
	sw	t0, -76(sp)	! block 45
	lw	t0, -76(sp)	! block 45
	lw	t0, 0(t0)	! block 45
	li	t1, -1	! block 45
	bne	t0, t1, beq_else.21527	
	flw	f13, -12(sp)	! block 46
	flw	f14, -8(sp)	! block 46
	flw	f15, -4(sp)	! block 46
	lw	s0, -24(sp)	! block 46
	lw	s1, -20(sp)	! block 46
	lw	s2, -16(sp)	! block 46
	ret
beq_else.21527:
	li	t2, 99	! block 47
	bne	t0, t2, beq_else.21528	
	lw	t0, -76(sp)	! block 48
	lw	t0, 4(t0)	! block 48
	bne	t0, t1, beq_else.21530	
	jal	zero, beq_cont.21531	
beq_else.21530:
	slli	t1, t0, 2	! block 51
	lw	t0, -60(sp)	! block 51
	add	t0, t0, t1	! block 51
	lw	t1, 0(t0)	! block 51
	mv	t6, s2	! block 51
	mv	t0, zero	! block 51
	mv	t2, s0	! block 51
	subi	sp, sp, 80	! block 51
	sw	ra, 0(sp)	! block 51
	lw	tmp, 0(t6)	! block 51
	jalr	ra, tmp, 0	! block 51
	lw	ra, 0(sp)	! block 51
	addi	sp, sp, 80	! block 51
	lw	t0, -76(sp)	! block 51
	lw	t1, 8(t0)	! block 51
	li	t0, -1	! block 51
	bne	t1, t0, beq_else.21532	
	jal	zero, beq_cont.21533	
beq_else.21532:
	slli	t1, t1, 2	! block 53
	lw	t0, -60(sp)	! block 53
	add	t0, t0, t1	! block 53
	lw	t1, 0(t0)	! block 53
	mv	t6, s2	! block 53
	mv	t0, zero	! block 53
	mv	t2, s0	! block 53
	subi	sp, sp, 80	! block 53
	sw	ra, 0(sp)	! block 53
	lw	tmp, 0(t6)	! block 53
	jalr	ra, tmp, 0	! block 53
	lw	ra, 0(sp)	! block 53
	addi	sp, sp, 80	! block 53
	li	t0, 3	! block 53
	lw	t6, -56(sp)	! block 53
	lw	t1, -76(sp)	! block 53
	mv	t2, s0	! block 53
	subi	sp, sp, 80	! block 53
	sw	ra, 0(sp)	! block 53
	lw	tmp, 0(t6)	! block 53
	jalr	ra, tmp, 0	! block 53
	lw	ra, 0(sp)	! block 53
	addi	sp, sp, 80	! block 53
beq_cont.21533:
beq_cont.21531:
	jal	zero, beq_cont.21529	
beq_else.21528:
	lw	t6, -52(sp)	! block 49
	mv	t1, s0	! block 49
	lw	t2, -40(sp)	! block 49
	subi	sp, sp, 80	! block 49
	sw	ra, 0(sp)	! block 49
	lw	tmp, 0(t6)	! block 49
	jalr	ra, tmp, 0	! block 49
	lw	ra, 0(sp)	! block 49
	addi	sp, sp, 80	! block 49
	bne	t0, zero, beq_else.21534	
	jal	zero, beq_cont.21535	
beq_else.21534:
	lw	t0, -48(sp)	! block 57
	flw	f1, 0(t0)	! block 57
	lw	t0, -36(sp)	! block 57
	flw	f0, 0(t0)	! block 57
	fless	t0, f1, f0	! block 57
	bne	t0, zero, beq_else.21536	
	jal	zero, beq_cont.21537	
beq_else.21536:
	lw	t0, -76(sp)	! block 59
	lw	t1, 4(t0)	! block 59
	li	t0, -1	! block 59
	bne	t1, t0, beq_else.21538	
	jal	zero, beq_cont.21539	
beq_else.21538:
	slli	t1, t1, 2	! block 61
	lw	t0, -60(sp)	! block 61
	add	t0, t0, t1	! block 61
	lw	t1, 0(t0)	! block 61
	mv	t6, s2	! block 61
	mv	t0, zero	! block 61
	mv	t2, s0	! block 61
	subi	sp, sp, 80	! block 61
	sw	ra, 0(sp)	! block 61
	lw	tmp, 0(t6)	! block 61
	jalr	ra, tmp, 0	! block 61
	lw	ra, 0(sp)	! block 61
	addi	sp, sp, 80	! block 61
	lw	t0, -76(sp)	! block 61
	lw	t1, 8(t0)	! block 61
	li	t0, -1	! block 61
	bne	t1, t0, beq_else.21540	
	jal	zero, beq_cont.21541	
beq_else.21540:
	slli	t1, t1, 2	! block 63
	lw	t0, -60(sp)	! block 63
	add	t0, t0, t1	! block 63
	lw	t1, 0(t0)	! block 63
	mv	t6, s2	! block 63
	mv	t0, zero	! block 63
	mv	t2, s0	! block 63
	subi	sp, sp, 80	! block 63
	sw	ra, 0(sp)	! block 63
	lw	tmp, 0(t6)	! block 63
	jalr	ra, tmp, 0	! block 63
	lw	ra, 0(sp)	! block 63
	addi	sp, sp, 80	! block 63
	li	t0, 3	! block 63
	lw	t6, -56(sp)	! block 63
	lw	t1, -76(sp)	! block 63
	mv	t2, s0	! block 63
	subi	sp, sp, 80	! block 63
	sw	ra, 0(sp)	! block 63
	lw	tmp, 0(t6)	! block 63
	jalr	ra, tmp, 0	! block 63
	lw	ra, 0(sp)	! block 63
	addi	sp, sp, 80	! block 63
beq_cont.21541:
beq_cont.21539:
beq_cont.21537:
beq_cont.21535:
beq_cont.21529:
	lw	t0, -72(sp)	! block 68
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
	bne	s1, t0, beq_else.21542	
	flw	f12, -16(sp)	! block 2
	flw	f13, -12(sp)	! block 2
	flw	f14, -8(sp)	! block 2
	flw	f15, -4(sp)	! block 2
	lw	s0, -28(sp)	! block 2
	lw	s1, -24(sp)	! block 2
	lw	s2, -20(sp)	! block 2
	ret
beq_else.21542:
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
	bne	s2, t4, beq_else.21543	
	lw	t1, -32(sp)	! block 4
	lw	t1, 0(t1)	! block 4
	subi	sp, sp, 80	! block 4
	sw	ra, 0(sp)	! block 4
	lw	tmp, 0(t6)	! block 4
	jalr	ra, tmp, 0	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 80	! block 4
	mv	s2, t0	! block 4
	jal	zero, beq_cont.21544	
beq_else.21543:
	bne	s2, t5, beq_else.21545	
	flw	f0, 0(t2)	! block 6
	fisneg	t0, f0	! block 6
	bne	t0, zero, beq_else.21547	
	li	s2, 0	! block 8
	jal	zero, beq_cont.21548	
beq_else.21547:
	flw	f0, 0(t2)	! block 9
	flw	f1, 12(t3)	! block 9
	fmul	f0, f0, f1	! block 9
	lw	t0, -52(sp)	! block 9
	fsw	f0, 0(t0)	! block 9
	li	s2, 1	! block 9
beq_cont.21548:
	jal	zero, beq_cont.21546	
beq_else.21545:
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
beq_cont.21546:
beq_cont.21544:
	bne	s2, zero, beq_else.21549	
	slli	t1, s1, 2	! block 13
	lw	t0, -56(sp)	! block 13
	add	t0, t0, t1	! block 13
	lw	t0, 0(t0)	! block 13
	lw	t0, 24(t0)	! block 13
	bne	t0, zero, beq_else.21550	
	flw	f12, -16(sp)	! block 15
	flw	f13, -12(sp)	! block 15
	flw	f14, -8(sp)	! block 15
	flw	f15, -4(sp)	! block 15
	lw	s0, -28(sp)	! block 15
	lw	s1, -24(sp)	! block 15
	lw	s2, -20(sp)	! block 15
	ret
beq_else.21550:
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
beq_else.21549:
	lw	t0, -52(sp)	! block 14
	flw	f1, 0(t0)	! block 14
	la	tmp, l.14330	
	flw	f0, 0(tmp)	! block 14
	fless	t0, f0, f1	! block 14
	bne	t0, zero, beq_else.21551	
	jal	zero, beq_cont.21552	
beq_else.21551:
	lw	t0, -44(sp)	! block 18
	flw	f0, 0(t0)	! block 18
	fless	t0, f1, f0	! block 18
	bne	t0, zero, beq_else.21553	
	jal	zero, beq_cont.21554	
beq_else.21553:
	la	tmp, l.14928	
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
	bne	t1, t0, beq_else.21555	
	li	t0, 1	! block 21
	jal	zero, beq_cont.21556	
beq_else.21555:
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
	bne	t0, zero, beq_else.21557	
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
	jal	zero, beq_cont.21558	
beq_else.21557:
	li	t0, 0	! block 24
beq_cont.21558:
beq_cont.21556:
	bne	t0, zero, beq_else.21559	
	jal	zero, beq_cont.21560	
beq_else.21559:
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
beq_cont.21560:
beq_cont.21554:
beq_cont.21552:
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
	bne	t1, t0, beq_else.21561	
	lw	s1, -8(sp)	! block 2
	lw	s2, -4(sp)	! block 2
	ret
beq_else.21561:
	slli	t1, t1, 2	! block 3
	lw	t0, -24(sp)	! block 3
	add	t0, t0, t1	! block 3
	lw	t1, 0(t0)	! block 3
	lw	t6, -20(sp)	! block 3
	mv	t0, zero	! block 3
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
	bne	t1, t0, beq_else.21562	
	lw	s1, -8(sp)	! block 4
	lw	s2, -4(sp)	! block 4
	ret
beq_else.21562:
	slli	t1, t1, 2	! block 5
	lw	t0, -24(sp)	! block 5
	add	t0, t0, t1	! block 5
	lw	t1, 0(t0)	! block 5
	lw	t6, -20(sp)	! block 5
	mv	t0, zero	! block 5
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
	bne	t1, t0, beq_else.21563	
	lw	s1, -8(sp)	! block 6
	lw	s2, -4(sp)	! block 6
	ret
beq_else.21563:
	slli	t1, t1, 2	! block 7
	lw	t0, -24(sp)	! block 7
	add	t0, t0, t1	! block 7
	lw	t1, 0(t0)	! block 7
	lw	t6, -20(sp)	! block 7
	mv	t0, zero	! block 7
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
	bne	t1, t0, beq_else.21564	
	lw	s1, -8(sp)	! block 8
	lw	s2, -4(sp)	! block 8
	ret
beq_else.21564:
	slli	t1, t1, 2	! block 9
	lw	t0, -24(sp)	! block 9
	add	t0, t0, t1	! block 9
	lw	t1, 0(t0)	! block 9
	lw	t6, -20(sp)	! block 9
	mv	t0, zero	! block 9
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
	lw	t0, -52(sp)	! block 1
	lw	t2, 0(t0)	! block 1
	li	t1, -1	! block 1
	bne	t2, t1, beq_else.21565	
	lw	s0, -12(sp)	! block 2
	lw	s1, -8(sp)	! block 2
	lw	s2, -4(sp)	! block 2
	ret
beq_else.21565:
	li	t0, 99	! block 3
	bne	t2, t0, beq_else.21566	
	lw	t0, -52(sp)	! block 4
	lw	t0, 4(t0)	! block 4
	bne	t0, t1, beq_else.21568	
	jal	zero, beq_cont.21569	
beq_else.21568:
	slli	t0, t0, 2	! block 7
	add	t0, s2, t0	! block 7
	lw	t1, 0(t0)	! block 7
	mv	t6, s1	! block 7
	mv	t0, zero	! block 7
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
	bne	t1, t0, beq_else.21570	
	jal	zero, beq_cont.21571	
beq_else.21570:
	slli	t0, t1, 2	! block 9
	add	t0, s2, t0	! block 9
	lw	t1, 0(t0)	! block 9
	mv	t6, s1	! block 9
	mv	t0, zero	! block 9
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
	bne	t1, t0, beq_else.21572	
	jal	zero, beq_cont.21573	
beq_else.21572:
	slli	t0, t1, 2	! block 11
	add	t0, s2, t0	! block 11
	lw	t1, 0(t0)	! block 11
	mv	t6, s1	! block 11
	mv	t0, zero	! block 11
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
beq_cont.21573:
beq_cont.21571:
beq_cont.21569:
	jal	zero, beq_cont.21567	
beq_else.21566:
	slli	t1, t2, 2	! block 5
	lw	t0, -48(sp)	! block 5
	add	t0, t0, t1	! block 5
	lw	t0, 0(t0)	! block 5
	lw	t3, 40(t0)	! block 5
	flw	f0, 0(t3)	! block 5
	li	t4, 1	! block 5
	flw	f1, 4(t3)	! block 5
	li	t5, 2	! block 5
	flw	f2, 8(t3)	! block 5
	lw	t1, 4(s0)	! block 5
	slli	t2, t2, 2	! block 5
	add	t1, t1, t2	! block 5
	lw	t2, 0(t1)	! block 5
	lw	t1, 4(t0)	! block 5
	bne	t1, t4, beq_else.21574	
	lw	t1, 0(s0)	! block 15
	lw	t6, -36(sp)	! block 15
	subi	sp, sp, 56	! block 15
	sw	ra, 0(sp)	! block 15
	lw	tmp, 0(t6)	! block 15
	jalr	ra, tmp, 0	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 56	! block 15
	jal	zero, beq_cont.21575	
beq_else.21574:
	bne	t1, t5, beq_else.21576	
	flw	f0, 0(t2)	! block 17
	fisneg	t0, f0	! block 17
	bne	t0, zero, beq_else.21578	
	li	t0, 0	! block 19
	jal	zero, beq_cont.21579	
beq_else.21578:
	flw	f0, 0(t2)	! block 20
	flw	f1, 12(t3)	! block 20
	fmul	f0, f0, f1	! block 20
	lw	t0, -40(sp)	! block 20
	fsw	f0, 0(t0)	! block 20
	li	t0, 1	! block 20
beq_cont.21579:
	jal	zero, beq_cont.21577	
beq_else.21576:
	lw	t6, -32(sp)	! block 18
	mv	t1, t2	! block 18
	mv	t2, t3	! block 18
	subi	sp, sp, 56	! block 18
	sw	ra, 0(sp)	! block 18
	lw	tmp, 0(t6)	! block 18
	jalr	ra, tmp, 0	! block 18
	lw	ra, 0(sp)	! block 18
	addi	sp, sp, 56	! block 18
beq_cont.21577:
beq_cont.21575:
	bne	t0, zero, beq_else.21580	
	jal	zero, beq_cont.21581	
beq_else.21580:
	lw	t0, -40(sp)	! block 25
	flw	f1, 0(t0)	! block 25
	lw	t0, -28(sp)	! block 25
	flw	f0, 0(t0)	! block 25
	fless	t0, f1, f0	! block 25
	bne	t0, zero, beq_else.21582	
	jal	zero, beq_cont.21583	
beq_else.21582:
	lw	t0, -52(sp)	! block 27
	lw	t1, 4(t0)	! block 27
	li	t0, -1	! block 27
	bne	t1, t0, beq_else.21584	
	jal	zero, beq_cont.21585	
beq_else.21584:
	slli	t0, t1, 2	! block 29
	add	t0, s2, t0	! block 29
	lw	t1, 0(t0)	! block 29
	mv	t6, s1	! block 29
	mv	t0, zero	! block 29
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
	bne	t1, t0, beq_else.21586	
	jal	zero, beq_cont.21587	
beq_else.21586:
	slli	t0, t1, 2	! block 31
	add	t0, s2, t0	! block 31
	lw	t1, 0(t0)	! block 31
	mv	t6, s1	! block 31
	mv	t0, zero	! block 31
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
	bne	t1, t0, beq_else.21588	
	jal	zero, beq_cont.21589	
beq_else.21588:
	slli	t0, t1, 2	! block 33
	add	t0, s2, t0	! block 33
	lw	t1, 0(t0)	! block 33
	mv	t6, s1	! block 33
	mv	t0, zero	! block 33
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
beq_cont.21589:
beq_cont.21587:
beq_cont.21585:
beq_cont.21583:
beq_cont.21581:
beq_cont.21567:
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
	lw	t0, -60(sp)	! block 39
	lw	t2, 0(t0)	! block 39
	li	t1, -1	! block 39
	bne	t2, t1, beq_else.21590	
	lw	s0, -12(sp)	! block 40
	lw	s1, -8(sp)	! block 40
	lw	s2, -4(sp)	! block 40
	ret
beq_else.21590:
	li	t0, 99	! block 41
	bne	t2, t0, beq_else.21591	
	lw	t0, -60(sp)	! block 42
	lw	t0, 4(t0)	! block 42
	bne	t0, t1, beq_else.21593	
	jal	zero, beq_cont.21594	
beq_else.21593:
	slli	t0, t0, 2	! block 45
	add	t0, s2, t0	! block 45
	lw	t1, 0(t0)	! block 45
	mv	t6, s1	! block 45
	mv	t0, zero	! block 45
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
	bne	t1, t0, beq_else.21595	
	jal	zero, beq_cont.21596	
beq_else.21595:
	slli	t0, t1, 2	! block 47
	add	t0, s2, t0	! block 47
	lw	t1, 0(t0)	! block 47
	mv	t6, s1	! block 47
	mv	t0, zero	! block 47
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
beq_cont.21596:
beq_cont.21594:
	jal	zero, beq_cont.21592	
beq_else.21591:
	slli	t1, t2, 2	! block 43
	lw	t0, -48(sp)	! block 43
	add	t0, t0, t1	! block 43
	lw	t0, 0(t0)	! block 43
	lw	t3, 40(t0)	! block 43
	flw	f0, 0(t3)	! block 43
	flw	f1, 4(t3)	! block 43
	li	t5, 2	! block 43
	flw	f2, 8(t3)	! block 43
	lw	t1, 4(s0)	! block 43
	slli	t2, t2, 2	! block 43
	add	t1, t1, t2	! block 43
	lw	t2, 0(t1)	! block 43
	lw	t1, 4(t0)	! block 43
	bne	t1, t4, beq_else.21597	
	lw	t1, 0(s0)	! block 50
	lw	t6, -36(sp)	! block 50
	subi	sp, sp, 64	! block 50
	sw	ra, 0(sp)	! block 50
	lw	tmp, 0(t6)	! block 50
	jalr	ra, tmp, 0	! block 50
	lw	ra, 0(sp)	! block 50
	addi	sp, sp, 64	! block 50
	jal	zero, beq_cont.21598	
beq_else.21597:
	bne	t1, t5, beq_else.21599	
	flw	f0, 0(t2)	! block 52
	fisneg	t0, f0	! block 52
	bne	t0, zero, beq_else.21601	
	li	t0, 0	! block 54
	jal	zero, beq_cont.21602	
beq_else.21601:
	flw	f0, 0(t2)	! block 55
	flw	f1, 12(t3)	! block 55
	fmul	f0, f0, f1	! block 55
	lw	t0, -40(sp)	! block 55
	fsw	f0, 0(t0)	! block 55
	li	t0, 1	! block 55
beq_cont.21602:
	jal	zero, beq_cont.21600	
beq_else.21599:
	lw	t6, -32(sp)	! block 53
	mv	t1, t2	! block 53
	mv	t2, t3	! block 53
	subi	sp, sp, 64	! block 53
	sw	ra, 0(sp)	! block 53
	lw	tmp, 0(t6)	! block 53
	jalr	ra, tmp, 0	! block 53
	lw	ra, 0(sp)	! block 53
	addi	sp, sp, 64	! block 53
beq_cont.21600:
beq_cont.21598:
	bne	t0, zero, beq_else.21603	
	jal	zero, beq_cont.21604	
beq_else.21603:
	lw	t0, -40(sp)	! block 60
	flw	f1, 0(t0)	! block 60
	lw	t0, -28(sp)	! block 60
	flw	f0, 0(t0)	! block 60
	fless	t0, f1, f0	! block 60
	bne	t0, zero, beq_else.21605	
	jal	zero, beq_cont.21606	
beq_else.21605:
	lw	t0, -60(sp)	! block 62
	lw	t1, 4(t0)	! block 62
	li	t0, -1	! block 62
	bne	t1, t0, beq_else.21607	
	jal	zero, beq_cont.21608	
beq_else.21607:
	slli	t0, t1, 2	! block 64
	add	t0, s2, t0	! block 64
	lw	t1, 0(t0)	! block 64
	mv	t6, s1	! block 64
	mv	t0, zero	! block 64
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
	bne	t1, t0, beq_else.21609	
	jal	zero, beq_cont.21610	
beq_else.21609:
	slli	t0, t1, 2	! block 66
	add	t0, s2, t0	! block 66
	lw	t1, 0(t0)	! block 66
	mv	t6, s1	! block 66
	mv	t0, zero	! block 66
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
beq_cont.21610:
beq_cont.21608:
beq_cont.21606:
beq_cont.21604:
beq_cont.21592:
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
	la	tmp, l.15124	
	flw	f0, 0(tmp)	! block 1
	lw	t0, -20(sp)	! block 1
	fsw	f0, 0(t0)	! block 1
	lw	t0, 0(t2)	! block 1
	sw	t0, -40(sp)	! block 1
	lw	t0, -40(sp)	! block 1
	lw	s1, 0(t0)	! block 1
	lw	t4, 0(s1)	! block 1
	li	t0, -1	! block 1
	bne	t4, t0, beq_else.21611	
	jal	zero, beq_cont.21612	
beq_else.21611:
	li	t2, 99	! block 3
	bne	t4, t2, beq_else.21613	
	lw	t1, 4(s1)	! block 4
	bne	t1, t0, beq_else.21615	
	jal	zero, beq_cont.21616	
beq_else.21615:
	slli	t1, t1, 2	! block 7
	lw	t0, -36(sp)	! block 7
	add	t0, t0, t1	! block 7
	lw	t1, 0(t0)	! block 7
	mv	t6, s2	! block 7
	mv	t0, zero	! block 7
	mv	t2, s0	! block 7
	subi	sp, sp, 48	! block 7
	sw	ra, 0(sp)	! block 7
	lw	tmp, 0(t6)	! block 7
	jalr	ra, tmp, 0	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 48	! block 7
	lw	t1, 8(s1)	! block 7
	li	t0, -1	! block 7
	bne	t1, t0, beq_else.21617	
	jal	zero, beq_cont.21618	
beq_else.21617:
	slli	t1, t1, 2	! block 9
	lw	t0, -36(sp)	! block 9
	add	t0, t0, t1	! block 9
	lw	t1, 0(t0)	! block 9
	mv	t6, s2	! block 9
	mv	t0, zero	! block 9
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
beq_cont.21618:
beq_cont.21616:
	jal	zero, beq_cont.21614	
beq_else.21613:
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
	bne	t4, t5, beq_else.21619	
	lw	t1, 0(s0)	! block 12
	lw	t6, -24(sp)	! block 12
	subi	sp, sp, 48	! block 12
	sw	ra, 0(sp)	! block 12
	lw	tmp, 0(t6)	! block 12
	jalr	ra, tmp, 0	! block 12
	lw	ra, 0(sp)	! block 12
	addi	sp, sp, 48	! block 12
	jal	zero, beq_cont.21620	
beq_else.21619:
	bne	t4, t6, beq_else.21621	
	flw	f0, 0(t2)	! block 14
	fisneg	t0, f0	! block 14
	bne	t0, zero, beq_else.21623	
	li	t0, 0	! block 16
	jal	zero, beq_cont.21624	
beq_else.21623:
	flw	f0, 0(t2)	! block 17
	flw	f1, 12(t3)	! block 17
	fmul	f0, f0, f1	! block 17
	lw	t0, -28(sp)	! block 17
	fsw	f0, 0(t0)	! block 17
	li	t0, 1	! block 17
beq_cont.21624:
	jal	zero, beq_cont.21622	
beq_else.21621:
	mv	t6, t1	! block 15
	mv	t1, t2	! block 15
	mv	t2, t3	! block 15
	subi	sp, sp, 48	! block 15
	sw	ra, 0(sp)	! block 15
	lw	tmp, 0(t6)	! block 15
	jalr	ra, tmp, 0	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 48	! block 15
beq_cont.21622:
beq_cont.21620:
	bne	t0, zero, beq_else.21625	
	jal	zero, beq_cont.21626	
beq_else.21625:
	lw	t0, -28(sp)	! block 22
	flw	f1, 0(t0)	! block 22
	lw	t0, -20(sp)	! block 22
	flw	f0, 0(t0)	! block 22
	fless	t0, f1, f0	! block 22
	bne	t0, zero, beq_else.21627	
	jal	zero, beq_cont.21628	
beq_else.21627:
	lw	t1, 4(s1)	! block 24
	li	t0, -1	! block 24
	bne	t1, t0, beq_else.21629	
	jal	zero, beq_cont.21630	
beq_else.21629:
	slli	t1, t1, 2	! block 26
	lw	t0, -36(sp)	! block 26
	add	t0, t0, t1	! block 26
	lw	t1, 0(t0)	! block 26
	mv	t6, s2	! block 26
	mv	t0, zero	! block 26
	mv	t2, s0	! block 26
	subi	sp, sp, 48	! block 26
	sw	ra, 0(sp)	! block 26
	lw	tmp, 0(t6)	! block 26
	jalr	ra, tmp, 0	! block 26
	lw	ra, 0(sp)	! block 26
	addi	sp, sp, 48	! block 26
	lw	t1, 8(s1)	! block 26
	li	t0, -1	! block 26
	bne	t1, t0, beq_else.21631	
	jal	zero, beq_cont.21632	
beq_else.21631:
	slli	t1, t1, 2	! block 28
	lw	t0, -36(sp)	! block 28
	add	t0, t0, t1	! block 28
	lw	t1, 0(t0)	! block 28
	mv	t6, s2	! block 28
	mv	t0, zero	! block 28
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
beq_cont.21632:
beq_cont.21630:
beq_cont.21628:
beq_cont.21626:
beq_cont.21614:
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
beq_cont.21612:
	lw	t0, -20(sp)	! block 34
	flw	f1, 0(t0)	! block 34
	la	tmp, l.14962	
	flw	f0, 0(tmp)	! block 34
	fless	t0, f0, f1	! block 34
	bne	t0, zero, beq_else.21633	
	li	t0, 0	! block 35
	lw	s0, -12(sp)	! block 35
	lw	s1, -8(sp)	! block 35
	lw	s2, -4(sp)	! block 35
	ret
beq_else.21633:
	la	tmp, l.15149	
	flw	f0, 0(tmp)	! block 36
	fless	t0, f1, f0	! block 36
	lw	s0, -12(sp)	! block 36
	lw	s1, -8(sp)	! block 36
	lw	s2, -4(sp)	! block 36
	ret
get_nvector_second.2848:
	lw	t2, 8(t6)	! block 1
	lw	t3, 4(t6)	! block 1
	flw	f1, 0(t3)	! block 1
	lw	t1, 20(t0)	! block 1
	flw	f0, 0(t1)	! block 1
	fsub	f1, f1, f0	! block 1
	flw	f2, 4(t3)	! block 1
	lw	t1, 20(t0)	! block 1
	flw	f0, 4(t1)	! block 1
	fsub	f3, f2, f0	! block 1
	flw	f2, 8(t3)	! block 1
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
	bne	t1, zero, beq_else.21634	
	fsw	f5, 0(t2)	! block 2
	fsw	f4, 4(t2)	! block 2
	fsw	f2, 8(t2)	! block 2
	jal	zero, beq_cont.21635	
beq_else.21634:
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
beq_cont.21635:
	lw	t1, 24(t0)	! block 4
	mv	t0, t2	! block 4
	jal	zero, vecunit_sgn.2559	! block 4
get_nvector.2850:
	lw	t2, 12(t6)	! block 1
	lw	t3, 8(t6)	! block 1
	lw	t6, 4(t6)	! block 1
	lw	t4, 4(t0)	! block 1
	li	t5, 1	! block 1
	bne	t4, t5, beq_else.21636	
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
	fiszero	t0, f0	! block 2
	bne	t0, zero, beq_else.21637	
	fispos	t0, f0	! block 4
	bne	t0, zero, beq_else.21639	
	la	tmp, l.14449	
	flw	f0, 0(tmp)	! block 6
	jal	zero, beq_cont.21640	
beq_else.21639:
	la	tmp, l.14373	
	flw	f0, 0(tmp)	! block 7
beq_cont.21640:
	jal	zero, beq_cont.21638	
beq_else.21637:
	la	tmp, l.14330	
	flw	f0, 0(tmp)	! block 5
beq_cont.21638:
	fneg	f0, f0	! block 9
	slli	t0, t3, 2	! block 9
	add	t0, t2, t0	! block 9
	fsw	f0, 0(t0)	! block 9
	ret
beq_else.21636:
	li	t1, 2	! block 3
	bne	t4, t1, beq_else.21641	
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
beq_else.21641:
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
	bne	t1, t0, beq_else.21642	
	flw	f0, 0(s1)	! block 2
	lw	t0, 20(s0)	! block 2
	flw	f1, 0(t0)	! block 2
	fsub	f2, f0, f1	! block 2
	la	tmp, l.15246	
	flw	f0, 0(tmp)	! block 2
	fmul	f0, f0, f2	! block 2
	floor	f0, f0	! block 2
	la	tmp, l.15247	
	flw	f1, 0(tmp)	! block 2
	fmul	f0, f0, f1	! block 2
	fsub	f0, f2, f0	! block 2
	la	tmp, l.15218	
	flw	f1, 0(tmp)	! block 2
	fless	t0, f0, f1	! block 2
	flw	f0, 8(s1)	! block 2
	lw	t1, 20(s0)	! block 2
	flw	f1, 8(t1)	! block 2
	fsub	f2, f0, f1	! block 2
	la	tmp, l.15246	
	flw	f0, 0(tmp)	! block 2
	fmul	f0, f0, f2	! block 2
	floor	f0, f0	! block 2
	la	tmp, l.15247	
	flw	f1, 0(tmp)	! block 2
	fmul	f0, f0, f1	! block 2
	fsub	f0, f2, f0	! block 2
	la	tmp, l.15218	
	flw	f1, 0(tmp)	! block 2
	fless	t1, f0, f1	! block 2
	bne	t0, zero, beq_else.21643	
	bne	t1, zero, beq_else.21645	
	la	tmp, l.15210	
	flw	f0, 0(tmp)	! block 6
	jal	zero, beq_cont.21646	
beq_else.21645:
	la	tmp, l.14330	
	flw	f0, 0(tmp)	! block 7
beq_cont.21646:
	jal	zero, beq_cont.21644	
beq_else.21643:
	bne	t1, zero, beq_else.21647	
	la	tmp, l.14330	
	flw	f0, 0(tmp)	! block 9
	jal	zero, beq_cont.21648	
beq_else.21647:
	la	tmp, l.15210	
	flw	f0, 0(tmp)	! block 10
beq_cont.21648:
beq_cont.21644:
	fsw	f0, 4(s2)	! block 12
	flw	f8, -4(sp)	! block 12
	lw	s0, -16(sp)	! block 12
	lw	s1, -12(sp)	! block 12
	lw	s2, -8(sp)	! block 12
	ret
beq_else.21642:
	li	t0, 2	! block 3
	bne	t1, t0, beq_else.21649	
	flw	f0, 4(s1)	! block 13
	la	tmp, l.15232	
	flw	f1, 0(tmp)	! block 13
	fmul	f0, f0, f1	! block 13
	la	tmp, l.14330	
	flw	f1, 0(tmp)	! block 13
	fless	t0, f1, f0	! block 13
	bne	t0, zero, beq_else.21650	
	la	tmp, l.14332	
	flw	f2, 0(tmp)	! block 15
	fadd	f0, f2, f0	! block 15
	fless	t0, f1, f0	! block 15
	bne	t0, zero, beq_else.21652	
	fadd	f0, f2, f0	! block 17
	subi	sp, sp, 24	! block 17
	sw	ra, 0(sp)	! block 17
	jal	ra, normalize.2484	! block 17
	lw	ra, 0(sp)	! block 17
	addi	sp, sp, 24	! block 17
	jal	zero, beq_cont.21653	
beq_else.21652:
	fless	t0, f2, f0	! block 18
	bne	t0, zero, beq_else.21654	
	jal	zero, beq_cont.21655	
beq_else.21654:
	fsub	f0, f0, f2	! block 20
	subi	sp, sp, 24	! block 20
	sw	ra, 0(sp)	! block 20
	jal	ra, normalize.2484	! block 20
	lw	ra, 0(sp)	! block 20
	addi	sp, sp, 24	! block 20
beq_cont.21655:
beq_cont.21653:
	jal	zero, beq_cont.21651	
beq_else.21650:
	la	tmp, l.14332	
	flw	f2, 0(tmp)	! block 16
	fless	t0, f2, f0	! block 16
	bne	t0, zero, beq_else.21656	
	jal	zero, beq_cont.21657	
beq_else.21656:
	fsub	f0, f0, f2	! block 24
	fless	t0, f1, f0	! block 24
	bne	t0, zero, beq_else.21658	
	fadd	f0, f2, f0	! block 25
	subi	sp, sp, 24	! block 25
	sw	ra, 0(sp)	! block 25
	jal	ra, normalize.2484	! block 25
	lw	ra, 0(sp)	! block 25
	addi	sp, sp, 24	! block 25
	jal	zero, beq_cont.21659	
beq_else.21658:
	fless	t0, f2, f0	! block 26
	bne	t0, zero, beq_else.21660	
	jal	zero, beq_cont.21661	
beq_else.21660:
	fsub	f0, f0, f2	! block 28
	subi	sp, sp, 24	! block 28
	sw	ra, 0(sp)	! block 28
	jal	ra, normalize.2484	! block 28
	lw	ra, 0(sp)	! block 28
	addi	sp, sp, 24	! block 28
beq_cont.21661:
beq_cont.21659:
beq_cont.21657:
beq_cont.21651:
	fless	t0, f0, f8	! block 32
	bne	t0, zero, beq_else.21662	
	fsub	f0, f0, f8	! block 33
	la	tmp, l.14372	
	flw	f1, 0(tmp)	! block 33
	fless	t0, f0, f1	! block 33
	bne	t0, zero, beq_else.21664	
	fsub	f0, f8, f0	! block 35
	subi	sp, sp, 24	! block 35
	sw	ra, 0(sp)	! block 35
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 35
	lw	ra, 0(sp)	! block 35
	addi	sp, sp, 24	! block 35
	jal	zero, beq_cont.21665	
beq_else.21664:
	subi	sp, sp, 24	! block 36
	sw	ra, 0(sp)	! block 36
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 36
	lw	ra, 0(sp)	! block 36
	addi	sp, sp, 24	! block 36
beq_cont.21665:
	fneg	f0, f0	! block 37
	jal	zero, beq_cont.21663	
beq_else.21662:
	la	tmp, l.14372	
	flw	f1, 0(tmp)	! block 34
	fless	t0, f0, f1	! block 34
	bne	t0, zero, beq_else.21666	
	fsub	f0, f8, f0	! block 38
	subi	sp, sp, 24	! block 38
	sw	ra, 0(sp)	! block 38
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 38
	lw	ra, 0(sp)	! block 38
	addi	sp, sp, 24	! block 38
	jal	zero, beq_cont.21667	
beq_else.21666:
	subi	sp, sp, 24	! block 39
	sw	ra, 0(sp)	! block 39
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 39
	lw	ra, 0(sp)	! block 39
	addi	sp, sp, 24	! block 39
beq_cont.21667:
beq_cont.21663:
	fsqr	f2, f0	! block 41
	la	tmp, l.15210	
	flw	f0, 0(tmp)	! block 41
	fmul	f0, f0, f2	! block 41
	fsw	f0, 0(s2)	! block 41
	la	tmp, l.15210	
	flw	f0, 0(tmp)	! block 41
	la	tmp, l.14373	
	flw	f1, 0(tmp)	! block 41
	fsub	f1, f1, f2	! block 41
	fmul	f0, f0, f1	! block 41
	fsw	f0, 4(s2)	! block 41
	flw	f8, -4(sp)	! block 41
	lw	s0, -16(sp)	! block 41
	lw	s1, -12(sp)	! block 41
	lw	s2, -8(sp)	! block 41
	ret
beq_else.21649:
	li	t0, 3	! block 14
	bne	t1, t0, beq_else.21668	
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
	la	tmp, l.15218	
	flw	f0, 0(tmp)	! block 42
	finv	f0, f0	! block 42
	fmul	f1, f1, f0	! block 42
	floor	f0, f1	! block 42
	fsub	f0, f1, f0	! block 42
	la	tmp, l.15200	
	flw	f1, 0(tmp)	! block 42
	fmul	f0, f0, f1	! block 42
	la	tmp, l.14330	
	flw	f1, 0(tmp)	! block 42
	fless	t0, f1, f0	! block 42
	bne	t0, zero, beq_else.21669	
	la	tmp, l.14332	
	flw	f2, 0(tmp)	! block 44
	fadd	f0, f2, f0	! block 44
	fless	t0, f1, f0	! block 44
	bne	t0, zero, beq_else.21671	
	fadd	f0, f2, f0	! block 46
	subi	sp, sp, 24	! block 46
	sw	ra, 0(sp)	! block 46
	jal	ra, normalize.2484	! block 46
	lw	ra, 0(sp)	! block 46
	addi	sp, sp, 24	! block 46
	jal	zero, beq_cont.21672	
beq_else.21671:
	fless	t0, f2, f0	! block 47
	bne	t0, zero, beq_else.21673	
	jal	zero, beq_cont.21674	
beq_else.21673:
	fsub	f0, f0, f2	! block 49
	subi	sp, sp, 24	! block 49
	sw	ra, 0(sp)	! block 49
	jal	ra, normalize.2484	! block 49
	lw	ra, 0(sp)	! block 49
	addi	sp, sp, 24	! block 49
beq_cont.21674:
beq_cont.21672:
	jal	zero, beq_cont.21670	
beq_else.21669:
	la	tmp, l.14332	
	flw	f2, 0(tmp)	! block 45
	fless	t0, f2, f0	! block 45
	bne	t0, zero, beq_else.21675	
	jal	zero, beq_cont.21676	
beq_else.21675:
	fsub	f0, f0, f2	! block 53
	fless	t0, f1, f0	! block 53
	bne	t0, zero, beq_else.21677	
	fadd	f0, f2, f0	! block 54
	subi	sp, sp, 24	! block 54
	sw	ra, 0(sp)	! block 54
	jal	ra, normalize.2484	! block 54
	lw	ra, 0(sp)	! block 54
	addi	sp, sp, 24	! block 54
	jal	zero, beq_cont.21678	
beq_else.21677:
	fless	t0, f2, f0	! block 55
	bne	t0, zero, beq_else.21679	
	jal	zero, beq_cont.21680	
beq_else.21679:
	fsub	f0, f0, f2	! block 57
	subi	sp, sp, 24	! block 57
	sw	ra, 0(sp)	! block 57
	jal	ra, normalize.2484	! block 57
	lw	ra, 0(sp)	! block 57
	addi	sp, sp, 24	! block 57
beq_cont.21680:
beq_cont.21678:
beq_cont.21676:
beq_cont.21670:
	fless	t0, f0, f8	! block 61
	bne	t0, zero, beq_else.21681	
	fsub	f0, f0, f8	! block 62
	la	tmp, l.14372	
	flw	f1, 0(tmp)	! block 62
	fless	t0, f0, f1	! block 62
	bne	t0, zero, beq_else.21683	
	fsub	f0, f8, f0	! block 64
	subi	sp, sp, 24	! block 64
	sw	ra, 0(sp)	! block 64
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 64
	lw	ra, 0(sp)	! block 64
	addi	sp, sp, 24	! block 64
	fneg	f0, f0	! block 64
	jal	zero, beq_cont.21684	
beq_else.21683:
	subi	sp, sp, 24	! block 65
	sw	ra, 0(sp)	! block 65
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 65
	lw	ra, 0(sp)	! block 65
	addi	sp, sp, 24	! block 65
beq_cont.21684:
	fneg	f0, f0	! block 66
	jal	zero, beq_cont.21682	
beq_else.21681:
	la	tmp, l.14372	
	flw	f1, 0(tmp)	! block 63
	fless	t0, f0, f1	! block 63
	bne	t0, zero, beq_else.21685	
	fsub	f0, f8, f0	! block 67
	subi	sp, sp, 24	! block 67
	sw	ra, 0(sp)	! block 67
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 67
	lw	ra, 0(sp)	! block 67
	addi	sp, sp, 24	! block 67
	fneg	f0, f0	! block 67
	jal	zero, beq_cont.21686	
beq_else.21685:
	subi	sp, sp, 24	! block 68
	sw	ra, 0(sp)	! block 68
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 68
	lw	ra, 0(sp)	! block 68
	addi	sp, sp, 24	! block 68
beq_cont.21686:
beq_cont.21682:
	fsqr	f1, f0	! block 70
	la	tmp, l.15210	
	flw	f0, 0(tmp)	! block 70
	fmul	f0, f0, f1	! block 70
	fsw	f0, 4(s2)	! block 70
	la	tmp, l.14373	
	flw	f0, 0(tmp)	! block 70
	fsub	f0, f0, f1	! block 70
	la	tmp, l.15210	
	flw	f1, 0(tmp)	! block 70
	fmul	f0, f0, f1	! block 70
	fsw	f0, 8(s2)	! block 70
	flw	f8, -4(sp)	! block 70
	lw	s0, -16(sp)	! block 70
	lw	s1, -12(sp)	! block 70
	lw	s2, -8(sp)	! block 70
	ret
beq_else.21668:
	li	t0, 4	! block 43
	bne	t1, t0, beq_else.21687	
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
	la	tmp, l.15195	
	flw	f1, 0(tmp)	! block 71
	fless	t0, f0, f1	! block 71
	bne	t0, zero, beq_else.21688	
	finv	f0, f2	! block 73
	fmul	f0, f3, f0	! block 73
	fabs	f0, f0	! block 73
	la	tmp, l.14330	
	flw	f1, 0(tmp)	! block 73
	fless	t0, f1, f0	! block 73
	bne	t0, zero, beq_else.21690	
	fneg	f0, f0	! block 75
	subi	sp, sp, 24	! block 75
	sw	ra, 0(sp)	! block 75
	jal	ra, atan_reduce.2502	! block 75
	lw	ra, 0(sp)	! block 75
	addi	sp, sp, 24	! block 75
	fneg	f0, f0	! block 75
	jal	zero, beq_cont.21691	
beq_else.21690:
	subi	sp, sp, 24	! block 76
	sw	ra, 0(sp)	! block 76
	jal	ra, atan_reduce.2502	! block 76
	lw	ra, 0(sp)	! block 76
	addi	sp, sp, 24	! block 76
beq_cont.21691:
	la	tmp, l.15199	
	flw	f1, 0(tmp)	! block 77
	fmul	f0, f0, f1	! block 77
	la	tmp, l.15200	
	flw	f1, 0(tmp)	! block 77
	finv	f1, f1	! block 77
	fmul	f1, f0, f1	! block 77
	jal	zero, beq_cont.21689	
beq_else.21688:
	la	tmp, l.15196	
	flw	f1, 0(tmp)	! block 74
beq_cont.21689:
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
	la	tmp, l.15195	
	flw	f1, 0(tmp)	! block 78
	fless	t0, f0, f1	! block 78
	bne	t0, zero, beq_else.21692	
	finv	f0, f8	! block 79
	fmul	f0, f2, f0	! block 79
	fabs	f0, f0	! block 79
	la	tmp, l.14330	
	flw	f1, 0(tmp)	! block 79
	fless	t0, f1, f0	! block 79
	bne	t0, zero, beq_else.21694	
	fneg	f0, f0	! block 81
	subi	sp, sp, 24	! block 81
	sw	ra, 0(sp)	! block 81
	jal	ra, atan_reduce.2502	! block 81
	lw	ra, 0(sp)	! block 81
	addi	sp, sp, 24	! block 81
	fneg	f0, f0	! block 81
	jal	zero, beq_cont.21695	
beq_else.21694:
	subi	sp, sp, 24	! block 82
	sw	ra, 0(sp)	! block 82
	jal	ra, atan_reduce.2502	! block 82
	lw	ra, 0(sp)	! block 82
	addi	sp, sp, 24	! block 82
beq_cont.21695:
	la	tmp, l.15199	
	flw	f1, 0(tmp)	! block 83
	fmul	f0, f0, f1	! block 83
	la	tmp, l.15200	
	flw	f1, 0(tmp)	! block 83
	finv	f1, f1	! block 83
	fmul	f1, f0, f1	! block 83
	jal	zero, beq_cont.21693	
beq_else.21692:
	la	tmp, l.15196	
	flw	f1, 0(tmp)	! block 80
beq_cont.21693:
	floor	f0, f1	! block 84
	fsub	f3, f1, f0	! block 84
	la	tmp, l.15208	
	flw	f0, 0(tmp)	! block 84
	la	tmp, l.15209	
	flw	f1, 0(tmp)	! block 84
	flw	f2, -20(sp)	! block 84
	fsub	f1, f1, f2	! block 84
	fsqr	f1, f1	! block 84
	fsub	f0, f0, f1	! block 84
	la	tmp, l.15209	
	flw	f1, 0(tmp)	! block 84
	fsub	f1, f1, f3	! block 84
	fsqr	f1, f1	! block 84
	fsub	f0, f0, f1	! block 84
	fisneg	t0, f0	! block 84
	bne	t0, zero, beq_else.21696	
	jal	zero, beq_cont.21697	
beq_else.21696:
	la	tmp, l.14330	
	flw	f0, 0(tmp)	! block 86
beq_cont.21697:
	la	tmp, l.15210	
	flw	f1, 0(tmp)	! block 87
	fmul	f0, f1, f0	! block 87
	la	tmp, l.15211	
	flw	f1, 0(tmp)	! block 87
	finv	f1, f1	! block 87
	fmul	f0, f0, f1	! block 87
	fsw	f0, 8(s2)	! block 87
	flw	f8, -4(sp)	! block 87
	lw	s0, -16(sp)	! block 87
	lw	s1, -12(sp)	! block 87
	lw	s2, -8(sp)	! block 87
	ret
beq_else.21687:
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
	lw	t1, 20(s1)	! block 1
	lw	t0, 16(s1)	! block 1
	sw	t0, -40(sp)	! block 1
	lw	t0, 12(s1)	! block 1
	sw	t0, -44(sp)	! block 1
	lw	t0, 8(s1)	! block 1
	sw	t0, -48(sp)	! block 1
	lw	t0, 4(s1)	! block 1
	sw	t0, -52(sp)	! block 1
	lw	t0, -24(sp)	! block 1
	blt	t0, zero, bge_else.21698	
	lw	t0, -24(sp)	! block 2
	slli	t0, t0, 2	! block 2
	add	t0, t1, t0	! block 2
	lw	t0, 0(t0)	! block 2
	sw	t0, -56(sp)	! block 2
	lw	t0, -56(sp)	! block 2
	lw	t0, 4(t0)	! block 2
	sw	t0, -60(sp)	! block 2
	la	tmp, l.15124	
	flw	f0, 0(tmp)	! block 2
	lw	t0, -28(sp)	! block 2
	fsw	f0, 0(t0)	! block 2
	lw	t0, -40(sp)	! block 2
	lw	t1, 0(t0)	! block 2
	mv	t0, zero	! block 2
	lw	t2, -60(sp)	! block 2
	subi	sp, sp, 64	! block 2
	sw	ra, 0(sp)	! block 2
	lw	tmp, 0(t6)	! block 2
	jalr	ra, tmp, 0	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 64	! block 2
	lw	t0, -28(sp)	! block 2
	flw	f1, 0(t0)	! block 2
	la	tmp, l.14962	
	flw	f0, 0(tmp)	! block 2
	fless	t0, f0, f1	! block 2
	bne	t0, zero, beq_else.21699	
	li	t0, 0	! block 4
	jal	zero, beq_cont.21700	
beq_else.21699:
	la	tmp, l.15149	
	flw	f0, 0(tmp)	! block 5
	fless	t0, f1, f0	! block 5
beq_cont.21700:
	bne	t0, zero, beq_else.21701	
	jal	zero, beq_cont.21702	
beq_else.21701:
	lw	t0, -52(sp)	! block 8
	lw	t0, 0(t0)	! block 8
	slli	t1, t0, 2	! block 8
	lw	t0, -48(sp)	! block 8
	lw	t0, 0(t0)	! block 8
	add	t1, t1, t0	! block 8
	lw	t0, -56(sp)	! block 8
	lw	t0, 0(t0)	! block 8
	bne	t1, t0, beq_else.21703	
	lw	t0, -40(sp)	! block 9
	lw	t1, 0(t0)	! block 9
	lw	t6, -36(sp)	! block 9
	mv	t0, zero	! block 9
	subi	sp, sp, 64	! block 9
	sw	ra, 0(sp)	! block 9
	lw	tmp, 0(t6)	! block 9
	jalr	ra, tmp, 0	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 64	! block 9
	bne	t0, zero, beq_else.21705	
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
	bne	t0, zero, beq_else.21707	
	jal	zero, beq_cont.21708	
beq_else.21707:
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
beq_cont.21708:
	fispos	t0, f3	! block 15
	bne	t0, zero, beq_else.21709	
	jal	zero, beq_cont.21710	
beq_else.21709:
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
beq_cont.21710:
	jal	zero, beq_cont.21706	
beq_else.21705:
beq_cont.21706:
	jal	zero, beq_cont.21704	
beq_else.21703:
beq_cont.21704:
beq_cont.21702:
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
bge_else.21698:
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
	blt	t1, t0, bge_else.21711	
	lw	t0, -24(sp)	! block 2
	lw	t0, 8(t0)	! block 2
	sw	t0, -108(sp)	! block 2
	la	tmp, l.15124	
	flw	f0, 0(tmp)	! block 2
	lw	t0, -44(sp)	! block 2
	fsw	f0, 0(t0)	! block 2
	lw	t0, -68(sp)	! block 2
	lw	t1, 0(t0)	! block 2
	mv	t0, zero	! block 2
	lw	t2, -28(sp)	! block 2
	subi	sp, sp, 112	! block 2
	sw	ra, 0(sp)	! block 2
	lw	tmp, 0(t6)	! block 2
	jalr	ra, tmp, 0	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 112	! block 2
	lw	t0, -44(sp)	! block 2
	flw	f1, 0(t0)	! block 2
	la	tmp, l.14962	
	flw	f0, 0(tmp)	! block 2
	fless	t0, f0, f1	! block 2
	bne	t0, zero, beq_else.21712	
	li	t0, 0	! block 4
	jal	zero, beq_cont.21713	
beq_else.21712:
	la	tmp, l.15149	
	flw	f0, 0(tmp)	! block 5
	fless	t0, f1, f0	! block 5
beq_cont.21713:
	bne	t0, zero, beq_else.21714	
	li	t1, -1	! block 7
	lw	t0, -32(sp)	! block 7
	slli	t2, t0, 2	! block 7
	lw	t0, -108(sp)	! block 7
	add	t0, t0, t2	! block 7
	sw	t1, 0(t0)	! block 7
	lw	t0, -32(sp)	! block 7
	bne	t0, zero, beq_else.21715	
	lw	s0, -12(sp)	! block 9
	lw	s1, -8(sp)	! block 9
	lw	s2, -4(sp)	! block 9
	ret
beq_else.21715:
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
	bne	t0, zero, beq_else.21716	
	lw	s0, -12(sp)	! block 11
	lw	s1, -8(sp)	! block 11
	lw	s2, -4(sp)	! block 11
	ret
beq_else.21716:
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
beq_else.21714:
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
	bne	t1, t0, beq_else.21717	
	lw	t0, -88(sp)	! block 13
	lw	t0, 0(t0)	! block 13
	la	tmp, l.14330	
	flw	f0, 0(tmp)	! block 13
	fsw	f0, 0(s1)	! block 13
	fsw	f0, 4(s1)	! block 13
	fsw	f0, 8(s1)	! block 13
	subi	t1, t0, 1	! block 13
	slli	t2, t1, 2	! block 13
	lw	t0, -28(sp)	! block 13
	add	t0, t0, t2	! block 13
	flw	f0, 0(t0)	! block 13
	fiszero	t0, f0	! block 13
	bne	t0, zero, beq_else.21719	
	fispos	t0, f0	! block 15
	bne	t0, zero, beq_else.21721	
	la	tmp, l.14449	
	flw	f0, 0(tmp)	! block 17
	jal	zero, beq_cont.21722	
beq_else.21721:
	la	tmp, l.14373	
	flw	f0, 0(tmp)	! block 18
beq_cont.21722:
	jal	zero, beq_cont.21720	
beq_else.21719:
	la	tmp, l.14330	
	flw	f0, 0(tmp)	! block 16
beq_cont.21720:
	fneg	f0, f0	! block 20
	slli	t0, t1, 2	! block 20
	add	t0, s1, t0	! block 20
	fsw	f0, 0(t0)	! block 20
	jal	zero, beq_cont.21718	
beq_else.21717:
	li	t0, 2	! block 14
	bne	t1, t0, beq_else.21723	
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
	jal	zero, beq_cont.21724	
beq_else.21723:
	lw	t6, -100(sp)	! block 22
	lw	t0, -116(sp)	! block 22
	subi	sp, sp, 128	! block 22
	sw	ra, 0(sp)	! block 22
	lw	tmp, 0(t6)	! block 22
	jalr	ra, tmp, 0	! block 22
	lw	ra, 0(sp)	! block 22
	addi	sp, sp, 128	! block 22
beq_cont.21724:
beq_cont.21718:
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
	la	tmp, l.15209	
	flw	f1, 0(tmp)	! block 24
	fless	t0, f0, f1	! block 24
	bne	t0, zero, beq_else.21725	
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
	la	tmp, l.15329	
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
	jal	zero, beq_cont.21726	
beq_else.21725:
	lw	t0, -32(sp)	! block 26
	slli	t0, t0, 2	! block 26
	add	t0, t2, t0	! block 26
	sw	zero, 0(t0)	! block 26
beq_cont.21726:
	la	tmp, l.15343	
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
	lw	t0, -68(sp)	! block 27
	lw	t1, 0(t0)	! block 27
	lw	t6, -60(sp)	! block 27
	mv	t0, zero	! block 27
	subi	sp, sp, 136	! block 27
	sw	ra, 0(sp)	! block 27
	lw	tmp, 0(t6)	! block 27
	jalr	ra, tmp, 0	! block 27
	lw	ra, 0(sp)	! block 27
	addi	sp, sp, 136	! block 27
	bne	t0, zero, beq_else.21727	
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
	bne	t0, zero, beq_else.21729	
	jal	zero, beq_cont.21730	
beq_else.21729:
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
beq_cont.21730:
	fispos	t0, f3	! block 32
	bne	t0, zero, beq_else.21731	
	jal	zero, beq_cont.21732	
beq_else.21731:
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
beq_cont.21732:
	jal	zero, beq_cont.21728	
beq_else.21727:
beq_cont.21728:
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
	la	tmp, l.15394	
	flw	f1, 0(tmp)	! block 36
	flw	f0, -20(sp)	! block 36
	fless	t0, f1, f0	! block 36
	bne	t0, zero, beq_else.21733	
	lw	s0, -12(sp)	! block 37
	lw	s1, -8(sp)	! block 37
	lw	s2, -4(sp)	! block 37
	ret
beq_else.21733:
	li	t1, 4	! block 38
	lw	t0, -32(sp)	! block 38
	blt	t0, t1, bge_else.21734	
	jal	zero, bge_cont.21735	
bge_else.21734:
	lw	t0, -32(sp)	! block 40
	addi	t0, t0, 1	! block 40
	li	t1, -1	! block 40
	slli	t2, t0, 2	! block 40
	lw	t0, -108(sp)	! block 40
	add	t0, t0, t2	! block 40
	sw	t1, 0(t0)	! block 40
bge_cont.21735:
	li	t1, 2	! block 41
	lw	t0, -120(sp)	! block 41
	bne	t0, t1, beq_else.21736	
	la	tmp, l.14373	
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
beq_else.21736:
	lw	s0, -12(sp)	! block 43
	lw	s1, -8(sp)	! block 43
	lw	s2, -4(sp)	! block 43
	ret
bge_else.21711:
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
	lw	t0, 52(t6)	! block 1
	lw	s2, 48(t6)	! block 1
	lw	t1, 44(t6)	! block 1
	sw	t1, -28(sp)	! block 1
	lw	t1, 40(t6)	! block 1
	sw	t1, -32(sp)	! block 1
	lw	t1, 36(t6)	! block 1
	sw	t1, -36(sp)	! block 1
	lw	t1, 32(t6)	! block 1
	sw	t1, -40(sp)	! block 1
	lw	s1, 28(t6)	! block 1
	lw	t1, 24(t6)	! block 1
	sw	t1, -44(sp)	! block 1
	lw	t1, 20(t6)	! block 1
	sw	t1, -48(sp)	! block 1
	lw	t1, 16(t6)	! block 1
	sw	t1, -52(sp)	! block 1
	lw	t1, 12(t6)	! block 1
	sw	t1, -56(sp)	! block 1
	lw	t1, 8(t6)	! block 1
	sw	t1, -60(sp)	! block 1
	lw	s0, 4(t6)	! block 1
	la	tmp, l.15124	
	flw	f0, 0(tmp)	! block 1
	fsw	f0, 0(s2)	! block 1
	lw	t1, -36(sp)	! block 1
	lw	t1, 0(t1)	! block 1
	mv	t6, t0	! block 1
	mv	t0, zero	! block 1
	lw	t2, -20(sp)	! block 1
	subi	sp, sp, 64	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 64	! block 1
	flw	f1, 0(s2)	! block 1
	la	tmp, l.14962	
	flw	f0, 0(tmp)	! block 1
	fless	t0, f0, f1	! block 1
	bne	t0, zero, beq_else.21737	
	li	t0, 0	! block 2
	jal	zero, beq_cont.21738	
beq_else.21737:
	la	tmp, l.15149	
	flw	f0, 0(tmp)	! block 3
	fless	t0, f1, f0	! block 3
beq_cont.21738:
	bne	t0, zero, beq_else.21739	
	lw	s0, -12(sp)	! block 5
	lw	s1, -8(sp)	! block 5
	lw	s2, -4(sp)	! block 5
	ret
beq_else.21739:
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
	bne	t1, t0, beq_else.21740	
	lw	t0, -48(sp)	! block 7
	lw	t0, 0(t0)	! block 7
	la	tmp, l.14330	
	flw	f0, 0(tmp)	! block 7
	fsw	f0, 0(s1)	! block 7
	fsw	f0, 4(s1)	! block 7
	fsw	f0, 8(s1)	! block 7
	subi	t1, t0, 1	! block 7
	slli	t0, t1, 2	! block 7
	add	t0, t2, t0	! block 7
	flw	f0, 0(t0)	! block 7
	fiszero	t0, f0	! block 7
	bne	t0, zero, beq_else.21742	
	fispos	t0, f0	! block 9
	bne	t0, zero, beq_else.21744	
	la	tmp, l.14449	
	flw	f0, 0(tmp)	! block 11
	jal	zero, beq_cont.21745	
beq_else.21744:
	la	tmp, l.14373	
	flw	f0, 0(tmp)	! block 12
beq_cont.21745:
	jal	zero, beq_cont.21743	
beq_else.21742:
	la	tmp, l.14330	
	flw	f0, 0(tmp)	! block 10
beq_cont.21743:
	fneg	f0, f0	! block 14
	slli	t0, t1, 2	! block 14
	add	t0, s1, t0	! block 14
	fsw	f0, 0(t0)	! block 14
	jal	zero, beq_cont.21741	
beq_else.21740:
	li	t0, 2	! block 8
	bne	t1, t0, beq_else.21746	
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
	jal	zero, beq_cont.21747	
beq_else.21746:
	lw	t6, -60(sp)	! block 16
	mv	t0, s2	! block 16
	subi	sp, sp, 64	! block 16
	sw	ra, 0(sp)	! block 16
	lw	tmp, 0(t6)	! block 16
	jalr	ra, tmp, 0	! block 16
	lw	ra, 0(sp)	! block 16
	addi	sp, sp, 64	! block 16
beq_cont.21747:
beq_cont.21741:
	lw	t6, -24(sp)	! block 18
	mv	t0, s2	! block 18
	lw	t1, -52(sp)	! block 18
	subi	sp, sp, 64	! block 18
	sw	ra, 0(sp)	! block 18
	lw	tmp, 0(t6)	! block 18
	jalr	ra, tmp, 0	! block 18
	lw	ra, 0(sp)	! block 18
	addi	sp, sp, 64	! block 18
	lw	t0, -36(sp)	! block 18
	lw	t1, 0(t0)	! block 18
	lw	t6, -32(sp)	! block 18
	mv	t0, zero	! block 18
	subi	sp, sp, 64	! block 18
	sw	ra, 0(sp)	! block 18
	lw	tmp, 0(t6)	! block 18
	jalr	ra, tmp, 0	! block 18
	lw	ra, 0(sp)	! block 18
	addi	sp, sp, 64	! block 18
	bne	t0, zero, beq_else.21748	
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
	bne	t0, zero, beq_else.21749	
	la	tmp, l.14330	
	flw	f0, 0(tmp)	! block 21
	jal	zero, beq_cont.21750	
beq_else.21749:
beq_cont.21750:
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
beq_else.21748:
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
	lw	t0, -16(sp)	! block 1
	blt	t0, zero, bge_else.21751	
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
	bne	t0, zero, beq_else.21752	
	lw	t0, -16(sp)	! block 4
	slli	t1, t0, 2	! block 4
	lw	t0, -24(sp)	! block 4
	add	t0, t0, t1	! block 4
	lw	t0, 0(t0)	! block 4
	sw	t0, -72(sp)	! block 4
	la	tmp, l.15476	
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
	bne	t0, zero, beq_else.21754	
	jal	zero, beq_cont.21755	
beq_else.21754:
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
	lw	t0, -44(sp)	! block 7
	lw	t1, 0(t0)	! block 7
	lw	t6, -40(sp)	! block 7
	mv	t0, zero	! block 7
	subi	sp, sp, 88	! block 7
	sw	ra, 0(sp)	! block 7
	lw	tmp, 0(t6)	! block 7
	jalr	ra, tmp, 0	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 88	! block 7
	bne	t0, zero, beq_else.21756	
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
	bne	t0, zero, beq_else.21758	
	la	tmp, l.14330	
	flw	f0, 0(tmp)	! block 10
	jal	zero, beq_cont.21759	
beq_else.21758:
beq_cont.21759:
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
	jal	zero, beq_cont.21757	
beq_else.21756:
beq_cont.21757:
beq_cont.21755:
	jal	zero, beq_cont.21753	
beq_else.21752:
	lw	t0, -16(sp)	! block 5
	addi	t0, t0, 1	! block 5
	slli	t1, t0, 2	! block 5
	lw	t0, -24(sp)	! block 5
	add	t0, t0, t1	! block 5
	lw	t0, 0(t0)	! block 5
	sw	t0, -84(sp)	! block 5
	la	tmp, l.15454	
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
	bne	t0, zero, beq_else.21760	
	jal	zero, beq_cont.21761	
beq_else.21760:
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
	lw	t0, -44(sp)	! block 16
	lw	t1, 0(t0)	! block 16
	lw	t6, -40(sp)	! block 16
	mv	t0, zero	! block 16
	subi	sp, sp, 96	! block 16
	sw	ra, 0(sp)	! block 16
	lw	tmp, 0(t6)	! block 16
	jalr	ra, tmp, 0	! block 16
	lw	ra, 0(sp)	! block 16
	addi	sp, sp, 96	! block 16
	bne	t0, zero, beq_else.21762	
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
	bne	t0, zero, beq_else.21764	
	la	tmp, l.14330	
	flw	f0, 0(tmp)	! block 19
	jal	zero, beq_cont.21765	
beq_else.21764:
beq_cont.21765:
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
	jal	zero, beq_cont.21763	
beq_else.21762:
beq_cont.21763:
beq_cont.21761:
beq_cont.21753:
	lw	t0, -16(sp)	! block 24
	subi	s2, t0, 2	! block 24
	blt	s2, zero, bge_else.21766	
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
	bne	t0, zero, beq_else.21767	
	slli	t1, s2, 2	! block 27
	lw	t0, -24(sp)	! block 27
	add	t0, t0, t1	! block 27
	lw	t0, 0(t0)	! block 27
	la	tmp, l.15476	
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
	jal	zero, beq_cont.21768	
beq_else.21767:
	addi	t0, s2, 1	! block 28
	slli	t1, t0, 2	! block 28
	lw	t0, -24(sp)	! block 28
	add	t0, t0, t1	! block 28
	lw	t0, 0(t0)	! block 28
	la	tmp, l.15454	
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
beq_cont.21768:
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
bge_else.21766:
	lw	s0, -12(sp)	! block 26
	lw	s1, -8(sp)	! block 26
	lw	s2, -4(sp)	! block 26
	ret
bge_else.21751:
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
	lw	t0, -20(sp)	! block 1
	bne	t0, zero, beq_else.21769	
	jal	zero, beq_cont.21770	
beq_else.21769:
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
beq_cont.21770:
	li	t1, 1	! block 4
	lw	t0, -20(sp)	! block 4
	bne	t0, t1, beq_else.21771	
	jal	zero, beq_cont.21772	
beq_else.21771:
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
beq_cont.21772:
	li	t1, 2	! block 7
	lw	t0, -20(sp)	! block 7
	bne	t0, t1, beq_else.21773	
	jal	zero, beq_cont.21774	
beq_else.21773:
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
beq_cont.21774:
	li	t1, 3	! block 10
	lw	t0, -20(sp)	! block 10
	bne	t0, t1, beq_else.21775	
	jal	zero, beq_cont.21776	
beq_else.21775:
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
beq_cont.21776:
	li	t1, 4	! block 13
	lw	t0, -20(sp)	! block 13
	bne	t0, t1, beq_else.21777	
	lw	s0, -12(sp)	! block 14
	lw	s1, -8(sp)	! block 14
	lw	s2, -4(sp)	! block 14
	ret
beq_else.21777:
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
	bne	t0, zero, beq_else.21778	
	jal	zero, beq_cont.21779	
beq_else.21778:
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
	bne	t0, zero, beq_else.21780	
	lw	t0, -56(sp)	! block 4
	lw	t0, 472(t0)	! block 4
	la	tmp, l.15476	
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
	jal	zero, beq_cont.21781	
beq_else.21780:
	lw	t0, -56(sp)	! block 5
	lw	t0, 476(t0)	! block 5
	la	tmp, l.15454	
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
beq_cont.21781:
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
beq_cont.21779:
	li	t1, 1	! block 7
	lw	t0, -52(sp)	! block 7
	bne	t0, t1, beq_else.21782	
	jal	zero, beq_cont.21783	
beq_else.21782:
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
	bne	t0, zero, beq_else.21784	
	lw	t0, -60(sp)	! block 10
	lw	t0, 472(t0)	! block 10
	la	tmp, l.15476	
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
	jal	zero, beq_cont.21785	
beq_else.21784:
	lw	t0, -60(sp)	! block 11
	lw	t0, 476(t0)	! block 11
	la	tmp, l.15454	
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
beq_cont.21785:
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
beq_cont.21783:
	li	t1, 2	! block 13
	lw	t0, -52(sp)	! block 13
	bne	t0, t1, beq_else.21786	
	jal	zero, beq_cont.21787	
beq_else.21786:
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
	bne	t0, zero, beq_else.21788	
	lw	t0, -64(sp)	! block 16
	lw	t0, 472(t0)	! block 16
	la	tmp, l.15476	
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
	jal	zero, beq_cont.21789	
beq_else.21788:
	lw	t0, -64(sp)	! block 17
	lw	t0, 476(t0)	! block 17
	la	tmp, l.15454	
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
beq_cont.21789:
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
beq_cont.21787:
	li	t1, 3	! block 19
	lw	t0, -52(sp)	! block 19
	bne	t0, t1, beq_else.21790	
	jal	zero, beq_cont.21791	
beq_else.21790:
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
	bne	t0, zero, beq_else.21792	
	lw	t0, -68(sp)	! block 22
	lw	t0, 472(t0)	! block 22
	la	tmp, l.15476	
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
	jal	zero, beq_cont.21793	
beq_else.21792:
	lw	t0, -68(sp)	! block 23
	lw	t0, 476(t0)	! block 23
	la	tmp, l.15454	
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
beq_cont.21793:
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
beq_cont.21791:
	li	t1, 4	! block 25
	lw	t0, -52(sp)	! block 25
	bne	t0, t1, beq_else.21794	
	jal	zero, beq_cont.21795	
beq_else.21794:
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
	bne	t0, zero, beq_else.21796	
	lw	t0, -72(sp)	! block 28
	lw	t0, 472(t0)	! block 28
	la	tmp, l.15476	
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
	jal	zero, beq_cont.21797	
beq_else.21796:
	lw	t0, -72(sp)	! block 29
	lw	t0, 476(t0)	! block 29
	la	tmp, l.15454	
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
beq_cont.21797:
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
beq_cont.21795:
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
	blt	t0, s1, bge_else.21798	
	lw	t0, 8(s0)	! block 2
	slli	t1, s1, 2	! block 2
	add	t0, t0, t1	! block 2
	lw	t0, 0(t0)	! block 2
	blt	t0, zero, bge_else.21799	
	lw	t0, 12(s0)	! block 4
	slli	t1, s1, 2	! block 4
	add	t0, t0, t1	! block 4
	lw	t0, 0(t0)	! block 4
	bne	t0, zero, beq_else.21800	
	jal	zero, beq_cont.21801	
beq_else.21800:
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
beq_cont.21801:
	addi	s1, s1, 1	! block 8
	li	t0, 4	! block 8
	blt	t0, s1, bge_else.21802	
	lw	t0, 8(s0)	! block 9
	slli	t1, s1, 2	! block 9
	add	t0, t0, t1	! block 9
	lw	t0, 0(t0)	! block 9
	blt	t0, zero, bge_else.21803	
	lw	t0, 12(s0)	! block 11
	slli	t1, s1, 2	! block 11
	add	t0, t0, t1	! block 11
	lw	t0, 0(t0)	! block 11
	bne	t0, zero, beq_else.21804	
	jal	zero, beq_cont.21805	
beq_else.21804:
	lw	t6, -24(sp)	! block 14
	mv	t0, s0	! block 14
	mv	t1, s1	! block 14
	subi	sp, sp, 32	! block 14
	sw	ra, 0(sp)	! block 14
	lw	tmp, 0(t6)	! block 14
	jalr	ra, tmp, 0	! block 14
	lw	ra, 0(sp)	! block 14
	addi	sp, sp, 32	! block 14
beq_cont.21805:
	addi	t1, s1, 1	! block 15
	lw	t6, -16(sp)	! block 15
	mv	t0, s0	! block 15
	lw	s0, -12(sp)	! block 15
	lw	s1, -8(sp)	! block 15
	lw	s2, -4(sp)	! block 15
	lw	tmp, 0(t6)	! block 15
	jalr	zero, tmp, 0	! block 15
bge_else.21803:
	lw	s0, -12(sp)	! block 12
	lw	s1, -8(sp)	! block 12
	lw	s2, -4(sp)	! block 12
	ret
bge_else.21802:
	lw	s0, -12(sp)	! block 10
	lw	s1, -8(sp)	! block 10
	lw	s2, -4(sp)	! block 10
	ret
bge_else.21799:
	lw	s0, -12(sp)	! block 5
	lw	s1, -8(sp)	! block 5
	lw	s2, -4(sp)	! block 5
	ret
bge_else.21798:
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
	li	t1, 4	! block 1
	blt	t1, s2, bge_else.21806	
	lw	t0, -40(sp)	! block 2
	lw	t0, 8(t0)	! block 2
	slli	t2, s2, 2	! block 2
	add	t0, t0, t2	! block 2
	lw	t0, 0(t0)	! block 2
	blt	t0, zero, bge_else.21807	
	lw	t0, -40(sp)	! block 4
	lw	t0, 8(t0)	! block 4
	slli	t2, s2, 2	! block 4
	add	t0, t0, t2	! block 4
	lw	t2, 0(t0)	! block 4
	slli	t3, s1, 2	! block 4
	lw	t0, -20(sp)	! block 4
	add	t0, t0, t3	! block 4
	lw	t0, 0(t0)	! block 4
	lw	t0, 8(t0)	! block 4
	slli	t3, s2, 2	! block 4
	add	t0, t0, t3	! block 4
	lw	t0, 0(t0)	! block 4
	bne	t0, t2, beq_else.21808	
	slli	t3, s1, 2	! block 6
	lw	t0, -16(sp)	! block 6
	add	t0, t0, t3	! block 6
	lw	t0, 0(t0)	! block 6
	lw	t0, 8(t0)	! block 6
	slli	t3, s2, 2	! block 6
	add	t0, t0, t3	! block 6
	lw	t0, 0(t0)	! block 6
	bne	t0, t2, beq_else.21810	
	subi	t0, s1, 1	! block 8
	slli	t0, t0, 2	! block 8
	add	t0, s0, t0	! block 8
	lw	t0, 0(t0)	! block 8
	lw	t0, 8(t0)	! block 8
	slli	t3, s2, 2	! block 8
	add	t0, t0, t3	! block 8
	lw	t0, 0(t0)	! block 8
	bne	t0, t2, beq_else.21812	
	addi	t0, s1, 1	! block 10
	slli	t0, t0, 2	! block 10
	add	t0, s0, t0	! block 10
	lw	t0, 0(t0)	! block 10
	lw	t0, 8(t0)	! block 10
	slli	t3, s2, 2	! block 10
	add	t0, t0, t3	! block 10
	lw	t0, 0(t0)	! block 10
	bne	t0, t2, beq_else.21814	
	li	t0, 1	! block 12
	jal	zero, beq_cont.21815	
beq_else.21814:
	li	t0, 0	! block 13
beq_cont.21815:
	jal	zero, beq_cont.21813	
beq_else.21812:
	li	t0, 0	! block 11
beq_cont.21813:
	jal	zero, beq_cont.21811	
beq_else.21810:
	li	t0, 0	! block 9
beq_cont.21811:
	jal	zero, beq_cont.21809	
beq_else.21808:
	li	t0, 0	! block 7
beq_cont.21809:
	bne	t0, zero, beq_else.21816	
	blt	t1, s2, bge_else.21817	
	lw	t0, -40(sp)	! block 20
	lw	t0, 8(t0)	! block 20
	slli	t1, s2, 2	! block 20
	add	t0, t0, t1	! block 20
	lw	t0, 0(t0)	! block 20
	blt	t0, zero, bge_else.21818	
	lw	t0, -40(sp)	! block 22
	lw	t0, 12(t0)	! block 22
	slli	t1, s2, 2	! block 22
	add	t0, t0, t1	! block 22
	lw	t0, 0(t0)	! block 22
	bne	t0, zero, beq_else.21819	
	jal	zero, beq_cont.21820	
beq_else.21819:
	lw	t0, -40(sp)	! block 25
	mv	t1, s2	! block 25
	subi	sp, sp, 48	! block 25
	sw	ra, 0(sp)	! block 25
	lw	tmp, 0(t6)	! block 25
	jalr	ra, tmp, 0	! block 25
	lw	ra, 0(sp)	! block 25
	addi	sp, sp, 48	! block 25
beq_cont.21820:
	addi	t1, s2, 1	! block 26
	lw	t6, -32(sp)	! block 26
	lw	t0, -40(sp)	! block 26
	lw	s0, -12(sp)	! block 26
	lw	s1, -8(sp)	! block 26
	lw	s2, -4(sp)	! block 26
	lw	tmp, 0(t6)	! block 26
	jalr	zero, tmp, 0	! block 26
bge_else.21818:
	lw	s0, -12(sp)	! block 23
	lw	s1, -8(sp)	! block 23
	lw	s2, -4(sp)	! block 23
	ret
bge_else.21817:
	lw	s0, -12(sp)	! block 21
	lw	s1, -8(sp)	! block 21
	lw	s2, -4(sp)	! block 21
	ret
beq_else.21816:
	lw	t0, -40(sp)	! block 19
	lw	t0, 12(t0)	! block 19
	slli	t1, s2, 2	! block 19
	add	t0, t0, t1	! block 19
	lw	t0, 0(t0)	! block 19
	bne	t0, zero, beq_else.21821	
	jal	zero, beq_cont.21822	
beq_else.21821:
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
beq_cont.21822:
	addi	s2, s2, 1	! block 29
	slli	t0, s1, 2	! block 29
	add	t0, s0, t0	! block 29
	lw	t0, 0(t0)	! block 29
	li	t1, 4	! block 29
	blt	t1, s2, bge_else.21823	
	lw	t1, 8(t0)	! block 30
	slli	t2, s2, 2	! block 30
	add	t1, t1, t2	! block 30
	lw	t1, 0(t1)	! block 30
	blt	t1, zero, bge_else.21824	
	lw	t1, 8(t0)	! block 32
	slli	t2, s2, 2	! block 32
	add	t1, t1, t2	! block 32
	lw	t2, 0(t1)	! block 32
	slli	t3, s1, 2	! block 32
	lw	t1, -20(sp)	! block 32
	add	t1, t1, t3	! block 32
	lw	t1, 0(t1)	! block 32
	lw	t1, 8(t1)	! block 32
	slli	t3, s2, 2	! block 32
	add	t1, t1, t3	! block 32
	lw	t1, 0(t1)	! block 32
	bne	t1, t2, beq_else.21825	
	slli	t3, s1, 2	! block 34
	lw	t1, -16(sp)	! block 34
	add	t1, t1, t3	! block 34
	lw	t1, 0(t1)	! block 34
	lw	t1, 8(t1)	! block 34
	slli	t3, s2, 2	! block 34
	add	t1, t1, t3	! block 34
	lw	t1, 0(t1)	! block 34
	bne	t1, t2, beq_else.21827	
	subi	t1, s1, 1	! block 36
	slli	t1, t1, 2	! block 36
	add	t1, s0, t1	! block 36
	lw	t1, 0(t1)	! block 36
	lw	t1, 8(t1)	! block 36
	slli	t3, s2, 2	! block 36
	add	t1, t1, t3	! block 36
	lw	t1, 0(t1)	! block 36
	bne	t1, t2, beq_else.21829	
	addi	t1, s1, 1	! block 38
	slli	t1, t1, 2	! block 38
	add	t1, s0, t1	! block 38
	lw	t1, 0(t1)	! block 38
	lw	t1, 8(t1)	! block 38
	slli	t3, s2, 2	! block 38
	add	t1, t1, t3	! block 38
	lw	t1, 0(t1)	! block 38
	bne	t1, t2, beq_else.21831	
	li	t1, 1	! block 40
	jal	zero, beq_cont.21832	
beq_else.21831:
	li	t1, 0	! block 41
beq_cont.21832:
	jal	zero, beq_cont.21830	
beq_else.21829:
	li	t1, 0	! block 39
beq_cont.21830:
	jal	zero, beq_cont.21828	
beq_else.21827:
	li	t1, 0	! block 37
beq_cont.21828:
	jal	zero, beq_cont.21826	
beq_else.21825:
	li	t1, 0	! block 35
beq_cont.21826:
	bne	t1, zero, beq_else.21833	
	lw	t6, -32(sp)	! block 46
	mv	t1, s2	! block 46
	lw	s0, -12(sp)	! block 46
	lw	s1, -8(sp)	! block 46
	lw	s2, -4(sp)	! block 46
	lw	tmp, 0(t6)	! block 46
	jalr	zero, tmp, 0	! block 46
beq_else.21833:
	lw	t0, 12(t0)	! block 47
	slli	t1, s2, 2	! block 47
	add	t0, t0, t1	! block 47
	lw	t0, 0(t0)	! block 47
	bne	t0, zero, beq_else.21834	
	jal	zero, beq_cont.21835	
beq_else.21834:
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
beq_cont.21835:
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
bge_else.21824:
	lw	s0, -12(sp)	! block 33
	lw	s1, -8(sp)	! block 33
	lw	s2, -4(sp)	! block 33
	ret
bge_else.21823:
	lw	s0, -12(sp)	! block 31
	lw	s1, -8(sp)	! block 31
	lw	s2, -4(sp)	! block 31
	ret
bge_else.21807:
	lw	s0, -12(sp)	! block 5
	lw	s1, -8(sp)	! block 5
	lw	s2, -4(sp)	! block 5
	ret
bge_else.21806:
	lw	s0, -12(sp)	! block 3
	lw	s1, -8(sp)	! block 3
	lw	s2, -4(sp)	! block 3
	ret
write_rgb.2925:
	sw	s2, -4(sp)	! block 1
	lw	s2, 4(t6)	! block 1
	li	t1, 3	! block 1
	bne	t0, t1, beq_else.21836	
	flw	f0, 0(s2)	! block 2
	ftoi	t0, f0	! block 2
	li	t1, 255	! block 2
	blt	t1, t0, bge_else.21837	
	blt	t0, zero, bge_else.21839	
	jal	zero, bge_cont.21840	
bge_else.21839:
	li	t0, 0	! block 7
bge_cont.21840:
	jal	zero, bge_cont.21838	
bge_else.21837:
	li	t0, 255	! block 5
bge_cont.21838:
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
	blt	t1, t0, bge_else.21841	
	blt	t0, zero, bge_else.21843	
	jal	zero, bge_cont.21844	
bge_else.21843:
	li	t0, 0	! block 13
bge_cont.21844:
	jal	zero, bge_cont.21842	
bge_else.21841:
	li	t0, 255	! block 11
bge_cont.21842:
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
	blt	t1, t0, bge_else.21845	
	blt	t0, zero, bge_else.21847	
	jal	zero, bge_cont.21848	
bge_else.21847:
	li	t0, 0	! block 19
bge_cont.21848:
	jal	zero, bge_cont.21846	
bge_else.21845:
	li	t0, 255	! block 17
bge_cont.21846:
	subi	sp, sp, 8	! block 21
	sw	ra, 0(sp)	! block 21
	jal	ra, print_int.2506	! block 21
	lw	ra, 0(sp)	! block 21
	addi	sp, sp, 8	! block 21
	li	t0, 10	! block 21
	print_char	t0	! block 21
	lw	s2, -4(sp)	! block 21
	ret
beq_else.21836:
	flw	f0, 0(s2)	! block 3
	ftoi	t0, f0	! block 3
	li	t1, 255	! block 3
	blt	t1, t0, bge_else.21849	
	blt	t0, zero, bge_else.21851	
	jal	zero, bge_cont.21852	
bge_else.21851:
	li	t0, 0	! block 25
bge_cont.21852:
	jal	zero, bge_cont.21850	
bge_else.21849:
	li	t0, 255	! block 23
bge_cont.21850:
	print_char	t0	! block 27
	flw	f0, 4(s2)	! block 27
	ftoi	t0, f0	! block 27
	li	t1, 255	! block 27
	blt	t1, t0, bge_else.21853	
	blt	t0, zero, bge_else.21855	
	jal	zero, bge_cont.21856	
bge_else.21855:
	li	t0, 0	! block 31
bge_cont.21856:
	jal	zero, bge_cont.21854	
bge_else.21853:
	li	t0, 255	! block 29
bge_cont.21854:
	print_char	t0	! block 33
	flw	f0, 8(s2)	! block 33
	ftoi	t0, f0	! block 33
	li	t1, 255	! block 33
	blt	t1, t0, bge_else.21857	
	blt	t0, zero, bge_else.21859	
	jal	zero, bge_cont.21860	
bge_else.21859:
	li	t0, 0	! block 37
bge_cont.21860:
	jal	zero, bge_cont.21858	
bge_else.21857:
	li	t0, 255	! block 35
bge_cont.21858:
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
	blt	t1, t0, bge_else.21861	
	lw	t1, 8(s0)	! block 2
	lw	t0, -16(sp)	! block 2
	slli	t0, t0, 2	! block 2
	add	t0, t1, t0	! block 2
	lw	t0, 0(t0)	! block 2
	blt	t0, zero, bge_else.21862	
	lw	t1, 12(s0)	! block 4
	lw	t0, -16(sp)	! block 4
	slli	t0, t0, 2	! block 4
	add	t0, t1, t0	! block 4
	lw	t0, 0(t0)	! block 4
	bne	t0, zero, beq_else.21863	
	jal	zero, beq_cont.21864	
beq_else.21863:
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
beq_cont.21864:
	lw	t0, -16(sp)	! block 8
	addi	t0, t0, 1	! block 8
	sw	t0, -56(sp)	! block 8
	li	t1, 4	! block 8
	lw	t0, -56(sp)	! block 8
	blt	t1, t0, bge_else.21865	
	lw	t1, 8(s0)	! block 9
	lw	t0, -56(sp)	! block 9
	slli	t0, t0, 2	! block 9
	add	t0, t1, t0	! block 9
	lw	t0, 0(t0)	! block 9
	blt	t0, zero, bge_else.21866	
	lw	t1, 12(s0)	! block 11
	lw	t0, -56(sp)	! block 11
	slli	t0, t0, 2	! block 11
	add	t0, t1, t0	! block 11
	lw	t0, 0(t0)	! block 11
	bne	t0, zero, beq_else.21867	
	jal	zero, beq_cont.21868	
beq_else.21867:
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
	bne	t0, zero, beq_else.21869	
	lw	t0, -60(sp)	! block 15
	lw	t0, 472(t0)	! block 15
	la	tmp, l.15476	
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
	jal	zero, beq_cont.21870	
beq_else.21869:
	lw	t0, -60(sp)	! block 16
	lw	t0, 476(t0)	! block 16
	la	tmp, l.15454	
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
beq_cont.21870:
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
beq_cont.21868:
	lw	t0, -56(sp)	! block 18
	addi	t1, t0, 1	! block 18
	mv	t6, s1	! block 18
	mv	t0, s0	! block 18
	lw	s0, -12(sp)	! block 18
	lw	s1, -8(sp)	! block 18
	lw	s2, -4(sp)	! block 18
	lw	tmp, 0(t6)	! block 18
	jalr	zero, tmp, 0	! block 18
bge_else.21866:
	lw	s0, -12(sp)	! block 12
	lw	s1, -8(sp)	! block 12
	lw	s2, -4(sp)	! block 12
	ret
bge_else.21865:
	lw	s0, -12(sp)	! block 10
	lw	s1, -8(sp)	! block 10
	lw	s2, -4(sp)	! block 10
	ret
bge_else.21862:
	lw	s0, -12(sp)	! block 5
	lw	s1, -8(sp)	! block 5
	lw	s2, -4(sp)	! block 5
	ret
bge_else.21861:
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
	lw	t1, 40(s0)	! block 1
	lw	t2, 36(s0)	! block 1
	lw	s1, 32(s0)	! block 1
	lw	t0, 28(s0)	! block 1
	sw	t0, -60(sp)	! block 1
	lw	t0, 24(s0)	! block 1
	sw	t0, -64(sp)	! block 1
	lw	t0, 20(s0)	! block 1
	sw	t0, -68(sp)	! block 1
	lw	t0, 16(s0)	! block 1
	sw	t0, -72(sp)	! block 1
	lw	t0, 12(s0)	! block 1
	lw	t3, 8(s0)	! block 1
	sw	t3, -76(sp)	! block 1
	lw	t3, 4(s0)	! block 1
	sw	t3, -80(sp)	! block 1
	blt	s2, zero, bge_else.21871	
	flw	f0, 0(t2)	! block 2
	lw	t0, 0(t0)	! block 2
	sub	t0, s2, t0	! block 2
	itof	f1, t0	! block 2
	fmul	f1, f0, f1	! block 2
	flw	f0, 0(t1)	! block 2
	fmul	f0, f0, f1	! block 2
	fadd	f0, f0, f15	! block 2
	lw	t0, -60(sp)	! block 2
	fsw	f0, 0(t0)	! block 2
	flw	f0, 4(t1)	! block 2
	fmul	f0, f0, f1	! block 2
	fadd	f0, f0, f14	! block 2
	lw	t0, -60(sp)	! block 2
	fsw	f0, 4(t0)	! block 2
	flw	f0, 8(t1)	! block 2
	fmul	f0, f0, f1	! block 2
	fadd	f0, f0, f13	! block 2
	lw	t0, -60(sp)	! block 2
	fsw	f0, 8(t0)	! block 2
	lw	t0, -60(sp)	! block 2
	mv	t1, zero	! block 2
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
	la	tmp, l.14373	
	flw	f0, 0(tmp)	! block 2
	slli	t1, s2, 2	! block 2
	lw	t0, -32(sp)	! block 2
	add	t0, t0, t1	! block 2
	lw	t2, 0(t0)	! block 2
	la	tmp, l.14330	
	flw	f1, 0(tmp)	! block 2
	lw	t6, -40(sp)	! block 2
	mv	t0, zero	! block 2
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
	lw	t0, 8(s1)	! block 2
	lw	t0, 0(t0)	! block 2
	blt	t0, zero, bge_else.21872	
	lw	t0, 12(s1)	! block 4
	lw	t0, 0(t0)	! block 4
	bne	t0, zero, beq_else.21874	
	jal	zero, beq_cont.21875	
beq_else.21874:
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
	bne	t0, zero, beq_else.21876	
	lw	t0, -84(sp)	! block 8
	lw	t0, 472(t0)	! block 8
	la	tmp, l.15476	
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
	jal	zero, beq_cont.21877	
beq_else.21876:
	lw	t0, -84(sp)	! block 9
	lw	t0, 476(t0)	! block 9
	la	tmp, l.15454	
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
beq_cont.21877:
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
beq_cont.21875:
	li	t1, 1	! block 11
	lw	t6, -64(sp)	! block 11
	mv	t0, s1	! block 11
	subi	sp, sp, 96	! block 11
	sw	ra, 0(sp)	! block 11
	lw	tmp, 0(t6)	! block 11
	jalr	ra, tmp, 0	! block 11
	lw	ra, 0(sp)	! block 11
	addi	sp, sp, 96	! block 11
	jal	zero, bge_cont.21873	
bge_else.21872:
bge_cont.21873:
	subi	t1, s2, 1	! block 12
	lw	t0, -28(sp)	! block 12
	addi	t2, t0, 1	! block 12
	li	t0, 5	! block 12
	blt	t2, t0, bge_else.21878	
	subi	t2, t2, 5	! block 13
	jal	zero, bge_cont.21879	
bge_else.21878:
bge_cont.21879:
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
bge_else.21871:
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
	blt	s1, t0, bge_else.21880	
	lw	s0, -12(sp)	! block 2
	lw	s1, -8(sp)	! block 2
	lw	s2, -4(sp)	! block 2
	ret
bge_else.21880:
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
	blt	t0, t2, bge_else.21881	
	li	t0, 0	! block 4
	jal	zero, bge_cont.21882	
bge_else.21881:
	lw	t0, -28(sp)	! block 5
	blt	zero, t0, bge_else.21883	
	li	t0, 0	! block 6
	jal	zero, bge_cont.21884	
bge_else.21883:
	lw	t0, -44(sp)	! block 7
	lw	t0, 0(t0)	! block 7
	addi	t2, s1, 1	! block 7
	blt	t2, t0, bge_else.21885	
	li	t0, 0	! block 8
	jal	zero, bge_cont.21886	
bge_else.21885:
	blt	zero, s1, bge_else.21887	
	li	t0, 0	! block 10
	jal	zero, bge_cont.21888	
bge_else.21887:
	li	t0, 1	! block 11
bge_cont.21888:
bge_cont.21886:
bge_cont.21884:
bge_cont.21882:
	bne	t0, zero, beq_else.21889	
	slli	t0, s1, 2	! block 16
	add	t0, s0, t0	! block 16
	lw	t0, 0(t0)	! block 16
	sw	t0, -52(sp)	! block 16
	lw	t0, -52(sp)	! block 16
	lw	t0, 8(t0)	! block 16
	lw	t0, 0(t0)	! block 16
	blt	t0, zero, bge_else.21891	
	lw	t0, -52(sp)	! block 18
	lw	t0, 12(t0)	! block 18
	lw	t0, 0(t0)	! block 18
	bne	t0, zero, beq_else.21893	
	jal	zero, beq_cont.21894	
beq_else.21893:
	lw	t0, -52(sp)	! block 21
	mv	t1, zero	! block 21
	subi	sp, sp, 56	! block 21
	sw	ra, 0(sp)	! block 21
	lw	tmp, 0(t6)	! block 21
	jalr	ra, tmp, 0	! block 21
	lw	ra, 0(sp)	! block 21
	addi	sp, sp, 56	! block 21
beq_cont.21894:
	li	t1, 1	! block 22
	lw	t6, -48(sp)	! block 22
	lw	t0, -52(sp)	! block 22
	subi	sp, sp, 56	! block 22
	sw	ra, 0(sp)	! block 22
	lw	tmp, 0(t6)	! block 22
	jalr	ra, tmp, 0	! block 22
	lw	ra, 0(sp)	! block 22
	addi	sp, sp, 56	! block 22
	jal	zero, bge_cont.21892	
bge_else.21891:
bge_cont.21892:
	jal	zero, beq_cont.21890	
beq_else.21889:
	slli	t0, s1, 2	! block 17
	add	t0, s0, t0	! block 17
	lw	t0, 0(t0)	! block 17
	lw	t2, 8(t0)	! block 17
	lw	t2, 0(t2)	! block 17
	blt	t2, zero, bge_else.21895	
	lw	t2, 8(t0)	! block 24
	lw	t3, 0(t2)	! block 24
	slli	t4, s1, 2	! block 24
	lw	t2, -24(sp)	! block 24
	add	t2, t2, t4	! block 24
	lw	t2, 0(t2)	! block 24
	lw	t2, 8(t2)	! block 24
	lw	t2, 0(t2)	! block 24
	bne	t2, t3, beq_else.21897	
	slli	t4, s1, 2	! block 26
	lw	t2, -20(sp)	! block 26
	add	t2, t2, t4	! block 26
	lw	t2, 0(t2)	! block 26
	lw	t2, 8(t2)	! block 26
	lw	t2, 0(t2)	! block 26
	bne	t2, t3, beq_else.21899	
	subi	t2, s1, 1	! block 28
	slli	t2, t2, 2	! block 28
	add	t2, s0, t2	! block 28
	lw	t2, 0(t2)	! block 28
	lw	t2, 8(t2)	! block 28
	lw	t2, 0(t2)	! block 28
	bne	t2, t3, beq_else.21901	
	addi	t2, s1, 1	! block 30
	slli	t2, t2, 2	! block 30
	add	t2, s0, t2	! block 30
	lw	t2, 0(t2)	! block 30
	lw	t2, 8(t2)	! block 30
	lw	t2, 0(t2)	! block 30
	bne	t2, t3, beq_else.21903	
	li	t2, 1	! block 32
	jal	zero, beq_cont.21904	
beq_else.21903:
	li	t2, 0	! block 33
beq_cont.21904:
	jal	zero, beq_cont.21902	
beq_else.21901:
	li	t2, 0	! block 31
beq_cont.21902:
	jal	zero, beq_cont.21900	
beq_else.21899:
	li	t2, 0	! block 29
beq_cont.21900:
	jal	zero, beq_cont.21898	
beq_else.21897:
	li	t2, 0	! block 27
beq_cont.21898:
	bne	t2, zero, beq_else.21905	
	lw	t6, -48(sp)	! block 38
	mv	t1, zero	! block 38
	subi	sp, sp, 56	! block 38
	sw	ra, 0(sp)	! block 38
	lw	tmp, 0(t6)	! block 38
	jalr	ra, tmp, 0	! block 38
	lw	ra, 0(sp)	! block 38
	addi	sp, sp, 56	! block 38
	jal	zero, beq_cont.21906	
beq_else.21905:
	lw	t0, 12(t0)	! block 39
	lw	t0, 0(t0)	! block 39
	bne	t0, zero, beq_else.21907	
	jal	zero, beq_cont.21908	
beq_else.21907:
	mv	t6, t1	! block 41
	mv	t0, s1	! block 41
	lw	t1, -24(sp)	! block 41
	mv	t2, s0	! block 41
	lw	t3, -20(sp)	! block 41
	mv	t4, zero	! block 41
	subi	sp, sp, 56	! block 41
	sw	ra, 0(sp)	! block 41
	lw	tmp, 0(t6)	! block 41
	jalr	ra, tmp, 0	! block 41
	lw	ra, 0(sp)	! block 41
	addi	sp, sp, 56	! block 41
beq_cont.21908:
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
beq_cont.21906:
	jal	zero, bge_cont.21896	
bge_else.21895:
bge_cont.21896:
beq_cont.21890:
	li	t1, 3	! block 45
	lw	t0, -16(sp)	! block 45
	bne	t0, t1, beq_else.21909	
	flw	f0, 0(s2)	! block 46
	ftoi	t0, f0	! block 46
	li	t1, 255	! block 46
	blt	t1, t0, bge_else.21911	
	blt	t0, zero, bge_else.21913	
	jal	zero, bge_cont.21914	
bge_else.21913:
	li	t0, 0	! block 51
bge_cont.21914:
	jal	zero, bge_cont.21912	
bge_else.21911:
	li	t0, 255	! block 49
bge_cont.21912:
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
	blt	t1, t0, bge_else.21915	
	blt	t0, zero, bge_else.21917	
	jal	zero, bge_cont.21918	
bge_else.21917:
	li	t0, 0	! block 57
bge_cont.21918:
	jal	zero, bge_cont.21916	
bge_else.21915:
	li	t0, 255	! block 55
bge_cont.21916:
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
	blt	t1, t0, bge_else.21919	
	blt	t0, zero, bge_else.21921	
	jal	zero, bge_cont.21922	
bge_else.21921:
	li	t0, 0	! block 63
bge_cont.21922:
	jal	zero, bge_cont.21920	
bge_else.21919:
	li	t0, 255	! block 61
bge_cont.21920:
	subi	sp, sp, 56	! block 65
	sw	ra, 0(sp)	! block 65
	jal	ra, print_int.2506	! block 65
	lw	ra, 0(sp)	! block 65
	addi	sp, sp, 56	! block 65
	li	t0, 10	! block 65
	print_char	t0	! block 65
	jal	zero, beq_cont.21910	
beq_else.21909:
	flw	f0, 0(s2)	! block 47
	ftoi	t0, f0	! block 47
	li	t1, 255	! block 47
	blt	t1, t0, bge_else.21923	
	blt	t0, zero, bge_else.21925	
	jal	zero, bge_cont.21926	
bge_else.21925:
	li	t0, 0	! block 69
bge_cont.21926:
	jal	zero, bge_cont.21924	
bge_else.21923:
	li	t0, 255	! block 67
bge_cont.21924:
	print_char	t0	! block 71
	flw	f0, 4(s2)	! block 71
	ftoi	t0, f0	! block 71
	li	t1, 255	! block 71
	blt	t1, t0, bge_else.21927	
	blt	t0, zero, bge_else.21929	
	jal	zero, bge_cont.21930	
bge_else.21929:
	li	t0, 0	! block 75
bge_cont.21930:
	jal	zero, bge_cont.21928	
bge_else.21927:
	li	t0, 255	! block 73
bge_cont.21928:
	print_char	t0	! block 77
	flw	f0, 8(s2)	! block 77
	ftoi	t0, f0	! block 77
	li	t1, 255	! block 77
	blt	t1, t0, bge_else.21931	
	blt	t0, zero, bge_else.21933	
	jal	zero, bge_cont.21934	
bge_else.21933:
	li	t0, 0	! block 81
bge_cont.21934:
	jal	zero, bge_cont.21932	
bge_else.21931:
	li	t0, 255	! block 79
bge_cont.21932:
	print_char	t0	! block 83
beq_cont.21910:
	addi	s1, s1, 1	! block 84
	lw	t0, -44(sp)	! block 84
	lw	t0, 0(t0)	! block 84
	blt	s1, t0, bge_else.21935	
	lw	s0, -12(sp)	! block 85
	lw	s1, -8(sp)	! block 85
	lw	s2, -4(sp)	! block 85
	ret
bge_else.21935:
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
	blt	t0, t1, bge_else.21936	
	li	t0, 0	! block 87
	jal	zero, bge_cont.21937	
bge_else.21936:
	lw	t0, -28(sp)	! block 88
	blt	zero, t0, bge_else.21938	
	li	t0, 0	! block 89
	jal	zero, bge_cont.21939	
bge_else.21938:
	lw	t0, -44(sp)	! block 90
	lw	t0, 0(t0)	! block 90
	addi	t1, s1, 1	! block 90
	blt	t1, t0, bge_else.21940	
	li	t0, 0	! block 91
	jal	zero, bge_cont.21941	
bge_else.21940:
	blt	zero, s1, bge_else.21942	
	li	t0, 0	! block 93
	jal	zero, bge_cont.21943	
bge_else.21942:
	li	t0, 1	! block 94
bge_cont.21943:
bge_cont.21941:
bge_cont.21939:
bge_cont.21937:
	bne	t0, zero, beq_else.21944	
	slli	t0, s1, 2	! block 99
	add	t0, s0, t0	! block 99
	lw	t0, 0(t0)	! block 99
	lw	t6, -48(sp)	! block 99
	mv	t1, zero	! block 99
	subi	sp, sp, 56	! block 99
	sw	ra, 0(sp)	! block 99
	lw	tmp, 0(t6)	! block 99
	jalr	ra, tmp, 0	! block 99
	lw	ra, 0(sp)	! block 99
	addi	sp, sp, 56	! block 99
	jal	zero, beq_cont.21945	
beq_else.21944:
	lw	t6, -40(sp)	! block 100
	mv	t0, s1	! block 100
	lw	t1, -28(sp)	! block 100
	lw	t2, -24(sp)	! block 100
	mv	t3, s0	! block 100
	lw	t4, -20(sp)	! block 100
	mv	t5, zero	! block 100
	subi	sp, sp, 56	! block 100
	sw	ra, 0(sp)	! block 100
	lw	tmp, 0(t6)	! block 100
	jalr	ra, tmp, 0	! block 100
	lw	ra, 0(sp)	! block 100
	addi	sp, sp, 56	! block 100
beq_cont.21945:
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
	blt	s1, t0, bge_else.21946	
	lw	s0, -12(sp)	! block 2
	lw	s1, -8(sp)	! block 2
	lw	s2, -4(sp)	! block 2
	ret
bge_else.21946:
	subi	t0, t0, 1	! block 3
	blt	s1, t0, bge_else.21947	
	jal	zero, bge_cont.21948	
bge_else.21947:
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
bge_cont.21948:
	lw	t0, 0(s2)	! block 6
	blt	zero, t0, bge_else.21949	
	jal	zero, bge_cont.21950	
bge_else.21949:
	lw	t0, -28(sp)	! block 8
	lw	t0, 0(t0)	! block 8
	lw	t1, 0(t0)	! block 8
	flw	f0, 0(t1)	! block 8
	lw	t0, -60(sp)	! block 8
	fsw	f0, 0(t0)	! block 8
	flw	f0, 4(t1)	! block 8
	lw	t0, -60(sp)	! block 8
	fsw	f0, 4(t0)	! block 8
	flw	f0, 8(t1)	! block 8
	lw	t0, -60(sp)	! block 8
	fsw	f0, 8(t0)	! block 8
	li	t0, 1	! block 8
	lw	t1, 4(s2)	! block 8
	addi	t2, s1, 1	! block 8
	blt	t2, t1, bge_else.21951	
	li	t0, 0	! block 9
	jal	zero, bge_cont.21952	
bge_else.21951:
	blt	zero, s1, bge_else.21953	
	li	t0, 0	! block 11
	jal	zero, bge_cont.21954	
bge_else.21953:
	lw	t1, 0(s2)	! block 12
	blt	t0, t1, bge_else.21955	
	li	t0, 0	! block 13
	jal	zero, bge_cont.21956	
bge_else.21955:
	li	t0, 0	! block 14
bge_cont.21956:
bge_cont.21954:
bge_cont.21952:
	bne	t0, zero, beq_else.21957	
	lw	t0, -28(sp)	! block 18
	lw	t0, 0(t0)	! block 18
	lw	t6, -72(sp)	! block 18
	mv	t1, zero	! block 18
	subi	sp, sp, 80	! block 18
	sw	ra, 0(sp)	! block 18
	lw	tmp, 0(t6)	! block 18
	jalr	ra, tmp, 0	! block 18
	lw	ra, 0(sp)	! block 18
	addi	sp, sp, 80	! block 18
	jal	zero, beq_cont.21958	
beq_else.21957:
	lw	t6, -40(sp)	! block 19
	mv	t0, zero	! block 19
	mv	t1, s1	! block 19
	lw	t2, -32(sp)	! block 19
	lw	t3, -28(sp)	! block 19
	lw	t4, -24(sp)	! block 19
	mv	t5, zero	! block 19
	subi	sp, sp, 80	! block 19
	sw	ra, 0(sp)	! block 19
	lw	tmp, 0(t6)	! block 19
	jalr	ra, tmp, 0	! block 19
	lw	ra, 0(sp)	! block 19
	addi	sp, sp, 80	! block 19
beq_cont.21958:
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
bge_cont.21950:
	addi	s1, s1, 1	! block 21
	lw	t0, -20(sp)	! block 21
	addi	t1, t0, 2	! block 21
	li	t0, 5	! block 21
	blt	t1, t0, bge_else.21959	
	subi	t0, t1, 5	! block 22
	sw	t0, -76(sp)	! block 22
	jal	zero, bge_cont.21960	
bge_else.21959:
	sw	t1, -76(sp)	! block 23
bge_cont.21960:
	lw	t0, 4(s2)	! block 24
	blt	s1, t0, bge_else.21961	
	lw	s0, -12(sp)	! block 25
	lw	s1, -8(sp)	! block 25
	lw	s2, -4(sp)	! block 25
	ret
bge_else.21961:
	subi	t0, t0, 1	! block 26
	blt	s1, t0, bge_else.21962	
	jal	zero, bge_cont.21963	
bge_else.21962:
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
bge_cont.21963:
	lw	t6, -52(sp)	! block 29
	mv	t0, zero	! block 29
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
	blt	t4, t1, bge_else.21964	
	subi	t4, t4, 5	! block 30
	jal	zero, bge_cont.21965	
bge_else.21964:
bge_cont.21965:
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
	lw	t0, -16(sp)	! block 1
	blt	t0, zero, bge_else.21966	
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
	mv	t1, zero	! block 2
	subi	sp, sp, 32	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, min_caml_create_array	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 32	! block 2
	sw	t0, -28(sp)	! block 2
	li	t0, 5	! block 2
	mv	t1, zero	! block 2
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
	mv	t1, zero	! block 2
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
	lw	t0, -44(sp)	! block 2
	blt	t0, zero, bge_else.21967	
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
	mv	t1, zero	! block 4
	subi	sp, sp, 56	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, min_caml_create_array	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 56	! block 4
	sw	t0, -52(sp)	! block 4
	li	t0, 5	! block 4
	mv	t1, zero	! block 4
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
	mv	t1, zero	! block 4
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
bge_else.21967:
	lw	t0, -20(sp)	! block 5
	lw	s0, -12(sp)	! block 5
	lw	s1, -8(sp)	! block 5
	lw	s2, -4(sp)	! block 5
	ret
bge_else.21966:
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
	blt	s1, t0, bge_else.21968	
	fsqr	f2, f0	! block 2
	fsqr	f3, f1	! block 2
	fadd	f2, f2, f3	! block 2
	la	tmp, l.14373	
	flw	f3, 0(tmp)	! block 2
	fadd	f2, f2, f3	! block 2
	fsqrt	f2, f2	! block 2
	finv	f3, f2	! block 2
	fmul	f3, f0, f3	! block 2
	finv	f0, f2	! block 2
	fmul	f4, f1, f0	! block 2
	la	tmp, l.14373	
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
bge_else.21968:
	fmul	f0, f1, f1	! block 3
	la	tmp, l.15394	
	flw	f1, 0(tmp)	! block 3
	fadd	f0, f0, f1	! block 3
	fsqrt	f12, f0	! block 3
	la	tmp, l.14373	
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
	bne	t0, zero, beq_else.21969	
	fsub	f0, f0, f14	! block 4
	la	tmp, l.14372	
	flw	f1, 0(tmp)	! block 4
	fless	t0, f0, f1	! block 4
	bne	t0, zero, beq_else.21971	
	fsub	f0, f14, f0	! block 6
	subi	sp, sp, 48	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 48	! block 6
	jal	zero, beq_cont.21972	
beq_else.21971:
	subi	sp, sp, 48	! block 7
	sw	ra, 0(sp)	! block 7
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 48	! block 7
beq_cont.21972:
	fneg	f11, f0	! block 8
	jal	zero, beq_cont.21970	
beq_else.21969:
	la	tmp, l.14372	
	flw	f1, 0(tmp)	! block 5
	fless	t0, f0, f1	! block 5
	bne	t0, zero, beq_else.21973	
	fsub	f0, f14, f0	! block 9
	subi	sp, sp, 48	! block 9
	sw	ra, 0(sp)	! block 9
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 48	! block 9
	fmv	f11, f0	! block 9
	jal	zero, beq_cont.21974	
beq_else.21973:
	subi	sp, sp, 48	! block 10
	sw	ra, 0(sp)	! block 10
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 10
	lw	ra, 0(sp)	! block 10
	addi	sp, sp, 48	! block 10
	fmv	f11, f0	! block 10
beq_cont.21974:
beq_cont.21970:
	fmv	f0, f13	! block 12
	subi	sp, sp, 48	! block 12
	sw	ra, 0(sp)	! block 12
	jal	ra, normalize.2484	! block 12
	lw	ra, 0(sp)	! block 12
	addi	sp, sp, 48	! block 12
	fless	t0, f0, f14	! block 12
	bne	t0, zero, beq_else.21975	
	fsub	f0, f0, f14	! block 13
	la	tmp, l.14372	
	flw	f1, 0(tmp)	! block 13
	fless	t0, f0, f1	! block 13
	bne	t0, zero, beq_else.21977	
	fsub	f0, f14, f0	! block 15
	subi	sp, sp, 48	! block 15
	sw	ra, 0(sp)	! block 15
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 48	! block 15
	fneg	f0, f0	! block 15
	jal	zero, beq_cont.21978	
beq_else.21977:
	subi	sp, sp, 48	! block 16
	sw	ra, 0(sp)	! block 16
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 16
	lw	ra, 0(sp)	! block 16
	addi	sp, sp, 48	! block 16
beq_cont.21978:
	fneg	f0, f0	! block 17
	jal	zero, beq_cont.21976	
beq_else.21975:
	la	tmp, l.14372	
	flw	f1, 0(tmp)	! block 14
	fless	t0, f0, f1	! block 14
	bne	t0, zero, beq_else.21979	
	fsub	f0, f14, f0	! block 18
	subi	sp, sp, 48	! block 18
	sw	ra, 0(sp)	! block 18
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 18
	lw	ra, 0(sp)	! block 18
	addi	sp, sp, 48	! block 18
	fneg	f0, f0	! block 18
	jal	zero, beq_cont.21980	
beq_else.21979:
	subi	sp, sp, 48	! block 19
	sw	ra, 0(sp)	! block 19
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 19
	lw	ra, 0(sp)	! block 19
	addi	sp, sp, 48	! block 19
beq_cont.21980:
beq_cont.21976:
	finv	f0, f0	! block 21
	fmul	f0, f11, f0	! block 21
	fmul	f11, f12, f0	! block 21
	addi	s1, s1, 1	! block 21
	fmul	f0, f11, f11	! block 21
	la	tmp, l.15394	
	flw	f1, 0(tmp)	! block 21
	fadd	f0, f0, f1	! block 21
	fsqrt	f13, f0	! block 21
	la	tmp, l.14373	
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
	bne	t0, zero, beq_else.21981	
	fsub	f0, f0, f14	! block 22
	la	tmp, l.14372	
	flw	f1, 0(tmp)	! block 22
	fless	t0, f0, f1	! block 22
	bne	t0, zero, beq_else.21983	
	fsub	f0, f14, f0	! block 24
	subi	sp, sp, 48	! block 24
	sw	ra, 0(sp)	! block 24
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 24
	lw	ra, 0(sp)	! block 24
	addi	sp, sp, 48	! block 24
	jal	zero, beq_cont.21984	
beq_else.21983:
	subi	sp, sp, 48	! block 25
	sw	ra, 0(sp)	! block 25
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 25
	lw	ra, 0(sp)	! block 25
	addi	sp, sp, 48	! block 25
beq_cont.21984:
	fneg	f12, f0	! block 26
	jal	zero, beq_cont.21982	
beq_else.21981:
	la	tmp, l.14372	
	flw	f1, 0(tmp)	! block 23
	fless	t0, f0, f1	! block 23
	bne	t0, zero, beq_else.21985	
	fsub	f0, f14, f0	! block 27
	subi	sp, sp, 48	! block 27
	sw	ra, 0(sp)	! block 27
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 27
	lw	ra, 0(sp)	! block 27
	addi	sp, sp, 48	! block 27
	fmv	f12, f0	! block 27
	jal	zero, beq_cont.21986	
beq_else.21985:
	subi	sp, sp, 48	! block 28
	sw	ra, 0(sp)	! block 28
	jal	ra, sin_reduce_to_pi_quarter.2486	! block 28
	lw	ra, 0(sp)	! block 28
	addi	sp, sp, 48	! block 28
	fmv	f12, f0	! block 28
beq_cont.21986:
beq_cont.21982:
	fmv	f0, f15	! block 30
	subi	sp, sp, 48	! block 30
	sw	ra, 0(sp)	! block 30
	jal	ra, normalize.2484	! block 30
	lw	ra, 0(sp)	! block 30
	addi	sp, sp, 48	! block 30
	fless	t0, f0, f14	! block 30
	bne	t0, zero, beq_else.21987	
	fsub	f0, f0, f14	! block 31
	la	tmp, l.14372	
	flw	f1, 0(tmp)	! block 31
	fless	t0, f0, f1	! block 31
	bne	t0, zero, beq_else.21989	
	fsub	f0, f14, f0	! block 33
	subi	sp, sp, 48	! block 33
	sw	ra, 0(sp)	! block 33
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 33
	lw	ra, 0(sp)	! block 33
	addi	sp, sp, 48	! block 33
	fneg	f0, f0	! block 33
	jal	zero, beq_cont.21990	
beq_else.21989:
	subi	sp, sp, 48	! block 34
	sw	ra, 0(sp)	! block 34
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 34
	lw	ra, 0(sp)	! block 34
	addi	sp, sp, 48	! block 34
beq_cont.21990:
	fneg	f0, f0	! block 35
	jal	zero, beq_cont.21988	
beq_else.21987:
	la	tmp, l.14372	
	flw	f1, 0(tmp)	! block 32
	fless	t0, f0, f1	! block 32
	bne	t0, zero, beq_else.21991	
	fsub	f0, f14, f0	! block 36
	subi	sp, sp, 48	! block 36
	sw	ra, 0(sp)	! block 36
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 36
	lw	ra, 0(sp)	! block 36
	addi	sp, sp, 48	! block 36
	fneg	f0, f0	! block 36
	jal	zero, beq_cont.21992	
beq_else.21991:
	subi	sp, sp, 48	! block 37
	sw	ra, 0(sp)	! block 37
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 37
	lw	ra, 0(sp)	! block 37
	addi	sp, sp, 48	! block 37
beq_cont.21992:
beq_cont.21988:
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
	blt	s2, zero, bge_else.21993	
	itof	f0, s2	! block 2
	la	tmp, l.16079	
	flw	f1, 0(tmp)	! block 2
	fmul	f0, f0, f1	! block 2
	la	tmp, l.16080	
	flw	f1, 0(tmp)	! block 2
	fsub	f2, f0, f1	! block 2
	la	tmp, l.14330	
	flw	f0, 0(tmp)	! block 2
	lw	t6, -24(sp)	! block 2
	mv	t0, zero	! block 2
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
	la	tmp, l.16079	
	flw	f1, 0(tmp)	! block 2
	fmul	f0, f0, f1	! block 2
	la	tmp, l.15394	
	flw	f1, 0(tmp)	! block 2
	fadd	f2, f0, f1	! block 2
	la	tmp, l.14330	
	flw	f0, 0(tmp)	! block 2
	addi	t2, s0, 2	! block 2
	lw	t6, -24(sp)	! block 2
	mv	t0, zero	! block 2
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
	blt	t1, t2, bge_else.21994	
	subi	t1, t1, 5	! block 4
	jal	zero, bge_cont.21995	
bge_else.21994:
bge_cont.21995:
	lw	t6, -20(sp)	! block 6
	mv	t2, s0	! block 6
	fmv	f0, f15	! block 6
	flw	f15, -4(sp)	! block 6
	lw	s0, -16(sp)	! block 6
	lw	s1, -12(sp)	! block 6
	lw	s2, -8(sp)	! block 6
	lw	tmp, 0(t6)	! block 6
	jalr	zero, tmp, 0	! block 6
bge_else.21993:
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
	blt	s2, zero, bge_else.21996	
	itof	f0, s2	! block 2
	la	tmp, l.16079	
	flw	f1, 0(tmp)	! block 2
	fmul	f0, f0, f1	! block 2
	la	tmp, l.16080	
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
	blt	s1, t0, bge_else.21997	
	subi	s1, s1, 5	! block 4
	jal	zero, bge_cont.21998	
bge_else.21997:
bge_cont.21998:
	lw	t0, -12(sp)	! block 6
	addi	t0, t0, 4	! block 6
	sw	t0, -24(sp)	! block 6
	blt	s2, zero, bge_else.21999	
	itof	f0, s2	! block 7
	la	tmp, l.16079	
	flw	f1, 0(tmp)	! block 7
	fmul	f0, f0, f1	! block 7
	la	tmp, l.16080	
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
	blt	t1, t2, bge_else.22000	
	subi	t1, t1, 5	! block 9
	jal	zero, bge_cont.22001	
bge_else.22000:
bge_cont.22001:
	lw	t2, -24(sp)	! block 11
	addi	t2, t2, 4	! block 11
	lw	t6, -16(sp)	! block 11
	lw	s1, -8(sp)	! block 11
	lw	s2, -4(sp)	! block 11
	lw	tmp, 0(t6)	! block 11
	jalr	zero, tmp, 0	! block 11
bge_else.21999:
	lw	s1, -8(sp)	! block 8
	lw	s2, -4(sp)	! block 8
	ret
bge_else.21996:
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
	lw	t0, -8(sp)	! block 1
	blt	t0, zero, bge_else.22002	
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
	lw	t0, -24(sp)	! block 2
	blt	t0, zero, bge_else.22003	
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
	lw	t0, -32(sp)	! block 4
	blt	t0, zero, bge_else.22004	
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
	lw	t0, -40(sp)	! block 6
	blt	t0, zero, bge_else.22005	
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
bge_else.22005:
	mv	s1, s2	! block 9
	lw	s2, -4(sp)	! block 9
	ret
bge_else.22004:
	mv	s1, s2	! block 7
	lw	s2, -4(sp)	! block 7
	ret
bge_else.22003:
	mv	s1, s2	! block 5
	lw	s2, -4(sp)	! block 5
	ret
bge_else.22002:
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
	blt	s0, zero, bge_else.22006	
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
	blt	s0, zero, bge_else.22007	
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
	blt	s2, zero, bge_else.22008	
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
	lw	t0, -28(sp)	! block 2
	blt	t0, zero, bge_else.22009	
	lw	t0, -28(sp)	! block 4
	slli	t0, t0, 2	! block 4
	add	t0, s1, t0	! block 4
	lw	t0, 0(t0)	! block 4
	sw	t0, -32(sp)	! block 4
	lw	t0, -20(sp)	! block 4
	lw	t0, 0(t0)	! block 4
	subi	s2, t0, 1	! block 4
	blt	s2, zero, bge_else.22010	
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
	bne	t3, t2, beq_else.22012	
	subi	sp, sp, 40	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, setup_rect_table.2762	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 40	! block 8
	slli	t2, s2, 2	! block 8
	lw	t1, -36(sp)	! block 8
	add	t1, t1, t2	! block 8
	sw	t0, 0(t1)	! block 8
	jal	zero, beq_cont.22013	
beq_else.22012:
	li	t2, 2	! block 9
	bne	t3, t2, beq_else.22014	
	subi	sp, sp, 40	! block 10
	sw	ra, 0(sp)	! block 10
	jal	ra, setup_surface_table.2765	! block 10
	lw	ra, 0(sp)	! block 10
	addi	sp, sp, 40	! block 10
	slli	t2, s2, 2	! block 10
	lw	t1, -36(sp)	! block 10
	add	t1, t1, t2	! block 10
	sw	t0, 0(t1)	! block 10
	jal	zero, beq_cont.22015	
beq_else.22014:
	subi	sp, sp, 40	! block 11
	sw	ra, 0(sp)	! block 11
	jal	ra, setup_second_table.2768	! block 11
	lw	ra, 0(sp)	! block 11
	addi	sp, sp, 40	! block 11
	slli	t2, s2, 2	! block 11
	lw	t1, -36(sp)	! block 11
	add	t1, t1, t2	! block 11
	sw	t0, 0(t1)	! block 11
beq_cont.22015:
beq_cont.22013:
	subi	t1, s2, 1	! block 13
	lw	t6, -24(sp)	! block 13
	lw	t0, -32(sp)	! block 13
	subi	sp, sp, 40	! block 13
	sw	ra, 0(sp)	! block 13
	lw	tmp, 0(t6)	! block 13
	jalr	ra, tmp, 0	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 40	! block 13
	jal	zero, bge_cont.22011	
bge_else.22010:
bge_cont.22011:
	lw	t0, -28(sp)	! block 14
	subi	s2, t0, 1	! block 14
	blt	s2, zero, bge_else.22016	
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
	lw	t0, -40(sp)	! block 15
	blt	t0, zero, bge_else.22017	
	lw	t0, -40(sp)	! block 17
	slli	t0, t0, 2	! block 17
	add	t0, s1, t0	! block 17
	lw	t0, 0(t0)	! block 17
	sw	t0, -44(sp)	! block 17
	lw	t0, -20(sp)	! block 17
	lw	t0, 0(t0)	! block 17
	subi	s2, t0, 1	! block 17
	blt	s2, zero, bge_else.22018	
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
	bne	t3, t2, beq_else.22020	
	subi	sp, sp, 56	! block 21
	sw	ra, 0(sp)	! block 21
	jal	ra, setup_rect_table.2762	! block 21
	lw	ra, 0(sp)	! block 21
	addi	sp, sp, 56	! block 21
	slli	t2, s2, 2	! block 21
	lw	t1, -48(sp)	! block 21
	add	t1, t1, t2	! block 21
	sw	t0, 0(t1)	! block 21
	jal	zero, beq_cont.22021	
beq_else.22020:
	li	t2, 2	! block 22
	bne	t3, t2, beq_else.22022	
	subi	sp, sp, 56	! block 23
	sw	ra, 0(sp)	! block 23
	jal	ra, setup_surface_table.2765	! block 23
	lw	ra, 0(sp)	! block 23
	addi	sp, sp, 56	! block 23
	slli	t2, s2, 2	! block 23
	lw	t1, -48(sp)	! block 23
	add	t1, t1, t2	! block 23
	sw	t0, 0(t1)	! block 23
	jal	zero, beq_cont.22023	
beq_else.22022:
	subi	sp, sp, 56	! block 24
	sw	ra, 0(sp)	! block 24
	jal	ra, setup_second_table.2768	! block 24
	lw	ra, 0(sp)	! block 24
	addi	sp, sp, 56	! block 24
	slli	t2, s2, 2	! block 24
	lw	t1, -48(sp)	! block 24
	add	t1, t1, t2	! block 24
	sw	t0, 0(t1)	! block 24
beq_cont.22023:
beq_cont.22021:
	subi	t1, s2, 1	! block 26
	lw	t6, -24(sp)	! block 26
	lw	t0, -44(sp)	! block 26
	subi	sp, sp, 56	! block 26
	sw	ra, 0(sp)	! block 26
	lw	tmp, 0(t6)	! block 26
	jalr	ra, tmp, 0	! block 26
	lw	ra, 0(sp)	! block 26
	addi	sp, sp, 56	! block 26
	jal	zero, bge_cont.22019	
bge_else.22018:
bge_cont.22019:
	lw	t0, -40(sp)	! block 27
	subi	t1, t0, 1	! block 27
	lw	t6, -12(sp)	! block 27
	mv	t0, s1	! block 27
	lw	s1, -8(sp)	! block 27
	lw	s2, -4(sp)	! block 27
	lw	tmp, 0(t6)	! block 27
	jalr	zero, tmp, 0	! block 27
bge_else.22017:
	lw	s1, -8(sp)	! block 18
	lw	s2, -4(sp)	! block 18
	ret
bge_else.22016:
	lw	s1, -8(sp)	! block 16
	lw	s2, -4(sp)	! block 16
	ret
bge_else.22009:
	lw	s1, -8(sp)	! block 5
	lw	s2, -4(sp)	! block 5
	ret
bge_else.22008:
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
	lw	t0, -16(sp)	! block 1
	blt	t0, zero, bge_else.22024	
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
	li	t2, 1	! block 2
	subi	s1, t0, 1	! block 2
	blt	s1, zero, bge_else.22025	
	slli	t1, s1, 2	! block 4
	lw	t0, -24(sp)	! block 4
	add	t0, t0, t1	! block 4
	lw	t1, 0(t0)	! block 4
	lw	s2, 4(s0)	! block 4
	lw	t0, 0(s0)	! block 4
	lw	t3, 4(t1)	! block 4
	bne	t3, t2, beq_else.22027	
	subi	sp, sp, 48	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, setup_rect_table.2762	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 48	! block 6
	slli	t1, s1, 2	! block 6
	add	t1, s2, t1	! block 6
	sw	t0, 0(t1)	! block 6
	jal	zero, beq_cont.22028	
beq_else.22027:
	li	t2, 2	! block 7
	bne	t3, t2, beq_else.22029	
	subi	sp, sp, 48	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, setup_surface_table.2765	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 48	! block 8
	slli	t1, s1, 2	! block 8
	add	t1, s2, t1	! block 8
	sw	t0, 0(t1)	! block 8
	jal	zero, beq_cont.22030	
beq_else.22029:
	subi	sp, sp, 48	! block 9
	sw	ra, 0(sp)	! block 9
	jal	ra, setup_second_table.2768	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 48	! block 9
	slli	t1, s1, 2	! block 9
	add	t1, s2, t1	! block 9
	sw	t0, 0(t1)	! block 9
beq_cont.22030:
beq_cont.22028:
	subi	t1, s1, 1	! block 11
	lw	t6, -32(sp)	! block 11
	mv	t0, s0	! block 11
	subi	sp, sp, 48	! block 11
	sw	ra, 0(sp)	! block 11
	lw	tmp, 0(t6)	! block 11
	jalr	ra, tmp, 0	! block 11
	lw	ra, 0(sp)	! block 11
	addi	sp, sp, 48	! block 11
	jal	zero, bge_cont.22026	
bge_else.22025:
bge_cont.22026:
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
	lw	t0, -28(sp)	! block 12
	lw	t0, 0(t0)	! block 12
	li	t2, 1	! block 12
	subi	s1, t0, 1	! block 12
	blt	s1, zero, bge_else.22031	
	slli	t1, s1, 2	! block 13
	lw	t0, -24(sp)	! block 13
	add	t0, t0, t1	! block 13
	lw	t1, 0(t0)	! block 13
	lw	s2, 4(s0)	! block 13
	lw	t0, 0(s0)	! block 13
	lw	t3, 4(t1)	! block 13
	bne	t3, t2, beq_else.22033	
	subi	sp, sp, 48	! block 15
	sw	ra, 0(sp)	! block 15
	jal	ra, setup_rect_table.2762	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 48	! block 15
	slli	t1, s1, 2	! block 15
	add	t1, s2, t1	! block 15
	sw	t0, 0(t1)	! block 15
	jal	zero, beq_cont.22034	
beq_else.22033:
	li	t2, 2	! block 16
	bne	t3, t2, beq_else.22035	
	subi	sp, sp, 48	! block 17
	sw	ra, 0(sp)	! block 17
	jal	ra, setup_surface_table.2765	! block 17
	lw	ra, 0(sp)	! block 17
	addi	sp, sp, 48	! block 17
	slli	t1, s1, 2	! block 17
	add	t1, s2, t1	! block 17
	sw	t0, 0(t1)	! block 17
	jal	zero, beq_cont.22036	
beq_else.22035:
	subi	sp, sp, 48	! block 18
	sw	ra, 0(sp)	! block 18
	jal	ra, setup_second_table.2768	! block 18
	lw	ra, 0(sp)	! block 18
	addi	sp, sp, 48	! block 18
	slli	t1, s1, 2	! block 18
	add	t1, s2, t1	! block 18
	sw	t0, 0(t1)	! block 18
beq_cont.22036:
beq_cont.22034:
	subi	t1, s1, 1	! block 20
	lw	t6, -32(sp)	! block 20
	mv	t0, s0	! block 20
	subi	sp, sp, 48	! block 20
	sw	ra, 0(sp)	! block 20
	lw	tmp, 0(t6)	! block 20
	jalr	ra, tmp, 0	! block 20
	lw	ra, 0(sp)	! block 20
	addi	sp, sp, 48	! block 20
	jal	zero, bge_cont.22032	
bge_else.22031:
bge_cont.22032:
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
	lw	t0, -48(sp)	! block 21
	blt	t0, zero, bge_else.22037	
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
	lw	t0, -28(sp)	! block 22
	lw	t0, 0(t0)	! block 22
	li	t2, 1	! block 22
	subi	s1, t0, 1	! block 22
	blt	s1, zero, bge_else.22038	
	slli	t1, s1, 2	! block 24
	lw	t0, -24(sp)	! block 24
	add	t0, t0, t1	! block 24
	lw	t1, 0(t0)	! block 24
	lw	s2, 4(s0)	! block 24
	lw	t0, 0(s0)	! block 24
	lw	t3, 4(t1)	! block 24
	bne	t3, t2, beq_else.22040	
	subi	sp, sp, 56	! block 26
	sw	ra, 0(sp)	! block 26
	jal	ra, setup_rect_table.2762	! block 26
	lw	ra, 0(sp)	! block 26
	addi	sp, sp, 56	! block 26
	slli	t1, s1, 2	! block 26
	add	t1, s2, t1	! block 26
	sw	t0, 0(t1)	! block 26
	jal	zero, beq_cont.22041	
beq_else.22040:
	li	t2, 2	! block 27
	bne	t3, t2, beq_else.22042	
	subi	sp, sp, 56	! block 28
	sw	ra, 0(sp)	! block 28
	jal	ra, setup_surface_table.2765	! block 28
	lw	ra, 0(sp)	! block 28
	addi	sp, sp, 56	! block 28
	slli	t1, s1, 2	! block 28
	add	t1, s2, t1	! block 28
	sw	t0, 0(t1)	! block 28
	jal	zero, beq_cont.22043	
beq_else.22042:
	subi	sp, sp, 56	! block 29
	sw	ra, 0(sp)	! block 29
	jal	ra, setup_second_table.2768	! block 29
	lw	ra, 0(sp)	! block 29
	addi	sp, sp, 56	! block 29
	slli	t1, s1, 2	! block 29
	add	t1, s2, t1	! block 29
	sw	t0, 0(t1)	! block 29
beq_cont.22043:
beq_cont.22041:
	subi	t1, s1, 1	! block 31
	lw	t6, -32(sp)	! block 31
	mv	t0, s0	! block 31
	subi	sp, sp, 56	! block 31
	sw	ra, 0(sp)	! block 31
	lw	tmp, 0(t6)	! block 31
	jalr	ra, tmp, 0	! block 31
	lw	ra, 0(sp)	! block 31
	addi	sp, sp, 56	! block 31
	jal	zero, bge_cont.22039	
bge_else.22038:
bge_cont.22039:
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
	lw	t0, -56(sp)	! block 32
	blt	t0, zero, bge_else.22044	
	lw	t0, -56(sp)	! block 33
	slli	t1, t0, 2	! block 33
	lw	t0, -40(sp)	! block 33
	add	t0, t0, t1	! block 33
	lw	t0, 0(t0)	! block 33
	sw	t0, -60(sp)	! block 33
	lw	t0, -60(sp)	! block 33
	lw	s0, 476(t0)	! block 33
	lw	t0, -28(sp)	! block 33
	lw	t0, 0(t0)	! block 33
	subi	s1, t0, 1	! block 33
	blt	s1, zero, bge_else.22045	
	slli	t1, s1, 2	! block 35
	lw	t0, -24(sp)	! block 35
	add	t0, t0, t1	! block 35
	lw	t1, 0(t0)	! block 35
	lw	s2, 4(s0)	! block 35
	lw	t0, 0(s0)	! block 35
	lw	t3, 4(t1)	! block 35
	bne	t3, t2, beq_else.22047	
	subi	sp, sp, 64	! block 37
	sw	ra, 0(sp)	! block 37
	jal	ra, setup_rect_table.2762	! block 37
	lw	ra, 0(sp)	! block 37
	addi	sp, sp, 64	! block 37
	slli	t1, s1, 2	! block 37
	add	t1, s2, t1	! block 37
	sw	t0, 0(t1)	! block 37
	jal	zero, beq_cont.22048	
beq_else.22047:
	li	t2, 2	! block 38
	bne	t3, t2, beq_else.22049	
	subi	sp, sp, 64	! block 39
	sw	ra, 0(sp)	! block 39
	jal	ra, setup_surface_table.2765	! block 39
	lw	ra, 0(sp)	! block 39
	addi	sp, sp, 64	! block 39
	slli	t1, s1, 2	! block 39
	add	t1, s2, t1	! block 39
	sw	t0, 0(t1)	! block 39
	jal	zero, beq_cont.22050	
beq_else.22049:
	subi	sp, sp, 64	! block 40
	sw	ra, 0(sp)	! block 40
	jal	ra, setup_second_table.2768	! block 40
	lw	ra, 0(sp)	! block 40
	addi	sp, sp, 64	! block 40
	slli	t1, s1, 2	! block 40
	add	t1, s2, t1	! block 40
	sw	t0, 0(t1)	! block 40
beq_cont.22050:
beq_cont.22048:
	subi	t1, s1, 1	! block 42
	lw	t6, -32(sp)	! block 42
	mv	t0, s0	! block 42
	subi	sp, sp, 64	! block 42
	sw	ra, 0(sp)	! block 42
	lw	tmp, 0(t6)	! block 42
	jalr	ra, tmp, 0	! block 42
	lw	ra, 0(sp)	! block 42
	addi	sp, sp, 64	! block 42
	jal	zero, bge_cont.22046	
bge_else.22045:
bge_cont.22046:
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
	blt	s0, zero, bge_else.22051	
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
bge_else.22051:
	lw	s0, -12(sp)	! block 45
	lw	s1, -8(sp)	! block 45
	lw	s2, -4(sp)	! block 45
	ret
bge_else.22044:
	lw	s0, -12(sp)	! block 34
	lw	s1, -8(sp)	! block 34
	lw	s2, -4(sp)	! block 34
	ret
bge_else.22037:
	lw	s0, -12(sp)	! block 23
	lw	s1, -8(sp)	! block 23
	lw	s2, -4(sp)	! block 23
	ret
bge_else.22024:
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
	la	tmp, l.14373	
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
	lw	t0, -48(sp)	! block 1
	lw	t0, 0(t0)	! block 1
	li	t3, 1	! block 1
	subi	s0, t0, 1	! block 1
	blt	s0, zero, bge_else.22052	
	slli	t1, s0, 2	! block 2
	lw	t0, -40(sp)	! block 2
	add	t0, t0, t1	! block 2
	lw	t1, 0(t0)	! block 2
	lw	t2, 4(t1)	! block 2
	bne	t2, t3, beq_else.22054	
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
	jal	zero, beq_cont.22055	
beq_else.22054:
	li	t0, 2	! block 5
	bne	t2, t0, beq_else.22056	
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
	jal	zero, beq_cont.22057	
beq_else.22056:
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
beq_cont.22057:
beq_cont.22055:
	subi	t1, s0, 1	! block 9
	lw	t6, -52(sp)	! block 9
	lw	t0, -72(sp)	! block 9
	subi	sp, sp, 80	! block 9
	sw	ra, 0(sp)	! block 9
	lw	tmp, 0(t6)	! block 9
	jalr	ra, tmp, 0	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 80	! block 9
	jal	zero, bge_cont.22053	
bge_else.22052:
bge_cont.22053:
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
	lw	t0, -48(sp)	! block 10
	lw	t0, 0(t0)	! block 10
	li	t3, 1	! block 10
	subi	s0, t0, 1	! block 10
	blt	s0, zero, bge_else.22058	
	slli	t1, s0, 2	! block 11
	lw	t0, -40(sp)	! block 11
	add	t0, t0, t1	! block 11
	lw	t1, 0(t0)	! block 11
	lw	t2, 4(t1)	! block 11
	bne	t2, t3, beq_else.22060	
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
	jal	zero, beq_cont.22061	
beq_else.22060:
	li	t0, 2	! block 14
	bne	t2, t0, beq_else.22062	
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
	jal	zero, beq_cont.22063	
beq_else.22062:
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
beq_cont.22063:
beq_cont.22061:
	subi	t1, s0, 1	! block 18
	lw	t6, -52(sp)	! block 18
	lw	t0, -88(sp)	! block 18
	subi	sp, sp, 96	! block 18
	sw	ra, 0(sp)	! block 18
	lw	tmp, 0(t6)	! block 18
	jalr	ra, tmp, 0	! block 18
	lw	ra, 0(sp)	! block 18
	addi	sp, sp, 96	! block 18
	jal	zero, bge_cont.22059	
bge_else.22058:
bge_cont.22059:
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
	lw	t0, -48(sp)	! block 19
	lw	t0, 0(t0)	! block 19
	li	t3, 1	! block 19
	subi	s0, t0, 1	! block 19
	blt	s0, zero, bge_else.22064	
	slli	t1, s0, 2	! block 20
	lw	t0, -40(sp)	! block 20
	add	t0, t0, t1	! block 20
	lw	t1, 0(t0)	! block 20
	lw	t2, 4(t1)	! block 20
	bne	t2, t3, beq_else.22066	
	mv	t0, s1	! block 22
	subi	sp, sp, 104	! block 22
	sw	ra, 0(sp)	! block 22
	jal	ra, setup_rect_table.2762	! block 22
	lw	ra, 0(sp)	! block 22
	addi	sp, sp, 104	! block 22
	slli	t1, s0, 2	! block 22
	add	t1, s2, t1	! block 22
	sw	t0, 0(t1)	! block 22
	jal	zero, beq_cont.22067	
beq_else.22066:
	li	t0, 2	! block 23
	bne	t2, t0, beq_else.22068	
	mv	t0, s1	! block 24
	subi	sp, sp, 104	! block 24
	sw	ra, 0(sp)	! block 24
	jal	ra, setup_surface_table.2765	! block 24
	lw	ra, 0(sp)	! block 24
	addi	sp, sp, 104	! block 24
	slli	t1, s0, 2	! block 24
	add	t1, s2, t1	! block 24
	sw	t0, 0(t1)	! block 24
	jal	zero, beq_cont.22069	
beq_else.22068:
	mv	t0, s1	! block 25
	subi	sp, sp, 104	! block 25
	sw	ra, 0(sp)	! block 25
	jal	ra, setup_second_table.2768	! block 25
	lw	ra, 0(sp)	! block 25
	addi	sp, sp, 104	! block 25
	slli	t1, s0, 2	! block 25
	add	t1, s2, t1	! block 25
	sw	t0, 0(t1)	! block 25
beq_cont.22069:
beq_cont.22067:
	subi	t1, s0, 1	! block 27
	lw	t6, -52(sp)	! block 27
	lw	t0, -100(sp)	! block 27
	subi	sp, sp, 104	! block 27
	sw	ra, 0(sp)	! block 27
	lw	tmp, 0(t6)	! block 27
	jalr	ra, tmp, 0	! block 27
	lw	ra, 0(sp)	! block 27
	addi	sp, sp, 104	! block 27
	jal	zero, bge_cont.22065	
bge_else.22064:
bge_cont.22065:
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
	la	tmp, l.14373	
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
	la	tmp, l.14374	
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
	lw	t0, 0(s0)	! block 1
	li	t3, 1	! block 1
	subi	s0, t0, 1	! block 1
	blt	s0, zero, bge_else.22070	
	slli	t1, s0, 2	! block 2
	lw	t0, -36(sp)	! block 2
	add	t0, t0, t1	! block 2
	lw	t1, 0(t0)	! block 2
	lw	t2, 4(t1)	! block 2
	bne	t2, t3, beq_else.22072	
	mv	t0, s1	! block 4
	subi	sp, sp, 64	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, setup_rect_table.2762	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 64	! block 4
	slli	t1, s0, 2	! block 4
	add	t1, s2, t1	! block 4
	sw	t0, 0(t1)	! block 4
	jal	zero, beq_cont.22073	
beq_else.22072:
	li	t0, 2	! block 5
	bne	t2, t0, beq_else.22074	
	mv	t0, s1	! block 6
	subi	sp, sp, 64	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, setup_surface_table.2765	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 64	! block 6
	slli	t1, s0, 2	! block 6
	add	t1, s2, t1	! block 6
	sw	t0, 0(t1)	! block 6
	jal	zero, beq_cont.22075	
beq_else.22074:
	mv	t0, s1	! block 7
	subi	sp, sp, 64	! block 7
	sw	ra, 0(sp)	! block 7
	jal	ra, setup_second_table.2768	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 64	! block 7
	slli	t1, s0, 2	! block 7
	add	t1, s2, t1	! block 7
	sw	t0, 0(t1)	! block 7
beq_cont.22075:
beq_cont.22073:
	subi	t1, s0, 1	! block 9
	lw	t6, -44(sp)	! block 9
	lw	t0, -56(sp)	! block 9
	subi	sp, sp, 64	! block 9
	sw	ra, 0(sp)	! block 9
	lw	tmp, 0(t6)	! block 9
	jalr	ra, tmp, 0	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 64	! block 9
	jal	zero, bge_cont.22071	
bge_else.22070:
bge_cont.22071:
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
	la	tmp, l.16279	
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
	mv	t1, zero	! block 1
	subi	sp, sp, 136	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 136	! block 1
	sw	t0, -132(sp)	! block 1
	li	t0, 5	! block 1
	mv	t1, zero	! block 1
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
	mv	t1, zero	! block 1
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
	mv	t1, zero	! block 1
	subi	sp, sp, 168	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 168	! block 1
	sw	t0, -164(sp)	! block 1
	li	t0, 5	! block 1
	mv	t1, zero	! block 1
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
	mv	t1, zero	! block 1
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
	mv	t1, zero	! block 1
	subi	sp, sp, 200	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 200	! block 1
	sw	t0, -196(sp)	! block 1
	li	t0, 5	! block 1
	mv	t1, zero	! block 1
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
	mv	t1, zero	! block 1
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
	lw	t6, -60(sp)	! block 1
	mv	t0, zero	! block 1
	subi	sp, sp, 216	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 216	! block 1
	bne	t0, zero, beq_else.22076	
	lw	t0, -84(sp)	! block 2
	sw	zero, 0(t0)	! block 2
	jal	zero, beq_cont.22077	
beq_else.22076:
	li	t0, 1	! block 3
	lw	t6, -56(sp)	! block 3
	subi	sp, sp, 216	! block 3
	sw	ra, 0(sp)	! block 3
	lw	tmp, 0(t6)	! block 3
	jalr	ra, tmp, 0	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 216	! block 3
beq_cont.22077:
	lw	t6, -68(sp)	! block 4
	mv	t0, zero	! block 4
	subi	sp, sp, 216	! block 4
	sw	ra, 0(sp)	! block 4
	lw	tmp, 0(t6)	! block 4
	jalr	ra, tmp, 0	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 216	! block 4
	mv	t0, zero	! block 4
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
	lw	t6, -120(sp)	! block 4
	mv	t1, zero	! block 4
	mv	t2, zero	! block 4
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
	lw	t0, -84(sp)	! block 4
	lw	t0, 0(t0)	! block 4
	li	t2, 1	! block 4
	subi	s2, t0, 1	! block 4
	blt	s2, zero, bge_else.22078	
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
	bne	t3, t2, beq_else.22080	
	subi	sp, sp, 232	! block 7
	sw	ra, 0(sp)	! block 7
	jal	ra, setup_rect_table.2762	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 232	! block 7
	slli	t2, s2, 2	! block 7
	lw	t1, -224(sp)	! block 7
	add	t1, t1, t2	! block 7
	sw	t0, 0(t1)	! block 7
	jal	zero, beq_cont.22081	
beq_else.22080:
	li	t2, 2	! block 8
	bne	t3, t2, beq_else.22082	
	subi	sp, sp, 232	! block 9
	sw	ra, 0(sp)	! block 9
	jal	ra, setup_surface_table.2765	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 232	! block 9
	slli	t2, s2, 2	! block 9
	lw	t1, -224(sp)	! block 9
	add	t1, t1, t2	! block 9
	sw	t0, 0(t1)	! block 9
	jal	zero, beq_cont.22083	
beq_else.22082:
	subi	sp, sp, 232	! block 10
	sw	ra, 0(sp)	! block 10
	jal	ra, setup_second_table.2768	! block 10
	lw	ra, 0(sp)	! block 10
	addi	sp, sp, 232	! block 10
	slli	t2, s2, 2	! block 10
	lw	t1, -224(sp)	! block 10
	add	t1, t1, t2	! block 10
	sw	t0, 0(t1)	! block 10
beq_cont.22083:
beq_cont.22081:
	subi	t1, s2, 1	! block 12
	lw	t6, -96(sp)	! block 12
	lw	t0, -220(sp)	! block 12
	subi	sp, sp, 232	! block 12
	sw	ra, 0(sp)	! block 12
	lw	tmp, 0(t6)	! block 12
	jalr	ra, tmp, 0	! block 12
	lw	ra, 0(sp)	! block 12
	addi	sp, sp, 232	! block 12
	jal	zero, bge_cont.22079	
bge_else.22078:
bge_cont.22079:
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
	lw	t0, -84(sp)	! block 13
	lw	t0, 0(t0)	! block 13
	subi	t0, t0, 1	! block 13
	blt	t0, zero, bge_else.22084	
	slli	t2, t0, 2	! block 14
	lw	t1, -80(sp)	! block 14
	add	t1, t1, t2	! block 14
	lw	t1, 0(t1)	! block 14
	lw	t3, 8(t1)	! block 14
	li	t2, 2	! block 14
	bne	t3, t2, beq_else.22086	
	lw	t2, 28(t1)	! block 16
	flw	f0, 0(t2)	! block 16
	la	tmp, l.14373	
	flw	f1, 0(tmp)	! block 16
	fless	t2, f0, f1	! block 16
	bne	t2, zero, beq_else.22088	
	jal	zero, beq_cont.22089	
beq_else.22088:
	lw	t3, 4(t1)	! block 19
	li	t2, 1	! block 19
	bne	t3, t2, beq_else.22090	
	lw	t6, -28(sp)	! block 20
	subi	sp, sp, 232	! block 20
	sw	ra, 0(sp)	! block 20
	lw	tmp, 0(t6)	! block 20
	jalr	ra, tmp, 0	! block 20
	lw	ra, 0(sp)	! block 20
	addi	sp, sp, 232	! block 20
	jal	zero, beq_cont.22091	
beq_else.22090:
	li	t2, 2	! block 21
	bne	t3, t2, beq_else.22092	
	lw	t6, -24(sp)	! block 22
	subi	sp, sp, 232	! block 22
	sw	ra, 0(sp)	! block 22
	lw	tmp, 0(t6)	! block 22
	jalr	ra, tmp, 0	! block 22
	lw	ra, 0(sp)	! block 22
	addi	sp, sp, 232	! block 22
	jal	zero, beq_cont.22093	
beq_else.22092:
beq_cont.22093:
beq_cont.22091:
beq_cont.22089:
	jal	zero, beq_cont.22087	
beq_else.22086:
beq_cont.22087:
	jal	zero, bge_cont.22085	
bge_else.22084:
bge_cont.22085:
	lw	t0, -44(sp)	! block 28
	flw	f0, 0(t0)	! block 28
	lw	t0, -108(sp)	! block 28
	lw	t0, 4(t0)	! block 28
	sub	t0, zero, t0	! block 28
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
	mv	t2, zero	! block 28
	subi	sp, sp, 232	! block 28
	sw	ra, 0(sp)	! block 28
	lw	tmp, 0(t6)	! block 28
	jalr	ra, tmp, 0	! block 28
	lw	ra, 0(sp)	! block 28
	addi	sp, sp, 232	! block 28
	li	t2, 2	! block 28
	li	t1, 1	! block 28
	lw	t0, 4(s1)	! block 28
	blt	zero, t0, bge_else.22094	
	lw	s0, -12(sp)	! block 29
	lw	s1, -8(sp)	! block 29
	lw	s2, -4(sp)	! block 29
	ret
bge_else.22094:
	subi	t0, t0, 1	! block 30
	blt	zero, t0, bge_else.22095	
	jal	zero, bge_cont.22096	
bge_else.22095:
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
bge_cont.22096:
	lw	t6, -40(sp)	! block 33
	mv	t0, zero	! block 33
	mv	t1, zero	! block 33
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
	la	tmp, l.16404	
	flw	f8, 0(tmp)	! block 1
	li	t0, 1	! block 1
	mv	t1, zero	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	sw	t0, -4(sp)	! block 1
	la	tmp, l.14330	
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
	la	tmp, l.15210	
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
	mv	t1, zero	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	sw	t0, -32(sp)	! block 1
	li	t0, 1	! block 1
	la	tmp, l.15124	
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
	mv	t1, zero	! block 1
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
	la	tmp, l.14330	
	flw	f0, 0(tmp)	! block 1
	mv	t0, zero	! block 1
	subi	sp, sp, 104	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 104	! block 1
	mv	s2, t0	! block 1
	mv	t0, zero	! block 1
	mv	t1, s2	! block 1
	subi	sp, sp, 104	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 104	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 8	! block 1
	sw	t0, 4(t1)	! block 1
	sw	s2, 0(t1)	! block 1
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
	la	tmp, l.14330	
	flw	f0, 0(tmp)	! block 1
	mv	t0, zero	! block 1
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
	la	tmp, l.14330	
	flw	f0, 0(tmp)	! block 1
	mv	t0, zero	! block 1
	subi	sp, sp, 120	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 120	! block 1
	mv	s2, t0	! block 1
	mv	t0, zero	! block 1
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
	la	tmp, l.14330	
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
	li	t0, 8	! block 1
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
