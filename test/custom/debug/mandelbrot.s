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
l.667:	 # 1000000000.000000
	.word	1315859240
	.align 2
l.665:	 # 255.000000
	.word	1132396544
	.align 2
l.650:	 # 0.000000
	.word	0
	.align 2
l.645:	 # 4.000000
	.word	1082130432
	.align 2
l.644:	 # 2.000000
	.word	1073741824
	.text
	.global _min_caml_start
	.align 2
convert_num_to_char.512:
	addi	t0, t0, 48	! line 78
	ret
rest.514:
	li	t3, 10	! line 80
	blt	t1, t3, bge_else.732	! line 80-84
	addi	t0, t0, 1	! line 80
	subi	t1, t1, 10	! line 80
	jal	x0, 	rest.514	! line 80
bge_else.732:
	li	t3, 0	! line 82-83
	sw	t1, -4(sp)	! line 82-83
	bne	t2, t3, beq_else.733	! line 82-83
	blt	t3, t0, bge_else.735	! line 83
	jal	x0, bge_cont.736	! line 83
bge_else.735:
	mv	tmp, ra	! line 83
	subi	sp, sp, 8	! line 83
	sw	tmp, 0(sp)	! line 83
	jal	ra, convert_num_to_char.512	! line 83
	lw	tmp, 0(sp)	! line 83
	addi	sp, sp, 8	! line 83
	mv	ra, tmp	! line 83
	print_char t0	! line 83
bge_cont.736:
	jal	x0, beq_cont.734	! line 82-83
beq_else.733:
	mv	tmp, ra	! line 82
	subi	sp, sp, 8	! line 82
	sw	tmp, 0(sp)	! line 82
	jal	ra, convert_num_to_char.512	! line 82
	lw	tmp, 0(sp)	! line 82
	addi	sp, sp, 8	! line 82
	mv	ra, tmp	! line 82
	print_char t0	! line 82
beq_cont.734:
	lw	t0, -4(sp)	! line 84
	mv	tmp, ra	! line 84
	subi	sp, sp, 8	! line 84
	sw	tmp, 0(sp)	! line 84
	jal	ra, convert_num_to_char.512	! line 84
	lw	tmp, 0(sp)	! line 84
	addi	sp, sp, 8	! line 84
	mv	ra, tmp	! line 84
	print_char t0	! line 84
	ret
hundred.518:
	li	t3, 100	! line 87
	blt	t1, t3, bge_else.737	! line 87-90
	li	t2, 1	! line 87
	addi	t0, t0, 1	! line 87
	subi	t1, t1, 100	! line 87
	jal	x0, 	hundred.518	! line 87
bge_else.737:
	li	t3, 0	! line 89
	sw	t2, -4(sp)	! line 89
	sw	t1, -8(sp)	! line 89
	blt	t3, t0, bge_else.738	! line 89
	jal	x0, bge_cont.739	! line 89
bge_else.738:
	mv	tmp, ra	! line 89
	subi	sp, sp, 16	! line 89
	sw	tmp, 0(sp)	! line 89
	jal	ra, convert_num_to_char.512	! line 89
	lw	tmp, 0(sp)	! line 89
	addi	sp, sp, 16	! line 89
	mv	ra, tmp	! line 89
	print_char t0	! line 89
bge_cont.739:
	li	t0, 0	! line 90
	lw	t1, -8(sp)	! line 90
	lw	t2, -4(sp)	! line 90
	jal	x0, 	rest.514	! line 90
print_int.290:
	li	t2, 0	! line 91
	mv	t1, t0	! line 91
	mv	t0, t2	! line 91
	jal	x0, 	hundred.518	! line 91
write_ppm_header.326:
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
	sw	tmp, 0(sp)	! line 11
	jal	ra, print_int.290	! line 11
	lw	tmp, 0(sp)	! line 11
	addi	sp, sp, 8	! line 11
	mv	ra, tmp	! line 11
	li	t0, 32	! line 12
	print_char t0	! line 12
	lw	t0, -4(sp)	! line 13
	mv	tmp, ra	! line 13
	subi	sp, sp, 8	! line 13
	sw	tmp, 0(sp)	! line 13
	jal	ra, print_int.290	! line 13
	lw	tmp, 0(sp)	! line 13
	addi	sp, sp, 8	! line 13
	mv	ra, tmp	! line 13
	li	t0, 32	! line 14
	print_char t0	! line 14
	li	t0, 255	! line 15
	mv	tmp, ra	! line 15
	subi	sp, sp, 8	! line 15
	sw	tmp, 0(sp)	! line 15
	jal	ra, print_int.290	! line 15
	lw	tmp, 0(sp)	! line 15
	addi	sp, sp, 8	! line 15
	mv	ra, tmp	! line 15
	li	t0, 10	! line 16
	print_char t0	! line 16
	ret
