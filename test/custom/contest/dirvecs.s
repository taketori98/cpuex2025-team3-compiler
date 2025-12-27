	.text
	jal	x0, _min_caml_start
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
l.23:	 # 0.000000
	.word	0
	.text
	.global _min_caml_start
	.align 2
_min_caml_start: # main entry point
	subi sp, sp, 32
	sw ra, 28(sp)
#	main program starts
	li	s0, 0	! line 2
	la	tmp, l.23
	flw	f0, 0(tmp)	! line 2
	mv	tmp, ra	! line 2
	subi	sp, sp, 8	! line 2
	sw	tmp, 0(sp)	! line 2
	jal	ra, min_caml_create_float_array	! line 2
	lw	tmp, 0(sp)	! line 2
	addi	sp, sp, 8	! line 2
	mv	s1, s0	! line 2
	mv	ra, tmp	! line 2
	li	s0, 0	! line 3
	sw	s1, -4(sp)	! line 3
	mv	tmp, ra	! line 3
	subi	sp, sp, 8	! line 3
	sw	tmp, 0(sp)	! line 3
	jal	ra, min_caml_create_array	! line 3
	lw	tmp, 0(sp)	! line 3
	addi	sp, sp, 8	! line 3
	mv	ra, tmp	! line 3
	li	s1, 0	! line 4
	mv	s2, hp	! line 4
	addi	hp, hp, 8	! line 4
	sw	s0, 4(s2)	! line 4
	lw	s0, -4(sp)	! line 4
	sw	s0, 0(s2)	! line 4
	mv	s0, s2	! line 4
	mv	tmp, ra	! line 4
	mv	t5, s1	! line 4
	mv	s1, s0	! line 4
	mv	s0, t5	! line 4
	subi	sp, sp, 8	! line 4
	sw	tmp, 0(sp)	! line 4
	jal	ra, min_caml_create_array	! line 4
	lw	tmp, 0(sp)	! line 4
	addi	sp, sp, 8	! line 4
	mv	s1, s0	! line 4
	mv	ra, tmp	! line 4
	li	s0, 5	! line 5
	mv	tmp, ra	! line 2-5
	subi	sp, sp, 8	! line 2-5
	sw	tmp, 0(sp)	! line 2-5
	jal	ra, min_caml_create_array	! line 2-5
	lw	tmp, 0(sp)	! line 2-5
	addi	sp, sp, 8	! line 2-5
	mv	ra, tmp	! line 2-5
	lw	s1, 4(s0)	! line 7
	sw	s1, 0(s0)	! line 7
#	main program ends
	lw ra, 28(sp)
	addi sp, sp, 32
	ret
