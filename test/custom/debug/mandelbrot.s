	.text
	jal	x0, _min_caml_start
	.data
	.align 2
l.446:	 # 0.000000
	.word	0
	.align 2
l.441:	 # 4.000000
	.word	1082130432
	.align 2
l.440:	 # 2.000000
	.word	1073741824
	.text
	.global _min_caml_start
	.align 2
convert_num_to_char.301:
	addi	s0, s0, 48	! line 78
	ret
get_hundreds_and_rest.303:
	li	s2, 100	! line 80
	blt	s0, s2, bge_else.498	! line 80-81
	subi	s0, s0, 100	! line 80
	addi	s1, s1, 1	! line 80
	jal	x0, 	get_hundreds_and_rest.303	! line 80
bge_else.498:
	mv	s2, hp	! line 81
	addi	hp, hp, 8	! line 81
	sw	s0, 4(s2)	! line 81
	sw	s1, 0(s2)	! line 81
	mv	s0, s2	! line 81
	ret
get_tens_and_rest.309:
	li	s2, 10	! line 85
	blt	s0, s2, bge_else.499	! line 85-86
	subi	s0, s0, 10	! line 85
	addi	s1, s1, 1	! line 85
	jal	x0, 	get_tens_and_rest.309	! line 85
bge_else.499:
	mv	s2, hp	! line 86
	addi	hp, hp, 8	! line 86
	sw	s0, 4(s2)	! line 86
	sw	s1, 0(s2)	! line 86
	mv	s0, s2	! line 86
	ret
print_int.204:
	li	s1, 0	! line 83
	mv	tmp, ra	! line 83
	subi	sp, sp, 8	! line 83
	sw	tmp, 0(sp)	! line 83
	jal	ra, get_hundreds_and_rest.303	! line 83
	lw	tmp, 0(sp)	! line 83
	addi	sp, sp, 8	! line 83
	mv	ra, tmp	! line 83
	lw	s1, 4(s0)	! line 83-95
	lw	s0, 0(s0)	! line 83-95
	li	s2, 0	! line 88
	sw	s0, -4(sp)	! line 88
	mv	tmp, ra	! line 88
	mv	s0, s1	! line 88
	mv	s1, s2	! line 88
	subi	sp, sp, 8	! line 88
	sw	tmp, 0(sp)	! line 88
	jal	ra, get_tens_and_rest.309	! line 88
	lw	tmp, 0(sp)	! line 88
	addi	sp, sp, 8	! line 88
	mv	ra, tmp	! line 88
	lw	s1, 4(s0)	! line 88-95
	lw	s0, 0(s0)	! line 88-95
	li	s2, 0	! line 89
	lw	t0, -4(sp)	! line 89-94
	sw	s1, -8(sp)	! line 89-94
	blt	s2, t0, bge_else.500	! line 89-94
	blt	s2, s0, bge_else.502	! line 92-94
	jal	x0, bge_cont.503	! line 92-94
bge_else.502:
	mv	tmp, ra	! line 93
	subi	sp, sp, 16	! line 93
	sw	tmp, 0(sp)	! line 93
	jal	ra, convert_num_to_char.301	! line 93
	lw	tmp, 0(sp)	! line 93
	addi	sp, sp, 16	! line 93
	mv	ra, tmp	! line 93
	print_char s0	! line 93
bge_cont.503:
	jal	x0, bge_cont.501	! line 89-94
bge_else.500:
	sw	s0, -12(sp)	! line 90
	mv	tmp, ra	! line 90
	mv	s0, t0	! line 90
	subi	sp, sp, 16	! line 90
	sw	tmp, 0(sp)	! line 90
	jal	ra, convert_num_to_char.301	! line 90
	lw	tmp, 0(sp)	! line 90
	addi	sp, sp, 16	! line 90
	mv	ra, tmp	! line 90
	print_char s0	! line 90
	lw	s0, -12(sp)	! line 91
	mv	tmp, ra	! line 91
	subi	sp, sp, 16	! line 91
	sw	tmp, 0(sp)	! line 91
	jal	ra, convert_num_to_char.301	! line 91
	lw	tmp, 0(sp)	! line 91
	addi	sp, sp, 16	! line 91
	mv	ra, tmp	! line 91
	print_char s0	! line 91
