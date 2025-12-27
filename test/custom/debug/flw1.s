	.text
	jal	x0, _min_caml_start
	.data
	.align 2
l.318:	 # 3.140000
	.word	1078523331
	.align 2
l.317:	 # 3.141593
	.word	1078530011
	.align 2
l.306:	 # 0.000001
	.word	897581056
	.align 2
l.299:	 # 0.437500
	.word	1054867456
	.align 2
l.296:	 # 2.437500
	.word	1075576832
	.align 2
l.285:	 # 1.570796
	.word	1070141403
	.align 2
l.282:	 # 0.785398
	.word	1061752795
	.align 2
l.281:	 # 4.000000
	.word	1082130432
	.align 2
l.278:	 # 6.283185
	.word	1086918619
	.align 2
l.277:	 # 2.000000
	.word	1073741824
	.align 2
l.274:	 # 0.000000
	.word	0
	.align 2
l.273:	 # 7.000000
	.word	1088421888
	.align 2
l.272:	 # 5.000000
	.word	1084227584
	.align 2
l.271:	 # 3.000000
	.word	1077936128
	.align 2
l.270:	 # 1.000000
	.word	1065353216
	.align 2
l.269:	 # 0.001389
	.word	985008993
	.align 2
l.268:	 # 0.041667
	.word	1026206379
	.align 2
l.267:	 # 0.500000
	.word	1056964608
	.align 2
l.266:	 # 0.000198
	.word	961547521
	.align 2
l.265:	 # 0.008333
	.word	1007192200
	.align 2
l.264:	 # 0.166667
	.word	1042983595
	.text
	.global _min_caml_start
	.align 2
sin_taylor.98:
	la	tmp, l.264
	flw	f1, 0(tmp)	! line 4
	la	tmp, l.265
	flw	f2, 0(tmp)	! line 5
	la	tmp, l.266
	flw	f3, 0(tmp)	! line 6
	fmul	f4, f0, f0	! line 7
	fmul	f5, f0, f4	! line 8
	fmul	f6, f4, f5	! line 9
	fmul	f4, f4, f6	! line 10
	fmul	f1, f1, f5	! line 11
	fsub	f0, f0, f1	! line 11
	fmul	f1, f2, f6	! line 11
	fadd	f0, f0, f1	! line 11
	fmul	f1, f3, f4	! line 11
	fsub	f0, f0, f1	! line 11
	ret
cos_taylor.100:
	la	tmp, l.267
	flw	f1, 0(tmp)	! line 14
	la	tmp, l.268
	flw	f2, 0(tmp)	! line 15
	la	tmp, l.269
	flw	f3, 0(tmp)	! line 16
	fmul	f0, f0, f0	! line 17
	fmul	f4, f0, f0	! line 18
	fmul	f5, f0, f4	! line 19
	la	tmp, l.270
	flw	f6, 0(tmp)	! line 20
	fmul	f0, f1, f0	! line 20
	fsub	f0, f6, f0	! line 20
	fmul	f1, f2, f4	! line 20
	fadd	f0, f0, f1	! line 20
	fmul	f1, f3, f5	! line 20
	fsub	f0, f0, f1	! line 20
	ret
atan_taylor.102:
	fmul	f1, f0, f0	! line 23
	fmul	f2, f0, f1	! line 24
	fmul	f3, f1, f2	! line 25
	fmul	f1, f1, f3	! line 26
	la	tmp, l.271
	flw	f4, 0(tmp)	! line 27
	fdiv	f2, f2, f4	! line 27
	fsub	f0, f0, f2	! line 27
	la	tmp, l.272
	flw	f2, 0(tmp)	! line 27
	fdiv	f2, f3, f2	! line 27
	fadd	f0, f0, f2	! line 27
	la	tmp, l.273
	flw	f2, 0(tmp)	! line 27
	fdiv	f1, f1, f2	! line 27
	fsub	f0, f0, f1	! line 27
	ret
