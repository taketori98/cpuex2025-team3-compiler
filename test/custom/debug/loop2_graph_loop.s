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
l.567:	 # 1000000000.000000
	.word	1315859240
	.align 2
l.565:	 # 255.000000
	.word	1132396544
	.align 2
l.552:	 # 0.000000
	.word	0
	.text
	.global _min_caml_start
	.align 2
convert_num_to_char.399:
block_0.667:
	addi	t0, t0, 48	! block 1
	ret
rest.401:
block_0.670:
	sw	s2, -4(sp)	! block 1
	mv	s2, t1	! block 1
block_2.672:
	li	t1, 10	! block 2
	blt	s2, t1, bge_else.684	
block_3.673:
	li	t3, 1	! block 3
	add	t0, t3, t0	! block 3
	sub	s2, s2, t1	! block 3
	j	block_2.672
	jal	zero, bge_cont.685	
bge_else.684:
block_4.674:
	li	t1, 0	! block 4
	bne	t2, t1, beq_else.686	
block_5.675:
	blt	t1, t0, bge_else.688	
block_7.677:
	jal	zero, bge_cont.689	
bge_else.688:
block_8.678:
	subi	sp, sp, 8	! block 8
	sw	ra, 0(sp)	! block 8
	jal	ra, convert_num_to_char.399	! block 8
	lw	ra, 0(sp)	! block 8
	addi	sp, sp, 8	! block 8
	print_char	t0	! block 8
bge_cont.689:
block_9.679:
	jal	zero, beq_cont.687	
beq_else.686:
block_6.676:
	subi	sp, sp, 8	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, convert_num_to_char.399	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 8	! block 6
	print_char	t0	! block 6
beq_cont.687:
block_10.680:
	mv	t0, s2	! block 10
	subi	sp, sp, 8	! block 10
	sw	ra, 0(sp)	! block 10
	jal	ra, convert_num_to_char.399	! block 10
	lw	ra, 0(sp)	! block 10
	addi	sp, sp, 8	! block 10
	print_char	t0	! block 10
bge_cont.685:
block_11.681:
	lw	s2, -4(sp)	! block 12
	ret
hundred.405:
block_0.690:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	mv	s2, t1	! block 1
	mv	s1, t2	! block 1
block_2.692:
	li	t1, 100	! block 2
	blt	s2, t1, bge_else.701	
block_3.693:
	li	s1, 1	! block 3
	add	t0, s1, t0	! block 3
	sub	s2, s2, t1	! block 3
	j	block_2.692
	jal	zero, bge_cont.702	
bge_else.701:
block_4.694:
	li	t1, 0	! block 4
	blt	t1, t0, bge_else.703	
block_5.695:
	jal	zero, bge_cont.704	
bge_else.703:
block_6.696:
	subi	sp, sp, 16	! block 6
	sw	ra, 0(sp)	! block 6
	jal	ra, convert_num_to_char.399	! block 6
	lw	ra, 0(sp)	! block 6
	addi	sp, sp, 16	! block 6
	print_char	t0	! block 6
bge_cont.704:
block_7.697:
	li	t0, 0	! block 7
	mv	t1, s2	! block 7
	mv	t2, s1	! block 7
	subi	sp, sp, 16	! block 7
	sw	ra, 0(sp)	! block 7
	jal	ra, rest.401	! block 7
	lw	ra, 0(sp)	! block 7
	addi	sp, sp, 16	! block 7
bge_cont.702:
block_8.698:
	lw	s1, -8(sp)	! block 9
	lw	s2, -4(sp)	! block 9
	ret
print_int.239:
block_0.705:
	mv	t1, t0	! block 1
	mv	t0, zero	! block 1
	mv	t2, zero	! block 1
	jal	zero, hundred.405	! block 1
mod2.290:
block_0.708:
	li	t1, 1	! block 1
	sra	t1, t0, t1	! block 1
	slli	t1, t1, 1	! block 1
	sub	t0, t0, t1	! block 1
	ret
