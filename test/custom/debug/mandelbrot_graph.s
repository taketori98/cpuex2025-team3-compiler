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
	addi	t0, t0, 48	! block 1
	ret
rest.514:
	sw	s2, -4(sp)	! block 1
	mv	s2, t1	! block 1
	li	t1, 10	! block 1
	blt	s2, t1, bge_else.828	
	addi	t0, t0, 1	! block 2
	subi	t1, s2, 10	! block 2
	lw	s2, -4(sp)	! block 2
	jal	zero, rest.514	! block 2
bge_else.828:
	li	t1, 0	! block 3
	bne	t2, t1, beq_else.829	
	blt	t1, t0, bge_else.831	
	jal	zero, bge_cont.832	
bge_else.831:
	subi	sp, sp, 8	! block 7
	sw	ra, 0(sp)	! block 7
	jal	ra, convert_num_to_char.512	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 8	! block 7
	print_char	t0	! block 7
bge_cont.832:
	jal	zero, beq_cont.830	
beq_else.829:
	subi	sp, sp, 8	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, convert_num_to_char.512	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 8	! block 5
	print_char	t0	! block 5
beq_cont.830:
	mv	t0, s2	! block 9
	subi	sp, sp, 8	! block 9
	sw	ra, 0(sp)	! block 9
	jal	ra, convert_num_to_char.512	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 8	! block 9
	print_char	t0	! block 9
	lw	s2, -4(sp)	! block 9
	ret
hundred.518:
	sw	s2, -4(sp)	! block 1
	sw	t2, -8(sp)	! block 1
	mv	s2, t1	! block 1
	li	t1, 100	! block 1
	blt	s2, t1, bge_else.833	
	li	t2, 1	! block 2
	addi	t0, t0, 1	! block 2
	subi	t1, s2, 100	! block 2
	lw	s2, -4(sp)	! block 2
	jal	zero, hundred.518	! block 2
bge_else.833:
	li	t1, 0	! block 3
	blt	t1, t0, bge_else.834	
	jal	zero, bge_cont.835	
bge_else.834:
	subi	sp, sp, 16	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, convert_num_to_char.512	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 16	! block 5
	print_char	t0	! block 5
bge_cont.835:
	li	t0, 0	! block 6
	mv	t1, s2	! block 6
	lw	t2, -8(sp)	! block 6
	lw	s2, -4(sp)	! block 6
	jal	zero, rest.514	! block 6
print_int.290:
	mv	t1, t0	! block 1
	li	t0, 0	! block 1
	mv	t2, t0	! block 1
	jal	zero, hundred.518	! block 1
write_ppm_header.326:
	sw	s2, -4(sp)	! block 1
	lw	s2, 4(t6)	! block 1
	li	t1, 80	! block 1
	print_char	t1	! block 1
	addi	t0, t0, 48	! block 1
	print_char	t0	! block 1
	li	t0, 10	! block 1
	print_char	t0	! block 1
	mv	t0, s2	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, print_int.290	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	li	t0, 32	! block 1
	print_char	t0	! block 1
	mv	t0, s2	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, print_int.290	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	li	t0, 32	! block 1
	print_char	t0	! block 1
	li	t0, 255	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, print_int.290	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	li	t0, 10	! block 1
	print_char	t0	! block 1
	lw	s2, -4(sp)	! block 1
	ret
draw.328:
	sw	s2, -4(sp)	! block 1
	lw	t3, 4(t6)	! block 1
	li	t2, 0	! block 1
	bne	t1, t2, beq_else.836	
	li	s2, 0	! block 2
	jal	zero, beq_cont.837	
beq_else.836:
	li	s2, 255	! block 3
beq_cont.837:
	bne	t0, t3, beq_else.838	
	mv	t0, s2	! block 5
	subi	sp, sp, 8	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, print_int.290	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 8	! block 5
	li	t0, 32	! block 5
	print_char	t0	! block 5
	mv	t0, s2	! block 5
	subi	sp, sp, 8	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, print_int.290	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 8	! block 5
	li	t0, 32	! block 5
	print_char	t0	! block 5
	mv	t0, s2	! block 5
	subi	sp, sp, 8	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, print_int.290	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 8	! block 5
	li	t0, 10	! block 5
	print_char	t0	! block 5
	lw	s2, -4(sp)	! block 5
	ret
beq_else.838:
	print_char	s2	! block 6
	print_char	s2	! block 6
	print_char	s2	! block 6
	lw	s2, -4(sp)	! block 6
	ret
iter.331:
	lw	t1, 4(t6)	! block 1
	blt	t0, t1, bge_else.839	
	li	t0, 0	! block 2
	ret
