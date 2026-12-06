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
l.477:	 # 0.000000
	.word	0
	.align 2
l.473:	 # 4.000000
	.word	1082130432
	.align 2
l.472:	 # 2.000000
	.word	1073741824
	.text
	.global _min_caml_start
	.align 2
convert_num_to_char.316:
	addi	t0, t0, 48	! line 100
	ret
ten.324:
	li	t2, 10	! line 106
	blt	t1, t2, bge_else.523	! line 106-108
	addi	t0, t0, 1	! line 106
	subi	t1, t1, 10	! line 106
	jal	%zero, 	ten.324	! line 106
bge_else.523:
	sw	t1, -4(sp)	! line 107
	mv	tmp, ra	! line 107
	subi	sp, sp, 8	! line 107
	sw	ra, 0(sp)	! line 107
	jal	ra, convert_num_to_char.316	! line 107
	lw	ra, 0(sp)	! line 107
	addi	sp, sp, 8	! line 107
	print_char t0	! line 107
	lw	t0, -4(sp)	! line 108
	mv	tmp, ra	! line 108
	subi	sp, sp, 8	! line 108
	sw	ra, 0(sp)	! line 108
	jal	ra, convert_num_to_char.316	! line 108
	lw	ra, 0(sp)	! line 108
	addi	sp, sp, 8	! line 108
	print_char t0	! line 108
	ret
hundred.318:
	li	t2, 100	! line 102
	blt	t1, t2, bge_else.524	! line 102-110
	addi	t0, t0, 1	! line 102
	subi	t1, t1, 100	! line 102
	jal	%zero, 	hundred.318	! line 102
bge_else.524:
	sw	t1, -4(sp)	! line 104
	mv	tmp, ra	! line 104
	subi	sp, sp, 8	! line 104
	sw	ra, 0(sp)	! line 104
	jal	ra, convert_num_to_char.316	! line 104
	lw	ra, 0(sp)	! line 104
	addi	sp, sp, 8	! line 104
	print_char t0	! line 104
	lw	t1, -4(sp)	! line 110
	mv	t0, zero	! line 110
	jal	%zero, 	ten.324	! line 110
print_int.219:
	mv	t1, t0	! line 112
	mv	t0, zero	! line 112
	jal	%zero, 	hundred.318	! line 112
write_ppm_header.225:
	lw	t1, 4(t6)	! line 0
	li	t2, 80	! line 8
	print_char t2	! line 8
	addi	t0, t0, 48	! line 9
	print_char t0	! line 9
	li	t0, 10	! line 10
	print_char t0	! line 10
	sw	t1, -4(sp)	! line 11
	mv	tmp, ra	! line 11
	mv	t0, t1	! line 11
	subi	sp, sp, 8	! line 11
	sw	ra, 0(sp)	! line 11
	jal	ra, print_int.219	! line 11
	lw	ra, 0(sp)	! line 11
	addi	sp, sp, 8	! line 11
	li	t0, 32	! line 12
	print_char t0	! line 12
	lw	t0, -4(sp)	! line 13
	mv	tmp, ra	! line 13
	subi	sp, sp, 8	! line 13
	sw	ra, 0(sp)	! line 13
	jal	ra, print_int.219	! line 13
	lw	ra, 0(sp)	! line 13
	addi	sp, sp, 8	! line 13
	li	t0, 32	! line 14
	print_char t0	! line 14
	li	t0, 255	! line 15
	mv	tmp, ra	! line 15
	subi	sp, sp, 8	! line 15
	sw	ra, 0(sp)	! line 15
	jal	ra, print_int.219	! line 15
	lw	ra, 0(sp)	! line 15
	addi	sp, sp, 8	! line 15
	li	t0, 10	! line 16
	print_char t0	! line 16
	ret
draw.227:
	lw	t2, 4(t6)	! line 0
	bne	t1, zero, beq_else.525	! line 21
	li	t1, 0	! line 21
	jal	%zero, beq_cont.526	! line 21
beq_else.525:
	li	t1, 255	! line 21
