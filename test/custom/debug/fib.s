	.text
	jal	x0, _min_caml_start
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
l.514:	 # 1000000000.000000
	.word	1315859240
	.align 2
l.512:	 # 255.000000
	.word	1132396544
	.align 2
l.499:	 # 0.000000
	.word	0
	.text
	.global _min_caml_start
	.align 2
convert_num_to_char.367:
	addi	t0, t0, 48	! line 78
	ret
rest.369:
	li	t3, 10	! line 80
	blt	t1, t3, bge_else.544	! line 80-84
	addi	t0, t0, 1	! line 80
	subi	t1, t1, 10	! line 80
	jal	x0, 	rest.369	! line 80
bge_else.544:
	li	t3, 0	! line 82-83
	sw	t1, -4(sp)	! line 82-83
	bne	t2, t3, beq_else.545	! line 82-83
	blt	t3, t0, bge_else.547	! line 83
	jal	x0, bge_cont.548	! line 83
bge_else.547:
	mv	tmp, ra	! line 83
	subi	sp, sp, 8	! line 83
	sw	tmp, 0(sp)	! line 83
	jal	ra, convert_num_to_char.367	! line 83
	lw	tmp, 0(sp)	! line 83
	addi	sp, sp, 8	! line 83
	mv	ra, tmp	! line 83
	print_char t0	! line 83
bge_cont.548:
	jal	x0, beq_cont.546	! line 82-83
beq_else.545:
	mv	tmp, ra	! line 82
	subi	sp, sp, 8	! line 82
	sw	tmp, 0(sp)	! line 82
	jal	ra, convert_num_to_char.367	! line 82
	lw	tmp, 0(sp)	! line 82
	addi	sp, sp, 8	! line 82
	mv	ra, tmp	! line 82
	print_char t0	! line 82
beq_cont.546:
	lw	t0, -4(sp)	! line 84
	mv	tmp, ra	! line 84
	subi	sp, sp, 8	! line 84
	sw	tmp, 0(sp)	! line 84
	jal	ra, convert_num_to_char.367	! line 84
	lw	tmp, 0(sp)	! line 84
	addi	sp, sp, 8	! line 84
	mv	ra, tmp	! line 84
	print_char t0	! line 84
	ret
hundred.373:
	li	t3, 100	! line 87
	blt	t1, t3, bge_else.549	! line 87-90
	li	t2, 1	! line 87
	addi	t0, t0, 1	! line 87
	subi	t1, t1, 100	! line 87
	jal	x0, 	hundred.373	! line 87
bge_else.549:
	li	t3, 0	! line 89
	sw	t2, -4(sp)	! line 89
	sw	t1, -8(sp)	! line 89
	blt	t3, t0, bge_else.550	! line 89
	jal	x0, bge_cont.551	! line 89
bge_else.550:
	mv	tmp, ra	! line 89
	subi	sp, sp, 16	! line 89
	sw	tmp, 0(sp)	! line 89
	jal	ra, convert_num_to_char.367	! line 89
	lw	tmp, 0(sp)	! line 89
	addi	sp, sp, 16	! line 89
	mv	ra, tmp	! line 89
	print_char t0	! line 89
bge_cont.551:
	li	t0, 0	! line 90
	lw	t1, -8(sp)	! line 90
	lw	t2, -4(sp)	! line 90
	jal	x0, 	rest.369	! line 90
print_int.229:
	li	t2, 0	! line 91
	mv	t1, t0	! line 91
	mv	t0, t2	! line 91
	jal	x0, 	hundred.373	! line 91
fib.261:
	li	t1, 1	! line 2
	blt	t1, t0, bge_else.552	! line 2-3
	ret