bge_cont.501:
	lw	s0, -8(sp)	! line 95
	mv	tmp, ra	! line 95
	subi	sp, sp, 16	! line 95
	sw	tmp, 0(sp)	! line 95
	jal	ra, convert_num_to_char.301	! line 95
	lw	tmp, 0(sp)	! line 95
	addi	sp, sp, 16	! line 95
	mv	ra, tmp	! line 95
	print_char s0	! line 95
	ret
write_ppm_header.210:
	lw	s1, 4(t6)	! line 0
	li	s2, 80	! line 8
	print_char s2	! line 8
	addi	s0, s0, 48	! line 9
	print_char s0	! line 9
	li	s0, 10	! line 10
	print_char s0	! line 10
	sw	s1, -4(sp)	! line 11
	mv	tmp, ra	! line 11
	mv	s0, s1	! line 11
	subi	sp, sp, 8	! line 11
	sw	tmp, 0(sp)	! line 11
	jal	ra, print_int.204	! line 11
	lw	tmp, 0(sp)	! line 11
	addi	sp, sp, 8	! line 11
	mv	ra, tmp	! line 11
	li	s0, 32	! line 12
	print_char s0	! line 12
	lw	s0, -4(sp)	! line 13
	mv	tmp, ra	! line 13
	subi	sp, sp, 8	! line 13
	sw	tmp, 0(sp)	! line 13
	jal	ra, print_int.204	! line 13
	lw	tmp, 0(sp)	! line 13
	addi	sp, sp, 8	! line 13
	mv	ra, tmp	! line 13
	li	s0, 32	! line 14
	print_char s0	! line 14
	li	s0, 255	! line 15
	mv	tmp, ra	! line 15
	subi	sp, sp, 8	! line 15
	sw	tmp, 0(sp)	! line 15
	jal	ra, print_int.204	! line 15
	lw	tmp, 0(sp)	! line 15
	addi	sp, sp, 8	! line 15
	mv	ra, tmp	! line 15
	li	s0, 10	! line 16
	print_char s0	! line 16
	ret
draw.212:
	lw	s2, 4(t6)	! line 0
	li	t0, 0	! line 21
	bne	s1, t0, beq_else.504	! line 21
	li	s1, 0	! line 21
	jal	x0, beq_cont.505	! line 21
beq_else.504:
	li	s1, 255	! line 21
beq_cont.505:
	bne	s0, s2, beq_else.506	! line 22-33
	sw	s1, -4(sp)	! line 23
	mv	tmp, ra	! line 23
	mv	s0, s1	! line 23
	subi	sp, sp, 8	! line 23
	sw	tmp, 0(sp)	! line 23
	jal	ra, print_int.204	! line 23
	lw	tmp, 0(sp)	! line 23
	addi	sp, sp, 8	! line 23
	mv	ra, tmp	! line 23
	li	s0, 32	! line 24
	print_char s0	! line 24
	lw	s0, -4(sp)	! line 25
	mv	tmp, ra	! line 25
	subi	sp, sp, 8	! line 25
	sw	tmp, 0(sp)	! line 25
	jal	ra, print_int.204	! line 25
	lw	tmp, 0(sp)	! line 25
	addi	sp, sp, 8	! line 25
	mv	ra, tmp	! line 25
	li	s0, 32	! line 26
	print_char s0	! line 26
	lw	s0, -4(sp)	! line 27
	mv	tmp, ra	! line 27
	subi	sp, sp, 8	! line 27
	sw	tmp, 0(sp)	! line 27
	jal	ra, print_int.204	! line 27
	lw	tmp, 0(sp)	! line 27
	addi	sp, sp, 8	! line 27
	mv	ra, tmp	! line 27
	li	s0, 10	! line 28
	print_char s0	! line 28
	ret
beq_else.506:
	print_char s1	! line 30
	print_char s1	! line 31
	print_char s1	! line 32
	ret