bge_else.839:
	fmul	f5, f0, f0	! block 3
	fmul	f4, f1, f1	! block 3
	fsub	f4, f5, f4	! block 3
	fadd	f4, f4, f2	! block 3
	la	tmp, l.644	
	flw	f5, 0(tmp)	! block 3
	fmul	f0, f5, f0	! block 3
	fmul	f0, f0, f1	! block 3
	fadd	f1, f0, f3	! block 3
	fmul	f5, f4, f4	! block 3
	fmul	f0, f1, f1	! block 3
	fadd	f5, f5, f0	! block 3
	la	tmp, l.645	
	flw	f0, 0(tmp)	! block 3
	fless	t2, f5, f0	! block 3
	li	t1, 0	! block 3
	bne	t2, t1, beq_else.840	
	li	t0, 1	! block 4
	ret
beq_else.840:
	addi	t0, t0, 1	! block 5
	fmv	f0, f4	! block 5
	lw	tmp, 0(t6)	! block 5
	jalr	zero, tmp, 0	! block 5
loop_j.337:
	fsw	f15, -4(sp)	! block 1
	sw	s2, -8(sp)	! block 1
	sw	s1, -12(sp)	! block 1
	fmv	f15, f0	! block 1
	mv	s2, t1	! block 1
	sw	t0, -16(sp)	! block 1
	mv	s1, t6	! block 1
	lw	t0, 20(s1)	! block 1
	sw	t0, -20(sp)	! block 1
	lw	t2, 16(s1)	! block 1
	lw	t1, 12(s1)	! block 1
	lw	t6, 8(s1)	! block 1
	lw	t0, 4(s1)	! block 1
	sw	t0, -24(sp)	! block 1
	blt	s2, t1, bge_else.841	
	flw	f15, -4(sp)	! block 2
	lw	s1, -12(sp)	! block 2
	lw	s2, -8(sp)	! block 2
	ret
bge_else.841:
	itof	f0, s2	! block 3
	itof	f1, t2	! block 3
	fmul	f0, f0, f1	! block 3
	itof	f1, t1	! block 3
	finv	f1, f1	! block 3
	fmul	f0, f0, f1	! block 3
	itof	f1, t2	! block 3
	la	tmp, l.644	
	flw	f2, 0(tmp)	! block 3
	finv	f2, f2	! block 3
	fmul	f1, f1, f2	! block 3
	fsub	f3, f0, f1	! block 3
	li	t0, 0	! block 3
	la	tmp, l.650	
	flw	f0, 0(tmp)	! block 3
	fmv	f1, f0	! block 3
	fmv	f2, f15	! block 3
	subi	sp, sp, 32	! block 3
	sw	ra, 0(sp)	! block 3
	lw	tmp, 0(t6)	! block 3
	jalr	ra, tmp, 0	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 32	! block 3
	mv	t1, t0	! block 3
	lw	t6, -24(sp)	! block 3
	lw	t0, -20(sp)	! block 3
	subi	sp, sp, 32	! block 3
	sw	ra, 0(sp)	! block 3
	lw	tmp, 0(t6)	! block 3
	jalr	ra, tmp, 0	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 32	! block 3
	addi	t1, s2, 1	! block 3
	mv	t6, s1	! block 3
	lw	t0, -16(sp)	! block 3
	fmv	f0, f15	! block 3
	flw	f15, -4(sp)	! block 3
	lw	s1, -12(sp)	! block 3
	lw	s2, -8(sp)	! block 3
	lw	tmp, 0(t6)	! block 3
	jalr	zero, tmp, 0	! block 3
loop_i.341:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	mv	s2, t0	! block 1
	mv	s1, t6	! block 1
	lw	t1, 12(s1)	! block 1
	lw	t0, 8(s1)	! block 1
	lw	t6, 4(s1)	! block 1
	blt	s2, t0, bge_else.842	
	lw	s1, -8(sp)	! block 2
	lw	s2, -4(sp)	! block 2
	ret
bge_else.842:
	itof	f0, s2	! block 3
	itof	f1, t1	! block 3
	fmul	f0, f0, f1	! block 3
	itof	f1, t0	! block 3
	finv	f1, f1	! block 3
	fmul	f0, f0, f1	! block 3
	itof	f1, t1	! block 3
	la	tmp, l.644	
	flw	f2, 0(tmp)	! block 3
	finv	f2, f2	! block 3
	fmul	f1, f1, f2	! block 3
	fsub	f0, f0, f1	! block 3
	li	t1, 0	! block 3
	mv	t0, s2	! block 3
	subi	sp, sp, 16	! block 3
	sw	ra, 0(sp)	! block 3
	lw	tmp, 0(t6)	! block 3
	jalr	ra, tmp, 0	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 16	! block 3
	addi	t0, s2, 1	! block 3
	mv	t6, s1	! block 3
	lw	s1, -8(sp)	! block 3
	lw	s2, -4(sp)	! block 3
	lw	tmp, 0(t6)	! block 3
	jalr	zero, tmp, 0	! block 3
