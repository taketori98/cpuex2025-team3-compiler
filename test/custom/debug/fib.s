	.text
	jal	%zero, _min_caml_start
	.text
	.global _min_caml_start
	.align 2
convert_num_to_char.157:
	fmv	f14, f7	! block 1
	fmv	f13, f6	! block 1
	fmv	f12, f5	! block 1
	fmv	f11, f4	! block 1
	fmv	f10, f3	! block 1
	fmv	f3, f10	! block 1
	fmv	f4, f11	! block 1
	fmv	f5, f12	! block 1
	fmv	f6, f13	! block 1
	fmv	f7, f14	! block 1
	addi	t0, t0, 48	! block 1
	ret
rest.159:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	mv	s2, s0	! block 1
	mv	s0, t1	! block 1
	li	s1, 10	! block 1
	blt	s0, s1, bge_else.362	
	addi	t0, t0, 1	! block 2
	subi	t1, s0, 10	! block 2
	mv	s0, s2	! block 2
	lw	s1, -8(sp)	! block 2
	lw	s2, -4(sp)	! block 2
	subi	sp, sp, 16	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, rest.159	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 16	! block 2
	ret
bge_else.362:
	li	s1, 0	! block 3
	bne	t2, s1, beq_else.363	
	blt	s1, t0, bge_else.365	
	jal	zero, bge_cont.366	
bge_else.365:
	subi	sp, sp, 16	! block 7
	sw	ra, 0(sp)	! block 7
	jal	ra, convert_num_to_char.157	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 16	! block 7
	print_char	t0	! block 7
bge_cont.366:
	jal	zero, beq_cont.364	
beq_else.363:
	subi	sp, sp, 16	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, convert_num_to_char.157	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 16	! block 5
	print_char	t0	! block 5
beq_cont.364:
	mv	t0, s0	! block 9
	subi	sp, sp, 16	! block 9
	sw	ra, 0(sp)	! block 9
	jal	ra, convert_num_to_char.157	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 16	! block 9
	mv	s0, s2	! block 9
	lw	s1, -8(sp)	! block 9
	lw	s2, -4(sp)	! block 9
	print_char	t0	! block 9
	ret
hundred.163:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	s0, -12(sp)	! block 1
	mv	s1, t2	! block 1
	mv	s0, t1	! block 1
	li	s2, 100	! block 1
	blt	s0, s2, bge_else.367	
	li	s1, 1	! block 2
	addi	t0, t0, 1	! block 2
	subi	s0, s0, 100	! block 2
	mv	t2, s1	! block 2
	mv	t1, s0	! block 2
	lw	s0, -12(sp)	! block 2
	lw	s1, -8(sp)	! block 2
	lw	s2, -4(sp)	! block 2
	subi	sp, sp, 16	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, hundred.163	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 16	! block 2
	ret
bge_else.367:
	li	s2, 0	! block 3
	blt	s2, t0, bge_else.368	
	jal	zero, bge_cont.369	
bge_else.368:
	subi	sp, sp, 16	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, convert_num_to_char.157	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 16	! block 5
	print_char	t0	! block 5
bge_cont.369:
	li	t0, 0	! block 6
	mv	t2, s1	! block 6
	mv	t1, s0	! block 6
	lw	s0, -12(sp)	! block 6
	lw	s1, -8(sp)	! block 6
	lw	s2, -4(sp)	! block 6
	subi	sp, sp, 16	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, rest.159	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 16	! block 6
	ret
print_int.144:
	fmv	f15, f7	! block 1
	fmv	f14, f6	! block 1
	fmv	f13, f5	! block 1
	fmv	f12, f4	! block 1
	fmv	f11, f3	! block 1
	fmv	f10, f2	! block 1
	li	t2, 0	! block 1
	mv	t1, t0	! block 1
	mv	t0, t2	! block 1
	fmv	f2, f10	! block 1
	fmv	f3, f11	! block 1
	fmv	f4, f12	! block 1
	fmv	f5, f13	! block 1
	fmv	f6, f14	! block 1
	fmv	f7, f15	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, hundred.163	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	ret
fib.146:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	sw	t0, -12(sp)	! block 1
	li	s2, 1	! block 1
	lw	s1, -12(sp)	! block 1
	blt	s2, s1, bge_else.370	
	lw	s1, -8(sp)	! block 2
	lw	s2, -4(sp)	! block 2
	lw	t0, -12(sp)	! block 2
	ret
bge_else.370:
	lw	s1, -12(sp)	! block 3
	subi	t0, s1, 1	! block 3
	subi	sp, sp, 16	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, fib.146	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 16	! block 3
	sw	t0, -16(sp)	! block 3
	lw	s1, -12(sp)	! block 3
	subi	t0, s1, 2	! block 3
	subi	sp, sp, 24	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, fib.146	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 24	! block 3
	lw	s1, -8(sp)	! block 3
	lw	s2, -4(sp)	! block 3
	lw	s0, -16(sp)	! block 3
	add	t0, s0, t0	! block 3
	ret
_min_caml_start: # main entry point
	subi sp, sp, 32
	sw ra, 28(sp)
#	main program starts
	li	t0, 10	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, fib.146	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, print_int.144	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
#	main program ends
	lw ra, 28(sp)
	addi sp, sp, 32
	ret