beq_cont.526:
	bne	t0, t2, beq_else.527	! line 22-33
	sw	t1, -4(sp)	! line 23
	mv	tmp, ra	! line 23
	mv	t0, t1	! line 23
	subi	sp, sp, 8	! line 23
	sw	ra, 0(sp)	! line 23
	jal	ra, print_int.219	! line 23
	lw	ra, 0(sp)	! line 23
	addi	sp, sp, 8	! line 23
	li	t0, 32	! line 24
	print_char t0	! line 24
	lw	t0, -4(sp)	! line 25
	mv	tmp, ra	! line 25
	subi	sp, sp, 8	! line 25
	sw	ra, 0(sp)	! line 25
	jal	ra, print_int.219	! line 25
	lw	ra, 0(sp)	! line 25
	addi	sp, sp, 8	! line 25
	li	t0, 32	! line 26
	print_char t0	! line 26
	lw	t0, -4(sp)	! line 27
	mv	tmp, ra	! line 27
	subi	sp, sp, 8	! line 27
	sw	ra, 0(sp)	! line 27
	jal	ra, print_int.219	! line 27
	lw	ra, 0(sp)	! line 27
	addi	sp, sp, 8	! line 27
	li	t0, 10	! line 28
	print_char t0	! line 28
	ret
beq_else.527:
	print_char t1	! line 30
	print_char t1	! line 31
	print_char t1	! line 32
	ret
iter.230:
	lw	t1, 4(t6)	! line 0
	blt	t0, t1, bge_else.528	! line 37-41
	li	t0, 0	! line 37
	ret
bge_else.528:
	fmul	f4, f0, f0	! line 38
	fmul	f5, f1, f1	! line 38
	fsub	f4, f4, f5	! line 38
	fadd	f4, f4, f2	! line 38
	la	tmp, l.472
	flw	f5, 0(tmp)	! line 39
	fmul	f0, f5, f0	! line 39
	fmul	f0, f0, f1	! line 39
	fadd	f1, f0, f3	! line 39
	fmul	f0, f4, f4	! line 40
	fmul	f5, f1, f1	! line 40
	fadd	f0, f0, f5	! line 40
	la	tmp, l.473
	flw	f5, 0(tmp)	! line 40
	fless	t1, f0, f5	! line 40-41
	bne	t1, zero, beq_else.529	! line 40-41
	li	t0, 1	! line 40
	ret
beq_else.529:
	addi	t0, t0, 1	! line 41
	fmv	f0, f4	! line 41
	lw	tmp, 0(t6)	! line 41
	jalr	%zero, tmp, 0	! line 41
loop_j.236:
	lw	t2, 20(t6)	! line 0
	lw	t3, 16(t6)	! line 0
	lw	t4, 12(t6)	! line 0
	lw	t5, 8(t6)	! line 0
	lw	s0, 4(t6)	! line 0
	blt	t1, t4, bge_else.530	! line 45-49
	ret
bge_else.530:
	itof	f1, t1	! line 47
	itof	f2, t3	! line 47
	fmul	f1, f1, f2	! line 47
	itof	f2, t4	! line 47
	finv	f2, f2	! line 47
	fmul	f1, f1, f2	! line 47
	itof	f2, t3	! line 47
	la	tmp, l.472
	flw	f3, 0(tmp)	! line 47
	finv	f3, f3	! line 47
	fmul	f2, f2, f3	! line 47
	fsub	f3, f1, f2	! line 47
	la	tmp, l.477
	flw	f1, 0(tmp)	! line 48
	fsw	f0, -4(sp)	! line 48
	sw	t0, -8(sp)	! line 48
	sw	t6, -12(sp)	! line 48
	sw	t1, -16(sp)	! line 48
	sw	t2, -20(sp)	! line 48
	sw	s0, -24(sp)	! line 48
	mv	t0, zero	! line 48
	mv	t6, t5	! line 48
	fmv	f2, f0	! line 48
	fmv	f0, f1	! line 48
	subi	sp, sp, 32	! line 48
	sw	ra, 0(sp)	! line 48
	lw	tmp, 0(t6)	! line 48
	jalr	ra, tmp, 0	! line 48
	lw	ra, 0(sp)	! line 48
	addi	sp, sp, 32	! line 48
	mv	t1, t0	! line 48
	lw	t0, -20(sp)	! line 48
	lw	t6, -24(sp)	! line 48
	subi	sp, sp, 32	! line 48
	sw	ra, 0(sp)	! line 48
	lw	tmp, 0(t6)	! line 48
	jalr	ra, tmp, 0	! line 48
	lw	ra, 0(sp)	! line 48
	addi	sp, sp, 32	! line 48
	lw	t0, -16(sp)	! line 49
	addi	t1, t0, 1	! line 49
	flw	f0, -4(sp)	! line 49
	lw	t0, -8(sp)	! line 49
	lw	t6, -12(sp)	! line 49
	lw	tmp, 0(t6)	! line 49
	jalr	%zero, tmp, 0	! line 49