draw.328:
	lw	t2, 4(t6)	! line 0
	li	t3, 0	! line 21
	bne	t1, t3, beq_else.740	! line 21
	li	t1, 0	! line 21
	jal	x0, beq_cont.741	! line 21
beq_else.740:
	li	t1, 255	! line 21
beq_cont.741:
	bne	t0, t2, beq_else.742	! line 22-33
	sw	t1, -4(sp)	! line 23
	mv	tmp, ra	! line 23
	mv	t0, t1	! line 23
	subi	sp, sp, 8	! line 23
	sw	tmp, 0(sp)	! line 23
	jal	ra, print_int.290	! line 23
	lw	tmp, 0(sp)	! line 23
	addi	sp, sp, 8	! line 23
	mv	ra, tmp	! line 23
	li	t0, 32	! line 24
	print_char t0	! line 24
	lw	t0, -4(sp)	! line 25
	mv	tmp, ra	! line 25
	subi	sp, sp, 8	! line 25
	sw	tmp, 0(sp)	! line 25
	jal	ra, print_int.290	! line 25
	lw	tmp, 0(sp)	! line 25
	addi	sp, sp, 8	! line 25
	mv	ra, tmp	! line 25
	li	t0, 32	! line 26
	print_char t0	! line 26
	lw	t0, -4(sp)	! line 27
	mv	tmp, ra	! line 27
	subi	sp, sp, 8	! line 27
	sw	tmp, 0(sp)	! line 27
	jal	ra, print_int.290	! line 27
	lw	tmp, 0(sp)	! line 27
	addi	sp, sp, 8	! line 27
	mv	ra, tmp	! line 27
	li	t0, 10	! line 28
	print_char t0	! line 28
	ret
beq_else.742:
	print_char t1	! line 30
	print_char t1	! line 31
	print_char t1	! line 32
	ret
iter.331:
	lw	t1, 4(t6)	! line 0
	blt	t0, t1, bge_else.743	! line 37-41
	li	t0, 0	! line 37
	ret
bge_else.743:
	fmul	f4, f0, f0	! line 38
	fmul	f5, f1, f1	! line 38
	fsub	f4, f4, f5	! line 38
	fadd	f4, f4, f2	! line 38
	la	tmp, l.644
	flw	f5, 0(tmp)	! line 39
	fmul	f0, f5, f0	! line 39
	fmul	f0, f0, f1	! line 39
	fadd	f1, f0, f3	! line 39
	fmul	f0, f4, f4	! line 40
	fmul	f5, f1, f1	! line 40
	fadd	f0, f0, f5	! line 40
	la	tmp, l.645
	flw	f5, 0(tmp)	! line 40
	fless	t1, f0, f5	! line 40-41
	li	t2, 0	! line 40-41
	bne	t1, t2, beq_else.744	! line 40-41
	li	t0, 1	! line 40
	ret
beq_else.744:
	addi	t0, t0, 1	! line 41
	fmv	f0, f4	! line 41
	lw	tmp, 0(t6)	! line 41
	jalr	x0, tmp, 0	! line 41
loop_j.337:
	lw	t2, 20(t6)	! line 0
	lw	t3, 16(t6)	! line 0
	lw	t4, 12(t6)	! line 0
	lw	t5, 8(t6)	! line 0
	lw	s0, 4(t6)	! line 0
	blt	t1, t4, bge_else.745	! line 45-49
	ret
