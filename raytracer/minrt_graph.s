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
l.6933:	 # 3.141593
	.word	1078530011
	.align 2
l.6929:	 # 128.000000
	.word	1124073472
	.align 2
l.6896:	 # 0.900000
	.word	1063675494
	.align 2
l.6895:	 # 0.200000
	.word	1045220557
	.align 2
l.6793:	 # 150.000000
	.word	1125515264
	.align 2
l.6790:	 # -150.000000
	.word	-1021968384
	.align 2
l.6774:	 # 0.100000
	.word	1036831949
	.align 2
l.6771:	 # -2.000000
	.word	-1073741824
	.align 2
l.6769:	 # 0.003906
	.word	998244352
	.align 2
l.6747:	 # 20.000000
	.word	1101004800
	.align 2
l.6746:	 # 0.050000
	.word	1028443341
	.align 2
l.6742:	 # 0.250000
	.word	1048576000
	.align 2
l.6737:	 # 10.000000
	.word	1092616192
	.align 2
l.6732:	 # 0.300000
	.word	1050253722
	.align 2
l.6731:	 # 255.000000
	.word	1132396544
	.align 2
l.6730:	 # 0.500000
	.word	1056964608
	.align 2
l.6729:	 # 0.150000
	.word	1041865114
	.align 2
l.6724:	 # 3.141593
	.word	1078530011
	.align 2
l.6723:	 # 30.000000
	.word	1106247680
	.align 2
l.6721:	 # 15.000000
	.word	1097859072
	.align 2
l.6720:	 # 0.000100
	.word	953267991
	.align 2
l.6668:	 # 100000000.000000
	.word	1287568416
	.align 2
l.6664:	 # 1000000000.000000
	.word	1315859240
	.align 2
l.6644:	 # -0.100000
	.word	-1110651699
	.align 2
l.6631:	 # 0.010000
	.word	1008981770
	.align 2
l.6630:	 # -0.200000
	.word	-1102263091
	.align 2
l.6390:	 # -200.000000
	.word	-1018691584
	.align 2
l.6388:	 # 200.000000
	.word	1128792064
	.align 2
l.6384:	 # 0.017453
	.word	1016003125
	.align 2
l.6299:	 # -1.000000
	.word	-1082130432
	.align 2
l.6292:	 # 0.437500
	.word	1054867456
	.align 2
l.6289:	 # 2.437500
	.word	1075576832
	.align 2
l.6278:	 # 1.570796
	.word	1070141403
	.align 2
l.6275:	 # 0.785398
	.word	1061752795
	.align 2
l.6272:	 # 6.283185
	.word	1086918619
	.align 2
l.6269:	 # 0.000000
	.word	0
	.align 2
l.6267:	 # 9.000000
	.word	1091567616
	.align 2
l.6265:	 # 7.000000
	.word	1088421888
	.align 2
l.6263:	 # 5.000000
	.word	1084227584
	.align 2
l.6261:	 # 3.000000
	.word	1077936128
	.align 2
l.6259:	 # 40320.000000
	.word	1193115648
	.align 2
l.6257:	 # 720.000000
	.word	1144258560
	.align 2
l.6255:	 # 24.000000
	.word	1103101952
	.align 2
l.6253:	 # 2.000000
	.word	1073741824
	.align 2
l.6252:	 # 1.000000
	.word	1065353216
	.align 2
l.6250:	 # 362880.000000
	.word	1219571712
	.align 2
l.6248:	 # 5040.000000
	.word	1167949824
	.align 2
l.6246:	 # 120.000000
	.word	1123024896
	.align 2
l.6244:	 # 6.000000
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
	la	tmp, l.6244	
	flw	f1, 0(tmp)	! block 1
	finv	f1, f1	! block 1
	fmul	f1, f5, f1	! block 1
	fsub	f1, f0, f1	! block 1
	la	tmp, l.6246	
	flw	f0, 0(tmp)	! block 1
	finv	f0, f0	! block 1
	fmul	f0, f4, f0	! block 1
	fadd	f1, f1, f0	! block 1
	la	tmp, l.6248	
	flw	f0, 0(tmp)	! block 1
	finv	f0, f0	! block 1
	fmul	f0, f3, f0	! block 1
	fsub	f1, f1, f0	! block 1
	la	tmp, l.6250	
	flw	f0, 0(tmp)	! block 1
	finv	f0, f0	! block 1
	fmul	f0, f2, f0	! block 1
	fadd	f0, f1, f0	! block 1
	ret
cos_taylor.2480:
	fmul	f5, f0, f0	! block 1
	fmul	f4, f5, f5	! block 1
	fmul	f3, f5, f4	! block 1
	fmul	f2, f4, f4	! block 1
	la	tmp, l.6252	
	flw	f1, 0(tmp)	! block 1
	la	tmp, l.6253	
	flw	f0, 0(tmp)	! block 1
	finv	f0, f0	! block 1
	fmul	f0, f5, f0	! block 1
	fsub	f1, f1, f0	! block 1
	la	tmp, l.6255	
	flw	f0, 0(tmp)	! block 1
	finv	f0, f0	! block 1
	fmul	f0, f4, f0	! block 1
	fadd	f1, f1, f0	! block 1
	la	tmp, l.6257	
	flw	f0, 0(tmp)	! block 1
	finv	f0, f0	! block 1
	fmul	f0, f3, f0	! block 1
	fsub	f1, f1, f0	! block 1
	la	tmp, l.6259	
	flw	f0, 0(tmp)	! block 1
	finv	f0, f0	! block 1
	fmul	f0, f2, f0	! block 1
	fadd	f0, f1, f0	! block 1
	ret
atan_taylor.2482:
	fmul	f1, f0, f0	! block 1
	fmul	f5, f0, f1	! block 1
	fmul	f4, f1, f5	! block 1
	fmul	f3, f1, f4	! block 1
	fmul	f2, f1, f3	! block 1
	la	tmp, l.6261	
	flw	f1, 0(tmp)	! block 1
	finv	f1, f1	! block 1
	fmul	f1, f5, f1	! block 1
	fsub	f1, f0, f1	! block 1
	la	tmp, l.6263	
	flw	f0, 0(tmp)	! block 1
	finv	f0, f0	! block 1
	fmul	f0, f4, f0	! block 1
	fadd	f1, f1, f0	! block 1
	la	tmp, l.6265	
	flw	f0, 0(tmp)	! block 1
	finv	f0, f0	! block 1
	fmul	f0, f3, f0	! block 1
	fsub	f1, f1, f0	! block 1
	la	tmp, l.6267	
	flw	f0, 0(tmp)	! block 1
	finv	f0, f0	! block 1
	fmul	f0, f2, f0	! block 1
	fadd	f0, f1, f0	! block 1
	ret
normalize.2484:
	la	tmp, l.6269	
	flw	f1, 0(tmp)	! block 1
	fless	t1, f1, f0	! block 1
	li	t0, 0	! block 1
	bne	t1, t0, beq_else.11299	
	la	tmp, l.6272	
	flw	f1, 0(tmp)	! block 2
	fadd	f0, f1, f0	! block 2
	jal	zero, normalize.2484	! block 2
beq_else.11299:
	la	tmp, l.6272	
	flw	f1, 0(tmp)	! block 3
	fless	t1, f1, f0	! block 3
	li	t0, 0	! block 3
	bne	t1, t0, beq_else.11300	
	ret
beq_else.11300:
	fsub	f0, f0, f1	! block 5
	jal	zero, normalize.2484	! block 5
sin_reduce_to_pi_quarter.2486:
	la	tmp, l.6275	
	flw	f1, 0(tmp)	! block 1
	fless	t1, f0, f1	! block 1
	li	t0, 0	! block 1
	bne	t1, t0, beq_else.11301	
	la	tmp, l.6278	
	flw	f1, 0(tmp)	! block 2
	fsub	f0, f1, f0	! block 2
	jal	zero, cos_taylor.2480	! block 2
beq_else.11301:
	jal	zero, sin_taylor.2478	! block 3
sin_reduce_to_pi_half.2488:
	flw	f2, 8(t6)	! block 1
	la	tmp, l.6278	
	flw	f1, 0(tmp)	! block 1
	fless	t1, f0, f1	! block 1
	li	t0, 0	! block 1
	bne	t1, t0, beq_else.11302	
	fsub	f0, f2, f0	! block 2
	jal	zero, sin_reduce_to_pi_quarter.2486	! block 2
beq_else.11302:
	jal	zero, sin_reduce_to_pi_quarter.2486	! block 3
sin_reduce_to_pi.2490:
	lw	t0, 12(t6)	! block 1
	flw	f1, 8(t6)	! block 1
	fless	t2, f0, f1	! block 1
	li	t1, 0	! block 1
	bne	t2, t1, beq_else.11303	
	fsub	f0, f0, f1	! block 2
	mv	t6, t0	! block 2
	subi	sp, sp, 8	! block 2
	sw	ra, 0(sp)	! block 2
	lw	tmp, 0(t6)	! block 2
	jalr	ra, tmp, 0	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 8	! block 2
	fneg	f0, f0	! block 2
	ret
beq_else.11303:
	mv	t6, t0	! block 3
	lw	tmp, 0(t6)	! block 3
	jalr	zero, tmp, 0	! block 3
