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
l.539:	 # 1000000000.000000
	.word	1315859240
	.align 2
l.523:	 # 255.000000
	.word	1132396544
	.align 2
l.500:	 # 0.000000
	.word	0
	.text
	.global _min_caml_start
	.align 2
convert_num_to_char.266:
	addi	t0, t0, 48	! line 79
	ret
ten.274:
	li	t2, 10	! line 85
	blt	t1, t2, bge_else.619	! line 85-87
	addi	t0, t0, 1	! line 85
	subi	t1, t1, 10	! line 85
	mv	zero, t0	! line 85
	mv	zero, t1	! line 85
	jal	%zero, 	ten.274	! line 85
bge_else.619:
	mv	zero, t0	! line 86
	sw	t1, -4(sp)	! line 86
	mv	tmp, ra	! line 86
	subi	sp, sp, 8	! line 86
	sw	ra, 0(sp)	! line 86
	jal	ra, convert_num_to_char.266	! line 86
	lw	ra, 0(sp)	! line 86
	addi	sp, sp, 8	! line 86
	print_char t0	! line 86
	lw	t0, -4(sp)	! line 87
	mv	zero, t0	! line 87
	mv	tmp, ra	! line 87
	subi	sp, sp, 8	! line 87
	sw	ra, 0(sp)	! line 87
	jal	ra, convert_num_to_char.266	! line 87
	lw	ra, 0(sp)	! line 87
	addi	sp, sp, 8	! line 87
	print_char t0	! line 87
	ret
hundred.268:
	li	t2, 100	! line 81
	blt	t1, t2, bge_else.620	! line 81-89
	addi	t0, t0, 1	! line 81
	subi	t1, t1, 100	! line 81
	mv	zero, t0	! line 81
	mv	zero, t1	! line 81
	jal	%zero, 	hundred.268	! line 81
bge_else.620:
	mv	zero, t0	! line 83
	sw	t1, -4(sp)	! line 83
	mv	tmp, ra	! line 83
	subi	sp, sp, 8	! line 83
	sw	ra, 0(sp)	! line 83
	jal	ra, convert_num_to_char.266	! line 83
	lw	ra, 0(sp)	! line 83
	addi	sp, sp, 8	! line 83
	print_char t0	! line 83
	lw	t1, -4(sp)	! line 89
	mv	zero, t1	! line 89
	mv	t0, zero	! line 89
	jal	%zero, 	ten.274	! line 89
print_int.253:
	mv	zero, t0	! line 91
	mv	t1, t0	! line 91
	mv	t0, zero	! line 91
	jal	%zero, 	hundred.268	! line 91
fib.255:
	li	t1, 1	! line 2
	blt	t1, t0, bge_else.621	! line 2-3
	ret
bge_else.621:
	subi	t1, t0, 1	! line 3
	mv	zero, t1	! line 3
	sw	t0, -4(sp)	! line 3
	mv	tmp, ra	! line 3
	mv	t0, t1	! line 3
	subi	sp, sp, 8	! line 3
	sw	ra, 0(sp)	! line 3
	jal	ra, fib.255	! line 3
	lw	ra, 0(sp)	! line 3
	addi	sp, sp, 8	! line 3
	lw	t1, -4(sp)	! line 3
	subi	t1, t1, 2	! line 3
	mv	zero, t1	! line 3
	sw	t0, -8(sp)	! line 3
	mv	tmp, ra	! line 3
	mv	t0, t1	! line 3
	subi	sp, sp, 16	! line 3
	sw	ra, 0(sp)	! line 3
	jal	ra, fib.255	! line 3
	lw	ra, 0(sp)	! line 3
	addi	sp, sp, 16	! line 3
	lw	t1, -8(sp)	! line 3
	add	t0, t1, t0	! line 3
	ret
_min_caml_start: # main entry point
	subi sp, sp, 4
	sw ra, 0(sp)
