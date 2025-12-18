	.text
	.global _min_caml_start
	.align 2
	jal	x0, _min_caml_start
convert_num_to_char.154:
	addi	s0, s0, 48	! line 90
	ret
get_hundreds_and_rest.156:
	li	s2, 100	! line 92
	blt	s0, s2, bge_else.316	! line 92-93
	subi	s0, s0, 100	! line 92
	addi	s1, s1, 1	! line 92
	jal	x0, 	get_hundreds_and_rest.156	! line 92
bge_else.316:
	mv	s2, hp	! line 93
	addi	hp, hp, 8	! line 93
	sw	s0, 4(s2)	! line 93
	sw	s1, 0(s2)	! line 93
	mv	s0, s2	! line 93
	ret
get_tens_and_rest.162:
	li	s2, 10	! line 97
	blt	s0, s2, bge_else.317	! line 97-98
	subi	s0, s0, 10	! line 97
	addi	s1, s1, 1	! line 97
	jal	x0, 	get_tens_and_rest.162	! line 97
bge_else.317:
	mv	s2, hp	! line 98
	addi	hp, hp, 8	! line 98
	sw	s0, 4(s2)	! line 98
	sw	s1, 0(s2)	! line 98
	mv	s0, s2	! line 98
	ret
print_int.134:
	li	s1, 0	! line 95
	mv	tmp, ra	! line 95
	sw	tmp, 4(sp)	! line 95
	addi	sp, sp, 8	! line 95
	jal	ra, get_hundreds_and_rest.156	! line 95
	subi	sp, sp, 8	! line 95
	lw	tmp, 4(sp)	! line 95
	mv	ra, tmp	! line 95
	lw	s1, 4(s0)	! line 95-107
	lw	s0, 0(s0)	! line 95-107
	li	s2, 0	! line 100
	sw	s0, 0(sp)	! line 100
	mv	tmp, ra	! line 100
	mv	s0, s1	! line 100
	mv	s1, s2	! line 100
	sw	tmp, 4(sp)	! line 100
	addi	sp, sp, 8	! line 100
	jal	ra, get_tens_and_rest.162	! line 100
	subi	sp, sp, 8	! line 100
	lw	tmp, 4(sp)	! line 100
	mv	ra, tmp	! line 100
	lw	s1, 4(s0)	! line 100-107
	lw	s0, 0(s0)	! line 100-107
	li	s2, 0	! line 101
	lw	t0, 0(sp)	! line 101-106
	sw	s1, 4(sp)	! line 101-106
	blt	s2, t0, bge_else.318	! line 101-106
	blt	s2, s0, bge_else.320	! line 104-106
	jal	x0, bge_cont.321	! line 104-106
bge_else.320:
	mv	tmp, ra	! line 105
	sw	tmp, 12(sp)	! line 105
	addi	sp, sp, 16	! line 105
	jal	ra, convert_num_to_char.154	! line 105
	subi	sp, sp, 16	! line 105
	lw	tmp, 12(sp)	! line 105
	mv	ra, tmp	! line 105
	print_char s0	! line 105
bge_cont.321:
	jal	x0, bge_cont.319	! line 101-106
bge_else.318:
	sw	s0, 8(sp)	! line 102
	mv	tmp, ra	! line 102
	mv	s0, t0	! line 102
	sw	tmp, 12(sp)	! line 102
	addi	sp, sp, 16	! line 102
	jal	ra, convert_num_to_char.154	! line 102
	subi	sp, sp, 16	! line 102
	lw	tmp, 12(sp)	! line 102
	mv	ra, tmp	! line 102
	print_char s0	! line 102
	lw	s0, 8(sp)	! line 103
	mv	tmp, ra	! line 103
	sw	tmp, 12(sp)	! line 103
	addi	sp, sp, 16	! line 103
	jal	ra, convert_num_to_char.154	! line 103
	subi	sp, sp, 16	! line 103
	lw	tmp, 12(sp)	! line 103
	mv	ra, tmp	! line 103
	print_char s0	! line 103