normalize.104:
	la	tmp, l.274
	flw	f1, 0(tmp)	! line 31
	fless	s0, f1, f0	! line 31-33
	li	s1, 0	! line 31-33
	bne	s0, s1, beq_else.335	! line 31-33
	la	tmp, l.277
	flw	f1, 0(tmp)	! line 31
	la	tmp, l.278
	flw	f1, 0(tmp)	! line 31
	fadd	f0, f1, f0	! line 31
	jal	x0, 	normalize.104	! line 31
beq_else.335:
	la	tmp, l.277
	flw	f1, 0(tmp)	! line 32
	la	tmp, l.278
	flw	f1, 0(tmp)	! line 32
	fless	s0, f1, f0	! line 32-33
	li	s1, 0	! line 32-33
	bne	s0, s1, beq_else.336	! line 32-33
	ret
beq_else.336:
	fsub	f0, f0, f1	! line 32
	jal	x0, 	normalize.104	! line 32
sin_reduce_to_pi_quarter.106:
	la	tmp, l.281
	flw	f1, 0(tmp)	! line 36
	la	tmp, l.282
	flw	f1, 0(tmp)	! line 36
	fless	s0, f0, f1	! line 36-37
	li	s1, 0	! line 36-37
	bne	s0, s1, beq_else.337	! line 36-37
	la	tmp, l.277
	flw	f1, 0(tmp)	! line 36
	la	tmp, l.285
	flw	f1, 0(tmp)	! line 36
	fsub	f0, f1, f0	! line 36
	jal	x0, 	cos_taylor.100	! line 36
beq_else.337:
	jal	x0, 	sin_taylor.98	! line 37
sin_reduce_to_pi_half.108:
	flw	f1, 8(t6)	! line 0
	la	tmp, l.277
	flw	f2, 0(tmp)	! line 40
	la	tmp, l.285
	flw	f2, 0(tmp)	! line 40
	fless	s0, f0, f2	! line 40-41
	li	s1, 0	! line 40-41
	bne	s0, s1, beq_else.338	! line 40-41
	fsub	f0, f1, f0	! line 40
	jal	x0, 	sin_reduce_to_pi_quarter.106	! line 40
beq_else.338:
	jal	x0, 	sin_reduce_to_pi_quarter.106	! line 41
sin_reduce_to_pi.110:
	lw	s0, 12(t6)	! line 0
	flw	f1, 8(t6)	! line 0
	fless	s1, f0, f1	! line 44-45
	li	s2, 0	! line 44-45
	bne	s1, s2, beq_else.339	! line 44-45
	fsub	f0, f0, f1	! line 44
	mv	t6, s0	! line 44
	lw	t5, 0(t6)	! line 44
	jalr	x0, t5, 0	! line 44
beq_else.339:
	mv	t6, s0	! line 45
	lw	t5, 0(t6)	! line 45
	jalr	x0, t5, 0	! line 45
sin.112:
	lw	s0, 4(t6)	! line 0
	sw	s0, 0(sp)	! line 48
	mv	tmp, ra	! line 48
	subi	sp, sp, 8	! line 48
	sw	tmp, 4(sp)	! line 48
	jal	ra, normalize.104	! line 48
	lw	tmp, 4(sp)	! line 48
	addi	sp, sp, 8	! line 48
	mv	ra, tmp	! line 48
	lw	t6, 0(sp)	! line 49
	lw	t5, 0(t6)	! line 49
	jalr	x0, t5, 0	! line 49
cos_reduce_to_pi_quarter.114:
	la	tmp, l.281
	flw	f1, 0(tmp)	! line 52
	la	tmp, l.282
	flw	f1, 0(tmp)	! line 52
	fless	s0, f0, f1	! line 52-53
	li	s1, 0	! line 52-53
	bne	s0, s1, beq_else.340	! line 52-53
	la	tmp, l.277
	flw	f1, 0(tmp)	! line 52
	la	tmp, l.285
	flw	f1, 0(tmp)	! line 52
	fsub	f0, f1, f0	! line 52
	jal	x0, 	sin_taylor.98	! line 52
