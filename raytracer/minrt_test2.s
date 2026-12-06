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
l.8030:	 # 3.141593
	.word	1078530011
	.align 2
l.7900:	 # 128.000000
	.word	1124073472
	.align 2
l.7763:	 # 0.900000
	.word	1063675494
	.align 2
l.7762:	 # 0.200000
	.word	1045220557
	.align 2
l.7384:	 # 150.000000
	.word	1125515264
	.align 2
l.7379:	 # -150.000000
	.word	-1021968384
	.align 2
l.7337:	 # 0.100000
	.word	1036831949
	.align 2
l.7314:	 # -2.000000
	.word	-1073741824
	.align 2
l.7307:	 # 0.003906
	.word	998244352
	.align 2
l.7242:	 # 20.000000
	.word	1101004800
	.align 2
l.7241:	 # 0.050000
	.word	1028443341
	.align 2
l.7235:	 # 0.250000
	.word	1048576000
	.align 2
l.7229:	 # 10.000000
	.word	1092616192
	.align 2
l.7222:	 # 0.300000
	.word	1050253722
	.align 2
l.7221:	 # 255.000000
	.word	1132396544
	.align 2
l.7220:	 # 0.500000
	.word	1056964608
	.align 2
l.7219:	 # 0.150000
	.word	1041865114
	.align 2
l.7211:	 # 3.141593
	.word	1078530011
	.align 2
l.7210:	 # 30.000000
	.word	1106247680
	.align 2
l.7207:	 # 15.000000
	.word	1097859072
	.align 2
l.7206:	 # 0.000100
	.word	953267991
	.align 2
l.7088:	 # 100000000.000000
	.word	1287568416
	.align 2
l.7081:	 # 1000000000.000000
	.word	1315859240
	.align 2
l.7013:	 # -0.100000
	.word	-1110651699
	.align 2
l.6981:	 # 0.010000
	.word	1008981770
	.align 2
l.6980:	 # -0.200000
	.word	-1102263091
	.align 2
l.6428:	 # -200.000000
	.word	-1018691584
	.align 2
l.6426:	 # 200.000000
	.word	1128792064
	.align 2
l.6416:	 # 0.017453
	.word	1016003125
	.align 2
l.6329:	 # -1.000000
	.word	-1082130432
	.align 2
l.6301:	 # 0.437500
	.word	1054867456
	.align 2
l.6299:	 # 2.437500
	.word	1075576832
	.align 2
l.6278:	 # 1.570796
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
sin_taylor.2508:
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
	fsub	f1, f1, f0	! block 1
	la	tmp, l.6249	
	flw	f0, 0(tmp)	! block 1
	finv	f0, f0	! block 1
	fmul	f0, f2, f0	! block 1
	fadd	f0, f1, f0	! block 1
	ret
cos_taylor.2510:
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
	fsub	f1, f1, f0	! block 1
	la	tmp, l.6258	
	flw	f0, 0(tmp)	! block 1
	finv	f0, f0	! block 1
	fmul	f0, f2, f0	! block 1
	fadd	f0, f1, f0	! block 1
	ret
atan_taylor.2512:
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
	fsub	f1, f1, f0	! block 1
	la	tmp, l.6266	
	flw	f0, 0(tmp)	! block 1
	finv	f0, f0	! block 1
	fmul	f0, f2, f0	! block 1
	fadd	f0, f1, f0	! block 1
	ret
normalize.2514:
loop.6268:
	la	tmp, l.6269	
	flw	f1, 0(tmp)	! block 2
	fless	t0, f1, f0	! block 2
	bne	t0, zero, beq_else.10143	
	la	tmp, l.6271	
	flw	f1, 0(tmp)	! block 3
	fadd	f0, f1, f0	! block 3
	beq zero, zero, 	loop.6268
beq_else.10143:
	la	tmp, l.6271	
	flw	f1, 0(tmp)	! block 4
	fless	t0, f1, f0	! block 4
	bne	t0, zero, beq_else.10144	
	ret
beq_else.10144:
	fsub	f0, f0, f1	! block 6
	beq zero, zero, 	loop.6268
sin_reduce_to_pi_quarter.2516:
	la	tmp, l.6275	
	flw	f1, 0(tmp)	! block 1
	fless	t0, f0, f1	! block 1
	bne	t0, zero, beq_else.10145	
	la	tmp, l.6278	
	flw	f1, 0(tmp)	! block 2
	fsub	f0, f1, f0	! block 2
	jal	zero, cos_taylor.2510	! block 2
beq_else.10145:
	jal	zero, sin_taylor.2508	! block 3
sin_reduce_to_pi_half.2518:
	flw	f2, 8(t6)	! block 1
	la	tmp, l.6278	
	flw	f1, 0(tmp)	! block 1
	fless	t0, f0, f1	! block 1
	bne	t0, zero, beq_else.10146	
	fsub	f0, f2, f0	! block 2
	jal	zero, sin_reduce_to_pi_quarter.2516	! block 2
beq_else.10146:
	jal	zero, sin_reduce_to_pi_quarter.2516	! block 3
sin_reduce_to_pi.2520:
	mv	t0, t6	! block 1
	lw	t6, 12(t0)	! block 1
	flw	f1, 8(t0)	! block 1
	fless	t0, f0, f1	! block 1
	bne	t0, zero, beq_else.10147	
	fsub	f0, f0, f1	! block 2
	subi	sp, sp, 8	! block 2
	sw	ra, 0(sp)	! block 2
	lw	tmp, 0(t6)	! block 2
	jalr	ra, tmp, 0	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 8	! block 2
	fneg	f0, f0	! block 2
	ret
beq_else.10147:
	lw	tmp, 0(t6)	! block 3
	jalr	zero, tmp, 0	! block 3