iter.215:
	lw	s1, 4(t6)	! line 0
	blt	s0, s1, bge_else.507	! line 37-41
	li	s0, 0	! line 37
	ret
bge_else.507:
	fmul	f4, f0, f0	! line 38
	fmul	f5, f1, f1	! line 38
	fsub	f4, f4, f5	! line 38
	fadd	f4, f4, f2	! line 38
	la	tmp, l.440
	flw	f5, 0(tmp)	! line 39
	fmul	f0, f5, f0	! line 39
	fmul	f0, f0, f1	! line 39
	fadd	f1, f0, f3	! line 39
	fmul	f0, f4, f4	! line 40
	fmul	f5, f1, f1	! line 40
	fadd	f0, f0, f5	! line 40
	la	tmp, l.441
	flw	f5, 0(tmp)	! line 40
	fless	s1, f0, f5	! line 40-41
	li	s2, 0	! line 40-41
	bne	s1, s2, beq_else.508	! line 40-41
	li	s0, 1	! line 40
	ret
beq_else.508:
	addi	s0, s0, 1	! line 41
	fmv	f0, f4	! line 41
	lw	t5, 0(t6)	! line 41
	jalr	x0, t5, 0	! line 41
loop_j.221:
	lw	s2, 20(t6)	! line 0
	lw	t0, 16(t6)	! line 0
	lw	t1, 12(t6)	! line 0
	lw	t2, 8(t6)	! line 0
	lw	t3, 4(t6)	! line 0
	blt	s1, t1, bge_else.509	! line 45-49
	ret
bge_else.509:
	itof	f1, s1	! line 47
	itof	f2, t0	! line 47
	fmul	f1, f1, f2	! line 47
	itof	f2, t1	! line 47
	finv	f2, f2	! line 47
	fmul	f1, f1, f2	! line 47
	itof	f2, t0	! line 47
	la	tmp, l.440
	flw	f3, 0(tmp)	! line 47
	finv	f3, f3	! line 47
	fmul	f2, f2, f3	! line 47
	fsub	f3, f1, f2	! line 47
	li	t0, 0	! line 48
	la	tmp, l.446
	flw	f1, 0(tmp)	! line 48
	fsw	f0, -4(sp)	! line 48
	sw	s0, -8(sp)	! line 48
	sw	t6, -12(sp)	! line 48
	sw	s1, -16(sp)	! line 48
	sw	s2, -20(sp)	! line 48
	sw	t3, -24(sp)	! line 48
	mv	tmp, ra	! line 48
	mv	s0, t0	! line 48
	mv	t6, t2	! line 48
	fmv	f2, f0	! line 48
	fmv	f0, f1	! line 48
	subi	sp, sp, 32	! line 48
	sw	tmp, 0(sp)	! line 48
	lw	tmp, 0(t6)	! line 48
	jalr	ra, tmp, 0	! line 48
	lw	tmp, 0(sp)	! line 48
	addi	sp, sp, 32	! line 48
	mv	s1, s0	! line 48
	mv	ra, tmp	! line 48
	lw	s0, -20(sp)	! line 48
	lw	t6, -24(sp)	! line 48
	mv	tmp, ra	! line 48
	subi	sp, sp, 32	! line 48
	sw	tmp, 0(sp)	! line 48
	lw	tmp, 0(t6)	! line 48
	jalr	ra, tmp, 0	! line 48
	lw	tmp, 0(sp)	! line 48
	addi	sp, sp, 32	! line 48
	mv	ra, tmp	! line 48
	lw	s0, -16(sp)	! line 49
	addi	s1, s0, 1	! line 49
	flw	f0, -4(sp)	! line 49
	lw	s0, -8(sp)	! line 49
	lw	t6, -12(sp)	! line 49
	lw	t5, 0(t6)	! line 49
	jalr	x0, t5, 0	! line 49
loop_i.225:
	lw	s1, 12(t6)	! line 0
	lw	s2, 8(t6)	! line 0
	lw	t0, 4(t6)	! line 0
	blt	s0, s2, bge_else.511	! line 53-57
	ret