loop_i.240:
	lw	t1, 12(t6)	! line 0
	lw	t2, 8(t6)	! line 0
	lw	t3, 4(t6)	! line 0
	blt	t0, t2, bge_else.532	! line 53-57
	ret
bge_else.532:
	itof	f0, t0	! line 55
	itof	f1, t1	! line 55
	fmul	f0, f0, f1	! line 55
	itof	f1, t2	! line 55
	finv	f1, f1	! line 55
	fmul	f0, f0, f1	! line 55
	itof	f1, t1	! line 55
	la	tmp, l.472
	flw	f2, 0(tmp)	! line 55
	finv	f2, f2	! line 55
	fmul	f1, f1, f2	! line 55
	fsub	f0, f0, f1	! line 55
	sw	t6, -4(sp)	! line 56
	sw	t0, -8(sp)	! line 56
	mv	t1, zero	! line 56
	mv	t6, t3	! line 56
	subi	sp, sp, 16	! line 56
	sw	ra, 0(sp)	! line 56
	lw	tmp, 0(t6)	! line 56
	jalr	ra, tmp, 0	! line 56
	lw	ra, 0(sp)	! line 56
	addi	sp, sp, 16	! line 56
	lw	t0, -8(sp)	! line 57
	addi	t0, t0, 1	! line 57
	lw	t6, -4(sp)	! line 57
	lw	tmp, 0(t6)	! line 57
	jalr	%zero, tmp, 0	! line 57
_min_caml_start: # main entry point
	subi sp, sp, 4
	sw ra, 0(sp)
#	main program starts
	li	t0, 4	! line 1
	li	t1, 128	! line 2
	li	t2, 50	! line 3
	li	t3, 3	! line 4
	mv	t6, hp	! line 6-60
	addi	hp, hp, 8	! line 6-60
	la	t4, write_ppm_header.225
	sw	t4, 0(t6)	! line 6-60
	sw	t1, 4(t6)	! line 6-60
	mv	t4, hp	! line 20-60
	addi	hp, hp, 8	! line 20-60
	la	t5, draw.227
	sw	t5, 0(t4)	! line 20-60
	sw	t3, 4(t4)	! line 20-60
	mv	t5, hp	! line 36-60
	addi	hp, hp, 8	! line 36-60
	la	s0, iter.230
	sw	s0, 0(t5)	! line 36-60
	sw	t2, 4(t5)	! line 36-60
	mv	t2, hp	! line 44-60
	addi	hp, hp, 24	! line 44-60
	la	s0, loop_j.236
	sw	s0, 0(t2)	! line 44-60
	sw	t3, 20(t2)	! line 44-60
	sw	t0, 16(t2)	! line 44-60
	sw	t1, 12(t2)	! line 44-60
	sw	t5, 8(t2)	! line 44-60
	sw	t4, 4(t2)	! line 44-60
	mv	t4, hp	! line 52-60
	addi	hp, hp, 16	! line 52-60
	la	t5, loop_i.240
	sw	t5, 0(t4)	! line 52-60
	sw	t0, 12(t4)	! line 52-60
	sw	t1, 8(t4)	! line 52-60
	sw	t2, 4(t4)	! line 52-60
	sw	t4, -4(sp)	! line 60
	mv	t0, t3	! line 60
	subi	sp, sp, 8	! line 60
	sw	ra, 0(sp)	! line 60
	lw	tmp, 0(t6)	! line 60
	jalr	ra, tmp, 0	! line 60
	lw	ra, 0(sp)	! line 60
	addi	sp, sp, 8	! line 60
	lw	t6, -4(sp)	! line 60
	mv	t0, zero	! line 60
	subi	sp, sp, 8	! line 60
	sw	ra, 0(sp)	! line 60
	lw	tmp, 0(t6)	! line 60
	jalr	ra, tmp, 0	! line 60
	lw	ra, 0(sp)	! line 60
	addi	sp, sp, 8	! line 60
#	main program ends
	lw ra, 0(sp)
	addi sp, sp, 4
	ret
