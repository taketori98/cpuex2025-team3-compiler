	.text
	jal	%zero, _min_caml_start
min_caml_create_array:
	mv	s2, s0
	mv	s0, hp
create_array_loop:
	bne	s2, x0, create_array_cont
	ret
create_array_cont:
	sw	s1, 0(hp)
	subi	s2, s2, 1
	addi	hp, hp, 4
	j	create_array_loop
min_caml_create_float_array:
	mv	s1, s0
	mv	s0, hp
create_float_array_loop:
	bne	s1, x0, create_float_array_cont
	ret
create_float_array_cont:
	fsw	f0, 0(hp)
	subi	s1, s1, 1
	addi	hp, hp, 4
	j	create_float_array_loop
	.data
	.align 2
l.440:	 # 0.000000
	.word	0
	.align 2
l.435:	 # 4.000000
	.word	1082130432
	.align 2
l.434:	 # 2.000000
	.word	1073741824
	.text
	.global _min_caml_start
	.align 2
convert_num_to_char.302:
	addi	t0, t0, 48	! block 1
	ret
rest.304:
	sw	s2, -4(sp)	! block 1
	mv	s2, t1	! block 1
	li	t1, 10	! block 1
	blt	s2, t1, bge_else.595	
	addi	t0, t0, 1	! block 2
	subi	t1, s2, 10	! block 2
	lw	s2, -4(sp)	! block 2
	subi	sp, sp, 8	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, rest.304	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 8	! block 2
	ret
bge_else.595:
	li	t1, 0	! block 3
	bne	t2, t1, beq_else.596	
	blt	t1, t0, bge_else.598	
	jal	zero, bge_cont.599	
bge_else.598:
	subi	sp, sp, 8	! block 7
	sw	ra, 0(sp)	! block 7
	jal	ra, convert_num_to_char.302	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 8	! block 7
	print_char	t0	! block 7
bge_cont.599:
	jal	zero, beq_cont.597	
beq_else.596:
	subi	sp, sp, 8	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, convert_num_to_char.302	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 8	! block 5
	print_char	t0	! block 5
beq_cont.597:
	mv	t0, s2	! block 9
	subi	sp, sp, 8	! block 9
	sw	ra, 0(sp)	! block 9
	jal	ra, convert_num_to_char.302	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 8	! block 9
	lw	s2, -4(sp)	! block 9
	print_char	t0	! block 9
	ret
hundred.308:
	sw	s2, -4(sp)	! block 1
	sw	t2, -8(sp)	! block 1
	mv	s2, t1	! block 1
	li	t1, 100	! block 1
	blt	s2, t1, bge_else.600	
	li	t2, 1	! block 2
	addi	t0, t0, 1	! block 2
	subi	t1, s2, 100	! block 2
	lw	s2, -4(sp)	! block 2
	subi	sp, sp, 16	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, hundred.308	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 16	! block 2
	ret
bge_else.600:
	li	t1, 0	! block 3
	blt	t1, t0, bge_else.601	
	jal	zero, bge_cont.602	
bge_else.601:
	subi	sp, sp, 16	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, convert_num_to_char.302	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 16	! block 5
	print_char	t0	! block 5
bge_cont.602:
	li	t0, 0	! block 6
	lw	t2, -8(sp)	! block 6
	mv	t1, s2	! block 6
	lw	s2, -4(sp)	! block 6
	subi	sp, sp, 16	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, rest.304	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 16	! block 6
	ret
print_int.205:
	li	t2, 0	! block 1
	mv	t1, t0	! block 1
	mv	t0, t2	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, hundred.308	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	ret
write_ppm_header.211:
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
	jal	ra, print_int.205	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	li	t0, 32	! block 1
	print_char	t0	! block 1
	mv	t0, s2	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, print_int.205	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	li	s2, 32	! block 1
	print_char	s2	! block 1
	li	t0, 255	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, print_int.205	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	li	t0, 10	! block 1
	lw	s2, -4(sp)	! block 1
	print_char	t0	! block 1
	ret