beq_else.340:
	jal	x0, 	cos_taylor.100	! line 53
cos_reduce_to_pi_half.116:
	flw	f1, 8(t6)	! line 0
	la	tmp, l.277
	flw	f2, 0(tmp)	! line 56
	la	tmp, l.285
	flw	f2, 0(tmp)	! line 56
	fless	s0, f0, f2	! line 56-57
	li	s1, 0	! line 56-57
	bne	s0, s1, beq_else.341	! line 56-57
	fsub	f0, f1, f0	! line 56
	jal	x0, 	cos_reduce_to_pi_quarter.114	! line 56
beq_else.341:
	jal	x0, 	cos_reduce_to_pi_quarter.114	! line 57
cos_reduce_to_pi.118:
	flw	f1, 8(t6)	! line 0
	lw	t6, 4(t6)	! line 0
	fless	s0, f0, f1	! line 60-61
	li	s1, 0	! line 60-61
	bne	s0, s1, beq_else.342	! line 60-61
	fsub	f0, f0, f1	! line 60
	mv	tmp, ra	! line 60
	subi	sp, sp, 8	! line 60
	sw	tmp, 4(sp)	! line 60
	lw	tmp, 0(t6)	! line 60
	jalr	ra, tmp, 0	! line 60
	lw	tmp, 4(sp)	! line 60
	addi	sp, sp, 8	! line 60
	mv	ra, tmp	! line 60
	fneg	f0, f0	! line 60
	ret
beq_else.342:
	lw	t5, 0(t6)	! line 61
	jalr	x0, t5, 0	! line 61
cos.120:
	lw	s0, 4(t6)	! line 0
	sw	s0, 0(sp)	! line 64
	mv	tmp, ra	! line 64
	subi	sp, sp, 8	! line 64
	sw	tmp, 4(sp)	! line 64
	jal	ra, normalize.104	! line 64
	lw	tmp, 4(sp)	! line 64
	addi	sp, sp, 8	! line 64
	mv	ra, tmp	! line 64
	lw	t6, 0(sp)	! line 65
	lw	t5, 0(t6)	! line 65
	jalr	x0, t5, 0	! line 65
atan_reduce.122:
	la	tmp, l.296
	flw	f1, 0(tmp)	! line 68
	fless	s0, f0, f1	! line 68-70
	li	s1, 0	! line 68-70
	bne	s0, s1, beq_else.343	! line 68-70
	la	tmp, l.277
	flw	f1, 0(tmp)	! line 68
	la	tmp, l.285
	flw	f1, 0(tmp)	! line 68
	la	tmp, l.270
	flw	f2, 0(tmp)	! line 68
	fdiv	f0, f2, f0	! line 68
	fsw	f1, 0(sp)	! line 68
	mv	tmp, ra	! line 68
	subi	sp, sp, 16	! line 68
	sw	tmp, 12(sp)	! line 68
	jal	ra, atan_taylor.102	! line 68
	lw	tmp, 12(sp)	! line 68
	addi	sp, sp, 16	! line 68
	mv	ra, tmp	! line 68
	flw	f1, 0(sp)	! line 68
	fsub	f0, f1, f0	! line 68
	ret