inner.279:
block_0.711:
	mv	t2, s1	! block 1
	mv	t3, s0	! block 1
	mv	s0, t0	! block 1
	mv	s1, t1	! block 1
block_2.713:
	li	t0, 0	! block 2
	blt	t0, s1, bge_else.722	
block_3.714:
	mv	t0, s0	! block 3
	jal	zero, bge_cont.723	
bge_else.722:
block_4.715:
	mv	t0, s1	! block 4
	subi	sp, sp, 8	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, mod2.290	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 8	! block 4
	li	t1, 0	! block 4
	bne	t0, t1, beq_else.724	
block_5.716:
	mv	t0, s1	! block 5
	jal	zero, beq_cont.725	
beq_else.724:
block_6.717:
	li	t0, 1	! block 6
	add	t0, t0, s1	! block 6
beq_cont.725:
block_7.718:
	add	s0, s0, t0	! block 7
	li	t0, 1	! block 7
	sub	s1, s1, t0	! block 7
	j	block_2.713
bge_cont.723:
block_8.719:
	mv	s0, t3	! block 9
	mv	s1, t2	! block 9
	ret
outer.271:
block_0.726:
	sw	s2, -4(sp)	! block 1
	sw	s1, -8(sp)	! block 1
	mv	s1, t0	! block 1
	mv	s2, t1	! block 1
block_2.728:
	li	t0, 0	! block 2
	blt	t0, s2, bge_else.734	
block_3.729:
	mv	t0, s1	! block 3
	jal	zero, bge_cont.735	
bge_else.734:
block_4.730:
	mv	t1, s2	! block 4
	subi	sp, sp, 16	! block 4
	sw	ra, 0(sp)	! block 4
	jal	ra, inner.279	! block 4
	lw	ra, 0(sp)	! block 4
	addi	sp, sp, 16	! block 4
	add	s1, s1, t0	! block 4
	li	t0, 1	! block 4
	sub	s2, s2, t0	! block 4
	j	block_2.728
bge_cont.735:
block_5.731:
	lw	s1, -8(sp)	! block 6
	lw	s2, -4(sp)	! block 6
	ret
_min_caml_start: # main entry point
	subi sp, sp, 4
	sw ra, 0(sp)
#	main program starts
block_0.736:
	li	t0, 1	! block 1
	mv	t1, zero	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	la	tmp, l.552	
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
	la	tmp, l.552	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	li	t0, 3	! block 1
	la	tmp, l.552	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	li	t0, 3	! block 1
	la	tmp, l.552	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	li	t0, 1	! block 1
	la	tmp, l.565	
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
	la	tmp, l.552	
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
	la	tmp, l.567	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	li	t0, 3	! block 1
	la	tmp, l.552	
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
	la	tmp, l.552	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	li	t0, 3	! block 1
	la	tmp, l.552	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	li	t0, 3	! block 1
	la	tmp, l.552	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	li	t0, 3	! block 1
	la	tmp, l.552	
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
	la	tmp, l.552	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	li	t0, 3	! block 1
	la	tmp, l.552	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	li	t0, 3	! block 1
	la	tmp, l.552	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	li	t0, 3	! block 1
	la	tmp, l.552	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	li	t0, 3	! block 1
	la	tmp, l.552	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	li	t0, 3	! block 1
	la	tmp, l.552	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	li	t0, 3	! block 1
	la	tmp, l.552	
	flw	f0, 0(tmp)	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	la	tmp, l.552	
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
	la	tmp, l.552	
	flw	f0, 0(tmp)	! block 1
	mv	t0, zero	! block 1
	subi	sp, sp, 8	! block 1
	sw	ra, 0(sp)	! block 1
	jal	ra, min_caml_create_float_array	! block 1
	lw	ra, 0(sp)	! block 1
	addi	sp, sp, 8	! block 1
	mv	s0, t0	! block 1
	li	t0, 3	! block 1
	la	tmp, l.552	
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
	la	tmp, l.552	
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
	la	tmp, l.552	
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
