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
n_objects.2462:	 # Int array
	.word	0
	.align 2
sinit_0:
	.align 2
objects.2463:	 # (Int * Int * Int * Int * Float array * Float array * Bool * Float array * Float array * Float array * Float array) array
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
screen.2464:	 # Float array
	.rept 3
	.word	0
	.endr
	.align 2
viewpoint.2465:	 # Float array
	.rept 3
	.word	0
	.endr
	.align 2
light.2466:	 # Float array
	.rept 3
	.word	0
	.endr
	.align 2
beam.2467:	 # Float array
	.word	1132396544
	.align 2
sinit_1:
	.word	-1
	.align 2
and_net.2468:	 # Int array array
	.rept 50
	.word	sinit_1
	.endr
	.align 2
sinit_2:
	.word	sinit_1
	.align 2
or_net.2469:	 # Int array array array
	.word	sinit_2
	.align 2
solver_dist.2470:	 # Float array
	.word	0
	.align 2
intsec_rectside.2471:	 # Int array
	.word	0
	.align 2
tmin.2472:	 # Float array
	.word	1315859240
	.align 2
intersection_point.2473:	 # Float array
	.rept 3
	.word	0
	.endr
	.align 2
intersected_object_id.2474:	 # Int array
	.word	0
	.align 2
nvector.2475:	 # Float array
	.rept 3
	.word	0
	.endr
	.align 2
texture_color.2476:	 # Float array
	.rept 3
	.word	0
	.endr
	.align 2
diffuse_ray.2477:	 # Float array
	.rept 3
	.word	0
	.endr
	.align 2
rgb.2478:	 # Float array
	.rept 3
	.word	0
	.endr
	.align 2
image_size.2479:	 # Int array
	.rept 2
	.word	0
	.endr
	.align 2
image_center.2480:	 # Int array
	.rept 2
	.word	0
	.endr
	.align 2
scan_pitch.2481:	 # Float array
	.word	0
	.align 2
startp.2482:	 # Float array
	.rept 3
	.word	0
	.endr
	.align 2
startp_fast.2483:	 # Float array
	.rept 3
	.word	0
	.endr
	.align 2
screenx_dir.2484:	 # Float array
	.rept 3
	.word	0
	.endr
	.align 2
screeny_dir.2485:	 # Float array
	.rept 3
	.word	0
	.endr
	.align 2
screenz_dir.2486:	 # Float array
	.rept 3
	.word	0
	.endr
	.align 2
ptrace_dirvec.2487:	 # Float array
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
dirvecs.2488:	 # (Float array * Float array array) array array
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
light_dirvec.2489:	 # (Float array * Float array array)
	.word	sinit_7
	.word	sinit_8
	.align 2
sinit_9:
	.align 2
sinit_10:
	.align 2
reflections.2490:	 # (Int * (Float array * Float array array) * Float) array
	.rept 180
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.endr
	.align 2
n_reflections.2491:	 # Int array
	.word	0
	.align 2
pi.2492:	 # Float
	.word	1078530011
	.align 2
pi_half.2493:	 # Float
	.word	1070141403
	.align 2
pi_quarter.2494:	 # Float
	.word	1061752795
	.align 2
two_pi.2495:	 # Float
	.word	1086918619
	.align 2
inv_two_pi.2496:	 # Float
	.word	1042479491
	.align 2
l.15377:	 # 128.000000
	.word	1124073472
	.align 2
l.15150:	 # 0.900000
	.word	1063675494
	.align 2
l.14406:	 # 150.000000
	.word	1125515264
	.align 2
l.14358:	 # -150.000000
	.word	-1021968384
	.align 2
l.14243:	 # 0.100000
	.word	1036831949
	.align 2
l.14145:	 # -2.000000
	.word	-1073741824
	.align 2
l.14128:	 # 0.003906
	.word	998244352
	.align 2
l.13976:	 # 20.000000
	.word	1101004800
	.align 2
l.13975:	 # 0.050000
	.word	1028443341
	.align 2
l.13951:	 # 0.250000
	.word	1048576000
	.align 2
l.13927:	 # 10.000000
	.word	1092616192
	.align 2
l.13919:	 # 0.300000
	.word	1050253722
	.align 2
l.13918:	 # 255.000000
	.word	1132396544
	.align 2
l.13917:	 # 0.150000
	.word	1041865114
	.align 2
l.13907:	 # 3.141593
	.word	1078530011
	.align 2
l.13906:	 # 30.000000
	.word	1106247680
	.align 2
l.13901:	 # 15.000000
	.word	1097859072
	.align 2
l.13900:	 # 0.000100
	.word	953267991
	.align 2
l.13830:	 # 100000000.000000
	.word	1287568416
	.align 2
l.13770:	 # 1000000000.000000
	.word	1315859240
	.align 2
l.13457:	 # -0.100000
	.word	-1110651699
	.align 2
l.13389:	 # 0.010000
	.word	1008981770
	.align 2
l.13388:	 # -0.200000
	.word	-1102263091
	.align 2
l.13022:	 # 2.000000
	.word	1073741824
	.align 2
l.12797:	 # -200.000000
	.word	-1018691584
	.align 2
l.12794:	 # 200.000000
	.word	1128792064
	.align 2
l.12725:	 # 0.017453
	.word	1016003125
	.align 2
l.12710:	 # -1.000000
	.word	-1082130432
	.align 2
l.12685:	 # 0.000000
	.word	0
	.align 2
l.12680:	 # 0.076923
	.word	1033734617
	.align 2
l.12679:	 # 0.090909
	.word	1035611788
	.align 2
l.12678:	 # 0.111111
	.word	1038323257
	.align 2
l.12677:	 # 0.142857
	.word	1041385764
	.align 2
l.12676:	 # 0.200000
	.word	1045220557
	.align 2
l.12675:	 # 0.333333
	.word	1051372203
	.align 2
l.12673:	 # 0.437500
	.word	1054867456
	.align 2
l.12671:	 # 2.437500
	.word	1075576832
	.align 2
l.12667:	 # 0.000025
	.word	936380824
	.align 2
l.12666:	 # 0.001389
	.word	985009002
	.align 2
l.12665:	 # 0.041667
	.word	1026206380
	.align 2
l.12664:	 # 0.500000
	.word	1056964608
	.align 2
l.12662:	 # 0.000198
	.word	961547335
	.align 2
l.12661:	 # 0.008333
	.word	1007192197
	.align 2
l.12660:	 # 0.166667
	.word	1042983595
	.align 2
l.12659:	 # 1.000000
	.word	1065353216
	.text
	.global _min_caml_start
	.align 2
sin_reduce_to_pi_quarter.2505:
	la	tmp, pi_quarter.2494	
	flw	f1, 0(tmp)	! block 1
	fless	t0, f0, f1	! block 1
	bne	t0, zero, beq_else.18251	
	la	tmp, pi_half.2493	
	flw	f1, 0(tmp)	! block 2
	fsub	f0, f1, f0	! block 2
	fmul	f5, f0, f0	! block 2
	la	tmp, l.12659	
	flw	f4, 0(tmp)	! block 2
	la	tmp, l.12664	
	flw	f3, 0(tmp)	! block 2
	la	tmp, l.12665	
	flw	f2, 0(tmp)	! block 2
	la	tmp, l.12666	
	flw	f1, 0(tmp)	! block 2
	la	tmp, l.12667	
	flw	f0, 0(tmp)	! block 2
	fmul	f0, f0, f5	! block 2
	fsub	f0, f1, f0	! block 2
	fmul	f0, f0, f5	! block 2
	fsub	f0, f2, f0	! block 2
	fmul	f0, f0, f5	! block 2
	fsub	f0, f3, f0	! block 2
	fmul	f0, f0, f5	! block 2
	fsub	f0, f4, f0	! block 2
	ret
beq_else.18251:
	fmul	f5, f0, f0	! block 3
	la	tmp, l.12659	
	flw	f4, 0(tmp)	! block 3
	la	tmp, l.12660	
	flw	f3, 0(tmp)	! block 3
	la	tmp, l.12661	
	flw	f2, 0(tmp)	! block 3
	la	tmp, l.12662	
	flw	f1, 0(tmp)	! block 3
	fmul	f1, f1, f5	! block 3
	fsub	f1, f2, f1	! block 3
	fmul	f1, f1, f5	! block 3
	fsub	f1, f3, f1	! block 3
	fmul	f1, f1, f5	! block 3
	fsub	f1, f4, f1	! block 3
	fmul	f0, f0, f1	! block 3
	ret
cos_reduce_to_pi_quarter.2513:
	la	tmp, pi_quarter.2494	
	flw	f1, 0(tmp)	! block 1
	fless	t0, f0, f1	! block 1
	bne	t0, zero, beq_else.18252	
	la	tmp, pi_half.2493	
	flw	f1, 0(tmp)	! block 2
	fsub	f5, f1, f0	! block 2
	fmul	f4, f5, f5	! block 2
	la	tmp, l.12659	
	flw	f3, 0(tmp)	! block 2
	la	tmp, l.12660	
	flw	f2, 0(tmp)	! block 2
	la	tmp, l.12661	
	flw	f1, 0(tmp)	! block 2
	la	tmp, l.12662	
	flw	f0, 0(tmp)	! block 2
	fmul	f0, f0, f4	! block 2
	fsub	f0, f1, f0	! block 2
	fmul	f0, f0, f4	! block 2
	fsub	f0, f2, f0	! block 2
	fmul	f0, f0, f4	! block 2
	fsub	f0, f3, f0	! block 2
	fmul	f0, f5, f0	! block 2
	ret
beq_else.18252:
	fmul	f5, f0, f0	! block 3
	la	tmp, l.12659	
	flw	f4, 0(tmp)	! block 3
	la	tmp, l.12664	
	flw	f3, 0(tmp)	! block 3
	la	tmp, l.12665	
	flw	f2, 0(tmp)	! block 3
	la	tmp, l.12666	
	flw	f1, 0(tmp)	! block 3
	la	tmp, l.12667	
	flw	f0, 0(tmp)	! block 3
	fmul	f0, f0, f5	! block 3
	fsub	f0, f1, f0	! block 3
	fmul	f0, f0, f5	! block 3
	fsub	f0, f2, f0	! block 3
	fmul	f0, f0, f5	! block 3
	fsub	f0, f3, f0	! block 3
	fmul	f0, f0, f5	! block 3
	fsub	f0, f4, f0	! block 3
	ret
atan_reduce.2521:
	la	tmp, l.12671	
	flw	f1, 0(tmp)	! block 1
	fless	t0, f0, f1	! block 1
	bne	t0, zero, beq_else.18253	
	la	tmp, l.12659	
	flw	f2, 0(tmp)	! block 2
	finv	f0, f0	! block 2
	fmul	f3, f2, f0	! block 2
	fmul	f5, f3, f3	! block 2
	la	tmp, l.12675	
	flw	f6, 0(tmp)	! block 2
	la	tmp, l.12676	
	flw	f8, 0(tmp)	! block 2
	la	tmp, l.12677	
	flw	f7, 0(tmp)	! block 2
	la	tmp, l.12678	
	flw	f4, 0(tmp)	! block 2
	la	tmp, l.12679	
	flw	f1, 0(tmp)	! block 2
	la	tmp, l.12680	
	flw	f0, 0(tmp)	! block 2
	fmul	f0, f0, f5	! block 2
	fsub	f0, f1, f0	! block 2
	fmul	f0, f0, f5	! block 2
	fsub	f0, f4, f0	! block 2
	fmul	f0, f0, f5	! block 2
	fsub	f0, f7, f0	! block 2
	fmul	f0, f0, f5	! block 2
	fsub	f0, f8, f0	! block 2
	fmul	f0, f0, f5	! block 2
	fsub	f0, f6, f0	! block 2
	fmul	f0, f0, f5	! block 2
	fsub	f0, f2, f0	! block 2
	fmul	f1, f3, f0	! block 2
	la	tmp, pi_half.2493	
	flw	f0, 0(tmp)	! block 2
	fsub	f0, f0, f1	! block 2
	ret
beq_else.18253:
	la	tmp, l.12673	
	flw	f1, 0(tmp)	! block 3
	fless	t0, f0, f1	! block 3
	bne	t0, zero, beq_else.18254	
	la	tmp, l.12659	
	flw	f2, 0(tmp)	! block 4
	fsub	f1, f0, f2	! block 4
	fadd	f0, f2, f0	! block 4
	finv	f0, f0	! block 4
	fmul	f3, f1, f0	! block 4
	fmul	f5, f3, f3	! block 4
	la	tmp, l.12675	
	flw	f6, 0(tmp)	! block 4
	la	tmp, l.12676	
	flw	f8, 0(tmp)	! block 4
	la	tmp, l.12677	
	flw	f7, 0(tmp)	! block 4
	la	tmp, l.12678	
	flw	f4, 0(tmp)	! block 4
	la	tmp, l.12679	
	flw	f1, 0(tmp)	! block 4
	la	tmp, l.12680	
	flw	f0, 0(tmp)	! block 4
	fmul	f0, f0, f5	! block 4
	fsub	f0, f1, f0	! block 4
	fmul	f0, f0, f5	! block 4
	fsub	f0, f4, f0	! block 4
	fmul	f0, f0, f5	! block 4
	fsub	f0, f7, f0	! block 4
	fmul	f0, f0, f5	! block 4
	fsub	f0, f8, f0	! block 4
	fmul	f0, f0, f5	! block 4
	fsub	f0, f6, f0	! block 4
	fmul	f0, f0, f5	! block 4
	fsub	f0, f2, f0	! block 4
	fmul	f1, f3, f0	! block 4
	la	tmp, pi_quarter.2494	
	flw	f0, 0(tmp)	! block 4
	fadd	f0, f0, f1	! block 4
	ret
beq_else.18254:
	fmul	f5, f0, f0	! block 5
	la	tmp, l.12659	
	flw	f4, 0(tmp)	! block 5
	la	tmp, l.12675	
	flw	f6, 0(tmp)	! block 5
	la	tmp, l.12676	
	flw	f8, 0(tmp)	! block 5
	la	tmp, l.12677	
	flw	f7, 0(tmp)	! block 5
	la	tmp, l.12678	
	flw	f3, 0(tmp)	! block 5
	la	tmp, l.12679	
	flw	f2, 0(tmp)	! block 5
	la	tmp, l.12680	
	flw	f1, 0(tmp)	! block 5
	fmul	f1, f1, f5	! block 5
	fsub	f1, f2, f1	! block 5
	fmul	f1, f1, f5	! block 5
	fsub	f1, f3, f1	! block 5
	fmul	f1, f1, f5	! block 5
	fsub	f1, f7, f1	! block 5
	fmul	f1, f1, f5	! block 5
	fsub	f1, f8, f1	! block 5
	fmul	f1, f1, f5	! block 5
	fsub	f1, f6, f1	! block 5
	fmul	f1, f1, f5	! block 5
	fsub	f1, f4, f1	! block 5
	fmul	f0, f0, f1	! block 5
	ret
atan.2523:
	la	tmp, l.12685	
	flw	f1, 0(tmp)	! block 1
	fless	t0, f1, f0	! block 1
	bne	t0, zero, beq_else.18255	
	fneg	f3, f0	! block 2
	la	tmp, l.12671	
	flw	f0, 0(tmp)	! block 2
	fless	t0, f3, f0	! block 2
	bne	t0, zero, beq_else.18256	
	la	tmp, l.12659	
	flw	f2, 0(tmp)	! block 4
	finv	f0, f3	! block 4
	fmul	f3, f2, f0	! block 4
	fmul	f5, f3, f3	! block 4
	la	tmp, l.12675	
	flw	f6, 0(tmp)	! block 4
	la	tmp, l.12676	
	flw	f8, 0(tmp)	! block 4
	la	tmp, l.12677	
	flw	f7, 0(tmp)	! block 4
	la	tmp, l.12678	
	flw	f4, 0(tmp)	! block 4
	la	tmp, l.12679	
	flw	f1, 0(tmp)	! block 4
	la	tmp, l.12680	
	flw	f0, 0(tmp)	! block 4
	fmul	f0, f0, f5	! block 4
	fsub	f0, f1, f0	! block 4
	fmul	f0, f0, f5	! block 4
	fsub	f0, f4, f0	! block 4
	fmul	f0, f0, f5	! block 4
	fsub	f0, f7, f0	! block 4
	fmul	f0, f0, f5	! block 4
	fsub	f0, f8, f0	! block 4
	fmul	f0, f0, f5	! block 4
	fsub	f0, f6, f0	! block 4
	fmul	f0, f0, f5	! block 4
	fsub	f0, f2, f0	! block 4
	fmul	f1, f3, f0	! block 4
	la	tmp, pi_half.2493	
	flw	f0, 0(tmp)	! block 4
	fsub	f0, f0, f1	! block 4
	jal	zero, beq_cont.18257	
beq_else.18256:
	la	tmp, l.12673	
	flw	f0, 0(tmp)	! block 5
	fless	t0, f3, f0	! block 5
	bne	t0, zero, beq_else.18258	
	la	tmp, l.12659	
	flw	f2, 0(tmp)	! block 6
	fsub	f1, f3, f2	! block 6
	fadd	f0, f3, f2	! block 6
	finv	f0, f0	! block 6
	fmul	f3, f1, f0	! block 6
	fmul	f5, f3, f3	! block 6
	la	tmp, l.12675	
	flw	f6, 0(tmp)	! block 6
	la	tmp, l.12676	
	flw	f8, 0(tmp)	! block 6
	la	tmp, l.12677	
	flw	f7, 0(tmp)	! block 6
	la	tmp, l.12678	
	flw	f4, 0(tmp)	! block 6
	la	tmp, l.12679	
	flw	f1, 0(tmp)	! block 6
	la	tmp, l.12680	
	flw	f0, 0(tmp)	! block 6
	fmul	f0, f0, f5	! block 6
	fsub	f0, f1, f0	! block 6
	fmul	f0, f0, f5	! block 6
	fsub	f0, f4, f0	! block 6
	fmul	f0, f0, f5	! block 6
	fsub	f0, f7, f0	! block 6
	fmul	f0, f0, f5	! block 6
	fsub	f0, f8, f0	! block 6
	fmul	f0, f0, f5	! block 6
	fsub	f0, f6, f0	! block 6
	fmul	f0, f0, f5	! block 6
	fsub	f0, f2, f0	! block 6
	fmul	f1, f3, f0	! block 6
	la	tmp, pi_quarter.2494	
	flw	f0, 0(tmp)	! block 6
	fadd	f0, f1, f0	! block 6
	jal	zero, beq_cont.18259	
beq_else.18258:
	fmul	f5, f3, f3	! block 7
	la	tmp, l.12659	
	flw	f4, 0(tmp)	! block 7
	la	tmp, l.12675	
	flw	f6, 0(tmp)	! block 7
	la	tmp, l.12676	
	flw	f8, 0(tmp)	! block 7
	la	tmp, l.12677	
	flw	f7, 0(tmp)	! block 7
	la	tmp, l.12678	
	flw	f2, 0(tmp)	! block 7
	la	tmp, l.12679	
	flw	f1, 0(tmp)	! block 7
	la	tmp, l.12680	
	flw	f0, 0(tmp)	! block 7
	fmul	f0, f0, f5	! block 7
	fsub	f0, f1, f0	! block 7
	fmul	f0, f0, f5	! block 7
	fsub	f0, f2, f0	! block 7
	fmul	f0, f0, f5	! block 7
	fsub	f0, f7, f0	! block 7
	fmul	f0, f0, f5	! block 7
	fsub	f0, f8, f0	! block 7
	fmul	f0, f0, f5	! block 7
	fsub	f0, f6, f0	! block 7
	fmul	f0, f0, f5	! block 7
	fsub	f0, f4, f0	! block 7
	fmul	f0, f3, f0	! block 7
beq_cont.18259:
beq_cont.18257:
	fneg	f0, f0	! block 9
	ret
beq_else.18255:
	la	tmp, l.12671	
	flw	f1, 0(tmp)	! block 3
	fless	t0, f0, f1	! block 3
	bne	t0, zero, beq_else.18260	
	la	tmp, l.12659	
	flw	f2, 0(tmp)	! block 10
	finv	f0, f0	! block 10
	fmul	f3, f2, f0	! block 10
	fmul	f5, f3, f3	! block 10
	la	tmp, l.12675	
	flw	f6, 0(tmp)	! block 10
	la	tmp, l.12676	
	flw	f8, 0(tmp)	! block 10
	la	tmp, l.12677	
	flw	f7, 0(tmp)	! block 10
	la	tmp, l.12678	
	flw	f4, 0(tmp)	! block 10
	la	tmp, l.12679	
	flw	f1, 0(tmp)	! block 10
	la	tmp, l.12680	
	flw	f0, 0(tmp)	! block 10
	fmul	f0, f0, f5	! block 10
	fsub	f0, f1, f0	! block 10
	fmul	f0, f0, f5	! block 10
	fsub	f0, f4, f0	! block 10
	fmul	f0, f0, f5	! block 10
	fsub	f0, f7, f0	! block 10
	fmul	f0, f0, f5	! block 10
	fsub	f0, f8, f0	! block 10
	fmul	f0, f0, f5	! block 10
	fsub	f0, f6, f0	! block 10
	fmul	f0, f0, f5	! block 10
	fsub	f0, f2, f0	! block 10
	fmul	f1, f3, f0	! block 10
	la	tmp, pi_half.2493	
	flw	f0, 0(tmp)	! block 10
	fsub	f0, f0, f1	! block 10
	ret
beq_else.18260:
	la	tmp, l.12673	
	flw	f1, 0(tmp)	! block 11
	fless	t0, f0, f1	! block 11
	bne	t0, zero, beq_else.18261	
	la	tmp, l.12659	
	flw	f2, 0(tmp)	! block 12
	fsub	f1, f0, f2	! block 12
	fadd	f0, f2, f0	! block 12
	finv	f0, f0	! block 12
	fmul	f3, f1, f0	! block 12
	fmul	f5, f3, f3	! block 12
	la	tmp, l.12675	
	flw	f6, 0(tmp)	! block 12
	la	tmp, l.12676	
	flw	f8, 0(tmp)	! block 12
	la	tmp, l.12677	
	flw	f7, 0(tmp)	! block 12
	la	tmp, l.12678	
	flw	f4, 0(tmp)	! block 12
	la	tmp, l.12679	
	flw	f1, 0(tmp)	! block 12
	la	tmp, l.12680	
	flw	f0, 0(tmp)	! block 12
	fmul	f0, f0, f5	! block 12
	fsub	f0, f1, f0	! block 12
	fmul	f0, f0, f5	! block 12
	fsub	f0, f4, f0	! block 12
	fmul	f0, f0, f5	! block 12
	fsub	f0, f7, f0	! block 12
	fmul	f0, f0, f5	! block 12
	fsub	f0, f8, f0	! block 12
	fmul	f0, f0, f5	! block 12
	fsub	f0, f6, f0	! block 12
	fmul	f0, f0, f5	! block 12
	fsub	f0, f2, f0	! block 12
	fmul	f1, f3, f0	! block 12
	la	tmp, pi_quarter.2494	
	flw	f0, 0(tmp)	! block 12
	fadd	f0, f0, f1	! block 12
	ret
beq_else.18261:
	fmul	f5, f0, f0	! block 13
	la	tmp, l.12659	
	flw	f4, 0(tmp)	! block 13
	la	tmp, l.12675	
	flw	f6, 0(tmp)	! block 13
	la	tmp, l.12676	
	flw	f8, 0(tmp)	! block 13
	la	tmp, l.12677	
	flw	f7, 0(tmp)	! block 13
	la	tmp, l.12678	
	flw	f3, 0(tmp)	! block 13
	la	tmp, l.12679	
	flw	f2, 0(tmp)	! block 13
	la	tmp, l.12680	
	flw	f1, 0(tmp)	! block 13
	fmul	f1, f1, f5	! block 13
	fsub	f1, f2, f1	! block 13
	fmul	f1, f1, f5	! block 13
	fsub	f1, f3, f1	! block 13
	fmul	f1, f1, f5	! block 13
	fsub	f1, f7, f1	! block 13
	fmul	f1, f1, f5	! block 13
	fsub	f1, f8, f1	! block 13
	fmul	f1, f1, f5	! block 13
	fsub	f1, f6, f1	! block 13
	fmul	f1, f1, f5	! block 13
	fsub	f1, f4, f1	! block 13
	fmul	f0, f0, f1	! block 13
	ret
print_int.2525:
	li	t2, 0	! block 1
	li	t3, 0	! block 1
loop.12699:
	li	t1, 100	! block 2
	blt	t0, t1, bge_else.18262	
	addi	t1, t2, 1	! block 3
	subi	t0, t0, 100	! block 3
	mv	t2, t1	! block 3
	li	t3, 1	! block 3
	beq zero, zero, 	loop.12699
bge_else.18262:
	blt	zero, t2, bge_else.18263	
	jal	zero, bge_cont.18264	
bge_else.18263:
	addi	t1, t2, 48	! block 6
	print_char	t1	! block 6
bge_cont.18264:
	li	t1, 0	! block 7
	mv	t2, t0	! block 7
	mv	t0, t3	! block 7
loop.12700:
	li	t3, 10	! block 8
	blt	t2, t3, bge_else.18265	
	addi	t1, t1, 1	! block 9
	subi	t2, t2, 10	! block 9
	beq zero, zero, 	loop.12700
bge_else.18265:
	bne	t0, zero, beq_else.18266	
	blt	zero, t1, bge_else.18268	
	jal	zero, bge_cont.18269	
bge_else.18268:
	addi	t0, t1, 48	! block 14
	print_char	t0	! block 14
bge_cont.18269:
	jal	zero, beq_cont.18267	
beq_else.18266:
	addi	t0, t1, 48	! block 12
	print_char	t0	! block 12
beq_cont.18267:
	addi	t0, t2, 48	! block 16
	print_char	t0	! block 16
	ret
vecunit_sgn.2548:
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
	bne	t2, zero, beq_else.18270	
	bne	t1, zero, beq_else.18272	
	la	tmp, l.12659	
	flw	f1, 0(tmp)	! block 4
	finv	f0, f0	! block 4
	fmul	f1, f1, f0	! block 4
	jal	zero, beq_cont.18273	
beq_else.18272:
	la	tmp, l.12710	
	flw	f1, 0(tmp)	! block 5
	finv	f0, f0	! block 5
	fmul	f1, f1, f0	! block 5
beq_cont.18273:
	jal	zero, beq_cont.18271	
beq_else.18270:
	la	tmp, l.12659	
	flw	f1, 0(tmp)	! block 3
beq_cont.18271:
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
read_screen_settings.2646:
	read_float	f0	! block 1
	la	t0, screen.2464	
	fsw	f0, 0(t0)	! block 1
	read_float	f0	! block 1
	la	t0, screen.2464	
	fsw	f0, 4(t0)	! block 1
	read_float	f0	! block 1
	la	t0, screen.2464	
	fsw	f0, 8(t0)	! block 1
	read_float	f0	! block 1
	la	tmp, l.12725	
	flw	f1, 0(tmp)	! block 1
	fmul	f0, f0, f1	! block 1
	fsw	f0, -4(sp)	! block 1
	la	tmp, inv_two_pi.2496	
	flw	f1, 0(tmp)	! block 1
	flw	f0, -4(sp)	! block 1
	fmul	f0, f1, f0	! block 1
	floor	f1, f0	! block 1
	la	tmp, two_pi.2495	
	flw	f0, 0(tmp)	! block 1
	fmul	f1, f1, f0	! block 1
	flw	f0, -4(sp)	! block 1
	fsub	f0, f0, f1	! block 1
	la	tmp, l.12685	
	flw	f1, 0(tmp)	! block 1
	fless	t0, f1, f0	! block 1
	bne	t0, zero, beq_else.18274	
	la	tmp, two_pi.2495	
	flw	f1, 0(tmp)	! block 2
	fadd	f0, f0, f1	! block 2
	jal	zero, beq_cont.18275	
beq_else.18274:
beq_cont.18275:
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 4
	fless	t0, f0, f1	! block 4
	bne	t0, zero, beq_else.18276	
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 5
	fsub	f0, f0, f1	! block 5
	la	tmp, pi_half.2493	
	flw	f1, 0(tmp)	! block 5
	fless	t0, f0, f1	! block 5
	bne	t0, zero, beq_else.18278	
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 7
	fsub	f0, f1, f0	! block 7
	subi	sp, sp, 8	! block 7
	sw	ra, 0(sp)	! block 7
	jal	ra, cos_reduce_to_pi_quarter.2513	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 8	! block 7
	fneg	f0, f0	! block 7
	jal	zero, beq_cont.18279	
beq_else.18278:
	subi	sp, sp, 8	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, cos_reduce_to_pi_quarter.2513	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 8	! block 8
beq_cont.18279:
	fneg	f0, f0	! block 9
	fsw	f0, -8(sp)	! block 9
	jal	zero, beq_cont.18277	
beq_else.18276:
	la	tmp, pi_half.2493	
	flw	f1, 0(tmp)	! block 6
	fless	t0, f0, f1	! block 6
	bne	t0, zero, beq_else.18280	
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 10
	fsub	f0, f1, f0	! block 10
	subi	sp, sp, 16	! block 10
	sw	ra, 0(sp)	! block 10
	jal	ra, cos_reduce_to_pi_quarter.2513	! block 10
	lw	ra, 0(sp)	! block 10
	addi	sp, sp, 16	! block 10
	fneg	f0, f0	! block 10
	fsw	f0, -8(sp)	! block 10
	jal	zero, beq_cont.18281	
beq_else.18280:
	subi	sp, sp, 16	! block 11
	sw	ra, 0(sp)	! block 11
	jal	ra, cos_reduce_to_pi_quarter.2513	! block 11
	lw	ra, 0(sp)	! block 11
	addi	sp, sp, 16	! block 11
	fsw	f0, -8(sp)	! block 11
beq_cont.18281:
beq_cont.18277:
	la	tmp, inv_two_pi.2496	
	flw	f1, 0(tmp)	! block 13
	flw	f0, -4(sp)	! block 13
	fmul	f0, f1, f0	! block 13
	floor	f1, f0	! block 13
	la	tmp, two_pi.2495	
	flw	f0, 0(tmp)	! block 13
	fmul	f1, f1, f0	! block 13
	flw	f0, -4(sp)	! block 13
	fsub	f0, f0, f1	! block 13
	la	tmp, l.12685	
	flw	f1, 0(tmp)	! block 13
	fless	t0, f1, f0	! block 13
	bne	t0, zero, beq_else.18282	
	la	tmp, two_pi.2495	
	flw	f1, 0(tmp)	! block 14
	fadd	f0, f0, f1	! block 14
	jal	zero, beq_cont.18283	
beq_else.18282:
beq_cont.18283:
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 16
	fless	t0, f0, f1	! block 16
	bne	t0, zero, beq_else.18284	
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 17
	fsub	f0, f0, f1	! block 17
	la	tmp, pi_half.2493	
	flw	f1, 0(tmp)	! block 17
	fless	t0, f0, f1	! block 17
	bne	t0, zero, beq_else.18286	
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 19
	fsub	f0, f1, f0	! block 19
	subi	sp, sp, 16	! block 19
	sw	ra, 0(sp)	! block 19
	jal	ra, sin_reduce_to_pi_quarter.2505	! block 19
	lw	ra, 0(sp)	! block 19
	addi	sp, sp, 16	! block 19
	jal	zero, beq_cont.18287	
beq_else.18286:
	subi	sp, sp, 16	! block 20
	sw	ra, 0(sp)	! block 20
	jal	ra, sin_reduce_to_pi_quarter.2505	! block 20
	lw	ra, 0(sp)	! block 20
	addi	sp, sp, 16	! block 20
beq_cont.18287:
	fneg	f0, f0	! block 21
	fsw	f0, -12(sp)	! block 21
	jal	zero, beq_cont.18285	
beq_else.18284:
	la	tmp, pi_half.2493	
	flw	f1, 0(tmp)	! block 18
	fless	t0, f0, f1	! block 18
	bne	t0, zero, beq_else.18288	
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 22
	fsub	f0, f1, f0	! block 22
	subi	sp, sp, 16	! block 22
	sw	ra, 0(sp)	! block 22
	jal	ra, sin_reduce_to_pi_quarter.2505	! block 22
	lw	ra, 0(sp)	! block 22
	addi	sp, sp, 16	! block 22
	fsw	f0, -12(sp)	! block 22
	jal	zero, beq_cont.18289	
beq_else.18288:
	subi	sp, sp, 16	! block 23
	sw	ra, 0(sp)	! block 23
	jal	ra, sin_reduce_to_pi_quarter.2505	! block 23
	lw	ra, 0(sp)	! block 23
	addi	sp, sp, 16	! block 23
	fsw	f0, -12(sp)	! block 23
beq_cont.18289:
beq_cont.18285:
	read_float	f0	! block 25
	la	tmp, l.12725	
	flw	f1, 0(tmp)	! block 25
	fmul	f0, f0, f1	! block 25
	fsw	f0, -16(sp)	! block 25
	la	tmp, inv_two_pi.2496	
	flw	f1, 0(tmp)	! block 25
	flw	f0, -16(sp)	! block 25
	fmul	f0, f1, f0	! block 25
	floor	f1, f0	! block 25
	la	tmp, two_pi.2495	
	flw	f0, 0(tmp)	! block 25
	fmul	f1, f1, f0	! block 25
	flw	f0, -16(sp)	! block 25
	fsub	f0, f0, f1	! block 25
	la	tmp, l.12685	
	flw	f1, 0(tmp)	! block 25
	fless	t0, f1, f0	! block 25
	bne	t0, zero, beq_else.18290	
	la	tmp, two_pi.2495	
	flw	f1, 0(tmp)	! block 26
	fadd	f0, f0, f1	! block 26
	jal	zero, beq_cont.18291	
beq_else.18290:
beq_cont.18291:
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 28
	fless	t0, f0, f1	! block 28
	bne	t0, zero, beq_else.18292	
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 29
	fsub	f0, f0, f1	! block 29
	la	tmp, pi_half.2493	
	flw	f1, 0(tmp)	! block 29
	fless	t0, f0, f1	! block 29
	bne	t0, zero, beq_else.18294	
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 31
	fsub	f0, f1, f0	! block 31
	subi	sp, sp, 24	! block 31
	sw	ra, 0(sp)	! block 31
	jal	ra, cos_reduce_to_pi_quarter.2513	! block 31
	lw	ra, 0(sp)	! block 31
	addi	sp, sp, 24	! block 31
	fneg	f0, f0	! block 31
	jal	zero, beq_cont.18295	
beq_else.18294:
	subi	sp, sp, 24	! block 32
	sw	ra, 0(sp)	! block 32
	jal	ra, cos_reduce_to_pi_quarter.2513	! block 32
	lw	ra, 0(sp)	! block 32
	addi	sp, sp, 24	! block 32
beq_cont.18295:
	fneg	f0, f0	! block 33
	fsw	f0, -20(sp)	! block 33
	jal	zero, beq_cont.18293	
beq_else.18292:
	la	tmp, pi_half.2493	
	flw	f1, 0(tmp)	! block 30
	fless	t0, f0, f1	! block 30
	bne	t0, zero, beq_else.18296	
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 34
	fsub	f0, f1, f0	! block 34
	subi	sp, sp, 24	! block 34
	sw	ra, 0(sp)	! block 34
	jal	ra, cos_reduce_to_pi_quarter.2513	! block 34
	lw	ra, 0(sp)	! block 34
	addi	sp, sp, 24	! block 34
	fneg	f0, f0	! block 34
	fsw	f0, -20(sp)	! block 34
	jal	zero, beq_cont.18297	
beq_else.18296:
	subi	sp, sp, 24	! block 35
	sw	ra, 0(sp)	! block 35
	jal	ra, cos_reduce_to_pi_quarter.2513	! block 35
	lw	ra, 0(sp)	! block 35
	addi	sp, sp, 24	! block 35
	fsw	f0, -20(sp)	! block 35
beq_cont.18297:
beq_cont.18293:
	la	tmp, inv_two_pi.2496	
	flw	f1, 0(tmp)	! block 37
	flw	f0, -16(sp)	! block 37
	fmul	f0, f1, f0	! block 37
	floor	f1, f0	! block 37
	la	tmp, two_pi.2495	
	flw	f0, 0(tmp)	! block 37
	fmul	f1, f1, f0	! block 37
	flw	f0, -16(sp)	! block 37
	fsub	f0, f0, f1	! block 37
	la	tmp, l.12685	
	flw	f1, 0(tmp)	! block 37
	fless	t0, f1, f0	! block 37
	bne	t0, zero, beq_else.18298	
	la	tmp, two_pi.2495	
	flw	f1, 0(tmp)	! block 38
	fadd	f0, f0, f1	! block 38
	jal	zero, beq_cont.18299	
beq_else.18298:
beq_cont.18299:
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 40
	fless	t0, f0, f1	! block 40
	bne	t0, zero, beq_else.18300	
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 41
	fsub	f0, f0, f1	! block 41
	la	tmp, pi_half.2493	
	flw	f1, 0(tmp)	! block 41
	fless	t0, f0, f1	! block 41
	bne	t0, zero, beq_else.18302	
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 43
	fsub	f0, f1, f0	! block 43
	subi	sp, sp, 24	! block 43
	sw	ra, 0(sp)	! block 43
	jal	ra, sin_reduce_to_pi_quarter.2505	! block 43
	lw	ra, 0(sp)	! block 43
	addi	sp, sp, 24	! block 43
	jal	zero, beq_cont.18303	
beq_else.18302:
	subi	sp, sp, 24	! block 44
	sw	ra, 0(sp)	! block 44
	jal	ra, sin_reduce_to_pi_quarter.2505	! block 44
	lw	ra, 0(sp)	! block 44
	addi	sp, sp, 24	! block 44
beq_cont.18303:
	fneg	f0, f0	! block 45
	jal	zero, beq_cont.18301	
beq_else.18300:
	la	tmp, pi_half.2493	
	flw	f1, 0(tmp)	! block 42
	fless	t0, f0, f1	! block 42
	bne	t0, zero, beq_else.18304	
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 46
	fsub	f0, f1, f0	! block 46
	subi	sp, sp, 24	! block 46
	sw	ra, 0(sp)	! block 46
	jal	ra, sin_reduce_to_pi_quarter.2505	! block 46
	lw	ra, 0(sp)	! block 46
	addi	sp, sp, 24	! block 46
	jal	zero, beq_cont.18305	
beq_else.18304:
	subi	sp, sp, 24	! block 47
	sw	ra, 0(sp)	! block 47
	jal	ra, sin_reduce_to_pi_quarter.2505	! block 47
	lw	ra, 0(sp)	! block 47
	addi	sp, sp, 24	! block 47
beq_cont.18305:
beq_cont.18301:
	flw	f1, -8(sp)	! block 49
	fmul	f1, f1, f0	! block 49
	la	tmp, l.12794	
	flw	f2, 0(tmp)	! block 49
	fmul	f1, f1, f2	! block 49
	la	t0, screenz_dir.2486	
	fsw	f1, 0(t0)	! block 49
	la	tmp, l.12797	
	flw	f2, 0(tmp)	! block 49
	flw	f1, -12(sp)	! block 49
	fmul	f1, f2, f1	! block 49
	la	t0, screenz_dir.2486	
	fsw	f1, 4(t0)	! block 49
	flw	f2, -20(sp)	! block 49
	flw	f1, -8(sp)	! block 49
	fmul	f1, f1, f2	! block 49
	la	tmp, l.12794	
	flw	f2, 0(tmp)	! block 49
	fmul	f1, f1, f2	! block 49
	la	t0, screenz_dir.2486	
	fsw	f1, 8(t0)	! block 49
	la	t0, screenx_dir.2484	
	flw	f1, -20(sp)	! block 49
	fsw	f1, 0(t0)	! block 49
	la	tmp, l.12685	
	flw	f1, 0(tmp)	! block 49
	la	t0, screenx_dir.2484	
	fsw	f1, 4(t0)	! block 49
	fneg	f1, f0	! block 49
	la	t0, screenx_dir.2484	
	fsw	f1, 8(t0)	! block 49
	flw	f1, -12(sp)	! block 49
	fneg	f1, f1	! block 49
	fmul	f0, f1, f0	! block 49
	la	t0, screeny_dir.2485	
	fsw	f0, 0(t0)	! block 49
	flw	f0, -8(sp)	! block 49
	fneg	f0, f0	! block 49
	la	t0, screeny_dir.2485	
	fsw	f0, 4(t0)	! block 49
	flw	f0, -12(sp)	! block 49
	fneg	f1, f0	! block 49
	flw	f0, -20(sp)	! block 49
	fmul	f0, f1, f0	! block 49
	la	t0, screeny_dir.2485	
	fsw	f0, 8(t0)	! block 49
	la	t0, screen.2464	
	flw	f0, 0(t0)	! block 49
	la	t0, screenz_dir.2486	
	flw	f1, 0(t0)	! block 49
	fsub	f0, f0, f1	! block 49
	la	t0, viewpoint.2465	
	fsw	f0, 0(t0)	! block 49
	la	t0, screen.2464	
	flw	f0, 4(t0)	! block 49
	la	t0, screenz_dir.2486	
	flw	f1, 4(t0)	! block 49
	fsub	f0, f0, f1	! block 49
	la	t0, viewpoint.2465	
	fsw	f0, 4(t0)	! block 49
	la	t0, screen.2464	
	flw	f0, 8(t0)	! block 49
	la	t0, screenz_dir.2486	
	flw	f1, 8(t0)	! block 49
	fsub	f0, f0, f1	! block 49
	la	t0, viewpoint.2465	
	fsw	f0, 8(t0)	! block 49
	ret
read_light.2648:
	read_int	t0	! block 1
	read_float	f0	! block 1
	la	tmp, l.12725	
	flw	f1, 0(tmp)	! block 1
	fmul	f0, f0, f1	! block 1
	fsw	f0, -4(sp)	! block 1
	la	tmp, inv_two_pi.2496	
	flw	f1, 0(tmp)	! block 1
	flw	f0, -4(sp)	! block 1
	fmul	f0, f1, f0	! block 1
	floor	f1, f0	! block 1
	la	tmp, two_pi.2495	
	flw	f0, 0(tmp)	! block 1
	fmul	f1, f1, f0	! block 1
	flw	f0, -4(sp)	! block 1
	fsub	f0, f0, f1	! block 1
	la	tmp, l.12685	
	flw	f1, 0(tmp)	! block 1
	fless	t0, f1, f0	! block 1
	bne	t0, zero, beq_else.18306	
	la	tmp, two_pi.2495	
	flw	f1, 0(tmp)	! block 2
	fadd	f0, f0, f1	! block 2
	jal	zero, beq_cont.18307	
beq_else.18306:
beq_cont.18307:
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 4
	fless	t0, f0, f1	! block 4
	bne	t0, zero, beq_else.18308	
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 5
	fsub	f0, f0, f1	! block 5
	la	tmp, pi_half.2493	
	flw	f1, 0(tmp)	! block 5
	fless	t0, f0, f1	! block 5
	bne	t0, zero, beq_else.18310	
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 7
	fsub	f0, f1, f0	! block 7
	subi	sp, sp, 8	! block 7
	sw	ra, 0(sp)	! block 7
	jal	ra, sin_reduce_to_pi_quarter.2505	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 8	! block 7
	jal	zero, beq_cont.18311	
beq_else.18310:
	subi	sp, sp, 8	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, sin_reduce_to_pi_quarter.2505	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 8	! block 8
beq_cont.18311:
	fneg	f0, f0	! block 9
	jal	zero, beq_cont.18309	
beq_else.18308:
	la	tmp, pi_half.2493	
	flw	f1, 0(tmp)	! block 6
	fless	t0, f0, f1	! block 6
	bne	t0, zero, beq_else.18312	
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 10
	fsub	f0, f1, f0	! block 10
	subi	sp, sp, 8	! block 10
	sw	ra, 0(sp)	! block 10
	jal	ra, sin_reduce_to_pi_quarter.2505	! block 10
	lw	ra, 0(sp)	! block 10
	addi	sp, sp, 8	! block 10
	jal	zero, beq_cont.18313	
beq_else.18312:
	subi	sp, sp, 8	! block 11
	sw	ra, 0(sp)	! block 11
	jal	ra, sin_reduce_to_pi_quarter.2505	! block 11
	lw	ra, 0(sp)	! block 11
	addi	sp, sp, 8	! block 11
beq_cont.18313:
beq_cont.18309:
	fneg	f0, f0	! block 13
	la	t0, light.2466	
	fsw	f0, 4(t0)	! block 13
	read_float	f0	! block 13
	la	tmp, l.12725	
	flw	f1, 0(tmp)	! block 13
	fmul	f0, f0, f1	! block 13
	fsw	f0, -8(sp)	! block 13
	la	tmp, inv_two_pi.2496	
	flw	f1, 0(tmp)	! block 13
	flw	f0, -4(sp)	! block 13
	fmul	f0, f1, f0	! block 13
	floor	f1, f0	! block 13
	la	tmp, two_pi.2495	
	flw	f0, 0(tmp)	! block 13
	fmul	f1, f1, f0	! block 13
	flw	f0, -4(sp)	! block 13
	fsub	f0, f0, f1	! block 13
	la	tmp, l.12685	
	flw	f1, 0(tmp)	! block 13
	fless	t0, f1, f0	! block 13
	bne	t0, zero, beq_else.18314	
	la	tmp, two_pi.2495	
	flw	f1, 0(tmp)	! block 14
	fadd	f0, f0, f1	! block 14
	jal	zero, beq_cont.18315	
beq_else.18314:
beq_cont.18315:
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 16
	fless	t0, f0, f1	! block 16
	bne	t0, zero, beq_else.18316	
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 17
	fsub	f0, f0, f1	! block 17
	la	tmp, pi_half.2493	
	flw	f1, 0(tmp)	! block 17
	fless	t0, f0, f1	! block 17
	bne	t0, zero, beq_else.18318	
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 19
	fsub	f0, f1, f0	! block 19
	subi	sp, sp, 16	! block 19
	sw	ra, 0(sp)	! block 19
	jal	ra, cos_reduce_to_pi_quarter.2513	! block 19
	lw	ra, 0(sp)	! block 19
	addi	sp, sp, 16	! block 19
	fneg	f0, f0	! block 19
	jal	zero, beq_cont.18319	
beq_else.18318:
	subi	sp, sp, 16	! block 20
	sw	ra, 0(sp)	! block 20
	jal	ra, cos_reduce_to_pi_quarter.2513	! block 20
	lw	ra, 0(sp)	! block 20
	addi	sp, sp, 16	! block 20
beq_cont.18319:
	fneg	f0, f0	! block 21
	fsw	f0, -12(sp)	! block 21
	jal	zero, beq_cont.18317	
beq_else.18316:
	la	tmp, pi_half.2493	
	flw	f1, 0(tmp)	! block 18
	fless	t0, f0, f1	! block 18
	bne	t0, zero, beq_else.18320	
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 22
	fsub	f0, f1, f0	! block 22
	subi	sp, sp, 16	! block 22
	sw	ra, 0(sp)	! block 22
	jal	ra, cos_reduce_to_pi_quarter.2513	! block 22
	lw	ra, 0(sp)	! block 22
	addi	sp, sp, 16	! block 22
	fneg	f0, f0	! block 22
	fsw	f0, -12(sp)	! block 22
	jal	zero, beq_cont.18321	
beq_else.18320:
	subi	sp, sp, 16	! block 23
	sw	ra, 0(sp)	! block 23
	jal	ra, cos_reduce_to_pi_quarter.2513	! block 23
	lw	ra, 0(sp)	! block 23
	addi	sp, sp, 16	! block 23
	fsw	f0, -12(sp)	! block 23
beq_cont.18321:
beq_cont.18317:
	la	tmp, inv_two_pi.2496	
	flw	f1, 0(tmp)	! block 25
	flw	f0, -8(sp)	! block 25
	fmul	f0, f1, f0	! block 25
	floor	f1, f0	! block 25
	la	tmp, two_pi.2495	
	flw	f0, 0(tmp)	! block 25
	fmul	f1, f1, f0	! block 25
	flw	f0, -8(sp)	! block 25
	fsub	f0, f0, f1	! block 25
	la	tmp, l.12685	
	flw	f1, 0(tmp)	! block 25
	fless	t0, f1, f0	! block 25
	bne	t0, zero, beq_else.18322	
	la	tmp, two_pi.2495	
	flw	f1, 0(tmp)	! block 26
	fadd	f0, f0, f1	! block 26
	jal	zero, beq_cont.18323	
beq_else.18322:
beq_cont.18323:
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 28
	fless	t0, f0, f1	! block 28
	bne	t0, zero, beq_else.18324	
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 29
	fsub	f0, f0, f1	! block 29
	la	tmp, pi_half.2493	
	flw	f1, 0(tmp)	! block 29
	fless	t0, f0, f1	! block 29
	bne	t0, zero, beq_else.18326	
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 31
	fsub	f0, f1, f0	! block 31
	subi	sp, sp, 16	! block 31
	sw	ra, 0(sp)	! block 31
	jal	ra, sin_reduce_to_pi_quarter.2505	! block 31
	lw	ra, 0(sp)	! block 31
	addi	sp, sp, 16	! block 31
	jal	zero, beq_cont.18327	
beq_else.18326:
	subi	sp, sp, 16	! block 32
	sw	ra, 0(sp)	! block 32
	jal	ra, sin_reduce_to_pi_quarter.2505	! block 32
	lw	ra, 0(sp)	! block 32
	addi	sp, sp, 16	! block 32
beq_cont.18327:
	fneg	f0, f0	! block 33
	jal	zero, beq_cont.18325	
beq_else.18324:
	la	tmp, pi_half.2493	
	flw	f1, 0(tmp)	! block 30
	fless	t0, f0, f1	! block 30
	bne	t0, zero, beq_else.18328	
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 34
	fsub	f0, f1, f0	! block 34
	subi	sp, sp, 16	! block 34
	sw	ra, 0(sp)	! block 34
	jal	ra, sin_reduce_to_pi_quarter.2505	! block 34
	lw	ra, 0(sp)	! block 34
	addi	sp, sp, 16	! block 34
	jal	zero, beq_cont.18329	
beq_else.18328:
	subi	sp, sp, 16	! block 35
	sw	ra, 0(sp)	! block 35
	jal	ra, sin_reduce_to_pi_quarter.2505	! block 35
	lw	ra, 0(sp)	! block 35
	addi	sp, sp, 16	! block 35
beq_cont.18329:
beq_cont.18325:
	flw	f1, -12(sp)	! block 37
	fmul	f0, f1, f0	! block 37
	la	t0, light.2466	
	fsw	f0, 0(t0)	! block 37
	la	tmp, inv_two_pi.2496	
	flw	f1, 0(tmp)	! block 37
	flw	f0, -8(sp)	! block 37
	fmul	f0, f1, f0	! block 37
	floor	f1, f0	! block 37
	la	tmp, two_pi.2495	
	flw	f0, 0(tmp)	! block 37
	fmul	f1, f1, f0	! block 37
	flw	f0, -8(sp)	! block 37
	fsub	f0, f0, f1	! block 37
	la	tmp, l.12685	
	flw	f1, 0(tmp)	! block 37
	fless	t0, f1, f0	! block 37
	bne	t0, zero, beq_else.18330	
	la	tmp, two_pi.2495	
	flw	f1, 0(tmp)	! block 38
	fadd	f0, f0, f1	! block 38
	jal	zero, beq_cont.18331	
beq_else.18330:
beq_cont.18331:
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 40
	fless	t0, f0, f1	! block 40
	bne	t0, zero, beq_else.18332	
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 41
	fsub	f0, f0, f1	! block 41
	la	tmp, pi_half.2493	
	flw	f1, 0(tmp)	! block 41
	fless	t0, f0, f1	! block 41
	bne	t0, zero, beq_else.18334	
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 43
	fsub	f0, f1, f0	! block 43
	subi	sp, sp, 16	! block 43
	sw	ra, 0(sp)	! block 43
	jal	ra, cos_reduce_to_pi_quarter.2513	! block 43
	lw	ra, 0(sp)	! block 43
	addi	sp, sp, 16	! block 43
	fneg	f0, f0	! block 43
	jal	zero, beq_cont.18335	
beq_else.18334:
	subi	sp, sp, 16	! block 44
	sw	ra, 0(sp)	! block 44
	jal	ra, cos_reduce_to_pi_quarter.2513	! block 44
	lw	ra, 0(sp)	! block 44
	addi	sp, sp, 16	! block 44
beq_cont.18335:
	fneg	f0, f0	! block 45
	jal	zero, beq_cont.18333	
beq_else.18332:
	la	tmp, pi_half.2493	
	flw	f1, 0(tmp)	! block 42
	fless	t0, f0, f1	! block 42
	bne	t0, zero, beq_else.18336	
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 46
	fsub	f0, f1, f0	! block 46
	subi	sp, sp, 16	! block 46
	sw	ra, 0(sp)	! block 46
	jal	ra, cos_reduce_to_pi_quarter.2513	! block 46
	lw	ra, 0(sp)	! block 46
	addi	sp, sp, 16	! block 46
	fneg	f0, f0	! block 46
	jal	zero, beq_cont.18337	
beq_else.18336:
	subi	sp, sp, 16	! block 47
	sw	ra, 0(sp)	! block 47
	jal	ra, cos_reduce_to_pi_quarter.2513	! block 47
	lw	ra, 0(sp)	! block 47
	addi	sp, sp, 16	! block 47
beq_cont.18337:
beq_cont.18333:
	flw	f1, -12(sp)	! block 49
	fmul	f0, f1, f0	! block 49
	la	t0, light.2466	
	fsw	f0, 8(t0)	! block 49
	read_float	f0	! block 49
	la	t0, beam.2467	
	fsw	f0, 0(t0)	! block 49
	ret
rotate_quadratic_matrix.2650:
	sw	t0, -4(sp)	! block 1
	sw	t1, -8(sp)	! block 1
	lw	t0, -8(sp)	! block 1
	flw	f0, 0(t0)	! block 1
	la	tmp, inv_two_pi.2496	
	flw	f1, 0(tmp)	! block 1
	fmul	f1, f0, f1	! block 1
	floor	f2, f1	! block 1
	la	tmp, two_pi.2495	
	flw	f1, 0(tmp)	! block 1
	fmul	f1, f2, f1	! block 1
	fsub	f0, f0, f1	! block 1
	la	tmp, l.12685	
	flw	f1, 0(tmp)	! block 1
	fless	t0, f1, f0	! block 1
	bne	t0, zero, beq_else.18338	
	la	tmp, two_pi.2495	
	flw	f1, 0(tmp)	! block 2
	fadd	f0, f0, f1	! block 2
	jal	zero, beq_cont.18339	
beq_else.18338:
beq_cont.18339:
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 4
	fless	t0, f0, f1	! block 4
	bne	t0, zero, beq_else.18340	
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 5
	fsub	f0, f0, f1	! block 5
	la	tmp, pi_half.2493	
	flw	f1, 0(tmp)	! block 5
	fless	t0, f0, f1	! block 5
	bne	t0, zero, beq_else.18342	
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 7
	fsub	f0, f1, f0	! block 7
	subi	sp, sp, 16	! block 7
	sw	ra, 0(sp)	! block 7
	jal	ra, cos_reduce_to_pi_quarter.2513	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 16	! block 7
	fneg	f0, f0	! block 7
	jal	zero, beq_cont.18343	
beq_else.18342:
	subi	sp, sp, 16	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, cos_reduce_to_pi_quarter.2513	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 16	! block 8
beq_cont.18343:
	fneg	f0, f0	! block 9
	fsw	f0, -12(sp)	! block 9
	jal	zero, beq_cont.18341	
beq_else.18340:
	la	tmp, pi_half.2493	
	flw	f1, 0(tmp)	! block 6
	fless	t0, f0, f1	! block 6
	bne	t0, zero, beq_else.18344	
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 10
	fsub	f0, f1, f0	! block 10
	subi	sp, sp, 16	! block 10
	sw	ra, 0(sp)	! block 10
	jal	ra, cos_reduce_to_pi_quarter.2513	! block 10
	lw	ra, 0(sp)	! block 10
	addi	sp, sp, 16	! block 10
	fneg	f0, f0	! block 10
	fsw	f0, -12(sp)	! block 10
	jal	zero, beq_cont.18345	
beq_else.18344:
	subi	sp, sp, 16	! block 11
	sw	ra, 0(sp)	! block 11
	jal	ra, cos_reduce_to_pi_quarter.2513	! block 11
	lw	ra, 0(sp)	! block 11
	addi	sp, sp, 16	! block 11
	fsw	f0, -12(sp)	! block 11
beq_cont.18345:
beq_cont.18341:
	lw	t0, -8(sp)	! block 13
	flw	f0, 0(t0)	! block 13
	la	tmp, inv_two_pi.2496	
	flw	f1, 0(tmp)	! block 13
	fmul	f1, f0, f1	! block 13
	floor	f2, f1	! block 13
	la	tmp, two_pi.2495	
	flw	f1, 0(tmp)	! block 13
	fmul	f1, f2, f1	! block 13
	fsub	f0, f0, f1	! block 13
	la	tmp, l.12685	
	flw	f1, 0(tmp)	! block 13
	fless	t0, f1, f0	! block 13
	bne	t0, zero, beq_else.18346	
	la	tmp, two_pi.2495	
	flw	f1, 0(tmp)	! block 14
	fadd	f0, f0, f1	! block 14
	jal	zero, beq_cont.18347	
beq_else.18346:
beq_cont.18347:
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 16
	fless	t0, f0, f1	! block 16
	bne	t0, zero, beq_else.18348	
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 17
	fsub	f0, f0, f1	! block 17
	la	tmp, pi_half.2493	
	flw	f1, 0(tmp)	! block 17
	fless	t0, f0, f1	! block 17
	bne	t0, zero, beq_else.18350	
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 19
	fsub	f0, f1, f0	! block 19
	subi	sp, sp, 16	! block 19
	sw	ra, 0(sp)	! block 19
	jal	ra, sin_reduce_to_pi_quarter.2505	! block 19
	lw	ra, 0(sp)	! block 19
	addi	sp, sp, 16	! block 19
	jal	zero, beq_cont.18351	
beq_else.18350:
	subi	sp, sp, 16	! block 20
	sw	ra, 0(sp)	! block 20
	jal	ra, sin_reduce_to_pi_quarter.2505	! block 20
	lw	ra, 0(sp)	! block 20
	addi	sp, sp, 16	! block 20
beq_cont.18351:
	fneg	f0, f0	! block 21
	fsw	f0, -16(sp)	! block 21
	jal	zero, beq_cont.18349	
beq_else.18348:
	la	tmp, pi_half.2493	
	flw	f1, 0(tmp)	! block 18
	fless	t0, f0, f1	! block 18
	bne	t0, zero, beq_else.18352	
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 22
	fsub	f0, f1, f0	! block 22
	subi	sp, sp, 24	! block 22
	sw	ra, 0(sp)	! block 22
	jal	ra, sin_reduce_to_pi_quarter.2505	! block 22
	lw	ra, 0(sp)	! block 22
	addi	sp, sp, 24	! block 22
	fsw	f0, -16(sp)	! block 22
	jal	zero, beq_cont.18353	
beq_else.18352:
	subi	sp, sp, 24	! block 23
	sw	ra, 0(sp)	! block 23
	jal	ra, sin_reduce_to_pi_quarter.2505	! block 23
	lw	ra, 0(sp)	! block 23
	addi	sp, sp, 24	! block 23
	fsw	f0, -16(sp)	! block 23
beq_cont.18353:
beq_cont.18349:
	lw	t0, -8(sp)	! block 25
	flw	f0, 4(t0)	! block 25
	la	tmp, inv_two_pi.2496	
	flw	f1, 0(tmp)	! block 25
	fmul	f1, f0, f1	! block 25
	floor	f2, f1	! block 25
	la	tmp, two_pi.2495	
	flw	f1, 0(tmp)	! block 25
	fmul	f1, f2, f1	! block 25
	fsub	f0, f0, f1	! block 25
	la	tmp, l.12685	
	flw	f1, 0(tmp)	! block 25
	fless	t0, f1, f0	! block 25
	bne	t0, zero, beq_else.18354	
	la	tmp, two_pi.2495	
	flw	f1, 0(tmp)	! block 26
	fadd	f0, f0, f1	! block 26
	jal	zero, beq_cont.18355	
beq_else.18354:
beq_cont.18355:
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 28
	fless	t0, f0, f1	! block 28
	bne	t0, zero, beq_else.18356	
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 29
	fsub	f0, f0, f1	! block 29
	la	tmp, pi_half.2493	
	flw	f1, 0(tmp)	! block 29
	fless	t0, f0, f1	! block 29
	bne	t0, zero, beq_else.18358	
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 31
	fsub	f0, f1, f0	! block 31
	subi	sp, sp, 24	! block 31
	sw	ra, 0(sp)	! block 31
	jal	ra, cos_reduce_to_pi_quarter.2513	! block 31
	lw	ra, 0(sp)	! block 31
	addi	sp, sp, 24	! block 31
	fneg	f0, f0	! block 31
	jal	zero, beq_cont.18359	
beq_else.18358:
	subi	sp, sp, 24	! block 32
	sw	ra, 0(sp)	! block 32
	jal	ra, cos_reduce_to_pi_quarter.2513	! block 32
	lw	ra, 0(sp)	! block 32
	addi	sp, sp, 24	! block 32
beq_cont.18359:
	fneg	f0, f0	! block 33
	fsw	f0, -20(sp)	! block 33
	jal	zero, beq_cont.18357	
beq_else.18356:
	la	tmp, pi_half.2493	
	flw	f1, 0(tmp)	! block 30
	fless	t0, f0, f1	! block 30
	bne	t0, zero, beq_else.18360	
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 34
	fsub	f0, f1, f0	! block 34
	subi	sp, sp, 24	! block 34
	sw	ra, 0(sp)	! block 34
	jal	ra, cos_reduce_to_pi_quarter.2513	! block 34
	lw	ra, 0(sp)	! block 34
	addi	sp, sp, 24	! block 34
	fneg	f0, f0	! block 34
	fsw	f0, -20(sp)	! block 34
	jal	zero, beq_cont.18361	
beq_else.18360:
	subi	sp, sp, 24	! block 35
	sw	ra, 0(sp)	! block 35
	jal	ra, cos_reduce_to_pi_quarter.2513	! block 35
	lw	ra, 0(sp)	! block 35
	addi	sp, sp, 24	! block 35
	fsw	f0, -20(sp)	! block 35
beq_cont.18361:
beq_cont.18357:
	lw	t0, -8(sp)	! block 37
	flw	f0, 4(t0)	! block 37
	la	tmp, inv_two_pi.2496	
	flw	f1, 0(tmp)	! block 37
	fmul	f1, f0, f1	! block 37
	floor	f2, f1	! block 37
	la	tmp, two_pi.2495	
	flw	f1, 0(tmp)	! block 37
	fmul	f1, f2, f1	! block 37
	fsub	f0, f0, f1	! block 37
	la	tmp, l.12685	
	flw	f1, 0(tmp)	! block 37
	fless	t0, f1, f0	! block 37
	bne	t0, zero, beq_else.18362	
	la	tmp, two_pi.2495	
	flw	f1, 0(tmp)	! block 38
	fadd	f0, f0, f1	! block 38
	jal	zero, beq_cont.18363	
beq_else.18362:
beq_cont.18363:
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 40
	fless	t0, f0, f1	! block 40
	bne	t0, zero, beq_else.18364	
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 41
	fsub	f0, f0, f1	! block 41
	la	tmp, pi_half.2493	
	flw	f1, 0(tmp)	! block 41
	fless	t0, f0, f1	! block 41
	bne	t0, zero, beq_else.18366	
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 43
	fsub	f0, f1, f0	! block 43
	subi	sp, sp, 24	! block 43
	sw	ra, 0(sp)	! block 43
	jal	ra, sin_reduce_to_pi_quarter.2505	! block 43
	lw	ra, 0(sp)	! block 43
	addi	sp, sp, 24	! block 43
	jal	zero, beq_cont.18367	
beq_else.18366:
	subi	sp, sp, 24	! block 44
	sw	ra, 0(sp)	! block 44
	jal	ra, sin_reduce_to_pi_quarter.2505	! block 44
	lw	ra, 0(sp)	! block 44
	addi	sp, sp, 24	! block 44
beq_cont.18367:
	fneg	f0, f0	! block 45
	fsw	f0, -24(sp)	! block 45
	jal	zero, beq_cont.18365	
beq_else.18364:
	la	tmp, pi_half.2493	
	flw	f1, 0(tmp)	! block 42
	fless	t0, f0, f1	! block 42
	bne	t0, zero, beq_else.18368	
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 46
	fsub	f0, f1, f0	! block 46
	subi	sp, sp, 32	! block 46
	sw	ra, 0(sp)	! block 46
	jal	ra, sin_reduce_to_pi_quarter.2505	! block 46
	lw	ra, 0(sp)	! block 46
	addi	sp, sp, 32	! block 46
	fsw	f0, -24(sp)	! block 46
	jal	zero, beq_cont.18369	
beq_else.18368:
	subi	sp, sp, 32	! block 47
	sw	ra, 0(sp)	! block 47
	jal	ra, sin_reduce_to_pi_quarter.2505	! block 47
	lw	ra, 0(sp)	! block 47
	addi	sp, sp, 32	! block 47
	fsw	f0, -24(sp)	! block 47
beq_cont.18369:
beq_cont.18365:
	lw	t0, -8(sp)	! block 49
	flw	f0, 8(t0)	! block 49
	la	tmp, inv_two_pi.2496	
	flw	f1, 0(tmp)	! block 49
	fmul	f1, f0, f1	! block 49
	floor	f2, f1	! block 49
	la	tmp, two_pi.2495	
	flw	f1, 0(tmp)	! block 49
	fmul	f1, f2, f1	! block 49
	fsub	f0, f0, f1	! block 49
	la	tmp, l.12685	
	flw	f1, 0(tmp)	! block 49
	fless	t0, f1, f0	! block 49
	bne	t0, zero, beq_else.18370	
	la	tmp, two_pi.2495	
	flw	f1, 0(tmp)	! block 50
	fadd	f0, f0, f1	! block 50
	jal	zero, beq_cont.18371	
beq_else.18370:
beq_cont.18371:
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 52
	fless	t0, f0, f1	! block 52
	bne	t0, zero, beq_else.18372	
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 53
	fsub	f0, f0, f1	! block 53
	la	tmp, pi_half.2493	
	flw	f1, 0(tmp)	! block 53
	fless	t0, f0, f1	! block 53
	bne	t0, zero, beq_else.18374	
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 55
	fsub	f0, f1, f0	! block 55
	subi	sp, sp, 32	! block 55
	sw	ra, 0(sp)	! block 55
	jal	ra, cos_reduce_to_pi_quarter.2513	! block 55
	lw	ra, 0(sp)	! block 55
	addi	sp, sp, 32	! block 55
	fneg	f0, f0	! block 55
	jal	zero, beq_cont.18375	
beq_else.18374:
	subi	sp, sp, 32	! block 56
	sw	ra, 0(sp)	! block 56
	jal	ra, cos_reduce_to_pi_quarter.2513	! block 56
	lw	ra, 0(sp)	! block 56
	addi	sp, sp, 32	! block 56
beq_cont.18375:
	fneg	f0, f0	! block 57
	fsw	f0, -28(sp)	! block 57
	jal	zero, beq_cont.18373	
beq_else.18372:
	la	tmp, pi_half.2493	
	flw	f1, 0(tmp)	! block 54
	fless	t0, f0, f1	! block 54
	bne	t0, zero, beq_else.18376	
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 58
	fsub	f0, f1, f0	! block 58
	subi	sp, sp, 32	! block 58
	sw	ra, 0(sp)	! block 58
	jal	ra, cos_reduce_to_pi_quarter.2513	! block 58
	lw	ra, 0(sp)	! block 58
	addi	sp, sp, 32	! block 58
	fneg	f0, f0	! block 58
	fsw	f0, -28(sp)	! block 58
	jal	zero, beq_cont.18377	
beq_else.18376:
	subi	sp, sp, 32	! block 59
	sw	ra, 0(sp)	! block 59
	jal	ra, cos_reduce_to_pi_quarter.2513	! block 59
	lw	ra, 0(sp)	! block 59
	addi	sp, sp, 32	! block 59
	fsw	f0, -28(sp)	! block 59
beq_cont.18377:
beq_cont.18373:
	lw	t0, -8(sp)	! block 61
	flw	f0, 8(t0)	! block 61
	la	tmp, inv_two_pi.2496	
	flw	f1, 0(tmp)	! block 61
	fmul	f1, f0, f1	! block 61
	floor	f2, f1	! block 61
	la	tmp, two_pi.2495	
	flw	f1, 0(tmp)	! block 61
	fmul	f1, f2, f1	! block 61
	fsub	f0, f0, f1	! block 61
	la	tmp, l.12685	
	flw	f1, 0(tmp)	! block 61
	fless	t0, f1, f0	! block 61
	bne	t0, zero, beq_else.18378	
	la	tmp, two_pi.2495	
	flw	f1, 0(tmp)	! block 62
	fadd	f0, f0, f1	! block 62
	jal	zero, beq_cont.18379	
beq_else.18378:
beq_cont.18379:
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 64
	fless	t0, f0, f1	! block 64
	bne	t0, zero, beq_else.18380	
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 65
	fsub	f0, f0, f1	! block 65
	la	tmp, pi_half.2493	
	flw	f1, 0(tmp)	! block 65
	fless	t0, f0, f1	! block 65
	bne	t0, zero, beq_else.18382	
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 67
	fsub	f0, f1, f0	! block 67
	subi	sp, sp, 32	! block 67
	sw	ra, 0(sp)	! block 67
	jal	ra, sin_reduce_to_pi_quarter.2505	! block 67
	lw	ra, 0(sp)	! block 67
	addi	sp, sp, 32	! block 67
	jal	zero, beq_cont.18383	
beq_else.18382:
	subi	sp, sp, 32	! block 68
	sw	ra, 0(sp)	! block 68
	jal	ra, sin_reduce_to_pi_quarter.2505	! block 68
	lw	ra, 0(sp)	! block 68
	addi	sp, sp, 32	! block 68
beq_cont.18383:
	fneg	f0, f0	! block 69
	jal	zero, beq_cont.18381	
beq_else.18380:
	la	tmp, pi_half.2493	
	flw	f1, 0(tmp)	! block 66
	fless	t0, f0, f1	! block 66
	bne	t0, zero, beq_else.18384	
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 70
	fsub	f0, f1, f0	! block 70
	subi	sp, sp, 32	! block 70
	sw	ra, 0(sp)	! block 70
	jal	ra, sin_reduce_to_pi_quarter.2505	! block 70
	lw	ra, 0(sp)	! block 70
	addi	sp, sp, 32	! block 70
	jal	zero, beq_cont.18385	
beq_else.18384:
	subi	sp, sp, 32	! block 71
	sw	ra, 0(sp)	! block 71
	jal	ra, sin_reduce_to_pi_quarter.2505	! block 71
	lw	ra, 0(sp)	! block 71
	addi	sp, sp, 32	! block 71
beq_cont.18385:
beq_cont.18381:
	flw	f2, -28(sp)	! block 73
	flw	f1, -20(sp)	! block 73
	fmul	f3, f1, f2	! block 73
	flw	f2, -24(sp)	! block 73
	flw	f1, -16(sp)	! block 73
	fmul	f5, f1, f2	! block 73
	flw	f1, -28(sp)	! block 73
	fmul	f2, f5, f1	! block 73
	flw	f1, -12(sp)	! block 73
	fmul	f1, f1, f0	! block 73
	fsub	f4, f2, f1	! block 73
	flw	f2, -24(sp)	! block 73
	flw	f1, -12(sp)	! block 73
	fmul	f8, f1, f2	! block 73
	flw	f1, -28(sp)	! block 73
	fmul	f2, f8, f1	! block 73
	flw	f1, -16(sp)	! block 73
	fmul	f1, f1, f0	! block 73
	fadd	f6, f2, f1	! block 73
	flw	f1, -20(sp)	! block 73
	fmul	f7, f1, f0	! block 73
	fmul	f5, f5, f0	! block 73
	flw	f2, -28(sp)	! block 73
	flw	f1, -12(sp)	! block 73
	fmul	f1, f1, f2	! block 73
	fadd	f5, f5, f1	! block 73
	fmul	f2, f8, f0	! block 73
	flw	f1, -16(sp)	! block 73
	flw	f0, -28(sp)	! block 73
	fmul	f0, f0, f1	! block 73
	fsub	f8, f2, f0	! block 73
	flw	f0, -24(sp)	! block 73
	fneg	f9, f0	! block 73
	flw	f1, -16(sp)	! block 73
	flw	f0, -20(sp)	! block 73
	fmul	f11, f0, f1	! block 73
	flw	f1, -20(sp)	! block 73
	flw	f0, -12(sp)	! block 73
	fmul	f13, f0, f1	! block 73
	lw	t0, -4(sp)	! block 73
	flw	f2, 0(t0)	! block 73
	lw	t0, -4(sp)	! block 73
	flw	f10, 4(t0)	! block 73
	lw	t0, -4(sp)	! block 73
	flw	f12, 8(t0)	! block 73
	fsqr	f0, f3	! block 73
	fmul	f0, f0, f2	! block 73
	fsqr	f1, f7	! block 73
	fmul	f1, f1, f10	! block 73
	fadd	f0, f0, f1	! block 73
	fsqr	f1, f9	! block 73
	fmul	f1, f1, f12	! block 73
	fadd	f0, f0, f1	! block 73
	lw	t0, -4(sp)	! block 73
	fsw	f0, 0(t0)	! block 73
	fsqr	f0, f4	! block 73
	fmul	f0, f0, f2	! block 73
	fsqr	f1, f5	! block 73
	fmul	f1, f1, f10	! block 73
	fadd	f0, f0, f1	! block 73
	fsqr	f1, f11	! block 73
	fmul	f1, f1, f12	! block 73
	fadd	f0, f0, f1	! block 73
	lw	t0, -4(sp)	! block 73
	fsw	f0, 4(t0)	! block 73
	fsqr	f0, f6	! block 73
	fmul	f0, f0, f2	! block 73
	fsqr	f1, f8	! block 73
	fmul	f1, f1, f10	! block 73
	fadd	f0, f0, f1	! block 73
	fsqr	f1, f13	! block 73
	fmul	f1, f1, f12	! block 73
	fadd	f0, f0, f1	! block 73
	lw	t0, -4(sp)	! block 73
	fsw	f0, 8(t0)	! block 73
	la	tmp, l.13022	
	flw	f14, 0(tmp)	! block 73
	fmul	f0, f2, f4	! block 73
	fmul	f0, f0, f6	! block 73
	fmul	f1, f10, f5	! block 73
	fmul	f1, f1, f8	! block 73
	fadd	f0, f0, f1	! block 73
	fmul	f1, f12, f11	! block 73
	fmul	f1, f1, f13	! block 73
	fadd	f0, f0, f1	! block 73
	fmul	f0, f14, f0	! block 73
	lw	t0, -8(sp)	! block 73
	fsw	f0, 0(t0)	! block 73
	la	tmp, l.13022	
	flw	f14, 0(tmp)	! block 73
	fmul	f0, f2, f3	! block 73
	fmul	f0, f0, f6	! block 73
	fmul	f1, f10, f7	! block 73
	fmul	f1, f1, f8	! block 73
	fadd	f0, f0, f1	! block 73
	fmul	f1, f12, f9	! block 73
	fmul	f1, f1, f13	! block 73
	fadd	f0, f0, f1	! block 73
	fmul	f0, f14, f0	! block 73
	lw	t0, -8(sp)	! block 73
	fsw	f0, 4(t0)	! block 73
	la	tmp, l.13022	
	flw	f6, 0(tmp)	! block 73
	fmul	f0, f2, f3	! block 73
	fmul	f0, f0, f4	! block 73
	fmul	f1, f10, f7	! block 73
	fmul	f1, f1, f5	! block 73
	fadd	f0, f0, f1	! block 73
	fmul	f1, f12, f9	! block 73
	fmul	f1, f1, f11	! block 73
	fadd	f0, f0, f1	! block 73
	fmul	f0, f6, f0	! block 73
	lw	t0, -8(sp)	! block 73
	fsw	f0, 8(t0)	! block 73
	ret
read_nth_object.2653:
	sw	t0, -4(sp)	! block 1
	read_int	t0	! block 1
	sw	t0, -8(sp)	! block 1
	li	t1, -1	! block 1
	lw	t0, -8(sp)	! block 1
	bne	t0, t1, beq_else.18386	
	li	t0, 0	! block 2
	ret
beq_else.18386:
	read_int	t0	! block 3
	sw	t0, -12(sp)	! block 3
	read_int	t0	! block 3
	sw	t0, -16(sp)	! block 3
	read_int	t0	! block 3
	sw	t0, -20(sp)	! block 3
	li	t0, 3	! block 3
	la	tmp, l.12685	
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
	la	tmp, l.12685	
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
	la	tmp, l.12685	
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
	la	tmp, l.12685	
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
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 48	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 48	! block 3
	sw	t0, -44(sp)	! block 3
	lw	t0, -20(sp)	! block 3
	bne	t0, zero, beq_else.18387	
	jal	zero, beq_cont.18388	
beq_else.18387:
	read_float	f0	! block 5
	la	tmp, l.12725	
	flw	f1, 0(tmp)	! block 5
	fmul	f0, f0, f1	! block 5
	lw	t0, -44(sp)	! block 5
	fsw	f0, 0(t0)	! block 5
	read_float	f0	! block 5
	la	tmp, l.12725	
	flw	f1, 0(tmp)	! block 5
	fmul	f0, f0, f1	! block 5
	lw	t0, -44(sp)	! block 5
	fsw	f0, 4(t0)	! block 5
	read_float	f0	! block 5
	la	tmp, l.12725	
	flw	f1, 0(tmp)	! block 5
	fmul	f0, f0, f1	! block 5
	lw	t0, -44(sp)	! block 5
	fsw	f0, 8(t0)	! block 5
beq_cont.18388:
	li	t1, 2	! block 6
	lw	t0, -12(sp)	! block 6
	bne	t0, t1, beq_else.18389	
	li	t0, 1	! block 7
	sw	t0, -48(sp)	! block 7
	jal	zero, beq_cont.18390	
beq_else.18389:
	lw	t0, -32(sp)	! block 8
	sw	t0, -48(sp)	! block 8
beq_cont.18390:
	li	t0, 4	! block 9
	la	tmp, l.12685	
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
	la	t2, objects.2463	
	lw	t0, -4(sp)	! block 9
	slli	t0, t0, 2	! block 9
	add	t0, t2, t0	! block 9
	sw	t1, 0(t0)	! block 9
	li	t1, 3	! block 9
	lw	t0, -12(sp)	! block 9
	bne	t0, t1, beq_else.18391	
	lw	t0, -24(sp)	! block 10
	flw	f1, 0(t0)	! block 10
	fiszero	t0, f1	! block 10
	bne	t0, zero, beq_else.18393	
	fiszero	t0, f1	! block 12
	bne	t0, zero, beq_else.18395	
	fispos	t0, f1	! block 14
	bne	t0, zero, beq_else.18397	
	la	tmp, l.12710	
	flw	f0, 0(tmp)	! block 16
	jal	zero, beq_cont.18398	
beq_else.18397:
	la	tmp, l.12659	
	flw	f0, 0(tmp)	! block 17
beq_cont.18398:
	jal	zero, beq_cont.18396	
beq_else.18395:
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 15
beq_cont.18396:
	fsqr	f1, f1	! block 19
	finv	f1, f1	! block 19
	fmul	f0, f0, f1	! block 19
	jal	zero, beq_cont.18394	
beq_else.18393:
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 13
beq_cont.18394:
	lw	t0, -24(sp)	! block 20
	fsw	f0, 0(t0)	! block 20
	lw	t0, -24(sp)	! block 20
	flw	f1, 4(t0)	! block 20
	fiszero	t0, f1	! block 20
	bne	t0, zero, beq_else.18399	
	fiszero	t0, f1	! block 21
	bne	t0, zero, beq_else.18401	
	fispos	t0, f1	! block 23
	bne	t0, zero, beq_else.18403	
	la	tmp, l.12710	
	flw	f0, 0(tmp)	! block 25
	jal	zero, beq_cont.18404	
beq_else.18403:
	la	tmp, l.12659	
	flw	f0, 0(tmp)	! block 26
beq_cont.18404:
	jal	zero, beq_cont.18402	
beq_else.18401:
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 24
beq_cont.18402:
	fsqr	f1, f1	! block 28
	finv	f1, f1	! block 28
	fmul	f0, f0, f1	! block 28
	jal	zero, beq_cont.18400	
beq_else.18399:
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 22
beq_cont.18400:
	lw	t0, -24(sp)	! block 29
	fsw	f0, 4(t0)	! block 29
	lw	t0, -24(sp)	! block 29
	flw	f1, 8(t0)	! block 29
	fiszero	t0, f1	! block 29
	bne	t0, zero, beq_else.18405	
	fiszero	t0, f1	! block 30
	bne	t0, zero, beq_else.18407	
	fispos	t0, f1	! block 32
	bne	t0, zero, beq_else.18409	
	la	tmp, l.12710	
	flw	f0, 0(tmp)	! block 34
	jal	zero, beq_cont.18410	
beq_else.18409:
	la	tmp, l.12659	
	flw	f0, 0(tmp)	! block 35
beq_cont.18410:
	jal	zero, beq_cont.18408	
beq_else.18407:
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 33
beq_cont.18408:
	fsqr	f1, f1	! block 37
	finv	f1, f1	! block 37
	fmul	f0, f0, f1	! block 37
	jal	zero, beq_cont.18406	
beq_else.18405:
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 31
beq_cont.18406:
	lw	t0, -24(sp)	! block 38
	fsw	f0, 8(t0)	! block 38
	jal	zero, beq_cont.18392	
beq_else.18391:
	li	t1, 2	! block 11
	lw	t0, -12(sp)	! block 11
	bne	t0, t1, beq_else.18411	
	lw	t0, -32(sp)	! block 39
	xori	t1, t0, 1	! block 39
	lw	t0, -24(sp)	! block 39
	subi	sp, sp, 56	! block 39
	sw	ra, 0(sp)	! block 39
	jal	ra, vecunit_sgn.2548	! block 39
	lw	ra, 0(sp)	! block 39
	addi	sp, sp, 56	! block 39
	jal	zero, beq_cont.18412	
beq_else.18411:
beq_cont.18412:
beq_cont.18392:
	lw	t0, -20(sp)	! block 42
	bne	t0, zero, beq_else.18413	
	jal	zero, beq_cont.18414	
beq_else.18413:
	lw	t0, -24(sp)	! block 44
	lw	t1, -44(sp)	! block 44
	subi	sp, sp, 56	! block 44
	sw	ra, 0(sp)	! block 44
	jal	ra, rotate_quadratic_matrix.2650	! block 44
	lw	ra, 0(sp)	! block 44
	addi	sp, sp, 56	! block 44
beq_cont.18414:
	li	t0, 1	! block 45
	ret
read_net_item.2659:
	sw	t0, -4(sp)	! block 1
	read_int	t0	! block 1
	sw	t0, -8(sp)	! block 1
	li	t1, -1	! block 1
	lw	t0, -8(sp)	! block 1
	bne	t0, t1, beq_else.18415	
	lw	t0, -4(sp)	! block 2
	addi	t0, t0, 1	! block 2
	jal	zero, min_caml_create_array	! block 2
beq_else.18415:
	lw	t0, -4(sp)	! block 3
	addi	t0, t0, 1	! block 3
	sw	t0, -12(sp)	! block 3
	read_int	t0	! block 3
	sw	t0, -16(sp)	! block 3
	li	t1, -1	! block 3
	lw	t0, -16(sp)	! block 3
	bne	t0, t1, beq_else.18416	
	lw	t0, -12(sp)	! block 4
	addi	t0, t0, 1	! block 4
	subi	sp, sp, 24	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, min_caml_create_array	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 24	! block 4
	jal	zero, beq_cont.18417	
beq_else.18416:
	lw	t0, -12(sp)	! block 5
	addi	t0, t0, 1	! block 5
	sw	t0, -20(sp)	! block 5
	read_int	t0	! block 5
	sw	t0, -24(sp)	! block 5
	li	t1, -1	! block 5
	lw	t0, -24(sp)	! block 5
	bne	t0, t1, beq_else.18418	
	lw	t0, -20(sp)	! block 6
	addi	t0, t0, 1	! block 6
	subi	sp, sp, 32	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, min_caml_create_array	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 32	! block 6
	jal	zero, beq_cont.18419	
beq_else.18418:
	lw	t0, -20(sp)	! block 7
	addi	t0, t0, 1	! block 7
	sw	t0, -28(sp)	! block 7
	read_int	t0	! block 7
	sw	t0, -32(sp)	! block 7
	li	t1, -1	! block 7
	lw	t0, -32(sp)	! block 7
	bne	t0, t1, beq_else.18420	
	lw	t0, -28(sp)	! block 8
	addi	t0, t0, 1	! block 8
	subi	sp, sp, 40	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 40	! block 8
	jal	zero, beq_cont.18421	
beq_else.18420:
	lw	t0, -28(sp)	! block 9
	addi	t0, t0, 1	! block 9
	subi	sp, sp, 40	! block 9
	sw	ra, 0(sp)	! block 9
	jal	ra, read_net_item.2659	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 40	! block 9
	lw	t1, -28(sp)	! block 9
	slli	t1, t1, 2	! block 9
	add	t2, t0, t1	! block 9
	lw	t1, -32(sp)	! block 9
	sw	t1, 0(t2)	! block 9
beq_cont.18421:
	lw	t1, -20(sp)	! block 10
	slli	t1, t1, 2	! block 10
	add	t2, t0, t1	! block 10
	lw	t1, -24(sp)	! block 10
	sw	t1, 0(t2)	! block 10
beq_cont.18419:
	lw	t1, -12(sp)	! block 11
	slli	t1, t1, 2	! block 11
	add	t2, t0, t1	! block 11
	lw	t1, -16(sp)	! block 11
	sw	t1, 0(t2)	! block 11
beq_cont.18417:
	lw	t1, -4(sp)	! block 12
	slli	t1, t1, 2	! block 12
	add	t2, t0, t1	! block 12
	lw	t1, -8(sp)	! block 12
	sw	t1, 0(t2)	! block 12
	ret
read_or_network.2661:
	sw	t0, -4(sp)	! block 1
	read_int	t0	! block 1
	sw	t0, -8(sp)	! block 1
	li	t1, -1	! block 1
	lw	t0, -8(sp)	! block 1
	bne	t0, t1, beq_else.18422	
	li	t0, 1	! block 2
	subi	sp, sp, 16	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, min_caml_create_array	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 16	! block 2
	sw	t0, -12(sp)	! block 2
	jal	zero, beq_cont.18423	
beq_else.18422:
	read_int	t0	! block 3
	sw	t0, -16(sp)	! block 3
	li	t1, -1	! block 3
	lw	t0, -16(sp)	! block 3
	bne	t0, t1, beq_else.18424	
	li	t0, 2	! block 4
	subi	sp, sp, 24	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, min_caml_create_array	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 24	! block 4
	jal	zero, beq_cont.18425	
beq_else.18424:
	read_int	t0	! block 5
	sw	t0, -20(sp)	! block 5
	li	t1, -1	! block 5
	lw	t0, -20(sp)	! block 5
	bne	t0, t1, beq_else.18426	
	li	t0, 3	! block 6
	subi	sp, sp, 24	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, min_caml_create_array	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 24	! block 6
	jal	zero, beq_cont.18427	
beq_else.18426:
	li	t0, 3	! block 7
	subi	sp, sp, 24	! block 7
	sw	ra, 0(sp)	! block 7
	jal	ra, read_net_item.2659	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 24	! block 7
	lw	t1, -20(sp)	! block 7
	sw	t1, 8(t0)	! block 7
beq_cont.18427:
	lw	t1, -16(sp)	! block 8
	sw	t1, 4(t0)	! block 8
beq_cont.18425:
	lw	t1, -8(sp)	! block 9
	sw	t1, 0(t0)	! block 9
	sw	t0, -12(sp)	! block 9
beq_cont.18423:
	lw	t0, -12(sp)	! block 10
	lw	t0, 0(t0)	! block 10
	li	t1, -1	! block 10
	bne	t0, t1, beq_else.18428	
	lw	t0, -4(sp)	! block 11
	addi	t0, t0, 1	! block 11
	lw	t1, -12(sp)	! block 11
	jal	zero, min_caml_create_array	! block 11
beq_else.18428:
	lw	t0, -4(sp)	! block 12
	addi	t0, t0, 1	! block 12
	sw	t0, -24(sp)	! block 12
	read_int	t0	! block 12
	sw	t0, -28(sp)	! block 12
	li	t1, -1	! block 12
	lw	t0, -28(sp)	! block 12
	bne	t0, t1, beq_else.18429	
	li	t0, 1	! block 13
	subi	sp, sp, 32	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 32	! block 13
	sw	t0, -32(sp)	! block 13
	jal	zero, beq_cont.18430	
beq_else.18429:
	read_int	t0	! block 14
	sw	t0, -36(sp)	! block 14
	li	t1, -1	! block 14
	lw	t0, -36(sp)	! block 14
	bne	t0, t1, beq_else.18431	
	li	t0, 2	! block 15
	subi	sp, sp, 40	! block 15
	sw	ra, 0(sp)	! block 15
	jal	ra, min_caml_create_array	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 40	! block 15
	jal	zero, beq_cont.18432	
beq_else.18431:
	li	t0, 2	! block 16
	subi	sp, sp, 40	! block 16
	sw	ra, 0(sp)	! block 16
	jal	ra, read_net_item.2659	! block 16
	lw	ra, 0(sp)	! block 16
	addi	sp, sp, 40	! block 16
	lw	t1, -36(sp)	! block 16
	sw	t1, 4(t0)	! block 16
beq_cont.18432:
	lw	t1, -28(sp)	! block 17
	sw	t1, 0(t0)	! block 17
	sw	t0, -32(sp)	! block 17
beq_cont.18430:
	lw	t0, -32(sp)	! block 18
	lw	t0, 0(t0)	! block 18
	li	t1, -1	! block 18
	bne	t0, t1, beq_else.18433	
	lw	t0, -24(sp)	! block 19
	addi	t0, t0, 1	! block 19
	lw	t1, -32(sp)	! block 19
	subi	sp, sp, 40	! block 19
	sw	ra, 0(sp)	! block 19
	jal	ra, min_caml_create_array	! block 19
	lw	ra, 0(sp)	! block 19
	addi	sp, sp, 40	! block 19
	jal	zero, beq_cont.18434	
beq_else.18433:
	lw	t0, -24(sp)	! block 20
	addi	t0, t0, 1	! block 20
	subi	sp, sp, 40	! block 20
	sw	ra, 0(sp)	! block 20
	jal	ra, read_or_network.2661	! block 20
	lw	ra, 0(sp)	! block 20
	addi	sp, sp, 40	! block 20
	lw	t1, -24(sp)	! block 20
	slli	t1, t1, 2	! block 20
	add	t2, t0, t1	! block 20
	lw	t1, -32(sp)	! block 20
	sw	t1, 0(t2)	! block 20
beq_cont.18434:
	lw	t1, -4(sp)	! block 21
	slli	t1, t1, 2	! block 21
	add	t2, t0, t1	! block 21
	lw	t1, -12(sp)	! block 21
	sw	t1, 0(t2)	! block 21
	ret
solver_rect_surface.2667:
	mv	t5, s2	! block 1
	mv	t6, t0	! block 1
	mv	t0, t1	! block 1
	mv	s2, t3	! block 1
	sw	t4, -4(sp)	! block 1
	slli	t1, t2, 2	! block 1
	add	t1, t0, t1	! block 1
	flw	f3, 0(t1)	! block 1
	fiszero	t1, f3	! block 1
	bne	t1, zero, beq_else.18435	
	lw	t1, 16(t6)	! block 2
	lw	t4, 24(t6)	! block 2
	slli	t3, t2, 2	! block 2
	add	t3, t0, t3	! block 2
	flw	f3, 0(t3)	! block 2
	fisneg	t3, f3	! block 2
	xor	t4, t4, t3	! block 2
	slli	t3, t2, 2	! block 2
	add	t3, t1, t3	! block 2
	flw	f3, 0(t3)	! block 2
	bne	t4, zero, beq_else.18436	
	fneg	f3, f3	! block 4
	jal	zero, beq_cont.18437	
beq_else.18436:
beq_cont.18437:
	fsub	f0, f3, f0	! block 6
	slli	t2, t2, 2	! block 6
	add	t2, t0, t2	! block 6
	flw	f3, 0(t2)	! block 6
	finv	f3, f3	! block 6
	fmul	f3, f0, f3	! block 6
	slli	t2, s2, 2	! block 6
	add	t2, t0, t2	! block 6
	flw	f0, 0(t2)	! block 6
	fmul	f0, f0, f3	! block 6
	fadd	f0, f0, f1	! block 6
	fabs	f0, f0	! block 6
	slli	t2, s2, 2	! block 6
	add	t2, t1, t2	! block 6
	flw	f1, 0(t2)	! block 6
	fless	t2, f0, f1	! block 6
	bne	t2, zero, beq_else.18438	
	mv	s2, t5	! block 7
	li	t0, 0	! block 7
	ret
beq_else.18438:
	lw	t2, -4(sp)	! block 8
	slli	t2, t2, 2	! block 8
	add	t0, t0, t2	! block 8
	flw	f0, 0(t0)	! block 8
	fmul	f0, f0, f3	! block 8
	fadd	f0, f0, f2	! block 8
	fabs	f0, f0	! block 8
	lw	t0, -4(sp)	! block 8
	slli	t0, t0, 2	! block 8
	add	t0, t1, t0	! block 8
	flw	f1, 0(t0)	! block 8
	fless	t0, f0, f1	! block 8
	bne	t0, zero, beq_else.18439	
	mv	s2, t5	! block 9
	li	t0, 0	! block 9
	ret
beq_else.18439:
	la	t0, solver_dist.2470	
	fsw	f3, 0(t0)	! block 10
	mv	s2, t5	! block 10
	li	t0, 1	! block 10
	ret
beq_else.18435:
	mv	s2, t5	! block 3
	li	t0, 0	! block 3
	ret
solver_surface.2682:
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
	fadd	f4, f5, f3	! block 1
	fispos	t0, f4	! block 1
	bne	t0, zero, beq_else.18440	
	li	t0, 0	! block 2
	ret
beq_else.18440:
	flw	f3, 0(t2)	! block 3
	fmul	f3, f3, f0	! block 3
	flw	f0, 4(t2)	! block 3
	fmul	f0, f0, f1	! block 3
	fadd	f1, f3, f0	! block 3
	flw	f0, 8(t2)	! block 3
	fmul	f0, f0, f2	! block 3
	fadd	f0, f1, f0	! block 3
	fneg	f1, f0	! block 3
	finv	f0, f4	! block 3
	fmul	f0, f1, f0	! block 3
	la	t0, solver_dist.2470	
	fsw	f0, 0(t0)	! block 3
	li	t0, 1	! block 3
	ret
quadratic.2688:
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
	bne	t1, zero, beq_else.18441	
	fmv	f0, f3	! block 2
	ret
beq_else.18441:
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
bilinear.2693:
	fmul	f7, f0, f3	! block 1
	lw	t1, 16(t0)	! block 1
	flw	f6, 0(t1)	! block 1
	fmul	f8, f7, f6	! block 1
	fmul	f7, f1, f4	! block 1
	lw	t1, 16(t0)	! block 1
	flw	f6, 4(t1)	! block 1
	fmul	f6, f7, f6	! block 1
	fadd	f8, f8, f6	! block 1
	fmul	f7, f2, f5	! block 1
	lw	t1, 16(t0)	! block 1
	flw	f6, 8(t1)	! block 1
	fmul	f6, f7, f6	! block 1
	fadd	f6, f8, f6	! block 1
	lw	t1, 12(t0)	! block 1
	bne	t1, zero, beq_else.18442	
	fmv	f0, f6	! block 2
	ret
beq_else.18442:
	fmul	f8, f2, f4	! block 3
	fmul	f7, f1, f5	! block 3
	fadd	f8, f8, f7	! block 3
	lw	t1, 36(t0)	! block 3
	flw	f7, 0(t1)	! block 3
	fmul	f7, f8, f7	! block 3
	fmul	f5, f0, f5	! block 3
	fmul	f2, f2, f3	! block 3
	fadd	f5, f5, f2	! block 3
	lw	t1, 36(t0)	! block 3
	flw	f2, 4(t1)	! block 3
	fmul	f2, f5, f2	! block 3
	fadd	f5, f7, f2	! block 3
	fmul	f2, f0, f4	! block 3
	fmul	f0, f1, f3	! block 3
	fadd	f1, f2, f0	! block 3
	lw	t0, 36(t0)	! block 3
	flw	f0, 8(t0)	! block 3
	fmul	f0, f1, f0	! block 3
	fadd	f0, f5, f0	! block 3
	fhalf	f0, f0	! block 3
	fadd	f0, f6, f0	! block 3
	ret
solver_second.2701:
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
	jal	ra, quadratic.2688	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	fsw	f0, -24(sp)	! block 1
	flw	f0, -24(sp)	! block 1
	fiszero	t0, f0	! block 1
	bne	t0, zero, beq_else.18443	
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
	jal	ra, bilinear.2693	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 32	! block 2
	fsw	f0, -28(sp)	! block 2
	lw	t0, -4(sp)	! block 2
	flw	f0, -12(sp)	! block 2
	flw	f1, -16(sp)	! block 2
	flw	f2, -20(sp)	! block 2
	subi	sp, sp, 32	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, quadratic.2688	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 32	! block 2
	lw	t0, -4(sp)	! block 2
	lw	t1, 4(t0)	! block 2
	li	t0, 3	! block 2
	bne	t1, t0, beq_else.18444	
	la	tmp, l.12659	
	flw	f1, 0(tmp)	! block 4
	fsub	f0, f0, f1	! block 4
	jal	zero, beq_cont.18445	
beq_else.18444:
beq_cont.18445:
	flw	f1, -28(sp)	! block 6
	fsqr	f2, f1	! block 6
	flw	f1, -24(sp)	! block 6
	fmul	f0, f1, f0	! block 6
	fsub	f0, f2, f0	! block 6
	fispos	t0, f0	! block 6
	bne	t0, zero, beq_else.18446	
	li	t0, 0	! block 7
	ret
beq_else.18446:
	fsqrt	f0, f0	! block 8
	lw	t0, -4(sp)	! block 8
	lw	t0, 24(t0)	! block 8
	bne	t0, zero, beq_else.18447	
	fneg	f0, f0	! block 9
	jal	zero, beq_cont.18448	
beq_else.18447:
beq_cont.18448:
	flw	f1, -28(sp)	! block 11
	fsub	f1, f0, f1	! block 11
	flw	f0, -24(sp)	! block 11
	finv	f0, f0	! block 11
	fmul	f0, f1, f0	! block 11
	la	t0, solver_dist.2470	
	fsw	f0, 0(t0)	! block 11
	li	t0, 1	! block 11
	ret
beq_else.18443:
	li	t0, 0	! block 3
	ret
solver_rect_fast.2711:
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
	bne	t3, zero, beq_else.18449	
	li	t3, 0	! block 2
	jal	zero, beq_cont.18450	
beq_else.18449:
	flw	f3, 8(t1)	! block 3
	fmul	f3, f3, f5	! block 3
	fadd	f3, f3, f2	! block 3
	fabs	f4, f3	! block 3
	lw	t3, 16(t0)	! block 3
	flw	f3, 8(t3)	! block 3
	fless	t3, f4, f3	! block 3
	bne	t3, zero, beq_else.18451	
	li	t3, 0	! block 4
	jal	zero, beq_cont.18452	
beq_else.18451:
	flw	f3, 4(t2)	! block 5
	fiszero	t3, f3	! block 5
	xori	t3, t3, 1	! block 5
beq_cont.18452:
beq_cont.18450:
	bne	t3, zero, beq_else.18453	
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
	bne	t3, zero, beq_else.18454	
	li	t3, 0	! block 10
	jal	zero, beq_cont.18455	
beq_else.18454:
	flw	f3, 8(t1)	! block 11
	fmul	f3, f3, f5	! block 11
	fadd	f3, f3, f2	! block 11
	fabs	f4, f3	! block 11
	lw	t3, 16(t0)	! block 11
	flw	f3, 8(t3)	! block 11
	fless	t3, f4, f3	! block 11
	bne	t3, zero, beq_else.18456	
	li	t3, 0	! block 12
	jal	zero, beq_cont.18457	
beq_else.18456:
	flw	f3, 12(t2)	! block 13
	fiszero	t3, f3	! block 13
	xori	t3, t3, 1	! block 13
beq_cont.18457:
beq_cont.18455:
	bne	t3, zero, beq_else.18458	
	flw	f3, 16(t2)	! block 16
	fsub	f3, f3, f2	! block 16
	flw	f2, 20(t2)	! block 16
	fmul	f3, f3, f2	! block 16
	flw	f2, 0(t1)	! block 16
	fmul	f2, f2, f3	! block 16
	fadd	f0, f2, f0	! block 16
	fabs	f2, f0	! block 16
	lw	t3, 16(t0)	! block 16
	flw	f0, 0(t3)	! block 16
	fless	t3, f2, f0	! block 16
	bne	t3, zero, beq_else.18459	
	li	t0, 0	! block 18
	jal	zero, beq_cont.18460	
beq_else.18459:
	flw	f0, 4(t1)	! block 19
	fmul	f0, f0, f3	! block 19
	fadd	f0, f0, f1	! block 19
	fabs	f1, f0	! block 19
	lw	t0, 16(t0)	! block 19
	flw	f0, 4(t0)	! block 19
	fless	t0, f1, f0	! block 19
	bne	t0, zero, beq_else.18461	
	li	t0, 0	! block 20
	jal	zero, beq_cont.18462	
beq_else.18461:
	flw	f0, 20(t2)	! block 21
	fiszero	t0, f0	! block 21
	xori	t0, t0, 1	! block 21
beq_cont.18462:
beq_cont.18460:
	bne	t0, zero, beq_else.18463	
	li	t0, 0	! block 24
	ret
beq_else.18463:
	la	t0, solver_dist.2470	
	fsw	f3, 0(t0)	! block 25
	li	t0, 3	! block 25
	ret
beq_else.18458:
	la	t0, solver_dist.2470	
	fsw	f5, 0(t0)	! block 17
	li	t0, 2	! block 17
	ret
beq_else.18453:
	la	t0, solver_dist.2470	
	fsw	f5, 0(t0)	! block 9
	li	t0, 1	! block 9
	ret
solver_second_fast.2724:
	sw	t0, -4(sp)	! block 1
	sw	t1, -8(sp)	! block 1
	lw	t0, -8(sp)	! block 1
	flw	f3, 0(t0)	! block 1
	fsw	f3, -12(sp)	! block 1
	flw	f3, -12(sp)	! block 1
	fiszero	t0, f3	! block 1
	bne	t0, zero, beq_else.18464	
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
	jal	ra, quadratic.2688	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 24	! block 2
	lw	t0, -4(sp)	! block 2
	lw	t1, 4(t0)	! block 2
	li	t0, 3	! block 2
	bne	t1, t0, beq_else.18465	
	la	tmp, l.12659	
	flw	f1, 0(tmp)	! block 4
	fsub	f0, f0, f1	! block 4
	jal	zero, beq_cont.18466	
beq_else.18465:
beq_cont.18466:
	flw	f1, -16(sp)	! block 6
	fsqr	f2, f1	! block 6
	flw	f1, -12(sp)	! block 6
	fmul	f0, f1, f0	! block 6
	fsub	f0, f2, f0	! block 6
	fispos	t0, f0	! block 6
	bne	t0, zero, beq_else.18467	
	li	t0, 0	! block 7
	ret
beq_else.18467:
	lw	t0, -4(sp)	! block 8
	lw	t0, 24(t0)	! block 8
	bne	t0, zero, beq_else.18468	
	fsqrt	f1, f0	! block 9
	flw	f0, -16(sp)	! block 9
	fsub	f0, f0, f1	! block 9
	lw	t0, -8(sp)	! block 9
	flw	f1, 16(t0)	! block 9
	fmul	f0, f0, f1	! block 9
	la	t0, solver_dist.2470	
	fsw	f0, 0(t0)	! block 9
	jal	zero, beq_cont.18469	
beq_else.18468:
	fsqrt	f1, f0	! block 10
	flw	f0, -16(sp)	! block 10
	fadd	f0, f1, f0	! block 10
	lw	t0, -8(sp)	! block 10
	flw	f1, 16(t0)	! block 10
	fmul	f0, f0, f1	! block 10
	la	t0, solver_dist.2470	
	fsw	f0, 0(t0)	! block 10
beq_cont.18469:
	li	t0, 1	! block 11
	ret
beq_else.18464:
	li	t0, 0	! block 3
	ret
solver_second_fast2.2741:
	mv	t3, t0	! block 1
	flw	f4, 0(t1)	! block 1
	fiszero	t0, f4	! block 1
	bne	t0, zero, beq_else.18470	
	flw	f3, 4(t1)	! block 2
	fmul	f3, f3, f0	! block 2
	flw	f0, 8(t1)	! block 2
	fmul	f0, f0, f1	! block 2
	fadd	f1, f3, f0	! block 2
	flw	f0, 12(t1)	! block 2
	fmul	f0, f0, f2	! block 2
	fadd	f2, f1, f0	! block 2
	flw	f0, 12(t2)	! block 2
	fsqr	f1, f2	! block 2
	fmul	f0, f4, f0	! block 2
	fsub	f0, f1, f0	! block 2
	fispos	t0, f0	! block 2
	bne	t0, zero, beq_else.18471	
	li	t0, 0	! block 4
	ret
beq_else.18471:
	lw	t0, 24(t3)	! block 5
	bne	t0, zero, beq_else.18472	
	fsqrt	f0, f0	! block 6
	fsub	f1, f2, f0	! block 6
	flw	f0, 16(t1)	! block 6
	fmul	f0, f1, f0	! block 6
	la	t0, solver_dist.2470	
	fsw	f0, 0(t0)	! block 6
	jal	zero, beq_cont.18473	
beq_else.18472:
	fsqrt	f0, f0	! block 7
	fadd	f1, f0, f2	! block 7
	flw	f0, 16(t1)	! block 7
	fmul	f0, f1, f0	! block 7
	la	t0, solver_dist.2470	
	fsw	f0, 0(t0)	! block 7
beq_cont.18473:
	li	t0, 1	! block 8
	ret
beq_else.18470:
	li	t0, 0	! block 3
	ret
setup_rect_table.2751:
	sw	t0, -4(sp)	! block 1
	sw	t1, -8(sp)	! block 1
	li	t0, 6	! block 1
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	lw	t1, -4(sp)	! block 1
	flw	f0, 0(t1)	! block 1
	fiszero	t1, f0	! block 1
	bne	t1, zero, beq_else.18474	
	lw	t1, -8(sp)	! block 2
	lw	t2, 24(t1)	! block 2
	lw	t1, -4(sp)	! block 2
	flw	f0, 0(t1)	! block 2
	fisneg	t1, f0	! block 2
	xor	t2, t2, t1	! block 2
	lw	t1, -8(sp)	! block 2
	lw	t1, 16(t1)	! block 2
	flw	f0, 0(t1)	! block 2
	bne	t2, zero, beq_else.18476	
	fneg	f0, f0	! block 4
	jal	zero, beq_cont.18477	
beq_else.18476:
beq_cont.18477:
	fsw	f0, 0(t0)	! block 6
	la	tmp, l.12659	
	flw	f0, 0(tmp)	! block 6
	lw	t1, -4(sp)	! block 6
	flw	f1, 0(t1)	! block 6
	finv	f1, f1	! block 6
	fmul	f0, f0, f1	! block 6
	fsw	f0, 4(t0)	! block 6
	jal	zero, beq_cont.18475	
beq_else.18474:
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 3
	fsw	f0, 4(t0)	! block 3
beq_cont.18475:
	lw	t1, -4(sp)	! block 7
	flw	f0, 4(t1)	! block 7
	fiszero	t1, f0	! block 7
	bne	t1, zero, beq_else.18478	
	lw	t1, -8(sp)	! block 8
	lw	t2, 24(t1)	! block 8
	lw	t1, -4(sp)	! block 8
	flw	f0, 4(t1)	! block 8
	fisneg	t1, f0	! block 8
	xor	t2, t2, t1	! block 8
	lw	t1, -8(sp)	! block 8
	lw	t1, 16(t1)	! block 8
	flw	f0, 4(t1)	! block 8
	bne	t2, zero, beq_else.18480	
	fneg	f0, f0	! block 10
	jal	zero, beq_cont.18481	
beq_else.18480:
beq_cont.18481:
	fsw	f0, 8(t0)	! block 12
	la	tmp, l.12659	
	flw	f0, 0(tmp)	! block 12
	lw	t1, -4(sp)	! block 12
	flw	f1, 4(t1)	! block 12
	finv	f1, f1	! block 12
	fmul	f0, f0, f1	! block 12
	fsw	f0, 12(t0)	! block 12
	jal	zero, beq_cont.18479	
beq_else.18478:
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 9
	fsw	f0, 12(t0)	! block 9
beq_cont.18479:
	lw	t1, -4(sp)	! block 13
	flw	f0, 8(t1)	! block 13
	fiszero	t1, f0	! block 13
	bne	t1, zero, beq_else.18482	
	lw	t1, -8(sp)	! block 14
	lw	t2, 24(t1)	! block 14
	lw	t1, -4(sp)	! block 14
	flw	f0, 8(t1)	! block 14
	fisneg	t1, f0	! block 14
	xor	t2, t2, t1	! block 14
	lw	t1, -8(sp)	! block 14
	lw	t1, 16(t1)	! block 14
	flw	f0, 8(t1)	! block 14
	bne	t2, zero, beq_else.18484	
	fneg	f0, f0	! block 16
	jal	zero, beq_cont.18485	
beq_else.18484:
beq_cont.18485:
	fsw	f0, 16(t0)	! block 18
	la	tmp, l.12659	
	flw	f0, 0(tmp)	! block 18
	lw	t1, -4(sp)	! block 18
	flw	f1, 8(t1)	! block 18
	finv	f1, f1	! block 18
	fmul	f0, f0, f1	! block 18
	fsw	f0, 20(t0)	! block 18
	jal	zero, beq_cont.18483	
beq_else.18482:
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 15
	fsw	f0, 20(t0)	! block 15
beq_cont.18483:
	ret
setup_surface_table.2754:
	sw	t0, -4(sp)	! block 1
	sw	t1, -8(sp)	! block 1
	li	t0, 4	! block 1
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	lw	t1, -4(sp)	! block 1
	flw	f0, 0(t1)	! block 1
	lw	t1, -8(sp)	! block 1
	lw	t1, 16(t1)	! block 1
	flw	f1, 0(t1)	! block 1
	fmul	f0, f0, f1	! block 1
	lw	t1, -4(sp)	! block 1
	flw	f1, 4(t1)	! block 1
	lw	t1, -8(sp)	! block 1
	lw	t1, 16(t1)	! block 1
	flw	f2, 4(t1)	! block 1
	fmul	f1, f1, f2	! block 1
	fadd	f0, f0, f1	! block 1
	lw	t1, -4(sp)	! block 1
	flw	f1, 8(t1)	! block 1
	lw	t1, -8(sp)	! block 1
	lw	t1, 16(t1)	! block 1
	flw	f2, 8(t1)	! block 1
	fmul	f1, f1, f2	! block 1
	fadd	f1, f0, f1	! block 1
	fispos	t1, f1	! block 1
	bne	t1, zero, beq_else.18486	
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 2
	fsw	f0, 0(t0)	! block 2
	jal	zero, beq_cont.18487	
beq_else.18486:
	la	tmp, l.12710	
	flw	f0, 0(tmp)	! block 3
	finv	f2, f1	! block 3
	fmul	f0, f0, f2	! block 3
	fsw	f0, 0(t0)	! block 3
	lw	t1, -8(sp)	! block 3
	lw	t1, 16(t1)	! block 3
	flw	f0, 0(t1)	! block 3
	finv	f2, f1	! block 3
	fmul	f0, f0, f2	! block 3
	fneg	f0, f0	! block 3
	fsw	f0, 4(t0)	! block 3
	lw	t1, -8(sp)	! block 3
	lw	t1, 16(t1)	! block 3
	flw	f0, 4(t1)	! block 3
	finv	f2, f1	! block 3
	fmul	f0, f0, f2	! block 3
	fneg	f0, f0	! block 3
	fsw	f0, 8(t0)	! block 3
	lw	t1, -8(sp)	! block 3
	lw	t1, 16(t1)	! block 3
	flw	f0, 8(t1)	! block 3
	finv	f1, f1	! block 3
	fmul	f0, f0, f1	! block 3
	fneg	f0, f0	! block 3
	fsw	f0, 12(t0)	! block 3
beq_cont.18487:
	ret
setup_second_table.2757:
	sw	t0, -4(sp)	! block 1
	sw	t1, -8(sp)	! block 1
	li	t0, 5	! block 1
	la	tmp, l.12685	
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
	jal	ra, quadratic.2688	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	lw	t0, -4(sp)	! block 1
	flw	f1, 0(t0)	! block 1
	lw	t0, -8(sp)	! block 1
	lw	t0, 16(t0)	! block 1
	flw	f2, 0(t0)	! block 1
	fmul	f1, f1, f2	! block 1
	fneg	f4, f1	! block 1
	lw	t0, -4(sp)	! block 1
	flw	f1, 4(t0)	! block 1
	lw	t0, -8(sp)	! block 1
	lw	t0, 16(t0)	! block 1
	flw	f2, 4(t0)	! block 1
	fmul	f1, f1, f2	! block 1
	fneg	f5, f1	! block 1
	lw	t0, -4(sp)	! block 1
	flw	f1, 8(t0)	! block 1
	lw	t0, -8(sp)	! block 1
	lw	t0, 16(t0)	! block 1
	flw	f2, 8(t0)	! block 1
	fmul	f1, f1, f2	! block 1
	fneg	f6, f1	! block 1
	lw	t0, -12(sp)	! block 1
	fsw	f0, 0(t0)	! block 1
	lw	t0, -8(sp)	! block 1
	lw	t0, 12(t0)	! block 1
	bne	t0, zero, beq_else.18488	
	lw	t0, -12(sp)	! block 2
	fsw	f4, 4(t0)	! block 2
	lw	t0, -12(sp)	! block 2
	fsw	f5, 8(t0)	! block 2
	lw	t0, -12(sp)	! block 2
	fsw	f6, 12(t0)	! block 2
	jal	zero, beq_cont.18489	
beq_else.18488:
	lw	t0, -4(sp)	! block 3
	flw	f1, 8(t0)	! block 3
	lw	t0, -8(sp)	! block 3
	lw	t0, 36(t0)	! block 3
	flw	f2, 4(t0)	! block 3
	fmul	f1, f1, f2	! block 3
	lw	t0, -4(sp)	! block 3
	flw	f2, 4(t0)	! block 3
	lw	t0, -8(sp)	! block 3
	lw	t0, 36(t0)	! block 3
	flw	f3, 8(t0)	! block 3
	fmul	f2, f2, f3	! block 3
	fadd	f1, f1, f2	! block 3
	fhalf	f1, f1	! block 3
	fsub	f1, f4, f1	! block 3
	lw	t0, -12(sp)	! block 3
	fsw	f1, 4(t0)	! block 3
	lw	t0, -4(sp)	! block 3
	flw	f1, 8(t0)	! block 3
	lw	t0, -8(sp)	! block 3
	lw	t0, 36(t0)	! block 3
	flw	f2, 0(t0)	! block 3
	fmul	f1, f1, f2	! block 3
	lw	t0, -4(sp)	! block 3
	flw	f2, 0(t0)	! block 3
	lw	t0, -8(sp)	! block 3
	lw	t0, 36(t0)	! block 3
	flw	f3, 8(t0)	! block 3
	fmul	f2, f2, f3	! block 3
	fadd	f1, f1, f2	! block 3
	fhalf	f1, f1	! block 3
	fsub	f1, f5, f1	! block 3
	lw	t0, -12(sp)	! block 3
	fsw	f1, 8(t0)	! block 3
	lw	t0, -4(sp)	! block 3
	flw	f1, 4(t0)	! block 3
	lw	t0, -8(sp)	! block 3
	lw	t0, 36(t0)	! block 3
	flw	f2, 0(t0)	! block 3
	fmul	f1, f1, f2	! block 3
	lw	t0, -4(sp)	! block 3
	flw	f2, 0(t0)	! block 3
	lw	t0, -8(sp)	! block 3
	lw	t0, 36(t0)	! block 3
	flw	f3, 4(t0)	! block 3
	fmul	f2, f2, f3	! block 3
	fadd	f1, f1, f2	! block 3
	fhalf	f1, f1	! block 3
	fsub	f1, f6, f1	! block 3
	lw	t0, -12(sp)	! block 3
	fsw	f1, 12(t0)	! block 3
beq_cont.18489:
	fiszero	t0, f0	! block 4
	bne	t0, zero, beq_else.18490	
	la	tmp, l.12659	
	flw	f1, 0(tmp)	! block 5
	finv	f0, f0	! block 5
	fmul	f0, f1, f0	! block 5
	lw	t0, -12(sp)	! block 5
	fsw	f0, 16(t0)	! block 5
	jal	zero, beq_cont.18491	
beq_else.18490:
beq_cont.18491:
	lw	t0, -12(sp)	! block 7
	ret
setup_startp_constants.2765:
	sw	t0, -4(sp)	! block 1
	sw	t1, -8(sp)	! block 1
loop.13311:
	lw	t0, -8(sp)	! block 2
	blt	t0, zero, bge_else.18492	
	la	t1, objects.2463	
	lw	t0, -8(sp)	! block 3
	slli	t0, t0, 2	! block 3
	add	t0, t1, t0	! block 3
	lw	t0, 0(t0)	! block 3
	lw	t1, 40(t0)	! block 3
	sw	t1, -12(sp)	! block 3
	lw	t1, 4(t0)	! block 3
	sw	t1, -16(sp)	! block 3
	lw	t1, -4(sp)	! block 3
	flw	f0, 0(t1)	! block 3
	lw	t1, 20(t0)	! block 3
	flw	f1, 0(t1)	! block 3
	fsub	f0, f0, f1	! block 3
	lw	t1, -12(sp)	! block 3
	fsw	f0, 0(t1)	! block 3
	lw	t1, -4(sp)	! block 3
	flw	f0, 4(t1)	! block 3
	lw	t1, 20(t0)	! block 3
	flw	f1, 4(t1)	! block 3
	fsub	f0, f0, f1	! block 3
	lw	t1, -12(sp)	! block 3
	fsw	f0, 4(t1)	! block 3
	lw	t1, -4(sp)	! block 3
	flw	f0, 8(t1)	! block 3
	lw	t1, 20(t0)	! block 3
	flw	f1, 8(t1)	! block 3
	fsub	f0, f0, f1	! block 3
	lw	t1, -12(sp)	! block 3
	fsw	f0, 8(t1)	! block 3
	li	t2, 2	! block 3
	lw	t1, -16(sp)	! block 3
	bne	t1, t2, beq_else.18493	
	lw	t1, 16(t0)	! block 5
	lw	t0, -12(sp)	! block 5
	flw	f0, 0(t0)	! block 5
	lw	t0, -12(sp)	! block 5
	flw	f1, 4(t0)	! block 5
	lw	t0, -12(sp)	! block 5
	flw	f2, 8(t0)	! block 5
	flw	f3, 0(t1)	! block 5
	fmul	f0, f0, f3	! block 5
	flw	f3, 4(t1)	! block 5
	fmul	f1, f1, f3	! block 5
	fadd	f0, f0, f1	! block 5
	flw	f1, 8(t1)	! block 5
	fmul	f1, f2, f1	! block 5
	fadd	f0, f0, f1	! block 5
	lw	t0, -12(sp)	! block 5
	fsw	f0, 12(t0)	! block 5
	jal	zero, beq_cont.18494	
beq_else.18493:
	lw	t1, -16(sp)	! block 6
	blt	t2, t1, bge_else.18495	
	jal	zero, bge_cont.18496	
bge_else.18495:
	lw	t1, -12(sp)	! block 8
	flw	f0, 0(t1)	! block 8
	lw	t1, -12(sp)	! block 8
	flw	f1, 4(t1)	! block 8
	lw	t1, -12(sp)	! block 8
	flw	f2, 8(t1)	! block 8
	subi	sp, sp, 24	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, quadratic.2688	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 24	! block 8
	li	t0, 3	! block 8
	lw	t1, -16(sp)	! block 8
	bne	t1, t0, beq_else.18497	
	la	tmp, l.12659	
	flw	f1, 0(tmp)	! block 9
	fsub	f0, f0, f1	! block 9
	jal	zero, beq_cont.18498	
beq_else.18497:
beq_cont.18498:
	lw	t0, -12(sp)	! block 11
	fsw	f0, 12(t0)	! block 11
bge_cont.18496:
beq_cont.18494:
	lw	t0, -8(sp)	! block 13
	subi	t0, t0, 1	! block 13
	lw	t1, -4(sp)	! block 13
	sw	t1, -4(sp)	! block 13
	sw	t0, -8(sp)	! block 13
	beq zero, zero, 	loop.13311
bge_else.18492:
	ret
is_outside.2785:
	sw	t0, -4(sp)	! block 1
	lw	t0, -4(sp)	! block 1
	lw	t0, 20(t0)	! block 1
	flw	f3, 0(t0)	! block 1
	fsub	f0, f0, f3	! block 1
	lw	t0, -4(sp)	! block 1
	lw	t0, 20(t0)	! block 1
	li	t1, 1	! block 1
	flw	f3, 4(t0)	! block 1
	fsub	f1, f1, f3	! block 1
	lw	t0, -4(sp)	! block 1
	lw	t0, 20(t0)	! block 1
	li	t2, 2	! block 1
	flw	f3, 8(t0)	! block 1
	fsub	f2, f2, f3	! block 1
	lw	t0, -4(sp)	! block 1
	lw	t0, 4(t0)	! block 1
	bne	t0, t1, beq_else.18499	
	fabs	f0, f0	! block 2
	lw	t0, -4(sp)	! block 2
	lw	t0, 16(t0)	! block 2
	flw	f3, 0(t0)	! block 2
	fless	t0, f0, f3	! block 2
	bne	t0, zero, beq_else.18500	
	li	t0, 0	! block 4
	jal	zero, beq_cont.18501	
beq_else.18500:
	fabs	f0, f1	! block 5
	lw	t0, -4(sp)	! block 5
	lw	t0, 16(t0)	! block 5
	flw	f1, 4(t0)	! block 5
	fless	t0, f0, f1	! block 5
	bne	t0, zero, beq_else.18502	
	li	t0, 0	! block 6
	jal	zero, beq_cont.18503	
beq_else.18502:
	fabs	f0, f2	! block 7
	lw	t0, -4(sp)	! block 7
	lw	t0, 16(t0)	! block 7
	flw	f1, 8(t0)	! block 7
	fless	t0, f0, f1	! block 7
beq_cont.18503:
beq_cont.18501:
	bne	t0, zero, beq_else.18504	
	lw	t0, -4(sp)	! block 10
	lw	t0, 24(t0)	! block 10
	xori	t0, t0, 1	! block 10
	ret
beq_else.18504:
	lw	t0, -4(sp)	! block 11
	lw	t0, 24(t0)	! block 11
	ret
beq_else.18499:
	bne	t0, t2, beq_else.18505	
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
beq_else.18505:
	lw	t0, -4(sp)	! block 13
	subi	sp, sp, 8	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, quadratic.2688	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 8	! block 13
	lw	t0, -4(sp)	! block 13
	lw	t1, 4(t0)	! block 13
	li	t0, 3	! block 13
	bne	t1, t0, beq_else.18506	
	la	tmp, l.12659	
	flw	f1, 0(tmp)	! block 14
	fsub	f0, f0, f1	! block 14
	jal	zero, beq_cont.18507	
beq_else.18506:
beq_cont.18507:
	lw	t0, -4(sp)	! block 16
	lw	t1, 24(t0)	! block 16
	fisneg	t0, f0	! block 16
	xor	t0, t1, t0	! block 16
	xori	t0, t0, 1	! block 16
	ret
shadow_check_and_group.2796:
	sw	t0, -4(sp)	! block 1
	sw	t1, -8(sp)	! block 1
loop.13353:
	lw	t0, -4(sp)	! block 2
	slli	t1, t0, 2	! block 2
	lw	t0, -8(sp)	! block 2
	add	t0, t0, t1	! block 2
	lw	t0, 0(t0)	! block 2
	sw	t0, -12(sp)	! block 2
	li	t0, -1	! block 2
	lw	t1, -12(sp)	! block 2
	bne	t1, t0, beq_else.18508	
	li	t0, 0	! block 3
	ret
beq_else.18508:
	la	t1, objects.2463	
	lw	t0, -12(sp)	! block 4
	slli	t0, t0, 2	! block 4
	add	t0, t1, t0	! block 4
	lw	t0, 0(t0)	! block 4
	la	t1, intersection_point.2473	
	flw	f0, 0(t1)	! block 4
	lw	t1, 20(t0)	! block 4
	flw	f1, 0(t1)	! block 4
	fsub	f0, f0, f1	! block 4
	li	t4, 1	! block 4
	la	t1, intersection_point.2473	
	flw	f1, 4(t1)	! block 4
	lw	t1, 20(t0)	! block 4
	flw	f2, 4(t1)	! block 4
	fsub	f1, f1, f2	! block 4
	li	t3, 2	! block 4
	la	t1, intersection_point.2473	
	flw	f2, 8(t1)	! block 4
	lw	t1, 20(t0)	! block 4
	flw	f3, 8(t1)	! block 4
	fsub	f2, f2, f3	! block 4
	la	t1, light_dirvec.2489	
	lw	t2, 4(t1)	! block 4
	lw	t1, -12(sp)	! block 4
	slli	t1, t1, 2	! block 4
	add	t1, t2, t1	! block 4
	lw	t2, 0(t1)	! block 4
	lw	t1, 4(t0)	! block 4
	bne	t1, t4, beq_else.18509	
	la	t1, light_dirvec.2489	
	lw	t1, 0(t1)	! block 5
	subi	sp, sp, 16	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, solver_rect_fast.2711	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 16	! block 5
	jal	zero, beq_cont.18510	
beq_else.18509:
	bne	t1, t3, beq_else.18511	
	flw	f3, 0(t2)	! block 7
	fisneg	t0, f3	! block 7
	bne	t0, zero, beq_else.18513	
	li	t0, 0	! block 9
	jal	zero, beq_cont.18514	
beq_else.18513:
	flw	f3, 4(t2)	! block 10
	fmul	f0, f3, f0	! block 10
	flw	f3, 8(t2)	! block 10
	fmul	f1, f3, f1	! block 10
	fadd	f0, f0, f1	! block 10
	flw	f1, 12(t2)	! block 10
	fmul	f1, f1, f2	! block 10
	fadd	f0, f0, f1	! block 10
	la	t0, solver_dist.2470	
	fsw	f0, 0(t0)	! block 10
	li	t0, 1	! block 10
beq_cont.18514:
	jal	zero, beq_cont.18512	
beq_else.18511:
	mv	t1, t2	! block 8
	subi	sp, sp, 16	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, solver_second_fast.2724	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 16	! block 8
beq_cont.18512:
beq_cont.18510:
	la	t1, solver_dist.2470	
	flw	f1, 0(t1)	! block 13
	bne	t0, zero, beq_else.18515	
	li	t0, 0	! block 14
	jal	zero, beq_cont.18516	
beq_else.18515:
	la	tmp, l.13388	
	flw	f0, 0(tmp)	! block 15
	fless	t0, f1, f0	! block 15
beq_cont.18516:
	bne	t0, zero, beq_else.18517	
	la	t1, objects.2463	
	lw	t0, -12(sp)	! block 17
	slli	t0, t0, 2	! block 17
	add	t0, t1, t0	! block 17
	lw	t0, 0(t0)	! block 17
	lw	t0, 24(t0)	! block 17
	bne	t0, zero, beq_else.18518	
	li	t0, 0	! block 19
	ret
beq_else.18518:
	lw	t0, -4(sp)	! block 20
	addi	t0, t0, 1	! block 20
	lw	t1, -8(sp)	! block 20
	sw	t0, -4(sp)	! block 20
	sw	t1, -8(sp)	! block 20
	beq zero, zero, 	loop.13353
beq_else.18517:
	la	tmp, l.13389	
	flw	f0, 0(tmp)	! block 18
	fadd	f4, f0, f1	! block 18
	la	t0, light.2466	
	flw	f0, 0(t0)	! block 18
	fmul	f0, f0, f4	! block 18
	la	t0, intersection_point.2473	
	flw	f1, 0(t0)	! block 18
	fadd	f2, f0, f1	! block 18
	la	t0, light.2466	
	flw	f0, 4(t0)	! block 18
	fmul	f0, f0, f4	! block 18
	la	t0, intersection_point.2473	
	flw	f1, 4(t0)	! block 18
	fadd	f3, f0, f1	! block 18
	la	t0, light.2466	
	flw	f0, 8(t0)	! block 18
	fmul	f0, f0, f4	! block 18
	la	t0, intersection_point.2473	
	flw	f1, 8(t0)	! block 18
	fadd	f0, f0, f1	! block 18
	li	t0, 0	! block 18
	sw	t0, -16(sp)	! block 18
	lw	t0, -8(sp)	! block 18
	sw	t0, -20(sp)	! block 18
	fsw	f2, -24(sp)	! block 18
	fsw	f3, -28(sp)	! block 18
	fsw	f0, -32(sp)	! block 18
loop.13402:
	lw	t0, -16(sp)	! block 21
	slli	t1, t0, 2	! block 21
	lw	t0, -20(sp)	! block 21
	add	t0, t0, t1	! block 21
	lw	t1, 0(t0)	! block 21
	li	t0, -1	! block 21
	bne	t1, t0, beq_else.18519	
	li	t0, 1	! block 22
	jal	zero, beq_cont.18520	
beq_else.18519:
	la	t0, objects.2463	
	slli	t1, t1, 2	! block 23
	add	t0, t0, t1	! block 23
	lw	t0, 0(t0)	! block 23
	flw	f0, -24(sp)	! block 23
	flw	f1, -28(sp)	! block 23
	flw	f2, -32(sp)	! block 23
	subi	sp, sp, 40	! block 23
	sw	ra, 0(sp)	! block 23
	jal	ra, is_outside.2785	! block 23
	lw	ra, 0(sp)	! block 23
	addi	sp, sp, 40	! block 23
	bne	t0, zero, beq_else.18521	
	lw	t0, -16(sp)	! block 24
	addi	t0, t0, 1	! block 24
	lw	t1, -20(sp)	! block 24
	flw	f0, -24(sp)	! block 24
	flw	f1, -28(sp)	! block 24
	flw	f2, -32(sp)	! block 24
	sw	t0, -16(sp)	! block 24
	sw	t1, -20(sp)	! block 24
	fsw	f0, -24(sp)	! block 24
	fsw	f1, -28(sp)	! block 24
	fsw	f2, -32(sp)	! block 24
	beq zero, zero, 	loop.13402
	jal	zero, beq_cont.18522	
beq_else.18521:
	li	t0, 0	! block 25
beq_cont.18522:
beq_cont.18520:
	bne	t0, zero, beq_else.18523	
	lw	t0, -4(sp)	! block 29
	addi	t0, t0, 1	! block 29
	lw	t1, -8(sp)	! block 29
	sw	t0, -4(sp)	! block 29
	sw	t1, -8(sp)	! block 29
	beq zero, zero, 	loop.13353
beq_else.18523:
	li	t0, 1	! block 30
	ret
shadow_check_one_or_matrix.2802:
	sw	t0, -4(sp)	! block 1
	sw	t1, -8(sp)	! block 1
loop.13421:
	lw	t0, -4(sp)	! block 2
	slli	t1, t0, 2	! block 2
	lw	t0, -8(sp)	! block 2
	add	t0, t0, t1	! block 2
	lw	t0, 0(t0)	! block 2
	sw	t0, -12(sp)	! block 2
	lw	t0, -12(sp)	! block 2
	lw	t2, 0(t0)	! block 2
	li	t0, -1	! block 2
	bne	t2, t0, beq_else.18524	
	li	t0, 0	! block 3
	ret
beq_else.18524:
	li	t0, 99	! block 4
	bne	t2, t0, beq_else.18525	
	li	t0, 1	! block 5
	jal	zero, beq_cont.18526	
beq_else.18525:
	la	t0, objects.2463	
	slli	t1, t2, 2	! block 6
	add	t0, t0, t1	! block 6
	lw	t0, 0(t0)	! block 6
	la	t1, intersection_point.2473	
	flw	f0, 0(t1)	! block 6
	lw	t1, 20(t0)	! block 6
	flw	f1, 0(t1)	! block 6
	fsub	f0, f0, f1	! block 6
	li	t4, 1	! block 6
	la	t1, intersection_point.2473	
	flw	f1, 4(t1)	! block 6
	lw	t1, 20(t0)	! block 6
	flw	f2, 4(t1)	! block 6
	fsub	f1, f1, f2	! block 6
	li	t3, 2	! block 6
	la	t1, intersection_point.2473	
	flw	f2, 8(t1)	! block 6
	lw	t1, 20(t0)	! block 6
	flw	f3, 8(t1)	! block 6
	fsub	f2, f2, f3	! block 6
	la	t1, light_dirvec.2489	
	lw	t1, 4(t1)	! block 6
	slli	t2, t2, 2	! block 6
	add	t1, t1, t2	! block 6
	lw	t2, 0(t1)	! block 6
	lw	t1, 4(t0)	! block 6
	bne	t1, t4, beq_else.18527	
	la	t1, light_dirvec.2489	
	lw	t1, 0(t1)	! block 7
	subi	sp, sp, 16	! block 7
	sw	ra, 0(sp)	! block 7
	jal	ra, solver_rect_fast.2711	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 16	! block 7
	jal	zero, beq_cont.18528	
beq_else.18527:
	bne	t1, t3, beq_else.18529	
	flw	f3, 0(t2)	! block 9
	fisneg	t0, f3	! block 9
	bne	t0, zero, beq_else.18531	
	li	t0, 0	! block 11
	jal	zero, beq_cont.18532	
beq_else.18531:
	flw	f3, 4(t2)	! block 12
	fmul	f0, f3, f0	! block 12
	flw	f3, 8(t2)	! block 12
	fmul	f1, f3, f1	! block 12
	fadd	f0, f0, f1	! block 12
	flw	f1, 12(t2)	! block 12
	fmul	f1, f1, f2	! block 12
	fadd	f0, f0, f1	! block 12
	la	t0, solver_dist.2470	
	fsw	f0, 0(t0)	! block 12
	li	t0, 1	! block 12
beq_cont.18532:
	jal	zero, beq_cont.18530	
beq_else.18529:
	mv	t1, t2	! block 10
	subi	sp, sp, 16	! block 10
	sw	ra, 0(sp)	! block 10
	jal	ra, solver_second_fast.2724	! block 10
	lw	ra, 0(sp)	! block 10
	addi	sp, sp, 16	! block 10
beq_cont.18530:
beq_cont.18528:
	bne	t0, zero, beq_else.18533	
	li	t0, 0	! block 16
	jal	zero, beq_cont.18534	
beq_else.18533:
	la	t0, solver_dist.2470	
	flw	f0, 0(t0)	! block 17
	la	tmp, l.13457	
	flw	f1, 0(tmp)	! block 17
	fless	t0, f0, f1	! block 17
	li	t1, 0	! block 17
	sw	t1, -16(sp)	! block 17
	bne	t0, zero, beq_else.18535	
	li	t0, 0	! block 18
	jal	zero, beq_cont.18536	
beq_else.18535:
	li	t0, 1	! block 19
	sw	t0, -20(sp)	! block 19
	lw	t0, -12(sp)	! block 19
	sw	t0, -24(sp)	! block 19
loop.13458:
	lw	t0, -20(sp)	! block 20
	slli	t1, t0, 2	! block 20
	lw	t0, -24(sp)	! block 20
	add	t0, t0, t1	! block 20
	lw	t1, 0(t0)	! block 20
	li	t0, -1	! block 20
	bne	t1, t0, beq_else.18537	
	li	t0, 0	! block 21
	jal	zero, beq_cont.18538	
beq_else.18537:
	la	t0, and_net.2468	
	slli	t1, t1, 2	! block 22
	add	t0, t0, t1	! block 22
	lw	t1, 0(t0)	! block 22
	lw	t0, -16(sp)	! block 22
	subi	sp, sp, 32	! block 22
	sw	ra, 0(sp)	! block 22
	jal	ra, shadow_check_and_group.2796	! block 22
	lw	ra, 0(sp)	! block 22
	addi	sp, sp, 32	! block 22
	bne	t0, zero, beq_else.18539	
	lw	t0, -20(sp)	! block 23
	addi	t0, t0, 1	! block 23
	lw	t1, -24(sp)	! block 23
	sw	t0, -20(sp)	! block 23
	sw	t1, -24(sp)	! block 23
	beq zero, zero, 	loop.13458
	jal	zero, beq_cont.18540	
beq_else.18539:
	li	t0, 1	! block 24
beq_cont.18540:
beq_cont.18538:
	bne	t0, zero, beq_else.18541	
	li	t0, 0	! block 28
	jal	zero, beq_cont.18542	
beq_else.18541:
	li	t0, 1	! block 29
beq_cont.18542:
beq_cont.18536:
beq_cont.18534:
beq_cont.18526:
	li	t1, 0	! block 33
	sw	t1, -28(sp)	! block 33
	bne	t0, zero, beq_else.18543	
	lw	t0, -4(sp)	! block 34
	addi	t0, t0, 1	! block 34
	lw	t1, -8(sp)	! block 34
	sw	t0, -4(sp)	! block 34
	sw	t1, -8(sp)	! block 34
	beq zero, zero, 	loop.13421
beq_else.18543:
	li	t0, 1	! block 35
	sw	t0, -32(sp)	! block 35
	lw	t0, -12(sp)	! block 35
	sw	t0, -36(sp)	! block 35
loop.13466:
	lw	t0, -32(sp)	! block 36
	slli	t1, t0, 2	! block 36
	lw	t0, -36(sp)	! block 36
	add	t0, t0, t1	! block 36
	lw	t1, 0(t0)	! block 36
	li	t0, -1	! block 36
	bne	t1, t0, beq_else.18544	
	li	t0, 0	! block 37
	jal	zero, beq_cont.18545	
beq_else.18544:
	la	t0, and_net.2468	
	slli	t1, t1, 2	! block 38
	add	t0, t0, t1	! block 38
	lw	t1, 0(t0)	! block 38
	lw	t0, -28(sp)	! block 38
	subi	sp, sp, 40	! block 38
	sw	ra, 0(sp)	! block 38
	jal	ra, shadow_check_and_group.2796	! block 38
	lw	ra, 0(sp)	! block 38
	addi	sp, sp, 40	! block 38
	bne	t0, zero, beq_else.18546	
	lw	t0, -32(sp)	! block 39
	addi	t0, t0, 1	! block 39
	lw	t1, -36(sp)	! block 39
	sw	t0, -32(sp)	! block 39
	sw	t1, -36(sp)	! block 39
	beq zero, zero, 	loop.13466
	jal	zero, beq_cont.18547	
beq_else.18546:
	li	t0, 1	! block 40
beq_cont.18547:
beq_cont.18545:
	bne	t0, zero, beq_else.18548	
	lw	t0, -4(sp)	! block 44
	addi	t0, t0, 1	! block 44
	lw	t1, -8(sp)	! block 44
	sw	t0, -4(sp)	! block 44
	sw	t1, -8(sp)	! block 44
	beq zero, zero, 	loop.13421
beq_else.18548:
	li	t0, 1	! block 45
	ret
solve_each_element.2805:
	sw	t0, -4(sp)	! block 1
	sw	t1, -8(sp)	! block 1
	sw	t2, -12(sp)	! block 1
loop.13478:
	lw	t0, -4(sp)	! block 2
	slli	t1, t0, 2	! block 2
	lw	t0, -8(sp)	! block 2
	add	t0, t0, t1	! block 2
	lw	t0, 0(t0)	! block 2
	sw	t0, -16(sp)	! block 2
	li	t0, -1	! block 2
	lw	t1, -16(sp)	! block 2
	bne	t1, t0, beq_else.18549	
	ret
beq_else.18549:
	la	t1, objects.2463	
	lw	t0, -16(sp)	! block 4
	slli	t0, t0, 2	! block 4
	add	t0, t1, t0	! block 4
	lw	t0, 0(t0)	! block 4
	sw	t0, -20(sp)	! block 4
	li	t2, 0	! block 4
	la	t0, startp.2482	
	flw	f0, 0(t0)	! block 4
	lw	t0, -20(sp)	! block 4
	lw	t0, 20(t0)	! block 4
	flw	f1, 0(t0)	! block 4
	fsub	f0, f0, f1	! block 4
	fsw	f0, -24(sp)	! block 4
	li	t3, 1	! block 4
	la	t0, startp.2482	
	flw	f0, 4(t0)	! block 4
	lw	t0, -20(sp)	! block 4
	lw	t0, 20(t0)	! block 4
	flw	f1, 4(t0)	! block 4
	fsub	f0, f0, f1	! block 4
	fsw	f0, -28(sp)	! block 4
	li	t4, 2	! block 4
	la	t0, startp.2482	
	flw	f0, 8(t0)	! block 4
	lw	t0, -20(sp)	! block 4
	lw	t0, 20(t0)	! block 4
	flw	f1, 8(t0)	! block 4
	fsub	f0, f0, f1	! block 4
	fsw	f0, -32(sp)	! block 4
	lw	t0, -20(sp)	! block 4
	lw	t0, 4(t0)	! block 4
	bne	t0, t3, beq_else.18550	
	lw	t0, -20(sp)	! block 5
	lw	t1, -12(sp)	! block 5
	flw	f0, -24(sp)	! block 5
	flw	f1, -28(sp)	! block 5
	flw	f2, -32(sp)	! block 5
	subi	sp, sp, 40	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, solver_rect_surface.2667	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 40	! block 5
	li	t4, 0	! block 5
	bne	t0, zero, beq_else.18552	
	li	t2, 1	! block 7
	li	t3, 2	! block 7
	lw	t0, -20(sp)	! block 7
	lw	t1, -12(sp)	! block 7
	flw	f0, -28(sp)	! block 7
	flw	f1, -32(sp)	! block 7
	flw	f2, -24(sp)	! block 7
	subi	sp, sp, 40	! block 7
	sw	ra, 0(sp)	! block 7
	jal	ra, solver_rect_surface.2667	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 40	! block 7
	li	t3, 0	! block 7
	bne	t0, zero, beq_else.18554	
	li	t2, 2	! block 9
	li	t4, 1	! block 9
	lw	t0, -20(sp)	! block 9
	lw	t1, -12(sp)	! block 9
	flw	f0, -32(sp)	! block 9
	flw	f1, -24(sp)	! block 9
	flw	f2, -28(sp)	! block 9
	subi	sp, sp, 40	! block 9
	sw	ra, 0(sp)	! block 9
	jal	ra, solver_rect_surface.2667	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 40	! block 9
	bne	t0, zero, beq_else.18556	
	li	t0, 0	! block 11
	sw	t0, -36(sp)	! block 11
	jal	zero, beq_cont.18557	
beq_else.18556:
	li	t0, 3	! block 12
	sw	t0, -36(sp)	! block 12
beq_cont.18557:
	jal	zero, beq_cont.18555	
beq_else.18554:
	li	t0, 2	! block 10
	sw	t0, -36(sp)	! block 10
beq_cont.18555:
	jal	zero, beq_cont.18553	
beq_else.18552:
	li	t0, 1	! block 8
	sw	t0, -36(sp)	! block 8
beq_cont.18553:
	jal	zero, beq_cont.18551	
beq_else.18550:
	bne	t0, t4, beq_else.18558	
	lw	t0, -20(sp)	! block 16
	lw	t1, -12(sp)	! block 16
	flw	f0, -24(sp)	! block 16
	flw	f1, -28(sp)	! block 16
	flw	f2, -32(sp)	! block 16
	subi	sp, sp, 40	! block 16
	sw	ra, 0(sp)	! block 16
	jal	ra, solver_surface.2682	! block 16
	lw	ra, 0(sp)	! block 16
	addi	sp, sp, 40	! block 16
	sw	t0, -36(sp)	! block 16
	jal	zero, beq_cont.18559	
beq_else.18558:
	lw	t0, -20(sp)	! block 17
	lw	t1, -12(sp)	! block 17
	flw	f0, -24(sp)	! block 17
	flw	f1, -28(sp)	! block 17
	flw	f2, -32(sp)	! block 17
	subi	sp, sp, 40	! block 17
	sw	ra, 0(sp)	! block 17
	jal	ra, solver_second.2701	! block 17
	lw	ra, 0(sp)	! block 17
	addi	sp, sp, 40	! block 17
	sw	t0, -36(sp)	! block 17
beq_cont.18559:
beq_cont.18551:
	lw	t0, -36(sp)	! block 19
	bne	t0, zero, beq_else.18560	
	la	t1, objects.2463	
	lw	t0, -16(sp)	! block 20
	slli	t0, t0, 2	! block 20
	add	t0, t1, t0	! block 20
	lw	t0, 0(t0)	! block 20
	lw	t0, 24(t0)	! block 20
	bne	t0, zero, beq_else.18561	
	ret
beq_else.18561:
	lw	t0, -4(sp)	! block 23
	addi	t0, t0, 1	! block 23
	lw	t1, -8(sp)	! block 23
	lw	t2, -12(sp)	! block 23
	sw	t0, -4(sp)	! block 23
	sw	t1, -8(sp)	! block 23
	sw	t2, -12(sp)	! block 23
	beq zero, zero, 	loop.13478
beq_else.18560:
	la	t0, solver_dist.2470	
	flw	f1, 0(t0)	! block 21
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 21
	fless	t0, f0, f1	! block 21
	bne	t0, zero, beq_else.18562	
	jal	zero, beq_cont.18563	
beq_else.18562:
	la	t0, tmin.2472	
	flw	f0, 0(t0)	! block 25
	fless	t0, f1, f0	! block 25
	bne	t0, zero, beq_else.18564	
	jal	zero, beq_cont.18565	
beq_else.18564:
	la	tmp, l.13389	
	flw	f0, 0(tmp)	! block 27
	fadd	f0, f0, f1	! block 27
	fsw	f0, -40(sp)	! block 27
	lw	t0, -12(sp)	! block 27
	flw	f0, 0(t0)	! block 27
	flw	f1, -40(sp)	! block 27
	fmul	f0, f0, f1	! block 27
	la	t0, startp.2482	
	flw	f1, 0(t0)	! block 27
	fadd	f0, f0, f1	! block 27
	fsw	f0, -44(sp)	! block 27
	lw	t0, -12(sp)	! block 27
	flw	f0, 4(t0)	! block 27
	flw	f1, -40(sp)	! block 27
	fmul	f0, f0, f1	! block 27
	la	t0, startp.2482	
	flw	f1, 4(t0)	! block 27
	fadd	f0, f0, f1	! block 27
	fsw	f0, -48(sp)	! block 27
	lw	t0, -12(sp)	! block 27
	flw	f0, 8(t0)	! block 27
	flw	f1, -40(sp)	! block 27
	fmul	f0, f0, f1	! block 27
	la	t0, startp.2482	
	flw	f1, 8(t0)	! block 27
	fadd	f0, f0, f1	! block 27
	fsw	f0, -52(sp)	! block 27
	li	t0, 0	! block 27
	sw	t0, -56(sp)	! block 27
	lw	t0, -8(sp)	! block 27
	sw	t0, -60(sp)	! block 27
	flw	f0, -44(sp)	! block 27
	fsw	f0, -64(sp)	! block 27
	flw	f0, -48(sp)	! block 27
	fsw	f0, -68(sp)	! block 27
	flw	f0, -52(sp)	! block 27
	fsw	f0, -72(sp)	! block 27
loop.13538:
	lw	t0, -56(sp)	! block 28
	slli	t1, t0, 2	! block 28
	lw	t0, -60(sp)	! block 28
	add	t0, t0, t1	! block 28
	lw	t1, 0(t0)	! block 28
	li	t0, -1	! block 28
	bne	t1, t0, beq_else.18566	
	li	t0, 1	! block 29
	jal	zero, beq_cont.18567	
beq_else.18566:
	la	t0, objects.2463	
	slli	t1, t1, 2	! block 30
	add	t0, t0, t1	! block 30
	lw	t0, 0(t0)	! block 30
	flw	f0, -64(sp)	! block 30
	flw	f1, -68(sp)	! block 30
	flw	f2, -72(sp)	! block 30
	subi	sp, sp, 80	! block 30
	sw	ra, 0(sp)	! block 30
	jal	ra, is_outside.2785	! block 30
	lw	ra, 0(sp)	! block 30
	addi	sp, sp, 80	! block 30
	bne	t0, zero, beq_else.18568	
	lw	t0, -56(sp)	! block 31
	addi	t0, t0, 1	! block 31
	lw	t1, -60(sp)	! block 31
	flw	f0, -64(sp)	! block 31
	flw	f1, -68(sp)	! block 31
	flw	f2, -72(sp)	! block 31
	sw	t0, -56(sp)	! block 31
	sw	t1, -60(sp)	! block 31
	fsw	f0, -64(sp)	! block 31
	fsw	f1, -68(sp)	! block 31
	fsw	f2, -72(sp)	! block 31
	beq zero, zero, 	loop.13538
	jal	zero, beq_cont.18569	
beq_else.18568:
	li	t0, 0	! block 32
beq_cont.18569:
beq_cont.18567:
	bne	t0, zero, beq_else.18570	
	jal	zero, beq_cont.18571	
beq_else.18570:
	la	t0, tmin.2472	
	flw	f0, -40(sp)	! block 37
	fsw	f0, 0(t0)	! block 37
	la	t0, intersection_point.2473	
	flw	f0, -44(sp)	! block 37
	fsw	f0, 0(t0)	! block 37
	la	t0, intersection_point.2473	
	flw	f0, -48(sp)	! block 37
	fsw	f0, 4(t0)	! block 37
	la	t0, intersection_point.2473	
	flw	f0, -52(sp)	! block 37
	fsw	f0, 8(t0)	! block 37
	la	t1, intersected_object_id.2474	
	lw	t0, -16(sp)	! block 37
	sw	t0, 0(t1)	! block 37
	la	t1, intsec_rectside.2471	
	lw	t0, -36(sp)	! block 37
	sw	t0, 0(t1)	! block 37
beq_cont.18571:
beq_cont.18565:
beq_cont.18563:
	lw	t0, -4(sp)	! block 40
	addi	t0, t0, 1	! block 40
	lw	t1, -8(sp)	! block 40
	lw	t2, -12(sp)	! block 40
	sw	t0, -4(sp)	! block 40
	sw	t1, -8(sp)	! block 40
	sw	t2, -12(sp)	! block 40
	beq zero, zero, 	loop.13478
trace_or_matrix.2813:
	sw	t0, -4(sp)	! block 1
	sw	t1, -8(sp)	! block 1
	sw	t2, -12(sp)	! block 1
loop.13571:
	lw	t0, -4(sp)	! block 2
	slli	t1, t0, 2	! block 2
	lw	t0, -8(sp)	! block 2
	add	t0, t0, t1	! block 2
	lw	t0, 0(t0)	! block 2
	sw	t0, -16(sp)	! block 2
	li	t0, 0	! block 2
	sw	t0, -20(sp)	! block 2
	lw	t0, -16(sp)	! block 2
	lw	t1, 0(t0)	! block 2
	li	t0, -1	! block 2
	sw	t0, -24(sp)	! block 2
	lw	t0, -24(sp)	! block 2
	bne	t1, t0, beq_else.18572	
	ret
beq_else.18572:
	li	t0, 99	! block 4
	bne	t1, t0, beq_else.18573	
	li	t0, 1	! block 5
	sw	t0, -28(sp)	! block 5
	lw	t0, -16(sp)	! block 5
	sw	t0, -32(sp)	! block 5
	lw	t0, -12(sp)	! block 5
	sw	t0, -36(sp)	! block 5
loop.13633:
	lw	t0, -28(sp)	! block 7
	slli	t1, t0, 2	! block 7
	lw	t0, -32(sp)	! block 7
	add	t0, t0, t1	! block 7
	lw	t1, 0(t0)	! block 7
	lw	t0, -24(sp)	! block 7
	bne	t1, t0, beq_else.18575	
	jal	zero, beq_cont.18576	
beq_else.18575:
	la	t0, and_net.2468	
	slli	t1, t1, 2	! block 9
	add	t0, t0, t1	! block 9
	lw	t1, 0(t0)	! block 9
	lw	t0, -20(sp)	! block 9
	lw	t2, -36(sp)	! block 9
	subi	sp, sp, 40	! block 9
	sw	ra, 0(sp)	! block 9
	jal	ra, solve_each_element.2805	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 40	! block 9
	lw	t0, -28(sp)	! block 9
	addi	t0, t0, 1	! block 9
	lw	t1, -32(sp)	! block 9
	lw	t2, -36(sp)	! block 9
	sw	t0, -28(sp)	! block 9
	sw	t1, -32(sp)	! block 9
	sw	t2, -36(sp)	! block 9
	beq zero, zero, 	loop.13633
beq_cont.18576:
	jal	zero, beq_cont.18574	
beq_else.18573:
	la	t0, objects.2463	
	slli	t1, t1, 2	! block 6
	add	t0, t0, t1	! block 6
	lw	t0, 0(t0)	! block 6
	sw	t0, -40(sp)	! block 6
	la	t0, startp.2482	
	flw	f0, 0(t0)	! block 6
	lw	t0, -40(sp)	! block 6
	lw	t0, 20(t0)	! block 6
	flw	f1, 0(t0)	! block 6
	fsub	f0, f0, f1	! block 6
	fsw	f0, -44(sp)	! block 6
	li	t3, 1	! block 6
	la	t0, startp.2482	
	flw	f0, 4(t0)	! block 6
	lw	t0, -40(sp)	! block 6
	lw	t0, 20(t0)	! block 6
	flw	f1, 4(t0)	! block 6
	fsub	f0, f0, f1	! block 6
	fsw	f0, -48(sp)	! block 6
	li	t4, 2	! block 6
	la	t0, startp.2482	
	flw	f0, 8(t0)	! block 6
	lw	t0, -40(sp)	! block 6
	lw	t0, 20(t0)	! block 6
	flw	f1, 8(t0)	! block 6
	fsub	f0, f0, f1	! block 6
	fsw	f0, -52(sp)	! block 6
	lw	t0, -40(sp)	! block 6
	lw	t0, 4(t0)	! block 6
	bne	t0, t3, beq_else.18577	
	lw	t0, -40(sp)	! block 12
	lw	t1, -12(sp)	! block 12
	lw	t2, -20(sp)	! block 12
	flw	f0, -44(sp)	! block 12
	flw	f1, -48(sp)	! block 12
	flw	f2, -52(sp)	! block 12
	subi	sp, sp, 56	! block 12
	sw	ra, 0(sp)	! block 12
	jal	ra, solver_rect_surface.2667	! block 12
	lw	ra, 0(sp)	! block 12
	addi	sp, sp, 56	! block 12
	li	t4, 0	! block 12
	bne	t0, zero, beq_else.18579	
	li	t2, 1	! block 14
	li	t3, 2	! block 14
	lw	t0, -40(sp)	! block 14
	lw	t1, -12(sp)	! block 14
	flw	f0, -48(sp)	! block 14
	flw	f1, -52(sp)	! block 14
	flw	f2, -44(sp)	! block 14
	subi	sp, sp, 56	! block 14
	sw	ra, 0(sp)	! block 14
	jal	ra, solver_rect_surface.2667	! block 14
	lw	ra, 0(sp)	! block 14
	addi	sp, sp, 56	! block 14
	li	t3, 0	! block 14
	bne	t0, zero, beq_else.18581	
	li	t2, 2	! block 16
	li	t4, 1	! block 16
	lw	t0, -40(sp)	! block 16
	lw	t1, -12(sp)	! block 16
	flw	f0, -52(sp)	! block 16
	flw	f1, -44(sp)	! block 16
	flw	f2, -48(sp)	! block 16
	subi	sp, sp, 56	! block 16
	sw	ra, 0(sp)	! block 16
	jal	ra, solver_rect_surface.2667	! block 16
	lw	ra, 0(sp)	! block 16
	addi	sp, sp, 56	! block 16
	bne	t0, zero, beq_else.18583	
	li	t0, 0	! block 18
	jal	zero, beq_cont.18584	
beq_else.18583:
	li	t0, 3	! block 19
beq_cont.18584:
	jal	zero, beq_cont.18582	
beq_else.18581:
	li	t0, 2	! block 17
beq_cont.18582:
	jal	zero, beq_cont.18580	
beq_else.18579:
	li	t0, 1	! block 15
beq_cont.18580:
	jal	zero, beq_cont.18578	
beq_else.18577:
	bne	t0, t4, beq_else.18585	
	lw	t0, -40(sp)	! block 23
	lw	t1, -12(sp)	! block 23
	flw	f0, -44(sp)	! block 23
	flw	f1, -48(sp)	! block 23
	flw	f2, -52(sp)	! block 23
	subi	sp, sp, 56	! block 23
	sw	ra, 0(sp)	! block 23
	jal	ra, solver_surface.2682	! block 23
	lw	ra, 0(sp)	! block 23
	addi	sp, sp, 56	! block 23
	jal	zero, beq_cont.18586	
beq_else.18585:
	lw	t0, -40(sp)	! block 24
	lw	t1, -12(sp)	! block 24
	flw	f0, -44(sp)	! block 24
	flw	f1, -48(sp)	! block 24
	flw	f2, -52(sp)	! block 24
	subi	sp, sp, 56	! block 24
	sw	ra, 0(sp)	! block 24
	jal	ra, solver_second.2701	! block 24
	lw	ra, 0(sp)	! block 24
	addi	sp, sp, 56	! block 24
beq_cont.18586:
beq_cont.18578:
	bne	t0, zero, beq_else.18587	
	jal	zero, beq_cont.18588	
beq_else.18587:
	la	t0, solver_dist.2470	
	flw	f1, 0(t0)	! block 28
	la	t0, tmin.2472	
	flw	f0, 0(t0)	! block 28
	fless	t0, f1, f0	! block 28
	li	t1, 0	! block 28
	sw	t1, -56(sp)	! block 28
	bne	t0, zero, beq_else.18589	
	jal	zero, beq_cont.18590	
beq_else.18589:
	li	t0, 1	! block 30
	sw	t0, -60(sp)	! block 30
	lw	t0, -16(sp)	! block 30
	sw	t0, -64(sp)	! block 30
	lw	t0, -12(sp)	! block 30
	sw	t0, -68(sp)	! block 30
loop.13623:
	lw	t0, -60(sp)	! block 31
	slli	t1, t0, 2	! block 31
	lw	t0, -64(sp)	! block 31
	add	t0, t0, t1	! block 31
	lw	t1, 0(t0)	! block 31
	li	t0, -1	! block 31
	bne	t1, t0, beq_else.18591	
	jal	zero, beq_cont.18592	
beq_else.18591:
	la	t0, and_net.2468	
	slli	t1, t1, 2	! block 33
	add	t0, t0, t1	! block 33
	lw	t1, 0(t0)	! block 33
	lw	t0, -56(sp)	! block 33
	lw	t2, -68(sp)	! block 33
	subi	sp, sp, 72	! block 33
	sw	ra, 0(sp)	! block 33
	jal	ra, solve_each_element.2805	! block 33
	lw	ra, 0(sp)	! block 33
	addi	sp, sp, 72	! block 33
	lw	t0, -60(sp)	! block 33
	addi	t0, t0, 1	! block 33
	lw	t1, -64(sp)	! block 33
	lw	t2, -68(sp)	! block 33
	sw	t0, -60(sp)	! block 33
	sw	t1, -64(sp)	! block 33
	sw	t2, -68(sp)	! block 33
	beq zero, zero, 	loop.13623
beq_cont.18592:
beq_cont.18590:
beq_cont.18588:
beq_cont.18574:
	lw	t0, -4(sp)	! block 38
	addi	t0, t0, 1	! block 38
	lw	t1, -8(sp)	! block 38
	lw	t2, -12(sp)	! block 38
	sw	t0, -4(sp)	! block 38
	sw	t1, -8(sp)	! block 38
	sw	t2, -12(sp)	! block 38
	beq zero, zero, 	loop.13571
solve_each_element_fast.2819:
	sw	t0, -4(sp)	! block 1
	sw	t1, -8(sp)	! block 1
	sw	t2, -12(sp)	! block 1
loop.13646:
	lw	t0, -12(sp)	! block 2
	lw	t0, 0(t0)	! block 2
	sw	t0, -16(sp)	! block 2
	lw	t0, -4(sp)	! block 2
	slli	t1, t0, 2	! block 2
	lw	t0, -8(sp)	! block 2
	add	t0, t0, t1	! block 2
	lw	t0, 0(t0)	! block 2
	sw	t0, -20(sp)	! block 2
	li	t0, -1	! block 2
	lw	t1, -20(sp)	! block 2
	bne	t1, t0, beq_else.18593	
	ret
beq_else.18593:
	la	t1, objects.2463	
	lw	t0, -20(sp)	! block 4
	slli	t0, t0, 2	! block 4
	add	t0, t1, t0	! block 4
	lw	t0, 0(t0)	! block 4
	lw	t2, 40(t0)	! block 4
	flw	f0, 0(t2)	! block 4
	li	t5, 1	! block 4
	flw	f1, 4(t2)	! block 4
	li	t4, 2	! block 4
	flw	f2, 8(t2)	! block 4
	lw	t1, -12(sp)	! block 4
	lw	t3, 4(t1)	! block 4
	lw	t1, -20(sp)	! block 4
	slli	t1, t1, 2	! block 4
	add	t1, t3, t1	! block 4
	lw	t3, 0(t1)	! block 4
	lw	t1, 4(t0)	! block 4
	bne	t1, t5, beq_else.18594	
	lw	t1, -12(sp)	! block 5
	lw	t1, 0(t1)	! block 5
	mv	t2, t3	! block 5
	subi	sp, sp, 24	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, solver_rect_fast.2711	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 24	! block 5
	sw	t0, -24(sp)	! block 5
	jal	zero, beq_cont.18595	
beq_else.18594:
	bne	t1, t4, beq_else.18596	
	flw	f0, 0(t3)	! block 7
	fisneg	t0, f0	! block 7
	bne	t0, zero, beq_else.18598	
	li	t0, 0	! block 9
	sw	t0, -24(sp)	! block 9
	jal	zero, beq_cont.18599	
beq_else.18598:
	flw	f0, 0(t3)	! block 10
	flw	f1, 12(t2)	! block 10
	fmul	f0, f0, f1	! block 10
	la	t0, solver_dist.2470	
	fsw	f0, 0(t0)	! block 10
	li	t0, 1	! block 10
	sw	t0, -24(sp)	! block 10
beq_cont.18599:
	jal	zero, beq_cont.18597	
beq_else.18596:
	mv	t1, t3	! block 8
	subi	sp, sp, 32	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, solver_second_fast2.2741	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 32	! block 8
	sw	t0, -24(sp)	! block 8
beq_cont.18597:
beq_cont.18595:
	lw	t0, -24(sp)	! block 13
	bne	t0, zero, beq_else.18600	
	la	t1, objects.2463	
	lw	t0, -20(sp)	! block 14
	slli	t0, t0, 2	! block 14
	add	t0, t1, t0	! block 14
	lw	t0, 0(t0)	! block 14
	lw	t0, 24(t0)	! block 14
	bne	t0, zero, beq_else.18601	
	ret
beq_else.18601:
	lw	t0, -4(sp)	! block 17
	addi	t0, t0, 1	! block 17
	lw	t1, -8(sp)	! block 17
	lw	t2, -12(sp)	! block 17
	sw	t0, -4(sp)	! block 17
	sw	t1, -8(sp)	! block 17
	sw	t2, -12(sp)	! block 17
	beq zero, zero, 	loop.13646
beq_else.18600:
	la	t0, solver_dist.2470	
	flw	f1, 0(t0)	! block 15
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 15
	fless	t0, f0, f1	! block 15
	bne	t0, zero, beq_else.18602	
	jal	zero, beq_cont.18603	
beq_else.18602:
	la	t0, tmin.2472	
	flw	f0, 0(t0)	! block 19
	fless	t0, f1, f0	! block 19
	bne	t0, zero, beq_else.18604	
	jal	zero, beq_cont.18605	
beq_else.18604:
	la	tmp, l.13389	
	flw	f0, 0(tmp)	! block 21
	fadd	f0, f0, f1	! block 21
	fsw	f0, -28(sp)	! block 21
	lw	t0, -16(sp)	! block 21
	flw	f0, 0(t0)	! block 21
	flw	f1, -28(sp)	! block 21
	fmul	f0, f0, f1	! block 21
	la	t0, startp_fast.2483	
	flw	f1, 0(t0)	! block 21
	fadd	f0, f0, f1	! block 21
	fsw	f0, -32(sp)	! block 21
	lw	t0, -16(sp)	! block 21
	flw	f0, 4(t0)	! block 21
	flw	f1, -28(sp)	! block 21
	fmul	f0, f0, f1	! block 21
	la	t0, startp_fast.2483	
	flw	f1, 4(t0)	! block 21
	fadd	f0, f0, f1	! block 21
	fsw	f0, -36(sp)	! block 21
	lw	t0, -16(sp)	! block 21
	flw	f0, 8(t0)	! block 21
	flw	f1, -28(sp)	! block 21
	fmul	f0, f0, f1	! block 21
	la	t0, startp_fast.2483	
	flw	f1, 8(t0)	! block 21
	fadd	f0, f0, f1	! block 21
	fsw	f0, -40(sp)	! block 21
	li	t0, 0	! block 21
	sw	t0, -44(sp)	! block 21
	lw	t0, -8(sp)	! block 21
	sw	t0, -48(sp)	! block 21
	flw	f0, -32(sp)	! block 21
	fsw	f0, -52(sp)	! block 21
	flw	f0, -36(sp)	! block 21
	fsw	f0, -56(sp)	! block 21
	flw	f0, -40(sp)	! block 21
	fsw	f0, -60(sp)	! block 21
loop.13684:
	lw	t0, -44(sp)	! block 22
	slli	t1, t0, 2	! block 22
	lw	t0, -48(sp)	! block 22
	add	t0, t0, t1	! block 22
	lw	t1, 0(t0)	! block 22
	li	t0, -1	! block 22
	bne	t1, t0, beq_else.18606	
	li	t0, 1	! block 23
	jal	zero, beq_cont.18607	
beq_else.18606:
	la	t0, objects.2463	
	slli	t1, t1, 2	! block 24
	add	t0, t0, t1	! block 24
	lw	t0, 0(t0)	! block 24
	flw	f0, -52(sp)	! block 24
	flw	f1, -56(sp)	! block 24
	flw	f2, -60(sp)	! block 24
	subi	sp, sp, 64	! block 24
	sw	ra, 0(sp)	! block 24
	jal	ra, is_outside.2785	! block 24
	lw	ra, 0(sp)	! block 24
	addi	sp, sp, 64	! block 24
	bne	t0, zero, beq_else.18608	
	lw	t0, -44(sp)	! block 25
	addi	t0, t0, 1	! block 25
	lw	t1, -48(sp)	! block 25
	flw	f0, -52(sp)	! block 25
	flw	f1, -56(sp)	! block 25
	flw	f2, -60(sp)	! block 25
	sw	t0, -44(sp)	! block 25
	sw	t1, -48(sp)	! block 25
	fsw	f0, -52(sp)	! block 25
	fsw	f1, -56(sp)	! block 25
	fsw	f2, -60(sp)	! block 25
	beq zero, zero, 	loop.13684
	jal	zero, beq_cont.18609	
beq_else.18608:
	li	t0, 0	! block 26
beq_cont.18609:
beq_cont.18607:
	bne	t0, zero, beq_else.18610	
	jal	zero, beq_cont.18611	
beq_else.18610:
	la	t0, tmin.2472	
	flw	f0, -28(sp)	! block 31
	fsw	f0, 0(t0)	! block 31
	la	t0, intersection_point.2473	
	flw	f0, -32(sp)	! block 31
	fsw	f0, 0(t0)	! block 31
	la	t0, intersection_point.2473	
	flw	f0, -36(sp)	! block 31
	fsw	f0, 4(t0)	! block 31
	la	t0, intersection_point.2473	
	flw	f0, -40(sp)	! block 31
	fsw	f0, 8(t0)	! block 31
	la	t1, intersected_object_id.2474	
	lw	t0, -20(sp)	! block 31
	sw	t0, 0(t1)	! block 31
	la	t1, intsec_rectside.2471	
	lw	t0, -24(sp)	! block 31
	sw	t0, 0(t1)	! block 31
beq_cont.18611:
beq_cont.18605:
beq_cont.18603:
	lw	t0, -4(sp)	! block 34
	addi	t0, t0, 1	! block 34
	lw	t1, -8(sp)	! block 34
	lw	t2, -12(sp)	! block 34
	sw	t0, -4(sp)	! block 34
	sw	t1, -8(sp)	! block 34
	sw	t2, -12(sp)	! block 34
	beq zero, zero, 	loop.13646
trace_or_matrix_fast.2827:
	sw	t0, -4(sp)	! block 1
	sw	t1, -8(sp)	! block 1
	sw	t2, -12(sp)	! block 1
loop.13717:
	lw	t0, -4(sp)	! block 2
	slli	t1, t0, 2	! block 2
	lw	t0, -8(sp)	! block 2
	add	t0, t0, t1	! block 2
	lw	t0, 0(t0)	! block 2
	sw	t0, -16(sp)	! block 2
	li	t0, 0	! block 2
	sw	t0, -20(sp)	! block 2
	lw	t0, -16(sp)	! block 2
	lw	t1, 0(t0)	! block 2
	li	t0, -1	! block 2
	sw	t0, -24(sp)	! block 2
	lw	t0, -24(sp)	! block 2
	bne	t1, t0, beq_else.18612	
	ret
beq_else.18612:
	li	t0, 99	! block 4
	bne	t1, t0, beq_else.18613	
	li	t0, 1	! block 5
	sw	t0, -28(sp)	! block 5
	lw	t0, -16(sp)	! block 5
	sw	t0, -32(sp)	! block 5
	lw	t0, -12(sp)	! block 5
	sw	t0, -36(sp)	! block 5
loop.13757:
	lw	t0, -28(sp)	! block 7
	slli	t1, t0, 2	! block 7
	lw	t0, -32(sp)	! block 7
	add	t0, t0, t1	! block 7
	lw	t1, 0(t0)	! block 7
	lw	t0, -24(sp)	! block 7
	bne	t1, t0, beq_else.18615	
	jal	zero, beq_cont.18616	
beq_else.18615:
	la	t0, and_net.2468	
	slli	t1, t1, 2	! block 9
	add	t0, t0, t1	! block 9
	lw	t1, 0(t0)	! block 9
	lw	t0, -20(sp)	! block 9
	lw	t2, -36(sp)	! block 9
	subi	sp, sp, 40	! block 9
	sw	ra, 0(sp)	! block 9
	jal	ra, solve_each_element_fast.2819	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 40	! block 9
	lw	t0, -28(sp)	! block 9
	addi	t0, t0, 1	! block 9
	lw	t1, -32(sp)	! block 9
	lw	t2, -36(sp)	! block 9
	sw	t0, -28(sp)	! block 9
	sw	t1, -32(sp)	! block 9
	sw	t2, -36(sp)	! block 9
	beq zero, zero, 	loop.13757
beq_cont.18616:
	jal	zero, beq_cont.18614	
beq_else.18613:
	la	t0, objects.2463	
	slli	t2, t1, 2	! block 6
	add	t0, t0, t2	! block 6
	lw	t0, 0(t0)	! block 6
	lw	t2, 40(t0)	! block 6
	flw	f0, 0(t2)	! block 6
	li	t5, 1	! block 6
	flw	f1, 4(t2)	! block 6
	li	t4, 2	! block 6
	flw	f2, 8(t2)	! block 6
	lw	t3, -12(sp)	! block 6
	lw	t3, 4(t3)	! block 6
	slli	t1, t1, 2	! block 6
	add	t1, t3, t1	! block 6
	lw	t3, 0(t1)	! block 6
	lw	t1, 4(t0)	! block 6
	bne	t1, t5, beq_else.18617	
	lw	t1, -12(sp)	! block 12
	lw	t1, 0(t1)	! block 12
	mv	t2, t3	! block 12
	subi	sp, sp, 40	! block 12
	sw	ra, 0(sp)	! block 12
	jal	ra, solver_rect_fast.2711	! block 12
	lw	ra, 0(sp)	! block 12
	addi	sp, sp, 40	! block 12
	jal	zero, beq_cont.18618	
beq_else.18617:
	bne	t1, t4, beq_else.18619	
	flw	f0, 0(t3)	! block 14
	fisneg	t0, f0	! block 14
	bne	t0, zero, beq_else.18621	
	li	t0, 0	! block 16
	jal	zero, beq_cont.18622	
beq_else.18621:
	flw	f0, 0(t3)	! block 17
	flw	f1, 12(t2)	! block 17
	fmul	f0, f0, f1	! block 17
	la	t0, solver_dist.2470	
	fsw	f0, 0(t0)	! block 17
	li	t0, 1	! block 17
beq_cont.18622:
	jal	zero, beq_cont.18620	
beq_else.18619:
	mv	t1, t3	! block 15
	subi	sp, sp, 40	! block 15
	sw	ra, 0(sp)	! block 15
	jal	ra, solver_second_fast2.2741	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 40	! block 15
beq_cont.18620:
beq_cont.18618:
	bne	t0, zero, beq_else.18623	
	jal	zero, beq_cont.18624	
beq_else.18623:
	la	t0, solver_dist.2470	
	flw	f1, 0(t0)	! block 22
	la	t0, tmin.2472	
	flw	f0, 0(t0)	! block 22
	fless	t0, f1, f0	! block 22
	li	t1, 0	! block 22
	sw	t1, -40(sp)	! block 22
	bne	t0, zero, beq_else.18625	
	jal	zero, beq_cont.18626	
beq_else.18625:
	li	t0, 1	! block 24
	sw	t0, -44(sp)	! block 24
	lw	t0, -16(sp)	! block 24
	sw	t0, -48(sp)	! block 24
	lw	t0, -12(sp)	! block 24
	sw	t0, -52(sp)	! block 24
loop.13747:
	lw	t0, -44(sp)	! block 25
	slli	t1, t0, 2	! block 25
	lw	t0, -48(sp)	! block 25
	add	t0, t0, t1	! block 25
	lw	t1, 0(t0)	! block 25
	li	t0, -1	! block 25
	bne	t1, t0, beq_else.18627	
	jal	zero, beq_cont.18628	
beq_else.18627:
	la	t0, and_net.2468	
	slli	t1, t1, 2	! block 27
	add	t0, t0, t1	! block 27
	lw	t1, 0(t0)	! block 27
	lw	t0, -40(sp)	! block 27
	lw	t2, -52(sp)	! block 27
	subi	sp, sp, 56	! block 27
	sw	ra, 0(sp)	! block 27
	jal	ra, solve_each_element_fast.2819	! block 27
	lw	ra, 0(sp)	! block 27
	addi	sp, sp, 56	! block 27
	lw	t0, -44(sp)	! block 27
	addi	t0, t0, 1	! block 27
	lw	t1, -48(sp)	! block 27
	lw	t2, -52(sp)	! block 27
	sw	t0, -44(sp)	! block 27
	sw	t1, -48(sp)	! block 27
	sw	t2, -52(sp)	! block 27
	beq zero, zero, 	loop.13747
beq_cont.18628:
beq_cont.18626:
beq_cont.18624:
beq_cont.18614:
	lw	t0, -4(sp)	! block 32
	addi	t0, t0, 1	! block 32
	lw	t1, -8(sp)	! block 32
	lw	t2, -12(sp)	! block 32
	sw	t0, -4(sp)	! block 32
	sw	t1, -8(sp)	! block 32
	sw	t2, -12(sp)	! block 32
	beq zero, zero, 	loop.13717
judge_intersection_fast.2831:
	la	tmp, l.13770	
	flw	f0, 0(tmp)	! block 1
	la	t1, tmin.2472	
	fsw	f0, 0(t1)	! block 1
	li	t1, 0	! block 1
	sw	t1, -4(sp)	! block 1
	la	t1, or_net.2469	
	lw	t1, 0(t1)	! block 1
	li	t2, 0	! block 1
	sw	t2, -8(sp)	! block 1
	sw	t1, -12(sp)	! block 1
	sw	t0, -16(sp)	! block 1
loop.13775:
	lw	t0, -8(sp)	! block 2
	slli	t1, t0, 2	! block 2
	lw	t0, -12(sp)	! block 2
	add	t0, t0, t1	! block 2
	lw	t0, 0(t0)	! block 2
	sw	t0, -20(sp)	! block 2
	lw	t0, -20(sp)	! block 2
	lw	t1, 0(t0)	! block 2
	li	t0, -1	! block 2
	sw	t0, -24(sp)	! block 2
	lw	t0, -24(sp)	! block 2
	bne	t1, t0, beq_else.18629	
	jal	zero, beq_cont.18630	
beq_else.18629:
	li	t0, 99	! block 4
	bne	t1, t0, beq_else.18631	
	li	t0, 1	! block 5
	sw	t0, -28(sp)	! block 5
	lw	t0, -20(sp)	! block 5
	sw	t0, -32(sp)	! block 5
	lw	t0, -16(sp)	! block 5
	sw	t0, -36(sp)	! block 5
loop.13815:
	lw	t0, -28(sp)	! block 7
	slli	t1, t0, 2	! block 7
	lw	t0, -32(sp)	! block 7
	add	t0, t0, t1	! block 7
	lw	t1, 0(t0)	! block 7
	lw	t0, -24(sp)	! block 7
	bne	t1, t0, beq_else.18633	
	jal	zero, beq_cont.18634	
beq_else.18633:
	la	t0, and_net.2468	
	slli	t1, t1, 2	! block 9
	add	t0, t0, t1	! block 9
	lw	t1, 0(t0)	! block 9
	lw	t0, -4(sp)	! block 9
	lw	t2, -36(sp)	! block 9
	subi	sp, sp, 40	! block 9
	sw	ra, 0(sp)	! block 9
	jal	ra, solve_each_element_fast.2819	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 40	! block 9
	lw	t0, -28(sp)	! block 9
	addi	t0, t0, 1	! block 9
	lw	t1, -32(sp)	! block 9
	lw	t2, -36(sp)	! block 9
	sw	t0, -28(sp)	! block 9
	sw	t1, -32(sp)	! block 9
	sw	t2, -36(sp)	! block 9
	beq zero, zero, 	loop.13815
beq_cont.18634:
	jal	zero, beq_cont.18632	
beq_else.18631:
	la	t0, objects.2463	
	slli	t2, t1, 2	! block 6
	add	t0, t0, t2	! block 6
	lw	t0, 0(t0)	! block 6
	lw	t2, 40(t0)	! block 6
	flw	f0, 0(t2)	! block 6
	li	t5, 1	! block 6
	flw	f1, 4(t2)	! block 6
	li	t4, 2	! block 6
	flw	f2, 8(t2)	! block 6
	lw	t3, -16(sp)	! block 6
	lw	t3, 4(t3)	! block 6
	slli	t1, t1, 2	! block 6
	add	t1, t3, t1	! block 6
	lw	t3, 0(t1)	! block 6
	lw	t1, 4(t0)	! block 6
	bne	t1, t5, beq_else.18635	
	lw	t1, -16(sp)	! block 12
	lw	t1, 0(t1)	! block 12
	mv	t2, t3	! block 12
	subi	sp, sp, 40	! block 12
	sw	ra, 0(sp)	! block 12
	jal	ra, solver_rect_fast.2711	! block 12
	lw	ra, 0(sp)	! block 12
	addi	sp, sp, 40	! block 12
	jal	zero, beq_cont.18636	
beq_else.18635:
	bne	t1, t4, beq_else.18637	
	flw	f0, 0(t3)	! block 14
	fisneg	t0, f0	! block 14
	bne	t0, zero, beq_else.18639	
	li	t0, 0	! block 16
	jal	zero, beq_cont.18640	
beq_else.18639:
	flw	f0, 0(t3)	! block 17
	flw	f1, 12(t2)	! block 17
	fmul	f0, f0, f1	! block 17
	la	t0, solver_dist.2470	
	fsw	f0, 0(t0)	! block 17
	li	t0, 1	! block 17
beq_cont.18640:
	jal	zero, beq_cont.18638	
beq_else.18637:
	mv	t1, t3	! block 15
	subi	sp, sp, 40	! block 15
	sw	ra, 0(sp)	! block 15
	jal	ra, solver_second_fast2.2741	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 40	! block 15
beq_cont.18638:
beq_cont.18636:
	bne	t0, zero, beq_else.18641	
	jal	zero, beq_cont.18642	
beq_else.18641:
	la	t0, solver_dist.2470	
	flw	f1, 0(t0)	! block 22
	la	t0, tmin.2472	
	flw	f0, 0(t0)	! block 22
	fless	t0, f1, f0	! block 22
	li	t1, 0	! block 22
	sw	t1, -40(sp)	! block 22
	bne	t0, zero, beq_else.18643	
	jal	zero, beq_cont.18644	
beq_else.18643:
	li	t0, 1	! block 24
	sw	t0, -44(sp)	! block 24
	lw	t0, -20(sp)	! block 24
	sw	t0, -48(sp)	! block 24
	lw	t0, -16(sp)	! block 24
	sw	t0, -52(sp)	! block 24
loop.13805:
	lw	t0, -44(sp)	! block 25
	slli	t1, t0, 2	! block 25
	lw	t0, -48(sp)	! block 25
	add	t0, t0, t1	! block 25
	lw	t1, 0(t0)	! block 25
	li	t0, -1	! block 25
	bne	t1, t0, beq_else.18645	
	jal	zero, beq_cont.18646	
beq_else.18645:
	la	t0, and_net.2468	
	slli	t1, t1, 2	! block 27
	add	t0, t0, t1	! block 27
	lw	t1, 0(t0)	! block 27
	lw	t0, -40(sp)	! block 27
	lw	t2, -52(sp)	! block 27
	subi	sp, sp, 56	! block 27
	sw	ra, 0(sp)	! block 27
	jal	ra, solve_each_element_fast.2819	! block 27
	lw	ra, 0(sp)	! block 27
	addi	sp, sp, 56	! block 27
	lw	t0, -44(sp)	! block 27
	addi	t0, t0, 1	! block 27
	lw	t1, -48(sp)	! block 27
	lw	t2, -52(sp)	! block 27
	sw	t0, -44(sp)	! block 27
	sw	t1, -48(sp)	! block 27
	sw	t2, -52(sp)	! block 27
	beq zero, zero, 	loop.13805
beq_cont.18646:
beq_cont.18644:
beq_cont.18642:
beq_cont.18632:
	lw	t0, -8(sp)	! block 32
	addi	t0, t0, 1	! block 32
	lw	t1, -12(sp)	! block 32
	lw	t2, -16(sp)	! block 32
	sw	t0, -8(sp)	! block 32
	sw	t1, -12(sp)	! block 32
	sw	t2, -16(sp)	! block 32
	beq zero, zero, 	loop.13775
beq_cont.18630:
	la	t0, tmin.2472	
	flw	f1, 0(t0)	! block 34
	la	tmp, l.13457	
	flw	f0, 0(tmp)	! block 34
	fless	t0, f0, f1	! block 34
	bne	t0, zero, beq_else.18647	
	li	t0, 0	! block 35
	ret
beq_else.18647:
	la	tmp, l.13830	
	flw	f0, 0(tmp)	! block 36
	fless	t0, f1, f0	! block 36
	ret
get_nvector_second.2837:
	la	t1, intersection_point.2473	
	flw	f1, 0(t1)	! block 1
	lw	t1, 20(t0)	! block 1
	flw	f0, 0(t1)	! block 1
	fsub	f4, f1, f0	! block 1
	la	t1, intersection_point.2473	
	flw	f1, 4(t1)	! block 1
	lw	t1, 20(t0)	! block 1
	flw	f0, 4(t1)	! block 1
	fsub	f3, f1, f0	! block 1
	la	t1, intersection_point.2473	
	flw	f1, 8(t1)	! block 1
	lw	t1, 20(t0)	! block 1
	flw	f0, 8(t1)	! block 1
	fsub	f6, f1, f0	! block 1
	lw	t1, 16(t0)	! block 1
	flw	f0, 0(t1)	! block 1
	fmul	f7, f0, f4	! block 1
	lw	t1, 16(t0)	! block 1
	flw	f0, 4(t1)	! block 1
	fmul	f5, f0, f3	! block 1
	lw	t1, 16(t0)	! block 1
	flw	f0, 8(t1)	! block 1
	fmul	f2, f0, f6	! block 1
	lw	t1, 12(t0)	! block 1
	bne	t1, zero, beq_else.18648	
	la	t1, nvector.2475	
	fsw	f7, 0(t1)	! block 2
	la	t1, nvector.2475	
	fsw	f5, 4(t1)	! block 2
	la	t1, nvector.2475	
	fsw	f2, 8(t1)	! block 2
	jal	zero, beq_cont.18649	
beq_else.18648:
	lw	t1, 36(t0)	! block 3
	flw	f0, 8(t1)	! block 3
	fmul	f1, f0, f3	! block 3
	lw	t1, 36(t0)	! block 3
	flw	f0, 4(t1)	! block 3
	fmul	f0, f0, f6	! block 3
	fadd	f0, f1, f0	! block 3
	fhalf	f0, f0	! block 3
	fadd	f0, f0, f7	! block 3
	la	t1, nvector.2475	
	fsw	f0, 0(t1)	! block 3
	lw	t1, 36(t0)	! block 3
	flw	f0, 8(t1)	! block 3
	fmul	f1, f0, f4	! block 3
	lw	t1, 36(t0)	! block 3
	flw	f0, 0(t1)	! block 3
	fmul	f0, f0, f6	! block 3
	fadd	f0, f1, f0	! block 3
	fhalf	f0, f0	! block 3
	fadd	f0, f0, f5	! block 3
	la	t1, nvector.2475	
	fsw	f0, 4(t1)	! block 3
	lw	t1, 36(t0)	! block 3
	flw	f0, 4(t1)	! block 3
	fmul	f1, f0, f4	! block 3
	lw	t1, 36(t0)	! block 3
	flw	f0, 0(t1)	! block 3
	fmul	f0, f0, f3	! block 3
	fadd	f0, f1, f0	! block 3
	fhalf	f0, f0	! block 3
	fadd	f0, f0, f2	! block 3
	la	t1, nvector.2475	
	fsw	f0, 8(t1)	! block 3
beq_cont.18649:
	lw	t1, 24(t0)	! block 4
	la	t0, nvector.2475	
	jal	zero, vecunit_sgn.2548	! block 4
get_nvector.2839:
	lw	t2, 4(t0)	! block 1
	li	t3, 1	! block 1
	bne	t2, t3, beq_else.18650	
	la	t0, intsec_rectside.2471	
	lw	t2, 0(t0)	! block 2
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 2
	la	t0, nvector.2475	
	fsw	f0, 0(t0)	! block 2
	la	t0, nvector.2475	
	fsw	f0, 4(t0)	! block 2
	la	t0, nvector.2475	
	fsw	f0, 8(t0)	! block 2
	subi	t0, t2, 1	! block 2
	slli	t2, t0, 2	! block 2
	add	t1, t1, t2	! block 2
	flw	f0, 0(t1)	! block 2
	fiszero	t1, f0	! block 2
	bne	t1, zero, beq_else.18651	
	fispos	t1, f0	! block 4
	bne	t1, zero, beq_else.18653	
	la	tmp, l.12710	
	flw	f0, 0(tmp)	! block 6
	jal	zero, beq_cont.18654	
beq_else.18653:
	la	tmp, l.12659	
	flw	f0, 0(tmp)	! block 7
beq_cont.18654:
	jal	zero, beq_cont.18652	
beq_else.18651:
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 5
beq_cont.18652:
	fneg	f0, f0	! block 9
	la	t1, nvector.2475	
	slli	t0, t0, 2	! block 9
	add	t0, t1, t0	! block 9
	fsw	f0, 0(t0)	! block 9
	ret
beq_else.18650:
	li	t1, 2	! block 3
	bne	t2, t1, beq_else.18655	
	lw	t1, 16(t0)	! block 10
	flw	f0, 0(t1)	! block 10
	fneg	f0, f0	! block 10
	la	t1, nvector.2475	
	fsw	f0, 0(t1)	! block 10
	lw	t1, 16(t0)	! block 10
	flw	f0, 4(t1)	! block 10
	fneg	f0, f0	! block 10
	la	t1, nvector.2475	
	fsw	f0, 4(t1)	! block 10
	lw	t0, 16(t0)	! block 10
	flw	f0, 8(t0)	! block 10
	fneg	f0, f0	! block 10
	la	t0, nvector.2475	
	fsw	f0, 8(t0)	! block 10
	ret
beq_else.18655:
	jal	zero, get_nvector_second.2837	! block 11
utexture.2842:
	sw	t0, -4(sp)	! block 1
	sw	t1, -8(sp)	! block 1
	lw	t0, -4(sp)	! block 1
	lw	t1, 0(t0)	! block 1
	lw	t0, -4(sp)	! block 1
	lw	t0, 32(t0)	! block 1
	flw	f0, 0(t0)	! block 1
	la	t0, texture_color.2476	
	fsw	f0, 0(t0)	! block 1
	lw	t0, -4(sp)	! block 1
	lw	t0, 32(t0)	! block 1
	flw	f0, 4(t0)	! block 1
	la	t0, texture_color.2476	
	fsw	f0, 4(t0)	! block 1
	lw	t0, -4(sp)	! block 1
	lw	t0, 32(t0)	! block 1
	flw	f0, 8(t0)	! block 1
	la	t0, texture_color.2476	
	fsw	f0, 8(t0)	! block 1
	li	t0, 1	! block 1
	bne	t1, t0, beq_else.18656	
	lw	t0, -8(sp)	! block 2
	flw	f0, 0(t0)	! block 2
	lw	t0, -4(sp)	! block 2
	lw	t0, 20(t0)	! block 2
	flw	f1, 0(t0)	! block 2
	fsub	f2, f0, f1	! block 2
	la	tmp, l.13975	
	flw	f0, 0(tmp)	! block 2
	fmul	f0, f0, f2	! block 2
	floor	f0, f0	! block 2
	la	tmp, l.13976	
	flw	f1, 0(tmp)	! block 2
	fmul	f0, f0, f1	! block 2
	fsub	f0, f2, f0	! block 2
	la	tmp, l.13927	
	flw	f1, 0(tmp)	! block 2
	fless	t1, f0, f1	! block 2
	lw	t0, -8(sp)	! block 2
	flw	f0, 8(t0)	! block 2
	lw	t0, -4(sp)	! block 2
	lw	t0, 20(t0)	! block 2
	flw	f1, 8(t0)	! block 2
	fsub	f2, f0, f1	! block 2
	la	tmp, l.13975	
	flw	f0, 0(tmp)	! block 2
	fmul	f0, f0, f2	! block 2
	floor	f0, f0	! block 2
	la	tmp, l.13976	
	flw	f1, 0(tmp)	! block 2
	fmul	f0, f0, f1	! block 2
	fsub	f0, f2, f0	! block 2
	la	tmp, l.13927	
	flw	f1, 0(tmp)	! block 2
	fless	t0, f0, f1	! block 2
	bne	t1, zero, beq_else.18657	
	bne	t0, zero, beq_else.18659	
	la	tmp, l.13918	
	flw	f0, 0(tmp)	! block 6
	jal	zero, beq_cont.18660	
beq_else.18659:
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 7
beq_cont.18660:
	jal	zero, beq_cont.18658	
beq_else.18657:
	bne	t0, zero, beq_else.18661	
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 9
	jal	zero, beq_cont.18662	
beq_else.18661:
	la	tmp, l.13918	
	flw	f0, 0(tmp)	! block 10
beq_cont.18662:
beq_cont.18658:
	la	t0, texture_color.2476	
	fsw	f0, 4(t0)	! block 12
	ret
beq_else.18656:
	li	t0, 2	! block 3
	bne	t1, t0, beq_else.18663	
	lw	t0, -8(sp)	! block 13
	flw	f0, 4(t0)	! block 13
	la	tmp, l.13951	
	flw	f1, 0(tmp)	! block 13
	fmul	f1, f0, f1	! block 13
	la	tmp, inv_two_pi.2496	
	flw	f0, 0(tmp)	! block 13
	fmul	f0, f1, f0	! block 13
	floor	f2, f0	! block 13
	la	tmp, two_pi.2495	
	flw	f0, 0(tmp)	! block 13
	fmul	f0, f2, f0	! block 13
	fsub	f0, f1, f0	! block 13
	la	tmp, l.12685	
	flw	f1, 0(tmp)	! block 13
	fless	t0, f1, f0	! block 13
	bne	t0, zero, beq_else.18664	
	la	tmp, two_pi.2495	
	flw	f1, 0(tmp)	! block 15
	fadd	f0, f0, f1	! block 15
	jal	zero, beq_cont.18665	
beq_else.18664:
beq_cont.18665:
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 17
	fless	t0, f0, f1	! block 17
	bne	t0, zero, beq_else.18666	
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 18
	fsub	f0, f0, f1	! block 18
	la	tmp, pi_half.2493	
	flw	f1, 0(tmp)	! block 18
	fless	t0, f0, f1	! block 18
	bne	t0, zero, beq_else.18668	
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 20
	fsub	f0, f1, f0	! block 20
	subi	sp, sp, 16	! block 20
	sw	ra, 0(sp)	! block 20
	jal	ra, sin_reduce_to_pi_quarter.2505	! block 20
	lw	ra, 0(sp)	! block 20
	addi	sp, sp, 16	! block 20
	jal	zero, beq_cont.18669	
beq_else.18668:
	subi	sp, sp, 16	! block 21
	sw	ra, 0(sp)	! block 21
	jal	ra, sin_reduce_to_pi_quarter.2505	! block 21
	lw	ra, 0(sp)	! block 21
	addi	sp, sp, 16	! block 21
beq_cont.18669:
	fneg	f0, f0	! block 22
	jal	zero, beq_cont.18667	
beq_else.18666:
	la	tmp, pi_half.2493	
	flw	f1, 0(tmp)	! block 19
	fless	t0, f0, f1	! block 19
	bne	t0, zero, beq_else.18670	
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 23
	fsub	f0, f1, f0	! block 23
	subi	sp, sp, 16	! block 23
	sw	ra, 0(sp)	! block 23
	jal	ra, sin_reduce_to_pi_quarter.2505	! block 23
	lw	ra, 0(sp)	! block 23
	addi	sp, sp, 16	! block 23
	jal	zero, beq_cont.18671	
beq_else.18670:
	subi	sp, sp, 16	! block 24
	sw	ra, 0(sp)	! block 24
	jal	ra, sin_reduce_to_pi_quarter.2505	! block 24
	lw	ra, 0(sp)	! block 24
	addi	sp, sp, 16	! block 24
beq_cont.18671:
beq_cont.18667:
	fsqr	f2, f0	! block 26
	la	tmp, l.13918	
	flw	f0, 0(tmp)	! block 26
	fmul	f0, f0, f2	! block 26
	la	t0, texture_color.2476	
	fsw	f0, 0(t0)	! block 26
	la	tmp, l.13918	
	flw	f0, 0(tmp)	! block 26
	la	tmp, l.12659	
	flw	f1, 0(tmp)	! block 26
	fsub	f1, f1, f2	! block 26
	fmul	f0, f0, f1	! block 26
	la	t0, texture_color.2476	
	fsw	f0, 4(t0)	! block 26
	ret
beq_else.18663:
	li	t0, 3	! block 14
	bne	t1, t0, beq_else.18672	
	lw	t0, -8(sp)	! block 27
	flw	f0, 0(t0)	! block 27
	lw	t0, -4(sp)	! block 27
	lw	t0, 20(t0)	! block 27
	flw	f1, 0(t0)	! block 27
	fsub	f2, f0, f1	! block 27
	lw	t0, -8(sp)	! block 27
	flw	f0, 8(t0)	! block 27
	lw	t0, -4(sp)	! block 27
	lw	t0, 20(t0)	! block 27
	flw	f1, 8(t0)	! block 27
	fsub	f1, f0, f1	! block 27
	fsqr	f0, f2	! block 27
	fsqr	f1, f1	! block 27
	fadd	f0, f0, f1	! block 27
	fsqrt	f1, f0	! block 27
	la	tmp, l.13927	
	flw	f0, 0(tmp)	! block 27
	finv	f0, f0	! block 27
	fmul	f1, f1, f0	! block 27
	floor	f0, f1	! block 27
	fsub	f0, f1, f0	! block 27
	la	tmp, l.13907	
	flw	f1, 0(tmp)	! block 27
	fmul	f2, f0, f1	! block 27
	la	tmp, inv_two_pi.2496	
	flw	f0, 0(tmp)	! block 27
	fmul	f0, f0, f2	! block 27
	floor	f1, f0	! block 27
	la	tmp, two_pi.2495	
	flw	f0, 0(tmp)	! block 27
	fmul	f0, f1, f0	! block 27
	fsub	f0, f2, f0	! block 27
	la	tmp, l.12685	
	flw	f1, 0(tmp)	! block 27
	fless	t0, f1, f0	! block 27
	bne	t0, zero, beq_else.18673	
	la	tmp, two_pi.2495	
	flw	f1, 0(tmp)	! block 29
	fadd	f0, f0, f1	! block 29
	jal	zero, beq_cont.18674	
beq_else.18673:
beq_cont.18674:
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 31
	fless	t0, f0, f1	! block 31
	bne	t0, zero, beq_else.18675	
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 32
	fsub	f0, f0, f1	! block 32
	la	tmp, pi_half.2493	
	flw	f1, 0(tmp)	! block 32
	fless	t0, f0, f1	! block 32
	bne	t0, zero, beq_else.18677	
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 34
	fsub	f0, f1, f0	! block 34
	subi	sp, sp, 16	! block 34
	sw	ra, 0(sp)	! block 34
	jal	ra, cos_reduce_to_pi_quarter.2513	! block 34
	lw	ra, 0(sp)	! block 34
	addi	sp, sp, 16	! block 34
	fneg	f0, f0	! block 34
	jal	zero, beq_cont.18678	
beq_else.18677:
	subi	sp, sp, 16	! block 35
	sw	ra, 0(sp)	! block 35
	jal	ra, cos_reduce_to_pi_quarter.2513	! block 35
	lw	ra, 0(sp)	! block 35
	addi	sp, sp, 16	! block 35
beq_cont.18678:
	fneg	f0, f0	! block 36
	jal	zero, beq_cont.18676	
beq_else.18675:
	la	tmp, pi_half.2493	
	flw	f1, 0(tmp)	! block 33
	fless	t0, f0, f1	! block 33
	bne	t0, zero, beq_else.18679	
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 37
	fsub	f0, f1, f0	! block 37
	subi	sp, sp, 16	! block 37
	sw	ra, 0(sp)	! block 37
	jal	ra, cos_reduce_to_pi_quarter.2513	! block 37
	lw	ra, 0(sp)	! block 37
	addi	sp, sp, 16	! block 37
	fneg	f0, f0	! block 37
	jal	zero, beq_cont.18680	
beq_else.18679:
	subi	sp, sp, 16	! block 38
	sw	ra, 0(sp)	! block 38
	jal	ra, cos_reduce_to_pi_quarter.2513	! block 38
	lw	ra, 0(sp)	! block 38
	addi	sp, sp, 16	! block 38
beq_cont.18680:
beq_cont.18676:
	fsqr	f1, f0	! block 40
	la	tmp, l.13918	
	flw	f0, 0(tmp)	! block 40
	fmul	f0, f0, f1	! block 40
	la	t0, texture_color.2476	
	fsw	f0, 4(t0)	! block 40
	la	tmp, l.12659	
	flw	f0, 0(tmp)	! block 40
	fsub	f0, f0, f1	! block 40
	la	tmp, l.13918	
	flw	f1, 0(tmp)	! block 40
	fmul	f0, f0, f1	! block 40
	la	t0, texture_color.2476	
	fsw	f0, 8(t0)	! block 40
	ret
beq_else.18672:
	li	t0, 4	! block 28
	bne	t1, t0, beq_else.18681	
	lw	t0, -8(sp)	! block 41
	flw	f0, 0(t0)	! block 41
	lw	t0, -4(sp)	! block 41
	lw	t0, 20(t0)	! block 41
	flw	f1, 0(t0)	! block 41
	fsub	f0, f0, f1	! block 41
	lw	t0, -4(sp)	! block 41
	lw	t0, 16(t0)	! block 41
	flw	f1, 0(t0)	! block 41
	fsqrt	f1, f1	! block 41
	fmul	f2, f0, f1	! block 41
	lw	t0, -8(sp)	! block 41
	flw	f0, 8(t0)	! block 41
	lw	t0, -4(sp)	! block 41
	lw	t0, 20(t0)	! block 41
	flw	f1, 8(t0)	! block 41
	fsub	f0, f0, f1	! block 41
	lw	t0, -4(sp)	! block 41
	lw	t0, 16(t0)	! block 41
	flw	f1, 8(t0)	! block 41
	fsqrt	f1, f1	! block 41
	fmul	f3, f0, f1	! block 41
	fsqr	f0, f2	! block 41
	fsqr	f1, f3	! block 41
	fadd	f0, f0, f1	! block 41
	fsw	f0, -12(sp)	! block 41
	fabs	f0, f2	! block 41
	la	tmp, l.13900	
	flw	f1, 0(tmp)	! block 41
	fless	t0, f0, f1	! block 41
	bne	t0, zero, beq_else.18682	
	finv	f0, f2	! block 43
	fmul	f0, f3, f0	! block 43
	fabs	f0, f0	! block 43
	la	tmp, l.12685	
	flw	f1, 0(tmp)	! block 43
	fless	t0, f1, f0	! block 43
	bne	t0, zero, beq_else.18684	
	fneg	f0, f0	! block 45
	subi	sp, sp, 16	! block 45
	sw	ra, 0(sp)	! block 45
	jal	ra, atan_reduce.2521	! block 45
	lw	ra, 0(sp)	! block 45
	addi	sp, sp, 16	! block 45
	fneg	f0, f0	! block 45
	jal	zero, beq_cont.18685	
beq_else.18684:
	subi	sp, sp, 16	! block 46
	sw	ra, 0(sp)	! block 46
	jal	ra, atan_reduce.2521	! block 46
	lw	ra, 0(sp)	! block 46
	addi	sp, sp, 16	! block 46
beq_cont.18685:
	la	tmp, l.13906	
	flw	f1, 0(tmp)	! block 47
	fmul	f0, f0, f1	! block 47
	la	tmp, l.13907	
	flw	f1, 0(tmp)	! block 47
	finv	f1, f1	! block 47
	fmul	f1, f0, f1	! block 47
	jal	zero, beq_cont.18683	
beq_else.18682:
	la	tmp, l.13901	
	flw	f1, 0(tmp)	! block 44
beq_cont.18683:
	floor	f0, f1	! block 48
	fsub	f0, f1, f0	! block 48
	fsw	f0, -16(sp)	! block 48
	lw	t0, -8(sp)	! block 48
	flw	f0, 4(t0)	! block 48
	lw	t0, -4(sp)	! block 48
	lw	t0, 20(t0)	! block 48
	flw	f1, 4(t0)	! block 48
	fsub	f0, f0, f1	! block 48
	lw	t0, -4(sp)	! block 48
	lw	t0, 16(t0)	! block 48
	flw	f1, 4(t0)	! block 48
	fsqrt	f1, f1	! block 48
	fmul	f2, f0, f1	! block 48
	flw	f0, -12(sp)	! block 48
	fabs	f0, f0	! block 48
	la	tmp, l.13900	
	flw	f1, 0(tmp)	! block 48
	fless	t0, f0, f1	! block 48
	bne	t0, zero, beq_else.18686	
	flw	f0, -12(sp)	! block 49
	finv	f0, f0	! block 49
	fmul	f0, f2, f0	! block 49
	fabs	f0, f0	! block 49
	la	tmp, l.12685	
	flw	f1, 0(tmp)	! block 49
	fless	t0, f1, f0	! block 49
	bne	t0, zero, beq_else.18688	
	fneg	f0, f0	! block 51
	subi	sp, sp, 24	! block 51
	sw	ra, 0(sp)	! block 51
	jal	ra, atan_reduce.2521	! block 51
	lw	ra, 0(sp)	! block 51
	addi	sp, sp, 24	! block 51
	fneg	f0, f0	! block 51
	jal	zero, beq_cont.18689	
beq_else.18688:
	subi	sp, sp, 24	! block 52
	sw	ra, 0(sp)	! block 52
	jal	ra, atan_reduce.2521	! block 52
	lw	ra, 0(sp)	! block 52
	addi	sp, sp, 24	! block 52
beq_cont.18689:
	la	tmp, l.13906	
	flw	f1, 0(tmp)	! block 53
	fmul	f0, f0, f1	! block 53
	la	tmp, l.13907	
	flw	f1, 0(tmp)	! block 53
	finv	f1, f1	! block 53
	fmul	f1, f0, f1	! block 53
	jal	zero, beq_cont.18687	
beq_else.18686:
	la	tmp, l.13901	
	flw	f1, 0(tmp)	! block 50
beq_cont.18687:
	floor	f0, f1	! block 54
	fsub	f3, f1, f0	! block 54
	la	tmp, l.13917	
	flw	f0, 0(tmp)	! block 54
	la	tmp, l.12664	
	flw	f1, 0(tmp)	! block 54
	flw	f2, -16(sp)	! block 54
	fsub	f1, f1, f2	! block 54
	fsqr	f1, f1	! block 54
	fsub	f0, f0, f1	! block 54
	la	tmp, l.12664	
	flw	f1, 0(tmp)	! block 54
	fsub	f1, f1, f3	! block 54
	fsqr	f1, f1	! block 54
	fsub	f0, f0, f1	! block 54
	fisneg	t0, f0	! block 54
	bne	t0, zero, beq_else.18690	
	jal	zero, beq_cont.18691	
beq_else.18690:
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 56
beq_cont.18691:
	la	tmp, l.13918	
	flw	f1, 0(tmp)	! block 57
	fmul	f0, f1, f0	! block 57
	la	tmp, l.13919	
	flw	f1, 0(tmp)	! block 57
	finv	f1, f1	! block 57
	fmul	f0, f0, f1	! block 57
	la	t0, texture_color.2476	
	fsw	f0, 8(t0)	! block 57
	ret
beq_else.18681:
	ret
trace_reflections.2849:
	sw	t0, -4(sp)	! block 1
	fsw	f0, -8(sp)	! block 1
	fsw	f1, -12(sp)	! block 1
	sw	t1, -16(sp)	! block 1
loop.13981:
	lw	t0, -4(sp)	! block 2
	blt	t0, zero, bge_else.18692	
	la	t1, reflections.2490	
	lw	t0, -4(sp)	! block 3
	slli	t0, t0, 2	! block 3
	add	t0, t1, t0	! block 3
	lw	t0, 0(t0)	! block 3
	sw	t0, -20(sp)	! block 3
	lw	t0, -20(sp)	! block 3
	lw	t0, 4(t0)	! block 3
	sw	t0, -24(sp)	! block 3
	la	tmp, l.13770	
	flw	f0, 0(tmp)	! block 3
	la	t0, tmin.2472	
	fsw	f0, 0(t0)	! block 3
	la	t0, or_net.2469	
	lw	t1, 0(t0)	! block 3
	mv	t0, zero	! block 3
	lw	t2, -24(sp)	! block 3
	subi	sp, sp, 32	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, trace_or_matrix_fast.2827	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 32	! block 3
	la	t0, tmin.2472	
	flw	f1, 0(t0)	! block 3
	la	tmp, l.13457	
	flw	f0, 0(tmp)	! block 3
	fless	t0, f0, f1	! block 3
	bne	t0, zero, beq_else.18693	
	li	t1, 0	! block 5
	jal	zero, beq_cont.18694	
beq_else.18693:
	la	tmp, l.13830	
	flw	f0, 0(tmp)	! block 6
	fless	t1, f1, f0	! block 6
beq_cont.18694:
	li	t0, 0	! block 7
	bne	t1, zero, beq_else.18695	
	jal	zero, beq_cont.18696	
beq_else.18695:
	la	t1, intersected_object_id.2474	
	lw	t1, 0(t1)	! block 9
	slli	t2, t1, 2	! block 9
	la	t1, intsec_rectside.2471	
	lw	t1, 0(t1)	! block 9
	add	t2, t2, t1	! block 9
	lw	t1, -20(sp)	! block 9
	lw	t1, 0(t1)	! block 9
	bne	t2, t1, beq_else.18697	
	la	t1, or_net.2469	
	lw	t1, 0(t1)	! block 10
	subi	sp, sp, 32	! block 10
	sw	ra, 0(sp)	! block 10
	jal	ra, shadow_check_one_or_matrix.2802	! block 10
	lw	ra, 0(sp)	! block 10
	addi	sp, sp, 32	! block 10
	bne	t0, zero, beq_else.18699	
	lw	t0, -24(sp)	! block 12
	lw	t1, 0(t0)	! block 12
	la	t0, nvector.2475	
	flw	f0, 0(t0)	! block 12
	flw	f1, 0(t1)	! block 12
	fmul	f0, f0, f1	! block 12
	la	t0, nvector.2475	
	flw	f1, 4(t0)	! block 12
	flw	f2, 4(t1)	! block 12
	fmul	f1, f1, f2	! block 12
	fadd	f0, f0, f1	! block 12
	la	t0, nvector.2475	
	flw	f1, 8(t0)	! block 12
	flw	f2, 8(t1)	! block 12
	fmul	f1, f1, f2	! block 12
	fadd	f1, f0, f1	! block 12
	lw	t0, -20(sp)	! block 12
	flw	f4, 8(t0)	! block 12
	flw	f0, -8(sp)	! block 12
	fmul	f0, f0, f4	! block 12
	fmul	f3, f0, f1	! block 12
	lw	t0, -24(sp)	! block 12
	lw	t1, 0(t0)	! block 12
	lw	t0, -16(sp)	! block 12
	flw	f0, 0(t0)	! block 12
	flw	f1, 0(t1)	! block 12
	fmul	f0, f0, f1	! block 12
	lw	t0, -16(sp)	! block 12
	flw	f1, 4(t0)	! block 12
	flw	f2, 4(t1)	! block 12
	fmul	f1, f1, f2	! block 12
	fadd	f0, f0, f1	! block 12
	lw	t0, -16(sp)	! block 12
	flw	f1, 8(t0)	! block 12
	flw	f2, 8(t1)	! block 12
	fmul	f1, f1, f2	! block 12
	fadd	f0, f0, f1	! block 12
	fmul	f2, f0, f4	! block 12
	fispos	t0, f3	! block 12
	bne	t0, zero, beq_else.18701	
	jal	zero, beq_cont.18702	
beq_else.18701:
	la	t0, rgb.2478	
	flw	f0, 0(t0)	! block 15
	la	t0, texture_color.2476	
	flw	f1, 0(t0)	! block 15
	fmul	f1, f1, f3	! block 15
	fadd	f0, f0, f1	! block 15
	la	t0, rgb.2478	
	fsw	f0, 0(t0)	! block 15
	la	t0, rgb.2478	
	flw	f0, 4(t0)	! block 15
	la	t0, texture_color.2476	
	flw	f1, 4(t0)	! block 15
	fmul	f1, f1, f3	! block 15
	fadd	f0, f0, f1	! block 15
	la	t0, rgb.2478	
	fsw	f0, 4(t0)	! block 15
	la	t0, rgb.2478	
	flw	f0, 8(t0)	! block 15
	la	t0, texture_color.2476	
	flw	f1, 8(t0)	! block 15
	fmul	f1, f1, f3	! block 15
	fadd	f0, f0, f1	! block 15
	la	t0, rgb.2478	
	fsw	f0, 8(t0)	! block 15
beq_cont.18702:
	fispos	t0, f2	! block 16
	bne	t0, zero, beq_else.18703	
	jal	zero, beq_cont.18704	
beq_else.18703:
	fsqr	f0, f2	! block 18
	fsqr	f1, f0	! block 18
	flw	f0, -12(sp)	! block 18
	fmul	f1, f1, f0	! block 18
	la	t0, rgb.2478	
	flw	f0, 0(t0)	! block 18
	fadd	f0, f0, f1	! block 18
	la	t0, rgb.2478	
	fsw	f0, 0(t0)	! block 18
	la	t0, rgb.2478	
	flw	f0, 4(t0)	! block 18
	fadd	f0, f0, f1	! block 18
	la	t0, rgb.2478	
	fsw	f0, 4(t0)	! block 18
	la	t0, rgb.2478	
	flw	f0, 8(t0)	! block 18
	fadd	f0, f0, f1	! block 18
	la	t0, rgb.2478	
	fsw	f0, 8(t0)	! block 18
beq_cont.18704:
	jal	zero, beq_cont.18700	
beq_else.18699:
beq_cont.18700:
	jal	zero, beq_cont.18698	
beq_else.18697:
beq_cont.18698:
beq_cont.18696:
	lw	t0, -4(sp)	! block 22
	subi	t0, t0, 1	! block 22
	flw	f0, -8(sp)	! block 22
	flw	f1, -12(sp)	! block 22
	lw	t1, -16(sp)	! block 22
	sw	t0, -4(sp)	! block 22
	fsw	f0, -8(sp)	! block 22
	fsw	f1, -12(sp)	! block 22
	sw	t1, -16(sp)	! block 22
	beq zero, zero, 	loop.13981
bge_else.18692:
	ret
trace_ray.2854:
	sw	t0, -4(sp)	! block 1
	fsw	f0, -8(sp)	! block 1
	sw	t1, -12(sp)	! block 1
	sw	t2, -16(sp)	! block 1
	fsw	f1, -20(sp)	! block 1
loop.14050:
	li	t1, 4	! block 2
	lw	t0, -4(sp)	! block 2
	blt	t1, t0, bge_else.18705	
	lw	t0, -16(sp)	! block 3
	lw	t0, 8(t0)	! block 3
	sw	t0, -24(sp)	! block 3
	la	tmp, l.13770	
	flw	f0, 0(tmp)	! block 3
	la	t0, tmin.2472	
	fsw	f0, 0(t0)	! block 3
	la	t0, or_net.2469	
	lw	t1, 0(t0)	! block 3
	mv	t0, zero	! block 3
	lw	t2, -12(sp)	! block 3
	subi	sp, sp, 32	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, trace_or_matrix.2813	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 32	! block 3
	la	t0, tmin.2472	
	flw	f1, 0(t0)	! block 3
	la	tmp, l.13457	
	flw	f0, 0(tmp)	! block 3
	fless	t0, f0, f1	! block 3
	bne	t0, zero, beq_else.18706	
	li	t0, 0	! block 5
	jal	zero, beq_cont.18707	
beq_else.18706:
	la	tmp, l.13830	
	flw	f0, 0(tmp)	! block 6
	fless	t0, f1, f0	! block 6
beq_cont.18707:
	bne	t0, zero, beq_else.18708	
	li	t1, -1	! block 8
	lw	t0, -4(sp)	! block 8
	slli	t2, t0, 2	! block 8
	lw	t0, -24(sp)	! block 8
	add	t0, t0, t2	! block 8
	sw	t1, 0(t0)	! block 8
	lw	t0, -4(sp)	! block 8
	bne	t0, zero, beq_else.18709	
	ret
beq_else.18709:
	lw	t0, -12(sp)	! block 11
	flw	f0, 0(t0)	! block 11
	la	t0, light.2466	
	flw	f1, 0(t0)	! block 11
	fmul	f0, f0, f1	! block 11
	lw	t0, -12(sp)	! block 11
	flw	f1, 4(t0)	! block 11
	la	t0, light.2466	
	flw	f2, 4(t0)	! block 11
	fmul	f1, f1, f2	! block 11
	fadd	f0, f0, f1	! block 11
	lw	t0, -12(sp)	! block 11
	flw	f1, 8(t0)	! block 11
	la	t0, light.2466	
	flw	f2, 8(t0)	! block 11
	fmul	f1, f1, f2	! block 11
	fadd	f0, f0, f1	! block 11
	fneg	f1, f0	! block 11
	fispos	t0, f1	! block 11
	bne	t0, zero, beq_else.18710	
	ret
beq_else.18710:
	fsqr	f0, f1	! block 13
	fmul	f1, f0, f1	! block 13
	flw	f0, -8(sp)	! block 13
	fmul	f0, f1, f0	! block 13
	la	t0, beam.2467	
	flw	f1, 0(t0)	! block 13
	fmul	f1, f0, f1	! block 13
	la	t0, rgb.2478	
	flw	f0, 0(t0)	! block 13
	fadd	f0, f0, f1	! block 13
	la	t0, rgb.2478	
	fsw	f0, 0(t0)	! block 13
	la	t0, rgb.2478	
	flw	f0, 4(t0)	! block 13
	fadd	f0, f0, f1	! block 13
	la	t0, rgb.2478	
	fsw	f0, 4(t0)	! block 13
	la	t0, rgb.2478	
	flw	f0, 8(t0)	! block 13
	fadd	f0, f0, f1	! block 13
	la	t0, rgb.2478	
	fsw	f0, 8(t0)	! block 13
	ret
beq_else.18708:
	la	t0, intersected_object_id.2474	
	lw	t0, 0(t0)	! block 9
	sw	t0, -28(sp)	! block 9
	la	t1, objects.2463	
	lw	t0, -28(sp)	! block 9
	slli	t0, t0, 2	! block 9
	add	t0, t1, t0	! block 9
	lw	t0, 0(t0)	! block 9
	sw	t0, -32(sp)	! block 9
	lw	t0, -32(sp)	! block 9
	lw	t0, 8(t0)	! block 9
	sw	t0, -36(sp)	! block 9
	lw	t0, -32(sp)	! block 9
	lw	t0, 28(t0)	! block 9
	flw	f1, 0(t0)	! block 9
	flw	f0, -8(sp)	! block 9
	fmul	f0, f1, f0	! block 9
	fsw	f0, -40(sp)	! block 9
	lw	t0, -32(sp)	! block 9
	lw	t1, 4(t0)	! block 9
	li	t0, 1	! block 9
	bne	t1, t0, beq_else.18711	
	la	t0, intsec_rectside.2471	
	lw	t1, 0(t0)	! block 14
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 14
	la	t0, nvector.2475	
	fsw	f0, 0(t0)	! block 14
	la	t0, nvector.2475	
	fsw	f0, 4(t0)	! block 14
	la	t0, nvector.2475	
	fsw	f0, 8(t0)	! block 14
	subi	t1, t1, 1	! block 14
	slli	t2, t1, 2	! block 14
	lw	t0, -12(sp)	! block 14
	add	t0, t0, t2	! block 14
	flw	f0, 0(t0)	! block 14
	fiszero	t0, f0	! block 14
	bne	t0, zero, beq_else.18713	
	fispos	t0, f0	! block 16
	bne	t0, zero, beq_else.18715	
	la	tmp, l.12710	
	flw	f0, 0(tmp)	! block 18
	jal	zero, beq_cont.18716	
beq_else.18715:
	la	tmp, l.12659	
	flw	f0, 0(tmp)	! block 19
beq_cont.18716:
	jal	zero, beq_cont.18714	
beq_else.18713:
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 17
beq_cont.18714:
	fneg	f0, f0	! block 21
	la	t0, nvector.2475	
	slli	t1, t1, 2	! block 21
	add	t0, t0, t1	! block 21
	fsw	f0, 0(t0)	! block 21
	jal	zero, beq_cont.18712	
beq_else.18711:
	li	t0, 2	! block 15
	bne	t1, t0, beq_else.18717	
	lw	t0, -32(sp)	! block 22
	lw	t0, 16(t0)	! block 22
	flw	f0, 0(t0)	! block 22
	fneg	f0, f0	! block 22
	la	t0, nvector.2475	
	fsw	f0, 0(t0)	! block 22
	lw	t0, -32(sp)	! block 22
	lw	t0, 16(t0)	! block 22
	flw	f0, 4(t0)	! block 22
	fneg	f0, f0	! block 22
	la	t0, nvector.2475	
	fsw	f0, 4(t0)	! block 22
	lw	t0, -32(sp)	! block 22
	lw	t0, 16(t0)	! block 22
	flw	f0, 8(t0)	! block 22
	fneg	f0, f0	! block 22
	la	t0, nvector.2475	
	fsw	f0, 8(t0)	! block 22
	jal	zero, beq_cont.18718	
beq_else.18717:
	lw	t0, -32(sp)	! block 23
	subi	sp, sp, 48	! block 23
	sw	ra, 0(sp)	! block 23
	jal	ra, get_nvector_second.2837	! block 23
	lw	ra, 0(sp)	! block 23
	addi	sp, sp, 48	! block 23
beq_cont.18718:
beq_cont.18712:
	la	t0, intersection_point.2473	
	flw	f0, 0(t0)	! block 25
	la	t0, startp.2482	
	fsw	f0, 0(t0)	! block 25
	la	t0, intersection_point.2473	
	flw	f0, 4(t0)	! block 25
	la	t0, startp.2482	
	fsw	f0, 4(t0)	! block 25
	la	t0, intersection_point.2473	
	flw	f0, 8(t0)	! block 25
	la	t0, startp.2482	
	fsw	f0, 8(t0)	! block 25
	la	t1, intersection_point.2473	
	lw	t0, -32(sp)	! block 25
	subi	sp, sp, 48	! block 25
	sw	ra, 0(sp)	! block 25
	jal	ra, utexture.2842	! block 25
	lw	ra, 0(sp)	! block 25
	addi	sp, sp, 48	! block 25
	lw	t0, -28(sp)	! block 25
	slli	t0, t0, 2	! block 25
	la	t1, intsec_rectside.2471	
	lw	t1, 0(t1)	! block 25
	add	t1, t0, t1	! block 25
	lw	t0, -4(sp)	! block 25
	slli	t2, t0, 2	! block 25
	lw	t0, -24(sp)	! block 25
	add	t0, t0, t2	! block 25
	sw	t1, 0(t0)	! block 25
	lw	t0, -16(sp)	! block 25
	lw	t1, 4(t0)	! block 25
	lw	t0, -4(sp)	! block 25
	slli	t0, t0, 2	! block 25
	add	t0, t1, t0	! block 25
	lw	t1, 0(t0)	! block 25
	la	t0, intersection_point.2473	
	flw	f0, 0(t0)	! block 25
	fsw	f0, 0(t1)	! block 25
	la	t0, intersection_point.2473	
	flw	f0, 4(t0)	! block 25
	fsw	f0, 4(t1)	! block 25
	la	t0, intersection_point.2473	
	flw	f0, 8(t0)	! block 25
	fsw	f0, 8(t1)	! block 25
	lw	t0, -16(sp)	! block 25
	lw	t1, 12(t0)	! block 25
	lw	t0, -32(sp)	! block 25
	lw	t0, 28(t0)	! block 25
	flw	f0, 0(t0)	! block 25
	la	tmp, l.12664	
	flw	f1, 0(tmp)	! block 25
	fless	t0, f0, f1	! block 25
	li	t2, 0	! block 25
	bne	t0, zero, beq_else.18719	
	li	t2, 1	! block 26
	lw	t0, -4(sp)	! block 26
	slli	t0, t0, 2	! block 26
	add	t0, t1, t0	! block 26
	sw	t2, 0(t0)	! block 26
	lw	t0, -16(sp)	! block 26
	lw	t1, 16(t0)	! block 26
	lw	t0, -4(sp)	! block 26
	slli	t0, t0, 2	! block 26
	add	t0, t1, t0	! block 26
	lw	t2, 0(t0)	! block 26
	la	t0, texture_color.2476	
	flw	f0, 0(t0)	! block 26
	fsw	f0, 0(t2)	! block 26
	la	t0, texture_color.2476	
	flw	f0, 4(t0)	! block 26
	fsw	f0, 4(t2)	! block 26
	la	t0, texture_color.2476	
	flw	f0, 8(t0)	! block 26
	fsw	f0, 8(t2)	! block 26
	lw	t0, -4(sp)	! block 26
	slli	t0, t0, 2	! block 26
	add	t0, t1, t0	! block 26
	lw	t0, 0(t0)	! block 26
	la	tmp, l.14128	
	flw	f1, 0(tmp)	! block 26
	flw	f0, -40(sp)	! block 26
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
	lw	t0, -16(sp)	! block 26
	lw	t1, 28(t0)	! block 26
	lw	t0, -4(sp)	! block 26
	slli	t0, t0, 2	! block 26
	add	t0, t1, t0	! block 26
	lw	t1, 0(t0)	! block 26
	la	t0, nvector.2475	
	flw	f0, 0(t0)	! block 26
	fsw	f0, 0(t1)	! block 26
	la	t0, nvector.2475	
	flw	f0, 4(t0)	! block 26
	fsw	f0, 4(t1)	! block 26
	la	t0, nvector.2475	
	flw	f0, 8(t0)	! block 26
	fsw	f0, 8(t1)	! block 26
	jal	zero, beq_cont.18720	
beq_else.18719:
	lw	t0, -4(sp)	! block 27
	slli	t0, t0, 2	! block 27
	add	t0, t1, t0	! block 27
	sw	t2, 0(t0)	! block 27
beq_cont.18720:
	la	tmp, l.14145	
	flw	f5, 0(tmp)	! block 28
	lw	t0, -12(sp)	! block 28
	flw	f1, 0(t0)	! block 28
	la	t0, nvector.2475	
	flw	f0, 0(t0)	! block 28
	fmul	f2, f1, f0	! block 28
	lw	t0, -12(sp)	! block 28
	flw	f3, 4(t0)	! block 28
	la	t0, nvector.2475	
	flw	f4, 4(t0)	! block 28
	fmul	f3, f3, f4	! block 28
	fadd	f2, f2, f3	! block 28
	lw	t0, -12(sp)	! block 28
	flw	f3, 8(t0)	! block 28
	la	t0, nvector.2475	
	flw	f4, 8(t0)	! block 28
	fmul	f3, f3, f4	! block 28
	fadd	f2, f2, f3	! block 28
	fmul	f2, f5, f2	! block 28
	fmul	f0, f0, f2	! block 28
	fadd	f0, f0, f1	! block 28
	lw	t0, -12(sp)	! block 28
	fsw	f0, 0(t0)	! block 28
	lw	t0, -12(sp)	! block 28
	flw	f0, 4(t0)	! block 28
	la	t0, nvector.2475	
	flw	f1, 4(t0)	! block 28
	fmul	f1, f1, f2	! block 28
	fadd	f0, f0, f1	! block 28
	lw	t0, -12(sp)	! block 28
	fsw	f0, 4(t0)	! block 28
	lw	t0, -12(sp)	! block 28
	flw	f0, 8(t0)	! block 28
	la	t0, nvector.2475	
	flw	f1, 8(t0)	! block 28
	fmul	f1, f1, f2	! block 28
	fadd	f0, f0, f1	! block 28
	lw	t0, -12(sp)	! block 28
	fsw	f0, 8(t0)	! block 28
	lw	t0, -32(sp)	! block 28
	lw	t0, 28(t0)	! block 28
	flw	f1, 4(t0)	! block 28
	flw	f0, -8(sp)	! block 28
	fmul	f0, f1, f0	! block 28
	fsw	f0, -44(sp)	! block 28
	la	t0, or_net.2469	
	lw	t1, 0(t0)	! block 28
	mv	t0, zero	! block 28
	subi	sp, sp, 48	! block 28
	sw	ra, 0(sp)	! block 28
	jal	ra, shadow_check_one_or_matrix.2802	! block 28
	lw	ra, 0(sp)	! block 28
	addi	sp, sp, 48	! block 28
	bne	t0, zero, beq_else.18721	
	la	t0, nvector.2475	
	flw	f0, 0(t0)	! block 29
	la	t0, light.2466	
	flw	f1, 0(t0)	! block 29
	fmul	f0, f0, f1	! block 29
	la	t0, nvector.2475	
	flw	f1, 4(t0)	! block 29
	la	t0, light.2466	
	flw	f2, 4(t0)	! block 29
	fmul	f1, f1, f2	! block 29
	fadd	f0, f0, f1	! block 29
	la	t0, nvector.2475	
	flw	f1, 8(t0)	! block 29
	la	t0, light.2466	
	flw	f2, 8(t0)	! block 29
	fmul	f1, f1, f2	! block 29
	fadd	f0, f0, f1	! block 29
	fneg	f1, f0	! block 29
	flw	f0, -40(sp)	! block 29
	fmul	f3, f1, f0	! block 29
	lw	t0, -12(sp)	! block 29
	flw	f0, 0(t0)	! block 29
	la	t0, light.2466	
	flw	f1, 0(t0)	! block 29
	fmul	f0, f0, f1	! block 29
	lw	t0, -12(sp)	! block 29
	flw	f1, 4(t0)	! block 29
	la	t0, light.2466	
	flw	f2, 4(t0)	! block 29
	fmul	f1, f1, f2	! block 29
	fadd	f0, f0, f1	! block 29
	lw	t0, -12(sp)	! block 29
	flw	f1, 8(t0)	! block 29
	la	t0, light.2466	
	flw	f2, 8(t0)	! block 29
	fmul	f1, f1, f2	! block 29
	fadd	f0, f0, f1	! block 29
	fneg	f2, f0	! block 29
	fispos	t0, f3	! block 29
	bne	t0, zero, beq_else.18723	
	jal	zero, beq_cont.18724	
beq_else.18723:
	la	t0, rgb.2478	
	flw	f0, 0(t0)	! block 32
	la	t0, texture_color.2476	
	flw	f1, 0(t0)	! block 32
	fmul	f1, f1, f3	! block 32
	fadd	f0, f0, f1	! block 32
	la	t0, rgb.2478	
	fsw	f0, 0(t0)	! block 32
	la	t0, rgb.2478	
	flw	f0, 4(t0)	! block 32
	la	t0, texture_color.2476	
	flw	f1, 4(t0)	! block 32
	fmul	f1, f1, f3	! block 32
	fadd	f0, f0, f1	! block 32
	la	t0, rgb.2478	
	fsw	f0, 4(t0)	! block 32
	la	t0, rgb.2478	
	flw	f0, 8(t0)	! block 32
	la	t0, texture_color.2476	
	flw	f1, 8(t0)	! block 32
	fmul	f1, f1, f3	! block 32
	fadd	f0, f0, f1	! block 32
	la	t0, rgb.2478	
	fsw	f0, 8(t0)	! block 32
beq_cont.18724:
	fispos	t0, f2	! block 33
	bne	t0, zero, beq_else.18725	
	jal	zero, beq_cont.18726	
beq_else.18725:
	fsqr	f0, f2	! block 35
	fsqr	f1, f0	! block 35
	flw	f0, -44(sp)	! block 35
	fmul	f1, f1, f0	! block 35
	la	t0, rgb.2478	
	flw	f0, 0(t0)	! block 35
	fadd	f0, f0, f1	! block 35
	la	t0, rgb.2478	
	fsw	f0, 0(t0)	! block 35
	la	t0, rgb.2478	
	flw	f0, 4(t0)	! block 35
	fadd	f0, f0, f1	! block 35
	la	t0, rgb.2478	
	fsw	f0, 4(t0)	! block 35
	la	t0, rgb.2478	
	flw	f0, 8(t0)	! block 35
	fadd	f0, f0, f1	! block 35
	la	t0, rgb.2478	
	fsw	f0, 8(t0)	! block 35
beq_cont.18726:
	jal	zero, beq_cont.18722	
beq_else.18721:
beq_cont.18722:
	la	t0, intersection_point.2473	
	flw	f0, 0(t0)	! block 37
	la	t0, startp_fast.2483	
	fsw	f0, 0(t0)	! block 37
	la	t0, intersection_point.2473	
	flw	f0, 4(t0)	! block 37
	la	t0, startp_fast.2483	
	fsw	f0, 4(t0)	! block 37
	la	t0, intersection_point.2473	
	flw	f0, 8(t0)	! block 37
	la	t0, startp_fast.2483	
	fsw	f0, 8(t0)	! block 37
	la	t0, n_objects.2462	
	lw	t0, 0(t0)	! block 37
	subi	t1, t0, 1	! block 37
	la	t0, intersection_point.2473	
	subi	sp, sp, 48	! block 37
	sw	ra, 0(sp)	! block 37
	jal	ra, setup_startp_constants.2765	! block 37
	lw	ra, 0(sp)	! block 37
	addi	sp, sp, 48	! block 37
	la	t0, n_reflections.2491	
	lw	t0, 0(t0)	! block 37
	subi	t0, t0, 1	! block 37
	lw	t1, -12(sp)	! block 37
	flw	f0, -40(sp)	! block 37
	flw	f1, -44(sp)	! block 37
	subi	sp, sp, 48	! block 37
	sw	ra, 0(sp)	! block 37
	jal	ra, trace_reflections.2849	! block 37
	lw	ra, 0(sp)	! block 37
	addi	sp, sp, 48	! block 37
	la	tmp, l.14243	
	flw	f1, 0(tmp)	! block 37
	flw	f0, -8(sp)	! block 37
	fless	t0, f1, f0	! block 37
	bne	t0, zero, beq_else.18727	
	ret
beq_else.18727:
	li	t1, 4	! block 39
	lw	t0, -4(sp)	! block 39
	blt	t0, t1, bge_else.18728	
	jal	zero, bge_cont.18729	
bge_else.18728:
	lw	t0, -4(sp)	! block 41
	addi	t0, t0, 1	! block 41
	li	t1, -1	! block 41
	slli	t2, t0, 2	! block 41
	lw	t0, -24(sp)	! block 41
	add	t0, t0, t2	! block 41
	sw	t1, 0(t0)	! block 41
bge_cont.18729:
	li	t1, 2	! block 42
	lw	t0, -36(sp)	! block 42
	bne	t0, t1, beq_else.18730	
	la	tmp, l.12659	
	flw	f0, 0(tmp)	! block 43
	lw	t0, -32(sp)	! block 43
	lw	t0, 28(t0)	! block 43
	flw	f1, 0(t0)	! block 43
	fsub	f1, f0, f1	! block 43
	flw	f0, -8(sp)	! block 43
	fmul	f1, f1, f0	! block 43
	lw	t0, -4(sp)	! block 43
	addi	t0, t0, 1	! block 43
	la	t1, tmin.2472	
	flw	f2, 0(t1)	! block 43
	flw	f0, -20(sp)	! block 43
	fadd	f0, f2, f0	! block 43
	lw	t1, -12(sp)	! block 43
	lw	t2, -16(sp)	! block 43
	sw	t0, -4(sp)	! block 43
	fsw	f1, -8(sp)	! block 43
	sw	t1, -12(sp)	! block 43
	sw	t2, -16(sp)	! block 43
	fsw	f0, -20(sp)	! block 43
	beq zero, zero, 	loop.14050
beq_else.18730:
	ret
bge_else.18705:
	ret
trace_diffuse_ray.2860:
	sw	t0, -4(sp)	! block 1
	fsw	f0, -8(sp)	! block 1
	la	tmp, l.13770	
	flw	f0, 0(tmp)	! block 1
	la	t0, tmin.2472	
	fsw	f0, 0(t0)	! block 1
	la	t0, or_net.2469	
	lw	t1, 0(t0)	! block 1
	mv	t0, zero	! block 1
	lw	t2, -4(sp)	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, trace_or_matrix_fast.2827	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	la	t0, tmin.2472	
	flw	f1, 0(t0)	! block 1
	la	tmp, l.13457	
	flw	f0, 0(tmp)	! block 1
	fless	t0, f0, f1	! block 1
	bne	t0, zero, beq_else.18731	
	li	t0, 0	! block 2
	jal	zero, beq_cont.18732	
beq_else.18731:
	la	tmp, l.13830	
	flw	f0, 0(tmp)	! block 3
	fless	t0, f1, f0	! block 3
beq_cont.18732:
	bne	t0, zero, beq_else.18733	
	ret
beq_else.18733:
	la	t0, intersected_object_id.2474	
	lw	t0, 0(t0)	! block 6
	la	t1, objects.2463	
	slli	t0, t0, 2	! block 6
	add	t0, t1, t0	! block 6
	lw	t0, 0(t0)	! block 6
	sw	t0, -12(sp)	! block 6
	lw	t0, -4(sp)	! block 6
	lw	t2, 0(t0)	! block 6
	lw	t0, -12(sp)	! block 6
	lw	t1, 4(t0)	! block 6
	li	t0, 1	! block 6
	bne	t1, t0, beq_else.18734	
	la	t0, intsec_rectside.2471	
	lw	t1, 0(t0)	! block 7
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 7
	la	t0, nvector.2475	
	fsw	f0, 0(t0)	! block 7
	la	t0, nvector.2475	
	fsw	f0, 4(t0)	! block 7
	la	t0, nvector.2475	
	fsw	f0, 8(t0)	! block 7
	subi	t1, t1, 1	! block 7
	slli	t0, t1, 2	! block 7
	add	t0, t2, t0	! block 7
	flw	f0, 0(t0)	! block 7
	fiszero	t0, f0	! block 7
	bne	t0, zero, beq_else.18736	
	fispos	t0, f0	! block 9
	bne	t0, zero, beq_else.18738	
	la	tmp, l.12710	
	flw	f0, 0(tmp)	! block 11
	jal	zero, beq_cont.18739	
beq_else.18738:
	la	tmp, l.12659	
	flw	f0, 0(tmp)	! block 12
beq_cont.18739:
	jal	zero, beq_cont.18737	
beq_else.18736:
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 10
beq_cont.18737:
	fneg	f0, f0	! block 14
	la	t0, nvector.2475	
	slli	t1, t1, 2	! block 14
	add	t0, t0, t1	! block 14
	fsw	f0, 0(t0)	! block 14
	jal	zero, beq_cont.18735	
beq_else.18734:
	li	t0, 2	! block 8
	bne	t1, t0, beq_else.18740	
	lw	t0, -12(sp)	! block 15
	lw	t0, 16(t0)	! block 15
	flw	f0, 0(t0)	! block 15
	fneg	f0, f0	! block 15
	la	t0, nvector.2475	
	fsw	f0, 0(t0)	! block 15
	lw	t0, -12(sp)	! block 15
	lw	t0, 16(t0)	! block 15
	flw	f0, 4(t0)	! block 15
	fneg	f0, f0	! block 15
	la	t0, nvector.2475	
	fsw	f0, 4(t0)	! block 15
	lw	t0, -12(sp)	! block 15
	lw	t0, 16(t0)	! block 15
	flw	f0, 8(t0)	! block 15
	fneg	f0, f0	! block 15
	la	t0, nvector.2475	
	fsw	f0, 8(t0)	! block 15
	jal	zero, beq_cont.18741	
beq_else.18740:
	lw	t0, -12(sp)	! block 16
	subi	sp, sp, 16	! block 16
	sw	ra, 0(sp)	! block 16
	jal	ra, get_nvector_second.2837	! block 16
	lw	ra, 0(sp)	! block 16
	addi	sp, sp, 16	! block 16
beq_cont.18741:
beq_cont.18735:
	la	t1, intersection_point.2473	
	lw	t0, -12(sp)	! block 18
	subi	sp, sp, 16	! block 18
	sw	ra, 0(sp)	! block 18
	jal	ra, utexture.2842	! block 18
	lw	ra, 0(sp)	! block 18
	addi	sp, sp, 16	! block 18
	la	t0, or_net.2469	
	lw	t1, 0(t0)	! block 18
	mv	t0, zero	! block 18
	subi	sp, sp, 16	! block 18
	sw	ra, 0(sp)	! block 18
	jal	ra, shadow_check_one_or_matrix.2802	! block 18
	lw	ra, 0(sp)	! block 18
	addi	sp, sp, 16	! block 18
	bne	t0, zero, beq_else.18742	
	la	t0, nvector.2475	
	flw	f0, 0(t0)	! block 19
	la	t0, light.2466	
	flw	f1, 0(t0)	! block 19
	fmul	f0, f0, f1	! block 19
	la	t0, nvector.2475	
	flw	f1, 4(t0)	! block 19
	la	t0, light.2466	
	flw	f2, 4(t0)	! block 19
	fmul	f1, f1, f2	! block 19
	fadd	f0, f0, f1	! block 19
	la	t0, nvector.2475	
	flw	f1, 8(t0)	! block 19
	la	t0, light.2466	
	flw	f2, 8(t0)	! block 19
	fmul	f1, f1, f2	! block 19
	fadd	f0, f0, f1	! block 19
	fneg	f0, f0	! block 19
	fispos	t0, f0	! block 19
	bne	t0, zero, beq_else.18743	
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 21
	jal	zero, beq_cont.18744	
beq_else.18743:
beq_cont.18744:
	flw	f1, -8(sp)	! block 23
	fmul	f0, f0, f1	! block 23
	lw	t0, -12(sp)	! block 23
	lw	t0, 28(t0)	! block 23
	flw	f1, 0(t0)	! block 23
	fmul	f2, f0, f1	! block 23
	la	t0, diffuse_ray.2477	
	flw	f0, 0(t0)	! block 23
	la	t0, texture_color.2476	
	flw	f1, 0(t0)	! block 23
	fmul	f1, f1, f2	! block 23
	fadd	f0, f0, f1	! block 23
	la	t0, diffuse_ray.2477	
	fsw	f0, 0(t0)	! block 23
	la	t0, diffuse_ray.2477	
	flw	f0, 4(t0)	! block 23
	la	t0, texture_color.2476	
	flw	f1, 4(t0)	! block 23
	fmul	f1, f1, f2	! block 23
	fadd	f0, f0, f1	! block 23
	la	t0, diffuse_ray.2477	
	fsw	f0, 4(t0)	! block 23
	la	t0, diffuse_ray.2477	
	flw	f0, 8(t0)	! block 23
	la	t0, texture_color.2476	
	flw	f1, 8(t0)	! block 23
	fmul	f1, f1, f2	! block 23
	fadd	f0, f0, f1	! block 23
	la	t0, diffuse_ray.2477	
	fsw	f0, 8(t0)	! block 23
	ret
beq_else.18742:
	ret
iter_trace_diffuse_rays.2863:
	sw	t0, -4(sp)	! block 1
	sw	t1, -8(sp)	! block 1
	sw	t2, -12(sp)	! block 1
	sw	t3, -16(sp)	! block 1
loop.14349:
	lw	t0, -16(sp)	! block 2
	blt	t0, zero, bge_else.18745	
	lw	t0, -16(sp)	! block 3
	slli	t1, t0, 2	! block 3
	lw	t0, -4(sp)	! block 3
	add	t0, t0, t1	! block 3
	lw	t0, 0(t0)	! block 3
	lw	t1, 0(t0)	! block 3
	flw	f0, 0(t1)	! block 3
	lw	t0, -8(sp)	! block 3
	flw	f1, 0(t0)	! block 3
	fmul	f0, f0, f1	! block 3
	flw	f1, 4(t1)	! block 3
	lw	t0, -8(sp)	! block 3
	flw	f2, 4(t0)	! block 3
	fmul	f1, f1, f2	! block 3
	fadd	f0, f0, f1	! block 3
	flw	f1, 8(t1)	! block 3
	lw	t0, -8(sp)	! block 3
	flw	f2, 8(t0)	! block 3
	fmul	f1, f1, f2	! block 3
	fadd	f1, f0, f1	! block 3
	fisneg	t0, f1	! block 3
	bne	t0, zero, beq_else.18746	
	lw	t0, -16(sp)	! block 5
	slli	t1, t0, 2	! block 5
	lw	t0, -4(sp)	! block 5
	add	t0, t0, t1	! block 5
	lw	t0, 0(t0)	! block 5
	sw	t0, -20(sp)	! block 5
	la	tmp, l.14406	
	flw	f0, 0(tmp)	! block 5
	finv	f0, f0	! block 5
	fmul	f0, f1, f0	! block 5
	fsw	f0, -24(sp)	! block 5
	lw	t0, -20(sp)	! block 5
	subi	sp, sp, 32	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, judge_intersection_fast.2831	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 32	! block 5
	bne	t0, zero, beq_else.18748	
	jal	zero, beq_cont.18749	
beq_else.18748:
	la	t0, intersected_object_id.2474	
	lw	t0, 0(t0)	! block 8
	la	t1, objects.2463	
	slli	t0, t0, 2	! block 8
	add	t0, t1, t0	! block 8
	lw	t0, 0(t0)	! block 8
	sw	t0, -28(sp)	! block 8
	lw	t0, -20(sp)	! block 8
	lw	t1, 0(t0)	! block 8
	lw	t0, -28(sp)	! block 8
	subi	sp, sp, 32	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, get_nvector.2839	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 32	! block 8
	la	t1, intersection_point.2473	
	lw	t0, -28(sp)	! block 8
	subi	sp, sp, 32	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, utexture.2842	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 32	! block 8
	la	t0, or_net.2469	
	lw	t1, 0(t0)	! block 8
	mv	t0, zero	! block 8
	subi	sp, sp, 32	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, shadow_check_one_or_matrix.2802	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 32	! block 8
	bne	t0, zero, beq_else.18750	
	la	t0, nvector.2475	
	flw	f0, 0(t0)	! block 9
	la	t0, light.2466	
	flw	f1, 0(t0)	! block 9
	fmul	f0, f0, f1	! block 9
	la	t0, nvector.2475	
	flw	f1, 4(t0)	! block 9
	la	t0, light.2466	
	flw	f2, 4(t0)	! block 9
	fmul	f1, f1, f2	! block 9
	fadd	f0, f0, f1	! block 9
	la	t0, nvector.2475	
	flw	f1, 8(t0)	! block 9
	la	t0, light.2466	
	flw	f2, 8(t0)	! block 9
	fmul	f1, f1, f2	! block 9
	fadd	f0, f0, f1	! block 9
	fneg	f0, f0	! block 9
	fispos	t0, f0	! block 9
	bne	t0, zero, beq_else.18752	
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 11
	jal	zero, beq_cont.18753	
beq_else.18752:
beq_cont.18753:
	flw	f1, -24(sp)	! block 13
	fmul	f0, f1, f0	! block 13
	lw	t0, -28(sp)	! block 13
	lw	t0, 28(t0)	! block 13
	flw	f1, 0(t0)	! block 13
	fmul	f2, f0, f1	! block 13
	la	t0, diffuse_ray.2477	
	flw	f0, 0(t0)	! block 13
	la	t0, texture_color.2476	
	flw	f1, 0(t0)	! block 13
	fmul	f1, f1, f2	! block 13
	fadd	f0, f0, f1	! block 13
	la	t0, diffuse_ray.2477	
	fsw	f0, 0(t0)	! block 13
	la	t0, diffuse_ray.2477	
	flw	f0, 4(t0)	! block 13
	la	t0, texture_color.2476	
	flw	f1, 4(t0)	! block 13
	fmul	f1, f1, f2	! block 13
	fadd	f0, f0, f1	! block 13
	la	t0, diffuse_ray.2477	
	fsw	f0, 4(t0)	! block 13
	la	t0, diffuse_ray.2477	
	flw	f0, 8(t0)	! block 13
	la	t0, texture_color.2476	
	flw	f1, 8(t0)	! block 13
	fmul	f1, f1, f2	! block 13
	fadd	f0, f0, f1	! block 13
	la	t0, diffuse_ray.2477	
	fsw	f0, 8(t0)	! block 13
	jal	zero, beq_cont.18751	
beq_else.18750:
beq_cont.18751:
beq_cont.18749:
	jal	zero, beq_cont.18747	
beq_else.18746:
	lw	t0, -16(sp)	! block 6
	addi	t0, t0, 1	! block 6
	slli	t1, t0, 2	! block 6
	lw	t0, -4(sp)	! block 6
	add	t0, t0, t1	! block 6
	lw	t0, 0(t0)	! block 6
	sw	t0, -32(sp)	! block 6
	la	tmp, l.14358	
	flw	f0, 0(tmp)	! block 6
	finv	f0, f0	! block 6
	fmul	f0, f1, f0	! block 6
	fsw	f0, -36(sp)	! block 6
	lw	t0, -32(sp)	! block 6
	subi	sp, sp, 40	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, judge_intersection_fast.2831	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 40	! block 6
	bne	t0, zero, beq_else.18754	
	jal	zero, beq_cont.18755	
beq_else.18754:
	la	t0, intersected_object_id.2474	
	lw	t0, 0(t0)	! block 17
	la	t1, objects.2463	
	slli	t0, t0, 2	! block 17
	add	t0, t1, t0	! block 17
	lw	t0, 0(t0)	! block 17
	sw	t0, -40(sp)	! block 17
	lw	t0, -32(sp)	! block 17
	lw	t1, 0(t0)	! block 17
	lw	t0, -40(sp)	! block 17
	subi	sp, sp, 48	! block 17
	sw	ra, 0(sp)	! block 17
	jal	ra, get_nvector.2839	! block 17
	lw	ra, 0(sp)	! block 17
	addi	sp, sp, 48	! block 17
	la	t1, intersection_point.2473	
	lw	t0, -40(sp)	! block 17
	subi	sp, sp, 48	! block 17
	sw	ra, 0(sp)	! block 17
	jal	ra, utexture.2842	! block 17
	lw	ra, 0(sp)	! block 17
	addi	sp, sp, 48	! block 17
	la	t0, or_net.2469	
	lw	t1, 0(t0)	! block 17
	mv	t0, zero	! block 17
	subi	sp, sp, 48	! block 17
	sw	ra, 0(sp)	! block 17
	jal	ra, shadow_check_one_or_matrix.2802	! block 17
	lw	ra, 0(sp)	! block 17
	addi	sp, sp, 48	! block 17
	bne	t0, zero, beq_else.18756	
	la	t0, nvector.2475	
	flw	f0, 0(t0)	! block 18
	la	t0, light.2466	
	flw	f1, 0(t0)	! block 18
	fmul	f0, f0, f1	! block 18
	la	t0, nvector.2475	
	flw	f1, 4(t0)	! block 18
	la	t0, light.2466	
	flw	f2, 4(t0)	! block 18
	fmul	f1, f1, f2	! block 18
	fadd	f0, f0, f1	! block 18
	la	t0, nvector.2475	
	flw	f1, 8(t0)	! block 18
	la	t0, light.2466	
	flw	f2, 8(t0)	! block 18
	fmul	f1, f1, f2	! block 18
	fadd	f0, f0, f1	! block 18
	fneg	f0, f0	! block 18
	fispos	t0, f0	! block 18
	bne	t0, zero, beq_else.18758	
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 20
	jal	zero, beq_cont.18759	
beq_else.18758:
beq_cont.18759:
	flw	f1, -36(sp)	! block 22
	fmul	f0, f1, f0	! block 22
	lw	t0, -40(sp)	! block 22
	lw	t0, 28(t0)	! block 22
	flw	f1, 0(t0)	! block 22
	fmul	f2, f0, f1	! block 22
	la	t0, diffuse_ray.2477	
	flw	f0, 0(t0)	! block 22
	la	t0, texture_color.2476	
	flw	f1, 0(t0)	! block 22
	fmul	f1, f1, f2	! block 22
	fadd	f0, f0, f1	! block 22
	la	t0, diffuse_ray.2477	
	fsw	f0, 0(t0)	! block 22
	la	t0, diffuse_ray.2477	
	flw	f0, 4(t0)	! block 22
	la	t0, texture_color.2476	
	flw	f1, 4(t0)	! block 22
	fmul	f1, f1, f2	! block 22
	fadd	f0, f0, f1	! block 22
	la	t0, diffuse_ray.2477	
	fsw	f0, 4(t0)	! block 22
	la	t0, diffuse_ray.2477	
	flw	f0, 8(t0)	! block 22
	la	t0, texture_color.2476	
	flw	f1, 8(t0)	! block 22
	fmul	f1, f1, f2	! block 22
	fadd	f0, f0, f1	! block 22
	la	t0, diffuse_ray.2477	
	fsw	f0, 8(t0)	! block 22
	jal	zero, beq_cont.18757	
beq_else.18756:
beq_cont.18757:
beq_cont.18755:
beq_cont.18747:
	lw	t0, -16(sp)	! block 25
	subi	t2, t0, 2	! block 25
	lw	t3, -4(sp)	! block 25
	lw	t0, -8(sp)	! block 25
	lw	t1, -12(sp)	! block 25
	sw	t3, -4(sp)	! block 25
	sw	t0, -8(sp)	! block 25
	sw	t1, -12(sp)	! block 25
	sw	t2, -16(sp)	! block 25
	beq zero, zero, 	loop.14349
bge_else.18745:
	ret
trace_diffuse_rays.2868:
	sw	t0, -4(sp)	! block 1
	sw	t1, -8(sp)	! block 1
	sw	t2, -12(sp)	! block 1
	lw	t0, -12(sp)	! block 1
	flw	f0, 0(t0)	! block 1
	la	t0, startp_fast.2483	
	fsw	f0, 0(t0)	! block 1
	lw	t0, -12(sp)	! block 1
	flw	f0, 4(t0)	! block 1
	la	t0, startp_fast.2483	
	fsw	f0, 4(t0)	! block 1
	lw	t0, -12(sp)	! block 1
	flw	f0, 8(t0)	! block 1
	la	t0, startp_fast.2483	
	fsw	f0, 8(t0)	! block 1
	la	t0, n_objects.2462	
	lw	t0, 0(t0)	! block 1
	subi	t1, t0, 1	! block 1
	lw	t0, -12(sp)	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, setup_startp_constants.2765	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	lw	t0, -4(sp)	! block 1
	sw	t0, -16(sp)	! block 1
	lw	t0, -8(sp)	! block 1
	sw	t0, -20(sp)	! block 1
	lw	t0, -12(sp)	! block 1
	sw	t0, -24(sp)	! block 1
	li	t0, 118	! block 1
	sw	t0, -28(sp)	! block 1
loop.14470:
	lw	t0, -28(sp)	! block 2
	blt	t0, zero, bge_else.18760	
	lw	t0, -28(sp)	! block 3
	slli	t1, t0, 2	! block 3
	lw	t0, -16(sp)	! block 3
	add	t0, t0, t1	! block 3
	lw	t0, 0(t0)	! block 3
	lw	t1, 0(t0)	! block 3
	flw	f0, 0(t1)	! block 3
	lw	t0, -20(sp)	! block 3
	flw	f1, 0(t0)	! block 3
	fmul	f0, f0, f1	! block 3
	flw	f1, 4(t1)	! block 3
	lw	t0, -20(sp)	! block 3
	flw	f2, 4(t0)	! block 3
	fmul	f1, f1, f2	! block 3
	fadd	f0, f0, f1	! block 3
	flw	f1, 8(t1)	! block 3
	lw	t0, -20(sp)	! block 3
	flw	f2, 8(t0)	! block 3
	fmul	f1, f1, f2	! block 3
	fadd	f1, f0, f1	! block 3
	fisneg	t0, f1	! block 3
	bne	t0, zero, beq_else.18761	
	lw	t0, -28(sp)	! block 5
	slli	t1, t0, 2	! block 5
	lw	t0, -16(sp)	! block 5
	add	t0, t0, t1	! block 5
	lw	t0, 0(t0)	! block 5
	la	tmp, l.14406	
	flw	f0, 0(tmp)	! block 5
	finv	f0, f0	! block 5
	fmul	f0, f1, f0	! block 5
	subi	sp, sp, 32	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, trace_diffuse_ray.2860	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 32	! block 5
	jal	zero, beq_cont.18762	
beq_else.18761:
	lw	t0, -28(sp)	! block 6
	addi	t0, t0, 1	! block 6
	slli	t1, t0, 2	! block 6
	lw	t0, -16(sp)	! block 6
	add	t0, t0, t1	! block 6
	lw	t0, 0(t0)	! block 6
	la	tmp, l.14358	
	flw	f0, 0(tmp)	! block 6
	finv	f0, f0	! block 6
	fmul	f0, f1, f0	! block 6
	subi	sp, sp, 32	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, trace_diffuse_ray.2860	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 32	! block 6
beq_cont.18762:
	lw	t0, -28(sp)	! block 7
	subi	t2, t0, 2	! block 7
	lw	t3, -16(sp)	! block 7
	lw	t0, -20(sp)	! block 7
	lw	t1, -24(sp)	! block 7
	sw	t3, -16(sp)	! block 7
	sw	t0, -20(sp)	! block 7
	sw	t1, -24(sp)	! block 7
	sw	t2, -28(sp)	! block 7
	beq zero, zero, 	loop.14470
bge_else.18760:
	ret
trace_diffuse_ray_80percent.2872:
	sw	t0, -4(sp)	! block 1
	sw	t1, -8(sp)	! block 1
	sw	t2, -12(sp)	! block 1
	lw	t0, -4(sp)	! block 1
	bne	t0, zero, beq_else.18763	
	jal	zero, beq_cont.18764	
beq_else.18763:
	la	t0, dirvecs.2488	
	lw	t0, 0(t0)	! block 3
	sw	t0, -16(sp)	! block 3
	lw	t0, -12(sp)	! block 3
	flw	f0, 0(t0)	! block 3
	la	t0, startp_fast.2483	
	fsw	f0, 0(t0)	! block 3
	lw	t0, -12(sp)	! block 3
	flw	f0, 4(t0)	! block 3
	la	t0, startp_fast.2483	
	fsw	f0, 4(t0)	! block 3
	lw	t0, -12(sp)	! block 3
	flw	f0, 8(t0)	! block 3
	la	t0, startp_fast.2483	
	fsw	f0, 8(t0)	! block 3
	la	t0, n_objects.2462	
	lw	t0, 0(t0)	! block 3
	subi	t1, t0, 1	! block 3
	lw	t0, -12(sp)	! block 3
	subi	sp, sp, 24	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, setup_startp_constants.2765	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 24	! block 3
	li	t3, 118	! block 3
	lw	t0, -16(sp)	! block 3
	lw	t1, -8(sp)	! block 3
	lw	t2, -12(sp)	! block 3
	subi	sp, sp, 24	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, iter_trace_diffuse_rays.2863	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 24	! block 3
beq_cont.18764:
	li	t1, 1	! block 4
	lw	t0, -4(sp)	! block 4
	bne	t0, t1, beq_else.18765	
	jal	zero, beq_cont.18766	
beq_else.18765:
	la	t0, dirvecs.2488	
	lw	t0, 4(t0)	! block 6
	sw	t0, -20(sp)	! block 6
	lw	t0, -12(sp)	! block 6
	flw	f0, 0(t0)	! block 6
	la	t0, startp_fast.2483	
	fsw	f0, 0(t0)	! block 6
	lw	t0, -12(sp)	! block 6
	flw	f0, 4(t0)	! block 6
	la	t0, startp_fast.2483	
	fsw	f0, 4(t0)	! block 6
	lw	t0, -12(sp)	! block 6
	flw	f0, 8(t0)	! block 6
	la	t0, startp_fast.2483	
	fsw	f0, 8(t0)	! block 6
	la	t0, n_objects.2462	
	lw	t0, 0(t0)	! block 6
	subi	t1, t0, 1	! block 6
	lw	t0, -12(sp)	! block 6
	subi	sp, sp, 24	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, setup_startp_constants.2765	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 24	! block 6
	li	t3, 118	! block 6
	lw	t0, -20(sp)	! block 6
	lw	t1, -8(sp)	! block 6
	lw	t2, -12(sp)	! block 6
	subi	sp, sp, 24	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, iter_trace_diffuse_rays.2863	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 24	! block 6
beq_cont.18766:
	li	t1, 2	! block 7
	lw	t0, -4(sp)	! block 7
	bne	t0, t1, beq_else.18767	
	jal	zero, beq_cont.18768	
beq_else.18767:
	la	t0, dirvecs.2488	
	lw	t0, 8(t0)	! block 9
	sw	t0, -24(sp)	! block 9
	lw	t0, -12(sp)	! block 9
	flw	f0, 0(t0)	! block 9
	la	t0, startp_fast.2483	
	fsw	f0, 0(t0)	! block 9
	lw	t0, -12(sp)	! block 9
	flw	f0, 4(t0)	! block 9
	la	t0, startp_fast.2483	
	fsw	f0, 4(t0)	! block 9
	lw	t0, -12(sp)	! block 9
	flw	f0, 8(t0)	! block 9
	la	t0, startp_fast.2483	
	fsw	f0, 8(t0)	! block 9
	la	t0, n_objects.2462	
	lw	t0, 0(t0)	! block 9
	subi	t1, t0, 1	! block 9
	lw	t0, -12(sp)	! block 9
	subi	sp, sp, 32	! block 9
	sw	ra, 0(sp)	! block 9
	jal	ra, setup_startp_constants.2765	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 32	! block 9
	li	t3, 118	! block 9
	lw	t0, -24(sp)	! block 9
	lw	t1, -8(sp)	! block 9
	lw	t2, -12(sp)	! block 9
	subi	sp, sp, 32	! block 9
	sw	ra, 0(sp)	! block 9
	jal	ra, iter_trace_diffuse_rays.2863	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 32	! block 9
beq_cont.18768:
	li	t1, 3	! block 10
	lw	t0, -4(sp)	! block 10
	bne	t0, t1, beq_else.18769	
	jal	zero, beq_cont.18770	
beq_else.18769:
	la	t0, dirvecs.2488	
	lw	t0, 12(t0)	! block 12
	sw	t0, -28(sp)	! block 12
	lw	t0, -12(sp)	! block 12
	flw	f0, 0(t0)	! block 12
	la	t0, startp_fast.2483	
	fsw	f0, 0(t0)	! block 12
	lw	t0, -12(sp)	! block 12
	flw	f0, 4(t0)	! block 12
	la	t0, startp_fast.2483	
	fsw	f0, 4(t0)	! block 12
	lw	t0, -12(sp)	! block 12
	flw	f0, 8(t0)	! block 12
	la	t0, startp_fast.2483	
	fsw	f0, 8(t0)	! block 12
	la	t0, n_objects.2462	
	lw	t0, 0(t0)	! block 12
	subi	t1, t0, 1	! block 12
	lw	t0, -12(sp)	! block 12
	subi	sp, sp, 32	! block 12
	sw	ra, 0(sp)	! block 12
	jal	ra, setup_startp_constants.2765	! block 12
	lw	ra, 0(sp)	! block 12
	addi	sp, sp, 32	! block 12
	li	t3, 118	! block 12
	lw	t0, -28(sp)	! block 12
	lw	t1, -8(sp)	! block 12
	lw	t2, -12(sp)	! block 12
	subi	sp, sp, 32	! block 12
	sw	ra, 0(sp)	! block 12
	jal	ra, iter_trace_diffuse_rays.2863	! block 12
	lw	ra, 0(sp)	! block 12
	addi	sp, sp, 32	! block 12
beq_cont.18770:
	li	t1, 4	! block 13
	lw	t0, -4(sp)	! block 13
	bne	t0, t1, beq_else.18771	
	ret
beq_else.18771:
	la	t0, dirvecs.2488	
	lw	t0, 16(t0)	! block 15
	sw	t0, -32(sp)	! block 15
	lw	t0, -12(sp)	! block 15
	flw	f0, 0(t0)	! block 15
	la	t0, startp_fast.2483	
	fsw	f0, 0(t0)	! block 15
	lw	t0, -12(sp)	! block 15
	flw	f0, 4(t0)	! block 15
	la	t0, startp_fast.2483	
	fsw	f0, 4(t0)	! block 15
	lw	t0, -12(sp)	! block 15
	flw	f0, 8(t0)	! block 15
	la	t0, startp_fast.2483	
	fsw	f0, 8(t0)	! block 15
	la	t0, n_objects.2462	
	lw	t0, 0(t0)	! block 15
	subi	t1, t0, 1	! block 15
	lw	t0, -12(sp)	! block 15
	subi	sp, sp, 40	! block 15
	sw	ra, 0(sp)	! block 15
	jal	ra, setup_startp_constants.2765	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 40	! block 15
	li	t3, 118	! block 15
	lw	t0, -32(sp)	! block 15
	lw	t1, -8(sp)	! block 15
	lw	t2, -12(sp)	! block 15
	jal	zero, iter_trace_diffuse_rays.2863	! block 15
calc_diffuse_using_1point.2876:
	sw	t1, -4(sp)	! block 1
	lw	t2, 20(t0)	! block 1
	lw	t3, 28(t0)	! block 1
	lw	t4, 4(t0)	! block 1
	lw	t1, 16(t0)	! block 1
	sw	t1, -8(sp)	! block 1
	lw	t1, -4(sp)	! block 1
	slli	t1, t1, 2	! block 1
	add	t1, t2, t1	! block 1
	lw	t2, 0(t1)	! block 1
	flw	f0, 0(t2)	! block 1
	la	t1, diffuse_ray.2477	
	fsw	f0, 0(t1)	! block 1
	flw	f0, 4(t2)	! block 1
	la	t1, diffuse_ray.2477	
	fsw	f0, 4(t1)	! block 1
	flw	f0, 8(t2)	! block 1
	la	t1, diffuse_ray.2477	
	fsw	f0, 8(t1)	! block 1
	lw	t0, 24(t0)	! block 1
	lw	t0, 0(t0)	! block 1
	sw	t0, -12(sp)	! block 1
	lw	t0, -4(sp)	! block 1
	slli	t0, t0, 2	! block 1
	add	t0, t3, t0	! block 1
	lw	t0, 0(t0)	! block 1
	sw	t0, -16(sp)	! block 1
	lw	t0, -4(sp)	! block 1
	slli	t0, t0, 2	! block 1
	add	t0, t4, t0	! block 1
	lw	t0, 0(t0)	! block 1
	sw	t0, -20(sp)	! block 1
	lw	t0, -12(sp)	! block 1
	bne	t0, zero, beq_else.18772	
	jal	zero, beq_cont.18773	
beq_else.18772:
	la	t0, dirvecs.2488	
	lw	t0, 0(t0)	! block 3
	lw	t1, -16(sp)	! block 3
	lw	t2, -20(sp)	! block 3
	subi	sp, sp, 24	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, trace_diffuse_rays.2868	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 24	! block 3
beq_cont.18773:
	li	t1, 1	! block 4
	lw	t0, -12(sp)	! block 4
	bne	t0, t1, beq_else.18774	
	jal	zero, beq_cont.18775	
beq_else.18774:
	la	t0, dirvecs.2488	
	lw	t0, 4(t0)	! block 6
	lw	t1, -16(sp)	! block 6
	lw	t2, -20(sp)	! block 6
	subi	sp, sp, 24	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, trace_diffuse_rays.2868	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 24	! block 6
beq_cont.18775:
	li	t1, 2	! block 7
	lw	t0, -12(sp)	! block 7
	bne	t0, t1, beq_else.18776	
	jal	zero, beq_cont.18777	
beq_else.18776:
	la	t0, dirvecs.2488	
	lw	t0, 8(t0)	! block 9
	lw	t1, -16(sp)	! block 9
	lw	t2, -20(sp)	! block 9
	subi	sp, sp, 24	! block 9
	sw	ra, 0(sp)	! block 9
	jal	ra, trace_diffuse_rays.2868	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 24	! block 9
beq_cont.18777:
	li	t1, 3	! block 10
	lw	t0, -12(sp)	! block 10
	bne	t0, t1, beq_else.18778	
	jal	zero, beq_cont.18779	
beq_else.18778:
	la	t0, dirvecs.2488	
	lw	t0, 12(t0)	! block 12
	lw	t1, -16(sp)	! block 12
	lw	t2, -20(sp)	! block 12
	subi	sp, sp, 24	! block 12
	sw	ra, 0(sp)	! block 12
	jal	ra, trace_diffuse_rays.2868	! block 12
	lw	ra, 0(sp)	! block 12
	addi	sp, sp, 24	! block 12
beq_cont.18779:
	li	t1, 4	! block 13
	lw	t0, -12(sp)	! block 13
	bne	t0, t1, beq_else.18780	
	jal	zero, beq_cont.18781	
beq_else.18780:
	la	t0, dirvecs.2488	
	lw	t0, 16(t0)	! block 15
	lw	t1, -16(sp)	! block 15
	lw	t2, -20(sp)	! block 15
	subi	sp, sp, 24	! block 15
	sw	ra, 0(sp)	! block 15
	jal	ra, trace_diffuse_rays.2868	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 24	! block 15
beq_cont.18781:
	lw	t0, -4(sp)	! block 16
	slli	t1, t0, 2	! block 16
	lw	t0, -8(sp)	! block 16
	add	t0, t0, t1	! block 16
	lw	t1, 0(t0)	! block 16
	la	t0, rgb.2478	
	flw	f0, 0(t0)	! block 16
	flw	f1, 0(t1)	! block 16
	la	t0, diffuse_ray.2477	
	flw	f2, 0(t0)	! block 16
	fmul	f1, f1, f2	! block 16
	fadd	f0, f0, f1	! block 16
	la	t0, rgb.2478	
	fsw	f0, 0(t0)	! block 16
	la	t0, rgb.2478	
	flw	f0, 4(t0)	! block 16
	flw	f1, 4(t1)	! block 16
	la	t0, diffuse_ray.2477	
	flw	f2, 4(t0)	! block 16
	fmul	f1, f1, f2	! block 16
	fadd	f0, f0, f1	! block 16
	la	t0, rgb.2478	
	fsw	f0, 4(t0)	! block 16
	la	t0, rgb.2478	
	flw	f0, 8(t0)	! block 16
	flw	f1, 8(t1)	! block 16
	la	t0, diffuse_ray.2477	
	flw	f2, 8(t0)	! block 16
	fmul	f1, f1, f2	! block 16
	fadd	f0, f0, f1	! block 16
	la	t0, rgb.2478	
	fsw	f0, 8(t0)	! block 16
	ret
calc_diffuse_using_5points.2879:
	mv	t5, t0	! block 1
	mv	t6, t2	! block 1
	mv	t2, t3	! block 1
	slli	t0, t5, 2	! block 1
	add	t0, t1, t0	! block 1
	lw	t0, 0(t0)	! block 1
	lw	t1, 20(t0)	! block 1
	subi	t0, t5, 1	! block 1
	slli	t0, t0, 2	! block 1
	add	t0, t6, t0	! block 1
	lw	t0, 0(t0)	! block 1
	lw	t3, 20(t0)	! block 1
	slli	t0, t5, 2	! block 1
	add	t0, t6, t0	! block 1
	lw	t0, 0(t0)	! block 1
	lw	t0, 20(t0)	! block 1
	sw	t0, -4(sp)	! block 1
	addi	t0, t5, 1	! block 1
	slli	t0, t0, 2	! block 1
	add	t0, t6, t0	! block 1
	lw	t0, 0(t0)	! block 1
	lw	t0, 20(t0)	! block 1
	sw	t0, -8(sp)	! block 1
	slli	t0, t5, 2	! block 1
	add	t0, t2, t0	! block 1
	lw	t0, 0(t0)	! block 1
	lw	t2, 20(t0)	! block 1
	slli	t0, t4, 2	! block 1
	add	t0, t1, t0	! block 1
	lw	t1, 0(t0)	! block 1
	flw	f0, 0(t1)	! block 1
	la	t0, diffuse_ray.2477	
	fsw	f0, 0(t0)	! block 1
	flw	f0, 4(t1)	! block 1
	la	t0, diffuse_ray.2477	
	fsw	f0, 4(t0)	! block 1
	flw	f0, 8(t1)	! block 1
	la	t0, diffuse_ray.2477	
	fsw	f0, 8(t0)	! block 1
	slli	t0, t4, 2	! block 1
	add	t0, t3, t0	! block 1
	lw	t1, 0(t0)	! block 1
	la	t0, diffuse_ray.2477	
	flw	f0, 0(t0)	! block 1
	flw	f1, 0(t1)	! block 1
	fadd	f0, f0, f1	! block 1
	la	t0, diffuse_ray.2477	
	fsw	f0, 0(t0)	! block 1
	la	t0, diffuse_ray.2477	
	flw	f0, 4(t0)	! block 1
	flw	f1, 4(t1)	! block 1
	fadd	f0, f0, f1	! block 1
	la	t0, diffuse_ray.2477	
	fsw	f0, 4(t0)	! block 1
	la	t0, diffuse_ray.2477	
	flw	f0, 8(t0)	! block 1
	flw	f1, 8(t1)	! block 1
	fadd	f0, f0, f1	! block 1
	la	t0, diffuse_ray.2477	
	fsw	f0, 8(t0)	! block 1
	slli	t1, t4, 2	! block 1
	lw	t0, -4(sp)	! block 1
	add	t0, t0, t1	! block 1
	lw	t1, 0(t0)	! block 1
	la	t0, diffuse_ray.2477	
	flw	f0, 0(t0)	! block 1
	flw	f1, 0(t1)	! block 1
	fadd	f0, f0, f1	! block 1
	la	t0, diffuse_ray.2477	
	fsw	f0, 0(t0)	! block 1
	la	t0, diffuse_ray.2477	
	flw	f0, 4(t0)	! block 1
	flw	f1, 4(t1)	! block 1
	fadd	f0, f0, f1	! block 1
	la	t0, diffuse_ray.2477	
	fsw	f0, 4(t0)	! block 1
	la	t0, diffuse_ray.2477	
	flw	f0, 8(t0)	! block 1
	flw	f1, 8(t1)	! block 1
	fadd	f0, f0, f1	! block 1
	la	t0, diffuse_ray.2477	
	fsw	f0, 8(t0)	! block 1
	slli	t1, t4, 2	! block 1
	lw	t0, -8(sp)	! block 1
	add	t0, t0, t1	! block 1
	lw	t1, 0(t0)	! block 1
	la	t0, diffuse_ray.2477	
	flw	f0, 0(t0)	! block 1
	flw	f1, 0(t1)	! block 1
	fadd	f0, f0, f1	! block 1
	la	t0, diffuse_ray.2477	
	fsw	f0, 0(t0)	! block 1
	la	t0, diffuse_ray.2477	
	flw	f0, 4(t0)	! block 1
	flw	f1, 4(t1)	! block 1
	fadd	f0, f0, f1	! block 1
	la	t0, diffuse_ray.2477	
	fsw	f0, 4(t0)	! block 1
	la	t0, diffuse_ray.2477	
	flw	f0, 8(t0)	! block 1
	flw	f1, 8(t1)	! block 1
	fadd	f0, f0, f1	! block 1
	la	t0, diffuse_ray.2477	
	fsw	f0, 8(t0)	! block 1
	slli	t0, t4, 2	! block 1
	add	t0, t2, t0	! block 1
	lw	t1, 0(t0)	! block 1
	la	t0, diffuse_ray.2477	
	flw	f0, 0(t0)	! block 1
	flw	f1, 0(t1)	! block 1
	fadd	f0, f0, f1	! block 1
	la	t0, diffuse_ray.2477	
	fsw	f0, 0(t0)	! block 1
	la	t0, diffuse_ray.2477	
	flw	f0, 4(t0)	! block 1
	flw	f1, 4(t1)	! block 1
	fadd	f0, f0, f1	! block 1
	la	t0, diffuse_ray.2477	
	fsw	f0, 4(t0)	! block 1
	la	t0, diffuse_ray.2477	
	flw	f0, 8(t0)	! block 1
	flw	f1, 8(t1)	! block 1
	fadd	f0, f0, f1	! block 1
	la	t0, diffuse_ray.2477	
	fsw	f0, 8(t0)	! block 1
	slli	t0, t5, 2	! block 1
	add	t0, t6, t0	! block 1
	lw	t0, 0(t0)	! block 1
	lw	t0, 16(t0)	! block 1
	slli	t1, t4, 2	! block 1
	add	t0, t0, t1	! block 1
	lw	t1, 0(t0)	! block 1
	la	t0, rgb.2478	
	flw	f0, 0(t0)	! block 1
	flw	f1, 0(t1)	! block 1
	la	t0, diffuse_ray.2477	
	flw	f2, 0(t0)	! block 1
	fmul	f1, f1, f2	! block 1
	fadd	f0, f0, f1	! block 1
	la	t0, rgb.2478	
	fsw	f0, 0(t0)	! block 1
	la	t0, rgb.2478	
	flw	f0, 4(t0)	! block 1
	flw	f1, 4(t1)	! block 1
	la	t0, diffuse_ray.2477	
	flw	f2, 4(t0)	! block 1
	fmul	f1, f1, f2	! block 1
	fadd	f0, f0, f1	! block 1
	la	t0, rgb.2478	
	fsw	f0, 4(t0)	! block 1
	la	t0, rgb.2478	
	flw	f0, 8(t0)	! block 1
	flw	f1, 8(t1)	! block 1
	la	t0, diffuse_ray.2477	
	flw	f2, 8(t0)	! block 1
	fmul	f1, f1, f2	! block 1
	fadd	f0, f0, f1	! block 1
	la	t0, rgb.2478	
	fsw	f0, 8(t0)	! block 1
	ret
pretrace_pixels.2919:
	sw	t0, -4(sp)	! block 1
	sw	t1, -8(sp)	! block 1
	sw	t2, -12(sp)	! block 1
	fsw	f0, -16(sp)	! block 1
	fsw	f1, -20(sp)	! block 1
	fsw	f2, -24(sp)	! block 1
loop.14747:
	lw	t0, -8(sp)	! block 2
	blt	t0, zero, bge_else.18782	
	la	t0, scan_pitch.2481	
	flw	f0, 0(t0)	! block 3
	la	t0, image_center.2480	
	lw	t1, 0(t0)	! block 3
	lw	t0, -8(sp)	! block 3
	sub	t0, t0, t1	! block 3
	itof	f1, t0	! block 3
	fmul	f2, f0, f1	! block 3
	la	t0, screenx_dir.2484	
	flw	f0, 0(t0)	! block 3
	fmul	f1, f0, f2	! block 3
	flw	f0, -16(sp)	! block 3
	fadd	f0, f1, f0	! block 3
	la	t0, ptrace_dirvec.2487	
	fsw	f0, 0(t0)	! block 3
	la	t0, screenx_dir.2484	
	flw	f0, 4(t0)	! block 3
	fmul	f1, f0, f2	! block 3
	flw	f0, -20(sp)	! block 3
	fadd	f0, f1, f0	! block 3
	la	t0, ptrace_dirvec.2487	
	fsw	f0, 4(t0)	! block 3
	la	t0, screenx_dir.2484	
	flw	f0, 8(t0)	! block 3
	fmul	f1, f0, f2	! block 3
	flw	f0, -24(sp)	! block 3
	fadd	f0, f1, f0	! block 3
	la	t0, ptrace_dirvec.2487	
	fsw	f0, 8(t0)	! block 3
	la	t0, ptrace_dirvec.2487	
	mv	t1, zero	! block 3
	subi	sp, sp, 32	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, vecunit_sgn.2548	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 32	! block 3
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 3
	la	t0, rgb.2478	
	fsw	f0, 0(t0)	! block 3
	la	t0, rgb.2478	
	fsw	f0, 4(t0)	! block 3
	la	t0, rgb.2478	
	fsw	f0, 8(t0)	! block 3
	la	t0, viewpoint.2465	
	flw	f0, 0(t0)	! block 3
	la	t0, startp.2482	
	fsw	f0, 0(t0)	! block 3
	la	t0, viewpoint.2465	
	flw	f0, 4(t0)	! block 3
	la	t0, startp.2482	
	fsw	f0, 4(t0)	! block 3
	la	t0, viewpoint.2465	
	flw	f0, 8(t0)	! block 3
	la	t0, startp.2482	
	fsw	f0, 8(t0)	! block 3
	la	tmp, l.12659	
	flw	f0, 0(tmp)	! block 3
	lw	t0, -8(sp)	! block 3
	slli	t1, t0, 2	! block 3
	lw	t0, -4(sp)	! block 3
	add	t0, t0, t1	! block 3
	lw	t2, 0(t0)	! block 3
	la	tmp, l.12685	
	flw	f1, 0(tmp)	! block 3
	la	t1, ptrace_dirvec.2487	
	mv	t0, zero	! block 3
	subi	sp, sp, 32	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, trace_ray.2854	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 32	! block 3
	lw	t0, -8(sp)	! block 3
	slli	t1, t0, 2	! block 3
	lw	t0, -4(sp)	! block 3
	add	t0, t0, t1	! block 3
	lw	t0, 0(t0)	! block 3
	lw	t1, 0(t0)	! block 3
	la	t0, rgb.2478	
	flw	f0, 0(t0)	! block 3
	fsw	f0, 0(t1)	! block 3
	la	t0, rgb.2478	
	flw	f0, 4(t0)	! block 3
	fsw	f0, 4(t1)	! block 3
	la	t0, rgb.2478	
	flw	f0, 8(t0)	! block 3
	fsw	f0, 8(t1)	! block 3
	lw	t0, -8(sp)	! block 3
	slli	t1, t0, 2	! block 3
	lw	t0, -4(sp)	! block 3
	add	t0, t0, t1	! block 3
	lw	t0, 0(t0)	! block 3
	lw	t1, 24(t0)	! block 3
	lw	t0, -12(sp)	! block 3
	sw	t0, 0(t1)	! block 3
	lw	t0, -8(sp)	! block 3
	slli	t1, t0, 2	! block 3
	lw	t0, -4(sp)	! block 3
	add	t0, t0, t1	! block 3
	lw	t0, 0(t0)	! block 3
	sw	t0, -28(sp)	! block 3
	li	t0, 0	! block 3
	sw	t0, -32(sp)	! block 3
loop.14805:
	li	t1, 4	! block 5
	lw	t0, -32(sp)	! block 5
	blt	t1, t0, bge_else.18783	
	lw	t0, -28(sp)	! block 6
	lw	t1, 8(t0)	! block 6
	lw	t0, -32(sp)	! block 6
	slli	t0, t0, 2	! block 6
	add	t0, t1, t0	! block 6
	lw	t0, 0(t0)	! block 6
	blt	t0, zero, bge_else.18785	
	lw	t0, -28(sp)	! block 8
	lw	t1, 12(t0)	! block 8
	lw	t0, -32(sp)	! block 8
	slli	t0, t0, 2	! block 8
	add	t0, t1, t0	! block 8
	lw	t0, 0(t0)	! block 8
	bne	t0, zero, beq_else.18787	
	jal	zero, beq_cont.18788	
beq_else.18787:
	lw	t0, -28(sp)	! block 11
	lw	t0, 24(t0)	! block 11
	lw	t0, 0(t0)	! block 11
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 11
	la	t1, diffuse_ray.2477	
	fsw	f0, 0(t1)	! block 11
	la	t1, diffuse_ray.2477	
	fsw	f0, 4(t1)	! block 11
	la	t1, diffuse_ray.2477	
	fsw	f0, 8(t1)	! block 11
	lw	t1, -28(sp)	! block 11
	lw	t2, 28(t1)	! block 11
	lw	t1, -28(sp)	! block 11
	lw	t3, 4(t1)	! block 11
	la	t1, dirvecs.2488	
	slli	t0, t0, 2	! block 11
	add	t0, t1, t0	! block 11
	lw	t0, 0(t0)	! block 11
	lw	t1, -32(sp)	! block 11
	slli	t1, t1, 2	! block 11
	add	t1, t2, t1	! block 11
	lw	t1, 0(t1)	! block 11
	lw	t2, -32(sp)	! block 11
	slli	t2, t2, 2	! block 11
	add	t2, t3, t2	! block 11
	lw	t2, 0(t2)	! block 11
	subi	sp, sp, 40	! block 11
	sw	ra, 0(sp)	! block 11
	jal	ra, trace_diffuse_rays.2868	! block 11
	lw	ra, 0(sp)	! block 11
	addi	sp, sp, 40	! block 11
	lw	t0, -28(sp)	! block 11
	lw	t1, 20(t0)	! block 11
	lw	t0, -32(sp)	! block 11
	slli	t0, t0, 2	! block 11
	add	t0, t1, t0	! block 11
	lw	t1, 0(t0)	! block 11
	la	t0, diffuse_ray.2477	
	flw	f0, 0(t0)	! block 11
	fsw	f0, 0(t1)	! block 11
	la	t0, diffuse_ray.2477	
	flw	f0, 4(t0)	! block 11
	fsw	f0, 4(t1)	! block 11
	la	t0, diffuse_ray.2477	
	flw	f0, 8(t0)	! block 11
	fsw	f0, 8(t1)	! block 11
beq_cont.18788:
	lw	t0, -32(sp)	! block 12
	addi	t0, t0, 1	! block 12
	lw	t1, -28(sp)	! block 12
	sw	t1, -28(sp)	! block 12
	sw	t0, -32(sp)	! block 12
	beq zero, zero, 	loop.14805
	jal	zero, bge_cont.18786	
bge_else.18785:
bge_cont.18786:
	jal	zero, bge_cont.18784	
bge_else.18783:
bge_cont.18784:
	lw	t0, -8(sp)	! block 15
	subi	t1, t0, 1	! block 15
	lw	t0, -12(sp)	! block 15
	addi	t2, t0, 1	! block 15
	li	t0, 5	! block 15
	blt	t2, t0, bge_else.18789	
	subi	t2, t2, 5	! block 16
	jal	zero, bge_cont.18790	
bge_else.18789:
bge_cont.18790:
	lw	t0, -4(sp)	! block 18
	flw	f0, -16(sp)	! block 18
	flw	f1, -20(sp)	! block 18
	flw	f2, -24(sp)	! block 18
	sw	t0, -4(sp)	! block 18
	sw	t1, -8(sp)	! block 18
	sw	t2, -12(sp)	! block 18
	fsw	f0, -16(sp)	! block 18
	fsw	f1, -20(sp)	! block 18
	fsw	f2, -24(sp)	! block 18
	beq zero, zero, 	loop.14747
bge_else.18782:
	ret
scan_pixel.2930:
	mv	t6, t0	! block 1
	mv	t0, t2	! block 1
	sw	t6, -4(sp)	! block 1
	sw	t1, -8(sp)	! block 1
	sw	t0, -12(sp)	! block 1
	sw	t3, -16(sp)	! block 1
	sw	t4, -20(sp)	! block 1
	sw	t5, -24(sp)	! block 1
loop.14840:
	la	t0, image_size.2479	
	lw	t1, 0(t0)	! block 2
	lw	t0, -4(sp)	! block 2
	blt	t0, t1, bge_else.18791	
	ret
bge_else.18791:
	lw	t0, -4(sp)	! block 4
	slli	t1, t0, 2	! block 4
	lw	t0, -16(sp)	! block 4
	add	t0, t0, t1	! block 4
	lw	t0, 0(t0)	! block 4
	lw	t1, 0(t0)	! block 4
	flw	f0, 0(t1)	! block 4
	la	t0, rgb.2478	
	fsw	f0, 0(t0)	! block 4
	flw	f0, 4(t1)	! block 4
	la	t0, rgb.2478	
	fsw	f0, 4(t0)	! block 4
	flw	f0, 8(t1)	! block 4
	la	t0, rgb.2478	
	fsw	f0, 8(t0)	! block 4
	la	t0, image_size.2479	
	lw	t1, 4(t0)	! block 4
	lw	t0, -8(sp)	! block 4
	addi	t0, t0, 1	! block 4
	blt	t0, t1, bge_else.18792	
	li	t0, 0	! block 5
	jal	zero, bge_cont.18793	
bge_else.18792:
	lw	t0, -8(sp)	! block 6
	blt	zero, t0, bge_else.18794	
	li	t0, 0	! block 7
	jal	zero, bge_cont.18795	
bge_else.18794:
	la	t0, image_size.2479	
	lw	t1, 0(t0)	! block 8
	lw	t0, -4(sp)	! block 8
	addi	t0, t0, 1	! block 8
	blt	t0, t1, bge_else.18796	
	li	t0, 0	! block 9
	jal	zero, bge_cont.18797	
bge_else.18796:
	lw	t0, -4(sp)	! block 10
	blt	zero, t0, bge_else.18798	
	li	t0, 0	! block 11
	jal	zero, bge_cont.18799	
bge_else.18798:
	li	t0, 1	! block 12
bge_cont.18799:
bge_cont.18797:
bge_cont.18795:
bge_cont.18793:
	bne	t0, zero, beq_else.18800	
	lw	t0, -4(sp)	! block 17
	slli	t1, t0, 2	! block 17
	lw	t0, -16(sp)	! block 17
	add	t0, t0, t1	! block 17
	lw	t0, 0(t0)	! block 17
	sw	t0, -28(sp)	! block 17
	li	t0, 0	! block 17
	sw	t0, -32(sp)	! block 17
loop.14925:
	li	t1, 4	! block 19
	lw	t0, -32(sp)	! block 19
	blt	t1, t0, bge_else.18802	
	lw	t0, -28(sp)	! block 20
	lw	t1, 8(t0)	! block 20
	lw	t0, -32(sp)	! block 20
	slli	t0, t0, 2	! block 20
	add	t0, t1, t0	! block 20
	lw	t0, 0(t0)	! block 20
	blt	t0, zero, bge_else.18804	
	lw	t0, -28(sp)	! block 22
	lw	t1, 12(t0)	! block 22
	lw	t0, -32(sp)	! block 22
	slli	t0, t0, 2	! block 22
	add	t0, t1, t0	! block 22
	lw	t0, 0(t0)	! block 22
	bne	t0, zero, beq_else.18806	
	jal	zero, beq_cont.18807	
beq_else.18806:
	lw	t0, -28(sp)	! block 25
	lw	t1, -32(sp)	! block 25
	subi	sp, sp, 40	! block 25
	sw	ra, 0(sp)	! block 25
	jal	ra, calc_diffuse_using_1point.2876	! block 25
	lw	ra, 0(sp)	! block 25
	addi	sp, sp, 40	! block 25
beq_cont.18807:
	lw	t0, -32(sp)	! block 26
	addi	t0, t0, 1	! block 26
	lw	t1, -28(sp)	! block 26
	sw	t1, -28(sp)	! block 26
	sw	t0, -32(sp)	! block 26
	beq zero, zero, 	loop.14925
	jal	zero, bge_cont.18805	
bge_else.18804:
bge_cont.18805:
	jal	zero, bge_cont.18803	
bge_else.18802:
bge_cont.18803:
	jal	zero, beq_cont.18801	
beq_else.18800:
	lw	t0, -4(sp)	! block 18
	sw	t0, -36(sp)	! block 18
	lw	t0, -8(sp)	! block 18
	sw	t0, -40(sp)	! block 18
	lw	t0, -12(sp)	! block 18
	sw	t0, -44(sp)	! block 18
	lw	t0, -16(sp)	! block 18
	sw	t0, -48(sp)	! block 18
	lw	t0, -20(sp)	! block 18
	sw	t0, -52(sp)	! block 18
	li	t0, 0	! block 18
	sw	t0, -56(sp)	! block 18
loop.14857:
	lw	t0, -36(sp)	! block 30
	slli	t1, t0, 2	! block 30
	lw	t0, -48(sp)	! block 30
	add	t0, t0, t1	! block 30
	lw	t3, 0(t0)	! block 30
	li	t0, 4	! block 30
	sw	t0, -60(sp)	! block 30
	lw	t1, -56(sp)	! block 30
	lw	t0, -60(sp)	! block 30
	blt	t0, t1, bge_else.18808	
	lw	t1, 8(t3)	! block 31
	lw	t0, -56(sp)	! block 31
	slli	t0, t0, 2	! block 31
	add	t0, t1, t0	! block 31
	lw	t0, 0(t0)	! block 31
	blt	t0, zero, bge_else.18810	
	lw	t1, 8(t3)	! block 33
	lw	t0, -56(sp)	! block 33
	slli	t0, t0, 2	! block 33
	add	t0, t1, t0	! block 33
	lw	t1, 0(t0)	! block 33
	lw	t0, -36(sp)	! block 33
	slli	t2, t0, 2	! block 33
	lw	t0, -44(sp)	! block 33
	add	t0, t0, t2	! block 33
	lw	t0, 0(t0)	! block 33
	lw	t2, 8(t0)	! block 33
	lw	t0, -56(sp)	! block 33
	slli	t0, t0, 2	! block 33
	add	t0, t2, t0	! block 33
	lw	t0, 0(t0)	! block 33
	bne	t0, t1, beq_else.18812	
	lw	t0, -36(sp)	! block 35
	slli	t2, t0, 2	! block 35
	lw	t0, -52(sp)	! block 35
	add	t0, t0, t2	! block 35
	lw	t0, 0(t0)	! block 35
	lw	t2, 8(t0)	! block 35
	lw	t0, -56(sp)	! block 35
	slli	t0, t0, 2	! block 35
	add	t0, t2, t0	! block 35
	lw	t0, 0(t0)	! block 35
	bne	t0, t1, beq_else.18814	
	lw	t0, -36(sp)	! block 37
	subi	t0, t0, 1	! block 37
	slli	t2, t0, 2	! block 37
	lw	t0, -48(sp)	! block 37
	add	t0, t0, t2	! block 37
	lw	t0, 0(t0)	! block 37
	lw	t2, 8(t0)	! block 37
	lw	t0, -56(sp)	! block 37
	slli	t0, t0, 2	! block 37
	add	t0, t2, t0	! block 37
	lw	t0, 0(t0)	! block 37
	bne	t0, t1, beq_else.18816	
	lw	t0, -36(sp)	! block 39
	addi	t0, t0, 1	! block 39
	slli	t2, t0, 2	! block 39
	lw	t0, -48(sp)	! block 39
	add	t0, t0, t2	! block 39
	lw	t0, 0(t0)	! block 39
	lw	t2, 8(t0)	! block 39
	lw	t0, -56(sp)	! block 39
	slli	t0, t0, 2	! block 39
	add	t0, t2, t0	! block 39
	lw	t0, 0(t0)	! block 39
	bne	t0, t1, beq_else.18818	
	li	t0, 1	! block 41
	jal	zero, beq_cont.18819	
beq_else.18818:
	li	t0, 0	! block 42
beq_cont.18819:
	jal	zero, beq_cont.18817	
beq_else.18816:
	li	t0, 0	! block 40
beq_cont.18817:
	jal	zero, beq_cont.18815	
beq_else.18814:
	li	t0, 0	! block 38
beq_cont.18815:
	jal	zero, beq_cont.18813	
beq_else.18812:
	li	t0, 0	! block 36
beq_cont.18813:
	bne	t0, zero, beq_else.18820	
	sw	t3, -64(sp)	! block 47
	lw	t0, -56(sp)	! block 47
	sw	t0, -68(sp)	! block 47
loop.14881:
	lw	t1, -68(sp)	! block 49
	lw	t0, -60(sp)	! block 49
	blt	t0, t1, bge_else.18822	
	lw	t0, -64(sp)	! block 50
	lw	t1, 8(t0)	! block 50
	lw	t0, -68(sp)	! block 50
	slli	t0, t0, 2	! block 50
	add	t0, t1, t0	! block 50
	lw	t0, 0(t0)	! block 50
	blt	t0, zero, bge_else.18824	
	lw	t0, -64(sp)	! block 52
	lw	t1, 12(t0)	! block 52
	lw	t0, -68(sp)	! block 52
	slli	t0, t0, 2	! block 52
	add	t0, t1, t0	! block 52
	lw	t0, 0(t0)	! block 52
	bne	t0, zero, beq_else.18826	
	jal	zero, beq_cont.18827	
beq_else.18826:
	lw	t0, -64(sp)	! block 55
	lw	t2, 20(t0)	! block 55
	lw	t0, -64(sp)	! block 55
	lw	t1, 28(t0)	! block 55
	lw	t0, -64(sp)	! block 55
	lw	t3, 4(t0)	! block 55
	lw	t0, -64(sp)	! block 55
	lw	t0, 16(t0)	! block 55
	sw	t0, -72(sp)	! block 55
	lw	t0, -68(sp)	! block 55
	slli	t0, t0, 2	! block 55
	add	t0, t2, t0	! block 55
	lw	t2, 0(t0)	! block 55
	flw	f0, 0(t2)	! block 55
	la	t0, diffuse_ray.2477	
	fsw	f0, 0(t0)	! block 55
	flw	f0, 4(t2)	! block 55
	la	t0, diffuse_ray.2477	
	fsw	f0, 4(t0)	! block 55
	flw	f0, 8(t2)	! block 55
	la	t0, diffuse_ray.2477	
	fsw	f0, 8(t0)	! block 55
	lw	t0, -64(sp)	! block 55
	lw	t0, 24(t0)	! block 55
	lw	t0, 0(t0)	! block 55
	lw	t2, -68(sp)	! block 55
	slli	t2, t2, 2	! block 55
	add	t1, t1, t2	! block 55
	lw	t1, 0(t1)	! block 55
	lw	t2, -68(sp)	! block 55
	slli	t2, t2, 2	! block 55
	add	t2, t3, t2	! block 55
	lw	t2, 0(t2)	! block 55
	subi	sp, sp, 80	! block 55
	sw	ra, 0(sp)	! block 55
	jal	ra, trace_diffuse_ray_80percent.2872	! block 55
	lw	ra, 0(sp)	! block 55
	addi	sp, sp, 80	! block 55
	lw	t0, -68(sp)	! block 55
	slli	t1, t0, 2	! block 55
	lw	t0, -72(sp)	! block 55
	add	t0, t0, t1	! block 55
	lw	t1, 0(t0)	! block 55
	la	t0, rgb.2478	
	flw	f0, 0(t0)	! block 55
	flw	f1, 0(t1)	! block 55
	la	t0, diffuse_ray.2477	
	flw	f2, 0(t0)	! block 55
	fmul	f1, f1, f2	! block 55
	fadd	f0, f0, f1	! block 55
	la	t0, rgb.2478	
	fsw	f0, 0(t0)	! block 55
	la	t0, rgb.2478	
	flw	f0, 4(t0)	! block 55
	flw	f1, 4(t1)	! block 55
	la	t0, diffuse_ray.2477	
	flw	f2, 4(t0)	! block 55
	fmul	f1, f1, f2	! block 55
	fadd	f0, f0, f1	! block 55
	la	t0, rgb.2478	
	fsw	f0, 4(t0)	! block 55
	la	t0, rgb.2478	
	flw	f0, 8(t0)	! block 55
	flw	f1, 8(t1)	! block 55
	la	t0, diffuse_ray.2477	
	flw	f2, 8(t0)	! block 55
	fmul	f1, f1, f2	! block 55
	fadd	f0, f0, f1	! block 55
	la	t0, rgb.2478	
	fsw	f0, 8(t0)	! block 55
beq_cont.18827:
	lw	t0, -68(sp)	! block 56
	addi	t0, t0, 1	! block 56
	lw	t1, -64(sp)	! block 56
	sw	t1, -64(sp)	! block 56
	sw	t0, -68(sp)	! block 56
	beq zero, zero, 	loop.14881
	jal	zero, bge_cont.18825	
bge_else.18824:
bge_cont.18825:
	jal	zero, bge_cont.18823	
bge_else.18822:
bge_cont.18823:
	jal	zero, beq_cont.18821	
beq_else.18820:
	lw	t1, 12(t3)	! block 48
	lw	t0, -56(sp)	! block 48
	slli	t0, t0, 2	! block 48
	add	t0, t1, t0	! block 48
	lw	t0, 0(t0)	! block 48
	bne	t0, zero, beq_else.18828	
	jal	zero, beq_cont.18829	
beq_else.18828:
	lw	t0, -36(sp)	! block 61
	lw	t1, -44(sp)	! block 61
	lw	t2, -48(sp)	! block 61
	lw	t3, -52(sp)	! block 61
	lw	t4, -56(sp)	! block 61
	subi	sp, sp, 80	! block 61
	sw	ra, 0(sp)	! block 61
	jal	ra, calc_diffuse_using_5points.2879	! block 61
	lw	ra, 0(sp)	! block 61
	addi	sp, sp, 80	! block 61
beq_cont.18829:
	lw	t0, -56(sp)	! block 62
	addi	t2, t0, 1	! block 62
	lw	t5, -36(sp)	! block 62
	lw	t4, -40(sp)	! block 62
	lw	t3, -44(sp)	! block 62
	lw	t0, -48(sp)	! block 62
	lw	t1, -52(sp)	! block 62
	sw	t5, -36(sp)	! block 62
	sw	t4, -40(sp)	! block 62
	sw	t3, -44(sp)	! block 62
	sw	t0, -48(sp)	! block 62
	sw	t1, -52(sp)	! block 62
	sw	t2, -56(sp)	! block 62
	beq zero, zero, 	loop.14857
beq_cont.18821:
	jal	zero, bge_cont.18811	
bge_else.18810:
bge_cont.18811:
	jal	zero, bge_cont.18809	
bge_else.18808:
bge_cont.18809:
beq_cont.18801:
	li	t1, 3	! block 67
	lw	t0, -24(sp)	! block 67
	bne	t0, t1, beq_else.18830	
	la	t0, rgb.2478	
	flw	f0, 0(t0)	! block 68
	ftoi	t0, f0	! block 68
	li	t1, 255	! block 68
	blt	t1, t0, bge_else.18832	
	blt	t0, zero, bge_else.18834	
	jal	zero, bge_cont.18835	
bge_else.18834:
	li	t0, 0	! block 73
bge_cont.18835:
	jal	zero, bge_cont.18833	
bge_else.18832:
	li	t0, 255	! block 71
bge_cont.18833:
	subi	sp, sp, 80	! block 75
	sw	ra, 0(sp)	! block 75
	jal	ra, print_int.2525	! block 75
	lw	ra, 0(sp)	! block 75
	addi	sp, sp, 80	! block 75
	li	t0, 32	! block 75
	print_char	t0	! block 75
	la	t0, rgb.2478	
	flw	f0, 4(t0)	! block 75
	ftoi	t0, f0	! block 75
	li	t1, 255	! block 75
	blt	t1, t0, bge_else.18836	
	blt	t0, zero, bge_else.18838	
	jal	zero, bge_cont.18839	
bge_else.18838:
	li	t0, 0	! block 79
bge_cont.18839:
	jal	zero, bge_cont.18837	
bge_else.18836:
	li	t0, 255	! block 77
bge_cont.18837:
	subi	sp, sp, 80	! block 81
	sw	ra, 0(sp)	! block 81
	jal	ra, print_int.2525	! block 81
	lw	ra, 0(sp)	! block 81
	addi	sp, sp, 80	! block 81
	li	t0, 32	! block 81
	print_char	t0	! block 81
	la	t0, rgb.2478	
	flw	f0, 8(t0)	! block 81
	ftoi	t0, f0	! block 81
	li	t1, 255	! block 81
	blt	t1, t0, bge_else.18840	
	blt	t0, zero, bge_else.18842	
	jal	zero, bge_cont.18843	
bge_else.18842:
	li	t0, 0	! block 85
bge_cont.18843:
	jal	zero, bge_cont.18841	
bge_else.18840:
	li	t0, 255	! block 83
bge_cont.18841:
	subi	sp, sp, 80	! block 87
	sw	ra, 0(sp)	! block 87
	jal	ra, print_int.2525	! block 87
	lw	ra, 0(sp)	! block 87
	addi	sp, sp, 80	! block 87
	li	t0, 10	! block 87
	print_char	t0	! block 87
	jal	zero, beq_cont.18831	
beq_else.18830:
	la	t0, rgb.2478	
	flw	f0, 0(t0)	! block 69
	ftoi	t0, f0	! block 69
	li	t1, 255	! block 69
	blt	t1, t0, bge_else.18844	
	blt	t0, zero, bge_else.18846	
	jal	zero, bge_cont.18847	
bge_else.18846:
	li	t0, 0	! block 91
bge_cont.18847:
	jal	zero, bge_cont.18845	
bge_else.18844:
	li	t0, 255	! block 89
bge_cont.18845:
	print_char	t0	! block 93
	la	t0, rgb.2478	
	flw	f0, 4(t0)	! block 93
	ftoi	t0, f0	! block 93
	li	t1, 255	! block 93
	blt	t1, t0, bge_else.18848	
	blt	t0, zero, bge_else.18850	
	jal	zero, bge_cont.18851	
bge_else.18850:
	li	t0, 0	! block 97
bge_cont.18851:
	jal	zero, bge_cont.18849	
bge_else.18848:
	li	t0, 255	! block 95
bge_cont.18849:
	print_char	t0	! block 99
	la	t0, rgb.2478	
	flw	f0, 8(t0)	! block 99
	ftoi	t0, f0	! block 99
	li	t1, 255	! block 99
	blt	t1, t0, bge_else.18852	
	blt	t0, zero, bge_else.18854	
	jal	zero, bge_cont.18855	
bge_else.18854:
	li	t0, 0	! block 103
bge_cont.18855:
	jal	zero, bge_cont.18853	
bge_else.18852:
	li	t0, 255	! block 101
bge_cont.18853:
	print_char	t0	! block 105
beq_cont.18831:
	lw	t0, -4(sp)	! block 106
	addi	t0, t0, 1	! block 106
	mv	t5, t0	! block 106
	lw	t4, -8(sp)	! block 106
	lw	t3, -12(sp)	! block 106
	lw	t0, -16(sp)	! block 106
	lw	t1, -20(sp)	! block 106
	lw	t2, -24(sp)	! block 106
	sw	t5, -4(sp)	! block 106
	sw	t4, -8(sp)	! block 106
	sw	t3, -12(sp)	! block 106
	sw	t0, -16(sp)	! block 106
	sw	t1, -20(sp)	! block 106
	sw	t2, -24(sp)	! block 106
	beq zero, zero, 	loop.14840
init_line_elements.2948:
	sw	t0, -4(sp)	! block 1
	sw	t1, -8(sp)	! block 1
loop.14953:
	lw	t0, -8(sp)	! block 2
	blt	t0, zero, bge_else.18856	
	li	t0, 3	! block 3
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 16	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 16	! block 3
	sw	t0, -12(sp)	! block 3
	li	t0, 3	! block 3
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 16	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 16	! block 3
	mv	t1, t0	! block 3
	li	t0, 5	! block 3
	subi	sp, sp, 16	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 16	! block 3
	sw	t0, -16(sp)	! block 3
	li	t0, 3	! block 3
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 24	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 24	! block 3
	lw	t1, -16(sp)	! block 3
	sw	t0, 4(t1)	! block 3
	li	t0, 3	! block 3
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 24	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 24	! block 3
	lw	t1, -16(sp)	! block 3
	sw	t0, 8(t1)	! block 3
	li	t0, 3	! block 3
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 24	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 24	! block 3
	lw	t1, -16(sp)	! block 3
	sw	t0, 12(t1)	! block 3
	li	t0, 3	! block 3
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 24	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 24	! block 3
	lw	t1, -16(sp)	! block 3
	sw	t0, 16(t1)	! block 3
	li	t0, 5	! block 3
	mv	t1, zero	! block 3
	subi	sp, sp, 24	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 24	! block 3
	sw	t0, -20(sp)	! block 3
	li	t0, 5	! block 3
	mv	t1, zero	! block 3
	subi	sp, sp, 24	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 24	! block 3
	sw	t0, -24(sp)	! block 3
	li	t0, 3	! block 3
	la	tmp, l.12685	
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
	sw	t0, -28(sp)	! block 3
	li	t0, 3	! block 3
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 32	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 32	! block 3
	lw	t1, -28(sp)	! block 3
	sw	t0, 4(t1)	! block 3
	li	t0, 3	! block 3
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 32	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 32	! block 3
	lw	t1, -28(sp)	! block 3
	sw	t0, 8(t1)	! block 3
	li	t0, 3	! block 3
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 32	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 32	! block 3
	lw	t1, -28(sp)	! block 3
	sw	t0, 12(t1)	! block 3
	li	t0, 3	! block 3
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 32	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 32	! block 3
	lw	t1, -28(sp)	! block 3
	sw	t0, 16(t1)	! block 3
	li	t0, 3	! block 3
	la	tmp, l.12685	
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
	sw	t0, -32(sp)	! block 3
	li	t0, 3	! block 3
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
	lw	t1, -32(sp)	! block 3
	sw	t0, 4(t1)	! block 3
	li	t0, 3	! block 3
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
	lw	t1, -32(sp)	! block 3
	sw	t0, 8(t1)	! block 3
	li	t0, 3	! block 3
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
	lw	t1, -32(sp)	! block 3
	sw	t0, 12(t1)	! block 3
	li	t0, 3	! block 3
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
	lw	t1, -32(sp)	! block 3
	sw	t0, 16(t1)	! block 3
	li	t0, 1	! block 3
	mv	t1, zero	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
	sw	t0, -36(sp)	! block 3
	li	t0, 3	! block 3
	la	tmp, l.12685	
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
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 48	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 48	! block 3
	lw	t1, -40(sp)	! block 3
	sw	t0, 4(t1)	! block 3
	li	t0, 3	! block 3
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 48	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 48	! block 3
	lw	t1, -40(sp)	! block 3
	sw	t0, 8(t1)	! block 3
	li	t0, 3	! block 3
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 48	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 48	! block 3
	lw	t1, -40(sp)	! block 3
	sw	t0, 12(t1)	! block 3
	li	t0, 3	! block 3
	la	tmp, l.12685	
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
	lw	t1, -32(sp)	! block 3
	sw	t1, 20(t0)	! block 3
	lw	t1, -28(sp)	! block 3
	sw	t1, 16(t0)	! block 3
	lw	t1, -24(sp)	! block 3
	sw	t1, 12(t0)	! block 3
	lw	t1, -20(sp)	! block 3
	sw	t1, 8(t0)	! block 3
	lw	t1, -16(sp)	! block 3
	sw	t1, 4(t0)	! block 3
	lw	t1, -12(sp)	! block 3
	sw	t1, 0(t0)	! block 3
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
	beq zero, zero, 	loop.14953
bge_else.18856:
	lw	t0, -4(sp)	! block 4
	ret
calc_dirvec.2958:
	sw	t0, -4(sp)	! block 1
	fsw	f2, -8(sp)	! block 1
	fsw	f3, -12(sp)	! block 1
	sw	t1, -16(sp)	! block 1
	sw	t2, -20(sp)	! block 1
loop.15038:
	li	t1, 5	! block 2
	lw	t0, -4(sp)	! block 2
	blt	t0, t1, bge_else.18857	
	fsqr	f2, f0	! block 3
	fsqr	f3, f1	! block 3
	fadd	f2, f2, f3	! block 3
	la	tmp, l.12659	
	flw	f3, 0(tmp)	! block 3
	fadd	f2, f2, f3	! block 3
	fsqrt	f2, f2	! block 3
	finv	f3, f2	! block 3
	fmul	f4, f0, f3	! block 3
	finv	f0, f2	! block 3
	fmul	f3, f1, f0	! block 3
	la	tmp, l.12659	
	flw	f0, 0(tmp)	! block 3
	finv	f1, f2	! block 3
	fmul	f5, f0, f1	! block 3
	la	t1, dirvecs.2488	
	lw	t0, -16(sp)	! block 3
	slli	t0, t0, 2	! block 3
	add	t0, t1, t0	! block 3
	lw	t1, 0(t0)	! block 3
	lw	t0, -20(sp)	! block 3
	slli	t0, t0, 2	! block 3
	add	t0, t1, t0	! block 3
	lw	t0, 0(t0)	! block 3
	lw	t0, 0(t0)	! block 3
	fsw	f4, 0(t0)	! block 3
	fsw	f3, 4(t0)	! block 3
	fsw	f5, 8(t0)	! block 3
	lw	t0, -20(sp)	! block 3
	addi	t0, t0, 40	! block 3
	slli	t0, t0, 2	! block 3
	add	t0, t1, t0	! block 3
	lw	t0, 0(t0)	! block 3
	lw	t0, 0(t0)	! block 3
	fneg	f0, f3	! block 3
	fsw	f4, 0(t0)	! block 3
	fsw	f5, 4(t0)	! block 3
	fsw	f0, 8(t0)	! block 3
	lw	t0, -20(sp)	! block 3
	addi	t0, t0, 80	! block 3
	slli	t0, t0, 2	! block 3
	add	t0, t1, t0	! block 3
	lw	t0, 0(t0)	! block 3
	lw	t0, 0(t0)	! block 3
	fneg	f0, f4	! block 3
	fneg	f1, f3	! block 3
	fsw	f5, 0(t0)	! block 3
	fsw	f0, 4(t0)	! block 3
	fsw	f1, 8(t0)	! block 3
	lw	t0, -20(sp)	! block 3
	addi	t0, t0, 1	! block 3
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
	lw	t0, -20(sp)	! block 3
	addi	t0, t0, 41	! block 3
	slli	t0, t0, 2	! block 3
	add	t0, t1, t0	! block 3
	lw	t0, 0(t0)	! block 3
	lw	t0, 0(t0)	! block 3
	fneg	f0, f4	! block 3
	fneg	f1, f5	! block 3
	fsw	f0, 0(t0)	! block 3
	fsw	f1, 4(t0)	! block 3
	fsw	f3, 8(t0)	! block 3
	lw	t0, -20(sp)	! block 3
	addi	t0, t0, 81	! block 3
	slli	t0, t0, 2	! block 3
	add	t0, t1, t0	! block 3
	lw	t0, 0(t0)	! block 3
	lw	t0, 0(t0)	! block 3
	fneg	f0, f5	! block 3
	fsw	f0, 0(t0)	! block 3
	fsw	f4, 4(t0)	! block 3
	fsw	f3, 8(t0)	! block 3
	ret
bge_else.18857:
	fmul	f0, f1, f1	! block 4
	la	tmp, l.14243	
	flw	f1, 0(tmp)	! block 4
	fadd	f0, f0, f1	! block 4
	fsqrt	f0, f0	! block 4
	fsw	f0, -24(sp)	! block 4
	la	tmp, l.12659	
	flw	f1, 0(tmp)	! block 4
	flw	f0, -24(sp)	! block 4
	finv	f0, f0	! block 4
	fmul	f0, f1, f0	! block 4
	subi	sp, sp, 32	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, atan.2523	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 32	! block 4
	flw	f1, -8(sp)	! block 4
	fmul	f0, f1, f0	! block 4
	fsw	f0, -28(sp)	! block 4
	la	tmp, inv_two_pi.2496	
	flw	f1, 0(tmp)	! block 4
	flw	f0, -28(sp)	! block 4
	fmul	f0, f0, f1	! block 4
	floor	f1, f0	! block 4
	la	tmp, two_pi.2495	
	flw	f0, 0(tmp)	! block 4
	fmul	f1, f1, f0	! block 4
	flw	f0, -28(sp)	! block 4
	fsub	f0, f0, f1	! block 4
	la	tmp, l.12685	
	flw	f1, 0(tmp)	! block 4
	fless	t0, f1, f0	! block 4
	bne	t0, zero, beq_else.18858	
	la	tmp, two_pi.2495	
	flw	f1, 0(tmp)	! block 5
	fadd	f0, f0, f1	! block 5
	jal	zero, beq_cont.18859	
beq_else.18858:
beq_cont.18859:
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 7
	fless	t0, f0, f1	! block 7
	bne	t0, zero, beq_else.18860	
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 8
	fsub	f0, f0, f1	! block 8
	la	tmp, pi_half.2493	
	flw	f1, 0(tmp)	! block 8
	fless	t0, f0, f1	! block 8
	bne	t0, zero, beq_else.18862	
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 10
	fsub	f0, f1, f0	! block 10
	subi	sp, sp, 32	! block 10
	sw	ra, 0(sp)	! block 10
	jal	ra, sin_reduce_to_pi_quarter.2505	! block 10
	lw	ra, 0(sp)	! block 10
	addi	sp, sp, 32	! block 10
	jal	zero, beq_cont.18863	
beq_else.18862:
	subi	sp, sp, 32	! block 11
	sw	ra, 0(sp)	! block 11
	jal	ra, sin_reduce_to_pi_quarter.2505	! block 11
	lw	ra, 0(sp)	! block 11
	addi	sp, sp, 32	! block 11
beq_cont.18863:
	fneg	f0, f0	! block 12
	fsw	f0, -32(sp)	! block 12
	jal	zero, beq_cont.18861	
beq_else.18860:
	la	tmp, pi_half.2493	
	flw	f1, 0(tmp)	! block 9
	fless	t0, f0, f1	! block 9
	bne	t0, zero, beq_else.18864	
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 13
	fsub	f0, f1, f0	! block 13
	subi	sp, sp, 40	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, sin_reduce_to_pi_quarter.2505	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 40	! block 13
	fsw	f0, -32(sp)	! block 13
	jal	zero, beq_cont.18865	
beq_else.18864:
	subi	sp, sp, 40	! block 14
	sw	ra, 0(sp)	! block 14
	jal	ra, sin_reduce_to_pi_quarter.2505	! block 14
	lw	ra, 0(sp)	! block 14
	addi	sp, sp, 40	! block 14
	fsw	f0, -32(sp)	! block 14
beq_cont.18865:
beq_cont.18861:
	la	tmp, inv_two_pi.2496	
	flw	f1, 0(tmp)	! block 16
	flw	f0, -28(sp)	! block 16
	fmul	f0, f0, f1	! block 16
	floor	f1, f0	! block 16
	la	tmp, two_pi.2495	
	flw	f0, 0(tmp)	! block 16
	fmul	f1, f1, f0	! block 16
	flw	f0, -28(sp)	! block 16
	fsub	f0, f0, f1	! block 16
	la	tmp, l.12685	
	flw	f1, 0(tmp)	! block 16
	fless	t0, f1, f0	! block 16
	bne	t0, zero, beq_else.18866	
	la	tmp, two_pi.2495	
	flw	f1, 0(tmp)	! block 17
	fadd	f0, f0, f1	! block 17
	jal	zero, beq_cont.18867	
beq_else.18866:
beq_cont.18867:
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 19
	fless	t0, f0, f1	! block 19
	bne	t0, zero, beq_else.18868	
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 20
	fsub	f0, f0, f1	! block 20
	la	tmp, pi_half.2493	
	flw	f1, 0(tmp)	! block 20
	fless	t0, f0, f1	! block 20
	bne	t0, zero, beq_else.18870	
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 22
	fsub	f0, f1, f0	! block 22
	subi	sp, sp, 40	! block 22
	sw	ra, 0(sp)	! block 22
	jal	ra, cos_reduce_to_pi_quarter.2513	! block 22
	lw	ra, 0(sp)	! block 22
	addi	sp, sp, 40	! block 22
	fneg	f0, f0	! block 22
	jal	zero, beq_cont.18871	
beq_else.18870:
	subi	sp, sp, 40	! block 23
	sw	ra, 0(sp)	! block 23
	jal	ra, cos_reduce_to_pi_quarter.2513	! block 23
	lw	ra, 0(sp)	! block 23
	addi	sp, sp, 40	! block 23
beq_cont.18871:
	fneg	f0, f0	! block 24
	jal	zero, beq_cont.18869	
beq_else.18868:
	la	tmp, pi_half.2493	
	flw	f1, 0(tmp)	! block 21
	fless	t0, f0, f1	! block 21
	bne	t0, zero, beq_else.18872	
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 25
	fsub	f0, f1, f0	! block 25
	subi	sp, sp, 40	! block 25
	sw	ra, 0(sp)	! block 25
	jal	ra, cos_reduce_to_pi_quarter.2513	! block 25
	lw	ra, 0(sp)	! block 25
	addi	sp, sp, 40	! block 25
	fneg	f0, f0	! block 25
	jal	zero, beq_cont.18873	
beq_else.18872:
	subi	sp, sp, 40	! block 26
	sw	ra, 0(sp)	! block 26
	jal	ra, cos_reduce_to_pi_quarter.2513	! block 26
	lw	ra, 0(sp)	! block 26
	addi	sp, sp, 40	! block 26
beq_cont.18873:
beq_cont.18869:
	finv	f1, f0	! block 28
	flw	f0, -32(sp)	! block 28
	fmul	f1, f0, f1	! block 28
	flw	f0, -24(sp)	! block 28
	fmul	f0, f0, f1	! block 28
	fsw	f0, -36(sp)	! block 28
	lw	t0, -4(sp)	! block 28
	addi	t0, t0, 1	! block 28
	sw	t0, -40(sp)	! block 28
	flw	f0, -36(sp)	! block 28
	fmul	f0, f0, f0	! block 28
	la	tmp, l.14243	
	flw	f1, 0(tmp)	! block 28
	fadd	f0, f0, f1	! block 28
	fsqrt	f0, f0	! block 28
	fsw	f0, -44(sp)	! block 28
	la	tmp, l.12659	
	flw	f1, 0(tmp)	! block 28
	flw	f0, -44(sp)	! block 28
	finv	f0, f0	! block 28
	fmul	f0, f1, f0	! block 28
	subi	sp, sp, 48	! block 28
	sw	ra, 0(sp)	! block 28
	jal	ra, atan.2523	! block 28
	lw	ra, 0(sp)	! block 28
	addi	sp, sp, 48	! block 28
	flw	f1, -12(sp)	! block 28
	fmul	f0, f1, f0	! block 28
	fsw	f0, -48(sp)	! block 28
	la	tmp, inv_two_pi.2496	
	flw	f1, 0(tmp)	! block 28
	flw	f0, -48(sp)	! block 28
	fmul	f0, f0, f1	! block 28
	floor	f1, f0	! block 28
	la	tmp, two_pi.2495	
	flw	f0, 0(tmp)	! block 28
	fmul	f1, f1, f0	! block 28
	flw	f0, -48(sp)	! block 28
	fsub	f0, f0, f1	! block 28
	la	tmp, l.12685	
	flw	f1, 0(tmp)	! block 28
	fless	t0, f1, f0	! block 28
	bne	t0, zero, beq_else.18874	
	la	tmp, two_pi.2495	
	flw	f1, 0(tmp)	! block 29
	fadd	f0, f0, f1	! block 29
	jal	zero, beq_cont.18875	
beq_else.18874:
beq_cont.18875:
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 31
	fless	t0, f0, f1	! block 31
	bne	t0, zero, beq_else.18876	
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 32
	fsub	f0, f0, f1	! block 32
	la	tmp, pi_half.2493	
	flw	f1, 0(tmp)	! block 32
	fless	t0, f0, f1	! block 32
	bne	t0, zero, beq_else.18878	
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 34
	fsub	f0, f1, f0	! block 34
	subi	sp, sp, 56	! block 34
	sw	ra, 0(sp)	! block 34
	jal	ra, sin_reduce_to_pi_quarter.2505	! block 34
	lw	ra, 0(sp)	! block 34
	addi	sp, sp, 56	! block 34
	jal	zero, beq_cont.18879	
beq_else.18878:
	subi	sp, sp, 56	! block 35
	sw	ra, 0(sp)	! block 35
	jal	ra, sin_reduce_to_pi_quarter.2505	! block 35
	lw	ra, 0(sp)	! block 35
	addi	sp, sp, 56	! block 35
beq_cont.18879:
	fneg	f0, f0	! block 36
	fsw	f0, -52(sp)	! block 36
	jal	zero, beq_cont.18877	
beq_else.18876:
	la	tmp, pi_half.2493	
	flw	f1, 0(tmp)	! block 33
	fless	t0, f0, f1	! block 33
	bne	t0, zero, beq_else.18880	
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 37
	fsub	f0, f1, f0	! block 37
	subi	sp, sp, 56	! block 37
	sw	ra, 0(sp)	! block 37
	jal	ra, sin_reduce_to_pi_quarter.2505	! block 37
	lw	ra, 0(sp)	! block 37
	addi	sp, sp, 56	! block 37
	fsw	f0, -52(sp)	! block 37
	jal	zero, beq_cont.18881	
beq_else.18880:
	subi	sp, sp, 56	! block 38
	sw	ra, 0(sp)	! block 38
	jal	ra, sin_reduce_to_pi_quarter.2505	! block 38
	lw	ra, 0(sp)	! block 38
	addi	sp, sp, 56	! block 38
	fsw	f0, -52(sp)	! block 38
beq_cont.18881:
beq_cont.18877:
	la	tmp, inv_two_pi.2496	
	flw	f1, 0(tmp)	! block 40
	flw	f0, -48(sp)	! block 40
	fmul	f0, f0, f1	! block 40
	floor	f1, f0	! block 40
	la	tmp, two_pi.2495	
	flw	f0, 0(tmp)	! block 40
	fmul	f1, f1, f0	! block 40
	flw	f0, -48(sp)	! block 40
	fsub	f0, f0, f1	! block 40
	la	tmp, l.12685	
	flw	f1, 0(tmp)	! block 40
	fless	t0, f1, f0	! block 40
	bne	t0, zero, beq_else.18882	
	la	tmp, two_pi.2495	
	flw	f1, 0(tmp)	! block 41
	fadd	f0, f0, f1	! block 41
	jal	zero, beq_cont.18883	
beq_else.18882:
beq_cont.18883:
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 43
	fless	t0, f0, f1	! block 43
	bne	t0, zero, beq_else.18884	
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 44
	fsub	f0, f0, f1	! block 44
	la	tmp, pi_half.2493	
	flw	f1, 0(tmp)	! block 44
	fless	t0, f0, f1	! block 44
	bne	t0, zero, beq_else.18886	
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 46
	fsub	f0, f1, f0	! block 46
	subi	sp, sp, 56	! block 46
	sw	ra, 0(sp)	! block 46
	jal	ra, cos_reduce_to_pi_quarter.2513	! block 46
	lw	ra, 0(sp)	! block 46
	addi	sp, sp, 56	! block 46
	fneg	f0, f0	! block 46
	jal	zero, beq_cont.18887	
beq_else.18886:
	subi	sp, sp, 56	! block 47
	sw	ra, 0(sp)	! block 47
	jal	ra, cos_reduce_to_pi_quarter.2513	! block 47
	lw	ra, 0(sp)	! block 47
	addi	sp, sp, 56	! block 47
beq_cont.18887:
	fneg	f0, f0	! block 48
	jal	zero, beq_cont.18885	
beq_else.18884:
	la	tmp, pi_half.2493	
	flw	f1, 0(tmp)	! block 45
	fless	t0, f0, f1	! block 45
	bne	t0, zero, beq_else.18888	
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 49
	fsub	f0, f1, f0	! block 49
	subi	sp, sp, 56	! block 49
	sw	ra, 0(sp)	! block 49
	jal	ra, cos_reduce_to_pi_quarter.2513	! block 49
	lw	ra, 0(sp)	! block 49
	addi	sp, sp, 56	! block 49
	fneg	f0, f0	! block 49
	jal	zero, beq_cont.18889	
beq_else.18888:
	subi	sp, sp, 56	! block 50
	sw	ra, 0(sp)	! block 50
	jal	ra, cos_reduce_to_pi_quarter.2513	! block 50
	lw	ra, 0(sp)	! block 50
	addi	sp, sp, 56	! block 50
beq_cont.18889:
beq_cont.18885:
	finv	f1, f0	! block 52
	flw	f0, -52(sp)	! block 52
	fmul	f1, f0, f1	! block 52
	flw	f0, -44(sp)	! block 52
	fmul	f1, f0, f1	! block 52
	lw	t0, -40(sp)	! block 52
	flw	f0, -36(sp)	! block 52
	flw	f2, -8(sp)	! block 52
	flw	f3, -12(sp)	! block 52
	lw	t1, -16(sp)	! block 52
	lw	t2, -20(sp)	! block 52
	sw	t0, -4(sp)	! block 52
	fsw	f2, -8(sp)	! block 52
	fsw	f3, -12(sp)	! block 52
	sw	t1, -16(sp)	! block 52
	sw	t2, -20(sp)	! block 52
	beq zero, zero, 	loop.15038
calc_dirvecs.2966:
	sw	t0, -4(sp)	! block 1
	fsw	f0, -8(sp)	! block 1
	sw	t1, -12(sp)	! block 1
	sw	t2, -16(sp)	! block 1
loop.15149:
	lw	t0, -4(sp)	! block 2
	blt	t0, zero, bge_else.18890	
	lw	t0, -4(sp)	! block 3
	itof	f0, t0	! block 3
	la	tmp, l.12676	
	flw	f1, 0(tmp)	! block 3
	fmul	f0, f0, f1	! block 3
	la	tmp, l.15150	
	flw	f1, 0(tmp)	! block 3
	fsub	f2, f0, f1	! block 3
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 3
	mv	t0, zero	! block 3
	lw	t1, -12(sp)	! block 3
	lw	t2, -16(sp)	! block 3
	fmv	f1, f0	! block 3
	flw	f3, -8(sp)	! block 3
	subi	sp, sp, 24	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, calc_dirvec.2958	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 24	! block 3
	lw	t0, -4(sp)	! block 3
	itof	f0, t0	! block 3
	la	tmp, l.12676	
	flw	f1, 0(tmp)	! block 3
	fmul	f0, f0, f1	! block 3
	la	tmp, l.14243	
	flw	f1, 0(tmp)	! block 3
	fadd	f2, f0, f1	! block 3
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 3
	lw	t0, -16(sp)	! block 3
	addi	t2, t0, 2	! block 3
	mv	t0, zero	! block 3
	lw	t1, -12(sp)	! block 3
	fmv	f1, f0	! block 3
	flw	f3, -8(sp)	! block 3
	subi	sp, sp, 24	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, calc_dirvec.2958	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 24	! block 3
	lw	t0, -4(sp)	! block 3
	subi	t1, t0, 1	! block 3
	lw	t0, -12(sp)	! block 3
	addi	t0, t0, 1	! block 3
	li	t2, 5	! block 3
	blt	t0, t2, bge_else.18891	
	subi	t0, t0, 5	! block 5
	jal	zero, bge_cont.18892	
bge_else.18891:
bge_cont.18892:
	flw	f0, -8(sp)	! block 7
	lw	t2, -16(sp)	! block 7
	sw	t1, -4(sp)	! block 7
	fsw	f0, -8(sp)	! block 7
	sw	t0, -12(sp)	! block 7
	sw	t2, -16(sp)	! block 7
	beq zero, zero, 	loop.15149
bge_else.18890:
	ret
create_dirvecs.2980:
	sw	t0, -4(sp)	! block 1
loop.15169:
	lw	t0, -4(sp)	! block 2
	blt	t0, zero, bge_else.18893	
	li	t0, 120	! block 3
	sw	t0, -8(sp)	! block 3
	li	t0, 3	! block 3
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 16	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 16	! block 3
	sw	t0, -12(sp)	! block 3
	la	t0, n_objects.2462	
	lw	t0, 0(t0)	! block 3
	lw	t1, -12(sp)	! block 3
	subi	sp, sp, 16	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 16	! block 3
	mv	t1, hp	! block 3
	addi	hp, hp, 8	! block 3
	sw	t0, 4(t1)	! block 3
	lw	t0, -12(sp)	! block 3
	sw	t0, 0(t1)	! block 3
	lw	t0, -8(sp)	! block 3
	subi	sp, sp, 16	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 16	! block 3
	la	t2, dirvecs.2488	
	lw	t1, -4(sp)	! block 3
	slli	t1, t1, 2	! block 3
	add	t1, t2, t1	! block 3
	sw	t0, 0(t1)	! block 3
	la	t1, dirvecs.2488	
	lw	t0, -4(sp)	! block 3
	slli	t0, t0, 2	! block 3
	add	t0, t1, t0	! block 3
	lw	t0, 0(t0)	! block 3
	sw	t0, -16(sp)	! block 3
	li	t0, 118	! block 3
	sw	t0, -20(sp)	! block 3
loop.15185:
	lw	t0, -20(sp)	! block 5
	blt	t0, zero, bge_else.18894	
	li	t0, 3	! block 6
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 6
	subi	sp, sp, 24	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, min_caml_create_float_array	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 24	! block 6
	sw	t0, -24(sp)	! block 6
	la	t0, n_objects.2462	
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
	lw	t0, -20(sp)	! block 6
	slli	t2, t0, 2	! block 6
	lw	t0, -16(sp)	! block 6
	add	t0, t0, t2	! block 6
	sw	t1, 0(t0)	! block 6
	lw	t0, -20(sp)	! block 6
	subi	t0, t0, 1	! block 6
	lw	t1, -16(sp)	! block 6
	sw	t1, -16(sp)	! block 6
	sw	t0, -20(sp)	! block 6
	beq zero, zero, 	loop.15185
	jal	zero, bge_cont.18895	
bge_else.18894:
bge_cont.18895:
	lw	t0, -4(sp)	! block 9
	subi	t0, t0, 1	! block 9
	sw	t0, -4(sp)	! block 9
	beq zero, zero, 	loop.15169
bge_else.18893:
	ret
setup_rect_reflection.2996:
	slli	t0, t0, 2	! block 1
	sw	t0, -4(sp)	! block 1
	la	t0, n_reflections.2491	
	lw	t0, 0(t0)	! block 1
	sw	t0, -8(sp)	! block 1
	la	tmp, l.12659	
	flw	f0, 0(tmp)	! block 1
	lw	t0, 28(t1)	! block 1
	flw	f1, 0(t0)	! block 1
	fsub	f0, f0, f1	! block 1
	fsw	f0, -12(sp)	! block 1
	la	t0, light.2466	
	flw	f0, 0(t0)	! block 1
	fneg	f0, f0	! block 1
	fsw	f0, -16(sp)	! block 1
	la	t0, light.2466	
	flw	f0, 4(t0)	! block 1
	fneg	f0, f0	! block 1
	fsw	f0, -20(sp)	! block 1
	la	t0, light.2466	
	flw	f0, 8(t0)	! block 1
	fneg	f0, f0	! block 1
	fsw	f0, -24(sp)	! block 1
	lw	t0, -4(sp)	! block 1
	addi	t0, t0, 1	! block 1
	sw	t0, -28(sp)	! block 1
	la	t0, light.2466	
	flw	f0, 0(t0)	! block 1
	fsw	f0, -32(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	sw	t0, -36(sp)	! block 1
	la	t0, n_objects.2462	
	lw	t0, 0(t0)	! block 1
	lw	t1, -36(sp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 8	! block 1
	sw	t0, 4(t1)	! block 1
	lw	t0, -36(sp)	! block 1
	sw	t0, 0(t1)	! block 1
	sw	t1, -40(sp)	! block 1
	lw	t0, -36(sp)	! block 1
	flw	f0, -32(sp)	! block 1
	fsw	f0, 0(t0)	! block 1
	lw	t0, -36(sp)	! block 1
	flw	f0, -20(sp)	! block 1
	fsw	f0, 4(t0)	! block 1
	lw	t0, -36(sp)	! block 1
	flw	f0, -24(sp)	! block 1
	fsw	f0, 8(t0)	! block 1
	la	t0, n_objects.2462	
	lw	t0, 0(t0)	! block 1
	li	t1, 1	! block 1
	sw	t1, -44(sp)	! block 1
	subi	t0, t0, 1	! block 1
	lw	t1, -40(sp)	! block 1
	sw	t1, -48(sp)	! block 1
	sw	t0, -52(sp)	! block 1
loop.15224:
	lw	t0, -52(sp)	! block 2
	blt	t0, zero, bge_else.18896	
	la	t1, objects.2463	
	lw	t0, -52(sp)	! block 3
	slli	t0, t0, 2	! block 3
	add	t0, t1, t0	! block 3
	lw	t1, 0(t0)	! block 3
	lw	t0, -48(sp)	! block 3
	lw	t0, 4(t0)	! block 3
	sw	t0, -56(sp)	! block 3
	lw	t0, -48(sp)	! block 3
	lw	t0, 0(t0)	! block 3
	lw	t2, 4(t1)	! block 3
	lw	t3, -44(sp)	! block 3
	bne	t2, t3, beq_else.18898	
	subi	sp, sp, 64	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, setup_rect_table.2751	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 64	! block 5
	lw	t1, -52(sp)	! block 5
	slli	t2, t1, 2	! block 5
	lw	t1, -56(sp)	! block 5
	add	t1, t1, t2	! block 5
	sw	t0, 0(t1)	! block 5
	jal	zero, beq_cont.18899	
beq_else.18898:
	li	t3, 2	! block 6
	bne	t2, t3, beq_else.18900	
	subi	sp, sp, 64	! block 7
	sw	ra, 0(sp)	! block 7
	jal	ra, setup_surface_table.2754	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 64	! block 7
	lw	t1, -52(sp)	! block 7
	slli	t2, t1, 2	! block 7
	lw	t1, -56(sp)	! block 7
	add	t1, t1, t2	! block 7
	sw	t0, 0(t1)	! block 7
	jal	zero, beq_cont.18901	
beq_else.18900:
	subi	sp, sp, 64	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, setup_second_table.2757	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 64	! block 8
	lw	t1, -52(sp)	! block 8
	slli	t2, t1, 2	! block 8
	lw	t1, -56(sp)	! block 8
	add	t1, t1, t2	! block 8
	sw	t0, 0(t1)	! block 8
beq_cont.18901:
beq_cont.18899:
	lw	t0, -52(sp)	! block 10
	subi	t0, t0, 1	! block 10
	lw	t1, -48(sp)	! block 10
	sw	t1, -48(sp)	! block 10
	sw	t0, -52(sp)	! block 10
	beq zero, zero, 	loop.15224
	jal	zero, bge_cont.18897	
bge_else.18896:
bge_cont.18897:
	mv	t0, hp	! block 12
	addi	hp, hp, 16	! block 12
	flw	f0, -12(sp)	! block 12
	fsw	f0, 8(t0)	! block 12
	lw	t1, -40(sp)	! block 12
	sw	t1, 4(t0)	! block 12
	lw	t1, -28(sp)	! block 12
	sw	t1, 0(t0)	! block 12
	la	t2, reflections.2490	
	lw	t1, -8(sp)	! block 12
	slli	t1, t1, 2	! block 12
	add	t1, t2, t1	! block 12
	sw	t0, 0(t1)	! block 12
	lw	t0, -8(sp)	! block 12
	addi	t0, t0, 1	! block 12
	sw	t0, -60(sp)	! block 12
	lw	t0, -4(sp)	! block 12
	addi	t0, t0, 2	! block 12
	sw	t0, -64(sp)	! block 12
	la	t0, light.2466	
	flw	f0, 4(t0)	! block 12
	fsw	f0, -68(sp)	! block 12
	li	t0, 3	! block 12
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 12
	subi	sp, sp, 72	! block 12
	sw	ra, 0(sp)	! block 12
	jal	ra, min_caml_create_float_array	! block 12
	lw	ra, 0(sp)	! block 12
	addi	sp, sp, 72	! block 12
	sw	t0, -72(sp)	! block 12
	la	t0, n_objects.2462	
	lw	t0, 0(t0)	! block 12
	lw	t1, -72(sp)	! block 12
	subi	sp, sp, 80	! block 12
	sw	ra, 0(sp)	! block 12
	jal	ra, min_caml_create_array	! block 12
	lw	ra, 0(sp)	! block 12
	addi	sp, sp, 80	! block 12
	mv	t1, hp	! block 12
	addi	hp, hp, 8	! block 12
	sw	t0, 4(t1)	! block 12
	lw	t0, -72(sp)	! block 12
	sw	t0, 0(t1)	! block 12
	sw	t1, -76(sp)	! block 12
	lw	t0, -72(sp)	! block 12
	flw	f0, -16(sp)	! block 12
	fsw	f0, 0(t0)	! block 12
	lw	t0, -72(sp)	! block 12
	flw	f0, -68(sp)	! block 12
	fsw	f0, 4(t0)	! block 12
	lw	t0, -72(sp)	! block 12
	flw	f0, -24(sp)	! block 12
	fsw	f0, 8(t0)	! block 12
	la	t0, n_objects.2462	
	lw	t0, 0(t0)	! block 12
	li	t1, 1	! block 12
	sw	t1, -80(sp)	! block 12
	subi	t0, t0, 1	! block 12
	lw	t1, -76(sp)	! block 12
	sw	t1, -84(sp)	! block 12
	sw	t0, -88(sp)	! block 12
loop.15260:
	lw	t0, -88(sp)	! block 13
	blt	t0, zero, bge_else.18902	
	la	t1, objects.2463	
	lw	t0, -88(sp)	! block 14
	slli	t0, t0, 2	! block 14
	add	t0, t1, t0	! block 14
	lw	t1, 0(t0)	! block 14
	lw	t0, -84(sp)	! block 14
	lw	t0, 4(t0)	! block 14
	sw	t0, -92(sp)	! block 14
	lw	t0, -84(sp)	! block 14
	lw	t0, 0(t0)	! block 14
	lw	t2, 4(t1)	! block 14
	lw	t3, -80(sp)	! block 14
	bne	t2, t3, beq_else.18904	
	subi	sp, sp, 96	! block 16
	sw	ra, 0(sp)	! block 16
	jal	ra, setup_rect_table.2751	! block 16
	lw	ra, 0(sp)	! block 16
	addi	sp, sp, 96	! block 16
	lw	t1, -88(sp)	! block 16
	slli	t2, t1, 2	! block 16
	lw	t1, -92(sp)	! block 16
	add	t1, t1, t2	! block 16
	sw	t0, 0(t1)	! block 16
	jal	zero, beq_cont.18905	
beq_else.18904:
	li	t3, 2	! block 17
	bne	t2, t3, beq_else.18906	
	subi	sp, sp, 96	! block 18
	sw	ra, 0(sp)	! block 18
	jal	ra, setup_surface_table.2754	! block 18
	lw	ra, 0(sp)	! block 18
	addi	sp, sp, 96	! block 18
	lw	t1, -88(sp)	! block 18
	slli	t2, t1, 2	! block 18
	lw	t1, -92(sp)	! block 18
	add	t1, t1, t2	! block 18
	sw	t0, 0(t1)	! block 18
	jal	zero, beq_cont.18907	
beq_else.18906:
	subi	sp, sp, 96	! block 19
	sw	ra, 0(sp)	! block 19
	jal	ra, setup_second_table.2757	! block 19
	lw	ra, 0(sp)	! block 19
	addi	sp, sp, 96	! block 19
	lw	t1, -88(sp)	! block 19
	slli	t2, t1, 2	! block 19
	lw	t1, -92(sp)	! block 19
	add	t1, t1, t2	! block 19
	sw	t0, 0(t1)	! block 19
beq_cont.18907:
beq_cont.18905:
	lw	t0, -88(sp)	! block 21
	subi	t0, t0, 1	! block 21
	lw	t1, -84(sp)	! block 21
	sw	t1, -84(sp)	! block 21
	sw	t0, -88(sp)	! block 21
	beq zero, zero, 	loop.15260
	jal	zero, bge_cont.18903	
bge_else.18902:
bge_cont.18903:
	mv	t0, hp	! block 23
	addi	hp, hp, 16	! block 23
	flw	f0, -12(sp)	! block 23
	fsw	f0, 8(t0)	! block 23
	lw	t1, -76(sp)	! block 23
	sw	t1, 4(t0)	! block 23
	lw	t1, -64(sp)	! block 23
	sw	t1, 0(t0)	! block 23
	la	t2, reflections.2490	
	lw	t1, -60(sp)	! block 23
	slli	t1, t1, 2	! block 23
	add	t1, t2, t1	! block 23
	sw	t0, 0(t1)	! block 23
	lw	t0, -8(sp)	! block 23
	addi	t0, t0, 2	! block 23
	sw	t0, -96(sp)	! block 23
	li	t0, 3	! block 23
	lw	t1, -4(sp)	! block 23
	addi	t1, t1, 3	! block 23
	sw	t1, -100(sp)	! block 23
	la	t1, light.2466	
	flw	f0, 8(t1)	! block 23
	fsw	f0, -104(sp)	! block 23
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 23
	subi	sp, sp, 112	! block 23
	sw	ra, 0(sp)	! block 23
	jal	ra, min_caml_create_float_array	! block 23
	lw	ra, 0(sp)	! block 23
	addi	sp, sp, 112	! block 23
	sw	t0, -108(sp)	! block 23
	la	t0, n_objects.2462	
	lw	t0, 0(t0)	! block 23
	lw	t1, -108(sp)	! block 23
	subi	sp, sp, 112	! block 23
	sw	ra, 0(sp)	! block 23
	jal	ra, min_caml_create_array	! block 23
	lw	ra, 0(sp)	! block 23
	addi	sp, sp, 112	! block 23
	mv	t1, hp	! block 23
	addi	hp, hp, 8	! block 23
	sw	t0, 4(t1)	! block 23
	lw	t0, -108(sp)	! block 23
	sw	t0, 0(t1)	! block 23
	sw	t1, -112(sp)	! block 23
	lw	t0, -108(sp)	! block 23
	flw	f0, -16(sp)	! block 23
	fsw	f0, 0(t0)	! block 23
	lw	t0, -108(sp)	! block 23
	flw	f0, -20(sp)	! block 23
	fsw	f0, 4(t0)	! block 23
	lw	t0, -108(sp)	! block 23
	flw	f0, -104(sp)	! block 23
	fsw	f0, 8(t0)	! block 23
	la	t0, n_objects.2462	
	lw	t0, 0(t0)	! block 23
	li	t1, 1	! block 23
	sw	t1, -116(sp)	! block 23
	subi	t0, t0, 1	! block 23
	lw	t1, -112(sp)	! block 23
	sw	t1, -120(sp)	! block 23
	sw	t0, -124(sp)	! block 23
loop.15296:
	lw	t0, -124(sp)	! block 24
	blt	t0, zero, bge_else.18908	
	la	t1, objects.2463	
	lw	t0, -124(sp)	! block 25
	slli	t0, t0, 2	! block 25
	add	t0, t1, t0	! block 25
	lw	t1, 0(t0)	! block 25
	lw	t0, -120(sp)	! block 25
	lw	t0, 4(t0)	! block 25
	sw	t0, -128(sp)	! block 25
	lw	t0, -120(sp)	! block 25
	lw	t0, 0(t0)	! block 25
	lw	t2, 4(t1)	! block 25
	lw	t3, -116(sp)	! block 25
	bne	t2, t3, beq_else.18910	
	subi	sp, sp, 136	! block 27
	sw	ra, 0(sp)	! block 27
	jal	ra, setup_rect_table.2751	! block 27
	lw	ra, 0(sp)	! block 27
	addi	sp, sp, 136	! block 27
	lw	t1, -124(sp)	! block 27
	slli	t2, t1, 2	! block 27
	lw	t1, -128(sp)	! block 27
	add	t1, t1, t2	! block 27
	sw	t0, 0(t1)	! block 27
	jal	zero, beq_cont.18911	
beq_else.18910:
	li	t3, 2	! block 28
	bne	t2, t3, beq_else.18912	
	subi	sp, sp, 136	! block 29
	sw	ra, 0(sp)	! block 29
	jal	ra, setup_surface_table.2754	! block 29
	lw	ra, 0(sp)	! block 29
	addi	sp, sp, 136	! block 29
	lw	t1, -124(sp)	! block 29
	slli	t2, t1, 2	! block 29
	lw	t1, -128(sp)	! block 29
	add	t1, t1, t2	! block 29
	sw	t0, 0(t1)	! block 29
	jal	zero, beq_cont.18913	
beq_else.18912:
	subi	sp, sp, 136	! block 30
	sw	ra, 0(sp)	! block 30
	jal	ra, setup_second_table.2757	! block 30
	lw	ra, 0(sp)	! block 30
	addi	sp, sp, 136	! block 30
	lw	t1, -124(sp)	! block 30
	slli	t2, t1, 2	! block 30
	lw	t1, -128(sp)	! block 30
	add	t1, t1, t2	! block 30
	sw	t0, 0(t1)	! block 30
beq_cont.18913:
beq_cont.18911:
	lw	t0, -124(sp)	! block 32
	subi	t0, t0, 1	! block 32
	lw	t1, -120(sp)	! block 32
	sw	t1, -120(sp)	! block 32
	sw	t0, -124(sp)	! block 32
	beq zero, zero, 	loop.15296
	jal	zero, bge_cont.18909	
bge_else.18908:
bge_cont.18909:
	mv	t0, hp	! block 34
	addi	hp, hp, 16	! block 34
	flw	f0, -12(sp)	! block 34
	fsw	f0, 8(t0)	! block 34
	lw	t1, -112(sp)	! block 34
	sw	t1, 4(t0)	! block 34
	lw	t1, -100(sp)	! block 34
	sw	t1, 0(t0)	! block 34
	la	t2, reflections.2490	
	lw	t1, -96(sp)	! block 34
	slli	t1, t1, 2	! block 34
	add	t1, t2, t1	! block 34
	sw	t0, 0(t1)	! block 34
	lw	t0, -8(sp)	! block 34
	addi	t1, t0, 3	! block 34
	la	t0, n_reflections.2491	
	sw	t1, 0(t0)	! block 34
	ret
setup_surface_reflection.2999:
	slli	t0, t0, 2	! block 1
	addi	t0, t0, 1	! block 1
	sw	t0, -4(sp)	! block 1
	la	t0, n_reflections.2491	
	lw	t0, 0(t0)	! block 1
	sw	t0, -8(sp)	! block 1
	la	tmp, l.12659	
	flw	f0, 0(tmp)	! block 1
	lw	t0, 28(t1)	! block 1
	flw	f1, 0(t0)	! block 1
	fsub	f0, f0, f1	! block 1
	fsw	f0, -12(sp)	! block 1
	lw	t2, 16(t1)	! block 1
	la	t0, light.2466	
	flw	f0, 0(t0)	! block 1
	flw	f1, 0(t2)	! block 1
	fmul	f1, f0, f1	! block 1
	la	t0, light.2466	
	flw	f3, 4(t0)	! block 1
	flw	f2, 4(t2)	! block 1
	fmul	f2, f3, f2	! block 1
	fadd	f1, f1, f2	! block 1
	la	t0, light.2466	
	flw	f4, 8(t0)	! block 1
	flw	f2, 8(t2)	! block 1
	fmul	f2, f4, f2	! block 1
	fadd	f5, f1, f2	! block 1
	la	tmp, l.13022	
	flw	f1, 0(tmp)	! block 1
	lw	t0, 16(t1)	! block 1
	flw	f2, 0(t0)	! block 1
	fmul	f2, f1, f2	! block 1
	fmul	f2, f2, f5	! block 1
	fsub	f0, f2, f0	! block 1
	fsw	f0, -16(sp)	! block 1
	lw	t0, 16(t1)	! block 1
	flw	f0, 4(t0)	! block 1
	fmul	f0, f1, f0	! block 1
	fmul	f0, f0, f5	! block 1
	fsub	f0, f0, f3	! block 1
	fsw	f0, -20(sp)	! block 1
	lw	t0, 16(t1)	! block 1
	flw	f0, 8(t0)	! block 1
	fmul	f0, f1, f0	! block 1
	fmul	f0, f0, f5	! block 1
	fsub	f0, f0, f4	! block 1
	fsw	f0, -24(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	sw	t0, -28(sp)	! block 1
	la	t0, n_objects.2462	
	lw	t0, 0(t0)	! block 1
	lw	t1, -28(sp)	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 8	! block 1
	sw	t0, 4(t1)	! block 1
	lw	t0, -28(sp)	! block 1
	sw	t0, 0(t1)	! block 1
	sw	t1, -32(sp)	! block 1
	lw	t0, -28(sp)	! block 1
	flw	f0, -16(sp)	! block 1
	fsw	f0, 0(t0)	! block 1
	lw	t0, -28(sp)	! block 1
	flw	f0, -20(sp)	! block 1
	fsw	f0, 4(t0)	! block 1
	lw	t0, -28(sp)	! block 1
	flw	f0, -24(sp)	! block 1
	fsw	f0, 8(t0)	! block 1
	la	t0, n_objects.2462	
	lw	t0, 0(t0)	! block 1
	li	t1, 1	! block 1
	sw	t1, -36(sp)	! block 1
	subi	t0, t0, 1	! block 1
	lw	t1, -32(sp)	! block 1
	sw	t1, -40(sp)	! block 1
	sw	t0, -44(sp)	! block 1
loop.15347:
	lw	t0, -44(sp)	! block 2
	blt	t0, zero, bge_else.18914	
	la	t1, objects.2463	
	lw	t0, -44(sp)	! block 3
	slli	t0, t0, 2	! block 3
	add	t0, t1, t0	! block 3
	lw	t1, 0(t0)	! block 3
	lw	t0, -40(sp)	! block 3
	lw	t0, 4(t0)	! block 3
	sw	t0, -48(sp)	! block 3
	lw	t0, -40(sp)	! block 3
	lw	t0, 0(t0)	! block 3
	lw	t2, 4(t1)	! block 3
	lw	t3, -36(sp)	! block 3
	bne	t2, t3, beq_else.18916	
	subi	sp, sp, 56	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, setup_rect_table.2751	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 56	! block 5
	lw	t1, -44(sp)	! block 5
	slli	t2, t1, 2	! block 5
	lw	t1, -48(sp)	! block 5
	add	t1, t1, t2	! block 5
	sw	t0, 0(t1)	! block 5
	jal	zero, beq_cont.18917	
beq_else.18916:
	li	t3, 2	! block 6
	bne	t2, t3, beq_else.18918	
	subi	sp, sp, 56	! block 7
	sw	ra, 0(sp)	! block 7
	jal	ra, setup_surface_table.2754	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 56	! block 7
	lw	t1, -44(sp)	! block 7
	slli	t2, t1, 2	! block 7
	lw	t1, -48(sp)	! block 7
	add	t1, t1, t2	! block 7
	sw	t0, 0(t1)	! block 7
	jal	zero, beq_cont.18919	
beq_else.18918:
	subi	sp, sp, 56	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, setup_second_table.2757	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 56	! block 8
	lw	t1, -44(sp)	! block 8
	slli	t2, t1, 2	! block 8
	lw	t1, -48(sp)	! block 8
	add	t1, t1, t2	! block 8
	sw	t0, 0(t1)	! block 8
beq_cont.18919:
beq_cont.18917:
	lw	t0, -44(sp)	! block 10
	subi	t0, t0, 1	! block 10
	lw	t1, -40(sp)	! block 10
	sw	t1, -40(sp)	! block 10
	sw	t0, -44(sp)	! block 10
	beq zero, zero, 	loop.15347
	jal	zero, bge_cont.18915	
bge_else.18914:
bge_cont.18915:
	mv	t0, hp	! block 12
	addi	hp, hp, 16	! block 12
	flw	f0, -12(sp)	! block 12
	fsw	f0, 8(t0)	! block 12
	lw	t1, -32(sp)	! block 12
	sw	t1, 4(t0)	! block 12
	lw	t1, -4(sp)	! block 12
	sw	t1, 0(t0)	! block 12
	la	t2, reflections.2490	
	lw	t1, -8(sp)	! block 12
	slli	t1, t1, 2	! block 12
	add	t1, t2, t1	! block 12
	sw	t0, 0(t1)	! block 12
	lw	t0, -8(sp)	! block 12
	addi	t1, t0, 1	! block 12
	la	t0, n_reflections.2491	
	sw	t1, 0(t0)	! block 12
	ret
rt.3004:
	sw	t2, -4(sp)	! block 1
	la	t2, image_size.2479	
	sw	t0, 0(t2)	! block 1
	la	t2, image_size.2479	
	sw	t1, 4(t2)	! block 1
	srai	t3, t0, 1	! block 1
	la	t2, image_center.2480	
	sw	t3, 0(t2)	! block 1
	srai	t1, t1, 1	! block 1
	la	t2, image_center.2480	
	sw	t1, 4(t2)	! block 1
	la	tmp, l.15377	
	flw	f0, 0(tmp)	! block 1
	itof	f1, t0	! block 1
	finv	f1, f1	! block 1
	fmul	f0, f0, f1	! block 1
	la	t0, scan_pitch.2481	
	fsw	f0, 0(t0)	! block 1
	la	t0, image_size.2479	
	lw	t0, 0(t0)	! block 1
	sw	t0, -8(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	sw	t0, -12(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	mv	t1, t0	! block 1
	li	t0, 5	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	sw	t0, -16(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	lw	t1, -16(sp)	! block 1
	sw	t0, 4(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	lw	t1, -16(sp)	! block 1
	sw	t0, 8(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	lw	t1, -16(sp)	! block 1
	sw	t0, 12(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	lw	t1, -16(sp)	! block 1
	sw	t0, 16(t1)	! block 1
	li	t0, 5	! block 1
	mv	t1, zero	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	sw	t0, -20(sp)	! block 1
	li	t0, 5	! block 1
	mv	t1, zero	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	sw	t0, -24(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	mv	t1, t0	! block 1
	li	t0, 5	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	sw	t0, -28(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	lw	t1, -28(sp)	! block 1
	sw	t0, 4(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	lw	t1, -28(sp)	! block 1
	sw	t0, 8(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	lw	t1, -28(sp)	! block 1
	sw	t0, 12(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	lw	t1, -28(sp)	! block 1
	sw	t0, 16(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	mv	t1, t0	! block 1
	li	t0, 5	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	sw	t0, -32(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	lw	t1, -32(sp)	! block 1
	sw	t0, 4(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	lw	t1, -32(sp)	! block 1
	sw	t0, 8(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	lw	t1, -32(sp)	! block 1
	sw	t0, 12(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	lw	t1, -32(sp)	! block 1
	sw	t0, 16(t1)	! block 1
	li	t0, 1	! block 1
	mv	t1, zero	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	sw	t0, -36(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	mv	t1, t0	! block 1
	li	t0, 5	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	sw	t0, -40(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	lw	t1, -40(sp)	! block 1
	sw	t0, 4(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	lw	t1, -40(sp)	! block 1
	sw	t0, 8(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	lw	t1, -40(sp)	! block 1
	sw	t0, 12(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	lw	t1, -40(sp)	! block 1
	sw	t0, 16(t1)	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 32	! block 1
	lw	t0, -40(sp)	! block 1
	sw	t0, 28(t1)	! block 1
	lw	t0, -36(sp)	! block 1
	sw	t0, 24(t1)	! block 1
	lw	t0, -32(sp)	! block 1
	sw	t0, 20(t1)	! block 1
	lw	t0, -28(sp)	! block 1
	sw	t0, 16(t1)	! block 1
	lw	t0, -24(sp)	! block 1
	sw	t0, 12(t1)	! block 1
	lw	t0, -20(sp)	! block 1
	sw	t0, 8(t1)	! block 1
	lw	t0, -16(sp)	! block 1
	sw	t0, 4(t1)	! block 1
	lw	t0, -12(sp)	! block 1
	sw	t0, 0(t1)	! block 1
	lw	t0, -8(sp)	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	la	t1, image_size.2479	
	lw	t1, 0(t1)	! block 1
	subi	t1, t1, 2	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, init_line_elements.2948	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	sw	t0, -44(sp)	! block 1
	la	t0, image_size.2479	
	lw	t0, 0(t0)	! block 1
	sw	t0, -48(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 56	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 56	! block 1
	sw	t0, -52(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 56	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 56	! block 1
	mv	t1, t0	! block 1
	li	t0, 5	! block 1
	subi	sp, sp, 56	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 56	! block 1
	sw	t0, -56(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 64	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 64	! block 1
	lw	t1, -56(sp)	! block 1
	sw	t0, 4(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 64	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 64	! block 1
	lw	t1, -56(sp)	! block 1
	sw	t0, 8(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 64	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 64	! block 1
	lw	t1, -56(sp)	! block 1
	sw	t0, 12(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 64	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 64	! block 1
	lw	t1, -56(sp)	! block 1
	sw	t0, 16(t1)	! block 1
	li	t0, 5	! block 1
	mv	t1, zero	! block 1
	subi	sp, sp, 64	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 64	! block 1
	sw	t0, -60(sp)	! block 1
	li	t0, 5	! block 1
	mv	t1, zero	! block 1
	subi	sp, sp, 64	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 64	! block 1
	sw	t0, -64(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 72	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 72	! block 1
	mv	t1, t0	! block 1
	li	t0, 5	! block 1
	subi	sp, sp, 72	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 72	! block 1
	sw	t0, -68(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 72	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 72	! block 1
	lw	t1, -68(sp)	! block 1
	sw	t0, 4(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 72	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 72	! block 1
	lw	t1, -68(sp)	! block 1
	sw	t0, 8(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 72	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 72	! block 1
	lw	t1, -68(sp)	! block 1
	sw	t0, 12(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 72	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 72	! block 1
	lw	t1, -68(sp)	! block 1
	sw	t0, 16(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 72	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 72	! block 1
	mv	t1, t0	! block 1
	li	t0, 5	! block 1
	subi	sp, sp, 72	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 72	! block 1
	sw	t0, -72(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 80	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 80	! block 1
	lw	t1, -72(sp)	! block 1
	sw	t0, 4(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 80	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 80	! block 1
	lw	t1, -72(sp)	! block 1
	sw	t0, 8(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 80	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 80	! block 1
	lw	t1, -72(sp)	! block 1
	sw	t0, 12(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 80	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 80	! block 1
	lw	t1, -72(sp)	! block 1
	sw	t0, 16(t1)	! block 1
	li	t0, 1	! block 1
	mv	t1, zero	! block 1
	subi	sp, sp, 80	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 80	! block 1
	sw	t0, -76(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 80	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 80	! block 1
	mv	t1, t0	! block 1
	li	t0, 5	! block 1
	subi	sp, sp, 80	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 80	! block 1
	sw	t0, -80(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 88	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 88	! block 1
	lw	t1, -80(sp)	! block 1
	sw	t0, 4(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 88	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 88	! block 1
	lw	t1, -80(sp)	! block 1
	sw	t0, 8(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 88	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 88	! block 1
	lw	t1, -80(sp)	! block 1
	sw	t0, 12(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 88	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 88	! block 1
	lw	t1, -80(sp)	! block 1
	sw	t0, 16(t1)	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 32	! block 1
	lw	t0, -80(sp)	! block 1
	sw	t0, 28(t1)	! block 1
	lw	t0, -76(sp)	! block 1
	sw	t0, 24(t1)	! block 1
	lw	t0, -72(sp)	! block 1
	sw	t0, 20(t1)	! block 1
	lw	t0, -68(sp)	! block 1
	sw	t0, 16(t1)	! block 1
	lw	t0, -64(sp)	! block 1
	sw	t0, 12(t1)	! block 1
	lw	t0, -60(sp)	! block 1
	sw	t0, 8(t1)	! block 1
	lw	t0, -56(sp)	! block 1
	sw	t0, 4(t1)	! block 1
	lw	t0, -52(sp)	! block 1
	sw	t0, 0(t1)	! block 1
	lw	t0, -48(sp)	! block 1
	subi	sp, sp, 88	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 88	! block 1
	la	t1, image_size.2479	
	lw	t1, 0(t1)	! block 1
	subi	t1, t1, 2	! block 1
	subi	sp, sp, 88	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, init_line_elements.2948	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 88	! block 1
	sw	t0, -84(sp)	! block 1
	la	t0, image_size.2479	
	lw	t0, 0(t0)	! block 1
	sw	t0, -88(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 96	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 96	! block 1
	sw	t0, -92(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 96	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 96	! block 1
	mv	t1, t0	! block 1
	li	t0, 5	! block 1
	subi	sp, sp, 96	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 96	! block 1
	sw	t0, -96(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 104	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 104	! block 1
	lw	t1, -96(sp)	! block 1
	sw	t0, 4(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 104	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 104	! block 1
	lw	t1, -96(sp)	! block 1
	sw	t0, 8(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 104	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 104	! block 1
	lw	t1, -96(sp)	! block 1
	sw	t0, 12(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 104	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 104	! block 1
	lw	t1, -96(sp)	! block 1
	sw	t0, 16(t1)	! block 1
	li	t0, 5	! block 1
	mv	t1, zero	! block 1
	subi	sp, sp, 104	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 104	! block 1
	sw	t0, -100(sp)	! block 1
	li	t0, 5	! block 1
	mv	t1, zero	! block 1
	subi	sp, sp, 104	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 104	! block 1
	sw	t0, -104(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12685	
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
	sw	t0, -108(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 112	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 112	! block 1
	lw	t1, -108(sp)	! block 1
	sw	t0, 4(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 112	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 112	! block 1
	lw	t1, -108(sp)	! block 1
	sw	t0, 8(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 112	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 112	! block 1
	lw	t1, -108(sp)	! block 1
	sw	t0, 12(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 112	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 112	! block 1
	lw	t1, -108(sp)	! block 1
	sw	t0, 16(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12685	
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
	sw	t0, -112(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 120	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 120	! block 1
	lw	t1, -112(sp)	! block 1
	sw	t0, 4(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 120	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 120	! block 1
	lw	t1, -112(sp)	! block 1
	sw	t0, 8(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 120	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 120	! block 1
	lw	t1, -112(sp)	! block 1
	sw	t0, 12(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 120	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 120	! block 1
	lw	t1, -112(sp)	! block 1
	sw	t0, 16(t1)	! block 1
	li	t0, 1	! block 1
	mv	t1, zero	! block 1
	subi	sp, sp, 120	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 120	! block 1
	sw	t0, -116(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12685	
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
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 128	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 128	! block 1
	lw	t1, -120(sp)	! block 1
	sw	t0, 4(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 128	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 128	! block 1
	lw	t1, -120(sp)	! block 1
	sw	t0, 8(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 128	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 128	! block 1
	lw	t1, -120(sp)	! block 1
	sw	t0, 12(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.12685	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 128	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 128	! block 1
	lw	t1, -120(sp)	! block 1
	sw	t0, 16(t1)	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 32	! block 1
	lw	t0, -120(sp)	! block 1
	sw	t0, 28(t1)	! block 1
	lw	t0, -116(sp)	! block 1
	sw	t0, 24(t1)	! block 1
	lw	t0, -112(sp)	! block 1
	sw	t0, 20(t1)	! block 1
	lw	t0, -108(sp)	! block 1
	sw	t0, 16(t1)	! block 1
	lw	t0, -104(sp)	! block 1
	sw	t0, 12(t1)	! block 1
	lw	t0, -100(sp)	! block 1
	sw	t0, 8(t1)	! block 1
	lw	t0, -96(sp)	! block 1
	sw	t0, 4(t1)	! block 1
	lw	t0, -92(sp)	! block 1
	sw	t0, 0(t1)	! block 1
	lw	t0, -88(sp)	! block 1
	subi	sp, sp, 128	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 128	! block 1
	la	t1, image_size.2479	
	lw	t1, 0(t1)	! block 1
	subi	t1, t1, 2	! block 1
	subi	sp, sp, 128	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, init_line_elements.2948	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 128	! block 1
	sw	t0, -124(sp)	! block 1
	subi	sp, sp, 128	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, read_screen_settings.2646	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 128	! block 1
	subi	sp, sp, 128	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, read_light.2648	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 128	! block 1
	li	t0, 0	! block 1
	sw	t0, -128(sp)	! block 1
loop.15650:
	li	t1, 60	! block 2
	lw	t0, -128(sp)	! block 2
	blt	t0, t1, bge_else.18920	
	jal	zero, bge_cont.18921	
bge_else.18920:
	lw	t0, -128(sp)	! block 4
	subi	sp, sp, 136	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, read_nth_object.2653	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 136	! block 4
	bne	t0, zero, beq_else.18922	
	la	t1, n_objects.2462	
	lw	t0, -128(sp)	! block 5
	sw	t0, 0(t1)	! block 5
	jal	zero, beq_cont.18923	
beq_else.18922:
	lw	t0, -128(sp)	! block 6
	addi	t0, t0, 1	! block 6
	sw	t0, -128(sp)	! block 6
	beq zero, zero, 	loop.15650
beq_cont.18923:
bge_cont.18921:
	li	t0, 0	! block 9
	sw	t0, -132(sp)	! block 9
loop.15655:
	read_int	t0	! block 10
	sw	t0, -136(sp)	! block 10
	li	t1, -1	! block 10
	lw	t0, -136(sp)	! block 10
	bne	t0, t1, beq_else.18924	
	li	t0, 1	! block 11
	subi	sp, sp, 144	! block 11
	sw	ra, 0(sp)	! block 11
	jal	ra, min_caml_create_array	! block 11
	lw	ra, 0(sp)	! block 11
	addi	sp, sp, 144	! block 11
	jal	zero, beq_cont.18925	
beq_else.18924:
	li	t0, 1	! block 12
	subi	sp, sp, 144	! block 12
	sw	ra, 0(sp)	! block 12
	jal	ra, read_net_item.2659	! block 12
	lw	ra, 0(sp)	! block 12
	addi	sp, sp, 144	! block 12
	lw	t1, -136(sp)	! block 12
	sw	t1, 0(t0)	! block 12
beq_cont.18925:
	lw	t1, 0(t0)	! block 13
	li	t2, -1	! block 13
	bne	t1, t2, beq_else.18926	
	jal	zero, beq_cont.18927	
beq_else.18926:
	la	t2, and_net.2468	
	lw	t1, -132(sp)	! block 15
	slli	t1, t1, 2	! block 15
	add	t1, t2, t1	! block 15
	sw	t0, 0(t1)	! block 15
	lw	t0, -132(sp)	! block 15
	addi	t0, t0, 1	! block 15
	sw	t0, -132(sp)	! block 15
	beq zero, zero, 	loop.15655
beq_cont.18927:
	mv	t0, zero	! block 17
	subi	sp, sp, 144	! block 17
	sw	ra, 0(sp)	! block 17
	jal	ra, read_or_network.2661	! block 17
	lw	ra, 0(sp)	! block 17
	addi	sp, sp, 144	! block 17
	la	t1, or_net.2469	
	sw	t0, 0(t1)	! block 17
	li	t0, 80	! block 17
	print_char	t0	! block 17
	lw	t0, -4(sp)	! block 17
	addi	t0, t0, 48	! block 17
	print_char	t0	! block 17
	li	t0, 10	! block 17
	print_char	t0	! block 17
	la	t0, image_size.2479	
	lw	t0, 0(t0)	! block 17
	subi	sp, sp, 144	! block 17
	sw	ra, 0(sp)	! block 17
	jal	ra, print_int.2525	! block 17
	lw	ra, 0(sp)	! block 17
	addi	sp, sp, 144	! block 17
	li	t0, 32	! block 17
	print_char	t0	! block 17
	la	t0, image_size.2479	
	lw	t0, 4(t0)	! block 17
	subi	sp, sp, 144	! block 17
	sw	ra, 0(sp)	! block 17
	jal	ra, print_int.2525	! block 17
	lw	ra, 0(sp)	! block 17
	addi	sp, sp, 144	! block 17
	li	t0, 32	! block 17
	print_char	t0	! block 17
	li	t0, 255	! block 17
	subi	sp, sp, 144	! block 17
	sw	ra, 0(sp)	! block 17
	jal	ra, print_int.2525	! block 17
	lw	ra, 0(sp)	! block 17
	addi	sp, sp, 144	! block 17
	li	t0, 10	! block 17
	print_char	t0	! block 17
	li	t0, 4	! block 17
	subi	sp, sp, 144	! block 17
	sw	ra, 0(sp)	! block 17
	jal	ra, create_dirvecs.2980	! block 17
	lw	ra, 0(sp)	! block 17
	addi	sp, sp, 144	! block 17
	li	t0, 9	! block 17
	sw	t0, -140(sp)	! block 17
	li	t0, 0	! block 17
	sw	t0, -144(sp)	! block 17
	li	t0, 0	! block 17
	sw	t0, -148(sp)	! block 17
loop.15675:
	lw	t0, -140(sp)	! block 18
	blt	t0, zero, bge_else.18928	
	lw	t0, -140(sp)	! block 19
	itof	f0, t0	! block 19
	la	tmp, l.12676	
	flw	f1, 0(tmp)	! block 19
	fmul	f0, f0, f1	! block 19
	la	tmp, l.15150	
	flw	f1, 0(tmp)	! block 19
	fsub	f0, f0, f1	! block 19
	li	t0, 4	! block 19
	lw	t1, -144(sp)	! block 19
	lw	t2, -148(sp)	! block 19
	subi	sp, sp, 152	! block 19
	sw	ra, 0(sp)	! block 19
	jal	ra, calc_dirvecs.2966	! block 19
	lw	ra, 0(sp)	! block 19
	addi	sp, sp, 152	! block 19
	lw	t0, -140(sp)	! block 19
	subi	t0, t0, 1	! block 19
	lw	t1, -144(sp)	! block 19
	addi	t1, t1, 2	! block 19
	li	t2, 5	! block 19
	blt	t1, t2, bge_else.18930	
	subi	t1, t1, 5	! block 21
	jal	zero, bge_cont.18931	
bge_else.18930:
bge_cont.18931:
	lw	t2, -148(sp)	! block 23
	addi	t2, t2, 4	! block 23
	sw	t0, -140(sp)	! block 23
	sw	t1, -144(sp)	! block 23
	sw	t2, -148(sp)	! block 23
	beq zero, zero, 	loop.15675
	jal	zero, bge_cont.18929	
bge_else.18928:
bge_cont.18929:
	li	t0, 4	! block 25
	sw	t0, -152(sp)	! block 25
loop.15683:
	lw	t0, -152(sp)	! block 26
	blt	t0, zero, bge_else.18932	
	la	t1, dirvecs.2488	
	lw	t0, -152(sp)	! block 27
	slli	t0, t0, 2	! block 27
	add	t0, t1, t0	! block 27
	lw	t0, 0(t0)	! block 27
	sw	t0, -156(sp)	! block 27
	li	t0, 119	! block 27
	sw	t0, -160(sp)	! block 27
loop.15686:
	lw	t0, -160(sp)	! block 29
	blt	t0, zero, bge_else.18934	
	lw	t0, -160(sp)	! block 30
	slli	t1, t0, 2	! block 30
	lw	t0, -156(sp)	! block 30
	add	t0, t0, t1	! block 30
	lw	t1, 0(t0)	! block 30
	la	t0, n_objects.2462	
	lw	t0, 0(t0)	! block 30
	li	t2, 1	! block 30
	sw	t2, -164(sp)	! block 30
	subi	t0, t0, 1	! block 30
	sw	t1, -168(sp)	! block 30
	sw	t0, -172(sp)	! block 30
loop.15690:
	lw	t0, -172(sp)	! block 32
	blt	t0, zero, bge_else.18936	
	la	t1, objects.2463	
	lw	t0, -172(sp)	! block 33
	slli	t0, t0, 2	! block 33
	add	t0, t1, t0	! block 33
	lw	t1, 0(t0)	! block 33
	lw	t0, -168(sp)	! block 33
	lw	t0, 4(t0)	! block 33
	sw	t0, -176(sp)	! block 33
	lw	t0, -168(sp)	! block 33
	lw	t0, 0(t0)	! block 33
	lw	t2, 4(t1)	! block 33
	lw	t3, -164(sp)	! block 33
	bne	t2, t3, beq_else.18938	
	subi	sp, sp, 184	! block 35
	sw	ra, 0(sp)	! block 35
	jal	ra, setup_rect_table.2751	! block 35
	lw	ra, 0(sp)	! block 35
	addi	sp, sp, 184	! block 35
	lw	t1, -172(sp)	! block 35
	slli	t2, t1, 2	! block 35
	lw	t1, -176(sp)	! block 35
	add	t1, t1, t2	! block 35
	sw	t0, 0(t1)	! block 35
	jal	zero, beq_cont.18939	
beq_else.18938:
	li	t3, 2	! block 36
	bne	t2, t3, beq_else.18940	
	subi	sp, sp, 184	! block 37
	sw	ra, 0(sp)	! block 37
	jal	ra, setup_surface_table.2754	! block 37
	lw	ra, 0(sp)	! block 37
	addi	sp, sp, 184	! block 37
	lw	t1, -172(sp)	! block 37
	slli	t2, t1, 2	! block 37
	lw	t1, -176(sp)	! block 37
	add	t1, t1, t2	! block 37
	sw	t0, 0(t1)	! block 37
	jal	zero, beq_cont.18941	
beq_else.18940:
	subi	sp, sp, 184	! block 38
	sw	ra, 0(sp)	! block 38
	jal	ra, setup_second_table.2757	! block 38
	lw	ra, 0(sp)	! block 38
	addi	sp, sp, 184	! block 38
	lw	t1, -172(sp)	! block 38
	slli	t2, t1, 2	! block 38
	lw	t1, -176(sp)	! block 38
	add	t1, t1, t2	! block 38
	sw	t0, 0(t1)	! block 38
beq_cont.18941:
beq_cont.18939:
	lw	t0, -172(sp)	! block 40
	subi	t0, t0, 1	! block 40
	lw	t1, -168(sp)	! block 40
	sw	t1, -168(sp)	! block 40
	sw	t0, -172(sp)	! block 40
	beq zero, zero, 	loop.15690
	jal	zero, bge_cont.18937	
bge_else.18936:
bge_cont.18937:
	lw	t0, -160(sp)	! block 42
	subi	t0, t0, 1	! block 42
	lw	t1, -156(sp)	! block 42
	sw	t1, -156(sp)	! block 42
	sw	t0, -160(sp)	! block 42
	beq zero, zero, 	loop.15686
	jal	zero, bge_cont.18935	
bge_else.18934:
bge_cont.18935:
	lw	t0, -152(sp)	! block 44
	subi	t0, t0, 1	! block 44
	sw	t0, -152(sp)	! block 44
	beq zero, zero, 	loop.15683
	jal	zero, bge_cont.18933	
bge_else.18932:
bge_cont.18933:
	la	t1, light_dirvec.2489	
	lw	t2, 0(t1)	! block 46
	la	t0, light.2466	
	flw	f0, 0(t0)	! block 46
	fsw	f0, 0(t2)	! block 46
	la	t0, light.2466	
	flw	f0, 4(t0)	! block 46
	fsw	f0, 4(t2)	! block 46
	la	t0, light.2466	
	flw	f0, 8(t0)	! block 46
	fsw	f0, 8(t2)	! block 46
	la	t0, n_objects.2462	
	lw	t0, 0(t0)	! block 46
	li	t2, 1	! block 46
	sw	t2, -180(sp)	! block 46
	subi	t0, t0, 1	! block 46
	sw	t1, -184(sp)	! block 46
	sw	t0, -188(sp)	! block 46
loop.15719:
	lw	t0, -188(sp)	! block 47
	blt	t0, zero, bge_else.18942	
	la	t1, objects.2463	
	lw	t0, -188(sp)	! block 48
	slli	t0, t0, 2	! block 48
	add	t0, t1, t0	! block 48
	lw	t1, 0(t0)	! block 48
	lw	t0, -184(sp)	! block 48
	lw	t0, 4(t0)	! block 48
	sw	t0, -192(sp)	! block 48
	lw	t0, -184(sp)	! block 48
	lw	t0, 0(t0)	! block 48
	lw	t2, 4(t1)	! block 48
	lw	t3, -180(sp)	! block 48
	bne	t2, t3, beq_else.18944	
	subi	sp, sp, 200	! block 50
	sw	ra, 0(sp)	! block 50
	jal	ra, setup_rect_table.2751	! block 50
	lw	ra, 0(sp)	! block 50
	addi	sp, sp, 200	! block 50
	lw	t1, -188(sp)	! block 50
	slli	t2, t1, 2	! block 50
	lw	t1, -192(sp)	! block 50
	add	t1, t1, t2	! block 50
	sw	t0, 0(t1)	! block 50
	jal	zero, beq_cont.18945	
beq_else.18944:
	li	t3, 2	! block 51
	bne	t2, t3, beq_else.18946	
	subi	sp, sp, 200	! block 52
	sw	ra, 0(sp)	! block 52
	jal	ra, setup_surface_table.2754	! block 52
	lw	ra, 0(sp)	! block 52
	addi	sp, sp, 200	! block 52
	lw	t1, -188(sp)	! block 52
	slli	t2, t1, 2	! block 52
	lw	t1, -192(sp)	! block 52
	add	t1, t1, t2	! block 52
	sw	t0, 0(t1)	! block 52
	jal	zero, beq_cont.18947	
beq_else.18946:
	subi	sp, sp, 200	! block 53
	sw	ra, 0(sp)	! block 53
	jal	ra, setup_second_table.2757	! block 53
	lw	ra, 0(sp)	! block 53
	addi	sp, sp, 200	! block 53
	lw	t1, -188(sp)	! block 53
	slli	t2, t1, 2	! block 53
	lw	t1, -192(sp)	! block 53
	add	t1, t1, t2	! block 53
	sw	t0, 0(t1)	! block 53
beq_cont.18947:
beq_cont.18945:
	lw	t0, -188(sp)	! block 55
	subi	t0, t0, 1	! block 55
	lw	t1, -184(sp)	! block 55
	sw	t1, -184(sp)	! block 55
	sw	t0, -188(sp)	! block 55
	beq zero, zero, 	loop.15719
	jal	zero, bge_cont.18943	
bge_else.18942:
bge_cont.18943:
	la	t0, n_objects.2462	
	lw	t0, 0(t0)	! block 57
	subi	t0, t0, 1	! block 57
	blt	t0, zero, bge_else.18948	
	la	t1, objects.2463	
	slli	t2, t0, 2	! block 58
	add	t1, t1, t2	! block 58
	lw	t1, 0(t1)	! block 58
	lw	t2, 8(t1)	! block 58
	li	t3, 2	! block 58
	bne	t2, t3, beq_else.18950	
	lw	t2, 28(t1)	! block 60
	flw	f0, 0(t2)	! block 60
	la	tmp, l.12659	
	flw	f1, 0(tmp)	! block 60
	fless	t2, f0, f1	! block 60
	bne	t2, zero, beq_else.18952	
	jal	zero, beq_cont.18953	
beq_else.18952:
	lw	t2, 4(t1)	! block 63
	li	t3, 1	! block 63
	bne	t2, t3, beq_else.18954	
	subi	sp, sp, 200	! block 64
	sw	ra, 0(sp)	! block 64
	jal	ra, setup_rect_reflection.2996	! block 64
	lw	ra, 0(sp)	! block 64
	addi	sp, sp, 200	! block 64
	jal	zero, beq_cont.18955	
beq_else.18954:
	li	t3, 2	! block 65
	bne	t2, t3, beq_else.18956	
	subi	sp, sp, 200	! block 66
	sw	ra, 0(sp)	! block 66
	jal	ra, setup_surface_reflection.2999	! block 66
	lw	ra, 0(sp)	! block 66
	addi	sp, sp, 200	! block 66
	jal	zero, beq_cont.18957	
beq_else.18956:
beq_cont.18957:
beq_cont.18955:
beq_cont.18953:
	jal	zero, beq_cont.18951	
beq_else.18950:
beq_cont.18951:
	jal	zero, bge_cont.18949	
bge_else.18948:
bge_cont.18949:
	la	t0, scan_pitch.2481	
	flw	f0, 0(t0)	! block 72
	la	t0, image_center.2480	
	lw	t0, 4(t0)	! block 72
	sub	t0, zero, t0	! block 72
	itof	f1, t0	! block 72
	fmul	f3, f0, f1	! block 72
	la	t0, screeny_dir.2485	
	flw	f0, 0(t0)	! block 72
	fmul	f0, f0, f3	! block 72
	la	t0, screenz_dir.2486	
	flw	f1, 0(t0)	! block 72
	fadd	f0, f0, f1	! block 72
	la	t0, screeny_dir.2485	
	flw	f1, 4(t0)	! block 72
	fmul	f1, f1, f3	! block 72
	la	t0, screenz_dir.2486	
	flw	f2, 4(t0)	! block 72
	fadd	f1, f1, f2	! block 72
	la	t0, screeny_dir.2485	
	flw	f2, 8(t0)	! block 72
	fmul	f2, f2, f3	! block 72
	la	t0, screenz_dir.2486	
	flw	f3, 8(t0)	! block 72
	fadd	f2, f2, f3	! block 72
	la	t0, image_size.2479	
	lw	t0, 0(t0)	! block 72
	subi	t1, t0, 1	! block 72
	lw	t0, -84(sp)	! block 72
	mv	t2, zero	! block 72
	subi	sp, sp, 200	! block 72
	sw	ra, 0(sp)	! block 72
	jal	ra, pretrace_pixels.2919	! block 72
	lw	ra, 0(sp)	! block 72
	addi	sp, sp, 200	! block 72
	li	t0, 0	! block 72
	sw	t0, -196(sp)	! block 72
	lw	t0, -44(sp)	! block 72
	sw	t0, -200(sp)	! block 72
	lw	t0, -84(sp)	! block 72
	sw	t0, -204(sp)	! block 72
	lw	t0, -124(sp)	! block 72
	sw	t0, -208(sp)	! block 72
	li	t0, 2	! block 72
	sw	t0, -212(sp)	! block 72
	lw	t0, -4(sp)	! block 72
	sw	t0, -216(sp)	! block 72
loop.15766:
	la	t0, image_size.2479	
	lw	t1, 4(t0)	! block 73
	lw	t0, -196(sp)	! block 73
	blt	t0, t1, bge_else.18958	
	ret
bge_else.18958:
	subi	t1, t1, 1	! block 75
	lw	t0, -196(sp)	! block 75
	blt	t0, t1, bge_else.18959	
	jal	zero, bge_cont.18960	
bge_else.18959:
	lw	t0, -196(sp)	! block 77
	addi	t1, t0, 1	! block 77
	la	t0, scan_pitch.2481	
	flw	f0, 0(t0)	! block 77
	la	t0, image_center.2480	
	lw	t0, 4(t0)	! block 77
	sub	t0, t1, t0	! block 77
	itof	f1, t0	! block 77
	fmul	f3, f0, f1	! block 77
	la	t0, screeny_dir.2485	
	flw	f0, 0(t0)	! block 77
	fmul	f0, f0, f3	! block 77
	la	t0, screenz_dir.2486	
	flw	f1, 0(t0)	! block 77
	fadd	f0, f0, f1	! block 77
	la	t0, screeny_dir.2485	
	flw	f1, 4(t0)	! block 77
	fmul	f1, f1, f3	! block 77
	la	t0, screenz_dir.2486	
	flw	f2, 4(t0)	! block 77
	fadd	f1, f1, f2	! block 77
	la	t0, screeny_dir.2485	
	flw	f2, 8(t0)	! block 77
	fmul	f2, f2, f3	! block 77
	la	t0, screenz_dir.2486	
	flw	f3, 8(t0)	! block 77
	fadd	f2, f2, f3	! block 77
	la	t0, image_size.2479	
	lw	t0, 0(t0)	! block 77
	subi	t1, t0, 1	! block 77
	lw	t0, -208(sp)	! block 77
	lw	t2, -212(sp)	! block 77
	subi	sp, sp, 224	! block 77
	sw	ra, 0(sp)	! block 77
	jal	ra, pretrace_pixels.2919	! block 77
	lw	ra, 0(sp)	! block 77
	addi	sp, sp, 224	! block 77
bge_cont.18960:
	mv	t0, zero	! block 78
	lw	t1, -196(sp)	! block 78
	lw	t2, -200(sp)	! block 78
	lw	t3, -204(sp)	! block 78
	lw	t4, -208(sp)	! block 78
	lw	t5, -216(sp)	! block 78
	subi	sp, sp, 224	! block 78
	sw	ra, 0(sp)	! block 78
	jal	ra, scan_pixel.2930	! block 78
	lw	ra, 0(sp)	! block 78
	addi	sp, sp, 224	! block 78
	lw	t0, -196(sp)	! block 78
	addi	t2, t0, 1	! block 78
	lw	t0, -212(sp)	! block 78
	addi	t0, t0, 2	! block 78
	li	t1, 5	! block 78
	blt	t0, t1, bge_else.18961	
	subi	t1, t0, 5	! block 79
	jal	zero, bge_cont.18962	
bge_else.18961:
	mv	t1, t0	! block 80
bge_cont.18962:
	mv	t5, t2	! block 81
	lw	t4, -204(sp)	! block 81
	lw	t3, -208(sp)	! block 81
	lw	t0, -200(sp)	! block 81
	lw	t2, -216(sp)	! block 81
	sw	t5, -196(sp)	! block 81
	sw	t4, -200(sp)	! block 81
	sw	t3, -204(sp)	! block 81
	sw	t0, -208(sp)	! block 81
	sw	t1, -212(sp)	! block 81
	sw	t2, -216(sp)	! block 81
	beq zero, zero, 	loop.15766
_min_caml_start: # main entry point
	subi sp, sp, 4
	sw ra, 0(sp)
#	main program starts
	li	t0, 32	! block 1
	li	t2, 3	! block 1
	mv	t1, t0	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, rt.3004	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
#	main program ends
	lw ra, 0(sp)
	addi sp, sp, 4
	ret