sin.2492:
	sw	s2, -4(sp)	! block 1
	lw	s2, 4(t6)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, normalize.2484	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	mv	t6, s2	! block 1
	lw	s2, -4(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	zero, tmp, 0	! block 1
cos_reduce_to_pi_quarter.2494:
	la	tmp, l.6275	
	flw	f1, 0(tmp)	! block 1
	fless	t1, f0, f1	! block 1
	li	t0, 0	! block 1
	bne	t1, t0, beq_else.11304	
	la	tmp, l.6278	
	flw	f1, 0(tmp)	! block 2
	fsub	f0, f1, f0	! block 2
	jal	zero, sin_taylor.2478	! block 2
beq_else.11304:
	jal	zero, cos_taylor.2480	! block 3
cos_reduce_to_pi_half.2496:
	flw	f2, 8(t6)	! block 1
	la	tmp, l.6278	
	flw	f1, 0(tmp)	! block 1
	fless	t1, f0, f1	! block 1
	li	t0, 0	! block 1
	bne	t1, t0, beq_else.11305	
	fsub	f0, f2, f0	! block 2
	subi	sp, sp, 8	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, cos_reduce_to_pi_quarter.2494	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 8	! block 2
	fneg	f0, f0	! block 2
	ret
beq_else.11305:
	jal	zero, cos_reduce_to_pi_quarter.2494	! block 3
cos_reduce_to_pi.2498:
	flw	f1, 8(t6)	! block 1
	lw	t6, 4(t6)	! block 1
	fless	t1, f0, f1	! block 1
	li	t0, 0	! block 1
	bne	t1, t0, beq_else.11306	
	fsub	f0, f0, f1	! block 2
	subi	sp, sp, 8	! block 2
	sw	ra, 0(sp)	! block 2
	lw	tmp, 0(t6)	! block 2
	jalr	ra, tmp, 0	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 8	! block 2
	fneg	f0, f0	! block 2
	ret
beq_else.11306:
	lw	tmp, 0(t6)	! block 3
	jalr	zero, tmp, 0	! block 3
cos.2500:
	sw	s2, -4(sp)	! block 1
	lw	s2, 4(t6)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, normalize.2484	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	mv	t6, s2	! block 1
	lw	s2, -4(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	zero, tmp, 0	! block 1
atan_reduce.2502:
	la	tmp, l.6289	
	flw	f1, 0(tmp)	! block 1
	fless	t0, f0, f1	! block 1
	li	t1, 0	! block 1
	bne	t0, t1, beq_else.11307	
	la	tmp, l.6278	
	flw	f1, 0(tmp)	! block 2
	fsw	f1, -4(sp)	! block 2
	la	tmp, l.6252	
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
beq_else.11307:
	la	tmp, l.6292	
	flw	f1, 0(tmp)	! block 3
	fless	t0, f0, f1	! block 3
	li	t1, 0	! block 3
	bne	t0, t1, beq_else.11308	
	la	tmp, l.6275	
	flw	f1, 0(tmp)	! block 4
	fsw	f1, -8(sp)	! block 4
	la	tmp, l.6252	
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
beq_else.11308:
	jal	zero, atan_taylor.2482	! block 5
atan.2504:
	la	tmp, l.6269	
	flw	f1, 0(tmp)	! block 1
	fless	t1, f1, f0	! block 1
	li	t0, 0	! block 1
	bne	t1, t0, beq_else.11309	
	fneg	f0, f0	! block 2
	subi	sp, sp, 8	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, atan_reduce.2502	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 8	! block 2
	fneg	f0, f0	! block 2
	ret
beq_else.11309:
	jal	zero, atan_reduce.2502	! block 3
convert_num_to_char.6006:
	addi	t0, t0, 48	! block 1
	ret
rest.6008:
	sw	s2, -4(sp)	! block 1
	mv	s2, t1	! block 1
	li	t1, 10	! block 1
	blt	s2, t1, bge_else.11310	
	addi	t0, t0, 1	! block 2
	subi	t1, s2, 10	! block 2
	lw	s2, -4(sp)	! block 2
	jal	zero, rest.6008	! block 2
bge_else.11310:
	li	t1, 0	! block 3
	bne	t2, t1, beq_else.11311	
	blt	t1, t0, bge_else.11313	
	jal	zero, bge_cont.11314	
bge_else.11313:
	subi	sp, sp, 8	! block 7
	sw	ra, 0(sp)	! block 7
	jal	ra, convert_num_to_char.6006	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 8	! block 7
	print_char	t0	! block 7
bge_cont.11314:
	jal	zero, beq_cont.11312	
beq_else.11311:
	subi	sp, sp, 8	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, convert_num_to_char.6006	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 8	! block 5
	print_char	t0	! block 5
beq_cont.11312:
	mv	t0, s2	! block 9
	subi	sp, sp, 8	! block 9
	sw	ra, 0(sp)	! block 9
	jal	ra, convert_num_to_char.6006	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 8	! block 9
	print_char	t0	! block 9
	lw	s2, -4(sp)	! block 9
	ret
hundred.6012:
	sw	s2, -4(sp)	! block 1
	sw	t2, -8(sp)	! block 1
	mv	s2, t1	! block 1
	li	t1, 100	! block 1
	blt	s2, t1, bge_else.11315	
	li	t2, 1	! block 2
	addi	t0, t0, 1	! block 2
	subi	t1, s2, 100	! block 2
	lw	s2, -4(sp)	! block 2
	jal	zero, hundred.6012	! block 2
bge_else.11315:
	li	t1, 0	! block 3
	blt	t1, t0, bge_else.11316	
	jal	zero, bge_cont.11317	
bge_else.11316:
	subi	sp, sp, 16	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, convert_num_to_char.6006	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 16	! block 5
	print_char	t0	! block 5
bge_cont.11317:
	li	t0, 0	! block 6
	mv	t1, s2	! block 6
	lw	t2, -8(sp)	! block 6
	lw	s2, -4(sp)	! block 6
	jal	zero, rest.6008	! block 6
print_int.2506:
	mv	t1, t0	! block 1
	li	t0, 0	! block 1
	mv	t2, t0	! block 1
	jal	zero, hundred.6012	! block 1
sgn.2538:
	fiszero	t1, f0	! block 1
	li	t0, 0	! block 1
	bne	t1, t0, beq_else.11318	
	fispos	t1, f0	! block 2
	li	t0, 0	! block 2
	bne	t1, t0, beq_else.11319	
	la	tmp, l.6299	
	flw	f0, 0(tmp)	! block 4
	ret
beq_else.11319:
	la	tmp, l.6252	
	flw	f0, 0(tmp)	! block 5
	ret
beq_else.11318:
	la	tmp, l.6269	
	flw	f0, 0(tmp)	! block 3
	ret
fneg_cond.2540:
	li	t1, 0	! block 1
	bne	t0, t1, beq_else.11320	
	fneg	f0, f0	! block 2
	ret
beq_else.11320:
	ret
add_mod5.2543:
	add	t0, t0, t1	! block 1
	li	t1, 5	! block 1
	blt	t0, t1, bge_else.11321	
	subi	t0, t0, 5	! block 2
	ret
bge_else.11321:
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
	fiszero	t3, f0	! block 1
	li	t2, 0	! block 1
	bne	t3, t2, beq_else.11322	
	bne	t1, t2, beq_else.11324	
	la	tmp, l.6252	
	flw	f1, 0(tmp)	! block 4
	finv	f0, f0	! block 4
	fmul	f1, f1, f0	! block 4
	jal	zero, beq_cont.11325	
beq_else.11324:
	la	tmp, l.6299	
	flw	f1, 0(tmp)	! block 5
	finv	f0, f0	! block 5
	fmul	f1, f1, f0	! block 5
beq_cont.11325:
	jal	zero, beq_cont.11323	
beq_else.11322:
	la	tmp, l.6252	
	flw	f1, 0(tmp)	! block 3
beq_cont.11323:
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
	fadd	f2, f2, f0	! block 1
	flw	f1, 8(t0)	! block 1
	flw	f0, 8(t1)	! block 1
	fmul	f0, f1, f0	! block 1
	fadd	f0, f2, f0	! block 1
	ret
veciprod2.2565:
	flw	f3, 0(t0)	! block 1
	fmul	f3, f3, f0	! block 1
	flw	f0, 4(t0)	! block 1
	fmul	f0, f0, f1	! block 1
	fadd	f1, f3, f0	! block 1
	flw	f0, 8(t0)	! block 1
	fmul	f0, f0, f2	! block 1
	fadd	f0, f1, f0	! block 1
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
	ret
d_const.2647:
	mv	t0, t1	! block 1
	ret
r_surface_id.2649:
	ret
r_dvec.2651:
	mv	t0, t1	! block 1
	ret
r_bright.2653:
	ret
rad.2655:
	la	tmp, l.6384	
	flw	f1, 0(tmp)	! block 1
	fmul	f0, f0, f1	! block 1
	ret
read_screen_settings.2657:
	fsw	f15, -4(sp)	! block 1
	fsw	f14, -8(sp)	! block 1
	fsw	f13, -12(sp)	! block 1
	fsw	f12, -16(sp)	! block 1
	sw	s2, -20(sp)	! block 1
	sw	s1, -24(sp)	! block 1
	sw	s0, -28(sp)	! block 1
	lw	s2, 28(t6)	! block 1
	lw	t0, 24(t6)	! block 1
	sw	t0, -32(sp)	! block 1
	lw	s1, 20(t6)	! block 1
	lw	t0, 16(t6)	! block 1
	sw	t0, -36(sp)	! block 1
	lw	t0, 12(t6)	! block 1
	sw	t0, -40(sp)	! block 1
	lw	s0, 8(t6)	! block 1
	lw	t0, 4(t6)	! block 1
	sw	t0, -44(sp)	! block 1
	read_float	f0	! block 1
	fsw	f0, 0(s0)	! block 1
	read_float	f0	! block 1
	fsw	f0, 4(s0)	! block 1
	read_float	f0	! block 1
	fsw	f0, 8(s0)	! block 1
	read_float	f0	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, rad.2655	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	fmv	f13, f0	! block 1
	lw	t6, -44(sp)	! block 1
	fmv	f0, f13	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	fmv	f12, f0	! block 1
	lw	t6, -32(sp)	! block 1
	fmv	f0, f13	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	fmv	f14, f0	! block 1
	read_float	f0	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, rad.2655	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	fmv	f15, f0	! block 1
	lw	t6, -44(sp)	! block 1
	fmv	f0, f15	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	fmv	f13, f0	! block 1
	lw	t6, -32(sp)	! block 1
	fmv	f0, f15	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	fmul	f1, f12, f0	! block 1
	la	tmp, l.6388	
	flw	f2, 0(tmp)	! block 1
	fmul	f1, f1, f2	! block 1
	fsw	f1, 0(s1)	! block 1
	la	tmp, l.6390	
	flw	f1, 0(tmp)	! block 1
	fmul	f1, f1, f14	! block 1
	fsw	f1, 4(s1)	! block 1
	fmul	f1, f12, f13	! block 1
	la	tmp, l.6388	
	flw	f2, 0(tmp)	! block 1
	fmul	f1, f1, f2	! block 1
	fsw	f1, 8(s1)	! block 1
	lw	t0, -40(sp)	! block 1
	fsw	f13, 0(t0)	! block 1
	la	tmp, l.6269	
	flw	f1, 0(tmp)	! block 1
	lw	t0, -40(sp)	! block 1
	fsw	f1, 4(t0)	! block 1
	fneg	f1, f0	! block 1
	lw	t0, -40(sp)	! block 1
	fsw	f1, 8(t0)	! block 1
	fneg	f1, f14	! block 1
	fmul	f0, f1, f0	! block 1
	lw	t0, -36(sp)	! block 1
	fsw	f0, 0(t0)	! block 1
	fneg	f0, f12	! block 1
	lw	t0, -36(sp)	! block 1
	fsw	f0, 4(t0)	! block 1
	fneg	f0, f14	! block 1
	fmul	f0, f0, f13	! block 1
	lw	t0, -36(sp)	! block 1
	fsw	f0, 8(t0)	! block 1
	flw	f0, 0(s0)	! block 1
	flw	f1, 0(s1)	! block 1
	fsub	f0, f0, f1	! block 1
	fsw	f0, 0(s2)	! block 1
	flw	f0, 4(s0)	! block 1
	flw	f1, 4(s1)	! block 1
	fsub	f0, f0, f1	! block 1
	fsw	f0, 4(s2)	! block 1
	flw	f0, 8(s0)	! block 1
	flw	f1, 8(s1)	! block 1
	fsub	f0, f0, f1	! block 1
	fsw	f0, 8(s2)	! block 1
	flw	f12, -16(sp)	! block 1
	flw	f13, -12(sp)	! block 1
	flw	f14, -8(sp)	! block 1
	flw	f15, -4(sp)	! block 1
	lw	s0, -28(sp)	! block 1
	lw	s1, -24(sp)	! block 1
	lw	s2, -20(sp)	! block 1
	ret
read_light.2659:
	fsw	f15, -4(sp)	! block 1
	fsw	f14, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	sw	s1, -16(sp)	! block 1
	sw	s0, -20(sp)	! block 1
	lw	s1, 16(t6)	! block 1
	lw	s2, 12(t6)	! block 1
	lw	s0, 8(t6)	! block 1
	lw	t0, 4(t6)	! block 1
	sw	t0, -24(sp)	! block 1
	read_int	t0	! block 1
	read_float	f0	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, rad.2655	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	fmv	f14, f0	! block 1
	mv	t6, s1	! block 1
	fmv	f0, f14	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	fneg	f0, f0	! block 1
	fsw	f0, 4(s2)	! block 1
	read_float	f0	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, rad.2655	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	fmv	f15, f0	! block 1
	mv	t6, s0	! block 1
	fmv	f0, f14	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	fmv	f14, f0	! block 1
	mv	t6, s1	! block 1
	fmv	f0, f15	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	fmul	f0, f14, f0	! block 1
	fsw	f0, 0(s2)	! block 1
	mv	t6, s0	! block 1
	fmv	f0, f15	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	fmul	f0, f14, f0	! block 1
	fsw	f0, 8(s2)	! block 1
	read_float	f0	! block 1
	lw	t0, -24(sp)	! block 1
	fsw	f0, 0(t0)	! block 1
	flw	f14, -8(sp)	! block 1
	flw	f15, -4(sp)	! block 1
	lw	s0, -20(sp)	! block 1
	lw	s1, -16(sp)	! block 1
	lw	s2, -12(sp)	! block 1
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
	sw	s0, -40(sp)	! block 1
	mv	s2, t1	! block 1
	mv	s1, t0	! block 1
	lw	s0, 8(t6)	! block 1
	lw	t0, 4(t6)	! block 1
	sw	t0, -44(sp)	! block 1
	flw	f0, 0(s2)	! block 1
	lw	t6, -44(sp)	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	fmv	f10, f0	! block 1
	flw	f0, 0(s2)	! block 1
	mv	t6, s0	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	fmv	f12, f0	! block 1
	flw	f0, 4(s2)	! block 1
	lw	t6, -44(sp)	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	fmv	f11, f0	! block 1
	flw	f0, 4(s2)	! block 1
	mv	t6, s0	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	fmv	f13, f0	! block 1
	flw	f0, 8(s2)	! block 1
	lw	t6, -44(sp)	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	fmv	f9, f0	! block 1
	flw	f0, 8(s2)	! block 1
	mv	t6, s0	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	fmul	f4, f11, f9	! block 1
	fmul	f5, f12, f13	! block 1
	fmul	f1, f5, f9	! block 1
	fmul	f2, f10, f0	! block 1
	fsub	f6, f1, f2	! block 1
	fmul	f7, f10, f13	! block 1
	fmul	f1, f7, f9	! block 1
	fmul	f2, f12, f0	! block 1
	fadd	f3, f1, f2	! block 1
	fmul	f14, f11, f0	! block 1
	fmul	f1, f5, f0	! block 1
	fmul	f2, f10, f9	! block 1
	fadd	f2, f1, f2	! block 1
	fmul	f0, f7, f0	! block 1
	fmul	f1, f9, f12	! block 1
	fsub	f9, f0, f1	! block 1
	fneg	f13, f13	! block 1
	fmul	f12, f11, f12	! block 1
	fmul	f11, f10, f11	! block 1
	flw	f5, 0(s1)	! block 1
	flw	f7, 4(s1)	! block 1
	flw	f10, 8(s1)	! block 1
	fsqr	f0, f4	! block 1
	fmul	f0, f0, f5	! block 1
	fsqr	f1, f14	! block 1
	fmul	f1, f1, f7	! block 1
	fadd	f0, f0, f1	! block 1
	fsqr	f1, f13	! block 1
	fmul	f1, f1, f10	! block 1
	fadd	f0, f0, f1	! block 1
	fsw	f0, 0(s1)	! block 1
	fsqr	f0, f6	! block 1
	fmul	f0, f0, f5	! block 1
	fsqr	f1, f2	! block 1
	fmul	f1, f1, f7	! block 1
	fadd	f0, f0, f1	! block 1
	fsqr	f1, f12	! block 1
	fmul	f1, f1, f10	! block 1
	fadd	f0, f0, f1	! block 1
	fsw	f0, 4(s1)	! block 1
	fsqr	f0, f3	! block 1
	fmul	f0, f0, f5	! block 1
	fsqr	f1, f9	! block 1
	fmul	f1, f1, f7	! block 1
	fadd	f0, f0, f1	! block 1
	fsqr	f1, f11	! block 1
	fmul	f1, f1, f10	! block 1
	fadd	f0, f0, f1	! block 1
	fsw	f0, 8(s1)	! block 1
	la	tmp, l.6253	
	flw	f1, 0(tmp)	! block 1
	fmul	f0, f5, f6	! block 1
	fmul	f15, f0, f3	! block 1
	fmul	f0, f7, f2	! block 1
	fmul	f0, f0, f9	! block 1
	fadd	f15, f15, f0	! block 1
	fmul	f0, f10, f12	! block 1
	fmul	f0, f0, f11	! block 1
	fadd	f0, f15, f0	! block 1
	fmul	f0, f1, f0	! block 1
	fsw	f0, 0(s2)	! block 1
	la	tmp, l.6253	
	flw	f1, 0(tmp)	! block 1
	fmul	f0, f5, f4	! block 1
	fmul	f0, f0, f3	! block 1
	fmul	f3, f7, f14	! block 1
	fmul	f3, f3, f9	! block 1
	fadd	f0, f0, f3	! block 1
	fmul	f3, f10, f13	! block 1
	fmul	f3, f3, f11	! block 1
	fadd	f0, f0, f3	! block 1
	fmul	f0, f1, f0	! block 1
	fsw	f0, 4(s2)	! block 1
	la	tmp, l.6253	
	flw	f3, 0(tmp)	! block 1
	fmul	f0, f5, f4	! block 1
	fmul	f0, f0, f6	! block 1
	fmul	f1, f7, f14	! block 1
	fmul	f1, f1, f2	! block 1
	fadd	f0, f0, f1	! block 1
	fmul	f1, f10, f13	! block 1
	fmul	f1, f1, f12	! block 1
	fadd	f0, f0, f1	! block 1
	fmul	f0, f3, f0	! block 1
	fsw	f0, 8(s2)	! block 1
	flw	f9, -28(sp)	! block 1
	flw	f10, -24(sp)	! block 1
	flw	f11, -20(sp)	! block 1
	flw	f12, -16(sp)	! block 1
	flw	f13, -12(sp)	! block 1
	flw	f14, -8(sp)	! block 1
	flw	f15, -4(sp)	! block 1
	lw	s0, -40(sp)	! block 1
	lw	s1, -36(sp)	! block 1
	lw	s2, -32(sp)	! block 1
	ret
read_nth_object.2664:
	fsw	f8, -4(sp)	! block 1
	sw	s2, -8(sp)	! block 1
	sw	s1, -12(sp)	! block 1
	sw	s0, -16(sp)	! block 1
	sw	t0, -20(sp)	! block 1
	lw	t0, 8(t6)	! block 1
	sw	t0, -24(sp)	! block 1
	lw	t0, 4(t6)	! block 1
	sw	t0, -28(sp)	! block 1
	read_int	t0	! block 1
	sw	t0, -32(sp)	! block 1
	li	t0, -1	! block 1
	lw	t1, -32(sp)	! block 1
	bne	t1, t0, beq_else.11326	
	li	t0, 0	! block 2
	flw	f8, -4(sp)	! block 2
	lw	s0, -16(sp)	! block 2
	lw	s1, -12(sp)	! block 2
	lw	s2, -8(sp)	! block 2
	ret
beq_else.11326:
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
	li	t0, 0	! block 3
	lw	t1, -44(sp)	! block 3
	bne	t1, t0, beq_else.11327	
	jal	zero, beq_cont.11328	
beq_else.11327:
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
beq_cont.11328:
	li	t0, 2	! block 6
	lw	t1, -36(sp)	! block 6
	bne	t1, t0, beq_else.11329	
	li	t0, 1	! block 7
	sw	t0, -60(sp)	! block 7
	jal	zero, beq_cont.11330	
beq_else.11329:
	lw	t0, -48(sp)	! block 8
	sw	t0, -60(sp)	! block 8
beq_cont.11330:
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
	bne	t1, t0, beq_else.11331	
	flw	f8, 0(s0)	! block 10
	fiszero	t0, f8	! block 10
	li	t1, 0	! block 10
	bne	t0, t1, beq_else.11333	
	fmv	f0, f8	! block 12
	subi	sp, sp, 64	! block 12
	sw	ra, 0(sp)	! block 12
	jal	ra, sgn.2538	! block 12
	lw	ra, 0(sp)	! block 12
	addi	sp, sp, 64	! block 12
	fsqr	f1, f8	! block 12
	finv	f1, f1	! block 12
	fmul	f0, f0, f1	! block 12
	jal	zero, beq_cont.11334	
beq_else.11333:
	la	tmp, l.6269	
	flw	f0, 0(tmp)	! block 13
beq_cont.11334:
	fsw	f0, 0(s0)	! block 14
	flw	f8, 4(s0)	! block 14
	fiszero	t0, f8	! block 14
	li	t1, 0	! block 14
	bne	t0, t1, beq_else.11335	
	fmv	f0, f8	! block 15
	subi	sp, sp, 64	! block 15
	sw	ra, 0(sp)	! block 15
	jal	ra, sgn.2538	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 64	! block 15
	fsqr	f1, f8	! block 15
	finv	f1, f1	! block 15
	fmul	f0, f0, f1	! block 15
	jal	zero, beq_cont.11336	
beq_else.11335:
	la	tmp, l.6269	
	flw	f0, 0(tmp)	! block 16
beq_cont.11336:
	fsw	f0, 4(s0)	! block 17
	flw	f8, 8(s0)	! block 17
	fiszero	t0, f8	! block 17
	li	t1, 0	! block 17
	bne	t0, t1, beq_else.11337	
	fmv	f0, f8	! block 18
	subi	sp, sp, 64	! block 18
	sw	ra, 0(sp)	! block 18
	jal	ra, sgn.2538	! block 18
	lw	ra, 0(sp)	! block 18
	addi	sp, sp, 64	! block 18
	fsqr	f1, f8	! block 18
	finv	f1, f1	! block 18
	fmul	f0, f0, f1	! block 18
	jal	zero, beq_cont.11338	
beq_else.11337:
	la	tmp, l.6269	
	flw	f0, 0(tmp)	! block 19
beq_cont.11338:
	fsw	f0, 8(s0)	! block 20
	jal	zero, beq_cont.11332	
beq_else.11331:
	li	t0, 2	! block 11
	lw	t1, -36(sp)	! block 11
	bne	t1, t0, beq_else.11339	
	lw	t0, -48(sp)	! block 21
	xori	t1, t0, 1	! block 21
	mv	t0, s0	! block 21
	subi	sp, sp, 64	! block 21
	sw	ra, 0(sp)	! block 21
	jal	ra, vecunit_sgn.2559	! block 21
	lw	ra, 0(sp)	! block 21
	addi	sp, sp, 64	! block 21
	jal	zero, beq_cont.11340	
beq_else.11339:
beq_cont.11340:
beq_cont.11332:
	li	t0, 0	! block 24
	lw	t1, -44(sp)	! block 24
	bne	t1, t0, beq_else.11341	
	jal	zero, beq_cont.11342	
beq_else.11341:
	lw	t6, -24(sp)	! block 26
	mv	t0, s0	! block 26
	mv	t1, s1	! block 26
	subi	sp, sp, 64	! block 26
	sw	ra, 0(sp)	! block 26
	lw	tmp, 0(t6)	! block 26
	jalr	ra, tmp, 0	! block 26
	lw	ra, 0(sp)	! block 26
	addi	sp, sp, 64	! block 26
beq_cont.11342:
	li	t0, 1	! block 27
	flw	f8, -4(sp)	! block 27
	lw	s0, -16(sp)	! block 27
	lw	s1, -12(sp)	! block 27
	lw	s2, -8(sp)	! block 27
	ret
read_object.2666:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	mv	s2, t0	! block 1
	mv	s1, t6	! block 1
	lw	t6, 8(s1)	! block 1
	lw	t0, 4(s1)	! block 1
	sw	t0, -12(sp)	! block 1
	li	t0, 60	! block 1
	blt	s2, t0, bge_else.11343	
	lw	s1, -8(sp)	! block 2
	lw	s2, -4(sp)	! block 2
	ret
bge_else.11343:
	mv	t0, s2	! block 3
	subi	sp, sp, 16	! block 3
	sw	ra, 0(sp)	! block 3
	lw	tmp, 0(t6)	! block 3
	jalr	ra, tmp, 0	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 16	! block 3
	li	t1, 0	! block 3
	bne	t0, t1, beq_else.11344	
	lw	t0, -12(sp)	! block 4
	sw	s2, 0(t0)	! block 4
	lw	s1, -8(sp)	! block 4
	lw	s2, -4(sp)	! block 4
	ret
beq_else.11344:
	addi	t0, s2, 1	! block 5
	mv	t6, s1	! block 5
	lw	s1, -8(sp)	! block 5
	lw	s2, -4(sp)	! block 5
	lw	tmp, 0(t6)	! block 5
	jalr	zero, tmp, 0	! block 5
read_all_object.2668:
	lw	t6, 4(t6)	! block 1
	li	t0, 0	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	zero, tmp, 0	! block 1
read_net_item.2670:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	mv	s2, t0	! block 1
	read_int	s1	! block 1
	li	t1, -1	! block 1
	bne	s1, t1, beq_else.11345	
	addi	t0, s2, 1	! block 2
	lw	s1, -8(sp)	! block 2
	lw	s2, -4(sp)	! block 2
	jal	zero, min_caml_create_array	! block 2
beq_else.11345:
	addi	t0, s2, 1	! block 3
	subi	sp, sp, 16	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, read_net_item.2670	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 16	! block 3
	slli	t1, s2, 2	! block 3
	add	t1, t0, t1	! block 3
	sw	s1, 0(t1)	! block 3
	lw	s1, -8(sp)	! block 3
	lw	s2, -4(sp)	! block 3
	ret
read_or_network.2672:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	mv	s1, t0	! block 1
	li	t0, 0	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, read_net_item.2670	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	mv	s2, t0	! block 1
	lw	t0, 0(s2)	! block 1
	li	t1, -1	! block 1
	bne	t0, t1, beq_else.11346	
	addi	t0, s1, 1	! block 2
	mv	t1, s2	! block 2
	lw	s1, -8(sp)	! block 2
	lw	s2, -4(sp)	! block 2
	jal	zero, min_caml_create_array	! block 2
beq_else.11346:
	addi	t0, s1, 1	! block 3
	subi	sp, sp, 16	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, read_or_network.2672	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 16	! block 3
	slli	t1, s1, 2	! block 3
	add	t1, t0, t1	! block 3
	sw	s2, 0(t1)	! block 3
	lw	s1, -8(sp)	! block 3
	lw	s2, -4(sp)	! block 3
	ret
read_and_network.2674:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	mv	s2, t0	! block 1
	mv	s1, t6	! block 1
	lw	t0, 4(s1)	! block 1
	sw	t0, -12(sp)	! block 1
	li	t0, 0	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, read_net_item.2670	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	lw	t1, 0(t0)	! block 1
	li	t2, -1	! block 1
	bne	t1, t2, beq_else.11347	
	lw	s1, -8(sp)	! block 2
	lw	s2, -4(sp)	! block 2
	ret
beq_else.11347:
	slli	t2, s2, 2	! block 3
	lw	t1, -12(sp)	! block 3
	add	t1, t1, t2	! block 3
	sw	t0, 0(t1)	! block 3
	addi	t0, s2, 1	! block 3
	mv	t6, s1	! block 3
	lw	s1, -8(sp)	! block 3
	lw	s2, -4(sp)	! block 3
	lw	tmp, 0(t6)	! block 3
	jalr	zero, tmp, 0	! block 3
read_parameter.2676:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
	lw	t0, 20(t6)	! block 1
	lw	s2, 16(t6)	! block 1
	lw	s0, 12(t6)	! block 1
	lw	s1, 8(t6)	! block 1
	lw	t1, 4(t6)	! block 1
	sw	t1, -16(sp)	! block 1
	mv	t6, t0	! block 1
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
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	li	t0, 0	! block 1
	mv	t6, s0	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	li	t0, 0	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, read_or_network.2672	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	lw	t1, -16(sp)	! block 1
	sw	t0, 0(t1)	! block 1
	lw	s0, -12(sp)	! block 1
	lw	s1, -8(sp)	! block 1
	lw	s2, -4(sp)	! block 1
	ret
solver_rect_surface.2678:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	fsw	f2, -12(sp)	! block 1
	fsw	f1, -16(sp)	! block 1
	fsw	f0, -20(sp)	! block 1
	sw	t4, -24(sp)	! block 1
	sw	t3, -28(sp)	! block 1
	mv	s2, t2	! block 1
	mv	s1, t1	! block 1
	sw	t0, -32(sp)	! block 1
	lw	t0, 4(t6)	! block 1
	sw	t0, -36(sp)	! block 1
	slli	t0, s2, 2	! block 1
	add	t0, s1, t0	! block 1
	flw	f0, 0(t0)	! block 1
	fiszero	t0, f0	! block 1
	li	t1, 0	! block 1
	bne	t0, t1, beq_else.11348	
	lw	t0, -32(sp)	! block 2
	subi	sp, sp, 40	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, o_param_abc.2600	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 40	! block 2
	sw	t0, -40(sp)	! block 2
	lw	t0, -32(sp)	! block 2
	subi	sp, sp, 48	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, o_isinvert.2590	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 48	! block 2
	slli	t1, s2, 2	! block 2
	add	t1, s1, t1	! block 2
	flw	f0, 0(t1)	! block 2
	fisneg	t1, f0	! block 2
	xor	t0, t0, t1	! block 2
	slli	t2, s2, 2	! block 2
	lw	t1, -40(sp)	! block 2
	add	t1, t1, t2	! block 2
	flw	f0, 0(t1)	! block 2
	subi	sp, sp, 48	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, fneg_cond.2540	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 48	! block 2
	flw	f1, -20(sp)	! block 2
	fsub	f0, f0, f1	! block 2
	slli	t0, s2, 2	! block 2
	add	t0, s1, t0	! block 2
	flw	f1, 0(t0)	! block 2
	finv	f1, f1	! block 2
	fmul	f2, f0, f1	! block 2
	lw	t0, -28(sp)	! block 2
	slli	t0, t0, 2	! block 2
	add	t0, s1, t0	! block 2
	flw	f0, 0(t0)	! block 2
	fmul	f0, f0, f2	! block 2
	flw	f1, -16(sp)	! block 2
	fadd	f0, f0, f1	! block 2
	fabs	f0, f0	! block 2
	lw	t0, -28(sp)	! block 2
	slli	t1, t0, 2	! block 2
	lw	t0, -40(sp)	! block 2
	add	t0, t0, t1	! block 2
	flw	f1, 0(t0)	! block 2
	fless	t0, f0, f1	! block 2
	li	t1, 0	! block 2
	bne	t0, t1, beq_else.11349	
	li	t0, 0	! block 4
	lw	s1, -8(sp)	! block 4
	lw	s2, -4(sp)	! block 4
	ret
beq_else.11349:
	lw	t0, -24(sp)	! block 5
	slli	t0, t0, 2	! block 5
	add	t0, s1, t0	! block 5
	flw	f0, 0(t0)	! block 5
	fmul	f0, f0, f2	! block 5
	flw	f1, -12(sp)	! block 5
	fadd	f0, f0, f1	! block 5
	fabs	f0, f0	! block 5
	lw	t0, -24(sp)	! block 5
	slli	t1, t0, 2	! block 5
	lw	t0, -40(sp)	! block 5
	add	t0, t0, t1	! block 5
	flw	f1, 0(t0)	! block 5
	fless	t0, f0, f1	! block 5
	li	t1, 0	! block 5
	bne	t0, t1, beq_else.11350	
	li	t0, 0	! block 6
	lw	s1, -8(sp)	! block 6
	lw	s2, -4(sp)	! block 6
	ret
beq_else.11350:
	lw	t0, -36(sp)	! block 7
	fsw	f2, 0(t0)	! block 7
	li	t0, 1	! block 7
	lw	s1, -8(sp)	! block 7
	lw	s2, -4(sp)	! block 7
	ret
beq_else.11348:
	li	t0, 0	! block 3
	lw	s1, -8(sp)	! block 3
	lw	s2, -4(sp)	! block 3
	ret
solver_rect.2687:
	fsw	f15, -4(sp)	! block 1
	fsw	f14, -8(sp)	! block 1
	fsw	f13, -12(sp)	! block 1
	fmv	f15, f2	! block 1
	fmv	f13, f1	! block 1
	fmv	f14, f0	! block 1
	sw	t1, -16(sp)	! block 1
	sw	t0, -20(sp)	! block 1
	lw	t0, 4(t6)	! block 1
	sw	t0, -24(sp)	! block 1
	li	t2, 0	! block 1
	li	t3, 1	! block 1
	li	t4, 2	! block 1
	lw	t6, -24(sp)	! block 1
	lw	t0, -20(sp)	! block 1
	lw	t1, -16(sp)	! block 1
	fmv	f0, f14	! block 1
	fmv	f1, f13	! block 1
	fmv	f2, f15	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	li	t4, 0	! block 1
	bne	t0, t4, beq_else.11351	
	li	t2, 1	! block 2
	li	t3, 2	! block 2
	lw	t6, -24(sp)	! block 2
	lw	t0, -20(sp)	! block 2
	lw	t1, -16(sp)	! block 2
	fmv	f0, f13	! block 2
	fmv	f1, f15	! block 2
	fmv	f2, f14	! block 2
	subi	sp, sp, 32	! block 2
	sw	ra, 0(sp)	! block 2
	lw	tmp, 0(t6)	! block 2
	jalr	ra, tmp, 0	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 32	! block 2
	li	t3, 0	! block 2
	bne	t0, t3, beq_else.11352	
	li	t2, 2	! block 4
	li	t4, 1	! block 4
	lw	t6, -24(sp)	! block 4
	lw	t0, -20(sp)	! block 4
	lw	t1, -16(sp)	! block 4
	fmv	f0, f15	! block 4
	fmv	f1, f14	! block 4
	fmv	f2, f13	! block 4
	subi	sp, sp, 32	! block 4
	sw	ra, 0(sp)	! block 4
	lw	tmp, 0(t6)	! block 4
	jalr	ra, tmp, 0	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 32	! block 4
	li	t1, 0	! block 4
	bne	t0, t1, beq_else.11353	
	li	t0, 0	! block 6
	flw	f13, -12(sp)	! block 6
	flw	f14, -8(sp)	! block 6
	flw	f15, -4(sp)	! block 6
	ret
beq_else.11353:
	li	t0, 3	! block 7
	flw	f13, -12(sp)	! block 7
	flw	f14, -8(sp)	! block 7
	flw	f15, -4(sp)	! block 7
	ret
beq_else.11352:
	li	t0, 2	! block 5
	flw	f13, -12(sp)	! block 5
	flw	f14, -8(sp)	! block 5
	flw	f15, -4(sp)	! block 5
	ret
beq_else.11351:
	li	t0, 1	! block 3
	flw	f13, -12(sp)	! block 3
	flw	f14, -8(sp)	! block 3
	flw	f15, -4(sp)	! block 3
	ret
solver_surface.2693:
	fsw	f15, -4(sp)	! block 1
	sw	s2, -8(sp)	! block 1
	fsw	f2, -12(sp)	! block 1
	fsw	f1, -16(sp)	! block 1
	fsw	f0, -20(sp)	! block 1
	sw	t1, -24(sp)	! block 1
	lw	t1, 4(t6)	! block 1
	sw	t1, -28(sp)	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_abc.2600	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	mv	s2, t0	! block 1
	lw	t0, -24(sp)	! block 1
	mv	t1, s2	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, veciprod.2562	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	fmv	f15, f0	! block 1
	fispos	t0, f15	! block 1
	li	t1, 0	! block 1
	bne	t0, t1, beq_else.11354	
	li	t0, 0	! block 2
	flw	f15, -4(sp)	! block 2
	lw	s2, -8(sp)	! block 2
	ret
beq_else.11354:
	mv	t0, s2	! block 3
	flw	f0, -20(sp)	! block 3
	flw	f1, -16(sp)	! block 3
	flw	f2, -12(sp)	! block 3
	subi	sp, sp, 32	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, veciprod2.2565	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 32	! block 3
	fneg	f0, f0	! block 3
	finv	f1, f15	! block 3
	fmul	f0, f0, f1	! block 3
	lw	t0, -28(sp)	! block 3
	fsw	f0, 0(t0)	! block 3
	li	t0, 1	! block 3
	flw	f15, -4(sp)	! block 3
	lw	s2, -8(sp)	! block 3
	ret
quadratic.2699:
	fsw	f15, -4(sp)	! block 1
	fsw	f14, -8(sp)	! block 1
	fsw	f13, -12(sp)	! block 1
	fsw	f12, -16(sp)	! block 1
	sw	s2, -20(sp)	! block 1
	fmv	f13, f2	! block 1
	fmv	f15, f1	! block 1
	fmv	f14, f0	! block 1
	mv	s2, t0	! block 1
	fsqr	f12, f14	! block 1
	mv	t0, s2	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_a.2594	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	fmul	f0, f12, f0	! block 1
	fsw	f0, -24(sp)	! block 1
	fsqr	f12, f15	! block 1
	mv	t0, s2	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_b.2596	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	fmul	f0, f12, f0	! block 1
	flw	f1, -24(sp)	! block 1
	fadd	f0, f1, f0	! block 1
	fsw	f0, -28(sp)	! block 1
	fsqr	f12, f13	! block 1
	mv	t0, s2	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_c.2598	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	fmul	f0, f12, f0	! block 1
	flw	f1, -28(sp)	! block 1
	fadd	f12, f1, f0	! block 1
	mv	t0, s2	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_isrot.2592	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	li	t1, 0	! block 1
	bne	t0, t1, beq_else.11355	
	fmv	f0, f12	! block 2
	flw	f12, -16(sp)	! block 2
	flw	f13, -12(sp)	! block 2
	flw	f14, -8(sp)	! block 2
	flw	f15, -4(sp)	! block 2
	lw	s2, -20(sp)	! block 2
	ret
beq_else.11355:
	fmul	f0, f15, f13	! block 3
	fsw	f0, -32(sp)	! block 3
	mv	t0, s2	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_r1.2618	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
	flw	f1, -32(sp)	! block 3
	fmul	f0, f1, f0	! block 3
	fadd	f12, f0, f12	! block 3
	fmul	f13, f14, f13	! block 3
	mv	t0, s2	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_r2.2620	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
	fmul	f0, f13, f0	! block 3
	fadd	f12, f12, f0	! block 3
	fmul	f13, f14, f15	! block 3
	mv	t0, s2	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_r3.2622	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
	fmul	f0, f13, f0	! block 3
	fadd	f0, f12, f0	! block 3
	flw	f12, -16(sp)	! block 3
	flw	f13, -12(sp)	! block 3
	flw	f14, -8(sp)	! block 3
	flw	f15, -4(sp)	! block 3
	lw	s2, -20(sp)	! block 3
	ret
bilinear.2704:
	fsw	f15, -4(sp)	! block 1
	fsw	f14, -8(sp)	! block 1
	fsw	f13, -12(sp)	! block 1
	fsw	f12, -16(sp)	! block 1
	fsw	f11, -20(sp)	! block 1
	fsw	f10, -24(sp)	! block 1
	fsw	f9, -28(sp)	! block 1
	sw	s2, -32(sp)	! block 1
	fmv	f15, f5	! block 1
	fmv	f14, f4	! block 1
	fmv	f12, f3	! block 1
	fmv	f9, f2	! block 1
	fmv	f11, f1	! block 1
	fmv	f10, f0	! block 1
	mv	s2, t0	! block 1
	fmul	f13, f10, f12	! block 1
	mv	t0, s2	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_a.2594	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	fmul	f0, f13, f0	! block 1
	fsw	f0, -36(sp)	! block 1
	fmul	f13, f11, f14	! block 1
	mv	t0, s2	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_b.2596	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	fmul	f0, f13, f0	! block 1
	flw	f1, -36(sp)	! block 1
	fadd	f0, f1, f0	! block 1
	fsw	f0, -40(sp)	! block 1
	fmul	f13, f9, f15	! block 1
	mv	t0, s2	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_c.2598	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	fmul	f0, f13, f0	! block 1
	flw	f1, -40(sp)	! block 1
	fadd	f13, f1, f0	! block 1
	mv	t0, s2	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_isrot.2592	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	li	t1, 0	! block 1
	bne	t0, t1, beq_else.11356	
	fmv	f0, f13	! block 2
	flw	f9, -28(sp)	! block 2
	flw	f10, -24(sp)	! block 2
	flw	f11, -20(sp)	! block 2
	flw	f12, -16(sp)	! block 2
	flw	f13, -12(sp)	! block 2
	flw	f14, -8(sp)	! block 2
	flw	f15, -4(sp)	! block 2
	lw	s2, -32(sp)	! block 2
	ret
beq_else.11356:
	fmul	f0, f9, f14	! block 3
	fmul	f1, f11, f15	! block 3
	fadd	f0, f0, f1	! block 3
	fsw	f0, -44(sp)	! block 3
	mv	t0, s2	! block 3
	subi	sp, sp, 48	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_r1.2618	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 48	! block 3
	flw	f1, -44(sp)	! block 3
	fmul	f0, f1, f0	! block 3
	fsw	f0, -48(sp)	! block 3
	fmul	f0, f10, f15	! block 3
	fmul	f1, f9, f12	! block 3
	fadd	f9, f0, f1	! block 3
	mv	t0, s2	! block 3
	subi	sp, sp, 56	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_r2.2620	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 56	! block 3
	fmul	f0, f9, f0	! block 3
	flw	f1, -48(sp)	! block 3
	fadd	f9, f1, f0	! block 3
	fmul	f0, f10, f14	! block 3
	fmul	f1, f11, f12	! block 3
	fadd	f10, f0, f1	! block 3
	mv	t0, s2	! block 3
	subi	sp, sp, 56	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_r3.2622	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 56	! block 3
	fmul	f0, f10, f0	! block 3
	fadd	f0, f9, f0	! block 3
	fhalf	f0, f0	! block 3
	fadd	f0, f13, f0	! block 3
	flw	f9, -28(sp)	! block 3
	flw	f10, -24(sp)	! block 3
	flw	f11, -20(sp)	! block 3
	flw	f12, -16(sp)	! block 3
	flw	f13, -12(sp)	! block 3
	flw	f14, -8(sp)	! block 3
	flw	f15, -4(sp)	! block 3
	lw	s2, -32(sp)	! block 3
	ret
solver_second.2712:
	fsw	f15, -4(sp)	! block 1
	fsw	f14, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	sw	s1, -16(sp)	! block 1
	fmv	f15, f2	! block 1
	fsw	f1, -20(sp)	! block 1
	fsw	f0, -24(sp)	! block 1
	mv	s2, t1	! block 1
	mv	s1, t0	! block 1
	lw	t0, 4(t6)	! block 1
	sw	t0, -28(sp)	! block 1
	flw	f0, 0(s2)	! block 1
	flw	f1, 4(s2)	! block 1
	flw	f2, 8(s2)	! block 1
	mv	t0, s1	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, quadratic.2699	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	fmv	f14, f0	! block 1
	fiszero	t0, f14	! block 1
	li	t1, 0	! block 1
	bne	t0, t1, beq_else.11357	
	flw	f0, 0(s2)	! block 2
	flw	f1, 4(s2)	! block 2
	flw	f2, 8(s2)	! block 2
	mv	t0, s1	! block 2
	flw	f3, -24(sp)	! block 2
	flw	f4, -20(sp)	! block 2
	fmv	f5, f15	! block 2
	subi	sp, sp, 32	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, bilinear.2704	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 32	! block 2
	fsw	f0, -32(sp)	! block 2
	mv	t0, s1	! block 2
	flw	f0, -24(sp)	! block 2
	flw	f1, -20(sp)	! block 2
	fmv	f2, f15	! block 2
	subi	sp, sp, 40	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, quadratic.2699	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 40	! block 2
	fmv	f15, f0	! block 2
	mv	t0, s1	! block 2
	subi	sp, sp, 40	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, o_form.2586	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 40	! block 2
	li	t1, 3	! block 2
	bne	t0, t1, beq_else.11358	
	la	tmp, l.6252	
	flw	f0, 0(tmp)	! block 4
	fsub	f15, f15, f0	! block 4
	jal	zero, beq_cont.11359	
beq_else.11358:
beq_cont.11359:
	flw	f0, -32(sp)	! block 6
	fsqr	f0, f0	! block 6
	fmul	f1, f14, f15	! block 6
	fsub	f0, f0, f1	! block 6
	fispos	t0, f0	! block 6
	li	t1, 0	! block 6
	bne	t0, t1, beq_else.11360	
	li	t0, 0	! block 7
	flw	f14, -8(sp)	! block 7
	flw	f15, -4(sp)	! block 7
	lw	s1, -16(sp)	! block 7
	lw	s2, -12(sp)	! block 7
	ret
beq_else.11360:
	fsqrt	f15, f0	! block 8
	mv	t0, s1	! block 8
	subi	sp, sp, 40	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, o_isinvert.2590	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 40	! block 8
	li	t1, 0	! block 8
	bne	t0, t1, beq_else.11361	
	fneg	f15, f15	! block 9
	jal	zero, beq_cont.11362	
beq_else.11361:
beq_cont.11362:
	flw	f0, -32(sp)	! block 11
	fsub	f0, f15, f0	! block 11
	finv	f1, f14	! block 11
	fmul	f0, f0, f1	! block 11
	lw	t0, -28(sp)	! block 11
	fsw	f0, 0(t0)	! block 11
	li	t0, 1	! block 11
	flw	f14, -8(sp)	! block 11
	flw	f15, -4(sp)	! block 11
	lw	s1, -16(sp)	! block 11
	lw	s2, -12(sp)	! block 11
	ret
beq_else.11357:
	li	t0, 0	! block 3
	flw	f14, -8(sp)	! block 3
	flw	f15, -4(sp)	! block 3
	lw	s1, -16(sp)	! block 3
	lw	s2, -12(sp)	! block 3
	ret
solver.2718:
	fsw	f15, -4(sp)	! block 1
	fsw	f14, -8(sp)	! block 1
	fsw	f13, -12(sp)	! block 1
	sw	s2, -16(sp)	! block 1
	sw	s1, -20(sp)	! block 1
	sw	s0, -24(sp)	! block 1
	mv	s2, t2	! block 1
	mv	s0, t1	! block 1
	lw	t1, 16(t6)	! block 1
	sw	t1, -28(sp)	! block 1
	lw	t1, 12(t6)	! block 1
	sw	t1, -32(sp)	! block 1
	lw	t1, 8(t6)	! block 1
	sw	t1, -36(sp)	! block 1
	lw	t1, 4(t6)	! block 1
	slli	t0, t0, 2	! block 1
	add	t0, t1, t0	! block 1
	lw	s1, 0(t0)	! block 1
	flw	f13, 0(s2)	! block 1
	mv	t0, s1	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_x.2602	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	fsub	f15, f13, f0	! block 1
	flw	f13, 4(s2)	! block 1
	mv	t0, s1	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_y.2604	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	fsub	f14, f13, f0	! block 1
	flw	f13, 8(s2)	! block 1
	mv	t0, s1	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_z.2606	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	fsub	f13, f13, f0	! block 1
	mv	t0, s1	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_form.2586	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	li	t1, 1	! block 1
	bne	t0, t1, beq_else.11363	
	lw	t6, -36(sp)	! block 2
	mv	t0, s1	! block 2
	mv	t1, s0	! block 2
	fmv	f0, f15	! block 2
	fmv	f1, f14	! block 2
	fmv	f2, f13	! block 2
	flw	f13, -12(sp)	! block 2
	flw	f14, -8(sp)	! block 2
	flw	f15, -4(sp)	! block 2
	lw	s0, -24(sp)	! block 2
	lw	s1, -20(sp)	! block 2
	lw	s2, -16(sp)	! block 2
	lw	tmp, 0(t6)	! block 2
	jalr	zero, tmp, 0	! block 2
beq_else.11363:
	li	t1, 2	! block 3
	bne	t0, t1, beq_else.11364	
	lw	t6, -28(sp)	! block 4
	mv	t0, s1	! block 4
	mv	t1, s0	! block 4
	fmv	f0, f15	! block 4
	fmv	f1, f14	! block 4
	fmv	f2, f13	! block 4
	flw	f13, -12(sp)	! block 4
	flw	f14, -8(sp)	! block 4
	flw	f15, -4(sp)	! block 4
	lw	s0, -24(sp)	! block 4
	lw	s1, -20(sp)	! block 4
	lw	s2, -16(sp)	! block 4
	lw	tmp, 0(t6)	! block 4
	jalr	zero, tmp, 0	! block 4
beq_else.11364:
	lw	t6, -32(sp)	! block 5
	mv	t0, s1	! block 5
	mv	t1, s0	! block 5
	fmv	f0, f15	! block 5
	fmv	f1, f14	! block 5
	fmv	f2, f13	! block 5
	flw	f13, -12(sp)	! block 5
	flw	f14, -8(sp)	! block 5
	flw	f15, -4(sp)	! block 5
	lw	s0, -24(sp)	! block 5
	lw	s1, -20(sp)	! block 5
	lw	s2, -16(sp)	! block 5
	lw	tmp, 0(t6)	! block 5
	jalr	zero, tmp, 0	! block 5
solver_rect_fast.2722:
	fsw	f15, -4(sp)	! block 1
	fsw	f14, -8(sp)	! block 1
	fsw	f13, -12(sp)	! block 1
	fmv	f13, f2	! block 1
	fmv	f15, f1	! block 1
	fsw	f0, -16(sp)	! block 1
	sw	t2, -20(sp)	! block 1
	sw	t1, -24(sp)	! block 1
	sw	t0, -28(sp)	! block 1
	lw	t0, 4(t6)	! block 1
	sw	t0, -32(sp)	! block 1
	lw	t0, -20(sp)	! block 1
	flw	f0, 0(t0)	! block 1
	flw	f1, -16(sp)	! block 1
	fsub	f0, f0, f1	! block 1
	lw	t0, -20(sp)	! block 1
	flw	f1, 4(t0)	! block 1
	fmul	f14, f0, f1	! block 1
	lw	t0, -24(sp)	! block 1
	flw	f0, 4(t0)	! block 1
	fmul	f0, f0, f14	! block 1
	fadd	f0, f0, f15	! block 1
	fabs	f0, f0	! block 1
	fsw	f0, -36(sp)	! block 1
	lw	t0, -28(sp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_b.2596	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	flw	f1, -36(sp)	! block 1
	fless	t0, f1, f0	! block 1
	li	t1, 0	! block 1
	bne	t0, t1, beq_else.11365	
	li	t0, 0	! block 2
	jal	zero, beq_cont.11366	
beq_else.11365:
	lw	t0, -24(sp)	! block 3
	flw	f0, 8(t0)	! block 3
	fmul	f0, f0, f14	! block 3
	fadd	f0, f0, f13	! block 3
	fabs	f0, f0	! block 3
	fsw	f0, -40(sp)	! block 3
	lw	t0, -28(sp)	! block 3
	subi	sp, sp, 48	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_c.2598	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 48	! block 3
	flw	f1, -40(sp)	! block 3
	fless	t0, f1, f0	! block 3
	li	t1, 0	! block 3
	bne	t0, t1, beq_else.11367	
	li	t0, 0	! block 4
	jal	zero, beq_cont.11368	
beq_else.11367:
	lw	t0, -20(sp)	! block 5
	flw	f0, 4(t0)	! block 5
	fiszero	t0, f0	! block 5
	xori	t0, t0, 1	! block 5
beq_cont.11368:
beq_cont.11366:
	li	t1, 0	! block 7
	bne	t0, t1, beq_else.11369	
	lw	t0, -20(sp)	! block 8
	flw	f0, 8(t0)	! block 8
	fsub	f0, f0, f15	! block 8
	lw	t0, -20(sp)	! block 8
	flw	f1, 12(t0)	! block 8
	fmul	f14, f0, f1	! block 8
	lw	t0, -24(sp)	! block 8
	flw	f0, 0(t0)	! block 8
	fmul	f0, f0, f14	! block 8
	flw	f1, -16(sp)	! block 8
	fadd	f0, f0, f1	! block 8
	fabs	f0, f0	! block 8
	fsw	f0, -44(sp)	! block 8
	lw	t0, -28(sp)	! block 8
	subi	sp, sp, 48	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, o_param_a.2594	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 48	! block 8
	flw	f1, -44(sp)	! block 8
	fless	t0, f1, f0	! block 8
	li	t1, 0	! block 8
	bne	t0, t1, beq_else.11370	
	li	t0, 0	! block 10
	jal	zero, beq_cont.11371	
beq_else.11370:
	lw	t0, -24(sp)	! block 11
	flw	f0, 8(t0)	! block 11
	fmul	f0, f0, f14	! block 11
	fadd	f0, f0, f13	! block 11
	fabs	f0, f0	! block 11
	fsw	f0, -48(sp)	! block 11
	lw	t0, -28(sp)	! block 11
	subi	sp, sp, 56	! block 11
	sw	ra, 0(sp)	! block 11
	jal	ra, o_param_c.2598	! block 11
	lw	ra, 0(sp)	! block 11
	addi	sp, sp, 56	! block 11
	flw	f1, -48(sp)	! block 11
	fless	t0, f1, f0	! block 11
	li	t1, 0	! block 11
	bne	t0, t1, beq_else.11372	
	li	t0, 0	! block 12
	jal	zero, beq_cont.11373	
beq_else.11372:
	lw	t0, -20(sp)	! block 13
	flw	f0, 12(t0)	! block 13
	fiszero	t0, f0	! block 13
	xori	t0, t0, 1	! block 13
beq_cont.11373:
beq_cont.11371:
	li	t1, 0	! block 15
	bne	t0, t1, beq_else.11374	
	lw	t0, -20(sp)	! block 16
	flw	f0, 16(t0)	! block 16
	fsub	f0, f0, f13	! block 16
	lw	t0, -20(sp)	! block 16
	flw	f1, 20(t0)	! block 16
	fmul	f14, f0, f1	! block 16
	lw	t0, -24(sp)	! block 16
	flw	f0, 0(t0)	! block 16
	fmul	f0, f0, f14	! block 16
	flw	f1, -16(sp)	! block 16
	fadd	f0, f0, f1	! block 16
	fabs	f13, f0	! block 16
	lw	t0, -28(sp)	! block 16
	subi	sp, sp, 56	! block 16
	sw	ra, 0(sp)	! block 16
	jal	ra, o_param_a.2594	! block 16
	lw	ra, 0(sp)	! block 16
	addi	sp, sp, 56	! block 16
	fless	t0, f13, f0	! block 16
	li	t1, 0	! block 16
	bne	t0, t1, beq_else.11375	
	li	t0, 0	! block 18
	jal	zero, beq_cont.11376	
beq_else.11375:
	lw	t0, -24(sp)	! block 19
	flw	f0, 4(t0)	! block 19
	fmul	f0, f0, f14	! block 19
	fadd	f0, f0, f15	! block 19
	fabs	f13, f0	! block 19
	lw	t0, -28(sp)	! block 19
	subi	sp, sp, 56	! block 19
	sw	ra, 0(sp)	! block 19
	jal	ra, o_param_b.2596	! block 19
	lw	ra, 0(sp)	! block 19
	addi	sp, sp, 56	! block 19
	fless	t0, f13, f0	! block 19
	li	t1, 0	! block 19
	bne	t0, t1, beq_else.11377	
	li	t0, 0	! block 20
	jal	zero, beq_cont.11378	
beq_else.11377:
	lw	t0, -20(sp)	! block 21
	flw	f0, 20(t0)	! block 21
	fiszero	t0, f0	! block 21
	xori	t0, t0, 1	! block 21
beq_cont.11378:
beq_cont.11376:
	li	t1, 0	! block 23
	bne	t0, t1, beq_else.11379	
	li	t0, 0	! block 24
	flw	f13, -12(sp)	! block 24
	flw	f14, -8(sp)	! block 24
	flw	f15, -4(sp)	! block 24
	ret
beq_else.11379:
	lw	t0, -32(sp)	! block 25
	fsw	f14, 0(t0)	! block 25
	li	t0, 3	! block 25
	flw	f13, -12(sp)	! block 25
	flw	f14, -8(sp)	! block 25
	flw	f15, -4(sp)	! block 25
	ret
beq_else.11374:
	lw	t0, -32(sp)	! block 17
	fsw	f14, 0(t0)	! block 17
	li	t0, 2	! block 17
	flw	f13, -12(sp)	! block 17
	flw	f14, -8(sp)	! block 17
	flw	f15, -4(sp)	! block 17
	ret
beq_else.11369:
	lw	t0, -32(sp)	! block 9
	fsw	f14, 0(t0)	! block 9
	li	t0, 1	! block 9
	flw	f13, -12(sp)	! block 9
	flw	f14, -8(sp)	! block 9
	flw	f15, -4(sp)	! block 9
	ret
solver_surface_fast.2729:
	lw	t3, 4(t6)	! block 1
	flw	f3, 0(t1)	! block 1
	fisneg	t2, f3	! block 1
	li	t0, 0	! block 1
	bne	t2, t0, beq_else.11380	
	li	t0, 0	! block 2
	ret
beq_else.11380:
	flw	f3, 4(t1)	! block 3
	fmul	f3, f3, f0	! block 3
	flw	f0, 8(t1)	! block 3
	fmul	f0, f0, f1	! block 3
	fadd	f1, f3, f0	! block 3
	flw	f0, 12(t1)	! block 3
	fmul	f0, f0, f2	! block 3
	fadd	f0, f1, f0	! block 3
	fsw	f0, 0(t3)	! block 3
	li	t0, 1	! block 3
	ret
solver_second_fast.2735:
	fsw	f15, -4(sp)	! block 1
	fsw	f14, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	sw	s1, -16(sp)	! block 1
	mv	s1, t1	! block 1
	mv	s2, t0	! block 1
	lw	t0, 4(t6)	! block 1
	sw	t0, -20(sp)	! block 1
	flw	f3, 0(s1)	! block 1
	fsw	f3, -24(sp)	! block 1
	flw	f3, -24(sp)	! block 1
	fiszero	t0, f3	! block 1
	li	t1, 0	! block 1
	bne	t0, t1, beq_else.11381	
	flw	f3, 4(s1)	! block 2
	fmul	f3, f3, f0	! block 2
	flw	f4, 8(s1)	! block 2
	fmul	f4, f4, f1	! block 2
	fadd	f3, f3, f4	! block 2
	flw	f4, 12(s1)	! block 2
	fmul	f4, f4, f2	! block 2
	fadd	f14, f3, f4	! block 2
	mv	t0, s2	! block 2
	subi	sp, sp, 32	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, quadratic.2699	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 32	! block 2
	fmv	f15, f0	! block 2
	mv	t0, s2	! block 2
	subi	sp, sp, 32	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, o_form.2586	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 32	! block 2
	li	t1, 3	! block 2
	bne	t0, t1, beq_else.11382	
	la	tmp, l.6252	
	flw	f0, 0(tmp)	! block 4
	fsub	f15, f15, f0	! block 4
	jal	zero, beq_cont.11383	
beq_else.11382:
beq_cont.11383:
	fsqr	f0, f14	! block 6
	flw	f1, -24(sp)	! block 6
	fmul	f1, f1, f15	! block 6
	fsub	f15, f0, f1	! block 6
	fispos	t0, f15	! block 6
	li	t1, 0	! block 6
	bne	t0, t1, beq_else.11384	
	li	t0, 0	! block 7
	flw	f14, -8(sp)	! block 7
	flw	f15, -4(sp)	! block 7
	lw	s1, -16(sp)	! block 7
	lw	s2, -12(sp)	! block 7
	ret
beq_else.11384:
	mv	t0, s2	! block 8
	subi	sp, sp, 32	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, o_isinvert.2590	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 32	! block 8
	li	t1, 0	! block 8
	bne	t0, t1, beq_else.11385	
	fsqrt	f0, f15	! block 9
	fsub	f0, f14, f0	! block 9
	flw	f1, 16(s1)	! block 9
	fmul	f0, f0, f1	! block 9
	lw	t0, -20(sp)	! block 9
	fsw	f0, 0(t0)	! block 9
	jal	zero, beq_cont.11386	
beq_else.11385:
	fsqrt	f0, f15	! block 10
	fadd	f0, f0, f14	! block 10
	flw	f1, 16(s1)	! block 10
	fmul	f0, f0, f1	! block 10
	lw	t0, -20(sp)	! block 10
	fsw	f0, 0(t0)	! block 10
beq_cont.11386:
	li	t0, 1	! block 11
	flw	f14, -8(sp)	! block 11
	flw	f15, -4(sp)	! block 11
	lw	s1, -16(sp)	! block 11
	lw	s2, -12(sp)	! block 11
	ret
beq_else.11381:
	li	t0, 0	! block 3
	flw	f14, -8(sp)	! block 3
	flw	f15, -4(sp)	! block 3
	lw	s1, -16(sp)	! block 3
	lw	s2, -12(sp)	! block 3
	ret
solver_fast.2741:
	fsw	f15, -4(sp)	! block 1
	fsw	f14, -8(sp)	! block 1
	fsw	f13, -12(sp)	! block 1
	sw	s2, -16(sp)	! block 1
	sw	s1, -20(sp)	! block 1
	mv	s1, t3	! block 1
	sw	t2, -24(sp)	! block 1
	sw	t1, -28(sp)	! block 1
	sw	t0, -32(sp)	! block 1
	lw	t0, 16(t6)	! block 1
	sw	t0, -36(sp)	! block 1
	lw	t0, 12(t6)	! block 1
	sw	t0, -40(sp)	! block 1
	lw	t0, 8(t6)	! block 1
	sw	t0, -44(sp)	! block 1
	lw	t1, 4(t6)	! block 1
	lw	t0, -32(sp)	! block 1
	slli	t0, t0, 2	! block 1
	add	t0, t1, t0	! block 1
	lw	s2, 0(t0)	! block 1
	flw	f13, 0(s1)	! block 1
	mv	t0, s2	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_x.2602	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	fsub	f15, f13, f0	! block 1
	flw	f13, 4(s1)	! block 1
	mv	t0, s2	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_y.2604	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	fsub	f14, f13, f0	! block 1
	flw	f13, 8(s1)	! block 1
	mv	t0, s2	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_z.2606	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	fsub	f13, f13, f0	! block 1
	lw	t0, -28(sp)	! block 1
	lw	t1, -24(sp)	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, d_const.2647	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	lw	t1, -32(sp)	! block 1
	slli	t1, t1, 2	! block 1
	add	t0, t0, t1	! block 1
	lw	s1, 0(t0)	! block 1
	mv	t0, s2	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_form.2586	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	li	t1, 1	! block 1
	bne	t0, t1, beq_else.11387	
	lw	t0, -28(sp)	! block 2
	lw	t1, -24(sp)	! block 2
	subi	sp, sp, 48	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, d_vec.2645	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 48	! block 2
	mv	t1, t0	! block 2
	lw	t6, -44(sp)	! block 2
	mv	t0, s2	! block 2
	mv	t2, s1	! block 2
	fmv	f0, f15	! block 2
	fmv	f1, f14	! block 2
	fmv	f2, f13	! block 2
	flw	f13, -12(sp)	! block 2
	flw	f14, -8(sp)	! block 2
	flw	f15, -4(sp)	! block 2
	lw	s1, -20(sp)	! block 2
	lw	s2, -16(sp)	! block 2
	lw	tmp, 0(t6)	! block 2
	jalr	zero, tmp, 0	! block 2
beq_else.11387:
	li	t1, 2	! block 3
	bne	t0, t1, beq_else.11388	
	lw	t6, -36(sp)	! block 4
	mv	t0, s2	! block 4
	mv	t1, s1	! block 4
	fmv	f0, f15	! block 4
	fmv	f1, f14	! block 4
	fmv	f2, f13	! block 4
	flw	f13, -12(sp)	! block 4
	flw	f14, -8(sp)	! block 4
	flw	f15, -4(sp)	! block 4
	lw	s1, -20(sp)	! block 4
	lw	s2, -16(sp)	! block 4
	lw	tmp, 0(t6)	! block 4
	jalr	zero, tmp, 0	! block 4
beq_else.11388:
	lw	t6, -40(sp)	! block 5
	mv	t0, s2	! block 5
	mv	t1, s1	! block 5
	fmv	f0, f15	! block 5
	fmv	f1, f14	! block 5
	fmv	f2, f13	! block 5
	flw	f13, -12(sp)	! block 5
	flw	f14, -8(sp)	! block 5
	flw	f15, -4(sp)	! block 5
	lw	s1, -20(sp)	! block 5
	lw	s2, -16(sp)	! block 5
	lw	tmp, 0(t6)	! block 5
	jalr	zero, tmp, 0	! block 5
solver_surface_fast2.2745:
	lw	t4, 4(t6)	! block 1
	flw	f0, 0(t1)	! block 1
	fisneg	t3, f0	! block 1
	li	t0, 0	! block 1
	bne	t3, t0, beq_else.11389	
	li	t0, 0	! block 2
	ret
beq_else.11389:
	flw	f1, 0(t1)	! block 3
	flw	f0, 12(t2)	! block 3
	fmul	f0, f1, f0	! block 3
	fsw	f0, 0(t4)	! block 3
	li	t0, 1	! block 3
	ret
solver_second_fast2.2752:
	fsw	f15, -4(sp)	! block 1
	fsw	f14, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	mv	s2, t1	! block 1
	lw	t1, 4(t6)	! block 1
	sw	t1, -16(sp)	! block 1
	flw	f4, 0(s2)	! block 1
	fiszero	t1, f4	! block 1
	li	t3, 0	! block 1
	bne	t1, t3, beq_else.11390	
	flw	f3, 4(s2)	! block 2
	fmul	f0, f3, f0	! block 2
	flw	f3, 8(s2)	! block 2
	fmul	f1, f3, f1	! block 2
	fadd	f0, f0, f1	! block 2
	flw	f1, 12(s2)	! block 2
	fmul	f1, f1, f2	! block 2
	fadd	f14, f0, f1	! block 2
	flw	f1, 12(t2)	! block 2
	fsqr	f0, f14	! block 2
	fmul	f1, f4, f1	! block 2
	fsub	f15, f0, f1	! block 2
	fispos	t1, f15	! block 2
	li	t2, 0	! block 2
	bne	t1, t2, beq_else.11391	
	li	t0, 0	! block 4
	flw	f14, -8(sp)	! block 4
	flw	f15, -4(sp)	! block 4
	lw	s2, -12(sp)	! block 4
	ret
beq_else.11391:
	subi	sp, sp, 24	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, o_isinvert.2590	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 24	! block 5
	li	t1, 0	! block 5
	bne	t0, t1, beq_else.11392	
	fsqrt	f0, f15	! block 6
	fsub	f0, f14, f0	! block 6
	flw	f1, 16(s2)	! block 6
	fmul	f0, f0, f1	! block 6
	lw	t0, -16(sp)	! block 6
	fsw	f0, 0(t0)	! block 6
	jal	zero, beq_cont.11393	
beq_else.11392:
	fsqrt	f0, f15	! block 7
	fadd	f0, f0, f14	! block 7
	flw	f1, 16(s2)	! block 7
	fmul	f0, f0, f1	! block 7
	lw	t0, -16(sp)	! block 7
	fsw	f0, 0(t0)	! block 7
beq_cont.11393:
	li	t0, 1	! block 8
	flw	f14, -8(sp)	! block 8
	flw	f15, -4(sp)	! block 8
	lw	s2, -12(sp)	! block 8
	ret
beq_else.11390:
	li	t0, 0	! block 3
	flw	f14, -8(sp)	! block 3
	flw	f15, -4(sp)	! block 3
	lw	s2, -12(sp)	! block 3
	ret
solver_fast2.2759:
	fsw	f15, -4(sp)	! block 1
	fsw	f14, -8(sp)	! block 1
	fsw	f13, -12(sp)	! block 1
	sw	s2, -16(sp)	! block 1
	sw	s1, -20(sp)	! block 1
	sw	s0, -24(sp)	! block 1
	sw	t2, -28(sp)	! block 1
	sw	t1, -32(sp)	! block 1
	mv	s1, t0	! block 1
	lw	t0, 16(t6)	! block 1
	sw	t0, -36(sp)	! block 1
	lw	t0, 12(t6)	! block 1
	sw	t0, -40(sp)	! block 1
	lw	t0, 8(t6)	! block 1
	sw	t0, -44(sp)	! block 1
	lw	t1, 4(t6)	! block 1
	slli	t0, s1, 2	! block 1
	add	t0, t1, t0	! block 1
	lw	s2, 0(t0)	! block 1
	mv	t0, s2	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_ctbl.2624	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	mv	s0, t0	! block 1
	flw	f15, 0(s0)	! block 1
	flw	f14, 4(s0)	! block 1
	flw	f13, 8(s0)	! block 1
	lw	t0, -32(sp)	! block 1
	lw	t1, -28(sp)	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, d_const.2647	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	slli	t1, s1, 2	! block 1
	add	t0, t0, t1	! block 1
	lw	s1, 0(t0)	! block 1
	mv	t0, s2	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_form.2586	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	li	t1, 1	! block 1
	bne	t0, t1, beq_else.11394	
	lw	t0, -32(sp)	! block 2
	lw	t1, -28(sp)	! block 2
	subi	sp, sp, 48	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, d_vec.2645	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 48	! block 2
	mv	t1, t0	! block 2
	lw	t6, -44(sp)	! block 2
	mv	t0, s2	! block 2
	mv	t2, s1	! block 2
	fmv	f0, f15	! block 2
	fmv	f1, f14	! block 2
	fmv	f2, f13	! block 2
	flw	f13, -12(sp)	! block 2
	flw	f14, -8(sp)	! block 2
	flw	f15, -4(sp)	! block 2
	lw	s0, -24(sp)	! block 2
	lw	s1, -20(sp)	! block 2
	lw	s2, -16(sp)	! block 2
	lw	tmp, 0(t6)	! block 2
	jalr	zero, tmp, 0	! block 2
beq_else.11394:
	li	t1, 2	! block 3
	bne	t0, t1, beq_else.11395	
	lw	t6, -36(sp)	! block 4
	mv	t0, s2	! block 4
	mv	t1, s1	! block 4
	mv	t2, s0	! block 4
	fmv	f0, f15	! block 4
	fmv	f1, f14	! block 4
	fmv	f2, f13	! block 4
	flw	f13, -12(sp)	! block 4
	flw	f14, -8(sp)	! block 4
	flw	f15, -4(sp)	! block 4
	lw	s0, -24(sp)	! block 4
	lw	s1, -20(sp)	! block 4
	lw	s2, -16(sp)	! block 4
	lw	tmp, 0(t6)	! block 4
	jalr	zero, tmp, 0	! block 4
beq_else.11395:
	lw	t6, -40(sp)	! block 5
	mv	t0, s2	! block 5
	mv	t1, s1	! block 5
	mv	t2, s0	! block 5
	fmv	f0, f15	! block 5
	fmv	f1, f14	! block 5
	fmv	f2, f13	! block 5
	flw	f13, -12(sp)	! block 5
	flw	f14, -8(sp)	! block 5
	flw	f15, -4(sp)	! block 5
	lw	s0, -24(sp)	! block 5
	lw	s1, -20(sp)	! block 5
	lw	s2, -16(sp)	! block 5
	lw	tmp, 0(t6)	! block 5
	jalr	zero, tmp, 0	! block 5
setup_rect_table.2762:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
	mv	s1, t1	! block 1
	mv	s2, t0	! block 1
	li	t0, 6	! block 1
	la	tmp, l.6269	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	mv	s0, t0	! block 1
	flw	f0, 0(s2)	! block 1
	fiszero	t0, f0	! block 1
	li	t1, 0	! block 1
	bne	t0, t1, beq_else.11396	
	mv	t0, s1	! block 2
	subi	sp, sp, 16	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, o_isinvert.2590	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 16	! block 2
	flw	f0, 0(s2)	! block 2
	fisneg	t1, f0	! block 2
	xor	t0, t0, t1	! block 2
	sw	t0, -16(sp)	! block 2
	mv	t0, s1	! block 2
	subi	sp, sp, 24	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, o_param_a.2594	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 24	! block 2
	lw	t0, -16(sp)	! block 2
	subi	sp, sp, 24	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, fneg_cond.2540	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 24	! block 2
	fsw	f0, 0(s0)	! block 2
	la	tmp, l.6252	
	flw	f0, 0(tmp)	! block 2
	flw	f1, 0(s2)	! block 2
	finv	f1, f1	! block 2
	fmul	f0, f0, f1	! block 2
	fsw	f0, 4(s0)	! block 2
	jal	zero, beq_cont.11397	
beq_else.11396:
	la	tmp, l.6269	
	flw	f0, 0(tmp)	! block 3
	fsw	f0, 4(s0)	! block 3
beq_cont.11397:
	flw	f0, 4(s2)	! block 4
	fiszero	t0, f0	! block 4
	li	t1, 0	! block 4
	bne	t0, t1, beq_else.11398	
	mv	t0, s1	! block 5
	subi	sp, sp, 24	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, o_isinvert.2590	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 24	! block 5
	flw	f0, 4(s2)	! block 5
	fisneg	t1, f0	! block 5
	xor	t0, t0, t1	! block 5
	sw	t0, -20(sp)	! block 5
	mv	t0, s1	! block 5
	subi	sp, sp, 24	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, o_param_b.2596	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 24	! block 5
	lw	t0, -20(sp)	! block 5
	subi	sp, sp, 24	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, fneg_cond.2540	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 24	! block 5
	fsw	f0, 8(s0)	! block 5
	la	tmp, l.6252	
	flw	f0, 0(tmp)	! block 5
	flw	f1, 4(s2)	! block 5
	finv	f1, f1	! block 5
	fmul	f0, f0, f1	! block 5
	fsw	f0, 12(s0)	! block 5
	jal	zero, beq_cont.11399	
beq_else.11398:
	la	tmp, l.6269	
	flw	f0, 0(tmp)	! block 6
	fsw	f0, 12(s0)	! block 6
beq_cont.11399:
	flw	f0, 8(s2)	! block 7
	fiszero	t0, f0	! block 7
	li	t1, 0	! block 7
	bne	t0, t1, beq_else.11400	
	mv	t0, s1	! block 8
	subi	sp, sp, 24	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, o_isinvert.2590	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 24	! block 8
	flw	f0, 8(s2)	! block 8
	fisneg	t1, f0	! block 8
	xor	t0, t0, t1	! block 8
	sw	t0, -24(sp)	! block 8
	mv	t0, s1	! block 8
	subi	sp, sp, 32	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, o_param_c.2598	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 32	! block 8
	lw	t0, -24(sp)	! block 8
	subi	sp, sp, 32	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, fneg_cond.2540	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 32	! block 8
	fsw	f0, 16(s0)	! block 8
	la	tmp, l.6252	
	flw	f0, 0(tmp)	! block 8
	flw	f1, 8(s2)	! block 8
	finv	f1, f1	! block 8
	fmul	f0, f0, f1	! block 8
	fsw	f0, 20(s0)	! block 8
	jal	zero, beq_cont.11401	
beq_else.11400:
	la	tmp, l.6269	
	flw	f0, 0(tmp)	! block 9
	fsw	f0, 20(s0)	! block 9
beq_cont.11401:
	mv	t0, s0	! block 10
	lw	s0, -12(sp)	! block 10
	lw	s1, -8(sp)	! block 10
	lw	s2, -4(sp)	! block 10
	ret
setup_surface_table.2765:
	fsw	f15, -4(sp)	! block 1
	fsw	f14, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	sw	s1, -16(sp)	! block 1
	sw	s0, -20(sp)	! block 1
	mv	s1, t1	! block 1
	mv	s2, t0	! block 1
	li	t0, 4	! block 1
	la	tmp, l.6269	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	mv	s0, t0	! block 1
	flw	f14, 0(s2)	! block 1
	mv	t0, s1	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_a.2594	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	fmul	f14, f14, f0	! block 1
	flw	f15, 4(s2)	! block 1
	mv	t0, s1	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_b.2596	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	fmul	f0, f15, f0	! block 1
	fadd	f14, f14, f0	! block 1
	flw	f15, 8(s2)	! block 1
	mv	t0, s1	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_c.2598	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	fmul	f0, f15, f0	! block 1
	fadd	f14, f14, f0	! block 1
	fispos	t0, f14	! block 1
	li	t1, 0	! block 1
	bne	t0, t1, beq_else.11402	
	la	tmp, l.6269	
	flw	f0, 0(tmp)	! block 2
	fsw	f0, 0(s0)	! block 2
	jal	zero, beq_cont.11403	
beq_else.11402:
	la	tmp, l.6299	
	flw	f0, 0(tmp)	! block 3
	finv	f1, f14	! block 3
	fmul	f0, f0, f1	! block 3
	fsw	f0, 0(s0)	! block 3
	mv	t0, s1	! block 3
	subi	sp, sp, 24	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_a.2594	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 24	! block 3
	finv	f1, f14	! block 3
	fmul	f0, f0, f1	! block 3
	fneg	f0, f0	! block 3
	fsw	f0, 4(s0)	! block 3
	mv	t0, s1	! block 3
	subi	sp, sp, 24	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_b.2596	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 24	! block 3
	finv	f1, f14	! block 3
	fmul	f0, f0, f1	! block 3
	fneg	f0, f0	! block 3
	fsw	f0, 8(s0)	! block 3
	mv	t0, s1	! block 3
	subi	sp, sp, 24	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_c.2598	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 24	! block 3
	finv	f1, f14	! block 3
	fmul	f0, f0, f1	! block 3
	fneg	f0, f0	! block 3
	fsw	f0, 12(s0)	! block 3
beq_cont.11403:
	mv	t0, s0	! block 4
	flw	f14, -8(sp)	! block 4
	flw	f15, -4(sp)	! block 4
	lw	s0, -20(sp)	! block 4
	lw	s1, -16(sp)	! block 4
	lw	s2, -12(sp)	! block 4
	ret
setup_second_table.2768:
	fsw	f15, -4(sp)	! block 1
	fsw	f14, -8(sp)	! block 1
	fsw	f13, -12(sp)	! block 1
	fsw	f12, -16(sp)	! block 1
	fsw	f11, -20(sp)	! block 1
	fsw	f10, -24(sp)	! block 1
	sw	s2, -28(sp)	! block 1
	sw	s1, -32(sp)	! block 1
	sw	s0, -36(sp)	! block 1
	mv	s1, t1	! block 1
	mv	s2, t0	! block 1
	li	t0, 5	! block 1
	la	tmp, l.6269	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	mv	s0, t0	! block 1
	flw	f0, 0(s2)	! block 1
	flw	f1, 4(s2)	! block 1
	flw	f2, 8(s2)	! block 1
	mv	t0, s1	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, quadratic.2699	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	fmv	f10, f0	! block 1
	flw	f11, 0(s2)	! block 1
	mv	t0, s1	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_a.2594	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	fmul	f0, f11, f0	! block 1
	fneg	f15, f0	! block 1
	flw	f11, 4(s2)	! block 1
	mv	t0, s1	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_b.2596	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	fmul	f0, f11, f0	! block 1
	fneg	f13, f0	! block 1
	flw	f11, 8(s2)	! block 1
	mv	t0, s1	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_c.2598	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	fmul	f0, f11, f0	! block 1
	fneg	f11, f0	! block 1
	fsw	f10, 0(s0)	! block 1
	mv	t0, s1	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_isrot.2592	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	li	t1, 0	! block 1
	bne	t0, t1, beq_else.11404	
	fsw	f15, 4(s0)	! block 2
	fsw	f13, 8(s0)	! block 2
	fsw	f11, 12(s0)	! block 2
	jal	zero, beq_cont.11405	
beq_else.11404:
	flw	f12, 8(s2)	! block 3
	mv	t0, s1	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_r2.2620	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
	fmul	f12, f12, f0	! block 3
	flw	f14, 4(s2)	! block 3
	mv	t0, s1	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_r3.2622	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
	fmul	f0, f14, f0	! block 3
	fadd	f0, f12, f0	! block 3
	fhalf	f0, f0	! block 3
	fsub	f0, f15, f0	! block 3
	fsw	f0, 4(s0)	! block 3
	flw	f12, 8(s2)	! block 3
	mv	t0, s1	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_r1.2618	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
	fmul	f14, f12, f0	! block 3
	flw	f12, 0(s2)	! block 3
	mv	t0, s1	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_r3.2622	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
	fmul	f0, f12, f0	! block 3
	fadd	f0, f14, f0	! block 3
	fhalf	f0, f0	! block 3
	fsub	f0, f13, f0	! block 3
	fsw	f0, 8(s0)	! block 3
	flw	f12, 4(s2)	! block 3
	mv	t0, s1	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_r1.2618	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
	fmul	f12, f12, f0	! block 3
	flw	f13, 0(s2)	! block 3
	mv	t0, s1	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_r2.2620	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
	fmul	f0, f13, f0	! block 3
	fadd	f0, f12, f0	! block 3
	fhalf	f0, f0	! block 3
	fsub	f0, f11, f0	! block 3
	fsw	f0, 12(s0)	! block 3
beq_cont.11405:
	fiszero	t0, f10	! block 4
	li	t1, 0	! block 4
	bne	t0, t1, beq_else.11406	
	la	tmp, l.6252	
	flw	f0, 0(tmp)	! block 5
	finv	f1, f10	! block 5
	fmul	f0, f0, f1	! block 5
	fsw	f0, 16(s0)	! block 5
	jal	zero, beq_cont.11407	
beq_else.11406:
beq_cont.11407:
	mv	t0, s0	! block 7
	flw	f10, -24(sp)	! block 7
	flw	f11, -20(sp)	! block 7
	flw	f12, -16(sp)	! block 7
	flw	f13, -12(sp)	! block 7
	flw	f14, -8(sp)	! block 7
	flw	f15, -4(sp)	! block 7
	lw	s0, -36(sp)	! block 7
	lw	s1, -32(sp)	! block 7
	lw	s2, -28(sp)	! block 7
	ret
iter_setup_dirvec_constants.2771:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
	mv	s0, t2	! block 1
	mv	s1, t1	! block 1
	sw	t0, -16(sp)	! block 1
	sw	t6, -20(sp)	! block 1
	lw	t0, -20(sp)	! block 1
	lw	t2, 4(t0)	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 8	! block 1
	sw	s1, 4(t0)	! block 1
	lw	t1, -16(sp)	! block 1
	sw	t1, 0(t0)	! block 1
	sw	t0, -24(sp)	! block 1
	li	t0, 0	! block 1
	blt	s0, t0, bge_else.11408	
	slli	t0, s0, 2	! block 2
	add	t0, t2, t0	! block 2
	lw	s2, 0(t0)	! block 2
	lw	t0, -16(sp)	! block 2
	mv	t1, s1	! block 2
	subi	sp, sp, 32	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, d_const.2647	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 32	! block 2
	sw	t0, -28(sp)	! block 2
	lw	t0, -16(sp)	! block 2
	mv	t1, s1	! block 2
	subi	sp, sp, 32	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, d_vec.2645	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 32	! block 2
	mv	s1, t0	! block 2
	mv	t0, s2	! block 2
	subi	sp, sp, 32	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, o_form.2586	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 32	! block 2
	li	t1, 1	! block 2
	bne	t0, t1, beq_else.11409	
	mv	t0, s1	! block 4
	mv	t1, s2	! block 4
	subi	sp, sp, 32	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, setup_rect_table.2762	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 32	! block 4
	slli	t2, s0, 2	! block 4
	lw	t1, -28(sp)	! block 4
	add	t1, t1, t2	! block 4
	sw	t0, 0(t1)	! block 4
	jal	zero, beq_cont.11410	
beq_else.11409:
	li	t1, 2	! block 5
	bne	t0, t1, beq_else.11411	
	mv	t0, s1	! block 6
	mv	t1, s2	! block 6
	subi	sp, sp, 32	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, setup_surface_table.2765	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 32	! block 6
	slli	t2, s0, 2	! block 6
	lw	t1, -28(sp)	! block 6
	add	t1, t1, t2	! block 6
	sw	t0, 0(t1)	! block 6
	jal	zero, beq_cont.11412	
beq_else.11411:
	mv	t0, s1	! block 7
	mv	t1, s2	! block 7
	subi	sp, sp, 32	! block 7
	sw	ra, 0(sp)	! block 7
	jal	ra, setup_second_table.2768	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 32	! block 7
	slli	t2, s0, 2	! block 7
	lw	t1, -28(sp)	! block 7
	add	t1, t1, t2	! block 7
	sw	t0, 0(t1)	! block 7
beq_cont.11412:
beq_cont.11410:
	subi	t1, s0, 1	! block 9
	lw	t6, -20(sp)	! block 9
	lw	t0, -24(sp)	! block 9
	lw	s0, -12(sp)	! block 9
	lw	s1, -8(sp)	! block 9
	lw	s2, -4(sp)	! block 9
	lw	tmp, 0(t6)	! block 9
	jalr	zero, tmp, 0	! block 9
bge_else.11408:
	lw	s0, -12(sp)	! block 3
	lw	s1, -8(sp)	! block 3
	lw	s2, -4(sp)	! block 3
	ret
setup_dirvec_constants.2774:
	lw	t2, 8(t6)	! block 1
	lw	t6, 4(t6)	! block 1
	lw	t2, 0(t2)	! block 1
	subi	t2, t2, 1	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	zero, tmp, 0	! block 1
setup_startp_constants.2776:
	fsw	f15, -4(sp)	! block 1
	sw	s2, -8(sp)	! block 1
	sw	s1, -12(sp)	! block 1
	sw	s0, -16(sp)	! block 1
	sw	t1, -20(sp)	! block 1
	mv	s0, t0	! block 1
	sw	t6, -24(sp)	! block 1
	lw	t0, -24(sp)	! block 1
	lw	t2, 4(t0)	! block 1
	li	t0, 0	! block 1
	lw	t1, -20(sp)	! block 1
	blt	t1, t0, bge_else.11413	
	lw	t0, -20(sp)	! block 2
	slli	t0, t0, 2	! block 2
	add	t0, t2, t0	! block 2
	lw	s1, 0(t0)	! block 2
	mv	t0, s1	! block 2
	subi	sp, sp, 32	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, o_param_ctbl.2624	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 32	! block 2
	mv	s2, t0	! block 2
	mv	t0, s1	! block 2
	subi	sp, sp, 32	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, o_form.2586	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 32	! block 2
	sw	t0, -28(sp)	! block 2
	flw	f15, 0(s0)	! block 2
	mv	t0, s1	! block 2
	subi	sp, sp, 32	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, o_param_x.2602	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 32	! block 2
	fsub	f0, f15, f0	! block 2
	fsw	f0, 0(s2)	! block 2
	flw	f15, 4(s0)	! block 2
	mv	t0, s1	! block 2
	subi	sp, sp, 32	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, o_param_y.2604	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 32	! block 2
	fsub	f0, f15, f0	! block 2
	fsw	f0, 4(s2)	! block 2
	flw	f15, 8(s0)	! block 2
	mv	t0, s1	! block 2
	subi	sp, sp, 32	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, o_param_z.2606	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 32	! block 2
	fsub	f0, f15, f0	! block 2
	fsw	f0, 8(s2)	! block 2
	li	t0, 2	! block 2
	lw	t1, -28(sp)	! block 2
	bne	t1, t0, beq_else.11414	
	mv	t0, s1	! block 4
	subi	sp, sp, 32	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, o_param_abc.2600	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 32	! block 4
	flw	f0, 0(s2)	! block 4
	flw	f1, 4(s2)	! block 4
	flw	f2, 8(s2)	! block 4
	subi	sp, sp, 32	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, veciprod2.2565	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 32	! block 4
	fsw	f0, 12(s2)	! block 4
	jal	zero, beq_cont.11415	
beq_else.11414:
	lw	t1, -28(sp)	! block 5
	blt	t0, t1, bge_else.11416	
	jal	zero, bge_cont.11417	
bge_else.11416:
	flw	f0, 0(s2)	! block 7
	flw	f1, 4(s2)	! block 7
	flw	f2, 8(s2)	! block 7
	mv	t0, s1	! block 7
	subi	sp, sp, 32	! block 7
	sw	ra, 0(sp)	! block 7
	jal	ra, quadratic.2699	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 32	! block 7
	li	t0, 3	! block 7
	lw	t1, -28(sp)	! block 7
	bne	t1, t0, beq_else.11418	
	la	tmp, l.6252	
	flw	f1, 0(tmp)	! block 8
	fsub	f0, f0, f1	! block 8
	jal	zero, beq_cont.11419	
beq_else.11418:
beq_cont.11419:
	fsw	f0, 12(s2)	! block 10
bge_cont.11417:
beq_cont.11415:
	lw	t0, -20(sp)	! block 12
	subi	t1, t0, 1	! block 12
	lw	t6, -24(sp)	! block 12
	mv	t0, s0	! block 12
	flw	f15, -4(sp)	! block 12
	lw	s0, -16(sp)	! block 12
	lw	s1, -12(sp)	! block 12
	lw	s2, -8(sp)	! block 12
	lw	tmp, 0(t6)	! block 12
	jalr	zero, tmp, 0	! block 12
bge_else.11413:
	flw	f15, -4(sp)	! block 3
	lw	s0, -16(sp)	! block 3
	lw	s1, -12(sp)	! block 3
	lw	s2, -8(sp)	! block 3
	ret
setup_startp.2779:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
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
	lw	s0, -12(sp)	! block 1
	lw	s1, -8(sp)	! block 1
	lw	s2, -4(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	zero, tmp, 0	! block 1
is_rect_outside.2781:
	fsw	f15, -4(sp)	! block 1
	fsw	f2, -8(sp)	! block 1
	fmv	f15, f1	! block 1
	sw	t0, -12(sp)	! block 1
	fabs	f0, f0	! block 1
	fsw	f0, -16(sp)	! block 1
	lw	t0, -12(sp)	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_a.2594	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	flw	f1, -16(sp)	! block 1
	fless	t0, f1, f0	! block 1
	li	t1, 0	! block 1
	bne	t0, t1, beq_else.11420	
	li	t0, 0	! block 2
	jal	zero, beq_cont.11421	
beq_else.11420:
	fabs	f15, f15	! block 3
	lw	t0, -12(sp)	! block 3
	subi	sp, sp, 24	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_b.2596	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 24	! block 3
	fless	t0, f15, f0	! block 3
	li	t1, 0	! block 3
	bne	t0, t1, beq_else.11422	
	li	t0, 0	! block 4
	jal	zero, beq_cont.11423	
beq_else.11422:
	flw	f0, -8(sp)	! block 5
	fabs	f15, f0	! block 5
	lw	t0, -12(sp)	! block 5
	subi	sp, sp, 24	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, o_param_c.2598	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 24	! block 5
	fless	t0, f15, f0	! block 5
beq_cont.11423:
beq_cont.11421:
	li	t1, 0	! block 7
	bne	t0, t1, beq_else.11424	
	lw	t0, -12(sp)	! block 8
	subi	sp, sp, 24	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, o_isinvert.2590	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 24	! block 8
	xori	t0, t0, 1	! block 8
	flw	f15, -4(sp)	! block 8
	ret
beq_else.11424:
	lw	t0, -12(sp)	! block 9
	flw	f15, -4(sp)	! block 9
	jal	zero, o_isinvert.2590	! block 9
is_plane_outside.2786:
	fsw	f15, -4(sp)	! block 1
	fsw	f14, -8(sp)	! block 1
	fsw	f13, -12(sp)	! block 1
	sw	s2, -16(sp)	! block 1
	fmv	f13, f2	! block 1
	fmv	f14, f1	! block 1
	fmv	f15, f0	! block 1
	mv	s2, t0	! block 1
	mv	t0, s2	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_abc.2600	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	fmv	f0, f15	! block 1
	fmv	f1, f14	! block 1
	fmv	f2, f13	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, veciprod2.2565	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	fmv	f13, f0	! block 1
	mv	t0, s2	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_isinvert.2590	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	fisneg	t1, f13	! block 1
	xor	t0, t0, t1	! block 1
	xori	t0, t0, 1	! block 1
	flw	f13, -12(sp)	! block 1
	flw	f14, -8(sp)	! block 1
	flw	f15, -4(sp)	! block 1
	lw	s2, -16(sp)	! block 1
	ret
is_second_outside.2791:
	fsw	f15, -4(sp)	! block 1
	sw	s2, -8(sp)	! block 1
	mv	s2, t0	! block 1
	mv	t0, s2	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, quadratic.2699	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	fmv	f15, f0	! block 1
	mv	t0, s2	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_form.2586	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	li	t1, 3	! block 1
	bne	t0, t1, beq_else.11425	
	la	tmp, l.6252	
	flw	f0, 0(tmp)	! block 2
	fsub	f15, f15, f0	! block 2
	jal	zero, beq_cont.11426	
beq_else.11425:
beq_cont.11426:
	mv	t0, s2	! block 4
	subi	sp, sp, 16	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, o_isinvert.2590	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 16	! block 4
	fisneg	t1, f15	! block 4
	xor	t0, t0, t1	! block 4
	xori	t0, t0, 1	! block 4
	flw	f15, -4(sp)	! block 4
	lw	s2, -8(sp)	! block 4
	ret
is_outside.2796:
	fsw	f15, -4(sp)	! block 1
	fsw	f14, -8(sp)	! block 1
	fsw	f13, -12(sp)	! block 1
	sw	s2, -16(sp)	! block 1
	fmv	f13, f2	! block 1
	fmv	f14, f1	! block 1
	fmv	f15, f0	! block 1
	mv	s2, t0	! block 1
	mv	t0, s2	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_x.2602	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	fsub	f15, f15, f0	! block 1
	mv	t0, s2	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_y.2604	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	fsub	f14, f14, f0	! block 1
	mv	t0, s2	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_z.2606	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	fsub	f13, f13, f0	! block 1
	mv	t0, s2	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_form.2586	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	li	t1, 1	! block 1
	bne	t0, t1, beq_else.11427	
	mv	t0, s2	! block 2
	fmv	f0, f15	! block 2
	fmv	f1, f14	! block 2
	fmv	f2, f13	! block 2
	flw	f13, -12(sp)	! block 2
	flw	f14, -8(sp)	! block 2
	flw	f15, -4(sp)	! block 2
	lw	s2, -16(sp)	! block 2
	jal	zero, is_rect_outside.2781	! block 2
beq_else.11427:
	li	t1, 2	! block 3
	bne	t0, t1, beq_else.11428	
	mv	t0, s2	! block 4
	fmv	f0, f15	! block 4
	fmv	f1, f14	! block 4
	fmv	f2, f13	! block 4
	flw	f13, -12(sp)	! block 4
	flw	f14, -8(sp)	! block 4
	flw	f15, -4(sp)	! block 4
	lw	s2, -16(sp)	! block 4
	jal	zero, is_plane_outside.2786	! block 4
beq_else.11428:
	mv	t0, s2	! block 5
	fmv	f0, f15	! block 5
	fmv	f1, f14	! block 5
	fmv	f2, f13	! block 5
	flw	f13, -12(sp)	! block 5
	flw	f14, -8(sp)	! block 5
	flw	f15, -4(sp)	! block 5
	lw	s2, -16(sp)	! block 5
	jal	zero, is_second_outside.2791	! block 5
check_all_inside.2801:
	fsw	f15, -4(sp)	! block 1
	fsw	f14, -8(sp)	! block 1
	fmv	f14, f2	! block 1
	fmv	f15, f1	! block 1
	fsw	f0, -12(sp)	! block 1
	sw	t1, -16(sp)	! block 1
	sw	t0, -20(sp)	! block 1
	sw	t6, -24(sp)	! block 1
	lw	t0, -24(sp)	! block 1
	lw	t2, 4(t0)	! block 1
	lw	t0, -20(sp)	! block 1
	slli	t1, t0, 2	! block 1
	lw	t0, -16(sp)	! block 1
	add	t0, t0, t1	! block 1
	lw	t1, 0(t0)	! block 1
	li	t0, -1	! block 1
	bne	t1, t0, beq_else.11429	
	li	t0, 1	! block 2
	flw	f14, -8(sp)	! block 2
	flw	f15, -4(sp)	! block 2
	ret
beq_else.11429:
	slli	t0, t1, 2	! block 3
	add	t0, t2, t0	! block 3
	lw	t0, 0(t0)	! block 3
	flw	f0, -12(sp)	! block 3
	fmv	f1, f15	! block 3
	fmv	f2, f14	! block 3
	subi	sp, sp, 32	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, is_outside.2796	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 32	! block 3
	li	t1, 0	! block 3
	bne	t0, t1, beq_else.11430	
	lw	t0, -20(sp)	! block 4
	addi	t0, t0, 1	! block 4
	lw	t6, -24(sp)	! block 4
	lw	t1, -16(sp)	! block 4
	flw	f0, -12(sp)	! block 4
	fmv	f1, f15	! block 4
	fmv	f2, f14	! block 4
	flw	f14, -8(sp)	! block 4
	flw	f15, -4(sp)	! block 4
	lw	tmp, 0(t6)	! block 4
	jalr	zero, tmp, 0	! block 4
beq_else.11430:
	li	t0, 0	! block 5
	flw	f14, -8(sp)	! block 5
	flw	f15, -4(sp)	! block 5
	ret
shadow_check_and_group.2807:
	sw	s2, -4(sp)	! block 1
	sw	t1, -8(sp)	! block 1
	sw	t0, -12(sp)	! block 1
	mv	s2, t6	! block 1
	lw	t1, 32(s2)	! block 1
	lw	t6, 28(s2)	! block 1
	lw	t0, 24(s2)	! block 1
	sw	t0, -16(sp)	! block 1
	lw	t0, 20(s2)	! block 1
	sw	t0, -20(sp)	! block 1
	lw	t0, 16(s2)	! block 1
	sw	t0, -24(sp)	! block 1
	lw	t0, 12(s2)	! block 1
	sw	t0, -28(sp)	! block 1
	lw	t2, 8(s2)	! block 1
	lw	t0, 4(s2)	! block 1
	sw	t0, -32(sp)	! block 1
	lw	t0, -12(sp)	! block 1
	slli	t3, t0, 2	! block 1
	lw	t0, -8(sp)	! block 1
	add	t0, t0, t3	! block 1
	lw	t0, 0(t0)	! block 1
	sw	t0, -36(sp)	! block 1
	li	t0, -1	! block 1
	lw	t3, -36(sp)	! block 1
	bne	t3, t0, beq_else.11431	
	li	t0, 0	! block 2
	lw	s2, -4(sp)	! block 2
	ret
beq_else.11431:
	lw	t0, -36(sp)	! block 3
	lw	t3, -28(sp)	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	lw	tmp, 0(t6)	! block 3
	jalr	ra, tmp, 0	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
	li	t2, 0	! block 3
	lw	t1, -16(sp)	! block 3
	flw	f1, 0(t1)	! block 3
	bne	t0, t2, beq_else.11432	
	li	t1, 0	! block 4
	jal	zero, beq_cont.11433	
beq_else.11432:
	la	tmp, l.6630	
	flw	f0, 0(tmp)	! block 5
	fless	t1, f1, f0	! block 5
beq_cont.11433:
	li	t0, 0	! block 6
	bne	t1, t0, beq_else.11434	
	lw	t0, -36(sp)	! block 7
	slli	t1, t0, 2	! block 7
	lw	t0, -20(sp)	! block 7
	add	t0, t0, t1	! block 7
	lw	t0, 0(t0)	! block 7
	subi	sp, sp, 40	! block 7
	sw	ra, 0(sp)	! block 7
	jal	ra, o_isinvert.2590	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 40	! block 7
	li	t1, 0	! block 7
	bne	t0, t1, beq_else.11435	
	li	t0, 0	! block 9
	lw	s2, -4(sp)	! block 9
	ret
beq_else.11435:
	lw	t0, -12(sp)	! block 10
	addi	t0, t0, 1	! block 10
	mv	t6, s2	! block 10
	lw	t1, -8(sp)	! block 10
	lw	s2, -4(sp)	! block 10
	lw	tmp, 0(t6)	! block 10
	jalr	zero, tmp, 0	! block 10
beq_else.11434:
	la	tmp, l.6631	
	flw	f0, 0(tmp)	! block 8
	fadd	f2, f0, f1	! block 8
	lw	t1, -24(sp)	! block 8
	flw	f0, 0(t1)	! block 8
	fmul	f0, f0, f2	! block 8
	lw	t1, -28(sp)	! block 8
	flw	f1, 0(t1)	! block 8
	fadd	f0, f0, f1	! block 8
	lw	t1, -24(sp)	! block 8
	flw	f1, 4(t1)	! block 8
	fmul	f1, f1, f2	! block 8
	lw	t1, -28(sp)	! block 8
	flw	f3, 4(t1)	! block 8
	fadd	f1, f1, f3	! block 8
	lw	t1, -24(sp)	! block 8
	flw	f3, 8(t1)	! block 8
	fmul	f2, f3, f2	! block 8
	lw	t1, -28(sp)	! block 8
	flw	f3, 8(t1)	! block 8
	fadd	f2, f2, f3	! block 8
	lw	t6, -32(sp)	! block 8
	lw	t1, -8(sp)	! block 8
	subi	sp, sp, 40	! block 8
	sw	ra, 0(sp)	! block 8
	lw	tmp, 0(t6)	! block 8
	jalr	ra, tmp, 0	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 40	! block 8
	li	t1, 0	! block 8
	bne	t0, t1, beq_else.11436	
	lw	t0, -12(sp)	! block 11
	addi	t0, t0, 1	! block 11
	mv	t6, s2	! block 11
	lw	t1, -8(sp)	! block 11
	lw	s2, -4(sp)	! block 11
	lw	tmp, 0(t6)	! block 11
	jalr	zero, tmp, 0	! block 11
beq_else.11436:
	li	t0, 1	! block 12
	lw	s2, -4(sp)	! block 12
	ret
shadow_check_one_or_group.2810:
	sw	s2, -4(sp)	! block 1
	sw	t1, -8(sp)	! block 1
	sw	t0, -12(sp)	! block 1
	mv	s2, t6	! block 1
	lw	t6, 8(s2)	! block 1
	lw	t2, 4(s2)	! block 1
	lw	t0, -12(sp)	! block 1
	slli	t1, t0, 2	! block 1
	lw	t0, -8(sp)	! block 1
	add	t0, t0, t1	! block 1
	lw	t1, 0(t0)	! block 1
	li	t0, -1	! block 1
	bne	t1, t0, beq_else.11437	
	li	t0, 0	! block 2
	lw	s2, -4(sp)	! block 2
	ret
beq_else.11437:
	slli	t0, t1, 2	! block 3
	add	t0, t2, t0	! block 3
	lw	t1, 0(t0)	! block 3
	li	t0, 0	! block 3
	subi	sp, sp, 16	! block 3
	sw	ra, 0(sp)	! block 3
	lw	tmp, 0(t6)	! block 3
	jalr	ra, tmp, 0	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 16	! block 3
	li	t1, 0	! block 3
	bne	t0, t1, beq_else.11438	
	lw	t0, -12(sp)	! block 4
	addi	t0, t0, 1	! block 4
	mv	t6, s2	! block 4
	lw	t1, -8(sp)	! block 4
	lw	s2, -4(sp)	! block 4
	lw	tmp, 0(t6)	! block 4
	jalr	zero, tmp, 0	! block 4
beq_else.11438:
	li	t0, 1	! block 5
	lw	s2, -4(sp)	! block 5
	ret
shadow_check_one_or_matrix.2813:
	sw	t1, -4(sp)	! block 1
	sw	t0, -8(sp)	! block 1
	sw	t6, -12(sp)	! block 1
	lw	t0, -12(sp)	! block 1
	lw	t1, 24(t0)	! block 1
	lw	t0, -12(sp)	! block 1
	lw	t6, 20(t0)	! block 1
	lw	t0, -12(sp)	! block 1
	lw	t0, 16(t0)	! block 1
	sw	t0, -16(sp)	! block 1
	lw	t0, -12(sp)	! block 1
	lw	t0, 12(t0)	! block 1
	sw	t0, -20(sp)	! block 1
	lw	t0, -12(sp)	! block 1
	lw	t3, 8(t0)	! block 1
	lw	t0, -12(sp)	! block 1
	lw	t2, 4(t0)	! block 1
	lw	t0, -8(sp)	! block 1
	slli	t4, t0, 2	! block 1
	lw	t0, -4(sp)	! block 1
	add	t0, t0, t4	! block 1
	lw	t0, 0(t0)	! block 1
	sw	t0, -24(sp)	! block 1
	lw	t0, -24(sp)	! block 1
	lw	t0, 0(t0)	! block 1
	li	t4, -1	! block 1
	bne	t0, t4, beq_else.11439	
	li	t0, 0	! block 2
	ret
beq_else.11439:
	li	t4, 99	! block 3
	bne	t0, t4, beq_else.11440	
	li	t0, 1	! block 4
	jal	zero, beq_cont.11441	
beq_else.11440:
	subi	sp, sp, 32	! block 5
	sw	ra, 0(sp)	! block 5
	lw	tmp, 0(t6)	! block 5
	jalr	ra, tmp, 0	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 32	! block 5
	li	t1, 0	! block 5
	bne	t0, t1, beq_else.11442	
	li	t0, 0	! block 6
	jal	zero, beq_cont.11443	
beq_else.11442:
	lw	t0, -16(sp)	! block 7
	flw	f0, 0(t0)	! block 7
	la	tmp, l.6644	
	flw	f1, 0(tmp)	! block 7
	fless	t0, f0, f1	! block 7
	li	t1, 0	! block 7
	bne	t0, t1, beq_else.11444	
	li	t0, 0	! block 8
	jal	zero, beq_cont.11445	
beq_else.11444:
	li	t0, 1	! block 9
	lw	t6, -20(sp)	! block 9
	lw	t1, -24(sp)	! block 9
	subi	sp, sp, 32	! block 9
	sw	ra, 0(sp)	! block 9
	lw	tmp, 0(t6)	! block 9
	jalr	ra, tmp, 0	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 32	! block 9
	li	t1, 0	! block 9
	bne	t0, t1, beq_else.11446	
	li	t0, 0	! block 10
	jal	zero, beq_cont.11447	
beq_else.11446:
	li	t0, 1	! block 11
beq_cont.11447:
beq_cont.11445:
beq_cont.11443:
beq_cont.11441:
	li	t1, 0	! block 15
	bne	t0, t1, beq_else.11448	
	lw	t0, -8(sp)	! block 16
	addi	t0, t0, 1	! block 16
	lw	t6, -12(sp)	! block 16
	lw	t1, -4(sp)	! block 16
	lw	tmp, 0(t6)	! block 16
	jalr	zero, tmp, 0	! block 16
beq_else.11448:
	li	t0, 1	! block 17
	lw	t6, -20(sp)	! block 17
	lw	t1, -24(sp)	! block 17
	subi	sp, sp, 32	! block 17
	sw	ra, 0(sp)	! block 17
	lw	tmp, 0(t6)	! block 17
	jalr	ra, tmp, 0	! block 17
	lw	ra, 0(sp)	! block 17
	addi	sp, sp, 32	! block 17
	li	t1, 0	! block 17
	bne	t0, t1, beq_else.11449	
	lw	t0, -8(sp)	! block 18
	addi	t0, t0, 1	! block 18
	lw	t6, -12(sp)	! block 18
	lw	t1, -4(sp)	! block 18
	lw	tmp, 0(t6)	! block 18
	jalr	zero, tmp, 0	! block 18
beq_else.11449:
	li	t0, 1	! block 19
	ret
solve_each_element.2816:
	fsw	f15, -4(sp)	! block 1
	sw	s2, -8(sp)	! block 1
	sw	s1, -12(sp)	! block 1
	sw	s0, -16(sp)	! block 1
	mv	s0, t2	! block 1
	sw	t1, -20(sp)	! block 1
	sw	t0, -24(sp)	! block 1
	mv	s1, t6	! block 1
	lw	t0, 36(s1)	! block 1
	sw	t0, -28(sp)	! block 1
	lw	s2, 32(s1)	! block 1
	lw	t0, 28(s1)	! block 1
	sw	t0, -32(sp)	! block 1
	lw	t6, 24(s1)	! block 1
	lw	t0, 20(s1)	! block 1
	sw	t0, -36(sp)	! block 1
	lw	t0, 16(s1)	! block 1
	sw	t0, -40(sp)	! block 1
	lw	t0, 12(s1)	! block 1
	sw	t0, -44(sp)	! block 1
	lw	t0, 8(s1)	! block 1
	sw	t0, -48(sp)	! block 1
	lw	t0, 4(s1)	! block 1
	sw	t0, -52(sp)	! block 1
	lw	t0, -24(sp)	! block 1
	slli	t1, t0, 2	! block 1
	lw	t0, -20(sp)	! block 1
	add	t0, t0, t1	! block 1
	lw	t0, 0(t0)	! block 1
	sw	t0, -56(sp)	! block 1
	li	t0, -1	! block 1
	lw	t1, -56(sp)	! block 1
	bne	t1, t0, beq_else.11450	
	flw	f15, -4(sp)	! block 2
	lw	s0, -16(sp)	! block 2
	lw	s1, -12(sp)	! block 2
	lw	s2, -8(sp)	! block 2
	ret
beq_else.11450:
	lw	t0, -56(sp)	! block 3
	mv	t1, s0	! block 3
	mv	t2, s2	! block 3
	subi	sp, sp, 64	! block 3
	sw	ra, 0(sp)	! block 3
	lw	tmp, 0(t6)	! block 3
	jalr	ra, tmp, 0	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 64	! block 3
	sw	t0, -60(sp)	! block 3
	li	t0, 0	! block 3
	lw	t1, -60(sp)	! block 3
	bne	t1, t0, beq_else.11451	
	lw	t0, -56(sp)	! block 4
	slli	t1, t0, 2	! block 4
	lw	t0, -36(sp)	! block 4
	add	t0, t0, t1	! block 4
	lw	t0, 0(t0)	! block 4
	subi	sp, sp, 64	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, o_isinvert.2590	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 64	! block 4
	li	t1, 0	! block 4
	bne	t0, t1, beq_else.11452	
	flw	f15, -4(sp)	! block 6
	lw	s0, -16(sp)	! block 6
	lw	s1, -12(sp)	! block 6
	lw	s2, -8(sp)	! block 6
	ret
beq_else.11452:
	lw	t0, -24(sp)	! block 7
	addi	t0, t0, 1	! block 7
	mv	t6, s1	! block 7
	lw	t1, -20(sp)	! block 7
	mv	t2, s0	! block 7
	flw	f15, -4(sp)	! block 7
	lw	s0, -16(sp)	! block 7
	lw	s1, -12(sp)	! block 7
	lw	s2, -8(sp)	! block 7
	lw	tmp, 0(t6)	! block 7
	jalr	zero, tmp, 0	! block 7
beq_else.11451:
	lw	t0, -32(sp)	! block 5
	flw	f1, 0(t0)	! block 5
	la	tmp, l.6269	
	flw	f0, 0(tmp)	! block 5
	fless	t0, f0, f1	! block 5
	li	t1, 0	! block 5
	bne	t0, t1, beq_else.11453	
	jal	zero, beq_cont.11454	
beq_else.11453:
	lw	t0, -28(sp)	! block 9
	flw	f0, 0(t0)	! block 9
	fless	t1, f1, f0	! block 9
	li	t0, 0	! block 9
	bne	t1, t0, beq_else.11455	
	jal	zero, beq_cont.11456	
beq_else.11455:
	la	tmp, l.6631	
	flw	f0, 0(tmp)	! block 11
	fadd	f15, f0, f1	! block 11
	flw	f0, 0(s0)	! block 11
	fmul	f0, f0, f15	! block 11
	flw	f1, 0(s2)	! block 11
	fadd	f0, f0, f1	! block 11
	fsw	f0, -64(sp)	! block 11
	flw	f0, 4(s0)	! block 11
	fmul	f0, f0, f15	! block 11
	flw	f1, 4(s2)	! block 11
	fadd	f0, f0, f1	! block 11
	fsw	f0, -68(sp)	! block 11
	flw	f0, 8(s0)	! block 11
	fmul	f0, f0, f15	! block 11
	flw	f1, 8(s2)	! block 11
	fadd	f0, f0, f1	! block 11
	fsw	f0, -72(sp)	! block 11
	lw	t6, -52(sp)	! block 11
	lw	t1, -20(sp)	! block 11
	flw	f0, -64(sp)	! block 11
	flw	f1, -68(sp)	! block 11
	flw	f2, -72(sp)	! block 11
	subi	sp, sp, 80	! block 11
	sw	ra, 0(sp)	! block 11
	lw	tmp, 0(t6)	! block 11
	jalr	ra, tmp, 0	! block 11
	lw	ra, 0(sp)	! block 11
	addi	sp, sp, 80	! block 11
	li	t1, 0	! block 11
	bne	t0, t1, beq_else.11457	
	jal	zero, beq_cont.11458	
beq_else.11457:
	lw	t0, -28(sp)	! block 13
	fsw	f15, 0(t0)	! block 13
	lw	t0, -44(sp)	! block 13
	flw	f0, -64(sp)	! block 13
	flw	f1, -68(sp)	! block 13
	flw	f2, -72(sp)	! block 13
	subi	sp, sp, 80	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, vecset.2546	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 80	! block 13
	lw	t1, -56(sp)	! block 13
	lw	t0, -48(sp)	! block 13
	sw	t1, 0(t0)	! block 13
	lw	t1, -60(sp)	! block 13
	lw	t0, -40(sp)	! block 13
	sw	t1, 0(t0)	! block 13
beq_cont.11458:
beq_cont.11456:
beq_cont.11454:
	lw	t0, -24(sp)	! block 16
	addi	t0, t0, 1	! block 16
	mv	t6, s1	! block 16
	lw	t1, -20(sp)	! block 16
	mv	t2, s0	! block 16
	flw	f15, -4(sp)	! block 16
	lw	s0, -16(sp)	! block 16
	lw	s1, -12(sp)	! block 16
	lw	s2, -8(sp)	! block 16
	lw	tmp, 0(t6)	! block 16
	jalr	zero, tmp, 0	! block 16
solve_one_or_network.2820:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
	sw	t2, -16(sp)	! block 1
	mv	s0, t1	! block 1
	mv	s2, t0	! block 1
	mv	s1, t6	! block 1
	lw	t6, 8(s1)	! block 1
	lw	t1, 4(s1)	! block 1
	slli	t0, s2, 2	! block 1
	add	t0, s0, t0	! block 1
	lw	t2, 0(t0)	! block 1
	li	t0, -1	! block 1
	bne	t2, t0, beq_else.11459	
	lw	s0, -12(sp)	! block 2
	lw	s1, -8(sp)	! block 2
	lw	s2, -4(sp)	! block 2
	ret
beq_else.11459:
	slli	t0, t2, 2	! block 3
	add	t0, t1, t0	! block 3
	lw	t1, 0(t0)	! block 3
	li	t0, 0	! block 3
	lw	t2, -16(sp)	! block 3
	subi	sp, sp, 24	! block 3
	sw	ra, 0(sp)	! block 3
	lw	tmp, 0(t6)	! block 3
	jalr	ra, tmp, 0	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 24	! block 3
	addi	t0, s2, 1	! block 3
	mv	t6, s1	! block 3
	mv	t1, s0	! block 3
	lw	t2, -16(sp)	! block 3
	lw	s0, -12(sp)	! block 3
	lw	s1, -8(sp)	! block 3
	lw	s2, -4(sp)	! block 3
	lw	tmp, 0(t6)	! block 3
	jalr	zero, tmp, 0	! block 3
trace_or_matrix.2824:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
	mv	s0, t2	! block 1
	sw	t1, -16(sp)	! block 1
	sw	t0, -20(sp)	! block 1
	mv	s1, t6	! block 1
	lw	t0, 20(s1)	! block 1
	sw	t0, -24(sp)	! block 1
	lw	t2, 16(s1)	! block 1
	lw	t0, 12(s1)	! block 1
	sw	t0, -28(sp)	! block 1
	lw	t6, 8(s1)	! block 1
	lw	t0, 4(s1)	! block 1
	sw	t0, -32(sp)	! block 1
	lw	t0, -20(sp)	! block 1
	slli	t1, t0, 2	! block 1
	lw	t0, -16(sp)	! block 1
	add	t0, t0, t1	! block 1
	lw	s2, 0(t0)	! block 1
	lw	t0, 0(s2)	! block 1
	li	t1, -1	! block 1
	bne	t0, t1, beq_else.11460	
	lw	s0, -12(sp)	! block 2
	lw	s1, -8(sp)	! block 2
	lw	s2, -4(sp)	! block 2
	ret
beq_else.11460:
	li	t1, 99	! block 3
	bne	t0, t1, beq_else.11461	
	li	t0, 1	! block 4
	lw	t6, -32(sp)	! block 4
	mv	t1, s2	! block 4
	mv	t2, s0	! block 4
	subi	sp, sp, 40	! block 4
	sw	ra, 0(sp)	! block 4
	lw	tmp, 0(t6)	! block 4
	jalr	ra, tmp, 0	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 40	! block 4
	jal	zero, beq_cont.11462	
beq_else.11461:
	mv	t1, s0	! block 5
	subi	sp, sp, 40	! block 5
	sw	ra, 0(sp)	! block 5
	lw	tmp, 0(t6)	! block 5
	jalr	ra, tmp, 0	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 40	! block 5
	li	t1, 0	! block 5
	bne	t0, t1, beq_else.11463	
	jal	zero, beq_cont.11464	
beq_else.11463:
	lw	t0, -28(sp)	! block 7
	flw	f1, 0(t0)	! block 7
	lw	t0, -24(sp)	! block 7
	flw	f0, 0(t0)	! block 7
	fless	t0, f1, f0	! block 7
	li	t1, 0	! block 7
	bne	t0, t1, beq_else.11465	
	jal	zero, beq_cont.11466	
beq_else.11465:
	li	t0, 1	! block 9
	lw	t6, -32(sp)	! block 9
	mv	t1, s2	! block 9
	mv	t2, s0	! block 9
	subi	sp, sp, 40	! block 9
	sw	ra, 0(sp)	! block 9
	lw	tmp, 0(t6)	! block 9
	jalr	ra, tmp, 0	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 40	! block 9
beq_cont.11466:
beq_cont.11464:
beq_cont.11462:
	lw	t0, -20(sp)	! block 12
	addi	t0, t0, 1	! block 12
	mv	t6, s1	! block 12
	lw	t1, -16(sp)	! block 12
	mv	t2, s0	! block 12
	lw	s0, -12(sp)	! block 12
	lw	s1, -8(sp)	! block 12
	lw	s2, -4(sp)	! block 12
	lw	tmp, 0(t6)	! block 12
	jalr	zero, tmp, 0	! block 12
judge_intersection.2828:
	sw	s2, -4(sp)	! block 1
	mv	t2, t0	! block 1
	lw	t3, 12(t6)	! block 1
	lw	s2, 8(t6)	! block 1
	lw	t1, 4(t6)	! block 1
	la	tmp, l.6664	
	flw	f0, 0(tmp)	! block 1
	fsw	f0, 0(s2)	! block 1
	li	t0, 0	! block 1
	lw	t1, 0(t1)	! block 1
	mv	t6, t3	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	flw	f1, 0(s2)	! block 1
	la	tmp, l.6644	
	flw	f0, 0(tmp)	! block 1
	fless	t0, f0, f1	! block 1
	li	t1, 0	! block 1
	bne	t0, t1, beq_else.11467	
	li	t0, 0	! block 2
	lw	s2, -4(sp)	! block 2
	ret
beq_else.11467:
	la	tmp, l.6668	
	flw	f0, 0(tmp)	! block 3
	fless	t0, f1, f0	! block 3
	lw	s2, -4(sp)	! block 3
	ret
solve_each_element_fast.2830:
	fsw	f15, -4(sp)	! block 1
	sw	s2, -8(sp)	! block 1
	sw	s1, -12(sp)	! block 1
	sw	t1, -16(sp)	! block 1
	sw	t0, -20(sp)	! block 1
	mv	s1, t6	! block 1
	lw	t0, 36(s1)	! block 1
	sw	t0, -24(sp)	! block 1
	lw	t0, 32(s1)	! block 1
	sw	t0, -28(sp)	! block 1
	lw	t0, 28(s1)	! block 1
	sw	t0, -32(sp)	! block 1
	lw	t0, 24(s1)	! block 1
	sw	t0, -36(sp)	! block 1
	lw	t0, 20(s1)	! block 1
	sw	t0, -40(sp)	! block 1
	lw	t0, 16(s1)	! block 1
	sw	t0, -44(sp)	! block 1
	lw	t0, 12(s1)	! block 1
	sw	t0, -48(sp)	! block 1
	lw	t0, 8(s1)	! block 1
	sw	t0, -52(sp)	! block 1
	lw	t0, 4(s1)	! block 1
	sw	t0, -56(sp)	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 8	! block 1
	sw	t3, 4(t0)	! block 1
	sw	t2, 0(t0)	! block 1
	sw	t0, -60(sp)	! block 1
	mv	t0, t2	! block 1
	mv	t1, t3	! block 1
	subi	sp, sp, 64	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, d_vec.2645	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 64	! block 1
	sw	t0, -64(sp)	! block 1
	lw	t0, -20(sp)	! block 1
	slli	t1, t0, 2	! block 1
	lw	t0, -16(sp)	! block 1
	add	t0, t0, t1	! block 1
	lw	s2, 0(t0)	! block 1
	li	t0, -1	! block 1
	bne	s2, t0, beq_else.11468	
	flw	f15, -4(sp)	! block 2
	lw	s1, -12(sp)	! block 2
	lw	s2, -8(sp)	! block 2
	ret
beq_else.11468:
	lw	t6, -32(sp)	! block 3
	mv	t0, s2	! block 3
	lw	t1, -60(sp)	! block 3
	subi	sp, sp, 72	! block 3
	sw	ra, 0(sp)	! block 3
	lw	tmp, 0(t6)	! block 3
	jalr	ra, tmp, 0	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 72	! block 3
	sw	t0, -68(sp)	! block 3
	li	t0, 0	! block 3
	lw	t1, -68(sp)	! block 3
	bne	t1, t0, beq_else.11469	
	slli	t1, s2, 2	! block 4
	lw	t0, -40(sp)	! block 4
	add	t0, t0, t1	! block 4
	lw	t0, 0(t0)	! block 4
	subi	sp, sp, 72	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, o_isinvert.2590	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 72	! block 4
	li	t1, 0	! block 4
	bne	t0, t1, beq_else.11470	
	flw	f15, -4(sp)	! block 6
	lw	s1, -12(sp)	! block 6
	lw	s2, -8(sp)	! block 6
	ret
beq_else.11470:
	lw	t0, -20(sp)	! block 7
	addi	t0, t0, 1	! block 7
	mv	t6, s1	! block 7
	lw	t1, -16(sp)	! block 7
	lw	t2, -60(sp)	! block 7
	flw	f15, -4(sp)	! block 7
	lw	s1, -12(sp)	! block 7
	lw	s2, -8(sp)	! block 7
	lw	tmp, 0(t6)	! block 7
	jalr	zero, tmp, 0	! block 7
beq_else.11469:
	lw	t0, -36(sp)	! block 5
	flw	f1, 0(t0)	! block 5
	la	tmp, l.6269	
	flw	f0, 0(tmp)	! block 5
	fless	t0, f0, f1	! block 5
	li	t1, 0	! block 5
	bne	t0, t1, beq_else.11471	
	jal	zero, beq_cont.11472	
beq_else.11471:
	lw	t0, -24(sp)	! block 9
	flw	f0, 0(t0)	! block 9
	fless	t1, f1, f0	! block 9
	li	t0, 0	! block 9
	bne	t1, t0, beq_else.11473	
	jal	zero, beq_cont.11474	
beq_else.11473:
	la	tmp, l.6631	
	flw	f0, 0(tmp)	! block 11
	fadd	f15, f0, f1	! block 11
	lw	t1, -64(sp)	! block 11
	flw	f0, 0(t1)	! block 11
	fmul	f0, f0, f15	! block 11
	lw	t1, -28(sp)	! block 11
	flw	f1, 0(t1)	! block 11
	fadd	f0, f0, f1	! block 11
	fsw	f0, -72(sp)	! block 11
	lw	t1, -64(sp)	! block 11
	flw	f0, 4(t1)	! block 11
	fmul	f0, f0, f15	! block 11
	lw	t1, -28(sp)	! block 11
	flw	f1, 4(t1)	! block 11
	fadd	f0, f0, f1	! block 11
	fsw	f0, -76(sp)	! block 11
	lw	t1, -64(sp)	! block 11
	flw	f0, 8(t1)	! block 11
	fmul	f0, f0, f15	! block 11
	lw	t1, -28(sp)	! block 11
	flw	f1, 8(t1)	! block 11
	fadd	f0, f0, f1	! block 11
	fsw	f0, -80(sp)	! block 11
	lw	t6, -56(sp)	! block 11
	lw	t1, -16(sp)	! block 11
	flw	f0, -72(sp)	! block 11
	flw	f1, -76(sp)	! block 11
	flw	f2, -80(sp)	! block 11
	subi	sp, sp, 88	! block 11
	sw	ra, 0(sp)	! block 11
	lw	tmp, 0(t6)	! block 11
	jalr	ra, tmp, 0	! block 11
	lw	ra, 0(sp)	! block 11
	addi	sp, sp, 88	! block 11
	li	t1, 0	! block 11
	bne	t0, t1, beq_else.11475	
	jal	zero, beq_cont.11476	
beq_else.11475:
	lw	t0, -24(sp)	! block 13
	fsw	f15, 0(t0)	! block 13
	lw	t0, -48(sp)	! block 13
	flw	f0, -72(sp)	! block 13
	flw	f1, -76(sp)	! block 13
	flw	f2, -80(sp)	! block 13
	subi	sp, sp, 88	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, vecset.2546	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 88	! block 13
	lw	t0, -52(sp)	! block 13
	sw	s2, 0(t0)	! block 13
	lw	t1, -68(sp)	! block 13
	lw	t0, -44(sp)	! block 13
	sw	t1, 0(t0)	! block 13
beq_cont.11476:
beq_cont.11474:
beq_cont.11472:
	lw	t0, -20(sp)	! block 16
	addi	t0, t0, 1	! block 16
	mv	t6, s1	! block 16
	lw	t1, -16(sp)	! block 16
	lw	t2, -60(sp)	! block 16
	flw	f15, -4(sp)	! block 16
	lw	s1, -12(sp)	! block 16
	lw	s2, -8(sp)	! block 16
	lw	tmp, 0(t6)	! block 16
	jalr	zero, tmp, 0	! block 16
solve_one_or_network_fast.2834:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
	mv	s0, t1	! block 1
	mv	s2, t0	! block 1
	mv	s1, t6	! block 1
	lw	t6, 8(s1)	! block 1
	lw	t1, 4(s1)	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 8	! block 1
	sw	t3, 4(t0)	! block 1
	sw	t2, 0(t0)	! block 1
	sw	t0, -16(sp)	! block 1
	slli	t0, s2, 2	! block 1
	add	t0, s0, t0	! block 1
	lw	t4, 0(t0)	! block 1
	li	t0, -1	! block 1
	bne	t4, t0, beq_else.11477	
	lw	s0, -12(sp)	! block 2
	lw	s1, -8(sp)	! block 2
	lw	s2, -4(sp)	! block 2
	ret
beq_else.11477:
	slli	t0, t4, 2	! block 3
	add	t0, t1, t0	! block 3
	lw	t1, 0(t0)	! block 3
	li	t0, 0	! block 3
	subi	sp, sp, 24	! block 3
	sw	ra, 0(sp)	! block 3
	lw	tmp, 0(t6)	! block 3
	jalr	ra, tmp, 0	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 24	! block 3
	addi	t0, s2, 1	! block 3
	mv	t6, s1	! block 3
	mv	t1, s0	! block 3
	lw	t2, -16(sp)	! block 3
	lw	s0, -12(sp)	! block 3
	lw	s1, -8(sp)	! block 3
	lw	s2, -4(sp)	! block 3
	lw	tmp, 0(t6)	! block 3
	jalr	zero, tmp, 0	! block 3
trace_or_matrix_fast.2838:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
	sw	t1, -16(sp)	! block 1
	sw	t0, -20(sp)	! block 1
	mv	s1, t6	! block 1
	lw	t0, 16(s1)	! block 1
	sw	t0, -24(sp)	! block 1
	lw	t6, 12(s1)	! block 1
	lw	t0, 8(s1)	! block 1
	sw	t0, -28(sp)	! block 1
	lw	t0, 4(s1)	! block 1
	sw	t0, -32(sp)	! block 1
	mv	s0, hp	! block 1
	addi	hp, hp, 8	! block 1
	sw	t3, 4(s0)	! block 1
	sw	t2, 0(s0)	! block 1
	lw	t0, -20(sp)	! block 1
	slli	t1, t0, 2	! block 1
	lw	t0, -16(sp)	! block 1
	add	t0, t0, t1	! block 1
	lw	s2, 0(t0)	! block 1
	lw	t0, 0(s2)	! block 1
	li	t1, -1	! block 1
	bne	t0, t1, beq_else.11478	
	lw	s0, -12(sp)	! block 2
	lw	s1, -8(sp)	! block 2
	lw	s2, -4(sp)	! block 2
	ret
beq_else.11478:
	li	t1, 99	! block 3
	bne	t0, t1, beq_else.11479	
	li	t0, 1	! block 4
	lw	t6, -32(sp)	! block 4
	mv	t1, s2	! block 4
	subi	sp, sp, 40	! block 4
	sw	ra, 0(sp)	! block 4
	lw	tmp, 0(t6)	! block 4
	jalr	ra, tmp, 0	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 40	! block 4
	jal	zero, beq_cont.11480	
beq_else.11479:
	mv	t1, t2	! block 5
	mv	t2, t3	! block 5
	subi	sp, sp, 40	! block 5
	sw	ra, 0(sp)	! block 5
	lw	tmp, 0(t6)	! block 5
	jalr	ra, tmp, 0	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 40	! block 5
	li	t1, 0	! block 5
	bne	t0, t1, beq_else.11481	
	jal	zero, beq_cont.11482	
beq_else.11481:
	lw	t0, -28(sp)	! block 7
	flw	f1, 0(t0)	! block 7
	lw	t0, -24(sp)	! block 7
	flw	f0, 0(t0)	! block 7
	fless	t0, f1, f0	! block 7
	li	t1, 0	! block 7
	bne	t0, t1, beq_else.11483	
	jal	zero, beq_cont.11484	
beq_else.11483:
	li	t0, 1	! block 9
	lw	t6, -32(sp)	! block 9
	mv	t1, s2	! block 9
	mv	t2, s0	! block 9
	subi	sp, sp, 40	! block 9
	sw	ra, 0(sp)	! block 9
	lw	tmp, 0(t6)	! block 9
	jalr	ra, tmp, 0	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 40	! block 9
beq_cont.11484:
beq_cont.11482:
beq_cont.11480:
	lw	t0, -20(sp)	! block 12
	addi	t0, t0, 1	! block 12
	mv	t6, s1	! block 12
	lw	t1, -16(sp)	! block 12
	mv	t2, s0	! block 12
	lw	s0, -12(sp)	! block 12
	lw	s1, -8(sp)	! block 12
	lw	s2, -4(sp)	! block 12
	lw	tmp, 0(t6)	! block 12
	jalr	zero, tmp, 0	! block 12
judge_intersection_fast.2842:
	sw	s2, -4(sp)	! block 1
	mv	t3, t1	! block 1
	mv	t2, t0	! block 1
	lw	t4, 12(t6)	! block 1
	lw	s2, 8(t6)	! block 1
	lw	t1, 4(t6)	! block 1
	la	tmp, l.6664	
	flw	f0, 0(tmp)	! block 1
	fsw	f0, 0(s2)	! block 1
	li	t0, 0	! block 1
	lw	t1, 0(t1)	! block 1
	mv	t6, t4	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	flw	f1, 0(s2)	! block 1
	la	tmp, l.6644	
	flw	f0, 0(tmp)	! block 1
	fless	t0, f0, f1	! block 1
	li	t1, 0	! block 1
	bne	t0, t1, beq_else.11485	
	li	t0, 0	! block 2
	lw	s2, -4(sp)	! block 2
	ret
beq_else.11485:
	la	tmp, l.6668	
	flw	f0, 0(tmp)	! block 3
	fless	t0, f1, f0	! block 3
	lw	s2, -4(sp)	! block 3
	ret
get_nvector_rect.2844:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
	mv	s1, t0	! block 1
	lw	s0, 8(t6)	! block 1
	lw	t0, 4(t6)	! block 1
	lw	s2, 0(t0)	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, vecbzero.2554	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	subi	s2, s2, 1	! block 1
	slli	t0, s2, 2	! block 1
	add	t0, s1, t0	! block 1
	flw	f0, 0(t0)	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, sgn.2538	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	fneg	f0, f0	! block 1
	slli	t0, s2, 2	! block 1
	add	t0, s0, t0	! block 1
	fsw	f0, 0(t0)	! block 1
	lw	s0, -12(sp)	! block 1
	lw	s1, -8(sp)	! block 1
	lw	s2, -4(sp)	! block 1
	ret
get_nvector_plane.2846:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	mv	s1, t0	! block 1
	lw	s2, 4(t6)	! block 1
	mv	t0, s1	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_a.2594	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	fneg	f0, f0	! block 1
	fsw	f0, 0(s2)	! block 1
	mv	t0, s1	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_b.2596	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	fneg	f0, f0	! block 1
	fsw	f0, 4(s2)	! block 1
	mv	t0, s1	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_c.2598	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	fneg	f0, f0	! block 1
	fsw	f0, 8(s2)	! block 1
	lw	s1, -8(sp)	! block 1
	lw	s2, -4(sp)	! block 1
	ret
get_nvector_second.2848:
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
	mv	s1, t0	! block 1
	lw	s0, 8(t6)	! block 1
	lw	s2, 4(t6)	! block 1
	flw	f9, 0(s2)	! block 1
	mv	t0, s1	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_x.2602	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	fsub	f12, f9, f0	! block 1
	flw	f9, 4(s2)	! block 1
	mv	t0, s1	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_y.2604	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	fsub	f11, f9, f0	! block 1
	flw	f9, 8(s2)	! block 1
	mv	t0, s1	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_z.2606	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	fsub	f13, f9, f0	! block 1
	mv	t0, s1	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_a.2594	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	fmul	f15, f0, f12	! block 1
	mv	t0, s1	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_b.2596	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	fmul	f9, f0, f11	! block 1
	mv	t0, s1	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_c.2598	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	fmul	f10, f0, f13	! block 1
	mv	t0, s1	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_isrot.2592	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	li	t1, 0	! block 1
	bne	t0, t1, beq_else.11486	
	fsw	f15, 0(s0)	! block 2
	fsw	f9, 4(s0)	! block 2
	fsw	f10, 8(s0)	! block 2
	jal	zero, beq_cont.11487	
beq_else.11486:
	mv	t0, s1	! block 3
	subi	sp, sp, 48	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_r3.2622	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 48	! block 3
	fmul	f14, f0, f11	! block 3
	mv	t0, s1	! block 3
	subi	sp, sp, 48	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_r2.2620	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 48	! block 3
	fmul	f0, f0, f13	! block 3
	fadd	f0, f14, f0	! block 3
	fhalf	f0, f0	! block 3
	fadd	f0, f0, f15	! block 3
	fsw	f0, 0(s0)	! block 3
	mv	t0, s1	! block 3
	subi	sp, sp, 48	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_r3.2622	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 48	! block 3
	fmul	f14, f0, f12	! block 3
	mv	t0, s1	! block 3
	subi	sp, sp, 48	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_r1.2618	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 48	! block 3
	fmul	f0, f0, f13	! block 3
	fadd	f0, f14, f0	! block 3
	fhalf	f0, f0	! block 3
	fadd	f0, f0, f9	! block 3
	fsw	f0, 4(s0)	! block 3
	mv	t0, s1	! block 3
	subi	sp, sp, 48	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_r2.2620	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 48	! block 3
	fmul	f9, f0, f12	! block 3
	mv	t0, s1	! block 3
	subi	sp, sp, 48	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_r1.2618	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 48	! block 3
	fmul	f0, f0, f11	! block 3
	fadd	f0, f9, f0	! block 3
	fhalf	f0, f0	! block 3
	fadd	f0, f0, f10	! block 3
	fsw	f0, 8(s0)	! block 3
beq_cont.11487:
	mv	t0, s1	! block 4
	subi	sp, sp, 48	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, o_isinvert.2590	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 48	! block 4
	mv	t1, t0	! block 4
	mv	t0, s0	! block 4
	flw	f9, -28(sp)	! block 4
	flw	f10, -24(sp)	! block 4
	flw	f11, -20(sp)	! block 4
	flw	f12, -16(sp)	! block 4
	flw	f13, -12(sp)	! block 4
	flw	f14, -8(sp)	! block 4
	flw	f15, -4(sp)	! block 4
	lw	s0, -40(sp)	! block 4
	lw	s1, -36(sp)	! block 4
	lw	s2, -32(sp)	! block 4
	jal	zero, vecunit_sgn.2559	! block 4
get_nvector.2850:
	sw	s2, -4(sp)	! block 1
	sw	t1, -8(sp)	! block 1
	mv	s2, t0	! block 1
	lw	t0, 12(t6)	! block 1
	sw	t0, -12(sp)	! block 1
	lw	t0, 8(t6)	! block 1
	sw	t0, -16(sp)	! block 1
	lw	t0, 4(t6)	! block 1
	sw	t0, -20(sp)	! block 1
	mv	t0, s2	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_form.2586	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	li	t1, 1	! block 1
	bne	t0, t1, beq_else.11488	
	lw	t6, -16(sp)	! block 2
	lw	t0, -8(sp)	! block 2
	lw	s2, -4(sp)	! block 2
	lw	tmp, 0(t6)	! block 2
	jalr	zero, tmp, 0	! block 2
beq_else.11488:
	li	t1, 2	! block 3
	bne	t0, t1, beq_else.11489	
	lw	t6, -20(sp)	! block 4
	mv	t0, s2	! block 4
	lw	s2, -4(sp)	! block 4
	lw	tmp, 0(t6)	! block 4
	jalr	zero, tmp, 0	! block 4
beq_else.11489:
	lw	t6, -12(sp)	! block 5
	mv	t0, s2	! block 5
	lw	s2, -4(sp)	! block 5
	lw	tmp, 0(t6)	! block 5
	jalr	zero, tmp, 0	! block 5
utexture.2853:
	fsw	f8, -4(sp)	! block 1
	sw	s2, -8(sp)	! block 1
	sw	s1, -12(sp)	! block 1
	sw	s0, -16(sp)	! block 1
	mv	s1, t1	! block 1
	mv	s0, t0	! block 1
	lw	s2, 12(t6)	! block 1
	lw	t0, 8(t6)	! block 1
	sw	t0, -20(sp)	! block 1
	lw	t0, 4(t6)	! block 1
	sw	t0, -24(sp)	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_texturetype.2584	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	sw	t0, -28(sp)	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_color_red.2612	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	fsw	f0, 0(s2)	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_color_green.2614	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	fsw	f0, 4(s2)	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_color_blue.2616	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	fsw	f0, 8(s2)	! block 1
	li	t0, 1	! block 1
	lw	t1, -28(sp)	! block 1
	bne	t1, t0, beq_else.11490	
	flw	f8, 0(s1)	! block 2
	mv	t0, s0	! block 2
	subi	sp, sp, 32	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, o_param_x.2602	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 32	! block 2
	fsub	f2, f8, f0	! block 2
	la	tmp, l.6746	
	flw	f0, 0(tmp)	! block 2
	fmul	f0, f0, f2	! block 2
	floor	f0, f0	! block 2
	la	tmp, l.6747	
	flw	f1, 0(tmp)	! block 2
	fmul	f0, f0, f1	! block 2
	fsub	f0, f2, f0	! block 2
	la	tmp, l.6737	
	flw	f1, 0(tmp)	! block 2
	fless	t0, f0, f1	! block 2
	sw	t0, -32(sp)	! block 2
	flw	f8, 8(s1)	! block 2
	mv	t0, s0	! block 2
	subi	sp, sp, 40	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, o_param_z.2606	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 40	! block 2
	fsub	f2, f8, f0	! block 2
	la	tmp, l.6746	
	flw	f0, 0(tmp)	! block 2
	fmul	f0, f0, f2	! block 2
	floor	f0, f0	! block 2
	la	tmp, l.6747	
	flw	f1, 0(tmp)	! block 2
	fmul	f0, f0, f1	! block 2
	fsub	f0, f2, f0	! block 2
	la	tmp, l.6737	
	flw	f1, 0(tmp)	! block 2
	fless	t2, f0, f1	! block 2
	li	t1, 0	! block 2
	lw	t0, -32(sp)	! block 2
	bne	t0, t1, beq_else.11491	
	bne	t2, t1, beq_else.11493	
	la	tmp, l.6731	
	flw	f0, 0(tmp)	! block 6
	jal	zero, beq_cont.11494	
beq_else.11493:
	la	tmp, l.6269	
	flw	f0, 0(tmp)	! block 7
beq_cont.11494:
	jal	zero, beq_cont.11492	
beq_else.11491:
	bne	t2, t1, beq_else.11495	
	la	tmp, l.6269	
	flw	f0, 0(tmp)	! block 9
	jal	zero, beq_cont.11496	
beq_else.11495:
	la	tmp, l.6731	
	flw	f0, 0(tmp)	! block 10
beq_cont.11496:
beq_cont.11492:
	fsw	f0, 4(s2)	! block 12
	flw	f8, -4(sp)	! block 12
	lw	s0, -16(sp)	! block 12
	lw	s1, -12(sp)	! block 12
	lw	s2, -8(sp)	! block 12
	ret
beq_else.11490:
	li	t0, 2	! block 3
	lw	t1, -28(sp)	! block 3
	bne	t1, t0, beq_else.11497	
	flw	f0, 4(s1)	! block 13
	la	tmp, l.6742	
	flw	f1, 0(tmp)	! block 13
	fmul	f0, f0, f1	! block 13
	lw	t6, -20(sp)	! block 13
	subi	sp, sp, 40	! block 13
	sw	ra, 0(sp)	! block 13
	lw	tmp, 0(t6)	! block 13
	jalr	ra, tmp, 0	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 40	! block 13
	fsqr	f2, f0	! block 13
	la	tmp, l.6731	
	flw	f0, 0(tmp)	! block 13
	fmul	f0, f0, f2	! block 13
	fsw	f0, 0(s2)	! block 13
	la	tmp, l.6731	
	flw	f0, 0(tmp)	! block 13
	la	tmp, l.6252	
	flw	f1, 0(tmp)	! block 13
	fsub	f1, f1, f2	! block 13
	fmul	f0, f0, f1	! block 13
	fsw	f0, 4(s2)	! block 13
	flw	f8, -4(sp)	! block 13
	lw	s0, -16(sp)	! block 13
	lw	s1, -12(sp)	! block 13
	lw	s2, -8(sp)	! block 13
	ret
beq_else.11497:
	li	t1, 3	! block 14
	lw	t0, -28(sp)	! block 14
	bne	t0, t1, beq_else.11498	
	flw	f8, 0(s1)	! block 15
	mv	t0, s0	! block 15
	subi	sp, sp, 40	! block 15
	sw	ra, 0(sp)	! block 15
	jal	ra, o_param_x.2602	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 40	! block 15
	fsub	f8, f8, f0	! block 15
	flw	f0, 8(s1)	! block 15
	fsw	f0, -36(sp)	! block 15
	mv	t0, s0	! block 15
	subi	sp, sp, 40	! block 15
	sw	ra, 0(sp)	! block 15
	jal	ra, o_param_z.2606	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 40	! block 15
	flw	f1, -36(sp)	! block 15
	fsub	f1, f1, f0	! block 15
	fsqr	f0, f8	! block 15
	fsqr	f1, f1	! block 15
	fadd	f0, f0, f1	! block 15
	fsqrt	f1, f0	! block 15
	la	tmp, l.6737	
	flw	f0, 0(tmp)	! block 15
	finv	f0, f0	! block 15
	fmul	f1, f1, f0	! block 15
	floor	f0, f1	! block 15
	fsub	f0, f1, f0	! block 15
	la	tmp, l.6724	
	flw	f1, 0(tmp)	! block 15
	fmul	f0, f0, f1	! block 15
	lw	t6, -24(sp)	! block 15
	subi	sp, sp, 40	! block 15
	sw	ra, 0(sp)	! block 15
	lw	tmp, 0(t6)	! block 15
	jalr	ra, tmp, 0	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 40	! block 15
	fsqr	f1, f0	! block 15
	la	tmp, l.6731	
	flw	f0, 0(tmp)	! block 15
	fmul	f0, f0, f1	! block 15
	fsw	f0, 4(s2)	! block 15
	la	tmp, l.6252	
	flw	f0, 0(tmp)	! block 15
	fsub	f0, f0, f1	! block 15
	la	tmp, l.6731	
	flw	f1, 0(tmp)	! block 15
	fmul	f0, f0, f1	! block 15
	fsw	f0, 8(s2)	! block 15
	flw	f8, -4(sp)	! block 15
	lw	s0, -16(sp)	! block 15
	lw	s1, -12(sp)	! block 15
	lw	s2, -8(sp)	! block 15
	ret
beq_else.11498:
	li	t0, 4	! block 16
	lw	t1, -28(sp)	! block 16
	bne	t1, t0, beq_else.11499	
	flw	f8, 0(s1)	! block 17
	mv	t0, s0	! block 17
	subi	sp, sp, 40	! block 17
	sw	ra, 0(sp)	! block 17
	jal	ra, o_param_x.2602	! block 17
	lw	ra, 0(sp)	! block 17
	addi	sp, sp, 40	! block 17
	fsub	f8, f8, f0	! block 17
	mv	t0, s0	! block 17
	subi	sp, sp, 40	! block 17
	sw	ra, 0(sp)	! block 17
	jal	ra, o_param_a.2594	! block 17
	lw	ra, 0(sp)	! block 17
	addi	sp, sp, 40	! block 17
	fsqrt	f0, f0	! block 17
	fmul	f8, f8, f0	! block 17
	flw	f0, 8(s1)	! block 17
	fsw	f0, -40(sp)	! block 17
	mv	t0, s0	! block 17
	subi	sp, sp, 48	! block 17
	sw	ra, 0(sp)	! block 17
	jal	ra, o_param_z.2606	! block 17
	lw	ra, 0(sp)	! block 17
	addi	sp, sp, 48	! block 17
	flw	f1, -40(sp)	! block 17
	fsub	f0, f1, f0	! block 17
	fsw	f0, -44(sp)	! block 17
	mv	t0, s0	! block 17
	subi	sp, sp, 48	! block 17
	sw	ra, 0(sp)	! block 17
	jal	ra, o_param_c.2598	! block 17
	lw	ra, 0(sp)	! block 17
	addi	sp, sp, 48	! block 17
	fsqrt	f0, f0	! block 17
	flw	f1, -44(sp)	! block 17
	fmul	f2, f1, f0	! block 17
	fsqr	f0, f8	! block 17
	fsqr	f1, f2	! block 17
	fadd	f0, f0, f1	! block 17
	fsw	f0, -48(sp)	! block 17
	fabs	f0, f8	! block 17
	la	tmp, l.6720	
	flw	f1, 0(tmp)	! block 17
	fless	t0, f0, f1	! block 17
	li	t1, 0	! block 17
	bne	t0, t1, beq_else.11500	
	finv	f0, f8	! block 19
	fmul	f0, f2, f0	! block 19
	fabs	f0, f0	! block 19
	subi	sp, sp, 56	! block 19
	sw	ra, 0(sp)	! block 19
	jal	ra, atan.2504	! block 19
	lw	ra, 0(sp)	! block 19
	addi	sp, sp, 56	! block 19
	la	tmp, l.6723	
	flw	f1, 0(tmp)	! block 19
	fmul	f0, f0, f1	! block 19
	la	tmp, l.6724	
	flw	f1, 0(tmp)	! block 19
	finv	f1, f1	! block 19
	fmul	f1, f0, f1	! block 19
	jal	zero, beq_cont.11501	
beq_else.11500:
	la	tmp, l.6721	
	flw	f1, 0(tmp)	! block 20
beq_cont.11501:
	floor	f0, f1	! block 21
	fsub	f8, f1, f0	! block 21
	flw	f0, 4(s1)	! block 21
	fsw	f0, -52(sp)	! block 21
	mv	t0, s0	! block 21
	subi	sp, sp, 56	! block 21
	sw	ra, 0(sp)	! block 21
	jal	ra, o_param_y.2604	! block 21
	lw	ra, 0(sp)	! block 21
	addi	sp, sp, 56	! block 21
	flw	f1, -52(sp)	! block 21
	fsub	f0, f1, f0	! block 21
	fsw	f0, -56(sp)	! block 21
	mv	t0, s0	! block 21
	subi	sp, sp, 64	! block 21
	sw	ra, 0(sp)	! block 21
	jal	ra, o_param_b.2596	! block 21
	lw	ra, 0(sp)	! block 21
	addi	sp, sp, 64	! block 21
	fsqrt	f0, f0	! block 21
	flw	f1, -56(sp)	! block 21
	fmul	f2, f1, f0	! block 21
	flw	f0, -48(sp)	! block 21
	fabs	f0, f0	! block 21
	la	tmp, l.6720	
	flw	f1, 0(tmp)	! block 21
	fless	t0, f0, f1	! block 21
	li	t1, 0	! block 21
	bne	t0, t1, beq_else.11502	
	flw	f0, -48(sp)	! block 22
	finv	f0, f0	! block 22
	fmul	f0, f2, f0	! block 22
	fabs	f0, f0	! block 22
	subi	sp, sp, 64	! block 22
	sw	ra, 0(sp)	! block 22
	jal	ra, atan.2504	! block 22
	lw	ra, 0(sp)	! block 22
	addi	sp, sp, 64	! block 22
	la	tmp, l.6723	
	flw	f1, 0(tmp)	! block 22
	fmul	f0, f0, f1	! block 22
	la	tmp, l.6724	
	flw	f1, 0(tmp)	! block 22
	finv	f1, f1	! block 22
	fmul	f1, f0, f1	! block 22
	jal	zero, beq_cont.11503	
beq_else.11502:
	la	tmp, l.6721	
	flw	f1, 0(tmp)	! block 23
beq_cont.11503:
	floor	f0, f1	! block 24
	fsub	f2, f1, f0	! block 24
	la	tmp, l.6729	
	flw	f0, 0(tmp)	! block 24
	la	tmp, l.6730	
	flw	f1, 0(tmp)	! block 24
	fsub	f1, f1, f8	! block 24
	fsqr	f1, f1	! block 24
	fsub	f0, f0, f1	! block 24
	la	tmp, l.6730	
	flw	f1, 0(tmp)	! block 24
	fsub	f1, f1, f2	! block 24
	fsqr	f1, f1	! block 24
	fsub	f0, f0, f1	! block 24
	fisneg	t0, f0	! block 24
	li	t1, 0	! block 24
	bne	t0, t1, beq_else.11504	
	jal	zero, beq_cont.11505	
beq_else.11504:
	la	tmp, l.6269	
	flw	f0, 0(tmp)	! block 26
beq_cont.11505:
	la	tmp, l.6731	
	flw	f1, 0(tmp)	! block 27
	fmul	f0, f1, f0	! block 27
	la	tmp, l.6732	
	flw	f1, 0(tmp)	! block 27
	finv	f1, f1	! block 27
	fmul	f0, f0, f1	! block 27
	fsw	f0, 8(s2)	! block 27
	flw	f8, -4(sp)	! block 27
	lw	s0, -16(sp)	! block 27
	lw	s1, -12(sp)	! block 27
	lw	s2, -8(sp)	! block 27
	ret
beq_else.11499:
	flw	f8, -4(sp)	! block 18
	lw	s0, -16(sp)	! block 18
	lw	s1, -12(sp)	! block 18
	lw	s2, -8(sp)	! block 18
	ret
add_light.2856:
	fsw	f15, -4(sp)	! block 1
	sw	s2, -8(sp)	! block 1
	fsw	f2, -12(sp)	! block 1
	fmv	f15, f1	! block 1
	lw	t1, 8(t6)	! block 1
	lw	s2, 4(t6)	! block 1
	fispos	t0, f0	! block 1
	li	t2, 0	! block 1
	bne	t0, t2, beq_else.11506	
	jal	zero, beq_cont.11507	
beq_else.11506:
	mv	t0, s2	! block 3
	subi	sp, sp, 16	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, vecaccum.2570	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 16	! block 3
beq_cont.11507:
	fispos	t0, f15	! block 4
	li	t1, 0	! block 4
	bne	t0, t1, beq_else.11508	
	flw	f15, -4(sp)	! block 5
	lw	s2, -8(sp)	! block 5
	ret
beq_else.11508:
	fsqr	f0, f15	! block 6
	fsqr	f0, f0	! block 6
	flw	f1, -12(sp)	! block 6
	fmul	f1, f0, f1	! block 6
	flw	f0, 0(s2)	! block 6
	fadd	f0, f0, f1	! block 6
	fsw	f0, 0(s2)	! block 6
	flw	f0, 4(s2)	! block 6
	fadd	f0, f0, f1	! block 6
	fsw	f0, 4(s2)	! block 6
	flw	f0, 8(s2)	! block 6
	fadd	f0, f0, f1	! block 6
	fsw	f0, 8(s2)	! block 6
	flw	f15, -4(sp)	! block 6
	lw	s2, -8(sp)	! block 6
	ret
trace_reflections.2860:
	fsw	f15, -4(sp)	! block 1
	fsw	f14, -8(sp)	! block 1
	fsw	f13, -12(sp)	! block 1
	sw	s2, -16(sp)	! block 1
	sw	s1, -20(sp)	! block 1
	sw	s0, -24(sp)	! block 1
	fmv	f13, f1	! block 1
	fmv	f14, f0	! block 1
	sw	t1, -28(sp)	! block 1
	sw	t0, -32(sp)	! block 1
	mv	s0, t6	! block 1
	lw	t0, 32(s0)	! block 1
	sw	t0, -36(sp)	! block 1
	lw	t2, 28(s0)	! block 1
	lw	t0, 24(s0)	! block 1
	sw	t0, -40(sp)	! block 1
	lw	t0, 20(s0)	! block 1
	sw	t0, -44(sp)	! block 1
	lw	t0, 16(s0)	! block 1
	sw	t0, -48(sp)	! block 1
	lw	t0, 12(s0)	! block 1
	sw	t0, -52(sp)	! block 1
	lw	t0, 8(s0)	! block 1
	sw	t0, -56(sp)	! block 1
	lw	t0, 4(s0)	! block 1
	sw	t0, -60(sp)	! block 1
	li	t0, 0	! block 1
	lw	t1, -32(sp)	! block 1
	blt	t1, t0, bge_else.11509	
	lw	t0, -32(sp)	! block 2
	slli	t0, t0, 2	! block 2
	add	t0, t2, t0	! block 2
	lw	s2, 0(t0)	! block 2
	flw	f0, 8(s2)	! block 2
	lw	t1, 4(s2)	! block 2
	lw	t0, 0(s2)	! block 2
	subi	sp, sp, 64	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, r_dvec.2651	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 64	! block 2
	mv	s1, t0	! block 2
	lw	t1, 4(s1)	! block 2
	lw	t0, 0(s1)	! block 2
	lw	t6, -48(sp)	! block 2
	subi	sp, sp, 64	! block 2
	sw	ra, 0(sp)	! block 2
	lw	tmp, 0(t6)	! block 2
	jalr	ra, tmp, 0	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 64	! block 2
	li	t1, 0	! block 2
	bne	t0, t1, beq_else.11510	
	jal	zero, beq_cont.11511	
beq_else.11510:
	lw	t0, -56(sp)	! block 5
	lw	t0, 0(t0)	! block 5
	slli	t1, t0, 2	! block 5
	lw	t0, -52(sp)	! block 5
	lw	t0, 0(t0)	! block 5
	add	t0, t1, t0	! block 5
	sw	t0, -64(sp)	! block 5
	flw	f0, 8(s2)	! block 5
	lw	t1, 4(s2)	! block 5
	lw	t0, 0(s2)	! block 5
	subi	sp, sp, 72	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, r_surface_id.2649	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 72	! block 5
	lw	t1, -64(sp)	! block 5
	bne	t1, t0, beq_else.11512	
	li	t0, 0	! block 6
	lw	t1, -40(sp)	! block 6
	lw	t1, 0(t1)	! block 6
	lw	t6, -36(sp)	! block 6
	subi	sp, sp, 72	! block 6
	sw	ra, 0(sp)	! block 6
	lw	tmp, 0(t6)	! block 6
	jalr	ra, tmp, 0	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 72	! block 6
	li	t1, 0	! block 6
	bne	t0, t1, beq_else.11514	
	lw	t1, 4(s1)	! block 8
	lw	t0, 0(s1)	! block 8
	subi	sp, sp, 72	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, d_vec.2645	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 72	! block 8
	mv	t1, t0	! block 8
	lw	t0, -44(sp)	! block 8
	subi	sp, sp, 72	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, veciprod.2562	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 72	! block 8
	fsw	f0, -68(sp)	! block 8
	flw	f0, 8(s2)	! block 8
	lw	t1, 4(s2)	! block 8
	lw	t0, 0(s2)	! block 8
	subi	sp, sp, 72	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, r_bright.2653	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 72	! block 8
	fmv	f15, f0	! block 8
	fmul	f0, f14, f15	! block 8
	flw	f1, -68(sp)	! block 8
	fmul	f0, f0, f1	! block 8
	fsw	f0, -72(sp)	! block 8
	lw	t1, 4(s1)	! block 8
	lw	t0, 0(s1)	! block 8
	subi	sp, sp, 80	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, d_vec.2645	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 80	! block 8
	mv	t1, t0	! block 8
	lw	t0, -28(sp)	! block 8
	subi	sp, sp, 80	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, veciprod.2562	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 80	! block 8
	fmul	f1, f0, f15	! block 8
	lw	t6, -60(sp)	! block 8
	flw	f0, -72(sp)	! block 8
	fmv	f2, f13	! block 8
	subi	sp, sp, 80	! block 8
	sw	ra, 0(sp)	! block 8
	lw	tmp, 0(t6)	! block 8
	jalr	ra, tmp, 0	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 80	! block 8
	jal	zero, beq_cont.11515	
beq_else.11514:
beq_cont.11515:
	jal	zero, beq_cont.11513	
beq_else.11512:
beq_cont.11513:
beq_cont.11511:
	lw	t0, -32(sp)	! block 12
	subi	t0, t0, 1	! block 12
	mv	t6, s0	! block 12
	lw	t1, -28(sp)	! block 12
	fmv	f0, f14	! block 12
	fmv	f1, f13	! block 12
	flw	f13, -12(sp)	! block 12
	flw	f14, -8(sp)	! block 12
	flw	f15, -4(sp)	! block 12
	lw	s0, -24(sp)	! block 12
	lw	s1, -20(sp)	! block 12
	lw	s2, -16(sp)	! block 12
	lw	tmp, 0(t6)	! block 12
	jalr	zero, tmp, 0	! block 12
bge_else.11509:
	flw	f13, -12(sp)	! block 3
	flw	f14, -8(sp)	! block 3
	flw	f15, -4(sp)	! block 3
	lw	s0, -24(sp)	! block 3
	lw	s1, -20(sp)	! block 3
	lw	s2, -16(sp)	! block 3
	ret
trace_ray.2865:
	fsw	f15, -4(sp)	! block 1
	sw	s2, -8(sp)	! block 1
	sw	s1, -12(sp)	! block 1
	sw	s0, -16(sp)	! block 1
	fsw	f1, -20(sp)	! block 1
	fmv	f15, f0	! block 1
	sw	t2, -24(sp)	! block 1
	mv	s0, t1	! block 1
	mv	s2, t0	! block 1
	mv	s1, t6	! block 1
	lw	t0, 80(s1)	! block 1
	sw	t0, -28(sp)	! block 1
	lw	t0, 76(s1)	! block 1
	sw	t0, -32(sp)	! block 1
	lw	t0, 72(s1)	! block 1
	sw	t0, -36(sp)	! block 1
	lw	t0, 68(s1)	! block 1
	sw	t0, -40(sp)	! block 1
	lw	t0, 64(s1)	! block 1
	sw	t0, -44(sp)	! block 1
	lw	t0, 60(s1)	! block 1
	sw	t0, -48(sp)	! block 1
	lw	t0, 56(s1)	! block 1
	sw	t0, -52(sp)	! block 1
	lw	t0, 52(s1)	! block 1
	sw	t0, -56(sp)	! block 1
	lw	t0, 48(s1)	! block 1
	sw	t0, -60(sp)	! block 1
	lw	t0, 44(s1)	! block 1
	sw	t0, -64(sp)	! block 1
	lw	t0, 40(s1)	! block 1
	sw	t0, -68(sp)	! block 1
	lw	t0, 36(s1)	! block 1
	sw	t0, -72(sp)	! block 1
	lw	t0, 32(s1)	! block 1
	sw	t0, -76(sp)	! block 1
	lw	t0, 28(s1)	! block 1
	sw	t0, -80(sp)	! block 1
	lw	t0, 24(s1)	! block 1
	sw	t0, -84(sp)	! block 1
	lw	t0, 20(s1)	! block 1
	sw	t0, -88(sp)	! block 1
	lw	t0, 16(s1)	! block 1
	sw	t0, -92(sp)	! block 1
	lw	t0, 12(s1)	! block 1
	sw	t0, -96(sp)	! block 1
	lw	t0, 8(s1)	! block 1
	sw	t0, -100(sp)	! block 1
	lw	t0, 4(s1)	! block 1
	sw	t0, -104(sp)	! block 1
	li	t0, 4	! block 1
	blt	t0, s2, bge_else.11516	
	lw	t0, -24(sp)	! block 2
	subi	sp, sp, 112	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, p_surface_ids.2630	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 112	! block 2
	sw	t0, -108(sp)	! block 2
	lw	t6, -80(sp)	! block 2
	mv	t0, s0	! block 2
	subi	sp, sp, 112	! block 2
	sw	ra, 0(sp)	! block 2
	lw	tmp, 0(t6)	! block 2
	jalr	ra, tmp, 0	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 112	! block 2
	li	t1, 0	! block 2
	bne	t0, t1, beq_else.11517	
	li	t1, -1	! block 4
	slli	t2, s2, 2	! block 4
	lw	t0, -108(sp)	! block 4
	add	t0, t0, t2	! block 4
	sw	t1, 0(t0)	! block 4
	li	t0, 0	! block 4
	bne	s2, t0, beq_else.11518	
	flw	f15, -4(sp)	! block 6
	lw	s0, -16(sp)	! block 6
	lw	s1, -12(sp)	! block 6
	lw	s2, -8(sp)	! block 6
	ret
beq_else.11518:
	mv	t0, s0	! block 7
	lw	t1, -76(sp)	! block 7
	subi	sp, sp, 112	! block 7
	sw	ra, 0(sp)	! block 7
	jal	ra, veciprod.2562	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 112	! block 7
	fneg	f1, f0	! block 7
	fispos	t0, f1	! block 7
	li	t1, 0	! block 7
	bne	t0, t1, beq_else.11519	
	flw	f15, -4(sp)	! block 8
	lw	s0, -16(sp)	! block 8
	lw	s1, -12(sp)	! block 8
	lw	s2, -8(sp)	! block 8
	ret
beq_else.11519:
	fsqr	f0, f1	! block 9
	fmul	f0, f0, f1	! block 9
	fmul	f0, f0, f15	! block 9
	lw	t0, -100(sp)	! block 9
	flw	f1, 0(t0)	! block 9
	fmul	f1, f0, f1	! block 9
	lw	t0, -56(sp)	! block 9
	flw	f0, 0(t0)	! block 9
	fadd	f0, f0, f1	! block 9
	lw	t0, -56(sp)	! block 9
	fsw	f0, 0(t0)	! block 9
	lw	t0, -56(sp)	! block 9
	flw	f0, 4(t0)	! block 9
	fadd	f0, f0, f1	! block 9
	lw	t0, -56(sp)	! block 9
	fsw	f0, 4(t0)	! block 9
	lw	t0, -56(sp)	! block 9
	flw	f0, 8(t0)	! block 9
	fadd	f0, f0, f1	! block 9
	lw	t0, -56(sp)	! block 9
	fsw	f0, 8(t0)	! block 9
	flw	f15, -4(sp)	! block 9
	lw	s0, -16(sp)	! block 9
	lw	s1, -12(sp)	! block 9
	lw	s2, -8(sp)	! block 9
	ret
beq_else.11517:
	lw	t0, -92(sp)	! block 5
	lw	t0, 0(t0)	! block 5
	sw	t0, -112(sp)	! block 5
	lw	t0, -112(sp)	! block 5
	slli	t1, t0, 2	! block 5
	lw	t0, -64(sp)	! block 5
	add	t0, t0, t1	! block 5
	lw	t0, 0(t0)	! block 5
	sw	t0, -116(sp)	! block 5
	lw	t0, -116(sp)	! block 5
	subi	sp, sp, 120	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, o_reflectiontype.2588	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 120	! block 5
	sw	t0, -120(sp)	! block 5
	lw	t0, -116(sp)	! block 5
	subi	sp, sp, 128	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, o_diffuse.2608	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 128	! block 5
	fmul	f0, f0, f15	! block 5
	fsw	f0, -124(sp)	! block 5
	lw	t6, -96(sp)	! block 5
	lw	t0, -116(sp)	! block 5
	mv	t1, s0	! block 5
	subi	sp, sp, 128	! block 5
	sw	ra, 0(sp)	! block 5
	lw	tmp, 0(t6)	! block 5
	jalr	ra, tmp, 0	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 128	! block 5
	lw	t0, -44(sp)	! block 5
	lw	t1, -88(sp)	! block 5
	subi	sp, sp, 128	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, veccpy.2556	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 128	! block 5
	lw	t6, -28(sp)	! block 5
	lw	t0, -116(sp)	! block 5
	lw	t1, -88(sp)	! block 5
	subi	sp, sp, 128	! block 5
	sw	ra, 0(sp)	! block 5
	lw	tmp, 0(t6)	! block 5
	jalr	ra, tmp, 0	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 128	! block 5
	lw	t0, -112(sp)	! block 5
	slli	t1, t0, 2	! block 5
	lw	t0, -84(sp)	! block 5
	lw	t0, 0(t0)	! block 5
	add	t1, t1, t0	! block 5
	slli	t2, s2, 2	! block 5
	lw	t0, -108(sp)	! block 5
	add	t0, t0, t2	! block 5
	sw	t1, 0(t0)	! block 5
	lw	t0, -24(sp)	! block 5
	subi	sp, sp, 128	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, p_intersection_points.2628	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 128	! block 5
	slli	t1, s2, 2	! block 5
	add	t0, t0, t1	! block 5
	lw	t0, 0(t0)	! block 5
	lw	t1, -88(sp)	! block 5
	subi	sp, sp, 128	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, veccpy.2556	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 128	! block 5
	lw	t0, -24(sp)	! block 5
	subi	sp, sp, 128	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, p_calc_diffuse.2632	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 128	! block 5
	sw	t0, -128(sp)	! block 5
	lw	t0, -116(sp)	! block 5
	subi	sp, sp, 136	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, o_diffuse.2608	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 136	! block 5
	la	tmp, l.6730	
	flw	f1, 0(tmp)	! block 5
	fless	t0, f0, f1	! block 5
	li	t1, 0	! block 5
	bne	t0, t1, beq_else.11520	
	li	t1, 1	! block 10
	slli	t2, s2, 2	! block 10
	lw	t0, -128(sp)	! block 10
	add	t0, t0, t2	! block 10
	sw	t1, 0(t0)	! block 10
	lw	t0, -24(sp)	! block 10
	subi	sp, sp, 136	! block 10
	sw	ra, 0(sp)	! block 10
	jal	ra, p_energy.2634	! block 10
	lw	ra, 0(sp)	! block 10
	addi	sp, sp, 136	! block 10
	sw	t0, -132(sp)	! block 10
	slli	t1, s2, 2	! block 10
	lw	t0, -132(sp)	! block 10
	add	t0, t0, t1	! block 10
	lw	t0, 0(t0)	! block 10
	lw	t1, -40(sp)	! block 10
	subi	sp, sp, 136	! block 10
	sw	ra, 0(sp)	! block 10
	jal	ra, veccpy.2556	! block 10
	lw	ra, 0(sp)	! block 10
	addi	sp, sp, 136	! block 10
	slli	t1, s2, 2	! block 10
	lw	t0, -132(sp)	! block 10
	add	t0, t0, t1	! block 10
	lw	t0, 0(t0)	! block 10
	la	tmp, l.6769	
	flw	f1, 0(tmp)	! block 10
	flw	f0, -124(sp)	! block 10
	fmul	f0, f1, f0	! block 10
	subi	sp, sp, 136	! block 10
	sw	ra, 0(sp)	! block 10
	jal	ra, vecscale.2577	! block 10
	lw	ra, 0(sp)	! block 10
	addi	sp, sp, 136	! block 10
	lw	t0, -24(sp)	! block 10
	subi	sp, sp, 136	! block 10
	sw	ra, 0(sp)	! block 10
	jal	ra, p_nvectors.2643	! block 10
	lw	ra, 0(sp)	! block 10
	addi	sp, sp, 136	! block 10
	slli	t1, s2, 2	! block 10
	add	t0, t0, t1	! block 10
	lw	t0, 0(t0)	! block 10
	lw	t1, -68(sp)	! block 10
	subi	sp, sp, 136	! block 10
	sw	ra, 0(sp)	! block 10
	jal	ra, veccpy.2556	! block 10
	lw	ra, 0(sp)	! block 10
	addi	sp, sp, 136	! block 10
	jal	zero, beq_cont.11521	
beq_else.11520:
	slli	t2, s2, 2	! block 11
	lw	t0, -128(sp)	! block 11
	add	t0, t0, t2	! block 11
	sw	t1, 0(t0)	! block 11
beq_cont.11521:
	la	tmp, l.6771	
	flw	f0, 0(tmp)	! block 12
	fsw	f0, -136(sp)	! block 12
	mv	t0, s0	! block 12
	lw	t1, -68(sp)	! block 12
	subi	sp, sp, 144	! block 12
	sw	ra, 0(sp)	! block 12
	jal	ra, veciprod.2562	! block 12
	lw	ra, 0(sp)	! block 12
	addi	sp, sp, 144	! block 12
	flw	f1, -136(sp)	! block 12
	fmul	f0, f1, f0	! block 12
	mv	t0, s0	! block 12
	lw	t1, -68(sp)	! block 12
	subi	sp, sp, 144	! block 12
	sw	ra, 0(sp)	! block 12
	jal	ra, vecaccum.2570	! block 12
	lw	ra, 0(sp)	! block 12
	addi	sp, sp, 144	! block 12
	lw	t0, -116(sp)	! block 12
	subi	sp, sp, 144	! block 12
	sw	ra, 0(sp)	! block 12
	jal	ra, o_hilight.2610	! block 12
	lw	ra, 0(sp)	! block 12
	addi	sp, sp, 144	! block 12
	fmul	f0, f0, f15	! block 12
	fsw	f0, -140(sp)	! block 12
	li	t0, 0	! block 12
	lw	t1, -60(sp)	! block 12
	lw	t1, 0(t1)	! block 12
	lw	t6, -48(sp)	! block 12
	subi	sp, sp, 144	! block 12
	sw	ra, 0(sp)	! block 12
	lw	tmp, 0(t6)	! block 12
	jalr	ra, tmp, 0	! block 12
	lw	ra, 0(sp)	! block 12
	addi	sp, sp, 144	! block 12
	li	t1, 0	! block 12
	bne	t0, t1, beq_else.11522	
	lw	t0, -68(sp)	! block 13
	lw	t1, -76(sp)	! block 13
	subi	sp, sp, 144	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, veciprod.2562	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 144	! block 13
	fneg	f1, f0	! block 13
	flw	f0, -124(sp)	! block 13
	fmul	f0, f1, f0	! block 13
	fsw	f0, -144(sp)	! block 13
	mv	t0, s0	! block 13
	lw	t1, -76(sp)	! block 13
	subi	sp, sp, 152	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, veciprod.2562	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 152	! block 13
	fneg	f1, f0	! block 13
	lw	t6, -104(sp)	! block 13
	flw	f0, -144(sp)	! block 13
	flw	f2, -140(sp)	! block 13
	subi	sp, sp, 152	! block 13
	sw	ra, 0(sp)	! block 13
	lw	tmp, 0(t6)	! block 13
	jalr	ra, tmp, 0	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 152	! block 13
	jal	zero, beq_cont.11523	
beq_else.11522:
beq_cont.11523:
	lw	t6, -52(sp)	! block 15
	lw	t0, -88(sp)	! block 15
	subi	sp, sp, 152	! block 15
	sw	ra, 0(sp)	! block 15
	lw	tmp, 0(t6)	! block 15
	jalr	ra, tmp, 0	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 152	! block 15
	lw	t0, -72(sp)	! block 15
	lw	t0, 0(t0)	! block 15
	subi	t0, t0, 1	! block 15
	lw	t6, -32(sp)	! block 15
	mv	t1, s0	! block 15
	flw	f0, -124(sp)	! block 15
	flw	f1, -140(sp)	! block 15
	subi	sp, sp, 152	! block 15
	sw	ra, 0(sp)	! block 15
	lw	tmp, 0(t6)	! block 15
	jalr	ra, tmp, 0	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 152	! block 15
	la	tmp, l.6774	
	flw	f0, 0(tmp)	! block 15
	fless	t0, f0, f15	! block 15
	li	t1, 0	! block 15
	bne	t0, t1, beq_else.11524	
	flw	f15, -4(sp)	! block 16
	lw	s0, -16(sp)	! block 16
	lw	s1, -12(sp)	! block 16
	lw	s2, -8(sp)	! block 16
	ret
beq_else.11524:
	li	t0, 4	! block 17
	blt	s2, t0, bge_else.11525	
	jal	zero, bge_cont.11526	
bge_else.11525:
	addi	t0, s2, 1	! block 19
	li	t1, -1	! block 19
	slli	t2, t0, 2	! block 19
	lw	t0, -108(sp)	! block 19
	add	t0, t0, t2	! block 19
	sw	t1, 0(t0)	! block 19
bge_cont.11526:
	li	t1, 2	! block 20
	lw	t0, -120(sp)	! block 20
	bne	t0, t1, beq_else.11527	
	la	tmp, l.6252	
	flw	f0, 0(tmp)	! block 21
	fsw	f0, -148(sp)	! block 21
	lw	t0, -116(sp)	! block 21
	subi	sp, sp, 152	! block 21
	sw	ra, 0(sp)	! block 21
	jal	ra, o_diffuse.2608	! block 21
	lw	ra, 0(sp)	! block 21
	addi	sp, sp, 152	! block 21
	flw	f1, -148(sp)	! block 21
	fsub	f0, f1, f0	! block 21
	fmul	f0, f0, f15	! block 21
	addi	t0, s2, 1	! block 21
	lw	t1, -36(sp)	! block 21
	flw	f2, 0(t1)	! block 21
	flw	f1, -20(sp)	! block 21
	fadd	f1, f2, f1	! block 21
	mv	t6, s1	! block 21
	mv	t1, s0	! block 21
	lw	t2, -24(sp)	! block 21
	flw	f15, -4(sp)	! block 21
	lw	s0, -16(sp)	! block 21
	lw	s1, -12(sp)	! block 21
	lw	s2, -8(sp)	! block 21
	lw	tmp, 0(t6)	! block 21
	jalr	zero, tmp, 0	! block 21
beq_else.11527:
	flw	f15, -4(sp)	! block 22
	lw	s0, -16(sp)	! block 22
	lw	s1, -12(sp)	! block 22
	lw	s2, -8(sp)	! block 22
	ret
bge_else.11516:
	flw	f15, -4(sp)	! block 3
	lw	s0, -16(sp)	! block 3
	lw	s1, -12(sp)	! block 3
	lw	s2, -8(sp)	! block 3
	ret
trace_diffuse_ray.2871:
	sw	s2, -4(sp)	! block 1
	fsw	f0, -8(sp)	! block 1
	sw	t1, -12(sp)	! block 1
	sw	t0, -16(sp)	! block 1
	lw	t0, 48(t6)	! block 1
	sw	t0, -20(sp)	! block 1
	lw	t0, 44(t6)	! block 1
	sw	t0, -24(sp)	! block 1
	lw	t0, 40(t6)	! block 1
	sw	t0, -28(sp)	! block 1
	lw	t0, 36(t6)	! block 1
	sw	t0, -32(sp)	! block 1
	lw	s2, 32(t6)	! block 1
	lw	t0, 28(t6)	! block 1
	sw	t0, -36(sp)	! block 1
	lw	t0, 24(t6)	! block 1
	sw	t0, -40(sp)	! block 1
	lw	t0, 20(t6)	! block 1
	lw	t1, 16(t6)	! block 1
	sw	t1, -44(sp)	! block 1
	lw	t1, 12(t6)	! block 1
	sw	t1, -48(sp)	! block 1
	lw	t1, 8(t6)	! block 1
	sw	t1, -52(sp)	! block 1
	lw	t1, 4(t6)	! block 1
	sw	t1, -56(sp)	! block 1
	mv	t6, t0	! block 1
	lw	t0, -16(sp)	! block 1
	lw	t1, -12(sp)	! block 1
	subi	sp, sp, 64	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 64	! block 1
	li	t1, 0	! block 1
	bne	t0, t1, beq_else.11528	
	lw	s2, -4(sp)	! block 2
	ret
beq_else.11528:
	lw	t0, -48(sp)	! block 3
	lw	t0, 0(t0)	! block 3
	slli	t0, t0, 2	! block 3
	add	t0, s2, t0	! block 3
	lw	s2, 0(t0)	! block 3
	lw	t0, -16(sp)	! block 3
	lw	t1, -12(sp)	! block 3
	subi	sp, sp, 64	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, d_vec.2645	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 64	! block 3
	mv	t1, t0	! block 3
	lw	t6, -52(sp)	! block 3
	mv	t0, s2	! block 3
	subi	sp, sp, 64	! block 3
	sw	ra, 0(sp)	! block 3
	lw	tmp, 0(t6)	! block 3
	jalr	ra, tmp, 0	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 64	! block 3
	lw	t6, -20(sp)	! block 3
	mv	t0, s2	! block 3
	lw	t1, -44(sp)	! block 3
	subi	sp, sp, 64	! block 3
	sw	ra, 0(sp)	! block 3
	lw	tmp, 0(t6)	! block 3
	jalr	ra, tmp, 0	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 64	! block 3
	li	t0, 0	! block 3
	lw	t1, -32(sp)	! block 3
	lw	t1, 0(t1)	! block 3
	lw	t6, -28(sp)	! block 3
	subi	sp, sp, 64	! block 3
	sw	ra, 0(sp)	! block 3
	lw	tmp, 0(t6)	! block 3
	jalr	ra, tmp, 0	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 64	! block 3
	li	t1, 0	! block 3
	bne	t0, t1, beq_else.11529	
	lw	t0, -36(sp)	! block 4
	lw	t1, -40(sp)	! block 4
	subi	sp, sp, 64	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, veciprod.2562	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 64	! block 4
	fneg	f0, f0	! block 4
	fispos	t0, f0	! block 4
	li	t1, 0	! block 4
	bne	t0, t1, beq_else.11530	
	la	tmp, l.6269	
	flw	f0, 0(tmp)	! block 6
	jal	zero, beq_cont.11531	
beq_else.11530:
beq_cont.11531:
	flw	f1, -8(sp)	! block 8
	fmul	f0, f0, f1	! block 8
	fsw	f0, -60(sp)	! block 8
	mv	t0, s2	! block 8
	subi	sp, sp, 64	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, o_diffuse.2608	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 64	! block 8
	flw	f1, -60(sp)	! block 8
	fmul	f0, f1, f0	! block 8
	lw	t0, -56(sp)	! block 8
	lw	t1, -24(sp)	! block 8
	lw	s2, -4(sp)	! block 8
	jal	zero, vecaccum.2570	! block 8
beq_else.11529:
	lw	s2, -4(sp)	! block 5
	ret
iter_trace_diffuse_rays.2874:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
	mv	s1, t3	! block 1
	sw	t2, -16(sp)	! block 1
	sw	t1, -20(sp)	! block 1
	mv	s0, t0	! block 1
	sw	t6, -24(sp)	! block 1
	lw	t0, -24(sp)	! block 1
	lw	s2, 4(t0)	! block 1
	li	t0, 0	! block 1
	blt	s1, t0, bge_else.11532	
	slli	t0, s1, 2	! block 2
	add	t0, s0, t0	! block 2
	lw	t0, 0(t0)	! block 2
	lw	t1, 4(t0)	! block 2
	lw	t0, 0(t0)	! block 2
	subi	sp, sp, 32	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, d_vec.2645	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 32	! block 2
	lw	t1, -20(sp)	! block 2
	subi	sp, sp, 32	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, veciprod.2562	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 32	! block 2
	fisneg	t0, f0	! block 2
	li	t1, 0	! block 2
	bne	t0, t1, beq_else.11533	
	slli	t0, s1, 2	! block 4
	add	t0, s0, t0	! block 4
	lw	t0, 0(t0)	! block 4
	la	tmp, l.6793	
	flw	f1, 0(tmp)	! block 4
	finv	f1, f1	! block 4
	fmul	f0, f0, f1	! block 4
	lw	t1, 4(t0)	! block 4
	lw	t0, 0(t0)	! block 4
	mv	t6, s2	! block 4
	subi	sp, sp, 32	! block 4
	sw	ra, 0(sp)	! block 4
	lw	tmp, 0(t6)	! block 4
	jalr	ra, tmp, 0	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 32	! block 4
	jal	zero, beq_cont.11534	
beq_else.11533:
	addi	t0, s1, 1	! block 5
	slli	t0, t0, 2	! block 5
	add	t0, s0, t0	! block 5
	lw	t0, 0(t0)	! block 5
	la	tmp, l.6790	
	flw	f1, 0(tmp)	! block 5
	finv	f1, f1	! block 5
	fmul	f0, f0, f1	! block 5
	lw	t1, 4(t0)	! block 5
	lw	t0, 0(t0)	! block 5
	mv	t6, s2	! block 5
	subi	sp, sp, 32	! block 5
	sw	ra, 0(sp)	! block 5
	lw	tmp, 0(t6)	! block 5
	jalr	ra, tmp, 0	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 32	! block 5
beq_cont.11534:
	subi	t3, s1, 2	! block 6
	lw	t6, -24(sp)	! block 6
	mv	t0, s0	! block 6
	lw	t1, -20(sp)	! block 6
	lw	t2, -16(sp)	! block 6
	lw	s0, -12(sp)	! block 6
	lw	s1, -8(sp)	! block 6
	lw	s2, -4(sp)	! block 6
	lw	tmp, 0(t6)	! block 6
	jalr	zero, tmp, 0	! block 6
bge_else.11532:
	lw	s0, -12(sp)	! block 3
	lw	s1, -8(sp)	! block 3
	lw	s2, -4(sp)	! block 3
	ret
trace_diffuse_rays.2879:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
	mv	s2, t2	! block 1
	mv	s1, t1	! block 1
	sw	t0, -16(sp)	! block 1
	lw	t0, 8(t6)	! block 1
	lw	s0, 4(t6)	! block 1
	mv	t6, t0	! block 1
	mv	t0, s2	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	li	t3, 118	! block 1
	mv	t6, s0	! block 1
	lw	t0, -16(sp)	! block 1
	mv	t1, s1	! block 1
	mv	t2, s2	! block 1
	lw	s0, -12(sp)	! block 1
	lw	s1, -8(sp)	! block 1
	lw	s2, -4(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	zero, tmp, 0	! block 1
trace_diffuse_ray_80percent.2883:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
	mv	s0, t2	! block 1
	mv	s1, t1	! block 1
	sw	t0, -16(sp)	! block 1
	lw	s2, 8(t6)	! block 1
	lw	t0, 4(t6)	! block 1
	sw	t0, -20(sp)	! block 1
	li	t1, 0	! block 1
	lw	t0, -16(sp)	! block 1
	bne	t0, t1, beq_else.11535	
	jal	zero, beq_cont.11536	
beq_else.11535:
	lw	t0, -20(sp)	! block 3
	lw	t0, 0(t0)	! block 3
	mv	t6, s2	! block 3
	mv	t1, s1	! block 3
	mv	t2, s0	! block 3
	subi	sp, sp, 24	! block 3
	sw	ra, 0(sp)	! block 3
	lw	tmp, 0(t6)	! block 3
	jalr	ra, tmp, 0	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 24	! block 3
beq_cont.11536:
	li	t1, 1	! block 4
	lw	t0, -16(sp)	! block 4
	bne	t0, t1, beq_else.11537	
	jal	zero, beq_cont.11538	
beq_else.11537:
	lw	t0, -20(sp)	! block 6
	lw	t0, 4(t0)	! block 6
	mv	t6, s2	! block 6
	mv	t1, s1	! block 6
	mv	t2, s0	! block 6
	subi	sp, sp, 24	! block 6
	sw	ra, 0(sp)	! block 6
	lw	tmp, 0(t6)	! block 6
	jalr	ra, tmp, 0	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 24	! block 6
beq_cont.11538:
	li	t1, 2	! block 7
	lw	t0, -16(sp)	! block 7
	bne	t0, t1, beq_else.11539	
	jal	zero, beq_cont.11540	
beq_else.11539:
	lw	t0, -20(sp)	! block 9
	lw	t0, 8(t0)	! block 9
	mv	t6, s2	! block 9
	mv	t1, s1	! block 9
	mv	t2, s0	! block 9
	subi	sp, sp, 24	! block 9
	sw	ra, 0(sp)	! block 9
	lw	tmp, 0(t6)	! block 9
	jalr	ra, tmp, 0	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 24	! block 9
beq_cont.11540:
	li	t1, 3	! block 10
	lw	t0, -16(sp)	! block 10
	bne	t0, t1, beq_else.11541	
	jal	zero, beq_cont.11542	
beq_else.11541:
	lw	t0, -20(sp)	! block 12
	lw	t0, 12(t0)	! block 12
	mv	t6, s2	! block 12
	mv	t1, s1	! block 12
	mv	t2, s0	! block 12
	subi	sp, sp, 24	! block 12
	sw	ra, 0(sp)	! block 12
	lw	tmp, 0(t6)	! block 12
	jalr	ra, tmp, 0	! block 12
	lw	ra, 0(sp)	! block 12
	addi	sp, sp, 24	! block 12
beq_cont.11542:
	li	t1, 4	! block 13
	lw	t0, -16(sp)	! block 13
	bne	t0, t1, beq_else.11543	
	lw	s0, -12(sp)	! block 14
	lw	s1, -8(sp)	! block 14
	lw	s2, -4(sp)	! block 14
	ret
beq_else.11543:
	lw	t0, -20(sp)	! block 15
	lw	t0, 16(t0)	! block 15
	mv	t6, s2	! block 15
	mv	t1, s1	! block 15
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
	mv	s1, t1	! block 1
	mv	s2, t0	! block 1
	lw	t0, 12(t6)	! block 1
	sw	t0, -16(sp)	! block 1
	lw	t0, 8(t6)	! block 1
	sw	t0, -20(sp)	! block 1
	lw	s0, 4(t6)	! block 1
	mv	t0, s2	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, p_received_ray_20percent.2636	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	sw	t0, -24(sp)	! block 1
	mv	t0, s2	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, p_nvectors.2643	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	sw	t0, -28(sp)	! block 1
	mv	t0, s2	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, p_intersection_points.2628	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	sw	t0, -32(sp)	! block 1
	mv	t0, s2	! block 1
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
	mv	t0, s0	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, veccpy.2556	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	mv	t0, s2	! block 1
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
	mv	t2, s0	! block 1
	lw	s0, -12(sp)	! block 1
	lw	s1, -8(sp)	! block 1
	lw	s2, -4(sp)	! block 1
	jal	zero, vecaccumv.2580	! block 1
calc_diffuse_using_5points.2890:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
	mv	s1, t4	! block 1
	sw	t3, -16(sp)	! block 1
	sw	t2, -20(sp)	! block 1
	mv	s2, t0	! block 1
	lw	t0, 8(t6)	! block 1
	sw	t0, -24(sp)	! block 1
	lw	s0, 4(t6)	! block 1
	slli	t0, s2, 2	! block 1
	add	t0, t1, t0	! block 1
	lw	t0, 0(t0)	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, p_received_ray_20percent.2636	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	sw	t0, -28(sp)	! block 1
	subi	t0, s2, 1	! block 1
	slli	t1, t0, 2	! block 1
	lw	t0, -20(sp)	! block 1
	add	t0, t0, t1	! block 1
	lw	t0, 0(t0)	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, p_received_ray_20percent.2636	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	sw	t0, -32(sp)	! block 1
	slli	t1, s2, 2	! block 1
	lw	t0, -20(sp)	! block 1
	add	t0, t0, t1	! block 1
	lw	t0, 0(t0)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, p_received_ray_20percent.2636	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	sw	t0, -36(sp)	! block 1
	addi	t0, s2, 1	! block 1
	slli	t1, t0, 2	! block 1
	lw	t0, -20(sp)	! block 1
	add	t0, t0, t1	! block 1
	lw	t0, 0(t0)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, p_received_ray_20percent.2636	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	sw	t0, -40(sp)	! block 1
	slli	t1, s2, 2	! block 1
	lw	t0, -16(sp)	! block 1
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
	mv	t0, s0	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, veccpy.2556	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	slli	t1, s1, 2	! block 1
	lw	t0, -32(sp)	! block 1
	add	t0, t0, t1	! block 1
	lw	t1, 0(t0)	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, vecadd.2574	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	slli	t1, s1, 2	! block 1
	lw	t0, -36(sp)	! block 1
	add	t0, t0, t1	! block 1
	lw	t1, 0(t0)	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, vecadd.2574	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	slli	t1, s1, 2	! block 1
	lw	t0, -40(sp)	! block 1
	add	t0, t0, t1	! block 1
	lw	t1, 0(t0)	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, vecadd.2574	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	slli	t1, s1, 2	! block 1
	lw	t0, -44(sp)	! block 1
	add	t0, t0, t1	! block 1
	lw	t1, 0(t0)	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, vecadd.2574	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	slli	t1, s2, 2	! block 1
	lw	t0, -20(sp)	! block 1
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
	mv	t2, s0	! block 1
	lw	s0, -12(sp)	! block 1
	lw	s1, -8(sp)	! block 1
	lw	s2, -4(sp)	! block 1
	jal	zero, vecaccumv.2580	! block 1
do_without_neighbors.2896:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	mv	s2, t1	! block 1
	mv	s1, t0	! block 1
	sw	t6, -12(sp)	! block 1
	lw	t0, -12(sp)	! block 1
	lw	t0, 4(t0)	! block 1
	sw	t0, -16(sp)	! block 1
	li	t0, 4	! block 1
	blt	t0, s2, bge_else.11544	
	mv	t0, s1	! block 2
	subi	sp, sp, 24	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, p_surface_ids.2630	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 24	! block 2
	li	t1, 0	! block 2
	slli	t2, s2, 2	! block 2
	add	t0, t0, t2	! block 2
	lw	t0, 0(t0)	! block 2
	blt	t0, t1, bge_else.11545	
	mv	t0, s1	! block 4
	subi	sp, sp, 24	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, p_calc_diffuse.2632	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 24	! block 4
	slli	t1, s2, 2	! block 4
	add	t0, t0, t1	! block 4
	lw	t0, 0(t0)	! block 4
	li	t1, 0	! block 4
	bne	t0, t1, beq_else.11546	
	jal	zero, beq_cont.11547	
beq_else.11546:
	lw	t6, -16(sp)	! block 7
	mv	t0, s1	! block 7
	mv	t1, s2	! block 7
	subi	sp, sp, 24	! block 7
	sw	ra, 0(sp)	! block 7
	lw	tmp, 0(t6)	! block 7
	jalr	ra, tmp, 0	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 24	! block 7
beq_cont.11547:
	addi	t1, s2, 1	! block 8
	lw	t6, -12(sp)	! block 8
	mv	t0, s1	! block 8
	lw	s1, -8(sp)	! block 8
	lw	s2, -4(sp)	! block 8
	lw	tmp, 0(t6)	! block 8
	jalr	zero, tmp, 0	! block 8
bge_else.11545:
	lw	s1, -8(sp)	! block 5
	lw	s2, -4(sp)	! block 5
	ret
bge_else.11544:
	lw	s1, -8(sp)	! block 3
	lw	s2, -4(sp)	! block 3
	ret
neighbors_exist.2899:
	lw	t4, 4(t6)	! block 1
	lw	t3, 4(t4)	! block 1
	addi	t2, t1, 1	! block 1
	blt	t2, t3, bge_else.11548	
	li	t0, 0	! block 2
	ret
bge_else.11548:
	li	t3, 0	! block 3
	blt	t3, t1, bge_else.11549	
	li	t0, 0	! block 4
	ret
bge_else.11549:
	lw	t2, 0(t4)	! block 5
	addi	t1, t0, 1	! block 5
	blt	t1, t2, bge_else.11550	
	li	t0, 0	! block 6
	ret
bge_else.11550:
	blt	t3, t0, bge_else.11551	
	li	t0, 0	! block 8
	ret
bge_else.11551:
	li	t0, 1	! block 9
	ret
get_surface_id.2903:
	sw	s2, -4(sp)	! block 1
	mv	s2, t1	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, p_surface_ids.2630	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	slli	t1, s2, 2	! block 1
	add	t0, t0, t1	! block 1
	lw	t0, 0(t0)	! block 1
	lw	s2, -4(sp)	! block 1
	ret
neighbors_are_available.2906:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	mv	s1, t4	! block 1
	sw	t3, -12(sp)	! block 1
	sw	t2, -16(sp)	! block 1
	sw	t1, -20(sp)	! block 1
	mv	s2, t0	! block 1
	slli	t1, s2, 2	! block 1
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
	slli	t1, s2, 2	! block 1
	lw	t0, -20(sp)	! block 1
	add	t0, t0, t1	! block 1
	lw	t0, 0(t0)	! block 1
	mv	t1, s1	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, get_surface_id.2903	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	lw	t1, -24(sp)	! block 1
	bne	t0, t1, beq_else.11552	
	slli	t1, s2, 2	! block 2
	lw	t0, -12(sp)	! block 2
	add	t0, t0, t1	! block 2
	lw	t0, 0(t0)	! block 2
	mv	t1, s1	! block 2
	subi	sp, sp, 32	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, get_surface_id.2903	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 32	! block 2
	lw	t1, -24(sp)	! block 2
	bne	t0, t1, beq_else.11553	
	subi	t0, s2, 1	! block 4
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
	bne	t0, t1, beq_else.11554	
	addi	t0, s2, 1	! block 6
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
	bne	t0, t1, beq_else.11555	
	li	t0, 1	! block 8
	lw	s1, -8(sp)	! block 8
	lw	s2, -4(sp)	! block 8
	ret
beq_else.11555:
	li	t0, 0	! block 9
	lw	s1, -8(sp)	! block 9
	lw	s2, -4(sp)	! block 9
	ret
beq_else.11554:
	li	t0, 0	! block 7
	lw	s1, -8(sp)	! block 7
	lw	s2, -4(sp)	! block 7
	ret
beq_else.11553:
	li	t0, 0	! block 5
	lw	s1, -8(sp)	! block 5
	lw	s2, -4(sp)	! block 5
	ret
beq_else.11552:
	li	t0, 0	! block 3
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
	lw	t0, 8(t0)	! block 1
	sw	t0, -32(sp)	! block 1
	lw	t0, -28(sp)	! block 1
	lw	t0, 4(t0)	! block 1
	sw	t0, -36(sp)	! block 1
	slli	t0, s1, 2	! block 1
	add	t0, s0, t0	! block 1
	lw	t0, 0(t0)	! block 1
	sw	t0, -40(sp)	! block 1
	li	t0, 4	! block 1
	blt	t0, s2, bge_else.11556	
	li	t0, 0	! block 2
	sw	t0, -44(sp)	! block 2
	lw	t0, -40(sp)	! block 2
	mv	t1, s2	! block 2
	subi	sp, sp, 48	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, get_surface_id.2903	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 48	! block 2
	lw	t1, -44(sp)	! block 2
	blt	t0, t1, bge_else.11557	
	mv	t0, s1	! block 4
	lw	t1, -20(sp)	! block 4
	mv	t2, s0	! block 4
	lw	t3, -16(sp)	! block 4
	mv	t4, s2	! block 4
	subi	sp, sp, 48	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, neighbors_are_available.2906	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 48	! block 4
	li	t1, 0	! block 4
	bne	t0, t1, beq_else.11558	
	slli	t0, s1, 2	! block 6
	add	t0, s0, t0	! block 6
	lw	t0, 0(t0)	! block 6
	lw	t6, -32(sp)	! block 6
	mv	t1, s2	! block 6
	lw	s0, -12(sp)	! block 6
	lw	s1, -8(sp)	! block 6
	lw	s2, -4(sp)	! block 6
	lw	tmp, 0(t6)	! block 6
	jalr	zero, tmp, 0	! block 6
beq_else.11558:
	lw	t0, -40(sp)	! block 7
	subi	sp, sp, 48	! block 7
	sw	ra, 0(sp)	! block 7
	jal	ra, p_calc_diffuse.2632	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 48	! block 7
	slli	t1, s2, 2	! block 7
	add	t0, t0, t1	! block 7
	lw	t0, 0(t0)	! block 7
	li	t1, 0	! block 7
	bne	t0, t1, beq_else.11559	
	jal	zero, beq_cont.11560	
beq_else.11559:
	lw	t6, -36(sp)	! block 9
	mv	t0, s1	! block 9
	lw	t1, -20(sp)	! block 9
	mv	t2, s0	! block 9
	lw	t3, -16(sp)	! block 9
	mv	t4, s2	! block 9
	subi	sp, sp, 48	! block 9
	sw	ra, 0(sp)	! block 9
	lw	tmp, 0(t6)	! block 9
	jalr	ra, tmp, 0	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 48	! block 9
beq_cont.11560:
	addi	t5, s2, 1	! block 10
	lw	t6, -28(sp)	! block 10
	mv	t0, s1	! block 10
	lw	t1, -24(sp)	! block 10
	lw	t2, -20(sp)	! block 10
	mv	t3, s0	! block 10
	lw	t4, -16(sp)	! block 10
	lw	s0, -12(sp)	! block 10
	lw	s1, -8(sp)	! block 10
	lw	s2, -4(sp)	! block 10
	lw	tmp, 0(t6)	! block 10
	jalr	zero, tmp, 0	! block 10
bge_else.11557:
	lw	s0, -12(sp)	! block 5
	lw	s1, -8(sp)	! block 5
	lw	s2, -4(sp)	! block 5
	ret
bge_else.11556:
	lw	s0, -12(sp)	! block 3
	lw	s1, -8(sp)	! block 3
	lw	s2, -4(sp)	! block 3
	ret
write_ppm_header.2919:
	sw	s2, -4(sp)	! block 1
	lw	s2, 4(t6)	! block 1
	li	t1, 80	! block 1
	print_char	t1	! block 1
	addi	t0, t0, 48	! block 1
	print_char	t0	! block 1
	li	t0, 10	! block 1
	print_char	t0	! block 1
	lw	t0, 0(s2)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, print_int.2506	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	li	t0, 32	! block 1
	print_char	t0	! block 1
	lw	t0, 4(s2)	! block 1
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
	print_char	t0	! block 1
	lw	s2, -4(sp)	! block 1
	ret
write_rgb_element_int.2921:
	ftoi	t0, f0	! block 1
	li	t1, 255	! block 1
	blt	t1, t0, bge_else.11561	
	li	t1, 0	! block 2
	blt	t0, t1, bge_else.11563	
	jal	zero, bge_cont.11564	
bge_else.11563:
	li	t0, 0	! block 5
bge_cont.11564:
	jal	zero, bge_cont.11562	
bge_else.11561:
	li	t0, 255	! block 3
bge_cont.11562:
	jal	zero, print_int.2506	! block 7
write_rgb_element_char.2923:
	ftoi	t0, f0	! block 1
	li	t1, 255	! block 1
	blt	t1, t0, bge_else.11565	
	li	t1, 0	! block 2
	blt	t0, t1, bge_else.11567	
	jal	zero, bge_cont.11568	
bge_else.11567:
	li	t0, 0	! block 5
bge_cont.11568:
	jal	zero, bge_cont.11566	
bge_else.11565:
	li	t0, 255	! block 3
bge_cont.11566:
	print_char	t0	! block 7
	ret
write_rgb.2925:
	sw	s2, -4(sp)	! block 1
	lw	s2, 4(t6)	! block 1
	li	t1, 3	! block 1
	bne	t0, t1, beq_else.11569	
	flw	f0, 0(s2)	! block 2
	subi	sp, sp, 8	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, write_rgb_element_int.2921	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 8	! block 2
	li	t0, 32	! block 2
	print_char	t0	! block 2
	flw	f0, 4(s2)	! block 2
	subi	sp, sp, 8	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, write_rgb_element_int.2921	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 8	! block 2
	li	t0, 32	! block 2
	print_char	t0	! block 2
	flw	f0, 8(s2)	! block 2
	subi	sp, sp, 8	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, write_rgb_element_int.2921	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 8	! block 2
	li	t0, 10	! block 2
	print_char	t0	! block 2
	lw	s2, -4(sp)	! block 2
	ret
beq_else.11569:
	flw	f0, 0(s2)	! block 3
	subi	sp, sp, 8	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, write_rgb_element_char.2923	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 8	! block 3
	flw	f0, 4(s2)	! block 3
	subi	sp, sp, 8	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, write_rgb_element_char.2923	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 8	! block 3
	flw	f0, 8(s2)	! block 3
	lw	s2, -4(sp)	! block 3
	jal	zero, write_rgb_element_char.2923	! block 3
pretrace_diffuse_rays.2927:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
	mv	s2, t1	! block 1
	mv	s0, t0	! block 1
	mv	s1, t6	! block 1
	lw	t0, 12(s1)	! block 1
	sw	t0, -16(sp)	! block 1
	lw	t0, 8(s1)	! block 1
	sw	t0, -20(sp)	! block 1
	lw	t0, 4(s1)	! block 1
	sw	t0, -24(sp)	! block 1
	li	t0, 4	! block 1
	blt	t0, s2, bge_else.11570	
	mv	t0, s0	! block 2
	mv	t1, s2	! block 2
	subi	sp, sp, 32	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, get_surface_id.2903	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 32	! block 2
	li	t1, 0	! block 2
	blt	t0, t1, bge_else.11571	
	mv	t0, s0	! block 4
	subi	sp, sp, 32	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, p_calc_diffuse.2632	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 32	! block 4
	slli	t1, s2, 2	! block 4
	add	t0, t0, t1	! block 4
	lw	t0, 0(t0)	! block 4
	li	t1, 0	! block 4
	bne	t0, t1, beq_else.11572	
	jal	zero, beq_cont.11573	
beq_else.11572:
	mv	t0, s0	! block 7
	subi	sp, sp, 32	! block 7
	sw	ra, 0(sp)	! block 7
	jal	ra, p_group_id.2638	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 32	! block 7
	sw	t0, -28(sp)	! block 7
	lw	t0, -24(sp)	! block 7
	subi	sp, sp, 32	! block 7
	sw	ra, 0(sp)	! block 7
	jal	ra, vecbzero.2554	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 32	! block 7
	mv	t0, s0	! block 7
	subi	sp, sp, 32	! block 7
	sw	ra, 0(sp)	! block 7
	jal	ra, p_nvectors.2643	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 32	! block 7
	sw	t0, -32(sp)	! block 7
	mv	t0, s0	! block 7
	subi	sp, sp, 40	! block 7
	sw	ra, 0(sp)	! block 7
	jal	ra, p_intersection_points.2628	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 40	! block 7
	lw	t1, -28(sp)	! block 7
	slli	t2, t1, 2	! block 7
	lw	t1, -20(sp)	! block 7
	add	t1, t1, t2	! block 7
	lw	t3, 0(t1)	! block 7
	slli	t2, s2, 2	! block 7
	lw	t1, -32(sp)	! block 7
	add	t1, t1, t2	! block 7
	lw	t1, 0(t1)	! block 7
	slli	t2, s2, 2	! block 7
	add	t0, t0, t2	! block 7
	lw	t2, 0(t0)	! block 7
	lw	t6, -16(sp)	! block 7
	mv	t0, t3	! block 7
	subi	sp, sp, 40	! block 7
	sw	ra, 0(sp)	! block 7
	lw	tmp, 0(t6)	! block 7
	jalr	ra, tmp, 0	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 40	! block 7
	mv	t0, s0	! block 7
	subi	sp, sp, 40	! block 7
	sw	ra, 0(sp)	! block 7
	jal	ra, p_received_ray_20percent.2636	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 40	! block 7
	slli	t1, s2, 2	! block 7
	add	t0, t0, t1	! block 7
	lw	t0, 0(t0)	! block 7
	lw	t1, -24(sp)	! block 7
	subi	sp, sp, 40	! block 7
	sw	ra, 0(sp)	! block 7
	jal	ra, veccpy.2556	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 40	! block 7
beq_cont.11573:
	addi	t1, s2, 1	! block 8
	mv	t6, s1	! block 8
	mv	t0, s0	! block 8
	lw	s0, -12(sp)	! block 8
	lw	s1, -8(sp)	! block 8
	lw	s2, -4(sp)	! block 8
	lw	tmp, 0(t6)	! block 8
	jalr	zero, tmp, 0	! block 8
bge_else.11571:
	lw	s0, -12(sp)	! block 5
	lw	s1, -8(sp)	! block 5
	lw	s2, -4(sp)	! block 5
	ret
bge_else.11570:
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
	mv	s0, t1	! block 1
	sw	t0, -32(sp)	! block 1
	mv	s1, t6	! block 1
	lw	t0, 36(s1)	! block 1
	sw	t0, -36(sp)	! block 1
	lw	t0, 32(s1)	! block 1
	sw	t0, -40(sp)	! block 1
	lw	t0, 28(s1)	! block 1
	sw	t0, -44(sp)	! block 1
	lw	t3, 24(s1)	! block 1
	lw	t2, 20(s1)	! block 1
	lw	t0, 16(s1)	! block 1
	sw	t0, -48(sp)	! block 1
	lw	s2, 12(s1)	! block 1
	lw	t0, 8(s1)	! block 1
	sw	t0, -52(sp)	! block 1
	lw	t1, 4(s1)	! block 1
	li	t0, 0	! block 1
	blt	s0, t0, bge_else.11574	
	flw	f0, 0(t2)	! block 2
	lw	t0, 0(t1)	! block 2
	sub	t0, s0, t0	! block 2
	itof	f1, t0	! block 2
	fmul	f1, f0, f1	! block 2
	flw	f0, 0(t3)	! block 2
	fmul	f0, f0, f1	! block 2
	fadd	f0, f0, f15	! block 2
	fsw	f0, 0(s2)	! block 2
	flw	f0, 4(t3)	! block 2
	fmul	f0, f0, f1	! block 2
	fadd	f0, f0, f14	! block 2
	fsw	f0, 4(s2)	! block 2
	flw	f0, 8(t3)	! block 2
	fmul	f0, f0, f1	! block 2
	fadd	f0, f0, f13	! block 2
	fsw	f0, 8(s2)	! block 2
	li	t1, 0	! block 2
	mv	t0, s2	! block 2
	subi	sp, sp, 56	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, vecunit_sgn.2559	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 56	! block 2
	lw	t0, -48(sp)	! block 2
	subi	sp, sp, 56	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, vecbzero.2554	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 56	! block 2
	lw	t0, -44(sp)	! block 2
	lw	t1, -36(sp)	! block 2
	subi	sp, sp, 56	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, veccpy.2556	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 56	! block 2
	li	t0, 0	! block 2
	la	tmp, l.6252	
	flw	f0, 0(tmp)	! block 2
	slli	t2, s0, 2	! block 2
	lw	t1, -32(sp)	! block 2
	add	t1, t1, t2	! block 2
	lw	t2, 0(t1)	! block 2
	la	tmp, l.6269	
	flw	f1, 0(tmp)	! block 2
	lw	t6, -40(sp)	! block 2
	mv	t1, s2	! block 2
	subi	sp, sp, 56	! block 2
	sw	ra, 0(sp)	! block 2
	lw	tmp, 0(t6)	! block 2
	jalr	ra, tmp, 0	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 56	! block 2
	slli	t1, s0, 2	! block 2
	lw	t0, -32(sp)	! block 2
	add	t0, t0, t1	! block 2
	lw	t0, 0(t0)	! block 2
	subi	sp, sp, 56	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, p_rgb.2626	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 56	! block 2
	lw	t1, -48(sp)	! block 2
	subi	sp, sp, 56	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, veccpy.2556	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 56	! block 2
	slli	t1, s0, 2	! block 2
	lw	t0, -32(sp)	! block 2
	add	t0, t0, t1	! block 2
	lw	t0, 0(t0)	! block 2
	lw	t1, -28(sp)	! block 2
	subi	sp, sp, 56	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, p_set_group_id.2640	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 56	! block 2
	slli	t1, s0, 2	! block 2
	lw	t0, -32(sp)	! block 2
	add	t0, t0, t1	! block 2
	lw	t0, 0(t0)	! block 2
	li	t1, 0	! block 2
	lw	t6, -52(sp)	! block 2
	subi	sp, sp, 56	! block 2
	sw	ra, 0(sp)	! block 2
	lw	tmp, 0(t6)	! block 2
	jalr	ra, tmp, 0	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 56	! block 2
	li	t1, 1	! block 2
	subi	s0, s0, 1	! block 2
	lw	t0, -28(sp)	! block 2
	subi	sp, sp, 56	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, add_mod5.2543	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 56	! block 2
	mv	t2, t0	! block 2
	mv	t6, s1	! block 2
	lw	t0, -32(sp)	! block 2
	mv	t1, s0	! block 2
	fmv	f0, f15	! block 2
	fmv	f1, f14	! block 2
	fmv	f2, f13	! block 2
	flw	f13, -12(sp)	! block 2
	flw	f14, -8(sp)	! block 2
	flw	f15, -4(sp)	! block 2
	lw	s0, -24(sp)	! block 2
	lw	s1, -20(sp)	! block 2
	lw	s2, -16(sp)	! block 2
	lw	tmp, 0(t6)	! block 2
	jalr	zero, tmp, 0	! block 2
bge_else.11574:
	flw	f13, -12(sp)	! block 3
	flw	f14, -8(sp)	! block 3
	flw	f15, -4(sp)	! block 3
	lw	s0, -24(sp)	! block 3
	lw	s1, -20(sp)	! block 3
	lw	s2, -16(sp)	! block 3
	ret
pretrace_line.2937:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	lw	s2, 24(t6)	! block 1
	lw	s1, 20(t6)	! block 1
	lw	t4, 16(t6)	! block 1
	lw	t3, 12(t6)	! block 1
	lw	t5, 8(t6)	! block 1
	lw	t6, 4(t6)	! block 1
	flw	f0, 0(t4)	! block 1
	lw	t4, 4(t6)	! block 1
	sub	t1, t1, t4	! block 1
	itof	f1, t1	! block 1
	fmul	f2, f0, f1	! block 1
	flw	f0, 0(s1)	! block 1
	fmul	f0, f0, f2	! block 1
	flw	f1, 0(s2)	! block 1
	fadd	f0, f0, f1	! block 1
	flw	f1, 4(s1)	! block 1
	fmul	f1, f1, f2	! block 1
	flw	f3, 4(s2)	! block 1
	fadd	f1, f1, f3	! block 1
	flw	f3, 8(s1)	! block 1
	fmul	f2, f3, f2	! block 1
	flw	f3, 8(s2)	! block 1
	fadd	f2, f2, f3	! block 1
	lw	t1, 0(t5)	! block 1
	subi	t1, t1, 1	! block 1
	mv	t6, t3	! block 1
	lw	s1, -8(sp)	! block 1
	lw	s2, -4(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	zero, tmp, 0	! block 1
scan_pixel.2941:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
	sw	t5, -16(sp)	! block 1
	sw	t4, -20(sp)	! block 1
	mv	s0, t3	! block 1
	sw	t2, -24(sp)	! block 1
	sw	t1, -28(sp)	! block 1
	mv	s2, t0	! block 1
	mv	s1, t6	! block 1
	lw	t0, 24(s1)	! block 1
	sw	t0, -32(sp)	! block 1
	lw	t0, 20(s1)	! block 1
	sw	t0, -36(sp)	! block 1
	lw	t0, 16(s1)	! block 1
	sw	t0, -40(sp)	! block 1
	lw	t0, 12(s1)	! block 1
	sw	t0, -44(sp)	! block 1
	lw	t0, 8(s1)	! block 1
	lw	t1, 4(s1)	! block 1
	sw	t1, -48(sp)	! block 1
	lw	t0, 0(t0)	! block 1
	blt	s2, t0, bge_else.11575	
	lw	s0, -12(sp)	! block 2
	lw	s1, -8(sp)	! block 2
	lw	s2, -4(sp)	! block 2
	ret
bge_else.11575:
	slli	t0, s2, 2	! block 3
	add	t0, s0, t0	! block 3
	lw	t0, 0(t0)	! block 3
	subi	sp, sp, 56	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, p_rgb.2626	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 56	! block 3
	mv	t1, t0	! block 3
	lw	t0, -40(sp)	! block 3
	subi	sp, sp, 56	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, veccpy.2556	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 56	! block 3
	lw	t6, -44(sp)	! block 3
	mv	t0, s2	! block 3
	lw	t1, -28(sp)	! block 3
	lw	t2, -20(sp)	! block 3
	subi	sp, sp, 56	! block 3
	sw	ra, 0(sp)	! block 3
	lw	tmp, 0(t6)	! block 3
	jalr	ra, tmp, 0	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 56	! block 3
	li	t5, 0	! block 3
	bne	t0, t5, beq_else.11576	
	slli	t0, s2, 2	! block 4
	add	t0, s0, t0	! block 4
	lw	t0, 0(t0)	! block 4
	lw	t6, -48(sp)	! block 4
	mv	t1, t5	! block 4
	subi	sp, sp, 56	! block 4
	sw	ra, 0(sp)	! block 4
	lw	tmp, 0(t6)	! block 4
	jalr	ra, tmp, 0	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 56	! block 4
	jal	zero, beq_cont.11577	
beq_else.11576:
	lw	t6, -36(sp)	! block 5
	mv	t0, s2	! block 5
	lw	t1, -28(sp)	! block 5
	lw	t2, -24(sp)	! block 5
	mv	t3, s0	! block 5
	lw	t4, -20(sp)	! block 5
	subi	sp, sp, 56	! block 5
	sw	ra, 0(sp)	! block 5
	lw	tmp, 0(t6)	! block 5
	jalr	ra, tmp, 0	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 56	! block 5
beq_cont.11577:
	lw	t6, -32(sp)	! block 6
	lw	t0, -16(sp)	! block 6
	subi	sp, sp, 56	! block 6
	sw	ra, 0(sp)	! block 6
	lw	tmp, 0(t6)	! block 6
	jalr	ra, tmp, 0	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 56	! block 6
	addi	t0, s2, 1	! block 6
	mv	t6, s1	! block 6
	lw	t1, -28(sp)	! block 6
	lw	t2, -24(sp)	! block 6
	mv	t3, s0	! block 6
	lw	t4, -20(sp)	! block 6
	lw	t5, -16(sp)	! block 6
	lw	s0, -12(sp)	! block 6
	lw	s1, -8(sp)	! block 6
	lw	s2, -4(sp)	! block 6
	lw	tmp, 0(t6)	! block 6
	jalr	zero, tmp, 0	! block 6
scan_line.2948:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
	sw	t5, -16(sp)	! block 1
	sw	t4, -20(sp)	! block 1
	mv	s1, t3	! block 1
	sw	t2, -24(sp)	! block 1
	sw	t1, -28(sp)	! block 1
	mv	s0, t0	! block 1
	mv	s2, t6	! block 1
	lw	t0, 12(s2)	! block 1
	sw	t0, -32(sp)	! block 1
	lw	t6, 8(s2)	! block 1
	lw	t0, 4(s2)	! block 1
	lw	t0, 4(t0)	! block 1
	blt	s0, t0, bge_else.11578	
	lw	s0, -12(sp)	! block 2
	lw	s1, -8(sp)	! block 2
	lw	s2, -4(sp)	! block 2
	ret
bge_else.11578:
	subi	t0, t0, 1	! block 3
	blt	s0, t0, bge_else.11579	
	jal	zero, bge_cont.11580	
bge_else.11579:
	addi	t1, s0, 1	! block 5
	mv	t0, s1	! block 5
	lw	t2, -20(sp)	! block 5
	subi	sp, sp, 40	! block 5
	sw	ra, 0(sp)	! block 5
	lw	tmp, 0(t6)	! block 5
	jalr	ra, tmp, 0	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 40	! block 5
bge_cont.11580:
	li	t0, 0	! block 6
	lw	t6, -32(sp)	! block 6
	mv	t1, s0	! block 6
	lw	t2, -28(sp)	! block 6
	lw	t3, -24(sp)	! block 6
	mv	t4, s1	! block 6
	lw	t5, -16(sp)	! block 6
	subi	sp, sp, 40	! block 6
	sw	ra, 0(sp)	! block 6
	lw	tmp, 0(t6)	! block 6
	jalr	ra, tmp, 0	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 40	! block 6
	addi	s0, s0, 1	! block 6
	li	t1, 2	! block 6
	lw	t0, -20(sp)	! block 6
	subi	sp, sp, 40	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, add_mod5.2543	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 40	! block 6
	mv	t4, t0	! block 6
	mv	t6, s2	! block 6
	mv	t0, s0	! block 6
	lw	t1, -24(sp)	! block 6
	mv	t2, s1	! block 6
	lw	t3, -28(sp)	! block 6
	lw	t5, -16(sp)	! block 6
	lw	s0, -12(sp)	! block 6
	lw	s1, -8(sp)	! block 6
	lw	s2, -4(sp)	! block 6
	lw	tmp, 0(t6)	! block 6
	jalr	zero, tmp, 0	! block 6
create_float5x3array.2955:
	sw	s2, -4(sp)	! block 1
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
	mv	s2, t0	! block 1
	li	t0, 3	! block 1
	la	tmp, l.6269	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	sw	t0, 4(s2)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.6269	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	sw	t0, 8(s2)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.6269	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	sw	t0, 12(s2)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.6269	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	sw	t0, 16(s2)	! block 1
	mv	t0, s2	! block 1
	lw	s2, -4(sp)	! block 1
	ret
create_pixel.2957:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.6269	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	mv	s0, t0	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, create_float5x3array.2955	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	sw	t0, -16(sp)	! block 1
	li	t0, 5	! block 1
	li	t1, 0	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	mv	s1, t0	! block 1
	li	t0, 5	! block 1
	li	t1, 0	! block 1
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
	li	t1, 0	! block 1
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
	mv	t1, hp	! block 1
	addi	hp, hp, 32	! block 1
	sw	t0, 28(t1)	! block 1
	lw	t0, -28(sp)	! block 1
	sw	t0, 24(t1)	! block 1
	sw	s2, 20(t1)	! block 1
	lw	t0, -24(sp)	! block 1
	sw	t0, 16(t1)	! block 1
	lw	t0, -20(sp)	! block 1
	sw	t0, 12(t1)	! block 1
	sw	s1, 8(t1)	! block 1
	lw	t0, -16(sp)	! block 1
	sw	t0, 4(t1)	! block 1
	sw	s0, 0(t1)	! block 1
	mv	t0, t1	! block 1
	lw	s0, -12(sp)	! block 1
	lw	s1, -8(sp)	! block 1
	lw	s2, -4(sp)	! block 1
	ret
init_line_elements.2959:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	mv	s2, t1	! block 1
	mv	s1, t0	! block 1
	li	t0, 0	! block 1
	blt	s2, t0, bge_else.11581	
	subi	sp, sp, 16	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, create_pixel.2957	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 16	! block 2
	slli	t1, s2, 2	! block 2
	add	t1, s1, t1	! block 2
	sw	t0, 0(t1)	! block 2
	subi	t1, s2, 1	! block 2
	mv	t0, s1	! block 2
	lw	s1, -8(sp)	! block 2
	lw	s2, -4(sp)	! block 2
	jal	zero, init_line_elements.2959	! block 2
bge_else.11581:
	mv	t0, s1	! block 3
	lw	s1, -8(sp)	! block 3
	lw	s2, -4(sp)	! block 3
	ret
create_pixelline.2962:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	lw	s1, 4(t6)	! block 1
	lw	s2, 0(s1)	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, create_pixel.2957	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	mv	t1, t0	! block 1
	mv	t0, s2	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	lw	t1, 0(s1)	! block 1
	subi	t1, t1, 2	! block 1
	lw	s1, -8(sp)	! block 1
	lw	s2, -4(sp)	! block 1
	jal	zero, init_line_elements.2959	! block 1
tan.2964:
	fsw	f15, -4(sp)	! block 1
	fsw	f14, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	fmv	f15, f0	! block 1
	lw	t0, 8(t6)	! block 1
	lw	s2, 4(t6)	! block 1
	mv	t6, t0	! block 1
	fmv	f0, f15	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	fmv	f14, f0	! block 1
	mv	t6, s2	! block 1
	fmv	f0, f15	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	finv	f0, f0	! block 1
	fmul	f0, f14, f0	! block 1
	flw	f14, -8(sp)	! block 1
	flw	f15, -4(sp)	! block 1
	lw	s2, -12(sp)	! block 1
	ret
adjust_position.2966:
	fsw	f15, -4(sp)	! block 1
	fsw	f14, -8(sp)	! block 1
	sw	s2, -12(sp)	! block 1
	fmv	f15, f1	! block 1
	lw	s2, 4(t6)	! block 1
	fmul	f0, f0, f0	! block 1
	la	tmp, l.6774	
	flw	f1, 0(tmp)	! block 1
	fadd	f0, f0, f1	! block 1
	fsqrt	f14, f0	! block 1
	la	tmp, l.6252	
	flw	f0, 0(tmp)	! block 1
	finv	f1, f14	! block 1
	fmul	f0, f0, f1	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, atan.2504	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	fmul	f0, f15, f0	! block 1
	mv	t6, s2	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	fmul	f0, f0, f14	! block 1
	flw	f14, -8(sp)	! block 1
	flw	f15, -4(sp)	! block 1
	lw	s2, -12(sp)	! block 1
	ret
calc_dirvec.2969:
	fsw	f15, -4(sp)	! block 1
	fsw	f14, -8(sp)	! block 1
	fsw	f13, -12(sp)	! block 1
	sw	s2, -16(sp)	! block 1
	sw	s1, -20(sp)	! block 1
	sw	s0, -24(sp)	! block 1
	fmv	f13, f3	! block 1
	fmv	f14, f2	! block 1
	mv	s0, t2	! block 1
	sw	t1, -28(sp)	! block 1
	mv	s1, t0	! block 1
	mv	s2, t6	! block 1
	lw	t1, 8(s2)	! block 1
	lw	t0, 4(s2)	! block 1
	sw	t0, -32(sp)	! block 1
	li	t0, 5	! block 1
	blt	s1, t0, bge_else.11582	
	fsqr	f2, f0	! block 2
	fsqr	f3, f1	! block 2
	fadd	f2, f2, f3	! block 2
	la	tmp, l.6252	
	flw	f3, 0(tmp)	! block 2
	fadd	f2, f2, f3	! block 2
	fsqrt	f2, f2	! block 2
	finv	f3, f2	! block 2
	fmul	f14, f0, f3	! block 2
	finv	f0, f2	! block 2
	fmul	f13, f1, f0	! block 2
	la	tmp, l.6252	
	flw	f0, 0(tmp)	! block 2
	finv	f1, f2	! block 2
	fmul	f15, f0, f1	! block 2
	lw	t0, -28(sp)	! block 2
	slli	t0, t0, 2	! block 2
	add	t0, t1, t0	! block 2
	lw	s1, 0(t0)	! block 2
	slli	t0, s0, 2	! block 2
	add	t0, s1, t0	! block 2
	lw	t0, 0(t0)	! block 2
	lw	t1, 4(t0)	! block 2
	lw	t0, 0(t0)	! block 2
	subi	sp, sp, 40	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, d_vec.2645	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 40	! block 2
	fmv	f0, f14	! block 2
	fmv	f1, f13	! block 2
	fmv	f2, f15	! block 2
	subi	sp, sp, 40	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, vecset.2546	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 40	! block 2
	addi	t0, s0, 40	! block 2
	slli	t0, t0, 2	! block 2
	add	t0, s1, t0	! block 2
	lw	t0, 0(t0)	! block 2
	lw	t1, 4(t0)	! block 2
	lw	t0, 0(t0)	! block 2
	subi	sp, sp, 40	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, d_vec.2645	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 40	! block 2
	fneg	f2, f13	! block 2
	fmv	f0, f14	! block 2
	fmv	f1, f15	! block 2
	subi	sp, sp, 40	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, vecset.2546	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 40	! block 2
	addi	t0, s0, 80	! block 2
	slli	t0, t0, 2	! block 2
	add	t0, s1, t0	! block 2
	lw	t0, 0(t0)	! block 2
	lw	t1, 4(t0)	! block 2
	lw	t0, 0(t0)	! block 2
	subi	sp, sp, 40	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, d_vec.2645	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 40	! block 2
	fneg	f1, f14	! block 2
	fneg	f2, f13	! block 2
	fmv	f0, f15	! block 2
	subi	sp, sp, 40	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, vecset.2546	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 40	! block 2
	addi	t0, s0, 1	! block 2
	slli	t0, t0, 2	! block 2
	add	t0, s1, t0	! block 2
	lw	t0, 0(t0)	! block 2
	lw	t1, 4(t0)	! block 2
	lw	t0, 0(t0)	! block 2
	subi	sp, sp, 40	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, d_vec.2645	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 40	! block 2
	fneg	f0, f14	! block 2
	fneg	f1, f13	! block 2
	fneg	f2, f15	! block 2
	subi	sp, sp, 40	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, vecset.2546	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 40	! block 2
	addi	t0, s0, 41	! block 2
	slli	t0, t0, 2	! block 2
	add	t0, s1, t0	! block 2
	lw	t0, 0(t0)	! block 2
	lw	t1, 4(t0)	! block 2
	lw	t0, 0(t0)	! block 2
	subi	sp, sp, 40	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, d_vec.2645	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 40	! block 2
	fneg	f0, f14	! block 2
	fneg	f1, f15	! block 2
	fmv	f2, f13	! block 2
	subi	sp, sp, 40	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, vecset.2546	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 40	! block 2
	addi	t0, s0, 81	! block 2
	slli	t0, t0, 2	! block 2
	add	t0, s1, t0	! block 2
	lw	t0, 0(t0)	! block 2
	lw	t1, 4(t0)	! block 2
	lw	t0, 0(t0)	! block 2
	subi	sp, sp, 40	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, d_vec.2645	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 40	! block 2
	fneg	f0, f15	! block 2
	fmv	f1, f14	! block 2
	fmv	f2, f13	! block 2
	flw	f13, -12(sp)	! block 2
	flw	f14, -8(sp)	! block 2
	flw	f15, -4(sp)	! block 2
	lw	s0, -24(sp)	! block 2
	lw	s1, -20(sp)	! block 2
	lw	s2, -16(sp)	! block 2
	jal	zero, vecset.2546	! block 2
bge_else.11582:
	lw	t6, -32(sp)	! block 3
	fmv	f0, f1	! block 3
	fmv	f1, f14	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	lw	tmp, 0(t6)	! block 3
	jalr	ra, tmp, 0	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
	fmv	f15, f0	! block 3
	addi	s1, s1, 1	! block 3
	lw	t6, -32(sp)	! block 3
	fmv	f0, f15	! block 3
	fmv	f1, f13	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	lw	tmp, 0(t6)	! block 3
	jalr	ra, tmp, 0	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
	fmv	f1, f0	! block 3
	mv	t6, s2	! block 3
	mv	t0, s1	! block 3
	lw	t1, -28(sp)	! block 3
	mv	t2, s0	! block 3
	fmv	f0, f15	! block 3
	fmv	f2, f14	! block 3
	fmv	f3, f13	! block 3
	flw	f13, -12(sp)	! block 3
	flw	f14, -8(sp)	! block 3
	flw	f15, -4(sp)	! block 3
	lw	s0, -24(sp)	! block 3
	lw	s1, -20(sp)	! block 3
	lw	s2, -16(sp)	! block 3
	lw	tmp, 0(t6)	! block 3
	jalr	zero, tmp, 0	! block 3
calc_dirvecs.2977:
	fsw	f15, -4(sp)	! block 1
	sw	s2, -8(sp)	! block 1
	sw	s1, -12(sp)	! block 1
	sw	s0, -16(sp)	! block 1
	fmv	f15, f0	! block 1
	mv	s0, t2	! block 1
	mv	s2, t1	! block 1
	mv	s1, t0	! block 1
	sw	t6, -20(sp)	! block 1
	lw	t0, -20(sp)	! block 1
	lw	t0, 4(t0)	! block 1
	sw	t0, -24(sp)	! block 1
	li	t0, 0	! block 1
	blt	s1, t0, bge_else.11583	
	itof	f0, s1	! block 2
	la	tmp, l.6895	
	flw	f1, 0(tmp)	! block 2
	fmul	f0, f0, f1	! block 2
	la	tmp, l.6896	
	flw	f1, 0(tmp)	! block 2
	fsub	f2, f0, f1	! block 2
	li	t0, 0	! block 2
	la	tmp, l.6269	
	flw	f0, 0(tmp)	! block 2
	lw	t6, -24(sp)	! block 2
	mv	t1, s2	! block 2
	mv	t2, s0	! block 2
	fmv	f1, f0	! block 2
	fmv	f3, f15	! block 2
	subi	sp, sp, 32	! block 2
	sw	ra, 0(sp)	! block 2
	lw	tmp, 0(t6)	! block 2
	jalr	ra, tmp, 0	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 32	! block 2
	itof	f0, s1	! block 2
	la	tmp, l.6895	
	flw	f1, 0(tmp)	! block 2
	fmul	f0, f0, f1	! block 2
	la	tmp, l.6774	
	flw	f1, 0(tmp)	! block 2
	fadd	f2, f0, f1	! block 2
	li	t0, 0	! block 2
	la	tmp, l.6269	
	flw	f0, 0(tmp)	! block 2
	addi	t2, s0, 2	! block 2
	lw	t6, -24(sp)	! block 2
	mv	t1, s2	! block 2
	fmv	f1, f0	! block 2
	fmv	f3, f15	! block 2
	subi	sp, sp, 32	! block 2
	sw	ra, 0(sp)	! block 2
	lw	tmp, 0(t6)	! block 2
	jalr	ra, tmp, 0	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 32	! block 2
	li	t1, 1	! block 2
	subi	s1, s1, 1	! block 2
	mv	t0, s2	! block 2
	subi	sp, sp, 32	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, add_mod5.2543	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 32	! block 2
	mv	t1, t0	! block 2
	lw	t6, -20(sp)	! block 2
	mv	t0, s1	! block 2
	mv	t2, s0	! block 2
	fmv	f0, f15	! block 2
	flw	f15, -4(sp)	! block 2
	lw	s0, -16(sp)	! block 2
	lw	s1, -12(sp)	! block 2
	lw	s2, -8(sp)	! block 2
	lw	tmp, 0(t6)	! block 2
	jalr	zero, tmp, 0	! block 2
bge_else.11583:
	flw	f15, -4(sp)	! block 3
	lw	s0, -16(sp)	! block 3
	lw	s1, -12(sp)	! block 3
	lw	s2, -8(sp)	! block 3
	ret
calc_dirvec_rows.2982:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
	mv	s1, t2	! block 1
	mv	s2, t1	! block 1
	mv	s0, t0	! block 1
	sw	t6, -16(sp)	! block 1
	lw	t0, -16(sp)	! block 1
	lw	t6, 4(t0)	! block 1
	li	t0, 0	! block 1
	blt	s0, t0, bge_else.11584	
	itof	f0, s0	! block 2
	la	tmp, l.6895	
	flw	f1, 0(tmp)	! block 2
	fmul	f0, f0, f1	! block 2
	la	tmp, l.6896	
	flw	f1, 0(tmp)	! block 2
	fsub	f0, f0, f1	! block 2
	li	t0, 4	! block 2
	mv	t1, s2	! block 2
	mv	t2, s1	! block 2
	subi	sp, sp, 24	! block 2
	sw	ra, 0(sp)	! block 2
	lw	tmp, 0(t6)	! block 2
	jalr	ra, tmp, 0	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 24	! block 2
	subi	s0, s0, 1	! block 2
	li	t1, 2	! block 2
	mv	t0, s2	! block 2
	subi	sp, sp, 24	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, add_mod5.2543	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 24	! block 2
	mv	t1, t0	! block 2
	addi	t2, s1, 4	! block 2
	lw	t6, -16(sp)	! block 2
	mv	t0, s0	! block 2
	lw	s0, -12(sp)	! block 2
	lw	s1, -8(sp)	! block 2
	lw	s2, -4(sp)	! block 2
	lw	tmp, 0(t6)	! block 2
	jalr	zero, tmp, 0	! block 2
bge_else.11584:
	lw	s0, -12(sp)	! block 3
	lw	s1, -8(sp)	! block 3
	lw	s2, -4(sp)	! block 3
	ret
create_dirvec.2986:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	mv	s2, s0	! block 1
	lw	s0, 4(t6)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.6269	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	mv	s1, t0	! block 1
	lw	t0, 0(s0)	! block 1
	mv	t1, s1	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 8	! block 1
	sw	t0, 4(t1)	! block 1
	sw	s1, 0(t1)	! block 1
	mv	t0, t1	! block 1
	mv	s0, s2	! block 1
	lw	s1, -8(sp)	! block 1
	lw	s2, -4(sp)	! block 1
	ret
create_dirvec_elements.2988:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
	mv	s2, t1	! block 1
	mv	s0, t0	! block 1
	mv	s1, t6	! block 1
	lw	t6, 4(s1)	! block 1
	li	t0, 0	! block 1
	blt	s2, t0, bge_else.11585	
	subi	sp, sp, 16	! block 2
	sw	ra, 0(sp)	! block 2
	lw	tmp, 0(t6)	! block 2
	jalr	ra, tmp, 0	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 16	! block 2
	slli	t1, s2, 2	! block 2
	add	t1, s0, t1	! block 2
	sw	t0, 0(t1)	! block 2
	subi	t1, s2, 1	! block 2
	mv	t6, s1	! block 2
	mv	t0, s0	! block 2
	lw	s0, -12(sp)	! block 2
	lw	s1, -8(sp)	! block 2
	lw	s2, -4(sp)	! block 2
	lw	tmp, 0(t6)	! block 2
	jalr	zero, tmp, 0	! block 2
bge_else.11585:
	lw	s0, -12(sp)	! block 3
	lw	s1, -8(sp)	! block 3
	lw	s2, -4(sp)	! block 3
	ret
create_dirvecs.2991:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
	mv	s1, t0	! block 1
	mv	s0, t6	! block 1
	lw	s2, 12(s0)	! block 1
	lw	t0, 8(s0)	! block 1
	sw	t0, -16(sp)	! block 1
	lw	t6, 4(s0)	! block 1
	li	t0, 0	! block 1
	blt	s1, t0, bge_else.11586	
	li	t0, 120	! block 2
	sw	t0, -20(sp)	! block 2
	subi	sp, sp, 24	! block 2
	sw	ra, 0(sp)	! block 2
	lw	tmp, 0(t6)	! block 2
	jalr	ra, tmp, 0	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 24	! block 2
	mv	t1, t0	! block 2
	lw	t0, -20(sp)	! block 2
	subi	sp, sp, 24	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, min_caml_create_array	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 24	! block 2
	slli	t1, s1, 2	! block 2
	add	t1, s2, t1	! block 2
	sw	t0, 0(t1)	! block 2
	slli	t0, s1, 2	! block 2
	add	t0, s2, t0	! block 2
	lw	t0, 0(t0)	! block 2
	li	t1, 118	! block 2
	lw	t6, -16(sp)	! block 2
	subi	sp, sp, 24	! block 2
	sw	ra, 0(sp)	! block 2
	lw	tmp, 0(t6)	! block 2
	jalr	ra, tmp, 0	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 24	! block 2
	subi	t0, s1, 1	! block 2
	mv	t6, s0	! block 2
	lw	s0, -12(sp)	! block 2
	lw	s1, -8(sp)	! block 2
	lw	s2, -4(sp)	! block 2
	lw	tmp, 0(t6)	! block 2
	jalr	zero, tmp, 0	! block 2
bge_else.11586:
	lw	s0, -12(sp)	! block 3
	lw	s1, -8(sp)	! block 3
	lw	s2, -4(sp)	! block 3
	ret
init_dirvec_constants.2993:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
	mv	s2, t1	! block 1
	mv	s0, t0	! block 1
	mv	s1, t6	! block 1
	lw	t6, 4(s1)	! block 1
	li	t0, 0	! block 1
	blt	s2, t0, bge_else.11587	
	slli	t0, s2, 2	! block 2
	add	t0, s0, t0	! block 2
	lw	t0, 0(t0)	! block 2
	lw	t1, 4(t0)	! block 2
	lw	t0, 0(t0)	! block 2
	subi	sp, sp, 16	! block 2
	sw	ra, 0(sp)	! block 2
	lw	tmp, 0(t6)	! block 2
	jalr	ra, tmp, 0	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 16	! block 2
	subi	t1, s2, 1	! block 2
	mv	t6, s1	! block 2
	mv	t0, s0	! block 2
	lw	s0, -12(sp)	! block 2
	lw	s1, -8(sp)	! block 2
	lw	s2, -4(sp)	! block 2
	lw	tmp, 0(t6)	! block 2
	jalr	zero, tmp, 0	! block 2
bge_else.11587:
	lw	s0, -12(sp)	! block 3
	lw	s1, -8(sp)	! block 3
	lw	s2, -4(sp)	! block 3
	ret
init_vecset_constants.2996:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	mv	s2, t0	! block 1
	mv	s1, t6	! block 1
	lw	t6, 8(s1)	! block 1
	lw	t1, 4(s1)	! block 1
	li	t0, 0	! block 1
	blt	s2, t0, bge_else.11588	
	slli	t0, s2, 2	! block 2
	add	t0, t1, t0	! block 2
	lw	t0, 0(t0)	! block 2
	li	t1, 119	! block 2
	subi	sp, sp, 16	! block 2
	sw	ra, 0(sp)	! block 2
	lw	tmp, 0(t6)	! block 2
	jalr	ra, tmp, 0	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 16	! block 2
	subi	t0, s2, 1	! block 2
	mv	t6, s1	! block 2
	lw	s1, -8(sp)	! block 2
	lw	s2, -4(sp)	! block 2
	lw	tmp, 0(t6)	! block 2
	jalr	zero, tmp, 0	! block 2
bge_else.11588:
	lw	s1, -8(sp)	! block 3
	lw	s2, -4(sp)	! block 3
	ret
init_dirvecs.2998:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	lw	s1, 12(t6)	! block 1
	lw	t1, 8(t6)	! block 1
	lw	s2, 4(t6)	! block 1
	li	t0, 4	! block 1
	mv	t6, t1	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	li	t0, 9	! block 1
	li	t1, 0	! block 1
	mv	t6, s2	! block 1
	mv	t2, t1	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	li	t0, 4	! block 1
	mv	t6, s1	! block 1
	lw	s1, -8(sp)	! block 1
	lw	s2, -4(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	zero, tmp, 0	! block 1
add_reflection.3000:
	fsw	f15, -4(sp)	! block 1
	fsw	f14, -8(sp)	! block 1
	fsw	f13, -12(sp)	! block 1
	fsw	f12, -16(sp)	! block 1
	sw	s2, -20(sp)	! block 1
	sw	s1, -24(sp)	! block 1
	sw	s0, -28(sp)	! block 1
	fmv	f12, f3	! block 1
	fmv	f13, f2	! block 1
	fmv	f14, f1	! block 1
	fmv	f15, f0	! block 1
	mv	s1, t1	! block 1
	sw	t0, -32(sp)	! block 1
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
	lw	t1, 4(s0)	! block 1
	lw	t0, 0(s0)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, d_vec.2645	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	fmv	f0, f14	! block 1
	fmv	f1, f13	! block 1
	fmv	f2, f12	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, vecset.2546	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	lw	t1, 4(s0)	! block 1
	lw	t0, 0(s0)	! block 1
	mv	t6, s2	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 16	! block 1
	fsw	f15, 8(t0)	! block 1
	sw	s0, 4(t0)	! block 1
	sw	s1, 0(t0)	! block 1
	lw	t1, -32(sp)	! block 1
	slli	t2, t1, 2	! block 1
	lw	t1, -36(sp)	! block 1
	add	t1, t1, t2	! block 1
	sw	t0, 0(t1)	! block 1
	flw	f12, -16(sp)	! block 1
	flw	f13, -12(sp)	! block 1
	flw	f14, -8(sp)	! block 1
	flw	f15, -4(sp)	! block 1
	lw	s0, -28(sp)	! block 1
	lw	s1, -24(sp)	! block 1
	lw	s2, -20(sp)	! block 1
	ret
setup_rect_reflection.3007:
	fsw	f15, -4(sp)	! block 1
	fsw	f14, -8(sp)	! block 1
	fsw	f13, -12(sp)	! block 1
	fsw	f12, -16(sp)	! block 1
	sw	s2, -20(sp)	! block 1
	sw	s1, -24(sp)	! block 1
	sw	s0, -28(sp)	! block 1
	lw	t2, 12(t6)	! block 1
	sw	t2, -32(sp)	! block 1
	lw	s0, 8(t6)	! block 1
	lw	t2, 4(t6)	! block 1
	sw	t2, -36(sp)	! block 1
	slli	s2, t0, 2	! block 1
	lw	t0, -32(sp)	! block 1
	lw	s1, 0(t0)	! block 1
	la	tmp, l.6252	
	flw	f12, 0(tmp)	! block 1
	mv	t0, t1	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_diffuse.2608	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	fsub	f14, f12, f0	! block 1
	flw	f0, 0(s0)	! block 1
	fneg	f13, f0	! block 1
	flw	f0, 4(s0)	! block 1
	fneg	f12, f0	! block 1
	flw	f0, 8(s0)	! block 1
	fneg	f15, f0	! block 1
	addi	t1, s2, 1	! block 1
	flw	f1, 0(s0)	! block 1
	lw	t6, -36(sp)	! block 1
	mv	t0, s1	! block 1
	fmv	f0, f14	! block 1
	fmv	f2, f12	! block 1
	fmv	f3, f15	! block 1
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
	fmv	f0, f14	! block 1
	fmv	f1, f13	! block 1
	fmv	f3, f15	! block 1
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
	fmv	f0, f14	! block 1
	fmv	f1, f13	! block 1
	fmv	f2, f12	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	addi	t1, s1, 3	! block 1
	lw	t0, -32(sp)	! block 1
	sw	t1, 0(t0)	! block 1
	flw	f12, -16(sp)	! block 1
	flw	f13, -12(sp)	! block 1
	flw	f14, -8(sp)	! block 1
	flw	f15, -4(sp)	! block 1
	lw	s0, -28(sp)	! block 1
	lw	s1, -24(sp)	! block 1
	lw	s2, -20(sp)	! block 1
	ret
setup_surface_reflection.3010:
	fsw	f15, -4(sp)	! block 1
	fsw	f14, -8(sp)	! block 1
	fsw	f13, -12(sp)	! block 1
	fsw	f12, -16(sp)	! block 1
	fsw	f11, -20(sp)	! block 1
	sw	s2, -24(sp)	! block 1
	sw	s1, -28(sp)	! block 1
	sw	s0, -32(sp)	! block 1
	mv	s1, t1	! block 1
	lw	t1, 12(t6)	! block 1
	sw	t1, -36(sp)	! block 1
	lw	s2, 8(t6)	! block 1
	lw	t1, 4(t6)	! block 1
	sw	t1, -40(sp)	! block 1
	slli	t0, t0, 2	! block 1
	addi	t0, t0, 1	! block 1
	sw	t0, -44(sp)	! block 1
	lw	t0, -36(sp)	! block 1
	lw	s0, 0(t0)	! block 1
	la	tmp, l.6252	
	flw	f11, 0(tmp)	! block 1
	mv	t0, s1	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_diffuse.2608	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	fsub	f13, f11, f0	! block 1
	mv	t0, s1	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_abc.2600	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	mv	t1, t0	! block 1
	mv	t0, s2	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, veciprod.2562	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	fmv	f15, f0	! block 1
	la	tmp, l.6253	
	flw	f11, 0(tmp)	! block 1
	mv	t0, s1	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_a.2594	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	fmul	f0, f11, f0	! block 1
	fmul	f0, f0, f15	! block 1
	flw	f1, 0(s2)	! block 1
	fsub	f12, f0, f1	! block 1
	la	tmp, l.6253	
	flw	f11, 0(tmp)	! block 1
	mv	t0, s1	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_b.2596	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	fmul	f0, f11, f0	! block 1
	fmul	f0, f0, f15	! block 1
	flw	f1, 4(s2)	! block 1
	fsub	f11, f0, f1	! block 1
	la	tmp, l.6253	
	flw	f14, 0(tmp)	! block 1
	mv	t0, s1	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_c.2598	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	fmul	f0, f14, f0	! block 1
	fmul	f0, f0, f15	! block 1
	flw	f1, 8(s2)	! block 1
	fsub	f3, f0, f1	! block 1
	lw	t6, -40(sp)	! block 1
	mv	t0, s0	! block 1
	lw	t1, -44(sp)	! block 1
	fmv	f0, f13	! block 1
	fmv	f1, f12	! block 1
	fmv	f2, f11	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	addi	t1, s0, 1	! block 1
	lw	t0, -36(sp)	! block 1
	sw	t1, 0(t0)	! block 1
	flw	f11, -20(sp)	! block 1
	flw	f12, -16(sp)	! block 1
	flw	f13, -12(sp)	! block 1
	flw	f14, -8(sp)	! block 1
	flw	f15, -4(sp)	! block 1
	lw	s0, -32(sp)	! block 1
	lw	s1, -28(sp)	! block 1
	lw	s2, -24(sp)	! block 1
	ret
setup_reflections.3013:
	sw	s2, -4(sp)	! block 1
	sw	t0, -8(sp)	! block 1
	lw	t0, 12(t6)	! block 1
	sw	t0, -12(sp)	! block 1
	lw	t0, 8(t6)	! block 1
	sw	t0, -16(sp)	! block 1
	lw	t2, 4(t6)	! block 1
	li	t1, 0	! block 1
	lw	t0, -8(sp)	! block 1
	blt	t0, t1, bge_else.11589	
	lw	t0, -8(sp)	! block 2
	slli	t0, t0, 2	! block 2
	add	t0, t2, t0	! block 2
	lw	s2, 0(t0)	! block 2
	mv	t0, s2	! block 2
	subi	sp, sp, 24	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, o_reflectiontype.2588	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 24	! block 2
	li	t1, 2	! block 2
	bne	t0, t1, beq_else.11590	
	mv	t0, s2	! block 4
	subi	sp, sp, 24	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, o_diffuse.2608	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 24	! block 4
	la	tmp, l.6252	
	flw	f1, 0(tmp)	! block 4
	fless	t0, f0, f1	! block 4
	li	t1, 0	! block 4
	bne	t0, t1, beq_else.11591	
	lw	s2, -4(sp)	! block 6
	ret
beq_else.11591:
	mv	t0, s2	! block 7
	subi	sp, sp, 24	! block 7
	sw	ra, 0(sp)	! block 7
	jal	ra, o_form.2586	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 24	! block 7
	li	t1, 1	! block 7
	bne	t0, t1, beq_else.11592	
	lw	t6, -16(sp)	! block 8
	lw	t0, -8(sp)	! block 8
	mv	t1, s2	! block 8
	lw	s2, -4(sp)	! block 8
	lw	tmp, 0(t6)	! block 8
	jalr	zero, tmp, 0	! block 8
beq_else.11592:
	li	t1, 2	! block 9
	bne	t0, t1, beq_else.11593	
	lw	t6, -12(sp)	! block 10
	lw	t0, -8(sp)	! block 10
	mv	t1, s2	! block 10
	lw	s2, -4(sp)	! block 10
	lw	tmp, 0(t6)	! block 10
	jalr	zero, tmp, 0	! block 10
beq_else.11593:
	lw	s2, -4(sp)	! block 11
	ret
beq_else.11590:
	lw	s2, -4(sp)	! block 5
	ret
bge_else.11589:
	lw	s2, -4(sp)	! block 3
	ret
rt.3015:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
	mv	s0, t2	! block 1
	lw	t2, 60(t6)	! block 1
	sw	t2, -16(sp)	! block 1
	lw	s2, 56(t6)	! block 1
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
	lw	t3, 12(t6)	! block 1
	lw	s1, 8(t6)	! block 1
	lw	t5, 4(t6)	! block 1
	sw	t5, -52(sp)	! block 1
	sw	t0, 0(t2)	! block 1
	sw	t1, 4(t2)	! block 1
	li	t2, 1	! block 1
	sra	t2, t0, t2	! block 1
	sw	t2, 0(t3)	! block 1
	li	t2, 1	! block 1
	sra	t1, t1, t2	! block 1
	sw	t1, 4(t3)	! block 1
	la	tmp, l.6929	
	flw	f0, 0(tmp)	! block 1
	itof	f1, t0	! block 1
	finv	f1, f1	! block 1
	fmul	f0, f0, f1	! block 1
	fsw	f0, 0(t4)	! block 1
	mv	t6, s1	! block 1
	subi	sp, sp, 56	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 56	! block 1
	sw	t0, -56(sp)	! block 1
	mv	t6, s1	! block 1
	subi	sp, sp, 64	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 64	! block 1
	sw	t0, -60(sp)	! block 1
	mv	t6, s1	! block 1
	subi	sp, sp, 64	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 64	! block 1
	mv	s1, t0	! block 1
	lw	t6, -32(sp)	! block 1
	subi	sp, sp, 64	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 64	! block 1
	lw	t6, -16(sp)	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 64	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 64	! block 1
	lw	t6, -48(sp)	! block 1
	subi	sp, sp, 64	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 64	! block 1
	mv	t0, s2	! block 1
	lw	t1, -52(sp)	! block 1
	subi	sp, sp, 64	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, d_vec.2645	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 64	! block 1
	lw	t1, -44(sp)	! block 1
	subi	sp, sp, 64	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, veccpy.2556	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 64	! block 1
	lw	t6, -24(sp)	! block 1
	mv	t0, s2	! block 1
	lw	t1, -52(sp)	! block 1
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
	li	t1, 0	! block 1
	lw	t6, -36(sp)	! block 1
	lw	t0, -60(sp)	! block 1
	mv	t2, t1	! block 1
	subi	sp, sp, 64	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 64	! block 1
	li	t0, 0	! block 1
	li	t4, 2	! block 1
	lw	t6, -28(sp)	! block 1
	lw	t1, -56(sp)	! block 1
	lw	t2, -60(sp)	! block 1
	mv	t3, s1	! block 1
	mv	t5, s0	! block 1
	lw	s0, -12(sp)	! block 1
	lw	s1, -8(sp)	! block 1
	lw	s2, -4(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	zero, tmp, 0	! block 1
_min_caml_start: # main entry point
	subi sp, sp, 4
	sw ra, 0(sp)
#	main program starts
	la	tmp, l.6933	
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
	li	t1, 0	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	sw	t0, -12(sp)	! block 1
	li	t0, 0	! block 1
	la	tmp, l.6269	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	li	t2, 60	! block 1
	li	t3, 0	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 48	! block 1
	sw	t0, 40(t1)	! block 1
	sw	t0, 36(t1)	! block 1
	sw	t0, 32(t1)	! block 1
	sw	t0, 28(t1)	! block 1
	sw	t3, 24(t1)	! block 1
	sw	t0, 20(t1)	! block 1
	sw	t0, 16(t1)	! block 1
	sw	t3, 12(t1)	! block 1
	sw	t3, 8(t1)	! block 1
	sw	t3, 4(t1)	! block 1
	sw	t3, 0(t1)	! block 1
	mv	t0, t2	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	mv	s0, t0	! block 1
	li	t0, 3	! block 1
	la	tmp, l.6269	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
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
	li	t0, 1	! block 1
	la	tmp, l.6731	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	sw	t0, -28(sp)	! block 1
	li	s1, 50	! block 1
	li	t0, 1	! block 1
	li	t1, -1	! block 1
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
	sw	t0, -32(sp)	! block 1
	li	s1, 1	! block 1
	lw	t0, -32(sp)	! block 1
	lw	t1, 0(t0)	! block 1
	mv	t0, s1	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	mv	t1, t0	! block 1
	mv	t0, s1	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	sw	t0, -36(sp)	! block 1
	li	t0, 1	! block 1
	la	tmp, l.6269	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	mv	s1, t0	! block 1
	li	t0, 1	! block 1
	li	t1, 0	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	sw	t0, -40(sp)	! block 1
	li	t0, 1	! block 1
	la	tmp, l.6664	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	sw	t0, -44(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.6269	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	sw	t0, -48(sp)	! block 1
	li	t0, 1	! block 1
	li	t1, 0	! block 1
	subi	sp, sp, 56	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 56	! block 1
	sw	t0, -52(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.6269	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 56	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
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
	li	t0, 2	! block 1
	li	t1, 0	! block 1
	subi	sp, sp, 72	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 72	! block 1
	sw	t0, -72(sp)	! block 1
	li	t0, 2	! block 1
	li	t1, 0	! block 1
	subi	sp, sp, 80	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 80	! block 1
	sw	t0, -76(sp)	! block 1
	li	t0, 1	! block 1
	la	tmp, l.6269	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 80	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 80	! block 1
	sw	t0, -80(sp)	! block 1
	li	t0, 3	! block 1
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
	li	t0, 0	! block 1
	la	tmp, l.6269	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 112	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 112	! block 1
	mv	s2, t0	! block 1
	li	t0, 0	! block 1
	mv	t1, s2	! block 1
	subi	sp, sp, 112	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 112	! block 1
	li	t2, 0	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 8	! block 1
	sw	t0, 4(t1)	! block 1
	sw	s2, 0(t1)	! block 1
	mv	t0, t2	! block 1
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
	sw	t0, -108(sp)	! block 1
	li	t0, 0	! block 1
	la	tmp, l.6269	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 112	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 112	! block 1
	mv	s2, t0	! block 1
	li	t0, 3	! block 1
	la	tmp, l.6269	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 112	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 112	! block 1
	sw	t0, -112(sp)	! block 1
	li	t0, 60	! block 1
	mv	t1, s2	! block 1
	subi	sp, sp, 120	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 120	! block 1
	sw	t0, -116(sp)	! block 1
	li	t0, 0	! block 1
	la	tmp, l.6269	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 120	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 120	! block 1
	mv	s2, t0	! block 1
	li	t0, 0	! block 1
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
	li	t3, 0	! block 1
	la	tmp, l.6269	
	flw	f0, 0(tmp)	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 16	! block 1
	fsw	f0, 8(t1)	! block 1
	sw	t2, 4(t1)	! block 1
	sw	t3, 0(t1)	! block 1
	subi	sp, sp, 120	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 120	! block 1
	sw	t0, -120(sp)	! block 1
	li	t0, 1	! block 1
	li	t1, 0	! block 1
	subi	sp, sp, 128	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 128	! block 1
	sw	t0, -124(sp)	! block 1
	mv	t3, hp	! block 1
	addi	hp, hp, 32	! block 1
	la	t0, read_screen_settings.2657	
	sw	t0, 0(t3)	! block 1
	lw	t0, -20(sp)	! block 1
	sw	t0, 28(t3)	! block 1
	lw	t0, -4(sp)	! block 1
	sw	t0, 24(t3)	! block 1
	lw	t0, -100(sp)	! block 1
	sw	t0, 20(t3)	! block 1
	lw	t0, -96(sp)	! block 1
	sw	t0, 16(t3)	! block 1
	lw	t0, -92(sp)	! block 1
	sw	t0, 12(t3)	! block 1
	lw	t0, -16(sp)	! block 1
	sw	t0, 8(t3)	! block 1
	lw	t0, -8(sp)	! block 1
	sw	t0, 4(t3)	! block 1
	mv	t2, hp	! block 1
	addi	hp, hp, 24	! block 1
	la	t0, read_light.2659	
	sw	t0, 0(t2)	! block 1
	lw	t0, -4(sp)	! block 1
	sw	t0, 16(t2)	! block 1
	lw	t0, -24(sp)	! block 1
	sw	t0, 12(t2)	! block 1
	lw	t0, -8(sp)	! block 1
	sw	t0, 8(t2)	! block 1
	lw	t0, -28(sp)	! block 1
	sw	t0, 4(t2)	! block 1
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
	la	t4, read_nth_object.2664	
	sw	t4, 0(t1)	! block 1
	sw	t0, 8(t1)	! block 1
	sw	s0, 4(t1)	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t4, read_object.2666	
	sw	t4, 0(t0)	! block 1
	sw	t1, 8(t0)	! block 1
	lw	t1, -12(sp)	! block 1
	sw	t1, 4(t0)	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t4, read_all_object.2668	
	sw	t4, 0(t1)	! block 1
	sw	t0, 4(t1)	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t4, read_and_network.2674	
	sw	t4, 0(t0)	! block 1
	lw	t4, -32(sp)	! block 1
	sw	t4, 4(t0)	! block 1
	sw	hp, -128(sp)	! block 1
	addi	hp, hp, 24	! block 1
	la	t5, read_parameter.2676	
	lw	t4, -128(sp)	! block 1
	sw	t5, 0(t4)	! block 1
	lw	t4, -128(sp)	! block 1
	sw	t3, 20(t4)	! block 1
	lw	t3, -128(sp)	! block 1
	sw	t2, 16(t3)	! block 1
	lw	t2, -128(sp)	! block 1
	sw	t0, 12(t2)	! block 1
	lw	t0, -128(sp)	! block 1
	sw	t1, 8(t0)	! block 1
	lw	t1, -128(sp)	! block 1
	lw	t0, -36(sp)	! block 1
	sw	t0, 4(t1)	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t1, solver_rect_surface.2678	
	sw	t1, 0(t0)	! block 1
	sw	s1, 4(t0)	! block 1
	mv	t2, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t1, solver_rect.2687	
	sw	t1, 0(t2)	! block 1
	sw	t0, 4(t2)	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t0, solver_surface.2693	
	sw	t0, 0(t1)	! block 1
	sw	s1, 4(t1)	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t3, solver_second.2712	
	sw	t3, 0(t0)	! block 1
	sw	s1, 4(t0)	! block 1
	mv	t4, hp	! block 1
	addi	hp, hp, 24	! block 1
	la	t3, solver.2718	
	sw	t3, 0(t4)	! block 1
	sw	t1, 16(t4)	! block 1
	sw	t0, 12(t4)	! block 1
	sw	t2, 8(t4)	! block 1
	sw	s0, 4(t4)	! block 1
	mv	t3, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t0, solver_rect_fast.2722	
	sw	t0, 0(t3)	! block 1
	sw	s1, 4(t3)	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t0, solver_surface_fast.2729	
	sw	t0, 0(t1)	! block 1
	sw	s1, 4(t1)	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t2, solver_second_fast.2735	
	sw	t2, 0(t0)	! block 1
	sw	s1, 4(t0)	! block 1
	mv	t5, hp	! block 1
	addi	hp, hp, 24	! block 1
	la	t2, solver_fast.2741	
	sw	t2, 0(t5)	! block 1
	sw	t1, 16(t5)	! block 1
	sw	t0, 12(t5)	! block 1
	sw	t3, 8(t5)	! block 1
	sw	s0, 4(t5)	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t0, solver_surface_fast2.2745	
	sw	t0, 0(t1)	! block 1
	sw	s1, 4(t1)	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t2, solver_second_fast2.2752	
	sw	t2, 0(t0)	! block 1
	sw	s1, 4(t0)	! block 1
	mv	t2, hp	! block 1
	addi	hp, hp, 24	! block 1
	la	t6, solver_fast2.2759	
	sw	t6, 0(t2)	! block 1
	sw	t1, 16(t2)	! block 1
	sw	t0, 12(t2)	! block 1
	sw	t3, 8(t2)	! block 1
	sw	s0, 4(t2)	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t1, iter_setup_dirvec_constants.2771	
	sw	t1, 0(t0)	! block 1
	sw	s0, 4(t0)	! block 1
	sw	hp, -132(sp)	! block 1
	addi	hp, hp, 16	! block 1
	la	t3, setup_dirvec_constants.2774	
	lw	t1, -132(sp)	! block 1
	sw	t3, 0(t1)	! block 1
	lw	t3, -132(sp)	! block 1
	lw	t1, -12(sp)	! block 1
	sw	t1, 8(t3)	! block 1
	lw	t1, -132(sp)	! block 1
	sw	t0, 4(t1)	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t1, setup_startp_constants.2776	
	sw	t1, 0(t0)	! block 1
	sw	s0, 4(t0)	! block 1
	sw	hp, -136(sp)	! block 1
	addi	hp, hp, 16	! block 1
	la	t3, setup_startp.2779	
	lw	t1, -136(sp)	! block 1
	sw	t3, 0(t1)	! block 1
	lw	t1, -88(sp)	! block 1
	lw	t3, -136(sp)	! block 1
	sw	t1, 12(t3)	! block 1
	lw	t1, -136(sp)	! block 1
	sw	t0, 8(t1)	! block 1
	lw	t0, -12(sp)	! block 1
	lw	t1, -136(sp)	! block 1
	sw	t0, 4(t1)	! block 1
	mv	t3, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t0, check_all_inside.2801	
	sw	t0, 0(t3)	! block 1
	sw	s0, 4(t3)	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 40	! block 1
	la	t0, shadow_check_and_group.2807	
	sw	t0, 0(t1)	! block 1
	lw	t0, -112(sp)	! block 1
	sw	t0, 32(t1)	! block 1
	sw	t5, 28(t1)	! block 1
	sw	s1, 24(t1)	! block 1
	sw	s0, 20(t1)	! block 1
	lw	t0, -24(sp)	! block 1
	sw	t0, 16(t1)	! block 1
	lw	t0, -48(sp)	! block 1
	sw	t0, 12(t1)	! block 1
	lw	t0, -116(sp)	! block 1
	sw	t0, 8(t1)	! block 1
	sw	t3, 4(t1)	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t6, shadow_check_one_or_group.2810	
	sw	t6, 0(t0)	! block 1
	sw	t1, 8(t0)	! block 1
	lw	t1, -32(sp)	! block 1
	sw	t1, 4(t0)	! block 1
	mv	t6, hp	! block 1
	addi	hp, hp, 32	! block 1
	la	t1, shadow_check_one_or_matrix.2813	
	sw	t1, 0(t6)	! block 1
	lw	t1, -112(sp)	! block 1
	sw	t1, 24(t6)	! block 1
	sw	t5, 20(t6)	! block 1
	sw	s1, 16(t6)	! block 1
	sw	t0, 12(t6)	! block 1
	lw	t0, -48(sp)	! block 1
	sw	t0, 8(t6)	! block 1
	lw	t0, -116(sp)	! block 1
	sw	t0, 4(t6)	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 40	! block 1
	la	t1, solve_each_element.2816	
	sw	t1, 0(t0)	! block 1
	lw	t1, -44(sp)	! block 1
	sw	t1, 36(t0)	! block 1
	lw	t1, -84(sp)	! block 1
	sw	t1, 32(t0)	! block 1
	sw	s1, 28(t0)	! block 1
	sw	t4, 24(t0)	! block 1
	sw	s0, 20(t0)	! block 1
	lw	t1, -40(sp)	! block 1
	sw	t1, 16(t0)	! block 1
	lw	t1, -48(sp)	! block 1
	sw	t1, 12(t0)	! block 1
	lw	t1, -52(sp)	! block 1
	sw	t1, 8(t0)	! block 1
	sw	t3, 4(t0)	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t5, solve_one_or_network.2820	
	sw	t5, 0(t1)	! block 1
	sw	t0, 8(t1)	! block 1
	lw	t0, -32(sp)	! block 1
	sw	t0, 4(t1)	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 24	! block 1
	la	t5, trace_or_matrix.2824	
	sw	t5, 0(t0)	! block 1
	lw	t5, -44(sp)	! block 1
	sw	t5, 20(t0)	! block 1
	lw	t5, -84(sp)	! block 1
	sw	t5, 16(t0)	! block 1
	sw	s1, 12(t0)	! block 1
	sw	t4, 8(t0)	! block 1
	sw	t1, 4(t0)	! block 1
	mv	s2, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t1, judge_intersection.2828	
	sw	t1, 0(s2)	! block 1
	sw	t0, 12(s2)	! block 1
	lw	t0, -44(sp)	! block 1
	sw	t0, 8(s2)	! block 1
	lw	t0, -36(sp)	! block 1
	sw	t0, 4(s2)	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 40	! block 1
	la	t1, solve_each_element_fast.2830	
	sw	t1, 0(t0)	! block 1
	lw	t1, -44(sp)	! block 1
	sw	t1, 36(t0)	! block 1
	lw	t1, -88(sp)	! block 1
	sw	t1, 32(t0)	! block 1
	sw	t2, 28(t0)	! block 1
	sw	s1, 24(t0)	! block 1
	sw	s0, 20(t0)	! block 1
	lw	t1, -40(sp)	! block 1
	sw	t1, 16(t0)	! block 1
	lw	t1, -48(sp)	! block 1
	sw	t1, 12(t0)	! block 1
	lw	t1, -52(sp)	! block 1
	sw	t1, 8(t0)	! block 1
	sw	t3, 4(t0)	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t3, solve_one_or_network_fast.2834	
	sw	t3, 0(t1)	! block 1
	sw	t0, 8(t1)	! block 1
	lw	t0, -32(sp)	! block 1
	sw	t0, 4(t1)	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 24	! block 1
	la	t3, trace_or_matrix_fast.2838	
	sw	t3, 0(t0)	! block 1
	lw	t3, -44(sp)	! block 1
	sw	t3, 16(t0)	! block 1
	sw	t2, 12(t0)	! block 1
	sw	s1, 8(t0)	! block 1
	sw	t1, 4(t0)	! block 1
	mv	t2, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t1, judge_intersection_fast.2842	
	sw	t1, 0(t2)	! block 1
	sw	t0, 12(t2)	! block 1
	lw	t0, -44(sp)	! block 1
	sw	t0, 8(t2)	! block 1
	lw	t0, -36(sp)	! block 1
	sw	t0, 4(t2)	! block 1
	mv	t4, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t0, get_nvector_rect.2844	
	sw	t0, 0(t4)	! block 1
	lw	t0, -56(sp)	! block 1
	sw	t0, 8(t4)	! block 1
	lw	t0, -40(sp)	! block 1
	sw	t0, 4(t4)	! block 1
	mv	t3, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t0, get_nvector_plane.2846	
	sw	t0, 0(t3)	! block 1
	lw	t0, -56(sp)	! block 1
	sw	t0, 4(t3)	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t1, get_nvector_second.2848	
	sw	t1, 0(t0)	! block 1
	lw	t1, -56(sp)	! block 1
	sw	t1, 8(t0)	! block 1
	lw	t1, -48(sp)	! block 1
	sw	t1, 4(t0)	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t5, get_nvector.2850	
	sw	t5, 0(t1)	! block 1
	sw	t0, 12(t1)	! block 1
	sw	t4, 8(t1)	! block 1
	sw	t3, 4(t1)	! block 1
	mv	s1, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t0, utexture.2853	
	sw	t0, 0(s1)	! block 1
	lw	t0, -60(sp)	! block 1
	sw	t0, 12(s1)	! block 1
	lw	t0, -4(sp)	! block 1
	sw	t0, 8(s1)	! block 1
	lw	t0, -8(sp)	! block 1
	sw	t0, 4(s1)	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t3, add_light.2856	
	sw	t3, 0(t0)	! block 1
	lw	t3, -60(sp)	! block 1
	sw	t3, 8(t0)	! block 1
	lw	t3, -68(sp)	! block 1
	sw	t3, 4(t0)	! block 1
	mv	t5, hp	! block 1
	addi	hp, hp, 40	! block 1
	la	t3, trace_reflections.2860	
	sw	t3, 0(t5)	! block 1
	sw	t6, 32(t5)	! block 1
	lw	t3, -120(sp)	! block 1
	sw	t3, 28(t5)	! block 1
	lw	t3, -36(sp)	! block 1
	sw	t3, 24(t5)	! block 1
	lw	t3, -56(sp)	! block 1
	sw	t3, 20(t5)	! block 1
	sw	t2, 16(t5)	! block 1
	lw	t3, -40(sp)	! block 1
	sw	t3, 12(t5)	! block 1
	lw	t3, -52(sp)	! block 1
	sw	t3, 8(t5)	! block 1
	sw	t0, 4(t5)	! block 1
	mv	t4, hp	! block 1
	addi	hp, hp, 88	! block 1
	la	t3, trace_ray.2865	
	sw	t3, -140(sp)	! block 1
	lw	t3, -140(sp)	! block 1
	sw	t3, 0(t4)	! block 1
	sw	s1, 80(t4)	! block 1
	sw	t5, 76(t4)	! block 1
	lw	t3, -44(sp)	! block 1
	sw	t3, 72(t4)	! block 1
	lw	t3, -60(sp)	! block 1
	sw	t3, 68(t4)	! block 1
	lw	t3, -84(sp)	! block 1
	sw	t3, 64(t4)	! block 1
	sw	t6, 60(t4)	! block 1
	lw	t3, -136(sp)	! block 1
	sw	t3, 56(t4)	! block 1
	lw	t3, -68(sp)	! block 1
	sw	t3, 52(t4)	! block 1
	lw	t3, -36(sp)	! block 1
	sw	t3, 48(t4)	! block 1
	sw	s0, 44(t4)	! block 1
	lw	t3, -56(sp)	! block 1
	sw	t3, 40(t4)	! block 1
	lw	t3, -124(sp)	! block 1
	sw	t3, 36(t4)	! block 1
	lw	t3, -24(sp)	! block 1
	sw	t3, 32(t4)	! block 1
	sw	s2, 28(t4)	! block 1
	lw	t3, -40(sp)	! block 1
	sw	t3, 24(t4)	! block 1
	lw	t3, -48(sp)	! block 1
	sw	t3, 20(t4)	! block 1
	lw	t3, -52(sp)	! block 1
	sw	t3, 16(t4)	! block 1
	sw	t1, 12(t4)	! block 1
	lw	t3, -28(sp)	! block 1
	sw	t3, 8(t4)	! block 1
	sw	t0, 4(t4)	! block 1
	mv	t3, hp	! block 1
	addi	hp, hp, 56	! block 1
	la	t0, trace_diffuse_ray.2871	
	sw	t0, 0(t3)	! block 1
	sw	s1, 48(t3)	! block 1
	lw	t0, -60(sp)	! block 1
	sw	t0, 44(t3)	! block 1
	sw	t6, 40(t3)	! block 1
	lw	t0, -36(sp)	! block 1
	sw	t0, 36(t3)	! block 1
	sw	s0, 32(t3)	! block 1
	lw	t0, -56(sp)	! block 1
	sw	t0, 28(t3)	! block 1
	lw	t0, -24(sp)	! block 1
	sw	t0, 24(t3)	! block 1
	sw	t2, 20(t3)	! block 1
	lw	t0, -48(sp)	! block 1
	sw	t0, 16(t3)	! block 1
	lw	t0, -52(sp)	! block 1
	sw	t0, 12(t3)	! block 1
	sw	t1, 8(t3)	! block 1
	lw	t0, -64(sp)	! block 1
	sw	t0, 4(t3)	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t1, iter_trace_diffuse_rays.2874	
	sw	t1, 0(t0)	! block 1
	sw	t3, 4(t0)	! block 1
	mv	s1, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t1, trace_diffuse_rays.2879	
	sw	t1, 0(s1)	! block 1
	lw	t1, -136(sp)	! block 1
	sw	t1, 8(s1)	! block 1
	sw	t0, 4(s1)	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t1, trace_diffuse_ray_80percent.2883	
	sw	t1, 0(t0)	! block 1
	sw	s1, 8(t0)	! block 1
	lw	t1, -108(sp)	! block 1
	sw	t1, 4(t0)	! block 1
	mv	t2, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t1, calc_diffuse_using_1point.2887	
	sw	t1, 0(t2)	! block 1
	sw	t0, 12(t2)	! block 1
	lw	t0, -68(sp)	! block 1
	sw	t0, 8(t2)	! block 1
	lw	t0, -64(sp)	! block 1
	sw	t0, 4(t2)	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t1, calc_diffuse_using_5points.2890	
	sw	t1, 0(t0)	! block 1
	lw	t1, -68(sp)	! block 1
	sw	t1, 8(t0)	! block 1
	lw	t1, -64(sp)	! block 1
	sw	t1, 4(t0)	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t3, do_without_neighbors.2896	
	sw	t3, 0(t1)	! block 1
	sw	t2, 4(t1)	! block 1
	mv	t2, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t3, neighbors_exist.2899	
	sw	t3, 0(t2)	! block 1
	lw	t3, -72(sp)	! block 1
	sw	t3, 4(t2)	! block 1
	mv	t3, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t5, try_exploit_neighbors.2912	
	sw	t5, 0(t3)	! block 1
	sw	t1, 8(t3)	! block 1
	sw	t0, 4(t3)	! block 1
	sw	hp, -144(sp)	! block 1
	addi	hp, hp, 8	! block 1
	la	t5, write_ppm_header.2919	
	lw	t0, -144(sp)	! block 1
	sw	t5, 0(t0)	! block 1
	lw	t5, -144(sp)	! block 1
	lw	t0, -72(sp)	! block 1
	sw	t0, 4(t5)	! block 1
	mv	t5, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t0, write_rgb.2925	
	sw	t0, 0(t5)	! block 1
	lw	t0, -68(sp)	! block 1
	sw	t0, 4(t5)	! block 1
	mv	t6, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t0, pretrace_diffuse_rays.2927	
	sw	t0, 0(t6)	! block 1
	sw	s1, 12(t6)	! block 1
	lw	t0, -108(sp)	! block 1
	sw	t0, 8(t6)	! block 1
	lw	t0, -64(sp)	! block 1
	sw	t0, 4(t6)	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 40	! block 1
	la	s1, pretrace_pixels.2930	
	sw	s1, 0(t0)	! block 1
	lw	s1, -20(sp)	! block 1
	sw	s1, 36(t0)	! block 1
	sw	t4, 32(t0)	! block 1
	lw	t4, -84(sp)	! block 1
	sw	t4, 28(t0)	! block 1
	lw	t4, -92(sp)	! block 1
	sw	t4, 24(t0)	! block 1
	lw	t4, -80(sp)	! block 1
	sw	t4, 20(t0)	! block 1
	lw	t4, -68(sp)	! block 1
	sw	t4, 16(t0)	! block 1
	lw	t4, -104(sp)	! block 1
	sw	t4, 12(t0)	! block 1
	sw	t6, 8(t0)	! block 1
	lw	t4, -76(sp)	! block 1
	sw	t4, 4(t0)	! block 1
	mv	t6, hp	! block 1
	addi	hp, hp, 32	! block 1
	la	t4, pretrace_line.2937	
	sw	t4, 0(t6)	! block 1
	lw	t4, -100(sp)	! block 1
	sw	t4, 24(t6)	! block 1
	lw	t4, -96(sp)	! block 1
	sw	t4, 20(t6)	! block 1
	lw	t4, -80(sp)	! block 1
	sw	t4, 16(t6)	! block 1
	sw	t0, 12(t6)	! block 1
	lw	t0, -72(sp)	! block 1
	sw	t0, 8(t6)	! block 1
	lw	t0, -76(sp)	! block 1
	sw	t0, 4(t6)	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 32	! block 1
	la	t4, scan_pixel.2941	
	sw	t4, 0(t0)	! block 1
	sw	t5, 24(t0)	! block 1
	sw	t3, 20(t0)	! block 1
	lw	t3, -68(sp)	! block 1
	sw	t3, 16(t0)	! block 1
	sw	t2, 12(t0)	! block 1
	lw	t2, -72(sp)	! block 1
	sw	t2, 8(t0)	! block 1
	sw	t1, 4(t0)	! block 1
	mv	s1, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t1, scan_line.2948	
	sw	t1, 0(s1)	! block 1
	sw	t0, 12(s1)	! block 1
	sw	t6, 8(s1)	! block 1
	lw	t0, -72(sp)	! block 1
	sw	t0, 4(s1)	! block 1
	mv	t3, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t0, create_pixelline.2962	
	sw	t0, 0(t3)	! block 1
	lw	t0, -72(sp)	! block 1
	sw	t0, 4(t3)	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t1, tan.2964	
	sw	t1, 0(t0)	! block 1
	lw	t1, -4(sp)	! block 1
	sw	t1, 8(t0)	! block 1
	lw	t1, -8(sp)	! block 1
	sw	t1, 4(t0)	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t2, adjust_position.2966	
	sw	t2, 0(t1)	! block 1
	sw	t0, 4(t1)	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t2, calc_dirvec.2969	
	sw	t2, 0(t0)	! block 1
	lw	t2, -108(sp)	! block 1
	sw	t2, 8(t0)	! block 1
	sw	t1, 4(t0)	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t2, calc_dirvecs.2977	
	sw	t2, 0(t1)	! block 1
	sw	t0, 4(t1)	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t2, calc_dirvec_rows.2982	
	sw	t2, 0(t0)	! block 1
	sw	t1, 4(t0)	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t2, create_dirvec.2986	
	sw	t2, 0(t1)	! block 1
	lw	t2, -12(sp)	! block 1
	sw	t2, 4(t1)	! block 1
	mv	t4, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t2, create_dirvec_elements.2988	
	sw	t2, 0(t4)	! block 1
	sw	t1, 4(t4)	! block 1
	mv	t2, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t5, create_dirvecs.2991	
	sw	t5, 0(t2)	! block 1
	lw	t5, -108(sp)	! block 1
	sw	t5, 12(t2)	! block 1
	sw	t4, 8(t2)	! block 1
	sw	t1, 4(t2)	! block 1
	mv	t4, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t5, init_dirvec_constants.2993	
	sw	t5, 0(t4)	! block 1
	lw	t5, -132(sp)	! block 1
	sw	t5, 4(t4)	! block 1
	mv	t5, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	s2, init_vecset_constants.2996	
	sw	s2, 0(t5)	! block 1
	sw	t4, 8(t5)	! block 1
	lw	t4, -108(sp)	! block 1
	sw	t4, 4(t5)	! block 1
	mv	t4, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	s2, init_dirvecs.2998	
	sw	s2, 0(t4)	! block 1
	sw	t5, 12(t4)	! block 1
	sw	t2, 8(t4)	! block 1
	sw	t0, 4(t4)	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t2, add_reflection.3000	
	sw	t2, 0(t0)	! block 1
	lw	t2, -132(sp)	! block 1
	sw	t2, 12(t0)	! block 1
	lw	t2, -120(sp)	! block 1
	sw	t2, 8(t0)	! block 1
	sw	t1, 4(t0)	! block 1
	mv	t2, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t1, setup_rect_reflection.3007	
	sw	t1, 0(t2)	! block 1
	lw	t1, -124(sp)	! block 1
	sw	t1, 12(t2)	! block 1
	lw	t1, -24(sp)	! block 1
	sw	t1, 8(t2)	! block 1
	sw	t0, 4(t2)	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t5, setup_surface_reflection.3010	
	sw	t5, 0(t1)	! block 1
	lw	t5, -124(sp)	! block 1
	sw	t5, 12(t1)	! block 1
	lw	t5, -24(sp)	! block 1
	sw	t5, 8(t1)	! block 1
	sw	t0, 4(t1)	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t5, setup_reflections.3013	
	sw	t5, 0(t0)	! block 1
	sw	t1, 12(t0)	! block 1
	sw	t2, 8(t0)	! block 1
	sw	s0, 4(t0)	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 64	! block 1
	la	t2, rt.3015	
	sw	t2, 0(t1)	! block 1
	lw	t2, -144(sp)	! block 1
	sw	t2, 60(t1)	! block 1
	lw	t2, -112(sp)	! block 1
	sw	t2, 56(t1)	! block 1
	sw	t0, 52(t1)	! block 1
	lw	t0, -132(sp)	! block 1
	sw	t0, 48(t1)	! block 1
	lw	t0, -80(sp)	! block 1
	sw	t0, 44(t1)	! block 1
	sw	s1, 40(t1)	! block 1
	lw	t0, -128(sp)	! block 1
	sw	t0, 36(t1)	! block 1
	sw	t6, 32(t1)	! block 1
	lw	t0, -12(sp)	! block 1
	sw	t0, 28(t1)	! block 1
	lw	t0, -24(sp)	! block 1
	sw	t0, 24(t1)	! block 1
	sw	t4, 20(t1)	! block 1
	lw	t0, -72(sp)	! block 1
	sw	t0, 16(t1)	! block 1
	lw	t0, -76(sp)	! block 1
	sw	t0, 12(t1)	! block 1
	sw	t3, 8(t1)	! block 1
	lw	t0, -116(sp)	! block 1
	sw	t0, 4(t1)	! block 1
	li	t0, 8	! block 1
	li	t2, 3	! block 1
	mv	t6, t1	! block 1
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
