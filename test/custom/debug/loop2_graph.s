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
l.542:	 # 1000000000.000000
	.word	1315859240
	.align 2
l.540:	 # 255.000000
	.word	1132396544
	.align 2
l.527:	 # 0.000000
	.word	0
	.text
	.global _min_caml_start
	.align 2
convert_num_to_char.395:
block_0.645:
	addi	t0, t0, 48	! block 1
	ret
rest.397:
block_0.648:
	sw	s2, -4(sp)	! block 1
	mv	s2, t1	! block 1
	li	t1, 10	! block 1
	blt	s2, t1, bge_else.659	
	addi	t0, t0, 1	! block 2
	subi	t1, s2, 10	! block 2
	lw	s2, -4(sp)	! block 2
	jal	zero, rest.397	! block 2
bge_else.659:
block_3.651:
	bne	t2, zero, beq_else.660	
	blt	zero, t0, bge_else.662	
	jal	zero, bge_cont.663	
bge_else.662:
block_7.655:
	subi	sp, sp, 8	! block 7
	sw	ra, 0(sp)	! block 7
	jal	ra, convert_num_to_char.395	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 8	! block 7
	print_char	t0	! block 7
bge_cont.663:
block_8.656:
	jal	zero, beq_cont.661	
beq_else.660:
block_5.653:
	subi	sp, sp, 8	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, convert_num_to_char.395	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 8	! block 5
	print_char	t0	! block 5
beq_cont.661:
block_9.657:
	mv	t0, s2	! block 9
	subi	sp, sp, 8	! block 9
	sw	ra, 0(sp)	! block 9
	jal	ra, convert_num_to_char.395	! block 9
	lw	ra, 0(sp)	! block 9
	addi	sp, sp, 8	! block 9
	print_char	t0	! block 9
	lw	s2, -4(sp)	! block 9
	ret
hundred.401:
block_0.664:
	sw	s2, -4(sp)	! block 1
	sw	t2, -8(sp)	! block 1
	mv	s2, t1	! block 1
	li	t1, 100	! block 1
	blt	s2, t1, bge_else.672	
	li	t2, 1	! block 2
	addi	t0, t0, 1	! block 2
	subi	t1, s2, 100	! block 2
	lw	s2, -4(sp)	! block 2
	jal	zero, hundred.401	! block 2
bge_else.672:
block_3.667:
	blt	zero, t0, bge_else.673	
	jal	zero, bge_cont.674	
bge_else.673:
block_5.669:
	subi	sp, sp, 16	! block 5
	sw	ra, 0(sp)	! block 5
	jal	ra, convert_num_to_char.395	! block 5
	lw	ra, 0(sp)	! block 5
	addi	sp, sp, 16	! block 5
	print_char	t0	! block 5
bge_cont.674:
block_6.670:
	mv	t0, zero	! block 6
	mv	t1, s2	! block 6
	lw	t2, -8(sp)	! block 6
	lw	s2, -4(sp)	! block 6
	jal	zero, rest.397	! block 6
print_int.239:
block_0.675:
	mv	t1, t0	! block 1
	mv	t0, zero	! block 1
	mv	t2, zero	! block 1
	jal	zero, hundred.401	! block 1
mod2.286:
block_0.678:
	li	t1, 1	! block 1
	sra	t1, t0, t1	! block 1
	slli	t1, t1, 1	! block 1
	sub	t0, t0, t1	! block 1
	ret
inner.277:
block_0.681:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	mv	s1, t1	! block 1
	mv	s2, t0	! block 1
	blt	zero, s1, bge_else.689	
	mv	t0, s2	! block 2
	lw	s1, -8(sp)	! block 2
	lw	s2, -4(sp)	! block 2
	ret
bge_else.689:
block_3.684:
	mv	t0, s1	! block 3
	subi	sp, sp, 16	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, mod2.286	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 16	! block 3
	bne	t0, zero, beq_else.690	
	mv	t0, s1	! block 4
	jal	zero, beq_cont.691	
beq_else.690:
block_5.686:
	addi	t0, s1, 1	! block 5