beq_else.343:
	la	tmp, l.299
	flw	f1, 0(tmp)	! line 69
	fless	s0, f0, f1	! line 69-70
	li	s1, 0	! line 69-70
	bne	s0, s1, beq_else.344	! line 69-70
	la	tmp, l.281
	flw	f1, 0(tmp)	! line 69
	la	tmp, l.282
	flw	f1, 0(tmp)	! line 69
	la	tmp, l.270
	flw	f2, 0(tmp)	! line 69
	fsub	f3, f0, f2	! line 69
	fadd	f0, f2, f0	! line 69
	fdiv	f0, f3, f0	! line 69
	fsw	f1, 8(sp)	! line 69
	mv	tmp, ra	! line 69
	subi	sp, sp, 24	! line 69
	sw	tmp, 20(sp)	! line 69
	jal	ra, atan_taylor.102	! line 69
	lw	tmp, 20(sp)	! line 69
	addi	sp, sp, 24	! line 69
	mv	ra, tmp	! line 69
	flw	f1, 8(sp)	! line 69
	fadd	f0, f1, f0	! line 69
	ret
beq_else.344:
	jal	x0, 	atan_taylor.102	! line 70
atan.124:
	la	tmp, l.274
	flw	f1, 0(tmp)	! line 73
	fless	s0, f1, f0	! line 73-74
	li	s1, 0	! line 73-74
	bne	s0, s1, beq_else.345	! line 73-74
	fneg	f0, f0	! line 73
	mv	tmp, ra	! line 73
	subi	sp, sp, 8	! line 73
	sw	tmp, 4(sp)	! line 73
	jal	ra, atan_reduce.122	! line 73
	lw	tmp, 4(sp)	! line 73
	addi	sp, sp, 8	! line 73
	mv	ra, tmp	! line 73
	fneg	f0, f0	! line 73
	ret
beq_else.345:
	jal	x0, 	atan_reduce.122	! line 74
sqrt_iter.168:
	flw	f1, 16(t6)	! line 0
	flw	f2, 8(t6)	! line 0
	fsqr	f3, f0	! line 80
	fsub	f1, f3, f1	! line 80
	la	tmp, l.277
	flw	f3, 0(tmp)	! line 80
	fmul	f3, f3, f0	! line 80
	fdiv	f1, f1, f3	! line 80
	fsub	f1, f0, f1	! line 80
	fsub	f0, f1, f0	! line 81
	fabs	f0, f0	! line 81
	fless	s0, f2, f0	! line 82-83
	li	s1, 0	! line 82-83
	bne	s0, s1, beq_else.346	! line 82-83
	fmv	f0, f1	! line 82
	ret
beq_else.346:
	fmv	f0, f1	! line 83
	lw	t5, 0(t6)	! line 83
	jalr	x0, t5, 0	! line 83
sqrt.126:
	la	tmp, l.306
	flw	f1, 0(tmp)	! line 78
	mv	t6, hp	! line 79-85
	addi	hp, hp, 24	! line 79-85
	la	s0, sqrt_iter.168
	sw	s0, 0(t6)	! line 79-85
	fsw	f0, 16(t6)	! line 79-85
	fsw	f1, 8(t6)	! line 79-85
	la	tmp, l.277
	flw	f1, 0(tmp)	! line 85
	fdiv	f0, f0, f1	! line 85
	lw	t5, 0(t6)	! line 85
	jalr	x0, t5, 0	! line 85
convert_num_to_char.132:
	addi	s0, s0, 48	! line 90
	ret
get_hundreds_and_rest.134:
	li	s2, 100	! line 92
	blt	s0, s2, bge_else.347	! line 92-93
	subi	s0, s0, 100	! line 92
	addi	s1, s1, 1	! line 92
	jal	x0, 	get_hundreds_and_rest.134	! line 92
bge_else.347:
	mv	s2, hp	! line 93
	addi	hp, hp, 8	! line 93
	sw	s0, 4(s2)	! line 93
	sw	s1, 0(s2)	! line 93
	mv	s0, s2	! line 93
	ret
get_tens_and_rest.140:
	li	s2, 10	! line 97
	blt	s0, s2, bge_else.348	! line 97-98
	subi	s0, s0, 10	! line 97
	addi	s1, s1, 1	! line 97
	jal	x0, 	get_tens_and_rest.140	! line 97