draw.213:
	lw	t3, 4(t6)	! block 1
	li	t2, 0	! block 1
	bne	t1, t2, beq_else.603	
	li	t1, 0	! block 2
	sw	t1, -4(sp)	! block 2
	jal	zero, beq_cont.604	
beq_else.603:
	li	t1, 255	! block 3
	sw	t1, -4(sp)	! block 3
beq_cont.604:
	bne	t0, t3, beq_else.605	
	lw	t0, -4(sp)	! block 5
	subi	sp, sp, 8	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, print_int.205	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 8	! block 5
	li	t0, 32	! block 5
	print_char	t0	! block 5
	lw	t0, -4(sp)	! block 5
	subi	sp, sp, 8	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, print_int.205	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 8	! block 5
	li	t0, 32	! block 5
	print_char	t0	! block 5
	lw	t0, -4(sp)	! block 5
	subi	sp, sp, 8	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, print_int.205	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 8	! block 5
	li	t0, 10	! block 5
	print_char	t0	! block 5
	ret
beq_else.605:
	lw	t0, -4(sp)	! block 6
	print_char	t0	! block 6
	lw	t0, -4(sp)	! block 6
	print_char	t0	! block 6
	lw	s0, -4(sp)	! block 6
	print_char	s0	! block 6
	ret
iter.216:
	lw	t2, 4(t6)	! block 1
	blt	t0, t2, bge_else.606	
	li	t0, 0	! block 2
	ret
bge_else.606:
	fmul	f13, f8, f8	! block 3
	fmul	f12, f9, f9	! block 3
	fsub	f12, f13, f12	! block 3
	fadd	f12, f12, f10	! block 3
	la	tmp, l.434	
	flw	f13, 0(tmp)	! block 3
	fmul	f13, f13, f8	! block 3
	fmul	f13, f13, f9	! block 3
	fadd	f9, f13, f11	! block 3
	fmul	f14, f12, f12	! block 3
	fmul	f13, f9, f9	! block 3
	fadd	f14, f14, f13	! block 3
	la	tmp, l.435	
	flw	f13, 0(tmp)	! block 3
	fless	t3, f14, f13	! block 3
	li	t2, 0	! block 3
	bne	t3, t2, beq_else.607	
	li	t0, 1	! block 4
	ret
beq_else.607:
	addi	t0, t0, 1	! block 5
	fmv	f8, f12	! block 5
	subi	sp, sp, 8	! block 5
	sw	ra, 0(sp)	! block 5
	lw	tmp, 0(t6)	! block 5
	jalr	ra, tmp, 0	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 8	! block 5
	ret
loop_j.222:
	fsw	f7, -4(sp)	! block 1
	sw	s2, -8(sp)	! block 1
	sw	s1, -12(sp)	! block 1
	fmv	f7, f8	! block 1
	mv	s2, t1	! block 1
	sw	t0, -16(sp)	! block 1
	mv	s1, t6	! block 1
	lw	t0, 20(s1)	! block 1
	sw	t0, -20(sp)	! block 1
	lw	t3, 16(s1)	! block 1
	lw	t2, 12(s1)	! block 1
	lw	t6, 8(s1)	! block 1
	lw	t0, 4(s1)	! block 1
	sw	t0, -24(sp)	! block 1
	blt	s2, t2, bge_else.608	
	flw	f7, -4(sp)	! block 2
	lw	s1, -12(sp)	! block 2
	lw	s2, -8(sp)	! block 2
	ret