_min_caml_start: # main entry point
	subi sp, sp, 4
	sw ra, 0(sp)
#	main program starts
	li	t0, 1	! block 1
	li	t1, 0	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	li	t0, 0	! block 1
	la	tmp, l.650	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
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
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	li	t0, 3	! block 1
	la	tmp, l.650	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	li	t0, 3	! block 1
	la	tmp, l.650	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	li	t0, 3	! block 1
	la	tmp, l.650	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	li	t0, 1	! block 1
	la	tmp, l.665	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	li	s0, 50	! block 1
	li	t0, 1	! block 1
	li	t1, -1	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	mv	t1, t0	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	li	s0, 1	! block 1
	lw	t1, 0(t0)	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	mv	t1, t0	! block 1
	mv	t0, s0	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	li	t0, 1	! block 1
	la	tmp, l.650	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	li	t0, 1	! block 1
	li	t1, 0	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	li	t0, 1	! block 1
	la	tmp, l.667	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	li	t0, 3	! block 1
	la	tmp, l.650	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	li	t0, 1	! block 1
	li	t1, 0	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	li	t0, 3	! block 1
	la	tmp, l.650	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	li	t0, 3	! block 1
	la	tmp, l.650	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	li	t0, 3	! block 1
	la	tmp, l.650	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	li	t0, 3	! block 1
	la	tmp, l.650	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	li	t0, 2	! block 1
	li	t1, 0	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	li	t0, 2	! block 1
	li	t1, 0	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	li	t0, 1	! block 1
	la	tmp, l.650	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	li	t0, 3	! block 1
	la	tmp, l.650	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	li	t0, 3	! block 1
	la	tmp, l.650	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	li	t0, 3	! block 1
	la	tmp, l.650	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	li	t0, 3	! block 1
	la	tmp, l.650	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	li	t0, 3	! block 1
	la	tmp, l.650	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	li	t0, 3	! block 1
	la	tmp, l.650	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	li	t0, 0	! block 1
	la	tmp, l.650	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	mv	s0, t0	! block 1
	li	t0, 0	! block 1
	mv	t1, s0	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	li	t2, 0	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 8	! block 1
	sw	t0, 4(t1)	! block 1
	sw	s0, 0(t1)	! block 1
	mv	t0, t2	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	mv	t1, t0	! block 1
	li	t0, 5	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	li	t0, 0	! block 1
	la	tmp, l.650	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	mv	s0, t0	! block 1
	li	t0, 3	! block 1
	la	tmp, l.650	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	li	t0, 60	! block 1
	mv	t1, s0	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	li	t0, 0	! block 1
	la	tmp, l.650	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	mv	s0, t0	! block 1
	li	t0, 0	! block 1
	mv	t1, s0	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	mv	t2, hp	! block 1
	addi	hp, hp, 8	! block 1
	sw	t0, 4(t2)	! block 1
	sw	s0, 0(t2)	! block 1
	li	t0, 180	! block 1
	li	t3, 0	! block 1
	la	tmp, l.650	
	flw	f0, 0(tmp)	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 16	! block 1
	fsw	f0, 8(t1)	! block 1
	sw	t2, 4(t1)	! block 1
	sw	t3, 0(t1)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	li	t0, 1	! block 1
	li	t1, 0	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	li	t5, 4	! block 1
	li	t4, 128	! block 1
	li	s0, 50	! block 1
	li	t0, 3	! block 1
	mv	t6, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t1, write_ppm_header.326	
	sw	t1, 0(t6)	! block 1
	sw	t4, 4(t6)	! block 1
	mv	t3, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t1, draw.328	
	sw	t1, 0(t3)	! block 1
	sw	t0, 4(t3)	! block 1
	mv	t2, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	t1, iter.331	
	sw	t1, 0(t2)	! block 1
	sw	s0, 4(t2)	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 24	! block 1
	la	s0, loop_j.337	
	sw	s0, 0(t1)	! block 1
	sw	t0, 20(t1)	! block 1
	sw	t5, 16(t1)	! block 1
	sw	t4, 12(t1)	! block 1
	sw	t2, 8(t1)	! block 1
	sw	t3, 4(t1)	! block 1
	mv	s0, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	t2, loop_i.341	
	sw	t2, 0(s0)	! block 1
	sw	t5, 12(s0)	! block 1
	sw	t4, 8(s0)	! block 1
	sw	t1, 4(s0)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	li	t0, 0	! block 1
	mv	t6, s0	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	lw	tmp, 0(t6)	! block 1
	jalr	ra, tmp, 0	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
#	main program ends
	lw ra, 0(sp)
	addi sp, sp, 4
	ret