beq_cont.691:
block_6.687:
	add	t0, s2, t0	! block 6
	subi	t1, s1, 1	! block 6
	lw	s1, -8(sp)	! block 6
	lw	s2, -4(sp)	! block 6
	jal	zero, inner.277	! block 6
outer.271:
block_0.692:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	mv	s1, t1	! block 1
	mv	s2, t0	! block 1
	blt	zero, s1, bge_else.697	
	mv	t0, s2	! block 2
	lw	s1, -8(sp)	! block 2
	lw	s2, -4(sp)	! block 2
	ret
bge_else.697:
block_3.695:
	mv	t0, zero	! block 3
	mv	t1, s1	! block 3
	subi	sp, sp, 16	! block 3
	sw	ra, 0(sp)	! block 3
	jal	ra, inner.277	! block 3
	lw	ra, 0(sp)	! block 3
	addi	sp, sp, 16	! block 3
	add	t0, s2, t0	! block 3
	subi	t1, s1, 1	! block 3
	lw	s1, -8(sp)	! block 3
	lw	s2, -4(sp)	! block 3
	jal	zero, outer.271	! block 3
_min_caml_start: # main entry point
	subi sp, sp, 4
	sw ra, 0(sp)
#	main program starts
block_0.698:
	li	t0, 1	! block 1
	mv	t1, zero	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	la	tmp, l.527	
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
	li	t0, 3	! block 1
	la	tmp, l.527	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	li	t0, 3	! block 1
	la	tmp, l.527	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	li	t0, 3	! block 1
	la	tmp, l.527	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	li	t0, 1	! block 1
	la	tmp, l.540	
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
	la	tmp, l.527	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	li	t0, 1	! block 1
	mv	t1, zero	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	li	t0, 1	! block 1
	la	tmp, l.542	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	li	t0, 3	! block 1
	la	tmp, l.527	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	li	t0, 1	! block 1
	mv	t1, zero	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	li	t0, 3	! block 1
	la	tmp, l.527	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	li	t0, 3	! block 1
	la	tmp, l.527	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	li	t0, 3	! block 1
	la	tmp, l.527	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	li	t0, 3	! block 1
	la	tmp, l.527	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	li	t0, 2	! block 1
	mv	t1, zero	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	li	t0, 2	! block 1
	mv	t1, zero	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	li	t0, 1	! block 1
	la	tmp, l.527	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	li	t0, 3	! block 1
	la	tmp, l.527	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	li	t0, 3	! block 1
	la	tmp, l.527	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	li	t0, 3	! block 1
	la	tmp, l.527	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	li	t0, 3	! block 1
	la	tmp, l.527	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	li	t0, 3	! block 1
	la	tmp, l.527	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	li	t0, 3	! block 1
	la	tmp, l.527	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	la	tmp, l.527	
	flw	f0, 0(tmp)	! block 1
	mv	t0, zero	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	mv	s0, t0	! block 1
	mv	t0, zero	! block 1
	mv	t1, s0	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 8	! block 1
	sw	t0, 4(t1)	! block 1
	sw	s0, 0(t1)	! block 1
	mv	t0, zero	! block 1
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
	la	tmp, l.527	
	flw	f0, 0(tmp)	! block 1
	mv	t0, zero	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	mv	s0, t0	! block 1
	li	t0, 3	! block 1
	la	tmp, l.527	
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
	la	tmp, l.527	
	flw	f0, 0(tmp)	! block 1
	mv	t0, zero	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	mv	s0, t0	! block 1
	mv	t0, zero	! block 1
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
	la	tmp, l.527	
	flw	f0, 0(tmp)	! block 1
	mv	t1, hp	! block 1
	addi	hp, hp, 16	! block 1
	fsw	f0, 8(t1)	! block 1
	sw	t2, 4(t1)	! block 1
	sw	zero, 0(t1)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	li	t0, 1	! block 1
	mv	t1, zero	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	li	t1, 10	! block 1
	mv	t0, zero	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, outer.271	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, print_int.239	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
#	main program ends
	lw ra, 0(sp)
	addi sp, sp, 4
	ret