sin.2522:
	sw	s0, -4(sp)	! block 1
	lw	s0, 4(t6)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, normalize.2514	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	mv	t6, s0	! block 1
	lw	s0, -4(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	zero, tmp, 0	! block 1
cos_reduce_to_pi_quarter.2524:
	la	tmp, l.6275	
	flw	f1, 0(tmp)	! block 1
	fless	t0, f0, f1	! block 1
	bne	t0, zero, beq_else.10148	
	la	tmp, l.6278	
	flw	f1, 0(tmp)	! block 2
	fsub	f0, f1, f0	! block 2
	jal	zero, sin_taylor.2508	! block 2
beq_else.10148:
	jal	zero, cos_taylor.2510	! block 3
cos_reduce_to_pi_half.2526:
	flw	f2, 8(t6)	! block 1
	la	tmp, l.6278	
	flw	f1, 0(tmp)	! block 1
	fless	t0, f0, f1	! block 1
	bne	t0, zero, beq_else.10149	
	fsub	f0, f2, f0	! block 2
	subi	sp, sp, 8	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, cos_reduce_to_pi_quarter.2524	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 8	! block 2
	fneg	f0, f0	! block 2
	ret
beq_else.10149:
	jal	zero, cos_reduce_to_pi_quarter.2524	! block 3
cos_reduce_to_pi.2528:
	flw	f1, 8(t6)	! block 1
	lw	t6, 4(t6)	! block 1
	fless	t0, f0, f1	! block 1
	bne	t0, zero, beq_else.10150	
	fsub	f0, f0, f1	! block 2
	subi	sp, sp, 8	! block 2
	sw	ra, 0(sp)	! block 2
	lw	tmp, 0(t6)	! block 2
	jalr	ra, tmp, 0	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 8	! block 2
	fneg	f0, f0	! block 2
	ret
beq_else.10150:
	lw	tmp, 0(t6)	! block 3
	jalr	zero, tmp, 0	! block 3
cos.2530:
	sw	s0, -4(sp)	! block 1
	lw	s0, 4(t6)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, normalize.2514	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	mv	t6, s0	! block 1
	lw	s0, -4(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	zero, tmp, 0	! block 1
atan_reduce.2532:
	fsw	f8, -4(sp)	! block 1
	la	tmp, l.6299	
	flw	f1, 0(tmp)	! block 1
	fless	t0, f0, f1	! block 1
	bne	t0, zero, beq_else.10151	
	la	tmp, l.6278	
	flw	f8, 0(tmp)	! block 2
	la	tmp, l.6251	
	flw	f1, 0(tmp)	! block 2
	finv	f0, f0	! block 2
	fmul	f0, f1, f0	! block 2
	subi	sp, sp, 8	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, atan_taylor.2512	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 8	! block 2
	fsub	f0, f8, f0	! block 2
	flw	f8, -4(sp)	! block 2
	ret
beq_else.10151:
	la	tmp, l.6301	
	flw	f1, 0(tmp)	! block 3
	fless	t0, f0, f1	! block 3
	bne	t0, zero, beq_else.10152	
	la	tmp, l.6275	
	flw	f8, 0(tmp)	! block 4
	la	tmp, l.6251	
	flw	f2, 0(tmp)	! block 4
	fsub	f1, f0, f2	! block 4
	fadd	f0, f2, f0	! block 4
	finv	f0, f0	! block 4
	fmul	f0, f1, f0	! block 4
	subi	sp, sp, 8	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, atan_taylor.2512	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 8	! block 4
	fadd	f0, f8, f0	! block 4
	flw	f8, -4(sp)	! block 4
	ret
beq_else.10152:
	flw	f8, -4(sp)	! block 5
	jal	zero, atan_taylor.2512	! block 5
atan.2534:
	la	tmp, l.6269	
	flw	f1, 0(tmp)	! block 1
	fless	t0, f1, f0	! block 1
	bne	t0, zero, beq_else.10153	
	fneg	f0, f0	! block 2
	subi	sp, sp, 8	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, atan_reduce.2532	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 8	! block 2
	fneg	f0, f0	! block 2
	ret
beq_else.10153:
	jal	zero, atan_reduce.2532	! block 3
convert_num_to_char.6009:
	addi	t0, t0, 48	! block 1
	ret
rest.6011:
	sw	s0, -4(sp)	! block 1
	mv	s0, t1	! block 1
loop.6311:
	li	t1, 10	! block 2
	blt	s0, t1, bge_else.10154	
	addi	t0, t0, 1	! block 3
	subi	t1, s0, 10	! block 3
	mv	s0, t1	! block 3
	beq zero, zero, 	loop.6311
bge_else.10154:
	bne	t2, zero, beq_else.10155	
	blt	zero, t0, bge_else.10157	
	jal	zero, bge_cont.10158	
bge_else.10157:
	subi	sp, sp, 8	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, convert_num_to_char.6009	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 8	! block 8
	print_char	t0	! block 8
bge_cont.10158:
	jal	zero, beq_cont.10156	
beq_else.10155:
	subi	sp, sp, 8	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, convert_num_to_char.6009	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 8	! block 6
	print_char	t0	! block 6
beq_cont.10156:
	mv	t0, s0	! block 10
	subi	sp, sp, 8	! block 10
	sw	ra, 0(sp)	! block 10
	jal	ra, convert_num_to_char.6009	! block 10
	lw	ra, 0(sp)	! block 10
	addi	sp, sp, 8	! block 10
	print_char	t0	! block 10
	lw	s0, -4(sp)	! block 10
	ret
hundred.6015:
	sw	s1, -4(sp)	! block 1
	sw	s0, -8(sp)	! block 1
	mv	s0, t1	! block 1
	mv	s1, t2	! block 1
loop.6318:
	li	t1, 100	! block 2
	blt	s0, t1, bge_else.10159	
	addi	t0, t0, 1	! block 3
	subi	t1, s0, 100	! block 3
	mv	s0, t1	! block 3
	li	s1, 1	! block 3
	beq zero, zero, 	loop.6318
bge_else.10159:
	blt	zero, t0, bge_else.10160	
	jal	zero, bge_cont.10161	
bge_else.10160:
	subi	sp, sp, 16	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, convert_num_to_char.6009	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 16	! block 6
	print_char	t0	! block 6
bge_cont.10161:
	mv	t0, zero	! block 7
	mv	t1, s0	! block 7
	mv	t2, s1	! block 7
	lw	s1, -4(sp)	! block 7
	lw	s0, -8(sp)	! block 7
	jal	zero, rest.6011	! block 7
print_int.2536:
	mv	t1, t0	! block 1
	mv	t0, zero	! block 1
	mv	t2, zero	! block 1
	jal	zero, hundred.6015	! block 1
sgn.2538:
	fiszero	t0, f0	! block 1
	bne	t0, zero, beq_else.10162	
	fispos	t0, f0	! block 2
	bne	t0, zero, beq_else.10163	
	la	tmp, l.6329	
	flw	f0, 0(tmp)	! block 4
	ret
beq_else.10163:
	la	tmp, l.6251	
	flw	f0, 0(tmp)	! block 5
	ret
beq_else.10162:
	la	tmp, l.6269	
	flw	f0, 0(tmp)	! block 3
	ret
fneg_cond.2540:
	bne	t0, zero, beq_else.10164	
	fneg	f0, f0	! block 2
	ret
beq_else.10164:
	ret
add_mod5.2543:
	add	t0, t0, t1	! block 1
	li	t1, 5	! block 1
	blt	t0, t1, bge_else.10165	
	subi	t0, t0, 5	! block 2
	ret
bge_else.10165:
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
	bne	t2, zero, beq_else.10166	
	bne	t1, zero, beq_else.10168	
	la	tmp, l.6251	
	flw	f1, 0(tmp)	! block 4
	finv	f0, f0	! block 4
	fmul	f1, f1, f0	! block 4
	jal	zero, beq_cont.10169	
beq_else.10168:
	la	tmp, l.6329	
	flw	f1, 0(tmp)	! block 5
	finv	f0, f0	! block 5
	fmul	f1, f1, f0	! block 5
beq_cont.10169:
	jal	zero, beq_cont.10167	
beq_else.10166:
	la	tmp, l.6251	
	flw	f1, 0(tmp)	! block 3
beq_cont.10167:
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
	la	tmp, l.6416	
	flw	f1, 0(tmp)	! block 1
	fmul	f0, f0, f1	! block 1
	ret
read_screen_settings.2657:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
	fsw	f9, -16(sp)	! block 1
	fsw	f8, -20(sp)	! block 1
	fsw	f11, -24(sp)	! block 1
	fsw	f10, -28(sp)	! block 1
	lw	s2, 28(t6)	! block 1
	lw	t0, 24(t6)	! block 1
	sw	t0, -32(sp)	! block 1
	lw	s0, 20(t6)	! block 1
	lw	t0, 16(t6)	! block 1
	sw	t0, -36(sp)	! block 1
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
	fmv	f8, f0	! block 1
	lw	t6, -44(sp)	! block 1
	fmv	f0, f8	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	fmv	f11, f0	! block 1
	lw	t6, -32(sp)	! block 1
	fmv	f0, f8	! block 1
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
	fmv	f8, f0	! block 1
	lw	t6, -44(sp)	! block 1
	fmv	f0, f8	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	fmv	f9, f0	! block 1
	lw	t6, -32(sp)	! block 1
	fmv	f0, f8	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	fmul	f1, f11, f0	! block 1
	la	tmp, l.6426	
	flw	f2, 0(tmp)	! block 1
	fmul	f1, f1, f2	! block 1
	fsw	f1, 0(s0)	! block 1
	la	tmp, l.6428	
	flw	f1, 0(tmp)	! block 1
	fmul	f1, f1, f10	! block 1
	fsw	f1, 4(s0)	! block 1
	fmul	f1, f11, f9	! block 1
	la	tmp, l.6426	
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
	lw	t0, -36(sp)	! block 1
	fsw	f0, 0(t0)	! block 1
	fneg	f0, f11	! block 1
	lw	t0, -36(sp)	! block 1
	fsw	f0, 4(t0)	! block 1
	fneg	f0, f10	! block 1
	fmul	f0, f0, f9	! block 1
	lw	t0, -36(sp)	! block 1
	fsw	f0, 8(t0)	! block 1
	flw	f0, 0(s1)	! block 1
	flw	f1, 0(s0)	! block 1
	fsub	f0, f0, f1	! block 1
	fsw	f0, 0(s2)	! block 1
	flw	f0, 4(s1)	! block 1
	flw	f1, 4(s0)	! block 1
	fsub	f0, f0, f1	! block 1
	fsw	f0, 4(s2)	! block 1
	flw	f0, 8(s1)	! block 1
	flw	f1, 8(s0)	! block 1
	fsub	f0, f0, f1	! block 1
	fsw	f0, 8(s2)	! block 1
	lw	s2, -4(sp)	! block 1
	lw	s1, -8(sp)	! block 1
	lw	s0, -12(sp)	! block 1
	flw	f9, -16(sp)	! block 1
	flw	f8, -20(sp)	! block 1
	flw	f11, -24(sp)	! block 1
	flw	f10, -28(sp)	! block 1
	ret
read_light.2659:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
	fsw	f9, -16(sp)	! block 1
	fsw	f8, -20(sp)	! block 1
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
	fmv	f9, f0	! block 1
	mv	t6, s1	! block 1
	fmv	f0, f9	! block 1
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
	fmv	f8, f0	! block 1
	mv	t6, s2	! block 1
	fmv	f0, f9	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	fmv	f9, f0	! block 1
	mv	t6, s1	! block 1
	fmv	f0, f8	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	fmul	f0, f9, f0	! block 1
	fsw	f0, 0(s0)	! block 1
	mv	t6, s2	! block 1
	fmv	f0, f8	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	fmul	f0, f9, f0	! block 1
	fsw	f0, 8(s0)	! block 1
	read_float	f0	! block 1
	lw	t0, -24(sp)	! block 1
	fsw	f0, 0(t0)	! block 1
	lw	s2, -4(sp)	! block 1
	lw	s1, -8(sp)	! block 1
	lw	s0, -12(sp)	! block 1
	flw	f9, -16(sp)	! block 1
	flw	f8, -20(sp)	! block 1
	ret
rotate_quadratic_matrix.2661:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
	fsw	f9, -16(sp)	! block 1
	fsw	f8, -20(sp)	! block 1
	fsw	f14, -24(sp)	! block 1
	fsw	f13, -28(sp)	! block 1
	fsw	f12, -32(sp)	! block 1
	fsw	f11, -36(sp)	! block 1
	fsw	f10, -40(sp)	! block 1
	mv	s1, t0	! block 1
	mv	s0, t1	! block 1
	lw	s2, 8(t6)	! block 1
	lw	t0, 4(t6)	! block 1
	sw	t0, -44(sp)	! block 1
	flw	f0, 0(s0)	! block 1
	lw	t6, -44(sp)	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	fmv	f10, f0	! block 1
	flw	f0, 0(s0)	! block 1
	mv	t6, s2	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	fmv	f12, f0	! block 1
	flw	f0, 4(s0)	! block 1
	lw	t6, -44(sp)	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	fmv	f11, f0	! block 1
	flw	f0, 4(s0)	! block 1
	mv	t6, s2	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	fmv	f9, f0	! block 1
	flw	f0, 8(s0)	! block 1
	lw	t6, -44(sp)	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	fmv	f8, f0	! block 1
	flw	f0, 8(s0)	! block 1
	mv	t6, s2	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	fmul	f4, f11, f8	! block 1
	fmul	f1, f12, f9	! block 1
	fmul	f2, f1, f8	! block 1
	fmul	f3, f10, f0	! block 1
	fsub	f5, f2, f3	! block 1
	fmul	f7, f10, f9	! block 1
	fmul	f2, f7, f8	! block 1
	fmul	f3, f12, f0	! block 1
	fadd	f3, f2, f3	! block 1
	fmul	f6, f11, f0	! block 1
	fmul	f1, f1, f0	! block 1
	fmul	f2, f10, f8	! block 1
	fadd	f2, f1, f2	! block 1
	fmul	f0, f7, f0	! block 1
	fmul	f1, f8, f12	! block 1
	fsub	f13, f0, f1	! block 1
	fneg	f9, f9	! block 1
	fmul	f12, f11, f12	! block 1
	fmul	f11, f10, f11	! block 1
	flw	f7, 0(s1)	! block 1
	flw	f8, 4(s1)	! block 1
	flw	f10, 8(s1)	! block 1
	fsqr	f0, f4	! block 1
	fmul	f0, f0, f7	! block 1
	fsqr	f1, f6	! block 1
	fmul	f1, f1, f8	! block 1
	fadd	f0, f0, f1	! block 1
	fsqr	f1, f9	! block 1
	fmul	f1, f1, f10	! block 1
	fadd	f0, f0, f1	! block 1
	fsw	f0, 0(s1)	! block 1
	fsqr	f0, f5	! block 1
	fmul	f0, f0, f7	! block 1
	fsqr	f1, f2	! block 1
	fmul	f1, f1, f8	! block 1
	fadd	f0, f0, f1	! block 1
	fsqr	f1, f12	! block 1
	fmul	f1, f1, f10	! block 1
	fadd	f0, f0, f1	! block 1
	fsw	f0, 4(s1)	! block 1
	fsqr	f0, f3	! block 1
	fmul	f0, f0, f7	! block 1
	fsqr	f1, f13	! block 1
	fmul	f1, f1, f8	! block 1
	fadd	f0, f0, f1	! block 1
	fsqr	f1, f11	! block 1
	fmul	f1, f1, f10	! block 1
	fadd	f0, f0, f1	! block 1
	fsw	f0, 8(s1)	! block 1
	la	tmp, l.6252	
	flw	f14, 0(tmp)	! block 1
	fmul	f0, f7, f5	! block 1
	fmul	f0, f0, f3	! block 1
	fmul	f1, f8, f2	! block 1
	fmul	f1, f1, f13	! block 1
	fadd	f0, f0, f1	! block 1
	fmul	f1, f10, f12	! block 1
	fmul	f1, f1, f11	! block 1
	fadd	f0, f0, f1	! block 1
	fmul	f0, f14, f0	! block 1
	fsw	f0, 0(s0)	! block 1
	la	tmp, l.6252	
	flw	f14, 0(tmp)	! block 1
	fmul	f0, f7, f4	! block 1
	fmul	f0, f0, f3	! block 1
	fmul	f1, f8, f6	! block 1
	fmul	f1, f1, f13	! block 1
	fadd	f0, f0, f1	! block 1
	fmul	f1, f10, f9	! block 1
	fmul	f1, f1, f11	! block 1
	fadd	f0, f0, f1	! block 1
	fmul	f0, f14, f0	! block 1
	fsw	f0, 4(s0)	! block 1
	la	tmp, l.6252	
	flw	f3, 0(tmp)	! block 1
	fmul	f0, f7, f4	! block 1
	fmul	f0, f0, f5	! block 1
	fmul	f1, f8, f6	! block 1
	fmul	f1, f1, f2	! block 1
	fadd	f0, f0, f1	! block 1
	fmul	f1, f10, f9	! block 1
	fmul	f1, f1, f12	! block 1
	fadd	f0, f0, f1	! block 1
	fmul	f0, f3, f0	! block 1
	fsw	f0, 8(s0)	! block 1
	lw	s2, -4(sp)	! block 1
	lw	s1, -8(sp)	! block 1
	lw	s0, -12(sp)	! block 1
	flw	f9, -16(sp)	! block 1
	flw	f8, -20(sp)	! block 1
	flw	f14, -24(sp)	! block 1
	flw	f13, -28(sp)	! block 1
	flw	f12, -32(sp)	! block 1
	flw	f11, -36(sp)	! block 1
	flw	f10, -40(sp)	! block 1
	ret
read_nth_object.2664:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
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
	bne	t1, t0, beq_else.10170	
	li	t0, 0	! block 2
	lw	s2, -4(sp)	! block 2
	lw	s1, -8(sp)	! block 2
	lw	s0, -12(sp)	! block 2
	flw	f8, -16(sp)	! block 2
	ret
beq_else.10170:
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
	bne	t0, zero, beq_else.10171	
	jal	zero, beq_cont.10172	
beq_else.10171:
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
beq_cont.10172:
	li	t0, 2	! block 6
	lw	t1, -36(sp)	! block 6
	bne	t1, t0, beq_else.10173	
	li	t0, 1	! block 7
	sw	t0, -60(sp)	! block 7
	jal	zero, beq_cont.10174	
beq_else.10173:
	lw	t0, -48(sp)	! block 8
	sw	t0, -60(sp)	! block 8
beq_cont.10174:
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
	bne	t1, t0, beq_else.10175	
	flw	f8, 0(s0)	! block 10
	fiszero	t0, f8	! block 10
	bne	t0, zero, beq_else.10177	
	fmv	f0, f8	! block 12
	subi	sp, sp, 64	! block 12
	sw	ra, 0(sp)	! block 12
	jal	ra, sgn.2538	! block 12
	lw	ra, 0(sp)	! block 12
	addi	sp, sp, 64	! block 12
	fsqr	f1, f8	! block 12
	finv	f1, f1	! block 12
	fmul	f0, f0, f1	! block 12
	jal	zero, beq_cont.10178	
beq_else.10177:
	la	tmp, l.6269	
	flw	f0, 0(tmp)	! block 13
beq_cont.10178:
	fsw	f0, 0(s0)	! block 14
	flw	f8, 4(s0)	! block 14
	fiszero	t0, f8	! block 14
	bne	t0, zero, beq_else.10179	
	fmv	f0, f8	! block 15
	subi	sp, sp, 64	! block 15
	sw	ra, 0(sp)	! block 15
	jal	ra, sgn.2538	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 64	! block 15
	fsqr	f1, f8	! block 15
	finv	f1, f1	! block 15
	fmul	f0, f0, f1	! block 15
	jal	zero, beq_cont.10180	
beq_else.10179:
	la	tmp, l.6269	
	flw	f0, 0(tmp)	! block 16
beq_cont.10180:
	fsw	f0, 4(s0)	! block 17
	flw	f8, 8(s0)	! block 17
	fiszero	t0, f8	! block 17
	bne	t0, zero, beq_else.10181	
	fmv	f0, f8	! block 18
	subi	sp, sp, 64	! block 18
	sw	ra, 0(sp)	! block 18
	jal	ra, sgn.2538	! block 18
	lw	ra, 0(sp)	! block 18
	addi	sp, sp, 64	! block 18
	fsqr	f1, f8	! block 18
	finv	f1, f1	! block 18
	fmul	f0, f0, f1	! block 18
	jal	zero, beq_cont.10182	
beq_else.10181:
	la	tmp, l.6269	
	flw	f0, 0(tmp)	! block 19
beq_cont.10182:
	fsw	f0, 8(s0)	! block 20
	jal	zero, beq_cont.10176	
beq_else.10175:
	li	t0, 2	! block 11
	lw	t1, -36(sp)	! block 11
	bne	t1, t0, beq_else.10183	
	lw	t0, -48(sp)	! block 21
	xori	t1, t0, 1	! block 21
	mv	t0, s0	! block 21
	subi	sp, sp, 64	! block 21
	sw	ra, 0(sp)	! block 21
	jal	ra, vecunit_sgn.2559	! block 21
	lw	ra, 0(sp)	! block 21
	addi	sp, sp, 64	! block 21
	jal	zero, beq_cont.10184	
beq_else.10183:
beq_cont.10184:
beq_cont.10176:
	lw	t0, -44(sp)	! block 24
	bne	t0, zero, beq_else.10185	
	jal	zero, beq_cont.10186	
beq_else.10185:
	lw	t6, -24(sp)	! block 26
	mv	t0, s0	! block 26
	mv	t1, s1	! block 26
	subi	sp, sp, 64	! block 26
	sw	ra, 0(sp)	! block 26
	lw	tmp, 0(t6)	! block 26
	jalr	ra, tmp, 0	! block 26
	lw	ra, 0(sp)	! block 26
	addi	sp, sp, 64	! block 26
beq_cont.10186:
	li	t0, 1	! block 27
	lw	s2, -4(sp)	! block 27
	lw	s1, -8(sp)	! block 27
	lw	s0, -12(sp)	! block 27
	flw	f8, -16(sp)	! block 27
	ret
read_object.2666:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
	lw	s1, 8(t6)	! block 1
	lw	s2, 4(t6)	! block 1
	mv	s0, t0	! block 1
loop.6535:
	li	t0, 60	! block 2
	blt	s0, t0, bge_else.10187	
	lw	s2, -4(sp)	! block 3
	lw	s1, -8(sp)	! block 3
	lw	s0, -12(sp)	! block 3
	ret
bge_else.10187:
	mv	t6, s1	! block 4
	mv	t0, s0	! block 4
	subi	sp, sp, 16	! block 4
	sw	ra, 0(sp)	! block 4
	lw	tmp, 0(t6)	! block 4
	jalr	ra, tmp, 0	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 16	! block 4
	bne	t0, zero, beq_else.10188	
	sw	s0, 0(s2)	! block 5
	lw	s2, -4(sp)	! block 5
	lw	s1, -8(sp)	! block 5
	lw	s0, -12(sp)	! block 5
	ret
beq_else.10188:
	addi	t0, s0, 1	! block 6
	mv	s0, t0	! block 6
	beq zero, zero, 	loop.6535
read_all_object.2668:
	lw	t6, 4(t6)	! block 1
	mv	t0, zero	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	zero, tmp, 0	! block 1
read_net_item.2670:
	sw	s1, -4(sp)	! block 1
	sw	s0, -8(sp)	! block 1
	mv	s0, t0	! block 1
	read_int	s1	! block 1
	li	t1, -1	! block 1
	bne	s1, t1, beq_else.10189	
	addi	t0, s0, 1	! block 2
	lw	s1, -4(sp)	! block 2
	lw	s0, -8(sp)	! block 2
	jal	zero, min_caml_create_array	! block 2
beq_else.10189:
	addi	t0, s0, 1	! block 3
	subi	sp, sp, 16	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, read_net_item.2670	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 16	! block 3
	slli	t1, s0, 2	! block 3
	add	t1, t0, t1	! block 3
	sw	s1, 0(t1)	! block 3
	lw	s1, -4(sp)	! block 3
	lw	s0, -8(sp)	! block 3
	ret
read_or_network.2672:
	sw	s1, -4(sp)	! block 1
	sw	s0, -8(sp)	! block 1
	mv	s1, t0	! block 1
	mv	t0, zero	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, read_net_item.2670	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	mv	s0, t0	! block 1
	lw	t1, 0(s0)	! block 1
	li	t0, -1	! block 1
	bne	t1, t0, beq_else.10190	
	addi	t0, s1, 1	! block 2
	mv	t1, s0	! block 2
	lw	s1, -4(sp)	! block 2
	lw	s0, -8(sp)	! block 2
	jal	zero, min_caml_create_array	! block 2
beq_else.10190:
	addi	t0, s1, 1	! block 3
	subi	sp, sp, 16	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, read_or_network.2672	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 16	! block 3
	slli	t1, s1, 2	! block 3
	add	t1, t0, t1	! block 3
	sw	s0, 0(t1)	! block 3
	lw	s1, -4(sp)	! block 3
	lw	s0, -8(sp)	! block 3
	ret
read_and_network.2674:
	sw	s1, -4(sp)	! block 1
	sw	s0, -8(sp)	! block 1
	lw	s1, 4(t6)	! block 1
	mv	s0, t0	! block 1
loop.6550:
	mv	t0, zero	! block 2
	subi	sp, sp, 16	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, read_net_item.2670	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 16	! block 2
	lw	t2, 0(t0)	! block 2
	li	t1, -1	! block 2
	bne	t2, t1, beq_else.10191	
	lw	s1, -4(sp)	! block 3
	lw	s0, -8(sp)	! block 3
	ret
beq_else.10191:
	slli	t1, s0, 2	! block 4
	add	t1, s1, t1	! block 4
	sw	t0, 0(t1)	! block 4
	addi	t0, s0, 1	! block 4
	mv	s0, t0	! block 4
	beq zero, zero, 	loop.6550
read_parameter.2676:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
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
	lw	t1, -16(sp)	! block 1
	sw	t0, 0(t1)	! block 1
	lw	s2, -4(sp)	! block 1
	lw	s1, -8(sp)	! block 1
	lw	s0, -12(sp)	! block 1
	ret
solver_rect_surface.2678:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
	fsw	f9, -16(sp)	! block 1
	fsw	f8, -20(sp)	! block 1
	fsw	f10, -24(sp)	! block 1
	sw	t0, -28(sp)	! block 1
	mv	s0, t1	! block 1
	mv	s1, t2	! block 1
	sw	t3, -32(sp)	! block 1
	sw	t4, -36(sp)	! block 1
	fmv	f10, f0	! block 1
	fmv	f9, f1	! block 1
	fmv	f8, f2	! block 1
	lw	t0, 4(t6)	! block 1
	sw	t0, -40(sp)	! block 1
	slli	t0, s1, 2	! block 1
	add	t0, s0, t0	! block 1
	flw	f0, 0(t0)	! block 1
	fiszero	t0, f0	! block 1
	bne	t0, zero, beq_else.10192	
	lw	t0, -28(sp)	! block 2
	subi	sp, sp, 48	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, o_param_abc.2600	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 48	! block 2
	mv	s2, t0	! block 2
	lw	t0, -28(sp)	! block 2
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
	slli	t1, s1, 2	! block 2
	add	t1, s2, t1	! block 2
	flw	f0, 0(t1)	! block 2
	subi	sp, sp, 48	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, fneg_cond.2540	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 48	! block 2
	fsub	f0, f0, f10	! block 2
	slli	t0, s1, 2	! block 2
	add	t0, s0, t0	! block 2
	flw	f1, 0(t0)	! block 2
	finv	f1, f1	! block 2
	fmul	f2, f0, f1	! block 2
	lw	t0, -32(sp)	! block 2
	slli	t0, t0, 2	! block 2
	add	t0, s0, t0	! block 2
	flw	f0, 0(t0)	! block 2
	fmul	f0, f0, f2	! block 2
	fadd	f0, f0, f9	! block 2
	fabs	f0, f0	! block 2
	lw	t0, -32(sp)	! block 2
	slli	t0, t0, 2	! block 2
	add	t0, s2, t0	! block 2
	flw	f1, 0(t0)	! block 2
	fless	t0, f0, f1	! block 2
	bne	t0, zero, beq_else.10193	
	li	t0, 0	! block 4
	lw	s2, -4(sp)	! block 4
	lw	s1, -8(sp)	! block 4
	lw	s0, -12(sp)	! block 4
	flw	f9, -16(sp)	! block 4
	flw	f8, -20(sp)	! block 4
	flw	f10, -24(sp)	! block 4
	ret
beq_else.10193:
	lw	t0, -36(sp)	! block 5
	slli	t0, t0, 2	! block 5
	add	t0, s0, t0	! block 5
	flw	f0, 0(t0)	! block 5
	fmul	f0, f0, f2	! block 5
	fadd	f0, f0, f8	! block 5
	fabs	f0, f0	! block 5
	lw	t0, -36(sp)	! block 5
	slli	t0, t0, 2	! block 5
	add	t0, s2, t0	! block 5
	flw	f1, 0(t0)	! block 5
	fless	t0, f0, f1	! block 5
	bne	t0, zero, beq_else.10194	
	li	t0, 0	! block 6
	lw	s2, -4(sp)	! block 6
	lw	s1, -8(sp)	! block 6
	lw	s0, -12(sp)	! block 6
	flw	f9, -16(sp)	! block 6
	flw	f8, -20(sp)	! block 6
	flw	f10, -24(sp)	! block 6
	ret
beq_else.10194:
	lw	t0, -40(sp)	! block 7
	fsw	f2, 0(t0)	! block 7
	li	t0, 1	! block 7
	lw	s2, -4(sp)	! block 7
	lw	s1, -8(sp)	! block 7
	lw	s0, -12(sp)	! block 7
	flw	f9, -16(sp)	! block 7
	flw	f8, -20(sp)	! block 7
	flw	f10, -24(sp)	! block 7
	ret
beq_else.10192:
	li	t0, 0	! block 3
	lw	s2, -4(sp)	! block 3
	lw	s1, -8(sp)	! block 3
	lw	s0, -12(sp)	! block 3
	flw	f9, -16(sp)	! block 3
	flw	f8, -20(sp)	! block 3
	flw	f10, -24(sp)	! block 3
	ret
solver_rect.2687:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
	fsw	f9, -16(sp)	! block 1
	fsw	f8, -20(sp)	! block 1
	fsw	f10, -24(sp)	! block 1
	mv	s1, t0	! block 1
	mv	s2, t1	! block 1
	fmv	f10, f0	! block 1
	fmv	f9, f1	! block 1
	fmv	f8, f2	! block 1
	lw	s0, 4(t6)	! block 1
	li	t3, 1	! block 1
	li	t4, 2	! block 1
	mv	t6, s0	! block 1
	mv	t0, s1	! block 1
	mv	t1, s2	! block 1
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
	bne	t0, zero, beq_else.10195	
	li	t2, 1	! block 2
	li	t3, 2	! block 2
	mv	t6, s0	! block 2
	mv	t0, s1	! block 2
	mv	t1, s2	! block 2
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
	bne	t0, zero, beq_else.10196	
	li	t2, 2	! block 4
	li	t4, 1	! block 4
	mv	t6, s0	! block 4
	mv	t0, s1	! block 4
	mv	t1, s2	! block 4
	fmv	f0, f8	! block 4
	fmv	f1, f10	! block 4
	fmv	f2, f9	! block 4
	subi	sp, sp, 32	! block 4
	sw	ra, 0(sp)	! block 4
	lw	tmp, 0(t6)	! block 4
	jalr	ra, tmp, 0	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 32	! block 4
	bne	t0, zero, beq_else.10197	
	li	t0, 0	! block 6
	lw	s2, -4(sp)	! block 6
	lw	s1, -8(sp)	! block 6
	lw	s0, -12(sp)	! block 6
	flw	f9, -16(sp)	! block 6
	flw	f8, -20(sp)	! block 6
	flw	f10, -24(sp)	! block 6
	ret
beq_else.10197:
	li	t0, 3	! block 7
	lw	s2, -4(sp)	! block 7
	lw	s1, -8(sp)	! block 7
	lw	s0, -12(sp)	! block 7
	flw	f9, -16(sp)	! block 7
	flw	f8, -20(sp)	! block 7
	flw	f10, -24(sp)	! block 7
	ret
beq_else.10196:
	li	t0, 2	! block 5
	lw	s2, -4(sp)	! block 5
	lw	s1, -8(sp)	! block 5
	lw	s0, -12(sp)	! block 5
	flw	f9, -16(sp)	! block 5
	flw	f8, -20(sp)	! block 5
	flw	f10, -24(sp)	! block 5
	ret
beq_else.10195:
	li	t0, 1	! block 3
	lw	s2, -4(sp)	! block 3
	lw	s1, -8(sp)	! block 3
	lw	s0, -12(sp)	! block 3
	flw	f9, -16(sp)	! block 3
	flw	f8, -20(sp)	! block 3
	flw	f10, -24(sp)	! block 3
	ret
solver_surface.2693:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
	fsw	f9, -16(sp)	! block 1
	fsw	f8, -20(sp)	! block 1
	fsw	f11, -24(sp)	! block 1
	fsw	f10, -28(sp)	! block 1
	mv	s2, t1	! block 1
	fmv	f10, f0	! block 1
	fmv	f9, f1	! block 1
	fmv	f8, f2	! block 1
	lw	s1, 4(t6)	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_abc.2600	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	mv	s0, t0	! block 1
	mv	t0, s2	! block 1
	mv	t1, s0	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, veciprod.2562	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	fmv	f11, f0	! block 1
	fispos	t0, f11	! block 1
	bne	t0, zero, beq_else.10198	
	li	t0, 0	! block 2
	lw	s2, -4(sp)	! block 2
	lw	s1, -8(sp)	! block 2
	lw	s0, -12(sp)	! block 2
	flw	f9, -16(sp)	! block 2
	flw	f8, -20(sp)	! block 2
	flw	f11, -24(sp)	! block 2
	flw	f10, -28(sp)	! block 2
	ret
beq_else.10198:
	mv	t0, s0	! block 3
	fmv	f0, f10	! block 3
	fmv	f1, f9	! block 3
	fmv	f2, f8	! block 3
	subi	sp, sp, 32	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, veciprod2.2565	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 32	! block 3
	fneg	f1, f0	! block 3
	finv	f0, f11	! block 3
	fmul	f0, f1, f0	! block 3
	fsw	f0, 0(s1)	! block 3
	li	t0, 1	! block 3
	lw	s2, -4(sp)	! block 3
	lw	s1, -8(sp)	! block 3
	lw	s0, -12(sp)	! block 3
	flw	f9, -16(sp)	! block 3
	flw	f8, -20(sp)	! block 3
	flw	f11, -24(sp)	! block 3
	flw	f10, -28(sp)	! block 3
	ret
quadratic.2699:
	sw	s0, -4(sp)	! block 1
	fsw	f9, -8(sp)	! block 1
	fsw	f8, -12(sp)	! block 1
	fsw	f12, -16(sp)	! block 1
	fsw	f11, -20(sp)	! block 1
	fsw	f10, -24(sp)	! block 1
	mv	s0, t0	! block 1
	fmv	f11, f0	! block 1
	fmv	f10, f1	! block 1
	fmv	f9, f2	! block 1
	fsqr	f8, f11	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_a.2594	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	fmul	f12, f8, f0	! block 1
	fsqr	f8, f10	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_b.2596	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	fmul	f0, f8, f0	! block 1
	fadd	f12, f12, f0	! block 1
	fsqr	f8, f9	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_c.2598	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	fmul	f0, f8, f0	! block 1
	fadd	f8, f12, f0	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_isrot.2592	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	bne	t0, zero, beq_else.10199	
	fmv	f0, f8	! block 2
	lw	s0, -4(sp)	! block 2
	flw	f9, -8(sp)	! block 2
	flw	f8, -12(sp)	! block 2
	flw	f12, -16(sp)	! block 2
	flw	f11, -20(sp)	! block 2
	flw	f10, -24(sp)	! block 2
	ret
beq_else.10199:
	fmul	f12, f10, f9	! block 3
	mv	t0, s0	! block 3
	subi	sp, sp, 32	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_r1.2618	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 32	! block 3
	fmul	f0, f12, f0	! block 3
	fadd	f12, f0, f8	! block 3
	fmul	f8, f11, f9	! block 3
	mv	t0, s0	! block 3
	subi	sp, sp, 32	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_r2.2620	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 32	! block 3
	fmul	f0, f8, f0	! block 3
	fadd	f9, f12, f0	! block 3
	fmul	f8, f11, f10	! block 3
	mv	t0, s0	! block 3
	subi	sp, sp, 32	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_r3.2622	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 32	! block 3
	fmul	f0, f8, f0	! block 3
	fadd	f0, f9, f0	! block 3
	lw	s0, -4(sp)	! block 3
	flw	f9, -8(sp)	! block 3
	flw	f8, -12(sp)	! block 3
	flw	f12, -16(sp)	! block 3
	flw	f11, -20(sp)	! block 3
	flw	f10, -24(sp)	! block 3
	ret
bilinear.2704:
	sw	s0, -4(sp)	! block 1
	fsw	f9, -8(sp)	! block 1
	fsw	f8, -12(sp)	! block 1
	fsw	f15, -16(sp)	! block 1
	fsw	f14, -20(sp)	! block 1
	fsw	f13, -24(sp)	! block 1
	fsw	f12, -28(sp)	! block 1
	fsw	f11, -32(sp)	! block 1
	fsw	f10, -36(sp)	! block 1
	mv	s0, t0	! block 1
	fmv	f14, f0	! block 1
	fmv	f13, f1	! block 1
	fmv	f12, f2	! block 1
	fmv	f11, f3	! block 1
	fmv	f10, f4	! block 1
	fmv	f9, f5	! block 1
	fmul	f8, f14, f11	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_a.2594	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	fmul	f8, f8, f0	! block 1
	fmul	f15, f13, f10	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_b.2596	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	fmul	f0, f15, f0	! block 1
	fadd	f8, f8, f0	! block 1
	fmul	f15, f12, f9	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_c.2598	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	fmul	f0, f15, f0	! block 1
	fadd	f8, f8, f0	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_isrot.2592	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	bne	t0, zero, beq_else.10200	
	fmv	f0, f8	! block 2
	lw	s0, -4(sp)	! block 2
	flw	f9, -8(sp)	! block 2
	flw	f8, -12(sp)	! block 2
	flw	f15, -16(sp)	! block 2
	flw	f14, -20(sp)	! block 2
	flw	f13, -24(sp)	! block 2
	flw	f12, -28(sp)	! block 2
	flw	f11, -32(sp)	! block 2
	flw	f10, -36(sp)	! block 2
	ret
beq_else.10200:
	fmul	f1, f12, f10	! block 3
	fmul	f0, f13, f9	! block 3
	fadd	f15, f1, f0	! block 3
	mv	t0, s0	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_r1.2618	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
	fmul	f15, f15, f0	! block 3
	fmul	f1, f14, f9	! block 3
	fmul	f0, f12, f11	! block 3
	fadd	f9, f1, f0	! block 3
	mv	t0, s0	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_r2.2620	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
	fmul	f0, f9, f0	! block 3
	fadd	f9, f15, f0	! block 3
	fmul	f1, f14, f10	! block 3
	fmul	f0, f13, f11	! block 3
	fadd	f10, f1, f0	! block 3
	mv	t0, s0	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_r3.2622	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
	fmul	f0, f10, f0	! block 3
	fadd	f0, f9, f0	! block 3
	fhalf	f0, f0	! block 3
	fadd	f0, f8, f0	! block 3
	lw	s0, -4(sp)	! block 3
	flw	f9, -8(sp)	! block 3
	flw	f8, -12(sp)	! block 3
	flw	f15, -16(sp)	! block 3
	flw	f14, -20(sp)	! block 3
	flw	f13, -24(sp)	! block 3
	flw	f12, -28(sp)	! block 3
	flw	f11, -32(sp)	! block 3
	flw	f10, -36(sp)	! block 3
	ret
solver_second.2712:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
	fsw	f9, -16(sp)	! block 1
	fsw	f8, -20(sp)	! block 1
	fsw	f12, -24(sp)	! block 1
	fsw	f11, -28(sp)	! block 1
	fsw	f10, -32(sp)	! block 1
	mv	s1, t0	! block 1
	mv	s0, t1	! block 1
	fmv	f10, f0	! block 1
	fmv	f9, f1	! block 1
	fmv	f8, f2	! block 1
	lw	s2, 4(t6)	! block 1
	flw	f0, 0(s0)	! block 1
	flw	f1, 4(s0)	! block 1
	flw	f2, 8(s0)	! block 1
	mv	t0, s1	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, quadratic.2699	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	fmv	f12, f0	! block 1
	fiszero	t0, f12	! block 1
	bne	t0, zero, beq_else.10201	
	flw	f0, 0(s0)	! block 2
	flw	f1, 4(s0)	! block 2
	flw	f2, 8(s0)	! block 2
	mv	t0, s1	! block 2
	fmv	f3, f10	! block 2
	fmv	f4, f9	! block 2
	fmv	f5, f8	! block 2
	subi	sp, sp, 40	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, bilinear.2704	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 40	! block 2
	fmv	f11, f0	! block 2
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
	bne	t0, t1, beq_else.10202	
	la	tmp, l.6251	
	flw	f0, 0(tmp)	! block 4
	fsub	f8, f8, f0	! block 4
	jal	zero, beq_cont.10203	
beq_else.10202:
beq_cont.10203:
	fsqr	f1, f11	! block 6
	fmul	f0, f12, f8	! block 6
	fsub	f0, f1, f0	! block 6
	fispos	t0, f0	! block 6
	bne	t0, zero, beq_else.10204	
	li	t0, 0	! block 7
	lw	s2, -4(sp)	! block 7
	lw	s1, -8(sp)	! block 7
	lw	s0, -12(sp)	! block 7
	flw	f9, -16(sp)	! block 7
	flw	f8, -20(sp)	! block 7
	flw	f12, -24(sp)	! block 7
	flw	f11, -28(sp)	! block 7
	flw	f10, -32(sp)	! block 7
	ret
beq_else.10204:
	fsqrt	f8, f0	! block 8
	mv	t0, s1	! block 8
	subi	sp, sp, 40	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, o_isinvert.2590	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 40	! block 8
	bne	t0, zero, beq_else.10205	
	fneg	f8, f8	! block 9
	jal	zero, beq_cont.10206	
beq_else.10205:
beq_cont.10206:
	fsub	f1, f8, f11	! block 11
	finv	f0, f12	! block 11
	fmul	f0, f1, f0	! block 11
	fsw	f0, 0(s2)	! block 11
	li	t0, 1	! block 11
	lw	s2, -4(sp)	! block 11
	lw	s1, -8(sp)	! block 11
	lw	s0, -12(sp)	! block 11
	flw	f9, -16(sp)	! block 11
	flw	f8, -20(sp)	! block 11
	flw	f12, -24(sp)	! block 11
	flw	f11, -28(sp)	! block 11
	flw	f10, -32(sp)	! block 11
	ret
beq_else.10201:
	li	t0, 0	! block 3
	lw	s2, -4(sp)	! block 3
	lw	s1, -8(sp)	! block 3
	lw	s0, -12(sp)	! block 3
	flw	f9, -16(sp)	! block 3
	flw	f8, -20(sp)	! block 3
	flw	f12, -24(sp)	! block 3
	flw	f11, -28(sp)	! block 3
	flw	f10, -32(sp)	! block 3
	ret
solver.2718:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
	fsw	f9, -16(sp)	! block 1
	fsw	f8, -20(sp)	! block 1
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
	bne	t0, t1, beq_else.10207	
	lw	t6, -36(sp)	! block 2
	mv	t0, s0	! block 2
	mv	t1, s2	! block 2
	fmv	f0, f10	! block 2
	fmv	f1, f9	! block 2
	fmv	f2, f8	! block 2
	lw	s2, -4(sp)	! block 2
	lw	s1, -8(sp)	! block 2
	lw	s0, -12(sp)	! block 2
	flw	f9, -16(sp)	! block 2
	flw	f8, -20(sp)	! block 2
	flw	f10, -24(sp)	! block 2
	lw	tmp, 0(t6)	! block 2
	jalr	zero, tmp, 0	! block 2
beq_else.10207:
	li	t1, 2	! block 3
	bne	t0, t1, beq_else.10208	
	lw	t6, -28(sp)	! block 4
	mv	t0, s0	! block 4
	mv	t1, s2	! block 4
	fmv	f0, f10	! block 4
	fmv	f1, f9	! block 4
	fmv	f2, f8	! block 4
	lw	s2, -4(sp)	! block 4
	lw	s1, -8(sp)	! block 4
	lw	s0, -12(sp)	! block 4
	flw	f9, -16(sp)	! block 4
	flw	f8, -20(sp)	! block 4
	flw	f10, -24(sp)	! block 4
	lw	tmp, 0(t6)	! block 4
	jalr	zero, tmp, 0	! block 4
beq_else.10208:
	lw	t6, -32(sp)	! block 5
	mv	t0, s0	! block 5
	mv	t1, s2	! block 5
	fmv	f0, f10	! block 5
	fmv	f1, f9	! block 5
	fmv	f2, f8	! block 5
	lw	s2, -4(sp)	! block 5
	lw	s1, -8(sp)	! block 5
	lw	s0, -12(sp)	! block 5
	flw	f9, -16(sp)	! block 5
	flw	f8, -20(sp)	! block 5
	flw	f10, -24(sp)	! block 5
	lw	tmp, 0(t6)	! block 5
	jalr	zero, tmp, 0	! block 5
solver_rect_fast.2722:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
	fsw	f9, -16(sp)	! block 1
	fsw	f8, -20(sp)	! block 1
	fsw	f12, -24(sp)	! block 1
	fsw	f11, -28(sp)	! block 1
	fsw	f10, -32(sp)	! block 1
	mv	s2, t0	! block 1
	mv	s1, t1	! block 1
	mv	s0, t2	! block 1
	fmv	f10, f0	! block 1
	fmv	f9, f1	! block 1
	fmv	f8, f2	! block 1
	lw	t0, 4(t6)	! block 1
	sw	t0, -36(sp)	! block 1
	flw	f0, 0(s0)	! block 1
	fsub	f0, f0, f10	! block 1
	flw	f1, 4(s0)	! block 1
	fmul	f11, f0, f1	! block 1
	flw	f0, 4(s1)	! block 1
	fmul	f0, f0, f11	! block 1
	fadd	f0, f0, f9	! block 1
	fabs	f12, f0	! block 1
	mv	t0, s2	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_b.2596	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	fless	t0, f12, f0	! block 1
	bne	t0, zero, beq_else.10209	
	li	t0, 0	! block 2
	jal	zero, beq_cont.10210	
beq_else.10209:
	flw	f0, 8(s1)	! block 3
	fmul	f0, f0, f11	! block 3
	fadd	f0, f0, f8	! block 3
	fabs	f12, f0	! block 3
	mv	t0, s2	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_c.2598	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
	fless	t0, f12, f0	! block 3
	bne	t0, zero, beq_else.10211	
	li	t0, 0	! block 4
	jal	zero, beq_cont.10212	
beq_else.10211:
	flw	f0, 4(s0)	! block 5
	fiszero	t0, f0	! block 5
	xori	t0, t0, 1	! block 5
beq_cont.10212:
beq_cont.10210:
	bne	t0, zero, beq_else.10213	
	flw	f0, 8(s0)	! block 8
	fsub	f0, f0, f9	! block 8
	flw	f1, 12(s0)	! block 8
	fmul	f11, f0, f1	! block 8
	flw	f0, 0(s1)	! block 8
	fmul	f0, f0, f11	! block 8
	fadd	f0, f0, f10	! block 8
	fabs	f12, f0	! block 8
	mv	t0, s2	! block 8
	subi	sp, sp, 40	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, o_param_a.2594	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 40	! block 8
	fless	t0, f12, f0	! block 8
	bne	t0, zero, beq_else.10214	
	li	t0, 0	! block 10
	jal	zero, beq_cont.10215	
beq_else.10214:
	flw	f0, 8(s1)	! block 11
	fmul	f0, f0, f11	! block 11
	fadd	f0, f0, f8	! block 11
	fabs	f12, f0	! block 11
	mv	t0, s2	! block 11
	subi	sp, sp, 40	! block 11
	sw	ra, 0(sp)	! block 11
	jal	ra, o_param_c.2598	! block 11
	lw	ra, 0(sp)	! block 11
	addi	sp, sp, 40	! block 11
	fless	t0, f12, f0	! block 11
	bne	t0, zero, beq_else.10216	
	li	t0, 0	! block 12
	jal	zero, beq_cont.10217	
beq_else.10216:
	flw	f0, 12(s0)	! block 13
	fiszero	t0, f0	! block 13
	xori	t0, t0, 1	! block 13
beq_cont.10217:
beq_cont.10215:
	bne	t0, zero, beq_else.10218	
	flw	f0, 16(s0)	! block 16
	fsub	f0, f0, f8	! block 16
	flw	f1, 20(s0)	! block 16
	fmul	f8, f0, f1	! block 16
	flw	f0, 0(s1)	! block 16
	fmul	f0, f0, f8	! block 16
	fadd	f0, f0, f10	! block 16
	fabs	f10, f0	! block 16
	mv	t0, s2	! block 16
	subi	sp, sp, 40	! block 16
	sw	ra, 0(sp)	! block 16
	jal	ra, o_param_a.2594	! block 16
	lw	ra, 0(sp)	! block 16
	addi	sp, sp, 40	! block 16
	fless	t0, f10, f0	! block 16
	bne	t0, zero, beq_else.10219	
	li	t0, 0	! block 18
	jal	zero, beq_cont.10220	
beq_else.10219:
	flw	f0, 4(s1)	! block 19
	fmul	f0, f0, f8	! block 19
	fadd	f0, f0, f9	! block 19
	fabs	f9, f0	! block 19
	mv	t0, s2	! block 19
	subi	sp, sp, 40	! block 19
	sw	ra, 0(sp)	! block 19
	jal	ra, o_param_b.2596	! block 19
	lw	ra, 0(sp)	! block 19
	addi	sp, sp, 40	! block 19
	fless	t0, f9, f0	! block 19
	bne	t0, zero, beq_else.10221	
	li	t0, 0	! block 20
	jal	zero, beq_cont.10222	
beq_else.10221:
	flw	f0, 20(s0)	! block 21
	fiszero	t0, f0	! block 21
	xori	t0, t0, 1	! block 21
beq_cont.10222:
beq_cont.10220:
	bne	t0, zero, beq_else.10223	
	li	t0, 0	! block 24
	lw	s2, -4(sp)	! block 24
	lw	s1, -8(sp)	! block 24
	lw	s0, -12(sp)	! block 24
	flw	f9, -16(sp)	! block 24
	flw	f8, -20(sp)	! block 24
	flw	f12, -24(sp)	! block 24
	flw	f11, -28(sp)	! block 24
	flw	f10, -32(sp)	! block 24
	ret
beq_else.10223:
	lw	t0, -36(sp)	! block 25
	fsw	f8, 0(t0)	! block 25
	li	t0, 3	! block 25
	lw	s2, -4(sp)	! block 25
	lw	s1, -8(sp)	! block 25
	lw	s0, -12(sp)	! block 25
	flw	f9, -16(sp)	! block 25
	flw	f8, -20(sp)	! block 25
	flw	f12, -24(sp)	! block 25
	flw	f11, -28(sp)	! block 25
	flw	f10, -32(sp)	! block 25
	ret
beq_else.10218:
	lw	t0, -36(sp)	! block 17
	fsw	f11, 0(t0)	! block 17
	li	t0, 2	! block 17
	lw	s2, -4(sp)	! block 17
	lw	s1, -8(sp)	! block 17
	lw	s0, -12(sp)	! block 17
	flw	f9, -16(sp)	! block 17
	flw	f8, -20(sp)	! block 17
	flw	f12, -24(sp)	! block 17
	flw	f11, -28(sp)	! block 17
	flw	f10, -32(sp)	! block 17
	ret
beq_else.10213:
	lw	t0, -36(sp)	! block 9
	fsw	f11, 0(t0)	! block 9
	li	t0, 1	! block 9
	lw	s2, -4(sp)	! block 9
	lw	s1, -8(sp)	! block 9
	lw	s0, -12(sp)	! block 9
	flw	f9, -16(sp)	! block 9
	flw	f8, -20(sp)	! block 9
	flw	f12, -24(sp)	! block 9
	flw	f11, -28(sp)	! block 9
	flw	f10, -32(sp)	! block 9
	ret
solver_surface_fast.2729:
	lw	t2, 4(t6)	! block 1
	flw	f3, 0(t1)	! block 1
	fisneg	t0, f3	! block 1
	bne	t0, zero, beq_else.10224	
	li	t0, 0	! block 2
	ret
beq_else.10224:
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
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
	fsw	f9, -16(sp)	! block 1
	fsw	f8, -20(sp)	! block 1
	fsw	f10, -24(sp)	! block 1
	mv	s1, t0	! block 1
	mv	s0, t1	! block 1
	lw	s2, 4(t6)	! block 1
	flw	f10, 0(s0)	! block 1
	fiszero	t0, f10	! block 1
	bne	t0, zero, beq_else.10225	
	flw	f3, 4(s0)	! block 2
	fmul	f4, f3, f0	! block 2
	flw	f3, 8(s0)	! block 2
	fmul	f3, f3, f1	! block 2
	fadd	f4, f4, f3	! block 2
	flw	f3, 12(s0)	! block 2
	fmul	f3, f3, f2	! block 2
	fadd	f9, f4, f3	! block 2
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
	bne	t0, t1, beq_else.10226	
	la	tmp, l.6251	
	flw	f0, 0(tmp)	! block 4
	fsub	f8, f8, f0	! block 4
	jal	zero, beq_cont.10227	
beq_else.10226:
beq_cont.10227:
	fsqr	f1, f9	! block 6
	fmul	f0, f10, f8	! block 6
	fsub	f8, f1, f0	! block 6
	fispos	t0, f8	! block 6
	bne	t0, zero, beq_else.10228	
	li	t0, 0	! block 7
	lw	s2, -4(sp)	! block 7
	lw	s1, -8(sp)	! block 7
	lw	s0, -12(sp)	! block 7
	flw	f9, -16(sp)	! block 7
	flw	f8, -20(sp)	! block 7
	flw	f10, -24(sp)	! block 7
	ret
beq_else.10228:
	mv	t0, s1	! block 8
	subi	sp, sp, 32	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, o_isinvert.2590	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 32	! block 8
	bne	t0, zero, beq_else.10229	
	fsqrt	f0, f8	! block 9
	fsub	f1, f9, f0	! block 9
	flw	f0, 16(s0)	! block 9
	fmul	f0, f1, f0	! block 9
	fsw	f0, 0(s2)	! block 9
	jal	zero, beq_cont.10230	
beq_else.10229:
	fsqrt	f0, f8	! block 10
	fadd	f1, f0, f9	! block 10
	flw	f0, 16(s0)	! block 10
	fmul	f0, f1, f0	! block 10
	fsw	f0, 0(s2)	! block 10
beq_cont.10230:
	li	t0, 1	! block 11
	lw	s2, -4(sp)	! block 11
	lw	s1, -8(sp)	! block 11
	lw	s0, -12(sp)	! block 11
	flw	f9, -16(sp)	! block 11
	flw	f8, -20(sp)	! block 11
	flw	f10, -24(sp)	! block 11
	ret
beq_else.10225:
	li	t0, 0	! block 3
	lw	s2, -4(sp)	! block 3
	lw	s1, -8(sp)	! block 3
	lw	s0, -12(sp)	! block 3
	flw	f9, -16(sp)	! block 3
	flw	f8, -20(sp)	! block 3
	flw	f10, -24(sp)	! block 3
	ret
solver_fast.2741:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
	fsw	f9, -16(sp)	! block 1
	fsw	f8, -20(sp)	! block 1
	fsw	f10, -24(sp)	! block 1
	mv	s2, t0	! block 1
	sw	t1, -28(sp)	! block 1
	mv	s1, t2	! block 1
	lw	t0, 16(t6)	! block 1
	sw	t0, -32(sp)	! block 1
	lw	t0, 12(t6)	! block 1
	sw	t0, -36(sp)	! block 1
	lw	t0, 8(t6)	! block 1
	sw	t0, -40(sp)	! block 1
	lw	t1, 4(t6)	! block 1
	slli	t0, s2, 2	! block 1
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
	slli	t1, s2, 2	! block 1
	add	t0, t0, t1	! block 1
	lw	s1, 0(t0)	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_form.2586	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	li	t1, 1	! block 1
	bne	t0, t1, beq_else.10231	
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
	lw	s2, -4(sp)	! block 2
	lw	s1, -8(sp)	! block 2
	lw	s0, -12(sp)	! block 2
	flw	f9, -16(sp)	! block 2
	flw	f8, -20(sp)	! block 2
	flw	f10, -24(sp)	! block 2
	lw	tmp, 0(t6)	! block 2
	jalr	zero, tmp, 0	! block 2
beq_else.10231:
	li	t1, 2	! block 3
	bne	t0, t1, beq_else.10232	
	lw	t6, -32(sp)	! block 4
	mv	t0, s0	! block 4
	mv	t1, s1	! block 4
	fmv	f0, f10	! block 4
	fmv	f1, f9	! block 4
	fmv	f2, f8	! block 4
	lw	s2, -4(sp)	! block 4
	lw	s1, -8(sp)	! block 4
	lw	s0, -12(sp)	! block 4
	flw	f9, -16(sp)	! block 4
	flw	f8, -20(sp)	! block 4
	flw	f10, -24(sp)	! block 4
	lw	tmp, 0(t6)	! block 4
	jalr	zero, tmp, 0	! block 4
beq_else.10232:
	lw	t6, -36(sp)	! block 5
	mv	t0, s0	! block 5
	mv	t1, s1	! block 5
	fmv	f0, f10	! block 5
	fmv	f1, f9	! block 5
	fmv	f2, f8	! block 5
	lw	s2, -4(sp)	! block 5
	lw	s1, -8(sp)	! block 5
	lw	s0, -12(sp)	! block 5
	flw	f9, -16(sp)	! block 5
	flw	f8, -20(sp)	! block 5
	flw	f10, -24(sp)	! block 5
	lw	tmp, 0(t6)	! block 5
	jalr	zero, tmp, 0	! block 5
solver_surface_fast2.2745:
	lw	t3, 4(t6)	! block 1
	flw	f0, 0(t1)	! block 1
	fisneg	t0, f0	! block 1
	bne	t0, zero, beq_else.10233	
	li	t0, 0	! block 2
	ret
beq_else.10233:
	flw	f1, 0(t1)	! block 3
	flw	f0, 12(t2)	! block 3
	fmul	f0, f1, f0	! block 3
	fsw	f0, 0(t3)	! block 3
	li	t0, 1	! block 3
	ret
solver_second_fast2.2752:
	sw	s1, -4(sp)	! block 1
	sw	s0, -8(sp)	! block 1
	fsw	f9, -12(sp)	! block 1
	fsw	f8, -16(sp)	! block 1
	mv	s0, t1	! block 1
	lw	s1, 4(t6)	! block 1
	flw	f4, 0(s0)	! block 1
	fiszero	t1, f4	! block 1
	bne	t1, zero, beq_else.10234	
	flw	f3, 4(s0)	! block 2
	fmul	f3, f3, f0	! block 2
	flw	f0, 8(s0)	! block 2
	fmul	f0, f0, f1	! block 2
	fadd	f1, f3, f0	! block 2
	flw	f0, 12(s0)	! block 2
	fmul	f0, f0, f2	! block 2
	fadd	f9, f1, f0	! block 2
	flw	f0, 12(t2)	! block 2
	fsqr	f1, f9	! block 2
	fmul	f0, f4, f0	! block 2
	fsub	f8, f1, f0	! block 2
	fispos	t1, f8	! block 2
	bne	t1, zero, beq_else.10235	
	li	t0, 0	! block 4
	lw	s1, -4(sp)	! block 4
	lw	s0, -8(sp)	! block 4
	flw	f9, -12(sp)	! block 4
	flw	f8, -16(sp)	! block 4
	ret
beq_else.10235:
	subi	sp, sp, 24	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, o_isinvert.2590	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 24	! block 5
	bne	t0, zero, beq_else.10236	
	fsqrt	f0, f8	! block 6
	fsub	f1, f9, f0	! block 6
	flw	f0, 16(s0)	! block 6
	fmul	f0, f1, f0	! block 6
	fsw	f0, 0(s1)	! block 6
	jal	zero, beq_cont.10237	
beq_else.10236:
	fsqrt	f0, f8	! block 7
	fadd	f1, f0, f9	! block 7
	flw	f0, 16(s0)	! block 7
	fmul	f0, f1, f0	! block 7
	fsw	f0, 0(s1)	! block 7
beq_cont.10237:
	li	t0, 1	! block 8
	lw	s1, -4(sp)	! block 8
	lw	s0, -8(sp)	! block 8
	flw	f9, -12(sp)	! block 8
	flw	f8, -16(sp)	! block 8
	ret
beq_else.10234:
	li	t0, 0	! block 3
	lw	s1, -4(sp)	! block 3
	lw	s0, -8(sp)	! block 3
	flw	f9, -12(sp)	! block 3
	flw	f8, -16(sp)	! block 3
	ret
solver_fast2.2759:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
	fsw	f9, -16(sp)	! block 1
	fsw	f8, -20(sp)	! block 1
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
	bne	t0, t1, beq_else.10238	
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
	lw	s2, -4(sp)	! block 2
	lw	s1, -8(sp)	! block 2
	lw	s0, -12(sp)	! block 2
	flw	f9, -16(sp)	! block 2
	flw	f8, -20(sp)	! block 2
	flw	f10, -24(sp)	! block 2
	lw	tmp, 0(t6)	! block 2
	jalr	zero, tmp, 0	! block 2
beq_else.10238:
	li	t1, 2	! block 3
	bne	t0, t1, beq_else.10239	
	lw	t6, -32(sp)	! block 4
	mv	t0, s1	! block 4
	mv	t1, s2	! block 4
	mv	t2, s0	! block 4
	fmv	f0, f10	! block 4
	fmv	f1, f9	! block 4
	fmv	f2, f8	! block 4
	lw	s2, -4(sp)	! block 4
	lw	s1, -8(sp)	! block 4
	lw	s0, -12(sp)	! block 4
	flw	f9, -16(sp)	! block 4
	flw	f8, -20(sp)	! block 4
	flw	f10, -24(sp)	! block 4
	lw	tmp, 0(t6)	! block 4
	jalr	zero, tmp, 0	! block 4
beq_else.10239:
	lw	t6, -36(sp)	! block 5
	mv	t0, s1	! block 5
	mv	t1, s2	! block 5
	mv	t2, s0	! block 5
	fmv	f0, f10	! block 5
	fmv	f1, f9	! block 5
	fmv	f2, f8	! block 5
	lw	s2, -4(sp)	! block 5
	lw	s1, -8(sp)	! block 5
	lw	s0, -12(sp)	! block 5
	flw	f9, -16(sp)	! block 5
	flw	f8, -20(sp)	! block 5
	flw	f10, -24(sp)	! block 5
	lw	tmp, 0(t6)	! block 5
	jalr	zero, tmp, 0	! block 5
setup_rect_table.2762:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
	mv	s1, t0	! block 1
	mv	s2, t1	! block 1
	li	t0, 6	! block 1
	la	tmp, l.6269	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	mv	s0, t0	! block 1
	flw	f0, 0(s1)	! block 1
	fiszero	t0, f0	! block 1
	bne	t0, zero, beq_else.10240	
	mv	t0, s2	! block 2
	subi	sp, sp, 16	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, o_isinvert.2590	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 16	! block 2
	flw	f0, 0(s1)	! block 2
	fisneg	t1, f0	! block 2
	xor	t0, t0, t1	! block 2
	sw	t0, -16(sp)	! block 2
	mv	t0, s2	! block 2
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
	la	tmp, l.6251	
	flw	f0, 0(tmp)	! block 2
	flw	f1, 0(s1)	! block 2
	finv	f1, f1	! block 2
	fmul	f0, f0, f1	! block 2
	fsw	f0, 4(s0)	! block 2
	jal	zero, beq_cont.10241	
beq_else.10240:
	la	tmp, l.6269	
	flw	f0, 0(tmp)	! block 3
	fsw	f0, 4(s0)	! block 3
beq_cont.10241:
	flw	f0, 4(s1)	! block 4
	fiszero	t0, f0	! block 4
	bne	t0, zero, beq_else.10242	
	mv	t0, s2	! block 5
	subi	sp, sp, 24	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, o_isinvert.2590	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 24	! block 5
	flw	f0, 4(s1)	! block 5
	fisneg	t1, f0	! block 5
	xor	t0, t0, t1	! block 5
	sw	t0, -20(sp)	! block 5
	mv	t0, s2	! block 5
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
	la	tmp, l.6251	
	flw	f0, 0(tmp)	! block 5
	flw	f1, 4(s1)	! block 5
	finv	f1, f1	! block 5
	fmul	f0, f0, f1	! block 5
	fsw	f0, 12(s0)	! block 5
	jal	zero, beq_cont.10243	
beq_else.10242:
	la	tmp, l.6269	
	flw	f0, 0(tmp)	! block 6
	fsw	f0, 12(s0)	! block 6
beq_cont.10243:
	flw	f0, 8(s1)	! block 7
	fiszero	t0, f0	! block 7
	bne	t0, zero, beq_else.10244	
	mv	t0, s2	! block 8
	subi	sp, sp, 24	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, o_isinvert.2590	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 24	! block 8
	flw	f0, 8(s1)	! block 8
	fisneg	t1, f0	! block 8
	xor	t0, t0, t1	! block 8
	sw	t0, -24(sp)	! block 8
	mv	t0, s2	! block 8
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
	la	tmp, l.6251	
	flw	f0, 0(tmp)	! block 8
	flw	f1, 8(s1)	! block 8
	finv	f1, f1	! block 8
	fmul	f0, f0, f1	! block 8
	fsw	f0, 20(s0)	! block 8
	jal	zero, beq_cont.10245	
beq_else.10244:
	la	tmp, l.6269	
	flw	f0, 0(tmp)	! block 9
	fsw	f0, 20(s0)	! block 9
beq_cont.10245:
	mv	t0, s0	! block 10
	lw	s2, -4(sp)	! block 10
	lw	s1, -8(sp)	! block 10
	lw	s0, -12(sp)	! block 10
	ret
setup_surface_table.2765:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
	fsw	f9, -16(sp)	! block 1
	fsw	f8, -20(sp)	! block 1
	mv	s2, t0	! block 1
	mv	s0, t1	! block 1
	li	t0, 4	! block 1
	la	tmp, l.6269	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	mv	s1, t0	! block 1
	flw	f8, 0(s2)	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_a.2594	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	fmul	f9, f8, f0	! block 1
	flw	f8, 4(s2)	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_b.2596	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	fmul	f0, f8, f0	! block 1
	fadd	f9, f9, f0	! block 1
	flw	f8, 8(s2)	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_c.2598	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	fmul	f0, f8, f0	! block 1
	fadd	f8, f9, f0	! block 1
	fispos	t0, f8	! block 1
	bne	t0, zero, beq_else.10246	
	la	tmp, l.6269	
	flw	f0, 0(tmp)	! block 2
	fsw	f0, 0(s1)	! block 2
	jal	zero, beq_cont.10247	
beq_else.10246:
	la	tmp, l.6329	
	flw	f1, 0(tmp)	! block 3
	finv	f0, f8	! block 3
	fmul	f0, f1, f0	! block 3
	fsw	f0, 0(s1)	! block 3
	mv	t0, s0	! block 3
	subi	sp, sp, 24	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_a.2594	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 24	! block 3
	finv	f1, f8	! block 3
	fmul	f0, f0, f1	! block 3
	fneg	f0, f0	! block 3
	fsw	f0, 4(s1)	! block 3
	mv	t0, s0	! block 3
	subi	sp, sp, 24	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_b.2596	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 24	! block 3
	finv	f1, f8	! block 3
	fmul	f0, f0, f1	! block 3
	fneg	f0, f0	! block 3
	fsw	f0, 8(s1)	! block 3
	mv	t0, s0	! block 3
	subi	sp, sp, 24	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_c.2598	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 24	! block 3
	finv	f1, f8	! block 3
	fmul	f0, f0, f1	! block 3
	fneg	f0, f0	! block 3
	fsw	f0, 12(s1)	! block 3
beq_cont.10247:
	mv	t0, s1	! block 4
	lw	s2, -4(sp)	! block 4
	lw	s1, -8(sp)	! block 4
	lw	s0, -12(sp)	! block 4
	flw	f9, -16(sp)	! block 4
	flw	f8, -20(sp)	! block 4
	ret
setup_second_table.2768:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
	fsw	f9, -16(sp)	! block 1
	fsw	f8, -20(sp)	! block 1
	fsw	f13, -24(sp)	! block 1
	fsw	f12, -28(sp)	! block 1
	fsw	f11, -32(sp)	! block 1
	fsw	f10, -36(sp)	! block 1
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
	mv	s2, t0	! block 1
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
	fneg	f11, f0	! block 1
	flw	f9, 4(s0)	! block 1
	mv	t0, s1	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_b.2596	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	fmul	f0, f9, f0	! block 1
	fneg	f10, f0	! block 1
	flw	f9, 8(s0)	! block 1
	mv	t0, s1	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_c.2598	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	fmul	f0, f9, f0	! block 1
	fneg	f9, f0	! block 1
	fsw	f8, 0(s2)	! block 1
	mv	t0, s1	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_isrot.2592	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	bne	t0, zero, beq_else.10248	
	fsw	f11, 4(s2)	! block 2
	fsw	f10, 8(s2)	! block 2
	fsw	f9, 12(s2)	! block 2
	jal	zero, beq_cont.10249	
beq_else.10248:
	flw	f12, 8(s0)	! block 3
	mv	t0, s1	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_r2.2620	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
	fmul	f13, f12, f0	! block 3
	flw	f12, 4(s0)	! block 3
	mv	t0, s1	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_r3.2622	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
	fmul	f0, f12, f0	! block 3
	fadd	f0, f13, f0	! block 3
	fhalf	f0, f0	! block 3
	fsub	f0, f11, f0	! block 3
	fsw	f0, 4(s2)	! block 3
	flw	f11, 8(s0)	! block 3
	mv	t0, s1	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_r1.2618	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
	fmul	f12, f11, f0	! block 3
	flw	f11, 0(s0)	! block 3
	mv	t0, s1	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_r3.2622	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
	fmul	f0, f11, f0	! block 3
	fadd	f0, f12, f0	! block 3
	fhalf	f0, f0	! block 3
	fsub	f0, f10, f0	! block 3
	fsw	f0, 8(s2)	! block 3
	flw	f10, 4(s0)	! block 3
	mv	t0, s1	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_r1.2618	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
	fmul	f11, f10, f0	! block 3
	flw	f10, 0(s0)	! block 3
	mv	t0, s1	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_r2.2620	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
	fmul	f0, f10, f0	! block 3
	fadd	f0, f11, f0	! block 3
	fhalf	f0, f0	! block 3
	fsub	f0, f9, f0	! block 3
	fsw	f0, 12(s2)	! block 3
beq_cont.10249:
	fiszero	t0, f8	! block 4
	bne	t0, zero, beq_else.10250	
	la	tmp, l.6251	
	flw	f1, 0(tmp)	! block 5
	finv	f0, f8	! block 5
	fmul	f0, f1, f0	! block 5
	fsw	f0, 16(s2)	! block 5
	jal	zero, beq_cont.10251	
beq_else.10250:
beq_cont.10251:
	mv	t0, s2	! block 7
	lw	s2, -4(sp)	! block 7
	lw	s1, -8(sp)	! block 7
	lw	s0, -12(sp)	! block 7
	flw	f9, -16(sp)	! block 7
	flw	f8, -20(sp)	! block 7
	flw	f13, -24(sp)	! block 7
	flw	f12, -28(sp)	! block 7
	flw	f11, -32(sp)	! block 7
	flw	f10, -36(sp)	! block 7
	ret
iter_setup_dirvec_constants.2771:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
	lw	t2, 4(t6)	! block 1
	sw	t2, -16(sp)	! block 1
	mv	s2, t0	! block 1
	mv	s0, t1	! block 1
loop.6873:
	blt	s0, zero, bge_else.10252	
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
	bne	t0, t1, beq_else.10253	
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
	jal	zero, beq_cont.10254	
beq_else.10253:
	li	t1, 2	! block 6
	bne	t0, t1, beq_else.10255	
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
	jal	zero, beq_cont.10256	
beq_else.10255:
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
beq_cont.10256:
beq_cont.10254:
	subi	t0, s0, 1	! block 10
	mv	t1, s2	! block 10
	mv	s2, t1	! block 10
	mv	s0, t0	! block 10
	beq zero, zero, 	loop.6873
bge_else.10252:
	lw	s2, -4(sp)	! block 4
	lw	s1, -8(sp)	! block 4
	lw	s0, -12(sp)	! block 4
	ret
setup_dirvec_constants.2774:
	lw	t1, 8(t6)	! block 1
	lw	t6, 4(t6)	! block 1
	lw	t1, 0(t1)	! block 1
	subi	t1, t1, 1	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	zero, tmp, 0	! block 1
setup_startp_constants.2776:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
	fsw	f8, -16(sp)	! block 1
	lw	t2, 4(t6)	! block 1
	sw	t2, -20(sp)	! block 1
	mv	s2, t0	! block 1
	sw	t1, -24(sp)	! block 1
loop.6892:
	lw	t0, -24(sp)	! block 2
	blt	t0, zero, bge_else.10257	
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
	bne	t1, t0, beq_else.10258	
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
	jal	zero, beq_cont.10259	
beq_else.10258:
	lw	t1, -28(sp)	! block 6
	blt	t0, t1, bge_else.10260	
	jal	zero, bge_cont.10261	
bge_else.10260:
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
	bne	t1, t0, beq_else.10262	
	la	tmp, l.6251	
	flw	f1, 0(tmp)	! block 9
	fsub	f0, f0, f1	! block 9
	jal	zero, beq_cont.10263	
beq_else.10262:
beq_cont.10263:
	fsw	f0, 12(s0)	! block 11
bge_cont.10261:
beq_cont.10259:
	lw	t0, -24(sp)	! block 13
	subi	t1, t0, 1	! block 13
	mv	t0, s2	! block 13
	mv	s2, t0	! block 13
	sw	t1, -24(sp)	! block 13
	beq zero, zero, 	loop.6892
bge_else.10257:
	lw	s2, -4(sp)	! block 4
	lw	s1, -8(sp)	! block 4
	lw	s0, -12(sp)	! block 4
	flw	f8, -16(sp)	! block 4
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
	lw	s2, -4(sp)	! block 1
	lw	s1, -8(sp)	! block 1
	lw	s0, -12(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	zero, tmp, 0	! block 1
is_rect_outside.2781:
	sw	s0, -4(sp)	! block 1
	fsw	f9, -8(sp)	! block 1
	fsw	f8, -12(sp)	! block 1
	fsw	f10, -16(sp)	! block 1
	mv	s0, t0	! block 1
	fmv	f9, f1	! block 1
	fmv	f8, f2	! block 1
	fabs	f10, f0	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_a.2594	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	fless	t0, f10, f0	! block 1
	bne	t0, zero, beq_else.10264	
	li	t0, 0	! block 2
	jal	zero, beq_cont.10265	
beq_else.10264:
	fabs	f9, f9	! block 3
	mv	t0, s0	! block 3
	subi	sp, sp, 24	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_b.2596	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 24	! block 3
	fless	t0, f9, f0	! block 3
	bne	t0, zero, beq_else.10266	
	li	t0, 0	! block 4
	jal	zero, beq_cont.10267	
beq_else.10266:
	fabs	f8, f8	! block 5
	mv	t0, s0	! block 5
	subi	sp, sp, 24	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, o_param_c.2598	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 24	! block 5
	fless	t0, f8, f0	! block 5
beq_cont.10267:
beq_cont.10265:
	bne	t0, zero, beq_else.10268	
	mv	t0, s0	! block 8
	subi	sp, sp, 24	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, o_isinvert.2590	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 24	! block 8
	xori	t0, t0, 1	! block 8
	lw	s0, -4(sp)	! block 8
	flw	f9, -8(sp)	! block 8
	flw	f8, -12(sp)	! block 8
	flw	f10, -16(sp)	! block 8
	ret
beq_else.10268:
	mv	t0, s0	! block 9
	lw	s0, -4(sp)	! block 9
	flw	f9, -8(sp)	! block 9
	flw	f8, -12(sp)	! block 9
	flw	f10, -16(sp)	! block 9
	jal	zero, o_isinvert.2590	! block 9
is_plane_outside.2786:
	sw	s0, -4(sp)	! block 1
	fsw	f9, -8(sp)	! block 1
	fsw	f8, -12(sp)	! block 1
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
	xori	t0, t0, 1	! block 1
	lw	s0, -4(sp)	! block 1
	flw	f9, -8(sp)	! block 1
	flw	f8, -12(sp)	! block 1
	flw	f10, -16(sp)	! block 1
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
	bne	t0, t1, beq_else.10269	
	la	tmp, l.6251	
	flw	f0, 0(tmp)	! block 2
	fsub	f8, f8, f0	! block 2
	jal	zero, beq_cont.10270	
beq_else.10269:
beq_cont.10270:
	mv	t0, s0	! block 4
	subi	sp, sp, 16	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, o_isinvert.2590	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 16	! block 4
	fisneg	t1, f8	! block 4
	xor	t0, t0, t1	! block 4
	xori	t0, t0, 1	! block 4
	lw	s0, -4(sp)	! block 4
	flw	f8, -8(sp)	! block 4
	ret
is_outside.2796:
	sw	s0, -4(sp)	! block 1
	fsw	f9, -8(sp)	! block 1
	fsw	f8, -12(sp)	! block 1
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
	bne	t0, t1, beq_else.10271	
	mv	t0, s0	! block 2
	fmv	f0, f10	! block 2
	fmv	f1, f9	! block 2
	fmv	f2, f8	! block 2
	lw	s0, -4(sp)	! block 2
	flw	f9, -8(sp)	! block 2
	flw	f8, -12(sp)	! block 2
	flw	f10, -16(sp)	! block 2
	jal	zero, is_rect_outside.2781	! block 2
beq_else.10271:
	li	t1, 2	! block 3
	bne	t0, t1, beq_else.10272	
	mv	t0, s0	! block 4
	fmv	f0, f10	! block 4
	fmv	f1, f9	! block 4
	fmv	f2, f8	! block 4
	lw	s0, -4(sp)	! block 4
	flw	f9, -8(sp)	! block 4
	flw	f8, -12(sp)	! block 4
	flw	f10, -16(sp)	! block 4
	jal	zero, is_plane_outside.2786	! block 4
beq_else.10272:
	mv	t0, s0	! block 5
	fmv	f0, f10	! block 5
	fmv	f1, f9	! block 5
	fmv	f2, f8	! block 5
	lw	s0, -4(sp)	! block 5
	flw	f9, -8(sp)	! block 5
	flw	f8, -12(sp)	! block 5
	flw	f10, -16(sp)	! block 5
	jal	zero, is_second_outside.2791	! block 5
check_all_inside.2801:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
	fsw	f9, -16(sp)	! block 1
	fsw	f8, -20(sp)	! block 1
	fsw	f10, -24(sp)	! block 1
	fmv	f10, f0	! block 1
	fmv	f9, f1	! block 1
	fmv	f8, f2	! block 1
	lw	s2, 4(t6)	! block 1
	mv	s0, t0	! block 1
	mv	s1, t1	! block 1
loop.6962:
	slli	t0, s0, 2	! block 2
	add	t0, s1, t0	! block 2
	lw	t1, 0(t0)	! block 2
	li	t0, -1	! block 2
	bne	t1, t0, beq_else.10273	
	li	t0, 1	! block 3
	lw	s2, -4(sp)	! block 3
	lw	s1, -8(sp)	! block 3
	lw	s0, -12(sp)	! block 3
	flw	f9, -16(sp)	! block 3
	flw	f8, -20(sp)	! block 3
	flw	f10, -24(sp)	! block 3
	ret
beq_else.10273:
	slli	t0, t1, 2	! block 4
	add	t0, s2, t0	! block 4
	lw	t0, 0(t0)	! block 4
	fmv	f0, f10	! block 4
	fmv	f1, f9	! block 4
	fmv	f2, f8	! block 4
	subi	sp, sp, 32	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, is_outside.2796	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 32	! block 4
	bne	t0, zero, beq_else.10274	
	addi	t1, s0, 1	! block 5
	mv	t0, s1	! block 5
	mv	s0, t1	! block 5
	mv	s1, t0	! block 5
	beq zero, zero, 	loop.6962
beq_else.10274:
	li	t0, 0	! block 6
	lw	s2, -4(sp)	! block 6
	lw	s1, -8(sp)	! block 6
	lw	s0, -12(sp)	! block 6
	flw	f9, -16(sp)	! block 6
	flw	f8, -20(sp)	! block 6
	flw	f10, -24(sp)	! block 6
	ret
shadow_check_and_group.2807:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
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
loop.6974:
	slli	t0, s1, 2	! block 2
	add	t0, s0, t0	! block 2
	lw	t0, 0(t0)	! block 2
	sw	t0, -40(sp)	! block 2
	li	t0, -1	! block 2
	lw	t1, -40(sp)	! block 2
	bne	t1, t0, beq_else.10275	
	li	t0, 0	! block 3
	lw	s2, -4(sp)	! block 3
	lw	s1, -8(sp)	! block 3
	lw	s0, -12(sp)	! block 3
	ret
beq_else.10275:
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
	bne	t0, zero, beq_else.10276	
	li	t1, 0	! block 5
	jal	zero, beq_cont.10277	
beq_else.10276:
	la	tmp, l.6980	
	flw	f0, 0(tmp)	! block 6
	fless	t1, f1, f0	! block 6
beq_cont.10277:
	li	t0, 0	! block 7
	bne	t1, zero, beq_else.10278	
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
	bne	t0, zero, beq_else.10279	
	li	t0, 0	! block 10
	lw	s2, -4(sp)	! block 10
	lw	s1, -8(sp)	! block 10
	lw	s0, -12(sp)	! block 10
	ret
beq_else.10279:
	addi	t1, s1, 1	! block 11
	mv	t0, s0	! block 11
	mv	s1, t1	! block 11
	mv	s0, t0	! block 11
	beq zero, zero, 	loop.6974
beq_else.10278:
	la	tmp, l.6981	
	flw	f0, 0(tmp)	! block 9
	fadd	f3, f0, f1	! block 9
	lw	t1, -32(sp)	! block 9
	flw	f0, 0(t1)	! block 9
	fmul	f0, f0, f3	! block 9
	flw	f1, 0(s2)	! block 9
	fadd	f0, f0, f1	! block 9
	lw	t1, -32(sp)	! block 9
	flw	f1, 4(t1)	! block 9
	fmul	f1, f1, f3	! block 9
	flw	f2, 4(s2)	! block 9
	fadd	f1, f1, f2	! block 9
	lw	t1, -32(sp)	! block 9
	flw	f2, 8(t1)	! block 9
	fmul	f2, f2, f3	! block 9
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
	bne	t0, zero, beq_else.10280	
	addi	t1, s1, 1	! block 12
	mv	t0, s0	! block 12
	mv	s1, t1	! block 12
	mv	s0, t0	! block 12
	beq zero, zero, 	loop.6974
beq_else.10280:
	li	t0, 1	! block 13
	lw	s2, -4(sp)	! block 13
	lw	s1, -8(sp)	! block 13
	lw	s0, -12(sp)	! block 13
	ret
shadow_check_one_or_group.2810:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
	lw	s2, 8(t6)	! block 1
	lw	t2, 4(t6)	! block 1
	sw	t2, -16(sp)	! block 1
	mv	s1, t0	! block 1
	mv	s0, t1	! block 1
loop.6999:
	slli	t0, s1, 2	! block 2
	add	t0, s0, t0	! block 2
	lw	t1, 0(t0)	! block 2
	li	t0, -1	! block 2
	bne	t1, t0, beq_else.10281	
	li	t0, 0	! block 3
	lw	s2, -4(sp)	! block 3
	lw	s1, -8(sp)	! block 3
	lw	s0, -12(sp)	! block 3
	ret
beq_else.10281:
	slli	t1, t1, 2	! block 4
	lw	t0, -16(sp)	! block 4
	add	t0, t0, t1	! block 4
	lw	t1, 0(t0)	! block 4
	mv	t6, s2	! block 4
	mv	t0, zero	! block 4
	subi	sp, sp, 24	! block 4
	sw	ra, 0(sp)	! block 4
	lw	tmp, 0(t6)	! block 4
	jalr	ra, tmp, 0	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 24	! block 4
	bne	t0, zero, beq_else.10282	
	addi	t1, s1, 1	! block 5
	mv	t0, s0	! block 5
	mv	s1, t1	! block 5
	mv	s0, t0	! block 5
	beq zero, zero, 	loop.6999
beq_else.10282:
	li	t0, 1	! block 6
	lw	s2, -4(sp)	! block 6
	lw	s1, -8(sp)	! block 6
	lw	s0, -12(sp)	! block 6
	ret
shadow_check_one_or_matrix.2813:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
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
loop.7006:
	slli	t0, s1, 2	! block 2
	add	t0, s0, t0	! block 2
	lw	s2, 0(t0)	! block 2
	lw	t0, 0(s2)	! block 2
	li	t1, -1	! block 2
	bne	t0, t1, beq_else.10283	
	li	t0, 0	! block 3
	lw	s2, -4(sp)	! block 3
	lw	s1, -8(sp)	! block 3
	lw	s0, -12(sp)	! block 3
	ret
beq_else.10283:
	li	t1, 99	! block 4
	bne	t0, t1, beq_else.10284	
	li	t0, 1	! block 5
	jal	zero, beq_cont.10285	
beq_else.10284:
	lw	t6, -16(sp)	! block 6
	lw	t1, -28(sp)	! block 6
	lw	t2, -32(sp)	! block 6
	subi	sp, sp, 40	! block 6
	sw	ra, 0(sp)	! block 6
	lw	tmp, 0(t6)	! block 6
	jalr	ra, tmp, 0	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 40	! block 6
	bne	t0, zero, beq_else.10286	
	li	t0, 0	! block 7
	jal	zero, beq_cont.10287	
beq_else.10286:
	lw	t0, -20(sp)	! block 8
	flw	f0, 0(t0)	! block 8
	la	tmp, l.7013	
	flw	f1, 0(tmp)	! block 8
	fless	t0, f0, f1	! block 8
	bne	t0, zero, beq_else.10288	
	li	t0, 0	! block 9
	jal	zero, beq_cont.10289	
beq_else.10288:
	li	t0, 1	! block 10
	lw	t6, -24(sp)	! block 10
	mv	t1, s2	! block 10
	subi	sp, sp, 40	! block 10
	sw	ra, 0(sp)	! block 10
	lw	tmp, 0(t6)	! block 10
	jalr	ra, tmp, 0	! block 10
	lw	ra, 0(sp)	! block 10
	addi	sp, sp, 40	! block 10
	bne	t0, zero, beq_else.10290	
	li	t0, 0	! block 11
	jal	zero, beq_cont.10291	
beq_else.10290:
	li	t0, 1	! block 12
beq_cont.10291:
beq_cont.10289:
beq_cont.10287:
beq_cont.10285:
	bne	t0, zero, beq_else.10292	
	addi	t1, s1, 1	! block 17
	mv	t0, s0	! block 17
	mv	s1, t1	! block 17
	mv	s0, t0	! block 17
	beq zero, zero, 	loop.7006
beq_else.10292:
	li	t0, 1	! block 18
	lw	t6, -24(sp)	! block 18
	mv	t1, s2	! block 18
	subi	sp, sp, 40	! block 18
	sw	ra, 0(sp)	! block 18
	lw	tmp, 0(t6)	! block 18
	jalr	ra, tmp, 0	! block 18
	lw	ra, 0(sp)	! block 18
	addi	sp, sp, 40	! block 18
	bne	t0, zero, beq_else.10293	
	addi	t1, s1, 1	! block 19
	mv	t0, s0	! block 19
	mv	s1, t1	! block 19
	mv	s0, t0	! block 19
	beq zero, zero, 	loop.7006
beq_else.10293:
	li	t0, 1	! block 20
	lw	s2, -4(sp)	! block 20
	lw	s1, -8(sp)	! block 20
	lw	s0, -12(sp)	! block 20
	ret
solve_each_element.2816:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
	fsw	f9, -16(sp)	! block 1
	fsw	f8, -20(sp)	! block 1
	fsw	f11, -24(sp)	! block 1
	fsw	f10, -28(sp)	! block 1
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
loop.7022:
	slli	t0, s2, 2	! block 2
	add	t0, s1, t0	! block 2
	lw	t0, 0(t0)	! block 2
	sw	t0, -68(sp)	! block 2
	li	t0, -1	! block 2
	lw	t1, -68(sp)	! block 2
	bne	t1, t0, beq_else.10294	
	lw	s2, -4(sp)	! block 3
	lw	s1, -8(sp)	! block 3
	lw	s0, -12(sp)	! block 3
	flw	f9, -16(sp)	! block 3
	flw	f8, -20(sp)	! block 3
	flw	f11, -24(sp)	! block 3
	flw	f10, -28(sp)	! block 3
	ret
beq_else.10294:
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
	bne	t0, zero, beq_else.10295	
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
	bne	t0, zero, beq_else.10296	
	lw	s2, -4(sp)	! block 7
	lw	s1, -8(sp)	! block 7
	lw	s0, -12(sp)	! block 7
	flw	f9, -16(sp)	! block 7
	flw	f8, -20(sp)	! block 7
	flw	f11, -24(sp)	! block 7
	flw	f10, -28(sp)	! block 7
	ret
beq_else.10296:
	addi	t2, s2, 1	! block 8
	mv	t1, s1	! block 8
	mv	t0, s0	! block 8
	mv	s2, t2	! block 8
	mv	s1, t1	! block 8
	mv	s0, t0	! block 8
	beq zero, zero, 	loop.7022
beq_else.10295:
	lw	t0, -40(sp)	! block 6
	flw	f1, 0(t0)	! block 6
	la	tmp, l.6269	
	flw	f0, 0(tmp)	! block 6
	fless	t0, f0, f1	! block 6
	bne	t0, zero, beq_else.10297	
	jal	zero, beq_cont.10298	
beq_else.10297:
	lw	t0, -32(sp)	! block 10
	flw	f0, 0(t0)	! block 10
	fless	t1, f1, f0	! block 10
	li	t0, 0	! block 10
	bne	t1, zero, beq_else.10299	
	jal	zero, beq_cont.10300	
beq_else.10299:
	la	tmp, l.6981	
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
	bne	t0, zero, beq_else.10301	
	jal	zero, beq_cont.10302	
beq_else.10301:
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
beq_cont.10302:
beq_cont.10300:
beq_cont.10298:
	addi	t2, s2, 1	! block 17
	mv	t1, s1	! block 17
	mv	t0, s0	! block 17
	mv	s2, t2	! block 17
	mv	s1, t1	! block 17
	mv	s0, t0	! block 17
	beq zero, zero, 	loop.7022
solve_one_or_network.2820:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
	lw	t3, 8(t6)	! block 1
	sw	t3, -16(sp)	! block 1
	lw	t3, 4(t6)	! block 1
	sw	t3, -20(sp)	! block 1
	mv	s1, t0	! block 1
	mv	s0, t1	! block 1
	mv	s2, t2	! block 1
loop.7055:
	slli	t0, s1, 2	! block 2
	add	t0, s0, t0	! block 2
	lw	t1, 0(t0)	! block 2
	li	t0, -1	! block 2
	bne	t1, t0, beq_else.10303	
	lw	s2, -4(sp)	! block 3
	lw	s1, -8(sp)	! block 3
	lw	s0, -12(sp)	! block 3
	ret
beq_else.10303:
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
	beq zero, zero, 	loop.7055
trace_or_matrix.2824:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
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
loop.7064:
	lw	t0, -36(sp)	! block 2
	slli	t0, t0, 2	! block 2
	add	t0, s2, t0	! block 2
	lw	s1, 0(t0)	! block 2
	lw	t0, 0(s1)	! block 2
	li	t1, -1	! block 2
	bne	t0, t1, beq_else.10304	
	lw	s2, -4(sp)	! block 3
	lw	s1, -8(sp)	! block 3
	lw	s0, -12(sp)	! block 3
	ret
beq_else.10304:
	li	t1, 99	! block 4
	bne	t0, t1, beq_else.10305	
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
	jal	zero, beq_cont.10306	
beq_else.10305:
	lw	t6, -28(sp)	! block 6
	mv	t1, s0	! block 6
	lw	t2, -20(sp)	! block 6
	subi	sp, sp, 40	! block 6
	sw	ra, 0(sp)	! block 6
	lw	tmp, 0(t6)	! block 6
	jalr	ra, tmp, 0	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 40	! block 6
	bne	t0, zero, beq_else.10307	
	jal	zero, beq_cont.10308	
beq_else.10307:
	lw	t0, -24(sp)	! block 8
	flw	f1, 0(t0)	! block 8
	lw	t0, -16(sp)	! block 8
	flw	f0, 0(t0)	! block 8
	fless	t0, f1, f0	! block 8
	bne	t0, zero, beq_else.10309	
	jal	zero, beq_cont.10310	
beq_else.10309:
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
beq_cont.10310:
beq_cont.10308:
beq_cont.10306:
	lw	t0, -36(sp)	! block 13
	addi	t2, t0, 1	! block 13
	mv	t1, s2	! block 13
	mv	t0, s0	! block 13
	sw	t2, -36(sp)	! block 13
	mv	s2, t1	! block 13
	mv	s0, t0	! block 13
	beq zero, zero, 	loop.7064
judge_intersection.2828:
	sw	s0, -4(sp)	! block 1
	mv	t1, t6	! block 1
	mv	t2, t0	! block 1
	lw	t6, 12(t1)	! block 1
	lw	s0, 8(t1)	! block 1
	lw	t0, 4(t1)	! block 1
	la	tmp, l.7081	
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
	la	tmp, l.7013	
	flw	f0, 0(tmp)	! block 1
	fless	t0, f0, f1	! block 1
	bne	t0, zero, beq_else.10311	
	li	t0, 0	! block 2
	lw	s0, -4(sp)	! block 2
	ret
beq_else.10311:
	la	tmp, l.7088	
	flw	f0, 0(tmp)	! block 3
	fless	t0, f1, f0	! block 3
	lw	s0, -4(sp)	! block 3
	ret
solve_each_element_fast.2830:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
	fsw	f9, -16(sp)	! block 1
	fsw	f8, -20(sp)	! block 1
	fsw	f11, -24(sp)	! block 1
	fsw	f10, -28(sp)	! block 1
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
loop.7089:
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
	bne	t1, t0, beq_else.10312	
	lw	s2, -4(sp)	! block 3
	lw	s1, -8(sp)	! block 3
	lw	s0, -12(sp)	! block 3
	flw	f9, -16(sp)	! block 3
	flw	f8, -20(sp)	! block 3
	flw	f11, -24(sp)	! block 3
	flw	f10, -28(sp)	! block 3
	ret
beq_else.10312:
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
	bne	t0, zero, beq_else.10313	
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
	bne	t0, zero, beq_else.10314	
	lw	s2, -4(sp)	! block 7
	lw	s1, -8(sp)	! block 7
	lw	s0, -12(sp)	! block 7
	flw	f9, -16(sp)	! block 7
	flw	f8, -20(sp)	! block 7
	flw	f11, -24(sp)	! block 7
	flw	f10, -28(sp)	! block 7
	ret
beq_else.10314:
	addi	t2, s2, 1	! block 8
	mv	t1, s1	! block 8
	mv	t0, s0	! block 8
	mv	s2, t2	! block 8
	mv	s1, t1	! block 8
	mv	s0, t0	! block 8
	beq zero, zero, 	loop.7089
beq_else.10313:
	lw	t0, -44(sp)	! block 6
	flw	f1, 0(t0)	! block 6
	la	tmp, l.6269	
	flw	f0, 0(tmp)	! block 6
	fless	t0, f0, f1	! block 6
	bne	t0, zero, beq_else.10315	
	jal	zero, beq_cont.10316	
beq_else.10315:
	lw	t0, -32(sp)	! block 10
	flw	f0, 0(t0)	! block 10
	fless	t1, f1, f0	! block 10
	li	t0, 0	! block 10
	bne	t1, zero, beq_else.10317	
	jal	zero, beq_cont.10318	
beq_else.10317:
	la	tmp, l.6981	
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
	bne	t0, zero, beq_else.10319	
	jal	zero, beq_cont.10320	
beq_else.10319:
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
beq_cont.10320:
beq_cont.10318:
beq_cont.10316:
	addi	t2, s2, 1	! block 17
	mv	t1, s1	! block 17
	mv	t0, s0	! block 17
	mv	s2, t2	! block 17
	mv	s1, t1	! block 17
	mv	s0, t0	! block 17
	beq zero, zero, 	loop.7089
solve_one_or_network_fast.2834:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
	lw	t3, 8(t6)	! block 1
	sw	t3, -16(sp)	! block 1
	lw	t3, 4(t6)	! block 1
	sw	t3, -20(sp)	! block 1
	mv	s1, t0	! block 1
	mv	s0, t1	! block 1
	mv	s2, t2	! block 1
loop.7122:
	slli	t0, s1, 2	! block 2
	add	t0, s0, t0	! block 2
	lw	t1, 0(t0)	! block 2
	li	t0, -1	! block 2
	bne	t1, t0, beq_else.10321	
	lw	s2, -4(sp)	! block 3
	lw	s1, -8(sp)	! block 3
	lw	s0, -12(sp)	! block 3
	ret
beq_else.10321:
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
	beq zero, zero, 	loop.7122
trace_or_matrix_fast.2838:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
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
loop.7131:
	lw	t0, -32(sp)	! block 2
	slli	t0, t0, 2	! block 2
	add	t0, s2, t0	! block 2
	lw	s1, 0(t0)	! block 2
	lw	t0, 0(s1)	! block 2
	li	t1, -1	! block 2
	bne	t0, t1, beq_else.10322	
	lw	s2, -4(sp)	! block 3
	lw	s1, -8(sp)	! block 3
	lw	s0, -12(sp)	! block 3
	ret
beq_else.10322:
	li	t1, 99	! block 4
	bne	t0, t1, beq_else.10323	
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
	jal	zero, beq_cont.10324	
beq_else.10323:
	lw	t6, -20(sp)	! block 6
	mv	t1, s0	! block 6
	subi	sp, sp, 40	! block 6
	sw	ra, 0(sp)	! block 6
	lw	tmp, 0(t6)	! block 6
	jalr	ra, tmp, 0	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 40	! block 6
	bne	t0, zero, beq_else.10325	
	jal	zero, beq_cont.10326	
beq_else.10325:
	lw	t0, -24(sp)	! block 8
	flw	f1, 0(t0)	! block 8
	lw	t0, -16(sp)	! block 8
	flw	f0, 0(t0)	! block 8
	fless	t0, f1, f0	! block 8
	bne	t0, zero, beq_else.10327	
	jal	zero, beq_cont.10328	
beq_else.10327:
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
beq_cont.10328:
beq_cont.10326:
beq_cont.10324:
	lw	t0, -32(sp)	! block 13
	addi	t2, t0, 1	! block 13
	mv	t1, s2	! block 13
	mv	t0, s0	! block 13
	sw	t2, -32(sp)	! block 13
	mv	s2, t1	! block 13
	mv	s0, t0	! block 13
	beq zero, zero, 	loop.7131
judge_intersection_fast.2842:
	sw	s0, -4(sp)	! block 1
	mv	t1, t6	! block 1
	mv	t2, t0	! block 1
	lw	t6, 12(t1)	! block 1
	lw	s0, 8(t1)	! block 1
	lw	t0, 4(t1)	! block 1
	la	tmp, l.7081	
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
	la	tmp, l.7013	
	flw	f0, 0(tmp)	! block 1
	fless	t0, f0, f1	! block 1
	bne	t0, zero, beq_else.10329	
	li	t0, 0	! block 2
	lw	s0, -4(sp)	! block 2
	ret
beq_else.10329:
	la	tmp, l.7088	
	flw	f0, 0(tmp)	! block 3
	fless	t0, f1, f0	! block 3
	lw	s0, -4(sp)	! block 3
	ret
get_nvector_rect.2844:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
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
	fsw	f0, 0(t0)	! block 1
	lw	s2, -4(sp)	! block 1
	lw	s1, -8(sp)	! block 1
	lw	s0, -12(sp)	! block 1
	ret
get_nvector_plane.2846:
	sw	s1, -4(sp)	! block 1
	sw	s0, -8(sp)	! block 1
	mv	s1, t0	! block 1
	lw	s0, 4(t6)	! block 1
	mv	t0, s1	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_a.2594	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	fneg	f0, f0	! block 1
	fsw	f0, 0(s0)	! block 1
	mv	t0, s1	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_b.2596	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	fneg	f0, f0	! block 1
	fsw	f0, 4(s0)	! block 1
	mv	t0, s1	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_c.2598	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	fneg	f0, f0	! block 1
	fsw	f0, 8(s0)	! block 1
	lw	s1, -4(sp)	! block 1
	lw	s0, -8(sp)	! block 1
	ret
get_nvector_second.2848:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
	fsw	f9, -16(sp)	! block 1
	fsw	f8, -20(sp)	! block 1
	fsw	f14, -24(sp)	! block 1
	fsw	f13, -28(sp)	! block 1
	fsw	f12, -32(sp)	! block 1
	fsw	f11, -36(sp)	! block 1
	fsw	f10, -40(sp)	! block 1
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
	fmul	f13, f0, f11	! block 1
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
	bne	t0, zero, beq_else.10330	
	fsw	f13, 0(s1)	! block 2
	fsw	f8, 4(s1)	! block 2
	fsw	f9, 8(s1)	! block 2
	jal	zero, beq_cont.10331	
beq_else.10330:
	mv	t0, s0	! block 3
	subi	sp, sp, 48	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_r3.2622	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 48	! block 3
	fmul	f14, f0, f10	! block 3
	mv	t0, s0	! block 3
	subi	sp, sp, 48	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, o_param_r2.2620	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 48	! block 3
	fmul	f0, f0, f12	! block 3
	fadd	f0, f14, f0	! block 3
	fhalf	f0, f0	! block 3
	fadd	f0, f0, f13	! block 3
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
beq_cont.10331:
	mv	t0, s0	! block 4
	subi	sp, sp, 48	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, o_isinvert.2590	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 48	! block 4
	mv	t1, t0	! block 4
	mv	t0, s1	! block 4
	lw	s2, -4(sp)	! block 4
	lw	s1, -8(sp)	! block 4
	lw	s0, -12(sp)	! block 4
	flw	f9, -16(sp)	! block 4
	flw	f8, -20(sp)	! block 4
	flw	f14, -24(sp)	! block 4
	flw	f13, -28(sp)	! block 4
	flw	f12, -32(sp)	! block 4
	flw	f11, -36(sp)	! block 4
	flw	f10, -40(sp)	! block 4
	jal	zero, vecunit_sgn.2559	! block 4
get_nvector.2850:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
	mv	s0, t0	! block 1
	sw	t1, -16(sp)	! block 1
	lw	s1, 12(t6)	! block 1
	lw	s2, 8(t6)	! block 1
	lw	t0, 4(t6)	! block 1
	sw	t0, -20(sp)	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_form.2586	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	li	t1, 1	! block 1
	bne	t0, t1, beq_else.10332	
	mv	t6, s2	! block 2
	lw	t0, -16(sp)	! block 2
	lw	s2, -4(sp)	! block 2
	lw	s1, -8(sp)	! block 2
	lw	s0, -12(sp)	! block 2
	lw	tmp, 0(t6)	! block 2
	jalr	zero, tmp, 0	! block 2
beq_else.10332:
	li	t1, 2	! block 3
	bne	t0, t1, beq_else.10333	
	lw	t6, -20(sp)	! block 4
	mv	t0, s0	! block 4
	lw	s2, -4(sp)	! block 4
	lw	s1, -8(sp)	! block 4
	lw	s0, -12(sp)	! block 4
	lw	tmp, 0(t6)	! block 4
	jalr	zero, tmp, 0	! block 4
beq_else.10333:
	mv	t6, s1	! block 5
	mv	t0, s0	! block 5
	lw	s2, -4(sp)	! block 5
	lw	s1, -8(sp)	! block 5
	lw	s0, -12(sp)	! block 5
	lw	tmp, 0(t6)	! block 5
	jalr	zero, tmp, 0	! block 5
utexture.2853:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
	fsw	f9, -16(sp)	! block 1
	fsw	f8, -20(sp)	! block 1
	fsw	f10, -24(sp)	! block 1
	mv	s0, t0	! block 1
	mv	s2, t1	! block 1
	lw	s1, 12(t6)	! block 1
	lw	t0, 8(t6)	! block 1
	sw	t0, -28(sp)	! block 1
	lw	t0, 4(t6)	! block 1
	sw	t0, -32(sp)	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_texturetype.2584	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	sw	t0, -36(sp)	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_color_red.2612	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	fsw	f0, 0(s1)	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_color_green.2614	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	fsw	f0, 4(s1)	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_color_blue.2616	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	fsw	f0, 8(s1)	! block 1
	li	t1, 1	! block 1
	lw	t0, -36(sp)	! block 1
	bne	t0, t1, beq_else.10334	
	flw	f8, 0(s2)	! block 2
	mv	t0, s0	! block 2
	subi	sp, sp, 40	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, o_param_x.2602	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 40	! block 2
	fsub	f2, f8, f0	! block 2
	la	tmp, l.7241	
	flw	f0, 0(tmp)	! block 2
	fmul	f0, f0, f2	! block 2
	floor	f0, f0	! block 2
	la	tmp, l.7242	
	flw	f1, 0(tmp)	! block 2
	fmul	f0, f0, f1	! block 2
	fsub	f0, f2, f0	! block 2
	la	tmp, l.7229	
	flw	f1, 0(tmp)	! block 2
	fless	t0, f0, f1	! block 2
	sw	t0, -40(sp)	! block 2
	flw	f8, 8(s2)	! block 2
	mv	t0, s0	! block 2
	subi	sp, sp, 48	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, o_param_z.2606	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 48	! block 2
	fsub	f2, f8, f0	! block 2
	la	tmp, l.7241	
	flw	f0, 0(tmp)	! block 2
	fmul	f0, f0, f2	! block 2
	floor	f0, f0	! block 2
	la	tmp, l.7242	
	flw	f1, 0(tmp)	! block 2
	fmul	f0, f0, f1	! block 2
	fsub	f0, f2, f0	! block 2
	la	tmp, l.7229	
	flw	f1, 0(tmp)	! block 2
	fless	t1, f0, f1	! block 2
	lw	t0, -40(sp)	! block 2
	bne	t0, zero, beq_else.10335	
	bne	t1, zero, beq_else.10337	
	la	tmp, l.7221	
	flw	f0, 0(tmp)	! block 6
	jal	zero, beq_cont.10338	
beq_else.10337:
	la	tmp, l.6269	
	flw	f0, 0(tmp)	! block 7
beq_cont.10338:
	jal	zero, beq_cont.10336	
beq_else.10335:
	bne	t1, zero, beq_else.10339	
	la	tmp, l.6269	
	flw	f0, 0(tmp)	! block 9
	jal	zero, beq_cont.10340	
beq_else.10339:
	la	tmp, l.7221	
	flw	f0, 0(tmp)	! block 10
beq_cont.10340:
beq_cont.10336:
	fsw	f0, 4(s1)	! block 12
	lw	s2, -4(sp)	! block 12
	lw	s1, -8(sp)	! block 12
	lw	s0, -12(sp)	! block 12
	flw	f9, -16(sp)	! block 12
	flw	f8, -20(sp)	! block 12
	flw	f10, -24(sp)	! block 12
	ret
beq_else.10334:
	li	t1, 2	! block 3
	lw	t0, -36(sp)	! block 3
	bne	t0, t1, beq_else.10341	
	flw	f0, 4(s2)	! block 13
	la	tmp, l.7235	
	flw	f1, 0(tmp)	! block 13
	fmul	f0, f0, f1	! block 13
	lw	t6, -28(sp)	! block 13
	subi	sp, sp, 48	! block 13
	sw	ra, 0(sp)	! block 13
	lw	tmp, 0(t6)	! block 13
	jalr	ra, tmp, 0	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 48	! block 13
	fsqr	f2, f0	! block 13
	la	tmp, l.7221	
	flw	f0, 0(tmp)	! block 13
	fmul	f0, f0, f2	! block 13
	fsw	f0, 0(s1)	! block 13
	la	tmp, l.7221	
	flw	f0, 0(tmp)	! block 13
	la	tmp, l.6251	
	flw	f1, 0(tmp)	! block 13
	fsub	f1, f1, f2	! block 13
	fmul	f0, f0, f1	! block 13
	fsw	f0, 4(s1)	! block 13
	lw	s2, -4(sp)	! block 13
	lw	s1, -8(sp)	! block 13
	lw	s0, -12(sp)	! block 13
	flw	f9, -16(sp)	! block 13
	flw	f8, -20(sp)	! block 13
	flw	f10, -24(sp)	! block 13
	ret
beq_else.10341:
	li	t1, 3	! block 14
	lw	t0, -36(sp)	! block 14
	bne	t0, t1, beq_else.10342	
	flw	f8, 0(s2)	! block 15
	mv	t0, s0	! block 15
	subi	sp, sp, 48	! block 15
	sw	ra, 0(sp)	! block 15
	jal	ra, o_param_x.2602	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 48	! block 15
	fsub	f9, f8, f0	! block 15
	flw	f8, 8(s2)	! block 15
	mv	t0, s0	! block 15
	subi	sp, sp, 48	! block 15
	sw	ra, 0(sp)	! block 15
	jal	ra, o_param_z.2606	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 48	! block 15
	fsub	f1, f8, f0	! block 15
	fsqr	f0, f9	! block 15
	fsqr	f1, f1	! block 15
	fadd	f0, f0, f1	! block 15
	fsqrt	f1, f0	! block 15
	la	tmp, l.7229	
	flw	f0, 0(tmp)	! block 15
	finv	f0, f0	! block 15
	fmul	f1, f1, f0	! block 15
	floor	f0, f1	! block 15
	fsub	f0, f1, f0	! block 15
	la	tmp, l.7211	
	flw	f1, 0(tmp)	! block 15
	fmul	f0, f0, f1	! block 15
	lw	t6, -32(sp)	! block 15
	subi	sp, sp, 48	! block 15
	sw	ra, 0(sp)	! block 15
	lw	tmp, 0(t6)	! block 15
	jalr	ra, tmp, 0	! block 15
	lw	ra, 0(sp)	! block 15
	addi	sp, sp, 48	! block 15
	fsqr	f1, f0	! block 15
	la	tmp, l.7221	
	flw	f0, 0(tmp)	! block 15
	fmul	f0, f0, f1	! block 15
	fsw	f0, 4(s1)	! block 15
	la	tmp, l.6251	
	flw	f0, 0(tmp)	! block 15
	fsub	f0, f0, f1	! block 15
	la	tmp, l.7221	
	flw	f1, 0(tmp)	! block 15
	fmul	f0, f0, f1	! block 15
	fsw	f0, 8(s1)	! block 15
	lw	s2, -4(sp)	! block 15
	lw	s1, -8(sp)	! block 15
	lw	s0, -12(sp)	! block 15
	flw	f9, -16(sp)	! block 15
	flw	f8, -20(sp)	! block 15
	flw	f10, -24(sp)	! block 15
	ret
beq_else.10342:
	li	t0, 4	! block 16
	lw	t1, -36(sp)	! block 16
	bne	t1, t0, beq_else.10343	
	flw	f8, 0(s2)	! block 17
	mv	t0, s0	! block 17
	subi	sp, sp, 48	! block 17
	sw	ra, 0(sp)	! block 17
	jal	ra, o_param_x.2602	! block 17
	lw	ra, 0(sp)	! block 17
	addi	sp, sp, 48	! block 17
	fsub	f8, f8, f0	! block 17
	mv	t0, s0	! block 17
	subi	sp, sp, 48	! block 17
	sw	ra, 0(sp)	! block 17
	jal	ra, o_param_a.2594	! block 17
	lw	ra, 0(sp)	! block 17
	addi	sp, sp, 48	! block 17
	fsqrt	f0, f0	! block 17
	fmul	f9, f8, f0	! block 17
	flw	f8, 8(s2)	! block 17
	mv	t0, s0	! block 17
	subi	sp, sp, 48	! block 17
	sw	ra, 0(sp)	! block 17
	jal	ra, o_param_z.2606	! block 17
	lw	ra, 0(sp)	! block 17
	addi	sp, sp, 48	! block 17
	fsub	f8, f8, f0	! block 17
	mv	t0, s0	! block 17
	subi	sp, sp, 48	! block 17
	sw	ra, 0(sp)	! block 17
	jal	ra, o_param_c.2598	! block 17
	lw	ra, 0(sp)	! block 17
	addi	sp, sp, 48	! block 17
	fsqrt	f0, f0	! block 17
	fmul	f2, f8, f0	! block 17
	fsqr	f0, f9	! block 17
	fsqr	f1, f2	! block 17
	fadd	f8, f0, f1	! block 17
	fabs	f0, f9	! block 17
	la	tmp, l.7206	
	flw	f1, 0(tmp)	! block 17
	fless	t0, f0, f1	! block 17
	bne	t0, zero, beq_else.10344	
	finv	f0, f9	! block 19
	fmul	f0, f2, f0	! block 19
	fabs	f0, f0	! block 19
	subi	sp, sp, 48	! block 19
	sw	ra, 0(sp)	! block 19
	jal	ra, atan.2534	! block 19
	lw	ra, 0(sp)	! block 19
	addi	sp, sp, 48	! block 19
	la	tmp, l.7210	
	flw	f1, 0(tmp)	! block 19
	fmul	f0, f0, f1	! block 19
	la	tmp, l.7211	
	flw	f1, 0(tmp)	! block 19
	finv	f1, f1	! block 19
	fmul	f1, f0, f1	! block 19
	jal	zero, beq_cont.10345	
beq_else.10344:
	la	tmp, l.7207	
	flw	f1, 0(tmp)	! block 20
beq_cont.10345:
	floor	f0, f1	! block 21
	fsub	f10, f1, f0	! block 21
	flw	f9, 4(s2)	! block 21
	mv	t0, s0	! block 21
	subi	sp, sp, 48	! block 21
	sw	ra, 0(sp)	! block 21
	jal	ra, o_param_y.2604	! block 21
	lw	ra, 0(sp)	! block 21
	addi	sp, sp, 48	! block 21
	fsub	f9, f9, f0	! block 21
	mv	t0, s0	! block 21
	subi	sp, sp, 48	! block 21
	sw	ra, 0(sp)	! block 21
	jal	ra, o_param_b.2596	! block 21
	lw	ra, 0(sp)	! block 21
	addi	sp, sp, 48	! block 21
	fsqrt	f0, f0	! block 21
	fmul	f2, f9, f0	! block 21
	fabs	f0, f8	! block 21
	la	tmp, l.7206	
	flw	f1, 0(tmp)	! block 21
	fless	t0, f0, f1	! block 21
	bne	t0, zero, beq_else.10346	
	finv	f0, f8	! block 22
	fmul	f0, f2, f0	! block 22
	fabs	f0, f0	! block 22
	subi	sp, sp, 48	! block 22
	sw	ra, 0(sp)	! block 22
	jal	ra, atan.2534	! block 22
	lw	ra, 0(sp)	! block 22
	addi	sp, sp, 48	! block 22
	la	tmp, l.7210	
	flw	f1, 0(tmp)	! block 22
	fmul	f0, f0, f1	! block 22
	la	tmp, l.7211	
	flw	f1, 0(tmp)	! block 22
	finv	f1, f1	! block 22
	fmul	f1, f0, f1	! block 22
	jal	zero, beq_cont.10347	
beq_else.10346:
	la	tmp, l.7207	
	flw	f1, 0(tmp)	! block 23
beq_cont.10347:
	floor	f0, f1	! block 24
	fsub	f2, f1, f0	! block 24
	la	tmp, l.7219	
	flw	f0, 0(tmp)	! block 24
	la	tmp, l.7220	
	flw	f1, 0(tmp)	! block 24
	fsub	f1, f1, f10	! block 24
	fsqr	f1, f1	! block 24
	fsub	f0, f0, f1	! block 24
	la	tmp, l.7220	
	flw	f1, 0(tmp)	! block 24
	fsub	f1, f1, f2	! block 24
	fsqr	f1, f1	! block 24
	fsub	f0, f0, f1	! block 24
	fisneg	t0, f0	! block 24
	bne	t0, zero, beq_else.10348	
	jal	zero, beq_cont.10349	
beq_else.10348:
	la	tmp, l.6269	
	flw	f0, 0(tmp)	! block 26
beq_cont.10349:
	la	tmp, l.7221	
	flw	f1, 0(tmp)	! block 27
	fmul	f0, f1, f0	! block 27
	la	tmp, l.7222	
	flw	f1, 0(tmp)	! block 27
	finv	f1, f1	! block 27
	fmul	f0, f0, f1	! block 27
	fsw	f0, 8(s1)	! block 27
	lw	s2, -4(sp)	! block 27
	lw	s1, -8(sp)	! block 27
	lw	s0, -12(sp)	! block 27
	flw	f9, -16(sp)	! block 27
	flw	f8, -20(sp)	! block 27
	flw	f10, -24(sp)	! block 27
	ret
beq_else.10343:
	lw	s2, -4(sp)	! block 18
	lw	s1, -8(sp)	! block 18
	lw	s0, -12(sp)	! block 18
	flw	f9, -16(sp)	! block 18
	flw	f8, -20(sp)	! block 18
	flw	f10, -24(sp)	! block 18
	ret
add_light.2856:
	sw	s0, -4(sp)	! block 1
	fsw	f9, -8(sp)	! block 1
	fsw	f8, -12(sp)	! block 1
	fmv	f9, f1	! block 1
	fmv	f8, f2	! block 1
	lw	t1, 8(t6)	! block 1
	lw	s0, 4(t6)	! block 1
	fispos	t0, f0	! block 1
	bne	t0, zero, beq_else.10350	
	jal	zero, beq_cont.10351	
beq_else.10350:
	mv	t0, s0	! block 3
	subi	sp, sp, 16	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, vecaccum.2570	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 16	! block 3
beq_cont.10351:
	fispos	t0, f9	! block 4
	bne	t0, zero, beq_else.10352	
	lw	s0, -4(sp)	! block 5
	flw	f9, -8(sp)	! block 5
	flw	f8, -12(sp)	! block 5
	ret
beq_else.10352:
	fsqr	f0, f9	! block 6
	fsqr	f0, f0	! block 6
	fmul	f1, f0, f8	! block 6
	flw	f0, 0(s0)	! block 6
	fadd	f0, f0, f1	! block 6
	fsw	f0, 0(s0)	! block 6
	flw	f0, 4(s0)	! block 6
	fadd	f0, f0, f1	! block 6
	fsw	f0, 4(s0)	! block 6
	flw	f0, 8(s0)	! block 6
	fadd	f0, f0, f1	! block 6
	fsw	f0, 8(s0)	! block 6
	lw	s0, -4(sp)	! block 6
	flw	f9, -8(sp)	! block 6
	flw	f8, -12(sp)	! block 6
	ret
trace_reflections.2860:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
	fsw	f9, -16(sp)	! block 1
	fsw	f8, -20(sp)	! block 1
	fsw	f11, -24(sp)	! block 1
	fsw	f10, -28(sp)	! block 1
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
loop.7255:
	blt	s0, zero, bge_else.10353	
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
	bne	t0, zero, beq_else.10354	
	jal	zero, beq_cont.10355	
beq_else.10354:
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
	bne	t1, t0, beq_else.10356	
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
	bne	t0, zero, beq_else.10358	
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
	jal	zero, beq_cont.10359	
beq_else.10358:
beq_cont.10359:
	jal	zero, beq_cont.10357	
beq_else.10356:
beq_cont.10357:
beq_cont.10355:
	subi	t0, s0, 1	! block 13
	lw	t1, -64(sp)	! block 13
	mv	s0, t0	! block 13
	sw	t1, -64(sp)	! block 13
	beq zero, zero, 	loop.7255
bge_else.10353:
	lw	s2, -4(sp)	! block 4
	lw	s1, -8(sp)	! block 4
	lw	s0, -12(sp)	! block 4
	flw	f9, -16(sp)	! block 4
	flw	f8, -20(sp)	! block 4
	flw	f11, -24(sp)	! block 4
	flw	f10, -28(sp)	! block 4
	ret
trace_ray.2865:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
	fsw	f9, -16(sp)	! block 1
	fsw	f8, -20(sp)	! block 1
	fsw	f12, -24(sp)	! block 1
	fsw	f11, -28(sp)	! block 1
	fsw	f10, -32(sp)	! block 1
	fmv	f9, f0	! block 1
	fmv	f8, f1	! block 1
	lw	t3, 80(t6)	! block 1
	sw	t3, -36(sp)	! block 1
	lw	t3, 76(t6)	! block 1
	sw	t3, -40(sp)	! block 1
	lw	t3, 72(t6)	! block 1
	sw	t3, -44(sp)	! block 1
	lw	t3, 68(t6)	! block 1
	sw	t3, -48(sp)	! block 1
	lw	t3, 64(t6)	! block 1
	sw	t3, -52(sp)	! block 1
	lw	t3, 60(t6)	! block 1
	sw	t3, -56(sp)	! block 1
	lw	t3, 56(t6)	! block 1
	sw	t3, -60(sp)	! block 1
	lw	t3, 52(t6)	! block 1
	sw	t3, -64(sp)	! block 1
	lw	t3, 48(t6)	! block 1
	sw	t3, -68(sp)	! block 1
	lw	t3, 44(t6)	! block 1
	sw	t3, -72(sp)	! block 1
	lw	t3, 40(t6)	! block 1
	sw	t3, -76(sp)	! block 1
	lw	t3, 36(t6)	! block 1
	sw	t3, -80(sp)	! block 1
	lw	t3, 32(t6)	! block 1
	sw	t3, -84(sp)	! block 1
	lw	t3, 28(t6)	! block 1
	sw	t3, -88(sp)	! block 1
	lw	t3, 24(t6)	! block 1
	sw	t3, -92(sp)	! block 1
	lw	t3, 20(t6)	! block 1
	sw	t3, -96(sp)	! block 1
	lw	t3, 16(t6)	! block 1
	sw	t3, -100(sp)	! block 1
	lw	t3, 12(t6)	! block 1
	sw	t3, -104(sp)	! block 1
	lw	t3, 8(t6)	! block 1
	sw	t3, -108(sp)	! block 1
	lw	t3, 4(t6)	! block 1
	sw	t3, -112(sp)	! block 1
	mv	s0, t0	! block 1
	mv	s1, t1	! block 1
	sw	t2, -116(sp)	! block 1
loop.7279:
	li	t0, 4	! block 2
	blt	t0, s0, bge_else.10360	
	lw	t0, -116(sp)	! block 3
	subi	sp, sp, 120	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, p_surface_ids.2630	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 120	! block 3
	sw	t0, -120(sp)	! block 3
	lw	t6, -88(sp)	! block 3
	mv	t0, s1	! block 3
	subi	sp, sp, 128	! block 3
	sw	ra, 0(sp)	! block 3
	lw	tmp, 0(t6)	! block 3
	jalr	ra, tmp, 0	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 128	! block 3
	bne	t0, zero, beq_else.10361	
	li	t1, -1	! block 5
	slli	t2, s0, 2	! block 5
	lw	t0, -120(sp)	! block 5
	add	t0, t0, t2	! block 5
	sw	t1, 0(t0)	! block 5
	bne	s0, zero, beq_else.10362	
	lw	s2, -4(sp)	! block 7
	lw	s1, -8(sp)	! block 7
	lw	s0, -12(sp)	! block 7
	flw	f9, -16(sp)	! block 7
	flw	f8, -20(sp)	! block 7
	flw	f12, -24(sp)	! block 7
	flw	f11, -28(sp)	! block 7
	flw	f10, -32(sp)	! block 7
	ret
beq_else.10362:
	mv	t0, s1	! block 8
	lw	t1, -84(sp)	! block 8
	subi	sp, sp, 128	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, veciprod.2562	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 128	! block 8
	fneg	f1, f0	! block 8
	fispos	t0, f1	! block 8
	bne	t0, zero, beq_else.10363	
	lw	s2, -4(sp)	! block 9
	lw	s1, -8(sp)	! block 9
	lw	s0, -12(sp)	! block 9
	flw	f9, -16(sp)	! block 9
	flw	f8, -20(sp)	! block 9
	flw	f12, -24(sp)	! block 9
	flw	f11, -28(sp)	! block 9
	flw	f10, -32(sp)	! block 9
	ret
beq_else.10363:
	fsqr	f0, f1	! block 10
	fmul	f0, f0, f1	! block 10
	fmul	f0, f0, f9	! block 10
	lw	t0, -108(sp)	! block 10
	flw	f1, 0(t0)	! block 10
	fmul	f1, f0, f1	! block 10
	lw	t0, -64(sp)	! block 10
	flw	f0, 0(t0)	! block 10
	fadd	f0, f0, f1	! block 10
	lw	t0, -64(sp)	! block 10
	fsw	f0, 0(t0)	! block 10
	lw	t0, -64(sp)	! block 10
	flw	f0, 4(t0)	! block 10
	fadd	f0, f0, f1	! block 10
	lw	t0, -64(sp)	! block 10
	fsw	f0, 4(t0)	! block 10
	lw	t0, -64(sp)	! block 10
	flw	f0, 8(t0)	! block 10
	fadd	f0, f0, f1	! block 10
	lw	t0, -64(sp)	! block 10
	fsw	f0, 8(t0)	! block 10
	lw	s2, -4(sp)	! block 10
	lw	s1, -8(sp)	! block 10
	lw	s0, -12(sp)	! block 10
	flw	f9, -16(sp)	! block 10
	flw	f8, -20(sp)	! block 10
	flw	f12, -24(sp)	! block 10
	flw	f11, -28(sp)	! block 10
	flw	f10, -32(sp)	! block 10
	ret
beq_else.10361:
	lw	t0, -100(sp)	! block 6
	lw	t0, 0(t0)	! block 6
	sw	t0, -124(sp)	! block 6
	lw	t0, -124(sp)	! block 6
	slli	t1, t0, 2	! block 6
	lw	t0, -72(sp)	! block 6
	add	t0, t0, t1	! block 6
	lw	s2, 0(t0)	! block 6
	mv	t0, s2	! block 6
	subi	sp, sp, 128	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, o_reflectiontype.2588	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 128	! block 6
	sw	t0, -128(sp)	! block 6
	mv	t0, s2	! block 6
	subi	sp, sp, 136	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, o_diffuse.2608	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 136	! block 6
	fmul	f11, f0, f9	! block 6
	lw	t6, -104(sp)	! block 6
	mv	t0, s2	! block 6
	mv	t1, s1	! block 6
	subi	sp, sp, 136	! block 6
	sw	ra, 0(sp)	! block 6
	lw	tmp, 0(t6)	! block 6
	jalr	ra, tmp, 0	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 136	! block 6
	lw	t0, -52(sp)	! block 6
	lw	t1, -96(sp)	! block 6
	subi	sp, sp, 136	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, veccpy.2556	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 136	! block 6
	lw	t6, -36(sp)	! block 6
	mv	t0, s2	! block 6
	lw	t1, -96(sp)	! block 6
	subi	sp, sp, 136	! block 6
	sw	ra, 0(sp)	! block 6
	lw	tmp, 0(t6)	! block 6
	jalr	ra, tmp, 0	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 136	! block 6
	lw	t0, -124(sp)	! block 6
	slli	t1, t0, 2	! block 6
	lw	t0, -92(sp)	! block 6
	lw	t0, 0(t0)	! block 6
	add	t2, t1, t0	! block 6
	slli	t1, s0, 2	! block 6
	lw	t0, -120(sp)	! block 6
	add	t0, t0, t1	! block 6
	sw	t2, 0(t0)	! block 6
	lw	t0, -116(sp)	! block 6
	subi	sp, sp, 136	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, p_intersection_points.2628	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 136	! block 6
	slli	t1, s0, 2	! block 6
	add	t0, t0, t1	! block 6
	lw	t0, 0(t0)	! block 6
	lw	t1, -96(sp)	! block 6
	subi	sp, sp, 136	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, veccpy.2556	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 136	! block 6
	lw	t0, -116(sp)	! block 6
	subi	sp, sp, 136	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, p_calc_diffuse.2632	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 136	! block 6
	sw	t0, -132(sp)	! block 6
	mv	t0, s2	! block 6
	subi	sp, sp, 136	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, o_diffuse.2608	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 136	! block 6
	la	tmp, l.7220	
	flw	f1, 0(tmp)	! block 6
	fless	t0, f0, f1	! block 6
	li	t1, 0	! block 6
	bne	t0, zero, beq_else.10364	
	li	t2, 1	! block 11
	slli	t1, s0, 2	! block 11
	lw	t0, -132(sp)	! block 11
	add	t0, t0, t1	! block 11
	sw	t2, 0(t0)	! block 11
	lw	t0, -116(sp)	! block 11
	subi	sp, sp, 136	! block 11
	sw	ra, 0(sp)	! block 11
	jal	ra, p_energy.2634	! block 11
	lw	ra, 0(sp)	! block 11
	addi	sp, sp, 136	! block 11
	sw	t0, -136(sp)	! block 11
	slli	t1, s0, 2	! block 11
	lw	t0, -136(sp)	! block 11
	add	t0, t0, t1	! block 11
	lw	t0, 0(t0)	! block 11
	lw	t1, -48(sp)	! block 11
	subi	sp, sp, 144	! block 11
	sw	ra, 0(sp)	! block 11
	jal	ra, veccpy.2556	! block 11
	lw	ra, 0(sp)	! block 11
	addi	sp, sp, 144	! block 11
	slli	t1, s0, 2	! block 11
	lw	t0, -136(sp)	! block 11
	add	t0, t0, t1	! block 11
	lw	t0, 0(t0)	! block 11
	la	tmp, l.7307	
	flw	f0, 0(tmp)	! block 11
	fmul	f0, f0, f11	! block 11
	subi	sp, sp, 144	! block 11
	sw	ra, 0(sp)	! block 11
	jal	ra, vecscale.2577	! block 11
	lw	ra, 0(sp)	! block 11
	addi	sp, sp, 144	! block 11
	lw	t0, -116(sp)	! block 11
	subi	sp, sp, 144	! block 11
	sw	ra, 0(sp)	! block 11
	jal	ra, p_nvectors.2643	! block 11
	lw	ra, 0(sp)	! block 11
	addi	sp, sp, 144	! block 11
	slli	t1, s0, 2	! block 11
	add	t0, t0, t1	! block 11
	lw	t0, 0(t0)	! block 11
	lw	t1, -76(sp)	! block 11
	subi	sp, sp, 144	! block 11
	sw	ra, 0(sp)	! block 11
	jal	ra, veccpy.2556	! block 11
	lw	ra, 0(sp)	! block 11
	addi	sp, sp, 144	! block 11
	jal	zero, beq_cont.10365	
beq_else.10364:
	slli	t2, s0, 2	! block 12
	lw	t0, -132(sp)	! block 12
	add	t0, t0, t2	! block 12
	sw	t1, 0(t0)	! block 12
beq_cont.10365:
	la	tmp, l.7314	
	flw	f10, 0(tmp)	! block 13
	mv	t0, s1	! block 13
	lw	t1, -76(sp)	! block 13
	subi	sp, sp, 144	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, veciprod.2562	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 144	! block 13
	fmul	f0, f10, f0	! block 13
	mv	t0, s1	! block 13
	lw	t1, -76(sp)	! block 13
	subi	sp, sp, 144	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, vecaccum.2570	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 144	! block 13
	mv	t0, s2	! block 13
	subi	sp, sp, 144	! block 13
	sw	ra, 0(sp)	! block 13
	jal	ra, o_hilight.2610	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 144	! block 13
	fmul	f10, f0, f9	! block 13
	lw	t0, -68(sp)	! block 13
	lw	t1, 0(t0)	! block 13
	lw	t6, -56(sp)	! block 13
	mv	t0, zero	! block 13
	subi	sp, sp, 144	! block 13
	sw	ra, 0(sp)	! block 13
	lw	tmp, 0(t6)	! block 13
	jalr	ra, tmp, 0	! block 13
	lw	ra, 0(sp)	! block 13
	addi	sp, sp, 144	! block 13
	bne	t0, zero, beq_else.10366	
	lw	t0, -76(sp)	! block 14
	lw	t1, -84(sp)	! block 14
	subi	sp, sp, 144	! block 14
	sw	ra, 0(sp)	! block 14
	jal	ra, veciprod.2562	! block 14
	lw	ra, 0(sp)	! block 14
	addi	sp, sp, 144	! block 14
	fneg	f0, f0	! block 14
	fmul	f12, f0, f11	! block 14
	mv	t0, s1	! block 14
	lw	t1, -84(sp)	! block 14
	subi	sp, sp, 144	! block 14
	sw	ra, 0(sp)	! block 14
	jal	ra, veciprod.2562	! block 14
	lw	ra, 0(sp)	! block 14
	addi	sp, sp, 144	! block 14
	fneg	f1, f0	! block 14
	lw	t6, -112(sp)	! block 14
	fmv	f0, f12	! block 14
	fmv	f2, f10	! block 14
	subi	sp, sp, 144	! block 14
	sw	ra, 0(sp)	! block 14
	lw	tmp, 0(t6)	! block 14
	jalr	ra, tmp, 0	! block 14
	lw	ra, 0(sp)	! block 14
	addi	sp, sp, 144	! block 14
	jal	zero, beq_cont.10367	
beq_else.10366:
beq_cont.10367:
	lw	t6, -60(sp)	! block 16
	lw	t0, -96(sp)	! block 16
	subi	sp, sp, 144	! block 16
	sw	ra, 0(sp)	! block 16
	lw	tmp, 0(t6)	! block 16
	jalr	ra, tmp, 0	! block 16
	lw	ra, 0(sp)	! block 16
	addi	sp, sp, 144	! block 16
	lw	t0, -80(sp)	! block 16
	lw	t0, 0(t0)	! block 16
	subi	t0, t0, 1	! block 16
	lw	t6, -40(sp)	! block 16
	mv	t1, s1	! block 16
	fmv	f0, f11	! block 16
	fmv	f1, f10	! block 16
	subi	sp, sp, 144	! block 16
	sw	ra, 0(sp)	! block 16
	lw	tmp, 0(t6)	! block 16
	jalr	ra, tmp, 0	! block 16
	lw	ra, 0(sp)	! block 16
	addi	sp, sp, 144	! block 16
	la	tmp, l.7337	
	flw	f0, 0(tmp)	! block 16
	fless	t0, f0, f9	! block 16
	bne	t0, zero, beq_else.10368	
	lw	s2, -4(sp)	! block 17
	lw	s1, -8(sp)	! block 17
	lw	s0, -12(sp)	! block 17
	flw	f9, -16(sp)	! block 17
	flw	f8, -20(sp)	! block 17
	flw	f12, -24(sp)	! block 17
	flw	f11, -28(sp)	! block 17
	flw	f10, -32(sp)	! block 17
	ret
beq_else.10368:
	li	t0, 4	! block 18
	blt	s0, t0, bge_else.10369	
	jal	zero, bge_cont.10370	
bge_else.10369:
	addi	t0, s0, 1	! block 20
	li	t1, -1	! block 20
	slli	t2, t0, 2	! block 20
	lw	t0, -120(sp)	! block 20
	add	t0, t0, t2	! block 20
	sw	t1, 0(t0)	! block 20
bge_cont.10370:
	li	t0, 2	! block 21
	lw	t1, -128(sp)	! block 21
	bne	t1, t0, beq_else.10371	
	la	tmp, l.6251	
	flw	f10, 0(tmp)	! block 22
	mv	t0, s2	! block 22
	subi	sp, sp, 144	! block 22
	sw	ra, 0(sp)	! block 22
	jal	ra, o_diffuse.2608	! block 22
	lw	ra, 0(sp)	! block 22
	addi	sp, sp, 144	! block 22
	fsub	f0, f10, f0	! block 22
	fmul	f9, f0, f9	! block 22
	addi	t1, s0, 1	! block 22
	lw	t0, -44(sp)	! block 22
	flw	f0, 0(t0)	! block 22
	fadd	f8, f0, f8	! block 22
	mv	t0, s1	! block 22
	lw	t2, -116(sp)	! block 22
	mv	s0, t1	! block 22
	mv	s1, t0	! block 22
	sw	t2, -116(sp)	! block 22
	beq zero, zero, 	loop.7279
beq_else.10371:
	lw	s2, -4(sp)	! block 23
	lw	s1, -8(sp)	! block 23
	lw	s0, -12(sp)	! block 23
	flw	f9, -16(sp)	! block 23
	flw	f8, -20(sp)	! block 23
	flw	f12, -24(sp)	! block 23
	flw	f11, -28(sp)	! block 23
	flw	f10, -32(sp)	! block 23
	ret
bge_else.10360:
	lw	s2, -4(sp)	! block 4
	lw	s1, -8(sp)	! block 4
	lw	s0, -12(sp)	! block 4
	flw	f9, -16(sp)	! block 4
	flw	f8, -20(sp)	! block 4
	flw	f12, -24(sp)	! block 4
	flw	f11, -28(sp)	! block 4
	flw	f10, -32(sp)	! block 4
	ret
trace_diffuse_ray.2871:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
	fsw	f8, -16(sp)	! block 1
	mv	t1, t6	! block 1
	mv	s1, t0	! block 1
	fmv	f8, f0	! block 1
	lw	t0, 48(t1)	! block 1
	sw	t0, -20(sp)	! block 1
	lw	t0, 44(t1)	! block 1
	sw	t0, -24(sp)	! block 1
	lw	t0, 40(t1)	! block 1
	sw	t0, -28(sp)	! block 1
	lw	t0, 36(t1)	! block 1
	sw	t0, -32(sp)	! block 1
	lw	s0, 32(t1)	! block 1
	lw	t0, 28(t1)	! block 1
	sw	t0, -36(sp)	! block 1
	lw	t0, 24(t1)	! block 1
	sw	t0, -40(sp)	! block 1
	lw	t6, 20(t1)	! block 1
	lw	t0, 16(t1)	! block 1
	sw	t0, -44(sp)	! block 1
	lw	s2, 12(t1)	! block 1
	lw	t0, 8(t1)	! block 1
	sw	t0, -48(sp)	! block 1
	lw	t0, 4(t1)	! block 1
	sw	t0, -52(sp)	! block 1
	mv	t0, s1	! block 1
	subi	sp, sp, 56	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 56	! block 1
	bne	t0, zero, beq_else.10372	
	lw	s2, -4(sp)	! block 2
	lw	s1, -8(sp)	! block 2
	lw	s0, -12(sp)	! block 2
	flw	f8, -16(sp)	! block 2
	ret
beq_else.10372:
	lw	t0, 0(s2)	! block 3
	slli	t0, t0, 2	! block 3
	add	t0, s0, t0	! block 3
	lw	s0, 0(t0)	! block 3
	mv	t0, s1	! block 3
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
	lw	t6, -20(sp)	! block 3
	mv	t0, s0	! block 3
	lw	t1, -44(sp)	! block 3
	subi	sp, sp, 56	! block 3
	sw	ra, 0(sp)	! block 3
	lw	tmp, 0(t6)	! block 3
	jalr	ra, tmp, 0	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 56	! block 3
	lw	t0, -32(sp)	! block 3
	lw	t1, 0(t0)	! block 3
	lw	t6, -28(sp)	! block 3
	mv	t0, zero	! block 3
	subi	sp, sp, 56	! block 3
	sw	ra, 0(sp)	! block 3
	lw	tmp, 0(t6)	! block 3
	jalr	ra, tmp, 0	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 56	! block 3
	bne	t0, zero, beq_else.10373	
	lw	t0, -36(sp)	! block 4
	lw	t1, -40(sp)	! block 4
	subi	sp, sp, 56	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, veciprod.2562	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 56	! block 4
	fneg	f0, f0	! block 4
	fispos	t0, f0	! block 4
	bne	t0, zero, beq_else.10374	
	la	tmp, l.6269	
	flw	f0, 0(tmp)	! block 6
	jal	zero, beq_cont.10375	
beq_else.10374:
beq_cont.10375:
	fmul	f8, f0, f8	! block 8
	mv	t0, s0	! block 8
	subi	sp, sp, 56	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, o_diffuse.2608	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 56	! block 8
	fmul	f0, f8, f0	! block 8
	lw	t0, -52(sp)	! block 8
	lw	t1, -24(sp)	! block 8
	lw	s2, -4(sp)	! block 8
	lw	s1, -8(sp)	! block 8
	lw	s0, -12(sp)	! block 8
	flw	f8, -16(sp)	! block 8
	jal	zero, vecaccum.2570	! block 8
beq_else.10373:
	lw	s2, -4(sp)	! block 5
	lw	s1, -8(sp)	! block 5
	lw	s0, -12(sp)	! block 5
	flw	f8, -16(sp)	! block 5
	ret
iter_trace_diffuse_rays.2874:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
	mv	t4, t6	! block 1
	lw	t4, 4(t4)	! block 1
	sw	t4, -16(sp)	! block 1
	mv	s1, t0	! block 1
	mv	s2, t1	! block 1
	sw	t2, -20(sp)	! block 1
	mv	s0, t3	! block 1
loop.7373:
	blt	s0, zero, bge_else.10376	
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
	bne	t0, zero, beq_else.10377	
	slli	t0, s0, 2	! block 5
	add	t0, s1, t0	! block 5
	lw	t0, 0(t0)	! block 5
	la	tmp, l.7384	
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
	jal	zero, beq_cont.10378	
beq_else.10377:
	addi	t0, s0, 1	! block 6
	slli	t0, t0, 2	! block 6
	add	t0, s1, t0	! block 6
	lw	t0, 0(t0)	! block 6
	la	tmp, l.7379	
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
beq_cont.10378:
	subi	t0, s0, 2	! block 7
	mv	t2, s1	! block 7
	mv	t1, s2	! block 7
	lw	t3, -20(sp)	! block 7
	mv	s1, t2	! block 7
	mv	s2, t1	! block 7
	sw	t3, -20(sp)	! block 7
	mv	s0, t0	! block 7
	beq zero, zero, 	loop.7373
bge_else.10376:
	lw	s2, -4(sp)	! block 4
	lw	s1, -8(sp)	! block 4
	lw	s0, -12(sp)	! block 4
	ret
trace_diffuse_rays.2879:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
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
	lw	s2, -4(sp)	! block 1
	lw	s1, -8(sp)	! block 1
	lw	s0, -12(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	zero, tmp, 0	! block 1
trace_diffuse_ray_80percent.2883:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
	sw	t0, -16(sp)	! block 1
	mv	s2, t1	! block 1
	mv	s1, t2	! block 1
	lw	s0, 8(t6)	! block 1
	lw	t0, 4(t6)	! block 1
	sw	t0, -20(sp)	! block 1
	lw	t0, -16(sp)	! block 1
	bne	t0, zero, beq_else.10379	
	jal	zero, beq_cont.10380	
beq_else.10379:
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
beq_cont.10380:
	li	t0, 1	! block 4
	lw	t1, -16(sp)	! block 4
	bne	t1, t0, beq_else.10381	
	jal	zero, beq_cont.10382	
beq_else.10381:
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
beq_cont.10382:
	li	t0, 2	! block 7
	lw	t1, -16(sp)	! block 7
	bne	t1, t0, beq_else.10383	
	jal	zero, beq_cont.10384	
beq_else.10383:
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
beq_cont.10384:
	li	t0, 3	! block 10
	lw	t1, -16(sp)	! block 10
	bne	t1, t0, beq_else.10385	
	jal	zero, beq_cont.10386	
beq_else.10385:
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
beq_cont.10386:
	li	t0, 4	! block 13
	lw	t1, -16(sp)	! block 13
	bne	t1, t0, beq_else.10387	
	lw	s2, -4(sp)	! block 14
	lw	s1, -8(sp)	! block 14
	lw	s0, -12(sp)	! block 14
	ret
beq_else.10387:
	lw	t0, -20(sp)	! block 15
	lw	t0, 16(t0)	! block 15
	mv	t6, s0	! block 15
	mv	t1, s2	! block 15
	mv	t2, s1	! block 15
	lw	s2, -4(sp)	! block 15
	lw	s1, -8(sp)	! block 15
	lw	s0, -12(sp)	! block 15
	lw	tmp, 0(t6)	! block 15
	jalr	zero, tmp, 0	! block 15
calc_diffuse_using_1point.2887:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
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
	lw	s2, -4(sp)	! block 1
	lw	s1, -8(sp)	! block 1
	lw	s0, -12(sp)	! block 1
	jal	zero, vecaccumv.2580	! block 1
calc_diffuse_using_5points.2890:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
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
	lw	s2, -4(sp)	! block 1
	lw	s1, -8(sp)	! block 1
	lw	s0, -12(sp)	! block 1
	jal	zero, vecaccumv.2580	! block 1
do_without_neighbors.2896:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
	lw	s2, 4(t6)	! block 1
	mv	s1, t0	! block 1
	mv	s0, t1	! block 1
loop.7465:
	li	t0, 4	! block 2
	blt	t0, s0, bge_else.10388	
	mv	t0, s1	! block 3
	subi	sp, sp, 16	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, p_surface_ids.2630	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 16	! block 3
	slli	t1, s0, 2	! block 3
	add	t0, t0, t1	! block 3
	lw	t0, 0(t0)	! block 3
	blt	t0, zero, bge_else.10389	
	mv	t0, s1	! block 5
	subi	sp, sp, 16	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, p_calc_diffuse.2632	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 16	! block 5
	slli	t1, s0, 2	! block 5
	add	t0, t0, t1	! block 5
	lw	t0, 0(t0)	! block 5
	bne	t0, zero, beq_else.10390	
	jal	zero, beq_cont.10391	
beq_else.10390:
	mv	t6, s2	! block 8
	mv	t0, s1	! block 8
	mv	t1, s0	! block 8
	subi	sp, sp, 16	! block 8
	sw	ra, 0(sp)	! block 8
	lw	tmp, 0(t6)	! block 8
	jalr	ra, tmp, 0	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 16	! block 8
beq_cont.10391:
	addi	t0, s0, 1	! block 9
	mv	t1, s1	! block 9
	mv	s1, t1	! block 9
	mv	s0, t0	! block 9
	beq zero, zero, 	loop.7465
bge_else.10389:
	lw	s2, -4(sp)	! block 6
	lw	s1, -8(sp)	! block 6
	lw	s0, -12(sp)	! block 6
	ret
bge_else.10388:
	lw	s2, -4(sp)	! block 4
	lw	s1, -8(sp)	! block 4
	lw	s0, -12(sp)	! block 4
	ret
neighbors_exist.2899:
	lw	t4, 4(t6)	! block 1
	lw	t3, 4(t4)	! block 1
	addi	t2, t1, 1	! block 1
	blt	t2, t3, bge_else.10392	
	li	t0, 0	! block 2
	ret
bge_else.10392:
	blt	zero, t1, bge_else.10393	
	li	t0, 0	! block 4
	ret
bge_else.10393:
	lw	t2, 0(t4)	! block 5
	addi	t1, t0, 1	! block 5
	blt	t1, t2, bge_else.10394	
	li	t0, 0	! block 6
	ret
bge_else.10394:
	blt	zero, t0, bge_else.10395	
	li	t0, 0	! block 8
	ret
bge_else.10395:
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
	lw	t0, 0(t0)	! block 1
	lw	s0, -4(sp)	! block 1
	ret
neighbors_are_available.2906:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
	mv	s0, t0	! block 1
	sw	t1, -16(sp)	! block 1
	sw	t2, -20(sp)	! block 1
	sw	t3, -24(sp)	! block 1
	mv	s1, t4	! block 1
	slli	t1, s0, 2	! block 1
	lw	t0, -20(sp)	! block 1
	add	t0, t0, t1	! block 1
	lw	t0, 0(t0)	! block 1
	mv	t1, s1	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, get_surface_id.2903	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	mv	s2, t0	! block 1
	slli	t1, s0, 2	! block 1
	lw	t0, -16(sp)	! block 1
	add	t0, t0, t1	! block 1
	lw	t0, 0(t0)	! block 1
	mv	t1, s1	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, get_surface_id.2903	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	bne	t0, s2, beq_else.10396	
	slli	t1, s0, 2	! block 2
	lw	t0, -24(sp)	! block 2
	add	t0, t0, t1	! block 2
	lw	t0, 0(t0)	! block 2
	mv	t1, s1	! block 2
	subi	sp, sp, 32	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, get_surface_id.2903	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 32	! block 2
	bne	t0, s2, beq_else.10397	
	subi	t0, s0, 1	! block 4
	slli	t1, t0, 2	! block 4
	lw	t0, -20(sp)	! block 4
	add	t0, t0, t1	! block 4
	lw	t0, 0(t0)	! block 4
	mv	t1, s1	! block 4
	subi	sp, sp, 32	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, get_surface_id.2903	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 32	! block 4
	bne	t0, s2, beq_else.10398	
	addi	t0, s0, 1	! block 6
	slli	t1, t0, 2	! block 6
	lw	t0, -20(sp)	! block 6
	add	t0, t0, t1	! block 6
	lw	t0, 0(t0)	! block 6
	mv	t1, s1	! block 6
	subi	sp, sp, 32	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, get_surface_id.2903	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 32	! block 6
	bne	t0, s2, beq_else.10399	
	li	t0, 1	! block 8
	lw	s2, -4(sp)	! block 8
	lw	s1, -8(sp)	! block 8
	lw	s0, -12(sp)	! block 8
	ret
beq_else.10399:
	li	t0, 0	! block 9
	lw	s2, -4(sp)	! block 9
	lw	s1, -8(sp)	! block 9
	lw	s0, -12(sp)	! block 9
	ret
beq_else.10398:
	li	t0, 0	! block 7
	lw	s2, -4(sp)	! block 7
	lw	s1, -8(sp)	! block 7
	lw	s0, -12(sp)	! block 7
	ret
beq_else.10397:
	li	t0, 0	! block 5
	lw	s2, -4(sp)	! block 5
	lw	s1, -8(sp)	! block 5
	lw	s0, -12(sp)	! block 5
	ret
beq_else.10396:
	li	t0, 0	! block 3
	lw	s2, -4(sp)	! block 3
	lw	s1, -8(sp)	! block 3
	lw	s0, -12(sp)	! block 3
	ret
try_exploit_neighbors.2912:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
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
loop.7493:
	slli	t0, s1, 2	! block 2
	add	t0, s2, t0	! block 2
	lw	t0, 0(t0)	! block 2
	sw	t0, -36(sp)	! block 2
	li	t0, 4	! block 2
	blt	t0, s0, bge_else.10400	
	lw	t0, -36(sp)	! block 3
	mv	t1, s0	! block 3
	subi	sp, sp, 40	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, get_surface_id.2903	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 40	! block 3
	blt	t0, zero, bge_else.10401	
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
	bne	t0, zero, beq_else.10402	
	slli	t0, s1, 2	! block 7
	add	t0, s2, t0	! block 7
	lw	t0, 0(t0)	! block 7
	lw	t6, -16(sp)	! block 7
	mv	t1, s0	! block 7
	lw	s2, -4(sp)	! block 7
	lw	s1, -8(sp)	! block 7
	lw	s0, -12(sp)	! block 7
	lw	tmp, 0(t6)	! block 7
	jalr	zero, tmp, 0	! block 7
beq_else.10402:
	lw	t0, -36(sp)	! block 8
	subi	sp, sp, 40	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, p_calc_diffuse.2632	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 40	! block 8
	slli	t1, s0, 2	! block 8
	add	t0, t0, t1	! block 8
	lw	t0, 0(t0)	! block 8
	bne	t0, zero, beq_else.10403	
	jal	zero, beq_cont.10404	
beq_else.10403:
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
beq_cont.10404:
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
	beq zero, zero, 	loop.7493
bge_else.10401:
	lw	s2, -4(sp)	! block 6
	lw	s1, -8(sp)	! block 6
	lw	s0, -12(sp)	! block 6
	ret
bge_else.10400:
	lw	s2, -4(sp)	! block 4
	lw	s1, -8(sp)	! block 4
	lw	s0, -12(sp)	! block 4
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
	jal	ra, print_int.2536	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	li	t0, 32	! block 1
	print_char	t0	! block 1
	lw	t0, 4(s0)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, print_int.2536	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	li	t0, 32	! block 1
	print_char	t0	! block 1
	li	t0, 255	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, print_int.2536	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	li	t0, 10	! block 1
	print_char	t0	! block 1
	lw	s0, -4(sp)	! block 1
	ret
write_rgb_element_int.2921:
	ftoi	t0, f0	! block 1
	li	t1, 255	! block 1
	blt	t1, t0, bge_else.10405	
	blt	t0, zero, bge_else.10407	
	jal	zero, bge_cont.10408	
bge_else.10407:
	li	t0, 0	! block 5
bge_cont.10408:
	jal	zero, bge_cont.10406	
bge_else.10405:
	li	t0, 255	! block 3
bge_cont.10406:
	jal	zero, print_int.2536	! block 7
write_rgb_element_char.2923:
	ftoi	t0, f0	! block 1
	li	t1, 255	! block 1
	blt	t1, t0, bge_else.10409	
	blt	t0, zero, bge_else.10411	
	jal	zero, bge_cont.10412	
bge_else.10411:
	li	t0, 0	! block 5
bge_cont.10412:
	jal	zero, bge_cont.10410	
bge_else.10409:
	li	t0, 255	! block 3
bge_cont.10410:
	print_char	t0	! block 7
	ret
write_rgb.2925:
	sw	s0, -4(sp)	! block 1
	lw	s0, 4(t6)	! block 1
	li	t1, 3	! block 1
	bne	t0, t1, beq_else.10413	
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
	print_char	t0	! block 2
	lw	s0, -4(sp)	! block 2
	ret
beq_else.10413:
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
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
	lw	t2, 12(t6)	! block 1
	sw	t2, -16(sp)	! block 1
	lw	t2, 8(t6)	! block 1
	sw	t2, -20(sp)	! block 1
	lw	t2, 4(t6)	! block 1
	sw	t2, -24(sp)	! block 1
	mv	s0, t0	! block 1
	mv	s1, t1	! block 1
loop.7536:
	li	t0, 4	! block 2
	blt	t0, s1, bge_else.10414	
	mv	t0, s0	! block 3
	mv	t1, s1	! block 3
	subi	sp, sp, 32	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, get_surface_id.2903	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 32	! block 3
	blt	t0, zero, bge_else.10415	
	mv	t0, s0	! block 5
	subi	sp, sp, 32	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, p_calc_diffuse.2632	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 32	! block 5
	slli	t1, s1, 2	! block 5
	add	t0, t0, t1	! block 5
	lw	t0, 0(t0)	! block 5
	bne	t0, zero, beq_else.10416	
	jal	zero, beq_cont.10417	
beq_else.10416:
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
beq_cont.10417:
	addi	t0, s1, 1	! block 9
	mv	t1, s0	! block 9
	mv	s0, t1	! block 9
	mv	s1, t0	! block 9
	beq zero, zero, 	loop.7536
bge_else.10415:
	lw	s2, -4(sp)	! block 6
	lw	s1, -8(sp)	! block 6
	lw	s0, -12(sp)	! block 6
	ret
bge_else.10414:
	lw	s2, -4(sp)	! block 4
	lw	s1, -8(sp)	! block 4
	lw	s0, -12(sp)	! block 4
	ret
pretrace_pixels.2930:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
	fsw	f9, -16(sp)	! block 1
	fsw	f8, -20(sp)	! block 1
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
loop.7557:
	blt	s0, zero, bge_else.10418	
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
	beq zero, zero, 	loop.7557
bge_else.10418:
	lw	s2, -4(sp)	! block 4
	lw	s1, -8(sp)	! block 4
	lw	s0, -12(sp)	! block 4
	flw	f9, -16(sp)	! block 4
	flw	f8, -20(sp)	! block 4
	flw	f10, -24(sp)	! block 4
	ret
pretrace_line.2937:
	sw	s1, -4(sp)	! block 1
	sw	s0, -8(sp)	! block 1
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
	flw	f1, 0(t1)	! block 1
	lw	t1, 4(t3)	! block 1
	sub	t1, t5, t1	! block 1
	itof	f0, t1	! block 1
	fmul	f3, f1, f0	! block 1
	flw	f0, 0(t2)	! block 1
	fmul	f1, f0, f3	! block 1
	flw	f0, 0(t4)	! block 1
	fadd	f0, f1, f0	! block 1
	flw	f1, 4(t2)	! block 1
	fmul	f2, f1, f3	! block 1
	flw	f1, 4(t4)	! block 1
	fadd	f1, f2, f1	! block 1
	flw	f2, 8(t2)	! block 1
	fmul	f3, f2, f3	! block 1
	flw	f2, 8(t4)	! block 1
	fadd	f2, f3, f2	! block 1
	lw	t0, 0(t0)	! block 1
	subi	t1, t0, 1	! block 1
	mv	t0, s0	! block 1
	mv	t2, s1	! block 1
	lw	s1, -4(sp)	! block 1
	lw	s0, -8(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	zero, tmp, 0	! block 1
scan_pixel.2941:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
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
loop.7610:
	lw	t0, -32(sp)	! block 2
	lw	t0, 0(t0)	! block 2
	blt	s0, t0, bge_else.10419	
	lw	s2, -4(sp)	! block 3
	lw	s1, -8(sp)	! block 3
	lw	s0, -12(sp)	! block 3
	ret
bge_else.10419:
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
	bne	t0, zero, beq_else.10420	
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
	jal	zero, beq_cont.10421	
beq_else.10420:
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
beq_cont.10421:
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
	beq zero, zero, 	loop.7610
scan_line.2948:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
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
loop.7635:
	lw	t0, -24(sp)	! block 2
	lw	t0, 4(t0)	! block 2
	blt	s0, t0, bge_else.10422	
	lw	s2, -4(sp)	! block 3
	lw	s1, -8(sp)	! block 3
	lw	s0, -12(sp)	! block 3
	ret
bge_else.10422:
	subi	t0, t0, 1	! block 4
	blt	s0, t0, bge_else.10423	
	jal	zero, bge_cont.10424	
bge_else.10423:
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
bge_cont.10424:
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
	beq zero, zero, 	loop.7635
create_float5x3array.2955:
	sw	s0, -4(sp)	! block 1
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
	mv	s0, t0	! block 1
	li	t0, 3	! block 1
	la	tmp, l.6269	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	sw	t0, 4(s0)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.6269	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	sw	t0, 8(s0)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.6269	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	sw	t0, 12(s0)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.6269	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	sw	t0, 16(s0)	! block 1
	mv	t0, s0	! block 1
	lw	s0, -4(sp)	! block 1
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
	sw	s0, 8(t1)	! block 1
	lw	t0, -16(sp)	! block 1
	sw	t0, 4(t1)	! block 1
	sw	s1, 0(t1)	! block 1
	mv	t0, t1	! block 1
	lw	s2, -4(sp)	! block 1
	lw	s1, -8(sp)	! block 1
	lw	s0, -12(sp)	! block 1
	ret
init_line_elements.2959:
	sw	s1, -4(sp)	! block 1
	sw	s0, -8(sp)	! block 1
	mv	s1, t0	! block 1
	mv	s0, t1	! block 1
loop.7691:
	blt	s0, zero, bge_else.10425	
	subi	sp, sp, 16	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, create_pixel.2957	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 16	! block 3
	slli	t1, s0, 2	! block 3
	add	t1, s1, t1	! block 3
	sw	t0, 0(t1)	! block 3
	subi	t0, s0, 1	! block 3
	mv	t1, s1	! block 3
	mv	s1, t1	! block 3
	mv	s0, t0	! block 3
	beq zero, zero, 	loop.7691
bge_else.10425:
	mv	t0, s1	! block 4
	lw	s1, -4(sp)	! block 4
	lw	s0, -8(sp)	! block 4
	ret
create_pixelline.2962:
	sw	s1, -4(sp)	! block 1
	sw	s0, -8(sp)	! block 1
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
	lw	s1, -4(sp)	! block 1
	lw	s0, -8(sp)	! block 1
	jal	zero, init_line_elements.2959	! block 1
tan.2964:
	sw	s0, -4(sp)	! block 1
	fsw	f9, -8(sp)	! block 1
	fsw	f8, -12(sp)	! block 1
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
	fmv	f9, f0	! block 1
	mv	t6, s0	! block 1
	fmv	f0, f8	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	finv	f0, f0	! block 1
	fmul	f0, f9, f0	! block 1
	lw	s0, -4(sp)	! block 1
	flw	f9, -8(sp)	! block 1
	flw	f8, -12(sp)	! block 1
	ret
adjust_position.2966:
	sw	s0, -4(sp)	! block 1
	fsw	f9, -8(sp)	! block 1
	fsw	f8, -12(sp)	! block 1
	fmv	f8, f1	! block 1
	lw	s0, 4(t6)	! block 1
	fmul	f1, f0, f0	! block 1
	la	tmp, l.7337	
	flw	f0, 0(tmp)	! block 1
	fadd	f0, f1, f0	! block 1
	fsqrt	f9, f0	! block 1
	la	tmp, l.6251	
	flw	f1, 0(tmp)	! block 1
	finv	f0, f9	! block 1
	fmul	f0, f1, f0	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, atan.2534	! block 1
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
	fmul	f0, f0, f9	! block 1
	lw	s0, -4(sp)	! block 1
	flw	f9, -8(sp)	! block 1
	flw	f8, -12(sp)	! block 1
	ret
calc_dirvec.2969:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
	fsw	f9, -16(sp)	! block 1
	fsw	f8, -20(sp)	! block 1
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
loop.7709:
	li	t0, 5	! block 2
	blt	s1, t0, bge_else.10426	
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
	lw	s2, -4(sp)	! block 3
	lw	s1, -8(sp)	! block 3
	lw	s0, -12(sp)	! block 3
	flw	f9, -16(sp)	! block 3
	flw	f8, -20(sp)	! block 3
	flw	f10, -24(sp)	! block 3
	jal	zero, vecset.2546	! block 3
bge_else.10426:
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
	beq zero, zero, 	loop.7709
calc_dirvecs.2977:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
	fsw	f8, -16(sp)	! block 1
	fmv	f8, f0	! block 1
	lw	t3, 4(t6)	! block 1
	sw	t3, -20(sp)	! block 1
	mv	s0, t0	! block 1
	mv	s2, t1	! block 1
	mv	s1, t2	! block 1
loop.7761:
	blt	s0, zero, bge_else.10427	
	itof	f0, s0	! block 3
	la	tmp, l.7762	
	flw	f1, 0(tmp)	! block 3
	fmul	f0, f0, f1	! block 3
	la	tmp, l.7763	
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
	la	tmp, l.7762	
	flw	f1, 0(tmp)	! block 3
	fmul	f0, f0, f1	! block 3
	la	tmp, l.7337	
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
	beq zero, zero, 	loop.7761
bge_else.10427:
	lw	s2, -4(sp)	! block 4
	lw	s1, -8(sp)	! block 4
	lw	s0, -12(sp)	! block 4
	flw	f8, -16(sp)	! block 4
	ret
calc_dirvec_rows.2982:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
	lw	t3, 4(t6)	! block 1
	sw	t3, -16(sp)	! block 1
	mv	s0, t0	! block 1
	mv	s2, t1	! block 1
	mv	s1, t2	! block 1
loop.7784:
	blt	s0, zero, bge_else.10428	
	itof	f0, s0	! block 3
	la	tmp, l.7762	
	flw	f1, 0(tmp)	! block 3
	fmul	f0, f0, f1	! block 3
	la	tmp, l.7763	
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
	beq zero, zero, 	loop.7784
bge_else.10428:
	lw	s2, -4(sp)	! block 4
	lw	s1, -8(sp)	! block 4
	lw	s0, -12(sp)	! block 4
	ret
create_dirvec.2986:
	sw	s1, -4(sp)	! block 1
	sw	s0, -8(sp)	! block 1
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
	mv	t1, hp	! block 1
	addi	hp, hp, 8	! block 1
	sw	t0, 4(t1)	! block 1
	sw	s0, 0(t1)	! block 1
	mv	t0, t1	! block 1
	lw	s1, -4(sp)	! block 1
	lw	s0, -8(sp)	! block 1
	ret
create_dirvec_elements.2988:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
	lw	s2, 4(t6)	! block 1
	mv	s1, t0	! block 1
	mv	s0, t1	! block 1
loop.7802:
	blt	s0, zero, bge_else.10429	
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
	beq zero, zero, 	loop.7802
bge_else.10429:
	lw	s2, -4(sp)	! block 4
	lw	s1, -8(sp)	! block 4
	lw	s0, -12(sp)	! block 4
	ret
create_dirvecs.2991:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
	lw	s1, 12(t6)	! block 1
	lw	t1, 8(t6)	! block 1
	sw	t1, -16(sp)	! block 1
	lw	t1, 4(t6)	! block 1
	sw	t1, -20(sp)	! block 1
	mv	s0, t0	! block 1
loop.7807:
	blt	s0, zero, bge_else.10430	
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
	beq zero, zero, 	loop.7807
bge_else.10430:
	lw	s2, -4(sp)	! block 4
	lw	s1, -8(sp)	! block 4
	lw	s0, -12(sp)	! block 4
	ret
init_dirvec_constants.2993:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
	lw	s2, 4(t6)	! block 1
	mv	s1, t0	! block 1
	mv	s0, t1	! block 1
loop.7816:
	blt	s0, zero, bge_else.10431	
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
	beq zero, zero, 	loop.7816
bge_else.10431:
	lw	s2, -4(sp)	! block 4
	lw	s1, -8(sp)	! block 4
	lw	s0, -12(sp)	! block 4
	ret
init_vecset_constants.2996:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
	lw	s1, 8(t6)	! block 1
	lw	s2, 4(t6)	! block 1
	mv	s0, t0	! block 1
loop.7821:
	blt	s0, zero, bge_else.10432	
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
	beq zero, zero, 	loop.7821
bge_else.10432:
	lw	s2, -4(sp)	! block 4
	lw	s1, -8(sp)	! block 4
	lw	s0, -12(sp)	! block 4
	ret
init_dirvecs.2998:
	sw	s1, -4(sp)	! block 1
	sw	s0, -8(sp)	! block 1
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
	lw	s1, -4(sp)	! block 1
	lw	s0, -8(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	zero, tmp, 0	! block 1
add_reflection.3000:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
	fsw	f9, -16(sp)	! block 1
	fsw	f8, -20(sp)	! block 1
	fsw	f11, -24(sp)	! block 1
	fsw	f10, -28(sp)	! block 1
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
	sw	t0, 0(t1)	! block 1
	lw	s2, -4(sp)	! block 1
	lw	s1, -8(sp)	! block 1
	lw	s0, -12(sp)	! block 1
	flw	f9, -16(sp)	! block 1
	flw	f8, -20(sp)	! block 1
	flw	f11, -24(sp)	! block 1
	flw	f10, -28(sp)	! block 1
	ret
setup_rect_reflection.3007:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
	fsw	f9, -16(sp)	! block 1
	fsw	f8, -20(sp)	! block 1
	fsw	f11, -24(sp)	! block 1
	fsw	f10, -28(sp)	! block 1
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
	lw	t0, -32(sp)	! block 1
	sw	t1, 0(t0)	! block 1
	lw	s2, -4(sp)	! block 1
	lw	s1, -8(sp)	! block 1
	lw	s0, -12(sp)	! block 1
	flw	f9, -16(sp)	! block 1
	flw	f8, -20(sp)	! block 1
	flw	f11, -24(sp)	! block 1
	flw	f10, -28(sp)	! block 1
	ret
setup_surface_reflection.3010:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
	fsw	f9, -16(sp)	! block 1
	fsw	f8, -20(sp)	! block 1
	fsw	f12, -24(sp)	! block 1
	fsw	f11, -28(sp)	! block 1
	fsw	f10, -32(sp)	! block 1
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
	fmv	f11, f0	! block 1
	la	tmp, l.6252	
	flw	f8, 0(tmp)	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_a.2594	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	fmul	f0, f8, f0	! block 1
	fmul	f0, f0, f11	! block 1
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
	fmul	f0, f0, f11	! block 1
	flw	f1, 4(s1)	! block 1
	fsub	f8, f0, f1	! block 1
	la	tmp, l.6252	
	flw	f12, 0(tmp)	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, o_param_c.2598	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	fmul	f0, f12, f0	! block 1
	fmul	f0, f0, f11	! block 1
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
	lw	t0, -36(sp)	! block 1
	sw	t1, 0(t0)	! block 1
	lw	s2, -4(sp)	! block 1
	lw	s1, -8(sp)	! block 1
	lw	s0, -12(sp)	! block 1
	flw	f9, -16(sp)	! block 1
	flw	f8, -20(sp)	! block 1
	flw	f12, -24(sp)	! block 1
	flw	f11, -28(sp)	! block 1
	flw	f10, -32(sp)	! block 1
	ret
setup_reflections.3013:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
	mv	s1, t0	! block 1
	lw	s2, 12(t6)	! block 1
	lw	t0, 8(t6)	! block 1
	sw	t0, -16(sp)	! block 1
	lw	t1, 4(t6)	! block 1
	blt	s1, zero, bge_else.10433	
	slli	t0, s1, 2	! block 2
	add	t0, t1, t0	! block 2
	lw	s0, 0(t0)	! block 2
	mv	t0, s0	! block 2
	subi	sp, sp, 24	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, o_reflectiontype.2588	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 24	! block 2
	li	t1, 2	! block 2
	bne	t0, t1, beq_else.10434	
	mv	t0, s0	! block 4
	subi	sp, sp, 24	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, o_diffuse.2608	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 24	! block 4
	la	tmp, l.6251	
	flw	f1, 0(tmp)	! block 4
	fless	t0, f0, f1	! block 4
	bne	t0, zero, beq_else.10435	
	lw	s2, -4(sp)	! block 6
	lw	s1, -8(sp)	! block 6
	lw	s0, -12(sp)	! block 6
	ret
beq_else.10435:
	mv	t0, s0	! block 7
	subi	sp, sp, 24	! block 7
	sw	ra, 0(sp)	! block 7
	jal	ra, o_form.2586	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 24	! block 7
	li	t1, 1	! block 7
	bne	t0, t1, beq_else.10436	
	lw	t6, -16(sp)	! block 8
	mv	t0, s1	! block 8
	mv	t1, s0	! block 8
	lw	s2, -4(sp)	! block 8
	lw	s1, -8(sp)	! block 8
	lw	s0, -12(sp)	! block 8
	lw	tmp, 0(t6)	! block 8
	jalr	zero, tmp, 0	! block 8
beq_else.10436:
	li	t1, 2	! block 9
	bne	t0, t1, beq_else.10437	
	mv	t6, s2	! block 10
	mv	t0, s1	! block 10
	mv	t1, s0	! block 10
	lw	s2, -4(sp)	! block 10
	lw	s1, -8(sp)	! block 10
	lw	s0, -12(sp)	! block 10
	lw	tmp, 0(t6)	! block 10
	jalr	zero, tmp, 0	! block 10
beq_else.10437:
	lw	s2, -4(sp)	! block 11
	lw	s1, -8(sp)	! block 11
	lw	s0, -12(sp)	! block 11
	ret
beq_else.10434:
	lw	s2, -4(sp)	! block 5
	lw	s1, -8(sp)	! block 5
	lw	s0, -12(sp)	! block 5
	ret
bge_else.10433:
	lw	s2, -4(sp)	! block 3
	lw	s1, -8(sp)	! block 3
	lw	s0, -12(sp)	! block 3
	ret
rt.3015:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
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
	la	tmp, l.7900	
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
	lw	s2, -4(sp)	! block 1
	lw	s1, -8(sp)	! block 1
	lw	s0, -12(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	zero, tmp, 0	! block 1
_min_caml_start: # main entry point
	subi sp, sp, 4
	sw ra, 0(sp)
#	main program starts
	li	t0, 1	! block 1
	mv	t1, zero	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	sw	t0, -4(sp)	! block 1
	la	tmp, l.6269	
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
	sw	t0, -8(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.6269	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 16	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 16	! block 1
	sw	t0, -12(sp)	! block 1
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
	li	t0, 1	! block 1
	la	tmp, l.7221	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 24	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 24	! block 1
	sw	t0, -24(sp)	! block 1
	li	s0, 50	! block 1
	li	t0, 1	! block 1
	li	t1, -1	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	mv	t1, t0	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	sw	t0, -28(sp)	! block 1
	li	s0, 1	! block 1
	lw	t0, -28(sp)	! block 1
	lw	t1, 0(t0)	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	mv	t1, t0	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 32	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 32	! block 1
	sw	t0, -32(sp)	! block 1
	li	t0, 1	! block 1
	la	tmp, l.6269	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	mv	s0, t0	! block 1
	li	t0, 1	! block 1
	mv	t1, zero	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	sw	t0, -36(sp)	! block 1
	li	t0, 1	! block 1
	la	tmp, l.7081	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 40	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 40	! block 1
	sw	t0, -40(sp)	! block 1
	li	t0, 3	! block 1
	la	tmp, l.6269	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 48	! block 1
	sw	t0, -44(sp)	! block 1
	li	t0, 1	! block 1
	mv	t1, zero	! block 1
	subi	sp, sp, 48	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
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
	li	t0, 2	! block 1
	mv	t1, zero	! block 1
	subi	sp, sp, 72	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 72	! block 1
	sw	t0, -68(sp)	! block 1
	li	t0, 2	! block 1
	mv	t1, zero	! block 1
	subi	sp, sp, 72	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 72	! block 1
	sw	t0, -72(sp)	! block 1
	li	t0, 1	! block 1
	la	tmp, l.6269	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 80	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 80	! block 1
	sw	t0, -76(sp)	! block 1
	li	t0, 3	! block 1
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
	la	tmp, l.6269	
	flw	f0, 0(tmp)	! block 1
	mv	t0, zero	! block 1
	subi	sp, sp, 104	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 104	! block 1
	mv	s1, t0	! block 1
	mv	t0, zero	! block 1
	mv	t1, s1	! block 1
	subi	sp, sp, 104	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 104	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 8	! block 1
	sw	t0, 4(t1)	! block 1
	sw	s1, 0(t1)	! block 1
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
	sw	t0, -104(sp)	! block 1
	la	tmp, l.6269	
	flw	f0, 0(tmp)	! block 1
	mv	t0, zero	! block 1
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
	mv	s1, t0	! block 1
	li	t0, 60	! block 1
	mv	t1, s2	! block 1
	subi	sp, sp, 112	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 112	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 8	! block 1
	sw	t0, 4(t1)	! block 1
	sw	s1, 0(t1)	! block 1
	sw	t1, -108(sp)	! block 1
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
	subi	sp, sp, 112	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 112	! block 1
	sw	t0, -112(sp)	! block 1
	li	t0, 1	! block 1
	mv	t1, zero	! block 1
	subi	sp, sp, 120	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 120	! block 1
	sw	t0, -116(sp)	! block 1
	la	tmp, l.8030	
	flw	f0, 0(tmp)	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t0, sin_reduce_to_pi_half.2518	
	sw	t0, 0(t1)	! block 1
	fsw	f0, 8(t1)	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t2, sin_reduce_to_pi.2520	
	sw	t2, 0(t0)	! block 1
	sw	t1, 12(t0)	! block 1
	fsw	f0, 8(t0)	! block 1
	sw	hp, -120(sp)	! block 1
	addi	hp, hp, 8	! block 1
	la	t2, sin.2522	
	lw	t1, -120(sp)	! block 1
	sw	t2, 0(t1)	! block 1
	lw	t1, -120(sp)	! block 1
	sw	t0, 4(t1)	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t0, cos_reduce_to_pi_half.2526	
	sw	t0, 0(t1)	! block 1
	fsw	f0, 8(t1)	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t2, cos_reduce_to_pi.2528	
	sw	t2, 0(t0)	! block 1
	fsw	f0, 8(t0)	! block 1
	sw	t1, 4(t0)	! block 1
	sw	hp, -124(sp)	! block 1
	addi	hp, hp, 8	! block 1
	la	t2, cos.2530	
	lw	t1, -124(sp)	! block 1
	sw	t2, 0(t1)	! block 1
	lw	t1, -124(sp)	! block 1
	sw	t0, 4(t1)	! block 1
	mv	t4, hp	! block 1
	addi	hp, hp, 32	! block 1
	la	t0, read_screen_settings.2657	
	sw	t0, 0(t4)	! block 1
	lw	t0, -16(sp)	! block 1
	sw	t0, 28(t4)	! block 1
	lw	t0, -120(sp)	! block 1
	sw	t0, 24(t4)	! block 1
	lw	t0, -96(sp)	! block 1
	sw	t0, 20(t4)	! block 1
	lw	t0, -92(sp)	! block 1
	sw	t0, 16(t4)	! block 1
	lw	t0, -88(sp)	! block 1
	sw	t0, 12(t4)	! block 1
	lw	t0, -12(sp)	! block 1
	sw	t0, 8(t4)	! block 1
	lw	t0, -124(sp)	! block 1
	sw	t0, 4(t4)	! block 1
	mv	t3, hp	! block 1
	addi	hp, hp, 24	! block 1
	la	t0, read_light.2659	
	sw	t0, 0(t3)	! block 1
	lw	t0, -120(sp)	! block 1
	sw	t0, 16(t3)	! block 1
	lw	t0, -20(sp)	! block 1
	sw	t0, 12(t3)	! block 1
	lw	t0, -124(sp)	! block 1
	sw	t0, 8(t3)	! block 1
	lw	t0, -24(sp)	! block 1
	sw	t0, 4(t3)	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t1, rotate_quadratic_matrix.2661	
	sw	t1, 0(t0)	! block 1
	lw	t1, -120(sp)	! block 1
	sw	t1, 8(t0)	! block 1
	lw	t1, -124(sp)	! block 1
	sw	t1, 4(t0)	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t2, read_nth_object.2664	
	sw	t2, 0(t1)	! block 1
	sw	t0, 8(t1)	! block 1
	lw	t0, -8(sp)	! block 1
	sw	t0, 4(t1)	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t2, read_object.2666	
	sw	t2, 0(t0)	! block 1
	sw	t1, 8(t0)	! block 1
	lw	t1, -4(sp)	! block 1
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
	lw	t0, -28(sp)	! block 1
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
	lw	t0, -32(sp)	! block 1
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
	lw	t0, -8(sp)	! block 1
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
	lw	t1, -8(sp)	! block 1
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
	lw	t0, -8(sp)	! block 1
	sw	t0, 4(t3)	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t0, iter_setup_dirvec_constants.2771	
	sw	t0, 0(t1)	! block 1
	lw	t0, -8(sp)	! block 1
	sw	t0, 4(t1)	! block 1
	sw	hp, -132(sp)	! block 1
	addi	hp, hp, 16	! block 1
	la	t4, setup_dirvec_constants.2774	
	lw	t0, -132(sp)	! block 1
	sw	t4, 0(t0)	! block 1
	lw	t4, -132(sp)	! block 1
	lw	t0, -4(sp)	! block 1
	sw	t0, 8(t4)	! block 1
	lw	t0, -132(sp)	! block 1
	sw	t1, 4(t0)	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t0, setup_startp_constants.2776	
	sw	t0, 0(t1)	! block 1
	lw	t0, -8(sp)	! block 1
	sw	t0, 4(t1)	! block 1
	mv	s2, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t0, setup_startp.2779	
	sw	t0, 0(s2)	! block 1
	lw	t0, -84(sp)	! block 1
	sw	t0, 12(s2)	! block 1
	sw	t1, 8(s2)	! block 1
	lw	t0, -4(sp)	! block 1
	sw	t0, 4(s2)	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t1, check_all_inside.2801	
	sw	t1, 0(t0)	! block 1
	lw	t1, -8(sp)	! block 1
	sw	t1, 4(t0)	! block 1
	mv	t4, hp	! block 1
	addi	hp, hp, 32	! block 1
	la	t1, shadow_check_and_group.2807	
	sw	t1, 0(t4)	! block 1
	sw	t2, 28(t4)	! block 1
	sw	s0, 24(t4)	! block 1
	lw	t1, -8(sp)	! block 1
	sw	t1, 20(t4)	! block 1
	lw	t1, -108(sp)	! block 1
	sw	t1, 16(t4)	! block 1
	lw	t1, -20(sp)	! block 1
	sw	t1, 12(t4)	! block 1
	lw	t1, -44(sp)	! block 1
	sw	t1, 8(t4)	! block 1
	sw	t0, 4(t4)	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t5, shadow_check_one_or_group.2810	
	sw	t5, 0(t1)	! block 1
	sw	t4, 8(t1)	! block 1
	lw	t4, -28(sp)	! block 1
	sw	t4, 4(t1)	! block 1
	mv	t4, hp	! block 1
	addi	hp, hp, 24	! block 1
	la	t5, shadow_check_one_or_matrix.2813	
	sw	t5, 0(t4)	! block 1
	sw	t2, 20(t4)	! block 1
	sw	s0, 16(t4)	! block 1
	sw	t1, 12(t4)	! block 1
	lw	t1, -108(sp)	! block 1
	sw	t1, 8(t4)	! block 1
	lw	t1, -44(sp)	! block 1
	sw	t1, 4(t4)	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 40	! block 1
	la	t2, solve_each_element.2816	
	sw	t2, 0(t1)	! block 1
	lw	t2, -40(sp)	! block 1
	sw	t2, 36(t1)	! block 1
	lw	t2, -80(sp)	! block 1
	sw	t2, 32(t1)	! block 1
	sw	s0, 28(t1)	! block 1
	sw	t6, 24(t1)	! block 1
	lw	t2, -8(sp)	! block 1
	sw	t2, 20(t1)	! block 1
	lw	t2, -36(sp)	! block 1
	sw	t2, 16(t1)	! block 1
	lw	t2, -44(sp)	! block 1
	sw	t2, 12(t1)	! block 1
	lw	t2, -48(sp)	! block 1
	sw	t2, 8(t1)	! block 1
	sw	t0, 4(t1)	! block 1
	mv	t2, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t5, solve_one_or_network.2820	
	sw	t5, 0(t2)	! block 1
	sw	t1, 8(t2)	! block 1
	lw	t1, -28(sp)	! block 1
	sw	t1, 4(t2)	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 24	! block 1
	la	t5, trace_or_matrix.2824	
	sw	t5, 0(t1)	! block 1
	lw	t5, -40(sp)	! block 1
	sw	t5, 20(t1)	! block 1
	lw	t5, -80(sp)	! block 1
	sw	t5, 16(t1)	! block 1
	sw	s0, 12(t1)	! block 1
	sw	t6, 8(t1)	! block 1
	sw	t2, 4(t1)	! block 1
	mv	s1, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t2, judge_intersection.2828	
	sw	t2, 0(s1)	! block 1
	sw	t1, 12(s1)	! block 1
	lw	t1, -40(sp)	! block 1
	sw	t1, 8(s1)	! block 1
	lw	t1, -32(sp)	! block 1
	sw	t1, 4(s1)	! block 1
	mv	t2, hp	! block 1
	addi	hp, hp, 40	! block 1
	la	t1, solve_each_element_fast.2830	
	sw	t1, 0(t2)	! block 1
	lw	t1, -40(sp)	! block 1
	sw	t1, 36(t2)	! block 1
	lw	t1, -84(sp)	! block 1
	sw	t1, 32(t2)	! block 1
	sw	t3, 28(t2)	! block 1
	sw	s0, 24(t2)	! block 1
	lw	t1, -8(sp)	! block 1
	sw	t1, 20(t2)	! block 1
	lw	t1, -36(sp)	! block 1
	sw	t1, 16(t2)	! block 1
	lw	t1, -44(sp)	! block 1
	sw	t1, 12(t2)	! block 1
	lw	t1, -48(sp)	! block 1
	sw	t1, 8(t2)	! block 1
	sw	t0, 4(t2)	! block 1
	mv	t0, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t1, solve_one_or_network_fast.2834	
	sw	t1, 0(t0)	! block 1
	sw	t2, 8(t0)	! block 1
	lw	t1, -28(sp)	! block 1
	sw	t1, 4(t0)	! block 1
	mv	t2, hp	! block 1
	addi	hp, hp, 24	! block 1
	la	t1, trace_or_matrix_fast.2838	
	sw	t1, 0(t2)	! block 1
	lw	t1, -40(sp)	! block 1
	sw	t1, 16(t2)	! block 1
	sw	t3, 12(t2)	! block 1
	sw	s0, 8(t2)	! block 1
	sw	t0, 4(t2)	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t0, judge_intersection_fast.2842	
	sw	t0, 0(t1)	! block 1
	sw	t2, 12(t1)	! block 1
	lw	t0, -40(sp)	! block 1
	sw	t0, 8(t1)	! block 1
	lw	t0, -32(sp)	! block 1
	sw	t0, 4(t1)	! block 1
	mv	t3, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t0, get_nvector_rect.2844	
	sw	t0, 0(t3)	! block 1
	lw	t0, -52(sp)	! block 1
	sw	t0, 8(t3)	! block 1
	lw	t0, -36(sp)	! block 1
	sw	t0, 4(t3)	! block 1
	mv	t2, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t0, get_nvector_plane.2846	
	sw	t0, 0(t2)	! block 1
	lw	t0, -52(sp)	! block 1
	sw	t0, 4(t2)	! block 1
	mv	t5, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t0, get_nvector_second.2848	
	sw	t0, 0(t5)	! block 1
	lw	t0, -52(sp)	! block 1
	sw	t0, 8(t5)	! block 1
	lw	t0, -44(sp)	! block 1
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
	lw	t2, -56(sp)	! block 1
	sw	t2, 12(t5)	! block 1
	lw	t2, -120(sp)	! block 1
	sw	t2, 8(t5)	! block 1
	lw	t2, -124(sp)	! block 1
	sw	t2, 4(t5)	! block 1
	mv	t6, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t2, add_light.2856	
	sw	t2, 0(t6)	! block 1
	lw	t2, -56(sp)	! block 1
	sw	t2, 8(t6)	! block 1
	lw	t2, -64(sp)	! block 1
	sw	t2, 4(t6)	! block 1
	mv	t3, hp	! block 1
	addi	hp, hp, 40	! block 1
	la	t2, trace_reflections.2860	
	sw	t2, 0(t3)	! block 1
	sw	t4, 32(t3)	! block 1
	lw	t2, -112(sp)	! block 1
	sw	t2, 28(t3)	! block 1
	lw	t2, -32(sp)	! block 1
	sw	t2, 24(t3)	! block 1
	lw	t2, -52(sp)	! block 1
	sw	t2, 20(t3)	! block 1
	sw	t1, 16(t3)	! block 1
	lw	t2, -36(sp)	! block 1
	sw	t2, 12(t3)	! block 1
	lw	t2, -48(sp)	! block 1
	sw	t2, 8(t3)	! block 1
	sw	t6, 4(t3)	! block 1
	mv	t2, hp	! block 1
	addi	hp, hp, 88	! block 1
	la	s0, trace_ray.2865	
	sw	s0, 0(t2)	! block 1
	sw	t5, 80(t2)	! block 1
	sw	t3, 76(t2)	! block 1
	lw	t3, -40(sp)	! block 1
	sw	t3, 72(t2)	! block 1
	lw	t3, -56(sp)	! block 1
	sw	t3, 68(t2)	! block 1
	lw	t3, -80(sp)	! block 1
	sw	t3, 64(t2)	! block 1
	sw	t4, 60(t2)	! block 1
	sw	s2, 56(t2)	! block 1
	lw	t3, -64(sp)	! block 1
	sw	t3, 52(t2)	! block 1
	lw	t3, -32(sp)	! block 1
	sw	t3, 48(t2)	! block 1
	lw	t3, -8(sp)	! block 1
	sw	t3, 44(t2)	! block 1
	lw	t3, -52(sp)	! block 1
	sw	t3, 40(t2)	! block 1
	lw	t3, -116(sp)	! block 1
	sw	t3, 36(t2)	! block 1
	lw	t3, -20(sp)	! block 1
	sw	t3, 32(t2)	! block 1
	sw	s1, 28(t2)	! block 1
	lw	t3, -36(sp)	! block 1
	sw	t3, 24(t2)	! block 1
	lw	t3, -44(sp)	! block 1
	sw	t3, 20(t2)	! block 1
	lw	t3, -48(sp)	! block 1
	sw	t3, 16(t2)	! block 1
	sw	t0, 12(t2)	! block 1
	lw	t3, -24(sp)	! block 1
	sw	t3, 8(t2)	! block 1
	sw	t6, 4(t2)	! block 1
	mv	t3, hp	! block 1
	addi	hp, hp, 56	! block 1
	la	t6, trace_diffuse_ray.2871	
	sw	t6, 0(t3)	! block 1
	sw	t5, 48(t3)	! block 1
	lw	t5, -56(sp)	! block 1
	sw	t5, 44(t3)	! block 1
	sw	t4, 40(t3)	! block 1
	lw	t4, -32(sp)	! block 1
	sw	t4, 36(t3)	! block 1
	lw	t4, -8(sp)	! block 1
	sw	t4, 32(t3)	! block 1
	lw	t4, -52(sp)	! block 1
	sw	t4, 28(t3)	! block 1
	lw	t4, -20(sp)	! block 1
	sw	t4, 24(t3)	! block 1
	sw	t1, 20(t3)	! block 1
	lw	t1, -44(sp)	! block 1
	sw	t1, 16(t3)	! block 1
	lw	t1, -48(sp)	! block 1
	sw	t1, 12(t3)	! block 1
	sw	t0, 8(t3)	! block 1
	lw	t0, -60(sp)	! block 1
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
	lw	t3, -104(sp)	! block 1
	sw	t3, 4(t0)	! block 1
	mv	t3, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t4, calc_diffuse_using_1point.2887	
	sw	t4, 0(t3)	! block 1
	sw	t0, 12(t3)	! block 1
	lw	t0, -64(sp)	! block 1
	sw	t0, 8(t3)	! block 1
	lw	t0, -60(sp)	! block 1
	sw	t0, 4(t3)	! block 1
	mv	t4, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t0, calc_diffuse_using_5points.2890	
	sw	t0, 0(t4)	! block 1
	lw	t0, -64(sp)	! block 1
	sw	t0, 8(t4)	! block 1
	lw	t0, -60(sp)	! block 1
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
	lw	t3, -68(sp)	! block 1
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
	lw	t4, -68(sp)	! block 1
	sw	t4, 4(s2)	! block 1
	mv	t5, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t4, write_rgb.2925	
	sw	t4, 0(t5)	! block 1
	lw	t4, -64(sp)	! block 1
	sw	t4, 4(t5)	! block 1
	mv	t4, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t6, pretrace_diffuse_rays.2927	
	sw	t6, 0(t4)	! block 1
	sw	t1, 12(t4)	! block 1
	lw	t1, -104(sp)	! block 1
	sw	t1, 8(t4)	! block 1
	lw	t1, -60(sp)	! block 1
	sw	t1, 4(t4)	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 40	! block 1
	la	t6, pretrace_pixels.2930	
	sw	t6, 0(t1)	! block 1
	lw	t6, -16(sp)	! block 1
	sw	t6, 36(t1)	! block 1
	sw	t2, 32(t1)	! block 1
	lw	t2, -80(sp)	! block 1
	sw	t2, 28(t1)	! block 1
	lw	t2, -88(sp)	! block 1
	sw	t2, 24(t1)	! block 1
	lw	t2, -76(sp)	! block 1
	sw	t2, 20(t1)	! block 1
	lw	t2, -64(sp)	! block 1
	sw	t2, 16(t1)	! block 1
	lw	t2, -100(sp)	! block 1
	sw	t2, 12(t1)	! block 1
	sw	t4, 8(t1)	! block 1
	lw	t2, -72(sp)	! block 1
	sw	t2, 4(t1)	! block 1
	mv	t4, hp	! block 1
	addi	hp, hp, 32	! block 1
	la	t2, pretrace_line.2937	
	sw	t2, 0(t4)	! block 1
	lw	t2, -96(sp)	! block 1
	sw	t2, 24(t4)	! block 1
	lw	t2, -92(sp)	! block 1
	sw	t2, 20(t4)	! block 1
	lw	t2, -76(sp)	! block 1
	sw	t2, 16(t4)	! block 1
	sw	t1, 12(t4)	! block 1
	lw	t1, -68(sp)	! block 1
	sw	t1, 8(t4)	! block 1
	lw	t1, -72(sp)	! block 1
	sw	t1, 4(t4)	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 32	! block 1
	la	t2, scan_pixel.2941	
	sw	t2, 0(t1)	! block 1
	sw	t5, 24(t1)	! block 1
	sw	t3, 20(t1)	! block 1
	lw	t2, -64(sp)	! block 1
	sw	t2, 16(t1)	! block 1
	sw	s0, 12(t1)	! block 1
	lw	t2, -68(sp)	! block 1
	sw	t2, 8(t1)	! block 1
	sw	t0, 4(t1)	! block 1
	mv	t5, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t0, scan_line.2948	
	sw	t0, 0(t5)	! block 1
	sw	t1, 12(t5)	! block 1
	sw	t4, 8(t5)	! block 1
	lw	t0, -68(sp)	! block 1
	sw	t0, 4(t5)	! block 1
	mv	s1, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t0, create_pixelline.2962	
	sw	t0, 0(s1)	! block 1
	lw	t0, -68(sp)	! block 1
	sw	t0, 4(s1)	! block 1
	mv	t2, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t0, tan.2964	
	sw	t0, 0(t2)	! block 1
	lw	t0, -120(sp)	! block 1
	sw	t0, 8(t2)	! block 1
	lw	t0, -124(sp)	! block 1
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
	lw	t0, -104(sp)	! block 1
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
	lw	t0, -4(sp)	! block 1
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
	lw	t3, -104(sp)	! block 1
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
	lw	t0, -104(sp)	! block 1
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
	lw	t3, -112(sp)	! block 1
	sw	t3, 8(t2)	! block 1
	sw	t1, 4(t2)	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t3, setup_rect_reflection.3007	
	sw	t3, 0(t1)	! block 1
	lw	t3, -116(sp)	! block 1
	sw	t3, 12(t1)	! block 1
	lw	t3, -20(sp)	! block 1
	sw	t3, 8(t1)	! block 1
	sw	t2, 4(t1)	! block 1
	mv	t3, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t6, setup_surface_reflection.3010	
	sw	t6, 0(t3)	! block 1
	lw	t6, -116(sp)	! block 1
	sw	t6, 12(t3)	! block 1
	lw	t6, -20(sp)	! block 1
	sw	t6, 8(t3)	! block 1
	sw	t2, 4(t3)	! block 1
	mv	t2, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t6, setup_reflections.3013	
	sw	t6, 0(t2)	! block 1
	sw	t3, 12(t2)	! block 1
	sw	t1, 8(t2)	! block 1
	lw	t1, -8(sp)	! block 1
	sw	t1, 4(t2)	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 64	! block 1
	la	t3, rt.3015	
	sw	t3, 0(t1)	! block 1
	sw	s2, 56(t1)	! block 1
	sw	t2, 52(t1)	! block 1
	lw	t2, -132(sp)	! block 1
	sw	t2, 48(t1)	! block 1
	lw	t2, -76(sp)	! block 1
	sw	t2, 44(t1)	! block 1
	sw	t5, 40(t1)	! block 1
	lw	t2, -128(sp)	! block 1
	sw	t2, 36(t1)	! block 1
	sw	t4, 32(t1)	! block 1
	lw	t2, -4(sp)	! block 1
	sw	t2, 28(t1)	! block 1
	lw	t2, -108(sp)	! block 1
	sw	t2, 24(t1)	! block 1
	lw	t2, -20(sp)	! block 1
	sw	t2, 20(t1)	! block 1
	sw	t0, 16(t1)	! block 1
	lw	t0, -68(sp)	! block 1
	sw	t0, 12(t1)	! block 1
	lw	t0, -72(sp)	! block 1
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
