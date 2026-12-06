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
n_objects.2477:	 # Int array
	.word	0
	.align 2
sinit_0:
	.align 2
objects.2478:	 # (Int * Int * Int * Int * Float array * Float array * Bool * Float array * Float array * Float array * Float array) array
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
screen.2479:	 # Float array
	.rept 3
	.word	0
	.endr
	.align 2
viewpoint.2480:	 # Float array
	.rept 3
	.word	0
	.endr
	.align 2
light.2481:	 # Float array
	.rept 3
	.word	0
	.endr
	.align 2
beam.2482:	 # Float array
	.word	1132396544
	.align 2
sinit_1:
	.word	-1
	.align 2
and_net.2483:	 # Int array array
	.rept 50
	.word	sinit_1
	.endr
	.align 2
sinit_2:
	.word	sinit_1
	.align 2
or_net.2484:	 # Int array array array
	.word	sinit_2
	.align 2
solver_dist.2485:	 # Float array
	.word	0
	.align 2
intsec_rectside.2486:	 # Int array
	.word	0
	.align 2
tmin.2487:	 # Float array
	.word	1315859240
	.align 2
intersection_point.2488:	 # Float array
	.rept 3
	.word	0
	.endr
	.align 2
intersected_object_id.2489:	 # Int array
	.word	0
	.align 2
nvector.2490:	 # Float array
	.rept 3
	.word	0
	.endr
	.align 2
texture_color.2491:	 # Float array
	.rept 3
	.word	0
	.endr
	.align 2
diffuse_ray.2492:	 # Float array
	.rept 3
	.word	0
	.endr
	.align 2
rgb.2493:	 # Float array
	.rept 3
	.word	0
	.endr
	.align 2
image_size.2494:	 # Int array
	.rept 2
	.word	0
	.endr
	.align 2
image_center.2495:	 # Int array
	.rept 2
	.word	0
	.endr
	.align 2
scan_pitch.2496:	 # Float array
	.word	0
	.align 2
startp.2497:	 # Float array
	.rept 3
	.word	0
	.endr
	.align 2
startp_fast.2498:	 # Float array
	.rept 3
	.word	0
	.endr
	.align 2
screenx_dir.2499:	 # Float array
	.rept 3
	.word	0
	.endr
	.align 2
screeny_dir.2500:	 # Float array
	.rept 3
	.word	0
	.endr
	.align 2
screenz_dir.2501:	 # Float array
	.rept 3
	.word	0
	.endr
	.align 2
ptrace_dirvec.2502:	 # Float array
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
dirvecs.2503:	 # (Float array * Float array array) array array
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
light_dirvec.2504:	 # (Float array * Float array array)
	.word	sinit_7
	.word	sinit_8
	.align 2
sinit_9:
	.align 2
sinit_10:
	.align 2
reflections.2505:	 # (Int * (Float array * Float array array) * Float) array
	.rept 180
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.endr
	.align 2
n_reflections.2506:	 # Int array
	.word	0
	.align 2
pi.2507:	 # Float
	.word	1078530011
	.align 2
l.19196:	 # 128.000000
	.word	1124073472
	.align 2
l.18985:	 # 0.900000
	.word	1063675494
	.align 2
l.18984:	 # 0.200000
	.word	1045220557
	.align 2
l.17830:	 # 150.000000
	.word	1125515264
	.align 2
l.17693:	 # -150.000000
	.word	-1021968384
	.align 2
l.17536:	 # 0.100000
	.word	1036831949
	.align 2
l.17311:	 # -2.000000
	.word	-1073741824
	.align 2
l.17294:	 # 0.003906
	.word	998244352
	.align 2
l.17215:	 # 100000000.000000
	.word	1287568416
	.align 2
l.17204:	 # 1000000000.000000
	.word	1315859240
	.align 2
l.17161:	 # 20.000000
	.word	1101004800
	.align 2
l.17160:	 # 0.050000
	.word	1028443341
	.align 2
l.17135:	 # 0.250000
	.word	1048576000
	.align 2
l.17110:	 # 10.000000
	.word	1092616192
	.align 2
l.17101:	 # 0.300000
	.word	1050253722
	.align 2
l.17100:	 # 255.000000
	.word	1132396544
	.align 2
l.17099:	 # 0.500000
	.word	1056964608
	.align 2
l.17098:	 # 0.150000
	.word	1041865114
	.align 2
l.17088:	 # 3.141593
	.word	1078530011
	.align 2
l.17087:	 # 30.000000
	.word	1106247680
	.align 2
l.17082:	 # 15.000000
	.word	1097859072
	.align 2
l.17081:	 # 0.000100
	.word	953267991
	.align 2
l.16699:	 # -0.100000
	.word	-1110651699
	.align 2
l.16632:	 # 0.010000
	.word	1008981770
	.align 2
l.16631:	 # -0.200000
	.word	-1102263091
	.align 2
l.16243:	 # -1.000000
	.word	-1082130432
	.align 2
l.16042:	 # -200.000000
	.word	-1018691584
	.align 2
l.16038:	 # 200.000000
	.word	1128792064
	.align 2
l.15975:	 # 6.283185
	.word	1086918619
	.align 2
l.15973:	 # 0.000000
	.word	0
	.align 2
l.15971:	 # 0.017453
	.word	1016003125
	.align 2
l.15950:	 # 9.000000
	.word	1091567616
	.align 2
l.15948:	 # 7.000000
	.word	1088421888
	.align 2
l.15946:	 # 5.000000
	.word	1084227584
	.align 2
l.15944:	 # 3.000000
	.word	1077936128
	.align 2
l.15942:	 # 0.437500
	.word	1054867456
	.align 2
l.15940:	 # 2.437500
	.word	1075576832
	.align 2
l.15929:	 # 40320.000000
	.word	1193115648
	.align 2
l.15927:	 # 720.000000
	.word	1144258560
	.align 2
l.15925:	 # 24.000000
	.word	1103101952
	.align 2
l.15923:	 # 2.000000
	.word	1073741824
	.align 2
l.15922:	 # 1.000000
	.word	1065353216
	.align 2
l.15921:	 # 1.570796
	.word	1070141403
	.align 2
l.15919:	 # 362880.000000
	.word	1219571712
	.align 2
l.15917:	 # 5040.000000
	.word	1167949824
	.align 2
l.15915:	 # 120.000000
	.word	1123024896
	.align 2
l.15913:	 # 6.000000
	.word	1086324736
	.align 2
l.15911:	 # 0.785398
	.word	1061752795
	.text
	.global _min_caml_start
	.align 2
sin_reduce_to_pi_quarter.2516:
	la	tmp, l.15911
	flw	f0, 0(tmp)	! block 1
	fless	t0, f8, f0	! block 1
	bne	t0, zero, beq_else.21698
	la	tmp, l.15921
	flw	f0, 0(tmp)	! block 2
	fsub	f0, f0, f8	! block 2
	fmul	f5, f0, f0	! block 2
	fmul	f4, f5, f5	! block 2
	fmul	f3, f5, f4	! block 2
	fmul	f2, f4, f4	! block 2
	la	tmp, l.15922
	flw	f1, 0(tmp)	! block 2
	la	tmp, l.15923
	flw	f0, 0(tmp)	! block 2
	finv	f0, f0	! block 2
	fmul	f0, f5, f0	! block 2
	fsub	f1, f1, f0	! block 2
	la	tmp, l.15925
	flw	f0, 0(tmp)	! block 2
	finv	f0, f0	! block 2
	fmul	f0, f4, f0	! block 2
	fadd	f1, f1, f0	! block 2
	la	tmp, l.15927
	flw	f0, 0(tmp)	! block 2
	finv	f0, f0	! block 2
	fmul	f0, f3, f0	! block 2
	fsub	f1, f1, f0	! block 2
	la	tmp, l.15929
	flw	f0, 0(tmp)	! block 2
	finv	f0, f0	! block 2
	fmul	f0, f2, f0	! block 2
	fadd	f8, f1, f0	! block 2
	ret
beq_else.21698:
	fmul	f0, f8, f8	! block 3
	fmul	f1, f8, f0	! block 3
	fmul	f4, f0, f1	! block 3
	fmul	f3, f0, f4	! block 3
	fmul	f2, f0, f3	! block 3
	la	tmp, l.15913
	flw	f0, 0(tmp)	! block 3
	finv	f0, f0	! block 3
	fmul	f0, f1, f0	! block 3
	fsub	f1, f8, f0	! block 3
	la	tmp, l.15915
	flw	f0, 0(tmp)	! block 3
	finv	f0, f0	! block 3
	fmul	f0, f4, f0	! block 3
	fadd	f1, f1, f0	! block 3
	la	tmp, l.15917
	flw	f0, 0(tmp)	! block 3
	finv	f0, f0	! block 3
	fmul	f0, f3, f0	! block 3
	fsub	f1, f1, f0	! block 3
	la	tmp, l.15919
	flw	f0, 0(tmp)	! block 3
	finv	f0, f0	! block 3
	fmul	f0, f2, f0	! block 3
	fadd	f8, f1, f0	! block 3
	ret
cos_reduce_to_pi_quarter.2524:
	la	tmp, l.15911
	flw	f0, 0(tmp)	! block 1
	fless	t0, f8, f0	! block 1
	bne	t0, zero, beq_else.21699
	la	tmp, l.15921
	flw	f0, 0(tmp)	! block 2
	fsub	f5, f0, f8	! block 2
	fmul	f0, f5, f5	! block 2
	fmul	f1, f5, f0	! block 2
	fmul	f4, f0, f1	! block 2
	fmul	f3, f0, f4	! block 2
	fmul	f2, f0, f3	! block 2
	la	tmp, l.15913
	flw	f0, 0(tmp)	! block 2
	finv	f0, f0	! block 2
	fmul	f0, f1, f0	! block 2
	fsub	f1, f5, f0	! block 2
	la	tmp, l.15915
	flw	f0, 0(tmp)	! block 2
	finv	f0, f0	! block 2
	fmul	f0, f4, f0	! block 2
	fadd	f1, f1, f0	! block 2
	la	tmp, l.15917
	flw	f0, 0(tmp)	! block 2
	finv	f0, f0	! block 2
	fmul	f0, f3, f0	! block 2
	fsub	f1, f1, f0	! block 2
	la	tmp, l.15919
	flw	f0, 0(tmp)	! block 2
	finv	f0, f0	! block 2
	fmul	f0, f2, f0	! block 2
	fadd	f8, f1, f0	! block 2
	ret
beq_else.21699:
	fmul	f5, f8, f8	! block 3
	fmul	f4, f5, f5	! block 3
	fmul	f3, f5, f4	! block 3
	fmul	f2, f4, f4	! block 3
	la	tmp, l.15922
	flw	f1, 0(tmp)	! block 3
	la	tmp, l.15923
	flw	f0, 0(tmp)	! block 3
	finv	f0, f0	! block 3
	fmul	f0, f5, f0	! block 3
	fsub	f1, f1, f0	! block 3
	la	tmp, l.15925
	flw	f0, 0(tmp)	! block 3
	finv	f0, f0	! block 3
	fmul	f0, f4, f0	! block 3
	fadd	f1, f1, f0	! block 3
	la	tmp, l.15927
	flw	f0, 0(tmp)	! block 3
	finv	f0, f0	! block 3
	fmul	f0, f3, f0	! block 3
	fsub	f1, f1, f0	! block 3
	la	tmp, l.15929
	flw	f0, 0(tmp)	! block 3
	finv	f0, f0	! block 3
	fmul	f0, f2, f0	! block 3
	fadd	f8, f1, f0	! block 3
	ret
atan_reduce.2532:
	la	tmp, l.15940
	flw	f0, 0(tmp)	! block 1
	fless	t0, f8, f0	! block 1
	bne	t0, zero, beq_else.21700
	la	tmp, l.15921
	flw	f2, 0(tmp)	! block 2
	la	tmp, l.15922
	flw	f1, 0(tmp)	! block 2
	finv	f0, f8	! block 2
	fmul	f6, f1, f0	! block 2
	fmul	f0, f6, f6	! block 2
	fmul	f1, f6, f0	! block 2
	fmul	f5, f0, f1	! block 2
	fmul	f4, f0, f5	! block 2
	fmul	f3, f0, f4	! block 2
	la	tmp, l.15944
	flw	f0, 0(tmp)	! block 2
	finv	f0, f0	! block 2
	fmul	f0, f1, f0	! block 2
	fsub	f1, f6, f0	! block 2
	la	tmp, l.15946
	flw	f0, 0(tmp)	! block 2
	finv	f0, f0	! block 2
	fmul	f0, f5, f0	! block 2
	fadd	f1, f1, f0	! block 2
	la	tmp, l.15948
	flw	f0, 0(tmp)	! block 2
	finv	f0, f0	! block 2
	fmul	f0, f4, f0	! block 2
	fsub	f1, f1, f0	! block 2
	la	tmp, l.15950
	flw	f0, 0(tmp)	! block 2
	finv	f0, f0	! block 2
	fmul	f0, f3, f0	! block 2
	fadd	f0, f1, f0	! block 2
	fsub	f8, f2, f0	! block 2
	ret
beq_else.21700:
	la	tmp, l.15942
	flw	f0, 0(tmp)	! block 3
	fless	t0, f8, f0	! block 3
	bne	t0, zero, beq_else.21701
	la	tmp, l.15911
	flw	f2, 0(tmp)	! block 4
	la	tmp, l.15922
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
	la	tmp, l.15944
	flw	f0, 0(tmp)	! block 4
	finv	f0, f0	! block 4
	fmul	f0, f1, f0	! block 4
	fsub	f1, f6, f0	! block 4
	la	tmp, l.15946
	flw	f0, 0(tmp)	! block 4
	finv	f0, f0	! block 4
	fmul	f0, f5, f0	! block 4
	fadd	f1, f1, f0	! block 4
	la	tmp, l.15948
	flw	f0, 0(tmp)	! block 4
	finv	f0, f0	! block 4
	fmul	f0, f4, f0	! block 4
	fsub	f1, f1, f0	! block 4
	la	tmp, l.15950
	flw	f0, 0(tmp)	! block 4
	finv	f0, f0	! block 4
	fmul	f0, f3, f0	! block 4
	fadd	f0, f1, f0	! block 4
	fadd	f8, f2, f0	! block 4
	ret
beq_else.21701:
	fmul	f0, f8, f8	! block 5
	fmul	f1, f8, f0	! block 5
	fmul	f4, f0, f1	! block 5
	fmul	f3, f0, f4	! block 5
	fmul	f2, f0, f3	! block 5
	la	tmp, l.15944
	flw	f0, 0(tmp)	! block 5
	finv	f0, f0	! block 5
	fmul	f0, f1, f0	! block 5
	fsub	f1, f8, f0	! block 5
	la	tmp, l.15946
	flw	f0, 0(tmp)	! block 5
	finv	f0, f0	! block 5
	fmul	f0, f4, f0	! block 5
	fadd	f1, f1, f0	! block 5
	la	tmp, l.15948
	flw	f0, 0(tmp)	! block 5
	finv	f0, f0	! block 5
	fmul	f0, f3, f0	! block 5
	fsub	f1, f1, f0	! block 5
	la	tmp, l.15950
	flw	f0, 0(tmp)	! block 5
	finv	f0, f0	! block 5
	fmul	f0, f2, f0	! block 5
	fadd	f8, f1, f0	! block 5
	ret
read_screen_settings.2657:
	fsw	f20, -4(sp)	! block 1
	fsw	f21, -8(sp)	! block 1
	fsw	f22, -12(sp)	! block 1
	fsw	f23, -16(sp)	! block 1
	read_float	f0	! block 1
	la	t0, screen.2479
	fsw	f0, 0(t0)	! block 1
	read_float	f0	! block 1
	la	t0, screen.2479
	fsw	f0, 4(t0)	! block 1
	read_float	f0	! block 1
	la	t0, screen.2479
	fsw	f0, 8(t0)	! block 1
	read_float	f0	! block 1
	la	tmp, l.15971
	flw	f1, 0(tmp)	! block 1
	fmul	f20, f0, f1	! block 1
	fmv	f8, f20	! block 1
loop.15972:
	la	tmp, l.15973
	flw	f0, 0(tmp)	! block 2
	fless	t0, f0, f8	! block 2
	bne	t0, zero, beq_else.21702
	la	tmp, l.15975
	flw	f0, 0(tmp)	! block 3
	fadd	f8, f0, f8	! block 3
	beq zero, zero, 	loop.15972
	jal	zero, beq_cont.21703
beq_else.21702:
	la	tmp, l.15975
	flw	f0, 0(tmp)	! block 4
	fless	t0, f0, f8	! block 4
	bne	t0, zero, beq_else.21704
	jal	zero, beq_cont.21705
beq_else.21704:
	fsub	f8, f8, f0	! block 6
	beq zero, zero, 	loop.15972
beq_cont.21705:
beq_cont.21703:
	la	tmp, pi.2507
	flw	f0, 0(tmp)	! block 9
	fless	t0, f8, f0	! block 9
	bne	t0, zero, beq_else.21706
	la	tmp, pi.2507
	flw	f0, 0(tmp)	! block 10
	fsub	f8, f8, f0	! block 10
	la	tmp, l.15921
	flw	f0, 0(tmp)	! block 10
	fless	t0, f8, f0	! block 10
	bne	t0, zero, beq_else.21708
	la	tmp, pi.2507
	flw	f0, 0(tmp)	! block 12
	fsub	f8, f0, f8	! block 12
	subi	sp, sp, 24	! block 12
	sw	ra, 0(sp)	! block 12
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 12
	lw	ra, 0(sp)	! block 12
	addi	sp, sp, 24	! block 12
	fneg	f8, f8	! block 12
	jal	zero, beq_cont.21709
beq_else.21708:
	subi	sp, sp, 24	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 24	! block 13
beq_cont.21709:
	fneg	f21, f8	! block 14
	jal	zero, beq_cont.21707
beq_else.21706:
	la	tmp, l.15921
	flw	f0, 0(tmp)	! block 11
	fless	t0, f8, f0	! block 11
	bne	t0, zero, beq_else.21710
	la	tmp, pi.2507
	flw	f0, 0(tmp)	! block 15
	fsub	f8, f0, f8	! block 15
	subi	sp, sp, 24	! block 15
	sw	ra, 0(sp)	! block 15
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 24	! block 15
	fneg	f21, f8	! block 15
	jal	zero, beq_cont.21711
beq_else.21710:
	subi	sp, sp, 24	! block 16
	sw	ra, 0(sp)	! block 16
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 16
	lw	ra, 0(sp)	! block 16
	addi	sp, sp, 24	! block 16
	fmv	f21, f8	! block 16
beq_cont.21711:
beq_cont.21707:
loop.15990:
	la	tmp, l.15973
	flw	f0, 0(tmp)	! block 19
	fless	t0, f0, f20	! block 19
	bne	t0, zero, beq_else.21712
	la	tmp, l.15975
	flw	f0, 0(tmp)	! block 20
	fadd	f20, f0, f20	! block 20
	beq zero, zero, 	loop.15990
	jal	zero, beq_cont.21713
beq_else.21712:
	la	tmp, l.15975
	flw	f0, 0(tmp)	! block 21
	fless	t0, f0, f20	! block 21
	bne	t0, zero, beq_else.21714
	jal	zero, beq_cont.21715
beq_else.21714:
	fsub	f20, f20, f0	! block 23
	beq zero, zero, 	loop.15990
beq_cont.21715:
beq_cont.21713:
	la	tmp, pi.2507
	flw	f0, 0(tmp)	! block 26
	fless	t0, f20, f0	! block 26
	bne	t0, zero, beq_else.21716
	la	tmp, pi.2507
	flw	f0, 0(tmp)	! block 27
	fsub	f8, f20, f0	! block 27
	la	tmp, l.15921
	flw	f0, 0(tmp)	! block 27
	fless	t0, f8, f0	! block 27
	bne	t0, zero, beq_else.21718
	la	tmp, pi.2507
	flw	f0, 0(tmp)	! block 29
	fsub	f8, f0, f8	! block 29
	subi	sp, sp, 24	! block 29
	sw	ra, 0(sp)	! block 29
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 29
	lw	ra, 0(sp)	! block 29
	addi	sp, sp, 24	! block 29
	jal	zero, beq_cont.21719
beq_else.21718:
	subi	sp, sp, 24	! block 30
	sw	ra, 0(sp)	! block 30
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 30
	lw	ra, 0(sp)	! block 30
	addi	sp, sp, 24	! block 30
beq_cont.21719:
	fneg	f23, f8	! block 31
	jal	zero, beq_cont.21717
beq_else.21716:
	la	tmp, l.15921
	flw	f0, 0(tmp)	! block 28
	fless	t0, f20, f0	! block 28
	bne	t0, zero, beq_else.21720
	la	tmp, pi.2507
	flw	f0, 0(tmp)	! block 32
	fsub	f8, f0, f20	! block 32
	subi	sp, sp, 24	! block 32
	sw	ra, 0(sp)	! block 32
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 32
	lw	ra, 0(sp)	! block 32
	addi	sp, sp, 24	! block 32
	fmv	f23, f8	! block 32
	jal	zero, beq_cont.21721
beq_else.21720:
	fmv	f8, f20	! block 33
	subi	sp, sp, 24	! block 33
	sw	ra, 0(sp)	! block 33
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 33
	lw	ra, 0(sp)	! block 33
	addi	sp, sp, 24	! block 33
	fmv	f23, f8	! block 33
beq_cont.21721:
beq_cont.21717:
	read_float	f0	! block 35
	la	tmp, l.15971
	flw	f1, 0(tmp)	! block 35
	fmul	f20, f0, f1	! block 35
	fmv	f8, f20	! block 35
loop.16006:
	la	tmp, l.15973
	flw	f0, 0(tmp)	! block 36
	fless	t0, f0, f8	! block 36
	bne	t0, zero, beq_else.21722
	la	tmp, l.15975
	flw	f0, 0(tmp)	! block 37
	fadd	f8, f0, f8	! block 37
	beq zero, zero, 	loop.16006
	jal	zero, beq_cont.21723
beq_else.21722:
	la	tmp, l.15975
	flw	f0, 0(tmp)	! block 38
	fless	t0, f0, f8	! block 38
	bne	t0, zero, beq_else.21724
	jal	zero, beq_cont.21725
beq_else.21724:
	fsub	f8, f8, f0	! block 40
	beq zero, zero, 	loop.16006
beq_cont.21725:
beq_cont.21723:
	la	tmp, pi.2507
	flw	f0, 0(tmp)	! block 43
	fless	t0, f8, f0	! block 43
	bne	t0, zero, beq_else.21726
	la	tmp, pi.2507
	flw	f0, 0(tmp)	! block 44
	fsub	f8, f8, f0	! block 44
	la	tmp, l.15921
	flw	f0, 0(tmp)	! block 44
	fless	t0, f8, f0	! block 44
	bne	t0, zero, beq_else.21728
	la	tmp, pi.2507
	flw	f0, 0(tmp)	! block 46
	fsub	f8, f0, f8	! block 46
	subi	sp, sp, 24	! block 46
	sw	ra, 0(sp)	! block 46
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 46
	lw	ra, 0(sp)	! block 46
	addi	sp, sp, 24	! block 46
	fneg	f8, f8	! block 46
	jal	zero, beq_cont.21729
beq_else.21728:
	subi	sp, sp, 24	! block 47
	sw	ra, 0(sp)	! block 47
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 47
	lw	ra, 0(sp)	! block 47
	addi	sp, sp, 24	! block 47
beq_cont.21729:
	fneg	f22, f8	! block 48
	jal	zero, beq_cont.21727
beq_else.21726:
	la	tmp, l.15921
	flw	f0, 0(tmp)	! block 45
	fless	t0, f8, f0	! block 45
	bne	t0, zero, beq_else.21730
	la	tmp, pi.2507
	flw	f0, 0(tmp)	! block 49
	fsub	f8, f0, f8	! block 49
	subi	sp, sp, 24	! block 49
	sw	ra, 0(sp)	! block 49
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 49
	lw	ra, 0(sp)	! block 49
	addi	sp, sp, 24	! block 49
	fneg	f22, f8	! block 49
	jal	zero, beq_cont.21731
beq_else.21730:
	subi	sp, sp, 24	! block 50
	sw	ra, 0(sp)	! block 50
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 50
	lw	ra, 0(sp)	! block 50
	addi	sp, sp, 24	! block 50
	fmv	f22, f8	! block 50
beq_cont.21731:
beq_cont.21727:
loop.16022:
	la	tmp, l.15973
	flw	f0, 0(tmp)	! block 53
	fless	t0, f0, f20	! block 53
	bne	t0, zero, beq_else.21732
	la	tmp, l.15975
	flw	f0, 0(tmp)	! block 54
	fadd	f20, f0, f20	! block 54
	beq zero, zero, 	loop.16022
	jal	zero, beq_cont.21733
beq_else.21732:
	la	tmp, l.15975
	flw	f0, 0(tmp)	! block 55
	fless	t0, f0, f20	! block 55
	bne	t0, zero, beq_else.21734
	jal	zero, beq_cont.21735
beq_else.21734:
	fsub	f20, f20, f0	! block 57
	beq zero, zero, 	loop.16022
beq_cont.21735:
beq_cont.21733:
	la	tmp, pi.2507
	flw	f0, 0(tmp)	! block 60
	fless	t0, f20, f0	! block 60
	bne	t0, zero, beq_else.21736
	la	tmp, pi.2507
	flw	f0, 0(tmp)	! block 61
	fsub	f8, f20, f0	! block 61
	la	tmp, l.15921
	flw	f0, 0(tmp)	! block 61
	fless	t0, f8, f0	! block 61
	bne	t0, zero, beq_else.21738
	la	tmp, pi.2507
	flw	f0, 0(tmp)	! block 63
	fsub	f8, f0, f8	! block 63
	subi	sp, sp, 24	! block 63
	sw	ra, 0(sp)	! block 63
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 63
	lw	ra, 0(sp)	! block 63
	addi	sp, sp, 24	! block 63
	jal	zero, beq_cont.21739
beq_else.21738:
	subi	sp, sp, 24	! block 64
	sw	ra, 0(sp)	! block 64
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 64
	lw	ra, 0(sp)	! block 64
	addi	sp, sp, 24	! block 64
beq_cont.21739:
	fneg	f8, f8	! block 65
	jal	zero, beq_cont.21737
beq_else.21736:
	la	tmp, l.15921
	flw	f0, 0(tmp)	! block 62
	fless	t0, f20, f0	! block 62
	bne	t0, zero, beq_else.21740
	la	tmp, pi.2507
	flw	f0, 0(tmp)	! block 66
	fsub	f8, f0, f20	! block 66
	subi	sp, sp, 24	! block 66
	sw	ra, 0(sp)	! block 66
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 66
	lw	ra, 0(sp)	! block 66
	addi	sp, sp, 24	! block 66
	jal	zero, beq_cont.21741
beq_else.21740:
	fmv	f8, f20	! block 67
	subi	sp, sp, 24	! block 67
	sw	ra, 0(sp)	! block 67
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 67
	lw	ra, 0(sp)	! block 67
	addi	sp, sp, 24	! block 67
beq_cont.21741:
beq_cont.21737:
	fmul	f0, f21, f8	! block 69
	la	tmp, l.16038
	flw	f1, 0(tmp)	! block 69
	fmul	f0, f0, f1	! block 69
	la	t0, screenz_dir.2501
	fsw	f0, 0(t0)	! block 69
	la	tmp, l.16042
	flw	f0, 0(tmp)	! block 69
	fmul	f0, f0, f23	! block 69
	la	t0, screenz_dir.2501
	fsw	f0, 4(t0)	! block 69
	fmul	f0, f21, f22	! block 69
	la	tmp, l.16038
	flw	f1, 0(tmp)	! block 69
	fmul	f0, f0, f1	! block 69
	la	t0, screenz_dir.2501
	fsw	f0, 8(t0)	! block 69
	la	t0, screenx_dir.2499
	fsw	f22, 0(t0)	! block 69
	la	tmp, l.15973
	flw	f0, 0(tmp)	! block 69
	la	t0, screenx_dir.2499
	fsw	f0, 4(t0)	! block 69
	fneg	f0, f8	! block 69
	la	t0, screenx_dir.2499
	fsw	f0, 8(t0)	! block 69
	fneg	f0, f23	! block 69
	fmul	f0, f0, f8	! block 69
	la	t0, screeny_dir.2500
	fsw	f0, 0(t0)	! block 69
	fneg	f0, f21	! block 69
	la	t0, screeny_dir.2500
	fsw	f0, 4(t0)	! block 69
	fneg	f0, f23	! block 69
	fmul	f0, f0, f22	! block 69
	la	t0, screeny_dir.2500
	fsw	f0, 8(t0)	! block 69
	la	t0, screen.2479
	flw	f0, 0(t0)	! block 69
	la	t0, screenz_dir.2501
	flw	f1, 0(t0)	! block 69
	fsub	f0, f0, f1	! block 69
	la	t0, viewpoint.2480
	fsw	f0, 0(t0)	! block 69
	la	t0, screen.2479
	flw	f0, 4(t0)	! block 69
	la	t0, screenz_dir.2501
	flw	f1, 4(t0)	! block 69
	fsub	f0, f0, f1	! block 69
	la	t0, viewpoint.2480
	fsw	f0, 4(t0)	! block 69
	la	t0, screen.2479
	flw	f0, 8(t0)	! block 69
	la	t0, screenz_dir.2501
	flw	f1, 8(t0)	! block 69
	fsub	f0, f0, f1	! block 69
	la	t0, viewpoint.2480
	flw	f20, -4(sp)	! block 69
	flw	f21, -8(sp)	! block 69
	flw	f22, -12(sp)	! block 69
	flw	f23, -16(sp)	! block 69
	fsw	f0, 8(t0)	! block 69
	ret
rotate_quadratic_matrix.2661:
	sw	s0, -4(sp)	! block 1
	fsw	f20, -8(sp)	! block 1
	fsw	f21, -12(sp)	! block 1
	fsw	f22, -16(sp)	! block 1
	fsw	f23, -20(sp)	! block 1
	fsw	f24, -24(sp)	! block 1
	mv	s0, a0	! block 1
	sw	a1, -28(sp)	! block 1
	lw	t0, -28(sp)	! block 1
	flw	f8, 0(t0)	! block 1
loop.16089:
	la	tmp, l.15973
	flw	f0, 0(tmp)	! block 2
	fless	t0, f0, f8	! block 2
	bne	t0, zero, beq_else.21742
	la	tmp, l.15975
	flw	f0, 0(tmp)	! block 3
	fadd	f8, f0, f8	! block 3
	beq zero, zero, 	loop.16089
	jal	zero, beq_cont.21743
beq_else.21742:
	la	tmp, l.15975
	flw	f0, 0(tmp)	! block 4
	fless	t0, f0, f8	! block 4
	bne	t0, zero, beq_else.21744
	jal	zero, beq_cont.21745
beq_else.21744:
	fsub	f8, f8, f0	! block 6
	beq zero, zero, 	loop.16089
beq_cont.21745:
beq_cont.21743:
	la	tmp, pi.2507
	flw	f0, 0(tmp)	! block 9
	fless	t0, f8, f0	! block 9
	bne	t0, zero, beq_else.21746
	la	tmp, pi.2507
	flw	f0, 0(tmp)	! block 10
	fsub	f8, f8, f0	! block 10
	la	tmp, l.15921
	flw	f0, 0(tmp)	! block 10
	fless	t0, f8, f0	! block 10
	bne	t0, zero, beq_else.21748
	la	tmp, pi.2507
	flw	f0, 0(tmp)	! block 12
	fsub	f8, f0, f8	! block 12
	subi	sp, sp, 32	! block 12
	sw	ra, 0(sp)	! block 12
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 12
	lw	ra, 0(sp)	! block 12
	addi	sp, sp, 32	! block 12
	fneg	f8, f8	! block 12
	jal	zero, beq_cont.21749
beq_else.21748:
	subi	sp, sp, 32	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 32	! block 13
beq_cont.21749:
	fneg	f20, f8	! block 14
	jal	zero, beq_cont.21747
beq_else.21746:
	la	tmp, l.15921
	flw	f0, 0(tmp)	! block 11
	fless	t0, f8, f0	! block 11
	bne	t0, zero, beq_else.21750
	la	tmp, pi.2507
	flw	f0, 0(tmp)	! block 15
	fsub	f8, f0, f8	! block 15
	subi	sp, sp, 32	! block 15
	sw	ra, 0(sp)	! block 15
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 32	! block 15
	fneg	f20, f8	! block 15
	jal	zero, beq_cont.21751
beq_else.21750:
	subi	sp, sp, 32	! block 16
	sw	ra, 0(sp)	! block 16
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 16
	lw	ra, 0(sp)	! block 16
	addi	sp, sp, 32	! block 16
	fmv	f20, f8	! block 16
beq_cont.21751:
beq_cont.21747:
	lw	t0, -28(sp)	! block 18
	flw	f8, 0(t0)	! block 18
loop.16106:
	la	tmp, l.15973
	flw	f0, 0(tmp)	! block 19
	fless	t0, f0, f8	! block 19
	bne	t0, zero, beq_else.21752
	la	tmp, l.15975
	flw	f0, 0(tmp)	! block 20
	fadd	f8, f0, f8	! block 20
	beq zero, zero, 	loop.16106
	jal	zero, beq_cont.21753
beq_else.21752:
	la	tmp, l.15975
	flw	f0, 0(tmp)	! block 21
	fless	t0, f0, f8	! block 21
	bne	t0, zero, beq_else.21754
	jal	zero, beq_cont.21755
beq_else.21754:
	fsub	f8, f8, f0	! block 23
	beq zero, zero, 	loop.16106
beq_cont.21755:
beq_cont.21753:
	la	tmp, pi.2507
	flw	f0, 0(tmp)	! block 26
	fless	t0, f8, f0	! block 26
	bne	t0, zero, beq_else.21756
	la	tmp, pi.2507
	flw	f0, 0(tmp)	! block 27
	fsub	f8, f8, f0	! block 27
	la	tmp, l.15921
	flw	f0, 0(tmp)	! block 27
	fless	t0, f8, f0	! block 27
	bne	t0, zero, beq_else.21758
	la	tmp, pi.2507
	flw	f0, 0(tmp)	! block 29
	fsub	f8, f0, f8	! block 29
	subi	sp, sp, 32	! block 29
	sw	ra, 0(sp)	! block 29
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 29
	lw	ra, 0(sp)	! block 29
	addi	sp, sp, 32	! block 29
	jal	zero, beq_cont.21759
beq_else.21758:
	subi	sp, sp, 32	! block 30
	sw	ra, 0(sp)	! block 30
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 30
	lw	ra, 0(sp)	! block 30
	addi	sp, sp, 32	! block 30
beq_cont.21759:
	fneg	f23, f8	! block 31
	jal	zero, beq_cont.21757
beq_else.21756:
	la	tmp, l.15921
	flw	f0, 0(tmp)	! block 28
	fless	t0, f8, f0	! block 28
	bne	t0, zero, beq_else.21760
	la	tmp, pi.2507
	flw	f0, 0(tmp)	! block 32
	fsub	f8, f0, f8	! block 32
	subi	sp, sp, 32	! block 32
	sw	ra, 0(sp)	! block 32
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 32
	lw	ra, 0(sp)	! block 32
	addi	sp, sp, 32	! block 32
	fmv	f23, f8	! block 32
	jal	zero, beq_cont.21761
beq_else.21760:
	subi	sp, sp, 32	! block 33
	sw	ra, 0(sp)	! block 33
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 33
	lw	ra, 0(sp)	! block 33
	addi	sp, sp, 32	! block 33
	fmv	f23, f8	! block 33
beq_cont.21761:
beq_cont.21757:
	lw	t0, -28(sp)	! block 35
	flw	f8, 4(t0)	! block 35
loop.16123:
	la	tmp, l.15973
	flw	f0, 0(tmp)	! block 36
	fless	t0, f0, f8	! block 36
	bne	t0, zero, beq_else.21762
	la	tmp, l.15975
	flw	f0, 0(tmp)	! block 37
	fadd	f8, f0, f8	! block 37
	beq zero, zero, 	loop.16123
	jal	zero, beq_cont.21763
beq_else.21762:
	la	tmp, l.15975
	flw	f0, 0(tmp)	! block 38
	fless	t0, f0, f8	! block 38
	bne	t0, zero, beq_else.21764
	jal	zero, beq_cont.21765
beq_else.21764:
	fsub	f8, f8, f0	! block 40
	beq zero, zero, 	loop.16123
beq_cont.21765:
beq_cont.21763:
	la	tmp, pi.2507
	flw	f0, 0(tmp)	! block 43
	fless	t0, f8, f0	! block 43
	bne	t0, zero, beq_else.21766
	la	tmp, pi.2507
	flw	f0, 0(tmp)	! block 44
	fsub	f8, f8, f0	! block 44
	la	tmp, l.15921
	flw	f0, 0(tmp)	! block 44
	fless	t0, f8, f0	! block 44
	bne	t0, zero, beq_else.21768
	la	tmp, pi.2507
	flw	f0, 0(tmp)	! block 46
	fsub	f8, f0, f8	! block 46
	subi	sp, sp, 32	! block 46
	sw	ra, 0(sp)	! block 46
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 46
	lw	ra, 0(sp)	! block 46
	addi	sp, sp, 32	! block 46
	fneg	f8, f8	! block 46
	jal	zero, beq_cont.21769
beq_else.21768:
	subi	sp, sp, 32	! block 47
	sw	ra, 0(sp)	! block 47
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 47
	lw	ra, 0(sp)	! block 47
	addi	sp, sp, 32	! block 47
beq_cont.21769:
	fneg	f21, f8	! block 48
	jal	zero, beq_cont.21767
beq_else.21766:
	la	tmp, l.15921
	flw	f0, 0(tmp)	! block 45
	fless	t0, f8, f0	! block 45
	bne	t0, zero, beq_else.21770
	la	tmp, pi.2507
	flw	f0, 0(tmp)	! block 49
	fsub	f8, f0, f8	! block 49
	subi	sp, sp, 32	! block 49
	sw	ra, 0(sp)	! block 49
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 49
	lw	ra, 0(sp)	! block 49
	addi	sp, sp, 32	! block 49
	fneg	f21, f8	! block 49
	jal	zero, beq_cont.21771
beq_else.21770:
	subi	sp, sp, 32	! block 50
	sw	ra, 0(sp)	! block 50
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 50
	lw	ra, 0(sp)	! block 50
	addi	sp, sp, 32	! block 50
	fmv	f21, f8	! block 50
beq_cont.21771:
beq_cont.21767:
	lw	t0, -28(sp)	! block 52
	flw	f8, 4(t0)	! block 52
loop.16140:
	la	tmp, l.15973
	flw	f0, 0(tmp)	! block 53
	fless	t0, f0, f8	! block 53
	bne	t0, zero, beq_else.21772
	la	tmp, l.15975
	flw	f0, 0(tmp)	! block 54
	fadd	f8, f0, f8	! block 54
	beq zero, zero, 	loop.16140
	jal	zero, beq_cont.21773
beq_else.21772:
	la	tmp, l.15975
	flw	f0, 0(tmp)	! block 55
	fless	t0, f0, f8	! block 55
	bne	t0, zero, beq_else.21774
	jal	zero, beq_cont.21775
beq_else.21774:
	fsub	f8, f8, f0	! block 57
	beq zero, zero, 	loop.16140
beq_cont.21775:
beq_cont.21773:
	la	tmp, pi.2507
	flw	f0, 0(tmp)	! block 60
	fless	t0, f8, f0	! block 60
	bne	t0, zero, beq_else.21776
	la	tmp, pi.2507
	flw	f0, 0(tmp)	! block 61
	fsub	f8, f8, f0	! block 61
	la	tmp, l.15921
	flw	f0, 0(tmp)	! block 61
	fless	t0, f8, f0	! block 61
	bne	t0, zero, beq_else.21778
	la	tmp, pi.2507
	flw	f0, 0(tmp)	! block 63
	fsub	f8, f0, f8	! block 63
	subi	sp, sp, 32	! block 63
	sw	ra, 0(sp)	! block 63
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 63
	lw	ra, 0(sp)	! block 63
	addi	sp, sp, 32	! block 63
	jal	zero, beq_cont.21779
beq_else.21778:
	subi	sp, sp, 32	! block 64
	sw	ra, 0(sp)	! block 64
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 64
	lw	ra, 0(sp)	! block 64
	addi	sp, sp, 32	! block 64
beq_cont.21779:
	fneg	f24, f8	! block 65
	jal	zero, beq_cont.21777
beq_else.21776:
	la	tmp, l.15921
	flw	f0, 0(tmp)	! block 62
	fless	t0, f8, f0	! block 62
	bne	t0, zero, beq_else.21780
	la	tmp, pi.2507
	flw	f0, 0(tmp)	! block 66
	fsub	f8, f0, f8	! block 66
	subi	sp, sp, 32	! block 66
	sw	ra, 0(sp)	! block 66
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 66
	lw	ra, 0(sp)	! block 66
	addi	sp, sp, 32	! block 66
	fmv	f24, f8	! block 66
	jal	zero, beq_cont.21781
beq_else.21780:
	subi	sp, sp, 32	! block 67
	sw	ra, 0(sp)	! block 67
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 67
	lw	ra, 0(sp)	! block 67
	addi	sp, sp, 32	! block 67
	fmv	f24, f8	! block 67
beq_cont.21781:
beq_cont.21777:
	lw	t0, -28(sp)	! block 69
	flw	f8, 8(t0)	! block 69
loop.16157:
	la	tmp, l.15973
	flw	f0, 0(tmp)	! block 70
	fless	t0, f0, f8	! block 70
	bne	t0, zero, beq_else.21782
	la	tmp, l.15975
	flw	f0, 0(tmp)	! block 71
	fadd	f8, f0, f8	! block 71
	beq zero, zero, 	loop.16157
	jal	zero, beq_cont.21783
beq_else.21782:
	la	tmp, l.15975
	flw	f0, 0(tmp)	! block 72
	fless	t0, f0, f8	! block 72
	bne	t0, zero, beq_else.21784
	jal	zero, beq_cont.21785
beq_else.21784:
	fsub	f8, f8, f0	! block 74
	beq zero, zero, 	loop.16157
beq_cont.21785:
beq_cont.21783:
	la	tmp, pi.2507
	flw	f0, 0(tmp)	! block 77
	fless	t0, f8, f0	! block 77
	bne	t0, zero, beq_else.21786
	la	tmp, pi.2507
	flw	f0, 0(tmp)	! block 78
	fsub	f8, f8, f0	! block 78
	la	tmp, l.15921
	flw	f0, 0(tmp)	! block 78
	fless	t0, f8, f0	! block 78
	bne	t0, zero, beq_else.21788
	la	tmp, pi.2507
	flw	f0, 0(tmp)	! block 80
	fsub	f8, f0, f8	! block 80
	subi	sp, sp, 32	! block 80
	sw	ra, 0(sp)	! block 80
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 80
	lw	ra, 0(sp)	! block 80
	addi	sp, sp, 32	! block 80
	fneg	f8, f8	! block 80
	jal	zero, beq_cont.21789
beq_else.21788:
	subi	sp, sp, 32	! block 81
	sw	ra, 0(sp)	! block 81
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 81
	lw	ra, 0(sp)	! block 81
	addi	sp, sp, 32	! block 81
beq_cont.21789:
	fneg	f22, f8	! block 82
	jal	zero, beq_cont.21787
beq_else.21786:
	la	tmp, l.15921
	flw	f0, 0(tmp)	! block 79
	fless	t0, f8, f0	! block 79
	bne	t0, zero, beq_else.21790
	la	tmp, pi.2507
	flw	f0, 0(tmp)	! block 83
	fsub	f8, f0, f8	! block 83
	subi	sp, sp, 32	! block 83
	sw	ra, 0(sp)	! block 83
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 83
	lw	ra, 0(sp)	! block 83
	addi	sp, sp, 32	! block 83
	fneg	f22, f8	! block 83
	jal	zero, beq_cont.21791
beq_else.21790:
	subi	sp, sp, 32	! block 84
	sw	ra, 0(sp)	! block 84
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 84
	lw	ra, 0(sp)	! block 84
	addi	sp, sp, 32	! block 84
	fmv	f22, f8	! block 84
beq_cont.21791:
beq_cont.21787:
	lw	t0, -28(sp)	! block 86
	flw	f8, 8(t0)	! block 86
loop.16174:
	la	tmp, l.15973
	flw	f0, 0(tmp)	! block 87
	fless	t0, f0, f8	! block 87
	bne	t0, zero, beq_else.21792
	la	tmp, l.15975
	flw	f0, 0(tmp)	! block 88
	fadd	f8, f0, f8	! block 88
	beq zero, zero, 	loop.16174
	jal	zero, beq_cont.21793
beq_else.21792:
	la	tmp, l.15975
	flw	f0, 0(tmp)	! block 89
	fless	t0, f0, f8	! block 89
	bne	t0, zero, beq_else.21794
	jal	zero, beq_cont.21795
beq_else.21794:
	fsub	f8, f8, f0	! block 91
	beq zero, zero, 	loop.16174
beq_cont.21795:
beq_cont.21793:
	la	tmp, pi.2507
	flw	f0, 0(tmp)	! block 94
	fless	t0, f8, f0	! block 94
	bne	t0, zero, beq_else.21796
	la	tmp, pi.2507
	flw	f0, 0(tmp)	! block 95
	fsub	f8, f8, f0	! block 95
	la	tmp, l.15921
	flw	f0, 0(tmp)	! block 95
	fless	t0, f8, f0	! block 95
	bne	t0, zero, beq_else.21798
	la	tmp, pi.2507
	flw	f0, 0(tmp)	! block 97
	fsub	f8, f0, f8	! block 97
	subi	sp, sp, 32	! block 97
	sw	ra, 0(sp)	! block 97
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 97
	lw	ra, 0(sp)	! block 97
	addi	sp, sp, 32	! block 97
	jal	zero, beq_cont.21799
beq_else.21798:
	subi	sp, sp, 32	! block 98
	sw	ra, 0(sp)	! block 98
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 98
	lw	ra, 0(sp)	! block 98
	addi	sp, sp, 32	! block 98
beq_cont.21799:
	fneg	f8, f8	! block 99
	jal	zero, beq_cont.21797
beq_else.21796:
	la	tmp, l.15921
	flw	f0, 0(tmp)	! block 96
	fless	t0, f8, f0	! block 96
	bne	t0, zero, beq_else.21800
	la	tmp, pi.2507
	flw	f0, 0(tmp)	! block 100
	fsub	f8, f0, f8	! block 100
	subi	sp, sp, 32	! block 100
	sw	ra, 0(sp)	! block 100
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 100
	lw	ra, 0(sp)	! block 100
	addi	sp, sp, 32	! block 100
	jal	zero, beq_cont.21801
beq_else.21800:
	subi	sp, sp, 32	! block 101
	sw	ra, 0(sp)	! block 101
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 101
	lw	ra, 0(sp)	! block 101
	addi	sp, sp, 32	! block 101
beq_cont.21801:
beq_cont.21797:
	fmul	f4, f21, f22	! block 103
	fmul	f0, f23, f24	! block 103
	fmul	f1, f0, f22	! block 103
	fmul	f2, f20, f8	! block 103
	fsub	f5, f1, f2	! block 103
	fmul	f1, f20, f24	! block 103
	fmul	f2, f1, f22	! block 103
	fmul	f3, f23, f8	! block 103
	fadd	f3, f2, f3	! block 103
	fmul	f6, f21, f8	! block 103
	fmul	f0, f0, f8	! block 103
	fmul	f2, f20, f22	! block 103
	fadd	f2, f0, f2	! block 103
	fmul	f0, f1, f8	! block 103
	fmul	f1, f22, f23	! block 103
	fsub	f9, f0, f1	! block 103
	fneg	f10, f24	! block 103
	fmul	f11, f21, f23	! block 103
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
	la	tmp, l.15923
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
	lw	t0, -28(sp)	! block 103
	fsw	f0, 0(t0)	! block 103
	la	tmp, l.15923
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
	lw	t0, -28(sp)	! block 103
	fsw	f0, 4(t0)	! block 103
	la	tmp, l.15923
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
	lw	t0, -28(sp)	! block 103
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
	read_int	s7	! block 1
	li	t0, -1	! block 1
	bne	s7, t0, beq_else.21802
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
beq_else.21802:
	read_int	s2	! block 3
	read_int	t0	! block 3
	sw	t0, -48(sp)	! block 3
	read_int	s3	! block 3
	li	a0, 3	! block 3
	la	tmp, l.15973
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 56	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 56	! block 3
	mv	s0, a0	! block 3
	read_float	f0	! block 3
	fsw	f0, 0(s0)	! block 3
	read_float	f0	! block 3
	fsw	f0, 4(s0)	! block 3
	read_float	f0	! block 3
	fsw	f0, 8(s0)	! block 3
	li	a0, 3	! block 3
	la	tmp, l.15973
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 56	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 56	! block 3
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
	la	tmp, l.15973
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 56	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 56	! block 3
	mv	s4, a0	! block 3
	read_float	f0	! block 3
	fsw	f0, 0(s4)	! block 3
	read_float	f0	! block 3
	fsw	f0, 4(s4)	! block 3
	li	a0, 3	! block 3
	la	tmp, l.15973
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 56	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 56	! block 3
	mv	s1, a0	! block 3
	read_float	f0	! block 3
	fsw	f0, 0(s1)	! block 3
	read_float	f0	! block 3
	fsw	f0, 4(s1)	! block 3
	read_float	f0	! block 3
	fsw	f0, 8(s1)	! block 3
	li	a0, 3	! block 3
	la	tmp, l.15973
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 56	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 56	! block 3
	mv	s5, a0	! block 3
	bne	s3, zero, beq_else.21803
	jal	zero, beq_cont.21804
beq_else.21803:
	read_float	f0	! block 5
	la	tmp, l.15971
	flw	f1, 0(tmp)	! block 5
	fmul	f0, f0, f1	! block 5
	fsw	f0, 0(s5)	! block 5
	read_float	f0	! block 5
	la	tmp, l.15971
	flw	f1, 0(tmp)	! block 5
	fmul	f0, f0, f1	! block 5
	fsw	f0, 4(s5)	! block 5
	read_float	f0	! block 5
	la	tmp, l.15971
	flw	f1, 0(tmp)	! block 5
	fmul	f0, f0, f1	! block 5
	fsw	f0, 8(s5)	! block 5
beq_cont.21804:
	li	t0, 2	! block 6
	bne	s2, t0, beq_else.21805
	li	s8, 1	! block 7
	jal	zero, beq_cont.21806
beq_else.21805:
	mv	s8, s9	! block 8
beq_cont.21806:
	li	a0, 4	! block 9
	la	tmp, l.15973
	flw	f8, 0(tmp)	! block 9
	subi	sp, sp, 56	! block 9
	sw	ra, 0(sp)	! block 9
	jal	ra, min_caml_create_float_array	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 56	! block 9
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
	lw	t1, -48(sp)	! block 9
	sw	t1, 8(t0)	! block 9
	sw	s2, 4(t0)	! block 9
	sw	s7, 0(t0)	! block 9
	lw	t1, -44(sp)	! block 9
	slli	t2, t1, 2	! block 9
	la	t1, objects.2478
	add	t1, t1, t2	! block 9
	sw	t0, 0(t1)	! block 9
	li	t0, 3	! block 9
	bne	s2, t0, beq_else.21807
	flw	f1, 0(s0)	! block 10
	fiszero	t0, f1	! block 10
	bne	t0, zero, beq_else.21809
	fiszero	t0, f1	! block 12
	bne	t0, zero, beq_else.21811
	fispos	t0, f1	! block 14
	bne	t0, zero, beq_else.21813
	la	tmp, l.16243
	flw	f0, 0(tmp)	! block 16
	jal	zero, beq_cont.21814
beq_else.21813:
	la	tmp, l.15922
	flw	f0, 0(tmp)	! block 17
beq_cont.21814:
	jal	zero, beq_cont.21812
beq_else.21811:
	la	tmp, l.15973
	flw	f0, 0(tmp)	! block 15
beq_cont.21812:
	fsqr	f1, f1	! block 19
	finv	f1, f1	! block 19
	fmul	f0, f0, f1	! block 19
	jal	zero, beq_cont.21810
beq_else.21809:
	la	tmp, l.15973
	flw	f0, 0(tmp)	! block 13
beq_cont.21810:
	fsw	f0, 0(s0)	! block 20
	flw	f1, 4(s0)	! block 20
	fiszero	t0, f1	! block 20
	bne	t0, zero, beq_else.21815
	fiszero	t0, f1	! block 21
	bne	t0, zero, beq_else.21817
	fispos	t0, f1	! block 23
	bne	t0, zero, beq_else.21819
	la	tmp, l.16243
	flw	f0, 0(tmp)	! block 25
	jal	zero, beq_cont.21820
beq_else.21819:
	la	tmp, l.15922
	flw	f0, 0(tmp)	! block 26
beq_cont.21820:
	jal	zero, beq_cont.21818
beq_else.21817:
	la	tmp, l.15973
	flw	f0, 0(tmp)	! block 24
beq_cont.21818:
	fsqr	f1, f1	! block 28
	finv	f1, f1	! block 28
	fmul	f0, f0, f1	! block 28
	jal	zero, beq_cont.21816
beq_else.21815:
	la	tmp, l.15973
	flw	f0, 0(tmp)	! block 22
beq_cont.21816:
	fsw	f0, 4(s0)	! block 29
	flw	f1, 8(s0)	! block 29
	fiszero	t0, f1	! block 29
	bne	t0, zero, beq_else.21821
	fiszero	t0, f1	! block 30
	bne	t0, zero, beq_else.21823
	fispos	t0, f1	! block 32
	bne	t0, zero, beq_else.21825
	la	tmp, l.16243
	flw	f0, 0(tmp)	! block 34
	jal	zero, beq_cont.21826
beq_else.21825:
	la	tmp, l.15922
	flw	f0, 0(tmp)	! block 35
beq_cont.21826:
	jal	zero, beq_cont.21824
beq_else.21823:
	la	tmp, l.15973
	flw	f0, 0(tmp)	! block 33
beq_cont.21824:
	fsqr	f1, f1	! block 37
	finv	f1, f1	! block 37
	fmul	f0, f0, f1	! block 37
	jal	zero, beq_cont.21822
beq_else.21821:
	la	tmp, l.15973
	flw	f0, 0(tmp)	! block 31
beq_cont.21822:
	fsw	f0, 8(s0)	! block 38
	jal	zero, beq_cont.21808
beq_else.21807:
	li	t0, 2	! block 11
	bne	s2, t0, beq_else.21827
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
	bne	t0, zero, beq_else.21829
	bne	t1, zero, beq_else.21831
	la	tmp, l.15922
	flw	f0, 0(tmp)	! block 43
	finv	f1, f1	! block 43
	fmul	f1, f0, f1	! block 43
	jal	zero, beq_cont.21832
beq_else.21831:
	la	tmp, l.16243
	flw	f0, 0(tmp)	! block 44
	finv	f1, f1	! block 44
	fmul	f1, f0, f1	! block 44
beq_cont.21832:
	jal	zero, beq_cont.21830
beq_else.21829:
	la	tmp, l.15922
	flw	f1, 0(tmp)	! block 42
beq_cont.21830:
	flw	f0, 0(s0)	! block 46
	fmul	f0, f0, f1	! block 46
	fsw	f0, 0(s0)	! block 46
	flw	f0, 4(s0)	! block 46
	fmul	f0, f0, f1	! block 46
	fsw	f0, 4(s0)	! block 46
	flw	f0, 8(s0)	! block 46
	fmul	f0, f0, f1	! block 46
	fsw	f0, 8(s0)	! block 46
	jal	zero, beq_cont.21828
beq_else.21827:
beq_cont.21828:
beq_cont.21808:
	bne	s3, zero, beq_else.21833
	jal	zero, beq_cont.21834
beq_else.21833:
	mv	a0, s0	! block 50
	mv	a1, s5	! block 50
	subi	sp, sp, 56	! block 50
	sw	ra, 0(sp)	! block 50
	jal	ra, rotate_quadratic_matrix.2661	! block 50
	lw	ra, 0(sp)	! block 50
	addi	sp, sp, 56	! block 50
beq_cont.21834:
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
	bne	s7, a1, beq_else.21835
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
beq_else.21835:
	addi	s0, s6, 1	! block 3
	read_int	s3	! block 3
	li	a1, -1	! block 3
	bne	s3, a1, beq_else.21836
	addi	a0, s0, 1	! block 4
	subi	sp, sp, 40	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, min_caml_create_array	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 40	! block 4
	jal	zero, beq_cont.21837
beq_else.21836:
	addi	s1, s0, 1	! block 5
	read_int	s5	! block 5
	li	a1, -1	! block 5
	bne	s5, a1, beq_else.21838
	addi	a0, s1, 1	! block 6
	subi	sp, sp, 40	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, min_caml_create_array	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 40	! block 6
	jal	zero, beq_cont.21839
beq_else.21838:
	addi	s2, s1, 1	! block 7
	read_int	s4	! block 7
	li	a1, -1	! block 7
	bne	s4, a1, beq_else.21840
	addi	a0, s2, 1	! block 8
	subi	sp, sp, 40	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 40	! block 8
	jal	zero, beq_cont.21841
beq_else.21840:
	addi	a0, s2, 1	! block 9
	subi	sp, sp, 40	! block 9
	sw	ra, 0(sp)	! block 9
	jal	ra, read_net_item.2670	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 40	! block 9
	slli	t0, s2, 2	! block 9
	add	t0, a0, t0	! block 9
	sw	s4, 0(t0)	! block 9
beq_cont.21841:
	slli	t0, s1, 2	! block 10
	add	t0, a0, t0	! block 10
	sw	s5, 0(t0)	! block 10
beq_cont.21839:
	slli	t0, s0, 2	! block 11
	add	t0, a0, t0	! block 11
	sw	s3, 0(t0)	! block 11
beq_cont.21837:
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
	bne	s0, a1, beq_else.21842
	li	a0, 1	! block 2
	subi	sp, sp, 40	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, min_caml_create_array	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 40	! block 2
	mv	s3, a0	! block 2
	jal	zero, beq_cont.21843
beq_else.21842:
	read_int	s3	! block 3
	li	a1, -1	! block 3
	bne	s3, a1, beq_else.21844
	li	a0, 2	! block 4
	subi	sp, sp, 40	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, min_caml_create_array	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 40	! block 4
	jal	zero, beq_cont.21845
beq_else.21844:
	read_int	s1	! block 5
	li	a1, -1	! block 5
	bne	s1, a1, beq_else.21846
	li	a0, 3	! block 6
	subi	sp, sp, 40	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, min_caml_create_array	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 40	! block 6
	jal	zero, beq_cont.21847
beq_else.21846:
	li	a0, 3	! block 7
	subi	sp, sp, 40	! block 7
	sw	ra, 0(sp)	! block 7
	jal	ra, read_net_item.2670	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 40	! block 7
	sw	s1, 8(a0)	! block 7
beq_cont.21847:
	sw	s3, 4(a0)	! block 8
beq_cont.21845:
	sw	s0, 0(a0)	! block 9
	mv	s3, a0	! block 9
beq_cont.21843:
	lw	t0, 0(s3)	! block 10
	li	t1, -1	! block 10
	bne	t0, t1, beq_else.21848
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
beq_else.21848:
	addi	s7, s2, 1	! block 12
	read_int	s1	! block 12
	li	a1, -1	! block 12
	bne	s1, a1, beq_else.21849
	li	a0, 1	! block 13
	subi	sp, sp, 40	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 40	! block 13
	mv	s4, a0	! block 13
	jal	zero, beq_cont.21850
beq_else.21849:
	read_int	s0	! block 14
	li	a1, -1	! block 14
	bne	s0, a1, beq_else.21851
	li	a0, 2	! block 15
	subi	sp, sp, 40	! block 15
	sw	ra, 0(sp)	! block 15
	jal	ra, min_caml_create_array	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 40	! block 15
	jal	zero, beq_cont.21852
beq_else.21851:
	li	a0, 2	! block 16
	subi	sp, sp, 40	! block 16
	sw	ra, 0(sp)	! block 16
	jal	ra, read_net_item.2670	! block 16
	lw	ra, 0(sp)	! block 16
	addi	sp, sp, 40	! block 16
	sw	s0, 4(a0)	! block 16
beq_cont.21852:
	sw	s1, 0(a0)	! block 17
	mv	s4, a0	! block 17
beq_cont.21850:
	lw	t0, 0(s4)	! block 18
	li	t1, -1	! block 18
	bne	t0, t1, beq_else.21853
	addi	a0, s7, 1	! block 19
	mv	a1, s4	! block 19
	subi	sp, sp, 40	! block 19
	sw	ra, 0(sp)	! block 19
	jal	ra, min_caml_create_array	! block 19
	lw	ra, 0(sp)	! block 19
	addi	sp, sp, 40	! block 19
	jal	zero, beq_cont.21854
beq_else.21853:
	addi	s0, s7, 1	! block 20
	read_int	s1	! block 20
	li	a1, -1	! block 20
	bne	s1, a1, beq_else.21855
	li	a0, 1	! block 21
	subi	sp, sp, 40	! block 21
	sw	ra, 0(sp)	! block 21
	jal	ra, min_caml_create_array	! block 21
	lw	ra, 0(sp)	! block 21
	addi	sp, sp, 40	! block 21
	mv	s6, a0	! block 21
	jal	zero, beq_cont.21856
beq_else.21855:
	li	a0, 1	! block 22
	subi	sp, sp, 40	! block 22
	sw	ra, 0(sp)	! block 22
	jal	ra, read_net_item.2670	! block 22
	lw	ra, 0(sp)	! block 22
	addi	sp, sp, 40	! block 22
	sw	s1, 0(a0)	! block 22
	mv	s6, a0	! block 22
beq_cont.21856:
	li	a0, 0	! block 23
	lw	t0, 0(s6)	! block 23
	li	t1, -1	! block 23
	bne	t0, t1, beq_else.21857
	addi	a0, s0, 1	! block 24
	mv	a1, s6	! block 24
	subi	sp, sp, 40	! block 24
	sw	ra, 0(sp)	! block 24
	jal	ra, min_caml_create_array	! block 24
	lw	ra, 0(sp)	! block 24
	addi	sp, sp, 40	! block 24
	jal	zero, beq_cont.21858
beq_else.21857:
	addi	s1, s0, 1	! block 25
	subi	sp, sp, 40	! block 25
	sw	ra, 0(sp)	! block 25
	jal	ra, read_net_item.2670	! block 25
	lw	ra, 0(sp)	! block 25
	addi	sp, sp, 40	! block 25
	mv	s5, a0	! block 25
	lw	t0, 0(s5)	! block 25
	li	t1, -1	! block 25
	bne	t0, t1, beq_else.21859
	addi	a0, s1, 1	! block 26
	mv	a1, s5	! block 26
	subi	sp, sp, 40	! block 26
	sw	ra, 0(sp)	! block 26
	jal	ra, min_caml_create_array	! block 26
	lw	ra, 0(sp)	! block 26
	addi	sp, sp, 40	! block 26
	jal	zero, beq_cont.21860
beq_else.21859:
	addi	a0, s1, 1	! block 27
	subi	sp, sp, 40	! block 27
	sw	ra, 0(sp)	! block 27
	jal	ra, read_or_network.2672	! block 27
	lw	ra, 0(sp)	! block 27
	addi	sp, sp, 40	! block 27
	slli	t0, s1, 2	! block 27
	add	t0, a0, t0	! block 27
	sw	s5, 0(t0)	! block 27
beq_cont.21860:
	slli	t0, s0, 2	! block 28
	add	t0, a0, t0	! block 28
	sw	s6, 0(t0)	! block 28
beq_cont.21858:
	slli	t0, s7, 2	! block 29
	add	t0, a0, t0	! block 29
	sw	s4, 0(t0)	! block 29
beq_cont.21854:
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
	flw	f0, 0(a1)	! block 1
	fiszero	t0, f0	! block 1
	bne	t0, zero, beq_else.21861
	lw	t2, 16(a0)	! block 2
	lw	t1, 24(a0)	! block 2
	flw	f0, 0(a1)	! block 2
	fisneg	t0, f0	! block 2
	xor	t0, t1, t0	! block 2
	flw	f0, 0(t2)	! block 2
	bne	t0, zero, beq_else.21863
	fneg	f0, f0	! block 4
	jal	zero, beq_cont.21864
beq_else.21863:
beq_cont.21864:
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
	bne	t0, zero, beq_else.21865
	li	t0, 0	! block 7
	jal	zero, beq_cont.21866
beq_else.21865:
	flw	f0, 8(a1)	! block 8
	fmul	f0, f0, f2	! block 8
	fadd	f0, f0, f10	! block 8
	fabs	f1, f0	! block 8
	flw	f0, 8(t2)	! block 8
	fless	t0, f1, f0	! block 8
	bne	t0, zero, beq_else.21867
	li	t0, 0	! block 9
	jal	zero, beq_cont.21868
beq_else.21867:
	la	t0, solver_dist.2485
	fsw	f2, 0(t0)	! block 10
	li	t0, 1	! block 10
beq_cont.21868:
beq_cont.21866:
	jal	zero, beq_cont.21862
beq_else.21861:
	li	t0, 0	! block 3
beq_cont.21862:
	bne	t0, zero, beq_else.21869
	flw	f0, 4(a1)	! block 14
	fiszero	t0, f0	! block 14
	bne	t0, zero, beq_else.21870
	lw	t2, 16(a0)	! block 16
	lw	t1, 24(a0)	! block 16
	flw	f0, 4(a1)	! block 16
	fisneg	t0, f0	! block 16
	xor	t0, t1, t0	! block 16
	flw	f0, 4(t2)	! block 16
	bne	t0, zero, beq_else.21872
	fneg	f0, f0	! block 18
	jal	zero, beq_cont.21873
beq_else.21872:
beq_cont.21873:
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
	bne	t0, zero, beq_else.21874
	li	t0, 0	! block 21
	jal	zero, beq_cont.21875
beq_else.21874:
	flw	f0, 0(a1)	! block 22
	fmul	f0, f0, f2	! block 22
	fadd	f0, f0, f8	! block 22
	fabs	f1, f0	! block 22
	flw	f0, 0(t2)	! block 22
	fless	t0, f1, f0	! block 22
	bne	t0, zero, beq_else.21876
	li	t0, 0	! block 23
	jal	zero, beq_cont.21877
beq_else.21876:
	la	t0, solver_dist.2485
	fsw	f2, 0(t0)	! block 24
	li	t0, 1	! block 24
beq_cont.21877:
beq_cont.21875:
	jal	zero, beq_cont.21871
beq_else.21870:
	li	t0, 0	! block 17
beq_cont.21871:
	bne	t0, zero, beq_else.21878
	flw	f0, 8(a1)	! block 28
	fiszero	t0, f0	! block 28
	bne	t0, zero, beq_else.21879
	lw	t2, 16(a0)	! block 30
	lw	t1, 24(a0)	! block 30
	flw	f0, 8(a1)	! block 30
	fisneg	t0, f0	! block 30
	xor	t0, t1, t0	! block 30
	flw	f0, 8(t2)	! block 30
	bne	t0, zero, beq_else.21881
	fneg	f0, f0	! block 32
	jal	zero, beq_cont.21882
beq_else.21881:
beq_cont.21882:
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
	bne	t0, zero, beq_else.21883
	li	t0, 0	! block 35
	jal	zero, beq_cont.21884
beq_else.21883:
	flw	f0, 4(a1)	! block 36
	fmul	f0, f0, f2	! block 36
	fadd	f0, f0, f9	! block 36
	fabs	f1, f0	! block 36
	flw	f0, 4(t2)	! block 36
	fless	t0, f1, f0	! block 36
	bne	t0, zero, beq_else.21885
	li	t0, 0	! block 37
	jal	zero, beq_cont.21886
beq_else.21885:
	la	t0, solver_dist.2485
	fsw	f2, 0(t0)	! block 38
	li	t0, 1	! block 38
beq_cont.21886:
beq_cont.21884:
	jal	zero, beq_cont.21880
beq_else.21879:
	li	t0, 0	! block 31
beq_cont.21880:
	bne	t0, zero, beq_else.21887
	li	a0, 0	! block 42
	ret
beq_else.21887:
	li	a0, 3	! block 43
	ret
beq_else.21878:
	li	a0, 2	! block 29
	ret
beq_else.21869:
	li	a0, 1	! block 15
	ret
solver_second.2712:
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
	bne	t0, zero, beq_else.21888
	jal	zero, beq_cont.21889
beq_else.21888:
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
beq_cont.21889:
	fiszero	t0, f2	! block 4
	bne	t0, zero, beq_else.21890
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
	bne	t0, zero, beq_else.21891
	jal	zero, beq_cont.21892
beq_else.21891:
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
beq_cont.21892:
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
	bne	t0, zero, beq_else.21893
	jal	zero, beq_cont.21894
beq_else.21893:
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
beq_cont.21894:
	lw	t1, 4(a0)	! block 12
	li	t0, 3	! block 12
	bne	t1, t0, beq_else.21895
	la	tmp, l.15922
	flw	f3, 0(tmp)	! block 13
	fsub	f0, f0, f3	! block 13
	jal	zero, beq_cont.21896
beq_else.21895:
beq_cont.21896:
	fsqr	f3, f1	! block 15
	fmul	f0, f2, f0	! block 15
	fsub	f0, f3, f0	! block 15
	fispos	t0, f0	! block 15
	bne	t0, zero, beq_else.21897
	li	a0, 0	! block 16
	ret
beq_else.21897:
	fsqrt	f0, f0	! block 17
	lw	t0, 24(a0)	! block 17
	bne	t0, zero, beq_else.21898
	fneg	f0, f0	! block 18
	jal	zero, beq_cont.21899
beq_else.21898:
beq_cont.21899:
	fsub	f1, f0, f1	! block 20
	finv	f0, f2	! block 20
	fmul	f0, f1, f0	! block 20
	la	t0, solver_dist.2485
	fsw	f0, 0(t0)	! block 20
	li	a0, 1	! block 20
	ret
beq_else.21890:
	li	a0, 0	! block 6
	ret
solver_rect_fast.2722:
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
	bne	t0, zero, beq_else.21900
	li	t0, 0	! block 2
	jal	zero, beq_cont.21901
beq_else.21900:
	flw	f0, 8(a1)	! block 3
	fmul	f0, f0, f2	! block 3
	fadd	f0, f0, f10	! block 3
	fabs	f1, f0	! block 3
	lw	t0, 16(a0)	! block 3
	flw	f0, 8(t0)	! block 3
	fless	t0, f1, f0	! block 3
	bne	t0, zero, beq_else.21902
	li	t0, 0	! block 4
	jal	zero, beq_cont.21903
beq_else.21902:
	flw	f0, 4(a2)	! block 5
	fiszero	t0, f0	! block 5
	xori	t0, t0, 1	! block 5
beq_cont.21903:
beq_cont.21901:
	bne	t0, zero, beq_else.21904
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
	bne	t0, zero, beq_else.21905
	li	t0, 0	! block 10
	jal	zero, beq_cont.21906
beq_else.21905:
	flw	f0, 8(a1)	! block 11
	fmul	f0, f0, f2	! block 11
	fadd	f0, f0, f10	! block 11
	fabs	f1, f0	! block 11
	lw	t0, 16(a0)	! block 11
	flw	f0, 8(t0)	! block 11
	fless	t0, f1, f0	! block 11
	bne	t0, zero, beq_else.21907
	li	t0, 0	! block 12
	jal	zero, beq_cont.21908
beq_else.21907:
	flw	f0, 12(a2)	! block 13
	fiszero	t0, f0	! block 13
	xori	t0, t0, 1	! block 13
beq_cont.21908:
beq_cont.21906:
	bne	t0, zero, beq_else.21909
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
	bne	t0, zero, beq_else.21910
	li	t0, 0	! block 18
	jal	zero, beq_cont.21911
beq_else.21910:
	flw	f0, 4(a1)	! block 19
	fmul	f0, f0, f2	! block 19
	fadd	f0, f0, f9	! block 19
	fabs	f1, f0	! block 19
	lw	t0, 16(a0)	! block 19
	flw	f0, 4(t0)	! block 19
	fless	t0, f1, f0	! block 19
	bne	t0, zero, beq_else.21912
	li	t0, 0	! block 20
	jal	zero, beq_cont.21913
beq_else.21912:
	flw	f0, 20(a2)	! block 21
	fiszero	t0, f0	! block 21
	xori	t0, t0, 1	! block 21
beq_cont.21913:
beq_cont.21911:
	bne	t0, zero, beq_else.21914
	li	a0, 0	! block 24
	ret
beq_else.21914:
	la	t0, solver_dist.2485
	fsw	f2, 0(t0)	! block 25
	li	a0, 3	! block 25
	ret
beq_else.21909:
	la	t0, solver_dist.2485
	fsw	f2, 0(t0)	! block 17
	li	a0, 2	! block 17
	ret
beq_else.21904:
	la	t0, solver_dist.2485
	fsw	f2, 0(t0)	! block 9
	li	a0, 1	! block 9
	ret
solver_second_fast.2735:
	flw	f4, 0(a1)	! block 1
	fiszero	t0, f4	! block 1
	bne	t0, zero, beq_else.21915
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
	bne	t0, zero, beq_else.21916
	jal	zero, beq_cont.21917
beq_else.21916:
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
beq_cont.21917:
	lw	t1, 4(a0)	! block 6
	li	t0, 3	! block 6
	bne	t1, t0, beq_else.21918
	la	tmp, l.15922
	flw	f1, 0(tmp)	! block 7
	fsub	f0, f0, f1	! block 7
	jal	zero, beq_cont.21919
beq_else.21918:
beq_cont.21919:
	fsqr	f1, f3	! block 9
	fmul	f0, f4, f0	! block 9
	fsub	f0, f1, f0	! block 9
	fispos	t0, f0	! block 9
	bne	t0, zero, beq_else.21920
	li	a0, 0	! block 10
	ret
beq_else.21920:
	lw	t0, 24(a0)	! block 11
	bne	t0, zero, beq_else.21921
	fsqrt	f0, f0	! block 12
	fsub	f1, f3, f0	! block 12
	flw	f0, 16(a1)	! block 12
	fmul	f0, f1, f0	! block 12
	la	t0, solver_dist.2485
	fsw	f0, 0(t0)	! block 12
	jal	zero, beq_cont.21922
beq_else.21921:
	fsqrt	f0, f0	! block 13
	fadd	f1, f0, f3	! block 13
	flw	f0, 16(a1)	! block 13
	fmul	f0, f1, f0	! block 13
	la	t0, solver_dist.2485
	fsw	f0, 0(t0)	! block 13
beq_cont.21922:
	li	a0, 1	! block 14
	ret
beq_else.21915:
	li	a0, 0	! block 3
	ret
solver_fast.2741:
	mv	t0, a0	! block 1
	slli	t2, t0, 2	! block 1
	la	t1, objects.2478
	add	t1, t1, t2	! block 1
	lw	a0, 0(t1)	! block 1
	flw	f1, 0(a2)	! block 1
	lw	t1, 20(a0)	! block 1
	flw	f0, 0(t1)	! block 1
	fsub	f8, f1, f0	! block 1
	li	t2, 1	! block 1
	flw	f1, 4(a2)	! block 1
	lw	t1, 20(a0)	! block 1
	flw	f0, 4(t1)	! block 1
	fsub	f9, f1, f0	! block 1
	li	t3, 2	! block 1
	flw	f1, 8(a2)	! block 1
	lw	t1, 20(a0)	! block 1
	flw	f0, 8(t1)	! block 1
	fsub	f10, f1, f0	! block 1
	lw	t1, 4(a1)	! block 1
	slli	t0, t0, 2	! block 1
	add	t0, t1, t0	! block 1
	lw	a2, 0(t0)	! block 1
	lw	t0, 4(a0)	! block 1
	bne	t0, t2, beq_else.21923
	lw	a1, 0(a1)	! block 2
	jal	zero, solver_rect_fast.2722	! block 2
beq_else.21923:
	bne	t0, t3, beq_else.21924
	flw	f0, 0(a2)	! block 4
	fisneg	t0, f0	! block 4
	bne	t0, zero, beq_else.21925
	li	a0, 0	! block 6
	ret
beq_else.21925:
	flw	f0, 4(a2)	! block 7
	fmul	f1, f0, f8	! block 7
	flw	f0, 8(a2)	! block 7
	fmul	f0, f0, f9	! block 7
	fadd	f1, f1, f0	! block 7
	flw	f0, 12(a2)	! block 7
	fmul	f0, f0, f10	! block 7
	fadd	f0, f1, f0	! block 7
	la	t0, solver_dist.2485
	fsw	f0, 0(t0)	! block 7
	li	a0, 1	! block 7
	ret
beq_else.21924:
	mv	a1, a2	! block 5
	jal	zero, solver_second_fast.2735	! block 5
solver_second_fast2.2752:
	flw	f3, 0(a1)	! block 1
	fiszero	t0, f3	! block 1
	bne	t0, zero, beq_else.21926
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
	bne	t0, zero, beq_else.21927
	li	a0, 0	! block 4
	ret
beq_else.21927:
	lw	t0, 24(a0)	! block 5
	bne	t0, zero, beq_else.21928
	fsqrt	f0, f0	! block 6
	fsub	f1, f2, f0	! block 6
	flw	f0, 16(a1)	! block 6
	fmul	f0, f1, f0	! block 6
	la	t0, solver_dist.2485
	fsw	f0, 0(t0)	! block 6
	jal	zero, beq_cont.21929
beq_else.21928:
	fsqrt	f0, f0	! block 7
	fadd	f1, f0, f2	! block 7
	flw	f0, 16(a1)	! block 7
	fmul	f0, f1, f0	! block 7
	la	t0, solver_dist.2485
	fsw	f0, 0(t0)	! block 7
beq_cont.21929:
	li	a0, 1	! block 8
	ret
beq_else.21926:
	li	a0, 0	! block 3
	ret
setup_rect_table.2762:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	mv	s1, a0	! block 1
	mv	s0, a1	! block 1
	li	a0, 6	! block 1
	la	tmp, l.15973
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	flw	f0, 0(s1)	! block 1
	fiszero	t0, f0	! block 1
	bne	t0, zero, beq_else.21930
	lw	t1, 24(s0)	! block 2
	flw	f0, 0(s1)	! block 2
	fisneg	t0, f0	! block 2
	xor	t0, t1, t0	! block 2
	lw	t1, 16(s0)	! block 2
	flw	f0, 0(t1)	! block 2
	bne	t0, zero, beq_else.21932
	fneg	f0, f0	! block 4
	jal	zero, beq_cont.21933
beq_else.21932:
beq_cont.21933:
	fsw	f0, 0(a0)	! block 6
	la	tmp, l.15922
	flw	f0, 0(tmp)	! block 6
	flw	f1, 0(s1)	! block 6
	finv	f1, f1	! block 6
	fmul	f0, f0, f1	! block 6
	fsw	f0, 4(a0)	! block 6
	jal	zero, beq_cont.21931
beq_else.21930:
	la	tmp, l.15973
	flw	f0, 0(tmp)	! block 3
	fsw	f0, 4(a0)	! block 3
beq_cont.21931:
	flw	f0, 4(s1)	! block 7
	fiszero	t0, f0	! block 7
	bne	t0, zero, beq_else.21934
	lw	t1, 24(s0)	! block 8
	flw	f0, 4(s1)	! block 8
	fisneg	t0, f0	! block 8
	xor	t0, t1, t0	! block 8
	lw	t1, 16(s0)	! block 8
	flw	f0, 4(t1)	! block 8
	bne	t0, zero, beq_else.21936
	fneg	f0, f0	! block 10
	jal	zero, beq_cont.21937
beq_else.21936:
beq_cont.21937:
	fsw	f0, 8(a0)	! block 12
	la	tmp, l.15922
	flw	f0, 0(tmp)	! block 12
	flw	f1, 4(s1)	! block 12
	finv	f1, f1	! block 12
	fmul	f0, f0, f1	! block 12
	fsw	f0, 12(a0)	! block 12
	jal	zero, beq_cont.21935
beq_else.21934:
	la	tmp, l.15973
	flw	f0, 0(tmp)	! block 9
	fsw	f0, 12(a0)	! block 9
beq_cont.21935:
	flw	f0, 8(s1)	! block 13
	fiszero	t0, f0	! block 13
	bne	t0, zero, beq_else.21938
	lw	t1, 24(s0)	! block 14
	flw	f0, 8(s1)	! block 14
	fisneg	t0, f0	! block 14
	xor	t0, t1, t0	! block 14
	lw	t1, 16(s0)	! block 14
	flw	f0, 8(t1)	! block 14
	bne	t0, zero, beq_else.21940
	fneg	f0, f0	! block 16
	jal	zero, beq_cont.21941
beq_else.21940:
beq_cont.21941:
	fsw	f0, 16(a0)	! block 18
	la	tmp, l.15922
	flw	f0, 0(tmp)	! block 18
	flw	f1, 8(s1)	! block 18
	finv	f1, f1	! block 18
	fmul	f0, f0, f1	! block 18
	fsw	f0, 20(a0)	! block 18
	jal	zero, beq_cont.21939
beq_else.21938:
	la	tmp, l.15973
	flw	f0, 0(tmp)	! block 15
	fsw	f0, 20(a0)	! block 15
beq_cont.21939:
	lw	s0, -4(sp)	! block 19
	lw	s1, -8(sp)	! block 19
	ret
setup_surface_table.2765:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	mv	s1, a0	! block 1
	mv	s0, a1	! block 1
	li	a0, 4	! block 1
	la	tmp, l.15973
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
	bne	t0, zero, beq_else.21942
	la	tmp, l.15973
	flw	f0, 0(tmp)	! block 2
	fsw	f0, 0(a0)	! block 2
	jal	zero, beq_cont.21943
beq_else.21942:
	la	tmp, l.16243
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
beq_cont.21943:
	lw	s0, -4(sp)	! block 4
	lw	s1, -8(sp)	! block 4
	ret
setup_second_table.2768:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	mv	s1, a0	! block 1
	mv	s0, a1	! block 1
	li	a0, 5	! block 1
	la	tmp, l.15973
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
	bne	t0, zero, beq_else.21944
	jal	zero, beq_cont.21945
beq_else.21944:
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
beq_cont.21945:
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
	bne	t0, zero, beq_else.21946
	fsw	f6, 4(a0)	! block 5
	fsw	f4, 8(a0)	! block 5
	fsw	f5, 12(a0)	! block 5
	jal	zero, beq_cont.21947
beq_else.21946:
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
beq_cont.21947:
	fiszero	t0, f0	! block 7
	bne	t0, zero, beq_else.21948
	la	tmp, l.15922
	flw	f1, 0(tmp)	! block 8
	finv	f0, f0	! block 8
	fmul	f0, f1, f0	! block 8
	fsw	f0, 16(a0)	! block 8
	jal	zero, beq_cont.21949
beq_else.21948:
beq_cont.21949:
	lw	s0, -4(sp)	! block 10
	lw	s1, -8(sp)	! block 10
	ret
setup_startp_constants.2776:
loop.16551:
	blt	a1, zero, bge_else.21950
	slli	t1, a1, 2	! block 3
	la	t0, objects.2478
	add	t0, t0, t1	! block 3
	lw	t3, 0(t0)	! block 3
	lw	t1, 40(t3)	! block 3
	lw	t2, 4(t3)	! block 3
	flw	f1, 0(a0)	! block 3
	lw	t0, 20(t3)	! block 3
	flw	f0, 0(t0)	! block 3
	fsub	f0, f1, f0	! block 3
	fsw	f0, 0(t1)	! block 3
	flw	f1, 4(a0)	! block 3
	lw	t0, 20(t3)	! block 3
	flw	f0, 4(t0)	! block 3
	fsub	f0, f1, f0	! block 3
	fsw	f0, 4(t1)	! block 3
	flw	f1, 8(a0)	! block 3
	lw	t0, 20(t3)	! block 3
	flw	f0, 8(t0)	! block 3
	fsub	f0, f1, f0	! block 3
	fsw	f0, 8(t1)	! block 3
	li	t0, 2	! block 3
	bne	t2, t0, beq_else.21951
	lw	t0, 16(t3)	! block 5
	flw	f1, 0(t1)	! block 5
	flw	f3, 4(t1)	! block 5
	flw	f2, 8(t1)	! block 5
	flw	f0, 0(t0)	! block 5
	fmul	f1, f1, f0	! block 5
	flw	f0, 4(t0)	! block 5
	fmul	f0, f3, f0	! block 5
	fadd	f1, f1, f0	! block 5
	flw	f0, 8(t0)	! block 5
	fmul	f0, f2, f0	! block 5
	fadd	f0, f1, f0	! block 5
	fsw	f0, 12(t1)	! block 5
	jal	zero, beq_cont.21952
beq_else.21951:
	blt	t0, t2, bge_else.21953
	jal	zero, bge_cont.21954
bge_else.21953:
	flw	f3, 0(t1)	! block 8
	flw	f4, 4(t1)	! block 8
	flw	f5, 8(t1)	! block 8
	fsqr	f1, f3	! block 8
	lw	t0, 16(t3)	! block 8
	flw	f0, 0(t0)	! block 8
	fmul	f2, f1, f0	! block 8
	fsqr	f1, f4	! block 8
	lw	t0, 16(t3)	! block 8
	flw	f0, 4(t0)	! block 8
	fmul	f0, f1, f0	! block 8
	fadd	f2, f2, f0	! block 8
	fsqr	f1, f5	! block 8
	lw	t0, 16(t3)	! block 8
	flw	f0, 8(t0)	! block 8
	fmul	f0, f1, f0	! block 8
	fadd	f0, f2, f0	! block 8
	lw	t0, 12(t3)	! block 8
	bne	t0, zero, beq_else.21955
	jal	zero, beq_cont.21956
beq_else.21955:
	fmul	f2, f4, f5	! block 10
	lw	t0, 36(t3)	! block 10
	flw	f1, 0(t0)	! block 10
	fmul	f1, f2, f1	! block 10
	fadd	f2, f1, f0	! block 10
	fmul	f1, f3, f5	! block 10
	lw	t0, 36(t3)	! block 10
	flw	f0, 4(t0)	! block 10
	fmul	f0, f1, f0	! block 10
	fadd	f2, f2, f0	! block 10
	fmul	f1, f3, f4	! block 10
	lw	t0, 36(t3)	! block 10
	flw	f0, 8(t0)	! block 10
	fmul	f0, f1, f0	! block 10
	fadd	f0, f2, f0	! block 10
beq_cont.21956:
	li	t0, 3	! block 11
	bne	t2, t0, beq_else.21957
	la	tmp, l.15922
	flw	f1, 0(tmp)	! block 12
	fsub	f0, f0, f1	! block 12
	jal	zero, beq_cont.21958
beq_else.21957:
beq_cont.21958:
	fsw	f0, 12(t1)	! block 14
bge_cont.21954:
beq_cont.21952:
	subi	a1, a1, 1	! block 16
	beq zero, zero, 	loop.16551
bge_else.21950:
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
	bne	t0, t2, beq_else.21959
	fabs	f1, f3	! block 2
	lw	t0, 16(a0)	! block 2
	flw	f0, 0(t0)	! block 2
	fless	t0, f1, f0	! block 2
	bne	t0, zero, beq_else.21960
	li	t0, 0	! block 4
	jal	zero, beq_cont.21961
beq_else.21960:
	fabs	f1, f4	! block 5
	lw	t0, 16(a0)	! block 5
	flw	f0, 4(t0)	! block 5
	fless	t0, f1, f0	! block 5
	bne	t0, zero, beq_else.21962
	li	t0, 0	! block 6
	jal	zero, beq_cont.21963
beq_else.21962:
	fabs	f1, f5	! block 7
	lw	t0, 16(a0)	! block 7
	flw	f0, 8(t0)	! block 7
	fless	t0, f1, f0	! block 7
beq_cont.21963:
beq_cont.21961:
	bne	t0, zero, beq_else.21964
	lw	t0, 24(a0)	! block 10
	xori	a0, t0, 1	! block 10
	ret
beq_else.21964:
	lw	a0, 24(a0)	! block 11
	ret
beq_else.21959:
	bne	t0, t1, beq_else.21965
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
beq_else.21965:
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
	bne	t0, zero, beq_else.21966
	jal	zero, beq_cont.21967
beq_else.21966:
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
beq_cont.21967:
	lw	t1, 4(a0)	! block 16
	li	t0, 3	! block 16
	bne	t1, t0, beq_else.21968
	la	tmp, l.15922
	flw	f1, 0(tmp)	! block 17
	fsub	f0, f0, f1	! block 17
	jal	zero, beq_cont.21969
beq_else.21968:
beq_cont.21969:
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
	fsw	f20, -24(sp)	! block 1
	fsw	f21, -28(sp)	! block 1
	fsw	f22, -32(sp)	! block 1
	mv	s2, a0	! block 1
	mv	s0, a1	! block 1
loop.16597:
	slli	t0, s2, 2	! block 2
	add	t0, s0, t0	! block 2
	lw	s1, 0(t0)	! block 2
	li	t0, -1	! block 2
	bne	s1, t0, beq_else.21970
	lw	s0, -4(sp)	! block 3
	lw	s1, -8(sp)	! block 3
	lw	s2, -12(sp)	! block 3
	lw	s3, -16(sp)	! block 3
	lw	s4, -20(sp)	! block 3
	flw	f20, -24(sp)	! block 3
	flw	f21, -28(sp)	! block 3
	flw	f22, -32(sp)	! block 3
	li	a0, 0	! block 3
	ret
beq_else.21970:
	slli	t1, s1, 2	! block 4
	la	t0, objects.2478
	add	t0, t0, t1	! block 4
	lw	a0, 0(t0)	! block 4
	la	t0, intersection_point.2488
	flw	f0, 0(t0)	! block 4
	lw	t0, 20(a0)	! block 4
	flw	f1, 0(t0)	! block 4
	fsub	f8, f0, f1	! block 4
	li	t0, 1	! block 4
	la	t1, intersection_point.2488
	flw	f0, 4(t1)	! block 4
	lw	t1, 20(a0)	! block 4
	flw	f1, 4(t1)	! block 4
	fsub	f9, f0, f1	! block 4
	li	t1, 2	! block 4
	la	t2, intersection_point.2488
	flw	f0, 8(t2)	! block 4
	lw	t2, 20(a0)	! block 4
	flw	f1, 8(t2)	! block 4
	fsub	f10, f0, f1	! block 4
	lw	t2, 4(s4)	! block 4
	slli	t3, s1, 2	! block 4
	add	t2, t2, t3	! block 4
	lw	a2, 0(t2)	! block 4
	lw	t2, 4(a0)	! block 4
	bne	t2, t0, beq_else.21971
	lw	a1, 0(s4)	! block 5
	subi	sp, sp, 40	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, solver_rect_fast.2722	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 40	! block 5
	jal	zero, beq_cont.21972
beq_else.21971:
	bne	t2, t1, beq_else.21973
	flw	f0, 0(a2)	! block 7
	fisneg	t0, f0	! block 7
	bne	t0, zero, beq_else.21975
	li	a0, 0	! block 9
	jal	zero, beq_cont.21976
beq_else.21975:
	flw	f0, 4(a2)	! block 10
	fmul	f0, f0, f8	! block 10
	flw	f1, 8(a2)	! block 10
	fmul	f1, f1, f9	! block 10
	fadd	f0, f0, f1	! block 10
	flw	f1, 12(a2)	! block 10
	fmul	f1, f1, f10	! block 10
	fadd	f0, f0, f1	! block 10
	la	t0, solver_dist.2485
	fsw	f0, 0(t0)	! block 10
	li	a0, 1	! block 10
beq_cont.21976:
	jal	zero, beq_cont.21974
beq_else.21973:
	mv	a1, a2	! block 8
	subi	sp, sp, 40	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, solver_second_fast.2735	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 40	! block 8
beq_cont.21974:
beq_cont.21972:
	la	t0, solver_dist.2485
	flw	f1, 0(t0)	! block 13
	bne	a0, zero, beq_else.21977
	li	t0, 0	! block 14
	jal	zero, beq_cont.21978
beq_else.21977:
	la	tmp, l.16631
	flw	f0, 0(tmp)	! block 15
	fless	t0, f1, f0	! block 15
beq_cont.21978:
	bne	t0, zero, beq_else.21979
	slli	t1, s1, 2	! block 17
	la	t0, objects.2478
	add	t0, t0, t1	! block 17
	lw	t0, 0(t0)	! block 17
	lw	t0, 24(t0)	! block 17
	bne	t0, zero, beq_else.21980
	lw	s0, -4(sp)	! block 19
	lw	s1, -8(sp)	! block 19
	lw	s2, -12(sp)	! block 19
	lw	s3, -16(sp)	! block 19
	lw	s4, -20(sp)	! block 19
	flw	f20, -24(sp)	! block 19
	flw	f21, -28(sp)	! block 19
	flw	f22, -32(sp)	! block 19
	li	a0, 0	! block 19
	ret
beq_else.21980:
	addi	t1, s2, 1	! block 20
	mv	t0, s0	! block 20
	mv	s2, t1	! block 20
	mv	s0, t0	! block 20
	beq zero, zero, 	loop.16597
beq_else.21979:
	la	tmp, l.16632
	flw	f0, 0(tmp)	! block 18
	fadd	f2, f0, f1	! block 18
	la	t0, light.2481
	flw	f0, 0(t0)	! block 18
	fmul	f0, f0, f2	! block 18
	la	t0, intersection_point.2488
	flw	f1, 0(t0)	! block 18
	fadd	f22, f0, f1	! block 18
	la	t0, light.2481
	flw	f0, 4(t0)	! block 18
	fmul	f0, f0, f2	! block 18
	la	t0, intersection_point.2488
	flw	f1, 4(t0)	! block 18
	fadd	f21, f0, f1	! block 18
	la	t0, light.2481
	flw	f0, 8(t0)	! block 18
	fmul	f0, f0, f2	! block 18
	la	t0, intersection_point.2488
	flw	f1, 8(t0)	! block 18
	fadd	f20, f0, f1	! block 18
	li	s3, 0	! block 18
	mv	s1, s0	! block 18
loop.16645:
	slli	t0, s3, 2	! block 21
	add	t0, s1, t0	! block 21
	lw	t1, 0(t0)	! block 21
	li	t0, -1	! block 21
	bne	t1, t0, beq_else.21981
	li	t0, 1	! block 22
	jal	zero, beq_cont.21982
beq_else.21981:
	slli	t1, t1, 2	! block 23
	la	t0, objects.2478
	add	t0, t0, t1	! block 23
	lw	a0, 0(t0)	! block 23
	fmv	f8, f22	! block 23
	fmv	f9, f21	! block 23
	fmv	f10, f20	! block 23
	subi	sp, sp, 40	! block 23
	sw	ra, 0(sp)	! block 23
	jal	ra, is_outside.2796	! block 23
	lw	ra, 0(sp)	! block 23
	addi	sp, sp, 40	! block 23
	bne	a0, zero, beq_else.21983
	addi	t1, s3, 1	! block 24
	mv	t0, s1	! block 24
	mv	s3, t1	! block 24
	mv	s1, t0	! block 24
	beq zero, zero, 	loop.16645
	jal	zero, beq_cont.21984
beq_else.21983:
	li	t0, 0	! block 25
beq_cont.21984:
beq_cont.21982:
	bne	t0, zero, beq_else.21985
	addi	t1, s2, 1	! block 29
	mv	t0, s0	! block 29
	mv	s2, t1	! block 29
	mv	s0, t0	! block 29
	beq zero, zero, 	loop.16597
beq_else.21985:
	lw	s0, -4(sp)	! block 30
	lw	s1, -8(sp)	! block 30
	lw	s2, -12(sp)	! block 30
	lw	s3, -16(sp)	! block 30
	lw	s4, -20(sp)	! block 30
	flw	f20, -24(sp)	! block 30
	flw	f21, -28(sp)	! block 30
	flw	f22, -32(sp)	! block 30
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
	mv	s2, a0	! block 1
	mv	s1, a1	! block 1
loop.16664:
	slli	t0, s2, 2	! block 2
	add	t0, s1, t0	! block 2
	lw	s0, 0(t0)	! block 2
	lw	t3, 0(s0)	! block 2
	li	t0, -1	! block 2
	bne	t3, t0, beq_else.21986
	lw	s0, -4(sp)	! block 3
	lw	s1, -8(sp)	! block 3
	lw	s2, -12(sp)	! block 3
	lw	s3, -16(sp)	! block 3
	lw	s4, -20(sp)	! block 3
	lw	s5, -24(sp)	! block 3
	lw	s6, -28(sp)	! block 3
	li	a0, 0	! block 3
	ret
beq_else.21986:
	li	t0, 99	! block 4
	bne	t3, t0, beq_else.21987
	li	t0, 1	! block 5
	jal	zero, beq_cont.21988
beq_else.21987:
	slli	t1, t3, 2	! block 6
	la	t0, objects.2478
	add	t0, t0, t1	! block 6
	lw	a0, 0(t0)	! block 6
	la	t0, intersection_point.2488
	flw	f0, 0(t0)	! block 6
	lw	t0, 20(a0)	! block 6
	flw	f1, 0(t0)	! block 6
	fsub	f8, f0, f1	! block 6
	li	t0, 1	! block 6
	la	t1, intersection_point.2488
	flw	f0, 4(t1)	! block 6
	lw	t1, 20(a0)	! block 6
	flw	f1, 4(t1)	! block 6
	fsub	f9, f0, f1	! block 6
	li	t1, 2	! block 6
	la	t2, intersection_point.2488
	flw	f0, 8(t2)	! block 6
	lw	t2, 20(a0)	! block 6
	flw	f1, 8(t2)	! block 6
	fsub	f10, f0, f1	! block 6
	lw	t2, 4(s6)	! block 6
	slli	t3, t3, 2	! block 6
	add	t2, t2, t3	! block 6
	lw	a2, 0(t2)	! block 6
	lw	t2, 4(a0)	! block 6
	bne	t2, t0, beq_else.21989
	lw	a1, 0(s6)	! block 7
	subi	sp, sp, 32	! block 7
	sw	ra, 0(sp)	! block 7
	jal	ra, solver_rect_fast.2722	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 32	! block 7
	jal	zero, beq_cont.21990
beq_else.21989:
	bne	t2, t1, beq_else.21991
	flw	f0, 0(a2)	! block 9
	fisneg	t0, f0	! block 9
	bne	t0, zero, beq_else.21993
	li	a0, 0	! block 11
	jal	zero, beq_cont.21994
beq_else.21993:
	flw	f0, 4(a2)	! block 12
	fmul	f0, f0, f8	! block 12
	flw	f1, 8(a2)	! block 12
	fmul	f1, f1, f9	! block 12
	fadd	f0, f0, f1	! block 12
	flw	f1, 12(a2)	! block 12
	fmul	f1, f1, f10	! block 12
	fadd	f0, f0, f1	! block 12
	la	t0, solver_dist.2485
	fsw	f0, 0(t0)	! block 12
	li	a0, 1	! block 12
beq_cont.21994:
	jal	zero, beq_cont.21992
beq_else.21991:
	mv	a1, a2	! block 10
	subi	sp, sp, 32	! block 10
	sw	ra, 0(sp)	! block 10
	jal	ra, solver_second_fast.2735	! block 10
	lw	ra, 0(sp)	! block 10
	addi	sp, sp, 32	! block 10
beq_cont.21992:
beq_cont.21990:
	bne	a0, zero, beq_else.21995
	li	t0, 0	! block 16
	jal	zero, beq_cont.21996
beq_else.21995:
	la	t0, solver_dist.2485
	flw	f0, 0(t0)	! block 17
	la	tmp, l.16699
	flw	f1, 0(tmp)	! block 17
	fless	t0, f0, f1	! block 17
	li	s3, 0	! block 17
	bne	t0, zero, beq_else.21997
	li	t0, 0	! block 18
	jal	zero, beq_cont.21998
beq_else.21997:
	li	s4, 1	! block 19
	mv	s5, s0	! block 19
loop.16700:
	slli	t0, s4, 2	! block 20
	add	t0, s5, t0	! block 20
	lw	t1, 0(t0)	! block 20
	li	t0, -1	! block 20
	bne	t1, t0, beq_else.21999
	li	t0, 0	! block 21
	jal	zero, beq_cont.22000
beq_else.21999:
	slli	t1, t1, 2	! block 22
	la	t0, and_net.2483
	add	t0, t0, t1	! block 22
	lw	a1, 0(t0)	! block 22
	mv	a0, s3	! block 22
	subi	sp, sp, 32	! block 22
	sw	ra, 0(sp)	! block 22
	jal	ra, shadow_check_and_group.2807	! block 22
	lw	ra, 0(sp)	! block 22
	addi	sp, sp, 32	! block 22
	bne	a0, zero, beq_else.22001
	addi	t1, s4, 1	! block 23
	mv	t0, s5	! block 23
	mv	s4, t1	! block 23
	mv	s5, t0	! block 23
	beq zero, zero, 	loop.16700
	jal	zero, beq_cont.22002
beq_else.22001:
	li	t0, 1	! block 24
beq_cont.22002:
beq_cont.22000:
	bne	t0, zero, beq_else.22003
	li	t0, 0	! block 28
	jal	zero, beq_cont.22004
beq_else.22003:
	li	t0, 1	! block 29
beq_cont.22004:
beq_cont.21998:
beq_cont.21996:
beq_cont.21988:
	li	s3, 0	! block 33
	bne	t0, zero, beq_else.22005
	addi	t1, s2, 1	! block 34
	mv	t0, s1	! block 34
	mv	s2, t1	! block 34
	mv	s1, t0	! block 34
	beq zero, zero, 	loop.16664
beq_else.22005:
	li	s4, 1	! block 35
loop.16708:
	slli	t0, s4, 2	! block 36
	add	t0, s0, t0	! block 36
	lw	t1, 0(t0)	! block 36
	li	t0, -1	! block 36
	bne	t1, t0, beq_else.22006
	li	t0, 0	! block 37
	jal	zero, beq_cont.22007
beq_else.22006:
	slli	t1, t1, 2	! block 38
	la	t0, and_net.2483
	add	t0, t0, t1	! block 38
	lw	a1, 0(t0)	! block 38
	mv	a0, s3	! block 38
	subi	sp, sp, 32	! block 38
	sw	ra, 0(sp)	! block 38
	jal	ra, shadow_check_and_group.2807	! block 38
	lw	ra, 0(sp)	! block 38
	addi	sp, sp, 32	! block 38
	bne	a0, zero, beq_else.22008
	addi	t1, s4, 1	! block 39
	mv	t0, s0	! block 39
	mv	s4, t1	! block 39
	mv	s0, t0	! block 39
	beq zero, zero, 	loop.16708
	jal	zero, beq_cont.22009
beq_else.22008:
	li	t0, 1	! block 40
beq_cont.22009:
beq_cont.22007:
	bne	t0, zero, beq_else.22010
	addi	t1, s2, 1	! block 44
	mv	t0, s1	! block 44
	mv	s2, t1	! block 44
	mv	s1, t0	! block 44
	beq zero, zero, 	loop.16664
beq_else.22010:
	lw	s0, -4(sp)	! block 45
	lw	s1, -8(sp)	! block 45
	lw	s2, -12(sp)	! block 45
	lw	s3, -16(sp)	! block 45
	lw	s4, -20(sp)	! block 45
	lw	s5, -24(sp)	! block 45
	lw	s6, -28(sp)	! block 45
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
	fsw	f20, -32(sp)	! block 1
	fsw	f21, -36(sp)	! block 1
	fsw	f22, -40(sp)	! block 1
	fsw	f23, -44(sp)	! block 1
	fsw	f24, -48(sp)	! block 1
	fsw	f25, -52(sp)	! block 1
	fsw	f26, -56(sp)	! block 1
	mv	s2, a0	! block 1
	mv	s1, a1	! block 1
	mv	s0, a2	! block 1
loop.16720:
	slli	t0, s2, 2	! block 2
	add	t0, s1, t0	! block 2
	lw	s4, 0(t0)	! block 2
	li	t0, -1	! block 2
	bne	s4, t0, beq_else.22011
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
	flw	f23, -44(sp)	! block 3
	flw	f24, -48(sp)	! block 3
	flw	f25, -52(sp)	! block 3
	flw	f26, -56(sp)	! block 3
	ret
beq_else.22011:
	slli	t1, s4, 2	! block 4
	la	t0, objects.2478
	add	t0, t0, t1	! block 4
	lw	a0, 0(t0)	! block 4
	la	t0, startp.2497
	flw	f0, 0(t0)	! block 4
	lw	t0, 20(a0)	! block 4
	flw	f1, 0(t0)	! block 4
	fsub	f8, f0, f1	! block 4
	li	t0, 1	! block 4
	la	t1, startp.2497
	flw	f0, 4(t1)	! block 4
	lw	t1, 20(a0)	! block 4
	flw	f1, 4(t1)	! block 4
	fsub	f9, f0, f1	! block 4
	li	t1, 2	! block 4
	la	t2, startp.2497
	flw	f0, 8(t2)	! block 4
	lw	t2, 20(a0)	! block 4
	flw	f1, 8(t2)	! block 4
	fsub	f10, f0, f1	! block 4
	lw	t2, 4(a0)	! block 4
	bne	t2, t0, beq_else.22012
	mv	a1, s0	! block 5
	subi	sp, sp, 64	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, solver_rect.2687	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 64	! block 5
	mv	s6, a0	! block 5
	jal	zero, beq_cont.22013
beq_else.22012:
	bne	t2, t1, beq_else.22014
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
	bne	t0, zero, beq_else.22016
	li	s6, 0	! block 9
	jal	zero, beq_cont.22017
beq_else.22016:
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
	la	t0, solver_dist.2485
	fsw	f0, 0(t0)	! block 10
	li	s6, 1	! block 10
beq_cont.22017:
	jal	zero, beq_cont.22015
beq_else.22014:
	mv	a1, s0	! block 8
	subi	sp, sp, 64	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, solver_second.2712	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 64	! block 8
	mv	s6, a0	! block 8
beq_cont.22015:
beq_cont.22013:
	bne	s6, zero, beq_else.22018
	slli	t1, s4, 2	! block 14
	la	t0, objects.2478
	add	t0, t0, t1	! block 14
	lw	t0, 0(t0)	! block 14
	lw	t0, 24(t0)	! block 14
	bne	t0, zero, beq_else.22019
	lw	s0, -4(sp)	! block 16
	lw	s1, -8(sp)	! block 16
	lw	s2, -12(sp)	! block 16
	lw	s3, -16(sp)	! block 16
	lw	s4, -20(sp)	! block 16
	lw	s5, -24(sp)	! block 16
	lw	s6, -28(sp)	! block 16
	flw	f20, -32(sp)	! block 16
	flw	f21, -36(sp)	! block 16
	flw	f22, -40(sp)	! block 16
	flw	f23, -44(sp)	! block 16
	flw	f24, -48(sp)	! block 16
	flw	f25, -52(sp)	! block 16
	flw	f26, -56(sp)	! block 16
	ret
beq_else.22019:
	addi	t2, s2, 1	! block 17
	mv	t1, s1	! block 17
	mv	t0, s0	! block 17
	mv	s2, t2	! block 17
	mv	s1, t1	! block 17
	mv	s0, t0	! block 17
	beq zero, zero, 	loop.16720
beq_else.22018:
	la	t0, solver_dist.2485
	flw	f1, 0(t0)	! block 15
	la	tmp, l.15973
	flw	f0, 0(tmp)	! block 15
	fless	t0, f0, f1	! block 15
	bne	t0, zero, beq_else.22020
	jal	zero, beq_cont.22021
beq_else.22020:
	la	t0, tmin.2487
	flw	f0, 0(t0)	! block 19
	fless	t0, f1, f0	! block 19
	bne	t0, zero, beq_else.22022
	jal	zero, beq_cont.22023
beq_else.22022:
	la	tmp, l.16632
	flw	f0, 0(tmp)	! block 21
	fadd	f26, f0, f1	! block 21
	flw	f0, 0(s0)	! block 21
	fmul	f0, f0, f26	! block 21
	la	t0, startp.2497
	flw	f1, 0(t0)	! block 21
	fadd	f23, f0, f1	! block 21
	flw	f0, 4(s0)	! block 21
	fmul	f0, f0, f26	! block 21
	la	t0, startp.2497
	flw	f1, 4(t0)	! block 21
	fadd	f24, f0, f1	! block 21
	flw	f0, 8(s0)	! block 21
	fmul	f0, f0, f26	! block 21
	la	t0, startp.2497
	flw	f1, 8(t0)	! block 21
	fadd	f25, f0, f1	! block 21
	li	s5, 0	! block 21
	mv	s3, s1	! block 21
	fmv	f22, f23	! block 21
	fmv	f21, f24	! block 21
	fmv	f20, f25	! block 21
loop.16769:
	slli	t0, s5, 2	! block 22
	add	t0, s3, t0	! block 22
	lw	t1, 0(t0)	! block 22
	li	t0, -1	! block 22
	bne	t1, t0, beq_else.22024
	li	t0, 1	! block 23
	jal	zero, beq_cont.22025
beq_else.22024:
	slli	t1, t1, 2	! block 24
	la	t0, objects.2478
	add	t0, t0, t1	! block 24
	lw	a0, 0(t0)	! block 24
	fmv	f8, f22	! block 24
	fmv	f9, f21	! block 24
	fmv	f10, f20	! block 24
	subi	sp, sp, 64	! block 24
	sw	ra, 0(sp)	! block 24
	jal	ra, is_outside.2796	! block 24
	lw	ra, 0(sp)	! block 24
	addi	sp, sp, 64	! block 24
	bne	a0, zero, beq_else.22026
	addi	t1, s5, 1	! block 25
	mv	t0, s3	! block 25
	mv	s5, t1	! block 25
	mv	s3, t0	! block 25
	beq zero, zero, 	loop.16769
	jal	zero, beq_cont.22027
beq_else.22026:
	li	t0, 0	! block 26
beq_cont.22027:
beq_cont.22025:
	bne	t0, zero, beq_else.22028
	jal	zero, beq_cont.22029
beq_else.22028:
	la	t0, tmin.2487
	fsw	f26, 0(t0)	! block 31
	la	t0, intersection_point.2488
	fsw	f23, 0(t0)	! block 31
	la	t0, intersection_point.2488
	fsw	f24, 4(t0)	! block 31
	la	t0, intersection_point.2488
	fsw	f25, 8(t0)	! block 31
	la	t0, intersected_object_id.2489
	sw	s4, 0(t0)	! block 31
	la	t0, intsec_rectside.2486
	sw	s6, 0(t0)	! block 31
beq_cont.22029:
beq_cont.22023:
beq_cont.22021:
	addi	t2, s2, 1	! block 34
	mv	t1, s1	! block 34
	mv	t0, s0	! block 34
	mv	s2, t2	! block 34
	mv	s1, t1	! block 34
	mv	s0, t0	! block 34
	beq zero, zero, 	loop.16720
trace_or_matrix.2824:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	sw	s3, -16(sp)	! block 1
	sw	s4, -20(sp)	! block 1
	sw	s5, -24(sp)	! block 1
	sw	s6, -28(sp)	! block 1
	sw	s7, -32(sp)	! block 1
	mv	s3, a0	! block 1
	mv	s6, a1	! block 1
	mv	s1, a2	! block 1
loop.16808:
	slli	t0, s3, 2	! block 2
	add	t0, s6, t0	! block 2
	lw	s2, 0(t0)	! block 2
	li	s7, 0	! block 2
	lw	t1, 0(s2)	! block 2
	li	s0, -1	! block 2
	bne	t1, s0, beq_else.22030
	lw	s0, -4(sp)	! block 3
	lw	s1, -8(sp)	! block 3
	lw	s2, -12(sp)	! block 3
	lw	s3, -16(sp)	! block 3
	lw	s4, -20(sp)	! block 3
	lw	s5, -24(sp)	! block 3
	lw	s6, -28(sp)	! block 3
	lw	s7, -32(sp)	! block 3
	ret
beq_else.22030:
	li	t0, 99	! block 4
	bne	t1, t0, beq_else.22031
	li	s4, 1	! block 5
	mv	s5, s2	! block 5
	mv	s2, s1	! block 5
loop.16859:
	slli	t0, s4, 2	! block 7
	add	t0, s5, t0	! block 7
	lw	t0, 0(t0)	! block 7
	bne	t0, s0, beq_else.22033
	jal	zero, beq_cont.22034
beq_else.22033:
	slli	t1, t0, 2	! block 9
	la	t0, and_net.2483
	add	t0, t0, t1	! block 9
	lw	a1, 0(t0)	! block 9
	mv	a0, s7	! block 9
	mv	a2, s2	! block 9
	subi	sp, sp, 40	! block 9
	sw	ra, 0(sp)	! block 9
	jal	ra, solve_each_element.2816	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 40	! block 9
	addi	t2, s4, 1	! block 9
	mv	t1, s5	! block 9
	mv	t0, s2	! block 9
	mv	s4, t2	! block 9
	mv	s5, t1	! block 9
	mv	s2, t0	! block 9
	beq zero, zero, 	loop.16859
beq_cont.22034:
	jal	zero, beq_cont.22032
beq_else.22031:
	slli	t1, t1, 2	! block 6
	la	t0, objects.2478
	add	t0, t0, t1	! block 6
	lw	a0, 0(t0)	! block 6
	la	t0, startp.2497
	flw	f0, 0(t0)	! block 6
	lw	t0, 20(a0)	! block 6
	flw	f1, 0(t0)	! block 6
	fsub	f8, f0, f1	! block 6
	li	t0, 1	! block 6
	la	t1, startp.2497
	flw	f0, 4(t1)	! block 6
	lw	t1, 20(a0)	! block 6
	flw	f1, 4(t1)	! block 6
	fsub	f9, f0, f1	! block 6
	li	t1, 2	! block 6
	la	t2, startp.2497
	flw	f0, 8(t2)	! block 6
	lw	t2, 20(a0)	! block 6
	flw	f1, 8(t2)	! block 6
	fsub	f10, f0, f1	! block 6
	lw	t2, 4(a0)	! block 6
	bne	t2, t0, beq_else.22035
	mv	a1, s1	! block 12
	subi	sp, sp, 40	! block 12
	sw	ra, 0(sp)	! block 12
	jal	ra, solver_rect.2687	! block 12
	lw	ra, 0(sp)	! block 12
	addi	sp, sp, 40	! block 12
	jal	zero, beq_cont.22036
beq_else.22035:
	bne	t2, t1, beq_else.22037
	lw	t1, 16(a0)	! block 14
	flw	f0, 0(s1)	! block 14
	flw	f1, 0(t1)	! block 14
	fmul	f0, f0, f1	! block 14
	flw	f1, 4(s1)	! block 14
	flw	f2, 4(t1)	! block 14
	fmul	f1, f1, f2	! block 14
	fadd	f0, f0, f1	! block 14
	flw	f1, 8(s1)	! block 14
	flw	f2, 8(t1)	! block 14
	fmul	f1, f1, f2	! block 14
	fadd	f2, f0, f1	! block 14
	fispos	t0, f2	! block 14
	bne	t0, zero, beq_else.22039
	li	a0, 0	! block 16
	jal	zero, beq_cont.22040
beq_else.22039:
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
	la	t0, solver_dist.2485
	fsw	f0, 0(t0)	! block 17
	li	a0, 1	! block 17
beq_cont.22040:
	jal	zero, beq_cont.22038
beq_else.22037:
	mv	a1, s1	! block 15
	subi	sp, sp, 40	! block 15
	sw	ra, 0(sp)	! block 15
	jal	ra, solver_second.2712	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 40	! block 15
beq_cont.22038:
beq_cont.22036:
	bne	a0, zero, beq_else.22041
	jal	zero, beq_cont.22042
beq_else.22041:
	la	t0, solver_dist.2485
	flw	f1, 0(t0)	! block 22
	la	t0, tmin.2487
	flw	f0, 0(t0)	! block 22
	fless	t0, f1, f0	! block 22
	li	s0, 0	! block 22
	bne	t0, zero, beq_else.22043
	jal	zero, beq_cont.22044
beq_else.22043:
	li	s4, 1	! block 24
	mv	s5, s1	! block 24
loop.16849:
	slli	t0, s4, 2	! block 25
	add	t0, s2, t0	! block 25
	lw	t1, 0(t0)	! block 25
	li	t0, -1	! block 25
	bne	t1, t0, beq_else.22045
	jal	zero, beq_cont.22046
beq_else.22045:
	slli	t1, t1, 2	! block 27
	la	t0, and_net.2483
	add	t0, t0, t1	! block 27
	lw	a1, 0(t0)	! block 27
	mv	a0, s0	! block 27
	mv	a2, s5	! block 27
	subi	sp, sp, 40	! block 27
	sw	ra, 0(sp)	! block 27
	jal	ra, solve_each_element.2816	! block 27
	lw	ra, 0(sp)	! block 27
	addi	sp, sp, 40	! block 27
	addi	t2, s4, 1	! block 27
	mv	t1, s2	! block 27
	mv	t0, s5	! block 27
	mv	s4, t2	! block 27
	mv	s2, t1	! block 27
	mv	s5, t0	! block 27
	beq zero, zero, 	loop.16849
beq_cont.22046:
beq_cont.22044:
beq_cont.22042:
beq_cont.22032:
	addi	t2, s3, 1	! block 32
	mv	t1, s6	! block 32
	mv	t0, s1	! block 32
	mv	s3, t2	! block 32
	mv	s6, t1	! block 32
	mv	s1, t0	! block 32
	beq zero, zero, 	loop.16808
solve_each_element_fast.2830:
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
	fsw	f23, -44(sp)	! block 1
	fsw	f24, -48(sp)	! block 1
	fsw	f25, -52(sp)	! block 1
	fsw	f26, -56(sp)	! block 1
	mv	s3, a0	! block 1
	mv	s0, a1	! block 1
	mv	s1, a2	! block 1
loop.16872:
	lw	s2, 0(s1)	! block 2
	slli	t0, s3, 2	! block 2
	add	t0, s0, t0	! block 2
	lw	s4, 0(t0)	! block 2
	li	t0, -1	! block 2
	bne	s4, t0, beq_else.22047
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
	flw	f23, -44(sp)	! block 3
	flw	f24, -48(sp)	! block 3
	flw	f25, -52(sp)	! block 3
	flw	f26, -56(sp)	! block 3
	ret
beq_else.22047:
	slli	t1, s4, 2	! block 4
	la	t0, objects.2478
	add	t0, t0, t1	! block 4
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
	bne	t3, t1, beq_else.22048
	lw	a1, 0(s1)	! block 5
	subi	sp, sp, 64	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, solver_rect_fast.2722	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 64	! block 5
	mv	s6, a0	! block 5
	jal	zero, beq_cont.22049
beq_else.22048:
	bne	t3, t2, beq_else.22050
	flw	f0, 0(a2)	! block 7
	fisneg	t1, f0	! block 7
	bne	t1, zero, beq_else.22052
	li	s6, 0	! block 9
	jal	zero, beq_cont.22053
beq_else.22052:
	flw	f0, 0(a2)	! block 10
	flw	f1, 12(t0)	! block 10
	fmul	f0, f0, f1	! block 10
	la	t0, solver_dist.2485
	fsw	f0, 0(t0)	! block 10
	li	s6, 1	! block 10
beq_cont.22053:
	jal	zero, beq_cont.22051
beq_else.22050:
	mv	a1, a2	! block 8
	mv	a2, t0	! block 8
	subi	sp, sp, 64	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, solver_second_fast2.2752	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 64	! block 8
	mv	s6, a0	! block 8
beq_cont.22051:
beq_cont.22049:
	bne	s6, zero, beq_else.22054
	slli	t1, s4, 2	! block 14
	la	t0, objects.2478
	add	t0, t0, t1	! block 14
	lw	t0, 0(t0)	! block 14
	lw	t0, 24(t0)	! block 14
	bne	t0, zero, beq_else.22055
	lw	s0, -4(sp)	! block 16
	lw	s1, -8(sp)	! block 16
	lw	s2, -12(sp)	! block 16
	lw	s3, -16(sp)	! block 16
	lw	s4, -20(sp)	! block 16
	lw	s5, -24(sp)	! block 16
	lw	s6, -28(sp)	! block 16
	flw	f20, -32(sp)	! block 16
	flw	f21, -36(sp)	! block 16
	flw	f22, -40(sp)	! block 16
	flw	f23, -44(sp)	! block 16
	flw	f24, -48(sp)	! block 16
	flw	f25, -52(sp)	! block 16
	flw	f26, -56(sp)	! block 16
	ret
beq_else.22055:
	addi	t2, s3, 1	! block 17
	mv	t1, s0	! block 17
	mv	t0, s1	! block 17
	mv	s3, t2	! block 17
	mv	s0, t1	! block 17
	mv	s1, t0	! block 17
	beq zero, zero, 	loop.16872
beq_else.22054:
	la	t0, solver_dist.2485
	flw	f1, 0(t0)	! block 15
	la	tmp, l.15973
	flw	f0, 0(tmp)	! block 15
	fless	t0, f0, f1	! block 15
	bne	t0, zero, beq_else.22056
	jal	zero, beq_cont.22057
beq_else.22056:
	la	t0, tmin.2487
	flw	f0, 0(t0)	! block 19
	fless	t0, f1, f0	! block 19
	bne	t0, zero, beq_else.22058
	jal	zero, beq_cont.22059
beq_else.22058:
	la	tmp, l.16632
	flw	f0, 0(tmp)	! block 21
	fadd	f26, f0, f1	! block 21
	flw	f0, 0(s2)	! block 21
	fmul	f0, f0, f26	! block 21
	la	t0, startp_fast.2498
	flw	f1, 0(t0)	! block 21
	fadd	f23, f0, f1	! block 21
	flw	f0, 4(s2)	! block 21
	fmul	f0, f0, f26	! block 21
	la	t0, startp_fast.2498
	flw	f1, 4(t0)	! block 21
	fadd	f24, f0, f1	! block 21
	flw	f0, 8(s2)	! block 21
	fmul	f0, f0, f26	! block 21
	la	t0, startp_fast.2498
	flw	f1, 8(t0)	! block 21
	fadd	f25, f0, f1	! block 21
	li	s5, 0	! block 21
	mv	s2, s0	! block 21
	fmv	f22, f23	! block 21
	fmv	f21, f24	! block 21
	fmv	f20, f25	! block 21
loop.16911:
	slli	t0, s5, 2	! block 22
	add	t0, s2, t0	! block 22
	lw	t1, 0(t0)	! block 22
	li	t0, -1	! block 22
	bne	t1, t0, beq_else.22060
	li	t0, 1	! block 23
	jal	zero, beq_cont.22061
beq_else.22060:
	slli	t1, t1, 2	! block 24
	la	t0, objects.2478
	add	t0, t0, t1	! block 24
	lw	a0, 0(t0)	! block 24
	fmv	f8, f22	! block 24
	fmv	f9, f21	! block 24
	fmv	f10, f20	! block 24
	subi	sp, sp, 64	! block 24
	sw	ra, 0(sp)	! block 24
	jal	ra, is_outside.2796	! block 24
	lw	ra, 0(sp)	! block 24
	addi	sp, sp, 64	! block 24
	bne	a0, zero, beq_else.22062
	addi	t1, s5, 1	! block 25
	mv	t0, s2	! block 25
	mv	s5, t1	! block 25
	mv	s2, t0	! block 25
	beq zero, zero, 	loop.16911
	jal	zero, beq_cont.22063
beq_else.22062:
	li	t0, 0	! block 26
beq_cont.22063:
beq_cont.22061:
	bne	t0, zero, beq_else.22064
	jal	zero, beq_cont.22065
beq_else.22064:
	la	t0, tmin.2487
	fsw	f26, 0(t0)	! block 31
	la	t0, intersection_point.2488
	fsw	f23, 0(t0)	! block 31
	la	t0, intersection_point.2488
	fsw	f24, 4(t0)	! block 31
	la	t0, intersection_point.2488
	fsw	f25, 8(t0)	! block 31
	la	t0, intersected_object_id.2489
	sw	s4, 0(t0)	! block 31
	la	t0, intsec_rectside.2486
	sw	s6, 0(t0)	! block 31
beq_cont.22065:
beq_cont.22059:
beq_cont.22057:
	addi	t2, s3, 1	! block 34
	mv	t1, s0	! block 34
	mv	t0, s1	! block 34
	mv	s3, t2	! block 34
	mv	s0, t1	! block 34
	mv	s1, t0	! block 34
	beq zero, zero, 	loop.16872
trace_or_matrix_fast.2838:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	sw	s3, -16(sp)	! block 1
	sw	s4, -20(sp)	! block 1
	sw	s5, -24(sp)	! block 1
	sw	s6, -28(sp)	! block 1
	sw	s7, -32(sp)	! block 1
	mv	s3, a0	! block 1
	mv	s6, a1	! block 1
	mv	s1, a2	! block 1
loop.16950:
	slli	t0, s3, 2	! block 2
	add	t0, s6, t0	! block 2
	lw	s2, 0(t0)	! block 2
	li	s7, 0	! block 2
	lw	t4, 0(s2)	! block 2
	li	s0, -1	! block 2
	bne	t4, s0, beq_else.22066
	lw	s0, -4(sp)	! block 3
	lw	s1, -8(sp)	! block 3
	lw	s2, -12(sp)	! block 3
	lw	s3, -16(sp)	! block 3
	lw	s4, -20(sp)	! block 3
	lw	s5, -24(sp)	! block 3
	lw	s6, -28(sp)	! block 3
	lw	s7, -32(sp)	! block 3
	ret
beq_else.22066:
	li	t0, 99	! block 4
	bne	t4, t0, beq_else.22067
	li	s4, 1	! block 5
	mv	s5, s2	! block 5
	mv	s2, s1	! block 5
loop.16991:
	slli	t0, s4, 2	! block 7
	add	t0, s5, t0	! block 7
	lw	t0, 0(t0)	! block 7
	bne	t0, s0, beq_else.22069
	jal	zero, beq_cont.22070
beq_else.22069:
	slli	t1, t0, 2	! block 9
	la	t0, and_net.2483
	add	t0, t0, t1	! block 9
	lw	a1, 0(t0)	! block 9
	mv	a0, s7	! block 9
	mv	a2, s2	! block 9
	subi	sp, sp, 40	! block 9
	sw	ra, 0(sp)	! block 9
	jal	ra, solve_each_element_fast.2830	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 40	! block 9
	addi	t2, s4, 1	! block 9
	mv	t1, s5	! block 9
	mv	t0, s2	! block 9
	mv	s4, t2	! block 9
	mv	s5, t1	! block 9
	mv	s2, t0	! block 9
	beq zero, zero, 	loop.16991
beq_cont.22070:
	jal	zero, beq_cont.22068
beq_else.22067:
	slli	t1, t4, 2	! block 6
	la	t0, objects.2478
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
	bne	t3, t1, beq_else.22071
	lw	a1, 0(s1)	! block 12
	subi	sp, sp, 40	! block 12
	sw	ra, 0(sp)	! block 12
	jal	ra, solver_rect_fast.2722	! block 12
	lw	ra, 0(sp)	! block 12
	addi	sp, sp, 40	! block 12
	jal	zero, beq_cont.22072
beq_else.22071:
	bne	t3, t2, beq_else.22073
	flw	f0, 0(a2)	! block 14
	fisneg	t1, f0	! block 14
	bne	t1, zero, beq_else.22075
	li	a0, 0	! block 16
	jal	zero, beq_cont.22076
beq_else.22075:
	flw	f0, 0(a2)	! block 17
	flw	f1, 12(t0)	! block 17
	fmul	f0, f0, f1	! block 17
	la	t0, solver_dist.2485
	fsw	f0, 0(t0)	! block 17
	li	a0, 1	! block 17
beq_cont.22076:
	jal	zero, beq_cont.22074
beq_else.22073:
	mv	a1, a2	! block 15
	mv	a2, t0	! block 15
	subi	sp, sp, 40	! block 15
	sw	ra, 0(sp)	! block 15
	jal	ra, solver_second_fast2.2752	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 40	! block 15
beq_cont.22074:
beq_cont.22072:
	bne	a0, zero, beq_else.22077
	jal	zero, beq_cont.22078
beq_else.22077:
	la	t0, solver_dist.2485
	flw	f1, 0(t0)	! block 22
	la	t0, tmin.2487
	flw	f0, 0(t0)	! block 22
	fless	t0, f1, f0	! block 22
	li	s0, 0	! block 22
	bne	t0, zero, beq_else.22079
	jal	zero, beq_cont.22080
beq_else.22079:
	li	s4, 1	! block 24
	mv	s5, s1	! block 24
loop.16981:
	slli	t0, s4, 2	! block 25
	add	t0, s2, t0	! block 25
	lw	t1, 0(t0)	! block 25
	li	t0, -1	! block 25
	bne	t1, t0, beq_else.22081
	jal	zero, beq_cont.22082
beq_else.22081:
	slli	t1, t1, 2	! block 27
	la	t0, and_net.2483
	add	t0, t0, t1	! block 27
	lw	a1, 0(t0)	! block 27
	mv	a0, s0	! block 27
	mv	a2, s5	! block 27
	subi	sp, sp, 40	! block 27
	sw	ra, 0(sp)	! block 27
	jal	ra, solve_each_element_fast.2830	! block 27
	lw	ra, 0(sp)	! block 27
	addi	sp, sp, 40	! block 27
	addi	t2, s4, 1	! block 27
	mv	t1, s2	! block 27
	mv	t0, s5	! block 27
	mv	s4, t2	! block 27
	mv	s2, t1	! block 27
	mv	s5, t0	! block 27
	beq zero, zero, 	loop.16981
beq_cont.22082:
beq_cont.22080:
beq_cont.22078:
beq_cont.22068:
	addi	t2, s3, 1	! block 32
	mv	t1, s6	! block 32
	mv	t0, s1	! block 32
	mv	s3, t2	! block 32
	mv	s6, t1	! block 32
	mv	s1, t0	! block 32
	beq zero, zero, 	loop.16950
get_nvector_second.2848:
	la	t0, intersection_point.2488
	flw	f1, 0(t0)	! block 1
	lw	t0, 20(a0)	! block 1
	flw	f0, 0(t0)	! block 1
	fsub	f5, f1, f0	! block 1
	la	t0, intersection_point.2488
	flw	f1, 4(t0)	! block 1
	lw	t0, 20(a0)	! block 1
	flw	f0, 4(t0)	! block 1
	fsub	f3, f1, f0	! block 1
	la	t0, intersection_point.2488
	flw	f1, 8(t0)	! block 1
	lw	t0, 20(a0)	! block 1
	flw	f0, 8(t0)	! block 1
	fsub	f7, f1, f0	! block 1
	lw	t0, 16(a0)	! block 1
	flw	f0, 0(t0)	! block 1
	fmul	f6, f0, f5	! block 1
	lw	t0, 16(a0)	! block 1
	flw	f0, 4(t0)	! block 1
	fmul	f4, f0, f3	! block 1
	lw	t0, 16(a0)	! block 1
	flw	f0, 8(t0)	! block 1
	fmul	f2, f0, f7	! block 1
	lw	t0, 12(a0)	! block 1
	bne	t0, zero, beq_else.22083
	la	t0, nvector.2490
	fsw	f6, 0(t0)	! block 2
	la	t0, nvector.2490
	fsw	f4, 4(t0)	! block 2
	la	t0, nvector.2490
	fsw	f2, 8(t0)	! block 2
	jal	zero, beq_cont.22084
beq_else.22083:
	lw	t0, 36(a0)	! block 3
	flw	f0, 8(t0)	! block 3
	fmul	f1, f0, f3	! block 3
	lw	t0, 36(a0)	! block 3
	flw	f0, 4(t0)	! block 3
	fmul	f0, f0, f7	! block 3
	fadd	f0, f1, f0	! block 3
	fhalf	f0, f0	! block 3
	fadd	f0, f0, f6	! block 3
	la	t0, nvector.2490
	fsw	f0, 0(t0)	! block 3
	lw	t0, 36(a0)	! block 3
	flw	f0, 8(t0)	! block 3
	fmul	f1, f0, f5	! block 3
	lw	t0, 36(a0)	! block 3
	flw	f0, 0(t0)	! block 3
	fmul	f0, f0, f7	! block 3
	fadd	f0, f1, f0	! block 3
	fhalf	f0, f0	! block 3
	fadd	f0, f0, f4	! block 3
	la	t0, nvector.2490
	fsw	f0, 4(t0)	! block 3
	lw	t0, 36(a0)	! block 3
	flw	f0, 4(t0)	! block 3
	fmul	f1, f0, f5	! block 3
	lw	t0, 36(a0)	! block 3
	flw	f0, 0(t0)	! block 3
	fmul	f0, f0, f3	! block 3
	fadd	f0, f1, f0	! block 3
	fhalf	f0, f0	! block 3
	fadd	f0, f0, f2	! block 3
	la	t0, nvector.2490
	fsw	f0, 8(t0)	! block 3
beq_cont.22084:
	lw	t1, 24(a0)	! block 4
	la	t0, nvector.2490
	flw	f0, 0(t0)	! block 4
	fsqr	f1, f0	! block 4
	la	t0, nvector.2490
	flw	f0, 4(t0)	! block 4
	fsqr	f0, f0	! block 4
	fadd	f1, f1, f0	! block 4
	la	t0, nvector.2490
	flw	f0, 8(t0)	! block 4
	fsqr	f0, f0	! block 4
	fadd	f0, f1, f0	! block 4
	fsqrt	f0, f0	! block 4
	fiszero	t0, f0	! block 4
	bne	t0, zero, beq_else.22085
	bne	t1, zero, beq_else.22087
	la	tmp, l.15922
	flw	f1, 0(tmp)	! block 7
	finv	f0, f0	! block 7
	fmul	f1, f1, f0	! block 7
	jal	zero, beq_cont.22088
beq_else.22087:
	la	tmp, l.16243
	flw	f1, 0(tmp)	! block 8
	finv	f0, f0	! block 8
	fmul	f1, f1, f0	! block 8
beq_cont.22088:
	jal	zero, beq_cont.22086
beq_else.22085:
	la	tmp, l.15922
	flw	f1, 0(tmp)	! block 6
beq_cont.22086:
	la	t0, nvector.2490
	flw	f0, 0(t0)	! block 10
	fmul	f0, f0, f1	! block 10
	la	t0, nvector.2490
	fsw	f0, 0(t0)	! block 10
	la	t0, nvector.2490
	flw	f0, 4(t0)	! block 10
	fmul	f0, f0, f1	! block 10
	la	t0, nvector.2490
	fsw	f0, 4(t0)	! block 10
	la	t0, nvector.2490
	flw	f0, 8(t0)	! block 10
	fmul	f0, f0, f1	! block 10
	la	t0, nvector.2490
	fsw	f0, 8(t0)	! block 10
	ret
utexture.2853:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	mv	s0, a0	! block 1
	mv	s1, a1	! block 1
	lw	t1, 0(s0)	! block 1
	lw	t0, 32(s0)	! block 1
	flw	f0, 0(t0)	! block 1
	la	t0, texture_color.2491
	fsw	f0, 0(t0)	! block 1
	lw	t0, 32(s0)	! block 1
	flw	f0, 4(t0)	! block 1
	la	t0, texture_color.2491
	fsw	f0, 4(t0)	! block 1
	lw	t0, 32(s0)	! block 1
	flw	f0, 8(t0)	! block 1
	la	t0, texture_color.2491
	fsw	f0, 8(t0)	! block 1
	li	t0, 1	! block 1
	bne	t1, t0, beq_else.22089
	flw	f0, 0(s1)	! block 2
	lw	t0, 20(s0)	! block 2
	flw	f1, 0(t0)	! block 2
	fsub	f2, f0, f1	! block 2
	la	tmp, l.17160
	flw	f0, 0(tmp)	! block 2
	fmul	f0, f0, f2	! block 2
	floor	f0, f0	! block 2
	la	tmp, l.17161
	flw	f1, 0(tmp)	! block 2
	fmul	f0, f0, f1	! block 2
	fsub	f0, f2, f0	! block 2
	la	tmp, l.17110
	flw	f1, 0(tmp)	! block 2
	fless	t0, f0, f1	! block 2
	flw	f0, 8(s1)	! block 2
	lw	t1, 20(s0)	! block 2
	flw	f1, 8(t1)	! block 2
	fsub	f2, f0, f1	! block 2
	la	tmp, l.17160
	flw	f0, 0(tmp)	! block 2
	fmul	f0, f0, f2	! block 2
	floor	f0, f0	! block 2
	la	tmp, l.17161
	flw	f1, 0(tmp)	! block 2
	fmul	f0, f0, f1	! block 2
	fsub	f0, f2, f0	! block 2
	la	tmp, l.17110
	flw	f1, 0(tmp)	! block 2
	fless	t1, f0, f1	! block 2
	bne	t0, zero, beq_else.22090
	bne	t1, zero, beq_else.22092
	la	tmp, l.17100
	flw	f0, 0(tmp)	! block 6
	jal	zero, beq_cont.22093
beq_else.22092:
	la	tmp, l.15973
	flw	f0, 0(tmp)	! block 7
beq_cont.22093:
	jal	zero, beq_cont.22091
beq_else.22090:
	bne	t1, zero, beq_else.22094
	la	tmp, l.15973
	flw	f0, 0(tmp)	! block 9
	jal	zero, beq_cont.22095
beq_else.22094:
	la	tmp, l.17100
	flw	f0, 0(tmp)	! block 10
beq_cont.22095:
beq_cont.22091:
	la	t0, texture_color.2491
	lw	s0, -4(sp)	! block 12
	lw	s1, -8(sp)	! block 12
	fsw	f0, 4(t0)	! block 12
	ret
beq_else.22089:
	li	t0, 2	! block 3
	bne	t1, t0, beq_else.22096
	flw	f0, 4(s1)	! block 13
	la	tmp, l.17135
	flw	f1, 0(tmp)	! block 13
	fmul	f8, f0, f1	! block 13
loop.17136:
	la	tmp, l.15973
	flw	f0, 0(tmp)	! block 15
	fless	t0, f0, f8	! block 15
	bne	t0, zero, beq_else.22097
	la	tmp, l.15975
	flw	f0, 0(tmp)	! block 16
	fadd	f8, f0, f8	! block 16
	beq zero, zero, 	loop.17136
	jal	zero, beq_cont.22098
beq_else.22097:
	la	tmp, l.15975
	flw	f0, 0(tmp)	! block 17
	fless	t0, f0, f8	! block 17
	bne	t0, zero, beq_else.22099
	jal	zero, beq_cont.22100
beq_else.22099:
	fsub	f8, f8, f0	! block 19
	beq zero, zero, 	loop.17136
beq_cont.22100:
beq_cont.22098:
	la	tmp, pi.2507
	flw	f0, 0(tmp)	! block 22
	fless	t0, f8, f0	! block 22
	bne	t0, zero, beq_else.22101
	la	tmp, pi.2507
	flw	f0, 0(tmp)	! block 23
	fsub	f8, f8, f0	! block 23
	la	tmp, l.15921
	flw	f0, 0(tmp)	! block 23
	fless	t0, f8, f0	! block 23
	bne	t0, zero, beq_else.22103
	la	tmp, pi.2507
	flw	f0, 0(tmp)	! block 25
	fsub	f8, f0, f8	! block 25
	subi	sp, sp, 16	! block 25
	sw	ra, 0(sp)	! block 25
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 25
	lw	ra, 0(sp)	! block 25
	addi	sp, sp, 16	! block 25
	jal	zero, beq_cont.22104
beq_else.22103:
	subi	sp, sp, 16	! block 26
	sw	ra, 0(sp)	! block 26
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 26
	lw	ra, 0(sp)	! block 26
	addi	sp, sp, 16	! block 26
beq_cont.22104:
	fneg	f8, f8	! block 27
	jal	zero, beq_cont.22102
beq_else.22101:
	la	tmp, l.15921
	flw	f0, 0(tmp)	! block 24
	fless	t0, f8, f0	! block 24
	bne	t0, zero, beq_else.22105
	la	tmp, pi.2507
	flw	f0, 0(tmp)	! block 28
	fsub	f8, f0, f8	! block 28
	subi	sp, sp, 16	! block 28
	sw	ra, 0(sp)	! block 28
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 28
	lw	ra, 0(sp)	! block 28
	addi	sp, sp, 16	! block 28
	jal	zero, beq_cont.22106
beq_else.22105:
	subi	sp, sp, 16	! block 29
	sw	ra, 0(sp)	! block 29
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 29
	lw	ra, 0(sp)	! block 29
	addi	sp, sp, 16	! block 29
beq_cont.22106:
beq_cont.22102:
	fsqr	f2, f8	! block 31
	la	tmp, l.17100
	flw	f0, 0(tmp)	! block 31
	fmul	f0, f0, f2	! block 31
	la	t0, texture_color.2491
	fsw	f0, 0(t0)	! block 31
	la	tmp, l.17100
	flw	f0, 0(tmp)	! block 31
	la	tmp, l.15922
	flw	f1, 0(tmp)	! block 31
	fsub	f1, f1, f2	! block 31
	fmul	f0, f0, f1	! block 31
	la	t0, texture_color.2491
	lw	s0, -4(sp)	! block 31
	lw	s1, -8(sp)	! block 31
	fsw	f0, 4(t0)	! block 31
	ret
beq_else.22096:
	li	t0, 3	! block 14
	bne	t1, t0, beq_else.22107
	flw	f0, 0(s1)	! block 32
	lw	t0, 20(s0)	! block 32
	flw	f1, 0(t0)	! block 32
	fsub	f2, f0, f1	! block 32
	flw	f0, 8(s1)	! block 32
	lw	t0, 20(s0)	! block 32
	flw	f1, 8(t0)	! block 32
	fsub	f1, f0, f1	! block 32
	fsqr	f0, f2	! block 32
	fsqr	f1, f1	! block 32
	fadd	f0, f0, f1	! block 32
	fsqrt	f1, f0	! block 32
	la	tmp, l.17110
	flw	f0, 0(tmp)	! block 32
	finv	f0, f0	! block 32
	fmul	f1, f1, f0	! block 32
	floor	f0, f1	! block 32
	fsub	f0, f1, f0	! block 32
	la	tmp, l.17088
	flw	f1, 0(tmp)	! block 32
	fmul	f8, f0, f1	! block 32
loop.17112:
	la	tmp, l.15973
	flw	f0, 0(tmp)	! block 34
	fless	t0, f0, f8	! block 34
	bne	t0, zero, beq_else.22108
	la	tmp, l.15975
	flw	f0, 0(tmp)	! block 35
	fadd	f8, f0, f8	! block 35
	beq zero, zero, 	loop.17112
	jal	zero, beq_cont.22109
beq_else.22108:
	la	tmp, l.15975
	flw	f0, 0(tmp)	! block 36
	fless	t0, f0, f8	! block 36
	bne	t0, zero, beq_else.22110
	jal	zero, beq_cont.22111
beq_else.22110:
	fsub	f8, f8, f0	! block 38
	beq zero, zero, 	loop.17112
beq_cont.22111:
beq_cont.22109:
	la	tmp, pi.2507
	flw	f0, 0(tmp)	! block 41
	fless	t0, f8, f0	! block 41
	bne	t0, zero, beq_else.22112
	la	tmp, pi.2507
	flw	f0, 0(tmp)	! block 42
	fsub	f8, f8, f0	! block 42
	la	tmp, l.15921
	flw	f0, 0(tmp)	! block 42
	fless	t0, f8, f0	! block 42
	bne	t0, zero, beq_else.22114
	la	tmp, pi.2507
	flw	f0, 0(tmp)	! block 44
	fsub	f8, f0, f8	! block 44
	subi	sp, sp, 16	! block 44
	sw	ra, 0(sp)	! block 44
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 44
	lw	ra, 0(sp)	! block 44
	addi	sp, sp, 16	! block 44
	fneg	f8, f8	! block 44
	jal	zero, beq_cont.22115
beq_else.22114:
	subi	sp, sp, 16	! block 45
	sw	ra, 0(sp)	! block 45
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 45
	lw	ra, 0(sp)	! block 45
	addi	sp, sp, 16	! block 45
beq_cont.22115:
	fneg	f8, f8	! block 46
	jal	zero, beq_cont.22113
beq_else.22112:
	la	tmp, l.15921
	flw	f0, 0(tmp)	! block 43
	fless	t0, f8, f0	! block 43
	bne	t0, zero, beq_else.22116
	la	tmp, pi.2507
	flw	f0, 0(tmp)	! block 47
	fsub	f8, f0, f8	! block 47
	subi	sp, sp, 16	! block 47
	sw	ra, 0(sp)	! block 47
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 47
	lw	ra, 0(sp)	! block 47
	addi	sp, sp, 16	! block 47
	fneg	f8, f8	! block 47
	jal	zero, beq_cont.22117
beq_else.22116:
	subi	sp, sp, 16	! block 48
	sw	ra, 0(sp)	! block 48
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 48
	lw	ra, 0(sp)	! block 48
	addi	sp, sp, 16	! block 48
beq_cont.22117:
beq_cont.22113:
	fsqr	f1, f8	! block 50
	la	tmp, l.17100
	flw	f0, 0(tmp)	! block 50
	fmul	f0, f0, f1	! block 50
	la	t0, texture_color.2491
	fsw	f0, 4(t0)	! block 50
	la	tmp, l.15922
	flw	f0, 0(tmp)	! block 50
	fsub	f0, f0, f1	! block 50
	la	tmp, l.17100
	flw	f1, 0(tmp)	! block 50
	fmul	f0, f0, f1	! block 50
	la	t0, texture_color.2491
	lw	s0, -4(sp)	! block 50
	lw	s1, -8(sp)	! block 50
	fsw	f0, 8(t0)	! block 50
	ret
beq_else.22107:
	li	t0, 4	! block 33
	bne	t1, t0, beq_else.22118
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
	fsw	f0, -12(sp)	! block 51
	fabs	f0, f2	! block 51
	la	tmp, l.17081
	flw	f1, 0(tmp)	! block 51
	fless	t0, f0, f1	! block 51
	bne	t0, zero, beq_else.22119
	finv	f0, f2	! block 53
	fmul	f0, f3, f0	! block 53
	fabs	f8, f0	! block 53
	la	tmp, l.15973
	flw	f0, 0(tmp)	! block 53
	fless	t0, f0, f8	! block 53
	bne	t0, zero, beq_else.22121
	fneg	f8, f8	! block 55
	subi	sp, sp, 16	! block 55
	sw	ra, 0(sp)	! block 55
	jal	ra, atan_reduce.2532	! block 55
	lw	ra, 0(sp)	! block 55
	addi	sp, sp, 16	! block 55
	fneg	f8, f8	! block 55
	jal	zero, beq_cont.22122
beq_else.22121:
	subi	sp, sp, 16	! block 56
	sw	ra, 0(sp)	! block 56
	jal	ra, atan_reduce.2532	! block 56
	lw	ra, 0(sp)	! block 56
	addi	sp, sp, 16	! block 56
beq_cont.22122:
	la	tmp, l.17087
	flw	f0, 0(tmp)	! block 57
	fmul	f0, f8, f0	! block 57
	la	tmp, l.17088
	flw	f1, 0(tmp)	! block 57
	finv	f1, f1	! block 57
	fmul	f1, f0, f1	! block 57
	jal	zero, beq_cont.22120
beq_else.22119:
	la	tmp, l.17082
	flw	f1, 0(tmp)	! block 54
beq_cont.22120:
	floor	f0, f1	! block 58
	fsub	f0, f1, f0	! block 58
	fsw	f0, -16(sp)	! block 58
	flw	f0, 4(s1)	! block 58
	lw	t0, 20(s0)	! block 58
	flw	f1, 4(t0)	! block 58
	fsub	f0, f0, f1	! block 58
	lw	t0, 16(s0)	! block 58
	flw	f1, 4(t0)	! block 58
	fsqrt	f1, f1	! block 58
	fmul	f2, f0, f1	! block 58
	flw	f0, -12(sp)	! block 58
	fabs	f0, f0	! block 58
	la	tmp, l.17081
	flw	f1, 0(tmp)	! block 58
	fless	t0, f0, f1	! block 58
	bne	t0, zero, beq_else.22123
	flw	f0, -12(sp)	! block 59
	finv	f0, f0	! block 59
	fmul	f0, f2, f0	! block 59
	fabs	f8, f0	! block 59
	la	tmp, l.15973
	flw	f0, 0(tmp)	! block 59
	fless	t0, f0, f8	! block 59
	bne	t0, zero, beq_else.22125
	fneg	f8, f8	! block 61
	subi	sp, sp, 24	! block 61
	sw	ra, 0(sp)	! block 61
	jal	ra, atan_reduce.2532	! block 61
	lw	ra, 0(sp)	! block 61
	addi	sp, sp, 24	! block 61
	fneg	f8, f8	! block 61
	jal	zero, beq_cont.22126
beq_else.22125:
	subi	sp, sp, 24	! block 62
	sw	ra, 0(sp)	! block 62
	jal	ra, atan_reduce.2532	! block 62
	lw	ra, 0(sp)	! block 62
	addi	sp, sp, 24	! block 62
beq_cont.22126:
	la	tmp, l.17087
	flw	f0, 0(tmp)	! block 63
	fmul	f0, f8, f0	! block 63
	la	tmp, l.17088
	flw	f1, 0(tmp)	! block 63
	finv	f1, f1	! block 63
	fmul	f1, f0, f1	! block 63
	jal	zero, beq_cont.22124
beq_else.22123:
	la	tmp, l.17082
	flw	f1, 0(tmp)	! block 60
beq_cont.22124:
	floor	f0, f1	! block 64
	fsub	f3, f1, f0	! block 64
	la	tmp, l.17098
	flw	f0, 0(tmp)	! block 64
	la	tmp, l.17099
	flw	f1, 0(tmp)	! block 64
	flw	f2, -16(sp)	! block 64
	fsub	f1, f1, f2	! block 64
	fsqr	f1, f1	! block 64
	fsub	f0, f0, f1	! block 64
	la	tmp, l.17099
	flw	f1, 0(tmp)	! block 64
	fsub	f1, f1, f3	! block 64
	fsqr	f1, f1	! block 64
	fsub	f0, f0, f1	! block 64
	fisneg	t0, f0	! block 64
	bne	t0, zero, beq_else.22127
	jal	zero, beq_cont.22128
beq_else.22127:
	la	tmp, l.15973
	flw	f0, 0(tmp)	! block 66
beq_cont.22128:
	la	tmp, l.17100
	flw	f1, 0(tmp)	! block 67
	fmul	f0, f1, f0	! block 67
	la	tmp, l.17101
	flw	f1, 0(tmp)	! block 67
	finv	f1, f1	! block 67
	fmul	f0, f0, f1	! block 67
	la	t0, texture_color.2491
	lw	s0, -4(sp)	! block 67
	lw	s1, -8(sp)	! block 67
	fsw	f0, 8(t0)	! block 67
	ret
beq_else.22118:
	lw	s0, -4(sp)	! block 52
	lw	s1, -8(sp)	! block 52
	ret
add_light.2856:
	fispos	t0, f8	! block 1
	bne	t0, zero, beq_else.22129
	jal	zero, beq_cont.22130
beq_else.22129:
	la	t0, rgb.2493
	flw	f1, 0(t0)	! block 3
	la	t0, texture_color.2491
	flw	f0, 0(t0)	! block 3
	fmul	f0, f0, f8	! block 3
	fadd	f0, f1, f0	! block 3
	la	t0, rgb.2493
	fsw	f0, 0(t0)	! block 3
	la	t0, rgb.2493
	flw	f1, 4(t0)	! block 3
	la	t0, texture_color.2491
	flw	f0, 4(t0)	! block 3
	fmul	f0, f0, f8	! block 3
	fadd	f0, f1, f0	! block 3
	la	t0, rgb.2493
	fsw	f0, 4(t0)	! block 3
	la	t0, rgb.2493
	flw	f1, 8(t0)	! block 3
	la	t0, texture_color.2491
	flw	f0, 8(t0)	! block 3
	fmul	f0, f0, f8	! block 3
	fadd	f0, f1, f0	! block 3
	la	t0, rgb.2493
	fsw	f0, 8(t0)	! block 3
beq_cont.22130:
	fispos	t0, f9	! block 4
	bne	t0, zero, beq_else.22131
	ret
beq_else.22131:
	fsqr	f0, f9	! block 6
	fsqr	f0, f0	! block 6
	fmul	f1, f0, f10	! block 6
	la	t0, rgb.2493
	flw	f0, 0(t0)	! block 6
	fadd	f0, f0, f1	! block 6
	la	t0, rgb.2493
	fsw	f0, 0(t0)	! block 6
	la	t0, rgb.2493
	flw	f0, 4(t0)	! block 6
	fadd	f0, f0, f1	! block 6
	la	t0, rgb.2493
	fsw	f0, 4(t0)	! block 6
	la	t0, rgb.2493
	flw	f0, 8(t0)	! block 6
	fadd	f0, f0, f1	! block 6
	la	t0, rgb.2493
	fsw	f0, 8(t0)	! block 6
	ret
trace_ray.2865:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	sw	s3, -16(sp)	! block 1
	mv	s1, a0	! block 1
	fsw	f8, -20(sp)	! block 1
	mv	s0, a1	! block 1
	sw	a2, -24(sp)	! block 1
	fsw	f9, -28(sp)	! block 1
loop.17203:
	li	t0, 4	! block 2
	blt	t0, s1, bge_else.22132
	lw	t0, -24(sp)	! block 3
	lw	t0, 8(t0)	! block 3
	sw	t0, -32(sp)	! block 3
	la	tmp, l.17204
	flw	f0, 0(tmp)	! block 3
	la	t0, tmin.2487
	fsw	f0, 0(t0)	! block 3
	la	t0, or_net.2484
	lw	a1, 0(t0)	! block 3
	mv	a0, zero	! block 3
	mv	a2, s0	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, trace_or_matrix.2824	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
	la	t0, tmin.2487
	flw	f1, 0(t0)	! block 3
	la	tmp, l.16699
	flw	f0, 0(tmp)	! block 3
	fless	t0, f0, f1	! block 3
	bne	t0, zero, beq_else.22133
	li	t0, 0	! block 5
	jal	zero, beq_cont.22134
beq_else.22133:
	la	tmp, l.17215
	flw	f0, 0(tmp)	! block 6
	fless	t0, f1, f0	! block 6
beq_cont.22134:
	bne	t0, zero, beq_else.22135
	li	t1, -1	! block 8
	slli	t2, s1, 2	! block 8
	lw	t0, -32(sp)	! block 8
	add	t0, t0, t2	! block 8
	sw	t1, 0(t0)	! block 8
	bne	s1, zero, beq_else.22136
	lw	s0, -4(sp)	! block 10
	lw	s1, -8(sp)	! block 10
	lw	s2, -12(sp)	! block 10
	lw	s3, -16(sp)	! block 10
	ret
beq_else.22136:
	flw	f0, 0(s0)	! block 11
	la	t0, light.2481
	flw	f1, 0(t0)	! block 11
	fmul	f0, f0, f1	! block 11
	flw	f1, 4(s0)	! block 11
	la	t0, light.2481
	flw	f2, 4(t0)	! block 11
	fmul	f1, f1, f2	! block 11
	fadd	f0, f0, f1	! block 11
	flw	f1, 8(s0)	! block 11
	la	t0, light.2481
	flw	f2, 8(t0)	! block 11
	fmul	f1, f1, f2	! block 11
	fadd	f0, f0, f1	! block 11
	fneg	f1, f0	! block 11
	fispos	t0, f1	! block 11
	bne	t0, zero, beq_else.22137
	lw	s0, -4(sp)	! block 12
	lw	s1, -8(sp)	! block 12
	lw	s2, -12(sp)	! block 12
	lw	s3, -16(sp)	! block 12
	ret
beq_else.22137:
	fsqr	f0, f1	! block 13
	fmul	f1, f0, f1	! block 13
	flw	f0, -20(sp)	! block 13
	fmul	f0, f1, f0	! block 13
	la	t0, beam.2482
	flw	f1, 0(t0)	! block 13
	fmul	f1, f0, f1	! block 13
	la	t0, rgb.2493
	flw	f0, 0(t0)	! block 13
	fadd	f0, f0, f1	! block 13
	la	t0, rgb.2493
	fsw	f0, 0(t0)	! block 13
	la	t0, rgb.2493
	flw	f0, 4(t0)	! block 13
	fadd	f0, f0, f1	! block 13
	la	t0, rgb.2493
	fsw	f0, 4(t0)	! block 13
	la	t0, rgb.2493
	flw	f0, 8(t0)	! block 13
	fadd	f0, f0, f1	! block 13
	la	t0, rgb.2493
	lw	s0, -4(sp)	! block 13
	lw	s1, -8(sp)	! block 13
	lw	s2, -12(sp)	! block 13
	lw	s3, -16(sp)	! block 13
	fsw	f0, 8(t0)	! block 13
	ret
beq_else.22135:
	la	t0, intersected_object_id.2489
	lw	s2, 0(t0)	! block 9
	slli	t1, s2, 2	! block 9
	la	t0, objects.2478
	add	t0, t0, t1	! block 9
	lw	t0, 0(t0)	! block 9
	sw	t0, -36(sp)	! block 9
	lw	t0, -36(sp)	! block 9
	lw	t0, 8(t0)	! block 9
	sw	t0, -40(sp)	! block 9
	lw	t0, -36(sp)	! block 9
	lw	t0, 28(t0)	! block 9
	flw	f1, 0(t0)	! block 9
	flw	f0, -20(sp)	! block 9
	fmul	f0, f1, f0	! block 9
	fsw	f0, -44(sp)	! block 9
	lw	t0, -36(sp)	! block 9
	lw	t1, 4(t0)	! block 9
	li	t0, 1	! block 9
	bne	t1, t0, beq_else.22138
	la	t0, intsec_rectside.2486
	lw	t1, 0(t0)	! block 14
	la	tmp, l.15973
	flw	f0, 0(tmp)	! block 14
	la	t0, nvector.2490
	fsw	f0, 0(t0)	! block 14
	la	t0, nvector.2490
	fsw	f0, 4(t0)	! block 14
	la	t0, nvector.2490
	fsw	f0, 8(t0)	! block 14
	subi	t1, t1, 1	! block 14
	slli	t0, t1, 2	! block 14
	add	t0, s0, t0	! block 14
	flw	f0, 0(t0)	! block 14
	fiszero	t0, f0	! block 14
	bne	t0, zero, beq_else.22140
	fispos	t0, f0	! block 16
	bne	t0, zero, beq_else.22142
	la	tmp, l.16243
	flw	f0, 0(tmp)	! block 18
	jal	zero, beq_cont.22143
beq_else.22142:
	la	tmp, l.15922
	flw	f0, 0(tmp)	! block 19
beq_cont.22143:
	jal	zero, beq_cont.22141
beq_else.22140:
	la	tmp, l.15973
	flw	f0, 0(tmp)	! block 17
beq_cont.22141:
	fneg	f0, f0	! block 21
	slli	t1, t1, 2	! block 21
	la	t0, nvector.2490
	add	t0, t0, t1	! block 21
	fsw	f0, 0(t0)	! block 21
	jal	zero, beq_cont.22139
beq_else.22138:
	li	t0, 2	! block 15
	bne	t1, t0, beq_else.22144
	lw	t0, -36(sp)	! block 22
	lw	t0, 16(t0)	! block 22
	flw	f0, 0(t0)	! block 22
	fneg	f0, f0	! block 22
	la	t0, nvector.2490
	fsw	f0, 0(t0)	! block 22
	lw	t0, -36(sp)	! block 22
	lw	t0, 16(t0)	! block 22
	flw	f0, 4(t0)	! block 22
	fneg	f0, f0	! block 22
	la	t0, nvector.2490
	fsw	f0, 4(t0)	! block 22
	lw	t0, -36(sp)	! block 22
	lw	t0, 16(t0)	! block 22
	flw	f0, 8(t0)	! block 22
	fneg	f0, f0	! block 22
	la	t0, nvector.2490
	fsw	f0, 8(t0)	! block 22
	jal	zero, beq_cont.22145
beq_else.22144:
	lw	a0, -36(sp)	! block 23
	subi	sp, sp, 48	! block 23
	sw	ra, 0(sp)	! block 23
	jal	ra, get_nvector_second.2848	! block 23
	lw	ra, 0(sp)	! block 23
	addi	sp, sp, 48	! block 23
beq_cont.22145:
beq_cont.22139:
	la	t0, intersection_point.2488
	flw	f0, 0(t0)	! block 25
	la	t0, startp.2497
	fsw	f0, 0(t0)	! block 25
	la	t0, intersection_point.2488
	flw	f0, 4(t0)	! block 25
	la	t0, startp.2497
	fsw	f0, 4(t0)	! block 25
	la	t0, intersection_point.2488
	flw	f0, 8(t0)	! block 25
	la	t0, startp.2497
	fsw	f0, 8(t0)	! block 25
	la	a1, intersection_point.2488
	lw	a0, -36(sp)	! block 25
	subi	sp, sp, 48	! block 25
	sw	ra, 0(sp)	! block 25
	jal	ra, utexture.2853	! block 25
	lw	ra, 0(sp)	! block 25
	addi	sp, sp, 48	! block 25
	slli	t0, s2, 2	! block 25
	la	t1, intsec_rectside.2486
	lw	t1, 0(t1)	! block 25
	add	t1, t0, t1	! block 25
	slli	t2, s1, 2	! block 25
	lw	t0, -32(sp)	! block 25
	add	t0, t0, t2	! block 25
	sw	t1, 0(t0)	! block 25
	lw	t0, -24(sp)	! block 25
	lw	t0, 4(t0)	! block 25
	slli	t1, s1, 2	! block 25
	add	t0, t0, t1	! block 25
	lw	t0, 0(t0)	! block 25
	la	t1, intersection_point.2488
	flw	f0, 0(t1)	! block 25
	fsw	f0, 0(t0)	! block 25
	la	t1, intersection_point.2488
	flw	f0, 4(t1)	! block 25
	fsw	f0, 4(t0)	! block 25
	la	t1, intersection_point.2488
	flw	f0, 8(t1)	! block 25
	fsw	f0, 8(t0)	! block 25
	lw	t0, -24(sp)	! block 25
	lw	t2, 12(t0)	! block 25
	lw	t0, -36(sp)	! block 25
	lw	t0, 28(t0)	! block 25
	flw	f0, 0(t0)	! block 25
	la	tmp, l.17099
	flw	f1, 0(tmp)	! block 25
	fless	t0, f0, f1	! block 25
	li	t1, 0	! block 25
	bne	t0, zero, beq_else.22146
	li	t0, 1	! block 26
	slli	t1, s1, 2	! block 26
	add	t1, t2, t1	! block 26
	sw	t0, 0(t1)	! block 26
	lw	t0, -24(sp)	! block 26
	lw	t2, 16(t0)	! block 26
	slli	t0, s1, 2	! block 26
	add	t0, t2, t0	! block 26
	lw	t0, 0(t0)	! block 26
	la	t1, texture_color.2491
	flw	f0, 0(t1)	! block 26
	fsw	f0, 0(t0)	! block 26
	la	t1, texture_color.2491
	flw	f0, 4(t1)	! block 26
	fsw	f0, 4(t0)	! block 26
	la	t1, texture_color.2491
	flw	f0, 8(t1)	! block 26
	fsw	f0, 8(t0)	! block 26
	slli	t0, s1, 2	! block 26
	add	t0, t2, t0	! block 26
	lw	t0, 0(t0)	! block 26
	la	tmp, l.17294
	flw	f1, 0(tmp)	! block 26
	flw	f0, -44(sp)	! block 26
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
	lw	t0, -24(sp)	! block 26
	lw	t0, 28(t0)	! block 26
	slli	t1, s1, 2	! block 26
	add	t0, t0, t1	! block 26
	lw	t0, 0(t0)	! block 26
	la	t1, nvector.2490
	flw	f0, 0(t1)	! block 26
	fsw	f0, 0(t0)	! block 26
	la	t1, nvector.2490
	flw	f0, 4(t1)	! block 26
	fsw	f0, 4(t0)	! block 26
	la	t1, nvector.2490
	flw	f0, 8(t1)	! block 26
	fsw	f0, 8(t0)	! block 26
	jal	zero, beq_cont.22147
beq_else.22146:
	slli	t0, s1, 2	! block 27
	add	t0, t2, t0	! block 27
	sw	t1, 0(t0)	! block 27
beq_cont.22147:
	la	tmp, l.17311
	flw	f5, 0(tmp)	! block 28
	flw	f1, 0(s0)	! block 28
	la	t0, nvector.2490
	flw	f0, 0(t0)	! block 28
	fmul	f2, f1, f0	! block 28
	flw	f3, 4(s0)	! block 28
	la	t0, nvector.2490
	flw	f4, 4(t0)	! block 28
	fmul	f3, f3, f4	! block 28
	fadd	f2, f2, f3	! block 28
	flw	f3, 8(s0)	! block 28
	la	t0, nvector.2490
	flw	f4, 8(t0)	! block 28
	fmul	f3, f3, f4	! block 28
	fadd	f2, f2, f3	! block 28
	fmul	f2, f5, f2	! block 28
	fmul	f0, f0, f2	! block 28
	fadd	f0, f0, f1	! block 28
	fsw	f0, 0(s0)	! block 28
	flw	f0, 4(s0)	! block 28
	la	t0, nvector.2490
	flw	f1, 4(t0)	! block 28
	fmul	f1, f1, f2	! block 28
	fadd	f0, f0, f1	! block 28
	fsw	f0, 4(s0)	! block 28
	flw	f0, 8(s0)	! block 28
	la	t0, nvector.2490
	flw	f1, 8(t0)	! block 28
	fmul	f1, f1, f2	! block 28
	fadd	f0, f0, f1	! block 28
	fsw	f0, 8(s0)	! block 28
	lw	t0, -36(sp)	! block 28
	lw	t0, 28(t0)	! block 28
	flw	f1, 4(t0)	! block 28
	flw	f0, -20(sp)	! block 28
	fmul	f0, f1, f0	! block 28
	fsw	f0, -48(sp)	! block 28
	la	t0, or_net.2484
	lw	t0, 0(t0)	! block 28
	li	s2, 0	! block 28
	mv	s3, t0	! block 28
loop.17333:
	slli	t0, s2, 2	! block 29
	add	t0, s3, t0	! block 29
	lw	t0, 0(t0)	! block 29
	sw	t0, -52(sp)	! block 29
	lw	t0, -52(sp)	! block 29
	lw	a0, 0(t0)	! block 29
	li	t0, -1	! block 29
	bne	a0, t0, beq_else.22148
	li	t0, 0	! block 30
	jal	zero, beq_cont.22149
beq_else.22148:
	li	t0, 99	! block 31
	bne	a0, t0, beq_else.22150
	li	t0, 1	! block 32
	jal	zero, beq_cont.22151
beq_else.22150:
	la	a1, light_dirvec.2504
	la	a2, intersection_point.2488
	subi	sp, sp, 56	! block 33
	sw	ra, 0(sp)	! block 33
	jal	ra, solver_fast.2741	! block 33
	lw	ra, 0(sp)	! block 33
	addi	sp, sp, 56	! block 33
	bne	a0, zero, beq_else.22152
	li	t0, 0	! block 34
	jal	zero, beq_cont.22153
beq_else.22152:
	la	t0, solver_dist.2485
	flw	f0, 0(t0)	! block 35
	la	tmp, l.16699
	flw	f1, 0(tmp)	! block 35
	fless	t0, f0, f1	! block 35
	li	t1, 0	! block 35
	sw	t1, -56(sp)	! block 35
	bne	t0, zero, beq_else.22154
	li	t0, 0	! block 36
	jal	zero, beq_cont.22155
beq_else.22154:
	li	t0, 1	! block 37
	sw	t0, -60(sp)	! block 37
	lw	t0, -52(sp)	! block 37
	sw	t0, -64(sp)	! block 37
loop.17343:
	lw	t0, -60(sp)	! block 38
	slli	t1, t0, 2	! block 38
	lw	t0, -64(sp)	! block 38
	add	t0, t0, t1	! block 38
	lw	t1, 0(t0)	! block 38
	li	t0, -1	! block 38
	bne	t1, t0, beq_else.22156
	li	t0, 0	! block 39
	jal	zero, beq_cont.22157
beq_else.22156:
	slli	t1, t1, 2	! block 40
	la	t0, and_net.2483
	add	t0, t0, t1	! block 40
	lw	a1, 0(t0)	! block 40
	lw	a0, -56(sp)	! block 40
	subi	sp, sp, 72	! block 40
	sw	ra, 0(sp)	! block 40
	jal	ra, shadow_check_and_group.2807	! block 40
	lw	ra, 0(sp)	! block 40
	addi	sp, sp, 72	! block 40
	bne	a0, zero, beq_else.22158
	lw	t0, -60(sp)	! block 41
	addi	t0, t0, 1	! block 41
	lw	t1, -64(sp)	! block 41
	sw	t0, -60(sp)	! block 41
	sw	t1, -64(sp)	! block 41
	beq zero, zero, 	loop.17343
	jal	zero, beq_cont.22159
beq_else.22158:
	li	t0, 1	! block 42
beq_cont.22159:
beq_cont.22157:
	bne	t0, zero, beq_else.22160
	li	t0, 0	! block 46
	jal	zero, beq_cont.22161
beq_else.22160:
	li	t0, 1	! block 47
beq_cont.22161:
beq_cont.22155:
beq_cont.22153:
beq_cont.22151:
	li	t1, 0	! block 51
	sw	t1, -68(sp)	! block 51
	bne	t0, zero, beq_else.22162
	addi	t1, s2, 1	! block 52
	mv	t0, s3	! block 52
	mv	s2, t1	! block 52
	mv	s3, t0	! block 52
	beq zero, zero, 	loop.17333
	jal	zero, beq_cont.22163
beq_else.22162:
	li	t0, 1	! block 53
	sw	t0, -72(sp)	! block 53
	lw	t0, -52(sp)	! block 53
	sw	t0, -76(sp)	! block 53
loop.17351:
	lw	t0, -72(sp)	! block 54
	slli	t1, t0, 2	! block 54
	lw	t0, -76(sp)	! block 54
	add	t0, t0, t1	! block 54
	lw	t1, 0(t0)	! block 54
	li	t0, -1	! block 54
	bne	t1, t0, beq_else.22164
	li	t0, 0	! block 55
	jal	zero, beq_cont.22165
beq_else.22164:
	slli	t1, t1, 2	! block 56
	la	t0, and_net.2483
	add	t0, t0, t1	! block 56
	lw	a1, 0(t0)	! block 56
	lw	a0, -68(sp)	! block 56
	subi	sp, sp, 80	! block 56
	sw	ra, 0(sp)	! block 56
	jal	ra, shadow_check_and_group.2807	! block 56
	lw	ra, 0(sp)	! block 56
	addi	sp, sp, 80	! block 56
	bne	a0, zero, beq_else.22166
	lw	t0, -72(sp)	! block 57
	addi	t0, t0, 1	! block 57
	lw	t1, -76(sp)	! block 57
	sw	t0, -72(sp)	! block 57
	sw	t1, -76(sp)	! block 57
	beq zero, zero, 	loop.17351
	jal	zero, beq_cont.22167
beq_else.22166:
	li	t0, 1	! block 58
beq_cont.22167:
beq_cont.22165:
	bne	t0, zero, beq_else.22168
	addi	t1, s2, 1	! block 62
	mv	t0, s3	! block 62
	mv	s2, t1	! block 62
	mv	s3, t0	! block 62
	beq zero, zero, 	loop.17333
	jal	zero, beq_cont.22169
beq_else.22168:
	li	t0, 1	! block 63
beq_cont.22169:
beq_cont.22163:
beq_cont.22149:
	bne	t0, zero, beq_else.22170
	la	t0, nvector.2490
	flw	f0, 0(t0)	! block 68
	la	t0, light.2481
	flw	f1, 0(t0)	! block 68
	fmul	f0, f0, f1	! block 68
	la	t0, nvector.2490
	flw	f1, 4(t0)	! block 68
	la	t0, light.2481
	flw	f2, 4(t0)	! block 68
	fmul	f1, f1, f2	! block 68
	fadd	f0, f0, f1	! block 68
	la	t0, nvector.2490
	flw	f1, 8(t0)	! block 68
	la	t0, light.2481
	flw	f2, 8(t0)	! block 68
	fmul	f1, f1, f2	! block 68
	fadd	f0, f0, f1	! block 68
	fneg	f1, f0	! block 68
	flw	f0, -44(sp)	! block 68
	fmul	f3, f1, f0	! block 68
	flw	f0, 0(s0)	! block 68
	la	t0, light.2481
	flw	f1, 0(t0)	! block 68
	fmul	f0, f0, f1	! block 68
	flw	f1, 4(s0)	! block 68
	la	t0, light.2481
	flw	f2, 4(t0)	! block 68
	fmul	f1, f1, f2	! block 68
	fadd	f0, f0, f1	! block 68
	flw	f1, 8(s0)	! block 68
	la	t0, light.2481
	flw	f2, 8(t0)	! block 68
	fmul	f1, f1, f2	! block 68
	fadd	f0, f0, f1	! block 68
	fneg	f2, f0	! block 68
	fispos	t0, f3	! block 68
	bne	t0, zero, beq_else.22172
	jal	zero, beq_cont.22173
beq_else.22172:
	la	t0, rgb.2493
	flw	f0, 0(t0)	! block 71
	la	t0, texture_color.2491
	flw	f1, 0(t0)	! block 71
	fmul	f1, f1, f3	! block 71
	fadd	f0, f0, f1	! block 71
	la	t0, rgb.2493
	fsw	f0, 0(t0)	! block 71
	la	t0, rgb.2493
	flw	f0, 4(t0)	! block 71
	la	t0, texture_color.2491
	flw	f1, 4(t0)	! block 71
	fmul	f1, f1, f3	! block 71
	fadd	f0, f0, f1	! block 71
	la	t0, rgb.2493
	fsw	f0, 4(t0)	! block 71
	la	t0, rgb.2493
	flw	f0, 8(t0)	! block 71
	la	t0, texture_color.2491
	flw	f1, 8(t0)	! block 71
	fmul	f1, f1, f3	! block 71
	fadd	f0, f0, f1	! block 71
	la	t0, rgb.2493
	fsw	f0, 8(t0)	! block 71
beq_cont.22173:
	fispos	t0, f2	! block 72
	bne	t0, zero, beq_else.22174
	jal	zero, beq_cont.22175
beq_else.22174:
	fsqr	f0, f2	! block 74
	fsqr	f1, f0	! block 74
	flw	f0, -48(sp)	! block 74
	fmul	f1, f1, f0	! block 74
	la	t0, rgb.2493
	flw	f0, 0(t0)	! block 74
	fadd	f0, f0, f1	! block 74
	la	t0, rgb.2493
	fsw	f0, 0(t0)	! block 74
	la	t0, rgb.2493
	flw	f0, 4(t0)	! block 74
	fadd	f0, f0, f1	! block 74
	la	t0, rgb.2493
	fsw	f0, 4(t0)	! block 74
	la	t0, rgb.2493
	flw	f0, 8(t0)	! block 74
	fadd	f0, f0, f1	! block 74
	la	t0, rgb.2493
	fsw	f0, 8(t0)	! block 74
beq_cont.22175:
	jal	zero, beq_cont.22171
beq_else.22170:
beq_cont.22171:
	la	t0, intersection_point.2488
	flw	f0, 0(t0)	! block 76
	la	t0, startp_fast.2498
	fsw	f0, 0(t0)	! block 76
	la	t0, intersection_point.2488
	flw	f0, 4(t0)	! block 76
	la	t0, startp_fast.2498
	fsw	f0, 4(t0)	! block 76
	la	t0, intersection_point.2488
	flw	f0, 8(t0)	! block 76
	la	t0, startp_fast.2498
	fsw	f0, 8(t0)	! block 76
	la	t0, n_objects.2477
	lw	t0, 0(t0)	! block 76
	subi	a1, t0, 1	! block 76
	la	a0, intersection_point.2488
	subi	sp, sp, 80	! block 76
	sw	ra, 0(sp)	! block 76
	jal	ra, setup_startp_constants.2776	! block 76
	lw	ra, 0(sp)	! block 76
	addi	sp, sp, 80	! block 76
	la	t0, n_reflections.2506
	lw	t0, 0(t0)	! block 76
	subi	t0, t0, 1	! block 76
	sw	t0, -80(sp)	! block 76
	flw	f0, -44(sp)	! block 76
	fsw	f0, -84(sp)	! block 76
	flw	f0, -48(sp)	! block 76
	fsw	f0, -88(sp)	! block 76
	mv	s2, s0	! block 76
loop.17442:
	lw	t0, -80(sp)	! block 77
	blt	t0, zero, bge_else.22176
	lw	t0, -80(sp)	! block 78
	slli	t1, t0, 2	! block 78
	la	t0, reflections.2505
	add	t0, t0, t1	! block 78
	lw	t0, 0(t0)	! block 78
	sw	t0, -92(sp)	! block 78
	lw	t0, -92(sp)	! block 78
	lw	t0, 4(t0)	! block 78
	sw	t0, -96(sp)	! block 78
	la	tmp, l.17204
	flw	f0, 0(tmp)	! block 78
	la	t0, tmin.2487
	fsw	f0, 0(t0)	! block 78
	li	t0, 0	! block 78
	sw	t0, -100(sp)	! block 78
	la	t0, or_net.2484
	lw	t0, 0(t0)	! block 78
	li	t1, 0	! block 78
	sw	t1, -104(sp)	! block 78
	sw	t0, -108(sp)	! block 78
	lw	s3, -96(sp)	! block 78
loop.17450:
	lw	t0, -104(sp)	! block 80
	slli	t1, t0, 2	! block 80
	lw	t0, -108(sp)	! block 80
	add	t0, t0, t1	! block 80
	lw	t0, 0(t0)	! block 80
	sw	t0, -112(sp)	! block 80
	lw	t0, -112(sp)	! block 80
	lw	t4, 0(t0)	! block 80
	li	t0, -1	! block 80
	sw	t0, -116(sp)	! block 80
	lw	t0, -116(sp)	! block 80
	bne	t4, t0, beq_else.22178
	jal	zero, beq_cont.22179
beq_else.22178:
	li	t0, 99	! block 82
	bne	t4, t0, beq_else.22180
	li	t0, 1	! block 83
	sw	t0, -120(sp)	! block 83
	lw	t0, -112(sp)	! block 83
	sw	t0, -124(sp)	! block 83
	sw	s3, -128(sp)	! block 83
loop.17491:
	lw	t0, -120(sp)	! block 85
	slli	t1, t0, 2	! block 85
	lw	t0, -124(sp)	! block 85
	add	t0, t0, t1	! block 85
	lw	t1, 0(t0)	! block 85
	lw	t0, -116(sp)	! block 85
	bne	t1, t0, beq_else.22182
	jal	zero, beq_cont.22183
beq_else.22182:
	slli	t1, t1, 2	! block 87
	la	t0, and_net.2483
	add	t0, t0, t1	! block 87
	lw	a1, 0(t0)	! block 87
	lw	a0, -100(sp)	! block 87
	lw	a2, -128(sp)	! block 87
	subi	sp, sp, 136	! block 87
	sw	ra, 0(sp)	! block 87
	jal	ra, solve_each_element_fast.2830	! block 87
	lw	ra, 0(sp)	! block 87
	addi	sp, sp, 136	! block 87
	lw	t0, -120(sp)	! block 87
	addi	t0, t0, 1	! block 87
	lw	t1, -124(sp)	! block 87
	lw	t2, -128(sp)	! block 87
	sw	t0, -120(sp)	! block 87
	sw	t1, -124(sp)	! block 87
	sw	t2, -128(sp)	! block 87
	beq zero, zero, 	loop.17491
beq_cont.22183:
	jal	zero, beq_cont.22181
beq_else.22180:
	slli	t1, t4, 2	! block 84
	la	t0, objects.2478
	add	t0, t0, t1	! block 84
	lw	a0, 0(t0)	! block 84
	lw	t0, 40(a0)	! block 84
	flw	f8, 0(t0)	! block 84
	li	t1, 1	! block 84
	flw	f9, 4(t0)	! block 84
	li	t2, 2	! block 84
	flw	f10, 8(t0)	! block 84
	lw	t3, 4(s3)	! block 84
	slli	t4, t4, 2	! block 84
	add	t3, t3, t4	! block 84
	lw	a2, 0(t3)	! block 84
	lw	t3, 4(a0)	! block 84
	bne	t3, t1, beq_else.22184
	lw	a1, 0(s3)	! block 90
	subi	sp, sp, 136	! block 90
	sw	ra, 0(sp)	! block 90
	jal	ra, solver_rect_fast.2722	! block 90
	lw	ra, 0(sp)	! block 90
	addi	sp, sp, 136	! block 90
	jal	zero, beq_cont.22185
beq_else.22184:
	bne	t3, t2, beq_else.22186
	flw	f0, 0(a2)	! block 92
	fisneg	t1, f0	! block 92
	bne	t1, zero, beq_else.22188
	li	a0, 0	! block 94
	jal	zero, beq_cont.22189
beq_else.22188:
	flw	f0, 0(a2)	! block 95
	flw	f1, 12(t0)	! block 95
	fmul	f0, f0, f1	! block 95
	la	t0, solver_dist.2485
	fsw	f0, 0(t0)	! block 95
	li	a0, 1	! block 95
beq_cont.22189:
	jal	zero, beq_cont.22187
beq_else.22186:
	mv	a1, a2	! block 93
	mv	a2, t0	! block 93
	subi	sp, sp, 136	! block 93
	sw	ra, 0(sp)	! block 93
	jal	ra, solver_second_fast2.2752	! block 93
	lw	ra, 0(sp)	! block 93
	addi	sp, sp, 136	! block 93
beq_cont.22187:
beq_cont.22185:
	bne	a0, zero, beq_else.22190
	jal	zero, beq_cont.22191
beq_else.22190:
	la	t0, solver_dist.2485
	flw	f1, 0(t0)	! block 100
	la	t0, tmin.2487
	flw	f0, 0(t0)	! block 100
	fless	t0, f1, f0	! block 100
	li	t1, 0	! block 100
	sw	t1, -132(sp)	! block 100
	bne	t0, zero, beq_else.22192
	jal	zero, beq_cont.22193
beq_else.22192:
	li	t0, 1	! block 102
	sw	t0, -136(sp)	! block 102
	lw	t0, -112(sp)	! block 102
	sw	t0, -140(sp)	! block 102
	sw	s3, -144(sp)	! block 102
loop.17481:
	lw	t0, -136(sp)	! block 103
	slli	t1, t0, 2	! block 103
	lw	t0, -140(sp)	! block 103
	add	t0, t0, t1	! block 103
	lw	t1, 0(t0)	! block 103
	li	t0, -1	! block 103
	bne	t1, t0, beq_else.22194
	jal	zero, beq_cont.22195
beq_else.22194:
	slli	t1, t1, 2	! block 105
	la	t0, and_net.2483
	add	t0, t0, t1	! block 105
	lw	a1, 0(t0)	! block 105
	lw	a0, -132(sp)	! block 105
	lw	a2, -144(sp)	! block 105
	subi	sp, sp, 152	! block 105
	sw	ra, 0(sp)	! block 105
	jal	ra, solve_each_element_fast.2830	! block 105
	lw	ra, 0(sp)	! block 105
	addi	sp, sp, 152	! block 105
	lw	t0, -136(sp)	! block 105
	addi	t0, t0, 1	! block 105
	lw	t1, -140(sp)	! block 105
	lw	t2, -144(sp)	! block 105
	sw	t0, -136(sp)	! block 105
	sw	t1, -140(sp)	! block 105
	sw	t2, -144(sp)	! block 105
	beq zero, zero, 	loop.17481
beq_cont.22195:
beq_cont.22193:
beq_cont.22191:
beq_cont.22181:
	lw	t0, -104(sp)	! block 110
	addi	t1, t0, 1	! block 110
	lw	t2, -108(sp)	! block 110
	mv	t0, s3	! block 110
	sw	t1, -104(sp)	! block 110
	sw	t2, -108(sp)	! block 110
	mv	s3, t0	! block 110
	beq zero, zero, 	loop.17450
beq_cont.22179:
	la	t0, tmin.2487
	flw	f1, 0(t0)	! block 112
	la	tmp, l.16699
	flw	f0, 0(tmp)	! block 112
	fless	t0, f0, f1	! block 112
	bne	t0, zero, beq_else.22196
	li	t0, 0	! block 113
	jal	zero, beq_cont.22197
beq_else.22196:
	la	tmp, l.17215
	flw	f0, 0(tmp)	! block 114
	fless	t0, f1, f0	! block 114
beq_cont.22197:
	li	a0, 0	! block 115
	bne	t0, zero, beq_else.22198
	jal	zero, beq_cont.22199
beq_else.22198:
	la	t0, intersected_object_id.2489
	lw	t0, 0(t0)	! block 117
	slli	t0, t0, 2	! block 117
	la	t1, intsec_rectside.2486
	lw	t1, 0(t1)	! block 117
	add	t1, t0, t1	! block 117
	lw	t0, -92(sp)	! block 117
	lw	t0, 0(t0)	! block 117
	bne	t1, t0, beq_else.22200
	la	t0, or_net.2484
	lw	a1, 0(t0)	! block 118
	subi	sp, sp, 152	! block 118
	sw	ra, 0(sp)	! block 118
	jal	ra, shadow_check_one_or_matrix.2813	! block 118
	lw	ra, 0(sp)	! block 118
	addi	sp, sp, 152	! block 118
	bne	a0, zero, beq_else.22202
	lw	t0, -96(sp)	! block 120
	lw	t1, 0(t0)	! block 120
	la	t0, nvector.2490
	flw	f0, 0(t0)	! block 120
	flw	f1, 0(t1)	! block 120
	fmul	f0, f0, f1	! block 120
	la	t0, nvector.2490
	flw	f1, 4(t0)	! block 120
	flw	f2, 4(t1)	! block 120
	fmul	f1, f1, f2	! block 120
	fadd	f0, f0, f1	! block 120
	la	t0, nvector.2490
	flw	f1, 8(t0)	! block 120
	flw	f2, 8(t1)	! block 120
	fmul	f1, f1, f2	! block 120
	fadd	f1, f0, f1	! block 120
	lw	t0, -92(sp)	! block 120
	flw	f3, 8(t0)	! block 120
	flw	f0, -84(sp)	! block 120
	fmul	f0, f0, f3	! block 120
	fmul	f8, f0, f1	! block 120
	lw	t0, -96(sp)	! block 120
	lw	t0, 0(t0)	! block 120
	flw	f0, 0(s2)	! block 120
	flw	f1, 0(t0)	! block 120
	fmul	f0, f0, f1	! block 120
	flw	f1, 4(s2)	! block 120
	flw	f2, 4(t0)	! block 120
	fmul	f1, f1, f2	! block 120
	fadd	f0, f0, f1	! block 120
	flw	f1, 8(s2)	! block 120
	flw	f2, 8(t0)	! block 120
	fmul	f1, f1, f2	! block 120
	fadd	f0, f0, f1	! block 120
	fmul	f9, f0, f3	! block 120
	flw	f10, -88(sp)	! block 120
	subi	sp, sp, 152	! block 120
	sw	ra, 0(sp)	! block 120
	jal	ra, add_light.2856	! block 120
	lw	ra, 0(sp)	! block 120
	addi	sp, sp, 152	! block 120
	jal	zero, beq_cont.22203
beq_else.22202:
beq_cont.22203:
	jal	zero, beq_cont.22201
beq_else.22200:
beq_cont.22201:
beq_cont.22199:
	lw	t0, -80(sp)	! block 124
	subi	t1, t0, 1	! block 124
	flw	f0, -84(sp)	! block 124
	flw	f1, -88(sp)	! block 124
	mv	t0, s2	! block 124
	sw	t1, -80(sp)	! block 124
	fsw	f0, -84(sp)	! block 124
	fsw	f1, -88(sp)	! block 124
	mv	s2, t0	! block 124
	beq zero, zero, 	loop.17442
	jal	zero, bge_cont.22177
bge_else.22176:
bge_cont.22177:
	la	tmp, l.17536
	flw	f1, 0(tmp)	! block 126
	flw	f0, -20(sp)	! block 126
	fless	t0, f1, f0	! block 126
	bne	t0, zero, beq_else.22204
	lw	s0, -4(sp)	! block 127
	lw	s1, -8(sp)	! block 127
	lw	s2, -12(sp)	! block 127
	lw	s3, -16(sp)	! block 127
	ret
beq_else.22204:
	li	t0, 4	! block 128
	blt	s1, t0, bge_else.22205
	jal	zero, bge_cont.22206
bge_else.22205:
	addi	t0, s1, 1	! block 130
	li	t1, -1	! block 130
	slli	t2, t0, 2	! block 130
	lw	t0, -32(sp)	! block 130
	add	t0, t0, t2	! block 130
	sw	t1, 0(t0)	! block 130
bge_cont.22206:
	li	t1, 2	! block 131
	lw	t0, -40(sp)	! block 131
	bne	t0, t1, beq_else.22207
	la	tmp, l.15922
	flw	f0, 0(tmp)	! block 132
	lw	t0, -36(sp)	! block 132
	lw	t0, 28(t0)	! block 132
	flw	f1, 0(t0)	! block 132
	fsub	f1, f0, f1	! block 132
	flw	f0, -20(sp)	! block 132
	fmul	f1, f1, f0	! block 132
	addi	t1, s1, 1	! block 132
	la	t0, tmin.2487
	flw	f2, 0(t0)	! block 132
	flw	f0, -28(sp)	! block 132
	fadd	f0, f2, f0	! block 132
	mv	t0, s0	! block 132
	lw	t2, -24(sp)	! block 132
	mv	s1, t1	! block 132
	fsw	f1, -20(sp)	! block 132
	mv	s0, t0	! block 132
	sw	t2, -24(sp)	! block 132
	fsw	f0, -28(sp)	! block 132
	beq zero, zero, 	loop.17203
beq_else.22207:
	lw	s0, -4(sp)	! block 133
	lw	s1, -8(sp)	! block 133
	lw	s2, -12(sp)	! block 133
	lw	s3, -16(sp)	! block 133
	ret
bge_else.22132:
	lw	s0, -4(sp)	! block 4
	lw	s1, -8(sp)	! block 4
	lw	s2, -12(sp)	! block 4
	lw	s3, -16(sp)	! block 4
	ret
trace_diffuse_ray.2871:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	sw	s3, -16(sp)	! block 1
	sw	s4, -20(sp)	! block 1
	sw	s5, -24(sp)	! block 1
	sw	s6, -28(sp)	! block 1
	mv	s0, a0	! block 1
	fsw	f8, -32(sp)	! block 1
	la	tmp, l.17204
	flw	f0, 0(tmp)	! block 1
	la	t0, tmin.2487
	fsw	f0, 0(t0)	! block 1
	la	t0, or_net.2484
	lw	a1, 0(t0)	! block 1
	mv	a0, zero	! block 1
	mv	a2, s0	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, trace_or_matrix_fast.2838	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	la	t0, tmin.2487
	flw	f1, 0(t0)	! block 1
	la	tmp, l.16699
	flw	f0, 0(tmp)	! block 1
	fless	t0, f0, f1	! block 1
	bne	t0, zero, beq_else.22208
	li	t0, 0	! block 2
	jal	zero, beq_cont.22209
beq_else.22208:
	la	tmp, l.17215
	flw	f0, 0(tmp)	! block 3
	fless	t0, f1, f0	! block 3
beq_cont.22209:
	bne	t0, zero, beq_else.22210
	lw	s0, -4(sp)	! block 5
	lw	s1, -8(sp)	! block 5
	lw	s2, -12(sp)	! block 5
	lw	s3, -16(sp)	! block 5
	lw	s4, -20(sp)	! block 5
	lw	s5, -24(sp)	! block 5
	lw	s6, -28(sp)	! block 5
	ret
beq_else.22210:
	la	t0, intersected_object_id.2489
	lw	t0, 0(t0)	! block 6
	slli	t1, t0, 2	! block 6
	la	t0, objects.2478
	add	t0, t0, t1	! block 6
	lw	s2, 0(t0)	! block 6
	lw	t2, 0(s0)	! block 6
	lw	t1, 4(s2)	! block 6
	li	t0, 1	! block 6
	bne	t1, t0, beq_else.22211
	la	t0, intsec_rectside.2486
	lw	t1, 0(t0)	! block 7
	la	tmp, l.15973
	flw	f0, 0(tmp)	! block 7
	la	t0, nvector.2490
	fsw	f0, 0(t0)	! block 7
	la	t0, nvector.2490
	fsw	f0, 4(t0)	! block 7
	la	t0, nvector.2490
	fsw	f0, 8(t0)	! block 7
	subi	t1, t1, 1	! block 7
	slli	t0, t1, 2	! block 7
	add	t0, t2, t0	! block 7
	flw	f0, 0(t0)	! block 7
	fiszero	t0, f0	! block 7
	bne	t0, zero, beq_else.22213
	fispos	t0, f0	! block 9
	bne	t0, zero, beq_else.22215
	la	tmp, l.16243
	flw	f0, 0(tmp)	! block 11
	jal	zero, beq_cont.22216
beq_else.22215:
	la	tmp, l.15922
	flw	f0, 0(tmp)	! block 12
beq_cont.22216:
	jal	zero, beq_cont.22214
beq_else.22213:
	la	tmp, l.15973
	flw	f0, 0(tmp)	! block 10
beq_cont.22214:
	fneg	f0, f0	! block 14
	slli	t1, t1, 2	! block 14
	la	t0, nvector.2490
	add	t0, t0, t1	! block 14
	fsw	f0, 0(t0)	! block 14
	jal	zero, beq_cont.22212
beq_else.22211:
	li	t0, 2	! block 8
	bne	t1, t0, beq_else.22217
	lw	t0, 16(s2)	! block 15
	flw	f0, 0(t0)	! block 15
	fneg	f0, f0	! block 15
	la	t0, nvector.2490
	fsw	f0, 0(t0)	! block 15
	lw	t0, 16(s2)	! block 15
	flw	f0, 4(t0)	! block 15
	fneg	f0, f0	! block 15
	la	t0, nvector.2490
	fsw	f0, 4(t0)	! block 15
	lw	t0, 16(s2)	! block 15
	flw	f0, 8(t0)	! block 15
	fneg	f0, f0	! block 15
	la	t0, nvector.2490
	fsw	f0, 8(t0)	! block 15
	jal	zero, beq_cont.22218
beq_else.22217:
	mv	a0, s2	! block 16
	subi	sp, sp, 40	! block 16
	sw	ra, 0(sp)	! block 16
	jal	ra, get_nvector_second.2848	! block 16
	lw	ra, 0(sp)	! block 16
	addi	sp, sp, 40	! block 16
beq_cont.22218:
beq_cont.22212:
	la	a1, intersection_point.2488
	mv	a0, s2	! block 18
	subi	sp, sp, 40	! block 18
	sw	ra, 0(sp)	! block 18
	jal	ra, utexture.2853	! block 18
	lw	ra, 0(sp)	! block 18
	addi	sp, sp, 40	! block 18
	la	t0, or_net.2484
	lw	t0, 0(t0)	! block 18
	li	s3, 0	! block 18
	mv	s6, t0	! block 18
loop.17620:
	slli	t0, s3, 2	! block 19
	add	t0, s6, t0	! block 19
	lw	s1, 0(t0)	! block 19
	lw	a0, 0(s1)	! block 19
	li	t0, -1	! block 19
	bne	a0, t0, beq_else.22219
	li	t0, 0	! block 20
	jal	zero, beq_cont.22220
beq_else.22219:
	li	t0, 99	! block 21
	bne	a0, t0, beq_else.22221
	li	t0, 1	! block 22
	jal	zero, beq_cont.22222
beq_else.22221:
	la	a1, light_dirvec.2504
	la	a2, intersection_point.2488
	subi	sp, sp, 40	! block 23
	sw	ra, 0(sp)	! block 23
	jal	ra, solver_fast.2741	! block 23
	lw	ra, 0(sp)	! block 23
	addi	sp, sp, 40	! block 23
	bne	a0, zero, beq_else.22223
	li	t0, 0	! block 24
	jal	zero, beq_cont.22224
beq_else.22223:
	la	t0, solver_dist.2485
	flw	f0, 0(t0)	! block 25
	la	tmp, l.16699
	flw	f1, 0(tmp)	! block 25
	fless	t0, f0, f1	! block 25
	li	s0, 0	! block 25
	bne	t0, zero, beq_else.22225
	li	t0, 0	! block 26
	jal	zero, beq_cont.22226
beq_else.22225:
	li	s4, 1	! block 27
	mv	s5, s1	! block 27
loop.17630:
	slli	t0, s4, 2	! block 28
	add	t0, s5, t0	! block 28
	lw	t1, 0(t0)	! block 28
	li	t0, -1	! block 28
	bne	t1, t0, beq_else.22227
	li	t0, 0	! block 29
	jal	zero, beq_cont.22228
beq_else.22227:
	slli	t1, t1, 2	! block 30
	la	t0, and_net.2483
	add	t0, t0, t1	! block 30
	lw	a1, 0(t0)	! block 30
	mv	a0, s0	! block 30
	subi	sp, sp, 40	! block 30
	sw	ra, 0(sp)	! block 30
	jal	ra, shadow_check_and_group.2807	! block 30
	lw	ra, 0(sp)	! block 30
	addi	sp, sp, 40	! block 30
	bne	a0, zero, beq_else.22229
	addi	t1, s4, 1	! block 31
	mv	t0, s5	! block 31
	mv	s4, t1	! block 31
	mv	s5, t0	! block 31
	beq zero, zero, 	loop.17630
	jal	zero, beq_cont.22230
beq_else.22229:
	li	t0, 1	! block 32
beq_cont.22230:
beq_cont.22228:
	bne	t0, zero, beq_else.22231
	li	t0, 0	! block 36
	jal	zero, beq_cont.22232
beq_else.22231:
	li	t0, 1	! block 37
beq_cont.22232:
beq_cont.22226:
beq_cont.22224:
beq_cont.22222:
	li	s0, 0	! block 41
	bne	t0, zero, beq_else.22233
	addi	t1, s3, 1	! block 42
	mv	t0, s6	! block 42
	mv	s3, t1	! block 42
	mv	s6, t0	! block 42
	beq zero, zero, 	loop.17620
	jal	zero, beq_cont.22234
beq_else.22233:
	li	s4, 1	! block 43
loop.17638:
	slli	t0, s4, 2	! block 44
	add	t0, s1, t0	! block 44
	lw	t1, 0(t0)	! block 44
	li	t0, -1	! block 44
	bne	t1, t0, beq_else.22235
	li	t0, 0	! block 45
	jal	zero, beq_cont.22236
beq_else.22235:
	slli	t1, t1, 2	! block 46
	la	t0, and_net.2483
	add	t0, t0, t1	! block 46
	lw	a1, 0(t0)	! block 46
	mv	a0, s0	! block 46
	subi	sp, sp, 40	! block 46
	sw	ra, 0(sp)	! block 46
	jal	ra, shadow_check_and_group.2807	! block 46
	lw	ra, 0(sp)	! block 46
	addi	sp, sp, 40	! block 46
	bne	a0, zero, beq_else.22237
	addi	t1, s4, 1	! block 47
	mv	t0, s1	! block 47
	mv	s4, t1	! block 47
	mv	s1, t0	! block 47
	beq zero, zero, 	loop.17638
	jal	zero, beq_cont.22238
beq_else.22237:
	li	t0, 1	! block 48
beq_cont.22238:
beq_cont.22236:
	bne	t0, zero, beq_else.22239
	addi	t1, s3, 1	! block 52
	mv	t0, s6	! block 52
	mv	s3, t1	! block 52
	mv	s6, t0	! block 52
	beq zero, zero, 	loop.17620
	jal	zero, beq_cont.22240
beq_else.22239:
	li	t0, 1	! block 53
beq_cont.22240:
beq_cont.22234:
beq_cont.22220:
	bne	t0, zero, beq_else.22241
	la	t0, nvector.2490
	flw	f0, 0(t0)	! block 58
	la	t0, light.2481
	flw	f1, 0(t0)	! block 58
	fmul	f0, f0, f1	! block 58
	la	t0, nvector.2490
	flw	f1, 4(t0)	! block 58
	la	t0, light.2481
	flw	f2, 4(t0)	! block 58
	fmul	f1, f1, f2	! block 58
	fadd	f0, f0, f1	! block 58
	la	t0, nvector.2490
	flw	f1, 8(t0)	! block 58
	la	t0, light.2481
	flw	f2, 8(t0)	! block 58
	fmul	f1, f1, f2	! block 58
	fadd	f0, f0, f1	! block 58
	fneg	f0, f0	! block 58
	fispos	t0, f0	! block 58
	bne	t0, zero, beq_else.22242
	la	tmp, l.15973
	flw	f0, 0(tmp)	! block 60
	jal	zero, beq_cont.22243
beq_else.22242:
beq_cont.22243:
	flw	f1, -32(sp)	! block 62
	fmul	f0, f0, f1	! block 62
	lw	t0, 28(s2)	! block 62
	flw	f1, 0(t0)	! block 62
	fmul	f2, f0, f1	! block 62
	la	t0, diffuse_ray.2492
	flw	f0, 0(t0)	! block 62
	la	t0, texture_color.2491
	flw	f1, 0(t0)	! block 62
	fmul	f1, f1, f2	! block 62
	fadd	f0, f0, f1	! block 62
	la	t0, diffuse_ray.2492
	fsw	f0, 0(t0)	! block 62
	la	t0, diffuse_ray.2492
	flw	f0, 4(t0)	! block 62
	la	t0, texture_color.2491
	flw	f1, 4(t0)	! block 62
	fmul	f1, f1, f2	! block 62
	fadd	f0, f0, f1	! block 62
	la	t0, diffuse_ray.2492
	fsw	f0, 4(t0)	! block 62
	la	t0, diffuse_ray.2492
	flw	f0, 8(t0)	! block 62
	la	t0, texture_color.2491
	flw	f1, 8(t0)	! block 62
	fmul	f1, f1, f2	! block 62
	fadd	f0, f0, f1	! block 62
	la	t0, diffuse_ray.2492
	lw	s0, -4(sp)	! block 62
	lw	s1, -8(sp)	! block 62
	lw	s2, -12(sp)	! block 62
	lw	s3, -16(sp)	! block 62
	lw	s4, -20(sp)	! block 62
	lw	s5, -24(sp)	! block 62
	lw	s6, -28(sp)	! block 62
	fsw	f0, 8(t0)	! block 62
	ret
beq_else.22241:
	lw	s0, -4(sp)	! block 59
	lw	s1, -8(sp)	! block 59
	lw	s2, -12(sp)	! block 59
	lw	s3, -16(sp)	! block 59
	lw	s4, -20(sp)	! block 59
	lw	s5, -24(sp)	! block 59
	lw	s6, -28(sp)	! block 59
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
	mv	s8, a0	! block 1
	mv	s7, a1	! block 1
	sw	a2, -48(sp)	! block 1
	mv	s1, a3	! block 1
loop.17684:
	blt	s1, zero, bge_else.22244
	slli	t0, s1, 2	! block 3
	add	t0, s8, t0	! block 3
	lw	t0, 0(t0)	! block 3
	lw	t0, 0(t0)	! block 3
	flw	f0, 0(t0)	! block 3
	flw	f1, 0(s7)	! block 3
	fmul	f0, f0, f1	! block 3
	flw	f1, 4(t0)	! block 3
	flw	f2, 4(s7)	! block 3
	fmul	f1, f1, f2	! block 3
	fadd	f0, f0, f1	! block 3
	flw	f1, 8(t0)	! block 3
	flw	f2, 8(s7)	! block 3
	fmul	f1, f1, f2	! block 3
	fadd	f1, f0, f1	! block 3
	fisneg	t0, f1	! block 3
	bne	t0, zero, beq_else.22245
	slli	t0, s1, 2	! block 5
	add	t0, s8, t0	! block 5
	lw	s10, 0(t0)	! block 5
	la	tmp, l.17830
	flw	f0, 0(tmp)	! block 5
	finv	f0, f0	! block 5
	fmul	f0, f1, f0	! block 5
	fsw	f0, -52(sp)	! block 5
	la	tmp, l.17204
	flw	f0, 0(tmp)	! block 5
	la	t0, tmin.2487
	fsw	f0, 0(t0)	! block 5
	li	t0, 0	! block 5
	sw	t0, -56(sp)	! block 5
	la	t0, or_net.2484
	lw	t0, 0(t0)	! block 5
	li	s3, 0	! block 5
	mv	s4, t0	! block 5
	mv	s2, s10	! block 5
loop.17837:
	slli	t0, s3, 2	! block 7
	add	t0, s4, t0	! block 7
	lw	s0, 0(t0)	! block 7
	lw	t4, 0(s0)	! block 7
	li	s9, -1	! block 7
	bne	t4, s9, beq_else.22247
	jal	zero, beq_cont.22248
beq_else.22247:
	li	t0, 99	! block 9
	bne	t4, t0, beq_else.22249
	li	s5, 1	! block 10
	mv	s6, s2	! block 10
loop.17878:
	slli	t0, s5, 2	! block 12
	add	t0, s0, t0	! block 12
	lw	t0, 0(t0)	! block 12
	bne	t0, s9, beq_else.22251
	jal	zero, beq_cont.22252
beq_else.22251:
	slli	t1, t0, 2	! block 14
	la	t0, and_net.2483
	add	t0, t0, t1	! block 14
	lw	a1, 0(t0)	! block 14
	lw	a0, -56(sp)	! block 14
	mv	a2, s6	! block 14
	subi	sp, sp, 64	! block 14
	sw	ra, 0(sp)	! block 14
	jal	ra, solve_each_element_fast.2830	! block 14
	lw	ra, 0(sp)	! block 14
	addi	sp, sp, 64	! block 14
	addi	t2, s5, 1	! block 14
	mv	t1, s0	! block 14
	mv	t0, s6	! block 14
	mv	s5, t2	! block 14
	mv	s0, t1	! block 14
	mv	s6, t0	! block 14
	beq zero, zero, 	loop.17878
beq_cont.22252:
	jal	zero, beq_cont.22250
beq_else.22249:
	slli	t1, t4, 2	! block 11
	la	t0, objects.2478
	add	t0, t0, t1	! block 11
	lw	a0, 0(t0)	! block 11
	lw	t0, 40(a0)	! block 11
	flw	f8, 0(t0)	! block 11
	li	t1, 1	! block 11
	flw	f9, 4(t0)	! block 11
	li	t2, 2	! block 11
	flw	f10, 8(t0)	! block 11
	lw	t3, 4(s2)	! block 11
	slli	t4, t4, 2	! block 11
	add	t3, t3, t4	! block 11
	lw	a2, 0(t3)	! block 11
	lw	t3, 4(a0)	! block 11
	bne	t3, t1, beq_else.22253
	lw	a1, 0(s2)	! block 17
	subi	sp, sp, 64	! block 17
	sw	ra, 0(sp)	! block 17
	jal	ra, solver_rect_fast.2722	! block 17
	lw	ra, 0(sp)	! block 17
	addi	sp, sp, 64	! block 17
	jal	zero, beq_cont.22254
beq_else.22253:
	bne	t3, t2, beq_else.22255
	flw	f0, 0(a2)	! block 19
	fisneg	t1, f0	! block 19
	bne	t1, zero, beq_else.22257
	li	a0, 0	! block 21
	jal	zero, beq_cont.22258
beq_else.22257:
	flw	f0, 0(a2)	! block 22
	flw	f1, 12(t0)	! block 22
	fmul	f0, f0, f1	! block 22
	la	t0, solver_dist.2485
	fsw	f0, 0(t0)	! block 22
	li	a0, 1	! block 22
beq_cont.22258:
	jal	zero, beq_cont.22256
beq_else.22255:
	mv	a1, a2	! block 20
	mv	a2, t0	! block 20
	subi	sp, sp, 64	! block 20
	sw	ra, 0(sp)	! block 20
	jal	ra, solver_second_fast2.2752	! block 20
	lw	ra, 0(sp)	! block 20
	addi	sp, sp, 64	! block 20
beq_cont.22256:
beq_cont.22254:
	bne	a0, zero, beq_else.22259
	jal	zero, beq_cont.22260
beq_else.22259:
	la	t0, solver_dist.2485
	flw	f1, 0(t0)	! block 27
	la	t0, tmin.2487
	flw	f0, 0(t0)	! block 27
	fless	t0, f1, f0	! block 27
	li	s9, 0	! block 27
	bne	t0, zero, beq_else.22261
	jal	zero, beq_cont.22262
beq_else.22261:
	li	s5, 1	! block 29
	mv	s6, s2	! block 29
loop.17868:
	slli	t0, s5, 2	! block 30
	add	t0, s0, t0	! block 30
	lw	t1, 0(t0)	! block 30
	li	t0, -1	! block 30
	bne	t1, t0, beq_else.22263
	jal	zero, beq_cont.22264
beq_else.22263:
	slli	t1, t1, 2	! block 32
	la	t0, and_net.2483
	add	t0, t0, t1	! block 32
	lw	a1, 0(t0)	! block 32
	mv	a0, s9	! block 32
	mv	a2, s6	! block 32
	subi	sp, sp, 64	! block 32
	sw	ra, 0(sp)	! block 32
	jal	ra, solve_each_element_fast.2830	! block 32
	lw	ra, 0(sp)	! block 32
	addi	sp, sp, 64	! block 32
	addi	t2, s5, 1	! block 32
	mv	t1, s0	! block 32
	mv	t0, s6	! block 32
	mv	s5, t2	! block 32
	mv	s0, t1	! block 32
	mv	s6, t0	! block 32
	beq zero, zero, 	loop.17868
beq_cont.22264:
beq_cont.22262:
beq_cont.22260:
beq_cont.22250:
	addi	t2, s3, 1	! block 37
	mv	t1, s4	! block 37
	mv	t0, s2	! block 37
	mv	s3, t2	! block 37
	mv	s4, t1	! block 37
	mv	s2, t0	! block 37
	beq zero, zero, 	loop.17837
beq_cont.22248:
	la	t0, tmin.2487
	flw	f1, 0(t0)	! block 39
	la	tmp, l.16699
	flw	f0, 0(tmp)	! block 39
	fless	t0, f0, f1	! block 39
	bne	t0, zero, beq_else.22265
	li	t0, 0	! block 40
	jal	zero, beq_cont.22266
beq_else.22265:
	la	tmp, l.17215
	flw	f0, 0(tmp)	! block 41
	fless	t0, f1, f0	! block 41
beq_cont.22266:
	bne	t0, zero, beq_else.22267
	jal	zero, beq_cont.22268
beq_else.22267:
	la	t0, intersected_object_id.2489
	lw	t0, 0(t0)	! block 44
	slli	t1, t0, 2	! block 44
	la	t0, objects.2478
	add	t0, t0, t1	! block 44
	lw	s0, 0(t0)	! block 44
	lw	t2, 0(s10)	! block 44
	lw	t1, 4(s0)	! block 44
	li	t0, 1	! block 44
	bne	t1, t0, beq_else.22269
	la	t0, intsec_rectside.2486
	lw	t1, 0(t0)	! block 45
	la	tmp, l.15973
	flw	f0, 0(tmp)	! block 45
	la	t0, nvector.2490
	fsw	f0, 0(t0)	! block 45
	la	t0, nvector.2490
	fsw	f0, 4(t0)	! block 45
	la	t0, nvector.2490
	fsw	f0, 8(t0)	! block 45
	subi	t1, t1, 1	! block 45
	slli	t0, t1, 2	! block 45
	add	t0, t2, t0	! block 45
	flw	f0, 0(t0)	! block 45
	fiszero	t0, f0	! block 45
	bne	t0, zero, beq_else.22271
	fispos	t0, f0	! block 47
	bne	t0, zero, beq_else.22273
	la	tmp, l.16243
	flw	f0, 0(tmp)	! block 49
	jal	zero, beq_cont.22274
beq_else.22273:
	la	tmp, l.15922
	flw	f0, 0(tmp)	! block 50
beq_cont.22274:
	jal	zero, beq_cont.22272
beq_else.22271:
	la	tmp, l.15973
	flw	f0, 0(tmp)	! block 48
beq_cont.22272:
	fneg	f0, f0	! block 52
	slli	t1, t1, 2	! block 52
	la	t0, nvector.2490
	add	t0, t0, t1	! block 52
	fsw	f0, 0(t0)	! block 52
	jal	zero, beq_cont.22270
beq_else.22269:
	li	t0, 2	! block 46
	bne	t1, t0, beq_else.22275
	lw	t0, 16(s0)	! block 53
	flw	f0, 0(t0)	! block 53
	fneg	f0, f0	! block 53
	la	t0, nvector.2490
	fsw	f0, 0(t0)	! block 53
	lw	t0, 16(s0)	! block 53
	flw	f0, 4(t0)	! block 53
	fneg	f0, f0	! block 53
	la	t0, nvector.2490
	fsw	f0, 4(t0)	! block 53
	lw	t0, 16(s0)	! block 53
	flw	f0, 8(t0)	! block 53
	fneg	f0, f0	! block 53
	la	t0, nvector.2490
	fsw	f0, 8(t0)	! block 53
	jal	zero, beq_cont.22276
beq_else.22275:
	mv	a0, s0	! block 54
	subi	sp, sp, 64	! block 54
	sw	ra, 0(sp)	! block 54
	jal	ra, get_nvector_second.2848	! block 54
	lw	ra, 0(sp)	! block 54
	addi	sp, sp, 64	! block 54
beq_cont.22276:
beq_cont.22270:
	la	a1, intersection_point.2488
	mv	a0, s0	! block 56
	subi	sp, sp, 64	! block 56
	sw	ra, 0(sp)	! block 56
	jal	ra, utexture.2853	! block 56
	lw	ra, 0(sp)	! block 56
	addi	sp, sp, 64	! block 56
	la	t0, or_net.2484
	lw	a1, 0(t0)	! block 56
	mv	a0, zero	! block 56
	subi	sp, sp, 64	! block 56
	sw	ra, 0(sp)	! block 56
	jal	ra, shadow_check_one_or_matrix.2813	! block 56
	lw	ra, 0(sp)	! block 56
	addi	sp, sp, 64	! block 56
	bne	a0, zero, beq_else.22277
	la	t0, nvector.2490
	flw	f0, 0(t0)	! block 57
	la	t0, light.2481
	flw	f1, 0(t0)	! block 57
	fmul	f0, f0, f1	! block 57
	la	t0, nvector.2490
	flw	f1, 4(t0)	! block 57
	la	t0, light.2481
	flw	f2, 4(t0)	! block 57
	fmul	f1, f1, f2	! block 57
	fadd	f0, f0, f1	! block 57
	la	t0, nvector.2490
	flw	f1, 8(t0)	! block 57
	la	t0, light.2481
	flw	f2, 8(t0)	! block 57
	fmul	f1, f1, f2	! block 57
	fadd	f0, f0, f1	! block 57
	fneg	f0, f0	! block 57
	fispos	t0, f0	! block 57
	bne	t0, zero, beq_else.22279
	la	tmp, l.15973
	flw	f0, 0(tmp)	! block 59
	jal	zero, beq_cont.22280
beq_else.22279:
beq_cont.22280:
	flw	f1, -52(sp)	! block 61
	fmul	f0, f1, f0	! block 61
	lw	t0, 28(s0)	! block 61
	flw	f1, 0(t0)	! block 61
	fmul	f2, f0, f1	! block 61
	la	t0, diffuse_ray.2492
	flw	f0, 0(t0)	! block 61
	la	t0, texture_color.2491
	flw	f1, 0(t0)	! block 61
	fmul	f1, f1, f2	! block 61
	fadd	f0, f0, f1	! block 61
	la	t0, diffuse_ray.2492
	fsw	f0, 0(t0)	! block 61
	la	t0, diffuse_ray.2492
	flw	f0, 4(t0)	! block 61
	la	t0, texture_color.2491
	flw	f1, 4(t0)	! block 61
	fmul	f1, f1, f2	! block 61
	fadd	f0, f0, f1	! block 61
	la	t0, diffuse_ray.2492
	fsw	f0, 4(t0)	! block 61
	la	t0, diffuse_ray.2492
	flw	f0, 8(t0)	! block 61
	la	t0, texture_color.2491
	flw	f1, 8(t0)	! block 61
	fmul	f1, f1, f2	! block 61
	fadd	f0, f0, f1	! block 61
	la	t0, diffuse_ray.2492
	fsw	f0, 8(t0)	! block 61
	jal	zero, beq_cont.22278
beq_else.22277:
beq_cont.22278:
beq_cont.22268:
	jal	zero, beq_cont.22246
beq_else.22245:
	addi	t0, s1, 1	! block 6
	slli	t0, t0, 2	! block 6
	add	t0, s8, t0	! block 6
	lw	s10, 0(t0)	! block 6
	la	tmp, l.17693
	flw	f0, 0(tmp)	! block 6
	finv	f0, f0	! block 6
	fmul	f0, f1, f0	! block 6
	fsw	f0, -60(sp)	! block 6
	la	tmp, l.17204
	flw	f0, 0(tmp)	! block 6
	la	t0, tmin.2487
	fsw	f0, 0(t0)	! block 6
	li	t0, 0	! block 6
	sw	t0, -64(sp)	! block 6
	la	t0, or_net.2484
	lw	t0, 0(t0)	! block 6
	li	s3, 0	! block 6
	mv	s4, t0	! block 6
	mv	s2, s10	! block 6
loop.17700:
	slli	t0, s3, 2	! block 64
	add	t0, s4, t0	! block 64
	lw	s0, 0(t0)	! block 64
	lw	t4, 0(s0)	! block 64
	li	s9, -1	! block 64
	bne	t4, s9, beq_else.22281
	jal	zero, beq_cont.22282
beq_else.22281:
	li	t0, 99	! block 66
	bne	t4, t0, beq_else.22283
	li	s5, 1	! block 67
	mv	s6, s2	! block 67
loop.17741:
	slli	t0, s5, 2	! block 69
	add	t0, s0, t0	! block 69
	lw	t0, 0(t0)	! block 69
	bne	t0, s9, beq_else.22285
	jal	zero, beq_cont.22286
beq_else.22285:
	slli	t1, t0, 2	! block 71
	la	t0, and_net.2483
	add	t0, t0, t1	! block 71
	lw	a1, 0(t0)	! block 71
	lw	a0, -64(sp)	! block 71
	mv	a2, s6	! block 71
	subi	sp, sp, 72	! block 71
	sw	ra, 0(sp)	! block 71
	jal	ra, solve_each_element_fast.2830	! block 71
	lw	ra, 0(sp)	! block 71
	addi	sp, sp, 72	! block 71
	addi	t2, s5, 1	! block 71
	mv	t1, s0	! block 71
	mv	t0, s6	! block 71
	mv	s5, t2	! block 71
	mv	s0, t1	! block 71
	mv	s6, t0	! block 71
	beq zero, zero, 	loop.17741
beq_cont.22286:
	jal	zero, beq_cont.22284
beq_else.22283:
	slli	t1, t4, 2	! block 68
	la	t0, objects.2478
	add	t0, t0, t1	! block 68
	lw	a0, 0(t0)	! block 68
	lw	t0, 40(a0)	! block 68
	flw	f8, 0(t0)	! block 68
	li	t1, 1	! block 68
	flw	f9, 4(t0)	! block 68
	li	t2, 2	! block 68
	flw	f10, 8(t0)	! block 68
	lw	t3, 4(s2)	! block 68
	slli	t4, t4, 2	! block 68
	add	t3, t3, t4	! block 68
	lw	a2, 0(t3)	! block 68
	lw	t3, 4(a0)	! block 68
	bne	t3, t1, beq_else.22287
	lw	a1, 0(s2)	! block 74
	subi	sp, sp, 72	! block 74
	sw	ra, 0(sp)	! block 74
	jal	ra, solver_rect_fast.2722	! block 74
	lw	ra, 0(sp)	! block 74
	addi	sp, sp, 72	! block 74
	jal	zero, beq_cont.22288
beq_else.22287:
	bne	t3, t2, beq_else.22289
	flw	f0, 0(a2)	! block 76
	fisneg	t1, f0	! block 76
	bne	t1, zero, beq_else.22291
	li	a0, 0	! block 78
	jal	zero, beq_cont.22292
beq_else.22291:
	flw	f0, 0(a2)	! block 79
	flw	f1, 12(t0)	! block 79
	fmul	f0, f0, f1	! block 79
	la	t0, solver_dist.2485
	fsw	f0, 0(t0)	! block 79
	li	a0, 1	! block 79
beq_cont.22292:
	jal	zero, beq_cont.22290
beq_else.22289:
	mv	a1, a2	! block 77
	mv	a2, t0	! block 77
	subi	sp, sp, 72	! block 77
	sw	ra, 0(sp)	! block 77
	jal	ra, solver_second_fast2.2752	! block 77
	lw	ra, 0(sp)	! block 77
	addi	sp, sp, 72	! block 77
beq_cont.22290:
beq_cont.22288:
	bne	a0, zero, beq_else.22293
	jal	zero, beq_cont.22294
beq_else.22293:
	la	t0, solver_dist.2485
	flw	f1, 0(t0)	! block 84
	la	t0, tmin.2487
	flw	f0, 0(t0)	! block 84
	fless	t0, f1, f0	! block 84
	li	s9, 0	! block 84
	bne	t0, zero, beq_else.22295
	jal	zero, beq_cont.22296
beq_else.22295:
	li	s5, 1	! block 86
	mv	s6, s2	! block 86
loop.17731:
	slli	t0, s5, 2	! block 87
	add	t0, s0, t0	! block 87
	lw	t1, 0(t0)	! block 87
	li	t0, -1	! block 87
	bne	t1, t0, beq_else.22297
	jal	zero, beq_cont.22298
beq_else.22297:
	slli	t1, t1, 2	! block 89
	la	t0, and_net.2483
	add	t0, t0, t1	! block 89
	lw	a1, 0(t0)	! block 89
	mv	a0, s9	! block 89
	mv	a2, s6	! block 89
	subi	sp, sp, 72	! block 89
	sw	ra, 0(sp)	! block 89
	jal	ra, solve_each_element_fast.2830	! block 89
	lw	ra, 0(sp)	! block 89
	addi	sp, sp, 72	! block 89
	addi	t2, s5, 1	! block 89
	mv	t1, s0	! block 89
	mv	t0, s6	! block 89
	mv	s5, t2	! block 89
	mv	s0, t1	! block 89
	mv	s6, t0	! block 89
	beq zero, zero, 	loop.17731
beq_cont.22298:
beq_cont.22296:
beq_cont.22294:
beq_cont.22284:
	addi	t2, s3, 1	! block 94
	mv	t1, s4	! block 94
	mv	t0, s2	! block 94
	mv	s3, t2	! block 94
	mv	s4, t1	! block 94
	mv	s2, t0	! block 94
	beq zero, zero, 	loop.17700
beq_cont.22282:
	la	t0, tmin.2487
	flw	f1, 0(t0)	! block 96
	la	tmp, l.16699
	flw	f0, 0(tmp)	! block 96
	fless	t0, f0, f1	! block 96
	bne	t0, zero, beq_else.22299
	li	t0, 0	! block 97
	jal	zero, beq_cont.22300
beq_else.22299:
	la	tmp, l.17215
	flw	f0, 0(tmp)	! block 98
	fless	t0, f1, f0	! block 98
beq_cont.22300:
	bne	t0, zero, beq_else.22301
	jal	zero, beq_cont.22302
beq_else.22301:
	la	t0, intersected_object_id.2489
	lw	t0, 0(t0)	! block 101
	slli	t1, t0, 2	! block 101
	la	t0, objects.2478
	add	t0, t0, t1	! block 101
	lw	s0, 0(t0)	! block 101
	lw	t2, 0(s10)	! block 101
	lw	t1, 4(s0)	! block 101
	li	t0, 1	! block 101
	bne	t1, t0, beq_else.22303
	la	t0, intsec_rectside.2486
	lw	t1, 0(t0)	! block 102
	la	tmp, l.15973
	flw	f0, 0(tmp)	! block 102
	la	t0, nvector.2490
	fsw	f0, 0(t0)	! block 102
	la	t0, nvector.2490
	fsw	f0, 4(t0)	! block 102
	la	t0, nvector.2490
	fsw	f0, 8(t0)	! block 102
	subi	t1, t1, 1	! block 102
	slli	t0, t1, 2	! block 102
	add	t0, t2, t0	! block 102
	flw	f0, 0(t0)	! block 102
	fiszero	t0, f0	! block 102
	bne	t0, zero, beq_else.22305
	fispos	t0, f0	! block 104
	bne	t0, zero, beq_else.22307
	la	tmp, l.16243
	flw	f0, 0(tmp)	! block 106
	jal	zero, beq_cont.22308
beq_else.22307:
	la	tmp, l.15922
	flw	f0, 0(tmp)	! block 107
beq_cont.22308:
	jal	zero, beq_cont.22306
beq_else.22305:
	la	tmp, l.15973
	flw	f0, 0(tmp)	! block 105
beq_cont.22306:
	fneg	f0, f0	! block 109
	slli	t1, t1, 2	! block 109
	la	t0, nvector.2490
	add	t0, t0, t1	! block 109
	fsw	f0, 0(t0)	! block 109
	jal	zero, beq_cont.22304
beq_else.22303:
	li	t0, 2	! block 103
	bne	t1, t0, beq_else.22309
	lw	t0, 16(s0)	! block 110
	flw	f0, 0(t0)	! block 110
	fneg	f0, f0	! block 110
	la	t0, nvector.2490
	fsw	f0, 0(t0)	! block 110
	lw	t0, 16(s0)	! block 110
	flw	f0, 4(t0)	! block 110
	fneg	f0, f0	! block 110
	la	t0, nvector.2490
	fsw	f0, 4(t0)	! block 110
	lw	t0, 16(s0)	! block 110
	flw	f0, 8(t0)	! block 110
	fneg	f0, f0	! block 110
	la	t0, nvector.2490
	fsw	f0, 8(t0)	! block 110
	jal	zero, beq_cont.22310
beq_else.22309:
	mv	a0, s0	! block 111
	subi	sp, sp, 72	! block 111
	sw	ra, 0(sp)	! block 111
	jal	ra, get_nvector_second.2848	! block 111
	lw	ra, 0(sp)	! block 111
	addi	sp, sp, 72	! block 111
beq_cont.22310:
beq_cont.22304:
	la	a1, intersection_point.2488
	mv	a0, s0	! block 113
	subi	sp, sp, 72	! block 113
	sw	ra, 0(sp)	! block 113
	jal	ra, utexture.2853	! block 113
	lw	ra, 0(sp)	! block 113
	addi	sp, sp, 72	! block 113
	la	t0, or_net.2484
	lw	a1, 0(t0)	! block 113
	mv	a0, zero	! block 113
	subi	sp, sp, 72	! block 113
	sw	ra, 0(sp)	! block 113
	jal	ra, shadow_check_one_or_matrix.2813	! block 113
	lw	ra, 0(sp)	! block 113
	addi	sp, sp, 72	! block 113
	bne	a0, zero, beq_else.22311
	la	t0, nvector.2490
	flw	f0, 0(t0)	! block 114
	la	t0, light.2481
	flw	f1, 0(t0)	! block 114
	fmul	f0, f0, f1	! block 114
	la	t0, nvector.2490
	flw	f1, 4(t0)	! block 114
	la	t0, light.2481
	flw	f2, 4(t0)	! block 114
	fmul	f1, f1, f2	! block 114
	fadd	f0, f0, f1	! block 114
	la	t0, nvector.2490
	flw	f1, 8(t0)	! block 114
	la	t0, light.2481
	flw	f2, 8(t0)	! block 114
	fmul	f1, f1, f2	! block 114
	fadd	f0, f0, f1	! block 114
	fneg	f0, f0	! block 114
	fispos	t0, f0	! block 114
	bne	t0, zero, beq_else.22313
	la	tmp, l.15973
	flw	f0, 0(tmp)	! block 116
	jal	zero, beq_cont.22314
beq_else.22313:
beq_cont.22314:
	flw	f1, -60(sp)	! block 118
	fmul	f0, f1, f0	! block 118
	lw	t0, 28(s0)	! block 118
	flw	f1, 0(t0)	! block 118
	fmul	f2, f0, f1	! block 118
	la	t0, diffuse_ray.2492
	flw	f0, 0(t0)	! block 118
	la	t0, texture_color.2491
	flw	f1, 0(t0)	! block 118
	fmul	f1, f1, f2	! block 118
	fadd	f0, f0, f1	! block 118
	la	t0, diffuse_ray.2492
	fsw	f0, 0(t0)	! block 118
	la	t0, diffuse_ray.2492
	flw	f0, 4(t0)	! block 118
	la	t0, texture_color.2491
	flw	f1, 4(t0)	! block 118
	fmul	f1, f1, f2	! block 118
	fadd	f0, f0, f1	! block 118
	la	t0, diffuse_ray.2492
	fsw	f0, 4(t0)	! block 118
	la	t0, diffuse_ray.2492
	flw	f0, 8(t0)	! block 118
	la	t0, texture_color.2491
	flw	f1, 8(t0)	! block 118
	fmul	f1, f1, f2	! block 118
	fadd	f0, f0, f1	! block 118
	la	t0, diffuse_ray.2492
	fsw	f0, 8(t0)	! block 118
	jal	zero, beq_cont.22312
beq_else.22311:
beq_cont.22312:
beq_cont.22302:
beq_cont.22246:
	subi	t0, s1, 2	! block 121
	mv	t2, s8	! block 121
	mv	t1, s7	! block 121
	lw	t3, -48(sp)	! block 121
	mv	s8, t2	! block 121
	mv	s7, t1	! block 121
	sw	t3, -48(sp)	! block 121
	mv	s1, t0	! block 121
	beq zero, zero, 	loop.17684
bge_else.22244:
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
	mv	s0, a0	! block 1
	mv	s1, a1	! block 1
	mv	s2, a2	! block 1
	bne	s0, zero, beq_else.22315
	jal	zero, beq_cont.22316
beq_else.22315:
	la	t0, dirvecs.2503
	lw	t0, 0(t0)	! block 3
	sw	t0, -16(sp)	! block 3
	flw	f0, 0(s2)	! block 3
	la	t0, startp_fast.2498
	fsw	f0, 0(t0)	! block 3
	flw	f0, 4(s2)	! block 3
	la	t0, startp_fast.2498
	fsw	f0, 4(t0)	! block 3
	flw	f0, 8(s2)	! block 3
	la	t0, startp_fast.2498
	fsw	f0, 8(t0)	! block 3
	la	t0, n_objects.2477
	lw	t0, 0(t0)	! block 3
	subi	a1, t0, 1	! block 3
	mv	a0, s2	! block 3
	subi	sp, sp, 24	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, setup_startp_constants.2776	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 24	! block 3
	li	a3, 118	! block 3
	lw	a0, -16(sp)	! block 3
	mv	a1, s1	! block 3
	mv	a2, s2	! block 3
	subi	sp, sp, 24	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, iter_trace_diffuse_rays.2874	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 24	! block 3
beq_cont.22316:
	li	t0, 1	! block 4
	bne	s0, t0, beq_else.22317
	jal	zero, beq_cont.22318
beq_else.22317:
	la	t0, dirvecs.2503
	lw	t0, 4(t0)	! block 6
	sw	t0, -20(sp)	! block 6
	flw	f0, 0(s2)	! block 6
	la	t0, startp_fast.2498
	fsw	f0, 0(t0)	! block 6
	flw	f0, 4(s2)	! block 6
	la	t0, startp_fast.2498
	fsw	f0, 4(t0)	! block 6
	flw	f0, 8(s2)	! block 6
	la	t0, startp_fast.2498
	fsw	f0, 8(t0)	! block 6
	la	t0, n_objects.2477
	lw	t0, 0(t0)	! block 6
	subi	a1, t0, 1	! block 6
	mv	a0, s2	! block 6
	subi	sp, sp, 24	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, setup_startp_constants.2776	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 24	! block 6
	li	a3, 118	! block 6
	lw	a0, -20(sp)	! block 6
	mv	a1, s1	! block 6
	mv	a2, s2	! block 6
	subi	sp, sp, 24	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, iter_trace_diffuse_rays.2874	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 24	! block 6
beq_cont.22318:
	li	t0, 2	! block 7
	bne	s0, t0, beq_else.22319
	jal	zero, beq_cont.22320
beq_else.22319:
	la	t0, dirvecs.2503
	lw	t0, 8(t0)	! block 9
	sw	t0, -24(sp)	! block 9
	flw	f0, 0(s2)	! block 9
	la	t0, startp_fast.2498
	fsw	f0, 0(t0)	! block 9
	flw	f0, 4(s2)	! block 9
	la	t0, startp_fast.2498
	fsw	f0, 4(t0)	! block 9
	flw	f0, 8(s2)	! block 9
	la	t0, startp_fast.2498
	fsw	f0, 8(t0)	! block 9
	la	t0, n_objects.2477
	lw	t0, 0(t0)	! block 9
	subi	a1, t0, 1	! block 9
	mv	a0, s2	! block 9
	subi	sp, sp, 32	! block 9
	sw	ra, 0(sp)	! block 9
	jal	ra, setup_startp_constants.2776	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 32	! block 9
	li	a3, 118	! block 9
	lw	a0, -24(sp)	! block 9
	mv	a1, s1	! block 9
	mv	a2, s2	! block 9
	subi	sp, sp, 32	! block 9
	sw	ra, 0(sp)	! block 9
	jal	ra, iter_trace_diffuse_rays.2874	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 32	! block 9
beq_cont.22320:
	li	t0, 3	! block 10
	bne	s0, t0, beq_else.22321
	jal	zero, beq_cont.22322
beq_else.22321:
	la	t0, dirvecs.2503
	lw	t0, 12(t0)	! block 12
	sw	t0, -28(sp)	! block 12
	flw	f0, 0(s2)	! block 12
	la	t0, startp_fast.2498
	fsw	f0, 0(t0)	! block 12
	flw	f0, 4(s2)	! block 12
	la	t0, startp_fast.2498
	fsw	f0, 4(t0)	! block 12
	flw	f0, 8(s2)	! block 12
	la	t0, startp_fast.2498
	fsw	f0, 8(t0)	! block 12
	la	t0, n_objects.2477
	lw	t0, 0(t0)	! block 12
	subi	a1, t0, 1	! block 12
	mv	a0, s2	! block 12
	subi	sp, sp, 32	! block 12
	sw	ra, 0(sp)	! block 12
	jal	ra, setup_startp_constants.2776	! block 12
	lw	ra, 0(sp)	! block 12
	addi	sp, sp, 32	! block 12
	li	a3, 118	! block 12
	lw	a0, -28(sp)	! block 12
	mv	a1, s1	! block 12
	mv	a2, s2	! block 12
	subi	sp, sp, 32	! block 12
	sw	ra, 0(sp)	! block 12
	jal	ra, iter_trace_diffuse_rays.2874	! block 12
	lw	ra, 0(sp)	! block 12
	addi	sp, sp, 32	! block 12
beq_cont.22322:
	li	t0, 4	! block 13
	bne	s0, t0, beq_else.22323
	lw	s0, -4(sp)	! block 14
	lw	s1, -8(sp)	! block 14
	lw	s2, -12(sp)	! block 14
	ret
beq_else.22323:
	la	t0, dirvecs.2503
	lw	s0, 16(t0)	! block 15
	flw	f0, 0(s2)	! block 15
	la	t0, startp_fast.2498
	fsw	f0, 0(t0)	! block 15
	flw	f0, 4(s2)	! block 15
	la	t0, startp_fast.2498
	fsw	f0, 4(t0)	! block 15
	flw	f0, 8(s2)	! block 15
	la	t0, startp_fast.2498
	fsw	f0, 8(t0)	! block 15
	la	t0, n_objects.2477
	lw	t0, 0(t0)	! block 15
	subi	a1, t0, 1	! block 15
	mv	a0, s2	! block 15
	subi	sp, sp, 32	! block 15
	sw	ra, 0(sp)	! block 15
	jal	ra, setup_startp_constants.2776	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 32	! block 15
	li	a3, 118	! block 15
	mv	a0, s0	! block 15
	mv	a1, s1	! block 15
	mv	a2, s2	! block 15
	lw	s0, -4(sp)	! block 15
	lw	s1, -8(sp)	! block 15
	lw	s2, -12(sp)	! block 15
	jal	zero, iter_trace_diffuse_rays.2874	! block 15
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
	mv	s7, a1	! block 1
	lw	t0, 20(a0)	! block 1
	lw	t3, 28(a0)	! block 1
	lw	t2, 4(a0)	! block 1
	lw	s8, 16(a0)	! block 1
	slli	t1, s7, 2	! block 1
	add	t0, t0, t1	! block 1
	lw	t0, 0(t0)	! block 1
	flw	f0, 0(t0)	! block 1
	la	t1, diffuse_ray.2492
	fsw	f0, 0(t1)	! block 1
	flw	f0, 4(t0)	! block 1
	la	t1, diffuse_ray.2492
	fsw	f0, 4(t1)	! block 1
	flw	f0, 8(t0)	! block 1
	la	t0, diffuse_ray.2492
	fsw	f0, 8(t0)	! block 1
	lw	t0, 24(a0)	! block 1
	lw	s3, 0(t0)	! block 1
	slli	t0, s7, 2	! block 1
	add	t0, t3, t0	! block 1
	lw	s1, 0(t0)	! block 1
	slli	t0, s7, 2	! block 1
	add	t0, t2, t0	! block 1
	lw	s2, 0(t0)	! block 1
	bne	s3, zero, beq_else.22324
	jal	zero, beq_cont.22325
beq_else.22324:
	la	t0, dirvecs.2503
	lw	s0, 0(t0)	! block 3
	flw	f0, 0(s2)	! block 3
	la	t0, startp_fast.2498
	fsw	f0, 0(t0)	! block 3
	flw	f0, 4(s2)	! block 3
	la	t0, startp_fast.2498
	fsw	f0, 4(t0)	! block 3
	flw	f0, 8(s2)	! block 3
	la	t0, startp_fast.2498
	fsw	f0, 8(t0)	! block 3
	la	t0, n_objects.2477
	lw	t0, 0(t0)	! block 3
	subi	a1, t0, 1	! block 3
	mv	a0, s2	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, setup_startp_constants.2776	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
	mv	s5, s1	! block 3
	mv	s6, s2	! block 3
	li	s4, 118	! block 3
loop.18114:
	blt	s4, zero, bge_else.22326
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
	bne	t0, zero, beq_else.22328
	slli	t0, s4, 2	! block 7
	add	t0, s0, t0	! block 7
	lw	a0, 0(t0)	! block 7
	la	tmp, l.17830
	flw	f0, 0(tmp)	! block 7
	finv	f0, f0	! block 7
	fmul	f8, f1, f0	! block 7
	subi	sp, sp, 40	! block 7
	sw	ra, 0(sp)	! block 7
	jal	ra, trace_diffuse_ray.2871	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 40	! block 7
	jal	zero, beq_cont.22329
beq_else.22328:
	addi	t0, s4, 1	! block 8
	slli	t0, t0, 2	! block 8
	add	t0, s0, t0	! block 8
	lw	a0, 0(t0)	! block 8
	la	tmp, l.17693
	flw	f0, 0(tmp)	! block 8
	finv	f0, f0	! block 8
	fmul	f8, f1, f0	! block 8
	subi	sp, sp, 40	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, trace_diffuse_ray.2871	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 40	! block 8
beq_cont.22329:
	subi	t0, s4, 2	! block 9
	mv	t3, s0	! block 9
	mv	t2, s5	! block 9
	mv	t1, s6	! block 9
	mv	s0, t3	! block 9
	mv	s5, t2	! block 9
	mv	s6, t1	! block 9
	mv	s4, t0	! block 9
	beq zero, zero, 	loop.18114
	jal	zero, bge_cont.22327
bge_else.22326:
bge_cont.22327:
beq_cont.22325:
	li	t0, 1	! block 12
	bne	s3, t0, beq_else.22330
	jal	zero, beq_cont.22331
beq_else.22330:
	la	t0, dirvecs.2503
	lw	s0, 4(t0)	! block 14
	flw	f0, 0(s2)	! block 14
	la	t0, startp_fast.2498
	fsw	f0, 0(t0)	! block 14
	flw	f0, 4(s2)	! block 14
	la	t0, startp_fast.2498
	fsw	f0, 4(t0)	! block 14
	flw	f0, 8(s2)	! block 14
	la	t0, startp_fast.2498
	fsw	f0, 8(t0)	! block 14
	la	t0, n_objects.2477
	lw	t0, 0(t0)	! block 14
	subi	a1, t0, 1	! block 14
	mv	a0, s2	! block 14
	subi	sp, sp, 40	! block 14
	sw	ra, 0(sp)	! block 14
	jal	ra, setup_startp_constants.2776	! block 14
	lw	ra, 0(sp)	! block 14
	addi	sp, sp, 40	! block 14
	mv	s5, s1	! block 14
	mv	s6, s2	! block 14
	li	s4, 118	! block 14
loop.18152:
	blt	s4, zero, bge_else.22332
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
	bne	t0, zero, beq_else.22334
	slli	t0, s4, 2	! block 18
	add	t0, s0, t0	! block 18
	lw	a0, 0(t0)	! block 18
	la	tmp, l.17830
	flw	f0, 0(tmp)	! block 18
	finv	f0, f0	! block 18
	fmul	f8, f1, f0	! block 18
	subi	sp, sp, 40	! block 18
	sw	ra, 0(sp)	! block 18
	jal	ra, trace_diffuse_ray.2871	! block 18
	lw	ra, 0(sp)	! block 18
	addi	sp, sp, 40	! block 18
	jal	zero, beq_cont.22335
beq_else.22334:
	addi	t0, s4, 1	! block 19
	slli	t0, t0, 2	! block 19
	add	t0, s0, t0	! block 19
	lw	a0, 0(t0)	! block 19
	la	tmp, l.17693
	flw	f0, 0(tmp)	! block 19
	finv	f0, f0	! block 19
	fmul	f8, f1, f0	! block 19
	subi	sp, sp, 40	! block 19
	sw	ra, 0(sp)	! block 19
	jal	ra, trace_diffuse_ray.2871	! block 19
	lw	ra, 0(sp)	! block 19
	addi	sp, sp, 40	! block 19
beq_cont.22335:
	subi	t0, s4, 2	! block 20
	mv	t3, s0	! block 20
	mv	t2, s5	! block 20
	mv	t1, s6	! block 20
	mv	s0, t3	! block 20
	mv	s5, t2	! block 20
	mv	s6, t1	! block 20
	mv	s4, t0	! block 20
	beq zero, zero, 	loop.18152
	jal	zero, bge_cont.22333
bge_else.22332:
bge_cont.22333:
beq_cont.22331:
	li	t0, 2	! block 23
	bne	s3, t0, beq_else.22336
	jal	zero, beq_cont.22337
beq_else.22336:
	la	t0, dirvecs.2503
	lw	s0, 8(t0)	! block 25
	flw	f0, 0(s2)	! block 25
	la	t0, startp_fast.2498
	fsw	f0, 0(t0)	! block 25
	flw	f0, 4(s2)	! block 25
	la	t0, startp_fast.2498
	fsw	f0, 4(t0)	! block 25
	flw	f0, 8(s2)	! block 25
	la	t0, startp_fast.2498
	fsw	f0, 8(t0)	! block 25
	la	t0, n_objects.2477
	lw	t0, 0(t0)	! block 25
	subi	a1, t0, 1	! block 25
	mv	a0, s2	! block 25
	subi	sp, sp, 40	! block 25
	sw	ra, 0(sp)	! block 25
	jal	ra, setup_startp_constants.2776	! block 25
	lw	ra, 0(sp)	! block 25
	addi	sp, sp, 40	! block 25
	mv	s5, s1	! block 25
	mv	s6, s2	! block 25
	li	s4, 118	! block 25
loop.18190:
	blt	s4, zero, bge_else.22338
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
	bne	t0, zero, beq_else.22340
	slli	t0, s4, 2	! block 29
	add	t0, s0, t0	! block 29
	lw	a0, 0(t0)	! block 29
	la	tmp, l.17830
	flw	f0, 0(tmp)	! block 29
	finv	f0, f0	! block 29
	fmul	f8, f1, f0	! block 29
	subi	sp, sp, 40	! block 29
	sw	ra, 0(sp)	! block 29
	jal	ra, trace_diffuse_ray.2871	! block 29
	lw	ra, 0(sp)	! block 29
	addi	sp, sp, 40	! block 29
	jal	zero, beq_cont.22341
beq_else.22340:
	addi	t0, s4, 1	! block 30
	slli	t0, t0, 2	! block 30
	add	t0, s0, t0	! block 30
	lw	a0, 0(t0)	! block 30
	la	tmp, l.17693
	flw	f0, 0(tmp)	! block 30
	finv	f0, f0	! block 30
	fmul	f8, f1, f0	! block 30
	subi	sp, sp, 40	! block 30
	sw	ra, 0(sp)	! block 30
	jal	ra, trace_diffuse_ray.2871	! block 30
	lw	ra, 0(sp)	! block 30
	addi	sp, sp, 40	! block 30
beq_cont.22341:
	subi	t0, s4, 2	! block 31
	mv	t3, s0	! block 31
	mv	t2, s5	! block 31
	mv	t1, s6	! block 31
	mv	s0, t3	! block 31
	mv	s5, t2	! block 31
	mv	s6, t1	! block 31
	mv	s4, t0	! block 31
	beq zero, zero, 	loop.18190
	jal	zero, bge_cont.22339
bge_else.22338:
bge_cont.22339:
beq_cont.22337:
	li	t0, 3	! block 34
	bne	s3, t0, beq_else.22342
	jal	zero, beq_cont.22343
beq_else.22342:
	la	t0, dirvecs.2503
	lw	s0, 12(t0)	! block 36
	flw	f0, 0(s2)	! block 36
	la	t0, startp_fast.2498
	fsw	f0, 0(t0)	! block 36
	flw	f0, 4(s2)	! block 36
	la	t0, startp_fast.2498
	fsw	f0, 4(t0)	! block 36
	flw	f0, 8(s2)	! block 36
	la	t0, startp_fast.2498
	fsw	f0, 8(t0)	! block 36
	la	t0, n_objects.2477
	lw	t0, 0(t0)	! block 36
	subi	a1, t0, 1	! block 36
	mv	a0, s2	! block 36
	subi	sp, sp, 40	! block 36
	sw	ra, 0(sp)	! block 36
	jal	ra, setup_startp_constants.2776	! block 36
	lw	ra, 0(sp)	! block 36
	addi	sp, sp, 40	! block 36
	mv	s5, s1	! block 36
	mv	s6, s2	! block 36
	li	s4, 118	! block 36
loop.18228:
	blt	s4, zero, bge_else.22344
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
	bne	t0, zero, beq_else.22346
	slli	t0, s4, 2	! block 40
	add	t0, s0, t0	! block 40
	lw	a0, 0(t0)	! block 40
	la	tmp, l.17830
	flw	f0, 0(tmp)	! block 40
	finv	f0, f0	! block 40
	fmul	f8, f1, f0	! block 40
	subi	sp, sp, 40	! block 40
	sw	ra, 0(sp)	! block 40
	jal	ra, trace_diffuse_ray.2871	! block 40
	lw	ra, 0(sp)	! block 40
	addi	sp, sp, 40	! block 40
	jal	zero, beq_cont.22347
beq_else.22346:
	addi	t0, s4, 1	! block 41
	slli	t0, t0, 2	! block 41
	add	t0, s0, t0	! block 41
	lw	a0, 0(t0)	! block 41
	la	tmp, l.17693
	flw	f0, 0(tmp)	! block 41
	finv	f0, f0	! block 41
	fmul	f8, f1, f0	! block 41
	subi	sp, sp, 40	! block 41
	sw	ra, 0(sp)	! block 41
	jal	ra, trace_diffuse_ray.2871	! block 41
	lw	ra, 0(sp)	! block 41
	addi	sp, sp, 40	! block 41
beq_cont.22347:
	subi	t0, s4, 2	! block 42
	mv	t3, s0	! block 42
	mv	t2, s5	! block 42
	mv	t1, s6	! block 42
	mv	s0, t3	! block 42
	mv	s5, t2	! block 42
	mv	s6, t1	! block 42
	mv	s4, t0	! block 42
	beq zero, zero, 	loop.18228
	jal	zero, bge_cont.22345
bge_else.22344:
bge_cont.22345:
beq_cont.22343:
	li	t0, 4	! block 45
	bne	s3, t0, beq_else.22348
	jal	zero, beq_cont.22349
beq_else.22348:
	la	t0, dirvecs.2503
	lw	s0, 16(t0)	! block 47
	flw	f0, 0(s2)	! block 47
	la	t0, startp_fast.2498
	fsw	f0, 0(t0)	! block 47
	flw	f0, 4(s2)	! block 47
	la	t0, startp_fast.2498
	fsw	f0, 4(t0)	! block 47
	flw	f0, 8(s2)	! block 47
	la	t0, startp_fast.2498
	fsw	f0, 8(t0)	! block 47
	la	t0, n_objects.2477
	lw	t0, 0(t0)	! block 47
	subi	a1, t0, 1	! block 47
	mv	a0, s2	! block 47
	subi	sp, sp, 40	! block 47
	sw	ra, 0(sp)	! block 47
	jal	ra, setup_startp_constants.2776	! block 47
	lw	ra, 0(sp)	! block 47
	addi	sp, sp, 40	! block 47
	mv	s3, s0	! block 47
	mv	s0, s2	! block 47
	li	s2, 118	! block 47
loop.18266:
	blt	s2, zero, bge_else.22350
	slli	t0, s2, 2	! block 49
	add	t0, s3, t0	! block 49
	lw	t0, 0(t0)	! block 49
	lw	t0, 0(t0)	! block 49
	flw	f0, 0(t0)	! block 49
	flw	f1, 0(s1)	! block 49
	fmul	f0, f0, f1	! block 49
	flw	f1, 4(t0)	! block 49
	flw	f2, 4(s1)	! block 49
	fmul	f1, f1, f2	! block 49
	fadd	f0, f0, f1	! block 49
	flw	f1, 8(t0)	! block 49
	flw	f2, 8(s1)	! block 49
	fmul	f1, f1, f2	! block 49
	fadd	f1, f0, f1	! block 49
	fisneg	t0, f1	! block 49
	bne	t0, zero, beq_else.22352
	slli	t0, s2, 2	! block 51
	add	t0, s3, t0	! block 51
	lw	a0, 0(t0)	! block 51
	la	tmp, l.17830
	flw	f0, 0(tmp)	! block 51
	finv	f0, f0	! block 51
	fmul	f8, f1, f0	! block 51
	subi	sp, sp, 40	! block 51
	sw	ra, 0(sp)	! block 51
	jal	ra, trace_diffuse_ray.2871	! block 51
	lw	ra, 0(sp)	! block 51
	addi	sp, sp, 40	! block 51
	jal	zero, beq_cont.22353
beq_else.22352:
	addi	t0, s2, 1	! block 52
	slli	t0, t0, 2	! block 52
	add	t0, s3, t0	! block 52
	lw	a0, 0(t0)	! block 52
	la	tmp, l.17693
	flw	f0, 0(tmp)	! block 52
	finv	f0, f0	! block 52
	fmul	f8, f1, f0	! block 52
	subi	sp, sp, 40	! block 52
	sw	ra, 0(sp)	! block 52
	jal	ra, trace_diffuse_ray.2871	! block 52
	lw	ra, 0(sp)	! block 52
	addi	sp, sp, 40	! block 52
beq_cont.22353:
	subi	t0, s2, 2	! block 53
	mv	t3, s3	! block 53
	mv	t2, s1	! block 53
	mv	t1, s0	! block 53
	mv	s3, t3	! block 53
	mv	s1, t2	! block 53
	mv	s0, t1	! block 53
	mv	s2, t0	! block 53
	beq zero, zero, 	loop.18266
	jal	zero, bge_cont.22351
bge_else.22350:
bge_cont.22351:
beq_cont.22349:
	slli	t0, s7, 2	! block 56
	add	t0, s8, t0	! block 56
	lw	t0, 0(t0)	! block 56
	la	t1, rgb.2493
	flw	f0, 0(t1)	! block 56
	flw	f1, 0(t0)	! block 56
	la	t1, diffuse_ray.2492
	flw	f2, 0(t1)	! block 56
	fmul	f1, f1, f2	! block 56
	fadd	f0, f0, f1	! block 56
	la	t1, rgb.2493
	fsw	f0, 0(t1)	! block 56
	la	t1, rgb.2493
	flw	f0, 4(t1)	! block 56
	flw	f1, 4(t0)	! block 56
	la	t1, diffuse_ray.2492
	flw	f2, 4(t1)	! block 56
	fmul	f1, f1, f2	! block 56
	fadd	f0, f0, f1	! block 56
	la	t1, rgb.2493
	fsw	f0, 4(t1)	! block 56
	la	t1, rgb.2493
	flw	f0, 8(t1)	! block 56
	flw	f1, 8(t0)	! block 56
	la	t0, diffuse_ray.2492
	flw	f2, 8(t0)	! block 56
	fmul	f1, f1, f2	! block 56
	fadd	f0, f0, f1	! block 56
	la	t0, rgb.2493
	lw	s0, -4(sp)	! block 56
	lw	s1, -8(sp)	! block 56
	lw	s2, -12(sp)	! block 56
	lw	s3, -16(sp)	! block 56
	lw	s4, -20(sp)	! block 56
	lw	s5, -24(sp)	! block 56
	lw	s6, -28(sp)	! block 56
	lw	s7, -32(sp)	! block 56
	lw	s8, -36(sp)	! block 56
	fsw	f0, 8(t0)	! block 56
	ret
calc_diffuse_using_5points.2890:
	slli	t0, a0, 2	! block 1
	add	t0, a1, t0	! block 1
	lw	t0, 0(t0)	! block 1
	lw	t5, 20(t0)	! block 1
	subi	t0, a0, 1	! block 1
	slli	t0, t0, 2	! block 1
	add	t0, a2, t0	! block 1
	lw	t0, 0(t0)	! block 1
	lw	t4, 20(t0)	! block 1
	slli	t0, a0, 2	! block 1
	add	t0, a2, t0	! block 1
	lw	t0, 0(t0)	! block 1
	lw	t3, 20(t0)	! block 1
	addi	t0, a0, 1	! block 1
	slli	t0, t0, 2	! block 1
	add	t0, a2, t0	! block 1
	lw	t0, 0(t0)	! block 1
	lw	t2, 20(t0)	! block 1
	slli	t0, a0, 2	! block 1
	add	t0, a3, t0	! block 1
	lw	t0, 0(t0)	! block 1
	lw	t1, 20(t0)	! block 1
	slli	t0, a4, 2	! block 1
	add	t0, t5, t0	! block 1
	lw	t5, 0(t0)	! block 1
	flw	f0, 0(t5)	! block 1
	la	t0, diffuse_ray.2492
	fsw	f0, 0(t0)	! block 1
	flw	f0, 4(t5)	! block 1
	la	t0, diffuse_ray.2492
	fsw	f0, 4(t0)	! block 1
	flw	f0, 8(t5)	! block 1
	la	t0, diffuse_ray.2492
	fsw	f0, 8(t0)	! block 1
	slli	t0, a4, 2	! block 1
	add	t0, t4, t0	! block 1
	lw	t4, 0(t0)	! block 1
	la	t0, diffuse_ray.2492
	flw	f1, 0(t0)	! block 1
	flw	f0, 0(t4)	! block 1
	fadd	f0, f1, f0	! block 1
	la	t0, diffuse_ray.2492
	fsw	f0, 0(t0)	! block 1
	la	t0, diffuse_ray.2492
	flw	f1, 4(t0)	! block 1
	flw	f0, 4(t4)	! block 1
	fadd	f0, f1, f0	! block 1
	la	t0, diffuse_ray.2492
	fsw	f0, 4(t0)	! block 1
	la	t0, diffuse_ray.2492
	flw	f1, 8(t0)	! block 1
	flw	f0, 8(t4)	! block 1
	fadd	f0, f1, f0	! block 1
	la	t0, diffuse_ray.2492
	fsw	f0, 8(t0)	! block 1
	slli	t0, a4, 2	! block 1
	add	t0, t3, t0	! block 1
	lw	t3, 0(t0)	! block 1
	la	t0, diffuse_ray.2492
	flw	f1, 0(t0)	! block 1
	flw	f0, 0(t3)	! block 1
	fadd	f0, f1, f0	! block 1
	la	t0, diffuse_ray.2492
	fsw	f0, 0(t0)	! block 1
	la	t0, diffuse_ray.2492
	flw	f1, 4(t0)	! block 1
	flw	f0, 4(t3)	! block 1
	fadd	f0, f1, f0	! block 1
	la	t0, diffuse_ray.2492
	fsw	f0, 4(t0)	! block 1
	la	t0, diffuse_ray.2492
	flw	f1, 8(t0)	! block 1
	flw	f0, 8(t3)	! block 1
	fadd	f0, f1, f0	! block 1
	la	t0, diffuse_ray.2492
	fsw	f0, 8(t0)	! block 1
	slli	t0, a4, 2	! block 1
	add	t0, t2, t0	! block 1
	lw	t2, 0(t0)	! block 1
	la	t0, diffuse_ray.2492
	flw	f1, 0(t0)	! block 1
	flw	f0, 0(t2)	! block 1
	fadd	f0, f1, f0	! block 1
	la	t0, diffuse_ray.2492
	fsw	f0, 0(t0)	! block 1
	la	t0, diffuse_ray.2492
	flw	f1, 4(t0)	! block 1
	flw	f0, 4(t2)	! block 1
	fadd	f0, f1, f0	! block 1
	la	t0, diffuse_ray.2492
	fsw	f0, 4(t0)	! block 1
	la	t0, diffuse_ray.2492
	flw	f1, 8(t0)	! block 1
	flw	f0, 8(t2)	! block 1
	fadd	f0, f1, f0	! block 1
	la	t0, diffuse_ray.2492
	fsw	f0, 8(t0)	! block 1
	slli	t0, a4, 2	! block 1
	add	t0, t1, t0	! block 1
	lw	t1, 0(t0)	! block 1
	la	t0, diffuse_ray.2492
	flw	f1, 0(t0)	! block 1
	flw	f0, 0(t1)	! block 1
	fadd	f0, f1, f0	! block 1
	la	t0, diffuse_ray.2492
	fsw	f0, 0(t0)	! block 1
	la	t0, diffuse_ray.2492
	flw	f1, 4(t0)	! block 1
	flw	f0, 4(t1)	! block 1
	fadd	f0, f1, f0	! block 1
	la	t0, diffuse_ray.2492
	fsw	f0, 4(t0)	! block 1
	la	t0, diffuse_ray.2492
	flw	f1, 8(t0)	! block 1
	flw	f0, 8(t1)	! block 1
	fadd	f0, f1, f0	! block 1
	la	t0, diffuse_ray.2492
	fsw	f0, 8(t0)	! block 1
	slli	t0, a0, 2	! block 1
	add	t0, a2, t0	! block 1
	lw	t0, 0(t0)	! block 1
	lw	t1, 16(t0)	! block 1
	slli	t0, a4, 2	! block 1
	add	t0, t1, t0	! block 1
	lw	t1, 0(t0)	! block 1
	la	t0, rgb.2493
	flw	f2, 0(t0)	! block 1
	flw	f1, 0(t1)	! block 1
	la	t0, diffuse_ray.2492
	flw	f0, 0(t0)	! block 1
	fmul	f0, f1, f0	! block 1
	fadd	f0, f2, f0	! block 1
	la	t0, rgb.2493
	fsw	f0, 0(t0)	! block 1
	la	t0, rgb.2493
	flw	f2, 4(t0)	! block 1
	flw	f1, 4(t1)	! block 1
	la	t0, diffuse_ray.2492
	flw	f0, 4(t0)	! block 1
	fmul	f0, f1, f0	! block 1
	fadd	f0, f2, f0	! block 1
	la	t0, rgb.2493
	fsw	f0, 4(t0)	! block 1
	la	t0, rgb.2493
	flw	f2, 8(t0)	! block 1
	flw	f1, 8(t1)	! block 1
	la	t0, diffuse_ray.2492
	flw	f0, 8(t0)	! block 1
	fmul	f0, f1, f0	! block 1
	fadd	f0, f2, f0	! block 1
	la	t0, rgb.2493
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
	fsw	f20, -40(sp)	! block 1
	fsw	f21, -44(sp)	! block 1
	fmv	f21, f9	! block 1
	fmv	f20, f10	! block 1
	mv	s2, a0	! block 1
	mv	s6, a1	! block 1
	mv	s8, a2	! block 1
	fsw	f8, -48(sp)	! block 1
loop.18431:
	blt	s6, zero, bge_else.22354
	la	t0, scan_pitch.2496
	flw	f0, 0(t0)	! block 3
	la	t0, image_center.2495
	lw	t0, 0(t0)	! block 3
	sub	t0, s6, t0	! block 3
	itof	f1, t0	! block 3
	fmul	f2, f0, f1	! block 3
	la	t0, screenx_dir.2499
	flw	f0, 0(t0)	! block 3
	fmul	f1, f0, f2	! block 3
	flw	f0, -48(sp)	! block 3
	fadd	f0, f1, f0	! block 3
	la	t0, ptrace_dirvec.2502
	fsw	f0, 0(t0)	! block 3
	la	t0, screenx_dir.2499
	flw	f0, 4(t0)	! block 3
	fmul	f0, f0, f2	! block 3
	fadd	f0, f0, f21	! block 3
	la	t0, ptrace_dirvec.2502
	fsw	f0, 4(t0)	! block 3
	la	t0, screenx_dir.2499
	flw	f0, 8(t0)	! block 3
	fmul	f0, f0, f2	! block 3
	fadd	f0, f0, f20	! block 3
	la	t0, ptrace_dirvec.2502
	fsw	f0, 8(t0)	! block 3
	la	t0, ptrace_dirvec.2502
	flw	f0, 0(t0)	! block 3
	fsqr	f0, f0	! block 3
	la	t0, ptrace_dirvec.2502
	flw	f1, 4(t0)	! block 3
	fsqr	f1, f1	! block 3
	fadd	f0, f0, f1	! block 3
	la	t0, ptrace_dirvec.2502
	flw	f1, 8(t0)	! block 3
	fsqr	f1, f1	! block 3
	fadd	f0, f0, f1	! block 3
	fsqrt	f1, f0	! block 3
	fiszero	t0, f1	! block 3
	bne	t0, zero, beq_else.22355
	la	tmp, l.15922
	flw	f0, 0(tmp)	! block 5
	finv	f1, f1	! block 5
	fmul	f1, f0, f1	! block 5
	jal	zero, beq_cont.22356
beq_else.22355:
	la	tmp, l.15922
	flw	f1, 0(tmp)	! block 6
beq_cont.22356:
	la	t0, ptrace_dirvec.2502
	flw	f0, 0(t0)	! block 7
	fmul	f0, f0, f1	! block 7
	la	t0, ptrace_dirvec.2502
	fsw	f0, 0(t0)	! block 7
	la	t0, ptrace_dirvec.2502
	flw	f0, 4(t0)	! block 7
	fmul	f0, f0, f1	! block 7
	la	t0, ptrace_dirvec.2502
	fsw	f0, 4(t0)	! block 7
	la	t0, ptrace_dirvec.2502
	flw	f0, 8(t0)	! block 7
	fmul	f0, f0, f1	! block 7
	la	t0, ptrace_dirvec.2502
	fsw	f0, 8(t0)	! block 7
	la	tmp, l.15973
	flw	f0, 0(tmp)	! block 7
	la	t0, rgb.2493
	fsw	f0, 0(t0)	! block 7
	la	t0, rgb.2493
	fsw	f0, 4(t0)	! block 7
	la	t0, rgb.2493
	fsw	f0, 8(t0)	! block 7
	la	t0, viewpoint.2480
	flw	f0, 0(t0)	! block 7
	la	t0, startp.2497
	fsw	f0, 0(t0)	! block 7
	la	t0, viewpoint.2480
	flw	f0, 4(t0)	! block 7
	la	t0, startp.2497
	fsw	f0, 4(t0)	! block 7
	la	t0, viewpoint.2480
	flw	f0, 8(t0)	! block 7
	la	t0, startp.2497
	fsw	f0, 8(t0)	! block 7
	la	tmp, l.15922
	flw	f8, 0(tmp)	! block 7
	slli	t0, s6, 2	! block 7
	add	t0, s2, t0	! block 7
	lw	a2, 0(t0)	! block 7
	la	tmp, l.15973
	flw	f9, 0(tmp)	! block 7
	la	a1, ptrace_dirvec.2502
	mv	a0, zero	! block 7
	subi	sp, sp, 56	! block 7
	sw	ra, 0(sp)	! block 7
	jal	ra, trace_ray.2865	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 56	! block 7
	slli	t0, s6, 2	! block 7
	add	t0, s2, t0	! block 7
	lw	t0, 0(t0)	! block 7
	lw	t1, 0(t0)	! block 7
	la	t0, rgb.2493
	flw	f0, 0(t0)	! block 7
	fsw	f0, 0(t1)	! block 7
	la	t0, rgb.2493
	flw	f0, 4(t0)	! block 7
	fsw	f0, 4(t1)	! block 7
	la	t0, rgb.2493
	flw	f0, 8(t0)	! block 7
	fsw	f0, 8(t1)	! block 7
	slli	t0, s6, 2	! block 7
	add	t0, s2, t0	! block 7
	lw	t0, 0(t0)	! block 7
	lw	t0, 24(t0)	! block 7
	sw	s8, 0(t0)	! block 7
	slli	t0, s6, 2	! block 7
	add	t0, s2, t0	! block 7
	lw	t0, 0(t0)	! block 7
	mv	s5, t0	! block 7
	li	s3, 0	! block 7
loop.18517:
	li	t0, 4	! block 8
	blt	t0, s3, bge_else.22357
	lw	t0, 8(s5)	! block 9
	slli	t1, s3, 2	! block 9
	add	t0, t0, t1	! block 9
	lw	t0, 0(t0)	! block 9
	blt	t0, zero, bge_else.22359
	lw	t0, 12(s5)	! block 11
	slli	t1, s3, 2	! block 11
	add	t0, t0, t1	! block 11
	lw	t0, 0(t0)	! block 11
	bne	t0, zero, beq_else.22361
	jal	zero, beq_cont.22362
beq_else.22361:
	lw	t0, 24(s5)	! block 14
	lw	t0, 0(t0)	! block 14
	la	tmp, l.15973
	flw	f0, 0(tmp)	! block 14
	la	t1, diffuse_ray.2492
	fsw	f0, 0(t1)	! block 14
	la	t1, diffuse_ray.2492
	fsw	f0, 4(t1)	! block 14
	la	t1, diffuse_ray.2492
	fsw	f0, 8(t1)	! block 14
	lw	t2, 28(s5)	! block 14
	lw	t1, 4(s5)	! block 14
	slli	t3, t0, 2	! block 14
	la	t0, dirvecs.2503
	add	t0, t0, t3	! block 14
	lw	s0, 0(t0)	! block 14
	slli	t0, s3, 2	! block 14
	add	t0, t2, t0	! block 14
	lw	s4, 0(t0)	! block 14
	slli	t0, s3, 2	! block 14
	add	t0, t1, t0	! block 14
	lw	s1, 0(t0)	! block 14
	flw	f0, 0(s1)	! block 14
	la	t0, startp_fast.2498
	fsw	f0, 0(t0)	! block 14
	flw	f0, 4(s1)	! block 14
	la	t0, startp_fast.2498
	fsw	f0, 4(t0)	! block 14
	flw	f0, 8(s1)	! block 14
	la	t0, startp_fast.2498
	fsw	f0, 8(t0)	! block 14
	la	t0, n_objects.2477
	lw	t0, 0(t0)	! block 14
	subi	a1, t0, 1	! block 14
	mv	a0, s1	! block 14
	subi	sp, sp, 56	! block 14
	sw	ra, 0(sp)	! block 14
	jal	ra, setup_startp_constants.2776	! block 14
	lw	ra, 0(sp)	! block 14
	addi	sp, sp, 56	! block 14
	mv	s7, s1	! block 14
	li	s1, 118	! block 14
loop.18550:
	blt	s1, zero, bge_else.22363
	slli	t0, s1, 2	! block 16
	add	t0, s0, t0	! block 16
	lw	t0, 0(t0)	! block 16
	lw	t0, 0(t0)	! block 16
	flw	f0, 0(t0)	! block 16
	flw	f1, 0(s4)	! block 16
	fmul	f0, f0, f1	! block 16
	flw	f1, 4(t0)	! block 16
	flw	f2, 4(s4)	! block 16
	fmul	f1, f1, f2	! block 16
	fadd	f0, f0, f1	! block 16
	flw	f1, 8(t0)	! block 16
	flw	f2, 8(s4)	! block 16
	fmul	f1, f1, f2	! block 16
	fadd	f1, f0, f1	! block 16
	fisneg	t0, f1	! block 16
	bne	t0, zero, beq_else.22365
	slli	t0, s1, 2	! block 18
	add	t0, s0, t0	! block 18
	lw	a0, 0(t0)	! block 18
	la	tmp, l.17830
	flw	f0, 0(tmp)	! block 18
	finv	f0, f0	! block 18
	fmul	f8, f1, f0	! block 18
	subi	sp, sp, 56	! block 18
	sw	ra, 0(sp)	! block 18
	jal	ra, trace_diffuse_ray.2871	! block 18
	lw	ra, 0(sp)	! block 18
	addi	sp, sp, 56	! block 18
	jal	zero, beq_cont.22366
beq_else.22365:
	addi	t0, s1, 1	! block 19
	slli	t0, t0, 2	! block 19
	add	t0, s0, t0	! block 19
	lw	a0, 0(t0)	! block 19
	la	tmp, l.17693
	flw	f0, 0(tmp)	! block 19
	finv	f0, f0	! block 19
	fmul	f8, f1, f0	! block 19
	subi	sp, sp, 56	! block 19
	sw	ra, 0(sp)	! block 19
	jal	ra, trace_diffuse_ray.2871	! block 19
	lw	ra, 0(sp)	! block 19
	addi	sp, sp, 56	! block 19
beq_cont.22366:
	subi	t0, s1, 2	! block 20
	mv	t3, s0	! block 20
	mv	t2, s4	! block 20
	mv	t1, s7	! block 20
	mv	s0, t3	! block 20
	mv	s4, t2	! block 20
	mv	s7, t1	! block 20
	mv	s1, t0	! block 20
	beq zero, zero, 	loop.18550
	jal	zero, bge_cont.22364
bge_else.22363:
bge_cont.22364:
	lw	t0, 20(s5)	! block 22
	slli	t1, s3, 2	! block 22
	add	t0, t0, t1	! block 22
	lw	t0, 0(t0)	! block 22
	la	t1, diffuse_ray.2492
	flw	f0, 0(t1)	! block 22
	fsw	f0, 0(t0)	! block 22
	la	t1, diffuse_ray.2492
	flw	f0, 4(t1)	! block 22
	fsw	f0, 4(t0)	! block 22
	la	t1, diffuse_ray.2492
	flw	f0, 8(t1)	! block 22
	fsw	f0, 8(t0)	! block 22
beq_cont.22362:
	addi	t0, s3, 1	! block 23
	mv	t1, s5	! block 23
	mv	s5, t1	! block 23
	mv	s3, t0	! block 23
	beq zero, zero, 	loop.18517
	jal	zero, bge_cont.22360
bge_else.22359:
bge_cont.22360:
	jal	zero, bge_cont.22358
bge_else.22357:
bge_cont.22358:
	subi	t1, s6, 1	! block 26
	addi	t0, s8, 1	! block 26
	li	t2, 5	! block 26
	blt	t0, t2, bge_else.22367
	subi	t0, t0, 5	! block 27
	jal	zero, bge_cont.22368
bge_else.22367:
bge_cont.22368:
	mv	t2, s2	! block 29
	flw	f0, -48(sp)	! block 29
	mv	s2, t2	! block 29
	mv	s6, t1	! block 29
	mv	s8, t0	! block 29
	fsw	f0, -48(sp)	! block 29
	beq zero, zero, 	loop.18431
bge_else.22354:
	lw	s0, -4(sp)	! block 4
	lw	s1, -8(sp)	! block 4
	lw	s2, -12(sp)	! block 4
	lw	s3, -16(sp)	! block 4
	lw	s4, -20(sp)	! block 4
	lw	s5, -24(sp)	! block 4
	lw	s6, -28(sp)	! block 4
	lw	s7, -32(sp)	! block 4
	lw	s8, -36(sp)	! block 4
	flw	f20, -40(sp)	! block 4
	flw	f21, -44(sp)	! block 4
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
	mv	s4, a0	! block 1
	mv	s6, a1	! block 1
	mv	s9, a2	! block 1
	mv	s0, a3	! block 1
	mv	s10, a4	! block 1
	mv	s8, a5	! block 1
loop.18588:
	la	t0, image_size.2494
	lw	t0, 0(t0)	! block 2
	blt	s4, t0, bge_else.22369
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
bge_else.22369:
	slli	t0, s4, 2	! block 4
	add	t0, s0, t0	! block 4
	lw	t0, 0(t0)	! block 4
	lw	t1, 0(t0)	! block 4
	flw	f0, 0(t1)	! block 4
	la	t0, rgb.2493
	fsw	f0, 0(t0)	! block 4
	flw	f0, 4(t1)	! block 4
	la	t0, rgb.2493
	fsw	f0, 4(t0)	! block 4
	flw	f0, 8(t1)	! block 4
	la	t0, rgb.2493
	fsw	f0, 8(t0)	! block 4
	la	t0, image_size.2494
	lw	t0, 4(t0)	! block 4
	addi	t1, s6, 1	! block 4
	blt	t1, t0, bge_else.22370
	li	t0, 0	! block 5
	jal	zero, bge_cont.22371
bge_else.22370:
	blt	zero, s6, bge_else.22372
	li	t0, 0	! block 7
	jal	zero, bge_cont.22373
bge_else.22372:
	la	t0, image_size.2494
	lw	t0, 0(t0)	! block 8
	addi	t1, s4, 1	! block 8
	blt	t1, t0, bge_else.22374
	li	t0, 0	! block 9
	jal	zero, bge_cont.22375
bge_else.22374:
	blt	zero, s4, bge_else.22376
	li	t0, 0	! block 11
	jal	zero, bge_cont.22377
bge_else.22376:
	li	t0, 1	! block 12
bge_cont.22377:
bge_cont.22375:
bge_cont.22373:
bge_cont.22371:
	bne	t0, zero, beq_else.22378
	slli	t0, s4, 2	! block 17
	add	t0, s0, t0	! block 17
	lw	t0, 0(t0)	! block 17
	mv	s2, t0	! block 17
	li	s1, 0	! block 17
loop.18682:
	li	t0, 4	! block 19
	blt	t0, s1, bge_else.22380
	lw	t0, 8(s2)	! block 20
	slli	t1, s1, 2	! block 20
	add	t0, t0, t1	! block 20
	lw	t0, 0(t0)	! block 20
	blt	t0, zero, bge_else.22382
	lw	t0, 12(s2)	! block 22
	slli	t1, s1, 2	! block 22
	add	t0, t0, t1	! block 22
	lw	t0, 0(t0)	! block 22
	bne	t0, zero, beq_else.22384
	jal	zero, beq_cont.22385
beq_else.22384:
	mv	a0, s2	! block 25
	mv	a1, s1	! block 25
	subi	sp, sp, 48	! block 25
	sw	ra, 0(sp)	! block 25
	jal	ra, calc_diffuse_using_1point.2887	! block 25
	lw	ra, 0(sp)	! block 25
	addi	sp, sp, 48	! block 25
beq_cont.22385:
	addi	t0, s1, 1	! block 26
	mv	t1, s2	! block 26
	mv	s2, t1	! block 26
	mv	s1, t0	! block 26
	beq zero, zero, 	loop.18682
	jal	zero, bge_cont.22383
bge_else.22382:
bge_cont.22383:
	jal	zero, bge_cont.22381
bge_else.22380:
bge_cont.22381:
	jal	zero, beq_cont.22379
beq_else.22378:
	mv	s5, s4	! block 18
	sw	s6, -48(sp)	! block 18
	mv	s3, s9	! block 18
	mv	s1, s0	! block 18
	mv	s7, s10	! block 18
	li	s2, 0	! block 18
loop.18608:
	slli	t0, s5, 2	! block 30
	add	t0, s1, t0	! block 30
	lw	t0, 0(t0)	! block 30
	li	t1, 4	! block 30
	sw	t1, -52(sp)	! block 30
	lw	t1, -52(sp)	! block 30
	blt	t1, s2, bge_else.22386
	lw	t1, 8(t0)	! block 31
	slli	t2, s2, 2	! block 31
	add	t1, t1, t2	! block 31
	lw	t1, 0(t1)	! block 31
	blt	t1, zero, bge_else.22388
	lw	t1, 8(t0)	! block 33
	slli	t2, s2, 2	! block 33
	add	t1, t1, t2	! block 33
	lw	t2, 0(t1)	! block 33
	slli	t1, s5, 2	! block 33
	add	t1, s3, t1	! block 33
	lw	t1, 0(t1)	! block 33
	lw	t1, 8(t1)	! block 33
	slli	t3, s2, 2	! block 33
	add	t1, t1, t3	! block 33
	lw	t1, 0(t1)	! block 33
	bne	t1, t2, beq_else.22390
	slli	t1, s5, 2	! block 35
	add	t1, s7, t1	! block 35
	lw	t1, 0(t1)	! block 35
	lw	t1, 8(t1)	! block 35
	slli	t3, s2, 2	! block 35
	add	t1, t1, t3	! block 35
	lw	t1, 0(t1)	! block 35
	bne	t1, t2, beq_else.22392
	subi	t1, s5, 1	! block 37
	slli	t1, t1, 2	! block 37
	add	t1, s1, t1	! block 37
	lw	t1, 0(t1)	! block 37
	lw	t1, 8(t1)	! block 37
	slli	t3, s2, 2	! block 37
	add	t1, t1, t3	! block 37
	lw	t1, 0(t1)	! block 37
	bne	t1, t2, beq_else.22394
	addi	t1, s5, 1	! block 39
	slli	t1, t1, 2	! block 39
	add	t1, s1, t1	! block 39
	lw	t1, 0(t1)	! block 39
	lw	t1, 8(t1)	! block 39
	slli	t3, s2, 2	! block 39
	add	t1, t1, t3	! block 39
	lw	t1, 0(t1)	! block 39
	bne	t1, t2, beq_else.22396
	li	t1, 1	! block 41
	jal	zero, beq_cont.22397
beq_else.22396:
	li	t1, 0	! block 42
beq_cont.22397:
	jal	zero, beq_cont.22395
beq_else.22394:
	li	t1, 0	! block 40
beq_cont.22395:
	jal	zero, beq_cont.22393
beq_else.22392:
	li	t1, 0	! block 38
beq_cont.22393:
	jal	zero, beq_cont.22391
beq_else.22390:
	li	t1, 0	! block 36
beq_cont.22391:
	bne	t1, zero, beq_else.22398
	mv	s1, t0	! block 47
loop.18632:
	lw	t0, -52(sp)	! block 49
	blt	t0, s2, bge_else.22400
	lw	t0, 8(s1)	! block 50
	slli	t1, s2, 2	! block 50
	add	t0, t0, t1	! block 50
	lw	t0, 0(t0)	! block 50
	blt	t0, zero, bge_else.22402
	lw	t0, 12(s1)	! block 52
	slli	t1, s2, 2	! block 52
	add	t0, t0, t1	! block 52
	lw	t0, 0(t0)	! block 52
	bne	t0, zero, beq_else.22404
	jal	zero, beq_cont.22405
beq_else.22404:
	lw	t0, 20(s1)	! block 55
	lw	t2, 28(s1)	! block 55
	lw	t3, 4(s1)	! block 55
	lw	s3, 16(s1)	! block 55
	slli	t1, s2, 2	! block 55
	add	t0, t0, t1	! block 55
	lw	t0, 0(t0)	! block 55
	flw	f0, 0(t0)	! block 55
	la	t1, diffuse_ray.2492
	fsw	f0, 0(t1)	! block 55
	flw	f0, 4(t0)	! block 55
	la	t1, diffuse_ray.2492
	fsw	f0, 4(t1)	! block 55
	flw	f0, 8(t0)	! block 55
	la	t0, diffuse_ray.2492
	fsw	f0, 8(t0)	! block 55
	lw	t0, 24(s1)	! block 55
	lw	a0, 0(t0)	! block 55
	slli	t0, s2, 2	! block 55
	add	t0, t2, t0	! block 55
	lw	a1, 0(t0)	! block 55
	slli	t0, s2, 2	! block 55
	add	t0, t3, t0	! block 55
	lw	a2, 0(t0)	! block 55
	subi	sp, sp, 56	! block 55
	sw	ra, 0(sp)	! block 55
	jal	ra, trace_diffuse_ray_80percent.2883	! block 55
	lw	ra, 0(sp)	! block 55
	addi	sp, sp, 56	! block 55
	slli	t0, s2, 2	! block 55
	add	t0, s3, t0	! block 55
	lw	t0, 0(t0)	! block 55
	la	t1, rgb.2493
	flw	f0, 0(t1)	! block 55
	flw	f1, 0(t0)	! block 55
	la	t1, diffuse_ray.2492
	flw	f2, 0(t1)	! block 55
	fmul	f1, f1, f2	! block 55
	fadd	f0, f0, f1	! block 55
	la	t1, rgb.2493
	fsw	f0, 0(t1)	! block 55
	la	t1, rgb.2493
	flw	f0, 4(t1)	! block 55
	flw	f1, 4(t0)	! block 55
	la	t1, diffuse_ray.2492
	flw	f2, 4(t1)	! block 55
	fmul	f1, f1, f2	! block 55
	fadd	f0, f0, f1	! block 55
	la	t1, rgb.2493
	fsw	f0, 4(t1)	! block 55
	la	t1, rgb.2493
	flw	f0, 8(t1)	! block 55
	flw	f1, 8(t0)	! block 55
	la	t0, diffuse_ray.2492
	flw	f2, 8(t0)	! block 55
	fmul	f1, f1, f2	! block 55
	fadd	f0, f0, f1	! block 55
	la	t0, rgb.2493
	fsw	f0, 8(t0)	! block 55
beq_cont.22405:
	addi	t0, s2, 1	! block 56
	mv	t1, s1	! block 56
	mv	s1, t1	! block 56
	mv	s2, t0	! block 56
	beq zero, zero, 	loop.18632
	jal	zero, bge_cont.22403
bge_else.22402:
bge_cont.22403:
	jal	zero, bge_cont.22401
bge_else.22400:
bge_cont.22401:
	jal	zero, beq_cont.22399
beq_else.22398:
	lw	t0, 12(t0)	! block 48
	slli	t1, s2, 2	! block 48
	add	t0, t0, t1	! block 48
	lw	t0, 0(t0)	! block 48
	bne	t0, zero, beq_else.22406
	jal	zero, beq_cont.22407
beq_else.22406:
	mv	a0, s5	! block 61
	mv	a1, s3	! block 61
	mv	a2, s1	! block 61
	mv	a3, s7	! block 61
	mv	a4, s2	! block 61
	subi	sp, sp, 56	! block 61
	sw	ra, 0(sp)	! block 61
	jal	ra, calc_diffuse_using_5points.2890	! block 61
	lw	ra, 0(sp)	! block 61
	addi	sp, sp, 56	! block 61
beq_cont.22407:
	addi	t0, s2, 1	! block 62
	mv	t4, s5	! block 62
	lw	t5, -48(sp)	! block 62
	mv	t3, s3	! block 62
	mv	t2, s1	! block 62
	mv	t1, s7	! block 62
	mv	s5, t4	! block 62
	sw	t5, -48(sp)	! block 62
	mv	s3, t3	! block 62
	mv	s1, t2	! block 62
	mv	s7, t1	! block 62
	mv	s2, t0	! block 62
	beq zero, zero, 	loop.18608
beq_cont.22399:
	jal	zero, bge_cont.22389
bge_else.22388:
bge_cont.22389:
	jal	zero, bge_cont.22387
bge_else.22386:
bge_cont.22387:
beq_cont.22379:
	li	t0, 3	! block 67
	bne	s8, t0, beq_else.22408
	la	t0, rgb.2493
	flw	f0, 0(t0)	! block 68
	ftoi	t1, f0	! block 68
	li	t0, 255	! block 68
	blt	t0, t1, bge_else.22410
	blt	t1, zero, bge_else.22412
	jal	zero, bge_cont.22413
bge_else.22412:
	li	t1, 0	! block 73
bge_cont.22413:
	jal	zero, bge_cont.22411
bge_else.22410:
	li	t1, 255	! block 71
bge_cont.22411:
	li	t2, 0	! block 75
	li	t0, 0	! block 75
loop.18697:
	li	t3, 100	! block 76
	blt	t1, t3, bge_else.22414
	addi	t2, t2, 1	! block 77
	subi	t1, t1, 100	! block 77
	li	t0, 1	! block 77
	beq zero, zero, 	loop.18697
	jal	zero, bge_cont.22415
bge_else.22414:
	blt	zero, t2, bge_else.22416
	jal	zero, bge_cont.22417
bge_else.22416:
	addi	t2, t2, 48	! block 80
	print_char	t2	! block 80
bge_cont.22417:
	li	t2, 0	! block 81
loop.18698:
	li	t3, 10	! block 82
	blt	t1, t3, bge_else.22418
	addi	t2, t2, 1	! block 83
	subi	t1, t1, 10	! block 83
	beq zero, zero, 	loop.18698
	jal	zero, bge_cont.22419
bge_else.22418:
	bne	t0, zero, beq_else.22420
	blt	zero, t2, bge_else.22422
	jal	zero, bge_cont.22423
bge_else.22422:
	addi	t0, t2, 48	! block 88
	print_char	t0	! block 88
bge_cont.22423:
	jal	zero, beq_cont.22421
beq_else.22420:
	addi	t0, t2, 48	! block 86
	print_char	t0	! block 86
beq_cont.22421:
	addi	t0, t1, 48	! block 90
	print_char	t0	! block 90
bge_cont.22419:
bge_cont.22415:
	li	t0, 32	! block 94
	print_char	t0	! block 94
	la	t0, rgb.2493
	flw	f0, 4(t0)	! block 94
	ftoi	t1, f0	! block 94
	li	t0, 255	! block 94
	blt	t0, t1, bge_else.22424
	blt	t1, zero, bge_else.22426
	jal	zero, bge_cont.22427
bge_else.22426:
	li	t1, 0	! block 98
bge_cont.22427:
	jal	zero, bge_cont.22425
bge_else.22424:
	li	t1, 255	! block 96
bge_cont.22425:
	li	t2, 0	! block 100
	li	t0, 0	! block 100
loop.18707:
	li	t3, 100	! block 101
	blt	t1, t3, bge_else.22428
	addi	t2, t2, 1	! block 102
	subi	t1, t1, 100	! block 102
	li	t0, 1	! block 102
	beq zero, zero, 	loop.18707
	jal	zero, bge_cont.22429
bge_else.22428:
	blt	zero, t2, bge_else.22430
	jal	zero, bge_cont.22431
bge_else.22430:
	addi	t2, t2, 48	! block 105
	print_char	t2	! block 105
bge_cont.22431:
	li	t2, 0	! block 106
loop.18708:
	li	t3, 10	! block 107
	blt	t1, t3, bge_else.22432
	addi	t2, t2, 1	! block 108
	subi	t1, t1, 10	! block 108
	beq zero, zero, 	loop.18708
	jal	zero, bge_cont.22433
bge_else.22432:
	bne	t0, zero, beq_else.22434
	blt	zero, t2, bge_else.22436
	jal	zero, bge_cont.22437
bge_else.22436:
	addi	t0, t2, 48	! block 113
	print_char	t0	! block 113
bge_cont.22437:
	jal	zero, beq_cont.22435
beq_else.22434:
	addi	t0, t2, 48	! block 111
	print_char	t0	! block 111
beq_cont.22435:
	addi	t0, t1, 48	! block 115
	print_char	t0	! block 115
bge_cont.22433:
bge_cont.22429:
	li	t0, 32	! block 119
	print_char	t0	! block 119
	la	t0, rgb.2493
	flw	f0, 8(t0)	! block 119
	ftoi	t1, f0	! block 119
	li	t0, 255	! block 119
	blt	t0, t1, bge_else.22438
	blt	t1, zero, bge_else.22440
	jal	zero, bge_cont.22441
bge_else.22440:
	li	t1, 0	! block 123
bge_cont.22441:
	jal	zero, bge_cont.22439
bge_else.22438:
	li	t1, 255	! block 121
bge_cont.22439:
	li	t2, 0	! block 125
	li	t0, 0	! block 125
loop.18717:
	li	t3, 100	! block 126
	blt	t1, t3, bge_else.22442
	addi	t2, t2, 1	! block 127
	subi	t1, t1, 100	! block 127
	li	t0, 1	! block 127
	beq zero, zero, 	loop.18717
	jal	zero, bge_cont.22443
bge_else.22442:
	blt	zero, t2, bge_else.22444
	jal	zero, bge_cont.22445
bge_else.22444:
	addi	t2, t2, 48	! block 130
	print_char	t2	! block 130
bge_cont.22445:
	li	t2, 0	! block 131
loop.18718:
	li	t3, 10	! block 132
	blt	t1, t3, bge_else.22446
	addi	t2, t2, 1	! block 133
	subi	t1, t1, 10	! block 133
	beq zero, zero, 	loop.18718
	jal	zero, bge_cont.22447
bge_else.22446:
	bne	t0, zero, beq_else.22448
	blt	zero, t2, bge_else.22450
	jal	zero, bge_cont.22451
bge_else.22450:
	addi	t0, t2, 48	! block 138
	print_char	t0	! block 138
bge_cont.22451:
	jal	zero, beq_cont.22449
beq_else.22448:
	addi	t0, t2, 48	! block 136
	print_char	t0	! block 136
beq_cont.22449:
	addi	t0, t1, 48	! block 140
	print_char	t0	! block 140
bge_cont.22447:
bge_cont.22443:
	li	t0, 10	! block 144
	print_char	t0	! block 144
	jal	zero, beq_cont.22409
beq_else.22408:
	la	t0, rgb.2493
	flw	f0, 0(t0)	! block 69
	ftoi	t0, f0	! block 69
	li	t1, 255	! block 69
	blt	t1, t0, bge_else.22452
	blt	t0, zero, bge_else.22454
	jal	zero, bge_cont.22455
bge_else.22454:
	li	t0, 0	! block 148
bge_cont.22455:
	jal	zero, bge_cont.22453
bge_else.22452:
	li	t0, 255	! block 146
bge_cont.22453:
	print_char	t0	! block 150
	la	t0, rgb.2493
	flw	f0, 4(t0)	! block 150
	ftoi	t0, f0	! block 150
	li	t1, 255	! block 150
	blt	t1, t0, bge_else.22456
	blt	t0, zero, bge_else.22458
	jal	zero, bge_cont.22459
bge_else.22458:
	li	t0, 0	! block 154
bge_cont.22459:
	jal	zero, bge_cont.22457
bge_else.22456:
	li	t0, 255	! block 152
bge_cont.22457:
	print_char	t0	! block 156
	la	t0, rgb.2493
	flw	f0, 8(t0)	! block 156
	ftoi	t0, f0	! block 156
	li	t1, 255	! block 156
	blt	t1, t0, bge_else.22460
	blt	t0, zero, bge_else.22462
	jal	zero, bge_cont.22463
bge_else.22462:
	li	t0, 0	! block 160
bge_cont.22463:
	jal	zero, bge_cont.22461
bge_else.22460:
	li	t0, 255	! block 158
bge_cont.22461:
	print_char	t0	! block 162
beq_cont.22409:
	addi	t5, s4, 1	! block 163
	mv	t4, s6	! block 163
	mv	t3, s9	! block 163
	mv	t2, s0	! block 163
	mv	t1, s10	! block 163
	mv	t0, s8	! block 163
	mv	s4, t5	! block 163
	mv	s6, t4	! block 163
	mv	s9, t3	! block 163
	mv	s0, t2	! block 163
	mv	s10, t1	! block 163
	mv	s8, t0	! block 163
	beq zero, zero, 	loop.18588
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
	la	tmp, l.15973
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	mv	s5, a0	! block 1
	li	a0, 3	! block 1
	la	tmp, l.15973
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
	la	tmp, l.15973
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	sw	a0, 4(s3)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.15973
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	sw	a0, 8(s3)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.15973
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	sw	a0, 12(s3)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.15973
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
	la	tmp, l.15973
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
	la	tmp, l.15973
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	sw	a0, 4(s2)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.15973
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	sw	a0, 8(s2)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.15973
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	sw	a0, 12(s2)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.15973
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	sw	a0, 16(s2)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.15973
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
	la	tmp, l.15973
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	sw	a0, 4(s1)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.15973
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	sw	a0, 8(s1)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.15973
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	sw	a0, 12(s1)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.15973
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
	la	tmp, l.15973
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
	la	tmp, l.15973
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	sw	a0, 4(s0)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.15973
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	sw	a0, 8(s0)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.15973
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	sw	a0, 12(s0)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.15973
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
	fsw	f20, -16(sp)	! block 1
	fsw	f21, -20(sp)	! block 1
	mv	s2, a0	! block 1
	fsw	f10, -24(sp)	! block 1
	fsw	f11, -28(sp)	! block 1
	mv	s1, a1	! block 1
	mv	s0, a2	! block 1
loop.18812:
	li	t0, 5	! block 2
	blt	s2, t0, bge_else.22464
	fsqr	f0, f8	! block 3
	fsqr	f1, f9	! block 3
	fadd	f0, f0, f1	! block 3
	la	tmp, l.15922
	flw	f1, 0(tmp)	! block 3
	fadd	f0, f0, f1	! block 3
	fsqrt	f1, f0	! block 3
	finv	f0, f1	! block 3
	fmul	f4, f8, f0	! block 3
	finv	f0, f1	! block 3
	fmul	f3, f9, f0	! block 3
	la	tmp, l.15922
	flw	f0, 0(tmp)	! block 3
	finv	f1, f1	! block 3
	fmul	f5, f0, f1	! block 3
	slli	t1, s1, 2	! block 3
	la	t0, dirvecs.2503
	add	t0, t0, t1	! block 3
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
	flw	f20, -16(sp)	! block 3
	flw	f21, -20(sp)	! block 3
	fsw	f3, 8(t0)	! block 3
	ret
bge_else.22464:
	fmul	f0, f9, f9	! block 4
	la	tmp, l.17536
	flw	f1, 0(tmp)	! block 4
	fadd	f0, f0, f1	! block 4
	fsqrt	f0, f0	! block 4
	fsw	f0, -32(sp)	! block 4
	la	tmp, l.15922
	flw	f3, 0(tmp)	! block 4
	flw	f0, -32(sp)	! block 4
	finv	f0, f0	! block 4
	fmul	f1, f3, f0	! block 4
	la	tmp, l.15973
	flw	f2, 0(tmp)	! block 4
	fless	t0, f2, f1	! block 4
	bne	t0, zero, beq_else.22465
	fneg	f0, f1	! block 5
	la	tmp, l.15940
	flw	f1, 0(tmp)	! block 5
	fless	t0, f0, f1	! block 5
	bne	t0, zero, beq_else.22467
	la	tmp, l.15921
	flw	f4, 0(tmp)	! block 7
	finv	f0, f0	! block 7
	fmul	f0, f3, f0	! block 7
	fmul	f1, f0, f0	! block 7
	fmul	f3, f0, f1	! block 7
	fmul	f5, f1, f3	! block 7
	fmul	f6, f1, f5	! block 7
	fmul	f7, f1, f6	! block 7
	la	tmp, l.15944
	flw	f1, 0(tmp)	! block 7
	finv	f1, f1	! block 7
	fmul	f1, f3, f1	! block 7
	fsub	f0, f0, f1	! block 7
	la	tmp, l.15946
	flw	f1, 0(tmp)	! block 7
	finv	f1, f1	! block 7
	fmul	f1, f5, f1	! block 7
	fadd	f0, f0, f1	! block 7
	la	tmp, l.15948
	flw	f1, 0(tmp)	! block 7
	finv	f1, f1	! block 7
	fmul	f1, f6, f1	! block 7
	fsub	f0, f0, f1	! block 7
	la	tmp, l.15950
	flw	f1, 0(tmp)	! block 7
	finv	f1, f1	! block 7
	fmul	f1, f7, f1	! block 7
	fadd	f0, f0, f1	! block 7
	fsub	f0, f4, f0	! block 7
	jal	zero, beq_cont.22468
beq_else.22467:
	la	tmp, l.15942
	flw	f1, 0(tmp)	! block 8
	fless	t0, f0, f1	! block 8
	bne	t0, zero, beq_else.22469
	la	tmp, l.15911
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
	la	tmp, l.15944
	flw	f1, 0(tmp)	! block 9
	finv	f1, f1	! block 9
	fmul	f1, f3, f1	! block 9
	fsub	f0, f0, f1	! block 9
	la	tmp, l.15946
	flw	f1, 0(tmp)	! block 9
	finv	f1, f1	! block 9
	fmul	f1, f5, f1	! block 9
	fadd	f0, f0, f1	! block 9
	la	tmp, l.15948
	flw	f1, 0(tmp)	! block 9
	finv	f1, f1	! block 9
	fmul	f1, f6, f1	! block 9
	fsub	f0, f0, f1	! block 9
	la	tmp, l.15950
	flw	f1, 0(tmp)	! block 9
	finv	f1, f1	! block 9
	fmul	f1, f7, f1	! block 9
	fadd	f0, f0, f1	! block 9
	fadd	f0, f4, f0	! block 9
	jal	zero, beq_cont.22470
beq_else.22469:
	fmul	f1, f0, f0	! block 10
	fmul	f3, f0, f1	! block 10
	fmul	f4, f1, f3	! block 10
	fmul	f5, f1, f4	! block 10
	fmul	f6, f1, f5	! block 10
	la	tmp, l.15944
	flw	f1, 0(tmp)	! block 10
	finv	f1, f1	! block 10
	fmul	f1, f3, f1	! block 10
	fsub	f0, f0, f1	! block 10
	la	tmp, l.15946
	flw	f1, 0(tmp)	! block 10
	finv	f1, f1	! block 10
	fmul	f1, f4, f1	! block 10
	fadd	f0, f0, f1	! block 10
	la	tmp, l.15948
	flw	f1, 0(tmp)	! block 10
	finv	f1, f1	! block 10
	fmul	f1, f5, f1	! block 10
	fsub	f0, f0, f1	! block 10
	la	tmp, l.15950
	flw	f1, 0(tmp)	! block 10
	finv	f1, f1	! block 10
	fmul	f1, f6, f1	! block 10
	fadd	f0, f0, f1	! block 10
beq_cont.22470:
beq_cont.22468:
	fneg	f1, f0	! block 12
	jal	zero, beq_cont.22466
beq_else.22465:
	la	tmp, l.15940
	flw	f0, 0(tmp)	! block 6
	fless	t0, f1, f0	! block 6
	bne	t0, zero, beq_else.22471
	la	tmp, l.15921
	flw	f4, 0(tmp)	! block 13
	finv	f0, f1	! block 13
	fmul	f0, f3, f0	! block 13
	fmul	f1, f0, f0	! block 13
	fmul	f3, f0, f1	! block 13
	fmul	f5, f1, f3	! block 13
	fmul	f6, f1, f5	! block 13
	fmul	f7, f1, f6	! block 13
	la	tmp, l.15944
	flw	f1, 0(tmp)	! block 13
	finv	f1, f1	! block 13
	fmul	f1, f3, f1	! block 13
	fsub	f0, f0, f1	! block 13
	la	tmp, l.15946
	flw	f1, 0(tmp)	! block 13
	finv	f1, f1	! block 13
	fmul	f1, f5, f1	! block 13
	fadd	f0, f0, f1	! block 13
	la	tmp, l.15948
	flw	f1, 0(tmp)	! block 13
	finv	f1, f1	! block 13
	fmul	f1, f6, f1	! block 13
	fsub	f0, f0, f1	! block 13
	la	tmp, l.15950
	flw	f1, 0(tmp)	! block 13
	finv	f1, f1	! block 13
	fmul	f1, f7, f1	! block 13
	fadd	f0, f0, f1	! block 13
	fsub	f1, f4, f0	! block 13
	jal	zero, beq_cont.22472
beq_else.22471:
	la	tmp, l.15942
	flw	f0, 0(tmp)	! block 14
	fless	t0, f1, f0	! block 14
	bne	t0, zero, beq_else.22473
	la	tmp, l.15911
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
	la	tmp, l.15944
	flw	f1, 0(tmp)	! block 15
	finv	f1, f1	! block 15
	fmul	f1, f3, f1	! block 15
	fsub	f0, f0, f1	! block 15
	la	tmp, l.15946
	flw	f1, 0(tmp)	! block 15
	finv	f1, f1	! block 15
	fmul	f1, f5, f1	! block 15
	fadd	f0, f0, f1	! block 15
	la	tmp, l.15948
	flw	f1, 0(tmp)	! block 15
	finv	f1, f1	! block 15
	fmul	f1, f6, f1	! block 15
	fsub	f0, f0, f1	! block 15
	la	tmp, l.15950
	flw	f1, 0(tmp)	! block 15
	finv	f1, f1	! block 15
	fmul	f1, f7, f1	! block 15
	fadd	f0, f0, f1	! block 15
	fadd	f1, f4, f0	! block 15
	jal	zero, beq_cont.22474
beq_else.22473:
	fmul	f0, f1, f1	! block 16
	fmul	f3, f1, f0	! block 16
	fmul	f4, f0, f3	! block 16
	fmul	f5, f0, f4	! block 16
	fmul	f6, f0, f5	! block 16
	la	tmp, l.15944
	flw	f0, 0(tmp)	! block 16
	finv	f0, f0	! block 16
	fmul	f0, f3, f0	! block 16
	fsub	f0, f1, f0	! block 16
	la	tmp, l.15946
	flw	f1, 0(tmp)	! block 16
	finv	f1, f1	! block 16
	fmul	f1, f4, f1	! block 16
	fadd	f0, f0, f1	! block 16
	la	tmp, l.15948
	flw	f1, 0(tmp)	! block 16
	finv	f1, f1	! block 16
	fmul	f1, f5, f1	! block 16
	fsub	f0, f0, f1	! block 16
	la	tmp, l.15950
	flw	f1, 0(tmp)	! block 16
	finv	f1, f1	! block 16
	fmul	f1, f6, f1	! block 16
	fadd	f1, f0, f1	! block 16
beq_cont.22474:
beq_cont.22472:
beq_cont.22466:
	flw	f0, -24(sp)	! block 19
	fmul	f21, f0, f1	! block 19
	fmv	f8, f21	! block 19
loop.18847:
	fless	t0, f2, f8	! block 20
	bne	t0, zero, beq_else.22475
	la	tmp, l.15975
	flw	f0, 0(tmp)	! block 21
	fadd	f8, f0, f8	! block 21
	beq zero, zero, 	loop.18847
	jal	zero, beq_cont.22476
beq_else.22475:
	la	tmp, l.15975
	flw	f0, 0(tmp)	! block 22
	fless	t0, f0, f8	! block 22
	bne	t0, zero, beq_else.22477
	jal	zero, beq_cont.22478
beq_else.22477:
	fsub	f8, f8, f0	! block 24
	beq zero, zero, 	loop.18847
beq_cont.22478:
beq_cont.22476:
	la	tmp, pi.2507
	flw	f0, 0(tmp)	! block 27
	fless	t0, f8, f0	! block 27
	bne	t0, zero, beq_else.22479
	la	tmp, pi.2507
	flw	f0, 0(tmp)	! block 28
	fsub	f8, f8, f0	! block 28
	la	tmp, l.15921
	flw	f0, 0(tmp)	! block 28
	fless	t0, f8, f0	! block 28
	bne	t0, zero, beq_else.22481
	la	tmp, pi.2507
	flw	f0, 0(tmp)	! block 30
	fsub	f8, f0, f8	! block 30
	subi	sp, sp, 40	! block 30
	sw	ra, 0(sp)	! block 30
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 30
	lw	ra, 0(sp)	! block 30
	addi	sp, sp, 40	! block 30
	jal	zero, beq_cont.22482
beq_else.22481:
	subi	sp, sp, 40	! block 31
	sw	ra, 0(sp)	! block 31
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 31
	lw	ra, 0(sp)	! block 31
	addi	sp, sp, 40	! block 31
beq_cont.22482:
	fneg	f20, f8	! block 32
	jal	zero, beq_cont.22480
beq_else.22479:
	la	tmp, l.15921
	flw	f0, 0(tmp)	! block 29
	fless	t0, f8, f0	! block 29
	bne	t0, zero, beq_else.22483
	la	tmp, pi.2507
	flw	f0, 0(tmp)	! block 33
	fsub	f8, f0, f8	! block 33
	subi	sp, sp, 40	! block 33
	sw	ra, 0(sp)	! block 33
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 33
	lw	ra, 0(sp)	! block 33
	addi	sp, sp, 40	! block 33
	fmv	f20, f8	! block 33
	jal	zero, beq_cont.22484
beq_else.22483:
	subi	sp, sp, 40	! block 34
	sw	ra, 0(sp)	! block 34
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 34
	lw	ra, 0(sp)	! block 34
	addi	sp, sp, 40	! block 34
	fmv	f20, f8	! block 34
beq_cont.22484:
beq_cont.22480:
loop.18863:
	la	tmp, l.15973
	flw	f0, 0(tmp)	! block 37
	fless	t0, f0, f21	! block 37
	bne	t0, zero, beq_else.22485
	la	tmp, l.15975
	flw	f0, 0(tmp)	! block 38
	fadd	f21, f0, f21	! block 38
	beq zero, zero, 	loop.18863
	jal	zero, beq_cont.22486
beq_else.22485:
	la	tmp, l.15975
	flw	f0, 0(tmp)	! block 39
	fless	t0, f0, f21	! block 39
	bne	t0, zero, beq_else.22487
	jal	zero, beq_cont.22488
beq_else.22487:
	fsub	f21, f21, f0	! block 41
	beq zero, zero, 	loop.18863
beq_cont.22488:
beq_cont.22486:
	la	tmp, pi.2507
	flw	f0, 0(tmp)	! block 44
	fless	t0, f21, f0	! block 44
	bne	t0, zero, beq_else.22489
	la	tmp, pi.2507
	flw	f0, 0(tmp)	! block 45
	fsub	f8, f21, f0	! block 45
	la	tmp, l.15921
	flw	f0, 0(tmp)	! block 45
	fless	t0, f8, f0	! block 45
	bne	t0, zero, beq_else.22491
	la	tmp, pi.2507
	flw	f0, 0(tmp)	! block 47
	fsub	f8, f0, f8	! block 47
	subi	sp, sp, 40	! block 47
	sw	ra, 0(sp)	! block 47
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 47
	lw	ra, 0(sp)	! block 47
	addi	sp, sp, 40	! block 47
	fneg	f8, f8	! block 47
	jal	zero, beq_cont.22492
beq_else.22491:
	subi	sp, sp, 40	! block 48
	sw	ra, 0(sp)	! block 48
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 48
	lw	ra, 0(sp)	! block 48
	addi	sp, sp, 40	! block 48
beq_cont.22492:
	fneg	f8, f8	! block 49
	jal	zero, beq_cont.22490
beq_else.22489:
	la	tmp, l.15921
	flw	f0, 0(tmp)	! block 46
	fless	t0, f21, f0	! block 46
	bne	t0, zero, beq_else.22493
	la	tmp, pi.2507
	flw	f0, 0(tmp)	! block 50
	fsub	f8, f0, f21	! block 50
	subi	sp, sp, 40	! block 50
	sw	ra, 0(sp)	! block 50
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 50
	lw	ra, 0(sp)	! block 50
	addi	sp, sp, 40	! block 50
	fneg	f8, f8	! block 50
	jal	zero, beq_cont.22494
beq_else.22493:
	fmv	f8, f21	! block 51
	subi	sp, sp, 40	! block 51
	sw	ra, 0(sp)	! block 51
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 51
	lw	ra, 0(sp)	! block 51
	addi	sp, sp, 40	! block 51
beq_cont.22494:
beq_cont.22490:
	finv	f0, f8	! block 53
	fmul	f1, f20, f0	! block 53
	flw	f0, -32(sp)	! block 53
	fmul	f0, f0, f1	! block 53
	fsw	f0, -36(sp)	! block 53
	addi	s2, s2, 1	! block 53
	flw	f0, -36(sp)	! block 53
	fmul	f0, f0, f0	! block 53
	la	tmp, l.17536
	flw	f1, 0(tmp)	! block 53
	fadd	f0, f0, f1	! block 53
	fsqrt	f0, f0	! block 53
	fsw	f0, -40(sp)	! block 53
	la	tmp, l.15922
	flw	f3, 0(tmp)	! block 53
	flw	f0, -40(sp)	! block 53
	finv	f0, f0	! block 53
	fmul	f1, f3, f0	! block 53
	la	tmp, l.15973
	flw	f2, 0(tmp)	! block 53
	fless	t0, f2, f1	! block 53
	bne	t0, zero, beq_else.22495
	fneg	f0, f1	! block 54
	la	tmp, l.15940
	flw	f1, 0(tmp)	! block 54
	fless	t0, f0, f1	! block 54
	bne	t0, zero, beq_else.22497
	la	tmp, l.15921
	flw	f4, 0(tmp)	! block 56
	finv	f0, f0	! block 56
	fmul	f0, f3, f0	! block 56
	fmul	f1, f0, f0	! block 56
	fmul	f3, f0, f1	! block 56
	fmul	f5, f1, f3	! block 56
	fmul	f6, f1, f5	! block 56
	fmul	f7, f1, f6	! block 56
	la	tmp, l.15944
	flw	f1, 0(tmp)	! block 56
	finv	f1, f1	! block 56
	fmul	f1, f3, f1	! block 56
	fsub	f0, f0, f1	! block 56
	la	tmp, l.15946
	flw	f1, 0(tmp)	! block 56
	finv	f1, f1	! block 56
	fmul	f1, f5, f1	! block 56
	fadd	f0, f0, f1	! block 56
	la	tmp, l.15948
	flw	f1, 0(tmp)	! block 56
	finv	f1, f1	! block 56
	fmul	f1, f6, f1	! block 56
	fsub	f0, f0, f1	! block 56
	la	tmp, l.15950
	flw	f1, 0(tmp)	! block 56
	finv	f1, f1	! block 56
	fmul	f1, f7, f1	! block 56
	fadd	f0, f0, f1	! block 56
	fsub	f0, f4, f0	! block 56
	jal	zero, beq_cont.22498
beq_else.22497:
	la	tmp, l.15942
	flw	f1, 0(tmp)	! block 57
	fless	t0, f0, f1	! block 57
	bne	t0, zero, beq_else.22499
	la	tmp, l.15911
	flw	f4, 0(tmp)	! block 58
	fsub	f1, f0, f3	! block 58
	fadd	f0, f0, f3	! block 58
	finv	f0, f0	! block 58
	fmul	f0, f1, f0	! block 58
	fmul	f1, f0, f0	! block 58
	fmul	f3, f0, f1	! block 58
	fmul	f5, f1, f3	! block 58
	fmul	f6, f1, f5	! block 58
	fmul	f7, f1, f6	! block 58
	la	tmp, l.15944
	flw	f1, 0(tmp)	! block 58
	finv	f1, f1	! block 58
	fmul	f1, f3, f1	! block 58
	fsub	f0, f0, f1	! block 58
	la	tmp, l.15946
	flw	f1, 0(tmp)	! block 58
	finv	f1, f1	! block 58
	fmul	f1, f5, f1	! block 58
	fadd	f0, f0, f1	! block 58
	la	tmp, l.15948
	flw	f1, 0(tmp)	! block 58
	finv	f1, f1	! block 58
	fmul	f1, f6, f1	! block 58
	fsub	f0, f0, f1	! block 58
	la	tmp, l.15950
	flw	f1, 0(tmp)	! block 58
	finv	f1, f1	! block 58
	fmul	f1, f7, f1	! block 58
	fadd	f0, f0, f1	! block 58
	fadd	f0, f4, f0	! block 58
	jal	zero, beq_cont.22500
beq_else.22499:
	fmul	f1, f0, f0	! block 59
	fmul	f3, f0, f1	! block 59
	fmul	f4, f1, f3	! block 59
	fmul	f5, f1, f4	! block 59
	fmul	f6, f1, f5	! block 59
	la	tmp, l.15944
	flw	f1, 0(tmp)	! block 59
	finv	f1, f1	! block 59
	fmul	f1, f3, f1	! block 59
	fsub	f0, f0, f1	! block 59
	la	tmp, l.15946
	flw	f1, 0(tmp)	! block 59
	finv	f1, f1	! block 59
	fmul	f1, f4, f1	! block 59
	fadd	f0, f0, f1	! block 59
	la	tmp, l.15948
	flw	f1, 0(tmp)	! block 59
	finv	f1, f1	! block 59
	fmul	f1, f5, f1	! block 59
	fsub	f0, f0, f1	! block 59
	la	tmp, l.15950
	flw	f1, 0(tmp)	! block 59
	finv	f1, f1	! block 59
	fmul	f1, f6, f1	! block 59
	fadd	f0, f0, f1	! block 59
beq_cont.22500:
beq_cont.22498:
	fneg	f1, f0	! block 61
	jal	zero, beq_cont.22496
beq_else.22495:
	la	tmp, l.15940
	flw	f0, 0(tmp)	! block 55
	fless	t0, f1, f0	! block 55
	bne	t0, zero, beq_else.22501
	la	tmp, l.15921
	flw	f4, 0(tmp)	! block 62
	finv	f0, f1	! block 62
	fmul	f0, f3, f0	! block 62
	fmul	f1, f0, f0	! block 62
	fmul	f3, f0, f1	! block 62
	fmul	f5, f1, f3	! block 62
	fmul	f6, f1, f5	! block 62
	fmul	f7, f1, f6	! block 62
	la	tmp, l.15944
	flw	f1, 0(tmp)	! block 62
	finv	f1, f1	! block 62
	fmul	f1, f3, f1	! block 62
	fsub	f0, f0, f1	! block 62
	la	tmp, l.15946
	flw	f1, 0(tmp)	! block 62
	finv	f1, f1	! block 62
	fmul	f1, f5, f1	! block 62
	fadd	f0, f0, f1	! block 62
	la	tmp, l.15948
	flw	f1, 0(tmp)	! block 62
	finv	f1, f1	! block 62
	fmul	f1, f6, f1	! block 62
	fsub	f0, f0, f1	! block 62
	la	tmp, l.15950
	flw	f1, 0(tmp)	! block 62
	finv	f1, f1	! block 62
	fmul	f1, f7, f1	! block 62
	fadd	f0, f0, f1	! block 62
	fsub	f1, f4, f0	! block 62
	jal	zero, beq_cont.22502
beq_else.22501:
	la	tmp, l.15942
	flw	f0, 0(tmp)	! block 63
	fless	t0, f1, f0	! block 63
	bne	t0, zero, beq_else.22503
	la	tmp, l.15911
	flw	f4, 0(tmp)	! block 64
	fsub	f0, f1, f3	! block 64
	fadd	f1, f3, f1	! block 64
	finv	f1, f1	! block 64
	fmul	f0, f0, f1	! block 64
	fmul	f1, f0, f0	! block 64
	fmul	f3, f0, f1	! block 64
	fmul	f5, f1, f3	! block 64
	fmul	f6, f1, f5	! block 64
	fmul	f7, f1, f6	! block 64
	la	tmp, l.15944
	flw	f1, 0(tmp)	! block 64
	finv	f1, f1	! block 64
	fmul	f1, f3, f1	! block 64
	fsub	f0, f0, f1	! block 64
	la	tmp, l.15946
	flw	f1, 0(tmp)	! block 64
	finv	f1, f1	! block 64
	fmul	f1, f5, f1	! block 64
	fadd	f0, f0, f1	! block 64
	la	tmp, l.15948
	flw	f1, 0(tmp)	! block 64
	finv	f1, f1	! block 64
	fmul	f1, f6, f1	! block 64
	fsub	f0, f0, f1	! block 64
	la	tmp, l.15950
	flw	f1, 0(tmp)	! block 64
	finv	f1, f1	! block 64
	fmul	f1, f7, f1	! block 64
	fadd	f0, f0, f1	! block 64
	fadd	f1, f4, f0	! block 64
	jal	zero, beq_cont.22504
beq_else.22503:
	fmul	f0, f1, f1	! block 65
	fmul	f3, f1, f0	! block 65
	fmul	f4, f0, f3	! block 65
	fmul	f5, f0, f4	! block 65
	fmul	f6, f0, f5	! block 65
	la	tmp, l.15944
	flw	f0, 0(tmp)	! block 65
	finv	f0, f0	! block 65
	fmul	f0, f3, f0	! block 65
	fsub	f0, f1, f0	! block 65
	la	tmp, l.15946
	flw	f1, 0(tmp)	! block 65
	finv	f1, f1	! block 65
	fmul	f1, f4, f1	! block 65
	fadd	f0, f0, f1	! block 65
	la	tmp, l.15948
	flw	f1, 0(tmp)	! block 65
	finv	f1, f1	! block 65
	fmul	f1, f5, f1	! block 65
	fsub	f0, f0, f1	! block 65
	la	tmp, l.15950
	flw	f1, 0(tmp)	! block 65
	finv	f1, f1	! block 65
	fmul	f1, f6, f1	! block 65
	fadd	f1, f0, f1	! block 65
beq_cont.22504:
beq_cont.22502:
beq_cont.22496:
	flw	f0, -28(sp)	! block 68
	fmul	f21, f0, f1	! block 68
	fmv	f8, f21	! block 68
loop.18914:
	fless	t0, f2, f8	! block 69
	bne	t0, zero, beq_else.22505
	la	tmp, l.15975
	flw	f0, 0(tmp)	! block 70
	fadd	f8, f0, f8	! block 70
	beq zero, zero, 	loop.18914
	jal	zero, beq_cont.22506
beq_else.22505:
	la	tmp, l.15975
	flw	f0, 0(tmp)	! block 71
	fless	t0, f0, f8	! block 71
	bne	t0, zero, beq_else.22507
	jal	zero, beq_cont.22508
beq_else.22507:
	fsub	f8, f8, f0	! block 73
	beq zero, zero, 	loop.18914
beq_cont.22508:
beq_cont.22506:
	la	tmp, pi.2507
	flw	f0, 0(tmp)	! block 76
	fless	t0, f8, f0	! block 76
	bne	t0, zero, beq_else.22509
	la	tmp, pi.2507
	flw	f0, 0(tmp)	! block 77
	fsub	f8, f8, f0	! block 77
	la	tmp, l.15921
	flw	f0, 0(tmp)	! block 77
	fless	t0, f8, f0	! block 77
	bne	t0, zero, beq_else.22511
	la	tmp, pi.2507
	flw	f0, 0(tmp)	! block 79
	fsub	f8, f0, f8	! block 79
	subi	sp, sp, 48	! block 79
	sw	ra, 0(sp)	! block 79
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 79
	lw	ra, 0(sp)	! block 79
	addi	sp, sp, 48	! block 79
	jal	zero, beq_cont.22512
beq_else.22511:
	subi	sp, sp, 48	! block 80
	sw	ra, 0(sp)	! block 80
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 80
	lw	ra, 0(sp)	! block 80
	addi	sp, sp, 48	! block 80
beq_cont.22512:
	fneg	f20, f8	! block 81
	jal	zero, beq_cont.22510
beq_else.22509:
	la	tmp, l.15921
	flw	f0, 0(tmp)	! block 78
	fless	t0, f8, f0	! block 78
	bne	t0, zero, beq_else.22513
	la	tmp, pi.2507
	flw	f0, 0(tmp)	! block 82
	fsub	f8, f0, f8	! block 82
	subi	sp, sp, 48	! block 82
	sw	ra, 0(sp)	! block 82
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 82
	lw	ra, 0(sp)	! block 82
	addi	sp, sp, 48	! block 82
	fmv	f20, f8	! block 82
	jal	zero, beq_cont.22514
beq_else.22513:
	subi	sp, sp, 48	! block 83
	sw	ra, 0(sp)	! block 83
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 83
	lw	ra, 0(sp)	! block 83
	addi	sp, sp, 48	! block 83
	fmv	f20, f8	! block 83
beq_cont.22514:
beq_cont.22510:
loop.18930:
	la	tmp, l.15973
	flw	f0, 0(tmp)	! block 86
	fless	t0, f0, f21	! block 86
	bne	t0, zero, beq_else.22515
	la	tmp, l.15975
	flw	f0, 0(tmp)	! block 87
	fadd	f21, f0, f21	! block 87
	beq zero, zero, 	loop.18930
	jal	zero, beq_cont.22516
beq_else.22515:
	la	tmp, l.15975
	flw	f0, 0(tmp)	! block 88
	fless	t0, f0, f21	! block 88
	bne	t0, zero, beq_else.22517
	jal	zero, beq_cont.22518
beq_else.22517:
	fsub	f21, f21, f0	! block 90
	beq zero, zero, 	loop.18930
beq_cont.22518:
beq_cont.22516:
	la	tmp, pi.2507
	flw	f0, 0(tmp)	! block 93
	fless	t0, f21, f0	! block 93
	bne	t0, zero, beq_else.22519
	la	tmp, pi.2507
	flw	f0, 0(tmp)	! block 94
	fsub	f8, f21, f0	! block 94
	la	tmp, l.15921
	flw	f0, 0(tmp)	! block 94
	fless	t0, f8, f0	! block 94
	bne	t0, zero, beq_else.22521
	la	tmp, pi.2507
	flw	f0, 0(tmp)	! block 96
	fsub	f8, f0, f8	! block 96
	subi	sp, sp, 48	! block 96
	sw	ra, 0(sp)	! block 96
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 96
	lw	ra, 0(sp)	! block 96
	addi	sp, sp, 48	! block 96
	fneg	f8, f8	! block 96
	jal	zero, beq_cont.22522
beq_else.22521:
	subi	sp, sp, 48	! block 97
	sw	ra, 0(sp)	! block 97
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 97
	lw	ra, 0(sp)	! block 97
	addi	sp, sp, 48	! block 97
beq_cont.22522:
	fneg	f8, f8	! block 98
	jal	zero, beq_cont.22520
beq_else.22519:
	la	tmp, l.15921
	flw	f0, 0(tmp)	! block 95
	fless	t0, f21, f0	! block 95
	bne	t0, zero, beq_else.22523
	la	tmp, pi.2507
	flw	f0, 0(tmp)	! block 99
	fsub	f8, f0, f21	! block 99
	subi	sp, sp, 48	! block 99
	sw	ra, 0(sp)	! block 99
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 99
	lw	ra, 0(sp)	! block 99
	addi	sp, sp, 48	! block 99
	fneg	f8, f8	! block 99
	jal	zero, beq_cont.22524
beq_else.22523:
	fmv	f8, f21	! block 100
	subi	sp, sp, 48	! block 100
	sw	ra, 0(sp)	! block 100
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 100
	lw	ra, 0(sp)	! block 100
	addi	sp, sp, 48	! block 100
beq_cont.22524:
beq_cont.22520:
	finv	f0, f8	! block 102
	fmul	f1, f20, f0	! block 102
	flw	f0, -40(sp)	! block 102
	fmul	f9, f0, f1	! block 102
	mv	t2, s2	! block 102
	flw	f8, -36(sp)	! block 102
	flw	f0, -24(sp)	! block 102
	flw	f1, -28(sp)	! block 102
	mv	t1, s1	! block 102
	mv	t0, s0	! block 102
	mv	s2, t2	! block 102
	fsw	f0, -24(sp)	! block 102
	fsw	f1, -28(sp)	! block 102
	mv	s1, t1	! block 102
	mv	s0, t0	! block 102
	beq zero, zero, 	loop.18812
calc_dirvec_rows.2982:
	sw	s0, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	sw	s3, -16(sp)	! block 1
	sw	s4, -20(sp)	! block 1
	sw	s5, -24(sp)	! block 1
	fsw	f20, -28(sp)	! block 1
	mv	s2, a0	! block 1
	mv	s1, a1	! block 1
	mv	s0, a2	! block 1
loop.18983:
	blt	s2, zero, bge_else.22525
	itof	f0, s2	! block 3
	la	tmp, l.18984
	flw	f1, 0(tmp)	! block 3
	fmul	f0, f0, f1	! block 3
	la	tmp, l.18985
	flw	f1, 0(tmp)	! block 3
	fsub	f20, f0, f1	! block 3
	li	s3, 4	! block 3
	mv	s4, s1	! block 3
	mv	s5, s0	! block 3
loop.18986:
	blt	s3, zero, bge_else.22526
	itof	f0, s3	! block 6
	la	tmp, l.18984
	flw	f1, 0(tmp)	! block 6
	fmul	f0, f0, f1	! block 6
	la	tmp, l.18985
	flw	f1, 0(tmp)	! block 6
	fsub	f10, f0, f1	! block 6
	la	tmp, l.15973
	flw	f8, 0(tmp)	! block 6
	mv	a0, zero	! block 6
	mv	a1, s4	! block 6
	mv	a2, s5	! block 6
	fmv	f9, f8	! block 6
	fmv	f11, f20	! block 6
	subi	sp, sp, 32	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, calc_dirvec.2969	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 32	! block 6
	itof	f0, s3	! block 6
	la	tmp, l.18984
	flw	f1, 0(tmp)	! block 6
	fmul	f0, f0, f1	! block 6
	la	tmp, l.17536
	flw	f1, 0(tmp)	! block 6
	fadd	f10, f0, f1	! block 6
	la	tmp, l.15973
	flw	f8, 0(tmp)	! block 6
	addi	a2, s5, 2	! block 6
	mv	a0, zero	! block 6
	mv	a1, s4	! block 6
	fmv	f9, f8	! block 6
	fmv	f11, f20	! block 6
	subi	sp, sp, 32	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, calc_dirvec.2969	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 32	! block 6
	subi	t2, s3, 1	! block 6
	addi	t1, s4, 1	! block 6
	li	t0, 5	! block 6
	blt	t1, t0, bge_else.22528
	subi	t1, t1, 5	! block 8
	jal	zero, bge_cont.22529
bge_else.22528:
bge_cont.22529:
	mv	t0, s5	! block 10
	mv	s3, t2	! block 10
	mv	s4, t1	! block 10
	mv	s5, t0	! block 10
	beq zero, zero, 	loop.18986
	jal	zero, bge_cont.22527
bge_else.22526:
bge_cont.22527:
	subi	t2, s2, 1	! block 12
	addi	t1, s1, 2	! block 12
	li	t0, 5	! block 12
	blt	t1, t0, bge_else.22530
	subi	t1, t1, 5	! block 13
	jal	zero, bge_cont.22531
bge_else.22530:
bge_cont.22531:
	addi	t0, s0, 4	! block 15
	mv	s2, t2	! block 15
	mv	s1, t1	! block 15
	mv	s0, t0	! block 15
	beq zero, zero, 	loop.18983
bge_else.22525:
	lw	s0, -4(sp)	! block 4
	lw	s1, -8(sp)	! block 4
	lw	s2, -12(sp)	! block 4
	lw	s3, -16(sp)	! block 4
	lw	s4, -20(sp)	! block 4
	lw	s5, -24(sp)	! block 4
	flw	f20, -28(sp)	! block 4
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
	fsw	f20, -40(sp)	! block 1
	fsw	f21, -44(sp)	! block 1
	fsw	f22, -48(sp)	! block 1
	fsw	f23, -52(sp)	! block 1
	fsw	f24, -56(sp)	! block 1
	slli	s6, a0, 2	! block 1
	la	t0, n_reflections.2506
	lw	s5, 0(t0)	! block 1
	la	tmp, l.15922
	flw	f0, 0(tmp)	! block 1
	lw	t0, 28(a1)	! block 1
	flw	f1, 0(t0)	! block 1
	fsub	f21, f0, f1	! block 1
	la	t0, light.2481
	flw	f0, 0(t0)	! block 1
	fneg	f22, f0	! block 1
	la	t0, light.2481
	flw	f0, 4(t0)	! block 1
	fneg	f23, f0	! block 1
	la	t0, light.2481
	flw	f0, 8(t0)	! block 1
	fneg	f24, f0	! block 1
	addi	s7, s6, 1	! block 1
	la	t0, light.2481
	flw	f20, 0(t0)	! block 1
	li	a0, 3	! block 1
	la	tmp, l.15973
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 64	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 64	! block 1
	mv	s0, a0	! block 1
	la	t0, n_objects.2477
	lw	a0, 0(t0)	! block 1
	mv	a1, s0	! block 1
	subi	sp, sp, 64	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 64	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 8	! block 1
	sw	a0, 4(t0)	! block 1
	sw	s0, 0(t0)	! block 1
	mv	s2, t0	! block 1
	fsw	f20, 0(s0)	! block 1
	fsw	f23, 4(s0)	! block 1
	fsw	f24, 8(s0)	! block 1
	la	t0, n_objects.2477
	lw	t0, 0(t0)	! block 1
	li	s0, 1	! block 1
	subi	t0, t0, 1	! block 1
	mv	s1, s2	! block 1
	mv	s3, t0	! block 1
loop.19033:
	blt	s3, zero, bge_else.22532
	slli	t1, s3, 2	! block 3
	la	t0, objects.2478
	add	t0, t0, t1	! block 3
	lw	a1, 0(t0)	! block 3
	lw	s4, 4(s1)	! block 3
	lw	a0, 0(s1)	! block 3
	lw	t1, 4(a1)	! block 3
	bne	t1, s0, beq_else.22534
	subi	sp, sp, 64	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, setup_rect_table.2762	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 64	! block 5
	slli	t0, s3, 2	! block 5
	add	t0, s4, t0	! block 5
	sw	a0, 0(t0)	! block 5
	jal	zero, beq_cont.22535
beq_else.22534:
	li	t0, 2	! block 6
	bne	t1, t0, beq_else.22536
	subi	sp, sp, 64	! block 7
	sw	ra, 0(sp)	! block 7
	jal	ra, setup_surface_table.2765	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 64	! block 7
	slli	t0, s3, 2	! block 7
	add	t0, s4, t0	! block 7
	sw	a0, 0(t0)	! block 7
	jal	zero, beq_cont.22537
beq_else.22536:
	subi	sp, sp, 64	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, setup_second_table.2768	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 64	! block 8
	slli	t0, s3, 2	! block 8
	add	t0, s4, t0	! block 8
	sw	a0, 0(t0)	! block 8
beq_cont.22537:
beq_cont.22535:
	subi	t0, s3, 1	! block 10
	mv	t1, s1	! block 10
	mv	s1, t1	! block 10
	mv	s3, t0	! block 10
	beq zero, zero, 	loop.19033
	jal	zero, bge_cont.22533
bge_else.22532:
bge_cont.22533:
	mv	t0, hp	! block 12
	addi	hp, hp, 16	! block 12
	fsw	f21, 8(t0)	! block 12
	sw	s2, 4(t0)	! block 12
	sw	s7, 0(t0)	! block 12
	slli	t2, s5, 2	! block 12
	la	t1, reflections.2505
	add	t1, t1, t2	! block 12
	sw	t0, 0(t1)	! block 12
	addi	s8, s5, 1	! block 12
	addi	s7, s6, 2	! block 12
	la	t0, light.2481
	flw	f20, 4(t0)	! block 12
	li	a0, 3	! block 12
	la	tmp, l.15973
	flw	f8, 0(tmp)	! block 12
	subi	sp, sp, 64	! block 12
	sw	ra, 0(sp)	! block 12
	jal	ra, min_caml_create_float_array	! block 12
	lw	ra, 0(sp)	! block 12
	addi	sp, sp, 64	! block 12
	mv	s0, a0	! block 12
	la	t0, n_objects.2477
	lw	a0, 0(t0)	! block 12
	mv	a1, s0	! block 12
	subi	sp, sp, 64	! block 12
	sw	ra, 0(sp)	! block 12
	jal	ra, min_caml_create_array	! block 12
	lw	ra, 0(sp)	! block 12
	addi	sp, sp, 64	! block 12
	mv	t0, hp	! block 12
	addi	hp, hp, 8	! block 12
	sw	a0, 4(t0)	! block 12
	sw	s0, 0(t0)	! block 12
	mv	s2, t0	! block 12
	fsw	f22, 0(s0)	! block 12
	fsw	f20, 4(s0)	! block 12
	fsw	f24, 8(s0)	! block 12
	la	t0, n_objects.2477
	lw	t0, 0(t0)	! block 12
	li	s0, 1	! block 12
	subi	t0, t0, 1	! block 12
	mv	s1, s2	! block 12
	mv	s3, t0	! block 12
loop.19070:
	blt	s3, zero, bge_else.22538
	slli	t1, s3, 2	! block 14
	la	t0, objects.2478
	add	t0, t0, t1	! block 14
	lw	a1, 0(t0)	! block 14
	lw	s4, 4(s1)	! block 14
	lw	a0, 0(s1)	! block 14
	lw	t1, 4(a1)	! block 14
	bne	t1, s0, beq_else.22540
	subi	sp, sp, 64	! block 16
	sw	ra, 0(sp)	! block 16
	jal	ra, setup_rect_table.2762	! block 16
	lw	ra, 0(sp)	! block 16
	addi	sp, sp, 64	! block 16
	slli	t0, s3, 2	! block 16
	add	t0, s4, t0	! block 16
	sw	a0, 0(t0)	! block 16
	jal	zero, beq_cont.22541
beq_else.22540:
	li	t0, 2	! block 17
	bne	t1, t0, beq_else.22542
	subi	sp, sp, 64	! block 18
	sw	ra, 0(sp)	! block 18
	jal	ra, setup_surface_table.2765	! block 18
	lw	ra, 0(sp)	! block 18
	addi	sp, sp, 64	! block 18
	slli	t0, s3, 2	! block 18
	add	t0, s4, t0	! block 18
	sw	a0, 0(t0)	! block 18
	jal	zero, beq_cont.22543
beq_else.22542:
	subi	sp, sp, 64	! block 19
	sw	ra, 0(sp)	! block 19
	jal	ra, setup_second_table.2768	! block 19
	lw	ra, 0(sp)	! block 19
	addi	sp, sp, 64	! block 19
	slli	t0, s3, 2	! block 19
	add	t0, s4, t0	! block 19
	sw	a0, 0(t0)	! block 19
beq_cont.22543:
beq_cont.22541:
	subi	t0, s3, 1	! block 21
	mv	t1, s1	! block 21
	mv	s1, t1	! block 21
	mv	s3, t0	! block 21
	beq zero, zero, 	loop.19070
	jal	zero, bge_cont.22539
bge_else.22538:
bge_cont.22539:
	mv	t0, hp	! block 23
	addi	hp, hp, 16	! block 23
	fsw	f21, 8(t0)	! block 23
	sw	s2, 4(t0)	! block 23
	sw	s7, 0(t0)	! block 23
	slli	t2, s8, 2	! block 23
	la	t1, reflections.2505
	add	t1, t1, t2	! block 23
	sw	t0, 0(t1)	! block 23
	addi	s7, s5, 2	! block 23
	li	a0, 3	! block 23
	addi	s1, s6, 3	! block 23
	la	t0, light.2481
	flw	f20, 8(t0)	! block 23
	la	tmp, l.15973
	flw	f8, 0(tmp)	! block 23
	subi	sp, sp, 64	! block 23
	sw	ra, 0(sp)	! block 23
	jal	ra, min_caml_create_float_array	! block 23
	lw	ra, 0(sp)	! block 23
	addi	sp, sp, 64	! block 23
	mv	s0, a0	! block 23
	la	t0, n_objects.2477
	lw	a0, 0(t0)	! block 23
	mv	a1, s0	! block 23
	subi	sp, sp, 64	! block 23
	sw	ra, 0(sp)	! block 23
	jal	ra, min_caml_create_array	! block 23
	lw	ra, 0(sp)	! block 23
	addi	sp, sp, 64	! block 23
	mv	t0, hp	! block 23
	addi	hp, hp, 8	! block 23
	sw	a0, 4(t0)	! block 23
	sw	s0, 0(t0)	! block 23
	mv	s3, t0	! block 23
	fsw	f22, 0(s0)	! block 23
	fsw	f23, 4(s0)	! block 23
	fsw	f20, 8(s0)	! block 23
	la	t0, n_objects.2477
	lw	t0, 0(t0)	! block 23
	li	s0, 1	! block 23
	subi	t0, t0, 1	! block 23
	mv	s2, s3	! block 23
	mv	s4, t0	! block 23
loop.19107:
	blt	s4, zero, bge_else.22544
	slli	t1, s4, 2	! block 25
	la	t0, objects.2478
	add	t0, t0, t1	! block 25
	lw	a1, 0(t0)	! block 25
	lw	s6, 4(s2)	! block 25
	lw	a0, 0(s2)	! block 25
	lw	t1, 4(a1)	! block 25
	bne	t1, s0, beq_else.22546
	subi	sp, sp, 64	! block 27
	sw	ra, 0(sp)	! block 27
	jal	ra, setup_rect_table.2762	! block 27
	lw	ra, 0(sp)	! block 27
	addi	sp, sp, 64	! block 27
	slli	t0, s4, 2	! block 27
	add	t0, s6, t0	! block 27
	sw	a0, 0(t0)	! block 27
	jal	zero, beq_cont.22547
beq_else.22546:
	li	t0, 2	! block 28
	bne	t1, t0, beq_else.22548
	subi	sp, sp, 64	! block 29
	sw	ra, 0(sp)	! block 29
	jal	ra, setup_surface_table.2765	! block 29
	lw	ra, 0(sp)	! block 29
	addi	sp, sp, 64	! block 29
	slli	t0, s4, 2	! block 29
	add	t0, s6, t0	! block 29
	sw	a0, 0(t0)	! block 29
	jal	zero, beq_cont.22549
beq_else.22548:
	subi	sp, sp, 64	! block 30
	sw	ra, 0(sp)	! block 30
	jal	ra, setup_second_table.2768	! block 30
	lw	ra, 0(sp)	! block 30
	addi	sp, sp, 64	! block 30
	slli	t0, s4, 2	! block 30
	add	t0, s6, t0	! block 30
	sw	a0, 0(t0)	! block 30
beq_cont.22549:
beq_cont.22547:
	subi	t0, s4, 1	! block 32
	mv	t1, s2	! block 32
	mv	s2, t1	! block 32
	mv	s4, t0	! block 32
	beq zero, zero, 	loop.19107
	jal	zero, bge_cont.22545
bge_else.22544:
bge_cont.22545:
	mv	t0, hp	! block 34
	addi	hp, hp, 16	! block 34
	fsw	f21, 8(t0)	! block 34
	sw	s3, 4(t0)	! block 34
	sw	s1, 0(t0)	! block 34
	slli	t2, s7, 2	! block 34
	la	t1, reflections.2505
	add	t1, t1, t2	! block 34
	sw	t0, 0(t1)	! block 34
	addi	t0, s5, 3	! block 34
	la	t1, n_reflections.2506
	lw	s0, -4(sp)	! block 34
	lw	s1, -8(sp)	! block 34
	lw	s2, -12(sp)	! block 34
	lw	s3, -16(sp)	! block 34
	lw	s4, -20(sp)	! block 34
	lw	s5, -24(sp)	! block 34
	lw	s6, -28(sp)	! block 34
	lw	s7, -32(sp)	! block 34
	lw	s8, -36(sp)	! block 34
	flw	f20, -40(sp)	! block 34
	flw	f21, -44(sp)	! block 34
	flw	f22, -48(sp)	! block 34
	flw	f23, -52(sp)	! block 34
	flw	f24, -56(sp)	! block 34
	sw	t0, 0(t1)	! block 34
	ret
setup_surface_reflection.3010:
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
	fsw	f23, -44(sp)	! block 1
	slli	t0, a0, 2	! block 1
	addi	s6, t0, 1	! block 1
	la	t0, n_reflections.2506
	lw	s5, 0(t0)	! block 1
	la	tmp, l.15922
	flw	f0, 0(tmp)	! block 1
	lw	t0, 28(a1)	! block 1
	flw	f1, 0(t0)	! block 1
	fsub	f23, f0, f1	! block 1
	lw	t1, 16(a1)	! block 1
	la	t0, light.2481
	flw	f0, 0(t0)	! block 1
	flw	f1, 0(t1)	! block 1
	fmul	f1, f0, f1	! block 1
	la	t0, light.2481
	flw	f2, 4(t0)	! block 1
	flw	f3, 4(t1)	! block 1
	fmul	f3, f2, f3	! block 1
	fadd	f1, f1, f3	! block 1
	la	t0, light.2481
	flw	f3, 8(t0)	! block 1
	flw	f4, 8(t1)	! block 1
	fmul	f4, f3, f4	! block 1
	fadd	f5, f1, f4	! block 1
	la	tmp, l.15923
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
	la	tmp, l.15973
	flw	f8, 0(tmp)	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	mv	s0, a0	! block 1
	la	t0, n_objects.2477
	lw	a0, 0(t0)	! block 1
	mv	a1, s0	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 8	! block 1
	sw	a0, 4(t0)	! block 1
	sw	s0, 0(t0)	! block 1
	mv	s2, t0	! block 1
	fsw	f20, 0(s0)	! block 1
	fsw	f21, 4(s0)	! block 1
	fsw	f22, 8(s0)	! block 1
	la	t0, n_objects.2477
	lw	t0, 0(t0)	! block 1
	li	s0, 1	! block 1
	subi	t0, t0, 1	! block 1
	mv	s1, s2	! block 1
	mv	s3, t0	! block 1
loop.19160:
	blt	s3, zero, bge_else.22550
	slli	t1, s3, 2	! block 3
	la	t0, objects.2478
	add	t0, t0, t1	! block 3
	lw	a1, 0(t0)	! block 3
	lw	s4, 4(s1)	! block 3
	lw	a0, 0(s1)	! block 3
	lw	t1, 4(a1)	! block 3
	bne	t1, s0, beq_else.22552
	subi	sp, sp, 48	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, setup_rect_table.2762	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 48	! block 5
	slli	t0, s3, 2	! block 5
	add	t0, s4, t0	! block 5
	sw	a0, 0(t0)	! block 5
	jal	zero, beq_cont.22553
beq_else.22552:
	li	t0, 2	! block 6
	bne	t1, t0, beq_else.22554
	subi	sp, sp, 48	! block 7
	sw	ra, 0(sp)	! block 7
	jal	ra, setup_surface_table.2765	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 48	! block 7
	slli	t0, s3, 2	! block 7
	add	t0, s4, t0	! block 7
	sw	a0, 0(t0)	! block 7
	jal	zero, beq_cont.22555
beq_else.22554:
	subi	sp, sp, 48	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, setup_second_table.2768	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 48	! block 8
	slli	t0, s3, 2	! block 8
	add	t0, s4, t0	! block 8
	sw	a0, 0(t0)	! block 8
beq_cont.22555:
beq_cont.22553:
	subi	t0, s3, 1	! block 10
	mv	t1, s1	! block 10
	mv	s1, t1	! block 10
	mv	s3, t0	! block 10
	beq zero, zero, 	loop.19160
	jal	zero, bge_cont.22551
bge_else.22550:
bge_cont.22551:
	mv	t0, hp	! block 12
	addi	hp, hp, 16	! block 12
	fsw	f23, 8(t0)	! block 12
	sw	s2, 4(t0)	! block 12
	sw	s6, 0(t0)	! block 12
	slli	t2, s5, 2	! block 12
	la	t1, reflections.2505
	add	t1, t1, t2	! block 12
	sw	t0, 0(t1)	! block 12
	addi	t0, s5, 1	! block 12
	la	t1, n_reflections.2506
	lw	s0, -4(sp)	! block 12
	lw	s1, -8(sp)	! block 12
	lw	s2, -12(sp)	! block 12
	lw	s3, -16(sp)	! block 12
	lw	s4, -20(sp)	! block 12
	lw	s5, -24(sp)	! block 12
	lw	s6, -28(sp)	! block 12
	flw	f20, -32(sp)	! block 12
	flw	f21, -36(sp)	! block 12
	flw	f22, -40(sp)	! block 12
	flw	f23, -44(sp)	! block 12
	sw	t0, 0(t1)	! block 12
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
	la	t0, image_size.2494
	sw	a0, 0(t0)	! block 1
	la	t0, image_size.2494
	sw	a1, 4(t0)	! block 1
	srai	t0, a0, 1	! block 1
	la	t1, image_center.2495
	sw	t0, 0(t1)	! block 1
	srai	t0, a1, 1	! block 1
	la	t1, image_center.2495
	sw	t0, 4(t1)	! block 1
	la	tmp, l.19196
	flw	f0, 0(tmp)	! block 1
	itof	f1, a0	! block 1
	finv	f1, f1	! block 1
	fmul	f0, f0, f1	! block 1
	la	t0, scan_pitch.2496
	fsw	f0, 0(t0)	! block 1
	la	t0, image_size.2494
	lw	s0, 0(t0)	! block 1
	subi	sp, sp, 56	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, create_pixel.2957	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 56	! block 1
	mv	a1, a0	! block 1
	mv	a0, s0	! block 1
	subi	sp, sp, 56	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 56	! block 1
	la	t0, image_size.2494
	lw	t0, 0(t0)	! block 1
	subi	t0, t0, 2	! block 1
	mv	s4, a0	! block 1
	mv	s6, t0	! block 1
loop.19208:
	blt	s6, zero, bge_else.22556
	li	a0, 3	! block 3
	la	tmp, l.15973
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 56	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 56	! block 3
	mv	s7, a0	! block 3
	li	a0, 3	! block 3
	la	tmp, l.15973
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 56	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 56	! block 3
	mv	a1, a0	! block 3
	li	a0, 5	! block 3
	subi	sp, sp, 56	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 56	! block 3
	mv	s3, a0	! block 3
	li	a0, 3	! block 3
	la	tmp, l.15973
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 56	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 56	! block 3
	sw	a0, 4(s3)	! block 3
	li	a0, 3	! block 3
	la	tmp, l.15973
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 56	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 56	! block 3
	sw	a0, 8(s3)	! block 3
	li	a0, 3	! block 3
	la	tmp, l.15973
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 56	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 56	! block 3
	sw	a0, 12(s3)	! block 3
	li	a0, 3	! block 3
	la	tmp, l.15973
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 56	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 56	! block 3
	sw	a0, 16(s3)	! block 3
	li	a0, 5	! block 3
	mv	a1, zero	! block 3
	subi	sp, sp, 56	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 56	! block 3
	mv	s5, a0	! block 3
	li	a0, 5	! block 3
	mv	a1, zero	! block 3
	subi	sp, sp, 56	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 56	! block 3
	mv	s9, a0	! block 3
	li	a0, 3	! block 3
	la	tmp, l.15973
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 56	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 56	! block 3
	mv	a1, a0	! block 3
	li	a0, 5	! block 3
	subi	sp, sp, 56	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 56	! block 3
	mv	s2, a0	! block 3
	li	a0, 3	! block 3
	la	tmp, l.15973
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 56	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 56	! block 3
	sw	a0, 4(s2)	! block 3
	li	a0, 3	! block 3
	la	tmp, l.15973
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 56	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 56	! block 3
	sw	a0, 8(s2)	! block 3
	li	a0, 3	! block 3
	la	tmp, l.15973
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 56	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 56	! block 3
	sw	a0, 12(s2)	! block 3
	li	a0, 3	! block 3
	la	tmp, l.15973
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 56	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 56	! block 3
	sw	a0, 16(s2)	! block 3
	li	a0, 3	! block 3
	la	tmp, l.15973
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 56	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 56	! block 3
	mv	a1, a0	! block 3
	li	a0, 5	! block 3
	subi	sp, sp, 56	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 56	! block 3
	mv	s1, a0	! block 3
	li	a0, 3	! block 3
	la	tmp, l.15973
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 56	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 56	! block 3
	sw	a0, 4(s1)	! block 3
	li	a0, 3	! block 3
	la	tmp, l.15973
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 56	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 56	! block 3
	sw	a0, 8(s1)	! block 3
	li	a0, 3	! block 3
	la	tmp, l.15973
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 56	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 56	! block 3
	sw	a0, 12(s1)	! block 3
	li	a0, 3	! block 3
	la	tmp, l.15973
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 56	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 56	! block 3
	sw	a0, 16(s1)	! block 3
	li	a0, 1	! block 3
	mv	a1, zero	! block 3
	subi	sp, sp, 56	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 56	! block 3
	mv	s8, a0	! block 3
	li	a0, 3	! block 3
	la	tmp, l.15973
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 56	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 56	! block 3
	mv	a1, a0	! block 3
	li	a0, 5	! block 3
	subi	sp, sp, 56	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 56	! block 3
	mv	s0, a0	! block 3
	li	a0, 3	! block 3
	la	tmp, l.15973
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 56	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 56	! block 3
	sw	a0, 4(s0)	! block 3
	li	a0, 3	! block 3
	la	tmp, l.15973
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 56	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 56	! block 3
	sw	a0, 8(s0)	! block 3
	li	a0, 3	! block 3
	la	tmp, l.15973
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 56	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 56	! block 3
	sw	a0, 12(s0)	! block 3
	li	a0, 3	! block 3
	la	tmp, l.15973
	flw	f8, 0(tmp)	! block 3
	subi	sp, sp, 56	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 56	! block 3
	sw	a0, 16(s0)	! block 3
	mv	t0, hp	! block 3
	addi	hp, hp, 32	! block 3
	sw	s0, 28(t0)	! block 3
	sw	s8, 24(t0)	! block 3
	sw	s1, 20(t0)	! block 3
	sw	s2, 16(t0)	! block 3
	sw	s9, 12(t0)	! block 3
	sw	s5, 8(t0)	! block 3
	sw	s3, 4(t0)	! block 3
	sw	s7, 0(t0)	! block 3
	slli	t1, s6, 2	! block 3
	add	t1, s4, t1	! block 3
	sw	t0, 0(t1)	! block 3
	subi	t0, s6, 1	! block 3
	mv	t1, s4	! block 3
	mv	s4, t1	! block 3
	mv	s6, t0	! block 3
	beq zero, zero, 	loop.19208
	jal	zero, bge_cont.22557
bge_else.22556:
	sw	s4, -52(sp)	! block 4
bge_cont.22557:
	la	t0, image_size.2494
	lw	s0, 0(t0)	! block 6
	subi	sp, sp, 56	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, create_pixel.2957	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 56	! block 6
	mv	a1, a0	! block 6
	mv	a0, s0	! block 6
	subi	sp, sp, 56	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, min_caml_create_array	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 56	! block 6
	la	t0, image_size.2494
	lw	t0, 0(t0)	! block 6
	subi	t0, t0, 2	! block 6
	mv	s4, a0	! block 6
	mv	s6, t0	! block 6
loop.19300:
	blt	s6, zero, bge_else.22558
	li	a0, 3	! block 8
	la	tmp, l.15973
	flw	f8, 0(tmp)	! block 8
	subi	sp, sp, 56	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 56	! block 8
	mv	s7, a0	! block 8
	li	a0, 3	! block 8
	la	tmp, l.15973
	flw	f8, 0(tmp)	! block 8
	subi	sp, sp, 56	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 56	! block 8
	mv	a1, a0	! block 8
	li	a0, 5	! block 8
	subi	sp, sp, 56	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 56	! block 8
	mv	s3, a0	! block 8
	li	a0, 3	! block 8
	la	tmp, l.15973
	flw	f8, 0(tmp)	! block 8
	subi	sp, sp, 56	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 56	! block 8
	sw	a0, 4(s3)	! block 8
	li	a0, 3	! block 8
	la	tmp, l.15973
	flw	f8, 0(tmp)	! block 8
	subi	sp, sp, 56	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 56	! block 8
	sw	a0, 8(s3)	! block 8
	li	a0, 3	! block 8
	la	tmp, l.15973
	flw	f8, 0(tmp)	! block 8
	subi	sp, sp, 56	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 56	! block 8
	sw	a0, 12(s3)	! block 8
	li	a0, 3	! block 8
	la	tmp, l.15973
	flw	f8, 0(tmp)	! block 8
	subi	sp, sp, 56	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 56	! block 8
	sw	a0, 16(s3)	! block 8
	li	a0, 5	! block 8
	mv	a1, zero	! block 8
	subi	sp, sp, 56	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 56	! block 8
	mv	s5, a0	! block 8
	li	a0, 5	! block 8
	mv	a1, zero	! block 8
	subi	sp, sp, 56	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 56	! block 8
	mv	s9, a0	! block 8
	li	a0, 3	! block 8
	la	tmp, l.15973
	flw	f8, 0(tmp)	! block 8
	subi	sp, sp, 56	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 56	! block 8
	mv	a1, a0	! block 8
	li	a0, 5	! block 8
	subi	sp, sp, 56	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 56	! block 8
	mv	s2, a0	! block 8
	li	a0, 3	! block 8
	la	tmp, l.15973
	flw	f8, 0(tmp)	! block 8
	subi	sp, sp, 56	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 56	! block 8
	sw	a0, 4(s2)	! block 8
	li	a0, 3	! block 8
	la	tmp, l.15973
	flw	f8, 0(tmp)	! block 8
	subi	sp, sp, 56	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 56	! block 8
	sw	a0, 8(s2)	! block 8
	li	a0, 3	! block 8
	la	tmp, l.15973
	flw	f8, 0(tmp)	! block 8
	subi	sp, sp, 56	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 56	! block 8
	sw	a0, 12(s2)	! block 8
	li	a0, 3	! block 8
	la	tmp, l.15973
	flw	f8, 0(tmp)	! block 8
	subi	sp, sp, 56	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 56	! block 8
	sw	a0, 16(s2)	! block 8
	li	a0, 3	! block 8
	la	tmp, l.15973
	flw	f8, 0(tmp)	! block 8
	subi	sp, sp, 56	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 56	! block 8
	mv	a1, a0	! block 8
	li	a0, 5	! block 8
	subi	sp, sp, 56	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 56	! block 8
	mv	s1, a0	! block 8
	li	a0, 3	! block 8
	la	tmp, l.15973
	flw	f8, 0(tmp)	! block 8
	subi	sp, sp, 56	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 56	! block 8
	sw	a0, 4(s1)	! block 8
	li	a0, 3	! block 8
	la	tmp, l.15973
	flw	f8, 0(tmp)	! block 8
	subi	sp, sp, 56	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 56	! block 8
	sw	a0, 8(s1)	! block 8
	li	a0, 3	! block 8
	la	tmp, l.15973
	flw	f8, 0(tmp)	! block 8
	subi	sp, sp, 56	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 56	! block 8
	sw	a0, 12(s1)	! block 8
	li	a0, 3	! block 8
	la	tmp, l.15973
	flw	f8, 0(tmp)	! block 8
	subi	sp, sp, 56	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 56	! block 8
	sw	a0, 16(s1)	! block 8
	li	a0, 1	! block 8
	mv	a1, zero	! block 8
	subi	sp, sp, 56	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 56	! block 8
	mv	s8, a0	! block 8
	li	a0, 3	! block 8
	la	tmp, l.15973
	flw	f8, 0(tmp)	! block 8
	subi	sp, sp, 56	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 56	! block 8
	mv	a1, a0	! block 8
	li	a0, 5	! block 8
	subi	sp, sp, 56	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 56	! block 8
	mv	s0, a0	! block 8
	li	a0, 3	! block 8
	la	tmp, l.15973
	flw	f8, 0(tmp)	! block 8
	subi	sp, sp, 56	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 56	! block 8
	sw	a0, 4(s0)	! block 8
	li	a0, 3	! block 8
	la	tmp, l.15973
	flw	f8, 0(tmp)	! block 8
	subi	sp, sp, 56	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 56	! block 8
	sw	a0, 8(s0)	! block 8
	li	a0, 3	! block 8
	la	tmp, l.15973
	flw	f8, 0(tmp)	! block 8
	subi	sp, sp, 56	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 56	! block 8
	sw	a0, 12(s0)	! block 8
	li	a0, 3	! block 8
	la	tmp, l.15973
	flw	f8, 0(tmp)	! block 8
	subi	sp, sp, 56	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 56	! block 8
	sw	a0, 16(s0)	! block 8
	mv	t0, hp	! block 8
	addi	hp, hp, 32	! block 8
	sw	s0, 28(t0)	! block 8
	sw	s8, 24(t0)	! block 8
	sw	s1, 20(t0)	! block 8
	sw	s2, 16(t0)	! block 8
	sw	s9, 12(t0)	! block 8
	sw	s5, 8(t0)	! block 8
	sw	s3, 4(t0)	! block 8
	sw	s7, 0(t0)	! block 8
	slli	t1, s6, 2	! block 8
	add	t1, s4, t1	! block 8
	sw	t0, 0(t1)	! block 8
	subi	t0, s6, 1	! block 8
	mv	t1, s4	! block 8
	mv	s4, t1	! block 8
	mv	s6, t0	! block 8
	beq zero, zero, 	loop.19300
	jal	zero, bge_cont.22559
bge_else.22558:
	sw	s4, -56(sp)	! block 9
bge_cont.22559:
	la	t0, image_size.2494
	lw	s0, 0(t0)	! block 11
	subi	sp, sp, 64	! block 11
	sw	ra, 0(sp)	! block 11
	jal	ra, create_pixel.2957	! block 11
	lw	ra, 0(sp)	! block 11
	addi	sp, sp, 64	! block 11
	mv	a1, a0	! block 11
	mv	a0, s0	! block 11
	subi	sp, sp, 64	! block 11
	sw	ra, 0(sp)	! block 11
	jal	ra, min_caml_create_array	! block 11
	lw	ra, 0(sp)	! block 11
	addi	sp, sp, 64	! block 11
	la	t0, image_size.2494
	lw	t0, 0(t0)	! block 11
	subi	t0, t0, 2	! block 11
	mv	s4, a0	! block 11
	mv	s6, t0	! block 11
loop.19392:
	blt	s6, zero, bge_else.22560
	li	a0, 3	! block 13
	la	tmp, l.15973
	flw	f8, 0(tmp)	! block 13
	subi	sp, sp, 64	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 64	! block 13
	mv	s7, a0	! block 13
	li	a0, 3	! block 13
	la	tmp, l.15973
	flw	f8, 0(tmp)	! block 13
	subi	sp, sp, 64	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 64	! block 13
	mv	a1, a0	! block 13
	li	a0, 5	! block 13
	subi	sp, sp, 64	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 64	! block 13
	mv	s3, a0	! block 13
	li	a0, 3	! block 13
	la	tmp, l.15973
	flw	f8, 0(tmp)	! block 13
	subi	sp, sp, 64	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 64	! block 13
	sw	a0, 4(s3)	! block 13
	li	a0, 3	! block 13
	la	tmp, l.15973
	flw	f8, 0(tmp)	! block 13
	subi	sp, sp, 64	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 64	! block 13
	sw	a0, 8(s3)	! block 13
	li	a0, 3	! block 13
	la	tmp, l.15973
	flw	f8, 0(tmp)	! block 13
	subi	sp, sp, 64	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 64	! block 13
	sw	a0, 12(s3)	! block 13
	li	a0, 3	! block 13
	la	tmp, l.15973
	flw	f8, 0(tmp)	! block 13
	subi	sp, sp, 64	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 64	! block 13
	sw	a0, 16(s3)	! block 13
	li	a0, 5	! block 13
	mv	a1, zero	! block 13
	subi	sp, sp, 64	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 64	! block 13
	mv	s5, a0	! block 13
	li	a0, 5	! block 13
	mv	a1, zero	! block 13
	subi	sp, sp, 64	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 64	! block 13
	mv	s9, a0	! block 13
	li	a0, 3	! block 13
	la	tmp, l.15973
	flw	f8, 0(tmp)	! block 13
	subi	sp, sp, 64	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 64	! block 13
	mv	a1, a0	! block 13
	li	a0, 5	! block 13
	subi	sp, sp, 64	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 64	! block 13
	mv	s2, a0	! block 13
	li	a0, 3	! block 13
	la	tmp, l.15973
	flw	f8, 0(tmp)	! block 13
	subi	sp, sp, 64	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 64	! block 13
	sw	a0, 4(s2)	! block 13
	li	a0, 3	! block 13
	la	tmp, l.15973
	flw	f8, 0(tmp)	! block 13
	subi	sp, sp, 64	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 64	! block 13
	sw	a0, 8(s2)	! block 13
	li	a0, 3	! block 13
	la	tmp, l.15973
	flw	f8, 0(tmp)	! block 13
	subi	sp, sp, 64	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 64	! block 13
	sw	a0, 12(s2)	! block 13
	li	a0, 3	! block 13
	la	tmp, l.15973
	flw	f8, 0(tmp)	! block 13
	subi	sp, sp, 64	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 64	! block 13
	sw	a0, 16(s2)	! block 13
	li	a0, 3	! block 13
	la	tmp, l.15973
	flw	f8, 0(tmp)	! block 13
	subi	sp, sp, 64	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 64	! block 13
	mv	a1, a0	! block 13
	li	a0, 5	! block 13
	subi	sp, sp, 64	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 64	! block 13
	mv	s1, a0	! block 13
	li	a0, 3	! block 13
	la	tmp, l.15973
	flw	f8, 0(tmp)	! block 13
	subi	sp, sp, 64	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 64	! block 13
	sw	a0, 4(s1)	! block 13
	li	a0, 3	! block 13
	la	tmp, l.15973
	flw	f8, 0(tmp)	! block 13
	subi	sp, sp, 64	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 64	! block 13
	sw	a0, 8(s1)	! block 13
	li	a0, 3	! block 13
	la	tmp, l.15973
	flw	f8, 0(tmp)	! block 13
	subi	sp, sp, 64	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 64	! block 13
	sw	a0, 12(s1)	! block 13
	li	a0, 3	! block 13
	la	tmp, l.15973
	flw	f8, 0(tmp)	! block 13
	subi	sp, sp, 64	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 64	! block 13
	sw	a0, 16(s1)	! block 13
	li	a0, 1	! block 13
	mv	a1, zero	! block 13
	subi	sp, sp, 64	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 64	! block 13
	mv	s8, a0	! block 13
	li	a0, 3	! block 13
	la	tmp, l.15973
	flw	f8, 0(tmp)	! block 13
	subi	sp, sp, 64	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 64	! block 13
	mv	a1, a0	! block 13
	li	a0, 5	! block 13
	subi	sp, sp, 64	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 64	! block 13
	mv	s0, a0	! block 13
	li	a0, 3	! block 13
	la	tmp, l.15973
	flw	f8, 0(tmp)	! block 13
	subi	sp, sp, 64	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 64	! block 13
	sw	a0, 4(s0)	! block 13
	li	a0, 3	! block 13
	la	tmp, l.15973
	flw	f8, 0(tmp)	! block 13
	subi	sp, sp, 64	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 64	! block 13
	sw	a0, 8(s0)	! block 13
	li	a0, 3	! block 13
	la	tmp, l.15973
	flw	f8, 0(tmp)	! block 13
	subi	sp, sp, 64	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 64	! block 13
	sw	a0, 12(s0)	! block 13
	li	a0, 3	! block 13
	la	tmp, l.15973
	flw	f8, 0(tmp)	! block 13
	subi	sp, sp, 64	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 64	! block 13
	sw	a0, 16(s0)	! block 13
	mv	t0, hp	! block 13
	addi	hp, hp, 32	! block 13
	sw	s0, 28(t0)	! block 13
	sw	s8, 24(t0)	! block 13
	sw	s1, 20(t0)	! block 13
	sw	s2, 16(t0)	! block 13
	sw	s9, 12(t0)	! block 13
	sw	s5, 8(t0)	! block 13
	sw	s3, 4(t0)	! block 13
	sw	s7, 0(t0)	! block 13
	slli	t1, s6, 2	! block 13
	add	t1, s4, t1	! block 13
	sw	t0, 0(t1)	! block 13
	subi	t0, s6, 1	! block 13
	mv	t1, s4	! block 13
	mv	s4, t1	! block 13
	mv	s6, t0	! block 13
	beq zero, zero, 	loop.19392
	jal	zero, bge_cont.22561
bge_else.22560:
	mv	s7, s4	! block 14
bge_cont.22561:
	subi	sp, sp, 64	! block 16
	sw	ra, 0(sp)	! block 16
	jal	ra, read_screen_settings.2657	! block 16
	lw	ra, 0(sp)	! block 16
	addi	sp, sp, 64	! block 16
	read_int	t0	! block 16
	read_float	f0	! block 16
	la	tmp, l.15971
	flw	f1, 0(tmp)	! block 16
	fmul	f0, f0, f1	! block 16
	fsw	f0, -60(sp)	! block 16
	flw	f8, -60(sp)	! block 16
loop.19478:
	la	tmp, l.15973
	flw	f0, 0(tmp)	! block 17
	fless	t0, f0, f8	! block 17
	bne	t0, zero, beq_else.22562
	la	tmp, l.15975
	flw	f0, 0(tmp)	! block 18
	fadd	f8, f0, f8	! block 18
	beq zero, zero, 	loop.19478
	jal	zero, beq_cont.22563
beq_else.22562:
	la	tmp, l.15975
	flw	f0, 0(tmp)	! block 19
	fless	t0, f0, f8	! block 19
	bne	t0, zero, beq_else.22564
	jal	zero, beq_cont.22565
beq_else.22564:
	fsub	f8, f8, f0	! block 21
	beq zero, zero, 	loop.19478
beq_cont.22565:
beq_cont.22563:
	la	tmp, pi.2507
	flw	f0, 0(tmp)	! block 24
	fless	t0, f8, f0	! block 24
	bne	t0, zero, beq_else.22566
	la	tmp, pi.2507
	flw	f0, 0(tmp)	! block 25
	fsub	f8, f8, f0	! block 25
	la	tmp, l.15921
	flw	f0, 0(tmp)	! block 25
	fless	t0, f8, f0	! block 25
	bne	t0, zero, beq_else.22568
	la	tmp, pi.2507
	flw	f0, 0(tmp)	! block 27
	fsub	f8, f0, f8	! block 27
	subi	sp, sp, 64	! block 27
	sw	ra, 0(sp)	! block 27
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 27
	lw	ra, 0(sp)	! block 27
	addi	sp, sp, 64	! block 27
	jal	zero, beq_cont.22569
beq_else.22568:
	subi	sp, sp, 64	! block 28
	sw	ra, 0(sp)	! block 28
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 28
	lw	ra, 0(sp)	! block 28
	addi	sp, sp, 64	! block 28
beq_cont.22569:
	fneg	f8, f8	! block 29
	jal	zero, beq_cont.22567
beq_else.22566:
	la	tmp, l.15921
	flw	f0, 0(tmp)	! block 26
	fless	t0, f8, f0	! block 26
	bne	t0, zero, beq_else.22570
	la	tmp, pi.2507
	flw	f0, 0(tmp)	! block 30
	fsub	f8, f0, f8	! block 30
	subi	sp, sp, 64	! block 30
	sw	ra, 0(sp)	! block 30
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 30
	lw	ra, 0(sp)	! block 30
	addi	sp, sp, 64	! block 30
	jal	zero, beq_cont.22571
beq_else.22570:
	subi	sp, sp, 64	! block 31
	sw	ra, 0(sp)	! block 31
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 31
	lw	ra, 0(sp)	! block 31
	addi	sp, sp, 64	! block 31
beq_cont.22571:
beq_cont.22567:
	fneg	f0, f8	! block 33
	la	t0, light.2481
	fsw	f0, 4(t0)	! block 33
	read_float	f0	! block 33
	la	tmp, l.15971
	flw	f1, 0(tmp)	! block 33
	fmul	f0, f0, f1	! block 33
	fsw	f0, -64(sp)	! block 33
	flw	f8, -60(sp)	! block 33
loop.19497:
	la	tmp, l.15973
	flw	f0, 0(tmp)	! block 34
	fless	t0, f0, f8	! block 34
	bne	t0, zero, beq_else.22572
	la	tmp, l.15975
	flw	f0, 0(tmp)	! block 35
	fadd	f8, f0, f8	! block 35
	beq zero, zero, 	loop.19497
	jal	zero, beq_cont.22573
beq_else.22572:
	la	tmp, l.15975
	flw	f0, 0(tmp)	! block 36
	fless	t0, f0, f8	! block 36
	bne	t0, zero, beq_else.22574
	jal	zero, beq_cont.22575
beq_else.22574:
	fsub	f8, f8, f0	! block 38
	beq zero, zero, 	loop.19497
beq_cont.22575:
beq_cont.22573:
	la	tmp, pi.2507
	flw	f0, 0(tmp)	! block 41
	fless	t0, f8, f0	! block 41
	bne	t0, zero, beq_else.22576
	la	tmp, pi.2507
	flw	f0, 0(tmp)	! block 42
	fsub	f8, f8, f0	! block 42
	la	tmp, l.15921
	flw	f0, 0(tmp)	! block 42
	fless	t0, f8, f0	! block 42
	bne	t0, zero, beq_else.22578
	la	tmp, pi.2507
	flw	f0, 0(tmp)	! block 44
	fsub	f8, f0, f8	! block 44
	subi	sp, sp, 72	! block 44
	sw	ra, 0(sp)	! block 44
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 44
	lw	ra, 0(sp)	! block 44
	addi	sp, sp, 72	! block 44
	fneg	f8, f8	! block 44
	jal	zero, beq_cont.22579
beq_else.22578:
	subi	sp, sp, 72	! block 45
	sw	ra, 0(sp)	! block 45
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 45
	lw	ra, 0(sp)	! block 45
	addi	sp, sp, 72	! block 45
beq_cont.22579:
	fneg	f0, f8	! block 46
	fsw	f0, -68(sp)	! block 46
	jal	zero, beq_cont.22577
beq_else.22576:
	la	tmp, l.15921
	flw	f0, 0(tmp)	! block 43
	fless	t0, f8, f0	! block 43
	bne	t0, zero, beq_else.22580
	la	tmp, pi.2507
	flw	f0, 0(tmp)	! block 47
	fsub	f8, f0, f8	! block 47
	subi	sp, sp, 72	! block 47
	sw	ra, 0(sp)	! block 47
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 47
	lw	ra, 0(sp)	! block 47
	addi	sp, sp, 72	! block 47
	fneg	f0, f8	! block 47
	fsw	f0, -68(sp)	! block 47
	jal	zero, beq_cont.22581
beq_else.22580:
	subi	sp, sp, 72	! block 48
	sw	ra, 0(sp)	! block 48
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 48
	lw	ra, 0(sp)	! block 48
	addi	sp, sp, 72	! block 48
	fsw	f8, -68(sp)	! block 48
beq_cont.22581:
beq_cont.22577:
	flw	f8, -64(sp)	! block 50
loop.19513:
	la	tmp, l.15973
	flw	f0, 0(tmp)	! block 51
	fless	t0, f0, f8	! block 51
	bne	t0, zero, beq_else.22582
	la	tmp, l.15975
	flw	f0, 0(tmp)	! block 52
	fadd	f8, f0, f8	! block 52
	beq zero, zero, 	loop.19513
	jal	zero, beq_cont.22583
beq_else.22582:
	la	tmp, l.15975
	flw	f0, 0(tmp)	! block 53
	fless	t0, f0, f8	! block 53
	bne	t0, zero, beq_else.22584
	jal	zero, beq_cont.22585
beq_else.22584:
	fsub	f8, f8, f0	! block 55
	beq zero, zero, 	loop.19513
beq_cont.22585:
beq_cont.22583:
	la	tmp, pi.2507
	flw	f0, 0(tmp)	! block 58
	fless	t0, f8, f0	! block 58
	bne	t0, zero, beq_else.22586
	la	tmp, pi.2507
	flw	f0, 0(tmp)	! block 59
	fsub	f8, f8, f0	! block 59
	la	tmp, l.15921
	flw	f0, 0(tmp)	! block 59
	fless	t0, f8, f0	! block 59
	bne	t0, zero, beq_else.22588
	la	tmp, pi.2507
	flw	f0, 0(tmp)	! block 61
	fsub	f8, f0, f8	! block 61
	subi	sp, sp, 72	! block 61
	sw	ra, 0(sp)	! block 61
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 61
	lw	ra, 0(sp)	! block 61
	addi	sp, sp, 72	! block 61
	jal	zero, beq_cont.22589
beq_else.22588:
	subi	sp, sp, 72	! block 62
	sw	ra, 0(sp)	! block 62
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 62
	lw	ra, 0(sp)	! block 62
	addi	sp, sp, 72	! block 62
beq_cont.22589:
	fneg	f8, f8	! block 63
	jal	zero, beq_cont.22587
beq_else.22586:
	la	tmp, l.15921
	flw	f0, 0(tmp)	! block 60
	fless	t0, f8, f0	! block 60
	bne	t0, zero, beq_else.22590
	la	tmp, pi.2507
	flw	f0, 0(tmp)	! block 64
	fsub	f8, f0, f8	! block 64
	subi	sp, sp, 72	! block 64
	sw	ra, 0(sp)	! block 64
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 64
	lw	ra, 0(sp)	! block 64
	addi	sp, sp, 72	! block 64
	jal	zero, beq_cont.22591
beq_else.22590:
	subi	sp, sp, 72	! block 65
	sw	ra, 0(sp)	! block 65
	jal	ra, sin_reduce_to_pi_quarter.2516	! block 65
	lw	ra, 0(sp)	! block 65
	addi	sp, sp, 72	! block 65
beq_cont.22591:
beq_cont.22587:
	flw	f0, -68(sp)	! block 67
	fmul	f0, f0, f8	! block 67
	la	t0, light.2481
	fsw	f0, 0(t0)	! block 67
	flw	f8, -64(sp)	! block 67
loop.19532:
	la	tmp, l.15973
	flw	f0, 0(tmp)	! block 68
	fless	t0, f0, f8	! block 68
	bne	t0, zero, beq_else.22592
	la	tmp, l.15975
	flw	f0, 0(tmp)	! block 69
	fadd	f8, f0, f8	! block 69
	beq zero, zero, 	loop.19532
	jal	zero, beq_cont.22593
beq_else.22592:
	la	tmp, l.15975
	flw	f0, 0(tmp)	! block 70
	fless	t0, f0, f8	! block 70
	bne	t0, zero, beq_else.22594
	jal	zero, beq_cont.22595
beq_else.22594:
	fsub	f8, f8, f0	! block 72
	beq zero, zero, 	loop.19532
beq_cont.22595:
beq_cont.22593:
	la	tmp, pi.2507
	flw	f0, 0(tmp)	! block 75
	fless	t0, f8, f0	! block 75
	bne	t0, zero, beq_else.22596
	la	tmp, pi.2507
	flw	f0, 0(tmp)	! block 76
	fsub	f8, f8, f0	! block 76
	la	tmp, l.15921
	flw	f0, 0(tmp)	! block 76
	fless	t0, f8, f0	! block 76
	bne	t0, zero, beq_else.22598
	la	tmp, pi.2507
	flw	f0, 0(tmp)	! block 78
	fsub	f8, f0, f8	! block 78
	subi	sp, sp, 72	! block 78
	sw	ra, 0(sp)	! block 78
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 78
	lw	ra, 0(sp)	! block 78
	addi	sp, sp, 72	! block 78
	fneg	f8, f8	! block 78
	jal	zero, beq_cont.22599
beq_else.22598:
	subi	sp, sp, 72	! block 79
	sw	ra, 0(sp)	! block 79
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 79
	lw	ra, 0(sp)	! block 79
	addi	sp, sp, 72	! block 79
beq_cont.22599:
	fneg	f8, f8	! block 80
	jal	zero, beq_cont.22597
beq_else.22596:
	la	tmp, l.15921
	flw	f0, 0(tmp)	! block 77
	fless	t0, f8, f0	! block 77
	bne	t0, zero, beq_else.22600
	la	tmp, pi.2507
	flw	f0, 0(tmp)	! block 81
	fsub	f8, f0, f8	! block 81
	subi	sp, sp, 72	! block 81
	sw	ra, 0(sp)	! block 81
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 81
	lw	ra, 0(sp)	! block 81
	addi	sp, sp, 72	! block 81
	fneg	f8, f8	! block 81
	jal	zero, beq_cont.22601
beq_else.22600:
	subi	sp, sp, 72	! block 82
	sw	ra, 0(sp)	! block 82
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 82
	lw	ra, 0(sp)	! block 82
	addi	sp, sp, 72	! block 82
beq_cont.22601:
beq_cont.22597:
	flw	f0, -68(sp)	! block 84
	fmul	f0, f0, f8	! block 84
	la	t0, light.2481
	fsw	f0, 8(t0)	! block 84
	read_float	f0	! block 84
	la	t0, beam.2482
	fsw	f0, 0(t0)	! block 84
	li	s0, 0	! block 84
loop.19554:
	li	t0, 60	! block 85
	blt	s0, t0, bge_else.22602
	jal	zero, bge_cont.22603
bge_else.22602:
	mv	a0, s0	! block 87
	subi	sp, sp, 72	! block 87
	sw	ra, 0(sp)	! block 87
	jal	ra, read_nth_object.2664	! block 87
	lw	ra, 0(sp)	! block 87
	addi	sp, sp, 72	! block 87
	bne	a0, zero, beq_else.22604
	la	t0, n_objects.2477
	sw	s0, 0(t0)	! block 88
	jal	zero, beq_cont.22605
beq_else.22604:
	addi	s0, s0, 1	! block 89
	beq zero, zero, 	loop.19554
beq_cont.22605:
bge_cont.22603:
	li	s0, 0	! block 92
loop.19560:
	read_int	s1	! block 93
	li	a1, -1	! block 93
	bne	s1, a1, beq_else.22606
	li	a0, 1	! block 94
	subi	sp, sp, 72	! block 94
	sw	ra, 0(sp)	! block 94
	jal	ra, min_caml_create_array	! block 94
	lw	ra, 0(sp)	! block 94
	addi	sp, sp, 72	! block 94
	jal	zero, beq_cont.22607
beq_else.22606:
	li	a0, 1	! block 95
	subi	sp, sp, 72	! block 95
	sw	ra, 0(sp)	! block 95
	jal	ra, read_net_item.2670	! block 95
	lw	ra, 0(sp)	! block 95
	addi	sp, sp, 72	! block 95
	sw	s1, 0(a0)	! block 95
beq_cont.22607:
	lw	t0, 0(a0)	! block 96
	li	t1, -1	! block 96
	bne	t0, t1, beq_else.22608
	jal	zero, beq_cont.22609
beq_else.22608:
	slli	t1, s0, 2	! block 98
	la	t0, and_net.2483
	add	t0, t0, t1	! block 98
	sw	a0, 0(t0)	! block 98
	addi	s0, s0, 1	! block 98
	beq zero, zero, 	loop.19560
beq_cont.22609:
	read_int	s0	! block 100
	li	a1, -1	! block 100
	bne	s0, a1, beq_else.22610
	li	a0, 1	! block 101
	subi	sp, sp, 72	! block 101
	sw	ra, 0(sp)	! block 101
	jal	ra, min_caml_create_array	! block 101
	lw	ra, 0(sp)	! block 101
	addi	sp, sp, 72	! block 101
	mv	s1, a0	! block 101
	jal	zero, beq_cont.22611
beq_else.22610:
	li	a0, 1	! block 102
	subi	sp, sp, 72	! block 102
	sw	ra, 0(sp)	! block 102
	jal	ra, read_net_item.2670	! block 102
	lw	ra, 0(sp)	! block 102
	addi	sp, sp, 72	! block 102
	mv	s1, a0	! block 102
	sw	s0, 0(s1)	! block 102
beq_cont.22611:
	li	a0, 0	! block 103
	lw	t0, 0(s1)	! block 103
	li	t1, -1	! block 103
	bne	t0, t1, beq_else.22612
	li	a0, 1	! block 104
	mv	a1, s1	! block 104
	subi	sp, sp, 72	! block 104
	sw	ra, 0(sp)	! block 104
	jal	ra, min_caml_create_array	! block 104
	lw	ra, 0(sp)	! block 104
	addi	sp, sp, 72	! block 104
	jal	zero, beq_cont.22613
beq_else.22612:
	subi	sp, sp, 72	! block 105
	sw	ra, 0(sp)	! block 105
	jal	ra, read_net_item.2670	! block 105
	lw	ra, 0(sp)	! block 105
	addi	sp, sp, 72	! block 105
	mv	s0, a0	! block 105
	lw	t0, 0(s0)	! block 105
	li	t1, -1	! block 105
	bne	t0, t1, beq_else.22614
	li	a0, 2	! block 106
	mv	a1, s0	! block 106
	subi	sp, sp, 72	! block 106
	sw	ra, 0(sp)	! block 106
	jal	ra, min_caml_create_array	! block 106
	lw	ra, 0(sp)	! block 106
	addi	sp, sp, 72	! block 106
	jal	zero, beq_cont.22615
beq_else.22614:
	li	a0, 2	! block 107
	subi	sp, sp, 72	! block 107
	sw	ra, 0(sp)	! block 107
	jal	ra, read_or_network.2672	! block 107
	lw	ra, 0(sp)	! block 107
	addi	sp, sp, 72	! block 107
	sw	s0, 4(a0)	! block 107
beq_cont.22615:
	sw	s1, 0(a0)	! block 108
beq_cont.22613:
	la	t0, or_net.2484
	sw	a0, 0(t0)	! block 109
	li	t0, 80	! block 109
	print_char	t0	! block 109
	lw	t0, -48(sp)	! block 109
	addi	t0, t0, 48	! block 109
	print_char	t0	! block 109
	li	t0, 10	! block 109
	print_char	t0	! block 109
	la	t0, image_size.2494
	lw	t1, 0(t0)	! block 109
	li	t2, 0	! block 109
	li	t0, 0	! block 109
loop.19589:
	li	t3, 100	! block 110
	blt	t1, t3, bge_else.22616
	addi	t2, t2, 1	! block 111
	subi	t1, t1, 100	! block 111
	li	t0, 1	! block 111
	beq zero, zero, 	loop.19589
	jal	zero, bge_cont.22617
bge_else.22616:
	blt	zero, t2, bge_else.22618
	jal	zero, bge_cont.22619
bge_else.22618:
	addi	t2, t2, 48	! block 114
	print_char	t2	! block 114
bge_cont.22619:
	li	t2, 0	! block 115
loop.19590:
	li	t3, 10	! block 116
	blt	t1, t3, bge_else.22620
	addi	t2, t2, 1	! block 117
	subi	t1, t1, 10	! block 117
	beq zero, zero, 	loop.19590
	jal	zero, bge_cont.22621
bge_else.22620:
	bne	t0, zero, beq_else.22622
	blt	zero, t2, bge_else.22624
	jal	zero, bge_cont.22625
bge_else.22624:
	addi	t0, t2, 48	! block 122
	print_char	t0	! block 122
bge_cont.22625:
	jal	zero, beq_cont.22623
beq_else.22622:
	addi	t0, t2, 48	! block 120
	print_char	t0	! block 120
beq_cont.22623:
	addi	t0, t1, 48	! block 124
	print_char	t0	! block 124
bge_cont.22621:
bge_cont.22617:
	li	t0, 32	! block 128
	print_char	t0	! block 128
	la	t0, image_size.2494
	lw	t1, 4(t0)	! block 128
	li	t2, 0	! block 128
	li	t0, 0	! block 128
loop.19599:
	li	t3, 100	! block 129
	blt	t1, t3, bge_else.22626
	addi	t2, t2, 1	! block 130
	subi	t1, t1, 100	! block 130
	li	t0, 1	! block 130
	beq zero, zero, 	loop.19599
	jal	zero, bge_cont.22627
bge_else.22626:
	blt	zero, t2, bge_else.22628
	jal	zero, bge_cont.22629
bge_else.22628:
	addi	t2, t2, 48	! block 133
	print_char	t2	! block 133
bge_cont.22629:
	li	t2, 0	! block 134
loop.19600:
	li	t3, 10	! block 135
	blt	t1, t3, bge_else.22630
	addi	t2, t2, 1	! block 136
	subi	t1, t1, 10	! block 136
	beq zero, zero, 	loop.19600
	jal	zero, bge_cont.22631
bge_else.22630:
	bne	t0, zero, beq_else.22632
	blt	zero, t2, bge_else.22634
	jal	zero, bge_cont.22635
bge_else.22634:
	addi	t0, t2, 48	! block 141
	print_char	t0	! block 141
bge_cont.22635:
	jal	zero, beq_cont.22633
beq_else.22632:
	addi	t0, t2, 48	! block 139
	print_char	t0	! block 139
beq_cont.22633:
	addi	t0, t1, 48	! block 143
	print_char	t0	! block 143
bge_cont.22631:
bge_cont.22627:
	li	t0, 32	! block 147
	print_char	t0	! block 147
	li	t2, 0	! block 147
	li	t1, 255	! block 147
	li	t0, 0	! block 147
loop.19607:
	li	t3, 100	! block 148
	blt	t1, t3, bge_else.22636
	addi	t2, t2, 1	! block 149
	subi	t1, t1, 100	! block 149
	li	t0, 1	! block 149
	beq zero, zero, 	loop.19607
	jal	zero, bge_cont.22637
bge_else.22636:
	blt	zero, t2, bge_else.22638
	jal	zero, bge_cont.22639
bge_else.22638:
	addi	t2, t2, 48	! block 152
	print_char	t2	! block 152
bge_cont.22639:
	li	t2, 0	! block 153
loop.19608:
	li	t3, 10	! block 154
	blt	t1, t3, bge_else.22640
	addi	t2, t2, 1	! block 155
	subi	t1, t1, 10	! block 155
	beq zero, zero, 	loop.19608
	jal	zero, bge_cont.22641
bge_else.22640:
	bne	t0, zero, beq_else.22642
	blt	zero, t2, bge_else.22644
	jal	zero, bge_cont.22645
bge_else.22644:
	addi	t0, t2, 48	! block 160
	print_char	t0	! block 160
bge_cont.22645:
	jal	zero, beq_cont.22643
beq_else.22642:
	addi	t0, t2, 48	! block 158
	print_char	t0	! block 158
beq_cont.22643:
	addi	t0, t1, 48	! block 162
	print_char	t0	! block 162
bge_cont.22641:
bge_cont.22637:
	li	t0, 10	! block 166
	print_char	t0	! block 166
	li	s1, 4	! block 166
loop.19615:
	blt	s1, zero, bge_else.22646
	li	s0, 120	! block 168
	li	a0, 3	! block 168
	la	tmp, l.15973
	flw	f8, 0(tmp)	! block 168
	subi	sp, sp, 72	! block 168
	sw	ra, 0(sp)	! block 168
	jal	ra, min_caml_create_float_array	! block 168
	lw	ra, 0(sp)	! block 168
	addi	sp, sp, 72	! block 168
	mv	s2, a0	! block 168
	la	t0, n_objects.2477
	lw	a0, 0(t0)	! block 168
	mv	a1, s2	! block 168
	subi	sp, sp, 72	! block 168
	sw	ra, 0(sp)	! block 168
	jal	ra, min_caml_create_array	! block 168
	lw	ra, 0(sp)	! block 168
	addi	sp, sp, 72	! block 168
	mv	a1, hp	! block 168
	addi	hp, hp, 8	! block 168
	sw	a0, 4(a1)	! block 168
	sw	s2, 0(a1)	! block 168
	mv	a0, s0	! block 168
	subi	sp, sp, 72	! block 168
	sw	ra, 0(sp)	! block 168
	jal	ra, min_caml_create_array	! block 168
	lw	ra, 0(sp)	! block 168
	addi	sp, sp, 72	! block 168
	slli	t1, s1, 2	! block 168
	la	t0, dirvecs.2503
	add	t0, t0, t1	! block 168
	sw	a0, 0(t0)	! block 168
	slli	t1, s1, 2	! block 168
	la	t0, dirvecs.2503
	add	t0, t0, t1	! block 168
	lw	s3, 0(t0)	! block 168
	li	s2, 118	! block 168
loop.19632:
	blt	s2, zero, bge_else.22648
	li	a0, 3	! block 171
	la	tmp, l.15973
	flw	f8, 0(tmp)	! block 171
	subi	sp, sp, 72	! block 171
	sw	ra, 0(sp)	! block 171
	jal	ra, min_caml_create_float_array	! block 171
	lw	ra, 0(sp)	! block 171
	addi	sp, sp, 72	! block 171
	mv	s0, a0	! block 171
	la	t0, n_objects.2477
	lw	a0, 0(t0)	! block 171
	mv	a1, s0	! block 171
	subi	sp, sp, 72	! block 171
	sw	ra, 0(sp)	! block 171
	jal	ra, min_caml_create_array	! block 171
	lw	ra, 0(sp)	! block 171
	addi	sp, sp, 72	! block 171
	mv	t0, hp	! block 171
	addi	hp, hp, 8	! block 171
	sw	a0, 4(t0)	! block 171
	sw	s0, 0(t0)	! block 171
	slli	t1, s2, 2	! block 171
	add	t1, s3, t1	! block 171
	sw	t0, 0(t1)	! block 171
	subi	s2, s2, 1	! block 171
	beq zero, zero, 	loop.19632
	jal	zero, bge_cont.22649
bge_else.22648:
bge_cont.22649:
	subi	s1, s1, 1	! block 174
	beq zero, zero, 	loop.19615
	jal	zero, bge_cont.22647
bge_else.22646:
bge_cont.22647:
	li	a0, 9	! block 176
	mv	a1, zero	! block 176
	mv	a2, zero	! block 176
	subi	sp, sp, 72	! block 176
	sw	ra, 0(sp)	! block 176
	jal	ra, calc_dirvec_rows.2982	! block 176
	lw	ra, 0(sp)	! block 176
	addi	sp, sp, 72	! block 176
	li	s2, 4	! block 176
loop.19649:
	blt	s2, zero, bge_else.22650
	slli	t1, s2, 2	! block 178
	la	t0, dirvecs.2503
	add	t0, t0, t1	! block 178
	lw	t0, 0(t0)	! block 178
	mv	s6, t0	! block 178
	li	s3, 119	! block 178
loop.19652:
	blt	s3, zero, bge_else.22652
	slli	t0, s3, 2	! block 181
	add	t0, s6, t0	! block 181
	lw	t0, 0(t0)	! block 181
	la	t1, n_objects.2477
	lw	t1, 0(t1)	! block 181
	li	s0, 1	! block 181
	subi	t1, t1, 1	! block 181
	mv	s1, t0	! block 181
	mv	s4, t1	! block 181
loop.19656:
	blt	s4, zero, bge_else.22654
	slli	t1, s4, 2	! block 184
	la	t0, objects.2478
	add	t0, t0, t1	! block 184
	lw	a1, 0(t0)	! block 184
	lw	s5, 4(s1)	! block 184
	lw	a0, 0(s1)	! block 184
	lw	t1, 4(a1)	! block 184
	bne	t1, s0, beq_else.22656
	subi	sp, sp, 72	! block 186
	sw	ra, 0(sp)	! block 186
	jal	ra, setup_rect_table.2762	! block 186
	lw	ra, 0(sp)	! block 186
	addi	sp, sp, 72	! block 186
	slli	t0, s4, 2	! block 186
	add	t0, s5, t0	! block 186
	sw	a0, 0(t0)	! block 186
	jal	zero, beq_cont.22657
beq_else.22656:
	li	t0, 2	! block 187
	bne	t1, t0, beq_else.22658
	subi	sp, sp, 72	! block 188
	sw	ra, 0(sp)	! block 188
	jal	ra, setup_surface_table.2765	! block 188
	lw	ra, 0(sp)	! block 188
	addi	sp, sp, 72	! block 188
	slli	t0, s4, 2	! block 188
	add	t0, s5, t0	! block 188
	sw	a0, 0(t0)	! block 188
	jal	zero, beq_cont.22659
beq_else.22658:
	subi	sp, sp, 72	! block 189
	sw	ra, 0(sp)	! block 189
	jal	ra, setup_second_table.2768	! block 189
	lw	ra, 0(sp)	! block 189
	addi	sp, sp, 72	! block 189
	slli	t0, s4, 2	! block 189
	add	t0, s5, t0	! block 189
	sw	a0, 0(t0)	! block 189
beq_cont.22659:
beq_cont.22657:
	subi	t0, s4, 1	! block 191
	mv	t1, s1	! block 191
	mv	s1, t1	! block 191
	mv	s4, t0	! block 191
	beq zero, zero, 	loop.19656
	jal	zero, bge_cont.22655
bge_else.22654:
bge_cont.22655:
	subi	t0, s3, 1	! block 193
	mv	t1, s6	! block 193
	mv	s6, t1	! block 193
	mv	s3, t0	! block 193
	beq zero, zero, 	loop.19652
	jal	zero, bge_cont.22653
bge_else.22652:
bge_cont.22653:
	subi	t0, s2, 1	! block 195
	mv	s2, t0	! block 195
	beq zero, zero, 	loop.19649
	jal	zero, bge_cont.22651
bge_else.22650:
bge_cont.22651:
	lw	t1, 0(s10)	! block 197
	la	t0, light.2481
	flw	f0, 0(t0)	! block 197
	fsw	f0, 0(t1)	! block 197
	la	t0, light.2481
	flw	f0, 4(t0)	! block 197
	fsw	f0, 4(t1)	! block 197
	la	t0, light.2481
	flw	f0, 8(t0)	! block 197
	fsw	f0, 8(t1)	! block 197
	la	t0, n_objects.2477
	lw	t0, 0(t0)	! block 197
	li	s1, 1	! block 197
	subi	s2, t0, 1	! block 197
	mv	s0, s10	! block 197
loop.19684:
	blt	s2, zero, bge_else.22660
	slli	t1, s2, 2	! block 199
	la	t0, objects.2478
	add	t0, t0, t1	! block 199
	lw	a1, 0(t0)	! block 199
	lw	s3, 4(s0)	! block 199
	lw	a0, 0(s0)	! block 199
	lw	t1, 4(a1)	! block 199
	bne	t1, s1, beq_else.22662
	subi	sp, sp, 72	! block 201
	sw	ra, 0(sp)	! block 201
	jal	ra, setup_rect_table.2762	! block 201
	lw	ra, 0(sp)	! block 201
	addi	sp, sp, 72	! block 201
	slli	t0, s2, 2	! block 201
	add	t0, s3, t0	! block 201
	sw	a0, 0(t0)	! block 201
	jal	zero, beq_cont.22663
beq_else.22662:
	li	t0, 2	! block 202
	bne	t1, t0, beq_else.22664
	subi	sp, sp, 72	! block 203
	sw	ra, 0(sp)	! block 203
	jal	ra, setup_surface_table.2765	! block 203
	lw	ra, 0(sp)	! block 203
	addi	sp, sp, 72	! block 203
	slli	t0, s2, 2	! block 203
	add	t0, s3, t0	! block 203
	sw	a0, 0(t0)	! block 203
	jal	zero, beq_cont.22665
beq_else.22664:
	subi	sp, sp, 72	! block 204
	sw	ra, 0(sp)	! block 204
	jal	ra, setup_second_table.2768	! block 204
	lw	ra, 0(sp)	! block 204
	addi	sp, sp, 72	! block 204
	slli	t0, s2, 2	! block 204
	add	t0, s3, t0	! block 204
	sw	a0, 0(t0)	! block 204
beq_cont.22665:
beq_cont.22663:
	subi	s2, s2, 1	! block 206
	beq zero, zero, 	loop.19684
	jal	zero, bge_cont.22661
bge_else.22660:
bge_cont.22661:
	la	t0, n_objects.2477
	lw	t0, 0(t0)	! block 208
	subi	a0, t0, 1	! block 208
	blt	a0, zero, bge_else.22666
	slli	t1, a0, 2	! block 209
	la	t0, objects.2478
	add	t0, t0, t1	! block 209
	lw	a1, 0(t0)	! block 209
	lw	t1, 8(a1)	! block 209
	li	t0, 2	! block 209
	bne	t1, t0, beq_else.22668
	lw	t0, 28(a1)	! block 211
	flw	f0, 0(t0)	! block 211
	la	tmp, l.15922
	flw	f1, 0(tmp)	! block 211
	fless	t0, f0, f1	! block 211
	bne	t0, zero, beq_else.22670
	jal	zero, beq_cont.22671
beq_else.22670:
	lw	t1, 4(a1)	! block 214
	li	t0, 1	! block 214
	bne	t1, t0, beq_else.22672
	subi	sp, sp, 72	! block 215
	sw	ra, 0(sp)	! block 215
	jal	ra, setup_rect_reflection.3007	! block 215
	lw	ra, 0(sp)	! block 215
	addi	sp, sp, 72	! block 215
	jal	zero, beq_cont.22673
beq_else.22672:
	li	t0, 2	! block 216
	bne	t1, t0, beq_else.22674
	subi	sp, sp, 72	! block 217
	sw	ra, 0(sp)	! block 217
	jal	ra, setup_surface_reflection.3010	! block 217
	lw	ra, 0(sp)	! block 217
	addi	sp, sp, 72	! block 217
	jal	zero, beq_cont.22675
beq_else.22674:
beq_cont.22675:
beq_cont.22673:
beq_cont.22671:
	jal	zero, beq_cont.22669
beq_else.22668:
beq_cont.22669:
	jal	zero, bge_cont.22667
bge_else.22666:
bge_cont.22667:
	la	t0, scan_pitch.2496
	flw	f0, 0(t0)	! block 223
	la	t0, image_center.2495
	lw	t0, 4(t0)	! block 223
	sub	t0, zero, t0	! block 223
	itof	f1, t0	! block 223
	fmul	f2, f0, f1	! block 223
	la	t0, screeny_dir.2500
	flw	f0, 0(t0)	! block 223
	fmul	f0, f0, f2	! block 223
	la	t0, screenz_dir.2501
	flw	f1, 0(t0)	! block 223
	fadd	f8, f0, f1	! block 223
	la	t0, screeny_dir.2500
	flw	f0, 4(t0)	! block 223
	fmul	f0, f0, f2	! block 223
	la	t0, screenz_dir.2501
	flw	f1, 4(t0)	! block 223
	fadd	f9, f0, f1	! block 223
	la	t0, screeny_dir.2500
	flw	f0, 8(t0)	! block 223
	fmul	f0, f0, f2	! block 223
	la	t0, screenz_dir.2501
	flw	f1, 8(t0)	! block 223
	fadd	f10, f0, f1	! block 223
	la	t0, image_size.2494
	lw	t0, 0(t0)	! block 223
	subi	a1, t0, 1	! block 223
	lw	a0, -56(sp)	! block 223
	mv	a2, zero	! block 223
	subi	sp, sp, 72	! block 223
	sw	ra, 0(sp)	! block 223
	jal	ra, pretrace_pixels.2930	! block 223
	lw	ra, 0(sp)	! block 223
	addi	sp, sp, 72	! block 223
	li	s4, 0	! block 223
	lw	s3, -52(sp)	! block 223
	lw	s2, -56(sp)	! block 223
	mv	s0, s7	! block 223
	li	s5, 2	! block 223
	lw	s1, -48(sp)	! block 223
loop.19731:
	la	t0, image_size.2494
	lw	t0, 4(t0)	! block 224
	blt	s4, t0, bge_else.22676
	lw	s0, -4(sp)	! block 225
	lw	s1, -8(sp)	! block 225
	lw	s2, -12(sp)	! block 225
	lw	s3, -16(sp)	! block 225
	lw	s4, -20(sp)	! block 225
	lw	s5, -24(sp)	! block 225
	lw	s6, -28(sp)	! block 225
	lw	s7, -32(sp)	! block 225
	lw	s8, -36(sp)	! block 225
	lw	s9, -40(sp)	! block 225
	lw	s10, -44(sp)	! block 225
	ret
bge_else.22676:
	subi	t0, t0, 1	! block 226
	blt	s4, t0, bge_else.22677
	jal	zero, bge_cont.22678
bge_else.22677:
	addi	t0, s4, 1	! block 228
	la	t1, scan_pitch.2496
	flw	f0, 0(t1)	! block 228
	la	t1, image_center.2495
	lw	t1, 4(t1)	! block 228
	sub	t0, t0, t1	! block 228
	itof	f1, t0	! block 228
	fmul	f2, f0, f1	! block 228
	la	t0, screeny_dir.2500
	flw	f0, 0(t0)	! block 228
	fmul	f0, f0, f2	! block 228
	la	t0, screenz_dir.2501
	flw	f1, 0(t0)	! block 228
	fadd	f8, f0, f1	! block 228
	la	t0, screeny_dir.2500
	flw	f0, 4(t0)	! block 228
	fmul	f0, f0, f2	! block 228
	la	t0, screenz_dir.2501
	flw	f1, 4(t0)	! block 228
	fadd	f9, f0, f1	! block 228
	la	t0, screeny_dir.2500
	flw	f0, 8(t0)	! block 228
	fmul	f0, f0, f2	! block 228
	la	t0, screenz_dir.2501
	flw	f1, 8(t0)	! block 228
	fadd	f10, f0, f1	! block 228
	la	t0, image_size.2494
	lw	t0, 0(t0)	! block 228
	subi	a1, t0, 1	! block 228
	mv	a0, s0	! block 228
	mv	a2, s5	! block 228
	subi	sp, sp, 72	! block 228
	sw	ra, 0(sp)	! block 228
	jal	ra, pretrace_pixels.2930	! block 228
	lw	ra, 0(sp)	! block 228
	addi	sp, sp, 72	! block 228
bge_cont.22678:
	mv	a0, zero	! block 229
	mv	a1, s4	! block 229
	mv	a2, s3	! block 229
	mv	a3, s2	! block 229
	mv	a4, s0	! block 229
	mv	a5, s1	! block 229
	subi	sp, sp, 72	! block 229
	sw	ra, 0(sp)	! block 229
	jal	ra, scan_pixel.2941	! block 229
	lw	ra, 0(sp)	! block 229
	addi	sp, sp, 72	! block 229
	addi	s4, s4, 1	! block 229
	addi	s5, s5, 2	! block 229
	li	t0, 5	! block 229
	blt	s5, t0, bge_else.22679
	subi	s5, s5, 5	! block 230
	jal	zero, bge_cont.22680
bge_else.22679:
bge_cont.22680:
	mv	t0, s3	! block 232
	mv	s3, s2	! block 232
	mv	s2, s0	! block 232
	mv	s0, t0	! block 232
	beq zero, zero, 	loop.19731
_min_caml_start: # main entry point
	subi sp, sp, 4
	sw ra, 0(sp)
#	main program starts
	li	a0, 256	! block 1
	li	a2, 3	! block 1
	mv	a1, a0	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, rt.3015	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
#	main program ends
	lw ra, 0(sp)
	addi sp, sp, 4
	ret
