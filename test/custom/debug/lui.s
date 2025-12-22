	.data
	.literal8
	.align 2
l.274:	 # 2.000000
	.word	1073741824
	.align 2
l.273:	 # 1.000000
	.word	1065353216
	.text
	.global _min_caml_start
	.align 2
	jal	x0, _min_caml_start
convert_num_to_char.135:
	addi	s0, s0, 48	! line 90
	ret
get_hundreds_and_rest.137:
	li	s2, 100	! line 92
	blt	s0, s2, bge_else.289	! line 92-93
	subi	s0, s0, 100	! line 92
	addi	s1, s1, 1	! line 92
	jal	x0, 	get_hundreds_and_rest.137	! line 92
bge_else.289:
	mv	s2, hp	! line 93
	addi	hp, hp, 8	! line 93
	sw	s0, 4(s2)	! line 93
	sw	s1, 0(s2)	! line 93
	mv	s0, s2	! line 93
	ret
get_tens_and_rest.143:
	li	s2, 10	! line 97
	blt	s0, s2, bge_else.290	! line 97-98
	subi	s0, s0, 10	! line 97
	addi	s1, s1, 1	! line 97
	jal	x0, 	get_tens_and_rest.143	! line 97
bge_else.290:
	mv	s2, hp	! line 98
	addi	hp, hp, 8	! line 98
	sw	s0, 4(s2)	! line 98
	sw	s1, 0(s2)	! line 98
	mv	s0, s2	! line 98
	ret
print_int.129:
	li	s1, 0	! line 95
	mv	tmp, ra	! line 95
	subi	sp, sp, 8	! line 95
	sw	tmp, 4(sp)	! line 95
	jal	ra, get_hundreds_and_rest.137	! line 95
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
	jal	ra, get_tens_and_rest.143	! line 100
	lw	tmp, 4(sp)	! line 100
	addi	sp, sp, 8	! line 100
	mv	ra, tmp	! line 100
	lw	s1, 4(s0)	! line 100-107
	lw	s0, 0(s0)	! line 100-107
	li	s2, 0	! line 101
	lw	t0, 0(sp)	! line 101-106
	sw	s1, 4(sp)	! line 101-106
	blt	s2, t0, bge_else.291	! line 101-106
	blt	s2, s0, bge_else.293	! line 104-106
	jal	x0, bge_cont.294	! line 104-106
bge_else.293:
	mv	tmp, ra	! line 105
	subi	sp, sp, 16	! line 105
	sw	tmp, 12(sp)	! line 105
	jal	ra, convert_num_to_char.135	! line 105
	lw	tmp, 12(sp)	! line 105
	addi	sp, sp, 16	! line 105
	mv	ra, tmp	! line 105
	print_char s0	! line 105
bge_cont.294:
	jal	x0, bge_cont.292	! line 101-106
bge_else.291:
	sw	s0, 8(sp)	! line 102
	mv	tmp, ra	! line 102
	mv	s0, t0	! line 102
	subi	sp, sp, 16	! line 102
	sw	tmp, 12(sp)	! line 102
	jal	ra, convert_num_to_char.135	! line 102
	lw	tmp, 12(sp)	! line 102
	addi	sp, sp, 16	! line 102
	mv	ra, tmp	! line 102
	print_char s0	! line 102
	lw	s0, 8(sp)	! line 103
	mv	tmp, ra	! line 103
	subi	sp, sp, 16	! line 103
	sw	tmp, 12(sp)	! line 103
	jal	ra, convert_num_to_char.135	! line 103
	lw	tmp, 12(sp)	! line 103
	addi	sp, sp, 16	! line 103
	mv	ra, tmp	! line 103
	print_char s0	! line 103
bge_cont.292:
	lw	s0, 4(sp)	! line 107
	mv	tmp, ra	! line 107
	subi	sp, sp, 16	! line 107
	sw	tmp, 12(sp)	! line 107
	jal	ra, convert_num_to_char.135	! line 107
	lw	tmp, 12(sp)	! line 107
	addi	sp, sp, 16	! line 107
	mv	ra, tmp	! line 107
	print_char s0	! line 107
	ret
_min_caml_start: # main entry point
	subi sp, sp, 32
	sw ra, 28(sp)
#	main program starts
	lmi	s0, 1	! line 1
	li	s0, 0	! line 1
	li	tmp, l.273
	flw	f0, 0(tmp)	! line 2
	li	tmp, l.274
	flw	f1, 0(tmp)	! line 3
	fless	s1, f1, f0	! line 4-7
	li	s2, 0	! line 4-7
	bne	s1, s2, beq_else.295	! line 4-7
	mv	tmp, ra	! line 5
	subi	sp, sp, 8	! line 5
	sw	tmp, 4(sp)	! line 5
	jal	ra, print_int.129	! line 5
	lw	tmp, 4(sp)	! line 5
	addi	sp, sp, 8	! line 5
	mv	ra, tmp	! line 5
	jal	x0, beq_cont.296	! line 4-7
beq_else.295:
	li	s0, 0	! line 7
	mv	tmp, ra	! line 7
	subi	sp, sp, 8	! line 7
	sw	tmp, 4(sp)	! line 7
	jal	ra, print_int.129	! line 7
	lw	tmp, 4(sp)	! line 7
	addi	sp, sp, 8	! line 7
	mv	ra, tmp	! line 7
beq_cont.296:
#	main program ends
	lw ra, 28(sp)
	addi sp, sp, 32
	ret