bge_else.511:
	itof	f0, s0	! line 55
	itof	f1, s1	! line 55
	fmul	f0, f0, f1	! line 55
	itof	f1, s2	! line 55
	finv	f1, f1	! line 55
	fmul	f0, f0, f1	! line 55
	itof	f1, s1	! line 55
	la	tmp, l.440
	flw	f2, 0(tmp)	! line 55
	finv	f2, f2	! line 55
	fmul	f1, f1, f2	! line 55
	fsub	f0, f0, f1	! line 55
	li	s1, 0	! line 56
	sw	t6, -4(sp)	! line 56
	sw	s0, -8(sp)	! line 56
	mv	tmp, ra	! line 56
	mv	t6, t0	! line 56
	subi	sp, sp, 16	! line 56
	sw	tmp, 0(sp)	! line 56
	lw	tmp, 0(t6)	! line 56
	jalr	ra, tmp, 0	! line 56
	lw	tmp, 0(sp)	! line 56
	addi	sp, sp, 16	! line 56
	mv	ra, tmp	! line 56
	lw	s0, -8(sp)	! line 57
	addi	s0, s0, 1	! line 57
	lw	t6, -4(sp)	! line 57
	lw	t5, 0(t6)	! line 57
	jalr	x0, t5, 0	! line 57
_min_caml_start: # main entry point
	subi sp, sp, 32
	sw ra, 28(sp)
#	main program starts
	li	s0, 4	! line 1
	li	s1, 128	! line 2
	li	s2, 50	! line 3
	li	t0, 3	! line 4
	mv	t6, hp	! line 6-60
	addi	hp, hp, 8	! line 6-60
	la	t1, write_ppm_header.210
	sw	t1, 0(t6)	! line 6-60
	sw	s1, 4(t6)	! line 6-60
	mv	t1, hp	! line 20-60
	addi	hp, hp, 8	! line 20-60
	la	t2, draw.212
	sw	t2, 0(t1)	! line 20-60
	sw	t0, 4(t1)	! line 20-60
	mv	t2, hp	! line 36-60
	addi	hp, hp, 8	! line 36-60
	la	t3, iter.215
	sw	t3, 0(t2)	! line 36-60
	sw	s2, 4(t2)	! line 36-60
	mv	s2, hp	! line 44-60
	addi	hp, hp, 24	! line 44-60
	la	t3, loop_j.221
	sw	t3, 0(s2)	! line 44-60
	sw	t0, 20(s2)	! line 44-60
	sw	s0, 16(s2)	! line 44-60
	sw	s1, 12(s2)	! line 44-60
	sw	t2, 8(s2)	! line 44-60
	sw	t1, 4(s2)	! line 44-60
	mv	t1, hp	! line 52-60
	addi	hp, hp, 16	! line 52-60
	la	t2, loop_i.225
	sw	t2, 0(t1)	! line 52-60
	sw	s0, 12(t1)	! line 52-60
	sw	s1, 8(t1)	! line 52-60
	sw	s2, 4(t1)	! line 52-60
	sw	t1, -4(sp)	! line 60
	mv	tmp, ra	! line 60
	mv	s0, t0	! line 60
	subi	sp, sp, 8	! line 60
	sw	tmp, 0(sp)	! line 60
	lw	tmp, 0(t6)	! line 60
	jalr	ra, tmp, 0	! line 60
	lw	tmp, 0(sp)	! line 60
	addi	sp, sp, 8	! line 60
	mv	ra, tmp	! line 60
	li	s0, 0	! line 60
	lw	t6, -4(sp)	! line 60
	mv	tmp, ra	! line 60
	subi	sp, sp, 8	! line 60
	sw	tmp, 0(sp)	! line 60
	lw	tmp, 0(t6)	! line 60
	jalr	ra, tmp, 0	! line 60
	lw	tmp, 0(sp)	! line 60
	addi	sp, sp, 8	! line 60
	mv	ra, tmp	! line 60
#	main program ends
	lw ra, 28(sp)
	addi sp, sp, 32
	ret