bge_else.608:
	itof	f10, s2	! block 3
	itof	f11, t3	! block 3
	fmul	f10, f10, f11	! block 3
	itof	f11, t2	! block 3
	finv	f11, f11	! block 3
	fmul	f10, f10, f11	! block 3
	itof	f11, t3	! block 3
	la	tmp, l.434	
	flw	f12, 0(tmp)	! block 3
	finv	f12, f12	! block 3
	fmul	f11, f11, f12	! block 3
	fsub	f11, f10, f11	! block 3
	li	t0, 0	! block 3
	la	tmp, l.440	
	flw	f9, 0(tmp)	! block 3
	fmv	f10, f7	! block 3
	fmv	f8, f9	! block 3
	subi	sp, sp, 32	! block 3
	sw	ra, 0(sp)	! block 3
	lw	tmp, 0(t6)	! block 3
	jalr	ra, tmp, 0	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 32	! block 3
	mv	t1, t0	! block 3
	lw	t0, -20(sp)	! block 3
	lw	t6, -24(sp)	! block 3
	subi	sp, sp, 32	! block 3
	sw	ra, 0(sp)	! block 3
	lw	tmp, 0(t6)	! block 3
	jalr	ra, tmp, 0	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 32	! block 3
	addi	t1, s2, 1	! block 3
	fmv	f8, f7	! block 3
	lw	t0, -16(sp)	! block 3
	mv	t6, s1	! block 3
	flw	f7, -4(sp)	! block 3
	lw	s1, -12(sp)	! block 3
	lw	s2, -8(sp)	! block 3
	subi	sp, sp, 32	! block 3
	sw	ra, 0(sp)	! block 3
	lw	tmp, 0(t6)	! block 3
	jalr	ra, tmp, 0	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 32	! block 3
	ret
loop_i.226:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	mv	s2, t0	! block 1
	mv	s1, t6	! block 1
	lw	t1, 12(s1)	! block 1
	lw	t0, 8(s1)	! block 1
	lw	t6, 4(s1)	! block 1
	blt	s2, t0, bge_else.609	
	lw	s1, -8(sp)	! block 2
	lw	s2, -4(sp)	! block 2
	ret
bge_else.609:
	itof	f10, s2	! block 3
	itof	f11, t1	! block 3
	fmul	f10, f10, f11	! block 3
	itof	f11, t0	! block 3
	finv	f11, f11	! block 3
	fmul	f10, f10, f11	! block 3
	itof	f11, t1	! block 3
	la	tmp, l.434	
	flw	f12, 0(tmp)	! block 3
	finv	f12, f12	! block 3
	fmul	f11, f11, f12	! block 3
	fsub	f8, f10, f11	! block 3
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
	subi	sp, sp, 16	! block 3
	sw	ra, 0(sp)	! block 3
	lw	tmp, 0(t6)	! block 3
	jalr	ra, tmp, 0	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 16	! block 3
	ret
_min_caml_start: # main entry point
	subi sp, sp, 4
	sw ra, 0(sp)
#	main program starts
	li	t3, 4	! block 1
	li	t2, 128	! block 1
	li	t4, 50	! block 1
	li	t0, 3	! block 1
	mv	t6, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	s0, write_ppm_header.211	
	sw	s0, 0(t6)	! block 1
	sw	t2, 4(t6)	! block 1
	mv	s2, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	s0, draw.213	
	sw	s0, 0(s2)	! block 1
	sw	t0, 4(s2)	! block 1
	mv	s0, hp	! block 1
	addi	hp, hp, 8	! block 1
	la	s1, iter.216	
	sw	s1, 0(s0)	! block 1
	sw	t4, 4(s0)	! block 1
	mv	s1, hp	! block 1
	addi	hp, hp, 24	! block 1
	la	t4, loop_j.222	
	sw	t4, 0(s1)	! block 1
	sw	t0, 20(s1)	! block 1
	sw	t3, 16(s1)	! block 1
	sw	t2, 12(s1)	! block 1
	sw	s0, 8(s1)	! block 1
	sw	s2, 4(s1)	! block 1
	mv	s0, hp	! block 1
	addi	hp, hp, 16	! block 1
	la	s2, loop_i.226	
	sw	s2, 0(s0)	! block 1
	sw	t3, 12(s0)	! block 1
	sw	t2, 8(s0)	! block 1
	sw	s1, 4(s0)	! block 1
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