bge_cont.319:
	lw	s0, 4(sp)	! line 107
	mv	tmp, ra	! line 107
	sw	tmp, 12(sp)	! line 107
	addi	sp, sp, 16	! line 107
	jal	ra, convert_num_to_char.154	! line 107
	subi	sp, sp, 16	! line 107
	lw	tmp, 12(sp)	! line 107
	mv	ra, tmp	! line 107
	print_char s0	! line 107
	ret
composed.151:
	lw	s1, 8(t7)	! line 0
	lw	t7, 4(t7)	! line 0
	sw	s1, 0(sp)	! line 2
	mv	tmp, ra	! line 2
	sw	tmp, 4(sp)	! line 2
	addi	sp, sp, 8	! line 2
	lw	tmp, 0(t7)	! line 2
	jalr	ra, tmp, 0	! line 2
	subi	sp, sp, 8	! line 2
	lw	tmp, 4(sp)	! line 2
	mv	ra, tmp	! line 2
	lw	t7, 0(sp)	! line 2
	lw	t6, 0(t7)	! line 2
	jalr	x0, t6, 0	! line 2
compose.136:
	mv	s2, hp	! line 2-3
	addi	hp, hp, 16	! line 2-3
	li	t0, composed.151
	sw	t0, 0(s2)	! line 2-3
	sw	s1, 8(s2)	! line 2-3
	sw	s0, 4(s2)	! line 2-3
	mv	s0, s2	! line 3
	ret
dbl.139:
	add	s0, s0, s0	! line 4
	ret
inc.141:
	addi	s0, s0, 1	! line 5
	ret
dec.143:
	subi	s0, s0, 1	! line 6
	ret
_min_caml_start: # main entry point
	addi sp, sp, -32
	sw ra, 28(sp)
#	main program starts
	mv	s0, hp	! line 2-108
	addi	hp, hp, 8	! line 2-108
	li	s1, dbl.139
	sw	s1, 0(s0)	! line 2-108
	mv	s1, hp	! line 5-8
	addi	hp, hp, 8	! line 5-8
	li	s2, inc.141
	sw	s2, 0(s1)	! line 5-8
	mv	s2, hp	! line 6-8
	addi	hp, hp, 8	! line 6-8
	li	t0, dec.143
	sw	t0, 0(s2)	! line 6-8
	sw	s1, 0(sp)	! line 7
	mv	tmp, ra	! line 7
	mv	s1, s2	! line 7
	sw	tmp, 4(sp)	! line 7
	addi	sp, sp, 8	! line 7
	jal	ra, compose.136	! line 7
	subi	sp, sp, 8	! line 7
	lw	tmp, 4(sp)	! line 7
	mv	s1, s0	! line 7
	mv	ra, tmp	! line 7
	lw	s0, 0(sp)	! line 7
	mv	tmp, ra	! line 7
	sw	tmp, 4(sp)	! line 7
	addi	sp, sp, 8	! line 7
	jal	ra, compose.136	! line 7
	subi	sp, sp, 8	! line 7
	lw	tmp, 4(sp)	! line 7
	mv	t7, s0	! line 7
	mv	ra, tmp	! line 7
	li	s0, 123	! line 8
	mv	tmp, ra	! line 8
	sw	tmp, 4(sp)	! line 8
	addi	sp, sp, 8	! line 8
	lw	tmp, 0(t7)	! line 8
	jalr	ra, tmp, 0	! line 8
	subi	sp, sp, 8	! line 8
	lw	tmp, 4(sp)	! line 8
	mv	ra, tmp	! line 8
	mv	tmp, ra	! line 8
	sw	tmp, 4(sp)	! line 8
	addi	sp, sp, 8	! line 8
	jal	ra, print_int.134	! line 8
	subi	sp, sp, 8	! line 8
	lw	tmp, 4(sp)	! line 8
	mv	ra, tmp	! line 8
#	main program ends
	lw ra, 28(sp)
	addi sp, sp, 32
	ret
