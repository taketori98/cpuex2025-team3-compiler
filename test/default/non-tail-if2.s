	.text
	jal	x0, _min_caml_start
	.text
	.global _min_caml_start
	.align 2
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
convert_num_to_char.157:
	addi	s0, s0, 48	! line 90
	ret
get_hundreds_and_rest.159:
	li	s2, 100	! line 92
	blt	s0, s2, bge_else.311	! line 92-93
	subi	s0, s0, 100	! line 92
	addi	s1, s1, 1	! line 92
	jal	x0, 	get_hundreds_and_rest.159	! line 92
bge_else.311:
	mv	s2, hp	! line 93
	addi	hp, hp, 8	! line 93
	sw	s0, 4(s2)	! line 93
	sw	s1, 0(s2)	! line 93
	mv	s0, s2	! line 93
	ret
get_tens_and_rest.165:
	li	s2, 10	! line 97
	blt	s0, s2, bge_else.312	! line 97-98
	subi	s0, s0, 10	! line 97
	addi	s1, s1, 1	! line 97
	jal	x0, 	get_tens_and_rest.165	! line 97
bge_else.312:
	mv	s2, hp	! line 98
	addi	hp, hp, 8	! line 98
	sw	s0, 4(s2)	! line 98
	sw	s1, 0(s2)	! line 98
	mv	s0, s2	! line 98
	ret
print_int.140:
	li	s1, 0	! line 95
	mv	tmp, ra	! line 95
	subi	sp, sp, 8	! line 95
	sw	tmp, 4(sp)	! line 95
	jal	ra, get_hundreds_and_rest.159	! line 95
	lw	tmp, 4(sp)	! line 95
	addi	sp, sp, 8	! line 95
	mv	ra, tmp	! line 95
	lw	s1, 4(s0)	! line 95-107
	lw	s0, 0(s0)	! line 95-107
	li	s2, 0	! line 100
	sw	s0, 0(sp)	! line 100
	mv	tmp, ra	! line 100
	mv	s0, s1	! line 100
	mv	s1, s2	! line 100
	subi	sp, sp, 8	! line 100
	sw	tmp, 4(sp)	! line 100
	jal	ra, get_tens_and_rest.165	! line 100
	lw	tmp, 4(sp)	! line 100
	addi	sp, sp, 8	! line 100
	mv	ra, tmp	! line 100
	lw	s1, 4(s0)	! line 100-107
	lw	s0, 0(s0)	! line 100-107
	li	s2, 0	! line 101
	lw	t0, 0(sp)	! line 101-106
	sw	s1, 4(sp)	! line 101-106
	blt	s2, t0, bge_else.313	! line 101-106
	blt	s2, s0, bge_else.315	! line 104-106
	jal	x0, bge_cont.316	! line 104-106
bge_else.315:
	mv	tmp, ra	! line 105
	subi	sp, sp, 16	! line 105
	sw	tmp, 12(sp)	! line 105
	jal	ra, convert_num_to_char.157	! line 105
	lw	tmp, 12(sp)	! line 105
	addi	sp, sp, 16	! line 105
	mv	ra, tmp	! line 105
	print_char s0	! line 105
bge_cont.316:
	jal	x0, bge_cont.314	! line 101-106
bge_else.313:
	sw	s0, 8(sp)	! line 102
	mv	tmp, ra	! line 102
	mv	s0, t0	! line 102
	subi	sp, sp, 16	! line 102
	sw	tmp, 12(sp)	! line 102
	jal	ra, convert_num_to_char.157	! line 102
	lw	tmp, 12(sp)	! line 102
	addi	sp, sp, 16	! line 102
	mv	ra, tmp	! line 102
	print_char s0	! line 102
	lw	s0, 8(sp)	! line 103
	mv	tmp, ra	! line 103
	subi	sp, sp, 16	! line 103
	sw	tmp, 12(sp)	! line 103
	jal	ra, convert_num_to_char.157	! line 103
	lw	tmp, 12(sp)	! line 103
	addi	sp, sp, 16	! line 103
	mv	ra, tmp	! line 103
	print_char s0	! line 103
bge_cont.314:
	lw	s0, 4(sp)	! line 107
	mv	tmp, ra	! line 107
	subi	sp, sp, 16	! line 107
	sw	tmp, 12(sp)	! line 107
	jal	ra, convert_num_to_char.157	! line 107
	lw	tmp, 12(sp)	! line 107
	addi	sp, sp, 16	! line 107
	mv	ra, tmp	! line 107
	print_char s0	! line 107
	ret
f.142:
	li	s0, 57	! line 1
	lmi	s0, 12	! line 1
	ret
_min_caml_start: # main entry point
	subi sp, sp, 32
	sw ra, 28(sp)
#	main program starts
	li	s0, 10	! line 2
	li	s1, 3	! line 2
	mv	tmp, ra	! line 2
	subi	sp, sp, 8	! line 2
	sw	tmp, 4(sp)	! line 2
	jal	ra, min_caml_create_array	! line 2
	lw	tmp, 4(sp)	! line 2
	addi	sp, sp, 8	! line 2
	mv	ra, tmp	! line 2
	li	s1, 306	! line 3
	lmi	s1, 66	! line 3
	lw	s2, 0(s0)	! line 4
	li	t0, 3	! line 4
	bne	s2, t0, beq_else.317	! line 4
	sw	s1, 0(sp)	! line 4
	sw	s0, 4(sp)	! line 4
	mv	tmp, ra	! line 4
	subi	sp, sp, 16	! line 4
	sw	tmp, 12(sp)	! line 4
	jal	ra, f.142	! line 4
	lw	tmp, 12(sp)	! line 4
	addi	sp, sp, 16	! line 4
	mv	ra, tmp	! line 4
	lw	s1, 4(sp)	! line 4
	lw	s1, 4(s1)	! line 4
	add	s0, s0, s1	! line 4
	lw	s1, 0(sp)	! line 4
	add	s0, s0, s1	! line 4
	jal	x0, beq_cont.318	! line 4
beq_else.317:
	li	s0, 7	! line 4
beq_cont.318:
	mv	tmp, ra	! line 4
	subi	sp, sp, 16	! line 4
	sw	tmp, 12(sp)	! line 4
	jal	ra, print_int.140	! line 4
	lw	tmp, 12(sp)	! line 4
	addi	sp, sp, 16	! line 4
	mv	ra, tmp	! line 4
#	main program ends
	lw ra, 28(sp)
	addi sp, sp, 32
	ret