bge_else.745:
	itof	f1, t1	! line 47
	itof	f2, t3	! line 47
	fmul	f1, f1, f2	! line 47
	itof	f2, t4	! line 47
	finv	f2, f2	! line 47
	fmul	f1, f1, f2	! line 47
	itof	f2, t3	! line 47
	la	tmp, l.644
	flw	f3, 0(tmp)	! line 47
	finv	f3, f3	! line 47
	fmul	f2, f2, f3	! line 47
	fsub	f3, f1, f2	! line 47
	li	t3, 0	! line 48
	la	tmp, l.650
	flw	f1, 0(tmp)	! line 48
	fsw	f0, -4(sp)	! line 48
	sw	t0, -8(sp)	! line 48
	sw	t6, -12(sp)	! line 48
	sw	t1, -16(sp)	! line 48
	sw	t2, -20(sp)	! line 48
	sw	s0, -24(sp)	! line 48
	mv	tmp, ra	! line 48
	mv	t0, t3	! line 48
	mv	t6, t5	! line 48
	fmv	f2, f0	! line 48
	fmv	f0, f1	! line 48
	subi	sp, sp, 32	! line 48
	sw	tmp, 0(sp)	! line 48
	lw	tmp, 0(t6)	! line 48
	jalr	ra, tmp, 0	! line 48
	lw	tmp, 0(sp)	! line 48
	addi	sp, sp, 32	! line 48
	mv	t1, t0	! line 48
	mv	ra, tmp	! line 48
	lw	t0, -20(sp)	! line 48
	lw	t6, -24(sp)	! line 48
	mv	tmp, ra	! line 48
	subi	sp, sp, 32	! line 48
	sw	tmp, 0(sp)	! line 48
	lw	tmp, 0(t6)	! line 48
	jalr	ra, tmp, 0	! line 48
	lw	tmp, 0(sp)	! line 48
	addi	sp, sp, 32	! line 48
	mv	ra, tmp	! line 48
	lw	t0, -16(sp)	! line 49
	addi	t1, t0, 1	! line 49
	flw	f0, -4(sp)	! line 49
	lw	t0, -8(sp)	! line 49
	lw	t6, -12(sp)	! line 49
	lw	tmp, 0(t6)	! line 49
	jalr	x0, tmp, 0	! line 49
loop_i.341:
	lw	t1, 12(t6)	! line 0
	lw	t2, 8(t6)	! line 0
	lw	t3, 4(t6)	! line 0
	blt	t0, t2, bge_else.747	! line 53-57
	ret
bge_else.747:
	itof	f0, t0	! line 55
	itof	f1, t1	! line 55
	fmul	f0, f0, f1	! line 55
	itof	f1, t2	! line 55
	finv	f1, f1	! line 55
	fmul	f0, f0, f1	! line 55
	itof	f1, t1	! line 55
	la	tmp, l.644
	flw	f2, 0(tmp)	! line 55
	finv	f2, f2	! line 55
	fmul	f1, f1, f2	! line 55
	fsub	f0, f0, f1	! line 55
	li	t1, 0	! line 56
	sw	t6, -4(sp)	! line 56
	sw	t0, -8(sp)	! line 56
	mv	tmp, ra	! line 56
	mv	t6, t3	! line 56
	subi	sp, sp, 16	! line 56
	sw	tmp, 0(sp)	! line 56
	lw	tmp, 0(t6)	! line 56
	jalr	ra, tmp, 0	! line 56
	lw	tmp, 0(sp)	! line 56
	addi	sp, sp, 16	! line 56
	mv	ra, tmp	! line 56
	lw	t0, -8(sp)	! line 57
	addi	t0, t0, 1	! line 57
	lw	t6, -4(sp)	! line 57
	lw	tmp, 0(t6)	! line 57
	jalr	x0, tmp, 0	! line 57
_min_caml_start: # main entry point
	subi sp, sp, 32
	sw ra, 28(sp)