#	main program starts
	li	t0, 1	! line 6
	mv	zero, t0	! line 6
	mv	tmp, ra	! line 6
	mv	t1, zero	! line 6
	subi	sp, sp, 8	! line 6
	sw	ra, 0(sp)	! line 6
	jal	ra, min_caml_create_array	! line 6
	lw	ra, 0(sp)	! line 6
	addi	sp, sp, 8	! line 6
	la	tmp, l.500
	flw	f0, 0(tmp)	! line 11
	mv	zero, f0	! line 11
	mv	tmp, ra	! line 11
	mv	t0, zero	! line 11
	subi	sp, sp, 8	! line 11
	sw	ra, 0(sp)	! line 11
	jal	ra, min_caml_create_float_array	! line 11
	lw	ra, 0(sp)	! line 11
	addi	sp, sp, 8	! line 11
	li	t1, 60	! line 12
	mv	t2, hp	! line 12
	addi	hp, hp, 48	! line 12
	sw	t0, 40(t2)	! line 12
	sw	t0, 36(t2)	! line 12
	sw	t0, 32(t2)	! line 12
	sw	t0, 28(t2)	! line 12
	sw	zero, 24(t2)	! line 12
	sw	t0, 20(t2)	! line 12
	sw	t0, 16(t2)	! line 12
	sw	zero, 12(t2)	! line 12
	sw	zero, 8(t2)	! line 12
	sw	zero, 4(t2)	! line 12
	sw	zero, 0(t2)	! line 12
	mv	t0, t2	! line 12
	mv	zero, t1	! line 11-12
	mv	zero, t0	! line 11-12
	mv	tmp, ra	! line 11-12
	mv	t5, t1	! line 11-12
	mv	t1, t0	! line 11-12
	mv	t0, t5	! line 11-12
	subi	sp, sp, 8	! line 11-12
	sw	ra, 0(sp)	! line 11-12
	jal	ra, min_caml_create_array	! line 11-12
	lw	ra, 0(sp)	! line 11-12
	addi	sp, sp, 8	! line 11-12
	li	t0, 3	! line 16
	la	tmp, l.500
	flw	f0, 0(tmp)	! line 16
	mv	zero, t0	! line 16
	mv	zero, f0	! line 16
	mv	tmp, ra	! line 16
	subi	sp, sp, 8	! line 16
	sw	ra, 0(sp)	! line 16
	jal	ra, min_caml_create_float_array	! line 16
	lw	ra, 0(sp)	! line 16
	addi	sp, sp, 8	! line 16
	li	t0, 3	! line 19
	la	tmp, l.500
	flw	f0, 0(tmp)	! line 19
	mv	zero, t0	! line 19
	mv	zero, f0	! line 19
	mv	tmp, ra	! line 19
	subi	sp, sp, 8	! line 19
	sw	ra, 0(sp)	! line 19
	jal	ra, min_caml_create_float_array	! line 19
	lw	ra, 0(sp)	! line 19
	addi	sp, sp, 8	! line 19
	li	t0, 3	! line 22
	la	tmp, l.500
	flw	f0, 0(tmp)	! line 22
	mv	zero, t0	! line 22
	mv	zero, f0	! line 22
	mv	tmp, ra	! line 22
	subi	sp, sp, 8	! line 22
	sw	ra, 0(sp)	! line 22
	jal	ra, min_caml_create_float_array	! line 22
	lw	ra, 0(sp)	! line 22
	addi	sp, sp, 8	! line 22
	li	t0, 1	! line 25
	la	tmp, l.523
	flw	f0, 0(tmp)	! line 25
	mv	zero, t0	! line 25
	mv	zero, f0	! line 25
	mv	tmp, ra	! line 25
	subi	sp, sp, 8	! line 25
	sw	ra, 0(sp)	! line 25
	jal	ra, min_caml_create_float_array	! line 25
	lw	ra, 0(sp)	! line 25
	addi	sp, sp, 8	! line 25
	li	t0, 50	! line 28
	li	t1, 1	! line 28
	li	t2, -1	! line 28
	mv	zero, t1	! line 28
	mv	zero, t2	! line 28
	sw	t0, -4(sp)	! line 28
	mv	tmp, ra	! line 28
	mv	t0, t1	! line 28
	mv	t1, t2	! line 28
	subi	sp, sp, 8	! line 28
	sw	ra, 0(sp)	! line 28
	jal	ra, min_caml_create_array	! line 28
	lw	ra, 0(sp)	! line 28
	addi	sp, sp, 8	! line 28
	mv	t1, t0	! line 28
	lw	t0, -4(sp)	! line 28
	mv	zero, t0	! line 28
	mv	zero, t1	! line 28
	mv	tmp, ra	! line 28
	subi	sp, sp, 8	! line 28
	sw	ra, 0(sp)	! line 28
	jal	ra, min_caml_create_array	! line 28
	lw	ra, 0(sp)	! line 28
	addi	sp, sp, 8	! line 28
	li	t1, 1	! line 31
	lw	t0, 0(t0)	! line 31
	mv	zero, t1	! line 31
	mv	zero, t0	! line 31
	sw	t1, -8(sp)	! line 31
	mv	tmp, ra	! line 31
	mv	t5, t1	! line 31
	mv	t1, t0	! line 31
	mv	t0, t5	! line 31
	subi	sp, sp, 16	! line 31
	sw	ra, 0(sp)	! line 31
	jal	ra, min_caml_create_array	! line 31
	lw	ra, 0(sp)	! line 31
	addi	sp, sp, 16	! line 31
	mv	t1, t0	! line 31
	lw	t0, -8(sp)	! line 31
	mv	zero, t0	! line 31
	mv	zero, t1	! line 31
	mv	tmp, ra	! line 31
	subi	sp, sp, 16	! line 31
	sw	ra, 0(sp)	! line 31
	jal	ra, min_caml_create_array	! line 31
	lw	ra, 0(sp)	! line 31
	addi	sp, sp, 16	! line 31
	li	t0, 1	! line 36
	la	tmp, l.500
	flw	f0, 0(tmp)	! line 36
	mv	zero, t0	! line 36
	mv	zero, f0	! line 36
	mv	tmp, ra	! line 36
	subi	sp, sp, 16	! line 36
	sw	ra, 0(sp)	! line 36
	jal	ra, min_caml_create_float_array	! line 36
	lw	ra, 0(sp)	! line 36
	addi	sp, sp, 16	! line 36
	li	t0, 1	! line 39
	mv	zero, t0	! line 39
	mv	tmp, ra	! line 39
	mv	t1, zero	! line 39
	subi	sp, sp, 16	! line 39
	sw	ra, 0(sp)	! line 39
	jal	ra, min_caml_create_array	! line 39
	lw	ra, 0(sp)	! line 39
	addi	sp, sp, 16	! line 39
	li	t0, 1	! line 42
	la	tmp, l.539
	flw	f0, 0(tmp)	! line 42
	mv	zero, t0	! line 42
	mv	zero, f0	! line 42
	mv	tmp, ra	! line 42
	subi	sp, sp, 16	! line 42
	sw	ra, 0(sp)	! line 42
	jal	ra, min_caml_create_float_array	! line 42
	lw	ra, 0(sp)	! line 42
	addi	sp, sp, 16	! line 42
	li	t0, 3	! line 45
	la	tmp, l.500
	flw	f0, 0(tmp)	! line 45
	mv	zero, t0	! line 45
	mv	zero, f0	! line 45
	mv	tmp, ra	! line 45
	subi	sp, sp, 16	! line 45
	sw	ra, 0(sp)	! line 45
	jal	ra, min_caml_create_float_array	! line 45
	lw	ra, 0(sp)	! line 45
	addi	sp, sp, 16	! line 45
	li	t0, 1	! line 48
	mv	zero, t0	! line 48
	mv	tmp, ra	! line 48
	mv	t1, zero	! line 48
	subi	sp, sp, 16	! line 48
	sw	ra, 0(sp)	! line 48
	jal	ra, min_caml_create_array	! line 48
	lw	ra, 0(sp)	! line 48
	addi	sp, sp, 16	! line 48
	li	t0, 3	! line 51
	la	tmp, l.500
	flw	f0, 0(tmp)	! line 51
	mv	zero, t0	! line 51
	mv	zero, f0	! line 51
	mv	tmp, ra	! line 51
	subi	sp, sp, 16	! line 51
	sw	ra, 0(sp)	! line 51
	jal	ra, min_caml_create_float_array	! line 51
	lw	ra, 0(sp)	! line 51
	addi	sp, sp, 16	! line 51
	li	t0, 3	! line 54
	la	tmp, l.500
	flw	f0, 0(tmp)	! line 54
	mv	zero, t0	! line 54
	mv	zero, f0	! line 54
	mv	tmp, ra	! line 54
	subi	sp, sp, 16	! line 54
	sw	ra, 0(sp)	! line 54
	jal	ra, min_caml_create_float_array	! line 54
	lw	ra, 0(sp)	! line 54
	addi	sp, sp, 16	! line 54
	li	t0, 3	! line 58
	la	tmp, l.500
	flw	f0, 0(tmp)	! line 58
	mv	zero, t0	! line 58
	mv	zero, f0	! line 58
	mv	tmp, ra	! line 58
	subi	sp, sp, 16	! line 58
	sw	ra, 0(sp)	! line 58
	jal	ra, min_caml_create_float_array	! line 58
	lw	ra, 0(sp)	! line 58
	addi	sp, sp, 16	! line 58
	li	t0, 3	! line 61
	la	tmp, l.500
	flw	f0, 0(tmp)	! line 61
	mv	zero, t0	! line 61
	mv	zero, f0	! line 61
	mv	tmp, ra	! line 61
	subi	sp, sp, 16	! line 61
	sw	ra, 0(sp)	! line 61
	jal	ra, min_caml_create_float_array	! line 61
	lw	ra, 0(sp)	! line 61
	addi	sp, sp, 16	! line 61
	li	t0, 2	! line 65
	mv	zero, t0	! line 65
	mv	tmp, ra	! line 65
	mv	t1, zero	! line 65
	subi	sp, sp, 16	! line 65
	sw	ra, 0(sp)	! line 65
	jal	ra, min_caml_create_array	! line 65
	lw	ra, 0(sp)	! line 65
	addi	sp, sp, 16	! line 65
	li	t0, 2	! line 68
	mv	zero, t0	! line 68
	mv	tmp, ra	! line 68
	mv	t1, zero	! line 68
	subi	sp, sp, 16	! line 68
	sw	ra, 0(sp)	! line 68
	jal	ra, min_caml_create_array	! line 68
	lw	ra, 0(sp)	! line 68
	addi	sp, sp, 16	! line 68
	li	t0, 1	! line 71
	la	tmp, l.500
	flw	f0, 0(tmp)	! line 71
	mv	zero, t0	! line 71
	mv	zero, f0	! line 71
	mv	tmp, ra	! line 71
	subi	sp, sp, 16	! line 71
	sw	ra, 0(sp)	! line 71
	jal	ra, min_caml_create_float_array	! line 71
	lw	ra, 0(sp)	! line 71
	addi	sp, sp, 16	! line 71
	li	t0, 3	! line 75
	la	tmp, l.500
	flw	f0, 0(tmp)	! line 75
	mv	zero, t0	! line 75
	mv	zero, f0	! line 75
	mv	tmp, ra	! line 75
	subi	sp, sp, 16	! line 75
	sw	ra, 0(sp)	! line 75
	jal	ra, min_caml_create_float_array	! line 75
	lw	ra, 0(sp)	! line 75
	addi	sp, sp, 16	! line 75
	li	t0, 3	! line 78
	la	tmp, l.500
	flw	f0, 0(tmp)	! line 78
	mv	zero, t0	! line 78
	mv	zero, f0	! line 78
	mv	tmp, ra	! line 78
	subi	sp, sp, 16	! line 78
	sw	ra, 0(sp)	! line 78
	jal	ra, min_caml_create_float_array	! line 78
	lw	ra, 0(sp)	! line 78
	addi	sp, sp, 16	! line 78
	li	t0, 3	! line 82
	la	tmp, l.500
	flw	f0, 0(tmp)	! line 82
	mv	zero, t0	! line 82
	mv	zero, f0	! line 82
	mv	tmp, ra	! line 82
	subi	sp, sp, 16	! line 82
	sw	ra, 0(sp)	! line 82
	jal	ra, min_caml_create_float_array	! line 82
	lw	ra, 0(sp)	! line 82
	addi	sp, sp, 16	! line 82
	li	t0, 3	! line 84
	la	tmp, l.500
	flw	f0, 0(tmp)	! line 84
	mv	zero, t0	! line 84
	mv	zero, f0	! line 84
	mv	tmp, ra	! line 84
	subi	sp, sp, 16	! line 84
	sw	ra, 0(sp)	! line 84
	jal	ra, min_caml_create_float_array	! line 84
	lw	ra, 0(sp)	! line 84
	addi	sp, sp, 16	! line 84
	li	t0, 3	! line 86
	la	tmp, l.500
	flw	f0, 0(tmp)	! line 86
	mv	zero, t0	! line 86
	mv	zero, f0	! line 86
	mv	tmp, ra	! line 86
	subi	sp, sp, 16	! line 86
	sw	ra, 0(sp)	! line 86
	jal	ra, min_caml_create_float_array	! line 86
	lw	ra, 0(sp)	! line 86
	addi	sp, sp, 16	! line 86
	li	t0, 3	! line 90
	la	tmp, l.500
	flw	f0, 0(tmp)	! line 90
	mv	zero, t0	! line 90
	mv	zero, f0	! line 90
	mv	tmp, ra	! line 90
	subi	sp, sp, 16	! line 90
	sw	ra, 0(sp)	! line 90
	jal	ra, min_caml_create_float_array	! line 90
	lw	ra, 0(sp)	! line 90
	addi	sp, sp, 16	! line 90
	la	tmp, l.500
	flw	f0, 0(tmp)	! line 95
	mv	zero, f0	! line 95
	mv	tmp, ra	! line 95
	mv	t0, zero	! line 95
	subi	sp, sp, 16	! line 95
	sw	ra, 0(sp)	! line 95
	jal	ra, min_caml_create_float_array	! line 95
	lw	ra, 0(sp)	! line 95
	addi	sp, sp, 16	! line 95
	mv	t1, t0	! line 95
	mv	zero, t1	! line 96
	sw	t1, -12(sp)	! line 96
	mv	tmp, ra	! line 96
	mv	t0, zero	! line 96
	subi	sp, sp, 16	! line 96
	sw	ra, 0(sp)	! line 96
	jal	ra, min_caml_create_array	! line 96
	lw	ra, 0(sp)	! line 96
	addi	sp, sp, 16	! line 96
	mv	t1, hp	! line 97
	addi	hp, hp, 8	! line 97
	sw	t0, 4(t1)	! line 97
	lw	t0, -12(sp)	! line 97
	sw	t0, 0(t1)	! line 97
	mv	zero, t1	! line 97
	mv	tmp, ra	! line 97
	mv	t0, zero	! line 97
	subi	sp, sp, 16	! line 97
	sw	ra, 0(sp)	! line 97
	jal	ra, min_caml_create_array	! line 97
	lw	ra, 0(sp)	! line 97
	addi	sp, sp, 16	! line 97
	mv	t1, t0	! line 97
	li	t0, 5	! line 98
	mv	zero, t0	! line 95-98
	mv	zero, t1	! line 95-98
	mv	tmp, ra	! line 95-98
	subi	sp, sp, 16	! line 95-98
	sw	ra, 0(sp)	! line 95-98
	jal	ra, min_caml_create_array	! line 95-98
	lw	ra, 0(sp)	! line 95-98
	addi	sp, sp, 16	! line 95-98
	la	tmp, l.500
	flw	f0, 0(tmp)	! line 103
	mv	zero, f0	! line 103
	mv	tmp, ra	! line 103
	mv	t0, zero	! line 103
	subi	sp, sp, 16	! line 103
	sw	ra, 0(sp)	! line 103
	jal	ra, min_caml_create_float_array	! line 103
	lw	ra, 0(sp)	! line 103
	addi	sp, sp, 16	! line 103
	li	t1, 3	! line 104
	la	tmp, l.500
	flw	f0, 0(tmp)	! line 104
	mv	zero, t1	! line 104
	mv	zero, f0	! line 104
	sw	t0, -16(sp)	! line 104
	mv	tmp, ra	! line 104
	mv	t0, t1	! line 104
	subi	sp, sp, 24	! line 104
	sw	ra, 0(sp)	! line 104
	jal	ra, min_caml_create_float_array	! line 104
	lw	ra, 0(sp)	! line 104
	addi	sp, sp, 24	! line 104
	li	t0, 60	! line 105
	mv	zero, t0	! line 105
	lw	t1, -16(sp)	! line 105
	mv	zero, t1	! line 105
	mv	tmp, ra	! line 105
	subi	sp, sp, 24	! line 105
	sw	ra, 0(sp)	! line 105
	jal	ra, min_caml_create_array	! line 105
	lw	ra, 0(sp)	! line 105
	addi	sp, sp, 24	! line 105
	la	tmp, l.500
	flw	f0, 0(tmp)	! line 111
	mv	zero, f0	! line 111
	mv	tmp, ra	! line 111
	mv	t0, zero	! line 111
	subi	sp, sp, 24	! line 111
	sw	ra, 0(sp)	! line 111
	jal	ra, min_caml_create_float_array	! line 111
	lw	ra, 0(sp)	! line 111
	addi	sp, sp, 24	! line 111
	mv	t1, t0	! line 111
	mv	zero, t1	! line 112
	sw	t1, -20(sp)	! line 112
	mv	tmp, ra	! line 112
	mv	t0, zero	! line 112
	subi	sp, sp, 24	! line 112
	sw	ra, 0(sp)	! line 112
	jal	ra, min_caml_create_array	! line 112
	lw	ra, 0(sp)	! line 112
	addi	sp, sp, 24	! line 112
	mv	t1, hp	! line 113
	addi	hp, hp, 8	! line 113
	sw	t0, 4(t1)	! line 113
	lw	t0, -20(sp)	! line 113
	sw	t0, 0(t1)	! line 113
	mv	t0, t1	! line 113
	li	t1, 180	! line 114
	la	tmp, l.500
	flw	f0, 0(tmp)	! line 114
	mv	t2, hp	! line 114
	addi	hp, hp, 16	! line 114
	fsw	f0, 8(t2)	! line 114
	sw	t0, 4(t2)	! line 114
	sw	zero, 0(t2)	! line 114
	mv	t0, t2	! line 114
	mv	zero, t1	! line 111-114
	mv	zero, t0	! line 111-114
	mv	tmp, ra	! line 111-114
	mv	t5, t1	! line 111-114
	mv	t1, t0	! line 111-114
	mv	t0, t5	! line 111-114
	subi	sp, sp, 24	! line 111-114
	sw	ra, 0(sp)	! line 111-114
	jal	ra, min_caml_create_array	! line 111-114
	lw	ra, 0(sp)	! line 111-114
	addi	sp, sp, 24	! line 111-114
	li	t0, 1	! line 118
	mv	zero, t0	! line 118
	mv	tmp, ra	! line 118
	mv	t1, zero	! line 118
	subi	sp, sp, 24	! line 118
	sw	ra, 0(sp)	! line 118
	jal	ra, min_caml_create_array	! line 118
	lw	ra, 0(sp)	! line 118
	addi	sp, sp, 24	! line 118
	li	t0, 10	! line 4
	mv	zero, t0	! line 4
	mv	tmp, ra	! line 4
	subi	sp, sp, 24	! line 4
	sw	ra, 0(sp)	! line 4
	jal	ra, fib.255	! line 4
	lw	ra, 0(sp)	! line 4
	addi	sp, sp, 24	! line 4
	mv	zero, t0	! line 5
	mv	tmp, ra	! line 5
	subi	sp, sp, 24	! line 5
	sw	ra, 0(sp)	! line 5
	jal	ra, print_int.253	! line 5
	lw	ra, 0(sp)	! line 5
	addi	sp, sp, 24	! line 5
#	main program ends
	lw ra, 0(sp)
	addi sp, sp, 4
	ret
