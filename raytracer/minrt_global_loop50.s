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
	.align 2
screen.2464:	 # Float array
	.word	0
	.word	0
	.word	0
	.align 2
viewpoint.2465:	 # Float array
	.word	0
	.word	0
	.word	0
	.align 2
light.2466:	 # Float array
	.word	0
	.word	0
	.word	0
	.align 2
beam.2467:	 # Float array
	.word	1132396544
	.align 2
sinit_1:
	.word	-1
	.align 2
and_net.2468:	 # Int array array
	.word	sinit_1
	.word	sinit_1
	.word	sinit_1
	.word	sinit_1
	.word	sinit_1
	.word	sinit_1
	.word	sinit_1
	.word	sinit_1
	.word	sinit_1
	.word	sinit_1
	.word	sinit_1
	.word	sinit_1
	.word	sinit_1
	.word	sinit_1
	.word	sinit_1
	.word	sinit_1
	.word	sinit_1
	.word	sinit_1
	.word	sinit_1
	.word	sinit_1
	.word	sinit_1
	.word	sinit_1
	.word	sinit_1
	.word	sinit_1
	.word	sinit_1
	.word	sinit_1
	.word	sinit_1
	.word	sinit_1
	.word	sinit_1
	.word	sinit_1
	.word	sinit_1
	.word	sinit_1
	.word	sinit_1
	.word	sinit_1
	.word	sinit_1
	.word	sinit_1
	.word	sinit_1
	.word	sinit_1
	.word	sinit_1
	.word	sinit_1
	.word	sinit_1
	.word	sinit_1
	.word	sinit_1
	.word	sinit_1
	.word	sinit_1
	.word	sinit_1
	.word	sinit_1
	.word	sinit_1
	.word	sinit_1
	.word	sinit_1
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
	.word	0
	.word	0
	.word	0
	.align 2
intersected_object_id.2474:	 # Int array
	.word	0
	.align 2
nvector.2475:	 # Float array
	.word	0
	.word	0
	.word	0
	.align 2
texture_color.2476:	 # Float array
	.word	0
	.word	0
	.word	0
	.align 2
diffuse_ray.2477:	 # Float array
	.word	0
	.word	0
	.word	0
	.align 2
rgb.2478:	 # Float array
	.word	0
	.word	0
	.word	0
	.align 2
image_size.2479:	 # Int array
	.word	0
	.word	0
	.align 2
image_center.2480:	 # Int array
	.word	0
	.word	0
	.align 2
scan_pitch.2481:	 # Float array
	.word	0
	.align 2
startp.2482:	 # Float array
	.word	0
	.word	0
	.word	0
	.align 2
startp_fast.2483:	 # Float array
	.word	0
	.word	0
	.word	0
	.align 2
screenx_dir.2484:	 # Float array
	.word	0
	.word	0
	.word	0
	.align 2
screeny_dir.2485:	 # Float array
	.word	0
	.word	0
	.word	0
	.align 2
screenz_dir.2486:	 # Float array
	.word	0
	.word	0
	.word	0
	.align 2
ptrace_dirvec.2487:	 # Float array
	.word	0
	.word	0
	.word	0
	.align 2
sinit_3:
	.align 2
sinit_4:
	.align 2
sinit_5:
	.align 2
dirvecs.2488:	 # (Float array * Float array array) array array
	.word	sinit_5
	.word	sinit_5
	.word	sinit_5
	.word	sinit_5
	.word	sinit_5
	.align 2
sinit_7:
	.word	0
	.word	0
	.word	0
	.align 2
sinit_6:
	.align 2
sinit_8:
	.word	sinit_6
	.word	sinit_6
	.word	sinit_6
	.word	sinit_6
	.word	sinit_6
	.word	sinit_6
	.word	sinit_6
	.word	sinit_6
	.word	sinit_6
	.word	sinit_6
	.word	sinit_6
	.word	sinit_6
	.word	sinit_6
	.word	sinit_6
	.word	sinit_6
	.word	sinit_6
	.word	sinit_6
	.word	sinit_6
	.word	sinit_6
	.word	sinit_6
	.word	sinit_6
	.word	sinit_6
	.word	sinit_6
	.word	sinit_6
	.word	sinit_6
	.word	sinit_6
	.word	sinit_6
	.word	sinit_6
	.word	sinit_6
	.word	sinit_6
	.word	sinit_6
	.word	sinit_6
	.word	sinit_6
	.word	sinit_6
	.word	sinit_6
	.word	sinit_6
	.word	sinit_6
	.word	sinit_6
	.word	sinit_6
	.word	sinit_6
	.word	sinit_6
	.word	sinit_6
	.word	sinit_6
	.word	sinit_6
	.word	sinit_6
	.word	sinit_6
	.word	sinit_6
	.word	sinit_6
	.word	sinit_6
	.word	sinit_6
	.word	sinit_6
	.word	sinit_6
	.word	sinit_6
	.word	sinit_6
	.word	sinit_6
	.word	sinit_6
	.word	sinit_6
	.word	sinit_6
	.word	sinit_6
	.word	sinit_6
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
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
	.word	0
	.word	sinit_9
	.word	sinit_10
	.word	0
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
l.19311:	 # 128.000000
	.word	1124073472
	.align 2
l.19110:	 # 0.900000
	.word	1063675494
	.align 2
l.18191:	 # 150.000000
	.word	1125515264
	.align 2
l.18124:	 # -150.000000
	.word	-1021968384
	.align 2
l.18009:	 # 0.100000
	.word	1036831949
	.align 2
l.17911:	 # -2.000000
	.word	-1073741824
	.align 2
l.17894:	 # 0.003906
	.word	998244352
	.align 2
l.17742:	 # 20.000000
	.word	1101004800
	.align 2
l.17741:	 # 0.050000
	.word	1028443341
	.align 2
l.17709:	 # 0.250000
	.word	1048576000
	.align 2
l.17677:	 # 10.000000
	.word	1092616192
	.align 2
l.17669:	 # 0.300000
	.word	1050253722
	.align 2
l.17668:	 # 255.000000
	.word	1132396544
	.align 2
l.17667:	 # 0.150000
	.word	1041865114
	.align 2
l.17657:	 # 3.141593
	.word	1078530011
	.align 2
l.17656:	 # 30.000000
	.word	1106247680
	.align 2
l.17651:	 # 15.000000
	.word	1097859072
	.align 2
l.17650:	 # 0.000100
	.word	953267991
	.align 2
l.17584:	 # 100000000.000000
	.word	1287568416
	.align 2
l.17524:	 # 1000000000.000000
	.word	1315859240
	.align 2
l.17235:	 # -0.100000
	.word	-1110651699
	.align 2
l.17167:	 # 0.010000
	.word	1008981770
	.align 2
l.17166:	 # -0.200000
	.word	-1102263091
	.align 2
l.16815:	 # -1.000000
	.word	-1082130432
	.align 2
l.16768:	 # 2.000000
	.word	1073741824
	.align 2
l.16571:	 # -200.000000
	.word	-1018691584
	.align 2
l.16568:	 # 200.000000
	.word	1128792064
	.align 2
l.16469:	 # 0.000000
	.word	0
	.align 2
l.16466:	 # 0.017453
	.word	1016003125
	.align 2
l.16455:	 # 0.076923
	.word	1033734617
	.align 2
l.16454:	 # 0.090909
	.word	1035611788
	.align 2
l.16453:	 # 0.111111
	.word	1038323257
	.align 2
l.16452:	 # 0.142857
	.word	1041385764
	.align 2
l.16451:	 # 0.200000
	.word	1045220557
	.align 2
l.16450:	 # 0.333333
	.word	1051372203
	.align 2
l.16448:	 # 0.437500
	.word	1054867456
	.align 2
l.16446:	 # 2.437500
	.word	1075576832
	.align 2
l.16410:	 # 0.000025
	.word	936380824
	.align 2
l.16409:	 # 0.001389
	.word	985009002
	.align 2
l.16408:	 # 0.041667
	.word	1026206380
	.align 2
l.16407:	 # 0.500000
	.word	1056964608
	.align 2
l.16405:	 # 0.000198
	.word	961547335
	.align 2
l.16404:	 # 0.008333
	.word	1007192197
	.align 2
l.16403:	 # 0.166667
	.word	1042983595
	.align 2
l.16402:	 # 1.000000
	.word	1065353216
	.text
	.global _min_caml_start
	.align 2
sin_reduce_to_pi.2509:
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 1
	fless	t0, f0, f1	! block 1
	bne	t0, zero, beq_else.22257	
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 2
	fsub	f5, f0, f1	! block 2
	la	tmp, pi_half.2493	
	flw	f0, 0(tmp)	! block 2
	fless	t0, f5, f0	! block 2
	bne	t0, zero, beq_else.22258	
	la	tmp, pi.2492	
	flw	f0, 0(tmp)	! block 4
	fsub	f5, f0, f5	! block 4
	la	tmp, pi_quarter.2494	
	flw	f0, 0(tmp)	! block 4
	fless	t0, f5, f0	! block 4
	bne	t0, zero, beq_else.22260	
	la	tmp, pi_half.2493	
	flw	f0, 0(tmp)	! block 6
	fsub	f0, f0, f5	! block 6
	fmul	f5, f0, f0	! block 6
	la	tmp, l.16402	
	flw	f4, 0(tmp)	! block 6
	la	tmp, l.16407	
	flw	f3, 0(tmp)	! block 6
	la	tmp, l.16408	
	flw	f2, 0(tmp)	! block 6
	la	tmp, l.16409	
	flw	f1, 0(tmp)	! block 6
	la	tmp, l.16410	
	flw	f0, 0(tmp)	! block 6
	fmul	f0, f0, f5	! block 6
	fsub	f0, f1, f0	! block 6
	fmul	f0, f0, f5	! block 6
	fsub	f0, f2, f0	! block 6
	fmul	f0, f0, f5	! block 6
	fsub	f0, f3, f0	! block 6
	fmul	f0, f0, f5	! block 6
	fsub	f0, f4, f0	! block 6
	jal	zero, beq_cont.22261	
beq_else.22260:
	fmul	f4, f5, f5	! block 7
	la	tmp, l.16402	
	flw	f3, 0(tmp)	! block 7
	la	tmp, l.16403	
	flw	f2, 0(tmp)	! block 7
	la	tmp, l.16404	
	flw	f1, 0(tmp)	! block 7
	la	tmp, l.16405	
	flw	f0, 0(tmp)	! block 7
	fmul	f0, f0, f4	! block 7
	fsub	f0, f1, f0	! block 7
	fmul	f0, f0, f4	! block 7
	fsub	f0, f2, f0	! block 7
	fmul	f0, f0, f4	! block 7
	fsub	f0, f3, f0	! block 7
	fmul	f0, f5, f0	! block 7
beq_cont.22261:
	jal	zero, beq_cont.22259	
beq_else.22258:
	la	tmp, pi_quarter.2494	
	flw	f0, 0(tmp)	! block 5
	fless	t0, f5, f0	! block 5
	bne	t0, zero, beq_else.22262	
	la	tmp, pi_half.2493	
	flw	f0, 0(tmp)	! block 9
	fsub	f0, f0, f5	! block 9
	fmul	f5, f0, f0	! block 9
	la	tmp, l.16402	
	flw	f4, 0(tmp)	! block 9
	la	tmp, l.16407	
	flw	f3, 0(tmp)	! block 9
	la	tmp, l.16408	
	flw	f2, 0(tmp)	! block 9
	la	tmp, l.16409	
	flw	f1, 0(tmp)	! block 9
	la	tmp, l.16410	
	flw	f0, 0(tmp)	! block 9
	fmul	f0, f0, f5	! block 9
	fsub	f0, f1, f0	! block 9
	fmul	f0, f0, f5	! block 9
	fsub	f0, f2, f0	! block 9
	fmul	f0, f0, f5	! block 9
	fsub	f0, f3, f0	! block 9
	fmul	f0, f0, f5	! block 9
	fsub	f0, f4, f0	! block 9
	jal	zero, beq_cont.22263	
beq_else.22262:
	fmul	f4, f5, f5	! block 10
	la	tmp, l.16402	
	flw	f3, 0(tmp)	! block 10
	la	tmp, l.16403	
	flw	f2, 0(tmp)	! block 10
	la	tmp, l.16404	
	flw	f1, 0(tmp)	! block 10
	la	tmp, l.16405	
	flw	f0, 0(tmp)	! block 10
	fmul	f0, f0, f4	! block 10
	fsub	f0, f1, f0	! block 10
	fmul	f0, f0, f4	! block 10
	fsub	f0, f2, f0	! block 10
	fmul	f0, f0, f4	! block 10
	fsub	f0, f3, f0	! block 10
	fmul	f0, f5, f0	! block 10
beq_cont.22263:
beq_cont.22259:
	fneg	f0, f0	! block 12
	ret
beq_else.22257:
	la	tmp, pi_half.2493	
	flw	f1, 0(tmp)	! block 3
	fless	t0, f0, f1	! block 3
	bne	t0, zero, beq_else.22264	
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 13
	fsub	f5, f1, f0	! block 13
	la	tmp, pi_quarter.2494	
	flw	f0, 0(tmp)	! block 13
	fless	t0, f5, f0	! block 13
	bne	t0, zero, beq_else.22265	
	la	tmp, pi_half.2493	
	flw	f0, 0(tmp)	! block 15
	fsub	f0, f0, f5	! block 15
	fmul	f5, f0, f0	! block 15
	la	tmp, l.16402	
	flw	f4, 0(tmp)	! block 15
	la	tmp, l.16407	
	flw	f3, 0(tmp)	! block 15
	la	tmp, l.16408	
	flw	f2, 0(tmp)	! block 15
	la	tmp, l.16409	
	flw	f1, 0(tmp)	! block 15
	la	tmp, l.16410	
	flw	f0, 0(tmp)	! block 15
	fmul	f0, f0, f5	! block 15
	fsub	f0, f1, f0	! block 15
	fmul	f0, f0, f5	! block 15
	fsub	f0, f2, f0	! block 15
	fmul	f0, f0, f5	! block 15
	fsub	f0, f3, f0	! block 15
	fmul	f0, f0, f5	! block 15
	fsub	f0, f4, f0	! block 15
	ret
beq_else.22265:
	fmul	f4, f5, f5	! block 16
	la	tmp, l.16402	
	flw	f3, 0(tmp)	! block 16
	la	tmp, l.16403	
	flw	f2, 0(tmp)	! block 16
	la	tmp, l.16404	
	flw	f1, 0(tmp)	! block 16
	la	tmp, l.16405	
	flw	f0, 0(tmp)	! block 16
	fmul	f0, f0, f4	! block 16
	fsub	f0, f1, f0	! block 16
	fmul	f0, f0, f4	! block 16
	fsub	f0, f2, f0	! block 16
	fmul	f0, f0, f4	! block 16
	fsub	f0, f3, f0	! block 16
	fmul	f0, f5, f0	! block 16
	ret
beq_else.22264:
	la	tmp, pi_quarter.2494	
	flw	f1, 0(tmp)	! block 14
	fless	t0, f0, f1	! block 14
	bne	t0, zero, beq_else.22266	
	la	tmp, pi_half.2493	
	flw	f1, 0(tmp)	! block 17
	fsub	f0, f1, f0	! block 17
	fmul	f5, f0, f0	! block 17
	la	tmp, l.16402	
	flw	f4, 0(tmp)	! block 17
	la	tmp, l.16407	
	flw	f3, 0(tmp)	! block 17
	la	tmp, l.16408	
	flw	f2, 0(tmp)	! block 17
	la	tmp, l.16409	
	flw	f1, 0(tmp)	! block 17
	la	tmp, l.16410	
	flw	f0, 0(tmp)	! block 17
	fmul	f0, f0, f5	! block 17
	fsub	f0, f1, f0	! block 17
	fmul	f0, f0, f5	! block 17
	fsub	f0, f2, f0	! block 17
	fmul	f0, f0, f5	! block 17
	fsub	f0, f3, f0	! block 17
	fmul	f0, f0, f5	! block 17
	fsub	f0, f4, f0	! block 17
	ret
beq_else.22266:
	fmul	f5, f0, f0	! block 18
	la	tmp, l.16402	
	flw	f4, 0(tmp)	! block 18
	la	tmp, l.16403	
	flw	f3, 0(tmp)	! block 18
	la	tmp, l.16404	
	flw	f2, 0(tmp)	! block 18
	la	tmp, l.16405	
	flw	f1, 0(tmp)	! block 18
	fmul	f1, f1, f5	! block 18
	fsub	f1, f2, f1	! block 18
	fmul	f1, f1, f5	! block 18
	fsub	f1, f3, f1	! block 18
	fmul	f1, f1, f5	! block 18
	fsub	f1, f4, f1	! block 18
	fmul	f0, f0, f1	! block 18
	ret
cos_reduce_to_pi.2517:
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 1
	fless	t0, f0, f1	! block 1
	bne	t0, zero, beq_else.22267	
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 2
	fsub	f1, f0, f1	! block 2
	la	tmp, pi_half.2493	
	flw	f0, 0(tmp)	! block 2
	fless	t0, f1, f0	! block 2
	bne	t0, zero, beq_else.22268	
	la	tmp, pi.2492	
	flw	f0, 0(tmp)	! block 4
	fsub	f1, f0, f1	! block 4
	la	tmp, pi_quarter.2494	
	flw	f0, 0(tmp)	! block 4
	fless	t0, f1, f0	! block 4
	bne	t0, zero, beq_else.22270	
	la	tmp, pi_half.2493	
	flw	f0, 0(tmp)	! block 6
	fsub	f5, f0, f1	! block 6
	fmul	f4, f5, f5	! block 6
	la	tmp, l.16402	
	flw	f3, 0(tmp)	! block 6
	la	tmp, l.16403	
	flw	f2, 0(tmp)	! block 6
	la	tmp, l.16404	
	flw	f1, 0(tmp)	! block 6
	la	tmp, l.16405	
	flw	f0, 0(tmp)	! block 6
	fmul	f0, f0, f4	! block 6
	fsub	f0, f1, f0	! block 6
	fmul	f0, f0, f4	! block 6
	fsub	f0, f2, f0	! block 6
	fmul	f0, f0, f4	! block 6
	fsub	f0, f3, f0	! block 6
	fmul	f0, f5, f0	! block 6
	jal	zero, beq_cont.22271	
beq_else.22270:
	fmul	f5, f1, f1	! block 7
	la	tmp, l.16402	
	flw	f4, 0(tmp)	! block 7
	la	tmp, l.16407	
	flw	f3, 0(tmp)	! block 7
	la	tmp, l.16408	
	flw	f2, 0(tmp)	! block 7
	la	tmp, l.16409	
	flw	f1, 0(tmp)	! block 7
	la	tmp, l.16410	
	flw	f0, 0(tmp)	! block 7
	fmul	f0, f0, f5	! block 7
	fsub	f0, f1, f0	! block 7
	fmul	f0, f0, f5	! block 7
	fsub	f0, f2, f0	! block 7
	fmul	f0, f0, f5	! block 7
	fsub	f0, f3, f0	! block 7
	fmul	f0, f0, f5	! block 7
	fsub	f0, f4, f0	! block 7
beq_cont.22271:
	fneg	f0, f0	! block 8
	jal	zero, beq_cont.22269	
beq_else.22268:
	la	tmp, pi_quarter.2494	
	flw	f0, 0(tmp)	! block 5
	fless	t0, f1, f0	! block 5
	bne	t0, zero, beq_else.22272	
	la	tmp, pi_half.2493	
	flw	f0, 0(tmp)	! block 9
	fsub	f5, f0, f1	! block 9
	fmul	f4, f5, f5	! block 9
	la	tmp, l.16402	
	flw	f3, 0(tmp)	! block 9
	la	tmp, l.16403	
	flw	f2, 0(tmp)	! block 9
	la	tmp, l.16404	
	flw	f1, 0(tmp)	! block 9
	la	tmp, l.16405	
	flw	f0, 0(tmp)	! block 9
	fmul	f0, f0, f4	! block 9
	fsub	f0, f1, f0	! block 9
	fmul	f0, f0, f4	! block 9
	fsub	f0, f2, f0	! block 9
	fmul	f0, f0, f4	! block 9
	fsub	f0, f3, f0	! block 9
	fmul	f0, f5, f0	! block 9
	jal	zero, beq_cont.22273	
beq_else.22272:
	fmul	f5, f1, f1	! block 10
	la	tmp, l.16402	
	flw	f4, 0(tmp)	! block 10
	la	tmp, l.16407	
	flw	f3, 0(tmp)	! block 10
	la	tmp, l.16408	
	flw	f2, 0(tmp)	! block 10
	la	tmp, l.16409	
	flw	f1, 0(tmp)	! block 10
	la	tmp, l.16410	
	flw	f0, 0(tmp)	! block 10
	fmul	f0, f0, f5	! block 10
	fsub	f0, f1, f0	! block 10
	fmul	f0, f0, f5	! block 10
	fsub	f0, f2, f0	! block 10
	fmul	f0, f0, f5	! block 10
	fsub	f0, f3, f0	! block 10
	fmul	f0, f0, f5	! block 10
	fsub	f0, f4, f0	! block 10
beq_cont.22273:
beq_cont.22269:
	fneg	f0, f0	! block 12
	ret
beq_else.22267:
	la	tmp, pi_half.2493	
	flw	f1, 0(tmp)	! block 3
	fless	t0, f0, f1	! block 3
	bne	t0, zero, beq_else.22274	
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 13
	fsub	f1, f1, f0	! block 13
	la	tmp, pi_quarter.2494	
	flw	f0, 0(tmp)	! block 13
	fless	t0, f1, f0	! block 13
	bne	t0, zero, beq_else.22275	
	la	tmp, pi_half.2493	
	flw	f0, 0(tmp)	! block 15
	fsub	f5, f0, f1	! block 15
	fmul	f4, f5, f5	! block 15
	la	tmp, l.16402	
	flw	f3, 0(tmp)	! block 15
	la	tmp, l.16403	
	flw	f2, 0(tmp)	! block 15
	la	tmp, l.16404	
	flw	f1, 0(tmp)	! block 15
	la	tmp, l.16405	
	flw	f0, 0(tmp)	! block 15
	fmul	f0, f0, f4	! block 15
	fsub	f0, f1, f0	! block 15
	fmul	f0, f0, f4	! block 15
	fsub	f0, f2, f0	! block 15
	fmul	f0, f0, f4	! block 15
	fsub	f0, f3, f0	! block 15
	fmul	f0, f5, f0	! block 15
	jal	zero, beq_cont.22276	
beq_else.22275:
	fmul	f5, f1, f1	! block 16
	la	tmp, l.16402	
	flw	f4, 0(tmp)	! block 16
	la	tmp, l.16407	
	flw	f3, 0(tmp)	! block 16
	la	tmp, l.16408	
	flw	f2, 0(tmp)	! block 16
	la	tmp, l.16409	
	flw	f1, 0(tmp)	! block 16
	la	tmp, l.16410	
	flw	f0, 0(tmp)	! block 16
	fmul	f0, f0, f5	! block 16
	fsub	f0, f1, f0	! block 16
	fmul	f0, f0, f5	! block 16
	fsub	f0, f2, f0	! block 16
	fmul	f0, f0, f5	! block 16
	fsub	f0, f3, f0	! block 16
	fmul	f0, f0, f5	! block 16
	fsub	f0, f4, f0	! block 16
beq_cont.22276:
	fneg	f0, f0	! block 17
	ret
beq_else.22274:
	la	tmp, pi_quarter.2494	
	flw	f1, 0(tmp)	! block 14
	fless	t0, f0, f1	! block 14
	bne	t0, zero, beq_else.22277	
	la	tmp, pi_half.2493	
	flw	f1, 0(tmp)	! block 18
	fsub	f5, f1, f0	! block 18
	fmul	f4, f5, f5	! block 18
	la	tmp, l.16402	
	flw	f3, 0(tmp)	! block 18
	la	tmp, l.16403	
	flw	f2, 0(tmp)	! block 18
	la	tmp, l.16404	
	flw	f1, 0(tmp)	! block 18
	la	tmp, l.16405	
	flw	f0, 0(tmp)	! block 18
	fmul	f0, f0, f4	! block 18
	fsub	f0, f1, f0	! block 18
	fmul	f0, f0, f4	! block 18
	fsub	f0, f2, f0	! block 18
	fmul	f0, f0, f4	! block 18
	fsub	f0, f3, f0	! block 18
	fmul	f0, f5, f0	! block 18
	ret
beq_else.22277:
	fmul	f5, f0, f0	! block 19
	la	tmp, l.16402	
	flw	f4, 0(tmp)	! block 19
	la	tmp, l.16407	
	flw	f3, 0(tmp)	! block 19
	la	tmp, l.16408	
	flw	f2, 0(tmp)	! block 19
	la	tmp, l.16409	
	flw	f1, 0(tmp)	! block 19
	la	tmp, l.16410	
	flw	f0, 0(tmp)	! block 19
	fmul	f0, f0, f5	! block 19
	fsub	f0, f1, f0	! block 19
	fmul	f0, f0, f5	! block 19
	fsub	f0, f2, f0	! block 19
	fmul	f0, f0, f5	! block 19
	fsub	f0, f3, f0	! block 19
	fmul	f0, f0, f5	! block 19
	fsub	f0, f4, f0	! block 19
	ret
atan_reduce.2521:
	la	tmp, l.16446	
	flw	f1, 0(tmp)	! block 1
	fless	t0, f0, f1	! block 1
	bne	t0, zero, beq_else.22278	
	la	tmp, l.16402	
	flw	f2, 0(tmp)	! block 2
	finv	f0, f0	! block 2
	fmul	f3, f2, f0	! block 2
	fmul	f5, f3, f3	! block 2
	la	tmp, l.16450	
	flw	f6, 0(tmp)	! block 2
	la	tmp, l.16451	
	flw	f8, 0(tmp)	! block 2
	la	tmp, l.16452	
	flw	f7, 0(tmp)	! block 2
	la	tmp, l.16453	
	flw	f4, 0(tmp)	! block 2
	la	tmp, l.16454	
	flw	f1, 0(tmp)	! block 2
	la	tmp, l.16455	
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
beq_else.22278:
	la	tmp, l.16448	
	flw	f1, 0(tmp)	! block 3
	fless	t0, f0, f1	! block 3
	bne	t0, zero, beq_else.22279	
	la	tmp, l.16402	
	flw	f2, 0(tmp)	! block 4
	fsub	f1, f0, f2	! block 4
	fadd	f0, f2, f0	! block 4
	finv	f0, f0	! block 4
	fmul	f3, f1, f0	! block 4
	fmul	f5, f3, f3	! block 4
	la	tmp, l.16450	
	flw	f6, 0(tmp)	! block 4
	la	tmp, l.16451	
	flw	f8, 0(tmp)	! block 4
	la	tmp, l.16452	
	flw	f7, 0(tmp)	! block 4
	la	tmp, l.16453	
	flw	f4, 0(tmp)	! block 4
	la	tmp, l.16454	
	flw	f1, 0(tmp)	! block 4
	la	tmp, l.16455	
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
beq_else.22279:
	fmul	f5, f0, f0	! block 5
	la	tmp, l.16402	
	flw	f4, 0(tmp)	! block 5
	la	tmp, l.16450	
	flw	f6, 0(tmp)	! block 5
	la	tmp, l.16451	
	flw	f8, 0(tmp)	! block 5
	la	tmp, l.16452	
	flw	f7, 0(tmp)	! block 5
	la	tmp, l.16453	
	flw	f3, 0(tmp)	! block 5
	la	tmp, l.16454	
	flw	f2, 0(tmp)	! block 5
	la	tmp, l.16455	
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
	read_float	f1	! block 1
	la	tmp, l.16466	
	flw	f0, 0(tmp)	! block 1
	fmul	f4, f1, f0	! block 1
	la	tmp, inv_two_pi.2496	
	flw	f0, 0(tmp)	! block 1
	fmul	f0, f0, f4	! block 1
	floor	f1, f0	! block 1
	la	tmp, two_pi.2495	
	flw	f0, 0(tmp)	! block 1
	fmul	f0, f1, f0	! block 1
	fsub	f0, f4, f0	! block 1
	la	tmp, l.16469	
	flw	f1, 0(tmp)	! block 1
	fless	t0, f1, f0	! block 1
	bne	t0, zero, beq_else.22280	
	la	tmp, two_pi.2495	
	flw	f1, 0(tmp)	! block 2
	fadd	f0, f0, f1	! block 2
	jal	zero, beq_cont.22281	
beq_else.22280:
beq_cont.22281:
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 4
	fless	t0, f0, f1	! block 4
	bne	t0, zero, beq_else.22282	
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 5
	fsub	f1, f0, f1	! block 5
	la	tmp, pi_half.2493	
	flw	f0, 0(tmp)	! block 5
	fless	t0, f1, f0	! block 5
	bne	t0, zero, beq_else.22284	
	la	tmp, pi.2492	
	flw	f0, 0(tmp)	! block 7
	fsub	f1, f0, f1	! block 7
	la	tmp, pi_quarter.2494	
	flw	f0, 0(tmp)	! block 7
	fless	t0, f1, f0	! block 7
	bne	t0, zero, beq_else.22286	
	la	tmp, pi_half.2493	
	flw	f0, 0(tmp)	! block 9
	fsub	f6, f0, f1	! block 9
	fmul	f5, f6, f6	! block 9
	la	tmp, l.16402	
	flw	f3, 0(tmp)	! block 9
	la	tmp, l.16403	
	flw	f2, 0(tmp)	! block 9
	la	tmp, l.16404	
	flw	f1, 0(tmp)	! block 9
	la	tmp, l.16405	
	flw	f0, 0(tmp)	! block 9
	fmul	f0, f0, f5	! block 9
	fsub	f0, f1, f0	! block 9
	fmul	f0, f0, f5	! block 9
	fsub	f0, f2, f0	! block 9
	fmul	f0, f0, f5	! block 9
	fsub	f0, f3, f0	! block 9
	fmul	f0, f6, f0	! block 9
	jal	zero, beq_cont.22287	
beq_else.22286:
	fmul	f6, f1, f1	! block 10
	la	tmp, l.16402	
	flw	f5, 0(tmp)	! block 10
	la	tmp, l.16407	
	flw	f3, 0(tmp)	! block 10
	la	tmp, l.16408	
	flw	f2, 0(tmp)	! block 10
	la	tmp, l.16409	
	flw	f1, 0(tmp)	! block 10
	la	tmp, l.16410	
	flw	f0, 0(tmp)	! block 10
	fmul	f0, f0, f6	! block 10
	fsub	f0, f1, f0	! block 10
	fmul	f0, f0, f6	! block 10
	fsub	f0, f2, f0	! block 10
	fmul	f0, f0, f6	! block 10
	fsub	f0, f3, f0	! block 10
	fmul	f0, f0, f6	! block 10
	fsub	f0, f5, f0	! block 10
beq_cont.22287:
	fneg	f0, f0	! block 11
	jal	zero, beq_cont.22285	
beq_else.22284:
	la	tmp, pi_quarter.2494	
	flw	f0, 0(tmp)	! block 8
	fless	t0, f1, f0	! block 8
	bne	t0, zero, beq_else.22288	
	la	tmp, pi_half.2493	
	flw	f0, 0(tmp)	! block 12
	fsub	f6, f0, f1	! block 12
	fmul	f5, f6, f6	! block 12
	la	tmp, l.16402	
	flw	f3, 0(tmp)	! block 12
	la	tmp, l.16403	
	flw	f2, 0(tmp)	! block 12
	la	tmp, l.16404	
	flw	f1, 0(tmp)	! block 12
	la	tmp, l.16405	
	flw	f0, 0(tmp)	! block 12
	fmul	f0, f0, f5	! block 12
	fsub	f0, f1, f0	! block 12
	fmul	f0, f0, f5	! block 12
	fsub	f0, f2, f0	! block 12
	fmul	f0, f0, f5	! block 12
	fsub	f0, f3, f0	! block 12
	fmul	f0, f6, f0	! block 12
	jal	zero, beq_cont.22289	
beq_else.22288:
	fmul	f6, f1, f1	! block 13
	la	tmp, l.16402	
	flw	f5, 0(tmp)	! block 13
	la	tmp, l.16407	
	flw	f3, 0(tmp)	! block 13
	la	tmp, l.16408	
	flw	f2, 0(tmp)	! block 13
	la	tmp, l.16409	
	flw	f1, 0(tmp)	! block 13
	la	tmp, l.16410	
	flw	f0, 0(tmp)	! block 13
	fmul	f0, f0, f6	! block 13
	fsub	f0, f1, f0	! block 13
	fmul	f0, f0, f6	! block 13
	fsub	f0, f2, f0	! block 13
	fmul	f0, f0, f6	! block 13
	fsub	f0, f3, f0	! block 13
	fmul	f0, f0, f6	! block 13
	fsub	f0, f5, f0	! block 13
beq_cont.22289:
beq_cont.22285:
	fneg	f5, f0	! block 15
	jal	zero, beq_cont.22283	
beq_else.22282:
	la	tmp, pi_half.2493	
	flw	f1, 0(tmp)	! block 6
	fless	t0, f0, f1	! block 6
	bne	t0, zero, beq_else.22290	
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 16
	fsub	f1, f1, f0	! block 16
	la	tmp, pi_quarter.2494	
	flw	f0, 0(tmp)	! block 16
	fless	t0, f1, f0	! block 16
	bne	t0, zero, beq_else.22292	
	la	tmp, pi_half.2493	
	flw	f0, 0(tmp)	! block 18
	fsub	f6, f0, f1	! block 18
	fmul	f5, f6, f6	! block 18
	la	tmp, l.16402	
	flw	f3, 0(tmp)	! block 18
	la	tmp, l.16403	
	flw	f2, 0(tmp)	! block 18
	la	tmp, l.16404	
	flw	f1, 0(tmp)	! block 18
	la	tmp, l.16405	
	flw	f0, 0(tmp)	! block 18
	fmul	f0, f0, f5	! block 18
	fsub	f0, f1, f0	! block 18
	fmul	f0, f0, f5	! block 18
	fsub	f0, f2, f0	! block 18
	fmul	f0, f0, f5	! block 18
	fsub	f0, f3, f0	! block 18
	fmul	f0, f6, f0	! block 18
	jal	zero, beq_cont.22293	
beq_else.22292:
	fmul	f6, f1, f1	! block 19
	la	tmp, l.16402	
	flw	f5, 0(tmp)	! block 19
	la	tmp, l.16407	
	flw	f3, 0(tmp)	! block 19
	la	tmp, l.16408	
	flw	f2, 0(tmp)	! block 19
	la	tmp, l.16409	
	flw	f1, 0(tmp)	! block 19
	la	tmp, l.16410	
	flw	f0, 0(tmp)	! block 19
	fmul	f0, f0, f6	! block 19
	fsub	f0, f1, f0	! block 19
	fmul	f0, f0, f6	! block 19
	fsub	f0, f2, f0	! block 19
	fmul	f0, f0, f6	! block 19
	fsub	f0, f3, f0	! block 19
	fmul	f0, f0, f6	! block 19
	fsub	f0, f5, f0	! block 19
beq_cont.22293:
	fneg	f5, f0	! block 20
	jal	zero, beq_cont.22291	
beq_else.22290:
	la	tmp, pi_quarter.2494	
	flw	f1, 0(tmp)	! block 17
	fless	t0, f0, f1	! block 17
	bne	t0, zero, beq_else.22294	
	la	tmp, pi_half.2493	
	flw	f1, 0(tmp)	! block 21
	fsub	f6, f1, f0	! block 21
	fmul	f5, f6, f6	! block 21
	la	tmp, l.16402	
	flw	f3, 0(tmp)	! block 21
	la	tmp, l.16403	
	flw	f2, 0(tmp)	! block 21
	la	tmp, l.16404	
	flw	f1, 0(tmp)	! block 21
	la	tmp, l.16405	
	flw	f0, 0(tmp)	! block 21
	fmul	f0, f0, f5	! block 21
	fsub	f0, f1, f0	! block 21
	fmul	f0, f0, f5	! block 21
	fsub	f0, f2, f0	! block 21
	fmul	f0, f0, f5	! block 21
	fsub	f0, f3, f0	! block 21
	fmul	f5, f6, f0	! block 21
	jal	zero, beq_cont.22295	
beq_else.22294:
	fmul	f6, f0, f0	! block 22
	la	tmp, l.16402	
	flw	f5, 0(tmp)	! block 22
	la	tmp, l.16407	
	flw	f3, 0(tmp)	! block 22
	la	tmp, l.16408	
	flw	f2, 0(tmp)	! block 22
	la	tmp, l.16409	
	flw	f1, 0(tmp)	! block 22
	la	tmp, l.16410	
	flw	f0, 0(tmp)	! block 22
	fmul	f0, f0, f6	! block 22
	fsub	f0, f1, f0	! block 22
	fmul	f0, f0, f6	! block 22
	fsub	f0, f2, f0	! block 22
	fmul	f0, f0, f6	! block 22
	fsub	f0, f3, f0	! block 22
	fmul	f0, f0, f6	! block 22
	fsub	f5, f5, f0	! block 22
beq_cont.22295:
beq_cont.22291:
beq_cont.22283:
	la	tmp, inv_two_pi.2496	
	flw	f0, 0(tmp)	! block 25
	fmul	f0, f0, f4	! block 25
	floor	f1, f0	! block 25
	la	tmp, two_pi.2495	
	flw	f0, 0(tmp)	! block 25
	fmul	f0, f1, f0	! block 25
	fsub	f0, f4, f0	! block 25
	la	tmp, l.16469	
	flw	f1, 0(tmp)	! block 25
	fless	t0, f1, f0	! block 25
	bne	t0, zero, beq_else.22296	
	la	tmp, two_pi.2495	
	flw	f1, 0(tmp)	! block 26
	fadd	f0, f0, f1	! block 26
	jal	zero, beq_cont.22297	
beq_else.22296:
beq_cont.22297:
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 28
	fless	t0, f0, f1	! block 28
	bne	t0, zero, beq_else.22298	
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 29
	fsub	f6, f0, f1	! block 29
	la	tmp, pi_half.2493	
	flw	f0, 0(tmp)	! block 29
	fless	t0, f6, f0	! block 29
	bne	t0, zero, beq_else.22300	
	la	tmp, pi.2492	
	flw	f0, 0(tmp)	! block 31
	fsub	f6, f0, f6	! block 31
	la	tmp, pi_quarter.2494	
	flw	f0, 0(tmp)	! block 31
	fless	t0, f6, f0	! block 31
	bne	t0, zero, beq_else.22302	
	la	tmp, pi_half.2493	
	flw	f0, 0(tmp)	! block 33
	fsub	f0, f0, f6	! block 33
	fmul	f6, f0, f0	! block 33
	la	tmp, l.16402	
	flw	f4, 0(tmp)	! block 33
	la	tmp, l.16407	
	flw	f3, 0(tmp)	! block 33
	la	tmp, l.16408	
	flw	f2, 0(tmp)	! block 33
	la	tmp, l.16409	
	flw	f1, 0(tmp)	! block 33
	la	tmp, l.16410	
	flw	f0, 0(tmp)	! block 33
	fmul	f0, f0, f6	! block 33
	fsub	f0, f1, f0	! block 33
	fmul	f0, f0, f6	! block 33
	fsub	f0, f2, f0	! block 33
	fmul	f0, f0, f6	! block 33
	fsub	f0, f3, f0	! block 33
	fmul	f0, f0, f6	! block 33
	fsub	f0, f4, f0	! block 33
	jal	zero, beq_cont.22303	
beq_else.22302:
	fmul	f4, f6, f6	! block 34
	la	tmp, l.16402	
	flw	f3, 0(tmp)	! block 34
	la	tmp, l.16403	
	flw	f2, 0(tmp)	! block 34
	la	tmp, l.16404	
	flw	f1, 0(tmp)	! block 34
	la	tmp, l.16405	
	flw	f0, 0(tmp)	! block 34
	fmul	f0, f0, f4	! block 34
	fsub	f0, f1, f0	! block 34
	fmul	f0, f0, f4	! block 34
	fsub	f0, f2, f0	! block 34
	fmul	f0, f0, f4	! block 34
	fsub	f0, f3, f0	! block 34
	fmul	f0, f6, f0	! block 34
beq_cont.22303:
	jal	zero, beq_cont.22301	
beq_else.22300:
	la	tmp, pi_quarter.2494	
	flw	f0, 0(tmp)	! block 32
	fless	t0, f6, f0	! block 32
	bne	t0, zero, beq_else.22304	
	la	tmp, pi_half.2493	
	flw	f0, 0(tmp)	! block 36
	fsub	f0, f0, f6	! block 36
	fmul	f6, f0, f0	! block 36
	la	tmp, l.16402	
	flw	f4, 0(tmp)	! block 36
	la	tmp, l.16407	
	flw	f3, 0(tmp)	! block 36
	la	tmp, l.16408	
	flw	f2, 0(tmp)	! block 36
	la	tmp, l.16409	
	flw	f1, 0(tmp)	! block 36
	la	tmp, l.16410	
	flw	f0, 0(tmp)	! block 36
	fmul	f0, f0, f6	! block 36
	fsub	f0, f1, f0	! block 36
	fmul	f0, f0, f6	! block 36
	fsub	f0, f2, f0	! block 36
	fmul	f0, f0, f6	! block 36
	fsub	f0, f3, f0	! block 36
	fmul	f0, f0, f6	! block 36
	fsub	f0, f4, f0	! block 36
	jal	zero, beq_cont.22305	
beq_else.22304:
	fmul	f4, f6, f6	! block 37
	la	tmp, l.16402	
	flw	f3, 0(tmp)	! block 37
	la	tmp, l.16403	
	flw	f2, 0(tmp)	! block 37
	la	tmp, l.16404	
	flw	f1, 0(tmp)	! block 37
	la	tmp, l.16405	
	flw	f0, 0(tmp)	! block 37
	fmul	f0, f0, f4	! block 37
	fsub	f0, f1, f0	! block 37
	fmul	f0, f0, f4	! block 37
	fsub	f0, f2, f0	! block 37
	fmul	f0, f0, f4	! block 37
	fsub	f0, f3, f0	! block 37
	fmul	f0, f6, f0	! block 37
beq_cont.22305:
beq_cont.22301:
	fneg	f4, f0	! block 39
	jal	zero, beq_cont.22299	
beq_else.22298:
	la	tmp, pi_half.2493	
	flw	f1, 0(tmp)	! block 30
	fless	t0, f0, f1	! block 30
	bne	t0, zero, beq_else.22306	
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 40
	fsub	f6, f1, f0	! block 40
	la	tmp, pi_quarter.2494	
	flw	f0, 0(tmp)	! block 40
	fless	t0, f6, f0	! block 40
	bne	t0, zero, beq_else.22308	
	la	tmp, pi_half.2493	
	flw	f0, 0(tmp)	! block 42
	fsub	f0, f0, f6	! block 42
	fmul	f6, f0, f0	! block 42
	la	tmp, l.16402	
	flw	f4, 0(tmp)	! block 42
	la	tmp, l.16407	
	flw	f3, 0(tmp)	! block 42
	la	tmp, l.16408	
	flw	f2, 0(tmp)	! block 42
	la	tmp, l.16409	
	flw	f1, 0(tmp)	! block 42
	la	tmp, l.16410	
	flw	f0, 0(tmp)	! block 42
	fmul	f0, f0, f6	! block 42
	fsub	f0, f1, f0	! block 42
	fmul	f0, f0, f6	! block 42
	fsub	f0, f2, f0	! block 42
	fmul	f0, f0, f6	! block 42
	fsub	f0, f3, f0	! block 42
	fmul	f0, f0, f6	! block 42
	fsub	f4, f4, f0	! block 42
	jal	zero, beq_cont.22309	
beq_else.22308:
	fmul	f4, f6, f6	! block 43
	la	tmp, l.16402	
	flw	f3, 0(tmp)	! block 43
	la	tmp, l.16403	
	flw	f2, 0(tmp)	! block 43
	la	tmp, l.16404	
	flw	f1, 0(tmp)	! block 43
	la	tmp, l.16405	
	flw	f0, 0(tmp)	! block 43
	fmul	f0, f0, f4	! block 43
	fsub	f0, f1, f0	! block 43
	fmul	f0, f0, f4	! block 43
	fsub	f0, f2, f0	! block 43
	fmul	f0, f0, f4	! block 43
	fsub	f0, f3, f0	! block 43
	fmul	f4, f6, f0	! block 43
beq_cont.22309:
	jal	zero, beq_cont.22307	
beq_else.22306:
	la	tmp, pi_quarter.2494	
	flw	f1, 0(tmp)	! block 41
	fless	t0, f0, f1	! block 41
	bne	t0, zero, beq_else.22310	
	la	tmp, pi_half.2493	
	flw	f1, 0(tmp)	! block 45
	fsub	f0, f1, f0	! block 45
	fmul	f6, f0, f0	! block 45
	la	tmp, l.16402	
	flw	f4, 0(tmp)	! block 45
	la	tmp, l.16407	
	flw	f3, 0(tmp)	! block 45
	la	tmp, l.16408	
	flw	f2, 0(tmp)	! block 45
	la	tmp, l.16409	
	flw	f1, 0(tmp)	! block 45
	la	tmp, l.16410	
	flw	f0, 0(tmp)	! block 45
	fmul	f0, f0, f6	! block 45
	fsub	f0, f1, f0	! block 45
	fmul	f0, f0, f6	! block 45
	fsub	f0, f2, f0	! block 45
	fmul	f0, f0, f6	! block 45
	fsub	f0, f3, f0	! block 45
	fmul	f0, f0, f6	! block 45
	fsub	f4, f4, f0	! block 45
	jal	zero, beq_cont.22311	
beq_else.22310:
	fmul	f6, f0, f0	! block 46
	la	tmp, l.16402	
	flw	f4, 0(tmp)	! block 46
	la	tmp, l.16403	
	flw	f3, 0(tmp)	! block 46
	la	tmp, l.16404	
	flw	f2, 0(tmp)	! block 46
	la	tmp, l.16405	
	flw	f1, 0(tmp)	! block 46
	fmul	f1, f1, f6	! block 46
	fsub	f1, f2, f1	! block 46
	fmul	f1, f1, f6	! block 46
	fsub	f1, f3, f1	! block 46
	fmul	f1, f1, f6	! block 46
	fsub	f1, f4, f1	! block 46
	fmul	f4, f1, f0	! block 46
beq_cont.22311:
beq_cont.22307:
beq_cont.22299:
	read_float	f1	! block 49
	la	tmp, l.16466	
	flw	f0, 0(tmp)	! block 49
	fmul	f2, f1, f0	! block 49
	la	tmp, inv_two_pi.2496	
	flw	f0, 0(tmp)	! block 49
	fmul	f0, f0, f2	! block 49
	floor	f1, f0	! block 49
	la	tmp, two_pi.2495	
	flw	f0, 0(tmp)	! block 49
	fmul	f0, f1, f0	! block 49
	fsub	f0, f2, f0	! block 49
	la	tmp, l.16469	
	flw	f1, 0(tmp)	! block 49
	fless	t0, f1, f0	! block 49
	bne	t0, zero, beq_else.22312	
	la	tmp, two_pi.2495	
	flw	f1, 0(tmp)	! block 50
	fadd	f0, f0, f1	! block 50
	jal	zero, beq_cont.22313	
beq_else.22312:
beq_cont.22313:
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 52
	fless	t0, f0, f1	! block 52
	bne	t0, zero, beq_else.22314	
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 53
	fsub	f1, f0, f1	! block 53
	la	tmp, pi_half.2493	
	flw	f0, 0(tmp)	! block 53
	fless	t0, f1, f0	! block 53
	bne	t0, zero, beq_else.22316	
	la	tmp, pi.2492	
	flw	f0, 0(tmp)	! block 55
	fsub	f1, f0, f1	! block 55
	la	tmp, pi_quarter.2494	
	flw	f0, 0(tmp)	! block 55
	fless	t0, f1, f0	! block 55
	bne	t0, zero, beq_else.22318	
	la	tmp, pi_half.2493	
	flw	f0, 0(tmp)	! block 57
	fsub	f8, f0, f1	! block 57
	fmul	f7, f8, f8	! block 57
	la	tmp, l.16402	
	flw	f6, 0(tmp)	! block 57
	la	tmp, l.16403	
	flw	f3, 0(tmp)	! block 57
	la	tmp, l.16404	
	flw	f1, 0(tmp)	! block 57
	la	tmp, l.16405	
	flw	f0, 0(tmp)	! block 57
	fmul	f0, f0, f7	! block 57
	fsub	f0, f1, f0	! block 57
	fmul	f0, f0, f7	! block 57
	fsub	f0, f3, f0	! block 57
	fmul	f0, f0, f7	! block 57
	fsub	f0, f6, f0	! block 57
	fmul	f0, f8, f0	! block 57
	jal	zero, beq_cont.22319	
beq_else.22318:
	fmul	f8, f1, f1	! block 58
	la	tmp, l.16402	
	flw	f7, 0(tmp)	! block 58
	la	tmp, l.16407	
	flw	f6, 0(tmp)	! block 58
	la	tmp, l.16408	
	flw	f3, 0(tmp)	! block 58
	la	tmp, l.16409	
	flw	f1, 0(tmp)	! block 58
	la	tmp, l.16410	
	flw	f0, 0(tmp)	! block 58
	fmul	f0, f0, f8	! block 58
	fsub	f0, f1, f0	! block 58
	fmul	f0, f0, f8	! block 58
	fsub	f0, f3, f0	! block 58
	fmul	f0, f0, f8	! block 58
	fsub	f0, f6, f0	! block 58
	fmul	f0, f0, f8	! block 58
	fsub	f0, f7, f0	! block 58
beq_cont.22319:
	fneg	f0, f0	! block 59
	jal	zero, beq_cont.22317	
beq_else.22316:
	la	tmp, pi_quarter.2494	
	flw	f0, 0(tmp)	! block 56
	fless	t0, f1, f0	! block 56
	bne	t0, zero, beq_else.22320	
	la	tmp, pi_half.2493	
	flw	f0, 0(tmp)	! block 60
	fsub	f8, f0, f1	! block 60
	fmul	f7, f8, f8	! block 60
	la	tmp, l.16402	
	flw	f6, 0(tmp)	! block 60
	la	tmp, l.16403	
	flw	f3, 0(tmp)	! block 60
	la	tmp, l.16404	
	flw	f1, 0(tmp)	! block 60
	la	tmp, l.16405	
	flw	f0, 0(tmp)	! block 60
	fmul	f0, f0, f7	! block 60
	fsub	f0, f1, f0	! block 60
	fmul	f0, f0, f7	! block 60
	fsub	f0, f3, f0	! block 60
	fmul	f0, f0, f7	! block 60
	fsub	f0, f6, f0	! block 60
	fmul	f0, f8, f0	! block 60
	jal	zero, beq_cont.22321	
beq_else.22320:
	fmul	f8, f1, f1	! block 61
	la	tmp, l.16402	
	flw	f7, 0(tmp)	! block 61
	la	tmp, l.16407	
	flw	f6, 0(tmp)	! block 61
	la	tmp, l.16408	
	flw	f3, 0(tmp)	! block 61
	la	tmp, l.16409	
	flw	f1, 0(tmp)	! block 61
	la	tmp, l.16410	
	flw	f0, 0(tmp)	! block 61
	fmul	f0, f0, f8	! block 61
	fsub	f0, f1, f0	! block 61
	fmul	f0, f0, f8	! block 61
	fsub	f0, f3, f0	! block 61
	fmul	f0, f0, f8	! block 61
	fsub	f0, f6, f0	! block 61
	fmul	f0, f0, f8	! block 61
	fsub	f0, f7, f0	! block 61
beq_cont.22321:
beq_cont.22317:
	fneg	f3, f0	! block 63
	jal	zero, beq_cont.22315	
beq_else.22314:
	la	tmp, pi_half.2493	
	flw	f1, 0(tmp)	! block 54
	fless	t0, f0, f1	! block 54
	bne	t0, zero, beq_else.22322	
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 64
	fsub	f1, f1, f0	! block 64
	la	tmp, pi_quarter.2494	
	flw	f0, 0(tmp)	! block 64
	fless	t0, f1, f0	! block 64
	bne	t0, zero, beq_else.22324	
	la	tmp, pi_half.2493	
	flw	f0, 0(tmp)	! block 66
	fsub	f8, f0, f1	! block 66
	fmul	f7, f8, f8	! block 66
	la	tmp, l.16402	
	flw	f6, 0(tmp)	! block 66
	la	tmp, l.16403	
	flw	f3, 0(tmp)	! block 66
	la	tmp, l.16404	
	flw	f1, 0(tmp)	! block 66
	la	tmp, l.16405	
	flw	f0, 0(tmp)	! block 66
	fmul	f0, f0, f7	! block 66
	fsub	f0, f1, f0	! block 66
	fmul	f0, f0, f7	! block 66
	fsub	f0, f3, f0	! block 66
	fmul	f0, f0, f7	! block 66
	fsub	f0, f6, f0	! block 66
	fmul	f0, f8, f0	! block 66
	jal	zero, beq_cont.22325	
beq_else.22324:
	fmul	f8, f1, f1	! block 67
	la	tmp, l.16402	
	flw	f7, 0(tmp)	! block 67
	la	tmp, l.16407	
	flw	f6, 0(tmp)	! block 67
	la	tmp, l.16408	
	flw	f3, 0(tmp)	! block 67
	la	tmp, l.16409	
	flw	f1, 0(tmp)	! block 67
	la	tmp, l.16410	
	flw	f0, 0(tmp)	! block 67
	fmul	f0, f0, f8	! block 67
	fsub	f0, f1, f0	! block 67
	fmul	f0, f0, f8	! block 67
	fsub	f0, f3, f0	! block 67
	fmul	f0, f0, f8	! block 67
	fsub	f0, f6, f0	! block 67
	fmul	f0, f0, f8	! block 67
	fsub	f0, f7, f0	! block 67
beq_cont.22325:
	fneg	f3, f0	! block 68
	jal	zero, beq_cont.22323	
beq_else.22322:
	la	tmp, pi_quarter.2494	
	flw	f1, 0(tmp)	! block 65
	fless	t0, f0, f1	! block 65
	bne	t0, zero, beq_else.22326	
	la	tmp, pi_half.2493	
	flw	f1, 0(tmp)	! block 69
	fsub	f8, f1, f0	! block 69
	fmul	f7, f8, f8	! block 69
	la	tmp, l.16402	
	flw	f6, 0(tmp)	! block 69
	la	tmp, l.16403	
	flw	f3, 0(tmp)	! block 69
	la	tmp, l.16404	
	flw	f1, 0(tmp)	! block 69
	la	tmp, l.16405	
	flw	f0, 0(tmp)	! block 69
	fmul	f0, f0, f7	! block 69
	fsub	f0, f1, f0	! block 69
	fmul	f0, f0, f7	! block 69
	fsub	f0, f3, f0	! block 69
	fmul	f0, f0, f7	! block 69
	fsub	f0, f6, f0	! block 69
	fmul	f3, f8, f0	! block 69
	jal	zero, beq_cont.22327	
beq_else.22326:
	fmul	f8, f0, f0	! block 70
	la	tmp, l.16402	
	flw	f7, 0(tmp)	! block 70
	la	tmp, l.16407	
	flw	f6, 0(tmp)	! block 70
	la	tmp, l.16408	
	flw	f3, 0(tmp)	! block 70
	la	tmp, l.16409	
	flw	f1, 0(tmp)	! block 70
	la	tmp, l.16410	
	flw	f0, 0(tmp)	! block 70
	fmul	f0, f0, f8	! block 70
	fsub	f0, f1, f0	! block 70
	fmul	f0, f0, f8	! block 70
	fsub	f0, f3, f0	! block 70
	fmul	f0, f0, f8	! block 70
	fsub	f0, f6, f0	! block 70
	fmul	f0, f0, f8	! block 70
	fsub	f3, f7, f0	! block 70
beq_cont.22327:
beq_cont.22323:
beq_cont.22315:
	la	tmp, inv_two_pi.2496	
	flw	f0, 0(tmp)	! block 73
	fmul	f0, f0, f2	! block 73
	floor	f1, f0	! block 73
	la	tmp, two_pi.2495	
	flw	f0, 0(tmp)	! block 73
	fmul	f0, f1, f0	! block 73
	fsub	f0, f2, f0	! block 73
	la	tmp, l.16469	
	flw	f1, 0(tmp)	! block 73
	fless	t0, f1, f0	! block 73
	bne	t0, zero, beq_else.22328	
	la	tmp, two_pi.2495	
	flw	f1, 0(tmp)	! block 74
	fadd	f0, f0, f1	! block 74
	jal	zero, beq_cont.22329	
beq_else.22328:
beq_cont.22329:
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 76
	fless	t0, f0, f1	! block 76
	bne	t0, zero, beq_else.22330	
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 77
	fsub	f8, f0, f1	! block 77
	la	tmp, pi_half.2493	
	flw	f0, 0(tmp)	! block 77
	fless	t0, f8, f0	! block 77
	bne	t0, zero, beq_else.22332	
	la	tmp, pi.2492	
	flw	f0, 0(tmp)	! block 79
	fsub	f8, f0, f8	! block 79
	la	tmp, pi_quarter.2494	
	flw	f0, 0(tmp)	! block 79
	fless	t0, f8, f0	! block 79
	bne	t0, zero, beq_else.22334	
	la	tmp, pi_half.2493	
	flw	f0, 0(tmp)	! block 81
	fsub	f0, f0, f8	! block 81
	fmul	f8, f0, f0	! block 81
	la	tmp, l.16402	
	flw	f7, 0(tmp)	! block 81
	la	tmp, l.16407	
	flw	f6, 0(tmp)	! block 81
	la	tmp, l.16408	
	flw	f2, 0(tmp)	! block 81
	la	tmp, l.16409	
	flw	f1, 0(tmp)	! block 81
	la	tmp, l.16410	
	flw	f0, 0(tmp)	! block 81
	fmul	f0, f0, f8	! block 81
	fsub	f0, f1, f0	! block 81
	fmul	f0, f0, f8	! block 81
	fsub	f0, f2, f0	! block 81
	fmul	f0, f0, f8	! block 81
	fsub	f0, f6, f0	! block 81
	fmul	f0, f0, f8	! block 81
	fsub	f0, f7, f0	! block 81
	jal	zero, beq_cont.22335	
beq_else.22334:
	fmul	f7, f8, f8	! block 82
	la	tmp, l.16402	
	flw	f6, 0(tmp)	! block 82
	la	tmp, l.16403	
	flw	f2, 0(tmp)	! block 82
	la	tmp, l.16404	
	flw	f1, 0(tmp)	! block 82
	la	tmp, l.16405	
	flw	f0, 0(tmp)	! block 82
	fmul	f0, f0, f7	! block 82
	fsub	f0, f1, f0	! block 82
	fmul	f0, f0, f7	! block 82
	fsub	f0, f2, f0	! block 82
	fmul	f0, f0, f7	! block 82
	fsub	f0, f6, f0	! block 82
	fmul	f0, f8, f0	! block 82
beq_cont.22335:
	jal	zero, beq_cont.22333	
beq_else.22332:
	la	tmp, pi_quarter.2494	
	flw	f0, 0(tmp)	! block 80
	fless	t0, f8, f0	! block 80
	bne	t0, zero, beq_else.22336	
	la	tmp, pi_half.2493	
	flw	f0, 0(tmp)	! block 84
	fsub	f0, f0, f8	! block 84
	fmul	f8, f0, f0	! block 84
	la	tmp, l.16402	
	flw	f7, 0(tmp)	! block 84
	la	tmp, l.16407	
	flw	f6, 0(tmp)	! block 84
	la	tmp, l.16408	
	flw	f2, 0(tmp)	! block 84
	la	tmp, l.16409	
	flw	f1, 0(tmp)	! block 84
	la	tmp, l.16410	
	flw	f0, 0(tmp)	! block 84
	fmul	f0, f0, f8	! block 84
	fsub	f0, f1, f0	! block 84
	fmul	f0, f0, f8	! block 84
	fsub	f0, f2, f0	! block 84
	fmul	f0, f0, f8	! block 84
	fsub	f0, f6, f0	! block 84
	fmul	f0, f0, f8	! block 84
	fsub	f0, f7, f0	! block 84
	jal	zero, beq_cont.22337	
beq_else.22336:
	fmul	f7, f8, f8	! block 85
	la	tmp, l.16402	
	flw	f6, 0(tmp)	! block 85
	la	tmp, l.16403	
	flw	f2, 0(tmp)	! block 85
	la	tmp, l.16404	
	flw	f1, 0(tmp)	! block 85
	la	tmp, l.16405	
	flw	f0, 0(tmp)	! block 85
	fmul	f0, f0, f7	! block 85
	fsub	f0, f1, f0	! block 85
	fmul	f0, f0, f7	! block 85
	fsub	f0, f2, f0	! block 85
	fmul	f0, f0, f7	! block 85
	fsub	f0, f6, f0	! block 85
	fmul	f0, f8, f0	! block 85
beq_cont.22337:
beq_cont.22333:
	fneg	f2, f0	! block 87
	jal	zero, beq_cont.22331	
beq_else.22330:
	la	tmp, pi_half.2493	
	flw	f1, 0(tmp)	! block 78
	fless	t0, f0, f1	! block 78
	bne	t0, zero, beq_else.22338	
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 88
	fsub	f8, f1, f0	! block 88
	la	tmp, pi_quarter.2494	
	flw	f0, 0(tmp)	! block 88
	fless	t0, f8, f0	! block 88
	bne	t0, zero, beq_else.22340	
	la	tmp, pi_half.2493	
	flw	f0, 0(tmp)	! block 90
	fsub	f0, f0, f8	! block 90
	fmul	f8, f0, f0	! block 90
	la	tmp, l.16402	
	flw	f7, 0(tmp)	! block 90
	la	tmp, l.16407	
	flw	f6, 0(tmp)	! block 90
	la	tmp, l.16408	
	flw	f2, 0(tmp)	! block 90
	la	tmp, l.16409	
	flw	f1, 0(tmp)	! block 90
	la	tmp, l.16410	
	flw	f0, 0(tmp)	! block 90
	fmul	f0, f0, f8	! block 90
	fsub	f0, f1, f0	! block 90
	fmul	f0, f0, f8	! block 90
	fsub	f0, f2, f0	! block 90
	fmul	f0, f0, f8	! block 90
	fsub	f0, f6, f0	! block 90
	fmul	f0, f0, f8	! block 90
	fsub	f2, f7, f0	! block 90
	jal	zero, beq_cont.22341	
beq_else.22340:
	fmul	f7, f8, f8	! block 91
	la	tmp, l.16402	
	flw	f6, 0(tmp)	! block 91
	la	tmp, l.16403	
	flw	f2, 0(tmp)	! block 91
	la	tmp, l.16404	
	flw	f1, 0(tmp)	! block 91
	la	tmp, l.16405	
	flw	f0, 0(tmp)	! block 91
	fmul	f0, f0, f7	! block 91
	fsub	f0, f1, f0	! block 91
	fmul	f0, f0, f7	! block 91
	fsub	f0, f2, f0	! block 91
	fmul	f0, f0, f7	! block 91
	fsub	f0, f6, f0	! block 91
	fmul	f2, f8, f0	! block 91
beq_cont.22341:
	jal	zero, beq_cont.22339	
beq_else.22338:
	la	tmp, pi_quarter.2494	
	flw	f1, 0(tmp)	! block 89
	fless	t0, f0, f1	! block 89
	bne	t0, zero, beq_else.22342	
	la	tmp, pi_half.2493	
	flw	f1, 0(tmp)	! block 93
	fsub	f0, f1, f0	! block 93
	fmul	f8, f0, f0	! block 93
	la	tmp, l.16402	
	flw	f7, 0(tmp)	! block 93
	la	tmp, l.16407	
	flw	f6, 0(tmp)	! block 93
	la	tmp, l.16408	
	flw	f2, 0(tmp)	! block 93
	la	tmp, l.16409	
	flw	f1, 0(tmp)	! block 93
	la	tmp, l.16410	
	flw	f0, 0(tmp)	! block 93
	fmul	f0, f0, f8	! block 93
	fsub	f0, f1, f0	! block 93
	fmul	f0, f0, f8	! block 93
	fsub	f0, f2, f0	! block 93
	fmul	f0, f0, f8	! block 93
	fsub	f0, f6, f0	! block 93
	fmul	f0, f0, f8	! block 93
	fsub	f2, f7, f0	! block 93
	jal	zero, beq_cont.22343	
beq_else.22342:
	fmul	f8, f0, f0	! block 94
	la	tmp, l.16402	
	flw	f7, 0(tmp)	! block 94
	la	tmp, l.16403	
	flw	f6, 0(tmp)	! block 94
	la	tmp, l.16404	
	flw	f2, 0(tmp)	! block 94
	la	tmp, l.16405	
	flw	f1, 0(tmp)	! block 94
	fmul	f1, f1, f8	! block 94
	fsub	f1, f2, f1	! block 94
	fmul	f1, f1, f8	! block 94
	fsub	f1, f6, f1	! block 94
	fmul	f1, f1, f8	! block 94
	fsub	f1, f7, f1	! block 94
	fmul	f2, f1, f0	! block 94
beq_cont.22343:
beq_cont.22339:
beq_cont.22331:
	fmul	f1, f5, f2	! block 97
	la	tmp, l.16568	
	flw	f0, 0(tmp)	! block 97
	fmul	f0, f1, f0	! block 97
	la	t0, screenz_dir.2486	
	fsw	f0, 0(t0)	! block 97
	la	tmp, l.16571	
	flw	f0, 0(tmp)	! block 97
	fmul	f0, f0, f4	! block 97
	la	t0, screenz_dir.2486	
	fsw	f0, 4(t0)	! block 97
	fmul	f1, f5, f3	! block 97
	la	tmp, l.16568	
	flw	f0, 0(tmp)	! block 97
	fmul	f0, f1, f0	! block 97
	la	t0, screenz_dir.2486	
	fsw	f0, 8(t0)	! block 97
	la	t0, screenx_dir.2484	
	fsw	f3, 0(t0)	! block 97
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 97
	la	t0, screenx_dir.2484	
	fsw	f0, 4(t0)	! block 97
	fneg	f0, f2	! block 97
	la	t0, screenx_dir.2484	
	fsw	f0, 8(t0)	! block 97
	fneg	f0, f4	! block 97
	fmul	f0, f0, f2	! block 97
	la	t0, screeny_dir.2485	
	fsw	f0, 0(t0)	! block 97
	fneg	f0, f5	! block 97
	la	t0, screeny_dir.2485	
	fsw	f0, 4(t0)	! block 97
	fneg	f0, f4	! block 97
	fmul	f0, f0, f3	! block 97
	la	t0, screeny_dir.2485	
	fsw	f0, 8(t0)	! block 97
	la	t0, screen.2464	
	flw	f1, 0(t0)	! block 97
	la	t0, screenz_dir.2486	
	flw	f0, 0(t0)	! block 97
	fsub	f0, f1, f0	! block 97
	la	t0, viewpoint.2465	
	fsw	f0, 0(t0)	! block 97
	la	t0, screen.2464	
	flw	f1, 4(t0)	! block 97
	la	t0, screenz_dir.2486	
	flw	f0, 4(t0)	! block 97
	fsub	f0, f1, f0	! block 97
	la	t0, viewpoint.2465	
	fsw	f0, 4(t0)	! block 97
	la	t0, screen.2464	
	flw	f1, 8(t0)	! block 97
	la	t0, screenz_dir.2486	
	flw	f0, 8(t0)	! block 97
	fsub	f0, f1, f0	! block 97
	la	t0, viewpoint.2465	
	fsw	f0, 8(t0)	! block 97
	ret
rotate_quadratic_matrix.2650:
	flw	f2, 0(t1)	! block 1
	la	tmp, inv_two_pi.2496	
	flw	f0, 0(tmp)	! block 1
	fmul	f0, f2, f0	! block 1
	floor	f1, f0	! block 1
	la	tmp, two_pi.2495	
	flw	f0, 0(tmp)	! block 1
	fmul	f0, f1, f0	! block 1
	fsub	f0, f2, f0	! block 1
	la	tmp, l.16469	
	flw	f1, 0(tmp)	! block 1
	fless	t2, f1, f0	! block 1
	bne	t2, zero, beq_else.22344	
	la	tmp, two_pi.2495	
	flw	f1, 0(tmp)	! block 2
	fadd	f0, f0, f1	! block 2
	jal	zero, beq_cont.22345	
beq_else.22344:
beq_cont.22345:
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 4
	fless	t2, f0, f1	! block 4
	bne	t2, zero, beq_else.22346	
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 5
	fsub	f1, f0, f1	! block 5
	la	tmp, pi_half.2493	
	flw	f0, 0(tmp)	! block 5
	fless	t2, f1, f0	! block 5
	bne	t2, zero, beq_else.22348	
	la	tmp, pi.2492	
	flw	f0, 0(tmp)	! block 7
	fsub	f1, f0, f1	! block 7
	la	tmp, pi_quarter.2494	
	flw	f0, 0(tmp)	! block 7
	fless	t2, f1, f0	! block 7
	bne	t2, zero, beq_else.22350	
	la	tmp, pi_half.2493	
	flw	f0, 0(tmp)	! block 9
	fsub	f5, f0, f1	! block 9
	fmul	f4, f5, f5	! block 9
	la	tmp, l.16402	
	flw	f3, 0(tmp)	! block 9
	la	tmp, l.16403	
	flw	f2, 0(tmp)	! block 9
	la	tmp, l.16404	
	flw	f1, 0(tmp)	! block 9
	la	tmp, l.16405	
	flw	f0, 0(tmp)	! block 9
	fmul	f0, f0, f4	! block 9
	fsub	f0, f1, f0	! block 9
	fmul	f0, f0, f4	! block 9
	fsub	f0, f2, f0	! block 9
	fmul	f0, f0, f4	! block 9
	fsub	f0, f3, f0	! block 9
	fmul	f0, f5, f0	! block 9
	jal	zero, beq_cont.22351	
beq_else.22350:
	fmul	f5, f1, f1	! block 10
	la	tmp, l.16402	
	flw	f4, 0(tmp)	! block 10
	la	tmp, l.16407	
	flw	f3, 0(tmp)	! block 10
	la	tmp, l.16408	
	flw	f2, 0(tmp)	! block 10
	la	tmp, l.16409	
	flw	f1, 0(tmp)	! block 10
	la	tmp, l.16410	
	flw	f0, 0(tmp)	! block 10
	fmul	f0, f0, f5	! block 10
	fsub	f0, f1, f0	! block 10
	fmul	f0, f0, f5	! block 10
	fsub	f0, f2, f0	! block 10
	fmul	f0, f0, f5	! block 10
	fsub	f0, f3, f0	! block 10
	fmul	f0, f0, f5	! block 10
	fsub	f0, f4, f0	! block 10
beq_cont.22351:
	fneg	f0, f0	! block 11
	jal	zero, beq_cont.22349	
beq_else.22348:
	la	tmp, pi_quarter.2494	
	flw	f0, 0(tmp)	! block 8
	fless	t2, f1, f0	! block 8
	bne	t2, zero, beq_else.22352	
	la	tmp, pi_half.2493	
	flw	f0, 0(tmp)	! block 12
	fsub	f5, f0, f1	! block 12
	fmul	f4, f5, f5	! block 12
	la	tmp, l.16402	
	flw	f3, 0(tmp)	! block 12
	la	tmp, l.16403	
	flw	f2, 0(tmp)	! block 12
	la	tmp, l.16404	
	flw	f1, 0(tmp)	! block 12
	la	tmp, l.16405	
	flw	f0, 0(tmp)	! block 12
	fmul	f0, f0, f4	! block 12
	fsub	f0, f1, f0	! block 12
	fmul	f0, f0, f4	! block 12
	fsub	f0, f2, f0	! block 12
	fmul	f0, f0, f4	! block 12
	fsub	f0, f3, f0	! block 12
	fmul	f0, f5, f0	! block 12
	jal	zero, beq_cont.22353	
beq_else.22352:
	fmul	f5, f1, f1	! block 13
	la	tmp, l.16402	
	flw	f4, 0(tmp)	! block 13
	la	tmp, l.16407	
	flw	f3, 0(tmp)	! block 13
	la	tmp, l.16408	
	flw	f2, 0(tmp)	! block 13
	la	tmp, l.16409	
	flw	f1, 0(tmp)	! block 13
	la	tmp, l.16410	
	flw	f0, 0(tmp)	! block 13
	fmul	f0, f0, f5	! block 13
	fsub	f0, f1, f0	! block 13
	fmul	f0, f0, f5	! block 13
	fsub	f0, f2, f0	! block 13
	fmul	f0, f0, f5	! block 13
	fsub	f0, f3, f0	! block 13
	fmul	f0, f0, f5	! block 13
	fsub	f0, f4, f0	! block 13
beq_cont.22353:
beq_cont.22349:
	fneg	f12, f0	! block 15
	jal	zero, beq_cont.22347	
beq_else.22346:
	la	tmp, pi_half.2493	
	flw	f1, 0(tmp)	! block 6
	fless	t2, f0, f1	! block 6
	bne	t2, zero, beq_else.22354	
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 16
	fsub	f1, f1, f0	! block 16
	la	tmp, pi_quarter.2494	
	flw	f0, 0(tmp)	! block 16
	fless	t2, f1, f0	! block 16
	bne	t2, zero, beq_else.22356	
	la	tmp, pi_half.2493	
	flw	f0, 0(tmp)	! block 18
	fsub	f5, f0, f1	! block 18
	fmul	f4, f5, f5	! block 18
	la	tmp, l.16402	
	flw	f3, 0(tmp)	! block 18
	la	tmp, l.16403	
	flw	f2, 0(tmp)	! block 18
	la	tmp, l.16404	
	flw	f1, 0(tmp)	! block 18
	la	tmp, l.16405	
	flw	f0, 0(tmp)	! block 18
	fmul	f0, f0, f4	! block 18
	fsub	f0, f1, f0	! block 18
	fmul	f0, f0, f4	! block 18
	fsub	f0, f2, f0	! block 18
	fmul	f0, f0, f4	! block 18
	fsub	f0, f3, f0	! block 18
	fmul	f0, f5, f0	! block 18
	jal	zero, beq_cont.22357	
beq_else.22356:
	fmul	f5, f1, f1	! block 19
	la	tmp, l.16402	
	flw	f4, 0(tmp)	! block 19
	la	tmp, l.16407	
	flw	f3, 0(tmp)	! block 19
	la	tmp, l.16408	
	flw	f2, 0(tmp)	! block 19
	la	tmp, l.16409	
	flw	f1, 0(tmp)	! block 19
	la	tmp, l.16410	
	flw	f0, 0(tmp)	! block 19
	fmul	f0, f0, f5	! block 19
	fsub	f0, f1, f0	! block 19
	fmul	f0, f0, f5	! block 19
	fsub	f0, f2, f0	! block 19
	fmul	f0, f0, f5	! block 19
	fsub	f0, f3, f0	! block 19
	fmul	f0, f0, f5	! block 19
	fsub	f0, f4, f0	! block 19
beq_cont.22357:
	fneg	f12, f0	! block 20
	jal	zero, beq_cont.22355	
beq_else.22354:
	la	tmp, pi_quarter.2494	
	flw	f1, 0(tmp)	! block 17
	fless	t2, f0, f1	! block 17
	bne	t2, zero, beq_else.22358	
	la	tmp, pi_half.2493	
	flw	f1, 0(tmp)	! block 21
	fsub	f5, f1, f0	! block 21
	fmul	f4, f5, f5	! block 21
	la	tmp, l.16402	
	flw	f3, 0(tmp)	! block 21
	la	tmp, l.16403	
	flw	f2, 0(tmp)	! block 21
	la	tmp, l.16404	
	flw	f1, 0(tmp)	! block 21
	la	tmp, l.16405	
	flw	f0, 0(tmp)	! block 21
	fmul	f0, f0, f4	! block 21
	fsub	f0, f1, f0	! block 21
	fmul	f0, f0, f4	! block 21
	fsub	f0, f2, f0	! block 21
	fmul	f0, f0, f4	! block 21
	fsub	f0, f3, f0	! block 21
	fmul	f12, f5, f0	! block 21
	jal	zero, beq_cont.22359	
beq_else.22358:
	fmul	f5, f0, f0	! block 22
	la	tmp, l.16402	
	flw	f4, 0(tmp)	! block 22
	la	tmp, l.16407	
	flw	f3, 0(tmp)	! block 22
	la	tmp, l.16408	
	flw	f2, 0(tmp)	! block 22
	la	tmp, l.16409	
	flw	f1, 0(tmp)	! block 22
	la	tmp, l.16410	
	flw	f0, 0(tmp)	! block 22
	fmul	f0, f0, f5	! block 22
	fsub	f0, f1, f0	! block 22
	fmul	f0, f0, f5	! block 22
	fsub	f0, f2, f0	! block 22
	fmul	f0, f0, f5	! block 22
	fsub	f0, f3, f0	! block 22
	fmul	f0, f0, f5	! block 22
	fsub	f12, f4, f0	! block 22
beq_cont.22359:
beq_cont.22355:
beq_cont.22347:
	flw	f2, 0(t1)	! block 25
	la	tmp, inv_two_pi.2496	
	flw	f0, 0(tmp)	! block 25
	fmul	f0, f2, f0	! block 25
	floor	f1, f0	! block 25
	la	tmp, two_pi.2495	
	flw	f0, 0(tmp)	! block 25
	fmul	f0, f1, f0	! block 25
	fsub	f0, f2, f0	! block 25
	la	tmp, l.16469	
	flw	f1, 0(tmp)	! block 25
	fless	t2, f1, f0	! block 25
	bne	t2, zero, beq_else.22360	
	la	tmp, two_pi.2495	
	flw	f1, 0(tmp)	! block 26
	fadd	f0, f0, f1	! block 26
	jal	zero, beq_cont.22361	
beq_else.22360:
beq_cont.22361:
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 28
	fless	t2, f0, f1	! block 28
	bne	t2, zero, beq_else.22362	
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 29
	fsub	f5, f0, f1	! block 29
	la	tmp, pi_half.2493	
	flw	f0, 0(tmp)	! block 29
	fless	t2, f5, f0	! block 29
	bne	t2, zero, beq_else.22364	
	la	tmp, pi.2492	
	flw	f0, 0(tmp)	! block 31
	fsub	f5, f0, f5	! block 31
	la	tmp, pi_quarter.2494	
	flw	f0, 0(tmp)	! block 31
	fless	t2, f5, f0	! block 31
	bne	t2, zero, beq_else.22366	
	la	tmp, pi_half.2493	
	flw	f0, 0(tmp)	! block 33
	fsub	f0, f0, f5	! block 33
	fmul	f5, f0, f0	! block 33
	la	tmp, l.16402	
	flw	f4, 0(tmp)	! block 33
	la	tmp, l.16407	
	flw	f3, 0(tmp)	! block 33
	la	tmp, l.16408	
	flw	f2, 0(tmp)	! block 33
	la	tmp, l.16409	
	flw	f1, 0(tmp)	! block 33
	la	tmp, l.16410	
	flw	f0, 0(tmp)	! block 33
	fmul	f0, f0, f5	! block 33
	fsub	f0, f1, f0	! block 33
	fmul	f0, f0, f5	! block 33
	fsub	f0, f2, f0	! block 33
	fmul	f0, f0, f5	! block 33
	fsub	f0, f3, f0	! block 33
	fmul	f0, f0, f5	! block 33
	fsub	f0, f4, f0	! block 33
	jal	zero, beq_cont.22367	
beq_else.22366:
	fmul	f4, f5, f5	! block 34
	la	tmp, l.16402	
	flw	f3, 0(tmp)	! block 34
	la	tmp, l.16403	
	flw	f2, 0(tmp)	! block 34
	la	tmp, l.16404	
	flw	f1, 0(tmp)	! block 34
	la	tmp, l.16405	
	flw	f0, 0(tmp)	! block 34
	fmul	f0, f0, f4	! block 34
	fsub	f0, f1, f0	! block 34
	fmul	f0, f0, f4	! block 34
	fsub	f0, f2, f0	! block 34
	fmul	f0, f0, f4	! block 34
	fsub	f0, f3, f0	! block 34
	fmul	f0, f5, f0	! block 34
beq_cont.22367:
	jal	zero, beq_cont.22365	
beq_else.22364:
	la	tmp, pi_quarter.2494	
	flw	f0, 0(tmp)	! block 32
	fless	t2, f5, f0	! block 32
	bne	t2, zero, beq_else.22368	
	la	tmp, pi_half.2493	
	flw	f0, 0(tmp)	! block 36
	fsub	f0, f0, f5	! block 36
	fmul	f5, f0, f0	! block 36
	la	tmp, l.16402	
	flw	f4, 0(tmp)	! block 36
	la	tmp, l.16407	
	flw	f3, 0(tmp)	! block 36
	la	tmp, l.16408	
	flw	f2, 0(tmp)	! block 36
	la	tmp, l.16409	
	flw	f1, 0(tmp)	! block 36
	la	tmp, l.16410	
	flw	f0, 0(tmp)	! block 36
	fmul	f0, f0, f5	! block 36
	fsub	f0, f1, f0	! block 36
	fmul	f0, f0, f5	! block 36
	fsub	f0, f2, f0	! block 36
	fmul	f0, f0, f5	! block 36
	fsub	f0, f3, f0	! block 36
	fmul	f0, f0, f5	! block 36
	fsub	f0, f4, f0	! block 36
	jal	zero, beq_cont.22369	
beq_else.22368:
	fmul	f4, f5, f5	! block 37
	la	tmp, l.16402	
	flw	f3, 0(tmp)	! block 37
	la	tmp, l.16403	
	flw	f2, 0(tmp)	! block 37
	la	tmp, l.16404	
	flw	f1, 0(tmp)	! block 37
	la	tmp, l.16405	
	flw	f0, 0(tmp)	! block 37
	fmul	f0, f0, f4	! block 37
	fsub	f0, f1, f0	! block 37
	fmul	f0, f0, f4	! block 37
	fsub	f0, f2, f0	! block 37
	fmul	f0, f0, f4	! block 37
	fsub	f0, f3, f0	! block 37
	fmul	f0, f5, f0	! block 37
beq_cont.22369:
beq_cont.22365:
	fneg	f14, f0	! block 39
	jal	zero, beq_cont.22363	
beq_else.22362:
	la	tmp, pi_half.2493	
	flw	f1, 0(tmp)	! block 30
	fless	t2, f0, f1	! block 30
	bne	t2, zero, beq_else.22370	
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 40
	fsub	f5, f1, f0	! block 40
	la	tmp, pi_quarter.2494	
	flw	f0, 0(tmp)	! block 40
	fless	t2, f5, f0	! block 40
	bne	t2, zero, beq_else.22372	
	la	tmp, pi_half.2493	
	flw	f0, 0(tmp)	! block 42
	fsub	f0, f0, f5	! block 42
	fmul	f5, f0, f0	! block 42
	la	tmp, l.16402	
	flw	f4, 0(tmp)	! block 42
	la	tmp, l.16407	
	flw	f3, 0(tmp)	! block 42
	la	tmp, l.16408	
	flw	f2, 0(tmp)	! block 42
	la	tmp, l.16409	
	flw	f1, 0(tmp)	! block 42
	la	tmp, l.16410	
	flw	f0, 0(tmp)	! block 42
	fmul	f0, f0, f5	! block 42
	fsub	f0, f1, f0	! block 42
	fmul	f0, f0, f5	! block 42
	fsub	f0, f2, f0	! block 42
	fmul	f0, f0, f5	! block 42
	fsub	f0, f3, f0	! block 42
	fmul	f0, f0, f5	! block 42
	fsub	f14, f4, f0	! block 42
	jal	zero, beq_cont.22373	
beq_else.22372:
	fmul	f4, f5, f5	! block 43
	la	tmp, l.16402	
	flw	f3, 0(tmp)	! block 43
	la	tmp, l.16403	
	flw	f2, 0(tmp)	! block 43
	la	tmp, l.16404	
	flw	f1, 0(tmp)	! block 43
	la	tmp, l.16405	
	flw	f0, 0(tmp)	! block 43
	fmul	f0, f0, f4	! block 43
	fsub	f0, f1, f0	! block 43
	fmul	f0, f0, f4	! block 43
	fsub	f0, f2, f0	! block 43
	fmul	f0, f0, f4	! block 43
	fsub	f0, f3, f0	! block 43
	fmul	f14, f5, f0	! block 43
beq_cont.22373:
	jal	zero, beq_cont.22371	
beq_else.22370:
	la	tmp, pi_quarter.2494	
	flw	f1, 0(tmp)	! block 41
	fless	t2, f0, f1	! block 41
	bne	t2, zero, beq_else.22374	
	la	tmp, pi_half.2493	
	flw	f1, 0(tmp)	! block 45
	fsub	f0, f1, f0	! block 45
	fmul	f5, f0, f0	! block 45
	la	tmp, l.16402	
	flw	f4, 0(tmp)	! block 45
	la	tmp, l.16407	
	flw	f3, 0(tmp)	! block 45
	la	tmp, l.16408	
	flw	f2, 0(tmp)	! block 45
	la	tmp, l.16409	
	flw	f1, 0(tmp)	! block 45
	la	tmp, l.16410	
	flw	f0, 0(tmp)	! block 45
	fmul	f0, f0, f5	! block 45
	fsub	f0, f1, f0	! block 45
	fmul	f0, f0, f5	! block 45
	fsub	f0, f2, f0	! block 45
	fmul	f0, f0, f5	! block 45
	fsub	f0, f3, f0	! block 45
	fmul	f0, f0, f5	! block 45
	fsub	f14, f4, f0	! block 45
	jal	zero, beq_cont.22375	
beq_else.22374:
	fmul	f5, f0, f0	! block 46
	la	tmp, l.16402	
	flw	f4, 0(tmp)	! block 46
	la	tmp, l.16403	
	flw	f3, 0(tmp)	! block 46
	la	tmp, l.16404	
	flw	f2, 0(tmp)	! block 46
	la	tmp, l.16405	
	flw	f1, 0(tmp)	! block 46
	fmul	f1, f1, f5	! block 46
	fsub	f1, f2, f1	! block 46
	fmul	f1, f1, f5	! block 46
	fsub	f1, f3, f1	! block 46
	fmul	f1, f1, f5	! block 46
	fsub	f1, f4, f1	! block 46
	fmul	f14, f1, f0	! block 46
beq_cont.22375:
beq_cont.22371:
beq_cont.22363:
	flw	f2, 4(t1)	! block 49
	la	tmp, inv_two_pi.2496	
	flw	f0, 0(tmp)	! block 49
	fmul	f0, f2, f0	! block 49
	floor	f1, f0	! block 49
	la	tmp, two_pi.2495	
	flw	f0, 0(tmp)	! block 49
	fmul	f0, f1, f0	! block 49
	fsub	f0, f2, f0	! block 49
	la	tmp, l.16469	
	flw	f1, 0(tmp)	! block 49
	fless	t2, f1, f0	! block 49
	bne	t2, zero, beq_else.22376	
	la	tmp, two_pi.2495	
	flw	f1, 0(tmp)	! block 50
	fadd	f0, f0, f1	! block 50
	jal	zero, beq_cont.22377	
beq_else.22376:
beq_cont.22377:
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 52
	fless	t2, f0, f1	! block 52
	bne	t2, zero, beq_else.22378	
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 53
	fsub	f1, f0, f1	! block 53
	la	tmp, pi_half.2493	
	flw	f0, 0(tmp)	! block 53
	fless	t2, f1, f0	! block 53
	bne	t2, zero, beq_else.22380	
	la	tmp, pi.2492	
	flw	f0, 0(tmp)	! block 55
	fsub	f1, f0, f1	! block 55
	la	tmp, pi_quarter.2494	
	flw	f0, 0(tmp)	! block 55
	fless	t2, f1, f0	! block 55
	bne	t2, zero, beq_else.22382	
	la	tmp, pi_half.2493	
	flw	f0, 0(tmp)	! block 57
	fsub	f5, f0, f1	! block 57
	fmul	f4, f5, f5	! block 57
	la	tmp, l.16402	
	flw	f3, 0(tmp)	! block 57
	la	tmp, l.16403	
	flw	f2, 0(tmp)	! block 57
	la	tmp, l.16404	
	flw	f1, 0(tmp)	! block 57
	la	tmp, l.16405	
	flw	f0, 0(tmp)	! block 57
	fmul	f0, f0, f4	! block 57
	fsub	f0, f1, f0	! block 57
	fmul	f0, f0, f4	! block 57
	fsub	f0, f2, f0	! block 57
	fmul	f0, f0, f4	! block 57
	fsub	f0, f3, f0	! block 57
	fmul	f0, f5, f0	! block 57
	jal	zero, beq_cont.22383	
beq_else.22382:
	fmul	f5, f1, f1	! block 58
	la	tmp, l.16402	
	flw	f4, 0(tmp)	! block 58
	la	tmp, l.16407	
	flw	f3, 0(tmp)	! block 58
	la	tmp, l.16408	
	flw	f2, 0(tmp)	! block 58
	la	tmp, l.16409	
	flw	f1, 0(tmp)	! block 58
	la	tmp, l.16410	
	flw	f0, 0(tmp)	! block 58
	fmul	f0, f0, f5	! block 58
	fsub	f0, f1, f0	! block 58
	fmul	f0, f0, f5	! block 58
	fsub	f0, f2, f0	! block 58
	fmul	f0, f0, f5	! block 58
	fsub	f0, f3, f0	! block 58
	fmul	f0, f0, f5	! block 58
	fsub	f0, f4, f0	! block 58
beq_cont.22383:
	fneg	f0, f0	! block 59
	jal	zero, beq_cont.22381	
beq_else.22380:
	la	tmp, pi_quarter.2494	
	flw	f0, 0(tmp)	! block 56
	fless	t2, f1, f0	! block 56
	bne	t2, zero, beq_else.22384	
	la	tmp, pi_half.2493	
	flw	f0, 0(tmp)	! block 60
	fsub	f5, f0, f1	! block 60
	fmul	f4, f5, f5	! block 60
	la	tmp, l.16402	
	flw	f3, 0(tmp)	! block 60
	la	tmp, l.16403	
	flw	f2, 0(tmp)	! block 60
	la	tmp, l.16404	
	flw	f1, 0(tmp)	! block 60
	la	tmp, l.16405	
	flw	f0, 0(tmp)	! block 60
	fmul	f0, f0, f4	! block 60
	fsub	f0, f1, f0	! block 60
	fmul	f0, f0, f4	! block 60
	fsub	f0, f2, f0	! block 60
	fmul	f0, f0, f4	! block 60
	fsub	f0, f3, f0	! block 60
	fmul	f0, f5, f0	! block 60
	jal	zero, beq_cont.22385	
beq_else.22384:
	fmul	f5, f1, f1	! block 61
	la	tmp, l.16402	
	flw	f4, 0(tmp)	! block 61
	la	tmp, l.16407	
	flw	f3, 0(tmp)	! block 61
	la	tmp, l.16408	
	flw	f2, 0(tmp)	! block 61
	la	tmp, l.16409	
	flw	f1, 0(tmp)	! block 61
	la	tmp, l.16410	
	flw	f0, 0(tmp)	! block 61
	fmul	f0, f0, f5	! block 61
	fsub	f0, f1, f0	! block 61
	fmul	f0, f0, f5	! block 61
	fsub	f0, f2, f0	! block 61
	fmul	f0, f0, f5	! block 61
	fsub	f0, f3, f0	! block 61
	fmul	f0, f0, f5	! block 61
	fsub	f0, f4, f0	! block 61
beq_cont.22385:
beq_cont.22381:
	fneg	f7, f0	! block 63
	jal	zero, beq_cont.22379	
beq_else.22378:
	la	tmp, pi_half.2493	
	flw	f1, 0(tmp)	! block 54
	fless	t2, f0, f1	! block 54
	bne	t2, zero, beq_else.22386	
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 64
	fsub	f1, f1, f0	! block 64
	la	tmp, pi_quarter.2494	
	flw	f0, 0(tmp)	! block 64
	fless	t2, f1, f0	! block 64
	bne	t2, zero, beq_else.22388	
	la	tmp, pi_half.2493	
	flw	f0, 0(tmp)	! block 66
	fsub	f5, f0, f1	! block 66
	fmul	f4, f5, f5	! block 66
	la	tmp, l.16402	
	flw	f3, 0(tmp)	! block 66
	la	tmp, l.16403	
	flw	f2, 0(tmp)	! block 66
	la	tmp, l.16404	
	flw	f1, 0(tmp)	! block 66
	la	tmp, l.16405	
	flw	f0, 0(tmp)	! block 66
	fmul	f0, f0, f4	! block 66
	fsub	f0, f1, f0	! block 66
	fmul	f0, f0, f4	! block 66
	fsub	f0, f2, f0	! block 66
	fmul	f0, f0, f4	! block 66
	fsub	f0, f3, f0	! block 66
	fmul	f0, f5, f0	! block 66
	jal	zero, beq_cont.22389	
beq_else.22388:
	fmul	f5, f1, f1	! block 67
	la	tmp, l.16402	
	flw	f4, 0(tmp)	! block 67
	la	tmp, l.16407	
	flw	f3, 0(tmp)	! block 67
	la	tmp, l.16408	
	flw	f2, 0(tmp)	! block 67
	la	tmp, l.16409	
	flw	f1, 0(tmp)	! block 67
	la	tmp, l.16410	
	flw	f0, 0(tmp)	! block 67
	fmul	f0, f0, f5	! block 67
	fsub	f0, f1, f0	! block 67
	fmul	f0, f0, f5	! block 67
	fsub	f0, f2, f0	! block 67
	fmul	f0, f0, f5	! block 67
	fsub	f0, f3, f0	! block 67
	fmul	f0, f0, f5	! block 67
	fsub	f0, f4, f0	! block 67
beq_cont.22389:
	fneg	f7, f0	! block 68
	jal	zero, beq_cont.22387	
beq_else.22386:
	la	tmp, pi_quarter.2494	
	flw	f1, 0(tmp)	! block 65
	fless	t2, f0, f1	! block 65
	bne	t2, zero, beq_else.22390	
	la	tmp, pi_half.2493	
	flw	f1, 0(tmp)	! block 69
	fsub	f5, f1, f0	! block 69
	fmul	f4, f5, f5	! block 69
	la	tmp, l.16402	
	flw	f3, 0(tmp)	! block 69
	la	tmp, l.16403	
	flw	f2, 0(tmp)	! block 69
	la	tmp, l.16404	
	flw	f1, 0(tmp)	! block 69
	la	tmp, l.16405	
	flw	f0, 0(tmp)	! block 69
	fmul	f0, f0, f4	! block 69
	fsub	f0, f1, f0	! block 69
	fmul	f0, f0, f4	! block 69
	fsub	f0, f2, f0	! block 69
	fmul	f0, f0, f4	! block 69
	fsub	f0, f3, f0	! block 69
	fmul	f7, f5, f0	! block 69
	jal	zero, beq_cont.22391	
beq_else.22390:
	fmul	f5, f0, f0	! block 70
	la	tmp, l.16402	
	flw	f4, 0(tmp)	! block 70
	la	tmp, l.16407	
	flw	f3, 0(tmp)	! block 70
	la	tmp, l.16408	
	flw	f2, 0(tmp)	! block 70
	la	tmp, l.16409	
	flw	f1, 0(tmp)	! block 70
	la	tmp, l.16410	
	flw	f0, 0(tmp)	! block 70
	fmul	f0, f0, f5	! block 70
	fsub	f0, f1, f0	! block 70
	fmul	f0, f0, f5	! block 70
	fsub	f0, f2, f0	! block 70
	fmul	f0, f0, f5	! block 70
	fsub	f0, f3, f0	! block 70
	fmul	f0, f0, f5	! block 70
	fsub	f7, f4, f0	! block 70
beq_cont.22391:
beq_cont.22387:
beq_cont.22379:
	flw	f2, 4(t1)	! block 73
	la	tmp, inv_two_pi.2496	
	flw	f0, 0(tmp)	! block 73
	fmul	f0, f2, f0	! block 73
	floor	f1, f0	! block 73
	la	tmp, two_pi.2495	
	flw	f0, 0(tmp)	! block 73
	fmul	f0, f1, f0	! block 73
	fsub	f0, f2, f0	! block 73
	la	tmp, l.16469	
	flw	f1, 0(tmp)	! block 73
	fless	t2, f1, f0	! block 73
	bne	t2, zero, beq_else.22392	
	la	tmp, two_pi.2495	
	flw	f1, 0(tmp)	! block 74
	fadd	f0, f0, f1	! block 74
	jal	zero, beq_cont.22393	
beq_else.22392:
beq_cont.22393:
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 76
	fless	t2, f0, f1	! block 76
	bne	t2, zero, beq_else.22394	
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 77
	fsub	f5, f0, f1	! block 77
	la	tmp, pi_half.2493	
	flw	f0, 0(tmp)	! block 77
	fless	t2, f5, f0	! block 77
	bne	t2, zero, beq_else.22396	
	la	tmp, pi.2492	
	flw	f0, 0(tmp)	! block 79
	fsub	f5, f0, f5	! block 79
	la	tmp, pi_quarter.2494	
	flw	f0, 0(tmp)	! block 79
	fless	t2, f5, f0	! block 79
	bne	t2, zero, beq_else.22398	
	la	tmp, pi_half.2493	
	flw	f0, 0(tmp)	! block 81
	fsub	f0, f0, f5	! block 81
	fmul	f5, f0, f0	! block 81
	la	tmp, l.16402	
	flw	f4, 0(tmp)	! block 81
	la	tmp, l.16407	
	flw	f3, 0(tmp)	! block 81
	la	tmp, l.16408	
	flw	f2, 0(tmp)	! block 81
	la	tmp, l.16409	
	flw	f1, 0(tmp)	! block 81
	la	tmp, l.16410	
	flw	f0, 0(tmp)	! block 81
	fmul	f0, f0, f5	! block 81
	fsub	f0, f1, f0	! block 81
	fmul	f0, f0, f5	! block 81
	fsub	f0, f2, f0	! block 81
	fmul	f0, f0, f5	! block 81
	fsub	f0, f3, f0	! block 81
	fmul	f0, f0, f5	! block 81
	fsub	f0, f4, f0	! block 81
	jal	zero, beq_cont.22399	
beq_else.22398:
	fmul	f4, f5, f5	! block 82
	la	tmp, l.16402	
	flw	f3, 0(tmp)	! block 82
	la	tmp, l.16403	
	flw	f2, 0(tmp)	! block 82
	la	tmp, l.16404	
	flw	f1, 0(tmp)	! block 82
	la	tmp, l.16405	
	flw	f0, 0(tmp)	! block 82
	fmul	f0, f0, f4	! block 82
	fsub	f0, f1, f0	! block 82
	fmul	f0, f0, f4	! block 82
	fsub	f0, f2, f0	! block 82
	fmul	f0, f0, f4	! block 82
	fsub	f0, f3, f0	! block 82
	fmul	f0, f5, f0	! block 82
beq_cont.22399:
	jal	zero, beq_cont.22397	
beq_else.22396:
	la	tmp, pi_quarter.2494	
	flw	f0, 0(tmp)	! block 80
	fless	t2, f5, f0	! block 80
	bne	t2, zero, beq_else.22400	
	la	tmp, pi_half.2493	
	flw	f0, 0(tmp)	! block 84
	fsub	f0, f0, f5	! block 84
	fmul	f5, f0, f0	! block 84
	la	tmp, l.16402	
	flw	f4, 0(tmp)	! block 84
	la	tmp, l.16407	
	flw	f3, 0(tmp)	! block 84
	la	tmp, l.16408	
	flw	f2, 0(tmp)	! block 84
	la	tmp, l.16409	
	flw	f1, 0(tmp)	! block 84
	la	tmp, l.16410	
	flw	f0, 0(tmp)	! block 84
	fmul	f0, f0, f5	! block 84
	fsub	f0, f1, f0	! block 84
	fmul	f0, f0, f5	! block 84
	fsub	f0, f2, f0	! block 84
	fmul	f0, f0, f5	! block 84
	fsub	f0, f3, f0	! block 84
	fmul	f0, f0, f5	! block 84
	fsub	f0, f4, f0	! block 84
	jal	zero, beq_cont.22401	
beq_else.22400:
	fmul	f4, f5, f5	! block 85
	la	tmp, l.16402	
	flw	f3, 0(tmp)	! block 85
	la	tmp, l.16403	
	flw	f2, 0(tmp)	! block 85
	la	tmp, l.16404	
	flw	f1, 0(tmp)	! block 85
	la	tmp, l.16405	
	flw	f0, 0(tmp)	! block 85
	fmul	f0, f0, f4	! block 85
	fsub	f0, f1, f0	! block 85
	fmul	f0, f0, f4	! block 85
	fsub	f0, f2, f0	! block 85
	fmul	f0, f0, f4	! block 85
	fsub	f0, f3, f0	! block 85
	fmul	f0, f5, f0	! block 85
beq_cont.22401:
beq_cont.22397:
	fneg	f5, f0	! block 87
	jal	zero, beq_cont.22395	
beq_else.22394:
	la	tmp, pi_half.2493	
	flw	f1, 0(tmp)	! block 78
	fless	t2, f0, f1	! block 78
	bne	t2, zero, beq_else.22402	
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 88
	fsub	f5, f1, f0	! block 88
	la	tmp, pi_quarter.2494	
	flw	f0, 0(tmp)	! block 88
	fless	t2, f5, f0	! block 88
	bne	t2, zero, beq_else.22404	
	la	tmp, pi_half.2493	
	flw	f0, 0(tmp)	! block 90
	fsub	f0, f0, f5	! block 90
	fmul	f5, f0, f0	! block 90
	la	tmp, l.16402	
	flw	f4, 0(tmp)	! block 90
	la	tmp, l.16407	
	flw	f3, 0(tmp)	! block 90
	la	tmp, l.16408	
	flw	f2, 0(tmp)	! block 90
	la	tmp, l.16409	
	flw	f1, 0(tmp)	! block 90
	la	tmp, l.16410	
	flw	f0, 0(tmp)	! block 90
	fmul	f0, f0, f5	! block 90
	fsub	f0, f1, f0	! block 90
	fmul	f0, f0, f5	! block 90
	fsub	f0, f2, f0	! block 90
	fmul	f0, f0, f5	! block 90
	fsub	f0, f3, f0	! block 90
	fmul	f0, f0, f5	! block 90
	fsub	f5, f4, f0	! block 90
	jal	zero, beq_cont.22405	
beq_else.22404:
	fmul	f4, f5, f5	! block 91
	la	tmp, l.16402	
	flw	f3, 0(tmp)	! block 91
	la	tmp, l.16403	
	flw	f2, 0(tmp)	! block 91
	la	tmp, l.16404	
	flw	f1, 0(tmp)	! block 91
	la	tmp, l.16405	
	flw	f0, 0(tmp)	! block 91
	fmul	f0, f0, f4	! block 91
	fsub	f0, f1, f0	! block 91
	fmul	f0, f0, f4	! block 91
	fsub	f0, f2, f0	! block 91
	fmul	f0, f0, f4	! block 91
	fsub	f0, f3, f0	! block 91
	fmul	f5, f5, f0	! block 91
beq_cont.22405:
	jal	zero, beq_cont.22403	
beq_else.22402:
	la	tmp, pi_quarter.2494	
	flw	f1, 0(tmp)	! block 89
	fless	t2, f0, f1	! block 89
	bne	t2, zero, beq_else.22406	
	la	tmp, pi_half.2493	
	flw	f1, 0(tmp)	! block 93
	fsub	f0, f1, f0	! block 93
	fmul	f5, f0, f0	! block 93
	la	tmp, l.16402	
	flw	f4, 0(tmp)	! block 93
	la	tmp, l.16407	
	flw	f3, 0(tmp)	! block 93
	la	tmp, l.16408	
	flw	f2, 0(tmp)	! block 93
	la	tmp, l.16409	
	flw	f1, 0(tmp)	! block 93
	la	tmp, l.16410	
	flw	f0, 0(tmp)	! block 93
	fmul	f0, f0, f5	! block 93
	fsub	f0, f1, f0	! block 93
	fmul	f0, f0, f5	! block 93
	fsub	f0, f2, f0	! block 93
	fmul	f0, f0, f5	! block 93
	fsub	f0, f3, f0	! block 93
	fmul	f0, f0, f5	! block 93
	fsub	f5, f4, f0	! block 93
	jal	zero, beq_cont.22407	
beq_else.22406:
	fmul	f5, f0, f0	! block 94
	la	tmp, l.16402	
	flw	f4, 0(tmp)	! block 94
	la	tmp, l.16403	
	flw	f3, 0(tmp)	! block 94
	la	tmp, l.16404	
	flw	f2, 0(tmp)	! block 94
	la	tmp, l.16405	
	flw	f1, 0(tmp)	! block 94
	fmul	f1, f1, f5	! block 94
	fsub	f1, f2, f1	! block 94
	fmul	f1, f1, f5	! block 94
	fsub	f1, f3, f1	! block 94
	fmul	f1, f1, f5	! block 94
	fsub	f1, f4, f1	! block 94
	fmul	f5, f1, f0	! block 94
beq_cont.22407:
beq_cont.22403:
beq_cont.22395:
	flw	f2, 8(t1)	! block 97
	la	tmp, inv_two_pi.2496	
	flw	f0, 0(tmp)	! block 97
	fmul	f0, f2, f0	! block 97
	floor	f1, f0	! block 97
	la	tmp, two_pi.2495	
	flw	f0, 0(tmp)	! block 97
	fmul	f0, f1, f0	! block 97
	fsub	f0, f2, f0	! block 97
	la	tmp, l.16469	
	flw	f1, 0(tmp)	! block 97
	fless	t2, f1, f0	! block 97
	bne	t2, zero, beq_else.22408	
	la	tmp, two_pi.2495	
	flw	f1, 0(tmp)	! block 98
	fadd	f0, f0, f1	! block 98
	jal	zero, beq_cont.22409	
beq_else.22408:
beq_cont.22409:
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 100
	fless	t2, f0, f1	! block 100
	bne	t2, zero, beq_else.22410	
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 101
	fsub	f1, f0, f1	! block 101
	la	tmp, pi_half.2493	
	flw	f0, 0(tmp)	! block 101
	fless	t2, f1, f0	! block 101
	bne	t2, zero, beq_else.22412	
	la	tmp, pi.2492	
	flw	f0, 0(tmp)	! block 103
	fsub	f1, f0, f1	! block 103
	la	tmp, pi_quarter.2494	
	flw	f0, 0(tmp)	! block 103
	fless	t2, f1, f0	! block 103
	bne	t2, zero, beq_else.22414	
	la	tmp, pi_half.2493	
	flw	f0, 0(tmp)	! block 105
	fsub	f6, f0, f1	! block 105
	fmul	f4, f6, f6	! block 105
	la	tmp, l.16402	
	flw	f3, 0(tmp)	! block 105
	la	tmp, l.16403	
	flw	f2, 0(tmp)	! block 105
	la	tmp, l.16404	
	flw	f1, 0(tmp)	! block 105
	la	tmp, l.16405	
	flw	f0, 0(tmp)	! block 105
	fmul	f0, f0, f4	! block 105
	fsub	f0, f1, f0	! block 105
	fmul	f0, f0, f4	! block 105
	fsub	f0, f2, f0	! block 105
	fmul	f0, f0, f4	! block 105
	fsub	f0, f3, f0	! block 105
	fmul	f0, f6, f0	! block 105
	jal	zero, beq_cont.22415	
beq_else.22414:
	fmul	f6, f1, f1	! block 106
	la	tmp, l.16402	
	flw	f4, 0(tmp)	! block 106
	la	tmp, l.16407	
	flw	f3, 0(tmp)	! block 106
	la	tmp, l.16408	
	flw	f2, 0(tmp)	! block 106
	la	tmp, l.16409	
	flw	f1, 0(tmp)	! block 106
	la	tmp, l.16410	
	flw	f0, 0(tmp)	! block 106
	fmul	f0, f0, f6	! block 106
	fsub	f0, f1, f0	! block 106
	fmul	f0, f0, f6	! block 106
	fsub	f0, f2, f0	! block 106
	fmul	f0, f0, f6	! block 106
	fsub	f0, f3, f0	! block 106
	fmul	f0, f0, f6	! block 106
	fsub	f0, f4, f0	! block 106
beq_cont.22415:
	fneg	f0, f0	! block 107
	jal	zero, beq_cont.22413	
beq_else.22412:
	la	tmp, pi_quarter.2494	
	flw	f0, 0(tmp)	! block 104
	fless	t2, f1, f0	! block 104
	bne	t2, zero, beq_else.22416	
	la	tmp, pi_half.2493	
	flw	f0, 0(tmp)	! block 108
	fsub	f6, f0, f1	! block 108
	fmul	f4, f6, f6	! block 108
	la	tmp, l.16402	
	flw	f3, 0(tmp)	! block 108
	la	tmp, l.16403	
	flw	f2, 0(tmp)	! block 108
	la	tmp, l.16404	
	flw	f1, 0(tmp)	! block 108
	la	tmp, l.16405	
	flw	f0, 0(tmp)	! block 108
	fmul	f0, f0, f4	! block 108
	fsub	f0, f1, f0	! block 108
	fmul	f0, f0, f4	! block 108
	fsub	f0, f2, f0	! block 108
	fmul	f0, f0, f4	! block 108
	fsub	f0, f3, f0	! block 108
	fmul	f0, f6, f0	! block 108
	jal	zero, beq_cont.22417	
beq_else.22416:
	fmul	f6, f1, f1	! block 109
	la	tmp, l.16402	
	flw	f4, 0(tmp)	! block 109
	la	tmp, l.16407	
	flw	f3, 0(tmp)	! block 109
	la	tmp, l.16408	
	flw	f2, 0(tmp)	! block 109
	la	tmp, l.16409	
	flw	f1, 0(tmp)	! block 109
	la	tmp, l.16410	
	flw	f0, 0(tmp)	! block 109
	fmul	f0, f0, f6	! block 109
	fsub	f0, f1, f0	! block 109
	fmul	f0, f0, f6	! block 109
	fsub	f0, f2, f0	! block 109
	fmul	f0, f0, f6	! block 109
	fsub	f0, f3, f0	! block 109
	fmul	f0, f0, f6	! block 109
	fsub	f0, f4, f0	! block 109
beq_cont.22417:
beq_cont.22413:
	fneg	f4, f0	! block 111
	jal	zero, beq_cont.22411	
beq_else.22410:
	la	tmp, pi_half.2493	
	flw	f1, 0(tmp)	! block 102
	fless	t2, f0, f1	! block 102
	bne	t2, zero, beq_else.22418	
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 112
	fsub	f1, f1, f0	! block 112
	la	tmp, pi_quarter.2494	
	flw	f0, 0(tmp)	! block 112
	fless	t2, f1, f0	! block 112
	bne	t2, zero, beq_else.22420	
	la	tmp, pi_half.2493	
	flw	f0, 0(tmp)	! block 114
	fsub	f6, f0, f1	! block 114
	fmul	f4, f6, f6	! block 114
	la	tmp, l.16402	
	flw	f3, 0(tmp)	! block 114
	la	tmp, l.16403	
	flw	f2, 0(tmp)	! block 114
	la	tmp, l.16404	
	flw	f1, 0(tmp)	! block 114
	la	tmp, l.16405	
	flw	f0, 0(tmp)	! block 114
	fmul	f0, f0, f4	! block 114
	fsub	f0, f1, f0	! block 114
	fmul	f0, f0, f4	! block 114
	fsub	f0, f2, f0	! block 114
	fmul	f0, f0, f4	! block 114
	fsub	f0, f3, f0	! block 114
	fmul	f0, f6, f0	! block 114
	jal	zero, beq_cont.22421	
beq_else.22420:
	fmul	f6, f1, f1	! block 115
	la	tmp, l.16402	
	flw	f4, 0(tmp)	! block 115
	la	tmp, l.16407	
	flw	f3, 0(tmp)	! block 115
	la	tmp, l.16408	
	flw	f2, 0(tmp)	! block 115
	la	tmp, l.16409	
	flw	f1, 0(tmp)	! block 115
	la	tmp, l.16410	
	flw	f0, 0(tmp)	! block 115
	fmul	f0, f0, f6	! block 115
	fsub	f0, f1, f0	! block 115
	fmul	f0, f0, f6	! block 115
	fsub	f0, f2, f0	! block 115
	fmul	f0, f0, f6	! block 115
	fsub	f0, f3, f0	! block 115
	fmul	f0, f0, f6	! block 115
	fsub	f0, f4, f0	! block 115
beq_cont.22421:
	fneg	f4, f0	! block 116
	jal	zero, beq_cont.22419	
beq_else.22418:
	la	tmp, pi_quarter.2494	
	flw	f1, 0(tmp)	! block 113
	fless	t2, f0, f1	! block 113
	bne	t2, zero, beq_else.22422	
	la	tmp, pi_half.2493	
	flw	f1, 0(tmp)	! block 117
	fsub	f6, f1, f0	! block 117
	fmul	f4, f6, f6	! block 117
	la	tmp, l.16402	
	flw	f3, 0(tmp)	! block 117
	la	tmp, l.16403	
	flw	f2, 0(tmp)	! block 117
	la	tmp, l.16404	
	flw	f1, 0(tmp)	! block 117
	la	tmp, l.16405	
	flw	f0, 0(tmp)	! block 117
	fmul	f0, f0, f4	! block 117
	fsub	f0, f1, f0	! block 117
	fmul	f0, f0, f4	! block 117
	fsub	f0, f2, f0	! block 117
	fmul	f0, f0, f4	! block 117
	fsub	f0, f3, f0	! block 117
	fmul	f4, f6, f0	! block 117
	jal	zero, beq_cont.22423	
beq_else.22422:
	fmul	f6, f0, f0	! block 118
	la	tmp, l.16402	
	flw	f4, 0(tmp)	! block 118
	la	tmp, l.16407	
	flw	f3, 0(tmp)	! block 118
	la	tmp, l.16408	
	flw	f2, 0(tmp)	! block 118
	la	tmp, l.16409	
	flw	f1, 0(tmp)	! block 118
	la	tmp, l.16410	
	flw	f0, 0(tmp)	! block 118
	fmul	f0, f0, f6	! block 118
	fsub	f0, f1, f0	! block 118
	fmul	f0, f0, f6	! block 118
	fsub	f0, f2, f0	! block 118
	fmul	f0, f0, f6	! block 118
	fsub	f0, f3, f0	! block 118
	fmul	f0, f0, f6	! block 118
	fsub	f4, f4, f0	! block 118
beq_cont.22423:
beq_cont.22419:
beq_cont.22411:
	flw	f2, 8(t1)	! block 121
	la	tmp, inv_two_pi.2496	
	flw	f0, 0(tmp)	! block 121
	fmul	f0, f2, f0	! block 121
	floor	f1, f0	! block 121
	la	tmp, two_pi.2495	
	flw	f0, 0(tmp)	! block 121
	fmul	f0, f1, f0	! block 121
	fsub	f0, f2, f0	! block 121
	la	tmp, l.16469	
	flw	f1, 0(tmp)	! block 121
	fless	t2, f1, f0	! block 121
	bne	t2, zero, beq_else.22424	
	la	tmp, two_pi.2495	
	flw	f1, 0(tmp)	! block 122
	fadd	f0, f0, f1	! block 122
	jal	zero, beq_cont.22425	
beq_else.22424:
beq_cont.22425:
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 124
	fless	t2, f0, f1	! block 124
	bne	t2, zero, beq_else.22426	
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 125
	fsub	f6, f0, f1	! block 125
	la	tmp, pi_half.2493	
	flw	f0, 0(tmp)	! block 125
	fless	t2, f6, f0	! block 125
	bne	t2, zero, beq_else.22428	
	la	tmp, pi.2492	
	flw	f0, 0(tmp)	! block 127
	fsub	f6, f0, f6	! block 127
	la	tmp, pi_quarter.2494	
	flw	f0, 0(tmp)	! block 127
	fless	t2, f6, f0	! block 127
	bne	t2, zero, beq_else.22430	
	la	tmp, pi_half.2493	
	flw	f0, 0(tmp)	! block 129
	fsub	f0, f0, f6	! block 129
	fmul	f6, f0, f0	! block 129
	la	tmp, l.16402	
	flw	f3, 0(tmp)	! block 129
	la	tmp, l.16407	
	flw	f8, 0(tmp)	! block 129
	la	tmp, l.16408	
	flw	f2, 0(tmp)	! block 129
	la	tmp, l.16409	
	flw	f1, 0(tmp)	! block 129
	la	tmp, l.16410	
	flw	f0, 0(tmp)	! block 129
	fmul	f0, f0, f6	! block 129
	fsub	f0, f1, f0	! block 129
	fmul	f0, f0, f6	! block 129
	fsub	f0, f2, f0	! block 129
	fmul	f0, f0, f6	! block 129
	fsub	f0, f8, f0	! block 129
	fmul	f0, f0, f6	! block 129
	fsub	f0, f3, f0	! block 129
	jal	zero, beq_cont.22431	
beq_else.22430:
	fmul	f8, f6, f6	! block 130
	la	tmp, l.16402	
	flw	f3, 0(tmp)	! block 130
	la	tmp, l.16403	
	flw	f2, 0(tmp)	! block 130
	la	tmp, l.16404	
	flw	f1, 0(tmp)	! block 130
	la	tmp, l.16405	
	flw	f0, 0(tmp)	! block 130
	fmul	f0, f0, f8	! block 130
	fsub	f0, f1, f0	! block 130
	fmul	f0, f0, f8	! block 130
	fsub	f0, f2, f0	! block 130
	fmul	f0, f0, f8	! block 130
	fsub	f0, f3, f0	! block 130
	fmul	f0, f6, f0	! block 130
beq_cont.22431:
	jal	zero, beq_cont.22429	
beq_else.22428:
	la	tmp, pi_quarter.2494	
	flw	f0, 0(tmp)	! block 128
	fless	t2, f6, f0	! block 128
	bne	t2, zero, beq_else.22432	
	la	tmp, pi_half.2493	
	flw	f0, 0(tmp)	! block 132
	fsub	f0, f0, f6	! block 132
	fmul	f6, f0, f0	! block 132
	la	tmp, l.16402	
	flw	f3, 0(tmp)	! block 132
	la	tmp, l.16407	
	flw	f8, 0(tmp)	! block 132
	la	tmp, l.16408	
	flw	f2, 0(tmp)	! block 132
	la	tmp, l.16409	
	flw	f1, 0(tmp)	! block 132
	la	tmp, l.16410	
	flw	f0, 0(tmp)	! block 132
	fmul	f0, f0, f6	! block 132
	fsub	f0, f1, f0	! block 132
	fmul	f0, f0, f6	! block 132
	fsub	f0, f2, f0	! block 132
	fmul	f0, f0, f6	! block 132
	fsub	f0, f8, f0	! block 132
	fmul	f0, f0, f6	! block 132
	fsub	f0, f3, f0	! block 132
	jal	zero, beq_cont.22433	
beq_else.22432:
	fmul	f8, f6, f6	! block 133
	la	tmp, l.16402	
	flw	f3, 0(tmp)	! block 133
	la	tmp, l.16403	
	flw	f2, 0(tmp)	! block 133
	la	tmp, l.16404	
	flw	f1, 0(tmp)	! block 133
	la	tmp, l.16405	
	flw	f0, 0(tmp)	! block 133
	fmul	f0, f0, f8	! block 133
	fsub	f0, f1, f0	! block 133
	fmul	f0, f0, f8	! block 133
	fsub	f0, f2, f0	! block 133
	fmul	f0, f0, f8	! block 133
	fsub	f0, f3, f0	! block 133
	fmul	f0, f6, f0	! block 133
beq_cont.22433:
beq_cont.22429:
	fneg	f6, f0	! block 135
	jal	zero, beq_cont.22427	
beq_else.22426:
	la	tmp, pi_half.2493	
	flw	f1, 0(tmp)	! block 126
	fless	t2, f0, f1	! block 126
	bne	t2, zero, beq_else.22434	
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 136
	fsub	f6, f1, f0	! block 136
	la	tmp, pi_quarter.2494	
	flw	f0, 0(tmp)	! block 136
	fless	t2, f6, f0	! block 136
	bne	t2, zero, beq_else.22436	
	la	tmp, pi_half.2493	
	flw	f0, 0(tmp)	! block 138
	fsub	f0, f0, f6	! block 138
	fmul	f6, f0, f0	! block 138
	la	tmp, l.16402	
	flw	f3, 0(tmp)	! block 138
	la	tmp, l.16407	
	flw	f8, 0(tmp)	! block 138
	la	tmp, l.16408	
	flw	f2, 0(tmp)	! block 138
	la	tmp, l.16409	
	flw	f1, 0(tmp)	! block 138
	la	tmp, l.16410	
	flw	f0, 0(tmp)	! block 138
	fmul	f0, f0, f6	! block 138
	fsub	f0, f1, f0	! block 138
	fmul	f0, f0, f6	! block 138
	fsub	f0, f2, f0	! block 138
	fmul	f0, f0, f6	! block 138
	fsub	f0, f8, f0	! block 138
	fmul	f0, f0, f6	! block 138
	fsub	f6, f3, f0	! block 138
	jal	zero, beq_cont.22437	
beq_else.22436:
	fmul	f8, f6, f6	! block 139
	la	tmp, l.16402	
	flw	f3, 0(tmp)	! block 139
	la	tmp, l.16403	
	flw	f2, 0(tmp)	! block 139
	la	tmp, l.16404	
	flw	f1, 0(tmp)	! block 139
	la	tmp, l.16405	
	flw	f0, 0(tmp)	! block 139
	fmul	f0, f0, f8	! block 139
	fsub	f0, f1, f0	! block 139
	fmul	f0, f0, f8	! block 139
	fsub	f0, f2, f0	! block 139
	fmul	f0, f0, f8	! block 139
	fsub	f0, f3, f0	! block 139
	fmul	f6, f6, f0	! block 139
beq_cont.22437:
	jal	zero, beq_cont.22435	
beq_else.22434:
	la	tmp, pi_quarter.2494	
	flw	f1, 0(tmp)	! block 137
	fless	t2, f0, f1	! block 137
	bne	t2, zero, beq_else.22438	
	la	tmp, pi_half.2493	
	flw	f1, 0(tmp)	! block 141
	fsub	f0, f1, f0	! block 141
	fmul	f6, f0, f0	! block 141
	la	tmp, l.16402	
	flw	f3, 0(tmp)	! block 141
	la	tmp, l.16407	
	flw	f8, 0(tmp)	! block 141
	la	tmp, l.16408	
	flw	f2, 0(tmp)	! block 141
	la	tmp, l.16409	
	flw	f1, 0(tmp)	! block 141
	la	tmp, l.16410	
	flw	f0, 0(tmp)	! block 141
	fmul	f0, f0, f6	! block 141
	fsub	f0, f1, f0	! block 141
	fmul	f0, f0, f6	! block 141
	fsub	f0, f2, f0	! block 141
	fmul	f0, f0, f6	! block 141
	fsub	f0, f8, f0	! block 141
	fmul	f0, f0, f6	! block 141
	fsub	f6, f3, f0	! block 141
	jal	zero, beq_cont.22439	
beq_else.22438:
	fmul	f8, f0, f0	! block 142
	la	tmp, l.16402	
	flw	f6, 0(tmp)	! block 142
	la	tmp, l.16403	
	flw	f3, 0(tmp)	! block 142
	la	tmp, l.16404	
	flw	f2, 0(tmp)	! block 142
	la	tmp, l.16405	
	flw	f1, 0(tmp)	! block 142
	fmul	f1, f1, f8	! block 142
	fsub	f1, f2, f1	! block 142
	fmul	f1, f1, f8	! block 142
	fsub	f1, f3, f1	! block 142
	fmul	f1, f1, f8	! block 142
	fsub	f1, f6, f1	! block 142
	fmul	f6, f1, f0	! block 142
beq_cont.22439:
beq_cont.22435:
beq_cont.22427:
	fmul	f11, f7, f4	! block 145
	fmul	f2, f14, f5	! block 145
	fmul	f1, f2, f4	! block 145
	fmul	f0, f12, f6	! block 145
	fsub	f10, f1, f0	! block 145
	fmul	f3, f12, f5	! block 145
	fmul	f1, f3, f4	! block 145
	fmul	f0, f14, f6	! block 145
	fadd	f1, f1, f0	! block 145
	fmul	f9, f7, f6	! block 145
	fmul	f2, f2, f6	! block 145
	fmul	f0, f12, f4	! block 145
	fadd	f8, f2, f0	! block 145
	fmul	f2, f3, f6	! block 145
	fmul	f0, f4, f14	! block 145
	fsub	f13, f2, f0	! block 145
	fneg	f6, f5	! block 145
	fmul	f5, f7, f14	! block 145
	fmul	f12, f12, f7	! block 145
	flw	f2, 0(t0)	! block 145
	flw	f7, 4(t0)	! block 145
	flw	f4, 8(t0)	! block 145
	fsqr	f0, f11	! block 145
	fmul	f3, f0, f2	! block 145
	fsqr	f0, f9	! block 145
	fmul	f0, f0, f7	! block 145
	fadd	f3, f3, f0	! block 145
	fsqr	f0, f6	! block 145
	fmul	f0, f0, f4	! block 145
	fadd	f0, f3, f0	! block 145
	fsw	f0, 0(t0)	! block 145
	fsqr	f0, f10	! block 145
	fmul	f3, f0, f2	! block 145
	fsqr	f0, f8	! block 145
	fmul	f0, f0, f7	! block 145
	fadd	f3, f3, f0	! block 145
	fsqr	f0, f5	! block 145
	fmul	f0, f0, f4	! block 145
	fadd	f0, f3, f0	! block 145
	fsw	f0, 4(t0)	! block 145
	fsqr	f0, f1	! block 145
	fmul	f3, f0, f2	! block 145
	fsqr	f0, f13	! block 145
	fmul	f0, f0, f7	! block 145
	fadd	f3, f3, f0	! block 145
	fsqr	f0, f12	! block 145
	fmul	f0, f0, f4	! block 145
	fadd	f0, f3, f0	! block 145
	fsw	f0, 8(t0)	! block 145
	la	tmp, l.16768	
	flw	f3, 0(tmp)	! block 145
	fmul	f0, f2, f10	! block 145
	fmul	f14, f0, f1	! block 145
	fmul	f0, f7, f8	! block 145
	fmul	f0, f0, f13	! block 145
	fadd	f14, f14, f0	! block 145
	fmul	f0, f4, f5	! block 145
	fmul	f0, f0, f12	! block 145
	fadd	f0, f14, f0	! block 145
	fmul	f0, f3, f0	! block 145
	fsw	f0, 0(t1)	! block 145
	la	tmp, l.16768	
	flw	f3, 0(tmp)	! block 145
	fmul	f0, f2, f11	! block 145
	fmul	f1, f0, f1	! block 145
	fmul	f0, f7, f9	! block 145
	fmul	f0, f0, f13	! block 145
	fadd	f1, f1, f0	! block 145
	fmul	f0, f4, f6	! block 145
	fmul	f0, f0, f12	! block 145
	fadd	f0, f1, f0	! block 145
	fmul	f0, f3, f0	! block 145
	fsw	f0, 4(t1)	! block 145
	la	tmp, l.16768	
	flw	f3, 0(tmp)	! block 145
	fmul	f0, f2, f11	! block 145
	fmul	f1, f0, f10	! block 145
	fmul	f0, f7, f9	! block 145
	fmul	f0, f0, f8	! block 145
	fadd	f1, f1, f0	! block 145
	fmul	f0, f4, f6	! block 145
	fmul	f0, f0, f5	! block 145
	fadd	f0, f1, f0	! block 145
	fmul	f0, f3, f0	! block 145
	fsw	f0, 8(t1)	! block 145
	ret
read_nth_object.2653:
	sw	t0, -4(sp)	! block 1
	read_int	t0	! block 1
	sw	t0, -8(sp)	! block 1
	li	t0, -1	! block 1
	lw	t1, -8(sp)	! block 1
	bne	t1, t0, beq_else.22440	
	li	t0, 0	! block 2
	ret
beq_else.22440:
	read_int	t0	! block 3
	sw	t0, -12(sp)	! block 3
	read_int	t0	! block 3
	sw	t0, -16(sp)	! block 3
	read_int	t0	! block 3
	sw	t0, -20(sp)	! block 3
	li	t0, 3	! block 3
	la	tmp, l.16469	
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
	la	tmp, l.16469	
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
	la	tmp, l.16469	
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
	la	tmp, l.16469	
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
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 48	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 48	! block 3
	sw	t0, -44(sp)	! block 3
	lw	t0, -20(sp)	! block 3
	bne	t0, zero, beq_else.22441	
	jal	zero, beq_cont.22442	
beq_else.22441:
	read_float	f0	! block 5
	la	tmp, l.16466	
	flw	f1, 0(tmp)	! block 5
	fmul	f0, f0, f1	! block 5
	lw	t0, -44(sp)	! block 5
	fsw	f0, 0(t0)	! block 5
	read_float	f0	! block 5
	la	tmp, l.16466	
	flw	f1, 0(tmp)	! block 5
	fmul	f0, f0, f1	! block 5
	lw	t0, -44(sp)	! block 5
	fsw	f0, 4(t0)	! block 5
	read_float	f0	! block 5
	la	tmp, l.16466	
	flw	f1, 0(tmp)	! block 5
	fmul	f0, f0, f1	! block 5
	lw	t0, -44(sp)	! block 5
	fsw	f0, 8(t0)	! block 5
beq_cont.22442:
	li	t1, 2	! block 6
	lw	t0, -12(sp)	! block 6
	bne	t0, t1, beq_else.22443	
	li	t0, 1	! block 7
	sw	t0, -48(sp)	! block 7
	jal	zero, beq_cont.22444	
beq_else.22443:
	lw	t0, -32(sp)	! block 8
	sw	t0, -48(sp)	! block 8
beq_cont.22444:
	li	t0, 4	! block 9
	la	tmp, l.16469	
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
	bne	t0, t1, beq_else.22445	
	lw	t0, -24(sp)	! block 10
	flw	f1, 0(t0)	! block 10
	fiszero	t0, f1	! block 10
	bne	t0, zero, beq_else.22447	
	fiszero	t0, f1	! block 12
	bne	t0, zero, beq_else.22449	
	fispos	t0, f1	! block 14
	bne	t0, zero, beq_else.22451	
	la	tmp, l.16815	
	flw	f0, 0(tmp)	! block 16
	jal	zero, beq_cont.22452	
beq_else.22451:
	la	tmp, l.16402	
	flw	f0, 0(tmp)	! block 17
beq_cont.22452:
	jal	zero, beq_cont.22450	
beq_else.22449:
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 15
beq_cont.22450:
	fsqr	f1, f1	! block 19
	finv	f1, f1	! block 19
	fmul	f0, f0, f1	! block 19
	jal	zero, beq_cont.22448	
beq_else.22447:
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 13
beq_cont.22448:
	lw	t0, -24(sp)	! block 20
	fsw	f0, 0(t0)	! block 20
	lw	t0, -24(sp)	! block 20
	flw	f1, 4(t0)	! block 20
	fiszero	t0, f1	! block 20
	bne	t0, zero, beq_else.22453	
	fiszero	t0, f1	! block 21
	bne	t0, zero, beq_else.22455	
	fispos	t0, f1	! block 23
	bne	t0, zero, beq_else.22457	
	la	tmp, l.16815	
	flw	f0, 0(tmp)	! block 25
	jal	zero, beq_cont.22458	
beq_else.22457:
	la	tmp, l.16402	
	flw	f0, 0(tmp)	! block 26
beq_cont.22458:
	jal	zero, beq_cont.22456	
beq_else.22455:
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 24
beq_cont.22456:
	fsqr	f1, f1	! block 28
	finv	f1, f1	! block 28
	fmul	f0, f0, f1	! block 28
	jal	zero, beq_cont.22454	
beq_else.22453:
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 22
beq_cont.22454:
	lw	t0, -24(sp)	! block 29
	fsw	f0, 4(t0)	! block 29
	lw	t0, -24(sp)	! block 29
	flw	f1, 8(t0)	! block 29
	fiszero	t0, f1	! block 29
	bne	t0, zero, beq_else.22459	
	fiszero	t0, f1	! block 30
	bne	t0, zero, beq_else.22461	
	fispos	t0, f1	! block 32
	bne	t0, zero, beq_else.22463	
	la	tmp, l.16815	
	flw	f0, 0(tmp)	! block 34
	jal	zero, beq_cont.22464	
beq_else.22463:
	la	tmp, l.16402	
	flw	f0, 0(tmp)	! block 35
beq_cont.22464:
	jal	zero, beq_cont.22462	
beq_else.22461:
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 33
beq_cont.22462:
	fsqr	f1, f1	! block 37
	finv	f1, f1	! block 37
	fmul	f0, f0, f1	! block 37
	jal	zero, beq_cont.22460	
beq_else.22459:
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 31
beq_cont.22460:
	lw	t0, -24(sp)	! block 38
	fsw	f0, 8(t0)	! block 38
	jal	zero, beq_cont.22446	
beq_else.22445:
	li	t1, 2	! block 11
	lw	t0, -12(sp)	! block 11
	bne	t0, t1, beq_else.22465	
	lw	t0, -32(sp)	! block 39
	xori	t1, t0, 1	! block 39
	lw	t0, -24(sp)	! block 39
	flw	f0, 0(t0)	! block 39
	fsqr	f0, f0	! block 39
	lw	t0, -24(sp)	! block 39
	flw	f1, 4(t0)	! block 39
	fsqr	f1, f1	! block 39
	fadd	f0, f0, f1	! block 39
	lw	t0, -24(sp)	! block 39
	flw	f1, 8(t0)	! block 39
	fsqr	f1, f1	! block 39
	fadd	f0, f0, f1	! block 39
	fsqrt	f1, f0	! block 39
	fiszero	t0, f1	! block 39
	bne	t0, zero, beq_else.22467	
	bne	t1, zero, beq_else.22469	
	la	tmp, l.16402	
	flw	f0, 0(tmp)	! block 43
	finv	f1, f1	! block 43
	fmul	f1, f0, f1	! block 43
	jal	zero, beq_cont.22470	
beq_else.22469:
	la	tmp, l.16815	
	flw	f0, 0(tmp)	! block 44
	finv	f1, f1	! block 44
	fmul	f1, f0, f1	! block 44
beq_cont.22470:
	jal	zero, beq_cont.22468	
beq_else.22467:
	la	tmp, l.16402	
	flw	f1, 0(tmp)	! block 42
beq_cont.22468:
	lw	t0, -24(sp)	! block 46
	flw	f0, 0(t0)	! block 46
	fmul	f0, f0, f1	! block 46
	lw	t0, -24(sp)	! block 46
	fsw	f0, 0(t0)	! block 46
	lw	t0, -24(sp)	! block 46
	flw	f0, 4(t0)	! block 46
	fmul	f0, f0, f1	! block 46
	lw	t0, -24(sp)	! block 46
	fsw	f0, 4(t0)	! block 46
	lw	t0, -24(sp)	! block 46
	flw	f0, 8(t0)	! block 46
	fmul	f0, f0, f1	! block 46
	lw	t0, -24(sp)	! block 46
	fsw	f0, 8(t0)	! block 46
	jal	zero, beq_cont.22466	
beq_else.22465:
beq_cont.22466:
beq_cont.22446:
	lw	t0, -20(sp)	! block 48
	bne	t0, zero, beq_else.22471	
	jal	zero, beq_cont.22472	
beq_else.22471:
	lw	t0, -24(sp)	! block 50
	lw	t1, -44(sp)	! block 50
	subi	sp, sp, 56	! block 50
	sw	ra, 0(sp)	! block 50
	jal	ra, rotate_quadratic_matrix.2650	! block 50
	lw	ra, 0(sp)	! block 50
	addi	sp, sp, 56	! block 50
beq_cont.22472:
	li	t0, 1	! block 51
	ret
read_net_item.2659:
	sw	t0, -4(sp)	! block 1
	read_int	t0	! block 1
	sw	t0, -8(sp)	! block 1
	li	t1, -1	! block 1
	lw	t0, -8(sp)	! block 1
	bne	t0, t1, beq_else.22473	
	lw	t0, -4(sp)	! block 2
	addi	t0, t0, 1	! block 2
	jal	zero, min_caml_create_array	! block 2
beq_else.22473:
	lw	t0, -4(sp)	! block 3
	addi	t0, t0, 1	! block 3
	sw	t0, -12(sp)	! block 3
	read_int	t0	! block 3
	sw	t0, -16(sp)	! block 3
	li	t1, -1	! block 3
	lw	t0, -16(sp)	! block 3
	bne	t0, t1, beq_else.22474	
	lw	t0, -12(sp)	! block 4
	addi	t0, t0, 1	! block 4
	subi	sp, sp, 24	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, min_caml_create_array	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 24	! block 4
	jal	zero, beq_cont.22475	
beq_else.22474:
	lw	t0, -12(sp)	! block 5
	addi	t0, t0, 1	! block 5
	sw	t0, -20(sp)	! block 5
	read_int	t0	! block 5
	sw	t0, -24(sp)	! block 5
	li	t1, -1	! block 5
	lw	t0, -24(sp)	! block 5
	bne	t0, t1, beq_else.22476	
	lw	t0, -20(sp)	! block 6
	addi	t0, t0, 1	! block 6
	subi	sp, sp, 32	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, min_caml_create_array	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 32	! block 6
	jal	zero, beq_cont.22477	
beq_else.22476:
	lw	t0, -20(sp)	! block 7
	addi	t0, t0, 1	! block 7
	sw	t0, -28(sp)	! block 7
	read_int	t0	! block 7
	sw	t0, -32(sp)	! block 7
	li	t1, -1	! block 7
	lw	t0, -32(sp)	! block 7
	bne	t0, t1, beq_else.22478	
	lw	t0, -28(sp)	! block 8
	addi	t0, t0, 1	! block 8
	subi	sp, sp, 40	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 40	! block 8
	jal	zero, beq_cont.22479	
beq_else.22478:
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
beq_cont.22479:
	lw	t1, -20(sp)	! block 10
	slli	t1, t1, 2	! block 10
	add	t2, t0, t1	! block 10
	lw	t1, -24(sp)	! block 10
	sw	t1, 0(t2)	! block 10
beq_cont.22477:
	lw	t1, -12(sp)	! block 11
	slli	t1, t1, 2	! block 11
	add	t2, t0, t1	! block 11
	lw	t1, -16(sp)	! block 11
	sw	t1, 0(t2)	! block 11
beq_cont.22475:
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
	bne	t0, t1, beq_else.22480	
	li	t0, 1	! block 2
	subi	sp, sp, 16	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, min_caml_create_array	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 16	! block 2
	sw	t0, -12(sp)	! block 2
	jal	zero, beq_cont.22481	
beq_else.22480:
	read_int	t0	! block 3
	sw	t0, -16(sp)	! block 3
	li	t1, -1	! block 3
	lw	t0, -16(sp)	! block 3
	bne	t0, t1, beq_else.22482	
	li	t0, 2	! block 4
	subi	sp, sp, 24	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, min_caml_create_array	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 24	! block 4
	jal	zero, beq_cont.22483	
beq_else.22482:
	read_int	t0	! block 5
	sw	t0, -20(sp)	! block 5
	li	t1, -1	! block 5
	lw	t0, -20(sp)	! block 5
	bne	t0, t1, beq_else.22484	
	li	t0, 3	! block 6
	subi	sp, sp, 24	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, min_caml_create_array	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 24	! block 6
	jal	zero, beq_cont.22485	
beq_else.22484:
	li	t0, 3	! block 7
	subi	sp, sp, 24	! block 7
	sw	ra, 0(sp)	! block 7
	jal	ra, read_net_item.2659	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 24	! block 7
	lw	t1, -20(sp)	! block 7
	sw	t1, 8(t0)	! block 7
beq_cont.22485:
	lw	t1, -16(sp)	! block 8
	sw	t1, 4(t0)	! block 8
beq_cont.22483:
	lw	t1, -8(sp)	! block 9
	sw	t1, 0(t0)	! block 9
	sw	t0, -12(sp)	! block 9
beq_cont.22481:
	lw	t0, -12(sp)	! block 10
	lw	t0, 0(t0)	! block 10
	li	t1, -1	! block 10
	bne	t0, t1, beq_else.22486	
	lw	t0, -4(sp)	! block 11
	addi	t0, t0, 1	! block 11
	lw	t1, -12(sp)	! block 11
	jal	zero, min_caml_create_array	! block 11
beq_else.22486:
	lw	t0, -4(sp)	! block 12
	addi	t0, t0, 1	! block 12
	sw	t0, -24(sp)	! block 12
	read_int	t0	! block 12
	sw	t0, -28(sp)	! block 12
	li	t1, -1	! block 12
	lw	t0, -28(sp)	! block 12
	bne	t0, t1, beq_else.22487	
	li	t0, 1	! block 13
	subi	sp, sp, 32	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 32	! block 13
	sw	t0, -32(sp)	! block 13
	jal	zero, beq_cont.22488	
beq_else.22487:
	read_int	t0	! block 14
	sw	t0, -36(sp)	! block 14
	li	t1, -1	! block 14
	lw	t0, -36(sp)	! block 14
	bne	t0, t1, beq_else.22489	
	li	t0, 2	! block 15
	subi	sp, sp, 40	! block 15
	sw	ra, 0(sp)	! block 15
	jal	ra, min_caml_create_array	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 40	! block 15
	jal	zero, beq_cont.22490	
beq_else.22489:
	li	t0, 2	! block 16
	subi	sp, sp, 40	! block 16
	sw	ra, 0(sp)	! block 16
	jal	ra, read_net_item.2659	! block 16
	lw	ra, 0(sp)	! block 16
	addi	sp, sp, 40	! block 16
	lw	t1, -36(sp)	! block 16
	sw	t1, 4(t0)	! block 16
beq_cont.22490:
	lw	t1, -28(sp)	! block 17
	sw	t1, 0(t0)	! block 17
	sw	t0, -32(sp)	! block 17
beq_cont.22488:
	lw	t0, -32(sp)	! block 18
	lw	t0, 0(t0)	! block 18
	li	t1, -1	! block 18
	bne	t0, t1, beq_else.22491	
	lw	t0, -24(sp)	! block 19
	addi	t0, t0, 1	! block 19
	lw	t1, -32(sp)	! block 19
	subi	sp, sp, 40	! block 19
	sw	ra, 0(sp)	! block 19
	jal	ra, min_caml_create_array	! block 19
	lw	ra, 0(sp)	! block 19
	addi	sp, sp, 40	! block 19
	jal	zero, beq_cont.22492	
beq_else.22491:
	lw	t0, -24(sp)	! block 20
	addi	t0, t0, 1	! block 20
	sw	t0, -40(sp)	! block 20
	read_int	t0	! block 20
	sw	t0, -44(sp)	! block 20
	li	t1, -1	! block 20
	lw	t0, -44(sp)	! block 20
	bne	t0, t1, beq_else.22493	
	li	t0, 1	! block 21
	subi	sp, sp, 48	! block 21
	sw	ra, 0(sp)	! block 21
	jal	ra, min_caml_create_array	! block 21
	lw	ra, 0(sp)	! block 21
	addi	sp, sp, 48	! block 21
	sw	t0, -48(sp)	! block 21
	jal	zero, beq_cont.22494	
beq_else.22493:
	li	t0, 1	! block 22
	subi	sp, sp, 56	! block 22
	sw	ra, 0(sp)	! block 22
	jal	ra, read_net_item.2659	! block 22
	lw	ra, 0(sp)	! block 22
	addi	sp, sp, 56	! block 22
	lw	t1, -44(sp)	! block 22
	sw	t1, 0(t0)	! block 22
	sw	t0, -48(sp)	! block 22
beq_cont.22494:
	li	t0, 0	! block 23
	lw	t1, -48(sp)	! block 23
	lw	t1, 0(t1)	! block 23
	li	t2, -1	! block 23
	bne	t1, t2, beq_else.22495	
	lw	t0, -40(sp)	! block 24
	addi	t0, t0, 1	! block 24
	lw	t1, -48(sp)	! block 24
	subi	sp, sp, 56	! block 24
	sw	ra, 0(sp)	! block 24
	jal	ra, min_caml_create_array	! block 24
	lw	ra, 0(sp)	! block 24
	addi	sp, sp, 56	! block 24
	jal	zero, beq_cont.22496	
beq_else.22495:
	lw	t1, -40(sp)	! block 25
	addi	t1, t1, 1	! block 25
	sw	t1, -52(sp)	! block 25
	subi	sp, sp, 56	! block 25
	sw	ra, 0(sp)	! block 25
	jal	ra, read_net_item.2659	! block 25
	lw	ra, 0(sp)	! block 25
	addi	sp, sp, 56	! block 25
	sw	t0, -56(sp)	! block 25
	lw	t0, -56(sp)	! block 25
	lw	t0, 0(t0)	! block 25
	li	t1, -1	! block 25
	bne	t0, t1, beq_else.22497	
	lw	t0, -52(sp)	! block 26
	addi	t0, t0, 1	! block 26
	lw	t1, -56(sp)	! block 26
	subi	sp, sp, 64	! block 26
	sw	ra, 0(sp)	! block 26
	jal	ra, min_caml_create_array	! block 26
	lw	ra, 0(sp)	! block 26
	addi	sp, sp, 64	! block 26
	jal	zero, beq_cont.22498	
beq_else.22497:
	lw	t0, -52(sp)	! block 27
	addi	t0, t0, 1	! block 27
	subi	sp, sp, 64	! block 27
	sw	ra, 0(sp)	! block 27
	jal	ra, read_or_network.2661	! block 27
	lw	ra, 0(sp)	! block 27
	addi	sp, sp, 64	! block 27
	lw	t1, -52(sp)	! block 27
	slli	t1, t1, 2	! block 27
	add	t2, t0, t1	! block 27
	lw	t1, -56(sp)	! block 27
	sw	t1, 0(t2)	! block 27
beq_cont.22498:
	lw	t1, -40(sp)	! block 28
	slli	t1, t1, 2	! block 28
	add	t2, t0, t1	! block 28
	lw	t1, -48(sp)	! block 28
	sw	t1, 0(t2)	! block 28
beq_cont.22496:
	lw	t1, -24(sp)	! block 29
	slli	t1, t1, 2	! block 29
	add	t2, t0, t1	! block 29
	lw	t1, -32(sp)	! block 29
	sw	t1, 0(t2)	! block 29
beq_cont.22492:
	lw	t1, -4(sp)	! block 30
	slli	t1, t1, 2	! block 30
	add	t2, t0, t1	! block 30
	lw	t1, -12(sp)	! block 30
	sw	t1, 0(t2)	! block 30
	ret
solver_rect.2676:
	mv	t3, t1	! block 1
	flw	f3, 0(t3)	! block 1
	fiszero	t1, f3	! block 1
	bne	t1, zero, beq_else.22499	
	lw	t2, 16(t0)	! block 2
	lw	t1, 24(t0)	! block 2
	flw	f3, 0(t3)	! block 2
	fisneg	t4, f3	! block 2
	xor	t1, t1, t4	! block 2
	flw	f3, 0(t2)	! block 2
	bne	t1, zero, beq_else.22501	
	fneg	f3, f3	! block 4
	jal	zero, beq_cont.22502	
beq_else.22501:
beq_cont.22502:
	fsub	f4, f3, f0	! block 6
	flw	f3, 0(t3)	! block 6
	finv	f3, f3	! block 6
	fmul	f5, f4, f3	! block 6
	flw	f3, 4(t3)	! block 6
	fmul	f3, f3, f5	! block 6
	fadd	f3, f3, f1	! block 6
	fabs	f4, f3	! block 6
	flw	f3, 4(t2)	! block 6
	fless	t1, f4, f3	! block 6
	bne	t1, zero, beq_else.22503	
	li	t1, 0	! block 7
	jal	zero, beq_cont.22504	
beq_else.22503:
	flw	f3, 8(t3)	! block 8
	fmul	f3, f3, f5	! block 8
	fadd	f3, f3, f2	! block 8
	fabs	f4, f3	! block 8
	flw	f3, 8(t2)	! block 8
	fless	t1, f4, f3	! block 8
	bne	t1, zero, beq_else.22505	
	li	t1, 0	! block 9
	jal	zero, beq_cont.22506	
beq_else.22505:
	la	t1, solver_dist.2470	
	fsw	f5, 0(t1)	! block 10
	li	t1, 1	! block 10
beq_cont.22506:
beq_cont.22504:
	jal	zero, beq_cont.22500	
beq_else.22499:
	li	t1, 0	! block 3
beq_cont.22500:
	bne	t1, zero, beq_else.22507	
	flw	f3, 4(t3)	! block 14
	fiszero	t1, f3	! block 14
	bne	t1, zero, beq_else.22508	
	lw	t2, 16(t0)	! block 16
	lw	t1, 24(t0)	! block 16
	flw	f3, 4(t3)	! block 16
	fisneg	t4, f3	! block 16
	xor	t1, t1, t4	! block 16
	flw	f3, 4(t2)	! block 16
	bne	t1, zero, beq_else.22510	
	fneg	f3, f3	! block 18
	jal	zero, beq_cont.22511	
beq_else.22510:
beq_cont.22511:
	fsub	f4, f3, f1	! block 20
	flw	f3, 4(t3)	! block 20
	finv	f3, f3	! block 20
	fmul	f5, f4, f3	! block 20
	flw	f3, 8(t3)	! block 20
	fmul	f3, f3, f5	! block 20
	fadd	f3, f3, f2	! block 20
	fabs	f4, f3	! block 20
	flw	f3, 8(t2)	! block 20
	fless	t1, f4, f3	! block 20
	bne	t1, zero, beq_else.22512	
	li	t1, 0	! block 21
	jal	zero, beq_cont.22513	
beq_else.22512:
	flw	f3, 0(t3)	! block 22
	fmul	f3, f3, f5	! block 22
	fadd	f3, f3, f0	! block 22
	fabs	f4, f3	! block 22
	flw	f3, 0(t2)	! block 22
	fless	t1, f4, f3	! block 22
	bne	t1, zero, beq_else.22514	
	li	t1, 0	! block 23
	jal	zero, beq_cont.22515	
beq_else.22514:
	la	t1, solver_dist.2470	
	fsw	f5, 0(t1)	! block 24
	li	t1, 1	! block 24
beq_cont.22515:
beq_cont.22513:
	jal	zero, beq_cont.22509	
beq_else.22508:
	li	t1, 0	! block 17
beq_cont.22509:
	bne	t1, zero, beq_else.22516	
	flw	f3, 8(t3)	! block 28
	fiszero	t1, f3	! block 28
	bne	t1, zero, beq_else.22517	
	lw	t1, 16(t0)	! block 30
	lw	t0, 24(t0)	! block 30
	flw	f3, 8(t3)	! block 30
	fisneg	t2, f3	! block 30
	xor	t0, t0, t2	! block 30
	flw	f3, 8(t1)	! block 30
	bne	t0, zero, beq_else.22519	
	fneg	f3, f3	! block 32
	jal	zero, beq_cont.22520	
beq_else.22519:
beq_cont.22520:
	fsub	f3, f3, f2	! block 34
	flw	f2, 8(t3)	! block 34
	finv	f2, f2	! block 34
	fmul	f3, f3, f2	! block 34
	flw	f2, 0(t3)	! block 34
	fmul	f2, f2, f3	! block 34
	fadd	f0, f2, f0	! block 34
	fabs	f2, f0	! block 34
	flw	f0, 0(t1)	! block 34
	fless	t0, f2, f0	! block 34
	bne	t0, zero, beq_else.22521	
	li	t0, 0	! block 35
	jal	zero, beq_cont.22522	
beq_else.22521:
	flw	f0, 4(t3)	! block 36
	fmul	f0, f0, f3	! block 36
	fadd	f0, f0, f1	! block 36
	fabs	f1, f0	! block 36
	flw	f0, 4(t1)	! block 36
	fless	t0, f1, f0	! block 36
	bne	t0, zero, beq_else.22523	
	li	t0, 0	! block 37
	jal	zero, beq_cont.22524	
beq_else.22523:
	la	t0, solver_dist.2470	
	fsw	f3, 0(t0)	! block 38
	li	t0, 1	! block 38
beq_cont.22524:
beq_cont.22522:
	jal	zero, beq_cont.22518	
beq_else.22517:
	li	t0, 0	! block 31
beq_cont.22518:
	bne	t0, zero, beq_else.22525	
	li	t0, 0	! block 42
	ret
beq_else.22525:
	li	t0, 3	! block 43
	ret
beq_else.22516:
	li	t0, 2	! block 29
	ret
beq_else.22507:
	li	t0, 1	! block 15
	ret
solver_second.2701:
	flw	f6, 0(t1)	! block 1
	flw	f7, 4(t1)	! block 1
	flw	f8, 8(t1)	! block 1
	fsqr	f4, f6	! block 1
	lw	t2, 16(t0)	! block 1
	flw	f3, 0(t2)	! block 1
	fmul	f5, f4, f3	! block 1
	fsqr	f4, f7	! block 1
	lw	t2, 16(t0)	! block 1
	flw	f3, 4(t2)	! block 1
	fmul	f3, f4, f3	! block 1
	fadd	f5, f5, f3	! block 1
	fsqr	f4, f8	! block 1
	lw	t2, 16(t0)	! block 1
	flw	f3, 8(t2)	! block 1
	fmul	f3, f4, f3	! block 1
	fadd	f5, f5, f3	! block 1
	lw	t2, 12(t0)	! block 1
	bne	t2, zero, beq_else.22526	
	jal	zero, beq_cont.22527	
beq_else.22526:
	fmul	f4, f7, f8	! block 3
	lw	t2, 36(t0)	! block 3
	flw	f3, 0(t2)	! block 3
	fmul	f3, f4, f3	! block 3
	fadd	f5, f3, f5	! block 3
	fmul	f4, f6, f8	! block 3
	lw	t2, 36(t0)	! block 3
	flw	f3, 4(t2)	! block 3
	fmul	f3, f4, f3	! block 3
	fadd	f5, f5, f3	! block 3
	fmul	f4, f6, f7	! block 3
	lw	t2, 36(t0)	! block 3
	flw	f3, 8(t2)	! block 3
	fmul	f3, f4, f3	! block 3
	fadd	f5, f5, f3	! block 3
beq_cont.22527:
	fiszero	t2, f5	! block 4
	bne	t2, zero, beq_else.22528	
	flw	f9, 0(t1)	! block 5
	flw	f8, 4(t1)	! block 5
	flw	f10, 8(t1)	! block 5
	fmul	f4, f9, f0	! block 5
	lw	t1, 16(t0)	! block 5
	flw	f3, 0(t1)	! block 5
	fmul	f6, f4, f3	! block 5
	fmul	f4, f8, f1	! block 5
	lw	t1, 16(t0)	! block 5
	flw	f3, 4(t1)	! block 5
	fmul	f3, f4, f3	! block 5
	fadd	f6, f6, f3	! block 5
	fmul	f4, f10, f2	! block 5
	lw	t1, 16(t0)	! block 5
	flw	f3, 8(t1)	! block 5
	fmul	f3, f4, f3	! block 5
	fadd	f4, f6, f3	! block 5
	lw	t1, 12(t0)	! block 5
	bne	t1, zero, beq_else.22529	
	jal	zero, beq_cont.22530	
beq_else.22529:
	fmul	f6, f10, f1	! block 8
	fmul	f3, f8, f2	! block 8
	fadd	f6, f6, f3	! block 8
	lw	t1, 36(t0)	! block 8
	flw	f3, 0(t1)	! block 8
	fmul	f7, f6, f3	! block 8
	fmul	f6, f9, f2	! block 8
	fmul	f3, f10, f0	! block 8
	fadd	f6, f6, f3	! block 8
	lw	t1, 36(t0)	! block 8
	flw	f3, 4(t1)	! block 8
	fmul	f3, f6, f3	! block 8
	fadd	f7, f7, f3	! block 8
	fmul	f6, f9, f1	! block 8
	fmul	f3, f8, f0	! block 8
	fadd	f6, f6, f3	! block 8
	lw	t1, 36(t0)	! block 8
	flw	f3, 8(t1)	! block 8
	fmul	f3, f6, f3	! block 8
	fadd	f3, f7, f3	! block 8
	fhalf	f3, f3	! block 8
	fadd	f4, f4, f3	! block 8
beq_cont.22530:
	fsqr	f6, f0	! block 9
	lw	t1, 16(t0)	! block 9
	flw	f3, 0(t1)	! block 9
	fmul	f7, f6, f3	! block 9
	fsqr	f6, f1	! block 9
	lw	t1, 16(t0)	! block 9
	flw	f3, 4(t1)	! block 9
	fmul	f3, f6, f3	! block 9
	fadd	f7, f7, f3	! block 9
	fsqr	f6, f2	! block 9
	lw	t1, 16(t0)	! block 9
	flw	f3, 8(t1)	! block 9
	fmul	f3, f6, f3	! block 9
	fadd	f3, f7, f3	! block 9
	lw	t1, 12(t0)	! block 9
	bne	t1, zero, beq_else.22531	
	jal	zero, beq_cont.22532	
beq_else.22531:
	fmul	f7, f1, f2	! block 11
	lw	t1, 36(t0)	! block 11
	flw	f6, 0(t1)	! block 11
	fmul	f6, f7, f6	! block 11
	fadd	f6, f6, f3	! block 11
	fmul	f3, f0, f2	! block 11
	lw	t1, 36(t0)	! block 11
	flw	f2, 4(t1)	! block 11
	fmul	f2, f3, f2	! block 11
	fadd	f2, f6, f2	! block 11
	fmul	f1, f0, f1	! block 11
	lw	t1, 36(t0)	! block 11
	flw	f0, 8(t1)	! block 11
	fmul	f0, f1, f0	! block 11
	fadd	f3, f2, f0	! block 11
beq_cont.22532:
	lw	t2, 4(t0)	! block 12
	li	t1, 3	! block 12
	bne	t2, t1, beq_else.22533	
	la	tmp, l.16402	
	flw	f0, 0(tmp)	! block 13
	fsub	f3, f3, f0	! block 13
	jal	zero, beq_cont.22534	
beq_else.22533:
beq_cont.22534:
	fsqr	f1, f4	! block 15
	fmul	f0, f5, f3	! block 15
	fsub	f0, f1, f0	! block 15
	fispos	t1, f0	! block 15
	bne	t1, zero, beq_else.22535	
	li	t0, 0	! block 16
	ret
beq_else.22535:
	fsqrt	f0, f0	! block 17
	lw	t0, 24(t0)	! block 17
	bne	t0, zero, beq_else.22536	
	fneg	f0, f0	! block 18
	jal	zero, beq_cont.22537	
beq_else.22536:
beq_cont.22537:
	fsub	f1, f0, f4	! block 20
	finv	f0, f5	! block 20
	fmul	f0, f1, f0	! block 20
	la	t0, solver_dist.2470	
	fsw	f0, 0(t0)	! block 20
	li	t0, 1	! block 20
	ret
beq_else.22528:
	li	t0, 0	! block 6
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
	bne	t3, zero, beq_else.22538	
	li	t3, 0	! block 2
	jal	zero, beq_cont.22539	
beq_else.22538:
	flw	f3, 8(t1)	! block 3
	fmul	f3, f3, f5	! block 3
	fadd	f3, f3, f2	! block 3
	fabs	f4, f3	! block 3
	lw	t3, 16(t0)	! block 3
	flw	f3, 8(t3)	! block 3
	fless	t3, f4, f3	! block 3
	bne	t3, zero, beq_else.22540	
	li	t3, 0	! block 4
	jal	zero, beq_cont.22541	
beq_else.22540:
	flw	f3, 4(t2)	! block 5
	fiszero	t3, f3	! block 5
	xori	t3, t3, 1	! block 5
beq_cont.22541:
beq_cont.22539:
	bne	t3, zero, beq_else.22542	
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
	bne	t3, zero, beq_else.22543	
	li	t3, 0	! block 10
	jal	zero, beq_cont.22544	
beq_else.22543:
	flw	f3, 8(t1)	! block 11
	fmul	f3, f3, f5	! block 11
	fadd	f3, f3, f2	! block 11
	fabs	f4, f3	! block 11
	lw	t3, 16(t0)	! block 11
	flw	f3, 8(t3)	! block 11
	fless	t3, f4, f3	! block 11
	bne	t3, zero, beq_else.22545	
	li	t3, 0	! block 12
	jal	zero, beq_cont.22546	
beq_else.22545:
	flw	f3, 12(t2)	! block 13
	fiszero	t3, f3	! block 13
	xori	t3, t3, 1	! block 13
beq_cont.22546:
beq_cont.22544:
	bne	t3, zero, beq_else.22547	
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
	bne	t3, zero, beq_else.22548	
	li	t0, 0	! block 18
	jal	zero, beq_cont.22549	
beq_else.22548:
	flw	f0, 4(t1)	! block 19
	fmul	f0, f0, f3	! block 19
	fadd	f0, f0, f1	! block 19
	fabs	f1, f0	! block 19
	lw	t0, 16(t0)	! block 19
	flw	f0, 4(t0)	! block 19
	fless	t0, f1, f0	! block 19
	bne	t0, zero, beq_else.22550	
	li	t0, 0	! block 20
	jal	zero, beq_cont.22551	
beq_else.22550:
	flw	f0, 20(t2)	! block 21
	fiszero	t0, f0	! block 21
	xori	t0, t0, 1	! block 21
beq_cont.22551:
beq_cont.22549:
	bne	t0, zero, beq_else.22552	
	li	t0, 0	! block 24
	ret
beq_else.22552:
	la	t0, solver_dist.2470	
	fsw	f3, 0(t0)	! block 25
	li	t0, 3	! block 25
	ret
beq_else.22547:
	la	t0, solver_dist.2470	
	fsw	f5, 0(t0)	! block 17
	li	t0, 2	! block 17
	ret
beq_else.22542:
	la	t0, solver_dist.2470	
	fsw	f5, 0(t0)	! block 9
	li	t0, 1	! block 9
	ret
solver_second_fast.2724:
	flw	f5, 0(t1)	! block 1
	fiszero	t2, f5	! block 1
	bne	t2, zero, beq_else.22553	
	flw	f3, 4(t1)	! block 2
	fmul	f4, f3, f0	! block 2
	flw	f3, 8(t1)	! block 2
	fmul	f3, f3, f1	! block 2
	fadd	f4, f4, f3	! block 2
	flw	f3, 12(t1)	! block 2
	fmul	f3, f3, f2	! block 2
	fadd	f4, f4, f3	! block 2
	fsqr	f6, f0	! block 2
	lw	t2, 16(t0)	! block 2
	flw	f3, 0(t2)	! block 2
	fmul	f7, f6, f3	! block 2
	fsqr	f6, f1	! block 2
	lw	t2, 16(t0)	! block 2
	flw	f3, 4(t2)	! block 2
	fmul	f3, f6, f3	! block 2
	fadd	f7, f7, f3	! block 2
	fsqr	f6, f2	! block 2
	lw	t2, 16(t0)	! block 2
	flw	f3, 8(t2)	! block 2
	fmul	f3, f6, f3	! block 2
	fadd	f3, f7, f3	! block 2
	lw	t2, 12(t0)	! block 2
	bne	t2, zero, beq_else.22554	
	jal	zero, beq_cont.22555	
beq_else.22554:
	fmul	f7, f1, f2	! block 5
	lw	t2, 36(t0)	! block 5
	flw	f6, 0(t2)	! block 5
	fmul	f6, f7, f6	! block 5
	fadd	f6, f6, f3	! block 5
	fmul	f3, f0, f2	! block 5
	lw	t2, 36(t0)	! block 5
	flw	f2, 4(t2)	! block 5
	fmul	f2, f3, f2	! block 5
	fadd	f2, f6, f2	! block 5
	fmul	f1, f0, f1	! block 5
	lw	t2, 36(t0)	! block 5
	flw	f0, 8(t2)	! block 5
	fmul	f0, f1, f0	! block 5
	fadd	f3, f2, f0	! block 5
beq_cont.22555:
	lw	t2, 4(t0)	! block 6
	li	t3, 3	! block 6
	bne	t2, t3, beq_else.22556	
	la	tmp, l.16402	
	flw	f0, 0(tmp)	! block 7
	fsub	f3, f3, f0	! block 7
	jal	zero, beq_cont.22557	
beq_else.22556:
beq_cont.22557:
	fsqr	f1, f4	! block 9
	fmul	f0, f5, f3	! block 9
	fsub	f0, f1, f0	! block 9
	fispos	t2, f0	! block 9
	bne	t2, zero, beq_else.22558	
	li	t0, 0	! block 10
	ret
beq_else.22558:
	lw	t0, 24(t0)	! block 11
	bne	t0, zero, beq_else.22559	
	fsqrt	f0, f0	! block 12
	fsub	f1, f4, f0	! block 12
	flw	f0, 16(t1)	! block 12
	fmul	f0, f1, f0	! block 12
	la	t0, solver_dist.2470	
	fsw	f0, 0(t0)	! block 12
	jal	zero, beq_cont.22560	
beq_else.22559:
	fsqrt	f0, f0	! block 13
	fadd	f1, f0, f4	! block 13
	flw	f0, 16(t1)	! block 13
	fmul	f0, f1, f0	! block 13
	la	t0, solver_dist.2470	
	fsw	f0, 0(t0)	! block 13
beq_cont.22560:
	li	t0, 1	! block 14
	ret
beq_else.22553:
	li	t0, 0	! block 3
	ret
solver_second_fast2.2741:
	mv	t3, t0	! block 1
	flw	f4, 0(t1)	! block 1
	fiszero	t0, f4	! block 1
	bne	t0, zero, beq_else.22561	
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
	bne	t0, zero, beq_else.22562	
	li	t0, 0	! block 4
	ret
beq_else.22562:
	lw	t0, 24(t3)	! block 5
	bne	t0, zero, beq_else.22563	
	fsqrt	f0, f0	! block 6
	fsub	f1, f2, f0	! block 6
	flw	f0, 16(t1)	! block 6
	fmul	f0, f1, f0	! block 6
	la	t0, solver_dist.2470	
	fsw	f0, 0(t0)	! block 6
	jal	zero, beq_cont.22564	
beq_else.22563:
	fsqrt	f0, f0	! block 7
	fadd	f1, f0, f2	! block 7
	flw	f0, 16(t1)	! block 7
	fmul	f0, f1, f0	! block 7
	la	t0, solver_dist.2470	
	fsw	f0, 0(t0)	! block 7
beq_cont.22564:
	li	t0, 1	! block 8
	ret
beq_else.22561:
	li	t0, 0	! block 3
	ret
setup_rect_table.2751:
	sw	t0, -4(sp)	! block 1
	sw	t1, -8(sp)	! block 1
	li	t0, 6	! block 1
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	lw	t1, -4(sp)	! block 1
	flw	f0, 0(t1)	! block 1
	fiszero	t1, f0	! block 1
	bne	t1, zero, beq_else.22565	
	lw	t1, -8(sp)	! block 2
	lw	t2, 24(t1)	! block 2
	lw	t1, -4(sp)	! block 2
	flw	f0, 0(t1)	! block 2
	fisneg	t1, f0	! block 2
	xor	t2, t2, t1	! block 2
	lw	t1, -8(sp)	! block 2
	lw	t1, 16(t1)	! block 2
	flw	f0, 0(t1)	! block 2
	bne	t2, zero, beq_else.22567	
	fneg	f0, f0	! block 4
	jal	zero, beq_cont.22568	
beq_else.22567:
beq_cont.22568:
	fsw	f0, 0(t0)	! block 6
	la	tmp, l.16402	
	flw	f0, 0(tmp)	! block 6
	lw	t1, -4(sp)	! block 6
	flw	f1, 0(t1)	! block 6
	finv	f1, f1	! block 6
	fmul	f0, f0, f1	! block 6
	fsw	f0, 4(t0)	! block 6
	jal	zero, beq_cont.22566	
beq_else.22565:
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 3
	fsw	f0, 4(t0)	! block 3
beq_cont.22566:
	lw	t1, -4(sp)	! block 7
	flw	f0, 4(t1)	! block 7
	fiszero	t1, f0	! block 7
	bne	t1, zero, beq_else.22569	
	lw	t1, -8(sp)	! block 8
	lw	t2, 24(t1)	! block 8
	lw	t1, -4(sp)	! block 8
	flw	f0, 4(t1)	! block 8
	fisneg	t1, f0	! block 8
	xor	t2, t2, t1	! block 8
	lw	t1, -8(sp)	! block 8
	lw	t1, 16(t1)	! block 8
	flw	f0, 4(t1)	! block 8
	bne	t2, zero, beq_else.22571	
	fneg	f0, f0	! block 10
	jal	zero, beq_cont.22572	
beq_else.22571:
beq_cont.22572:
	fsw	f0, 8(t0)	! block 12
	la	tmp, l.16402	
	flw	f0, 0(tmp)	! block 12
	lw	t1, -4(sp)	! block 12
	flw	f1, 4(t1)	! block 12
	finv	f1, f1	! block 12
	fmul	f0, f0, f1	! block 12
	fsw	f0, 12(t0)	! block 12
	jal	zero, beq_cont.22570	
beq_else.22569:
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 9
	fsw	f0, 12(t0)	! block 9
beq_cont.22570:
	lw	t1, -4(sp)	! block 13
	flw	f0, 8(t1)	! block 13
	fiszero	t1, f0	! block 13
	bne	t1, zero, beq_else.22573	
	lw	t1, -8(sp)	! block 14
	lw	t2, 24(t1)	! block 14
	lw	t1, -4(sp)	! block 14
	flw	f0, 8(t1)	! block 14
	fisneg	t1, f0	! block 14
	xor	t2, t2, t1	! block 14
	lw	t1, -8(sp)	! block 14
	lw	t1, 16(t1)	! block 14
	flw	f0, 8(t1)	! block 14
	bne	t2, zero, beq_else.22575	
	fneg	f0, f0	! block 16
	jal	zero, beq_cont.22576	
beq_else.22575:
beq_cont.22576:
	fsw	f0, 16(t0)	! block 18
	la	tmp, l.16402	
	flw	f0, 0(tmp)	! block 18
	lw	t1, -4(sp)	! block 18
	flw	f1, 8(t1)	! block 18
	finv	f1, f1	! block 18
	fmul	f0, f0, f1	! block 18
	fsw	f0, 20(t0)	! block 18
	jal	zero, beq_cont.22574	
beq_else.22573:
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 15
	fsw	f0, 20(t0)	! block 15
beq_cont.22574:
	ret
setup_surface_table.2754:
	sw	t0, -4(sp)	! block 1
	sw	t1, -8(sp)	! block 1
	li	t0, 4	! block 1
	la	tmp, l.16469	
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
	bne	t1, zero, beq_else.22577	
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 2
	fsw	f0, 0(t0)	! block 2
	jal	zero, beq_cont.22578	
beq_else.22577:
	la	tmp, l.16815	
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
beq_cont.22578:
	ret
setup_second_table.2757:
	sw	t0, -4(sp)	! block 1
	sw	t1, -8(sp)	! block 1
	li	t0, 5	! block 1
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	lw	t1, -4(sp)	! block 1
	flw	f3, 0(t1)	! block 1
	lw	t1, -4(sp)	! block 1
	flw	f4, 4(t1)	! block 1
	lw	t1, -4(sp)	! block 1
	flw	f5, 8(t1)	! block 1
	fsqr	f0, f3	! block 1
	lw	t1, -8(sp)	! block 1
	lw	t1, 16(t1)	! block 1
	flw	f1, 0(t1)	! block 1
	fmul	f0, f0, f1	! block 1
	fsqr	f1, f4	! block 1
	lw	t1, -8(sp)	! block 1
	lw	t1, 16(t1)	! block 1
	flw	f2, 4(t1)	! block 1
	fmul	f1, f1, f2	! block 1
	fadd	f0, f0, f1	! block 1
	fsqr	f1, f5	! block 1
	lw	t1, -8(sp)	! block 1
	lw	t1, 16(t1)	! block 1
	flw	f2, 8(t1)	! block 1
	fmul	f1, f1, f2	! block 1
	fadd	f0, f0, f1	! block 1
	lw	t1, -8(sp)	! block 1
	lw	t1, 12(t1)	! block 1
	bne	t1, zero, beq_else.22579	
	jal	zero, beq_cont.22580	
beq_else.22579:
	fmul	f1, f4, f5	! block 3
	lw	t1, -8(sp)	! block 3
	lw	t1, 36(t1)	! block 3
	flw	f2, 0(t1)	! block 3
	fmul	f1, f1, f2	! block 3
	fadd	f0, f1, f0	! block 3
	fmul	f1, f3, f5	! block 3
	lw	t1, -8(sp)	! block 3
	lw	t1, 36(t1)	! block 3
	flw	f2, 4(t1)	! block 3
	fmul	f1, f1, f2	! block 3
	fadd	f0, f0, f1	! block 3
	fmul	f1, f3, f4	! block 3
	lw	t1, -8(sp)	! block 3
	lw	t1, 36(t1)	! block 3
	flw	f2, 8(t1)	! block 3
	fmul	f1, f1, f2	! block 3
	fadd	f0, f0, f1	! block 3
beq_cont.22580:
	lw	t1, -4(sp)	! block 4
	flw	f1, 0(t1)	! block 4
	lw	t1, -8(sp)	! block 4
	lw	t1, 16(t1)	! block 4
	flw	f2, 0(t1)	! block 4
	fmul	f1, f1, f2	! block 4
	fneg	f4, f1	! block 4
	lw	t1, -4(sp)	! block 4
	flw	f1, 4(t1)	! block 4
	lw	t1, -8(sp)	! block 4
	lw	t1, 16(t1)	! block 4
	flw	f2, 4(t1)	! block 4
	fmul	f1, f1, f2	! block 4
	fneg	f5, f1	! block 4
	lw	t1, -4(sp)	! block 4
	flw	f1, 8(t1)	! block 4
	lw	t1, -8(sp)	! block 4
	lw	t1, 16(t1)	! block 4
	flw	f2, 8(t1)	! block 4
	fmul	f1, f1, f2	! block 4
	fneg	f6, f1	! block 4
	fsw	f0, 0(t0)	! block 4
	lw	t1, -8(sp)	! block 4
	lw	t1, 12(t1)	! block 4
	bne	t1, zero, beq_else.22581	
	fsw	f4, 4(t0)	! block 5
	fsw	f5, 8(t0)	! block 5
	fsw	f6, 12(t0)	! block 5
	jal	zero, beq_cont.22582	
beq_else.22581:
	lw	t1, -4(sp)	! block 6
	flw	f1, 8(t1)	! block 6
	lw	t1, -8(sp)	! block 6
	lw	t1, 36(t1)	! block 6
	flw	f2, 4(t1)	! block 6
	fmul	f1, f1, f2	! block 6
	lw	t1, -4(sp)	! block 6
	flw	f2, 4(t1)	! block 6
	lw	t1, -8(sp)	! block 6
	lw	t1, 36(t1)	! block 6
	flw	f3, 8(t1)	! block 6
	fmul	f2, f2, f3	! block 6
	fadd	f1, f1, f2	! block 6
	fhalf	f1, f1	! block 6
	fsub	f1, f4, f1	! block 6
	fsw	f1, 4(t0)	! block 6
	lw	t1, -4(sp)	! block 6
	flw	f1, 8(t1)	! block 6
	lw	t1, -8(sp)	! block 6
	lw	t1, 36(t1)	! block 6
	flw	f2, 0(t1)	! block 6
	fmul	f1, f1, f2	! block 6
	lw	t1, -4(sp)	! block 6
	flw	f2, 0(t1)	! block 6
	lw	t1, -8(sp)	! block 6
	lw	t1, 36(t1)	! block 6
	flw	f3, 8(t1)	! block 6
	fmul	f2, f2, f3	! block 6
	fadd	f1, f1, f2	! block 6
	fhalf	f1, f1	! block 6
	fsub	f1, f5, f1	! block 6
	fsw	f1, 8(t0)	! block 6
	lw	t1, -4(sp)	! block 6
	flw	f1, 4(t1)	! block 6
	lw	t1, -8(sp)	! block 6
	lw	t1, 36(t1)	! block 6
	flw	f2, 0(t1)	! block 6
	fmul	f1, f1, f2	! block 6
	lw	t1, -4(sp)	! block 6
	flw	f2, 0(t1)	! block 6
	lw	t1, -8(sp)	! block 6
	lw	t1, 36(t1)	! block 6
	flw	f3, 4(t1)	! block 6
	fmul	f2, f2, f3	! block 6
	fadd	f1, f1, f2	! block 6
	fhalf	f1, f1	! block 6
	fsub	f1, f6, f1	! block 6
	fsw	f1, 12(t0)	! block 6
beq_cont.22582:
	fiszero	t1, f0	! block 7
	bne	t1, zero, beq_else.22583	
	la	tmp, l.16402	
	flw	f1, 0(tmp)	! block 8
	finv	f0, f0	! block 8
	fmul	f0, f1, f0	! block 8
	fsw	f0, 16(t0)	! block 8
	jal	zero, beq_cont.22584	
beq_else.22583:
beq_cont.22584:
	ret
setup_startp_constants.2765:
	mv	t5, t1	! block 1
loop.17085:
	blt	t5, zero, bge_else.22585	
	la	t1, objects.2463	
	slli	t2, t5, 2	! block 3
	add	t1, t1, t2	! block 3
	lw	t2, 0(t1)	! block 3
	lw	t1, 40(t2)	! block 3
	lw	t3, 4(t2)	! block 3
	flw	f1, 0(t0)	! block 3
	lw	t4, 20(t2)	! block 3
	flw	f0, 0(t4)	! block 3
	fsub	f0, f1, f0	! block 3
	fsw	f0, 0(t1)	! block 3
	flw	f1, 4(t0)	! block 3
	lw	t4, 20(t2)	! block 3
	flw	f0, 4(t4)	! block 3
	fsub	f0, f1, f0	! block 3
	fsw	f0, 4(t1)	! block 3
	flw	f1, 8(t0)	! block 3
	lw	t4, 20(t2)	! block 3
	flw	f0, 8(t4)	! block 3
	fsub	f0, f1, f0	! block 3
	fsw	f0, 8(t1)	! block 3
	li	t4, 2	! block 3
	bne	t3, t4, beq_else.22586	
	lw	t2, 16(t2)	! block 5
	flw	f1, 0(t1)	! block 5
	flw	f3, 4(t1)	! block 5
	flw	f2, 8(t1)	! block 5
	flw	f0, 0(t2)	! block 5
	fmul	f1, f1, f0	! block 5
	flw	f0, 4(t2)	! block 5
	fmul	f0, f3, f0	! block 5
	fadd	f1, f1, f0	! block 5
	flw	f0, 8(t2)	! block 5
	fmul	f0, f2, f0	! block 5
	fadd	f0, f1, f0	! block 5
	fsw	f0, 12(t1)	! block 5
	jal	zero, beq_cont.22587	
beq_else.22586:
	blt	t4, t3, bge_else.22588	
	jal	zero, bge_cont.22589	
bge_else.22588:
	flw	f3, 0(t1)	! block 8
	flw	f4, 4(t1)	! block 8
	flw	f5, 8(t1)	! block 8
	fsqr	f1, f3	! block 8
	lw	t4, 16(t2)	! block 8
	flw	f0, 0(t4)	! block 8
	fmul	f2, f1, f0	! block 8
	fsqr	f1, f4	! block 8
	lw	t4, 16(t2)	! block 8
	flw	f0, 4(t4)	! block 8
	fmul	f0, f1, f0	! block 8
	fadd	f2, f2, f0	! block 8
	fsqr	f1, f5	! block 8
	lw	t4, 16(t2)	! block 8
	flw	f0, 8(t4)	! block 8
	fmul	f0, f1, f0	! block 8
	fadd	f0, f2, f0	! block 8
	lw	t4, 12(t2)	! block 8
	bne	t4, zero, beq_else.22590	
	jal	zero, beq_cont.22591	
beq_else.22590:
	fmul	f2, f4, f5	! block 10
	lw	t4, 36(t2)	! block 10
	flw	f1, 0(t4)	! block 10
	fmul	f1, f2, f1	! block 10
	fadd	f2, f1, f0	! block 10
	fmul	f1, f3, f5	! block 10
	lw	t4, 36(t2)	! block 10
	flw	f0, 4(t4)	! block 10
	fmul	f0, f1, f0	! block 10
	fadd	f2, f2, f0	! block 10
	fmul	f1, f3, f4	! block 10
	lw	t2, 36(t2)	! block 10
	flw	f0, 8(t2)	! block 10
	fmul	f0, f1, f0	! block 10
	fadd	f0, f2, f0	! block 10
beq_cont.22591:
	li	t2, 3	! block 11
	bne	t3, t2, beq_else.22592	
	la	tmp, l.16402	
	flw	f1, 0(tmp)	! block 12
	fsub	f0, f0, f1	! block 12
	jal	zero, beq_cont.22593	
beq_else.22592:
beq_cont.22593:
	fsw	f0, 12(t1)	! block 14
bge_cont.22589:
beq_cont.22587:
	subi	t1, t5, 1	! block 16
	mv	t5, t1	! block 16
	beq zero, zero, 	loop.17085
bge_else.22585:
	ret
is_outside.2785:
	mv	t3, t0	! block 1
	lw	t0, 20(t3)	! block 1
	flw	f3, 0(t0)	! block 1
	fsub	f3, f0, f3	! block 1
	lw	t0, 20(t3)	! block 1
	li	t2, 1	! block 1
	flw	f0, 4(t0)	! block 1
	fsub	f4, f1, f0	! block 1
	lw	t0, 20(t3)	! block 1
	li	t1, 2	! block 1
	flw	f0, 8(t0)	! block 1
	fsub	f5, f2, f0	! block 1
	lw	t0, 4(t3)	! block 1
	bne	t0, t2, beq_else.22594	
	fabs	f1, f3	! block 2
	lw	t0, 16(t3)	! block 2
	flw	f0, 0(t0)	! block 2
	fless	t0, f1, f0	! block 2
	bne	t0, zero, beq_else.22595	
	li	t0, 0	! block 4
	jal	zero, beq_cont.22596	
beq_else.22595:
	fabs	f1, f4	! block 5
	lw	t0, 16(t3)	! block 5
	flw	f0, 4(t0)	! block 5
	fless	t0, f1, f0	! block 5
	bne	t0, zero, beq_else.22597	
	li	t0, 0	! block 6
	jal	zero, beq_cont.22598	
beq_else.22597:
	fabs	f1, f5	! block 7
	lw	t0, 16(t3)	! block 7
	flw	f0, 8(t0)	! block 7
	fless	t0, f1, f0	! block 7
beq_cont.22598:
beq_cont.22596:
	bne	t0, zero, beq_else.22599	
	lw	t0, 24(t3)	! block 10
	xori	t0, t0, 1	! block 10
	ret
beq_else.22599:
	lw	t0, 24(t3)	! block 11
	ret
beq_else.22594:
	bne	t0, t1, beq_else.22600	
	lw	t0, 16(t3)	! block 12
	flw	f0, 0(t0)	! block 12
	fmul	f1, f0, f3	! block 12
	flw	f0, 4(t0)	! block 12
	fmul	f0, f0, f4	! block 12
	fadd	f1, f1, f0	! block 12
	flw	f0, 8(t0)	! block 12
	fmul	f0, f0, f5	! block 12
	fadd	f0, f1, f0	! block 12
	lw	t1, 24(t3)	! block 12
	fisneg	t0, f0	! block 12
	xor	t0, t1, t0	! block 12
	xori	t0, t0, 1	! block 12
	ret
beq_else.22600:
	fsqr	f1, f3	! block 13
	lw	t0, 16(t3)	! block 13
	flw	f0, 0(t0)	! block 13
	fmul	f2, f1, f0	! block 13
	fsqr	f1, f4	! block 13
	lw	t0, 16(t3)	! block 13
	flw	f0, 4(t0)	! block 13
	fmul	f0, f1, f0	! block 13
	fadd	f2, f2, f0	! block 13
	fsqr	f1, f5	! block 13
	lw	t0, 16(t3)	! block 13
	flw	f0, 8(t0)	! block 13
	fmul	f0, f1, f0	! block 13
	fadd	f0, f2, f0	! block 13
	lw	t0, 12(t3)	! block 13
	bne	t0, zero, beq_else.22601	
	jal	zero, beq_cont.22602	
beq_else.22601:
	fmul	f2, f4, f5	! block 15
	lw	t0, 36(t3)	! block 15
	flw	f1, 0(t0)	! block 15
	fmul	f1, f2, f1	! block 15
	fadd	f2, f1, f0	! block 15
	fmul	f1, f3, f5	! block 15
	lw	t0, 36(t3)	! block 15
	flw	f0, 4(t0)	! block 15
	fmul	f0, f1, f0	! block 15
	fadd	f2, f2, f0	! block 15
	fmul	f1, f3, f4	! block 15
	lw	t0, 36(t3)	! block 15
	flw	f0, 8(t0)	! block 15
	fmul	f0, f1, f0	! block 15
	fadd	f0, f2, f0	! block 15
beq_cont.22602:
	lw	t1, 4(t3)	! block 16
	li	t0, 3	! block 16
	bne	t1, t0, beq_else.22603	
	la	tmp, l.16402	
	flw	f1, 0(tmp)	! block 17
	fsub	f0, f0, f1	! block 17
	jal	zero, beq_cont.22604	
beq_else.22603:
beq_cont.22604:
	lw	t1, 24(t3)	! block 19
	fisneg	t0, f0	! block 19
	xor	t0, t1, t0	! block 19
	xori	t0, t0, 1	! block 19
	ret
shadow_check_and_group.2796:
	sw	t0, -4(sp)	! block 1
	sw	t1, -8(sp)	! block 1
loop.17131:
	lw	t0, -4(sp)	! block 2
	slli	t1, t0, 2	! block 2
	lw	t0, -8(sp)	! block 2
	add	t0, t0, t1	! block 2
	lw	t0, 0(t0)	! block 2
	sw	t0, -12(sp)	! block 2
	li	t0, -1	! block 2
	lw	t1, -12(sp)	! block 2
	bne	t1, t0, beq_else.22605	
	li	t0, 0	! block 3
	ret
beq_else.22605:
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
	bne	t1, t4, beq_else.22606	
	la	t1, light_dirvec.2489	
	lw	t1, 0(t1)	! block 5
	subi	sp, sp, 16	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, solver_rect_fast.2711	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 16	! block 5
	jal	zero, beq_cont.22607	
beq_else.22606:
	bne	t1, t3, beq_else.22608	
	flw	f3, 0(t2)	! block 7
	fisneg	t0, f3	! block 7
	bne	t0, zero, beq_else.22610	
	li	t0, 0	! block 9
	jal	zero, beq_cont.22611	
beq_else.22610:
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
beq_cont.22611:
	jal	zero, beq_cont.22609	
beq_else.22608:
	mv	t1, t2	! block 8
	subi	sp, sp, 16	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, solver_second_fast.2724	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 16	! block 8
beq_cont.22609:
beq_cont.22607:
	la	t1, solver_dist.2470	
	flw	f1, 0(t1)	! block 13
	bne	t0, zero, beq_else.22612	
	li	t0, 0	! block 14
	jal	zero, beq_cont.22613	
beq_else.22612:
	la	tmp, l.17166	
	flw	f0, 0(tmp)	! block 15
	fless	t0, f1, f0	! block 15
beq_cont.22613:
	bne	t0, zero, beq_else.22614	
	la	t1, objects.2463	
	lw	t0, -12(sp)	! block 17
	slli	t0, t0, 2	! block 17
	add	t0, t1, t0	! block 17
	lw	t0, 0(t0)	! block 17
	lw	t0, 24(t0)	! block 17
	bne	t0, zero, beq_else.22615	
	li	t0, 0	! block 19
	ret
beq_else.22615:
	lw	t0, -4(sp)	! block 20
	addi	t0, t0, 1	! block 20
	lw	t1, -8(sp)	! block 20
	sw	t0, -4(sp)	! block 20
	sw	t1, -8(sp)	! block 20
	beq zero, zero, 	loop.17131
beq_else.22614:
	la	tmp, l.17167	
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
loop.17180:
	lw	t0, -16(sp)	! block 21
	slli	t1, t0, 2	! block 21
	lw	t0, -20(sp)	! block 21
	add	t0, t0, t1	! block 21
	lw	t1, 0(t0)	! block 21
	li	t0, -1	! block 21
	bne	t1, t0, beq_else.22616	
	li	t0, 1	! block 22
	jal	zero, beq_cont.22617	
beq_else.22616:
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
	bne	t0, zero, beq_else.22618	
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
	beq zero, zero, 	loop.17180
	jal	zero, beq_cont.22619	
beq_else.22618:
	li	t0, 0	! block 25
beq_cont.22619:
beq_cont.22617:
	bne	t0, zero, beq_else.22620	
	lw	t0, -4(sp)	! block 29
	addi	t0, t0, 1	! block 29
	lw	t1, -8(sp)	! block 29
	sw	t0, -4(sp)	! block 29
	sw	t1, -8(sp)	! block 29
	beq zero, zero, 	loop.17131
beq_else.22620:
	li	t0, 1	! block 30
	ret
shadow_check_one_or_matrix.2802:
	sw	t0, -4(sp)	! block 1
	sw	t1, -8(sp)	! block 1
loop.17199:
	lw	t0, -4(sp)	! block 2
	slli	t1, t0, 2	! block 2
	lw	t0, -8(sp)	! block 2
	add	t0, t0, t1	! block 2
	lw	t0, 0(t0)	! block 2
	sw	t0, -12(sp)	! block 2
	lw	t0, -12(sp)	! block 2
	lw	t2, 0(t0)	! block 2
	li	t0, -1	! block 2
	bne	t2, t0, beq_else.22621	
	li	t0, 0	! block 3
	ret
beq_else.22621:
	li	t0, 99	! block 4
	bne	t2, t0, beq_else.22622	
	li	t0, 1	! block 5
	jal	zero, beq_cont.22623	
beq_else.22622:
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
	bne	t1, t4, beq_else.22624	
	la	t1, light_dirvec.2489	
	lw	t1, 0(t1)	! block 7
	subi	sp, sp, 16	! block 7
	sw	ra, 0(sp)	! block 7
	jal	ra, solver_rect_fast.2711	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 16	! block 7
	jal	zero, beq_cont.22625	
beq_else.22624:
	bne	t1, t3, beq_else.22626	
	flw	f3, 0(t2)	! block 9
	fisneg	t0, f3	! block 9
	bne	t0, zero, beq_else.22628	
	li	t0, 0	! block 11
	jal	zero, beq_cont.22629	
beq_else.22628:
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
beq_cont.22629:
	jal	zero, beq_cont.22627	
beq_else.22626:
	mv	t1, t2	! block 10
	subi	sp, sp, 16	! block 10
	sw	ra, 0(sp)	! block 10
	jal	ra, solver_second_fast.2724	! block 10
	lw	ra, 0(sp)	! block 10
	addi	sp, sp, 16	! block 10
beq_cont.22627:
beq_cont.22625:
	bne	t0, zero, beq_else.22630	
	li	t0, 0	! block 16
	jal	zero, beq_cont.22631	
beq_else.22630:
	la	t0, solver_dist.2470	
	flw	f0, 0(t0)	! block 17
	la	tmp, l.17235	
	flw	f1, 0(tmp)	! block 17
	fless	t0, f0, f1	! block 17
	li	t1, 0	! block 17
	sw	t1, -16(sp)	! block 17
	bne	t0, zero, beq_else.22632	
	li	t0, 0	! block 18
	jal	zero, beq_cont.22633	
beq_else.22632:
	li	t0, 1	! block 19
	sw	t0, -20(sp)	! block 19
	lw	t0, -12(sp)	! block 19
	sw	t0, -24(sp)	! block 19
loop.17236:
	lw	t0, -20(sp)	! block 20
	slli	t1, t0, 2	! block 20
	lw	t0, -24(sp)	! block 20
	add	t0, t0, t1	! block 20
	lw	t1, 0(t0)	! block 20
	li	t0, -1	! block 20
	bne	t1, t0, beq_else.22634	
	li	t0, 0	! block 21
	jal	zero, beq_cont.22635	
beq_else.22634:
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
	bne	t0, zero, beq_else.22636	
	lw	t0, -20(sp)	! block 23
	addi	t0, t0, 1	! block 23
	lw	t1, -24(sp)	! block 23
	sw	t0, -20(sp)	! block 23
	sw	t1, -24(sp)	! block 23
	beq zero, zero, 	loop.17236
	jal	zero, beq_cont.22637	
beq_else.22636:
	li	t0, 1	! block 24
beq_cont.22637:
beq_cont.22635:
	bne	t0, zero, beq_else.22638	
	li	t0, 0	! block 28
	jal	zero, beq_cont.22639	
beq_else.22638:
	li	t0, 1	! block 29
beq_cont.22639:
beq_cont.22633:
beq_cont.22631:
beq_cont.22623:
	li	t1, 0	! block 33
	sw	t1, -28(sp)	! block 33
	bne	t0, zero, beq_else.22640	
	lw	t0, -4(sp)	! block 34
	addi	t0, t0, 1	! block 34
	lw	t1, -8(sp)	! block 34
	sw	t0, -4(sp)	! block 34
	sw	t1, -8(sp)	! block 34
	beq zero, zero, 	loop.17199
beq_else.22640:
	li	t0, 1	! block 35
	sw	t0, -32(sp)	! block 35
	lw	t0, -12(sp)	! block 35
	sw	t0, -36(sp)	! block 35
loop.17244:
	lw	t0, -32(sp)	! block 36
	slli	t1, t0, 2	! block 36
	lw	t0, -36(sp)	! block 36
	add	t0, t0, t1	! block 36
	lw	t1, 0(t0)	! block 36
	li	t0, -1	! block 36
	bne	t1, t0, beq_else.22641	
	li	t0, 0	! block 37
	jal	zero, beq_cont.22642	
beq_else.22641:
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
	bne	t0, zero, beq_else.22643	
	lw	t0, -32(sp)	! block 39
	addi	t0, t0, 1	! block 39
	lw	t1, -36(sp)	! block 39
	sw	t0, -32(sp)	! block 39
	sw	t1, -36(sp)	! block 39
	beq zero, zero, 	loop.17244
	jal	zero, beq_cont.22644	
beq_else.22643:
	li	t0, 1	! block 40
beq_cont.22644:
beq_cont.22642:
	bne	t0, zero, beq_else.22645	
	lw	t0, -4(sp)	! block 44
	addi	t0, t0, 1	! block 44
	lw	t1, -8(sp)	! block 44
	sw	t0, -4(sp)	! block 44
	sw	t1, -8(sp)	! block 44
	beq zero, zero, 	loop.17199
beq_else.22645:
	li	t0, 1	! block 45
	ret
solve_each_element.2805:
	sw	t0, -4(sp)	! block 1
	sw	t1, -8(sp)	! block 1
	sw	t2, -12(sp)	! block 1
loop.17256:
	lw	t0, -4(sp)	! block 2
	slli	t1, t0, 2	! block 2
	lw	t0, -8(sp)	! block 2
	add	t0, t0, t1	! block 2
	lw	t0, 0(t0)	! block 2
	sw	t0, -16(sp)	! block 2
	li	t0, -1	! block 2
	lw	t1, -16(sp)	! block 2
	bne	t1, t0, beq_else.22646	
	ret
beq_else.22646:
	la	t1, objects.2463	
	lw	t0, -16(sp)	! block 4
	slli	t0, t0, 2	! block 4
	add	t0, t1, t0	! block 4
	lw	t0, 0(t0)	! block 4
	la	t1, startp.2482	
	flw	f0, 0(t1)	! block 4
	lw	t1, 20(t0)	! block 4
	flw	f1, 0(t1)	! block 4
	fsub	f0, f0, f1	! block 4
	li	t3, 1	! block 4
	la	t1, startp.2482	
	flw	f1, 4(t1)	! block 4
	lw	t1, 20(t0)	! block 4
	flw	f2, 4(t1)	! block 4
	fsub	f1, f1, f2	! block 4
	li	t2, 2	! block 4
	la	t1, startp.2482	
	flw	f2, 8(t1)	! block 4
	lw	t1, 20(t0)	! block 4
	flw	f3, 8(t1)	! block 4
	fsub	f2, f2, f3	! block 4
	lw	t1, 4(t0)	! block 4
	bne	t1, t3, beq_else.22647	
	lw	t1, -12(sp)	! block 5
	subi	sp, sp, 24	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, solver_rect.2676	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 24	! block 5
	sw	t0, -20(sp)	! block 5
	jal	zero, beq_cont.22648	
beq_else.22647:
	bne	t1, t2, beq_else.22649	
	lw	t1, 16(t0)	! block 7
	lw	t0, -12(sp)	! block 7
	flw	f3, 0(t0)	! block 7
	flw	f4, 0(t1)	! block 7
	fmul	f3, f3, f4	! block 7
	lw	t0, -12(sp)	! block 7
	flw	f4, 4(t0)	! block 7
	flw	f5, 4(t1)	! block 7
	fmul	f4, f4, f5	! block 7
	fadd	f3, f3, f4	! block 7
	lw	t0, -12(sp)	! block 7
	flw	f4, 8(t0)	! block 7
	flw	f5, 8(t1)	! block 7
	fmul	f4, f4, f5	! block 7
	fadd	f4, f3, f4	! block 7
	fispos	t0, f4	! block 7
	bne	t0, zero, beq_else.22651	
	li	t0, 0	! block 9
	sw	t0, -20(sp)	! block 9
	jal	zero, beq_cont.22652	
beq_else.22651:
	flw	f3, 0(t1)	! block 10
	fmul	f0, f3, f0	! block 10
	flw	f3, 4(t1)	! block 10
	fmul	f1, f3, f1	! block 10
	fadd	f0, f0, f1	! block 10
	flw	f1, 8(t1)	! block 10
	fmul	f1, f1, f2	! block 10
	fadd	f0, f0, f1	! block 10
	fneg	f0, f0	! block 10
	finv	f1, f4	! block 10
	fmul	f0, f0, f1	! block 10
	la	t0, solver_dist.2470	
	fsw	f0, 0(t0)	! block 10
	li	t0, 1	! block 10
	sw	t0, -20(sp)	! block 10
beq_cont.22652:
	jal	zero, beq_cont.22650	
beq_else.22649:
	lw	t1, -12(sp)	! block 8
	subi	sp, sp, 24	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, solver_second.2701	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 24	! block 8
	sw	t0, -20(sp)	! block 8
beq_cont.22650:
beq_cont.22648:
	lw	t0, -20(sp)	! block 13
	bne	t0, zero, beq_else.22653	
	la	t1, objects.2463	
	lw	t0, -16(sp)	! block 14
	slli	t0, t0, 2	! block 14
	add	t0, t1, t0	! block 14
	lw	t0, 0(t0)	! block 14
	lw	t0, 24(t0)	! block 14
	bne	t0, zero, beq_else.22654	
	ret
beq_else.22654:
	lw	t0, -4(sp)	! block 17
	addi	t0, t0, 1	! block 17
	lw	t1, -8(sp)	! block 17
	lw	t2, -12(sp)	! block 17
	sw	t0, -4(sp)	! block 17
	sw	t1, -8(sp)	! block 17
	sw	t2, -12(sp)	! block 17
	beq zero, zero, 	loop.17256
beq_else.22653:
	la	t0, solver_dist.2470	
	flw	f1, 0(t0)	! block 15
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 15
	fless	t0, f0, f1	! block 15
	bne	t0, zero, beq_else.22655	
	jal	zero, beq_cont.22656	
beq_else.22655:
	la	t0, tmin.2472	
	flw	f0, 0(t0)	! block 19
	fless	t0, f1, f0	! block 19
	bne	t0, zero, beq_else.22657	
	jal	zero, beq_cont.22658	
beq_else.22657:
	la	tmp, l.17167	
	flw	f0, 0(tmp)	! block 21
	fadd	f0, f0, f1	! block 21
	fsw	f0, -24(sp)	! block 21
	lw	t0, -12(sp)	! block 21
	flw	f0, 0(t0)	! block 21
	flw	f1, -24(sp)	! block 21
	fmul	f0, f0, f1	! block 21
	la	t0, startp.2482	
	flw	f1, 0(t0)	! block 21
	fadd	f0, f0, f1	! block 21
	fsw	f0, -28(sp)	! block 21
	lw	t0, -12(sp)	! block 21
	flw	f0, 4(t0)	! block 21
	flw	f1, -24(sp)	! block 21
	fmul	f0, f0, f1	! block 21
	la	t0, startp.2482	
	flw	f1, 4(t0)	! block 21
	fadd	f0, f0, f1	! block 21
	fsw	f0, -32(sp)	! block 21
	lw	t0, -12(sp)	! block 21
	flw	f0, 8(t0)	! block 21
	flw	f1, -24(sp)	! block 21
	fmul	f0, f0, f1	! block 21
	la	t0, startp.2482	
	flw	f1, 8(t0)	! block 21
	fadd	f0, f0, f1	! block 21
	fsw	f0, -36(sp)	! block 21
	li	t0, 0	! block 21
	sw	t0, -40(sp)	! block 21
	lw	t0, -8(sp)	! block 21
	sw	t0, -44(sp)	! block 21
	flw	f0, -28(sp)	! block 21
	fsw	f0, -48(sp)	! block 21
	flw	f0, -32(sp)	! block 21
	fsw	f0, -52(sp)	! block 21
	flw	f0, -36(sp)	! block 21
	fsw	f0, -56(sp)	! block 21
loop.17304:
	lw	t0, -40(sp)	! block 22
	slli	t1, t0, 2	! block 22
	lw	t0, -44(sp)	! block 22
	add	t0, t0, t1	! block 22
	lw	t1, 0(t0)	! block 22
	li	t0, -1	! block 22
	bne	t1, t0, beq_else.22659	
	li	t0, 1	! block 23
	jal	zero, beq_cont.22660	
beq_else.22659:
	la	t0, objects.2463	
	slli	t1, t1, 2	! block 24
	add	t0, t0, t1	! block 24
	lw	t0, 0(t0)	! block 24
	flw	f0, -48(sp)	! block 24
	flw	f1, -52(sp)	! block 24
	flw	f2, -56(sp)	! block 24
	subi	sp, sp, 64	! block 24
	sw	ra, 0(sp)	! block 24
	jal	ra, is_outside.2785	! block 24
	lw	ra, 0(sp)	! block 24
	addi	sp, sp, 64	! block 24
	bne	t0, zero, beq_else.22661	
	lw	t0, -40(sp)	! block 25
	addi	t0, t0, 1	! block 25
	lw	t1, -44(sp)	! block 25
	flw	f0, -48(sp)	! block 25
	flw	f1, -52(sp)	! block 25
	flw	f2, -56(sp)	! block 25
	sw	t0, -40(sp)	! block 25
	sw	t1, -44(sp)	! block 25
	fsw	f0, -48(sp)	! block 25
	fsw	f1, -52(sp)	! block 25
	fsw	f2, -56(sp)	! block 25
	beq zero, zero, 	loop.17304
	jal	zero, beq_cont.22662	
beq_else.22661:
	li	t0, 0	! block 26
beq_cont.22662:
beq_cont.22660:
	bne	t0, zero, beq_else.22663	
	jal	zero, beq_cont.22664	
beq_else.22663:
	la	t0, tmin.2472	
	flw	f0, -24(sp)	! block 31
	fsw	f0, 0(t0)	! block 31
	la	t0, intersection_point.2473	
	flw	f0, -28(sp)	! block 31
	fsw	f0, 0(t0)	! block 31
	la	t0, intersection_point.2473	
	flw	f0, -32(sp)	! block 31
	fsw	f0, 4(t0)	! block 31
	la	t0, intersection_point.2473	
	flw	f0, -36(sp)	! block 31
	fsw	f0, 8(t0)	! block 31
	la	t1, intersected_object_id.2474	
	lw	t0, -16(sp)	! block 31
	sw	t0, 0(t1)	! block 31
	la	t1, intsec_rectside.2471	
	lw	t0, -20(sp)	! block 31
	sw	t0, 0(t1)	! block 31
beq_cont.22664:
beq_cont.22658:
beq_cont.22656:
	lw	t0, -4(sp)	! block 34
	addi	t0, t0, 1	! block 34
	lw	t1, -8(sp)	! block 34
	lw	t2, -12(sp)	! block 34
	sw	t0, -4(sp)	! block 34
	sw	t1, -8(sp)	! block 34
	sw	t2, -12(sp)	! block 34
	beq zero, zero, 	loop.17256
trace_or_matrix.2813:
	sw	t0, -4(sp)	! block 1
	sw	t1, -8(sp)	! block 1
	sw	t2, -12(sp)	! block 1
loop.17337:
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
	bne	t1, t0, beq_else.22665	
	ret
beq_else.22665:
	li	t0, 99	! block 4
	bne	t1, t0, beq_else.22666	
	li	t0, 1	! block 5
	sw	t0, -28(sp)	! block 5
	lw	t0, -16(sp)	! block 5
	sw	t0, -32(sp)	! block 5
	lw	t0, -12(sp)	! block 5
	sw	t0, -36(sp)	! block 5
loop.17387:
	lw	t0, -28(sp)	! block 7
	slli	t1, t0, 2	! block 7
	lw	t0, -32(sp)	! block 7
	add	t0, t0, t1	! block 7
	lw	t1, 0(t0)	! block 7
	lw	t0, -24(sp)	! block 7
	bne	t1, t0, beq_else.22668	
	jal	zero, beq_cont.22669	
beq_else.22668:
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
	beq zero, zero, 	loop.17387
beq_cont.22669:
	jal	zero, beq_cont.22667	
beq_else.22666:
	la	t0, objects.2463	
	slli	t1, t1, 2	! block 6
	add	t0, t0, t1	! block 6
	lw	t0, 0(t0)	! block 6
	la	t1, startp.2482	
	flw	f0, 0(t1)	! block 6
	lw	t1, 20(t0)	! block 6
	flw	f1, 0(t1)	! block 6
	fsub	f0, f0, f1	! block 6
	li	t3, 1	! block 6
	la	t1, startp.2482	
	flw	f1, 4(t1)	! block 6
	lw	t1, 20(t0)	! block 6
	flw	f2, 4(t1)	! block 6
	fsub	f1, f1, f2	! block 6
	li	t2, 2	! block 6
	la	t1, startp.2482	
	flw	f2, 8(t1)	! block 6
	lw	t1, 20(t0)	! block 6
	flw	f3, 8(t1)	! block 6
	fsub	f2, f2, f3	! block 6
	lw	t1, 4(t0)	! block 6
	bne	t1, t3, beq_else.22670	
	lw	t1, -12(sp)	! block 12
	subi	sp, sp, 40	! block 12
	sw	ra, 0(sp)	! block 12
	jal	ra, solver_rect.2676	! block 12
	lw	ra, 0(sp)	! block 12
	addi	sp, sp, 40	! block 12
	jal	zero, beq_cont.22671	
beq_else.22670:
	bne	t1, t2, beq_else.22672	
	lw	t1, 16(t0)	! block 14
	lw	t0, -12(sp)	! block 14
	flw	f3, 0(t0)	! block 14
	flw	f4, 0(t1)	! block 14
	fmul	f3, f3, f4	! block 14
	lw	t0, -12(sp)	! block 14
	flw	f4, 4(t0)	! block 14
	flw	f5, 4(t1)	! block 14
	fmul	f4, f4, f5	! block 14
	fadd	f3, f3, f4	! block 14
	lw	t0, -12(sp)	! block 14
	flw	f4, 8(t0)	! block 14
	flw	f5, 8(t1)	! block 14
	fmul	f4, f4, f5	! block 14
	fadd	f4, f3, f4	! block 14
	fispos	t0, f4	! block 14
	bne	t0, zero, beq_else.22674	
	li	t0, 0	! block 16
	jal	zero, beq_cont.22675	
beq_else.22674:
	flw	f3, 0(t1)	! block 17
	fmul	f0, f3, f0	! block 17
	flw	f3, 4(t1)	! block 17
	fmul	f1, f3, f1	! block 17
	fadd	f0, f0, f1	! block 17
	flw	f1, 8(t1)	! block 17
	fmul	f1, f1, f2	! block 17
	fadd	f0, f0, f1	! block 17
	fneg	f0, f0	! block 17
	finv	f1, f4	! block 17
	fmul	f0, f0, f1	! block 17
	la	t0, solver_dist.2470	
	fsw	f0, 0(t0)	! block 17
	li	t0, 1	! block 17
beq_cont.22675:
	jal	zero, beq_cont.22673	
beq_else.22672:
	lw	t1, -12(sp)	! block 15
	subi	sp, sp, 40	! block 15
	sw	ra, 0(sp)	! block 15
	jal	ra, solver_second.2701	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 40	! block 15
beq_cont.22673:
beq_cont.22671:
	bne	t0, zero, beq_else.22676	
	jal	zero, beq_cont.22677	
beq_else.22676:
	la	t0, solver_dist.2470	
	flw	f1, 0(t0)	! block 22
	la	t0, tmin.2472	
	flw	f0, 0(t0)	! block 22
	fless	t0, f1, f0	! block 22
	li	t1, 0	! block 22
	sw	t1, -40(sp)	! block 22
	bne	t0, zero, beq_else.22678	
	jal	zero, beq_cont.22679	
beq_else.22678:
	li	t0, 1	! block 24
	sw	t0, -44(sp)	! block 24
	lw	t0, -16(sp)	! block 24
	sw	t0, -48(sp)	! block 24
	lw	t0, -12(sp)	! block 24
	sw	t0, -52(sp)	! block 24
loop.17377:
	lw	t0, -44(sp)	! block 25
	slli	t1, t0, 2	! block 25
	lw	t0, -48(sp)	! block 25
	add	t0, t0, t1	! block 25
	lw	t1, 0(t0)	! block 25
	li	t0, -1	! block 25
	bne	t1, t0, beq_else.22680	
	jal	zero, beq_cont.22681	
beq_else.22680:
	la	t0, and_net.2468	
	slli	t1, t1, 2	! block 27
	add	t0, t0, t1	! block 27
	lw	t1, 0(t0)	! block 27
	lw	t0, -40(sp)	! block 27
	lw	t2, -52(sp)	! block 27
	subi	sp, sp, 56	! block 27
	sw	ra, 0(sp)	! block 27
	jal	ra, solve_each_element.2805	! block 27
	lw	ra, 0(sp)	! block 27
	addi	sp, sp, 56	! block 27
	lw	t0, -44(sp)	! block 27
	addi	t0, t0, 1	! block 27
	lw	t1, -48(sp)	! block 27
	lw	t2, -52(sp)	! block 27
	sw	t0, -44(sp)	! block 27
	sw	t1, -48(sp)	! block 27
	sw	t2, -52(sp)	! block 27
	beq zero, zero, 	loop.17377
beq_cont.22681:
beq_cont.22679:
beq_cont.22677:
beq_cont.22667:
	lw	t0, -4(sp)	! block 32
	addi	t0, t0, 1	! block 32
	lw	t1, -8(sp)	! block 32
	lw	t2, -12(sp)	! block 32
	sw	t0, -4(sp)	! block 32
	sw	t1, -8(sp)	! block 32
	sw	t2, -12(sp)	! block 32
	beq zero, zero, 	loop.17337
solve_each_element_fast.2819:
	sw	t0, -4(sp)	! block 1
	sw	t1, -8(sp)	! block 1
	sw	t2, -12(sp)	! block 1
loop.17400:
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
	bne	t1, t0, beq_else.22682	
	ret
beq_else.22682:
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
	bne	t1, t5, beq_else.22683	
	lw	t1, -12(sp)	! block 5
	lw	t1, 0(t1)	! block 5
	mv	t2, t3	! block 5
	subi	sp, sp, 24	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, solver_rect_fast.2711	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 24	! block 5
	sw	t0, -24(sp)	! block 5
	jal	zero, beq_cont.22684	
beq_else.22683:
	bne	t1, t4, beq_else.22685	
	flw	f0, 0(t3)	! block 7
	fisneg	t0, f0	! block 7
	bne	t0, zero, beq_else.22687	
	li	t0, 0	! block 9
	sw	t0, -24(sp)	! block 9
	jal	zero, beq_cont.22688	
beq_else.22687:
	flw	f0, 0(t3)	! block 10
	flw	f1, 12(t2)	! block 10
	fmul	f0, f0, f1	! block 10
	la	t0, solver_dist.2470	
	fsw	f0, 0(t0)	! block 10
	li	t0, 1	! block 10
	sw	t0, -24(sp)	! block 10
beq_cont.22688:
	jal	zero, beq_cont.22686	
beq_else.22685:
	mv	t1, t3	! block 8
	subi	sp, sp, 32	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, solver_second_fast2.2741	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 32	! block 8
	sw	t0, -24(sp)	! block 8
beq_cont.22686:
beq_cont.22684:
	lw	t0, -24(sp)	! block 13
	bne	t0, zero, beq_else.22689	
	la	t1, objects.2463	
	lw	t0, -20(sp)	! block 14
	slli	t0, t0, 2	! block 14
	add	t0, t1, t0	! block 14
	lw	t0, 0(t0)	! block 14
	lw	t0, 24(t0)	! block 14
	bne	t0, zero, beq_else.22690	
	ret
beq_else.22690:
	lw	t0, -4(sp)	! block 17
	addi	t0, t0, 1	! block 17
	lw	t1, -8(sp)	! block 17
	lw	t2, -12(sp)	! block 17
	sw	t0, -4(sp)	! block 17
	sw	t1, -8(sp)	! block 17
	sw	t2, -12(sp)	! block 17
	beq zero, zero, 	loop.17400
beq_else.22689:
	la	t0, solver_dist.2470	
	flw	f1, 0(t0)	! block 15
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 15
	fless	t0, f0, f1	! block 15
	bne	t0, zero, beq_else.22691	
	jal	zero, beq_cont.22692	
beq_else.22691:
	la	t0, tmin.2472	
	flw	f0, 0(t0)	! block 19
	fless	t0, f1, f0	! block 19
	bne	t0, zero, beq_else.22693	
	jal	zero, beq_cont.22694	
beq_else.22693:
	la	tmp, l.17167	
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
loop.17438:
	lw	t0, -44(sp)	! block 22
	slli	t1, t0, 2	! block 22
	lw	t0, -48(sp)	! block 22
	add	t0, t0, t1	! block 22
	lw	t1, 0(t0)	! block 22
	li	t0, -1	! block 22
	bne	t1, t0, beq_else.22695	
	li	t0, 1	! block 23
	jal	zero, beq_cont.22696	
beq_else.22695:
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
	bne	t0, zero, beq_else.22697	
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
	beq zero, zero, 	loop.17438
	jal	zero, beq_cont.22698	
beq_else.22697:
	li	t0, 0	! block 26
beq_cont.22698:
beq_cont.22696:
	bne	t0, zero, beq_else.22699	
	jal	zero, beq_cont.22700	
beq_else.22699:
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
beq_cont.22700:
beq_cont.22694:
beq_cont.22692:
	lw	t0, -4(sp)	! block 34
	addi	t0, t0, 1	! block 34
	lw	t1, -8(sp)	! block 34
	lw	t2, -12(sp)	! block 34
	sw	t0, -4(sp)	! block 34
	sw	t1, -8(sp)	! block 34
	sw	t2, -12(sp)	! block 34
	beq zero, zero, 	loop.17400
trace_or_matrix_fast.2827:
	sw	t0, -4(sp)	! block 1
	sw	t1, -8(sp)	! block 1
	sw	t2, -12(sp)	! block 1
loop.17471:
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
	bne	t1, t0, beq_else.22701	
	ret
beq_else.22701:
	li	t0, 99	! block 4
	bne	t1, t0, beq_else.22702	
	li	t0, 1	! block 5
	sw	t0, -28(sp)	! block 5
	lw	t0, -16(sp)	! block 5
	sw	t0, -32(sp)	! block 5
	lw	t0, -12(sp)	! block 5
	sw	t0, -36(sp)	! block 5
loop.17511:
	lw	t0, -28(sp)	! block 7
	slli	t1, t0, 2	! block 7
	lw	t0, -32(sp)	! block 7
	add	t0, t0, t1	! block 7
	lw	t1, 0(t0)	! block 7
	lw	t0, -24(sp)	! block 7
	bne	t1, t0, beq_else.22704	
	jal	zero, beq_cont.22705	
beq_else.22704:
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
	beq zero, zero, 	loop.17511
beq_cont.22705:
	jal	zero, beq_cont.22703	
beq_else.22702:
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
	bne	t1, t5, beq_else.22706	
	lw	t1, -12(sp)	! block 12
	lw	t1, 0(t1)	! block 12
	mv	t2, t3	! block 12
	subi	sp, sp, 40	! block 12
	sw	ra, 0(sp)	! block 12
	jal	ra, solver_rect_fast.2711	! block 12
	lw	ra, 0(sp)	! block 12
	addi	sp, sp, 40	! block 12
	jal	zero, beq_cont.22707	
beq_else.22706:
	bne	t1, t4, beq_else.22708	
	flw	f0, 0(t3)	! block 14
	fisneg	t0, f0	! block 14
	bne	t0, zero, beq_else.22710	
	li	t0, 0	! block 16
	jal	zero, beq_cont.22711	
beq_else.22710:
	flw	f0, 0(t3)	! block 17
	flw	f1, 12(t2)	! block 17
	fmul	f0, f0, f1	! block 17
	la	t0, solver_dist.2470	
	fsw	f0, 0(t0)	! block 17
	li	t0, 1	! block 17
beq_cont.22711:
	jal	zero, beq_cont.22709	
beq_else.22708:
	mv	t1, t3	! block 15
	subi	sp, sp, 40	! block 15
	sw	ra, 0(sp)	! block 15
	jal	ra, solver_second_fast2.2741	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 40	! block 15
beq_cont.22709:
beq_cont.22707:
	bne	t0, zero, beq_else.22712	
	jal	zero, beq_cont.22713	
beq_else.22712:
	la	t0, solver_dist.2470	
	flw	f1, 0(t0)	! block 22
	la	t0, tmin.2472	
	flw	f0, 0(t0)	! block 22
	fless	t0, f1, f0	! block 22
	li	t1, 0	! block 22
	sw	t1, -40(sp)	! block 22
	bne	t0, zero, beq_else.22714	
	jal	zero, beq_cont.22715	
beq_else.22714:
	li	t0, 1	! block 24
	sw	t0, -44(sp)	! block 24
	lw	t0, -16(sp)	! block 24
	sw	t0, -48(sp)	! block 24
	lw	t0, -12(sp)	! block 24
	sw	t0, -52(sp)	! block 24
loop.17501:
	lw	t0, -44(sp)	! block 25
	slli	t1, t0, 2	! block 25
	lw	t0, -48(sp)	! block 25
	add	t0, t0, t1	! block 25
	lw	t1, 0(t0)	! block 25
	li	t0, -1	! block 25
	bne	t1, t0, beq_else.22716	
	jal	zero, beq_cont.22717	
beq_else.22716:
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
	beq zero, zero, 	loop.17501
beq_cont.22717:
beq_cont.22715:
beq_cont.22713:
beq_cont.22703:
	lw	t0, -4(sp)	! block 32
	addi	t0, t0, 1	! block 32
	lw	t1, -8(sp)	! block 32
	lw	t2, -12(sp)	! block 32
	sw	t0, -4(sp)	! block 32
	sw	t1, -8(sp)	! block 32
	sw	t2, -12(sp)	! block 32
	beq zero, zero, 	loop.17471
judge_intersection_fast.2831:
	la	tmp, l.17524	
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
loop.17529:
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
	bne	t1, t0, beq_else.22718	
	jal	zero, beq_cont.22719	
beq_else.22718:
	li	t0, 99	! block 4
	bne	t1, t0, beq_else.22720	
	li	t0, 1	! block 5
	sw	t0, -28(sp)	! block 5
	lw	t0, -20(sp)	! block 5
	sw	t0, -32(sp)	! block 5
	lw	t0, -16(sp)	! block 5
	sw	t0, -36(sp)	! block 5
loop.17569:
	lw	t0, -28(sp)	! block 7
	slli	t1, t0, 2	! block 7
	lw	t0, -32(sp)	! block 7
	add	t0, t0, t1	! block 7
	lw	t1, 0(t0)	! block 7
	lw	t0, -24(sp)	! block 7
	bne	t1, t0, beq_else.22722	
	jal	zero, beq_cont.22723	
beq_else.22722:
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
	beq zero, zero, 	loop.17569
beq_cont.22723:
	jal	zero, beq_cont.22721	
beq_else.22720:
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
	bne	t1, t5, beq_else.22724	
	lw	t1, -16(sp)	! block 12
	lw	t1, 0(t1)	! block 12
	mv	t2, t3	! block 12
	subi	sp, sp, 40	! block 12
	sw	ra, 0(sp)	! block 12
	jal	ra, solver_rect_fast.2711	! block 12
	lw	ra, 0(sp)	! block 12
	addi	sp, sp, 40	! block 12
	jal	zero, beq_cont.22725	
beq_else.22724:
	bne	t1, t4, beq_else.22726	
	flw	f0, 0(t3)	! block 14
	fisneg	t0, f0	! block 14
	bne	t0, zero, beq_else.22728	
	li	t0, 0	! block 16
	jal	zero, beq_cont.22729	
beq_else.22728:
	flw	f0, 0(t3)	! block 17
	flw	f1, 12(t2)	! block 17
	fmul	f0, f0, f1	! block 17
	la	t0, solver_dist.2470	
	fsw	f0, 0(t0)	! block 17
	li	t0, 1	! block 17
beq_cont.22729:
	jal	zero, beq_cont.22727	
beq_else.22726:
	mv	t1, t3	! block 15
	subi	sp, sp, 40	! block 15
	sw	ra, 0(sp)	! block 15
	jal	ra, solver_second_fast2.2741	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 40	! block 15
beq_cont.22727:
beq_cont.22725:
	bne	t0, zero, beq_else.22730	
	jal	zero, beq_cont.22731	
beq_else.22730:
	la	t0, solver_dist.2470	
	flw	f1, 0(t0)	! block 22
	la	t0, tmin.2472	
	flw	f0, 0(t0)	! block 22
	fless	t0, f1, f0	! block 22
	li	t1, 0	! block 22
	sw	t1, -40(sp)	! block 22
	bne	t0, zero, beq_else.22732	
	jal	zero, beq_cont.22733	
beq_else.22732:
	li	t0, 1	! block 24
	sw	t0, -44(sp)	! block 24
	lw	t0, -20(sp)	! block 24
	sw	t0, -48(sp)	! block 24
	lw	t0, -16(sp)	! block 24
	sw	t0, -52(sp)	! block 24
loop.17559:
	lw	t0, -44(sp)	! block 25
	slli	t1, t0, 2	! block 25
	lw	t0, -48(sp)	! block 25
	add	t0, t0, t1	! block 25
	lw	t1, 0(t0)	! block 25
	li	t0, -1	! block 25
	bne	t1, t0, beq_else.22734	
	jal	zero, beq_cont.22735	
beq_else.22734:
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
	beq zero, zero, 	loop.17559
beq_cont.22735:
beq_cont.22733:
beq_cont.22731:
beq_cont.22721:
	lw	t0, -8(sp)	! block 32
	addi	t0, t0, 1	! block 32
	lw	t1, -12(sp)	! block 32
	lw	t2, -16(sp)	! block 32
	sw	t0, -8(sp)	! block 32
	sw	t1, -12(sp)	! block 32
	sw	t2, -16(sp)	! block 32
	beq zero, zero, 	loop.17529
beq_cont.22719:
	la	t0, tmin.2472	
	flw	f1, 0(t0)	! block 34
	la	tmp, l.17235	
	flw	f0, 0(tmp)	! block 34
	fless	t0, f0, f1	! block 34
	bne	t0, zero, beq_else.22736	
	li	t0, 0	! block 35
	ret
beq_else.22736:
	la	tmp, l.17584	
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
	bne	t1, zero, beq_else.22737	
	la	t1, nvector.2475	
	fsw	f7, 0(t1)	! block 2
	la	t1, nvector.2475	
	fsw	f5, 4(t1)	! block 2
	la	t1, nvector.2475	
	fsw	f2, 8(t1)	! block 2
	jal	zero, beq_cont.22738	
beq_else.22737:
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
beq_cont.22738:
	lw	t1, 24(t0)	! block 4
	la	t0, nvector.2475	
	flw	f0, 0(t0)	! block 4
	fsqr	f1, f0	! block 4
	la	t0, nvector.2475	
	flw	f0, 4(t0)	! block 4
	fsqr	f0, f0	! block 4
	fadd	f1, f1, f0	! block 4
	la	t0, nvector.2475	
	flw	f0, 8(t0)	! block 4
	fsqr	f0, f0	! block 4
	fadd	f0, f1, f0	! block 4
	fsqrt	f0, f0	! block 4
	fiszero	t0, f0	! block 4
	bne	t0, zero, beq_else.22739	
	bne	t1, zero, beq_else.22741	
	la	tmp, l.16402	
	flw	f1, 0(tmp)	! block 7
	finv	f0, f0	! block 7
	fmul	f1, f1, f0	! block 7
	jal	zero, beq_cont.22742	
beq_else.22741:
	la	tmp, l.16815	
	flw	f1, 0(tmp)	! block 8
	finv	f0, f0	! block 8
	fmul	f1, f1, f0	! block 8
beq_cont.22742:
	jal	zero, beq_cont.22740	
beq_else.22739:
	la	tmp, l.16402	
	flw	f1, 0(tmp)	! block 6
beq_cont.22740:
	la	t0, nvector.2475	
	flw	f0, 0(t0)	! block 10
	fmul	f0, f0, f1	! block 10
	la	t0, nvector.2475	
	fsw	f0, 0(t0)	! block 10
	la	t0, nvector.2475	
	flw	f0, 4(t0)	! block 10
	fmul	f0, f0, f1	! block 10
	la	t0, nvector.2475	
	fsw	f0, 4(t0)	! block 10
	la	t0, nvector.2475	
	flw	f0, 8(t0)	! block 10
	fmul	f0, f0, f1	! block 10
	la	t0, nvector.2475	
	fsw	f0, 8(t0)	! block 10
	ret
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
	bne	t1, t0, beq_else.22743	
	lw	t0, -8(sp)	! block 2
	flw	f0, 0(t0)	! block 2
	lw	t0, -4(sp)	! block 2
	lw	t0, 20(t0)	! block 2
	flw	f1, 0(t0)	! block 2
	fsub	f2, f0, f1	! block 2
	la	tmp, l.17741	
	flw	f0, 0(tmp)	! block 2
	fmul	f0, f0, f2	! block 2
	floor	f0, f0	! block 2
	la	tmp, l.17742	
	flw	f1, 0(tmp)	! block 2
	fmul	f0, f0, f1	! block 2
	fsub	f0, f2, f0	! block 2
	la	tmp, l.17677	
	flw	f1, 0(tmp)	! block 2
	fless	t1, f0, f1	! block 2
	lw	t0, -8(sp)	! block 2
	flw	f0, 8(t0)	! block 2
	lw	t0, -4(sp)	! block 2
	lw	t0, 20(t0)	! block 2
	flw	f1, 8(t0)	! block 2
	fsub	f2, f0, f1	! block 2
	la	tmp, l.17741	
	flw	f0, 0(tmp)	! block 2
	fmul	f0, f0, f2	! block 2
	floor	f0, f0	! block 2
	la	tmp, l.17742	
	flw	f1, 0(tmp)	! block 2
	fmul	f0, f0, f1	! block 2
	fsub	f0, f2, f0	! block 2
	la	tmp, l.17677	
	flw	f1, 0(tmp)	! block 2
	fless	t0, f0, f1	! block 2
	bne	t1, zero, beq_else.22744	
	bne	t0, zero, beq_else.22746	
	la	tmp, l.17668	
	flw	f0, 0(tmp)	! block 6
	jal	zero, beq_cont.22747	
beq_else.22746:
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 7
beq_cont.22747:
	jal	zero, beq_cont.22745	
beq_else.22744:
	bne	t0, zero, beq_else.22748	
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 9
	jal	zero, beq_cont.22749	
beq_else.22748:
	la	tmp, l.17668	
	flw	f0, 0(tmp)	! block 10
beq_cont.22749:
beq_cont.22745:
	la	t0, texture_color.2476	
	fsw	f0, 4(t0)	! block 12
	ret
beq_else.22743:
	li	t0, 2	! block 3
	bne	t1, t0, beq_else.22750	
	lw	t0, -8(sp)	! block 13
	flw	f0, 4(t0)	! block 13
	la	tmp, l.17709	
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
	la	tmp, l.16469	
	flw	f1, 0(tmp)	! block 13
	fless	t0, f1, f0	! block 13
	bne	t0, zero, beq_else.22751	
	la	tmp, two_pi.2495	
	flw	f1, 0(tmp)	! block 15
	fadd	f0, f0, f1	! block 15
	jal	zero, beq_cont.22752	
beq_else.22751:
beq_cont.22752:
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 17
	fless	t0, f0, f1	! block 17
	bne	t0, zero, beq_else.22753	
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 18
	fsub	f0, f0, f1	! block 18
	la	tmp, pi_half.2493	
	flw	f1, 0(tmp)	! block 18
	fless	t0, f0, f1	! block 18
	bne	t0, zero, beq_else.22755	
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 20
	fsub	f0, f1, f0	! block 20
	la	tmp, pi_quarter.2494	
	flw	f1, 0(tmp)	! block 20
	fless	t0, f0, f1	! block 20
	bne	t0, zero, beq_else.22757	
	la	tmp, pi_half.2493	
	flw	f1, 0(tmp)	! block 22
	fsub	f0, f1, f0	! block 22
	fmul	f5, f0, f0	! block 22
	la	tmp, l.16402	
	flw	f0, 0(tmp)	! block 22
	la	tmp, l.16407	
	flw	f1, 0(tmp)	! block 22
	la	tmp, l.16408	
	flw	f2, 0(tmp)	! block 22
	la	tmp, l.16409	
	flw	f3, 0(tmp)	! block 22
	la	tmp, l.16410	
	flw	f4, 0(tmp)	! block 22
	fmul	f4, f4, f5	! block 22
	fsub	f3, f3, f4	! block 22
	fmul	f3, f3, f5	! block 22
	fsub	f2, f2, f3	! block 22
	fmul	f2, f2, f5	! block 22
	fsub	f1, f1, f2	! block 22
	fmul	f1, f1, f5	! block 22
	fsub	f0, f0, f1	! block 22
	jal	zero, beq_cont.22758	
beq_else.22757:
	fmul	f5, f0, f0	! block 23
	la	tmp, l.16402	
	flw	f1, 0(tmp)	! block 23
	la	tmp, l.16403	
	flw	f2, 0(tmp)	! block 23
	la	tmp, l.16404	
	flw	f3, 0(tmp)	! block 23
	la	tmp, l.16405	
	flw	f4, 0(tmp)	! block 23
	fmul	f4, f4, f5	! block 23
	fsub	f3, f3, f4	! block 23
	fmul	f3, f3, f5	! block 23
	fsub	f2, f2, f3	! block 23
	fmul	f2, f2, f5	! block 23
	fsub	f1, f1, f2	! block 23
	fmul	f0, f0, f1	! block 23
beq_cont.22758:
	jal	zero, beq_cont.22756	
beq_else.22755:
	la	tmp, pi_quarter.2494	
	flw	f1, 0(tmp)	! block 21
	fless	t0, f0, f1	! block 21
	bne	t0, zero, beq_else.22759	
	la	tmp, pi_half.2493	
	flw	f1, 0(tmp)	! block 25
	fsub	f0, f1, f0	! block 25
	fmul	f5, f0, f0	! block 25
	la	tmp, l.16402	
	flw	f0, 0(tmp)	! block 25
	la	tmp, l.16407	
	flw	f1, 0(tmp)	! block 25
	la	tmp, l.16408	
	flw	f2, 0(tmp)	! block 25
	la	tmp, l.16409	
	flw	f3, 0(tmp)	! block 25
	la	tmp, l.16410	
	flw	f4, 0(tmp)	! block 25
	fmul	f4, f4, f5	! block 25
	fsub	f3, f3, f4	! block 25
	fmul	f3, f3, f5	! block 25
	fsub	f2, f2, f3	! block 25
	fmul	f2, f2, f5	! block 25
	fsub	f1, f1, f2	! block 25
	fmul	f1, f1, f5	! block 25
	fsub	f0, f0, f1	! block 25
	jal	zero, beq_cont.22760	
beq_else.22759:
	fmul	f5, f0, f0	! block 26
	la	tmp, l.16402	
	flw	f1, 0(tmp)	! block 26
	la	tmp, l.16403	
	flw	f2, 0(tmp)	! block 26
	la	tmp, l.16404	
	flw	f3, 0(tmp)	! block 26
	la	tmp, l.16405	
	flw	f4, 0(tmp)	! block 26
	fmul	f4, f4, f5	! block 26
	fsub	f3, f3, f4	! block 26
	fmul	f3, f3, f5	! block 26
	fsub	f2, f2, f3	! block 26
	fmul	f2, f2, f5	! block 26
	fsub	f1, f1, f2	! block 26
	fmul	f0, f0, f1	! block 26
beq_cont.22760:
beq_cont.22756:
	fneg	f0, f0	! block 28
	jal	zero, beq_cont.22754	
beq_else.22753:
	la	tmp, pi_half.2493	
	flw	f1, 0(tmp)	! block 19
	fless	t0, f0, f1	! block 19
	bne	t0, zero, beq_else.22761	
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 29
	fsub	f0, f1, f0	! block 29
	la	tmp, pi_quarter.2494	
	flw	f1, 0(tmp)	! block 29
	fless	t0, f0, f1	! block 29
	bne	t0, zero, beq_else.22763	
	la	tmp, pi_half.2493	
	flw	f1, 0(tmp)	! block 31
	fsub	f0, f1, f0	! block 31
	fmul	f5, f0, f0	! block 31
	la	tmp, l.16402	
	flw	f0, 0(tmp)	! block 31
	la	tmp, l.16407	
	flw	f1, 0(tmp)	! block 31
	la	tmp, l.16408	
	flw	f2, 0(tmp)	! block 31
	la	tmp, l.16409	
	flw	f3, 0(tmp)	! block 31
	la	tmp, l.16410	
	flw	f4, 0(tmp)	! block 31
	fmul	f4, f4, f5	! block 31
	fsub	f3, f3, f4	! block 31
	fmul	f3, f3, f5	! block 31
	fsub	f2, f2, f3	! block 31
	fmul	f2, f2, f5	! block 31
	fsub	f1, f1, f2	! block 31
	fmul	f1, f1, f5	! block 31
	fsub	f0, f0, f1	! block 31
	jal	zero, beq_cont.22764	
beq_else.22763:
	fmul	f5, f0, f0	! block 32
	la	tmp, l.16402	
	flw	f1, 0(tmp)	! block 32
	la	tmp, l.16403	
	flw	f2, 0(tmp)	! block 32
	la	tmp, l.16404	
	flw	f3, 0(tmp)	! block 32
	la	tmp, l.16405	
	flw	f4, 0(tmp)	! block 32
	fmul	f4, f4, f5	! block 32
	fsub	f3, f3, f4	! block 32
	fmul	f3, f3, f5	! block 32
	fsub	f2, f2, f3	! block 32
	fmul	f2, f2, f5	! block 32
	fsub	f1, f1, f2	! block 32
	fmul	f0, f0, f1	! block 32
beq_cont.22764:
	jal	zero, beq_cont.22762	
beq_else.22761:
	la	tmp, pi_quarter.2494	
	flw	f1, 0(tmp)	! block 30
	fless	t0, f0, f1	! block 30
	bne	t0, zero, beq_else.22765	
	la	tmp, pi_half.2493	
	flw	f1, 0(tmp)	! block 34
	fsub	f0, f1, f0	! block 34
	fmul	f5, f0, f0	! block 34
	la	tmp, l.16402	
	flw	f0, 0(tmp)	! block 34
	la	tmp, l.16407	
	flw	f1, 0(tmp)	! block 34
	la	tmp, l.16408	
	flw	f2, 0(tmp)	! block 34
	la	tmp, l.16409	
	flw	f3, 0(tmp)	! block 34
	la	tmp, l.16410	
	flw	f4, 0(tmp)	! block 34
	fmul	f4, f4, f5	! block 34
	fsub	f3, f3, f4	! block 34
	fmul	f3, f3, f5	! block 34
	fsub	f2, f2, f3	! block 34
	fmul	f2, f2, f5	! block 34
	fsub	f1, f1, f2	! block 34
	fmul	f1, f1, f5	! block 34
	fsub	f0, f0, f1	! block 34
	jal	zero, beq_cont.22766	
beq_else.22765:
	fmul	f5, f0, f0	! block 35
	la	tmp, l.16402	
	flw	f1, 0(tmp)	! block 35
	la	tmp, l.16403	
	flw	f2, 0(tmp)	! block 35
	la	tmp, l.16404	
	flw	f3, 0(tmp)	! block 35
	la	tmp, l.16405	
	flw	f4, 0(tmp)	! block 35
	fmul	f4, f4, f5	! block 35
	fsub	f3, f3, f4	! block 35
	fmul	f3, f3, f5	! block 35
	fsub	f2, f2, f3	! block 35
	fmul	f2, f2, f5	! block 35
	fsub	f1, f1, f2	! block 35
	fmul	f0, f1, f0	! block 35
beq_cont.22766:
beq_cont.22762:
beq_cont.22754:
	fsqr	f2, f0	! block 38
	la	tmp, l.17668	
	flw	f0, 0(tmp)	! block 38
	fmul	f0, f0, f2	! block 38
	la	t0, texture_color.2476	
	fsw	f0, 0(t0)	! block 38
	la	tmp, l.17668	
	flw	f0, 0(tmp)	! block 38
	la	tmp, l.16402	
	flw	f1, 0(tmp)	! block 38
	fsub	f1, f1, f2	! block 38
	fmul	f0, f0, f1	! block 38
	la	t0, texture_color.2476	
	fsw	f0, 4(t0)	! block 38
	ret
beq_else.22750:
	li	t0, 3	! block 14
	bne	t1, t0, beq_else.22767	
	lw	t0, -8(sp)	! block 39
	flw	f0, 0(t0)	! block 39
	lw	t0, -4(sp)	! block 39
	lw	t0, 20(t0)	! block 39
	flw	f1, 0(t0)	! block 39
	fsub	f2, f0, f1	! block 39
	lw	t0, -8(sp)	! block 39
	flw	f0, 8(t0)	! block 39
	lw	t0, -4(sp)	! block 39
	lw	t0, 20(t0)	! block 39
	flw	f1, 8(t0)	! block 39
	fsub	f1, f0, f1	! block 39
	fsqr	f0, f2	! block 39
	fsqr	f1, f1	! block 39
	fadd	f0, f0, f1	! block 39
	fsqrt	f1, f0	! block 39
	la	tmp, l.17677	
	flw	f0, 0(tmp)	! block 39
	finv	f0, f0	! block 39
	fmul	f1, f1, f0	! block 39
	floor	f0, f1	! block 39
	fsub	f0, f1, f0	! block 39
	la	tmp, l.17657	
	flw	f1, 0(tmp)	! block 39
	fmul	f2, f0, f1	! block 39
	la	tmp, inv_two_pi.2496	
	flw	f0, 0(tmp)	! block 39
	fmul	f0, f0, f2	! block 39
	floor	f1, f0	! block 39
	la	tmp, two_pi.2495	
	flw	f0, 0(tmp)	! block 39
	fmul	f0, f1, f0	! block 39
	fsub	f0, f2, f0	! block 39
	la	tmp, l.16469	
	flw	f1, 0(tmp)	! block 39
	fless	t0, f1, f0	! block 39
	bne	t0, zero, beq_else.22768	
	la	tmp, two_pi.2495	
	flw	f1, 0(tmp)	! block 41
	fadd	f0, f0, f1	! block 41
	jal	zero, beq_cont.22769	
beq_else.22768:
beq_cont.22769:
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 43
	fless	t0, f0, f1	! block 43
	bne	t0, zero, beq_else.22770	
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 44
	fsub	f0, f0, f1	! block 44
	la	tmp, pi_half.2493	
	flw	f1, 0(tmp)	! block 44
	fless	t0, f0, f1	! block 44
	bne	t0, zero, beq_else.22772	
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 46
	fsub	f0, f1, f0	! block 46
	la	tmp, pi_quarter.2494	
	flw	f1, 0(tmp)	! block 46
	fless	t0, f0, f1	! block 46
	bne	t0, zero, beq_else.22774	
	la	tmp, pi_half.2493	
	flw	f1, 0(tmp)	! block 48
	fsub	f0, f1, f0	! block 48
	fmul	f5, f0, f0	! block 48
	la	tmp, l.16402	
	flw	f1, 0(tmp)	! block 48
	la	tmp, l.16403	
	flw	f2, 0(tmp)	! block 48
	la	tmp, l.16404	
	flw	f3, 0(tmp)	! block 48
	la	tmp, l.16405	
	flw	f4, 0(tmp)	! block 48
	fmul	f4, f4, f5	! block 48
	fsub	f3, f3, f4	! block 48
	fmul	f3, f3, f5	! block 48
	fsub	f2, f2, f3	! block 48
	fmul	f2, f2, f5	! block 48
	fsub	f1, f1, f2	! block 48
	fmul	f0, f0, f1	! block 48
	jal	zero, beq_cont.22775	
beq_else.22774:
	fmul	f5, f0, f0	! block 49
	la	tmp, l.16402	
	flw	f0, 0(tmp)	! block 49
	la	tmp, l.16407	
	flw	f1, 0(tmp)	! block 49
	la	tmp, l.16408	
	flw	f2, 0(tmp)	! block 49
	la	tmp, l.16409	
	flw	f3, 0(tmp)	! block 49
	la	tmp, l.16410	
	flw	f4, 0(tmp)	! block 49
	fmul	f4, f4, f5	! block 49
	fsub	f3, f3, f4	! block 49
	fmul	f3, f3, f5	! block 49
	fsub	f2, f2, f3	! block 49
	fmul	f2, f2, f5	! block 49
	fsub	f1, f1, f2	! block 49
	fmul	f1, f1, f5	! block 49
	fsub	f0, f0, f1	! block 49
beq_cont.22775:
	fneg	f0, f0	! block 50
	jal	zero, beq_cont.22773	
beq_else.22772:
	la	tmp, pi_quarter.2494	
	flw	f1, 0(tmp)	! block 47
	fless	t0, f0, f1	! block 47
	bne	t0, zero, beq_else.22776	
	la	tmp, pi_half.2493	
	flw	f1, 0(tmp)	! block 51
	fsub	f0, f1, f0	! block 51
	fmul	f5, f0, f0	! block 51
	la	tmp, l.16402	
	flw	f1, 0(tmp)	! block 51
	la	tmp, l.16403	
	flw	f2, 0(tmp)	! block 51
	la	tmp, l.16404	
	flw	f3, 0(tmp)	! block 51
	la	tmp, l.16405	
	flw	f4, 0(tmp)	! block 51
	fmul	f4, f4, f5	! block 51
	fsub	f3, f3, f4	! block 51
	fmul	f3, f3, f5	! block 51
	fsub	f2, f2, f3	! block 51
	fmul	f2, f2, f5	! block 51
	fsub	f1, f1, f2	! block 51
	fmul	f0, f0, f1	! block 51
	jal	zero, beq_cont.22777	
beq_else.22776:
	fmul	f5, f0, f0	! block 52
	la	tmp, l.16402	
	flw	f0, 0(tmp)	! block 52
	la	tmp, l.16407	
	flw	f1, 0(tmp)	! block 52
	la	tmp, l.16408	
	flw	f2, 0(tmp)	! block 52
	la	tmp, l.16409	
	flw	f3, 0(tmp)	! block 52
	la	tmp, l.16410	
	flw	f4, 0(tmp)	! block 52
	fmul	f4, f4, f5	! block 52
	fsub	f3, f3, f4	! block 52
	fmul	f3, f3, f5	! block 52
	fsub	f2, f2, f3	! block 52
	fmul	f2, f2, f5	! block 52
	fsub	f1, f1, f2	! block 52
	fmul	f1, f1, f5	! block 52
	fsub	f0, f0, f1	! block 52
beq_cont.22777:
beq_cont.22773:
	fneg	f0, f0	! block 54
	jal	zero, beq_cont.22771	
beq_else.22770:
	la	tmp, pi_half.2493	
	flw	f1, 0(tmp)	! block 45
	fless	t0, f0, f1	! block 45
	bne	t0, zero, beq_else.22778	
	la	tmp, pi.2492	
	flw	f1, 0(tmp)	! block 55
	fsub	f0, f1, f0	! block 55
	la	tmp, pi_quarter.2494	
	flw	f1, 0(tmp)	! block 55
	fless	t0, f0, f1	! block 55
	bne	t0, zero, beq_else.22780	
	la	tmp, pi_half.2493	
	flw	f1, 0(tmp)	! block 57
	fsub	f0, f1, f0	! block 57
	fmul	f5, f0, f0	! block 57
	la	tmp, l.16402	
	flw	f1, 0(tmp)	! block 57
	la	tmp, l.16403	
	flw	f2, 0(tmp)	! block 57
	la	tmp, l.16404	
	flw	f3, 0(tmp)	! block 57
	la	tmp, l.16405	
	flw	f4, 0(tmp)	! block 57
	fmul	f4, f4, f5	! block 57
	fsub	f3, f3, f4	! block 57
	fmul	f3, f3, f5	! block 57
	fsub	f2, f2, f3	! block 57
	fmul	f2, f2, f5	! block 57
	fsub	f1, f1, f2	! block 57
	fmul	f0, f0, f1	! block 57
	jal	zero, beq_cont.22781	
beq_else.22780:
	fmul	f5, f0, f0	! block 58
	la	tmp, l.16402	
	flw	f0, 0(tmp)	! block 58
	la	tmp, l.16407	
	flw	f1, 0(tmp)	! block 58
	la	tmp, l.16408	
	flw	f2, 0(tmp)	! block 58
	la	tmp, l.16409	
	flw	f3, 0(tmp)	! block 58
	la	tmp, l.16410	
	flw	f4, 0(tmp)	! block 58
	fmul	f4, f4, f5	! block 58
	fsub	f3, f3, f4	! block 58
	fmul	f3, f3, f5	! block 58
	fsub	f2, f2, f3	! block 58
	fmul	f2, f2, f5	! block 58
	fsub	f1, f1, f2	! block 58
	fmul	f1, f1, f5	! block 58
	fsub	f0, f0, f1	! block 58
beq_cont.22781:
	fneg	f0, f0	! block 59
	jal	zero, beq_cont.22779	
beq_else.22778:
	la	tmp, pi_quarter.2494	
	flw	f1, 0(tmp)	! block 56
	fless	t0, f0, f1	! block 56
	bne	t0, zero, beq_else.22782	
	la	tmp, pi_half.2493	
	flw	f1, 0(tmp)	! block 60
	fsub	f0, f1, f0	! block 60
	fmul	f5, f0, f0	! block 60
	la	tmp, l.16402	
	flw	f1, 0(tmp)	! block 60
	la	tmp, l.16403	
	flw	f2, 0(tmp)	! block 60
	la	tmp, l.16404	
	flw	f3, 0(tmp)	! block 60
	la	tmp, l.16405	
	flw	f4, 0(tmp)	! block 60
	fmul	f4, f4, f5	! block 60
	fsub	f3, f3, f4	! block 60
	fmul	f3, f3, f5	! block 60
	fsub	f2, f2, f3	! block 60
	fmul	f2, f2, f5	! block 60
	fsub	f1, f1, f2	! block 60
	fmul	f0, f0, f1	! block 60
	jal	zero, beq_cont.22783	
beq_else.22782:
	fmul	f5, f0, f0	! block 61
	la	tmp, l.16402	
	flw	f0, 0(tmp)	! block 61
	la	tmp, l.16407	
	flw	f1, 0(tmp)	! block 61
	la	tmp, l.16408	
	flw	f2, 0(tmp)	! block 61
	la	tmp, l.16409	
	flw	f3, 0(tmp)	! block 61
	la	tmp, l.16410	
	flw	f4, 0(tmp)	! block 61
	fmul	f4, f4, f5	! block 61
	fsub	f3, f3, f4	! block 61
	fmul	f3, f3, f5	! block 61
	fsub	f2, f2, f3	! block 61
	fmul	f2, f2, f5	! block 61
	fsub	f1, f1, f2	! block 61
	fmul	f1, f1, f5	! block 61
	fsub	f0, f0, f1	! block 61
beq_cont.22783:
beq_cont.22779:
beq_cont.22771:
	fsqr	f1, f0	! block 64
	la	tmp, l.17668	
	flw	f0, 0(tmp)	! block 64
	fmul	f0, f0, f1	! block 64
	la	t0, texture_color.2476	
	fsw	f0, 4(t0)	! block 64
	la	tmp, l.16402	
	flw	f0, 0(tmp)	! block 64
	fsub	f0, f0, f1	! block 64
	la	tmp, l.17668	
	flw	f1, 0(tmp)	! block 64
	fmul	f0, f0, f1	! block 64
	la	t0, texture_color.2476	
	fsw	f0, 8(t0)	! block 64
	ret
beq_else.22767:
	li	t0, 4	! block 40
	bne	t1, t0, beq_else.22784	
	lw	t0, -8(sp)	! block 65
	flw	f0, 0(t0)	! block 65
	lw	t0, -4(sp)	! block 65
	lw	t0, 20(t0)	! block 65
	flw	f1, 0(t0)	! block 65
	fsub	f0, f0, f1	! block 65
	lw	t0, -4(sp)	! block 65
	lw	t0, 16(t0)	! block 65
	flw	f1, 0(t0)	! block 65
	fsqrt	f1, f1	! block 65
	fmul	f2, f0, f1	! block 65
	lw	t0, -8(sp)	! block 65
	flw	f0, 8(t0)	! block 65
	lw	t0, -4(sp)	! block 65
	lw	t0, 20(t0)	! block 65
	flw	f1, 8(t0)	! block 65
	fsub	f0, f0, f1	! block 65
	lw	t0, -4(sp)	! block 65
	lw	t0, 16(t0)	! block 65
	flw	f1, 8(t0)	! block 65
	fsqrt	f1, f1	! block 65
	fmul	f3, f0, f1	! block 65
	fsqr	f0, f2	! block 65
	fsqr	f1, f3	! block 65
	fadd	f0, f0, f1	! block 65
	fsw	f0, -12(sp)	! block 65
	fabs	f0, f2	! block 65
	la	tmp, l.17650	
	flw	f1, 0(tmp)	! block 65
	fless	t0, f0, f1	! block 65
	bne	t0, zero, beq_else.22785	
	finv	f0, f2	! block 67
	fmul	f0, f3, f0	! block 67
	fabs	f0, f0	! block 67
	la	tmp, l.16469	
	flw	f1, 0(tmp)	! block 67
	fless	t0, f1, f0	! block 67
	bne	t0, zero, beq_else.22787	
	fneg	f0, f0	! block 69
	subi	sp, sp, 16	! block 69
	sw	ra, 0(sp)	! block 69
	jal	ra, atan_reduce.2521	! block 69
	lw	ra, 0(sp)	! block 69
	addi	sp, sp, 16	! block 69
	fneg	f0, f0	! block 69
	jal	zero, beq_cont.22788	
beq_else.22787:
	subi	sp, sp, 16	! block 70
	sw	ra, 0(sp)	! block 70
	jal	ra, atan_reduce.2521	! block 70
	lw	ra, 0(sp)	! block 70
	addi	sp, sp, 16	! block 70
beq_cont.22788:
	la	tmp, l.17656	
	flw	f1, 0(tmp)	! block 71
	fmul	f0, f0, f1	! block 71
	la	tmp, l.17657	
	flw	f1, 0(tmp)	! block 71
	finv	f1, f1	! block 71
	fmul	f1, f0, f1	! block 71
	jal	zero, beq_cont.22786	
beq_else.22785:
	la	tmp, l.17651	
	flw	f1, 0(tmp)	! block 68
beq_cont.22786:
	floor	f0, f1	! block 72
	fsub	f0, f1, f0	! block 72
	fsw	f0, -16(sp)	! block 72
	lw	t0, -8(sp)	! block 72
	flw	f0, 4(t0)	! block 72
	lw	t0, -4(sp)	! block 72
	lw	t0, 20(t0)	! block 72
	flw	f1, 4(t0)	! block 72
	fsub	f0, f0, f1	! block 72
	lw	t0, -4(sp)	! block 72
	lw	t0, 16(t0)	! block 72
	flw	f1, 4(t0)	! block 72
	fsqrt	f1, f1	! block 72
	fmul	f2, f0, f1	! block 72
	flw	f0, -12(sp)	! block 72
	fabs	f0, f0	! block 72
	la	tmp, l.17650	
	flw	f1, 0(tmp)	! block 72
	fless	t0, f0, f1	! block 72
	bne	t0, zero, beq_else.22789	
	flw	f0, -12(sp)	! block 73
	finv	f0, f0	! block 73
	fmul	f0, f2, f0	! block 73
	fabs	f0, f0	! block 73
	la	tmp, l.16469	
	flw	f1, 0(tmp)	! block 73
	fless	t0, f1, f0	! block 73
	bne	t0, zero, beq_else.22791	
	fneg	f0, f0	! block 75
	subi	sp, sp, 24	! block 75
	sw	ra, 0(sp)	! block 75
	jal	ra, atan_reduce.2521	! block 75
	lw	ra, 0(sp)	! block 75
	addi	sp, sp, 24	! block 75
	fneg	f0, f0	! block 75
	jal	zero, beq_cont.22792	
beq_else.22791:
	subi	sp, sp, 24	! block 76
	sw	ra, 0(sp)	! block 76
	jal	ra, atan_reduce.2521	! block 76
	lw	ra, 0(sp)	! block 76
	addi	sp, sp, 24	! block 76
beq_cont.22792:
	la	tmp, l.17656	
	flw	f1, 0(tmp)	! block 77
	fmul	f0, f0, f1	! block 77
	la	tmp, l.17657	
	flw	f1, 0(tmp)	! block 77
	finv	f1, f1	! block 77
	fmul	f1, f0, f1	! block 77
	jal	zero, beq_cont.22790	
beq_else.22789:
	la	tmp, l.17651	
	flw	f1, 0(tmp)	! block 74
beq_cont.22790:
	floor	f0, f1	! block 78
	fsub	f3, f1, f0	! block 78
	la	tmp, l.17667	
	flw	f0, 0(tmp)	! block 78
	la	tmp, l.16407	
	flw	f1, 0(tmp)	! block 78
	flw	f2, -16(sp)	! block 78
	fsub	f1, f1, f2	! block 78
	fsqr	f1, f1	! block 78
	fsub	f0, f0, f1	! block 78
	la	tmp, l.16407	
	flw	f1, 0(tmp)	! block 78
	fsub	f1, f1, f3	! block 78
	fsqr	f1, f1	! block 78
	fsub	f0, f0, f1	! block 78
	fisneg	t0, f0	! block 78
	bne	t0, zero, beq_else.22793	
	jal	zero, beq_cont.22794	
beq_else.22793:
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 80
beq_cont.22794:
	la	tmp, l.17668	
	flw	f1, 0(tmp)	! block 81
	fmul	f0, f1, f0	! block 81
	la	tmp, l.17669	
	flw	f1, 0(tmp)	! block 81
	finv	f1, f1	! block 81
	fmul	f0, f0, f1	! block 81
	la	t0, texture_color.2476	
	fsw	f0, 8(t0)	! block 81
	ret
beq_else.22784:
	ret
trace_reflections.2849:
	sw	t0, -4(sp)	! block 1
	fsw	f0, -8(sp)	! block 1
	fsw	f1, -12(sp)	! block 1
	sw	t1, -16(sp)	! block 1
loop.17747:
	lw	t0, -4(sp)	! block 2
	blt	t0, zero, bge_else.22795	
	la	t1, reflections.2490	
	lw	t0, -4(sp)	! block 3
	slli	t0, t0, 2	! block 3
	add	t0, t1, t0	! block 3
	lw	t0, 0(t0)	! block 3
	sw	t0, -20(sp)	! block 3
	lw	t0, -20(sp)	! block 3
	lw	t0, 4(t0)	! block 3
	sw	t0, -24(sp)	! block 3
	la	tmp, l.17524	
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
	la	tmp, l.17235	
	flw	f0, 0(tmp)	! block 3
	fless	t0, f0, f1	! block 3
	bne	t0, zero, beq_else.22796	
	li	t1, 0	! block 5
	jal	zero, beq_cont.22797	
beq_else.22796:
	la	tmp, l.17584	
	flw	f0, 0(tmp)	! block 6
	fless	t1, f1, f0	! block 6
beq_cont.22797:
	li	t0, 0	! block 7
	bne	t1, zero, beq_else.22798	
	jal	zero, beq_cont.22799	
beq_else.22798:
	la	t1, intersected_object_id.2474	
	lw	t1, 0(t1)	! block 9
	slli	t2, t1, 2	! block 9
	la	t1, intsec_rectside.2471	
	lw	t1, 0(t1)	! block 9
	add	t2, t2, t1	! block 9
	lw	t1, -20(sp)	! block 9
	lw	t1, 0(t1)	! block 9
	bne	t2, t1, beq_else.22800	
	la	t1, or_net.2469	
	lw	t1, 0(t1)	! block 10
	subi	sp, sp, 32	! block 10
	sw	ra, 0(sp)	! block 10
	jal	ra, shadow_check_one_or_matrix.2802	! block 10
	lw	ra, 0(sp)	! block 10
	addi	sp, sp, 32	! block 10
	bne	t0, zero, beq_else.22802	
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
	bne	t0, zero, beq_else.22804	
	jal	zero, beq_cont.22805	
beq_else.22804:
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
beq_cont.22805:
	fispos	t0, f2	! block 16
	bne	t0, zero, beq_else.22806	
	jal	zero, beq_cont.22807	
beq_else.22806:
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
beq_cont.22807:
	jal	zero, beq_cont.22803	
beq_else.22802:
beq_cont.22803:
	jal	zero, beq_cont.22801	
beq_else.22800:
beq_cont.22801:
beq_cont.22799:
	lw	t0, -4(sp)	! block 22
	subi	t0, t0, 1	! block 22
	flw	f0, -8(sp)	! block 22
	flw	f1, -12(sp)	! block 22
	lw	t1, -16(sp)	! block 22
	sw	t0, -4(sp)	! block 22
	fsw	f0, -8(sp)	! block 22
	fsw	f1, -12(sp)	! block 22
	sw	t1, -16(sp)	! block 22
	beq zero, zero, 	loop.17747
bge_else.22795:
	ret
trace_ray.2854:
	sw	t0, -4(sp)	! block 1
	fsw	f0, -8(sp)	! block 1
	sw	t1, -12(sp)	! block 1
	sw	t2, -16(sp)	! block 1
	fsw	f1, -20(sp)	! block 1
loop.17816:
	li	t1, 4	! block 2
	lw	t0, -4(sp)	! block 2
	blt	t1, t0, bge_else.22808	
	lw	t0, -16(sp)	! block 3
	lw	t0, 8(t0)	! block 3
	sw	t0, -24(sp)	! block 3
	la	tmp, l.17524	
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
	la	tmp, l.17235	
	flw	f0, 0(tmp)	! block 3
	fless	t0, f0, f1	! block 3
	bne	t0, zero, beq_else.22809	
	li	t0, 0	! block 5
	jal	zero, beq_cont.22810	
beq_else.22809:
	la	tmp, l.17584	
	flw	f0, 0(tmp)	! block 6
	fless	t0, f1, f0	! block 6
beq_cont.22810:
	bne	t0, zero, beq_else.22811	
	li	t1, -1	! block 8
	lw	t0, -4(sp)	! block 8
	slli	t2, t0, 2	! block 8
	lw	t0, -24(sp)	! block 8
	add	t0, t0, t2	! block 8
	sw	t1, 0(t0)	! block 8
	lw	t0, -4(sp)	! block 8
	bne	t0, zero, beq_else.22812	
	ret
beq_else.22812:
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
	bne	t0, zero, beq_else.22813	
	ret
beq_else.22813:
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
beq_else.22811:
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
	bne	t1, t0, beq_else.22814	
	la	t0, intsec_rectside.2471	
	lw	t1, 0(t0)	! block 14
	la	tmp, l.16469	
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
	bne	t0, zero, beq_else.22816	
	fispos	t0, f0	! block 16
	bne	t0, zero, beq_else.22818	
	la	tmp, l.16815	
	flw	f0, 0(tmp)	! block 18
	jal	zero, beq_cont.22819	
beq_else.22818:
	la	tmp, l.16402	
	flw	f0, 0(tmp)	! block 19
beq_cont.22819:
	jal	zero, beq_cont.22817	
beq_else.22816:
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 17
beq_cont.22817:
	fneg	f0, f0	! block 21
	la	t0, nvector.2475	
	slli	t1, t1, 2	! block 21
	add	t0, t0, t1	! block 21
	fsw	f0, 0(t0)	! block 21
	jal	zero, beq_cont.22815	
beq_else.22814:
	li	t0, 2	! block 15
	bne	t1, t0, beq_else.22820	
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
	jal	zero, beq_cont.22821	
beq_else.22820:
	lw	t0, -32(sp)	! block 23
	subi	sp, sp, 48	! block 23
	sw	ra, 0(sp)	! block 23
	jal	ra, get_nvector_second.2837	! block 23
	lw	ra, 0(sp)	! block 23
	addi	sp, sp, 48	! block 23
beq_cont.22821:
beq_cont.22815:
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
	la	tmp, l.16407	
	flw	f1, 0(tmp)	! block 25
	fless	t0, f0, f1	! block 25
	li	t2, 0	! block 25
	bne	t0, zero, beq_else.22822	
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
	la	tmp, l.17894	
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
	jal	zero, beq_cont.22823	
beq_else.22822:
	lw	t0, -4(sp)	! block 27
	slli	t0, t0, 2	! block 27
	add	t0, t1, t0	! block 27
	sw	t2, 0(t0)	! block 27
beq_cont.22823:
	la	tmp, l.17911	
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
	bne	t0, zero, beq_else.22824	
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
	bne	t0, zero, beq_else.22826	
	jal	zero, beq_cont.22827	
beq_else.22826:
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
beq_cont.22827:
	fispos	t0, f2	! block 33
	bne	t0, zero, beq_else.22828	
	jal	zero, beq_cont.22829	
beq_else.22828:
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
beq_cont.22829:
	jal	zero, beq_cont.22825	
beq_else.22824:
beq_cont.22825:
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
	la	tmp, l.18009	
	flw	f1, 0(tmp)	! block 37
	flw	f0, -8(sp)	! block 37
	fless	t0, f1, f0	! block 37
	bne	t0, zero, beq_else.22830	
	ret
beq_else.22830:
	li	t1, 4	! block 39
	lw	t0, -4(sp)	! block 39
	blt	t0, t1, bge_else.22831	
	jal	zero, bge_cont.22832	
bge_else.22831:
	lw	t0, -4(sp)	! block 41
	addi	t0, t0, 1	! block 41
	li	t1, -1	! block 41
	slli	t2, t0, 2	! block 41
	lw	t0, -24(sp)	! block 41
	add	t0, t0, t2	! block 41
	sw	t1, 0(t0)	! block 41
bge_cont.22832:
	li	t1, 2	! block 42
	lw	t0, -36(sp)	! block 42
	bne	t0, t1, beq_else.22833	
	la	tmp, l.16402	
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
	beq zero, zero, 	loop.17816
beq_else.22833:
	ret
bge_else.22808:
	ret
trace_diffuse_ray.2860:
	sw	t0, -4(sp)	! block 1
	fsw	f0, -8(sp)	! block 1
	la	tmp, l.17524	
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
	la	tmp, l.17235	
	flw	f0, 0(tmp)	! block 1
	fless	t0, f0, f1	! block 1
	bne	t0, zero, beq_else.22834	
	li	t0, 0	! block 2
	jal	zero, beq_cont.22835	
beq_else.22834:
	la	tmp, l.17584	
	flw	f0, 0(tmp)	! block 3
	fless	t0, f1, f0	! block 3
beq_cont.22835:
	bne	t0, zero, beq_else.22836	
	ret
beq_else.22836:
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
	bne	t1, t0, beq_else.22837	
	la	t0, intsec_rectside.2471	
	lw	t1, 0(t0)	! block 7
	la	tmp, l.16469	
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
	bne	t0, zero, beq_else.22839	
	fispos	t0, f0	! block 9
	bne	t0, zero, beq_else.22841	
	la	tmp, l.16815	
	flw	f0, 0(tmp)	! block 11
	jal	zero, beq_cont.22842	
beq_else.22841:
	la	tmp, l.16402	
	flw	f0, 0(tmp)	! block 12
beq_cont.22842:
	jal	zero, beq_cont.22840	
beq_else.22839:
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 10
beq_cont.22840:
	fneg	f0, f0	! block 14
	la	t0, nvector.2475	
	slli	t1, t1, 2	! block 14
	add	t0, t0, t1	! block 14
	fsw	f0, 0(t0)	! block 14
	jal	zero, beq_cont.22838	
beq_else.22837:
	li	t0, 2	! block 8
	bne	t1, t0, beq_else.22843	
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
	jal	zero, beq_cont.22844	
beq_else.22843:
	lw	t0, -12(sp)	! block 16
	subi	sp, sp, 16	! block 16
	sw	ra, 0(sp)	! block 16
	jal	ra, get_nvector_second.2837	! block 16
	lw	ra, 0(sp)	! block 16
	addi	sp, sp, 16	! block 16
beq_cont.22844:
beq_cont.22838:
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
	bne	t0, zero, beq_else.22845	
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
	bne	t0, zero, beq_else.22846	
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 21
	jal	zero, beq_cont.22847	
beq_else.22846:
beq_cont.22847:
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
beq_else.22845:
	ret
iter_trace_diffuse_rays.2863:
	sw	t0, -4(sp)	! block 1
	sw	t1, -8(sp)	! block 1
	sw	t2, -12(sp)	! block 1
	sw	t3, -16(sp)	! block 1
loop.18115:
	lw	t0, -16(sp)	! block 2
	blt	t0, zero, bge_else.22848	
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
	bne	t0, zero, beq_else.22849	
	lw	t0, -16(sp)	! block 5
	slli	t1, t0, 2	! block 5
	lw	t0, -4(sp)	! block 5
	add	t0, t0, t1	! block 5
	lw	t0, 0(t0)	! block 5
	sw	t0, -20(sp)	! block 5
	la	tmp, l.18191	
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
	bne	t0, zero, beq_else.22851	
	jal	zero, beq_cont.22852	
beq_else.22851:
	la	t0, intersected_object_id.2474	
	lw	t0, 0(t0)	! block 8
	la	t1, objects.2463	
	slli	t0, t0, 2	! block 8
	add	t0, t1, t0	! block 8
	lw	t0, 0(t0)	! block 8
	sw	t0, -28(sp)	! block 8
	lw	t0, -20(sp)	! block 8
	lw	t2, 0(t0)	! block 8
	lw	t0, -28(sp)	! block 8
	lw	t1, 4(t0)	! block 8
	li	t0, 1	! block 8
	bne	t1, t0, beq_else.22853	
	la	t0, intsec_rectside.2471	
	lw	t1, 0(t0)	! block 9
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 9
	la	t0, nvector.2475	
	fsw	f0, 0(t0)	! block 9
	la	t0, nvector.2475	
	fsw	f0, 4(t0)	! block 9
	la	t0, nvector.2475	
	fsw	f0, 8(t0)	! block 9
	subi	t1, t1, 1	! block 9
	slli	t0, t1, 2	! block 9
	add	t0, t2, t0	! block 9
	flw	f0, 0(t0)	! block 9
	fiszero	t0, f0	! block 9
	bne	t0, zero, beq_else.22855	
	fispos	t0, f0	! block 11
	bne	t0, zero, beq_else.22857	
	la	tmp, l.16815	
	flw	f0, 0(tmp)	! block 13
	jal	zero, beq_cont.22858	
beq_else.22857:
	la	tmp, l.16402	
	flw	f0, 0(tmp)	! block 14
beq_cont.22858:
	jal	zero, beq_cont.22856	
beq_else.22855:
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 12
beq_cont.22856:
	fneg	f0, f0	! block 16
	la	t0, nvector.2475	
	slli	t1, t1, 2	! block 16
	add	t0, t0, t1	! block 16
	fsw	f0, 0(t0)	! block 16
	jal	zero, beq_cont.22854	
beq_else.22853:
	li	t0, 2	! block 10
	bne	t1, t0, beq_else.22859	
	lw	t0, -28(sp)	! block 17
	lw	t0, 16(t0)	! block 17
	flw	f0, 0(t0)	! block 17
	fneg	f0, f0	! block 17
	la	t0, nvector.2475	
	fsw	f0, 0(t0)	! block 17
	lw	t0, -28(sp)	! block 17
	lw	t0, 16(t0)	! block 17
	flw	f0, 4(t0)	! block 17
	fneg	f0, f0	! block 17
	la	t0, nvector.2475	
	fsw	f0, 4(t0)	! block 17
	lw	t0, -28(sp)	! block 17
	lw	t0, 16(t0)	! block 17
	flw	f0, 8(t0)	! block 17
	fneg	f0, f0	! block 17
	la	t0, nvector.2475	
	fsw	f0, 8(t0)	! block 17
	jal	zero, beq_cont.22860	
beq_else.22859:
	lw	t0, -28(sp)	! block 18
	subi	sp, sp, 32	! block 18
	sw	ra, 0(sp)	! block 18
	jal	ra, get_nvector_second.2837	! block 18
	lw	ra, 0(sp)	! block 18
	addi	sp, sp, 32	! block 18
beq_cont.22860:
beq_cont.22854:
	la	t1, intersection_point.2473	
	lw	t0, -28(sp)	! block 20
	subi	sp, sp, 32	! block 20
	sw	ra, 0(sp)	! block 20
	jal	ra, utexture.2842	! block 20
	lw	ra, 0(sp)	! block 20
	addi	sp, sp, 32	! block 20
	la	t0, or_net.2469	
	lw	t1, 0(t0)	! block 20
	mv	t0, zero	! block 20
	subi	sp, sp, 32	! block 20
	sw	ra, 0(sp)	! block 20
	jal	ra, shadow_check_one_or_matrix.2802	! block 20
	lw	ra, 0(sp)	! block 20
	addi	sp, sp, 32	! block 20
	bne	t0, zero, beq_else.22861	
	la	t0, nvector.2475	
	flw	f0, 0(t0)	! block 21
	la	t0, light.2466	
	flw	f1, 0(t0)	! block 21
	fmul	f0, f0, f1	! block 21
	la	t0, nvector.2475	
	flw	f1, 4(t0)	! block 21
	la	t0, light.2466	
	flw	f2, 4(t0)	! block 21
	fmul	f1, f1, f2	! block 21
	fadd	f0, f0, f1	! block 21
	la	t0, nvector.2475	
	flw	f1, 8(t0)	! block 21
	la	t0, light.2466	
	flw	f2, 8(t0)	! block 21
	fmul	f1, f1, f2	! block 21
	fadd	f0, f0, f1	! block 21
	fneg	f0, f0	! block 21
	fispos	t0, f0	! block 21
	bne	t0, zero, beq_else.22863	
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 23
	jal	zero, beq_cont.22864	
beq_else.22863:
beq_cont.22864:
	flw	f1, -24(sp)	! block 25
	fmul	f0, f1, f0	! block 25
	lw	t0, -28(sp)	! block 25
	lw	t0, 28(t0)	! block 25
	flw	f1, 0(t0)	! block 25
	fmul	f2, f0, f1	! block 25
	la	t0, diffuse_ray.2477	
	flw	f0, 0(t0)	! block 25
	la	t0, texture_color.2476	
	flw	f1, 0(t0)	! block 25
	fmul	f1, f1, f2	! block 25
	fadd	f0, f0, f1	! block 25
	la	t0, diffuse_ray.2477	
	fsw	f0, 0(t0)	! block 25
	la	t0, diffuse_ray.2477	
	flw	f0, 4(t0)	! block 25
	la	t0, texture_color.2476	
	flw	f1, 4(t0)	! block 25
	fmul	f1, f1, f2	! block 25
	fadd	f0, f0, f1	! block 25
	la	t0, diffuse_ray.2477	
	fsw	f0, 4(t0)	! block 25
	la	t0, diffuse_ray.2477	
	flw	f0, 8(t0)	! block 25
	la	t0, texture_color.2476	
	flw	f1, 8(t0)	! block 25
	fmul	f1, f1, f2	! block 25
	fadd	f0, f0, f1	! block 25
	la	t0, diffuse_ray.2477	
	fsw	f0, 8(t0)	! block 25
	jal	zero, beq_cont.22862	
beq_else.22861:
beq_cont.22862:
beq_cont.22852:
	jal	zero, beq_cont.22850	
beq_else.22849:
	lw	t0, -16(sp)	! block 6
	addi	t0, t0, 1	! block 6
	slli	t1, t0, 2	! block 6
	lw	t0, -4(sp)	! block 6
	add	t0, t0, t1	! block 6
	lw	t0, 0(t0)	! block 6
	sw	t0, -32(sp)	! block 6
	la	tmp, l.18124	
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
	bne	t0, zero, beq_else.22865	
	jal	zero, beq_cont.22866	
beq_else.22865:
	la	t0, intersected_object_id.2474	
	lw	t0, 0(t0)	! block 29
	la	t1, objects.2463	
	slli	t0, t0, 2	! block 29
	add	t0, t1, t0	! block 29
	lw	t0, 0(t0)	! block 29
	sw	t0, -40(sp)	! block 29
	lw	t0, -32(sp)	! block 29
	lw	t2, 0(t0)	! block 29
	lw	t0, -40(sp)	! block 29
	lw	t1, 4(t0)	! block 29
	li	t0, 1	! block 29
	bne	t1, t0, beq_else.22867	
	la	t0, intsec_rectside.2471	
	lw	t1, 0(t0)	! block 30
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 30
	la	t0, nvector.2475	
	fsw	f0, 0(t0)	! block 30
	la	t0, nvector.2475	
	fsw	f0, 4(t0)	! block 30
	la	t0, nvector.2475	
	fsw	f0, 8(t0)	! block 30
	subi	t1, t1, 1	! block 30
	slli	t0, t1, 2	! block 30
	add	t0, t2, t0	! block 30
	flw	f0, 0(t0)	! block 30
	fiszero	t0, f0	! block 30
	bne	t0, zero, beq_else.22869	
	fispos	t0, f0	! block 32
	bne	t0, zero, beq_else.22871	
	la	tmp, l.16815	
	flw	f0, 0(tmp)	! block 34
	jal	zero, beq_cont.22872	
beq_else.22871:
	la	tmp, l.16402	
	flw	f0, 0(tmp)	! block 35
beq_cont.22872:
	jal	zero, beq_cont.22870	
beq_else.22869:
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 33
beq_cont.22870:
	fneg	f0, f0	! block 37
	la	t0, nvector.2475	
	slli	t1, t1, 2	! block 37
	add	t0, t0, t1	! block 37
	fsw	f0, 0(t0)	! block 37
	jal	zero, beq_cont.22868	
beq_else.22867:
	li	t0, 2	! block 31
	bne	t1, t0, beq_else.22873	
	lw	t0, -40(sp)	! block 38
	lw	t0, 16(t0)	! block 38
	flw	f0, 0(t0)	! block 38
	fneg	f0, f0	! block 38
	la	t0, nvector.2475	
	fsw	f0, 0(t0)	! block 38
	lw	t0, -40(sp)	! block 38
	lw	t0, 16(t0)	! block 38
	flw	f0, 4(t0)	! block 38
	fneg	f0, f0	! block 38
	la	t0, nvector.2475	
	fsw	f0, 4(t0)	! block 38
	lw	t0, -40(sp)	! block 38
	lw	t0, 16(t0)	! block 38
	flw	f0, 8(t0)	! block 38
	fneg	f0, f0	! block 38
	la	t0, nvector.2475	
	fsw	f0, 8(t0)	! block 38
	jal	zero, beq_cont.22874	
beq_else.22873:
	lw	t0, -40(sp)	! block 39
	subi	sp, sp, 48	! block 39
	sw	ra, 0(sp)	! block 39
	jal	ra, get_nvector_second.2837	! block 39
	lw	ra, 0(sp)	! block 39
	addi	sp, sp, 48	! block 39
beq_cont.22874:
beq_cont.22868:
	la	t1, intersection_point.2473	
	lw	t0, -40(sp)	! block 41
	subi	sp, sp, 48	! block 41
	sw	ra, 0(sp)	! block 41
	jal	ra, utexture.2842	! block 41
	lw	ra, 0(sp)	! block 41
	addi	sp, sp, 48	! block 41
	la	t0, or_net.2469	
	lw	t1, 0(t0)	! block 41
	mv	t0, zero	! block 41
	subi	sp, sp, 48	! block 41
	sw	ra, 0(sp)	! block 41
	jal	ra, shadow_check_one_or_matrix.2802	! block 41
	lw	ra, 0(sp)	! block 41
	addi	sp, sp, 48	! block 41
	bne	t0, zero, beq_else.22875	
	la	t0, nvector.2475	
	flw	f0, 0(t0)	! block 42
	la	t0, light.2466	
	flw	f1, 0(t0)	! block 42
	fmul	f0, f0, f1	! block 42
	la	t0, nvector.2475	
	flw	f1, 4(t0)	! block 42
	la	t0, light.2466	
	flw	f2, 4(t0)	! block 42
	fmul	f1, f1, f2	! block 42
	fadd	f0, f0, f1	! block 42
	la	t0, nvector.2475	
	flw	f1, 8(t0)	! block 42
	la	t0, light.2466	
	flw	f2, 8(t0)	! block 42
	fmul	f1, f1, f2	! block 42
	fadd	f0, f0, f1	! block 42
	fneg	f0, f0	! block 42
	fispos	t0, f0	! block 42
	bne	t0, zero, beq_else.22877	
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 44
	jal	zero, beq_cont.22878	
beq_else.22877:
beq_cont.22878:
	flw	f1, -36(sp)	! block 46
	fmul	f0, f1, f0	! block 46
	lw	t0, -40(sp)	! block 46
	lw	t0, 28(t0)	! block 46
	flw	f1, 0(t0)	! block 46
	fmul	f2, f0, f1	! block 46
	la	t0, diffuse_ray.2477	
	flw	f0, 0(t0)	! block 46
	la	t0, texture_color.2476	
	flw	f1, 0(t0)	! block 46
	fmul	f1, f1, f2	! block 46
	fadd	f0, f0, f1	! block 46
	la	t0, diffuse_ray.2477	
	fsw	f0, 0(t0)	! block 46
	la	t0, diffuse_ray.2477	
	flw	f0, 4(t0)	! block 46
	la	t0, texture_color.2476	
	flw	f1, 4(t0)	! block 46
	fmul	f1, f1, f2	! block 46
	fadd	f0, f0, f1	! block 46
	la	t0, diffuse_ray.2477	
	fsw	f0, 4(t0)	! block 46
	la	t0, diffuse_ray.2477	
	flw	f0, 8(t0)	! block 46
	la	t0, texture_color.2476	
	flw	f1, 8(t0)	! block 46
	fmul	f1, f1, f2	! block 46
	fadd	f0, f0, f1	! block 46
	la	t0, diffuse_ray.2477	
	fsw	f0, 8(t0)	! block 46
	jal	zero, beq_cont.22876	
beq_else.22875:
beq_cont.22876:
beq_cont.22866:
beq_cont.22850:
	lw	t0, -16(sp)	! block 49
	subi	t2, t0, 2	! block 49
	lw	t3, -4(sp)	! block 49
	lw	t0, -8(sp)	! block 49
	lw	t1, -12(sp)	! block 49
	sw	t3, -4(sp)	! block 49
	sw	t0, -8(sp)	! block 49
	sw	t1, -12(sp)	! block 49
	sw	t2, -16(sp)	! block 49
	beq zero, zero, 	loop.18115
bge_else.22848:
	ret
trace_diffuse_ray_80percent.2872:
	sw	t0, -4(sp)	! block 1
	sw	t1, -8(sp)	! block 1
	sw	t2, -12(sp)	! block 1
	lw	t0, -4(sp)	! block 1
	bne	t0, zero, beq_else.22879	
	jal	zero, beq_cont.22880	
beq_else.22879:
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
beq_cont.22880:
	li	t1, 1	! block 4
	lw	t0, -4(sp)	! block 4
	bne	t0, t1, beq_else.22881	
	jal	zero, beq_cont.22882	
beq_else.22881:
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
beq_cont.22882:
	li	t1, 2	! block 7
	lw	t0, -4(sp)	! block 7
	bne	t0, t1, beq_else.22883	
	jal	zero, beq_cont.22884	
beq_else.22883:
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
beq_cont.22884:
	li	t1, 3	! block 10
	lw	t0, -4(sp)	! block 10
	bne	t0, t1, beq_else.22885	
	jal	zero, beq_cont.22886	
beq_else.22885:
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
beq_cont.22886:
	li	t1, 4	! block 13
	lw	t0, -4(sp)	! block 13
	bne	t0, t1, beq_else.22887	
	ret
beq_else.22887:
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
	bne	t0, zero, beq_else.22888	
	jal	zero, beq_cont.22889	
beq_else.22888:
	la	t0, dirvecs.2488	
	lw	t0, 0(t0)	! block 3
	sw	t0, -24(sp)	! block 3
	lw	t0, -20(sp)	! block 3
	flw	f0, 0(t0)	! block 3
	la	t0, startp_fast.2483	
	fsw	f0, 0(t0)	! block 3
	lw	t0, -20(sp)	! block 3
	flw	f0, 4(t0)	! block 3
	la	t0, startp_fast.2483	
	fsw	f0, 4(t0)	! block 3
	lw	t0, -20(sp)	! block 3
	flw	f0, 8(t0)	! block 3
	la	t0, startp_fast.2483	
	fsw	f0, 8(t0)	! block 3
	la	t0, n_objects.2462	
	lw	t0, 0(t0)	! block 3
	subi	t1, t0, 1	! block 3
	lw	t0, -20(sp)	! block 3
	subi	sp, sp, 32	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, setup_startp_constants.2765	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 32	! block 3
	lw	t0, -24(sp)	! block 3
	sw	t0, -28(sp)	! block 3
	lw	t0, -16(sp)	! block 3
	sw	t0, -32(sp)	! block 3
	lw	t0, -20(sp)	! block 3
	sw	t0, -36(sp)	! block 3
	li	t0, 118	! block 3
	sw	t0, -40(sp)	! block 3
loop.18384:
	lw	t0, -40(sp)	! block 4
	blt	t0, zero, bge_else.22890	
	lw	t0, -40(sp)	! block 5
	slli	t1, t0, 2	! block 5
	lw	t0, -28(sp)	! block 5
	add	t0, t0, t1	! block 5
	lw	t0, 0(t0)	! block 5
	lw	t1, 0(t0)	! block 5
	flw	f0, 0(t1)	! block 5
	lw	t0, -32(sp)	! block 5
	flw	f1, 0(t0)	! block 5
	fmul	f0, f0, f1	! block 5
	flw	f1, 4(t1)	! block 5
	lw	t0, -32(sp)	! block 5
	flw	f2, 4(t0)	! block 5
	fmul	f1, f1, f2	! block 5
	fadd	f0, f0, f1	! block 5
	flw	f1, 8(t1)	! block 5
	lw	t0, -32(sp)	! block 5
	flw	f2, 8(t0)	! block 5
	fmul	f1, f1, f2	! block 5
	fadd	f1, f0, f1	! block 5
	fisneg	t0, f1	! block 5
	bne	t0, zero, beq_else.22892	
	lw	t0, -40(sp)	! block 7
	slli	t1, t0, 2	! block 7
	lw	t0, -28(sp)	! block 7
	add	t0, t0, t1	! block 7
	lw	t0, 0(t0)	! block 7
	la	tmp, l.18191	
	flw	f0, 0(tmp)	! block 7
	finv	f0, f0	! block 7
	fmul	f0, f1, f0	! block 7
	subi	sp, sp, 48	! block 7
	sw	ra, 0(sp)	! block 7
	jal	ra, trace_diffuse_ray.2860	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 48	! block 7
	jal	zero, beq_cont.22893	
beq_else.22892:
	lw	t0, -40(sp)	! block 8
	addi	t0, t0, 1	! block 8
	slli	t1, t0, 2	! block 8
	lw	t0, -28(sp)	! block 8
	add	t0, t0, t1	! block 8
	lw	t0, 0(t0)	! block 8
	la	tmp, l.18124	
	flw	f0, 0(tmp)	! block 8
	finv	f0, f0	! block 8
	fmul	f0, f1, f0	! block 8
	subi	sp, sp, 48	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, trace_diffuse_ray.2860	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 48	! block 8
beq_cont.22893:
	lw	t0, -40(sp)	! block 9
	subi	t2, t0, 2	! block 9
	lw	t3, -28(sp)	! block 9
	lw	t0, -32(sp)	! block 9
	lw	t1, -36(sp)	! block 9
	sw	t3, -28(sp)	! block 9
	sw	t0, -32(sp)	! block 9
	sw	t1, -36(sp)	! block 9
	sw	t2, -40(sp)	! block 9
	beq zero, zero, 	loop.18384
	jal	zero, bge_cont.22891	
bge_else.22890:
bge_cont.22891:
beq_cont.22889:
	li	t1, 1	! block 12
	lw	t0, -12(sp)	! block 12
	bne	t0, t1, beq_else.22894	
	jal	zero, beq_cont.22895	
beq_else.22894:
	la	t0, dirvecs.2488	
	lw	t0, 4(t0)	! block 14
	sw	t0, -44(sp)	! block 14
	lw	t0, -20(sp)	! block 14
	flw	f0, 0(t0)	! block 14
	la	t0, startp_fast.2483	
	fsw	f0, 0(t0)	! block 14
	lw	t0, -20(sp)	! block 14
	flw	f0, 4(t0)	! block 14
	la	t0, startp_fast.2483	
	fsw	f0, 4(t0)	! block 14
	lw	t0, -20(sp)	! block 14
	flw	f0, 8(t0)	! block 14
	la	t0, startp_fast.2483	
	fsw	f0, 8(t0)	! block 14
	la	t0, n_objects.2462	
	lw	t0, 0(t0)	! block 14
	subi	t1, t0, 1	! block 14
	lw	t0, -20(sp)	! block 14
	subi	sp, sp, 48	! block 14
	sw	ra, 0(sp)	! block 14
	jal	ra, setup_startp_constants.2765	! block 14
	lw	ra, 0(sp)	! block 14
	addi	sp, sp, 48	! block 14
	lw	t0, -44(sp)	! block 14
	sw	t0, -48(sp)	! block 14
	lw	t0, -16(sp)	! block 14
	sw	t0, -52(sp)	! block 14
	lw	t0, -20(sp)	! block 14
	sw	t0, -56(sp)	! block 14
	li	t0, 118	! block 14
	sw	t0, -60(sp)	! block 14
loop.18419:
	lw	t0, -60(sp)	! block 15
	blt	t0, zero, bge_else.22896	
	lw	t0, -60(sp)	! block 16
	slli	t1, t0, 2	! block 16
	lw	t0, -48(sp)	! block 16
	add	t0, t0, t1	! block 16
	lw	t0, 0(t0)	! block 16
	lw	t1, 0(t0)	! block 16
	flw	f0, 0(t1)	! block 16
	lw	t0, -52(sp)	! block 16
	flw	f1, 0(t0)	! block 16
	fmul	f0, f0, f1	! block 16
	flw	f1, 4(t1)	! block 16
	lw	t0, -52(sp)	! block 16
	flw	f2, 4(t0)	! block 16
	fmul	f1, f1, f2	! block 16
	fadd	f0, f0, f1	! block 16
	flw	f1, 8(t1)	! block 16
	lw	t0, -52(sp)	! block 16
	flw	f2, 8(t0)	! block 16
	fmul	f1, f1, f2	! block 16
	fadd	f1, f0, f1	! block 16
	fisneg	t0, f1	! block 16
	bne	t0, zero, beq_else.22898	
	lw	t0, -60(sp)	! block 18
	slli	t1, t0, 2	! block 18
	lw	t0, -48(sp)	! block 18
	add	t0, t0, t1	! block 18
	lw	t0, 0(t0)	! block 18
	la	tmp, l.18191	
	flw	f0, 0(tmp)	! block 18
	finv	f0, f0	! block 18
	fmul	f0, f1, f0	! block 18
	subi	sp, sp, 64	! block 18
	sw	ra, 0(sp)	! block 18
	jal	ra, trace_diffuse_ray.2860	! block 18
	lw	ra, 0(sp)	! block 18
	addi	sp, sp, 64	! block 18
	jal	zero, beq_cont.22899	
beq_else.22898:
	lw	t0, -60(sp)	! block 19
	addi	t0, t0, 1	! block 19
	slli	t1, t0, 2	! block 19
	lw	t0, -48(sp)	! block 19
	add	t0, t0, t1	! block 19
	lw	t0, 0(t0)	! block 19
	la	tmp, l.18124	
	flw	f0, 0(tmp)	! block 19
	finv	f0, f0	! block 19
	fmul	f0, f1, f0	! block 19
	subi	sp, sp, 64	! block 19
	sw	ra, 0(sp)	! block 19
	jal	ra, trace_diffuse_ray.2860	! block 19
	lw	ra, 0(sp)	! block 19
	addi	sp, sp, 64	! block 19
beq_cont.22899:
	lw	t0, -60(sp)	! block 20
	subi	t2, t0, 2	! block 20
	lw	t3, -48(sp)	! block 20
	lw	t0, -52(sp)	! block 20
	lw	t1, -56(sp)	! block 20
	sw	t3, -48(sp)	! block 20
	sw	t0, -52(sp)	! block 20
	sw	t1, -56(sp)	! block 20
	sw	t2, -60(sp)	! block 20
	beq zero, zero, 	loop.18419
	jal	zero, bge_cont.22897	
bge_else.22896:
bge_cont.22897:
beq_cont.22895:
	li	t1, 2	! block 23
	lw	t0, -12(sp)	! block 23
	bne	t0, t1, beq_else.22900	
	jal	zero, beq_cont.22901	
beq_else.22900:
	la	t0, dirvecs.2488	
	lw	t0, 8(t0)	! block 25
	sw	t0, -64(sp)	! block 25
	lw	t0, -20(sp)	! block 25
	flw	f0, 0(t0)	! block 25
	la	t0, startp_fast.2483	
	fsw	f0, 0(t0)	! block 25
	lw	t0, -20(sp)	! block 25
	flw	f0, 4(t0)	! block 25
	la	t0, startp_fast.2483	
	fsw	f0, 4(t0)	! block 25
	lw	t0, -20(sp)	! block 25
	flw	f0, 8(t0)	! block 25
	la	t0, startp_fast.2483	
	fsw	f0, 8(t0)	! block 25
	la	t0, n_objects.2462	
	lw	t0, 0(t0)	! block 25
	subi	t1, t0, 1	! block 25
	lw	t0, -20(sp)	! block 25
	subi	sp, sp, 72	! block 25
	sw	ra, 0(sp)	! block 25
	jal	ra, setup_startp_constants.2765	! block 25
	lw	ra, 0(sp)	! block 25
	addi	sp, sp, 72	! block 25
	lw	t0, -64(sp)	! block 25
	sw	t0, -68(sp)	! block 25
	lw	t0, -16(sp)	! block 25
	sw	t0, -72(sp)	! block 25
	lw	t0, -20(sp)	! block 25
	sw	t0, -76(sp)	! block 25
	li	t0, 118	! block 25
	sw	t0, -80(sp)	! block 25
loop.18454:
	lw	t0, -80(sp)	! block 26
	blt	t0, zero, bge_else.22902	
	lw	t0, -80(sp)	! block 27
	slli	t1, t0, 2	! block 27
	lw	t0, -68(sp)	! block 27
	add	t0, t0, t1	! block 27
	lw	t0, 0(t0)	! block 27
	lw	t1, 0(t0)	! block 27
	flw	f0, 0(t1)	! block 27
	lw	t0, -72(sp)	! block 27
	flw	f1, 0(t0)	! block 27
	fmul	f0, f0, f1	! block 27
	flw	f1, 4(t1)	! block 27
	lw	t0, -72(sp)	! block 27
	flw	f2, 4(t0)	! block 27
	fmul	f1, f1, f2	! block 27
	fadd	f0, f0, f1	! block 27
	flw	f1, 8(t1)	! block 27
	lw	t0, -72(sp)	! block 27
	flw	f2, 8(t0)	! block 27
	fmul	f1, f1, f2	! block 27
	fadd	f1, f0, f1	! block 27
	fisneg	t0, f1	! block 27
	bne	t0, zero, beq_else.22904	
	lw	t0, -80(sp)	! block 29
	slli	t1, t0, 2	! block 29
	lw	t0, -68(sp)	! block 29
	add	t0, t0, t1	! block 29
	lw	t0, 0(t0)	! block 29
	la	tmp, l.18191	
	flw	f0, 0(tmp)	! block 29
	finv	f0, f0	! block 29
	fmul	f0, f1, f0	! block 29
	subi	sp, sp, 88	! block 29
	sw	ra, 0(sp)	! block 29
	jal	ra, trace_diffuse_ray.2860	! block 29
	lw	ra, 0(sp)	! block 29
	addi	sp, sp, 88	! block 29
	jal	zero, beq_cont.22905	
beq_else.22904:
	lw	t0, -80(sp)	! block 30
	addi	t0, t0, 1	! block 30
	slli	t1, t0, 2	! block 30
	lw	t0, -68(sp)	! block 30
	add	t0, t0, t1	! block 30
	lw	t0, 0(t0)	! block 30
	la	tmp, l.18124	
	flw	f0, 0(tmp)	! block 30
	finv	f0, f0	! block 30
	fmul	f0, f1, f0	! block 30
	subi	sp, sp, 88	! block 30
	sw	ra, 0(sp)	! block 30
	jal	ra, trace_diffuse_ray.2860	! block 30
	lw	ra, 0(sp)	! block 30
	addi	sp, sp, 88	! block 30
beq_cont.22905:
	lw	t0, -80(sp)	! block 31
	subi	t2, t0, 2	! block 31
	lw	t3, -68(sp)	! block 31
	lw	t0, -72(sp)	! block 31
	lw	t1, -76(sp)	! block 31
	sw	t3, -68(sp)	! block 31
	sw	t0, -72(sp)	! block 31
	sw	t1, -76(sp)	! block 31
	sw	t2, -80(sp)	! block 31
	beq zero, zero, 	loop.18454
	jal	zero, bge_cont.22903	
bge_else.22902:
bge_cont.22903:
beq_cont.22901:
	li	t1, 3	! block 34
	lw	t0, -12(sp)	! block 34
	bne	t0, t1, beq_else.22906	
	jal	zero, beq_cont.22907	
beq_else.22906:
	la	t0, dirvecs.2488	
	lw	t0, 12(t0)	! block 36
	sw	t0, -84(sp)	! block 36
	lw	t0, -20(sp)	! block 36
	flw	f0, 0(t0)	! block 36
	la	t0, startp_fast.2483	
	fsw	f0, 0(t0)	! block 36
	lw	t0, -20(sp)	! block 36
	flw	f0, 4(t0)	! block 36
	la	t0, startp_fast.2483	
	fsw	f0, 4(t0)	! block 36
	lw	t0, -20(sp)	! block 36
	flw	f0, 8(t0)	! block 36
	la	t0, startp_fast.2483	
	fsw	f0, 8(t0)	! block 36
	la	t0, n_objects.2462	
	lw	t0, 0(t0)	! block 36
	subi	t1, t0, 1	! block 36
	lw	t0, -20(sp)	! block 36
	subi	sp, sp, 88	! block 36
	sw	ra, 0(sp)	! block 36
	jal	ra, setup_startp_constants.2765	! block 36
	lw	ra, 0(sp)	! block 36
	addi	sp, sp, 88	! block 36
	lw	t0, -84(sp)	! block 36
	sw	t0, -88(sp)	! block 36
	lw	t0, -16(sp)	! block 36
	sw	t0, -92(sp)	! block 36
	lw	t0, -20(sp)	! block 36
	sw	t0, -96(sp)	! block 36
	li	t0, 118	! block 36
	sw	t0, -100(sp)	! block 36
loop.18489:
	lw	t0, -100(sp)	! block 37
	blt	t0, zero, bge_else.22908	
	lw	t0, -100(sp)	! block 38
	slli	t1, t0, 2	! block 38
	lw	t0, -88(sp)	! block 38
	add	t0, t0, t1	! block 38
	lw	t0, 0(t0)	! block 38
	lw	t1, 0(t0)	! block 38
	flw	f0, 0(t1)	! block 38
	lw	t0, -92(sp)	! block 38
	flw	f1, 0(t0)	! block 38
	fmul	f0, f0, f1	! block 38
	flw	f1, 4(t1)	! block 38
	lw	t0, -92(sp)	! block 38
	flw	f2, 4(t0)	! block 38
	fmul	f1, f1, f2	! block 38
	fadd	f0, f0, f1	! block 38
	flw	f1, 8(t1)	! block 38
	lw	t0, -92(sp)	! block 38
	flw	f2, 8(t0)	! block 38
	fmul	f1, f1, f2	! block 38
	fadd	f1, f0, f1	! block 38
	fisneg	t0, f1	! block 38
	bne	t0, zero, beq_else.22910	
	lw	t0, -100(sp)	! block 40
	slli	t1, t0, 2	! block 40
	lw	t0, -88(sp)	! block 40
	add	t0, t0, t1	! block 40
	lw	t0, 0(t0)	! block 40
	la	tmp, l.18191	
	flw	f0, 0(tmp)	! block 40
	finv	f0, f0	! block 40
	fmul	f0, f1, f0	! block 40
	subi	sp, sp, 104	! block 40
	sw	ra, 0(sp)	! block 40
	jal	ra, trace_diffuse_ray.2860	! block 40
	lw	ra, 0(sp)	! block 40
	addi	sp, sp, 104	! block 40
	jal	zero, beq_cont.22911	
beq_else.22910:
	lw	t0, -100(sp)	! block 41
	addi	t0, t0, 1	! block 41
	slli	t1, t0, 2	! block 41
	lw	t0, -88(sp)	! block 41
	add	t0, t0, t1	! block 41
	lw	t0, 0(t0)	! block 41
	la	tmp, l.18124	
	flw	f0, 0(tmp)	! block 41
	finv	f0, f0	! block 41
	fmul	f0, f1, f0	! block 41
	subi	sp, sp, 104	! block 41
	sw	ra, 0(sp)	! block 41
	jal	ra, trace_diffuse_ray.2860	! block 41
	lw	ra, 0(sp)	! block 41
	addi	sp, sp, 104	! block 41
beq_cont.22911:
	lw	t0, -100(sp)	! block 42
	subi	t2, t0, 2	! block 42
	lw	t3, -88(sp)	! block 42
	lw	t0, -92(sp)	! block 42
	lw	t1, -96(sp)	! block 42
	sw	t3, -88(sp)	! block 42
	sw	t0, -92(sp)	! block 42
	sw	t1, -96(sp)	! block 42
	sw	t2, -100(sp)	! block 42
	beq zero, zero, 	loop.18489
	jal	zero, bge_cont.22909	
bge_else.22908:
bge_cont.22909:
beq_cont.22907:
	li	t1, 4	! block 45
	lw	t0, -12(sp)	! block 45
	bne	t0, t1, beq_else.22912	
	jal	zero, beq_cont.22913	
beq_else.22912:
	la	t0, dirvecs.2488	
	lw	t0, 16(t0)	! block 47
	sw	t0, -104(sp)	! block 47
	lw	t0, -20(sp)	! block 47
	flw	f0, 0(t0)	! block 47
	la	t0, startp_fast.2483	
	fsw	f0, 0(t0)	! block 47
	lw	t0, -20(sp)	! block 47
	flw	f0, 4(t0)	! block 47
	la	t0, startp_fast.2483	
	fsw	f0, 4(t0)	! block 47
	lw	t0, -20(sp)	! block 47
	flw	f0, 8(t0)	! block 47
	la	t0, startp_fast.2483	
	fsw	f0, 8(t0)	! block 47
	la	t0, n_objects.2462	
	lw	t0, 0(t0)	! block 47
	subi	t1, t0, 1	! block 47
	lw	t0, -20(sp)	! block 47
	subi	sp, sp, 112	! block 47
	sw	ra, 0(sp)	! block 47
	jal	ra, setup_startp_constants.2765	! block 47
	lw	ra, 0(sp)	! block 47
	addi	sp, sp, 112	! block 47
	lw	t0, -104(sp)	! block 47
	sw	t0, -108(sp)	! block 47
	lw	t0, -16(sp)	! block 47
	sw	t0, -112(sp)	! block 47
	lw	t0, -20(sp)	! block 47
	sw	t0, -116(sp)	! block 47
	li	t0, 118	! block 47
	sw	t0, -120(sp)	! block 47
loop.18524:
	lw	t0, -120(sp)	! block 48
	blt	t0, zero, bge_else.22914	
	lw	t0, -120(sp)	! block 49
	slli	t1, t0, 2	! block 49
	lw	t0, -108(sp)	! block 49
	add	t0, t0, t1	! block 49
	lw	t0, 0(t0)	! block 49
	lw	t1, 0(t0)	! block 49
	flw	f0, 0(t1)	! block 49
	lw	t0, -112(sp)	! block 49
	flw	f1, 0(t0)	! block 49
	fmul	f0, f0, f1	! block 49
	flw	f1, 4(t1)	! block 49
	lw	t0, -112(sp)	! block 49
	flw	f2, 4(t0)	! block 49
	fmul	f1, f1, f2	! block 49
	fadd	f0, f0, f1	! block 49
	flw	f1, 8(t1)	! block 49
	lw	t0, -112(sp)	! block 49
	flw	f2, 8(t0)	! block 49
	fmul	f1, f1, f2	! block 49
	fadd	f1, f0, f1	! block 49
	fisneg	t0, f1	! block 49
	bne	t0, zero, beq_else.22916	
	lw	t0, -120(sp)	! block 51
	slli	t1, t0, 2	! block 51
	lw	t0, -108(sp)	! block 51
	add	t0, t0, t1	! block 51
	lw	t0, 0(t0)	! block 51
	la	tmp, l.18191	
	flw	f0, 0(tmp)	! block 51
	finv	f0, f0	! block 51
	fmul	f0, f1, f0	! block 51
	subi	sp, sp, 128	! block 51
	sw	ra, 0(sp)	! block 51
	jal	ra, trace_diffuse_ray.2860	! block 51
	lw	ra, 0(sp)	! block 51
	addi	sp, sp, 128	! block 51
	jal	zero, beq_cont.22917	
beq_else.22916:
	lw	t0, -120(sp)	! block 52
	addi	t0, t0, 1	! block 52
	slli	t1, t0, 2	! block 52
	lw	t0, -108(sp)	! block 52
	add	t0, t0, t1	! block 52
	lw	t0, 0(t0)	! block 52
	la	tmp, l.18124	
	flw	f0, 0(tmp)	! block 52
	finv	f0, f0	! block 52
	fmul	f0, f1, f0	! block 52
	subi	sp, sp, 128	! block 52
	sw	ra, 0(sp)	! block 52
	jal	ra, trace_diffuse_ray.2860	! block 52
	lw	ra, 0(sp)	! block 52
	addi	sp, sp, 128	! block 52
beq_cont.22917:
	lw	t0, -120(sp)	! block 53
	subi	t2, t0, 2	! block 53
	lw	t3, -108(sp)	! block 53
	lw	t0, -112(sp)	! block 53
	lw	t1, -116(sp)	! block 53
	sw	t3, -108(sp)	! block 53
	sw	t0, -112(sp)	! block 53
	sw	t1, -116(sp)	! block 53
	sw	t2, -120(sp)	! block 53
	beq zero, zero, 	loop.18524
	jal	zero, bge_cont.22915	
bge_else.22914:
bge_cont.22915:
beq_cont.22913:
	lw	t0, -4(sp)	! block 56
	slli	t1, t0, 2	! block 56
	lw	t0, -8(sp)	! block 56
	add	t0, t0, t1	! block 56
	lw	t1, 0(t0)	! block 56
	la	t0, rgb.2478	
	flw	f0, 0(t0)	! block 56
	flw	f1, 0(t1)	! block 56
	la	t0, diffuse_ray.2477	
	flw	f2, 0(t0)	! block 56
	fmul	f1, f1, f2	! block 56
	fadd	f0, f0, f1	! block 56
	la	t0, rgb.2478	
	fsw	f0, 0(t0)	! block 56
	la	t0, rgb.2478	
	flw	f0, 4(t0)	! block 56
	flw	f1, 4(t1)	! block 56
	la	t0, diffuse_ray.2477	
	flw	f2, 4(t0)	! block 56
	fmul	f1, f1, f2	! block 56
	fadd	f0, f0, f1	! block 56
	la	t0, rgb.2478	
	fsw	f0, 4(t0)	! block 56
	la	t0, rgb.2478	
	flw	f0, 8(t0)	! block 56
	flw	f1, 8(t1)	! block 56
	la	t0, diffuse_ray.2477	
	flw	f2, 8(t0)	! block 56
	fmul	f1, f1, f2	! block 56
	fadd	f0, f0, f1	! block 56
	la	t0, rgb.2478	
	fsw	f0, 8(t0)	! block 56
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
loop.18668:
	lw	t0, -8(sp)	! block 2
	blt	t0, zero, bge_else.22918	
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
	flw	f0, 0(t0)	! block 3
	fsqr	f0, f0	! block 3
	la	t0, ptrace_dirvec.2487	
	flw	f1, 4(t0)	! block 3
	fsqr	f1, f1	! block 3
	fadd	f0, f0, f1	! block 3
	la	t0, ptrace_dirvec.2487	
	flw	f1, 8(t0)	! block 3
	fsqr	f1, f1	! block 3
	fadd	f0, f0, f1	! block 3
	fsqrt	f1, f0	! block 3
	fiszero	t0, f1	! block 3
	bne	t0, zero, beq_else.22919	
	la	tmp, l.16402	
	flw	f0, 0(tmp)	! block 5
	finv	f1, f1	! block 5
	fmul	f1, f0, f1	! block 5
	jal	zero, beq_cont.22920	
beq_else.22919:
	la	tmp, l.16402	
	flw	f1, 0(tmp)	! block 6
beq_cont.22920:
	la	t0, ptrace_dirvec.2487	
	flw	f0, 0(t0)	! block 7
	fmul	f0, f0, f1	! block 7
	la	t0, ptrace_dirvec.2487	
	fsw	f0, 0(t0)	! block 7
	la	t0, ptrace_dirvec.2487	
	flw	f0, 4(t0)	! block 7
	fmul	f0, f0, f1	! block 7
	la	t0, ptrace_dirvec.2487	
	fsw	f0, 4(t0)	! block 7
	la	t0, ptrace_dirvec.2487	
	flw	f0, 8(t0)	! block 7
	fmul	f0, f0, f1	! block 7
	la	t0, ptrace_dirvec.2487	
	fsw	f0, 8(t0)	! block 7
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 7
	la	t0, rgb.2478	
	fsw	f0, 0(t0)	! block 7
	la	t0, rgb.2478	
	fsw	f0, 4(t0)	! block 7
	la	t0, rgb.2478	
	fsw	f0, 8(t0)	! block 7
	la	t0, viewpoint.2465	
	flw	f0, 0(t0)	! block 7
	la	t0, startp.2482	
	fsw	f0, 0(t0)	! block 7
	la	t0, viewpoint.2465	
	flw	f0, 4(t0)	! block 7
	la	t0, startp.2482	
	fsw	f0, 4(t0)	! block 7
	la	t0, viewpoint.2465	
	flw	f0, 8(t0)	! block 7
	la	t0, startp.2482	
	fsw	f0, 8(t0)	! block 7
	la	tmp, l.16402	
	flw	f0, 0(tmp)	! block 7
	lw	t0, -8(sp)	! block 7
	slli	t1, t0, 2	! block 7
	lw	t0, -4(sp)	! block 7
	add	t0, t0, t1	! block 7
	lw	t2, 0(t0)	! block 7
	la	tmp, l.16469	
	flw	f1, 0(tmp)	! block 7
	la	t1, ptrace_dirvec.2487	
	mv	t0, zero	! block 7
	subi	sp, sp, 32	! block 7
	sw	ra, 0(sp)	! block 7
	jal	ra, trace_ray.2854	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 32	! block 7
	lw	t0, -8(sp)	! block 7
	slli	t1, t0, 2	! block 7
	lw	t0, -4(sp)	! block 7
	add	t0, t0, t1	! block 7
	lw	t0, 0(t0)	! block 7
	lw	t1, 0(t0)	! block 7
	la	t0, rgb.2478	
	flw	f0, 0(t0)	! block 7
	fsw	f0, 0(t1)	! block 7
	la	t0, rgb.2478	
	flw	f0, 4(t0)	! block 7
	fsw	f0, 4(t1)	! block 7
	la	t0, rgb.2478	
	flw	f0, 8(t0)	! block 7
	fsw	f0, 8(t1)	! block 7
	lw	t0, -8(sp)	! block 7
	slli	t1, t0, 2	! block 7
	lw	t0, -4(sp)	! block 7
	add	t0, t0, t1	! block 7
	lw	t0, 0(t0)	! block 7
	lw	t1, 24(t0)	! block 7
	lw	t0, -12(sp)	! block 7
	sw	t0, 0(t1)	! block 7
	lw	t0, -8(sp)	! block 7
	slli	t1, t0, 2	! block 7
	lw	t0, -4(sp)	! block 7
	add	t0, t0, t1	! block 7
	lw	t0, 0(t0)	! block 7
	sw	t0, -28(sp)	! block 7
	li	t0, 0	! block 7
	sw	t0, -32(sp)	! block 7
loop.18742:
	li	t1, 4	! block 8
	lw	t0, -32(sp)	! block 8
	blt	t1, t0, bge_else.22921	
	lw	t0, -28(sp)	! block 9
	lw	t1, 8(t0)	! block 9
	lw	t0, -32(sp)	! block 9
	slli	t0, t0, 2	! block 9
	add	t0, t1, t0	! block 9
	lw	t0, 0(t0)	! block 9
	blt	t0, zero, bge_else.22923	
	lw	t0, -28(sp)	! block 11
	lw	t1, 12(t0)	! block 11
	lw	t0, -32(sp)	! block 11
	slli	t0, t0, 2	! block 11
	add	t0, t1, t0	! block 11
	lw	t0, 0(t0)	! block 11
	bne	t0, zero, beq_else.22925	
	jal	zero, beq_cont.22926	
beq_else.22925:
	lw	t0, -28(sp)	! block 14
	lw	t0, 24(t0)	! block 14
	lw	t0, 0(t0)	! block 14
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 14
	la	t1, diffuse_ray.2477	
	fsw	f0, 0(t1)	! block 14
	la	t1, diffuse_ray.2477	
	fsw	f0, 4(t1)	! block 14
	la	t1, diffuse_ray.2477	
	fsw	f0, 8(t1)	! block 14
	lw	t1, -28(sp)	! block 14
	lw	t2, 28(t1)	! block 14
	lw	t1, -28(sp)	! block 14
	lw	t1, 4(t1)	! block 14
	la	t3, dirvecs.2488	
	slli	t0, t0, 2	! block 14
	add	t0, t3, t0	! block 14
	lw	t0, 0(t0)	! block 14
	sw	t0, -36(sp)	! block 14
	lw	t0, -32(sp)	! block 14
	slli	t0, t0, 2	! block 14
	add	t0, t2, t0	! block 14
	lw	t0, 0(t0)	! block 14
	sw	t0, -40(sp)	! block 14
	lw	t0, -32(sp)	! block 14
	slli	t0, t0, 2	! block 14
	add	t0, t1, t0	! block 14
	lw	t0, 0(t0)	! block 14
	sw	t0, -44(sp)	! block 14
	lw	t0, -44(sp)	! block 14
	flw	f0, 0(t0)	! block 14
	la	t0, startp_fast.2483	
	fsw	f0, 0(t0)	! block 14
	lw	t0, -44(sp)	! block 14
	flw	f0, 4(t0)	! block 14
	la	t0, startp_fast.2483	
	fsw	f0, 4(t0)	! block 14
	lw	t0, -44(sp)	! block 14
	flw	f0, 8(t0)	! block 14
	la	t0, startp_fast.2483	
	fsw	f0, 8(t0)	! block 14
	la	t0, n_objects.2462	
	lw	t0, 0(t0)	! block 14
	subi	t1, t0, 1	! block 14
	lw	t0, -44(sp)	! block 14
	subi	sp, sp, 48	! block 14
	sw	ra, 0(sp)	! block 14
	jal	ra, setup_startp_constants.2765	! block 14
	lw	ra, 0(sp)	! block 14
	addi	sp, sp, 48	! block 14
	lw	t0, -36(sp)	! block 14
	sw	t0, -48(sp)	! block 14
	lw	t0, -40(sp)	! block 14
	sw	t0, -52(sp)	! block 14
	lw	t0, -44(sp)	! block 14
	sw	t0, -56(sp)	! block 14
	li	t0, 118	! block 14
	sw	t0, -60(sp)	! block 14
loop.18769:
	lw	t0, -60(sp)	! block 15
	blt	t0, zero, bge_else.22927	
	lw	t0, -60(sp)	! block 16
	slli	t1, t0, 2	! block 16
	lw	t0, -48(sp)	! block 16
	add	t0, t0, t1	! block 16
	lw	t0, 0(t0)	! block 16
	lw	t1, 0(t0)	! block 16
	flw	f0, 0(t1)	! block 16
	lw	t0, -52(sp)	! block 16
	flw	f1, 0(t0)	! block 16
	fmul	f0, f0, f1	! block 16
	flw	f1, 4(t1)	! block 16
	lw	t0, -52(sp)	! block 16
	flw	f2, 4(t0)	! block 16
	fmul	f1, f1, f2	! block 16
	fadd	f0, f0, f1	! block 16
	flw	f1, 8(t1)	! block 16
	lw	t0, -52(sp)	! block 16
	flw	f2, 8(t0)	! block 16
	fmul	f1, f1, f2	! block 16
	fadd	f1, f0, f1	! block 16
	fisneg	t0, f1	! block 16
	bne	t0, zero, beq_else.22929	
	lw	t0, -60(sp)	! block 18
	slli	t1, t0, 2	! block 18
	lw	t0, -48(sp)	! block 18
	add	t0, t0, t1	! block 18
	lw	t0, 0(t0)	! block 18
	la	tmp, l.18191	
	flw	f0, 0(tmp)	! block 18
	finv	f0, f0	! block 18
	fmul	f0, f1, f0	! block 18
	subi	sp, sp, 64	! block 18
	sw	ra, 0(sp)	! block 18
	jal	ra, trace_diffuse_ray.2860	! block 18
	lw	ra, 0(sp)	! block 18
	addi	sp, sp, 64	! block 18
	jal	zero, beq_cont.22930	
beq_else.22929:
	lw	t0, -60(sp)	! block 19
	addi	t0, t0, 1	! block 19
	slli	t1, t0, 2	! block 19
	lw	t0, -48(sp)	! block 19
	add	t0, t0, t1	! block 19
	lw	t0, 0(t0)	! block 19
	la	tmp, l.18124	
	flw	f0, 0(tmp)	! block 19
	finv	f0, f0	! block 19
	fmul	f0, f1, f0	! block 19
	subi	sp, sp, 64	! block 19
	sw	ra, 0(sp)	! block 19
	jal	ra, trace_diffuse_ray.2860	! block 19
	lw	ra, 0(sp)	! block 19
	addi	sp, sp, 64	! block 19
beq_cont.22930:
	lw	t0, -60(sp)	! block 20
	subi	t2, t0, 2	! block 20
	lw	t3, -48(sp)	! block 20
	lw	t0, -52(sp)	! block 20
	lw	t1, -56(sp)	! block 20
	sw	t3, -48(sp)	! block 20
	sw	t0, -52(sp)	! block 20
	sw	t1, -56(sp)	! block 20
	sw	t2, -60(sp)	! block 20
	beq zero, zero, 	loop.18769
	jal	zero, bge_cont.22928	
bge_else.22927:
bge_cont.22928:
	lw	t0, -28(sp)	! block 22
	lw	t1, 20(t0)	! block 22
	lw	t0, -32(sp)	! block 22
	slli	t0, t0, 2	! block 22
	add	t0, t1, t0	! block 22
	lw	t1, 0(t0)	! block 22
	la	t0, diffuse_ray.2477	
	flw	f0, 0(t0)	! block 22
	fsw	f0, 0(t1)	! block 22
	la	t0, diffuse_ray.2477	
	flw	f0, 4(t0)	! block 22
	fsw	f0, 4(t1)	! block 22
	la	t0, diffuse_ray.2477	
	flw	f0, 8(t0)	! block 22
	fsw	f0, 8(t1)	! block 22
beq_cont.22926:
	lw	t0, -32(sp)	! block 23
	addi	t0, t0, 1	! block 23
	lw	t1, -28(sp)	! block 23
	sw	t1, -28(sp)	! block 23
	sw	t0, -32(sp)	! block 23
	beq zero, zero, 	loop.18742
	jal	zero, bge_cont.22924	
bge_else.22923:
bge_cont.22924:
	jal	zero, bge_cont.22922	
bge_else.22921:
bge_cont.22922:
	lw	t0, -8(sp)	! block 26
	subi	t1, t0, 1	! block 26
	lw	t0, -12(sp)	! block 26
	addi	t2, t0, 1	! block 26
	li	t0, 5	! block 26
	blt	t2, t0, bge_else.22931	
	subi	t2, t2, 5	! block 27
	jal	zero, bge_cont.22932	
bge_else.22931:
bge_cont.22932:
	lw	t0, -4(sp)	! block 29
	flw	f0, -16(sp)	! block 29
	flw	f1, -20(sp)	! block 29
	flw	f2, -24(sp)	! block 29
	sw	t0, -4(sp)	! block 29
	sw	t1, -8(sp)	! block 29
	sw	t2, -12(sp)	! block 29
	fsw	f0, -16(sp)	! block 29
	fsw	f1, -20(sp)	! block 29
	fsw	f2, -24(sp)	! block 29
	beq zero, zero, 	loop.18668
bge_else.22918:
	ret
scan_pixel.2930:
	sw	t0, -4(sp)	! block 1
	mv	t6, t1	! block 1
	mv	t1, t3	! block 1
	lw	t0, -4(sp)	! block 1
	sw	t0, -8(sp)	! block 1
	sw	t6, -12(sp)	! block 1
	sw	t2, -16(sp)	! block 1
	sw	t1, -20(sp)	! block 1
	sw	t4, -24(sp)	! block 1
	sw	t5, -28(sp)	! block 1
loop.18807:
	la	t0, image_size.2479	
	lw	t1, 0(t0)	! block 2
	lw	t0, -8(sp)	! block 2
	blt	t0, t1, bge_else.22933	
	ret
bge_else.22933:
	lw	t0, -8(sp)	! block 4
	slli	t1, t0, 2	! block 4
	lw	t0, -20(sp)	! block 4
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
	lw	t0, -12(sp)	! block 4
	addi	t0, t0, 1	! block 4
	blt	t0, t1, bge_else.22934	
	li	t0, 0	! block 5
	jal	zero, bge_cont.22935	
bge_else.22934:
	lw	t0, -12(sp)	! block 6
	blt	zero, t0, bge_else.22936	
	li	t0, 0	! block 7
	jal	zero, bge_cont.22937	
bge_else.22936:
	la	t0, image_size.2479	
	lw	t1, 0(t0)	! block 8
	lw	t0, -8(sp)	! block 8
	addi	t0, t0, 1	! block 8
	blt	t0, t1, bge_else.22938	
	li	t0, 0	! block 9
	jal	zero, bge_cont.22939	
bge_else.22938:
	lw	t0, -8(sp)	! block 10
	blt	zero, t0, bge_else.22940	
	li	t0, 0	! block 11
	jal	zero, bge_cont.22941	
bge_else.22940:
	li	t0, 1	! block 12
bge_cont.22941:
bge_cont.22939:
bge_cont.22937:
bge_cont.22935:
	bne	t0, zero, beq_else.22942	
	lw	t0, -8(sp)	! block 17
	slli	t1, t0, 2	! block 17
	lw	t0, -20(sp)	! block 17
	add	t0, t0, t1	! block 17
	lw	t0, 0(t0)	! block 17
	sw	t0, -32(sp)	! block 17
	li	t0, 0	! block 17
	sw	t0, -36(sp)	! block 17
loop.18892:
	li	t1, 4	! block 19
	lw	t0, -36(sp)	! block 19
	blt	t1, t0, bge_else.22944	
	lw	t0, -32(sp)	! block 20
	lw	t1, 8(t0)	! block 20
	lw	t0, -36(sp)	! block 20
	slli	t0, t0, 2	! block 20
	add	t0, t1, t0	! block 20
	lw	t0, 0(t0)	! block 20
	blt	t0, zero, bge_else.22946	
	lw	t0, -32(sp)	! block 22
	lw	t1, 12(t0)	! block 22
	lw	t0, -36(sp)	! block 22
	slli	t0, t0, 2	! block 22
	add	t0, t1, t0	! block 22
	lw	t0, 0(t0)	! block 22
	bne	t0, zero, beq_else.22948	
	jal	zero, beq_cont.22949	
beq_else.22948:
	lw	t0, -32(sp)	! block 25
	lw	t1, -36(sp)	! block 25
	subi	sp, sp, 40	! block 25
	sw	ra, 0(sp)	! block 25
	jal	ra, calc_diffuse_using_1point.2876	! block 25
	lw	ra, 0(sp)	! block 25
	addi	sp, sp, 40	! block 25
beq_cont.22949:
	lw	t0, -36(sp)	! block 26
	addi	t0, t0, 1	! block 26
	lw	t1, -32(sp)	! block 26
	sw	t1, -32(sp)	! block 26
	sw	t0, -36(sp)	! block 26
	beq zero, zero, 	loop.18892
	jal	zero, bge_cont.22947	
bge_else.22946:
bge_cont.22947:
	jal	zero, bge_cont.22945	
bge_else.22944:
bge_cont.22945:
	jal	zero, beq_cont.22943	
beq_else.22942:
	lw	t0, -8(sp)	! block 18
	sw	t0, -40(sp)	! block 18
	lw	t0, -12(sp)	! block 18
	sw	t0, -44(sp)	! block 18
	lw	t0, -16(sp)	! block 18
	sw	t0, -48(sp)	! block 18
	lw	t0, -20(sp)	! block 18
	sw	t0, -52(sp)	! block 18
	lw	t0, -24(sp)	! block 18
	sw	t0, -56(sp)	! block 18
	li	t0, 0	! block 18
	sw	t0, -60(sp)	! block 18
loop.18824:
	lw	t0, -40(sp)	! block 30
	slli	t1, t0, 2	! block 30
	lw	t0, -52(sp)	! block 30
	add	t0, t0, t1	! block 30
	lw	t3, 0(t0)	! block 30
	li	t0, 4	! block 30
	sw	t0, -64(sp)	! block 30
	lw	t1, -60(sp)	! block 30
	lw	t0, -64(sp)	! block 30
	blt	t0, t1, bge_else.22950	
	lw	t1, 8(t3)	! block 31
	lw	t0, -60(sp)	! block 31
	slli	t0, t0, 2	! block 31
	add	t0, t1, t0	! block 31
	lw	t0, 0(t0)	! block 31
	blt	t0, zero, bge_else.22952	
	lw	t1, 8(t3)	! block 33
	lw	t0, -60(sp)	! block 33
	slli	t0, t0, 2	! block 33
	add	t0, t1, t0	! block 33
	lw	t1, 0(t0)	! block 33
	lw	t0, -40(sp)	! block 33
	slli	t2, t0, 2	! block 33
	lw	t0, -48(sp)	! block 33
	add	t0, t0, t2	! block 33
	lw	t0, 0(t0)	! block 33
	lw	t2, 8(t0)	! block 33
	lw	t0, -60(sp)	! block 33
	slli	t0, t0, 2	! block 33
	add	t0, t2, t0	! block 33
	lw	t0, 0(t0)	! block 33
	bne	t0, t1, beq_else.22954	
	lw	t0, -40(sp)	! block 35
	slli	t2, t0, 2	! block 35
	lw	t0, -56(sp)	! block 35
	add	t0, t0, t2	! block 35
	lw	t0, 0(t0)	! block 35
	lw	t2, 8(t0)	! block 35
	lw	t0, -60(sp)	! block 35
	slli	t0, t0, 2	! block 35
	add	t0, t2, t0	! block 35
	lw	t0, 0(t0)	! block 35
	bne	t0, t1, beq_else.22956	
	lw	t0, -40(sp)	! block 37
	subi	t0, t0, 1	! block 37
	slli	t2, t0, 2	! block 37
	lw	t0, -52(sp)	! block 37
	add	t0, t0, t2	! block 37
	lw	t0, 0(t0)	! block 37
	lw	t2, 8(t0)	! block 37
	lw	t0, -60(sp)	! block 37
	slli	t0, t0, 2	! block 37
	add	t0, t2, t0	! block 37
	lw	t0, 0(t0)	! block 37
	bne	t0, t1, beq_else.22958	
	lw	t0, -40(sp)	! block 39
	addi	t0, t0, 1	! block 39
	slli	t2, t0, 2	! block 39
	lw	t0, -52(sp)	! block 39
	add	t0, t0, t2	! block 39
	lw	t0, 0(t0)	! block 39
	lw	t2, 8(t0)	! block 39
	lw	t0, -60(sp)	! block 39
	slli	t0, t0, 2	! block 39
	add	t0, t2, t0	! block 39
	lw	t0, 0(t0)	! block 39
	bne	t0, t1, beq_else.22960	
	li	t0, 1	! block 41
	jal	zero, beq_cont.22961	
beq_else.22960:
	li	t0, 0	! block 42
beq_cont.22961:
	jal	zero, beq_cont.22959	
beq_else.22958:
	li	t0, 0	! block 40
beq_cont.22959:
	jal	zero, beq_cont.22957	
beq_else.22956:
	li	t0, 0	! block 38
beq_cont.22957:
	jal	zero, beq_cont.22955	
beq_else.22954:
	li	t0, 0	! block 36
beq_cont.22955:
	bne	t0, zero, beq_else.22962	
	sw	t3, -68(sp)	! block 47
	lw	t0, -60(sp)	! block 47
	sw	t0, -72(sp)	! block 47
loop.18848:
	lw	t1, -72(sp)	! block 49
	lw	t0, -64(sp)	! block 49
	blt	t0, t1, bge_else.22964	
	lw	t0, -68(sp)	! block 50
	lw	t1, 8(t0)	! block 50
	lw	t0, -72(sp)	! block 50
	slli	t0, t0, 2	! block 50
	add	t0, t1, t0	! block 50
	lw	t0, 0(t0)	! block 50
	blt	t0, zero, bge_else.22966	
	lw	t0, -68(sp)	! block 52
	lw	t1, 12(t0)	! block 52
	lw	t0, -72(sp)	! block 52
	slli	t0, t0, 2	! block 52
	add	t0, t1, t0	! block 52
	lw	t0, 0(t0)	! block 52
	bne	t0, zero, beq_else.22968	
	jal	zero, beq_cont.22969	
beq_else.22968:
	lw	t0, -68(sp)	! block 55
	lw	t2, 20(t0)	! block 55
	lw	t0, -68(sp)	! block 55
	lw	t1, 28(t0)	! block 55
	lw	t0, -68(sp)	! block 55
	lw	t3, 4(t0)	! block 55
	lw	t0, -68(sp)	! block 55
	lw	t0, 16(t0)	! block 55
	sw	t0, -76(sp)	! block 55
	lw	t0, -72(sp)	! block 55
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
	lw	t0, -68(sp)	! block 55
	lw	t0, 24(t0)	! block 55
	lw	t0, 0(t0)	! block 55
	lw	t2, -72(sp)	! block 55
	slli	t2, t2, 2	! block 55
	add	t1, t1, t2	! block 55
	lw	t1, 0(t1)	! block 55
	lw	t2, -72(sp)	! block 55
	slli	t2, t2, 2	! block 55
	add	t2, t3, t2	! block 55
	lw	t2, 0(t2)	! block 55
	subi	sp, sp, 80	! block 55
	sw	ra, 0(sp)	! block 55
	jal	ra, trace_diffuse_ray_80percent.2872	! block 55
	lw	ra, 0(sp)	! block 55
	addi	sp, sp, 80	! block 55
	lw	t0, -72(sp)	! block 55
	slli	t1, t0, 2	! block 55
	lw	t0, -76(sp)	! block 55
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
beq_cont.22969:
	lw	t0, -72(sp)	! block 56
	addi	t0, t0, 1	! block 56
	lw	t1, -68(sp)	! block 56
	sw	t1, -68(sp)	! block 56
	sw	t0, -72(sp)	! block 56
	beq zero, zero, 	loop.18848
	jal	zero, bge_cont.22967	
bge_else.22966:
bge_cont.22967:
	jal	zero, bge_cont.22965	
bge_else.22964:
bge_cont.22965:
	jal	zero, beq_cont.22963	
beq_else.22962:
	lw	t1, 12(t3)	! block 48
	lw	t0, -60(sp)	! block 48
	slli	t0, t0, 2	! block 48
	add	t0, t1, t0	! block 48
	lw	t0, 0(t0)	! block 48
	bne	t0, zero, beq_else.22970	
	jal	zero, beq_cont.22971	
beq_else.22970:
	lw	t0, -40(sp)	! block 61
	lw	t1, -48(sp)	! block 61
	lw	t2, -52(sp)	! block 61
	lw	t3, -56(sp)	! block 61
	lw	t4, -60(sp)	! block 61
	subi	sp, sp, 80	! block 61
	sw	ra, 0(sp)	! block 61
	jal	ra, calc_diffuse_using_5points.2879	! block 61
	lw	ra, 0(sp)	! block 61
	addi	sp, sp, 80	! block 61
beq_cont.22971:
	lw	t0, -60(sp)	! block 62
	addi	t2, t0, 1	! block 62
	lw	t5, -40(sp)	! block 62
	lw	t4, -44(sp)	! block 62
	lw	t3, -48(sp)	! block 62
	lw	t0, -52(sp)	! block 62
	lw	t1, -56(sp)	! block 62
	sw	t5, -40(sp)	! block 62
	sw	t4, -44(sp)	! block 62
	sw	t3, -48(sp)	! block 62
	sw	t0, -52(sp)	! block 62
	sw	t1, -56(sp)	! block 62
	sw	t2, -60(sp)	! block 62
	beq zero, zero, 	loop.18824
beq_cont.22963:
	jal	zero, bge_cont.22953	
bge_else.22952:
bge_cont.22953:
	jal	zero, bge_cont.22951	
bge_else.22950:
bge_cont.22951:
beq_cont.22943:
	li	t1, 3	! block 67
	lw	t0, -28(sp)	! block 67
	bne	t0, t1, beq_else.22972	
	la	t0, rgb.2478	
	flw	f0, 0(t0)	! block 68
	ftoi	t0, f0	! block 68
	li	t1, 255	! block 68
	blt	t1, t0, bge_else.22974	
	blt	t0, zero, bge_else.22976	
	jal	zero, bge_cont.22977	
bge_else.22976:
	li	t0, 0	! block 73
bge_cont.22977:
	jal	zero, bge_cont.22975	
bge_else.22974:
	li	t0, 255	! block 71
bge_cont.22975:
	li	t1, 0	! block 75
	mv	t2, t0	! block 75
	li	t0, 0	! block 75
loop.18907:
	li	t3, 100	! block 76
	blt	t2, t3, bge_else.22978	
	addi	t1, t1, 1	! block 77
	subi	t0, t2, 100	! block 77
	mv	t2, t0	! block 77
	li	t0, 1	! block 77
	beq zero, zero, 	loop.18907
	jal	zero, bge_cont.22979	
bge_else.22978:
	blt	zero, t1, bge_else.22980	
	jal	zero, bge_cont.22981	
bge_else.22980:
	addi	t1, t1, 48	! block 80
	print_char	t1	! block 80
bge_cont.22981:
	li	t1, 0	! block 81
loop.18908:
	li	t3, 10	! block 82
	blt	t2, t3, bge_else.22982	
	addi	t1, t1, 1	! block 83
	subi	t2, t2, 10	! block 83
	beq zero, zero, 	loop.18908
	jal	zero, bge_cont.22983	
bge_else.22982:
	bne	t0, zero, beq_else.22984	
	blt	zero, t1, bge_else.22986	
	jal	zero, bge_cont.22987	
bge_else.22986:
	addi	t0, t1, 48	! block 88
	print_char	t0	! block 88
bge_cont.22987:
	jal	zero, beq_cont.22985	
beq_else.22984:
	addi	t0, t1, 48	! block 86
	print_char	t0	! block 86
beq_cont.22985:
	addi	t0, t2, 48	! block 90
	print_char	t0	! block 90
bge_cont.22983:
bge_cont.22979:
	li	t0, 32	! block 94
	print_char	t0	! block 94
	la	t0, rgb.2478	
	flw	f0, 4(t0)	! block 94
	ftoi	t0, f0	! block 94
	li	t1, 255	! block 94
	blt	t1, t0, bge_else.22988	
	blt	t0, zero, bge_else.22990	
	jal	zero, bge_cont.22991	
bge_else.22990:
	li	t0, 0	! block 98
bge_cont.22991:
	jal	zero, bge_cont.22989	
bge_else.22988:
	li	t0, 255	! block 96
bge_cont.22989:
	li	t1, 0	! block 100
	mv	t2, t0	! block 100
	li	t0, 0	! block 100
loop.18917:
	li	t3, 100	! block 101
	blt	t2, t3, bge_else.22992	
	addi	t1, t1, 1	! block 102
	subi	t0, t2, 100	! block 102
	mv	t2, t0	! block 102
	li	t0, 1	! block 102
	beq zero, zero, 	loop.18917
	jal	zero, bge_cont.22993	
bge_else.22992:
	blt	zero, t1, bge_else.22994	
	jal	zero, bge_cont.22995	
bge_else.22994:
	addi	t1, t1, 48	! block 105
	print_char	t1	! block 105
bge_cont.22995:
	li	t1, 0	! block 106
loop.18918:
	li	t3, 10	! block 107
	blt	t2, t3, bge_else.22996	
	addi	t1, t1, 1	! block 108
	subi	t2, t2, 10	! block 108
	beq zero, zero, 	loop.18918
	jal	zero, bge_cont.22997	
bge_else.22996:
	bne	t0, zero, beq_else.22998	
	blt	zero, t1, bge_else.23000	
	jal	zero, bge_cont.23001	
bge_else.23000:
	addi	t0, t1, 48	! block 113
	print_char	t0	! block 113
bge_cont.23001:
	jal	zero, beq_cont.22999	
beq_else.22998:
	addi	t0, t1, 48	! block 111
	print_char	t0	! block 111
beq_cont.22999:
	addi	t0, t2, 48	! block 115
	print_char	t0	! block 115
bge_cont.22997:
bge_cont.22993:
	li	t0, 32	! block 119
	print_char	t0	! block 119
	la	t0, rgb.2478	
	flw	f0, 8(t0)	! block 119
	ftoi	t0, f0	! block 119
	li	t1, 255	! block 119
	blt	t1, t0, bge_else.23002	
	blt	t0, zero, bge_else.23004	
	jal	zero, bge_cont.23005	
bge_else.23004:
	li	t0, 0	! block 123
bge_cont.23005:
	jal	zero, bge_cont.23003	
bge_else.23002:
	li	t0, 255	! block 121
bge_cont.23003:
	li	t1, 0	! block 125
	mv	t2, t0	! block 125
	li	t0, 0	! block 125
loop.18927:
	li	t3, 100	! block 126
	blt	t2, t3, bge_else.23006	
	addi	t1, t1, 1	! block 127
	subi	t0, t2, 100	! block 127
	mv	t2, t0	! block 127
	li	t0, 1	! block 127
	beq zero, zero, 	loop.18927
	jal	zero, bge_cont.23007	
bge_else.23006:
	blt	zero, t1, bge_else.23008	
	jal	zero, bge_cont.23009	
bge_else.23008:
	addi	t1, t1, 48	! block 130
	print_char	t1	! block 130
bge_cont.23009:
	li	t1, 0	! block 131
loop.18928:
	li	t3, 10	! block 132
	blt	t2, t3, bge_else.23010	
	addi	t1, t1, 1	! block 133
	subi	t2, t2, 10	! block 133
	beq zero, zero, 	loop.18928
	jal	zero, bge_cont.23011	
bge_else.23010:
	bne	t0, zero, beq_else.23012	
	blt	zero, t1, bge_else.23014	
	jal	zero, bge_cont.23015	
bge_else.23014:
	addi	t0, t1, 48	! block 138
	print_char	t0	! block 138
bge_cont.23015:
	jal	zero, beq_cont.23013	
beq_else.23012:
	addi	t0, t1, 48	! block 136
	print_char	t0	! block 136
beq_cont.23013:
	addi	t0, t2, 48	! block 140
	print_char	t0	! block 140
bge_cont.23011:
bge_cont.23007:
	li	t0, 10	! block 144
	print_char	t0	! block 144
	jal	zero, beq_cont.22973	
beq_else.22972:
	la	t0, rgb.2478	
	flw	f0, 0(t0)	! block 69
	ftoi	t0, f0	! block 69
	li	t1, 255	! block 69
	blt	t1, t0, bge_else.23016	
	blt	t0, zero, bge_else.23018	
	jal	zero, bge_cont.23019	
bge_else.23018:
	li	t0, 0	! block 148
bge_cont.23019:
	jal	zero, bge_cont.23017	
bge_else.23016:
	li	t0, 255	! block 146
bge_cont.23017:
	print_char	t0	! block 150
	la	t0, rgb.2478	
	flw	f0, 4(t0)	! block 150
	ftoi	t0, f0	! block 150
	li	t1, 255	! block 150
	blt	t1, t0, bge_else.23020	
	blt	t0, zero, bge_else.23022	
	jal	zero, bge_cont.23023	
bge_else.23022:
	li	t0, 0	! block 154
bge_cont.23023:
	jal	zero, bge_cont.23021	
bge_else.23020:
	li	t0, 255	! block 152
bge_cont.23021:
	print_char	t0	! block 156
	la	t0, rgb.2478	
	flw	f0, 8(t0)	! block 156
	ftoi	t0, f0	! block 156
	li	t1, 255	! block 156
	blt	t1, t0, bge_else.23024	
	blt	t0, zero, bge_else.23026	
	jal	zero, bge_cont.23027	
bge_else.23026:
	li	t0, 0	! block 160
bge_cont.23027:
	jal	zero, bge_cont.23025	
bge_else.23024:
	li	t0, 255	! block 158
bge_cont.23025:
	print_char	t0	! block 162
beq_cont.22973:
	lw	t0, -8(sp)	! block 163
	addi	t0, t0, 1	! block 163
	mv	t5, t0	! block 163
	lw	t4, -12(sp)	! block 163
	lw	t3, -16(sp)	! block 163
	lw	t0, -20(sp)	! block 163
	lw	t1, -24(sp)	! block 163
	lw	t2, -28(sp)	! block 163
	sw	t5, -8(sp)	! block 163
	sw	t4, -12(sp)	! block 163
	sw	t3, -16(sp)	! block 163
	sw	t0, -20(sp)	! block 163
	sw	t1, -24(sp)	! block 163
	sw	t2, -28(sp)	! block 163
	beq zero, zero, 	loop.18807
create_pixel.2946:
	li	t0, 3	! block 1
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	sw	t0, -4(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.16469	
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
	sw	t0, -8(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	lw	t1, -8(sp)	! block 1
	sw	t0, 4(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	lw	t1, -8(sp)	! block 1
	sw	t0, 8(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	lw	t1, -8(sp)	! block 1
	sw	t0, 12(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	lw	t1, -8(sp)	! block 1
	sw	t0, 16(t1)	! block 1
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
	li	t0, 3	! block 1
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	mv	t1, t0	! block 1
	li	t0, 5	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	sw	t0, -20(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	lw	t1, -20(sp)	! block 1
	sw	t0, 4(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	lw	t1, -20(sp)	! block 1
	sw	t0, 8(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	lw	t1, -20(sp)	! block 1
	sw	t0, 12(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	lw	t1, -20(sp)	! block 1
	sw	t0, 16(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	mv	t1, t0	! block 1
	li	t0, 5	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	sw	t0, -24(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	lw	t1, -24(sp)	! block 1
	sw	t0, 4(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	lw	t1, -24(sp)	! block 1
	sw	t0, 8(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	lw	t1, -24(sp)	! block 1
	sw	t0, 12(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	lw	t1, -24(sp)	! block 1
	sw	t0, 16(t1)	! block 1
	li	t0, 1	! block 1
	mv	t1, zero	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	sw	t0, -28(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.16469	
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
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	lw	t1, -32(sp)	! block 1
	sw	t0, 4(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	lw	t1, -32(sp)	! block 1
	sw	t0, 8(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	lw	t1, -32(sp)	! block 1
	sw	t0, 12(t1)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	lw	t1, -32(sp)	! block 1
	sw	t0, 16(t1)	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 32	! block 1
	lw	t1, -32(sp)	! block 1
	sw	t1, 28(t0)	! block 1
	lw	t1, -28(sp)	! block 1
	sw	t1, 24(t0)	! block 1
	lw	t1, -24(sp)	! block 1
	sw	t1, 20(t0)	! block 1
	lw	t1, -20(sp)	! block 1
	sw	t1, 16(t0)	! block 1
	lw	t1, -16(sp)	! block 1
	sw	t1, 12(t0)	! block 1
	lw	t1, -12(sp)	! block 1
	sw	t1, 8(t0)	! block 1
	lw	t1, -8(sp)	! block 1
	sw	t1, 4(t0)	! block 1
	lw	t1, -4(sp)	! block 1
	sw	t1, 0(t0)	! block 1
	ret
calc_dirvec.2958:
	sw	t0, -4(sp)	! block 1
	fsw	f2, -8(sp)	! block 1
	fsw	f3, -12(sp)	! block 1
	sw	t1, -16(sp)	! block 1
	sw	t2, -20(sp)	! block 1
loop.19022:
	li	t1, 5	! block 2
	lw	t0, -4(sp)	! block 2
	blt	t0, t1, bge_else.23028	
	fsqr	f2, f0	! block 3
	fsqr	f3, f1	! block 3
	fadd	f2, f2, f3	! block 3
	la	tmp, l.16402	
	flw	f3, 0(tmp)	! block 3
	fadd	f2, f2, f3	! block 3
	fsqrt	f2, f2	! block 3
	finv	f3, f2	! block 3
	fmul	f4, f0, f3	! block 3
	finv	f0, f2	! block 3
	fmul	f3, f1, f0	! block 3
	la	tmp, l.16402	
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
bge_else.23028:
	fmul	f0, f1, f1	! block 4
	la	tmp, l.18009	
	flw	f1, 0(tmp)	! block 4
	fadd	f0, f0, f1	! block 4
	fsqrt	f0, f0	! block 4
	fsw	f0, -24(sp)	! block 4
	la	tmp, l.16402	
	flw	f2, 0(tmp)	! block 4
	flw	f0, -24(sp)	! block 4
	finv	f0, f0	! block 4
	fmul	f6, f2, f0	! block 4
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 4
	fless	t0, f0, f6	! block 4
	bne	t0, zero, beq_else.23029	
	fneg	f6, f6	! block 5
	la	tmp, l.16446	
	flw	f0, 0(tmp)	! block 5
	fless	t0, f6, f0	! block 5
	bne	t0, zero, beq_else.23031	
	finv	f0, f6	! block 7
	fmul	f6, f2, f0	! block 7
	fmul	f8, f6, f6	! block 7
	la	tmp, l.16450	
	flw	f7, 0(tmp)	! block 7
	la	tmp, l.16451	
	flw	f0, 0(tmp)	! block 7
	la	tmp, l.16452	
	flw	f1, 0(tmp)	! block 7
	la	tmp, l.16453	
	flw	f3, 0(tmp)	! block 7
	la	tmp, l.16454	
	flw	f4, 0(tmp)	! block 7
	la	tmp, l.16455	
	flw	f5, 0(tmp)	! block 7
	fmul	f5, f5, f8	! block 7
	fsub	f4, f4, f5	! block 7
	fmul	f4, f4, f8	! block 7
	fsub	f3, f3, f4	! block 7
	fmul	f3, f3, f8	! block 7
	fsub	f1, f1, f3	! block 7
	fmul	f1, f1, f8	! block 7
	fsub	f0, f0, f1	! block 7
	fmul	f0, f0, f8	! block 7
	fsub	f0, f7, f0	! block 7
	fmul	f0, f0, f8	! block 7
	fsub	f0, f2, f0	! block 7
	fmul	f0, f6, f0	! block 7
	la	tmp, pi_half.2493	
	flw	f1, 0(tmp)	! block 7
	fsub	f0, f1, f0	! block 7
	jal	zero, beq_cont.23032	
beq_else.23031:
	la	tmp, l.16448	
	flw	f0, 0(tmp)	! block 8
	fless	t0, f6, f0	! block 8
	bne	t0, zero, beq_else.23033	
	fsub	f0, f6, f2	! block 9
	fadd	f1, f6, f2	! block 9
	finv	f1, f1	! block 9
	fmul	f6, f0, f1	! block 9
	fmul	f8, f6, f6	! block 9
	la	tmp, l.16450	
	flw	f7, 0(tmp)	! block 9
	la	tmp, l.16451	
	flw	f0, 0(tmp)	! block 9
	la	tmp, l.16452	
	flw	f1, 0(tmp)	! block 9
	la	tmp, l.16453	
	flw	f3, 0(tmp)	! block 9
	la	tmp, l.16454	
	flw	f4, 0(tmp)	! block 9
	la	tmp, l.16455	
	flw	f5, 0(tmp)	! block 9
	fmul	f5, f5, f8	! block 9
	fsub	f4, f4, f5	! block 9
	fmul	f4, f4, f8	! block 9
	fsub	f3, f3, f4	! block 9
	fmul	f3, f3, f8	! block 9
	fsub	f1, f1, f3	! block 9
	fmul	f1, f1, f8	! block 9
	fsub	f0, f0, f1	! block 9
	fmul	f0, f0, f8	! block 9
	fsub	f0, f7, f0	! block 9
	fmul	f0, f0, f8	! block 9
	fsub	f0, f2, f0	! block 9
	fmul	f0, f6, f0	! block 9
	la	tmp, pi_quarter.2494	
	flw	f1, 0(tmp)	! block 9
	fadd	f0, f0, f1	! block 9
	jal	zero, beq_cont.23034	
beq_else.23033:
	fmul	f8, f6, f6	! block 10
	la	tmp, l.16450	
	flw	f7, 0(tmp)	! block 10
	la	tmp, l.16451	
	flw	f0, 0(tmp)	! block 10
	la	tmp, l.16452	
	flw	f1, 0(tmp)	! block 10
	la	tmp, l.16453	
	flw	f3, 0(tmp)	! block 10
	la	tmp, l.16454	
	flw	f4, 0(tmp)	! block 10
	la	tmp, l.16455	
	flw	f5, 0(tmp)	! block 10
	fmul	f5, f5, f8	! block 10
	fsub	f4, f4, f5	! block 10
	fmul	f4, f4, f8	! block 10
	fsub	f3, f3, f4	! block 10
	fmul	f3, f3, f8	! block 10
	fsub	f1, f1, f3	! block 10
	fmul	f1, f1, f8	! block 10
	fsub	f0, f0, f1	! block 10
	fmul	f0, f0, f8	! block 10
	fsub	f0, f7, f0	! block 10
	fmul	f0, f0, f8	! block 10
	fsub	f0, f2, f0	! block 10
	fmul	f0, f6, f0	! block 10
beq_cont.23034:
beq_cont.23032:
	fneg	f1, f0	! block 12
	jal	zero, beq_cont.23030	
beq_else.23029:
	la	tmp, l.16446	
	flw	f0, 0(tmp)	! block 6
	fless	t0, f6, f0	! block 6
	bne	t0, zero, beq_else.23035	
	finv	f0, f6	! block 13
	fmul	f6, f2, f0	! block 13
	fmul	f8, f6, f6	! block 13
	la	tmp, l.16450	
	flw	f7, 0(tmp)	! block 13
	la	tmp, l.16451	
	flw	f0, 0(tmp)	! block 13
	la	tmp, l.16452	
	flw	f1, 0(tmp)	! block 13
	la	tmp, l.16453	
	flw	f3, 0(tmp)	! block 13
	la	tmp, l.16454	
	flw	f4, 0(tmp)	! block 13
	la	tmp, l.16455	
	flw	f5, 0(tmp)	! block 13
	fmul	f5, f5, f8	! block 13
	fsub	f4, f4, f5	! block 13
	fmul	f4, f4, f8	! block 13
	fsub	f3, f3, f4	! block 13
	fmul	f3, f3, f8	! block 13
	fsub	f1, f1, f3	! block 13
	fmul	f1, f1, f8	! block 13
	fsub	f0, f0, f1	! block 13
	fmul	f0, f0, f8	! block 13
	fsub	f0, f7, f0	! block 13
	fmul	f0, f0, f8	! block 13
	fsub	f0, f2, f0	! block 13
	fmul	f0, f6, f0	! block 13
	la	tmp, pi_half.2493	
	flw	f1, 0(tmp)	! block 13
	fsub	f1, f1, f0	! block 13
	jal	zero, beq_cont.23036	
beq_else.23035:
	la	tmp, l.16448	
	flw	f0, 0(tmp)	! block 14
	fless	t0, f6, f0	! block 14
	bne	t0, zero, beq_else.23037	
	fsub	f0, f6, f2	! block 15
	fadd	f1, f2, f6	! block 15
	finv	f1, f1	! block 15
	fmul	f6, f0, f1	! block 15
	fmul	f8, f6, f6	! block 15
	la	tmp, l.16450	
	flw	f7, 0(tmp)	! block 15
	la	tmp, l.16451	
	flw	f0, 0(tmp)	! block 15
	la	tmp, l.16452	
	flw	f1, 0(tmp)	! block 15
	la	tmp, l.16453	
	flw	f3, 0(tmp)	! block 15
	la	tmp, l.16454	
	flw	f4, 0(tmp)	! block 15
	la	tmp, l.16455	
	flw	f5, 0(tmp)	! block 15
	fmul	f5, f5, f8	! block 15
	fsub	f4, f4, f5	! block 15
	fmul	f4, f4, f8	! block 15
	fsub	f3, f3, f4	! block 15
	fmul	f3, f3, f8	! block 15
	fsub	f1, f1, f3	! block 15
	fmul	f1, f1, f8	! block 15
	fsub	f0, f0, f1	! block 15
	fmul	f0, f0, f8	! block 15
	fsub	f0, f7, f0	! block 15
	fmul	f0, f0, f8	! block 15
	fsub	f0, f2, f0	! block 15
	fmul	f0, f6, f0	! block 15
	la	tmp, pi_quarter.2494	
	flw	f1, 0(tmp)	! block 15
	fadd	f1, f0, f1	! block 15
	jal	zero, beq_cont.23038	
beq_else.23037:
	fmul	f8, f6, f6	! block 16
	la	tmp, l.16450	
	flw	f7, 0(tmp)	! block 16
	la	tmp, l.16451	
	flw	f0, 0(tmp)	! block 16
	la	tmp, l.16452	
	flw	f1, 0(tmp)	! block 16
	la	tmp, l.16453	
	flw	f3, 0(tmp)	! block 16
	la	tmp, l.16454	
	flw	f4, 0(tmp)	! block 16
	la	tmp, l.16455	
	flw	f5, 0(tmp)	! block 16
	fmul	f5, f5, f8	! block 16
	fsub	f4, f4, f5	! block 16
	fmul	f4, f4, f8	! block 16
	fsub	f3, f3, f4	! block 16
	fmul	f3, f3, f8	! block 16
	fsub	f1, f1, f3	! block 16
	fmul	f1, f1, f8	! block 16
	fsub	f0, f0, f1	! block 16
	fmul	f0, f0, f8	! block 16
	fsub	f0, f7, f0	! block 16
	fmul	f0, f0, f8	! block 16
	fsub	f0, f2, f0	! block 16
	fmul	f1, f0, f6	! block 16
beq_cont.23038:
beq_cont.23036:
beq_cont.23030:
	flw	f0, -8(sp)	! block 19
	fmul	f0, f0, f1	! block 19
	fsw	f0, -28(sp)	! block 19
	la	tmp, inv_two_pi.2496	
	flw	f1, 0(tmp)	! block 19
	flw	f0, -28(sp)	! block 19
	fmul	f0, f0, f1	! block 19
	floor	f1, f0	! block 19
	la	tmp, two_pi.2495	
	flw	f0, 0(tmp)	! block 19
	fmul	f1, f1, f0	! block 19
	flw	f0, -28(sp)	! block 19
	fsub	f0, f0, f1	! block 19
	la	tmp, l.16469	
	flw	f1, 0(tmp)	! block 19
	fless	t0, f1, f0	! block 19
	bne	t0, zero, beq_else.23039	
	la	tmp, two_pi.2495	
	flw	f1, 0(tmp)	! block 20
	fadd	f0, f0, f1	! block 20
	jal	zero, beq_cont.23040	
beq_else.23039:
beq_cont.23040:
	subi	sp, sp, 32	! block 22
	sw	ra, 0(sp)	! block 22
	jal	ra, sin_reduce_to_pi.2509	! block 22
	lw	ra, 0(sp)	! block 22
	addi	sp, sp, 32	! block 22
	fsw	f0, -32(sp)	! block 22
	la	tmp, inv_two_pi.2496	
	flw	f1, 0(tmp)	! block 22
	flw	f0, -28(sp)	! block 22
	fmul	f0, f0, f1	! block 22
	floor	f1, f0	! block 22
	la	tmp, two_pi.2495	
	flw	f0, 0(tmp)	! block 22
	fmul	f1, f1, f0	! block 22
	flw	f0, -28(sp)	! block 22
	fsub	f0, f0, f1	! block 22
	la	tmp, l.16469	
	flw	f1, 0(tmp)	! block 22
	fless	t0, f1, f0	! block 22
	bne	t0, zero, beq_else.23041	
	la	tmp, two_pi.2495	
	flw	f1, 0(tmp)	! block 23
	fadd	f0, f0, f1	! block 23
	jal	zero, beq_cont.23042	
beq_else.23041:
beq_cont.23042:
	subi	sp, sp, 40	! block 25
	sw	ra, 0(sp)	! block 25
	jal	ra, cos_reduce_to_pi.2517	! block 25
	lw	ra, 0(sp)	! block 25
	addi	sp, sp, 40	! block 25
	finv	f1, f0	! block 25
	flw	f0, -32(sp)	! block 25
	fmul	f1, f0, f1	! block 25
	flw	f0, -24(sp)	! block 25
	fmul	f0, f0, f1	! block 25
	fsw	f0, -36(sp)	! block 25
	lw	t0, -4(sp)	! block 25
	addi	t0, t0, 1	! block 25
	sw	t0, -40(sp)	! block 25
	flw	f0, -36(sp)	! block 25
	fmul	f0, f0, f0	! block 25
	la	tmp, l.18009	
	flw	f1, 0(tmp)	! block 25
	fadd	f0, f0, f1	! block 25
	fsqrt	f0, f0	! block 25
	fsw	f0, -44(sp)	! block 25
	la	tmp, l.16402	
	flw	f2, 0(tmp)	! block 25
	flw	f0, -44(sp)	! block 25
	finv	f0, f0	! block 25
	fmul	f6, f2, f0	! block 25
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 25
	fless	t0, f0, f6	! block 25
	bne	t0, zero, beq_else.23043	
	fneg	f6, f6	! block 26
	la	tmp, l.16446	
	flw	f0, 0(tmp)	! block 26
	fless	t0, f6, f0	! block 26
	bne	t0, zero, beq_else.23045	
	finv	f0, f6	! block 28
	fmul	f6, f2, f0	! block 28
	fmul	f8, f6, f6	! block 28
	la	tmp, l.16450	
	flw	f7, 0(tmp)	! block 28
	la	tmp, l.16451	
	flw	f0, 0(tmp)	! block 28
	la	tmp, l.16452	
	flw	f1, 0(tmp)	! block 28
	la	tmp, l.16453	
	flw	f3, 0(tmp)	! block 28
	la	tmp, l.16454	
	flw	f4, 0(tmp)	! block 28
	la	tmp, l.16455	
	flw	f5, 0(tmp)	! block 28
	fmul	f5, f5, f8	! block 28
	fsub	f4, f4, f5	! block 28
	fmul	f4, f4, f8	! block 28
	fsub	f3, f3, f4	! block 28
	fmul	f3, f3, f8	! block 28
	fsub	f1, f1, f3	! block 28
	fmul	f1, f1, f8	! block 28
	fsub	f0, f0, f1	! block 28
	fmul	f0, f0, f8	! block 28
	fsub	f0, f7, f0	! block 28
	fmul	f0, f0, f8	! block 28
	fsub	f0, f2, f0	! block 28
	fmul	f0, f6, f0	! block 28
	la	tmp, pi_half.2493	
	flw	f1, 0(tmp)	! block 28
	fsub	f0, f1, f0	! block 28
	jal	zero, beq_cont.23046	
beq_else.23045:
	la	tmp, l.16448	
	flw	f0, 0(tmp)	! block 29
	fless	t0, f6, f0	! block 29
	bne	t0, zero, beq_else.23047	
	fsub	f0, f6, f2	! block 30
	fadd	f1, f6, f2	! block 30
	finv	f1, f1	! block 30
	fmul	f6, f0, f1	! block 30
	fmul	f8, f6, f6	! block 30
	la	tmp, l.16450	
	flw	f7, 0(tmp)	! block 30
	la	tmp, l.16451	
	flw	f0, 0(tmp)	! block 30
	la	tmp, l.16452	
	flw	f1, 0(tmp)	! block 30
	la	tmp, l.16453	
	flw	f3, 0(tmp)	! block 30
	la	tmp, l.16454	
	flw	f4, 0(tmp)	! block 30
	la	tmp, l.16455	
	flw	f5, 0(tmp)	! block 30
	fmul	f5, f5, f8	! block 30
	fsub	f4, f4, f5	! block 30
	fmul	f4, f4, f8	! block 30
	fsub	f3, f3, f4	! block 30
	fmul	f3, f3, f8	! block 30
	fsub	f1, f1, f3	! block 30
	fmul	f1, f1, f8	! block 30
	fsub	f0, f0, f1	! block 30
	fmul	f0, f0, f8	! block 30
	fsub	f0, f7, f0	! block 30
	fmul	f0, f0, f8	! block 30
	fsub	f0, f2, f0	! block 30
	fmul	f0, f6, f0	! block 30
	la	tmp, pi_quarter.2494	
	flw	f1, 0(tmp)	! block 30
	fadd	f0, f0, f1	! block 30
	jal	zero, beq_cont.23048	
beq_else.23047:
	fmul	f8, f6, f6	! block 31
	la	tmp, l.16450	
	flw	f7, 0(tmp)	! block 31
	la	tmp, l.16451	
	flw	f0, 0(tmp)	! block 31
	la	tmp, l.16452	
	flw	f1, 0(tmp)	! block 31
	la	tmp, l.16453	
	flw	f3, 0(tmp)	! block 31
	la	tmp, l.16454	
	flw	f4, 0(tmp)	! block 31
	la	tmp, l.16455	
	flw	f5, 0(tmp)	! block 31
	fmul	f5, f5, f8	! block 31
	fsub	f4, f4, f5	! block 31
	fmul	f4, f4, f8	! block 31
	fsub	f3, f3, f4	! block 31
	fmul	f3, f3, f8	! block 31
	fsub	f1, f1, f3	! block 31
	fmul	f1, f1, f8	! block 31
	fsub	f0, f0, f1	! block 31
	fmul	f0, f0, f8	! block 31
	fsub	f0, f7, f0	! block 31
	fmul	f0, f0, f8	! block 31
	fsub	f0, f2, f0	! block 31
	fmul	f0, f6, f0	! block 31
beq_cont.23048:
beq_cont.23046:
	fneg	f1, f0	! block 33
	jal	zero, beq_cont.23044	
beq_else.23043:
	la	tmp, l.16446	
	flw	f0, 0(tmp)	! block 27
	fless	t0, f6, f0	! block 27
	bne	t0, zero, beq_else.23049	
	finv	f0, f6	! block 34
	fmul	f6, f2, f0	! block 34
	fmul	f8, f6, f6	! block 34
	la	tmp, l.16450	
	flw	f7, 0(tmp)	! block 34
	la	tmp, l.16451	
	flw	f0, 0(tmp)	! block 34
	la	tmp, l.16452	
	flw	f1, 0(tmp)	! block 34
	la	tmp, l.16453	
	flw	f3, 0(tmp)	! block 34
	la	tmp, l.16454	
	flw	f4, 0(tmp)	! block 34
	la	tmp, l.16455	
	flw	f5, 0(tmp)	! block 34
	fmul	f5, f5, f8	! block 34
	fsub	f4, f4, f5	! block 34
	fmul	f4, f4, f8	! block 34
	fsub	f3, f3, f4	! block 34
	fmul	f3, f3, f8	! block 34
	fsub	f1, f1, f3	! block 34
	fmul	f1, f1, f8	! block 34
	fsub	f0, f0, f1	! block 34
	fmul	f0, f0, f8	! block 34
	fsub	f0, f7, f0	! block 34
	fmul	f0, f0, f8	! block 34
	fsub	f0, f2, f0	! block 34
	fmul	f0, f6, f0	! block 34
	la	tmp, pi_half.2493	
	flw	f1, 0(tmp)	! block 34
	fsub	f1, f1, f0	! block 34
	jal	zero, beq_cont.23050	
beq_else.23049:
	la	tmp, l.16448	
	flw	f0, 0(tmp)	! block 35
	fless	t0, f6, f0	! block 35
	bne	t0, zero, beq_else.23051	
	fsub	f0, f6, f2	! block 36
	fadd	f1, f2, f6	! block 36
	finv	f1, f1	! block 36
	fmul	f6, f0, f1	! block 36
	fmul	f8, f6, f6	! block 36
	la	tmp, l.16450	
	flw	f7, 0(tmp)	! block 36
	la	tmp, l.16451	
	flw	f0, 0(tmp)	! block 36
	la	tmp, l.16452	
	flw	f1, 0(tmp)	! block 36
	la	tmp, l.16453	
	flw	f3, 0(tmp)	! block 36
	la	tmp, l.16454	
	flw	f4, 0(tmp)	! block 36
	la	tmp, l.16455	
	flw	f5, 0(tmp)	! block 36
	fmul	f5, f5, f8	! block 36
	fsub	f4, f4, f5	! block 36
	fmul	f4, f4, f8	! block 36
	fsub	f3, f3, f4	! block 36
	fmul	f3, f3, f8	! block 36
	fsub	f1, f1, f3	! block 36
	fmul	f1, f1, f8	! block 36
	fsub	f0, f0, f1	! block 36
	fmul	f0, f0, f8	! block 36
	fsub	f0, f7, f0	! block 36
	fmul	f0, f0, f8	! block 36
	fsub	f0, f2, f0	! block 36
	fmul	f0, f6, f0	! block 36
	la	tmp, pi_quarter.2494	
	flw	f1, 0(tmp)	! block 36
	fadd	f1, f0, f1	! block 36
	jal	zero, beq_cont.23052	
beq_else.23051:
	fmul	f8, f6, f6	! block 37
	la	tmp, l.16450	
	flw	f7, 0(tmp)	! block 37
	la	tmp, l.16451	
	flw	f0, 0(tmp)	! block 37
	la	tmp, l.16452	
	flw	f1, 0(tmp)	! block 37
	la	tmp, l.16453	
	flw	f3, 0(tmp)	! block 37
	la	tmp, l.16454	
	flw	f4, 0(tmp)	! block 37
	la	tmp, l.16455	
	flw	f5, 0(tmp)	! block 37
	fmul	f5, f5, f8	! block 37
	fsub	f4, f4, f5	! block 37
	fmul	f4, f4, f8	! block 37
	fsub	f3, f3, f4	! block 37
	fmul	f3, f3, f8	! block 37
	fsub	f1, f1, f3	! block 37
	fmul	f1, f1, f8	! block 37
	fsub	f0, f0, f1	! block 37
	fmul	f0, f0, f8	! block 37
	fsub	f0, f7, f0	! block 37
	fmul	f0, f0, f8	! block 37
	fsub	f0, f2, f0	! block 37
	fmul	f1, f0, f6	! block 37
beq_cont.23052:
beq_cont.23050:
beq_cont.23044:
	flw	f0, -12(sp)	! block 40
	fmul	f0, f0, f1	! block 40
	fsw	f0, -48(sp)	! block 40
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
	la	tmp, l.16469	
	flw	f1, 0(tmp)	! block 40
	fless	t0, f1, f0	! block 40
	bne	t0, zero, beq_else.23053	
	la	tmp, two_pi.2495	
	flw	f1, 0(tmp)	! block 41
	fadd	f0, f0, f1	! block 41
	jal	zero, beq_cont.23054	
beq_else.23053:
beq_cont.23054:
	subi	sp, sp, 56	! block 43
	sw	ra, 0(sp)	! block 43
	jal	ra, sin_reduce_to_pi.2509	! block 43
	lw	ra, 0(sp)	! block 43
	addi	sp, sp, 56	! block 43
	fsw	f0, -52(sp)	! block 43
	la	tmp, inv_two_pi.2496	
	flw	f1, 0(tmp)	! block 43
	flw	f0, -48(sp)	! block 43
	fmul	f0, f0, f1	! block 43
	floor	f1, f0	! block 43
	la	tmp, two_pi.2495	
	flw	f0, 0(tmp)	! block 43
	fmul	f1, f1, f0	! block 43
	flw	f0, -48(sp)	! block 43
	fsub	f0, f0, f1	! block 43
	la	tmp, l.16469	
	flw	f1, 0(tmp)	! block 43
	fless	t0, f1, f0	! block 43
	bne	t0, zero, beq_else.23055	
	la	tmp, two_pi.2495	
	flw	f1, 0(tmp)	! block 44
	fadd	f0, f0, f1	! block 44
	jal	zero, beq_cont.23056	
beq_else.23055:
beq_cont.23056:
	subi	sp, sp, 56	! block 46
	sw	ra, 0(sp)	! block 46
	jal	ra, cos_reduce_to_pi.2517	! block 46
	lw	ra, 0(sp)	! block 46
	addi	sp, sp, 56	! block 46
	finv	f1, f0	! block 46
	flw	f0, -52(sp)	! block 46
	fmul	f1, f0, f1	! block 46
	flw	f0, -44(sp)	! block 46
	fmul	f1, f0, f1	! block 46
	lw	t0, -40(sp)	! block 46
	flw	f0, -36(sp)	! block 46
	flw	f2, -8(sp)	! block 46
	flw	f3, -12(sp)	! block 46
	lw	t1, -16(sp)	! block 46
	lw	t2, -20(sp)	! block 46
	sw	t0, -4(sp)	! block 46
	fsw	f2, -8(sp)	! block 46
	fsw	f3, -12(sp)	! block 46
	sw	t1, -16(sp)	! block 46
	sw	t2, -20(sp)	! block 46
	beq zero, zero, 	loop.19022
calc_dirvec_rows.2971:
	sw	t0, -4(sp)	! block 1
	sw	t1, -8(sp)	! block 1
	sw	t2, -12(sp)	! block 1
loop.19109:
	lw	t0, -4(sp)	! block 2
	blt	t0, zero, bge_else.23057	
	lw	t0, -4(sp)	! block 3
	itof	f0, t0	! block 3
	la	tmp, l.16451	
	flw	f1, 0(tmp)	! block 3
	fmul	f0, f0, f1	! block 3
	la	tmp, l.19110	
	flw	f1, 0(tmp)	! block 3
	fsub	f0, f0, f1	! block 3
	li	t0, 4	! block 3
	sw	t0, -16(sp)	! block 3
	fsw	f0, -20(sp)	! block 3
	lw	t0, -8(sp)	! block 3
	sw	t0, -24(sp)	! block 3
	lw	t0, -12(sp)	! block 3
	sw	t0, -28(sp)	! block 3
loop.19111:
	lw	t0, -16(sp)	! block 5
	blt	t0, zero, bge_else.23058	
	lw	t0, -16(sp)	! block 6
	itof	f0, t0	! block 6
	la	tmp, l.16451	
	flw	f1, 0(tmp)	! block 6
	fmul	f0, f0, f1	! block 6
	la	tmp, l.19110	
	flw	f1, 0(tmp)	! block 6
	fsub	f2, f0, f1	! block 6
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 6
	mv	t0, zero	! block 6
	lw	t1, -24(sp)	! block 6
	lw	t2, -28(sp)	! block 6
	fmv	f1, f0	! block 6
	flw	f3, -20(sp)	! block 6
	subi	sp, sp, 32	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, calc_dirvec.2958	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 32	! block 6
	lw	t0, -16(sp)	! block 6
	itof	f0, t0	! block 6
	la	tmp, l.16451	
	flw	f1, 0(tmp)	! block 6
	fmul	f0, f0, f1	! block 6
	la	tmp, l.18009	
	flw	f1, 0(tmp)	! block 6
	fadd	f2, f0, f1	! block 6
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 6
	lw	t0, -28(sp)	! block 6
	addi	t2, t0, 2	! block 6
	mv	t0, zero	! block 6
	lw	t1, -24(sp)	! block 6
	fmv	f1, f0	! block 6
	flw	f3, -20(sp)	! block 6
	subi	sp, sp, 32	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, calc_dirvec.2958	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 32	! block 6
	lw	t0, -16(sp)	! block 6
	subi	t1, t0, 1	! block 6
	lw	t0, -24(sp)	! block 6
	addi	t0, t0, 1	! block 6
	li	t2, 5	! block 6
	blt	t0, t2, bge_else.23060	
	subi	t0, t0, 5	! block 8
	jal	zero, bge_cont.23061	
bge_else.23060:
bge_cont.23061:
	flw	f0, -20(sp)	! block 10
	lw	t2, -28(sp)	! block 10
	sw	t1, -16(sp)	! block 10
	fsw	f0, -20(sp)	! block 10
	sw	t0, -24(sp)	! block 10
	sw	t2, -28(sp)	! block 10
	beq zero, zero, 	loop.19111
	jal	zero, bge_cont.23059	
bge_else.23058:
bge_cont.23059:
	lw	t0, -4(sp)	! block 12
	subi	t0, t0, 1	! block 12
	lw	t1, -8(sp)	! block 12
	addi	t1, t1, 2	! block 12
	li	t2, 5	! block 12
	blt	t1, t2, bge_else.23062	
	subi	t1, t1, 5	! block 13
	jal	zero, bge_cont.23063	
bge_else.23062:
bge_cont.23063:
	lw	t2, -12(sp)	! block 15
	addi	t2, t2, 4	! block 15
	sw	t0, -4(sp)	! block 15
	sw	t1, -8(sp)	! block 15
	sw	t2, -12(sp)	! block 15
	beq zero, zero, 	loop.19109
bge_else.23057:
	ret
setup_rect_reflection.2996:
	slli	t0, t0, 2	! block 1
	sw	t0, -4(sp)	! block 1
	la	t0, n_reflections.2491	
	lw	t0, 0(t0)	! block 1
	sw	t0, -8(sp)	! block 1
	la	tmp, l.16402	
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
	la	tmp, l.16469	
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
loop.19158:
	lw	t0, -52(sp)	! block 2
	blt	t0, zero, bge_else.23064	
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
	bne	t2, t3, beq_else.23066	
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
	jal	zero, beq_cont.23067	
beq_else.23066:
	li	t3, 2	! block 6
	bne	t2, t3, beq_else.23068	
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
	jal	zero, beq_cont.23069	
beq_else.23068:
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
beq_cont.23069:
beq_cont.23067:
	lw	t0, -52(sp)	! block 10
	subi	t0, t0, 1	! block 10
	lw	t1, -48(sp)	! block 10
	sw	t1, -48(sp)	! block 10
	sw	t0, -52(sp)	! block 10
	beq zero, zero, 	loop.19158
	jal	zero, bge_cont.23065	
bge_else.23064:
bge_cont.23065:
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
	la	tmp, l.16469	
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
loop.19194:
	lw	t0, -88(sp)	! block 13
	blt	t0, zero, bge_else.23070	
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
	bne	t2, t3, beq_else.23072	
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
	jal	zero, beq_cont.23073	
beq_else.23072:
	li	t3, 2	! block 17
	bne	t2, t3, beq_else.23074	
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
	jal	zero, beq_cont.23075	
beq_else.23074:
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
beq_cont.23075:
beq_cont.23073:
	lw	t0, -88(sp)	! block 21
	subi	t0, t0, 1	! block 21
	lw	t1, -84(sp)	! block 21
	sw	t1, -84(sp)	! block 21
	sw	t0, -88(sp)	! block 21
	beq zero, zero, 	loop.19194
	jal	zero, bge_cont.23071	
bge_else.23070:
bge_cont.23071:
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
	la	tmp, l.16469	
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
loop.19230:
	lw	t0, -124(sp)	! block 24
	blt	t0, zero, bge_else.23076	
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
	bne	t2, t3, beq_else.23078	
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
	jal	zero, beq_cont.23079	
beq_else.23078:
	li	t3, 2	! block 28
	bne	t2, t3, beq_else.23080	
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
	jal	zero, beq_cont.23081	
beq_else.23080:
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
beq_cont.23081:
beq_cont.23079:
	lw	t0, -124(sp)	! block 32
	subi	t0, t0, 1	! block 32
	lw	t1, -120(sp)	! block 32
	sw	t1, -120(sp)	! block 32
	sw	t0, -124(sp)	! block 32
	beq zero, zero, 	loop.19230
	jal	zero, bge_cont.23077	
bge_else.23076:
bge_cont.23077:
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
	la	tmp, l.16402	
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
	la	tmp, l.16768	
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
	la	tmp, l.16469	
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
loop.19281:
	lw	t0, -44(sp)	! block 2
	blt	t0, zero, bge_else.23082	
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
	bne	t2, t3, beq_else.23084	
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
	jal	zero, beq_cont.23085	
beq_else.23084:
	li	t3, 2	! block 6
	bne	t2, t3, beq_else.23086	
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
	jal	zero, beq_cont.23087	
beq_else.23086:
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
beq_cont.23087:
beq_cont.23085:
	lw	t0, -44(sp)	! block 10
	subi	t0, t0, 1	! block 10
	lw	t1, -40(sp)	! block 10
	sw	t1, -40(sp)	! block 10
	sw	t0, -44(sp)	! block 10
	beq zero, zero, 	loop.19281
	jal	zero, bge_cont.23083	
bge_else.23082:
bge_cont.23083:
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
	la	tmp, l.19311	
	flw	f0, 0(tmp)	! block 1
	itof	f1, t0	! block 1
	finv	f1, f1	! block 1
	fmul	f0, f0, f1	! block 1
	la	t0, scan_pitch.2481	
	fsw	f0, 0(t0)	! block 1
	la	t0, image_size.2479	
	lw	t0, 0(t0)	! block 1
	sw	t0, -8(sp)	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, create_pixel.2946	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	mv	t1, t0	! block 1
	lw	t0, -8(sp)	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	la	t1, image_size.2479	
	lw	t1, 0(t1)	! block 1
	subi	t1, t1, 2	! block 1
	sw	t0, -12(sp)	! block 1
	sw	t1, -16(sp)	! block 1
loop.19322:
	lw	t0, -16(sp)	! block 2
	blt	t0, zero, bge_else.23088	
	li	t0, 3	! block 3
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 24	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 24	! block 3
	sw	t0, -20(sp)	! block 3
	li	t0, 3	! block 3
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 24	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 24	! block 3
	mv	t1, t0	! block 3
	li	t0, 5	! block 3
	subi	sp, sp, 24	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 24	! block 3
	sw	t0, -24(sp)	! block 3
	li	t0, 3	! block 3
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 32	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 32	! block 3
	lw	t1, -24(sp)	! block 3
	sw	t0, 4(t1)	! block 3
	li	t0, 3	! block 3
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 32	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 32	! block 3
	lw	t1, -24(sp)	! block 3
	sw	t0, 8(t1)	! block 3
	li	t0, 3	! block 3
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 32	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 32	! block 3
	lw	t1, -24(sp)	! block 3
	sw	t0, 12(t1)	! block 3
	li	t0, 3	! block 3
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 32	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 32	! block 3
	lw	t1, -24(sp)	! block 3
	sw	t0, 16(t1)	! block 3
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
	la	tmp, l.16469	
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
	sw	t0, -36(sp)	! block 3
	li	t0, 3	! block 3
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
	lw	t1, -36(sp)	! block 3
	sw	t0, 4(t1)	! block 3
	li	t0, 3	! block 3
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
	lw	t1, -36(sp)	! block 3
	sw	t0, 8(t1)	! block 3
	li	t0, 3	! block 3
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
	lw	t1, -36(sp)	! block 3
	sw	t0, 12(t1)	! block 3
	li	t0, 3	! block 3
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
	lw	t1, -36(sp)	! block 3
	sw	t0, 16(t1)	! block 3
	li	t0, 3	! block 3
	la	tmp, l.16469	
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
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 48	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 48	! block 3
	lw	t1, -40(sp)	! block 3
	sw	t0, 4(t1)	! block 3
	li	t0, 3	! block 3
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 48	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 48	! block 3
	lw	t1, -40(sp)	! block 3
	sw	t0, 8(t1)	! block 3
	li	t0, 3	! block 3
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 48	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 48	! block 3
	lw	t1, -40(sp)	! block 3
	sw	t0, 12(t1)	! block 3
	li	t0, 3	! block 3
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 48	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 48	! block 3
	lw	t1, -40(sp)	! block 3
	sw	t0, 16(t1)	! block 3
	li	t0, 1	! block 3
	mv	t1, zero	! block 3
	subi	sp, sp, 48	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 48	! block 3
	sw	t0, -44(sp)	! block 3
	li	t0, 3	! block 3
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 48	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 48	! block 3
	mv	t1, t0	! block 3
	li	t0, 5	! block 3
	subi	sp, sp, 48	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 48	! block 3
	sw	t0, -48(sp)	! block 3
	li	t0, 3	! block 3
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 56	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 56	! block 3
	lw	t1, -48(sp)	! block 3
	sw	t0, 4(t1)	! block 3
	li	t0, 3	! block 3
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 56	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 56	! block 3
	lw	t1, -48(sp)	! block 3
	sw	t0, 8(t1)	! block 3
	li	t0, 3	! block 3
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 56	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 56	! block 3
	lw	t1, -48(sp)	! block 3
	sw	t0, 12(t1)	! block 3
	li	t0, 3	! block 3
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 3
	subi	sp, sp, 56	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, min_caml_create_float_array	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 56	! block 3
	lw	t1, -48(sp)	! block 3
	sw	t0, 16(t1)	! block 3
	mv	t0, hp	! block 3
	addi	hp, hp, 32	! block 3
	lw	t1, -48(sp)	! block 3
	sw	t1, 28(t0)	! block 3
	lw	t1, -44(sp)	! block 3
	sw	t1, 24(t0)	! block 3
	lw	t1, -40(sp)	! block 3
	sw	t1, 20(t0)	! block 3
	lw	t1, -36(sp)	! block 3
	sw	t1, 16(t0)	! block 3
	lw	t1, -32(sp)	! block 3
	sw	t1, 12(t0)	! block 3
	lw	t1, -28(sp)	! block 3
	sw	t1, 8(t0)	! block 3
	lw	t1, -24(sp)	! block 3
	sw	t1, 4(t0)	! block 3
	lw	t1, -20(sp)	! block 3
	sw	t1, 0(t0)	! block 3
	lw	t1, -16(sp)	! block 3
	slli	t2, t1, 2	! block 3
	lw	t1, -12(sp)	! block 3
	add	t1, t1, t2	! block 3
	sw	t0, 0(t1)	! block 3
	lw	t0, -16(sp)	! block 3
	subi	t0, t0, 1	! block 3
	lw	t1, -12(sp)	! block 3
	sw	t1, -12(sp)	! block 3
	sw	t0, -16(sp)	! block 3
	beq zero, zero, 	loop.19322
	jal	zero, bge_cont.23089	
bge_else.23088:
	lw	t0, -12(sp)	! block 4
	sw	t0, -52(sp)	! block 4
bge_cont.23089:
	la	t0, image_size.2479	
	lw	t0, 0(t0)	! block 6
	sw	t0, -56(sp)	! block 6
	subi	sp, sp, 64	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, create_pixel.2946	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 64	! block 6
	mv	t1, t0	! block 6
	lw	t0, -56(sp)	! block 6
	subi	sp, sp, 64	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, min_caml_create_array	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 64	! block 6
	la	t1, image_size.2479	
	lw	t1, 0(t1)	! block 6
	subi	t1, t1, 2	! block 6
	sw	t0, -60(sp)	! block 6
	sw	t1, -64(sp)	! block 6
loop.19414:
	lw	t0, -64(sp)	! block 7
	blt	t0, zero, bge_else.23090	
	li	t0, 3	! block 8
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 8
	subi	sp, sp, 72	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 72	! block 8
	sw	t0, -68(sp)	! block 8
	li	t0, 3	! block 8
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 8
	subi	sp, sp, 72	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 72	! block 8
	mv	t1, t0	! block 8
	li	t0, 5	! block 8
	subi	sp, sp, 72	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 72	! block 8
	sw	t0, -72(sp)	! block 8
	li	t0, 3	! block 8
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 8
	subi	sp, sp, 80	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 80	! block 8
	lw	t1, -72(sp)	! block 8
	sw	t0, 4(t1)	! block 8
	li	t0, 3	! block 8
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 8
	subi	sp, sp, 80	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 80	! block 8
	lw	t1, -72(sp)	! block 8
	sw	t0, 8(t1)	! block 8
	li	t0, 3	! block 8
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 8
	subi	sp, sp, 80	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 80	! block 8
	lw	t1, -72(sp)	! block 8
	sw	t0, 12(t1)	! block 8
	li	t0, 3	! block 8
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 8
	subi	sp, sp, 80	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 80	! block 8
	lw	t1, -72(sp)	! block 8
	sw	t0, 16(t1)	! block 8
	li	t0, 5	! block 8
	mv	t1, zero	! block 8
	subi	sp, sp, 80	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 80	! block 8
	sw	t0, -76(sp)	! block 8
	li	t0, 5	! block 8
	mv	t1, zero	! block 8
	subi	sp, sp, 80	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 80	! block 8
	sw	t0, -80(sp)	! block 8
	li	t0, 3	! block 8
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 8
	subi	sp, sp, 88	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 88	! block 8
	mv	t1, t0	! block 8
	li	t0, 5	! block 8
	subi	sp, sp, 88	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 88	! block 8
	sw	t0, -84(sp)	! block 8
	li	t0, 3	! block 8
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 8
	subi	sp, sp, 88	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 88	! block 8
	lw	t1, -84(sp)	! block 8
	sw	t0, 4(t1)	! block 8
	li	t0, 3	! block 8
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 8
	subi	sp, sp, 88	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 88	! block 8
	lw	t1, -84(sp)	! block 8
	sw	t0, 8(t1)	! block 8
	li	t0, 3	! block 8
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 8
	subi	sp, sp, 88	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 88	! block 8
	lw	t1, -84(sp)	! block 8
	sw	t0, 12(t1)	! block 8
	li	t0, 3	! block 8
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 8
	subi	sp, sp, 88	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 88	! block 8
	lw	t1, -84(sp)	! block 8
	sw	t0, 16(t1)	! block 8
	li	t0, 3	! block 8
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 8
	subi	sp, sp, 88	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 88	! block 8
	mv	t1, t0	! block 8
	li	t0, 5	! block 8
	subi	sp, sp, 88	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 88	! block 8
	sw	t0, -88(sp)	! block 8
	li	t0, 3	! block 8
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 8
	subi	sp, sp, 96	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 96	! block 8
	lw	t1, -88(sp)	! block 8
	sw	t0, 4(t1)	! block 8
	li	t0, 3	! block 8
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 8
	subi	sp, sp, 96	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 96	! block 8
	lw	t1, -88(sp)	! block 8
	sw	t0, 8(t1)	! block 8
	li	t0, 3	! block 8
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 8
	subi	sp, sp, 96	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 96	! block 8
	lw	t1, -88(sp)	! block 8
	sw	t0, 12(t1)	! block 8
	li	t0, 3	! block 8
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 8
	subi	sp, sp, 96	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 96	! block 8
	lw	t1, -88(sp)	! block 8
	sw	t0, 16(t1)	! block 8
	li	t0, 1	! block 8
	mv	t1, zero	! block 8
	subi	sp, sp, 96	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 96	! block 8
	sw	t0, -92(sp)	! block 8
	li	t0, 3	! block 8
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 8
	subi	sp, sp, 96	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 96	! block 8
	mv	t1, t0	! block 8
	li	t0, 5	! block 8
	subi	sp, sp, 96	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 96	! block 8
	sw	t0, -96(sp)	! block 8
	li	t0, 3	! block 8
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 8
	subi	sp, sp, 104	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 104	! block 8
	lw	t1, -96(sp)	! block 8
	sw	t0, 4(t1)	! block 8
	li	t0, 3	! block 8
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 8
	subi	sp, sp, 104	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 104	! block 8
	lw	t1, -96(sp)	! block 8
	sw	t0, 8(t1)	! block 8
	li	t0, 3	! block 8
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 8
	subi	sp, sp, 104	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 104	! block 8
	lw	t1, -96(sp)	! block 8
	sw	t0, 12(t1)	! block 8
	li	t0, 3	! block 8
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 8
	subi	sp, sp, 104	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, min_caml_create_float_array	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 104	! block 8
	lw	t1, -96(sp)	! block 8
	sw	t0, 16(t1)	! block 8
	mv	t0, hp	! block 8
	addi	hp, hp, 32	! block 8
	lw	t1, -96(sp)	! block 8
	sw	t1, 28(t0)	! block 8
	lw	t1, -92(sp)	! block 8
	sw	t1, 24(t0)	! block 8
	lw	t1, -88(sp)	! block 8
	sw	t1, 20(t0)	! block 8
	lw	t1, -84(sp)	! block 8
	sw	t1, 16(t0)	! block 8
	lw	t1, -80(sp)	! block 8
	sw	t1, 12(t0)	! block 8
	lw	t1, -76(sp)	! block 8
	sw	t1, 8(t0)	! block 8
	lw	t1, -72(sp)	! block 8
	sw	t1, 4(t0)	! block 8
	lw	t1, -68(sp)	! block 8
	sw	t1, 0(t0)	! block 8
	lw	t1, -64(sp)	! block 8
	slli	t2, t1, 2	! block 8
	lw	t1, -60(sp)	! block 8
	add	t1, t1, t2	! block 8
	sw	t0, 0(t1)	! block 8
	lw	t0, -64(sp)	! block 8
	subi	t0, t0, 1	! block 8
	lw	t1, -60(sp)	! block 8
	sw	t1, -60(sp)	! block 8
	sw	t0, -64(sp)	! block 8
	beq zero, zero, 	loop.19414
	jal	zero, bge_cont.23091	
bge_else.23090:
	lw	t0, -60(sp)	! block 9
	sw	t0, -100(sp)	! block 9
bge_cont.23091:
	la	t0, image_size.2479	
	lw	t0, 0(t0)	! block 11
	sw	t0, -104(sp)	! block 11
	subi	sp, sp, 112	! block 11
	sw	ra, 0(sp)	! block 11
	jal	ra, create_pixel.2946	! block 11
	lw	ra, 0(sp)	! block 11
	addi	sp, sp, 112	! block 11
	mv	t1, t0	! block 11
	lw	t0, -104(sp)	! block 11
	subi	sp, sp, 112	! block 11
	sw	ra, 0(sp)	! block 11
	jal	ra, min_caml_create_array	! block 11
	lw	ra, 0(sp)	! block 11
	addi	sp, sp, 112	! block 11
	la	t1, image_size.2479	
	lw	t1, 0(t1)	! block 11
	subi	t1, t1, 2	! block 11
	sw	t0, -108(sp)	! block 11
	sw	t1, -112(sp)	! block 11
loop.19506:
	lw	t0, -112(sp)	! block 12
	blt	t0, zero, bge_else.23092	
	li	t0, 3	! block 13
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 13
	subi	sp, sp, 120	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 120	! block 13
	sw	t0, -116(sp)	! block 13
	li	t0, 3	! block 13
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 13
	subi	sp, sp, 120	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 120	! block 13
	mv	t1, t0	! block 13
	li	t0, 5	! block 13
	subi	sp, sp, 120	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 120	! block 13
	sw	t0, -120(sp)	! block 13
	li	t0, 3	! block 13
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 13
	subi	sp, sp, 128	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 128	! block 13
	lw	t1, -120(sp)	! block 13
	sw	t0, 4(t1)	! block 13
	li	t0, 3	! block 13
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 13
	subi	sp, sp, 128	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 128	! block 13
	lw	t1, -120(sp)	! block 13
	sw	t0, 8(t1)	! block 13
	li	t0, 3	! block 13
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 13
	subi	sp, sp, 128	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 128	! block 13
	lw	t1, -120(sp)	! block 13
	sw	t0, 12(t1)	! block 13
	li	t0, 3	! block 13
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 13
	subi	sp, sp, 128	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 128	! block 13
	lw	t1, -120(sp)	! block 13
	sw	t0, 16(t1)	! block 13
	li	t0, 5	! block 13
	mv	t1, zero	! block 13
	subi	sp, sp, 128	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 128	! block 13
	sw	t0, -124(sp)	! block 13
	li	t0, 5	! block 13
	mv	t1, zero	! block 13
	subi	sp, sp, 128	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 128	! block 13
	sw	t0, -128(sp)	! block 13
	li	t0, 3	! block 13
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 13
	subi	sp, sp, 136	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 136	! block 13
	mv	t1, t0	! block 13
	li	t0, 5	! block 13
	subi	sp, sp, 136	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 136	! block 13
	sw	t0, -132(sp)	! block 13
	li	t0, 3	! block 13
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 13
	subi	sp, sp, 136	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 136	! block 13
	lw	t1, -132(sp)	! block 13
	sw	t0, 4(t1)	! block 13
	li	t0, 3	! block 13
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 13
	subi	sp, sp, 136	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 136	! block 13
	lw	t1, -132(sp)	! block 13
	sw	t0, 8(t1)	! block 13
	li	t0, 3	! block 13
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 13
	subi	sp, sp, 136	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 136	! block 13
	lw	t1, -132(sp)	! block 13
	sw	t0, 12(t1)	! block 13
	li	t0, 3	! block 13
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 13
	subi	sp, sp, 136	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 136	! block 13
	lw	t1, -132(sp)	! block 13
	sw	t0, 16(t1)	! block 13
	li	t0, 3	! block 13
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 13
	subi	sp, sp, 136	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 136	! block 13
	mv	t1, t0	! block 13
	li	t0, 5	! block 13
	subi	sp, sp, 136	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 136	! block 13
	sw	t0, -136(sp)	! block 13
	li	t0, 3	! block 13
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 13
	subi	sp, sp, 144	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 144	! block 13
	lw	t1, -136(sp)	! block 13
	sw	t0, 4(t1)	! block 13
	li	t0, 3	! block 13
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 13
	subi	sp, sp, 144	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 144	! block 13
	lw	t1, -136(sp)	! block 13
	sw	t0, 8(t1)	! block 13
	li	t0, 3	! block 13
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 13
	subi	sp, sp, 144	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 144	! block 13
	lw	t1, -136(sp)	! block 13
	sw	t0, 12(t1)	! block 13
	li	t0, 3	! block 13
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 13
	subi	sp, sp, 144	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 144	! block 13
	lw	t1, -136(sp)	! block 13
	sw	t0, 16(t1)	! block 13
	li	t0, 1	! block 13
	mv	t1, zero	! block 13
	subi	sp, sp, 144	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 144	! block 13
	sw	t0, -140(sp)	! block 13
	li	t0, 3	! block 13
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 13
	subi	sp, sp, 144	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 144	! block 13
	mv	t1, t0	! block 13
	li	t0, 5	! block 13
	subi	sp, sp, 144	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 144	! block 13
	sw	t0, -144(sp)	! block 13
	li	t0, 3	! block 13
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 13
	subi	sp, sp, 152	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 152	! block 13
	lw	t1, -144(sp)	! block 13
	sw	t0, 4(t1)	! block 13
	li	t0, 3	! block 13
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 13
	subi	sp, sp, 152	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 152	! block 13
	lw	t1, -144(sp)	! block 13
	sw	t0, 8(t1)	! block 13
	li	t0, 3	! block 13
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 13
	subi	sp, sp, 152	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 152	! block 13
	lw	t1, -144(sp)	! block 13
	sw	t0, 12(t1)	! block 13
	li	t0, 3	! block 13
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 13
	subi	sp, sp, 152	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, min_caml_create_float_array	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 152	! block 13
	lw	t1, -144(sp)	! block 13
	sw	t0, 16(t1)	! block 13
	mv	t0, hp	! block 13
	addi	hp, hp, 32	! block 13
	lw	t1, -144(sp)	! block 13
	sw	t1, 28(t0)	! block 13
	lw	t1, -140(sp)	! block 13
	sw	t1, 24(t0)	! block 13
	lw	t1, -136(sp)	! block 13
	sw	t1, 20(t0)	! block 13
	lw	t1, -132(sp)	! block 13
	sw	t1, 16(t0)	! block 13
	lw	t1, -128(sp)	! block 13
	sw	t1, 12(t0)	! block 13
	lw	t1, -124(sp)	! block 13
	sw	t1, 8(t0)	! block 13
	lw	t1, -120(sp)	! block 13
	sw	t1, 4(t0)	! block 13
	lw	t1, -116(sp)	! block 13
	sw	t1, 0(t0)	! block 13
	lw	t1, -112(sp)	! block 13
	slli	t2, t1, 2	! block 13
	lw	t1, -108(sp)	! block 13
	add	t1, t1, t2	! block 13
	sw	t0, 0(t1)	! block 13
	lw	t0, -112(sp)	! block 13
	subi	t0, t0, 1	! block 13
	lw	t1, -108(sp)	! block 13
	sw	t1, -108(sp)	! block 13
	sw	t0, -112(sp)	! block 13
	beq zero, zero, 	loop.19506
	jal	zero, bge_cont.23093	
bge_else.23092:
	lw	t0, -108(sp)	! block 14
	sw	t0, -148(sp)	! block 14
bge_cont.23093:
	subi	sp, sp, 152	! block 16
	sw	ra, 0(sp)	! block 16
	jal	ra, read_screen_settings.2646	! block 16
	lw	ra, 0(sp)	! block 16
	addi	sp, sp, 152	! block 16
	read_int	t0	! block 16
	read_float	f0	! block 16
	la	tmp, l.16466	
	flw	f1, 0(tmp)	! block 16
	fmul	f0, f0, f1	! block 16
	fsw	f0, -152(sp)	! block 16
	la	tmp, inv_two_pi.2496	
	flw	f1, 0(tmp)	! block 16
	flw	f0, -152(sp)	! block 16
	fmul	f0, f1, f0	! block 16
	floor	f1, f0	! block 16
	la	tmp, two_pi.2495	
	flw	f0, 0(tmp)	! block 16
	fmul	f1, f1, f0	! block 16
	flw	f0, -152(sp)	! block 16
	fsub	f0, f0, f1	! block 16
	la	tmp, l.16469	
	flw	f1, 0(tmp)	! block 16
	fless	t0, f1, f0	! block 16
	bne	t0, zero, beq_else.23094	
	la	tmp, two_pi.2495	
	flw	f1, 0(tmp)	! block 17
	fadd	f0, f0, f1	! block 17
	jal	zero, beq_cont.23095	
beq_else.23094:
beq_cont.23095:
	subi	sp, sp, 160	! block 19
	sw	ra, 0(sp)	! block 19
	jal	ra, sin_reduce_to_pi.2509	! block 19
	lw	ra, 0(sp)	! block 19
	addi	sp, sp, 160	! block 19
	fneg	f0, f0	! block 19
	la	t0, light.2466	
	fsw	f0, 4(t0)	! block 19
	read_float	f0	! block 19
	la	tmp, l.16466	
	flw	f1, 0(tmp)	! block 19
	fmul	f0, f0, f1	! block 19
	fsw	f0, -156(sp)	! block 19
	la	tmp, inv_two_pi.2496	
	flw	f1, 0(tmp)	! block 19
	flw	f0, -152(sp)	! block 19
	fmul	f0, f1, f0	! block 19
	floor	f1, f0	! block 19
	la	tmp, two_pi.2495	
	flw	f0, 0(tmp)	! block 19
	fmul	f1, f1, f0	! block 19
	flw	f0, -152(sp)	! block 19
	fsub	f0, f0, f1	! block 19
	la	tmp, l.16469	
	flw	f1, 0(tmp)	! block 19
	fless	t0, f1, f0	! block 19
	bne	t0, zero, beq_else.23096	
	la	tmp, two_pi.2495	
	flw	f1, 0(tmp)	! block 20
	fadd	f0, f0, f1	! block 20
	jal	zero, beq_cont.23097	
beq_else.23096:
beq_cont.23097:
	subi	sp, sp, 160	! block 22
	sw	ra, 0(sp)	! block 22
	jal	ra, cos_reduce_to_pi.2517	! block 22
	lw	ra, 0(sp)	! block 22
	addi	sp, sp, 160	! block 22
	fsw	f0, -160(sp)	! block 22
	la	tmp, inv_two_pi.2496	
	flw	f1, 0(tmp)	! block 22
	flw	f0, -156(sp)	! block 22
	fmul	f0, f1, f0	! block 22
	floor	f1, f0	! block 22
	la	tmp, two_pi.2495	
	flw	f0, 0(tmp)	! block 22
	fmul	f1, f1, f0	! block 22
	flw	f0, -156(sp)	! block 22
	fsub	f0, f0, f1	! block 22
	la	tmp, l.16469	
	flw	f1, 0(tmp)	! block 22
	fless	t0, f1, f0	! block 22
	bne	t0, zero, beq_else.23098	
	la	tmp, two_pi.2495	
	flw	f1, 0(tmp)	! block 23
	fadd	f0, f0, f1	! block 23
	jal	zero, beq_cont.23099	
beq_else.23098:
beq_cont.23099:
	subi	sp, sp, 168	! block 25
	sw	ra, 0(sp)	! block 25
	jal	ra, sin_reduce_to_pi.2509	! block 25
	lw	ra, 0(sp)	! block 25
	addi	sp, sp, 168	! block 25
	flw	f1, -160(sp)	! block 25
	fmul	f0, f1, f0	! block 25
	la	t0, light.2466	
	fsw	f0, 0(t0)	! block 25
	la	tmp, inv_two_pi.2496	
	flw	f1, 0(tmp)	! block 25
	flw	f0, -156(sp)	! block 25
	fmul	f0, f1, f0	! block 25
	floor	f1, f0	! block 25
	la	tmp, two_pi.2495	
	flw	f0, 0(tmp)	! block 25
	fmul	f1, f1, f0	! block 25
	flw	f0, -156(sp)	! block 25
	fsub	f0, f0, f1	! block 25
	la	tmp, l.16469	
	flw	f1, 0(tmp)	! block 25
	fless	t0, f1, f0	! block 25
	bne	t0, zero, beq_else.23100	
	la	tmp, two_pi.2495	
	flw	f1, 0(tmp)	! block 26
	fadd	f0, f0, f1	! block 26
	jal	zero, beq_cont.23101	
beq_else.23100:
beq_cont.23101:
	subi	sp, sp, 168	! block 28
	sw	ra, 0(sp)	! block 28
	jal	ra, cos_reduce_to_pi.2517	! block 28
	lw	ra, 0(sp)	! block 28
	addi	sp, sp, 168	! block 28
	flw	f1, -160(sp)	! block 28
	fmul	f0, f1, f0	! block 28
	la	t0, light.2466	
	fsw	f0, 8(t0)	! block 28
	read_float	f0	! block 28
	la	t0, beam.2467	
	fsw	f0, 0(t0)	! block 28
	li	t0, 0	! block 28
	sw	t0, -164(sp)	! block 28
loop.19620:
	li	t0, 60	! block 29
	lw	t1, -164(sp)	! block 29
	blt	t1, t0, bge_else.23102	
	jal	zero, bge_cont.23103	
bge_else.23102:
	lw	t0, -164(sp)	! block 31
	subi	sp, sp, 168	! block 31
	sw	ra, 0(sp)	! block 31
	jal	ra, read_nth_object.2653	! block 31
	lw	ra, 0(sp)	! block 31
	addi	sp, sp, 168	! block 31
	bne	t0, zero, beq_else.23104	
	la	t1, n_objects.2462	
	lw	t0, -164(sp)	! block 32
	sw	t0, 0(t1)	! block 32
	jal	zero, beq_cont.23105	
beq_else.23104:
	lw	t0, -164(sp)	! block 33
	addi	t0, t0, 1	! block 33
	sw	t0, -164(sp)	! block 33
	beq zero, zero, 	loop.19620
beq_cont.23105:
bge_cont.23103:
	li	t0, 0	! block 36
	sw	t0, -168(sp)	! block 36
loop.19625:
	read_int	t0	! block 37
	sw	t0, -172(sp)	! block 37
	li	t1, -1	! block 37
	lw	t0, -172(sp)	! block 37
	bne	t0, t1, beq_else.23106	
	li	t0, 1	! block 38
	subi	sp, sp, 176	! block 38
	sw	ra, 0(sp)	! block 38
	jal	ra, min_caml_create_array	! block 38
	lw	ra, 0(sp)	! block 38
	addi	sp, sp, 176	! block 38
	jal	zero, beq_cont.23107	
beq_else.23106:
	li	t0, 1	! block 39
	subi	sp, sp, 176	! block 39
	sw	ra, 0(sp)	! block 39
	jal	ra, read_net_item.2659	! block 39
	lw	ra, 0(sp)	! block 39
	addi	sp, sp, 176	! block 39
	lw	t1, -172(sp)	! block 39
	sw	t1, 0(t0)	! block 39
beq_cont.23107:
	lw	t1, 0(t0)	! block 40
	li	t2, -1	! block 40
	bne	t1, t2, beq_else.23108	
	jal	zero, beq_cont.23109	
beq_else.23108:
	la	t2, and_net.2468	
	lw	t1, -168(sp)	! block 42
	slli	t1, t1, 2	! block 42
	add	t1, t2, t1	! block 42
	sw	t0, 0(t1)	! block 42
	lw	t0, -168(sp)	! block 42
	addi	t0, t0, 1	! block 42
	sw	t0, -168(sp)	! block 42
	beq zero, zero, 	loop.19625
beq_cont.23109:
	read_int	t0	! block 44
	sw	t0, -176(sp)	! block 44
	li	t1, -1	! block 44
	lw	t0, -176(sp)	! block 44
	bne	t0, t1, beq_else.23110	
	li	t0, 1	! block 45
	subi	sp, sp, 184	! block 45
	sw	ra, 0(sp)	! block 45
	jal	ra, min_caml_create_array	! block 45
	lw	ra, 0(sp)	! block 45
	addi	sp, sp, 184	! block 45
	sw	t0, -180(sp)	! block 45
	jal	zero, beq_cont.23111	
beq_else.23110:
	li	t0, 1	! block 46
	subi	sp, sp, 184	! block 46
	sw	ra, 0(sp)	! block 46
	jal	ra, read_net_item.2659	! block 46
	lw	ra, 0(sp)	! block 46
	addi	sp, sp, 184	! block 46
	lw	t1, -176(sp)	! block 46
	sw	t1, 0(t0)	! block 46
	sw	t0, -180(sp)	! block 46
beq_cont.23111:
	li	t0, 0	! block 47
	lw	t1, -180(sp)	! block 47
	lw	t1, 0(t1)	! block 47
	li	t2, -1	! block 47
	bne	t1, t2, beq_else.23112	
	li	t0, 1	! block 48
	lw	t1, -180(sp)	! block 48
	subi	sp, sp, 184	! block 48
	sw	ra, 0(sp)	! block 48
	jal	ra, min_caml_create_array	! block 48
	lw	ra, 0(sp)	! block 48
	addi	sp, sp, 184	! block 48
	jal	zero, beq_cont.23113	
beq_else.23112:
	subi	sp, sp, 184	! block 49
	sw	ra, 0(sp)	! block 49
	jal	ra, read_net_item.2659	! block 49
	lw	ra, 0(sp)	! block 49
	addi	sp, sp, 184	! block 49
	sw	t0, -184(sp)	! block 49
	lw	t0, -184(sp)	! block 49
	lw	t0, 0(t0)	! block 49
	li	t1, -1	! block 49
	bne	t0, t1, beq_else.23114	
	li	t0, 2	! block 50
	lw	t1, -184(sp)	! block 50
	subi	sp, sp, 192	! block 50
	sw	ra, 0(sp)	! block 50
	jal	ra, min_caml_create_array	! block 50
	lw	ra, 0(sp)	! block 50
	addi	sp, sp, 192	! block 50
	jal	zero, beq_cont.23115	
beq_else.23114:
	li	t0, 2	! block 51
	subi	sp, sp, 192	! block 51
	sw	ra, 0(sp)	! block 51
	jal	ra, read_or_network.2661	! block 51
	lw	ra, 0(sp)	! block 51
	addi	sp, sp, 192	! block 51
	lw	t1, -184(sp)	! block 51
	sw	t1, 4(t0)	! block 51
beq_cont.23115:
	lw	t1, -180(sp)	! block 52
	sw	t1, 0(t0)	! block 52
beq_cont.23113:
	la	t1, or_net.2469	
	sw	t0, 0(t1)	! block 53
	li	t0, 80	! block 53
	print_char	t0	! block 53
	lw	t0, -4(sp)	! block 53
	addi	t0, t0, 48	! block 53
	print_char	t0	! block 53
	li	t0, 10	! block 53
	print_char	t0	! block 53
	la	t0, image_size.2479	
	lw	t0, 0(t0)	! block 53
	li	t2, 0	! block 53
	li	t3, 0	! block 53
loop.19652:
	li	t1, 100	! block 54
	blt	t0, t1, bge_else.23116	
	addi	t1, t2, 1	! block 55
	subi	t0, t0, 100	! block 55
	mv	t2, t1	! block 55
	li	t3, 1	! block 55
	beq zero, zero, 	loop.19652
	jal	zero, bge_cont.23117	
bge_else.23116:
	blt	zero, t2, bge_else.23118	
	jal	zero, bge_cont.23119	
bge_else.23118:
	addi	t1, t2, 48	! block 58
	print_char	t1	! block 58
bge_cont.23119:
	li	t1, 0	! block 59
	mv	t2, t0	! block 59
	mv	t0, t3	! block 59
loop.19653:
	li	t3, 10	! block 60
	blt	t2, t3, bge_else.23120	
	addi	t1, t1, 1	! block 61
	subi	t2, t2, 10	! block 61
	beq zero, zero, 	loop.19653
	jal	zero, bge_cont.23121	
bge_else.23120:
	bne	t0, zero, beq_else.23122	
	blt	zero, t1, bge_else.23124	
	jal	zero, bge_cont.23125	
bge_else.23124:
	addi	t0, t1, 48	! block 66
	print_char	t0	! block 66
bge_cont.23125:
	jal	zero, beq_cont.23123	
beq_else.23122:
	addi	t0, t1, 48	! block 64
	print_char	t0	! block 64
beq_cont.23123:
	addi	t0, t2, 48	! block 68
	print_char	t0	! block 68
bge_cont.23121:
bge_cont.23117:
	li	t0, 32	! block 72
	print_char	t0	! block 72
	la	t0, image_size.2479	
	lw	t0, 4(t0)	! block 72
	li	t2, 0	! block 72
	li	t3, 0	! block 72
loop.19662:
	li	t1, 100	! block 73
	blt	t0, t1, bge_else.23126	
	addi	t1, t2, 1	! block 74
	subi	t0, t0, 100	! block 74
	mv	t2, t1	! block 74
	li	t3, 1	! block 74
	beq zero, zero, 	loop.19662
	jal	zero, bge_cont.23127	
bge_else.23126:
	blt	zero, t2, bge_else.23128	
	jal	zero, bge_cont.23129	
bge_else.23128:
	addi	t1, t2, 48	! block 77
	print_char	t1	! block 77
bge_cont.23129:
	li	t1, 0	! block 78
	mv	t2, t0	! block 78
	mv	t0, t3	! block 78
loop.19663:
	li	t3, 10	! block 79
	blt	t2, t3, bge_else.23130	
	addi	t1, t1, 1	! block 80
	subi	t2, t2, 10	! block 80
	beq zero, zero, 	loop.19663
	jal	zero, bge_cont.23131	
bge_else.23130:
	bne	t0, zero, beq_else.23132	
	blt	zero, t1, bge_else.23134	
	jal	zero, bge_cont.23135	
bge_else.23134:
	addi	t0, t1, 48	! block 85
	print_char	t0	! block 85
bge_cont.23135:
	jal	zero, beq_cont.23133	
beq_else.23132:
	addi	t0, t1, 48	! block 83
	print_char	t0	! block 83
beq_cont.23133:
	addi	t0, t2, 48	! block 87
	print_char	t0	! block 87
bge_cont.23131:
bge_cont.23127:
	li	t0, 32	! block 91
	print_char	t0	! block 91
	li	t2, 0	! block 91
	li	t0, 255	! block 91
	li	t3, 0	! block 91
loop.19670:
	li	t1, 100	! block 92
	blt	t0, t1, bge_else.23136	
	addi	t1, t2, 1	! block 93
	subi	t0, t0, 100	! block 93
	mv	t2, t1	! block 93
	li	t3, 1	! block 93
	beq zero, zero, 	loop.19670
	jal	zero, bge_cont.23137	
bge_else.23136:
	blt	zero, t2, bge_else.23138	
	jal	zero, bge_cont.23139	
bge_else.23138:
	addi	t1, t2, 48	! block 96
	print_char	t1	! block 96
bge_cont.23139:
	li	t1, 0	! block 97
	mv	t2, t0	! block 97
	mv	t0, t3	! block 97
loop.19671:
	li	t3, 10	! block 98
	blt	t2, t3, bge_else.23140	
	addi	t1, t1, 1	! block 99
	subi	t2, t2, 10	! block 99
	beq zero, zero, 	loop.19671
	jal	zero, bge_cont.23141	
bge_else.23140:
	bne	t0, zero, beq_else.23142	
	blt	zero, t1, bge_else.23144	
	jal	zero, bge_cont.23145	
bge_else.23144:
	addi	t0, t1, 48	! block 104
	print_char	t0	! block 104
bge_cont.23145:
	jal	zero, beq_cont.23143	
beq_else.23142:
	addi	t0, t1, 48	! block 102
	print_char	t0	! block 102
beq_cont.23143:
	addi	t0, t2, 48	! block 106
	print_char	t0	! block 106
bge_cont.23141:
bge_cont.23137:
	li	t0, 10	! block 110
	print_char	t0	! block 110
	li	t0, 4	! block 110
	sw	t0, -188(sp)	! block 110
loop.19678:
	lw	t0, -188(sp)	! block 111
	blt	t0, zero, bge_else.23146	
	li	t0, 120	! block 112
	sw	t0, -192(sp)	! block 112
	li	t0, 3	! block 112
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 112
	subi	sp, sp, 200	! block 112
	sw	ra, 0(sp)	! block 112
	jal	ra, min_caml_create_float_array	! block 112
	lw	ra, 0(sp)	! block 112
	addi	sp, sp, 200	! block 112
	sw	t0, -196(sp)	! block 112
	la	t0, n_objects.2462	
	lw	t0, 0(t0)	! block 112
	lw	t1, -196(sp)	! block 112
	subi	sp, sp, 200	! block 112
	sw	ra, 0(sp)	! block 112
	jal	ra, min_caml_create_array	! block 112
	lw	ra, 0(sp)	! block 112
	addi	sp, sp, 200	! block 112
	mv	t1, hp	! block 112
	addi	hp, hp, 8	! block 112
	sw	t0, 4(t1)	! block 112
	lw	t0, -196(sp)	! block 112
	sw	t0, 0(t1)	! block 112
	lw	t0, -192(sp)	! block 112
	subi	sp, sp, 200	! block 112
	sw	ra, 0(sp)	! block 112
	jal	ra, min_caml_create_array	! block 112
	lw	ra, 0(sp)	! block 112
	addi	sp, sp, 200	! block 112
	la	t2, dirvecs.2488	
	lw	t1, -188(sp)	! block 112
	slli	t1, t1, 2	! block 112
	add	t1, t2, t1	! block 112
	sw	t0, 0(t1)	! block 112
	la	t1, dirvecs.2488	
	lw	t0, -188(sp)	! block 112
	slli	t0, t0, 2	! block 112
	add	t0, t1, t0	! block 112
	lw	t0, 0(t0)	! block 112
	sw	t0, -200(sp)	! block 112
	li	t0, 118	! block 112
	sw	t0, -204(sp)	! block 112
loop.19694:
	lw	t0, -204(sp)	! block 114
	blt	t0, zero, bge_else.23148	
	li	t0, 3	! block 115
	la	tmp, l.16469	
	flw	f0, 0(tmp)	! block 115
	subi	sp, sp, 208	! block 115
	sw	ra, 0(sp)	! block 115
	jal	ra, min_caml_create_float_array	! block 115
	lw	ra, 0(sp)	! block 115
	addi	sp, sp, 208	! block 115
	sw	t0, -208(sp)	! block 115
	la	t0, n_objects.2462	
	lw	t0, 0(t0)	! block 115
	lw	t1, -208(sp)	! block 115
	subi	sp, sp, 216	! block 115
	sw	ra, 0(sp)	! block 115
	jal	ra, min_caml_create_array	! block 115
	lw	ra, 0(sp)	! block 115
	addi	sp, sp, 216	! block 115
	mv	t1, hp	! block 115
	addi	hp, hp, 8	! block 115
	sw	t0, 4(t1)	! block 115
	lw	t0, -208(sp)	! block 115
	sw	t0, 0(t1)	! block 115
	lw	t0, -204(sp)	! block 115
	slli	t2, t0, 2	! block 115
	lw	t0, -200(sp)	! block 115
	add	t0, t0, t2	! block 115
	sw	t1, 0(t0)	! block 115
	lw	t0, -204(sp)	! block 115
	subi	t0, t0, 1	! block 115
	lw	t1, -200(sp)	! block 115
	sw	t1, -200(sp)	! block 115
	sw	t0, -204(sp)	! block 115
	beq zero, zero, 	loop.19694
	jal	zero, bge_cont.23149	
bge_else.23148:
bge_cont.23149:
	lw	t0, -188(sp)	! block 118
	subi	t0, t0, 1	! block 118
	sw	t0, -188(sp)	! block 118
	beq zero, zero, 	loop.19678
	jal	zero, bge_cont.23147	
bge_else.23146:
bge_cont.23147:
	li	t0, 9	! block 120
	mv	t1, zero	! block 120
	mv	t2, zero	! block 120
	subi	sp, sp, 216	! block 120
	sw	ra, 0(sp)	! block 120
	jal	ra, calc_dirvec_rows.2971	! block 120
	lw	ra, 0(sp)	! block 120
	addi	sp, sp, 216	! block 120
	li	t0, 4	! block 120
	sw	t0, -212(sp)	! block 120
loop.19711:
	lw	t0, -212(sp)	! block 121
	blt	t0, zero, bge_else.23150	
	la	t1, dirvecs.2488	
	lw	t0, -212(sp)	! block 122
	slli	t0, t0, 2	! block 122
	add	t0, t1, t0	! block 122
	lw	t0, 0(t0)	! block 122
	sw	t0, -216(sp)	! block 122
	li	t0, 119	! block 122
	sw	t0, -220(sp)	! block 122
loop.19714:
	lw	t0, -220(sp)	! block 124
	blt	t0, zero, bge_else.23152	
	lw	t0, -220(sp)	! block 125
	slli	t1, t0, 2	! block 125
	lw	t0, -216(sp)	! block 125
	add	t0, t0, t1	! block 125
	lw	t1, 0(t0)	! block 125
	la	t0, n_objects.2462	
	lw	t0, 0(t0)	! block 125
	li	t2, 1	! block 125
	sw	t2, -224(sp)	! block 125
	subi	t0, t0, 1	! block 125
	sw	t1, -228(sp)	! block 125
	sw	t0, -232(sp)	! block 125
loop.19718:
	lw	t0, -232(sp)	! block 127
	blt	t0, zero, bge_else.23154	
	la	t1, objects.2463	
	lw	t0, -232(sp)	! block 128
	slli	t0, t0, 2	! block 128
	add	t0, t1, t0	! block 128
	lw	t1, 0(t0)	! block 128
	lw	t0, -228(sp)	! block 128
	lw	t0, 4(t0)	! block 128
	sw	t0, -236(sp)	! block 128
	lw	t0, -228(sp)	! block 128
	lw	t0, 0(t0)	! block 128
	lw	t2, 4(t1)	! block 128
	lw	t3, -224(sp)	! block 128
	bne	t2, t3, beq_else.23156	
	subi	sp, sp, 240	! block 130
	sw	ra, 0(sp)	! block 130
	jal	ra, setup_rect_table.2751	! block 130
	lw	ra, 0(sp)	! block 130
	addi	sp, sp, 240	! block 130
	lw	t1, -232(sp)	! block 130
	slli	t2, t1, 2	! block 130
	lw	t1, -236(sp)	! block 130
	add	t1, t1, t2	! block 130
	sw	t0, 0(t1)	! block 130
	jal	zero, beq_cont.23157	
beq_else.23156:
	li	t3, 2	! block 131
	bne	t2, t3, beq_else.23158	
	subi	sp, sp, 240	! block 132
	sw	ra, 0(sp)	! block 132
	jal	ra, setup_surface_table.2754	! block 132
	lw	ra, 0(sp)	! block 132
	addi	sp, sp, 240	! block 132
	lw	t1, -232(sp)	! block 132
	slli	t2, t1, 2	! block 132
	lw	t1, -236(sp)	! block 132
	add	t1, t1, t2	! block 132
	sw	t0, 0(t1)	! block 132
	jal	zero, beq_cont.23159	
beq_else.23158:
	subi	sp, sp, 240	! block 133
	sw	ra, 0(sp)	! block 133
	jal	ra, setup_second_table.2757	! block 133
	lw	ra, 0(sp)	! block 133
	addi	sp, sp, 240	! block 133
	lw	t1, -232(sp)	! block 133
	slli	t2, t1, 2	! block 133
	lw	t1, -236(sp)	! block 133
	add	t1, t1, t2	! block 133
	sw	t0, 0(t1)	! block 133
beq_cont.23159:
beq_cont.23157:
	lw	t0, -232(sp)	! block 135
	subi	t0, t0, 1	! block 135
	lw	t1, -228(sp)	! block 135
	sw	t1, -228(sp)	! block 135
	sw	t0, -232(sp)	! block 135
	beq zero, zero, 	loop.19718
	jal	zero, bge_cont.23155	
bge_else.23154:
bge_cont.23155:
	lw	t0, -220(sp)	! block 137
	subi	t0, t0, 1	! block 137
	lw	t1, -216(sp)	! block 137
	sw	t1, -216(sp)	! block 137
	sw	t0, -220(sp)	! block 137
	beq zero, zero, 	loop.19714
	jal	zero, bge_cont.23153	
bge_else.23152:
bge_cont.23153:
	lw	t0, -212(sp)	! block 139
	subi	t0, t0, 1	! block 139
	sw	t0, -212(sp)	! block 139
	beq zero, zero, 	loop.19711
	jal	zero, bge_cont.23151	
bge_else.23150:
bge_cont.23151:
	la	t1, light_dirvec.2489	
	lw	t2, 0(t1)	! block 141
	la	t0, light.2466	
	flw	f0, 0(t0)	! block 141
	fsw	f0, 0(t2)	! block 141
	la	t0, light.2466	
	flw	f0, 4(t0)	! block 141
	fsw	f0, 4(t2)	! block 141
	la	t0, light.2466	
	flw	f0, 8(t0)	! block 141
	fsw	f0, 8(t2)	! block 141
	la	t0, n_objects.2462	
	lw	t0, 0(t0)	! block 141
	li	t2, 1	! block 141
	sw	t2, -240(sp)	! block 141
	subi	t0, t0, 1	! block 141
	sw	t1, -244(sp)	! block 141
	sw	t0, -248(sp)	! block 141
loop.19747:
	lw	t0, -248(sp)	! block 142
	blt	t0, zero, bge_else.23160	
	la	t1, objects.2463	
	lw	t0, -248(sp)	! block 143
	slli	t0, t0, 2	! block 143
	add	t0, t1, t0	! block 143
	lw	t1, 0(t0)	! block 143
	lw	t0, -244(sp)	! block 143
	lw	t0, 4(t0)	! block 143
	sw	t0, -252(sp)	! block 143
	lw	t0, -244(sp)	! block 143
	lw	t0, 0(t0)	! block 143
	lw	t2, 4(t1)	! block 143
	lw	t3, -240(sp)	! block 143
	bne	t2, t3, beq_else.23162	
	subi	sp, sp, 256	! block 145
	sw	ra, 0(sp)	! block 145
	jal	ra, setup_rect_table.2751	! block 145
	lw	ra, 0(sp)	! block 145
	addi	sp, sp, 256	! block 145
	lw	t1, -248(sp)	! block 145
	slli	t2, t1, 2	! block 145
	lw	t1, -252(sp)	! block 145
	add	t1, t1, t2	! block 145
	sw	t0, 0(t1)	! block 145
	jal	zero, beq_cont.23163	
beq_else.23162:
	li	t3, 2	! block 146
	bne	t2, t3, beq_else.23164	
	subi	sp, sp, 256	! block 147
	sw	ra, 0(sp)	! block 147
	jal	ra, setup_surface_table.2754	! block 147
	lw	ra, 0(sp)	! block 147
	addi	sp, sp, 256	! block 147
	lw	t1, -248(sp)	! block 147
	slli	t2, t1, 2	! block 147
	lw	t1, -252(sp)	! block 147
	add	t1, t1, t2	! block 147
	sw	t0, 0(t1)	! block 147
	jal	zero, beq_cont.23165	
beq_else.23164:
	subi	sp, sp, 256	! block 148
	sw	ra, 0(sp)	! block 148
	jal	ra, setup_second_table.2757	! block 148
	lw	ra, 0(sp)	! block 148
	addi	sp, sp, 256	! block 148
	lw	t1, -248(sp)	! block 148
	slli	t2, t1, 2	! block 148
	lw	t1, -252(sp)	! block 148
	add	t1, t1, t2	! block 148
	sw	t0, 0(t1)	! block 148
beq_cont.23165:
beq_cont.23163:
	lw	t0, -248(sp)	! block 150
	subi	t0, t0, 1	! block 150
	lw	t1, -244(sp)	! block 150
	sw	t1, -244(sp)	! block 150
	sw	t0, -248(sp)	! block 150
	beq zero, zero, 	loop.19747
	jal	zero, bge_cont.23161	
bge_else.23160:
bge_cont.23161:
	la	t0, n_objects.2462	
	lw	t0, 0(t0)	! block 152
	subi	t0, t0, 1	! block 152
	blt	t0, zero, bge_else.23166	
	la	t1, objects.2463	
	slli	t2, t0, 2	! block 153
	add	t1, t1, t2	! block 153
	lw	t1, 0(t1)	! block 153
	lw	t2, 8(t1)	! block 153
	li	t3, 2	! block 153
	bne	t2, t3, beq_else.23168	
	lw	t2, 28(t1)	! block 155
	flw	f0, 0(t2)	! block 155
	la	tmp, l.16402	
	flw	f1, 0(tmp)	! block 155
	fless	t2, f0, f1	! block 155
	bne	t2, zero, beq_else.23170	
	jal	zero, beq_cont.23171	
beq_else.23170:
	lw	t2, 4(t1)	! block 158
	li	t3, 1	! block 158
	bne	t2, t3, beq_else.23172	
	subi	sp, sp, 256	! block 159
	sw	ra, 0(sp)	! block 159
	jal	ra, setup_rect_reflection.2996	! block 159
	lw	ra, 0(sp)	! block 159
	addi	sp, sp, 256	! block 159
	jal	zero, beq_cont.23173	
beq_else.23172:
	li	t3, 2	! block 160
	bne	t2, t3, beq_else.23174	
	subi	sp, sp, 256	! block 161
	sw	ra, 0(sp)	! block 161
	jal	ra, setup_surface_reflection.2999	! block 161
	lw	ra, 0(sp)	! block 161
	addi	sp, sp, 256	! block 161
	jal	zero, beq_cont.23175	
beq_else.23174:
beq_cont.23175:
beq_cont.23173:
beq_cont.23171:
	jal	zero, beq_cont.23169	
beq_else.23168:
beq_cont.23169:
	jal	zero, bge_cont.23167	
bge_else.23166:
bge_cont.23167:
	la	t0, scan_pitch.2481	
	flw	f0, 0(t0)	! block 167
	la	t0, image_center.2480	
	lw	t0, 4(t0)	! block 167
	sub	t0, zero, t0	! block 167
	itof	f1, t0	! block 167
	fmul	f3, f0, f1	! block 167
	la	t0, screeny_dir.2485	
	flw	f0, 0(t0)	! block 167
	fmul	f0, f0, f3	! block 167
	la	t0, screenz_dir.2486	
	flw	f1, 0(t0)	! block 167
	fadd	f0, f0, f1	! block 167
	la	t0, screeny_dir.2485	
	flw	f1, 4(t0)	! block 167
	fmul	f1, f1, f3	! block 167
	la	t0, screenz_dir.2486	
	flw	f2, 4(t0)	! block 167
	fadd	f1, f1, f2	! block 167
	la	t0, screeny_dir.2485	
	flw	f2, 8(t0)	! block 167
	fmul	f2, f2, f3	! block 167
	la	t0, screenz_dir.2486	
	flw	f3, 8(t0)	! block 167
	fadd	f2, f2, f3	! block 167
	la	t0, image_size.2479	
	lw	t0, 0(t0)	! block 167
	subi	t1, t0, 1	! block 167
	lw	t0, -100(sp)	! block 167
	mv	t2, zero	! block 167
	subi	sp, sp, 256	! block 167
	sw	ra, 0(sp)	! block 167
	jal	ra, pretrace_pixels.2919	! block 167
	lw	ra, 0(sp)	! block 167
	addi	sp, sp, 256	! block 167
	li	t0, 0	! block 167
	sw	t0, -256(sp)	! block 167
	lw	t0, -52(sp)	! block 167
	sw	t0, -260(sp)	! block 167
	lw	t0, -100(sp)	! block 167
	sw	t0, -264(sp)	! block 167
	lw	t0, -148(sp)	! block 167
	sw	t0, -268(sp)	! block 167
	li	t0, 2	! block 167
	sw	t0, -272(sp)	! block 167
	lw	t0, -4(sp)	! block 167
	sw	t0, -276(sp)	! block 167
loop.19794:
	la	t0, image_size.2479	
	lw	t1, 4(t0)	! block 168
	lw	t0, -256(sp)	! block 168
	blt	t0, t1, bge_else.23176	
	ret
bge_else.23176:
	subi	t1, t1, 1	! block 170
	lw	t0, -256(sp)	! block 170
	blt	t0, t1, bge_else.23177	
	jal	zero, bge_cont.23178	
bge_else.23177:
	lw	t0, -256(sp)	! block 172
	addi	t1, t0, 1	! block 172
	la	t0, scan_pitch.2481	
	flw	f0, 0(t0)	! block 172
	la	t0, image_center.2480	
	lw	t0, 4(t0)	! block 172
	sub	t0, t1, t0	! block 172
	itof	f1, t0	! block 172
	fmul	f3, f0, f1	! block 172
	la	t0, screeny_dir.2485	
	flw	f0, 0(t0)	! block 172
	fmul	f0, f0, f3	! block 172
	la	t0, screenz_dir.2486	
	flw	f1, 0(t0)	! block 172
	fadd	f0, f0, f1	! block 172
	la	t0, screeny_dir.2485	
	flw	f1, 4(t0)	! block 172
	fmul	f1, f1, f3	! block 172
	la	t0, screenz_dir.2486	
	flw	f2, 4(t0)	! block 172
	fadd	f1, f1, f2	! block 172
	la	t0, screeny_dir.2485	
	flw	f2, 8(t0)	! block 172
	fmul	f2, f2, f3	! block 172
	la	t0, screenz_dir.2486	
	flw	f3, 8(t0)	! block 172
	fadd	f2, f2, f3	! block 172
	la	t0, image_size.2479	
	lw	t0, 0(t0)	! block 172
	subi	t1, t0, 1	! block 172
	lw	t0, -268(sp)	! block 172
	lw	t2, -272(sp)	! block 172
	subi	sp, sp, 280	! block 172
	sw	ra, 0(sp)	! block 172
	jal	ra, pretrace_pixels.2919	! block 172
	lw	ra, 0(sp)	! block 172
	addi	sp, sp, 280	! block 172
bge_cont.23178:
	mv	t0, zero	! block 173
	lw	t1, -256(sp)	! block 173
	lw	t2, -260(sp)	! block 173
	lw	t3, -264(sp)	! block 173
	lw	t4, -268(sp)	! block 173
	lw	t5, -276(sp)	! block 173
	subi	sp, sp, 280	! block 173
	sw	ra, 0(sp)	! block 173
	jal	ra, scan_pixel.2930	! block 173
	lw	ra, 0(sp)	! block 173
	addi	sp, sp, 280	! block 173
	lw	t0, -256(sp)	! block 173
	addi	t2, t0, 1	! block 173
	lw	t0, -272(sp)	! block 173
	addi	t0, t0, 2	! block 173
	li	t1, 5	! block 173
	blt	t0, t1, bge_else.23179	
	subi	t1, t0, 5	! block 174
	jal	zero, bge_cont.23180	
bge_else.23179:
	mv	t1, t0	! block 175
bge_cont.23180:
	mv	t5, t2	! block 176
	lw	t4, -264(sp)	! block 176
	lw	t3, -268(sp)	! block 176
	lw	t0, -260(sp)	! block 176
	lw	t2, -276(sp)	! block 176
	sw	t5, -256(sp)	! block 176
	sw	t4, -260(sp)	! block 176
	sw	t3, -264(sp)	! block 176
	sw	t0, -268(sp)	! block 176
	sw	t1, -272(sp)	! block 176
	sw	t2, -276(sp)	! block 176
	beq zero, zero, 	loop.19794
_min_caml_start: # main entry point
	subi sp, sp, 4
	sw ra, 0(sp)
#	main program starts
	li	t0, 256	! block 1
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