#	main program starts
	li	t0, 1	! line 6
	li	t1, 0	! line 6
	mv	tmp, ra	! line 6
	subi	sp, sp, 8	! line 6
	sw	tmp, 0(sp)	! line 6
	jal	ra, min_caml_create_array	! line 6
	lw	tmp, 0(sp)	! line 6
	addi	sp, sp, 8	! line 6
	mv	ra, tmp	! line 6
	li	t0, 0	! line 11
	la	tmp, l.650
	flw	f0, 0(tmp)	! line 11
	mv	tmp, ra	! line 11
	subi	sp, sp, 8	! line 11
	sw	tmp, 0(sp)	! line 11
	jal	ra, min_caml_create_float_array	! line 11
	lw	tmp, 0(sp)	! line 11
	addi	sp, sp, 8	! line 11
	mv	ra, tmp	! line 11
	li	t1, 60	! line 12
	li	t2, 0	! line 12
	mv	t3, hp	! line 12
	addi	hp, hp, 48	! line 12
	sw	t0, 40(t3)	! line 12
	sw	t0, 36(t3)	! line 12
	sw	t0, 32(t3)	! line 12
	sw	t0, 28(t3)	! line 12
	sw	t2, 24(t3)	! line 12
	sw	t0, 20(t3)	! line 12
	sw	t0, 16(t3)	! line 12
	sw	t2, 12(t3)	! line 12
	sw	t2, 8(t3)	! line 12
	sw	t2, 4(t3)	! line 12
	sw	t2, 0(t3)	! line 12
	mv	t0, t3	! line 12
	mv	tmp, ra	! line 11-12
	mv	t5, t1	! line 11-12
	mv	t1, t0	! line 11-12
	mv	t0, t5	! line 11-12
	subi	sp, sp, 8	! line 11-12
	sw	tmp, 0(sp)	! line 11-12
	jal	ra, min_caml_create_array	! line 11-12
	lw	tmp, 0(sp)	! line 11-12
	addi	sp, sp, 8	! line 11-12
	mv	ra, tmp	! line 11-12
	li	t0, 3	! line 16
	la	tmp, l.650
	flw	f0, 0(tmp)	! line 16
	mv	tmp, ra	! line 16
	subi	sp, sp, 8	! line 16
	sw	tmp, 0(sp)	! line 16
	jal	ra, min_caml_create_float_array	! line 16
	lw	tmp, 0(sp)	! line 16
	addi	sp, sp, 8	! line 16
	mv	ra, tmp	! line 16
	li	t0, 3	! line 19
	la	tmp, l.650
	flw	f0, 0(tmp)	! line 19
	mv	tmp, ra	! line 19
	subi	sp, sp, 8	! line 19
	sw	tmp, 0(sp)	! line 19
	jal	ra, min_caml_create_float_array	! line 19
	lw	tmp, 0(sp)	! line 19
	addi	sp, sp, 8	! line 19
	mv	ra, tmp	! line 19
	li	t0, 3	! line 22
	la	tmp, l.650
	flw	f0, 0(tmp)	! line 22
	mv	tmp, ra	! line 22
	subi	sp, sp, 8	! line 22
	sw	tmp, 0(sp)	! line 22
	jal	ra, min_caml_create_float_array	! line 22
	lw	tmp, 0(sp)	! line 22
	addi	sp, sp, 8	! line 22
	mv	ra, tmp	! line 22
	li	t0, 1	! line 25
	la	tmp, l.665
	flw	f0, 0(tmp)	! line 25
	mv	tmp, ra	! line 25
	subi	sp, sp, 8	! line 25
	sw	tmp, 0(sp)	! line 25
	jal	ra, min_caml_create_float_array	! line 25
	lw	tmp, 0(sp)	! line 25
	addi	sp, sp, 8	! line 25
	mv	ra, tmp	! line 25
	li	t0, 50	! line 28
	li	t1, 1	! line 28
	li	t2, -1	! line 28
	sw	t0, -4(sp)	! line 28
	mv	tmp, ra	! line 28
	mv	t0, t1	! line 28
	mv	t1, t2	! line 28
	subi	sp, sp, 8	! line 28
	sw	tmp, 0(sp)	! line 28
	jal	ra, min_caml_create_array	! line 28
	lw	tmp, 0(sp)	! line 28
	addi	sp, sp, 8	! line 28
	mv	t1, t0	! line 28
	mv	ra, tmp	! line 28
	lw	t0, -4(sp)	! line 28
	mv	tmp, ra	! line 28
	subi	sp, sp, 8	! line 28
	sw	tmp, 0(sp)	! line 28
	jal	ra, min_caml_create_array	! line 28
	lw	tmp, 0(sp)	! line 28
	addi	sp, sp, 8	! line 28
	mv	ra, tmp	! line 28
	li	t1, 1	! line 31
	lw	t0, 0(t0)	! line 31
	sw	t1, -8(sp)	! line 31
	mv	tmp, ra	! line 31
	mv	t5, t1	! line 31
	mv	t1, t0	! line 31
	mv	t0, t5	! line 31
	subi	sp, sp, 16	! line 31
	sw	tmp, 0(sp)	! line 31
	jal	ra, min_caml_create_array	! line 31
	lw	tmp, 0(sp)	! line 31
	addi	sp, sp, 16	! line 31
	mv	t1, t0	! line 31
	mv	ra, tmp	! line 31
	lw	t0, -8(sp)	! line 31
	mv	tmp, ra	! line 31
	subi	sp, sp, 16	! line 31
	sw	tmp, 0(sp)	! line 31
	jal	ra, min_caml_create_array	! line 31
	lw	tmp, 0(sp)	! line 31
	addi	sp, sp, 16	! line 31
	mv	ra, tmp	! line 31
	li	t0, 1	! line 36
	la	tmp, l.650
	flw	f0, 0(tmp)	! line 36
	mv	tmp, ra	! line 36
	subi	sp, sp, 16	! line 36
	sw	tmp, 0(sp)	! line 36
	jal	ra, min_caml_create_float_array	! line 36
	lw	tmp, 0(sp)	! line 36
	addi	sp, sp, 16	! line 36
	mv	ra, tmp	! line 36
	li	t0, 1	! line 39
	li	t1, 0	! line 39
	mv	tmp, ra	! line 39
	subi	sp, sp, 16	! line 39
	sw	tmp, 0(sp)	! line 39
	jal	ra, min_caml_create_array	! line 39
	lw	tmp, 0(sp)	! line 39
	addi	sp, sp, 16	! line 39
	mv	ra, tmp	! line 39
	li	t0, 1	! line 42
	la	tmp, l.667
	flw	f0, 0(tmp)	! line 42
	mv	tmp, ra	! line 42
	subi	sp, sp, 16	! line 42
	sw	tmp, 0(sp)	! line 42
	jal	ra, min_caml_create_float_array	! line 42
	lw	tmp, 0(sp)	! line 42
	addi	sp, sp, 16	! line 42
	mv	ra, tmp	! line 42
	li	t0, 3	! line 45
	la	tmp, l.650
	flw	f0, 0(tmp)	! line 45
	mv	tmp, ra	! line 45
	subi	sp, sp, 16	! line 45
	sw	tmp, 0(sp)	! line 45
	jal	ra, min_caml_create_float_array	! line 45
	lw	tmp, 0(sp)	! line 45
	addi	sp, sp, 16	! line 45
	mv	ra, tmp	! line 45
	li	t0, 1	! line 48
	li	t1, 0	! line 48
	mv	tmp, ra	! line 48
	subi	sp, sp, 16	! line 48
	sw	tmp, 0(sp)	! line 48
	jal	ra, min_caml_create_array	! line 48
	lw	tmp, 0(sp)	! line 48
	addi	sp, sp, 16	! line 48
	mv	ra, tmp	! line 48
	li	t0, 3	! line 51
	la	tmp, l.650
	flw	f0, 0(tmp)	! line 51
	mv	tmp, ra	! line 51
	subi	sp, sp, 16	! line 51
	sw	tmp, 0(sp)	! line 51
	jal	ra, min_caml_create_float_array	! line 51
	lw	tmp, 0(sp)	! line 51
	addi	sp, sp, 16	! line 51
	mv	ra, tmp	! line 51
	li	t0, 3	! line 54
	la	tmp, l.650
	flw	f0, 0(tmp)	! line 54
	mv	tmp, ra	! line 54
	subi	sp, sp, 16	! line 54
	sw	tmp, 0(sp)	! line 54
	jal	ra, min_caml_create_float_array	! line 54
	lw	tmp, 0(sp)	! line 54
	addi	sp, sp, 16	! line 54
	mv	ra, tmp	! line 54
	li	t0, 3	! line 58
	la	tmp, l.650
	flw	f0, 0(tmp)	! line 58
	mv	tmp, ra	! line 58
	subi	sp, sp, 16	! line 58
	sw	tmp, 0(sp)	! line 58
	jal	ra, min_caml_create_float_array	! line 58
	lw	tmp, 0(sp)	! line 58
	addi	sp, sp, 16	! line 58
	mv	ra, tmp	! line 58
	li	t0, 3	! line 61
	la	tmp, l.650
	flw	f0, 0(tmp)	! line 61
	mv	tmp, ra	! line 61
	subi	sp, sp, 16	! line 61
	sw	tmp, 0(sp)	! line 61
	jal	ra, min_caml_create_float_array	! line 61
	lw	tmp, 0(sp)	! line 61
	addi	sp, sp, 16	! line 61
	mv	ra, tmp	! line 61
	li	t0, 2	! line 65
	li	t1, 0	! line 65
	mv	tmp, ra	! line 65
	subi	sp, sp, 16	! line 65
	sw	tmp, 0(sp)	! line 65
	jal	ra, min_caml_create_array	! line 65
	lw	tmp, 0(sp)	! line 65
	addi	sp, sp, 16	! line 65
	mv	ra, tmp	! line 65
	li	t0, 2	! line 68
	li	t1, 0	! line 68
	mv	tmp, ra	! line 68
	subi	sp, sp, 16	! line 68
	sw	tmp, 0(sp)	! line 68
	jal	ra, min_caml_create_array	! line 68
	lw	tmp, 0(sp)	! line 68
	addi	sp, sp, 16	! line 68
	mv	ra, tmp	! line 68
	li	t0, 1	! line 71
	la	tmp, l.650
	flw	f0, 0(tmp)	! line 71
	mv	tmp, ra	! line 71
	subi	sp, sp, 16	! line 71
	sw	tmp, 0(sp)	! line 71
	jal	ra, min_caml_create_float_array	! line 71
	lw	tmp, 0(sp)	! line 71
	addi	sp, sp, 16	! line 71
	mv	ra, tmp	! line 71
	li	t0, 3	! line 75
	la	tmp, l.650
	flw	f0, 0(tmp)	! line 75
	mv	tmp, ra	! line 75
	subi	sp, sp, 16	! line 75
	sw	tmp, 0(sp)	! line 75
	jal	ra, min_caml_create_float_array	! line 75
	lw	tmp, 0(sp)	! line 75
	addi	sp, sp, 16	! line 75
	mv	ra, tmp	! line 75
	li	t0, 3	! line 78
	la	tmp, l.650
	flw	f0, 0(tmp)	! line 78
	mv	tmp, ra	! line 78
	subi	sp, sp, 16	! line 78
	sw	tmp, 0(sp)	! line 78
	jal	ra, min_caml_create_float_array	! line 78
	lw	tmp, 0(sp)	! line 78
	addi	sp, sp, 16	! line 78
	mv	ra, tmp	! line 78
	li	t0, 3	! line 82
	la	tmp, l.650
	flw	f0, 0(tmp)	! line 82
	mv	tmp, ra	! line 82
	subi	sp, sp, 16	! line 82
	sw	tmp, 0(sp)	! line 82
	jal	ra, min_caml_create_float_array	! line 82
	lw	tmp, 0(sp)	! line 82
	addi	sp, sp, 16	! line 82
	mv	ra, tmp	! line 82
	li	t0, 3	! line 84
	la	tmp, l.650
	flw	f0, 0(tmp)	! line 84
	mv	tmp, ra	! line 84
	subi	sp, sp, 16	! line 84
	sw	tmp, 0(sp)	! line 84
	jal	ra, min_caml_create_float_array	! line 84
	lw	tmp, 0(sp)	! line 84
	addi	sp, sp, 16	! line 84
	mv	ra, tmp	! line 84
	li	t0, 3	! line 86
	la	tmp, l.650
	flw	f0, 0(tmp)	! line 86
	mv	tmp, ra	! line 86
	subi	sp, sp, 16	! line 86
	sw	tmp, 0(sp)	! line 86
	jal	ra, min_caml_create_float_array	! line 86
	lw	tmp, 0(sp)	! line 86
	addi	sp, sp, 16	! line 86
	mv	ra, tmp	! line 86
	li	t0, 3	! line 90
	la	tmp, l.650
	flw	f0, 0(tmp)	! line 90
	mv	tmp, ra	! line 90
	subi	sp, sp, 16	! line 90
	sw	tmp, 0(sp)	! line 90
	jal	ra, min_caml_create_float_array	! line 90
	lw	tmp, 0(sp)	! line 90
	addi	sp, sp, 16	! line 90
	mv	ra, tmp	! line 90
	li	t0, 0	! line 95
	la	tmp, l.650
	flw	f0, 0(tmp)	! line 95
	mv	tmp, ra	! line 95
	subi	sp, sp, 16	! line 95
	sw	tmp, 0(sp)	! line 95
	jal	ra, min_caml_create_float_array	! line 95
	lw	tmp, 0(sp)	! line 95
	addi	sp, sp, 16	! line 95
	mv	t1, t0	! line 95
	mv	ra, tmp	! line 95
	li	t0, 0	! line 96
	sw	t1, -12(sp)	! line 96
	mv	tmp, ra	! line 96
	subi	sp, sp, 16	! line 96
	sw	tmp, 0(sp)	! line 96
	jal	ra, min_caml_create_array	! line 96
	lw	tmp, 0(sp)	! line 96
	addi	sp, sp, 16	! line 96
	mv	ra, tmp	! line 96
	li	t1, 0	! line 97
	mv	t2, hp	! line 97
	addi	hp, hp, 8	! line 97
	sw	t0, 4(t2)	! line 97
	lw	t0, -12(sp)	! line 97
	sw	t0, 0(t2)	! line 97
	mv	t0, t2	! line 97
	mv	tmp, ra	! line 97
	mv	t5, t1	! line 97
	mv	t1, t0	! line 97
	mv	t0, t5	! line 97
	subi	sp, sp, 16	! line 97
	sw	tmp, 0(sp)	! line 97
	jal	ra, min_caml_create_array	! line 97
	lw	tmp, 0(sp)	! line 97
	addi	sp, sp, 16	! line 97
	mv	t1, t0	! line 97
	mv	ra, tmp	! line 97
	li	t0, 5	! line 98
	mv	tmp, ra	! line 95-98
	subi	sp, sp, 16	! line 95-98
	sw	tmp, 0(sp)	! line 95-98
	jal	ra, min_caml_create_array	! line 95-98
	lw	tmp, 0(sp)	! line 95-98
	addi	sp, sp, 16	! line 95-98
	mv	ra, tmp	! line 95-98
	li	t0, 0	! line 103
	la	tmp, l.650
	flw	f0, 0(tmp)	! line 103
	mv	tmp, ra	! line 103
	subi	sp, sp, 16	! line 103
	sw	tmp, 0(sp)	! line 103
	jal	ra, min_caml_create_float_array	! line 103
	lw	tmp, 0(sp)	! line 103
	addi	sp, sp, 16	! line 103
	mv	ra, tmp	! line 103
	li	t1, 3	! line 104
	la	tmp, l.650
	flw	f0, 0(tmp)	! line 104
	sw	t0, -16(sp)	! line 104
	mv	tmp, ra	! line 104
	mv	t0, t1	! line 104
	subi	sp, sp, 24	! line 104
	sw	tmp, 0(sp)	! line 104
	jal	ra, min_caml_create_float_array	! line 104
	lw	tmp, 0(sp)	! line 104
	addi	sp, sp, 24	! line 104
	mv	ra, tmp	! line 104
	li	t0, 60	! line 105
	lw	t1, -16(sp)	! line 105
	mv	tmp, ra	! line 105
	subi	sp, sp, 24	! line 105
	sw	tmp, 0(sp)	! line 105
	jal	ra, min_caml_create_array	! line 105
	lw	tmp, 0(sp)	! line 105
	addi	sp, sp, 24	! line 105
	mv	ra, tmp	! line 105
	li	t0, 0	! line 111
	la	tmp, l.650
	flw	f0, 0(tmp)	! line 111
	mv	tmp, ra	! line 111
	subi	sp, sp, 24	! line 111
	sw	tmp, 0(sp)	! line 111
	jal	ra, min_caml_create_float_array	! line 111
	lw	tmp, 0(sp)	! line 111
	addi	sp, sp, 24	! line 111
	mv	t1, t0	! line 111
	mv	ra, tmp	! line 111
	li	t0, 0	! line 112
	sw	t1, -20(sp)	! line 112
	mv	tmp, ra	! line 112
	subi	sp, sp, 24	! line 112
	sw	tmp, 0(sp)	! line 112
	jal	ra, min_caml_create_array	! line 112
	lw	tmp, 0(sp)	! line 112
	addi	sp, sp, 24	! line 112
	mv	ra, tmp	! line 112
	mv	t1, hp	! line 113
	addi	hp, hp, 8	! line 113
	sw	t0, 4(t1)	! line 113
	lw	t0, -20(sp)	! line 113
	sw	t0, 0(t1)	! line 113
	mv	t0, t1	! line 113
	li	t1, 180	! line 114
	li	t2, 0	! line 114
	la	tmp, l.650
	flw	f0, 0(tmp)	! line 114
	mv	t3, hp	! line 114
	addi	hp, hp, 16	! line 114
	fsw	f0, 8(t3)	! line 114
	sw	t0, 4(t3)	! line 114
	sw	t2, 0(t3)	! line 114
	mv	t0, t3	! line 114
	mv	tmp, ra	! line 111-114
	mv	t5, t1	! line 111-114
	mv	t1, t0	! line 111-114
	mv	t0, t5	! line 111-114
	subi	sp, sp, 24	! line 111-114
	sw	tmp, 0(sp)	! line 111-114
	jal	ra, min_caml_create_array	! line 111-114
	lw	tmp, 0(sp)	! line 111-114
	addi	sp, sp, 24	! line 111-114
	mv	ra, tmp	! line 111-114
	li	t0, 1	! line 118
	li	t1, 0	! line 118
	mv	tmp, ra	! line 118
	subi	sp, sp, 24	! line 118
	sw	tmp, 0(sp)	! line 118
	jal	ra, min_caml_create_array	! line 118
	lw	tmp, 0(sp)	! line 118
	addi	sp, sp, 24	! line 118
	mv	ra, tmp	! line 118
	li	t0, 4	! line 1
	li	t1, 128	! line 2
	li	t2, 50	! line 3
	li	t3, 3	! line 4
	mv	t6, hp	! line 6-60
	addi	hp, hp, 8	! line 6-60
	la	t4, write_ppm_header.326
	sw	t4, 0(t6)	! line 6-60
	sw	t1, 4(t6)	! line 6-60
	mv	t4, hp	! line 20-60
	addi	hp, hp, 8	! line 20-60
	la	t5, draw.328
	sw	t5, 0(t4)	! line 20-60
	sw	t3, 4(t4)	! line 20-60
	mv	t5, hp	! line 36-60
	addi	hp, hp, 8	! line 36-60
	la	s0, iter.331
	sw	s0, 0(t5)	! line 36-60
	sw	t2, 4(t5)	! line 36-60
	mv	t2, hp	! line 44-60
	addi	hp, hp, 24	! line 44-60
	la	s0, loop_j.337
	sw	s0, 0(t2)	! line 44-60
	sw	t3, 20(t2)	! line 44-60
	sw	t0, 16(t2)	! line 44-60
	sw	t1, 12(t2)	! line 44-60
	sw	t5, 8(t2)	! line 44-60
	sw	t4, 4(t2)	! line 44-60
	mv	t4, hp	! line 52-60
	addi	hp, hp, 16	! line 52-60
	la	t5, loop_i.341
	sw	t5, 0(t4)	! line 52-60
	sw	t0, 12(t4)	! line 52-60
	sw	t1, 8(t4)	! line 52-60
	sw	t2, 4(t4)	! line 52-60
	sw	t4, -24(sp)	! line 60
	mv	tmp, ra	! line 60
	mv	t0, t3	! line 60
	subi	sp, sp, 32	! line 60
	sw	tmp, 0(sp)	! line 60
	lw	tmp, 0(t6)	! line 60
	jalr	ra, tmp, 0	! line 60
	lw	tmp, 0(sp)	! line 60
	addi	sp, sp, 32	! line 60
	mv	ra, tmp	! line 60
	li	t0, 0	! line 60
	lw	t6, -24(sp)	! line 60
	mv	tmp, ra	! line 60
	subi	sp, sp, 32	! line 60
	sw	tmp, 0(sp)	! line 60
	lw	tmp, 0(t6)	! line 60
	jalr	ra, tmp, 0	! line 60
	lw	tmp, 0(sp)	! line 60
	addi	sp, sp, 32	! line 60
	mv	ra, tmp	! line 60
#	main program ends
	lw ra, 28(sp)
	addi sp, sp, 32
	ret
