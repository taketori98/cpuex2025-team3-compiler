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
l.7059:	 # 3.141593
	.word	1078530011
	.align 2
l.7055:	 # 128.000000
	.word	1124073472
	.align 2
l.7004:	 # 0.900000
	.word	1063675494
	.align 2
l.7003:	 # 0.200000
	.word	1045220557
	.align 2
l.6851:	 # 150.000000
	.word	1125515264
	.align 2
l.6848:	 # -150.000000
	.word	-1021968384
	.align 2
l.6826:	 # 0.100000
	.word	1036831949
	.align 2
l.6823:	 # -2.000000
	.word	-1073741824
	.align 2
l.6821:	 # 0.003906
	.word	998244352
	.align 2
l.6793:	 # 20.000000
	.word	1101004800
	.align 2
l.6792:	 # 0.050000
	.word	1028443341
	.align 2
l.6788:	 # 0.250000
	.word	1048576000
	.align 2
l.6783:	 # 10.000000
	.word	1092616192
	.align 2
l.6778:	 # 0.300000
	.word	1050253722
	.align 2
l.6777:	 # 255.000000
	.word	1132396544
	.align 2
l.6776:	 # 0.500000
	.word	1056964608
	.align 2
l.6775:	 # 0.150000
	.word	1041865114
	.align 2
l.6770:	 # 3.141593
	.word	1078530011
	.align 2
l.6769:	 # 30.000000
	.word	1106247680
	.align 2
l.6767:	 # 15.000000
	.word	1097859072
	.align 2
l.6766:	 # 0.000100
	.word	953267991
	.align 2
l.6708:	 # 100000000.000000
	.word	1287568416
	.align 2
l.6704:	 # 1000000000.000000
	.word	1315859240
	.align 2
l.6665:	 # -0.100000
	.word	-1110651699
	.align 2
l.6644:	 # 0.010000
	.word	1008981770
	.align 2
l.6643:	 # -0.200000
	.word	-1102263091
	.align 2
l.6389:	 # -200.000000
	.word	-1018691584
	.align 2
l.6387:	 # 200.000000
	.word	1128792064
	.align 2
l.6383:	 # 0.017453
	.word	1016003125
	.align 2
l.6298:	 # -1.000000
	.word	-1082130432
	.align 2
l.6285:	 # 0.437500
	.word	1054867456
	.align 2
l.6283:	 # 2.437500
	.word	1075576832
	.align 2
l.6277:	 # 1.570796
	.word	1070141403
	.align 2
l.6275:	 # 0.785398
	.word	1061752795
	.align 2
l.6271:	 # 6.283185
	.word	1086918619
	.align 2
l.6269:	 # 0.000000
	.word	0
	.align 2
l.6266:	 # 9.000000
	.word	1091567616
	.align 2
l.6264:	 # 7.000000
	.word	1088421888
	.align 2
l.6262:	 # 5.000000
	.word	1084227584
	.align 2
l.6260:	 # 3.000000
	.word	1077936128
	.align 2
l.6258:	 # 40320.000000
	.word	1193115648
	.align 2
l.6256:	 # 720.000000
	.word	1144258560
	.align 2
l.6254:	 # 24.000000
	.word	1103101952
	.align 2
l.6252:	 # 2.000000
	.word	1073741824
	.align 2
l.6251:	 # 1.000000
	.word	1065353216
	.align 2
l.6249:	 # 362880.000000
	.word	1219571712
	.align 2
l.6247:	 # 5040.000000
	.word	1167949824
	.align 2
l.6245:	 # 120.000000
	.word	1123024896
	.align 2
l.6243:	 # 6.000000
	.word	1086324736
	.text
	.global _min_caml_start
	.align 2
sin_taylor.2478:
	fmul	f1, f0, f0	! block 1
	fmul	f5, f0, f1	! block 1
	fmul	f4, f1, f5	! block 1
	fmul	f3, f1, f4	! block 1
	fmul	f2, f1, f3	! block 1
	la	tmp, l.6243
	flw	f1, 0(tmp)	! block 1
	finv	f1, f1	! block 1
	fmul	f1, f5, f1	! block 1
	fsub	f1, f0, f1	! block 1
	la	tmp, l.6245
	flw	f0, 0(tmp)	! block 1
	finv	f0, f0	! block 1
	fmul	f0, f4, f0	! block 1
	fadd	f1, f1, f0	! block 1
	la	tmp, l.6247
	flw	f0, 0(tmp)	! block 1
	finv	f0, f0	! block 1
	fmul	f0, f3, f0	! block 1
	fsub	f0, f1, f0	! block 1
	la	tmp, l.6249
	flw	f1, 0(tmp)	! block 1
	finv	f1, f1	! block 1
	fmul	f1, f2, f1	! block 1
	fadd	f0, f0, f1	! block 1
	ret
cos_taylor.2480:
	fmul	f5, f0, f0	! block 1
	fmul	f4, f5, f5	! block 1
	fmul	f3, f5, f4	! block 1
	fmul	f2, f4, f4	! block 1
	la	tmp, l.6251
	flw	f1, 0(tmp)	! block 1
	la	tmp, l.6252
	flw	f0, 0(tmp)	! block 1
	finv	f0, f0	! block 1
	fmul	f0, f5, f0	! block 1
	fsub	f1, f1, f0	! block 1
	la	tmp, l.6254
	flw	f0, 0(tmp)	! block 1
	finv	f0, f0	! block 1
	fmul	f0, f4, f0	! block 1
	fadd	f1, f1, f0	! block 1
	la	tmp, l.6256
	flw	f0, 0(tmp)	! block 1
	finv	f0, f0	! block 1
	fmul	f0, f3, f0	! block 1
	fsub	f0, f1, f0	! block 1
	la	tmp, l.6258
	flw	f1, 0(tmp)	! block 1
	finv	f1, f1	! block 1
	fmul	f1, f2, f1	! block 1
	fadd	f0, f0, f1	! block 1
	ret
atan_taylor.2482:
	fmul	f1, f0, f0	! block 1
	fmul	f5, f0, f1	! block 1
	fmul	f4, f1, f5	! block 1
	fmul	f3, f1, f4	! block 1
	fmul	f2, f1, f3	! block 1
	la	tmp, l.6260
	flw	f1, 0(tmp)	! block 1
	finv	f1, f1	! block 1
	fmul	f1, f5, f1	! block 1
	fsub	f1, f0, f1	! block 1
	la	tmp, l.6262
	flw	f0, 0(tmp)	! block 1
	finv	f0, f0	! block 1
	fmul	f0, f4, f0	! block 1
	fadd	f1, f1, f0	! block 1
	la	tmp, l.6264
	flw	f0, 0(tmp)	! block 1
	finv	f0, f0	! block 1
	fmul	f0, f3, f0	! block 1
	fsub	f0, f1, f0	! block 1
	la	tmp, l.6266
	flw	f1, 0(tmp)	! block 1
	finv	f1, f1	! block 1
	fmul	f1, f2, f1	! block 1
	fadd	f0, f0, f1	! block 1
	ret
normalize.2484:
loop.6268:
	la	tmp, l.6269
	flw	f1, 0(tmp)	! block 2
	fless	t0, f1, f0	! block 2
	bne	t0, zero, beq_else.11469
	la	tmp, l.6271
	flw	f1, 0(tmp)	! block 3
	fadd	f0, f1, f0	! block 3
	beq zero, zero, 	loop.6268
beq_else.11469:
	la	tmp, l.6271
	flw	f1, 0(tmp)	! block 4
	fless	t0, f1, f0	! block 4
	bne	t0, zero, beq_else.11470
	ret
beq_else.11470:
	fsub	f0, f0, f1	! block 6
	beq zero, zero, 	loop.6268
sin_reduce_to_pi_quarter.2486:
	la	tmp, l.6275
	flw	f1, 0(tmp)	! block 1
	fless	t0, f0, f1	! block 1
	bne	t0, zero, beq_else.11471
	la	tmp, l.6277
	flw	f1, 0(tmp)	! block 2
	fsub	f0, f1, f0	! block 2
	jal	zero, cos_taylor.2480	! block 2
beq_else.11471:
	jal	zero, sin_taylor.2478	! block 3
sin_reduce_to_pi_half.2488:
	flw	f2, 8(t6)	! block 1
	la	tmp, l.6277
	flw	f1, 0(tmp)	! block 1
	fless	t0, f0, f1	! block 1
	bne	t0, zero, beq_else.11472
	fsub	f0, f2, f0	! block 2
	jal	zero, sin_reduce_to_pi_quarter.2486	! block 2
beq_else.11472:
	jal	zero, sin_reduce_to_pi_quarter.2486	! block 3
sin_reduce_to_pi.2490:
	mv	t0, t6	! block 1
	lw	t6, 12(t0)	! block 1
	flw	f1, 8(t0)	! block 1
	fless	t0, f0, f1	! block 1
	bne	t0, zero, beq_else.11473
	fsub	f0, f0, f1	! block 2
	subi	sp, sp, 8	! block 2
	sw	ra, 0(sp)	! block 2
	lw	tmp, 0(t6)	! block 2
	jalr	ra, tmp, 0	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 8	! block 2
	fneg	f0, f0	! block 2
	ret
beq_else.11473:
	lw	tmp, 0(t6)	! block 3
	jalr	zero, tmp, 0	! block 3
