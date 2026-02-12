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
	.text
	.global _min_caml_start
	.align 2
convert_num_to_char.157:
	addi	t0, t0, 48	! block 1
	ret
rest.159:
	sw	s2, -4(sp)	! block 1
	mv	s2, t1	! block 1
	li	t1, 10	! block 1
	blt	s2, t1, bge_else.358	
	addi	t0, t0, 1	! block 2
	subi	t1, s2, 10	! block 2
	lw	s2, -4(sp)	! block 2
	subi	sp, sp, 8	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, rest.159	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 8	! block 2
	ret
bge_else.358:
	li	t1, 0	! block 3
	bne	t2, t1, beq_else.359	
	blt	t1, t0, bge_else.361	
	jal	zero, bge_cont.362	
bge_else.361:
	subi	sp, sp, 8	! block 7
	sw	ra, 0(sp)	! block 7
	jal	ra, convert_num_to_char.157	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 8	! block 7
	print_char	t0	! block 7
bge_cont.362:
	jal	zero, beq_cont.360	
beq_else.359:
	subi	sp, sp, 8	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, convert_num_to_char.157	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 8	! block 5
	print_char	t0	! block 5
beq_cont.360:
	mv	t0, s2	! block 9
	subi	sp, sp, 8	! block 9
	sw	ra, 0(sp)	! block 9
	jal	ra, convert_num_to_char.157	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 8	! block 9
	lw	s2, -4(sp)	! block 9
	print_char	t0	! block 9
	ret
hundred.163:
	sw	s2, -4(sp)	! block 1
	sw	t2, -8(sp)	! block 1
	mv	s2, t1	! block 1
	li	t1, 100	! block 1
	blt	s2, t1, bge_else.363	
	li	t2, 1	! block 2
	addi	t0, t0, 1	! block 2
	subi	t1, s2, 100	! block 2
	lw	s2, -4(sp)	! block 2
	subi	sp, sp, 16	! block 2
	sw	ra, 0(sp)	! block 2
	jal	ra, hundred.163	! block 2
	lw	ra, 0(sp)	! block 2
	addi	sp, sp, 16	! block 2
	ret
bge_else.363:
	li	t1, 0	! block 3
	blt	t1, t0, bge_else.364	
	jal	zero, bge_cont.365	
bge_else.364:
	subi	sp, sp, 16	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, convert_num_to_char.157	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 16	! block 5
	print_char	t0	! block 5
bge_cont.365:
	li	t0, 0	! block 6
	lw	t2, -8(sp)	! block 6
	mv	t1, s2	! block 6
	lw	s2, -4(sp)	! block 6
	subi	sp, sp, 16	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, rest.159	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 16	! block 6
	ret
print_int.144:
	li	t2, 0	! block 1
	mv	t1, t0	! block 1
	mv	t0, t2	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, hundred.163	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	ret
fib.146:
	sw	t0, -4(sp)	! block 1
	li	t1, 1	! block 1
	lw	t0, -4(sp)	! block 1
	blt	t1, t0, bge_else.366	
	lw	t0, -4(sp)	! block 2
	ret
bge_else.366:
	lw	t0, -4(sp)	! block 3
	subi	t0, t0, 1	! block 3
	subi	sp, sp, 8	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, fib.146	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 8	! block 3
	sw	t0, -8(sp)	! block 3
	lw	t0, -4(sp)	! block 3
	subi	t0, t0, 2	! block 3
	subi	sp, sp, 16	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, fib.146	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 16	! block 3
	lw	s0, -8(sp)	! block 3
	add	t0, s0, t0	! block 3
	ret
_min_caml_start: # main entry point
	subi sp, sp, 4
	sw ra, 0(sp)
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
	lw ra, 0(sp)
	addi sp, sp, 4
	ret
