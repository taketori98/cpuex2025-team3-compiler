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
l.7891:	 # 3.141593
	.word	1078530011
	.align 2
l.7761:	 # 128.000000
	.word	1124073472
	.align 2
l.7629:	 # 0.900000
	.word	1063675494
	.align 2
l.7628:	 # 0.200000
	.word	1045220557
	.align 2
l.7259:	 # 150.000000
	.word	1125515264
	.align 2
l.7254:	 # -150.000000
	.word	-1021968384
	.align 2
l.7213:	 # 0.100000
	.word	1036831949
	.align 2
l.7190:	 # -2.000000
	.word	-1073741824
	.align 2
l.7183:	 # 0.003906
	.word	998244352
	.align 2
l.7120:	 # 20.000000
	.word	1101004800
	.align 2
l.7119:	 # 0.050000
	.word	1028443341
	.align 2
l.7113:	 # 0.250000
	.word	1048576000
	.align 2
l.7107:	 # 10.000000
	.word	1092616192
	.align 2
l.7100:	 # 0.300000
	.word	1050253722
	.align 2
l.7099:	 # 255.000000
	.word	1132396544
	.align 2
l.7098:	 # 0.500000
	.word	1056964608
	.align 2
l.7097:	 # 0.150000
	.word	1041865114
	.align 2
l.7089:	 # 3.141593
	.word	1078530011
	.align 2
l.7088:	 # 30.000000
	.word	1106247680
	.align 2
l.7085:	 # 15.000000
	.word	1097859072
	.align 2
l.7084:	 # 0.000100
	.word	953267991
	.align 2
l.6969:	 # 100000000.000000
	.word	1287568416
	.align 2
l.6962:	 # 1000000000.000000
	.word	1315859240
	.align 2
l.6897:	 # -0.100000
	.word	-1110651699
	.align 2
l.6867:	 # 0.010000
	.word	1008981770
	.align 2
l.6866:	 # -0.200000
	.word	-1102263091
	.align 2
l.6320:	 # -200.000000
	.word	-1018691584
	.align 2
l.6318:	 # 200.000000
	.word	1128792064
	.align 2
l.6308:	 # 0.017453
	.word	1016003125
	.align 2
l.6221:	 # -1.000000
	.word	-1082130432
	.align 2
l.6195:	 # 0.437500
	.word	1054867456
	.align 2
l.6193:	 # 2.437500
	.word	1075576832
	.align 2
l.6172:	 # 1.570796
	.word	1070141403
	.align 2
l.6169:	 # 0.785398
	.word	1061752795
	.align 2
l.6165:	 # 6.283185
	.word	1086918619
	.align 2
l.6163:	 # 0.000000
	.word	0
	.align 2
l.6161:	 # 9.000000
	.word	1091567616
	.align 2
l.6159:	 # 7.000000
	.word	1088421888
	.align 2
l.6157:	 # 5.000000
	.word	1084227584
	.align 2
l.6155:	 # 3.000000
	.word	1077936128
	.align 2
l.6153:	 # 40320.000000
	.word	1193115648
	.align 2
l.6151:	 # 720.000000
	.word	1144258560
	.align 2
l.6149:	 # 24.000000
	.word	1103101952
	.align 2
l.6147:	 # 2.000000
	.word	1073741824
	.align 2
l.6146:	 # 1.000000
	.word	1065353216
	.align 2
l.6144:	 # 362880.000000
	.word	1219571712
	.align 2
l.6142:	 # 5040.000000
	.word	1167949824
	.align 2
l.6140:	 # 120.000000
	.word	1123024896
	.align 2
l.6138:	 # 6.000000
	.word	1086324736
	.text
	.global _min_caml_start
	.align 2
sin_taylor.2508:
	fmul	f1, f0, f0	! line 4
	fmul	f2, f0, f1	! line 5
	fmul	f3, f1, f2	! line 6
	fmul	f4, f1, f3	! line 7
	fmul	f1, f1, f4	! line 8
	la	tmp, l.6138
	flw	f5, 0(tmp)	! line 9
	finv	f5, f5	! line 9
	fmul	f2, f2, f5	! line 9
	fsub	f0, f0, f2	! line 9
	la	tmp, l.6140
	flw	f2, 0(tmp)	! line 9
	finv	f2, f2	! line 9
	fmul	f2, f3, f2	! line 9
	fadd	f0, f0, f2	! line 9
	la	tmp, l.6142
	flw	f2, 0(tmp)	! line 9
	finv	f2, f2	! line 9
	fmul	f2, f4, f2	! line 9
	fsub	f0, f0, f2	! line 9
	la	tmp, l.6144
	flw	f2, 0(tmp)	! line 9
	finv	f2, f2	! line 9
	fmul	f1, f1, f2	! line 9
	fadd	f0, f0, f1	! line 9
	ret
cos_taylor.2510:
	fmul	f0, f0, f0	! line 12
	fmul	f1, f0, f0	! line 13
	fmul	f2, f0, f1	! line 14
	fmul	f3, f1, f1	! line 15
	la	tmp, l.6146
	flw	f4, 0(tmp)	! line 16
	la	tmp, l.6147
	flw	f5, 0(tmp)	! line 16
	finv	f5, f5	! line 16
	fmul	f0, f0, f5	! line 16
	fsub	f0, f4, f0	! line 16
	la	tmp, l.6149
	flw	f4, 0(tmp)	! line 16
	finv	f4, f4	! line 16
	fmul	f1, f1, f4	! line 16
	fadd	f0, f0, f1	! line 16
	la	tmp, l.6151
	flw	f1, 0(tmp)	! line 16
	finv	f1, f1	! line 16
	fmul	f1, f2, f1	! line 16
	fsub	f0, f0, f1	! line 16
	la	tmp, l.6153
	flw	f1, 0(tmp)	! line 16
	finv	f1, f1	! line 16
	fmul	f1, f3, f1	! line 16
	fadd	f0, f0, f1	! line 16
	ret
atan_taylor.2512:
	fmul	f1, f0, f0	! line 19
	fmul	f2, f0, f1	! line 20
	fmul	f3, f1, f2	! line 21
	fmul	f4, f1, f3	! line 22
	fmul	f1, f1, f4	! line 23
	la	tmp, l.6155
	flw	f5, 0(tmp)	! line 24
	finv	f5, f5	! line 24
	fmul	f2, f2, f5	! line 24
	fsub	f0, f0, f2	! line 24
	la	tmp, l.6157
	flw	f2, 0(tmp)	! line 24
	finv	f2, f2	! line 24
	fmul	f2, f3, f2	! line 24
	fadd	f0, f0, f2	! line 24
	la	tmp, l.6159
	flw	f2, 0(tmp)	! line 24
	finv	f2, f2	! line 24
	fmul	f2, f4, f2	! line 24
	fsub	f0, f0, f2	! line 24
	la	tmp, l.6161
	flw	f2, 0(tmp)	! line 24
	finv	f2, f2	! line 24
	fmul	f1, f1, f2	! line 24
	fadd	f0, f0, f1	! line 24
	ret
normalize.2514:
	la	tmp, l.6163
	flw	f1, 0(tmp)	! line 28
	fless	t0, f1, f0	! line 28-30
	bne	t0, zero, beq_else.9904	! line 28-30
	la	tmp, l.6165
	flw	f1, 0(tmp)	! line 28
	fadd	f0, f1, f0	! line 28
	mv	zero, f0	! line 28
	jal	%zero, 	normalize.2514	! line 28
beq_else.9904:
	la	tmp, l.6165
	flw	f1, 0(tmp)	! line 29
	fless	t0, f1, f0	! line 29-30
	bne	t0, zero, beq_else.9905	! line 29-30
	ret
beq_else.9905:
	fsub	f0, f0, f1	! line 29
	mv	zero, f0	! line 29
	jal	%zero, 	normalize.2514	! line 29
sin_reduce_to_pi_quarter.2516:
	la	tmp, l.6169
	flw	f1, 0(tmp)	! line 33
	fless	t0, f0, f1	! line 33-34
	bne	t0, zero, beq_else.9906	! line 33-34
	la	tmp, l.6172
	flw	f1, 0(tmp)	! line 33
	fsub	f0, f1, f0	! line 33
	mv	zero, f0	! line 33
	jal	%zero, 	cos_taylor.2510	! line 33
beq_else.9906:
	mv	zero, f0	! line 34
	jal	%zero, 	sin_taylor.2508	! line 34
sin_reduce_to_pi_half.2518:
	flw	f1, 8(t6)	! line 0
	la	tmp, l.6172
	flw	f2, 0(tmp)	! line 37
	fless	t0, f0, f2	! line 37-38
	bne	t0, zero, beq_else.9907	! line 37-38
	fsub	f0, f1, f0	! line 37
	mv	zero, f0	! line 37
	jal	%zero, 	sin_reduce_to_pi_quarter.2516	! line 37
beq_else.9907:
	mv	zero, f0	! line 38
	jal	%zero, 	sin_reduce_to_pi_quarter.2516	! line 38
sin_reduce_to_pi.2520:
	lw	t0, 12(t6)	! line 0
	flw	f1, 8(t6)	! line 0
	fless	t1, f0, f1	! line 41-42
	bne	t1, zero, beq_else.9908	! line 41-42
	fsub	f0, f0, f1	! line 41
	mv	zero, f0	! line 41
	mv	t6, t0	! line 41
	subi	sp, sp, 8	! line 41
	sw	ra, 0(sp)	! line 41
	lw	tmp, 0(t6)	! line 41
	jalr	ra, tmp, 0	! line 41
	lw	ra, 0(sp)	! line 41
	addi	sp, sp, 8	! line 41
	fneg	f0, f0	! line 41
	ret
beq_else.9908:
	mv	zero, f0	! line 42
	mv	t6, t0	! line 42
	lw	tmp, 0(t6)	! line 42
	jalr	%zero, tmp, 0	! line 42
sin.2522:
	lw	t0, 4(t6)	! line 0
	mv	zero, f0	! line 45
	sw	t0, -4(sp)	! line 45
	mv	tmp, ra	! line 45
	subi	sp, sp, 8	! line 45
	sw	ra, 0(sp)	! line 45
	jal	ra, normalize.2514	! line 45
	lw	ra, 0(sp)	! line 45
	addi	sp, sp, 8	! line 45
	mv	zero, f0	! line 46
	lw	t6, -4(sp)	! line 46
	lw	tmp, 0(t6)	! line 46
	jalr	%zero, tmp, 0	! line 46
cos_reduce_to_pi_quarter.2524:
	la	tmp, l.6169
	flw	f1, 0(tmp)	! line 49
	fless	t0, f0, f1	! line 49-50
	bne	t0, zero, beq_else.9909	! line 49-50
	la	tmp, l.6172
	flw	f1, 0(tmp)	! line 49
	fsub	f0, f1, f0	! line 49
	mv	zero, f0	! line 49
	jal	%zero, 	sin_taylor.2508	! line 49
beq_else.9909:
	mv	zero, f0	! line 50
	jal	%zero, 	cos_taylor.2510	! line 50
cos_reduce_to_pi_half.2526:
	flw	f1, 8(t6)	! line 0
	la	tmp, l.6172
	flw	f2, 0(tmp)	! line 53
	fless	t0, f0, f2	! line 53-54
	bne	t0, zero, beq_else.9910	! line 53-54
	fsub	f0, f1, f0	! line 53
	mv	zero, f0	! line 53
	mv	tmp, ra	! line 53
	subi	sp, sp, 8	! line 53
	sw	ra, 0(sp)	! line 53
	jal	ra, cos_reduce_to_pi_quarter.2524	! line 53
	lw	ra, 0(sp)	! line 53
	addi	sp, sp, 8	! line 53
	fneg	f0, f0	! line 53
	ret
beq_else.9910:
	mv	zero, f0	! line 54
	jal	%zero, 	cos_reduce_to_pi_quarter.2524	! line 54
cos_reduce_to_pi.2528:
	flw	f1, 8(t6)	! line 0
	lw	t6, 4(t6)	! line 0
	fless	t0, f0, f1	! line 57-58
	bne	t0, zero, beq_else.9911	! line 57-58
	fsub	f0, f0, f1	! line 57
	mv	zero, f0	! line 57
	subi	sp, sp, 8	! line 57
	sw	ra, 0(sp)	! line 57
	lw	tmp, 0(t6)	! line 57
	jalr	ra, tmp, 0	! line 57
	lw	ra, 0(sp)	! line 57
	addi	sp, sp, 8	! line 57
	fneg	f0, f0	! line 57
	ret
beq_else.9911:
	mv	zero, f0	! line 58
	lw	tmp, 0(t6)	! line 58
	jalr	%zero, tmp, 0	! line 58
cos.2530:
	lw	t0, 4(t6)	! line 0
	mv	zero, f0	! line 61
	sw	t0, -4(sp)	! line 61
	mv	tmp, ra	! line 61
	subi	sp, sp, 8	! line 61
	sw	ra, 0(sp)	! line 61
	jal	ra, normalize.2514	! line 61
	lw	ra, 0(sp)	! line 61
	addi	sp, sp, 8	! line 61
	mv	zero, f0	! line 62
	lw	t6, -4(sp)	! line 62
	lw	tmp, 0(t6)	! line 62
	jalr	%zero, tmp, 0	! line 62
atan_reduce.2532:
	la	tmp, l.6193
	flw	f1, 0(tmp)	! line 65
	fless	t0, f0, f1	! line 65-67
	bne	t0, zero, beq_else.9912	! line 65-67
	la	tmp, l.6172
	flw	f1, 0(tmp)	! line 65
	la	tmp, l.6146
	flw	f2, 0(tmp)	! line 65
	finv	f0, f0	! line 65
	fmul	f0, f2, f0	! line 65
	mv	zero, f0	! line 65
	fsw	f1, -4(sp)	! line 65
	mv	tmp, ra	! line 65
	subi	sp, sp, 8	! line 65
	sw	ra, 0(sp)	! line 65
	jal	ra, atan_taylor.2512	! line 65
	lw	ra, 0(sp)	! line 65
	addi	sp, sp, 8	! line 65
	flw	f1, -4(sp)	! line 65
	fsub	f0, f1, f0	! line 65
	ret
beq_else.9912:
	la	tmp, l.6195
	flw	f1, 0(tmp)	! line 66
	fless	t0, f0, f1	! line 66-67
	bne	t0, zero, beq_else.9913	! line 66-67
	la	tmp, l.6169
	flw	f1, 0(tmp)	! line 66
	la	tmp, l.6146
	flw	f2, 0(tmp)	! line 66
	fsub	f3, f0, f2	! line 66
	fadd	f0, f2, f0	! line 66
	finv	f0, f0	! line 66
	fmul	f0, f3, f0	! line 66
	mv	zero, f0	! line 66
	fsw	f1, -8(sp)	! line 66
	mv	tmp, ra	! line 66
	subi	sp, sp, 16	! line 66
	sw	ra, 0(sp)	! line 66
	jal	ra, atan_taylor.2512	! line 66
	lw	ra, 0(sp)	! line 66
	addi	sp, sp, 16	! line 66
	flw	f1, -8(sp)	! line 66
	fadd	f0, f1, f0	! line 66
	ret
beq_else.9913:
	mv	zero, f0	! line 67
	jal	%zero, 	atan_taylor.2512	! line 67
atan.2534:
	la	tmp, l.6163
	flw	f1, 0(tmp)	! line 70
	fless	t0, f1, f0	! line 70-71
	bne	t0, zero, beq_else.9914	! line 70-71
	fneg	f0, f0	! line 70
	mv	zero, f0	! line 70
	mv	tmp, ra	! line 70
	subi	sp, sp, 8	! line 70
	sw	ra, 0(sp)	! line 70
	jal	ra, atan_reduce.2532	! line 70
	lw	ra, 0(sp)	! line 70
	addi	sp, sp, 8	! line 70
	fneg	f0, f0	! line 70
	ret
beq_else.9914:
	mv	zero, f0	! line 71
	jal	%zero, 	atan_reduce.2532	! line 71
convert_num_to_char.5911:
	addi	t0, t0, 48	! line 78
	ret
rest.5913:
	li	t3, 10	! line 80
	blt	t1, t3, bge_else.9915	! line 80-84
	addi	t0, t0, 1	! line 80
	subi	t1, t1, 10	! line 80
	mv	zero, t0	! line 80
	mv	zero, t1	! line 80
	mv	zero, t2	! line 80
	jal	%zero, 	rest.5913	! line 80
bge_else.9915:
	sw	t1, -4(sp)	! line 82-83
	bne	t2, zero, beq_else.9916	! line 82-83
	blt	zero, t0, bge_else.9918	! line 83
	jal	%zero, bge_cont.9919	! line 83
bge_else.9918:
	mv	zero, t0	! line 83
	mv	tmp, ra	! line 83
	subi	sp, sp, 8	! line 83
	sw	ra, 0(sp)	! line 83
	jal	ra, convert_num_to_char.5911	! line 83
	lw	ra, 0(sp)	! line 83
	addi	sp, sp, 8	! line 83
	print_char t0	! line 83
bge_cont.9919:
	jal	%zero, beq_cont.9917	! line 82-83
beq_else.9916:
	mv	zero, t0	! line 82
	mv	tmp, ra	! line 82
	subi	sp, sp, 8	! line 82
	sw	ra, 0(sp)	! line 82
	jal	ra, convert_num_to_char.5911	! line 82
	lw	ra, 0(sp)	! line 82
	addi	sp, sp, 8	! line 82
	print_char t0	! line 82
beq_cont.9917:
	lw	t0, -4(sp)	! line 84
	mv	zero, t0	! line 84
	mv	tmp, ra	! line 84
	subi	sp, sp, 8	! line 84
	sw	ra, 0(sp)	! line 84
	jal	ra, convert_num_to_char.5911	! line 84
	lw	ra, 0(sp)	! line 84
	addi	sp, sp, 8	! line 84
	print_char t0	! line 84
	ret
hundred.5917:
	li	t3, 100	! line 87
	blt	t1, t3, bge_else.9920	! line 87-90
	li	t2, 1	! line 87
	addi	t0, t0, 1	! line 87
	subi	t1, t1, 100	! line 87
	mv	zero, t0	! line 87
	mv	zero, t1	! line 87
	mv	zero, t2	! line 87
	jal	%zero, 	hundred.5917	! line 87
bge_else.9920:
	sw	t2, -4(sp)	! line 89
	sw	t1, -8(sp)	! line 89
	blt	zero, t0, bge_else.9921	! line 89
	jal	%zero, bge_cont.9922	! line 89
bge_else.9921:
	mv	zero, t0	! line 89
	mv	tmp, ra	! line 89
	subi	sp, sp, 16	! line 89
	sw	ra, 0(sp)	! line 89
	jal	ra, convert_num_to_char.5911	! line 89
	lw	ra, 0(sp)	! line 89
	addi	sp, sp, 16	! line 89
	print_char t0	! line 89
bge_cont.9922:
	lw	t1, -8(sp)	! line 90
	mv	zero, t1	! line 90
	lw	t2, -4(sp)	! line 90
	mv	zero, t2	! line 90
	mv	t0, zero	! line 90
	jal	%zero, 	rest.5913	! line 90
print_int.2536:
	mv	zero, t0	! line 91
	mv	t2, zero	! line 91
	mv	t1, t0	! line 91
	mv	t0, zero	! line 91
	jal	%zero, 	hundred.5917	! line 91
sgn.2538:
	fiszero	t0, f0	! line 20
	bne	t0, zero, beq_else.9923	! line 20-22
	fispos	t0, f0	! line 21
	bne	t0, zero, beq_else.9924	! line 21-22
	la	tmp, l.6221
	flw	f0, 0(tmp)	! line 22
	ret
beq_else.9924:
	la	tmp, l.6146
	flw	f0, 0(tmp)	! line 21
	ret
beq_else.9923:
	la	tmp, l.6163
	flw	f0, 0(tmp)	! line 20
	ret
fneg_cond.2540:
	bne	t0, zero, beq_else.9925	! line 27
	fneg	f0, f0	! line 27
	ret
beq_else.9925:
	ret
add_mod5.2543:
	add	t0, t0, t1	! line 32
	li	t1, 5	! line 33
	blt	t0, t1, bge_else.9926	! line 33
	subi	t0, t0, 5	! line 33
	ret
bge_else.9926:
	ret
vecset.2546:
	fsw	f0, 0(t0)	! line 42
	fsw	f1, 4(t0)	! line 43
	fsw	f2, 8(t0)	! line 44
	ret
vecfill.2551:
	fsw	f0, 0(t0)	! line 49
	fsw	f0, 4(t0)	! line 50
	fsw	f0, 8(t0)	! line 51
	ret
vecbzero.2554:
	la	tmp, l.6163
	flw	f0, 0(tmp)	! line 56
	mv	zero, t0	! line 56
	mv	zero, f0	! line 56
	jal	%zero, 	vecfill.2551	! line 56
veccpy.2556:
	flw	f0, 0(t1)	! line 61
	fsw	f0, 0(t0)	! line 61
	flw	f0, 4(t1)	! line 62
	fsw	f0, 4(t0)	! line 62
	flw	f0, 8(t1)	! line 63
	fsw	f0, 8(t0)	! line 63
	ret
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
	bne	t2, zero, beq_else.9930	! line 73
	bne	t1, zero, beq_else.9932	! line 73
	la	tmp, l.6146
	flw	f1, 0(tmp)	! line 73
	finv	f0, f0	! line 73
	fmul	f0, f1, f0	! line 73
	jal	%zero, beq_cont.9933	! line 73
beq_else.9932:
	la	tmp, l.6221
	flw	f1, 0(tmp)	! line 73
	finv	f0, f0	! line 73
	fmul	f0, f1, f0	! line 73
beq_cont.9933:
	jal	%zero, beq_cont.9931	! line 73
beq_else.9930:
	la	tmp, l.6146
	flw	f0, 0(tmp)	! line 73
beq_cont.9931:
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
veciprod.2562:
	flw	f0, 0(t0)	! line 81
	flw	f1, 0(t1)	! line 81
	fmul	f0, f0, f1	! line 81
	flw	f1, 4(t0)	! line 81
	flw	f2, 4(t1)	! line 81
	fmul	f1, f1, f2	! line 81
	fadd	f0, f0, f1	! line 81
	flw	f1, 8(t0)	! line 81
	flw	f2, 8(t1)	! line 81
	fmul	f1, f1, f2	! line 81
	fadd	f0, f0, f1	! line 81
	ret
veciprod2.2565:
	flw	f3, 0(t0)	! line 86
	fmul	f0, f3, f0	! line 86
	flw	f3, 4(t0)	! line 86
	fmul	f1, f3, f1	! line 86
	fadd	f0, f0, f1	! line 86
	flw	f1, 8(t0)	! line 86
	fmul	f1, f1, f2	! line 86
	fadd	f0, f0, f1	! line 86
	ret
vecaccum.2570:
	flw	f1, 0(t0)	! line 91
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
vecadd.2574:
	flw	f0, 0(t0)	! line 98
	flw	f1, 0(t1)	! line 98
	fadd	f0, f0, f1	! line 98
	fsw	f0, 0(t0)	! line 98
	flw	f0, 4(t0)	! line 99
	flw	f1, 4(t1)	! line 99
	fadd	f0, f0, f1	! line 99
	fsw	f0, 4(t0)	! line 99
	flw	f0, 8(t0)	! line 100
	flw	f1, 8(t1)	! line 100
	fadd	f0, f0, f1	! line 100
	fsw	f0, 8(t0)	! line 100
	ret
vecscale.2577:
	flw	f1, 0(t0)	! line 107
	fmul	f1, f1, f0	! line 107
	fsw	f1, 0(t0)	! line 107
	flw	f1, 4(t0)	! line 108
	fmul	f1, f1, f0	! line 108
	fsw	f1, 4(t0)	! line 108
	flw	f1, 8(t0)	! line 109
	fmul	f0, f1, f0	! line 109
	fsw	f0, 8(t0)	! line 109
	ret
vecaccumv.2580:
	flw	f0, 0(t0)	! line 114
	flw	f1, 0(t1)	! line 114
	flw	f2, 0(t2)	! line 114
	fmul	f1, f1, f2	! line 114
	fadd	f0, f0, f1	! line 114
	fsw	f0, 0(t0)	! line 114
	flw	f0, 4(t0)	! line 115
	flw	f1, 4(t1)	! line 115
	flw	f2, 4(t2)	! line 115
	fmul	f1, f1, f2	! line 115
	fadd	f0, f0, f1	! line 115
	fsw	f0, 4(t0)	! line 115
	flw	f0, 8(t0)	! line 116
	flw	f1, 8(t1)	! line 116
	flw	f2, 8(t2)	! line 116
	fmul	f1, f1, f2	! line 116
	fadd	f0, f0, f1	! line 116
	fsw	f0, 8(t0)	! line 116
	ret
o_texturetype.2584:
	lw	t0, 0(t0)	! line 123-128
	ret
o_form.2586:
	lw	t0, 4(t0)	! line 133-138
	ret
o_reflectiontype.2588:
	lw	t0, 8(t0)	! line 143-148
	ret
o_isinvert.2590:
	lw	t0, 24(t0)	! line 153-157
	ret
o_isrot.2592:
	lw	t0, 12(t0)	! line 162-166
	ret
o_param_a.2594:
	lw	t0, 16(t0)	! line 171-176
	flw	f0, 0(t0)	! line 176
	ret
o_param_b.2596:
	lw	t0, 16(t0)	! line 181-186
	flw	f0, 4(t0)	! line 186
	ret
o_param_c.2598:
	lw	t0, 16(t0)	! line 191-196
	flw	f0, 8(t0)	! line 196
	ret
o_param_abc.2600:
	lw	t0, 16(t0)	! line 201-206
	ret
o_param_x.2602:
	lw	t0, 20(t0)	! line 211-216
	flw	f0, 0(t0)	! line 216
	ret
o_param_y.2604:
	lw	t0, 20(t0)	! line 221-226
	flw	f0, 4(t0)	! line 226
	ret
o_param_z.2606:
	lw	t0, 20(t0)	! line 231-236
	flw	f0, 8(t0)	! line 236
	ret
o_diffuse.2608:
	lw	t0, 28(t0)	! line 241-246
	flw	f0, 0(t0)	! line 246
	ret
o_hilight.2610:
	lw	t0, 28(t0)	! line 251-256
	flw	f0, 4(t0)	! line 256
	ret
o_color_red.2612:
	lw	t0, 32(t0)	! line 261-266
	flw	f0, 0(t0)	! line 266
	ret
o_color_green.2614:
	lw	t0, 32(t0)	! line 271-276
	flw	f0, 4(t0)	! line 276
	ret
o_color_blue.2616:
	lw	t0, 32(t0)	! line 281-286
	flw	f0, 8(t0)	! line 286
	ret
o_param_r1.2618:
	lw	t0, 36(t0)	! line 291-296
	flw	f0, 0(t0)	! line 296
	ret
o_param_r2.2620:
	lw	t0, 36(t0)	! line 301-306
	flw	f0, 4(t0)	! line 306
	ret
o_param_r3.2622:
	lw	t0, 36(t0)	! line 311-316
	flw	f0, 8(t0)	! line 316
	ret
o_param_ctbl.2624:
	lw	t0, 40(t0)	! line 322-327
	ret
p_rgb.2626:
	lw	t0, 0(t0)	! line 334-336
	ret
p_intersection_points.2628:
	lw	t0, 4(t0)	! line 341-343
	ret
p_surface_ids.2630:
	lw	t0, 8(t0)	! line 349-351
	ret
p_calc_diffuse.2632:
	lw	t0, 12(t0)	! line 356-358
	ret
p_energy.2634:
	lw	t0, 16(t0)	! line 363-365
	ret
p_received_ray_20percent.2636:
	lw	t0, 20(t0)	! line 370-372
	ret
p_group_id.2638:
	lw	t0, 24(t0)	! line 379-381
	lw	t0, 0(t0)	! line 381
	ret
p_set_group_id.2640:
	lw	t0, 24(t0)	! line 386-388
	sw	t1, 0(t0)	! line 388
	ret
p_nvectors.2643:
	lw	t0, 28(t0)	! line 393-395
	ret
d_vec.2645:
	lw	t0, 0(t0)	! line 402-403
	ret
d_const.2647:
	lw	t0, 4(t0)	! line 408-409
	ret
r_surface_id.2649:
	lw	t0, 0(t0)	! line 416-417
	ret
r_dvec.2651:
	lw	t0, 4(t0)	! line 422-423
	ret
r_bright.2653:
	flw	f0, 8(t0)	! line 428-429
	ret
rad.2655:
	la	tmp, l.6308
	flw	f1, 0(tmp)	! line 436
	fmul	f0, f0, f1	! line 436
	ret
read_screen_settings.2657:
	lw	t0, 28(t6)	! line 0
	lw	t1, 24(t6)	! line 0
	lw	t2, 20(t6)	! line 0
	lw	t3, 16(t6)	! line 0
	lw	t4, 12(t6)	! line 0
	lw	t5, 8(t6)	! line 0
	lw	t6, 4(t6)	! line 0
	read_float f0	! line 443
	fsw	f0, 0(t5)	! line 443
	read_float f0	! line 444
	fsw	f0, 4(t5)	! line 444
	read_float f0	! line 445
	fsw	f0, 8(t5)	! line 445
	read_float f0	! line 447
	mv	zero, f0	! line 447
	sw	t0, -4(sp)	! line 447
	sw	t5, -8(sp)	! line 447
	sw	t3, -12(sp)	! line 447
	sw	t4, -16(sp)	! line 447
	sw	t2, -20(sp)	! line 447
	sw	t1, -24(sp)	! line 447
	sw	t6, -28(sp)	! line 447
	mv	tmp, ra	! line 447
	subi	sp, sp, 32	! line 447
	sw	ra, 0(sp)	! line 447
	jal	ra, rad.2655	! line 447
	lw	ra, 0(sp)	! line 447
	addi	sp, sp, 32	! line 447
	mv	zero, f0	! line 448
	lw	t6, -28(sp)	! line 448
	fsw	f0, -32(sp)	! line 448
	subi	sp, sp, 40	! line 448
	sw	ra, 0(sp)	! line 448
	lw	tmp, 0(t6)	! line 448
	jalr	ra, tmp, 0	! line 448
	lw	ra, 0(sp)	! line 448
	addi	sp, sp, 40	! line 448
	lw	t0, -32(sp)	! line 449
	mv	zero, t0	! line 449
	lw	t6, -24(sp)	! line 449
	fsw	f0, -36(sp)	! line 449
	fmv	f0, t0	! line 449
	subi	sp, sp, 40	! line 449
	sw	ra, 0(sp)	! line 449
	lw	tmp, 0(t6)	! line 449
	jalr	ra, tmp, 0	! line 449
	lw	ra, 0(sp)	! line 449
	addi	sp, sp, 40	! line 449
	read_float f1	! line 450
	mv	zero, f1	! line 450
	fsw	f0, -40(sp)	! line 450
	mv	tmp, ra	! line 450
	fmv	f0, f1	! line 450
	subi	sp, sp, 48	! line 450
	sw	ra, 0(sp)	! line 450
	jal	ra, rad.2655	! line 450
	lw	ra, 0(sp)	! line 450
	addi	sp, sp, 48	! line 450
	mv	zero, f0	! line 451
	lw	t6, -28(sp)	! line 451
	fsw	f0, -44(sp)	! line 451
	subi	sp, sp, 48	! line 451
	sw	ra, 0(sp)	! line 451
	lw	tmp, 0(t6)	! line 451
	jalr	ra, tmp, 0	! line 451
	lw	ra, 0(sp)	! line 451
	addi	sp, sp, 48	! line 451
	lw	t0, -44(sp)	! line 452
	mv	zero, t0	! line 452
	lw	t6, -24(sp)	! line 452
	fsw	f0, -48(sp)	! line 452
	fmv	f0, t0	! line 452
	subi	sp, sp, 56	! line 452
	sw	ra, 0(sp)	! line 452
	lw	tmp, 0(t6)	! line 452
	jalr	ra, tmp, 0	! line 452
	lw	ra, 0(sp)	! line 452
	addi	sp, sp, 56	! line 452
	flw	f1, -36(sp)	! line 454
	fmul	f2, f1, f0	! line 454
	la	tmp, l.6318
	flw	f3, 0(tmp)	! line 454
	fmul	f2, f2, f3	! line 454
	lw	t0, -20(sp)	! line 454
	fsw	f2, 0(t0)	! line 454
	la	tmp, l.6320
	flw	f2, 0(tmp)	! line 455
	flw	f3, -40(sp)	! line 455
	fmul	f2, f2, f3	! line 455
	fsw	f2, 4(t0)	! line 455
	flw	f2, -48(sp)	! line 456
	fmul	f4, f1, f2	! line 456
	la	tmp, l.6318
	flw	f5, 0(tmp)	! line 456
	fmul	f4, f4, f5	! line 456
	fsw	f4, 8(t0)	! line 456
	lw	t1, -16(sp)	! line 458
	fsw	f2, 0(t1)	! line 458
	la	tmp, l.6163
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
	lw	t0, 16(t6)	! line 0
	lw	t1, 12(t6)	! line 0
	lw	t2, 8(t6)	! line 0
	lw	t3, 4(t6)	! line 0
	read_int t4	! line 475
	read_float f0	! line 478
	mv	zero, f0	! line 478
	sw	t3, -4(sp)	! line 478
	sw	t2, -8(sp)	! line 478
	sw	t1, -12(sp)	! line 478
	sw	t0, -16(sp)	! line 478
	mv	tmp, ra	! line 478
	subi	sp, sp, 24	! line 478
	sw	ra, 0(sp)	! line 478
	jal	ra, rad.2655	! line 478
	lw	ra, 0(sp)	! line 478
	addi	sp, sp, 24	! line 478
	mv	zero, f0	! line 479
	lw	t6, -16(sp)	! line 479
	fsw	f0, -20(sp)	! line 479
	subi	sp, sp, 24	! line 479
	sw	ra, 0(sp)	! line 479
	lw	tmp, 0(t6)	! line 479
	jalr	ra, tmp, 0	! line 479
	lw	ra, 0(sp)	! line 479
	addi	sp, sp, 24	! line 479
	fneg	f0, f0	! line 480
	lw	t0, -12(sp)	! line 480
	fsw	f0, 4(t0)	! line 480
	read_float f0	! line 481
	mv	zero, f0	! line 481
	mv	tmp, ra	! line 481
	subi	sp, sp, 24	! line 481
	sw	ra, 0(sp)	! line 481
	jal	ra, rad.2655	! line 481
	lw	ra, 0(sp)	! line 481
	addi	sp, sp, 24	! line 481
	lw	t0, -20(sp)	! line 482
	mv	zero, t0	! line 482
	lw	t6, -8(sp)	! line 482
	fsw	f0, -24(sp)	! line 482
	fmv	f0, t0	! line 482
	subi	sp, sp, 32	! line 482
	sw	ra, 0(sp)	! line 482
	lw	tmp, 0(t6)	! line 482
	jalr	ra, tmp, 0	! line 482
	lw	ra, 0(sp)	! line 482
	addi	sp, sp, 32	! line 482
	lw	t0, -24(sp)	! line 483
	mv	zero, t0	! line 483
	lw	t6, -16(sp)	! line 483
	fsw	f0, -28(sp)	! line 483
	fmv	f0, t0	! line 483
	subi	sp, sp, 32	! line 483
	sw	ra, 0(sp)	! line 483
	lw	tmp, 0(t6)	! line 483
	jalr	ra, tmp, 0	! line 483
	lw	ra, 0(sp)	! line 483
	addi	sp, sp, 32	! line 483
	flw	f1, -28(sp)	! line 484
	fmul	f0, f1, f0	! line 484
	lw	t0, -12(sp)	! line 484
	fsw	f0, 0(t0)	! line 484
	flw	f0, -24(sp)	! line 485
	mv	zero, f0	! line 485
	lw	t6, -8(sp)	! line 485
	subi	sp, sp, 32	! line 485
	sw	ra, 0(sp)	! line 485
	lw	tmp, 0(t6)	! line 485
	jalr	ra, tmp, 0	! line 485
	lw	ra, 0(sp)	! line 485
	addi	sp, sp, 32	! line 485
	flw	f1, -28(sp)	! line 486
	fmul	f0, f1, f0	! line 486
	lw	t0, -12(sp)	! line 486
	fsw	f0, 8(t0)	! line 486
	read_float f0	! line 487
	lw	t0, -4(sp)	! line 487
	fsw	f0, 0(t0)	! line 487
	ret
rotate_quadratic_matrix.2661:
	lw	t2, 8(t6)	! line 0
	lw	t6, 4(t6)	! line 0
	flw	f0, 0(t1)	! line 497
	mv	zero, f0	! line 497
	sw	t0, -4(sp)	! line 497
	sw	t6, -8(sp)	! line 497
	sw	t2, -12(sp)	! line 497
	sw	t1, -16(sp)	! line 497
	subi	sp, sp, 24	! line 497
	sw	ra, 0(sp)	! line 497
	lw	tmp, 0(t6)	! line 497
	jalr	ra, tmp, 0	! line 497
	lw	ra, 0(sp)	! line 497
	addi	sp, sp, 24	! line 497
	lw	t0, -16(sp)	! line 498
	flw	f1, 0(t0)	! line 498
	mv	zero, f1	! line 498
	lw	t6, -12(sp)	! line 498
	fsw	f0, -20(sp)	! line 498
	fmv	f0, f1	! line 498
	subi	sp, sp, 24	! line 498
	sw	ra, 0(sp)	! line 498
	lw	tmp, 0(t6)	! line 498
	jalr	ra, tmp, 0	! line 498
	lw	ra, 0(sp)	! line 498
	addi	sp, sp, 24	! line 498
	lw	t0, -16(sp)	! line 499
	flw	f1, 4(t0)	! line 499
	mv	zero, f1	! line 499
	lw	t6, -8(sp)	! line 499
	fsw	f0, -24(sp)	! line 499
	fmv	f0, f1	! line 499
	subi	sp, sp, 32	! line 499
	sw	ra, 0(sp)	! line 499
	lw	tmp, 0(t6)	! line 499
	jalr	ra, tmp, 0	! line 499
	lw	ra, 0(sp)	! line 499
	addi	sp, sp, 32	! line 499
	lw	t0, -16(sp)	! line 500
	flw	f1, 4(t0)	! line 500
	mv	zero, f1	! line 500
	lw	t6, -12(sp)	! line 500
	fsw	f0, -28(sp)	! line 500
	fmv	f0, f1	! line 500
	subi	sp, sp, 32	! line 500
	sw	ra, 0(sp)	! line 500
	lw	tmp, 0(t6)	! line 500
	jalr	ra, tmp, 0	! line 500
	lw	ra, 0(sp)	! line 500
	addi	sp, sp, 32	! line 500
	lw	t0, -16(sp)	! line 501
	flw	f1, 8(t0)	! line 501
	mv	zero, f1	! line 501
	lw	t6, -8(sp)	! line 501
	fsw	f0, -32(sp)	! line 501
	fmv	f0, f1	! line 501
	subi	sp, sp, 40	! line 501
	sw	ra, 0(sp)	! line 501
	lw	tmp, 0(t6)	! line 501
	jalr	ra, tmp, 0	! line 501
	lw	ra, 0(sp)	! line 501
	addi	sp, sp, 40	! line 501
	lw	t0, -16(sp)	! line 502
	flw	f1, 8(t0)	! line 502
	mv	zero, f1	! line 502
	lw	t6, -12(sp)	! line 502
	fsw	f0, -36(sp)	! line 502
	fmv	f0, f1	! line 502
	subi	sp, sp, 40	! line 502
	sw	ra, 0(sp)	! line 502
	lw	tmp, 0(t6)	! line 502
	jalr	ra, tmp, 0	! line 502
	lw	ra, 0(sp)	! line 502
	addi	sp, sp, 40	! line 502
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
	la	tmp, l.6147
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
	lw	t0, -16(sp)	! line 529
	fsw	f12, 0(t0)	! line 529
	la	tmp, l.6147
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
	la	tmp, l.6147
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
	bne	t3, t4, beq_else.9943	! line 539-615
	li	t0, 0	! line 615
	ret
beq_else.9943:
	read_int t4	! line 541
	read_int t5	! line 542
	read_int t6	! line 543
	li	s0, 3	! line 545
	la	tmp, l.6163
	flw	f0, 0(tmp)	! line 545
	mv	zero, s0	! line 545
	mv	zero, f0	! line 545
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
	la	tmp, l.6163
	flw	f0, 0(tmp)	! line 550
	mv	zero, t1	! line 550
	mv	zero, f0	! line 550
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
	la	tmp, l.6163
	flw	f0, 0(tmp)	! line 557
	mv	zero, t2	! line 557
	mv	zero, f0	! line 557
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
	la	tmp, l.6163
	flw	f0, 0(tmp)	! line 561
	mv	zero, t1	! line 561
	mv	zero, f0	! line 561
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
	la	tmp, l.6163
	flw	f0, 0(tmp)	! line 566
	mv	zero, t1	! line 566
	mv	zero, f0	! line 566
	sw	t0, -48(sp)	! line 566
	mv	tmp, ra	! line 566
	mv	t0, t1	! line 566
	subi	sp, sp, 56	! line 566
	sw	ra, 0(sp)	! line 566
	jal	ra, min_caml_create_float_array	! line 566
	lw	ra, 0(sp)	! line 566
	addi	sp, sp, 56	! line 566
	lw	t1, -28(sp)	! line 567-573
	bne	t1, zero, beq_else.9944	! line 567-573
	jal	%zero, beq_cont.9945	! line 567-573
beq_else.9944:
	read_float f0	! line 569
	mv	zero, f0	! line 569
	sw	t0, -52(sp)	! line 569
	mv	tmp, ra	! line 569
	subi	sp, sp, 56	! line 569
	sw	ra, 0(sp)	! line 569
	jal	ra, rad.2655	! line 569
	lw	ra, 0(sp)	! line 569
	addi	sp, sp, 56	! line 569
	lw	t0, -52(sp)	! line 569
	fsw	f0, 0(t0)	! line 569
	read_float f0	! line 570
	mv	zero, f0	! line 570
	mv	tmp, ra	! line 570
	subi	sp, sp, 56	! line 570
	sw	ra, 0(sp)	! line 570
	jal	ra, rad.2655	! line 570
	lw	ra, 0(sp)	! line 570
	addi	sp, sp, 56	! line 570
	lw	t0, -52(sp)	! line 570
	fsw	f0, 4(t0)	! line 570
	read_float f0	! line 571
	mv	zero, f0	! line 571
	mv	tmp, ra	! line 571
	subi	sp, sp, 56	! line 571
	sw	ra, 0(sp)	! line 571
	jal	ra, rad.2655	! line 571
	lw	ra, 0(sp)	! line 571
	addi	sp, sp, 56	! line 571
	lw	t0, -52(sp)	! line 571
	fsw	f0, 8(t0)	! line 571
beq_cont.9945:
	li	t1, 2	! line 578
	lw	t2, -24(sp)	! line 578
	bne	t2, t1, beq_else.9946	! line 578
	li	t1, 1	! line 578
	jal	%zero, beq_cont.9947	! line 578
beq_else.9946:
	lw	t1, -40(sp)	! line 578
beq_cont.9947:
	li	t3, 4	! line 579
	la	tmp, l.6163
	flw	f0, 0(tmp)	! line 579
	mv	zero, t3	! line 579
	mv	zero, f0	! line 579
	sw	t1, -56(sp)	! line 579
	sw	t0, -52(sp)	! line 579
	mv	tmp, ra	! line 579
	mv	t0, t3	! line 579
	subi	sp, sp, 64	! line 579
	sw	ra, 0(sp)	! line 579
	jal	ra, min_caml_create_float_array	! line 579
	lw	ra, 0(sp)	! line 579
	addi	sp, sp, 64	! line 579
	mv	t1, hp	! line 582-588
	addi	hp, hp, 48	! line 582-588
	sw	t0, 40(t1)	! line 582-588
	lw	t0, -52(sp)	! line 582-588
	sw	t0, 36(t1)	! line 582-588
	lw	t2, -48(sp)	! line 582-588
	sw	t2, 32(t1)	! line 582-588
	lw	t2, -44(sp)	! line 582-588
	sw	t2, 28(t1)	! line 582-588
	lw	t2, -56(sp)	! line 582-588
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
	bne	t4, t1, beq_else.9948	! line 592-605
	flw	f0, 0(t2)	! line 595
	fiszero	t1, f0	! line 596
	bne	t1, zero, beq_else.9950	! line 596
	mv	zero, f0	! line 596
	fsw	f0, -60(sp)	! line 596
	mv	tmp, ra	! line 596
	subi	sp, sp, 64	! line 596
	sw	ra, 0(sp)	! line 596
	jal	ra, sgn.2538	! line 596
	lw	ra, 0(sp)	! line 596
	addi	sp, sp, 64	! line 596
	flw	f1, -60(sp)	! line 596
	fsqr	f1, f1	! line 596
	finv	f1, f1	! line 596
	fmul	f0, f0, f1	! line 596
	jal	%zero, beq_cont.9951	! line 596
beq_else.9950:
	la	tmp, l.6163
	flw	f0, 0(tmp)	! line 596
beq_cont.9951:
	lw	t0, -32(sp)	! line 596
	fsw	f0, 0(t0)	! line 596
	flw	f0, 4(t0)	! line 597
	fiszero	t1, f0	! line 598
	bne	t1, zero, beq_else.9952	! line 598
	mv	zero, f0	! line 598
	fsw	f0, -64(sp)	! line 598
	mv	tmp, ra	! line 598
	subi	sp, sp, 72	! line 598
	sw	ra, 0(sp)	! line 598
	jal	ra, sgn.2538	! line 598
	lw	ra, 0(sp)	! line 598
	addi	sp, sp, 72	! line 598
	flw	f1, -64(sp)	! line 598
	fsqr	f1, f1	! line 598
	finv	f1, f1	! line 598
	fmul	f0, f0, f1	! line 598
	jal	%zero, beq_cont.9953	! line 598
beq_else.9952:
	la	tmp, l.6163
	flw	f0, 0(tmp)	! line 598
beq_cont.9953:
	lw	t0, -32(sp)	! line 598
	fsw	f0, 4(t0)	! line 598
	flw	f0, 8(t0)	! line 599
	fiszero	t1, f0	! line 600
	bne	t1, zero, beq_else.9954	! line 600
	mv	zero, f0	! line 600
	fsw	f0, -68(sp)	! line 600
	mv	tmp, ra	! line 600
	subi	sp, sp, 72	! line 600
	sw	ra, 0(sp)	! line 600
	jal	ra, sgn.2538	! line 600
	lw	ra, 0(sp)	! line 600
	addi	sp, sp, 72	! line 600
	flw	f1, -68(sp)	! line 600
	fsqr	f1, f1	! line 600
	finv	f1, f1	! line 600
	fmul	f0, f0, f1	! line 600
	jal	%zero, beq_cont.9955	! line 600
beq_else.9954:
	la	tmp, l.6163
	flw	f0, 0(tmp)	! line 600
beq_cont.9955:
	lw	t0, -32(sp)	! line 600
	fsw	f0, 8(t0)	! line 600
	jal	%zero, beq_cont.9949	! line 592-605
beq_else.9948:
	li	t1, 2	! line 602
	bne	t4, t1, beq_else.9956	! line 602-605
	lw	t1, -40(sp)	! line 604
	xori	t1, t1, 1	! line 604
	mv	zero, t2	! line 604
	mv	zero, t1	! line 604
	mv	tmp, ra	! line 604
	mv	t0, t2	! line 604
	subi	sp, sp, 72	! line 604
	sw	ra, 0(sp)	! line 604
	jal	ra, vecunit_sgn.2559	! line 604
	lw	ra, 0(sp)	! line 604
	addi	sp, sp, 72	! line 604
	jal	%zero, beq_cont.9957	! line 602-605
beq_else.9956:
beq_cont.9957:
beq_cont.9949:
	lw	t0, -28(sp)	! line 608-610
	bne	t0, zero, beq_else.9958	! line 608-610
	jal	%zero, beq_cont.9959	! line 608-610
beq_else.9958:
	lw	t0, -32(sp)	! line 609
	mv	zero, t0	! line 609
	lw	t1, -52(sp)	! line 609
	mv	zero, t1	! line 609
	lw	t6, -4(sp)	! line 609
	subi	sp, sp, 72	! line 609
	sw	ra, 0(sp)	! line 609
	lw	tmp, 0(t6)	! line 609
	jalr	ra, tmp, 0	! line 609
	lw	ra, 0(sp)	! line 609
	addi	sp, sp, 72	! line 609
beq_cont.9959:
	li	t0, 1	! line 612
	ret
read_object.2666:
	lw	t1, 8(t6)	! line 0
	lw	t2, 4(t6)	! line 0
	li	t3, 60	! line 620
	blt	t0, t3, bge_else.9960	! line 620-625
	ret
bge_else.9960:
	mv	zero, t0	! line 621
	sw	t6, -4(sp)	! line 621
	sw	t2, -8(sp)	! line 621
	sw	t0, -12(sp)	! line 621
	mv	t6, t1	! line 621
	subi	sp, sp, 16	! line 621
	sw	ra, 0(sp)	! line 621
	lw	tmp, 0(t6)	! line 621
	jalr	ra, tmp, 0	! line 621
	lw	ra, 0(sp)	! line 621
	addi	sp, sp, 16	! line 621
	bne	t0, zero, beq_else.9962	! line 621-624
	lw	t0, -8(sp)	! line 624
	lw	t1, -12(sp)	! line 624
	sw	t1, 0(t0)	! line 624
	ret
beq_else.9962:
	lw	t0, -12(sp)	! line 622
	addi	t0, t0, 1	! line 622
	mv	zero, t0	! line 622
	lw	t6, -4(sp)	! line 622
	lw	tmp, 0(t6)	! line 622
	jalr	%zero, tmp, 0	! line 622
read_all_object.2668:
	lw	t6, 4(t6)	! line 0
	mv	t0, zero	! line 629
	lw	tmp, 0(t6)	! line 629
	jalr	%zero, tmp, 0	! line 629
read_net_item.2670:
	read_int t1	! line 636
	li	t2, -1	! line 637
	bne	t1, t2, beq_else.9964	! line 637-640
	addi	t0, t0, 1	! line 637
	mv	zero, t0	! line 637
	mv	zero, t2	! line 637
	mv	t1, t2	! line 637
	jal	%zero, 	min_caml_create_array	! line 637
beq_else.9964:
	addi	t2, t0, 1	! line 639
	mv	zero, t2	! line 639
	sw	t1, -4(sp)	! line 639
	sw	t0, -8(sp)	! line 639
	mv	tmp, ra	! line 639
	mv	t0, t2	! line 639
	subi	sp, sp, 16	! line 639
	sw	ra, 0(sp)	! line 639
	jal	ra, read_net_item.2670	! line 639
	lw	ra, 0(sp)	! line 639
	addi	sp, sp, 16	! line 639
	lw	t1, -8(sp)	! line 640
	slli	t1, t1, 2	! line 640
	add	t1, t0, t1	! line 640
	lw	t2, -4(sp)	! line 640
	sw	t2, 0(t1)	! line 640
	ret
read_or_network.2672:
	sw	t0, -4(sp)	! line 644
	mv	tmp, ra	! line 644
	mv	t0, zero	! line 644
	subi	sp, sp, 8	! line 644
	sw	ra, 0(sp)	! line 644
	jal	ra, read_net_item.2670	! line 644
	lw	ra, 0(sp)	! line 644
	addi	sp, sp, 8	! line 644
	mv	t1, t0	! line 644
	lw	t0, 0(t1)	! line 645
	li	t2, -1	! line 645
	bne	t0, t2, beq_else.9965	! line 645-649
	lw	t0, -4(sp)	! line 646
	addi	t0, t0, 1	! line 646
	mv	zero, t0	! line 646
	mv	zero, t1	! line 646
	jal	%zero, 	min_caml_create_array	! line 646
beq_else.9965:
	lw	t0, -4(sp)	! line 648
	addi	t2, t0, 1	! line 648
	mv	zero, t2	! line 648
	sw	t1, -8(sp)	! line 648
	mv	tmp, ra	! line 648
	mv	t0, t2	! line 648
	subi	sp, sp, 16	! line 648
	sw	ra, 0(sp)	! line 648
	jal	ra, read_or_network.2672	! line 648
	lw	ra, 0(sp)	! line 648
	addi	sp, sp, 16	! line 648
	lw	t1, -4(sp)	! line 649
	slli	t1, t1, 2	! line 649
	add	t1, t0, t1	! line 649
	lw	t2, -8(sp)	! line 649
	sw	t2, 0(t1)	! line 649
	ret
read_and_network.2674:
	lw	t1, 4(t6)	! line 0
	sw	t6, -4(sp)	! line 653
	sw	t1, -8(sp)	! line 653
	sw	t0, -12(sp)	! line 653
	mv	tmp, ra	! line 653
	mv	t0, zero	! line 653
	subi	sp, sp, 16	! line 653
	sw	ra, 0(sp)	! line 653
	jal	ra, read_net_item.2670	! line 653
	lw	ra, 0(sp)	! line 653
	addi	sp, sp, 16	! line 653
	lw	t1, 0(t0)	! line 654
	li	t2, -1	! line 654
	bne	t1, t2, beq_else.9966	! line 654-658
	ret
beq_else.9966:
	lw	t1, -12(sp)	! line 656
	slli	t2, t1, 2	! line 656
	lw	t3, -8(sp)	! line 656
	add	t2, t3, t2	! line 656
	sw	t0, 0(t2)	! line 656
	addi	t0, t1, 1	! line 657
	mv	zero, t0	! line 657
	lw	t6, -4(sp)	! line 657
	lw	tmp, 0(t6)	! line 657
	jalr	%zero, tmp, 0	! line 657
read_parameter.2676:
	lw	t0, 20(t6)	! line 0
	lw	t1, 16(t6)	! line 0
	lw	t2, 12(t6)	! line 0
	lw	t3, 8(t6)	! line 0
	lw	t4, 4(t6)	! line 0
	sw	t4, -4(sp)	! line 663
	sw	t2, -8(sp)	! line 663
	sw	t3, -12(sp)	! line 663
	sw	t1, -16(sp)	! line 663
	mv	t6, t0	! line 663
	subi	sp, sp, 24	! line 663
	sw	ra, 0(sp)	! line 663
	lw	tmp, 0(t6)	! line 663
	jalr	ra, tmp, 0	! line 663
	lw	ra, 0(sp)	! line 663
	addi	sp, sp, 24	! line 663
	lw	t6, -16(sp)	! line 664
	subi	sp, sp, 24	! line 664
	sw	ra, 0(sp)	! line 664
	lw	tmp, 0(t6)	! line 664
	jalr	ra, tmp, 0	! line 664
	lw	ra, 0(sp)	! line 664
	addi	sp, sp, 24	! line 664
	lw	t6, -12(sp)	! line 665
	subi	sp, sp, 24	! line 665
	sw	ra, 0(sp)	! line 665
	lw	tmp, 0(t6)	! line 665
	jalr	ra, tmp, 0	! line 665
	lw	ra, 0(sp)	! line 665
	addi	sp, sp, 24	! line 665
	lw	t6, -8(sp)	! line 666
	mv	t0, zero	! line 666
	subi	sp, sp, 24	! line 666
	sw	ra, 0(sp)	! line 666
	lw	tmp, 0(t6)	! line 666
	jalr	ra, tmp, 0	! line 666
	lw	ra, 0(sp)	! line 666
	addi	sp, sp, 24	! line 666
	mv	tmp, ra	! line 667
	mv	t0, zero	! line 667
	subi	sp, sp, 24	! line 667
	sw	ra, 0(sp)	! line 667
	jal	ra, read_or_network.2672	! line 667
	lw	ra, 0(sp)	! line 667
	addi	sp, sp, 24	! line 667
	lw	t1, -4(sp)	! line 667
	sw	t0, 0(t1)	! line 667
	ret
solver_rect_surface.2678:
	lw	t5, 4(t6)	! line 0
	slli	t6, t2, 2	! line 678
	add	t6, t1, t6	! line 678
	flw	f3, 0(t6)	! line 678
	fiszero	t6, f3	! line 678
	bne	t6, zero, beq_else.9969	! line 678-687
	mv	zero, t0	! line 679
	sw	t5, -4(sp)	! line 679
	fsw	f2, -8(sp)	! line 679
	sw	t4, -12(sp)	! line 679
	fsw	f1, -16(sp)	! line 679
	sw	t3, -20(sp)	! line 679
	fsw	f0, -24(sp)	! line 679
	sw	t1, -28(sp)	! line 679
	sw	t2, -32(sp)	! line 679
	sw	t0, -36(sp)	! line 679
	mv	tmp, ra	! line 679
	subi	sp, sp, 40	! line 679
	sw	ra, 0(sp)	! line 679
	jal	ra, o_param_abc.2600	! line 679
	lw	ra, 0(sp)	! line 679
	addi	sp, sp, 40	! line 679
	lw	t1, -36(sp)	! line 680
	mv	zero, t1	! line 680
	sw	t0, -40(sp)	! line 680
	mv	tmp, ra	! line 680
	mv	t0, t1	! line 680
	subi	sp, sp, 48	! line 680
	sw	ra, 0(sp)	! line 680
	jal	ra, o_isinvert.2590	! line 680
	lw	ra, 0(sp)	! line 680
	addi	sp, sp, 48	! line 680
	lw	t1, -32(sp)	! line 680
	slli	t2, t1, 2	! line 680
	lw	t3, -28(sp)	! line 680
	add	t2, t3, t2	! line 680
	flw	f0, 0(t2)	! line 680
	fisneg	t2, f0	! line 680
	xor	t0, t0, t2	! line 680
	slli	t2, t1, 2	! line 680
	lw	t4, -40(sp)	! line 680
	add	t2, t4, t2	! line 680
	flw	f0, 0(t2)	! line 680
	mv	zero, t0	! line 680
	mv	zero, f0	! line 680
	mv	tmp, ra	! line 680
	subi	sp, sp, 48	! line 680
	sw	ra, 0(sp)	! line 680
	jal	ra, fneg_cond.2540	! line 680
	lw	ra, 0(sp)	! line 680
	addi	sp, sp, 48	! line 680
	flw	f1, -24(sp)	! line 682
	fsub	f0, f0, f1	! line 682
	lw	t0, -32(sp)	! line 682
	slli	t0, t0, 2	! line 682
	lw	t1, -28(sp)	! line 682
	add	t0, t1, t0	! line 682
	flw	f1, 0(t0)	! line 682
	finv	f1, f1	! line 682
	fmul	f0, f0, f1	! line 682
	lw	t0, -20(sp)	! line 683
	slli	t2, t0, 2	! line 683
	add	t2, t1, t2	! line 683
	flw	f1, 0(t2)	! line 683
	fmul	f1, f1, f0	! line 683
	flw	f2, -16(sp)	! line 683
	fadd	f1, f1, f2	! line 683
	fabs	f1, f1	! line 683
	slli	t0, t0, 2	! line 683
	lw	t2, -40(sp)	! line 683
	add	t0, t2, t0	! line 683
	flw	f2, 0(t0)	! line 683
	fless	t0, f1, f2	! line 683
	bne	t0, zero, beq_else.9970	! line 683-687
	li	t0, 0	! line 687
	ret
beq_else.9970:
	lw	t0, -12(sp)	! line 684
	slli	t3, t0, 2	! line 684
	add	t1, t1, t3	! line 684
	flw	f1, 0(t1)	! line 684
	fmul	f1, f1, f0	! line 684
	flw	f2, -8(sp)	! line 684
	fadd	f1, f1, f2	! line 684
	fabs	f1, f1	! line 684
	slli	t0, t0, 2	! line 684
	add	t0, t2, t0	! line 684
	flw	f2, 0(t0)	! line 684
	fless	t0, f1, f2	! line 684
	bne	t0, zero, beq_else.9971	! line 684-686
	li	t0, 0	! line 686
	ret
beq_else.9971:
	lw	t0, -4(sp)	! line 685
	fsw	f0, 0(t0)	! line 685
	li	t0, 1	! line 685
	ret
beq_else.9969:
	li	t0, 0	! line 678
	ret
solver_rect.2687:
	lw	t6, 4(t6)	! line 0
	li	t3, 1	! line 693
	li	t4, 2	! line 693
	mv	zero, t0	! line 693
	mv	zero, t1	! line 693
	mv	zero, f0	! line 693
	mv	zero, f1	! line 693
	mv	zero, f2	! line 693
	mv	zero, t3	! line 693
	mv	zero, t4	! line 693
	sw	t6, -4(sp)	! line 693
	fsw	f0, -8(sp)	! line 693
	fsw	f2, -12(sp)	! line 693
	fsw	f1, -16(sp)	! line 693
	sw	t1, -20(sp)	! line 693
	sw	t0, -24(sp)	! line 693
	mv	t2, zero	! line 693
	subi	sp, sp, 32	! line 693
	sw	ra, 0(sp)	! line 693
	lw	tmp, 0(t6)	! line 693
	jalr	ra, tmp, 0	! line 693
	lw	ra, 0(sp)	! line 693
	addi	sp, sp, 32	! line 693
	bne	t0, zero, beq_else.9972	! line 693-696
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
	lw	t6, -4(sp)	! line 694
	mv	t4, zero	! line 694
	subi	sp, sp, 32	! line 694
	sw	ra, 0(sp)	! line 694
	lw	tmp, 0(t6)	! line 694
	jalr	ra, tmp, 0	! line 694
	lw	ra, 0(sp)	! line 694
	addi	sp, sp, 32	! line 694
	bne	t0, zero, beq_else.9973	! line 694-696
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
	lw	t6, -4(sp)	! line 695
	mv	t3, zero	! line 695
	subi	sp, sp, 32	! line 695
	sw	ra, 0(sp)	! line 695
	lw	tmp, 0(t6)	! line 695
	jalr	ra, tmp, 0	! line 695
	lw	ra, 0(sp)	! line 695
	addi	sp, sp, 32	! line 695
	bne	t0, zero, beq_else.9974	! line 695-696
	li	t0, 0	! line 696
	ret
beq_else.9974:
	li	t0, 3	! line 695
	ret
beq_else.9973:
	li	t0, 2	! line 694
	ret
beq_else.9972:
	li	t0, 1	! line 693
	ret
solver_surface.2693:
	lw	t2, 4(t6)	! line 0
	mv	zero, t0	! line 704
	sw	t2, -4(sp)	! line 704
	fsw	f2, -8(sp)	! line 704
	fsw	f1, -12(sp)	! line 704
	fsw	f0, -16(sp)	! line 704
	sw	t1, -20(sp)	! line 704
	mv	tmp, ra	! line 704
	subi	sp, sp, 24	! line 704
	sw	ra, 0(sp)	! line 704
	jal	ra, o_param_abc.2600	! line 704
	lw	ra, 0(sp)	! line 704
	addi	sp, sp, 24	! line 704
	mv	t1, t0	! line 704
	lw	t0, -20(sp)	! line 705
	mv	zero, t0	! line 705
	mv	zero, t1	! line 705
	sw	t1, -24(sp)	! line 705
	mv	tmp, ra	! line 705
	subi	sp, sp, 32	! line 705
	sw	ra, 0(sp)	! line 705
	jal	ra, veciprod.2562	! line 705
	lw	ra, 0(sp)	! line 705
	addi	sp, sp, 32	! line 705
	fispos	t0, f0	! line 706
	bne	t0, zero, beq_else.9975	! line 706-709
	li	t0, 0	! line 709
	ret
beq_else.9975:
	lw	t0, -24(sp)	! line 707
	mv	zero, t0	! line 707
	lw	t1, -16(sp)	! line 707
	mv	zero, t1	! line 707
	flw	f1, -12(sp)	! line 707
	mv	zero, f1	! line 707
	flw	f2, -8(sp)	! line 707
	mv	zero, f2	! line 707
	fsw	f0, -28(sp)	! line 707
	mv	tmp, ra	! line 707
	fmv	f0, t1	! line 707
	subi	sp, sp, 32	! line 707
	sw	ra, 0(sp)	! line 707
	jal	ra, veciprod2.2565	! line 707
	lw	ra, 0(sp)	! line 707
	addi	sp, sp, 32	! line 707
	fneg	f0, f0	! line 707
	flw	f1, -28(sp)	! line 707
	finv	f1, f1	! line 707
	fmul	f0, f0, f1	! line 707
	lw	t0, -4(sp)	! line 707
	fsw	f0, 0(t0)	! line 707
	li	t0, 1	! line 708
	ret
quadratic.2699:
	fsqr	f3, f0	! line 717
	mv	zero, t0	! line 717
	fsw	f0, -4(sp)	! line 717
	fsw	f2, -8(sp)	! line 717
	sw	t0, -12(sp)	! line 717
	fsw	f1, -16(sp)	! line 717
	fsw	f3, -20(sp)	! line 717
	mv	tmp, ra	! line 717
	subi	sp, sp, 24	! line 717
	sw	ra, 0(sp)	! line 717
	jal	ra, o_param_a.2594	! line 717
	lw	ra, 0(sp)	! line 717
	addi	sp, sp, 24	! line 717
	flw	f1, -20(sp)	! line 717
	fmul	f0, f1, f0	! line 717
	flw	f1, -16(sp)	! line 717
	fsqr	f2, f1	! line 717
	lw	t0, -12(sp)	! line 717
	mv	zero, t0	! line 717
	fsw	f0, -24(sp)	! line 717
	fsw	f2, -28(sp)	! line 717
	mv	tmp, ra	! line 717
	subi	sp, sp, 32	! line 717
	sw	ra, 0(sp)	! line 717
	jal	ra, o_param_b.2596	! line 717
	lw	ra, 0(sp)	! line 717
	addi	sp, sp, 32	! line 717
	flw	f1, -28(sp)	! line 717
	fmul	f0, f1, f0	! line 717
	flw	f1, -24(sp)	! line 717
	fadd	f0, f1, f0	! line 717
	flw	f1, -8(sp)	! line 717
	fsqr	f2, f1	! line 717
	lw	t0, -12(sp)	! line 717
	mv	zero, t0	! line 717
	fsw	f0, -32(sp)	! line 717
	fsw	f2, -36(sp)	! line 717
	mv	tmp, ra	! line 717
	subi	sp, sp, 40	! line 717
	sw	ra, 0(sp)	! line 717
	jal	ra, o_param_c.2598	! line 717
	lw	ra, 0(sp)	! line 717
	addi	sp, sp, 40	! line 717
	flw	f1, -36(sp)	! line 717
	fmul	f0, f1, f0	! line 717
	flw	f1, -32(sp)	! line 717
	fadd	f0, f1, f0	! line 717
	lw	t0, -12(sp)	! line 719
	mv	zero, t0	! line 719
	fsw	f0, -40(sp)	! line 719
	mv	tmp, ra	! line 719
	subi	sp, sp, 48	! line 719
	sw	ra, 0(sp)	! line 719
	jal	ra, o_isrot.2592	! line 719
	lw	ra, 0(sp)	! line 719
	addi	sp, sp, 48	! line 719
	bne	t0, zero, beq_else.9976	! line 719-725
	flw	f0, -40(sp)	! line 720
	ret
beq_else.9976:
	flw	f0, -8(sp)	! line 723
	flw	f1, -16(sp)	! line 723
	fmul	f2, f1, f0	! line 723
	lw	t0, -12(sp)	! line 723
	mv	zero, t0	! line 723
	fsw	f2, -44(sp)	! line 723
	mv	tmp, ra	! line 723
	subi	sp, sp, 48	! line 723
	sw	ra, 0(sp)	! line 723
	jal	ra, o_param_r1.2618	! line 723
	lw	ra, 0(sp)	! line 723
	addi	sp, sp, 48	! line 723
	flw	f1, -44(sp)	! line 723
	fmul	f0, f1, f0	! line 723
	flw	f1, -40(sp)	! line 722-723
	fadd	f0, f0, f1	! line 722-723
	flw	f1, -8(sp)	! line 724
	flw	f2, -4(sp)	! line 724
	fmul	f1, f2, f1	! line 724
	lw	t0, -12(sp)	! line 724
	mv	zero, t0	! line 724
	fsw	f0, -48(sp)	! line 724
	fsw	f1, -52(sp)	! line 724
	mv	tmp, ra	! line 724
	subi	sp, sp, 56	! line 724
	sw	ra, 0(sp)	! line 724
	jal	ra, o_param_r2.2620	! line 724
	lw	ra, 0(sp)	! line 724
	addi	sp, sp, 56	! line 724
	flw	f1, -52(sp)	! line 724
	fmul	f0, f1, f0	! line 724
	flw	f1, -48(sp)	! line 722-724
	fadd	f0, f1, f0	! line 722-724
	flw	f1, -16(sp)	! line 725
	flw	f2, -4(sp)	! line 725
	fmul	f1, f2, f1	! line 725
	lw	t0, -12(sp)	! line 725
	mv	zero, t0	! line 725
	fsw	f0, -56(sp)	! line 725
	fsw	f1, -60(sp)	! line 725
	mv	tmp, ra	! line 725
	subi	sp, sp, 64	! line 725
	sw	ra, 0(sp)	! line 725
	jal	ra, o_param_r3.2622	! line 725
	lw	ra, 0(sp)	! line 725
	addi	sp, sp, 64	! line 725
	flw	f1, -60(sp)	! line 725
	fmul	f0, f1, f0	! line 725
	flw	f1, -56(sp)	! line 722-725
	fadd	f0, f1, f0	! line 722-725
	ret
bilinear.2704:
	fmul	f6, f0, f3	! line 731
	mv	zero, t0	! line 731
	fsw	f3, -4(sp)	! line 731
	fsw	f0, -8(sp)	! line 731
	fsw	f5, -12(sp)	! line 731
	fsw	f2, -16(sp)	! line 731
	sw	t0, -20(sp)	! line 731
	fsw	f4, -24(sp)	! line 731
	fsw	f1, -28(sp)	! line 731
	fsw	f6, -32(sp)	! line 731
	mv	tmp, ra	! line 731
	subi	sp, sp, 40	! line 731
	sw	ra, 0(sp)	! line 731
	jal	ra, o_param_a.2594	! line 731
	lw	ra, 0(sp)	! line 731
	addi	sp, sp, 40	! line 731
	flw	f1, -32(sp)	! line 731
	fmul	f0, f1, f0	! line 731
	flw	f1, -24(sp)	! line 732
	flw	f2, -28(sp)	! line 732
	fmul	f3, f2, f1	! line 732
	lw	t0, -20(sp)	! line 732
	mv	zero, t0	! line 732
	fsw	f0, -36(sp)	! line 732
	fsw	f3, -40(sp)	! line 732
	mv	tmp, ra	! line 732
	subi	sp, sp, 48	! line 732
	sw	ra, 0(sp)	! line 732
	jal	ra, o_param_b.2596	! line 732
	lw	ra, 0(sp)	! line 732
	addi	sp, sp, 48	! line 732
	flw	f1, -40(sp)	! line 732
	fmul	f0, f1, f0	! line 732
	flw	f1, -36(sp)	! line 731-732
	fadd	f0, f1, f0	! line 731-732
	flw	f1, -12(sp)	! line 733
	flw	f2, -16(sp)	! line 733
	fmul	f3, f2, f1	! line 733
	lw	t0, -20(sp)	! line 733
	mv	zero, t0	! line 733
	fsw	f0, -44(sp)	! line 733
	fsw	f3, -48(sp)	! line 733
	mv	tmp, ra	! line 733
	subi	sp, sp, 56	! line 733
	sw	ra, 0(sp)	! line 733
	jal	ra, o_param_c.2598	! line 733
	lw	ra, 0(sp)	! line 733
	addi	sp, sp, 56	! line 733
	flw	f1, -48(sp)	! line 733
	fmul	f0, f1, f0	! line 733
	flw	f1, -44(sp)	! line 731-733
	fadd	f0, f1, f0	! line 731-733
	lw	t0, -20(sp)	! line 735
	mv	zero, t0	! line 735
	fsw	f0, -52(sp)	! line 735
	mv	tmp, ra	! line 735
	subi	sp, sp, 56	! line 735
	sw	ra, 0(sp)	! line 735
	jal	ra, o_isrot.2592	! line 735
	lw	ra, 0(sp)	! line 735
	addi	sp, sp, 56	! line 735
	bne	t0, zero, beq_else.9977	! line 735-741
	flw	f0, -52(sp)	! line 736
	ret
beq_else.9977:
	flw	f0, -24(sp)	! line 739
	flw	f1, -16(sp)	! line 739
	fmul	f2, f1, f0	! line 739
	flw	f3, -12(sp)	! line 739
	flw	f4, -28(sp)	! line 739
	fmul	f5, f4, f3	! line 739
	fadd	f2, f2, f5	! line 739
	lw	t0, -20(sp)	! line 739
	mv	zero, t0	! line 739
	fsw	f2, -56(sp)	! line 739
	mv	tmp, ra	! line 739
	subi	sp, sp, 64	! line 739
	sw	ra, 0(sp)	! line 739
	jal	ra, o_param_r1.2618	! line 739
	lw	ra, 0(sp)	! line 739
	addi	sp, sp, 64	! line 739
	flw	f1, -56(sp)	! line 739
	fmul	f0, f1, f0	! line 739
	flw	f1, -12(sp)	! line 740
	flw	f2, -8(sp)	! line 740
	fmul	f1, f2, f1	! line 740
	flw	f3, -4(sp)	! line 740
	flw	f4, -16(sp)	! line 740
	fmul	f4, f4, f3	! line 740
	fadd	f1, f1, f4	! line 740
	lw	t0, -20(sp)	! line 740
	mv	zero, t0	! line 740
	fsw	f0, -60(sp)	! line 740
	fsw	f1, -64(sp)	! line 740
	mv	tmp, ra	! line 740
	subi	sp, sp, 72	! line 740
	sw	ra, 0(sp)	! line 740
	jal	ra, o_param_r2.2620	! line 740
	lw	ra, 0(sp)	! line 740
	addi	sp, sp, 72	! line 740
	flw	f1, -64(sp)	! line 740
	fmul	f0, f1, f0	! line 740
	flw	f1, -60(sp)	! line 739-740
	fadd	f0, f1, f0	! line 739-740
	flw	f1, -24(sp)	! line 741
	flw	f2, -8(sp)	! line 741
	fmul	f1, f2, f1	! line 741
	flw	f2, -4(sp)	! line 741
	flw	f3, -28(sp)	! line 741
	fmul	f2, f3, f2	! line 741
	fadd	f1, f1, f2	! line 741
	lw	t0, -20(sp)	! line 741
	mv	zero, t0	! line 741
	fsw	f0, -68(sp)	! line 741
	fsw	f1, -72(sp)	! line 741
	mv	tmp, ra	! line 741
	subi	sp, sp, 80	! line 741
	sw	ra, 0(sp)	! line 741
	jal	ra, o_param_r3.2622	! line 741
	lw	ra, 0(sp)	! line 741
	addi	sp, sp, 80	! line 741
	flw	f1, -72(sp)	! line 741
	fmul	f0, f1, f0	! line 741
	flw	f1, -68(sp)	! line 739-741
	fadd	f0, f1, f0	! line 739-741
	fhalf	f0, f0	! line 738-741
	flw	f1, -52(sp)	! line 738-741
	fadd	f0, f1, f0	! line 738-741
	ret
solver_second.2712:
	lw	t2, 4(t6)	! line 0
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
	fmv	f2, f5	! line 752
	fmv	f1, f4	! line 752
	fmv	f0, f3	! line 752
	subi	sp, sp, 32	! line 752
	sw	ra, 0(sp)	! line 752
	jal	ra, quadratic.2699	! line 752
	lw	ra, 0(sp)	! line 752
	addi	sp, sp, 32	! line 752
	fiszero	t0, f0	! line 754
	bne	t0, zero, beq_else.9978	! line 754-773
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
	fmv	f0, f1	! line 759
	fmv	f1, f2	! line 759
	fmv	f2, f3	! line 759
	fmv	f3, t1	! line 759
	subi	sp, sp, 32	! line 759
	sw	ra, 0(sp)	! line 759
	jal	ra, bilinear.2704	! line 759
	lw	ra, 0(sp)	! line 759
	addi	sp, sp, 32	! line 759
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
	fmv	f0, t1	! line 761
	subi	sp, sp, 40	! line 761
	sw	ra, 0(sp)	! line 761
	jal	ra, quadratic.2699	! line 761
	lw	ra, 0(sp)	! line 761
	addi	sp, sp, 40	! line 761
	lw	t0, -20(sp)	! line 762
	mv	zero, t0	! line 762
	fsw	f0, -36(sp)	! line 762
	mv	tmp, ra	! line 762
	subi	sp, sp, 40	! line 762
	sw	ra, 0(sp)	! line 762
	jal	ra, o_form.2586	! line 762
	lw	ra, 0(sp)	! line 762
	addi	sp, sp, 40	! line 762
	li	t1, 3	! line 762
	bne	t0, t1, beq_else.9979	! line 762
	la	tmp, l.6146
	flw	f0, 0(tmp)	! line 762
	flw	f1, -36(sp)	! line 762
	fsub	f0, f1, f0	! line 762
	jal	%zero, beq_cont.9980	! line 762
beq_else.9979:
	flw	f0, -36(sp)	! line 762
beq_cont.9980:
	flw	f1, -32(sp)	! line 764
	fsqr	f2, f1	! line 764
	flw	f3, -28(sp)	! line 764
	fmul	f0, f3, f0	! line 764
	fsub	f0, f2, f0	! line 764
	fispos	t0, f0	! line 766
	bne	t0, zero, beq_else.9981	! line 766-772
	li	t0, 0	! line 772
	ret
beq_else.9981:
	fsqrt	f0, f0	! line 767
	lw	t0, -20(sp)	! line 768
	mv	zero, t0	! line 768
	fsw	f0, -40(sp)	! line 768
	mv	tmp, ra	! line 768
	subi	sp, sp, 48	! line 768
	sw	ra, 0(sp)	! line 768
	jal	ra, o_isinvert.2590	! line 768
	lw	ra, 0(sp)	! line 768
	addi	sp, sp, 48	! line 768
	bne	t0, zero, beq_else.9982	! line 768
	flw	f0, -40(sp)	! line 768
	fneg	f0, f0	! line 768
	jal	%zero, beq_cont.9983	! line 768
beq_else.9982:
	flw	f0, -40(sp)	! line 768
beq_cont.9983:
	flw	f1, -32(sp)	! line 769
	fsub	f0, f0, f1	! line 769
	flw	f1, -28(sp)	! line 769
	finv	f1, f1	! line 769
	fmul	f0, f0, f1	! line 769
	lw	t0, -4(sp)	! line 769
	fsw	f0, 0(t0)	! line 769
	li	t0, 1	! line 769
	ret
beq_else.9978:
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
	mv	zero, t0	! line 780
	sw	t4, -4(sp)	! line 780
	sw	t3, -8(sp)	! line 780
	sw	t5, -12(sp)	! line 780
	sw	t1, -16(sp)	! line 780
	sw	t0, -20(sp)	! line 780
	sw	t2, -24(sp)	! line 780
	fsw	f0, -28(sp)	! line 780
	mv	tmp, ra	! line 780
	subi	sp, sp, 32	! line 780
	sw	ra, 0(sp)	! line 780
	jal	ra, o_param_x.2602	! line 780
	lw	ra, 0(sp)	! line 780
	addi	sp, sp, 32	! line 780
	flw	f1, -28(sp)	! line 780
	fsub	f0, f1, f0	! line 780
	lw	t0, -24(sp)	! line 781
	flw	f1, 4(t0)	! line 781
	lw	t1, -20(sp)	! line 781
	mv	zero, t1	! line 781
	fsw	f0, -32(sp)	! line 781
	fsw	f1, -36(sp)	! line 781
	mv	tmp, ra	! line 781
	mv	t0, t1	! line 781
	subi	sp, sp, 40	! line 781
	sw	ra, 0(sp)	! line 781
	jal	ra, o_param_y.2604	! line 781
	lw	ra, 0(sp)	! line 781
	addi	sp, sp, 40	! line 781
	flw	f1, -36(sp)	! line 781
	fsub	f0, f1, f0	! line 781
	lw	t0, -24(sp)	! line 782
	flw	f1, 8(t0)	! line 782
	lw	t0, -20(sp)	! line 782
	mv	zero, t0	! line 782
	fsw	f0, -40(sp)	! line 782
	fsw	f1, -44(sp)	! line 782
	mv	tmp, ra	! line 782
	subi	sp, sp, 48	! line 782
	sw	ra, 0(sp)	! line 782
	jal	ra, o_param_z.2606	! line 782
	lw	ra, 0(sp)	! line 782
	addi	sp, sp, 48	! line 782
	flw	f1, -44(sp)	! line 782
	fsub	f0, f1, f0	! line 782
	lw	t0, -20(sp)	! line 783
	mv	zero, t0	! line 783
	fsw	f0, -48(sp)	! line 783
	mv	tmp, ra	! line 783
	subi	sp, sp, 56	! line 783
	sw	ra, 0(sp)	! line 783
	jal	ra, o_form.2586	! line 783
	lw	ra, 0(sp)	! line 783
	addi	sp, sp, 56	! line 783
	li	t1, 1	! line 785
	bne	t0, t1, beq_else.9984	! line 785-787
	lw	t0, -20(sp)	! line 785
	mv	zero, t0	! line 785
	lw	t1, -16(sp)	! line 785
	mv	zero, t1	! line 785
	flw	f0, -32(sp)	! line 785
	mv	zero, f0	! line 785
	flw	f1, -40(sp)	! line 785
	mv	zero, f1	! line 785
	flw	f2, -48(sp)	! line 785
	mv	zero, f2	! line 785
	lw	t6, -12(sp)	! line 785
	lw	tmp, 0(t6)	! line 785
	jalr	%zero, tmp, 0	! line 785
beq_else.9984:
	li	t1, 2	! line 786
	bne	t0, t1, beq_else.9985	! line 786-787
	lw	t0, -20(sp)	! line 786
	mv	zero, t0	! line 786
	lw	t1, -16(sp)	! line 786
	mv	zero, t1	! line 786
	flw	f0, -32(sp)	! line 786
	mv	zero, f0	! line 786
	flw	f1, -40(sp)	! line 786
	mv	zero, f1	! line 786
	flw	f2, -48(sp)	! line 786
	mv	zero, f2	! line 786
	lw	t6, -8(sp)	! line 786
	lw	tmp, 0(t6)	! line 786
	jalr	%zero, tmp, 0	! line 786
beq_else.9985:
	lw	t0, -20(sp)	! line 787
	mv	zero, t0	! line 787
	lw	t1, -16(sp)	! line 787
	mv	zero, t1	! line 787
	flw	f0, -32(sp)	! line 787
	mv	zero, f0	! line 787
	flw	f1, -40(sp)	! line 787
	mv	zero, f1	! line 787
	flw	f2, -48(sp)	! line 787
	mv	zero, f2	! line 787
	lw	t6, -4(sp)	! line 787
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
	mv	zero, t0	! line 797
	sw	t3, -4(sp)	! line 797
	fsw	f0, -8(sp)	! line 797
	fsw	f1, -12(sp)	! line 797
	sw	t2, -16(sp)	! line 797
	sw	t0, -20(sp)	! line 797
	fsw	f2, -24(sp)	! line 797
	fsw	f3, -28(sp)	! line 797
	sw	t1, -32(sp)	! line 797
	fsw	f4, -36(sp)	! line 797
	mv	tmp, ra	! line 797
	subi	sp, sp, 40	! line 797
	sw	ra, 0(sp)	! line 797
	jal	ra, o_param_b.2596	! line 797
	lw	ra, 0(sp)	! line 797
	addi	sp, sp, 40	! line 797
	flw	f1, -36(sp)	! line 797
	fless	t0, f1, f0	! line 797
	bne	t0, zero, beq_else.9986	! line 797-801
	li	t0, 0	! line 801
	jal	%zero, beq_cont.9987	! line 797-801
beq_else.9986:
	lw	t0, -32(sp)	! line 798
	flw	f0, 8(t0)	! line 798
	flw	f1, -28(sp)	! line 798
	fmul	f0, f0, f1	! line 798
	flw	f2, -24(sp)	! line 798
	fadd	f0, f0, f2	! line 798
	fabs	f0, f0	! line 798
	lw	t1, -20(sp)	! line 798
	mv	zero, t1	! line 798
	fsw	f0, -40(sp)	! line 798
	mv	tmp, ra	! line 798
	mv	t0, t1	! line 798
	subi	sp, sp, 48	! line 798
	sw	ra, 0(sp)	! line 798
	jal	ra, o_param_c.2598	! line 798
	lw	ra, 0(sp)	! line 798
	addi	sp, sp, 48	! line 798
	flw	f1, -40(sp)	! line 798
	fless	t0, f1, f0	! line 798
	bne	t0, zero, beq_else.9988	! line 798-800
	li	t0, 0	! line 800
	jal	%zero, beq_cont.9989	! line 798-800
beq_else.9988:
	lw	t0, -16(sp)	! line 799
	flw	f0, 4(t0)	! line 799
	fiszero	t1, f0	! line 799
	xori	t0, t1, 1	! line 799
beq_cont.9989:
beq_cont.9987:
	bne	t0, zero, beq_else.9990	! line 796-823
	lw	t0, -16(sp)	! line 804
	flw	f0, 8(t0)	! line 804
	flw	f1, -12(sp)	! line 804
	fsub	f0, f0, f1	! line 804
	flw	f2, 12(t0)	! line 804
	fmul	f0, f0, f2	! line 804
	lw	t1, -32(sp)	! line 806
	flw	f2, 0(t1)	! line 806
	fmul	f2, f2, f0	! line 806
	flw	f3, -8(sp)	! line 806
	fadd	f2, f2, f3	! line 806
	fabs	f2, f2	! line 806
	lw	t2, -20(sp)	! line 806
	mv	zero, t2	! line 806
	fsw	f0, -44(sp)	! line 806
	fsw	f2, -48(sp)	! line 806
	mv	tmp, ra	! line 806
	mv	t0, t2	! line 806
	subi	sp, sp, 56	! line 806
	sw	ra, 0(sp)	! line 806
	jal	ra, o_param_a.2594	! line 806
	lw	ra, 0(sp)	! line 806
	addi	sp, sp, 56	! line 806
	flw	f1, -48(sp)	! line 806
	fless	t0, f1, f0	! line 806
	bne	t0, zero, beq_else.9991	! line 806-810
	li	t0, 0	! line 810
	jal	%zero, beq_cont.9992	! line 806-810
beq_else.9991:
	lw	t0, -32(sp)	! line 807
	flw	f0, 8(t0)	! line 807
	flw	f1, -44(sp)	! line 807
	fmul	f0, f0, f1	! line 807
	flw	f2, -24(sp)	! line 807
	fadd	f0, f0, f2	! line 807
	fabs	f0, f0	! line 807
	lw	t1, -20(sp)	! line 807
	mv	zero, t1	! line 807
	fsw	f0, -52(sp)	! line 807
	mv	tmp, ra	! line 807
	mv	t0, t1	! line 807
	subi	sp, sp, 56	! line 807
	sw	ra, 0(sp)	! line 807
	jal	ra, o_param_c.2598	! line 807
	lw	ra, 0(sp)	! line 807
	addi	sp, sp, 56	! line 807
	flw	f1, -52(sp)	! line 807
	fless	t0, f1, f0	! line 807
	bne	t0, zero, beq_else.9993	! line 807-809
	li	t0, 0	! line 809
	jal	%zero, beq_cont.9994	! line 807-809
beq_else.9993:
	lw	t0, -16(sp)	! line 808
	flw	f0, 12(t0)	! line 808
	fiszero	t1, f0	! line 808
	xori	t0, t1, 1	! line 808
beq_cont.9994:
beq_cont.9992:
	bne	t0, zero, beq_else.9995	! line 805-823
	lw	t0, -16(sp)	! line 813
	flw	f0, 16(t0)	! line 813
	flw	f1, -24(sp)	! line 813
	fsub	f0, f0, f1	! line 813
	flw	f1, 20(t0)	! line 813
	fmul	f0, f0, f1	! line 813
	lw	t1, -32(sp)	! line 815
	flw	f1, 0(t1)	! line 815
	fmul	f1, f1, f0	! line 815
	flw	f2, -8(sp)	! line 815
	fadd	f1, f1, f2	! line 815
	fabs	f1, f1	! line 815
	lw	t2, -20(sp)	! line 815
	mv	zero, t2	! line 815
	fsw	f0, -56(sp)	! line 815
	fsw	f1, -60(sp)	! line 815
	mv	tmp, ra	! line 815
	mv	t0, t2	! line 815
	subi	sp, sp, 64	! line 815
	sw	ra, 0(sp)	! line 815
	jal	ra, o_param_a.2594	! line 815
	lw	ra, 0(sp)	! line 815
	addi	sp, sp, 64	! line 815
	flw	f1, -60(sp)	! line 815
	fless	t0, f1, f0	! line 815
	bne	t0, zero, beq_else.9996	! line 815-819
	li	t0, 0	! line 819
	jal	%zero, beq_cont.9997	! line 815-819
beq_else.9996:
	lw	t0, -32(sp)	! line 816
	flw	f0, 4(t0)	! line 816
	flw	f1, -56(sp)	! line 816
	fmul	f0, f0, f1	! line 816
	flw	f2, -12(sp)	! line 816
	fadd	f0, f0, f2	! line 816
	fabs	f0, f0	! line 816
	lw	t0, -20(sp)	! line 816
	mv	zero, t0	! line 816
	fsw	f0, -64(sp)	! line 816
	mv	tmp, ra	! line 816
	subi	sp, sp, 72	! line 816
	sw	ra, 0(sp)	! line 816
	jal	ra, o_param_b.2596	! line 816
	lw	ra, 0(sp)	! line 816
	addi	sp, sp, 72	! line 816
	flw	f1, -64(sp)	! line 816
	fless	t0, f1, f0	! line 816
	bne	t0, zero, beq_else.9998	! line 816-818
	li	t0, 0	! line 818
	jal	%zero, beq_cont.9999	! line 816-818
beq_else.9998:
	lw	t0, -16(sp)	! line 817
	flw	f0, 20(t0)	! line 817
	fiszero	t0, f0	! line 817
	xori	t0, t0, 1	! line 817
beq_cont.9999:
beq_cont.9997:
	bne	t0, zero, beq_else.10000	! line 814-823
	li	t0, 0	! line 823
	ret
beq_else.10000:
	lw	t0, -4(sp)	! line 821
	flw	f0, -56(sp)	! line 821
	fsw	f0, 0(t0)	! line 821
	li	t0, 3	! line 821
	ret
beq_else.9995:
	lw	t0, -4(sp)	! line 812
	flw	f0, -44(sp)	! line 812
	fsw	f0, 0(t0)	! line 812
	li	t0, 2	! line 812
	ret
beq_else.9990:
	lw	t0, -4(sp)	! line 803
	flw	f0, -28(sp)	! line 803
	fsw	f0, 0(t0)	! line 803
	li	t0, 1	! line 803
	ret
solver_surface_fast.2729:
	lw	t0, 4(t6)	! line 0
	flw	f3, 0(t1)	! line 828
	fisneg	t2, f3	! line 828
	bne	t2, zero, beq_else.10001	! line 828-832
	li	t0, 0	! line 832
	ret
beq_else.10001:
	flw	f3, 4(t1)	! line 830
	fmul	f0, f3, f0	! line 830
	flw	f3, 8(t1)	! line 830
	fmul	f1, f3, f1	! line 830
	fadd	f0, f0, f1	! line 830
	flw	f1, 12(t1)	! line 830
	fmul	f1, f1, f2	! line 830
	fadd	f0, f0, f1	! line 830
	fsw	f0, 0(t0)	! line 829-830
	li	t0, 1	! line 831
	ret
solver_second_fast.2735:
	lw	t2, 4(t6)	! line 0
	flw	f3, 0(t1)	! line 838
	fiszero	t3, f3	! line 839
	bne	t3, zero, beq_else.10002	! line 839-852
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
	subi	sp, sp, 24	! line 843
	sw	ra, 0(sp)	! line 843
	jal	ra, quadratic.2699	! line 843
	lw	ra, 0(sp)	! line 843
	addi	sp, sp, 24	! line 843
	lw	t0, -20(sp)	! line 844
	mv	zero, t0	! line 844
	fsw	f0, -24(sp)	! line 844
	mv	tmp, ra	! line 844
	subi	sp, sp, 32	! line 844
	sw	ra, 0(sp)	! line 844
	jal	ra, o_form.2586	! line 844
	lw	ra, 0(sp)	! line 844
	addi	sp, sp, 32	! line 844
	li	t1, 3	! line 844
	bne	t0, t1, beq_else.10003	! line 844
	la	tmp, l.6146
	flw	f0, 0(tmp)	! line 844
	flw	f1, -24(sp)	! line 844
	fsub	f0, f1, f0	! line 844
	jal	%zero, beq_cont.10004	! line 844
beq_else.10003:
	flw	f0, -24(sp)	! line 844
beq_cont.10004:
	flw	f1, -16(sp)	! line 845
	fsqr	f2, f1	! line 845
	flw	f3, -12(sp)	! line 845
	fmul	f0, f3, f0	! line 845
	fsub	f0, f2, f0	! line 845
	fispos	t0, f0	! line 846
	bne	t0, zero, beq_else.10005	! line 846-852
	li	t0, 0	! line 852
	ret
beq_else.10005:
	lw	t0, -20(sp)	! line 847
	mv	zero, t0	! line 847
	fsw	f0, -28(sp)	! line 847
	mv	tmp, ra	! line 847
	subi	sp, sp, 32	! line 847
	sw	ra, 0(sp)	! line 847
	jal	ra, o_isinvert.2590	! line 847
	lw	ra, 0(sp)	! line 847
	addi	sp, sp, 32	! line 847
	bne	t0, zero, beq_else.10006	! line 847-850
	flw	f0, -28(sp)	! line 850
	fsqrt	f0, f0	! line 850
	flw	f1, -16(sp)	! line 850
	fsub	f0, f1, f0	! line 850
	lw	t0, -8(sp)	! line 850
	flw	f1, 16(t0)	! line 850
	fmul	f0, f0, f1	! line 850
	lw	t0, -4(sp)	! line 850
	fsw	f0, 0(t0)	! line 850
	jal	%zero, beq_cont.10007	! line 847-850
beq_else.10006:
	flw	f0, -28(sp)	! line 848
	fsqrt	f0, f0	! line 848
	flw	f1, -16(sp)	! line 848
	fadd	f0, f0, f1	! line 848
	lw	t0, -8(sp)	! line 848
	flw	f1, 16(t0)	! line 848
	fmul	f0, f0, f1	! line 848
	lw	t0, -4(sp)	! line 848
	fsw	f0, 0(t0)	! line 848
beq_cont.10007:
	li	t0, 1	! line 851
	ret
beq_else.10002:
	li	t0, 0	! line 840
	ret
solver_fast.2741:
	lw	t3, 16(t6)	! line 0
	lw	t4, 12(t6)	! line 0
	lw	t5, 8(t6)	! line 0
	lw	t6, 4(t6)	! line 0
	slli	s0, t0, 2	! line 857
	add	t6, t6, s0	! line 857
	lw	t6, 0(t6)	! line 857
	flw	f0, 0(t2)	! line 858
	mv	zero, t6	! line 858
	sw	t4, -4(sp)	! line 858
	sw	t3, -8(sp)	! line 858
	sw	t5, -12(sp)	! line 858
	sw	t0, -16(sp)	! line 858
	sw	t1, -20(sp)	! line 858
	sw	t6, -24(sp)	! line 858
	sw	t2, -28(sp)	! line 858
	fsw	f0, -32(sp)	! line 858
	mv	tmp, ra	! line 858
	mv	t0, t6	! line 858
	subi	sp, sp, 40	! line 858
	sw	ra, 0(sp)	! line 858
	jal	ra, o_param_x.2602	! line 858
	lw	ra, 0(sp)	! line 858
	addi	sp, sp, 40	! line 858
	flw	f1, -32(sp)	! line 858
	fsub	f0, f1, f0	! line 858
	lw	t0, -28(sp)	! line 859
	flw	f1, 4(t0)	! line 859
	lw	t1, -24(sp)	! line 859
	mv	zero, t1	! line 859
	fsw	f0, -36(sp)	! line 859
	fsw	f1, -40(sp)	! line 859
	mv	tmp, ra	! line 859
	mv	t0, t1	! line 859
	subi	sp, sp, 48	! line 859
	sw	ra, 0(sp)	! line 859
	jal	ra, o_param_y.2604	! line 859
	lw	ra, 0(sp)	! line 859
	addi	sp, sp, 48	! line 859
	flw	f1, -40(sp)	! line 859
	fsub	f0, f1, f0	! line 859
	lw	t0, -28(sp)	! line 860
	flw	f1, 8(t0)	! line 860
	lw	t0, -24(sp)	! line 860
	mv	zero, t0	! line 860
	fsw	f0, -44(sp)	! line 860
	fsw	f1, -48(sp)	! line 860
	mv	tmp, ra	! line 860
	subi	sp, sp, 56	! line 860
	sw	ra, 0(sp)	! line 860
	jal	ra, o_param_z.2606	! line 860
	lw	ra, 0(sp)	! line 860
	addi	sp, sp, 56	! line 860
	flw	f1, -48(sp)	! line 860
	fsub	f0, f1, f0	! line 860
	lw	t0, -20(sp)	! line 861
	mv	zero, t0	! line 861
	fsw	f0, -52(sp)	! line 861
	mv	tmp, ra	! line 861
	subi	sp, sp, 56	! line 861
	sw	ra, 0(sp)	! line 861
	jal	ra, d_const.2647	! line 861
	lw	ra, 0(sp)	! line 861
	addi	sp, sp, 56	! line 861
	lw	t1, -16(sp)	! line 862
	slli	t1, t1, 2	! line 862
	add	t0, t0, t1	! line 862
	lw	t0, 0(t0)	! line 862
	lw	t1, -24(sp)	! line 863
	mv	zero, t1	! line 863
	sw	t0, -56(sp)	! line 863
	mv	tmp, ra	! line 863
	mv	t0, t1	! line 863
	subi	sp, sp, 64	! line 863
	sw	ra, 0(sp)	! line 863
	jal	ra, o_form.2586	! line 863
	lw	ra, 0(sp)	! line 863
	addi	sp, sp, 64	! line 863
	li	t1, 1	! line 864
	bne	t0, t1, beq_else.10008	! line 864-869
	lw	t0, -20(sp)	! line 865
	mv	zero, t0	! line 865
	mv	tmp, ra	! line 865
	subi	sp, sp, 64	! line 865
	sw	ra, 0(sp)	! line 865
	jal	ra, d_vec.2645	! line 865
	lw	ra, 0(sp)	! line 865
	addi	sp, sp, 64	! line 865
	mv	t1, t0	! line 865
	lw	t0, -24(sp)	! line 865
	mv	zero, t0	! line 865
	mv	zero, t1	! line 865
	lw	t2, -56(sp)	! line 865
	mv	zero, t2	! line 865
	flw	f0, -36(sp)	! line 865
	mv	zero, f0	! line 865
	flw	f1, -44(sp)	! line 865
	mv	zero, f1	! line 865
	flw	f2, -52(sp)	! line 865
	mv	zero, f2	! line 865
	lw	t6, -12(sp)	! line 865
	lw	tmp, 0(t6)	! line 865
	jalr	%zero, tmp, 0	! line 865
beq_else.10008:
	li	t1, 2	! line 866
	bne	t0, t1, beq_else.10009	! line 866-869
	lw	t0, -24(sp)	! line 867
	mv	zero, t0	! line 867
	lw	t1, -56(sp)	! line 867
	mv	zero, t1	! line 867
	flw	f0, -36(sp)	! line 867
	mv	zero, f0	! line 867
	flw	f1, -44(sp)	! line 867
	mv	zero, f1	! line 867
	flw	f2, -52(sp)	! line 867
	mv	zero, f2	! line 867
	lw	t6, -8(sp)	! line 867
	lw	tmp, 0(t6)	! line 867
	jalr	%zero, tmp, 0	! line 867
beq_else.10009:
	lw	t0, -24(sp)	! line 869
	mv	zero, t0	! line 869
	lw	t1, -56(sp)	! line 869
	mv	zero, t1	! line 869
	flw	f0, -36(sp)	! line 869
	mv	zero, f0	! line 869
	flw	f1, -44(sp)	! line 869
	mv	zero, f1	! line 869
	flw	f2, -52(sp)	! line 869
	mv	zero, f2	! line 869
	lw	t6, -4(sp)	! line 869
	lw	tmp, 0(t6)	! line 869
	jalr	%zero, tmp, 0	! line 869
solver_surface_fast2.2745:
	lw	t0, 4(t6)	! line 0
	flw	f0, 0(t1)	! line 877
	fisneg	t3, f0	! line 877
	bne	t3, zero, beq_else.10010	! line 877-880
	li	t0, 0	! line 880
	ret
beq_else.10010:
	flw	f0, 0(t1)	! line 878
	flw	f1, 12(t2)	! line 878
	fmul	f0, f0, f1	! line 878
	fsw	f0, 0(t0)	! line 878
	li	t0, 1	! line 879
	ret
solver_second_fast2.2752:
	lw	t3, 4(t6)	! line 0
	flw	f3, 0(t1)	! line 886
	fiszero	t4, f3	! line 887
	bne	t4, zero, beq_else.10011	! line 887-899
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
	bne	t2, zero, beq_else.10012	! line 893-899
	li	t0, 0	! line 899
	ret
beq_else.10012:
	mv	zero, t0	! line 894
	sw	t3, -4(sp)	! line 894
	sw	t1, -8(sp)	! line 894
	fsw	f0, -12(sp)	! line 894
	fsw	f1, -16(sp)	! line 894
	mv	tmp, ra	! line 894
	subi	sp, sp, 24	! line 894
	sw	ra, 0(sp)	! line 894
	jal	ra, o_isinvert.2590	! line 894
	lw	ra, 0(sp)	! line 894
	addi	sp, sp, 24	! line 894
	bne	t0, zero, beq_else.10013	! line 894-897
	flw	f0, -16(sp)	! line 897
	fsqrt	f0, f0	! line 897
	flw	f1, -12(sp)	! line 897
	fsub	f0, f1, f0	! line 897
	lw	t0, -8(sp)	! line 897
	flw	f1, 16(t0)	! line 897
	fmul	f0, f0, f1	! line 897
	lw	t0, -4(sp)	! line 897
	fsw	f0, 0(t0)	! line 897
	jal	%zero, beq_cont.10014	! line 894-897
beq_else.10013:
	flw	f0, -16(sp)	! line 895
	fsqrt	f0, f0	! line 895
	flw	f1, -12(sp)	! line 895
	fadd	f0, f0, f1	! line 895
	lw	t0, -8(sp)	! line 895
	flw	f1, 16(t0)	! line 895
	fmul	f0, f0, f1	! line 895
	lw	t0, -4(sp)	! line 895
	fsw	f0, 0(t0)	! line 895
beq_cont.10014:
	li	t0, 1	! line 898
	ret
beq_else.10011:
	li	t0, 0	! line 888
	ret
solver_fast2.2759:
	lw	t2, 16(t6)	! line 0
	lw	t3, 12(t6)	! line 0
	lw	t4, 8(t6)	! line 0
	lw	t5, 4(t6)	! line 0
	slli	t6, t0, 2	! line 904
	add	t5, t5, t6	! line 904
	lw	t5, 0(t5)	! line 904
	mv	zero, t5	! line 905
	sw	t3, -4(sp)	! line 905
	sw	t2, -8(sp)	! line 905
	sw	t4, -12(sp)	! line 905
	sw	t5, -16(sp)	! line 905
	sw	t0, -20(sp)	! line 905
	sw	t1, -24(sp)	! line 905
	mv	tmp, ra	! line 905
	mv	t0, t5	! line 905
	subi	sp, sp, 32	! line 905
	sw	ra, 0(sp)	! line 905
	jal	ra, o_param_ctbl.2624	! line 905
	lw	ra, 0(sp)	! line 905
	addi	sp, sp, 32	! line 905
	flw	f0, 0(t0)	! line 906
	flw	f1, 4(t0)	! line 907
	flw	f2, 8(t0)	! line 908
	lw	t1, -24(sp)	! line 909
	mv	zero, t1	! line 909
	sw	t0, -28(sp)	! line 909
	fsw	f2, -32(sp)	! line 909
	fsw	f1, -36(sp)	! line 909
	fsw	f0, -40(sp)	! line 909
	mv	tmp, ra	! line 909
	mv	t0, t1	! line 909
	subi	sp, sp, 48	! line 909
	sw	ra, 0(sp)	! line 909
	jal	ra, d_const.2647	! line 909
	lw	ra, 0(sp)	! line 909
	addi	sp, sp, 48	! line 909
	lw	t1, -20(sp)	! line 910
	slli	t1, t1, 2	! line 910
	add	t0, t0, t1	! line 910
	lw	t0, 0(t0)	! line 910
	lw	t1, -16(sp)	! line 911
	mv	zero, t1	! line 911
	sw	t0, -44(sp)	! line 911
	mv	tmp, ra	! line 911
	mv	t0, t1	! line 911
	subi	sp, sp, 48	! line 911
	sw	ra, 0(sp)	! line 911
	jal	ra, o_form.2586	! line 911
	lw	ra, 0(sp)	! line 911
	addi	sp, sp, 48	! line 911
	li	t1, 1	! line 912
	bne	t0, t1, beq_else.10015	! line 912-917
	lw	t0, -24(sp)	! line 913
	mv	zero, t0	! line 913
	mv	tmp, ra	! line 913
	subi	sp, sp, 48	! line 913
	sw	ra, 0(sp)	! line 913
	jal	ra, d_vec.2645	! line 913
	lw	ra, 0(sp)	! line 913
	addi	sp, sp, 48	! line 913
	mv	t1, t0	! line 913
	lw	t0, -16(sp)	! line 913
	mv	zero, t0	! line 913
	mv	zero, t1	! line 913
	lw	t2, -44(sp)	! line 913
	mv	zero, t2	! line 913
	flw	f0, -40(sp)	! line 913
	mv	zero, f0	! line 913
	flw	f1, -36(sp)	! line 913
	mv	zero, f1	! line 913
	flw	f2, -32(sp)	! line 913
	mv	zero, f2	! line 913
	lw	t6, -12(sp)	! line 913
	lw	tmp, 0(t6)	! line 913
	jalr	%zero, tmp, 0	! line 913
beq_else.10015:
	li	t1, 2	! line 914
	bne	t0, t1, beq_else.10016	! line 914-917
	lw	t0, -16(sp)	! line 915
	mv	zero, t0	! line 915
	lw	t1, -44(sp)	! line 915
	mv	zero, t1	! line 915
	lw	t2, -28(sp)	! line 915
	mv	zero, t2	! line 915
	flw	f0, -40(sp)	! line 915
	mv	zero, f0	! line 915
	flw	f1, -36(sp)	! line 915
	mv	zero, f1	! line 915
	flw	f2, -32(sp)	! line 915
	mv	zero, f2	! line 915
	lw	t6, -8(sp)	! line 915
	lw	tmp, 0(t6)	! line 915
	jalr	%zero, tmp, 0	! line 915
beq_else.10016:
	lw	t0, -16(sp)	! line 917
	mv	zero, t0	! line 917
	lw	t1, -44(sp)	! line 917
	mv	zero, t1	! line 917
	lw	t2, -28(sp)	! line 917
	mv	zero, t2	! line 917
	flw	f0, -40(sp)	! line 917
	mv	zero, f0	! line 917
	flw	f1, -36(sp)	! line 917
	mv	zero, f1	! line 917
	flw	f2, -32(sp)	! line 917
	mv	zero, f2	! line 917
	lw	t6, -4(sp)	! line 917
	lw	tmp, 0(t6)	! line 917
	jalr	%zero, tmp, 0	! line 917
setup_rect_table.2762:
	li	t2, 6	! line 924
	la	tmp, l.6163
	flw	f0, 0(tmp)	! line 924
	mv	zero, t2	! line 924
	mv	zero, f0	! line 924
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
	bne	t2, zero, beq_else.10017	! line 926-933
	lw	t2, -4(sp)	! line 930
	mv	zero, t2	! line 930
	sw	t0, -12(sp)	! line 930
	mv	tmp, ra	! line 930
	mv	t0, t2	! line 930
	subi	sp, sp, 16	! line 930
	sw	ra, 0(sp)	! line 930
	jal	ra, o_isinvert.2590	! line 930
	lw	ra, 0(sp)	! line 930
	addi	sp, sp, 16	! line 930
	lw	t1, -8(sp)	! line 930
	flw	f0, 0(t1)	! line 930
	fisneg	t2, f0	! line 930
	xor	t0, t0, t2	! line 930
	lw	t2, -4(sp)	! line 930
	mv	zero, t2	! line 930
	sw	t0, -16(sp)	! line 930
	mv	tmp, ra	! line 930
	mv	t0, t2	! line 930
	subi	sp, sp, 24	! line 930
	sw	ra, 0(sp)	! line 930
	jal	ra, o_param_a.2594	! line 930
	lw	ra, 0(sp)	! line 930
	addi	sp, sp, 24	! line 930
	lw	t0, -16(sp)	! line 930
	mv	zero, t0	! line 930
	mv	zero, f0	! line 930
	mv	tmp, ra	! line 930
	subi	sp, sp, 24	! line 930
	sw	ra, 0(sp)	! line 930
	jal	ra, fneg_cond.2540	! line 930
	lw	ra, 0(sp)	! line 930
	addi	sp, sp, 24	! line 930
	lw	t0, -12(sp)	! line 930
	fsw	f0, 0(t0)	! line 930
	la	tmp, l.6146
	flw	f0, 0(tmp)	! line 932
	lw	t1, -8(sp)	! line 932
	flw	f1, 0(t1)	! line 932
	finv	f1, f1	! line 932
	fmul	f0, f0, f1	! line 932
	fsw	f0, 4(t0)	! line 932
	jal	%zero, beq_cont.10018	! line 926-933
beq_else.10017:
	la	tmp, l.6163
	flw	f0, 0(tmp)	! line 927
	fsw	f0, 4(t0)	! line 927
beq_cont.10018:
	flw	f0, 4(t1)	! line 934
	fiszero	t2, f0	! line 934
	bne	t2, zero, beq_else.10019	! line 934-939
	lw	t2, -4(sp)	! line 937
	mv	zero, t2	! line 937
	sw	t0, -12(sp)	! line 937
	mv	tmp, ra	! line 937
	mv	t0, t2	! line 937
	subi	sp, sp, 24	! line 937
	sw	ra, 0(sp)	! line 937
	jal	ra, o_isinvert.2590	! line 937
	lw	ra, 0(sp)	! line 937
	addi	sp, sp, 24	! line 937
	lw	t1, -8(sp)	! line 937
	flw	f0, 4(t1)	! line 937
	fisneg	t2, f0	! line 937
	xor	t0, t0, t2	! line 937
	lw	t2, -4(sp)	! line 937
	mv	zero, t2	! line 937
	sw	t0, -20(sp)	! line 937
	mv	tmp, ra	! line 937
	mv	t0, t2	! line 937
	subi	sp, sp, 24	! line 937
	sw	ra, 0(sp)	! line 937
	jal	ra, o_param_b.2596	! line 937
	lw	ra, 0(sp)	! line 937
	addi	sp, sp, 24	! line 937
	lw	t0, -20(sp)	! line 937
	mv	zero, t0	! line 937
	mv	zero, f0	! line 937
	mv	tmp, ra	! line 937
	subi	sp, sp, 24	! line 937
	sw	ra, 0(sp)	! line 937
	jal	ra, fneg_cond.2540	! line 937
	lw	ra, 0(sp)	! line 937
	addi	sp, sp, 24	! line 937
	lw	t0, -12(sp)	! line 937
	fsw	f0, 8(t0)	! line 937
	la	tmp, l.6146
	flw	f0, 0(tmp)	! line 938
	lw	t1, -8(sp)	! line 938
	flw	f1, 4(t1)	! line 938
	finv	f1, f1	! line 938
	fmul	f0, f0, f1	! line 938
	fsw	f0, 12(t0)	! line 938
	jal	%zero, beq_cont.10020	! line 934-939
beq_else.10019:
	la	tmp, l.6163
	flw	f0, 0(tmp)	! line 935
	fsw	f0, 12(t0)	! line 935
beq_cont.10020:
	flw	f0, 8(t1)	! line 940
	fiszero	t2, f0	! line 940
	bne	t2, zero, beq_else.10021	! line 940-945
	lw	t2, -4(sp)	! line 943
	mv	zero, t2	! line 943
	sw	t0, -12(sp)	! line 943
	mv	tmp, ra	! line 943
	mv	t0, t2	! line 943
	subi	sp, sp, 24	! line 943
	sw	ra, 0(sp)	! line 943
	jal	ra, o_isinvert.2590	! line 943
	lw	ra, 0(sp)	! line 943
	addi	sp, sp, 24	! line 943
	lw	t1, -8(sp)	! line 943
	flw	f0, 8(t1)	! line 943
	fisneg	t2, f0	! line 943
	xor	t0, t0, t2	! line 943
	lw	t2, -4(sp)	! line 943
	mv	zero, t2	! line 943
	sw	t0, -24(sp)	! line 943
	mv	tmp, ra	! line 943
	mv	t0, t2	! line 943
	subi	sp, sp, 32	! line 943
	sw	ra, 0(sp)	! line 943
	jal	ra, o_param_c.2598	! line 943
	lw	ra, 0(sp)	! line 943
	addi	sp, sp, 32	! line 943
	lw	t0, -24(sp)	! line 943
	mv	zero, t0	! line 943
	mv	zero, f0	! line 943
	mv	tmp, ra	! line 943
	subi	sp, sp, 32	! line 943
	sw	ra, 0(sp)	! line 943
	jal	ra, fneg_cond.2540	! line 943
	lw	ra, 0(sp)	! line 943
	addi	sp, sp, 32	! line 943
	lw	t0, -12(sp)	! line 943
	fsw	f0, 16(t0)	! line 943
	la	tmp, l.6146
	flw	f0, 0(tmp)	! line 944
	lw	t1, -8(sp)	! line 944
	flw	f1, 8(t1)	! line 944
	finv	f1, f1	! line 944
	fmul	f0, f0, f1	! line 944
	fsw	f0, 20(t0)	! line 944
	jal	%zero, beq_cont.10022	! line 940-945
beq_else.10021:
	la	tmp, l.6163
	flw	f0, 0(tmp)	! line 941
	fsw	f0, 20(t0)	! line 941
beq_cont.10022:
	ret
setup_surface_table.2765:
	li	t2, 4	! line 951
	la	tmp, l.6163
	flw	f0, 0(tmp)	! line 951
	mv	zero, t2	! line 951
	mv	zero, f0	! line 951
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
	mv	zero, t2	! line 953
	sw	t0, -12(sp)	! line 953
	fsw	f0, -16(sp)	! line 953
	mv	tmp, ra	! line 953
	mv	t0, t2	! line 953
	subi	sp, sp, 24	! line 953
	sw	ra, 0(sp)	! line 953
	jal	ra, o_param_a.2594	! line 953
	lw	ra, 0(sp)	! line 953
	addi	sp, sp, 24	! line 953
	flw	f1, -16(sp)	! line 953
	fmul	f0, f1, f0	! line 953
	lw	t0, -8(sp)	! line 953
	flw	f1, 4(t0)	! line 953
	lw	t1, -4(sp)	! line 953
	mv	zero, t1	! line 953
	fsw	f0, -20(sp)	! line 953
	fsw	f1, -24(sp)	! line 953
	mv	tmp, ra	! line 953
	mv	t0, t1	! line 953
	subi	sp, sp, 32	! line 953
	sw	ra, 0(sp)	! line 953
	jal	ra, o_param_b.2596	! line 953
	lw	ra, 0(sp)	! line 953
	addi	sp, sp, 32	! line 953
	flw	f1, -24(sp)	! line 953
	fmul	f0, f1, f0	! line 953
	flw	f1, -20(sp)	! line 953
	fadd	f0, f1, f0	! line 953
	lw	t0, -8(sp)	! line 953
	flw	f1, 8(t0)	! line 953
	lw	t0, -4(sp)	! line 953
	mv	zero, t0	! line 953
	fsw	f0, -28(sp)	! line 953
	fsw	f1, -32(sp)	! line 953
	mv	tmp, ra	! line 953
	subi	sp, sp, 40	! line 953
	sw	ra, 0(sp)	! line 953
	jal	ra, o_param_c.2598	! line 953
	lw	ra, 0(sp)	! line 953
	addi	sp, sp, 40	! line 953
	flw	f1, -32(sp)	! line 953
	fmul	f0, f1, f0	! line 953
	flw	f1, -28(sp)	! line 953
	fadd	f0, f1, f0	! line 953
	fispos	t0, f0	! line 955
	bne	t0, zero, beq_else.10023	! line 955-963
	la	tmp, l.6163
	flw	f0, 0(tmp)	! line 963
	lw	t0, -12(sp)	! line 963
	fsw	f0, 0(t0)	! line 963
	jal	%zero, beq_cont.10024	! line 955-963
beq_else.10023:
	la	tmp, l.6221
	flw	f1, 0(tmp)	! line 957
	finv	f2, f0	! line 957
	fmul	f1, f1, f2	! line 957
	lw	t0, -12(sp)	! line 957
	fsw	f1, 0(t0)	! line 957
	lw	t1, -4(sp)	! line 959
	mv	zero, t1	! line 959
	fsw	f0, -36(sp)	! line 959
	mv	tmp, ra	! line 959
	mv	t0, t1	! line 959
	subi	sp, sp, 40	! line 959
	sw	ra, 0(sp)	! line 959
	jal	ra, o_param_a.2594	! line 959
	lw	ra, 0(sp)	! line 959
	addi	sp, sp, 40	! line 959
	flw	f1, -36(sp)	! line 959
	finv	f2, f1	! line 959
	fmul	f0, f0, f2	! line 959
	fneg	f0, f0	! line 959
	lw	t0, -12(sp)	! line 959
	fsw	f0, 4(t0)	! line 959
	lw	t1, -4(sp)	! line 960
	mv	zero, t1	! line 960
	mv	tmp, ra	! line 960
	mv	t0, t1	! line 960
	subi	sp, sp, 40	! line 960
	sw	ra, 0(sp)	! line 960
	jal	ra, o_param_b.2596	! line 960
	lw	ra, 0(sp)	! line 960
	addi	sp, sp, 40	! line 960
	flw	f1, -36(sp)	! line 960
	finv	f2, f1	! line 960
	fmul	f0, f0, f2	! line 960
	fneg	f0, f0	! line 960
	lw	t0, -12(sp)	! line 960
	fsw	f0, 8(t0)	! line 960
	lw	t1, -4(sp)	! line 961
	mv	zero, t1	! line 961
	mv	tmp, ra	! line 961
	mv	t0, t1	! line 961
	subi	sp, sp, 40	! line 961
	sw	ra, 0(sp)	! line 961
	jal	ra, o_param_c.2598	! line 961
	lw	ra, 0(sp)	! line 961
	addi	sp, sp, 40	! line 961
	flw	f1, -36(sp)	! line 961
	finv	f1, f1	! line 961
	fmul	f0, f0, f1	! line 961
	fneg	f0, f0	! line 961
	lw	t0, -12(sp)	! line 961
	fsw	f0, 12(t0)	! line 961
beq_cont.10024:
	ret
setup_second_table.2768:
	li	t2, 5	! line 970
	la	tmp, l.6163
	flw	f0, 0(tmp)	! line 970
	mv	zero, t2	! line 970
	mv	zero, f0	! line 970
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
	mv	zero, t2	! line 972
	mv	zero, f0	! line 972
	mv	zero, f1	! line 972
	mv	zero, f2	! line 972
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
	mv	zero, t1	! line 973
	fsw	f0, -16(sp)	! line 973
	fsw	f1, -20(sp)	! line 973
	mv	tmp, ra	! line 973
	mv	t0, t1	! line 973
	subi	sp, sp, 24	! line 973
	sw	ra, 0(sp)	! line 973
	jal	ra, o_param_a.2594	! line 973
	lw	ra, 0(sp)	! line 973
	addi	sp, sp, 24	! line 973
	flw	f1, -20(sp)	! line 973
	fmul	f0, f1, f0	! line 973
	fneg	f0, f0	! line 973
	lw	t0, -8(sp)	! line 974
	flw	f1, 4(t0)	! line 974
	lw	t1, -4(sp)	! line 974
	mv	zero, t1	! line 974
	fsw	f0, -24(sp)	! line 974
	fsw	f1, -28(sp)	! line 974
	mv	tmp, ra	! line 974
	mv	t0, t1	! line 974
	subi	sp, sp, 32	! line 974
	sw	ra, 0(sp)	! line 974
	jal	ra, o_param_b.2596	! line 974
	lw	ra, 0(sp)	! line 974
	addi	sp, sp, 32	! line 974
	flw	f1, -28(sp)	! line 974
	fmul	f0, f1, f0	! line 974
	fneg	f0, f0	! line 974
	lw	t0, -8(sp)	! line 975
	flw	f1, 8(t0)	! line 975
	lw	t1, -4(sp)	! line 975
	mv	zero, t1	! line 975
	fsw	f0, -32(sp)	! line 975
	fsw	f1, -36(sp)	! line 975
	mv	tmp, ra	! line 975
	mv	t0, t1	! line 975
	subi	sp, sp, 40	! line 975
	sw	ra, 0(sp)	! line 975
	jal	ra, o_param_c.2598	! line 975
	lw	ra, 0(sp)	! line 975
	addi	sp, sp, 40	! line 975
	flw	f1, -36(sp)	! line 975
	fmul	f0, f1, f0	! line 975
	fneg	f0, f0	! line 975
	lw	t0, -12(sp)	! line 977
	flw	f1, -16(sp)	! line 977
	fsw	f1, 0(t0)	! line 977
	lw	t1, -4(sp)	! line 980
	mv	zero, t1	! line 980
	fsw	f0, -40(sp)	! line 980
	mv	tmp, ra	! line 980
	mv	t0, t1	! line 980
	subi	sp, sp, 48	! line 980
	sw	ra, 0(sp)	! line 980
	jal	ra, o_isrot.2592	! line 980
	lw	ra, 0(sp)	! line 980
	addi	sp, sp, 48	! line 980
	bne	t0, zero, beq_else.10025	! line 980-988
	lw	t0, -12(sp)	! line 985
	flw	f0, -24(sp)	! line 985
	fsw	f0, 4(t0)	! line 985
	flw	f0, -32(sp)	! line 986
	fsw	f0, 8(t0)	! line 986
	flw	f0, -40(sp)	! line 987
	fsw	f0, 12(t0)	! line 987
	jal	%zero, beq_cont.10026	! line 980-988
beq_else.10025:
	lw	t0, -8(sp)	! line 981
	flw	f0, 8(t0)	! line 981
	lw	t1, -4(sp)	! line 981
	mv	zero, t1	! line 981
	fsw	f0, -44(sp)	! line 981
	mv	tmp, ra	! line 981
	mv	t0, t1	! line 981
	subi	sp, sp, 48	! line 981
	sw	ra, 0(sp)	! line 981
	jal	ra, o_param_r2.2620	! line 981
	lw	ra, 0(sp)	! line 981
	addi	sp, sp, 48	! line 981
	flw	f1, -44(sp)	! line 981
	fmul	f0, f1, f0	! line 981
	lw	t0, -8(sp)	! line 981
	flw	f1, 4(t0)	! line 981
	lw	t1, -4(sp)	! line 981
	mv	zero, t1	! line 981
	fsw	f0, -48(sp)	! line 981
	fsw	f1, -52(sp)	! line 981
	mv	tmp, ra	! line 981
	mv	t0, t1	! line 981
	subi	sp, sp, 56	! line 981
	sw	ra, 0(sp)	! line 981
	jal	ra, o_param_r3.2622	! line 981
	lw	ra, 0(sp)	! line 981
	addi	sp, sp, 56	! line 981
	flw	f1, -52(sp)	! line 981
	fmul	f0, f1, f0	! line 981
	flw	f1, -48(sp)	! line 981
	fadd	f0, f1, f0	! line 981
	fhalf	f0, f0	! line 981
	flw	f1, -24(sp)	! line 981
	fsub	f0, f1, f0	! line 981
	lw	t0, -12(sp)	! line 981
	fsw	f0, 4(t0)	! line 981
	lw	t1, -8(sp)	! line 982
	flw	f0, 8(t1)	! line 982
	lw	t2, -4(sp)	! line 982
	mv	zero, t2	! line 982
	fsw	f0, -56(sp)	! line 982
	mv	tmp, ra	! line 982
	mv	t0, t2	! line 982
	subi	sp, sp, 64	! line 982
	sw	ra, 0(sp)	! line 982
	jal	ra, o_param_r1.2618	! line 982
	lw	ra, 0(sp)	! line 982
	addi	sp, sp, 64	! line 982
	flw	f1, -56(sp)	! line 982
	fmul	f0, f1, f0	! line 982
	lw	t0, -8(sp)	! line 982
	flw	f1, 0(t0)	! line 982
	lw	t1, -4(sp)	! line 982
	mv	zero, t1	! line 982
	fsw	f0, -60(sp)	! line 982
	fsw	f1, -64(sp)	! line 982
	mv	tmp, ra	! line 982
	mv	t0, t1	! line 982
	subi	sp, sp, 72	! line 982
	sw	ra, 0(sp)	! line 982
	jal	ra, o_param_r3.2622	! line 982
	lw	ra, 0(sp)	! line 982
	addi	sp, sp, 72	! line 982
	flw	f1, -64(sp)	! line 982
	fmul	f0, f1, f0	! line 982
	flw	f1, -60(sp)	! line 982
	fadd	f0, f1, f0	! line 982
	fhalf	f0, f0	! line 982
	flw	f1, -32(sp)	! line 982
	fsub	f0, f1, f0	! line 982
	lw	t0, -12(sp)	! line 982
	fsw	f0, 8(t0)	! line 982
	lw	t1, -8(sp)	! line 983
	flw	f0, 4(t1)	! line 983
	lw	t2, -4(sp)	! line 983
	mv	zero, t2	! line 983
	fsw	f0, -68(sp)	! line 983
	mv	tmp, ra	! line 983
	mv	t0, t2	! line 983
	subi	sp, sp, 72	! line 983
	sw	ra, 0(sp)	! line 983
	jal	ra, o_param_r1.2618	! line 983
	lw	ra, 0(sp)	! line 983
	addi	sp, sp, 72	! line 983
	flw	f1, -68(sp)	! line 983
	fmul	f0, f1, f0	! line 983
	lw	t0, -8(sp)	! line 983
	flw	f1, 0(t0)	! line 983
	lw	t0, -4(sp)	! line 983
	mv	zero, t0	! line 983
	fsw	f0, -72(sp)	! line 983
	fsw	f1, -76(sp)	! line 983
	mv	tmp, ra	! line 983
	subi	sp, sp, 80	! line 983
	sw	ra, 0(sp)	! line 983
	jal	ra, o_param_r2.2620	! line 983
	lw	ra, 0(sp)	! line 983
	addi	sp, sp, 80	! line 983
	flw	f1, -76(sp)	! line 983
	fmul	f0, f1, f0	! line 983
	flw	f1, -72(sp)	! line 983
	fadd	f0, f1, f0	! line 983
	fhalf	f0, f0	! line 983
	flw	f1, -40(sp)	! line 983
	fsub	f0, f1, f0	! line 983
	lw	t0, -12(sp)	! line 983
	fsw	f0, 12(t0)	! line 983
beq_cont.10026:
	flw	f0, -16(sp)	! line 989
	fiszero	t1, f0	! line 989
	bne	t1, zero, beq_else.10027	! line 989-991
	la	tmp, l.6146
	flw	f1, 0(tmp)	! line 990
	finv	f0, f0	! line 990
	fmul	f0, f1, f0	! line 990
	fsw	f0, 16(t0)	! line 990
	jal	%zero, beq_cont.10028	! line 989-991
beq_else.10027:
beq_cont.10028:
	ret
iter_setup_dirvec_constants.2771:
	lw	t2, 4(t6)	! line 0
	blt	t1, zero, bge_else.10029	! line 998-1011
	slli	t3, t1, 2	! line 999
	add	t2, t2, t3	! line 999
	lw	t2, 0(t2)	! line 999
	mv	zero, t0	! line 1000
	sw	t6, -4(sp)	! line 1000
	sw	t1, -8(sp)	! line 1000
	sw	t2, -12(sp)	! line 1000
	sw	t0, -16(sp)	! line 1000
	mv	tmp, ra	! line 1000
	subi	sp, sp, 24	! line 1000
	sw	ra, 0(sp)	! line 1000
	jal	ra, d_const.2647	! line 1000
	lw	ra, 0(sp)	! line 1000
	addi	sp, sp, 24	! line 1000
	lw	t1, -16(sp)	! line 1001
	mv	zero, t1	! line 1001
	sw	t0, -20(sp)	! line 1001
	mv	tmp, ra	! line 1001
	mv	t0, t1	! line 1001
	subi	sp, sp, 24	! line 1001
	sw	ra, 0(sp)	! line 1001
	jal	ra, d_vec.2645	! line 1001
	lw	ra, 0(sp)	! line 1001
	addi	sp, sp, 24	! line 1001
	lw	t1, -12(sp)	! line 1002
	mv	zero, t1	! line 1002
	sw	t0, -24(sp)	! line 1002
	mv	tmp, ra	! line 1002
	mv	t0, t1	! line 1002
	subi	sp, sp, 32	! line 1002
	sw	ra, 0(sp)	! line 1002
	jal	ra, o_form.2586	! line 1002
	lw	ra, 0(sp)	! line 1002
	addi	sp, sp, 32	! line 1002
	li	t1, 1	! line 1003
	bne	t0, t1, beq_else.10030	! line 1003-1008
	lw	t0, -24(sp)	! line 1004
	mv	zero, t0	! line 1004
	lw	t1, -12(sp)	! line 1004
	mv	zero, t1	! line 1004
	mv	tmp, ra	! line 1004
	subi	sp, sp, 32	! line 1004
	sw	ra, 0(sp)	! line 1004
	jal	ra, setup_rect_table.2762	! line 1004
	lw	ra, 0(sp)	! line 1004
	addi	sp, sp, 32	! line 1004
	lw	t1, -8(sp)	! line 1004
	slli	t2, t1, 2	! line 1004
	lw	t3, -20(sp)	! line 1004
	add	t2, t3, t2	! line 1004
	sw	t0, 0(t2)	! line 1004
	jal	%zero, beq_cont.10031	! line 1003-1008
beq_else.10030:
	li	t1, 2	! line 1005
	bne	t0, t1, beq_else.10032	! line 1005-1008
	lw	t0, -24(sp)	! line 1006
	mv	zero, t0	! line 1006
	lw	t1, -12(sp)	! line 1006
	mv	zero, t1	! line 1006
	mv	tmp, ra	! line 1006
	subi	sp, sp, 32	! line 1006
	sw	ra, 0(sp)	! line 1006
	jal	ra, setup_surface_table.2765	! line 1006
	lw	ra, 0(sp)	! line 1006
	addi	sp, sp, 32	! line 1006
	lw	t1, -8(sp)	! line 1006
	slli	t2, t1, 2	! line 1006
	lw	t3, -20(sp)	! line 1006
	add	t2, t3, t2	! line 1006
	sw	t0, 0(t2)	! line 1006
	jal	%zero, beq_cont.10033	! line 1005-1008
beq_else.10032:
	lw	t0, -24(sp)	! line 1008
	mv	zero, t0	! line 1008
	lw	t1, -12(sp)	! line 1008
	mv	zero, t1	! line 1008
	mv	tmp, ra	! line 1008
	subi	sp, sp, 32	! line 1008
	sw	ra, 0(sp)	! line 1008
	jal	ra, setup_second_table.2768	! line 1008
	lw	ra, 0(sp)	! line 1008
	addi	sp, sp, 32	! line 1008
	lw	t1, -8(sp)	! line 1008
	slli	t2, t1, 2	! line 1008
	lw	t3, -20(sp)	! line 1008
	add	t2, t3, t2	! line 1008
	sw	t0, 0(t2)	! line 1008
beq_cont.10033:
beq_cont.10031:
	subi	t1, t1, 1	! line 1010
	lw	t0, -16(sp)	! line 1010
	mv	zero, t0	! line 1010
	mv	zero, t1	! line 1010
	lw	t6, -4(sp)	! line 1010
	lw	tmp, 0(t6)	! line 1010
	jalr	%zero, tmp, 0	! line 1010
bge_else.10029:
	ret
setup_dirvec_constants.2774:
	lw	t1, 8(t6)	! line 0
	lw	t6, 4(t6)	! line 0
	lw	t1, 0(t1)	! line 1015
	subi	t1, t1, 1	! line 1015
	mv	zero, t0	! line 1015
	mv	zero, t1	! line 1015
	lw	tmp, 0(t6)	! line 1015
	jalr	%zero, tmp, 0	! line 1015
setup_startp_constants.2776:
	lw	t2, 4(t6)	! line 0
	blt	t1, zero, bge_else.10035	! line 1021-1036
	slli	t3, t1, 2	! line 1022
	add	t2, t2, t3	! line 1022
	lw	t2, 0(t2)	! line 1022
	mv	zero, t2	! line 1023
	sw	t6, -4(sp)	! line 1023
	sw	t1, -8(sp)	! line 1023
	sw	t0, -12(sp)	! line 1023
	sw	t2, -16(sp)	! line 1023
	mv	tmp, ra	! line 1023
	mv	t0, t2	! line 1023
	subi	sp, sp, 24	! line 1023
	sw	ra, 0(sp)	! line 1023
	jal	ra, o_param_ctbl.2624	! line 1023
	lw	ra, 0(sp)	! line 1023
	addi	sp, sp, 24	! line 1023
	lw	t1, -16(sp)	! line 1024
	mv	zero, t1	! line 1024
	sw	t0, -20(sp)	! line 1024
	mv	tmp, ra	! line 1024
	mv	t0, t1	! line 1024
	subi	sp, sp, 24	! line 1024
	sw	ra, 0(sp)	! line 1024
	jal	ra, o_form.2586	! line 1024
	lw	ra, 0(sp)	! line 1024
	addi	sp, sp, 24	! line 1024
	lw	t1, -12(sp)	! line 1025
	flw	f0, 0(t1)	! line 1025
	lw	t2, -16(sp)	! line 1025
	mv	zero, t2	! line 1025
	sw	t0, -24(sp)	! line 1025
	fsw	f0, -28(sp)	! line 1025
	mv	tmp, ra	! line 1025
	mv	t0, t2	! line 1025
	subi	sp, sp, 32	! line 1025
	sw	ra, 0(sp)	! line 1025
	jal	ra, o_param_x.2602	! line 1025
	lw	ra, 0(sp)	! line 1025
	addi	sp, sp, 32	! line 1025
	flw	f1, -28(sp)	! line 1025
	fsub	f0, f1, f0	! line 1025
	lw	t0, -20(sp)	! line 1025
	fsw	f0, 0(t0)	! line 1025
	lw	t1, -12(sp)	! line 1026
	flw	f0, 4(t1)	! line 1026
	lw	t2, -16(sp)	! line 1026
	mv	zero, t2	! line 1026
	fsw	f0, -32(sp)	! line 1026
	mv	tmp, ra	! line 1026
	mv	t0, t2	! line 1026
	subi	sp, sp, 40	! line 1026
	sw	ra, 0(sp)	! line 1026
	jal	ra, o_param_y.2604	! line 1026
	lw	ra, 0(sp)	! line 1026
	addi	sp, sp, 40	! line 1026
	flw	f1, -32(sp)	! line 1026
	fsub	f0, f1, f0	! line 1026
	lw	t0, -20(sp)	! line 1026
	fsw	f0, 4(t0)	! line 1026
	lw	t1, -12(sp)	! line 1027
	flw	f0, 8(t1)	! line 1027
	lw	t2, -16(sp)	! line 1027
	mv	zero, t2	! line 1027
	fsw	f0, -36(sp)	! line 1027
	mv	tmp, ra	! line 1027
	mv	t0, t2	! line 1027
	subi	sp, sp, 40	! line 1027
	sw	ra, 0(sp)	! line 1027
	jal	ra, o_param_z.2606	! line 1027
	lw	ra, 0(sp)	! line 1027
	addi	sp, sp, 40	! line 1027
	flw	f1, -36(sp)	! line 1027
	fsub	f0, f1, f0	! line 1027
	lw	t0, -20(sp)	! line 1027
	fsw	f0, 8(t0)	! line 1027
	li	t1, 2	! line 1028
	lw	t2, -24(sp)	! line 1028-1034
	bne	t2, t1, beq_else.10036	! line 1028-1034
	lw	t1, -16(sp)	! line 1030
	mv	zero, t1	! line 1030
	mv	tmp, ra	! line 1030
	mv	t0, t1	! line 1030
	subi	sp, sp, 40	! line 1030
	sw	ra, 0(sp)	! line 1030
	jal	ra, o_param_abc.2600	! line 1030
	lw	ra, 0(sp)	! line 1030
	addi	sp, sp, 40	! line 1030
	lw	t1, -20(sp)	! line 1030
	flw	f0, 0(t1)	! line 1030
	flw	f1, 4(t1)	! line 1030
	flw	f2, 8(t1)	! line 1030
	mv	zero, t0	! line 1030
	mv	zero, f0	! line 1030
	mv	zero, f1	! line 1030
	mv	zero, f2	! line 1030
	mv	tmp, ra	! line 1030
	subi	sp, sp, 40	! line 1030
	sw	ra, 0(sp)	! line 1030
	jal	ra, veciprod2.2565	! line 1030
	lw	ra, 0(sp)	! line 1030
	addi	sp, sp, 40	! line 1030
	lw	t0, -20(sp)	! line 1029-1030
	fsw	f0, 12(t0)	! line 1029-1030
	jal	%zero, beq_cont.10037	! line 1028-1034
beq_else.10036:
	blt	t1, t2, bge_else.10038	! line 1031-1034
	jal	%zero, bge_cont.10039	! line 1031-1034
bge_else.10038:
	flw	f0, 0(t0)	! line 1032
	flw	f1, 4(t0)	! line 1032
	flw	f2, 8(t0)	! line 1032
	lw	t1, -16(sp)	! line 1032
	mv	zero, t1	! line 1032
	mv	zero, f0	! line 1032
	mv	zero, f1	! line 1032
	mv	zero, f2	! line 1032
	mv	tmp, ra	! line 1032
	mv	t0, t1	! line 1032
	subi	sp, sp, 40	! line 1032
	sw	ra, 0(sp)	! line 1032
	jal	ra, quadratic.2699	! line 1032
	lw	ra, 0(sp)	! line 1032
	addi	sp, sp, 40	! line 1032
	li	t0, 3	! line 1033
	lw	t1, -24(sp)	! line 1033
	bne	t1, t0, beq_else.10040	! line 1033
	la	tmp, l.6146
	flw	f1, 0(tmp)	! line 1033
	fsub	f0, f0, f1	! line 1033
	jal	%zero, beq_cont.10041	! line 1033
beq_else.10040:
beq_cont.10041:
	lw	t0, -20(sp)	! line 1033
	fsw	f0, 12(t0)	! line 1033
bge_cont.10039:
beq_cont.10037:
	lw	t0, -8(sp)	! line 1035
	subi	t1, t0, 1	! line 1035
	lw	t0, -12(sp)	! line 1035
	mv	zero, t0	! line 1035
	mv	zero, t1	! line 1035
	lw	t6, -4(sp)	! line 1035
	lw	tmp, 0(t6)	! line 1035
	jalr	%zero, tmp, 0	! line 1035
bge_else.10035:
	ret
setup_startp.2779:
	lw	t1, 12(t6)	! line 0
	lw	t2, 8(t6)	! line 0
	lw	t3, 4(t6)	! line 0
	mv	zero, t1	! line 1040
	mv	zero, t0	! line 1040
	sw	t2, -4(sp)	! line 1040
	sw	t0, -8(sp)	! line 1040
	sw	t3, -12(sp)	! line 1040
	mv	tmp, ra	! line 1040
	mv	t5, t1	! line 1040
	mv	t1, t0	! line 1040
	mv	t0, t5	! line 1040
	subi	sp, sp, 16	! line 1040
	sw	ra, 0(sp)	! line 1040
	jal	ra, veccpy.2556	! line 1040
	lw	ra, 0(sp)	! line 1040
	addi	sp, sp, 16	! line 1040
	lw	t0, -12(sp)	! line 1041
	lw	t0, 0(t0)	! line 1041
	subi	t1, t0, 1	! line 1041
	lw	t0, -8(sp)	! line 1041
	mv	zero, t0	! line 1041
	mv	zero, t1	! line 1041
	lw	t6, -4(sp)	! line 1041
	lw	tmp, 0(t6)	! line 1041
	jalr	%zero, tmp, 0	! line 1041
is_rect_outside.2781:
	fabs	f0, f0	! line 1051
	mv	zero, t0	! line 1051
	fsw	f2, -4(sp)	! line 1051
	sw	t0, -8(sp)	! line 1051
	fsw	f1, -12(sp)	! line 1051
	fsw	f0, -16(sp)	! line 1051
	mv	tmp, ra	! line 1051
	subi	sp, sp, 24	! line 1051
	sw	ra, 0(sp)	! line 1051
	jal	ra, o_param_a.2594	! line 1051
	lw	ra, 0(sp)	! line 1051
	addi	sp, sp, 24	! line 1051
	flw	f1, -16(sp)	! line 1051
	fless	t0, f1, f0	! line 1051
	bne	t0, zero, beq_else.10043	! line 1051-1055
	li	t0, 0	! line 1055
	jal	%zero, beq_cont.10044	! line 1051-1055
beq_else.10043:
	flw	f0, -12(sp)	! line 1052
	fabs	f0, f0	! line 1052
	lw	t0, -8(sp)	! line 1052
	mv	zero, t0	! line 1052
	fsw	f0, -20(sp)	! line 1052
	mv	tmp, ra	! line 1052
	subi	sp, sp, 24	! line 1052
	sw	ra, 0(sp)	! line 1052
	jal	ra, o_param_b.2596	! line 1052
	lw	ra, 0(sp)	! line 1052
	addi	sp, sp, 24	! line 1052
	flw	f1, -20(sp)	! line 1052
	fless	t0, f1, f0	! line 1052
	bne	t0, zero, beq_else.10045	! line 1052-1054
	li	t0, 0	! line 1054
	jal	%zero, beq_cont.10046	! line 1052-1054
beq_else.10045:
	flw	f0, -4(sp)	! line 1053
	fabs	f0, f0	! line 1053
	lw	t0, -8(sp)	! line 1053
	mv	zero, t0	! line 1053
	fsw	f0, -24(sp)	! line 1053
	mv	tmp, ra	! line 1053
	subi	sp, sp, 32	! line 1053
	sw	ra, 0(sp)	! line 1053
	jal	ra, o_param_c.2598	! line 1053
	lw	ra, 0(sp)	! line 1053
	addi	sp, sp, 32	! line 1053
	flw	f1, -24(sp)	! line 1053
	fless	t0, f1, f0	! line 1053
beq_cont.10046:
beq_cont.10044:
	bne	t0, zero, beq_else.10047	! line 1050-1056
	lw	t0, -8(sp)	! line 1056
	mv	zero, t0	! line 1056
	mv	tmp, ra	! line 1056
	subi	sp, sp, 32	! line 1056
	sw	ra, 0(sp)	! line 1056
	jal	ra, o_isinvert.2590	! line 1056
	lw	ra, 0(sp)	! line 1056
	addi	sp, sp, 32	! line 1056
	xori	t0, t0, 1	! line 1056
	ret
beq_else.10047:
	lw	t0, -8(sp)	! line 1056
	mv	zero, t0	! line 1056
	jal	%zero, 	o_isinvert.2590	! line 1056
is_plane_outside.2786:
	mv	zero, t0	! line 1061
	sw	t0, -4(sp)	! line 1061
	fsw	f2, -8(sp)	! line 1061
	fsw	f1, -12(sp)	! line 1061
	fsw	f0, -16(sp)	! line 1061
	mv	tmp, ra	! line 1061
	subi	sp, sp, 24	! line 1061
	sw	ra, 0(sp)	! line 1061
	jal	ra, o_param_abc.2600	! line 1061
	lw	ra, 0(sp)	! line 1061
	addi	sp, sp, 24	! line 1061
	mv	zero, t0	! line 1061
	flw	f0, -16(sp)	! line 1061
	mv	zero, f0	! line 1061
	flw	f1, -12(sp)	! line 1061
	mv	zero, f1	! line 1061
	flw	f2, -8(sp)	! line 1061
	mv	zero, f2	! line 1061
	mv	tmp, ra	! line 1061
	subi	sp, sp, 24	! line 1061
	sw	ra, 0(sp)	! line 1061
	jal	ra, veciprod2.2565	! line 1061
	lw	ra, 0(sp)	! line 1061
	addi	sp, sp, 24	! line 1061
	lw	t0, -4(sp)	! line 1062
	mv	zero, t0	! line 1062
	fsw	f0, -20(sp)	! line 1062
	mv	tmp, ra	! line 1062
	subi	sp, sp, 24	! line 1062
	sw	ra, 0(sp)	! line 1062
	jal	ra, o_isinvert.2590	! line 1062
	lw	ra, 0(sp)	! line 1062
	addi	sp, sp, 24	! line 1062
	flw	f0, -20(sp)	! line 1062
	fisneg	t1, f0	! line 1062
	xor	t0, t0, t1	! line 1062
	xori	t0, t0, 1	! line 1062
	ret
is_second_outside.2791:
	mv	zero, t0	! line 1067
	mv	zero, f0	! line 1067
	mv	zero, f1	! line 1067
	mv	zero, f2	! line 1067
	sw	t0, -4(sp)	! line 1067
	mv	tmp, ra	! line 1067
	subi	sp, sp, 8	! line 1067
	sw	ra, 0(sp)	! line 1067
	jal	ra, quadratic.2699	! line 1067
	lw	ra, 0(sp)	! line 1067
	addi	sp, sp, 8	! line 1067
	lw	t0, -4(sp)	! line 1068
	mv	zero, t0	! line 1068
	fsw	f0, -8(sp)	! line 1068
	mv	tmp, ra	! line 1068
	subi	sp, sp, 16	! line 1068
	sw	ra, 0(sp)	! line 1068
	jal	ra, o_form.2586	! line 1068
	lw	ra, 0(sp)	! line 1068
	addi	sp, sp, 16	! line 1068
	li	t1, 3	! line 1068
	bne	t0, t1, beq_else.10048	! line 1068
	la	tmp, l.6146
	flw	f0, 0(tmp)	! line 1068
	flw	f1, -8(sp)	! line 1068
	fsub	f0, f1, f0	! line 1068
	jal	%zero, beq_cont.10049	! line 1068
beq_else.10048:
	flw	f0, -8(sp)	! line 1068
beq_cont.10049:
	lw	t0, -4(sp)	! line 1069
	mv	zero, t0	! line 1069
	fsw	f0, -12(sp)	! line 1069
	mv	tmp, ra	! line 1069
	subi	sp, sp, 16	! line 1069
	sw	ra, 0(sp)	! line 1069
	jal	ra, o_isinvert.2590	! line 1069
	lw	ra, 0(sp)	! line 1069
	addi	sp, sp, 16	! line 1069
	flw	f0, -12(sp)	! line 1069
	fisneg	t1, f0	! line 1069
	xor	t0, t0, t1	! line 1069
	xori	t0, t0, 1	! line 1069
	ret
is_outside.2796:
	mv	zero, t0	! line 1074
	fsw	f2, -4(sp)	! line 1074
	fsw	f1, -8(sp)	! line 1074
	sw	t0, -12(sp)	! line 1074
	fsw	f0, -16(sp)	! line 1074
	mv	tmp, ra	! line 1074
	subi	sp, sp, 24	! line 1074
	sw	ra, 0(sp)	! line 1074
	jal	ra, o_param_x.2602	! line 1074
	lw	ra, 0(sp)	! line 1074
	addi	sp, sp, 24	! line 1074
	flw	f1, -16(sp)	! line 1074
	fsub	f0, f1, f0	! line 1074
	lw	t0, -12(sp)	! line 1075
	mv	zero, t0	! line 1075
	fsw	f0, -20(sp)	! line 1075
	mv	tmp, ra	! line 1075
	subi	sp, sp, 24	! line 1075
	sw	ra, 0(sp)	! line 1075
	jal	ra, o_param_y.2604	! line 1075
	lw	ra, 0(sp)	! line 1075
	addi	sp, sp, 24	! line 1075
	flw	f1, -8(sp)	! line 1075
	fsub	f0, f1, f0	! line 1075
	lw	t0, -12(sp)	! line 1076
	mv	zero, t0	! line 1076
	fsw	f0, -24(sp)	! line 1076
	mv	tmp, ra	! line 1076
	subi	sp, sp, 32	! line 1076
	sw	ra, 0(sp)	! line 1076
	jal	ra, o_param_z.2606	! line 1076
	lw	ra, 0(sp)	! line 1076
	addi	sp, sp, 32	! line 1076
	flw	f1, -4(sp)	! line 1076
	fsub	f0, f1, f0	! line 1076
	lw	t0, -12(sp)	! line 1077
	mv	zero, t0	! line 1077
	fsw	f0, -28(sp)	! line 1077
	mv	tmp, ra	! line 1077
	subi	sp, sp, 32	! line 1077
	sw	ra, 0(sp)	! line 1077
	jal	ra, o_form.2586	! line 1077
	lw	ra, 0(sp)	! line 1077
	addi	sp, sp, 32	! line 1077
	li	t1, 1	! line 1078
	bne	t0, t1, beq_else.10050	! line 1078-1083
	lw	t0, -12(sp)	! line 1079
	mv	zero, t0	! line 1079
	flw	f0, -20(sp)	! line 1079
	mv	zero, f0	! line 1079
	flw	f1, -24(sp)	! line 1079
	mv	zero, f1	! line 1079
	flw	f2, -28(sp)	! line 1079
	mv	zero, f2	! line 1079
	jal	%zero, 	is_rect_outside.2781	! line 1079
beq_else.10050:
	li	t1, 2	! line 1080
	bne	t0, t1, beq_else.10051	! line 1080-1083
	lw	t0, -12(sp)	! line 1081
	mv	zero, t0	! line 1081
	flw	f0, -20(sp)	! line 1081
	mv	zero, f0	! line 1081
	flw	f1, -24(sp)	! line 1081
	mv	zero, f1	! line 1081
	flw	f2, -28(sp)	! line 1081
	mv	zero, f2	! line 1081
	jal	%zero, 	is_plane_outside.2786	! line 1081
beq_else.10051:
	lw	t0, -12(sp)	! line 1083
	mv	zero, t0	! line 1083
	flw	f0, -20(sp)	! line 1083
	mv	zero, f0	! line 1083
	flw	f1, -24(sp)	! line 1083
	mv	zero, f1	! line 1083
	flw	f2, -28(sp)	! line 1083
	mv	zero, f2	! line 1083
	jal	%zero, 	is_second_outside.2791	! line 1083
check_all_inside.2801:
	lw	t2, 4(t6)	! line 0
	slli	t3, t0, 2	! line 1088
	add	t3, t1, t3	! line 1088
	lw	t3, 0(t3)	! line 1088
	li	t4, -1	! line 1089
	bne	t3, t4, beq_else.10052	! line 1089-1096
	li	t0, 1	! line 1090
	ret
beq_else.10052:
	slli	t3, t3, 2	! line 1092
	add	t2, t2, t3	! line 1092
	lw	t2, 0(t2)	! line 1092
	mv	zero, t2	! line 1092
	mv	zero, f0	! line 1092
	mv	zero, f1	! line 1092
	mv	zero, f2	! line 1092
	sw	t6, -4(sp)	! line 1092
	fsw	f2, -8(sp)	! line 1092
	fsw	f1, -12(sp)	! line 1092
	fsw	f0, -16(sp)	! line 1092
	sw	t1, -20(sp)	! line 1092
	sw	t0, -24(sp)	! line 1092
	mv	tmp, ra	! line 1092
	mv	t0, t2	! line 1092
	subi	sp, sp, 32	! line 1092
	sw	ra, 0(sp)	! line 1092
	jal	ra, is_outside.2796	! line 1092
	lw	ra, 0(sp)	! line 1092
	addi	sp, sp, 32	! line 1092
	bne	t0, zero, beq_else.10053	! line 1092-1095
	lw	t0, -24(sp)	! line 1095
	addi	t0, t0, 1	! line 1095
	mv	zero, t0	! line 1095
	lw	t1, -20(sp)	! line 1095
	mv	zero, t1	! line 1095
	flw	f0, -16(sp)	! line 1095
	mv	zero, f0	! line 1095
	flw	f1, -12(sp)	! line 1095
	mv	zero, f1	! line 1095
	flw	f2, -8(sp)	! line 1095
	mv	zero, f2	! line 1095
	lw	t6, -4(sp)	! line 1095
	lw	tmp, 0(t6)	! line 1095
	jalr	%zero, tmp, 0	! line 1095
beq_else.10053:
	li	t0, 0	! line 1093
	ret
shadow_check_and_group.2807:
	lw	t2, 28(t6)	! line 0
	lw	t3, 24(t6)	! line 0
	lw	t4, 20(t6)	! line 0
	lw	t5, 16(t6)	! line 0
	lw	s0, 12(t6)	! line 0
	lw	s1, 8(t6)	! line 0
	lw	s2, 4(t6)	! line 0
	sw	s2, -4(sp)	! line 1106
	slli	s2, t0, 2	! line 1106
	add	s2, t1, s2	! line 1106
	lw	s2, 0(s2)	! line 1106
	sw	s0, -8(sp)	! line 1106
	li	s0, -1	! line 1106
	bne	s2, s0, beq_else.10054	! line 1106-1131
	li	t0, 0	! line 1107
	ret
beq_else.10054:
	mv	zero, s2	! line 1110
	mv	zero, t5	! line 1110
	mv	zero, s1	! line 1110
	sw	s1, -12(sp)	! line 1110
	sw	t6, -16(sp)	! line 1110
	sw	t1, -20(sp)	! line 1110
	sw	t0, -24(sp)	! line 1110
	sw	t4, -28(sp)	! line 1110
	sw	s2, -32(sp)	! line 1110
	sw	t3, -36(sp)	! line 1110
	mv	t1, t5	! line 1110
	mv	t0, s2	! line 1110
	mv	t6, t2	! line 1110
	mv	t2, s1	! line 1110
	subi	sp, sp, 40	! line 1110
	sw	ra, 0(sp)	! line 1110
	lw	tmp, 0(t6)	! line 1110
	jalr	ra, tmp, 0	! line 1110
	lw	ra, 0(sp)	! line 1110
	addi	sp, sp, 40	! line 1110
	lw	t1, -36(sp)	! line 1111
	flw	f0, 0(t1)	! line 1111
	bne	t0, zero, beq_else.10055	! line 1112
	li	t0, 0	! line 1112
	jal	%zero, beq_cont.10056	! line 1112
beq_else.10055:
	la	tmp, l.6866
	flw	f1, 0(tmp)	! line 1112
	fless	t0, f0, f1	! line 1112
beq_cont.10056:
	bne	t0, zero, beq_else.10057	! line 1112-1131
	lw	t0, -32(sp)	! line 1128
	slli	t0, t0, 2	! line 1128
	lw	t1, -28(sp)	! line 1128
	add	t0, t1, t0	! line 1128
	lw	t0, 0(t0)	! line 1128
	mv	zero, t0	! line 1128
	mv	tmp, ra	! line 1128
	subi	sp, sp, 40	! line 1128
	sw	ra, 0(sp)	! line 1128
	jal	ra, o_isinvert.2590	! line 1128
	lw	ra, 0(sp)	! line 1128
	addi	sp, sp, 40	! line 1128
	bne	t0, zero, beq_else.10058	! line 1128-1131
	li	t0, 0	! line 1131
	ret
beq_else.10058:
	lw	t0, -24(sp)	! line 1129
	addi	t0, t0, 1	! line 1129
	mv	zero, t0	! line 1129
	lw	t1, -20(sp)	! line 1129
	mv	zero, t1	! line 1129
	lw	t6, -16(sp)	! line 1129
	lw	tmp, 0(t6)	! line 1129
	jalr	%zero, tmp, 0	! line 1129
beq_else.10057:
	la	tmp, l.6867
	flw	f1, 0(tmp)	! line 1115
	fadd	f0, f1, f0	! line 1115
	lw	t0, -8(sp)	! line 1116
	flw	f1, 0(t0)	! line 1116
	fmul	f1, f1, f0	! line 1116
	lw	t1, -12(sp)	! line 1116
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
	lw	t1, -20(sp)	! line 1119
	mv	zero, t1	! line 1119
	mv	zero, f1	! line 1119
	mv	zero, f2	! line 1119
	mv	zero, f0	! line 1119
	lw	t6, -4(sp)	! line 1119
	mv	t0, zero	! line 1119
	fmv	f7, f2	! line 1119
	fmv	f2, f0	! line 1119
	fmv	f0, f1	! line 1119
	fmv	f1, f7	! line 1119
	subi	sp, sp, 40	! line 1119
	sw	ra, 0(sp)	! line 1119
	lw	tmp, 0(t6)	! line 1119
	jalr	ra, tmp, 0	! line 1119
	lw	ra, 0(sp)	! line 1119
	addi	sp, sp, 40	! line 1119
	bne	t0, zero, beq_else.10059	! line 1119-1122
	lw	t0, -24(sp)	! line 1122
	addi	t0, t0, 1	! line 1122
	mv	zero, t0	! line 1122
	lw	t1, -20(sp)	! line 1122
	mv	zero, t1	! line 1122
	lw	t6, -16(sp)	! line 1122
	lw	tmp, 0(t6)	! line 1122
	jalr	%zero, tmp, 0	! line 1122
beq_else.10059:
	li	t0, 1	! line 1120
	ret
shadow_check_one_or_group.2810:
	lw	t2, 8(t6)	! line 0
	lw	t3, 4(t6)	! line 0
	slli	t4, t0, 2	! line 1136
	add	t4, t1, t4	! line 1136
	lw	t4, 0(t4)	! line 1136
	li	t5, -1	! line 1137
	bne	t4, t5, beq_else.10060	! line 1137-1146
	li	t0, 0	! line 1138
	ret
beq_else.10060:
	slli	t4, t4, 2	! line 1140
	add	t3, t3, t4	! line 1140
	lw	t3, 0(t3)	! line 1140
	mv	zero, t3	! line 1141
	sw	t6, -4(sp)	! line 1141
	sw	t1, -8(sp)	! line 1141
	sw	t0, -12(sp)	! line 1141
	mv	t1, t3	! line 1141
	mv	t0, zero	! line 1141
	mv	t6, t2	! line 1141
	subi	sp, sp, 16	! line 1141
	sw	ra, 0(sp)	! line 1141
	lw	tmp, 0(t6)	! line 1141
	jalr	ra, tmp, 0	! line 1141
	lw	ra, 0(sp)	! line 1141
	addi	sp, sp, 16	! line 1141
	bne	t0, zero, beq_else.10061	! line 1142-1145
	lw	t0, -12(sp)	! line 1145
	addi	t0, t0, 1	! line 1145
	mv	zero, t0	! line 1145
	lw	t1, -8(sp)	! line 1145
	mv	zero, t1	! line 1145
	lw	t6, -4(sp)	! line 1145
	lw	tmp, 0(t6)	! line 1145
	jalr	%zero, tmp, 0	! line 1145
beq_else.10061:
	li	t0, 1	! line 1143
	ret
shadow_check_one_or_matrix.2813:
	lw	t2, 20(t6)	! line 0
	lw	t3, 16(t6)	! line 0
	lw	t4, 12(t6)	! line 0
	lw	t5, 8(t6)	! line 0
	lw	s0, 4(t6)	! line 0
	slli	s1, t0, 2	! line 1151
	add	s1, t1, s1	! line 1151
	lw	s1, 0(s1)	! line 1151
	lw	s2, 0(s1)	! line 1152
	sw	t6, -4(sp)	! line 1153
	li	t6, -1	! line 1153
	bne	s2, t6, beq_else.10062	! line 1153-1176
	li	t0, 0	! line 1154
	ret
beq_else.10062:
	li	t6, 99	! line 1157
	sw	t4, -8(sp)	! line 1157-1169
	sw	s1, -12(sp)	! line 1157-1169
	sw	t1, -16(sp)	! line 1157-1169
	sw	t0, -20(sp)	! line 1157-1169
	bne	s2, t6, beq_else.10063	! line 1157-1169
	li	t0, 1	! line 1158
	jal	%zero, beq_cont.10064	! line 1157-1169
beq_else.10063:
	mv	zero, s2	! line 1160
	mv	zero, t5	! line 1160
	mv	zero, s0	! line 1160
	sw	t3, -24(sp)	! line 1160
	mv	t1, t5	! line 1160
	mv	t0, s2	! line 1160
	mv	t6, t2	! line 1160
	mv	t2, s0	! line 1160
	subi	sp, sp, 32	! line 1160
	sw	ra, 0(sp)	! line 1160
	lw	tmp, 0(t6)	! line 1160
	jalr	ra, tmp, 0	! line 1160
	lw	ra, 0(sp)	! line 1160
	addi	sp, sp, 32	! line 1160
	bne	t0, zero, beq_else.10065	! line 1163-1169
	li	t0, 0	! line 1169
	jal	%zero, beq_cont.10066	! line 1163-1169
beq_else.10065:
	lw	t0, -24(sp)	! line 1164
	flw	f0, 0(t0)	! line 1164
	la	tmp, l.6897
	flw	f1, 0(tmp)	! line 1164
	fless	t0, f0, f1	! line 1164
	bne	t0, zero, beq_else.10067	! line 1164-1168
	li	t0, 0	! line 1168
	jal	%zero, beq_cont.10068	! line 1164-1168
beq_else.10067:
	li	t0, 1	! line 1165
	mv	zero, t0	! line 1165
	lw	t1, -12(sp)	! line 1165
	mv	zero, t1	! line 1165
	lw	t6, -8(sp)	! line 1165
	subi	sp, sp, 32	! line 1165
	sw	ra, 0(sp)	! line 1165
	lw	tmp, 0(t6)	! line 1165
	jalr	ra, tmp, 0	! line 1165
	lw	ra, 0(sp)	! line 1165
	addi	sp, sp, 32	! line 1165
	bne	t0, zero, beq_else.10069	! line 1165-1167
	li	t0, 0	! line 1167
	jal	%zero, beq_cont.10070	! line 1165-1167
beq_else.10069:
	li	t0, 1	! line 1166
beq_cont.10070:
beq_cont.10068:
beq_cont.10066:
beq_cont.10064:
	bne	t0, zero, beq_else.10071	! line 1156-1176
	lw	t0, -20(sp)	! line 1176
	addi	t0, t0, 1	! line 1176
	mv	zero, t0	! line 1176
	lw	t1, -16(sp)	! line 1176
	mv	zero, t1	! line 1176
	lw	t6, -4(sp)	! line 1176
	lw	tmp, 0(t6)	! line 1176
	jalr	%zero, tmp, 0	! line 1176
beq_else.10071:
	li	t0, 1	! line 1171
	mv	zero, t0	! line 1171
	lw	t1, -12(sp)	! line 1171
	mv	zero, t1	! line 1171
	lw	t6, -8(sp)	! line 1171
	subi	sp, sp, 32	! line 1171
	sw	ra, 0(sp)	! line 1171
	lw	tmp, 0(t6)	! line 1171
	jalr	ra, tmp, 0	! line 1171
	lw	ra, 0(sp)	! line 1171
	addi	sp, sp, 32	! line 1171
	bne	t0, zero, beq_else.10072	! line 1171-1174
	lw	t0, -20(sp)	! line 1174
	addi	t0, t0, 1	! line 1174
	mv	zero, t0	! line 1174
	lw	t1, -16(sp)	! line 1174
	mv	zero, t1	! line 1174
	lw	t6, -4(sp)	! line 1174
	lw	tmp, 0(t6)	! line 1174
	jalr	%zero, tmp, 0	! line 1174
beq_else.10072:
	li	t0, 1	! line 1172
	ret
solve_each_element.2816:
	lw	t3, 36(t6)	! line 0
	lw	t4, 32(t6)	! line 0
	lw	t5, 28(t6)	! line 0
	lw	s0, 24(t6)	! line 0
	lw	s1, 20(t6)	! line 0
	lw	s2, 16(t6)	! line 0
	sw	s2, -4(sp)	! line 0
	lw	s2, 12(t6)	! line 0
	sw	s2, -8(sp)	! line 0
	lw	s2, 8(t6)	! line 0
	sw	s2, -12(sp)	! line 0
	lw	s2, 4(t6)	! line 0
	sw	s2, -16(sp)	! line 1185
	slli	s2, t0, 2	! line 1185
	add	s2, t1, s2	! line 1185
	lw	s2, 0(s2)	! line 1185
	sw	t3, -20(sp)	! line 1186
	li	t3, -1	! line 1186
	bne	s2, t3, beq_else.10073	! line 1186-1221
	ret
beq_else.10073:
	mv	zero, s2	! line 1188
	mv	zero, t2	! line 1188
	mv	zero, t4	! line 1188
	sw	t4, -24(sp)	! line 1188
	sw	t5, -28(sp)	! line 1188
	sw	t6, -32(sp)	! line 1188
	sw	t2, -36(sp)	! line 1188
	sw	t1, -40(sp)	! line 1188
	sw	t0, -44(sp)	! line 1188
	sw	s1, -48(sp)	! line 1188
	sw	s2, -52(sp)	! line 1188
	mv	t1, t2	! line 1188
	mv	t0, s2	! line 1188
	mv	t6, s0	! line 1188
	mv	t2, t4	! line 1188
	subi	sp, sp, 56	! line 1188
	sw	ra, 0(sp)	! line 1188
	lw	tmp, 0(t6)	! line 1188
	jalr	ra, tmp, 0	! line 1188
	lw	ra, 0(sp)	! line 1188
	addi	sp, sp, 56	! line 1188
	bne	t0, zero, beq_else.10075	! line 1189-1219
	lw	t0, -52(sp)	! line 1217
	slli	t0, t0, 2	! line 1217
	lw	t1, -48(sp)	! line 1217
	add	t0, t1, t0	! line 1217
	lw	t0, 0(t0)	! line 1217
	mv	zero, t0	! line 1217
	mv	tmp, ra	! line 1217
	subi	sp, sp, 56	! line 1217
	sw	ra, 0(sp)	! line 1217
	jal	ra, o_isinvert.2590	! line 1217
	lw	ra, 0(sp)	! line 1217
	addi	sp, sp, 56	! line 1217
	bne	t0, zero, beq_else.10076	! line 1217-1219
	ret
beq_else.10076:
	lw	t0, -44(sp)	! line 1218
	addi	t0, t0, 1	! line 1218
	mv	zero, t0	! line 1218
	lw	t1, -40(sp)	! line 1218
	mv	zero, t1	! line 1218
	lw	t2, -36(sp)	! line 1218
	mv	zero, t2	! line 1218
	lw	t6, -32(sp)	! line 1218
	lw	tmp, 0(t6)	! line 1218
	jalr	%zero, tmp, 0	! line 1218
beq_else.10075:
	lw	t1, -28(sp)	! line 1193
	flw	f0, 0(t1)	! line 1193
	la	tmp, l.6163
	flw	f1, 0(tmp)	! line 1195
	fless	t1, f1, f0	! line 1195
	bne	t1, zero, beq_else.10078	! line 1195-1212
	jal	%zero, beq_cont.10079	! line 1195-1212
beq_else.10078:
	lw	t1, -20(sp)	! line 1196
	flw	f1, 0(t1)	! line 1196
	fless	t2, f0, f1	! line 1196
	bne	t2, zero, beq_else.10080	! line 1196-1211
	jal	%zero, beq_cont.10081	! line 1196-1211
beq_else.10080:
	la	tmp, l.6867
	flw	f1, 0(tmp)	! line 1198
	fadd	f0, f1, f0	! line 1198
	lw	t2, -36(sp)	! line 1199
	flw	f1, 0(t2)	! line 1199
	fmul	f1, f1, f0	! line 1199
	lw	t3, -24(sp)	! line 1199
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
	lw	t3, -40(sp)	! line 1202
	mv	zero, t3	! line 1202
	mv	zero, f1	! line 1202
	mv	zero, f2	! line 1202
	mv	zero, f3	! line 1202
	lw	t6, -16(sp)	! line 1202
	sw	t0, -56(sp)	! line 1202
	fsw	f3, -60(sp)	! line 1202
	fsw	f2, -64(sp)	! line 1202
	fsw	f1, -68(sp)	! line 1202
	fsw	f0, -72(sp)	! line 1202
	mv	t1, t3	! line 1202
	mv	t0, zero	! line 1202
	fmv	f0, f1	! line 1202
	fmv	f1, f2	! line 1202
	fmv	f2, f3	! line 1202
	subi	sp, sp, 80	! line 1202
	sw	ra, 0(sp)	! line 1202
	lw	tmp, 0(t6)	! line 1202
	jalr	ra, tmp, 0	! line 1202
	lw	ra, 0(sp)	! line 1202
	addi	sp, sp, 80	! line 1202
	bne	t0, zero, beq_else.10082	! line 1202-1209
	jal	%zero, beq_cont.10083	! line 1202-1209
beq_else.10082:
	lw	t0, -20(sp)	! line 1204
	flw	f0, -72(sp)	! line 1204
	fsw	f0, 0(t0)	! line 1204
	lw	t0, -8(sp)	! line 1205
	mv	zero, t0	! line 1205
	flw	f0, -68(sp)	! line 1205
	mv	zero, f0	! line 1205
	flw	f1, -64(sp)	! line 1205
	mv	zero, f1	! line 1205
	flw	f2, -60(sp)	! line 1205
	mv	zero, f2	! line 1205
	mv	tmp, ra	! line 1205
	subi	sp, sp, 80	! line 1205
	sw	ra, 0(sp)	! line 1205
	jal	ra, vecset.2546	! line 1205
	lw	ra, 0(sp)	! line 1205
	addi	sp, sp, 80	! line 1205
	lw	t0, -12(sp)	! line 1206
	lw	t1, -52(sp)	! line 1206
	sw	t1, 0(t0)	! line 1206
	lw	t0, -4(sp)	! line 1207
	lw	t1, -56(sp)	! line 1207
	sw	t1, 0(t0)	! line 1207
beq_cont.10083:
beq_cont.10081:
beq_cont.10079:
	lw	t0, -44(sp)	! line 1213
	addi	t0, t0, 1	! line 1213
	mv	zero, t0	! line 1213
	lw	t1, -40(sp)	! line 1213
	mv	zero, t1	! line 1213
	lw	t2, -36(sp)	! line 1213
	mv	zero, t2	! line 1213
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
	bne	t5, s0, beq_else.10084	! line 1227-1231
	ret
beq_else.10084:
	slli	t5, t5, 2	! line 1228
	add	t4, t4, t5	! line 1228
	lw	t4, 0(t4)	! line 1228
	mv	zero, t4	! line 1229
	mv	zero, t2	! line 1229
	sw	t6, -4(sp)	! line 1229
	sw	t2, -8(sp)	! line 1229
	sw	t1, -12(sp)	! line 1229
	sw	t0, -16(sp)	! line 1229
	mv	t1, t4	! line 1229
	mv	t0, zero	! line 1229
	mv	t6, t3	! line 1229
	subi	sp, sp, 24	! line 1229
	sw	ra, 0(sp)	! line 1229
	lw	tmp, 0(t6)	! line 1229
	jalr	ra, tmp, 0	! line 1229
	lw	ra, 0(sp)	! line 1229
	addi	sp, sp, 24	! line 1229
	lw	t0, -16(sp)	! line 1230
	addi	t0, t0, 1	! line 1230
	mv	zero, t0	! line 1230
	lw	t1, -12(sp)	! line 1230
	mv	zero, t1	! line 1230
	lw	t2, -8(sp)	! line 1230
	mv	zero, t2	! line 1230
	lw	t6, -4(sp)	! line 1230
	lw	tmp, 0(t6)	! line 1230
	jalr	%zero, tmp, 0	! line 1230
trace_or_matrix.2824:
	lw	t3, 20(t6)	! line 0
	lw	t4, 16(t6)	! line 0
	lw	t5, 12(t6)	! line 0
	lw	s0, 8(t6)	! line 0
	lw	s1, 4(t6)	! line 0
	slli	s2, t0, 2	! line 1236
	add	s2, t1, s2	! line 1236
	lw	s2, 0(s2)	! line 1236
	sw	t6, -4(sp)	! line 1237
	lw	t6, 0(s2)	! line 1237
	sw	t1, -8(sp)	! line 1238
	li	t1, -1	! line 1238
	bne	t6, t1, beq_else.10086	! line 1238-1255
	ret
beq_else.10086:
	li	t1, 99	! line 1241
	sw	t2, -12(sp)	! line 1241-1253
	sw	t0, -16(sp)	! line 1241-1253
	bne	t6, t1, beq_else.10088	! line 1241-1253
	li	t1, 1	! line 1242
	mv	zero, t1	! line 1242
	mv	zero, s2	! line 1242
	mv	zero, t2	! line 1242
	mv	t0, t1	! line 1242
	mv	t6, s1	! line 1242
	mv	t1, s2	! line 1242
	subi	sp, sp, 24	! line 1242
	sw	ra, 0(sp)	! line 1242
	lw	tmp, 0(t6)	! line 1242
	jalr	ra, tmp, 0	! line 1242
	lw	ra, 0(sp)	! line 1242
	addi	sp, sp, 24	! line 1242
	jal	%zero, beq_cont.10089	! line 1241-1253
beq_else.10088:
	mv	zero, t6	! line 1246
	mv	zero, t2	! line 1246
	mv	zero, t4	! line 1246
	sw	s1, -20(sp)	! line 1246
	sw	s2, -24(sp)	! line 1246
	sw	t3, -28(sp)	! line 1246
	sw	t5, -32(sp)	! line 1246
	mv	t1, t2	! line 1246
	mv	t0, t6	! line 1246
	mv	t2, t4	! line 1246
	mv	t6, s0	! line 1246
	subi	sp, sp, 40	! line 1246
	sw	ra, 0(sp)	! line 1246
	lw	tmp, 0(t6)	! line 1246
	jalr	ra, tmp, 0	! line 1246
	lw	ra, 0(sp)	! line 1246
	addi	sp, sp, 40	! line 1246
	bne	t0, zero, beq_else.10090	! line 1247-1252
	jal	%zero, beq_cont.10091	! line 1247-1252
beq_else.10090:
	lw	t0, -32(sp)	! line 1248
	flw	f0, 0(t0)	! line 1248
	lw	t0, -28(sp)	! line 1249
	flw	f1, 0(t0)	! line 1249
	fless	t0, f0, f1	! line 1249
	bne	t0, zero, beq_else.10092	! line 1249-1251
	jal	%zero, beq_cont.10093	! line 1249-1251
beq_else.10092:
	li	t0, 1	! line 1250
	mv	zero, t0	! line 1250
	lw	t1, -24(sp)	! line 1250
	mv	zero, t1	! line 1250
	lw	t2, -12(sp)	! line 1250
	mv	zero, t2	! line 1250
	lw	t6, -20(sp)	! line 1250
	subi	sp, sp, 40	! line 1250
	sw	ra, 0(sp)	! line 1250
	lw	tmp, 0(t6)	! line 1250
	jalr	ra, tmp, 0	! line 1250
	lw	ra, 0(sp)	! line 1250
	addi	sp, sp, 40	! line 1250
beq_cont.10093:
beq_cont.10091:
beq_cont.10089:
	lw	t0, -16(sp)	! line 1254
	addi	t0, t0, 1	! line 1254
	mv	zero, t0	! line 1254
	lw	t1, -8(sp)	! line 1254
	mv	zero, t1	! line 1254
	lw	t2, -12(sp)	! line 1254
	mv	zero, t2	! line 1254
	lw	t6, -4(sp)	! line 1254
	lw	tmp, 0(t6)	! line 1254
	jalr	%zero, tmp, 0	! line 1254
judge_intersection.2828:
	lw	t1, 12(t6)	! line 0
	lw	t2, 8(t6)	! line 0
	lw	t3, 4(t6)	! line 0
	la	tmp, l.6962
	flw	f0, 0(tmp)	! line 1263
	fsw	f0, 0(t2)	! line 1263
	lw	t3, 0(t3)	! line 1264
	mv	zero, t3	! line 1264
	mv	zero, t0	! line 1264
	sw	t2, -4(sp)	! line 1264
	mv	t2, t0	! line 1264
	mv	t6, t1	! line 1264
	mv	t1, t3	! line 1264
	mv	t0, zero	! line 1264
	subi	sp, sp, 8	! line 1264
	sw	ra, 0(sp)	! line 1264
	lw	tmp, 0(t6)	! line 1264
	jalr	ra, tmp, 0	! line 1264
	lw	ra, 0(sp)	! line 1264
	addi	sp, sp, 8	! line 1264
	lw	t0, -4(sp)	! line 1265
	flw	f0, 0(t0)	! line 1265
	la	tmp, l.6897
	flw	f1, 0(tmp)	! line 1267
	fless	t0, f1, f0	! line 1267
	bne	t0, zero, beq_else.10094	! line 1267-1269
	li	t0, 0	! line 1269
	ret
beq_else.10094:
	la	tmp, l.6969
	flw	f1, 0(tmp)	! line 1268
	fless	t0, f0, f1	! line 1268
	ret
solve_each_element_fast.2830:
	lw	t3, 36(t6)	! line 0
	lw	t4, 32(t6)	! line 0
	lw	t5, 28(t6)	! line 0
	lw	s0, 24(t6)	! line 0
	lw	s1, 20(t6)	! line 0
	lw	s2, 16(t6)	! line 0
	sw	s2, -4(sp)	! line 0
	lw	s2, 12(t6)	! line 0
	sw	s2, -8(sp)	! line 0
	lw	s2, 8(t6)	! line 0
	sw	s2, -12(sp)	! line 0
	lw	s2, 4(t6)	! line 0
	mv	zero, t2	! line 1276
	sw	s2, -16(sp)	! line 1276
	sw	t4, -20(sp)	! line 1276
	sw	t3, -24(sp)	! line 1276
	sw	s0, -28(sp)	! line 1276
	sw	t6, -32(sp)	! line 1276
	sw	s1, -36(sp)	! line 1276
	sw	t5, -40(sp)	! line 1276
	sw	t2, -44(sp)	! line 1276
	sw	t1, -48(sp)	! line 1276
	sw	t0, -52(sp)	! line 1276
	mv	tmp, ra	! line 1276
	mv	t0, t2	! line 1276
	subi	sp, sp, 56	! line 1276
	sw	ra, 0(sp)	! line 1276
	jal	ra, d_vec.2645	! line 1276
	lw	ra, 0(sp)	! line 1276
	addi	sp, sp, 56	! line 1276
	lw	t1, -52(sp)	! line 1277
	slli	t2, t1, 2	! line 1277
	lw	t3, -48(sp)	! line 1277
	add	t2, t3, t2	! line 1277
	lw	t2, 0(t2)	! line 1277
	li	t4, -1	! line 1278
	bne	t2, t4, beq_else.10095	! line 1278-1312
	ret
beq_else.10095:
	mv	zero, t2	! line 1280
	lw	t4, -44(sp)	! line 1280
	mv	zero, t4	! line 1280
	lw	t6, -40(sp)	! line 1280
	sw	t0, -56(sp)	! line 1280
	sw	t2, -60(sp)	! line 1280
	mv	t1, t4	! line 1280
	mv	t0, t2	! line 1280
	subi	sp, sp, 64	! line 1280
	sw	ra, 0(sp)	! line 1280
	lw	tmp, 0(t6)	! line 1280
	jalr	ra, tmp, 0	! line 1280
	lw	ra, 0(sp)	! line 1280
	addi	sp, sp, 64	! line 1280
	bne	t0, zero, beq_else.10097	! line 1281-1311
	lw	t0, -60(sp)	! line 1309
	slli	t0, t0, 2	! line 1309
	lw	t1, -36(sp)	! line 1309
	add	t0, t1, t0	! line 1309
	lw	t0, 0(t0)	! line 1309
	mv	zero, t0	! line 1309
	mv	tmp, ra	! line 1309
	subi	sp, sp, 64	! line 1309
	sw	ra, 0(sp)	! line 1309
	jal	ra, o_isinvert.2590	! line 1309
	lw	ra, 0(sp)	! line 1309
	addi	sp, sp, 64	! line 1309
	bne	t0, zero, beq_else.10098	! line 1309-1311
	ret
beq_else.10098:
	lw	t0, -52(sp)	! line 1310
	addi	t0, t0, 1	! line 1310
	mv	zero, t0	! line 1310
	lw	t1, -48(sp)	! line 1310
	mv	zero, t1	! line 1310
	lw	t2, -44(sp)	! line 1310
	mv	zero, t2	! line 1310
	lw	t6, -32(sp)	! line 1310
	lw	tmp, 0(t6)	! line 1310
	jalr	%zero, tmp, 0	! line 1310
beq_else.10097:
	lw	t1, -28(sp)	! line 1285
	flw	f0, 0(t1)	! line 1285
	la	tmp, l.6163
	flw	f1, 0(tmp)	! line 1287
	fless	t1, f1, f0	! line 1287
	bne	t1, zero, beq_else.10100	! line 1287-1304
	jal	%zero, beq_cont.10101	! line 1287-1304
beq_else.10100:
	lw	t1, -24(sp)	! line 1288
	flw	f1, 0(t1)	! line 1288
	fless	t2, f0, f1	! line 1288
	bne	t2, zero, beq_else.10102	! line 1288-1303
	jal	%zero, beq_cont.10103	! line 1288-1303
beq_else.10102:
	la	tmp, l.6867
	flw	f1, 0(tmp)	! line 1290
	fadd	f0, f1, f0	! line 1290
	lw	t2, -56(sp)	! line 1291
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
	lw	t2, -48(sp)	! line 1294
	mv	zero, t2	! line 1294
	mv	zero, f1	! line 1294
	mv	zero, f2	! line 1294
	mv	zero, f3	! line 1294
	lw	t6, -16(sp)	! line 1294
	sw	t0, -64(sp)	! line 1294
	fsw	f3, -68(sp)	! line 1294
	fsw	f2, -72(sp)	! line 1294
	fsw	f1, -76(sp)	! line 1294
	fsw	f0, -80(sp)	! line 1294
	mv	t1, t2	! line 1294
	mv	t0, zero	! line 1294
	fmv	f0, f1	! line 1294
	fmv	f1, f2	! line 1294
	fmv	f2, f3	! line 1294
	subi	sp, sp, 88	! line 1294
	sw	ra, 0(sp)	! line 1294
	lw	tmp, 0(t6)	! line 1294
	jalr	ra, tmp, 0	! line 1294
	lw	ra, 0(sp)	! line 1294
	addi	sp, sp, 88	! line 1294
	bne	t0, zero, beq_else.10104	! line 1294-1301
	jal	%zero, beq_cont.10105	! line 1294-1301
beq_else.10104:
	lw	t0, -24(sp)	! line 1296
	flw	f0, -80(sp)	! line 1296
	fsw	f0, 0(t0)	! line 1296
	lw	t0, -8(sp)	! line 1297
	mv	zero, t0	! line 1297
	flw	f0, -76(sp)	! line 1297
	mv	zero, f0	! line 1297
	flw	f1, -72(sp)	! line 1297
	mv	zero, f1	! line 1297
	flw	f2, -68(sp)	! line 1297
	mv	zero, f2	! line 1297
	mv	tmp, ra	! line 1297
	subi	sp, sp, 88	! line 1297
	sw	ra, 0(sp)	! line 1297
	jal	ra, vecset.2546	! line 1297
	lw	ra, 0(sp)	! line 1297
	addi	sp, sp, 88	! line 1297
	lw	t0, -12(sp)	! line 1298
	lw	t1, -60(sp)	! line 1298
	sw	t1, 0(t0)	! line 1298
	lw	t0, -4(sp)	! line 1299
	lw	t1, -64(sp)	! line 1299
	sw	t1, 0(t0)	! line 1299
beq_cont.10105:
beq_cont.10103:
beq_cont.10101:
	lw	t0, -52(sp)	! line 1305
	addi	t0, t0, 1	! line 1305
	mv	zero, t0	! line 1305
	lw	t1, -48(sp)	! line 1305
	mv	zero, t1	! line 1305
	lw	t2, -44(sp)	! line 1305
	mv	zero, t2	! line 1305
	lw	t6, -32(sp)	! line 1305
	lw	tmp, 0(t6)	! line 1305
	jalr	%zero, tmp, 0	! line 1305
solve_one_or_network_fast.2834:
	lw	t3, 8(t6)	! line 0
	lw	t4, 4(t6)	! line 0
	slli	t5, t0, 2	! line 1317
	add	t5, t1, t5	! line 1317
	lw	t5, 0(t5)	! line 1317
	li	s0, -1	! line 1318
	bne	t5, s0, beq_else.10106	! line 1318-1322
	ret
beq_else.10106:
	slli	t5, t5, 2	! line 1319
	add	t4, t4, t5	! line 1319
	lw	t4, 0(t4)	! line 1319
	mv	zero, t4	! line 1320
	mv	zero, t2	! line 1320
	sw	t6, -4(sp)	! line 1320
	sw	t2, -8(sp)	! line 1320
	sw	t1, -12(sp)	! line 1320
	sw	t0, -16(sp)	! line 1320
	mv	t1, t4	! line 1320
	mv	t0, zero	! line 1320
	mv	t6, t3	! line 1320
	subi	sp, sp, 24	! line 1320
	sw	ra, 0(sp)	! line 1320
	lw	tmp, 0(t6)	! line 1320
	jalr	ra, tmp, 0	! line 1320
	lw	ra, 0(sp)	! line 1320
	addi	sp, sp, 24	! line 1320
	lw	t0, -16(sp)	! line 1321
	addi	t0, t0, 1	! line 1321
	mv	zero, t0	! line 1321
	lw	t1, -12(sp)	! line 1321
	mv	zero, t1	! line 1321
	lw	t2, -8(sp)	! line 1321
	mv	zero, t2	! line 1321
	lw	t6, -4(sp)	! line 1321
	lw	tmp, 0(t6)	! line 1321
	jalr	%zero, tmp, 0	! line 1321
trace_or_matrix_fast.2838:
	lw	t3, 16(t6)	! line 0
	lw	t4, 12(t6)	! line 0
	lw	t5, 8(t6)	! line 0
	lw	s0, 4(t6)	! line 0
	slli	s1, t0, 2	! line 1327
	add	s1, t1, s1	! line 1327
	lw	s1, 0(s1)	! line 1327
	lw	s2, 0(s1)	! line 1328
	sw	t6, -4(sp)	! line 1329
	li	t6, -1	! line 1329
	bne	s2, t6, beq_else.10108	! line 1329-1346
	ret
beq_else.10108:
	li	t6, 99	! line 1332
	sw	t2, -8(sp)	! line 1332-1344
	sw	t1, -12(sp)	! line 1332-1344
	sw	t0, -16(sp)	! line 1332-1344
	bne	s2, t6, beq_else.10110	! line 1332-1344
	li	t3, 1	! line 1333
	mv	zero, t3	! line 1333
	mv	zero, s1	! line 1333
	mv	zero, t2	! line 1333
	mv	t1, s1	! line 1333
	mv	t0, t3	! line 1333
	mv	t6, s0	! line 1333
	subi	sp, sp, 24	! line 1333
	sw	ra, 0(sp)	! line 1333
	lw	tmp, 0(t6)	! line 1333
	jalr	ra, tmp, 0	! line 1333
	lw	ra, 0(sp)	! line 1333
	addi	sp, sp, 24	! line 1333
	jal	%zero, beq_cont.10111	! line 1332-1344
beq_else.10110:
	mv	zero, s2	! line 1337
	mv	zero, t2	! line 1337
	sw	s0, -20(sp)	! line 1337
	sw	s1, -24(sp)	! line 1337
	sw	t3, -28(sp)	! line 1337
	sw	t5, -32(sp)	! line 1337
	mv	t1, t2	! line 1337
	mv	t0, s2	! line 1337
	mv	t6, t4	! line 1337
	subi	sp, sp, 40	! line 1337
	sw	ra, 0(sp)	! line 1337
	lw	tmp, 0(t6)	! line 1337
	jalr	ra, tmp, 0	! line 1337
	lw	ra, 0(sp)	! line 1337
	addi	sp, sp, 40	! line 1337
	bne	t0, zero, beq_else.10112	! line 1338-1343
	jal	%zero, beq_cont.10113	! line 1338-1343
beq_else.10112:
	lw	t0, -32(sp)	! line 1339
	flw	f0, 0(t0)	! line 1339
	lw	t0, -28(sp)	! line 1340
	flw	f1, 0(t0)	! line 1340
	fless	t0, f0, f1	! line 1340
	bne	t0, zero, beq_else.10114	! line 1340-1342
	jal	%zero, beq_cont.10115	! line 1340-1342
beq_else.10114:
	li	t0, 1	! line 1341
	mv	zero, t0	! line 1341
	lw	t1, -24(sp)	! line 1341
	mv	zero, t1	! line 1341
	lw	t2, -8(sp)	! line 1341
	mv	zero, t2	! line 1341
	lw	t6, -20(sp)	! line 1341
	subi	sp, sp, 40	! line 1341
	sw	ra, 0(sp)	! line 1341
	lw	tmp, 0(t6)	! line 1341
	jalr	ra, tmp, 0	! line 1341
	lw	ra, 0(sp)	! line 1341
	addi	sp, sp, 40	! line 1341
beq_cont.10115:
beq_cont.10113:
beq_cont.10111:
	lw	t0, -16(sp)	! line 1345
	addi	t0, t0, 1	! line 1345
	mv	zero, t0	! line 1345
	lw	t1, -12(sp)	! line 1345
	mv	zero, t1	! line 1345
	lw	t2, -8(sp)	! line 1345
	mv	zero, t2	! line 1345
	lw	t6, -4(sp)	! line 1345
	lw	tmp, 0(t6)	! line 1345
	jalr	%zero, tmp, 0	! line 1345
judge_intersection_fast.2842:
	lw	t1, 12(t6)	! line 0
	lw	t2, 8(t6)	! line 0
	lw	t3, 4(t6)	! line 0
	la	tmp, l.6962
	flw	f0, 0(tmp)	! line 1352
	fsw	f0, 0(t2)	! line 1352
	lw	t3, 0(t3)	! line 1353
	mv	zero, t3	! line 1353
	mv	zero, t0	! line 1353
	sw	t2, -4(sp)	! line 1353
	mv	t2, t0	! line 1353
	mv	t6, t1	! line 1353
	mv	t1, t3	! line 1353
	mv	t0, zero	! line 1353
	subi	sp, sp, 8	! line 1353
	sw	ra, 0(sp)	! line 1353
	lw	tmp, 0(t6)	! line 1353
	jalr	ra, tmp, 0	! line 1353
	lw	ra, 0(sp)	! line 1353
	addi	sp, sp, 8	! line 1353
	lw	t0, -4(sp)	! line 1354
	flw	f0, 0(t0)	! line 1354
	la	tmp, l.6897
	flw	f1, 0(tmp)	! line 1356
	fless	t0, f1, f0	! line 1356
	bne	t0, zero, beq_else.10116	! line 1356-1358
	li	t0, 0	! line 1358
	ret
beq_else.10116:
	la	tmp, l.6969
	flw	f1, 0(tmp)	! line 1357
	fless	t0, f0, f1	! line 1357
	ret
get_nvector_rect.2844:
	lw	t1, 8(t6)	! line 0
	lw	t2, 4(t6)	! line 0
	lw	t2, 0(t2)	! line 1370
	mv	zero, t1	! line 1372
	sw	t1, -4(sp)	! line 1372
	sw	t0, -8(sp)	! line 1372
	sw	t2, -12(sp)	! line 1372
	mv	tmp, ra	! line 1372
	mv	t0, t1	! line 1372
	subi	sp, sp, 16	! line 1372
	sw	ra, 0(sp)	! line 1372
	jal	ra, vecbzero.2554	! line 1372
	lw	ra, 0(sp)	! line 1372
	addi	sp, sp, 16	! line 1372
	lw	t0, -12(sp)	! line 1373
	subi	t0, t0, 1	! line 1373
	slli	t1, t0, 2	! line 1373
	lw	t2, -8(sp)	! line 1373
	add	t1, t2, t1	! line 1373
	flw	f0, 0(t1)	! line 1373
	mv	zero, f0	! line 1373
	sw	t0, -16(sp)	! line 1373
	mv	tmp, ra	! line 1373
	subi	sp, sp, 24	! line 1373
	sw	ra, 0(sp)	! line 1373
	jal	ra, sgn.2538	! line 1373
	lw	ra, 0(sp)	! line 1373
	addi	sp, sp, 24	! line 1373
	fneg	f0, f0	! line 1373
	lw	t0, -16(sp)	! line 1373
	slli	t0, t0, 2	! line 1373
	lw	t1, -4(sp)	! line 1373
	add	t0, t1, t0	! line 1373
	fsw	f0, 0(t0)	! line 1373
	ret
get_nvector_plane.2846:
	lw	t1, 4(t6)	! line 0
	mv	zero, t0	! line 1379
	sw	t0, -4(sp)	! line 1379
	sw	t1, -8(sp)	! line 1379
	mv	tmp, ra	! line 1379
	subi	sp, sp, 16	! line 1379
	sw	ra, 0(sp)	! line 1379
	jal	ra, o_param_a.2594	! line 1379
	lw	ra, 0(sp)	! line 1379
	addi	sp, sp, 16	! line 1379
	fneg	f0, f0	! line 1379
	lw	t0, -8(sp)	! line 1379
	fsw	f0, 0(t0)	! line 1379
	lw	t1, -4(sp)	! line 1380
	mv	zero, t1	! line 1380
	mv	tmp, ra	! line 1380
	mv	t0, t1	! line 1380
	subi	sp, sp, 16	! line 1380
	sw	ra, 0(sp)	! line 1380
	jal	ra, o_param_b.2596	! line 1380
	lw	ra, 0(sp)	! line 1380
	addi	sp, sp, 16	! line 1380
	fneg	f0, f0	! line 1380
	lw	t0, -8(sp)	! line 1380
	fsw	f0, 4(t0)	! line 1380
	lw	t1, -4(sp)	! line 1381
	mv	zero, t1	! line 1381
	mv	tmp, ra	! line 1381
	mv	t0, t1	! line 1381
	subi	sp, sp, 16	! line 1381
	sw	ra, 0(sp)	! line 1381
	jal	ra, o_param_c.2598	! line 1381
	lw	ra, 0(sp)	! line 1381
	addi	sp, sp, 16	! line 1381
	fneg	f0, f0	! line 1381
	lw	t0, -8(sp)	! line 1381
	fsw	f0, 8(t0)	! line 1381
	ret
get_nvector_second.2848:
	lw	t1, 8(t6)	! line 0
	lw	t2, 4(t6)	! line 0
	flw	f0, 0(t2)	! line 1386
	mv	zero, t0	! line 1386
	sw	t1, -4(sp)	! line 1386
	sw	t0, -8(sp)	! line 1386
	sw	t2, -12(sp)	! line 1386
	fsw	f0, -16(sp)	! line 1386
	mv	tmp, ra	! line 1386
	subi	sp, sp, 24	! line 1386
	sw	ra, 0(sp)	! line 1386
	jal	ra, o_param_x.2602	! line 1386
	lw	ra, 0(sp)	! line 1386
	addi	sp, sp, 24	! line 1386
	flw	f1, -16(sp)	! line 1386
	fsub	f0, f1, f0	! line 1386
	lw	t0, -12(sp)	! line 1387
	flw	f1, 4(t0)	! line 1387
	lw	t1, -8(sp)	! line 1387
	mv	zero, t1	! line 1387
	fsw	f0, -20(sp)	! line 1387
	fsw	f1, -24(sp)	! line 1387
	mv	tmp, ra	! line 1387
	mv	t0, t1	! line 1387
	subi	sp, sp, 32	! line 1387
	sw	ra, 0(sp)	! line 1387
	jal	ra, o_param_y.2604	! line 1387
	lw	ra, 0(sp)	! line 1387
	addi	sp, sp, 32	! line 1387
	flw	f1, -24(sp)	! line 1387
	fsub	f0, f1, f0	! line 1387
	lw	t0, -12(sp)	! line 1388
	flw	f1, 8(t0)	! line 1388
	lw	t0, -8(sp)	! line 1388
	mv	zero, t0	! line 1388
	fsw	f0, -28(sp)	! line 1388
	fsw	f1, -32(sp)	! line 1388
	mv	tmp, ra	! line 1388
	subi	sp, sp, 40	! line 1388
	sw	ra, 0(sp)	! line 1388
	jal	ra, o_param_z.2606	! line 1388
	lw	ra, 0(sp)	! line 1388
	addi	sp, sp, 40	! line 1388
	flw	f1, -32(sp)	! line 1388
	fsub	f0, f1, f0	! line 1388
	lw	t0, -8(sp)	! line 1390
	mv	zero, t0	! line 1390
	fsw	f0, -36(sp)	! line 1390
	mv	tmp, ra	! line 1390
	subi	sp, sp, 40	! line 1390
	sw	ra, 0(sp)	! line 1390
	jal	ra, o_param_a.2594	! line 1390
	lw	ra, 0(sp)	! line 1390
	addi	sp, sp, 40	! line 1390
	flw	f1, -20(sp)	! line 1390
	fmul	f0, f0, f1	! line 1390
	lw	t0, -8(sp)	! line 1391
	mv	zero, t0	! line 1391
	fsw	f0, -40(sp)	! line 1391
	mv	tmp, ra	! line 1391
	subi	sp, sp, 48	! line 1391
	sw	ra, 0(sp)	! line 1391
	jal	ra, o_param_b.2596	! line 1391
	lw	ra, 0(sp)	! line 1391
	addi	sp, sp, 48	! line 1391
	flw	f1, -28(sp)	! line 1391
	fmul	f0, f0, f1	! line 1391
	lw	t0, -8(sp)	! line 1392
	mv	zero, t0	! line 1392
	fsw	f0, -44(sp)	! line 1392
	mv	tmp, ra	! line 1392
	subi	sp, sp, 48	! line 1392
	sw	ra, 0(sp)	! line 1392
	jal	ra, o_param_c.2598	! line 1392
	lw	ra, 0(sp)	! line 1392
	addi	sp, sp, 48	! line 1392
	flw	f1, -36(sp)	! line 1392
	fmul	f0, f0, f1	! line 1392
	lw	t0, -8(sp)	! line 1394
	mv	zero, t0	! line 1394
	fsw	f0, -48(sp)	! line 1394
	mv	tmp, ra	! line 1394
	subi	sp, sp, 56	! line 1394
	sw	ra, 0(sp)	! line 1394
	jal	ra, o_isrot.2592	! line 1394
	lw	ra, 0(sp)	! line 1394
	addi	sp, sp, 56	! line 1394
	bne	t0, zero, beq_else.10119	! line 1394-1402
	lw	t0, -4(sp)	! line 1395
	flw	f0, -40(sp)	! line 1395
	fsw	f0, 0(t0)	! line 1395
	flw	f0, -44(sp)	! line 1396
	fsw	f0, 4(t0)	! line 1396
	flw	f0, -48(sp)	! line 1397
	fsw	f0, 8(t0)	! line 1397
	jal	%zero, beq_cont.10120	! line 1394-1402
beq_else.10119:
	lw	t0, -8(sp)	! line 1399
	mv	zero, t0	! line 1399
	mv	tmp, ra	! line 1399
	subi	sp, sp, 56	! line 1399
	sw	ra, 0(sp)	! line 1399
	jal	ra, o_param_r3.2622	! line 1399
	lw	ra, 0(sp)	! line 1399
	addi	sp, sp, 56	! line 1399
	flw	f1, -28(sp)	! line 1399
	fmul	f0, f0, f1	! line 1399
	lw	t0, -8(sp)	! line 1399
	mv	zero, t0	! line 1399
	fsw	f0, -52(sp)	! line 1399
	mv	tmp, ra	! line 1399
	subi	sp, sp, 56	! line 1399
	sw	ra, 0(sp)	! line 1399
	jal	ra, o_param_r2.2620	! line 1399
	lw	ra, 0(sp)	! line 1399
	addi	sp, sp, 56	! line 1399
	flw	f1, -36(sp)	! line 1399
	fmul	f0, f0, f1	! line 1399
	flw	f2, -52(sp)	! line 1399
	fadd	f0, f2, f0	! line 1399
	fhalf	f0, f0	! line 1399
	flw	f2, -40(sp)	! line 1399
	fadd	f0, f0, f2	! line 1399
	lw	t0, -4(sp)	! line 1399
	fsw	f0, 0(t0)	! line 1399
	lw	t1, -8(sp)	! line 1400
	mv	zero, t1	! line 1400
	mv	tmp, ra	! line 1400
	mv	t0, t1	! line 1400
	subi	sp, sp, 56	! line 1400
	sw	ra, 0(sp)	! line 1400
	jal	ra, o_param_r3.2622	! line 1400
	lw	ra, 0(sp)	! line 1400
	addi	sp, sp, 56	! line 1400
	flw	f1, -20(sp)	! line 1400
	fmul	f0, f0, f1	! line 1400
	lw	t0, -8(sp)	! line 1400
	mv	zero, t0	! line 1400
	fsw	f0, -56(sp)	! line 1400
	mv	tmp, ra	! line 1400
	subi	sp, sp, 64	! line 1400
	sw	ra, 0(sp)	! line 1400
	jal	ra, o_param_r1.2618	! line 1400
	lw	ra, 0(sp)	! line 1400
	addi	sp, sp, 64	! line 1400
	flw	f1, -36(sp)	! line 1400
	fmul	f0, f0, f1	! line 1400
	flw	f1, -56(sp)	! line 1400
	fadd	f0, f1, f0	! line 1400
	fhalf	f0, f0	! line 1400
	flw	f1, -44(sp)	! line 1400
	fadd	f0, f0, f1	! line 1400
	lw	t0, -4(sp)	! line 1400
	fsw	f0, 4(t0)	! line 1400
	lw	t1, -8(sp)	! line 1401
	mv	zero, t1	! line 1401
	mv	tmp, ra	! line 1401
	mv	t0, t1	! line 1401
	subi	sp, sp, 64	! line 1401
	sw	ra, 0(sp)	! line 1401
	jal	ra, o_param_r2.2620	! line 1401
	lw	ra, 0(sp)	! line 1401
	addi	sp, sp, 64	! line 1401
	flw	f1, -20(sp)	! line 1401
	fmul	f0, f0, f1	! line 1401
	lw	t0, -8(sp)	! line 1401
	mv	zero, t0	! line 1401
	fsw	f0, -60(sp)	! line 1401
	mv	tmp, ra	! line 1401
	subi	sp, sp, 64	! line 1401
	sw	ra, 0(sp)	! line 1401
	jal	ra, o_param_r1.2618	! line 1401
	lw	ra, 0(sp)	! line 1401
	addi	sp, sp, 64	! line 1401
	flw	f1, -28(sp)	! line 1401
	fmul	f0, f0, f1	! line 1401
	flw	f1, -60(sp)	! line 1401
	fadd	f0, f1, f0	! line 1401
	fhalf	f0, f0	! line 1401
	flw	f1, -48(sp)	! line 1401
	fadd	f0, f0, f1	! line 1401
	lw	t0, -4(sp)	! line 1401
	fsw	f0, 8(t0)	! line 1401
beq_cont.10120:
	lw	t1, -8(sp)	! line 1403
	mv	zero, t1	! line 1403
	mv	tmp, ra	! line 1403
	mv	t0, t1	! line 1403
	subi	sp, sp, 64	! line 1403
	sw	ra, 0(sp)	! line 1403
	jal	ra, o_isinvert.2590	! line 1403
	lw	ra, 0(sp)	! line 1403
	addi	sp, sp, 64	! line 1403
	mv	t1, t0	! line 1403
	lw	t0, -4(sp)	! line 1403
	mv	zero, t0	! line 1403
	mv	zero, t1	! line 1403
	jal	%zero, 	vecunit_sgn.2559	! line 1403
get_nvector.2850:
	lw	t2, 12(t6)	! line 0
	lw	t3, 8(t6)	! line 0
	lw	t4, 4(t6)	! line 0
	mv	zero, t0	! line 1408
	sw	t2, -4(sp)	! line 1408
	sw	t4, -8(sp)	! line 1408
	sw	t0, -12(sp)	! line 1408
	sw	t3, -16(sp)	! line 1408
	sw	t1, -20(sp)	! line 1408
	mv	tmp, ra	! line 1408
	subi	sp, sp, 24	! line 1408
	sw	ra, 0(sp)	! line 1408
	jal	ra, o_form.2586	! line 1408
	lw	ra, 0(sp)	! line 1408
	addi	sp, sp, 24	! line 1408
	li	t1, 1	! line 1409
	bne	t0, t1, beq_else.10121	! line 1409-1414
	lw	t0, -20(sp)	! line 1410
	mv	zero, t0	! line 1410
	lw	t6, -16(sp)	! line 1410
	lw	tmp, 0(t6)	! line 1410
	jalr	%zero, tmp, 0	! line 1410
beq_else.10121:
	li	t1, 2	! line 1411
	bne	t0, t1, beq_else.10122	! line 1411-1414
	lw	t0, -12(sp)	! line 1412
	mv	zero, t0	! line 1412
	lw	t6, -8(sp)	! line 1412
	lw	tmp, 0(t6)	! line 1412
	jalr	%zero, tmp, 0	! line 1412
beq_else.10122:
	lw	t0, -12(sp)	! line 1414
	mv	zero, t0	! line 1414
	lw	t6, -4(sp)	! line 1414
	lw	tmp, 0(t6)	! line 1414
	jalr	%zero, tmp, 0	! line 1414
utexture.2853:
	lw	t2, 12(t6)	! line 0
	lw	t3, 8(t6)	! line 0
	lw	t4, 4(t6)	! line 0
	mv	zero, t0	! line 1422
	sw	t4, -4(sp)	! line 1422
	sw	t3, -8(sp)	! line 1422
	sw	t1, -12(sp)	! line 1422
	sw	t2, -16(sp)	! line 1422
	sw	t0, -20(sp)	! line 1422
	mv	tmp, ra	! line 1422
	subi	sp, sp, 24	! line 1422
	sw	ra, 0(sp)	! line 1422
	jal	ra, o_texturetype.2584	! line 1422
	lw	ra, 0(sp)	! line 1422
	addi	sp, sp, 24	! line 1422
	lw	t1, -20(sp)	! line 1424
	mv	zero, t1	! line 1424
	sw	t0, -24(sp)	! line 1424
	mv	tmp, ra	! line 1424
	mv	t0, t1	! line 1424
	subi	sp, sp, 32	! line 1424
	sw	ra, 0(sp)	! line 1424
	jal	ra, o_color_red.2612	! line 1424
	lw	ra, 0(sp)	! line 1424
	addi	sp, sp, 32	! line 1424
	lw	t0, -16(sp)	! line 1424
	fsw	f0, 0(t0)	! line 1424
	lw	t1, -20(sp)	! line 1425
	mv	zero, t1	! line 1425
	mv	tmp, ra	! line 1425
	mv	t0, t1	! line 1425
	subi	sp, sp, 32	! line 1425
	sw	ra, 0(sp)	! line 1425
	jal	ra, o_color_green.2614	! line 1425
	lw	ra, 0(sp)	! line 1425
	addi	sp, sp, 32	! line 1425
	lw	t0, -16(sp)	! line 1425
	fsw	f0, 4(t0)	! line 1425
	lw	t1, -20(sp)	! line 1426
	mv	zero, t1	! line 1426
	mv	tmp, ra	! line 1426
	mv	t0, t1	! line 1426
	subi	sp, sp, 32	! line 1426
	sw	ra, 0(sp)	! line 1426
	jal	ra, o_color_blue.2616	! line 1426
	lw	ra, 0(sp)	! line 1426
	addi	sp, sp, 32	! line 1426
	lw	t0, -16(sp)	! line 1426
	fsw	f0, 8(t0)	! line 1426
	li	t1, 1	! line 1427
	lw	t2, -24(sp)	! line 1427-1491
	bne	t2, t1, beq_else.10123	! line 1427-1491
	lw	t1, -12(sp)	! line 1430
	flw	f0, 0(t1)	! line 1430
	lw	t2, -20(sp)	! line 1430
	mv	zero, t2	! line 1430
	fsw	f0, -28(sp)	! line 1430
	mv	tmp, ra	! line 1430
	mv	t0, t2	! line 1430
	subi	sp, sp, 32	! line 1430
	sw	ra, 0(sp)	! line 1430
	jal	ra, o_param_x.2602	! line 1430
	lw	ra, 0(sp)	! line 1430
	addi	sp, sp, 32	! line 1430
	flw	f1, -28(sp)	! line 1430
	fsub	f0, f1, f0	! line 1430
	la	tmp, l.7119
	flw	f1, 0(tmp)	! line 1432
	fmul	f1, f1, f0	! line 1432
	floor	f1, f1	! line 1432
	la	tmp, l.7120
	flw	f2, 0(tmp)	! line 1432
	fmul	f1, f1, f2	! line 1432
	fsub	f0, f0, f1	! line 1433
	la	tmp, l.7107
	flw	f1, 0(tmp)	! line 1433
	fless	t0, f0, f1	! line 1432-1433
	lw	t1, -12(sp)	! line 1435
	flw	f0, 8(t1)	! line 1435
	lw	t1, -20(sp)	! line 1435
	mv	zero, t1	! line 1435
	sw	t0, -32(sp)	! line 1435
	fsw	f0, -36(sp)	! line 1435
	mv	tmp, ra	! line 1435
	mv	t0, t1	! line 1435
	subi	sp, sp, 40	! line 1435
	sw	ra, 0(sp)	! line 1435
	jal	ra, o_param_z.2606	! line 1435
	lw	ra, 0(sp)	! line 1435
	addi	sp, sp, 40	! line 1435
	flw	f1, -36(sp)	! line 1435
	fsub	f0, f1, f0	! line 1435
	la	tmp, l.7119
	flw	f1, 0(tmp)	! line 1437
	fmul	f1, f1, f0	! line 1437
	floor	f1, f1	! line 1437
	la	tmp, l.7120
	flw	f2, 0(tmp)	! line 1437
	fmul	f1, f1, f2	! line 1437
	fsub	f0, f0, f1	! line 1438
	la	tmp, l.7107
	flw	f1, 0(tmp)	! line 1438
	fless	t0, f0, f1	! line 1437-1438
	lw	t1, -32(sp)	! line 1441-1443
	bne	t1, zero, beq_else.10124	! line 1441-1443
	bne	t0, zero, beq_else.10126	! line 1443
	la	tmp, l.7099
	flw	f0, 0(tmp)	! line 1443
	jal	%zero, beq_cont.10127	! line 1443
beq_else.10126:
	la	tmp, l.6163
	flw	f0, 0(tmp)	! line 1443
beq_cont.10127:
	jal	%zero, beq_cont.10125	! line 1441-1443
beq_else.10124:
	bne	t0, zero, beq_else.10128	! line 1442
	la	tmp, l.6163
	flw	f0, 0(tmp)	! line 1442
	jal	%zero, beq_cont.10129	! line 1442
beq_else.10128:
	la	tmp, l.7099
	flw	f0, 0(tmp)	! line 1442
beq_cont.10129:
beq_cont.10125:
	lw	t0, -16(sp)	! line 1440-1443
	fsw	f0, 4(t0)	! line 1440-1443
	ret
beq_else.10123:
	li	t1, 2	! line 1445
	bne	t2, t1, beq_else.10131	! line 1445-1491
	lw	t1, -12(sp)	! line 1448
	flw	f0, 4(t1)	! line 1448
	la	tmp, l.7113
	flw	f1, 0(tmp)	! line 1448
	fmul	f0, f0, f1	! line 1448
	mv	zero, f0	! line 1448
	lw	t6, -8(sp)	! line 1448
	subi	sp, sp, 40	! line 1448
	sw	ra, 0(sp)	! line 1448
	lw	tmp, 0(t6)	! line 1448
	jalr	ra, tmp, 0	! line 1448
	lw	ra, 0(sp)	! line 1448
	addi	sp, sp, 40	! line 1448
	fsqr	f0, f0	! line 1448
	la	tmp, l.7099
	flw	f1, 0(tmp)	! line 1449
	fmul	f1, f1, f0	! line 1449
	lw	t0, -16(sp)	! line 1449
	fsw	f1, 0(t0)	! line 1449
	la	tmp, l.7099
	flw	f1, 0(tmp)	! line 1450
	la	tmp, l.6146
	flw	f2, 0(tmp)	! line 1450
	fsub	f0, f2, f0	! line 1450
	fmul	f0, f1, f0	! line 1450
	fsw	f0, 4(t0)	! line 1450
	ret
beq_else.10131:
	li	t1, 3	! line 1452
	bne	t2, t1, beq_else.10133	! line 1452-1491
	lw	t1, -12(sp)	! line 1455
	flw	f0, 0(t1)	! line 1455
	lw	t2, -20(sp)	! line 1455
	mv	zero, t2	! line 1455
	fsw	f0, -40(sp)	! line 1455
	mv	tmp, ra	! line 1455
	mv	t0, t2	! line 1455
	subi	sp, sp, 48	! line 1455
	sw	ra, 0(sp)	! line 1455
	jal	ra, o_param_x.2602	! line 1455
	lw	ra, 0(sp)	! line 1455
	addi	sp, sp, 48	! line 1455
	flw	f1, -40(sp)	! line 1455
	fsub	f0, f1, f0	! line 1455
	lw	t0, -12(sp)	! line 1456
	flw	f1, 8(t0)	! line 1456
	lw	t0, -20(sp)	! line 1456
	mv	zero, t0	! line 1456
	fsw	f0, -44(sp)	! line 1456
	fsw	f1, -48(sp)	! line 1456
	mv	tmp, ra	! line 1456
	subi	sp, sp, 56	! line 1456
	sw	ra, 0(sp)	! line 1456
	jal	ra, o_param_z.2606	! line 1456
	lw	ra, 0(sp)	! line 1456
	addi	sp, sp, 56	! line 1456
	flw	f1, -48(sp)	! line 1456
	fsub	f0, f1, f0	! line 1456
	flw	f1, -44(sp)	! line 1457
	fsqr	f1, f1	! line 1457
	fsqr	f0, f0	! line 1457
	fadd	f0, f1, f0	! line 1457
	fsqrt	f0, f0	! line 1457
	la	tmp, l.7107
	flw	f1, 0(tmp)	! line 1457
	finv	f1, f1	! line 1457
	fmul	f0, f0, f1	! line 1457
	floor	f1, f0	! line 1458
	fsub	f0, f0, f1	! line 1458
	la	tmp, l.7089
	flw	f1, 0(tmp)	! line 1458
	fmul	f0, f0, f1	! line 1458
	mv	zero, f0	! line 1459
	lw	t6, -4(sp)	! line 1459
	subi	sp, sp, 56	! line 1459
	sw	ra, 0(sp)	! line 1459
	lw	tmp, 0(t6)	! line 1459
	jalr	ra, tmp, 0	! line 1459
	lw	ra, 0(sp)	! line 1459
	addi	sp, sp, 56	! line 1459
	fsqr	f0, f0	! line 1459
	la	tmp, l.7099
	flw	f1, 0(tmp)	! line 1460
	fmul	f1, f1, f0	! line 1460
	lw	t0, -16(sp)	! line 1460
	fsw	f1, 4(t0)	! line 1460
	la	tmp, l.6146
	flw	f1, 0(tmp)	! line 1461
	fsub	f0, f1, f0	! line 1461
	la	tmp, l.7099
	flw	f1, 0(tmp)	! line 1461
	fmul	f0, f0, f1	! line 1461
	fsw	f0, 8(t0)	! line 1461
	ret
beq_else.10133:
	li	t1, 4	! line 1463
	bne	t2, t1, beq_else.10135	! line 1463-1491
	lw	t1, -12(sp)	! line 1465
	flw	f0, 0(t1)	! line 1465
	lw	t2, -20(sp)	! line 1465
	mv	zero, t2	! line 1465
	fsw	f0, -52(sp)	! line 1465
	mv	tmp, ra	! line 1465
	mv	t0, t2	! line 1465
	subi	sp, sp, 56	! line 1465
	sw	ra, 0(sp)	! line 1465
	jal	ra, o_param_x.2602	! line 1465
	lw	ra, 0(sp)	! line 1465
	addi	sp, sp, 56	! line 1465
	flw	f1, -52(sp)	! line 1465
	fsub	f0, f1, f0	! line 1465
	lw	t0, -20(sp)	! line 1465
	mv	zero, t0	! line 1465
	fsw	f0, -56(sp)	! line 1465
	mv	tmp, ra	! line 1465
	subi	sp, sp, 64	! line 1465
	sw	ra, 0(sp)	! line 1465
	jal	ra, o_param_a.2594	! line 1465
	lw	ra, 0(sp)	! line 1465
	addi	sp, sp, 64	! line 1465
	fsqrt	f0, f0	! line 1465
	flw	f1, -56(sp)	! line 1465
	fmul	f0, f1, f0	! line 1465
	lw	t0, -12(sp)	! line 1466
	flw	f1, 8(t0)	! line 1466
	lw	t1, -20(sp)	! line 1466
	mv	zero, t1	! line 1466
	fsw	f0, -60(sp)	! line 1466
	fsw	f1, -64(sp)	! line 1466
	mv	tmp, ra	! line 1466
	mv	t0, t1	! line 1466
	subi	sp, sp, 72	! line 1466
	sw	ra, 0(sp)	! line 1466
	jal	ra, o_param_z.2606	! line 1466
	lw	ra, 0(sp)	! line 1466
	addi	sp, sp, 72	! line 1466
	flw	f1, -64(sp)	! line 1466
	fsub	f0, f1, f0	! line 1466
	lw	t0, -20(sp)	! line 1466
	mv	zero, t0	! line 1466
	fsw	f0, -68(sp)	! line 1466
	mv	tmp, ra	! line 1466
	subi	sp, sp, 72	! line 1466
	sw	ra, 0(sp)	! line 1466
	jal	ra, o_param_c.2598	! line 1466
	lw	ra, 0(sp)	! line 1466
	addi	sp, sp, 72	! line 1466
	fsqrt	f0, f0	! line 1466
	flw	f1, -68(sp)	! line 1466
	fmul	f0, f1, f0	! line 1466
	flw	f1, -60(sp)	! line 1467
	fsqr	f2, f1	! line 1467
	fsqr	f3, f0	! line 1467
	fadd	f2, f2, f3	! line 1467
	fabs	f3, f1	! line 1469
	la	tmp, l.7084
	flw	f4, 0(tmp)	! line 1469
	fless	t0, f3, f4	! line 1469
	fsw	f2, -72(sp)	! line 1469-1474
	bne	t0, zero, beq_else.10136	! line 1469-1474
	finv	f1, f1	! line 1472
	fmul	f0, f0, f1	! line 1472
	fabs	f0, f0	! line 1472
	mv	zero, f0	! line 1474
	mv	tmp, ra	! line 1474
	subi	sp, sp, 80	! line 1474
	sw	ra, 0(sp)	! line 1474
	jal	ra, atan.2534	! line 1474
	lw	ra, 0(sp)	! line 1474
	addi	sp, sp, 80	! line 1474
	la	tmp, l.7088
	flw	f1, 0(tmp)	! line 1474
	fmul	f0, f0, f1	! line 1474
	la	tmp, l.7089
	flw	f1, 0(tmp)	! line 1474
	finv	f1, f1	! line 1474
	fmul	f0, f0, f1	! line 1474
	jal	%zero, beq_cont.10137	! line 1469-1474
beq_else.10136:
	la	tmp, l.7085
	flw	f0, 0(tmp)	! line 1470
beq_cont.10137:
	floor	f1, f0	! line 1476
	fsub	f0, f0, f1	! line 1476
	lw	t0, -12(sp)	! line 1478
	flw	f1, 4(t0)	! line 1478
	lw	t0, -20(sp)	! line 1478
	mv	zero, t0	! line 1478
	fsw	f0, -76(sp)	! line 1478
	fsw	f1, -80(sp)	! line 1478
	mv	tmp, ra	! line 1478
	subi	sp, sp, 88	! line 1478
	sw	ra, 0(sp)	! line 1478
	jal	ra, o_param_y.2604	! line 1478
	lw	ra, 0(sp)	! line 1478
	addi	sp, sp, 88	! line 1478
	flw	f1, -80(sp)	! line 1478
	fsub	f0, f1, f0	! line 1478
	lw	t0, -20(sp)	! line 1478
	mv	zero, t0	! line 1478
	fsw	f0, -84(sp)	! line 1478
	mv	tmp, ra	! line 1478
	subi	sp, sp, 88	! line 1478
	sw	ra, 0(sp)	! line 1478
	jal	ra, o_param_b.2596	! line 1478
	lw	ra, 0(sp)	! line 1478
	addi	sp, sp, 88	! line 1478
	fsqrt	f0, f0	! line 1478
	flw	f1, -84(sp)	! line 1478
	fmul	f0, f1, f0	! line 1478
	flw	f1, -72(sp)	! line 1480
	fabs	f2, f1	! line 1480
	la	tmp, l.7084
	flw	f3, 0(tmp)	! line 1480
	fless	t0, f2, f3	! line 1480
	bne	t0, zero, beq_else.10138	! line 1480-1484
	finv	f1, f1	! line 1483
	fmul	f0, f0, f1	! line 1483
	fabs	f0, f0	! line 1483
	mv	zero, f0	! line 1484
	mv	tmp, ra	! line 1484
	subi	sp, sp, 88	! line 1484
	sw	ra, 0(sp)	! line 1484
	jal	ra, atan.2534	! line 1484
	lw	ra, 0(sp)	! line 1484
	addi	sp, sp, 88	! line 1484
	la	tmp, l.7088
	flw	f1, 0(tmp)	! line 1484
	fmul	f0, f0, f1	! line 1484
	la	tmp, l.7089
	flw	f1, 0(tmp)	! line 1484
	finv	f1, f1	! line 1484
	fmul	f0, f0, f1	! line 1484
	jal	%zero, beq_cont.10139	! line 1480-1484
beq_else.10138:
	la	tmp, l.7085
	flw	f0, 0(tmp)	! line 1481
beq_cont.10139:
	floor	f1, f0	! line 1486
	fsub	f0, f0, f1	! line 1486
	la	tmp, l.7097
	flw	f1, 0(tmp)	! line 1487
	la	tmp, l.7098
	flw	f2, 0(tmp)	! line 1487
	flw	f3, -76(sp)	! line 1487
	fsub	f2, f2, f3	! line 1487
	fsqr	f2, f2	! line 1487
	fsub	f1, f1, f2	! line 1487
	la	tmp, l.7098
	flw	f2, 0(tmp)	! line 1487
	fsub	f0, f2, f0	! line 1487
	fsqr	f0, f0	! line 1487
	fsub	f0, f1, f0	! line 1487
	fisneg	t0, f0	! line 1488
	bne	t0, zero, beq_else.10140	! line 1488
	jal	%zero, beq_cont.10141	! line 1488
beq_else.10140:
	la	tmp, l.6163
	flw	f0, 0(tmp)	! line 1488
beq_cont.10141:
	la	tmp, l.7099
	flw	f1, 0(tmp)	! line 1489
	fmul	f0, f1, f0	! line 1489
	la	tmp, l.7100
	flw	f1, 0(tmp)	! line 1489
	finv	f1, f1	! line 1489
	fmul	f0, f0, f1	! line 1489
	lw	t0, -16(sp)	! line 1489
	fsw	f0, 8(t0)	! line 1489
	ret
beq_else.10135:
	ret
add_light.2856:
	lw	t1, 8(t6)	! line 0
	lw	t0, 4(t6)	! line 0
	fispos	t2, f0	! line 1500
	sw	t0, -4(sp)	! line 1500-1502
	fsw	f2, -8(sp)	! line 1500-1502
	fsw	f1, -12(sp)	! line 1500-1502
	bne	t2, zero, beq_else.10144	! line 1500-1502
	jal	%zero, beq_cont.10145	! line 1500-1502
beq_else.10144:
	mv	zero, t0	! line 1501
	mv	zero, f0	! line 1501
	mv	zero, t1	! line 1501
	mv	tmp, ra	! line 1501
	subi	sp, sp, 16	! line 1501
	sw	ra, 0(sp)	! line 1501
	jal	ra, vecaccum.2570	! line 1501
	lw	ra, 0(sp)	! line 1501
	addi	sp, sp, 16	! line 1501
beq_cont.10145:
	flw	f0, -12(sp)	! line 1505
	fispos	t0, f0	! line 1505
	bne	t0, zero, beq_else.10146	! line 1505-1510
	ret
beq_else.10146:
	fsqr	f0, f0	! line 1506
	fsqr	f0, f0	! line 1506
	flw	f1, -8(sp)	! line 1506
	fmul	f0, f0, f1	! line 1506
	lw	t0, -4(sp)	! line 1507
	flw	f1, 0(t0)	! line 1507
	fadd	f1, f1, f0	! line 1507
	fsw	f1, 0(t0)	! line 1507
	flw	f1, 4(t0)	! line 1508
	fadd	f1, f1, f0	! line 1508
	fsw	f1, 4(t0)	! line 1508
	flw	f1, 8(t0)	! line 1509
	fadd	f0, f1, f0	! line 1509
	fsw	f0, 8(t0)	! line 1509
	ret
trace_reflections.2860:
	lw	t2, 32(t6)	! line 0
	lw	t3, 28(t6)	! line 0
	lw	t4, 24(t6)	! line 0
	lw	t5, 20(t6)	! line 0
	lw	s0, 16(t6)	! line 0
	lw	s1, 12(t6)	! line 0
	lw	s2, 8(t6)	! line 0
	sw	t6, -4(sp)	! line 0
	lw	t6, 4(t6)	! line 0
	blt	t0, zero, bge_else.10149	! line 1516-1536
	sw	t0, -8(sp)	! line 1517
	slli	t0, t0, 2	! line 1517
	add	t0, t3, t0	! line 1517
	lw	t0, 0(t0)	! line 1517
	mv	zero, t0	! line 1518
	sw	t6, -12(sp)	! line 1518
	fsw	f1, -16(sp)	! line 1518
	sw	t1, -20(sp)	! line 1518
	fsw	f0, -24(sp)	! line 1518
	sw	t5, -28(sp)	! line 1518
	sw	t2, -32(sp)	! line 1518
	sw	t4, -36(sp)	! line 1518
	sw	t0, -40(sp)	! line 1518
	sw	s1, -44(sp)	! line 1518
	sw	s2, -48(sp)	! line 1518
	sw	s0, -52(sp)	! line 1518
	mv	tmp, ra	! line 1518
	subi	sp, sp, 56	! line 1518
	sw	ra, 0(sp)	! line 1518
	jal	ra, r_dvec.2651	! line 1518
	lw	ra, 0(sp)	! line 1518
	addi	sp, sp, 56	! line 1518
	mv	zero, t0	! line 1521
	lw	t6, -52(sp)	! line 1521
	sw	t0, -56(sp)	! line 1521
	subi	sp, sp, 64	! line 1521
	sw	ra, 0(sp)	! line 1521
	lw	tmp, 0(t6)	! line 1521
	jalr	ra, tmp, 0	! line 1521
	lw	ra, 0(sp)	! line 1521
	addi	sp, sp, 64	! line 1521
	bne	t0, zero, beq_else.10150	! line 1521-1534
	jal	%zero, beq_cont.10151	! line 1521-1534
beq_else.10150:
	lw	t0, -48(sp)	! line 1522
	lw	t0, 0(t0)	! line 1522
	slli	t0, t0, 2	! line 1522
	lw	t1, -44(sp)	! line 1522
	lw	t1, 0(t1)	! line 1522
	add	t0, t0, t1	! line 1522
	lw	t1, -40(sp)	! line 1523
	mv	zero, t1	! line 1523
	sw	t0, -60(sp)	! line 1523
	mv	tmp, ra	! line 1523
	mv	t0, t1	! line 1523
	subi	sp, sp, 64	! line 1523
	sw	ra, 0(sp)	! line 1523
	jal	ra, r_surface_id.2649	! line 1523
	lw	ra, 0(sp)	! line 1523
	addi	sp, sp, 64	! line 1523
	lw	t1, -60(sp)	! line 1523-1533
	bne	t1, t0, beq_else.10152	! line 1523-1533
	lw	t0, -36(sp)	! line 1525
	lw	t1, 0(t0)	! line 1525
	mv	zero, t1	! line 1525
	lw	t6, -32(sp)	! line 1525
	mv	t0, zero	! line 1525
	subi	sp, sp, 64	! line 1525
	sw	ra, 0(sp)	! line 1525
	lw	tmp, 0(t6)	! line 1525
	jalr	ra, tmp, 0	! line 1525
	lw	ra, 0(sp)	! line 1525
	addi	sp, sp, 64	! line 1525
	bne	t0, zero, beq_else.10154	! line 1525-1532
	lw	t0, -56(sp)	! line 1527
	mv	zero, t0	! line 1527
	mv	tmp, ra	! line 1527
	subi	sp, sp, 64	! line 1527
	sw	ra, 0(sp)	! line 1527
	jal	ra, d_vec.2645	! line 1527
	lw	ra, 0(sp)	! line 1527
	addi	sp, sp, 64	! line 1527
	mv	t1, t0	! line 1527
	lw	t0, -28(sp)	! line 1527
	mv	zero, t0	! line 1527
	mv	zero, t1	! line 1527
	mv	tmp, ra	! line 1527
	subi	sp, sp, 64	! line 1527
	sw	ra, 0(sp)	! line 1527
	jal	ra, veciprod.2562	! line 1527
	lw	ra, 0(sp)	! line 1527
	addi	sp, sp, 64	! line 1527
	lw	t0, -40(sp)	! line 1528
	mv	zero, t0	! line 1528
	fsw	f0, -64(sp)	! line 1528
	mv	tmp, ra	! line 1528
	subi	sp, sp, 72	! line 1528
	sw	ra, 0(sp)	! line 1528
	jal	ra, r_bright.2653	! line 1528
	lw	ra, 0(sp)	! line 1528
	addi	sp, sp, 72	! line 1528
	flw	f1, -24(sp)	! line 1529
	fmul	f2, f1, f0	! line 1529
	flw	f3, -64(sp)	! line 1529
	fmul	f2, f2, f3	! line 1529
	lw	t0, -56(sp)	! line 1530
	mv	zero, t0	! line 1530
	fsw	f2, -68(sp)	! line 1530
	fsw	f0, -72(sp)	! line 1530
	mv	tmp, ra	! line 1530
	subi	sp, sp, 80	! line 1530
	sw	ra, 0(sp)	! line 1530
	jal	ra, d_vec.2645	! line 1530
	lw	ra, 0(sp)	! line 1530
	addi	sp, sp, 80	! line 1530
	mv	t1, t0	! line 1530
	lw	t0, -20(sp)	! line 1530
	mv	zero, t0	! line 1530
	mv	zero, t1	! line 1530
	mv	tmp, ra	! line 1530
	subi	sp, sp, 80	! line 1530
	sw	ra, 0(sp)	! line 1530
	jal	ra, veciprod.2562	! line 1530
	lw	ra, 0(sp)	! line 1530
	addi	sp, sp, 80	! line 1530
	flw	f1, -72(sp)	! line 1530
	fmul	f1, f0, f1	! line 1530
	flw	f0, -68(sp)	! line 1531
	mv	zero, f0	! line 1531
	mv	zero, f1	! line 1531
	flw	f2, -16(sp)	! line 1531
	mv	zero, f2	! line 1531
	lw	t6, -12(sp)	! line 1531
	subi	sp, sp, 80	! line 1531
	sw	ra, 0(sp)	! line 1531
	lw	tmp, 0(t6)	! line 1531
	jalr	ra, tmp, 0	! line 1531
	lw	ra, 0(sp)	! line 1531
	addi	sp, sp, 80	! line 1531
	jal	%zero, beq_cont.10155	! line 1525-1532
beq_else.10154:
beq_cont.10155:
	jal	%zero, beq_cont.10153	! line 1523-1533
beq_else.10152:
beq_cont.10153:
beq_cont.10151:
	lw	t0, -8(sp)	! line 1535
	subi	t0, t0, 1	! line 1535
	mv	zero, t0	! line 1535
	flw	f0, -24(sp)	! line 1535
	mv	zero, f0	! line 1535
	flw	f1, -16(sp)	! line 1535
	mv	zero, f1	! line 1535
	lw	t1, -20(sp)	! line 1535
	mv	zero, t1	! line 1535
	lw	t6, -4(sp)	! line 1535
	lw	tmp, 0(t6)	! line 1535
	jalr	%zero, tmp, 0	! line 1535
bge_else.10149:
	ret
trace_ray.2865:
	lw	t3, 80(t6)	! line 0
	lw	t4, 76(t6)	! line 0
	lw	t5, 72(t6)	! line 0
	lw	s0, 68(t6)	! line 0
	lw	s1, 64(t6)	! line 0
	lw	s2, 60(t6)	! line 0
	sw	t5, -4(sp)	! line 0
	lw	t5, 56(t6)	! line 0
	sw	t4, -8(sp)	! line 0
	lw	t4, 52(t6)	! line 0
	sw	t5, -12(sp)	! line 0
	lw	t5, 48(t6)	! line 0
	sw	s2, -16(sp)	! line 0
	lw	s2, 44(t6)	! line 0
	sw	t5, -20(sp)	! line 0
	lw	t5, 40(t6)	! line 0
	sw	t5, -24(sp)	! line 0
	lw	t5, 36(t6)	! line 0
	sw	t5, -28(sp)	! line 0
	lw	t5, 32(t6)	! line 0
	sw	s0, -32(sp)	! line 0
	lw	s0, 28(t6)	! line 0
	sw	t3, -36(sp)	! line 0
	lw	t3, 24(t6)	! line 0
	sw	t3, -40(sp)	! line 0
	lw	t3, 20(t6)	! line 0
	sw	t3, -44(sp)	! line 0
	lw	t3, 16(t6)	! line 0
	sw	s1, -48(sp)	! line 0
	lw	s1, 12(t6)	! line 0
	sw	s1, -52(sp)	! line 0
	lw	s1, 8(t6)	! line 0
	sw	t6, -56(sp)	! line 0
	lw	t6, 4(t6)	! line 0
	sw	t6, -60(sp)	! line 1542
	li	t6, 4	! line 1542
	blt	t6, t0, bge_else.10157	! line 1542-1623
	mv	zero, t2	! line 1543
	fsw	f1, -64(sp)	! line 1543
	sw	t2, -68(sp)	! line 1543
	sw	s2, -72(sp)	! line 1543
	sw	t3, -76(sp)	! line 1543
	sw	t4, -80(sp)	! line 1543
	sw	s1, -84(sp)	! line 1543
	fsw	f0, -88(sp)	! line 1543
	sw	t5, -92(sp)	! line 1543
	sw	t0, -96(sp)	! line 1543
	sw	s0, -100(sp)	! line 1543
	sw	t1, -104(sp)	! line 1543
	mv	tmp, ra	! line 1543
	mv	t0, t2	! line 1543
	subi	sp, sp, 112	! line 1543
	sw	ra, 0(sp)	! line 1543
	jal	ra, p_surface_ids.2630	! line 1543
	lw	ra, 0(sp)	! line 1543
	addi	sp, sp, 112	! line 1543
	lw	t1, -104(sp)	! line 1544
	mv	zero, t1	! line 1544
	lw	t6, -100(sp)	! line 1544
	sw	t0, -108(sp)	! line 1544
	mv	t0, t1	! line 1544
	subi	sp, sp, 112	! line 1544
	sw	ra, 0(sp)	! line 1544
	lw	tmp, 0(t6)	! line 1544
	jalr	ra, tmp, 0	! line 1544
	lw	ra, 0(sp)	! line 1544
	addi	sp, sp, 112	! line 1544
	bne	t0, zero, beq_else.10158	! line 1544-1622
	li	t0, -1	! line 1607
	lw	t1, -96(sp)	! line 1607
	slli	t2, t1, 2	! line 1607
	lw	t3, -108(sp)	! line 1607
	add	t2, t3, t2	! line 1607
	sw	t0, 0(t2)	! line 1607
	bne	t1, zero, beq_else.10159	! line 1609-1621
	ret
beq_else.10159:
	lw	t0, -104(sp)	! line 1610
	mv	zero, t0	! line 1610
	lw	t1, -92(sp)	! line 1610
	mv	zero, t1	! line 1610
	mv	tmp, ra	! line 1610
	subi	sp, sp, 112	! line 1610
	sw	ra, 0(sp)	! line 1610
	jal	ra, veciprod.2562	! line 1610
	lw	ra, 0(sp)	! line 1610
	addi	sp, sp, 112	! line 1610
	fneg	f0, f0	! line 1610
	fispos	t0, f0	! line 1612
	bne	t0, zero, beq_else.10161	! line 1612-1620
	ret
beq_else.10161:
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
beq_else.10158:
	lw	t0, -76(sp)	! line 1546
	lw	t0, 0(t0)	! line 1546
	slli	t1, t0, 2	! line 1547
	lw	t2, -72(sp)	! line 1547
	add	t1, t2, t1	! line 1547
	lw	t1, 0(t1)	! line 1547
	mv	zero, t1	! line 1548
	sw	t0, -112(sp)	! line 1548
	sw	t1, -116(sp)	! line 1548
	mv	tmp, ra	! line 1548
	mv	t0, t1	! line 1548
	subi	sp, sp, 120	! line 1548
	sw	ra, 0(sp)	! line 1548
	jal	ra, o_reflectiontype.2588	! line 1548
	lw	ra, 0(sp)	! line 1548
	addi	sp, sp, 120	! line 1548
	lw	t1, -116(sp)	! line 1549
	mv	zero, t1	! line 1549
	sw	t0, -120(sp)	! line 1549
	mv	tmp, ra	! line 1549
	mv	t0, t1	! line 1549
	subi	sp, sp, 128	! line 1549
	sw	ra, 0(sp)	! line 1549
	jal	ra, o_diffuse.2608	! line 1549
	lw	ra, 0(sp)	! line 1549
	addi	sp, sp, 128	! line 1549
	flw	f1, -88(sp)	! line 1549
	fmul	f0, f0, f1	! line 1549
	lw	t0, -116(sp)	! line 1551
	mv	zero, t0	! line 1551
	lw	t1, -104(sp)	! line 1551
	mv	zero, t1	! line 1551
	lw	t6, -52(sp)	! line 1551
	fsw	f0, -124(sp)	! line 1551
	subi	sp, sp, 128	! line 1551
	sw	ra, 0(sp)	! line 1551
	lw	tmp, 0(t6)	! line 1551
	jalr	ra, tmp, 0	! line 1551
	lw	ra, 0(sp)	! line 1551
	addi	sp, sp, 128	! line 1551
	lw	t0, -48(sp)	! line 1552
	mv	zero, t0	! line 1552
	lw	t1, -44(sp)	! line 1552
	mv	zero, t1	! line 1552
	mv	tmp, ra	! line 1552
	subi	sp, sp, 128	! line 1552
	sw	ra, 0(sp)	! line 1552
	jal	ra, veccpy.2556	! line 1552
	lw	ra, 0(sp)	! line 1552
	addi	sp, sp, 128	! line 1552
	lw	t0, -116(sp)	! line 1553
	mv	zero, t0	! line 1553
	lw	t1, -44(sp)	! line 1553
	mv	zero, t1	! line 1553
	lw	t6, -36(sp)	! line 1553
	subi	sp, sp, 128	! line 1553
	sw	ra, 0(sp)	! line 1553
	lw	tmp, 0(t6)	! line 1553
	jalr	ra, tmp, 0	! line 1553
	lw	ra, 0(sp)	! line 1553
	addi	sp, sp, 128	! line 1553
	lw	t0, -112(sp)	! line 1556
	slli	t0, t0, 2	! line 1556
	lw	t1, -40(sp)	! line 1556
	lw	t1, 0(t1)	! line 1556
	add	t0, t0, t1	! line 1556
	lw	t1, -96(sp)	! line 1556
	slli	t2, t1, 2	! line 1556
	lw	t3, -108(sp)	! line 1556
	add	t2, t3, t2	! line 1556
	sw	t0, 0(t2)	! line 1556
	lw	t0, -68(sp)	! line 1557
	mv	zero, t0	! line 1557
	mv	tmp, ra	! line 1557
	subi	sp, sp, 128	! line 1557
	sw	ra, 0(sp)	! line 1557
	jal	ra, p_intersection_points.2628	! line 1557
	lw	ra, 0(sp)	! line 1557
	addi	sp, sp, 128	! line 1557
	lw	t1, -96(sp)	! line 1558
	slli	t2, t1, 2	! line 1558
	add	t0, t0, t2	! line 1558
	lw	t0, 0(t0)	! line 1558
	mv	zero, t0	! line 1558
	lw	t2, -44(sp)	! line 1558
	mv	zero, t2	! line 1558
	mv	tmp, ra	! line 1558
	mv	t1, t2	! line 1558
	subi	sp, sp, 128	! line 1558
	sw	ra, 0(sp)	! line 1558
	jal	ra, veccpy.2556	! line 1558
	lw	ra, 0(sp)	! line 1558
	addi	sp, sp, 128	! line 1558
	lw	t0, -68(sp)	! line 1561
	mv	zero, t0	! line 1561
	mv	tmp, ra	! line 1561
	subi	sp, sp, 128	! line 1561
	sw	ra, 0(sp)	! line 1561
	jal	ra, p_calc_diffuse.2632	! line 1561
	lw	ra, 0(sp)	! line 1561
	addi	sp, sp, 128	! line 1561
	lw	t1, -116(sp)	! line 1562
	mv	zero, t1	! line 1562
	sw	t0, -128(sp)	! line 1562
	mv	tmp, ra	! line 1562
	mv	t0, t1	! line 1562
	subi	sp, sp, 136	! line 1562
	sw	ra, 0(sp)	! line 1562
	jal	ra, o_diffuse.2608	! line 1562
	lw	ra, 0(sp)	! line 1562
	addi	sp, sp, 136	! line 1562
	la	tmp, l.7098
	flw	f1, 0(tmp)	! line 1562
	fless	t0, f0, f1	! line 1562
	bne	t0, zero, beq_else.10164	! line 1562-1571
	li	t0, 1	! line 1565
	lw	t1, -96(sp)	! line 1565
	slli	t2, t1, 2	! line 1565
	lw	t3, -128(sp)	! line 1565
	add	t2, t3, t2	! line 1565
	sw	t0, 0(t2)	! line 1565
	lw	t0, -68(sp)	! line 1566
	mv	zero, t0	! line 1566
	mv	tmp, ra	! line 1566
	subi	sp, sp, 136	! line 1566
	sw	ra, 0(sp)	! line 1566
	jal	ra, p_energy.2634	! line 1566
	lw	ra, 0(sp)	! line 1566
	addi	sp, sp, 136	! line 1566
	lw	t1, -96(sp)	! line 1567
	slli	t2, t1, 2	! line 1567
	add	t2, t0, t2	! line 1567
	lw	t2, 0(t2)	! line 1567
	mv	zero, t2	! line 1567
	lw	t3, -32(sp)	! line 1567
	mv	zero, t3	! line 1567
	sw	t0, -132(sp)	! line 1567
	mv	tmp, ra	! line 1567
	mv	t1, t3	! line 1567
	mv	t0, t2	! line 1567
	subi	sp, sp, 136	! line 1567
	sw	ra, 0(sp)	! line 1567
	jal	ra, veccpy.2556	! line 1567
	lw	ra, 0(sp)	! line 1567
	addi	sp, sp, 136	! line 1567
	lw	t0, -96(sp)	! line 1568
	slli	t1, t0, 2	! line 1568
	lw	t2, -132(sp)	! line 1568
	add	t1, t2, t1	! line 1568
	lw	t1, 0(t1)	! line 1568
	la	tmp, l.7183
	flw	f0, 0(tmp)	! line 1568
	flw	f1, -124(sp)	! line 1568
	fmul	f0, f0, f1	! line 1568
	mv	zero, t1	! line 1568
	mv	zero, f0	! line 1568
	mv	tmp, ra	! line 1568
	mv	t0, t1	! line 1568
	subi	sp, sp, 136	! line 1568
	sw	ra, 0(sp)	! line 1568
	jal	ra, vecscale.2577	! line 1568
	lw	ra, 0(sp)	! line 1568
	addi	sp, sp, 136	! line 1568
	lw	t0, -68(sp)	! line 1569
	mv	zero, t0	! line 1569
	mv	tmp, ra	! line 1569
	subi	sp, sp, 136	! line 1569
	sw	ra, 0(sp)	! line 1569
	jal	ra, p_nvectors.2643	! line 1569
	lw	ra, 0(sp)	! line 1569
	addi	sp, sp, 136	! line 1569
	lw	t1, -96(sp)	! line 1570
	slli	t2, t1, 2	! line 1570
	add	t0, t0, t2	! line 1570
	lw	t0, 0(t0)	! line 1570
	mv	zero, t0	! line 1570
	lw	t2, -24(sp)	! line 1570
	mv	zero, t2	! line 1570
	mv	tmp, ra	! line 1570
	mv	t1, t2	! line 1570
	subi	sp, sp, 136	! line 1570
	sw	ra, 0(sp)	! line 1570
	jal	ra, veccpy.2556	! line 1570
	lw	ra, 0(sp)	! line 1570
	addi	sp, sp, 136	! line 1570
	jal	%zero, beq_cont.10165	! line 1562-1571
beq_else.10164:
	lw	t0, -96(sp)	! line 1563
	slli	t1, t0, 2	! line 1563
	lw	t2, -128(sp)	! line 1563
	add	t1, t2, t1	! line 1563
	sw	zero, 0(t1)	! line 1563
beq_cont.10165:
	la	tmp, l.7190
	flw	f0, 0(tmp)	! line 1573
	lw	t0, -104(sp)	! line 1573
	mv	zero, t0	! line 1573
	lw	t1, -24(sp)	! line 1573
	mv	zero, t1	! line 1573
	fsw	f0, -136(sp)	! line 1573
	mv	tmp, ra	! line 1573
	subi	sp, sp, 144	! line 1573
	sw	ra, 0(sp)	! line 1573
	jal	ra, veciprod.2562	! line 1573
	lw	ra, 0(sp)	! line 1573
	addi	sp, sp, 144	! line 1573
	flw	f1, -136(sp)	! line 1573
	fmul	f0, f1, f0	! line 1573
	lw	t0, -104(sp)	! line 1575
	mv	zero, t0	! line 1575
	mv	zero, f0	! line 1575
	lw	t1, -24(sp)	! line 1575
	mv	zero, t1	! line 1575
	mv	tmp, ra	! line 1575
	subi	sp, sp, 144	! line 1575
	sw	ra, 0(sp)	! line 1575
	jal	ra, vecaccum.2570	! line 1575
	lw	ra, 0(sp)	! line 1575
	addi	sp, sp, 144	! line 1575
	lw	t0, -116(sp)	! line 1577
	mv	zero, t0	! line 1577
	mv	tmp, ra	! line 1577
	subi	sp, sp, 144	! line 1577
	sw	ra, 0(sp)	! line 1577
	jal	ra, o_hilight.2610	! line 1577
	lw	ra, 0(sp)	! line 1577
	addi	sp, sp, 144	! line 1577
	flw	f1, -88(sp)	! line 1577
	fmul	f0, f0, f1	! line 1577
	lw	t0, -20(sp)	! line 1580
	lw	t1, 0(t0)	! line 1580
	mv	zero, t1	! line 1580
	lw	t6, -16(sp)	! line 1580
	fsw	f0, -140(sp)	! line 1580
	mv	t0, zero	! line 1580
	subi	sp, sp, 144	! line 1580
	sw	ra, 0(sp)	! line 1580
	lw	tmp, 0(t6)	! line 1580
	jalr	ra, tmp, 0	! line 1580
	lw	ra, 0(sp)	! line 1580
	addi	sp, sp, 144	! line 1580
	bne	t0, zero, beq_else.10166	! line 1580-1584
	lw	t0, -24(sp)	! line 1581
	mv	zero, t0	! line 1581
	lw	t1, -92(sp)	! line 1581
	mv	zero, t1	! line 1581
	mv	tmp, ra	! line 1581
	subi	sp, sp, 144	! line 1581
	sw	ra, 0(sp)	! line 1581
	jal	ra, veciprod.2562	! line 1581
	lw	ra, 0(sp)	! line 1581
	addi	sp, sp, 144	! line 1581
	fneg	f0, f0	! line 1581
	flw	f1, -124(sp)	! line 1581
	fmul	f0, f0, f1	! line 1581
	lw	t0, -104(sp)	! line 1582
	mv	zero, t0	! line 1582
	lw	t1, -92(sp)	! line 1582
	mv	zero, t1	! line 1582
	fsw	f0, -144(sp)	! line 1582
	mv	tmp, ra	! line 1582
	subi	sp, sp, 152	! line 1582
	sw	ra, 0(sp)	! line 1582
	jal	ra, veciprod.2562	! line 1582
	lw	ra, 0(sp)	! line 1582
	addi	sp, sp, 152	! line 1582
	fneg	f1, f0	! line 1582
	flw	f0, -144(sp)	! line 1583
	mv	zero, f0	! line 1583
	mv	zero, f1	! line 1583
	flw	f2, -140(sp)	! line 1583
	mv	zero, f2	! line 1583
	lw	t6, -60(sp)	! line 1583
	subi	sp, sp, 152	! line 1583
	sw	ra, 0(sp)	! line 1583
	lw	tmp, 0(t6)	! line 1583
	jalr	ra, tmp, 0	! line 1583
	lw	ra, 0(sp)	! line 1583
	addi	sp, sp, 152	! line 1583
	jal	%zero, beq_cont.10167	! line 1580-1584
beq_else.10166:
beq_cont.10167:
	lw	t0, -44(sp)	! line 1587
	mv	zero, t0	! line 1587
	lw	t6, -12(sp)	! line 1587
	subi	sp, sp, 152	! line 1587
	sw	ra, 0(sp)	! line 1587
	lw	tmp, 0(t6)	! line 1587
	jalr	ra, tmp, 0	! line 1587
	lw	ra, 0(sp)	! line 1587
	addi	sp, sp, 152	! line 1587
	lw	t0, -28(sp)	! line 1588
	lw	t0, 0(t0)	! line 1588
	subi	t0, t0, 1	! line 1588
	mv	zero, t0	! line 1588
	flw	f0, -124(sp)	! line 1588
	mv	zero, f0	! line 1588
	flw	f1, -140(sp)	! line 1588
	mv	zero, f1	! line 1588
	lw	t1, -104(sp)	! line 1588
	mv	zero, t1	! line 1588
	lw	t6, -8(sp)	! line 1588
	subi	sp, sp, 152	! line 1588
	sw	ra, 0(sp)	! line 1588
	lw	tmp, 0(t6)	! line 1588
	jalr	ra, tmp, 0	! line 1588
	lw	ra, 0(sp)	! line 1588
	addi	sp, sp, 152	! line 1588
	la	tmp, l.7213
	flw	f0, 0(tmp)	! line 1591
	flw	f1, -88(sp)	! line 1591
	fless	t0, f0, f1	! line 1591
	bne	t0, zero, beq_else.10168	! line 1591-1602
	ret
beq_else.10168:
	li	t0, 4	! line 1593
	lw	t1, -96(sp)	! line 1593-1595
	blt	t1, t0, bge_else.10170	! line 1593-1595
	jal	%zero, bge_cont.10171	! line 1593-1595
bge_else.10170:
	addi	t0, t1, 1	! line 1594
	li	t2, -1	! line 1594
	slli	t0, t0, 2	! line 1594
	lw	t3, -108(sp)	! line 1594
	add	t0, t3, t0	! line 1594
	sw	t2, 0(t0)	! line 1594
bge_cont.10171:
	li	t0, 2	! line 1597
	lw	t2, -120(sp)	! line 1597-1600
	bne	t2, t0, beq_else.10172	! line 1597-1600
	la	tmp, l.6146
	flw	f0, 0(tmp)	! line 1598
	lw	t0, -116(sp)	! line 1598
	mv	zero, t0	! line 1598
	fsw	f0, -148(sp)	! line 1598
	mv	tmp, ra	! line 1598
	subi	sp, sp, 152	! line 1598
	sw	ra, 0(sp)	! line 1598
	jal	ra, o_diffuse.2608	! line 1598
	lw	ra, 0(sp)	! line 1598
	addi	sp, sp, 152	! line 1598
	flw	f1, -148(sp)	! line 1598
	fsub	f0, f1, f0	! line 1598
	flw	f1, -88(sp)	! line 1598
	fmul	f0, f0, f1	! line 1598
	lw	t0, -96(sp)	! line 1599
	addi	t0, t0, 1	! line 1599
	lw	t1, -4(sp)	! line 1599
	flw	f1, 0(t1)	! line 1599
	flw	f2, -64(sp)	! line 1599
	fadd	f1, f1, f2	! line 1599
	mv	zero, t0	! line 1599
	mv	zero, f0	! line 1599
	lw	t1, -104(sp)	! line 1599
	mv	zero, t1	! line 1599
	lw	t2, -68(sp)	! line 1599
	mv	zero, t2	! line 1599
	mv	zero, f1	! line 1599
	lw	t6, -56(sp)	! line 1599
	lw	tmp, 0(t6)	! line 1599
	jalr	%zero, tmp, 0	! line 1599
beq_else.10172:
	ret
bge_else.10157:
	ret
trace_diffuse_ray.2871:
	lw	t1, 48(t6)	! line 0
	lw	t2, 44(t6)	! line 0
	lw	t3, 40(t6)	! line 0
	lw	t4, 36(t6)	! line 0
	lw	t5, 32(t6)	! line 0
	lw	s0, 28(t6)	! line 0
	lw	s1, 24(t6)	! line 0
	lw	s2, 20(t6)	! line 0
	sw	t2, -4(sp)	! line 0
	lw	t2, 16(t6)	! line 0
	sw	s1, -8(sp)	! line 0
	lw	s1, 12(t6)	! line 0
	sw	s0, -12(sp)	! line 0
	lw	s0, 8(t6)	! line 0
	lw	t6, 4(t6)	! line 0
	mv	zero, t0	! line 1634
	sw	t6, -16(sp)	! line 1634
	fsw	f0, -20(sp)	! line 1634
	sw	t3, -24(sp)	! line 1634
	sw	t4, -28(sp)	! line 1634
	sw	t1, -32(sp)	! line 1634
	sw	t2, -36(sp)	! line 1634
	sw	s0, -40(sp)	! line 1634
	sw	t0, -44(sp)	! line 1634
	sw	t5, -48(sp)	! line 1634
	sw	s1, -52(sp)	! line 1634
	mv	t6, s2	! line 1634
	subi	sp, sp, 56	! line 1634
	sw	ra, 0(sp)	! line 1634
	lw	tmp, 0(t6)	! line 1634
	jalr	ra, tmp, 0	! line 1634
	lw	ra, 0(sp)	! line 1634
	addi	sp, sp, 56	! line 1634
	bne	t0, zero, beq_else.10175	! line 1634-1645
	ret
beq_else.10175:
	lw	t0, -52(sp)	! line 1635
	lw	t0, 0(t0)	! line 1635
	slli	t0, t0, 2	! line 1635
	lw	t1, -48(sp)	! line 1635
	add	t0, t1, t0	! line 1635
	lw	t0, 0(t0)	! line 1635
	lw	t1, -44(sp)	! line 1636
	mv	zero, t1	! line 1636
	sw	t0, -56(sp)	! line 1636
	mv	tmp, ra	! line 1636
	mv	t0, t1	! line 1636
	subi	sp, sp, 64	! line 1636
	sw	ra, 0(sp)	! line 1636
	jal	ra, d_vec.2645	! line 1636
	lw	ra, 0(sp)	! line 1636
	addi	sp, sp, 64	! line 1636
	mv	t1, t0	! line 1636
	lw	t0, -56(sp)	! line 1636
	mv	zero, t0	! line 1636
	mv	zero, t1	! line 1636
	lw	t6, -40(sp)	! line 1636
	subi	sp, sp, 64	! line 1636
	sw	ra, 0(sp)	! line 1636
	lw	tmp, 0(t6)	! line 1636
	jalr	ra, tmp, 0	! line 1636
	lw	ra, 0(sp)	! line 1636
	addi	sp, sp, 64	! line 1636
	lw	t0, -56(sp)	! line 1637
	mv	zero, t0	! line 1637
	lw	t1, -36(sp)	! line 1637
	mv	zero, t1	! line 1637
	lw	t6, -32(sp)	! line 1637
	subi	sp, sp, 64	! line 1637
	sw	ra, 0(sp)	! line 1637
	lw	tmp, 0(t6)	! line 1637
	jalr	ra, tmp, 0	! line 1637
	lw	ra, 0(sp)	! line 1637
	addi	sp, sp, 64	! line 1637
	lw	t0, -28(sp)	! line 1640
	lw	t1, 0(t0)	! line 1640
	mv	zero, t1	! line 1640
	lw	t6, -24(sp)	! line 1640
	mv	t0, zero	! line 1640
	subi	sp, sp, 64	! line 1640
	sw	ra, 0(sp)	! line 1640
	lw	tmp, 0(t6)	! line 1640
	jalr	ra, tmp, 0	! line 1640
	lw	ra, 0(sp)	! line 1640
	addi	sp, sp, 64	! line 1640
	bne	t0, zero, beq_else.10177	! line 1640-1644
	lw	t0, -12(sp)	! line 1641
	mv	zero, t0	! line 1641
	lw	t1, -8(sp)	! line 1641
	mv	zero, t1	! line 1641
	mv	tmp, ra	! line 1641
	subi	sp, sp, 64	! line 1641
	sw	ra, 0(sp)	! line 1641
	jal	ra, veciprod.2562	! line 1641
	lw	ra, 0(sp)	! line 1641
	addi	sp, sp, 64	! line 1641
	fneg	f0, f0	! line 1641
	fispos	t0, f0	! line 1642
	bne	t0, zero, beq_else.10178	! line 1642
	la	tmp, l.6163
	flw	f0, 0(tmp)	! line 1642
	jal	%zero, beq_cont.10179	! line 1642
beq_else.10178:
beq_cont.10179:
	flw	f1, -20(sp)	! line 1643
	fmul	f0, f0, f1	! line 1643
	lw	t0, -56(sp)	! line 1643
	mv	zero, t0	! line 1643
	fsw	f0, -60(sp)	! line 1643
	mv	tmp, ra	! line 1643
	subi	sp, sp, 64	! line 1643
	sw	ra, 0(sp)	! line 1643
	jal	ra, o_diffuse.2608	! line 1643
	lw	ra, 0(sp)	! line 1643
	addi	sp, sp, 64	! line 1643
	flw	f1, -60(sp)	! line 1643
	fmul	f0, f1, f0	! line 1643
	lw	t0, -16(sp)	! line 1643
	mv	zero, t0	! line 1643
	mv	zero, f0	! line 1643
	lw	t1, -4(sp)	! line 1643
	mv	zero, t1	! line 1643
	jal	%zero, 	vecaccum.2570	! line 1643
beq_else.10177:
	ret
iter_trace_diffuse_rays.2874:
	lw	t4, 4(t6)	! line 0
	blt	t3, zero, bge_else.10181	! line 1650-1660
	slli	t5, t3, 2	! line 1651
	add	t5, t0, t5	! line 1651
	lw	t5, 0(t5)	! line 1651
	mv	zero, t5	! line 1651
	sw	t6, -4(sp)	! line 1651
	sw	t2, -8(sp)	! line 1651
	sw	t4, -12(sp)	! line 1651
	sw	t0, -16(sp)	! line 1651
	sw	t3, -20(sp)	! line 1651
	sw	t1, -24(sp)	! line 1651
	mv	tmp, ra	! line 1651
	mv	t0, t5	! line 1651
	subi	sp, sp, 32	! line 1651
	sw	ra, 0(sp)	! line 1651
	jal	ra, d_vec.2645	! line 1651
	lw	ra, 0(sp)	! line 1651
	addi	sp, sp, 32	! line 1651
	mv	zero, t0	! line 1651
	lw	t1, -24(sp)	! line 1651
	mv	zero, t1	! line 1651
	mv	tmp, ra	! line 1651
	subi	sp, sp, 32	! line 1651
	sw	ra, 0(sp)	! line 1651
	jal	ra, veciprod.2562	! line 1651
	lw	ra, 0(sp)	! line 1651
	addi	sp, sp, 32	! line 1651
	fisneg	t0, f0	! line 1654
	bne	t0, zero, beq_else.10182	! line 1654-1657
	lw	t0, -20(sp)	! line 1657
	slli	t1, t0, 2	! line 1657
	lw	t2, -16(sp)	! line 1657
	add	t1, t2, t1	! line 1657
	lw	t1, 0(t1)	! line 1657
	la	tmp, l.7259
	flw	f1, 0(tmp)	! line 1657
	finv	f1, f1	! line 1657
	fmul	f0, f0, f1	! line 1657
	mv	zero, t1	! line 1657
	mv	zero, f0	! line 1657
	lw	t6, -12(sp)	! line 1657
	mv	t0, t1	! line 1657
	subi	sp, sp, 32	! line 1657
	sw	ra, 0(sp)	! line 1657
	lw	tmp, 0(t6)	! line 1657
	jalr	ra, tmp, 0	! line 1657
	lw	ra, 0(sp)	! line 1657
	addi	sp, sp, 32	! line 1657
	jal	%zero, beq_cont.10183	! line 1654-1657
beq_else.10182:
	lw	t0, -20(sp)	! line 1655
	addi	t1, t0, 1	! line 1655
	slli	t1, t1, 2	! line 1655
	lw	t2, -16(sp)	! line 1655
	add	t1, t2, t1	! line 1655
	lw	t1, 0(t1)	! line 1655
	la	tmp, l.7254
	flw	f1, 0(tmp)	! line 1655
	finv	f1, f1	! line 1655
	fmul	f0, f0, f1	! line 1655
	mv	zero, t1	! line 1655
	mv	zero, f0	! line 1655
	lw	t6, -12(sp)	! line 1655
	mv	t0, t1	! line 1655
	subi	sp, sp, 32	! line 1655
	sw	ra, 0(sp)	! line 1655
	lw	tmp, 0(t6)	! line 1655
	jalr	ra, tmp, 0	! line 1655
	lw	ra, 0(sp)	! line 1655
	addi	sp, sp, 32	! line 1655
beq_cont.10183:
	lw	t0, -20(sp)	! line 1659
	subi	t3, t0, 2	! line 1659
	lw	t0, -16(sp)	! line 1659
	mv	zero, t0	! line 1659
	lw	t1, -24(sp)	! line 1659
	mv	zero, t1	! line 1659
	lw	t2, -8(sp)	! line 1659
	mv	zero, t2	! line 1659
	mv	zero, t3	! line 1659
	lw	t6, -4(sp)	! line 1659
	lw	tmp, 0(t6)	! line 1659
	jalr	%zero, tmp, 0	! line 1659
bge_else.10181:
	ret
trace_diffuse_rays.2879:
	lw	t3, 8(t6)	! line 0
	lw	t4, 4(t6)	! line 0
	mv	zero, t2	! line 1665
	sw	t4, -4(sp)	! line 1665
	sw	t2, -8(sp)	! line 1665
	sw	t1, -12(sp)	! line 1665
	sw	t0, -16(sp)	! line 1665
	mv	t0, t2	! line 1665
	mv	t6, t3	! line 1665
	subi	sp, sp, 24	! line 1665
	sw	ra, 0(sp)	! line 1665
	lw	tmp, 0(t6)	! line 1665
	jalr	ra, tmp, 0	! line 1665
	lw	ra, 0(sp)	! line 1665
	addi	sp, sp, 24	! line 1665
	li	t3, 118	! line 1668
	lw	t0, -16(sp)	! line 1668
	mv	zero, t0	! line 1668
	lw	t1, -12(sp)	! line 1668
	mv	zero, t1	! line 1668
	lw	t2, -8(sp)	! line 1668
	mv	zero, t2	! line 1668
	mv	zero, t3	! line 1668
	lw	t6, -4(sp)	! line 1668
	lw	tmp, 0(t6)	! line 1668
	jalr	%zero, tmp, 0	! line 1668
trace_diffuse_ray_80percent.2883:
	lw	t3, 8(t6)	! line 0
	lw	t4, 4(t6)	! line 0
	sw	t3, -4(sp)	! line 1674-1676
	sw	t2, -8(sp)	! line 1674-1676
	sw	t1, -12(sp)	! line 1674-1676
	sw	t4, -16(sp)	! line 1674-1676
	sw	t0, -20(sp)	! line 1674-1676
	bne	t0, zero, beq_else.10185	! line 1674-1676
	jal	%zero, beq_cont.10186	! line 1674-1676
beq_else.10185:
	lw	t5, 0(t4)	! line 1675
	mv	zero, t5	! line 1675
	mv	zero, t1	! line 1675
	mv	zero, t2	! line 1675
	mv	t0, t5	! line 1675
	mv	t6, t3	! line 1675
	subi	sp, sp, 24	! line 1675
	sw	ra, 0(sp)	! line 1675
	lw	tmp, 0(t6)	! line 1675
	jalr	ra, tmp, 0	! line 1675
	lw	ra, 0(sp)	! line 1675
	addi	sp, sp, 24	! line 1675
beq_cont.10186:
	li	t0, 1	! line 1678
	lw	t1, -20(sp)	! line 1678-1680
	bne	t1, t0, beq_else.10187	! line 1678-1680
	jal	%zero, beq_cont.10188	! line 1678-1680
beq_else.10187:
	lw	t0, -16(sp)	! line 1679
	lw	t2, 4(t0)	! line 1679
	mv	zero, t2	! line 1679
	lw	t3, -12(sp)	! line 1679
	mv	zero, t3	! line 1679
	lw	t4, -8(sp)	! line 1679
	mv	zero, t4	! line 1679
	lw	t6, -4(sp)	! line 1679
	mv	t1, t3	! line 1679
	mv	t0, t2	! line 1679
	mv	t2, t4	! line 1679
	subi	sp, sp, 24	! line 1679
	sw	ra, 0(sp)	! line 1679
	lw	tmp, 0(t6)	! line 1679
	jalr	ra, tmp, 0	! line 1679
	lw	ra, 0(sp)	! line 1679
	addi	sp, sp, 24	! line 1679
beq_cont.10188:
	li	t0, 2	! line 1682
	lw	t1, -20(sp)	! line 1682-1684
	bne	t1, t0, beq_else.10189	! line 1682-1684
	jal	%zero, beq_cont.10190	! line 1682-1684
beq_else.10189:
	lw	t0, -16(sp)	! line 1683
	lw	t2, 8(t0)	! line 1683
	mv	zero, t2	! line 1683
	lw	t3, -12(sp)	! line 1683
	mv	zero, t3	! line 1683
	lw	t4, -8(sp)	! line 1683
	mv	zero, t4	! line 1683
	lw	t6, -4(sp)	! line 1683
	mv	t1, t3	! line 1683
	mv	t0, t2	! line 1683
	mv	t2, t4	! line 1683
	subi	sp, sp, 24	! line 1683
	sw	ra, 0(sp)	! line 1683
	lw	tmp, 0(t6)	! line 1683
	jalr	ra, tmp, 0	! line 1683
	lw	ra, 0(sp)	! line 1683
	addi	sp, sp, 24	! line 1683
beq_cont.10190:
	li	t0, 3	! line 1686
	lw	t1, -20(sp)	! line 1686-1688
	bne	t1, t0, beq_else.10191	! line 1686-1688
	jal	%zero, beq_cont.10192	! line 1686-1688
beq_else.10191:
	lw	t0, -16(sp)	! line 1687
	lw	t2, 12(t0)	! line 1687
	mv	zero, t2	! line 1687
	lw	t3, -12(sp)	! line 1687
	mv	zero, t3	! line 1687
	lw	t4, -8(sp)	! line 1687
	mv	zero, t4	! line 1687
	lw	t6, -4(sp)	! line 1687
	mv	t1, t3	! line 1687
	mv	t0, t2	! line 1687
	mv	t2, t4	! line 1687
	subi	sp, sp, 24	! line 1687
	sw	ra, 0(sp)	! line 1687
	lw	tmp, 0(t6)	! line 1687
	jalr	ra, tmp, 0	! line 1687
	lw	ra, 0(sp)	! line 1687
	addi	sp, sp, 24	! line 1687
beq_cont.10192:
	li	t0, 4	! line 1690
	lw	t1, -20(sp)	! line 1690-1692
	bne	t1, t0, beq_else.10193	! line 1690-1692
	ret
beq_else.10193:
	lw	t0, -16(sp)	! line 1691
	lw	t0, 16(t0)	! line 1691
	mv	zero, t0	! line 1691
	lw	t1, -12(sp)	! line 1691
	mv	zero, t1	! line 1691
	lw	t2, -8(sp)	! line 1691
	mv	zero, t2	! line 1691
	lw	t6, -4(sp)	! line 1691
	lw	tmp, 0(t6)	! line 1691
	jalr	%zero, tmp, 0	! line 1691
calc_diffuse_using_1point.2887:
	lw	t2, 12(t6)	! line 0
	lw	t3, 8(t6)	! line 0
	lw	t4, 4(t6)	! line 0
	mv	zero, t0	! line 1699
	sw	t3, -4(sp)	! line 1699
	sw	t2, -8(sp)	! line 1699
	sw	t4, -12(sp)	! line 1699
	sw	t1, -16(sp)	! line 1699
	sw	t0, -20(sp)	! line 1699
	mv	tmp, ra	! line 1699
	subi	sp, sp, 24	! line 1699
	sw	ra, 0(sp)	! line 1699
	jal	ra, p_received_ray_20percent.2636	! line 1699
	lw	ra, 0(sp)	! line 1699
	addi	sp, sp, 24	! line 1699
	lw	t1, -20(sp)	! line 1700
	mv	zero, t1	! line 1700
	sw	t0, -24(sp)	! line 1700
	mv	tmp, ra	! line 1700
	mv	t0, t1	! line 1700
	subi	sp, sp, 32	! line 1700
	sw	ra, 0(sp)	! line 1700
	jal	ra, p_nvectors.2643	! line 1700
	lw	ra, 0(sp)	! line 1700
	addi	sp, sp, 32	! line 1700
	lw	t1, -20(sp)	! line 1701
	mv	zero, t1	! line 1701
	sw	t0, -28(sp)	! line 1701
	mv	tmp, ra	! line 1701
	mv	t0, t1	! line 1701
	subi	sp, sp, 32	! line 1701
	sw	ra, 0(sp)	! line 1701
	jal	ra, p_intersection_points.2628	! line 1701
	lw	ra, 0(sp)	! line 1701
	addi	sp, sp, 32	! line 1701
	lw	t1, -20(sp)	! line 1702
	mv	zero, t1	! line 1702
	sw	t0, -32(sp)	! line 1702
	mv	tmp, ra	! line 1702
	mv	t0, t1	! line 1702
	subi	sp, sp, 40	! line 1702
	sw	ra, 0(sp)	! line 1702
	jal	ra, p_energy.2634	! line 1702
	lw	ra, 0(sp)	! line 1702
	addi	sp, sp, 40	! line 1702
	lw	t1, -16(sp)	! line 1704
	slli	t2, t1, 2	! line 1704
	lw	t3, -24(sp)	! line 1704
	add	t2, t3, t2	! line 1704
	lw	t2, 0(t2)	! line 1704
	lw	t3, -12(sp)	! line 1704
	mv	zero, t3	! line 1704
	mv	zero, t2	! line 1704
	sw	t0, -36(sp)	! line 1704
	mv	tmp, ra	! line 1704
	mv	t1, t2	! line 1704
	mv	t0, t3	! line 1704
	subi	sp, sp, 40	! line 1704
	sw	ra, 0(sp)	! line 1704
	jal	ra, veccpy.2556	! line 1704
	lw	ra, 0(sp)	! line 1704
	addi	sp, sp, 40	! line 1704
	lw	t0, -20(sp)	! line 1706
	mv	zero, t0	! line 1706
	mv	tmp, ra	! line 1706
	subi	sp, sp, 40	! line 1706
	sw	ra, 0(sp)	! line 1706
	jal	ra, p_group_id.2638	! line 1706
	lw	ra, 0(sp)	! line 1706
	addi	sp, sp, 40	! line 1706
	lw	t1, -16(sp)	! line 1707
	slli	t2, t1, 2	! line 1707
	lw	t3, -28(sp)	! line 1707
	add	t2, t3, t2	! line 1707
	lw	t2, 0(t2)	! line 1707
	slli	t3, t1, 2	! line 1708
	lw	t4, -32(sp)	! line 1708
	add	t3, t4, t3	! line 1708
	lw	t3, 0(t3)	! line 1708
	mv	zero, t0	! line 1705-1708
	mv	zero, t2	! line 1705-1708
	mv	zero, t3	! line 1705-1708
	lw	t6, -8(sp)	! line 1705-1708
	mv	t1, t2	! line 1705-1708
	mv	t2, t3	! line 1705-1708
	subi	sp, sp, 40	! line 1705-1708
	sw	ra, 0(sp)	! line 1705-1708
	lw	tmp, 0(t6)	! line 1705-1708
	jalr	ra, tmp, 0	! line 1705-1708
	lw	ra, 0(sp)	! line 1705-1708
	addi	sp, sp, 40	! line 1705-1708
	lw	t0, -16(sp)	! line 1709
	slli	t0, t0, 2	! line 1709
	lw	t1, -36(sp)	! line 1709
	add	t0, t1, t0	! line 1709
	lw	t1, 0(t0)	! line 1709
	lw	t0, -4(sp)	! line 1709
	mv	zero, t0	! line 1709
	mv	zero, t1	! line 1709
	lw	t2, -12(sp)	! line 1709
	mv	zero, t2	! line 1709
	jal	%zero, 	vecaccumv.2580	! line 1709
calc_diffuse_using_5points.2890:
	lw	t5, 8(t6)	! line 0
	lw	t6, 4(t6)	! line 0
	slli	s0, t0, 2	! line 1717
	add	t1, t1, s0	! line 1717
	lw	t1, 0(t1)	! line 1717
	mv	zero, t1	! line 1717
	sw	t5, -4(sp)	! line 1717
	sw	t6, -8(sp)	! line 1717
	sw	t4, -12(sp)	! line 1717
	sw	t3, -16(sp)	! line 1717
	sw	t2, -20(sp)	! line 1717
	sw	t0, -24(sp)	! line 1717
	mv	tmp, ra	! line 1717
	mv	t0, t1	! line 1717
	subi	sp, sp, 32	! line 1717
	sw	ra, 0(sp)	! line 1717
	jal	ra, p_received_ray_20percent.2636	! line 1717
	lw	ra, 0(sp)	! line 1717
	addi	sp, sp, 32	! line 1717
	lw	t1, -24(sp)	! line 1718
	subi	t2, t1, 1	! line 1718
	slli	t2, t2, 2	! line 1718
	lw	t3, -20(sp)	! line 1718
	add	t2, t3, t2	! line 1718
	lw	t2, 0(t2)	! line 1718
	mv	zero, t2	! line 1718
	sw	t0, -28(sp)	! line 1718
	mv	tmp, ra	! line 1718
	mv	t0, t2	! line 1718
	subi	sp, sp, 32	! line 1718
	sw	ra, 0(sp)	! line 1718
	jal	ra, p_received_ray_20percent.2636	! line 1718
	lw	ra, 0(sp)	! line 1718
	addi	sp, sp, 32	! line 1718
	lw	t1, -24(sp)	! line 1719
	slli	t2, t1, 2	! line 1719
	lw	t3, -20(sp)	! line 1719
	add	t2, t3, t2	! line 1719
	lw	t2, 0(t2)	! line 1719
	mv	zero, t2	! line 1719
	sw	t0, -32(sp)	! line 1719
	mv	tmp, ra	! line 1719
	mv	t0, t2	! line 1719
	subi	sp, sp, 40	! line 1719
	sw	ra, 0(sp)	! line 1719
	jal	ra, p_received_ray_20percent.2636	! line 1719
	lw	ra, 0(sp)	! line 1719
	addi	sp, sp, 40	! line 1719
	lw	t1, -24(sp)	! line 1720
	addi	t2, t1, 1	! line 1720
	slli	t2, t2, 2	! line 1720
	lw	t3, -20(sp)	! line 1720
	add	t2, t3, t2	! line 1720
	lw	t2, 0(t2)	! line 1720
	mv	zero, t2	! line 1720
	sw	t0, -36(sp)	! line 1720
	mv	tmp, ra	! line 1720
	mv	t0, t2	! line 1720
	subi	sp, sp, 40	! line 1720
	sw	ra, 0(sp)	! line 1720
	jal	ra, p_received_ray_20percent.2636	! line 1720
	lw	ra, 0(sp)	! line 1720
	addi	sp, sp, 40	! line 1720
	lw	t1, -24(sp)	! line 1721
	slli	t2, t1, 2	! line 1721
	lw	t3, -16(sp)	! line 1721
	add	t2, t3, t2	! line 1721
	lw	t2, 0(t2)	! line 1721
	mv	zero, t2	! line 1721
	sw	t0, -40(sp)	! line 1721
	mv	tmp, ra	! line 1721
	mv	t0, t2	! line 1721
	subi	sp, sp, 48	! line 1721
	sw	ra, 0(sp)	! line 1721
	jal	ra, p_received_ray_20percent.2636	! line 1721
	lw	ra, 0(sp)	! line 1721
	addi	sp, sp, 48	! line 1721
	lw	t1, -12(sp)	! line 1723
	slli	t2, t1, 2	! line 1723
	lw	t3, -28(sp)	! line 1723
	add	t2, t3, t2	! line 1723
	lw	t2, 0(t2)	! line 1723
	lw	t3, -8(sp)	! line 1723
	mv	zero, t3	! line 1723
	mv	zero, t2	! line 1723
	sw	t0, -44(sp)	! line 1723
	mv	tmp, ra	! line 1723
	mv	t1, t2	! line 1723
	mv	t0, t3	! line 1723
	subi	sp, sp, 48	! line 1723
	sw	ra, 0(sp)	! line 1723
	jal	ra, veccpy.2556	! line 1723
	lw	ra, 0(sp)	! line 1723
	addi	sp, sp, 48	! line 1723
	lw	t0, -12(sp)	! line 1724
	slli	t1, t0, 2	! line 1724
	lw	t2, -32(sp)	! line 1724
	add	t1, t2, t1	! line 1724
	lw	t1, 0(t1)	! line 1724
	lw	t2, -8(sp)	! line 1724
	mv	zero, t2	! line 1724
	mv	zero, t1	! line 1724
	mv	tmp, ra	! line 1724
	mv	t0, t2	! line 1724
	subi	sp, sp, 48	! line 1724
	sw	ra, 0(sp)	! line 1724
	jal	ra, vecadd.2574	! line 1724
	lw	ra, 0(sp)	! line 1724
	addi	sp, sp, 48	! line 1724
	lw	t0, -12(sp)	! line 1725
	slli	t1, t0, 2	! line 1725
	lw	t2, -36(sp)	! line 1725
	add	t1, t2, t1	! line 1725
	lw	t1, 0(t1)	! line 1725
	lw	t2, -8(sp)	! line 1725
	mv	zero, t2	! line 1725
	mv	zero, t1	! line 1725
	mv	tmp, ra	! line 1725
	mv	t0, t2	! line 1725
	subi	sp, sp, 48	! line 1725
	sw	ra, 0(sp)	! line 1725
	jal	ra, vecadd.2574	! line 1725
	lw	ra, 0(sp)	! line 1725
	addi	sp, sp, 48	! line 1725
	lw	t0, -12(sp)	! line 1726
	slli	t1, t0, 2	! line 1726
	lw	t2, -40(sp)	! line 1726
	add	t1, t2, t1	! line 1726
	lw	t1, 0(t1)	! line 1726
	lw	t2, -8(sp)	! line 1726
	mv	zero, t2	! line 1726
	mv	zero, t1	! line 1726
	mv	tmp, ra	! line 1726
	mv	t0, t2	! line 1726
	subi	sp, sp, 48	! line 1726
	sw	ra, 0(sp)	! line 1726
	jal	ra, vecadd.2574	! line 1726
	lw	ra, 0(sp)	! line 1726
	addi	sp, sp, 48	! line 1726
	lw	t0, -12(sp)	! line 1727
	slli	t1, t0, 2	! line 1727
	lw	t2, -44(sp)	! line 1727
	add	t1, t2, t1	! line 1727
	lw	t1, 0(t1)	! line 1727
	lw	t2, -8(sp)	! line 1727
	mv	zero, t2	! line 1727
	mv	zero, t1	! line 1727
	mv	tmp, ra	! line 1727
	mv	t0, t2	! line 1727
	subi	sp, sp, 48	! line 1727
	sw	ra, 0(sp)	! line 1727
	jal	ra, vecadd.2574	! line 1727
	lw	ra, 0(sp)	! line 1727
	addi	sp, sp, 48	! line 1727
	lw	t0, -24(sp)	! line 1729
	slli	t0, t0, 2	! line 1729
	lw	t1, -20(sp)	! line 1729
	add	t0, t1, t0	! line 1729
	lw	t0, 0(t0)	! line 1729
	mv	zero, t0	! line 1729
	mv	tmp, ra	! line 1729
	subi	sp, sp, 48	! line 1729
	sw	ra, 0(sp)	! line 1729
	jal	ra, p_energy.2634	! line 1729
	lw	ra, 0(sp)	! line 1729
	addi	sp, sp, 48	! line 1729
	lw	t1, -12(sp)	! line 1730
	slli	t1, t1, 2	! line 1730
	add	t0, t0, t1	! line 1730
	lw	t1, 0(t0)	! line 1730
	lw	t0, -4(sp)	! line 1730
	mv	zero, t0	! line 1730
	mv	zero, t1	! line 1730
	lw	t2, -8(sp)	! line 1730
	mv	zero, t2	! line 1730
	jal	%zero, 	vecaccumv.2580	! line 1730
do_without_neighbors.2896:
	lw	t2, 4(t6)	! line 0
	li	t3, 4	! line 1736
	blt	t3, t1, bge_else.10195	! line 1736-1746
	mv	zero, t0	! line 1738
	sw	t6, -4(sp)	! line 1738
	sw	t2, -8(sp)	! line 1738
	sw	t0, -12(sp)	! line 1738
	sw	t1, -16(sp)	! line 1738
	mv	tmp, ra	! line 1738
	subi	sp, sp, 24	! line 1738
	sw	ra, 0(sp)	! line 1738
	jal	ra, p_surface_ids.2630	! line 1738
	lw	ra, 0(sp)	! line 1738
	addi	sp, sp, 24	! line 1738
	lw	t1, -16(sp)	! line 1739
	slli	t2, t1, 2	! line 1739
	add	t0, t0, t2	! line 1739
	lw	t0, 0(t0)	! line 1739
	blt	t0, zero, bge_else.10196	! line 1739-1745
	lw	t0, -12(sp)	! line 1740
	mv	zero, t0	! line 1740
	mv	tmp, ra	! line 1740
	subi	sp, sp, 24	! line 1740
	sw	ra, 0(sp)	! line 1740
	jal	ra, p_calc_diffuse.2632	! line 1740
	lw	ra, 0(sp)	! line 1740
	addi	sp, sp, 24	! line 1740
	lw	t1, -16(sp)	! line 1741
	slli	t2, t1, 2	! line 1741
	add	t0, t0, t2	! line 1741
	lw	t0, 0(t0)	! line 1741
	bne	t0, zero, beq_else.10197	! line 1741-1743
	jal	%zero, beq_cont.10198	! line 1741-1743
beq_else.10197:
	lw	t0, -12(sp)	! line 1742
	mv	zero, t0	! line 1742
	mv	zero, t1	! line 1742
	lw	t6, -8(sp)	! line 1742
	subi	sp, sp, 24	! line 1742
	sw	ra, 0(sp)	! line 1742
	lw	tmp, 0(t6)	! line 1742
	jalr	ra, tmp, 0	! line 1742
	lw	ra, 0(sp)	! line 1742
	addi	sp, sp, 24	! line 1742
beq_cont.10198:
	lw	t0, -16(sp)	! line 1744
	addi	t1, t0, 1	! line 1744
	lw	t0, -12(sp)	! line 1744
	mv	zero, t0	! line 1744
	mv	zero, t1	! line 1744
	lw	t6, -4(sp)	! line 1744
	lw	tmp, 0(t6)	! line 1744
	jalr	%zero, tmp, 0	! line 1744
bge_else.10196:
	ret
bge_else.10195:
	ret
neighbors_exist.2899:
	lw	t2, 4(t6)	! line 0
	lw	t3, 4(t2)	! line 1751
	addi	t4, t1, 1	! line 1751
	blt	t4, t3, bge_else.10201	! line 1751-1759
	li	t0, 0	! line 1759
	ret
bge_else.10201:
	blt	zero, t1, bge_else.10202	! line 1752-1758
	li	t0, 0	! line 1758
	ret
bge_else.10202:
	lw	t1, 0(t2)	! line 1753
	addi	t2, t0, 1	! line 1753
	blt	t2, t1, bge_else.10203	! line 1753-1757
	li	t0, 0	! line 1757
	ret
bge_else.10203:
	blt	zero, t0, bge_else.10204	! line 1754-1756
	li	t0, 0	! line 1756
	ret
bge_else.10204:
	li	t0, 1	! line 1755
	ret
get_surface_id.2903:
	mv	zero, t0	! line 1763
	sw	t1, -4(sp)	! line 1763
	mv	tmp, ra	! line 1763
	subi	sp, sp, 8	! line 1763
	sw	ra, 0(sp)	! line 1763
	jal	ra, p_surface_ids.2630	! line 1763
	lw	ra, 0(sp)	! line 1763
	addi	sp, sp, 8	! line 1763
	lw	t1, -4(sp)	! line 1764
	slli	t1, t1, 2	! line 1764
	add	t0, t0, t1	! line 1764
	lw	t0, 0(t0)	! line 1764
	ret
neighbors_are_available.2906:
	slli	t5, t0, 2	! line 1769
	add	t5, t2, t5	! line 1769
	lw	t5, 0(t5)	! line 1769
	mv	zero, t5	! line 1769
	mv	zero, t4	! line 1769
	sw	t2, -4(sp)	! line 1769
	sw	t3, -8(sp)	! line 1769
	sw	t4, -12(sp)	! line 1769
	sw	t1, -16(sp)	! line 1769
	sw	t0, -20(sp)	! line 1769
	mv	tmp, ra	! line 1769
	mv	t1, t4	! line 1769
	mv	t0, t5	! line 1769
	subi	sp, sp, 24	! line 1769
	sw	ra, 0(sp)	! line 1769
	jal	ra, get_surface_id.2903	! line 1769
	lw	ra, 0(sp)	! line 1769
	addi	sp, sp, 24	! line 1769
	lw	t1, -20(sp)	! line 1771
	slli	t2, t1, 2	! line 1771
	lw	t3, -16(sp)	! line 1771
	add	t2, t3, t2	! line 1771
	lw	t2, 0(t2)	! line 1771
	mv	zero, t2	! line 1771
	lw	t3, -12(sp)	! line 1771
	mv	zero, t3	! line 1771
	sw	t0, -24(sp)	! line 1771
	mv	tmp, ra	! line 1771
	mv	t1, t3	! line 1771
	mv	t0, t2	! line 1771
	subi	sp, sp, 32	! line 1771
	sw	ra, 0(sp)	! line 1771
	jal	ra, get_surface_id.2903	! line 1771
	lw	ra, 0(sp)	! line 1771
	addi	sp, sp, 32	! line 1771
	lw	t1, -24(sp)	! line 1771-1779
	bne	t0, t1, beq_else.10205	! line 1771-1779
	lw	t0, -20(sp)	! line 1772
	slli	t2, t0, 2	! line 1772
	lw	t3, -8(sp)	! line 1772
	add	t2, t3, t2	! line 1772
	lw	t2, 0(t2)	! line 1772
	mv	zero, t2	! line 1772
	lw	t3, -12(sp)	! line 1772
	mv	zero, t3	! line 1772
	mv	tmp, ra	! line 1772
	mv	t1, t3	! line 1772
	mv	t0, t2	! line 1772
	subi	sp, sp, 32	! line 1772
	sw	ra, 0(sp)	! line 1772
	jal	ra, get_surface_id.2903	! line 1772
	lw	ra, 0(sp)	! line 1772
	addi	sp, sp, 32	! line 1772
	lw	t1, -24(sp)	! line 1772-1778
	bne	t0, t1, beq_else.10206	! line 1772-1778
	lw	t0, -20(sp)	! line 1773
	subi	t2, t0, 1	! line 1773
	slli	t2, t2, 2	! line 1773
	lw	t3, -4(sp)	! line 1773
	add	t2, t3, t2	! line 1773
	lw	t2, 0(t2)	! line 1773
	mv	zero, t2	! line 1773
	lw	t4, -12(sp)	! line 1773
	mv	zero, t4	! line 1773
	mv	tmp, ra	! line 1773
	mv	t1, t4	! line 1773
	mv	t0, t2	! line 1773
	subi	sp, sp, 32	! line 1773
	sw	ra, 0(sp)	! line 1773
	jal	ra, get_surface_id.2903	! line 1773
	lw	ra, 0(sp)	! line 1773
	addi	sp, sp, 32	! line 1773
	lw	t1, -24(sp)	! line 1773-1777
	bne	t0, t1, beq_else.10207	! line 1773-1777
	lw	t0, -20(sp)	! line 1774
	addi	t0, t0, 1	! line 1774
	slli	t0, t0, 2	! line 1774
	lw	t2, -4(sp)	! line 1774
	add	t0, t2, t0	! line 1774
	lw	t0, 0(t0)	! line 1774
	mv	zero, t0	! line 1774
	lw	t2, -12(sp)	! line 1774
	mv	zero, t2	! line 1774
	mv	tmp, ra	! line 1774
	mv	t1, t2	! line 1774
	subi	sp, sp, 32	! line 1774
	sw	ra, 0(sp)	! line 1774
	jal	ra, get_surface_id.2903	! line 1774
	lw	ra, 0(sp)	! line 1774
	addi	sp, sp, 32	! line 1774
	lw	t1, -24(sp)	! line 1774-1776
	bne	t0, t1, beq_else.10208	! line 1774-1776
	li	t0, 1	! line 1775
	ret
beq_else.10208:
	li	t0, 0	! line 1776
	ret
beq_else.10207:
	li	t0, 0	! line 1777
	ret
beq_else.10206:
	li	t0, 0	! line 1778
	ret
beq_else.10205:
	li	t0, 0	! line 1779
	ret
try_exploit_neighbors.2912:
	lw	s0, 8(t6)	! line 0
	lw	s1, 4(t6)	! line 0
	slli	s2, t0, 2	! line 1785
	add	s2, t3, s2	! line 1785
	lw	s2, 0(s2)	! line 1785
	sw	t6, -4(sp)	! line 1786
	li	t6, 4	! line 1786
	blt	t6, t5, bge_else.10209	! line 1786-1805
	mv	zero, s2	! line 1789
	mv	zero, t5	! line 1789
	sw	t1, -8(sp)	! line 1789
	sw	s1, -12(sp)	! line 1789
	sw	s2, -16(sp)	! line 1789
	sw	s0, -20(sp)	! line 1789
	sw	t5, -24(sp)	! line 1789
	sw	t4, -28(sp)	! line 1789
	sw	t3, -32(sp)	! line 1789
	sw	t2, -36(sp)	! line 1789
	sw	t0, -40(sp)	! line 1789
	mv	tmp, ra	! line 1789
	mv	t1, t5	! line 1789
	mv	t0, s2	! line 1789
	subi	sp, sp, 48	! line 1789
	sw	ra, 0(sp)	! line 1789
	jal	ra, get_surface_id.2903	! line 1789
	lw	ra, 0(sp)	! line 1789
	addi	sp, sp, 48	! line 1789
	blt	t0, zero, bge_else.10210	! line 1789-1804
	lw	t0, -40(sp)	! line 1791
	mv	zero, t0	! line 1791
	lw	t1, -36(sp)	! line 1791
	mv	zero, t1	! line 1791
	lw	t2, -32(sp)	! line 1791
	mv	zero, t2	! line 1791
	lw	t3, -28(sp)	! line 1791
	mv	zero, t3	! line 1791
	lw	t4, -24(sp)	! line 1791
	mv	zero, t4	! line 1791
	mv	tmp, ra	! line 1791
	subi	sp, sp, 48	! line 1791
	sw	ra, 0(sp)	! line 1791
	jal	ra, neighbors_are_available.2906	! line 1791
	lw	ra, 0(sp)	! line 1791
	addi	sp, sp, 48	! line 1791
	bne	t0, zero, beq_else.10211	! line 1791-1803
	lw	t0, -40(sp)	! line 1803
	slli	t0, t0, 2	! line 1803
	lw	t1, -32(sp)	! line 1803
	add	t0, t1, t0	! line 1803
	lw	t0, 0(t0)	! line 1803
	mv	zero, t0	! line 1803
	lw	t1, -24(sp)	! line 1803
	mv	zero, t1	! line 1803
	lw	t6, -20(sp)	! line 1803
	lw	tmp, 0(t6)	! line 1803
	jalr	%zero, tmp, 0	! line 1803
beq_else.10211:
	lw	t0, -16(sp)	! line 1794
	mv	zero, t0	! line 1794
	mv	tmp, ra	! line 1794
	subi	sp, sp, 48	! line 1794
	sw	ra, 0(sp)	! line 1794
	jal	ra, p_calc_diffuse.2632	! line 1794
	lw	ra, 0(sp)	! line 1794
	addi	sp, sp, 48	! line 1794
	lw	t4, -24(sp)	! line 1795
	slli	t1, t4, 2	! line 1795
	add	t0, t0, t1	! line 1795
	lw	t0, 0(t0)	! line 1795
	bne	t0, zero, beq_else.10212	! line 1795-1797
	jal	%zero, beq_cont.10213	! line 1795-1797
beq_else.10212:
	lw	t0, -40(sp)	! line 1796
	mv	zero, t0	! line 1796
	lw	t1, -36(sp)	! line 1796
	mv	zero, t1	! line 1796
	lw	t2, -32(sp)	! line 1796
	mv	zero, t2	! line 1796
	lw	t3, -28(sp)	! line 1796
	mv	zero, t3	! line 1796
	mv	zero, t4	! line 1796
	lw	t6, -12(sp)	! line 1796
	subi	sp, sp, 48	! line 1796
	sw	ra, 0(sp)	! line 1796
	lw	tmp, 0(t6)	! line 1796
	jalr	ra, tmp, 0	! line 1796
	lw	ra, 0(sp)	! line 1796
	addi	sp, sp, 48	! line 1796
beq_cont.10213:
	lw	t0, -24(sp)	! line 1800
	addi	t5, t0, 1	! line 1800
	lw	t0, -40(sp)	! line 1800
	mv	zero, t0	! line 1800
	lw	t1, -8(sp)	! line 1800
	mv	zero, t1	! line 1800
	lw	t2, -36(sp)	! line 1800
	mv	zero, t2	! line 1800
	lw	t3, -32(sp)	! line 1800
	mv	zero, t3	! line 1800
	lw	t4, -28(sp)	! line 1800
	mv	zero, t4	! line 1800
	mv	zero, t5	! line 1800
	lw	t6, -4(sp)	! line 1800
	lw	tmp, 0(t6)	! line 1800
	jalr	%zero, tmp, 0	! line 1800
bge_else.10210:
	ret
bge_else.10209:
	ret
write_ppm_header.2919:
	lw	t1, 4(t6)	! line 0
	li	t2, 80	! line 1811
	print_char t2	! line 1811
	addi	t0, t0, 48	! line 1812
	print_char t0	! line 1812
	li	t0, 10	! line 1813
	print_char t0	! line 1813
	lw	t0, 0(t1)	! line 1814
	mv	zero, t0	! line 1814
	sw	t1, -4(sp)	! line 1814
	mv	tmp, ra	! line 1814
	subi	sp, sp, 8	! line 1814
	sw	ra, 0(sp)	! line 1814
	jal	ra, print_int.2536	! line 1814
	lw	ra, 0(sp)	! line 1814
	addi	sp, sp, 8	! line 1814
	li	t0, 32	! line 1815
	print_char t0	! line 1815
	lw	t0, -4(sp)	! line 1816
	lw	t0, 4(t0)	! line 1816
	mv	zero, t0	! line 1816
	mv	tmp, ra	! line 1816
	subi	sp, sp, 8	! line 1816
	sw	ra, 0(sp)	! line 1816
	jal	ra, print_int.2536	! line 1816
	lw	ra, 0(sp)	! line 1816
	addi	sp, sp, 8	! line 1816
	li	t0, 32	! line 1817
	print_char t0	! line 1817
	li	t0, 255	! line 1818
	mv	zero, t0	! line 1818
	mv	tmp, ra	! line 1818
	subi	sp, sp, 8	! line 1818
	sw	ra, 0(sp)	! line 1818
	jal	ra, print_int.2536	! line 1818
	lw	ra, 0(sp)	! line 1818
	addi	sp, sp, 8	! line 1818
	li	t0, 10	! line 1819
	print_char t0	! line 1819
	ret
write_rgb_element_int.2921:
	ftoi	t0, f0	! line 1824
	li	t1, 255	! line 1825
	blt	t1, t0, bge_else.10216	! line 1825
	blt	t0, zero, bge_else.10218	! line 1825
	jal	%zero, bge_cont.10219	! line 1825
bge_else.10218:
	li	t0, 0	! line 1825
bge_cont.10219:
	jal	%zero, bge_cont.10217	! line 1825
bge_else.10216:
	li	t0, 255	! line 1825
bge_cont.10217:
	mv	zero, t0	! line 1826
	jal	%zero, 	print_int.2536	! line 1826
write_rgb_element_char.2923:
	ftoi	t0, f0	! line 1830
	li	t1, 255	! line 1831
	blt	t1, t0, bge_else.10220	! line 1831
	blt	t0, zero, bge_else.10222	! line 1831
	jal	%zero, bge_cont.10223	! line 1831
bge_else.10222:
	li	t0, 0	! line 1831
bge_cont.10223:
	jal	%zero, bge_cont.10221	! line 1831
bge_else.10220:
	li	t0, 255	! line 1831
bge_cont.10221:
	print_char t0	! line 1832
	ret
write_rgb.2925:
	lw	t1, 4(t6)	! line 0
	li	t2, 3	! line 1836
	bne	t0, t2, beq_else.10224	! line 1836-1847
	flw	f0, 0(t1)	! line 1837
	mv	zero, f0	! line 1837
	sw	t1, -4(sp)	! line 1837
	mv	tmp, ra	! line 1837
	subi	sp, sp, 8	! line 1837
	sw	ra, 0(sp)	! line 1837
	jal	ra, write_rgb_element_int.2921	! line 1837
	lw	ra, 0(sp)	! line 1837
	addi	sp, sp, 8	! line 1837
	li	t0, 32	! line 1838
	print_char t0	! line 1838
	lw	t0, -4(sp)	! line 1839
	flw	f0, 4(t0)	! line 1839
	mv	zero, f0	! line 1839
	mv	tmp, ra	! line 1839
	subi	sp, sp, 8	! line 1839
	sw	ra, 0(sp)	! line 1839
	jal	ra, write_rgb_element_int.2921	! line 1839
	lw	ra, 0(sp)	! line 1839
	addi	sp, sp, 8	! line 1839
	li	t0, 32	! line 1840
	print_char t0	! line 1840
	lw	t0, -4(sp)	! line 1841
	flw	f0, 8(t0)	! line 1841
	mv	zero, f0	! line 1841
	mv	tmp, ra	! line 1841
	subi	sp, sp, 8	! line 1841
	sw	ra, 0(sp)	! line 1841
	jal	ra, write_rgb_element_int.2921	! line 1841
	lw	ra, 0(sp)	! line 1841
	addi	sp, sp, 8	! line 1841
	li	t0, 10	! line 1842
	print_char t0	! line 1842
	ret
beq_else.10224:
	flw	f0, 0(t1)	! line 1844
	mv	zero, f0	! line 1844
	sw	t1, -4(sp)	! line 1844
	mv	tmp, ra	! line 1844
	subi	sp, sp, 8	! line 1844
	sw	ra, 0(sp)	! line 1844
	jal	ra, write_rgb_element_char.2923	! line 1844
	lw	ra, 0(sp)	! line 1844
	addi	sp, sp, 8	! line 1844
	lw	t0, -4(sp)	! line 1845
	flw	f0, 4(t0)	! line 1845
	mv	zero, f0	! line 1845
	mv	tmp, ra	! line 1845
	subi	sp, sp, 8	! line 1845
	sw	ra, 0(sp)	! line 1845
	jal	ra, write_rgb_element_char.2923	! line 1845
	lw	ra, 0(sp)	! line 1845
	addi	sp, sp, 8	! line 1845
	lw	t0, -4(sp)	! line 1846
	flw	f0, 8(t0)	! line 1846
	mv	zero, f0	! line 1846
	jal	%zero, 	write_rgb_element_char.2923	! line 1846
pretrace_diffuse_rays.2927:
	lw	t2, 12(t6)	! line 0
	lw	t3, 8(t6)	! line 0
	lw	t4, 4(t6)	! line 0
	li	t5, 4	! line 1856
	blt	t5, t1, bge_else.10225	! line 1856-1879
	mv	zero, t0	! line 1859
	mv	zero, t1	! line 1859
	sw	t6, -4(sp)	! line 1859
	sw	t2, -8(sp)	! line 1859
	sw	t3, -12(sp)	! line 1859
	sw	t4, -16(sp)	! line 1859
	sw	t1, -20(sp)	! line 1859
	sw	t0, -24(sp)	! line 1859
	mv	tmp, ra	! line 1859
	subi	sp, sp, 32	! line 1859
	sw	ra, 0(sp)	! line 1859
	jal	ra, get_surface_id.2903	! line 1859
	lw	ra, 0(sp)	! line 1859
	addi	sp, sp, 32	! line 1859
	blt	t0, zero, bge_else.10226	! line 1860-1878
	lw	t0, -24(sp)	! line 1862
	mv	zero, t0	! line 1862
	mv	tmp, ra	! line 1862
	subi	sp, sp, 32	! line 1862
	sw	ra, 0(sp)	! line 1862
	jal	ra, p_calc_diffuse.2632	! line 1862
	lw	ra, 0(sp)	! line 1862
	addi	sp, sp, 32	! line 1862
	lw	t1, -20(sp)	! line 1863
	slli	t2, t1, 2	! line 1863
	add	t0, t0, t2	! line 1863
	lw	t0, 0(t0)	! line 1863
	bne	t0, zero, beq_else.10227	! line 1863-1876
	jal	%zero, beq_cont.10228	! line 1863-1876
beq_else.10227:
	lw	t0, -24(sp)	! line 1864
	mv	zero, t0	! line 1864
	mv	tmp, ra	! line 1864
	subi	sp, sp, 32	! line 1864
	sw	ra, 0(sp)	! line 1864
	jal	ra, p_group_id.2638	! line 1864
	lw	ra, 0(sp)	! line 1864
	addi	sp, sp, 32	! line 1864
	lw	t1, -16(sp)	! line 1865
	mv	zero, t1	! line 1865
	sw	t0, -28(sp)	! line 1865
	mv	tmp, ra	! line 1865
	mv	t0, t1	! line 1865
	subi	sp, sp, 32	! line 1865
	sw	ra, 0(sp)	! line 1865
	jal	ra, vecbzero.2554	! line 1865
	lw	ra, 0(sp)	! line 1865
	addi	sp, sp, 32	! line 1865
	lw	t0, -24(sp)	! line 1868
	mv	zero, t0	! line 1868
	mv	tmp, ra	! line 1868
	subi	sp, sp, 32	! line 1868
	sw	ra, 0(sp)	! line 1868
	jal	ra, p_nvectors.2643	! line 1868
	lw	ra, 0(sp)	! line 1868
	addi	sp, sp, 32	! line 1868
	lw	t1, -24(sp)	! line 1869
	mv	zero, t1	! line 1869
	sw	t0, -32(sp)	! line 1869
	mv	tmp, ra	! line 1869
	mv	t0, t1	! line 1869
	subi	sp, sp, 40	! line 1869
	sw	ra, 0(sp)	! line 1869
	jal	ra, p_intersection_points.2628	! line 1869
	lw	ra, 0(sp)	! line 1869
	addi	sp, sp, 40	! line 1869
	lw	t1, -28(sp)	! line 1871
	slli	t1, t1, 2	! line 1871
	lw	t2, -12(sp)	! line 1871
	add	t1, t2, t1	! line 1871
	lw	t1, 0(t1)	! line 1871
	lw	t2, -20(sp)	! line 1872
	slli	t3, t2, 2	! line 1872
	lw	t4, -32(sp)	! line 1872
	add	t3, t4, t3	! line 1872
	lw	t3, 0(t3)	! line 1872
	slli	t4, t2, 2	! line 1873
	add	t0, t0, t4	! line 1873
	lw	t0, 0(t0)	! line 1873
	mv	zero, t1	! line 1870-1873
	mv	zero, t3	! line 1870-1873
	mv	zero, t0	! line 1870-1873
	lw	t6, -8(sp)	! line 1870-1873
	mv	t2, t0	! line 1870-1873
	mv	t0, t1	! line 1870-1873
	mv	t1, t3	! line 1870-1873
	subi	sp, sp, 40	! line 1870-1873
	sw	ra, 0(sp)	! line 1870-1873
	lw	tmp, 0(t6)	! line 1870-1873
	jalr	ra, tmp, 0	! line 1870-1873
	lw	ra, 0(sp)	! line 1870-1873
	addi	sp, sp, 40	! line 1870-1873
	lw	t0, -24(sp)	! line 1874
	mv	zero, t0	! line 1874
	mv	tmp, ra	! line 1874
	subi	sp, sp, 40	! line 1874
	sw	ra, 0(sp)	! line 1874
	jal	ra, p_received_ray_20percent.2636	! line 1874
	lw	ra, 0(sp)	! line 1874
	addi	sp, sp, 40	! line 1874
	lw	t1, -20(sp)	! line 1875
	slli	t2, t1, 2	! line 1875
	add	t0, t0, t2	! line 1875
	lw	t0, 0(t0)	! line 1875
	mv	zero, t0	! line 1875
	lw	t2, -16(sp)	! line 1875
	mv	zero, t2	! line 1875
	mv	tmp, ra	! line 1875
	mv	t1, t2	! line 1875
	subi	sp, sp, 40	! line 1875
	sw	ra, 0(sp)	! line 1875
	jal	ra, veccpy.2556	! line 1875
	lw	ra, 0(sp)	! line 1875
	addi	sp, sp, 40	! line 1875
beq_cont.10228:
	lw	t0, -20(sp)	! line 1877
	addi	t1, t0, 1	! line 1877
	lw	t0, -24(sp)	! line 1877
	mv	zero, t0	! line 1877
	mv	zero, t1	! line 1877
	lw	t6, -4(sp)	! line 1877
	lw	tmp, 0(t6)	! line 1877
	jalr	%zero, tmp, 0	! line 1877
bge_else.10226:
	ret
bge_else.10225:
	ret
pretrace_pixels.2930:
	lw	t3, 36(t6)	! line 0
	lw	t4, 32(t6)	! line 0
	lw	t5, 28(t6)	! line 0
	lw	s0, 24(t6)	! line 0
	lw	s1, 20(t6)	! line 0
	lw	s2, 16(t6)	! line 0
	sw	t2, -4(sp)	! line 0
	lw	t2, 12(t6)	! line 0
	sw	t4, -8(sp)	! line 0
	lw	t4, 8(t6)	! line 0
	sw	t6, -12(sp)	! line 0
	lw	t6, 4(t6)	! line 0
	blt	t1, zero, bge_else.10231	! line 1885-1905
	flw	f3, 0(s1)	! line 1887
	lw	t6, 0(t6)	! line 1887
	sub	t6, t1, t6	! line 1887
	itof	f4, t6	! line 1887
	fmul	f3, f3, f4	! line 1887
	flw	f4, 0(s0)	! line 1888
	fmul	f4, f4, f3	! line 1888
	fadd	f4, f4, f0	! line 1888
	fsw	f4, 0(t2)	! line 1888
	flw	f4, 4(s0)	! line 1889
	fmul	f4, f4, f3	! line 1889
	fadd	f4, f4, f1	! line 1889
	fsw	f4, 4(t2)	! line 1889
	flw	f4, 8(s0)	! line 1890
	fmul	f3, f4, f3	! line 1890
	fadd	f3, f3, f2	! line 1890
	fsw	f3, 8(t2)	! line 1890
	mv	zero, t2	! line 1891
	fsw	f2, -16(sp)	! line 1891
	fsw	f1, -20(sp)	! line 1891
	fsw	f0, -24(sp)	! line 1891
	sw	t4, -28(sp)	! line 1891
	sw	t2, -32(sp)	! line 1891
	sw	t0, -36(sp)	! line 1891
	sw	t1, -40(sp)	! line 1891
	sw	t3, -44(sp)	! line 1891
	sw	t5, -48(sp)	! line 1891
	sw	s2, -52(sp)	! line 1891
	mv	tmp, ra	! line 1891
	mv	t1, zero	! line 1891
	mv	t0, t2	! line 1891
	subi	sp, sp, 56	! line 1891
	sw	ra, 0(sp)	! line 1891
	jal	ra, vecunit_sgn.2559	! line 1891
	lw	ra, 0(sp)	! line 1891
	addi	sp, sp, 56	! line 1891
	lw	t0, -52(sp)	! line 1892
	mv	zero, t0	! line 1892
	mv	tmp, ra	! line 1892
	subi	sp, sp, 56	! line 1892
	sw	ra, 0(sp)	! line 1892
	jal	ra, vecbzero.2554	! line 1892
	lw	ra, 0(sp)	! line 1892
	addi	sp, sp, 56	! line 1892
	lw	t0, -48(sp)	! line 1893
	mv	zero, t0	! line 1893
	lw	t1, -44(sp)	! line 1893
	mv	zero, t1	! line 1893
	mv	tmp, ra	! line 1893
	subi	sp, sp, 56	! line 1893
	sw	ra, 0(sp)	! line 1893
	jal	ra, veccpy.2556	! line 1893
	lw	ra, 0(sp)	! line 1893
	addi	sp, sp, 56	! line 1893
	la	tmp, l.6146
	flw	f0, 0(tmp)	! line 1896
	lw	t0, -40(sp)	! line 1896
	slli	t1, t0, 2	! line 1896
	lw	t2, -36(sp)	! line 1896
	add	t1, t2, t1	! line 1896
	lw	t1, 0(t1)	! line 1896
	la	tmp, l.6163
	flw	f1, 0(tmp)	! line 1896
	mv	zero, f0	! line 1896
	lw	t3, -32(sp)	! line 1896
	mv	zero, t3	! line 1896
	mv	zero, t1	! line 1896
	mv	zero, f1	! line 1896
	lw	t6, -8(sp)	! line 1896
	mv	t2, t1	! line 1896
	mv	t0, zero	! line 1896
	mv	t1, t3	! line 1896
	subi	sp, sp, 56	! line 1896
	sw	ra, 0(sp)	! line 1896
	lw	tmp, 0(t6)	! line 1896
	jalr	ra, tmp, 0	! line 1896
	lw	ra, 0(sp)	! line 1896
	addi	sp, sp, 56	! line 1896
	lw	t0, -40(sp)	! line 1897
	slli	t1, t0, 2	! line 1897
	lw	t2, -36(sp)	! line 1897
	add	t1, t2, t1	! line 1897
	lw	t1, 0(t1)	! line 1897
	mv	zero, t1	! line 1897
	mv	tmp, ra	! line 1897
	mv	t0, t1	! line 1897
	subi	sp, sp, 56	! line 1897
	sw	ra, 0(sp)	! line 1897
	jal	ra, p_rgb.2626	! line 1897
	lw	ra, 0(sp)	! line 1897
	addi	sp, sp, 56	! line 1897
	mv	zero, t0	! line 1897
	lw	t1, -52(sp)	! line 1897
	mv	zero, t1	! line 1897
	mv	tmp, ra	! line 1897
	subi	sp, sp, 56	! line 1897
	sw	ra, 0(sp)	! line 1897
	jal	ra, veccpy.2556	! line 1897
	lw	ra, 0(sp)	! line 1897
	addi	sp, sp, 56	! line 1897
	lw	t0, -40(sp)	! line 1898
	slli	t1, t0, 2	! line 1898
	lw	t2, -36(sp)	! line 1898
	add	t1, t2, t1	! line 1898
	lw	t1, 0(t1)	! line 1898
	mv	zero, t1	! line 1898
	lw	t3, -4(sp)	! line 1898
	mv	zero, t3	! line 1898
	mv	tmp, ra	! line 1898
	mv	t0, t1	! line 1898
	mv	t1, t3	! line 1898
	subi	sp, sp, 56	! line 1898
	sw	ra, 0(sp)	! line 1898
	jal	ra, p_set_group_id.2640	! line 1898
	lw	ra, 0(sp)	! line 1898
	addi	sp, sp, 56	! line 1898
	lw	t0, -40(sp)	! line 1901
	slli	t1, t0, 2	! line 1901
	lw	t2, -36(sp)	! line 1901
	add	t1, t2, t1	! line 1901
	lw	t1, 0(t1)	! line 1901
	mv	zero, t1	! line 1901
	lw	t6, -28(sp)	! line 1901
	mv	t0, t1	! line 1901
	mv	t1, zero	! line 1901
	subi	sp, sp, 56	! line 1901
	sw	ra, 0(sp)	! line 1901
	lw	tmp, 0(t6)	! line 1901
	jalr	ra, tmp, 0	! line 1901
	lw	ra, 0(sp)	! line 1901
	addi	sp, sp, 56	! line 1901
	li	t1, 1	! line 1903
	lw	t0, -40(sp)	! line 1903
	subi	t0, t0, 1	! line 1903
	lw	t2, -4(sp)	! line 1903
	mv	zero, t2	! line 1903
	mv	zero, t1	! line 1903
	sw	t0, -56(sp)	! line 1903
	mv	tmp, ra	! line 1903
	mv	t0, t2	! line 1903
	subi	sp, sp, 64	! line 1903
	sw	ra, 0(sp)	! line 1903
	jal	ra, add_mod5.2543	! line 1903
	lw	ra, 0(sp)	! line 1903
	addi	sp, sp, 64	! line 1903
	mv	t2, t0	! line 1903
	lw	t0, -36(sp)	! line 1903
	mv	zero, t0	! line 1903
	lw	t1, -56(sp)	! line 1903
	mv	zero, t1	! line 1903
	mv	zero, t2	! line 1903
	flw	f0, -24(sp)	! line 1903
	mv	zero, f0	! line 1903
	flw	f1, -20(sp)	! line 1903
	mv	zero, f1	! line 1903
	flw	f2, -16(sp)	! line 1903
	mv	zero, f2	! line 1903
	lw	t6, -12(sp)	! line 1903
	lw	tmp, 0(t6)	! line 1903
	jalr	%zero, tmp, 0	! line 1903
bge_else.10231:
	ret
pretrace_line.2937:
	lw	t3, 24(t6)	! line 0
	lw	t4, 20(t6)	! line 0
	lw	t5, 16(t6)	! line 0
	lw	s0, 12(t6)	! line 0
	lw	s1, 8(t6)	! line 0
	lw	t6, 4(t6)	! line 0
	flw	f0, 0(t5)	! line 1910
	lw	t5, 4(t6)	! line 1910
	sub	t1, t1, t5	! line 1910
	itof	f1, t1	! line 1910
	fmul	f0, f0, f1	! line 1910
	flw	f1, 0(t4)	! line 1913
	fmul	f1, f1, f0	! line 1913
	flw	f2, 0(t3)	! line 1913
	fadd	f1, f1, f2	! line 1913
	flw	f2, 4(t4)	! line 1914
	fmul	f2, f2, f0	! line 1914
	flw	f3, 4(t3)	! line 1914
	fadd	f2, f2, f3	! line 1914
	flw	f3, 8(t4)	! line 1915
	fmul	f0, f3, f0	! line 1915
	flw	f3, 8(t3)	! line 1915
	fadd	f0, f0, f3	! line 1915
	lw	t1, 0(s1)	! line 1916
	subi	t1, t1, 1	! line 1916
	mv	zero, t0	! line 1916
	mv	zero, t1	! line 1916
	mv	zero, t2	! line 1916
	mv	zero, f1	! line 1916
	mv	zero, f2	! line 1916
	mv	zero, f0	! line 1916
	mv	t6, s0	! line 1916
	fmv	f7, f2	! line 1916
	fmv	f2, f0	! line 1916
	fmv	f0, f1	! line 1916
	fmv	f1, f7	! line 1916
	lw	tmp, 0(t6)	! line 1916
	jalr	%zero, tmp, 0	! line 1916
scan_pixel.2941:
	lw	s0, 24(t6)	! line 0
	lw	s1, 20(t6)	! line 0
	lw	s2, 16(t6)	! line 0
	sw	s0, -4(sp)	! line 0
	lw	s0, 12(t6)	! line 0
	sw	t5, -8(sp)	! line 0
	lw	t5, 8(t6)	! line 0
	sw	t6, -12(sp)	! line 0
	lw	t6, 4(t6)	! line 0
	lw	t5, 0(t5)	! line 1924
	blt	t0, t5, bge_else.10233	! line 1924-1939
	ret
bge_else.10233:
	slli	t5, t0, 2	! line 1927
	add	t5, t3, t5	! line 1927
	lw	t5, 0(t5)	! line 1927
	mv	zero, t5	! line 1927
	sw	s1, -16(sp)	! line 1927
	sw	t2, -20(sp)	! line 1927
	sw	t6, -24(sp)	! line 1927
	sw	t3, -28(sp)	! line 1927
	sw	s0, -32(sp)	! line 1927
	sw	t4, -36(sp)	! line 1927
	sw	t1, -40(sp)	! line 1927
	sw	t0, -44(sp)	! line 1927
	sw	s2, -48(sp)	! line 1927
	mv	tmp, ra	! line 1927
	mv	t0, t5	! line 1927
	subi	sp, sp, 56	! line 1927
	sw	ra, 0(sp)	! line 1927
	jal	ra, p_rgb.2626	! line 1927
	lw	ra, 0(sp)	! line 1927
	addi	sp, sp, 56	! line 1927
	mv	t1, t0	! line 1927
	lw	t0, -48(sp)	! line 1927
	mv	zero, t0	! line 1927
	mv	zero, t1	! line 1927
	mv	tmp, ra	! line 1927
	subi	sp, sp, 56	! line 1927
	sw	ra, 0(sp)	! line 1927
	jal	ra, veccpy.2556	! line 1927
	lw	ra, 0(sp)	! line 1927
	addi	sp, sp, 56	! line 1927
	lw	t0, -44(sp)	! line 1930
	mv	zero, t0	! line 1930
	lw	t1, -40(sp)	! line 1930
	mv	zero, t1	! line 1930
	lw	t2, -36(sp)	! line 1930
	mv	zero, t2	! line 1930
	lw	t6, -32(sp)	! line 1930
	subi	sp, sp, 56	! line 1930
	sw	ra, 0(sp)	! line 1930
	lw	tmp, 0(t6)	! line 1930
	jalr	ra, tmp, 0	! line 1930
	lw	ra, 0(sp)	! line 1930
	addi	sp, sp, 56	! line 1930
	bne	t0, zero, beq_else.10235	! line 1930-1933
	lw	t0, -44(sp)	! line 1933
	slli	t1, t0, 2	! line 1933
	lw	t2, -28(sp)	! line 1933
	add	t1, t2, t1	! line 1933
	lw	t1, 0(t1)	! line 1933
	mv	zero, t1	! line 1933
	lw	t6, -24(sp)	! line 1933
	mv	t0, t1	! line 1933
	mv	t1, zero	! line 1933
	subi	sp, sp, 56	! line 1933
	sw	ra, 0(sp)	! line 1933
	lw	tmp, 0(t6)	! line 1933
	jalr	ra, tmp, 0	! line 1933
	lw	ra, 0(sp)	! line 1933
	addi	sp, sp, 56	! line 1933
	jal	%zero, beq_cont.10236	! line 1930-1933
beq_else.10235:
	lw	t0, -44(sp)	! line 1931
	mv	zero, t0	! line 1931
	lw	t1, -40(sp)	! line 1931
	mv	zero, t1	! line 1931
	lw	t2, -20(sp)	! line 1931
	mv	zero, t2	! line 1931
	lw	t3, -28(sp)	! line 1931
	mv	zero, t3	! line 1931
	lw	t4, -36(sp)	! line 1931
	mv	zero, t4	! line 1931
	lw	t6, -16(sp)	! line 1931
	mv	t5, zero	! line 1931
	subi	sp, sp, 56	! line 1931
	sw	ra, 0(sp)	! line 1931
	lw	tmp, 0(t6)	! line 1931
	jalr	ra, tmp, 0	! line 1931
	lw	ra, 0(sp)	! line 1931
	addi	sp, sp, 56	! line 1931
beq_cont.10236:
	lw	t0, -8(sp)	! line 1936
	mv	zero, t0	! line 1936
	lw	t6, -4(sp)	! line 1936
	subi	sp, sp, 56	! line 1936
	sw	ra, 0(sp)	! line 1936
	lw	tmp, 0(t6)	! line 1936
	jalr	ra, tmp, 0	! line 1936
	lw	ra, 0(sp)	! line 1936
	addi	sp, sp, 56	! line 1936
	lw	t0, -44(sp)	! line 1938
	addi	t0, t0, 1	! line 1938
	mv	zero, t0	! line 1938
	lw	t1, -40(sp)	! line 1938
	mv	zero, t1	! line 1938
	lw	t2, -20(sp)	! line 1938
	mv	zero, t2	! line 1938
	lw	t3, -28(sp)	! line 1938
	mv	zero, t3	! line 1938
	lw	t4, -36(sp)	! line 1938
	mv	zero, t4	! line 1938
	lw	t5, -8(sp)	! line 1938
	mv	zero, t5	! line 1938
	lw	t6, -12(sp)	! line 1938
	lw	tmp, 0(t6)	! line 1938
	jalr	%zero, tmp, 0	! line 1938
scan_line.2948:
	lw	s0, 12(t6)	! line 0
	lw	s1, 8(t6)	! line 0
	lw	s2, 4(t6)	! line 0
	lw	s2, 4(s2)	! line 1945
	blt	t0, s2, bge_else.10237	! line 1945-1952
	ret
bge_else.10237:
	subi	s2, s2, 1	! line 1947
	sw	t6, -4(sp)	! line 1947-1949
	sw	t4, -8(sp)	! line 1947-1949
	sw	s0, -12(sp)	! line 1947-1949
	sw	t5, -16(sp)	! line 1947-1949
	sw	t3, -20(sp)	! line 1947-1949
	sw	t2, -24(sp)	! line 1947-1949
	sw	t1, -28(sp)	! line 1947-1949
	sw	t0, -32(sp)	! line 1947-1949
	blt	t0, s2, bge_else.10239	! line 1947-1949
	jal	%zero, bge_cont.10240	! line 1947-1949
bge_else.10239:
	addi	s2, t0, 1	! line 1948
	mv	zero, t3	! line 1948
	mv	zero, s2	! line 1948
	mv	zero, t4	! line 1948
	mv	t2, t4	! line 1948
	mv	t1, s2	! line 1948
	mv	t0, t3	! line 1948
	mv	t6, s1	! line 1948
	subi	sp, sp, 40	! line 1948
	sw	ra, 0(sp)	! line 1948
	lw	tmp, 0(t6)	! line 1948
	jalr	ra, tmp, 0	! line 1948
	lw	ra, 0(sp)	! line 1948
	addi	sp, sp, 40	! line 1948
bge_cont.10240:
	lw	t1, -32(sp)	! line 1950
	mv	zero, t1	! line 1950
	lw	t2, -28(sp)	! line 1950
	mv	zero, t2	! line 1950
	lw	t3, -24(sp)	! line 1950
	mv	zero, t3	! line 1950
	lw	t4, -20(sp)	! line 1950
	mv	zero, t4	! line 1950
	lw	t5, -16(sp)	! line 1950
	mv	zero, t5	! line 1950
	lw	t6, -12(sp)	! line 1950
	mv	t0, zero	! line 1950
	subi	sp, sp, 40	! line 1950
	sw	ra, 0(sp)	! line 1950
	lw	tmp, 0(t6)	! line 1950
	jalr	ra, tmp, 0	! line 1950
	lw	ra, 0(sp)	! line 1950
	addi	sp, sp, 40	! line 1950
	lw	t0, -32(sp)	! line 1951
	addi	t0, t0, 1	! line 1951
	li	t1, 2	! line 1951
	lw	t2, -8(sp)	! line 1951
	mv	zero, t2	! line 1951
	mv	zero, t1	! line 1951
	sw	t0, -36(sp)	! line 1951
	mv	tmp, ra	! line 1951
	mv	t0, t2	! line 1951
	subi	sp, sp, 40	! line 1951
	sw	ra, 0(sp)	! line 1951
	jal	ra, add_mod5.2543	! line 1951
	lw	ra, 0(sp)	! line 1951
	addi	sp, sp, 40	! line 1951
	mv	t4, t0	! line 1951
	lw	t0, -36(sp)	! line 1951
	mv	zero, t0	! line 1951
	lw	t1, -24(sp)	! line 1951
	mv	zero, t1	! line 1951
	lw	t2, -20(sp)	! line 1951
	mv	zero, t2	! line 1951
	lw	t3, -28(sp)	! line 1951
	mv	zero, t3	! line 1951
	mv	zero, t4	! line 1951
	lw	t5, -16(sp)	! line 1951
	mv	zero, t5	! line 1951
	lw	t6, -4(sp)	! line 1951
	lw	tmp, 0(t6)	! line 1951
	jalr	%zero, tmp, 0	! line 1951
create_float5x3array.2955:
	li	t0, 3	! line 1960
	la	tmp, l.6163
	flw	f0, 0(tmp)	! line 1960
	mv	zero, t0	! line 1960
	mv	zero, f0	! line 1960
	mv	tmp, ra	! line 1960
	subi	sp, sp, 8	! line 1960
	sw	ra, 0(sp)	! line 1960
	jal	ra, min_caml_create_float_array	! line 1960
	lw	ra, 0(sp)	! line 1960
	addi	sp, sp, 8	! line 1960
	mv	t1, t0	! line 1960
	li	t0, 5	! line 1961
	mv	zero, t0	! line 1961
	mv	zero, t1	! line 1961
	mv	tmp, ra	! line 1961
	subi	sp, sp, 8	! line 1961
	sw	ra, 0(sp)	! line 1961
	jal	ra, min_caml_create_array	! line 1961
	lw	ra, 0(sp)	! line 1961
	addi	sp, sp, 8	! line 1961
	li	t1, 3	! line 1962
	la	tmp, l.6163
	flw	f0, 0(tmp)	! line 1962
	mv	zero, t1	! line 1962
	mv	zero, f0	! line 1962
	sw	t0, -4(sp)	! line 1962
	mv	tmp, ra	! line 1962
	mv	t0, t1	! line 1962
	subi	sp, sp, 8	! line 1962
	sw	ra, 0(sp)	! line 1962
	jal	ra, min_caml_create_float_array	! line 1962
	lw	ra, 0(sp)	! line 1962
	addi	sp, sp, 8	! line 1962
	lw	t1, -4(sp)	! line 1962
	sw	t0, 4(t1)	! line 1962
	li	t0, 3	! line 1963
	la	tmp, l.6163
	flw	f0, 0(tmp)	! line 1963
	mv	zero, t0	! line 1963
	mv	zero, f0	! line 1963
	mv	tmp, ra	! line 1963
	subi	sp, sp, 8	! line 1963
	sw	ra, 0(sp)	! line 1963
	jal	ra, min_caml_create_float_array	! line 1963
	lw	ra, 0(sp)	! line 1963
	addi	sp, sp, 8	! line 1963
	lw	t1, -4(sp)	! line 1963
	sw	t0, 8(t1)	! line 1963
	li	t0, 3	! line 1964
	la	tmp, l.6163
	flw	f0, 0(tmp)	! line 1964
	mv	zero, t0	! line 1964
	mv	zero, f0	! line 1964
	mv	tmp, ra	! line 1964
	subi	sp, sp, 8	! line 1964
	sw	ra, 0(sp)	! line 1964
	jal	ra, min_caml_create_float_array	! line 1964
	lw	ra, 0(sp)	! line 1964
	addi	sp, sp, 8	! line 1964
	lw	t1, -4(sp)	! line 1964
	sw	t0, 12(t1)	! line 1964
	li	t0, 3	! line 1965
	la	tmp, l.6163
	flw	f0, 0(tmp)	! line 1965
	mv	zero, t0	! line 1965
	mv	zero, f0	! line 1965
	mv	tmp, ra	! line 1965
	subi	sp, sp, 8	! line 1965
	sw	ra, 0(sp)	! line 1965
	jal	ra, min_caml_create_float_array	! line 1965
	lw	ra, 0(sp)	! line 1965
	addi	sp, sp, 8	! line 1965
	lw	t1, -4(sp)	! line 1965
	sw	t0, 16(t1)	! line 1965
	mv	t0, t1	! line 1966
	ret
create_pixel.2957:
	li	t0, 3	! line 1972
	la	tmp, l.6163
	flw	f0, 0(tmp)	! line 1972
	mv	zero, t0	! line 1972
	mv	zero, f0	! line 1972
	mv	tmp, ra	! line 1972
	subi	sp, sp, 8	! line 1972
	sw	ra, 0(sp)	! line 1972
	jal	ra, min_caml_create_float_array	! line 1972
	lw	ra, 0(sp)	! line 1972
	addi	sp, sp, 8	! line 1972
	sw	t0, -4(sp)	! line 1973
	mv	tmp, ra	! line 1973
	subi	sp, sp, 8	! line 1973
	sw	ra, 0(sp)	! line 1973
	jal	ra, create_float5x3array.2955	! line 1973
	lw	ra, 0(sp)	! line 1973
	addi	sp, sp, 8	! line 1973
	li	t1, 5	! line 1974
	mv	zero, t1	! line 1974
	sw	t0, -8(sp)	! line 1974
	mv	tmp, ra	! line 1974
	mv	t0, t1	! line 1974
	mv	t1, zero	! line 1974
	subi	sp, sp, 16	! line 1974
	sw	ra, 0(sp)	! line 1974
	jal	ra, min_caml_create_array	! line 1974
	lw	ra, 0(sp)	! line 1974
	addi	sp, sp, 16	! line 1974
	li	t1, 5	! line 1975
	mv	zero, t1	! line 1975
	sw	t0, -12(sp)	! line 1975
	mv	tmp, ra	! line 1975
	mv	t0, t1	! line 1975
	mv	t1, zero	! line 1975
	subi	sp, sp, 16	! line 1975
	sw	ra, 0(sp)	! line 1975
	jal	ra, min_caml_create_array	! line 1975
	lw	ra, 0(sp)	! line 1975
	addi	sp, sp, 16	! line 1975
	sw	t0, -16(sp)	! line 1976
	mv	tmp, ra	! line 1976
	subi	sp, sp, 24	! line 1976
	sw	ra, 0(sp)	! line 1976
	jal	ra, create_float5x3array.2955	! line 1976
	lw	ra, 0(sp)	! line 1976
	addi	sp, sp, 24	! line 1976
	sw	t0, -20(sp)	! line 1977
	mv	tmp, ra	! line 1977
	subi	sp, sp, 24	! line 1977
	sw	ra, 0(sp)	! line 1977
	jal	ra, create_float5x3array.2955	! line 1977
	lw	ra, 0(sp)	! line 1977
	addi	sp, sp, 24	! line 1977
	li	t1, 1	! line 1978
	mv	zero, t1	! line 1978
	sw	t0, -24(sp)	! line 1978
	mv	tmp, ra	! line 1978
	mv	t0, t1	! line 1978
	mv	t1, zero	! line 1978
	subi	sp, sp, 32	! line 1978
	sw	ra, 0(sp)	! line 1978
	jal	ra, min_caml_create_array	! line 1978
	lw	ra, 0(sp)	! line 1978
	addi	sp, sp, 32	! line 1978
	sw	t0, -28(sp)	! line 1979
	mv	tmp, ra	! line 1979
	subi	sp, sp, 32	! line 1979
	sw	ra, 0(sp)	! line 1979
	jal	ra, create_float5x3array.2955	! line 1979
	lw	ra, 0(sp)	! line 1979
	addi	sp, sp, 32	! line 1979
	mv	t1, hp	! line 1980
	addi	hp, hp, 32	! line 1980
	sw	t0, 28(t1)	! line 1980
	lw	t0, -28(sp)	! line 1980
	sw	t0, 24(t1)	! line 1980
	lw	t0, -24(sp)	! line 1980
	sw	t0, 20(t1)	! line 1980
	lw	t0, -20(sp)	! line 1980
	sw	t0, 16(t1)	! line 1980
	lw	t0, -16(sp)	! line 1980
	sw	t0, 12(t1)	! line 1980
	lw	t0, -12(sp)	! line 1980
	sw	t0, 8(t1)	! line 1980
	lw	t0, -8(sp)	! line 1980
	sw	t0, 4(t1)	! line 1980
	lw	t0, -4(sp)	! line 1980
	sw	t0, 0(t1)	! line 1980
	mv	t0, t1	! line 1980
	ret
init_line_elements.2959:
	blt	t1, zero, bge_else.10241	! line 1985-1989
	sw	t0, -4(sp)	! line 1986
	sw	t1, -8(sp)	! line 1986
	mv	tmp, ra	! line 1986
	subi	sp, sp, 16	! line 1986
	sw	ra, 0(sp)	! line 1986
	jal	ra, create_pixel.2957	! line 1986
	lw	ra, 0(sp)	! line 1986
	addi	sp, sp, 16	! line 1986
	lw	t1, -8(sp)	! line 1986
	slli	t2, t1, 2	! line 1986
	lw	t3, -4(sp)	! line 1986
	add	t2, t3, t2	! line 1986
	sw	t0, 0(t2)	! line 1986
	subi	t1, t1, 1	! line 1987
	mv	zero, t3	! line 1987
	mv	zero, t1	! line 1987
	mv	t0, t3	! line 1987
	jal	%zero, 	init_line_elements.2959	! line 1987
bge_else.10241:
	ret
create_pixelline.2962:
	lw	t0, 4(t6)	! line 0
	lw	t1, 0(t0)	! line 1994
	sw	t0, -4(sp)	! line 1994
	sw	t1, -8(sp)	! line 1994
	mv	tmp, ra	! line 1994
	subi	sp, sp, 16	! line 1994
	sw	ra, 0(sp)	! line 1994
	jal	ra, create_pixel.2957	! line 1994
	lw	ra, 0(sp)	! line 1994
	addi	sp, sp, 16	! line 1994
	mv	t1, t0	! line 1994
	lw	t0, -8(sp)	! line 1994
	mv	zero, t0	! line 1994
	mv	zero, t1	! line 1994
	mv	tmp, ra	! line 1994
	subi	sp, sp, 16	! line 1994
	sw	ra, 0(sp)	! line 1994
	jal	ra, min_caml_create_array	! line 1994
	lw	ra, 0(sp)	! line 1994
	addi	sp, sp, 16	! line 1994
	lw	t1, -4(sp)	! line 1995
	lw	t1, 0(t1)	! line 1995
	subi	t1, t1, 2	! line 1995
	mv	zero, t0	! line 1995
	mv	zero, t1	! line 1995
	jal	%zero, 	init_line_elements.2959	! line 1995
tan.2964:
	lw	t0, 8(t6)	! line 0
	lw	t1, 4(t6)	! line 0
	mv	zero, f0	! line 2003
	sw	t1, -4(sp)	! line 2003
	fsw	f0, -8(sp)	! line 2003
	mv	t6, t0	! line 2003
	subi	sp, sp, 16	! line 2003
	sw	ra, 0(sp)	! line 2003
	lw	tmp, 0(t6)	! line 2003
	jalr	ra, tmp, 0	! line 2003
	lw	ra, 0(sp)	! line 2003
	addi	sp, sp, 16	! line 2003
	lw	t0, -8(sp)	! line 2003
	mv	zero, t0	! line 2003
	lw	t6, -4(sp)	! line 2003
	fsw	f0, -12(sp)	! line 2003
	fmv	f0, t0	! line 2003
	subi	sp, sp, 16	! line 2003
	sw	ra, 0(sp)	! line 2003
	lw	tmp, 0(t6)	! line 2003
	jalr	ra, tmp, 0	! line 2003
	lw	ra, 0(sp)	! line 2003
	addi	sp, sp, 16	! line 2003
	finv	f0, f0	! line 2003
	flw	f1, -12(sp)	! line 2003
	fmul	f0, f1, f0	! line 2003
	ret
adjust_position.2966:
	lw	t0, 4(t6)	! line 0
	fmul	f0, f0, f0	! line 2008
	la	tmp, l.7213
	flw	f2, 0(tmp)	! line 2008
	fadd	f0, f0, f2	! line 2008
	fsqrt	f0, f0	! line 2008
	la	tmp, l.6146
	flw	f2, 0(tmp)	! line 2009
	finv	f3, f0	! line 2009
	fmul	f2, f2, f3	! line 2009
	mv	zero, f2	! line 2010
	fsw	f0, -4(sp)	! line 2010
	sw	t0, -8(sp)	! line 2010
	fsw	f1, -12(sp)	! line 2010
	mv	tmp, ra	! line 2010
	fmv	f0, f2	! line 2010
	subi	sp, sp, 16	! line 2010
	sw	ra, 0(sp)	! line 2010
	jal	ra, atan.2534	! line 2010
	lw	ra, 0(sp)	! line 2010
	addi	sp, sp, 16	! line 2010
	flw	f1, -12(sp)	! line 2011
	fmul	f0, f1, f0	! line 2011
	mv	zero, f0	! line 2011
	lw	t6, -8(sp)	! line 2011
	subi	sp, sp, 16	! line 2011
	sw	ra, 0(sp)	! line 2011
	lw	tmp, 0(t6)	! line 2011
	jalr	ra, tmp, 0	! line 2011
	lw	ra, 0(sp)	! line 2011
	addi	sp, sp, 16	! line 2011
	flw	f1, -4(sp)	! line 2012
	fmul	f0, f0, f1	! line 2012
	ret
calc_dirvec.2969:
	lw	t3, 8(t6)	! line 0
	lw	t4, 4(t6)	! line 0
	li	t5, 5	! line 2017
	blt	t0, t5, bge_else.10242	! line 2017-2033
	fsqr	f2, f0	! line 2018
	fsqr	f3, f1	! line 2018
	fadd	f2, f2, f3	! line 2018
	la	tmp, l.6146
	flw	f3, 0(tmp)	! line 2018
	fadd	f2, f2, f3	! line 2018
	fsqrt	f2, f2	! line 2018
	finv	f3, f2	! line 2019
	fmul	f0, f0, f3	! line 2019
	finv	f3, f2	! line 2020
	fmul	f1, f1, f3	! line 2020
	la	tmp, l.6146
	flw	f3, 0(tmp)	! line 2021
	finv	f2, f2	! line 2021
	fmul	f2, f3, f2	! line 2021
	slli	t0, t1, 2	! line 2024
	add	t0, t3, t0	! line 2024
	lw	t0, 0(t0)	! line 2024
	slli	t1, t2, 2	! line 2025
	add	t1, t0, t1	! line 2025
	lw	t1, 0(t1)	! line 2025
	mv	zero, t1	! line 2025
	sw	t0, -4(sp)	! line 2025
	sw	t2, -8(sp)	! line 2025
	fsw	f2, -12(sp)	! line 2025
	fsw	f1, -16(sp)	! line 2025
	fsw	f0, -20(sp)	! line 2025
	mv	tmp, ra	! line 2025
	mv	t0, t1	! line 2025
	subi	sp, sp, 24	! line 2025
	sw	ra, 0(sp)	! line 2025
	jal	ra, d_vec.2645	! line 2025
	lw	ra, 0(sp)	! line 2025
	addi	sp, sp, 24	! line 2025
	mv	zero, t0	! line 2025
	flw	f0, -20(sp)	! line 2025
	mv	zero, f0	! line 2025
	flw	f1, -16(sp)	! line 2025
	mv	zero, f1	! line 2025
	flw	f2, -12(sp)	! line 2025
	mv	zero, f2	! line 2025
	mv	tmp, ra	! line 2025
	subi	sp, sp, 24	! line 2025
	sw	ra, 0(sp)	! line 2025
	jal	ra, vecset.2546	! line 2025
	lw	ra, 0(sp)	! line 2025
	addi	sp, sp, 24	! line 2025
	lw	t0, -8(sp)	! line 2026
	addi	t1, t0, 40	! line 2026
	slli	t1, t1, 2	! line 2026
	lw	t2, -4(sp)	! line 2026
	add	t1, t2, t1	! line 2026
	lw	t1, 0(t1)	! line 2026
	mv	zero, t1	! line 2026
	mv	tmp, ra	! line 2026
	mv	t0, t1	! line 2026
	subi	sp, sp, 24	! line 2026
	sw	ra, 0(sp)	! line 2026
	jal	ra, d_vec.2645	! line 2026
	lw	ra, 0(sp)	! line 2026
	addi	sp, sp, 24	! line 2026
	flw	f0, -16(sp)	! line 2026
	fneg	f2, f0	! line 2026
	mv	zero, t0	! line 2026
	lw	t1, -20(sp)	! line 2026
	mv	zero, t1	! line 2026
	flw	f1, -12(sp)	! line 2026
	mv	zero, f1	! line 2026
	mv	zero, f2	! line 2026
	mv	tmp, ra	! line 2026
	fmv	f0, t1	! line 2026
	subi	sp, sp, 24	! line 2026
	sw	ra, 0(sp)	! line 2026
	jal	ra, vecset.2546	! line 2026
	lw	ra, 0(sp)	! line 2026
	addi	sp, sp, 24	! line 2026
	lw	t0, -8(sp)	! line 2027
	addi	t1, t0, 80	! line 2027
	slli	t1, t1, 2	! line 2027
	lw	t2, -4(sp)	! line 2027
	add	t1, t2, t1	! line 2027
	lw	t1, 0(t1)	! line 2027
	mv	zero, t1	! line 2027
	mv	tmp, ra	! line 2027
	mv	t0, t1	! line 2027
	subi	sp, sp, 24	! line 2027
	sw	ra, 0(sp)	! line 2027
	jal	ra, d_vec.2645	! line 2027
	lw	ra, 0(sp)	! line 2027
	addi	sp, sp, 24	! line 2027
	flw	f0, -20(sp)	! line 2027
	fneg	f1, f0	! line 2027
	flw	f2, -16(sp)	! line 2027
	fneg	f3, f2	! line 2027
	mv	zero, t0	! line 2027
	lw	t1, -12(sp)	! line 2027
	mv	zero, t1	! line 2027
	mv	zero, f1	! line 2027
	mv	zero, f3	! line 2027
	mv	tmp, ra	! line 2027
	fmv	f2, f3	! line 2027
	fmv	f0, t1	! line 2027
	subi	sp, sp, 24	! line 2027
	sw	ra, 0(sp)	! line 2027
	jal	ra, vecset.2546	! line 2027
	lw	ra, 0(sp)	! line 2027
	addi	sp, sp, 24	! line 2027
	lw	t0, -8(sp)	! line 2028
	addi	t1, t0, 1	! line 2028
	slli	t1, t1, 2	! line 2028
	lw	t2, -4(sp)	! line 2028
	add	t1, t2, t1	! line 2028
	lw	t1, 0(t1)	! line 2028
	mv	zero, t1	! line 2028
	mv	tmp, ra	! line 2028
	mv	t0, t1	! line 2028
	subi	sp, sp, 24	! line 2028
	sw	ra, 0(sp)	! line 2028
	jal	ra, d_vec.2645	! line 2028
	lw	ra, 0(sp)	! line 2028
	addi	sp, sp, 24	! line 2028
	flw	f0, -20(sp)	! line 2028
	fneg	f1, f0	! line 2028
	flw	f2, -16(sp)	! line 2028
	fneg	f3, f2	! line 2028
	flw	f4, -12(sp)	! line 2028
	fneg	f5, f4	! line 2028
	mv	zero, t0	! line 2028
	mv	zero, f1	! line 2028
	mv	zero, f3	! line 2028
	mv	zero, f5	! line 2028
	mv	tmp, ra	! line 2028
	fmv	f2, f5	! line 2028
	fmv	f0, f1	! line 2028
	fmv	f1, f3	! line 2028
	subi	sp, sp, 24	! line 2028
	sw	ra, 0(sp)	! line 2028
	jal	ra, vecset.2546	! line 2028
	lw	ra, 0(sp)	! line 2028
	addi	sp, sp, 24	! line 2028
	lw	t0, -8(sp)	! line 2029
	addi	t1, t0, 41	! line 2029
	slli	t1, t1, 2	! line 2029
	lw	t2, -4(sp)	! line 2029
	add	t1, t2, t1	! line 2029
	lw	t1, 0(t1)	! line 2029
	mv	zero, t1	! line 2029
	mv	tmp, ra	! line 2029
	mv	t0, t1	! line 2029
	subi	sp, sp, 24	! line 2029
	sw	ra, 0(sp)	! line 2029
	jal	ra, d_vec.2645	! line 2029
	lw	ra, 0(sp)	! line 2029
	addi	sp, sp, 24	! line 2029
	flw	f0, -20(sp)	! line 2029
	fneg	f1, f0	! line 2029
	flw	f2, -12(sp)	! line 2029
	fneg	f3, f2	! line 2029
	mv	zero, t0	! line 2029
	mv	zero, f1	! line 2029
	mv	zero, f3	! line 2029
	lw	t1, -16(sp)	! line 2029
	mv	zero, t1	! line 2029
	mv	tmp, ra	! line 2029
	fmv	f2, t1	! line 2029
	fmv	f0, f1	! line 2029
	fmv	f1, f3	! line 2029
	subi	sp, sp, 24	! line 2029
	sw	ra, 0(sp)	! line 2029
	jal	ra, vecset.2546	! line 2029
	lw	ra, 0(sp)	! line 2029
	addi	sp, sp, 24	! line 2029
	lw	t0, -8(sp)	! line 2030
	addi	t0, t0, 81	! line 2030
	slli	t0, t0, 2	! line 2030
	lw	t1, -4(sp)	! line 2030
	add	t0, t1, t0	! line 2030
	lw	t0, 0(t0)	! line 2030
	mv	zero, t0	! line 2030
	mv	tmp, ra	! line 2030
	subi	sp, sp, 24	! line 2030
	sw	ra, 0(sp)	! line 2030
	jal	ra, d_vec.2645	! line 2030
	lw	ra, 0(sp)	! line 2030
	addi	sp, sp, 24	! line 2030
	flw	f0, -12(sp)	! line 2030
	fneg	f0, f0	! line 2030
	mv	zero, t0	! line 2030
	mv	zero, f0	! line 2030
	flw	f1, -20(sp)	! line 2030
	mv	zero, f1	! line 2030
	flw	f2, -16(sp)	! line 2030
	mv	zero, f2	! line 2030
	jal	%zero, 	vecset.2546	! line 2030
bge_else.10242:
	mv	zero, f1	! line 2032
	mv	zero, f2	! line 2032
	sw	t6, -24(sp)	! line 2032
	sw	t2, -8(sp)	! line 2032
	sw	t1, -28(sp)	! line 2032
	fsw	f2, -32(sp)	! line 2032
	sw	t4, -36(sp)	! line 2032
	fsw	f3, -40(sp)	! line 2032
	sw	t0, -44(sp)	! line 2032
	mv	t6, t4	! line 2032
	fmv	f0, f1	! line 2032
	fmv	f1, f2	! line 2032
	subi	sp, sp, 48	! line 2032
	sw	ra, 0(sp)	! line 2032
	lw	tmp, 0(t6)	! line 2032
	jalr	ra, tmp, 0	! line 2032
	lw	ra, 0(sp)	! line 2032
	addi	sp, sp, 48	! line 2032
	lw	t0, -44(sp)	! line 2033
	addi	t0, t0, 1	! line 2033
	mv	zero, f0	! line 2033
	flw	f1, -40(sp)	! line 2033
	mv	zero, f1	! line 2033
	lw	t6, -36(sp)	! line 2033
	fsw	f0, -48(sp)	! line 2033
	sw	t0, -52(sp)	! line 2033
	subi	sp, sp, 56	! line 2033
	sw	ra, 0(sp)	! line 2033
	lw	tmp, 0(t6)	! line 2033
	jalr	ra, tmp, 0	! line 2033
	lw	ra, 0(sp)	! line 2033
	addi	sp, sp, 56	! line 2033
	fmv	f1, f0	! line 2033	
	lw	t0, -52(sp)	! line 2033
	mv	zero, t0	! line 2033
	flw	f0, -48(sp)	! line 2033
	mv	zero, f0	! line 2033
	mv	zero, f1	! line 2033
	flw	f2, -32(sp)	! line 2033
	mv	zero, f2	! line 2033
	flw	f3, -40(sp)	! line 2033
	mv	zero, f3	! line 2033
	lw	t1, -28(sp)	! line 2033
	mv	zero, t1	! line 2033
	lw	t2, -8(sp)	! line 2033
	mv	zero, t2	! line 2033
	lw	t6, -24(sp)	! line 2033
	lw	tmp, 0(t6)	! line 2033
	jalr	%zero, tmp, 0	! line 2033
calc_dirvecs.2977:
	lw	t3, 4(t6)	! line 0
	blt	t0, zero, bge_else.10243	! line 2038-2047
	itof	f1, t0	! line 2040
	la	tmp, l.7628
	flw	f2, 0(tmp)	! line 2040
	fmul	f1, f1, f2	! line 2040
	la	tmp, l.7629
	flw	f2, 0(tmp)	! line 2040
	fsub	f2, f1, f2	! line 2040
	la	tmp, l.6163
	flw	f1, 0(tmp)	! line 2041
	mv	zero, f1	! line 2041
	mv	zero, f1	! line 2041
	mv	zero, f2	! line 2041
	mv	zero, f0	! line 2041
	mv	zero, t1	! line 2041
	mv	zero, t2	! line 2041
	sw	t6, -4(sp)	! line 2041
	sw	t3, -8(sp)	! line 2041
	sw	t1, -12(sp)	! line 2041
	fsw	f0, -16(sp)	! line 2041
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
	la	tmp, l.7628
	flw	f1, 0(tmp)	! line 2043
	fmul	f0, f0, f1	! line 2043
	la	tmp, l.7213
	flw	f1, 0(tmp)	! line 2043
	fadd	f2, f0, f1	! line 2043
	la	tmp, l.6163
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
	lw	t6, -8(sp)	! line 2044
	mv	t1, t3	! line 2044
	mv	t0, zero	! line 2044
	fmv	f1, f0	! line 2044
	subi	sp, sp, 32	! line 2044
	sw	ra, 0(sp)	! line 2044
	lw	tmp, 0(t6)	! line 2044
	jalr	ra, tmp, 0	! line 2044
	lw	ra, 0(sp)	! line 2044
	addi	sp, sp, 32	! line 2044
	li	t1, 1	! line 2046
	lw	t0, -24(sp)	! line 2046
	subi	t0, t0, 1	! line 2046
	lw	t2, -12(sp)	! line 2046
	mv	zero, t2	! line 2046
	mv	zero, t1	! line 2046
	sw	t0, -28(sp)	! line 2046
	mv	tmp, ra	! line 2046
	mv	t0, t2	! line 2046
	subi	sp, sp, 32	! line 2046
	sw	ra, 0(sp)	! line 2046
	jal	ra, add_mod5.2543	! line 2046
	lw	ra, 0(sp)	! line 2046
	addi	sp, sp, 32	! line 2046
	mv	t1, t0	! line 2046
	lw	t0, -28(sp)	! line 2046
	mv	zero, t0	! line 2046
	flw	f0, -16(sp)	! line 2046
	mv	zero, f0	! line 2046
	mv	zero, t1	! line 2046
	lw	t2, -20(sp)	! line 2046
	mv	zero, t2	! line 2046
	lw	t6, -4(sp)	! line 2046
	lw	tmp, 0(t6)	! line 2046
	jalr	%zero, tmp, 0	! line 2046
bge_else.10243:
	ret
calc_dirvec_rows.2982:
	lw	t3, 4(t6)	! line 0
	blt	t0, zero, bge_else.10245	! line 2052-2056
	itof	f0, t0	! line 2053
	la	tmp, l.7628
	flw	f1, 0(tmp)	! line 2053
	fmul	f0, f0, f1	! line 2053
	la	tmp, l.7629
	flw	f1, 0(tmp)	! line 2053
	fsub	f0, f0, f1	! line 2053
	li	t4, 4	! line 2054
	mv	zero, t4	! line 2054
	mv	zero, f0	! line 2054
	mv	zero, t1	! line 2054
	mv	zero, t2	! line 2054
	sw	t6, -4(sp)	! line 2054
	sw	t2, -8(sp)	! line 2054
	sw	t1, -12(sp)	! line 2054
	sw	t0, -16(sp)	! line 2054
	mv	t0, t4	! line 2054
	mv	t6, t3	! line 2054
	subi	sp, sp, 24	! line 2054
	sw	ra, 0(sp)	! line 2054
	lw	tmp, 0(t6)	! line 2054
	jalr	ra, tmp, 0	! line 2054
	lw	ra, 0(sp)	! line 2054
	addi	sp, sp, 24	! line 2054
	lw	t0, -16(sp)	! line 2055
	subi	t0, t0, 1	! line 2055
	li	t1, 2	! line 2055
	lw	t2, -12(sp)	! line 2055
	mv	zero, t2	! line 2055
	mv	zero, t1	! line 2055
	sw	t0, -20(sp)	! line 2055
	mv	tmp, ra	! line 2055
	mv	t0, t2	! line 2055
	subi	sp, sp, 24	! line 2055
	sw	ra, 0(sp)	! line 2055
	jal	ra, add_mod5.2543	! line 2055
	lw	ra, 0(sp)	! line 2055
	addi	sp, sp, 24	! line 2055
	mv	t1, t0	! line 2055
	lw	t0, -8(sp)	! line 2055
	addi	t2, t0, 4	! line 2055
	lw	t0, -20(sp)	! line 2055
	mv	zero, t0	! line 2055
	mv	zero, t1	! line 2055
	mv	zero, t2	! line 2055
	lw	t6, -4(sp)	! line 2055
	lw	tmp, 0(t6)	! line 2055
	jalr	%zero, tmp, 0	! line 2055
bge_else.10245:
	ret
create_dirvec.2986:
	lw	t0, 4(t6)	! line 0
	li	t1, 3	! line 2063
	la	tmp, l.6163
	flw	f0, 0(tmp)	! line 2063
	mv	zero, t1	! line 2063
	mv	zero, f0	! line 2063
	sw	t0, -4(sp)	! line 2063
	mv	tmp, ra	! line 2063
	mv	t0, t1	! line 2063
	subi	sp, sp, 8	! line 2063
	sw	ra, 0(sp)	! line 2063
	jal	ra, min_caml_create_float_array	! line 2063
	lw	ra, 0(sp)	! line 2063
	addi	sp, sp, 8	! line 2063
	mv	t1, t0	! line 2063
	lw	t0, -4(sp)	! line 2064
	lw	t0, 0(t0)	! line 2064
	mv	zero, t0	! line 2064
	mv	zero, t1	! line 2064
	sw	t1, -8(sp)	! line 2064
	mv	tmp, ra	! line 2064
	subi	sp, sp, 16	! line 2064
	sw	ra, 0(sp)	! line 2064
	jal	ra, min_caml_create_array	! line 2064
	lw	ra, 0(sp)	! line 2064
	addi	sp, sp, 16	! line 2064
	mv	t1, hp	! line 2065
	addi	hp, hp, 8	! line 2065
	sw	t0, 4(t1)	! line 2065
	lw	t0, -8(sp)	! line 2065
	sw	t0, 0(t1)	! line 2065
	mv	t0, t1	! line 2065
	ret
create_dirvec_elements.2988:
	lw	t2, 4(t6)	! line 0
	blt	t1, zero, bge_else.10247	! line 2069-2072
	sw	t6, -4(sp)	! line 2070
	sw	t0, -8(sp)	! line 2070
	sw	t1, -12(sp)	! line 2070
	mv	t6, t2	! line 2070
	subi	sp, sp, 16	! line 2070
	sw	ra, 0(sp)	! line 2070
	lw	tmp, 0(t6)	! line 2070
	jalr	ra, tmp, 0	! line 2070
	lw	ra, 0(sp)	! line 2070
	addi	sp, sp, 16	! line 2070
	lw	t1, -12(sp)	! line 2070
	slli	t2, t1, 2	! line 2070
	lw	t3, -8(sp)	! line 2070
	add	t2, t3, t2	! line 2070
	sw	t0, 0(t2)	! line 2070
	subi	t1, t1, 1	! line 2071
	mv	zero, t3	! line 2071
	mv	zero, t1	! line 2071
	lw	t6, -4(sp)	! line 2071
	mv	t0, t3	! line 2071
	lw	tmp, 0(t6)	! line 2071
	jalr	%zero, tmp, 0	! line 2071
bge_else.10247:
	ret
create_dirvecs.2991:
	lw	t1, 12(t6)	! line 0
	lw	t2, 8(t6)	! line 0
	lw	t3, 4(t6)	! line 0
	blt	t0, zero, bge_else.10249	! line 2076-2080
	li	t4, 120	! line 2077
	sw	t6, -4(sp)	! line 2077
	sw	t2, -8(sp)	! line 2077
	sw	t1, -12(sp)	! line 2077
	sw	t0, -16(sp)	! line 2077
	sw	t4, -20(sp)	! line 2077
	mv	t6, t3	! line 2077
	subi	sp, sp, 24	! line 2077
	sw	ra, 0(sp)	! line 2077
	lw	tmp, 0(t6)	! line 2077
	jalr	ra, tmp, 0	! line 2077
	lw	ra, 0(sp)	! line 2077
	addi	sp, sp, 24	! line 2077
	mv	t1, t0	! line 2077
	lw	t0, -20(sp)	! line 2077
	mv	zero, t0	! line 2077
	mv	zero, t1	! line 2077
	mv	tmp, ra	! line 2077
	subi	sp, sp, 24	! line 2077
	sw	ra, 0(sp)	! line 2077
	jal	ra, min_caml_create_array	! line 2077
	lw	ra, 0(sp)	! line 2077
	addi	sp, sp, 24	! line 2077
	lw	t1, -16(sp)	! line 2077
	slli	t2, t1, 2	! line 2077
	lw	t3, -12(sp)	! line 2077
	add	t2, t3, t2	! line 2077
	sw	t0, 0(t2)	! line 2077
	slli	t0, t1, 2	! line 2078
	add	t0, t3, t0	! line 2078
	lw	t0, 0(t0)	! line 2078
	li	t2, 118	! line 2078
	mv	zero, t0	! line 2078
	mv	zero, t2	! line 2078
	lw	t6, -8(sp)	! line 2078
	mv	t1, t2	! line 2078
	subi	sp, sp, 24	! line 2078
	sw	ra, 0(sp)	! line 2078
	lw	tmp, 0(t6)	! line 2078
	jalr	ra, tmp, 0	! line 2078
	lw	ra, 0(sp)	! line 2078
	addi	sp, sp, 24	! line 2078
	lw	t0, -16(sp)	! line 2079
	subi	t0, t0, 1	! line 2079
	mv	zero, t0	! line 2079
	lw	t6, -4(sp)	! line 2079
	lw	tmp, 0(t6)	! line 2079
	jalr	%zero, tmp, 0	! line 2079
bge_else.10249:
	ret
init_dirvec_constants.2993:
	lw	t2, 4(t6)	! line 0
	blt	t1, zero, bge_else.10251	! line 2086-2089
	slli	t3, t1, 2	! line 2087
	add	t3, t0, t3	! line 2087
	lw	t3, 0(t3)	! line 2087
	mv	zero, t3	! line 2087
	sw	t6, -4(sp)	! line 2087
	sw	t0, -8(sp)	! line 2087
	sw	t1, -12(sp)	! line 2087
	mv	t0, t3	! line 2087
	mv	t6, t2	! line 2087
	subi	sp, sp, 16	! line 2087
	sw	ra, 0(sp)	! line 2087
	lw	tmp, 0(t6)	! line 2087
	jalr	ra, tmp, 0	! line 2087
	lw	ra, 0(sp)	! line 2087
	addi	sp, sp, 16	! line 2087
	lw	t0, -12(sp)	! line 2088
	subi	t1, t0, 1	! line 2088
	lw	t0, -8(sp)	! line 2088
	mv	zero, t0	! line 2088
	mv	zero, t1	! line 2088
	lw	t6, -4(sp)	! line 2088
	lw	tmp, 0(t6)	! line 2088
	jalr	%zero, tmp, 0	! line 2088
bge_else.10251:
	ret
init_vecset_constants.2996:
	lw	t1, 8(t6)	! line 0
	lw	t2, 4(t6)	! line 0
	blt	t0, zero, bge_else.10253	! line 2093-2096
	slli	t3, t0, 2	! line 2094
	add	t2, t2, t3	! line 2094
	lw	t2, 0(t2)	! line 2094
	li	t3, 119	! line 2094
	mv	zero, t2	! line 2094
	mv	zero, t3	! line 2094
	sw	t6, -4(sp)	! line 2094
	sw	t0, -8(sp)	! line 2094
	mv	t0, t2	! line 2094
	mv	t6, t1	! line 2094
	mv	t1, t3	! line 2094
	subi	sp, sp, 16	! line 2094
	sw	ra, 0(sp)	! line 2094
	lw	tmp, 0(t6)	! line 2094
	jalr	ra, tmp, 0	! line 2094
	lw	ra, 0(sp)	! line 2094
	addi	sp, sp, 16	! line 2094
	lw	t0, -8(sp)	! line 2095
	subi	t0, t0, 1	! line 2095
	mv	zero, t0	! line 2095
	lw	t6, -4(sp)	! line 2095
	lw	tmp, 0(t6)	! line 2095
	jalr	%zero, tmp, 0	! line 2095
bge_else.10253:
	ret
init_dirvecs.2998:
	lw	t0, 12(t6)	! line 0
	lw	t1, 8(t6)	! line 0
	lw	t2, 4(t6)	! line 0
	li	t3, 4	! line 2100
	mv	zero, t3	! line 2100
	sw	t0, -4(sp)	! line 2100
	sw	t2, -8(sp)	! line 2100
	mv	t0, t3	! line 2100
	mv	t6, t1	! line 2100
	subi	sp, sp, 16	! line 2100
	sw	ra, 0(sp)	! line 2100
	lw	tmp, 0(t6)	! line 2100
	jalr	ra, tmp, 0	! line 2100
	lw	ra, 0(sp)	! line 2100
	addi	sp, sp, 16	! line 2100
	li	t0, 9	! line 2101
	mv	zero, t0	! line 2101
	lw	t6, -8(sp)	! line 2101
	mv	t2, zero	! line 2101
	mv	t1, zero	! line 2101
	subi	sp, sp, 16	! line 2101
	sw	ra, 0(sp)	! line 2101
	lw	tmp, 0(t6)	! line 2101
	jalr	ra, tmp, 0	! line 2101
	lw	ra, 0(sp)	! line 2101
	addi	sp, sp, 16	! line 2101
	li	t0, 4	! line 2102
	mv	zero, t0	! line 2102
	lw	t6, -4(sp)	! line 2102
	lw	tmp, 0(t6)	! line 2102
	jalr	%zero, tmp, 0	! line 2102
add_reflection.3000:
	lw	t2, 12(t6)	! line 0
	lw	t3, 8(t6)	! line 0
	lw	t6, 4(t6)	! line 0
	sw	t3, -4(sp)	! line 2109
	sw	t0, -8(sp)	! line 2109
	sw	t1, -12(sp)	! line 2109
	fsw	f0, -16(sp)	! line 2109
	sw	t2, -20(sp)	! line 2109
	fsw	f3, -24(sp)	! line 2109
	fsw	f2, -28(sp)	! line 2109
	fsw	f1, -32(sp)	! line 2109
	subi	sp, sp, 40	! line 2109
	sw	ra, 0(sp)	! line 2109
	lw	tmp, 0(t6)	! line 2109
	jalr	ra, tmp, 0	! line 2109
	lw	ra, 0(sp)	! line 2109
	addi	sp, sp, 40	! line 2109
	mv	zero, t0	! line 2110
	sw	t0, -36(sp)	! line 2110
	mv	tmp, ra	! line 2110
	subi	sp, sp, 40	! line 2110
	sw	ra, 0(sp)	! line 2110
	jal	ra, d_vec.2645	! line 2110
	lw	ra, 0(sp)	! line 2110
	addi	sp, sp, 40	! line 2110
	mv	zero, t0	! line 2110
	flw	f0, -32(sp)	! line 2110
	mv	zero, f0	! line 2110
	flw	f1, -28(sp)	! line 2110
	mv	zero, f1	! line 2110
	flw	f2, -24(sp)	! line 2110
	mv	zero, f2	! line 2110
	mv	tmp, ra	! line 2110
	subi	sp, sp, 40	! line 2110
	sw	ra, 0(sp)	! line 2110
	jal	ra, vecset.2546	! line 2110
	lw	ra, 0(sp)	! line 2110
	addi	sp, sp, 40	! line 2110
	lw	t0, -36(sp)	! line 2111
	mv	zero, t0	! line 2111
	lw	t6, -20(sp)	! line 2111
	subi	sp, sp, 40	! line 2111
	sw	ra, 0(sp)	! line 2111
	lw	tmp, 0(t6)	! line 2111
	jalr	ra, tmp, 0	! line 2111
	lw	ra, 0(sp)	! line 2111
	addi	sp, sp, 40	! line 2111
	mv	t0, hp	! line 2113
	addi	hp, hp, 16	! line 2113
	flw	f0, -16(sp)	! line 2113
	fsw	f0, 8(t0)	! line 2113
	lw	t1, -36(sp)	! line 2113
	sw	t1, 4(t0)	! line 2113
	lw	t1, -12(sp)	! line 2113
	sw	t1, 0(t0)	! line 2113
	lw	t1, -8(sp)	! line 2113
	slli	t1, t1, 2	! line 2113
	lw	t2, -4(sp)	! line 2113
	add	t1, t2, t1	! line 2113
	sw	t0, 0(t1)	! line 2113
	ret
setup_rect_reflection.3007:
	lw	t2, 12(t6)	! line 0
	lw	t3, 8(t6)	! line 0
	lw	t4, 4(t6)	! line 0
	slli	t0, t0, 2	! line 2118
	lw	t5, 0(t2)	! line 2119
	la	tmp, l.6146
	flw	f0, 0(tmp)	! line 2120
	mv	zero, t1	! line 2120
	sw	t2, -4(sp)	! line 2120
	sw	t4, -8(sp)	! line 2120
	sw	t5, -12(sp)	! line 2120
	sw	t0, -16(sp)	! line 2120
	sw	t3, -20(sp)	! line 2120
	fsw	f0, -24(sp)	! line 2120
	mv	tmp, ra	! line 2120
	mv	t0, t1	! line 2120
	subi	sp, sp, 32	! line 2120
	sw	ra, 0(sp)	! line 2120
	jal	ra, o_diffuse.2608	! line 2120
	lw	ra, 0(sp)	! line 2120
	addi	sp, sp, 32	! line 2120
	flw	f1, -24(sp)	! line 2120
	fsub	f0, f1, f0	! line 2120
	lw	t0, -20(sp)	! line 2121
	flw	f1, 0(t0)	! line 2121
	fneg	f1, f1	! line 2121
	flw	f2, 4(t0)	! line 2122
	fneg	f2, f2	! line 2122
	flw	f3, 8(t0)	! line 2123
	fneg	f3, f3	! line 2123
	lw	t1, -16(sp)	! line 2124
	addi	t2, t1, 1	! line 2124
	flw	f4, 0(t0)	! line 2124
	lw	t3, -12(sp)	! line 2124
	mv	zero, t3	! line 2124
	mv	zero, t2	! line 2124
	mv	zero, f0	! line 2124
	mv	zero, f4	! line 2124
	mv	zero, f2	! line 2124
	mv	zero, f3	! line 2124
	lw	t6, -8(sp)	! line 2124
	fsw	f2, -28(sp)	! line 2124
	fsw	f3, -32(sp)	! line 2124
	fsw	f1, -36(sp)	! line 2124
	fsw	f0, -40(sp)	! line 2124
	mv	t1, t2	! line 2124
	mv	t0, t3	! line 2124
	fmv	f1, f4	! line 2124
	subi	sp, sp, 48	! line 2124
	sw	ra, 0(sp)	! line 2124
	lw	tmp, 0(t6)	! line 2124
	jalr	ra, tmp, 0	! line 2124
	lw	ra, 0(sp)	! line 2124
	addi	sp, sp, 48	! line 2124
	lw	t0, -12(sp)	! line 2125
	addi	t1, t0, 1	! line 2125
	lw	t2, -16(sp)	! line 2125
	addi	t3, t2, 2	! line 2125
	lw	t4, -20(sp)	! line 2125
	flw	f2, 4(t4)	! line 2125
	mv	zero, t1	! line 2125
	mv	zero, t3	! line 2125
	flw	f0, -40(sp)	! line 2125
	mv	zero, f0	! line 2125
	flw	f1, -36(sp)	! line 2125
	mv	zero, f1	! line 2125
	mv	zero, f2	! line 2125
	flw	f3, -32(sp)	! line 2125
	mv	zero, f3	! line 2125
	lw	t6, -8(sp)	! line 2125
	mv	t0, t1	! line 2125
	mv	t1, t3	! line 2125
	subi	sp, sp, 48	! line 2125
	sw	ra, 0(sp)	! line 2125
	lw	tmp, 0(t6)	! line 2125
	jalr	ra, tmp, 0	! line 2125
	lw	ra, 0(sp)	! line 2125
	addi	sp, sp, 48	! line 2125
	lw	t0, -12(sp)	! line 2126
	addi	t1, t0, 2	! line 2126
	lw	t2, -16(sp)	! line 2126
	addi	t2, t2, 3	! line 2126
	lw	t3, -20(sp)	! line 2126
	flw	f3, 8(t3)	! line 2126
	mv	zero, t1	! line 2126
	mv	zero, t2	! line 2126
	flw	f0, -40(sp)	! line 2126
	mv	zero, f0	! line 2126
	flw	f1, -36(sp)	! line 2126
	mv	zero, f1	! line 2126
	flw	f2, -28(sp)	! line 2126
	mv	zero, f2	! line 2126
	mv	zero, f3	! line 2126
	lw	t6, -8(sp)	! line 2126
	mv	t0, t1	! line 2126
	mv	t1, t2	! line 2126
	subi	sp, sp, 48	! line 2126
	sw	ra, 0(sp)	! line 2126
	lw	tmp, 0(t6)	! line 2126
	jalr	ra, tmp, 0	! line 2126
	lw	ra, 0(sp)	! line 2126
	addi	sp, sp, 48	! line 2126
	lw	t0, -12(sp)	! line 2127
	addi	t0, t0, 3	! line 2127
	lw	t1, -4(sp)	! line 2127
	sw	t0, 0(t1)	! line 2127
	ret
setup_surface_reflection.3010:
	lw	t2, 12(t6)	! line 0
	lw	t3, 8(t6)	! line 0
	lw	t4, 4(t6)	! line 0
	slli	t0, t0, 2	! line 2132
	addi	t0, t0, 1	! line 2132
	lw	t5, 0(t2)	! line 2133
	la	tmp, l.6146
	flw	f0, 0(tmp)	! line 2134
	mv	zero, t1	! line 2134
	sw	t2, -4(sp)	! line 2134
	sw	t4, -8(sp)	! line 2134
	sw	t0, -12(sp)	! line 2134
	sw	t5, -16(sp)	! line 2134
	sw	t3, -20(sp)	! line 2134
	sw	t1, -24(sp)	! line 2134
	fsw	f0, -28(sp)	! line 2134
	mv	tmp, ra	! line 2134
	mv	t0, t1	! line 2134
	subi	sp, sp, 32	! line 2134
	sw	ra, 0(sp)	! line 2134
	jal	ra, o_diffuse.2608	! line 2134
	lw	ra, 0(sp)	! line 2134
	addi	sp, sp, 32	! line 2134
	flw	f1, -28(sp)	! line 2134
	fsub	f0, f1, f0	! line 2134
	lw	t0, -24(sp)	! line 2135
	mv	zero, t0	! line 2135
	fsw	f0, -32(sp)	! line 2135
	mv	tmp, ra	! line 2135
	subi	sp, sp, 40	! line 2135
	sw	ra, 0(sp)	! line 2135
	jal	ra, o_param_abc.2600	! line 2135
	lw	ra, 0(sp)	! line 2135
	addi	sp, sp, 40	! line 2135
	mv	t1, t0	! line 2135
	lw	t0, -20(sp)	! line 2135
	mv	zero, t0	! line 2135
	mv	zero, t1	! line 2135
	mv	tmp, ra	! line 2135
	subi	sp, sp, 40	! line 2135
	sw	ra, 0(sp)	! line 2135
	jal	ra, veciprod.2562	! line 2135
	lw	ra, 0(sp)	! line 2135
	addi	sp, sp, 40	! line 2135
	la	tmp, l.6147
	flw	f1, 0(tmp)	! line 2138
	lw	t0, -24(sp)	! line 2138
	mv	zero, t0	! line 2138
	fsw	f0, -36(sp)	! line 2138
	fsw	f1, -40(sp)	! line 2138
	mv	tmp, ra	! line 2138
	subi	sp, sp, 48	! line 2138
	sw	ra, 0(sp)	! line 2138
	jal	ra, o_param_a.2594	! line 2138
	lw	ra, 0(sp)	! line 2138
	addi	sp, sp, 48	! line 2138
	flw	f1, -40(sp)	! line 2138
	fmul	f0, f1, f0	! line 2138
	flw	f1, -36(sp)	! line 2138
	fmul	f0, f0, f1	! line 2138
	lw	t0, -20(sp)	! line 2138
	flw	f2, 0(t0)	! line 2138
	fsub	f0, f0, f2	! line 2138
	la	tmp, l.6147
	flw	f2, 0(tmp)	! line 2139
	lw	t1, -24(sp)	! line 2139
	mv	zero, t1	! line 2139
	fsw	f0, -44(sp)	! line 2139
	fsw	f2, -48(sp)	! line 2139
	mv	tmp, ra	! line 2139
	mv	t0, t1	! line 2139
	subi	sp, sp, 56	! line 2139
	sw	ra, 0(sp)	! line 2139
	jal	ra, o_param_b.2596	! line 2139
	lw	ra, 0(sp)	! line 2139
	addi	sp, sp, 56	! line 2139
	flw	f1, -48(sp)	! line 2139
	fmul	f0, f1, f0	! line 2139
	flw	f1, -36(sp)	! line 2139
	fmul	f0, f0, f1	! line 2139
	lw	t0, -20(sp)	! line 2139
	flw	f2, 4(t0)	! line 2139
	fsub	f0, f0, f2	! line 2139
	la	tmp, l.6147
	flw	f2, 0(tmp)	! line 2140
	lw	t1, -24(sp)	! line 2140
	mv	zero, t1	! line 2140
	fsw	f0, -52(sp)	! line 2140
	fsw	f2, -56(sp)	! line 2140
	mv	tmp, ra	! line 2140
	mv	t0, t1	! line 2140
	subi	sp, sp, 64	! line 2140
	sw	ra, 0(sp)	! line 2140
	jal	ra, o_param_c.2598	! line 2140
	lw	ra, 0(sp)	! line 2140
	addi	sp, sp, 64	! line 2140
	flw	f1, -56(sp)	! line 2140
	fmul	f0, f1, f0	! line 2140
	flw	f1, -36(sp)	! line 2140
	fmul	f0, f0, f1	! line 2140
	lw	t0, -20(sp)	! line 2140
	flw	f1, 8(t0)	! line 2140
	fsub	f3, f0, f1	! line 2140
	lw	t0, -16(sp)	! line 2137-2140
	mv	zero, t0	! line 2137-2140
	lw	t1, -12(sp)	! line 2137-2140
	mv	zero, t1	! line 2137-2140
	flw	f0, -32(sp)	! line 2137-2140
	mv	zero, f0	! line 2137-2140
	flw	f1, -44(sp)	! line 2137-2140
	mv	zero, f1	! line 2137-2140
	flw	f2, -52(sp)	! line 2137-2140
	mv	zero, f2	! line 2137-2140
	mv	zero, f3	! line 2137-2140
	lw	t6, -8(sp)	! line 2137-2140
	subi	sp, sp, 64	! line 2137-2140
	sw	ra, 0(sp)	! line 2137-2140
	lw	tmp, 0(t6)	! line 2137-2140
	jalr	ra, tmp, 0	! line 2137-2140
	lw	ra, 0(sp)	! line 2137-2140
	addi	sp, sp, 64	! line 2137-2140
	lw	t0, -16(sp)	! line 2141
	addi	t0, t0, 1	! line 2141
	lw	t1, -4(sp)	! line 2141
	sw	t0, 0(t1)	! line 2141
	ret
setup_reflections.3013:
	lw	t1, 12(t6)	! line 0
	lw	t2, 8(t6)	! line 0
	lw	t3, 4(t6)	! line 0
	blt	t0, zero, bge_else.10258	! line 2147-2160
	slli	t4, t0, 2	! line 2148
	add	t3, t3, t4	! line 2148
	lw	t3, 0(t3)	! line 2148
	mv	zero, t3	! line 2149
	sw	t1, -4(sp)	! line 2149
	sw	t2, -8(sp)	! line 2149
	sw	t0, -12(sp)	! line 2149
	sw	t3, -16(sp)	! line 2149
	mv	tmp, ra	! line 2149
	mv	t0, t3	! line 2149
	subi	sp, sp, 24	! line 2149
	sw	ra, 0(sp)	! line 2149
	jal	ra, o_reflectiontype.2588	! line 2149
	lw	ra, 0(sp)	! line 2149
	addi	sp, sp, 24	! line 2149
	li	t1, 2	! line 2149
	bne	t0, t1, beq_else.10259	! line 2149-2159
	lw	t0, -16(sp)	! line 2150
	mv	zero, t0	! line 2150
	mv	tmp, ra	! line 2150
	subi	sp, sp, 24	! line 2150
	sw	ra, 0(sp)	! line 2150
	jal	ra, o_diffuse.2608	! line 2150
	lw	ra, 0(sp)	! line 2150
	addi	sp, sp, 24	! line 2150
	la	tmp, l.6146
	flw	f1, 0(tmp)	! line 2150
	fless	t0, f0, f1	! line 2150
	bne	t0, zero, beq_else.10260	! line 2150-2158
	ret
beq_else.10260:
	lw	t0, -16(sp)	! line 2151
	mv	zero, t0	! line 2151
	mv	tmp, ra	! line 2151
	subi	sp, sp, 24	! line 2151
	sw	ra, 0(sp)	! line 2151
	jal	ra, o_form.2586	! line 2151
	lw	ra, 0(sp)	! line 2151
	addi	sp, sp, 24	! line 2151
	li	t1, 1	! line 2153
	bne	t0, t1, beq_else.10262	! line 2153-2157
	lw	t0, -12(sp)	! line 2154
	mv	zero, t0	! line 2154
	lw	t1, -16(sp)	! line 2154
	mv	zero, t1	! line 2154
	lw	t6, -8(sp)	! line 2154
	lw	tmp, 0(t6)	! line 2154
	jalr	%zero, tmp, 0	! line 2154
beq_else.10262:
	li	t1, 2	! line 2155
	bne	t0, t1, beq_else.10263	! line 2155-2157
	lw	t0, -12(sp)	! line 2156
	mv	zero, t0	! line 2156
	lw	t1, -16(sp)	! line 2156
	mv	zero, t1	! line 2156
	lw	t6, -4(sp)	! line 2156
	lw	tmp, 0(t6)	! line 2156
	jalr	%zero, tmp, 0	! line 2156
beq_else.10263:
	ret
beq_else.10259:
	ret
bge_else.10258:
	ret
rt.3015:
	lw	t3, 56(t6)	! line 0
	lw	t4, 52(t6)	! line 0
	lw	t5, 48(t6)	! line 0
	lw	s0, 44(t6)	! line 0
	lw	s1, 40(t6)	! line 0
	lw	s2, 36(t6)	! line 0
	sw	s1, -4(sp)	! line 0
	lw	s1, 32(t6)	! line 0
	sw	s1, -8(sp)	! line 0
	lw	s1, 28(t6)	! line 0
	sw	t4, -12(sp)	! line 0
	lw	t4, 24(t6)	! line 0
	sw	s1, -16(sp)	! line 0
	lw	s1, 20(t6)	! line 0
	sw	t5, -20(sp)	! line 0
	lw	t5, 16(t6)	! line 0
	sw	s1, -24(sp)	! line 0
	lw	s1, 12(t6)	! line 0
	sw	t4, -28(sp)	! line 0
	lw	t4, 8(t6)	! line 0
	lw	t6, 4(t6)	! line 0
	sw	t0, 0(s1)	! line 2167
	sw	t1, 4(s1)	! line 2168
	srli	s1, t0, 1	! line 2169
	sw	s1, 0(t4)	! line 2169
	srli	t1, t1, 1	! line 2170
	sw	t1, 4(t4)	! line 2170
	la	tmp, l.7761
	flw	f0, 0(tmp)	! line 2171
	itof	f1, t0	! line 2171
	finv	f1, f1	! line 2171
	fmul	f0, f0, f1	! line 2171
	fsw	f0, 0(s0)	! line 2171
	sw	t5, -32(sp)	! line 2172
	sw	t3, -36(sp)	! line 2172
	sw	t2, -40(sp)	! line 2172
	sw	s2, -44(sp)	! line 2172
	sw	t6, -48(sp)	! line 2172
	subi	sp, sp, 56	! line 2172
	sw	ra, 0(sp)	! line 2172
	lw	tmp, 0(t6)	! line 2172
	jalr	ra, tmp, 0	! line 2172
	lw	ra, 0(sp)	! line 2172
	addi	sp, sp, 56	! line 2172
	lw	t6, -48(sp)	! line 2173
	sw	t0, -52(sp)	! line 2173
	subi	sp, sp, 56	! line 2173
	sw	ra, 0(sp)	! line 2173
	lw	tmp, 0(t6)	! line 2173
	jalr	ra, tmp, 0	! line 2173
	lw	ra, 0(sp)	! line 2173
	addi	sp, sp, 56	! line 2173
	lw	t6, -48(sp)	! line 2174
	sw	t0, -56(sp)	! line 2174
	subi	sp, sp, 64	! line 2174
	sw	ra, 0(sp)	! line 2174
	lw	tmp, 0(t6)	! line 2174
	jalr	ra, tmp, 0	! line 2174
	lw	ra, 0(sp)	! line 2174
	addi	sp, sp, 64	! line 2174
	lw	t6, -44(sp)	! line 2175
	sw	t0, -60(sp)	! line 2175
	subi	sp, sp, 64	! line 2175
	sw	ra, 0(sp)	! line 2175
	lw	tmp, 0(t6)	! line 2175
	jalr	ra, tmp, 0	! line 2175
	lw	ra, 0(sp)	! line 2175
	addi	sp, sp, 64	! line 2175
	lw	t0, -40(sp)	! line 2176
	mv	zero, t0	! line 2176
	lw	t6, -36(sp)	! line 2176
	subi	sp, sp, 64	! line 2176
	sw	ra, 0(sp)	! line 2176
	lw	tmp, 0(t6)	! line 2176
	jalr	ra, tmp, 0	! line 2176
	lw	ra, 0(sp)	! line 2176
	addi	sp, sp, 64	! line 2176
	lw	t6, -32(sp)	! line 2177
	subi	sp, sp, 64	! line 2177
	sw	ra, 0(sp)	! line 2177
	lw	tmp, 0(t6)	! line 2177
	jalr	ra, tmp, 0	! line 2177
	lw	ra, 0(sp)	! line 2177
	addi	sp, sp, 64	! line 2177
	lw	t0, -28(sp)	! line 2178
	mv	zero, t0	! line 2178
	mv	tmp, ra	! line 2178
	subi	sp, sp, 64	! line 2178
	sw	ra, 0(sp)	! line 2178
	jal	ra, d_vec.2645	! line 2178
	lw	ra, 0(sp)	! line 2178
	addi	sp, sp, 64	! line 2178
	mv	zero, t0	! line 2178
	lw	t1, -24(sp)	! line 2178
	mv	zero, t1	! line 2178
	mv	tmp, ra	! line 2178
	subi	sp, sp, 64	! line 2178
	sw	ra, 0(sp)	! line 2178
	jal	ra, veccpy.2556	! line 2178
	lw	ra, 0(sp)	! line 2178
	addi	sp, sp, 64	! line 2178
	lw	t0, -28(sp)	! line 2179
	mv	zero, t0	! line 2179
	lw	t6, -20(sp)	! line 2179
	subi	sp, sp, 64	! line 2179
	sw	ra, 0(sp)	! line 2179
	lw	tmp, 0(t6)	! line 2179
	jalr	ra, tmp, 0	! line 2179
	lw	ra, 0(sp)	! line 2179
	addi	sp, sp, 64	! line 2179
	lw	t0, -16(sp)	! line 2180
	lw	t0, 0(t0)	! line 2180
	subi	t0, t0, 1	! line 2180
	mv	zero, t0	! line 2180
	lw	t6, -12(sp)	! line 2180
	subi	sp, sp, 64	! line 2180
	sw	ra, 0(sp)	! line 2180
	lw	tmp, 0(t6)	! line 2180
	jalr	ra, tmp, 0	! line 2180
	lw	ra, 0(sp)	! line 2180
	addi	sp, sp, 64	! line 2180
	lw	t0, -56(sp)	! line 2181
	mv	zero, t0	! line 2181
	lw	t6, -8(sp)	! line 2181
	mv	t2, zero	! line 2181
	mv	t1, zero	! line 2181
	subi	sp, sp, 64	! line 2181
	sw	ra, 0(sp)	! line 2181
	lw	tmp, 0(t6)	! line 2181
	jalr	ra, tmp, 0	! line 2181
	lw	ra, 0(sp)	! line 2181
	addi	sp, sp, 64	! line 2181
	li	t4, 2	! line 2182
	lw	t1, -52(sp)	! line 2182
	mv	zero, t1	! line 2182
	lw	t2, -56(sp)	! line 2182
	mv	zero, t2	! line 2182
	lw	t3, -60(sp)	! line 2182
	mv	zero, t3	! line 2182
	mv	zero, t4	! line 2182
	lw	t5, -40(sp)	! line 2182
	mv	zero, t5	! line 2182
	lw	t6, -4(sp)	! line 2182
	mv	t0, zero	! line 2182
	lw	tmp, 0(t6)	! line 2182
	jalr	%zero, tmp, 0	! line 2182
_min_caml_start: # main entry point
	subi sp, sp, 4
	sw ra, 0(sp)
#	main program starts
	li	t0, 1	! line 6
	mv	zero, t0	! line 6
	mv	tmp, ra	! line 6
	mv	t1, zero	! line 6
	subi	sp, sp, 8	! line 6
	sw	ra, 0(sp)	! line 6
	jal	ra, min_caml_create_array	! line 6
	lw	ra, 0(sp)	! line 6
	addi	sp, sp, 8	! line 6
	la	tmp, l.6163
	flw	f0, 0(tmp)	! line 11
	mv	zero, f0	! line 11
	sw	t0, -4(sp)	! line 11
	mv	tmp, ra	! line 11
	mv	t0, zero	! line 11
	subi	sp, sp, 8	! line 11
	sw	ra, 0(sp)	! line 11
	jal	ra, min_caml_create_float_array	! line 11
	lw	ra, 0(sp)	! line 11
	addi	sp, sp, 8	! line 11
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
	mv	t5, t1	! line 11-12
	mv	t1, t0	! line 11-12
	mv	t0, t5	! line 11-12
	subi	sp, sp, 8	! line 11-12
	sw	ra, 0(sp)	! line 11-12
	jal	ra, min_caml_create_array	! line 11-12
	lw	ra, 0(sp)	! line 11-12
	addi	sp, sp, 8	! line 11-12
	li	t1, 3	! line 16
	la	tmp, l.6163
	flw	f0, 0(tmp)	! line 16
	mv	zero, t1	! line 16
	mv	zero, f0	! line 16
	sw	t0, -8(sp)	! line 16
	mv	tmp, ra	! line 16
	mv	t0, t1	! line 16
	subi	sp, sp, 16	! line 16
	sw	ra, 0(sp)	! line 16
	jal	ra, min_caml_create_float_array	! line 16
	lw	ra, 0(sp)	! line 16
	addi	sp, sp, 16	! line 16
	li	t1, 3	! line 19
	la	tmp, l.6163
	flw	f0, 0(tmp)	! line 19
	mv	zero, t1	! line 19
	mv	zero, f0	! line 19
	sw	t0, -12(sp)	! line 19
	mv	tmp, ra	! line 19
	mv	t0, t1	! line 19
	subi	sp, sp, 16	! line 19
	sw	ra, 0(sp)	! line 19
	jal	ra, min_caml_create_float_array	! line 19
	lw	ra, 0(sp)	! line 19
	addi	sp, sp, 16	! line 19
	li	t1, 3	! line 22
	la	tmp, l.6163
	flw	f0, 0(tmp)	! line 22
	mv	zero, t1	! line 22
	mv	zero, f0	! line 22
	sw	t0, -16(sp)	! line 22
	mv	tmp, ra	! line 22
	mv	t0, t1	! line 22
	subi	sp, sp, 24	! line 22
	sw	ra, 0(sp)	! line 22
	jal	ra, min_caml_create_float_array	! line 22
	lw	ra, 0(sp)	! line 22
	addi	sp, sp, 24	! line 22
	li	t1, 1	! line 25
	la	tmp, l.7099
	flw	f0, 0(tmp)	! line 25
	mv	zero, t1	! line 25
	mv	zero, f0	! line 25
	sw	t0, -20(sp)	! line 25
	mv	tmp, ra	! line 25
	mv	t0, t1	! line 25
	subi	sp, sp, 24	! line 25
	sw	ra, 0(sp)	! line 25
	jal	ra, min_caml_create_float_array	! line 25
	lw	ra, 0(sp)	! line 25
	addi	sp, sp, 24	! line 25
	li	t1, 50	! line 28
	li	t2, 1	! line 28
	li	t3, -1	! line 28
	mv	zero, t2	! line 28
	mv	zero, t3	! line 28
	sw	t0, -24(sp)	! line 28
	sw	t1, -28(sp)	! line 28
	mv	tmp, ra	! line 28
	mv	t1, t3	! line 28
	mv	t0, t2	! line 28
	subi	sp, sp, 32	! line 28
	sw	ra, 0(sp)	! line 28
	jal	ra, min_caml_create_array	! line 28
	lw	ra, 0(sp)	! line 28
	addi	sp, sp, 32	! line 28
	mv	t1, t0	! line 28
	lw	t0, -28(sp)	! line 28
	mv	zero, t0	! line 28
	mv	zero, t1	! line 28
	mv	tmp, ra	! line 28
	subi	sp, sp, 32	! line 28
	sw	ra, 0(sp)	! line 28
	jal	ra, min_caml_create_array	! line 28
	lw	ra, 0(sp)	! line 28
	addi	sp, sp, 32	! line 28
	li	t1, 1	! line 31
	lw	t2, 0(t0)	! line 31
	mv	zero, t1	! line 31
	mv	zero, t2	! line 31
	sw	t0, -32(sp)	! line 31
	sw	t1, -36(sp)	! line 31
	mv	tmp, ra	! line 31
	mv	t0, t1	! line 31
	mv	t1, t2	! line 31
	subi	sp, sp, 40	! line 31
	sw	ra, 0(sp)	! line 31
	jal	ra, min_caml_create_array	! line 31
	lw	ra, 0(sp)	! line 31
	addi	sp, sp, 40	! line 31
	mv	t1, t0	! line 31
	lw	t0, -36(sp)	! line 31
	mv	zero, t0	! line 31
	mv	zero, t1	! line 31
	mv	tmp, ra	! line 31
	subi	sp, sp, 40	! line 31
	sw	ra, 0(sp)	! line 31
	jal	ra, min_caml_create_array	! line 31
	lw	ra, 0(sp)	! line 31
	addi	sp, sp, 40	! line 31
	li	t1, 1	! line 36
	la	tmp, l.6163
	flw	f0, 0(tmp)	! line 36
	mv	zero, t1	! line 36
	mv	zero, f0	! line 36
	sw	t0, -40(sp)	! line 36
	mv	tmp, ra	! line 36
	mv	t0, t1	! line 36
	subi	sp, sp, 48	! line 36
	sw	ra, 0(sp)	! line 36
	jal	ra, min_caml_create_float_array	! line 36
	lw	ra, 0(sp)	! line 36
	addi	sp, sp, 48	! line 36
	li	t1, 1	! line 39
	mv	zero, t1	! line 39
	sw	t0, -44(sp)	! line 39
	mv	tmp, ra	! line 39
	mv	t0, t1	! line 39
	mv	t1, zero	! line 39
	subi	sp, sp, 48	! line 39
	sw	ra, 0(sp)	! line 39
	jal	ra, min_caml_create_array	! line 39
	lw	ra, 0(sp)	! line 39
	addi	sp, sp, 48	! line 39
	li	t1, 1	! line 42
	la	tmp, l.6962
	flw	f0, 0(tmp)	! line 42
	mv	zero, t1	! line 42
	mv	zero, f0	! line 42
	sw	t0, -48(sp)	! line 42
	mv	tmp, ra	! line 42
	mv	t0, t1	! line 42
	subi	sp, sp, 56	! line 42
	sw	ra, 0(sp)	! line 42
	jal	ra, min_caml_create_float_array	! line 42
	lw	ra, 0(sp)	! line 42
	addi	sp, sp, 56	! line 42
	li	t1, 3	! line 45
	la	tmp, l.6163
	flw	f0, 0(tmp)	! line 45
	mv	zero, t1	! line 45
	mv	zero, f0	! line 45
	sw	t0, -52(sp)	! line 45
	mv	tmp, ra	! line 45
	mv	t0, t1	! line 45
	subi	sp, sp, 56	! line 45
	sw	ra, 0(sp)	! line 45
	jal	ra, min_caml_create_float_array	! line 45
	lw	ra, 0(sp)	! line 45
	addi	sp, sp, 56	! line 45
	li	t1, 1	! line 48
	mv	zero, t1	! line 48
	sw	t0, -56(sp)	! line 48
	mv	tmp, ra	! line 48
	mv	t0, t1	! line 48
	mv	t1, zero	! line 48
	subi	sp, sp, 64	! line 48
	sw	ra, 0(sp)	! line 48
	jal	ra, min_caml_create_array	! line 48
	lw	ra, 0(sp)	! line 48
	addi	sp, sp, 64	! line 48
	li	t1, 3	! line 51
	la	tmp, l.6163
	flw	f0, 0(tmp)	! line 51
	mv	zero, t1	! line 51
	mv	zero, f0	! line 51
	sw	t0, -60(sp)	! line 51
	mv	tmp, ra	! line 51
	mv	t0, t1	! line 51
	subi	sp, sp, 64	! line 51
	sw	ra, 0(sp)	! line 51
	jal	ra, min_caml_create_float_array	! line 51
	lw	ra, 0(sp)	! line 51
	addi	sp, sp, 64	! line 51
	li	t1, 3	! line 54
	la	tmp, l.6163
	flw	f0, 0(tmp)	! line 54
	mv	zero, t1	! line 54
	mv	zero, f0	! line 54
	sw	t0, -64(sp)	! line 54
	mv	tmp, ra	! line 54
	mv	t0, t1	! line 54
	subi	sp, sp, 72	! line 54
	sw	ra, 0(sp)	! line 54
	jal	ra, min_caml_create_float_array	! line 54
	lw	ra, 0(sp)	! line 54
	addi	sp, sp, 72	! line 54
	li	t1, 3	! line 58
	la	tmp, l.6163
	flw	f0, 0(tmp)	! line 58
	mv	zero, t1	! line 58
	mv	zero, f0	! line 58
	sw	t0, -68(sp)	! line 58
	mv	tmp, ra	! line 58
	mv	t0, t1	! line 58
	subi	sp, sp, 72	! line 58
	sw	ra, 0(sp)	! line 58
	jal	ra, min_caml_create_float_array	! line 58
	lw	ra, 0(sp)	! line 58
	addi	sp, sp, 72	! line 58
	li	t1, 3	! line 61
	la	tmp, l.6163
	flw	f0, 0(tmp)	! line 61
	mv	zero, t1	! line 61
	mv	zero, f0	! line 61
	sw	t0, -72(sp)	! line 61
	mv	tmp, ra	! line 61
	mv	t0, t1	! line 61
	subi	sp, sp, 80	! line 61
	sw	ra, 0(sp)	! line 61
	jal	ra, min_caml_create_float_array	! line 61
	lw	ra, 0(sp)	! line 61
	addi	sp, sp, 80	! line 61
	li	t1, 2	! line 65
	mv	zero, t1	! line 65
	sw	t0, -76(sp)	! line 65
	mv	tmp, ra	! line 65
	mv	t0, t1	! line 65
	mv	t1, zero	! line 65
	subi	sp, sp, 80	! line 65
	sw	ra, 0(sp)	! line 65
	jal	ra, min_caml_create_array	! line 65
	lw	ra, 0(sp)	! line 65
	addi	sp, sp, 80	! line 65
	li	t1, 2	! line 68
	mv	zero, t1	! line 68
	sw	t0, -80(sp)	! line 68
	mv	tmp, ra	! line 68
	mv	t0, t1	! line 68
	mv	t1, zero	! line 68
	subi	sp, sp, 88	! line 68
	sw	ra, 0(sp)	! line 68
	jal	ra, min_caml_create_array	! line 68
	lw	ra, 0(sp)	! line 68
	addi	sp, sp, 88	! line 68
	li	t1, 1	! line 71
	la	tmp, l.6163
	flw	f0, 0(tmp)	! line 71
	mv	zero, t1	! line 71
	mv	zero, f0	! line 71
	sw	t0, -84(sp)	! line 71
	mv	tmp, ra	! line 71
	mv	t0, t1	! line 71
	subi	sp, sp, 88	! line 71
	sw	ra, 0(sp)	! line 71
	jal	ra, min_caml_create_float_array	! line 71
	lw	ra, 0(sp)	! line 71
	addi	sp, sp, 88	! line 71
	li	t1, 3	! line 75
	la	tmp, l.6163
	flw	f0, 0(tmp)	! line 75
	mv	zero, t1	! line 75
	mv	zero, f0	! line 75
	sw	t0, -88(sp)	! line 75
	mv	tmp, ra	! line 75
	mv	t0, t1	! line 75
	subi	sp, sp, 96	! line 75
	sw	ra, 0(sp)	! line 75
	jal	ra, min_caml_create_float_array	! line 75
	lw	ra, 0(sp)	! line 75
	addi	sp, sp, 96	! line 75
	li	t1, 3	! line 78
	la	tmp, l.6163
	flw	f0, 0(tmp)	! line 78
	mv	zero, t1	! line 78
	mv	zero, f0	! line 78
	sw	t0, -92(sp)	! line 78
	mv	tmp, ra	! line 78
	mv	t0, t1	! line 78
	subi	sp, sp, 96	! line 78
	sw	ra, 0(sp)	! line 78
	jal	ra, min_caml_create_float_array	! line 78
	lw	ra, 0(sp)	! line 78
	addi	sp, sp, 96	! line 78
	li	t1, 3	! line 82
	la	tmp, l.6163
	flw	f0, 0(tmp)	! line 82
	mv	zero, t1	! line 82
	mv	zero, f0	! line 82
	sw	t0, -96(sp)	! line 82
	mv	tmp, ra	! line 82
	mv	t0, t1	! line 82
	subi	sp, sp, 104	! line 82
	sw	ra, 0(sp)	! line 82
	jal	ra, min_caml_create_float_array	! line 82
	lw	ra, 0(sp)	! line 82
	addi	sp, sp, 104	! line 82
	li	t1, 3	! line 84
	la	tmp, l.6163
	flw	f0, 0(tmp)	! line 84
	mv	zero, t1	! line 84
	mv	zero, f0	! line 84
	sw	t0, -100(sp)	! line 84
	mv	tmp, ra	! line 84
	mv	t0, t1	! line 84
	subi	sp, sp, 104	! line 84
	sw	ra, 0(sp)	! line 84
	jal	ra, min_caml_create_float_array	! line 84
	lw	ra, 0(sp)	! line 84
	addi	sp, sp, 104	! line 84
	li	t1, 3	! line 86
	la	tmp, l.6163
	flw	f0, 0(tmp)	! line 86
	mv	zero, t1	! line 86
	mv	zero, f0	! line 86
	sw	t0, -104(sp)	! line 86
	mv	tmp, ra	! line 86
	mv	t0, t1	! line 86
	subi	sp, sp, 112	! line 86
	sw	ra, 0(sp)	! line 86
	jal	ra, min_caml_create_float_array	! line 86
	lw	ra, 0(sp)	! line 86
	addi	sp, sp, 112	! line 86
	li	t1, 3	! line 90
	la	tmp, l.6163
	flw	f0, 0(tmp)	! line 90
	mv	zero, t1	! line 90
	mv	zero, f0	! line 90
	sw	t0, -108(sp)	! line 90
	mv	tmp, ra	! line 90
	mv	t0, t1	! line 90
	subi	sp, sp, 112	! line 90
	sw	ra, 0(sp)	! line 90
	jal	ra, min_caml_create_float_array	! line 90
	lw	ra, 0(sp)	! line 90
	addi	sp, sp, 112	! line 90
	la	tmp, l.6163
	flw	f0, 0(tmp)	! line 95
	mv	zero, f0	! line 95
	sw	t0, -112(sp)	! line 95
	mv	tmp, ra	! line 95
	mv	t0, zero	! line 95
	subi	sp, sp, 120	! line 95
	sw	ra, 0(sp)	! line 95
	jal	ra, min_caml_create_float_array	! line 95
	lw	ra, 0(sp)	! line 95
	addi	sp, sp, 120	! line 95
	mv	t1, t0	! line 95
	mv	zero, t1	! line 96
	sw	t1, -116(sp)	! line 96
	mv	tmp, ra	! line 96
	mv	t0, zero	! line 96
	subi	sp, sp, 120	! line 96
	sw	ra, 0(sp)	! line 96
	jal	ra, min_caml_create_array	! line 96
	lw	ra, 0(sp)	! line 96
	addi	sp, sp, 120	! line 96
	mv	t1, hp	! line 97
	addi	hp, hp, 8	! line 97
	sw	t0, 4(t1)	! line 97
	lw	t0, -116(sp)	! line 97
	sw	t0, 0(t1)	! line 97
	mv	zero, t1	! line 97
	mv	tmp, ra	! line 97
	mv	t0, zero	! line 97
	subi	sp, sp, 120	! line 97
	sw	ra, 0(sp)	! line 97
	jal	ra, min_caml_create_array	! line 97
	lw	ra, 0(sp)	! line 97
	addi	sp, sp, 120	! line 97
	mv	t1, t0	! line 97
	li	t0, 5	! line 98
	mv	zero, t0	! line 95-98
	mv	zero, t1	! line 95-98
	mv	tmp, ra	! line 95-98
	subi	sp, sp, 120	! line 95-98
	sw	ra, 0(sp)	! line 95-98
	jal	ra, min_caml_create_array	! line 95-98
	lw	ra, 0(sp)	! line 95-98
	addi	sp, sp, 120	! line 95-98
	la	tmp, l.6163
	flw	f0, 0(tmp)	! line 103
	mv	zero, f0	! line 103
	sw	t0, -120(sp)	! line 103
	mv	tmp, ra	! line 103
	mv	t0, zero	! line 103
	subi	sp, sp, 128	! line 103
	sw	ra, 0(sp)	! line 103
	jal	ra, min_caml_create_float_array	! line 103
	lw	ra, 0(sp)	! line 103
	addi	sp, sp, 128	! line 103
	li	t1, 3	! line 104
	la	tmp, l.6163
	flw	f0, 0(tmp)	! line 104
	mv	zero, t1	! line 104
	mv	zero, f0	! line 104
	sw	t0, -124(sp)	! line 104
	mv	tmp, ra	! line 104
	mv	t0, t1	! line 104
	subi	sp, sp, 128	! line 104
	sw	ra, 0(sp)	! line 104
	jal	ra, min_caml_create_float_array	! line 104
	lw	ra, 0(sp)	! line 104
	addi	sp, sp, 128	! line 104
	li	t1, 60	! line 105
	mv	zero, t1	! line 105
	lw	t2, -124(sp)	! line 105
	mv	zero, t2	! line 105
	sw	t0, -128(sp)	! line 105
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
	lw	t0, -128(sp)	! line 103-106
	sw	t0, 0(t1)	! line 103-106
	mv	t0, t1	! line 103-106
	la	tmp, l.6163
	flw	f0, 0(tmp)	! line 111
	mv	zero, f0	! line 111
	sw	t0, -132(sp)	! line 111
	mv	tmp, ra	! line 111
	mv	t0, zero	! line 111
	subi	sp, sp, 136	! line 111
	sw	ra, 0(sp)	! line 111
	jal	ra, min_caml_create_float_array	! line 111
	lw	ra, 0(sp)	! line 111
	addi	sp, sp, 136	! line 111
	mv	t1, t0	! line 111
	mv	zero, t1	! line 112
	sw	t1, -136(sp)	! line 112
	mv	tmp, ra	! line 112
	mv	t0, zero	! line 112
	subi	sp, sp, 144	! line 112
	sw	ra, 0(sp)	! line 112
	jal	ra, min_caml_create_array	! line 112
	lw	ra, 0(sp)	! line 112
	addi	sp, sp, 144	! line 112
	mv	t1, hp	! line 113
	addi	hp, hp, 8	! line 113
	sw	t0, 4(t1)	! line 113
	lw	t0, -136(sp)	! line 113
	sw	t0, 0(t1)	! line 113
	mv	t0, t1	! line 113
	li	t1, 180	! line 114
	la	tmp, l.6163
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
	mv	t5, t1	! line 111-114
	mv	t1, t0	! line 111-114
	mv	t0, t5	! line 111-114
	subi	sp, sp, 144	! line 111-114
	sw	ra, 0(sp)	! line 111-114
	jal	ra, min_caml_create_array	! line 111-114
	lw	ra, 0(sp)	! line 111-114
	addi	sp, sp, 144	! line 111-114
	li	t1, 1	! line 118
	mv	zero, t1	! line 118
	sw	t0, -140(sp)	! line 118
	mv	tmp, ra	! line 118
	mv	t0, t1	! line 118
	mv	t1, zero	! line 118
	subi	sp, sp, 144	! line 118
	sw	ra, 0(sp)	! line 118
	jal	ra, min_caml_create_array	! line 118
	lw	ra, 0(sp)	! line 118
	addi	sp, sp, 144	! line 118
	la	tmp, l.7891
	flw	f0, 0(tmp)	! line 2
	mv	t1, hp	! line 3-93
	addi	hp, hp, 16	! line 3-93
	la	t2, sin_reduce_to_pi_half.2518
	sw	t2, 0(t1)	! line 3-93
	fsw	f0, 8(t1)	! line 3-93
	mv	t2, hp	! line 40-93
	addi	hp, hp, 16	! line 40-93
	la	t3, sin_reduce_to_pi.2520
	sw	t3, 0(t2)	! line 40-93
	sw	t1, 12(t2)	! line 40-93
	fsw	f0, 8(t2)	! line 40-93
	mv	t1, hp	! line 44-93
	addi	hp, hp, 8	! line 44-93
	la	t3, sin.2522
	sw	t3, 0(t1)	! line 44-93
	sw	t2, 4(t1)	! line 44-93
	mv	t2, hp	! line 48-93
	addi	hp, hp, 16	! line 48-93
	la	t3, cos_reduce_to_pi_half.2526
	sw	t3, 0(t2)	! line 48-93
	fsw	f0, 8(t2)	! line 48-93
	mv	t3, hp	! line 56-93
	addi	hp, hp, 16	! line 56-93
	la	t4, cos_reduce_to_pi.2528
	sw	t4, 0(t3)	! line 56-93
	fsw	f0, 8(t3)	! line 56-93
	sw	t2, 4(t3)	! line 56-93
	mv	t2, hp	! line 60-93
	addi	hp, hp, 8	! line 60-93
	la	t4, cos.2530
	sw	t4, 0(t2)	! line 60-93
	sw	t3, 4(t2)	! line 60-93
	mv	t3, hp	! line 64-93
	addi	hp, hp, 32	! line 64-93
	la	t4, read_screen_settings.2657
	sw	t4, 0(t3)	! line 64-93
	lw	t4, -16(sp)	! line 64-93
	sw	t4, 28(t3)	! line 64-93
	sw	t1, 24(t3)	! line 64-93
	lw	t5, -108(sp)	! line 64-93
	sw	t5, 20(t3)	! line 64-93
	lw	t6, -104(sp)	! line 64-93
	sw	t6, 16(t3)	! line 64-93
	lw	s0, -100(sp)	! line 64-93
	sw	s0, 12(t3)	! line 64-93
	lw	s1, -12(sp)	! line 64-93
	sw	s1, 8(t3)	! line 64-93
	sw	t2, 4(t3)	! line 64-93
	mv	s1, hp	! line 473-2189
	addi	hp, hp, 24	! line 473-2189
	la	s2, read_light.2659
	sw	s2, 0(s1)	! line 473-2189
	sw	t1, 16(s1)	! line 473-2189
	lw	s2, -20(sp)	! line 473-2189
	sw	s2, 12(s1)	! line 473-2189
	sw	t2, 8(s1)	! line 473-2189
	lw	t6, -24(sp)	! line 473-2189
	sw	t6, 4(s1)	! line 473-2189
	mv	t5, hp	! line 495-2189
	addi	hp, hp, 16	! line 495-2189
	la	s0, rotate_quadratic_matrix.2661
	sw	s0, 0(t5)	! line 495-2189
	sw	t1, 8(t5)	! line 495-2189
	sw	t2, 4(t5)	! line 495-2189
	mv	s0, hp	! line 536-2189
	addi	hp, hp, 16	! line 536-2189
	la	t4, read_nth_object.2664
	sw	t4, 0(s0)	! line 536-2189
	sw	t5, 8(s0)	! line 536-2189
	lw	t4, -8(sp)	! line 536-2189
	sw	t4, 4(s0)	! line 536-2189
	mv	t5, hp	! line 619-2189
	addi	hp, hp, 16	! line 619-2189
	la	t6, read_object.2666
	sw	t6, 0(t5)	! line 619-2189
	sw	s0, 8(t5)	! line 619-2189
	lw	t6, -4(sp)	! line 619-2189
	sw	t6, 4(t5)	! line 619-2189
	mv	s0, hp	! line 628-2189
	addi	hp, hp, 8	! line 628-2189
	sw	t0, -144(sp)	! line 628-2189
	la	t0, read_all_object.2668
	sw	t0, 0(s0)	! line 628-2189
	sw	t5, 4(s0)	! line 628-2189
	mv	t0, hp	! line 635-2189
	addi	hp, hp, 8	! line 635-2189
	la	t5, read_and_network.2674
	sw	t5, 0(t0)	! line 635-2189
	lw	t5, -32(sp)	! line 635-2189
	sw	t5, 4(t0)	! line 635-2189
	sw	t2, -148(sp)	! line 661-2189
	mv	t2, hp	! line 661-2189
	addi	hp, hp, 24	! line 661-2189
	sw	t1, -152(sp)	! line 661-2189
	la	t1, read_parameter.2676
	sw	t1, 0(t2)	! line 661-2189
	sw	t3, 20(t2)	! line 661-2189
	sw	s1, 16(t2)	! line 661-2189
	sw	t0, 12(t2)	! line 661-2189
	sw	s0, 8(t2)	! line 661-2189
	lw	t0, -40(sp)	! line 661-2189
	sw	t0, 4(t2)	! line 661-2189
	mv	t1, hp	! line 677-2189
	addi	hp, hp, 8	! line 677-2189
	la	t3, solver_rect_surface.2678
	sw	t3, 0(t1)	! line 677-2189
	lw	t3, -44(sp)	! line 677-2189
	sw	t3, 4(t1)	! line 677-2189
	mv	s0, hp	! line 692-2189
	addi	hp, hp, 8	! line 692-2189
	la	s1, solver_rect.2687
	sw	s1, 0(s0)	! line 692-2189
	sw	t1, 4(s0)	! line 692-2189
	mv	t1, hp	! line 701-2189
	addi	hp, hp, 8	! line 701-2189
	la	s1, solver_surface.2693
	sw	s1, 0(t1)	! line 701-2189
	sw	t3, 4(t1)	! line 701-2189
	mv	s1, hp	! line 715-2189
	addi	hp, hp, 8	! line 715-2189
	sw	t2, -156(sp)	! line 715-2189
	la	t2, solver_second.2712
	sw	t2, 0(s1)	! line 715-2189
	sw	t3, 4(s1)	! line 715-2189
	mv	t2, hp	! line 777-2189
	addi	hp, hp, 24	! line 777-2189
	la	t0, solver.2718
	sw	t0, 0(t2)	! line 777-2189
	sw	t1, 16(t2)	! line 777-2189
	sw	s1, 12(t2)	! line 777-2189
	sw	s0, 8(t2)	! line 777-2189
	sw	t4, 4(t2)	! line 777-2189
	mv	t0, hp	! line 794-2189
	addi	hp, hp, 8	! line 794-2189
	la	t1, solver_rect_fast.2722
	sw	t1, 0(t0)	! line 794-2189
	sw	t3, 4(t0)	! line 794-2189
	mv	t1, hp	! line 827-2189
	addi	hp, hp, 8	! line 827-2189
	la	s0, solver_surface_fast.2729
	sw	s0, 0(t1)	! line 827-2189
	sw	t3, 4(t1)	! line 827-2189
	mv	s0, hp	! line 836-2189
	addi	hp, hp, 8	! line 836-2189
	la	s1, solver_second_fast.2735
	sw	s1, 0(s0)	! line 836-2189
	sw	t3, 4(s0)	! line 836-2189
	mv	s1, hp	! line 856-2189
	addi	hp, hp, 24	! line 856-2189
	sw	t2, -160(sp)	! line 856-2189
	la	t2, solver_fast.2741
	sw	t2, 0(s1)	! line 856-2189
	sw	t1, 16(s1)	! line 856-2189
	sw	s0, 12(s1)	! line 856-2189
	sw	t0, 8(s1)	! line 856-2189
	sw	t4, 4(s1)	! line 856-2189
	mv	t1, hp	! line 876-2189
	addi	hp, hp, 8	! line 876-2189
	la	t2, solver_surface_fast2.2745
	sw	t2, 0(t1)	! line 876-2189
	sw	t3, 4(t1)	! line 876-2189
	mv	t2, hp	! line 884-2189
	addi	hp, hp, 8	! line 884-2189
	la	s0, solver_second_fast2.2752
	sw	s0, 0(t2)	! line 884-2189
	sw	t3, 4(t2)	! line 884-2189
	mv	s0, hp	! line 903-2189
	addi	hp, hp, 24	! line 903-2189
	la	t5, solver_fast2.2759
	sw	t5, 0(s0)	! line 903-2189
	sw	t1, 16(s0)	! line 903-2189
	sw	t2, 12(s0)	! line 903-2189
	sw	t0, 8(s0)	! line 903-2189
	sw	t4, 4(s0)	! line 903-2189
	mv	t0, hp	! line 923-2189
	addi	hp, hp, 8	! line 923-2189
	la	t1, iter_setup_dirvec_constants.2771
	sw	t1, 0(t0)	! line 923-2189
	sw	t4, 4(t0)	! line 923-2189
	mv	t1, hp	! line 1014-2189
	addi	hp, hp, 16	! line 1014-2189
	la	t2, setup_dirvec_constants.2774
	sw	t2, 0(t1)	! line 1014-2189
	sw	t6, 8(t1)	! line 1014-2189
	sw	t0, 4(t1)	! line 1014-2189
	mv	t0, hp	! line 1020-2189
	addi	hp, hp, 8	! line 1020-2189
	la	t2, setup_startp_constants.2776
	sw	t2, 0(t0)	! line 1020-2189
	sw	t4, 4(t0)	! line 1020-2189
	mv	t2, hp	! line 1039-2189
	addi	hp, hp, 16	! line 1039-2189
	la	t5, setup_startp.2779
	sw	t5, 0(t2)	! line 1039-2189
	lw	t5, -96(sp)	! line 1039-2189
	sw	t5, 12(t2)	! line 1039-2189
	sw	t0, 8(t2)	! line 1039-2189
	sw	t6, 4(t2)	! line 1039-2189
	mv	t0, hp	! line 1049-2189
	addi	hp, hp, 8	! line 1049-2189
	sw	t1, -164(sp)	! line 1049-2189
	la	t1, check_all_inside.2801
	sw	t1, 0(t0)	! line 1049-2189
	sw	t4, 4(t0)	! line 1049-2189
	mv	t1, hp	! line 1105-2189
	addi	hp, hp, 32	! line 1105-2189
	la	t6, shadow_check_and_group.2807
	sw	t6, 0(t1)	! line 1105-2189
	sw	s1, 28(t1)	! line 1105-2189
	sw	t3, 24(t1)	! line 1105-2189
	sw	t4, 20(t1)	! line 1105-2189
	lw	t6, -132(sp)	! line 1105-2189
	sw	t6, 16(t1)	! line 1105-2189
	sw	s2, 12(t1)	! line 1105-2189
	lw	s2, -56(sp)	! line 1105-2189
	sw	s2, 8(t1)	! line 1105-2189
	sw	t0, 4(t1)	! line 1105-2189
	sw	t2, -168(sp)	! line 1135-2189
	mv	t2, hp	! line 1135-2189
	addi	hp, hp, 16	! line 1135-2189
	sw	s0, -172(sp)	! line 1135-2189
	la	s0, shadow_check_one_or_group.2810
	sw	s0, 0(t2)	! line 1135-2189
	sw	t1, 8(t2)	! line 1135-2189
	lw	t1, -32(sp)	! line 1135-2189
	sw	t1, 4(t2)	! line 1135-2189
	mv	s0, hp	! line 1150-2189
	addi	hp, hp, 24	! line 1150-2189
	la	t5, shadow_check_one_or_matrix.2813
	sw	t5, 0(s0)	! line 1150-2189
	sw	s1, 20(s0)	! line 1150-2189
	sw	t3, 16(s0)	! line 1150-2189
	sw	t2, 12(s0)	! line 1150-2189
	sw	t6, 8(s0)	! line 1150-2189
	sw	s2, 4(s0)	! line 1150-2189
	mv	t2, hp	! line 1184-2189
	addi	hp, hp, 40	! line 1184-2189
	la	t5, solve_each_element.2816
	sw	t5, 0(t2)	! line 1184-2189
	lw	t5, -52(sp)	! line 1184-2189
	sw	t5, 36(t2)	! line 1184-2189
	lw	s1, -92(sp)	! line 1184-2189
	sw	s1, 32(t2)	! line 1184-2189
	sw	t3, 28(t2)	! line 1184-2189
	lw	t6, -160(sp)	! line 1184-2189
	sw	t6, 24(t2)	! line 1184-2189
	sw	t4, 20(t2)	! line 1184-2189
	sw	s0, -176(sp)	! line 1184-2189
	lw	s0, -48(sp)	! line 1184-2189
	sw	s0, 16(t2)	! line 1184-2189
	sw	s2, 12(t2)	! line 1184-2189
	lw	s2, -60(sp)	! line 1184-2189
	sw	s2, 8(t2)	! line 1184-2189
	sw	t0, 4(t2)	! line 1184-2189
	sw	t0, -180(sp)	! line 1225-2189
	mv	t0, hp	! line 1225-2189
	addi	hp, hp, 16	! line 1225-2189
	la	s2, solve_one_or_network.2820
	sw	s2, 0(t0)	! line 1225-2189
	sw	t2, 8(t0)	! line 1225-2189
	sw	t1, 4(t0)	! line 1225-2189
	mv	t2, hp	! line 1235-2189
	addi	hp, hp, 24	! line 1235-2189
	la	s2, trace_or_matrix.2824
	sw	s2, 0(t2)	! line 1235-2189
	sw	t5, 20(t2)	! line 1235-2189
	sw	s1, 16(t2)	! line 1235-2189
	sw	t3, 12(t2)	! line 1235-2189
	sw	t6, 8(t2)	! line 1235-2189
	sw	t0, 4(t2)	! line 1235-2189
	mv	t0, hp	! line 1262-2189
	addi	hp, hp, 16	! line 1262-2189
	la	t6, judge_intersection.2828
	sw	t6, 0(t0)	! line 1262-2189
	sw	t2, 12(t0)	! line 1262-2189
	sw	t5, 8(t0)	! line 1262-2189
	lw	t2, -40(sp)	! line 1262-2189
	sw	t2, 4(t0)	! line 1262-2189
	mv	t6, hp	! line 1275-2189
	addi	hp, hp, 40	! line 1275-2189
	la	s2, solve_each_element_fast.2830
	sw	s2, 0(t6)	! line 1275-2189
	sw	t5, 36(t6)	! line 1275-2189
	lw	s2, -96(sp)	! line 1275-2189
	sw	s2, 32(t6)	! line 1275-2189
	lw	s2, -172(sp)	! line 1275-2189
	sw	s2, 28(t6)	! line 1275-2189
	sw	t3, 24(t6)	! line 1275-2189
	sw	t4, 20(t6)	! line 1275-2189
	sw	s0, 16(t6)	! line 1275-2189
	sw	t0, -184(sp)	! line 1275-2189
	lw	t0, -56(sp)	! line 1275-2189
	sw	t0, 12(t6)	! line 1275-2189
	lw	t4, -60(sp)	! line 1275-2189
	sw	t4, 8(t6)	! line 1275-2189
	lw	s1, -180(sp)	! line 1275-2189
	sw	s1, 4(t6)	! line 1275-2189
	mv	s1, hp	! line 1316-2189
	addi	hp, hp, 16	! line 1316-2189
	la	t4, solve_one_or_network_fast.2834
	sw	t4, 0(s1)	! line 1316-2189
	sw	t6, 8(s1)	! line 1316-2189
	sw	t1, 4(s1)	! line 1316-2189
	mv	t1, hp	! line 1326-2189
	addi	hp, hp, 24	! line 1326-2189
	la	t4, trace_or_matrix_fast.2838
	sw	t4, 0(t1)	! line 1326-2189
	sw	t5, 16(t1)	! line 1326-2189
	sw	s2, 12(t1)	! line 1326-2189
	sw	t3, 8(t1)	! line 1326-2189
	sw	s1, 4(t1)	! line 1326-2189
	mv	t3, hp	! line 1350-2189
	addi	hp, hp, 16	! line 1350-2189
	la	t4, judge_intersection_fast.2842
	sw	t4, 0(t3)	! line 1350-2189
	sw	t1, 12(t3)	! line 1350-2189
	sw	t5, 8(t3)	! line 1350-2189
	sw	t2, 4(t3)	! line 1350-2189
	mv	t1, hp	! line 1369-2189
	addi	hp, hp, 16	! line 1369-2189
	la	t4, get_nvector_rect.2844
	sw	t4, 0(t1)	! line 1369-2189
	lw	t4, -64(sp)	! line 1369-2189
	sw	t4, 8(t1)	! line 1369-2189
	sw	s0, 4(t1)	! line 1369-2189
	mv	t6, hp	! line 1377-2189
	addi	hp, hp, 8	! line 1377-2189
	la	s1, get_nvector_plane.2846
	sw	s1, 0(t6)	! line 1377-2189
	sw	t4, 4(t6)	! line 1377-2189
	mv	s1, hp	! line 1385-2189
	addi	hp, hp, 16	! line 1385-2189
	la	s2, get_nvector_second.2848
	sw	s2, 0(s1)	! line 1385-2189
	sw	t4, 8(s1)	! line 1385-2189
	sw	t0, 4(s1)	! line 1385-2189
	mv	s2, hp	! line 1407-2189
	addi	hp, hp, 16	! line 1407-2189
	la	t0, get_nvector.2850
	sw	t0, 0(s2)	! line 1407-2189
	sw	s1, 12(s2)	! line 1407-2189
	sw	t1, 8(s2)	! line 1407-2189
	sw	t6, 4(s2)	! line 1407-2189
	mv	t0, hp	! line 1421-2189
	addi	hp, hp, 16	! line 1421-2189
	la	t1, utexture.2853
	sw	t1, 0(t0)	! line 1421-2189
	lw	t1, -68(sp)	! line 1421-2189
	sw	t1, 12(t0)	! line 1421-2189
	lw	t6, -152(sp)	! line 1421-2189
	sw	t6, 8(t0)	! line 1421-2189
	lw	s1, -148(sp)	! line 1421-2189
	sw	s1, 4(t0)	! line 1421-2189
	mv	s1, hp	! line 1497-2189
	addi	hp, hp, 16	! line 1497-2189
	la	t6, add_light.2856
	sw	t6, 0(s1)	! line 1497-2189
	sw	t1, 8(s1)	! line 1497-2189
	lw	t6, -76(sp)	! line 1497-2189
	sw	t6, 4(s1)	! line 1497-2189
	sw	s2, -188(sp)	! line 1514-2189
	mv	s2, hp	! line 1514-2189
	addi	hp, hp, 40	! line 1514-2189
	la	t6, trace_reflections.2860
	sw	t6, 0(s2)	! line 1514-2189
	lw	t6, -176(sp)	! line 1514-2189
	sw	t6, 32(s2)	! line 1514-2189
	lw	t6, -140(sp)	! line 1514-2189
	sw	t6, 28(s2)	! line 1514-2189
	sw	t2, 24(s2)	! line 1514-2189
	sw	t4, 20(s2)	! line 1514-2189
	sw	t3, 16(s2)	! line 1514-2189
	sw	s0, 12(s2)	! line 1514-2189
	lw	t6, -60(sp)	! line 1514-2189
	sw	t6, 8(s2)	! line 1514-2189
	sw	s1, 4(s2)	! line 1514-2189
	sw	t3, -192(sp)	! line 1541-2189
	mv	t3, hp	! line 1541-2189
	addi	hp, hp, 88	! line 1541-2189
	sw	s1, -196(sp)	! line 1541-2189
	la	s1, trace_ray.2865
	sw	s1, 0(t3)	! line 1541-2189
	sw	t0, 80(t3)	! line 1541-2189
	sw	s2, 76(t3)	! line 1541-2189
	sw	t5, 72(t3)	! line 1541-2189
	sw	t1, 68(t3)	! line 1541-2189
	lw	t5, -92(sp)	! line 1541-2189
	sw	t5, 64(t3)	! line 1541-2189
	lw	s1, -176(sp)	! line 1541-2189
	sw	s1, 60(t3)	! line 1541-2189
	lw	s2, -168(sp)	! line 1541-2189
	sw	s2, 56(t3)	! line 1541-2189
	lw	t5, -76(sp)	! line 1541-2189
	sw	t5, 52(t3)	! line 1541-2189
	sw	t2, 48(t3)	! line 1541-2189
	lw	t5, -8(sp)	! line 1541-2189
	sw	t5, 44(t3)	! line 1541-2189
	sw	t4, 40(t3)	! line 1541-2189
	lw	s2, -144(sp)	! line 1541-2189
	sw	s2, 36(t3)	! line 1541-2189
	lw	s2, -20(sp)	! line 1541-2189
	sw	s2, 32(t3)	! line 1541-2189
	lw	s2, -184(sp)	! line 1541-2189
	sw	s2, 28(t3)	! line 1541-2189
	sw	s0, 24(t3)	! line 1541-2189
	lw	s0, -56(sp)	! line 1541-2189
	sw	s0, 20(t3)	! line 1541-2189
	sw	t6, 16(t3)	! line 1541-2189
	lw	s2, -188(sp)	! line 1541-2189
	sw	s2, 12(t3)	! line 1541-2189
	lw	s2, -24(sp)	! line 1541-2189
	sw	s2, 8(t3)	! line 1541-2189
	lw	s2, -196(sp)	! line 1541-2189
	sw	s2, 4(t3)	! line 1541-2189
	mv	s2, hp	! line 1631-2189
	addi	hp, hp, 56	! line 1631-2189
	sw	t3, -200(sp)	! line 1631-2189
	la	t3, trace_diffuse_ray.2871
	sw	t3, 0(s2)	! line 1631-2189
	sw	t0, 48(s2)	! line 1631-2189
	sw	t1, 44(s2)	! line 1631-2189
	sw	s1, 40(s2)	! line 1631-2189
	sw	t2, 36(s2)	! line 1631-2189
	sw	t5, 32(s2)	! line 1631-2189
	sw	t4, 28(s2)	! line 1631-2189
	lw	t0, -20(sp)	! line 1631-2189
	sw	t0, 24(s2)	! line 1631-2189
	lw	t1, -192(sp)	! line 1631-2189
	sw	t1, 20(s2)	! line 1631-2189
	sw	s0, 16(s2)	! line 1631-2189
	sw	t6, 12(s2)	! line 1631-2189
	lw	t1, -188(sp)	! line 1631-2189
	sw	t1, 8(s2)	! line 1631-2189
	lw	t1, -72(sp)	! line 1631-2189
	sw	t1, 4(s2)	! line 1631-2189
	mv	t2, hp	! line 1649-2189
	addi	hp, hp, 8	! line 1649-2189
	la	t3, iter_trace_diffuse_rays.2874
	sw	t3, 0(t2)	! line 1649-2189
	sw	s2, 4(t2)	! line 1649-2189
	mv	t3, hp	! line 1664-2189
	addi	hp, hp, 16	! line 1664-2189
	la	t4, trace_diffuse_rays.2879
	sw	t4, 0(t3)	! line 1664-2189
	lw	t4, -168(sp)	! line 1664-2189
	sw	t4, 8(t3)	! line 1664-2189
	sw	t2, 4(t3)	! line 1664-2189
	mv	t2, hp	! line 1672-2189
	addi	hp, hp, 16	! line 1672-2189
	la	t4, trace_diffuse_ray_80percent.2883
	sw	t4, 0(t2)	! line 1672-2189
	sw	t3, 8(t2)	! line 1672-2189
	lw	t4, -120(sp)	! line 1672-2189
	sw	t4, 4(t2)	! line 1672-2189
	mv	t6, hp	! line 1697-2189
	addi	hp, hp, 16	! line 1697-2189
	la	s0, calc_diffuse_using_1point.2887
	sw	s0, 0(t6)	! line 1697-2189
	sw	t2, 12(t6)	! line 1697-2189
	lw	t2, -76(sp)	! line 1697-2189
	sw	t2, 8(t6)	! line 1697-2189
	sw	t1, 4(t6)	! line 1697-2189
	mv	s0, hp	! line 1715-2189
	addi	hp, hp, 16	! line 1715-2189
	la	s1, calc_diffuse_using_5points.2890
	sw	s1, 0(s0)	! line 1715-2189
	sw	t2, 8(s0)	! line 1715-2189
	sw	t1, 4(s0)	! line 1715-2189
	mv	s1, hp	! line 1735-2189
	addi	hp, hp, 8	! line 1735-2189
	la	s2, do_without_neighbors.2896
	sw	s2, 0(s1)	! line 1735-2189
	sw	t6, 4(s1)	! line 1735-2189
	mv	t6, hp	! line 1750-2189
	addi	hp, hp, 8	! line 1750-2189
	la	s2, neighbors_exist.2899
	sw	s2, 0(t6)	! line 1750-2189
	lw	s2, -80(sp)	! line 1750-2189
	sw	s2, 4(t6)	! line 1750-2189
	mv	t5, hp	! line 1762-2189
	addi	hp, hp, 16	! line 1762-2189
	la	t0, try_exploit_neighbors.2912
	sw	t0, 0(t5)	! line 1762-2189
	sw	s1, 8(t5)	! line 1762-2189
	sw	s0, 4(t5)	! line 1762-2189
	mv	t0, hp	! line 1809-2189
	addi	hp, hp, 8	! line 1809-2189
	la	s0, write_ppm_header.2919
	sw	s0, 0(t0)	! line 1809-2189
	sw	s2, 4(t0)	! line 1809-2189
	mv	s0, hp	! line 1823-2189
	addi	hp, hp, 8	! line 1823-2189
	sw	t0, -204(sp)	! line 1823-2189
	la	t0, write_rgb.2925
	sw	t0, 0(s0)	! line 1823-2189
	sw	t2, 4(s0)	! line 1823-2189
	mv	t0, hp	! line 1855-2189
	addi	hp, hp, 16	! line 1855-2189
	sw	s1, -208(sp)	! line 1855-2189
	la	s1, pretrace_diffuse_rays.2927
	sw	s1, 0(t0)	! line 1855-2189
	sw	t3, 12(t0)	! line 1855-2189
	sw	t4, 8(t0)	! line 1855-2189
	sw	t1, 4(t0)	! line 1855-2189
	mv	t1, hp	! line 1884-2189
	addi	hp, hp, 40	! line 1884-2189
	la	t3, pretrace_pixels.2930
	sw	t3, 0(t1)	! line 1884-2189
	lw	t3, -16(sp)	! line 1884-2189
	sw	t3, 36(t1)	! line 1884-2189
	lw	t3, -200(sp)	! line 1884-2189
	sw	t3, 32(t1)	! line 1884-2189
	lw	t3, -92(sp)	! line 1884-2189
	sw	t3, 28(t1)	! line 1884-2189
	lw	t3, -100(sp)	! line 1884-2189
	sw	t3, 24(t1)	! line 1884-2189
	lw	t3, -88(sp)	! line 1884-2189
	sw	t3, 20(t1)	! line 1884-2189
	sw	t2, 16(t1)	! line 1884-2189
	lw	s1, -112(sp)	! line 1884-2189
	sw	s1, 12(t1)	! line 1884-2189
	sw	t0, 8(t1)	! line 1884-2189
	lw	t0, -84(sp)	! line 1884-2189
	sw	t0, 4(t1)	! line 1884-2189
	mv	s1, hp	! line 1909-2189
	addi	hp, hp, 32	! line 1909-2189
	la	t4, pretrace_line.2937
	sw	t4, 0(s1)	! line 1909-2189
	lw	t4, -108(sp)	! line 1909-2189
	sw	t4, 24(s1)	! line 1909-2189
	lw	t4, -104(sp)	! line 1909-2189
	sw	t4, 20(s1)	! line 1909-2189
	sw	t3, 16(s1)	! line 1909-2189
	sw	t1, 12(s1)	! line 1909-2189
	sw	s2, 8(s1)	! line 1909-2189
	sw	t0, 4(s1)	! line 1909-2189
	mv	t1, hp	! line 1923-2189
	addi	hp, hp, 32	! line 1923-2189
	la	t4, scan_pixel.2941
	sw	t4, 0(t1)	! line 1923-2189
	sw	s0, 24(t1)	! line 1923-2189
	sw	t5, 20(t1)	! line 1923-2189
	sw	t2, 16(t1)	! line 1923-2189
	sw	t6, 12(t1)	! line 1923-2189
	sw	s2, 8(t1)	! line 1923-2189
	lw	t2, -208(sp)	! line 1923-2189
	sw	t2, 4(t1)	! line 1923-2189
	mv	t2, hp	! line 1943-2189
	addi	hp, hp, 16	! line 1943-2189
	la	t4, scan_line.2948
	sw	t4, 0(t2)	! line 1943-2189
	sw	t1, 12(t2)	! line 1943-2189
	sw	s1, 8(t2)	! line 1943-2189
	sw	s2, 4(t2)	! line 1943-2189
	mv	t1, hp	! line 1959-2189
	addi	hp, hp, 8	! line 1959-2189
	la	t4, create_pixelline.2962
	sw	t4, 0(t1)	! line 1959-2189
	sw	s2, 4(t1)	! line 1959-2189
	mv	t4, hp	! line 2002-2189
	addi	hp, hp, 16	! line 2002-2189
	la	t5, tan.2964
	sw	t5, 0(t4)	! line 2002-2189
	lw	t5, -152(sp)	! line 2002-2189
	sw	t5, 8(t4)	! line 2002-2189
	lw	t5, -148(sp)	! line 2002-2189
	sw	t5, 4(t4)	! line 2002-2189
	mv	t5, hp	! line 2007-2189
	addi	hp, hp, 8	! line 2007-2189
	la	t6, adjust_position.2966
	sw	t6, 0(t5)	! line 2007-2189
	sw	t4, 4(t5)	! line 2007-2189
	mv	t4, hp	! line 2016-2189
	addi	hp, hp, 16	! line 2016-2189
	la	t6, calc_dirvec.2969
	sw	t6, 0(t4)	! line 2016-2189
	lw	t6, -120(sp)	! line 2016-2189
	sw	t6, 8(t4)	! line 2016-2189
	sw	t5, 4(t4)	! line 2016-2189
	mv	t5, hp	! line 2037-2189
	addi	hp, hp, 8	! line 2037-2189
	la	s0, calc_dirvecs.2977
	sw	s0, 0(t5)	! line 2037-2189
	sw	t4, 4(t5)	! line 2037-2189
	mv	t4, hp	! line 2051-2189
	addi	hp, hp, 8	! line 2051-2189
	la	s0, calc_dirvec_rows.2982
	sw	s0, 0(t4)	! line 2051-2189
	sw	t5, 4(t4)	! line 2051-2189
	mv	t5, hp	! line 2062-2189
	addi	hp, hp, 8	! line 2062-2189
	la	s0, create_dirvec.2986
	sw	s0, 0(t5)	! line 2062-2189
	lw	s0, -4(sp)	! line 2062-2189
	sw	s0, 4(t5)	! line 2062-2189
	sw	t1, -212(sp)	! line 2068-2189
	mv	t1, hp	! line 2068-2189
	addi	hp, hp, 8	! line 2068-2189
	la	t0, create_dirvec_elements.2988
	sw	t0, 0(t1)	! line 2068-2189
	sw	t5, 4(t1)	! line 2068-2189
	mv	t0, hp	! line 2075-2189
	addi	hp, hp, 16	! line 2075-2189
	la	s2, create_dirvecs.2991
	sw	s2, 0(t0)	! line 2075-2189
	sw	t6, 12(t0)	! line 2075-2189
	sw	t1, 8(t0)	! line 2075-2189
	sw	t5, 4(t0)	! line 2075-2189
	mv	t1, hp	! line 2085-2189
	addi	hp, hp, 8	! line 2085-2189
	la	s2, init_dirvec_constants.2993
	sw	s2, 0(t1)	! line 2085-2189
	lw	s2, -164(sp)	! line 2085-2189
	sw	s2, 4(t1)	! line 2085-2189
	mv	s0, hp	! line 2092-2189
	addi	hp, hp, 16	! line 2092-2189
	sw	s1, -216(sp)	! line 2092-2189
	la	s1, init_vecset_constants.2996
	sw	s1, 0(s0)	! line 2092-2189
	sw	t1, 8(s0)	! line 2092-2189
	sw	t6, 4(s0)	! line 2092-2189
	mv	t1, hp	! line 2099-2189
	addi	hp, hp, 16	! line 2099-2189
	la	t6, init_dirvecs.2998
	sw	t6, 0(t1)	! line 2099-2189
	sw	s0, 12(t1)	! line 2099-2189
	sw	t0, 8(t1)	! line 2099-2189
	sw	t4, 4(t1)	! line 2099-2189
	mv	t0, hp	! line 2108-2189
	addi	hp, hp, 16	! line 2108-2189
	la	t4, add_reflection.3000
	sw	t4, 0(t0)	! line 2108-2189
	sw	s2, 12(t0)	! line 2108-2189
	lw	t4, -140(sp)	! line 2108-2189
	sw	t4, 8(t0)	! line 2108-2189
	sw	t5, 4(t0)	! line 2108-2189
	mv	t4, hp	! line 2117-2189
	addi	hp, hp, 16	! line 2117-2189
	la	t5, setup_rect_reflection.3007
	sw	t5, 0(t4)	! line 2117-2189
	lw	t5, -144(sp)	! line 2117-2189
	sw	t5, 12(t4)	! line 2117-2189
	lw	t6, -20(sp)	! line 2117-2189
	sw	t6, 8(t4)	! line 2117-2189
	sw	t0, 4(t4)	! line 2117-2189
	mv	s0, hp	! line 2131-2189
	addi	hp, hp, 16	! line 2131-2189
	la	s1, setup_surface_reflection.3010
	sw	s1, 0(s0)	! line 2131-2189
	sw	t5, 12(s0)	! line 2131-2189
	sw	t6, 8(s0)	! line 2131-2189
	sw	t0, 4(s0)	! line 2131-2189
	mv	t0, hp	! line 2146-2189
	addi	hp, hp, 16	! line 2146-2189
	la	t5, setup_reflections.3013
	sw	t5, 0(t0)	! line 2146-2189
	sw	s0, 12(t0)	! line 2146-2189
	sw	t4, 8(t0)	! line 2146-2189
	lw	t4, -8(sp)	! line 2146-2189
	sw	t4, 4(t0)	! line 2146-2189
	mv	t4, hp	! line 2166-2189
	addi	hp, hp, 64	! line 2166-2189
	la	t5, rt.3015
	sw	t5, 0(t4)	! line 2166-2189
	lw	t5, -204(sp)	! line 2166-2189
	sw	t5, 56(t4)	! line 2166-2189
	sw	t0, 52(t4)	! line 2166-2189
	sw	s2, 48(t4)	! line 2166-2189
	sw	t3, 44(t4)	! line 2166-2189
	sw	t2, 40(t4)	! line 2166-2189
	lw	t0, -156(sp)	! line 2166-2189
	sw	t0, 36(t4)	! line 2166-2189
	lw	t0, -216(sp)	! line 2166-2189
	sw	t0, 32(t4)	! line 2166-2189
	lw	t0, -4(sp)	! line 2166-2189
	sw	t0, 28(t4)	! line 2166-2189
	lw	t0, -132(sp)	! line 2166-2189
	sw	t0, 24(t4)	! line 2166-2189
	sw	t6, 20(t4)	! line 2166-2189
	sw	t1, 16(t4)	! line 2166-2189
	lw	t0, -80(sp)	! line 2166-2189
	sw	t0, 12(t4)	! line 2166-2189
	lw	t0, -84(sp)	! line 2166-2189
	sw	t0, 8(t4)	! line 2166-2189
	lw	t0, -212(sp)	! line 2166-2189
	sw	t0, 4(t4)	! line 2166-2189
	li	t0, 32	! line 2187
	li	t2, 3	! line 2187
	mv	zero, t0	! line 2187
	mv	zero, t0	! line 2187
	mv	zero, t2	! line 2187
	mv	t1, t0	! line 2187
	mv	t6, t4	! line 2187
	subi	sp, sp, 224	! line 2187
	sw	ra, 0(sp)	! line 2187
	lw	tmp, 0(t6)	! line 2187
	jalr	ra, tmp, 0	! line 2187
	lw	ra, 0(sp)	! line 2187
	addi	sp, sp, 224	! line 2187
#	main program ends
	lw ra, 0(sp)
	addi sp, sp, 4
	ret