sin.2492:
	sw	s0, -4(sp)	! block 1
	lw	s0, 4(t6)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, normalize.2484	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	mv	t6, s0	! block 1
	lw	s0, -4(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	zero, tmp, 0	! block 1
cos_reduce_to_pi_quarter.2494:
	la	tmp, l.6275
	flw	f1, 0(tmp)	! block 1
	fless	t0, f0, f1	! block 1
	bne	t0, zero, beq_else.11474
	la	tmp, l.6277
	flw	f1, 0(tmp)	! block 2
	fsub	f0, f1, f0	! block 2
	jal	zero, sin_taylor.2478	! block 2
beq_else.11474:
	jal	zero, cos_taylor.2480	! block 3
cos_reduce_to_pi_half.2496:
	flw	f2, 8(t6)	! block 1
	la	tmp, l.6277
	flw	f1, 0(tmp)	! block 1
	fless	t0, f0, f1	! block 1
	bne	t0, zero, beq_else.11475
	fsub	f0, f2, f0	! block 2
	subi	sp, sp, 8	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 8	! block 2
	fneg	f0, f0	! block 2
	ret
beq_else.11475:
	jal	zero, cos_reduce_to_pi_quarter.2494	! block 3
cos_reduce_to_pi.2498:
	flw	f1, 8(t6)	! block 1
	lw	t6, 4(t6)	! block 1
	fless	t0, f0, f1	! block 1
	bne	t0, zero, beq_else.11476
	fsub	f0, f0, f1	! block 2
	subi	sp, sp, 8	! block 2
	sw	ra, 0(sp)	! block 2
	lw	tmp, 0(t6)	! block 2
	jalr	ra, tmp, 0	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 8	! block 2
	fneg	f0, f0	! block 2
	ret
beq_else.11476:
	lw	tmp, 0(t6)	! block 3
	jalr	zero, tmp, 0	! block 3
cos.2500:
	sw	s0, -4(sp)	! block 1
	lw	s0, 4(t6)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, normalize.2484	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	mv	t6, s0	! block 1
	lw	s0, -4(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	zero, tmp, 0	! block 1
atan_reduce.2502:
	la	tmp, l.6283
	flw	f1, 0(tmp)	! block 1
	fless	t0, f0, f1	! block 1
	bne	t0, zero, beq_else.11477
	la	tmp, l.6277
	flw	f1, 0(tmp)	! block 2
	fsw	f1, -4(sp)	! block 2
	la	tmp, l.6251
	flw	f1, 0(tmp)	! block 2
	finv	f0, f0	! block 2
	fmul	f0, f1, f0	! block 2
	subi	sp, sp, 8	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, atan_taylor.2482	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 8	! block 2
	flw	f1, -4(sp)	! block 2
	fsub	f0, f1, f0	! block 2
	ret
beq_else.11477:
	la	tmp, l.6285
	flw	f1, 0(tmp)	! block 3
	fless	t0, f0, f1	! block 3
	bne	t0, zero, beq_else.11478
	la	tmp, l.6275
	flw	f1, 0(tmp)	! block 4
	fsw	f1, -8(sp)	! block 4
	la	tmp, l.6251
	flw	f1, 0(tmp)	! block 4
	fsub	f2, f0, f1	! block 4
	fadd	f0, f1, f0	! block 4
	finv	f0, f0	! block 4
	fmul	f0, f2, f0	! block 4
	subi	sp, sp, 16	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, atan_taylor.2482	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 16	! block 4
	flw	f1, -8(sp)	! block 4
	fadd	f0, f1, f0	! block 4
	ret
beq_else.11478:
	jal	zero, atan_taylor.2482	! block 5
atan.2504:
	la	tmp, l.6269
	flw	f1, 0(tmp)	! block 1
	fless	t0, f1, f0	! block 1
	bne	t0, zero, beq_else.11479
	fneg	f0, f0	! block 2
	subi	sp, sp, 8	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, atan_reduce.2502	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 8	! block 2
	fneg	f0, f0	! block 2
	ret
beq_else.11479:
	jal	zero, atan_reduce.2502	! block 3
convert_num_to_char.6104:
	addi	t0, t0, 48	! block 1
	ret
rest.6106:
	sw	s0, -4(sp)	! block 1
	mv	s0, t1	! block 1
	mv	t1, t2	! block 1
loop.6290:
	li	t2, 10	! block 2
	blt	s0, t2, bge_else.11480
	addi	t0, t0, 1	! block 3
	subi	t2, s0, 10	! block 3
	mv	s0, t2	! block 3
	beq zero, zero, 	loop.6290
bge_else.11480:
	bne	t1, zero, beq_else.11481
	blt	zero, t0, bge_else.11483
	jal	zero, bge_cont.11484
bge_else.11483:
	subi	sp, sp, 8	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, convert_num_to_char.6104	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 8	! block 8
	print_char	t0	! block 8
bge_cont.11484:
	jal	zero, beq_cont.11482
beq_else.11481:
	subi	sp, sp, 8	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, convert_num_to_char.6104	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 8	! block 6
	print_char	t0	! block 6
beq_cont.11482:
	mv	t0, s0	! block 10
	subi	sp, sp, 8	! block 10
	sw	ra, 0(sp)	! block 10
	jal	ra, convert_num_to_char.6104	! block 10
	lw	ra, 0(sp)	! block 10
	addi	sp, sp, 8	! block 10
	lw	s0, -4(sp)	! block 10
	print_char	t0	! block 10
	ret
hundred.6110:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	mv	s0, t1	! block 1
	mv	s1, t2	! block 1
loop.6294:
	li	t1, 100	! block 2
	blt	s0, t1, bge_else.11485
	addi	t0, t0, 1	! block 3
	subi	t1, s0, 100	! block 3
	mv	s0, t1	! block 3
	li	s1, 1	! block 3
	beq zero, zero, 	loop.6294
bge_else.11485:
	blt	zero, t0, bge_else.11486
	jal	zero, bge_cont.11487
bge_else.11486:
	subi	sp, sp, 16	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, convert_num_to_char.6104	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 16	! block 6
	print_char	t0	! block 6
bge_cont.11487:
	mv	t0, zero	! block 7
	mv	t1, s0	! block 7
	mv	t2, s1	! block 7
	lw	s0, -4(sp)	! block 7
	lw	s1, -8(sp)	! block 7
	jal	zero, rest.6106	! block 7
print_int.2506:
	mv	t1, t0	! block 1
	mv	t0, zero	! block 1
	mv	t2, zero	! block 1
	jal	zero, hundred.6110	! block 1
sgn.2538:
	fiszero	t0, f0	! block 1
	bne	t0, zero, beq_else.11488
	fispos	t0, f0	! block 2
	bne	t0, zero, beq_else.11489
	la	tmp, l.6298
	flw	f0, 0(tmp)	! block 4
	ret
beq_else.11489:
	la	tmp, l.6251
	flw	f0, 0(tmp)	! block 5
	ret
beq_else.11488:
	la	tmp, l.6269
	flw	f0, 0(tmp)	! block 3
	ret
fneg_cond.2540:
	bne	t0, zero, beq_else.11490
	fneg	f0, f0	! block 2
	ret
beq_else.11490:
	ret
add_mod5.2543:
	add	t0, t0, t1	! block 1
	li	t1, 5	! block 1
	blt	t0, t1, bge_else.11491
	subi	t0, t0, 5	! block 2
	ret
bge_else.11491:
	ret
vecset.2546:
	fsw	f0, 0(t0)	! block 1
	fsw	f1, 4(t0)	! block 1
	fsw	f2, 8(t0)	! block 1
	ret
vecfill.2551:
	fsw	f0, 0(t0)	! block 1
	fsw	f0, 4(t0)	! block 1
	fsw	f0, 8(t0)	! block 1
	ret
vecbzero.2554:
	la	tmp, l.6269
	flw	f0, 0(tmp)	! block 1
	jal	zero, vecfill.2551	! block 1
veccpy.2556:
	flw	f0, 0(t1)	! block 1
	fsw	f0, 0(t0)	! block 1
	flw	f0, 4(t1)	! block 1
	fsw	f0, 4(t0)	! block 1
	flw	f0, 8(t1)	! block 1
	fsw	f0, 8(t0)	! block 1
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
	bne	t2, zero, beq_else.11492
	bne	t1, zero, beq_else.11494
	la	tmp, l.6251
	flw	f1, 0(tmp)	! block 4
	finv	f0, f0	! block 4
	fmul	f1, f1, f0	! block 4
	jal	zero, beq_cont.11495
beq_else.11494:
	la	tmp, l.6298
	flw	f1, 0(tmp)	! block 5
	finv	f0, f0	! block 5
	fmul	f1, f1, f0	! block 5
beq_cont.11495:
	jal	zero, beq_cont.11493
beq_else.11492:
	la	tmp, l.6251
	flw	f1, 0(tmp)	! block 3
beq_cont.11493:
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
veciprod.2562:
	flw	f1, 0(t0)	! block 1
	flw	f0, 0(t1)	! block 1
	fmul	f2, f1, f0	! block 1
	flw	f1, 4(t0)	! block 1
	flw	f0, 4(t1)	! block 1
	fmul	f0, f1, f0	! block 1
	fadd	f0, f2, f0	! block 1
	flw	f2, 8(t0)	! block 1
	flw	f1, 8(t1)	! block 1
	fmul	f1, f2, f1	! block 1
	fadd	f0, f0, f1	! block 1
	ret
veciprod2.2565:
	flw	f3, 0(t0)	! block 1
	fmul	f3, f3, f0	! block 1
	flw	f0, 4(t0)	! block 1
	fmul	f0, f0, f1	! block 1
	fadd	f0, f3, f0	! block 1
	flw	f1, 8(t0)	! block 1
	fmul	f1, f1, f2	! block 1
	fadd	f0, f0, f1	! block 1
	ret
vecaccum.2570:
	flw	f2, 0(t0)	! block 1
	flw	f1, 0(t1)	! block 1
	fmul	f1, f1, f0	! block 1
	fadd	f1, f2, f1	! block 1
	fsw	f1, 0(t0)	! block 1
	flw	f2, 4(t0)	! block 1
	flw	f1, 4(t1)	! block 1
	fmul	f1, f1, f0	! block 1
	fadd	f1, f2, f1	! block 1
	fsw	f1, 4(t0)	! block 1
	flw	f2, 8(t0)	! block 1
	flw	f1, 8(t1)	! block 1
	fmul	f0, f1, f0	! block 1
	fadd	f0, f2, f0	! block 1
	fsw	f0, 8(t0)	! block 1
	ret
vecadd.2574:
	flw	f1, 0(t0)	! block 1
	flw	f0, 0(t1)	! block 1
	fadd	f0, f1, f0	! block 1
	fsw	f0, 0(t0)	! block 1
	flw	f1, 4(t0)	! block 1
	flw	f0, 4(t1)	! block 1
	fadd	f0, f1, f0	! block 1
	fsw	f0, 4(t0)	! block 1
	flw	f1, 8(t0)	! block 1
	flw	f0, 8(t1)	! block 1
	fadd	f0, f1, f0	! block 1
	fsw	f0, 8(t0)	! block 1
	ret
vecscale.2577:
	flw	f1, 0(t0)	! block 1
	fmul	f1, f1, f0	! block 1
	fsw	f1, 0(t0)	! block 1
	flw	f1, 4(t0)	! block 1
	fmul	f1, f1, f0	! block 1
	fsw	f1, 4(t0)	! block 1
	flw	f1, 8(t0)	! block 1
	fmul	f0, f1, f0	! block 1
	fsw	f0, 8(t0)	! block 1
	ret
vecaccumv.2580:
	flw	f2, 0(t0)	! block 1
	flw	f1, 0(t1)	! block 1
	flw	f0, 0(t2)	! block 1
	fmul	f0, f1, f0	! block 1
	fadd	f0, f2, f0	! block 1
	fsw	f0, 0(t0)	! block 1
	flw	f2, 4(t0)	! block 1
	flw	f1, 4(t1)	! block 1
	flw	f0, 4(t2)	! block 1
	fmul	f0, f1, f0	! block 1
	fadd	f0, f2, f0	! block 1
	fsw	f0, 4(t0)	! block 1
	flw	f2, 8(t0)	! block 1
	flw	f1, 8(t1)	! block 1
	flw	f0, 8(t2)	! block 1
	fmul	f0, f1, f0	! block 1
	fadd	f0, f2, f0	! block 1
	fsw	f0, 8(t0)	! block 1
	ret
o_texturetype.2584:
	lw	t0, 0(t0)	! block 1
	ret
o_form.2586:
	lw	t0, 4(t0)	! block 1
	ret
o_reflectiontype.2588:
	lw	t0, 8(t0)	! block 1
	ret
o_isinvert.2590:
	lw	t0, 24(t0)	! block 1
	ret
o_isrot.2592:
	lw	t0, 12(t0)	! block 1
	ret
o_param_a.2594:
	lw	t0, 16(t0)	! block 1
	flw	f0, 0(t0)	! block 1
	ret
o_param_b.2596:
	lw	t0, 16(t0)	! block 1
	flw	f0, 4(t0)	! block 1
	ret
o_param_c.2598:
	lw	t0, 16(t0)	! block 1
	flw	f0, 8(t0)	! block 1
	ret
o_param_abc.2600:
	lw	t0, 16(t0)	! block 1
	ret
o_param_x.2602:
	lw	t0, 20(t0)	! block 1
	flw	f0, 0(t0)	! block 1
	ret
o_param_y.2604:
	lw	t0, 20(t0)	! block 1
	flw	f0, 4(t0)	! block 1
	ret
o_param_z.2606:
	lw	t0, 20(t0)	! block 1
	flw	f0, 8(t0)	! block 1
	ret
o_diffuse.2608:
	lw	t0, 28(t0)	! block 1
	flw	f0, 0(t0)	! block 1
	ret
o_hilight.2610:
	lw	t0, 28(t0)	! block 1
	flw	f0, 4(t0)	! block 1
	ret
o_color_red.2612:
	lw	t0, 32(t0)	! block 1
	flw	f0, 0(t0)	! block 1
	ret
o_color_green.2614:
	lw	t0, 32(t0)	! block 1
	flw	f0, 4(t0)	! block 1
	ret
o_color_blue.2616:
	lw	t0, 32(t0)	! block 1
	flw	f0, 8(t0)	! block 1
	ret
o_param_r1.2618:
	lw	t0, 36(t0)	! block 1
	flw	f0, 0(t0)	! block 1
	ret
o_param_r2.2620:
	lw	t0, 36(t0)	! block 1
	flw	f0, 4(t0)	! block 1
	ret
o_param_r3.2622:
	lw	t0, 36(t0)	! block 1
	flw	f0, 8(t0)	! block 1
	ret
o_param_ctbl.2624:
	lw	t0, 40(t0)	! block 1
	ret
p_rgb.2626:
	lw	t0, 0(t0)	! block 1
	ret
p_intersection_points.2628:
	lw	t0, 4(t0)	! block 1
	ret
p_surface_ids.2630:
	lw	t0, 8(t0)	! block 1
	ret
p_calc_diffuse.2632:
	lw	t0, 12(t0)	! block 1
	ret
p_energy.2634:
	lw	t0, 16(t0)	! block 1
	ret
p_received_ray_20percent.2636:
	lw	t0, 20(t0)	! block 1
	ret
p_group_id.2638:
	lw	t0, 24(t0)	! block 1
	lw	t0, 0(t0)	! block 1
	ret
p_set_group_id.2640:
	lw	t0, 24(t0)	! block 1
	sw	t1, 0(t0)	! block 1
	ret
p_nvectors.2643:
	lw	t0, 28(t0)	! block 1
	ret
d_vec.2645:
	lw	t0, 0(t0)	! block 1
	ret
d_const.2647:
	lw	t0, 4(t0)	! block 1
	ret
r_surface_id.2649:
	lw	t0, 0(t0)	! block 1
	ret
r_dvec.2651:
	lw	t0, 4(t0)	! block 1
	ret
r_bright.2653:
	flw	f0, 8(t0)	! block 1
	ret
rad.2655:
	la	tmp, l.6383
	flw	f1, 0(tmp)	! block 1
	fmul	f0, f0, f1	! block 1
	ret
read_screen_settings.2657:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	fsw	f8, -16(sp)	! block 1
	fsw	f9, -20(sp)	! block 1
	fsw	f10, -24(sp)	! block 1
	fsw	f11, -28(sp)	! block 1
	lw	t0, 28(t6)	! block 1
	sw	t0, -32(sp)	! block 1
	lw	t0, 24(t6)	! block 1
	sw	t0, -36(sp)	! block 1
	lw	s0, 20(t6)	! block 1
	lw	s2, 16(t6)	! block 1
	lw	t0, 12(t6)	! block 1
	sw	t0, -40(sp)	! block 1
	lw	s1, 8(t6)	! block 1
	lw	t0, 4(t6)	! block 1
	sw	t0, -44(sp)	! block 1
	read_float	f0	! block 1
	fsw	f0, 0(s1)	! block 1
	read_float	f0	! block 1
	fsw	f0, 4(s1)	! block 1
	read_float	f0	! block 1
	fsw	f0, 8(s1)	! block 1
	read_float	f0	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, rad.2655	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	fmv	f9, f0	! block 1
	lw	t6, -44(sp)	! block 1
	fmv	f0, f9	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	fmv	f8, f0	! block 1
	lw	t6, -36(sp)	! block 1
	fmv	f0, f9	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	fmv	f10, f0	! block 1
	read_float	f0	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, rad.2655	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	fmv	f11, f0	! block 1
	lw	t6, -44(sp)	! block 1
	fmv	f0, f11	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	fmv	f9, f0	! block 1
	lw	t6, -36(sp)	! block 1
	fmv	f0, f11	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	fmul	f1, f8, f0	! block 1
	la	tmp, l.6387
	flw	f2, 0(tmp)	! block 1
	fmul	f1, f1, f2	! block 1
	fsw	f1, 0(s0)	! block 1
	la	tmp, l.6389
	flw	f1, 0(tmp)	! block 1
	fmul	f1, f1, f10	! block 1
	fsw	f1, 4(s0)	! block 1
	fmul	f1, f8, f9	! block 1
	la	tmp, l.6387
	flw	f2, 0(tmp)	! block 1
	fmul	f1, f1, f2	! block 1
	fsw	f1, 8(s0)	! block 1
	lw	t0, -40(sp)	! block 1
	fsw	f9, 0(t0)	! block 1
	la	tmp, l.6269
	flw	f1, 0(tmp)	! block 1
	lw	t0, -40(sp)	! block 1
	fsw	f1, 4(t0)	! block 1
	fneg	f1, f0	! block 1
	lw	t0, -40(sp)	! block 1
	fsw	f1, 8(t0)	! block 1
	fneg	f1, f10	! block 1
	fmul	f0, f1, f0	! block 1
	fsw	f0, 0(s2)	! block 1
	fneg	f0, f8	! block 1
	fsw	f0, 4(s2)	! block 1
	fneg	f0, f10	! block 1
	fmul	f0, f0, f9	! block 1
	fsw	f0, 8(s2)	! block 1
	flw	f0, 0(s1)	! block 1
	flw	f1, 0(s0)	! block 1
	fsub	f0, f0, f1	! block 1
	lw	t0, -32(sp)	! block 1
	fsw	f0, 0(t0)	! block 1
	flw	f0, 4(s1)	! block 1
	flw	f1, 4(s0)	! block 1
	fsub	f0, f0, f1	! block 1
	lw	t0, -32(sp)	! block 1
	fsw	f0, 4(t0)	! block 1
	flw	f0, 8(s1)	! block 1
	flw	f1, 8(s0)	! block 1
	fsub	f0, f0, f1	! block 1
	lw	s0, -4(sp)	! block 1
	lw	s1, -8(sp)	! block 1
	lw	s2, -12(sp)	! block 1
	flw	f8, -16(sp)	! block 1
	flw	f9, -20(sp)	! block 1
	flw	f10, -24(sp)	! block 1
	flw	f11, -28(sp)	! block 1
	lw	t0, -32(sp)	! block 1
	fsw	f0, 8(t0)	! block 1
	ret
read_light.2659:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	fsw	f8, -16(sp)	! block 1
	fsw	f9, -20(sp)	! block 1
	lw	s1, 16(t6)	! block 1
	lw	s0, 12(t6)	! block 1
	lw	s2, 8(t6)	! block 1
	lw	t0, 4(t6)	! block 1
	sw	t0, -24(sp)	! block 1
	read_int	t0	! block 1
	read_float	f0	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, rad.2655	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	fmv	f8, f0	! block 1
	mv	t6, s1	! block 1
	fmv	f0, f8	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	fneg	f0, f0	! block 1
	fsw	f0, 4(s0)	! block 1
	read_float	f0	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, rad.2655	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	fmv	f9, f0	! block 1
	mv	t6, s2	! block 1
	fmv	f0, f8	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	fmv	f8, f0	! block 1
	mv	t6, s1	! block 1
	fmv	f0, f9	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	fmul	f0, f8, f0	! block 1
	fsw	f0, 0(s0)	! block 1
	mv	t6, s2	! block 1
	fmv	f0, f9	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	fmul	f0, f8, f0	! block 1
	fsw	f0, 8(s0)	! block 1
	read_float	f0	! block 1
	lw	s0, -4(sp)	! block 1
	lw	s1, -8(sp)	! block 1
	lw	s2, -12(sp)	! block 1
	flw	f8, -16(sp)	! block 1
	flw	f9, -20(sp)	! block 1
	lw	t0, -24(sp)	! block 1
	fsw	f0, 0(t0)	! block 1
	ret
rotate_quadratic_matrix.2661:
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
	mv	s0, t0	! block 1
	sw	t1, -44(sp)	! block 1
	lw	s1, 8(t6)	! block 1
	lw	s2, 4(t6)	! block 1
	lw	t0, -44(sp)	! block 1
	flw	f0, 0(t0)	! block 1
	mv	t6, s2	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	fmv	f9, f0	! block 1
	lw	t0, -44(sp)	! block 1
	flw	f0, 0(t0)	! block 1
	mv	t6, s1	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	fmv	f11, f0	! block 1
	lw	t0, -44(sp)	! block 1
	flw	f0, 4(t0)	! block 1
	mv	t6, s2	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	fmv	f10, f0	! block 1
	lw	t0, -44(sp)	! block 1
	flw	f0, 4(t0)	! block 1
	mv	t6, s1	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	fmv	f12, f0	! block 1
	lw	t0, -44(sp)	! block 1
	flw	f0, 8(t0)	! block 1
	mv	t6, s2	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	fmv	f8, f0	! block 1
	lw	t0, -44(sp)	! block 1
	flw	f0, 8(t0)	! block 1
	mv	t6, s1	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	fmul	f4, f10, f8	! block 1
	fmul	f5, f11, f12	! block 1
	fmul	f1, f5, f8	! block 1
	fmul	f2, f9, f0	! block 1
	fsub	f6, f1, f2	! block 1
	fmul	f7, f9, f12	! block 1
	fmul	f1, f7, f8	! block 1
	fmul	f2, f11, f0	! block 1
	fadd	f3, f1, f2	! block 1
	fmul	f13, f10, f0	! block 1
	fmul	f1, f5, f0	! block 1
	fmul	f2, f9, f8	! block 1
	fadd	f2, f1, f2	! block 1
	fmul	f0, f7, f0	! block 1
	fmul	f1, f8, f11	! block 1
	fsub	f8, f0, f1	! block 1
	fneg	f12, f12	! block 1
	fmul	f11, f10, f11	! block 1
	fmul	f10, f9, f10	! block 1
	flw	f5, 0(s0)	! block 1
	flw	f7, 4(s0)	! block 1
	flw	f9, 8(s0)	! block 1
	fsqr	f0, f4	! block 1
	fmul	f0, f0, f5	! block 1
	fsqr	f1, f13	! block 1
	fmul	f1, f1, f7	! block 1
	fadd	f0, f0, f1	! block 1
	fsqr	f1, f12	! block 1
	fmul	f1, f1, f9	! block 1
	fadd	f0, f0, f1	! block 1
	fsw	f0, 0(s0)	! block 1
	fsqr	f0, f6	! block 1
	fmul	f0, f0, f5	! block 1
	fsqr	f1, f2	! block 1
	fmul	f1, f1, f7	! block 1
	fadd	f0, f0, f1	! block 1
	fsqr	f1, f11	! block 1
	fmul	f1, f1, f9	! block 1
	fadd	f0, f0, f1	! block 1
	fsw	f0, 4(s0)	! block 1
	fsqr	f0, f3	! block 1
	fmul	f0, f0, f5	! block 1
	fsqr	f1, f8	! block 1
	fmul	f1, f1, f7	! block 1
	fadd	f0, f0, f1	! block 1
	fsqr	f1, f10	! block 1
	fmul	f1, f1, f9	! block 1
	fadd	f0, f0, f1	! block 1
	fsw	f0, 8(s0)	! block 1
	la	tmp, l.6252
	flw	f1, 0(tmp)	! block 1
	fmul	f0, f5, f6	! block 1
	fmul	f14, f0, f3	! block 1
	fmul	f0, f7, f2	! block 1
	fmul	f0, f0, f8	! block 1
	fadd	f14, f14, f0	! block 1
	fmul	f0, f9, f11	! block 1
	fmul	f0, f0, f10	! block 1
	fadd	f0, f14, f0	! block 1
	fmul	f0, f1, f0	! block 1
	lw	t0, -44(sp)	! block 1
	fsw	f0, 0(t0)	! block 1
	la	tmp, l.6252
	flw	f1, 0(tmp)	! block 1
	fmul	f0, f5, f4	! block 1
	fmul	f0, f0, f3	! block 1
	fmul	f3, f7, f13	! block 1
	fmul	f3, f3, f8	! block 1
	fadd	f0, f0, f3	! block 1
	fmul	f3, f9, f12	! block 1
	fmul	f3, f3, f10	! block 1
	fadd	f0, f0, f3	! block 1
	fmul	f0, f1, f0	! block 1
	lw	t0, -44(sp)	! block 1
	fsw	f0, 4(t0)	! block 1
	la	tmp, l.6252
	flw	f3, 0(tmp)	! block 1
	fmul	f0, f5, f4	! block 1
	fmul	f0, f0, f6	! block 1
	fmul	f1, f7, f13	! block 1
	fmul	f1, f1, f2	! block 1
	fadd	f0, f0, f1	! block 1
	fmul	f1, f9, f12	! block 1
	fmul	f1, f1, f11	! block 1
	fadd	f0, f0, f1	! block 1
	fmul	f0, f3, f0	! block 1
	lw	s0, -4(sp)	! block 1
	lw	s1, -8(sp)	! block 1
	lw	s2, -12(sp)	! block 1
	flw	f8, -16(sp)	! block 1
	flw	f9, -20(sp)	! block 1
	flw	f10, -24(sp)	! block 1
	flw	f11, -28(sp)	! block 1
	flw	f12, -32(sp)	! block 1
	flw	f13, -36(sp)	! block 1
	flw	f14, -40(sp)	! block 1
	lw	t0, -44(sp)	! block 1
	fsw	f0, 8(t0)	! block 1
	ret
read_nth_object.2664:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	fsw	f8, -16(sp)	! block 1
	sw	t0, -20(sp)	! block 1
	lw	t0, 8(t6)	! block 1
	sw	t0, -24(sp)	! block 1
	lw	t0, 4(t6)	! block 1
	sw	t0, -28(sp)	! block 1
	read_int	t0	! block 1
	sw	t0, -32(sp)	! block 1
	li	t0, -1	! block 1
	lw	t1, -32(sp)	! block 1
	bne	t1, t0, beq_else.11496
	lw	s0, -4(sp)	! block 2
	lw	s1, -8(sp)	! block 2
	lw	s2, -12(sp)	! block 2
	flw	f8, -16(sp)	! block 2
	li	t0, 0	! block 2
	ret
beq_else.11496:
	read_int	t0	! block 3
	sw	t0, -36(sp)	! block 3
	read_int	t0	! block 3
	sw	t0, -40(sp)	! block 3
	read_int	t0	! block 3
	sw	t0, -44(sp)	! block 3
	li	t0, 3	! block 3
	la	tmp, l.6269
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
	la	tmp, l.6269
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
	sw	t0, -48(sp)	! block 3
	li	t0, 2	! block 3
	la	tmp, l.6269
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
	li	t0, 3	! block 3
	la	tmp, l.6269
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 56	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 56	! block 3
	sw	t0, -56(sp)	! block 3
	read_float	f0	! block 3
	lw	t0, -56(sp)	! block 3
	fsw	f0, 0(t0)	! block 3
	read_float	f0	! block 3
	lw	t0, -56(sp)	! block 3
	fsw	f0, 4(t0)	! block 3
	read_float	f0	! block 3
	lw	t0, -56(sp)	! block 3
	fsw	f0, 8(t0)	! block 3
	li	t0, 3	! block 3
	la	tmp, l.6269
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 64	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 64	! block 3
	mv	s1, t0	! block 3
	lw	t0, -44(sp)	! block 3
	bne	t0, zero, beq_else.11497
	jal	zero, beq_cont.11498
beq_else.11497:
	read_float	f0	! block 5
	subi	sp, sp, 64	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, rad.2655	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 64	! block 5
	fsw	f0, 0(s1)	! block 5
	read_float	f0	! block 5
	subi	sp, sp, 64	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, rad.2655	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 64	! block 5
	fsw	f0, 4(s1)	! block 5
	read_float	f0	! block 5
	subi	sp, sp, 64	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, rad.2655	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 64	! block 5
	fsw	f0, 8(s1)	! block 5
beq_cont.11498:
	li	t0, 2	! block 6
	lw	t1, -36(sp)	! block 6
	bne	t1, t0, beq_else.11499
	li	t0, 1	! block 7
	sw	t0, -60(sp)	! block 7
	jal	zero, beq_cont.11500
beq_else.11499:
	lw	t0, -48(sp)	! block 8
	sw	t0, -60(sp)	! block 8
beq_cont.11500:
	li	t0, 4	! block 9
	la	tmp, l.6269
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
	lw	t0, -56(sp)	! block 9
	sw	t0, 32(t1)	! block 9
	lw	t0, -52(sp)	! block 9
	sw	t0, 28(t1)	! block 9
	lw	t0, -60(sp)	! block 9
	sw	t0, 24(t1)	! block 9
	sw	s2, 20(t1)	! block 9
	sw	s0, 16(t1)	! block 9
	lw	t0, -44(sp)	! block 9
	sw	t0, 12(t1)	! block 9
	lw	t0, -40(sp)	! block 9
	sw	t0, 8(t1)	! block 9
	lw	t0, -36(sp)	! block 9
	sw	t0, 4(t1)	! block 9
	lw	t0, -32(sp)	! block 9
	sw	t0, 0(t1)	! block 9
	lw	t0, -20(sp)	! block 9
	slli	t2, t0, 2	! block 9
	lw	t0, -28(sp)	! block 9
	add	t0, t0, t2	! block 9
	sw	t1, 0(t0)	! block 9
	li	t0, 3	! block 9
	lw	t1, -36(sp)	! block 9
	bne	t1, t0, beq_else.11501
	flw	f8, 0(s0)	! block 10
	fiszero	t0, f8	! block 10
	bne	t0, zero, beq_else.11503
	fmv	f0, f8	! block 12
	subi	sp, sp, 64	! block 12
	sw	ra, 0(sp)	! block 12
	jal	ra, sgn.2538	! block 12
	lw	ra, 0(sp)	! block 12
	addi	sp, sp, 64	! block 12
	fsqr	f1, f8	! block 12
	finv	f1, f1	! block 12
	fmul	f0, f0, f1	! block 12
	jal	zero, beq_cont.11504
beq_else.11503:
	la	tmp, l.6269
	flw	f0, 0(tmp)	! block 13
beq_cont.11504:
	fsw	f0, 0(s0)	! block 14
	flw	f8, 4(s0)	! block 14
	fiszero	t0, f8	! block 14
	bne	t0, zero, beq_else.11505
	fmv	f0, f8	! block 15
	subi	sp, sp, 64	! block 15
	sw	ra, 0(sp)	! block 15
	jal	ra, sgn.2538	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 64	! block 15
	fsqr	f1, f8	! block 15
	finv	f1, f1	! block 15
	fmul	f0, f0, f1	! block 15
	jal	zero, beq_cont.11506
beq_else.11505:
	la	tmp, l.6269
	flw	f0, 0(tmp)	! block 16
beq_cont.11506:
	fsw	f0, 4(s0)	! block 17
	flw	f8, 8(s0)	! block 17
	fiszero	t0, f8	! block 17
	bne	t0, zero, beq_else.11507
	fmv	f0, f8	! block 18
	subi	sp, sp, 64	! block 18
	sw	ra, 0(sp)	! block 18
	jal	ra, sgn.2538	! block 18
	lw	ra, 0(sp)	! block 18
	addi	sp, sp, 64	! block 18
	fsqr	f1, f8	! block 18
	finv	f1, f1	! block 18
	fmul	f0, f0, f1	! block 18
	jal	zero, beq_cont.11508
beq_else.11507:
	la	tmp, l.6269
	flw	f0, 0(tmp)	! block 19
beq_cont.11508:
	fsw	f0, 8(s0)	! block 20
	jal	zero, beq_cont.11502
beq_else.11501:
	li	t0, 2	! block 11
	lw	t1, -36(sp)	! block 11
	bne	t1, t0, beq_else.11509
	lw	t0, -48(sp)	! block 21
	xori	t1, t0, 1	! block 21
	mv	t0, s0	! block 21
	subi	sp, sp, 64	! block 21
	sw	ra, 0(sp)	! block 21
	jal	ra, vecunit_sgn.2559	! block 21
	lw	ra, 0(sp)	! block 21
	addi	sp, sp, 64	! block 21
	jal	zero, beq_cont.11510
beq_else.11509:
beq_cont.11510:
beq_cont.11502:
	lw	t0, -44(sp)	! block 24
	bne	t0, zero, beq_else.11511
	jal	zero, beq_cont.11512
beq_else.11511:
	lw	t6, -24(sp)	! block 26
	mv	t0, s0	! block 26
	mv	t1, s1	! block 26
	subi	sp, sp, 64	! block 26
	sw	ra, 0(sp)	! block 26
	lw	tmp, 0(t6)	! block 26
	jalr	ra, tmp, 0	! block 26
	lw	ra, 0(sp)	! block 26
	addi	sp, sp, 64	! block 26
beq_cont.11512:
	lw	s0, -4(sp)	! block 27
	lw	s1, -8(sp)	! block 27
	lw	s2, -12(sp)	! block 27
	flw	f8, -16(sp)	! block 27
	li	t0, 1	! block 27
	ret
read_object.2666:
	lw	t1, 8(t6)	! block 1
	sw	t1, -4(sp)	! block 1
	lw	t1, 4(t6)	! block 1
	sw	t1, -8(sp)	! block 1
	sw	t0, -12(sp)	! block 1
loop.6462:
	li	t0, 60	! block 2
	lw	t1, -12(sp)	! block 2
	blt	t1, t0, bge_else.11513
	ret
bge_else.11513:
	lw	t6, -4(sp)	! block 4
	lw	t0, -12(sp)	! block 4
	subi	sp, sp, 16	! block 4
	sw	ra, 0(sp)	! block 4
	lw	tmp, 0(t6)	! block 4
	jalr	ra, tmp, 0	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 16	! block 4
	bne	t0, zero, beq_else.11514
	lw	t0, -8(sp)	! block 5
	lw	t1, -12(sp)	! block 5
	sw	t1, 0(t0)	! block 5
	ret
beq_else.11514:
	lw	t0, -12(sp)	! block 6
	addi	t0, t0, 1	! block 6
	sw	t0, -12(sp)	! block 6
	beq zero, zero, 	loop.6462
read_all_object.2668:
	lw	t6, 4(t6)	! block 1
	mv	t0, zero	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	zero, tmp, 0	! block 1
read_net_item.2670:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	mv	s0, t0	! block 1
	read_int	s1	! block 1
	li	t1, -1	! block 1
	bne	s1, t1, beq_else.11515
	addi	t0, s0, 1	! block 2
	lw	s0, -4(sp)	! block 2
	lw	s1, -8(sp)	! block 2
	jal	zero, min_caml_create_array	! block 2
beq_else.11515:
	addi	t0, s0, 1	! block 3
	subi	sp, sp, 16	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, read_net_item.2670	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 16	! block 3
	slli	t1, s0, 2	! block 3
	add	t1, t0, t1	! block 3
	sw	s1, 0(t1)	! block 3
	lw	s0, -4(sp)	! block 3
	lw	s1, -8(sp)	! block 3
	ret
read_or_network.2672:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	mv	s1, t0	! block 1
	mv	t0, zero	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, read_net_item.2670	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	mv	s0, t0	! block 1
	lw	t0, 0(s0)	! block 1
	li	t1, -1	! block 1
	bne	t0, t1, beq_else.11516
	addi	t0, s1, 1	! block 2
	mv	t1, s0	! block 2
	lw	s0, -4(sp)	! block 2
	lw	s1, -8(sp)	! block 2
	jal	zero, min_caml_create_array	! block 2
beq_else.11516:
	addi	t0, s1, 1	! block 3
	subi	sp, sp, 16	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, read_or_network.2672	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 16	! block 3
	slli	t1, s1, 2	! block 3
	add	t1, t0, t1	! block 3
	sw	s0, 0(t1)	! block 3
	lw	s0, -4(sp)	! block 3
	lw	s1, -8(sp)	! block 3
	ret
read_and_network.2674:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	lw	s1, 4(t6)	! block 1
	mv	s0, t0	! block 1
loop.6468:
	mv	t0, zero	! block 2
	subi	sp, sp, 16	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, read_net_item.2670	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 16	! block 2
	lw	t1, 0(t0)	! block 2
	li	t2, -1	! block 2
	bne	t1, t2, beq_else.11517
	lw	s0, -4(sp)	! block 3
	lw	s1, -8(sp)	! block 3
	ret
beq_else.11517:
	slli	t1, s0, 2	! block 4
	add	t1, s1, t1	! block 4
	sw	t0, 0(t1)	! block 4
	addi	t0, s0, 1	! block 4
	mv	s0, t0	! block 4
	beq zero, zero, 	loop.6468
read_parameter.2676:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	mv	t0, t6	! block 1
	lw	t6, 20(t0)	! block 1
	lw	s0, 16(t0)	! block 1
	lw	s1, 12(t0)	! block 1
	lw	s2, 8(t0)	! block 1
	lw	t0, 4(t0)	! block 1
	sw	t0, -16(sp)	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	mv	t6, s0	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	mv	t6, s2	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	mv	t6, s1	! block 1
	mv	t0, zero	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	mv	t0, zero	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, read_or_network.2672	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	lw	s0, -4(sp)	! block 1
	lw	s1, -8(sp)	! block 1
	lw	s2, -12(sp)	! block 1
	lw	t1, -16(sp)	! block 1
	sw	t0, 0(t1)	! block 1
	ret
solver_rect_surface.2678:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	t0, -12(sp)	! block 1
	mv	s0, t1	! block 1
	mv	s1, t2	! block 1
	sw	t3, -16(sp)	! block 1
	sw	t4, -20(sp)	! block 1
	fsw	f0, -24(sp)	! block 1
	fsw	f1, -28(sp)	! block 1
	fsw	f2, -32(sp)	! block 1
	lw	t0, 4(t6)	! block 1
	sw	t0, -36(sp)	! block 1
	slli	t0, s1, 2	! block 1
	add	t0, s0, t0	! block 1
	flw	f0, 0(t0)	! block 1
	fiszero	t0, f0	! block 1
	bne	t0, zero, beq_else.11518
	lw	t0, -12(sp)	! block 2
	subi	sp, sp, 40	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, o_param_abc.2600	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 40	! block 2
	sw	t0, -40(sp)	! block 2
	lw	t0, -12(sp)	! block 2
	subi	sp, sp, 48	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, o_isinvert.2590	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 48	! block 2
	slli	t1, s1, 2	! block 2
	add	t1, s0, t1	! block 2
	flw	f0, 0(t1)	! block 2
	fisneg	t1, f0	! block 2
	xor	t0, t0, t1	! block 2
	slli	t2, s1, 2	! block 2
	lw	t1, -40(sp)	! block 2
	add	t1, t1, t2	! block 2
	flw	f0, 0(t1)	! block 2
	subi	sp, sp, 48	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, fneg_cond.2540	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 48	! block 2
	flw	f1, -24(sp)	! block 2
	fsub	f0, f0, f1	! block 2
	slli	t0, s1, 2	! block 2
	add	t0, s0, t0	! block 2
	flw	f1, 0(t0)	! block 2
	finv	f1, f1	! block 2
	fmul	f2, f0, f1	! block 2
	lw	t0, -16(sp)	! block 2
	slli	t0, t0, 2	! block 2
	add	t0, s0, t0	! block 2
	flw	f0, 0(t0)	! block 2
	fmul	f0, f0, f2	! block 2
	flw	f1, -28(sp)	! block 2
	fadd	f0, f0, f1	! block 2
	fabs	f0, f0	! block 2
	lw	t0, -16(sp)	! block 2
	slli	t1, t0, 2	! block 2
	lw	t0, -40(sp)	! block 2
	add	t0, t0, t1	! block 2
	flw	f1, 0(t0)	! block 2
	fless	t0, f0, f1	! block 2
	bne	t0, zero, beq_else.11519
	lw	s0, -4(sp)	! block 4
	lw	s1, -8(sp)	! block 4
	li	t0, 0	! block 4
	ret
beq_else.11519:
	lw	t0, -20(sp)	! block 5
	slli	t0, t0, 2	! block 5
	add	t0, s0, t0	! block 5
	flw	f0, 0(t0)	! block 5
	fmul	f0, f0, f2	! block 5
	flw	f1, -32(sp)	! block 5
	fadd	f0, f0, f1	! block 5
	fabs	f0, f0	! block 5
	lw	t0, -20(sp)	! block 5
	slli	t1, t0, 2	! block 5
	lw	t0, -40(sp)	! block 5
	add	t0, t0, t1	! block 5
	flw	f1, 0(t0)	! block 5
	fless	t0, f0, f1	! block 5
	bne	t0, zero, beq_else.11520
	lw	s0, -4(sp)	! block 6
	lw	s1, -8(sp)	! block 6
	li	t0, 0	! block 6
	ret
beq_else.11520:
	lw	t0, -36(sp)	! block 7
	fsw	f2, 0(t0)	! block 7
	lw	s0, -4(sp)	! block 7
	lw	s1, -8(sp)	! block 7
	li	t0, 1	! block 7
	ret
beq_else.11518:
	lw	s0, -4(sp)	! block 3
	lw	s1, -8(sp)	! block 3
	li	t0, 0	! block 3
	ret
solver_rect.2687:
	fsw	f8, -4(sp)	! block 1
	fsw	f9, -8(sp)	! block 1
	fsw	f10, -12(sp)	! block 1
	sw	t0, -16(sp)	! block 1
	sw	t1, -20(sp)	! block 1
	fmv	f10, f0	! block 1
	fmv	f9, f1	! block 1
	fmv	f8, f2	! block 1
	lw	t0, 4(t6)	! block 1
	sw	t0, -24(sp)	! block 1
	li	t3, 1	! block 1
	li	t4, 2	! block 1
	lw	t6, -24(sp)	! block 1
	lw	t0, -16(sp)	! block 1
	lw	t1, -20(sp)	! block 1
	mv	t2, zero	! block 1
	fmv	f0, f10	! block 1
	fmv	f1, f9	! block 1
	fmv	f2, f8	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	li	t4, 0	! block 1
	bne	t0, zero, beq_else.11521
	li	t2, 1	! block 2
	li	t3, 2	! block 2
	lw	t6, -24(sp)	! block 2
	lw	t0, -16(sp)	! block 2
	lw	t1, -20(sp)	! block 2
	fmv	f0, f9	! block 2
	fmv	f1, f8	! block 2
	fmv	f2, f10	! block 2
	subi	sp, sp, 32	! block 2
	sw	ra, 0(sp)	! block 2
	lw	tmp, 0(t6)	! block 2
	jalr	ra, tmp, 0	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 32	! block 2
	li	t3, 0	! block 2
	bne	t0, zero, beq_else.11522
	li	t2, 2	! block 4
	li	t4, 1	! block 4
	lw	t6, -24(sp)	! block 4
	lw	t0, -16(sp)	! block 4
	lw	t1, -20(sp)	! block 4
	fmv	f0, f8	! block 4
	fmv	f1, f10	! block 4
	fmv	f2, f9	! block 4
	subi	sp, sp, 32	! block 4
	sw	ra, 0(sp)	! block 4
	lw	tmp, 0(t6)	! block 4
	jalr	ra, tmp, 0	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 32	! block 4
	bne	t0, zero, beq_else.11523
	flw	f8, -4(sp)	! block 6
	flw	f9, -8(sp)	! block 6
	flw	f10, -12(sp)	! block 6
	li	t0, 0	! block 6
	ret
beq_else.11523:
	flw	f8, -4(sp)	! block 7
	flw	f9, -8(sp)	! block 7
	flw	f10, -12(sp)	! block 7
	li	t0, 3	! block 7
	ret
beq_else.11522:
	flw	f8, -4(sp)	! block 5
	flw	f9, -8(sp)	! block 5
	flw	f10, -12(sp)	! block 5
	li	t0, 2	! block 5
	ret
beq_else.11521:
	flw	f8, -4(sp)	! block 3
	flw	f9, -8(sp)	! block 3
	flw	f10, -12(sp)	! block 3
	li	t0, 1	! block 3
	ret
solver_surface.2693:
	sw	s0, -4(sp)	! block 1
	fsw	f8, -8(sp)	! block 1
	sw	t1, -12(sp)	! block 1
	fsw	f0, -16(sp)	! block 1
	fsw	f1, -20(sp)	! block 1
	fsw	f2, -24(sp)	! block 1
	lw	t1, 4(t6)	! block 1
	sw	t1, -28(sp)	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_abc.2600	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	mv	s0, t0	! block 1
	lw	t0, -12(sp)	! block 1
	mv	t1, s0	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, veciprod.2562	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	fmv	f8, f0	! block 1
	fispos	t0, f8	! block 1
	bne	t0, zero, beq_else.11524
	lw	s0, -4(sp)	! block 2
	flw	f8, -8(sp)	! block 2
	li	t0, 0	! block 2
	ret
beq_else.11524:
	mv	t0, s0	! block 3
	flw	f0, -16(sp)	! block 3
	flw	f1, -20(sp)	! block 3
	flw	f2, -24(sp)	! block 3
	subi	sp, sp, 32	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, veciprod2.2565	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 32	! block 3
	fneg	f0, f0	! block 3
	finv	f1, f8	! block 3
	fmul	f0, f0, f1	! block 3
	lw	t0, -28(sp)	! block 3
	fsw	f0, 0(t0)	! block 3
	lw	s0, -4(sp)	! block 3
	flw	f8, -8(sp)	! block 3
	li	t0, 1	! block 3
	ret
quadratic.2699:
	sw	s0, -4(sp)	! block 1
	fsw	f8, -8(sp)	! block 1
	fsw	f9, -12(sp)	! block 1
	fsw	f10, -16(sp)	! block 1
	fsw	f11, -20(sp)	! block 1
	fsw	f12, -24(sp)	! block 1
	mv	s0, t0	! block 1
	fmv	f10, f0	! block 1
	fmv	f9, f1	! block 1
	fmv	f8, f2	! block 1
	fsqr	f11, f10	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_a.2594	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	fmul	f11, f11, f0	! block 1
	fsqr	f12, f9	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_b.2596	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	fmul	f0, f12, f0	! block 1
	fadd	f11, f11, f0	! block 1
	fsqr	f12, f8	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_c.2598	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	fmul	f0, f12, f0	! block 1
	fadd	f0, f11, f0	! block 1
	fsw	f0, -28(sp)	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_isrot.2592	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	bne	t0, zero, beq_else.11525
	lw	s0, -4(sp)	! block 2
	flw	f8, -8(sp)	! block 2
	flw	f9, -12(sp)	! block 2
	flw	f10, -16(sp)	! block 2
	flw	f11, -20(sp)	! block 2
	flw	f12, -24(sp)	! block 2
	flw	f0, -28(sp)	! block 2
	ret
beq_else.11525:
	fmul	f11, f9, f8	! block 3
	mv	t0, s0	! block 3
	subi	sp, sp, 32	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_r1.2618	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 32	! block 3
	fmul	f0, f11, f0	! block 3
	flw	f1, -28(sp)	! block 3
	fadd	f11, f0, f1	! block 3
	fmul	f8, f10, f8	! block 3
	mv	t0, s0	! block 3
	subi	sp, sp, 32	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_r2.2620	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 32	! block 3
	fmul	f0, f8, f0	! block 3
	fadd	f0, f11, f0	! block 3
	fsw	f0, -32(sp)	! block 3
	fmul	f8, f10, f9	! block 3
	mv	t0, s0	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_r3.2622	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
	fmul	f0, f8, f0	! block 3
	lw	s0, -4(sp)	! block 3
	flw	f8, -8(sp)	! block 3
	flw	f9, -12(sp)	! block 3
	flw	f10, -16(sp)	! block 3
	flw	f11, -20(sp)	! block 3
	flw	f12, -24(sp)	! block 3
	flw	f1, -32(sp)	! block 3
	fadd	f0, f1, f0	! block 3
	ret
bilinear.2704:
	sw	s0, -4(sp)	! block 1
	fsw	f8, -8(sp)	! block 1
	fsw	f9, -12(sp)	! block 1
	fsw	f10, -16(sp)	! block 1
	fsw	f11, -20(sp)	! block 1
	fsw	f12, -24(sp)	! block 1
	fsw	f13, -28(sp)	! block 1
	fsw	f14, -32(sp)	! block 1
	fsw	f15, -36(sp)	! block 1
	mv	s0, t0	! block 1
	fmv	f13, f0	! block 1
	fmv	f12, f1	! block 1
	fmv	f11, f2	! block 1
	fmv	f10, f3	! block 1
	fmv	f9, f4	! block 1
	fmv	f8, f5	! block 1
	fmul	f14, f13, f10	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_a.2594	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	fmul	f14, f14, f0	! block 1
	fmul	f15, f12, f9	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_b.2596	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	fmul	f0, f15, f0	! block 1
	fadd	f14, f14, f0	! block 1
	fmul	f15, f11, f8	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_c.2598	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	fmul	f0, f15, f0	! block 1
	fadd	f0, f14, f0	! block 1
	fsw	f0, -40(sp)	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_isrot.2592	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	bne	t0, zero, beq_else.11526
	lw	s0, -4(sp)	! block 2
	flw	f8, -8(sp)	! block 2
	flw	f9, -12(sp)	! block 2
	flw	f10, -16(sp)	! block 2
	flw	f11, -20(sp)	! block 2
	flw	f12, -24(sp)	! block 2
	flw	f13, -28(sp)	! block 2
	flw	f14, -32(sp)	! block 2
	flw	f15, -36(sp)	! block 2
	flw	f0, -40(sp)	! block 2
	ret
beq_else.11526:
	fmul	f0, f11, f9	! block 3
	fmul	f1, f12, f8	! block 3
	fadd	f14, f0, f1	! block 3
	mv	t0, s0	! block 3
	subi	sp, sp, 48	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_r1.2618	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 48	! block 3
	fmul	f14, f14, f0	! block 3
	fmul	f0, f13, f8	! block 3
	fmul	f1, f11, f10	! block 3
	fadd	f8, f0, f1	! block 3
	mv	t0, s0	! block 3
	subi	sp, sp, 48	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_r2.2620	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 48	! block 3
	fmul	f0, f8, f0	! block 3
	fadd	f8, f14, f0	! block 3
	fmul	f0, f13, f9	! block 3
	fmul	f1, f12, f10	! block 3
	fadd	f9, f0, f1	! block 3
	mv	t0, s0	! block 3
	subi	sp, sp, 48	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_r3.2622	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 48	! block 3
	fmul	f0, f9, f0	! block 3
	fadd	f0, f8, f0	! block 3
	fhalf	f0, f0	! block 3
	lw	s0, -4(sp)	! block 3
	flw	f8, -8(sp)	! block 3
	flw	f9, -12(sp)	! block 3
	flw	f10, -16(sp)	! block 3
	flw	f11, -20(sp)	! block 3
	flw	f12, -24(sp)	! block 3
	flw	f13, -28(sp)	! block 3
	flw	f14, -32(sp)	! block 3
	flw	f15, -36(sp)	! block 3
	flw	f1, -40(sp)	! block 3
	fadd	f0, f1, f0	! block 3
	ret
solver_second.2712:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	fsw	f8, -12(sp)	! block 1
	fsw	f9, -16(sp)	! block 1
	fsw	f10, -20(sp)	! block 1
	fsw	f11, -24(sp)	! block 1
	mv	s1, t0	! block 1
	mv	s0, t1	! block 1
	fmv	f10, f0	! block 1
	fmv	f9, f1	! block 1
	fmv	f8, f2	! block 1
	lw	t0, 4(t6)	! block 1
	sw	t0, -28(sp)	! block 1
	flw	f0, 0(s0)	! block 1
	flw	f1, 4(s0)	! block 1
	flw	f2, 8(s0)	! block 1
	mv	t0, s1	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, quadratic.2699	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	fmv	f11, f0	! block 1
	fiszero	t0, f11	! block 1
	bne	t0, zero, beq_else.11527
	flw	f0, 0(s0)	! block 2
	flw	f1, 4(s0)	! block 2
	flw	f2, 8(s0)	! block 2
	mv	t0, s1	! block 2
	fmv	f3, f10	! block 2
	fmv	f4, f9	! block 2
	fmv	f5, f8	! block 2
	subi	sp, sp, 32	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, bilinear.2704	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 32	! block 2
	fsw	f0, -32(sp)	! block 2
	mv	t0, s1	! block 2
	fmv	f0, f10	! block 2
	fmv	f1, f9	! block 2
	fmv	f2, f8	! block 2
	subi	sp, sp, 40	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, quadratic.2699	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 40	! block 2
	fmv	f8, f0	! block 2
	mv	t0, s1	! block 2
	subi	sp, sp, 40	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, o_form.2586	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 40	! block 2
	li	t1, 3	! block 2
	bne	t0, t1, beq_else.11528
	la	tmp, l.6251
	flw	f0, 0(tmp)	! block 4
	fsub	f8, f8, f0	! block 4
	jal	zero, beq_cont.11529
beq_else.11528:
beq_cont.11529:
	flw	f0, -32(sp)	! block 6
	fsqr	f0, f0	! block 6
	fmul	f1, f11, f8	! block 6
	fsub	f0, f0, f1	! block 6
	fispos	t0, f0	! block 6
	bne	t0, zero, beq_else.11530
	lw	s0, -4(sp)	! block 7
	lw	s1, -8(sp)	! block 7
	flw	f8, -12(sp)	! block 7
	flw	f9, -16(sp)	! block 7
	flw	f10, -20(sp)	! block 7
	flw	f11, -24(sp)	! block 7
	li	t0, 0	! block 7
	ret
beq_else.11530:
	fsqrt	f8, f0	! block 8
	mv	t0, s1	! block 8
	subi	sp, sp, 40	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, o_isinvert.2590	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 40	! block 8
	bne	t0, zero, beq_else.11531
	fneg	f8, f8	! block 9
	jal	zero, beq_cont.11532
beq_else.11531:
beq_cont.11532:
	flw	f0, -32(sp)	! block 11
	fsub	f0, f8, f0	! block 11
	finv	f1, f11	! block 11
	fmul	f0, f0, f1	! block 11
	lw	t0, -28(sp)	! block 11
	fsw	f0, 0(t0)	! block 11
	lw	s0, -4(sp)	! block 11
	lw	s1, -8(sp)	! block 11
	flw	f8, -12(sp)	! block 11
	flw	f9, -16(sp)	! block 11
	flw	f10, -20(sp)	! block 11
	flw	f11, -24(sp)	! block 11
	li	t0, 1	! block 11
	ret
beq_else.11527:
	lw	s0, -4(sp)	! block 3
	lw	s1, -8(sp)	! block 3
	flw	f8, -12(sp)	! block 3
	flw	f9, -16(sp)	! block 3
	flw	f10, -20(sp)	! block 3
	flw	f11, -24(sp)	! block 3
	li	t0, 0	! block 3
	ret
solver.2718:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	fsw	f8, -16(sp)	! block 1
	fsw	f9, -20(sp)	! block 1
	fsw	f10, -24(sp)	! block 1
	mv	s2, t1	! block 1
	mv	s1, t2	! block 1
	lw	t1, 16(t6)	! block 1
	sw	t1, -28(sp)	! block 1
	lw	t1, 12(t6)	! block 1
	sw	t1, -32(sp)	! block 1
	lw	t1, 8(t6)	! block 1
	sw	t1, -36(sp)	! block 1
	lw	t1, 4(t6)	! block 1
	slli	t0, t0, 2	! block 1
	add	t0, t1, t0	! block 1
	lw	s0, 0(t0)	! block 1
	flw	f8, 0(s1)	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_x.2602	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	fsub	f10, f8, f0	! block 1
	flw	f8, 4(s1)	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_y.2604	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	fsub	f9, f8, f0	! block 1
	flw	f8, 8(s1)	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_z.2606	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	fsub	f8, f8, f0	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_form.2586	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	li	t1, 1	! block 1
	bne	t0, t1, beq_else.11533
	lw	t6, -36(sp)	! block 2
	mv	t0, s0	! block 2
	mv	t1, s2	! block 2
	fmv	f0, f10	! block 2
	fmv	f1, f9	! block 2
	fmv	f2, f8	! block 2
	lw	s0, -4(sp)	! block 2
	lw	s1, -8(sp)	! block 2
	lw	s2, -12(sp)	! block 2
	flw	f8, -16(sp)	! block 2
	flw	f9, -20(sp)	! block 2
	flw	f10, -24(sp)	! block 2
	lw	tmp, 0(t6)	! block 2
	jalr	zero, tmp, 0	! block 2
beq_else.11533:
	li	t1, 2	! block 3
	bne	t0, t1, beq_else.11534
	lw	t6, -28(sp)	! block 4
	mv	t0, s0	! block 4
	mv	t1, s2	! block 4
	fmv	f0, f10	! block 4
	fmv	f1, f9	! block 4
	fmv	f2, f8	! block 4
	lw	s0, -4(sp)	! block 4
	lw	s1, -8(sp)	! block 4
	lw	s2, -12(sp)	! block 4
	flw	f8, -16(sp)	! block 4
	flw	f9, -20(sp)	! block 4
	flw	f10, -24(sp)	! block 4
	lw	tmp, 0(t6)	! block 4
	jalr	zero, tmp, 0	! block 4
beq_else.11534:
	lw	t6, -32(sp)	! block 5
	mv	t0, s0	! block 5
	mv	t1, s2	! block 5
	fmv	f0, f10	! block 5
	fmv	f1, f9	! block 5
	fmv	f2, f8	! block 5
	lw	s0, -4(sp)	! block 5
	lw	s1, -8(sp)	! block 5
	lw	s2, -12(sp)	! block 5
	flw	f8, -16(sp)	! block 5
	flw	f9, -20(sp)	! block 5
	flw	f10, -24(sp)	! block 5
	lw	tmp, 0(t6)	! block 5
	jalr	zero, tmp, 0	! block 5
solver_rect_fast.2722:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	fsw	f8, -16(sp)	! block 1
	fsw	f9, -20(sp)	! block 1
	fsw	f10, -24(sp)	! block 1
	fsw	f11, -28(sp)	! block 1
	mv	s2, t0	! block 1
	mv	s1, t1	! block 1
	mv	s0, t2	! block 1
	fmv	f10, f0	! block 1
	fmv	f9, f1	! block 1
	fmv	f8, f2	! block 1
	lw	t0, 4(t6)	! block 1
	sw	t0, -32(sp)	! block 1
	flw	f0, 0(s0)	! block 1
	fsub	f0, f0, f10	! block 1
	flw	f1, 4(s0)	! block 1
	fmul	f11, f0, f1	! block 1
	flw	f0, 4(s1)	! block 1
	fmul	f0, f0, f11	! block 1
	fadd	f0, f0, f9	! block 1
	fabs	f0, f0	! block 1
	fsw	f0, -36(sp)	! block 1
	mv	t0, s2	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_b.2596	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	flw	f1, -36(sp)	! block 1
	fless	t0, f1, f0	! block 1
	bne	t0, zero, beq_else.11535
	li	t0, 0	! block 2
	jal	zero, beq_cont.11536
beq_else.11535:
	flw	f0, 8(s1)	! block 3
	fmul	f0, f0, f11	! block 3
	fadd	f0, f0, f8	! block 3
	fabs	f0, f0	! block 3
	fsw	f0, -40(sp)	! block 3
	mv	t0, s2	! block 3
	subi	sp, sp, 48	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_c.2598	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 48	! block 3
	flw	f1, -40(sp)	! block 3
	fless	t0, f1, f0	! block 3
	bne	t0, zero, beq_else.11537
	li	t0, 0	! block 4
	jal	zero, beq_cont.11538
beq_else.11537:
	flw	f0, 4(s0)	! block 5
	fiszero	t0, f0	! block 5
	xori	t0, t0, 1	! block 5
beq_cont.11538:
beq_cont.11536:
	bne	t0, zero, beq_else.11539
	flw	f0, 8(s0)	! block 8
	fsub	f0, f0, f9	! block 8
	flw	f1, 12(s0)	! block 8
	fmul	f11, f0, f1	! block 8
	flw	f0, 0(s1)	! block 8
	fmul	f0, f0, f11	! block 8
	fadd	f0, f0, f10	! block 8
	fabs	f0, f0	! block 8
	fsw	f0, -44(sp)	! block 8
	mv	t0, s2	! block 8
	subi	sp, sp, 48	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, o_param_a.2594	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 48	! block 8
	flw	f1, -44(sp)	! block 8
	fless	t0, f1, f0	! block 8
	bne	t0, zero, beq_else.11540
	li	t0, 0	! block 10
	jal	zero, beq_cont.11541
beq_else.11540:
	flw	f0, 8(s1)	! block 11
	fmul	f0, f0, f11	! block 11
	fadd	f0, f0, f8	! block 11
	fabs	f0, f0	! block 11
	fsw	f0, -48(sp)	! block 11
	mv	t0, s2	! block 11
	subi	sp, sp, 56	! block 11
	sw	ra, 0(sp)	! block 11
	jal	ra, o_param_c.2598	! block 11
	lw	ra, 0(sp)	! block 11
	addi	sp, sp, 56	! block 11
	flw	f1, -48(sp)	! block 11
	fless	t0, f1, f0	! block 11
	bne	t0, zero, beq_else.11542
	li	t0, 0	! block 12
	jal	zero, beq_cont.11543
beq_else.11542:
	flw	f0, 12(s0)	! block 13
	fiszero	t0, f0	! block 13
	xori	t0, t0, 1	! block 13
beq_cont.11543:
beq_cont.11541:
	bne	t0, zero, beq_else.11544
	flw	f0, 16(s0)	! block 16
	fsub	f0, f0, f8	! block 16
	flw	f1, 20(s0)	! block 16
	fmul	f8, f0, f1	! block 16
	flw	f0, 0(s1)	! block 16
	fmul	f0, f0, f8	! block 16
	fadd	f0, f0, f10	! block 16
	fabs	f10, f0	! block 16
	mv	t0, s2	! block 16
	subi	sp, sp, 56	! block 16
	sw	ra, 0(sp)	! block 16
	jal	ra, o_param_a.2594	! block 16
	lw	ra, 0(sp)	! block 16
	addi	sp, sp, 56	! block 16
	fless	t0, f10, f0	! block 16
	bne	t0, zero, beq_else.11545
	li	t0, 0	! block 18
	jal	zero, beq_cont.11546
beq_else.11545:
	flw	f0, 4(s1)	! block 19
	fmul	f0, f0, f8	! block 19
	fadd	f0, f0, f9	! block 19
	fabs	f9, f0	! block 19
	mv	t0, s2	! block 19
	subi	sp, sp, 56	! block 19
	sw	ra, 0(sp)	! block 19
	jal	ra, o_param_b.2596	! block 19
	lw	ra, 0(sp)	! block 19
	addi	sp, sp, 56	! block 19
	fless	t0, f9, f0	! block 19
	bne	t0, zero, beq_else.11547
	li	t0, 0	! block 20
	jal	zero, beq_cont.11548
beq_else.11547:
	flw	f0, 20(s0)	! block 21
	fiszero	t0, f0	! block 21
	xori	t0, t0, 1	! block 21
beq_cont.11548:
beq_cont.11546:
	bne	t0, zero, beq_else.11549
	lw	s0, -4(sp)	! block 24
	lw	s1, -8(sp)	! block 24
	lw	s2, -12(sp)	! block 24
	flw	f8, -16(sp)	! block 24
	flw	f9, -20(sp)	! block 24
	flw	f10, -24(sp)	! block 24
	flw	f11, -28(sp)	! block 24
	li	t0, 0	! block 24
	ret
beq_else.11549:
	lw	t0, -32(sp)	! block 25
	fsw	f8, 0(t0)	! block 25
	lw	s0, -4(sp)	! block 25
	lw	s1, -8(sp)	! block 25
	lw	s2, -12(sp)	! block 25
	flw	f8, -16(sp)	! block 25
	flw	f9, -20(sp)	! block 25
	flw	f10, -24(sp)	! block 25
	flw	f11, -28(sp)	! block 25
	li	t0, 3	! block 25
	ret
beq_else.11544:
	lw	t0, -32(sp)	! block 17
	fsw	f11, 0(t0)	! block 17
	lw	s0, -4(sp)	! block 17
	lw	s1, -8(sp)	! block 17
	lw	s2, -12(sp)	! block 17
	flw	f8, -16(sp)	! block 17
	flw	f9, -20(sp)	! block 17
	flw	f10, -24(sp)	! block 17
	flw	f11, -28(sp)	! block 17
	li	t0, 2	! block 17
	ret
beq_else.11539:
	lw	t0, -32(sp)	! block 9
	fsw	f11, 0(t0)	! block 9
	lw	s0, -4(sp)	! block 9
	lw	s1, -8(sp)	! block 9
	lw	s2, -12(sp)	! block 9
	flw	f8, -16(sp)	! block 9
	flw	f9, -20(sp)	! block 9
	flw	f10, -24(sp)	! block 9
	flw	f11, -28(sp)	! block 9
	li	t0, 1	! block 9
	ret
solver_surface_fast.2729:
	lw	t2, 4(t6)	! block 1
	flw	f3, 0(t1)	! block 1
	fisneg	t0, f3	! block 1
	bne	t0, zero, beq_else.11550
	li	t0, 0	! block 2
	ret
beq_else.11550:
	flw	f3, 4(t1)	! block 3
	fmul	f3, f3, f0	! block 3
	flw	f0, 8(t1)	! block 3
	fmul	f0, f0, f1	! block 3
	fadd	f1, f3, f0	! block 3
	flw	f0, 12(t1)	! block 3
	fmul	f0, f0, f2	! block 3
	fadd	f0, f1, f0	! block 3
	fsw	f0, 0(t2)	! block 3
	li	t0, 1	! block 3
	ret
solver_second_fast.2735:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	fsw	f8, -12(sp)	! block 1
	fsw	f9, -16(sp)	! block 1
	fsw	f10, -20(sp)	! block 1
	mv	s1, t0	! block 1
	mv	s0, t1	! block 1
	lw	t0, 4(t6)	! block 1
	sw	t0, -24(sp)	! block 1
	flw	f9, 0(s0)	! block 1
	fiszero	t0, f9	! block 1
	bne	t0, zero, beq_else.11551
	flw	f3, 4(s0)	! block 2
	fmul	f3, f3, f0	! block 2
	flw	f4, 8(s0)	! block 2
	fmul	f4, f4, f1	! block 2
	fadd	f3, f3, f4	! block 2
	flw	f4, 12(s0)	! block 2
	fmul	f4, f4, f2	! block 2
	fadd	f10, f3, f4	! block 2
	mv	t0, s1	! block 2
	subi	sp, sp, 32	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, quadratic.2699	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 32	! block 2
	fmv	f8, f0	! block 2
	mv	t0, s1	! block 2
	subi	sp, sp, 32	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, o_form.2586	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 32	! block 2
	li	t1, 3	! block 2
	bne	t0, t1, beq_else.11552
	la	tmp, l.6251
	flw	f0, 0(tmp)	! block 4
	fsub	f8, f8, f0	! block 4
	jal	zero, beq_cont.11553
beq_else.11552:
beq_cont.11553:
	fsqr	f0, f10	! block 6
	fmul	f1, f9, f8	! block 6
	fsub	f8, f0, f1	! block 6
	fispos	t0, f8	! block 6
	bne	t0, zero, beq_else.11554
	lw	s0, -4(sp)	! block 7
	lw	s1, -8(sp)	! block 7
	flw	f8, -12(sp)	! block 7
	flw	f9, -16(sp)	! block 7
	flw	f10, -20(sp)	! block 7
	li	t0, 0	! block 7
	ret
beq_else.11554:
	mv	t0, s1	! block 8
	subi	sp, sp, 32	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, o_isinvert.2590	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 32	! block 8
	bne	t0, zero, beq_else.11555
	fsqrt	f0, f8	! block 9
	fsub	f0, f10, f0	! block 9
	flw	f1, 16(s0)	! block 9
	fmul	f0, f0, f1	! block 9
	lw	t0, -24(sp)	! block 9
	fsw	f0, 0(t0)	! block 9
	jal	zero, beq_cont.11556
beq_else.11555:
	fsqrt	f0, f8	! block 10
	fadd	f0, f0, f10	! block 10
	flw	f1, 16(s0)	! block 10
	fmul	f0, f0, f1	! block 10
	lw	t0, -24(sp)	! block 10
	fsw	f0, 0(t0)	! block 10
beq_cont.11556:
	lw	s0, -4(sp)	! block 11
	lw	s1, -8(sp)	! block 11
	flw	f8, -12(sp)	! block 11
	flw	f9, -16(sp)	! block 11
	flw	f10, -20(sp)	! block 11
	li	t0, 1	! block 11
	ret
beq_else.11551:
	lw	s0, -4(sp)	! block 3
	lw	s1, -8(sp)	! block 3
	flw	f8, -12(sp)	! block 3
	flw	f9, -16(sp)	! block 3
	flw	f10, -20(sp)	! block 3
	li	t0, 0	! block 3
	ret
solver_fast.2741:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	fsw	f8, -12(sp)	! block 1
	fsw	f9, -16(sp)	! block 1
	fsw	f10, -20(sp)	! block 1
	sw	t0, -24(sp)	! block 1
	sw	t1, -28(sp)	! block 1
	mv	s1, t2	! block 1
	lw	t0, 16(t6)	! block 1
	sw	t0, -32(sp)	! block 1
	lw	t0, 12(t6)	! block 1
	sw	t0, -36(sp)	! block 1
	lw	t0, 8(t6)	! block 1
	sw	t0, -40(sp)	! block 1
	lw	t1, 4(t6)	! block 1
	lw	t0, -24(sp)	! block 1
	slli	t0, t0, 2	! block 1
	add	t0, t1, t0	! block 1
	lw	s0, 0(t0)	! block 1
	flw	f8, 0(s1)	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_x.2602	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	fsub	f10, f8, f0	! block 1
	flw	f8, 4(s1)	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_y.2604	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	fsub	f9, f8, f0	! block 1
	flw	f8, 8(s1)	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_z.2606	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	fsub	f8, f8, f0	! block 1
	lw	t0, -28(sp)	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, d_const.2647	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	lw	t1, -24(sp)	! block 1
	slli	t1, t1, 2	! block 1
	add	t0, t0, t1	! block 1
	lw	s1, 0(t0)	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_form.2586	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	li	t1, 1	! block 1
	bne	t0, t1, beq_else.11557
	lw	t0, -28(sp)	! block 2
	subi	sp, sp, 48	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, d_vec.2645	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 48	! block 2
	mv	t1, t0	! block 2
	lw	t6, -40(sp)	! block 2
	mv	t0, s0	! block 2
	mv	t2, s1	! block 2
	fmv	f0, f10	! block 2
	fmv	f1, f9	! block 2
	fmv	f2, f8	! block 2
	lw	s0, -4(sp)	! block 2
	lw	s1, -8(sp)	! block 2
	flw	f8, -12(sp)	! block 2
	flw	f9, -16(sp)	! block 2
	flw	f10, -20(sp)	! block 2
	lw	tmp, 0(t6)	! block 2
	jalr	zero, tmp, 0	! block 2
beq_else.11557:
	li	t1, 2	! block 3
	bne	t0, t1, beq_else.11558
	lw	t6, -32(sp)	! block 4
	mv	t0, s0	! block 4
	mv	t1, s1	! block 4
	fmv	f0, f10	! block 4
	fmv	f1, f9	! block 4
	fmv	f2, f8	! block 4
	lw	s0, -4(sp)	! block 4
	lw	s1, -8(sp)	! block 4
	flw	f8, -12(sp)	! block 4
	flw	f9, -16(sp)	! block 4
	flw	f10, -20(sp)	! block 4
	lw	tmp, 0(t6)	! block 4
	jalr	zero, tmp, 0	! block 4
beq_else.11558:
	lw	t6, -36(sp)	! block 5
	mv	t0, s0	! block 5
	mv	t1, s1	! block 5
	fmv	f0, f10	! block 5
	fmv	f1, f9	! block 5
	fmv	f2, f8	! block 5
	lw	s0, -4(sp)	! block 5
	lw	s1, -8(sp)	! block 5
	flw	f8, -12(sp)	! block 5
	flw	f9, -16(sp)	! block 5
	flw	f10, -20(sp)	! block 5
	lw	tmp, 0(t6)	! block 5
	jalr	zero, tmp, 0	! block 5
solver_surface_fast2.2745:
	mv	t4, s0	! block 1
	mv	t3, t6	! block 1
	lw	t3, 4(t3)	! block 1
	flw	f0, 0(t1)	! block 1
	fisneg	t0, f0	! block 1
	bne	t0, zero, beq_else.11559
	mv	s0, t4	! block 2
	li	t0, 0	! block 2
	ret
beq_else.11559:
	flw	f1, 0(t1)	! block 3
	flw	f0, 12(t2)	! block 3
	fmul	f0, f1, f0	! block 3
	fsw	f0, 0(t3)	! block 3
	mv	s0, t4	! block 3
	li	t0, 1	! block 3
	ret
solver_second_fast2.2752:
	sw	s0, -4(sp)	! block 1
	fsw	f8, -8(sp)	! block 1
	fsw	f9, -12(sp)	! block 1
	mv	s0, t1	! block 1
	lw	t1, 4(t6)	! block 1
	sw	t1, -16(sp)	! block 1
	flw	f4, 0(s0)	! block 1
	fiszero	t1, f4	! block 1
	bne	t1, zero, beq_else.11560
	flw	f3, 4(s0)	! block 2
	fmul	f0, f3, f0	! block 2
	flw	f3, 8(s0)	! block 2
	fmul	f1, f3, f1	! block 2
	fadd	f0, f0, f1	! block 2
	flw	f1, 12(s0)	! block 2
	fmul	f1, f1, f2	! block 2
	fadd	f8, f0, f1	! block 2
	flw	f1, 12(t2)	! block 2
	fsqr	f0, f8	! block 2
	fmul	f1, f4, f1	! block 2
	fsub	f9, f0, f1	! block 2
	fispos	t1, f9	! block 2
	bne	t1, zero, beq_else.11561
	lw	s0, -4(sp)	! block 4
	flw	f8, -8(sp)	! block 4
	flw	f9, -12(sp)	! block 4
	li	t0, 0	! block 4
	ret
beq_else.11561:
	subi	sp, sp, 24	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, o_isinvert.2590	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 24	! block 5
	bne	t0, zero, beq_else.11562
	fsqrt	f0, f9	! block 6
	fsub	f0, f8, f0	! block 6
	flw	f1, 16(s0)	! block 6
	fmul	f0, f0, f1	! block 6
	lw	t0, -16(sp)	! block 6
	fsw	f0, 0(t0)	! block 6
	jal	zero, beq_cont.11563
beq_else.11562:
	fsqrt	f0, f9	! block 7
	fadd	f0, f0, f8	! block 7
	flw	f1, 16(s0)	! block 7
	fmul	f0, f0, f1	! block 7
	lw	t0, -16(sp)	! block 7
	fsw	f0, 0(t0)	! block 7
beq_cont.11563:
	lw	s0, -4(sp)	! block 8
	flw	f8, -8(sp)	! block 8
	flw	f9, -12(sp)	! block 8
	li	t0, 1	! block 8
	ret
beq_else.11560:
	lw	s0, -4(sp)	! block 3
	flw	f8, -8(sp)	! block 3
	flw	f9, -12(sp)	! block 3
	li	t0, 0	! block 3
	ret
solver_fast2.2759:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	fsw	f8, -16(sp)	! block 1
	fsw	f9, -20(sp)	! block 1
	fsw	f10, -24(sp)	! block 1
	mv	s2, t0	! block 1
	sw	t1, -28(sp)	! block 1
	lw	t0, 16(t6)	! block 1
	sw	t0, -32(sp)	! block 1
	lw	t0, 12(t6)	! block 1
	sw	t0, -36(sp)	! block 1
	lw	t0, 8(t6)	! block 1
	sw	t0, -40(sp)	! block 1
	lw	t1, 4(t6)	! block 1
	slli	t0, s2, 2	! block 1
	add	t0, t1, t0	! block 1
	lw	s1, 0(t0)	! block 1
	mv	t0, s1	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_ctbl.2624	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	mv	s0, t0	! block 1
	flw	f10, 0(s0)	! block 1
	flw	f9, 4(s0)	! block 1
	flw	f8, 8(s0)	! block 1
	lw	t0, -28(sp)	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, d_const.2647	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	slli	t1, s2, 2	! block 1
	add	t0, t0, t1	! block 1
	lw	s2, 0(t0)	! block 1
	mv	t0, s1	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_form.2586	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	li	t1, 1	! block 1
	bne	t0, t1, beq_else.11564
	lw	t0, -28(sp)	! block 2
	subi	sp, sp, 48	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, d_vec.2645	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 48	! block 2
	mv	t1, t0	! block 2
	lw	t6, -40(sp)	! block 2
	mv	t0, s1	! block 2
	mv	t2, s2	! block 2
	fmv	f0, f10	! block 2
	fmv	f1, f9	! block 2
	fmv	f2, f8	! block 2
	lw	s0, -4(sp)	! block 2
	lw	s1, -8(sp)	! block 2
	lw	s2, -12(sp)	! block 2
	flw	f8, -16(sp)	! block 2
	flw	f9, -20(sp)	! block 2
	flw	f10, -24(sp)	! block 2
	lw	tmp, 0(t6)	! block 2
	jalr	zero, tmp, 0	! block 2
beq_else.11564:
	li	t1, 2	! block 3
	bne	t0, t1, beq_else.11565
	lw	t6, -32(sp)	! block 4
	mv	t0, s1	! block 4
	mv	t1, s2	! block 4
	mv	t2, s0	! block 4
	fmv	f0, f10	! block 4
	fmv	f1, f9	! block 4
	fmv	f2, f8	! block 4
	lw	s0, -4(sp)	! block 4
	lw	s1, -8(sp)	! block 4
	lw	s2, -12(sp)	! block 4
	flw	f8, -16(sp)	! block 4
	flw	f9, -20(sp)	! block 4
	flw	f10, -24(sp)	! block 4
	lw	tmp, 0(t6)	! block 4
	jalr	zero, tmp, 0	! block 4
beq_else.11565:
	lw	t6, -36(sp)	! block 5
	mv	t0, s1	! block 5
	mv	t1, s2	! block 5
	mv	t2, s0	! block 5
	fmv	f0, f10	! block 5
	fmv	f1, f9	! block 5
	fmv	f2, f8	! block 5
	lw	s0, -4(sp)	! block 5
	lw	s1, -8(sp)	! block 5
	lw	s2, -12(sp)	! block 5
	flw	f8, -16(sp)	! block 5
	flw	f9, -20(sp)	! block 5
	flw	f10, -24(sp)	! block 5
	lw	tmp, 0(t6)	! block 5
	jalr	zero, tmp, 0	! block 5
setup_rect_table.2762:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	mv	s0, t0	! block 1
	mv	s1, t1	! block 1
	li	t0, 6	! block 1
	la	tmp, l.6269
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	sw	t0, -16(sp)	! block 1
	flw	f0, 0(s0)	! block 1
	fiszero	t0, f0	! block 1
	bne	t0, zero, beq_else.11566
	mv	t0, s1	! block 2
	subi	sp, sp, 24	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, o_isinvert.2590	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 24	! block 2
	flw	f0, 0(s0)	! block 2
	fisneg	t1, f0	! block 2
	xor	s2, t0, t1	! block 2
	mv	t0, s1	! block 2
	subi	sp, sp, 24	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, o_param_a.2594	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 24	! block 2
	mv	t0, s2	! block 2
	subi	sp, sp, 24	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, fneg_cond.2540	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 24	! block 2
	lw	t0, -16(sp)	! block 2
	fsw	f0, 0(t0)	! block 2
	la	tmp, l.6251
	flw	f0, 0(tmp)	! block 2
	flw	f1, 0(s0)	! block 2
	finv	f1, f1	! block 2
	fmul	f0, f0, f1	! block 2
	lw	t0, -16(sp)	! block 2
	fsw	f0, 4(t0)	! block 2
	jal	zero, beq_cont.11567
beq_else.11566:
	la	tmp, l.6269
	flw	f0, 0(tmp)	! block 3
	lw	t0, -16(sp)	! block 3
	fsw	f0, 4(t0)	! block 3
beq_cont.11567:
	flw	f0, 4(s0)	! block 4
	fiszero	t0, f0	! block 4
	bne	t0, zero, beq_else.11568
	mv	t0, s1	! block 5
	subi	sp, sp, 24	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, o_isinvert.2590	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 24	! block 5
	flw	f0, 4(s0)	! block 5
	fisneg	t1, f0	! block 5
	xor	s2, t0, t1	! block 5
	mv	t0, s1	! block 5
	subi	sp, sp, 24	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, o_param_b.2596	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 24	! block 5
	mv	t0, s2	! block 5
	subi	sp, sp, 24	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, fneg_cond.2540	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 24	! block 5
	lw	t0, -16(sp)	! block 5
	fsw	f0, 8(t0)	! block 5
	la	tmp, l.6251
	flw	f0, 0(tmp)	! block 5
	flw	f1, 4(s0)	! block 5
	finv	f1, f1	! block 5
	fmul	f0, f0, f1	! block 5
	lw	t0, -16(sp)	! block 5
	fsw	f0, 12(t0)	! block 5
	jal	zero, beq_cont.11569
beq_else.11568:
	la	tmp, l.6269
	flw	f0, 0(tmp)	! block 6
	lw	t0, -16(sp)	! block 6
	fsw	f0, 12(t0)	! block 6
beq_cont.11569:
	flw	f0, 8(s0)	! block 7
	fiszero	t0, f0	! block 7
	bne	t0, zero, beq_else.11570
	mv	t0, s1	! block 8
	subi	sp, sp, 24	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, o_isinvert.2590	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 24	! block 8
	flw	f0, 8(s0)	! block 8
	fisneg	t1, f0	! block 8
	xor	s2, t0, t1	! block 8
	mv	t0, s1	! block 8
	subi	sp, sp, 24	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, o_param_c.2598	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 24	! block 8
	mv	t0, s2	! block 8
	subi	sp, sp, 24	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, fneg_cond.2540	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 24	! block 8
	lw	t0, -16(sp)	! block 8
	fsw	f0, 16(t0)	! block 8
	la	tmp, l.6251
	flw	f0, 0(tmp)	! block 8
	flw	f1, 8(s0)	! block 8
	finv	f1, f1	! block 8
	fmul	f0, f0, f1	! block 8
	lw	t0, -16(sp)	! block 8
	fsw	f0, 20(t0)	! block 8
	jal	zero, beq_cont.11571
beq_else.11570:
	la	tmp, l.6269
	flw	f0, 0(tmp)	! block 9
	lw	t0, -16(sp)	! block 9
	fsw	f0, 20(t0)	! block 9
beq_cont.11571:
	lw	s0, -4(sp)	! block 10
	lw	s1, -8(sp)	! block 10
	lw	s2, -12(sp)	! block 10
	lw	t0, -16(sp)	! block 10
	ret
setup_surface_table.2765:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	fsw	f8, -12(sp)	! block 1
	fsw	f9, -16(sp)	! block 1
	mv	s1, t0	! block 1
	mv	s0, t1	! block 1
	li	t0, 4	! block 1
	la	tmp, l.6269
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	sw	t0, -20(sp)	! block 1
	flw	f8, 0(s1)	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_a.2594	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	fmul	f8, f8, f0	! block 1
	flw	f9, 4(s1)	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_b.2596	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	fmul	f0, f9, f0	! block 1
	fadd	f8, f8, f0	! block 1
	flw	f9, 8(s1)	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_c.2598	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	fmul	f0, f9, f0	! block 1
	fadd	f8, f8, f0	! block 1
	fispos	t0, f8	! block 1
	bne	t0, zero, beq_else.11572
	la	tmp, l.6269
	flw	f0, 0(tmp)	! block 2
	lw	t0, -20(sp)	! block 2
	fsw	f0, 0(t0)	! block 2
	jal	zero, beq_cont.11573
beq_else.11572:
	la	tmp, l.6298
	flw	f0, 0(tmp)	! block 3
	finv	f1, f8	! block 3
	fmul	f0, f0, f1	! block 3
	lw	t0, -20(sp)	! block 3
	fsw	f0, 0(t0)	! block 3
	mv	t0, s0	! block 3
	subi	sp, sp, 24	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_a.2594	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 24	! block 3
	finv	f1, f8	! block 3
	fmul	f0, f0, f1	! block 3
	fneg	f0, f0	! block 3
	lw	t0, -20(sp)	! block 3
	fsw	f0, 4(t0)	! block 3
	mv	t0, s0	! block 3
	subi	sp, sp, 24	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_b.2596	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 24	! block 3
	finv	f1, f8	! block 3
	fmul	f0, f0, f1	! block 3
	fneg	f0, f0	! block 3
	lw	t0, -20(sp)	! block 3
	fsw	f0, 8(t0)	! block 3
	mv	t0, s0	! block 3
	subi	sp, sp, 24	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_c.2598	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 24	! block 3
	finv	f1, f8	! block 3
	fmul	f0, f0, f1	! block 3
	fneg	f0, f0	! block 3
	lw	t0, -20(sp)	! block 3
	fsw	f0, 12(t0)	! block 3
beq_cont.11573:
	lw	s0, -4(sp)	! block 4
	lw	s1, -8(sp)	! block 4
	flw	f8, -12(sp)	! block 4
	flw	f9, -16(sp)	! block 4
	lw	t0, -20(sp)	! block 4
	ret
setup_second_table.2768:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	fsw	f8, -12(sp)	! block 1
	fsw	f9, -16(sp)	! block 1
	fsw	f10, -20(sp)	! block 1
	fsw	f11, -24(sp)	! block 1
	fsw	f12, -28(sp)	! block 1
	fsw	f13, -32(sp)	! block 1
	mv	s0, t0	! block 1
	mv	s1, t1	! block 1
	li	t0, 5	! block 1
	la	tmp, l.6269
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	sw	t0, -36(sp)	! block 1
	flw	f0, 0(s0)	! block 1
	flw	f1, 4(s0)	! block 1
	flw	f2, 8(s0)	! block 1
	mv	t0, s1	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, quadratic.2699	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	fmv	f8, f0	! block 1
	flw	f9, 0(s0)	! block 1
	mv	t0, s1	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_a.2594	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	fmul	f0, f9, f0	! block 1
	fneg	f13, f0	! block 1
	flw	f9, 4(s0)	! block 1
	mv	t0, s1	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_b.2596	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	fmul	f0, f9, f0	! block 1
	fneg	f11, f0	! block 1
	flw	f9, 8(s0)	! block 1
	mv	t0, s1	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_c.2598	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	fmul	f0, f9, f0	! block 1
	fneg	f9, f0	! block 1
	lw	t0, -36(sp)	! block 1
	fsw	f8, 0(t0)	! block 1
	mv	t0, s1	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_isrot.2592	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	bne	t0, zero, beq_else.11574
	lw	t0, -36(sp)	! block 2
	fsw	f13, 4(t0)	! block 2
	lw	t0, -36(sp)	! block 2
	fsw	f11, 8(t0)	! block 2
	lw	t0, -36(sp)	! block 2
	fsw	f9, 12(t0)	! block 2
	jal	zero, beq_cont.11575
beq_else.11574:
	flw	f10, 8(s0)	! block 3
	mv	t0, s1	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_r2.2620	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
	fmul	f10, f10, f0	! block 3
	flw	f12, 4(s0)	! block 3
	mv	t0, s1	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_r3.2622	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
	fmul	f0, f12, f0	! block 3
	fadd	f0, f10, f0	! block 3
	fhalf	f0, f0	! block 3
	fsub	f0, f13, f0	! block 3
	lw	t0, -36(sp)	! block 3
	fsw	f0, 4(t0)	! block 3
	flw	f10, 8(s0)	! block 3
	mv	t0, s1	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_r1.2618	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
	fmul	f12, f10, f0	! block 3
	flw	f10, 0(s0)	! block 3
	mv	t0, s1	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_r3.2622	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
	fmul	f0, f10, f0	! block 3
	fadd	f0, f12, f0	! block 3
	fhalf	f0, f0	! block 3
	fsub	f0, f11, f0	! block 3
	lw	t0, -36(sp)	! block 3
	fsw	f0, 8(t0)	! block 3
	flw	f10, 4(s0)	! block 3
	mv	t0, s1	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_r1.2618	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
	fmul	f10, f10, f0	! block 3
	flw	f11, 0(s0)	! block 3
	mv	t0, s1	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_r2.2620	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
	fmul	f0, f11, f0	! block 3
	fadd	f0, f10, f0	! block 3
	fhalf	f0, f0	! block 3
	fsub	f0, f9, f0	! block 3
	lw	t0, -36(sp)	! block 3
	fsw	f0, 12(t0)	! block 3
beq_cont.11575:
	fiszero	t0, f8	! block 4
	bne	t0, zero, beq_else.11576
	la	tmp, l.6251
	flw	f0, 0(tmp)	! block 5
	finv	f1, f8	! block 5
	fmul	f0, f0, f1	! block 5
	lw	t0, -36(sp)	! block 5
	fsw	f0, 16(t0)	! block 5
	jal	zero, beq_cont.11577
beq_else.11576:
beq_cont.11577:
	lw	s0, -4(sp)	! block 7
	lw	s1, -8(sp)	! block 7
	flw	f8, -12(sp)	! block 7
	flw	f9, -16(sp)	! block 7
	flw	f10, -20(sp)	! block 7
	flw	f11, -24(sp)	! block 7
	flw	f12, -28(sp)	! block 7
	flw	f13, -32(sp)	! block 7
	lw	t0, -36(sp)	! block 7
	ret
iter_setup_dirvec_constants.2771:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	lw	t2, 4(t6)	! block 1
	sw	t2, -16(sp)	! block 1
	mv	s2, t0	! block 1
	mv	s0, t1	! block 1
loop.6605:
	blt	s0, zero, bge_else.11578
	slli	t1, s0, 2	! block 3
	lw	t0, -16(sp)	! block 3
	add	t0, t0, t1	! block 3
	lw	s1, 0(t0)	! block 3
	mv	t0, s2	! block 3
	subi	sp, sp, 24	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, d_const.2647	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 24	! block 3
	sw	t0, -20(sp)	! block 3
	mv	t0, s2	! block 3
	subi	sp, sp, 24	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, d_vec.2645	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 24	! block 3
	sw	t0, -24(sp)	! block 3
	mv	t0, s1	! block 3
	subi	sp, sp, 32	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_form.2586	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 32	! block 3
	li	t1, 1	! block 3
	bne	t0, t1, beq_else.11579
	lw	t0, -24(sp)	! block 5
	mv	t1, s1	! block 5
	subi	sp, sp, 32	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, setup_rect_table.2762	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 32	! block 5
	slli	t2, s0, 2	! block 5
	lw	t1, -20(sp)	! block 5
	add	t1, t1, t2	! block 5
	sw	t0, 0(t1)	! block 5
	jal	zero, beq_cont.11580
beq_else.11579:
	li	t1, 2	! block 6
	bne	t0, t1, beq_else.11581
	lw	t0, -24(sp)	! block 7
	mv	t1, s1	! block 7
	subi	sp, sp, 32	! block 7
	sw	ra, 0(sp)	! block 7
	jal	ra, setup_surface_table.2765	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 32	! block 7
	slli	t2, s0, 2	! block 7
	lw	t1, -20(sp)	! block 7
	add	t1, t1, t2	! block 7
	sw	t0, 0(t1)	! block 7
	jal	zero, beq_cont.11582
beq_else.11581:
	lw	t0, -24(sp)	! block 8
	mv	t1, s1	! block 8
	subi	sp, sp, 32	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, setup_second_table.2768	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 32	! block 8
	slli	t2, s0, 2	! block 8
	lw	t1, -20(sp)	! block 8
	add	t1, t1, t2	! block 8
	sw	t0, 0(t1)	! block 8
beq_cont.11582:
beq_cont.11580:
	subi	t0, s0, 1	! block 10
	mv	t1, s2	! block 10
	mv	s2, t1	! block 10
	mv	s0, t0	! block 10
	beq zero, zero, 	loop.6605
bge_else.11578:
	lw	s0, -4(sp)	! block 4
	lw	s1, -8(sp)	! block 4
	lw	s2, -12(sp)	! block 4
	ret
setup_dirvec_constants.2774:
	mv	t2, s0	! block 1
	lw	t1, 8(t6)	! block 1
	lw	t6, 4(t6)	! block 1
	lw	t1, 0(t1)	! block 1
	subi	t1, t1, 1	! block 1
	mv	s0, t2	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	zero, tmp, 0	! block 1
setup_startp_constants.2776:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	fsw	f8, -16(sp)	! block 1
	lw	t2, 4(t6)	! block 1
	sw	t2, -20(sp)	! block 1
	mv	s2, t0	! block 1
	sw	t1, -24(sp)	! block 1
loop.6613:
	lw	t0, -24(sp)	! block 2
	blt	t0, zero, bge_else.11583
	lw	t0, -24(sp)	! block 3
	slli	t1, t0, 2	! block 3
	lw	t0, -20(sp)	! block 3
	add	t0, t0, t1	! block 3
	lw	s1, 0(t0)	! block 3
	mv	t0, s1	! block 3
	subi	sp, sp, 32	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_ctbl.2624	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 32	! block 3
	mv	s0, t0	! block 3
	mv	t0, s1	! block 3
	subi	sp, sp, 32	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_form.2586	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 32	! block 3
	sw	t0, -28(sp)	! block 3
	flw	f8, 0(s2)	! block 3
	mv	t0, s1	! block 3
	subi	sp, sp, 32	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_x.2602	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 32	! block 3
	fsub	f0, f8, f0	! block 3
	fsw	f0, 0(s0)	! block 3
	flw	f8, 4(s2)	! block 3
	mv	t0, s1	! block 3
	subi	sp, sp, 32	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_y.2604	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 32	! block 3
	fsub	f0, f8, f0	! block 3
	fsw	f0, 4(s0)	! block 3
	flw	f8, 8(s2)	! block 3
	mv	t0, s1	! block 3
	subi	sp, sp, 32	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_z.2606	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 32	! block 3
	fsub	f0, f8, f0	! block 3
	fsw	f0, 8(s0)	! block 3
	li	t0, 2	! block 3
	lw	t1, -28(sp)	! block 3
	bne	t1, t0, beq_else.11584
	mv	t0, s1	! block 5
	subi	sp, sp, 32	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, o_param_abc.2600	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 32	! block 5
	flw	f0, 0(s0)	! block 5
	flw	f1, 4(s0)	! block 5
	flw	f2, 8(s0)	! block 5
	subi	sp, sp, 32	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, veciprod2.2565	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 32	! block 5
	fsw	f0, 12(s0)	! block 5
	jal	zero, beq_cont.11585
beq_else.11584:
	lw	t1, -28(sp)	! block 6
	blt	t0, t1, bge_else.11586
	jal	zero, bge_cont.11587
bge_else.11586:
	flw	f0, 0(s0)	! block 8
	flw	f1, 4(s0)	! block 8
	flw	f2, 8(s0)	! block 8
	mv	t0, s1	! block 8
	subi	sp, sp, 32	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, quadratic.2699	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 32	! block 8
	li	t0, 3	! block 8
	lw	t1, -28(sp)	! block 8
	bne	t1, t0, beq_else.11588
	la	tmp, l.6251
	flw	f1, 0(tmp)	! block 9
	fsub	f0, f0, f1	! block 9
	jal	zero, beq_cont.11589
beq_else.11588:
beq_cont.11589:
	fsw	f0, 12(s0)	! block 11
bge_cont.11587:
beq_cont.11585:
	lw	t0, -24(sp)	! block 13
	subi	t1, t0, 1	! block 13
	mv	t0, s2	! block 13
	mv	s2, t0	! block 13
	sw	t1, -24(sp)	! block 13
	beq zero, zero, 	loop.6613
bge_else.11583:
	lw	s0, -4(sp)	! block 4
	lw	s1, -8(sp)	! block 4
	lw	s2, -12(sp)	! block 4
	flw	f8, -16(sp)	! block 4
	ret
setup_startp.2779:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	mv	s0, t0	! block 1
	lw	t0, 12(t6)	! block 1
	lw	s1, 8(t6)	! block 1
	lw	s2, 4(t6)	! block 1
	mv	t1, s0	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, veccpy.2556	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	lw	t0, 0(s2)	! block 1
	subi	t1, t0, 1	! block 1
	mv	t6, s1	! block 1
	mv	t0, s0	! block 1
	lw	s0, -4(sp)	! block 1
	lw	s1, -8(sp)	! block 1
	lw	s2, -12(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	zero, tmp, 0	! block 1
is_rect_outside.2781:
	sw	s0, -4(sp)	! block 1
	fsw	f8, -8(sp)	! block 1
	mv	s0, t0	! block 1
	fmv	f8, f1	! block 1
	fsw	f2, -12(sp)	! block 1
	fabs	f0, f0	! block 1
	fsw	f0, -16(sp)	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_a.2594	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	flw	f1, -16(sp)	! block 1
	fless	t0, f1, f0	! block 1
	bne	t0, zero, beq_else.11590
	li	t0, 0	! block 2
	jal	zero, beq_cont.11591
beq_else.11590:
	fabs	f8, f8	! block 3
	mv	t0, s0	! block 3
	subi	sp, sp, 24	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_b.2596	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 24	! block 3
	fless	t0, f8, f0	! block 3
	bne	t0, zero, beq_else.11592
	li	t0, 0	! block 4
	jal	zero, beq_cont.11593
beq_else.11592:
	flw	f0, -12(sp)	! block 5
	fabs	f8, f0	! block 5
	mv	t0, s0	! block 5
	subi	sp, sp, 24	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, o_param_c.2598	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 24	! block 5
	fless	t0, f8, f0	! block 5
beq_cont.11593:
beq_cont.11591:
	bne	t0, zero, beq_else.11594
	mv	t0, s0	! block 8
	subi	sp, sp, 24	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, o_isinvert.2590	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 24	! block 8
	lw	s0, -4(sp)	! block 8
	flw	f8, -8(sp)	! block 8
	xori	t0, t0, 1	! block 8
	ret
beq_else.11594:
	mv	t0, s0	! block 9
	lw	s0, -4(sp)	! block 9
	flw	f8, -8(sp)	! block 9
	jal	zero, o_isinvert.2590	! block 9
is_plane_outside.2786:
	sw	s0, -4(sp)	! block 1
	fsw	f8, -8(sp)	! block 1
	fsw	f9, -12(sp)	! block 1
	fsw	f10, -16(sp)	! block 1
	mv	s0, t0	! block 1
	fmv	f10, f0	! block 1
	fmv	f9, f1	! block 1
	fmv	f8, f2	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_abc.2600	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	fmv	f0, f10	! block 1
	fmv	f1, f9	! block 1
	fmv	f2, f8	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, veciprod2.2565	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	fmv	f8, f0	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_isinvert.2590	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	fisneg	t1, f8	! block 1
	xor	t0, t0, t1	! block 1
	lw	s0, -4(sp)	! block 1
	flw	f8, -8(sp)	! block 1
	flw	f9, -12(sp)	! block 1
	flw	f10, -16(sp)	! block 1
	xori	t0, t0, 1	! block 1
	ret
is_second_outside.2791:
	sw	s0, -4(sp)	! block 1
	fsw	f8, -8(sp)	! block 1
	mv	s0, t0	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, quadratic.2699	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	fmv	f8, f0	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_form.2586	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	li	t1, 3	! block 1
	bne	t0, t1, beq_else.11595
	la	tmp, l.6251
	flw	f0, 0(tmp)	! block 2
	fsub	f8, f8, f0	! block 2
	jal	zero, beq_cont.11596
beq_else.11595:
beq_cont.11596:
	mv	t0, s0	! block 4
	subi	sp, sp, 16	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, o_isinvert.2590	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 16	! block 4
	fisneg	t1, f8	! block 4
	xor	t0, t0, t1	! block 4
	lw	s0, -4(sp)	! block 4
	flw	f8, -8(sp)	! block 4
	xori	t0, t0, 1	! block 4
	ret
is_outside.2796:
	sw	s0, -4(sp)	! block 1
	fsw	f8, -8(sp)	! block 1
	fsw	f9, -12(sp)	! block 1
	fsw	f10, -16(sp)	! block 1
	mv	s0, t0	! block 1
	fmv	f10, f0	! block 1
	fmv	f9, f1	! block 1
	fmv	f8, f2	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_x.2602	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	fsub	f10, f10, f0	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_y.2604	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	fsub	f9, f9, f0	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_z.2606	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	fsub	f8, f8, f0	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_form.2586	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	li	t1, 1	! block 1
	bne	t0, t1, beq_else.11597
	mv	t0, s0	! block 2
	fmv	f0, f10	! block 2
	fmv	f1, f9	! block 2
	fmv	f2, f8	! block 2
	lw	s0, -4(sp)	! block 2
	flw	f8, -8(sp)	! block 2
	flw	f9, -12(sp)	! block 2
	flw	f10, -16(sp)	! block 2
	jal	zero, is_rect_outside.2781	! block 2
beq_else.11597:
	li	t1, 2	! block 3
	bne	t0, t1, beq_else.11598
	mv	t0, s0	! block 4
	fmv	f0, f10	! block 4
	fmv	f1, f9	! block 4
	fmv	f2, f8	! block 4
	lw	s0, -4(sp)	! block 4
	flw	f8, -8(sp)	! block 4
	flw	f9, -12(sp)	! block 4
	flw	f10, -16(sp)	! block 4
	jal	zero, is_plane_outside.2786	! block 4
beq_else.11598:
	mv	t0, s0	! block 5
	fmv	f0, f10	! block 5
	fmv	f1, f9	! block 5
	fmv	f2, f8	! block 5
	lw	s0, -4(sp)	! block 5
	flw	f8, -8(sp)	! block 5
	flw	f9, -12(sp)	! block 5
	flw	f10, -16(sp)	! block 5
	jal	zero, is_second_outside.2791	! block 5
check_all_inside.2801:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	fsw	f8, -12(sp)	! block 1
	fsw	f9, -16(sp)	! block 1
	fsw	f10, -20(sp)	! block 1
	fmv	f10, f0	! block 1
	fmv	f9, f1	! block 1
	fmv	f8, f2	! block 1
	lw	t2, 4(t6)	! block 1
	sw	t2, -24(sp)	! block 1
	mv	s0, t0	! block 1
	mv	s1, t1	! block 1
loop.6632:
	slli	t0, s0, 2	! block 2
	add	t0, s1, t0	! block 2
	lw	t1, 0(t0)	! block 2
	li	t0, -1	! block 2
	bne	t1, t0, beq_else.11599
	lw	s0, -4(sp)	! block 3
	lw	s1, -8(sp)	! block 3
	flw	f8, -12(sp)	! block 3
	flw	f9, -16(sp)	! block 3
	flw	f10, -20(sp)	! block 3
	li	t0, 1	! block 3
	ret
beq_else.11599:
	slli	t1, t1, 2	! block 4
	lw	t0, -24(sp)	! block 4
	add	t0, t0, t1	! block 4
	lw	t0, 0(t0)	! block 4
	fmv	f0, f10	! block 4
	fmv	f1, f9	! block 4
	fmv	f2, f8	! block 4
	subi	sp, sp, 32	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, is_outside.2796	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 32	! block 4
	bne	t0, zero, beq_else.11600
	addi	t1, s0, 1	! block 5
	mv	t0, s1	! block 5
	mv	s0, t1	! block 5
	mv	s1, t0	! block 5
	beq zero, zero, 	loop.6632
beq_else.11600:
	lw	s0, -4(sp)	! block 6
	lw	s1, -8(sp)	! block 6
	flw	f8, -12(sp)	! block 6
	flw	f9, -16(sp)	! block 6
	flw	f10, -20(sp)	! block 6
	li	t0, 0	! block 6
	ret
shadow_check_and_group.2807:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	lw	t2, 28(t6)	! block 1
	sw	t2, -16(sp)	! block 1
	lw	t2, 24(t6)	! block 1
	sw	t2, -20(sp)	! block 1
	lw	t2, 20(t6)	! block 1
	sw	t2, -24(sp)	! block 1
	lw	t2, 16(t6)	! block 1
	sw	t2, -28(sp)	! block 1
	lw	t2, 12(t6)	! block 1
	sw	t2, -32(sp)	! block 1
	lw	s2, 8(t6)	! block 1
	lw	t2, 4(t6)	! block 1
	sw	t2, -36(sp)	! block 1
	mv	s1, t0	! block 1
	mv	s0, t1	! block 1
loop.6640:
	slli	t0, s1, 2	! block 2
	add	t0, s0, t0	! block 2
	lw	t0, 0(t0)	! block 2
	sw	t0, -40(sp)	! block 2
	li	t0, -1	! block 2
	lw	t1, -40(sp)	! block 2
	bne	t1, t0, beq_else.11601
	lw	s0, -4(sp)	! block 3
	lw	s1, -8(sp)	! block 3
	lw	s2, -12(sp)	! block 3
	li	t0, 0	! block 3
	ret
beq_else.11601:
	lw	t6, -16(sp)	! block 4
	lw	t0, -40(sp)	! block 4
	lw	t1, -28(sp)	! block 4
	mv	t2, s2	! block 4
	subi	sp, sp, 48	! block 4
	sw	ra, 0(sp)	! block 4
	lw	tmp, 0(t6)	! block 4
	jalr	ra, tmp, 0	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 48	! block 4
	lw	t1, -20(sp)	! block 4
	flw	f1, 0(t1)	! block 4
	bne	t0, zero, beq_else.11602
	li	t1, 0	! block 5
	jal	zero, beq_cont.11603
beq_else.11602:
	la	tmp, l.6643
	flw	f0, 0(tmp)	! block 6
	fless	t1, f1, f0	! block 6
beq_cont.11603:
	li	t0, 0	! block 7
	bne	t1, zero, beq_else.11604
	lw	t0, -40(sp)	! block 8
	slli	t1, t0, 2	! block 8
	lw	t0, -24(sp)	! block 8
	add	t0, t0, t1	! block 8
	lw	t0, 0(t0)	! block 8
	subi	sp, sp, 48	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, o_isinvert.2590	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 48	! block 8
	bne	t0, zero, beq_else.11605
	lw	s0, -4(sp)	! block 10
	lw	s1, -8(sp)	! block 10
	lw	s2, -12(sp)	! block 10
	li	t0, 0	! block 10
	ret
beq_else.11605:
	addi	t1, s1, 1	! block 11
	mv	t0, s0	! block 11
	mv	s1, t1	! block 11
	mv	s0, t0	! block 11
	beq zero, zero, 	loop.6640
beq_else.11604:
	la	tmp, l.6644
	flw	f0, 0(tmp)	! block 9
	fadd	f2, f0, f1	! block 9
	lw	t1, -32(sp)	! block 9
	flw	f0, 0(t1)	! block 9
	fmul	f0, f0, f2	! block 9
	flw	f1, 0(s2)	! block 9
	fadd	f0, f0, f1	! block 9
	lw	t1, -32(sp)	! block 9
	flw	f1, 4(t1)	! block 9
	fmul	f1, f1, f2	! block 9
	flw	f3, 4(s2)	! block 9
	fadd	f1, f1, f3	! block 9
	lw	t1, -32(sp)	! block 9
	flw	f3, 8(t1)	! block 9
	fmul	f2, f3, f2	! block 9
	flw	f3, 8(s2)	! block 9
	fadd	f2, f2, f3	! block 9
	lw	t6, -36(sp)	! block 9
	mv	t1, s0	! block 9
	subi	sp, sp, 48	! block 9
	sw	ra, 0(sp)	! block 9
	lw	tmp, 0(t6)	! block 9
	jalr	ra, tmp, 0	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 48	! block 9
	bne	t0, zero, beq_else.11606
	addi	t1, s1, 1	! block 12
	mv	t0, s0	! block 12
	mv	s1, t1	! block 12
	mv	s0, t0	! block 12
	beq zero, zero, 	loop.6640
beq_else.11606:
	lw	s0, -4(sp)	! block 13
	lw	s1, -8(sp)	! block 13
	lw	s2, -12(sp)	! block 13
	li	t0, 1	! block 13
	ret
shadow_check_one_or_group.2810:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	lw	t2, 8(t6)	! block 1
	sw	t2, -12(sp)	! block 1
	lw	t2, 4(t6)	! block 1
	sw	t2, -16(sp)	! block 1
	mv	s1, t0	! block 1
	mv	s0, t1	! block 1
loop.6656:
	slli	t0, s1, 2	! block 2
	add	t0, s0, t0	! block 2
	lw	t1, 0(t0)	! block 2
	li	t0, -1	! block 2
	bne	t1, t0, beq_else.11607
	lw	s0, -4(sp)	! block 3
	lw	s1, -8(sp)	! block 3
	li	t0, 0	! block 3
	ret
beq_else.11607:
	slli	t1, t1, 2	! block 4
	lw	t0, -16(sp)	! block 4
	add	t0, t0, t1	! block 4
	lw	t1, 0(t0)	! block 4
	lw	t6, -12(sp)	! block 4
	mv	t0, zero	! block 4
	subi	sp, sp, 24	! block 4
	sw	ra, 0(sp)	! block 4
	lw	tmp, 0(t6)	! block 4
	jalr	ra, tmp, 0	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 24	! block 4
	bne	t0, zero, beq_else.11608
	addi	t1, s1, 1	! block 5
	mv	t0, s0	! block 5
	mv	s1, t1	! block 5
	mv	s0, t0	! block 5
	beq zero, zero, 	loop.6656
beq_else.11608:
	lw	s0, -4(sp)	! block 6
	lw	s1, -8(sp)	! block 6
	li	t0, 1	! block 6
	ret
shadow_check_one_or_matrix.2813:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	lw	t2, 20(t6)	! block 1
	sw	t2, -16(sp)	! block 1
	lw	t2, 16(t6)	! block 1
	sw	t2, -20(sp)	! block 1
	lw	t2, 12(t6)	! block 1
	sw	t2, -24(sp)	! block 1
	lw	t2, 8(t6)	! block 1
	sw	t2, -28(sp)	! block 1
	lw	t2, 4(t6)	! block 1
	sw	t2, -32(sp)	! block 1
	mv	s1, t0	! block 1
	mv	s0, t1	! block 1
loop.6661:
	slli	t0, s1, 2	! block 2
	add	t0, s0, t0	! block 2
	lw	s2, 0(t0)	! block 2
	lw	t0, 0(s2)	! block 2
	li	t1, -1	! block 2
	bne	t0, t1, beq_else.11609
	lw	s0, -4(sp)	! block 3
	lw	s1, -8(sp)	! block 3
	lw	s2, -12(sp)	! block 3
	li	t0, 0	! block 3
	ret
beq_else.11609:
	li	t1, 99	! block 4
	bne	t0, t1, beq_else.11610
	li	t0, 1	! block 5
	jal	zero, beq_cont.11611
beq_else.11610:
	lw	t6, -16(sp)	! block 6
	lw	t1, -28(sp)	! block 6
	lw	t2, -32(sp)	! block 6
	subi	sp, sp, 40	! block 6
	sw	ra, 0(sp)	! block 6
	lw	tmp, 0(t6)	! block 6
	jalr	ra, tmp, 0	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 40	! block 6
	bne	t0, zero, beq_else.11612
	li	t0, 0	! block 7
	jal	zero, beq_cont.11613
beq_else.11612:
	lw	t0, -20(sp)	! block 8
	flw	f0, 0(t0)	! block 8
	la	tmp, l.6665
	flw	f1, 0(tmp)	! block 8
	fless	t0, f0, f1	! block 8
	bne	t0, zero, beq_else.11614
	li	t0, 0	! block 9
	jal	zero, beq_cont.11615
beq_else.11614:
	li	t0, 1	! block 10
	lw	t6, -24(sp)	! block 10
	mv	t1, s2	! block 10
	subi	sp, sp, 40	! block 10
	sw	ra, 0(sp)	! block 10
	lw	tmp, 0(t6)	! block 10
	jalr	ra, tmp, 0	! block 10
	lw	ra, 0(sp)	! block 10
	addi	sp, sp, 40	! block 10
	bne	t0, zero, beq_else.11616
	li	t0, 0	! block 11
	jal	zero, beq_cont.11617
beq_else.11616:
	li	t0, 1	! block 12
beq_cont.11617:
beq_cont.11615:
beq_cont.11613:
beq_cont.11611:
	bne	t0, zero, beq_else.11618
	addi	t1, s1, 1	! block 17
	mv	t0, s0	! block 17
	mv	s1, t1	! block 17
	mv	s0, t0	! block 17
	beq zero, zero, 	loop.6661
beq_else.11618:
	li	t0, 1	! block 18
	lw	t6, -24(sp)	! block 18
	mv	t1, s2	! block 18
	subi	sp, sp, 40	! block 18
	sw	ra, 0(sp)	! block 18
	lw	tmp, 0(t6)	! block 18
	jalr	ra, tmp, 0	! block 18
	lw	ra, 0(sp)	! block 18
	addi	sp, sp, 40	! block 18
	bne	t0, zero, beq_else.11619
	addi	t1, s1, 1	! block 19
	mv	t0, s0	! block 19
	mv	s1, t1	! block 19
	mv	s0, t0	! block 19
	beq zero, zero, 	loop.6661
beq_else.11619:
	lw	s0, -4(sp)	! block 20
	lw	s1, -8(sp)	! block 20
	lw	s2, -12(sp)	! block 20
	li	t0, 1	! block 20
	ret
solve_each_element.2816:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	fsw	f8, -16(sp)	! block 1
	fsw	f9, -20(sp)	! block 1
	fsw	f10, -24(sp)	! block 1
	fsw	f11, -28(sp)	! block 1
	lw	t3, 36(t6)	! block 1
	sw	t3, -32(sp)	! block 1
	lw	t3, 32(t6)	! block 1
	sw	t3, -36(sp)	! block 1
	lw	t3, 28(t6)	! block 1
	sw	t3, -40(sp)	! block 1
	lw	t3, 24(t6)	! block 1
	sw	t3, -44(sp)	! block 1
	lw	t3, 20(t6)	! block 1
	sw	t3, -48(sp)	! block 1
	lw	t3, 16(t6)	! block 1
	sw	t3, -52(sp)	! block 1
	lw	t3, 12(t6)	! block 1
	sw	t3, -56(sp)	! block 1
	lw	t3, 8(t6)	! block 1
	sw	t3, -60(sp)	! block 1
	lw	t3, 4(t6)	! block 1
	sw	t3, -64(sp)	! block 1
	mv	s2, t0	! block 1
	mv	s1, t1	! block 1
	mv	s0, t2	! block 1
loop.6670:
	slli	t0, s2, 2	! block 2
	add	t0, s1, t0	! block 2
	lw	t0, 0(t0)	! block 2
	sw	t0, -68(sp)	! block 2
	li	t0, -1	! block 2
	lw	t1, -68(sp)	! block 2
	bne	t1, t0, beq_else.11620
	lw	s0, -4(sp)	! block 3
	lw	s1, -8(sp)	! block 3
	lw	s2, -12(sp)	! block 3
	flw	f8, -16(sp)	! block 3
	flw	f9, -20(sp)	! block 3
	flw	f10, -24(sp)	! block 3
	flw	f11, -28(sp)	! block 3
	ret
beq_else.11620:
	lw	t6, -44(sp)	! block 4
	lw	t0, -68(sp)	! block 4
	mv	t1, s0	! block 4
	lw	t2, -36(sp)	! block 4
	subi	sp, sp, 72	! block 4
	sw	ra, 0(sp)	! block 4
	lw	tmp, 0(t6)	! block 4
	jalr	ra, tmp, 0	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 72	! block 4
	sw	t0, -72(sp)	! block 4
	lw	t0, -72(sp)	! block 4
	bne	t0, zero, beq_else.11621
	lw	t0, -68(sp)	! block 5
	slli	t1, t0, 2	! block 5
	lw	t0, -48(sp)	! block 5
	add	t0, t0, t1	! block 5
	lw	t0, 0(t0)	! block 5
	subi	sp, sp, 80	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, o_isinvert.2590	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 80	! block 5
	bne	t0, zero, beq_else.11622
	lw	s0, -4(sp)	! block 7
	lw	s1, -8(sp)	! block 7
	lw	s2, -12(sp)	! block 7
	flw	f8, -16(sp)	! block 7
	flw	f9, -20(sp)	! block 7
	flw	f10, -24(sp)	! block 7
	flw	f11, -28(sp)	! block 7
	ret
beq_else.11622:
	addi	t2, s2, 1	! block 8
	mv	t1, s1	! block 8
	mv	t0, s0	! block 8
	mv	s2, t2	! block 8
	mv	s1, t1	! block 8
	mv	s0, t0	! block 8
	beq zero, zero, 	loop.6670
beq_else.11621:
	lw	t0, -40(sp)	! block 6
	flw	f1, 0(t0)	! block 6
	la	tmp, l.6269
	flw	f0, 0(tmp)	! block 6
	fless	t0, f0, f1	! block 6
	bne	t0, zero, beq_else.11623
	jal	zero, beq_cont.11624
beq_else.11623:
	lw	t0, -32(sp)	! block 10
	flw	f0, 0(t0)	! block 10
	fless	t1, f1, f0	! block 10
	li	t0, 0	! block 10
	bne	t1, zero, beq_else.11625
	jal	zero, beq_cont.11626
beq_else.11625:
	la	tmp, l.6644
	flw	f0, 0(tmp)	! block 12
	fadd	f11, f0, f1	! block 12
	flw	f0, 0(s0)	! block 12
	fmul	f0, f0, f11	! block 12
	lw	t1, -36(sp)	! block 12
	flw	f1, 0(t1)	! block 12
	fadd	f10, f0, f1	! block 12
	flw	f0, 4(s0)	! block 12
	fmul	f0, f0, f11	! block 12
	lw	t1, -36(sp)	! block 12
	flw	f1, 4(t1)	! block 12
	fadd	f9, f0, f1	! block 12
	flw	f0, 8(s0)	! block 12
	fmul	f0, f0, f11	! block 12
	lw	t1, -36(sp)	! block 12
	flw	f1, 8(t1)	! block 12
	fadd	f8, f0, f1	! block 12
	lw	t6, -64(sp)	! block 12
	mv	t1, s1	! block 12
	fmv	f0, f10	! block 12
	fmv	f1, f9	! block 12
	fmv	f2, f8	! block 12
	subi	sp, sp, 80	! block 12
	sw	ra, 0(sp)	! block 12
	lw	tmp, 0(t6)	! block 12
	jalr	ra, tmp, 0	! block 12
	lw	ra, 0(sp)	! block 12
	addi	sp, sp, 80	! block 12
	bne	t0, zero, beq_else.11627
	jal	zero, beq_cont.11628
beq_else.11627:
	lw	t0, -32(sp)	! block 14
	fsw	f11, 0(t0)	! block 14
	lw	t0, -56(sp)	! block 14
	fmv	f0, f10	! block 14
	fmv	f1, f9	! block 14
	fmv	f2, f8	! block 14
	subi	sp, sp, 80	! block 14
	sw	ra, 0(sp)	! block 14
	jal	ra, vecset.2546	! block 14
	lw	ra, 0(sp)	! block 14
	addi	sp, sp, 80	! block 14
	lw	t1, -68(sp)	! block 14
	lw	t0, -60(sp)	! block 14
	sw	t1, 0(t0)	! block 14
	lw	t1, -72(sp)	! block 14
	lw	t0, -52(sp)	! block 14
	sw	t1, 0(t0)	! block 14
beq_cont.11628:
beq_cont.11626:
beq_cont.11624:
	addi	t2, s2, 1	! block 17
	mv	t1, s1	! block 17
	mv	t0, s0	! block 17
	mv	s2, t2	! block 17
	mv	s1, t1	! block 17
	mv	s0, t0	! block 17
	beq zero, zero, 	loop.6670
solve_one_or_network.2820:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	lw	t3, 8(t6)	! block 1
	sw	t3, -16(sp)	! block 1
	lw	t3, 4(t6)	! block 1
	sw	t3, -20(sp)	! block 1
	mv	s1, t0	! block 1
	mv	s0, t1	! block 1
	mv	s2, t2	! block 1
loop.6690:
	slli	t0, s1, 2	! block 2
	add	t0, s0, t0	! block 2
	lw	t1, 0(t0)	! block 2
	li	t0, -1	! block 2
	bne	t1, t0, beq_else.11629
	lw	s0, -4(sp)	! block 3
	lw	s1, -8(sp)	! block 3
	lw	s2, -12(sp)	! block 3
	ret
beq_else.11629:
	slli	t1, t1, 2	! block 4
	lw	t0, -20(sp)	! block 4
	add	t0, t0, t1	! block 4
	lw	t1, 0(t0)	! block 4
	lw	t6, -16(sp)	! block 4
	mv	t0, zero	! block 4
	mv	t2, s2	! block 4
	subi	sp, sp, 24	! block 4
	sw	ra, 0(sp)	! block 4
	lw	tmp, 0(t6)	! block 4
	jalr	ra, tmp, 0	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 24	! block 4
	addi	t2, s1, 1	! block 4
	mv	t1, s0	! block 4
	mv	t0, s2	! block 4
	mv	s1, t2	! block 4
	mv	s0, t1	! block 4
	mv	s2, t0	! block 4
	beq zero, zero, 	loop.6690
trace_or_matrix.2824:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	lw	t3, 20(t6)	! block 1
	sw	t3, -16(sp)	! block 1
	lw	t3, 16(t6)	! block 1
	sw	t3, -20(sp)	! block 1
	lw	t3, 12(t6)	! block 1
	sw	t3, -24(sp)	! block 1
	lw	t3, 8(t6)	! block 1
	sw	t3, -28(sp)	! block 1
	lw	t3, 4(t6)	! block 1
	sw	t3, -32(sp)	! block 1
	sw	t0, -36(sp)	! block 1
	mv	s2, t1	! block 1
	mv	s0, t2	! block 1
loop.6696:
	lw	t0, -36(sp)	! block 2
	slli	t0, t0, 2	! block 2
	add	t0, s2, t0	! block 2
	lw	s1, 0(t0)	! block 2
	lw	t0, 0(s1)	! block 2
	li	t1, -1	! block 2
	bne	t0, t1, beq_else.11630
	lw	s0, -4(sp)	! block 3
	lw	s1, -8(sp)	! block 3
	lw	s2, -12(sp)	! block 3
	ret
beq_else.11630:
	li	t1, 99	! block 4
	bne	t0, t1, beq_else.11631
	li	t0, 1	! block 5
	lw	t6, -32(sp)	! block 5
	mv	t1, s1	! block 5
	mv	t2, s0	! block 5
	subi	sp, sp, 40	! block 5
	sw	ra, 0(sp)	! block 5
	lw	tmp, 0(t6)	! block 5
	jalr	ra, tmp, 0	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 40	! block 5
	jal	zero, beq_cont.11632
beq_else.11631:
	lw	t6, -28(sp)	! block 6
	mv	t1, s0	! block 6
	lw	t2, -20(sp)	! block 6
	subi	sp, sp, 40	! block 6
	sw	ra, 0(sp)	! block 6
	lw	tmp, 0(t6)	! block 6
	jalr	ra, tmp, 0	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 40	! block 6
	bne	t0, zero, beq_else.11633
	jal	zero, beq_cont.11634
beq_else.11633:
	lw	t0, -24(sp)	! block 8
	flw	f1, 0(t0)	! block 8
	lw	t0, -16(sp)	! block 8
	flw	f0, 0(t0)	! block 8
	fless	t0, f1, f0	! block 8
	bne	t0, zero, beq_else.11635
	jal	zero, beq_cont.11636
beq_else.11635:
	li	t0, 1	! block 10
	lw	t6, -32(sp)	! block 10
	mv	t1, s1	! block 10
	mv	t2, s0	! block 10
	subi	sp, sp, 40	! block 10
	sw	ra, 0(sp)	! block 10
	lw	tmp, 0(t6)	! block 10
	jalr	ra, tmp, 0	! block 10
	lw	ra, 0(sp)	! block 10
	addi	sp, sp, 40	! block 10
beq_cont.11636:
beq_cont.11634:
beq_cont.11632:
	lw	t0, -36(sp)	! block 13
	addi	t2, t0, 1	! block 13
	mv	t1, s2	! block 13
	mv	t0, s0	! block 13
	sw	t2, -36(sp)	! block 13
	mv	s2, t1	! block 13
	mv	s0, t0	! block 13
	beq zero, zero, 	loop.6696
judge_intersection.2828:
	sw	s0, -4(sp)	! block 1
	mv	t1, t6	! block 1
	mv	t2, t0	! block 1
	lw	t6, 12(t1)	! block 1
	lw	s0, 8(t1)	! block 1
	lw	t0, 4(t1)	! block 1
	la	tmp, l.6704
	flw	f0, 0(tmp)	! block 1
	fsw	f0, 0(s0)	! block 1
	lw	t1, 0(t0)	! block 1
	mv	t0, zero	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	flw	f1, 0(s0)	! block 1
	la	tmp, l.6665
	flw	f0, 0(tmp)	! block 1
	fless	t0, f0, f1	! block 1
	bne	t0, zero, beq_else.11637
	lw	s0, -4(sp)	! block 2
	li	t0, 0	! block 2
	ret
beq_else.11637:
	la	tmp, l.6708
	flw	f0, 0(tmp)	! block 3
	lw	s0, -4(sp)	! block 3
	fless	t0, f1, f0	! block 3
	ret
solve_each_element_fast.2830:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	fsw	f8, -16(sp)	! block 1
	fsw	f9, -20(sp)	! block 1
	fsw	f10, -24(sp)	! block 1
	fsw	f11, -28(sp)	! block 1
	lw	t3, 36(t6)	! block 1
	sw	t3, -32(sp)	! block 1
	lw	t3, 32(t6)	! block 1
	sw	t3, -36(sp)	! block 1
	lw	t3, 28(t6)	! block 1
	sw	t3, -40(sp)	! block 1
	lw	t3, 24(t6)	! block 1
	sw	t3, -44(sp)	! block 1
	lw	t3, 20(t6)	! block 1
	sw	t3, -48(sp)	! block 1
	lw	t3, 16(t6)	! block 1
	sw	t3, -52(sp)	! block 1
	lw	t3, 12(t6)	! block 1
	sw	t3, -56(sp)	! block 1
	lw	t3, 8(t6)	! block 1
	sw	t3, -60(sp)	! block 1
	lw	t3, 4(t6)	! block 1
	sw	t3, -64(sp)	! block 1
	mv	s2, t0	! block 1
	mv	s1, t1	! block 1
	mv	s0, t2	! block 1
loop.6709:
	mv	t0, s0	! block 2
	subi	sp, sp, 72	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, d_vec.2645	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 72	! block 2
	sw	t0, -68(sp)	! block 2
	slli	t0, s2, 2	! block 2
	add	t0, s1, t0	! block 2
	lw	t0, 0(t0)	! block 2
	sw	t0, -72(sp)	! block 2
	li	t0, -1	! block 2
	lw	t1, -72(sp)	! block 2
	bne	t1, t0, beq_else.11638
	lw	s0, -4(sp)	! block 3
	lw	s1, -8(sp)	! block 3
	lw	s2, -12(sp)	! block 3
	flw	f8, -16(sp)	! block 3
	flw	f9, -20(sp)	! block 3
	flw	f10, -24(sp)	! block 3
	flw	f11, -28(sp)	! block 3
	ret
beq_else.11638:
	lw	t6, -40(sp)	! block 4
	lw	t0, -72(sp)	! block 4
	mv	t1, s0	! block 4
	subi	sp, sp, 80	! block 4
	sw	ra, 0(sp)	! block 4
	lw	tmp, 0(t6)	! block 4
	jalr	ra, tmp, 0	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 80	! block 4
	sw	t0, -76(sp)	! block 4
	lw	t0, -76(sp)	! block 4
	bne	t0, zero, beq_else.11639
	lw	t0, -72(sp)	! block 5
	slli	t1, t0, 2	! block 5
	lw	t0, -48(sp)	! block 5
	add	t0, t0, t1	! block 5
	lw	t0, 0(t0)	! block 5
	subi	sp, sp, 80	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, o_isinvert.2590	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 80	! block 5
	bne	t0, zero, beq_else.11640
	lw	s0, -4(sp)	! block 7
	lw	s1, -8(sp)	! block 7
	lw	s2, -12(sp)	! block 7
	flw	f8, -16(sp)	! block 7
	flw	f9, -20(sp)	! block 7
	flw	f10, -24(sp)	! block 7
	flw	f11, -28(sp)	! block 7
	ret
beq_else.11640:
	addi	t2, s2, 1	! block 8
	mv	t1, s1	! block 8
	mv	t0, s0	! block 8
	mv	s2, t2	! block 8
	mv	s1, t1	! block 8
	mv	s0, t0	! block 8
	beq zero, zero, 	loop.6709
beq_else.11639:
	lw	t0, -44(sp)	! block 6
	flw	f1, 0(t0)	! block 6
	la	tmp, l.6269
	flw	f0, 0(tmp)	! block 6
	fless	t0, f0, f1	! block 6
	bne	t0, zero, beq_else.11641
	jal	zero, beq_cont.11642
beq_else.11641:
	lw	t0, -32(sp)	! block 10
	flw	f0, 0(t0)	! block 10
	fless	t1, f1, f0	! block 10
	li	t0, 0	! block 10
	bne	t1, zero, beq_else.11643
	jal	zero, beq_cont.11644
beq_else.11643:
	la	tmp, l.6644
	flw	f0, 0(tmp)	! block 12
	fadd	f11, f0, f1	! block 12
	lw	t1, -68(sp)	! block 12
	flw	f0, 0(t1)	! block 12
	fmul	f0, f0, f11	! block 12
	lw	t1, -36(sp)	! block 12
	flw	f1, 0(t1)	! block 12
	fadd	f10, f0, f1	! block 12
	lw	t1, -68(sp)	! block 12
	flw	f0, 4(t1)	! block 12
	fmul	f0, f0, f11	! block 12
	lw	t1, -36(sp)	! block 12
	flw	f1, 4(t1)	! block 12
	fadd	f9, f0, f1	! block 12
	lw	t1, -68(sp)	! block 12
	flw	f0, 8(t1)	! block 12
	fmul	f0, f0, f11	! block 12
	lw	t1, -36(sp)	! block 12
	flw	f1, 8(t1)	! block 12
	fadd	f8, f0, f1	! block 12
	lw	t6, -64(sp)	! block 12
	mv	t1, s1	! block 12
	fmv	f0, f10	! block 12
	fmv	f1, f9	! block 12
	fmv	f2, f8	! block 12
	subi	sp, sp, 80	! block 12
	sw	ra, 0(sp)	! block 12
	lw	tmp, 0(t6)	! block 12
	jalr	ra, tmp, 0	! block 12
	lw	ra, 0(sp)	! block 12
	addi	sp, sp, 80	! block 12
	bne	t0, zero, beq_else.11645
	jal	zero, beq_cont.11646
beq_else.11645:
	lw	t0, -32(sp)	! block 14
	fsw	f11, 0(t0)	! block 14
	lw	t0, -56(sp)	! block 14
	fmv	f0, f10	! block 14
	fmv	f1, f9	! block 14
	fmv	f2, f8	! block 14
	subi	sp, sp, 80	! block 14
	sw	ra, 0(sp)	! block 14
	jal	ra, vecset.2546	! block 14
	lw	ra, 0(sp)	! block 14
	addi	sp, sp, 80	! block 14
	lw	t1, -72(sp)	! block 14
	lw	t0, -60(sp)	! block 14
	sw	t1, 0(t0)	! block 14
	lw	t1, -76(sp)	! block 14
	lw	t0, -52(sp)	! block 14
	sw	t1, 0(t0)	! block 14
beq_cont.11646:
beq_cont.11644:
beq_cont.11642:
	addi	t2, s2, 1	! block 17
	mv	t1, s1	! block 17
	mv	t0, s0	! block 17
	mv	s2, t2	! block 17
	mv	s1, t1	! block 17
	mv	s0, t0	! block 17
	beq zero, zero, 	loop.6709
solve_one_or_network_fast.2834:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	lw	t3, 8(t6)	! block 1
	sw	t3, -16(sp)	! block 1
	lw	t3, 4(t6)	! block 1
	sw	t3, -20(sp)	! block 1
	mv	s1, t0	! block 1
	mv	s0, t1	! block 1
	mv	s2, t2	! block 1
loop.6729:
	slli	t0, s1, 2	! block 2
	add	t0, s0, t0	! block 2
	lw	t1, 0(t0)	! block 2
	li	t0, -1	! block 2
	bne	t1, t0, beq_else.11647
	lw	s0, -4(sp)	! block 3
	lw	s1, -8(sp)	! block 3
	lw	s2, -12(sp)	! block 3
	ret
beq_else.11647:
	slli	t1, t1, 2	! block 4
	lw	t0, -20(sp)	! block 4
	add	t0, t0, t1	! block 4
	lw	t1, 0(t0)	! block 4
	lw	t6, -16(sp)	! block 4
	mv	t0, zero	! block 4
	mv	t2, s2	! block 4
	subi	sp, sp, 24	! block 4
	sw	ra, 0(sp)	! block 4
	lw	tmp, 0(t6)	! block 4
	jalr	ra, tmp, 0	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 24	! block 4
	addi	t2, s1, 1	! block 4
	mv	t1, s0	! block 4
	mv	t0, s2	! block 4
	mv	s1, t2	! block 4
	mv	s0, t1	! block 4
	mv	s2, t0	! block 4
	beq zero, zero, 	loop.6729
trace_or_matrix_fast.2838:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	lw	t3, 16(t6)	! block 1
	sw	t3, -16(sp)	! block 1
	lw	t3, 12(t6)	! block 1
	sw	t3, -20(sp)	! block 1
	lw	t3, 8(t6)	! block 1
	sw	t3, -24(sp)	! block 1
	lw	t3, 4(t6)	! block 1
	sw	t3, -28(sp)	! block 1
	sw	t0, -32(sp)	! block 1
	mv	s2, t1	! block 1
	mv	s0, t2	! block 1
loop.6735:
	lw	t0, -32(sp)	! block 2
	slli	t0, t0, 2	! block 2
	add	t0, s2, t0	! block 2
	lw	s1, 0(t0)	! block 2
	lw	t0, 0(s1)	! block 2
	li	t1, -1	! block 2
	bne	t0, t1, beq_else.11648
	lw	s0, -4(sp)	! block 3
	lw	s1, -8(sp)	! block 3
	lw	s2, -12(sp)	! block 3
	ret
beq_else.11648:
	li	t1, 99	! block 4
	bne	t0, t1, beq_else.11649
	li	t0, 1	! block 5
	lw	t6, -28(sp)	! block 5
	mv	t1, s1	! block 5
	mv	t2, s0	! block 5
	subi	sp, sp, 40	! block 5
	sw	ra, 0(sp)	! block 5
	lw	tmp, 0(t6)	! block 5
	jalr	ra, tmp, 0	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 40	! block 5
	jal	zero, beq_cont.11650
beq_else.11649:
	lw	t6, -20(sp)	! block 6
	mv	t1, s0	! block 6
	subi	sp, sp, 40	! block 6
	sw	ra, 0(sp)	! block 6
	lw	tmp, 0(t6)	! block 6
	jalr	ra, tmp, 0	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 40	! block 6
	bne	t0, zero, beq_else.11651
	jal	zero, beq_cont.11652
beq_else.11651:
	lw	t0, -24(sp)	! block 8
	flw	f1, 0(t0)	! block 8
	lw	t0, -16(sp)	! block 8
	flw	f0, 0(t0)	! block 8
	fless	t0, f1, f0	! block 8
	bne	t0, zero, beq_else.11653
	jal	zero, beq_cont.11654
beq_else.11653:
	li	t0, 1	! block 10
	lw	t6, -28(sp)	! block 10
	mv	t1, s1	! block 10
	mv	t2, s0	! block 10
	subi	sp, sp, 40	! block 10
	sw	ra, 0(sp)	! block 10
	lw	tmp, 0(t6)	! block 10
	jalr	ra, tmp, 0	! block 10
	lw	ra, 0(sp)	! block 10
	addi	sp, sp, 40	! block 10
beq_cont.11654:
beq_cont.11652:
beq_cont.11650:
	lw	t0, -32(sp)	! block 13
	addi	t2, t0, 1	! block 13
	mv	t1, s2	! block 13
	mv	t0, s0	! block 13
	sw	t2, -32(sp)	! block 13
	mv	s2, t1	! block 13
	mv	s0, t0	! block 13
	beq zero, zero, 	loop.6735
judge_intersection_fast.2842:
	sw	s0, -4(sp)	! block 1
	mv	t1, t6	! block 1
	mv	t2, t0	! block 1
	lw	t6, 12(t1)	! block 1
	lw	s0, 8(t1)	! block 1
	lw	t0, 4(t1)	! block 1
	la	tmp, l.6704
	flw	f0, 0(tmp)	! block 1
	fsw	f0, 0(s0)	! block 1
	lw	t1, 0(t0)	! block 1
	mv	t0, zero	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	flw	f1, 0(s0)	! block 1
	la	tmp, l.6665
	flw	f0, 0(tmp)	! block 1
	fless	t0, f0, f1	! block 1
	bne	t0, zero, beq_else.11655
	lw	s0, -4(sp)	! block 2
	li	t0, 0	! block 2
	ret
beq_else.11655:
	la	tmp, l.6708
	flw	f0, 0(tmp)	! block 3
	lw	s0, -4(sp)	! block 3
	fless	t0, f1, f0	! block 3
	ret
get_nvector_rect.2844:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	mv	s2, t0	! block 1
	lw	s0, 8(t6)	! block 1
	lw	t0, 4(t6)	! block 1
	lw	s1, 0(t0)	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, vecbzero.2554	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	subi	s1, s1, 1	! block 1
	slli	t0, s1, 2	! block 1
	add	t0, s2, t0	! block 1
	flw	f0, 0(t0)	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, sgn.2538	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	fneg	f0, f0	! block 1
	slli	t0, s1, 2	! block 1
	add	t0, s0, t0	! block 1
	lw	s0, -4(sp)	! block 1
	lw	s1, -8(sp)	! block 1
	lw	s2, -12(sp)	! block 1
	fsw	f0, 0(t0)	! block 1
	ret
get_nvector_plane.2846:
	sw	s0, -4(sp)	! block 1
	mv	s0, t0	! block 1
	lw	t0, 4(t6)	! block 1
	sw	t0, -8(sp)	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_a.2594	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	fneg	f0, f0	! block 1
	lw	t0, -8(sp)	! block 1
	fsw	f0, 0(t0)	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_b.2596	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	fneg	f0, f0	! block 1
	lw	t0, -8(sp)	! block 1
	fsw	f0, 4(t0)	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_c.2598	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	fneg	f0, f0	! block 1
	lw	s0, -4(sp)	! block 1
	lw	t0, -8(sp)	! block 1
	fsw	f0, 8(t0)	! block 1
	ret
get_nvector_second.2848:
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
	mv	s0, t0	! block 1
	lw	s1, 8(t6)	! block 1
	lw	s2, 4(t6)	! block 1
	flw	f8, 0(s2)	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_x.2602	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	fsub	f11, f8, f0	! block 1
	flw	f8, 4(s2)	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_y.2604	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	fsub	f10, f8, f0	! block 1
	flw	f8, 8(s2)	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_z.2606	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	fsub	f12, f8, f0	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_a.2594	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	fmul	f14, f0, f11	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_b.2596	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	fmul	f8, f0, f10	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_c.2598	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	fmul	f9, f0, f12	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_isrot.2592	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	bne	t0, zero, beq_else.11656
	fsw	f14, 0(s1)	! block 2
	fsw	f8, 4(s1)	! block 2
	fsw	f9, 8(s1)	! block 2
	jal	zero, beq_cont.11657
beq_else.11656:
	mv	t0, s0	! block 3
	subi	sp, sp, 48	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_r3.2622	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 48	! block 3
	fmul	f13, f0, f10	! block 3
	mv	t0, s0	! block 3
	subi	sp, sp, 48	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_r2.2620	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 48	! block 3
	fmul	f0, f0, f12	! block 3
	fadd	f0, f13, f0	! block 3
	fhalf	f0, f0	! block 3
	fadd	f0, f0, f14	! block 3
	fsw	f0, 0(s1)	! block 3
	mv	t0, s0	! block 3
	subi	sp, sp, 48	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_r3.2622	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 48	! block 3
	fmul	f13, f0, f11	! block 3
	mv	t0, s0	! block 3
	subi	sp, sp, 48	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_r1.2618	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 48	! block 3
	fmul	f0, f0, f12	! block 3
	fadd	f0, f13, f0	! block 3
	fhalf	f0, f0	! block 3
	fadd	f0, f0, f8	! block 3
	fsw	f0, 4(s1)	! block 3
	mv	t0, s0	! block 3
	subi	sp, sp, 48	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_r2.2620	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 48	! block 3
	fmul	f8, f0, f11	! block 3
	mv	t0, s0	! block 3
	subi	sp, sp, 48	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_r1.2618	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 48	! block 3
	fmul	f0, f0, f10	! block 3
	fadd	f0, f8, f0	! block 3
	fhalf	f0, f0	! block 3
	fadd	f0, f0, f9	! block 3
	fsw	f0, 8(s1)	! block 3
beq_cont.11657:
	mv	t0, s0	! block 4
	subi	sp, sp, 48	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, o_isinvert.2590	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 48	! block 4
	mv	t1, t0	! block 4
	mv	t0, s1	! block 4
	lw	s0, -4(sp)	! block 4
	lw	s1, -8(sp)	! block 4
	lw	s2, -12(sp)	! block 4
	flw	f8, -16(sp)	! block 4
	flw	f9, -20(sp)	! block 4
	flw	f10, -24(sp)	! block 4
	flw	f11, -28(sp)	! block 4
	flw	f12, -32(sp)	! block 4
	flw	f13, -36(sp)	! block 4
	flw	f14, -40(sp)	! block 4
	jal	zero, vecunit_sgn.2559	! block 4
get_nvector.2850:
	sw	s0, -4(sp)	! block 1
	mv	s0, t0	! block 1
	sw	t1, -8(sp)	! block 1
	lw	t0, 12(t6)	! block 1
	sw	t0, -12(sp)	! block 1
	lw	t0, 8(t6)	! block 1
	sw	t0, -16(sp)	! block 1
	lw	t0, 4(t6)	! block 1
	sw	t0, -20(sp)	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_form.2586	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	li	t1, 1	! block 1
	bne	t0, t1, beq_else.11658
	lw	t6, -16(sp)	! block 2
	lw	t0, -8(sp)	! block 2
	lw	s0, -4(sp)	! block 2
	lw	tmp, 0(t6)	! block 2
	jalr	zero, tmp, 0	! block 2
beq_else.11658:
	li	t1, 2	! block 3
	bne	t0, t1, beq_else.11659
	lw	t6, -20(sp)	! block 4
	mv	t0, s0	! block 4
	lw	s0, -4(sp)	! block 4
	lw	tmp, 0(t6)	! block 4
	jalr	zero, tmp, 0	! block 4
beq_else.11659:
	lw	t6, -12(sp)	! block 5
	mv	t0, s0	! block 5
	lw	s0, -4(sp)	! block 5
	lw	tmp, 0(t6)	! block 5
	jalr	zero, tmp, 0	! block 5
utexture.2853:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	mv	s0, t0	! block 1
	mv	s1, t1	! block 1
	lw	t0, 12(t6)	! block 1
	sw	t0, -12(sp)	! block 1
	lw	t0, 8(t6)	! block 1
	sw	t0, -16(sp)	! block 1
	lw	t0, 4(t6)	! block 1
	sw	t0, -20(sp)	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_texturetype.2584	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	sw	t0, -24(sp)	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_color_red.2612	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	lw	t0, -12(sp)	! block 1
	fsw	f0, 0(t0)	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_color_green.2614	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	lw	t0, -12(sp)	! block 1
	fsw	f0, 4(t0)	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_color_blue.2616	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	lw	t0, -12(sp)	! block 1
	fsw	f0, 8(t0)	! block 1
	li	t0, 1	! block 1
	lw	t1, -24(sp)	! block 1
	bne	t1, t0, beq_else.11660
	flw	f0, 0(s1)	! block 2
	fsw	f0, -28(sp)	! block 2
	mv	t0, s0	! block 2
	subi	sp, sp, 32	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, o_param_x.2602	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 32	! block 2
	flw	f1, -28(sp)	! block 2
	fsub	f2, f1, f0	! block 2
	la	tmp, l.6792
	flw	f0, 0(tmp)	! block 2
	fmul	f0, f0, f2	! block 2
	floor	f0, f0	! block 2
	la	tmp, l.6793
	flw	f1, 0(tmp)	! block 2
	fmul	f0, f0, f1	! block 2
	fsub	f0, f2, f0	! block 2
	la	tmp, l.6783
	flw	f1, 0(tmp)	! block 2
	fless	t0, f0, f1	! block 2
	sw	t0, -32(sp)	! block 2
	flw	f0, 8(s1)	! block 2
	fsw	f0, -36(sp)	! block 2
	mv	t0, s0	! block 2
	subi	sp, sp, 40	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, o_param_z.2606	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 40	! block 2
	flw	f1, -36(sp)	! block 2
	fsub	f2, f1, f0	! block 2
	la	tmp, l.6792
	flw	f0, 0(tmp)	! block 2
	fmul	f0, f0, f2	! block 2
	floor	f0, f0	! block 2
	la	tmp, l.6793
	flw	f1, 0(tmp)	! block 2
	fmul	f0, f0, f1	! block 2
	fsub	f0, f2, f0	! block 2
	la	tmp, l.6783
	flw	f1, 0(tmp)	! block 2
	fless	t1, f0, f1	! block 2
	lw	t0, -32(sp)	! block 2
	bne	t0, zero, beq_else.11661
	bne	t1, zero, beq_else.11663
	la	tmp, l.6777
	flw	f0, 0(tmp)	! block 6
	jal	zero, beq_cont.11664
beq_else.11663:
	la	tmp, l.6269
	flw	f0, 0(tmp)	! block 7
beq_cont.11664:
	jal	zero, beq_cont.11662
beq_else.11661:
	bne	t1, zero, beq_else.11665
	la	tmp, l.6269
	flw	f0, 0(tmp)	! block 9
	jal	zero, beq_cont.11666
beq_else.11665:
	la	tmp, l.6777
	flw	f0, 0(tmp)	! block 10
beq_cont.11666:
beq_cont.11662:
	lw	s0, -4(sp)	! block 12
	lw	s1, -8(sp)	! block 12
	lw	t0, -12(sp)	! block 12
	fsw	f0, 4(t0)	! block 12
	ret
beq_else.11660:
	li	t0, 2	! block 3
	lw	t1, -24(sp)	! block 3
	bne	t1, t0, beq_else.11667
	flw	f0, 4(s1)	! block 13
	la	tmp, l.6788
	flw	f1, 0(tmp)	! block 13
	fmul	f0, f0, f1	! block 13
	lw	t6, -16(sp)	! block 13
	subi	sp, sp, 40	! block 13
	sw	ra, 0(sp)	! block 13
	lw	tmp, 0(t6)	! block 13
	jalr	ra, tmp, 0	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 40	! block 13
	fsqr	f2, f0	! block 13
	la	tmp, l.6777
	flw	f0, 0(tmp)	! block 13
	fmul	f0, f0, f2	! block 13
	lw	t0, -12(sp)	! block 13
	fsw	f0, 0(t0)	! block 13
	la	tmp, l.6777
	flw	f0, 0(tmp)	! block 13
	la	tmp, l.6251
	flw	f1, 0(tmp)	! block 13
	fsub	f1, f1, f2	! block 13
	fmul	f0, f0, f1	! block 13
	lw	s0, -4(sp)	! block 13
	lw	s1, -8(sp)	! block 13
	lw	t0, -12(sp)	! block 13
	fsw	f0, 4(t0)	! block 13
	ret
beq_else.11667:
	li	t0, 3	! block 14
	lw	t1, -24(sp)	! block 14
	bne	t1, t0, beq_else.11668
	flw	f0, 0(s1)	! block 15
	fsw	f0, -40(sp)	! block 15
	mv	t0, s0	! block 15
	subi	sp, sp, 48	! block 15
	sw	ra, 0(sp)	! block 15
	jal	ra, o_param_x.2602	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 48	! block 15
	flw	f1, -40(sp)	! block 15
	fsub	f0, f1, f0	! block 15
	fsw	f0, -44(sp)	! block 15
	flw	f0, 8(s1)	! block 15
	fsw	f0, -48(sp)	! block 15
	mv	t0, s0	! block 15
	subi	sp, sp, 56	! block 15
	sw	ra, 0(sp)	! block 15
	jal	ra, o_param_z.2606	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 56	! block 15
	flw	f1, -48(sp)	! block 15
	fsub	f1, f1, f0	! block 15
	flw	f0, -44(sp)	! block 15
	fsqr	f0, f0	! block 15
	fsqr	f1, f1	! block 15
	fadd	f0, f0, f1	! block 15
	fsqrt	f1, f0	! block 15
	la	tmp, l.6783
	flw	f0, 0(tmp)	! block 15
	finv	f0, f0	! block 15
	fmul	f1, f1, f0	! block 15
	floor	f0, f1	! block 15
	fsub	f0, f1, f0	! block 15
	la	tmp, l.6770
	flw	f1, 0(tmp)	! block 15
	fmul	f0, f0, f1	! block 15
	lw	t6, -20(sp)	! block 15
	subi	sp, sp, 56	! block 15
	sw	ra, 0(sp)	! block 15
	lw	tmp, 0(t6)	! block 15
	jalr	ra, tmp, 0	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 56	! block 15
	fsqr	f1, f0	! block 15
	la	tmp, l.6777
	flw	f0, 0(tmp)	! block 15
	fmul	f0, f0, f1	! block 15
	lw	t0, -12(sp)	! block 15
	fsw	f0, 4(t0)	! block 15
	la	tmp, l.6251
	flw	f0, 0(tmp)	! block 15
	fsub	f0, f0, f1	! block 15
	la	tmp, l.6777
	flw	f1, 0(tmp)	! block 15
	fmul	f0, f0, f1	! block 15
	lw	s0, -4(sp)	! block 15
	lw	s1, -8(sp)	! block 15
	lw	t0, -12(sp)	! block 15
	fsw	f0, 8(t0)	! block 15
	ret
beq_else.11668:
	li	t0, 4	! block 16
	lw	t1, -24(sp)	! block 16
	bne	t1, t0, beq_else.11669
	flw	f0, 0(s1)	! block 17
	fsw	f0, -52(sp)	! block 17
	mv	t0, s0	! block 17
	subi	sp, sp, 56	! block 17
	sw	ra, 0(sp)	! block 17
	jal	ra, o_param_x.2602	! block 17
	lw	ra, 0(sp)	! block 17
	addi	sp, sp, 56	! block 17
	flw	f1, -52(sp)	! block 17
	fsub	f0, f1, f0	! block 17
	fsw	f0, -56(sp)	! block 17
	mv	t0, s0	! block 17
	subi	sp, sp, 64	! block 17
	sw	ra, 0(sp)	! block 17
	jal	ra, o_param_a.2594	! block 17
	lw	ra, 0(sp)	! block 17
	addi	sp, sp, 64	! block 17
	fsqrt	f0, f0	! block 17
	flw	f1, -56(sp)	! block 17
	fmul	f0, f1, f0	! block 17
	fsw	f0, -60(sp)	! block 17
	flw	f0, 8(s1)	! block 17
	fsw	f0, -64(sp)	! block 17
	mv	t0, s0	! block 17
	subi	sp, sp, 72	! block 17
	sw	ra, 0(sp)	! block 17
	jal	ra, o_param_z.2606	! block 17
	lw	ra, 0(sp)	! block 17
	addi	sp, sp, 72	! block 17
	flw	f1, -64(sp)	! block 17
	fsub	f0, f1, f0	! block 17
	fsw	f0, -68(sp)	! block 17
	mv	t0, s0	! block 17
	subi	sp, sp, 72	! block 17
	sw	ra, 0(sp)	! block 17
	jal	ra, o_param_c.2598	! block 17
	lw	ra, 0(sp)	! block 17
	addi	sp, sp, 72	! block 17
	fsqrt	f0, f0	! block 17
	flw	f1, -68(sp)	! block 17
	fmul	f2, f1, f0	! block 17
	flw	f0, -60(sp)	! block 17
	fsqr	f0, f0	! block 17
	fsqr	f1, f2	! block 17
	fadd	f0, f0, f1	! block 17
	fsw	f0, -72(sp)	! block 17
	flw	f0, -60(sp)	! block 17
	fabs	f0, f0	! block 17
	la	tmp, l.6766
	flw	f1, 0(tmp)	! block 17
	fless	t0, f0, f1	! block 17
	bne	t0, zero, beq_else.11670
	flw	f0, -60(sp)	! block 19
	finv	f0, f0	! block 19
	fmul	f0, f2, f0	! block 19
	fabs	f0, f0	! block 19
	subi	sp, sp, 80	! block 19
	sw	ra, 0(sp)	! block 19
	jal	ra, atan.2504	! block 19
	lw	ra, 0(sp)	! block 19
	addi	sp, sp, 80	! block 19
	la	tmp, l.6769
	flw	f1, 0(tmp)	! block 19
	fmul	f0, f0, f1	! block 19
	la	tmp, l.6770
	flw	f1, 0(tmp)	! block 19
	finv	f1, f1	! block 19
	fmul	f1, f0, f1	! block 19
	jal	zero, beq_cont.11671
beq_else.11670:
	la	tmp, l.6767
	flw	f1, 0(tmp)	! block 20
beq_cont.11671:
	floor	f0, f1	! block 21
	fsub	f0, f1, f0	! block 21
	fsw	f0, -76(sp)	! block 21
	flw	f0, 4(s1)	! block 21
	fsw	f0, -80(sp)	! block 21
	mv	t0, s0	! block 21
	subi	sp, sp, 88	! block 21
	sw	ra, 0(sp)	! block 21
	jal	ra, o_param_y.2604	! block 21
	lw	ra, 0(sp)	! block 21
	addi	sp, sp, 88	! block 21
	flw	f1, -80(sp)	! block 21
	fsub	f0, f1, f0	! block 21
	fsw	f0, -84(sp)	! block 21
	mv	t0, s0	! block 21
	subi	sp, sp, 88	! block 21
	sw	ra, 0(sp)	! block 21
	jal	ra, o_param_b.2596	! block 21
	lw	ra, 0(sp)	! block 21
	addi	sp, sp, 88	! block 21
	fsqrt	f0, f0	! block 21
	flw	f1, -84(sp)	! block 21
	fmul	f2, f1, f0	! block 21
	flw	f0, -72(sp)	! block 21
	fabs	f0, f0	! block 21
	la	tmp, l.6766
	flw	f1, 0(tmp)	! block 21
	fless	t0, f0, f1	! block 21
	bne	t0, zero, beq_else.11672
	flw	f0, -72(sp)	! block 22
	finv	f0, f0	! block 22
	fmul	f0, f2, f0	! block 22
	fabs	f0, f0	! block 22
	subi	sp, sp, 88	! block 22
	sw	ra, 0(sp)	! block 22
	jal	ra, atan.2504	! block 22
	lw	ra, 0(sp)	! block 22
	addi	sp, sp, 88	! block 22
	la	tmp, l.6769
	flw	f1, 0(tmp)	! block 22
	fmul	f0, f0, f1	! block 22
	la	tmp, l.6770
	flw	f1, 0(tmp)	! block 22
	finv	f1, f1	! block 22
	fmul	f1, f0, f1	! block 22
	jal	zero, beq_cont.11673
beq_else.11672:
	la	tmp, l.6767
	flw	f1, 0(tmp)	! block 23
beq_cont.11673:
	floor	f0, f1	! block 24
	fsub	f3, f1, f0	! block 24
	la	tmp, l.6775
	flw	f0, 0(tmp)	! block 24
	la	tmp, l.6776
	flw	f1, 0(tmp)	! block 24
	flw	f2, -76(sp)	! block 24
	fsub	f1, f1, f2	! block 24
	fsqr	f1, f1	! block 24
	fsub	f0, f0, f1	! block 24
	la	tmp, l.6776
	flw	f1, 0(tmp)	! block 24
	fsub	f1, f1, f3	! block 24
	fsqr	f1, f1	! block 24
	fsub	f0, f0, f1	! block 24
	fisneg	t0, f0	! block 24
	bne	t0, zero, beq_else.11674
	jal	zero, beq_cont.11675
beq_else.11674:
	la	tmp, l.6269
	flw	f0, 0(tmp)	! block 26
beq_cont.11675:
	la	tmp, l.6777
	flw	f1, 0(tmp)	! block 27
	fmul	f0, f1, f0	! block 27
	la	tmp, l.6778
	flw	f1, 0(tmp)	! block 27
	finv	f1, f1	! block 27
	fmul	f0, f0, f1	! block 27
	lw	s0, -4(sp)	! block 27
	lw	s1, -8(sp)	! block 27
	lw	t0, -12(sp)	! block 27
	fsw	f0, 8(t0)	! block 27
	ret
beq_else.11669:
	lw	s0, -4(sp)	! block 18
	lw	s1, -8(sp)	! block 18
	ret
add_light.2856:
	fsw	f8, -4(sp)	! block 1
	fmv	f8, f1	! block 1
	fsw	f2, -8(sp)	! block 1
	lw	t1, 8(t6)	! block 1
	lw	t0, 4(t6)	! block 1
	sw	t0, -12(sp)	! block 1
	fispos	t0, f0	! block 1
	bne	t0, zero, beq_else.11676
	jal	zero, beq_cont.11677
beq_else.11676:
	lw	t0, -12(sp)	! block 3
	subi	sp, sp, 16	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, vecaccum.2570	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 16	! block 3
beq_cont.11677:
	fispos	t0, f8	! block 4
	bne	t0, zero, beq_else.11678
	flw	f8, -4(sp)	! block 5
	ret
beq_else.11678:
	fsqr	f0, f8	! block 6
	fsqr	f0, f0	! block 6
	flw	f1, -8(sp)	! block 6
	fmul	f1, f0, f1	! block 6
	lw	t0, -12(sp)	! block 6
	flw	f0, 0(t0)	! block 6
	fadd	f0, f0, f1	! block 6
	lw	t0, -12(sp)	! block 6
	fsw	f0, 0(t0)	! block 6
	lw	t0, -12(sp)	! block 6
	flw	f0, 4(t0)	! block 6
	fadd	f0, f0, f1	! block 6
	lw	t0, -12(sp)	! block 6
	fsw	f0, 4(t0)	! block 6
	lw	t0, -12(sp)	! block 6
	flw	f0, 8(t0)	! block 6
	fadd	f0, f0, f1	! block 6
	flw	f8, -4(sp)	! block 6
	lw	t0, -12(sp)	! block 6
	fsw	f0, 8(t0)	! block 6
	ret
trace_reflections.2860:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	fsw	f8, -16(sp)	! block 1
	fsw	f9, -20(sp)	! block 1
	fsw	f10, -24(sp)	! block 1
	fsw	f11, -28(sp)	! block 1
	fmv	f9, f0	! block 1
	fmv	f8, f1	! block 1
	lw	t2, 32(t6)	! block 1
	sw	t2, -32(sp)	! block 1
	lw	t2, 28(t6)	! block 1
	sw	t2, -36(sp)	! block 1
	lw	t2, 24(t6)	! block 1
	sw	t2, -40(sp)	! block 1
	lw	t2, 20(t6)	! block 1
	sw	t2, -44(sp)	! block 1
	lw	t2, 16(t6)	! block 1
	sw	t2, -48(sp)	! block 1
	lw	t2, 12(t6)	! block 1
	sw	t2, -52(sp)	! block 1
	lw	t2, 8(t6)	! block 1
	sw	t2, -56(sp)	! block 1
	lw	t2, 4(t6)	! block 1
	sw	t2, -60(sp)	! block 1
	mv	s0, t0	! block 1
	sw	t1, -64(sp)	! block 1
loop.6802:
	blt	s0, zero, bge_else.11679
	slli	t1, s0, 2	! block 3
	lw	t0, -36(sp)	! block 3
	add	t0, t0, t1	! block 3
	lw	s1, 0(t0)	! block 3
	mv	t0, s1	! block 3
	subi	sp, sp, 72	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, r_dvec.2651	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 72	! block 3
	mv	s2, t0	! block 3
	lw	t6, -48(sp)	! block 3
	mv	t0, s2	! block 3
	subi	sp, sp, 72	! block 3
	sw	ra, 0(sp)	! block 3
	lw	tmp, 0(t6)	! block 3
	jalr	ra, tmp, 0	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 72	! block 3
	bne	t0, zero, beq_else.11680
	jal	zero, beq_cont.11681
beq_else.11680:
	lw	t0, -56(sp)	! block 6
	lw	t0, 0(t0)	! block 6
	slli	t1, t0, 2	! block 6
	lw	t0, -52(sp)	! block 6
	lw	t0, 0(t0)	! block 6
	add	t0, t1, t0	! block 6
	sw	t0, -68(sp)	! block 6
	mv	t0, s1	! block 6
	subi	sp, sp, 72	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, r_surface_id.2649	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 72	! block 6
	lw	t1, -68(sp)	! block 6
	bne	t1, t0, beq_else.11682
	lw	t0, -40(sp)	! block 7
	lw	t1, 0(t0)	! block 7
	lw	t6, -32(sp)	! block 7
	mv	t0, zero	! block 7
	subi	sp, sp, 72	! block 7
	sw	ra, 0(sp)	! block 7
	lw	tmp, 0(t6)	! block 7
	jalr	ra, tmp, 0	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 72	! block 7
	bne	t0, zero, beq_else.11684
	mv	t0, s2	! block 9
	subi	sp, sp, 72	! block 9
	sw	ra, 0(sp)	! block 9
	jal	ra, d_vec.2645	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 72	! block 9
	mv	t1, t0	! block 9
	lw	t0, -44(sp)	! block 9
	subi	sp, sp, 72	! block 9
	sw	ra, 0(sp)	! block 9
	jal	ra, veciprod.2562	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 72	! block 9
	fmv	f10, f0	! block 9
	mv	t0, s1	! block 9
	subi	sp, sp, 72	! block 9
	sw	ra, 0(sp)	! block 9
	jal	ra, r_bright.2653	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 72	! block 9
	fmv	f11, f0	! block 9
	fmul	f0, f9, f11	! block 9
	fmul	f10, f0, f10	! block 9
	mv	t0, s2	! block 9
	subi	sp, sp, 72	! block 9
	sw	ra, 0(sp)	! block 9
	jal	ra, d_vec.2645	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 72	! block 9
	mv	t1, t0	! block 9
	lw	t0, -64(sp)	! block 9
	subi	sp, sp, 72	! block 9
	sw	ra, 0(sp)	! block 9
	jal	ra, veciprod.2562	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 72	! block 9
	fmul	f1, f0, f11	! block 9
	lw	t6, -60(sp)	! block 9
	fmv	f0, f10	! block 9
	fmv	f2, f8	! block 9
	subi	sp, sp, 72	! block 9
	sw	ra, 0(sp)	! block 9
	lw	tmp, 0(t6)	! block 9
	jalr	ra, tmp, 0	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 72	! block 9
	jal	zero, beq_cont.11685
beq_else.11684:
beq_cont.11685:
	jal	zero, beq_cont.11683
beq_else.11682:
beq_cont.11683:
beq_cont.11681:
	subi	t0, s0, 1	! block 13
	lw	t1, -64(sp)	! block 13
	mv	s0, t0	! block 13
	sw	t1, -64(sp)	! block 13
	beq zero, zero, 	loop.6802
bge_else.11679:
	lw	s0, -4(sp)	! block 4
	lw	s1, -8(sp)	! block 4
	lw	s2, -12(sp)	! block 4
	flw	f8, -16(sp)	! block 4
	flw	f9, -20(sp)	! block 4
	flw	f10, -24(sp)	! block 4
	flw	f11, -28(sp)	! block 4
	ret
trace_ray.2865:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	fsw	f8, -16(sp)	! block 1
	fmv	f8, f0	! block 1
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
	lw	t3, 36(t6)	! block 1
	sw	t3, -64(sp)	! block 1
	lw	t3, 32(t6)	! block 1
	sw	t3, -68(sp)	! block 1
	lw	t3, 28(t6)	! block 1
	sw	t3, -72(sp)	! block 1
	lw	t3, 24(t6)	! block 1
	sw	t3, -76(sp)	! block 1
	lw	t3, 20(t6)	! block 1
	sw	t3, -80(sp)	! block 1
	lw	t3, 16(t6)	! block 1
	sw	t3, -84(sp)	! block 1
	lw	t3, 12(t6)	! block 1
	sw	t3, -88(sp)	! block 1
	lw	t3, 8(t6)	! block 1
	sw	t3, -92(sp)	! block 1
	lw	t3, 4(t6)	! block 1
	sw	t3, -96(sp)	! block 1
	mv	s0, t0	! block 1
	mv	s1, t1	! block 1
	sw	t2, -100(sp)	! block 1
	fsw	f1, -104(sp)	! block 1
loop.6811:
	li	t0, 4	! block 2
	blt	t0, s0, bge_else.11686
	lw	t0, -100(sp)	! block 3
	subi	sp, sp, 112	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, p_surface_ids.2630	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 112	! block 3
	sw	t0, -108(sp)	! block 3
	lw	t6, -72(sp)	! block 3
	mv	t0, s1	! block 3
	subi	sp, sp, 112	! block 3
	sw	ra, 0(sp)	! block 3
	lw	tmp, 0(t6)	! block 3
	jalr	ra, tmp, 0	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 112	! block 3
	bne	t0, zero, beq_else.11687
	li	t1, -1	! block 5
	slli	t2, s0, 2	! block 5
	lw	t0, -108(sp)	! block 5
	add	t0, t0, t2	! block 5
	sw	t1, 0(t0)	! block 5
	bne	s0, zero, beq_else.11688
	lw	s0, -4(sp)	! block 7
	lw	s1, -8(sp)	! block 7
	lw	s2, -12(sp)	! block 7
	flw	f8, -16(sp)	! block 7
	ret
beq_else.11688:
	mv	t0, s1	! block 8
	lw	t1, -68(sp)	! block 8
	subi	sp, sp, 112	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, veciprod.2562	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 112	! block 8
	fneg	f1, f0	! block 8
	fispos	t0, f1	! block 8
	bne	t0, zero, beq_else.11689
	lw	s0, -4(sp)	! block 9
	lw	s1, -8(sp)	! block 9
	lw	s2, -12(sp)	! block 9
	flw	f8, -16(sp)	! block 9
	ret
beq_else.11689:
	fsqr	f0, f1	! block 10
	fmul	f0, f0, f1	! block 10
	fmul	f0, f0, f8	! block 10
	lw	t0, -92(sp)	! block 10
	flw	f1, 0(t0)	! block 10
	fmul	f1, f0, f1	! block 10
	lw	t0, -48(sp)	! block 10
	flw	f0, 0(t0)	! block 10
	fadd	f0, f0, f1	! block 10
	lw	t0, -48(sp)	! block 10
	fsw	f0, 0(t0)	! block 10
	lw	t0, -48(sp)	! block 10
	flw	f0, 4(t0)	! block 10
	fadd	f0, f0, f1	! block 10
	lw	t0, -48(sp)	! block 10
	fsw	f0, 4(t0)	! block 10
	lw	t0, -48(sp)	! block 10
	flw	f0, 8(t0)	! block 10
	fadd	f0, f0, f1	! block 10
	lw	s0, -4(sp)	! block 10
	lw	s1, -8(sp)	! block 10
	lw	s2, -12(sp)	! block 10
	flw	f8, -16(sp)	! block 10
	lw	t0, -48(sp)	! block 10
	fsw	f0, 8(t0)	! block 10
	ret
beq_else.11687:
	lw	t0, -84(sp)	! block 6
	lw	t0, 0(t0)	! block 6
	sw	t0, -112(sp)	! block 6
	lw	t0, -112(sp)	! block 6
	slli	t1, t0, 2	! block 6
	lw	t0, -56(sp)	! block 6
	add	t0, t0, t1	! block 6
	lw	s2, 0(t0)	! block 6
	mv	t0, s2	! block 6
	subi	sp, sp, 120	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, o_reflectiontype.2588	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 120	! block 6
	sw	t0, -116(sp)	! block 6
	mv	t0, s2	! block 6
	subi	sp, sp, 120	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, o_diffuse.2608	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 120	! block 6
	fmul	f0, f0, f8	! block 6
	fsw	f0, -120(sp)	! block 6
	lw	t6, -88(sp)	! block 6
	mv	t0, s2	! block 6
	mv	t1, s1	! block 6
	subi	sp, sp, 128	! block 6
	sw	ra, 0(sp)	! block 6
	lw	tmp, 0(t6)	! block 6
	jalr	ra, tmp, 0	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 128	! block 6
	lw	t0, -36(sp)	! block 6
	lw	t1, -80(sp)	! block 6
	subi	sp, sp, 128	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, veccpy.2556	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 128	! block 6
	lw	t6, -20(sp)	! block 6
	mv	t0, s2	! block 6
	lw	t1, -80(sp)	! block 6
	subi	sp, sp, 128	! block 6
	sw	ra, 0(sp)	! block 6
	lw	tmp, 0(t6)	! block 6
	jalr	ra, tmp, 0	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 128	! block 6
	lw	t0, -112(sp)	! block 6
	slli	t1, t0, 2	! block 6
	lw	t0, -76(sp)	! block 6
	lw	t0, 0(t0)	! block 6
	add	t2, t1, t0	! block 6
	slli	t1, s0, 2	! block 6
	lw	t0, -108(sp)	! block 6
	add	t0, t0, t1	! block 6
	sw	t2, 0(t0)	! block 6
	lw	t0, -100(sp)	! block 6
	subi	sp, sp, 128	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, p_intersection_points.2628	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 128	! block 6
	slli	t1, s0, 2	! block 6
	add	t0, t0, t1	! block 6
	lw	t0, 0(t0)	! block 6
	lw	t1, -80(sp)	! block 6
	subi	sp, sp, 128	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, veccpy.2556	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 128	! block 6
	lw	t0, -100(sp)	! block 6
	subi	sp, sp, 128	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, p_calc_diffuse.2632	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 128	! block 6
	sw	t0, -124(sp)	! block 6
	mv	t0, s2	! block 6
	subi	sp, sp, 128	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, o_diffuse.2608	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 128	! block 6
	la	tmp, l.6776
	flw	f1, 0(tmp)	! block 6
	fless	t0, f0, f1	! block 6
	li	t1, 0	! block 6
	bne	t0, zero, beq_else.11690
	li	t2, 1	! block 11
	slli	t1, s0, 2	! block 11
	lw	t0, -124(sp)	! block 11
	add	t0, t0, t1	! block 11
	sw	t2, 0(t0)	! block 11
	lw	t0, -100(sp)	! block 11
	subi	sp, sp, 128	! block 11
	sw	ra, 0(sp)	! block 11
	jal	ra, p_energy.2634	! block 11
	lw	ra, 0(sp)	! block 11
	addi	sp, sp, 128	! block 11
	sw	t0, -128(sp)	! block 11
	slli	t1, s0, 2	! block 11
	lw	t0, -128(sp)	! block 11
	add	t0, t0, t1	! block 11
	lw	t0, 0(t0)	! block 11
	lw	t1, -32(sp)	! block 11
	subi	sp, sp, 136	! block 11
	sw	ra, 0(sp)	! block 11
	jal	ra, veccpy.2556	! block 11
	lw	ra, 0(sp)	! block 11
	addi	sp, sp, 136	! block 11
	slli	t1, s0, 2	! block 11
	lw	t0, -128(sp)	! block 11
	add	t0, t0, t1	! block 11
	lw	t0, 0(t0)	! block 11
	la	tmp, l.6821
	flw	f1, 0(tmp)	! block 11
	flw	f0, -120(sp)	! block 11
	fmul	f0, f1, f0	! block 11
	subi	sp, sp, 136	! block 11
	sw	ra, 0(sp)	! block 11
	jal	ra, vecscale.2577	! block 11
	lw	ra, 0(sp)	! block 11
	addi	sp, sp, 136	! block 11
	lw	t0, -100(sp)	! block 11
	subi	sp, sp, 136	! block 11
	sw	ra, 0(sp)	! block 11
	jal	ra, p_nvectors.2643	! block 11
	lw	ra, 0(sp)	! block 11
	addi	sp, sp, 136	! block 11
	slli	t1, s0, 2	! block 11
	add	t0, t0, t1	! block 11
	lw	t0, 0(t0)	! block 11
	lw	t1, -60(sp)	! block 11
	subi	sp, sp, 136	! block 11
	sw	ra, 0(sp)	! block 11
	jal	ra, veccpy.2556	! block 11
	lw	ra, 0(sp)	! block 11
	addi	sp, sp, 136	! block 11
	jal	zero, beq_cont.11691
beq_else.11690:
	slli	t2, s0, 2	! block 12
	lw	t0, -124(sp)	! block 12
	add	t0, t0, t2	! block 12
	sw	t1, 0(t0)	! block 12
beq_cont.11691:
	la	tmp, l.6823
	flw	f0, 0(tmp)	! block 13
	fsw	f0, -132(sp)	! block 13
	mv	t0, s1	! block 13
	lw	t1, -60(sp)	! block 13
	subi	sp, sp, 136	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, veciprod.2562	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 136	! block 13
	flw	f1, -132(sp)	! block 13
	fmul	f0, f1, f0	! block 13
	mv	t0, s1	! block 13
	lw	t1, -60(sp)	! block 13
	subi	sp, sp, 136	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, vecaccum.2570	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 136	! block 13
	mv	t0, s2	! block 13
	subi	sp, sp, 136	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, o_hilight.2610	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 136	! block 13
	fmul	f0, f0, f8	! block 13
	fsw	f0, -136(sp)	! block 13
	lw	t0, -52(sp)	! block 13
	lw	t1, 0(t0)	! block 13
	lw	t6, -40(sp)	! block 13
	mv	t0, zero	! block 13
	subi	sp, sp, 144	! block 13
	sw	ra, 0(sp)	! block 13
	lw	tmp, 0(t6)	! block 13
	jalr	ra, tmp, 0	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 144	! block 13
	bne	t0, zero, beq_else.11692
	lw	t0, -60(sp)	! block 14
	lw	t1, -68(sp)	! block 14
	subi	sp, sp, 144	! block 14
	sw	ra, 0(sp)	! block 14
	jal	ra, veciprod.2562	! block 14
	lw	ra, 0(sp)	! block 14
	addi	sp, sp, 144	! block 14
	fneg	f1, f0	! block 14
	flw	f0, -120(sp)	! block 14
	fmul	f0, f1, f0	! block 14
	fsw	f0, -140(sp)	! block 14
	mv	t0, s1	! block 14
	lw	t1, -68(sp)	! block 14
	subi	sp, sp, 144	! block 14
	sw	ra, 0(sp)	! block 14
	jal	ra, veciprod.2562	! block 14
	lw	ra, 0(sp)	! block 14
	addi	sp, sp, 144	! block 14
	fneg	f1, f0	! block 14
	lw	t6, -96(sp)	! block 14
	flw	f0, -140(sp)	! block 14
	flw	f2, -136(sp)	! block 14
	subi	sp, sp, 144	! block 14
	sw	ra, 0(sp)	! block 14
	lw	tmp, 0(t6)	! block 14
	jalr	ra, tmp, 0	! block 14
	lw	ra, 0(sp)	! block 14
	addi	sp, sp, 144	! block 14
	jal	zero, beq_cont.11693
beq_else.11692:
beq_cont.11693:
	lw	t6, -44(sp)	! block 16
	lw	t0, -80(sp)	! block 16
	subi	sp, sp, 144	! block 16
	sw	ra, 0(sp)	! block 16
	lw	tmp, 0(t6)	! block 16
	jalr	ra, tmp, 0	! block 16
	lw	ra, 0(sp)	! block 16
	addi	sp, sp, 144	! block 16
	lw	t0, -64(sp)	! block 16
	lw	t0, 0(t0)	! block 16
	subi	t0, t0, 1	! block 16
	lw	t6, -24(sp)	! block 16
	mv	t1, s1	! block 16
	flw	f0, -120(sp)	! block 16
	flw	f1, -136(sp)	! block 16
	subi	sp, sp, 144	! block 16
	sw	ra, 0(sp)	! block 16
	lw	tmp, 0(t6)	! block 16
	jalr	ra, tmp, 0	! block 16
	lw	ra, 0(sp)	! block 16
	addi	sp, sp, 144	! block 16
	la	tmp, l.6826
	flw	f0, 0(tmp)	! block 16
	fless	t0, f0, f8	! block 16
	bne	t0, zero, beq_else.11694
	lw	s0, -4(sp)	! block 17
	lw	s1, -8(sp)	! block 17
	lw	s2, -12(sp)	! block 17
	flw	f8, -16(sp)	! block 17
	ret
beq_else.11694:
	li	t0, 4	! block 18
	blt	s0, t0, bge_else.11695
	jal	zero, bge_cont.11696
bge_else.11695:
	addi	t0, s0, 1	! block 20
	li	t1, -1	! block 20
	slli	t2, t0, 2	! block 20
	lw	t0, -108(sp)	! block 20
	add	t0, t0, t2	! block 20
	sw	t1, 0(t0)	! block 20
bge_cont.11696:
	li	t1, 2	! block 21
	lw	t0, -116(sp)	! block 21
	bne	t0, t1, beq_else.11697
	la	tmp, l.6251
	flw	f0, 0(tmp)	! block 22
	fsw	f0, -144(sp)	! block 22
	mv	t0, s2	! block 22
	subi	sp, sp, 152	! block 22
	sw	ra, 0(sp)	! block 22
	jal	ra, o_diffuse.2608	! block 22
	lw	ra, 0(sp)	! block 22
	addi	sp, sp, 152	! block 22
	flw	f1, -144(sp)	! block 22
	fsub	f0, f1, f0	! block 22
	fmul	f8, f0, f8	! block 22
	addi	t1, s0, 1	! block 22
	lw	t0, -28(sp)	! block 22
	flw	f1, 0(t0)	! block 22
	flw	f0, -104(sp)	! block 22
	fadd	f0, f1, f0	! block 22
	mv	t0, s1	! block 22
	lw	t2, -100(sp)	! block 22
	mv	s0, t1	! block 22
	mv	s1, t0	! block 22
	sw	t2, -100(sp)	! block 22
	fsw	f0, -104(sp)	! block 22
	beq zero, zero, 	loop.6811
beq_else.11697:
	lw	s0, -4(sp)	! block 23
	lw	s1, -8(sp)	! block 23
	lw	s2, -12(sp)	! block 23
	flw	f8, -16(sp)	! block 23
	ret
bge_else.11686:
	lw	s0, -4(sp)	! block 4
	lw	s1, -8(sp)	! block 4
	lw	s2, -12(sp)	! block 4
	flw	f8, -16(sp)	! block 4
	ret
trace_diffuse_ray.2871:
	sw	s0, -4(sp)	! block 1
	mv	t1, t6	! block 1
	sw	t0, -8(sp)	! block 1
	fsw	f0, -12(sp)	! block 1
	lw	t0, 48(t1)	! block 1
	sw	t0, -16(sp)	! block 1
	lw	t0, 44(t1)	! block 1
	sw	t0, -20(sp)	! block 1
	lw	t0, 40(t1)	! block 1
	sw	t0, -24(sp)	! block 1
	lw	t0, 36(t1)	! block 1
	sw	t0, -28(sp)	! block 1
	lw	s0, 32(t1)	! block 1
	lw	t0, 28(t1)	! block 1
	sw	t0, -32(sp)	! block 1
	lw	t0, 24(t1)	! block 1
	sw	t0, -36(sp)	! block 1
	lw	t6, 20(t1)	! block 1
	lw	t0, 16(t1)	! block 1
	sw	t0, -40(sp)	! block 1
	lw	t0, 12(t1)	! block 1
	sw	t0, -44(sp)	! block 1
	lw	t0, 8(t1)	! block 1
	sw	t0, -48(sp)	! block 1
	lw	t0, 4(t1)	! block 1
	sw	t0, -52(sp)	! block 1
	lw	t0, -8(sp)	! block 1
	subi	sp, sp, 56	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 56	! block 1
	bne	t0, zero, beq_else.11698
	lw	s0, -4(sp)	! block 2
	ret
beq_else.11698:
	lw	t0, -44(sp)	! block 3
	lw	t0, 0(t0)	! block 3
	slli	t0, t0, 2	! block 3
	add	t0, s0, t0	! block 3
	lw	s0, 0(t0)	! block 3
	lw	t0, -8(sp)	! block 3
	subi	sp, sp, 56	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, d_vec.2645	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 56	! block 3
	mv	t1, t0	! block 3
	lw	t6, -48(sp)	! block 3
	mv	t0, s0	! block 3
	subi	sp, sp, 56	! block 3
	sw	ra, 0(sp)	! block 3
	lw	tmp, 0(t6)	! block 3
	jalr	ra, tmp, 0	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 56	! block 3
	lw	t6, -16(sp)	! block 3
	mv	t0, s0	! block 3
	lw	t1, -40(sp)	! block 3
	subi	sp, sp, 56	! block 3
	sw	ra, 0(sp)	! block 3
	lw	tmp, 0(t6)	! block 3
	jalr	ra, tmp, 0	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 56	! block 3
	lw	t0, -28(sp)	! block 3
	lw	t1, 0(t0)	! block 3
	lw	t6, -24(sp)	! block 3
	mv	t0, zero	! block 3
	subi	sp, sp, 56	! block 3
	sw	ra, 0(sp)	! block 3
	lw	tmp, 0(t6)	! block 3
	jalr	ra, tmp, 0	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 56	! block 3
	bne	t0, zero, beq_else.11699
	lw	t0, -32(sp)	! block 4
	lw	t1, -36(sp)	! block 4
	subi	sp, sp, 56	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, veciprod.2562	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 56	! block 4
	fneg	f0, f0	! block 4
	fispos	t0, f0	! block 4
	bne	t0, zero, beq_else.11700
	la	tmp, l.6269
	flw	f0, 0(tmp)	! block 6
	jal	zero, beq_cont.11701
beq_else.11700:
beq_cont.11701:
	flw	f1, -12(sp)	! block 8
	fmul	f0, f0, f1	! block 8
	fsw	f0, -56(sp)	! block 8
	mv	t0, s0	! block 8
	subi	sp, sp, 64	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, o_diffuse.2608	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 64	! block 8
	flw	f1, -56(sp)	! block 8
	fmul	f0, f1, f0	! block 8
	lw	t0, -52(sp)	! block 8
	lw	t1, -20(sp)	! block 8
	lw	s0, -4(sp)	! block 8
	jal	zero, vecaccum.2570	! block 8
beq_else.11699:
	lw	s0, -4(sp)	! block 5
	ret
iter_trace_diffuse_rays.2874:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	mv	t4, t6	! block 1
	lw	t4, 4(t4)	! block 1
	sw	t4, -16(sp)	! block 1
	mv	s1, t0	! block 1
	mv	s2, t1	! block 1
	sw	t2, -20(sp)	! block 1
	mv	s0, t3	! block 1
loop.6845:
	blt	s0, zero, bge_else.11702
	slli	t0, s0, 2	! block 3
	add	t0, s1, t0	! block 3
	lw	t0, 0(t0)	! block 3
	subi	sp, sp, 24	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, d_vec.2645	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 24	! block 3
	mv	t1, s2	! block 3
	subi	sp, sp, 24	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, veciprod.2562	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 24	! block 3
	fisneg	t0, f0	! block 3
	bne	t0, zero, beq_else.11703
	slli	t0, s0, 2	! block 5
	add	t0, s1, t0	! block 5
	lw	t0, 0(t0)	! block 5
	la	tmp, l.6851
	flw	f1, 0(tmp)	! block 5
	finv	f1, f1	! block 5
	fmul	f0, f0, f1	! block 5
	lw	t6, -16(sp)	! block 5
	subi	sp, sp, 24	! block 5
	sw	ra, 0(sp)	! block 5
	lw	tmp, 0(t6)	! block 5
	jalr	ra, tmp, 0	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 24	! block 5
	jal	zero, beq_cont.11704
beq_else.11703:
	addi	t0, s0, 1	! block 6
	slli	t0, t0, 2	! block 6
	add	t0, s1, t0	! block 6
	lw	t0, 0(t0)	! block 6
	la	tmp, l.6848
	flw	f1, 0(tmp)	! block 6
	finv	f1, f1	! block 6
	fmul	f0, f0, f1	! block 6
	lw	t6, -16(sp)	! block 6
	subi	sp, sp, 24	! block 6
	sw	ra, 0(sp)	! block 6
	lw	tmp, 0(t6)	! block 6
	jalr	ra, tmp, 0	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 24	! block 6
beq_cont.11704:
	subi	t0, s0, 2	! block 7
	mv	t2, s1	! block 7
	mv	t1, s2	! block 7
	lw	t3, -20(sp)	! block 7
	mv	s1, t2	! block 7
	mv	s2, t1	! block 7
	sw	t3, -20(sp)	! block 7
	mv	s0, t0	! block 7
	beq zero, zero, 	loop.6845
bge_else.11702:
	lw	s0, -4(sp)	! block 4
	lw	s1, -8(sp)	! block 4
	lw	s2, -12(sp)	! block 4
	ret
trace_diffuse_rays.2879:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	sw	t0, -16(sp)	! block 1
	mv	s1, t1	! block 1
	mv	s0, t2	! block 1
	lw	t0, 8(t6)	! block 1
	lw	s2, 4(t6)	! block 1
	mv	t6, t0	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	li	t3, 118	! block 1
	mv	t6, s2	! block 1
	lw	t0, -16(sp)	! block 1
	mv	t1, s1	! block 1
	mv	t2, s0	! block 1
	lw	s0, -4(sp)	! block 1
	lw	s1, -8(sp)	! block 1
	lw	s2, -12(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	zero, tmp, 0	! block 1
trace_diffuse_ray_80percent.2883:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	sw	t0, -16(sp)	! block 1
	mv	s2, t1	! block 1
	mv	s1, t2	! block 1
	lw	s0, 8(t6)	! block 1
	lw	t0, 4(t6)	! block 1
	sw	t0, -20(sp)	! block 1
	lw	t0, -16(sp)	! block 1
	bne	t0, zero, beq_else.11705
	jal	zero, beq_cont.11706
beq_else.11705:
	lw	t0, -20(sp)	! block 3
	lw	t0, 0(t0)	! block 3
	mv	t6, s0	! block 3
	mv	t1, s2	! block 3
	mv	t2, s1	! block 3
	subi	sp, sp, 24	! block 3
	sw	ra, 0(sp)	! block 3
	lw	tmp, 0(t6)	! block 3
	jalr	ra, tmp, 0	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 24	! block 3
beq_cont.11706:
	li	t1, 1	! block 4
	lw	t0, -16(sp)	! block 4
	bne	t0, t1, beq_else.11707
	jal	zero, beq_cont.11708
beq_else.11707:
	lw	t0, -20(sp)	! block 6
	lw	t0, 4(t0)	! block 6
	mv	t6, s0	! block 6
	mv	t1, s2	! block 6
	mv	t2, s1	! block 6
	subi	sp, sp, 24	! block 6
	sw	ra, 0(sp)	! block 6
	lw	tmp, 0(t6)	! block 6
	jalr	ra, tmp, 0	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 24	! block 6
beq_cont.11708:
	li	t1, 2	! block 7
	lw	t0, -16(sp)	! block 7
	bne	t0, t1, beq_else.11709
	jal	zero, beq_cont.11710
beq_else.11709:
	lw	t0, -20(sp)	! block 9
	lw	t0, 8(t0)	! block 9
	mv	t6, s0	! block 9
	mv	t1, s2	! block 9
	mv	t2, s1	! block 9
	subi	sp, sp, 24	! block 9
	sw	ra, 0(sp)	! block 9
	lw	tmp, 0(t6)	! block 9
	jalr	ra, tmp, 0	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 24	! block 9
beq_cont.11710:
	li	t1, 3	! block 10
	lw	t0, -16(sp)	! block 10
	bne	t0, t1, beq_else.11711
	jal	zero, beq_cont.11712
beq_else.11711:
	lw	t0, -20(sp)	! block 12
	lw	t0, 12(t0)	! block 12
	mv	t6, s0	! block 12
	mv	t1, s2	! block 12
	mv	t2, s1	! block 12
	subi	sp, sp, 24	! block 12
	sw	ra, 0(sp)	! block 12
	lw	tmp, 0(t6)	! block 12
	jalr	ra, tmp, 0	! block 12
	lw	ra, 0(sp)	! block 12
	addi	sp, sp, 24	! block 12
beq_cont.11712:
	li	t1, 4	! block 13
	lw	t0, -16(sp)	! block 13
	bne	t0, t1, beq_else.11713
	lw	s0, -4(sp)	! block 14
	lw	s1, -8(sp)	! block 14
	lw	s2, -12(sp)	! block 14
	ret
beq_else.11713:
	lw	t0, -20(sp)	! block 15
	lw	t0, 16(t0)	! block 15
	mv	t6, s0	! block 15
	mv	t1, s2	! block 15
	mv	t2, s1	! block 15
	lw	s0, -4(sp)	! block 15
	lw	s1, -8(sp)	! block 15
	lw	s2, -12(sp)	! block 15
	lw	tmp, 0(t6)	! block 15
	jalr	zero, tmp, 0	! block 15
calc_diffuse_using_1point.2887:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	mv	s0, t0	! block 1
	mv	s1, t1	! block 1
	lw	t0, 12(t6)	! block 1
	sw	t0, -16(sp)	! block 1
	lw	t0, 8(t6)	! block 1
	sw	t0, -20(sp)	! block 1
	lw	s2, 4(t6)	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, p_received_ray_20percent.2636	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	sw	t0, -24(sp)	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, p_nvectors.2643	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	sw	t0, -28(sp)	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, p_intersection_points.2628	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	sw	t0, -32(sp)	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, p_energy.2634	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	sw	t0, -36(sp)	! block 1
	slli	t1, s1, 2	! block 1
	lw	t0, -24(sp)	! block 1
	add	t0, t0, t1	! block 1
	lw	t1, 0(t0)	! block 1
	mv	t0, s2	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, veccpy.2556	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, p_group_id.2638	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	slli	t2, s1, 2	! block 1
	lw	t1, -28(sp)	! block 1
	add	t1, t1, t2	! block 1
	lw	t1, 0(t1)	! block 1
	slli	t3, s1, 2	! block 1
	lw	t2, -32(sp)	! block 1
	add	t2, t2, t3	! block 1
	lw	t2, 0(t2)	! block 1
	lw	t6, -16(sp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	slli	t1, s1, 2	! block 1
	lw	t0, -36(sp)	! block 1
	add	t0, t0, t1	! block 1
	lw	t1, 0(t0)	! block 1
	lw	t0, -20(sp)	! block 1
	mv	t2, s2	! block 1
	lw	s0, -4(sp)	! block 1
	lw	s1, -8(sp)	! block 1
	lw	s2, -12(sp)	! block 1
	jal	zero, vecaccumv.2580	! block 1
calc_diffuse_using_5points.2890:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	mv	t5, t6	! block 1
	mv	s0, t0	! block 1
	sw	t2, -16(sp)	! block 1
	sw	t3, -20(sp)	! block 1
	mv	s1, t4	! block 1
	lw	t0, 8(t5)	! block 1
	sw	t0, -24(sp)	! block 1
	lw	s2, 4(t5)	! block 1
	slli	t0, s0, 2	! block 1
	add	t0, t1, t0	! block 1
	lw	t0, 0(t0)	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, p_received_ray_20percent.2636	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	sw	t0, -28(sp)	! block 1
	subi	t0, s0, 1	! block 1
	slli	t1, t0, 2	! block 1
	lw	t0, -16(sp)	! block 1
	add	t0, t0, t1	! block 1
	lw	t0, 0(t0)	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, p_received_ray_20percent.2636	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	sw	t0, -32(sp)	! block 1
	slli	t1, s0, 2	! block 1
	lw	t0, -16(sp)	! block 1
	add	t0, t0, t1	! block 1
	lw	t0, 0(t0)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, p_received_ray_20percent.2636	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	sw	t0, -36(sp)	! block 1
	addi	t0, s0, 1	! block 1
	slli	t1, t0, 2	! block 1
	lw	t0, -16(sp)	! block 1
	add	t0, t0, t1	! block 1
	lw	t0, 0(t0)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, p_received_ray_20percent.2636	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	sw	t0, -40(sp)	! block 1
	slli	t1, s0, 2	! block 1
	lw	t0, -20(sp)	! block 1
	add	t0, t0, t1	! block 1
	lw	t0, 0(t0)	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, p_received_ray_20percent.2636	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	sw	t0, -44(sp)	! block 1
	slli	t1, s1, 2	! block 1
	lw	t0, -28(sp)	! block 1
	add	t0, t0, t1	! block 1
	lw	t1, 0(t0)	! block 1
	mv	t0, s2	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, veccpy.2556	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	slli	t1, s1, 2	! block 1
	lw	t0, -32(sp)	! block 1
	add	t0, t0, t1	! block 1
	lw	t1, 0(t0)	! block 1
	mv	t0, s2	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, vecadd.2574	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	slli	t1, s1, 2	! block 1
	lw	t0, -36(sp)	! block 1
	add	t0, t0, t1	! block 1
	lw	t1, 0(t0)	! block 1
	mv	t0, s2	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, vecadd.2574	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	slli	t1, s1, 2	! block 1
	lw	t0, -40(sp)	! block 1
	add	t0, t0, t1	! block 1
	lw	t1, 0(t0)	! block 1
	mv	t0, s2	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, vecadd.2574	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	slli	t1, s1, 2	! block 1
	lw	t0, -44(sp)	! block 1
	add	t0, t0, t1	! block 1
	lw	t1, 0(t0)	! block 1
	mv	t0, s2	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, vecadd.2574	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	slli	t1, s0, 2	! block 1
	lw	t0, -16(sp)	! block 1
	add	t0, t0, t1	! block 1
	lw	t0, 0(t0)	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, p_energy.2634	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	slli	t1, s1, 2	! block 1
	add	t0, t0, t1	! block 1
	lw	t1, 0(t0)	! block 1
	lw	t0, -24(sp)	! block 1
	mv	t2, s2	! block 1
	lw	s0, -4(sp)	! block 1
	lw	s1, -8(sp)	! block 1
	lw	s2, -12(sp)	! block 1
	jal	zero, vecaccumv.2580	! block 1
do_without_neighbors.2896:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	lw	t2, 4(t6)	! block 1
	sw	t2, -12(sp)	! block 1
	mv	s1, t0	! block 1
	mv	s0, t1	! block 1
loop.6878:
	li	t0, 4	! block 2
	blt	t0, s0, bge_else.11714
	mv	t0, s1	! block 3
	subi	sp, sp, 16	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, p_surface_ids.2630	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 16	! block 3
	slli	t1, s0, 2	! block 3
	add	t0, t0, t1	! block 3
	lw	t0, 0(t0)	! block 3
	blt	t0, zero, bge_else.11715
	mv	t0, s1	! block 5
	subi	sp, sp, 16	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, p_calc_diffuse.2632	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 16	! block 5
	slli	t1, s0, 2	! block 5
	add	t0, t0, t1	! block 5
	lw	t0, 0(t0)	! block 5
	bne	t0, zero, beq_else.11716
	jal	zero, beq_cont.11717
beq_else.11716:
	lw	t6, -12(sp)	! block 8
	mv	t0, s1	! block 8
	mv	t1, s0	! block 8
	subi	sp, sp, 16	! block 8
	sw	ra, 0(sp)	! block 8
	lw	tmp, 0(t6)	! block 8
	jalr	ra, tmp, 0	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 16	! block 8
beq_cont.11717:
	addi	t0, s0, 1	! block 9
	mv	t1, s1	! block 9
	mv	s1, t1	! block 9
	mv	s0, t0	! block 9
	beq zero, zero, 	loop.6878
bge_else.11715:
	lw	s0, -4(sp)	! block 6
	lw	s1, -8(sp)	! block 6
	ret
bge_else.11714:
	lw	s0, -4(sp)	! block 4
	lw	s1, -8(sp)	! block 4
	ret
neighbors_exist.2899:
	mv	t3, t6	! block 1
	lw	t2, 4(t3)	! block 1
	lw	t4, 4(t2)	! block 1
	addi	t3, t1, 1	! block 1
	blt	t3, t4, bge_else.11718
	li	t0, 0	! block 2
	ret
bge_else.11718:
	blt	zero, t1, bge_else.11719
	li	t0, 0	! block 4
	ret
bge_else.11719:
	lw	t2, 0(t2)	! block 5
	addi	t1, t0, 1	! block 5
	blt	t1, t2, bge_else.11720
	li	t0, 0	! block 6
	ret
bge_else.11720:
	blt	zero, t0, bge_else.11721
	li	t0, 0	! block 8
	ret
bge_else.11721:
	li	t0, 1	! block 9
	ret
get_surface_id.2903:
	sw	s0, -4(sp)	! block 1
	mv	s0, t1	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, p_surface_ids.2630	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	slli	t1, s0, 2	! block 1
	add	t0, t0, t1	! block 1
	lw	s0, -4(sp)	! block 1
	lw	t0, 0(t0)	! block 1
	ret
neighbors_are_available.2906:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	mv	s0, t0	! block 1
	sw	t1, -12(sp)	! block 1
	sw	t2, -16(sp)	! block 1
	sw	t3, -20(sp)	! block 1
	mv	s1, t4	! block 1
	slli	t1, s0, 2	! block 1
	lw	t0, -16(sp)	! block 1
	add	t0, t0, t1	! block 1
	lw	t0, 0(t0)	! block 1
	mv	t1, s1	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, get_surface_id.2903	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	sw	t0, -24(sp)	! block 1
	slli	t1, s0, 2	! block 1
	lw	t0, -12(sp)	! block 1
	add	t0, t0, t1	! block 1
	lw	t0, 0(t0)	! block 1
	mv	t1, s1	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, get_surface_id.2903	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	lw	t1, -24(sp)	! block 1
	bne	t0, t1, beq_else.11722
	slli	t1, s0, 2	! block 2
	lw	t0, -20(sp)	! block 2
	add	t0, t0, t1	! block 2
	lw	t0, 0(t0)	! block 2
	mv	t1, s1	! block 2
	subi	sp, sp, 32	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, get_surface_id.2903	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 32	! block 2
	lw	t1, -24(sp)	! block 2
	bne	t0, t1, beq_else.11723
	subi	t0, s0, 1	! block 4
	slli	t1, t0, 2	! block 4
	lw	t0, -16(sp)	! block 4
	add	t0, t0, t1	! block 4
	lw	t0, 0(t0)	! block 4
	mv	t1, s1	! block 4
	subi	sp, sp, 32	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, get_surface_id.2903	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 32	! block 4
	lw	t1, -24(sp)	! block 4
	bne	t0, t1, beq_else.11724
	addi	t0, s0, 1	! block 6
	slli	t1, t0, 2	! block 6
	lw	t0, -16(sp)	! block 6
	add	t0, t0, t1	! block 6
	lw	t0, 0(t0)	! block 6
	mv	t1, s1	! block 6
	subi	sp, sp, 32	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, get_surface_id.2903	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 32	! block 6
	lw	t1, -24(sp)	! block 6
	bne	t0, t1, beq_else.11725
	lw	s0, -4(sp)	! block 8
	lw	s1, -8(sp)	! block 8
	li	t0, 1	! block 8
	ret
beq_else.11725:
	lw	s0, -4(sp)	! block 9
	lw	s1, -8(sp)	! block 9
	li	t0, 0	! block 9
	ret
beq_else.11724:
	lw	s0, -4(sp)	! block 7
	lw	s1, -8(sp)	! block 7
	li	t0, 0	! block 7
	ret
beq_else.11723:
	lw	s0, -4(sp)	! block 5
	lw	s1, -8(sp)	! block 5
	li	t0, 0	! block 5
	ret
beq_else.11722:
	lw	s0, -4(sp)	! block 3
	lw	s1, -8(sp)	! block 3
	li	t0, 0	! block 3
	ret
try_exploit_neighbors.2912:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	mv	s1, t0	! block 1
	mv	s0, t1	! block 1
	mv	t0, t2	! block 1
	lw	t1, 8(t6)	! block 1
	sw	t1, -16(sp)	! block 1
	lw	t1, 4(t6)	! block 1
	sw	t1, -20(sp)	! block 1
	sw	s0, -24(sp)	! block 1
	sw	t0, -28(sp)	! block 1
	mv	s2, t3	! block 1
	sw	t4, -32(sp)	! block 1
	mv	s0, t5	! block 1
loop.6891:
	slli	t0, s1, 2	! block 2
	add	t0, s2, t0	! block 2
	lw	t0, 0(t0)	! block 2
	sw	t0, -36(sp)	! block 2
	li	t0, 4	! block 2
	blt	t0, s0, bge_else.11726
	lw	t0, -36(sp)	! block 3
	mv	t1, s0	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, get_surface_id.2903	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
	blt	t0, zero, bge_else.11727
	mv	t0, s1	! block 5
	lw	t1, -28(sp)	! block 5
	mv	t2, s2	! block 5
	lw	t3, -32(sp)	! block 5
	mv	t4, s0	! block 5
	subi	sp, sp, 40	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, neighbors_are_available.2906	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 40	! block 5
	bne	t0, zero, beq_else.11728
	slli	t0, s1, 2	! block 7
	add	t0, s2, t0	! block 7
	lw	t0, 0(t0)	! block 7
	lw	t6, -16(sp)	! block 7
	mv	t1, s0	! block 7
	lw	s0, -4(sp)	! block 7
	lw	s1, -8(sp)	! block 7
	lw	s2, -12(sp)	! block 7
	lw	tmp, 0(t6)	! block 7
	jalr	zero, tmp, 0	! block 7
beq_else.11728:
	lw	t0, -36(sp)	! block 8
	subi	sp, sp, 40	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, p_calc_diffuse.2632	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 40	! block 8
	slli	t1, s0, 2	! block 8
	add	t0, t0, t1	! block 8
	lw	t0, 0(t0)	! block 8
	bne	t0, zero, beq_else.11729
	jal	zero, beq_cont.11730
beq_else.11729:
	lw	t6, -20(sp)	! block 10
	mv	t0, s1	! block 10
	lw	t1, -28(sp)	! block 10
	mv	t2, s2	! block 10
	lw	t3, -32(sp)	! block 10
	mv	t4, s0	! block 10
	subi	sp, sp, 40	! block 10
	sw	ra, 0(sp)	! block 10
	lw	tmp, 0(t6)	! block 10
	jalr	ra, tmp, 0	! block 10
	lw	ra, 0(sp)	! block 10
	addi	sp, sp, 40	! block 10
beq_cont.11730:
	addi	t0, s0, 1	! block 11
	mv	t2, s1	! block 11
	lw	t5, -24(sp)	! block 11
	lw	t4, -28(sp)	! block 11
	mv	t1, s2	! block 11
	lw	t3, -32(sp)	! block 11
	mv	s1, t2	! block 11
	sw	t5, -24(sp)	! block 11
	sw	t4, -28(sp)	! block 11
	mv	s2, t1	! block 11
	sw	t3, -32(sp)	! block 11
	mv	s0, t0	! block 11
	beq zero, zero, 	loop.6891
bge_else.11727:
	lw	s0, -4(sp)	! block 6
	lw	s1, -8(sp)	! block 6
	lw	s2, -12(sp)	! block 6
	ret
bge_else.11726:
	lw	s0, -4(sp)	! block 4
	lw	s1, -8(sp)	! block 4
	lw	s2, -12(sp)	! block 4
	ret
write_ppm_header.2919:
	sw	s0, -4(sp)	! block 1
	lw	s0, 4(t6)	! block 1
	li	t1, 80	! block 1
	print_char	t1	! block 1
	addi	t0, t0, 48	! block 1
	print_char	t0	! block 1
	li	t0, 10	! block 1
	print_char	t0	! block 1
	lw	t0, 0(s0)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, print_int.2506	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	li	t0, 32	! block 1
	print_char	t0	! block 1
	lw	t0, 4(s0)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, print_int.2506	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	li	t0, 32	! block 1
	print_char	t0	! block 1
	li	t0, 255	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, print_int.2506	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	li	t0, 10	! block 1
	lw	s0, -4(sp)	! block 1
	print_char	t0	! block 1
	ret
write_rgb_element_int.2921:
	ftoi	t0, f0	! block 1
	li	t1, 255	! block 1
	blt	t1, t0, bge_else.11731
	blt	t0, zero, bge_else.11733
	jal	zero, bge_cont.11734
bge_else.11733:
	li	t0, 0	! block 5
bge_cont.11734:
	jal	zero, bge_cont.11732
bge_else.11731:
	li	t0, 255	! block 3
bge_cont.11732:
	jal	zero, print_int.2506	! block 7
write_rgb_element_char.2923:
	ftoi	t0, f0	! block 1
	li	t1, 255	! block 1
	blt	t1, t0, bge_else.11735
	blt	t0, zero, bge_else.11737
	jal	zero, bge_cont.11738
bge_else.11737:
	li	t0, 0	! block 5
bge_cont.11738:
	jal	zero, bge_cont.11736
bge_else.11735:
	li	t0, 255	! block 3
bge_cont.11736:
	print_char	t0	! block 7
	ret
write_rgb.2925:
	sw	s0, -4(sp)	! block 1
	lw	s0, 4(t6)	! block 1
	li	t1, 3	! block 1
	bne	t0, t1, beq_else.11739
	flw	f0, 0(s0)	! block 2
	subi	sp, sp, 8	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, write_rgb_element_int.2921	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 8	! block 2
	li	t0, 32	! block 2
	print_char	t0	! block 2
	flw	f0, 4(s0)	! block 2
	subi	sp, sp, 8	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, write_rgb_element_int.2921	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 8	! block 2
	li	t0, 32	! block 2
	print_char	t0	! block 2
	flw	f0, 8(s0)	! block 2
	subi	sp, sp, 8	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, write_rgb_element_int.2921	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 8	! block 2
	li	t0, 10	! block 2
	lw	s0, -4(sp)	! block 2
	print_char	t0	! block 2
	ret
beq_else.11739:
	flw	f0, 0(s0)	! block 3
	subi	sp, sp, 8	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, write_rgb_element_char.2923	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 8	! block 3
	flw	f0, 4(s0)	! block 3
	subi	sp, sp, 8	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, write_rgb_element_char.2923	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 8	! block 3
	flw	f0, 8(s0)	! block 3
	lw	s0, -4(sp)	! block 3
	jal	zero, write_rgb_element_char.2923	! block 3
pretrace_diffuse_rays.2927:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	lw	t2, 12(t6)	! block 1
	sw	t2, -16(sp)	! block 1
	lw	t2, 8(t6)	! block 1
	sw	t2, -20(sp)	! block 1
	lw	t2, 4(t6)	! block 1
	sw	t2, -24(sp)	! block 1
	mv	s0, t0	! block 1
	mv	s1, t1	! block 1
loop.6909:
	li	t0, 4	! block 2
	blt	t0, s1, bge_else.11740
	mv	t0, s0	! block 3
	mv	t1, s1	! block 3
	subi	sp, sp, 32	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, get_surface_id.2903	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 32	! block 3
	blt	t0, zero, bge_else.11741
	mv	t0, s0	! block 5
	subi	sp, sp, 32	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, p_calc_diffuse.2632	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 32	! block 5
	slli	t1, s1, 2	! block 5
	add	t0, t0, t1	! block 5
	lw	t0, 0(t0)	! block 5
	bne	t0, zero, beq_else.11742
	jal	zero, beq_cont.11743
beq_else.11742:
	mv	t0, s0	! block 8
	subi	sp, sp, 32	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, p_group_id.2638	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 32	! block 8
	mv	s2, t0	! block 8
	lw	t0, -24(sp)	! block 8
	subi	sp, sp, 32	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, vecbzero.2554	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 32	! block 8
	mv	t0, s0	! block 8
	subi	sp, sp, 32	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, p_nvectors.2643	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 32	! block 8
	sw	t0, -28(sp)	! block 8
	mv	t0, s0	! block 8
	subi	sp, sp, 32	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, p_intersection_points.2628	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 32	! block 8
	mv	t2, t0	! block 8
	slli	t1, s2, 2	! block 8
	lw	t0, -20(sp)	! block 8
	add	t0, t0, t1	! block 8
	lw	t0, 0(t0)	! block 8
	slli	t3, s1, 2	! block 8
	lw	t1, -28(sp)	! block 8
	add	t1, t1, t3	! block 8
	lw	t1, 0(t1)	! block 8
	slli	t3, s1, 2	! block 8
	add	t2, t2, t3	! block 8
	lw	t2, 0(t2)	! block 8
	lw	t6, -16(sp)	! block 8
	subi	sp, sp, 32	! block 8
	sw	ra, 0(sp)	! block 8
	lw	tmp, 0(t6)	! block 8
	jalr	ra, tmp, 0	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 32	! block 8
	mv	t0, s0	! block 8
	subi	sp, sp, 32	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, p_received_ray_20percent.2636	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 32	! block 8
	slli	t1, s1, 2	! block 8
	add	t0, t0, t1	! block 8
	lw	t0, 0(t0)	! block 8
	lw	t1, -24(sp)	! block 8
	subi	sp, sp, 32	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, veccpy.2556	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 32	! block 8
beq_cont.11743:
	addi	t0, s1, 1	! block 9
	mv	t1, s0	! block 9
	mv	s0, t1	! block 9
	mv	s1, t0	! block 9
	beq zero, zero, 	loop.6909
bge_else.11741:
	lw	s0, -4(sp)	! block 6
	lw	s1, -8(sp)	! block 6
	lw	s2, -12(sp)	! block 6
	ret
bge_else.11740:
	lw	s0, -4(sp)	! block 4
	lw	s1, -8(sp)	! block 4
	lw	s2, -12(sp)	! block 4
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
	lw	s2, 12(t6)	! block 1
	lw	t3, 8(t6)	! block 1
	sw	t3, -52(sp)	! block 1
	lw	t3, 4(t6)	! block 1
	sw	t3, -56(sp)	! block 1
	mv	s1, t0	! block 1
	mv	s0, t1	! block 1
	sw	t2, -60(sp)	! block 1
loop.6917:
	blt	s0, zero, bge_else.11744
	lw	t0, -44(sp)	! block 3
	flw	f0, 0(t0)	! block 3
	lw	t0, -56(sp)	! block 3
	lw	t0, 0(t0)	! block 3
	sub	t0, s0, t0	! block 3
	itof	f1, t0	! block 3
	fmul	f1, f0, f1	! block 3
	lw	t0, -40(sp)	! block 3
	flw	f0, 0(t0)	! block 3
	fmul	f0, f0, f1	! block 3
	fadd	f0, f0, f10	! block 3
	fsw	f0, 0(s2)	! block 3
	lw	t0, -40(sp)	! block 3
	flw	f0, 4(t0)	! block 3
	fmul	f0, f0, f1	! block 3
	fadd	f0, f0, f9	! block 3
	fsw	f0, 4(s2)	! block 3
	lw	t0, -40(sp)	! block 3
	flw	f0, 8(t0)	! block 3
	fmul	f0, f0, f1	! block 3
	fadd	f0, f0, f8	! block 3
	fsw	f0, 8(s2)	! block 3
	mv	t0, s2	! block 3
	mv	t1, zero	! block 3
	subi	sp, sp, 64	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, vecunit_sgn.2559	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 64	! block 3
	lw	t0, -48(sp)	! block 3
	subi	sp, sp, 64	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, vecbzero.2554	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 64	! block 3
	lw	t0, -36(sp)	! block 3
	lw	t1, -28(sp)	! block 3
	subi	sp, sp, 64	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, veccpy.2556	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 64	! block 3
	la	tmp, l.6251
	flw	f0, 0(tmp)	! block 3
	slli	t0, s0, 2	! block 3
	add	t0, s1, t0	! block 3
	lw	t2, 0(t0)	! block 3
	la	tmp, l.6269
	flw	f1, 0(tmp)	! block 3
	lw	t6, -32(sp)	! block 3
	mv	t0, zero	! block 3
	mv	t1, s2	! block 3
	subi	sp, sp, 64	! block 3
	sw	ra, 0(sp)	! block 3
	lw	tmp, 0(t6)	! block 3
	jalr	ra, tmp, 0	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 64	! block 3
	slli	t0, s0, 2	! block 3
	add	t0, s1, t0	! block 3
	lw	t0, 0(t0)	! block 3
	subi	sp, sp, 64	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, p_rgb.2626	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 64	! block 3
	lw	t1, -48(sp)	! block 3
	subi	sp, sp, 64	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, veccpy.2556	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 64	! block 3
	slli	t0, s0, 2	! block 3
	add	t0, s1, t0	! block 3
	lw	t0, 0(t0)	! block 3
	lw	t1, -60(sp)	! block 3
	subi	sp, sp, 64	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, p_set_group_id.2640	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 64	! block 3
	slli	t0, s0, 2	! block 3
	add	t0, s1, t0	! block 3
	lw	t0, 0(t0)	! block 3
	lw	t6, -52(sp)	! block 3
	mv	t1, zero	! block 3
	subi	sp, sp, 64	! block 3
	sw	ra, 0(sp)	! block 3
	lw	tmp, 0(t6)	! block 3
	jalr	ra, tmp, 0	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 64	! block 3
	li	t1, 1	! block 3
	subi	s0, s0, 1	! block 3
	lw	t0, -60(sp)	! block 3
	subi	sp, sp, 64	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, add_mod5.2543	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 64	! block 3
	mv	t2, s1	! block 3
	mv	t1, s0	! block 3
	mv	s1, t2	! block 3
	mv	s0, t1	! block 3
	sw	t0, -60(sp)	! block 3
	beq zero, zero, 	loop.6917
bge_else.11744:
	lw	s0, -4(sp)	! block 4
	lw	s1, -8(sp)	! block 4
	lw	s2, -12(sp)	! block 4
	flw	f8, -16(sp)	! block 4
	flw	f9, -20(sp)	! block 4
	flw	f10, -24(sp)	! block 4
	ret
pretrace_line.2937:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	mv	t3, t6	! block 1
	mv	s0, t0	! block 1
	mv	t5, t1	! block 1
	mv	s1, t2	! block 1
	lw	t4, 24(t3)	! block 1
	lw	t2, 20(t3)	! block 1
	lw	t1, 16(t3)	! block 1
	lw	t6, 12(t3)	! block 1
	lw	t0, 8(t3)	! block 1
	lw	t3, 4(t3)	! block 1
	flw	f0, 0(t1)	! block 1
	lw	t1, 4(t3)	! block 1
	sub	t1, t5, t1	! block 1
	itof	f1, t1	! block 1
	fmul	f2, f0, f1	! block 1
	flw	f0, 0(t2)	! block 1
	fmul	f0, f0, f2	! block 1
	flw	f1, 0(t4)	! block 1
	fadd	f0, f0, f1	! block 1
	flw	f1, 4(t2)	! block 1
	fmul	f1, f1, f2	! block 1
	flw	f3, 4(t4)	! block 1
	fadd	f1, f1, f3	! block 1
	flw	f3, 8(t2)	! block 1
	fmul	f2, f3, f2	! block 1
	flw	f3, 8(t4)	! block 1
	fadd	f2, f2, f3	! block 1
	lw	t0, 0(t0)	! block 1
	subi	t1, t0, 1	! block 1
	mv	t0, s0	! block 1
	mv	t2, s1	! block 1
	lw	s0, -4(sp)	! block 1
	lw	s1, -8(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	zero, tmp, 0	! block 1
scan_pixel.2941:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	mv	s0, t0	! block 1
	mv	s1, t2	! block 1
	mv	t0, t3	! block 1
	lw	t2, 24(t6)	! block 1
	sw	t2, -16(sp)	! block 1
	lw	t2, 20(t6)	! block 1
	sw	t2, -20(sp)	! block 1
	lw	t2, 16(t6)	! block 1
	sw	t2, -24(sp)	! block 1
	lw	t2, 12(t6)	! block 1
	sw	t2, -28(sp)	! block 1
	lw	t2, 8(t6)	! block 1
	sw	t2, -32(sp)	! block 1
	lw	t2, 4(t6)	! block 1
	sw	t2, -36(sp)	! block 1
	mv	s2, t1	! block 1
	sw	s1, -40(sp)	! block 1
	mv	s1, t0	! block 1
	sw	t4, -44(sp)	! block 1
	sw	t5, -48(sp)	! block 1
loop.6945:
	lw	t0, -32(sp)	! block 2
	lw	t0, 0(t0)	! block 2
	blt	s0, t0, bge_else.11745
	lw	s0, -4(sp)	! block 3
	lw	s1, -8(sp)	! block 3
	lw	s2, -12(sp)	! block 3
	ret
bge_else.11745:
	slli	t0, s0, 2	! block 4
	add	t0, s1, t0	! block 4
	lw	t0, 0(t0)	! block 4
	subi	sp, sp, 56	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, p_rgb.2626	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 56	! block 4
	mv	t1, t0	! block 4
	lw	t0, -24(sp)	! block 4
	subi	sp, sp, 56	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, veccpy.2556	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 56	! block 4
	lw	t6, -28(sp)	! block 4
	mv	t0, s0	! block 4
	mv	t1, s2	! block 4
	lw	t2, -44(sp)	! block 4
	subi	sp, sp, 56	! block 4
	sw	ra, 0(sp)	! block 4
	lw	tmp, 0(t6)	! block 4
	jalr	ra, tmp, 0	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 56	! block 4
	li	t5, 0	! block 4
	bne	t0, zero, beq_else.11746
	slli	t0, s0, 2	! block 5
	add	t0, s1, t0	! block 5
	lw	t0, 0(t0)	! block 5
	lw	t6, -36(sp)	! block 5
	mv	t1, t5	! block 5
	subi	sp, sp, 56	! block 5
	sw	ra, 0(sp)	! block 5
	lw	tmp, 0(t6)	! block 5
	jalr	ra, tmp, 0	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 56	! block 5
	jal	zero, beq_cont.11747
beq_else.11746:
	lw	t6, -20(sp)	! block 6
	mv	t0, s0	! block 6
	mv	t1, s2	! block 6
	lw	t2, -40(sp)	! block 6
	mv	t3, s1	! block 6
	lw	t4, -44(sp)	! block 6
	subi	sp, sp, 56	! block 6
	sw	ra, 0(sp)	! block 6
	lw	tmp, 0(t6)	! block 6
	jalr	ra, tmp, 0	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 56	! block 6
beq_cont.11747:
	lw	t6, -16(sp)	! block 7
	lw	t0, -48(sp)	! block 7
	subi	sp, sp, 56	! block 7
	sw	ra, 0(sp)	! block 7
	lw	tmp, 0(t6)	! block 7
	jalr	ra, tmp, 0	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 56	! block 7
	addi	t0, s0, 1	! block 7
	mv	t3, t0	! block 7
	mv	t1, s2	! block 7
	lw	t5, -40(sp)	! block 7
	mv	t0, s1	! block 7
	lw	t4, -44(sp)	! block 7
	lw	t2, -48(sp)	! block 7
	mv	s0, t3	! block 7
	mv	s2, t1	! block 7
	sw	t5, -40(sp)	! block 7
	mv	s1, t0	! block 7
	sw	t4, -44(sp)	! block 7
	sw	t2, -48(sp)	! block 7
	beq zero, zero, 	loop.6945
scan_line.2948:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	mv	s0, t0	! block 1
	mv	s1, t1	! block 1
	mv	t0, t2	! block 1
	lw	t1, 12(t6)	! block 1
	sw	t1, -16(sp)	! block 1
	lw	t1, 8(t6)	! block 1
	sw	t1, -20(sp)	! block 1
	lw	t1, 4(t6)	! block 1
	sw	t1, -24(sp)	! block 1
	sw	s1, -28(sp)	! block 1
	sw	t0, -32(sp)	! block 1
	mv	s1, t3	! block 1
	mv	s2, t4	! block 1
	sw	t5, -36(sp)	! block 1
loop.6955:
	lw	t0, -24(sp)	! block 2
	lw	t0, 4(t0)	! block 2
	blt	s0, t0, bge_else.11748
	lw	s0, -4(sp)	! block 3
	lw	s1, -8(sp)	! block 3
	lw	s2, -12(sp)	! block 3
	ret
bge_else.11748:
	subi	t0, t0, 1	! block 4
	blt	s0, t0, bge_else.11749
	jal	zero, bge_cont.11750
bge_else.11749:
	addi	t1, s0, 1	! block 6
	lw	t6, -20(sp)	! block 6
	mv	t0, s1	! block 6
	mv	t2, s2	! block 6
	subi	sp, sp, 40	! block 6
	sw	ra, 0(sp)	! block 6
	lw	tmp, 0(t6)	! block 6
	jalr	ra, tmp, 0	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 40	! block 6
bge_cont.11750:
	lw	t6, -16(sp)	! block 7
	mv	t0, zero	! block 7
	mv	t1, s0	! block 7
	lw	t2, -28(sp)	! block 7
	lw	t3, -32(sp)	! block 7
	mv	t4, s1	! block 7
	lw	t5, -36(sp)	! block 7
	subi	sp, sp, 40	! block 7
	sw	ra, 0(sp)	! block 7
	lw	tmp, 0(t6)	! block 7
	jalr	ra, tmp, 0	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 40	! block 7
	addi	s0, s0, 1	! block 7
	li	t1, 2	! block 7
	mv	t0, s2	! block 7
	subi	sp, sp, 40	! block 7
	sw	ra, 0(sp)	! block 7
	jal	ra, add_mod5.2543	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 40	! block 7
	mv	t4, s0	! block 7
	lw	t3, -32(sp)	! block 7
	mv	t2, s1	! block 7
	lw	t1, -28(sp)	! block 7
	lw	t5, -36(sp)	! block 7
	mv	s0, t4	! block 7
	sw	t3, -28(sp)	! block 7
	sw	t2, -32(sp)	! block 7
	mv	s1, t1	! block 7
	mv	s2, t0	! block 7
	sw	t5, -36(sp)	! block 7
	beq zero, zero, 	loop.6955
create_float5x3array.2955:
	li	t0, 3	! block 1
	la	tmp, l.6269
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
	sw	t0, -4(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.6269
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	lw	t1, -4(sp)	! block 1
	sw	t0, 4(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.6269
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	lw	t1, -4(sp)	! block 1
	sw	t0, 8(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.6269
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	lw	t1, -4(sp)	! block 1
	sw	t0, 12(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.6269
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	lw	t1, -4(sp)	! block 1
	sw	t0, 16(t1)	! block 1
	lw	t0, -4(sp)	! block 1
	ret
create_pixel.2957:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.6269
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	mv	s1, t0	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, create_float5x3array.2955	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	sw	t0, -16(sp)	! block 1
	li	t0, 5	! block 1
	mv	t1, zero	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	mv	s0, t0	! block 1
	li	t0, 5	! block 1
	mv	t1, zero	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	sw	t0, -20(sp)	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, create_float5x3array.2955	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	sw	t0, -24(sp)	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, create_float5x3array.2955	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	mv	s2, t0	! block 1
	li	t0, 1	! block 1
	mv	t1, zero	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	sw	t0, -28(sp)	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, create_float5x3array.2955	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	mv	t1, t0	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 32	! block 1
	sw	t1, 28(t0)	! block 1
	lw	t1, -28(sp)	! block 1
	sw	t1, 24(t0)	! block 1
	sw	s2, 20(t0)	! block 1
	lw	t1, -24(sp)	! block 1
	sw	t1, 16(t0)	! block 1
	lw	t1, -20(sp)	! block 1
	sw	t1, 12(t0)	! block 1
	sw	s0, 8(t0)	! block 1
	lw	t1, -16(sp)	! block 1
	sw	t1, 4(t0)	! block 1
	sw	s1, 0(t0)	! block 1
	lw	s0, -4(sp)	! block 1
	lw	s1, -8(sp)	! block 1
	lw	s2, -12(sp)	! block 1
	ret
init_line_elements.2959:
	sw	s0, -4(sp)	! block 1
	sw	t0, -8(sp)	! block 1
	mv	s0, t1	! block 1
loop.6976:
	blt	s0, zero, bge_else.11751
	subi	sp, sp, 16	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, create_pixel.2957	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 16	! block 3
	slli	t2, s0, 2	! block 3
	lw	t1, -8(sp)	! block 3
	add	t1, t1, t2	! block 3
	sw	t0, 0(t1)	! block 3
	subi	t0, s0, 1	! block 3
	lw	t1, -8(sp)	! block 3
	sw	t1, -8(sp)	! block 3
	mv	s0, t0	! block 3
	beq zero, zero, 	loop.6976
bge_else.11751:
	lw	s0, -4(sp)	! block 4
	lw	t0, -8(sp)	! block 4
	ret
create_pixelline.2962:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	lw	s0, 4(t6)	! block 1
	lw	s1, 0(s0)	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, create_pixel.2957	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	mv	t1, t0	! block 1
	mv	t0, s1	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	lw	t1, 0(s0)	! block 1
	subi	t1, t1, 2	! block 1
	lw	s0, -4(sp)	! block 1
	lw	s1, -8(sp)	! block 1
	jal	zero, init_line_elements.2959	! block 1
tan.2964:
	sw	s0, -4(sp)	! block 1
	fsw	f8, -8(sp)	! block 1
	mv	t0, t6	! block 1
	fmv	f8, f0	! block 1
	lw	t6, 8(t0)	! block 1
	lw	s0, 4(t0)	! block 1
	fmv	f0, f8	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	fsw	f0, -12(sp)	! block 1
	mv	t6, s0	! block 1
	fmv	f0, f8	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	finv	f0, f0	! block 1
	lw	s0, -4(sp)	! block 1
	flw	f8, -8(sp)	! block 1
	flw	f1, -12(sp)	! block 1
	fmul	f0, f1, f0	! block 1
	ret
adjust_position.2966:
	sw	s0, -4(sp)	! block 1
	fsw	f8, -8(sp)	! block 1
	fmv	f8, f1	! block 1
	lw	s0, 4(t6)	! block 1
	fmul	f0, f0, f0	! block 1
	la	tmp, l.6826
	flw	f1, 0(tmp)	! block 1
	fadd	f0, f0, f1	! block 1
	fsqrt	f0, f0	! block 1
	fsw	f0, -12(sp)	! block 1
	la	tmp, l.6251
	flw	f1, 0(tmp)	! block 1
	flw	f0, -12(sp)	! block 1
	finv	f0, f0	! block 1
	fmul	f0, f1, f0	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, atan.2504	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	fmul	f0, f8, f0	! block 1
	mv	t6, s0	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	lw	s0, -4(sp)	! block 1
	flw	f8, -8(sp)	! block 1
	flw	f1, -12(sp)	! block 1
	fmul	f0, f0, f1	! block 1
	ret
calc_dirvec.2969:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	fsw	f8, -16(sp)	! block 1
	fsw	f9, -20(sp)	! block 1
	fsw	f10, -24(sp)	! block 1
	fmv	f10, f0	! block 1
	fmv	f0, f1	! block 1
	fmv	f9, f2	! block 1
	fmv	f8, f3	! block 1
	lw	t3, 8(t6)	! block 1
	sw	t3, -28(sp)	! block 1
	lw	t3, 4(t6)	! block 1
	sw	t3, -32(sp)	! block 1
	mv	s1, t0	! block 1
	mv	s2, t1	! block 1
	mv	s0, t2	! block 1
loop.6984:
	li	t0, 5	! block 2
	blt	s1, t0, bge_else.11752
	fsqr	f1, f10	! block 3
	fsqr	f2, f0	! block 3
	fadd	f1, f1, f2	! block 3
	la	tmp, l.6251
	flw	f2, 0(tmp)	! block 3
	fadd	f1, f1, f2	! block 3
	fsqrt	f1, f1	! block 3
	finv	f2, f1	! block 3
	fmul	f9, f10, f2	! block 3
	finv	f2, f1	! block 3
	fmul	f8, f0, f2	! block 3
	la	tmp, l.6251
	flw	f0, 0(tmp)	! block 3
	finv	f1, f1	! block 3
	fmul	f10, f0, f1	! block 3
	slli	t1, s2, 2	! block 3
	lw	t0, -28(sp)	! block 3
	add	t0, t0, t1	! block 3
	lw	s1, 0(t0)	! block 3
	slli	t0, s0, 2	! block 3
	add	t0, s1, t0	! block 3
	lw	t0, 0(t0)	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, d_vec.2645	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
	fmv	f0, f9	! block 3
	fmv	f1, f8	! block 3
	fmv	f2, f10	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, vecset.2546	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
	addi	t0, s0, 40	! block 3
	slli	t0, t0, 2	! block 3
	add	t0, s1, t0	! block 3
	lw	t0, 0(t0)	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, d_vec.2645	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
	fneg	f2, f8	! block 3
	fmv	f0, f9	! block 3
	fmv	f1, f10	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, vecset.2546	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
	addi	t0, s0, 80	! block 3
	slli	t0, t0, 2	! block 3
	add	t0, s1, t0	! block 3
	lw	t0, 0(t0)	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, d_vec.2645	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
	fneg	f1, f9	! block 3
	fneg	f2, f8	! block 3
	fmv	f0, f10	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, vecset.2546	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
	addi	t0, s0, 1	! block 3
	slli	t0, t0, 2	! block 3
	add	t0, s1, t0	! block 3
	lw	t0, 0(t0)	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, d_vec.2645	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
	fneg	f0, f9	! block 3
	fneg	f1, f8	! block 3
	fneg	f2, f10	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, vecset.2546	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
	addi	t0, s0, 41	! block 3
	slli	t0, t0, 2	! block 3
	add	t0, s1, t0	! block 3
	lw	t0, 0(t0)	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, d_vec.2645	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
	fneg	f0, f9	! block 3
	fneg	f1, f10	! block 3
	fmv	f2, f8	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, vecset.2546	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
	addi	t0, s0, 81	! block 3
	slli	t0, t0, 2	! block 3
	add	t0, s1, t0	! block 3
	lw	t0, 0(t0)	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, d_vec.2645	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
	fneg	f0, f10	! block 3
	fmv	f1, f9	! block 3
	fmv	f2, f8	! block 3
	lw	s0, -4(sp)	! block 3
	lw	s1, -8(sp)	! block 3
	lw	s2, -12(sp)	! block 3
	flw	f8, -16(sp)	! block 3
	flw	f9, -20(sp)	! block 3
	flw	f10, -24(sp)	! block 3
	jal	zero, vecset.2546	! block 3
bge_else.11752:
	lw	t6, -32(sp)	! block 4
	fmv	f1, f9	! block 4
	subi	sp, sp, 40	! block 4
	sw	ra, 0(sp)	! block 4
	lw	tmp, 0(t6)	! block 4
	jalr	ra, tmp, 0	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 40	! block 4
	fmv	f10, f0	! block 4
	addi	s1, s1, 1	! block 4
	lw	t6, -32(sp)	! block 4
	fmv	f0, f10	! block 4
	fmv	f1, f8	! block 4
	subi	sp, sp, 40	! block 4
	sw	ra, 0(sp)	! block 4
	lw	tmp, 0(t6)	! block 4
	jalr	ra, tmp, 0	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 40	! block 4
	mv	t2, s1	! block 4
	mv	t1, s2	! block 4
	mv	t0, s0	! block 4
	mv	s1, t2	! block 4
	mv	s2, t1	! block 4
	mv	s0, t0	! block 4
	beq zero, zero, 	loop.6984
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
loop.7002:
	blt	s0, zero, bge_else.11753
	itof	f0, s0	! block 3
	la	tmp, l.7003
	flw	f1, 0(tmp)	! block 3
	fmul	f0, f0, f1	! block 3
	la	tmp, l.7004
	flw	f1, 0(tmp)	! block 3
	fsub	f2, f0, f1	! block 3
	la	tmp, l.6269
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
	la	tmp, l.7003
	flw	f1, 0(tmp)	! block 3
	fmul	f0, f0, f1	! block 3
	la	tmp, l.6826
	flw	f1, 0(tmp)	! block 3
	fadd	f2, f0, f1	! block 3
	la	tmp, l.6269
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
	li	t1, 1	! block 3
	subi	s0, s0, 1	! block 3
	mv	t0, s2	! block 3
	subi	sp, sp, 24	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, add_mod5.2543	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 24	! block 3
	mv	t2, s0	! block 3
	mv	t1, s1	! block 3
	mv	s0, t2	! block 3
	mv	s2, t0	! block 3
	mv	s1, t1	! block 3
	beq zero, zero, 	loop.7002
bge_else.11753:
	lw	s0, -4(sp)	! block 4
	lw	s1, -8(sp)	! block 4
	lw	s2, -12(sp)	! block 4
	flw	f8, -16(sp)	! block 4
	ret
calc_dirvec_rows.2982:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	lw	t3, 4(t6)	! block 1
	sw	t3, -16(sp)	! block 1
	mv	s0, t0	! block 1
	mv	s2, t1	! block 1
	mv	s1, t2	! block 1
loop.7009:
	blt	s0, zero, bge_else.11754
	itof	f0, s0	! block 3
	la	tmp, l.7003
	flw	f1, 0(tmp)	! block 3
	fmul	f0, f0, f1	! block 3
	la	tmp, l.7004
	flw	f1, 0(tmp)	! block 3
	fsub	f0, f0, f1	! block 3
	li	t0, 4	! block 3
	lw	t6, -16(sp)	! block 3
	mv	t1, s2	! block 3
	mv	t2, s1	! block 3
	subi	sp, sp, 24	! block 3
	sw	ra, 0(sp)	! block 3
	lw	tmp, 0(t6)	! block 3
	jalr	ra, tmp, 0	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 24	! block 3
	subi	s0, s0, 1	! block 3
	li	t1, 2	! block 3
	mv	t0, s2	! block 3
	subi	sp, sp, 24	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, add_mod5.2543	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 24	! block 3
	addi	t1, s1, 4	! block 3
	mv	t2, s0	! block 3
	mv	s0, t2	! block 3
	mv	s2, t0	! block 3
	mv	s1, t1	! block 3
	beq zero, zero, 	loop.7009
bge_else.11754:
	lw	s0, -4(sp)	! block 4
	lw	s1, -8(sp)	! block 4
	lw	s2, -12(sp)	! block 4
	ret
create_dirvec.2986:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	lw	s1, 4(t6)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.6269
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	mv	s0, t0	! block 1
	lw	t0, 0(s1)	! block 1
	mv	t1, s0	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	mv	t1, t0	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 8	! block 1
	sw	t1, 4(t0)	! block 1
	sw	s0, 0(t0)	! block 1
	lw	s0, -4(sp)	! block 1
	lw	s1, -8(sp)	! block 1
	ret
create_dirvec_elements.2988:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	lw	s2, 4(t6)	! block 1
	mv	s1, t0	! block 1
	mv	s0, t1	! block 1
loop.7017:
	blt	s0, zero, bge_else.11755
	mv	t6, s2	! block 3
	subi	sp, sp, 16	! block 3
	sw	ra, 0(sp)	! block 3
	lw	tmp, 0(t6)	! block 3
	jalr	ra, tmp, 0	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 16	! block 3
	slli	t1, s0, 2	! block 3
	add	t1, s1, t1	! block 3
	sw	t0, 0(t1)	! block 3
	subi	t0, s0, 1	! block 3
	mv	t1, s1	! block 3
	mv	s1, t1	! block 3
	mv	s0, t0	! block 3
	beq zero, zero, 	loop.7017
bge_else.11755:
	lw	s0, -4(sp)	! block 4
	lw	s1, -8(sp)	! block 4
	lw	s2, -12(sp)	! block 4
	ret
create_dirvecs.2991:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	lw	s1, 12(t6)	! block 1
	lw	t1, 8(t6)	! block 1
	sw	t1, -16(sp)	! block 1
	lw	t1, 4(t6)	! block 1
	sw	t1, -20(sp)	! block 1
	mv	s0, t0	! block 1
loop.7021:
	blt	s0, zero, bge_else.11756
	li	s2, 120	! block 3
	lw	t6, -20(sp)	! block 3
	subi	sp, sp, 24	! block 3
	sw	ra, 0(sp)	! block 3
	lw	tmp, 0(t6)	! block 3
	jalr	ra, tmp, 0	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 24	! block 3
	mv	t1, t0	! block 3
	mv	t0, s2	! block 3
	subi	sp, sp, 24	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 24	! block 3
	slli	t1, s0, 2	! block 3
	add	t1, s1, t1	! block 3
	sw	t0, 0(t1)	! block 3
	slli	t0, s0, 2	! block 3
	add	t0, s1, t0	! block 3
	lw	t0, 0(t0)	! block 3
	li	t1, 118	! block 3
	lw	t6, -16(sp)	! block 3
	subi	sp, sp, 24	! block 3
	sw	ra, 0(sp)	! block 3
	lw	tmp, 0(t6)	! block 3
	jalr	ra, tmp, 0	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 24	! block 3
	subi	t0, s0, 1	! block 3
	mv	s0, t0	! block 3
	beq zero, zero, 	loop.7021
bge_else.11756:
	lw	s0, -4(sp)	! block 4
	lw	s1, -8(sp)	! block 4
	lw	s2, -12(sp)	! block 4
	ret
init_dirvec_constants.2993:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	lw	s2, 4(t6)	! block 1
	mv	s1, t0	! block 1
	mv	s0, t1	! block 1
loop.7025:
	blt	s0, zero, bge_else.11757
	slli	t0, s0, 2	! block 3
	add	t0, s1, t0	! block 3
	lw	t0, 0(t0)	! block 3
	mv	t6, s2	! block 3
	subi	sp, sp, 16	! block 3
	sw	ra, 0(sp)	! block 3
	lw	tmp, 0(t6)	! block 3
	jalr	ra, tmp, 0	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 16	! block 3
	subi	t0, s0, 1	! block 3
	mv	t1, s1	! block 3
	mv	s1, t1	! block 3
	mv	s0, t0	! block 3
	beq zero, zero, 	loop.7025
bge_else.11757:
	lw	s0, -4(sp)	! block 4
	lw	s1, -8(sp)	! block 4
	lw	s2, -12(sp)	! block 4
	ret
init_vecset_constants.2996:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	lw	s1, 8(t6)	! block 1
	lw	s2, 4(t6)	! block 1
	mv	s0, t0	! block 1
loop.7029:
	blt	s0, zero, bge_else.11758
	slli	t0, s0, 2	! block 3
	add	t0, s2, t0	! block 3
	lw	t0, 0(t0)	! block 3
	li	t1, 119	! block 3
	mv	t6, s1	! block 3
	subi	sp, sp, 16	! block 3
	sw	ra, 0(sp)	! block 3
	lw	tmp, 0(t6)	! block 3
	jalr	ra, tmp, 0	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 16	! block 3
	subi	t0, s0, 1	! block 3
	mv	s0, t0	! block 3
	beq zero, zero, 	loop.7029
bge_else.11758:
	lw	s0, -4(sp)	! block 4
	lw	s1, -8(sp)	! block 4
	lw	s2, -12(sp)	! block 4
	ret
init_dirvecs.2998:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	mv	t0, t6	! block 1
	lw	s0, 12(t0)	! block 1
	lw	t6, 8(t0)	! block 1
	lw	s1, 4(t0)	! block 1
	li	t0, 4	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	li	t0, 9	! block 1
	mv	t6, s1	! block 1
	mv	t1, zero	! block 1
	mv	t2, zero	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	li	t0, 4	! block 1
	mv	t6, s0	! block 1
	lw	s0, -4(sp)	! block 1
	lw	s1, -8(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	zero, tmp, 0	! block 1
add_reflection.3000:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	fsw	f8, -16(sp)	! block 1
	fsw	f9, -20(sp)	! block 1
	fsw	f10, -24(sp)	! block 1
	fsw	f11, -28(sp)	! block 1
	sw	t0, -32(sp)	! block 1
	mv	s1, t1	! block 1
	fmv	f11, f0	! block 1
	fmv	f10, f1	! block 1
	fmv	f9, f2	! block 1
	fmv	f8, f3	! block 1
	lw	s2, 12(t6)	! block 1
	lw	t0, 8(t6)	! block 1
	sw	t0, -36(sp)	! block 1
	lw	t6, 4(t6)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	mv	s0, t0	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, d_vec.2645	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	fmv	f0, f10	! block 1
	fmv	f1, f9	! block 1
	fmv	f2, f8	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, vecset.2546	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	mv	t6, s2	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 16	! block 1
	fsw	f11, 8(t0)	! block 1
	sw	s0, 4(t0)	! block 1
	sw	s1, 0(t0)	! block 1
	lw	t1, -32(sp)	! block 1
	slli	t2, t1, 2	! block 1
	lw	t1, -36(sp)	! block 1
	add	t1, t1, t2	! block 1
	lw	s0, -4(sp)	! block 1
	lw	s1, -8(sp)	! block 1
	lw	s2, -12(sp)	! block 1
	flw	f8, -16(sp)	! block 1
	flw	f9, -20(sp)	! block 1
	flw	f10, -24(sp)	! block 1
	flw	f11, -28(sp)	! block 1
	sw	t0, 0(t1)	! block 1
	ret
setup_rect_reflection.3007:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	fsw	f8, -16(sp)	! block 1
	fsw	f9, -20(sp)	! block 1
	fsw	f10, -24(sp)	! block 1
	fsw	f11, -28(sp)	! block 1
	mv	t2, t0	! block 1
	mv	t0, t1	! block 1
	lw	t1, 12(t6)	! block 1
	sw	t1, -32(sp)	! block 1
	lw	s0, 8(t6)	! block 1
	lw	t1, 4(t6)	! block 1
	sw	t1, -36(sp)	! block 1
	slli	s2, t2, 2	! block 1
	lw	t1, -32(sp)	! block 1
	lw	s1, 0(t1)	! block 1
	la	tmp, l.6251
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_diffuse.2608	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	fsub	f10, f8, f0	! block 1
	flw	f0, 0(s0)	! block 1
	fneg	f9, f0	! block 1
	flw	f0, 4(s0)	! block 1
	fneg	f8, f0	! block 1
	flw	f0, 8(s0)	! block 1
	fneg	f11, f0	! block 1
	addi	t1, s2, 1	! block 1
	flw	f1, 0(s0)	! block 1
	lw	t6, -36(sp)	! block 1
	mv	t0, s1	! block 1
	fmv	f0, f10	! block 1
	fmv	f2, f8	! block 1
	fmv	f3, f11	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	addi	t0, s1, 1	! block 1
	addi	t1, s2, 2	! block 1
	flw	f2, 4(s0)	! block 1
	lw	t6, -36(sp)	! block 1
	fmv	f0, f10	! block 1
	fmv	f1, f9	! block 1
	fmv	f3, f11	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	addi	t0, s1, 2	! block 1
	addi	t1, s2, 3	! block 1
	flw	f3, 8(s0)	! block 1
	lw	t6, -36(sp)	! block 1
	fmv	f0, f10	! block 1
	fmv	f1, f9	! block 1
	fmv	f2, f8	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	addi	t1, s1, 3	! block 1
	lw	s0, -4(sp)	! block 1
	lw	s1, -8(sp)	! block 1
	lw	s2, -12(sp)	! block 1
	flw	f8, -16(sp)	! block 1
	flw	f9, -20(sp)	! block 1
	flw	f10, -24(sp)	! block 1
	flw	f11, -28(sp)	! block 1
	lw	t0, -32(sp)	! block 1
	sw	t1, 0(t0)	! block 1
	ret
setup_surface_reflection.3010:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	fsw	f8, -16(sp)	! block 1
	fsw	f9, -20(sp)	! block 1
	fsw	f10, -24(sp)	! block 1
	fsw	f11, -28(sp)	! block 1
	fsw	f12, -32(sp)	! block 1
	mv	s0, t1	! block 1
	lw	t1, 12(t6)	! block 1
	sw	t1, -36(sp)	! block 1
	lw	s1, 8(t6)	! block 1
	lw	t1, 4(t6)	! block 1
	sw	t1, -40(sp)	! block 1
	slli	t0, t0, 2	! block 1
	addi	t0, t0, 1	! block 1
	sw	t0, -44(sp)	! block 1
	lw	t0, -36(sp)	! block 1
	lw	s2, 0(t0)	! block 1
	la	tmp, l.6251
	flw	f8, 0(tmp)	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_diffuse.2608	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	fsub	f10, f8, f0	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_abc.2600	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	mv	t1, t0	! block 1
	mv	t0, s1	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, veciprod.2562	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	fmv	f12, f0	! block 1
	la	tmp, l.6252
	flw	f8, 0(tmp)	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_a.2594	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	fmul	f0, f8, f0	! block 1
	fmul	f0, f0, f12	! block 1
	flw	f1, 0(s1)	! block 1
	fsub	f9, f0, f1	! block 1
	la	tmp, l.6252
	flw	f8, 0(tmp)	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_b.2596	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	fmul	f0, f8, f0	! block 1
	fmul	f0, f0, f12	! block 1
	flw	f1, 4(s1)	! block 1
	fsub	f8, f0, f1	! block 1
	la	tmp, l.6252
	flw	f11, 0(tmp)	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_c.2598	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	fmul	f0, f11, f0	! block 1
	fmul	f0, f0, f12	! block 1
	flw	f1, 8(s1)	! block 1
	fsub	f3, f0, f1	! block 1
	lw	t6, -40(sp)	! block 1
	mv	t0, s2	! block 1
	lw	t1, -44(sp)	! block 1
	fmv	f0, f10	! block 1
	fmv	f1, f9	! block 1
	fmv	f2, f8	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	addi	t1, s2, 1	! block 1
	lw	s0, -4(sp)	! block 1
	lw	s1, -8(sp)	! block 1
	lw	s2, -12(sp)	! block 1
	flw	f8, -16(sp)	! block 1
	flw	f9, -20(sp)	! block 1
	flw	f10, -24(sp)	! block 1
	flw	f11, -28(sp)	! block 1
	flw	f12, -32(sp)	! block 1
	lw	t0, -36(sp)	! block 1
	sw	t1, 0(t0)	! block 1
	ret
setup_reflections.3013:
	sw	t0, -4(sp)	! block 1
	lw	t0, 12(t6)	! block 1
	sw	t0, -8(sp)	! block 1
	lw	t0, 8(t6)	! block 1
	sw	t0, -12(sp)	! block 1
	lw	t1, 4(t6)	! block 1
	lw	t0, -4(sp)	! block 1
	blt	t0, zero, bge_else.11759
	lw	t0, -4(sp)	! block 2
	slli	t0, t0, 2	! block 2
	add	t0, t1, t0	! block 2
	lw	t0, 0(t0)	! block 2
	sw	t0, -16(sp)	! block 2
	lw	t0, -16(sp)	! block 2
	subi	sp, sp, 24	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, o_reflectiontype.2588	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 24	! block 2
	li	t1, 2	! block 2
	bne	t0, t1, beq_else.11760
	lw	t0, -16(sp)	! block 4
	subi	sp, sp, 24	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, o_diffuse.2608	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 24	! block 4
	la	tmp, l.6251
	flw	f1, 0(tmp)	! block 4
	fless	t0, f0, f1	! block 4
	bne	t0, zero, beq_else.11761
	ret
beq_else.11761:
	lw	t0, -16(sp)	! block 7
	subi	sp, sp, 24	! block 7
	sw	ra, 0(sp)	! block 7
	jal	ra, o_form.2586	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 24	! block 7
	li	t1, 1	! block 7
	bne	t0, t1, beq_else.11762
	lw	t6, -12(sp)	! block 8
	lw	t0, -4(sp)	! block 8
	lw	t1, -16(sp)	! block 8
	lw	tmp, 0(t6)	! block 8
	jalr	zero, tmp, 0	! block 8
beq_else.11762:
	li	t1, 2	! block 9
	bne	t0, t1, beq_else.11763
	lw	t6, -8(sp)	! block 10
	lw	t0, -4(sp)	! block 10
	lw	t1, -16(sp)	! block 10
	lw	tmp, 0(t6)	! block 10
	jalr	zero, tmp, 0	! block 10
beq_else.11763:
	ret
beq_else.11760:
	ret
bge_else.11759:
	ret
rt.3015:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	mv	s2, t2	! block 1
	lw	t2, 56(t6)	! block 1
	sw	t2, -16(sp)	! block 1
	lw	t2, 52(t6)	! block 1
	sw	t2, -20(sp)	! block 1
	lw	t2, 48(t6)	! block 1
	sw	t2, -24(sp)	! block 1
	lw	t4, 44(t6)	! block 1
	lw	t2, 40(t6)	! block 1
	sw	t2, -28(sp)	! block 1
	lw	t2, 36(t6)	! block 1
	sw	t2, -32(sp)	! block 1
	lw	t2, 32(t6)	! block 1
	sw	t2, -36(sp)	! block 1
	lw	t2, 28(t6)	! block 1
	sw	t2, -40(sp)	! block 1
	lw	t2, 24(t6)	! block 1
	sw	t2, -44(sp)	! block 1
	lw	t2, 20(t6)	! block 1
	sw	t2, -48(sp)	! block 1
	lw	t2, 16(t6)	! block 1
	sw	t2, -52(sp)	! block 1
	lw	t3, 12(t6)	! block 1
	lw	t2, 8(t6)	! block 1
	lw	s0, 4(t6)	! block 1
	sw	t0, 0(t3)	! block 1
	sw	t1, 4(t3)	! block 1
	srai	t3, t0, 1	! block 1
	sw	t3, 0(t2)	! block 1
	srai	t1, t1, 1	! block 1
	sw	t1, 4(t2)	! block 1
	la	tmp, l.7055
	flw	f0, 0(tmp)	! block 1
	itof	f1, t0	! block 1
	finv	f1, f1	! block 1
	fmul	f0, f0, f1	! block 1
	fsw	f0, 0(t4)	! block 1
	mv	t6, s0	! block 1
	subi	sp, sp, 56	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 56	! block 1
	sw	t0, -56(sp)	! block 1
	mv	t6, s0	! block 1
	subi	sp, sp, 64	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 64	! block 1
	mv	s1, t0	! block 1
	mv	t6, s0	! block 1
	subi	sp, sp, 64	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 64	! block 1
	mv	s0, t0	! block 1
	lw	t6, -32(sp)	! block 1
	subi	sp, sp, 64	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 64	! block 1
	lw	t6, -16(sp)	! block 1
	mv	t0, s2	! block 1
	subi	sp, sp, 64	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 64	! block 1
	lw	t6, -52(sp)	! block 1
	subi	sp, sp, 64	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 64	! block 1
	lw	t0, -44(sp)	! block 1
	subi	sp, sp, 64	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, d_vec.2645	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 64	! block 1
	lw	t1, -48(sp)	! block 1
	subi	sp, sp, 64	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, veccpy.2556	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 64	! block 1
	lw	t6, -24(sp)	! block 1
	lw	t0, -44(sp)	! block 1
	subi	sp, sp, 64	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 64	! block 1
	lw	t0, -40(sp)	! block 1
	lw	t0, 0(t0)	! block 1
	subi	t0, t0, 1	! block 1
	lw	t6, -20(sp)	! block 1
	subi	sp, sp, 64	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 64	! block 1
	lw	t6, -36(sp)	! block 1
	mv	t0, s1	! block 1
	mv	t1, zero	! block 1
	mv	t2, zero	! block 1
	subi	sp, sp, 64	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 64	! block 1
	li	t4, 2	! block 1
	lw	t6, -28(sp)	! block 1
	mv	t0, zero	! block 1
	lw	t1, -56(sp)	! block 1
	mv	t2, s1	! block 1
	mv	t3, s0	! block 1
	mv	t5, s2	! block 1
	lw	s0, -4(sp)	! block 1
	lw	s1, -8(sp)	! block 1
	lw	s2, -12(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	zero, tmp, 0	! block 1
_min_caml_start: # main entry point
	subi sp, sp, 4
	sw ra, 0(sp)
#	main program starts
	la	tmp, l.7059
	flw	f0, 0(tmp)	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t0, sin_reduce_to_pi_half.2488
	sw	t0, 0(t1)	! block 1
	fsw	f0, 8(t1)	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t2, sin_reduce_to_pi.2490
	sw	t2, 0(t0)	! block 1
	sw	t1, 12(t0)	! block 1
	fsw	f0, 8(t0)	! block 1
	sw	hp, -4(sp)	! block 1
	addi	hp, hp, 8	! block 1
	la	t2, sin.2492
	lw	t1, -4(sp)	! block 1
	sw	t2, 0(t1)	! block 1
	lw	t1, -4(sp)	! block 1
	sw	t0, 4(t1)	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t0, cos_reduce_to_pi_half.2496
	sw	t0, 0(t1)	! block 1
	fsw	f0, 8(t1)	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t2, cos_reduce_to_pi.2498
	sw	t2, 0(t0)	! block 1
	fsw	f0, 8(t0)	! block 1
	sw	t1, 4(t0)	! block 1
	sw	hp, -8(sp)	! block 1
	addi	hp, hp, 8	! block 1
	la	t2, cos.2500
	lw	t1, -8(sp)	! block 1
	sw	t2, 0(t1)	! block 1
	lw	t1, -8(sp)	! block 1
	sw	t0, 4(t1)	! block 1
	li	t0, 1	! block 1
	mv	t1, zero	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	sw	t0, -12(sp)	! block 1
	la	tmp, l.6269
	flw	f0, 0(tmp)	! block 1
	mv	t0, zero	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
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
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	sw	t0, -16(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.6269
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	sw	t0, -20(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.6269
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	sw	t0, -24(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.6269
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	sw	t0, -28(sp)	! block 1
	li	t0, 1	! block 1
	la	tmp, l.6777
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	sw	t0, -32(sp)	! block 1
	li	s0, 50	! block 1
	li	t0, 1	! block 1
	li	t1, -1	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	mv	t1, t0	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	sw	t0, -36(sp)	! block 1
	li	s0, 1	! block 1
	lw	t0, -36(sp)	! block 1
	lw	t1, 0(t0)	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	mv	t1, t0	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	sw	t0, -40(sp)	! block 1
	li	t0, 1	! block 1
	la	tmp, l.6269
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	mv	s0, t0	! block 1
	li	t0, 1	! block 1
	mv	t1, zero	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	sw	t0, -44(sp)	! block 1
	li	t0, 1	! block 1
	la	tmp, l.6704
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	sw	t0, -48(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.6269
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 56	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 56	! block 1
	sw	t0, -52(sp)	! block 1
	li	t0, 1	! block 1
	mv	t1, zero	! block 1
	subi	sp, sp, 56	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 56	! block 1
	sw	t0, -56(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.6269
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 64	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 64	! block 1
	sw	t0, -60(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.6269
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 64	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 64	! block 1
	sw	t0, -64(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.6269
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 72	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 72	! block 1
	sw	t0, -68(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.6269
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 72	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 72	! block 1
	sw	t0, -72(sp)	! block 1
	li	t0, 2	! block 1
	mv	t1, zero	! block 1
	subi	sp, sp, 80	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 80	! block 1
	sw	t0, -76(sp)	! block 1
	li	t0, 2	! block 1
	mv	t1, zero	! block 1
	subi	sp, sp, 80	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 80	! block 1
	sw	t0, -80(sp)	! block 1
	li	t0, 1	! block 1
	la	tmp, l.6269
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 88	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 88	! block 1
	sw	t0, -84(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.6269
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 88	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 88	! block 1
	sw	t0, -88(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.6269
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 96	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 96	! block 1
	sw	t0, -92(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.6269
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 96	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 96	! block 1
	sw	t0, -96(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.6269
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 104	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 104	! block 1
	sw	t0, -100(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.6269
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 104	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 104	! block 1
	sw	t0, -104(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.6269
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 112	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 112	! block 1
	sw	t0, -108(sp)	! block 1
	la	tmp, l.6269
	flw	f0, 0(tmp)	! block 1
	mv	t0, zero	! block 1
	subi	sp, sp, 112	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 112	! block 1
	mv	s1, t0	! block 1
	mv	t0, zero	! block 1
	mv	t1, s1	! block 1
	subi	sp, sp, 112	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 112	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 8	! block 1
	sw	t0, 4(t1)	! block 1
	sw	s1, 0(t1)	! block 1
	mv	t0, zero	! block 1
	subi	sp, sp, 112	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 112	! block 1
	mv	t1, t0	! block 1
	li	t0, 5	! block 1
	subi	sp, sp, 112	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 112	! block 1
	sw	t0, -112(sp)	! block 1
	la	tmp, l.6269
	flw	f0, 0(tmp)	! block 1
	mv	t0, zero	! block 1
	subi	sp, sp, 120	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 120	! block 1
	mv	s2, t0	! block 1
	li	t0, 3	! block 1
	la	tmp, l.6269
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 120	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 120	! block 1
	mv	s1, t0	! block 1
	li	t0, 60	! block 1
	mv	t1, s2	! block 1
	subi	sp, sp, 120	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 120	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 8	! block 1
	sw	t0, 4(t1)	! block 1
	sw	s1, 0(t1)	! block 1
	sw	t1, -116(sp)	! block 1
	la	tmp, l.6269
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
	la	tmp, l.6269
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
	sw	t0, -120(sp)	! block 1
	li	t0, 1	! block 1
	mv	t1, zero	! block 1
	subi	sp, sp, 128	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 128	! block 1
	sw	t0, -124(sp)	! block 1
	mv	t4, hp	! block 1
	addi	hp, hp, 32	! block 1
	la	t0, read_screen_settings.2657
	sw	t0, 0(t4)	! block 1
	lw	t0, -24(sp)	! block 1
	sw	t0, 28(t4)	! block 1
	lw	t0, -4(sp)	! block 1
	sw	t0, 24(t4)	! block 1
	lw	t0, -104(sp)	! block 1
	sw	t0, 20(t4)	! block 1
	lw	t0, -100(sp)	! block 1
	sw	t0, 16(t4)	! block 1
	lw	t0, -96(sp)	! block 1
	sw	t0, 12(t4)	! block 1
	lw	t0, -20(sp)	! block 1
	sw	t0, 8(t4)	! block 1
	lw	t0, -8(sp)	! block 1
	sw	t0, 4(t4)	! block 1
	mv	t3, hp	! block 1
	addi	hp, hp, 24	! block 1
	la	t0, read_light.2659
	sw	t0, 0(t3)	! block 1
	lw	t0, -4(sp)	! block 1
	sw	t0, 16(t3)	! block 1
	lw	t0, -28(sp)	! block 1
	sw	t0, 12(t3)	! block 1
	lw	t0, -8(sp)	! block 1
	sw	t0, 8(t3)	! block 1
	lw	t0, -32(sp)	! block 1
	sw	t0, 4(t3)	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t1, rotate_quadratic_matrix.2661
	sw	t1, 0(t0)	! block 1
	lw	t1, -4(sp)	! block 1
	sw	t1, 8(t0)	! block 1
	lw	t1, -8(sp)	! block 1
	sw	t1, 4(t0)	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t2, read_nth_object.2664
	sw	t2, 0(t1)	! block 1
	sw	t0, 8(t1)	! block 1
	lw	t0, -16(sp)	! block 1
	sw	t0, 4(t1)	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t2, read_object.2666
	sw	t2, 0(t0)	! block 1
	sw	t1, 8(t0)	! block 1
	lw	t1, -12(sp)	! block 1
	sw	t1, 4(t0)	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t2, read_all_object.2668
	sw	t2, 0(t1)	! block 1
	sw	t0, 4(t1)	! block 1
	mv	t2, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t0, read_and_network.2674
	sw	t0, 0(t2)	! block 1
	lw	t0, -36(sp)	! block 1
	sw	t0, 4(t2)	! block 1
	sw	hp, -128(sp)	! block 1
	addi	hp, hp, 24	! block 1
	la	t0, read_parameter.2676
	lw	t5, -128(sp)	! block 1
	sw	t0, 0(t5)	! block 1
	lw	t0, -128(sp)	! block 1
	sw	t4, 20(t0)	! block 1
	lw	t0, -128(sp)	! block 1
	sw	t3, 16(t0)	! block 1
	lw	t0, -128(sp)	! block 1
	sw	t2, 12(t0)	! block 1
	lw	t0, -128(sp)	! block 1
	sw	t1, 8(t0)	! block 1
	lw	t1, -128(sp)	! block 1
	lw	t0, -40(sp)	! block 1
	sw	t0, 4(t1)	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t1, solver_rect_surface.2678
	sw	t1, 0(t0)	! block 1
	sw	s0, 4(t0)	! block 1
	mv	t2, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t1, solver_rect.2687
	sw	t1, 0(t2)	! block 1
	sw	t0, 4(t2)	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t0, solver_surface.2693
	sw	t0, 0(t1)	! block 1
	sw	s0, 4(t1)	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t3, solver_second.2712
	sw	t3, 0(t0)	! block 1
	sw	s0, 4(t0)	! block 1
	mv	t6, hp	! block 1
	addi	hp, hp, 24	! block 1
	la	t3, solver.2718
	sw	t3, 0(t6)	! block 1
	sw	t1, 16(t6)	! block 1
	sw	t0, 12(t6)	! block 1
	sw	t2, 8(t6)	! block 1
	lw	t0, -16(sp)	! block 1
	sw	t0, 4(t6)	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t1, solver_rect_fast.2722
	sw	t1, 0(t0)	! block 1
	sw	s0, 4(t0)	! block 1
	mv	t4, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t1, solver_surface_fast.2729
	sw	t1, 0(t4)	! block 1
	sw	s0, 4(t4)	! block 1
	mv	t3, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t1, solver_second_fast.2735
	sw	t1, 0(t3)	! block 1
	sw	s0, 4(t3)	! block 1
	mv	t2, hp	! block 1
	addi	hp, hp, 24	! block 1
	la	t1, solver_fast.2741
	sw	t1, 0(t2)	! block 1
	sw	t4, 16(t2)	! block 1
	sw	t3, 12(t2)	! block 1
	sw	t0, 8(t2)	! block 1
	lw	t1, -16(sp)	! block 1
	sw	t1, 4(t2)	! block 1
	mv	t4, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t1, solver_surface_fast2.2745
	sw	t1, 0(t4)	! block 1
	sw	s0, 4(t4)	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t3, solver_second_fast2.2752
	sw	t3, 0(t1)	! block 1
	sw	s0, 4(t1)	! block 1
	mv	t3, hp	! block 1
	addi	hp, hp, 24	! block 1
	la	t5, solver_fast2.2759
	sw	t5, 0(t3)	! block 1
	sw	t4, 16(t3)	! block 1
	sw	t1, 12(t3)	! block 1
	sw	t0, 8(t3)	! block 1
	lw	t0, -16(sp)	! block 1
	sw	t0, 4(t3)	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t0, iter_setup_dirvec_constants.2771
	sw	t0, 0(t1)	! block 1
	lw	t0, -16(sp)	! block 1
	sw	t0, 4(t1)	! block 1
	sw	hp, -132(sp)	! block 1
	addi	hp, hp, 16	! block 1
	la	t4, setup_dirvec_constants.2774
	lw	t0, -132(sp)	! block 1
	sw	t4, 0(t0)	! block 1
	lw	t4, -132(sp)	! block 1
	lw	t0, -12(sp)	! block 1
	sw	t0, 8(t4)	! block 1
	lw	t0, -132(sp)	! block 1
	sw	t1, 4(t0)	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t0, setup_startp_constants.2776
	sw	t0, 0(t1)	! block 1
	lw	t0, -16(sp)	! block 1
	sw	t0, 4(t1)	! block 1
	mv	s2, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t0, setup_startp.2779
	sw	t0, 0(s2)	! block 1
	lw	t0, -92(sp)	! block 1
	sw	t0, 12(s2)	! block 1
	sw	t1, 8(s2)	! block 1
	lw	t0, -12(sp)	! block 1
	sw	t0, 4(s2)	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t1, check_all_inside.2801
	sw	t1, 0(t0)	! block 1
	lw	t1, -16(sp)	! block 1
	sw	t1, 4(t0)	! block 1
	mv	t4, hp	! block 1
	addi	hp, hp, 32	! block 1
	la	t1, shadow_check_and_group.2807
	sw	t1, 0(t4)	! block 1
	sw	t2, 28(t4)	! block 1
	sw	s0, 24(t4)	! block 1
	lw	t1, -16(sp)	! block 1
	sw	t1, 20(t4)	! block 1
	lw	t1, -116(sp)	! block 1
	sw	t1, 16(t4)	! block 1
	lw	t1, -28(sp)	! block 1
	sw	t1, 12(t4)	! block 1
	lw	t1, -52(sp)	! block 1
	sw	t1, 8(t4)	! block 1
	sw	t0, 4(t4)	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t5, shadow_check_one_or_group.2810
	sw	t5, 0(t1)	! block 1
	sw	t4, 8(t1)	! block 1
	lw	t4, -36(sp)	! block 1
	sw	t4, 4(t1)	! block 1
	mv	t4, hp	! block 1
	addi	hp, hp, 24	! block 1
	la	t5, shadow_check_one_or_matrix.2813
	sw	t5, 0(t4)	! block 1
	sw	t2, 20(t4)	! block 1
	sw	s0, 16(t4)	! block 1
	sw	t1, 12(t4)	! block 1
	lw	t1, -116(sp)	! block 1
	sw	t1, 8(t4)	! block 1
	lw	t1, -52(sp)	! block 1
	sw	t1, 4(t4)	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 40	! block 1
	la	t2, solve_each_element.2816
	sw	t2, 0(t1)	! block 1
	lw	t2, -48(sp)	! block 1
	sw	t2, 36(t1)	! block 1
	lw	t2, -88(sp)	! block 1
	sw	t2, 32(t1)	! block 1
	sw	s0, 28(t1)	! block 1
	sw	t6, 24(t1)	! block 1
	lw	t2, -16(sp)	! block 1
	sw	t2, 20(t1)	! block 1
	lw	t2, -44(sp)	! block 1
	sw	t2, 16(t1)	! block 1
	lw	t2, -52(sp)	! block 1
	sw	t2, 12(t1)	! block 1
	lw	t2, -56(sp)	! block 1
	sw	t2, 8(t1)	! block 1
	sw	t0, 4(t1)	! block 1
	mv	t2, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t5, solve_one_or_network.2820
	sw	t5, 0(t2)	! block 1
	sw	t1, 8(t2)	! block 1
	lw	t1, -36(sp)	! block 1
	sw	t1, 4(t2)	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 24	! block 1
	la	t5, trace_or_matrix.2824
	sw	t5, 0(t1)	! block 1
	lw	t5, -48(sp)	! block 1
	sw	t5, 20(t1)	! block 1
	lw	t5, -88(sp)	! block 1
	sw	t5, 16(t1)	! block 1
	sw	s0, 12(t1)	! block 1
	sw	t6, 8(t1)	! block 1
	sw	t2, 4(t1)	! block 1
	mv	s1, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t2, judge_intersection.2828
	sw	t2, 0(s1)	! block 1
	sw	t1, 12(s1)	! block 1
	lw	t1, -48(sp)	! block 1
	sw	t1, 8(s1)	! block 1
	lw	t1, -40(sp)	! block 1
	sw	t1, 4(s1)	! block 1
	mv	t2, hp	! block 1
	addi	hp, hp, 40	! block 1
	la	t1, solve_each_element_fast.2830
	sw	t1, 0(t2)	! block 1
	lw	t1, -48(sp)	! block 1
	sw	t1, 36(t2)	! block 1
	lw	t1, -92(sp)	! block 1
	sw	t1, 32(t2)	! block 1
	sw	t3, 28(t2)	! block 1
	sw	s0, 24(t2)	! block 1
	lw	t1, -16(sp)	! block 1
	sw	t1, 20(t2)	! block 1
	lw	t1, -44(sp)	! block 1
	sw	t1, 16(t2)	! block 1
	lw	t1, -52(sp)	! block 1
	sw	t1, 12(t2)	! block 1
	lw	t1, -56(sp)	! block 1
	sw	t1, 8(t2)	! block 1
	sw	t0, 4(t2)	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t1, solve_one_or_network_fast.2834
	sw	t1, 0(t0)	! block 1
	sw	t2, 8(t0)	! block 1
	lw	t1, -36(sp)	! block 1
	sw	t1, 4(t0)	! block 1
	mv	t2, hp	! block 1
	addi	hp, hp, 24	! block 1
	la	t1, trace_or_matrix_fast.2838
	sw	t1, 0(t2)	! block 1
	lw	t1, -48(sp)	! block 1
	sw	t1, 16(t2)	! block 1
	sw	t3, 12(t2)	! block 1
	sw	s0, 8(t2)	! block 1
	sw	t0, 4(t2)	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t0, judge_intersection_fast.2842
	sw	t0, 0(t1)	! block 1
	sw	t2, 12(t1)	! block 1
	lw	t0, -48(sp)	! block 1
	sw	t0, 8(t1)	! block 1
	lw	t0, -40(sp)	! block 1
	sw	t0, 4(t1)	! block 1
	mv	t3, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t0, get_nvector_rect.2844
	sw	t0, 0(t3)	! block 1
	lw	t0, -60(sp)	! block 1
	sw	t0, 8(t3)	! block 1
	lw	t0, -44(sp)	! block 1
	sw	t0, 4(t3)	! block 1
	mv	t2, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t0, get_nvector_plane.2846
	sw	t0, 0(t2)	! block 1
	lw	t0, -60(sp)	! block 1
	sw	t0, 4(t2)	! block 1
	mv	t5, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t0, get_nvector_second.2848
	sw	t0, 0(t5)	! block 1
	lw	t0, -60(sp)	! block 1
	sw	t0, 8(t5)	! block 1
	lw	t0, -52(sp)	! block 1
	sw	t0, 4(t5)	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t6, get_nvector.2850
	sw	t6, 0(t0)	! block 1
	sw	t5, 12(t0)	! block 1
	sw	t3, 8(t0)	! block 1
	sw	t2, 4(t0)	! block 1
	mv	t5, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t2, utexture.2853
	sw	t2, 0(t5)	! block 1
	lw	t2, -64(sp)	! block 1
	sw	t2, 12(t5)	! block 1
	lw	t2, -4(sp)	! block 1
	sw	t2, 8(t5)	! block 1
	lw	t2, -8(sp)	! block 1
	sw	t2, 4(t5)	! block 1
	mv	t6, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t2, add_light.2856
	sw	t2, 0(t6)	! block 1
	lw	t2, -64(sp)	! block 1
	sw	t2, 8(t6)	! block 1
	lw	t2, -72(sp)	! block 1
	sw	t2, 4(t6)	! block 1
	mv	t3, hp	! block 1
	addi	hp, hp, 40	! block 1
	la	t2, trace_reflections.2860
	sw	t2, 0(t3)	! block 1
	sw	t4, 32(t3)	! block 1
	lw	t2, -120(sp)	! block 1
	sw	t2, 28(t3)	! block 1
	lw	t2, -40(sp)	! block 1
	sw	t2, 24(t3)	! block 1
	lw	t2, -60(sp)	! block 1
	sw	t2, 20(t3)	! block 1
	sw	t1, 16(t3)	! block 1
	lw	t2, -44(sp)	! block 1
	sw	t2, 12(t3)	! block 1
	lw	t2, -56(sp)	! block 1
	sw	t2, 8(t3)	! block 1
	sw	t6, 4(t3)	! block 1
	mv	t2, hp	! block 1
	addi	hp, hp, 88	! block 1
	la	s0, trace_ray.2865
	sw	s0, 0(t2)	! block 1
	sw	t5, 80(t2)	! block 1
	sw	t3, 76(t2)	! block 1
	lw	t3, -48(sp)	! block 1
	sw	t3, 72(t2)	! block 1
	lw	t3, -64(sp)	! block 1
	sw	t3, 68(t2)	! block 1
	lw	t3, -88(sp)	! block 1
	sw	t3, 64(t2)	! block 1
	sw	t4, 60(t2)	! block 1
	sw	s2, 56(t2)	! block 1
	lw	t3, -72(sp)	! block 1
	sw	t3, 52(t2)	! block 1
	lw	t3, -40(sp)	! block 1
	sw	t3, 48(t2)	! block 1
	lw	t3, -16(sp)	! block 1
	sw	t3, 44(t2)	! block 1
	lw	t3, -60(sp)	! block 1
	sw	t3, 40(t2)	! block 1
	lw	t3, -124(sp)	! block 1
	sw	t3, 36(t2)	! block 1
	lw	t3, -28(sp)	! block 1
	sw	t3, 32(t2)	! block 1
	sw	s1, 28(t2)	! block 1
	lw	t3, -44(sp)	! block 1
	sw	t3, 24(t2)	! block 1
	lw	t3, -52(sp)	! block 1
	sw	t3, 20(t2)	! block 1
	lw	t3, -56(sp)	! block 1
	sw	t3, 16(t2)	! block 1
	sw	t0, 12(t2)	! block 1
	lw	t3, -32(sp)	! block 1
	sw	t3, 8(t2)	! block 1
	sw	t6, 4(t2)	! block 1
	mv	t3, hp	! block 1
	addi	hp, hp, 56	! block 1
	la	t6, trace_diffuse_ray.2871
	sw	t6, 0(t3)	! block 1
	sw	t5, 48(t3)	! block 1
	lw	t5, -64(sp)	! block 1
	sw	t5, 44(t3)	! block 1
	sw	t4, 40(t3)	! block 1
	lw	t4, -40(sp)	! block 1
	sw	t4, 36(t3)	! block 1
	lw	t4, -16(sp)	! block 1
	sw	t4, 32(t3)	! block 1
	lw	t4, -60(sp)	! block 1
	sw	t4, 28(t3)	! block 1
	lw	t4, -28(sp)	! block 1
	sw	t4, 24(t3)	! block 1
	sw	t1, 20(t3)	! block 1
	lw	t1, -52(sp)	! block 1
	sw	t1, 16(t3)	! block 1
	lw	t1, -56(sp)	! block 1
	sw	t1, 12(t3)	! block 1
	sw	t0, 8(t3)	! block 1
	lw	t0, -68(sp)	! block 1
	sw	t0, 4(t3)	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t1, iter_trace_diffuse_rays.2874
	sw	t1, 0(t0)	! block 1
	sw	t3, 4(t0)	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t3, trace_diffuse_rays.2879
	sw	t3, 0(t1)	! block 1
	sw	s2, 8(t1)	! block 1
	sw	t0, 4(t1)	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t3, trace_diffuse_ray_80percent.2883
	sw	t3, 0(t0)	! block 1
	sw	t1, 8(t0)	! block 1
	lw	t3, -112(sp)	! block 1
	sw	t3, 4(t0)	! block 1
	mv	t3, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t4, calc_diffuse_using_1point.2887
	sw	t4, 0(t3)	! block 1
	sw	t0, 12(t3)	! block 1
	lw	t0, -72(sp)	! block 1
	sw	t0, 8(t3)	! block 1
	lw	t0, -68(sp)	! block 1
	sw	t0, 4(t3)	! block 1
	mv	t4, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t0, calc_diffuse_using_5points.2890
	sw	t0, 0(t4)	! block 1
	lw	t0, -72(sp)	! block 1
	sw	t0, 8(t4)	! block 1
	lw	t0, -68(sp)	! block 1
	sw	t0, 4(t4)	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t5, do_without_neighbors.2896
	sw	t5, 0(t0)	! block 1
	sw	t3, 4(t0)	! block 1
	mv	s0, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t3, neighbors_exist.2899
	sw	t3, 0(s0)	! block 1
	lw	t3, -76(sp)	! block 1
	sw	t3, 4(s0)	! block 1
	mv	t3, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t5, try_exploit_neighbors.2912
	sw	t5, 0(t3)	! block 1
	sw	t0, 8(t3)	! block 1
	sw	t4, 4(t3)	! block 1
	mv	s2, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t4, write_ppm_header.2919
	sw	t4, 0(s2)	! block 1
	lw	t4, -76(sp)	! block 1
	sw	t4, 4(s2)	! block 1
	mv	t5, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t4, write_rgb.2925
	sw	t4, 0(t5)	! block 1
	lw	t4, -72(sp)	! block 1
	sw	t4, 4(t5)	! block 1
	mv	t4, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t6, pretrace_diffuse_rays.2927
	sw	t6, 0(t4)	! block 1
	sw	t1, 12(t4)	! block 1
	lw	t1, -112(sp)	! block 1
	sw	t1, 8(t4)	! block 1
	lw	t1, -68(sp)	! block 1
	sw	t1, 4(t4)	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 40	! block 1
	la	t6, pretrace_pixels.2930
	sw	t6, 0(t1)	! block 1
	lw	t6, -24(sp)	! block 1
	sw	t6, 36(t1)	! block 1
	sw	t2, 32(t1)	! block 1
	lw	t2, -88(sp)	! block 1
	sw	t2, 28(t1)	! block 1
	lw	t2, -96(sp)	! block 1
	sw	t2, 24(t1)	! block 1
	lw	t2, -84(sp)	! block 1
	sw	t2, 20(t1)	! block 1
	lw	t2, -72(sp)	! block 1
	sw	t2, 16(t1)	! block 1
	lw	t2, -108(sp)	! block 1
	sw	t2, 12(t1)	! block 1
	sw	t4, 8(t1)	! block 1
	lw	t2, -80(sp)	! block 1
	sw	t2, 4(t1)	! block 1
	mv	t4, hp	! block 1
	addi	hp, hp, 32	! block 1
	la	t2, pretrace_line.2937
	sw	t2, 0(t4)	! block 1
	lw	t2, -104(sp)	! block 1
	sw	t2, 24(t4)	! block 1
	lw	t2, -100(sp)	! block 1
	sw	t2, 20(t4)	! block 1
	lw	t2, -84(sp)	! block 1
	sw	t2, 16(t4)	! block 1
	sw	t1, 12(t4)	! block 1
	lw	t1, -76(sp)	! block 1
	sw	t1, 8(t4)	! block 1
	lw	t1, -80(sp)	! block 1
	sw	t1, 4(t4)	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 32	! block 1
	la	t2, scan_pixel.2941
	sw	t2, 0(t1)	! block 1
	sw	t5, 24(t1)	! block 1
	sw	t3, 20(t1)	! block 1
	lw	t2, -72(sp)	! block 1
	sw	t2, 16(t1)	! block 1
	sw	s0, 12(t1)	! block 1
	lw	t2, -76(sp)	! block 1
	sw	t2, 8(t1)	! block 1
	sw	t0, 4(t1)	! block 1
	mv	t5, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t0, scan_line.2948
	sw	t0, 0(t5)	! block 1
	sw	t1, 12(t5)	! block 1
	sw	t4, 8(t5)	! block 1
	lw	t0, -76(sp)	! block 1
	sw	t0, 4(t5)	! block 1
	mv	s1, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t0, create_pixelline.2962
	sw	t0, 0(s1)	! block 1
	lw	t0, -76(sp)	! block 1
	sw	t0, 4(s1)	! block 1
	mv	t2, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t0, tan.2964
	sw	t0, 0(t2)	! block 1
	lw	t0, -4(sp)	! block 1
	sw	t0, 8(t2)	! block 1
	lw	t0, -8(sp)	! block 1
	sw	t0, 4(t2)	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t0, adjust_position.2966
	sw	t0, 0(t1)	! block 1
	sw	t2, 4(t1)	! block 1
	mv	t2, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t0, calc_dirvec.2969
	sw	t0, 0(t2)	! block 1
	lw	t0, -112(sp)	! block 1
	sw	t0, 8(t2)	! block 1
	sw	t1, 4(t2)	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t0, calc_dirvecs.2977
	sw	t0, 0(t1)	! block 1
	sw	t2, 4(t1)	! block 1
	mv	t6, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t0, calc_dirvec_rows.2982
	sw	t0, 0(t6)	! block 1
	sw	t1, 4(t6)	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t0, create_dirvec.2986
	sw	t0, 0(t1)	! block 1
	lw	t0, -12(sp)	! block 1
	sw	t0, 4(t1)	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t2, create_dirvec_elements.2988
	sw	t2, 0(t0)	! block 1
	sw	t1, 4(t0)	! block 1
	mv	t2, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t3, create_dirvecs.2991
	sw	t3, 0(t2)	! block 1
	lw	t3, -112(sp)	! block 1
	sw	t3, 12(t2)	! block 1
	sw	t0, 8(t2)	! block 1
	sw	t1, 4(t2)	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t3, init_dirvec_constants.2993
	sw	t3, 0(t0)	! block 1
	lw	t3, -132(sp)	! block 1
	sw	t3, 4(t0)	! block 1
	mv	t3, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	s0, init_vecset_constants.2996
	sw	s0, 0(t3)	! block 1
	sw	t0, 8(t3)	! block 1
	lw	t0, -112(sp)	! block 1
	sw	t0, 4(t3)	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	s0, init_dirvecs.2998
	sw	s0, 0(t0)	! block 1
	sw	t3, 12(t0)	! block 1
	sw	t2, 8(t0)	! block 1
	sw	t6, 4(t0)	! block 1
	mv	t2, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t3, add_reflection.3000
	sw	t3, 0(t2)	! block 1
	lw	t3, -132(sp)	! block 1
	sw	t3, 12(t2)	! block 1
	lw	t3, -120(sp)	! block 1
	sw	t3, 8(t2)	! block 1
	sw	t1, 4(t2)	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t3, setup_rect_reflection.3007
	sw	t3, 0(t1)	! block 1
	lw	t3, -124(sp)	! block 1
	sw	t3, 12(t1)	! block 1
	lw	t3, -28(sp)	! block 1
	sw	t3, 8(t1)	! block 1
	sw	t2, 4(t1)	! block 1
	mv	t3, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t6, setup_surface_reflection.3010
	sw	t6, 0(t3)	! block 1
	lw	t6, -124(sp)	! block 1
	sw	t6, 12(t3)	! block 1
	lw	t6, -28(sp)	! block 1
	sw	t6, 8(t3)	! block 1
	sw	t2, 4(t3)	! block 1
	mv	t2, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t6, setup_reflections.3013
	sw	t6, 0(t2)	! block 1
	sw	t3, 12(t2)	! block 1
	sw	t1, 8(t2)	! block 1
	lw	t1, -16(sp)	! block 1
	sw	t1, 4(t2)	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 64	! block 1
	la	t3, rt.3015
	sw	t3, 0(t1)	! block 1
	sw	s2, 56(t1)	! block 1
	sw	t2, 52(t1)	! block 1
	lw	t2, -132(sp)	! block 1
	sw	t2, 48(t1)	! block 1
	lw	t2, -84(sp)	! block 1
	sw	t2, 44(t1)	! block 1
	sw	t5, 40(t1)	! block 1
	lw	t2, -128(sp)	! block 1
	sw	t2, 36(t1)	! block 1
	sw	t4, 32(t1)	! block 1
	lw	t2, -12(sp)	! block 1
	sw	t2, 28(t1)	! block 1
	lw	t2, -116(sp)	! block 1
	sw	t2, 24(t1)	! block 1
	lw	t2, -28(sp)	! block 1
	sw	t2, 20(t1)	! block 1
	sw	t0, 16(t1)	! block 1
	lw	t0, -76(sp)	! block 1
	sw	t0, 12(t1)	! block 1
	lw	t0, -80(sp)	! block 1
	sw	t0, 8(t1)	! block 1
	sw	s1, 4(t1)	! block 1
	li	t0, 32	! block 1
	li	t2, 3	! block 1
	mv	t6, t1	! block 1
	mv	t1, t0	! block 1
	subi	sp, sp, 136	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 136	! block 1
#	main program ends
	lw ra, 0(sp)
	addi sp, sp, 4
	ret
