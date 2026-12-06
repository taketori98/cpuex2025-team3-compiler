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
n_objects.2478:	 # Int array
	.word	0
	.align 2
sinit_0:
	.align 2
objects.2479:	 # (Int * Int * Int * Int * Float array * Float array * Bool * Float array * Float array * Float array * Float array) array
	.rept 60
	.word	0
	.word	0
	.word	0
	.word	0
	.word	sinit_0
	.word	sinit_0
	.word	0
	.word	sinit_0
	.word	sinit_0
	.word	sinit_0
	.word	sinit_0
	.endr
	.align 2
screen.2480:	 # Float array
	.rept 3
	.word	0
	.endr
	.align 2
viewpoint.2481:	 # Float array
	.rept 3
	.word	0
	.endr
	.align 2
light.2482:	 # Float array
	.rept 3
	.word	0
	.endr
	.align 2
beam.2483:	 # Float array
	.word	1132396544
	.align 2
sinit_1:
	.word	-1
	.align 2
and_net.2484:	 # Int array array
	.rept 50
	.word	sinit_1
	.endr
	.align 2
sinit_2:
	.word	sinit_1
	.align 2
or_net.2485:	 # Int array array array
	.word	sinit_2
	.align 2
solver_dist.2486:	 # Float array
	.word	0
	.align 2
intsec_rectside.2487:	 # Int array
	.word	0
	.align 2
tmin.2488:	 # Float array
	.word	1315859240
	.align 2
intersection_point.2489:	 # Float array
	.rept 3
	.word	0
	.endr
	.align 2
intersected_object_id.2490:	 # Int array
	.word	0
	.align 2
nvector.2491:	 # Float array
	.rept 3
	.word	0
	.endr
	.align 2
texture_color.2492:	 # Float array
	.rept 3
	.word	0
	.endr
	.align 2
diffuse_ray.2493:	 # Float array
	.rept 3
	.word	0
	.endr
	.align 2
rgb.2494:	 # Float array
	.rept 3
	.word	0
	.endr
	.align 2
image_size.2495:	 # Int array
	.rept 2
	.word	0
	.endr
	.align 2
image_center.2496:	 # Int array
	.rept 2
	.word	0
	.endr
	.align 2
scan_pitch.2497:	 # Float array
	.word	0
	.align 2
startp.2498:	 # Float array
	.rept 3
	.word	0
	.endr
	.align 2
startp_fast.2499:	 # Float array
	.rept 3
	.word	0
	.endr
	.align 2
screenx_dir.2500:	 # Float array
	.rept 3
	.word	0
	.endr
	.align 2
screeny_dir.2501:	 # Float array
	.rept 3
	.word	0
	.endr
	.align 2
screenz_dir.2502:	 # Float array
	.rept 3
	.word	0
	.endr
	.align 2
ptrace_dirvec.2503:	 # Float array
	.rept 3
	.word	0
	.endr
	.align 2
sinit_3:
	.align 2
sinit_4:
	.align 2
sinit_5:
	.align 2
dirvecs.2504:	 # (Float array * Float array array) array array
	.rept 5
	.word	sinit_5
	.endr
	.align 2
sinit_7:
	.rept 3
	.word	0
	.endr
	.align 2
sinit_6:
	.align 2
sinit_8:
	.rept 60
	.word	sinit_6
	.endr
	.align 2
light_dirvec.2505:	 # (Float array * Float array array)
	.word	sinit_7
	.word	sinit_8
	.align 2
sinit_9:
	.align 2
sinit_10:
	.align 2
reflections.2506:	 # (Int * (Float array * Float array array) * Float) array
	.rept 180
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.endr
	.align 2
n_reflections.2507:	 # Int array
	.word	0
	.align 2
pi.2508:	 # Float
	.word	1078530011
	.align 2
two_pi.2509:	 # Float
	.word	1086918619
	.align 2
inv_two_pi.2510:	 # Float
	.word	1042479491
	.align 2
l.8170:	 # 128.000000
	.word	1124073472
	.align 2
l.8009:	 # 0.900000
	.word	1063675494
	.align 2
l.8008:	 # 0.200000
	.word	1045220557
	.align 2
l.7573:	 # 150.000000
	.word	1125515264
	.align 2
l.7568:	 # -150.000000
	.word	-1021968384
	.align 2
l.7509:	 # 0.100000
	.word	1036831949
	.align 2
l.7478:	 # -2.000000
	.word	-1073741824
	.align 2
l.7470:	 # 0.003906
	.word	998244352
	.align 2
l.7383:	 # 20.000000
	.word	1101004800
	.align 2
l.7382:	 # 0.050000
	.word	1028443341
	.align 2
l.7374:	 # 0.250000
	.word	1048576000
	.align 2
l.7366:	 # 10.000000
	.word	1092616192
	.align 2
l.7358:	 # 0.300000
	.word	1050253722
	.align 2
l.7357:	 # 255.000000
	.word	1132396544
	.align 2
l.7356:	 # 0.500000
	.word	1056964608
	.align 2
l.7355:	 # 0.150000
	.word	1041865114
	.align 2
l.7347:	 # 3.141593
	.word	1078530011
	.align 2
l.7346:	 # 30.000000
	.word	1106247680
	.align 2
l.7343:	 # 15.000000
	.word	1097859072
	.align 2
l.7342:	 # 0.000100
	.word	953267991
	.align 2
l.7189:	 # 100000000.000000
	.word	1287568416
	.align 2
l.7179:	 # 1000000000.000000
	.word	1315859240
	.align 2
l.7096:	 # -0.100000
	.word	-1110651699
	.align 2
l.7053:	 # 0.010000
	.word	1008981770
	.align 2
l.7052:	 # -0.200000
	.word	-1102263091
	.align 2
l.6451:	 # -200.000000
	.word	-1018691584
	.align 2
l.6448:	 # 200.000000
	.word	1128792064
	.align 2
l.6435:	 # 0.017453
	.word	1016003125
	.align 2
l.6348:	 # -1.000000
	.word	-1082130432
	.align 2
l.6320:	 # 0.437500
	.word	1054867456
	.align 2
l.6318:	 # 2.437500
	.word	1075576832
	.align 2
l.6291:	 # 1.570796
	.word	1070141403
	.align 2
l.6288:	 # 0.785398
	.word	1061752795
	.align 2
l.6278:	 # 0.000000
	.word	0
	.align 2
l.6275:	 # 13.000000
	.word	1095761920
	.align 2
l.6273:	 # 11.000000
	.word	1093664768
	.align 2
l.6271:	 # 9.000000
	.word	1091567616
	.align 2
l.6269:	 # 7.000000
	.word	1088421888
	.align 2
l.6267:	 # 5.000000
	.word	1084227584
	.align 2
l.6265:	 # 3.000000
	.word	1077936128
	.align 2
l.6263:	 # 40320.000000
	.word	1193115648
	.align 2
l.6261:	 # 720.000000
	.word	1144258560
	.align 2
l.6259:	 # 24.000000
	.word	1103101952
	.align 2
l.6257:	 # 2.000000
	.word	1073741824
	.align 2
l.6256:	 # 1.000000
	.word	1065353216
	.align 2
l.6254:	 # 5040.000000
	.word	1167949824
	.align 2
l.6252:	 # 120.000000
	.word	1123024896
	.align 2
l.6250:	 # 6.000000
	.word	1086324736
	.text
	.global _min_caml_start
	.align 2
sin_taylor.2511:
	fmul	f1, f0, f0	! block 1
	fmul	f4, f0, f1	! block 1
	fmul	f3, f1, f4	! block 1
	fmul	f2, f1, f3	! block 1
	la	tmp, l.6250	
	flw	f1, 0(tmp)	! block 1
	finv	f1, f1	! block 1
	fmul	f1, f4, f1	! block 1
	fsub	f1, f0, f1	! block 1
	la	tmp, l.6252	
	flw	f0, 0(tmp)	! block 1
	finv	f0, f0	! block 1
	fmul	f0, f3, f0	! block 1
	fadd	f1, f1, f0	! block 1
	la	tmp, l.6254	
	flw	f0, 0(tmp)	! block 1
	finv	f0, f0	! block 1
	fmul	f0, f2, f0	! block 1
	fsub	f0, f1, f0	! block 1
	ret
cos_taylor.2513:
	fmul	f5, f0, f0	! block 1
	fmul	f4, f5, f5	! block 1
	fmul	f3, f5, f4	! block 1
	fmul	f2, f4, f4	! block 1
	la	tmp, l.6256	
	flw	f1, 0(tmp)	! block 1
	la	tmp, l.6257	
	flw	f0, 0(tmp)	! block 1
	finv	f0, f0	! block 1
	fmul	f0, f5, f0	! block 1
	fsub	f1, f1, f0	! block 1
	la	tmp, l.6259	
	flw	f0, 0(tmp)	! block 1
	finv	f0, f0	! block 1
	fmul	f0, f4, f0	! block 1
	fadd	f1, f1, f0	! block 1
	la	tmp, l.6261	
	flw	f0, 0(tmp)	! block 1
	finv	f0, f0	! block 1
	fmul	f0, f3, f0	! block 1
	fsub	f1, f1, f0	! block 1
	la	tmp, l.6263	
	flw	f0, 0(tmp)	! block 1
	finv	f0, f0	! block 1
	fmul	f0, f2, f0	! block 1
	fadd	f0, f1, f0	! block 1
	ret
atan_taylor.2515:
	fmul	f1, f0, f0	! block 1
	fmul	f7, f0, f1	! block 1
	fmul	f5, f1, f7	! block 1
	fmul	f6, f1, f5	! block 1
	fmul	f4, f1, f6	! block 1
	fmul	f3, f1, f4	! block 1
	fmul	f2, f3, f1	! block 1
	la	tmp, l.6265	
	flw	f1, 0(tmp)	! block 1
	finv	f1, f1	! block 1
	fmul	f1, f7, f1	! block 1
	fsub	f1, f0, f1	! block 1
	la	tmp, l.6267	
	flw	f0, 0(tmp)	! block 1
	finv	f0, f0	! block 1
	fmul	f0, f5, f0	! block 1
	fadd	f1, f1, f0	! block 1
	la	tmp, l.6269	
	flw	f0, 0(tmp)	! block 1
	finv	f0, f0	! block 1
	fmul	f0, f6, f0	! block 1
	fsub	f1, f1, f0	! block 1
	la	tmp, l.6271	
	flw	f0, 0(tmp)	! block 1
	finv	f0, f0	! block 1
	fmul	f0, f4, f0	! block 1
	fadd	f1, f1, f0	! block 1
	la	tmp, l.6273	
	flw	f0, 0(tmp)	! block 1
	finv	f0, f0	! block 1
	fmul	f0, f3, f0	! block 1
	fsub	f1, f1, f0	! block 1
	la	tmp, l.6275	
	flw	f0, 0(tmp)	! block 1
	finv	f0, f0	! block 1
	fmul	f0, f2, f0	! block 1
	fadd	f0, f1, f0	! block 1
	ret
normalize.2517:
loop.6277:
	la	tmp, l.6278	
	flw	f1, 0(tmp)	! block 2
	fless	t0, f1, f0	! block 2
	bne	t0, zero, beq_else.10885	
	la	tmp, inv_two_pi.2510	
	flw	f1, 0(tmp)	! block 3
	fmul	f1, f1, f0	! block 3
	floor	f2, f1	! block 3
	la	tmp, two_pi.2509	
	flw	f1, 0(tmp)	! block 3
	fmul	f1, f2, f1	! block 3
	fsub	f0, f0, f1	! block 3
	beq zero, zero, 	loop.6277
beq_else.10885:
	la	tmp, two_pi.2509	
	flw	f1, 0(tmp)	! block 4
	fless	t0, f1, f0	! block 4
	bne	t0, zero, beq_else.10886	
	ret
beq_else.10886:
	la	tmp, inv_two_pi.2510	
	flw	f1, 0(tmp)	! block 6
	fmul	f1, f1, f0	! block 6
	floor	f2, f1	! block 6
	la	tmp, two_pi.2509	
	flw	f1, 0(tmp)	! block 6
	fmul	f1, f2, f1	! block 6
	fsub	f0, f0, f1	! block 6
	beq zero, zero, 	loop.6277
sin_reduce_to_pi_quarter.2519:
	la	tmp, l.6288	
	flw	f1, 0(tmp)	! block 1
	fless	t0, f0, f1	! block 1
	bne	t0, zero, beq_else.10887	
	la	tmp, l.6291	
	flw	f1, 0(tmp)	! block 2
	fsub	f0, f1, f0	! block 2
	jal	zero, cos_taylor.2513	! block 2
beq_else.10887:
	jal	zero, sin_taylor.2511	! block 3
sin_reduce_to_pi_half.2521:
	la	tmp, l.6291	
	flw	f1, 0(tmp)	! block 1
	fless	t0, f0, f1	! block 1
	bne	t0, zero, beq_else.10888	
	la	tmp, pi.2508	
	flw	f1, 0(tmp)	! block 2
	fsub	f0, f1, f0	! block 2
	jal	zero, sin_reduce_to_pi_quarter.2519	! block 2
beq_else.10888:
	jal	zero, sin_reduce_to_pi_quarter.2519	! block 3
sin_reduce_to_pi.2523:
	la	tmp, pi.2508	
	flw	f1, 0(tmp)	! block 1
	fless	t0, f0, f1	! block 1
	bne	t0, zero, beq_else.10889	
	la	tmp, pi.2508	
	flw	f1, 0(tmp)	! block 2
	fsub	f0, f0, f1	! block 2
	subi	sp, sp, 8	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, sin_reduce_to_pi_half.2521	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 8	! block 2
	fneg	f0, f0	! block 2
	ret
beq_else.10889:
	jal	zero, sin_reduce_to_pi_half.2521	! block 3
sin.2525:
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, normalize.2517	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	jal	zero, sin_reduce_to_pi.2523	! block 1
cos_reduce_to_pi_quarter.2527:
	la	tmp, l.6288	
	flw	f1, 0(tmp)	! block 1
	fless	t0, f0, f1	! block 1
	bne	t0, zero, beq_else.10890	
	la	tmp, l.6291	
	flw	f1, 0(tmp)	! block 2
	fsub	f0, f1, f0	! block 2
	jal	zero, sin_taylor.2511	! block 2
beq_else.10890:
	jal	zero, cos_taylor.2513	! block 3
cos_reduce_to_pi_half.2529:
	la	tmp, l.6291	
	flw	f1, 0(tmp)	! block 1
	fless	t0, f0, f1	! block 1
	bne	t0, zero, beq_else.10891	
	la	tmp, pi.2508	
	flw	f1, 0(tmp)	! block 2
	fsub	f0, f1, f0	! block 2
	subi	sp, sp, 8	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, cos_reduce_to_pi_quarter.2527	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 8	! block 2
	fneg	f0, f0	! block 2
	ret
beq_else.10891:
	jal	zero, cos_reduce_to_pi_quarter.2527	! block 3
cos_reduce_to_pi.2531:
	la	tmp, pi.2508	
	flw	f1, 0(tmp)	! block 1
	fless	t0, f0, f1	! block 1
	bne	t0, zero, beq_else.10892	
	la	tmp, pi.2508	
	flw	f1, 0(tmp)	! block 2
	fsub	f0, f0, f1	! block 2
	subi	sp, sp, 8	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, cos_reduce_to_pi_half.2529	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 8	! block 2
	fneg	f0, f0	! block 2
	ret
beq_else.10892:
	jal	zero, cos_reduce_to_pi_half.2529	! block 3
cos.2533:
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, normalize.2517	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	jal	zero, cos_reduce_to_pi.2531	! block 1
atan_reduce.2535:
	la	tmp, l.6318	
	flw	f1, 0(tmp)	! block 1
	fless	t0, f0, f1	! block 1
	bne	t0, zero, beq_else.10893	
	la	tmp, l.6291	
	flw	f1, 0(tmp)	! block 2
	fsw	f1, -4(sp)	! block 2
	la	tmp, l.6256	
	flw	f1, 0(tmp)	! block 2
	finv	f0, f0	! block 2
	fmul	f0, f1, f0	! block 2
	subi	sp, sp, 8	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, atan_taylor.2515	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 8	! block 2
	flw	f1, -4(sp)	! block 2
	fsub	f0, f1, f0	! block 2
	ret
beq_else.10893:
	la	tmp, l.6320	
	flw	f1, 0(tmp)	! block 3
	fless	t0, f0, f1	! block 3
	bne	t0, zero, beq_else.10894	
	la	tmp, l.6288	
	flw	f1, 0(tmp)	! block 4
	fsw	f1, -8(sp)	! block 4
	la	tmp, l.6256	
	flw	f1, 0(tmp)	! block 4
	fsub	f2, f0, f1	! block 4
	fadd	f0, f1, f0	! block 4
	finv	f0, f0	! block 4
	fmul	f0, f2, f0	! block 4
	subi	sp, sp, 16	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, atan_taylor.2515	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 16	! block 4
	flw	f1, -8(sp)	! block 4
	fadd	f0, f1, f0	! block 4
	ret
beq_else.10894:
	jal	zero, atan_taylor.2515	! block 5
atan.2537:
	la	tmp, l.6278	
	flw	f1, 0(tmp)	! block 1
	fless	t0, f1, f0	! block 1
	bne	t0, zero, beq_else.10895	
	fneg	f0, f0	! block 2
	subi	sp, sp, 8	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, atan_reduce.2535	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 8	! block 2
	fneg	f0, f0	! block 2
	ret
beq_else.10895:
	jal	zero, atan_reduce.2535	! block 3
convert_num_to_char.6012:
	addi	t0, t0, 48	! block 1
	ret
rest.6014:
	sw	t1, -4(sp)	! block 1
loop.6330:
	li	t3, 10	! block 2
	lw	t1, -4(sp)	! block 2
	blt	t1, t3, bge_else.10896	
	addi	t0, t0, 1	! block 3
	lw	t1, -4(sp)	! block 3
	subi	t1, t1, 10	! block 3
	mv	t3, t1	! block 3
	mv	t1, t2	! block 3
	sw	t3, -4(sp)	! block 3
	mv	t2, t1	! block 3
	beq zero, zero, 	loop.6330
bge_else.10896:
	bne	t2, zero, beq_else.10897	
	blt	zero, t0, bge_else.10899	
	jal	zero, bge_cont.10900	
bge_else.10899:
	subi	sp, sp, 8	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, convert_num_to_char.6012	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 8	! block 8
	print_char	t0	! block 8
bge_cont.10900:
	jal	zero, beq_cont.10898	
beq_else.10897:
	subi	sp, sp, 8	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, convert_num_to_char.6012	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 8	! block 6
	print_char	t0	! block 6
beq_cont.10898:
	lw	t0, -4(sp)	! block 10
	subi	sp, sp, 8	! block 10
	sw	ra, 0(sp)	! block 10
	jal	ra, convert_num_to_char.6012	! block 10
	lw	ra, 0(sp)	! block 10
	addi	sp, sp, 8	! block 10
	print_char	t0	! block 10
	ret
hundred.6018:
	sw	t1, -4(sp)	! block 1
	sw	t2, -8(sp)	! block 1
loop.6337:
	li	t1, 100	! block 2
	lw	t2, -4(sp)	! block 2
	blt	t2, t1, bge_else.10901	
	addi	t0, t0, 1	! block 3
	lw	t1, -4(sp)	! block 3
	subi	t1, t1, 100	! block 3
	sw	t1, -4(sp)	! block 3
	li	t1, 1	! block 3
	sw	t1, -8(sp)	! block 3
	beq zero, zero, 	loop.6337
bge_else.10901:
	blt	zero, t0, bge_else.10902	
	jal	zero, bge_cont.10903	
bge_else.10902:
	subi	sp, sp, 16	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, convert_num_to_char.6012	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 16	! block 6
	print_char	t0	! block 6
bge_cont.10903:
	mv	t0, zero	! block 7
	lw	t1, -4(sp)	! block 7
	lw	t2, -8(sp)	! block 7
	jal	zero, rest.6014	! block 7
print_int.2539:
	mv	t1, t0	! block 1
	mv	t0, zero	! block 1
	mv	t2, zero	! block 1
	jal	zero, hundred.6018	! block 1
sgn.2541:
	fiszero	t0, f0	! block 1
	bne	t0, zero, beq_else.10904	
	fispos	t0, f0	! block 2
	bne	t0, zero, beq_else.10905	
	la	tmp, l.6348	
	flw	f0, 0(tmp)	! block 4
	ret
beq_else.10905:
	la	tmp, l.6256	
	flw	f0, 0(tmp)	! block 5
	ret
beq_else.10904:
	la	tmp, l.6278	
	flw	f0, 0(tmp)	! block 3
	ret
fneg_cond.2543:
	bne	t0, zero, beq_else.10906	
	fneg	f0, f0	! block 2
	ret
beq_else.10906:
	ret
add_mod5.2546:
	add	t0, t0, t1	! block 1
	li	t1, 5	! block 1
	blt	t0, t1, bge_else.10907	
	subi	t0, t0, 5	! block 2
	ret
bge_else.10907:
	ret
vecset.2549:
	fsw	f0, 0(t0)	! block 1
	fsw	f1, 4(t0)	! block 1
	fsw	f2, 8(t0)	! block 1
	ret
vecfill.2554:
	fsw	f0, 0(t0)	! block 1
	fsw	f0, 4(t0)	! block 1
	fsw	f0, 8(t0)	! block 1
	ret
vecbzero.2557:
	la	tmp, l.6278	
	flw	f0, 0(tmp)	! block 1
	jal	zero, vecfill.2554	! block 1
veccpy.2559:
	flw	f0, 0(t1)	! block 1
	fsw	f0, 0(t0)	! block 1
	flw	f0, 4(t1)	! block 1
	fsw	f0, 4(t0)	! block 1
	flw	f0, 8(t1)	! block 1
	fsw	f0, 8(t0)	! block 1
	ret
vecunit_sgn.2562:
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
	bne	t2, zero, beq_else.10908	
	bne	t1, zero, beq_else.10910	
	la	tmp, l.6256	
	flw	f1, 0(tmp)	! block 4
	finv	f0, f0	! block 4
	fmul	f1, f1, f0	! block 4
	jal	zero, beq_cont.10911	
beq_else.10910:
	la	tmp, l.6348	
	flw	f1, 0(tmp)	! block 5
	finv	f0, f0	! block 5
	fmul	f1, f1, f0	! block 5
beq_cont.10911:
	jal	zero, beq_cont.10909	
beq_else.10908:
	la	tmp, l.6256	
	flw	f1, 0(tmp)	! block 3
beq_cont.10909:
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
veciprod.2565:
	flw	f1, 0(t0)	! block 1
	flw	f0, 0(t1)	! block 1
	fmul	f2, f1, f0	! block 1
	flw	f1, 4(t0)	! block 1
	flw	f0, 4(t1)	! block 1
	fmul	f0, f1, f0	! block 1
	fadd	f2, f2, f0	! block 1
	flw	f1, 8(t0)	! block 1
	flw	f0, 8(t1)	! block 1
	fmul	f0, f1, f0	! block 1
	fadd	f0, f2, f0	! block 1
	ret
veciprod2.2568:
	flw	f3, 0(t0)	! block 1
	fmul	f3, f3, f0	! block 1
	flw	f0, 4(t0)	! block 1
	fmul	f0, f0, f1	! block 1
	fadd	f1, f3, f0	! block 1
	flw	f0, 8(t0)	! block 1
	fmul	f0, f0, f2	! block 1
	fadd	f0, f1, f0	! block 1
	ret
vecaccum.2573:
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
vecadd.2577:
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
vecscale.2580:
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
vecaccumv.2583:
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
o_texturetype.2587:
	lw	t0, 0(t0)	! block 1
	ret
o_form.2589:
	lw	t0, 4(t0)	! block 1
	ret
o_reflectiontype.2591:
	lw	t0, 8(t0)	! block 1
	ret
o_isinvert.2593:
	lw	t0, 24(t0)	! block 1
	ret
o_isrot.2595:
	lw	t0, 12(t0)	! block 1
	ret
o_param_a.2597:
	lw	t0, 16(t0)	! block 1
	flw	f0, 0(t0)	! block 1
	ret
o_param_b.2599:
	lw	t0, 16(t0)	! block 1
	flw	f0, 4(t0)	! block 1
	ret
o_param_c.2601:
	lw	t0, 16(t0)	! block 1
	flw	f0, 8(t0)	! block 1
	ret
o_param_abc.2603:
	lw	t0, 16(t0)	! block 1
	ret
o_param_x.2605:
	lw	t0, 20(t0)	! block 1
	flw	f0, 0(t0)	! block 1
	ret
o_param_y.2607:
	lw	t0, 20(t0)	! block 1
	flw	f0, 4(t0)	! block 1
	ret
o_param_z.2609:
	lw	t0, 20(t0)	! block 1
	flw	f0, 8(t0)	! block 1
	ret
o_diffuse.2611:
	lw	t0, 28(t0)	! block 1
	flw	f0, 0(t0)	! block 1
	ret
o_hilight.2613:
	lw	t0, 28(t0)	! block 1
	flw	f0, 4(t0)	! block 1
	ret
o_color_red.2615:
	lw	t0, 32(t0)	! block 1
	flw	f0, 0(t0)	! block 1
	ret
o_color_green.2617:
	lw	t0, 32(t0)	! block 1
	flw	f0, 4(t0)	! block 1
	ret
o_color_blue.2619:
	lw	t0, 32(t0)	! block 1
	flw	f0, 8(t0)	! block 1
	ret
o_param_r1.2621:
	lw	t0, 36(t0)	! block 1
	flw	f0, 0(t0)	! block 1
	ret
o_param_r2.2623:
	lw	t0, 36(t0)	! block 1
	flw	f0, 4(t0)	! block 1
	ret
o_param_r3.2625:
	lw	t0, 36(t0)	! block 1
	flw	f0, 8(t0)	! block 1
	ret
o_param_ctbl.2627:
	lw	t0, 40(t0)	! block 1
	ret
p_rgb.2629:
	lw	t0, 0(t0)	! block 1
	ret
p_intersection_points.2631:
	lw	t0, 4(t0)	! block 1
	ret
p_surface_ids.2633:
	lw	t0, 8(t0)	! block 1
	ret
p_calc_diffuse.2635:
	lw	t0, 12(t0)	! block 1
	ret
p_energy.2637:
	lw	t0, 16(t0)	! block 1
	ret
p_received_ray_20percent.2639:
	lw	t0, 20(t0)	! block 1
	ret
p_group_id.2641:
	lw	t0, 24(t0)	! block 1
	lw	t0, 0(t0)	! block 1
	ret
p_set_group_id.2643:
	lw	t0, 24(t0)	! block 1
	sw	t1, 0(t0)	! block 1
	ret
p_nvectors.2646:
	lw	t0, 28(t0)	! block 1
	ret
d_vec.2648:
	lw	t0, 0(t0)	! block 1
	ret
d_const.2650:
	lw	t0, 4(t0)	! block 1
	ret
r_surface_id.2652:
	lw	t0, 0(t0)	! block 1
	ret
r_dvec.2654:
	lw	t0, 4(t0)	! block 1
	ret
r_bright.2656:
	flw	f0, 8(t0)	! block 1
	ret
rad.2658:
	la	tmp, l.6435	
	flw	f1, 0(tmp)	! block 1
	fmul	f0, f0, f1	! block 1
	ret