bge_else.348:
	mv	s2, hp	! line 98
	addi	hp, hp, 8	! line 98
	sw	s0, 4(s2)	! line 98
	sw	s1, 0(s2)	! line 98
	mv	s0, s2	! line 98
	ret
print_int.128:
	li	s1, 0	! line 95
	mv	tmp, ra	! line 95
	subi	sp, sp, 8	! line 95
	sw	tmp, 4(sp)	! line 95
	jal	ra, get_hundreds_and_rest.134	! line 95
	lw	tmp, 4(sp)	! line 95
	addi	sp, sp, 8	! line 95
	mv	ra, tmp	! line 95
	lw	s1, 4(s0)	! line 95-107
	lw	s0, 0(s0)	! line 95-107
	li	s2, 0	! line 100
	sw	s0, 0(sp)	! line 100
	mv	tmp, ra	! line 100
	mv	s0, s1	! line 100
	mv	s1, s2	! line 100
	subi	sp, sp, 8	! line 100
	sw	tmp, 4(sp)	! line 100
	jal	ra, get_tens_and_rest.140	! line 100
	lw	tmp, 4(sp)	! line 100
	addi	sp, sp, 8	! line 100
	mv	ra, tmp	! line 100
	lw	s1, 4(s0)	! line 100-107
	lw	s0, 0(s0)	! line 100-107
	li	s2, 0	! line 101
	lw	t0, 0(sp)	! line 101-106
	sw	s1, 4(sp)	! line 101-106
	blt	s2, t0, bge_else.349	! line 101-106
	blt	s2, s0, bge_else.351	! line 104-106
	jal	x0, bge_cont.352	! line 104-106
bge_else.351:
	mv	tmp, ra	! line 105
	subi	sp, sp, 16	! line 105
	sw	tmp, 12(sp)	! line 105
	jal	ra, convert_num_to_char.132	! line 105
	lw	tmp, 12(sp)	! line 105
	addi	sp, sp, 16	! line 105
	mv	ra, tmp	! line 105
	print_char s0	! line 105
bge_cont.352:
	jal	x0, bge_cont.350	! line 101-106
bge_else.349:
	sw	s0, 8(sp)	! line 102
	mv	tmp, ra	! line 102
	mv	s0, t0	! line 102
	subi	sp, sp, 16	! line 102
	sw	tmp, 12(sp)	! line 102
	jal	ra, convert_num_to_char.132	! line 102
	lw	tmp, 12(sp)	! line 102
	addi	sp, sp, 16	! line 102
	mv	ra, tmp	! line 102
	print_char s0	! line 102
	lw	s0, 8(sp)	! line 103
	mv	tmp, ra	! line 103
	subi	sp, sp, 16	! line 103
	sw	tmp, 12(sp)	! line 103
	jal	ra, convert_num_to_char.132	! line 103
	lw	tmp, 12(sp)	! line 103
	addi	sp, sp, 16	! line 103
	mv	ra, tmp	! line 103
	print_char s0	! line 103
bge_cont.350:
	lw	s0, 4(sp)	! line 107
	mv	tmp, ra	! line 107
	subi	sp, sp, 16	! line 107
	sw	tmp, 12(sp)	! line 107
	jal	ra, convert_num_to_char.132	! line 107
	lw	tmp, 12(sp)	! line 107
	addi	sp, sp, 16	! line 107
	mv	ra, tmp	! line 107
	print_char s0	! line 107
	ret
_min_caml_start: # main entry point
	subi sp, sp, 32
	sw ra, 28(sp)
#	main program starts
	la	tmp, l.317
	flw	f0, 0(tmp)	! line 2
	la	tmp, l.318
	flw	f0, 0(tmp)	! line 1
	la	tmp, l.274
	flw	f0, 0(tmp)	! line 2
#	main program ends
	lw ra, 28(sp)
	addi sp, sp, 32
	ret