bge_else.552:
	subi	t1, t0, 1	! line 3
	sw	t0, -4(sp)	! line 3
	mv	tmp, ra	! line 3
	mv	t0, t1	! line 3
	subi	sp, sp, 8	! line 3
	sw	tmp, 0(sp)	! line 3
	jal	ra, fib.261	! line 3
	lw	tmp, 0(sp)	! line 3
	addi	sp, sp, 8	! line 3
	mv	ra, tmp	! line 3
	lw	t1, -4(sp)	! line 3
	subi	t1, t1, 2	! line 3
	sw	t0, -8(sp)	! line 3
	mv	tmp, ra	! line 3
	mv	t0, t1	! line 3
	subi	sp, sp, 16	! line 3
	sw	tmp, 0(sp)	! line 3
	jal	ra, fib.261	! line 3
	lw	tmp, 0(sp)	! line 3
	addi	sp, sp, 16	! line 3
	mv	ra, tmp	! line 3
	lw	t1, -8(sp)	! line 3
	add	t0, t1, t0	! line 3
	ret
_min_caml_start: # main entry point
	subi sp, sp, 32
	sw ra, 28(sp)
#	main program starts
	li	t0, 1	! line 6
	li	t1, 0	! line 6
	mv	tmp, ra	! line 6
	subi	sp, sp, 8	! line 6
	sw	tmp, 0(sp)	! line 6
	jal	ra, min_caml_create_array	! line 6
	lw	tmp, 0(sp)	! line 6
	addi	sp, sp, 8	! line 6
	mv	ra, tmp	! line 6
	li	t0, 0	! line 11
	la	tmp, l.499
	flw	f0, 0(tmp)	! line 11
	mv	tmp, ra	! line 11
	subi	sp, sp, 8	! line 11
	sw	tmp, 0(sp)	! line 11
	jal	ra, min_caml_create_float_array	! line 11
	lw	tmp, 0(sp)	! line 11
	addi	sp, sp, 8	! line 11
	mv	ra, tmp	! line 11
	li	t1, 60	! line 12
	li	t2, 0	! line 12
	mv	t3, hp	! line 12
	addi	hp, hp, 48	! line 12
	sw	t0, 40(t3)	! line 12
	sw	t0, 36(t3)	! line 12
	sw	t0, 32(t3)	! line 12
	sw	t0, 28(t3)	! line 12
	sw	t2, 24(t3)	! line 12
	sw	t0, 20(t3)	! line 12
	sw	t0, 16(t3)	! line 12
	sw	t2, 12(t3)	! line 12
	sw	t2, 8(t3)	! line 12
	sw	t2, 4(t3)	! line 12
	sw	t2, 0(t3)	! line 12
	mv	t0, t3	! line 12
	mv	tmp, ra	! line 11-12
	mv	t5, t1	! line 11-12
	mv	t1, t0	! line 11-12
	mv	t0, t5	! line 11-12
	subi	sp, sp, 8	! line 11-12
	sw	tmp, 0(sp)	! line 11-12
	jal	ra, min_caml_create_array	! line 11-12
	lw	tmp, 0(sp)	! line 11-12
	addi	sp, sp, 8	! line 11-12
	mv	ra, tmp	! line 11-12
	li	t0, 3	! line 16
	la	tmp, l.499
	flw	f0, 0(tmp)	! line 16
	mv	tmp, ra	! line 16
	subi	sp, sp, 8	! line 16
	sw	tmp, 0(sp)	! line 16
	jal	ra, min_caml_create_float_array	! line 16
	lw	tmp, 0(sp)	! line 16
	addi	sp, sp, 8	! line 16
	mv	ra, tmp	! line 16
	li	t0, 3	! line 19
	la	tmp, l.499
	flw	f0, 0(tmp)	! line 19
	mv	tmp, ra	! line 19
	subi	sp, sp, 8	! line 19
	sw	tmp, 0(sp)	! line 19
	jal	ra, min_caml_create_float_array	! line 19
	lw	tmp, 0(sp)	! line 19
	addi	sp, sp, 8	! line 19
	mv	ra, tmp	! line 19
	li	t0, 3	! line 22
	la	tmp, l.499
	flw	f0, 0(tmp)	! line 22
	mv	tmp, ra	! line 22
	subi	sp, sp, 8	! line 22
	sw	tmp, 0(sp)	! line 22
	jal	ra, min_caml_create_float_array	! line 22
	lw	tmp, 0(sp)	! line 22
	addi	sp, sp, 8	! line 22
	mv	ra, tmp	! line 22
	li	t0, 1	! line 25
	la	tmp, l.512
	flw	f0, 0(tmp)	! line 25
	mv	tmp, ra	! line 25
	subi	sp, sp, 8	! line 25
	sw	tmp, 0(sp)	! line 25
	jal	ra, min_caml_create_float_array	! line 25
	lw	tmp, 0(sp)	! line 25
	addi	sp, sp, 8	! line 25
	mv	ra, tmp	! line 25
	li	t0, 50	! line 28
	li	t1, 1	! line 28
	li	t2, -1	! line 28
	sw	t0, -4(sp)	! line 28
	mv	tmp, ra	! line 28
	mv	t0, t1	! line 28
	mv	t1, t2	! line 28
	subi	sp, sp, 8	! line 28
	sw	tmp, 0(sp)	! line 28
	jal	ra, min_caml_create_array	! line 28
	lw	tmp, 0(sp)	! line 28
	addi	sp, sp, 8	! line 28
	mv	t1, t0	! line 28
	mv	ra, tmp	! line 28
	lw	t0, -4(sp)	! line 28
	mv	tmp, ra	! line 28
	subi	sp, sp, 8	! line 28
	sw	tmp, 0(sp)	! line 28
	jal	ra, min_caml_create_array	! line 28
	lw	tmp, 0(sp)	! line 28
	addi	sp, sp, 8	! line 28
	mv	ra, tmp	! line 28
	li	t1, 1	! line 31
	lw	t0, 0(t0)	! line 31
	sw	t1, -8(sp)	! line 31
	mv	tmp, ra	! line 31
	mv	t5, t1	! line 31
	mv	t1, t0	! line 31
	mv	t0, t5	! line 31
	subi	sp, sp, 16	! line 31
	sw	tmp, 0(sp)	! line 31
	jal	ra, min_caml_create_array	! line 31
	lw	tmp, 0(sp)	! line 31
	addi	sp, sp, 16	! line 31
	mv	t1, t0	! line 31
	mv	ra, tmp	! line 31
	lw	t0, -8(sp)	! line 31
	mv	tmp, ra	! line 31
	subi	sp, sp, 16	! line 31
	sw	tmp, 0(sp)	! line 31
	jal	ra, min_caml_create_array	! line 31
	lw	tmp, 0(sp)	! line 31
	addi	sp, sp, 16	! line 31
	mv	ra, tmp	! line 31
	li	t0, 1	! line 36
	la	tmp, l.499
	flw	f0, 0(tmp)	! line 36
	mv	tmp, ra	! line 36
	subi	sp, sp, 16	! line 36
	sw	tmp, 0(sp)	! line 36
	jal	ra, min_caml_create_float_array	! line 36
	lw	tmp, 0(sp)	! line 36
	addi	sp, sp, 16	! line 36
	mv	ra, tmp	! line 36
	li	t0, 1	! line 39
	li	t1, 0	! line 39
	mv	tmp, ra	! line 39
	subi	sp, sp, 16	! line 39
	sw	tmp, 0(sp)	! line 39
	jal	ra, min_caml_create_array	! line 39
	lw	tmp, 0(sp)	! line 39
	addi	sp, sp, 16	! line 39
	mv	ra, tmp	! line 39
	li	t0, 1	! line 42
	la	tmp, l.514
	flw	f0, 0(tmp)	! line 42
	mv	tmp, ra	! line 42
	subi	sp, sp, 16	! line 42
	sw	tmp, 0(sp)	! line 42
	jal	ra, min_caml_create_float_array	! line 42
	lw	tmp, 0(sp)	! line 42
	addi	sp, sp, 16	! line 42
	mv	ra, tmp	! line 42
	li	t0, 3	! line 45
	la	tmp, l.499
	flw	f0, 0(tmp)	! line 45
	mv	tmp, ra	! line 45
	subi	sp, sp, 16	! line 45
	sw	tmp, 0(sp)	! line 45
	jal	ra, min_caml_create_float_array	! line 45
	lw	tmp, 0(sp)	! line 45
	addi	sp, sp, 16	! line 45
	mv	ra, tmp	! line 45
	li	t0, 1	! line 48
	li	t1, 0	! line 48
	mv	tmp, ra	! line 48
	subi	sp, sp, 16	! line 48
	sw	tmp, 0(sp)	! line 48
	jal	ra, min_caml_create_array	! line 48
	lw	tmp, 0(sp)	! line 48
	addi	sp, sp, 16	! line 48
	mv	ra, tmp	! line 48
	li	t0, 3	! line 51
	la	tmp, l.499
	flw	f0, 0(tmp)	! line 51
	mv	tmp, ra	! line 51
	subi	sp, sp, 16	! line 51
	sw	tmp, 0(sp)	! line 51
	jal	ra, min_caml_create_float_array	! line 51
	lw	tmp, 0(sp)	! line 51
	addi	sp, sp, 16	! line 51
	mv	ra, tmp	! line 51
	li	t0, 3	! line 54
	la	tmp, l.499
	flw	f0, 0(tmp)	! line 54
	mv	tmp, ra	! line 54
	subi	sp, sp, 16	! line 54
	sw	tmp, 0(sp)	! line 54
	jal	ra, min_caml_create_float_array	! line 54
	lw	tmp, 0(sp)	! line 54
	addi	sp, sp, 16	! line 54
	mv	ra, tmp	! line 54
	li	t0, 3	! line 58
	la	tmp, l.499
	flw	f0, 0(tmp)	! line 58
	mv	tmp, ra	! line 58
	subi	sp, sp, 16	! line 58
	sw	tmp, 0(sp)	! line 58
	jal	ra, min_caml_create_float_array	! line 58
	lw	tmp, 0(sp)	! line 58
	addi	sp, sp, 16	! line 58
	mv	ra, tmp	! line 58
	li	t0, 3	! line 61
	la	tmp, l.499
	flw	f0, 0(tmp)	! line 61
	mv	tmp, ra	! line 61
	subi	sp, sp, 16	! line 61
	sw	tmp, 0(sp)	! line 61
	jal	ra, min_caml_create_float_array	! line 61
	lw	tmp, 0(sp)	! line 61
	addi	sp, sp, 16	! line 61
	mv	ra, tmp	! line 61
	li	t0, 2	! line 65
	li	t1, 0	! line 65
	mv	tmp, ra	! line 65
	subi	sp, sp, 16	! line 65
	sw	tmp, 0(sp)	! line 65
	jal	ra, min_caml_create_array	! line 65
	lw	tmp, 0(sp)	! line 65
	addi	sp, sp, 16	! line 65
	mv	ra, tmp	! line 65
	li	t0, 2	! line 68
	li	t1, 0	! line 68
	mv	tmp, ra	! line 68
	subi	sp, sp, 16	! line 68
	sw	tmp, 0(sp)	! line 68
	jal	ra, min_caml_create_array	! line 68
	lw	tmp, 0(sp)	! line 68
	addi	sp, sp, 16	! line 68
	mv	ra, tmp	! line 68
	li	t0, 1	! line 71
	la	tmp, l.499
	flw	f0, 0(tmp)	! line 71
	mv	tmp, ra	! line 71
	subi	sp, sp, 16	! line 71
	sw	tmp, 0(sp)	! line 71
	jal	ra, min_caml_create_float_array	! line 71
	lw	tmp, 0(sp)	! line 71
	addi	sp, sp, 16	! line 71
	mv	ra, tmp	! line 71
	li	t0, 3	! line 75
	la	tmp, l.499
	flw	f0, 0(tmp)	! line 75
	mv	tmp, ra	! line 75
	subi	sp, sp, 16	! line 75
	sw	tmp, 0(sp)	! line 75
	jal	ra, min_caml_create_float_array	! line 75
	lw	tmp, 0(sp)	! line 75
	addi	sp, sp, 16	! line 75
	mv	ra, tmp	! line 75
	li	t0, 3	! line 78
	la	tmp, l.499
	flw	f0, 0(tmp)	! line 78
	mv	tmp, ra	! line 78
	subi	sp, sp, 16	! line 78
	sw	tmp, 0(sp)	! line 78
	jal	ra, min_caml_create_float_array	! line 78
	lw	tmp, 0(sp)	! line 78
	addi	sp, sp, 16	! line 78
	mv	ra, tmp	! line 78
	li	t0, 3	! line 82
	la	tmp, l.499
	flw	f0, 0(tmp)	! line 82
	mv	tmp, ra	! line 82
	subi	sp, sp, 16	! line 82
	sw	tmp, 0(sp)	! line 82
	jal	ra, min_caml_create_float_array	! line 82
	lw	tmp, 0(sp)	! line 82
	addi	sp, sp, 16	! line 82
	mv	ra, tmp	! line 82
	li	t0, 3	! line 84
	la	tmp, l.499
	flw	f0, 0(tmp)	! line 84
	mv	tmp, ra	! line 84
	subi	sp, sp, 16	! line 84
	sw	tmp, 0(sp)	! line 84
	jal	ra, min_caml_create_float_array	! line 84
	lw	tmp, 0(sp)	! line 84
	addi	sp, sp, 16	! line 84
	mv	ra, tmp	! line 84
	li	t0, 3	! line 86
	la	tmp, l.499
	flw	f0, 0(tmp)	! line 86
	mv	tmp, ra	! line 86
	subi	sp, sp, 16	! line 86
	sw	tmp, 0(sp)	! line 86
	jal	ra, min_caml_create_float_array	! line 86
	lw	tmp, 0(sp)	! line 86
	addi	sp, sp, 16	! line 86
	mv	ra, tmp	! line 86
	li	t0, 3	! line 90
	la	tmp, l.499
	flw	f0, 0(tmp)	! line 90
	mv	tmp, ra	! line 90
	subi	sp, sp, 16	! line 90
	sw	tmp, 0(sp)	! line 90
	jal	ra, min_caml_create_float_array	! line 90
	lw	tmp, 0(sp)	! line 90
	addi	sp, sp, 16	! line 90
	mv	ra, tmp	! line 90
	li	t0, 0	! line 95
	la	tmp, l.499
	flw	f0, 0(tmp)	! line 95
	mv	tmp, ra	! line 95
	subi	sp, sp, 16	! line 95
	sw	tmp, 0(sp)	! line 95
	jal	ra, min_caml_create_float_array	! line 95
	lw	tmp, 0(sp)	! line 95
	addi	sp, sp, 16	! line 95
	mv	t1, t0	! line 95
	mv	ra, tmp	! line 95
	li	t0, 0	! line 96
	sw	t1, -12(sp)	! line 96
	mv	tmp, ra	! line 96
	subi	sp, sp, 16	! line 96
	sw	tmp, 0(sp)	! line 96
	jal	ra, min_caml_create_array	! line 96
	lw	tmp, 0(sp)	! line 96
	addi	sp, sp, 16	! line 96
	mv	ra, tmp	! line 96
	li	t1, 0	! line 97
	mv	t2, hp	! line 97
	addi	hp, hp, 8	! line 97
	sw	t0, 4(t2)	! line 97
	lw	t0, -12(sp)	! line 97
	sw	t0, 0(t2)	! line 97
	mv	t0, t2	! line 97
	mv	tmp, ra	! line 97
	mv	t5, t1	! line 97
	mv	t1, t0	! line 97
	mv	t0, t5	! line 97
	subi	sp, sp, 16	! line 97
	sw	tmp, 0(sp)	! line 97
	jal	ra, min_caml_create_array	! line 97
	lw	tmp, 0(sp)	! line 97
	addi	sp, sp, 16	! line 97
	mv	t1, t0	! line 97
	mv	ra, tmp	! line 97
	li	t0, 5	! line 98
	mv	tmp, ra	! line 95-98
	subi	sp, sp, 16	! line 95-98
	sw	tmp, 0(sp)	! line 95-98
	jal	ra, min_caml_create_array	! line 95-98
	lw	tmp, 0(sp)	! line 95-98
	addi	sp, sp, 16	! line 95-98
	mv	ra, tmp	! line 95-98
	li	t0, 0	! line 103
	la	tmp, l.499
	flw	f0, 0(tmp)	! line 103
	mv	tmp, ra	! line 103
	subi	sp, sp, 16	! line 103
	sw	tmp, 0(sp)	! line 103
	jal	ra, min_caml_create_float_array	! line 103
	lw	tmp, 0(sp)	! line 103
	addi	sp, sp, 16	! line 103
	mv	ra, tmp	! line 103
	li	t1, 3	! line 104
	la	tmp, l.499
	flw	f0, 0(tmp)	! line 104
	sw	t0, -16(sp)	! line 104
	mv	tmp, ra	! line 104
	mv	t0, t1	! line 104
	subi	sp, sp, 24	! line 104
	sw	tmp, 0(sp)	! line 104
	jal	ra, min_caml_create_float_array	! line 104
	lw	tmp, 0(sp)	! line 104
	addi	sp, sp, 24	! line 104
	mv	ra, tmp	! line 104
	li	t0, 60	! line 105
	lw	t1, -16(sp)	! line 105
	mv	tmp, ra	! line 105
	subi	sp, sp, 24	! line 105
	sw	tmp, 0(sp)	! line 105
	jal	ra, min_caml_create_array	! line 105
	lw	tmp, 0(sp)	! line 105
	addi	sp, sp, 24	! line 105
	mv	ra, tmp	! line 105
	li	t0, 0	! line 111
	la	tmp, l.499
	flw	f0, 0(tmp)	! line 111
	mv	tmp, ra	! line 111
	subi	sp, sp, 24	! line 111
	sw	tmp, 0(sp)	! line 111
	jal	ra, min_caml_create_float_array	! line 111
	lw	tmp, 0(sp)	! line 111
	addi	sp, sp, 24	! line 111
	mv	t1, t0	! line 111
	mv	ra, tmp	! line 111
	li	t0, 0	! line 112
	sw	t1, -20(sp)	! line 112
	mv	tmp, ra	! line 112
	subi	sp, sp, 24	! line 112
	sw	tmp, 0(sp)	! line 112
	jal	ra, min_caml_create_array	! line 112
	lw	tmp, 0(sp)	! line 112
	addi	sp, sp, 24	! line 112
	mv	ra, tmp	! line 112
	mv	t1, hp	! line 113
	addi	hp, hp, 8	! line 113
	sw	t0, 4(t1)	! line 113
	lw	t0, -20(sp)	! line 113
	sw	t0, 0(t1)	! line 113
	mv	t0, t1	! line 113
	li	t1, 180	! line 114
	li	t2, 0	! line 114
	la	tmp, l.499
	flw	f0, 0(tmp)	! line 114
	mv	t3, hp	! line 114
	addi	hp, hp, 16	! line 114
	fsw	f0, 8(t3)	! line 114
	sw	t0, 4(t3)	! line 114
	sw	t2, 0(t3)	! line 114
	mv	t0, t3	! line 114
	mv	tmp, ra	! line 111-114
	mv	t5, t1	! line 111-114
	mv	t1, t0	! line 111-114
	mv	t0, t5	! line 111-114
	subi	sp, sp, 24	! line 111-114
	sw	tmp, 0(sp)	! line 111-114
	jal	ra, min_caml_create_array	! line 111-114
	lw	tmp, 0(sp)	! line 111-114
	addi	sp, sp, 24	! line 111-114
	mv	ra, tmp	! line 111-114
	li	t0, 1	! line 118
	li	t1, 0	! line 118
	mv	tmp, ra	! line 118
	subi	sp, sp, 24	! line 118
	sw	tmp, 0(sp)	! line 118
	jal	ra, min_caml_create_array	! line 118
	lw	tmp, 0(sp)	! line 118
	addi	sp, sp, 24	! line 118
	mv	ra, tmp	! line 118
	li	t0, 10	! line 4
	mv	tmp, ra	! line 4
	subi	sp, sp, 24	! line 4
	sw	tmp, 0(sp)	! line 4
	jal	ra, fib.261	! line 4
	lw	tmp, 0(sp)	! line 4
	addi	sp, sp, 24	! line 4
	mv	ra, tmp	! line 4
	mv	tmp, ra	! line 5
	subi	sp, sp, 24	! line 5
	sw	tmp, 0(sp)	! line 5
	jal	ra, print_int.229	! line 5
	lw	tmp, 0(sp)	! line 5
	addi	sp, sp, 24	! line 5
	mv	ra, tmp	! line 5
#	main program ends
	lw ra, 28(sp)
	addi sp, sp, 32
	ret