read_screen_settings.2660:
	read_float	f0	! block 1
	la	t0, screen.2480	
	fsw	f0, 0(t0)	! block 1
	read_float	f0	! block 1
	la	t0, screen.2480	
	fsw	f0, 4(t0)	! block 1
	read_float	f0	! block 1
	la	t0, screen.2480	
	fsw	f0, 8(t0)	! block 1
	read_float	f0	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, rad.2658	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	fsw	f0, -4(sp)	! block 1
	flw	f0, -4(sp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, cos.2533	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	fsw	f0, -8(sp)	! block 1
	flw	f0, -4(sp)	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, sin.2525	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	fsw	f0, -12(sp)	! block 1
	read_float	f0	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, rad.2658	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	fsw	f0, -16(sp)	! block 1
	flw	f0, -16(sp)	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, cos.2533	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	fsw	f0, -20(sp)	! block 1
	flw	f0, -16(sp)	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, sin.2525	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	flw	f1, -8(sp)	! block 1
	fmul	f1, f1, f0	! block 1
	la	tmp, l.6448	
	flw	f2, 0(tmp)	! block 1
	fmul	f1, f1, f2	! block 1
	la	t0, screenz_dir.2502	
	fsw	f1, 0(t0)	! block 1
	la	tmp, l.6451	
	flw	f1, 0(tmp)	! block 1
	flw	f2, -12(sp)	! block 1
	fmul	f1, f1, f2	! block 1
	la	t0, screenz_dir.2502	
	fsw	f1, 4(t0)	! block 1
	flw	f2, -20(sp)	! block 1
	flw	f1, -8(sp)	! block 1
	fmul	f1, f1, f2	! block 1
	la	tmp, l.6448	
	flw	f2, 0(tmp)	! block 1
	fmul	f1, f1, f2	! block 1
	la	t0, screenz_dir.2502	
	fsw	f1, 8(t0)	! block 1
	la	t0, screenx_dir.2500	
	flw	f1, -20(sp)	! block 1
	fsw	f1, 0(t0)	! block 1
	la	tmp, l.6278	
	flw	f1, 0(tmp)	! block 1
	la	t0, screenx_dir.2500	
	fsw	f1, 4(t0)	! block 1
	fneg	f1, f0	! block 1
	la	t0, screenx_dir.2500	
	fsw	f1, 8(t0)	! block 1
	flw	f1, -12(sp)	! block 1
	fneg	f1, f1	! block 1
	fmul	f0, f1, f0	! block 1
	la	t0, screeny_dir.2501	
	fsw	f0, 0(t0)	! block 1
	flw	f0, -8(sp)	! block 1
	fneg	f0, f0	! block 1
	la	t0, screeny_dir.2501	
	fsw	f0, 4(t0)	! block 1
	flw	f0, -12(sp)	! block 1
	fneg	f0, f0	! block 1
	flw	f1, -20(sp)	! block 1
	fmul	f0, f0, f1	! block 1
	la	t0, screeny_dir.2501	
	fsw	f0, 8(t0)	! block 1
	la	t0, screen.2480	
	flw	f0, 0(t0)	! block 1
	la	t0, screenz_dir.2502	
	flw	f1, 0(t0)	! block 1
	fsub	f0, f0, f1	! block 1
	la	t0, viewpoint.2481	
	fsw	f0, 0(t0)	! block 1
	la	t0, screen.2480	
	flw	f0, 4(t0)	! block 1
	la	t0, screenz_dir.2502	
	flw	f1, 4(t0)	! block 1
	fsub	f0, f0, f1	! block 1
	la	t0, viewpoint.2481	
	fsw	f0, 4(t0)	! block 1
	la	t0, screen.2480	
	flw	f0, 8(t0)	! block 1
	la	t0, screenz_dir.2502	
	flw	f1, 8(t0)	! block 1
	fsub	f0, f0, f1	! block 1
	la	t0, viewpoint.2481	
	fsw	f0, 8(t0)	! block 1
	ret
read_light.2662:
	read_int	t0	! block 1
	read_float	f0	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, rad.2658	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	fsw	f0, -4(sp)	! block 1
	flw	f0, -4(sp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, sin.2525	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	fneg	f0, f0	! block 1
	la	t0, light.2482	
	fsw	f0, 4(t0)	! block 1
	read_float	f0	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, rad.2658	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	fsw	f0, -8(sp)	! block 1
	flw	f0, -4(sp)	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, cos.2533	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	fsw	f0, -12(sp)	! block 1
	flw	f0, -8(sp)	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, sin.2525	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	flw	f1, -12(sp)	! block 1
	fmul	f0, f1, f0	! block 1
	la	t0, light.2482	
	fsw	f0, 0(t0)	! block 1
	flw	f0, -8(sp)	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, cos.2533	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	flw	f1, -12(sp)	! block 1
	fmul	f0, f1, f0	! block 1
	la	t0, light.2482	
	fsw	f0, 8(t0)	! block 1
	read_float	f0	! block 1
	la	t0, beam.2483	
	fsw	f0, 0(t0)	! block 1
	ret
rotate_quadratic_matrix.2664:
	sw	t0, -4(sp)	! block 1
	sw	t1, -8(sp)	! block 1
	lw	t0, -8(sp)	! block 1
	flw	f0, 0(t0)	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, cos.2533	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	fsw	f0, -12(sp)	! block 1
	lw	t0, -8(sp)	! block 1
	flw	f0, 0(t0)	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, sin.2525	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	fsw	f0, -16(sp)	! block 1
	lw	t0, -8(sp)	! block 1
	flw	f0, 4(t0)	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, cos.2533	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	fsw	f0, -20(sp)	! block 1
	lw	t0, -8(sp)	! block 1
	flw	f0, 4(t0)	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, sin.2525	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	fsw	f0, -24(sp)	! block 1
	lw	t0, -8(sp)	! block 1
	flw	f0, 8(t0)	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, cos.2533	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	fsw	f0, -28(sp)	! block 1
	lw	t0, -8(sp)	! block 1
	flw	f0, 8(t0)	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, sin.2525	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	flw	f2, -28(sp)	! block 1
	flw	f1, -20(sp)	! block 1
	fmul	f4, f1, f2	! block 1
	flw	f2, -24(sp)	! block 1
	flw	f1, -16(sp)	! block 1
	fmul	f3, f1, f2	! block 1
	flw	f1, -28(sp)	! block 1
	fmul	f1, f3, f1	! block 1
	flw	f2, -12(sp)	! block 1
	fmul	f2, f2, f0	! block 1
	fsub	f6, f1, f2	! block 1
	flw	f2, -24(sp)	! block 1
	flw	f1, -12(sp)	! block 1
	fmul	f5, f1, f2	! block 1
	flw	f1, -28(sp)	! block 1
	fmul	f1, f5, f1	! block 1
	flw	f2, -16(sp)	! block 1
	fmul	f2, f2, f0	! block 1
	fadd	f7, f1, f2	! block 1
	flw	f1, -20(sp)	! block 1
	fmul	f8, f1, f0	! block 1
	fmul	f1, f3, f0	! block 1
	flw	f3, -28(sp)	! block 1
	flw	f2, -12(sp)	! block 1
	fmul	f2, f2, f3	! block 1
	fadd	f10, f1, f2	! block 1
	fmul	f0, f5, f0	! block 1
	flw	f2, -16(sp)	! block 1
	flw	f1, -28(sp)	! block 1
	fmul	f1, f1, f2	! block 1
	fsub	f9, f0, f1	! block 1
	flw	f0, -24(sp)	! block 1
	fneg	f11, f0	! block 1
	flw	f1, -16(sp)	! block 1
	flw	f0, -20(sp)	! block 1
	fmul	f12, f0, f1	! block 1
	flw	f1, -20(sp)	! block 1
	flw	f0, -12(sp)	! block 1
	fmul	f13, f0, f1	! block 1
	lw	t0, -4(sp)	! block 1
	flw	f2, 0(t0)	! block 1
	lw	t0, -4(sp)	! block 1
	flw	f3, 4(t0)	! block 1
	lw	t0, -4(sp)	! block 1
	flw	f5, 8(t0)	! block 1
	fsqr	f0, f4	! block 1
	fmul	f0, f0, f2	! block 1
	fsqr	f1, f8	! block 1
	fmul	f1, f1, f3	! block 1
	fadd	f0, f0, f1	! block 1
	fsqr	f1, f11	! block 1
	fmul	f1, f1, f5	! block 1
	fadd	f0, f0, f1	! block 1
	lw	t0, -4(sp)	! block 1
	fsw	f0, 0(t0)	! block 1
	fsqr	f0, f6	! block 1
	fmul	f0, f0, f2	! block 1
	fsqr	f1, f10	! block 1
	fmul	f1, f1, f3	! block 1
	fadd	f0, f0, f1	! block 1
	fsqr	f1, f12	! block 1
	fmul	f1, f1, f5	! block 1
	fadd	f0, f0, f1	! block 1
	lw	t0, -4(sp)	! block 1
	fsw	f0, 4(t0)	! block 1
	fsqr	f0, f7	! block 1
	fmul	f0, f0, f2	! block 1
	fsqr	f1, f9	! block 1
	fmul	f1, f1, f3	! block 1
	fadd	f0, f0, f1	! block 1
	fsqr	f1, f13	! block 1
	fmul	f1, f1, f5	! block 1
	fadd	f0, f0, f1	! block 1
	lw	t0, -4(sp)	! block 1
	fsw	f0, 8(t0)	! block 1
	la	tmp, l.6257	
	flw	f14, 0(tmp)	! block 1
	fmul	f0, f2, f6	! block 1
	fmul	f0, f0, f7	! block 1
	fmul	f1, f3, f10	! block 1
	fmul	f1, f1, f9	! block 1
	fadd	f0, f0, f1	! block 1
	fmul	f1, f5, f12	! block 1
	fmul	f1, f1, f13	! block 1
	fadd	f0, f0, f1	! block 1
	fmul	f0, f14, f0	! block 1
	lw	t0, -8(sp)	! block 1
	fsw	f0, 0(t0)	! block 1
	la	tmp, l.6257	
	flw	f14, 0(tmp)	! block 1
	fmul	f0, f2, f4	! block 1
	fmul	f0, f0, f7	! block 1
	fmul	f1, f3, f8	! block 1
	fmul	f1, f1, f9	! block 1
	fadd	f0, f0, f1	! block 1
	fmul	f1, f5, f11	! block 1
	fmul	f1, f1, f13	! block 1
	fadd	f0, f0, f1	! block 1
	fmul	f0, f14, f0	! block 1
	lw	t0, -8(sp)	! block 1
	fsw	f0, 4(t0)	! block 1
	la	tmp, l.6257	
	flw	f7, 0(tmp)	! block 1
	fmul	f0, f2, f4	! block 1
	fmul	f0, f0, f6	! block 1
	fmul	f1, f3, f8	! block 1
	fmul	f1, f1, f10	! block 1
	fadd	f0, f0, f1	! block 1
	fmul	f1, f5, f11	! block 1
	fmul	f1, f1, f12	! block 1
	fadd	f0, f0, f1	! block 1
	fmul	f0, f7, f0	! block 1
	lw	t0, -8(sp)	! block 1
	fsw	f0, 8(t0)	! block 1
	ret
read_nth_object.2667:
	sw	t0, -4(sp)	! block 1
	read_int	t0	! block 1
	sw	t0, -8(sp)	! block 1
	li	t0, -1	! block 1
	lw	t1, -8(sp)	! block 1
	bne	t1, t0, beq_else.10912	
	li	t0, 0	! block 2
	ret
beq_else.10912:
	read_int	t0	! block 3
	sw	t0, -12(sp)	! block 3
	read_int	t0	! block 3
	sw	t0, -16(sp)	! block 3
	read_int	t0	! block 3
	sw	t0, -20(sp)	! block 3
	li	t0, 3	! block 3
	la	tmp, l.6278	
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 24	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 24	! block 3
	sw	t0, -24(sp)	! block 3
	read_float	f0	! block 3
	lw	t0, -24(sp)	! block 3
	fsw	f0, 0(t0)	! block 3
	read_float	f0	! block 3
	lw	t0, -24(sp)	! block 3
	fsw	f0, 4(t0)	! block 3
	read_float	f0	! block 3
	lw	t0, -24(sp)	! block 3
	fsw	f0, 8(t0)	! block 3
	li	t0, 3	! block 3
	la	tmp, l.6278	
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 32	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 32	! block 3
	sw	t0, -28(sp)	! block 3
	read_float	f0	! block 3
	lw	t0, -28(sp)	! block 3
	fsw	f0, 0(t0)	! block 3
	read_float	f0	! block 3
	lw	t0, -28(sp)	! block 3
	fsw	f0, 4(t0)	! block 3
	read_float	f0	! block 3
	lw	t0, -28(sp)	! block 3
	fsw	f0, 8(t0)	! block 3
	read_float	f0	! block 3
	fisneg	t0, f0	! block 3
	sw	t0, -32(sp)	! block 3
	li	t0, 2	! block 3
	la	tmp, l.6278	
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
	li	t0, 3	! block 3
	la	tmp, l.6278	
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
	sw	t0, -40(sp)	! block 3
	read_float	f0	! block 3
	lw	t0, -40(sp)	! block 3
	fsw	f0, 0(t0)	! block 3
	read_float	f0	! block 3
	lw	t0, -40(sp)	! block 3
	fsw	f0, 4(t0)	! block 3
	read_float	f0	! block 3
	lw	t0, -40(sp)	! block 3
	fsw	f0, 8(t0)	! block 3
	li	t0, 3	! block 3
	la	tmp, l.6278	
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 48	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 48	! block 3
	sw	t0, -44(sp)	! block 3
	lw	t0, -20(sp)	! block 3
	bne	t0, zero, beq_else.10913	
	jal	zero, beq_cont.10914	
beq_else.10913:
	read_float	f0	! block 5
	subi	sp, sp, 48	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, rad.2658	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 48	! block 5
	lw	t0, -44(sp)	! block 5
	fsw	f0, 0(t0)	! block 5
	read_float	f0	! block 5
	subi	sp, sp, 48	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, rad.2658	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 48	! block 5
	lw	t0, -44(sp)	! block 5
	fsw	f0, 4(t0)	! block 5
	read_float	f0	! block 5
	subi	sp, sp, 48	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, rad.2658	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 48	! block 5
	lw	t0, -44(sp)	! block 5
	fsw	f0, 8(t0)	! block 5
beq_cont.10914:
	li	t0, 2	! block 6
	lw	t1, -12(sp)	! block 6
	bne	t1, t0, beq_else.10915	
	li	t0, 1	! block 7
	sw	t0, -48(sp)	! block 7
	jal	zero, beq_cont.10916	
beq_else.10915:
	lw	t0, -32(sp)	! block 8
	sw	t0, -48(sp)	! block 8
beq_cont.10916:
	li	t0, 4	! block 9
	la	tmp, l.6278	
	flw	f0, 0(tmp)	! block 9
	subi	sp, sp, 56	! block 9
	sw	ra, 0(sp)	! block 9
	jal	ra, min_caml_create_float_array	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 56	! block 9
	mv	t1, hp	! block 9
	addi	hp, hp, 48	! block 9
	sw	t0, 40(t1)	! block 9
	lw	t0, -44(sp)	! block 9
	sw	t0, 36(t1)	! block 9
	lw	t0, -40(sp)	! block 9
	sw	t0, 32(t1)	! block 9
	lw	t0, -36(sp)	! block 9
	sw	t0, 28(t1)	! block 9
	lw	t0, -48(sp)	! block 9
	sw	t0, 24(t1)	! block 9
	lw	t0, -28(sp)	! block 9
	sw	t0, 20(t1)	! block 9
	lw	t0, -24(sp)	! block 9
	sw	t0, 16(t1)	! block 9
	lw	t0, -20(sp)	! block 9
	sw	t0, 12(t1)	! block 9
	lw	t0, -16(sp)	! block 9
	sw	t0, 8(t1)	! block 9
	lw	t0, -12(sp)	! block 9
	sw	t0, 4(t1)	! block 9
	lw	t0, -8(sp)	! block 9
	sw	t0, 0(t1)	! block 9
	la	t2, objects.2479	
	lw	t0, -4(sp)	! block 9
	slli	t0, t0, 2	! block 9
	add	t0, t2, t0	! block 9
	sw	t1, 0(t0)	! block 9
	li	t0, 3	! block 9
	lw	t1, -12(sp)	! block 9
	bne	t1, t0, beq_else.10917	
	lw	t0, -24(sp)	! block 10
	flw	f0, 0(t0)	! block 10
	fsw	f0, -52(sp)	! block 10
	flw	f0, -52(sp)	! block 10
	fiszero	t0, f0	! block 10
	bne	t0, zero, beq_else.10919	
	flw	f0, -52(sp)	! block 12
	subi	sp, sp, 56	! block 12
	sw	ra, 0(sp)	! block 12
	jal	ra, sgn.2541	! block 12
	lw	ra, 0(sp)	! block 12
	addi	sp, sp, 56	! block 12
	flw	f1, -52(sp)	! block 12
	fsqr	f1, f1	! block 12
	finv	f1, f1	! block 12
	fmul	f0, f0, f1	! block 12
	jal	zero, beq_cont.10920	
beq_else.10919:
	la	tmp, l.6278	
	flw	f0, 0(tmp)	! block 13
beq_cont.10920:
	lw	t0, -24(sp)	! block 14
	fsw	f0, 0(t0)	! block 14
	lw	t0, -24(sp)	! block 14
	flw	f0, 4(t0)	! block 14
	fsw	f0, -56(sp)	! block 14
	flw	f0, -56(sp)	! block 14
	fiszero	t0, f0	! block 14
	bne	t0, zero, beq_else.10921	
	flw	f0, -56(sp)	! block 15
	subi	sp, sp, 64	! block 15
	sw	ra, 0(sp)	! block 15
	jal	ra, sgn.2541	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 64	! block 15
	flw	f1, -56(sp)	! block 15
	fsqr	f1, f1	! block 15
	finv	f1, f1	! block 15
	fmul	f0, f0, f1	! block 15
	jal	zero, beq_cont.10922	
beq_else.10921:
	la	tmp, l.6278	
	flw	f0, 0(tmp)	! block 16
beq_cont.10922:
	lw	t0, -24(sp)	! block 17
	fsw	f0, 4(t0)	! block 17
	lw	t0, -24(sp)	! block 17
	flw	f0, 8(t0)	! block 17
	fsw	f0, -60(sp)	! block 17
	flw	f0, -60(sp)	! block 17
	fiszero	t0, f0	! block 17
	bne	t0, zero, beq_else.10923	
	flw	f0, -60(sp)	! block 18
	subi	sp, sp, 64	! block 18
	sw	ra, 0(sp)	! block 18
	jal	ra, sgn.2541	! block 18
	lw	ra, 0(sp)	! block 18
	addi	sp, sp, 64	! block 18
	flw	f1, -60(sp)	! block 18
	fsqr	f1, f1	! block 18
	finv	f1, f1	! block 18
	fmul	f0, f0, f1	! block 18
	jal	zero, beq_cont.10924	
beq_else.10923:
	la	tmp, l.6278	
	flw	f0, 0(tmp)	! block 19
beq_cont.10924:
	lw	t0, -24(sp)	! block 20
	fsw	f0, 8(t0)	! block 20
	jal	zero, beq_cont.10918	
beq_else.10917:
	li	t0, 2	! block 11
	lw	t1, -12(sp)	! block 11
	bne	t1, t0, beq_else.10925	
	lw	t0, -32(sp)	! block 21
	xori	t1, t0, 1	! block 21
	lw	t0, -24(sp)	! block 21
	subi	sp, sp, 64	! block 21
	sw	ra, 0(sp)	! block 21
	jal	ra, vecunit_sgn.2562	! block 21
	lw	ra, 0(sp)	! block 21
	addi	sp, sp, 64	! block 21
	jal	zero, beq_cont.10926	
beq_else.10925:
beq_cont.10926:
beq_cont.10918:
	lw	t0, -20(sp)	! block 24
	bne	t0, zero, beq_else.10927	
	jal	zero, beq_cont.10928	
beq_else.10927:
	lw	t0, -24(sp)	! block 26
	lw	t1, -44(sp)	! block 26
	subi	sp, sp, 64	! block 26
	sw	ra, 0(sp)	! block 26
	jal	ra, rotate_quadratic_matrix.2664	! block 26
	lw	ra, 0(sp)	! block 26
	addi	sp, sp, 64	! block 26
beq_cont.10928:
	li	t0, 1	! block 27
	ret
read_object.2669:
	sw	t0, -4(sp)	! block 1
loop.6580:
	li	t0, 60	! block 2
	lw	t1, -4(sp)	! block 2
	blt	t1, t0, bge_else.10929	
	ret
bge_else.10929:
	lw	t0, -4(sp)	! block 4
	subi	sp, sp, 8	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, read_nth_object.2667	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 8	! block 4
	bne	t0, zero, beq_else.10930	
	la	t0, n_objects.2478	
	lw	t1, -4(sp)	! block 5
	sw	t1, 0(t0)	! block 5
	ret
beq_else.10930:
	lw	t0, -4(sp)	! block 6
	addi	t0, t0, 1	! block 6
	sw	t0, -4(sp)	! block 6
	beq zero, zero, 	loop.6580
read_all_object.2671:
	mv	t0, zero	! block 1
	jal	zero, read_object.2669	! block 1
read_net_item.2673:
	sw	t0, -4(sp)	! block 1
	read_int	t0	! block 1
	sw	t0, -8(sp)	! block 1
	li	t1, -1	! block 1
	lw	t0, -8(sp)	! block 1
	bne	t0, t1, beq_else.10931	
	lw	t0, -4(sp)	! block 2
	addi	t0, t0, 1	! block 2
	jal	zero, min_caml_create_array	! block 2
beq_else.10931:
	lw	t0, -4(sp)	! block 3
	addi	t0, t0, 1	! block 3
	subi	sp, sp, 16	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, read_net_item.2673	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 16	! block 3
	lw	t1, -4(sp)	! block 3
	slli	t1, t1, 2	! block 3
	add	t2, t0, t1	! block 3
	lw	t1, -8(sp)	! block 3
	sw	t1, 0(t2)	! block 3
	ret
read_or_network.2675:
	sw	t0, -4(sp)	! block 1
	mv	t0, zero	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, read_net_item.2673	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	sw	t0, -8(sp)	! block 1
	lw	t0, -8(sp)	! block 1
	lw	t0, 0(t0)	! block 1
	li	t1, -1	! block 1
	bne	t0, t1, beq_else.10932	
	lw	t0, -4(sp)	! block 2
	addi	t0, t0, 1	! block 2
	lw	t1, -8(sp)	! block 2
	jal	zero, min_caml_create_array	! block 2
beq_else.10932:
	lw	t0, -4(sp)	! block 3
	addi	t0, t0, 1	! block 3
	subi	sp, sp, 16	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, read_or_network.2675	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 16	! block 3
	lw	t1, -4(sp)	! block 3
	slli	t1, t1, 2	! block 3
	add	t2, t0, t1	! block 3
	lw	t1, -8(sp)	! block 3
	sw	t1, 0(t2)	! block 3
	ret
read_and_network.2677:
	sw	t0, -4(sp)	! block 1
loop.6596:
	mv	t0, zero	! block 2
	subi	sp, sp, 8	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, read_net_item.2673	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 8	! block 2
	lw	t1, 0(t0)	! block 2
	li	t2, -1	! block 2
	bne	t1, t2, beq_else.10933	
	ret
beq_else.10933:
	la	t2, and_net.2484	
	lw	t1, -4(sp)	! block 4
	slli	t1, t1, 2	! block 4
	add	t1, t2, t1	! block 4
	sw	t0, 0(t1)	! block 4
	lw	t0, -4(sp)	! block 4
	addi	t0, t0, 1	! block 4
	sw	t0, -4(sp)	! block 4
	beq zero, zero, 	loop.6596
read_parameter.2679:
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, read_screen_settings.2660	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, read_light.2662	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, read_all_object.2671	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	mv	t0, zero	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, read_and_network.2677	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	mv	t0, zero	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, read_or_network.2675	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	la	t1, or_net.2485	
	sw	t0, 0(t1)	! block 1
	ret
solver_rect_surface.2681:
	sw	t0, -4(sp)	! block 1
	sw	t1, -8(sp)	! block 1
	sw	t2, -12(sp)	! block 1
	sw	t3, -16(sp)	! block 1
	sw	t4, -20(sp)	! block 1
	fsw	f0, -24(sp)	! block 1
	fsw	f1, -28(sp)	! block 1
	fsw	f2, -32(sp)	! block 1
	lw	t0, -12(sp)	! block 1
	slli	t1, t0, 2	! block 1
	lw	t0, -8(sp)	! block 1
	add	t0, t0, t1	! block 1
	flw	f0, 0(t0)	! block 1
	fiszero	t0, f0	! block 1
	bne	t0, zero, beq_else.10934	
	lw	t0, -4(sp)	! block 2
	subi	sp, sp, 40	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, o_param_abc.2603	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 40	! block 2
	sw	t0, -36(sp)	! block 2
	lw	t0, -4(sp)	! block 2
	subi	sp, sp, 40	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, o_isinvert.2593	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 40	! block 2
	lw	t1, -12(sp)	! block 2
	slli	t2, t1, 2	! block 2
	lw	t1, -8(sp)	! block 2
	add	t1, t1, t2	! block 2
	flw	f0, 0(t1)	! block 2
	fisneg	t1, f0	! block 2
	xor	t0, t0, t1	! block 2
	lw	t1, -12(sp)	! block 2
	slli	t2, t1, 2	! block 2
	lw	t1, -36(sp)	! block 2
	add	t1, t1, t2	! block 2
	flw	f0, 0(t1)	! block 2
	subi	sp, sp, 40	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, fneg_cond.2543	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 40	! block 2
	flw	f1, -24(sp)	! block 2
	fsub	f0, f0, f1	! block 2
	lw	t0, -12(sp)	! block 2
	slli	t1, t0, 2	! block 2
	lw	t0, -8(sp)	! block 2
	add	t0, t0, t1	! block 2
	flw	f1, 0(t0)	! block 2
	finv	f1, f1	! block 2
	fmul	f2, f0, f1	! block 2
	lw	t0, -16(sp)	! block 2
	slli	t1, t0, 2	! block 2
	lw	t0, -8(sp)	! block 2
	add	t0, t0, t1	! block 2
	flw	f0, 0(t0)	! block 2
	fmul	f0, f0, f2	! block 2
	flw	f1, -28(sp)	! block 2
	fadd	f0, f0, f1	! block 2
	fabs	f0, f0	! block 2
	lw	t0, -16(sp)	! block 2
	slli	t1, t0, 2	! block 2
	lw	t0, -36(sp)	! block 2
	add	t0, t0, t1	! block 2
	flw	f1, 0(t0)	! block 2
	fless	t0, f0, f1	! block 2
	bne	t0, zero, beq_else.10935	
	li	t0, 0	! block 4
	ret
beq_else.10935:
	lw	t0, -20(sp)	! block 5
	slli	t1, t0, 2	! block 5
	lw	t0, -8(sp)	! block 5
	add	t0, t0, t1	! block 5
	flw	f0, 0(t0)	! block 5
	fmul	f0, f0, f2	! block 5
	flw	f1, -32(sp)	! block 5
	fadd	f0, f0, f1	! block 5
	fabs	f0, f0	! block 5
	lw	t0, -20(sp)	! block 5
	slli	t1, t0, 2	! block 5
	lw	t0, -36(sp)	! block 5
	add	t0, t0, t1	! block 5
	flw	f1, 0(t0)	! block 5
	fless	t0, f0, f1	! block 5
	bne	t0, zero, beq_else.10936	
	li	t0, 0	! block 6
	ret
beq_else.10936:
	la	t0, solver_dist.2486	
	fsw	f2, 0(t0)	! block 7
	li	t0, 1	! block 7
	ret
beq_else.10934:
	li	t0, 0	! block 3
	ret
solver_rect.2690:
	sw	t0, -4(sp)	! block 1
	sw	t1, -8(sp)	! block 1
	fsw	f0, -12(sp)	! block 1
	fsw	f1, -16(sp)	! block 1
	fsw	f2, -20(sp)	! block 1
	li	t3, 1	! block 1
	li	t4, 2	! block 1
	lw	t0, -4(sp)	! block 1
	lw	t1, -8(sp)	! block 1
	mv	t2, zero	! block 1
	flw	f0, -12(sp)	! block 1
	flw	f1, -16(sp)	! block 1
	flw	f2, -20(sp)	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, solver_rect_surface.2681	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	li	t4, 0	! block 1
	bne	t0, zero, beq_else.10937	
	li	t2, 1	! block 2
	li	t3, 2	! block 2
	lw	t0, -4(sp)	! block 2
	lw	t1, -8(sp)	! block 2
	flw	f0, -16(sp)	! block 2
	flw	f1, -20(sp)	! block 2
	flw	f2, -12(sp)	! block 2
	subi	sp, sp, 24	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, solver_rect_surface.2681	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 24	! block 2
	li	t3, 0	! block 2
	bne	t0, zero, beq_else.10938	
	li	t2, 2	! block 4
	li	t4, 1	! block 4
	lw	t0, -4(sp)	! block 4
	lw	t1, -8(sp)	! block 4
	flw	f0, -20(sp)	! block 4
	flw	f1, -12(sp)	! block 4
	flw	f2, -16(sp)	! block 4
	subi	sp, sp, 24	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, solver_rect_surface.2681	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 24	! block 4
	bne	t0, zero, beq_else.10939	
	li	t0, 0	! block 6
	ret
beq_else.10939:
	li	t0, 3	! block 7
	ret
beq_else.10938:
	li	t0, 2	! block 5
	ret
beq_else.10937:
	li	t0, 1	! block 3
	ret
solver_surface.2696:
	sw	t1, -4(sp)	! block 1
	fsw	f0, -8(sp)	! block 1
	fsw	f1, -12(sp)	! block 1
	fsw	f2, -16(sp)	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_abc.2603	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	sw	t0, -20(sp)	! block 1
	lw	t0, -4(sp)	! block 1
	lw	t1, -20(sp)	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, veciprod.2565	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	fsw	f0, -24(sp)	! block 1
	flw	f0, -24(sp)	! block 1
	fispos	t0, f0	! block 1
	bne	t0, zero, beq_else.10940	
	li	t0, 0	! block 2
	ret
beq_else.10940:
	lw	t0, -20(sp)	! block 3
	flw	f0, -8(sp)	! block 3
	flw	f1, -12(sp)	! block 3
	flw	f2, -16(sp)	! block 3
	subi	sp, sp, 32	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, veciprod2.2568	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 32	! block 3
	fneg	f0, f0	! block 3
	flw	f1, -24(sp)	! block 3
	finv	f1, f1	! block 3
	fmul	f0, f0, f1	! block 3
	la	t0, solver_dist.2486	
	fsw	f0, 0(t0)	! block 3
	li	t0, 1	! block 3
	ret
quadratic.2702:
	sw	t0, -4(sp)	! block 1
	fsw	f0, -8(sp)	! block 1
	fsw	f1, -12(sp)	! block 1
	fsw	f2, -16(sp)	! block 1
	flw	f0, -8(sp)	! block 1
	fsqr	f0, f0	! block 1
	fsw	f0, -20(sp)	! block 1
	lw	t0, -4(sp)	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_a.2597	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	flw	f1, -20(sp)	! block 1
	fmul	f0, f1, f0	! block 1
	fsw	f0, -24(sp)	! block 1
	flw	f0, -12(sp)	! block 1
	fsqr	f0, f0	! block 1
	fsw	f0, -28(sp)	! block 1
	lw	t0, -4(sp)	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_b.2599	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	flw	f1, -28(sp)	! block 1
	fmul	f0, f1, f0	! block 1
	flw	f1, -24(sp)	! block 1
	fadd	f0, f1, f0	! block 1
	fsw	f0, -32(sp)	! block 1
	flw	f0, -16(sp)	! block 1
	fsqr	f0, f0	! block 1
	fsw	f0, -36(sp)	! block 1
	lw	t0, -4(sp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_c.2601	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	flw	f1, -36(sp)	! block 1
	fmul	f0, f1, f0	! block 1
	flw	f1, -32(sp)	! block 1
	fadd	f0, f1, f0	! block 1
	fsw	f0, -40(sp)	! block 1
	lw	t0, -4(sp)	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_isrot.2595	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	bne	t0, zero, beq_else.10941	
	flw	f0, -40(sp)	! block 2
	ret
beq_else.10941:
	flw	f1, -16(sp)	! block 3
	flw	f0, -12(sp)	! block 3
	fmul	f0, f0, f1	! block 3
	fsw	f0, -44(sp)	! block 3
	lw	t0, -4(sp)	! block 3
	subi	sp, sp, 48	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_r1.2621	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 48	! block 3
	flw	f1, -44(sp)	! block 3
	fmul	f0, f1, f0	! block 3
	flw	f1, -40(sp)	! block 3
	fadd	f0, f0, f1	! block 3
	fsw	f0, -48(sp)	! block 3
	flw	f1, -16(sp)	! block 3
	flw	f0, -8(sp)	! block 3
	fmul	f0, f0, f1	! block 3
	fsw	f0, -52(sp)	! block 3
	lw	t0, -4(sp)	! block 3
	subi	sp, sp, 56	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_r2.2623	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 56	! block 3
	flw	f1, -52(sp)	! block 3
	fmul	f0, f1, f0	! block 3
	flw	f1, -48(sp)	! block 3
	fadd	f0, f1, f0	! block 3
	fsw	f0, -56(sp)	! block 3
	flw	f1, -12(sp)	! block 3
	flw	f0, -8(sp)	! block 3
	fmul	f0, f0, f1	! block 3
	fsw	f0, -60(sp)	! block 3
	lw	t0, -4(sp)	! block 3
	subi	sp, sp, 64	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_r3.2625	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 64	! block 3
	flw	f1, -60(sp)	! block 3
	fmul	f0, f1, f0	! block 3
	flw	f1, -56(sp)	! block 3
	fadd	f0, f1, f0	! block 3
	ret
bilinear.2707:
	sw	t0, -4(sp)	! block 1
	fsw	f0, -8(sp)	! block 1
	fsw	f1, -12(sp)	! block 1
	fsw	f2, -16(sp)	! block 1
	fsw	f3, -20(sp)	! block 1
	fsw	f4, -24(sp)	! block 1
	fsw	f5, -28(sp)	! block 1
	flw	f1, -20(sp)	! block 1
	flw	f0, -8(sp)	! block 1
	fmul	f0, f0, f1	! block 1
	fsw	f0, -32(sp)	! block 1
	lw	t0, -4(sp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_a.2597	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	flw	f1, -32(sp)	! block 1
	fmul	f0, f1, f0	! block 1
	fsw	f0, -36(sp)	! block 1
	flw	f1, -24(sp)	! block 1
	flw	f0, -12(sp)	! block 1
	fmul	f0, f0, f1	! block 1
	fsw	f0, -40(sp)	! block 1
	lw	t0, -4(sp)	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_b.2599	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	flw	f1, -40(sp)	! block 1
	fmul	f0, f1, f0	! block 1
	flw	f1, -36(sp)	! block 1
	fadd	f0, f1, f0	! block 1
	fsw	f0, -44(sp)	! block 1
	flw	f1, -28(sp)	! block 1
	flw	f0, -16(sp)	! block 1
	fmul	f0, f0, f1	! block 1
	fsw	f0, -48(sp)	! block 1
	lw	t0, -4(sp)	! block 1
	subi	sp, sp, 56	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_c.2601	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 56	! block 1
	flw	f1, -48(sp)	! block 1
	fmul	f0, f1, f0	! block 1
	flw	f1, -44(sp)	! block 1
	fadd	f0, f1, f0	! block 1
	fsw	f0, -52(sp)	! block 1
	lw	t0, -4(sp)	! block 1
	subi	sp, sp, 56	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_isrot.2595	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 56	! block 1
	bne	t0, zero, beq_else.10942	
	flw	f0, -52(sp)	! block 2
	ret
beq_else.10942:
	flw	f1, -24(sp)	! block 3
	flw	f0, -16(sp)	! block 3
	fmul	f0, f0, f1	! block 3
	flw	f2, -28(sp)	! block 3
	flw	f1, -12(sp)	! block 3
	fmul	f1, f1, f2	! block 3
	fadd	f0, f0, f1	! block 3
	fsw	f0, -56(sp)	! block 3
	lw	t0, -4(sp)	! block 3
	subi	sp, sp, 64	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_r1.2621	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 64	! block 3
	flw	f1, -56(sp)	! block 3
	fmul	f0, f1, f0	! block 3
	fsw	f0, -60(sp)	! block 3
	flw	f1, -28(sp)	! block 3
	flw	f0, -8(sp)	! block 3
	fmul	f0, f0, f1	! block 3
	flw	f2, -20(sp)	! block 3
	flw	f1, -16(sp)	! block 3
	fmul	f1, f1, f2	! block 3
	fadd	f0, f0, f1	! block 3
	fsw	f0, -64(sp)	! block 3
	lw	t0, -4(sp)	! block 3
	subi	sp, sp, 72	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_r2.2623	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 72	! block 3
	flw	f1, -64(sp)	! block 3
	fmul	f0, f1, f0	! block 3
	flw	f1, -60(sp)	! block 3
	fadd	f0, f1, f0	! block 3
	fsw	f0, -68(sp)	! block 3
	flw	f1, -24(sp)	! block 3
	flw	f0, -8(sp)	! block 3
	fmul	f0, f0, f1	! block 3
	flw	f2, -20(sp)	! block 3
	flw	f1, -12(sp)	! block 3
	fmul	f1, f1, f2	! block 3
	fadd	f0, f0, f1	! block 3
	fsw	f0, -72(sp)	! block 3
	lw	t0, -4(sp)	! block 3
	subi	sp, sp, 80	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_r3.2625	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 80	! block 3
	flw	f1, -72(sp)	! block 3
	fmul	f0, f1, f0	! block 3
	flw	f1, -68(sp)	! block 3
	fadd	f0, f1, f0	! block 3
	fhalf	f0, f0	! block 3
	flw	f1, -52(sp)	! block 3
	fadd	f0, f1, f0	! block 3
	ret
solver_second.2715:
	sw	t0, -4(sp)	! block 1
	sw	t1, -8(sp)	! block 1
	fsw	f0, -12(sp)	! block 1
	fsw	f1, -16(sp)	! block 1
	fsw	f2, -20(sp)	! block 1
	lw	t0, -8(sp)	! block 1
	flw	f0, 0(t0)	! block 1
	lw	t0, -8(sp)	! block 1
	flw	f1, 4(t0)	! block 1
	lw	t0, -8(sp)	! block 1
	flw	f2, 8(t0)	! block 1
	lw	t0, -4(sp)	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, quadratic.2702	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	fsw	f0, -24(sp)	! block 1
	flw	f0, -24(sp)	! block 1
	fiszero	t0, f0	! block 1
	bne	t0, zero, beq_else.10943	
	lw	t0, -8(sp)	! block 2
	flw	f0, 0(t0)	! block 2
	lw	t0, -8(sp)	! block 2
	flw	f1, 4(t0)	! block 2
	lw	t0, -8(sp)	! block 2
	flw	f2, 8(t0)	! block 2
	lw	t0, -4(sp)	! block 2
	flw	f3, -12(sp)	! block 2
	flw	f4, -16(sp)	! block 2
	flw	f5, -20(sp)	! block 2
	subi	sp, sp, 32	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, bilinear.2707	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 32	! block 2
	fsw	f0, -28(sp)	! block 2
	lw	t0, -4(sp)	! block 2
	flw	f0, -12(sp)	! block 2
	flw	f1, -16(sp)	! block 2
	flw	f2, -20(sp)	! block 2
	subi	sp, sp, 32	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, quadratic.2702	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 32	! block 2
	fsw	f0, -32(sp)	! block 2
	lw	t0, -4(sp)	! block 2
	subi	sp, sp, 40	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, o_form.2589	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 40	! block 2
	li	t1, 3	! block 2
	bne	t0, t1, beq_else.10944	
	la	tmp, l.6256	
	flw	f0, 0(tmp)	! block 4
	flw	f1, -32(sp)	! block 4
	fsub	f2, f1, f0	! block 4
	jal	zero, beq_cont.10945	
beq_else.10944:
	flw	f2, -32(sp)	! block 5
beq_cont.10945:
	flw	f0, -28(sp)	! block 6
	fsqr	f0, f0	! block 6
	flw	f1, -24(sp)	! block 6
	fmul	f1, f1, f2	! block 6
	fsub	f0, f0, f1	! block 6
	fispos	t0, f0	! block 6
	bne	t0, zero, beq_else.10946	
	li	t0, 0	! block 7
	ret
beq_else.10946:
	fsqrt	f0, f0	! block 8
	fsw	f0, -36(sp)	! block 8
	lw	t0, -4(sp)	! block 8
	subi	sp, sp, 40	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, o_isinvert.2593	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 40	! block 8
	bne	t0, zero, beq_else.10947	
	flw	f0, -36(sp)	! block 9
	fneg	f1, f0	! block 9
	jal	zero, beq_cont.10948	
beq_else.10947:
	flw	f1, -36(sp)	! block 10
beq_cont.10948:
	flw	f0, -28(sp)	! block 11
	fsub	f0, f1, f0	! block 11
	flw	f1, -24(sp)	! block 11
	finv	f1, f1	! block 11
	fmul	f0, f0, f1	! block 11
	la	t0, solver_dist.2486	
	fsw	f0, 0(t0)	! block 11
	li	t0, 1	! block 11
	ret
beq_else.10943:
	li	t0, 0	! block 3
	ret
solver.2721:
	sw	t1, -4(sp)	! block 1
	sw	t2, -8(sp)	! block 1
	la	t1, objects.2479	
	slli	t0, t0, 2	! block 1
	add	t0, t1, t0	! block 1
	lw	t0, 0(t0)	! block 1
	sw	t0, -12(sp)	! block 1
	lw	t0, -8(sp)	! block 1
	flw	f0, 0(t0)	! block 1
	fsw	f0, -16(sp)	! block 1
	lw	t0, -12(sp)	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_x.2605	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	flw	f1, -16(sp)	! block 1
	fsub	f0, f1, f0	! block 1
	fsw	f0, -20(sp)	! block 1
	lw	t0, -8(sp)	! block 1
	flw	f0, 4(t0)	! block 1
	fsw	f0, -24(sp)	! block 1
	lw	t0, -12(sp)	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_y.2607	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	flw	f1, -24(sp)	! block 1
	fsub	f0, f1, f0	! block 1
	fsw	f0, -28(sp)	! block 1
	lw	t0, -8(sp)	! block 1
	flw	f0, 8(t0)	! block 1
	fsw	f0, -32(sp)	! block 1
	lw	t0, -12(sp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_z.2609	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	flw	f1, -32(sp)	! block 1
	fsub	f0, f1, f0	! block 1
	fsw	f0, -36(sp)	! block 1
	lw	t0, -12(sp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_form.2589	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	li	t1, 1	! block 1
	bne	t0, t1, beq_else.10949	
	lw	t0, -12(sp)	! block 2
	lw	t1, -4(sp)	! block 2
	flw	f0, -20(sp)	! block 2
	flw	f1, -28(sp)	! block 2
	flw	f2, -36(sp)	! block 2
	jal	zero, solver_rect.2690	! block 2
beq_else.10949:
	li	t1, 2	! block 3
	bne	t0, t1, beq_else.10950	
	lw	t0, -12(sp)	! block 4
	lw	t1, -4(sp)	! block 4
	flw	f0, -20(sp)	! block 4
	flw	f1, -28(sp)	! block 4
	flw	f2, -36(sp)	! block 4
	jal	zero, solver_surface.2696	! block 4
beq_else.10950:
	lw	t0, -12(sp)	! block 5
	lw	t1, -4(sp)	! block 5
	flw	f0, -20(sp)	! block 5
	flw	f1, -28(sp)	! block 5
	flw	f2, -36(sp)	! block 5
	jal	zero, solver_second.2715	! block 5
solver_rect_fast.2725:
	sw	t0, -4(sp)	! block 1
	sw	t1, -8(sp)	! block 1
	sw	t2, -12(sp)	! block 1
	fsw	f0, -16(sp)	! block 1
	fsw	f1, -20(sp)	! block 1
	fsw	f2, -24(sp)	! block 1
	lw	t0, -12(sp)	! block 1
	flw	f0, 0(t0)	! block 1
	flw	f1, -16(sp)	! block 1
	fsub	f0, f0, f1	! block 1
	lw	t0, -12(sp)	! block 1
	flw	f1, 4(t0)	! block 1
	fmul	f0, f0, f1	! block 1
	fsw	f0, -28(sp)	! block 1
	lw	t0, -8(sp)	! block 1
	flw	f0, 4(t0)	! block 1
	flw	f1, -28(sp)	! block 1
	fmul	f0, f0, f1	! block 1
	flw	f1, -20(sp)	! block 1
	fadd	f0, f0, f1	! block 1
	fabs	f0, f0	! block 1
	fsw	f0, -32(sp)	! block 1
	lw	t0, -4(sp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_b.2599	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	flw	f1, -32(sp)	! block 1
	fless	t0, f1, f0	! block 1
	bne	t0, zero, beq_else.10951	
	li	t0, 0	! block 2
	jal	zero, beq_cont.10952	
beq_else.10951:
	lw	t0, -8(sp)	! block 3
	flw	f0, 8(t0)	! block 3
	flw	f1, -28(sp)	! block 3
	fmul	f0, f0, f1	! block 3
	flw	f1, -24(sp)	! block 3
	fadd	f0, f0, f1	! block 3
	fabs	f0, f0	! block 3
	fsw	f0, -36(sp)	! block 3
	lw	t0, -4(sp)	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_c.2601	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
	flw	f1, -36(sp)	! block 3
	fless	t0, f1, f0	! block 3
	bne	t0, zero, beq_else.10953	
	li	t0, 0	! block 4
	jal	zero, beq_cont.10954	
beq_else.10953:
	lw	t0, -12(sp)	! block 5
	flw	f0, 4(t0)	! block 5
	fiszero	t0, f0	! block 5
	xori	t0, t0, 1	! block 5
beq_cont.10954:
beq_cont.10952:
	bne	t0, zero, beq_else.10955	
	lw	t0, -12(sp)	! block 8
	flw	f0, 8(t0)	! block 8
	flw	f1, -20(sp)	! block 8
	fsub	f0, f0, f1	! block 8
	lw	t0, -12(sp)	! block 8
	flw	f1, 12(t0)	! block 8
	fmul	f0, f0, f1	! block 8
	fsw	f0, -40(sp)	! block 8
	lw	t0, -8(sp)	! block 8
	flw	f0, 0(t0)	! block 8
	flw	f1, -40(sp)	! block 8
	fmul	f0, f0, f1	! block 8
	flw	f1, -16(sp)	! block 8
	fadd	f0, f0, f1	! block 8
	fabs	f0, f0	! block 8
	fsw	f0, -44(sp)	! block 8
	lw	t0, -4(sp)	! block 8
	subi	sp, sp, 48	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, o_param_a.2597	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 48	! block 8
	flw	f1, -44(sp)	! block 8
	fless	t0, f1, f0	! block 8
	bne	t0, zero, beq_else.10956	
	li	t0, 0	! block 10
	jal	zero, beq_cont.10957	
beq_else.10956:
	lw	t0, -8(sp)	! block 11
	flw	f0, 8(t0)	! block 11
	flw	f1, -40(sp)	! block 11
	fmul	f0, f0, f1	! block 11
	flw	f1, -24(sp)	! block 11
	fadd	f0, f0, f1	! block 11
	fabs	f0, f0	! block 11
	fsw	f0, -48(sp)	! block 11
	lw	t0, -4(sp)	! block 11
	subi	sp, sp, 56	! block 11
	sw	ra, 0(sp)	! block 11
	jal	ra, o_param_c.2601	! block 11
	lw	ra, 0(sp)	! block 11
	addi	sp, sp, 56	! block 11
	flw	f1, -48(sp)	! block 11
	fless	t0, f1, f0	! block 11
	bne	t0, zero, beq_else.10958	
	li	t0, 0	! block 12
	jal	zero, beq_cont.10959	
beq_else.10958:
	lw	t0, -12(sp)	! block 13
	flw	f0, 12(t0)	! block 13
	fiszero	t0, f0	! block 13
	xori	t0, t0, 1	! block 13
beq_cont.10959:
beq_cont.10957:
	bne	t0, zero, beq_else.10960	
	lw	t0, -12(sp)	! block 16
	flw	f0, 16(t0)	! block 16
	flw	f1, -24(sp)	! block 16
	fsub	f0, f0, f1	! block 16
	lw	t0, -12(sp)	! block 16
	flw	f1, 20(t0)	! block 16
	fmul	f0, f0, f1	! block 16
	fsw	f0, -52(sp)	! block 16
	lw	t0, -8(sp)	! block 16
	flw	f0, 0(t0)	! block 16
	flw	f1, -52(sp)	! block 16
	fmul	f0, f0, f1	! block 16
	flw	f1, -16(sp)	! block 16
	fadd	f0, f0, f1	! block 16
	fabs	f0, f0	! block 16
	fsw	f0, -56(sp)	! block 16
	lw	t0, -4(sp)	! block 16
	subi	sp, sp, 64	! block 16
	sw	ra, 0(sp)	! block 16
	jal	ra, o_param_a.2597	! block 16
	lw	ra, 0(sp)	! block 16
	addi	sp, sp, 64	! block 16
	flw	f1, -56(sp)	! block 16
	fless	t0, f1, f0	! block 16
	bne	t0, zero, beq_else.10961	
	li	t0, 0	! block 18
	jal	zero, beq_cont.10962	
beq_else.10961:
	lw	t0, -8(sp)	! block 19
	flw	f0, 4(t0)	! block 19
	flw	f1, -52(sp)	! block 19
	fmul	f0, f0, f1	! block 19
	flw	f1, -20(sp)	! block 19
	fadd	f0, f0, f1	! block 19
	fabs	f0, f0	! block 19
	fsw	f0, -60(sp)	! block 19
	lw	t0, -4(sp)	! block 19
	subi	sp, sp, 64	! block 19
	sw	ra, 0(sp)	! block 19
	jal	ra, o_param_b.2599	! block 19
	lw	ra, 0(sp)	! block 19
	addi	sp, sp, 64	! block 19
	flw	f1, -60(sp)	! block 19
	fless	t0, f1, f0	! block 19
	bne	t0, zero, beq_else.10963	
	li	t0, 0	! block 20
	jal	zero, beq_cont.10964	
beq_else.10963:
	lw	t0, -12(sp)	! block 21
	flw	f0, 20(t0)	! block 21
	fiszero	t0, f0	! block 21
	xori	t0, t0, 1	! block 21
beq_cont.10964:
beq_cont.10962:
	bne	t0, zero, beq_else.10965	
	li	t0, 0	! block 24
	ret
beq_else.10965:
	la	t0, solver_dist.2486	
	flw	f0, -52(sp)	! block 25
	fsw	f0, 0(t0)	! block 25
	li	t0, 3	! block 25
	ret
beq_else.10960:
	la	t0, solver_dist.2486	
	flw	f0, -40(sp)	! block 17
	fsw	f0, 0(t0)	! block 17
	li	t0, 2	! block 17
	ret
beq_else.10955:
	la	t0, solver_dist.2486	
	flw	f0, -28(sp)	! block 9
	fsw	f0, 0(t0)	! block 9
	li	t0, 1	! block 9
	ret
solver_surface_fast.2732:
	flw	f3, 0(t1)	! block 1
	fisneg	t0, f3	! block 1
	bne	t0, zero, beq_else.10966	
	li	t0, 0	! block 2
	ret
beq_else.10966:
	flw	f3, 4(t1)	! block 3
	fmul	f3, f3, f0	! block 3
	flw	f0, 8(t1)	! block 3
	fmul	f0, f0, f1	! block 3
	fadd	f1, f3, f0	! block 3
	flw	f0, 12(t1)	! block 3
	fmul	f0, f0, f2	! block 3
	fadd	f0, f1, f0	! block 3
	la	t0, solver_dist.2486	
	fsw	f0, 0(t0)	! block 3
	li	t0, 1	! block 3
	ret
solver_second_fast.2738:
	sw	t0, -4(sp)	! block 1
	sw	t1, -8(sp)	! block 1
	lw	t0, -8(sp)	! block 1
	flw	f3, 0(t0)	! block 1
	fsw	f3, -12(sp)	! block 1
	flw	f3, -12(sp)	! block 1
	fiszero	t0, f3	! block 1
	bne	t0, zero, beq_else.10967	
	lw	t0, -8(sp)	! block 2
	flw	f3, 4(t0)	! block 2
	fmul	f3, f3, f0	! block 2
	lw	t0, -8(sp)	! block 2
	flw	f4, 8(t0)	! block 2
	fmul	f4, f4, f1	! block 2
	fadd	f3, f3, f4	! block 2
	lw	t0, -8(sp)	! block 2
	flw	f4, 12(t0)	! block 2
	fmul	f4, f4, f2	! block 2
	fadd	f3, f3, f4	! block 2
	fsw	f3, -16(sp)	! block 2
	lw	t0, -4(sp)	! block 2
	subi	sp, sp, 24	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, quadratic.2702	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 24	! block 2
	fsw	f0, -20(sp)	! block 2
	lw	t0, -4(sp)	! block 2
	subi	sp, sp, 24	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, o_form.2589	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 24	! block 2
	li	t1, 3	! block 2
	bne	t0, t1, beq_else.10968	
	la	tmp, l.6256	
	flw	f0, 0(tmp)	! block 4
	flw	f1, -20(sp)	! block 4
	fsub	f2, f1, f0	! block 4
	jal	zero, beq_cont.10969	
beq_else.10968:
	flw	f2, -20(sp)	! block 5
beq_cont.10969:
	flw	f0, -16(sp)	! block 6
	fsqr	f0, f0	! block 6
	flw	f1, -12(sp)	! block 6
	fmul	f1, f1, f2	! block 6
	fsub	f0, f0, f1	! block 6
	fsw	f0, -24(sp)	! block 6
	flw	f0, -24(sp)	! block 6
	fispos	t0, f0	! block 6
	bne	t0, zero, beq_else.10970	
	li	t0, 0	! block 7
	ret
beq_else.10970:
	lw	t0, -4(sp)	! block 8
	subi	sp, sp, 32	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, o_isinvert.2593	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 32	! block 8
	bne	t0, zero, beq_else.10971	
	flw	f0, -24(sp)	! block 9
	fsqrt	f0, f0	! block 9
	flw	f1, -16(sp)	! block 9
	fsub	f0, f1, f0	! block 9
	lw	t0, -8(sp)	! block 9
	flw	f1, 16(t0)	! block 9
	fmul	f0, f0, f1	! block 9
	la	t0, solver_dist.2486	
	fsw	f0, 0(t0)	! block 9
	jal	zero, beq_cont.10972	
beq_else.10971:
	flw	f0, -24(sp)	! block 10
	fsqrt	f0, f0	! block 10
	flw	f1, -16(sp)	! block 10
	fadd	f0, f0, f1	! block 10
	lw	t0, -8(sp)	! block 10
	flw	f1, 16(t0)	! block 10
	fmul	f0, f0, f1	! block 10
	la	t0, solver_dist.2486	
	fsw	f0, 0(t0)	! block 10
beq_cont.10972:
	li	t0, 1	! block 11
	ret
beq_else.10967:
	li	t0, 0	! block 3
	ret
solver_fast.2744:
	sw	t0, -4(sp)	! block 1
	sw	t1, -8(sp)	! block 1
	sw	t2, -12(sp)	! block 1
	la	t1, objects.2479	
	lw	t0, -4(sp)	! block 1
	slli	t0, t0, 2	! block 1
	add	t0, t1, t0	! block 1
	lw	t0, 0(t0)	! block 1
	sw	t0, -16(sp)	! block 1
	lw	t0, -12(sp)	! block 1
	flw	f0, 0(t0)	! block 1
	fsw	f0, -20(sp)	! block 1
	lw	t0, -16(sp)	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_x.2605	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	flw	f1, -20(sp)	! block 1
	fsub	f0, f1, f0	! block 1
	fsw	f0, -24(sp)	! block 1
	lw	t0, -12(sp)	! block 1
	flw	f0, 4(t0)	! block 1
	fsw	f0, -28(sp)	! block 1
	lw	t0, -16(sp)	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_y.2607	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	flw	f1, -28(sp)	! block 1
	fsub	f0, f1, f0	! block 1
	fsw	f0, -32(sp)	! block 1
	lw	t0, -12(sp)	! block 1
	flw	f0, 8(t0)	! block 1
	fsw	f0, -36(sp)	! block 1
	lw	t0, -16(sp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_z.2609	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	flw	f1, -36(sp)	! block 1
	fsub	f0, f1, f0	! block 1
	fsw	f0, -40(sp)	! block 1
	lw	t0, -8(sp)	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, d_const.2650	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	lw	t1, -4(sp)	! block 1
	slli	t1, t1, 2	! block 1
	add	t0, t0, t1	! block 1
	lw	t0, 0(t0)	! block 1
	sw	t0, -44(sp)	! block 1
	lw	t0, -16(sp)	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_form.2589	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	li	t1, 1	! block 1
	bne	t0, t1, beq_else.10973	
	lw	t0, -8(sp)	! block 2
	subi	sp, sp, 48	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, d_vec.2648	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 48	! block 2
	mv	t1, t0	! block 2
	lw	t0, -16(sp)	! block 2
	lw	t2, -44(sp)	! block 2
	flw	f0, -24(sp)	! block 2
	flw	f1, -32(sp)	! block 2
	flw	f2, -40(sp)	! block 2
	jal	zero, solver_rect_fast.2725	! block 2
beq_else.10973:
	li	t1, 2	! block 3
	bne	t0, t1, beq_else.10974	
	lw	t0, -16(sp)	! block 4
	lw	t1, -44(sp)	! block 4
	flw	f0, -24(sp)	! block 4
	flw	f1, -32(sp)	! block 4
	flw	f2, -40(sp)	! block 4
	jal	zero, solver_surface_fast.2732	! block 4
beq_else.10974:
	lw	t0, -16(sp)	! block 5
	lw	t1, -44(sp)	! block 5
	flw	f0, -24(sp)	! block 5
	flw	f1, -32(sp)	! block 5
	flw	f2, -40(sp)	! block 5
	jal	zero, solver_second_fast.2738	! block 5
solver_surface_fast2.2748:
	flw	f0, 0(t1)	! block 1
	fisneg	t0, f0	! block 1
	bne	t0, zero, beq_else.10975	
	li	t0, 0	! block 2
	ret
beq_else.10975:
	flw	f1, 0(t1)	! block 3
	flw	f0, 12(t2)	! block 3
	fmul	f0, f1, f0	! block 3
	la	t0, solver_dist.2486	
	fsw	f0, 0(t0)	! block 3
	li	t0, 1	! block 3
	ret
solver_second_fast2.2755:
	sw	t1, -4(sp)	! block 1
	lw	t1, -4(sp)	! block 1
	flw	f4, 0(t1)	! block 1
	fiszero	t1, f4	! block 1
	bne	t1, zero, beq_else.10976	
	lw	t1, -4(sp)	! block 2
	flw	f3, 4(t1)	! block 2
	fmul	f0, f3, f0	! block 2
	lw	t1, -4(sp)	! block 2
	flw	f3, 8(t1)	! block 2
	fmul	f1, f3, f1	! block 2
	fadd	f0, f0, f1	! block 2
	lw	t1, -4(sp)	! block 2
	flw	f1, 12(t1)	! block 2
	fmul	f1, f1, f2	! block 2
	fadd	f0, f0, f1	! block 2
	fsw	f0, -8(sp)	! block 2
	flw	f1, 12(t2)	! block 2
	flw	f0, -8(sp)	! block 2
	fsqr	f0, f0	! block 2
	fmul	f1, f4, f1	! block 2
	fsub	f0, f0, f1	! block 2
	fsw	f0, -12(sp)	! block 2
	flw	f0, -12(sp)	! block 2
	fispos	t1, f0	! block 2
	bne	t1, zero, beq_else.10977	
	li	t0, 0	! block 4
	ret
beq_else.10977:
	subi	sp, sp, 16	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, o_isinvert.2593	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 16	! block 5
	bne	t0, zero, beq_else.10978	
	flw	f0, -12(sp)	! block 6
	fsqrt	f0, f0	! block 6
	flw	f1, -8(sp)	! block 6
	fsub	f0, f1, f0	! block 6
	lw	t0, -4(sp)	! block 6
	flw	f1, 16(t0)	! block 6
	fmul	f0, f0, f1	! block 6
	la	t0, solver_dist.2486	
	fsw	f0, 0(t0)	! block 6
	jal	zero, beq_cont.10979	
beq_else.10978:
	flw	f0, -12(sp)	! block 7
	fsqrt	f0, f0	! block 7
	flw	f1, -8(sp)	! block 7
	fadd	f0, f0, f1	! block 7
	lw	t0, -4(sp)	! block 7
	flw	f1, 16(t0)	! block 7
	fmul	f0, f0, f1	! block 7
	la	t0, solver_dist.2486	
	fsw	f0, 0(t0)	! block 7
beq_cont.10979:
	li	t0, 1	! block 8
	ret
beq_else.10976:
	li	t0, 0	! block 3
	ret
solver_fast2.2762:
	sw	t0, -4(sp)	! block 1
	sw	t1, -8(sp)	! block 1
	la	t1, objects.2479	
	lw	t0, -4(sp)	! block 1
	slli	t0, t0, 2	! block 1
	add	t0, t1, t0	! block 1
	lw	t0, 0(t0)	! block 1
	sw	t0, -12(sp)	! block 1
	lw	t0, -12(sp)	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_ctbl.2627	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	sw	t0, -16(sp)	! block 1
	lw	t0, -16(sp)	! block 1
	flw	f0, 0(t0)	! block 1
	fsw	f0, -20(sp)	! block 1
	lw	t0, -16(sp)	! block 1
	flw	f0, 4(t0)	! block 1
	fsw	f0, -24(sp)	! block 1
	lw	t0, -16(sp)	! block 1
	flw	f0, 8(t0)	! block 1
	fsw	f0, -28(sp)	! block 1
	lw	t0, -8(sp)	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, d_const.2650	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	lw	t1, -4(sp)	! block 1
	slli	t1, t1, 2	! block 1
	add	t0, t0, t1	! block 1
	lw	t0, 0(t0)	! block 1
	sw	t0, -32(sp)	! block 1
	lw	t0, -12(sp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_form.2589	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	li	t1, 1	! block 1
	bne	t0, t1, beq_else.10980	
	lw	t0, -8(sp)	! block 2
	subi	sp, sp, 40	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, d_vec.2648	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 40	! block 2
	mv	t1, t0	! block 2
	lw	t0, -12(sp)	! block 2
	lw	t2, -32(sp)	! block 2
	flw	f0, -20(sp)	! block 2
	flw	f1, -24(sp)	! block 2
	flw	f2, -28(sp)	! block 2
	jal	zero, solver_rect_fast.2725	! block 2
beq_else.10980:
	li	t1, 2	! block 3
	bne	t0, t1, beq_else.10981	
	lw	t0, -12(sp)	! block 4
	lw	t1, -32(sp)	! block 4
	lw	t2, -16(sp)	! block 4
	flw	f0, -20(sp)	! block 4
	flw	f1, -24(sp)	! block 4
	flw	f2, -28(sp)	! block 4
	jal	zero, solver_surface_fast2.2748	! block 4
beq_else.10981:
	lw	t0, -12(sp)	! block 5
	lw	t1, -32(sp)	! block 5
	lw	t2, -16(sp)	! block 5
	flw	f0, -20(sp)	! block 5
	flw	f1, -24(sp)	! block 5
	flw	f2, -28(sp)	! block 5
	jal	zero, solver_second_fast2.2755	! block 5
setup_rect_table.2765:
	sw	t0, -4(sp)	! block 1
	sw	t1, -8(sp)	! block 1
	li	t0, 6	! block 1
	la	tmp, l.6278	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	sw	t0, -12(sp)	! block 1
	lw	t0, -4(sp)	! block 1
	flw	f0, 0(t0)	! block 1
	fiszero	t0, f0	! block 1
	bne	t0, zero, beq_else.10982	
	lw	t0, -8(sp)	! block 2
	subi	sp, sp, 16	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, o_isinvert.2593	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 16	! block 2
	lw	t1, -4(sp)	! block 2
	flw	f0, 0(t1)	! block 2
	fisneg	t1, f0	! block 2
	xor	t0, t0, t1	! block 2
	sw	t0, -16(sp)	! block 2
	lw	t0, -8(sp)	! block 2
	subi	sp, sp, 24	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, o_param_a.2597	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 24	! block 2
	lw	t0, -16(sp)	! block 2
	subi	sp, sp, 24	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, fneg_cond.2543	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 24	! block 2
	lw	t0, -12(sp)	! block 2
	fsw	f0, 0(t0)	! block 2
	la	tmp, l.6256	
	flw	f0, 0(tmp)	! block 2
	lw	t0, -4(sp)	! block 2
	flw	f1, 0(t0)	! block 2
	finv	f1, f1	! block 2
	fmul	f0, f0, f1	! block 2
	lw	t0, -12(sp)	! block 2
	fsw	f0, 4(t0)	! block 2
	jal	zero, beq_cont.10983	
beq_else.10982:
	la	tmp, l.6278	
	flw	f0, 0(tmp)	! block 3
	lw	t0, -12(sp)	! block 3
	fsw	f0, 4(t0)	! block 3
beq_cont.10983:
	lw	t0, -4(sp)	! block 4
	flw	f0, 4(t0)	! block 4
	fiszero	t0, f0	! block 4
	bne	t0, zero, beq_else.10984	
	lw	t0, -8(sp)	! block 5
	subi	sp, sp, 24	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, o_isinvert.2593	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 24	! block 5
	lw	t1, -4(sp)	! block 5
	flw	f0, 4(t1)	! block 5
	fisneg	t1, f0	! block 5
	xor	t0, t0, t1	! block 5
	sw	t0, -20(sp)	! block 5
	lw	t0, -8(sp)	! block 5
	subi	sp, sp, 24	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, o_param_b.2599	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 24	! block 5
	lw	t0, -20(sp)	! block 5
	subi	sp, sp, 24	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, fneg_cond.2543	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 24	! block 5
	lw	t0, -12(sp)	! block 5
	fsw	f0, 8(t0)	! block 5
	la	tmp, l.6256	
	flw	f0, 0(tmp)	! block 5
	lw	t0, -4(sp)	! block 5
	flw	f1, 4(t0)	! block 5
	finv	f1, f1	! block 5
	fmul	f0, f0, f1	! block 5
	lw	t0, -12(sp)	! block 5
	fsw	f0, 12(t0)	! block 5
	jal	zero, beq_cont.10985	
beq_else.10984:
	la	tmp, l.6278	
	flw	f0, 0(tmp)	! block 6
	lw	t0, -12(sp)	! block 6
	fsw	f0, 12(t0)	! block 6
beq_cont.10985:
	lw	t0, -4(sp)	! block 7
	flw	f0, 8(t0)	! block 7
	fiszero	t0, f0	! block 7
	bne	t0, zero, beq_else.10986	
	lw	t0, -8(sp)	! block 8
	subi	sp, sp, 24	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, o_isinvert.2593	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 24	! block 8
	lw	t1, -4(sp)	! block 8
	flw	f0, 8(t1)	! block 8
	fisneg	t1, f0	! block 8
	xor	t0, t0, t1	! block 8
	sw	t0, -24(sp)	! block 8
	lw	t0, -8(sp)	! block 8
	subi	sp, sp, 32	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, o_param_c.2601	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 32	! block 8
	lw	t0, -24(sp)	! block 8
	subi	sp, sp, 32	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, fneg_cond.2543	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 32	! block 8
	lw	t0, -12(sp)	! block 8
	fsw	f0, 16(t0)	! block 8
	la	tmp, l.6256	
	flw	f0, 0(tmp)	! block 8
	lw	t0, -4(sp)	! block 8
	flw	f1, 8(t0)	! block 8
	finv	f1, f1	! block 8
	fmul	f0, f0, f1	! block 8
	lw	t0, -12(sp)	! block 8
	fsw	f0, 20(t0)	! block 8
	jal	zero, beq_cont.10987	
beq_else.10986:
	la	tmp, l.6278	
	flw	f0, 0(tmp)	! block 9
	lw	t0, -12(sp)	! block 9
	fsw	f0, 20(t0)	! block 9
beq_cont.10987:
	lw	t0, -12(sp)	! block 10
	ret
setup_surface_table.2768:
	sw	t0, -4(sp)	! block 1
	sw	t1, -8(sp)	! block 1
	li	t0, 4	! block 1
	la	tmp, l.6278	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	sw	t0, -12(sp)	! block 1
	lw	t0, -4(sp)	! block 1
	flw	f0, 0(t0)	! block 1
	fsw	f0, -16(sp)	! block 1
	lw	t0, -8(sp)	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_a.2597	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	flw	f1, -16(sp)	! block 1
	fmul	f0, f1, f0	! block 1
	fsw	f0, -20(sp)	! block 1
	lw	t0, -4(sp)	! block 1
	flw	f0, 4(t0)	! block 1
	fsw	f0, -24(sp)	! block 1
	lw	t0, -8(sp)	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_b.2599	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	flw	f1, -24(sp)	! block 1
	fmul	f0, f1, f0	! block 1
	flw	f1, -20(sp)	! block 1
	fadd	f0, f1, f0	! block 1
	fsw	f0, -28(sp)	! block 1
	lw	t0, -4(sp)	! block 1
	flw	f0, 8(t0)	! block 1
	fsw	f0, -32(sp)	! block 1
	lw	t0, -8(sp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_c.2601	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	flw	f1, -32(sp)	! block 1
	fmul	f0, f1, f0	! block 1
	flw	f1, -28(sp)	! block 1
	fadd	f0, f1, f0	! block 1
	fsw	f0, -36(sp)	! block 1
	flw	f0, -36(sp)	! block 1
	fispos	t0, f0	! block 1
	bne	t0, zero, beq_else.10988	
	la	tmp, l.6278	
	flw	f0, 0(tmp)	! block 2
	lw	t0, -12(sp)	! block 2
	fsw	f0, 0(t0)	! block 2
	jal	zero, beq_cont.10989	
beq_else.10988:
	la	tmp, l.6348	
	flw	f0, 0(tmp)	! block 3
	flw	f1, -36(sp)	! block 3
	finv	f1, f1	! block 3
	fmul	f0, f0, f1	! block 3
	lw	t0, -12(sp)	! block 3
	fsw	f0, 0(t0)	! block 3
	lw	t0, -8(sp)	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_a.2597	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
	flw	f1, -36(sp)	! block 3
	finv	f1, f1	! block 3
	fmul	f0, f0, f1	! block 3
	fneg	f0, f0	! block 3
	lw	t0, -12(sp)	! block 3
	fsw	f0, 4(t0)	! block 3
	lw	t0, -8(sp)	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_b.2599	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
	flw	f1, -36(sp)	! block 3
	finv	f1, f1	! block 3
	fmul	f0, f0, f1	! block 3
	fneg	f0, f0	! block 3
	lw	t0, -12(sp)	! block 3
	fsw	f0, 8(t0)	! block 3
	lw	t0, -8(sp)	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_c.2601	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
	flw	f1, -36(sp)	! block 3
	finv	f1, f1	! block 3
	fmul	f0, f0, f1	! block 3
	fneg	f0, f0	! block 3
	lw	t0, -12(sp)	! block 3
	fsw	f0, 12(t0)	! block 3
beq_cont.10989:
	lw	t0, -12(sp)	! block 4
	ret
setup_second_table.2771:
	sw	t0, -4(sp)	! block 1
	sw	t1, -8(sp)	! block 1
	li	t0, 5	! block 1
	la	tmp, l.6278	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	sw	t0, -12(sp)	! block 1
	lw	t0, -4(sp)	! block 1
	flw	f0, 0(t0)	! block 1
	lw	t0, -4(sp)	! block 1
	flw	f1, 4(t0)	! block 1
	lw	t0, -4(sp)	! block 1
	flw	f2, 8(t0)	! block 1
	lw	t0, -8(sp)	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, quadratic.2702	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	fsw	f0, -16(sp)	! block 1
	lw	t0, -4(sp)	! block 1
	flw	f0, 0(t0)	! block 1
	fsw	f0, -20(sp)	! block 1
	lw	t0, -8(sp)	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_a.2597	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	flw	f1, -20(sp)	! block 1
	fmul	f0, f1, f0	! block 1
	fneg	f0, f0	! block 1
	fsw	f0, -24(sp)	! block 1
	lw	t0, -4(sp)	! block 1
	flw	f0, 4(t0)	! block 1
	fsw	f0, -28(sp)	! block 1
	lw	t0, -8(sp)	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_b.2599	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	flw	f1, -28(sp)	! block 1
	fmul	f0, f1, f0	! block 1
	fneg	f0, f0	! block 1
	fsw	f0, -32(sp)	! block 1
	lw	t0, -4(sp)	! block 1
	flw	f0, 8(t0)	! block 1
	fsw	f0, -36(sp)	! block 1
	lw	t0, -8(sp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_c.2601	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	flw	f1, -36(sp)	! block 1
	fmul	f0, f1, f0	! block 1
	fneg	f0, f0	! block 1
	fsw	f0, -40(sp)	! block 1
	lw	t0, -12(sp)	! block 1
	flw	f0, -16(sp)	! block 1
	fsw	f0, 0(t0)	! block 1
	lw	t0, -8(sp)	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_isrot.2595	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	bne	t0, zero, beq_else.10990	
	lw	t0, -12(sp)	! block 2
	flw	f0, -24(sp)	! block 2
	fsw	f0, 4(t0)	! block 2
	lw	t0, -12(sp)	! block 2
	flw	f0, -32(sp)	! block 2
	fsw	f0, 8(t0)	! block 2
	lw	t0, -12(sp)	! block 2
	flw	f0, -40(sp)	! block 2
	fsw	f0, 12(t0)	! block 2
	jal	zero, beq_cont.10991	
beq_else.10990:
	lw	t0, -4(sp)	! block 3
	flw	f0, 8(t0)	! block 3
	fsw	f0, -44(sp)	! block 3
	lw	t0, -8(sp)	! block 3
	subi	sp, sp, 48	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_r2.2623	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 48	! block 3
	flw	f1, -44(sp)	! block 3
	fmul	f0, f1, f0	! block 3
	fsw	f0, -48(sp)	! block 3
	lw	t0, -4(sp)	! block 3
	flw	f0, 4(t0)	! block 3
	fsw	f0, -52(sp)	! block 3
	lw	t0, -8(sp)	! block 3
	subi	sp, sp, 56	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_r3.2625	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 56	! block 3
	flw	f1, -52(sp)	! block 3
	fmul	f0, f1, f0	! block 3
	flw	f1, -48(sp)	! block 3
	fadd	f0, f1, f0	! block 3
	fhalf	f0, f0	! block 3
	flw	f1, -24(sp)	! block 3
	fsub	f0, f1, f0	! block 3
	lw	t0, -12(sp)	! block 3
	fsw	f0, 4(t0)	! block 3
	lw	t0, -4(sp)	! block 3
	flw	f0, 8(t0)	! block 3
	fsw	f0, -56(sp)	! block 3
	lw	t0, -8(sp)	! block 3
	subi	sp, sp, 64	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_r1.2621	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 64	! block 3
	flw	f1, -56(sp)	! block 3
	fmul	f0, f1, f0	! block 3
	fsw	f0, -60(sp)	! block 3
	lw	t0, -4(sp)	! block 3
	flw	f0, 0(t0)	! block 3
	fsw	f0, -64(sp)	! block 3
	lw	t0, -8(sp)	! block 3
	subi	sp, sp, 72	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_r3.2625	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 72	! block 3
	flw	f1, -64(sp)	! block 3
	fmul	f0, f1, f0	! block 3
	flw	f1, -60(sp)	! block 3
	fadd	f0, f1, f0	! block 3
	fhalf	f0, f0	! block 3
	flw	f1, -32(sp)	! block 3
	fsub	f0, f1, f0	! block 3
	lw	t0, -12(sp)	! block 3
	fsw	f0, 8(t0)	! block 3
	lw	t0, -4(sp)	! block 3
	flw	f0, 4(t0)	! block 3
	fsw	f0, -68(sp)	! block 3
	lw	t0, -8(sp)	! block 3
	subi	sp, sp, 72	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_r1.2621	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 72	! block 3
	flw	f1, -68(sp)	! block 3
	fmul	f0, f1, f0	! block 3
	fsw	f0, -72(sp)	! block 3
	lw	t0, -4(sp)	! block 3
	flw	f0, 0(t0)	! block 3
	fsw	f0, -76(sp)	! block 3
	lw	t0, -8(sp)	! block 3
	subi	sp, sp, 80	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_r2.2623	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 80	! block 3
	flw	f1, -76(sp)	! block 3
	fmul	f0, f1, f0	! block 3
	flw	f1, -72(sp)	! block 3
	fadd	f0, f1, f0	! block 3
	fhalf	f0, f0	! block 3
	flw	f1, -40(sp)	! block 3
	fsub	f0, f1, f0	! block 3
	lw	t0, -12(sp)	! block 3
	fsw	f0, 12(t0)	! block 3
beq_cont.10991:
	flw	f0, -16(sp)	! block 4
	fiszero	t0, f0	! block 4
	bne	t0, zero, beq_else.10992	
	la	tmp, l.6256	
	flw	f0, 0(tmp)	! block 5
	flw	f1, -16(sp)	! block 5
	finv	f1, f1	! block 5
	fmul	f0, f0, f1	! block 5
	lw	t0, -12(sp)	! block 5
	fsw	f0, 16(t0)	! block 5
	jal	zero, beq_cont.10993	
beq_else.10992:
beq_cont.10993:
	lw	t0, -12(sp)	! block 7
	ret
iter_setup_dirvec_constants.2774:
	sw	t0, -4(sp)	! block 1
	sw	t1, -8(sp)	! block 1
loop.6936:
	lw	t0, -8(sp)	! block 2
	blt	t0, zero, bge_else.10994	
	la	t1, objects.2479	
	lw	t0, -8(sp)	! block 3
	slli	t0, t0, 2	! block 3
	add	t0, t1, t0	! block 3
	lw	t0, 0(t0)	! block 3
	sw	t0, -12(sp)	! block 3
	lw	t0, -4(sp)	! block 3
	subi	sp, sp, 16	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, d_const.2650	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 16	! block 3
	sw	t0, -16(sp)	! block 3
	lw	t0, -4(sp)	! block 3
	subi	sp, sp, 24	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, d_vec.2648	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 24	! block 3
	sw	t0, -20(sp)	! block 3
	lw	t0, -12(sp)	! block 3
	subi	sp, sp, 24	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_form.2589	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 24	! block 3
	li	t1, 1	! block 3
	bne	t0, t1, beq_else.10995	
	lw	t0, -20(sp)	! block 5
	lw	t1, -12(sp)	! block 5
	subi	sp, sp, 24	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, setup_rect_table.2765	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 24	! block 5
	lw	t1, -8(sp)	! block 5
	slli	t2, t1, 2	! block 5
	lw	t1, -16(sp)	! block 5
	add	t1, t1, t2	! block 5
	sw	t0, 0(t1)	! block 5
	jal	zero, beq_cont.10996	
beq_else.10995:
	li	t1, 2	! block 6
	bne	t0, t1, beq_else.10997	
	lw	t0, -20(sp)	! block 7
	lw	t1, -12(sp)	! block 7
	subi	sp, sp, 24	! block 7
	sw	ra, 0(sp)	! block 7
	jal	ra, setup_surface_table.2768	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 24	! block 7
	lw	t1, -8(sp)	! block 7
	slli	t2, t1, 2	! block 7
	lw	t1, -16(sp)	! block 7
	add	t1, t1, t2	! block 7
	sw	t0, 0(t1)	! block 7
	jal	zero, beq_cont.10998	
beq_else.10997:
	lw	t0, -20(sp)	! block 8
	lw	t1, -12(sp)	! block 8
	subi	sp, sp, 24	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, setup_second_table.2771	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 24	! block 8
	lw	t1, -8(sp)	! block 8
	slli	t2, t1, 2	! block 8
	lw	t1, -16(sp)	! block 8
	add	t1, t1, t2	! block 8
	sw	t0, 0(t1)	! block 8
beq_cont.10998:
beq_cont.10996:
	lw	t0, -8(sp)	! block 10
	subi	t0, t0, 1	! block 10
	lw	t1, -4(sp)	! block 10
	sw	t1, -4(sp)	! block 10
	sw	t0, -8(sp)	! block 10
	beq zero, zero, 	loop.6936
bge_else.10994:
	ret
setup_dirvec_constants.2777:
	la	t1, n_objects.2478	
	lw	t1, 0(t1)	! block 1
	subi	t1, t1, 1	! block 1
	jal	zero, iter_setup_dirvec_constants.2774	! block 1
setup_startp_constants.2779:
	sw	t0, -4(sp)	! block 1
	sw	t1, -8(sp)	! block 1
loop.6957:
	lw	t0, -8(sp)	! block 2
	blt	t0, zero, bge_else.10999	
	la	t1, objects.2479	
	lw	t0, -8(sp)	! block 3
	slli	t0, t0, 2	! block 3
	add	t0, t1, t0	! block 3
	lw	t0, 0(t0)	! block 3
	sw	t0, -12(sp)	! block 3
	lw	t0, -12(sp)	! block 3
	subi	sp, sp, 16	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_ctbl.2627	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 16	! block 3
	sw	t0, -16(sp)	! block 3
	lw	t0, -12(sp)	! block 3
	subi	sp, sp, 24	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_form.2589	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 24	! block 3
	sw	t0, -20(sp)	! block 3
	lw	t0, -4(sp)	! block 3
	flw	f0, 0(t0)	! block 3
	fsw	f0, -24(sp)	! block 3
	lw	t0, -12(sp)	! block 3
	subi	sp, sp, 32	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_x.2605	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 32	! block 3
	flw	f1, -24(sp)	! block 3
	fsub	f0, f1, f0	! block 3
	lw	t0, -16(sp)	! block 3
	fsw	f0, 0(t0)	! block 3
	lw	t0, -4(sp)	! block 3
	flw	f0, 4(t0)	! block 3
	fsw	f0, -28(sp)	! block 3
	lw	t0, -12(sp)	! block 3
	subi	sp, sp, 32	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_y.2607	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 32	! block 3
	flw	f1, -28(sp)	! block 3
	fsub	f0, f1, f0	! block 3
	lw	t0, -16(sp)	! block 3
	fsw	f0, 4(t0)	! block 3
	lw	t0, -4(sp)	! block 3
	flw	f0, 8(t0)	! block 3
	fsw	f0, -32(sp)	! block 3
	lw	t0, -12(sp)	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_z.2609	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
	flw	f1, -32(sp)	! block 3
	fsub	f0, f1, f0	! block 3
	lw	t0, -16(sp)	! block 3
	fsw	f0, 8(t0)	! block 3
	li	t0, 2	! block 3
	lw	t1, -20(sp)	! block 3
	bne	t1, t0, beq_else.11000	
	lw	t0, -12(sp)	! block 5
	subi	sp, sp, 40	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, o_param_abc.2603	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 40	! block 5
	lw	t1, -16(sp)	! block 5
	flw	f0, 0(t1)	! block 5
	lw	t1, -16(sp)	! block 5
	flw	f1, 4(t1)	! block 5
	lw	t1, -16(sp)	! block 5
	flw	f2, 8(t1)	! block 5
	subi	sp, sp, 40	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, veciprod2.2568	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 40	! block 5
	lw	t0, -16(sp)	! block 5
	fsw	f0, 12(t0)	! block 5
	jal	zero, beq_cont.11001	
beq_else.11000:
	lw	t1, -20(sp)	! block 6
	blt	t0, t1, bge_else.11002	
	jal	zero, bge_cont.11003	
bge_else.11002:
	lw	t0, -16(sp)	! block 8
	flw	f0, 0(t0)	! block 8
	lw	t0, -16(sp)	! block 8
	flw	f1, 4(t0)	! block 8
	lw	t0, -16(sp)	! block 8
	flw	f2, 8(t0)	! block 8
	lw	t0, -12(sp)	! block 8
	subi	sp, sp, 40	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, quadratic.2702	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 40	! block 8
	li	t0, 3	! block 8
	lw	t1, -20(sp)	! block 8
	bne	t1, t0, beq_else.11004	
	la	tmp, l.6256	
	flw	f1, 0(tmp)	! block 9
	fsub	f0, f0, f1	! block 9
	jal	zero, beq_cont.11005	
beq_else.11004:
beq_cont.11005:
	lw	t0, -16(sp)	! block 11
	fsw	f0, 12(t0)	! block 11
bge_cont.11003:
beq_cont.11001:
	lw	t0, -8(sp)	! block 13
	subi	t0, t0, 1	! block 13
	lw	t1, -4(sp)	! block 13
	sw	t1, -4(sp)	! block 13
	sw	t0, -8(sp)	! block 13
	beq zero, zero, 	loop.6957
bge_else.10999:
	ret
setup_startp.2782:
	sw	t0, -4(sp)	! block 1
	la	t0, startp_fast.2499	
	lw	t1, -4(sp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, veccpy.2559	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	la	t0, n_objects.2478	
	lw	t0, 0(t0)	! block 1
	subi	t1, t0, 1	! block 1
	lw	t0, -4(sp)	! block 1
	jal	zero, setup_startp_constants.2779	! block 1
is_rect_outside.2784:
	sw	t0, -4(sp)	! block 1
	fsw	f1, -8(sp)	! block 1
	fsw	f2, -12(sp)	! block 1
	fabs	f0, f0	! block 1
	fsw	f0, -16(sp)	! block 1
	lw	t0, -4(sp)	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_a.2597	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	flw	f1, -16(sp)	! block 1
	fless	t0, f1, f0	! block 1
	bne	t0, zero, beq_else.11006	
	li	t0, 0	! block 2
	jal	zero, beq_cont.11007	
beq_else.11006:
	flw	f0, -8(sp)	! block 3
	fabs	f0, f0	! block 3
	fsw	f0, -20(sp)	! block 3
	lw	t0, -4(sp)	! block 3
	subi	sp, sp, 24	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_b.2599	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 24	! block 3
	flw	f1, -20(sp)	! block 3
	fless	t0, f1, f0	! block 3
	bne	t0, zero, beq_else.11008	
	li	t0, 0	! block 4
	jal	zero, beq_cont.11009	
beq_else.11008:
	flw	f0, -12(sp)	! block 5
	fabs	f0, f0	! block 5
	fsw	f0, -24(sp)	! block 5
	lw	t0, -4(sp)	! block 5
	subi	sp, sp, 32	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, o_param_c.2601	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 32	! block 5
	flw	f1, -24(sp)	! block 5
	fless	t0, f1, f0	! block 5
beq_cont.11009:
beq_cont.11007:
	bne	t0, zero, beq_else.11010	
	lw	t0, -4(sp)	! block 8
	subi	sp, sp, 32	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, o_isinvert.2593	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 32	! block 8
	xori	t0, t0, 1	! block 8
	ret
beq_else.11010:
	lw	t0, -4(sp)	! block 9
	jal	zero, o_isinvert.2593	! block 9
is_plane_outside.2789:
	sw	t0, -4(sp)	! block 1
	fsw	f0, -8(sp)	! block 1
	fsw	f1, -12(sp)	! block 1
	fsw	f2, -16(sp)	! block 1
	lw	t0, -4(sp)	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_abc.2603	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	flw	f0, -8(sp)	! block 1
	flw	f1, -12(sp)	! block 1
	flw	f2, -16(sp)	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, veciprod2.2568	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	fsw	f0, -20(sp)	! block 1
	lw	t0, -4(sp)	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_isinvert.2593	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	flw	f0, -20(sp)	! block 1
	fisneg	t1, f0	! block 1
	xor	t0, t0, t1	! block 1
	xori	t0, t0, 1	! block 1
	ret
is_second_outside.2794:
	sw	t0, -4(sp)	! block 1
	lw	t0, -4(sp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, quadratic.2702	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	fsw	f0, -8(sp)	! block 1
	lw	t0, -4(sp)	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_form.2589	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	li	t1, 3	! block 1
	bne	t0, t1, beq_else.11011	
	la	tmp, l.6256	
	flw	f0, 0(tmp)	! block 2
	flw	f1, -8(sp)	! block 2
	fsub	f0, f1, f0	! block 2
	fsw	f0, -12(sp)	! block 2
	jal	zero, beq_cont.11012	
beq_else.11011:
	flw	f0, -8(sp)	! block 3
	fsw	f0, -12(sp)	! block 3
beq_cont.11012:
	lw	t0, -4(sp)	! block 4
	subi	sp, sp, 16	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, o_isinvert.2593	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 16	! block 4
	flw	f0, -12(sp)	! block 4
	fisneg	t1, f0	! block 4
	xor	t0, t0, t1	! block 4
	xori	t0, t0, 1	! block 4
	ret
is_outside.2799:
	sw	t0, -4(sp)	! block 1
	fsw	f0, -8(sp)	! block 1
	fsw	f1, -12(sp)	! block 1
	fsw	f2, -16(sp)	! block 1
	lw	t0, -4(sp)	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_x.2605	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	flw	f1, -8(sp)	! block 1
	fsub	f0, f1, f0	! block 1
	fsw	f0, -20(sp)	! block 1
	lw	t0, -4(sp)	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_y.2607	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	flw	f1, -12(sp)	! block 1
	fsub	f0, f1, f0	! block 1
	fsw	f0, -24(sp)	! block 1
	lw	t0, -4(sp)	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_z.2609	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	flw	f1, -16(sp)	! block 1
	fsub	f0, f1, f0	! block 1
	fsw	f0, -28(sp)	! block 1
	lw	t0, -4(sp)	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_form.2589	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	li	t1, 1	! block 1
	bne	t0, t1, beq_else.11013	
	lw	t0, -4(sp)	! block 2
	flw	f0, -20(sp)	! block 2
	flw	f1, -24(sp)	! block 2
	flw	f2, -28(sp)	! block 2
	jal	zero, is_rect_outside.2784	! block 2
beq_else.11013:
	li	t1, 2	! block 3
	bne	t0, t1, beq_else.11014	
	lw	t0, -4(sp)	! block 4
	flw	f0, -20(sp)	! block 4
	flw	f1, -24(sp)	! block 4
	flw	f2, -28(sp)	! block 4
	jal	zero, is_plane_outside.2789	! block 4
beq_else.11014:
	lw	t0, -4(sp)	! block 5
	flw	f0, -20(sp)	! block 5
	flw	f1, -24(sp)	! block 5
	flw	f2, -28(sp)	! block 5
	jal	zero, is_second_outside.2794	! block 5
check_all_inside.2804:
	sw	t0, -4(sp)	! block 1
	sw	t1, -8(sp)	! block 1
	fsw	f0, -12(sp)	! block 1
	fsw	f1, -16(sp)	! block 1
	fsw	f2, -20(sp)	! block 1
loop.7030:
	lw	t0, -4(sp)	! block 2
	slli	t1, t0, 2	! block 2
	lw	t0, -8(sp)	! block 2
	add	t0, t0, t1	! block 2
	lw	t1, 0(t0)	! block 2
	li	t0, -1	! block 2
	bne	t1, t0, beq_else.11015	
	li	t0, 1	! block 3
	ret
beq_else.11015:
	la	t0, objects.2479	
	slli	t1, t1, 2	! block 4
	add	t0, t0, t1	! block 4
	lw	t0, 0(t0)	! block 4
	flw	f0, -12(sp)	! block 4
	flw	f1, -16(sp)	! block 4
	flw	f2, -20(sp)	! block 4
	subi	sp, sp, 24	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, is_outside.2799	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 24	! block 4
	bne	t0, zero, beq_else.11016	
	lw	t0, -4(sp)	! block 5
	addi	t0, t0, 1	! block 5
	lw	t1, -8(sp)	! block 5
	flw	f0, -12(sp)	! block 5
	flw	f1, -16(sp)	! block 5
	flw	f2, -20(sp)	! block 5
	sw	t0, -4(sp)	! block 5
	sw	t1, -8(sp)	! block 5
	fsw	f0, -12(sp)	! block 5
	fsw	f1, -16(sp)	! block 5
	fsw	f2, -20(sp)	! block 5
	beq zero, zero, 	loop.7030
beq_else.11016:
	li	t0, 0	! block 6
	ret
shadow_check_and_group.2810:
	sw	t0, -4(sp)	! block 1
	sw	t1, -8(sp)	! block 1
loop.7043:
	lw	t0, -4(sp)	! block 2
	slli	t1, t0, 2	! block 2
	lw	t0, -8(sp)	! block 2
	add	t0, t0, t1	! block 2
	lw	t0, 0(t0)	! block 2
	sw	t0, -12(sp)	! block 2
	li	t0, -1	! block 2
	lw	t1, -12(sp)	! block 2
	bne	t1, t0, beq_else.11017	
	li	t0, 0	! block 3
	ret
beq_else.11017:
	la	t1, light_dirvec.2505	
	la	t2, intersection_point.2489	
	lw	t0, -12(sp)	! block 4
	subi	sp, sp, 16	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, solver_fast.2744	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 16	! block 4
	la	t1, solver_dist.2486	
	flw	f1, 0(t1)	! block 4
	bne	t0, zero, beq_else.11018	
	li	t1, 0	! block 5
	jal	zero, beq_cont.11019	
beq_else.11018:
	la	tmp, l.7052	
	flw	f0, 0(tmp)	! block 6
	fless	t1, f1, f0	! block 6
beq_cont.11019:
	li	t0, 0	! block 7
	bne	t1, zero, beq_else.11020	
	la	t1, objects.2479	
	lw	t0, -12(sp)	! block 8
	slli	t0, t0, 2	! block 8
	add	t0, t1, t0	! block 8
	lw	t0, 0(t0)	! block 8
	subi	sp, sp, 16	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, o_isinvert.2593	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 16	! block 8
	bne	t0, zero, beq_else.11021	
	li	t0, 0	! block 10
	ret
beq_else.11021:
	lw	t0, -4(sp)	! block 11
	addi	t0, t0, 1	! block 11
	lw	t1, -8(sp)	! block 11
	sw	t0, -4(sp)	! block 11
	sw	t1, -8(sp)	! block 11
	beq zero, zero, 	loop.7043
beq_else.11020:
	la	tmp, l.7053	
	flw	f0, 0(tmp)	! block 9
	fadd	f3, f0, f1	! block 9
	la	t1, light.2482	
	flw	f0, 0(t1)	! block 9
	fmul	f0, f0, f3	! block 9
	la	t1, intersection_point.2489	
	flw	f1, 0(t1)	! block 9
	fadd	f0, f0, f1	! block 9
	la	t1, light.2482	
	flw	f1, 4(t1)	! block 9
	fmul	f1, f1, f3	! block 9
	la	t1, intersection_point.2489	
	flw	f2, 4(t1)	! block 9
	fadd	f1, f1, f2	! block 9
	la	t1, light.2482	
	flw	f2, 8(t1)	! block 9
	fmul	f2, f2, f3	! block 9
	la	t1, intersection_point.2489	
	flw	f3, 8(t1)	! block 9
	fadd	f2, f2, f3	! block 9
	lw	t1, -8(sp)	! block 9
	subi	sp, sp, 16	! block 9
	sw	ra, 0(sp)	! block 9
	jal	ra, check_all_inside.2804	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 16	! block 9
	bne	t0, zero, beq_else.11022	
	lw	t0, -4(sp)	! block 12
	addi	t0, t0, 1	! block 12
	lw	t1, -8(sp)	! block 12
	sw	t0, -4(sp)	! block 12
	sw	t1, -8(sp)	! block 12
	beq zero, zero, 	loop.7043
beq_else.11022:
	li	t0, 1	! block 13
	ret
shadow_check_one_or_group.2813:
	sw	t0, -4(sp)	! block 1
	sw	t1, -8(sp)	! block 1
loop.7078:
	lw	t0, -4(sp)	! block 2
	slli	t1, t0, 2	! block 2
	lw	t0, -8(sp)	! block 2
	add	t0, t0, t1	! block 2
	lw	t1, 0(t0)	! block 2
	li	t0, -1	! block 2
	bne	t1, t0, beq_else.11023	
	li	t0, 0	! block 3
	ret
beq_else.11023:
	la	t0, and_net.2484	
	slli	t1, t1, 2	! block 4
	add	t0, t0, t1	! block 4
	lw	t1, 0(t0)	! block 4
	mv	t0, zero	! block 4
	subi	sp, sp, 16	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, shadow_check_and_group.2810	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 16	! block 4
	bne	t0, zero, beq_else.11024	
	lw	t0, -4(sp)	! block 5
	addi	t0, t0, 1	! block 5
	lw	t1, -8(sp)	! block 5
	sw	t0, -4(sp)	! block 5
	sw	t1, -8(sp)	! block 5
	beq zero, zero, 	loop.7078
beq_else.11024:
	li	t0, 1	! block 6
	ret
shadow_check_one_or_matrix.2816:
	sw	t0, -4(sp)	! block 1
	sw	t1, -8(sp)	! block 1
loop.7086:
	lw	t0, -4(sp)	! block 2
	slli	t1, t0, 2	! block 2
	lw	t0, -8(sp)	! block 2
	add	t0, t0, t1	! block 2
	lw	t0, 0(t0)	! block 2
	sw	t0, -12(sp)	! block 2
	lw	t0, -12(sp)	! block 2
	lw	t0, 0(t0)	! block 2
	li	t1, -1	! block 2
	bne	t0, t1, beq_else.11025	
	li	t0, 0	! block 3
	ret
beq_else.11025:
	li	t1, 99	! block 4
	bne	t0, t1, beq_else.11026	
	li	t0, 1	! block 5
	jal	zero, beq_cont.11027	
beq_else.11026:
	la	t1, light_dirvec.2505	
	la	t2, intersection_point.2489	
	subi	sp, sp, 16	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, solver_fast.2744	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 16	! block 6
	bne	t0, zero, beq_else.11028	
	li	t0, 0	! block 7
	jal	zero, beq_cont.11029	
beq_else.11028:
	la	t0, solver_dist.2486	
	flw	f0, 0(t0)	! block 8
	la	tmp, l.7096	
	flw	f1, 0(tmp)	! block 8
	fless	t0, f0, f1	! block 8
	bne	t0, zero, beq_else.11030	
	li	t0, 0	! block 9
	jal	zero, beq_cont.11031	
beq_else.11030:
	li	t0, 1	! block 10
	lw	t1, -12(sp)	! block 10
	subi	sp, sp, 16	! block 10
	sw	ra, 0(sp)	! block 10
	jal	ra, shadow_check_one_or_group.2813	! block 10
	lw	ra, 0(sp)	! block 10
	addi	sp, sp, 16	! block 10
	bne	t0, zero, beq_else.11032	
	li	t0, 0	! block 11
	jal	zero, beq_cont.11033	
beq_else.11032:
	li	t0, 1	! block 12
beq_cont.11033:
beq_cont.11031:
beq_cont.11029:
beq_cont.11027:
	bne	t0, zero, beq_else.11034	
	lw	t0, -4(sp)	! block 17
	addi	t0, t0, 1	! block 17
	lw	t1, -8(sp)	! block 17
	sw	t0, -4(sp)	! block 17
	sw	t1, -8(sp)	! block 17
	beq zero, zero, 	loop.7086
beq_else.11034:
	li	t0, 1	! block 18
	lw	t1, -12(sp)	! block 18
	subi	sp, sp, 16	! block 18
	sw	ra, 0(sp)	! block 18
	jal	ra, shadow_check_one_or_group.2813	! block 18
	lw	ra, 0(sp)	! block 18
	addi	sp, sp, 16	! block 18
	bne	t0, zero, beq_else.11035	
	lw	t0, -4(sp)	! block 19
	addi	t0, t0, 1	! block 19
	lw	t1, -8(sp)	! block 19
	sw	t0, -4(sp)	! block 19
	sw	t1, -8(sp)	! block 19
	beq zero, zero, 	loop.7086
beq_else.11035:
	li	t0, 1	! block 20
	ret
solve_each_element.2819:
	sw	t0, -4(sp)	! block 1
	sw	t1, -8(sp)	! block 1
	sw	t2, -12(sp)	! block 1
loop.7105:
	lw	t0, -4(sp)	! block 2
	slli	t1, t0, 2	! block 2
	lw	t0, -8(sp)	! block 2
	add	t0, t0, t1	! block 2
	lw	t0, 0(t0)	! block 2
	sw	t0, -16(sp)	! block 2
	li	t0, -1	! block 2
	lw	t1, -16(sp)	! block 2
	bne	t1, t0, beq_else.11036	
	ret
beq_else.11036:
	la	t2, startp.2498	
	lw	t0, -16(sp)	! block 4
	lw	t1, -12(sp)	! block 4
	subi	sp, sp, 24	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, solver.2721	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 24	! block 4
	sw	t0, -20(sp)	! block 4
	lw	t0, -20(sp)	! block 4
	bne	t0, zero, beq_else.11037	
	la	t1, objects.2479	
	lw	t0, -16(sp)	! block 5
	slli	t0, t0, 2	! block 5
	add	t0, t1, t0	! block 5
	lw	t0, 0(t0)	! block 5
	subi	sp, sp, 24	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, o_isinvert.2593	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 24	! block 5
	bne	t0, zero, beq_else.11038	
	ret
beq_else.11038:
	lw	t0, -4(sp)	! block 8
	addi	t0, t0, 1	! block 8
	lw	t1, -8(sp)	! block 8
	lw	t2, -12(sp)	! block 8
	sw	t0, -4(sp)	! block 8
	sw	t1, -8(sp)	! block 8
	sw	t2, -12(sp)	! block 8
	beq zero, zero, 	loop.7105
beq_else.11037:
	la	t0, solver_dist.2486	
	flw	f1, 0(t0)	! block 6
	la	tmp, l.6278	
	flw	f0, 0(tmp)	! block 6
	fless	t0, f0, f1	! block 6
	bne	t0, zero, beq_else.11039	
	jal	zero, beq_cont.11040	
beq_else.11039:
	la	t0, tmin.2488	
	flw	f0, 0(t0)	! block 10
	fless	t1, f1, f0	! block 10
	li	t0, 0	! block 10
	bne	t1, zero, beq_else.11041	
	jal	zero, beq_cont.11042	
beq_else.11041:
	la	tmp, l.7053	
	flw	f0, 0(tmp)	! block 12
	fadd	f0, f0, f1	! block 12
	fsw	f0, -24(sp)	! block 12
	lw	t1, -12(sp)	! block 12
	flw	f0, 0(t1)	! block 12
	flw	f1, -24(sp)	! block 12
	fmul	f0, f0, f1	! block 12
	la	t1, startp.2498	
	flw	f1, 0(t1)	! block 12
	fadd	f0, f0, f1	! block 12
	fsw	f0, -28(sp)	! block 12
	lw	t1, -12(sp)	! block 12
	flw	f0, 4(t1)	! block 12
	flw	f1, -24(sp)	! block 12
	fmul	f0, f0, f1	! block 12
	la	t1, startp.2498	
	flw	f1, 4(t1)	! block 12
	fadd	f0, f0, f1	! block 12
	fsw	f0, -32(sp)	! block 12
	lw	t1, -12(sp)	! block 12
	flw	f0, 8(t1)	! block 12
	flw	f1, -24(sp)	! block 12
	fmul	f0, f0, f1	! block 12
	la	t1, startp.2498	
	flw	f1, 8(t1)	! block 12
	fadd	f0, f0, f1	! block 12
	fsw	f0, -36(sp)	! block 12
	lw	t1, -8(sp)	! block 12
	flw	f0, -28(sp)	! block 12
	flw	f1, -32(sp)	! block 12
	flw	f2, -36(sp)	! block 12
	subi	sp, sp, 40	! block 12
	sw	ra, 0(sp)	! block 12
	jal	ra, check_all_inside.2804	! block 12
	lw	ra, 0(sp)	! block 12
	addi	sp, sp, 40	! block 12
	bne	t0, zero, beq_else.11043	
	jal	zero, beq_cont.11044	
beq_else.11043:
	la	t0, tmin.2488	
	flw	f0, -24(sp)	! block 14
	fsw	f0, 0(t0)	! block 14
	la	t0, intersection_point.2489	
	flw	f0, -28(sp)	! block 14
	flw	f1, -32(sp)	! block 14
	flw	f2, -36(sp)	! block 14
	subi	sp, sp, 40	! block 14
	sw	ra, 0(sp)	! block 14
	jal	ra, vecset.2549	! block 14
	lw	ra, 0(sp)	! block 14
	addi	sp, sp, 40	! block 14
	la	t1, intersected_object_id.2490	
	lw	t0, -16(sp)	! block 14
	sw	t0, 0(t1)	! block 14
	la	t1, intsec_rectside.2487	
	lw	t0, -20(sp)	! block 14
	sw	t0, 0(t1)	! block 14
beq_cont.11044:
beq_cont.11042:
beq_cont.11040:
	lw	t0, -4(sp)	! block 17
	addi	t0, t0, 1	! block 17
	lw	t1, -8(sp)	! block 17
	lw	t2, -12(sp)	! block 17
	sw	t0, -4(sp)	! block 17
	sw	t1, -8(sp)	! block 17
	sw	t2, -12(sp)	! block 17
	beq zero, zero, 	loop.7105
solve_one_or_network.2823:
	sw	t0, -4(sp)	! block 1
	sw	t1, -8(sp)	! block 1
	sw	t2, -12(sp)	! block 1
loop.7149:
	lw	t0, -4(sp)	! block 2
	slli	t1, t0, 2	! block 2
	lw	t0, -8(sp)	! block 2
	add	t0, t0, t1	! block 2
	lw	t1, 0(t0)	! block 2
	li	t0, -1	! block 2
	bne	t1, t0, beq_else.11045	
	ret
beq_else.11045:
	la	t0, and_net.2484	
	slli	t1, t1, 2	! block 4
	add	t0, t0, t1	! block 4
	lw	t1, 0(t0)	! block 4
	mv	t0, zero	! block 4
	lw	t2, -12(sp)	! block 4
	subi	sp, sp, 16	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, solve_each_element.2819	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 16	! block 4
	lw	t0, -4(sp)	! block 4
	addi	t0, t0, 1	! block 4
	lw	t1, -8(sp)	! block 4
	lw	t2, -12(sp)	! block 4
	sw	t0, -4(sp)	! block 4
	sw	t1, -8(sp)	! block 4
	sw	t2, -12(sp)	! block 4
	beq zero, zero, 	loop.7149
trace_or_matrix.2827:
	sw	t0, -4(sp)	! block 1
	sw	t1, -8(sp)	! block 1
	sw	t2, -12(sp)	! block 1
loop.7159:
	lw	t0, -4(sp)	! block 2
	slli	t1, t0, 2	! block 2
	lw	t0, -8(sp)	! block 2
	add	t0, t0, t1	! block 2
	lw	t0, 0(t0)	! block 2
	sw	t0, -16(sp)	! block 2
	lw	t0, -16(sp)	! block 2
	lw	t0, 0(t0)	! block 2
	li	t1, -1	! block 2
	bne	t0, t1, beq_else.11046	
	ret
beq_else.11046:
	li	t1, 99	! block 4
	bne	t0, t1, beq_else.11047	
	li	t0, 1	! block 5
	lw	t1, -16(sp)	! block 5
	lw	t2, -12(sp)	! block 5
	subi	sp, sp, 24	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, solve_one_or_network.2823	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 24	! block 5
	jal	zero, beq_cont.11048	
beq_else.11047:
	la	t2, startp.2498	
	lw	t1, -12(sp)	! block 6
	subi	sp, sp, 24	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, solver.2721	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 24	! block 6
	bne	t0, zero, beq_else.11049	
	jal	zero, beq_cont.11050	
beq_else.11049:
	la	t0, solver_dist.2486	
	flw	f1, 0(t0)	! block 8
	la	t0, tmin.2488	
	flw	f0, 0(t0)	! block 8
	fless	t0, f1, f0	! block 8
	bne	t0, zero, beq_else.11051	
	jal	zero, beq_cont.11052	
beq_else.11051:
	li	t0, 1	! block 10
	lw	t1, -16(sp)	! block 10
	lw	t2, -12(sp)	! block 10
	subi	sp, sp, 24	! block 10
	sw	ra, 0(sp)	! block 10
	jal	ra, solve_one_or_network.2823	! block 10
	lw	ra, 0(sp)	! block 10
	addi	sp, sp, 24	! block 10
beq_cont.11052:
beq_cont.11050:
beq_cont.11048:
	lw	t0, -4(sp)	! block 13
	addi	t0, t0, 1	! block 13
	lw	t1, -8(sp)	! block 13
	lw	t2, -12(sp)	! block 13
	sw	t0, -4(sp)	! block 13
	sw	t1, -8(sp)	! block 13
	sw	t2, -12(sp)	! block 13
	beq zero, zero, 	loop.7159
judge_intersection.2831:
	mv	t2, t0	! block 1
	la	tmp, l.7179	
	flw	f0, 0(tmp)	! block 1
	la	t0, tmin.2488	
	fsw	f0, 0(t0)	! block 1
	la	t0, or_net.2485	
	lw	t1, 0(t0)	! block 1
	mv	t0, zero	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, trace_or_matrix.2827	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	la	t0, tmin.2488	
	flw	f1, 0(t0)	! block 1
	la	tmp, l.7096	
	flw	f0, 0(tmp)	! block 1
	fless	t0, f0, f1	! block 1
	bne	t0, zero, beq_else.11053	
	li	t0, 0	! block 2
	ret
beq_else.11053:
	la	tmp, l.7189	
	flw	f0, 0(tmp)	! block 3
	fless	t0, f1, f0	! block 3
	ret
solve_each_element_fast.2833:
	sw	t0, -4(sp)	! block 1
	sw	t1, -8(sp)	! block 1
	sw	t2, -12(sp)	! block 1
loop.7190:
	lw	t0, -12(sp)	! block 2
	subi	sp, sp, 16	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, d_vec.2648	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 16	! block 2
	sw	t0, -16(sp)	! block 2
	lw	t0, -4(sp)	! block 2
	slli	t1, t0, 2	! block 2
	lw	t0, -8(sp)	! block 2
	add	t0, t0, t1	! block 2
	lw	t0, 0(t0)	! block 2
	sw	t0, -20(sp)	! block 2
	li	t0, -1	! block 2
	lw	t1, -20(sp)	! block 2
	bne	t1, t0, beq_else.11054	
	ret
beq_else.11054:
	lw	t0, -20(sp)	! block 4
	lw	t1, -12(sp)	! block 4
	subi	sp, sp, 24	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, solver_fast2.2762	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 24	! block 4
	sw	t0, -24(sp)	! block 4
	lw	t0, -24(sp)	! block 4
	bne	t0, zero, beq_else.11055	
	la	t1, objects.2479	
	lw	t0, -20(sp)	! block 5
	slli	t0, t0, 2	! block 5
	add	t0, t1, t0	! block 5
	lw	t0, 0(t0)	! block 5
	subi	sp, sp, 32	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, o_isinvert.2593	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 32	! block 5
	bne	t0, zero, beq_else.11056	
	ret
beq_else.11056:
	lw	t0, -4(sp)	! block 8
	addi	t0, t0, 1	! block 8
	lw	t1, -8(sp)	! block 8
	lw	t2, -12(sp)	! block 8
	sw	t0, -4(sp)	! block 8
	sw	t1, -8(sp)	! block 8
	sw	t2, -12(sp)	! block 8
	beq zero, zero, 	loop.7190
beq_else.11055:
	la	t0, solver_dist.2486	
	flw	f1, 0(t0)	! block 6
	la	tmp, l.6278	
	flw	f0, 0(tmp)	! block 6
	fless	t0, f0, f1	! block 6
	bne	t0, zero, beq_else.11057	
	jal	zero, beq_cont.11058	
beq_else.11057:
	la	t0, tmin.2488	
	flw	f0, 0(t0)	! block 10
	fless	t1, f1, f0	! block 10
	li	t0, 0	! block 10
	bne	t1, zero, beq_else.11059	
	jal	zero, beq_cont.11060	
beq_else.11059:
	la	tmp, l.7053	
	flw	f0, 0(tmp)	! block 12
	fadd	f0, f0, f1	! block 12
	fsw	f0, -28(sp)	! block 12
	lw	t1, -16(sp)	! block 12
	flw	f0, 0(t1)	! block 12
	flw	f1, -28(sp)	! block 12
	fmul	f0, f0, f1	! block 12
	la	t1, startp_fast.2499	
	flw	f1, 0(t1)	! block 12
	fadd	f0, f0, f1	! block 12
	fsw	f0, -32(sp)	! block 12
	lw	t1, -16(sp)	! block 12
	flw	f0, 4(t1)	! block 12
	flw	f1, -28(sp)	! block 12
	fmul	f0, f0, f1	! block 12
	la	t1, startp_fast.2499	
	flw	f1, 4(t1)	! block 12
	fadd	f0, f0, f1	! block 12
	fsw	f0, -36(sp)	! block 12
	lw	t1, -16(sp)	! block 12
	flw	f0, 8(t1)	! block 12
	flw	f1, -28(sp)	! block 12
	fmul	f0, f0, f1	! block 12
	la	t1, startp_fast.2499	
	flw	f1, 8(t1)	! block 12
	fadd	f0, f0, f1	! block 12
	fsw	f0, -40(sp)	! block 12
	lw	t1, -8(sp)	! block 12
	flw	f0, -32(sp)	! block 12
	flw	f1, -36(sp)	! block 12
	flw	f2, -40(sp)	! block 12
	subi	sp, sp, 48	! block 12
	sw	ra, 0(sp)	! block 12
	jal	ra, check_all_inside.2804	! block 12
	lw	ra, 0(sp)	! block 12
	addi	sp, sp, 48	! block 12
	bne	t0, zero, beq_else.11061	
	jal	zero, beq_cont.11062	
beq_else.11061:
	la	t0, tmin.2488	
	flw	f0, -28(sp)	! block 14
	fsw	f0, 0(t0)	! block 14
	la	t0, intersection_point.2489	
	flw	f0, -32(sp)	! block 14
	flw	f1, -36(sp)	! block 14
	flw	f2, -40(sp)	! block 14
	subi	sp, sp, 48	! block 14
	sw	ra, 0(sp)	! block 14
	jal	ra, vecset.2549	! block 14
	lw	ra, 0(sp)	! block 14
	addi	sp, sp, 48	! block 14
	la	t1, intersected_object_id.2490	
	lw	t0, -20(sp)	! block 14
	sw	t0, 0(t1)	! block 14
	la	t1, intsec_rectside.2487	
	lw	t0, -24(sp)	! block 14
	sw	t0, 0(t1)	! block 14
beq_cont.11062:
beq_cont.11060:
beq_cont.11058:
	lw	t0, -4(sp)	! block 17
	addi	t0, t0, 1	! block 17
	lw	t1, -8(sp)	! block 17
	lw	t2, -12(sp)	! block 17
	sw	t0, -4(sp)	! block 17
	sw	t1, -8(sp)	! block 17
	sw	t2, -12(sp)	! block 17
	beq zero, zero, 	loop.7190
solve_one_or_network_fast.2837:
	sw	t0, -4(sp)	! block 1
	sw	t1, -8(sp)	! block 1
	sw	t2, -12(sp)	! block 1
loop.7233:
	lw	t0, -4(sp)	! block 2
	slli	t1, t0, 2	! block 2
	lw	t0, -8(sp)	! block 2
	add	t0, t0, t1	! block 2
	lw	t1, 0(t0)	! block 2
	li	t0, -1	! block 2
	bne	t1, t0, beq_else.11063	
	ret
beq_else.11063:
	la	t0, and_net.2484	
	slli	t1, t1, 2	! block 4
	add	t0, t0, t1	! block 4
	lw	t1, 0(t0)	! block 4
	mv	t0, zero	! block 4
	lw	t2, -12(sp)	! block 4
	subi	sp, sp, 16	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, solve_each_element_fast.2833	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 16	! block 4
	lw	t0, -4(sp)	! block 4
	addi	t0, t0, 1	! block 4
	lw	t1, -8(sp)	! block 4
	lw	t2, -12(sp)	! block 4
	sw	t0, -4(sp)	! block 4
	sw	t1, -8(sp)	! block 4
	sw	t2, -12(sp)	! block 4
	beq zero, zero, 	loop.7233
trace_or_matrix_fast.2841:
	sw	t0, -4(sp)	! block 1
	sw	t1, -8(sp)	! block 1
	sw	t2, -12(sp)	! block 1
loop.7243:
	lw	t0, -4(sp)	! block 2
	slli	t1, t0, 2	! block 2
	lw	t0, -8(sp)	! block 2
	add	t0, t0, t1	! block 2
	lw	t0, 0(t0)	! block 2
	sw	t0, -16(sp)	! block 2
	lw	t0, -16(sp)	! block 2
	lw	t0, 0(t0)	! block 2
	li	t1, -1	! block 2
	bne	t0, t1, beq_else.11064	
	ret
beq_else.11064:
	li	t1, 99	! block 4
	bne	t0, t1, beq_else.11065	
	li	t0, 1	! block 5
	lw	t1, -16(sp)	! block 5
	lw	t2, -12(sp)	! block 5
	subi	sp, sp, 24	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, solve_one_or_network_fast.2837	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 24	! block 5
	jal	zero, beq_cont.11066	
beq_else.11065:
	lw	t1, -12(sp)	! block 6
	subi	sp, sp, 24	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, solver_fast2.2762	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 24	! block 6
	bne	t0, zero, beq_else.11067	
	jal	zero, beq_cont.11068	
beq_else.11067:
	la	t0, solver_dist.2486	
	flw	f1, 0(t0)	! block 8
	la	t0, tmin.2488	
	flw	f0, 0(t0)	! block 8
	fless	t0, f1, f0	! block 8
	bne	t0, zero, beq_else.11069	
	jal	zero, beq_cont.11070	
beq_else.11069:
	li	t0, 1	! block 10
	lw	t1, -16(sp)	! block 10
	lw	t2, -12(sp)	! block 10
	subi	sp, sp, 24	! block 10
	sw	ra, 0(sp)	! block 10
	jal	ra, solve_one_or_network_fast.2837	! block 10
	lw	ra, 0(sp)	! block 10
	addi	sp, sp, 24	! block 10
beq_cont.11070:
beq_cont.11068:
beq_cont.11066:
	lw	t0, -4(sp)	! block 13
	addi	t0, t0, 1	! block 13
	lw	t1, -8(sp)	! block 13
	lw	t2, -12(sp)	! block 13
	sw	t0, -4(sp)	! block 13
	sw	t1, -8(sp)	! block 13
	sw	t2, -12(sp)	! block 13
	beq zero, zero, 	loop.7243
judge_intersection_fast.2845:
	mv	t2, t0	! block 1
	la	tmp, l.7179	
	flw	f0, 0(tmp)	! block 1
	la	t0, tmin.2488	
	fsw	f0, 0(t0)	! block 1
	la	t0, or_net.2485	
	lw	t1, 0(t0)	! block 1
	mv	t0, zero	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, trace_or_matrix_fast.2841	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	la	t0, tmin.2488	
	flw	f1, 0(t0)	! block 1
	la	tmp, l.7096	
	flw	f0, 0(tmp)	! block 1
	fless	t0, f0, f1	! block 1
	bne	t0, zero, beq_else.11071	
	li	t0, 0	! block 2
	ret
beq_else.11071:
	la	tmp, l.7189	
	flw	f0, 0(tmp)	! block 3
	fless	t0, f1, f0	! block 3
	ret
get_nvector_rect.2847:
	sw	t0, -4(sp)	! block 1
	la	t0, intsec_rectside.2487	
	lw	t0, 0(t0)	! block 1
	sw	t0, -8(sp)	! block 1
	la	t0, nvector.2491	
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, vecbzero.2557	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	lw	t0, -8(sp)	! block 1
	subi	t0, t0, 1	! block 1
	sw	t0, -12(sp)	! block 1
	lw	t0, -12(sp)	! block 1
	slli	t1, t0, 2	! block 1
	lw	t0, -4(sp)	! block 1
	add	t0, t0, t1	! block 1
	flw	f0, 0(t0)	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, sgn.2541	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	fneg	f0, f0	! block 1
	la	t1, nvector.2491	
	lw	t0, -12(sp)	! block 1
	slli	t0, t0, 2	! block 1
	add	t0, t1, t0	! block 1
	fsw	f0, 0(t0)	! block 1
	ret
get_nvector_plane.2849:
	sw	t0, -4(sp)	! block 1
	lw	t0, -4(sp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_a.2597	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	fneg	f0, f0	! block 1
	la	t0, nvector.2491	
	fsw	f0, 0(t0)	! block 1
	lw	t0, -4(sp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_b.2599	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	fneg	f0, f0	! block 1
	la	t0, nvector.2491	
	fsw	f0, 4(t0)	! block 1
	lw	t0, -4(sp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_c.2601	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	fneg	f0, f0	! block 1
	la	t0, nvector.2491	
	fsw	f0, 8(t0)	! block 1
	ret
get_nvector_second.2851:
	sw	t0, -4(sp)	! block 1
	la	t0, intersection_point.2489	
	flw	f0, 0(t0)	! block 1
	fsw	f0, -8(sp)	! block 1
	lw	t0, -4(sp)	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_x.2605	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	flw	f1, -8(sp)	! block 1
	fsub	f0, f1, f0	! block 1
	fsw	f0, -12(sp)	! block 1
	la	t0, intersection_point.2489	
	flw	f0, 4(t0)	! block 1
	fsw	f0, -16(sp)	! block 1
	lw	t0, -4(sp)	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_y.2607	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	flw	f1, -16(sp)	! block 1
	fsub	f0, f1, f0	! block 1
	fsw	f0, -20(sp)	! block 1
	la	t0, intersection_point.2489	
	flw	f0, 8(t0)	! block 1
	fsw	f0, -24(sp)	! block 1
	lw	t0, -4(sp)	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_z.2609	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	flw	f1, -24(sp)	! block 1
	fsub	f0, f1, f0	! block 1
	fsw	f0, -28(sp)	! block 1
	lw	t0, -4(sp)	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_a.2597	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	flw	f1, -12(sp)	! block 1
	fmul	f0, f0, f1	! block 1
	fsw	f0, -32(sp)	! block 1
	lw	t0, -4(sp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_b.2599	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	flw	f1, -20(sp)	! block 1
	fmul	f0, f0, f1	! block 1
	fsw	f0, -36(sp)	! block 1
	lw	t0, -4(sp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_c.2601	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	flw	f1, -28(sp)	! block 1
	fmul	f0, f0, f1	! block 1
	fsw	f0, -40(sp)	! block 1
	lw	t0, -4(sp)	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_isrot.2595	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	bne	t0, zero, beq_else.11072	
	la	t0, nvector.2491	
	flw	f0, -32(sp)	! block 2
	fsw	f0, 0(t0)	! block 2
	la	t0, nvector.2491	
	flw	f0, -36(sp)	! block 2
	fsw	f0, 4(t0)	! block 2
	la	t0, nvector.2491	
	flw	f0, -40(sp)	! block 2
	fsw	f0, 8(t0)	! block 2
	jal	zero, beq_cont.11073	
beq_else.11072:
	lw	t0, -4(sp)	! block 3
	subi	sp, sp, 48	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_r3.2625	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 48	! block 3
	flw	f1, -20(sp)	! block 3
	fmul	f0, f0, f1	! block 3
	fsw	f0, -44(sp)	! block 3
	lw	t0, -4(sp)	! block 3
	subi	sp, sp, 48	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_r2.2623	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 48	! block 3
	flw	f1, -28(sp)	! block 3
	fmul	f0, f0, f1	! block 3
	flw	f1, -44(sp)	! block 3
	fadd	f0, f1, f0	! block 3
	fhalf	f0, f0	! block 3
	flw	f1, -32(sp)	! block 3
	fadd	f0, f0, f1	! block 3
	la	t0, nvector.2491	
	fsw	f0, 0(t0)	! block 3
	lw	t0, -4(sp)	! block 3
	subi	sp, sp, 48	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_r3.2625	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 48	! block 3
	flw	f1, -12(sp)	! block 3
	fmul	f0, f0, f1	! block 3
	fsw	f0, -48(sp)	! block 3
	lw	t0, -4(sp)	! block 3
	subi	sp, sp, 56	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_r1.2621	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 56	! block 3
	flw	f1, -28(sp)	! block 3
	fmul	f0, f0, f1	! block 3
	flw	f1, -48(sp)	! block 3
	fadd	f0, f1, f0	! block 3
	fhalf	f0, f0	! block 3
	flw	f1, -36(sp)	! block 3
	fadd	f0, f0, f1	! block 3
	la	t0, nvector.2491	
	fsw	f0, 4(t0)	! block 3
	lw	t0, -4(sp)	! block 3
	subi	sp, sp, 56	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_r2.2623	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 56	! block 3
	flw	f1, -12(sp)	! block 3
	fmul	f0, f0, f1	! block 3
	fsw	f0, -52(sp)	! block 3
	lw	t0, -4(sp)	! block 3
	subi	sp, sp, 56	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_r1.2621	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 56	! block 3
	flw	f1, -20(sp)	! block 3
	fmul	f0, f0, f1	! block 3
	flw	f1, -52(sp)	! block 3
	fadd	f0, f1, f0	! block 3
	fhalf	f0, f0	! block 3
	flw	f1, -40(sp)	! block 3
	fadd	f0, f0, f1	! block 3
	la	t0, nvector.2491	
	fsw	f0, 8(t0)	! block 3
beq_cont.11073:
	lw	t0, -4(sp)	! block 4
	subi	sp, sp, 56	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, o_isinvert.2593	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 56	! block 4
	mv	t1, t0	! block 4
	la	t0, nvector.2491	
	jal	zero, vecunit_sgn.2562	! block 4
get_nvector.2853:
	sw	t0, -4(sp)	! block 1
	sw	t1, -8(sp)	! block 1
	lw	t0, -4(sp)	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_form.2589	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	li	t1, 1	! block 1
	bne	t0, t1, beq_else.11074	
	lw	t0, -8(sp)	! block 2
	jal	zero, get_nvector_rect.2847	! block 2
beq_else.11074:
	li	t1, 2	! block 3
	bne	t0, t1, beq_else.11075	
	lw	t0, -4(sp)	! block 4
	jal	zero, get_nvector_plane.2849	! block 4
beq_else.11075:
	lw	t0, -4(sp)	! block 5
	jal	zero, get_nvector_second.2851	! block 5
utexture.2856:
	sw	t0, -4(sp)	! block 1
	sw	t1, -8(sp)	! block 1
	lw	t0, -4(sp)	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_texturetype.2587	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	sw	t0, -12(sp)	! block 1
	lw	t0, -4(sp)	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_color_red.2615	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	la	t0, texture_color.2492	
	fsw	f0, 0(t0)	! block 1
	lw	t0, -4(sp)	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_color_green.2617	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	la	t0, texture_color.2492	
	fsw	f0, 4(t0)	! block 1
	lw	t0, -4(sp)	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_color_blue.2619	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	la	t0, texture_color.2492	
	fsw	f0, 8(t0)	! block 1
	li	t0, 1	! block 1
	lw	t1, -12(sp)	! block 1
	bne	t1, t0, beq_else.11076	
	lw	t0, -8(sp)	! block 2
	flw	f0, 0(t0)	! block 2
	fsw	f0, -16(sp)	! block 2
	lw	t0, -4(sp)	! block 2
	subi	sp, sp, 24	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, o_param_x.2605	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 24	! block 2
	flw	f1, -16(sp)	! block 2
	fsub	f2, f1, f0	! block 2
	la	tmp, l.7382	
	flw	f0, 0(tmp)	! block 2
	fmul	f0, f0, f2	! block 2
	floor	f0, f0	! block 2
	la	tmp, l.7383	
	flw	f1, 0(tmp)	! block 2
	fmul	f0, f0, f1	! block 2
	fsub	f0, f2, f0	! block 2
	la	tmp, l.7366	
	flw	f1, 0(tmp)	! block 2
	fless	t0, f0, f1	! block 2
	sw	t0, -20(sp)	! block 2
	lw	t0, -8(sp)	! block 2
	flw	f0, 8(t0)	! block 2
	fsw	f0, -24(sp)	! block 2
	lw	t0, -4(sp)	! block 2
	subi	sp, sp, 32	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, o_param_z.2609	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 32	! block 2
	flw	f1, -24(sp)	! block 2
	fsub	f2, f1, f0	! block 2
	la	tmp, l.7382	
	flw	f0, 0(tmp)	! block 2
	fmul	f0, f0, f2	! block 2
	floor	f0, f0	! block 2
	la	tmp, l.7383	
	flw	f1, 0(tmp)	! block 2
	fmul	f0, f0, f1	! block 2
	fsub	f0, f2, f0	! block 2
	la	tmp, l.7366	
	flw	f1, 0(tmp)	! block 2
	fless	t1, f0, f1	! block 2
	lw	t0, -20(sp)	! block 2
	bne	t0, zero, beq_else.11077	
	bne	t1, zero, beq_else.11079	
	la	tmp, l.7357	
	flw	f0, 0(tmp)	! block 6
	jal	zero, beq_cont.11080	
beq_else.11079:
	la	tmp, l.6278	
	flw	f0, 0(tmp)	! block 7
beq_cont.11080:
	jal	zero, beq_cont.11078	
beq_else.11077:
	bne	t1, zero, beq_else.11081	
	la	tmp, l.6278	
	flw	f0, 0(tmp)	! block 9
	jal	zero, beq_cont.11082	
beq_else.11081:
	la	tmp, l.7357	
	flw	f0, 0(tmp)	! block 10
beq_cont.11082:
beq_cont.11078:
	la	t0, texture_color.2492	
	fsw	f0, 4(t0)	! block 12
	ret
beq_else.11076:
	li	t0, 2	! block 3
	lw	t1, -12(sp)	! block 3
	bne	t1, t0, beq_else.11083	
	lw	t0, -8(sp)	! block 13
	flw	f0, 4(t0)	! block 13
	la	tmp, l.7374	
	flw	f1, 0(tmp)	! block 13
	fmul	f0, f0, f1	! block 13
	subi	sp, sp, 32	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, sin.2525	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 32	! block 13
	fsqr	f2, f0	! block 13
	la	tmp, l.7357	
	flw	f0, 0(tmp)	! block 13
	fmul	f0, f0, f2	! block 13
	la	t0, texture_color.2492	
	fsw	f0, 0(t0)	! block 13
	la	tmp, l.7357	
	flw	f0, 0(tmp)	! block 13
	la	tmp, l.6256	
	flw	f1, 0(tmp)	! block 13
	fsub	f1, f1, f2	! block 13
	fmul	f0, f0, f1	! block 13
	la	t0, texture_color.2492	
	fsw	f0, 4(t0)	! block 13
	ret
beq_else.11083:
	li	t0, 3	! block 14
	lw	t1, -12(sp)	! block 14
	bne	t1, t0, beq_else.11084	
	lw	t0, -8(sp)	! block 15
	flw	f0, 0(t0)	! block 15
	fsw	f0, -28(sp)	! block 15
	lw	t0, -4(sp)	! block 15
	subi	sp, sp, 32	! block 15
	sw	ra, 0(sp)	! block 15
	jal	ra, o_param_x.2605	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 32	! block 15
	flw	f1, -28(sp)	! block 15
	fsub	f0, f1, f0	! block 15
	fsw	f0, -32(sp)	! block 15
	lw	t0, -8(sp)	! block 15
	flw	f0, 8(t0)	! block 15
	fsw	f0, -36(sp)	! block 15
	lw	t0, -4(sp)	! block 15
	subi	sp, sp, 40	! block 15
	sw	ra, 0(sp)	! block 15
	jal	ra, o_param_z.2609	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 40	! block 15
	flw	f1, -36(sp)	! block 15
	fsub	f1, f1, f0	! block 15
	flw	f0, -32(sp)	! block 15
	fsqr	f0, f0	! block 15
	fsqr	f1, f1	! block 15
	fadd	f0, f0, f1	! block 15
	fsqrt	f1, f0	! block 15
	la	tmp, l.7366	
	flw	f0, 0(tmp)	! block 15
	finv	f0, f0	! block 15
	fmul	f1, f1, f0	! block 15
	floor	f0, f1	! block 15
	fsub	f0, f1, f0	! block 15
	la	tmp, l.7347	
	flw	f1, 0(tmp)	! block 15
	fmul	f0, f0, f1	! block 15
	subi	sp, sp, 40	! block 15
	sw	ra, 0(sp)	! block 15
	jal	ra, cos.2533	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 40	! block 15
	fsqr	f1, f0	! block 15
	la	tmp, l.7357	
	flw	f0, 0(tmp)	! block 15
	fmul	f0, f0, f1	! block 15
	la	t0, texture_color.2492	
	fsw	f0, 4(t0)	! block 15
	la	tmp, l.6256	
	flw	f0, 0(tmp)	! block 15
	fsub	f0, f0, f1	! block 15
	la	tmp, l.7357	
	flw	f1, 0(tmp)	! block 15
	fmul	f0, f0, f1	! block 15
	la	t0, texture_color.2492	
	fsw	f0, 8(t0)	! block 15
	ret
beq_else.11084:
	li	t0, 4	! block 16
	lw	t1, -12(sp)	! block 16
	bne	t1, t0, beq_else.11085	
	lw	t0, -8(sp)	! block 17
	flw	f0, 0(t0)	! block 17
	fsw	f0, -40(sp)	! block 17
	lw	t0, -4(sp)	! block 17
	subi	sp, sp, 48	! block 17
	sw	ra, 0(sp)	! block 17
	jal	ra, o_param_x.2605	! block 17
	lw	ra, 0(sp)	! block 17
	addi	sp, sp, 48	! block 17
	flw	f1, -40(sp)	! block 17
	fsub	f0, f1, f0	! block 17
	fsw	f0, -44(sp)	! block 17
	lw	t0, -4(sp)	! block 17
	subi	sp, sp, 48	! block 17
	sw	ra, 0(sp)	! block 17
	jal	ra, o_param_a.2597	! block 17
	lw	ra, 0(sp)	! block 17
	addi	sp, sp, 48	! block 17
	fsqrt	f1, f0	! block 17
	flw	f0, -44(sp)	! block 17
	fmul	f0, f0, f1	! block 17
	fsw	f0, -48(sp)	! block 17
	lw	t0, -8(sp)	! block 17
	flw	f0, 8(t0)	! block 17
	fsw	f0, -52(sp)	! block 17
	lw	t0, -4(sp)	! block 17
	subi	sp, sp, 56	! block 17
	sw	ra, 0(sp)	! block 17
	jal	ra, o_param_z.2609	! block 17
	lw	ra, 0(sp)	! block 17
	addi	sp, sp, 56	! block 17
	flw	f1, -52(sp)	! block 17
	fsub	f0, f1, f0	! block 17
	fsw	f0, -56(sp)	! block 17
	lw	t0, -4(sp)	! block 17
	subi	sp, sp, 64	! block 17
	sw	ra, 0(sp)	! block 17
	jal	ra, o_param_c.2601	! block 17
	lw	ra, 0(sp)	! block 17
	addi	sp, sp, 64	! block 17
	fsqrt	f1, f0	! block 17
	flw	f0, -56(sp)	! block 17
	fmul	f2, f0, f1	! block 17
	flw	f0, -48(sp)	! block 17
	fsqr	f0, f0	! block 17
	fsqr	f1, f2	! block 17
	fadd	f0, f0, f1	! block 17
	fsw	f0, -60(sp)	! block 17
	flw	f0, -48(sp)	! block 17
	fabs	f0, f0	! block 17
	la	tmp, l.7342	
	flw	f1, 0(tmp)	! block 17
	fless	t0, f0, f1	! block 17
	bne	t0, zero, beq_else.11086	
	flw	f0, -48(sp)	! block 19
	finv	f0, f0	! block 19
	fmul	f0, f2, f0	! block 19
	fabs	f0, f0	! block 19
	subi	sp, sp, 64	! block 19
	sw	ra, 0(sp)	! block 19
	jal	ra, atan.2537	! block 19
	lw	ra, 0(sp)	! block 19
	addi	sp, sp, 64	! block 19
	la	tmp, l.7346	
	flw	f1, 0(tmp)	! block 19
	fmul	f0, f0, f1	! block 19
	la	tmp, l.7347	
	flw	f1, 0(tmp)	! block 19
	finv	f1, f1	! block 19
	fmul	f1, f0, f1	! block 19
	jal	zero, beq_cont.11087	
beq_else.11086:
	la	tmp, l.7343	
	flw	f1, 0(tmp)	! block 20
beq_cont.11087:
	floor	f0, f1	! block 21
	fsub	f0, f1, f0	! block 21
	fsw	f0, -64(sp)	! block 21
	lw	t0, -8(sp)	! block 21
	flw	f0, 4(t0)	! block 21
	fsw	f0, -68(sp)	! block 21
	lw	t0, -4(sp)	! block 21
	subi	sp, sp, 72	! block 21
	sw	ra, 0(sp)	! block 21
	jal	ra, o_param_y.2607	! block 21
	lw	ra, 0(sp)	! block 21
	addi	sp, sp, 72	! block 21
	flw	f1, -68(sp)	! block 21
	fsub	f0, f1, f0	! block 21
	fsw	f0, -72(sp)	! block 21
	lw	t0, -4(sp)	! block 21
	subi	sp, sp, 80	! block 21
	sw	ra, 0(sp)	! block 21
	jal	ra, o_param_b.2599	! block 21
	lw	ra, 0(sp)	! block 21
	addi	sp, sp, 80	! block 21
	fsqrt	f1, f0	! block 21
	flw	f0, -72(sp)	! block 21
	fmul	f2, f0, f1	! block 21
	flw	f0, -60(sp)	! block 21
	fabs	f0, f0	! block 21
	la	tmp, l.7342	
	flw	f1, 0(tmp)	! block 21
	fless	t0, f0, f1	! block 21
	bne	t0, zero, beq_else.11088	
	flw	f0, -60(sp)	! block 22
	finv	f0, f0	! block 22
	fmul	f0, f2, f0	! block 22
	fabs	f0, f0	! block 22
	subi	sp, sp, 80	! block 22
	sw	ra, 0(sp)	! block 22
	jal	ra, atan.2537	! block 22
	lw	ra, 0(sp)	! block 22
	addi	sp, sp, 80	! block 22
	la	tmp, l.7346	
	flw	f1, 0(tmp)	! block 22
	fmul	f0, f0, f1	! block 22
	la	tmp, l.7347	
	flw	f1, 0(tmp)	! block 22
	finv	f1, f1	! block 22
	fmul	f1, f0, f1	! block 22
	jal	zero, beq_cont.11089	
beq_else.11088:
	la	tmp, l.7343	
	flw	f1, 0(tmp)	! block 23
beq_cont.11089:
	floor	f0, f1	! block 24
	fsub	f3, f1, f0	! block 24
	la	tmp, l.7355	
	flw	f1, 0(tmp)	! block 24
	la	tmp, l.7356	
	flw	f2, 0(tmp)	! block 24
	flw	f0, -64(sp)	! block 24
	fsub	f0, f2, f0	! block 24
	fsqr	f0, f0	! block 24
	fsub	f0, f1, f0	! block 24
	la	tmp, l.7356	
	flw	f1, 0(tmp)	! block 24
	fsub	f1, f1, f3	! block 24
	fsqr	f1, f1	! block 24
	fsub	f0, f0, f1	! block 24
	fisneg	t0, f0	! block 24
	bne	t0, zero, beq_else.11090	
	jal	zero, beq_cont.11091	
beq_else.11090:
	la	tmp, l.6278	
	flw	f0, 0(tmp)	! block 26
beq_cont.11091:
	la	tmp, l.7357	
	flw	f1, 0(tmp)	! block 27
	fmul	f0, f1, f0	! block 27
	la	tmp, l.7358	
	flw	f1, 0(tmp)	! block 27
	finv	f1, f1	! block 27
	fmul	f0, f0, f1	! block 27
	la	t0, texture_color.2492	
	fsw	f0, 8(t0)	! block 27
	ret
beq_else.11085:
	ret
add_light.2859:
	fsw	f1, -4(sp)	! block 1
	fsw	f2, -8(sp)	! block 1
	fispos	t0, f0	! block 1
	bne	t0, zero, beq_else.11092	
	jal	zero, beq_cont.11093	
beq_else.11092:
	la	t0, rgb.2494	
	la	t1, texture_color.2492	
	subi	sp, sp, 16	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, vecaccum.2573	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 16	! block 3
beq_cont.11093:
	flw	f0, -4(sp)	! block 4
	fispos	t0, f0	! block 4
	bne	t0, zero, beq_else.11094	
	ret
beq_else.11094:
	flw	f0, -4(sp)	! block 6
	fsqr	f0, f0	! block 6
	fsqr	f1, f0	! block 6
	flw	f0, -8(sp)	! block 6
	fmul	f1, f1, f0	! block 6
	la	t0, rgb.2494	
	flw	f0, 0(t0)	! block 6
	fadd	f0, f0, f1	! block 6
	la	t0, rgb.2494	
	fsw	f0, 0(t0)	! block 6
	la	t0, rgb.2494	
	flw	f0, 4(t0)	! block 6
	fadd	f0, f0, f1	! block 6
	la	t0, rgb.2494	
	fsw	f0, 4(t0)	! block 6
	la	t0, rgb.2494	
	flw	f0, 8(t0)	! block 6
	fadd	f0, f0, f1	! block 6
	la	t0, rgb.2494	
	fsw	f0, 8(t0)	! block 6
	ret
trace_reflections.2863:
	sw	t0, -4(sp)	! block 1
	fsw	f0, -8(sp)	! block 1
	fsw	f1, -12(sp)	! block 1
	sw	t1, -16(sp)	! block 1
loop.7405:
	lw	t0, -4(sp)	! block 2
	blt	t0, zero, bge_else.11095	
	la	t1, reflections.2506	
	lw	t0, -4(sp)	! block 3
	slli	t0, t0, 2	! block 3
	add	t0, t1, t0	! block 3
	lw	t0, 0(t0)	! block 3
	sw	t0, -20(sp)	! block 3
	lw	t0, -20(sp)	! block 3
	subi	sp, sp, 24	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, r_dvec.2654	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 24	! block 3
	sw	t0, -24(sp)	! block 3
	lw	t0, -24(sp)	! block 3
	subi	sp, sp, 32	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, judge_intersection_fast.2845	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 32	! block 3
	bne	t0, zero, beq_else.11096	
	jal	zero, beq_cont.11097	
beq_else.11096:
	la	t0, intersected_object_id.2490	
	lw	t0, 0(t0)	! block 6
	slli	t0, t0, 2	! block 6
	la	t1, intsec_rectside.2487	
	lw	t1, 0(t1)	! block 6
	add	t0, t0, t1	! block 6
	sw	t0, -28(sp)	! block 6
	lw	t0, -20(sp)	! block 6
	subi	sp, sp, 32	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, r_surface_id.2652	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 32	! block 6
	lw	t1, -28(sp)	! block 6
	bne	t1, t0, beq_else.11098	
	la	t0, or_net.2485	
	lw	t1, 0(t0)	! block 7
	mv	t0, zero	! block 7
	subi	sp, sp, 32	! block 7
	sw	ra, 0(sp)	! block 7
	jal	ra, shadow_check_one_or_matrix.2816	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 32	! block 7
	bne	t0, zero, beq_else.11100	
	lw	t0, -24(sp)	! block 9
	subi	sp, sp, 32	! block 9
	sw	ra, 0(sp)	! block 9
	jal	ra, d_vec.2648	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 32	! block 9
	mv	t1, t0	! block 9
	la	t0, nvector.2491	
	subi	sp, sp, 32	! block 9
	sw	ra, 0(sp)	! block 9
	jal	ra, veciprod.2565	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 32	! block 9
	fsw	f0, -32(sp)	! block 9
	lw	t0, -20(sp)	! block 9
	subi	sp, sp, 40	! block 9
	sw	ra, 0(sp)	! block 9
	jal	ra, r_bright.2656	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 40	! block 9
	fsw	f0, -36(sp)	! block 9
	flw	f1, -36(sp)	! block 9
	flw	f0, -8(sp)	! block 9
	fmul	f1, f0, f1	! block 9
	flw	f0, -32(sp)	! block 9
	fmul	f0, f1, f0	! block 9
	fsw	f0, -40(sp)	! block 9
	lw	t0, -24(sp)	! block 9
	subi	sp, sp, 48	! block 9
	sw	ra, 0(sp)	! block 9
	jal	ra, d_vec.2648	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 48	! block 9
	mv	t1, t0	! block 9
	lw	t0, -16(sp)	! block 9
	subi	sp, sp, 48	! block 9
	sw	ra, 0(sp)	! block 9
	jal	ra, veciprod.2565	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 48	! block 9
	flw	f1, -36(sp)	! block 9
	fmul	f1, f0, f1	! block 9
	flw	f0, -40(sp)	! block 9
	flw	f2, -12(sp)	! block 9
	subi	sp, sp, 48	! block 9
	sw	ra, 0(sp)	! block 9
	jal	ra, add_light.2859	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 48	! block 9
	jal	zero, beq_cont.11101	
beq_else.11100:
beq_cont.11101:
	jal	zero, beq_cont.11099	
beq_else.11098:
beq_cont.11099:
beq_cont.11097:
	lw	t0, -4(sp)	! block 13
	subi	t0, t0, 1	! block 13
	flw	f0, -8(sp)	! block 13
	flw	f1, -12(sp)	! block 13
	lw	t1, -16(sp)	! block 13
	sw	t0, -4(sp)	! block 13
	fsw	f0, -8(sp)	! block 13
	fsw	f1, -12(sp)	! block 13
	sw	t1, -16(sp)	! block 13
	beq zero, zero, 	loop.7405
bge_else.11095:
	ret
trace_ray.2868:
	sw	t0, -4(sp)	! block 1
	fsw	f0, -8(sp)	! block 1
	sw	t1, -12(sp)	! block 1
	sw	t2, -16(sp)	! block 1
	fsw	f1, -20(sp)	! block 1
loop.7434:
	li	t1, 4	! block 2
	lw	t0, -4(sp)	! block 2
	blt	t1, t0, bge_else.11102	
	lw	t0, -16(sp)	! block 3
	subi	sp, sp, 24	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, p_surface_ids.2633	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 24	! block 3
	sw	t0, -24(sp)	! block 3
	lw	t0, -12(sp)	! block 3
	subi	sp, sp, 32	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, judge_intersection.2831	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 32	! block 3
	bne	t0, zero, beq_else.11103	
	li	t1, -1	! block 5
	lw	t0, -4(sp)	! block 5
	slli	t2, t0, 2	! block 5
	lw	t0, -24(sp)	! block 5
	add	t0, t0, t2	! block 5
	sw	t1, 0(t0)	! block 5
	lw	t0, -4(sp)	! block 5
	bne	t0, zero, beq_else.11104	
	ret
beq_else.11104:
	la	t1, light.2482	
	lw	t0, -12(sp)	! block 8
	subi	sp, sp, 32	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, veciprod.2565	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 32	! block 8
	fneg	f1, f0	! block 8
	fispos	t0, f1	! block 8
	bne	t0, zero, beq_else.11105	
	ret
beq_else.11105:
	fsqr	f0, f1	! block 10
	fmul	f1, f0, f1	! block 10
	flw	f0, -8(sp)	! block 10
	fmul	f0, f1, f0	! block 10
	la	t0, beam.2483	
	flw	f1, 0(t0)	! block 10
	fmul	f1, f0, f1	! block 10
	la	t0, rgb.2494	
	flw	f0, 0(t0)	! block 10
	fadd	f0, f0, f1	! block 10
	la	t0, rgb.2494	
	fsw	f0, 0(t0)	! block 10
	la	t0, rgb.2494	
	flw	f0, 4(t0)	! block 10
	fadd	f0, f0, f1	! block 10
	la	t0, rgb.2494	
	fsw	f0, 4(t0)	! block 10
	la	t0, rgb.2494	
	flw	f0, 8(t0)	! block 10
	fadd	f0, f0, f1	! block 10
	la	t0, rgb.2494	
	fsw	f0, 8(t0)	! block 10
	ret
beq_else.11103:
	la	t0, intersected_object_id.2490	
	lw	t0, 0(t0)	! block 6
	sw	t0, -28(sp)	! block 6
	la	t1, objects.2479	
	lw	t0, -28(sp)	! block 6
	slli	t0, t0, 2	! block 6
	add	t0, t1, t0	! block 6
	lw	t0, 0(t0)	! block 6
	sw	t0, -32(sp)	! block 6
	lw	t0, -32(sp)	! block 6
	subi	sp, sp, 40	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, o_reflectiontype.2591	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 40	! block 6
	sw	t0, -36(sp)	! block 6
	lw	t0, -32(sp)	! block 6
	subi	sp, sp, 40	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, o_diffuse.2611	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 40	! block 6
	flw	f1, -8(sp)	! block 6
	fmul	f0, f0, f1	! block 6
	fsw	f0, -40(sp)	! block 6
	lw	t0, -32(sp)	! block 6
	lw	t1, -12(sp)	! block 6
	subi	sp, sp, 48	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, get_nvector.2853	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 48	! block 6
	la	t0, startp.2498	
	la	t1, intersection_point.2489	
	subi	sp, sp, 48	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, veccpy.2559	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 48	! block 6
	la	t1, intersection_point.2489	
	lw	t0, -32(sp)	! block 6
	subi	sp, sp, 48	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, utexture.2856	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 48	! block 6
	lw	t0, -28(sp)	! block 6
	slli	t0, t0, 2	! block 6
	la	t1, intsec_rectside.2487	
	lw	t1, 0(t1)	! block 6
	add	t1, t0, t1	! block 6
	lw	t0, -4(sp)	! block 6
	slli	t2, t0, 2	! block 6
	lw	t0, -24(sp)	! block 6
	add	t0, t0, t2	! block 6
	sw	t1, 0(t0)	! block 6
	lw	t0, -16(sp)	! block 6
	subi	sp, sp, 48	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, p_intersection_points.2631	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 48	! block 6
	lw	t1, -4(sp)	! block 6
	slli	t1, t1, 2	! block 6
	add	t0, t0, t1	! block 6
	lw	t0, 0(t0)	! block 6
	la	t1, intersection_point.2489	
	subi	sp, sp, 48	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, veccpy.2559	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 48	! block 6
	lw	t0, -16(sp)	! block 6
	subi	sp, sp, 48	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, p_calc_diffuse.2635	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 48	! block 6
	sw	t0, -44(sp)	! block 6
	lw	t0, -32(sp)	! block 6
	subi	sp, sp, 48	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, o_diffuse.2611	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 48	! block 6
	la	tmp, l.7356	
	flw	f1, 0(tmp)	! block 6
	fless	t0, f0, f1	! block 6
	li	t1, 0	! block 6
	bne	t0, zero, beq_else.11106	
	li	t1, 1	! block 11
	lw	t0, -4(sp)	! block 11
	slli	t2, t0, 2	! block 11
	lw	t0, -44(sp)	! block 11
	add	t0, t0, t2	! block 11
	sw	t1, 0(t0)	! block 11
	lw	t0, -16(sp)	! block 11
	subi	sp, sp, 48	! block 11
	sw	ra, 0(sp)	! block 11
	jal	ra, p_energy.2637	! block 11
	lw	ra, 0(sp)	! block 11
	addi	sp, sp, 48	! block 11
	sw	t0, -48(sp)	! block 11
	lw	t0, -4(sp)	! block 11
	slli	t1, t0, 2	! block 11
	lw	t0, -48(sp)	! block 11
	add	t0, t0, t1	! block 11
	lw	t0, 0(t0)	! block 11
	la	t1, texture_color.2492	
	subi	sp, sp, 56	! block 11
	sw	ra, 0(sp)	! block 11
	jal	ra, veccpy.2559	! block 11
	lw	ra, 0(sp)	! block 11
	addi	sp, sp, 56	! block 11
	lw	t0, -4(sp)	! block 11
	slli	t1, t0, 2	! block 11
	lw	t0, -48(sp)	! block 11
	add	t0, t0, t1	! block 11
	lw	t0, 0(t0)	! block 11
	la	tmp, l.7470	
	flw	f1, 0(tmp)	! block 11
	flw	f0, -40(sp)	! block 11
	fmul	f0, f1, f0	! block 11
	subi	sp, sp, 56	! block 11
	sw	ra, 0(sp)	! block 11
	jal	ra, vecscale.2580	! block 11
	lw	ra, 0(sp)	! block 11
	addi	sp, sp, 56	! block 11
	lw	t0, -16(sp)	! block 11
	subi	sp, sp, 56	! block 11
	sw	ra, 0(sp)	! block 11
	jal	ra, p_nvectors.2646	! block 11
	lw	ra, 0(sp)	! block 11
	addi	sp, sp, 56	! block 11
	lw	t1, -4(sp)	! block 11
	slli	t1, t1, 2	! block 11
	add	t0, t0, t1	! block 11
	lw	t0, 0(t0)	! block 11
	la	t1, nvector.2491	
	subi	sp, sp, 56	! block 11
	sw	ra, 0(sp)	! block 11
	jal	ra, veccpy.2559	! block 11
	lw	ra, 0(sp)	! block 11
	addi	sp, sp, 56	! block 11
	jal	zero, beq_cont.11107	
beq_else.11106:
	lw	t0, -4(sp)	! block 12
	slli	t2, t0, 2	! block 12
	lw	t0, -44(sp)	! block 12
	add	t0, t0, t2	! block 12
	sw	t1, 0(t0)	! block 12
beq_cont.11107:
	la	tmp, l.7478	
	flw	f0, 0(tmp)	! block 13
	fsw	f0, -52(sp)	! block 13
	la	t1, nvector.2491	
	lw	t0, -12(sp)	! block 13
	subi	sp, sp, 56	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, veciprod.2565	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 56	! block 13
	flw	f1, -52(sp)	! block 13
	fmul	f0, f1, f0	! block 13
	la	t1, nvector.2491	
	lw	t0, -12(sp)	! block 13
	subi	sp, sp, 56	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, vecaccum.2573	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 56	! block 13
	lw	t0, -32(sp)	! block 13
	subi	sp, sp, 56	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, o_hilight.2613	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 56	! block 13
	flw	f1, -8(sp)	! block 13
	fmul	f0, f0, f1	! block 13
	fsw	f0, -56(sp)	! block 13
	la	t0, or_net.2485	
	lw	t1, 0(t0)	! block 13
	mv	t0, zero	! block 13
	subi	sp, sp, 64	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, shadow_check_one_or_matrix.2816	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 64	! block 13
	bne	t0, zero, beq_else.11108	
	la	t0, nvector.2491	
	la	t1, light.2482	
	subi	sp, sp, 64	! block 14
	sw	ra, 0(sp)	! block 14
	jal	ra, veciprod.2565	! block 14
	lw	ra, 0(sp)	! block 14
	addi	sp, sp, 64	! block 14
	fneg	f1, f0	! block 14
	flw	f0, -40(sp)	! block 14
	fmul	f0, f1, f0	! block 14
	fsw	f0, -60(sp)	! block 14
	la	t1, light.2482	
	lw	t0, -12(sp)	! block 14
	subi	sp, sp, 64	! block 14
	sw	ra, 0(sp)	! block 14
	jal	ra, veciprod.2565	! block 14
	lw	ra, 0(sp)	! block 14
	addi	sp, sp, 64	! block 14
	fneg	f1, f0	! block 14
	flw	f0, -60(sp)	! block 14
	flw	f2, -56(sp)	! block 14
	subi	sp, sp, 64	! block 14
	sw	ra, 0(sp)	! block 14
	jal	ra, add_light.2859	! block 14
	lw	ra, 0(sp)	! block 14
	addi	sp, sp, 64	! block 14
	jal	zero, beq_cont.11109	
beq_else.11108:
beq_cont.11109:
	la	t0, intersection_point.2489	
	subi	sp, sp, 64	! block 16
	sw	ra, 0(sp)	! block 16
	jal	ra, setup_startp.2782	! block 16
	lw	ra, 0(sp)	! block 16
	addi	sp, sp, 64	! block 16
	la	t0, n_reflections.2507	
	lw	t0, 0(t0)	! block 16
	subi	t0, t0, 1	! block 16
	lw	t1, -12(sp)	! block 16
	flw	f0, -40(sp)	! block 16
	flw	f1, -56(sp)	! block 16
	subi	sp, sp, 64	! block 16
	sw	ra, 0(sp)	! block 16
	jal	ra, trace_reflections.2863	! block 16
	lw	ra, 0(sp)	! block 16
	addi	sp, sp, 64	! block 16
	la	tmp, l.7509	
	flw	f1, 0(tmp)	! block 16
	flw	f0, -8(sp)	! block 16
	fless	t0, f1, f0	! block 16
	bne	t0, zero, beq_else.11110	
	ret
beq_else.11110:
	li	t1, 4	! block 18
	lw	t0, -4(sp)	! block 18
	blt	t0, t1, bge_else.11111	
	jal	zero, bge_cont.11112	
bge_else.11111:
	lw	t0, -4(sp)	! block 20
	addi	t0, t0, 1	! block 20
	li	t1, -1	! block 20
	slli	t2, t0, 2	! block 20
	lw	t0, -24(sp)	! block 20
	add	t0, t0, t2	! block 20
	sw	t1, 0(t0)	! block 20
bge_cont.11112:
	li	t1, 2	! block 21
	lw	t0, -36(sp)	! block 21
	bne	t0, t1, beq_else.11113	
	la	tmp, l.6256	
	flw	f0, 0(tmp)	! block 22
	fsw	f0, -64(sp)	! block 22
	lw	t0, -32(sp)	! block 22
	subi	sp, sp, 72	! block 22
	sw	ra, 0(sp)	! block 22
	jal	ra, o_diffuse.2611	! block 22
	lw	ra, 0(sp)	! block 22
	addi	sp, sp, 72	! block 22
	flw	f1, -64(sp)	! block 22
	fsub	f1, f1, f0	! block 22
	flw	f0, -8(sp)	! block 22
	fmul	f1, f1, f0	! block 22
	lw	t0, -4(sp)	! block 22
	addi	t0, t0, 1	! block 22
	la	t1, tmin.2488	
	flw	f2, 0(t1)	! block 22
	flw	f0, -20(sp)	! block 22
	fadd	f0, f2, f0	! block 22
	lw	t1, -12(sp)	! block 22
	lw	t2, -16(sp)	! block 22
	sw	t0, -4(sp)	! block 22
	fsw	f1, -8(sp)	! block 22
	sw	t1, -12(sp)	! block 22
	sw	t2, -16(sp)	! block 22
	fsw	f0, -20(sp)	! block 22
	beq zero, zero, 	loop.7434
beq_else.11113:
	ret
bge_else.11102:
	ret
trace_diffuse_ray.2874:
	sw	t0, -4(sp)	! block 1
	fsw	f0, -8(sp)	! block 1
	lw	t0, -4(sp)	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, judge_intersection_fast.2845	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	bne	t0, zero, beq_else.11114	
	ret
beq_else.11114:
	la	t0, intersected_object_id.2490	
	lw	t0, 0(t0)	! block 3
	la	t1, objects.2479	
	slli	t0, t0, 2	! block 3
	add	t0, t1, t0	! block 3
	lw	t0, 0(t0)	! block 3
	sw	t0, -12(sp)	! block 3
	lw	t0, -4(sp)	! block 3
	subi	sp, sp, 16	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, d_vec.2648	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 16	! block 3
	mv	t1, t0	! block 3
	lw	t0, -12(sp)	! block 3
	subi	sp, sp, 16	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, get_nvector.2853	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 16	! block 3
	la	t1, intersection_point.2489	
	lw	t0, -12(sp)	! block 3
	subi	sp, sp, 16	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, utexture.2856	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 16	! block 3
	la	t0, or_net.2485	
	lw	t1, 0(t0)	! block 3
	mv	t0, zero	! block 3
	subi	sp, sp, 16	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, shadow_check_one_or_matrix.2816	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 16	! block 3
	bne	t0, zero, beq_else.11115	
	la	t0, nvector.2491	
	la	t1, light.2482	
	subi	sp, sp, 16	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, veciprod.2565	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 16	! block 4
	fneg	f0, f0	! block 4
	fispos	t0, f0	! block 4
	bne	t0, zero, beq_else.11116	
	la	tmp, l.6278	
	flw	f0, 0(tmp)	! block 6
	jal	zero, beq_cont.11117	
beq_else.11116:
beq_cont.11117:
	flw	f1, -8(sp)	! block 8
	fmul	f0, f0, f1	! block 8
	fsw	f0, -16(sp)	! block 8
	lw	t0, -12(sp)	! block 8
	subi	sp, sp, 24	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, o_diffuse.2611	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 24	! block 8
	flw	f1, -16(sp)	! block 8
	fmul	f0, f1, f0	! block 8
	la	t0, diffuse_ray.2493	
	la	t1, texture_color.2492	
	jal	zero, vecaccum.2573	! block 8
beq_else.11115:
	ret
iter_trace_diffuse_rays.2877:
	sw	t0, -4(sp)	! block 1
	sw	t1, -8(sp)	! block 1
	sw	t2, -12(sp)	! block 1
	sw	t3, -16(sp)	! block 1
loop.7562:
	lw	t0, -16(sp)	! block 2
	blt	t0, zero, bge_else.11118	
	lw	t0, -16(sp)	! block 3
	slli	t1, t0, 2	! block 3
	lw	t0, -4(sp)	! block 3
	add	t0, t0, t1	! block 3
	lw	t0, 0(t0)	! block 3
	subi	sp, sp, 24	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, d_vec.2648	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 24	! block 3
	lw	t1, -8(sp)	! block 3
	subi	sp, sp, 24	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, veciprod.2565	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 24	! block 3
	fisneg	t0, f0	! block 3
	bne	t0, zero, beq_else.11119	
	lw	t0, -16(sp)	! block 5
	slli	t1, t0, 2	! block 5
	lw	t0, -4(sp)	! block 5
	add	t0, t0, t1	! block 5
	lw	t0, 0(t0)	! block 5
	la	tmp, l.7573	
	flw	f1, 0(tmp)	! block 5
	finv	f1, f1	! block 5
	fmul	f0, f0, f1	! block 5
	subi	sp, sp, 24	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, trace_diffuse_ray.2874	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 24	! block 5
	jal	zero, beq_cont.11120	
beq_else.11119:
	lw	t0, -16(sp)	! block 6
	addi	t0, t0, 1	! block 6
	slli	t1, t0, 2	! block 6
	lw	t0, -4(sp)	! block 6
	add	t0, t0, t1	! block 6
	lw	t0, 0(t0)	! block 6
	la	tmp, l.7568	
	flw	f1, 0(tmp)	! block 6
	finv	f1, f1	! block 6
	fmul	f0, f0, f1	! block 6
	subi	sp, sp, 24	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, trace_diffuse_ray.2874	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 24	! block 6
beq_cont.11120:
	lw	t0, -16(sp)	! block 7
	subi	t2, t0, 2	! block 7
	lw	t3, -4(sp)	! block 7
	lw	t0, -8(sp)	! block 7
	lw	t1, -12(sp)	! block 7
	sw	t3, -4(sp)	! block 7
	sw	t0, -8(sp)	! block 7
	sw	t1, -12(sp)	! block 7
	sw	t2, -16(sp)	! block 7
	beq zero, zero, 	loop.7562
bge_else.11118:
	ret
trace_diffuse_rays.2882:
	sw	t0, -4(sp)	! block 1
	sw	t1, -8(sp)	! block 1
	sw	t2, -12(sp)	! block 1
	lw	t0, -12(sp)	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, setup_startp.2782	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	li	t3, 118	! block 1
	lw	t0, -4(sp)	! block 1
	lw	t1, -8(sp)	! block 1
	lw	t2, -12(sp)	! block 1
	jal	zero, iter_trace_diffuse_rays.2877	! block 1
trace_diffuse_ray_80percent.2886:
	sw	t0, -4(sp)	! block 1
	sw	t1, -8(sp)	! block 1
	sw	t2, -12(sp)	! block 1
	lw	t0, -4(sp)	! block 1
	bne	t0, zero, beq_else.11121	
	jal	zero, beq_cont.11122	
beq_else.11121:
	la	t0, dirvecs.2504	
	lw	t0, 0(t0)	! block 3
	lw	t1, -8(sp)	! block 3
	lw	t2, -12(sp)	! block 3
	subi	sp, sp, 16	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, trace_diffuse_rays.2882	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 16	! block 3
beq_cont.11122:
	li	t1, 1	! block 4
	lw	t0, -4(sp)	! block 4
	bne	t0, t1, beq_else.11123	
	jal	zero, beq_cont.11124	
beq_else.11123:
	la	t0, dirvecs.2504	
	lw	t0, 4(t0)	! block 6
	lw	t1, -8(sp)	! block 6
	lw	t2, -12(sp)	! block 6
	subi	sp, sp, 16	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, trace_diffuse_rays.2882	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 16	! block 6
beq_cont.11124:
	li	t1, 2	! block 7
	lw	t0, -4(sp)	! block 7
	bne	t0, t1, beq_else.11125	
	jal	zero, beq_cont.11126	
beq_else.11125:
	la	t0, dirvecs.2504	
	lw	t0, 8(t0)	! block 9
	lw	t1, -8(sp)	! block 9
	lw	t2, -12(sp)	! block 9
	subi	sp, sp, 16	! block 9
	sw	ra, 0(sp)	! block 9
	jal	ra, trace_diffuse_rays.2882	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 16	! block 9
beq_cont.11126:
	li	t1, 3	! block 10
	lw	t0, -4(sp)	! block 10
	bne	t0, t1, beq_else.11127	
	jal	zero, beq_cont.11128	
beq_else.11127:
	la	t0, dirvecs.2504	
	lw	t0, 12(t0)	! block 12
	lw	t1, -8(sp)	! block 12
	lw	t2, -12(sp)	! block 12
	subi	sp, sp, 16	! block 12
	sw	ra, 0(sp)	! block 12
	jal	ra, trace_diffuse_rays.2882	! block 12
	lw	ra, 0(sp)	! block 12
	addi	sp, sp, 16	! block 12
beq_cont.11128:
	li	t1, 4	! block 13
	lw	t0, -4(sp)	! block 13
	bne	t0, t1, beq_else.11129	
	ret
beq_else.11129:
	la	t0, dirvecs.2504	
	lw	t0, 16(t0)	! block 15
	lw	t1, -8(sp)	! block 15
	lw	t2, -12(sp)	! block 15
	jal	zero, trace_diffuse_rays.2882	! block 15
calc_diffuse_using_1point.2890:
	sw	t0, -4(sp)	! block 1
	sw	t1, -8(sp)	! block 1
	lw	t0, -4(sp)	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, p_received_ray_20percent.2639	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	sw	t0, -12(sp)	! block 1
	lw	t0, -4(sp)	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, p_nvectors.2646	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	sw	t0, -16(sp)	! block 1
	lw	t0, -4(sp)	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, p_intersection_points.2631	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	sw	t0, -20(sp)	! block 1
	lw	t0, -4(sp)	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, p_energy.2637	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	sw	t0, -24(sp)	! block 1
	lw	t0, -8(sp)	! block 1
	slli	t1, t0, 2	! block 1
	lw	t0, -12(sp)	! block 1
	add	t0, t0, t1	! block 1
	lw	t1, 0(t0)	! block 1
	la	t0, diffuse_ray.2493	
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, veccpy.2559	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	lw	t0, -4(sp)	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, p_group_id.2641	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	lw	t1, -8(sp)	! block 1
	slli	t2, t1, 2	! block 1
	lw	t1, -16(sp)	! block 1
	add	t1, t1, t2	! block 1
	lw	t3, 0(t1)	! block 1
	lw	t1, -8(sp)	! block 1
	slli	t2, t1, 2	! block 1
	lw	t1, -20(sp)	! block 1
	add	t1, t1, t2	! block 1
	lw	t2, 0(t1)	! block 1
	mv	t1, t3	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, trace_diffuse_ray_80percent.2886	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	lw	t0, -8(sp)	! block 1
	slli	t1, t0, 2	! block 1
	lw	t0, -24(sp)	! block 1
	add	t0, t0, t1	! block 1
	lw	t1, 0(t0)	! block 1
	la	t0, rgb.2494	
	la	t2, diffuse_ray.2493	
	jal	zero, vecaccumv.2583	! block 1
calc_diffuse_using_5points.2893:
	sw	t0, -4(sp)	! block 1
	sw	t2, -8(sp)	! block 1
	sw	t3, -12(sp)	! block 1
	sw	t4, -16(sp)	! block 1
	lw	t0, -4(sp)	! block 1
	slli	t0, t0, 2	! block 1
	add	t0, t1, t0	! block 1
	lw	t0, 0(t0)	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, p_received_ray_20percent.2639	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	sw	t0, -20(sp)	! block 1
	lw	t0, -4(sp)	! block 1
	subi	t0, t0, 1	! block 1
	slli	t1, t0, 2	! block 1
	lw	t0, -8(sp)	! block 1
	add	t0, t0, t1	! block 1
	lw	t0, 0(t0)	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, p_received_ray_20percent.2639	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	sw	t0, -24(sp)	! block 1
	lw	t0, -4(sp)	! block 1
	slli	t1, t0, 2	! block 1
	lw	t0, -8(sp)	! block 1
	add	t0, t0, t1	! block 1
	lw	t0, 0(t0)	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, p_received_ray_20percent.2639	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	sw	t0, -28(sp)	! block 1
	lw	t0, -4(sp)	! block 1
	addi	t0, t0, 1	! block 1
	slli	t1, t0, 2	! block 1
	lw	t0, -8(sp)	! block 1
	add	t0, t0, t1	! block 1
	lw	t0, 0(t0)	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, p_received_ray_20percent.2639	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	sw	t0, -32(sp)	! block 1
	lw	t0, -4(sp)	! block 1
	slli	t1, t0, 2	! block 1
	lw	t0, -12(sp)	! block 1
	add	t0, t0, t1	! block 1
	lw	t0, 0(t0)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, p_received_ray_20percent.2639	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	sw	t0, -36(sp)	! block 1
	lw	t0, -16(sp)	! block 1
	slli	t1, t0, 2	! block 1
	lw	t0, -20(sp)	! block 1
	add	t0, t0, t1	! block 1
	lw	t1, 0(t0)	! block 1
	la	t0, diffuse_ray.2493	
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, veccpy.2559	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	lw	t0, -16(sp)	! block 1
	slli	t1, t0, 2	! block 1
	lw	t0, -24(sp)	! block 1
	add	t0, t0, t1	! block 1
	lw	t1, 0(t0)	! block 1
	la	t0, diffuse_ray.2493	
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, vecadd.2577	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	lw	t0, -16(sp)	! block 1
	slli	t1, t0, 2	! block 1
	lw	t0, -28(sp)	! block 1
	add	t0, t0, t1	! block 1
	lw	t1, 0(t0)	! block 1
	la	t0, diffuse_ray.2493	
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, vecadd.2577	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	lw	t0, -16(sp)	! block 1
	slli	t1, t0, 2	! block 1
	lw	t0, -32(sp)	! block 1
	add	t0, t0, t1	! block 1
	lw	t1, 0(t0)	! block 1
	la	t0, diffuse_ray.2493	
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, vecadd.2577	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	lw	t0, -16(sp)	! block 1
	slli	t1, t0, 2	! block 1
	lw	t0, -36(sp)	! block 1
	add	t0, t0, t1	! block 1
	lw	t1, 0(t0)	! block 1
	la	t0, diffuse_ray.2493	
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, vecadd.2577	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	lw	t0, -4(sp)	! block 1
	slli	t1, t0, 2	! block 1
	lw	t0, -8(sp)	! block 1
	add	t0, t0, t1	! block 1
	lw	t0, 0(t0)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, p_energy.2637	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	lw	t1, -16(sp)	! block 1
	slli	t1, t1, 2	! block 1
	add	t0, t0, t1	! block 1
	lw	t1, 0(t0)	! block 1
	la	t0, rgb.2494	
	la	t2, diffuse_ray.2493	
	jal	zero, vecaccumv.2583	! block 1
do_without_neighbors.2899:
	sw	t0, -4(sp)	! block 1
	sw	t1, -8(sp)	! block 1
loop.7669:
	li	t1, 4	! block 2
	lw	t0, -8(sp)	! block 2
	blt	t1, t0, bge_else.11130	
	lw	t0, -4(sp)	! block 3
	subi	sp, sp, 16	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, p_surface_ids.2633	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 16	! block 3
	lw	t1, -8(sp)	! block 3
	slli	t1, t1, 2	! block 3
	add	t0, t0, t1	! block 3
	lw	t0, 0(t0)	! block 3
	blt	t0, zero, bge_else.11131	
	lw	t0, -4(sp)	! block 5
	subi	sp, sp, 16	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, p_calc_diffuse.2635	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 16	! block 5
	lw	t1, -8(sp)	! block 5
	slli	t1, t1, 2	! block 5
	add	t0, t0, t1	! block 5
	lw	t0, 0(t0)	! block 5
	bne	t0, zero, beq_else.11132	
	jal	zero, beq_cont.11133	
beq_else.11132:
	lw	t0, -4(sp)	! block 8
	lw	t1, -8(sp)	! block 8
	subi	sp, sp, 16	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, calc_diffuse_using_1point.2890	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 16	! block 8
beq_cont.11133:
	lw	t0, -8(sp)	! block 9
	addi	t0, t0, 1	! block 9
	lw	t1, -4(sp)	! block 9
	sw	t1, -4(sp)	! block 9
	sw	t0, -8(sp)	! block 9
	beq zero, zero, 	loop.7669
bge_else.11131:
	ret
bge_else.11130:
	ret
neighbors_exist.2902:
	la	t2, image_size.2495	
	lw	t3, 4(t2)	! block 1
	addi	t2, t1, 1	! block 1
	blt	t2, t3, bge_else.11134	
	li	t0, 0	! block 2
	ret
bge_else.11134:
	blt	zero, t1, bge_else.11135	
	li	t0, 0	! block 4
	ret
bge_else.11135:
	la	t1, image_size.2495	
	lw	t2, 0(t1)	! block 5
	addi	t1, t0, 1	! block 5
	blt	t1, t2, bge_else.11136	
	li	t0, 0	! block 6
	ret
bge_else.11136:
	blt	zero, t0, bge_else.11137	
	li	t0, 0	! block 8
	ret
bge_else.11137:
	li	t0, 1	! block 9
	ret
get_surface_id.2906:
	sw	t1, -4(sp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, p_surface_ids.2633	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	lw	t1, -4(sp)	! block 1
	slli	t1, t1, 2	! block 1
	add	t0, t0, t1	! block 1
	lw	t0, 0(t0)	! block 1
	ret
neighbors_are_available.2909:
	sw	t0, -4(sp)	! block 1
	sw	t1, -8(sp)	! block 1
	sw	t2, -12(sp)	! block 1
	sw	t3, -16(sp)	! block 1
	sw	t4, -20(sp)	! block 1
	lw	t0, -4(sp)	! block 1
	slli	t1, t0, 2	! block 1
	lw	t0, -12(sp)	! block 1
	add	t0, t0, t1	! block 1
	lw	t0, 0(t0)	! block 1
	lw	t1, -20(sp)	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, get_surface_id.2906	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	sw	t0, -24(sp)	! block 1
	lw	t0, -4(sp)	! block 1
	slli	t1, t0, 2	! block 1
	lw	t0, -8(sp)	! block 1
	add	t0, t0, t1	! block 1
	lw	t0, 0(t0)	! block 1
	lw	t1, -20(sp)	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, get_surface_id.2906	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	lw	t1, -24(sp)	! block 1
	bne	t0, t1, beq_else.11138	
	lw	t0, -4(sp)	! block 2
	slli	t1, t0, 2	! block 2
	lw	t0, -16(sp)	! block 2
	add	t0, t0, t1	! block 2
	lw	t0, 0(t0)	! block 2
	lw	t1, -20(sp)	! block 2
	subi	sp, sp, 32	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, get_surface_id.2906	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 32	! block 2
	lw	t1, -24(sp)	! block 2
	bne	t0, t1, beq_else.11139	
	lw	t0, -4(sp)	! block 4
	subi	t0, t0, 1	! block 4
	slli	t1, t0, 2	! block 4
	lw	t0, -12(sp)	! block 4
	add	t0, t0, t1	! block 4
	lw	t0, 0(t0)	! block 4
	lw	t1, -20(sp)	! block 4
	subi	sp, sp, 32	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, get_surface_id.2906	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 32	! block 4
	lw	t1, -24(sp)	! block 4
	bne	t0, t1, beq_else.11140	
	lw	t0, -4(sp)	! block 6
	addi	t0, t0, 1	! block 6
	slli	t1, t0, 2	! block 6
	lw	t0, -12(sp)	! block 6
	add	t0, t0, t1	! block 6
	lw	t0, 0(t0)	! block 6
	lw	t1, -20(sp)	! block 6
	subi	sp, sp, 32	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, get_surface_id.2906	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 32	! block 6
	lw	t1, -24(sp)	! block 6
	bne	t0, t1, beq_else.11141	
	li	t0, 1	! block 8
	ret
beq_else.11141:
	li	t0, 0	! block 9
	ret
beq_else.11140:
	li	t0, 0	! block 7
	ret
beq_else.11139:
	li	t0, 0	! block 5
	ret
beq_else.11138:
	li	t0, 0	! block 3
	ret
try_exploit_neighbors.2915:
	mv	t6, t0	! block 1
	mv	t0, t2	! block 1
	sw	t6, -4(sp)	! block 1
	sw	t1, -8(sp)	! block 1
	sw	t0, -12(sp)	! block 1
	sw	t3, -16(sp)	! block 1
	sw	t4, -20(sp)	! block 1
	sw	t5, -24(sp)	! block 1
loop.7699:
	lw	t0, -4(sp)	! block 2
	slli	t1, t0, 2	! block 2
	lw	t0, -16(sp)	! block 2
	add	t0, t0, t1	! block 2
	lw	t0, 0(t0)	! block 2
	sw	t0, -28(sp)	! block 2
	li	t1, 4	! block 2
	lw	t0, -24(sp)	! block 2
	blt	t1, t0, bge_else.11142	
	lw	t0, -28(sp)	! block 3
	lw	t1, -24(sp)	! block 3
	subi	sp, sp, 32	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, get_surface_id.2906	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 32	! block 3
	blt	t0, zero, bge_else.11143	
	lw	t0, -4(sp)	! block 5
	lw	t1, -12(sp)	! block 5
	lw	t2, -16(sp)	! block 5
	lw	t3, -20(sp)	! block 5
	lw	t4, -24(sp)	! block 5
	subi	sp, sp, 32	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, neighbors_are_available.2909	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 32	! block 5
	bne	t0, zero, beq_else.11144	
	lw	t0, -4(sp)	! block 7
	slli	t1, t0, 2	! block 7
	lw	t0, -16(sp)	! block 7
	add	t0, t0, t1	! block 7
	lw	t0, 0(t0)	! block 7
	lw	t1, -24(sp)	! block 7
	jal	zero, do_without_neighbors.2899	! block 7
beq_else.11144:
	lw	t0, -28(sp)	! block 8
	subi	sp, sp, 32	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, p_calc_diffuse.2635	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 32	! block 8
	lw	t1, -24(sp)	! block 8
	slli	t1, t1, 2	! block 8
	add	t0, t0, t1	! block 8
	lw	t0, 0(t0)	! block 8
	bne	t0, zero, beq_else.11145	
	jal	zero, beq_cont.11146	
beq_else.11145:
	lw	t0, -4(sp)	! block 10
	lw	t1, -12(sp)	! block 10
	lw	t2, -16(sp)	! block 10
	lw	t3, -20(sp)	! block 10
	lw	t4, -24(sp)	! block 10
	subi	sp, sp, 32	! block 10
	sw	ra, 0(sp)	! block 10
	jal	ra, calc_diffuse_using_5points.2893	! block 10
	lw	ra, 0(sp)	! block 10
	addi	sp, sp, 32	! block 10
beq_cont.11146:
	lw	t0, -24(sp)	! block 11
	addi	t2, t0, 1	! block 11
	lw	t5, -4(sp)	! block 11
	lw	t4, -8(sp)	! block 11
	lw	t3, -12(sp)	! block 11
	lw	t0, -16(sp)	! block 11
	lw	t1, -20(sp)	! block 11
	sw	t5, -4(sp)	! block 11
	sw	t4, -8(sp)	! block 11
	sw	t3, -12(sp)	! block 11
	sw	t0, -16(sp)	! block 11
	sw	t1, -20(sp)	! block 11
	sw	t2, -24(sp)	! block 11
	beq zero, zero, 	loop.7699
bge_else.11143:
	ret
bge_else.11142:
	ret
write_ppm_header.2922:
	li	t1, 80	! block 1
	print_char	t1	! block 1
	addi	t0, t0, 48	! block 1
	print_char	t0	! block 1
	li	t0, 10	! block 1
	print_char	t0	! block 1
	la	t0, image_size.2495	
	lw	t0, 0(t0)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, print_int.2539	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	li	t0, 32	! block 1
	print_char	t0	! block 1
	la	t0, image_size.2495	
	lw	t0, 4(t0)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, print_int.2539	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	li	t0, 32	! block 1
	print_char	t0	! block 1
	li	t0, 255	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, print_int.2539	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	li	t0, 10	! block 1
	print_char	t0	! block 1
	ret
write_rgb_element_int.2924:
	ftoi	t0, f0	! block 1
	li	t1, 255	! block 1
	blt	t1, t0, bge_else.11147	
	blt	t0, zero, bge_else.11149	
	jal	zero, bge_cont.11150	
bge_else.11149:
	li	t0, 0	! block 5
bge_cont.11150:
	jal	zero, bge_cont.11148	
bge_else.11147:
	li	t0, 255	! block 3
bge_cont.11148:
	jal	zero, print_int.2539	! block 7
write_rgb_element_char.2926:
	ftoi	t0, f0	! block 1
	li	t1, 255	! block 1
	blt	t1, t0, bge_else.11151	
	blt	t0, zero, bge_else.11153	
	jal	zero, bge_cont.11154	
bge_else.11153:
	li	t0, 0	! block 5
bge_cont.11154:
	jal	zero, bge_cont.11152	
bge_else.11151:
	li	t0, 255	! block 3
bge_cont.11152:
	print_char	t0	! block 7
	ret
write_rgb.2928:
	li	t1, 3	! block 1
	bne	t0, t1, beq_else.11155	
	la	t0, rgb.2494	
	flw	f0, 0(t0)	! block 2
	subi	sp, sp, 8	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, write_rgb_element_int.2924	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 8	! block 2
	li	t0, 32	! block 2
	print_char	t0	! block 2
	la	t0, rgb.2494	
	flw	f0, 4(t0)	! block 2
	subi	sp, sp, 8	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, write_rgb_element_int.2924	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 8	! block 2
	li	t0, 32	! block 2
	print_char	t0	! block 2
	la	t0, rgb.2494	
	flw	f0, 8(t0)	! block 2
	subi	sp, sp, 8	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, write_rgb_element_int.2924	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 8	! block 2
	li	t0, 10	! block 2
	print_char	t0	! block 2
	ret
beq_else.11155:
	la	t0, rgb.2494	
	flw	f0, 0(t0)	! block 3
	subi	sp, sp, 8	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, write_rgb_element_char.2926	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 8	! block 3
	la	t0, rgb.2494	
	flw	f0, 4(t0)	! block 3
	subi	sp, sp, 8	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, write_rgb_element_char.2926	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 8	! block 3
	la	t0, rgb.2494	
	flw	f0, 8(t0)	! block 3
	jal	zero, write_rgb_element_char.2926	! block 3
pretrace_diffuse_rays.2930:
	sw	t0, -4(sp)	! block 1
	sw	t1, -8(sp)	! block 1
loop.7750:
	li	t1, 4	! block 2
	lw	t0, -8(sp)	! block 2
	blt	t1, t0, bge_else.11156	
	lw	t0, -4(sp)	! block 3
	lw	t1, -8(sp)	! block 3
	subi	sp, sp, 16	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, get_surface_id.2906	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 16	! block 3
	blt	t0, zero, bge_else.11157	
	lw	t0, -4(sp)	! block 5
	subi	sp, sp, 16	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, p_calc_diffuse.2635	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 16	! block 5
	lw	t1, -8(sp)	! block 5
	slli	t1, t1, 2	! block 5
	add	t0, t0, t1	! block 5
	lw	t0, 0(t0)	! block 5
	bne	t0, zero, beq_else.11158	
	jal	zero, beq_cont.11159	
beq_else.11158:
	lw	t0, -4(sp)	! block 8
	subi	sp, sp, 16	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, p_group_id.2641	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 16	! block 8
	sw	t0, -12(sp)	! block 8
	la	t0, diffuse_ray.2493	
	subi	sp, sp, 16	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, vecbzero.2557	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 16	! block 8
	lw	t0, -4(sp)	! block 8
	subi	sp, sp, 16	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, p_nvectors.2646	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 16	! block 8
	sw	t0, -16(sp)	! block 8
	lw	t0, -4(sp)	! block 8
	subi	sp, sp, 24	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, p_intersection_points.2631	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 24	! block 8
	la	t2, dirvecs.2504	
	lw	t1, -12(sp)	! block 8
	slli	t1, t1, 2	! block 8
	add	t1, t2, t1	! block 8
	lw	t3, 0(t1)	! block 8
	lw	t1, -8(sp)	! block 8
	slli	t2, t1, 2	! block 8
	lw	t1, -16(sp)	! block 8
	add	t1, t1, t2	! block 8
	lw	t1, 0(t1)	! block 8
	lw	t2, -8(sp)	! block 8
	slli	t2, t2, 2	! block 8
	add	t0, t0, t2	! block 8
	lw	t2, 0(t0)	! block 8
	mv	t0, t3	! block 8
	subi	sp, sp, 24	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, trace_diffuse_rays.2882	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 24	! block 8
	lw	t0, -4(sp)	! block 8
	subi	sp, sp, 24	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, p_received_ray_20percent.2639	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 24	! block 8
	lw	t1, -8(sp)	! block 8
	slli	t1, t1, 2	! block 8
	add	t0, t0, t1	! block 8
	lw	t0, 0(t0)	! block 8
	la	t1, diffuse_ray.2493	
	subi	sp, sp, 24	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, veccpy.2559	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 24	! block 8
beq_cont.11159:
	lw	t0, -8(sp)	! block 9
	addi	t0, t0, 1	! block 9
	lw	t1, -4(sp)	! block 9
	sw	t1, -4(sp)	! block 9
	sw	t0, -8(sp)	! block 9
	beq zero, zero, 	loop.7750
bge_else.11157:
	ret
bge_else.11156:
	ret
pretrace_pixels.2933:
	sw	t0, -4(sp)	! block 1
	sw	t1, -8(sp)	! block 1
	sw	t2, -12(sp)	! block 1
	fsw	f0, -16(sp)	! block 1
	fsw	f1, -20(sp)	! block 1
	fsw	f2, -24(sp)	! block 1
loop.7774:
	lw	t0, -8(sp)	! block 2
	blt	t0, zero, bge_else.11160	
	la	t0, scan_pitch.2497	
	flw	f0, 0(t0)	! block 3
	la	t0, image_center.2496	
	lw	t1, 0(t0)	! block 3
	lw	t0, -8(sp)	! block 3
	sub	t0, t0, t1	! block 3
	itof	f1, t0	! block 3
	fmul	f2, f0, f1	! block 3
	la	t0, screenx_dir.2500	
	flw	f0, 0(t0)	! block 3
	fmul	f1, f0, f2	! block 3
	flw	f0, -16(sp)	! block 3
	fadd	f0, f1, f0	! block 3
	la	t0, ptrace_dirvec.2503	
	fsw	f0, 0(t0)	! block 3
	la	t0, screenx_dir.2500	
	flw	f0, 4(t0)	! block 3
	fmul	f1, f0, f2	! block 3
	flw	f0, -20(sp)	! block 3
	fadd	f0, f1, f0	! block 3
	la	t0, ptrace_dirvec.2503	
	fsw	f0, 4(t0)	! block 3
	la	t0, screenx_dir.2500	
	flw	f0, 8(t0)	! block 3
	fmul	f1, f0, f2	! block 3
	flw	f0, -24(sp)	! block 3
	fadd	f0, f1, f0	! block 3
	la	t0, ptrace_dirvec.2503	
	fsw	f0, 8(t0)	! block 3
	la	t0, ptrace_dirvec.2503	
	mv	t1, zero	! block 3
	subi	sp, sp, 32	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, vecunit_sgn.2562	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 32	! block 3
	la	t0, rgb.2494	
	subi	sp, sp, 32	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, vecbzero.2557	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 32	! block 3
	la	t0, startp.2498	
	la	t1, viewpoint.2481	
	subi	sp, sp, 32	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, veccpy.2559	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 32	! block 3
	la	tmp, l.6256	
	flw	f0, 0(tmp)	! block 3
	lw	t0, -8(sp)	! block 3
	slli	t1, t0, 2	! block 3
	lw	t0, -4(sp)	! block 3
	add	t0, t0, t1	! block 3
	lw	t2, 0(t0)	! block 3
	la	tmp, l.6278	
	flw	f1, 0(tmp)	! block 3
	la	t1, ptrace_dirvec.2503	
	mv	t0, zero	! block 3
	subi	sp, sp, 32	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, trace_ray.2868	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 32	! block 3
	lw	t0, -8(sp)	! block 3
	slli	t1, t0, 2	! block 3
	lw	t0, -4(sp)	! block 3
	add	t0, t0, t1	! block 3
	lw	t0, 0(t0)	! block 3
	subi	sp, sp, 32	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, p_rgb.2629	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 32	! block 3
	la	t1, rgb.2494	
	subi	sp, sp, 32	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, veccpy.2559	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 32	! block 3
	lw	t0, -8(sp)	! block 3
	slli	t1, t0, 2	! block 3
	lw	t0, -4(sp)	! block 3
	add	t0, t0, t1	! block 3
	lw	t0, 0(t0)	! block 3
	lw	t1, -12(sp)	! block 3
	subi	sp, sp, 32	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, p_set_group_id.2643	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 32	! block 3
	lw	t0, -8(sp)	! block 3
	slli	t1, t0, 2	! block 3
	lw	t0, -4(sp)	! block 3
	add	t0, t0, t1	! block 3
	lw	t0, 0(t0)	! block 3
	mv	t1, zero	! block 3
	subi	sp, sp, 32	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, pretrace_diffuse_rays.2930	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 32	! block 3
	li	t1, 1	! block 3
	lw	t0, -8(sp)	! block 3
	subi	t0, t0, 1	! block 3
	sw	t0, -28(sp)	! block 3
	lw	t0, -12(sp)	! block 3
	subi	sp, sp, 32	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, add_mod5.2546	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 32	! block 3
	lw	t1, -4(sp)	! block 3
	lw	t2, -28(sp)	! block 3
	flw	f0, -16(sp)	! block 3
	flw	f1, -20(sp)	! block 3
	flw	f2, -24(sp)	! block 3
	sw	t1, -4(sp)	! block 3
	sw	t2, -8(sp)	! block 3
	sw	t0, -12(sp)	! block 3
	fsw	f0, -16(sp)	! block 3
	fsw	f1, -20(sp)	! block 3
	fsw	f2, -24(sp)	! block 3
	beq zero, zero, 	loop.7774
bge_else.11160:
	ret
pretrace_line.2940:
	mv	t3, t2	! block 1
	la	t2, scan_pitch.2497	
	flw	f1, 0(t2)	! block 1
	la	t2, image_center.2496	
	lw	t2, 4(t2)	! block 1
	sub	t1, t1, t2	! block 1
	itof	f0, t1	! block 1
	fmul	f3, f1, f0	! block 1
	la	t1, screeny_dir.2501	
	flw	f0, 0(t1)	! block 1
	fmul	f1, f0, f3	! block 1
	la	t1, screenz_dir.2502	
	flw	f0, 0(t1)	! block 1
	fadd	f0, f1, f0	! block 1
	la	t1, screeny_dir.2501	
	flw	f1, 4(t1)	! block 1
	fmul	f2, f1, f3	! block 1
	la	t1, screenz_dir.2502	
	flw	f1, 4(t1)	! block 1
	fadd	f1, f2, f1	! block 1
	la	t1, screeny_dir.2501	
	flw	f2, 8(t1)	! block 1
	fmul	f3, f2, f3	! block 1
	la	t1, screenz_dir.2502	
	flw	f2, 8(t1)	! block 1
	fadd	f2, f3, f2	! block 1
	la	t1, image_size.2495	
	lw	t1, 0(t1)	! block 1
	subi	t1, t1, 1	! block 1
	mv	t2, t3	! block 1
	jal	zero, pretrace_pixels.2933	! block 1
scan_pixel.2944:
	mv	t6, t0	! block 1
	mv	t0, t2	! block 1
	sw	t6, -4(sp)	! block 1
	sw	t1, -8(sp)	! block 1
	sw	t0, -12(sp)	! block 1
	sw	t3, -16(sp)	! block 1
	sw	t4, -20(sp)	! block 1
	sw	t5, -24(sp)	! block 1
loop.7850:
	la	t0, image_size.2495	
	lw	t1, 0(t0)	! block 2
	lw	t0, -4(sp)	! block 2
	blt	t0, t1, bge_else.11161	
	ret
bge_else.11161:
	lw	t0, -4(sp)	! block 4
	slli	t1, t0, 2	! block 4
	lw	t0, -16(sp)	! block 4
	add	t0, t0, t1	! block 4
	lw	t0, 0(t0)	! block 4
	subi	sp, sp, 32	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, p_rgb.2629	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 32	! block 4
	mv	t1, t0	! block 4
	la	t0, rgb.2494	
	subi	sp, sp, 32	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, veccpy.2559	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 32	! block 4
	lw	t0, -4(sp)	! block 4
	lw	t1, -8(sp)	! block 4
	lw	t2, -20(sp)	! block 4
	subi	sp, sp, 32	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, neighbors_exist.2902	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 32	! block 4
	li	t5, 0	! block 4
	bne	t0, zero, beq_else.11162	
	lw	t0, -4(sp)	! block 5
	slli	t1, t0, 2	! block 5
	lw	t0, -16(sp)	! block 5
	add	t0, t0, t1	! block 5
	lw	t0, 0(t0)	! block 5
	mv	t1, t5	! block 5
	subi	sp, sp, 32	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, do_without_neighbors.2899	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 32	! block 5
	jal	zero, beq_cont.11163	
beq_else.11162:
	lw	t0, -4(sp)	! block 6
	lw	t1, -8(sp)	! block 6
	lw	t2, -12(sp)	! block 6
	lw	t3, -16(sp)	! block 6
	lw	t4, -20(sp)	! block 6
	subi	sp, sp, 32	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, try_exploit_neighbors.2915	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 32	! block 6
beq_cont.11163:
	lw	t0, -24(sp)	! block 7
	subi	sp, sp, 32	! block 7
	sw	ra, 0(sp)	! block 7
	jal	ra, write_rgb.2928	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 32	! block 7
	lw	t0, -4(sp)	! block 7
	addi	t0, t0, 1	! block 7
	mv	t5, t0	! block 7
	lw	t4, -8(sp)	! block 7
	lw	t3, -12(sp)	! block 7
	lw	t0, -16(sp)	! block 7
	lw	t1, -20(sp)	! block 7
	lw	t2, -24(sp)	! block 7
	sw	t5, -4(sp)	! block 7
	sw	t4, -8(sp)	! block 7
	sw	t3, -12(sp)	! block 7
	sw	t0, -16(sp)	! block 7
	sw	t1, -20(sp)	! block 7
	sw	t2, -24(sp)	! block 7
	beq zero, zero, 	loop.7850
scan_line.2951:
	mv	t6, t0	! block 1
	mv	t0, t2	! block 1
	sw	t6, -4(sp)	! block 1
	sw	t1, -8(sp)	! block 1
	sw	t0, -12(sp)	! block 1
	sw	t3, -16(sp)	! block 1
	sw	t4, -20(sp)	! block 1
	sw	t5, -24(sp)	! block 1
loop.7877:
	la	t0, image_size.2495	
	lw	t1, 4(t0)	! block 2
	lw	t0, -4(sp)	! block 2
	blt	t0, t1, bge_else.11164	
	ret
bge_else.11164:
	subi	t1, t1, 1	! block 4
	lw	t0, -4(sp)	! block 4
	blt	t0, t1, bge_else.11165	
	jal	zero, bge_cont.11166	
bge_else.11165:
	lw	t0, -4(sp)	! block 6
	addi	t1, t0, 1	! block 6
	lw	t0, -16(sp)	! block 6
	lw	t2, -20(sp)	! block 6
	subi	sp, sp, 32	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, pretrace_line.2940	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 32	! block 6
bge_cont.11166:
	mv	t0, zero	! block 7
	lw	t1, -4(sp)	! block 7
	lw	t2, -8(sp)	! block 7
	lw	t3, -12(sp)	! block 7
	lw	t4, -16(sp)	! block 7
	lw	t5, -24(sp)	! block 7
	subi	sp, sp, 32	! block 7
	sw	ra, 0(sp)	! block 7
	jal	ra, scan_pixel.2944	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 32	! block 7
	lw	t0, -4(sp)	! block 7
	addi	t0, t0, 1	! block 7
	sw	t0, -28(sp)	! block 7
	li	t1, 2	! block 7
	lw	t0, -20(sp)	! block 7
	subi	sp, sp, 32	! block 7
	sw	ra, 0(sp)	! block 7
	jal	ra, add_mod5.2546	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 32	! block 7
	mv	t1, t0	! block 7
	lw	t5, -28(sp)	! block 7
	lw	t4, -12(sp)	! block 7
	lw	t3, -16(sp)	! block 7
	lw	t0, -8(sp)	! block 7
	lw	t2, -24(sp)	! block 7
	sw	t5, -4(sp)	! block 7
	sw	t4, -8(sp)	! block 7
	sw	t3, -12(sp)	! block 7
	sw	t0, -16(sp)	! block 7
	sw	t1, -20(sp)	! block 7
	sw	t2, -24(sp)	! block 7
	beq zero, zero, 	loop.7877
create_float5x3array.2958:
	li	t0, 3	! block 1
	la	tmp, l.6278	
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
	la	tmp, l.6278	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	lw	t1, -4(sp)	! block 1
	sw	t0, 4(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.6278	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	lw	t1, -4(sp)	! block 1
	sw	t0, 8(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.6278	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	lw	t1, -4(sp)	! block 1
	sw	t0, 12(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.6278	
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
create_pixel.2960:
	li	t0, 3	! block 1
	la	tmp, l.6278	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	sw	t0, -4(sp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, create_float5x3array.2958	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	sw	t0, -8(sp)	! block 1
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
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, create_float5x3array.2958	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	sw	t0, -20(sp)	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, create_float5x3array.2958	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	sw	t0, -24(sp)	! block 1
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
	jal	ra, create_float5x3array.2958	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 32	! block 1
	sw	t0, 28(t1)	! block 1
	lw	t0, -28(sp)	! block 1
	sw	t0, 24(t1)	! block 1
	lw	t0, -24(sp)	! block 1
	sw	t0, 20(t1)	! block 1
	lw	t0, -20(sp)	! block 1
	sw	t0, 16(t1)	! block 1
	lw	t0, -16(sp)	! block 1
	sw	t0, 12(t1)	! block 1
	lw	t0, -12(sp)	! block 1
	sw	t0, 8(t1)	! block 1
	lw	t0, -8(sp)	! block 1
	sw	t0, 4(t1)	! block 1
	lw	t0, -4(sp)	! block 1
	sw	t0, 0(t1)	! block 1
	mv	t0, t1	! block 1
	ret
init_line_elements.2962:
	sw	t0, -4(sp)	! block 1
	sw	t1, -8(sp)	! block 1
loop.7934:
	lw	t0, -8(sp)	! block 2
	blt	t0, zero, bge_else.11167	
	subi	sp, sp, 16	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, create_pixel.2960	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 16	! block 3
	lw	t1, -8(sp)	! block 3
	slli	t2, t1, 2	! block 3
	lw	t1, -4(sp)	! block 3
	add	t1, t1, t2	! block 3
	sw	t0, 0(t1)	! block 3
	lw	t0, -8(sp)	! block 3
	subi	t0, t0, 1	! block 3
	lw	t1, -4(sp)	! block 3
	sw	t1, -4(sp)	! block 3
	sw	t0, -8(sp)	! block 3
	beq zero, zero, 	loop.7934
bge_else.11167:
	lw	t0, -4(sp)	! block 4
	ret
create_pixelline.2965:
	la	t0, image_size.2495	
	lw	t0, 0(t0)	! block 1
	sw	t0, -4(sp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, create_pixel.2960	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	mv	t1, t0	! block 1
	lw	t0, -4(sp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	la	t1, image_size.2495	
	lw	t1, 0(t1)	! block 1
	subi	t1, t1, 2	! block 1
	jal	zero, init_line_elements.2962	! block 1
tan.2967:
	fsw	f0, -4(sp)	! block 1
	flw	f0, -4(sp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, sin.2525	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	fsw	f0, -8(sp)	! block 1
	flw	f0, -4(sp)	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, cos.2533	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	finv	f1, f0	! block 1
	flw	f0, -8(sp)	! block 1
	fmul	f0, f0, f1	! block 1
	ret
adjust_position.2969:
	fsw	f1, -4(sp)	! block 1
	fmul	f0, f0, f0	! block 1
	la	tmp, l.7509	
	flw	f1, 0(tmp)	! block 1
	fadd	f0, f0, f1	! block 1
	fsqrt	f0, f0	! block 1
	fsw	f0, -8(sp)	! block 1
	la	tmp, l.6256	
	flw	f1, 0(tmp)	! block 1
	flw	f0, -8(sp)	! block 1
	finv	f0, f0	! block 1
	fmul	f0, f1, f0	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, atan.2537	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	flw	f1, -4(sp)	! block 1
	fmul	f0, f1, f0	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, tan.2967	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	flw	f1, -8(sp)	! block 1
	fmul	f0, f0, f1	! block 1
	ret
calc_dirvec.2972:
	fmv	f4, f0	! block 1
	fmv	f0, f1	! block 1
	sw	t0, -4(sp)	! block 1
	fsw	f2, -8(sp)	! block 1
	fsw	f3, -12(sp)	! block 1
	sw	t1, -16(sp)	! block 1
	sw	t2, -20(sp)	! block 1
loop.7954:
	li	t1, 5	! block 2
	lw	t0, -4(sp)	! block 2
	blt	t0, t1, bge_else.11168	
	fsqr	f1, f4	! block 3
	fsqr	f2, f0	! block 3
	fadd	f1, f1, f2	! block 3
	la	tmp, l.6256	
	flw	f2, 0(tmp)	! block 3
	fadd	f1, f1, f2	! block 3
	fsqrt	f1, f1	! block 3
	finv	f2, f1	! block 3
	fmul	f2, f4, f2	! block 3
	fsw	f2, -24(sp)	! block 3
	finv	f2, f1	! block 3
	fmul	f0, f0, f2	! block 3
	fsw	f0, -28(sp)	! block 3
	la	tmp, l.6256	
	flw	f0, 0(tmp)	! block 3
	finv	f1, f1	! block 3
	fmul	f0, f0, f1	! block 3
	fsw	f0, -32(sp)	! block 3
	la	t1, dirvecs.2504	
	lw	t0, -16(sp)	! block 3
	slli	t0, t0, 2	! block 3
	add	t0, t1, t0	! block 3
	lw	t0, 0(t0)	! block 3
	sw	t0, -36(sp)	! block 3
	lw	t0, -20(sp)	! block 3
	slli	t1, t0, 2	! block 3
	lw	t0, -36(sp)	! block 3
	add	t0, t0, t1	! block 3
	lw	t0, 0(t0)	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, d_vec.2648	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
	flw	f0, -24(sp)	! block 3
	flw	f1, -28(sp)	! block 3
	flw	f2, -32(sp)	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, vecset.2549	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
	lw	t0, -20(sp)	! block 3
	addi	t0, t0, 40	! block 3
	slli	t1, t0, 2	! block 3
	lw	t0, -36(sp)	! block 3
	add	t0, t0, t1	! block 3
	lw	t0, 0(t0)	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, d_vec.2648	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
	flw	f0, -28(sp)	! block 3
	fneg	f2, f0	! block 3
	flw	f0, -24(sp)	! block 3
	flw	f1, -32(sp)	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, vecset.2549	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
	lw	t0, -20(sp)	! block 3
	addi	t0, t0, 80	! block 3
	slli	t1, t0, 2	! block 3
	lw	t0, -36(sp)	! block 3
	add	t0, t0, t1	! block 3
	lw	t0, 0(t0)	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, d_vec.2648	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
	flw	f0, -24(sp)	! block 3
	fneg	f1, f0	! block 3
	flw	f0, -28(sp)	! block 3
	fneg	f2, f0	! block 3
	flw	f0, -32(sp)	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, vecset.2549	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
	lw	t0, -20(sp)	! block 3
	addi	t0, t0, 1	! block 3
	slli	t1, t0, 2	! block 3
	lw	t0, -36(sp)	! block 3
	add	t0, t0, t1	! block 3
	lw	t0, 0(t0)	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, d_vec.2648	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
	flw	f0, -24(sp)	! block 3
	fneg	f0, f0	! block 3
	flw	f1, -28(sp)	! block 3
	fneg	f1, f1	! block 3
	flw	f2, -32(sp)	! block 3
	fneg	f2, f2	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, vecset.2549	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
	lw	t0, -20(sp)	! block 3
	addi	t0, t0, 41	! block 3
	slli	t1, t0, 2	! block 3
	lw	t0, -36(sp)	! block 3
	add	t0, t0, t1	! block 3
	lw	t0, 0(t0)	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, d_vec.2648	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
	flw	f0, -24(sp)	! block 3
	fneg	f0, f0	! block 3
	flw	f1, -32(sp)	! block 3
	fneg	f1, f1	! block 3
	flw	f2, -28(sp)	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, vecset.2549	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
	lw	t0, -20(sp)	! block 3
	addi	t0, t0, 81	! block 3
	slli	t1, t0, 2	! block 3
	lw	t0, -36(sp)	! block 3
	add	t0, t0, t1	! block 3
	lw	t0, 0(t0)	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, d_vec.2648	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
	flw	f0, -32(sp)	! block 3
	fneg	f0, f0	! block 3
	flw	f1, -24(sp)	! block 3
	flw	f2, -28(sp)	! block 3
	jal	zero, vecset.2549	! block 3
bge_else.11168:
	flw	f1, -8(sp)	! block 4
	subi	sp, sp, 40	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, adjust_position.2969	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 40	! block 4
	fsw	f0, -40(sp)	! block 4
	lw	t0, -4(sp)	! block 4
	addi	t0, t0, 1	! block 4
	sw	t0, -44(sp)	! block 4
	flw	f0, -40(sp)	! block 4
	flw	f1, -12(sp)	! block 4
	subi	sp, sp, 48	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, adjust_position.2969	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 48	! block 4
	lw	t0, -44(sp)	! block 4
	flw	f4, -40(sp)	! block 4
	flw	f1, -8(sp)	! block 4
	flw	f2, -12(sp)	! block 4
	lw	t1, -16(sp)	! block 4
	lw	t2, -20(sp)	! block 4
	sw	t0, -4(sp)	! block 4
	fsw	f1, -8(sp)	! block 4
	fsw	f2, -12(sp)	! block 4
	sw	t1, -16(sp)	! block 4
	sw	t2, -20(sp)	! block 4
	beq zero, zero, 	loop.7954
calc_dirvecs.2980:
	sw	t0, -4(sp)	! block 1
	fsw	f0, -8(sp)	! block 1
	sw	t1, -12(sp)	! block 1
	sw	t2, -16(sp)	! block 1
loop.8007:
	lw	t0, -4(sp)	! block 2
	blt	t0, zero, bge_else.11169	
	lw	t0, -4(sp)	! block 3
	itof	f0, t0	! block 3
	la	tmp, l.8008	
	flw	f1, 0(tmp)	! block 3
	fmul	f0, f0, f1	! block 3
	la	tmp, l.8009	
	flw	f1, 0(tmp)	! block 3
	fsub	f2, f0, f1	! block 3
	la	tmp, l.6278	
	flw	f0, 0(tmp)	! block 3
	mv	t0, zero	! block 3
	lw	t1, -12(sp)	! block 3
	lw	t2, -16(sp)	! block 3
	fmv	f1, f0	! block 3
	flw	f3, -8(sp)	! block 3
	subi	sp, sp, 24	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, calc_dirvec.2972	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 24	! block 3
	lw	t0, -4(sp)	! block 3
	itof	f0, t0	! block 3
	la	tmp, l.8008	
	flw	f1, 0(tmp)	! block 3
	fmul	f0, f0, f1	! block 3
	la	tmp, l.7509	
	flw	f1, 0(tmp)	! block 3
	fadd	f2, f0, f1	! block 3
	la	tmp, l.6278	
	flw	f0, 0(tmp)	! block 3
	lw	t0, -16(sp)	! block 3
	addi	t2, t0, 2	! block 3
	mv	t0, zero	! block 3
	lw	t1, -12(sp)	! block 3
	fmv	f1, f0	! block 3
	flw	f3, -8(sp)	! block 3
	subi	sp, sp, 24	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, calc_dirvec.2972	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 24	! block 3
	li	t1, 1	! block 3
	lw	t0, -4(sp)	! block 3
	subi	t0, t0, 1	! block 3
	sw	t0, -20(sp)	! block 3
	lw	t0, -12(sp)	! block 3
	subi	sp, sp, 24	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, add_mod5.2546	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 24	! block 3
	lw	t1, -20(sp)	! block 3
	flw	f0, -8(sp)	! block 3
	lw	t2, -16(sp)	! block 3
	sw	t1, -4(sp)	! block 3
	fsw	f0, -8(sp)	! block 3
	sw	t0, -12(sp)	! block 3
	sw	t2, -16(sp)	! block 3
	beq zero, zero, 	loop.8007
bge_else.11169:
	ret
calc_dirvec_rows.2985:
	sw	t0, -4(sp)	! block 1
	sw	t1, -8(sp)	! block 1
	sw	t2, -12(sp)	! block 1
loop.8030:
	lw	t0, -4(sp)	! block 2
	blt	t0, zero, bge_else.11170	
	lw	t0, -4(sp)	! block 3
	itof	f0, t0	! block 3
	la	tmp, l.8008	
	flw	f1, 0(tmp)	! block 3
	fmul	f0, f0, f1	! block 3
	la	tmp, l.8009	
	flw	f1, 0(tmp)	! block 3
	fsub	f0, f0, f1	! block 3
	li	t0, 4	! block 3
	lw	t1, -8(sp)	! block 3
	lw	t2, -12(sp)	! block 3
	subi	sp, sp, 16	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, calc_dirvecs.2980	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 16	! block 3
	lw	t0, -4(sp)	! block 3
	subi	t0, t0, 1	! block 3
	sw	t0, -16(sp)	! block 3
	li	t1, 2	! block 3
	lw	t0, -8(sp)	! block 3
	subi	sp, sp, 24	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, add_mod5.2546	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 24	! block 3
	lw	t1, -12(sp)	! block 3
	addi	t2, t1, 4	! block 3
	lw	t1, -16(sp)	! block 3
	sw	t1, -4(sp)	! block 3
	sw	t0, -8(sp)	! block 3
	sw	t2, -12(sp)	! block 3
	beq zero, zero, 	loop.8030
bge_else.11170:
	ret
create_dirvec.2989:
	li	t0, 3	! block 1
	la	tmp, l.6278	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	sw	t0, -4(sp)	! block 1
	la	t0, n_objects.2478	
	lw	t0, 0(t0)	! block 1
	lw	t1, -4(sp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 8	! block 1
	sw	t0, 4(t1)	! block 1
	lw	t0, -4(sp)	! block 1
	sw	t0, 0(t1)	! block 1
	mv	t0, t1	! block 1
	ret
create_dirvec_elements.2991:
	sw	t0, -4(sp)	! block 1
	sw	t1, -8(sp)	! block 1
loop.8049:
	lw	t0, -8(sp)	! block 2
	blt	t0, zero, bge_else.11171	
	subi	sp, sp, 16	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, create_dirvec.2989	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 16	! block 3
	lw	t1, -8(sp)	! block 3
	slli	t2, t1, 2	! block 3
	lw	t1, -4(sp)	! block 3
	add	t1, t1, t2	! block 3
	sw	t0, 0(t1)	! block 3
	lw	t0, -8(sp)	! block 3
	subi	t0, t0, 1	! block 3
	lw	t1, -4(sp)	! block 3
	sw	t1, -4(sp)	! block 3
	sw	t0, -8(sp)	! block 3
	beq zero, zero, 	loop.8049
bge_else.11171:
	ret
create_dirvecs.2994:
	sw	t0, -4(sp)	! block 1
loop.8054:
	lw	t0, -4(sp)	! block 2
	blt	t0, zero, bge_else.11172	
	li	t0, 120	! block 3
	sw	t0, -8(sp)	! block 3
	subi	sp, sp, 16	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, create_dirvec.2989	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 16	! block 3
	mv	t1, t0	! block 3
	lw	t0, -8(sp)	! block 3
	subi	sp, sp, 16	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 16	! block 3
	la	t2, dirvecs.2504	
	lw	t1, -4(sp)	! block 3
	slli	t1, t1, 2	! block 3
	add	t1, t2, t1	! block 3
	sw	t0, 0(t1)	! block 3
	la	t1, dirvecs.2504	
	lw	t0, -4(sp)	! block 3
	slli	t0, t0, 2	! block 3
	add	t0, t1, t0	! block 3
	lw	t0, 0(t0)	! block 3
	li	t1, 118	! block 3
	subi	sp, sp, 16	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, create_dirvec_elements.2991	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 16	! block 3
	lw	t0, -4(sp)	! block 3
	subi	t0, t0, 1	! block 3
	sw	t0, -4(sp)	! block 3
	beq zero, zero, 	loop.8054
bge_else.11172:
	ret
init_dirvec_constants.2996:
	sw	t0, -4(sp)	! block 1
	sw	t1, -8(sp)	! block 1
loop.8065:
	lw	t0, -8(sp)	! block 2
	blt	t0, zero, bge_else.11173	
	lw	t0, -8(sp)	! block 3
	slli	t1, t0, 2	! block 3
	lw	t0, -4(sp)	! block 3
	add	t0, t0, t1	! block 3
	lw	t0, 0(t0)	! block 3
	subi	sp, sp, 16	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, setup_dirvec_constants.2777	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 16	! block 3
	lw	t0, -8(sp)	! block 3
	subi	t0, t0, 1	! block 3
	lw	t1, -4(sp)	! block 3
	sw	t1, -4(sp)	! block 3
	sw	t0, -8(sp)	! block 3
	beq zero, zero, 	loop.8065
bge_else.11173:
	ret
init_vecset_constants.2999:
	sw	t0, -4(sp)	! block 1
loop.8070:
	lw	t0, -4(sp)	! block 2
	blt	t0, zero, bge_else.11174	
	la	t1, dirvecs.2504	
	lw	t0, -4(sp)	! block 3
	slli	t0, t0, 2	! block 3
	add	t0, t1, t0	! block 3
	lw	t0, 0(t0)	! block 3
	li	t1, 119	! block 3
	subi	sp, sp, 8	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, init_dirvec_constants.2996	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 8	! block 3
	lw	t0, -4(sp)	! block 3
	subi	t0, t0, 1	! block 3
	sw	t0, -4(sp)	! block 3
	beq zero, zero, 	loop.8070
bge_else.11174:
	ret
init_dirvecs.3001:
	li	t0, 4	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, create_dirvecs.2994	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	li	t0, 9	! block 1
	mv	t1, zero	! block 1
	mv	t2, zero	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, calc_dirvec_rows.2985	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	li	t0, 4	! block 1
	jal	zero, init_vecset_constants.2999	! block 1
add_reflection.3003:
	sw	t0, -4(sp)	! block 1
	sw	t1, -8(sp)	! block 1
	fsw	f0, -12(sp)	! block 1
	fsw	f1, -16(sp)	! block 1
	fsw	f2, -20(sp)	! block 1
	fsw	f3, -24(sp)	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, create_dirvec.2989	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	sw	t0, -28(sp)	! block 1
	lw	t0, -28(sp)	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, d_vec.2648	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	flw	f0, -16(sp)	! block 1
	flw	f1, -20(sp)	! block 1
	flw	f2, -24(sp)	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, vecset.2549	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	lw	t0, -28(sp)	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, setup_dirvec_constants.2777	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 16	! block 1
	flw	f0, -12(sp)	! block 1
	fsw	f0, 8(t0)	! block 1
	lw	t1, -28(sp)	! block 1
	sw	t1, 4(t0)	! block 1
	lw	t1, -8(sp)	! block 1
	sw	t1, 0(t0)	! block 1
	la	t2, reflections.2506	
	lw	t1, -4(sp)	! block 1
	slli	t1, t1, 2	! block 1
	add	t1, t2, t1	! block 1
	sw	t0, 0(t1)	! block 1
	ret
setup_rect_reflection.3010:
	mv	t2, t0	! block 1
	mv	t0, t1	! block 1
	slli	t1, t2, 2	! block 1
	sw	t1, -4(sp)	! block 1
	la	t1, n_reflections.2507	
	lw	t1, 0(t1)	! block 1
	sw	t1, -8(sp)	! block 1
	la	tmp, l.6256	
	flw	f0, 0(tmp)	! block 1
	fsw	f0, -12(sp)	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_diffuse.2611	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	flw	f1, -12(sp)	! block 1
	fsub	f0, f1, f0	! block 1
	fsw	f0, -16(sp)	! block 1
	la	t0, light.2482	
	flw	f0, 0(t0)	! block 1
	fneg	f0, f0	! block 1
	fsw	f0, -20(sp)	! block 1
	la	t0, light.2482	
	flw	f0, 4(t0)	! block 1
	fneg	f0, f0	! block 1
	fsw	f0, -24(sp)	! block 1
	la	t0, light.2482	
	flw	f0, 8(t0)	! block 1
	fneg	f0, f0	! block 1
	fsw	f0, -28(sp)	! block 1
	lw	t0, -4(sp)	! block 1
	addi	t1, t0, 1	! block 1
	la	t0, light.2482	
	flw	f1, 0(t0)	! block 1
	lw	t0, -8(sp)	! block 1
	flw	f0, -16(sp)	! block 1
	flw	f2, -24(sp)	! block 1
	flw	f3, -28(sp)	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, add_reflection.3003	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	lw	t0, -8(sp)	! block 1
	addi	t0, t0, 1	! block 1
	lw	t1, -4(sp)	! block 1
	addi	t1, t1, 2	! block 1
	la	t2, light.2482	
	flw	f2, 4(t2)	! block 1
	flw	f0, -16(sp)	! block 1
	flw	f1, -20(sp)	! block 1
	flw	f3, -28(sp)	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, add_reflection.3003	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	lw	t0, -8(sp)	! block 1
	addi	t0, t0, 2	! block 1
	lw	t1, -4(sp)	! block 1
	addi	t1, t1, 3	! block 1
	la	t2, light.2482	
	flw	f3, 8(t2)	! block 1
	flw	f0, -16(sp)	! block 1
	flw	f1, -20(sp)	! block 1
	flw	f2, -24(sp)	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, add_reflection.3003	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	lw	t0, -8(sp)	! block 1
	addi	t0, t0, 3	! block 1
	la	t1, n_reflections.2507	
	sw	t0, 0(t1)	! block 1
	ret
setup_surface_reflection.3013:
	sw	t1, -4(sp)	! block 1
	slli	t0, t0, 2	! block 1
	addi	t0, t0, 1	! block 1
	sw	t0, -8(sp)	! block 1
	la	t0, n_reflections.2507	
	lw	t0, 0(t0)	! block 1
	sw	t0, -12(sp)	! block 1
	la	tmp, l.6256	
	flw	f0, 0(tmp)	! block 1
	fsw	f0, -16(sp)	! block 1
	lw	t0, -4(sp)	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_diffuse.2611	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	flw	f1, -16(sp)	! block 1
	fsub	f0, f1, f0	! block 1
	fsw	f0, -20(sp)	! block 1
	lw	t0, -4(sp)	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_abc.2603	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	mv	t1, t0	! block 1
	la	t0, light.2482	
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, veciprod.2565	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	fsw	f0, -24(sp)	! block 1
	la	tmp, l.6257	
	flw	f0, 0(tmp)	! block 1
	fsw	f0, -28(sp)	! block 1
	lw	t0, -4(sp)	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_a.2597	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	flw	f1, -28(sp)	! block 1
	fmul	f1, f1, f0	! block 1
	flw	f0, -24(sp)	! block 1
	fmul	f0, f1, f0	! block 1
	la	t0, light.2482	
	flw	f1, 0(t0)	! block 1
	fsub	f0, f0, f1	! block 1
	fsw	f0, -32(sp)	! block 1
	la	tmp, l.6257	
	flw	f0, 0(tmp)	! block 1
	fsw	f0, -36(sp)	! block 1
	lw	t0, -4(sp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_b.2599	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	flw	f1, -36(sp)	! block 1
	fmul	f1, f1, f0	! block 1
	flw	f0, -24(sp)	! block 1
	fmul	f0, f1, f0	! block 1
	la	t0, light.2482	
	flw	f1, 4(t0)	! block 1
	fsub	f0, f0, f1	! block 1
	fsw	f0, -40(sp)	! block 1
	la	tmp, l.6257	
	flw	f0, 0(tmp)	! block 1
	fsw	f0, -44(sp)	! block 1
	lw	t0, -4(sp)	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_c.2601	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	flw	f1, -44(sp)	! block 1
	fmul	f1, f1, f0	! block 1
	flw	f0, -24(sp)	! block 1
	fmul	f0, f1, f0	! block 1
	la	t0, light.2482	
	flw	f1, 8(t0)	! block 1
	fsub	f3, f0, f1	! block 1
	lw	t0, -12(sp)	! block 1
	lw	t1, -8(sp)	! block 1
	flw	f0, -20(sp)	! block 1
	flw	f1, -32(sp)	! block 1
	flw	f2, -40(sp)	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, add_reflection.3003	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	lw	t0, -12(sp)	! block 1
	addi	t0, t0, 1	! block 1
	la	t1, n_reflections.2507	
	sw	t0, 0(t1)	! block 1
	ret
setup_reflections.3016:
	sw	t0, -4(sp)	! block 1
	lw	t0, -4(sp)	! block 1
	blt	t0, zero, bge_else.11175	
	la	t1, objects.2479	
	lw	t0, -4(sp)	! block 2
	slli	t0, t0, 2	! block 2
	add	t0, t1, t0	! block 2
	lw	t0, 0(t0)	! block 2
	sw	t0, -8(sp)	! block 2
	lw	t0, -8(sp)	! block 2
	subi	sp, sp, 16	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, o_reflectiontype.2591	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 16	! block 2
	li	t1, 2	! block 2
	bne	t0, t1, beq_else.11176	
	lw	t0, -8(sp)	! block 4
	subi	sp, sp, 16	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, o_diffuse.2611	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 16	! block 4
	la	tmp, l.6256	
	flw	f1, 0(tmp)	! block 4
	fless	t0, f0, f1	! block 4
	bne	t0, zero, beq_else.11177	
	ret
beq_else.11177:
	lw	t0, -8(sp)	! block 7
	subi	sp, sp, 16	! block 7
	sw	ra, 0(sp)	! block 7
	jal	ra, o_form.2589	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 16	! block 7
	li	t1, 1	! block 7
	bne	t0, t1, beq_else.11178	
	lw	t0, -4(sp)	! block 8
	lw	t1, -8(sp)	! block 8
	jal	zero, setup_rect_reflection.3010	! block 8
beq_else.11178:
	li	t1, 2	! block 9
	bne	t0, t1, beq_else.11179	
	lw	t0, -4(sp)	! block 10
	lw	t1, -8(sp)	! block 10
	jal	zero, setup_surface_reflection.3013	! block 10
beq_else.11179:
	ret
beq_else.11176:
	ret
bge_else.11175:
	ret
rt.3018:
	sw	t2, -4(sp)	! block 1
	la	t2, image_size.2495	
	sw	t0, 0(t2)	! block 1
	la	t2, image_size.2495	
	sw	t1, 4(t2)	! block 1
	srai	t3, t0, 1	! block 1
	la	t2, image_center.2496	
	sw	t3, 0(t2)	! block 1
	srai	t1, t1, 1	! block 1
	la	t2, image_center.2496	
	sw	t1, 4(t2)	! block 1
	la	tmp, l.8170	
	flw	f0, 0(tmp)	! block 1
	itof	f1, t0	! block 1
	finv	f1, f1	! block 1
	fmul	f0, f0, f1	! block 1
	la	t0, scan_pitch.2497	
	fsw	f0, 0(t0)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, create_pixelline.2965	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	sw	t0, -8(sp)	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, create_pixelline.2965	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	sw	t0, -12(sp)	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, create_pixelline.2965	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	sw	t0, -16(sp)	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, read_parameter.2679	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	lw	t0, -4(sp)	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, write_ppm_header.2922	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, init_dirvecs.3001	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	la	t0, light_dirvec.2505	
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, d_vec.2648	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	la	t1, light.2482	
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, veccpy.2559	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	la	t0, light_dirvec.2505	
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, setup_dirvec_constants.2777	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	la	t0, n_objects.2478	
	lw	t0, 0(t0)	! block 1
	subi	t0, t0, 1	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, setup_reflections.3016	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	lw	t0, -12(sp)	! block 1
	mv	t1, zero	! block 1
	mv	t2, zero	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, pretrace_line.2940	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	li	t4, 2	! block 1
	mv	t0, zero	! block 1
	lw	t1, -8(sp)	! block 1
	lw	t2, -12(sp)	! block 1
	lw	t3, -16(sp)	! block 1
	lw	t5, -4(sp)	! block 1
	jal	zero, scan_line.2951	! block 1
_min_caml_start: # main entry point
	subi sp, sp, 4
	sw ra, 0(sp)
#	main program starts
	li	t0, 512	! block 1
	lui	t0, 0	
	li	t2, 3	! block 1
	mv	t1, t0	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, rt.3018	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
#	main program ends
	lw ra, 0(sp)
	addi sp, sp, 4
	ret
