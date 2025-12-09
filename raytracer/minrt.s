	.data
	.literal8
	.align 2
l.6751:	 # 3.141593
	.word	1413551940
	.word	1074340347
	.align 2
l.6748:	 # 128.000000
	.word	0
	.word	1080033280
	.align 2
l.6715:	 # 0.900000
	.word	-858993459
	.word	1072483532
	.align 2
l.6714:	 # 0.200000
	.word	-1717986918
	.word	1070176665
	.align 2
l.6618:	 # 150.000000
	.word	0
	.word	1080213504
	.align 2
l.6616:	 # -150.000000
	.word	0
	.word	-1067270144
	.align 2
l.6600:	 # 0.100000
	.word	-1717986918
	.word	1069128089
	.align 2
l.6597:	 # -2.000000
	.word	0
	.word	-1073741824
	.align 2
l.6595:	 # 0.003906
	.word	0
	.word	1064304640
	.align 2
l.6573:	 # 20.000000
	.word	0
	.word	1077149696
	.align 2
l.6572:	 # 0.050000
	.word	-1717986918
	.word	1068079513
	.align 2
l.6568:	 # 0.250000
	.word	0
	.word	1070596096
	.align 2
l.6564:	 # 10.000000
	.word	0
	.word	1076101120
	.align 2
l.6560:	 # 0.300000
	.word	858993459
	.word	1070805811
	.align 2
l.6559:	 # 255.000000
	.word	0
	.word	1081073664
	.align 2
l.6558:	 # 0.150000
	.word	858993459
	.word	1069757235
	.align 2
l.6556:	 # 3.141593
	.word	1518260631
	.word	1074340347
	.align 2
l.6555:	 # 30.000000
	.word	0
	.word	1077805056
	.align 2
l.6554:	 # 15.000000
	.word	0
	.word	1076756480
	.align 2
l.6553:	 # 0.000100
	.word	-350469331
	.word	1058682594
	.align 2
l.6510:	 # 100000000.000000
	.word	0
	.word	1100470148
	.align 2
l.6506:	 # 1000000000.000000
	.word	0
	.word	1104006501
	.align 2
l.6486:	 # -0.100000
	.word	-1717986918
	.word	-1078355559
	.align 2
l.6473:	 # 0.010000
	.word	1202590843
	.word	1065646817
	.align 2
l.6472:	 # -0.200000
	.word	-1717986918
	.word	-1077306983
	.align 2
l.6249:	 # -200.000000
	.word	0
	.word	-1066860544
	.align 2
l.6247:	 # 200.000000
	.word	0
	.word	1080623104
	.align 2
l.6243:	 # 0.017453
	.word	-1433277178
	.word	1066524486
	.align 2
l.6160:	 # -1.000000
	.word	0
	.word	-1074790400
	.align 2
l.6149:	 # 0.000001
	.word	0
	.word	1051721728
	.align 2
l.6148:	 # 2.000000
	.word	0
	.word	1073741824
	.align 2
l.6147:	 # 0.437500
	.word	0
	.word	1071382528
	.align 2
l.6146:	 # 2.437500
	.word	0
	.word	1073971200
	.align 2
l.6145:	 # 1.570796
	.word	1413551940
	.word	1073291771
	.align 2
l.6144:	 # 0.785398
	.word	1413551940
	.word	1072243195
	.align 2
l.6143:	 # 6.283185
	.word	1413551940
	.word	1075388923
	.align 2
l.6142:	 # 0.000000
	.word	0
	.word	0
	.align 2
l.6141:	 # 7.000000
	.word	0
	.word	1075576832
	.align 2
l.6140:	 # 5.000000
	.word	0
	.word	1075052544
	.align 2
l.6139:	 # 3.000000
	.word	0
	.word	1074266112
	.align 2
l.6138:	 # 1.000000
	.word	0
	.word	1072693248
	.align 2
l.6137:	 # 0.001389
	.word	433015827
	.word	1062650220
	.align 2
l.6136:	 # 0.041667
	.word	1436459605
	.word	1067799893
	.align 2
l.6135:	 # 0.500000
	.word	0
	.word	1071644672
	.align 2
l.6134:	 # 0.000198
	.word	494875230
	.word	1059717536
	.align 2
l.6133:	 # 0.008333
	.word	267115795
	.word	1065423121
	.align 2
l.6132:	 # 0.166667
	.word	1432856725
	.word	1069897045
	.text
	.global _min_caml_start
	.align 2
	jal	x0, _min_caml_start
sin_taylor.2469:
	li	tmp, l.6132
	flw	f1, 0(tmp)	! line 4
	li	tmp, l.6133
	flw	f2, 0(tmp)	! line 5
	li	tmp, l.6134
	flw	f3, 0(tmp)	! line 6
	fmul	f4, f0, f0	! line 7
	fmul	f5, f0, f4	! line 8
	fmul	f6, f4, f5	! line 9
	fmul	f4, f4, f6	! line 10
	fmul	f1, f1, f5	! line 11
	fsub	f0, f0, f1	! line 11
	fmul	f1, f2, f6	! line 11
	fadd	f0, f0, f1	! line 11
	fmul	f1, f3, f4	! line 11
	fsub	f0, f0, f1	! line 11
	ret
cos_taylor.2471:
	li	tmp, l.6135
	flw	f1, 0(tmp)	! line 14
	li	tmp, l.6136
	flw	f2, 0(tmp)	! line 15
	li	tmp, l.6137
	flw	f3, 0(tmp)	! line 16
	fmul	f0, f0, f0	! line 17
	fmul	f4, f0, f0	! line 18
	fmul	f5, f0, f4	! line 19
	li	tmp, l.6138
	flw	f6, 0(tmp)	! line 20
	fmul	f0, f1, f0	! line 20
	fsub	f0, f6, f0	! line 20
	fmul	f1, f2, f4	! line 20
	fadd	f0, f0, f1	! line 20
	fmul	f1, f3, f5	! line 20
	fsub	f0, f0, f1	! line 20
	ret
atan_taylor.2473:
	fmul	f1, f0, f0	! line 23
	fmul	f2, f0, f1	! line 24
	fmul	f3, f1, f2	! line 25
	fmul	f1, f1, f3	! line 26
	li	tmp, l.6139
	flw	f4, 0(tmp)	! line 27
	fdiv	f2, f2, f4	! line 27
	fsub	f0, f0, f2	! line 27
	li	tmp, l.6140
	flw	f2, 0(tmp)	! line 27
	fdiv	f2, f3, f2	! line 27
	fadd	f0, f0, f2	! line 27
	li	tmp, l.6141
	flw	f2, 0(tmp)	! line 27
	fdiv	f1, f1, f2	! line 27
	fsub	f0, f0, f1	! line 27
	ret
normalize.2475:
	li	tmp, l.6142
	flw	f1, 0(tmp)	! line 31
	bgt	f1, f0, ble_else.9055	! line 31-33
	li	tmp, l.6143
	flw	f1, 0(tmp)	! line 32
	bgt	f1, f0, ble_else.9056	! line 32-33
	fsub	f0, f0, f1	! line 32
	jal	x0, 	normalize.2475	! line 32
ble_else.9056:
	ret
ble_else.9055:
	li	tmp, l.6143
	flw	f1, 0(tmp)	! line 31
	fadd	f0, f1, f0	! line 31
	jal	x0, 	normalize.2475	! line 31
sin_reduce_to_pi_quarter.2477:
	li	tmp, l.6144
	flw	f1, 0(tmp)	! line 36
	bgt	f0, f1, ble_else.9057	! line 36-37
	jal	x0, 	sin_taylor.2469	! line 37
ble_else.9057:
	li	tmp, l.6145
	flw	f1, 0(tmp)	! line 36
	fsub	f0, f1, f0	! line 36
	jal	x0, 	cos_taylor.2471	! line 36
sin_reduce_to_pi_half.2479:
	flw	f1, 8(t7)	! line 0
	li	tmp, l.6145
	flw	f2, 0(tmp)	! line 40
	bgt	f0, f2, ble_else.9058	! line 40-41
	jal	x0, 	sin_reduce_to_pi_quarter.2477	! line 41
ble_else.9058:
	fsub	f0, f1, f0	! line 40
	jal	x0, 	sin_reduce_to_pi_quarter.2477	! line 40
sin_reduce_to_pi.2481:
	lw	s0, 16(t7)	! line 0
	flw	f1, 8(t7)	! line 0
	bgt	f0, f1, ble_else.9059	! line 44-45
	mv	t7, s0	! line 45
	lw	t6, 0(t7)	! line 45
	jalr	x0, 0(t6)	! line 45
ble_else.9059:
	fsub	f0, f0, f1	! line 44
	mv	t7, s0	! line 44
	lw	t6, 0(t7)	! line 44
	jalr	x0, 0(t6)	! line 44
sin.2483:
	lw	s0, 4(t7)	! line 0
	sw	s0, 0(sp)	! line 48
	mv	tmp, ra	! line 48
	sw	tmp, 4(sp)	! line 48
	addi	sp, sp, 8	! line 48
	jal	ra, normalize.2475	! line 48
	subi	sp, sp, 8	! line 48
	lw	tmp, 4(sp)	! line 48
	mv	ra, tmp	! line 48
	lw	t7, 0(sp)	! line 49
	lw	t6, 0(t7)	! line 49
	jalr	x0, 0(t6)	! line 49
cos_reduce_to_pi_quarter.2485:
	li	tmp, l.6144
	flw	f1, 0(tmp)	! line 52
	bgt	f0, f1, ble_else.9060	! line 52-53
	jal	x0, 	cos_taylor.2471	! line 53
ble_else.9060:
	li	tmp, l.6145
	flw	f1, 0(tmp)	! line 52
	fsub	f0, f1, f0	! line 52
	jal	x0, 	sin_taylor.2469	! line 52
cos_reduce_to_pi_half.2487:
	flw	f1, 8(t7)	! line 0
	li	tmp, l.6145
	flw	f2, 0(tmp)	! line 56
	bgt	f0, f2, ble_else.9061	! line 56-57
	jal	x0, 	cos_reduce_to_pi_quarter.2485	! line 57
ble_else.9061:
	fsub	f0, f1, f0	! line 56
	jal	x0, 	cos_reduce_to_pi_quarter.2485	! line 56
cos_reduce_to_pi.2489:
	flw	f1, 8(t7)	! line 0
	lw	t7, 4(t7)	! line 0
	bgt	f0, f1, ble_else.9062	! line 60-61
	lw	t6, 0(t7)	! line 61
	jalr	x0, 0(t6)	! line 61
ble_else.9062:
	fsub	f0, f0, f1	! line 60
	mv	tmp, ra	! line 60
	sw	tmp, 4(sp)	! line 60
	addi	sp, sp, 8	! line 60
	lw	tmp, 0(t7)	! line 60
	jalr	ra, 0(tmp)	! line 60
	subi	sp, sp, 8	! line 60
	lw	tmp, 4(sp)	! line 60
	mv	ra, tmp	! line 60
	fneg	f0, f0	! line 60
	ret
cos.2491:
	lw	s0, 4(t7)	! line 0
	sw	s0, 0(sp)	! line 64
	mv	tmp, ra	! line 64
	sw	tmp, 4(sp)	! line 64
	addi	sp, sp, 8	! line 64
	jal	ra, normalize.2475	! line 64
	subi	sp, sp, 8	! line 64
	lw	tmp, 4(sp)	! line 64
	mv	ra, tmp	! line 64
	lw	t7, 0(sp)	! line 65
	lw	t6, 0(t7)	! line 65
	jalr	x0, 0(t6)	! line 65
atan_reduce.2493:
	li	tmp, l.6146
	flw	f1, 0(tmp)	! line 68
	bgt	f0, f1, ble_else.9063	! line 68-70
	li	tmp, l.6147
	flw	f1, 0(tmp)	! line 69
	bgt	f0, f1, ble_else.9064	! line 69-70
	jal	x0, 	atan_taylor.2473	! line 70
ble_else.9064:
	li	tmp, l.6144
	flw	f1, 0(tmp)	! line 69
	li	tmp, l.6138
	flw	f2, 0(tmp)	! line 69
	fsub	f3, f0, f2	! line 69
	fadd	f0, f2, f0	! line 69
	fdiv	f0, f3, f0	! line 69
	fsw	f1, 0(sp)	! line 69
	mv	tmp, ra	! line 69
	sw	tmp, 12(sp)	! line 69
	addi	sp, sp, 16	! line 69
	jal	ra, atan_taylor.2473	! line 69
	subi	sp, sp, 16	! line 69
	lw	tmp, 12(sp)	! line 69
	mv	ra, tmp	! line 69
	flw	f1, 0(sp)	! line 69
	fadd	f0, f1, f0	! line 69
	ret
ble_else.9063:
	li	tmp, l.6145
	flw	f1, 0(tmp)	! line 68
	li	tmp, l.6138
	flw	f2, 0(tmp)	! line 68
	fdiv	f0, f2, f0	! line 68
	fsw	f1, 8(sp)	! line 68
	mv	tmp, ra	! line 68
	sw	tmp, 20(sp)	! line 68
	addi	sp, sp, 24	! line 68
	jal	ra, atan_taylor.2473	! line 68
	subi	sp, sp, 24	! line 68
	lw	tmp, 20(sp)	! line 68
	mv	ra, tmp	! line 68
	flw	f1, 8(sp)	! line 68
	fsub	f0, f1, f0	! line 68
	ret
atan.2495:
	li	tmp, l.6142
	flw	f1, 0(tmp)	! line 73
	bgt	f1, f0, ble_else.9065	! line 73-74
	jal	x0, 	atan_reduce.2493	! line 74
ble_else.9065:
	fneg	f0, f0	! line 73
	mv	tmp, ra	! line 73
	sw	tmp, 4(sp)	! line 73
	addi	sp, sp, 8	! line 73
	jal	ra, atan_reduce.2493	! line 73
	subi	sp, sp, 8	! line 73
	lw	tmp, 4(sp)	! line 73
	mv	ra, tmp	! line 73
	fneg	f0, f0	! line 73
	ret
sqrt_iter.6036:
	flw	f1, 16(t7)	! line 0
	flw	f2, 8(t7)	! line 0
	sw	t7, 0(sp)	! line 80
	fsw	f2, 8(sp)	! line 80
	fsw	f0, 16(sp)	! line 80
	fsw	f1, 24(sp)	! line 80
	mv	tmp, ra	! line 80
	sw	tmp, 36(sp)	! line 80
	addi	sp, sp, 40	! line 80
	jal	ra, min_caml_fsqr	! line 80
	subi	sp, sp, 40	! line 80
	lw	tmp, 36(sp)	! line 80
	mv	ra, tmp	! line 80
	flw	f1, 24(sp)	! line 80
	fsub	f0, f0, f1	! line 80
	li	tmp, l.6148
	flw	f1, 0(tmp)	! line 80
	flw	f2, 16(sp)	! line 80
	fmul	f1, f1, f2	! line 80
	fdiv	f0, f0, f1	! line 80
	fsub	f0, f2, f0	! line 80
	fsub	f1, f0, f2	! line 81
	fsw	f0, 32(sp)	! line 81
	mv	tmp, ra	! line 81
	fmv	f0, f1	! line 81
	sw	tmp, 44(sp)	! line 81
	addi	sp, sp, 48	! line 81
	jal	ra, min_caml_abs_float	! line 81
	subi	sp, sp, 48	! line 81
	lw	tmp, 44(sp)	! line 81
	mv	ra, tmp	! line 81
	flw	f1, 8(sp)	! line 82-83
	bgt	f1, f0, ble_else.9067	! line 82-83
	flw	f0, 32(sp)	! line 83
	lw	t7, 0(sp)	! line 83
	lw	t6, 0(t7)	! line 83
	jalr	x0, 0(t6)	! line 83
ble_else.9067:
	flw	f0, 32(sp)	! line 82
	ret
sqrt.2497:
	li	tmp, l.6149
	flw	f1, 0(tmp)	! line 78
	mv	t7, hp	! line 79-85
	addi	hp, hp, 24	! line 79-85
	li	s0, sqrt_iter.6036
	sw	s0, 0(t7)	! line 79-85
	fsw	f0, 16(t7)	! line 79-85
	fsw	f1, 8(t7)	! line 79-85
	li	tmp, l.6148
	flw	f1, 0(tmp)	! line 85
	fdiv	f0, f0, f1	! line 85
	lw	t6, 0(t7)	! line 85
	jalr	x0, 0(t6)	! line 85
convert_num_to_char.5999:
	addi	s0, s0, 48	! line 90
	ret
get_hundreds_and_rest.6001:
	li	s2, 100	! line 92
	blt	s0, s2, bge_else.9068	! line 92-93
	subi	s0, s0, 100	! line 92
	addi	s1, s1, 1	! line 92
	jal	x0, 	get_hundreds_and_rest.6001	! line 92
bge_else.9068:
	mv	s2, hp	! line 93
	addi	hp, hp, 8	! line 93
	sw	s0, 4(s2)	! line 93
	sw	s1, 0(s2)	! line 93
	mv	s0, s2	! line 93
	ret
get_tens_and_rest.6007:
	li	s2, 10	! line 97
	blt	s0, s2, bge_else.9069	! line 97-98
	subi	s0, s0, 10	! line 97
	addi	s1, s1, 1	! line 97
	jal	x0, 	get_tens_and_rest.6007	! line 97
bge_else.9069:
	mv	s2, hp	! line 98
	addi	hp, hp, 8	! line 98
	sw	s0, 4(s2)	! line 98
	sw	s1, 0(s2)	! line 98
	mv	s0, s2	! line 98
	ret
print_int.2499:
	li	s1, 0	! line 95
	mv	tmp, ra	! line 95
	sw	tmp, 4(sp)	! line 95
	addi	sp, sp, 8	! line 95
	jal	ra, get_hundreds_and_rest.6001	! line 95
	subi	sp, sp, 8	! line 95
	lw	tmp, 4(sp)	! line 95
	mv	ra, tmp	! line 95
	lw	s1, 4(s0)	! line 95-106
	lw	s0, 0(s0)	! line 95-106
	li	s2, 0	! line 100
	sw	s0, 0(sp)	! line 100
	mv	tmp, ra	! line 100
	mv	s0, s1	! line 100
	mv	s1, s2	! line 100
	sw	tmp, 4(sp)	! line 100
	addi	sp, sp, 8	! line 100
	jal	ra, get_tens_and_rest.6007	! line 100
	subi	sp, sp, 8	! line 100
	lw	tmp, 4(sp)	! line 100
	mv	ra, tmp	! line 100
	lw	s1, 4(s0)	! line 100-106
	lw	s0, 0(s0)	! line 100-106
	li	s2, 0	! line 101
	lw	t0, 0(sp)	! line 101-104
	sw	s1, 4(sp)	! line 101-104
	sw	s0, 8(sp)	! line 101-104
	blt	s2, t0, bge_else.9070	! line 101-104
	jal	x0, bge_cont.9071	! line 101-104
bge_else.9070:
	mv	tmp, ra	! line 102
	mv	s0, t0	! line 102
	sw	tmp, 12(sp)	! line 102
	addi	sp, sp, 16	! line 102
	jal	ra, convert_num_to_char.5999	! line 102
	subi	sp, sp, 16	! line 102
	lw	tmp, 12(sp)	! line 102
	mv	ra, tmp	! line 102
	mv	tmp, ra	! line 102
	sw	tmp, 12(sp)	! line 102
	addi	sp, sp, 16	! line 102
	jal	ra, min_caml_print_char	! line 102
	subi	sp, sp, 16	! line 102
	lw	tmp, 12(sp)	! line 102
	mv	ra, tmp	! line 102
	lw	s0, 8(sp)	! line 103
	mv	tmp, ra	! line 103
	sw	tmp, 12(sp)	! line 103
	addi	sp, sp, 16	! line 103
	jal	ra, convert_num_to_char.5999	! line 103
	subi	sp, sp, 16	! line 103
	lw	tmp, 12(sp)	! line 103
	mv	ra, tmp	! line 103
	mv	tmp, ra	! line 103
	sw	tmp, 12(sp)	! line 103
	addi	sp, sp, 16	! line 103
	jal	ra, min_caml_print_char	! line 103
	subi	sp, sp, 16	! line 103
	lw	tmp, 12(sp)	! line 103
	mv	ra, tmp	! line 103
bge_cont.9071:
	li	s0, 0	! line 105
	lw	s1, 8(sp)	! line 105
	blt	s0, s1, bge_else.9072	! line 105
	jal	x0, bge_cont.9073	! line 105
bge_else.9072:
	mv	tmp, ra	! line 105
	mv	s0, s1	! line 105
	sw	tmp, 12(sp)	! line 105
	addi	sp, sp, 16	! line 105
	jal	ra, convert_num_to_char.5999	! line 105
	subi	sp, sp, 16	! line 105
	lw	tmp, 12(sp)	! line 105
	mv	ra, tmp	! line 105
	mv	tmp, ra	! line 105
	sw	tmp, 12(sp)	! line 105
	addi	sp, sp, 16	! line 105
	jal	ra, min_caml_print_char	! line 105
	subi	sp, sp, 16	! line 105
	lw	tmp, 12(sp)	! line 105
	mv	ra, tmp	! line 105
bge_cont.9073:
	lw	s0, 4(sp)	! line 106
	mv	tmp, ra	! line 106
	sw	tmp, 12(sp)	! line 106
	addi	sp, sp, 16	! line 106
	jal	ra, convert_num_to_char.5999	! line 106
	subi	sp, sp, 16	! line 106
	lw	tmp, 12(sp)	! line 106
	mv	ra, tmp	! line 106
	jal	x0, 	min_caml_print_char	! line 106
sgn.2531:
	fsw	f0, 0(sp)	! line 20
	mv	tmp, ra	! line 20
	sw	tmp, 12(sp)	! line 20
	addi	sp, sp, 16	! line 20
	jal	ra, min_caml_fiszero	! line 20
	subi	sp, sp, 16	! line 20
	lw	tmp, 12(sp)	! line 20
	mv	ra, tmp	! line 20
	li	s1, 0	! line 20-22
	bne	s0, s1, beq_else.9074	! line 20-22
	flw	f0, 0(sp)	! line 21
	mv	tmp, ra	! line 21
	sw	tmp, 12(sp)	! line 21
	addi	sp, sp, 16	! line 21
	jal	ra, min_caml_fispos	! line 21
	subi	sp, sp, 16	! line 21
	lw	tmp, 12(sp)	! line 21
	mv	ra, tmp	! line 21
	li	s1, 0	! line 21-22
	bne	s0, s1, beq_else.9075	! line 21-22
	li	tmp, l.6160
	flw	f0, 0(tmp)	! line 22
	ret
beq_else.9075:
	li	tmp, l.6138
	flw	f0, 0(tmp)	! line 21
	ret
beq_else.9074:
	li	tmp, l.6142
	flw	f0, 0(tmp)	! line 20
	ret
fneg_cond.2533:
	li	s1, 0	! line 27
	bne	s0, s1, beq_else.9076	! line 27
	jal	x0, 	min_caml_fneg	! line 27
beq_else.9076:
	ret
add_mod5.2536:
	add	s0, s0, s1	! line 32
	li	s1, 5	! line 33
	blt	s0, s1, bge_else.9077	! line 33
	subi	s0, s0, 5	! line 33
	ret
bge_else.9077:
	ret
vecset.2539:
	fsw	f0, 0(s0)	! line 42
	fsw	f1, 8(s0)	! line 43
	fsw	f2, 16(s0)	! line 44
	ret
vecfill.2544:
	fsw	f0, 0(s0)	! line 49
	fsw	f0, 8(s0)	! line 50
	fsw	f0, 16(s0)	! line 51
	ret
vecbzero.2547:
	li	tmp, l.6142
	flw	f0, 0(tmp)	! line 56
	jal	x0, 	vecfill.2544	! line 56
veccpy.2549:
	flw	f0, 0(s1)	! line 61
	fsw	f0, 0(s0)	! line 61
	flw	f0, 8(s1)	! line 62
	fsw	f0, 8(s0)	! line 62
	flw	f0, 16(s1)	! line 63
	fsw	f0, 16(s0)	! line 63
	ret
vecunit_sgn.2552:
	flw	f0, 0(s0)	! line 72
	sw	s1, 0(sp)	! line 72
	sw	s0, 4(sp)	! line 72
	mv	tmp, ra	! line 72
	sw	tmp, 12(sp)	! line 72
	addi	sp, sp, 16	! line 72
	jal	ra, min_caml_fsqr	! line 72
	subi	sp, sp, 16	! line 72
	lw	tmp, 12(sp)	! line 72
	mv	ra, tmp	! line 72
	lw	s0, 4(sp)	! line 72
	flw	f1, 8(s0)	! line 72
	fsw	f0, 8(sp)	! line 72
	mv	tmp, ra	! line 72
	fmv	f0, f1	! line 72
	sw	tmp, 20(sp)	! line 72
	addi	sp, sp, 24	! line 72
	jal	ra, min_caml_fsqr	! line 72
	subi	sp, sp, 24	! line 72
	lw	tmp, 20(sp)	! line 72
	mv	ra, tmp	! line 72
	flw	f1, 8(sp)	! line 72
	fadd	f0, f1, f0	! line 72
	lw	s0, 4(sp)	! line 72
	flw	f1, 16(s0)	! line 72
	fsw	f0, 16(sp)	! line 72
	mv	tmp, ra	! line 72
	fmv	f0, f1	! line 72
	sw	tmp, 28(sp)	! line 72
	addi	sp, sp, 32	! line 72
	jal	ra, min_caml_fsqr	! line 72
	subi	sp, sp, 32	! line 72
	lw	tmp, 28(sp)	! line 72
	mv	ra, tmp	! line 72
	flw	f1, 16(sp)	! line 72
	fadd	f0, f1, f0	! line 72
	mv	tmp, ra	! line 72
	sw	tmp, 28(sp)	! line 72
	addi	sp, sp, 32	! line 72
	jal	ra, sqrt.2497	! line 72
	subi	sp, sp, 32	! line 72
	lw	tmp, 28(sp)	! line 72
	mv	ra, tmp	! line 72
	fsw	f0, 24(sp)	! line 73
	mv	tmp, ra	! line 73
	sw	tmp, 36(sp)	! line 73
	addi	sp, sp, 40	! line 73
	jal	ra, min_caml_fiszero	! line 73
	subi	sp, sp, 40	! line 73
	lw	tmp, 36(sp)	! line 73
	mv	ra, tmp	! line 73
	li	s1, 0	! line 73
	bne	s0, s1, beq_else.9081	! line 73
	lw	s0, 0(sp)	! line 73
	bne	s0, s1, beq_else.9083	! line 73
	li	tmp, l.6138
	flw	f0, 0(tmp)	! line 73
	flw	f1, 24(sp)	! line 73
	fdiv	f0, f0, f1	! line 73
	jal	x0, beq_cont.9084	! line 73
beq_else.9083:
	li	tmp, l.6160
	flw	f0, 0(tmp)	! line 73
	flw	f1, 24(sp)	! line 73
	fdiv	f0, f0, f1	! line 73
beq_cont.9084:
	jal	x0, beq_cont.9082	! line 73
beq_else.9081:
	li	tmp, l.6138
	flw	f0, 0(tmp)	! line 73
beq_cont.9082:
	lw	s0, 4(sp)	! line 74
	flw	f1, 0(s0)	! line 74
	fmul	f1, f1, f0	! line 74
	fsw	f1, 0(s0)	! line 74
	flw	f1, 8(s0)	! line 75
	fmul	f1, f1, f0	! line 75
	fsw	f1, 8(s0)	! line 75
	flw	f1, 16(s0)	! line 76
	fmul	f0, f1, f0	! line 76
	fsw	f0, 16(s0)	! line 76
	ret
veciprod.2555:
	flw	f0, 0(s0)	! line 81
	flw	f1, 0(s1)	! line 81
	fmul	f0, f0, f1	! line 81
	flw	f1, 8(s0)	! line 81
	flw	f2, 8(s1)	! line 81
	fmul	f1, f1, f2	! line 81
	fadd	f0, f0, f1	! line 81
	flw	f1, 16(s0)	! line 81
	flw	f2, 16(s1)	! line 81
	fmul	f1, f1, f2	! line 81
	fadd	f0, f0, f1	! line 81
	ret
veciprod2.2558:
	flw	f3, 0(s0)	! line 86
	fmul	f0, f3, f0	! line 86
	flw	f3, 8(s0)	! line 86
	fmul	f1, f3, f1	! line 86
	fadd	f0, f0, f1	! line 86
	flw	f1, 16(s0)	! line 86
	fmul	f1, f1, f2	! line 86
	fadd	f0, f0, f1	! line 86
	ret
vecaccum.2563:
	flw	f1, 0(s0)	! line 91
	flw	f2, 0(s1)	! line 91
	fmul	f2, f2, f0	! line 91
	fadd	f1, f1, f2	! line 91
	fsw	f1, 0(s0)	! line 91
	flw	f1, 8(s0)	! line 92
	flw	f2, 8(s1)	! line 92
	fmul	f2, f2, f0	! line 92
	fadd	f1, f1, f2	! line 92
	fsw	f1, 8(s0)	! line 92
	flw	f1, 16(s0)	! line 93
	flw	f2, 16(s1)	! line 93
	fmul	f0, f2, f0	! line 93
	fadd	f0, f1, f0	! line 93
	fsw	f0, 16(s0)	! line 93
	ret
vecadd.2567:
	flw	f0, 0(s0)	! line 98
	flw	f1, 0(s1)	! line 98
	fadd	f0, f0, f1	! line 98
	fsw	f0, 0(s0)	! line 98
	flw	f0, 8(s0)	! line 99
	flw	f1, 8(s1)	! line 99
	fadd	f0, f0, f1	! line 99
	fsw	f0, 8(s0)	! line 99
	flw	f0, 16(s0)	! line 100
	flw	f1, 16(s1)	! line 100
	fadd	f0, f0, f1	! line 100
	fsw	f0, 16(s0)	! line 100
	ret
vecscale.2570:
	flw	f1, 0(s0)	! line 107
	fmul	f1, f1, f0	! line 107
	fsw	f1, 0(s0)	! line 107
	flw	f1, 8(s0)	! line 108
	fmul	f1, f1, f0	! line 108
	fsw	f1, 8(s0)	! line 108
	flw	f1, 16(s0)	! line 109
	fmul	f0, f1, f0	! line 109
	fsw	f0, 16(s0)	! line 109
	ret
vecaccumv.2573:
	flw	f0, 0(s0)	! line 114
	flw	f1, 0(s1)	! line 114
	flw	f2, 0(s2)	! line 114
	fmul	f1, f1, f2	! line 114
	fadd	f0, f0, f1	! line 114
	fsw	f0, 0(s0)	! line 114
	flw	f0, 8(s0)	! line 115
	flw	f1, 8(s1)	! line 115
	flw	f2, 8(s2)	! line 115
	fmul	f1, f1, f2	! line 115
	fadd	f0, f0, f1	! line 115
	fsw	f0, 8(s0)	! line 115
	flw	f0, 16(s0)	! line 116
	flw	f1, 16(s1)	! line 116
	flw	f2, 16(s2)	! line 116
	fmul	f1, f1, f2	! line 116
	fadd	f0, f0, f1	! line 116
	fsw	f0, 16(s0)	! line 116
	ret
o_texturetype.2577:
	lw	s0, 0(s0)	! line 123-128
	ret
o_form.2579:
	lw	s0, 4(s0)	! line 133-138
	ret
o_reflectiontype.2581:
	lw	s0, 8(s0)	! line 143-148
	ret
o_isinvert.2583:
	lw	s0, 24(s0)	! line 153-157
	ret
o_isrot.2585:
	lw	s0, 12(s0)	! line 162-166
	ret
o_param_a.2587:
	lw	s0, 16(s0)	! line 171-176
	flw	f0, 0(s0)	! line 176
	ret
o_param_b.2589:
	lw	s0, 16(s0)	! line 181-186
	flw	f0, 8(s0)	! line 186
	ret
o_param_c.2591:
	lw	s0, 16(s0)	! line 191-196
	flw	f0, 16(s0)	! line 196
	ret
o_param_abc.2593:
	lw	s0, 16(s0)	! line 201-206
	ret
o_param_x.2595:
	lw	s0, 20(s0)	! line 211-216
	flw	f0, 0(s0)	! line 216
	ret
o_param_y.2597:
	lw	s0, 20(s0)	! line 221-226
	flw	f0, 8(s0)	! line 226
	ret
o_param_z.2599:
	lw	s0, 20(s0)	! line 231-236
	flw	f0, 16(s0)	! line 236
	ret
o_diffuse.2601:
	lw	s0, 28(s0)	! line 241-246
	flw	f0, 0(s0)	! line 246
	ret
o_hilight.2603:
	lw	s0, 28(s0)	! line 251-256
	flw	f0, 8(s0)	! line 256
	ret
o_color_red.2605:
	lw	s0, 32(s0)	! line 261-266
	flw	f0, 0(s0)	! line 266
	ret
o_color_green.2607:
	lw	s0, 32(s0)	! line 271-276
	flw	f0, 8(s0)	! line 276
	ret
o_color_blue.2609:
	lw	s0, 32(s0)	! line 281-286
	flw	f0, 16(s0)	! line 286
	ret
o_param_r1.2611:
	lw	s0, 36(s0)	! line 291-296
	flw	f0, 0(s0)	! line 296
	ret
o_param_r2.2613:
	lw	s0, 36(s0)	! line 301-306
	flw	f0, 8(s0)	! line 306
	ret
o_param_r3.2615:
	lw	s0, 36(s0)	! line 311-316
	flw	f0, 16(s0)	! line 316
	ret
o_param_ctbl.2617:
	lw	s0, 40(s0)	! line 322-327
	ret
p_rgb.2619:
	lw	s0, 0(s0)	! line 334-336
	ret
p_intersection_points.2621:
	lw	s0, 4(s0)	! line 341-343
	ret
p_surface_ids.2623:
	lw	s0, 8(s0)	! line 349-351
	ret
p_calc_diffuse.2625:
	lw	s0, 12(s0)	! line 356-358
	ret
p_energy.2627:
	lw	s0, 16(s0)	! line 363-365
	ret
p_received_ray_20percent.2629:
	lw	s0, 20(s0)	! line 370-372
	ret
p_group_id.2631:
	lw	s0, 24(s0)	! line 379-381
	lw	s0, 0(s0)	! line 381
	ret
p_set_group_id.2633:
	lw	s0, 24(s0)	! line 386-388
	sw	s1, 0(s0)	! line 388
	ret
p_nvectors.2636:
	lw	s0, 28(s0)	! line 393-395
	ret
d_vec.2638:
	lw	s0, 0(s0)	! line 402-403
	ret
d_const.2640:
	lw	s0, 4(s0)	! line 408-409
	ret
r_surface_id.2642:
	lw	s0, 0(s0)	! line 416-417
	ret
r_dvec.2644:
	lw	s0, 4(s0)	! line 422-423
	ret
r_bright.2646:
	flw	f0, 8(s0)	! line 428-429
	ret
rad.2648:
	li	tmp, l.6243
	flw	f1, 0(tmp)	! line 436
	fmul	f0, f0, f1	! line 436
	ret
read_screen_settings.2650:
	lw	s0, 28(t7)	! line 0
	lw	s1, 24(t7)	! line 0
	lw	s2, 20(t7)	! line 0
	lw	t0, 16(t7)	! line 0
	lw	t1, 12(t7)	! line 0
	lw	t2, 8(t7)	! line 0
	lw	t3, 4(t7)	! line 0
	sw	s0, 0(sp)	! line 443
	sw	t0, 4(sp)	! line 443
	sw	t1, 8(sp)	! line 443
	sw	s2, 12(sp)	! line 443
	sw	s1, 16(sp)	! line 443
	sw	t3, 20(sp)	! line 443
	sw	t2, 24(sp)	! line 443
	mv	tmp, ra	! line 443
	sw	tmp, 28(sp)	! line 443
	addi	sp, sp, 32	! line 443
	jal	ra, min_caml_read_float	! line 443
	subi	sp, sp, 32	! line 443
	lw	tmp, 28(sp)	! line 443
	mv	ra, tmp	! line 443
	lw	s0, 24(sp)	! line 443
	fsw	f0, 0(s0)	! line 443
	mv	tmp, ra	! line 444
	sw	tmp, 28(sp)	! line 444
	addi	sp, sp, 32	! line 444
	jal	ra, min_caml_read_float	! line 444
	subi	sp, sp, 32	! line 444
	lw	tmp, 28(sp)	! line 444
	mv	ra, tmp	! line 444
	lw	s0, 24(sp)	! line 444
	fsw	f0, 8(s0)	! line 444
	mv	tmp, ra	! line 445
	sw	tmp, 28(sp)	! line 445
	addi	sp, sp, 32	! line 445
	jal	ra, min_caml_read_float	! line 445
	subi	sp, sp, 32	! line 445
	lw	tmp, 28(sp)	! line 445
	mv	ra, tmp	! line 445
	lw	s0, 24(sp)	! line 445
	fsw	f0, 16(s0)	! line 445
	mv	tmp, ra	! line 447
	sw	tmp, 28(sp)	! line 447
	addi	sp, sp, 32	! line 447
	jal	ra, min_caml_read_float	! line 447
	subi	sp, sp, 32	! line 447
	lw	tmp, 28(sp)	! line 447
	mv	ra, tmp	! line 447
	mv	tmp, ra	! line 447
	sw	tmp, 28(sp)	! line 447
	addi	sp, sp, 32	! line 447
	jal	ra, rad.2648	! line 447
	subi	sp, sp, 32	! line 447
	lw	tmp, 28(sp)	! line 447
	mv	ra, tmp	! line 447
	lw	t7, 20(sp)	! line 448
	fsw	f0, 32(sp)	! line 448
	mv	tmp, ra	! line 448
	sw	tmp, 44(sp)	! line 448
	addi	sp, sp, 48	! line 448
	lw	tmp, 0(t7)	! line 448
	jalr	ra, 0(tmp)	! line 448
	subi	sp, sp, 48	! line 448
	lw	tmp, 44(sp)	! line 448
	mv	ra, tmp	! line 448
	flw	f1, 32(sp)	! line 449
	lw	t7, 16(sp)	! line 449
	fsw	f0, 40(sp)	! line 449
	mv	tmp, ra	! line 449
	fmv	f0, f1	! line 449
	sw	tmp, 52(sp)	! line 449
	addi	sp, sp, 56	! line 449
	lw	tmp, 0(t7)	! line 449
	jalr	ra, 0(tmp)	! line 449
	subi	sp, sp, 56	! line 449
	lw	tmp, 52(sp)	! line 449
	mv	ra, tmp	! line 449
	fsw	f0, 48(sp)	! line 450
	mv	tmp, ra	! line 450
	sw	tmp, 60(sp)	! line 450
	addi	sp, sp, 64	! line 450
	jal	ra, min_caml_read_float	! line 450
	subi	sp, sp, 64	! line 450
	lw	tmp, 60(sp)	! line 450
	mv	ra, tmp	! line 450
	mv	tmp, ra	! line 450
	sw	tmp, 60(sp)	! line 450
	addi	sp, sp, 64	! line 450
	jal	ra, rad.2648	! line 450
	subi	sp, sp, 64	! line 450
	lw	tmp, 60(sp)	! line 450
	mv	ra, tmp	! line 450
	lw	t7, 20(sp)	! line 451
	fsw	f0, 56(sp)	! line 451
	mv	tmp, ra	! line 451
	sw	tmp, 68(sp)	! line 451
	addi	sp, sp, 72	! line 451
	lw	tmp, 0(t7)	! line 451
	jalr	ra, 0(tmp)	! line 451
	subi	sp, sp, 72	! line 451
	lw	tmp, 68(sp)	! line 451
	mv	ra, tmp	! line 451
	flw	f1, 56(sp)	! line 452
	lw	t7, 16(sp)	! line 452
	fsw	f0, 64(sp)	! line 452
	mv	tmp, ra	! line 452
	fmv	f0, f1	! line 452
	sw	tmp, 76(sp)	! line 452
	addi	sp, sp, 80	! line 452
	lw	tmp, 0(t7)	! line 452
	jalr	ra, 0(tmp)	! line 452
	subi	sp, sp, 80	! line 452
	lw	tmp, 76(sp)	! line 452
	mv	ra, tmp	! line 452
	flw	f1, 40(sp)	! line 454
	fmul	f2, f1, f0	! line 454
	li	tmp, l.6247
	flw	f3, 0(tmp)	! line 454
	fmul	f2, f2, f3	! line 454
	lw	s0, 12(sp)	! line 454
	fsw	f2, 0(s0)	! line 454
	li	tmp, l.6249
	flw	f2, 0(tmp)	! line 455
	flw	f3, 48(sp)	! line 455
	fmul	f2, f2, f3	! line 455
	fsw	f2, 8(s0)	! line 455
	flw	f2, 64(sp)	! line 456
	fmul	f4, f1, f2	! line 456
	li	tmp, l.6247
	flw	f5, 0(tmp)	! line 456
	fmul	f4, f4, f5	! line 456
	fsw	f4, 16(s0)	! line 456
	lw	s1, 8(sp)	! line 458
	fsw	f2, 0(s1)	! line 458
	li	tmp, l.6142
	flw	f4, 0(tmp)	! line 459
	fsw	f4, 8(s1)	! line 459
	fsw	f0, 72(sp)	! line 460
	mv	tmp, ra	! line 460
	sw	tmp, 84(sp)	! line 460
	addi	sp, sp, 88	! line 460
	jal	ra, min_caml_fneg	! line 460
	subi	sp, sp, 88	! line 460
	lw	tmp, 84(sp)	! line 460
	mv	ra, tmp	! line 460
	lw	s0, 8(sp)	! line 460
	fsw	f0, 16(s0)	! line 460
	flw	f0, 48(sp)	! line 462
	mv	tmp, ra	! line 462
	sw	tmp, 84(sp)	! line 462
	addi	sp, sp, 88	! line 462
	jal	ra, min_caml_fneg	! line 462
	subi	sp, sp, 88	! line 462
	lw	tmp, 84(sp)	! line 462
	mv	ra, tmp	! line 462
	flw	f1, 72(sp)	! line 462
	fmul	f0, f0, f1	! line 462
	lw	s0, 4(sp)	! line 462
	fsw	f0, 0(s0)	! line 462
	flw	f0, 40(sp)	! line 463
	mv	tmp, ra	! line 463
	sw	tmp, 84(sp)	! line 463
	addi	sp, sp, 88	! line 463
	jal	ra, min_caml_fneg	! line 463
	subi	sp, sp, 88	! line 463
	lw	tmp, 84(sp)	! line 463
	mv	ra, tmp	! line 463
	lw	s0, 4(sp)	! line 463
	fsw	f0, 8(s0)	! line 463
	flw	f0, 48(sp)	! line 464
	mv	tmp, ra	! line 464
	sw	tmp, 84(sp)	! line 464
	addi	sp, sp, 88	! line 464
	jal	ra, min_caml_fneg	! line 464
	subi	sp, sp, 88	! line 464
	lw	tmp, 84(sp)	! line 464
	mv	ra, tmp	! line 464
	flw	f1, 64(sp)	! line 464
	fmul	f0, f0, f1	! line 464
	lw	s0, 4(sp)	! line 464
	fsw	f0, 16(s0)	! line 464
	lw	s0, 24(sp)	! line 466
	flw	f0, 0(s0)	! line 466
	lw	s1, 12(sp)	! line 466
	flw	f1, 0(s1)	! line 466
	fsub	f0, f0, f1	! line 466
	lw	s2, 0(sp)	! line 466
	fsw	f0, 0(s2)	! line 466
	flw	f0, 8(s0)	! line 467
	flw	f1, 8(s1)	! line 467
	fsub	f0, f0, f1	! line 467
	fsw	f0, 8(s2)	! line 467
	flw	f0, 16(s0)	! line 468
	flw	f1, 16(s1)	! line 468
	fsub	f0, f0, f1	! line 468
	fsw	f0, 16(s2)	! line 468
	ret
read_light.2652:
	lw	s0, 16(t7)	! line 0
	lw	s1, 12(t7)	! line 0
	lw	s2, 8(t7)	! line 0
	lw	t0, 4(t7)	! line 0
	sw	t0, 0(sp)	! line 475
	sw	s2, 4(sp)	! line 475
	sw	s1, 8(sp)	! line 475
	sw	s0, 12(sp)	! line 475
	mv	tmp, ra	! line 475
	sw	tmp, 20(sp)	! line 475
	addi	sp, sp, 24	! line 475
	jal	ra, min_caml_read_int	! line 475
	subi	sp, sp, 24	! line 475
	lw	tmp, 20(sp)	! line 475
	mv	ra, tmp	! line 475
	mv	tmp, ra	! line 478
	sw	tmp, 20(sp)	! line 478
	addi	sp, sp, 24	! line 478
	jal	ra, min_caml_read_float	! line 478
	subi	sp, sp, 24	! line 478
	lw	tmp, 20(sp)	! line 478
	mv	ra, tmp	! line 478
	mv	tmp, ra	! line 478
	sw	tmp, 20(sp)	! line 478
	addi	sp, sp, 24	! line 478
	jal	ra, rad.2648	! line 478
	subi	sp, sp, 24	! line 478
	lw	tmp, 20(sp)	! line 478
	mv	ra, tmp	! line 478
	lw	t7, 12(sp)	! line 479
	fsw	f0, 16(sp)	! line 479
	mv	tmp, ra	! line 479
	sw	tmp, 28(sp)	! line 479
	addi	sp, sp, 32	! line 479
	lw	tmp, 0(t7)	! line 479
	jalr	ra, 0(tmp)	! line 479
	subi	sp, sp, 32	! line 479
	lw	tmp, 28(sp)	! line 479
	mv	ra, tmp	! line 479
	mv	tmp, ra	! line 480
	sw	tmp, 28(sp)	! line 480
	addi	sp, sp, 32	! line 480
	jal	ra, min_caml_fneg	! line 480
	subi	sp, sp, 32	! line 480
	lw	tmp, 28(sp)	! line 480
	mv	ra, tmp	! line 480
	lw	s0, 8(sp)	! line 480
	fsw	f0, 8(s0)	! line 480
	mv	tmp, ra	! line 481
	sw	tmp, 28(sp)	! line 481
	addi	sp, sp, 32	! line 481
	jal	ra, min_caml_read_float	! line 481
	subi	sp, sp, 32	! line 481
	lw	tmp, 28(sp)	! line 481
	mv	ra, tmp	! line 481
	mv	tmp, ra	! line 481
	sw	tmp, 28(sp)	! line 481
	addi	sp, sp, 32	! line 481
	jal	ra, rad.2648	! line 481
	subi	sp, sp, 32	! line 481
	lw	tmp, 28(sp)	! line 481
	mv	ra, tmp	! line 481
	flw	f1, 16(sp)	! line 482
	lw	t7, 4(sp)	! line 482
	fsw	f0, 24(sp)	! line 482
	mv	tmp, ra	! line 482
	fmv	f0, f1	! line 482
	sw	tmp, 36(sp)	! line 482
	addi	sp, sp, 40	! line 482
	lw	tmp, 0(t7)	! line 482
	jalr	ra, 0(tmp)	! line 482
	subi	sp, sp, 40	! line 482
	lw	tmp, 36(sp)	! line 482
	mv	ra, tmp	! line 482
	flw	f1, 24(sp)	! line 483
	lw	t7, 12(sp)	! line 483
	fsw	f0, 32(sp)	! line 483
	mv	tmp, ra	! line 483
	fmv	f0, f1	! line 483
	sw	tmp, 44(sp)	! line 483
	addi	sp, sp, 48	! line 483
	lw	tmp, 0(t7)	! line 483
	jalr	ra, 0(tmp)	! line 483
	subi	sp, sp, 48	! line 483
	lw	tmp, 44(sp)	! line 483
	mv	ra, tmp	! line 483
	flw	f1, 32(sp)	! line 484
	fmul	f0, f1, f0	! line 484
	lw	s0, 8(sp)	! line 484
	fsw	f0, 0(s0)	! line 484
	flw	f0, 24(sp)	! line 485
	lw	t7, 4(sp)	! line 485
	mv	tmp, ra	! line 485
	sw	tmp, 44(sp)	! line 485
	addi	sp, sp, 48	! line 485
	lw	tmp, 0(t7)	! line 485
	jalr	ra, 0(tmp)	! line 485
	subi	sp, sp, 48	! line 485
	lw	tmp, 44(sp)	! line 485
	mv	ra, tmp	! line 485
	flw	f1, 32(sp)	! line 486
	fmul	f0, f1, f0	! line 486
	lw	s0, 8(sp)	! line 486
	fsw	f0, 16(s0)	! line 486
	mv	tmp, ra	! line 487
	sw	tmp, 44(sp)	! line 487
	addi	sp, sp, 48	! line 487
	jal	ra, min_caml_read_float	! line 487
	subi	sp, sp, 48	! line 487
	lw	tmp, 44(sp)	! line 487
	mv	ra, tmp	! line 487
	lw	s0, 0(sp)	! line 487
	fsw	f0, 0(s0)	! line 487
	ret
rotate_quadratic_matrix.2654:
	lw	s2, 8(t7)	! line 0
	lw	t7, 4(t7)	! line 0
	flw	f0, 0(s1)	! line 497
	sw	s0, 0(sp)	! line 497
	sw	t7, 4(sp)	! line 497
	sw	s2, 8(sp)	! line 497
	sw	s1, 12(sp)	! line 497
	mv	tmp, ra	! line 497
	sw	tmp, 20(sp)	! line 497
	addi	sp, sp, 24	! line 497
	lw	tmp, 0(t7)	! line 497
	jalr	ra, 0(tmp)	! line 497
	subi	sp, sp, 24	! line 497
	lw	tmp, 20(sp)	! line 497
	mv	ra, tmp	! line 497
	lw	s0, 12(sp)	! line 498
	flw	f1, 0(s0)	! line 498
	lw	t7, 8(sp)	! line 498
	fsw	f0, 16(sp)	! line 498
	mv	tmp, ra	! line 498
	fmv	f0, f1	! line 498
	sw	tmp, 28(sp)	! line 498
	addi	sp, sp, 32	! line 498
	lw	tmp, 0(t7)	! line 498
	jalr	ra, 0(tmp)	! line 498
	subi	sp, sp, 32	! line 498
	lw	tmp, 28(sp)	! line 498
	mv	ra, tmp	! line 498
	lw	s0, 12(sp)	! line 499
	flw	f1, 8(s0)	! line 499
	lw	t7, 4(sp)	! line 499
	fsw	f0, 24(sp)	! line 499
	mv	tmp, ra	! line 499
	fmv	f0, f1	! line 499
	sw	tmp, 36(sp)	! line 499
	addi	sp, sp, 40	! line 499
	lw	tmp, 0(t7)	! line 499
	jalr	ra, 0(tmp)	! line 499
	subi	sp, sp, 40	! line 499
	lw	tmp, 36(sp)	! line 499
	mv	ra, tmp	! line 499
	lw	s0, 12(sp)	! line 500
	flw	f1, 8(s0)	! line 500
	lw	t7, 8(sp)	! line 500
	fsw	f0, 32(sp)	! line 500
	mv	tmp, ra	! line 500
	fmv	f0, f1	! line 500
	sw	tmp, 44(sp)	! line 500
	addi	sp, sp, 48	! line 500
	lw	tmp, 0(t7)	! line 500
	jalr	ra, 0(tmp)	! line 500
	subi	sp, sp, 48	! line 500
	lw	tmp, 44(sp)	! line 500
	mv	ra, tmp	! line 500
	lw	s0, 12(sp)	! line 501
	flw	f1, 16(s0)	! line 501
	lw	t7, 4(sp)	! line 501
	fsw	f0, 40(sp)	! line 501
	mv	tmp, ra	! line 501
	fmv	f0, f1	! line 501
	sw	tmp, 52(sp)	! line 501
	addi	sp, sp, 56	! line 501
	lw	tmp, 0(t7)	! line 501
	jalr	ra, 0(tmp)	! line 501
	subi	sp, sp, 56	! line 501
	lw	tmp, 52(sp)	! line 501
	mv	ra, tmp	! line 501
	lw	s0, 12(sp)	! line 502
	flw	f1, 16(s0)	! line 502
	lw	t7, 8(sp)	! line 502
	fsw	f0, 48(sp)	! line 502
	mv	tmp, ra	! line 502
	fmv	f0, f1	! line 502
	sw	tmp, 60(sp)	! line 502
	addi	sp, sp, 64	! line 502
	lw	tmp, 0(t7)	! line 502
	jalr	ra, 0(tmp)	! line 502
	subi	sp, sp, 64	! line 502
	lw	tmp, 60(sp)	! line 502
	mv	ra, tmp	! line 502
	flw	f1, 48(sp)	! line 504
	flw	f2, 32(sp)	! line 504
	fmul	f3, f2, f1	! line 504
	flw	f4, 40(sp)	! line 505
	flw	f5, 24(sp)	! line 505
	fmul	f6, f5, f4	! line 505
	fmul	f7, f6, f1	! line 505
	flw	f8, 16(sp)	! line 505
	fmul	f9, f8, f0	! line 505
	fsub	f7, f7, f9	! line 505
	fmul	f9, f8, f4	! line 506
	fmul	f10, f9, f1	! line 506
	fmul	f11, f5, f0	! line 506
	fadd	f10, f10, f11	! line 506
	fmul	f11, f2, f0	! line 508
	fmul	f6, f6, f0	! line 509
	fmul	f12, f8, f1	! line 509
	fadd	f6, f6, f12	! line 509
	fmul	f0, f9, f0	! line 510
	fmul	f1, f1, f5	! line 510
	fsub	f0, f0, f1	! line 510
	fsw	f0, 56(sp)	! line 512
	fsw	f10, 64(sp)	! line 512
	fsw	f6, 72(sp)	! line 512
	fsw	f7, 80(sp)	! line 512
	fsw	f11, 88(sp)	! line 512
	fsw	f3, 96(sp)	! line 512
	mv	tmp, ra	! line 512
	fmv	f0, f4	! line 512
	sw	tmp, 108(sp)	! line 512
	addi	sp, sp, 112	! line 512
	jal	ra, min_caml_fneg	! line 512
	subi	sp, sp, 112	! line 512
	lw	tmp, 108(sp)	! line 512
	mv	ra, tmp	! line 512
	flw	f1, 24(sp)	! line 513
	flw	f2, 32(sp)	! line 513
	fmul	f1, f2, f1	! line 513
	flw	f3, 16(sp)	! line 514
	fmul	f2, f3, f2	! line 514
	lw	s0, 0(sp)	! line 517
	flw	f3, 0(s0)	! line 517
	flw	f4, 8(s0)	! line 518
	flw	f5, 16(s0)	! line 519
	flw	f6, 96(sp)	! line 524
	fsw	f2, 104(sp)	! line 524
	fsw	f1, 112(sp)	! line 524
	fsw	f5, 120(sp)	! line 524
	fsw	f0, 128(sp)	! line 524
	fsw	f4, 136(sp)	! line 524
	fsw	f3, 144(sp)	! line 524
	mv	tmp, ra	! line 524
	fmv	f0, f6	! line 524
	sw	tmp, 156(sp)	! line 524
	addi	sp, sp, 160	! line 524
	jal	ra, min_caml_fsqr	! line 524
	subi	sp, sp, 160	! line 524
	lw	tmp, 156(sp)	! line 524
	mv	ra, tmp	! line 524
	flw	f1, 144(sp)	! line 524
	fmul	f0, f0, f1	! line 524
	flw	f2, 88(sp)	! line 524
	fsw	f0, 152(sp)	! line 524
	mv	tmp, ra	! line 524
	fmv	f0, f2	! line 524
	sw	tmp, 164(sp)	! line 524
	addi	sp, sp, 168	! line 524
	jal	ra, min_caml_fsqr	! line 524
	subi	sp, sp, 168	! line 524
	lw	tmp, 164(sp)	! line 524
	mv	ra, tmp	! line 524
	flw	f1, 136(sp)	! line 524
	fmul	f0, f0, f1	! line 524
	flw	f2, 152(sp)	! line 524
	fadd	f0, f2, f0	! line 524
	flw	f2, 128(sp)	! line 524
	fsw	f0, 160(sp)	! line 524
	mv	tmp, ra	! line 524
	fmv	f0, f2	! line 524
	sw	tmp, 172(sp)	! line 524
	addi	sp, sp, 176	! line 524
	jal	ra, min_caml_fsqr	! line 524
	subi	sp, sp, 176	! line 524
	lw	tmp, 172(sp)	! line 524
	mv	ra, tmp	! line 524
	flw	f1, 120(sp)	! line 524
	fmul	f0, f0, f1	! line 524
	flw	f2, 160(sp)	! line 524
	fadd	f0, f2, f0	! line 524
	lw	s0, 0(sp)	! line 524
	fsw	f0, 0(s0)	! line 524
	flw	f0, 80(sp)	! line 525
	mv	tmp, ra	! line 525
	sw	tmp, 172(sp)	! line 525
	addi	sp, sp, 176	! line 525
	jal	ra, min_caml_fsqr	! line 525
	subi	sp, sp, 176	! line 525
	lw	tmp, 172(sp)	! line 525
	mv	ra, tmp	! line 525
	flw	f1, 144(sp)	! line 525
	fmul	f0, f0, f1	! line 525
	flw	f2, 72(sp)	! line 525
	fsw	f0, 168(sp)	! line 525
	mv	tmp, ra	! line 525
	fmv	f0, f2	! line 525
	sw	tmp, 180(sp)	! line 525
	addi	sp, sp, 184	! line 525
	jal	ra, min_caml_fsqr	! line 525
	subi	sp, sp, 184	! line 525
	lw	tmp, 180(sp)	! line 525
	mv	ra, tmp	! line 525
	flw	f1, 136(sp)	! line 525
	fmul	f0, f0, f1	! line 525
	flw	f2, 168(sp)	! line 525
	fadd	f0, f2, f0	! line 525
	flw	f2, 112(sp)	! line 525
	fsw	f0, 176(sp)	! line 525
	mv	tmp, ra	! line 525
	fmv	f0, f2	! line 525
	sw	tmp, 188(sp)	! line 525
	addi	sp, sp, 192	! line 525
	jal	ra, min_caml_fsqr	! line 525
	subi	sp, sp, 192	! line 525
	lw	tmp, 188(sp)	! line 525
	mv	ra, tmp	! line 525
	flw	f1, 120(sp)	! line 525
	fmul	f0, f0, f1	! line 525
	flw	f2, 176(sp)	! line 525
	fadd	f0, f2, f0	! line 525
	lw	s0, 0(sp)	! line 525
	fsw	f0, 8(s0)	! line 525
	flw	f0, 64(sp)	! line 526
	mv	tmp, ra	! line 526
	sw	tmp, 188(sp)	! line 526
	addi	sp, sp, 192	! line 526
	jal	ra, min_caml_fsqr	! line 526
	subi	sp, sp, 192	! line 526
	lw	tmp, 188(sp)	! line 526
	mv	ra, tmp	! line 526
	flw	f1, 144(sp)	! line 526
	fmul	f0, f0, f1	! line 526
	flw	f2, 56(sp)	! line 526
	fsw	f0, 184(sp)	! line 526
	mv	tmp, ra	! line 526
	fmv	f0, f2	! line 526
	sw	tmp, 196(sp)	! line 526
	addi	sp, sp, 200	! line 526
	jal	ra, min_caml_fsqr	! line 526
	subi	sp, sp, 200	! line 526
	lw	tmp, 196(sp)	! line 526
	mv	ra, tmp	! line 526
	flw	f1, 136(sp)	! line 526
	fmul	f0, f0, f1	! line 526
	flw	f2, 184(sp)	! line 526
	fadd	f0, f2, f0	! line 526
	flw	f2, 104(sp)	! line 526
	fsw	f0, 192(sp)	! line 526
	mv	tmp, ra	! line 526
	fmv	f0, f2	! line 526
	sw	tmp, 204(sp)	! line 526
	addi	sp, sp, 208	! line 526
	jal	ra, min_caml_fsqr	! line 526
	subi	sp, sp, 208	! line 526
	lw	tmp, 204(sp)	! line 526
	mv	ra, tmp	! line 526
	flw	f1, 120(sp)	! line 526
	fmul	f0, f0, f1	! line 526
	flw	f2, 192(sp)	! line 526
	fadd	f0, f2, f0	! line 526
	lw	s0, 0(sp)	! line 526
	fsw	f0, 16(s0)	! line 526
	li	tmp, l.6148
	flw	f0, 0(tmp)	! line 529
	flw	f2, 80(sp)	! line 529
	flw	f3, 144(sp)	! line 529
	fmul	f4, f3, f2	! line 529
	flw	f5, 64(sp)	! line 529
	fmul	f4, f4, f5	! line 529
	flw	f6, 72(sp)	! line 529
	flw	f7, 136(sp)	! line 529
	fmul	f8, f7, f6	! line 529
	flw	f9, 56(sp)	! line 529
	fmul	f8, f8, f9	! line 529
	fadd	f4, f4, f8	! line 529
	flw	f8, 112(sp)	! line 529
	fmul	f10, f1, f8	! line 529
	flw	f11, 104(sp)	! line 529
	fmul	f10, f10, f11	! line 529
	fadd	f4, f4, f10	! line 529
	fmul	f0, f0, f4	! line 529
	lw	s0, 12(sp)	! line 529
	fsw	f0, 0(s0)	! line 529
	li	tmp, l.6148
	flw	f0, 0(tmp)	! line 530
	flw	f4, 96(sp)	! line 530
	fmul	f10, f3, f4	! line 530
	fmul	f5, f10, f5	! line 530
	flw	f10, 88(sp)	! line 530
	fmul	f12, f7, f10	! line 530
	fmul	f9, f12, f9	! line 530
	fadd	f5, f5, f9	! line 530
	flw	f9, 128(sp)	! line 530
	fmul	f12, f1, f9	! line 530
	fmul	f11, f12, f11	! line 530
	fadd	f5, f5, f11	! line 530
	fmul	f0, f0, f5	! line 530
	fsw	f0, 8(s0)	! line 530
	li	tmp, l.6148
	flw	f0, 0(tmp)	! line 531
	fmul	f3, f3, f4	! line 531
	fmul	f2, f3, f2	! line 531
	fmul	f3, f7, f10	! line 531
	fmul	f3, f3, f6	! line 531
	fadd	f2, f2, f3	! line 531
	fmul	f1, f1, f9	! line 531
	fmul	f1, f1, f8	! line 531
	fadd	f1, f2, f1	! line 531
	fmul	f0, f0, f1	! line 531
	fsw	f0, 16(s0)	! line 531
	ret
read_nth_object.2657:
	lw	s1, 8(t7)	! line 0
	lw	s2, 4(t7)	! line 0
	sw	s1, 0(sp)	! line 538
	sw	s2, 4(sp)	! line 538
	sw	s0, 8(sp)	! line 538
	mv	tmp, ra	! line 538
	sw	tmp, 12(sp)	! line 538
	addi	sp, sp, 16	! line 538
	jal	ra, min_caml_read_int	! line 538
	subi	sp, sp, 16	! line 538
	lw	tmp, 12(sp)	! line 538
	mv	ra, tmp	! line 538
	li	s1, -1	! line 539
	bne	s0, s1, beq_else.9095	! line 539-615
	li	s0, 0	! line 615
	ret
beq_else.9095:
	sw	s0, 12(sp)	! line 541
	mv	tmp, ra	! line 541
	sw	tmp, 20(sp)	! line 541
	addi	sp, sp, 24	! line 541
	jal	ra, min_caml_read_int	! line 541
	subi	sp, sp, 24	! line 541
	lw	tmp, 20(sp)	! line 541
	mv	ra, tmp	! line 541
	sw	s0, 16(sp)	! line 542
	mv	tmp, ra	! line 542
	sw	tmp, 20(sp)	! line 542
	addi	sp, sp, 24	! line 542
	jal	ra, min_caml_read_int	! line 542
	subi	sp, sp, 24	! line 542
	lw	tmp, 20(sp)	! line 542
	mv	ra, tmp	! line 542
	sw	s0, 20(sp)	! line 543
	mv	tmp, ra	! line 543
	sw	tmp, 28(sp)	! line 543
	addi	sp, sp, 32	! line 543
	jal	ra, min_caml_read_int	! line 543
	subi	sp, sp, 32	! line 543
	lw	tmp, 28(sp)	! line 543
	mv	ra, tmp	! line 543
	li	s1, 3	! line 545
	li	tmp, l.6142
	flw	f0, 0(tmp)	! line 545
	sw	s0, 24(sp)	! line 545
	mv	tmp, ra	! line 545
	mv	s0, s1	! line 545
	sw	tmp, 28(sp)	! line 545
	addi	sp, sp, 32	! line 545
	jal	ra, min_caml_create_float_array	! line 545
	subi	sp, sp, 32	! line 545
	lw	tmp, 28(sp)	! line 545
	mv	ra, tmp	! line 545
	sw	s0, 28(sp)	! line 546
	mv	tmp, ra	! line 546
	sw	tmp, 36(sp)	! line 546
	addi	sp, sp, 40	! line 546
	jal	ra, min_caml_read_float	! line 546
	subi	sp, sp, 40	! line 546
	lw	tmp, 36(sp)	! line 546
	mv	ra, tmp	! line 546
	lw	s0, 28(sp)	! line 546
	fsw	f0, 0(s0)	! line 546
	mv	tmp, ra	! line 547
	sw	tmp, 36(sp)	! line 547
	addi	sp, sp, 40	! line 547
	jal	ra, min_caml_read_float	! line 547
	subi	sp, sp, 40	! line 547
	lw	tmp, 36(sp)	! line 547
	mv	ra, tmp	! line 547
	lw	s0, 28(sp)	! line 547
	fsw	f0, 8(s0)	! line 547
	mv	tmp, ra	! line 548
	sw	tmp, 36(sp)	! line 548
	addi	sp, sp, 40	! line 548
	jal	ra, min_caml_read_float	! line 548
	subi	sp, sp, 40	! line 548
	lw	tmp, 36(sp)	! line 548
	mv	ra, tmp	! line 548
	lw	s0, 28(sp)	! line 548
	fsw	f0, 16(s0)	! line 548
	li	s1, 3	! line 550
	li	tmp, l.6142
	flw	f0, 0(tmp)	! line 550
	mv	tmp, ra	! line 550
	mv	s0, s1	! line 550
	sw	tmp, 36(sp)	! line 550
	addi	sp, sp, 40	! line 550
	jal	ra, min_caml_create_float_array	! line 550
	subi	sp, sp, 40	! line 550
	lw	tmp, 36(sp)	! line 550
	mv	ra, tmp	! line 550
	sw	s0, 32(sp)	! line 551
	mv	tmp, ra	! line 551
	sw	tmp, 36(sp)	! line 551
	addi	sp, sp, 40	! line 551
	jal	ra, min_caml_read_float	! line 551
	subi	sp, sp, 40	! line 551
	lw	tmp, 36(sp)	! line 551
	mv	ra, tmp	! line 551
	lw	s0, 32(sp)	! line 551
	fsw	f0, 0(s0)	! line 551
	mv	tmp, ra	! line 552
	sw	tmp, 36(sp)	! line 552
	addi	sp, sp, 40	! line 552
	jal	ra, min_caml_read_float	! line 552
	subi	sp, sp, 40	! line 552
	lw	tmp, 36(sp)	! line 552
	mv	ra, tmp	! line 552
	lw	s0, 32(sp)	! line 552
	fsw	f0, 8(s0)	! line 552
	mv	tmp, ra	! line 553
	sw	tmp, 36(sp)	! line 553
	addi	sp, sp, 40	! line 553
	jal	ra, min_caml_read_float	! line 553
	subi	sp, sp, 40	! line 553
	lw	tmp, 36(sp)	! line 553
	mv	ra, tmp	! line 553
	lw	s0, 32(sp)	! line 553
	fsw	f0, 16(s0)	! line 553
	mv	tmp, ra	! line 555
	sw	tmp, 36(sp)	! line 555
	addi	sp, sp, 40	! line 555
	jal	ra, min_caml_read_float	! line 555
	subi	sp, sp, 40	! line 555
	lw	tmp, 36(sp)	! line 555
	mv	ra, tmp	! line 555
	mv	tmp, ra	! line 555
	sw	tmp, 36(sp)	! line 555
	addi	sp, sp, 40	! line 555
	jal	ra, min_caml_fisneg	! line 555
	subi	sp, sp, 40	! line 555
	lw	tmp, 36(sp)	! line 555
	mv	ra, tmp	! line 555
	li	s1, 2	! line 557
	li	tmp, l.6142
	flw	f0, 0(tmp)	! line 557
	sw	s0, 36(sp)	! line 557
	mv	tmp, ra	! line 557
	mv	s0, s1	! line 557
	sw	tmp, 44(sp)	! line 557
	addi	sp, sp, 48	! line 557
	jal	ra, min_caml_create_float_array	! line 557
	subi	sp, sp, 48	! line 557
	lw	tmp, 44(sp)	! line 557
	mv	ra, tmp	! line 557
	sw	s0, 40(sp)	! line 558
	mv	tmp, ra	! line 558
	sw	tmp, 44(sp)	! line 558
	addi	sp, sp, 48	! line 558
	jal	ra, min_caml_read_float	! line 558
	subi	sp, sp, 48	! line 558
	lw	tmp, 44(sp)	! line 558
	mv	ra, tmp	! line 558
	lw	s0, 40(sp)	! line 558
	fsw	f0, 0(s0)	! line 558
	mv	tmp, ra	! line 559
	sw	tmp, 44(sp)	! line 559
	addi	sp, sp, 48	! line 559
	jal	ra, min_caml_read_float	! line 559
	subi	sp, sp, 48	! line 559
	lw	tmp, 44(sp)	! line 559
	mv	ra, tmp	! line 559
	lw	s0, 40(sp)	! line 559
	fsw	f0, 8(s0)	! line 559
	li	s1, 3	! line 561
	li	tmp, l.6142
	flw	f0, 0(tmp)	! line 561
	mv	tmp, ra	! line 561
	mv	s0, s1	! line 561
	sw	tmp, 44(sp)	! line 561
	addi	sp, sp, 48	! line 561
	jal	ra, min_caml_create_float_array	! line 561
	subi	sp, sp, 48	! line 561
	lw	tmp, 44(sp)	! line 561
	mv	ra, tmp	! line 561
	sw	s0, 44(sp)	! line 562
	mv	tmp, ra	! line 562
	sw	tmp, 52(sp)	! line 562
	addi	sp, sp, 56	! line 562
	jal	ra, min_caml_read_float	! line 562
	subi	sp, sp, 56	! line 562
	lw	tmp, 52(sp)	! line 562
	mv	ra, tmp	! line 562
	lw	s0, 44(sp)	! line 562
	fsw	f0, 0(s0)	! line 562
	mv	tmp, ra	! line 563
	sw	tmp, 52(sp)	! line 563
	addi	sp, sp, 56	! line 563
	jal	ra, min_caml_read_float	! line 563
	subi	sp, sp, 56	! line 563
	lw	tmp, 52(sp)	! line 563
	mv	ra, tmp	! line 563
	lw	s0, 44(sp)	! line 563
	fsw	f0, 8(s0)	! line 563
	mv	tmp, ra	! line 564
	sw	tmp, 52(sp)	! line 564
	addi	sp, sp, 56	! line 564
	jal	ra, min_caml_read_float	! line 564
	subi	sp, sp, 56	! line 564
	lw	tmp, 52(sp)	! line 564
	mv	ra, tmp	! line 564
	lw	s0, 44(sp)	! line 564
	fsw	f0, 16(s0)	! line 564
	li	s1, 3	! line 566
	li	tmp, l.6142
	flw	f0, 0(tmp)	! line 566
	mv	tmp, ra	! line 566
	mv	s0, s1	! line 566
	sw	tmp, 52(sp)	! line 566
	addi	sp, sp, 56	! line 566
	jal	ra, min_caml_create_float_array	! line 566
	subi	sp, sp, 56	! line 566
	lw	tmp, 52(sp)	! line 566
	mv	ra, tmp	! line 566
	li	s1, 0	! line 567
	lw	s2, 24(sp)	! line 567-573
	bne	s2, s1, beq_else.9096	! line 567-573
	jal	x0, beq_cont.9097	! line 567-573
beq_else.9096:
	sw	s0, 48(sp)	! line 569
	mv	tmp, ra	! line 569
	sw	tmp, 52(sp)	! line 569
	addi	sp, sp, 56	! line 569
	jal	ra, min_caml_read_float	! line 569
	subi	sp, sp, 56	! line 569
	lw	tmp, 52(sp)	! line 569
	mv	ra, tmp	! line 569
	mv	tmp, ra	! line 569
	sw	tmp, 52(sp)	! line 569
	addi	sp, sp, 56	! line 569
	jal	ra, rad.2648	! line 569
	subi	sp, sp, 56	! line 569
	lw	tmp, 52(sp)	! line 569
	mv	ra, tmp	! line 569
	lw	s0, 48(sp)	! line 569
	fsw	f0, 0(s0)	! line 569
	mv	tmp, ra	! line 570
	sw	tmp, 52(sp)	! line 570
	addi	sp, sp, 56	! line 570
	jal	ra, min_caml_read_float	! line 570
	subi	sp, sp, 56	! line 570
	lw	tmp, 52(sp)	! line 570
	mv	ra, tmp	! line 570
	mv	tmp, ra	! line 570
	sw	tmp, 52(sp)	! line 570
	addi	sp, sp, 56	! line 570
	jal	ra, rad.2648	! line 570
	subi	sp, sp, 56	! line 570
	lw	tmp, 52(sp)	! line 570
	mv	ra, tmp	! line 570
	lw	s0, 48(sp)	! line 570
	fsw	f0, 8(s0)	! line 570
	mv	tmp, ra	! line 571
	sw	tmp, 52(sp)	! line 571
	addi	sp, sp, 56	! line 571
	jal	ra, min_caml_read_float	! line 571
	subi	sp, sp, 56	! line 571
	lw	tmp, 52(sp)	! line 571
	mv	ra, tmp	! line 571
	mv	tmp, ra	! line 571
	sw	tmp, 52(sp)	! line 571
	addi	sp, sp, 56	! line 571
	jal	ra, rad.2648	! line 571
	subi	sp, sp, 56	! line 571
	lw	tmp, 52(sp)	! line 571
	mv	ra, tmp	! line 571
	lw	s0, 48(sp)	! line 571
	fsw	f0, 16(s0)	! line 571
beq_cont.9097:
	li	s1, 2	! line 578
	lw	s2, 16(sp)	! line 578
	bne	s2, s1, beq_else.9098	! line 578
	li	s1, 1	! line 578
	jal	x0, beq_cont.9099	! line 578
beq_else.9098:
	lw	s1, 36(sp)	! line 578
beq_cont.9099:
	li	t0, 4	! line 579
	li	tmp, l.6142
	flw	f0, 0(tmp)	! line 579
	sw	s1, 52(sp)	! line 579
	sw	s0, 48(sp)	! line 579
	mv	tmp, ra	! line 579
	mv	s0, t0	! line 579
	sw	tmp, 60(sp)	! line 579
	addi	sp, sp, 64	! line 579
	jal	ra, min_caml_create_float_array	! line 579
	subi	sp, sp, 64	! line 579
	lw	tmp, 60(sp)	! line 579
	mv	ra, tmp	! line 579
	mv	s1, hp	! line 582-588
	addi	hp, hp, 48	! line 582-588
	sw	s0, 40(s1)	! line 582-588
	lw	s0, 48(sp)	! line 582-588
	sw	s0, 36(s1)	! line 582-588
	lw	s2, 44(sp)	! line 582-588
	sw	s2, 32(s1)	! line 582-588
	lw	s2, 40(sp)	! line 582-588
	sw	s2, 28(s1)	! line 582-588
	lw	s2, 52(sp)	! line 582-588
	sw	s2, 24(s1)	! line 582-588
	lw	s2, 32(sp)	! line 582-588
	sw	s2, 20(s1)	! line 582-588
	lw	s2, 28(sp)	! line 582-588
	sw	s2, 16(s1)	! line 582-588
	lw	t0, 24(sp)	! line 582-588
	sw	t0, 12(s1)	! line 582-588
	lw	t1, 20(sp)	! line 582-588
	sw	t1, 8(s1)	! line 582-588
	lw	t1, 16(sp)	! line 582-588
	sw	t1, 4(s1)	! line 582-588
	lw	t2, 12(sp)	! line 582-588
	sw	t2, 0(s1)	! line 582-588
	lw	s1, 8(sp)	! line 590
	slli	s1, s1, 2	! line 590
	lw	t2, 4(sp)	! line 590
	add	x0, t2, s1	! line 590
	add	s1, t2, s1	! line 590
	li	s1, 3	! line 592
	bne	t1, s1, beq_else.9100	! line 592-605
	flw	f0, 0(s2)	! line 595
	fsw	f0, 56(sp)	! line 596
	mv	tmp, ra	! line 596
	sw	tmp, 68(sp)	! line 596
	addi	sp, sp, 72	! line 596
	jal	ra, min_caml_fiszero	! line 596
	subi	sp, sp, 72	! line 596
	lw	tmp, 68(sp)	! line 596
	mv	ra, tmp	! line 596
	li	s1, 0	! line 596
	bne	s0, s1, beq_else.9102	! line 596
	flw	f0, 56(sp)	! line 596
	mv	tmp, ra	! line 596
	sw	tmp, 68(sp)	! line 596
	addi	sp, sp, 72	! line 596
	jal	ra, sgn.2531	! line 596
	subi	sp, sp, 72	! line 596
	lw	tmp, 68(sp)	! line 596
	mv	ra, tmp	! line 596
	flw	f1, 56(sp)	! line 596
	fsw	f0, 64(sp)	! line 596
	mv	tmp, ra	! line 596
	fmv	f0, f1	! line 596
	sw	tmp, 76(sp)	! line 596
	addi	sp, sp, 80	! line 596
	jal	ra, min_caml_fsqr	! line 596
	subi	sp, sp, 80	! line 596
	lw	tmp, 76(sp)	! line 596
	mv	ra, tmp	! line 596
	flw	f1, 64(sp)	! line 596
	fdiv	f0, f1, f0	! line 596
	jal	x0, beq_cont.9103	! line 596
beq_else.9102:
	li	tmp, l.6142
	flw	f0, 0(tmp)	! line 596
beq_cont.9103:
	lw	s0, 28(sp)	! line 596
	fsw	f0, 0(s0)	! line 596
	flw	f0, 8(s0)	! line 597
	fsw	f0, 72(sp)	! line 598
	mv	tmp, ra	! line 598
	sw	tmp, 84(sp)	! line 598
	addi	sp, sp, 88	! line 598
	jal	ra, min_caml_fiszero	! line 598
	subi	sp, sp, 88	! line 598
	lw	tmp, 84(sp)	! line 598
	mv	ra, tmp	! line 598
	li	s1, 0	! line 598
	bne	s0, s1, beq_else.9104	! line 598
	flw	f0, 72(sp)	! line 598
	mv	tmp, ra	! line 598
	sw	tmp, 84(sp)	! line 598
	addi	sp, sp, 88	! line 598
	jal	ra, sgn.2531	! line 598
	subi	sp, sp, 88	! line 598
	lw	tmp, 84(sp)	! line 598
	mv	ra, tmp	! line 598
	flw	f1, 72(sp)	! line 598
	fsw	f0, 80(sp)	! line 598
	mv	tmp, ra	! line 598
	fmv	f0, f1	! line 598
	sw	tmp, 92(sp)	! line 598
	addi	sp, sp, 96	! line 598
	jal	ra, min_caml_fsqr	! line 598
	subi	sp, sp, 96	! line 598
	lw	tmp, 92(sp)	! line 598
	mv	ra, tmp	! line 598
	flw	f1, 80(sp)	! line 598
	fdiv	f0, f1, f0	! line 598
	jal	x0, beq_cont.9105	! line 598
beq_else.9104:
	li	tmp, l.6142
	flw	f0, 0(tmp)	! line 598
beq_cont.9105:
	lw	s0, 28(sp)	! line 598
	fsw	f0, 8(s0)	! line 598
	flw	f0, 16(s0)	! line 599
	fsw	f0, 88(sp)	! line 600
	mv	tmp, ra	! line 600
	sw	tmp, 100(sp)	! line 600
	addi	sp, sp, 104	! line 600
	jal	ra, min_caml_fiszero	! line 600
	subi	sp, sp, 104	! line 600
	lw	tmp, 100(sp)	! line 600
	mv	ra, tmp	! line 600
	li	s1, 0	! line 600
	bne	s0, s1, beq_else.9106	! line 600
	flw	f0, 88(sp)	! line 600
	mv	tmp, ra	! line 600
	sw	tmp, 100(sp)	! line 600
	addi	sp, sp, 104	! line 600
	jal	ra, sgn.2531	! line 600
	subi	sp, sp, 104	! line 600
	lw	tmp, 100(sp)	! line 600
	mv	ra, tmp	! line 600
	flw	f1, 88(sp)	! line 600
	fsw	f0, 96(sp)	! line 600
	mv	tmp, ra	! line 600
	fmv	f0, f1	! line 600
	sw	tmp, 108(sp)	! line 600
	addi	sp, sp, 112	! line 600
	jal	ra, min_caml_fsqr	! line 600
	subi	sp, sp, 112	! line 600
	lw	tmp, 108(sp)	! line 600
	mv	ra, tmp	! line 600
	flw	f1, 96(sp)	! line 600
	fdiv	f0, f1, f0	! line 600
	jal	x0, beq_cont.9107	! line 600
beq_else.9106:
	li	tmp, l.6142
	flw	f0, 0(tmp)	! line 600
beq_cont.9107:
	lw	s0, 28(sp)	! line 600
	fsw	f0, 16(s0)	! line 600
	jal	x0, beq_cont.9101	! line 592-605
beq_else.9100:
	li	s1, 2	! line 602
	bne	t1, s1, beq_else.9108	! line 602-605
	lw	s1, 36(sp)	! line 604
	xori	s1, s1, 1	! line 604
	mv	tmp, ra	! line 604
	mv	s0, s2	! line 604
	sw	tmp, 108(sp)	! line 604
	addi	sp, sp, 112	! line 604
	jal	ra, vecunit_sgn.2552	! line 604
	subi	sp, sp, 112	! line 604
	lw	tmp, 108(sp)	! line 604
	mv	ra, tmp	! line 604
	jal	x0, beq_cont.9109	! line 602-605
beq_else.9108:
beq_cont.9109:
beq_cont.9101:
	li	s0, 0	! line 608
	lw	s1, 24(sp)	! line 608-610
	bne	s1, s0, beq_else.9110	! line 608-610
	jal	x0, beq_cont.9111	! line 608-610
beq_else.9110:
	lw	s0, 28(sp)	! line 609
	lw	s1, 48(sp)	! line 609
	lw	t7, 0(sp)	! line 609
	mv	tmp, ra	! line 609
	sw	tmp, 108(sp)	! line 609
	addi	sp, sp, 112	! line 609
	lw	tmp, 0(t7)	! line 609
	jalr	ra, 0(tmp)	! line 609
	subi	sp, sp, 112	! line 609
	lw	tmp, 108(sp)	! line 609
	mv	ra, tmp	! line 609
beq_cont.9111:
	li	s0, 1	! line 612
	ret
read_object.2659:
	lw	s1, 8(t7)	! line 0
	lw	s2, 4(t7)	! line 0
	li	t0, 60	! line 620
	blt	s0, t0, bge_else.9112	! line 620-625
	ret
bge_else.9112:
	sw	t7, 0(sp)	! line 621
	sw	s2, 4(sp)	! line 621
	sw	s0, 8(sp)	! line 621
	mv	tmp, ra	! line 621
	mv	t7, s1	! line 621
	sw	tmp, 12(sp)	! line 621
	addi	sp, sp, 16	! line 621
	lw	tmp, 0(t7)	! line 621
	jalr	ra, 0(tmp)	! line 621
	subi	sp, sp, 16	! line 621
	lw	tmp, 12(sp)	! line 621
	mv	ra, tmp	! line 621
	li	s1, 0	! line 621-624
	bne	s0, s1, beq_else.9114	! line 621-624
	lw	s0, 4(sp)	! line 624
	lw	s1, 8(sp)	! line 624
	sw	s1, 0(s0)	! line 624
	ret
beq_else.9114:
	lw	s0, 8(sp)	! line 622
	addi	s0, s0, 1	! line 622
	lw	t7, 0(sp)	! line 622
	lw	t6, 0(t7)	! line 622
	jalr	x0, 0(t6)	! line 622
read_all_object.2661:
	lw	t7, 4(t7)	! line 0
	li	s0, 0	! line 629
	lw	t6, 0(t7)	! line 629
	jalr	x0, 0(t6)	! line 629
read_net_item.2663:
	sw	s0, 0(sp)	! line 636
	mv	tmp, ra	! line 636
	sw	tmp, 4(sp)	! line 636
	addi	sp, sp, 8	! line 636
	jal	ra, min_caml_read_int	! line 636
	subi	sp, sp, 8	! line 636
	lw	tmp, 4(sp)	! line 636
	mv	ra, tmp	! line 636
	li	s1, -1	! line 637
	bne	s0, s1, beq_else.9116	! line 637-640
	lw	s0, 0(sp)	! line 637
	addi	s0, s0, 1	! line 637
	jal	x0, 	min_caml_create_array	! line 637
beq_else.9116:
	lw	s0, 0(sp)	! line 639
	addi	s1, s0, 1	! line 639
	mv	tmp, ra	! line 639
	mv	s0, s1	! line 639
	sw	tmp, 4(sp)	! line 639
	addi	sp, sp, 8	! line 639
	jal	ra, read_net_item.2663	! line 639
	subi	sp, sp, 8	! line 639
	lw	tmp, 4(sp)	! line 639
	mv	ra, tmp	! line 639
	lw	s1, 0(sp)	! line 640
	slli	s1, s1, 2	! line 640
	add	x0, s0, s1	! line 640
	add	s1, s0, s1	! line 640
	ret
read_or_network.2665:
	li	s1, 0	! line 644
	sw	s0, 0(sp)	! line 644
	mv	tmp, ra	! line 644
	mv	s0, s1	! line 644
	sw	tmp, 4(sp)	! line 644
	addi	sp, sp, 8	! line 644
	jal	ra, read_net_item.2663	! line 644
	subi	sp, sp, 8	! line 644
	lw	tmp, 4(sp)	! line 644
	mv	s1, s0	! line 644
	mv	ra, tmp	! line 644
	lw	s0, 0(s1)	! line 645
	li	s2, -1	! line 645
	bne	s0, s2, beq_else.9117	! line 645-649
	lw	s0, 0(sp)	! line 646
	addi	s0, s0, 1	! line 646
	jal	x0, 	min_caml_create_array	! line 646
beq_else.9117:
	lw	s0, 0(sp)	! line 648
	addi	s1, s0, 1	! line 648
	mv	tmp, ra	! line 648
	mv	s0, s1	! line 648
	sw	tmp, 4(sp)	! line 648
	addi	sp, sp, 8	! line 648
	jal	ra, read_or_network.2665	! line 648
	subi	sp, sp, 8	! line 648
	lw	tmp, 4(sp)	! line 648
	mv	ra, tmp	! line 648
	lw	s1, 0(sp)	! line 649
	slli	s1, s1, 2	! line 649
	add	x0, s0, s1	! line 649
	add	s1, s0, s1	! line 649
	ret
read_and_network.2667:
	lw	s1, 4(t7)	! line 0
	li	s2, 0	! line 653
	sw	t7, 0(sp)	! line 653
	sw	s1, 4(sp)	! line 653
	sw	s0, 8(sp)	! line 653
	mv	tmp, ra	! line 653
	mv	s0, s2	! line 653
	sw	tmp, 12(sp)	! line 653
	addi	sp, sp, 16	! line 653
	jal	ra, read_net_item.2663	! line 653
	subi	sp, sp, 16	! line 653
	lw	tmp, 12(sp)	! line 653
	mv	ra, tmp	! line 653
	lw	s0, 0(s0)	! line 654
	li	s1, -1	! line 654
	bne	s0, s1, beq_else.9118	! line 654-658
	ret
beq_else.9118:
	lw	s0, 8(sp)	! line 656
	slli	s1, s0, 2	! line 656
	lw	s2, 4(sp)	! line 656
	add	x0, s2, s1	! line 656
	add	s1, s2, s1	! line 656
	addi	s0, s0, 1	! line 657
	lw	t7, 0(sp)	! line 657
	lw	t6, 0(t7)	! line 657
	jalr	x0, 0(t6)	! line 657
read_parameter.2669:
	lw	s0, 20(t7)	! line 0
	lw	s1, 16(t7)	! line 0
	lw	s2, 12(t7)	! line 0
	lw	t0, 8(t7)	! line 0
	lw	t1, 4(t7)	! line 0
	sw	t1, 0(sp)	! line 663
	sw	s2, 4(sp)	! line 663
	sw	t0, 8(sp)	! line 663
	sw	s1, 12(sp)	! line 663
	mv	tmp, ra	! line 663
	mv	t7, s0	! line 663
	sw	tmp, 20(sp)	! line 663
	addi	sp, sp, 24	! line 663
	lw	tmp, 0(t7)	! line 663
	jalr	ra, 0(tmp)	! line 663
	subi	sp, sp, 24	! line 663
	lw	tmp, 20(sp)	! line 663
	mv	ra, tmp	! line 663
	lw	t7, 12(sp)	! line 664
	mv	tmp, ra	! line 664
	sw	tmp, 20(sp)	! line 664
	addi	sp, sp, 24	! line 664
	lw	tmp, 0(t7)	! line 664
	jalr	ra, 0(tmp)	! line 664
	subi	sp, sp, 24	! line 664
	lw	tmp, 20(sp)	! line 664
	mv	ra, tmp	! line 664
	lw	t7, 8(sp)	! line 665
	mv	tmp, ra	! line 665
	sw	tmp, 20(sp)	! line 665
	addi	sp, sp, 24	! line 665
	lw	tmp, 0(t7)	! line 665
	jalr	ra, 0(tmp)	! line 665
	subi	sp, sp, 24	! line 665
	lw	tmp, 20(sp)	! line 665
	mv	ra, tmp	! line 665
	li	s0, 0	! line 666
	lw	t7, 4(sp)	! line 666
	mv	tmp, ra	! line 666
	sw	tmp, 20(sp)	! line 666
	addi	sp, sp, 24	! line 666
	lw	tmp, 0(t7)	! line 666
	jalr	ra, 0(tmp)	! line 666
	subi	sp, sp, 24	! line 666
	lw	tmp, 20(sp)	! line 666
	mv	ra, tmp	! line 666
	li	s0, 0	! line 667
	mv	tmp, ra	! line 667
	sw	tmp, 20(sp)	! line 667
	addi	sp, sp, 24	! line 667
	jal	ra, read_or_network.2665	! line 667
	subi	sp, sp, 24	! line 667
	lw	tmp, 20(sp)	! line 667
	mv	ra, tmp	! line 667
	lw	s1, 0(sp)	! line 667
	sw	s0, 0(s1)	! line 667
	ret
solver_rect_surface.2671:
	lw	t2, 4(t7)	! line 0
	slli	t3, s2, 3	! line 678
	add	f3, s1, t3	! line 678
	add	t3, s1, t3	! line 678
	sw	t2, 0(sp)	! line 678
	fsw	f2, 8(sp)	! line 678
	sw	t1, 16(sp)	! line 678
	fsw	f1, 24(sp)	! line 678
	sw	t0, 32(sp)	! line 678
	fsw	f0, 40(sp)	! line 678
	sw	s1, 48(sp)	! line 678
	sw	s2, 52(sp)	! line 678
	sw	s0, 56(sp)	! line 678
	mv	tmp, ra	! line 678
	fmv	f0, f3	! line 678
	sw	tmp, 60(sp)	! line 678
	addi	sp, sp, 64	! line 678
	jal	ra, min_caml_fiszero	! line 678
	subi	sp, sp, 64	! line 678
	lw	tmp, 60(sp)	! line 678
	mv	ra, tmp	! line 678
	li	s1, 0	! line 678-687
	bne	s0, s1, beq_else.9124	! line 678-687
	lw	s0, 56(sp)	! line 679
	mv	tmp, ra	! line 679
	sw	tmp, 60(sp)	! line 679
	addi	sp, sp, 64	! line 679
	jal	ra, o_param_abc.2593	! line 679
	subi	sp, sp, 64	! line 679
	lw	tmp, 60(sp)	! line 679
	mv	ra, tmp	! line 679
	lw	s1, 56(sp)	! line 680
	sw	s0, 60(sp)	! line 680
	mv	tmp, ra	! line 680
	mv	s0, s1	! line 680
	sw	tmp, 68(sp)	! line 680
	addi	sp, sp, 72	! line 680
	jal	ra, o_isinvert.2583	! line 680
	subi	sp, sp, 72	! line 680
	lw	tmp, 68(sp)	! line 680
	mv	ra, tmp	! line 680
	lw	s1, 52(sp)	! line 680
	slli	s2, s1, 3	! line 680
	lw	t0, 48(sp)	! line 680
	add	f0, t0, s2	! line 680
	add	s2, t0, s2	! line 680
	sw	s0, 64(sp)	! line 680
	mv	tmp, ra	! line 680
	sw	tmp, 68(sp)	! line 680
	addi	sp, sp, 72	! line 680
	jal	ra, min_caml_fisneg	! line 680
	subi	sp, sp, 72	! line 680
	lw	tmp, 68(sp)	! line 680
	mv	ra, tmp	! line 680
	lw	s1, 64(sp)	! line 680
	xor	s0, s1, s0	! line 680
	lw	s1, 52(sp)	! line 680
	slli	s2, s1, 3	! line 680
	lw	t0, 60(sp)	! line 680
	add	f0, t0, s2	! line 680
	add	s2, t0, s2	! line 680
	mv	tmp, ra	! line 680
	sw	tmp, 68(sp)	! line 680
	addi	sp, sp, 72	! line 680
	jal	ra, fneg_cond.2533	! line 680
	subi	sp, sp, 72	! line 680
	lw	tmp, 68(sp)	! line 680
	mv	ra, tmp	! line 680
	flw	f1, 40(sp)	! line 682
	fsub	f0, f0, f1	! line 682
	lw	s0, 52(sp)	! line 682
	slli	s0, s0, 3	! line 682
	lw	s1, 48(sp)	! line 682
	add	f1, s1, s0	! line 682
	add	s0, s1, s0	! line 682
	fdiv	f0, f0, f1	! line 682
	lw	s0, 32(sp)	! line 683
	slli	s2, s0, 3	! line 683
	add	f1, s1, s2	! line 683
	add	s2, s1, s2	! line 683
	fmul	f1, f1, f0	! line 683
	flw	f2, 24(sp)	! line 683
	fadd	f1, f1, f2	! line 683
	fsw	f0, 72(sp)	! line 683
	mv	tmp, ra	! line 683
	fmv	f0, f1	! line 683
	sw	tmp, 84(sp)	! line 683
	addi	sp, sp, 88	! line 683
	jal	ra, min_caml_fabs	! line 683
	subi	sp, sp, 88	! line 683
	lw	tmp, 84(sp)	! line 683
	mv	ra, tmp	! line 683
	lw	s0, 32(sp)	! line 683
	slli	s0, s0, 3	! line 683
	lw	s1, 60(sp)	! line 683
	add	f1, s1, s0	! line 683
	add	s0, s1, s0	! line 683
	mv	tmp, ra	! line 683
	sw	tmp, 84(sp)	! line 683
	addi	sp, sp, 88	! line 683
	jal	ra, min_caml_fless	! line 683
	subi	sp, sp, 88	! line 683
	lw	tmp, 84(sp)	! line 683
	mv	ra, tmp	! line 683
	li	s1, 0	! line 683-687
	bne	s0, s1, beq_else.9126	! line 683-687
	li	s0, 0	! line 687
	ret
beq_else.9126:
	lw	s0, 16(sp)	! line 684
	slli	s1, s0, 3	! line 684
	lw	s2, 48(sp)	! line 684
	add	f0, s2, s1	! line 684
	add	s1, s2, s1	! line 684
	flw	f1, 72(sp)	! line 684
	fmul	f0, f0, f1	! line 684
	flw	f2, 8(sp)	! line 684
	fadd	f0, f0, f2	! line 684
	mv	tmp, ra	! line 684
	sw	tmp, 84(sp)	! line 684
	addi	sp, sp, 88	! line 684
	jal	ra, min_caml_fabs	! line 684
	subi	sp, sp, 88	! line 684
	lw	tmp, 84(sp)	! line 684
	mv	ra, tmp	! line 684
	lw	s0, 16(sp)	! line 684
	slli	s0, s0, 3	! line 684
	lw	s1, 60(sp)	! line 684
	add	f1, s1, s0	! line 684
	add	s0, s1, s0	! line 684
	mv	tmp, ra	! line 684
	sw	tmp, 84(sp)	! line 684
	addi	sp, sp, 88	! line 684
	jal	ra, min_caml_fless	! line 684
	subi	sp, sp, 88	! line 684
	lw	tmp, 84(sp)	! line 684
	mv	ra, tmp	! line 684
	li	s1, 0	! line 684-686
	bne	s0, s1, beq_else.9127	! line 684-686
	li	s0, 0	! line 686
	ret
beq_else.9127:
	lw	s0, 0(sp)	! line 685
	flw	f0, 72(sp)	! line 685
	fsw	f0, 0(s0)	! line 685
	li	s0, 1	! line 685
	ret
beq_else.9124:
	li	s0, 0	! line 678
	ret
solver_rect.2680:
	lw	t7, 4(t7)	! line 0
	li	s2, 0	! line 693
	li	t0, 1	! line 693
	li	t1, 2	! line 693
	fsw	f0, 0(sp)	! line 693
	fsw	f2, 8(sp)	! line 693
	fsw	f1, 16(sp)	! line 693
	sw	s1, 24(sp)	! line 693
	sw	s0, 28(sp)	! line 693
	sw	t7, 32(sp)	! line 693
	mv	tmp, ra	! line 693
	sw	tmp, 36(sp)	! line 693
	addi	sp, sp, 40	! line 693
	lw	tmp, 0(t7)	! line 693
	jalr	ra, 0(tmp)	! line 693
	subi	sp, sp, 40	! line 693
	lw	tmp, 36(sp)	! line 693
	mv	ra, tmp	! line 693
	li	t1, 0	! line 693-696
	bne	s0, t1, beq_else.9128	! line 693-696
	li	s2, 1	! line 694
	li	t0, 2	! line 694
	flw	f0, 16(sp)	! line 694
	flw	f1, 8(sp)	! line 694
	flw	f2, 0(sp)	! line 694
	lw	s0, 28(sp)	! line 694
	lw	s1, 24(sp)	! line 694
	lw	t7, 32(sp)	! line 694
	mv	tmp, ra	! line 694
	sw	tmp, 36(sp)	! line 694
	addi	sp, sp, 40	! line 694
	lw	tmp, 0(t7)	! line 694
	jalr	ra, 0(tmp)	! line 694
	subi	sp, sp, 40	! line 694
	lw	tmp, 36(sp)	! line 694
	mv	ra, tmp	! line 694
	li	t0, 0	! line 694-696
	bne	s0, t0, beq_else.9129	! line 694-696
	li	s2, 2	! line 695
	li	t1, 1	! line 695
	flw	f0, 8(sp)	! line 695
	flw	f1, 0(sp)	! line 695
	flw	f2, 16(sp)	! line 695
	lw	s0, 28(sp)	! line 695
	lw	s1, 24(sp)	! line 695
	lw	t7, 32(sp)	! line 695
	mv	tmp, ra	! line 695
	sw	tmp, 36(sp)	! line 695
	addi	sp, sp, 40	! line 695
	lw	tmp, 0(t7)	! line 695
	jalr	ra, 0(tmp)	! line 695
	subi	sp, sp, 40	! line 695
	lw	tmp, 36(sp)	! line 695
	mv	ra, tmp	! line 695
	li	s1, 0	! line 695-696
	bne	s0, s1, beq_else.9130	! line 695-696
	li	s0, 0	! line 696
	ret
beq_else.9130:
	li	s0, 3	! line 695
	ret
beq_else.9129:
	li	s0, 2	! line 694
	ret
beq_else.9128:
	li	s0, 1	! line 693
	ret
solver_surface.2686:
	lw	s2, 4(t7)	! line 0
	sw	s2, 0(sp)	! line 704
	fsw	f2, 8(sp)	! line 704
	fsw	f1, 16(sp)	! line 704
	fsw	f0, 24(sp)	! line 704
	sw	s1, 32(sp)	! line 704
	mv	tmp, ra	! line 704
	sw	tmp, 36(sp)	! line 704
	addi	sp, sp, 40	! line 704
	jal	ra, o_param_abc.2593	! line 704
	subi	sp, sp, 40	! line 704
	lw	tmp, 36(sp)	! line 704
	mv	s1, s0	! line 704
	mv	ra, tmp	! line 704
	lw	s0, 32(sp)	! line 705
	sw	s1, 36(sp)	! line 705
	mv	tmp, ra	! line 705
	sw	tmp, 44(sp)	! line 705
	addi	sp, sp, 48	! line 705
	jal	ra, veciprod.2555	! line 705
	subi	sp, sp, 48	! line 705
	lw	tmp, 44(sp)	! line 705
	mv	ra, tmp	! line 705
	fsw	f0, 40(sp)	! line 706
	mv	tmp, ra	! line 706
	sw	tmp, 52(sp)	! line 706
	addi	sp, sp, 56	! line 706
	jal	ra, min_caml_fispos	! line 706
	subi	sp, sp, 56	! line 706
	lw	tmp, 52(sp)	! line 706
	mv	ra, tmp	! line 706
	li	s1, 0	! line 706-709
	bne	s0, s1, beq_else.9132	! line 706-709
	li	s0, 0	! line 709
	ret
beq_else.9132:
	flw	f0, 24(sp)	! line 707
	flw	f1, 16(sp)	! line 707
	flw	f2, 8(sp)	! line 707
	lw	s0, 36(sp)	! line 707
	mv	tmp, ra	! line 707
	sw	tmp, 52(sp)	! line 707
	addi	sp, sp, 56	! line 707
	jal	ra, veciprod2.2558	! line 707
	subi	sp, sp, 56	! line 707
	lw	tmp, 52(sp)	! line 707
	mv	ra, tmp	! line 707
	mv	tmp, ra	! line 707
	sw	tmp, 52(sp)	! line 707
	addi	sp, sp, 56	! line 707
	jal	ra, min_caml_fneg	! line 707
	subi	sp, sp, 56	! line 707
	lw	tmp, 52(sp)	! line 707
	mv	ra, tmp	! line 707
	flw	f1, 40(sp)	! line 707
	fdiv	f0, f0, f1	! line 707
	lw	s0, 0(sp)	! line 707
	fsw	f0, 0(s0)	! line 707
	li	s0, 1	! line 708
	ret
quadratic.2692:
	fsw	f0, 0(sp)	! line 717
	fsw	f2, 8(sp)	! line 717
	fsw	f1, 16(sp)	! line 717
	sw	s0, 24(sp)	! line 717
	mv	tmp, ra	! line 717
	sw	tmp, 28(sp)	! line 717
	addi	sp, sp, 32	! line 717
	jal	ra, min_caml_fsqr	! line 717
	subi	sp, sp, 32	! line 717
	lw	tmp, 28(sp)	! line 717
	mv	ra, tmp	! line 717
	lw	s0, 24(sp)	! line 717
	fsw	f0, 32(sp)	! line 717
	mv	tmp, ra	! line 717
	sw	tmp, 44(sp)	! line 717
	addi	sp, sp, 48	! line 717
	jal	ra, o_param_a.2587	! line 717
	subi	sp, sp, 48	! line 717
	lw	tmp, 44(sp)	! line 717
	mv	ra, tmp	! line 717
	flw	f1, 32(sp)	! line 717
	fmul	f0, f1, f0	! line 717
	flw	f1, 16(sp)	! line 717
	fsw	f0, 40(sp)	! line 717
	mv	tmp, ra	! line 717
	fmv	f0, f1	! line 717
	sw	tmp, 52(sp)	! line 717
	addi	sp, sp, 56	! line 717
	jal	ra, min_caml_fsqr	! line 717
	subi	sp, sp, 56	! line 717
	lw	tmp, 52(sp)	! line 717
	mv	ra, tmp	! line 717
	lw	s0, 24(sp)	! line 717
	fsw	f0, 48(sp)	! line 717
	mv	tmp, ra	! line 717
	sw	tmp, 60(sp)	! line 717
	addi	sp, sp, 64	! line 717
	jal	ra, o_param_b.2589	! line 717
	subi	sp, sp, 64	! line 717
	lw	tmp, 60(sp)	! line 717
	mv	ra, tmp	! line 717
	flw	f1, 48(sp)	! line 717
	fmul	f0, f1, f0	! line 717
	flw	f1, 40(sp)	! line 717
	fadd	f0, f1, f0	! line 717
	flw	f1, 8(sp)	! line 717
	fsw	f0, 56(sp)	! line 717
	mv	tmp, ra	! line 717
	fmv	f0, f1	! line 717
	sw	tmp, 68(sp)	! line 717
	addi	sp, sp, 72	! line 717
	jal	ra, min_caml_fsqr	! line 717
	subi	sp, sp, 72	! line 717
	lw	tmp, 68(sp)	! line 717
	mv	ra, tmp	! line 717
	lw	s0, 24(sp)	! line 717
	fsw	f0, 64(sp)	! line 717
	mv	tmp, ra	! line 717
	sw	tmp, 76(sp)	! line 717
	addi	sp, sp, 80	! line 717
	jal	ra, o_param_c.2591	! line 717
	subi	sp, sp, 80	! line 717
	lw	tmp, 76(sp)	! line 717
	mv	ra, tmp	! line 717
	flw	f1, 64(sp)	! line 717
	fmul	f0, f1, f0	! line 717
	flw	f1, 56(sp)	! line 717
	fadd	f0, f1, f0	! line 717
	lw	s0, 24(sp)	! line 719
	fsw	f0, 72(sp)	! line 719
	mv	tmp, ra	! line 719
	sw	tmp, 84(sp)	! line 719
	addi	sp, sp, 88	! line 719
	jal	ra, o_isrot.2585	! line 719
	subi	sp, sp, 88	! line 719
	lw	tmp, 84(sp)	! line 719
	mv	ra, tmp	! line 719
	li	s1, 0	! line 719
	bne	s0, s1, beq_else.9134	! line 719-725
	flw	f0, 72(sp)	! line 720
	ret
beq_else.9134:
	flw	f0, 8(sp)	! line 723
	flw	f1, 16(sp)	! line 723
	fmul	f2, f1, f0	! line 723
	lw	s0, 24(sp)	! line 723
	fsw	f2, 80(sp)	! line 723
	mv	tmp, ra	! line 723
	sw	tmp, 92(sp)	! line 723
	addi	sp, sp, 96	! line 723
	jal	ra, o_param_r1.2611	! line 723
	subi	sp, sp, 96	! line 723
	lw	tmp, 92(sp)	! line 723
	mv	ra, tmp	! line 723
	flw	f1, 80(sp)	! line 723
	fmul	f0, f1, f0	! line 723
	flw	f1, 72(sp)	! line 722-723
	fadd	f0, f0, f1	! line 722-723
	flw	f1, 8(sp)	! line 724
	flw	f2, 0(sp)	! line 724
	fmul	f1, f2, f1	! line 724
	lw	s0, 24(sp)	! line 724
	fsw	f0, 88(sp)	! line 724
	fsw	f1, 96(sp)	! line 724
	mv	tmp, ra	! line 724
	sw	tmp, 108(sp)	! line 724
	addi	sp, sp, 112	! line 724
	jal	ra, o_param_r2.2613	! line 724
	subi	sp, sp, 112	! line 724
	lw	tmp, 108(sp)	! line 724
	mv	ra, tmp	! line 724
	flw	f1, 96(sp)	! line 724
	fmul	f0, f1, f0	! line 724
	flw	f1, 88(sp)	! line 722-724
	fadd	f0, f1, f0	! line 722-724
	flw	f1, 16(sp)	! line 725
	flw	f2, 0(sp)	! line 725
	fmul	f1, f2, f1	! line 725
	lw	s0, 24(sp)	! line 725
	fsw	f0, 104(sp)	! line 725
	fsw	f1, 112(sp)	! line 725
	mv	tmp, ra	! line 725
	sw	tmp, 124(sp)	! line 725
	addi	sp, sp, 128	! line 725
	jal	ra, o_param_r3.2615	! line 725
	subi	sp, sp, 128	! line 725
	lw	tmp, 124(sp)	! line 725
	mv	ra, tmp	! line 725
	flw	f1, 112(sp)	! line 725
	fmul	f0, f1, f0	! line 725
	flw	f1, 104(sp)	! line 722-725
	fadd	f0, f1, f0	! line 722-725
	ret
bilinear.2697:
	fmul	f6, f0, f3	! line 731
	fsw	f3, 0(sp)	! line 731
	fsw	f0, 8(sp)	! line 731
	fsw	f5, 16(sp)	! line 731
	fsw	f2, 24(sp)	! line 731
	sw	s0, 32(sp)	! line 731
	fsw	f4, 40(sp)	! line 731
	fsw	f1, 48(sp)	! line 731
	fsw	f6, 56(sp)	! line 731
	mv	tmp, ra	! line 731
	sw	tmp, 68(sp)	! line 731
	addi	sp, sp, 72	! line 731
	jal	ra, o_param_a.2587	! line 731
	subi	sp, sp, 72	! line 731
	lw	tmp, 68(sp)	! line 731
	mv	ra, tmp	! line 731
	flw	f1, 56(sp)	! line 731
	fmul	f0, f1, f0	! line 731
	flw	f1, 40(sp)	! line 732
	flw	f2, 48(sp)	! line 732
	fmul	f3, f2, f1	! line 732
	lw	s0, 32(sp)	! line 732
	fsw	f0, 64(sp)	! line 732
	fsw	f3, 72(sp)	! line 732
	mv	tmp, ra	! line 732
	sw	tmp, 84(sp)	! line 732
	addi	sp, sp, 88	! line 732
	jal	ra, o_param_b.2589	! line 732
	subi	sp, sp, 88	! line 732
	lw	tmp, 84(sp)	! line 732
	mv	ra, tmp	! line 732
	flw	f1, 72(sp)	! line 732
	fmul	f0, f1, f0	! line 732
	flw	f1, 64(sp)	! line 731-732
	fadd	f0, f1, f0	! line 731-732
	flw	f1, 16(sp)	! line 733
	flw	f2, 24(sp)	! line 733
	fmul	f3, f2, f1	! line 733
	lw	s0, 32(sp)	! line 733
	fsw	f0, 80(sp)	! line 733
	fsw	f3, 88(sp)	! line 733
	mv	tmp, ra	! line 733
	sw	tmp, 100(sp)	! line 733
	addi	sp, sp, 104	! line 733
	jal	ra, o_param_c.2591	! line 733
	subi	sp, sp, 104	! line 733
	lw	tmp, 100(sp)	! line 733
	mv	ra, tmp	! line 733
	flw	f1, 88(sp)	! line 733
	fmul	f0, f1, f0	! line 733
	flw	f1, 80(sp)	! line 731-733
	fadd	f0, f1, f0	! line 731-733
	lw	s0, 32(sp)	! line 735
	fsw	f0, 96(sp)	! line 735
	mv	tmp, ra	! line 735
	sw	tmp, 108(sp)	! line 735
	addi	sp, sp, 112	! line 735
	jal	ra, o_isrot.2585	! line 735
	subi	sp, sp, 112	! line 735
	lw	tmp, 108(sp)	! line 735
	mv	ra, tmp	! line 735
	li	s1, 0	! line 735
	bne	s0, s1, beq_else.9136	! line 735-741
	flw	f0, 96(sp)	! line 736
	ret
beq_else.9136:
	flw	f0, 40(sp)	! line 739
	flw	f1, 24(sp)	! line 739
	fmul	f2, f1, f0	! line 739
	flw	f3, 16(sp)	! line 739
	flw	f4, 48(sp)	! line 739
	fmul	f5, f4, f3	! line 739
	fadd	f2, f2, f5	! line 739
	lw	s0, 32(sp)	! line 739
	fsw	f2, 104(sp)	! line 739
	mv	tmp, ra	! line 739
	sw	tmp, 116(sp)	! line 739
	addi	sp, sp, 120	! line 739
	jal	ra, o_param_r1.2611	! line 739
	subi	sp, sp, 120	! line 739
	lw	tmp, 116(sp)	! line 739
	mv	ra, tmp	! line 739
	flw	f1, 104(sp)	! line 739
	fmul	f0, f1, f0	! line 739
	flw	f1, 16(sp)	! line 740
	flw	f2, 8(sp)	! line 740
	fmul	f1, f2, f1	! line 740
	flw	f3, 0(sp)	! line 740
	flw	f4, 24(sp)	! line 740
	fmul	f4, f4, f3	! line 740
	fadd	f1, f1, f4	! line 740
	lw	s0, 32(sp)	! line 740
	fsw	f0, 112(sp)	! line 740
	fsw	f1, 120(sp)	! line 740
	mv	tmp, ra	! line 740
	sw	tmp, 132(sp)	! line 740
	addi	sp, sp, 136	! line 740
	jal	ra, o_param_r2.2613	! line 740
	subi	sp, sp, 136	! line 740
	lw	tmp, 132(sp)	! line 740
	mv	ra, tmp	! line 740
	flw	f1, 120(sp)	! line 740
	fmul	f0, f1, f0	! line 740
	flw	f1, 112(sp)	! line 739-740
	fadd	f0, f1, f0	! line 739-740
	flw	f1, 40(sp)	! line 741
	flw	f2, 8(sp)	! line 741
	fmul	f1, f2, f1	! line 741
	flw	f2, 0(sp)	! line 741
	flw	f3, 48(sp)	! line 741
	fmul	f2, f3, f2	! line 741
	fadd	f1, f1, f2	! line 741
	lw	s0, 32(sp)	! line 741
	fsw	f0, 128(sp)	! line 741
	fsw	f1, 136(sp)	! line 741
	mv	tmp, ra	! line 741
	sw	tmp, 148(sp)	! line 741
	addi	sp, sp, 152	! line 741
	jal	ra, o_param_r3.2615	! line 741
	subi	sp, sp, 152	! line 741
	lw	tmp, 148(sp)	! line 741
	mv	ra, tmp	! line 741
	flw	f1, 136(sp)	! line 741
	fmul	f0, f1, f0	! line 741
	flw	f1, 128(sp)	! line 739-741
	fadd	f0, f1, f0	! line 739-741
	mv	tmp, ra	! line 738-741
	sw	tmp, 148(sp)	! line 738-741
	addi	sp, sp, 152	! line 738-741
	jal	ra, min_caml_fhalf	! line 738-741
	subi	sp, sp, 152	! line 738-741
	lw	tmp, 148(sp)	! line 738-741
	mv	ra, tmp	! line 738-741
	flw	f1, 96(sp)	! line 738-741
	fadd	f0, f1, f0	! line 738-741
	ret
solver_second.2705:
	lw	s2, 4(t7)	! line 0
	flw	f3, 0(s1)	! line 752
	flw	f4, 8(s1)	! line 752
	flw	f5, 16(s1)	! line 752
	sw	s2, 0(sp)	! line 752
	fsw	f2, 8(sp)	! line 752
	fsw	f1, 16(sp)	! line 752
	fsw	f0, 24(sp)	! line 752
	sw	s0, 32(sp)	! line 752
	sw	s1, 36(sp)	! line 752
	mv	tmp, ra	! line 752
	fmv	f2, f5	! line 752
	fmv	f1, f4	! line 752
	fmv	f0, f3	! line 752
	sw	tmp, 44(sp)	! line 752
	addi	sp, sp, 48	! line 752
	jal	ra, quadratic.2692	! line 752
	subi	sp, sp, 48	! line 752
	lw	tmp, 44(sp)	! line 752
	mv	ra, tmp	! line 752
	fsw	f0, 40(sp)	! line 754
	mv	tmp, ra	! line 754
	sw	tmp, 52(sp)	! line 754
	addi	sp, sp, 56	! line 754
	jal	ra, min_caml_fiszero	! line 754
	subi	sp, sp, 56	! line 754
	lw	tmp, 52(sp)	! line 754
	mv	ra, tmp	! line 754
	li	s1, 0	! line 754-773
	bne	s0, s1, beq_else.9138	! line 754-773
	lw	s0, 36(sp)	! line 759
	flw	f0, 0(s0)	! line 759
	flw	f1, 8(s0)	! line 759
	flw	f2, 16(s0)	! line 759
	flw	f3, 24(sp)	! line 759
	flw	f4, 16(sp)	! line 759
	flw	f5, 8(sp)	! line 759
	lw	s0, 32(sp)	! line 759
	mv	tmp, ra	! line 759
	sw	tmp, 52(sp)	! line 759
	addi	sp, sp, 56	! line 759
	jal	ra, bilinear.2697	! line 759
	subi	sp, sp, 56	! line 759
	lw	tmp, 52(sp)	! line 759
	mv	ra, tmp	! line 759
	flw	f1, 24(sp)	! line 761
	flw	f2, 16(sp)	! line 761
	flw	f3, 8(sp)	! line 761
	lw	s0, 32(sp)	! line 761
	fsw	f0, 48(sp)	! line 761
	mv	tmp, ra	! line 761
	fmv	f0, f1	! line 761
	fmv	f1, f2	! line 761
	fmv	f2, f3	! line 761
	sw	tmp, 60(sp)	! line 761
	addi	sp, sp, 64	! line 761
	jal	ra, quadratic.2692	! line 761
	subi	sp, sp, 64	! line 761
	lw	tmp, 60(sp)	! line 761
	mv	ra, tmp	! line 761
	lw	s0, 32(sp)	! line 762
	fsw	f0, 56(sp)	! line 762
	mv	tmp, ra	! line 762
	sw	tmp, 68(sp)	! line 762
	addi	sp, sp, 72	! line 762
	jal	ra, o_form.2579	! line 762
	subi	sp, sp, 72	! line 762
	lw	tmp, 68(sp)	! line 762
	mv	ra, tmp	! line 762
	li	s1, 3	! line 762
	bne	s0, s1, beq_else.9139	! line 762
	li	tmp, l.6138
	flw	f0, 0(tmp)	! line 762
	flw	f1, 56(sp)	! line 762
	fsub	f0, f1, f0	! line 762
	jal	x0, beq_cont.9140	! line 762
beq_else.9139:
	flw	f0, 56(sp)	! line 762
beq_cont.9140:
	flw	f1, 48(sp)	! line 764
	fsw	f0, 64(sp)	! line 764
	mv	tmp, ra	! line 764
	fmv	f0, f1	! line 764
	sw	tmp, 76(sp)	! line 764
	addi	sp, sp, 80	! line 764
	jal	ra, min_caml_fsqr	! line 764
	subi	sp, sp, 80	! line 764
	lw	tmp, 76(sp)	! line 764
	mv	ra, tmp	! line 764
	flw	f1, 64(sp)	! line 764
	flw	f2, 40(sp)	! line 764
	fmul	f1, f2, f1	! line 764
	fsub	f0, f0, f1	! line 764
	fsw	f0, 72(sp)	! line 766
	mv	tmp, ra	! line 766
	sw	tmp, 84(sp)	! line 766
	addi	sp, sp, 88	! line 766
	jal	ra, min_caml_fispos	! line 766
	subi	sp, sp, 88	! line 766
	lw	tmp, 84(sp)	! line 766
	mv	ra, tmp	! line 766
	li	s1, 0	! line 766-772
	bne	s0, s1, beq_else.9141	! line 766-772
	li	s0, 0	! line 772
	ret
beq_else.9141:
	flw	f0, 72(sp)	! line 767
	mv	tmp, ra	! line 767
	sw	tmp, 84(sp)	! line 767
	addi	sp, sp, 88	! line 767
	jal	ra, sqrt.2497	! line 767
	subi	sp, sp, 88	! line 767
	lw	tmp, 84(sp)	! line 767
	mv	ra, tmp	! line 767
	lw	s0, 32(sp)	! line 768
	fsw	f0, 80(sp)	! line 768
	mv	tmp, ra	! line 768
	sw	tmp, 92(sp)	! line 768
	addi	sp, sp, 96	! line 768
	jal	ra, o_isinvert.2583	! line 768
	subi	sp, sp, 96	! line 768
	lw	tmp, 92(sp)	! line 768
	mv	ra, tmp	! line 768
	li	s1, 0	! line 768
	bne	s0, s1, beq_else.9142	! line 768
	flw	f0, 80(sp)	! line 768
	mv	tmp, ra	! line 768
	sw	tmp, 92(sp)	! line 768
	addi	sp, sp, 96	! line 768
	jal	ra, min_caml_fneg	! line 768
	subi	sp, sp, 96	! line 768
	lw	tmp, 92(sp)	! line 768
	mv	ra, tmp	! line 768
	jal	x0, beq_cont.9143	! line 768
beq_else.9142:
	flw	f0, 80(sp)	! line 768
beq_cont.9143:
	flw	f1, 48(sp)	! line 769
	fsub	f0, f0, f1	! line 769
	flw	f1, 40(sp)	! line 769
	fdiv	f0, f0, f1	! line 769
	lw	s0, 0(sp)	! line 769
	fsw	f0, 0(s0)	! line 769
	li	s0, 1	! line 769
	ret
beq_else.9138:
	li	s0, 0	! line 755
	ret
solver.2711:
	lw	t0, 16(t7)	! line 0
	lw	t1, 12(t7)	! line 0
	lw	t2, 8(t7)	! line 0
	lw	t3, 4(t7)	! line 0
	slli	s0, s0, 2	! line 778
	add	t4, t3, s0	! line 778
	add	s0, t3, s0	! line 778
	flw	f0, 0(s2)	! line 780
	sw	t1, 0(sp)	! line 780
	sw	t0, 4(sp)	! line 780
	sw	s1, 8(sp)	! line 780
	sw	t2, 12(sp)	! line 780
	sw	t4, 16(sp)	! line 780
	sw	s2, 20(sp)	! line 780
	fsw	f0, 24(sp)	! line 780
	mv	tmp, ra	! line 780
	mv	s0, t4	! line 780
	sw	tmp, 36(sp)	! line 780
	addi	sp, sp, 40	! line 780
	jal	ra, o_param_x.2595	! line 780
	subi	sp, sp, 40	! line 780
	lw	tmp, 36(sp)	! line 780
	mv	ra, tmp	! line 780
	flw	f1, 24(sp)	! line 780
	fsub	f0, f1, f0	! line 780
	lw	s0, 20(sp)	! line 781
	flw	f1, 8(s0)	! line 781
	lw	s1, 16(sp)	! line 781
	fsw	f0, 32(sp)	! line 781
	fsw	f1, 40(sp)	! line 781
	mv	tmp, ra	! line 781
	mv	s0, s1	! line 781
	sw	tmp, 52(sp)	! line 781
	addi	sp, sp, 56	! line 781
	jal	ra, o_param_y.2597	! line 781
	subi	sp, sp, 56	! line 781
	lw	tmp, 52(sp)	! line 781
	mv	ra, tmp	! line 781
	flw	f1, 40(sp)	! line 781
	fsub	f0, f1, f0	! line 781
	lw	s0, 20(sp)	! line 782
	flw	f1, 16(s0)	! line 782
	lw	s0, 16(sp)	! line 782
	fsw	f0, 48(sp)	! line 782
	fsw	f1, 56(sp)	! line 782
	mv	tmp, ra	! line 782
	sw	tmp, 68(sp)	! line 782
	addi	sp, sp, 72	! line 782
	jal	ra, o_param_z.2599	! line 782
	subi	sp, sp, 72	! line 782
	lw	tmp, 68(sp)	! line 782
	mv	ra, tmp	! line 782
	flw	f1, 56(sp)	! line 782
	fsub	f0, f1, f0	! line 782
	lw	s0, 16(sp)	! line 783
	fsw	f0, 64(sp)	! line 783
	mv	tmp, ra	! line 783
	sw	tmp, 76(sp)	! line 783
	addi	sp, sp, 80	! line 783
	jal	ra, o_form.2579	! line 783
	subi	sp, sp, 80	! line 783
	lw	tmp, 76(sp)	! line 783
	mv	ra, tmp	! line 783
	li	s1, 1	! line 785
	bne	s0, s1, beq_else.9144	! line 785-787
	flw	f0, 32(sp)	! line 785
	flw	f1, 48(sp)	! line 785
	flw	f2, 64(sp)	! line 785
	lw	s0, 16(sp)	! line 785
	lw	s1, 8(sp)	! line 785
	lw	t7, 12(sp)	! line 785
	lw	t6, 0(t7)	! line 785
	jalr	x0, 0(t6)	! line 785
beq_else.9144:
	li	s1, 2	! line 786
	bne	s0, s1, beq_else.9145	! line 786-787
	flw	f0, 32(sp)	! line 786
	flw	f1, 48(sp)	! line 786
	flw	f2, 64(sp)	! line 786
	lw	s0, 16(sp)	! line 786
	lw	s1, 8(sp)	! line 786
	lw	t7, 4(sp)	! line 786
	lw	t6, 0(t7)	! line 786
	jalr	x0, 0(t6)	! line 786
beq_else.9145:
	flw	f0, 32(sp)	! line 787
	flw	f1, 48(sp)	! line 787
	flw	f2, 64(sp)	! line 787
	lw	s0, 16(sp)	! line 787
	lw	s1, 8(sp)	! line 787
	lw	t7, 0(sp)	! line 787
	lw	t6, 0(t7)	! line 787
	jalr	x0, 0(t6)	! line 787
solver_rect_fast.2715:
	lw	t0, 4(t7)	! line 0
	flw	f3, 0(s2)	! line 795
	fsub	f3, f3, f0	! line 795
	flw	f4, 8(s2)	! line 795
	fmul	f3, f3, f4	! line 795
	flw	f4, 8(s1)	! line 797
	fmul	f4, f4, f3	! line 797
	fadd	f4, f4, f1	! line 797
	sw	t0, 0(sp)	! line 797
	fsw	f0, 8(sp)	! line 797
	fsw	f1, 16(sp)	! line 797
	sw	s2, 24(sp)	! line 797
	fsw	f2, 32(sp)	! line 797
	fsw	f3, 40(sp)	! line 797
	sw	s1, 48(sp)	! line 797
	sw	s0, 52(sp)	! line 797
	mv	tmp, ra	! line 797
	fmv	f0, f4	! line 797
	sw	tmp, 60(sp)	! line 797
	addi	sp, sp, 64	! line 797
	jal	ra, min_caml_fabs	! line 797
	subi	sp, sp, 64	! line 797
	lw	tmp, 60(sp)	! line 797
	mv	ra, tmp	! line 797
	lw	s0, 52(sp)	! line 797
	fsw	f0, 56(sp)	! line 797
	mv	tmp, ra	! line 797
	sw	tmp, 68(sp)	! line 797
	addi	sp, sp, 72	! line 797
	jal	ra, o_param_b.2589	! line 797
	subi	sp, sp, 72	! line 797
	lw	tmp, 68(sp)	! line 797
	fmv	f1, f0	! line 797
	mv	ra, tmp	! line 797
	flw	f0, 56(sp)	! line 797
	mv	tmp, ra	! line 797
	sw	tmp, 68(sp)	! line 797
	addi	sp, sp, 72	! line 797
	jal	ra, min_caml_fless	! line 797
	subi	sp, sp, 72	! line 797
	lw	tmp, 68(sp)	! line 797
	mv	ra, tmp	! line 797
	li	s1, 0	! line 797-801
	bne	s0, s1, beq_else.9148	! line 797-801
	li	s0, 0	! line 801
	jal	x0, beq_cont.9149	! line 797-801
beq_else.9148:
	lw	s0, 48(sp)	! line 798
	flw	f0, 16(s0)	! line 798
	flw	f1, 40(sp)	! line 798
	fmul	f0, f0, f1	! line 798
	flw	f2, 32(sp)	! line 798
	fadd	f0, f0, f2	! line 798
	mv	tmp, ra	! line 798
	sw	tmp, 68(sp)	! line 798
	addi	sp, sp, 72	! line 798
	jal	ra, min_caml_fabs	! line 798
	subi	sp, sp, 72	! line 798
	lw	tmp, 68(sp)	! line 798
	mv	ra, tmp	! line 798
	lw	s0, 52(sp)	! line 798
	fsw	f0, 64(sp)	! line 798
	mv	tmp, ra	! line 798
	sw	tmp, 76(sp)	! line 798
	addi	sp, sp, 80	! line 798
	jal	ra, o_param_c.2591	! line 798
	subi	sp, sp, 80	! line 798
	lw	tmp, 76(sp)	! line 798
	fmv	f1, f0	! line 798
	mv	ra, tmp	! line 798
	flw	f0, 64(sp)	! line 798
	mv	tmp, ra	! line 798
	sw	tmp, 76(sp)	! line 798
	addi	sp, sp, 80	! line 798
	jal	ra, min_caml_fless	! line 798
	subi	sp, sp, 80	! line 798
	lw	tmp, 76(sp)	! line 798
	mv	ra, tmp	! line 798
	li	s1, 0	! line 798-800
	bne	s0, s1, beq_else.9150	! line 798-800
	li	s0, 0	! line 800
	jal	x0, beq_cont.9151	! line 798-800
beq_else.9150:
	lw	s0, 24(sp)	! line 799
	flw	f0, 8(s0)	! line 799
	mv	tmp, ra	! line 799
	sw	tmp, 76(sp)	! line 799
	addi	sp, sp, 80	! line 799
	jal	ra, min_caml_fiszero	! line 799
	subi	sp, sp, 80	! line 799
	lw	tmp, 76(sp)	! line 799
	mv	ra, tmp	! line 799
	xori	s0, s0, 1	! line 799
beq_cont.9151:
beq_cont.9149:
	li	s1, 0	! line 796-823
	bne	s0, s1, beq_else.9152	! line 796-823
	lw	s0, 24(sp)	! line 804
	flw	f0, 16(s0)	! line 804
	flw	f1, 16(sp)	! line 804
	fsub	f0, f0, f1	! line 804
	flw	f2, 24(s0)	! line 804
	fmul	f0, f0, f2	! line 804
	lw	s1, 48(sp)	! line 806
	flw	f2, 0(s1)	! line 806
	fmul	f2, f2, f0	! line 806
	flw	f3, 8(sp)	! line 806
	fadd	f2, f2, f3	! line 806
	fsw	f0, 72(sp)	! line 806
	mv	tmp, ra	! line 806
	fmv	f0, f2	! line 806
	sw	tmp, 84(sp)	! line 806
	addi	sp, sp, 88	! line 806
	jal	ra, min_caml_fabs	! line 806
	subi	sp, sp, 88	! line 806
	lw	tmp, 84(sp)	! line 806
	mv	ra, tmp	! line 806
	lw	s0, 52(sp)	! line 806
	fsw	f0, 80(sp)	! line 806
	mv	tmp, ra	! line 806
	sw	tmp, 92(sp)	! line 806
	addi	sp, sp, 96	! line 806
	jal	ra, o_param_a.2587	! line 806
	subi	sp, sp, 96	! line 806
	lw	tmp, 92(sp)	! line 806
	fmv	f1, f0	! line 806
	mv	ra, tmp	! line 806
	flw	f0, 80(sp)	! line 806
	mv	tmp, ra	! line 806
	sw	tmp, 92(sp)	! line 806
	addi	sp, sp, 96	! line 806
	jal	ra, min_caml_fless	! line 806
	subi	sp, sp, 96	! line 806
	lw	tmp, 92(sp)	! line 806
	mv	ra, tmp	! line 806
	li	s1, 0	! line 806-810
	bne	s0, s1, beq_else.9153	! line 806-810
	li	s0, 0	! line 810
	jal	x0, beq_cont.9154	! line 806-810
beq_else.9153:
	lw	s0, 48(sp)	! line 807
	flw	f0, 16(s0)	! line 807
	flw	f1, 72(sp)	! line 807
	fmul	f0, f0, f1	! line 807
	flw	f2, 32(sp)	! line 807
	fadd	f0, f0, f2	! line 807
	mv	tmp, ra	! line 807
	sw	tmp, 92(sp)	! line 807
	addi	sp, sp, 96	! line 807
	jal	ra, min_caml_fabs	! line 807
	subi	sp, sp, 96	! line 807
	lw	tmp, 92(sp)	! line 807
	mv	ra, tmp	! line 807
	lw	s0, 52(sp)	! line 807
	fsw	f0, 88(sp)	! line 807
	mv	tmp, ra	! line 807
	sw	tmp, 100(sp)	! line 807
	addi	sp, sp, 104	! line 807
	jal	ra, o_param_c.2591	! line 807
	subi	sp, sp, 104	! line 807
	lw	tmp, 100(sp)	! line 807
	fmv	f1, f0	! line 807
	mv	ra, tmp	! line 807
	flw	f0, 88(sp)	! line 807
	mv	tmp, ra	! line 807
	sw	tmp, 100(sp)	! line 807
	addi	sp, sp, 104	! line 807
	jal	ra, min_caml_fless	! line 807
	subi	sp, sp, 104	! line 807
	lw	tmp, 100(sp)	! line 807
	mv	ra, tmp	! line 807
	li	s1, 0	! line 807-809
	bne	s0, s1, beq_else.9155	! line 807-809
	li	s0, 0	! line 809
	jal	x0, beq_cont.9156	! line 807-809
beq_else.9155:
	lw	s0, 24(sp)	! line 808
	flw	f0, 24(s0)	! line 808
	mv	tmp, ra	! line 808
	sw	tmp, 100(sp)	! line 808
	addi	sp, sp, 104	! line 808
	jal	ra, min_caml_fiszero	! line 808
	subi	sp, sp, 104	! line 808
	lw	tmp, 100(sp)	! line 808
	mv	ra, tmp	! line 808
	xori	s0, s0, 1	! line 808
beq_cont.9156:
beq_cont.9154:
	li	s1, 0	! line 805-823
	bne	s0, s1, beq_else.9157	! line 805-823
	lw	s0, 24(sp)	! line 813
	flw	f0, 32(s0)	! line 813
	flw	f1, 32(sp)	! line 813
	fsub	f0, f0, f1	! line 813
	flw	f1, 40(s0)	! line 813
	fmul	f0, f0, f1	! line 813
	lw	s1, 48(sp)	! line 815
	flw	f1, 0(s1)	! line 815
	fmul	f1, f1, f0	! line 815
	flw	f2, 8(sp)	! line 815
	fadd	f1, f1, f2	! line 815
	fsw	f0, 96(sp)	! line 815
	mv	tmp, ra	! line 815
	fmv	f0, f1	! line 815
	sw	tmp, 108(sp)	! line 815
	addi	sp, sp, 112	! line 815
	jal	ra, min_caml_fabs	! line 815
	subi	sp, sp, 112	! line 815
	lw	tmp, 108(sp)	! line 815
	mv	ra, tmp	! line 815
	lw	s0, 52(sp)	! line 815
	fsw	f0, 104(sp)	! line 815
	mv	tmp, ra	! line 815
	sw	tmp, 116(sp)	! line 815
	addi	sp, sp, 120	! line 815
	jal	ra, o_param_a.2587	! line 815
	subi	sp, sp, 120	! line 815
	lw	tmp, 116(sp)	! line 815
	fmv	f1, f0	! line 815
	mv	ra, tmp	! line 815
	flw	f0, 104(sp)	! line 815
	mv	tmp, ra	! line 815
	sw	tmp, 116(sp)	! line 815
	addi	sp, sp, 120	! line 815
	jal	ra, min_caml_fless	! line 815
	subi	sp, sp, 120	! line 815
	lw	tmp, 116(sp)	! line 815
	mv	ra, tmp	! line 815
	li	s1, 0	! line 815-819
	bne	s0, s1, beq_else.9158	! line 815-819
	li	s0, 0	! line 819
	jal	x0, beq_cont.9159	! line 815-819
beq_else.9158:
	lw	s0, 48(sp)	! line 816
	flw	f0, 8(s0)	! line 816
	flw	f1, 96(sp)	! line 816
	fmul	f0, f0, f1	! line 816
	flw	f2, 16(sp)	! line 816
	fadd	f0, f0, f2	! line 816
	mv	tmp, ra	! line 816
	sw	tmp, 116(sp)	! line 816
	addi	sp, sp, 120	! line 816
	jal	ra, min_caml_fabs	! line 816
	subi	sp, sp, 120	! line 816
	lw	tmp, 116(sp)	! line 816
	mv	ra, tmp	! line 816
	lw	s0, 52(sp)	! line 816
	fsw	f0, 112(sp)	! line 816
	mv	tmp, ra	! line 816
	sw	tmp, 124(sp)	! line 816
	addi	sp, sp, 128	! line 816
	jal	ra, o_param_b.2589	! line 816
	subi	sp, sp, 128	! line 816
	lw	tmp, 124(sp)	! line 816
	fmv	f1, f0	! line 816
	mv	ra, tmp	! line 816
	flw	f0, 112(sp)	! line 816
	mv	tmp, ra	! line 816
	sw	tmp, 124(sp)	! line 816
	addi	sp, sp, 128	! line 816
	jal	ra, min_caml_fless	! line 816
	subi	sp, sp, 128	! line 816
	lw	tmp, 124(sp)	! line 816
	mv	ra, tmp	! line 816
	li	s1, 0	! line 816-818
	bne	s0, s1, beq_else.9160	! line 816-818
	li	s0, 0	! line 818
	jal	x0, beq_cont.9161	! line 816-818
beq_else.9160:
	lw	s0, 24(sp)	! line 817
	flw	f0, 40(s0)	! line 817
	mv	tmp, ra	! line 817
	sw	tmp, 124(sp)	! line 817
	addi	sp, sp, 128	! line 817
	jal	ra, min_caml_fiszero	! line 817
	subi	sp, sp, 128	! line 817
	lw	tmp, 124(sp)	! line 817
	mv	ra, tmp	! line 817
	xori	s0, s0, 1	! line 817
beq_cont.9161:
beq_cont.9159:
	li	s1, 0	! line 814-823
	bne	s0, s1, beq_else.9162	! line 814-823
	li	s0, 0	! line 823
	ret
beq_else.9162:
	lw	s0, 0(sp)	! line 821
	flw	f0, 96(sp)	! line 821
	fsw	f0, 0(s0)	! line 821
	li	s0, 3	! line 821
	ret
beq_else.9157:
	lw	s0, 0(sp)	! line 812
	flw	f0, 72(sp)	! line 812
	fsw	f0, 0(s0)	! line 812
	li	s0, 2	! line 812
	ret
beq_else.9152:
	lw	s0, 0(sp)	! line 803
	flw	f0, 40(sp)	! line 803
	fsw	f0, 0(s0)	! line 803
	li	s0, 1	! line 803
	ret
solver_surface_fast.2722:
	lw	s0, 4(t7)	! line 0
	flw	f3, 0(s1)	! line 828
	sw	s0, 0(sp)	! line 828
	fsw	f2, 8(sp)	! line 828
	fsw	f1, 16(sp)	! line 828
	fsw	f0, 24(sp)	! line 828
	sw	s1, 32(sp)	! line 828
	mv	tmp, ra	! line 828
	fmv	f0, f3	! line 828
	sw	tmp, 36(sp)	! line 828
	addi	sp, sp, 40	! line 828
	jal	ra, min_caml_fisneg	! line 828
	subi	sp, sp, 40	! line 828
	lw	tmp, 36(sp)	! line 828
	mv	ra, tmp	! line 828
	li	s1, 0	! line 828-832
	bne	s0, s1, beq_else.9164	! line 828-832
	li	s0, 0	! line 832
	ret
beq_else.9164:
	lw	s0, 32(sp)	! line 830
	flw	f0, 8(s0)	! line 830
	flw	f1, 24(sp)	! line 830
	fmul	f0, f0, f1	! line 830
	flw	f1, 16(s0)	! line 830
	flw	f2, 16(sp)	! line 830
	fmul	f1, f1, f2	! line 830
	fadd	f0, f0, f1	! line 830
	flw	f1, 24(s0)	! line 830
	flw	f2, 8(sp)	! line 830
	fmul	f1, f1, f2	! line 830
	fadd	f0, f0, f1	! line 830
	lw	s0, 0(sp)	! line 829-830
	fsw	f0, 0(s0)	! line 829-830
	li	s0, 1	! line 831
	ret
solver_second_fast.2728:
	lw	s2, 4(t7)	! line 0
	flw	f3, 0(s1)	! line 838
	sw	s2, 0(sp)	! line 839
	fsw	f3, 8(sp)	! line 839
	sw	s0, 16(sp)	! line 839
	fsw	f2, 24(sp)	! line 839
	fsw	f1, 32(sp)	! line 839
	fsw	f0, 40(sp)	! line 839
	sw	s1, 48(sp)	! line 839
	mv	tmp, ra	! line 839
	fmv	f0, f3	! line 839
	sw	tmp, 52(sp)	! line 839
	addi	sp, sp, 56	! line 839
	jal	ra, min_caml_fiszero	! line 839
	subi	sp, sp, 56	! line 839
	lw	tmp, 52(sp)	! line 839
	mv	ra, tmp	! line 839
	li	s1, 0	! line 839-852
	bne	s0, s1, beq_else.9167	! line 839-852
	lw	s0, 48(sp)	! line 842
	flw	f0, 8(s0)	! line 842
	flw	f1, 40(sp)	! line 842
	fmul	f0, f0, f1	! line 842
	flw	f2, 16(s0)	! line 842
	flw	f3, 32(sp)	! line 842
	fmul	f2, f2, f3	! line 842
	fadd	f0, f0, f2	! line 842
	flw	f2, 24(s0)	! line 842
	flw	f4, 24(sp)	! line 842
	fmul	f2, f2, f4	! line 842
	fadd	f0, f0, f2	! line 842
	lw	s1, 16(sp)	! line 843
	fsw	f0, 56(sp)	! line 843
	mv	tmp, ra	! line 843
	mv	s0, s1	! line 843
	fmv	f2, f4	! line 843
	fmv	f0, f1	! line 843
	fmv	f1, f3	! line 843
	sw	tmp, 68(sp)	! line 843
	addi	sp, sp, 72	! line 843
	jal	ra, quadratic.2692	! line 843
	subi	sp, sp, 72	! line 843
	lw	tmp, 68(sp)	! line 843
	mv	ra, tmp	! line 843
	lw	s0, 16(sp)	! line 844
	fsw	f0, 64(sp)	! line 844
	mv	tmp, ra	! line 844
	sw	tmp, 76(sp)	! line 844
	addi	sp, sp, 80	! line 844
	jal	ra, o_form.2579	! line 844
	subi	sp, sp, 80	! line 844
	lw	tmp, 76(sp)	! line 844
	mv	ra, tmp	! line 844
	li	s1, 3	! line 844
	bne	s0, s1, beq_else.9169	! line 844
	li	tmp, l.6138
	flw	f0, 0(tmp)	! line 844
	flw	f1, 64(sp)	! line 844
	fsub	f0, f1, f0	! line 844
	jal	x0, beq_cont.9170	! line 844
beq_else.9169:
	flw	f0, 64(sp)	! line 844
beq_cont.9170:
	flw	f1, 56(sp)	! line 845
	fsw	f0, 72(sp)	! line 845
	mv	tmp, ra	! line 845
	fmv	f0, f1	! line 845
	sw	tmp, 84(sp)	! line 845
	addi	sp, sp, 88	! line 845
	jal	ra, min_caml_fsqr	! line 845
	subi	sp, sp, 88	! line 845
	lw	tmp, 84(sp)	! line 845
	mv	ra, tmp	! line 845
	flw	f1, 72(sp)	! line 845
	flw	f2, 8(sp)	! line 845
	fmul	f1, f2, f1	! line 845
	fsub	f0, f0, f1	! line 845
	fsw	f0, 80(sp)	! line 846
	mv	tmp, ra	! line 846
	sw	tmp, 92(sp)	! line 846
	addi	sp, sp, 96	! line 846
	jal	ra, min_caml_fispos	! line 846
	subi	sp, sp, 96	! line 846
	lw	tmp, 92(sp)	! line 846
	mv	ra, tmp	! line 846
	li	s1, 0	! line 846-852
	bne	s0, s1, beq_else.9171	! line 846-852
	li	s0, 0	! line 852
	ret
beq_else.9171:
	lw	s0, 16(sp)	! line 847
	mv	tmp, ra	! line 847
	sw	tmp, 92(sp)	! line 847
	addi	sp, sp, 96	! line 847
	jal	ra, o_isinvert.2583	! line 847
	subi	sp, sp, 96	! line 847
	lw	tmp, 92(sp)	! line 847
	mv	ra, tmp	! line 847
	li	s1, 0	! line 847-850
	bne	s0, s1, beq_else.9172	! line 847-850
	flw	f0, 80(sp)	! line 850
	mv	tmp, ra	! line 850
	sw	tmp, 92(sp)	! line 850
	addi	sp, sp, 96	! line 850
	jal	ra, sqrt.2497	! line 850
	subi	sp, sp, 96	! line 850
	lw	tmp, 92(sp)	! line 850
	mv	ra, tmp	! line 850
	flw	f1, 56(sp)	! line 850
	fsub	f0, f1, f0	! line 850
	lw	s0, 48(sp)	! line 850
	flw	f1, 32(s0)	! line 850
	fmul	f0, f0, f1	! line 850
	lw	s0, 0(sp)	! line 850
	fsw	f0, 0(s0)	! line 850
	jal	x0, beq_cont.9173	! line 847-850
beq_else.9172:
	flw	f0, 80(sp)	! line 848
	mv	tmp, ra	! line 848
	sw	tmp, 92(sp)	! line 848
	addi	sp, sp, 96	! line 848
	jal	ra, sqrt.2497	! line 848
	subi	sp, sp, 96	! line 848
	lw	tmp, 92(sp)	! line 848
	mv	ra, tmp	! line 848
	flw	f1, 56(sp)	! line 848
	fadd	f0, f0, f1	! line 848
	lw	s0, 48(sp)	! line 848
	flw	f1, 32(s0)	! line 848
	fmul	f0, f0, f1	! line 848
	lw	s0, 0(sp)	! line 848
	fsw	f0, 0(s0)	! line 848
beq_cont.9173:
	li	s0, 1	! line 851
	ret
beq_else.9167:
	li	s0, 0	! line 840
	ret
solver_fast.2734:
	lw	t0, 16(t7)	! line 0
	lw	t1, 12(t7)	! line 0
	lw	t2, 8(t7)	! line 0
	lw	t3, 4(t7)	! line 0
	slli	t4, s0, 2	! line 857
	add	t5, t3, t4	! line 857
	add	t3, t3, t4	! line 857
	flw	f0, 0(s2)	! line 858
	sw	t1, 0(sp)	! line 858
	sw	t0, 4(sp)	! line 858
	sw	t2, 8(sp)	! line 858
	sw	s0, 12(sp)	! line 858
	sw	s1, 16(sp)	! line 858
	sw	t5, 20(sp)	! line 858
	sw	s2, 24(sp)	! line 858
	fsw	f0, 32(sp)	! line 858
	mv	tmp, ra	! line 858
	mv	s0, t5	! line 858
	sw	tmp, 44(sp)	! line 858
	addi	sp, sp, 48	! line 858
	jal	ra, o_param_x.2595	! line 858
	subi	sp, sp, 48	! line 858
	lw	tmp, 44(sp)	! line 858
	mv	ra, tmp	! line 858
	flw	f1, 32(sp)	! line 858
	fsub	f0, f1, f0	! line 858
	lw	s0, 24(sp)	! line 859
	flw	f1, 8(s0)	! line 859
	lw	s1, 20(sp)	! line 859
	fsw	f0, 40(sp)	! line 859
	fsw	f1, 48(sp)	! line 859
	mv	tmp, ra	! line 859
	mv	s0, s1	! line 859
	sw	tmp, 60(sp)	! line 859
	addi	sp, sp, 64	! line 859
	jal	ra, o_param_y.2597	! line 859
	subi	sp, sp, 64	! line 859
	lw	tmp, 60(sp)	! line 859
	mv	ra, tmp	! line 859
	flw	f1, 48(sp)	! line 859
	fsub	f0, f1, f0	! line 859
	lw	s0, 24(sp)	! line 860
	flw	f1, 16(s0)	! line 860
	lw	s0, 20(sp)	! line 860
	fsw	f0, 56(sp)	! line 860
	fsw	f1, 64(sp)	! line 860
	mv	tmp, ra	! line 860
	sw	tmp, 76(sp)	! line 860
	addi	sp, sp, 80	! line 860
	jal	ra, o_param_z.2599	! line 860
	subi	sp, sp, 80	! line 860
	lw	tmp, 76(sp)	! line 860
	mv	ra, tmp	! line 860
	flw	f1, 64(sp)	! line 860
	fsub	f0, f1, f0	! line 860
	lw	s0, 16(sp)	! line 861
	fsw	f0, 72(sp)	! line 861
	mv	tmp, ra	! line 861
	sw	tmp, 84(sp)	! line 861
	addi	sp, sp, 88	! line 861
	jal	ra, d_const.2640	! line 861
	subi	sp, sp, 88	! line 861
	lw	tmp, 84(sp)	! line 861
	mv	ra, tmp	! line 861
	lw	s1, 12(sp)	! line 862
	slli	s1, s1, 2	! line 862
	add	s2, s0, s1	! line 862
	add	s0, s0, s1	! line 862
	lw	s0, 20(sp)	! line 863
	sw	s2, 80(sp)	! line 863
	mv	tmp, ra	! line 863
	sw	tmp, 84(sp)	! line 863
	addi	sp, sp, 88	! line 863
	jal	ra, o_form.2579	! line 863
	subi	sp, sp, 88	! line 863
	lw	tmp, 84(sp)	! line 863
	mv	ra, tmp	! line 863
	li	s1, 1	! line 864
	bne	s0, s1, beq_else.9175	! line 864-869
	lw	s0, 16(sp)	! line 865
	mv	tmp, ra	! line 865
	sw	tmp, 84(sp)	! line 865
	addi	sp, sp, 88	! line 865
	jal	ra, d_vec.2638	! line 865
	subi	sp, sp, 88	! line 865
	lw	tmp, 84(sp)	! line 865
	mv	s1, s0	! line 865
	mv	ra, tmp	! line 865
	flw	f0, 40(sp)	! line 865
	flw	f1, 56(sp)	! line 865
	flw	f2, 72(sp)	! line 865
	lw	s0, 20(sp)	! line 865
	lw	s2, 80(sp)	! line 865
	lw	t7, 8(sp)	! line 865
	lw	t6, 0(t7)	! line 865
	jalr	x0, 0(t6)	! line 865
beq_else.9175:
	li	s1, 2	! line 866
	bne	s0, s1, beq_else.9176	! line 866-869
	flw	f0, 40(sp)	! line 867
	flw	f1, 56(sp)	! line 867
	flw	f2, 72(sp)	! line 867
	lw	s0, 20(sp)	! line 867
	lw	s1, 80(sp)	! line 867
	lw	t7, 4(sp)	! line 867
	lw	t6, 0(t7)	! line 867
	jalr	x0, 0(t6)	! line 867
beq_else.9176:
	flw	f0, 40(sp)	! line 869
	flw	f1, 56(sp)	! line 869
	flw	f2, 72(sp)	! line 869
	lw	s0, 20(sp)	! line 869
	lw	s1, 80(sp)	! line 869
	lw	t7, 0(sp)	! line 869
	lw	t6, 0(t7)	! line 869
	jalr	x0, 0(t6)	! line 869
solver_surface_fast2.2738:
	lw	s0, 4(t7)	! line 0
	flw	f0, 0(s1)	! line 877
	sw	s0, 0(sp)	! line 877
	sw	s2, 4(sp)	! line 877
	sw	s1, 8(sp)	! line 877
	mv	tmp, ra	! line 877
	sw	tmp, 12(sp)	! line 877
	addi	sp, sp, 16	! line 877
	jal	ra, min_caml_fisneg	! line 877
	subi	sp, sp, 16	! line 877
	lw	tmp, 12(sp)	! line 877
	mv	ra, tmp	! line 877
	li	s1, 0	! line 877-880
	bne	s0, s1, beq_else.9177	! line 877-880
	li	s0, 0	! line 880
	ret
beq_else.9177:
	lw	s0, 8(sp)	! line 878
	flw	f0, 0(s0)	! line 878
	lw	s0, 4(sp)	! line 878
	flw	f1, 24(s0)	! line 878
	fmul	f0, f0, f1	! line 878
	lw	s0, 0(sp)	! line 878
	fsw	f0, 0(s0)	! line 878
	li	s0, 1	! line 879
	ret
solver_second_fast2.2745:
	lw	t0, 4(t7)	! line 0
	flw	f3, 0(s1)	! line 886
	sw	t0, 0(sp)	! line 887
	sw	s0, 4(sp)	! line 887
	fsw	f3, 8(sp)	! line 887
	sw	s2, 16(sp)	! line 887
	fsw	f2, 24(sp)	! line 887
	fsw	f1, 32(sp)	! line 887
	fsw	f0, 40(sp)	! line 887
	sw	s1, 48(sp)	! line 887
	mv	tmp, ra	! line 887
	fmv	f0, f3	! line 887
	sw	tmp, 52(sp)	! line 887
	addi	sp, sp, 56	! line 887
	jal	ra, min_caml_fiszero	! line 887
	subi	sp, sp, 56	! line 887
	lw	tmp, 52(sp)	! line 887
	mv	ra, tmp	! line 887
	li	s1, 0	! line 887-899
	bne	s0, s1, beq_else.9179	! line 887-899
	lw	s0, 48(sp)	! line 890
	flw	f0, 8(s0)	! line 890
	flw	f1, 40(sp)	! line 890
	fmul	f0, f0, f1	! line 890
	flw	f1, 16(s0)	! line 890
	flw	f2, 32(sp)	! line 890
	fmul	f1, f1, f2	! line 890
	fadd	f0, f0, f1	! line 890
	flw	f1, 24(s0)	! line 890
	flw	f2, 24(sp)	! line 890
	fmul	f1, f1, f2	! line 890
	fadd	f0, f0, f1	! line 890
	lw	s1, 16(sp)	! line 891
	flw	f1, 24(s1)	! line 891
	fsw	f0, 56(sp)	! line 892
	fsw	f1, 64(sp)	! line 892
	mv	tmp, ra	! line 892
	sw	tmp, 76(sp)	! line 892
	addi	sp, sp, 80	! line 892
	jal	ra, min_caml_fsqr	! line 892
	subi	sp, sp, 80	! line 892
	lw	tmp, 76(sp)	! line 892
	mv	ra, tmp	! line 892
	flw	f1, 64(sp)	! line 892
	flw	f2, 8(sp)	! line 892
	fmul	f1, f2, f1	! line 892
	fsub	f0, f0, f1	! line 892
	fsw	f0, 72(sp)	! line 893
	mv	tmp, ra	! line 893
	sw	tmp, 84(sp)	! line 893
	addi	sp, sp, 88	! line 893
	jal	ra, min_caml_fispos	! line 893
	subi	sp, sp, 88	! line 893
	lw	tmp, 84(sp)	! line 893
	mv	ra, tmp	! line 893
	li	s1, 0	! line 893-899
	bne	s0, s1, beq_else.9181	! line 893-899
	li	s0, 0	! line 899
	ret
beq_else.9181:
	lw	s0, 4(sp)	! line 894
	mv	tmp, ra	! line 894
	sw	tmp, 84(sp)	! line 894
	addi	sp, sp, 88	! line 894
	jal	ra, o_isinvert.2583	! line 894
	subi	sp, sp, 88	! line 894
	lw	tmp, 84(sp)	! line 894
	mv	ra, tmp	! line 894
	li	s1, 0	! line 894-897
	bne	s0, s1, beq_else.9182	! line 894-897
	flw	f0, 72(sp)	! line 897
	mv	tmp, ra	! line 897
	sw	tmp, 84(sp)	! line 897
	addi	sp, sp, 88	! line 897
	jal	ra, sqrt.2497	! line 897
	subi	sp, sp, 88	! line 897
	lw	tmp, 84(sp)	! line 897
	mv	ra, tmp	! line 897
	flw	f1, 56(sp)	! line 897
	fsub	f0, f1, f0	! line 897
	lw	s0, 48(sp)	! line 897
	flw	f1, 32(s0)	! line 897
	fmul	f0, f0, f1	! line 897
	lw	s0, 0(sp)	! line 897
	fsw	f0, 0(s0)	! line 897
	jal	x0, beq_cont.9183	! line 894-897
beq_else.9182:
	flw	f0, 72(sp)	! line 895
	mv	tmp, ra	! line 895
	sw	tmp, 84(sp)	! line 895
	addi	sp, sp, 88	! line 895
	jal	ra, sqrt.2497	! line 895
	subi	sp, sp, 88	! line 895
	lw	tmp, 84(sp)	! line 895
	mv	ra, tmp	! line 895
	flw	f1, 56(sp)	! line 895
	fadd	f0, f0, f1	! line 895
	lw	s0, 48(sp)	! line 895
	flw	f1, 32(s0)	! line 895
	fmul	f0, f0, f1	! line 895
	lw	s0, 0(sp)	! line 895
	fsw	f0, 0(s0)	! line 895
beq_cont.9183:
	li	s0, 1	! line 898
	ret
beq_else.9179:
	li	s0, 0	! line 888
	ret
solver_fast2.2752:
	lw	s2, 16(t7)	! line 0
	lw	t0, 12(t7)	! line 0
	lw	t1, 8(t7)	! line 0
	lw	t2, 4(t7)	! line 0
	slli	t3, s0, 2	! line 904
	add	t4, t2, t3	! line 904
	add	t2, t2, t3	! line 904
	sw	t0, 0(sp)	! line 905
	sw	s2, 4(sp)	! line 905
	sw	t1, 8(sp)	! line 905
	sw	t4, 12(sp)	! line 905
	sw	s0, 16(sp)	! line 905
	sw	s1, 20(sp)	! line 905
	mv	tmp, ra	! line 905
	mv	s0, t4	! line 905
	sw	tmp, 28(sp)	! line 905
	addi	sp, sp, 32	! line 905
	jal	ra, o_param_ctbl.2617	! line 905
	subi	sp, sp, 32	! line 905
	lw	tmp, 28(sp)	! line 905
	mv	ra, tmp	! line 905
	flw	f0, 0(s0)	! line 906
	flw	f1, 8(s0)	! line 907
	flw	f2, 16(s0)	! line 908
	lw	s1, 20(sp)	! line 909
	sw	s0, 24(sp)	! line 909
	fsw	f2, 32(sp)	! line 909
	fsw	f1, 40(sp)	! line 909
	fsw	f0, 48(sp)	! line 909
	mv	tmp, ra	! line 909
	mv	s0, s1	! line 909
	sw	tmp, 60(sp)	! line 909
	addi	sp, sp, 64	! line 909
	jal	ra, d_const.2640	! line 909
	subi	sp, sp, 64	! line 909
	lw	tmp, 60(sp)	! line 909
	mv	ra, tmp	! line 909
	lw	s1, 16(sp)	! line 910
	slli	s1, s1, 2	! line 910
	add	s2, s0, s1	! line 910
	add	s0, s0, s1	! line 910
	lw	s0, 12(sp)	! line 911
	sw	s2, 56(sp)	! line 911
	mv	tmp, ra	! line 911
	sw	tmp, 60(sp)	! line 911
	addi	sp, sp, 64	! line 911
	jal	ra, o_form.2579	! line 911
	subi	sp, sp, 64	! line 911
	lw	tmp, 60(sp)	! line 911
	mv	ra, tmp	! line 911
	li	s1, 1	! line 912
	bne	s0, s1, beq_else.9185	! line 912-917
	lw	s0, 20(sp)	! line 913
	mv	tmp, ra	! line 913
	sw	tmp, 60(sp)	! line 913
	addi	sp, sp, 64	! line 913
	jal	ra, d_vec.2638	! line 913
	subi	sp, sp, 64	! line 913
	lw	tmp, 60(sp)	! line 913
	mv	s1, s0	! line 913
	mv	ra, tmp	! line 913
	flw	f0, 48(sp)	! line 913
	flw	f1, 40(sp)	! line 913
	flw	f2, 32(sp)	! line 913
	lw	s0, 12(sp)	! line 913
	lw	s2, 56(sp)	! line 913
	lw	t7, 8(sp)	! line 913
	lw	t6, 0(t7)	! line 913
	jalr	x0, 0(t6)	! line 913
beq_else.9185:
	li	s1, 2	! line 914
	bne	s0, s1, beq_else.9186	! line 914-917
	flw	f0, 48(sp)	! line 915
	flw	f1, 40(sp)	! line 915
	flw	f2, 32(sp)	! line 915
	lw	s0, 12(sp)	! line 915
	lw	s1, 56(sp)	! line 915
	lw	s2, 24(sp)	! line 915
	lw	t7, 4(sp)	! line 915
	lw	t6, 0(t7)	! line 915
	jalr	x0, 0(t6)	! line 915
beq_else.9186:
	flw	f0, 48(sp)	! line 917
	flw	f1, 40(sp)	! line 917
	flw	f2, 32(sp)	! line 917
	lw	s0, 12(sp)	! line 917
	lw	s1, 56(sp)	! line 917
	lw	s2, 24(sp)	! line 917
	lw	t7, 0(sp)	! line 917
	lw	t6, 0(t7)	! line 917
	jalr	x0, 0(t6)	! line 917
setup_rect_table.2755:
	li	s2, 6	! line 924
	li	tmp, l.6142
	flw	f0, 0(tmp)	! line 924
	sw	s1, 0(sp)	! line 924
	sw	s0, 4(sp)	! line 924
	mv	tmp, ra	! line 924
	mv	s0, s2	! line 924
	sw	tmp, 12(sp)	! line 924
	addi	sp, sp, 16	! line 924
	jal	ra, min_caml_create_float_array	! line 924
	subi	sp, sp, 16	! line 924
	lw	tmp, 12(sp)	! line 924
	mv	ra, tmp	! line 924
	lw	s1, 4(sp)	! line 926
	flw	f0, 0(s1)	! line 926
	sw	s0, 8(sp)	! line 926
	mv	tmp, ra	! line 926
	sw	tmp, 12(sp)	! line 926
	addi	sp, sp, 16	! line 926
	jal	ra, min_caml_fiszero	! line 926
	subi	sp, sp, 16	! line 926
	lw	tmp, 12(sp)	! line 926
	mv	ra, tmp	! line 926
	li	s1, 0	! line 926-933
	bne	s0, s1, beq_else.9187	! line 926-933
	lw	s0, 0(sp)	! line 930
	mv	tmp, ra	! line 930
	sw	tmp, 12(sp)	! line 930
	addi	sp, sp, 16	! line 930
	jal	ra, o_isinvert.2583	! line 930
	subi	sp, sp, 16	! line 930
	lw	tmp, 12(sp)	! line 930
	mv	ra, tmp	! line 930
	lw	s1, 4(sp)	! line 930
	flw	f0, 0(s1)	! line 930
	sw	s0, 12(sp)	! line 930
	mv	tmp, ra	! line 930
	sw	tmp, 20(sp)	! line 930
	addi	sp, sp, 24	! line 930
	jal	ra, min_caml_fisneg	! line 930
	subi	sp, sp, 24	! line 930
	lw	tmp, 20(sp)	! line 930
	mv	ra, tmp	! line 930
	lw	s1, 12(sp)	! line 930
	xor	s0, s1, s0	! line 930
	lw	s1, 0(sp)	! line 930
	sw	s0, 16(sp)	! line 930
	mv	tmp, ra	! line 930
	mv	s0, s1	! line 930
	sw	tmp, 20(sp)	! line 930
	addi	sp, sp, 24	! line 930
	jal	ra, o_param_a.2587	! line 930
	subi	sp, sp, 24	! line 930
	lw	tmp, 20(sp)	! line 930
	mv	ra, tmp	! line 930
	lw	s0, 16(sp)	! line 930
	mv	tmp, ra	! line 930
	sw	tmp, 20(sp)	! line 930
	addi	sp, sp, 24	! line 930
	jal	ra, fneg_cond.2533	! line 930
	subi	sp, sp, 24	! line 930
	lw	tmp, 20(sp)	! line 930
	mv	ra, tmp	! line 930
	lw	s0, 8(sp)	! line 930
	fsw	f0, 0(s0)	! line 930
	li	tmp, l.6138
	flw	f0, 0(tmp)	! line 932
	lw	s1, 4(sp)	! line 932
	flw	f1, 0(s1)	! line 932
	fdiv	f0, f0, f1	! line 932
	fsw	f0, 8(s0)	! line 932
	jal	x0, beq_cont.9188	! line 926-933
beq_else.9187:
	li	tmp, l.6142
	flw	f0, 0(tmp)	! line 927
	lw	s0, 8(sp)	! line 927
	fsw	f0, 8(s0)	! line 927
beq_cont.9188:
	lw	s1, 4(sp)	! line 934
	flw	f0, 8(s1)	! line 934
	mv	tmp, ra	! line 934
	sw	tmp, 20(sp)	! line 934
	addi	sp, sp, 24	! line 934
	jal	ra, min_caml_fiszero	! line 934
	subi	sp, sp, 24	! line 934
	lw	tmp, 20(sp)	! line 934
	mv	ra, tmp	! line 934
	li	s1, 0	! line 934-939
	bne	s0, s1, beq_else.9189	! line 934-939
	lw	s0, 0(sp)	! line 937
	mv	tmp, ra	! line 937
	sw	tmp, 20(sp)	! line 937
	addi	sp, sp, 24	! line 937
	jal	ra, o_isinvert.2583	! line 937
	subi	sp, sp, 24	! line 937
	lw	tmp, 20(sp)	! line 937
	mv	ra, tmp	! line 937
	lw	s1, 4(sp)	! line 937
	flw	f0, 8(s1)	! line 937
	sw	s0, 20(sp)	! line 937
	mv	tmp, ra	! line 937
	sw	tmp, 28(sp)	! line 937
	addi	sp, sp, 32	! line 937
	jal	ra, min_caml_fisneg	! line 937
	subi	sp, sp, 32	! line 937
	lw	tmp, 28(sp)	! line 937
	mv	ra, tmp	! line 937
	lw	s1, 20(sp)	! line 937
	xor	s0, s1, s0	! line 937
	lw	s1, 0(sp)	! line 937
	sw	s0, 24(sp)	! line 937
	mv	tmp, ra	! line 937
	mv	s0, s1	! line 937
	sw	tmp, 28(sp)	! line 937
	addi	sp, sp, 32	! line 937
	jal	ra, o_param_b.2589	! line 937
	subi	sp, sp, 32	! line 937
	lw	tmp, 28(sp)	! line 937
	mv	ra, tmp	! line 937
	lw	s0, 24(sp)	! line 937
	mv	tmp, ra	! line 937
	sw	tmp, 28(sp)	! line 937
	addi	sp, sp, 32	! line 937
	jal	ra, fneg_cond.2533	! line 937
	subi	sp, sp, 32	! line 937
	lw	tmp, 28(sp)	! line 937
	mv	ra, tmp	! line 937
	lw	s0, 8(sp)	! line 937
	fsw	f0, 16(s0)	! line 937
	li	tmp, l.6138
	flw	f0, 0(tmp)	! line 938
	lw	s1, 4(sp)	! line 938
	flw	f1, 8(s1)	! line 938
	fdiv	f0, f0, f1	! line 938
	fsw	f0, 24(s0)	! line 938
	jal	x0, beq_cont.9190	! line 934-939
beq_else.9189:
	li	tmp, l.6142
	flw	f0, 0(tmp)	! line 935
	lw	s0, 8(sp)	! line 935
	fsw	f0, 24(s0)	! line 935
beq_cont.9190:
	lw	s1, 4(sp)	! line 940
	flw	f0, 16(s1)	! line 940
	mv	tmp, ra	! line 940
	sw	tmp, 28(sp)	! line 940
	addi	sp, sp, 32	! line 940
	jal	ra, min_caml_fiszero	! line 940
	subi	sp, sp, 32	! line 940
	lw	tmp, 28(sp)	! line 940
	mv	ra, tmp	! line 940
	li	s1, 0	! line 940-945
	bne	s0, s1, beq_else.9191	! line 940-945
	lw	s0, 0(sp)	! line 943
	mv	tmp, ra	! line 943
	sw	tmp, 28(sp)	! line 943
	addi	sp, sp, 32	! line 943
	jal	ra, o_isinvert.2583	! line 943
	subi	sp, sp, 32	! line 943
	lw	tmp, 28(sp)	! line 943
	mv	ra, tmp	! line 943
	lw	s1, 4(sp)	! line 943
	flw	f0, 16(s1)	! line 943
	sw	s0, 28(sp)	! line 943
	mv	tmp, ra	! line 943
	sw	tmp, 36(sp)	! line 943
	addi	sp, sp, 40	! line 943
	jal	ra, min_caml_fisneg	! line 943
	subi	sp, sp, 40	! line 943
	lw	tmp, 36(sp)	! line 943
	mv	ra, tmp	! line 943
	lw	s1, 28(sp)	! line 943
	xor	s0, s1, s0	! line 943
	lw	s1, 0(sp)	! line 943
	sw	s0, 32(sp)	! line 943
	mv	tmp, ra	! line 943
	mv	s0, s1	! line 943
	sw	tmp, 36(sp)	! line 943
	addi	sp, sp, 40	! line 943
	jal	ra, o_param_c.2591	! line 943
	subi	sp, sp, 40	! line 943
	lw	tmp, 36(sp)	! line 943
	mv	ra, tmp	! line 943
	lw	s0, 32(sp)	! line 943
	mv	tmp, ra	! line 943
	sw	tmp, 36(sp)	! line 943
	addi	sp, sp, 40	! line 943
	jal	ra, fneg_cond.2533	! line 943
	subi	sp, sp, 40	! line 943
	lw	tmp, 36(sp)	! line 943
	mv	ra, tmp	! line 943
	lw	s0, 8(sp)	! line 943
	fsw	f0, 32(s0)	! line 943
	li	tmp, l.6138
	flw	f0, 0(tmp)	! line 944
	lw	s1, 4(sp)	! line 944
	flw	f1, 16(s1)	! line 944
	fdiv	f0, f0, f1	! line 944
	fsw	f0, 40(s0)	! line 944
	jal	x0, beq_cont.9192	! line 940-945
beq_else.9191:
	li	tmp, l.6142
	flw	f0, 0(tmp)	! line 941
	lw	s0, 8(sp)	! line 941
	fsw	f0, 40(s0)	! line 941
beq_cont.9192:
	ret
setup_surface_table.2758:
	li	s2, 4	! line 951
	li	tmp, l.6142
	flw	f0, 0(tmp)	! line 951
	sw	s1, 0(sp)	! line 951
	sw	s0, 4(sp)	! line 951
	mv	tmp, ra	! line 951
	mv	s0, s2	! line 951
	sw	tmp, 12(sp)	! line 951
	addi	sp, sp, 16	! line 951
	jal	ra, min_caml_create_float_array	! line 951
	subi	sp, sp, 16	! line 951
	lw	tmp, 12(sp)	! line 951
	mv	ra, tmp	! line 951
	lw	s1, 4(sp)	! line 953
	flw	f0, 0(s1)	! line 953
	lw	s2, 0(sp)	! line 953
	sw	s0, 8(sp)	! line 953
	fsw	f0, 16(sp)	! line 953
	mv	tmp, ra	! line 953
	mv	s0, s2	! line 953
	sw	tmp, 28(sp)	! line 953
	addi	sp, sp, 32	! line 953
	jal	ra, o_param_a.2587	! line 953
	subi	sp, sp, 32	! line 953
	lw	tmp, 28(sp)	! line 953
	mv	ra, tmp	! line 953
	flw	f1, 16(sp)	! line 953
	fmul	f0, f1, f0	! line 953
	lw	s0, 4(sp)	! line 953
	flw	f1, 8(s0)	! line 953
	lw	s1, 0(sp)	! line 953
	fsw	f0, 24(sp)	! line 953
	fsw	f1, 32(sp)	! line 953
	mv	tmp, ra	! line 953
	mv	s0, s1	! line 953
	sw	tmp, 44(sp)	! line 953
	addi	sp, sp, 48	! line 953
	jal	ra, o_param_b.2589	! line 953
	subi	sp, sp, 48	! line 953
	lw	tmp, 44(sp)	! line 953
	mv	ra, tmp	! line 953
	flw	f1, 32(sp)	! line 953
	fmul	f0, f1, f0	! line 953
	flw	f1, 24(sp)	! line 953
	fadd	f0, f1, f0	! line 953
	lw	s0, 4(sp)	! line 953
	flw	f1, 16(s0)	! line 953
	lw	s0, 0(sp)	! line 953
	fsw	f0, 40(sp)	! line 953
	fsw	f1, 48(sp)	! line 953
	mv	tmp, ra	! line 953
	sw	tmp, 60(sp)	! line 953
	addi	sp, sp, 64	! line 953
	jal	ra, o_param_c.2591	! line 953
	subi	sp, sp, 64	! line 953
	lw	tmp, 60(sp)	! line 953
	mv	ra, tmp	! line 953
	flw	f1, 48(sp)	! line 953
	fmul	f0, f1, f0	! line 953
	flw	f1, 40(sp)	! line 953
	fadd	f0, f1, f0	! line 953
	fsw	f0, 56(sp)	! line 955
	mv	tmp, ra	! line 955
	sw	tmp, 68(sp)	! line 955
	addi	sp, sp, 72	! line 955
	jal	ra, min_caml_fispos	! line 955
	subi	sp, sp, 72	! line 955
	lw	tmp, 68(sp)	! line 955
	mv	ra, tmp	! line 955
	li	s1, 0	! line 955-963
	bne	s0, s1, beq_else.9194	! line 955-963
	li	tmp, l.6142
	flw	f0, 0(tmp)	! line 963
	lw	s0, 8(sp)	! line 963
	fsw	f0, 0(s0)	! line 963
	jal	x0, beq_cont.9195	! line 955-963
beq_else.9194:
	li	tmp, l.6160
	flw	f0, 0(tmp)	! line 957
	flw	f1, 56(sp)	! line 957
	fdiv	f0, f0, f1	! line 957
	lw	s0, 8(sp)	! line 957
	fsw	f0, 0(s0)	! line 957
	lw	s1, 0(sp)	! line 959
	mv	tmp, ra	! line 959
	mv	s0, s1	! line 959
	sw	tmp, 68(sp)	! line 959
	addi	sp, sp, 72	! line 959
	jal	ra, o_param_a.2587	! line 959
	subi	sp, sp, 72	! line 959
	lw	tmp, 68(sp)	! line 959
	mv	ra, tmp	! line 959
	flw	f1, 56(sp)	! line 959
	fdiv	f0, f0, f1	! line 959
	mv	tmp, ra	! line 959
	sw	tmp, 68(sp)	! line 959
	addi	sp, sp, 72	! line 959
	jal	ra, min_caml_fneg	! line 959
	subi	sp, sp, 72	! line 959
	lw	tmp, 68(sp)	! line 959
	mv	ra, tmp	! line 959
	lw	s0, 8(sp)	! line 959
	fsw	f0, 8(s0)	! line 959
	lw	s1, 0(sp)	! line 960
	mv	tmp, ra	! line 960
	mv	s0, s1	! line 960
	sw	tmp, 68(sp)	! line 960
	addi	sp, sp, 72	! line 960
	jal	ra, o_param_b.2589	! line 960
	subi	sp, sp, 72	! line 960
	lw	tmp, 68(sp)	! line 960
	mv	ra, tmp	! line 960
	flw	f1, 56(sp)	! line 960
	fdiv	f0, f0, f1	! line 960
	mv	tmp, ra	! line 960
	sw	tmp, 68(sp)	! line 960
	addi	sp, sp, 72	! line 960
	jal	ra, min_caml_fneg	! line 960
	subi	sp, sp, 72	! line 960
	lw	tmp, 68(sp)	! line 960
	mv	ra, tmp	! line 960
	lw	s0, 8(sp)	! line 960
	fsw	f0, 16(s0)	! line 960
	lw	s1, 0(sp)	! line 961
	mv	tmp, ra	! line 961
	mv	s0, s1	! line 961
	sw	tmp, 68(sp)	! line 961
	addi	sp, sp, 72	! line 961
	jal	ra, o_param_c.2591	! line 961
	subi	sp, sp, 72	! line 961
	lw	tmp, 68(sp)	! line 961
	mv	ra, tmp	! line 961
	flw	f1, 56(sp)	! line 961
	fdiv	f0, f0, f1	! line 961
	mv	tmp, ra	! line 961
	sw	tmp, 68(sp)	! line 961
	addi	sp, sp, 72	! line 961
	jal	ra, min_caml_fneg	! line 961
	subi	sp, sp, 72	! line 961
	lw	tmp, 68(sp)	! line 961
	mv	ra, tmp	! line 961
	lw	s0, 8(sp)	! line 961
	fsw	f0, 24(s0)	! line 961
beq_cont.9195:
	ret
setup_second_table.2761:
	li	s2, 5	! line 970
	li	tmp, l.6142
	flw	f0, 0(tmp)	! line 970
	sw	s1, 0(sp)	! line 970
	sw	s0, 4(sp)	! line 970
	mv	tmp, ra	! line 970
	mv	s0, s2	! line 970
	sw	tmp, 12(sp)	! line 970
	addi	sp, sp, 16	! line 970
	jal	ra, min_caml_create_float_array	! line 970
	subi	sp, sp, 16	! line 970
	lw	tmp, 12(sp)	! line 970
	mv	ra, tmp	! line 970
	lw	s1, 4(sp)	! line 972
	flw	f0, 0(s1)	! line 972
	flw	f1, 8(s1)	! line 972
	flw	f2, 16(s1)	! line 972
	lw	s2, 0(sp)	! line 972
	sw	s0, 8(sp)	! line 972
	mv	tmp, ra	! line 972
	mv	s0, s2	! line 972
	sw	tmp, 12(sp)	! line 972
	addi	sp, sp, 16	! line 972
	jal	ra, quadratic.2692	! line 972
	subi	sp, sp, 16	! line 972
	lw	tmp, 12(sp)	! line 972
	mv	ra, tmp	! line 972
	lw	s0, 4(sp)	! line 973
	flw	f1, 0(s0)	! line 973
	lw	s1, 0(sp)	! line 973
	fsw	f0, 16(sp)	! line 973
	fsw	f1, 24(sp)	! line 973
	mv	tmp, ra	! line 973
	mv	s0, s1	! line 973
	sw	tmp, 36(sp)	! line 973
	addi	sp, sp, 40	! line 973
	jal	ra, o_param_a.2587	! line 973
	subi	sp, sp, 40	! line 973
	lw	tmp, 36(sp)	! line 973
	mv	ra, tmp	! line 973
	flw	f1, 24(sp)	! line 973
	fmul	f0, f1, f0	! line 973
	mv	tmp, ra	! line 973
	sw	tmp, 36(sp)	! line 973
	addi	sp, sp, 40	! line 973
	jal	ra, min_caml_fneg	! line 973
	subi	sp, sp, 40	! line 973
	lw	tmp, 36(sp)	! line 973
	mv	ra, tmp	! line 973
	lw	s0, 4(sp)	! line 974
	flw	f1, 8(s0)	! line 974
	lw	s1, 0(sp)	! line 974
	fsw	f0, 32(sp)	! line 974
	fsw	f1, 40(sp)	! line 974
	mv	tmp, ra	! line 974
	mv	s0, s1	! line 974
	sw	tmp, 52(sp)	! line 974
	addi	sp, sp, 56	! line 974
	jal	ra, o_param_b.2589	! line 974
	subi	sp, sp, 56	! line 974
	lw	tmp, 52(sp)	! line 974
	mv	ra, tmp	! line 974
	flw	f1, 40(sp)	! line 974
	fmul	f0, f1, f0	! line 974
	mv	tmp, ra	! line 974
	sw	tmp, 52(sp)	! line 974
	addi	sp, sp, 56	! line 974
	jal	ra, min_caml_fneg	! line 974
	subi	sp, sp, 56	! line 974
	lw	tmp, 52(sp)	! line 974
	mv	ra, tmp	! line 974
	lw	s0, 4(sp)	! line 975
	flw	f1, 16(s0)	! line 975
	lw	s1, 0(sp)	! line 975
	fsw	f0, 48(sp)	! line 975
	fsw	f1, 56(sp)	! line 975
	mv	tmp, ra	! line 975
	mv	s0, s1	! line 975
	sw	tmp, 68(sp)	! line 975
	addi	sp, sp, 72	! line 975
	jal	ra, o_param_c.2591	! line 975
	subi	sp, sp, 72	! line 975
	lw	tmp, 68(sp)	! line 975
	mv	ra, tmp	! line 975
	flw	f1, 56(sp)	! line 975
	fmul	f0, f1, f0	! line 975
	mv	tmp, ra	! line 975
	sw	tmp, 68(sp)	! line 975
	addi	sp, sp, 72	! line 975
	jal	ra, min_caml_fneg	! line 975
	subi	sp, sp, 72	! line 975
	lw	tmp, 68(sp)	! line 975
	mv	ra, tmp	! line 975
	lw	s0, 8(sp)	! line 977
	flw	f1, 16(sp)	! line 977
	fsw	f1, 0(s0)	! line 977
	lw	s1, 0(sp)	! line 980
	fsw	f0, 64(sp)	! line 980
	mv	tmp, ra	! line 980
	mv	s0, s1	! line 980
	sw	tmp, 76(sp)	! line 980
	addi	sp, sp, 80	! line 980
	jal	ra, o_isrot.2585	! line 980
	subi	sp, sp, 80	! line 980
	lw	tmp, 76(sp)	! line 980
	mv	ra, tmp	! line 980
	li	s1, 0	! line 980
	bne	s0, s1, beq_else.9197	! line 980-988
	lw	s0, 8(sp)	! line 985
	flw	f0, 32(sp)	! line 985
	fsw	f0, 8(s0)	! line 985
	flw	f0, 48(sp)	! line 986
	fsw	f0, 16(s0)	! line 986
	flw	f0, 64(sp)	! line 987
	fsw	f0, 24(s0)	! line 987
	jal	x0, beq_cont.9198	! line 980-988
beq_else.9197:
	lw	s0, 4(sp)	! line 981
	flw	f0, 16(s0)	! line 981
	lw	s1, 0(sp)	! line 981
	fsw	f0, 72(sp)	! line 981
	mv	tmp, ra	! line 981
	mv	s0, s1	! line 981
	sw	tmp, 84(sp)	! line 981
	addi	sp, sp, 88	! line 981
	jal	ra, o_param_r2.2613	! line 981
	subi	sp, sp, 88	! line 981
	lw	tmp, 84(sp)	! line 981
	mv	ra, tmp	! line 981
	flw	f1, 72(sp)	! line 981
	fmul	f0, f1, f0	! line 981
	lw	s0, 4(sp)	! line 981
	flw	f1, 8(s0)	! line 981
	lw	s1, 0(sp)	! line 981
	fsw	f0, 80(sp)	! line 981
	fsw	f1, 88(sp)	! line 981
	mv	tmp, ra	! line 981
	mv	s0, s1	! line 981
	sw	tmp, 100(sp)	! line 981
	addi	sp, sp, 104	! line 981
	jal	ra, o_param_r3.2615	! line 981
	subi	sp, sp, 104	! line 981
	lw	tmp, 100(sp)	! line 981
	mv	ra, tmp	! line 981
	flw	f1, 88(sp)	! line 981
	fmul	f0, f1, f0	! line 981
	flw	f1, 80(sp)	! line 981
	fadd	f0, f1, f0	! line 981
	mv	tmp, ra	! line 981
	sw	tmp, 100(sp)	! line 981
	addi	sp, sp, 104	! line 981
	jal	ra, min_caml_fhalf	! line 981
	subi	sp, sp, 104	! line 981
	lw	tmp, 100(sp)	! line 981
	mv	ra, tmp	! line 981
	flw	f1, 32(sp)	! line 981
	fsub	f0, f1, f0	! line 981
	lw	s0, 8(sp)	! line 981
	fsw	f0, 8(s0)	! line 981
	lw	s1, 4(sp)	! line 982
	flw	f0, 16(s1)	! line 982
	lw	s2, 0(sp)	! line 982
	fsw	f0, 96(sp)	! line 982
	mv	tmp, ra	! line 982
	mv	s0, s2	! line 982
	sw	tmp, 108(sp)	! line 982
	addi	sp, sp, 112	! line 982
	jal	ra, o_param_r1.2611	! line 982
	subi	sp, sp, 112	! line 982
	lw	tmp, 108(sp)	! line 982
	mv	ra, tmp	! line 982
	flw	f1, 96(sp)	! line 982
	fmul	f0, f1, f0	! line 982
	lw	s0, 4(sp)	! line 982
	flw	f1, 0(s0)	! line 982
	lw	s1, 0(sp)	! line 982
	fsw	f0, 104(sp)	! line 982
	fsw	f1, 112(sp)	! line 982
	mv	tmp, ra	! line 982
	mv	s0, s1	! line 982
	sw	tmp, 124(sp)	! line 982
	addi	sp, sp, 128	! line 982
	jal	ra, o_param_r3.2615	! line 982
	subi	sp, sp, 128	! line 982
	lw	tmp, 124(sp)	! line 982
	mv	ra, tmp	! line 982
	flw	f1, 112(sp)	! line 982
	fmul	f0, f1, f0	! line 982
	flw	f1, 104(sp)	! line 982
	fadd	f0, f1, f0	! line 982
	mv	tmp, ra	! line 982
	sw	tmp, 124(sp)	! line 982
	addi	sp, sp, 128	! line 982
	jal	ra, min_caml_fhalf	! line 982
	subi	sp, sp, 128	! line 982
	lw	tmp, 124(sp)	! line 982
	mv	ra, tmp	! line 982
	flw	f1, 48(sp)	! line 982
	fsub	f0, f1, f0	! line 982
	lw	s0, 8(sp)	! line 982
	fsw	f0, 16(s0)	! line 982
	lw	s1, 4(sp)	! line 983
	flw	f0, 8(s1)	! line 983
	lw	s2, 0(sp)	! line 983
	fsw	f0, 120(sp)	! line 983
	mv	tmp, ra	! line 983
	mv	s0, s2	! line 983
	sw	tmp, 132(sp)	! line 983
	addi	sp, sp, 136	! line 983
	jal	ra, o_param_r1.2611	! line 983
	subi	sp, sp, 136	! line 983
	lw	tmp, 132(sp)	! line 983
	mv	ra, tmp	! line 983
	flw	f1, 120(sp)	! line 983
	fmul	f0, f1, f0	! line 983
	lw	s0, 4(sp)	! line 983
	flw	f1, 0(s0)	! line 983
	lw	s0, 0(sp)	! line 983
	fsw	f0, 128(sp)	! line 983
	fsw	f1, 136(sp)	! line 983
	mv	tmp, ra	! line 983
	sw	tmp, 148(sp)	! line 983
	addi	sp, sp, 152	! line 983
	jal	ra, o_param_r2.2613	! line 983
	subi	sp, sp, 152	! line 983
	lw	tmp, 148(sp)	! line 983
	mv	ra, tmp	! line 983
	flw	f1, 136(sp)	! line 983
	fmul	f0, f1, f0	! line 983
	flw	f1, 128(sp)	! line 983
	fadd	f0, f1, f0	! line 983
	mv	tmp, ra	! line 983
	sw	tmp, 148(sp)	! line 983
	addi	sp, sp, 152	! line 983
	jal	ra, min_caml_fhalf	! line 983
	subi	sp, sp, 152	! line 983
	lw	tmp, 148(sp)	! line 983
	mv	ra, tmp	! line 983
	flw	f1, 64(sp)	! line 983
	fsub	f0, f1, f0	! line 983
	lw	s0, 8(sp)	! line 983
	fsw	f0, 24(s0)	! line 983
beq_cont.9198:
	flw	f0, 16(sp)	! line 989
	mv	tmp, ra	! line 989
	sw	tmp, 148(sp)	! line 989
	addi	sp, sp, 152	! line 989
	jal	ra, min_caml_fiszero	! line 989
	subi	sp, sp, 152	! line 989
	lw	tmp, 148(sp)	! line 989
	mv	ra, tmp	! line 989
	li	s1, 0	! line 989-991
	bne	s0, s1, beq_else.9199	! line 989-991
	li	tmp, l.6138
	flw	f0, 0(tmp)	! line 990
	flw	f1, 16(sp)	! line 990
	fdiv	f0, f0, f1	! line 990
	lw	s0, 8(sp)	! line 990
	fsw	f0, 32(s0)	! line 990
	jal	x0, beq_cont.9200	! line 989-991
beq_else.9199:
beq_cont.9200:
	lw	s0, 8(sp)	! line 992
	ret
iter_setup_dirvec_constants.2764:
	lw	s2, 4(t7)	! line 0
	li	t0, 0	! line 998
	blt	s1, t0, bge_else.9201	! line 998-1011
	slli	t0, s1, 2	! line 999
	add	t1, s2, t0	! line 999
	add	s2, s2, t0	! line 999
	sw	t7, 0(sp)	! line 1000
	sw	s1, 4(sp)	! line 1000
	sw	t1, 8(sp)	! line 1000
	sw	s0, 12(sp)	! line 1000
	mv	tmp, ra	! line 1000
	sw	tmp, 20(sp)	! line 1000
	addi	sp, sp, 24	! line 1000
	jal	ra, d_const.2640	! line 1000
	subi	sp, sp, 24	! line 1000
	lw	tmp, 20(sp)	! line 1000
	mv	ra, tmp	! line 1000
	lw	s1, 12(sp)	! line 1001
	sw	s0, 16(sp)	! line 1001
	mv	tmp, ra	! line 1001
	mv	s0, s1	! line 1001
	sw	tmp, 20(sp)	! line 1001
	addi	sp, sp, 24	! line 1001
	jal	ra, d_vec.2638	! line 1001
	subi	sp, sp, 24	! line 1001
	lw	tmp, 20(sp)	! line 1001
	mv	ra, tmp	! line 1001
	lw	s1, 8(sp)	! line 1002
	sw	s0, 20(sp)	! line 1002
	mv	tmp, ra	! line 1002
	mv	s0, s1	! line 1002
	sw	tmp, 28(sp)	! line 1002
	addi	sp, sp, 32	! line 1002
	jal	ra, o_form.2579	! line 1002
	subi	sp, sp, 32	! line 1002
	lw	tmp, 28(sp)	! line 1002
	mv	ra, tmp	! line 1002
	li	s1, 1	! line 1003
	bne	s0, s1, beq_else.9202	! line 1003-1008
	lw	s0, 20(sp)	! line 1004
	lw	s1, 8(sp)	! line 1004
	mv	tmp, ra	! line 1004
	sw	tmp, 28(sp)	! line 1004
	addi	sp, sp, 32	! line 1004
	jal	ra, setup_rect_table.2755	! line 1004
	subi	sp, sp, 32	! line 1004
	lw	tmp, 28(sp)	! line 1004
	mv	ra, tmp	! line 1004
	lw	s1, 4(sp)	! line 1004
	slli	s2, s1, 2	! line 1004
	lw	t0, 16(sp)	! line 1004
	add	s2, t0, s2	! line 1004
	sw	s0, 0(s2)	! line 1004
	jal	x0, beq_cont.9203	! line 1003-1008
beq_else.9202:
	li	s1, 2	! line 1005
	bne	s0, s1, beq_else.9204	! line 1005-1008
	lw	s0, 20(sp)	! line 1006
	lw	s1, 8(sp)	! line 1006
	mv	tmp, ra	! line 1006
	sw	tmp, 28(sp)	! line 1006
	addi	sp, sp, 32	! line 1006
	jal	ra, setup_surface_table.2758	! line 1006
	subi	sp, sp, 32	! line 1006
	lw	tmp, 28(sp)	! line 1006
	mv	ra, tmp	! line 1006
	lw	s1, 4(sp)	! line 1006
	slli	s2, s1, 2	! line 1006
	lw	t0, 16(sp)	! line 1006
	add	s2, t0, s2	! line 1006
	sw	s0, 0(s2)	! line 1006
	jal	x0, beq_cont.9205	! line 1005-1008
beq_else.9204:
	lw	s0, 20(sp)	! line 1008
	lw	s1, 8(sp)	! line 1008
	mv	tmp, ra	! line 1008
	sw	tmp, 28(sp)	! line 1008
	addi	sp, sp, 32	! line 1008
	jal	ra, setup_second_table.2761	! line 1008
	subi	sp, sp, 32	! line 1008
	lw	tmp, 28(sp)	! line 1008
	mv	ra, tmp	! line 1008
	lw	s1, 4(sp)	! line 1008
	slli	s2, s1, 2	! line 1008
	lw	t0, 16(sp)	! line 1008
	add	s2, t0, s2	! line 1008
	sw	s0, 0(s2)	! line 1008
beq_cont.9205:
beq_cont.9203:
	subi	s1, s1, 1	! line 1010
	lw	s0, 12(sp)	! line 1010
	lw	t7, 0(sp)	! line 1010
	lw	t6, 0(t7)	! line 1010
	jalr	x0, 0(t6)	! line 1010
bge_else.9201:
	ret
setup_dirvec_constants.2767:
	lw	s1, 8(t7)	! line 0
	lw	t7, 4(t7)	! line 0
	lw	s1, 0(s1)	! line 1015
	subi	s1, s1, 1	! line 1015
	lw	t6, 0(t7)	! line 1015
	jalr	x0, 0(t6)	! line 1015
setup_startp_constants.2769:
	lw	s2, 4(t7)	! line 0
	li	t0, 0	! line 1021
	blt	s1, t0, bge_else.9207	! line 1021-1036
	slli	t0, s1, 2	! line 1022
	add	t1, s2, t0	! line 1022
	add	s2, s2, t0	! line 1022
	sw	t7, 0(sp)	! line 1023
	sw	s1, 4(sp)	! line 1023
	sw	s0, 8(sp)	! line 1023
	sw	t1, 12(sp)	! line 1023
	mv	tmp, ra	! line 1023
	mv	s0, t1	! line 1023
	sw	tmp, 20(sp)	! line 1023
	addi	sp, sp, 24	! line 1023
	jal	ra, o_param_ctbl.2617	! line 1023
	subi	sp, sp, 24	! line 1023
	lw	tmp, 20(sp)	! line 1023
	mv	ra, tmp	! line 1023
	lw	s1, 12(sp)	! line 1024
	sw	s0, 16(sp)	! line 1024
	mv	tmp, ra	! line 1024
	mv	s0, s1	! line 1024
	sw	tmp, 20(sp)	! line 1024
	addi	sp, sp, 24	! line 1024
	jal	ra, o_form.2579	! line 1024
	subi	sp, sp, 24	! line 1024
	lw	tmp, 20(sp)	! line 1024
	mv	ra, tmp	! line 1024
	lw	s1, 8(sp)	! line 1025
	flw	f0, 0(s1)	! line 1025
	lw	s2, 12(sp)	! line 1025
	sw	s0, 20(sp)	! line 1025
	fsw	f0, 24(sp)	! line 1025
	mv	tmp, ra	! line 1025
	mv	s0, s2	! line 1025
	sw	tmp, 36(sp)	! line 1025
	addi	sp, sp, 40	! line 1025
	jal	ra, o_param_x.2595	! line 1025
	subi	sp, sp, 40	! line 1025
	lw	tmp, 36(sp)	! line 1025
	mv	ra, tmp	! line 1025
	flw	f1, 24(sp)	! line 1025
	fsub	f0, f1, f0	! line 1025
	lw	s0, 16(sp)	! line 1025
	fsw	f0, 0(s0)	! line 1025
	lw	s1, 8(sp)	! line 1026
	flw	f0, 8(s1)	! line 1026
	lw	s2, 12(sp)	! line 1026
	fsw	f0, 32(sp)	! line 1026
	mv	tmp, ra	! line 1026
	mv	s0, s2	! line 1026
	sw	tmp, 44(sp)	! line 1026
	addi	sp, sp, 48	! line 1026
	jal	ra, o_param_y.2597	! line 1026
	subi	sp, sp, 48	! line 1026
	lw	tmp, 44(sp)	! line 1026
	mv	ra, tmp	! line 1026
	flw	f1, 32(sp)	! line 1026
	fsub	f0, f1, f0	! line 1026
	lw	s0, 16(sp)	! line 1026
	fsw	f0, 8(s0)	! line 1026
	lw	s1, 8(sp)	! line 1027
	flw	f0, 16(s1)	! line 1027
	lw	s2, 12(sp)	! line 1027
	fsw	f0, 40(sp)	! line 1027
	mv	tmp, ra	! line 1027
	mv	s0, s2	! line 1027
	sw	tmp, 52(sp)	! line 1027
	addi	sp, sp, 56	! line 1027
	jal	ra, o_param_z.2599	! line 1027
	subi	sp, sp, 56	! line 1027
	lw	tmp, 52(sp)	! line 1027
	mv	ra, tmp	! line 1027
	flw	f1, 40(sp)	! line 1027
	fsub	f0, f1, f0	! line 1027
	lw	s0, 16(sp)	! line 1027
	fsw	f0, 16(s0)	! line 1027
	li	s1, 2	! line 1028
	lw	s2, 20(sp)	! line 1028-1034
	bne	s2, s1, beq_else.9208	! line 1028-1034
	lw	s1, 12(sp)	! line 1030
	mv	tmp, ra	! line 1030
	mv	s0, s1	! line 1030
	sw	tmp, 52(sp)	! line 1030
	addi	sp, sp, 56	! line 1030
	jal	ra, o_param_abc.2593	! line 1030
	subi	sp, sp, 56	! line 1030
	lw	tmp, 52(sp)	! line 1030
	mv	ra, tmp	! line 1030
	lw	s1, 16(sp)	! line 1030
	flw	f0, 0(s1)	! line 1030
	flw	f1, 8(s1)	! line 1030
	flw	f2, 16(s1)	! line 1030
	mv	tmp, ra	! line 1030
	sw	tmp, 52(sp)	! line 1030
	addi	sp, sp, 56	! line 1030
	jal	ra, veciprod2.2558	! line 1030
	subi	sp, sp, 56	! line 1030
	lw	tmp, 52(sp)	! line 1030
	mv	ra, tmp	! line 1030
	lw	s0, 16(sp)	! line 1029-1030
	fsw	f0, 24(s0)	! line 1029-1030
	jal	x0, beq_cont.9209	! line 1028-1034
beq_else.9208:
	blt	s1, s2, bge_else.9210	! line 1031-1034
	jal	x0, bge_cont.9211	! line 1031-1034
bge_else.9210:
	flw	f0, 0(s0)	! line 1032
	flw	f1, 8(s0)	! line 1032
	flw	f2, 16(s0)	! line 1032
	lw	s1, 12(sp)	! line 1032
	mv	tmp, ra	! line 1032
	mv	s0, s1	! line 1032
	sw	tmp, 52(sp)	! line 1032
	addi	sp, sp, 56	! line 1032
	jal	ra, quadratic.2692	! line 1032
	subi	sp, sp, 56	! line 1032
	lw	tmp, 52(sp)	! line 1032
	mv	ra, tmp	! line 1032
	li	s0, 3	! line 1033
	lw	s1, 20(sp)	! line 1033
	bne	s1, s0, beq_else.9212	! line 1033
	li	tmp, l.6138
	flw	f1, 0(tmp)	! line 1033
	fsub	f0, f0, f1	! line 1033
	jal	x0, beq_cont.9213	! line 1033
beq_else.9212:
beq_cont.9213:
	lw	s0, 16(sp)	! line 1033
	fsw	f0, 24(s0)	! line 1033
bge_cont.9211:
beq_cont.9209:
	lw	s0, 4(sp)	! line 1035
	subi	s1, s0, 1	! line 1035
	lw	s0, 8(sp)	! line 1035
	lw	t7, 0(sp)	! line 1035
	lw	t6, 0(t7)	! line 1035
	jalr	x0, 0(t6)	! line 1035
bge_else.9207:
	ret
setup_startp.2772:
	lw	s1, 12(t7)	! line 0
	lw	s2, 8(t7)	! line 0
	lw	t0, 4(t7)	! line 0
	sw	s0, 0(sp)	! line 1040
	sw	s2, 4(sp)	! line 1040
	sw	t0, 8(sp)	! line 1040
	mv	tmp, ra	! line 1040
	mv	t6, s1	! line 1040
	mv	s1, s0	! line 1040
	mv	s0, t6	! line 1040
	sw	tmp, 12(sp)	! line 1040
	addi	sp, sp, 16	! line 1040
	jal	ra, veccpy.2549	! line 1040
	subi	sp, sp, 16	! line 1040
	lw	tmp, 12(sp)	! line 1040
	mv	ra, tmp	! line 1040
	lw	s0, 8(sp)	! line 1041
	lw	s0, 0(s0)	! line 1041
	subi	s1, s0, 1	! line 1041
	lw	s0, 0(sp)	! line 1041
	lw	t7, 4(sp)	! line 1041
	lw	t6, 0(t7)	! line 1041
	jalr	x0, 0(t6)	! line 1041
is_rect_outside.2774:
	fsw	f2, 0(sp)	! line 1051
	fsw	f1, 8(sp)	! line 1051
	sw	s0, 16(sp)	! line 1051
	mv	tmp, ra	! line 1051
	sw	tmp, 20(sp)	! line 1051
	addi	sp, sp, 24	! line 1051
	jal	ra, min_caml_fabs	! line 1051
	subi	sp, sp, 24	! line 1051
	lw	tmp, 20(sp)	! line 1051
	mv	ra, tmp	! line 1051
	lw	s0, 16(sp)	! line 1051
	fsw	f0, 24(sp)	! line 1051
	mv	tmp, ra	! line 1051
	sw	tmp, 36(sp)	! line 1051
	addi	sp, sp, 40	! line 1051
	jal	ra, o_param_a.2587	! line 1051
	subi	sp, sp, 40	! line 1051
	lw	tmp, 36(sp)	! line 1051
	fmv	f1, f0	! line 1051
	mv	ra, tmp	! line 1051
	flw	f0, 24(sp)	! line 1051
	mv	tmp, ra	! line 1051
	sw	tmp, 36(sp)	! line 1051
	addi	sp, sp, 40	! line 1051
	jal	ra, min_caml_fless	! line 1051
	subi	sp, sp, 40	! line 1051
	lw	tmp, 36(sp)	! line 1051
	mv	ra, tmp	! line 1051
	li	s1, 0	! line 1051-1055
	bne	s0, s1, beq_else.9216	! line 1051-1055
	li	s0, 0	! line 1055
	jal	x0, beq_cont.9217	! line 1051-1055
beq_else.9216:
	flw	f0, 8(sp)	! line 1052
	mv	tmp, ra	! line 1052
	sw	tmp, 36(sp)	! line 1052
	addi	sp, sp, 40	! line 1052
	jal	ra, min_caml_fabs	! line 1052
	subi	sp, sp, 40	! line 1052
	lw	tmp, 36(sp)	! line 1052
	mv	ra, tmp	! line 1052
	lw	s0, 16(sp)	! line 1052
	fsw	f0, 32(sp)	! line 1052
	mv	tmp, ra	! line 1052
	sw	tmp, 44(sp)	! line 1052
	addi	sp, sp, 48	! line 1052
	jal	ra, o_param_b.2589	! line 1052
	subi	sp, sp, 48	! line 1052
	lw	tmp, 44(sp)	! line 1052
	fmv	f1, f0	! line 1052
	mv	ra, tmp	! line 1052
	flw	f0, 32(sp)	! line 1052
	mv	tmp, ra	! line 1052
	sw	tmp, 44(sp)	! line 1052
	addi	sp, sp, 48	! line 1052
	jal	ra, min_caml_fless	! line 1052
	subi	sp, sp, 48	! line 1052
	lw	tmp, 44(sp)	! line 1052
	mv	ra, tmp	! line 1052
	li	s1, 0	! line 1052-1054
	bne	s0, s1, beq_else.9218	! line 1052-1054
	li	s0, 0	! line 1054
	jal	x0, beq_cont.9219	! line 1052-1054
beq_else.9218:
	flw	f0, 0(sp)	! line 1053
	mv	tmp, ra	! line 1053
	sw	tmp, 44(sp)	! line 1053
	addi	sp, sp, 48	! line 1053
	jal	ra, min_caml_fabs	! line 1053
	subi	sp, sp, 48	! line 1053
	lw	tmp, 44(sp)	! line 1053
	mv	ra, tmp	! line 1053
	lw	s0, 16(sp)	! line 1053
	fsw	f0, 40(sp)	! line 1053
	mv	tmp, ra	! line 1053
	sw	tmp, 52(sp)	! line 1053
	addi	sp, sp, 56	! line 1053
	jal	ra, o_param_c.2591	! line 1053
	subi	sp, sp, 56	! line 1053
	lw	tmp, 52(sp)	! line 1053
	fmv	f1, f0	! line 1053
	mv	ra, tmp	! line 1053
	flw	f0, 40(sp)	! line 1053
	mv	tmp, ra	! line 1053
	sw	tmp, 52(sp)	! line 1053
	addi	sp, sp, 56	! line 1053
	jal	ra, min_caml_fless	! line 1053
	subi	sp, sp, 56	! line 1053
	lw	tmp, 52(sp)	! line 1053
	mv	ra, tmp	! line 1053
beq_cont.9219:
beq_cont.9217:
	li	s1, 0	! line 1050-1056
	bne	s0, s1, beq_else.9220	! line 1050-1056
	lw	s0, 16(sp)	! line 1056
	mv	tmp, ra	! line 1056
	sw	tmp, 52(sp)	! line 1056
	addi	sp, sp, 56	! line 1056
	jal	ra, o_isinvert.2583	! line 1056
	subi	sp, sp, 56	! line 1056
	lw	tmp, 52(sp)	! line 1056
	mv	ra, tmp	! line 1056
	xori	s0, s0, 1	! line 1056
	ret
beq_else.9220:
	lw	s0, 16(sp)	! line 1056
	jal	x0, 	o_isinvert.2583	! line 1056
is_plane_outside.2779:
	sw	s0, 0(sp)	! line 1061
	fsw	f2, 8(sp)	! line 1061
	fsw	f1, 16(sp)	! line 1061
	fsw	f0, 24(sp)	! line 1061
	mv	tmp, ra	! line 1061
	sw	tmp, 36(sp)	! line 1061
	addi	sp, sp, 40	! line 1061
	jal	ra, o_param_abc.2593	! line 1061
	subi	sp, sp, 40	! line 1061
	lw	tmp, 36(sp)	! line 1061
	mv	ra, tmp	! line 1061
	flw	f0, 24(sp)	! line 1061
	flw	f1, 16(sp)	! line 1061
	flw	f2, 8(sp)	! line 1061
	mv	tmp, ra	! line 1061
	sw	tmp, 36(sp)	! line 1061
	addi	sp, sp, 40	! line 1061
	jal	ra, veciprod2.2558	! line 1061
	subi	sp, sp, 40	! line 1061
	lw	tmp, 36(sp)	! line 1061
	mv	ra, tmp	! line 1061
	lw	s0, 0(sp)	! line 1062
	fsw	f0, 32(sp)	! line 1062
	mv	tmp, ra	! line 1062
	sw	tmp, 44(sp)	! line 1062
	addi	sp, sp, 48	! line 1062
	jal	ra, o_isinvert.2583	! line 1062
	subi	sp, sp, 48	! line 1062
	lw	tmp, 44(sp)	! line 1062
	mv	ra, tmp	! line 1062
	flw	f0, 32(sp)	! line 1062
	sw	s0, 40(sp)	! line 1062
	mv	tmp, ra	! line 1062
	sw	tmp, 44(sp)	! line 1062
	addi	sp, sp, 48	! line 1062
	jal	ra, min_caml_fisneg	! line 1062
	subi	sp, sp, 48	! line 1062
	lw	tmp, 44(sp)	! line 1062
	mv	ra, tmp	! line 1062
	lw	s1, 40(sp)	! line 1062
	xor	s0, s1, s0	! line 1062
	xori	s0, s0, 1	! line 1062
	ret
is_second_outside.2784:
	sw	s0, 0(sp)	! line 1067
	mv	tmp, ra	! line 1067
	sw	tmp, 4(sp)	! line 1067
	addi	sp, sp, 8	! line 1067
	jal	ra, quadratic.2692	! line 1067
	subi	sp, sp, 8	! line 1067
	lw	tmp, 4(sp)	! line 1067
	mv	ra, tmp	! line 1067
	lw	s0, 0(sp)	! line 1068
	fsw	f0, 8(sp)	! line 1068
	mv	tmp, ra	! line 1068
	sw	tmp, 20(sp)	! line 1068
	addi	sp, sp, 24	! line 1068
	jal	ra, o_form.2579	! line 1068
	subi	sp, sp, 24	! line 1068
	lw	tmp, 20(sp)	! line 1068
	mv	ra, tmp	! line 1068
	li	s1, 3	! line 1068
	bne	s0, s1, beq_else.9223	! line 1068
	li	tmp, l.6138
	flw	f0, 0(tmp)	! line 1068
	flw	f1, 8(sp)	! line 1068
	fsub	f0, f1, f0	! line 1068
	jal	x0, beq_cont.9224	! line 1068
beq_else.9223:
	flw	f0, 8(sp)	! line 1068
beq_cont.9224:
	lw	s0, 0(sp)	! line 1069
	fsw	f0, 16(sp)	! line 1069
	mv	tmp, ra	! line 1069
	sw	tmp, 28(sp)	! line 1069
	addi	sp, sp, 32	! line 1069
	jal	ra, o_isinvert.2583	! line 1069
	subi	sp, sp, 32	! line 1069
	lw	tmp, 28(sp)	! line 1069
	mv	ra, tmp	! line 1069
	flw	f0, 16(sp)	! line 1069
	sw	s0, 24(sp)	! line 1069
	mv	tmp, ra	! line 1069
	sw	tmp, 28(sp)	! line 1069
	addi	sp, sp, 32	! line 1069
	jal	ra, min_caml_fisneg	! line 1069
	subi	sp, sp, 32	! line 1069
	lw	tmp, 28(sp)	! line 1069
	mv	ra, tmp	! line 1069
	lw	s1, 24(sp)	! line 1069
	xor	s0, s1, s0	! line 1069
	xori	s0, s0, 1	! line 1069
	ret
is_outside.2789:
	fsw	f2, 0(sp)	! line 1074
	fsw	f1, 8(sp)	! line 1074
	sw	s0, 16(sp)	! line 1074
	fsw	f0, 24(sp)	! line 1074
	mv	tmp, ra	! line 1074
	sw	tmp, 36(sp)	! line 1074
	addi	sp, sp, 40	! line 1074
	jal	ra, o_param_x.2595	! line 1074
	subi	sp, sp, 40	! line 1074
	lw	tmp, 36(sp)	! line 1074
	mv	ra, tmp	! line 1074
	flw	f1, 24(sp)	! line 1074
	fsub	f0, f1, f0	! line 1074
	lw	s0, 16(sp)	! line 1075
	fsw	f0, 32(sp)	! line 1075
	mv	tmp, ra	! line 1075
	sw	tmp, 44(sp)	! line 1075
	addi	sp, sp, 48	! line 1075
	jal	ra, o_param_y.2597	! line 1075
	subi	sp, sp, 48	! line 1075
	lw	tmp, 44(sp)	! line 1075
	mv	ra, tmp	! line 1075
	flw	f1, 8(sp)	! line 1075
	fsub	f0, f1, f0	! line 1075
	lw	s0, 16(sp)	! line 1076
	fsw	f0, 40(sp)	! line 1076
	mv	tmp, ra	! line 1076
	sw	tmp, 52(sp)	! line 1076
	addi	sp, sp, 56	! line 1076
	jal	ra, o_param_z.2599	! line 1076
	subi	sp, sp, 56	! line 1076
	lw	tmp, 52(sp)	! line 1076
	mv	ra, tmp	! line 1076
	flw	f1, 0(sp)	! line 1076
	fsub	f0, f1, f0	! line 1076
	lw	s0, 16(sp)	! line 1077
	fsw	f0, 48(sp)	! line 1077
	mv	tmp, ra	! line 1077
	sw	tmp, 60(sp)	! line 1077
	addi	sp, sp, 64	! line 1077
	jal	ra, o_form.2579	! line 1077
	subi	sp, sp, 64	! line 1077
	lw	tmp, 60(sp)	! line 1077
	mv	ra, tmp	! line 1077
	li	s1, 1	! line 1078
	bne	s0, s1, beq_else.9226	! line 1078-1083
	flw	f0, 32(sp)	! line 1079
	flw	f1, 40(sp)	! line 1079
	flw	f2, 48(sp)	! line 1079
	lw	s0, 16(sp)	! line 1079
	jal	x0, 	is_rect_outside.2774	! line 1079
beq_else.9226:
	li	s1, 2	! line 1080
	bne	s0, s1, beq_else.9227	! line 1080-1083
	flw	f0, 32(sp)	! line 1081
	flw	f1, 40(sp)	! line 1081
	flw	f2, 48(sp)	! line 1081
	lw	s0, 16(sp)	! line 1081
	jal	x0, 	is_plane_outside.2779	! line 1081
beq_else.9227:
	flw	f0, 32(sp)	! line 1083
	flw	f1, 40(sp)	! line 1083
	flw	f2, 48(sp)	! line 1083
	lw	s0, 16(sp)	! line 1083
	jal	x0, 	is_second_outside.2784	! line 1083
check_all_inside.2794:
	lw	s2, 4(t7)	! line 0
	slli	t0, s0, 2	! line 1088
	add	t1, s1, t0	! line 1088
	add	t0, s1, t0	! line 1088
	li	t0, -1	! line 1089
	bne	t1, t0, beq_else.9228	! line 1089-1096
	li	s0, 1	! line 1090
	ret
beq_else.9228:
	slli	t0, t1, 2	! line 1092
	add	t1, s2, t0	! line 1092
	add	s2, s2, t0	! line 1092
	fsw	f2, 0(sp)	! line 1092
	fsw	f1, 8(sp)	! line 1092
	fsw	f0, 16(sp)	! line 1092
	sw	s1, 24(sp)	! line 1092
	sw	t7, 28(sp)	! line 1092
	sw	s0, 32(sp)	! line 1092
	mv	tmp, ra	! line 1092
	mv	s0, t1	! line 1092
	sw	tmp, 36(sp)	! line 1092
	addi	sp, sp, 40	! line 1092
	jal	ra, is_outside.2789	! line 1092
	subi	sp, sp, 40	! line 1092
	lw	tmp, 36(sp)	! line 1092
	mv	ra, tmp	! line 1092
	li	s1, 0	! line 1092-1095
	bne	s0, s1, beq_else.9229	! line 1092-1095
	lw	s0, 32(sp)	! line 1095
	addi	s0, s0, 1	! line 1095
	flw	f0, 16(sp)	! line 1095
	flw	f1, 8(sp)	! line 1095
	flw	f2, 0(sp)	! line 1095
	lw	s1, 24(sp)	! line 1095
	lw	t7, 28(sp)	! line 1095
	lw	t6, 0(t7)	! line 1095
	jalr	x0, 0(t6)	! line 1095
beq_else.9229:
	li	s0, 0	! line 1093
	ret
shadow_check_and_group.2800:
	lw	s2, 28(t7)	! line 0
	lw	t0, 24(t7)	! line 0
	lw	t1, 20(t7)	! line 0
	lw	t2, 16(t7)	! line 0
	lw	t3, 12(t7)	! line 0
	lw	t4, 8(t7)	! line 0
	lw	t5, 4(t7)	! line 0
	slli	t6, s0, 2	! line 1106
	sw	t5, 0(sp)	! line 1106
	add	t5, s1, t6	! line 1106
	add	t6, s1, t6	! line 1106
	li	t6, -1	! line 1106
	bne	t5, t6, beq_else.9230	! line 1106-1131
	li	s0, 0	! line 1107
	ret
beq_else.9230:
	sw	t4, 4(sp)	! line 1110
	sw	t3, 8(sp)	! line 1110
	sw	s1, 12(sp)	! line 1110
	sw	t7, 16(sp)	! line 1110
	sw	s0, 20(sp)	! line 1110
	sw	t1, 24(sp)	! line 1110
	sw	t5, 28(sp)	! line 1110
	sw	t0, 32(sp)	! line 1110
	mv	tmp, ra	! line 1110
	mv	s1, t2	! line 1110
	mv	s0, t5	! line 1110
	mv	t7, s2	! line 1110
	mv	s2, t4	! line 1110
	sw	tmp, 36(sp)	! line 1110
	addi	sp, sp, 40	! line 1110
	lw	tmp, 0(t7)	! line 1110
	jalr	ra, 0(tmp)	! line 1110
	subi	sp, sp, 40	! line 1110
	lw	tmp, 36(sp)	! line 1110
	mv	ra, tmp	! line 1110
	li	s1, 0	! line 1111
	lw	s2, 32(sp)	! line 1111
	flw	f0, 0(s2)	! line 1111
	fsw	f0, 40(sp)	! line 1112
	bne	s0, s1, beq_else.9232	! line 1112
	li	s0, 0	! line 1112
	jal	x0, beq_cont.9233	! line 1112
beq_else.9232:
	li	tmp, l.6472
	flw	f1, 0(tmp)	! line 1112
	mv	tmp, ra	! line 1112
	sw	tmp, 52(sp)	! line 1112
	addi	sp, sp, 56	! line 1112
	jal	ra, min_caml_fless	! line 1112
	subi	sp, sp, 56	! line 1112
	lw	tmp, 52(sp)	! line 1112
	mv	ra, tmp	! line 1112
beq_cont.9233:
	li	s1, 0	! line 1112-1131
	bne	s0, s1, beq_else.9234	! line 1112-1131
	lw	s0, 28(sp)	! line 1128
	slli	s0, s0, 2	! line 1128
	lw	s1, 24(sp)	! line 1128
	add	s2, s1, s0	! line 1128
	add	s0, s1, s0	! line 1128
	mv	tmp, ra	! line 1128
	mv	s0, s2	! line 1128
	sw	tmp, 52(sp)	! line 1128
	addi	sp, sp, 56	! line 1128
	jal	ra, o_isinvert.2583	! line 1128
	subi	sp, sp, 56	! line 1128
	lw	tmp, 52(sp)	! line 1128
	mv	ra, tmp	! line 1128
	li	s1, 0	! line 1128-1131
	bne	s0, s1, beq_else.9235	! line 1128-1131
	li	s0, 0	! line 1131
	ret
beq_else.9235:
	lw	s0, 20(sp)	! line 1129
	addi	s0, s0, 1	! line 1129
	lw	s1, 12(sp)	! line 1129
	lw	t7, 16(sp)	! line 1129
	lw	t6, 0(t7)	! line 1129
	jalr	x0, 0(t6)	! line 1129
beq_else.9234:
	li	tmp, l.6473
	flw	f0, 0(tmp)	! line 1115
	flw	f1, 40(sp)	! line 1115
	fadd	f0, f0, f1	! line 1115
	lw	s0, 8(sp)	! line 1116
	flw	f1, 0(s0)	! line 1116
	fmul	f1, f1, f0	! line 1116
	lw	s2, 4(sp)	! line 1116
	flw	f2, 0(s2)	! line 1116
	fadd	f1, f1, f2	! line 1116
	flw	f2, 8(s0)	! line 1117
	fmul	f2, f2, f0	! line 1117
	flw	f3, 8(s2)	! line 1117
	fadd	f2, f2, f3	! line 1117
	flw	f3, 16(s0)	! line 1118
	fmul	f0, f3, f0	! line 1118
	flw	f3, 16(s2)	! line 1118
	fadd	f0, f0, f3	! line 1118
	lw	s0, 12(sp)	! line 1119
	lw	t7, 0(sp)	! line 1119
	mv	tmp, ra	! line 1119
	mv	t6, s1	! line 1119
	mv	s1, s0	! line 1119
	mv	s0, t6	! line 1119
	fmv	f31, f2	! line 1119
	fmv	f2, f0	! line 1119
	fmv	f0, f1	! line 1119
	fmv	f1, f31	! line 1119
	sw	tmp, 52(sp)	! line 1119
	addi	sp, sp, 56	! line 1119
	lw	tmp, 0(t7)	! line 1119
	jalr	ra, 0(tmp)	! line 1119
	subi	sp, sp, 56	! line 1119
	lw	tmp, 52(sp)	! line 1119
	mv	ra, tmp	! line 1119
	li	s1, 0	! line 1119-1122
	bne	s0, s1, beq_else.9236	! line 1119-1122
	lw	s0, 20(sp)	! line 1122
	addi	s0, s0, 1	! line 1122
	lw	s1, 12(sp)	! line 1122
	lw	t7, 16(sp)	! line 1122
	lw	t6, 0(t7)	! line 1122
	jalr	x0, 0(t6)	! line 1122
beq_else.9236:
	li	s0, 1	! line 1120
	ret
shadow_check_one_or_group.2803:
	lw	s2, 8(t7)	! line 0
	lw	t0, 4(t7)	! line 0
	slli	t1, s0, 2	! line 1136
	add	t2, s1, t1	! line 1136
	add	t1, s1, t1	! line 1136
	li	t1, -1	! line 1137
	bne	t2, t1, beq_else.9237	! line 1137-1146
	li	s0, 0	! line 1138
	ret
beq_else.9237:
	slli	t1, t2, 2	! line 1140
	add	t2, t0, t1	! line 1140
	add	t0, t0, t1	! line 1140
	li	t0, 0	! line 1141
	sw	s1, 0(sp)	! line 1141
	sw	t7, 4(sp)	! line 1141
	sw	s0, 8(sp)	! line 1141
	mv	tmp, ra	! line 1141
	mv	s1, t2	! line 1141
	mv	s0, t0	! line 1141
	mv	t7, s2	! line 1141
	sw	tmp, 12(sp)	! line 1141
	addi	sp, sp, 16	! line 1141
	lw	tmp, 0(t7)	! line 1141
	jalr	ra, 0(tmp)	! line 1141
	subi	sp, sp, 16	! line 1141
	lw	tmp, 12(sp)	! line 1141
	mv	ra, tmp	! line 1141
	li	s1, 0	! line 1142-1145
	bne	s0, s1, beq_else.9238	! line 1142-1145
	lw	s0, 8(sp)	! line 1145
	addi	s0, s0, 1	! line 1145
	lw	s1, 0(sp)	! line 1145
	lw	t7, 4(sp)	! line 1145
	lw	t6, 0(t7)	! line 1145
	jalr	x0, 0(t6)	! line 1145
beq_else.9238:
	li	s0, 1	! line 1143
	ret
shadow_check_one_or_matrix.2806:
	lw	s2, 20(t7)	! line 0
	lw	t0, 16(t7)	! line 0
	lw	t1, 12(t7)	! line 0
	lw	t2, 8(t7)	! line 0
	lw	t3, 4(t7)	! line 0
	slli	t4, s0, 2	! line 1151
	add	t5, s1, t4	! line 1151
	add	t4, s1, t4	! line 1151
	lw	t4, 0(t5)	! line 1152
	li	t6, -1	! line 1153
	bne	t4, t6, beq_else.9239	! line 1153-1176
	li	s0, 0	! line 1154
	ret
beq_else.9239:
	li	t6, 99	! line 1157
	sw	t5, 0(sp)	! line 1157-1169
	sw	t1, 4(sp)	! line 1157-1169
	sw	s1, 8(sp)	! line 1157-1169
	sw	t7, 12(sp)	! line 1157-1169
	sw	s0, 16(sp)	! line 1157-1169
	bne	t4, t6, beq_else.9240	! line 1157-1169
	li	s0, 1	! line 1158
	jal	x0, beq_cont.9241	! line 1157-1169
beq_else.9240:
	sw	t0, 20(sp)	! line 1160
	mv	tmp, ra	! line 1160
	mv	s1, t2	! line 1160
	mv	s0, t4	! line 1160
	mv	t7, s2	! line 1160
	mv	s2, t3	! line 1160
	sw	tmp, 28(sp)	! line 1160
	addi	sp, sp, 32	! line 1160
	lw	tmp, 0(t7)	! line 1160
	jalr	ra, 0(tmp)	! line 1160
	subi	sp, sp, 32	! line 1160
	lw	tmp, 28(sp)	! line 1160
	mv	ra, tmp	! line 1160
	li	s1, 0	! line 1163
	bne	s0, s1, beq_else.9242	! line 1163-1169
	li	s0, 0	! line 1169
	jal	x0, beq_cont.9243	! line 1163-1169
beq_else.9242:
	lw	s0, 20(sp)	! line 1164
	flw	f0, 0(s0)	! line 1164
	li	tmp, l.6486
	flw	f1, 0(tmp)	! line 1164
	mv	tmp, ra	! line 1164
	sw	tmp, 28(sp)	! line 1164
	addi	sp, sp, 32	! line 1164
	jal	ra, min_caml_fless	! line 1164
	subi	sp, sp, 32	! line 1164
	lw	tmp, 28(sp)	! line 1164
	mv	ra, tmp	! line 1164
	li	s1, 0	! line 1164-1168
	bne	s0, s1, beq_else.9244	! line 1164-1168
	li	s0, 0	! line 1168
	jal	x0, beq_cont.9245	! line 1164-1168
beq_else.9244:
	li	s0, 1	! line 1165
	lw	s1, 0(sp)	! line 1165
	lw	t7, 4(sp)	! line 1165
	mv	tmp, ra	! line 1165
	sw	tmp, 28(sp)	! line 1165
	addi	sp, sp, 32	! line 1165
	lw	tmp, 0(t7)	! line 1165
	jalr	ra, 0(tmp)	! line 1165
	subi	sp, sp, 32	! line 1165
	lw	tmp, 28(sp)	! line 1165
	mv	ra, tmp	! line 1165
	li	s1, 0	! line 1165-1167
	bne	s0, s1, beq_else.9246	! line 1165-1167
	li	s0, 0	! line 1167
	jal	x0, beq_cont.9247	! line 1165-1167
beq_else.9246:
	li	s0, 1	! line 1166
beq_cont.9247:
beq_cont.9245:
beq_cont.9243:
beq_cont.9241:
	li	s1, 0	! line 1156-1176
	bne	s0, s1, beq_else.9248	! line 1156-1176
	lw	s0, 16(sp)	! line 1176
	addi	s0, s0, 1	! line 1176
	lw	s1, 8(sp)	! line 1176
	lw	t7, 12(sp)	! line 1176
	lw	t6, 0(t7)	! line 1176
	jalr	x0, 0(t6)	! line 1176
beq_else.9248:
	li	s0, 1	! line 1171
	lw	s1, 0(sp)	! line 1171
	lw	t7, 4(sp)	! line 1171
	mv	tmp, ra	! line 1171
	sw	tmp, 28(sp)	! line 1171
	addi	sp, sp, 32	! line 1171
	lw	tmp, 0(t7)	! line 1171
	jalr	ra, 0(tmp)	! line 1171
	subi	sp, sp, 32	! line 1171
	lw	tmp, 28(sp)	! line 1171
	mv	ra, tmp	! line 1171
	li	s1, 0	! line 1171-1174
	bne	s0, s1, beq_else.9249	! line 1171-1174
	lw	s0, 16(sp)	! line 1174
	addi	s0, s0, 1	! line 1174
	lw	s1, 8(sp)	! line 1174
	lw	t7, 12(sp)	! line 1174
	lw	t6, 0(t7)	! line 1174
	jalr	x0, 0(t6)	! line 1174
beq_else.9249:
	li	s0, 1	! line 1172
	ret
solve_each_element.2809:
	lw	t0, 36(t7)	! line 0
	lw	t1, 32(t7)	! line 0
	lw	t2, 28(t7)	! line 0
	lw	t3, 24(t7)	! line 0
	lw	t4, 20(t7)	! line 0
	lw	t5, 16(t7)	! line 0
	lw	t6, 12(t7)	! line 0
	sw	t5, 0(sp)	! line 0
	lw	t5, 8(t7)	! line 0
	sw	t5, 4(sp)	! line 0
	lw	t5, 4(t7)	! line 0
	sw	t6, 8(sp)	! line 1185
	slli	t6, s0, 2	! line 1185
	sw	t5, 12(sp)	! line 1185
	add	t5, s1, t6	! line 1185
	add	t6, s1, t6	! line 1185
	li	t6, -1	! line 1186
	bne	t5, t6, beq_else.9250	! line 1186-1221
	ret
beq_else.9250:
	sw	t1, 16(sp)	! line 1188
	sw	t0, 20(sp)	! line 1188
	sw	t2, 24(sp)	! line 1188
	sw	s2, 28(sp)	! line 1188
	sw	s1, 32(sp)	! line 1188
	sw	t7, 36(sp)	! line 1188
	sw	s0, 40(sp)	! line 1188
	sw	t4, 44(sp)	! line 1188
	sw	t5, 48(sp)	! line 1188
	mv	tmp, ra	! line 1188
	mv	s1, s2	! line 1188
	mv	s0, t5	! line 1188
	mv	t7, t3	! line 1188
	mv	s2, t1	! line 1188
	sw	tmp, 52(sp)	! line 1188
	addi	sp, sp, 56	! line 1188
	lw	tmp, 0(t7)	! line 1188
	jalr	ra, 0(tmp)	! line 1188
	subi	sp, sp, 56	! line 1188
	lw	tmp, 52(sp)	! line 1188
	mv	ra, tmp	! line 1188
	li	s1, 0	! line 1189
	bne	s0, s1, beq_else.9252	! line 1189-1219
	lw	s0, 48(sp)	! line 1217
	slli	s0, s0, 2	! line 1217
	lw	s1, 44(sp)	! line 1217
	add	s2, s1, s0	! line 1217
	add	s0, s1, s0	! line 1217
	mv	tmp, ra	! line 1217
	mv	s0, s2	! line 1217
	sw	tmp, 52(sp)	! line 1217
	addi	sp, sp, 56	! line 1217
	jal	ra, o_isinvert.2583	! line 1217
	subi	sp, sp, 56	! line 1217
	lw	tmp, 52(sp)	! line 1217
	mv	ra, tmp	! line 1217
	li	s1, 0	! line 1217-1219
	bne	s0, s1, beq_else.9253	! line 1217-1219
	ret
beq_else.9253:
	lw	s0, 40(sp)	! line 1218
	addi	s0, s0, 1	! line 1218
	lw	s1, 32(sp)	! line 1218
	lw	s2, 28(sp)	! line 1218
	lw	t7, 36(sp)	! line 1218
	lw	t6, 0(t7)	! line 1218
	jalr	x0, 0(t6)	! line 1218
beq_else.9252:
	lw	s1, 24(sp)	! line 1193
	flw	f1, 0(s1)	! line 1193
	li	tmp, l.6142
	flw	f0, 0(tmp)	! line 1195
	sw	s0, 52(sp)	! line 1195
	fsw	f1, 56(sp)	! line 1195
	mv	tmp, ra	! line 1195
	sw	tmp, 68(sp)	! line 1195
	addi	sp, sp, 72	! line 1195
	jal	ra, min_caml_fless	! line 1195
	subi	sp, sp, 72	! line 1195
	lw	tmp, 68(sp)	! line 1195
	mv	ra, tmp	! line 1195
	li	s1, 0	! line 1195-1212
	bne	s0, s1, beq_else.9255	! line 1195-1212
	jal	x0, beq_cont.9256	! line 1195-1212
beq_else.9255:
	lw	s0, 20(sp)	! line 1196
	flw	f1, 0(s0)	! line 1196
	flw	f0, 56(sp)	! line 1196
	mv	tmp, ra	! line 1196
	sw	tmp, 68(sp)	! line 1196
	addi	sp, sp, 72	! line 1196
	jal	ra, min_caml_fless	! line 1196
	subi	sp, sp, 72	! line 1196
	lw	tmp, 68(sp)	! line 1196
	mv	ra, tmp	! line 1196
	li	s1, 0	! line 1196-1211
	bne	s0, s1, beq_else.9257	! line 1196-1211
	jal	x0, beq_cont.9258	! line 1196-1211
beq_else.9257:
	li	tmp, l.6473
	flw	f0, 0(tmp)	! line 1198
	flw	f1, 56(sp)	! line 1198
	fadd	f0, f0, f1	! line 1198
	lw	s0, 28(sp)	! line 1199
	flw	f1, 0(s0)	! line 1199
	fmul	f1, f1, f0	! line 1199
	lw	s2, 16(sp)	! line 1199
	flw	f2, 0(s2)	! line 1199
	fadd	f1, f1, f2	! line 1199
	flw	f2, 8(s0)	! line 1200
	fmul	f2, f2, f0	! line 1200
	flw	f3, 8(s2)	! line 1200
	fadd	f2, f2, f3	! line 1200
	flw	f3, 16(s0)	! line 1201
	fmul	f3, f3, f0	! line 1201
	flw	f4, 16(s2)	! line 1201
	fadd	f3, f3, f4	! line 1201
	lw	s2, 32(sp)	! line 1202
	lw	t7, 12(sp)	! line 1202
	fsw	f3, 64(sp)	! line 1202
	fsw	f2, 72(sp)	! line 1202
	fsw	f1, 80(sp)	! line 1202
	fsw	f0, 88(sp)	! line 1202
	mv	tmp, ra	! line 1202
	mv	s0, s1	! line 1202
	mv	s1, s2	! line 1202
	fmv	f0, f1	! line 1202
	fmv	f1, f2	! line 1202
	fmv	f2, f3	! line 1202
	sw	tmp, 100(sp)	! line 1202
	addi	sp, sp, 104	! line 1202
	lw	tmp, 0(t7)	! line 1202
	jalr	ra, 0(tmp)	! line 1202
	subi	sp, sp, 104	! line 1202
	lw	tmp, 100(sp)	! line 1202
	mv	ra, tmp	! line 1202
	li	s1, 0	! line 1202-1209
	bne	s0, s1, beq_else.9259	! line 1202-1209
	jal	x0, beq_cont.9260	! line 1202-1209
beq_else.9259:
	lw	s0, 20(sp)	! line 1204
	flw	f0, 88(sp)	! line 1204
	fsw	f0, 0(s0)	! line 1204
	flw	f0, 80(sp)	! line 1205
	flw	f1, 72(sp)	! line 1205
	flw	f2, 64(sp)	! line 1205
	lw	s0, 8(sp)	! line 1205
	mv	tmp, ra	! line 1205
	sw	tmp, 100(sp)	! line 1205
	addi	sp, sp, 104	! line 1205
	jal	ra, vecset.2539	! line 1205
	subi	sp, sp, 104	! line 1205
	lw	tmp, 100(sp)	! line 1205
	mv	ra, tmp	! line 1205
	lw	s0, 4(sp)	! line 1206
	lw	s1, 48(sp)	! line 1206
	sw	s1, 0(s0)	! line 1206
	lw	s0, 0(sp)	! line 1207
	lw	s1, 52(sp)	! line 1207
	sw	s1, 0(s0)	! line 1207
beq_cont.9260:
beq_cont.9258:
beq_cont.9256:
	lw	s0, 40(sp)	! line 1213
	addi	s0, s0, 1	! line 1213
	lw	s1, 32(sp)	! line 1213
	lw	s2, 28(sp)	! line 1213
	lw	t7, 36(sp)	! line 1213
	lw	t6, 0(t7)	! line 1213
	jalr	x0, 0(t6)	! line 1213
solve_one_or_network.2813:
	lw	t0, 8(t7)	! line 0
	lw	t1, 4(t7)	! line 0
	slli	t2, s0, 2	! line 1226
	add	t3, s1, t2	! line 1226
	add	t2, s1, t2	! line 1226
	li	t2, -1	! line 1227
	bne	t3, t2, beq_else.9261	! line 1227-1231
	ret
beq_else.9261:
	slli	t2, t3, 2	! line 1228
	add	t3, t1, t2	! line 1228
	add	t1, t1, t2	! line 1228
	li	t1, 0	! line 1229
	sw	s2, 0(sp)	! line 1229
	sw	s1, 4(sp)	! line 1229
	sw	t7, 8(sp)	! line 1229
	sw	s0, 12(sp)	! line 1229
	mv	tmp, ra	! line 1229
	mv	s1, t3	! line 1229
	mv	s0, t1	! line 1229
	mv	t7, t0	! line 1229
	sw	tmp, 20(sp)	! line 1229
	addi	sp, sp, 24	! line 1229
	lw	tmp, 0(t7)	! line 1229
	jalr	ra, 0(tmp)	! line 1229
	subi	sp, sp, 24	! line 1229
	lw	tmp, 20(sp)	! line 1229
	mv	ra, tmp	! line 1229
	lw	s0, 12(sp)	! line 1230
	addi	s0, s0, 1	! line 1230
	lw	s1, 4(sp)	! line 1230
	lw	s2, 0(sp)	! line 1230
	lw	t7, 8(sp)	! line 1230
	lw	t6, 0(t7)	! line 1230
	jalr	x0, 0(t6)	! line 1230
trace_or_matrix.2817:
	lw	t0, 20(t7)	! line 0
	lw	t1, 16(t7)	! line 0
	lw	t2, 12(t7)	! line 0
	lw	t3, 8(t7)	! line 0
	lw	t4, 4(t7)	! line 0
	slli	t5, s0, 2	! line 1236
	add	t6, s1, t5	! line 1236
	add	t5, s1, t5	! line 1236
	lw	t5, 0(t6)	! line 1237
	sw	s1, 0(sp)	! line 1238
	li	s1, -1	! line 1238
	bne	t5, s1, beq_else.9263	! line 1238-1255
	ret
beq_else.9263:
	li	s1, 99	! line 1241
	sw	s2, 4(sp)	! line 1241-1253
	sw	t7, 8(sp)	! line 1241-1253
	sw	s0, 12(sp)	! line 1241-1253
	bne	t5, s1, beq_else.9265	! line 1241-1253
	li	s1, 1	! line 1242
	mv	tmp, ra	! line 1242
	mv	s0, s1	! line 1242
	mv	t7, t4	! line 1242
	mv	s1, t6	! line 1242
	sw	tmp, 20(sp)	! line 1242
	addi	sp, sp, 24	! line 1242
	lw	tmp, 0(t7)	! line 1242
	jalr	ra, 0(tmp)	! line 1242
	subi	sp, sp, 24	! line 1242
	lw	tmp, 20(sp)	! line 1242
	mv	ra, tmp	! line 1242
	jal	x0, beq_cont.9266	! line 1241-1253
beq_else.9265:
	sw	t6, 16(sp)	! line 1246
	sw	t4, 20(sp)	! line 1246
	sw	t0, 24(sp)	! line 1246
	sw	t2, 28(sp)	! line 1246
	mv	tmp, ra	! line 1246
	mv	s1, s2	! line 1246
	mv	s0, t5	! line 1246
	mv	t7, t3	! line 1246
	mv	s2, t1	! line 1246
	sw	tmp, 36(sp)	! line 1246
	addi	sp, sp, 40	! line 1246
	lw	tmp, 0(t7)	! line 1246
	jalr	ra, 0(tmp)	! line 1246
	subi	sp, sp, 40	! line 1246
	lw	tmp, 36(sp)	! line 1246
	mv	ra, tmp	! line 1246
	li	s1, 0	! line 1247
	bne	s0, s1, beq_else.9267	! line 1247-1252
	jal	x0, beq_cont.9268	! line 1247-1252
beq_else.9267:
	lw	s0, 28(sp)	! line 1248
	flw	f0, 0(s0)	! line 1248
	lw	s0, 24(sp)	! line 1249
	flw	f1, 0(s0)	! line 1249
	mv	tmp, ra	! line 1249
	sw	tmp, 36(sp)	! line 1249
	addi	sp, sp, 40	! line 1249
	jal	ra, min_caml_fless	! line 1249
	subi	sp, sp, 40	! line 1249
	lw	tmp, 36(sp)	! line 1249
	mv	ra, tmp	! line 1249
	li	s1, 0	! line 1249-1251
	bne	s0, s1, beq_else.9269	! line 1249-1251
	jal	x0, beq_cont.9270	! line 1249-1251
beq_else.9269:
	li	s0, 1	! line 1250
	lw	s1, 16(sp)	! line 1250
	lw	s2, 4(sp)	! line 1250
	lw	t7, 20(sp)	! line 1250
	mv	tmp, ra	! line 1250
	sw	tmp, 36(sp)	! line 1250
	addi	sp, sp, 40	! line 1250
	lw	tmp, 0(t7)	! line 1250
	jalr	ra, 0(tmp)	! line 1250
	subi	sp, sp, 40	! line 1250
	lw	tmp, 36(sp)	! line 1250
	mv	ra, tmp	! line 1250
beq_cont.9270:
beq_cont.9268:
beq_cont.9266:
	lw	s0, 12(sp)	! line 1254
	addi	s0, s0, 1	! line 1254
	lw	s1, 0(sp)	! line 1254
	lw	s2, 4(sp)	! line 1254
	lw	t7, 8(sp)	! line 1254
	lw	t6, 0(t7)	! line 1254
	jalr	x0, 0(t6)	! line 1254
judge_intersection.2821:
	lw	s1, 12(t7)	! line 0
	lw	s2, 8(t7)	! line 0
	lw	t0, 4(t7)	! line 0
	li	tmp, l.6506
	flw	f0, 0(tmp)	! line 1263
	fsw	f0, 0(s2)	! line 1263
	li	t1, 0	! line 1264
	lw	t0, 0(t0)	! line 1264
	sw	s2, 0(sp)	! line 1264
	mv	tmp, ra	! line 1264
	mv	s2, s0	! line 1264
	mv	t7, s1	! line 1264
	mv	s1, t0	! line 1264
	mv	s0, t1	! line 1264
	sw	tmp, 4(sp)	! line 1264
	addi	sp, sp, 8	! line 1264
	lw	tmp, 0(t7)	! line 1264
	jalr	ra, 0(tmp)	! line 1264
	subi	sp, sp, 8	! line 1264
	lw	tmp, 4(sp)	! line 1264
	mv	ra, tmp	! line 1264
	lw	s0, 0(sp)	! line 1265
	flw	f1, 0(s0)	! line 1265
	li	tmp, l.6486
	flw	f0, 0(tmp)	! line 1267
	fsw	f1, 8(sp)	! line 1267
	mv	tmp, ra	! line 1267
	sw	tmp, 20(sp)	! line 1267
	addi	sp, sp, 24	! line 1267
	jal	ra, min_caml_fless	! line 1267
	subi	sp, sp, 24	! line 1267
	lw	tmp, 20(sp)	! line 1267
	mv	ra, tmp	! line 1267
	li	s1, 0	! line 1267-1269
	bne	s0, s1, beq_else.9272	! line 1267-1269
	li	s0, 0	! line 1269
	ret
beq_else.9272:
	li	tmp, l.6510
	flw	f1, 0(tmp)	! line 1268
	flw	f0, 8(sp)	! line 1268
	jal	x0, 	min_caml_fless	! line 1268
solve_each_element_fast.2823:
	lw	t0, 36(t7)	! line 0
	lw	t1, 32(t7)	! line 0
	lw	t2, 28(t7)	! line 0
	lw	t3, 24(t7)	! line 0
	lw	t4, 20(t7)	! line 0
	lw	t5, 16(t7)	! line 0
	lw	t6, 12(t7)	! line 0
	sw	t5, 0(sp)	! line 0
	lw	t5, 8(t7)	! line 0
	sw	t5, 4(sp)	! line 0
	lw	t5, 4(t7)	! line 0
	sw	t6, 8(sp)	! line 1276
	sw	t5, 12(sp)	! line 1276
	sw	t1, 16(sp)	! line 1276
	sw	t0, 20(sp)	! line 1276
	sw	t3, 24(sp)	! line 1276
	sw	t7, 28(sp)	! line 1276
	sw	t4, 32(sp)	! line 1276
	sw	s2, 36(sp)	! line 1276
	sw	t2, 40(sp)	! line 1276
	sw	s1, 44(sp)	! line 1276
	sw	s0, 48(sp)	! line 1276
	mv	tmp, ra	! line 1276
	mv	s0, s2	! line 1276
	sw	tmp, 52(sp)	! line 1276
	addi	sp, sp, 56	! line 1276
	jal	ra, d_vec.2638	! line 1276
	subi	sp, sp, 56	! line 1276
	lw	tmp, 52(sp)	! line 1276
	mv	ra, tmp	! line 1276
	lw	s1, 48(sp)	! line 1277
	slli	s2, s1, 2	! line 1277
	lw	t0, 44(sp)	! line 1277
	add	t1, t0, s2	! line 1277
	add	s2, t0, s2	! line 1277
	li	s2, -1	! line 1278
	bne	t1, s2, beq_else.9273	! line 1278-1312
	ret
beq_else.9273:
	lw	s2, 36(sp)	! line 1280
	lw	t7, 40(sp)	! line 1280
	sw	s0, 52(sp)	! line 1280
	sw	t1, 56(sp)	! line 1280
	mv	tmp, ra	! line 1280
	mv	s1, s2	! line 1280
	mv	s0, t1	! line 1280
	sw	tmp, 60(sp)	! line 1280
	addi	sp, sp, 64	! line 1280
	lw	tmp, 0(t7)	! line 1280
	jalr	ra, 0(tmp)	! line 1280
	subi	sp, sp, 64	! line 1280
	lw	tmp, 60(sp)	! line 1280
	mv	ra, tmp	! line 1280
	li	s1, 0	! line 1281
	bne	s0, s1, beq_else.9275	! line 1281-1311
	lw	s0, 56(sp)	! line 1309
	slli	s0, s0, 2	! line 1309
	lw	s1, 32(sp)	! line 1309
	add	s2, s1, s0	! line 1309
	add	s0, s1, s0	! line 1309
	mv	tmp, ra	! line 1309
	mv	s0, s2	! line 1309
	sw	tmp, 60(sp)	! line 1309
	addi	sp, sp, 64	! line 1309
	jal	ra, o_isinvert.2583	! line 1309
	subi	sp, sp, 64	! line 1309
	lw	tmp, 60(sp)	! line 1309
	mv	ra, tmp	! line 1309
	li	s1, 0	! line 1309-1311
	bne	s0, s1, beq_else.9276	! line 1309-1311
	ret
beq_else.9276:
	lw	s0, 48(sp)	! line 1310
	addi	s0, s0, 1	! line 1310
	lw	s1, 44(sp)	! line 1310
	lw	s2, 36(sp)	! line 1310
	lw	t7, 28(sp)	! line 1310
	lw	t6, 0(t7)	! line 1310
	jalr	x0, 0(t6)	! line 1310
beq_else.9275:
	lw	s1, 24(sp)	! line 1285
	flw	f1, 0(s1)	! line 1285
	li	tmp, l.6142
	flw	f0, 0(tmp)	! line 1287
	sw	s0, 60(sp)	! line 1287
	fsw	f1, 64(sp)	! line 1287
	mv	tmp, ra	! line 1287
	sw	tmp, 76(sp)	! line 1287
	addi	sp, sp, 80	! line 1287
	jal	ra, min_caml_fless	! line 1287
	subi	sp, sp, 80	! line 1287
	lw	tmp, 76(sp)	! line 1287
	mv	ra, tmp	! line 1287
	li	s1, 0	! line 1287-1304
	bne	s0, s1, beq_else.9278	! line 1287-1304
	jal	x0, beq_cont.9279	! line 1287-1304
beq_else.9278:
	lw	s0, 20(sp)	! line 1288
	flw	f1, 0(s0)	! line 1288
	flw	f0, 64(sp)	! line 1288
	mv	tmp, ra	! line 1288
	sw	tmp, 76(sp)	! line 1288
	addi	sp, sp, 80	! line 1288
	jal	ra, min_caml_fless	! line 1288
	subi	sp, sp, 80	! line 1288
	lw	tmp, 76(sp)	! line 1288
	mv	ra, tmp	! line 1288
	li	s1, 0	! line 1288-1303
	bne	s0, s1, beq_else.9280	! line 1288-1303
	jal	x0, beq_cont.9281	! line 1288-1303
beq_else.9280:
	li	tmp, l.6473
	flw	f0, 0(tmp)	! line 1290
	flw	f1, 64(sp)	! line 1290
	fadd	f0, f0, f1	! line 1290
	lw	s0, 52(sp)	! line 1291
	flw	f1, 0(s0)	! line 1291
	fmul	f1, f1, f0	! line 1291
	lw	s2, 16(sp)	! line 1291
	flw	f2, 0(s2)	! line 1291
	fadd	f1, f1, f2	! line 1291
	flw	f2, 8(s0)	! line 1292
	fmul	f2, f2, f0	! line 1292
	flw	f3, 8(s2)	! line 1292
	fadd	f2, f2, f3	! line 1292
	flw	f3, 16(s0)	! line 1293
	fmul	f3, f3, f0	! line 1293
	flw	f4, 16(s2)	! line 1293
	fadd	f3, f3, f4	! line 1293
	lw	s0, 44(sp)	! line 1294
	lw	t7, 12(sp)	! line 1294
	fsw	f3, 72(sp)	! line 1294
	fsw	f2, 80(sp)	! line 1294
	fsw	f1, 88(sp)	! line 1294
	fsw	f0, 96(sp)	! line 1294
	mv	tmp, ra	! line 1294
	mv	t6, s1	! line 1294
	mv	s1, s0	! line 1294
	mv	s0, t6	! line 1294
	fmv	f0, f1	! line 1294
	fmv	f1, f2	! line 1294
	fmv	f2, f3	! line 1294
	sw	tmp, 108(sp)	! line 1294
	addi	sp, sp, 112	! line 1294
	lw	tmp, 0(t7)	! line 1294
	jalr	ra, 0(tmp)	! line 1294
	subi	sp, sp, 112	! line 1294
	lw	tmp, 108(sp)	! line 1294
	mv	ra, tmp	! line 1294
	li	s1, 0	! line 1294-1301
	bne	s0, s1, beq_else.9282	! line 1294-1301
	jal	x0, beq_cont.9283	! line 1294-1301
beq_else.9282:
	lw	s0, 20(sp)	! line 1296
	flw	f0, 96(sp)	! line 1296
	fsw	f0, 0(s0)	! line 1296
	flw	f0, 88(sp)	! line 1297
	flw	f1, 80(sp)	! line 1297
	flw	f2, 72(sp)	! line 1297
	lw	s0, 8(sp)	! line 1297
	mv	tmp, ra	! line 1297
	sw	tmp, 108(sp)	! line 1297
	addi	sp, sp, 112	! line 1297
	jal	ra, vecset.2539	! line 1297
	subi	sp, sp, 112	! line 1297
	lw	tmp, 108(sp)	! line 1297
	mv	ra, tmp	! line 1297
	lw	s0, 4(sp)	! line 1298
	lw	s1, 56(sp)	! line 1298
	sw	s1, 0(s0)	! line 1298
	lw	s0, 0(sp)	! line 1299
	lw	s1, 60(sp)	! line 1299
	sw	s1, 0(s0)	! line 1299
beq_cont.9283:
beq_cont.9281:
beq_cont.9279:
	lw	s0, 48(sp)	! line 1305
	addi	s0, s0, 1	! line 1305
	lw	s1, 44(sp)	! line 1305
	lw	s2, 36(sp)	! line 1305
	lw	t7, 28(sp)	! line 1305
	lw	t6, 0(t7)	! line 1305
	jalr	x0, 0(t6)	! line 1305
solve_one_or_network_fast.2827:
	lw	t0, 8(t7)	! line 0
	lw	t1, 4(t7)	! line 0
	slli	t2, s0, 2	! line 1317
	add	t3, s1, t2	! line 1317
	add	t2, s1, t2	! line 1317
	li	t2, -1	! line 1318
	bne	t3, t2, beq_else.9284	! line 1318-1322
	ret
beq_else.9284:
	slli	t2, t3, 2	! line 1319
	add	t3, t1, t2	! line 1319
	add	t1, t1, t2	! line 1319
	li	t1, 0	! line 1320
	sw	s2, 0(sp)	! line 1320
	sw	s1, 4(sp)	! line 1320
	sw	t7, 8(sp)	! line 1320
	sw	s0, 12(sp)	! line 1320
	mv	tmp, ra	! line 1320
	mv	s1, t3	! line 1320
	mv	s0, t1	! line 1320
	mv	t7, t0	! line 1320
	sw	tmp, 20(sp)	! line 1320
	addi	sp, sp, 24	! line 1320
	lw	tmp, 0(t7)	! line 1320
	jalr	ra, 0(tmp)	! line 1320
	subi	sp, sp, 24	! line 1320
	lw	tmp, 20(sp)	! line 1320
	mv	ra, tmp	! line 1320
	lw	s0, 12(sp)	! line 1321
	addi	s0, s0, 1	! line 1321
	lw	s1, 4(sp)	! line 1321
	lw	s2, 0(sp)	! line 1321
	lw	t7, 8(sp)	! line 1321
	lw	t6, 0(t7)	! line 1321
	jalr	x0, 0(t6)	! line 1321
trace_or_matrix_fast.2831:
	lw	t0, 16(t7)	! line 0
	lw	t1, 12(t7)	! line 0
	lw	t2, 8(t7)	! line 0
	lw	t3, 4(t7)	! line 0
	slli	t4, s0, 2	! line 1327
	add	t5, s1, t4	! line 1327
	add	t4, s1, t4	! line 1327
	lw	t4, 0(t5)	! line 1328
	li	t6, -1	! line 1329
	bne	t4, t6, beq_else.9286	! line 1329-1346
	ret
beq_else.9286:
	li	t6, 99	! line 1332
	sw	s2, 0(sp)	! line 1332-1344
	sw	s1, 4(sp)	! line 1332-1344
	sw	t7, 8(sp)	! line 1332-1344
	sw	s0, 12(sp)	! line 1332-1344
	bne	t4, t6, beq_else.9288	! line 1332-1344
	li	t0, 1	! line 1333
	mv	tmp, ra	! line 1333
	mv	s1, t5	! line 1333
	mv	s0, t0	! line 1333
	mv	t7, t3	! line 1333
	sw	tmp, 20(sp)	! line 1333
	addi	sp, sp, 24	! line 1333
	lw	tmp, 0(t7)	! line 1333
	jalr	ra, 0(tmp)	! line 1333
	subi	sp, sp, 24	! line 1333
	lw	tmp, 20(sp)	! line 1333
	mv	ra, tmp	! line 1333
	jal	x0, beq_cont.9289	! line 1332-1344
beq_else.9288:
	sw	t5, 16(sp)	! line 1337
	sw	t3, 20(sp)	! line 1337
	sw	t0, 24(sp)	! line 1337
	sw	t2, 28(sp)	! line 1337
	mv	tmp, ra	! line 1337
	mv	s1, s2	! line 1337
	mv	s0, t4	! line 1337
	mv	t7, t1	! line 1337
	sw	tmp, 36(sp)	! line 1337
	addi	sp, sp, 40	! line 1337
	lw	tmp, 0(t7)	! line 1337
	jalr	ra, 0(tmp)	! line 1337
	subi	sp, sp, 40	! line 1337
	lw	tmp, 36(sp)	! line 1337
	mv	ra, tmp	! line 1337
	li	s1, 0	! line 1338
	bne	s0, s1, beq_else.9290	! line 1338-1343
	jal	x0, beq_cont.9291	! line 1338-1343
beq_else.9290:
	lw	s0, 28(sp)	! line 1339
	flw	f0, 0(s0)	! line 1339
	lw	s0, 24(sp)	! line 1340
	flw	f1, 0(s0)	! line 1340
	mv	tmp, ra	! line 1340
	sw	tmp, 36(sp)	! line 1340
	addi	sp, sp, 40	! line 1340
	jal	ra, min_caml_fless	! line 1340
	subi	sp, sp, 40	! line 1340
	lw	tmp, 36(sp)	! line 1340
	mv	ra, tmp	! line 1340
	li	s1, 0	! line 1340-1342
	bne	s0, s1, beq_else.9292	! line 1340-1342
	jal	x0, beq_cont.9293	! line 1340-1342
beq_else.9292:
	li	s0, 1	! line 1341
	lw	s1, 16(sp)	! line 1341
	lw	s2, 0(sp)	! line 1341
	lw	t7, 20(sp)	! line 1341
	mv	tmp, ra	! line 1341
	sw	tmp, 36(sp)	! line 1341
	addi	sp, sp, 40	! line 1341
	lw	tmp, 0(t7)	! line 1341
	jalr	ra, 0(tmp)	! line 1341
	subi	sp, sp, 40	! line 1341
	lw	tmp, 36(sp)	! line 1341
	mv	ra, tmp	! line 1341
beq_cont.9293:
beq_cont.9291:
beq_cont.9289:
	lw	s0, 12(sp)	! line 1345
	addi	s0, s0, 1	! line 1345
	lw	s1, 4(sp)	! line 1345
	lw	s2, 0(sp)	! line 1345
	lw	t7, 8(sp)	! line 1345
	lw	t6, 0(t7)	! line 1345
	jalr	x0, 0(t6)	! line 1345
judge_intersection_fast.2835:
	lw	s1, 12(t7)	! line 0
	lw	s2, 8(t7)	! line 0
	lw	t0, 4(t7)	! line 0
	li	tmp, l.6506
	flw	f0, 0(tmp)	! line 1352
	fsw	f0, 0(s2)	! line 1352
	li	t1, 0	! line 1353
	lw	t0, 0(t0)	! line 1353
	sw	s2, 0(sp)	! line 1353
	mv	tmp, ra	! line 1353
	mv	s2, s0	! line 1353
	mv	t7, s1	! line 1353
	mv	s1, t0	! line 1353
	mv	s0, t1	! line 1353
	sw	tmp, 4(sp)	! line 1353
	addi	sp, sp, 8	! line 1353
	lw	tmp, 0(t7)	! line 1353
	jalr	ra, 0(tmp)	! line 1353
	subi	sp, sp, 8	! line 1353
	lw	tmp, 4(sp)	! line 1353
	mv	ra, tmp	! line 1353
	lw	s0, 0(sp)	! line 1354
	flw	f1, 0(s0)	! line 1354
	li	tmp, l.6486
	flw	f0, 0(tmp)	! line 1356
	fsw	f1, 8(sp)	! line 1356
	mv	tmp, ra	! line 1356
	sw	tmp, 20(sp)	! line 1356
	addi	sp, sp, 24	! line 1356
	jal	ra, min_caml_fless	! line 1356
	subi	sp, sp, 24	! line 1356
	lw	tmp, 20(sp)	! line 1356
	mv	ra, tmp	! line 1356
	li	s1, 0	! line 1356-1358
	bne	s0, s1, beq_else.9295	! line 1356-1358
	li	s0, 0	! line 1358
	ret
beq_else.9295:
	li	tmp, l.6510
	flw	f1, 0(tmp)	! line 1357
	flw	f0, 8(sp)	! line 1357
	jal	x0, 	min_caml_fless	! line 1357
get_nvector_rect.2837:
	lw	s1, 8(t7)	! line 0
	lw	s2, 4(t7)	! line 0
	lw	s2, 0(s2)	! line 1370
	sw	s1, 0(sp)	! line 1372
	sw	s0, 4(sp)	! line 1372
	sw	s2, 8(sp)	! line 1372
	mv	tmp, ra	! line 1372
	mv	s0, s1	! line 1372
	sw	tmp, 12(sp)	! line 1372
	addi	sp, sp, 16	! line 1372
	jal	ra, vecbzero.2547	! line 1372
	subi	sp, sp, 16	! line 1372
	lw	tmp, 12(sp)	! line 1372
	mv	ra, tmp	! line 1372
	lw	s0, 8(sp)	! line 1373
	subi	s0, s0, 1	! line 1373
	slli	s1, s0, 3	! line 1373
	lw	s2, 4(sp)	! line 1373
	add	f0, s2, s1	! line 1373
	add	s1, s2, s1	! line 1373
	sw	s0, 12(sp)	! line 1373
	mv	tmp, ra	! line 1373
	sw	tmp, 20(sp)	! line 1373
	addi	sp, sp, 24	! line 1373
	jal	ra, sgn.2531	! line 1373
	subi	sp, sp, 24	! line 1373
	lw	tmp, 20(sp)	! line 1373
	mv	ra, tmp	! line 1373
	mv	tmp, ra	! line 1373
	sw	tmp, 20(sp)	! line 1373
	addi	sp, sp, 24	! line 1373
	jal	ra, min_caml_fneg	! line 1373
	subi	sp, sp, 24	! line 1373
	lw	tmp, 20(sp)	! line 1373
	mv	ra, tmp	! line 1373
	lw	s0, 12(sp)	! line 1373
	slli	s0, s0, 3	! line 1373
	lw	s1, 0(sp)	! line 1373
	add	s0, s1, s0	! line 1373
	fsw	f0, 0(s0)	! line 1373
	ret
get_nvector_plane.2839:
	lw	s1, 4(t7)	! line 0
	sw	s0, 0(sp)	! line 1379
	sw	s1, 4(sp)	! line 1379
	mv	tmp, ra	! line 1379
	sw	tmp, 12(sp)	! line 1379
	addi	sp, sp, 16	! line 1379
	jal	ra, o_param_a.2587	! line 1379
	subi	sp, sp, 16	! line 1379
	lw	tmp, 12(sp)	! line 1379
	mv	ra, tmp	! line 1379
	mv	tmp, ra	! line 1379
	sw	tmp, 12(sp)	! line 1379
	addi	sp, sp, 16	! line 1379
	jal	ra, min_caml_fneg	! line 1379
	subi	sp, sp, 16	! line 1379
	lw	tmp, 12(sp)	! line 1379
	mv	ra, tmp	! line 1379
	lw	s0, 4(sp)	! line 1379
	fsw	f0, 0(s0)	! line 1379
	lw	s1, 0(sp)	! line 1380
	mv	tmp, ra	! line 1380
	mv	s0, s1	! line 1380
	sw	tmp, 12(sp)	! line 1380
	addi	sp, sp, 16	! line 1380
	jal	ra, o_param_b.2589	! line 1380
	subi	sp, sp, 16	! line 1380
	lw	tmp, 12(sp)	! line 1380
	mv	ra, tmp	! line 1380
	mv	tmp, ra	! line 1380
	sw	tmp, 12(sp)	! line 1380
	addi	sp, sp, 16	! line 1380
	jal	ra, min_caml_fneg	! line 1380
	subi	sp, sp, 16	! line 1380
	lw	tmp, 12(sp)	! line 1380
	mv	ra, tmp	! line 1380
	lw	s0, 4(sp)	! line 1380
	fsw	f0, 8(s0)	! line 1380
	lw	s1, 0(sp)	! line 1381
	mv	tmp, ra	! line 1381
	mv	s0, s1	! line 1381
	sw	tmp, 12(sp)	! line 1381
	addi	sp, sp, 16	! line 1381
	jal	ra, o_param_c.2591	! line 1381
	subi	sp, sp, 16	! line 1381
	lw	tmp, 12(sp)	! line 1381
	mv	ra, tmp	! line 1381
	mv	tmp, ra	! line 1381
	sw	tmp, 12(sp)	! line 1381
	addi	sp, sp, 16	! line 1381
	jal	ra, min_caml_fneg	! line 1381
	subi	sp, sp, 16	! line 1381
	lw	tmp, 12(sp)	! line 1381
	mv	ra, tmp	! line 1381
	lw	s0, 4(sp)	! line 1381
	fsw	f0, 16(s0)	! line 1381
	ret
get_nvector_second.2841:
	lw	s1, 8(t7)	! line 0
	lw	s2, 4(t7)	! line 0
	flw	f0, 0(s2)	! line 1386
	sw	s1, 0(sp)	! line 1386
	sw	s0, 4(sp)	! line 1386
	sw	s2, 8(sp)	! line 1386
	fsw	f0, 16(sp)	! line 1386
	mv	tmp, ra	! line 1386
	sw	tmp, 28(sp)	! line 1386
	addi	sp, sp, 32	! line 1386
	jal	ra, o_param_x.2595	! line 1386
	subi	sp, sp, 32	! line 1386
	lw	tmp, 28(sp)	! line 1386
	mv	ra, tmp	! line 1386
	flw	f1, 16(sp)	! line 1386
	fsub	f0, f1, f0	! line 1386
	lw	s0, 8(sp)	! line 1387
	flw	f1, 8(s0)	! line 1387
	lw	s1, 4(sp)	! line 1387
	fsw	f0, 24(sp)	! line 1387
	fsw	f1, 32(sp)	! line 1387
	mv	tmp, ra	! line 1387
	mv	s0, s1	! line 1387
	sw	tmp, 44(sp)	! line 1387
	addi	sp, sp, 48	! line 1387
	jal	ra, o_param_y.2597	! line 1387
	subi	sp, sp, 48	! line 1387
	lw	tmp, 44(sp)	! line 1387
	mv	ra, tmp	! line 1387
	flw	f1, 32(sp)	! line 1387
	fsub	f0, f1, f0	! line 1387
	lw	s0, 8(sp)	! line 1388
	flw	f1, 16(s0)	! line 1388
	lw	s0, 4(sp)	! line 1388
	fsw	f0, 40(sp)	! line 1388
	fsw	f1, 48(sp)	! line 1388
	mv	tmp, ra	! line 1388
	sw	tmp, 60(sp)	! line 1388
	addi	sp, sp, 64	! line 1388
	jal	ra, o_param_z.2599	! line 1388
	subi	sp, sp, 64	! line 1388
	lw	tmp, 60(sp)	! line 1388
	mv	ra, tmp	! line 1388
	flw	f1, 48(sp)	! line 1388
	fsub	f0, f1, f0	! line 1388
	lw	s0, 4(sp)	! line 1390
	fsw	f0, 56(sp)	! line 1390
	mv	tmp, ra	! line 1390
	sw	tmp, 68(sp)	! line 1390
	addi	sp, sp, 72	! line 1390
	jal	ra, o_param_a.2587	! line 1390
	subi	sp, sp, 72	! line 1390
	lw	tmp, 68(sp)	! line 1390
	mv	ra, tmp	! line 1390
	flw	f1, 24(sp)	! line 1390
	fmul	f0, f0, f1	! line 1390
	lw	s0, 4(sp)	! line 1391
	fsw	f0, 64(sp)	! line 1391
	mv	tmp, ra	! line 1391
	sw	tmp, 76(sp)	! line 1391
	addi	sp, sp, 80	! line 1391
	jal	ra, o_param_b.2589	! line 1391
	subi	sp, sp, 80	! line 1391
	lw	tmp, 76(sp)	! line 1391
	mv	ra, tmp	! line 1391
	flw	f1, 40(sp)	! line 1391
	fmul	f0, f0, f1	! line 1391
	lw	s0, 4(sp)	! line 1392
	fsw	f0, 72(sp)	! line 1392
	mv	tmp, ra	! line 1392
	sw	tmp, 84(sp)	! line 1392
	addi	sp, sp, 88	! line 1392
	jal	ra, o_param_c.2591	! line 1392
	subi	sp, sp, 88	! line 1392
	lw	tmp, 84(sp)	! line 1392
	mv	ra, tmp	! line 1392
	flw	f1, 56(sp)	! line 1392
	fmul	f0, f0, f1	! line 1392
	lw	s0, 4(sp)	! line 1394
	fsw	f0, 80(sp)	! line 1394
	mv	tmp, ra	! line 1394
	sw	tmp, 92(sp)	! line 1394
	addi	sp, sp, 96	! line 1394
	jal	ra, o_isrot.2585	! line 1394
	subi	sp, sp, 96	! line 1394
	lw	tmp, 92(sp)	! line 1394
	mv	ra, tmp	! line 1394
	li	s1, 0	! line 1394
	bne	s0, s1, beq_else.9299	! line 1394-1402
	lw	s0, 0(sp)	! line 1395
	flw	f0, 64(sp)	! line 1395
	fsw	f0, 0(s0)	! line 1395
	flw	f0, 72(sp)	! line 1396
	fsw	f0, 8(s0)	! line 1396
	flw	f0, 80(sp)	! line 1397
	fsw	f0, 16(s0)	! line 1397
	jal	x0, beq_cont.9300	! line 1394-1402
beq_else.9299:
	lw	s0, 4(sp)	! line 1399
	mv	tmp, ra	! line 1399
	sw	tmp, 92(sp)	! line 1399
	addi	sp, sp, 96	! line 1399
	jal	ra, o_param_r3.2615	! line 1399
	subi	sp, sp, 96	! line 1399
	lw	tmp, 92(sp)	! line 1399
	mv	ra, tmp	! line 1399
	flw	f1, 40(sp)	! line 1399
	fmul	f0, f0, f1	! line 1399
	lw	s0, 4(sp)	! line 1399
	fsw	f0, 88(sp)	! line 1399
	mv	tmp, ra	! line 1399
	sw	tmp, 100(sp)	! line 1399
	addi	sp, sp, 104	! line 1399
	jal	ra, o_param_r2.2613	! line 1399
	subi	sp, sp, 104	! line 1399
	lw	tmp, 100(sp)	! line 1399
	mv	ra, tmp	! line 1399
	flw	f1, 56(sp)	! line 1399
	fmul	f0, f0, f1	! line 1399
	flw	f2, 88(sp)	! line 1399
	fadd	f0, f2, f0	! line 1399
	mv	tmp, ra	! line 1399
	sw	tmp, 100(sp)	! line 1399
	addi	sp, sp, 104	! line 1399
	jal	ra, min_caml_fhalf	! line 1399
	subi	sp, sp, 104	! line 1399
	lw	tmp, 100(sp)	! line 1399
	mv	ra, tmp	! line 1399
	flw	f1, 64(sp)	! line 1399
	fadd	f0, f0, f1	! line 1399
	lw	s0, 0(sp)	! line 1399
	fsw	f0, 0(s0)	! line 1399
	lw	s1, 4(sp)	! line 1400
	mv	tmp, ra	! line 1400
	mv	s0, s1	! line 1400
	sw	tmp, 100(sp)	! line 1400
	addi	sp, sp, 104	! line 1400
	jal	ra, o_param_r3.2615	! line 1400
	subi	sp, sp, 104	! line 1400
	lw	tmp, 100(sp)	! line 1400
	mv	ra, tmp	! line 1400
	flw	f1, 24(sp)	! line 1400
	fmul	f0, f0, f1	! line 1400
	lw	s0, 4(sp)	! line 1400
	fsw	f0, 96(sp)	! line 1400
	mv	tmp, ra	! line 1400
	sw	tmp, 108(sp)	! line 1400
	addi	sp, sp, 112	! line 1400
	jal	ra, o_param_r1.2611	! line 1400
	subi	sp, sp, 112	! line 1400
	lw	tmp, 108(sp)	! line 1400
	mv	ra, tmp	! line 1400
	flw	f1, 56(sp)	! line 1400
	fmul	f0, f0, f1	! line 1400
	flw	f1, 96(sp)	! line 1400
	fadd	f0, f1, f0	! line 1400
	mv	tmp, ra	! line 1400
	sw	tmp, 108(sp)	! line 1400
	addi	sp, sp, 112	! line 1400
	jal	ra, min_caml_fhalf	! line 1400
	subi	sp, sp, 112	! line 1400
	lw	tmp, 108(sp)	! line 1400
	mv	ra, tmp	! line 1400
	flw	f1, 72(sp)	! line 1400
	fadd	f0, f0, f1	! line 1400
	lw	s0, 0(sp)	! line 1400
	fsw	f0, 8(s0)	! line 1400
	lw	s1, 4(sp)	! line 1401
	mv	tmp, ra	! line 1401
	mv	s0, s1	! line 1401
	sw	tmp, 108(sp)	! line 1401
	addi	sp, sp, 112	! line 1401
	jal	ra, o_param_r2.2613	! line 1401
	subi	sp, sp, 112	! line 1401
	lw	tmp, 108(sp)	! line 1401
	mv	ra, tmp	! line 1401
	flw	f1, 24(sp)	! line 1401
	fmul	f0, f0, f1	! line 1401
	lw	s0, 4(sp)	! line 1401
	fsw	f0, 104(sp)	! line 1401
	mv	tmp, ra	! line 1401
	sw	tmp, 116(sp)	! line 1401
	addi	sp, sp, 120	! line 1401
	jal	ra, o_param_r1.2611	! line 1401
	subi	sp, sp, 120	! line 1401
	lw	tmp, 116(sp)	! line 1401
	mv	ra, tmp	! line 1401
	flw	f1, 40(sp)	! line 1401
	fmul	f0, f0, f1	! line 1401
	flw	f1, 104(sp)	! line 1401
	fadd	f0, f1, f0	! line 1401
	mv	tmp, ra	! line 1401
	sw	tmp, 116(sp)	! line 1401
	addi	sp, sp, 120	! line 1401
	jal	ra, min_caml_fhalf	! line 1401
	subi	sp, sp, 120	! line 1401
	lw	tmp, 116(sp)	! line 1401
	mv	ra, tmp	! line 1401
	flw	f1, 80(sp)	! line 1401
	fadd	f0, f0, f1	! line 1401
	lw	s0, 0(sp)	! line 1401
	fsw	f0, 16(s0)	! line 1401
beq_cont.9300:
	lw	s1, 4(sp)	! line 1403
	mv	tmp, ra	! line 1403
	mv	s0, s1	! line 1403
	sw	tmp, 116(sp)	! line 1403
	addi	sp, sp, 120	! line 1403
	jal	ra, o_isinvert.2583	! line 1403
	subi	sp, sp, 120	! line 1403
	lw	tmp, 116(sp)	! line 1403
	mv	s1, s0	! line 1403
	mv	ra, tmp	! line 1403
	lw	s0, 0(sp)	! line 1403
	jal	x0, 	vecunit_sgn.2552	! line 1403
get_nvector.2843:
	lw	s2, 12(t7)	! line 0
	lw	t0, 8(t7)	! line 0
	lw	t1, 4(t7)	! line 0
	sw	s2, 0(sp)	! line 1408
	sw	s0, 4(sp)	! line 1408
	sw	t1, 8(sp)	! line 1408
	sw	s1, 12(sp)	! line 1408
	sw	t0, 16(sp)	! line 1408
	mv	tmp, ra	! line 1408
	sw	tmp, 20(sp)	! line 1408
	addi	sp, sp, 24	! line 1408
	jal	ra, o_form.2579	! line 1408
	subi	sp, sp, 24	! line 1408
	lw	tmp, 20(sp)	! line 1408
	mv	ra, tmp	! line 1408
	li	s1, 1	! line 1409
	bne	s0, s1, beq_else.9301	! line 1409-1414
	lw	s0, 12(sp)	! line 1410
	lw	t7, 16(sp)	! line 1410
	lw	t6, 0(t7)	! line 1410
	jalr	x0, 0(t6)	! line 1410
beq_else.9301:
	li	s1, 2	! line 1411
	bne	s0, s1, beq_else.9302	! line 1411-1414
	lw	s0, 4(sp)	! line 1412
	lw	t7, 8(sp)	! line 1412
	lw	t6, 0(t7)	! line 1412
	jalr	x0, 0(t6)	! line 1412
beq_else.9302:
	lw	s0, 4(sp)	! line 1414
	lw	t7, 0(sp)	! line 1414
	lw	t6, 0(t7)	! line 1414
	jalr	x0, 0(t6)	! line 1414
utexture.2846:
	lw	s2, 12(t7)	! line 0
	lw	t0, 8(t7)	! line 0
	lw	t1, 4(t7)	! line 0
	sw	t1, 0(sp)	! line 1422
	sw	t0, 4(sp)	! line 1422
	sw	s1, 8(sp)	! line 1422
	sw	s2, 12(sp)	! line 1422
	sw	s0, 16(sp)	! line 1422
	mv	tmp, ra	! line 1422
	sw	tmp, 20(sp)	! line 1422
	addi	sp, sp, 24	! line 1422
	jal	ra, o_texturetype.2577	! line 1422
	subi	sp, sp, 24	! line 1422
	lw	tmp, 20(sp)	! line 1422
	mv	ra, tmp	! line 1422
	lw	s1, 16(sp)	! line 1424
	sw	s0, 20(sp)	! line 1424
	mv	tmp, ra	! line 1424
	mv	s0, s1	! line 1424
	sw	tmp, 28(sp)	! line 1424
	addi	sp, sp, 32	! line 1424
	jal	ra, o_color_red.2605	! line 1424
	subi	sp, sp, 32	! line 1424
	lw	tmp, 28(sp)	! line 1424
	mv	ra, tmp	! line 1424
	lw	s0, 12(sp)	! line 1424
	fsw	f0, 0(s0)	! line 1424
	lw	s1, 16(sp)	! line 1425
	mv	tmp, ra	! line 1425
	mv	s0, s1	! line 1425
	sw	tmp, 28(sp)	! line 1425
	addi	sp, sp, 32	! line 1425
	jal	ra, o_color_green.2607	! line 1425
	subi	sp, sp, 32	! line 1425
	lw	tmp, 28(sp)	! line 1425
	mv	ra, tmp	! line 1425
	lw	s0, 12(sp)	! line 1425
	fsw	f0, 8(s0)	! line 1425
	lw	s1, 16(sp)	! line 1426
	mv	tmp, ra	! line 1426
	mv	s0, s1	! line 1426
	sw	tmp, 28(sp)	! line 1426
	addi	sp, sp, 32	! line 1426
	jal	ra, o_color_blue.2609	! line 1426
	subi	sp, sp, 32	! line 1426
	lw	tmp, 28(sp)	! line 1426
	mv	ra, tmp	! line 1426
	lw	s0, 12(sp)	! line 1426
	fsw	f0, 16(s0)	! line 1426
	li	s1, 1	! line 1427
	lw	s2, 20(sp)	! line 1427-1491
	bne	s2, s1, beq_else.9303	! line 1427-1491
	lw	s1, 8(sp)	! line 1430
	flw	f0, 0(s1)	! line 1430
	lw	s2, 16(sp)	! line 1430
	fsw	f0, 24(sp)	! line 1430
	mv	tmp, ra	! line 1430
	mv	s0, s2	! line 1430
	sw	tmp, 36(sp)	! line 1430
	addi	sp, sp, 40	! line 1430
	jal	ra, o_param_x.2595	! line 1430
	subi	sp, sp, 40	! line 1430
	lw	tmp, 36(sp)	! line 1430
	mv	ra, tmp	! line 1430
	flw	f1, 24(sp)	! line 1430
	fsub	f0, f1, f0	! line 1430
	li	tmp, l.6572
	flw	f1, 0(tmp)	! line 1432
	fmul	f1, f1, f0	! line 1432
	fsw	f0, 32(sp)	! line 1432
	mv	tmp, ra	! line 1432
	fmv	f0, f1	! line 1432
	sw	tmp, 44(sp)	! line 1432
	addi	sp, sp, 48	! line 1432
	jal	ra, min_caml_floor	! line 1432
	subi	sp, sp, 48	! line 1432
	lw	tmp, 44(sp)	! line 1432
	mv	ra, tmp	! line 1432
	li	tmp, l.6573
	flw	f1, 0(tmp)	! line 1432
	fmul	f0, f0, f1	! line 1432
	flw	f1, 32(sp)	! line 1433
	fsub	f0, f1, f0	! line 1433
	li	tmp, l.6564
	flw	f1, 0(tmp)	! line 1433
	mv	tmp, ra	! line 1432-1433
	sw	tmp, 44(sp)	! line 1432-1433
	addi	sp, sp, 48	! line 1432-1433
	jal	ra, min_caml_fless	! line 1432-1433
	subi	sp, sp, 48	! line 1432-1433
	lw	tmp, 44(sp)	! line 1432-1433
	mv	ra, tmp	! line 1432-1433
	lw	s1, 8(sp)	! line 1435
	flw	f0, 16(s1)	! line 1435
	lw	s1, 16(sp)	! line 1435
	sw	s0, 40(sp)	! line 1435
	fsw	f0, 48(sp)	! line 1435
	mv	tmp, ra	! line 1435
	mv	s0, s1	! line 1435
	sw	tmp, 60(sp)	! line 1435
	addi	sp, sp, 64	! line 1435
	jal	ra, o_param_z.2599	! line 1435
	subi	sp, sp, 64	! line 1435
	lw	tmp, 60(sp)	! line 1435
	mv	ra, tmp	! line 1435
	flw	f1, 48(sp)	! line 1435
	fsub	f0, f1, f0	! line 1435
	li	tmp, l.6572
	flw	f1, 0(tmp)	! line 1437
	fmul	f1, f1, f0	! line 1437
	fsw	f0, 56(sp)	! line 1437
	mv	tmp, ra	! line 1437
	fmv	f0, f1	! line 1437
	sw	tmp, 68(sp)	! line 1437
	addi	sp, sp, 72	! line 1437
	jal	ra, min_caml_floor	! line 1437
	subi	sp, sp, 72	! line 1437
	lw	tmp, 68(sp)	! line 1437
	mv	ra, tmp	! line 1437
	li	tmp, l.6573
	flw	f1, 0(tmp)	! line 1437
	fmul	f0, f0, f1	! line 1437
	flw	f1, 56(sp)	! line 1438
	fsub	f0, f1, f0	! line 1438
	li	tmp, l.6564
	flw	f1, 0(tmp)	! line 1438
	mv	tmp, ra	! line 1437-1438
	sw	tmp, 68(sp)	! line 1437-1438
	addi	sp, sp, 72	! line 1437-1438
	jal	ra, min_caml_fless	! line 1437-1438
	subi	sp, sp, 72	! line 1437-1438
	lw	tmp, 68(sp)	! line 1437-1438
	mv	ra, tmp	! line 1437-1438
	li	s1, 0	! line 1441-1443
	lw	s2, 40(sp)	! line 1441-1443
	bne	s2, s1, beq_else.9305	! line 1441-1443
	bne	s0, s1, beq_else.9307	! line 1443
	li	tmp, l.6559
	flw	f0, 0(tmp)	! line 1443
	jal	x0, beq_cont.9308	! line 1443
beq_else.9307:
	li	tmp, l.6142
	flw	f0, 0(tmp)	! line 1443
beq_cont.9308:
	jal	x0, beq_cont.9306	! line 1441-1443
beq_else.9305:
	bne	s0, s1, beq_else.9309	! line 1442
	li	tmp, l.6142
	flw	f0, 0(tmp)	! line 1442
	jal	x0, beq_cont.9310	! line 1442
beq_else.9309:
	li	tmp, l.6559
	flw	f0, 0(tmp)	! line 1442
beq_cont.9310:
beq_cont.9306:
	lw	s0, 12(sp)	! line 1440-1443
	fsw	f0, 8(s0)	! line 1440-1443
	ret
beq_else.9303:
	li	s1, 2	! line 1445
	bne	s2, s1, beq_else.9312	! line 1445-1491
	lw	s1, 8(sp)	! line 1448
	flw	f0, 8(s1)	! line 1448
	li	tmp, l.6568
	flw	f1, 0(tmp)	! line 1448
	fmul	f0, f0, f1	! line 1448
	lw	t7, 4(sp)	! line 1448
	mv	tmp, ra	! line 1448
	sw	tmp, 68(sp)	! line 1448
	addi	sp, sp, 72	! line 1448
	lw	tmp, 0(t7)	! line 1448
	jalr	ra, 0(tmp)	! line 1448
	subi	sp, sp, 72	! line 1448
	lw	tmp, 68(sp)	! line 1448
	mv	ra, tmp	! line 1448
	mv	tmp, ra	! line 1448
	sw	tmp, 68(sp)	! line 1448
	addi	sp, sp, 72	! line 1448
	jal	ra, min_caml_fsqr	! line 1448
	subi	sp, sp, 72	! line 1448
	lw	tmp, 68(sp)	! line 1448
	mv	ra, tmp	! line 1448
	li	tmp, l.6559
	flw	f1, 0(tmp)	! line 1449
	fmul	f1, f1, f0	! line 1449
	lw	s0, 12(sp)	! line 1449
	fsw	f1, 0(s0)	! line 1449
	li	tmp, l.6559
	flw	f1, 0(tmp)	! line 1450
	li	tmp, l.6138
	flw	f2, 0(tmp)	! line 1450
	fsub	f0, f2, f0	! line 1450
	fmul	f0, f1, f0	! line 1450
	fsw	f0, 8(s0)	! line 1450
	ret
beq_else.9312:
	li	s1, 3	! line 1452
	bne	s2, s1, beq_else.9314	! line 1452-1491
	lw	s1, 8(sp)	! line 1455
	flw	f0, 0(s1)	! line 1455
	lw	s2, 16(sp)	! line 1455
	fsw	f0, 64(sp)	! line 1455
	mv	tmp, ra	! line 1455
	mv	s0, s2	! line 1455
	sw	tmp, 76(sp)	! line 1455
	addi	sp, sp, 80	! line 1455
	jal	ra, o_param_x.2595	! line 1455
	subi	sp, sp, 80	! line 1455
	lw	tmp, 76(sp)	! line 1455
	mv	ra, tmp	! line 1455
	flw	f1, 64(sp)	! line 1455
	fsub	f0, f1, f0	! line 1455
	lw	s0, 8(sp)	! line 1456
	flw	f1, 16(s0)	! line 1456
	lw	s0, 16(sp)	! line 1456
	fsw	f0, 72(sp)	! line 1456
	fsw	f1, 80(sp)	! line 1456
	mv	tmp, ra	! line 1456
	sw	tmp, 92(sp)	! line 1456
	addi	sp, sp, 96	! line 1456
	jal	ra, o_param_z.2599	! line 1456
	subi	sp, sp, 96	! line 1456
	lw	tmp, 92(sp)	! line 1456
	mv	ra, tmp	! line 1456
	flw	f1, 80(sp)	! line 1456
	fsub	f0, f1, f0	! line 1456
	flw	f1, 72(sp)	! line 1457
	fsw	f0, 88(sp)	! line 1457
	mv	tmp, ra	! line 1457
	fmv	f0, f1	! line 1457
	sw	tmp, 100(sp)	! line 1457
	addi	sp, sp, 104	! line 1457
	jal	ra, min_caml_fsqr	! line 1457
	subi	sp, sp, 104	! line 1457
	lw	tmp, 100(sp)	! line 1457
	mv	ra, tmp	! line 1457
	flw	f1, 88(sp)	! line 1457
	fsw	f0, 96(sp)	! line 1457
	mv	tmp, ra	! line 1457
	fmv	f0, f1	! line 1457
	sw	tmp, 108(sp)	! line 1457
	addi	sp, sp, 112	! line 1457
	jal	ra, min_caml_fsqr	! line 1457
	subi	sp, sp, 112	! line 1457
	lw	tmp, 108(sp)	! line 1457
	mv	ra, tmp	! line 1457
	flw	f1, 96(sp)	! line 1457
	fadd	f0, f1, f0	! line 1457
	mv	tmp, ra	! line 1457
	sw	tmp, 108(sp)	! line 1457
	addi	sp, sp, 112	! line 1457
	jal	ra, sqrt.2497	! line 1457
	subi	sp, sp, 112	! line 1457
	lw	tmp, 108(sp)	! line 1457
	mv	ra, tmp	! line 1457
	li	tmp, l.6564
	flw	f1, 0(tmp)	! line 1457
	fdiv	f0, f0, f1	! line 1457
	fsw	f0, 104(sp)	! line 1458
	mv	tmp, ra	! line 1458
	sw	tmp, 116(sp)	! line 1458
	addi	sp, sp, 120	! line 1458
	jal	ra, min_caml_floor	! line 1458
	subi	sp, sp, 120	! line 1458
	lw	tmp, 116(sp)	! line 1458
	mv	ra, tmp	! line 1458
	flw	f1, 104(sp)	! line 1458
	fsub	f0, f1, f0	! line 1458
	li	tmp, l.6556
	flw	f1, 0(tmp)	! line 1458
	fmul	f0, f0, f1	! line 1458
	lw	t7, 0(sp)	! line 1459
	mv	tmp, ra	! line 1459
	sw	tmp, 116(sp)	! line 1459
	addi	sp, sp, 120	! line 1459
	lw	tmp, 0(t7)	! line 1459
	jalr	ra, 0(tmp)	! line 1459
	subi	sp, sp, 120	! line 1459
	lw	tmp, 116(sp)	! line 1459
	mv	ra, tmp	! line 1459
	mv	tmp, ra	! line 1459
	sw	tmp, 116(sp)	! line 1459
	addi	sp, sp, 120	! line 1459
	jal	ra, min_caml_fsqr	! line 1459
	subi	sp, sp, 120	! line 1459
	lw	tmp, 116(sp)	! line 1459
	mv	ra, tmp	! line 1459
	li	tmp, l.6559
	flw	f1, 0(tmp)	! line 1460
	fmul	f1, f1, f0	! line 1460
	lw	s0, 12(sp)	! line 1460
	fsw	f1, 8(s0)	! line 1460
	li	tmp, l.6138
	flw	f1, 0(tmp)	! line 1461
	fsub	f0, f1, f0	! line 1461
	li	tmp, l.6559
	flw	f1, 0(tmp)	! line 1461
	fmul	f0, f0, f1	! line 1461
	fsw	f0, 16(s0)	! line 1461
	ret
beq_else.9314:
	li	s1, 4	! line 1463
	bne	s2, s1, beq_else.9316	! line 1463-1491
	lw	s1, 8(sp)	! line 1465
	flw	f0, 0(s1)	! line 1465
	lw	s2, 16(sp)	! line 1465
	fsw	f0, 112(sp)	! line 1465
	mv	tmp, ra	! line 1465
	mv	s0, s2	! line 1465
	sw	tmp, 124(sp)	! line 1465
	addi	sp, sp, 128	! line 1465
	jal	ra, o_param_x.2595	! line 1465
	subi	sp, sp, 128	! line 1465
	lw	tmp, 124(sp)	! line 1465
	mv	ra, tmp	! line 1465
	flw	f1, 112(sp)	! line 1465
	fsub	f0, f1, f0	! line 1465
	lw	s0, 16(sp)	! line 1465
	fsw	f0, 120(sp)	! line 1465
	mv	tmp, ra	! line 1465
	sw	tmp, 132(sp)	! line 1465
	addi	sp, sp, 136	! line 1465
	jal	ra, o_param_a.2587	! line 1465
	subi	sp, sp, 136	! line 1465
	lw	tmp, 132(sp)	! line 1465
	mv	ra, tmp	! line 1465
	mv	tmp, ra	! line 1465
	sw	tmp, 132(sp)	! line 1465
	addi	sp, sp, 136	! line 1465
	jal	ra, sqrt.2497	! line 1465
	subi	sp, sp, 136	! line 1465
	lw	tmp, 132(sp)	! line 1465
	mv	ra, tmp	! line 1465
	flw	f1, 120(sp)	! line 1465
	fmul	f0, f1, f0	! line 1465
	lw	s0, 8(sp)	! line 1466
	flw	f1, 16(s0)	! line 1466
	lw	s1, 16(sp)	! line 1466
	fsw	f0, 128(sp)	! line 1466
	fsw	f1, 136(sp)	! line 1466
	mv	tmp, ra	! line 1466
	mv	s0, s1	! line 1466
	sw	tmp, 148(sp)	! line 1466
	addi	sp, sp, 152	! line 1466
	jal	ra, o_param_z.2599	! line 1466
	subi	sp, sp, 152	! line 1466
	lw	tmp, 148(sp)	! line 1466
	mv	ra, tmp	! line 1466
	flw	f1, 136(sp)	! line 1466
	fsub	f0, f1, f0	! line 1466
	lw	s0, 16(sp)	! line 1466
	fsw	f0, 144(sp)	! line 1466
	mv	tmp, ra	! line 1466
	sw	tmp, 156(sp)	! line 1466
	addi	sp, sp, 160	! line 1466
	jal	ra, o_param_c.2591	! line 1466
	subi	sp, sp, 160	! line 1466
	lw	tmp, 156(sp)	! line 1466
	mv	ra, tmp	! line 1466
	mv	tmp, ra	! line 1466
	sw	tmp, 156(sp)	! line 1466
	addi	sp, sp, 160	! line 1466
	jal	ra, sqrt.2497	! line 1466
	subi	sp, sp, 160	! line 1466
	lw	tmp, 156(sp)	! line 1466
	mv	ra, tmp	! line 1466
	flw	f1, 144(sp)	! line 1466
	fmul	f0, f1, f0	! line 1466
	flw	f1, 128(sp)	! line 1467
	fsw	f0, 152(sp)	! line 1467
	mv	tmp, ra	! line 1467
	fmv	f0, f1	! line 1467
	sw	tmp, 164(sp)	! line 1467
	addi	sp, sp, 168	! line 1467
	jal	ra, min_caml_fsqr	! line 1467
	subi	sp, sp, 168	! line 1467
	lw	tmp, 164(sp)	! line 1467
	mv	ra, tmp	! line 1467
	flw	f1, 152(sp)	! line 1467
	fsw	f0, 160(sp)	! line 1467
	mv	tmp, ra	! line 1467
	fmv	f0, f1	! line 1467
	sw	tmp, 172(sp)	! line 1467
	addi	sp, sp, 176	! line 1467
	jal	ra, min_caml_fsqr	! line 1467
	subi	sp, sp, 176	! line 1467
	lw	tmp, 172(sp)	! line 1467
	mv	ra, tmp	! line 1467
	flw	f1, 160(sp)	! line 1467
	fadd	f0, f1, f0	! line 1467
	flw	f1, 128(sp)	! line 1469
	fsw	f0, 168(sp)	! line 1469
	mv	tmp, ra	! line 1469
	fmv	f0, f1	! line 1469
	sw	tmp, 180(sp)	! line 1469
	addi	sp, sp, 184	! line 1469
	jal	ra, min_caml_fabs	! line 1469
	subi	sp, sp, 184	! line 1469
	lw	tmp, 180(sp)	! line 1469
	mv	ra, tmp	! line 1469
	li	tmp, l.6553
	flw	f1, 0(tmp)	! line 1469
	mv	tmp, ra	! line 1469
	sw	tmp, 180(sp)	! line 1469
	addi	sp, sp, 184	! line 1469
	jal	ra, min_caml_fless	! line 1469
	subi	sp, sp, 184	! line 1469
	lw	tmp, 180(sp)	! line 1469
	mv	ra, tmp	! line 1469
	li	s1, 0	! line 1469-1474
	bne	s0, s1, beq_else.9317	! line 1469-1474
	flw	f0, 128(sp)	! line 1472
	flw	f1, 152(sp)	! line 1472
	fdiv	f0, f1, f0	! line 1472
	mv	tmp, ra	! line 1472
	sw	tmp, 180(sp)	! line 1472
	addi	sp, sp, 184	! line 1472
	jal	ra, min_caml_fabs	! line 1472
	subi	sp, sp, 184	! line 1472
	lw	tmp, 180(sp)	! line 1472
	mv	ra, tmp	! line 1472
	mv	tmp, ra	! line 1474
	sw	tmp, 180(sp)	! line 1474
	addi	sp, sp, 184	! line 1474
	jal	ra, atan.2495	! line 1474
	subi	sp, sp, 184	! line 1474
	lw	tmp, 180(sp)	! line 1474
	mv	ra, tmp	! line 1474
	li	tmp, l.6555
	flw	f1, 0(tmp)	! line 1474
	fmul	f0, f0, f1	! line 1474
	li	tmp, l.6556
	flw	f1, 0(tmp)	! line 1474
	fdiv	f0, f0, f1	! line 1474
	jal	x0, beq_cont.9318	! line 1469-1474
beq_else.9317:
	li	tmp, l.6554
	flw	f0, 0(tmp)	! line 1470
beq_cont.9318:
	fsw	f0, 176(sp)	! line 1476
	mv	tmp, ra	! line 1476
	sw	tmp, 188(sp)	! line 1476
	addi	sp, sp, 192	! line 1476
	jal	ra, min_caml_floor	! line 1476
	subi	sp, sp, 192	! line 1476
	lw	tmp, 188(sp)	! line 1476
	mv	ra, tmp	! line 1476
	flw	f1, 176(sp)	! line 1476
	fsub	f0, f1, f0	! line 1476
	lw	s0, 8(sp)	! line 1478
	flw	f1, 8(s0)	! line 1478
	lw	s0, 16(sp)	! line 1478
	fsw	f0, 184(sp)	! line 1478
	fsw	f1, 192(sp)	! line 1478
	mv	tmp, ra	! line 1478
	sw	tmp, 204(sp)	! line 1478
	addi	sp, sp, 208	! line 1478
	jal	ra, o_param_y.2597	! line 1478
	subi	sp, sp, 208	! line 1478
	lw	tmp, 204(sp)	! line 1478
	mv	ra, tmp	! line 1478
	flw	f1, 192(sp)	! line 1478
	fsub	f0, f1, f0	! line 1478
	lw	s0, 16(sp)	! line 1478
	fsw	f0, 200(sp)	! line 1478
	mv	tmp, ra	! line 1478
	sw	tmp, 212(sp)	! line 1478
	addi	sp, sp, 216	! line 1478
	jal	ra, o_param_b.2589	! line 1478
	subi	sp, sp, 216	! line 1478
	lw	tmp, 212(sp)	! line 1478
	mv	ra, tmp	! line 1478
	mv	tmp, ra	! line 1478
	sw	tmp, 212(sp)	! line 1478
	addi	sp, sp, 216	! line 1478
	jal	ra, sqrt.2497	! line 1478
	subi	sp, sp, 216	! line 1478
	lw	tmp, 212(sp)	! line 1478
	mv	ra, tmp	! line 1478
	flw	f1, 200(sp)	! line 1478
	fmul	f0, f1, f0	! line 1478
	flw	f1, 168(sp)	! line 1480
	fsw	f0, 208(sp)	! line 1480
	mv	tmp, ra	! line 1480
	fmv	f0, f1	! line 1480
	sw	tmp, 220(sp)	! line 1480
	addi	sp, sp, 224	! line 1480
	jal	ra, min_caml_fabs	! line 1480
	subi	sp, sp, 224	! line 1480
	lw	tmp, 220(sp)	! line 1480
	mv	ra, tmp	! line 1480
	li	tmp, l.6553
	flw	f1, 0(tmp)	! line 1480
	mv	tmp, ra	! line 1480
	sw	tmp, 220(sp)	! line 1480
	addi	sp, sp, 224	! line 1480
	jal	ra, min_caml_fless	! line 1480
	subi	sp, sp, 224	! line 1480
	lw	tmp, 220(sp)	! line 1480
	mv	ra, tmp	! line 1480
	li	s1, 0	! line 1480-1484
	bne	s0, s1, beq_else.9319	! line 1480-1484
	flw	f0, 168(sp)	! line 1483
	flw	f1, 208(sp)	! line 1483
	fdiv	f0, f1, f0	! line 1483
	mv	tmp, ra	! line 1483
	sw	tmp, 220(sp)	! line 1483
	addi	sp, sp, 224	! line 1483
	jal	ra, min_caml_fabs	! line 1483
	subi	sp, sp, 224	! line 1483
	lw	tmp, 220(sp)	! line 1483
	mv	ra, tmp	! line 1483
	mv	tmp, ra	! line 1484
	sw	tmp, 220(sp)	! line 1484
	addi	sp, sp, 224	! line 1484
	jal	ra, atan.2495	! line 1484
	subi	sp, sp, 224	! line 1484
	lw	tmp, 220(sp)	! line 1484
	mv	ra, tmp	! line 1484
	li	tmp, l.6555
	flw	f1, 0(tmp)	! line 1484
	fmul	f0, f0, f1	! line 1484
	li	tmp, l.6556
	flw	f1, 0(tmp)	! line 1484
	fdiv	f0, f0, f1	! line 1484
	jal	x0, beq_cont.9320	! line 1480-1484
beq_else.9319:
	li	tmp, l.6554
	flw	f0, 0(tmp)	! line 1481
beq_cont.9320:
	fsw	f0, 216(sp)	! line 1486
	mv	tmp, ra	! line 1486
	sw	tmp, 228(sp)	! line 1486
	addi	sp, sp, 232	! line 1486
	jal	ra, min_caml_floor	! line 1486
	subi	sp, sp, 232	! line 1486
	lw	tmp, 228(sp)	! line 1486
	mv	ra, tmp	! line 1486
	flw	f1, 216(sp)	! line 1486
	fsub	f0, f1, f0	! line 1486
	li	tmp, l.6558
	flw	f1, 0(tmp)	! line 1487
	li	tmp, l.6135
	flw	f2, 0(tmp)	! line 1487
	flw	f3, 184(sp)	! line 1487
	fsub	f2, f2, f3	! line 1487
	fsw	f0, 224(sp)	! line 1487
	fsw	f1, 232(sp)	! line 1487
	mv	tmp, ra	! line 1487
	fmv	f0, f2	! line 1487
	sw	tmp, 244(sp)	! line 1487
	addi	sp, sp, 248	! line 1487
	jal	ra, min_caml_fsqr	! line 1487
	subi	sp, sp, 248	! line 1487
	lw	tmp, 244(sp)	! line 1487
	mv	ra, tmp	! line 1487
	flw	f1, 232(sp)	! line 1487
	fsub	f0, f1, f0	! line 1487
	li	tmp, l.6135
	flw	f1, 0(tmp)	! line 1487
	flw	f2, 224(sp)	! line 1487
	fsub	f1, f1, f2	! line 1487
	fsw	f0, 240(sp)	! line 1487
	mv	tmp, ra	! line 1487
	fmv	f0, f1	! line 1487
	sw	tmp, 252(sp)	! line 1487
	addi	sp, sp, 256	! line 1487
	jal	ra, min_caml_fsqr	! line 1487
	subi	sp, sp, 256	! line 1487
	lw	tmp, 252(sp)	! line 1487
	mv	ra, tmp	! line 1487
	flw	f1, 240(sp)	! line 1487
	fsub	f0, f1, f0	! line 1487
	fsw	f0, 248(sp)	! line 1488
	mv	tmp, ra	! line 1488
	sw	tmp, 260(sp)	! line 1488
	addi	sp, sp, 264	! line 1488
	jal	ra, min_caml_fisneg	! line 1488
	subi	sp, sp, 264	! line 1488
	lw	tmp, 260(sp)	! line 1488
	mv	ra, tmp	! line 1488
	li	s1, 0	! line 1488
	bne	s0, s1, beq_else.9321	! line 1488
	flw	f0, 248(sp)	! line 1488
	jal	x0, beq_cont.9322	! line 1488
beq_else.9321:
	li	tmp, l.6142
	flw	f0, 0(tmp)	! line 1488
beq_cont.9322:
	li	tmp, l.6559
	flw	f1, 0(tmp)	! line 1489
	fmul	f0, f1, f0	! line 1489
	li	tmp, l.6560
	flw	f1, 0(tmp)	! line 1489
	fdiv	f0, f0, f1	! line 1489
	lw	s0, 12(sp)	! line 1489
	fsw	f0, 16(s0)	! line 1489
	ret
beq_else.9316:
	ret
add_light.2849:
	lw	s0, 8(t7)	! line 0
	lw	s1, 4(t7)	! line 0
	fsw	f2, 0(sp)	! line 1500
	fsw	f1, 8(sp)	! line 1500
	fsw	f0, 16(sp)	! line 1500
	sw	s0, 24(sp)	! line 1500
	sw	s1, 28(sp)	! line 1500
	mv	tmp, ra	! line 1500
	sw	tmp, 36(sp)	! line 1500
	addi	sp, sp, 40	! line 1500
	jal	ra, min_caml_fispos	! line 1500
	subi	sp, sp, 40	! line 1500
	lw	tmp, 36(sp)	! line 1500
	mv	ra, tmp	! line 1500
	li	s1, 0	! line 1500-1502
	bne	s0, s1, beq_else.9325	! line 1500-1502
	jal	x0, beq_cont.9326	! line 1500-1502
beq_else.9325:
	flw	f0, 16(sp)	! line 1501
	lw	s0, 28(sp)	! line 1501
	lw	s1, 24(sp)	! line 1501
	mv	tmp, ra	! line 1501
	sw	tmp, 36(sp)	! line 1501
	addi	sp, sp, 40	! line 1501
	jal	ra, vecaccum.2563	! line 1501
	subi	sp, sp, 40	! line 1501
	lw	tmp, 36(sp)	! line 1501
	mv	ra, tmp	! line 1501
beq_cont.9326:
	flw	f0, 8(sp)	! line 1505
	mv	tmp, ra	! line 1505
	sw	tmp, 36(sp)	! line 1505
	addi	sp, sp, 40	! line 1505
	jal	ra, min_caml_fispos	! line 1505
	subi	sp, sp, 40	! line 1505
	lw	tmp, 36(sp)	! line 1505
	mv	ra, tmp	! line 1505
	li	s1, 0	! line 1505-1510
	bne	s0, s1, beq_else.9327	! line 1505-1510
	ret
beq_else.9327:
	flw	f0, 8(sp)	! line 1506
	mv	tmp, ra	! line 1506
	sw	tmp, 36(sp)	! line 1506
	addi	sp, sp, 40	! line 1506
	jal	ra, min_caml_fsqr	! line 1506
	subi	sp, sp, 40	! line 1506
	lw	tmp, 36(sp)	! line 1506
	mv	ra, tmp	! line 1506
	mv	tmp, ra	! line 1506
	sw	tmp, 36(sp)	! line 1506
	addi	sp, sp, 40	! line 1506
	jal	ra, min_caml_fsqr	! line 1506
	subi	sp, sp, 40	! line 1506
	lw	tmp, 36(sp)	! line 1506
	mv	ra, tmp	! line 1506
	flw	f1, 0(sp)	! line 1506
	fmul	f0, f0, f1	! line 1506
	lw	s0, 28(sp)	! line 1507
	flw	f1, 0(s0)	! line 1507
	fadd	f1, f1, f0	! line 1507
	fsw	f1, 0(s0)	! line 1507
	flw	f1, 8(s0)	! line 1508
	fadd	f1, f1, f0	! line 1508
	fsw	f1, 8(s0)	! line 1508
	flw	f1, 16(s0)	! line 1509
	fadd	f0, f1, f0	! line 1509
	fsw	f0, 16(s0)	! line 1509
	ret
trace_reflections.2853:
	lw	s2, 32(t7)	! line 0
	lw	t0, 28(t7)	! line 0
	lw	t1, 24(t7)	! line 0
	lw	t2, 20(t7)	! line 0
	lw	t3, 16(t7)	! line 0
	lw	t4, 12(t7)	! line 0
	lw	t5, 8(t7)	! line 0
	lw	t6, 4(t7)	! line 0
	sw	t7, 0(sp)	! line 1516
	li	t7, 0	! line 1516
	blt	s0, t7, bge_else.9330	! line 1516-1536
	slli	t7, s0, 2	! line 1517
	sw	s0, 4(sp)	! line 1517
	add	s0, t0, t7	! line 1517
	add	t0, t0, t7	! line 1517
	fsw	f1, 8(sp)	! line 1518
	sw	t6, 16(sp)	! line 1518
	sw	s1, 20(sp)	! line 1518
	fsw	f0, 24(sp)	! line 1518
	sw	t2, 32(sp)	! line 1518
	sw	s2, 36(sp)	! line 1518
	sw	t1, 40(sp)	! line 1518
	sw	s0, 44(sp)	! line 1518
	sw	t4, 48(sp)	! line 1518
	sw	t5, 52(sp)	! line 1518
	sw	t3, 56(sp)	! line 1518
	mv	tmp, ra	! line 1518
	sw	tmp, 60(sp)	! line 1518
	addi	sp, sp, 64	! line 1518
	jal	ra, r_dvec.2644	! line 1518
	subi	sp, sp, 64	! line 1518
	lw	tmp, 60(sp)	! line 1518
	mv	ra, tmp	! line 1518
	lw	t7, 56(sp)	! line 1521
	sw	s0, 60(sp)	! line 1521
	mv	tmp, ra	! line 1521
	sw	tmp, 68(sp)	! line 1521
	addi	sp, sp, 72	! line 1521
	lw	tmp, 0(t7)	! line 1521
	jalr	ra, 0(tmp)	! line 1521
	subi	sp, sp, 72	! line 1521
	lw	tmp, 68(sp)	! line 1521
	mv	ra, tmp	! line 1521
	li	s1, 0	! line 1521-1534
	bne	s0, s1, beq_else.9331	! line 1521-1534
	jal	x0, beq_cont.9332	! line 1521-1534
beq_else.9331:
	lw	s0, 52(sp)	! line 1522
	lw	s0, 0(s0)	! line 1522
	slli	s0, s0, 2	! line 1522
	lw	s1, 48(sp)	! line 1522
	lw	s1, 0(s1)	! line 1522
	add	s0, s0, s1	! line 1522
	lw	s1, 44(sp)	! line 1523
	sw	s0, 64(sp)	! line 1523
	mv	tmp, ra	! line 1523
	mv	s0, s1	! line 1523
	sw	tmp, 68(sp)	! line 1523
	addi	sp, sp, 72	! line 1523
	jal	ra, r_surface_id.2642	! line 1523
	subi	sp, sp, 72	! line 1523
	lw	tmp, 68(sp)	! line 1523
	mv	ra, tmp	! line 1523
	lw	s1, 64(sp)	! line 1523-1533
	bne	s1, s0, beq_else.9333	! line 1523-1533
	li	s0, 0	! line 1525
	lw	s1, 40(sp)	! line 1525
	lw	s1, 0(s1)	! line 1525
	lw	t7, 36(sp)	! line 1525
	mv	tmp, ra	! line 1525
	sw	tmp, 68(sp)	! line 1525
	addi	sp, sp, 72	! line 1525
	lw	tmp, 0(t7)	! line 1525
	jalr	ra, 0(tmp)	! line 1525
	subi	sp, sp, 72	! line 1525
	lw	tmp, 68(sp)	! line 1525
	mv	ra, tmp	! line 1525
	li	s1, 0	! line 1525-1532
	bne	s0, s1, beq_else.9335	! line 1525-1532
	lw	s0, 60(sp)	! line 1527
	mv	tmp, ra	! line 1527
	sw	tmp, 68(sp)	! line 1527
	addi	sp, sp, 72	! line 1527
	jal	ra, d_vec.2638	! line 1527
	subi	sp, sp, 72	! line 1527
	lw	tmp, 68(sp)	! line 1527
	mv	s1, s0	! line 1527
	mv	ra, tmp	! line 1527
	lw	s0, 32(sp)	! line 1527
	mv	tmp, ra	! line 1527
	sw	tmp, 68(sp)	! line 1527
	addi	sp, sp, 72	! line 1527
	jal	ra, veciprod.2555	! line 1527
	subi	sp, sp, 72	! line 1527
	lw	tmp, 68(sp)	! line 1527
	mv	ra, tmp	! line 1527
	lw	s0, 44(sp)	! line 1528
	fsw	f0, 72(sp)	! line 1528
	mv	tmp, ra	! line 1528
	sw	tmp, 84(sp)	! line 1528
	addi	sp, sp, 88	! line 1528
	jal	ra, r_bright.2646	! line 1528
	subi	sp, sp, 88	! line 1528
	lw	tmp, 84(sp)	! line 1528
	mv	ra, tmp	! line 1528
	flw	f1, 24(sp)	! line 1529
	fmul	f2, f1, f0	! line 1529
	flw	f3, 72(sp)	! line 1529
	fmul	f2, f2, f3	! line 1529
	lw	s0, 60(sp)	! line 1530
	fsw	f2, 80(sp)	! line 1530
	fsw	f0, 88(sp)	! line 1530
	mv	tmp, ra	! line 1530
	sw	tmp, 100(sp)	! line 1530
	addi	sp, sp, 104	! line 1530
	jal	ra, d_vec.2638	! line 1530
	subi	sp, sp, 104	! line 1530
	lw	tmp, 100(sp)	! line 1530
	mv	s1, s0	! line 1530
	mv	ra, tmp	! line 1530
	lw	s0, 20(sp)	! line 1530
	mv	tmp, ra	! line 1530
	sw	tmp, 100(sp)	! line 1530
	addi	sp, sp, 104	! line 1530
	jal	ra, veciprod.2555	! line 1530
	subi	sp, sp, 104	! line 1530
	lw	tmp, 100(sp)	! line 1530
	mv	ra, tmp	! line 1530
	flw	f1, 88(sp)	! line 1530
	fmul	f1, f0, f1	! line 1530
	flw	f0, 80(sp)	! line 1531
	flw	f2, 8(sp)	! line 1531
	lw	t7, 16(sp)	! line 1531
	mv	tmp, ra	! line 1531
	sw	tmp, 100(sp)	! line 1531
	addi	sp, sp, 104	! line 1531
	lw	tmp, 0(t7)	! line 1531
	jalr	ra, 0(tmp)	! line 1531
	subi	sp, sp, 104	! line 1531
	lw	tmp, 100(sp)	! line 1531
	mv	ra, tmp	! line 1531
	jal	x0, beq_cont.9336	! line 1525-1532
beq_else.9335:
beq_cont.9336:
	jal	x0, beq_cont.9334	! line 1523-1533
beq_else.9333:
beq_cont.9334:
beq_cont.9332:
	lw	s0, 4(sp)	! line 1535
	subi	s0, s0, 1	! line 1535
	flw	f0, 24(sp)	! line 1535
	flw	f1, 8(sp)	! line 1535
	lw	s1, 20(sp)	! line 1535
	lw	t7, 0(sp)	! line 1535
	lw	t6, 0(t7)	! line 1535
	jalr	x0, 0(t6)	! line 1535
bge_else.9330:
	ret
trace_ray.2858:
	lw	t0, 80(t7)	! line 0
	lw	t1, 76(t7)	! line 0
	lw	t2, 72(t7)	! line 0
	lw	t3, 68(t7)	! line 0
	lw	t4, 64(t7)	! line 0
	lw	t5, 60(t7)	! line 0
	lw	t6, 56(t7)	! line 0
	sw	t2, 0(sp)	! line 0
	lw	t2, 52(t7)	! line 0
	sw	t1, 4(sp)	! line 0
	lw	t1, 48(t7)	! line 0
	sw	t6, 8(sp)	! line 0
	lw	t6, 44(t7)	! line 0
	sw	t5, 12(sp)	! line 0
	lw	t5, 40(t7)	! line 0
	sw	t1, 16(sp)	! line 0
	lw	t1, 36(t7)	! line 0
	sw	t1, 20(sp)	! line 0
	lw	t1, 32(t7)	! line 0
	sw	t5, 24(sp)	! line 0
	lw	t5, 28(t7)	! line 0
	sw	t3, 28(sp)	! line 0
	lw	t3, 24(t7)	! line 0
	sw	t3, 32(sp)	! line 0
	lw	t3, 20(t7)	! line 0
	sw	t0, 36(sp)	! line 0
	lw	t0, 16(t7)	! line 0
	sw	t3, 40(sp)	! line 0
	lw	t3, 12(t7)	! line 0
	sw	t4, 44(sp)	! line 0
	lw	t4, 8(t7)	! line 0
	sw	t7, 48(sp)	! line 0
	lw	t7, 4(t7)	! line 0
	sw	t7, 52(sp)	! line 1542
	li	t7, 4	! line 1542
	blt	t7, s0, bge_else.9339	! line 1542-1623
	fsw	f1, 56(sp)	! line 1543
	sw	s2, 64(sp)	! line 1543
	sw	t3, 68(sp)	! line 1543
	sw	t6, 72(sp)	! line 1543
	sw	t0, 76(sp)	! line 1543
	sw	t2, 80(sp)	! line 1543
	sw	t4, 84(sp)	! line 1543
	fsw	f0, 88(sp)	! line 1543
	sw	t1, 96(sp)	! line 1543
	sw	s0, 100(sp)	! line 1543
	sw	s1, 104(sp)	! line 1543
	sw	t5, 108(sp)	! line 1543
	mv	tmp, ra	! line 1543
	mv	s0, s2	! line 1543
	sw	tmp, 116(sp)	! line 1543
	addi	sp, sp, 120	! line 1543
	jal	ra, p_surface_ids.2623	! line 1543
	subi	sp, sp, 120	! line 1543
	lw	tmp, 116(sp)	! line 1543
	mv	ra, tmp	! line 1543
	lw	s1, 104(sp)	! line 1544
	lw	t7, 108(sp)	! line 1544
	sw	s0, 112(sp)	! line 1544
	mv	tmp, ra	! line 1544
	mv	s0, s1	! line 1544
	sw	tmp, 116(sp)	! line 1544
	addi	sp, sp, 120	! line 1544
	lw	tmp, 0(t7)	! line 1544
	jalr	ra, 0(tmp)	! line 1544
	subi	sp, sp, 120	! line 1544
	lw	tmp, 116(sp)	! line 1544
	mv	ra, tmp	! line 1544
	li	s1, 0	! line 1544-1622
	bne	s0, s1, beq_else.9340	! line 1544-1622
	li	s0, -1	! line 1607
	lw	s0, 100(sp)	! line 1607
	slli	s1, s0, 2	! line 1607
	lw	s2, 112(sp)	! line 1607
	add	x0, s2, s1	! line 1607
	add	s1, s2, s1	! line 1607
	li	s1, 0	! line 1609
	bne	s0, s1, beq_else.9341	! line 1609-1621
	ret
beq_else.9341:
	lw	s0, 104(sp)	! line 1610
	lw	s1, 96(sp)	! line 1610
	mv	tmp, ra	! line 1610
	sw	tmp, 116(sp)	! line 1610
	addi	sp, sp, 120	! line 1610
	jal	ra, veciprod.2555	! line 1610
	subi	sp, sp, 120	! line 1610
	lw	tmp, 116(sp)	! line 1610
	mv	ra, tmp	! line 1610
	mv	tmp, ra	! line 1610
	sw	tmp, 116(sp)	! line 1610
	addi	sp, sp, 120	! line 1610
	jal	ra, min_caml_fneg	! line 1610
	subi	sp, sp, 120	! line 1610
	lw	tmp, 116(sp)	! line 1610
	mv	ra, tmp	! line 1610
	fsw	f0, 120(sp)	! line 1612
	mv	tmp, ra	! line 1612
	sw	tmp, 132(sp)	! line 1612
	addi	sp, sp, 136	! line 1612
	jal	ra, min_caml_fispos	! line 1612
	subi	sp, sp, 136	! line 1612
	lw	tmp, 132(sp)	! line 1612
	mv	ra, tmp	! line 1612
	li	s1, 0	! line 1612-1620
	bne	s0, s1, beq_else.9344	! line 1612-1620
	ret
beq_else.9344:
	flw	f0, 120(sp)	! line 1615
	mv	tmp, ra	! line 1615
	sw	tmp, 132(sp)	! line 1615
	addi	sp, sp, 136	! line 1615
	jal	ra, min_caml_fsqr	! line 1615
	subi	sp, sp, 136	! line 1615
	lw	tmp, 132(sp)	! line 1615
	mv	ra, tmp	! line 1615
	flw	f1, 120(sp)	! line 1615
	fmul	f0, f0, f1	! line 1615
	flw	f1, 88(sp)	! line 1615
	fmul	f0, f0, f1	! line 1615
	lw	s0, 84(sp)	! line 1615
	flw	f1, 0(s0)	! line 1615
	fmul	f0, f0, f1	! line 1615
	lw	s0, 80(sp)	! line 1616
	flw	f1, 0(s0)	! line 1616
	fadd	f1, f1, f0	! line 1616
	fsw	f1, 0(s0)	! line 1616
	flw	f1, 8(s0)	! line 1617
	fadd	f1, f1, f0	! line 1617
	fsw	f1, 8(s0)	! line 1617
	flw	f1, 16(s0)	! line 1618
	fadd	f0, f1, f0	! line 1618
	fsw	f0, 16(s0)	! line 1618
	ret
beq_else.9340:
	lw	s0, 76(sp)	! line 1546
	lw	s0, 0(s0)	! line 1546
	slli	s1, s0, 2	! line 1547
	lw	s2, 72(sp)	! line 1547
	add	t0, s2, s1	! line 1547
	add	s1, s2, s1	! line 1547
	sw	s0, 128(sp)	! line 1548
	sw	t0, 132(sp)	! line 1548
	mv	tmp, ra	! line 1548
	mv	s0, t0	! line 1548
	sw	tmp, 140(sp)	! line 1548
	addi	sp, sp, 144	! line 1548
	jal	ra, o_reflectiontype.2581	! line 1548
	subi	sp, sp, 144	! line 1548
	lw	tmp, 140(sp)	! line 1548
	mv	ra, tmp	! line 1548
	lw	s1, 132(sp)	! line 1549
	sw	s0, 136(sp)	! line 1549
	mv	tmp, ra	! line 1549
	mv	s0, s1	! line 1549
	sw	tmp, 140(sp)	! line 1549
	addi	sp, sp, 144	! line 1549
	jal	ra, o_diffuse.2601	! line 1549
	subi	sp, sp, 144	! line 1549
	lw	tmp, 140(sp)	! line 1549
	mv	ra, tmp	! line 1549
	flw	f1, 88(sp)	! line 1549
	fmul	f0, f0, f1	! line 1549
	lw	s0, 132(sp)	! line 1551
	lw	s1, 104(sp)	! line 1551
	lw	t7, 68(sp)	! line 1551
	fsw	f0, 144(sp)	! line 1551
	mv	tmp, ra	! line 1551
	sw	tmp, 156(sp)	! line 1551
	addi	sp, sp, 160	! line 1551
	lw	tmp, 0(t7)	! line 1551
	jalr	ra, 0(tmp)	! line 1551
	subi	sp, sp, 160	! line 1551
	lw	tmp, 156(sp)	! line 1551
	mv	ra, tmp	! line 1551
	lw	s0, 44(sp)	! line 1552
	lw	s1, 40(sp)	! line 1552
	mv	tmp, ra	! line 1552
	sw	tmp, 156(sp)	! line 1552
	addi	sp, sp, 160	! line 1552
	jal	ra, veccpy.2549	! line 1552
	subi	sp, sp, 160	! line 1552
	lw	tmp, 156(sp)	! line 1552
	mv	ra, tmp	! line 1552
	lw	s0, 132(sp)	! line 1553
	lw	s1, 40(sp)	! line 1553
	lw	t7, 36(sp)	! line 1553
	mv	tmp, ra	! line 1553
	sw	tmp, 156(sp)	! line 1553
	addi	sp, sp, 160	! line 1553
	lw	tmp, 0(t7)	! line 1553
	jalr	ra, 0(tmp)	! line 1553
	subi	sp, sp, 160	! line 1553
	lw	tmp, 156(sp)	! line 1553
	mv	ra, tmp	! line 1553
	lw	s0, 128(sp)	! line 1556
	slli	s0, s0, 2	! line 1556
	lw	s1, 32(sp)	! line 1556
	lw	s1, 0(s1)	! line 1556
	add	s0, s0, s1	! line 1556
	lw	s0, 100(sp)	! line 1556
	slli	s1, s0, 2	! line 1556
	lw	s2, 112(sp)	! line 1556
	add	x0, s2, s1	! line 1556
	add	s1, s2, s1	! line 1556
	lw	s1, 64(sp)	! line 1557
	mv	tmp, ra	! line 1557
	mv	s0, s1	! line 1557
	sw	tmp, 156(sp)	! line 1557
	addi	sp, sp, 160	! line 1557
	jal	ra, p_intersection_points.2621	! line 1557
	subi	sp, sp, 160	! line 1557
	lw	tmp, 156(sp)	! line 1557
	mv	ra, tmp	! line 1557
	lw	s1, 100(sp)	! line 1558
	slli	s2, s1, 2	! line 1558
	add	t0, s0, s2	! line 1558
	add	s0, s0, s2	! line 1558
	lw	s0, 40(sp)	! line 1558
	mv	tmp, ra	! line 1558
	mv	s1, s0	! line 1558
	mv	s0, t0	! line 1558
	sw	tmp, 156(sp)	! line 1558
	addi	sp, sp, 160	! line 1558
	jal	ra, veccpy.2549	! line 1558
	subi	sp, sp, 160	! line 1558
	lw	tmp, 156(sp)	! line 1558
	mv	ra, tmp	! line 1558
	lw	s0, 64(sp)	! line 1561
	mv	tmp, ra	! line 1561
	sw	tmp, 156(sp)	! line 1561
	addi	sp, sp, 160	! line 1561
	jal	ra, p_calc_diffuse.2625	! line 1561
	subi	sp, sp, 160	! line 1561
	lw	tmp, 156(sp)	! line 1561
	mv	ra, tmp	! line 1561
	lw	s1, 132(sp)	! line 1562
	sw	s0, 152(sp)	! line 1562
	mv	tmp, ra	! line 1562
	mv	s0, s1	! line 1562
	sw	tmp, 156(sp)	! line 1562
	addi	sp, sp, 160	! line 1562
	jal	ra, o_diffuse.2601	! line 1562
	subi	sp, sp, 160	! line 1562
	lw	tmp, 156(sp)	! line 1562
	mv	ra, tmp	! line 1562
	li	tmp, l.6135
	flw	f1, 0(tmp)	! line 1562
	mv	tmp, ra	! line 1562
	sw	tmp, 156(sp)	! line 1562
	addi	sp, sp, 160	! line 1562
	jal	ra, min_caml_fless	! line 1562
	subi	sp, sp, 160	! line 1562
	lw	tmp, 156(sp)	! line 1562
	mv	ra, tmp	! line 1562
	li	s1, 0	! line 1562-1571
	bne	s0, s1, beq_else.9348	! line 1562-1571
	li	s0, 1	! line 1565
	lw	s0, 100(sp)	! line 1565
	slli	s1, s0, 2	! line 1565
	lw	s2, 152(sp)	! line 1565
	add	x0, s2, s1	! line 1565
	add	s1, s2, s1	! line 1565
	lw	s1, 64(sp)	! line 1566
	mv	tmp, ra	! line 1566
	mv	s0, s1	! line 1566
	sw	tmp, 156(sp)	! line 1566
	addi	sp, sp, 160	! line 1566
	jal	ra, p_energy.2627	! line 1566
	subi	sp, sp, 160	! line 1566
	lw	tmp, 156(sp)	! line 1566
	mv	ra, tmp	! line 1566
	lw	s1, 100(sp)	! line 1567
	slli	s2, s1, 2	! line 1567
	add	t0, s0, s2	! line 1567
	add	s2, s0, s2	! line 1567
	lw	s2, 28(sp)	! line 1567
	sw	s0, 156(sp)	! line 1567
	mv	tmp, ra	! line 1567
	mv	s1, s2	! line 1567
	mv	s0, t0	! line 1567
	sw	tmp, 164(sp)	! line 1567
	addi	sp, sp, 168	! line 1567
	jal	ra, veccpy.2549	! line 1567
	subi	sp, sp, 168	! line 1567
	lw	tmp, 164(sp)	! line 1567
	mv	ra, tmp	! line 1567
	lw	s0, 100(sp)	! line 1568
	slli	s1, s0, 2	! line 1568
	lw	s2, 156(sp)	! line 1568
	add	t0, s2, s1	! line 1568
	add	s1, s2, s1	! line 1568
	li	tmp, l.6595
	flw	f0, 0(tmp)	! line 1568
	flw	f1, 144(sp)	! line 1568
	fmul	f0, f0, f1	! line 1568
	mv	tmp, ra	! line 1568
	mv	s0, t0	! line 1568
	sw	tmp, 164(sp)	! line 1568
	addi	sp, sp, 168	! line 1568
	jal	ra, vecscale.2570	! line 1568
	subi	sp, sp, 168	! line 1568
	lw	tmp, 164(sp)	! line 1568
	mv	ra, tmp	! line 1568
	lw	s0, 64(sp)	! line 1569
	mv	tmp, ra	! line 1569
	sw	tmp, 164(sp)	! line 1569
	addi	sp, sp, 168	! line 1569
	jal	ra, p_nvectors.2636	! line 1569
	subi	sp, sp, 168	! line 1569
	lw	tmp, 164(sp)	! line 1569
	mv	ra, tmp	! line 1569
	lw	s1, 100(sp)	! line 1570
	slli	s2, s1, 2	! line 1570
	add	t0, s0, s2	! line 1570
	add	s0, s0, s2	! line 1570
	lw	s0, 24(sp)	! line 1570
	mv	tmp, ra	! line 1570
	mv	s1, s0	! line 1570
	mv	s0, t0	! line 1570
	sw	tmp, 164(sp)	! line 1570
	addi	sp, sp, 168	! line 1570
	jal	ra, veccpy.2549	! line 1570
	subi	sp, sp, 168	! line 1570
	lw	tmp, 164(sp)	! line 1570
	mv	ra, tmp	! line 1570
	jal	x0, beq_cont.9349	! line 1562-1571
beq_else.9348:
	lw	s0, 100(sp)	! line 1563
	slli	s2, s0, 2	! line 1563
	lw	t0, 152(sp)	! line 1563
	add	s2, t0, s2	! line 1563
	sw	s1, 0(s2)	! line 1563
beq_cont.9349:
	li	tmp, l.6597
	flw	f0, 0(tmp)	! line 1573
	lw	s0, 104(sp)	! line 1573
	lw	s1, 24(sp)	! line 1573
	fsw	f0, 160(sp)	! line 1573
	mv	tmp, ra	! line 1573
	sw	tmp, 172(sp)	! line 1573
	addi	sp, sp, 176	! line 1573
	jal	ra, veciprod.2555	! line 1573
	subi	sp, sp, 176	! line 1573
	lw	tmp, 172(sp)	! line 1573
	mv	ra, tmp	! line 1573
	flw	f1, 160(sp)	! line 1573
	fmul	f0, f1, f0	! line 1573
	lw	s0, 104(sp)	! line 1575
	lw	s1, 24(sp)	! line 1575
	mv	tmp, ra	! line 1575
	sw	tmp, 172(sp)	! line 1575
	addi	sp, sp, 176	! line 1575
	jal	ra, vecaccum.2563	! line 1575
	subi	sp, sp, 176	! line 1575
	lw	tmp, 172(sp)	! line 1575
	mv	ra, tmp	! line 1575
	lw	s0, 132(sp)	! line 1577
	mv	tmp, ra	! line 1577
	sw	tmp, 172(sp)	! line 1577
	addi	sp, sp, 176	! line 1577
	jal	ra, o_hilight.2603	! line 1577
	subi	sp, sp, 176	! line 1577
	lw	tmp, 172(sp)	! line 1577
	mv	ra, tmp	! line 1577
	flw	f1, 88(sp)	! line 1577
	fmul	f0, f0, f1	! line 1577
	li	s0, 0	! line 1580
	lw	s1, 16(sp)	! line 1580
	lw	s1, 0(s1)	! line 1580
	lw	t7, 12(sp)	! line 1580
	fsw	f0, 168(sp)	! line 1580
	mv	tmp, ra	! line 1580
	sw	tmp, 180(sp)	! line 1580
	addi	sp, sp, 184	! line 1580
	lw	tmp, 0(t7)	! line 1580
	jalr	ra, 0(tmp)	! line 1580
	subi	sp, sp, 184	! line 1580
	lw	tmp, 180(sp)	! line 1580
	mv	ra, tmp	! line 1580
	li	s1, 0	! line 1580-1584
	bne	s0, s1, beq_else.9350	! line 1580-1584
	lw	s0, 24(sp)	! line 1581
	lw	s1, 96(sp)	! line 1581
	mv	tmp, ra	! line 1581
	sw	tmp, 180(sp)	! line 1581
	addi	sp, sp, 184	! line 1581
	jal	ra, veciprod.2555	! line 1581
	subi	sp, sp, 184	! line 1581
	lw	tmp, 180(sp)	! line 1581
	mv	ra, tmp	! line 1581
	mv	tmp, ra	! line 1581
	sw	tmp, 180(sp)	! line 1581
	addi	sp, sp, 184	! line 1581
	jal	ra, min_caml_fneg	! line 1581
	subi	sp, sp, 184	! line 1581
	lw	tmp, 180(sp)	! line 1581
	mv	ra, tmp	! line 1581
	flw	f1, 144(sp)	! line 1581
	fmul	f0, f0, f1	! line 1581
	lw	s0, 104(sp)	! line 1582
	lw	s1, 96(sp)	! line 1582
	fsw	f0, 176(sp)	! line 1582
	mv	tmp, ra	! line 1582
	sw	tmp, 188(sp)	! line 1582
	addi	sp, sp, 192	! line 1582
	jal	ra, veciprod.2555	! line 1582
	subi	sp, sp, 192	! line 1582
	lw	tmp, 188(sp)	! line 1582
	mv	ra, tmp	! line 1582
	mv	tmp, ra	! line 1582
	sw	tmp, 188(sp)	! line 1582
	addi	sp, sp, 192	! line 1582
	jal	ra, min_caml_fneg	! line 1582
	subi	sp, sp, 192	! line 1582
	lw	tmp, 188(sp)	! line 1582
	fmv	f1, f0	! line 1582
	mv	ra, tmp	! line 1582
	flw	f0, 176(sp)	! line 1583
	flw	f2, 168(sp)	! line 1583
	lw	t7, 52(sp)	! line 1583
	mv	tmp, ra	! line 1583
	sw	tmp, 188(sp)	! line 1583
	addi	sp, sp, 192	! line 1583
	lw	tmp, 0(t7)	! line 1583
	jalr	ra, 0(tmp)	! line 1583
	subi	sp, sp, 192	! line 1583
	lw	tmp, 188(sp)	! line 1583
	mv	ra, tmp	! line 1583
	jal	x0, beq_cont.9351	! line 1580-1584
beq_else.9350:
beq_cont.9351:
	lw	s0, 40(sp)	! line 1587
	lw	t7, 8(sp)	! line 1587
	mv	tmp, ra	! line 1587
	sw	tmp, 188(sp)	! line 1587
	addi	sp, sp, 192	! line 1587
	lw	tmp, 0(t7)	! line 1587
	jalr	ra, 0(tmp)	! line 1587
	subi	sp, sp, 192	! line 1587
	lw	tmp, 188(sp)	! line 1587
	mv	ra, tmp	! line 1587
	lw	s0, 20(sp)	! line 1588
	lw	s0, 0(s0)	! line 1588
	subi	s0, s0, 1	! line 1588
	flw	f0, 144(sp)	! line 1588
	flw	f1, 168(sp)	! line 1588
	lw	s1, 104(sp)	! line 1588
	lw	t7, 4(sp)	! line 1588
	mv	tmp, ra	! line 1588
	sw	tmp, 188(sp)	! line 1588
	addi	sp, sp, 192	! line 1588
	lw	tmp, 0(t7)	! line 1588
	jalr	ra, 0(tmp)	! line 1588
	subi	sp, sp, 192	! line 1588
	lw	tmp, 188(sp)	! line 1588
	mv	ra, tmp	! line 1588
	li	tmp, l.6600
	flw	f0, 0(tmp)	! line 1591
	flw	f1, 88(sp)	! line 1591
	mv	tmp, ra	! line 1591
	sw	tmp, 188(sp)	! line 1591
	addi	sp, sp, 192	! line 1591
	jal	ra, min_caml_fless	! line 1591
	subi	sp, sp, 192	! line 1591
	lw	tmp, 188(sp)	! line 1591
	mv	ra, tmp	! line 1591
	li	s1, 0	! line 1591-1602
	bne	s0, s1, beq_else.9352	! line 1591-1602
	ret
beq_else.9352:
	li	s0, 4	! line 1593
	lw	s1, 100(sp)	! line 1593-1595
	blt	s1, s0, bge_else.9354	! line 1593-1595
	jal	x0, bge_cont.9355	! line 1593-1595
bge_else.9354:
	addi	s0, s1, 1	! line 1594
	li	s2, -1	! line 1594
	slli	s0, s0, 2	! line 1594
	lw	t0, 112(sp)	! line 1594
	add	s0, t0, s0	! line 1594
	sw	s2, 0(s0)	! line 1594
bge_cont.9355:
	li	s0, 2	! line 1597
	lw	s2, 136(sp)	! line 1597-1600
	bne	s2, s0, beq_else.9356	! line 1597-1600
	li	tmp, l.6138
	flw	f0, 0(tmp)	! line 1598
	lw	s0, 132(sp)	! line 1598
	fsw	f0, 184(sp)	! line 1598
	mv	tmp, ra	! line 1598
	sw	tmp, 196(sp)	! line 1598
	addi	sp, sp, 200	! line 1598
	jal	ra, o_diffuse.2601	! line 1598
	subi	sp, sp, 200	! line 1598
	lw	tmp, 196(sp)	! line 1598
	mv	ra, tmp	! line 1598
	flw	f1, 184(sp)	! line 1598
	fsub	f0, f1, f0	! line 1598
	flw	f1, 88(sp)	! line 1598
	fmul	f0, f0, f1	! line 1598
	lw	s0, 100(sp)	! line 1599
	addi	s0, s0, 1	! line 1599
	lw	s1, 0(sp)	! line 1599
	flw	f1, 0(s1)	! line 1599
	flw	f2, 56(sp)	! line 1599
	fadd	f1, f1, f2	! line 1599
	lw	s1, 104(sp)	! line 1599
	lw	s2, 64(sp)	! line 1599
	lw	t7, 48(sp)	! line 1599
	lw	t6, 0(t7)	! line 1599
	jalr	x0, 0(t6)	! line 1599
beq_else.9356:
	ret
bge_else.9339:
	ret
trace_diffuse_ray.2864:
	lw	s1, 48(t7)	! line 0
	lw	s2, 44(t7)	! line 0
	lw	t0, 40(t7)	! line 0
	lw	t1, 36(t7)	! line 0
	lw	t2, 32(t7)	! line 0
	lw	t3, 28(t7)	! line 0
	lw	t4, 24(t7)	! line 0
	lw	t5, 20(t7)	! line 0
	lw	t6, 16(t7)	! line 0
	sw	s2, 0(sp)	! line 0
	lw	s2, 12(t7)	! line 0
	sw	t4, 4(sp)	! line 0
	lw	t4, 8(t7)	! line 0
	lw	t7, 4(t7)	! line 0
	sw	t7, 8(sp)	! line 1634
	fsw	f0, 16(sp)	! line 1634
	sw	t3, 24(sp)	! line 1634
	sw	t0, 28(sp)	! line 1634
	sw	t1, 32(sp)	! line 1634
	sw	t6, 36(sp)	! line 1634
	sw	s1, 40(sp)	! line 1634
	sw	t4, 44(sp)	! line 1634
	sw	s0, 48(sp)	! line 1634
	sw	t2, 52(sp)	! line 1634
	sw	s2, 56(sp)	! line 1634
	mv	tmp, ra	! line 1634
	mv	t7, t5	! line 1634
	sw	tmp, 60(sp)	! line 1634
	addi	sp, sp, 64	! line 1634
	lw	tmp, 0(t7)	! line 1634
	jalr	ra, 0(tmp)	! line 1634
	subi	sp, sp, 64	! line 1634
	lw	tmp, 60(sp)	! line 1634
	mv	ra, tmp	! line 1634
	li	s1, 0	! line 1634-1645
	bne	s0, s1, beq_else.9360	! line 1634-1645
	ret
beq_else.9360:
	lw	s0, 56(sp)	! line 1635
	lw	s0, 0(s0)	! line 1635
	slli	s0, s0, 2	! line 1635
	lw	s1, 52(sp)	! line 1635
	add	s2, s1, s0	! line 1635
	add	s0, s1, s0	! line 1635
	lw	s0, 48(sp)	! line 1636
	sw	s2, 60(sp)	! line 1636
	mv	tmp, ra	! line 1636
	sw	tmp, 68(sp)	! line 1636
	addi	sp, sp, 72	! line 1636
	jal	ra, d_vec.2638	! line 1636
	subi	sp, sp, 72	! line 1636
	lw	tmp, 68(sp)	! line 1636
	mv	s1, s0	! line 1636
	mv	ra, tmp	! line 1636
	lw	s0, 60(sp)	! line 1636
	lw	t7, 44(sp)	! line 1636
	mv	tmp, ra	! line 1636
	sw	tmp, 68(sp)	! line 1636
	addi	sp, sp, 72	! line 1636
	lw	tmp, 0(t7)	! line 1636
	jalr	ra, 0(tmp)	! line 1636
	subi	sp, sp, 72	! line 1636
	lw	tmp, 68(sp)	! line 1636
	mv	ra, tmp	! line 1636
	lw	s0, 60(sp)	! line 1637
	lw	s1, 36(sp)	! line 1637
	lw	t7, 40(sp)	! line 1637
	mv	tmp, ra	! line 1637
	sw	tmp, 68(sp)	! line 1637
	addi	sp, sp, 72	! line 1637
	lw	tmp, 0(t7)	! line 1637
	jalr	ra, 0(tmp)	! line 1637
	subi	sp, sp, 72	! line 1637
	lw	tmp, 68(sp)	! line 1637
	mv	ra, tmp	! line 1637
	li	s0, 0	! line 1640
	lw	s1, 32(sp)	! line 1640
	lw	s1, 0(s1)	! line 1640
	lw	t7, 28(sp)	! line 1640
	mv	tmp, ra	! line 1640
	sw	tmp, 68(sp)	! line 1640
	addi	sp, sp, 72	! line 1640
	lw	tmp, 0(t7)	! line 1640
	jalr	ra, 0(tmp)	! line 1640
	subi	sp, sp, 72	! line 1640
	lw	tmp, 68(sp)	! line 1640
	mv	ra, tmp	! line 1640
	li	s1, 0	! line 1640-1644
	bne	s0, s1, beq_else.9362	! line 1640-1644
	lw	s0, 24(sp)	! line 1641
	lw	s1, 4(sp)	! line 1641
	mv	tmp, ra	! line 1641
	sw	tmp, 68(sp)	! line 1641
	addi	sp, sp, 72	! line 1641
	jal	ra, veciprod.2555	! line 1641
	subi	sp, sp, 72	! line 1641
	lw	tmp, 68(sp)	! line 1641
	mv	ra, tmp	! line 1641
	mv	tmp, ra	! line 1641
	sw	tmp, 68(sp)	! line 1641
	addi	sp, sp, 72	! line 1641
	jal	ra, min_caml_fneg	! line 1641
	subi	sp, sp, 72	! line 1641
	lw	tmp, 68(sp)	! line 1641
	mv	ra, tmp	! line 1641
	fsw	f0, 64(sp)	! line 1642
	mv	tmp, ra	! line 1642
	sw	tmp, 76(sp)	! line 1642
	addi	sp, sp, 80	! line 1642
	jal	ra, min_caml_fispos	! line 1642
	subi	sp, sp, 80	! line 1642
	lw	tmp, 76(sp)	! line 1642
	mv	ra, tmp	! line 1642
	li	s1, 0	! line 1642
	bne	s0, s1, beq_else.9363	! line 1642
	li	tmp, l.6142
	flw	f0, 0(tmp)	! line 1642
	jal	x0, beq_cont.9364	! line 1642
beq_else.9363:
	flw	f0, 64(sp)	! line 1642
beq_cont.9364:
	flw	f1, 16(sp)	! line 1643
	fmul	f0, f0, f1	! line 1643
	lw	s0, 60(sp)	! line 1643
	fsw	f0, 72(sp)	! line 1643
	mv	tmp, ra	! line 1643
	sw	tmp, 84(sp)	! line 1643
	addi	sp, sp, 88	! line 1643
	jal	ra, o_diffuse.2601	! line 1643
	subi	sp, sp, 88	! line 1643
	lw	tmp, 84(sp)	! line 1643
	mv	ra, tmp	! line 1643
	flw	f1, 72(sp)	! line 1643
	fmul	f0, f1, f0	! line 1643
	lw	s0, 8(sp)	! line 1643
	lw	s1, 0(sp)	! line 1643
	jal	x0, 	vecaccum.2563	! line 1643
beq_else.9362:
	ret
iter_trace_diffuse_rays.2867:
	lw	t1, 4(t7)	! line 0
	li	t2, 0	! line 1650
	blt	t0, t2, bge_else.9366	! line 1650-1660
	slli	t2, t0, 2	! line 1651
	add	t3, s0, t2	! line 1651
	add	t2, s0, t2	! line 1651
	sw	s2, 0(sp)	! line 1651
	sw	t7, 4(sp)	! line 1651
	sw	t1, 8(sp)	! line 1651
	sw	s0, 12(sp)	! line 1651
	sw	t0, 16(sp)	! line 1651
	sw	s1, 20(sp)	! line 1651
	mv	tmp, ra	! line 1651
	mv	s0, t3	! line 1651
	sw	tmp, 28(sp)	! line 1651
	addi	sp, sp, 32	! line 1651
	jal	ra, d_vec.2638	! line 1651
	subi	sp, sp, 32	! line 1651
	lw	tmp, 28(sp)	! line 1651
	mv	ra, tmp	! line 1651
	lw	s1, 20(sp)	! line 1651
	mv	tmp, ra	! line 1651
	sw	tmp, 28(sp)	! line 1651
	addi	sp, sp, 32	! line 1651
	jal	ra, veciprod.2555	! line 1651
	subi	sp, sp, 32	! line 1651
	lw	tmp, 28(sp)	! line 1651
	mv	ra, tmp	! line 1651
	fsw	f0, 24(sp)	! line 1654
	mv	tmp, ra	! line 1654
	sw	tmp, 36(sp)	! line 1654
	addi	sp, sp, 40	! line 1654
	jal	ra, min_caml_fisneg	! line 1654
	subi	sp, sp, 40	! line 1654
	lw	tmp, 36(sp)	! line 1654
	mv	ra, tmp	! line 1654
	li	s1, 0	! line 1654-1657
	bne	s0, s1, beq_else.9367	! line 1654-1657
	lw	s0, 16(sp)	! line 1657
	slli	s1, s0, 2	! line 1657
	lw	s2, 12(sp)	! line 1657
	add	t0, s2, s1	! line 1657
	add	s1, s2, s1	! line 1657
	li	tmp, l.6618
	flw	f0, 0(tmp)	! line 1657
	flw	f1, 24(sp)	! line 1657
	fdiv	f0, f1, f0	! line 1657
	lw	t7, 8(sp)	! line 1657
	mv	tmp, ra	! line 1657
	mv	s0, t0	! line 1657
	sw	tmp, 36(sp)	! line 1657
	addi	sp, sp, 40	! line 1657
	lw	tmp, 0(t7)	! line 1657
	jalr	ra, 0(tmp)	! line 1657
	subi	sp, sp, 40	! line 1657
	lw	tmp, 36(sp)	! line 1657
	mv	ra, tmp	! line 1657
	jal	x0, beq_cont.9368	! line 1654-1657
beq_else.9367:
	lw	s0, 16(sp)	! line 1655
	addi	s1, s0, 1	! line 1655
	slli	s1, s1, 2	! line 1655
	lw	s2, 12(sp)	! line 1655
	add	t0, s2, s1	! line 1655
	add	s1, s2, s1	! line 1655
	li	tmp, l.6616
	flw	f0, 0(tmp)	! line 1655
	flw	f1, 24(sp)	! line 1655
	fdiv	f0, f1, f0	! line 1655
	lw	t7, 8(sp)	! line 1655
	mv	tmp, ra	! line 1655
	mv	s0, t0	! line 1655
	sw	tmp, 36(sp)	! line 1655
	addi	sp, sp, 40	! line 1655
	lw	tmp, 0(t7)	! line 1655
	jalr	ra, 0(tmp)	! line 1655
	subi	sp, sp, 40	! line 1655
	lw	tmp, 36(sp)	! line 1655
	mv	ra, tmp	! line 1655
beq_cont.9368:
	lw	s0, 16(sp)	! line 1659
	subi	t0, s0, 2	! line 1659
	lw	s0, 12(sp)	! line 1659
	lw	s1, 20(sp)	! line 1659
	lw	s2, 0(sp)	! line 1659
	lw	t7, 4(sp)	! line 1659
	lw	t6, 0(t7)	! line 1659
	jalr	x0, 0(t6)	! line 1659
bge_else.9366:
	ret
trace_diffuse_rays.2872:
	lw	t0, 8(t7)	! line 0
	lw	t1, 4(t7)	! line 0
	sw	s2, 0(sp)	! line 1665
	sw	s1, 4(sp)	! line 1665
	sw	s0, 8(sp)	! line 1665
	sw	t1, 12(sp)	! line 1665
	mv	tmp, ra	! line 1665
	mv	s0, s2	! line 1665
	mv	t7, t0	! line 1665
	sw	tmp, 20(sp)	! line 1665
	addi	sp, sp, 24	! line 1665
	lw	tmp, 0(t7)	! line 1665
	jalr	ra, 0(tmp)	! line 1665
	subi	sp, sp, 24	! line 1665
	lw	tmp, 20(sp)	! line 1665
	mv	ra, tmp	! line 1665
	li	t0, 118	! line 1668
	lw	s0, 8(sp)	! line 1668
	lw	s1, 4(sp)	! line 1668
	lw	s2, 0(sp)	! line 1668
	lw	t7, 12(sp)	! line 1668
	lw	t6, 0(t7)	! line 1668
	jalr	x0, 0(t6)	! line 1668
trace_diffuse_ray_80percent.2876:
	lw	t0, 8(t7)	! line 0
	lw	t1, 4(t7)	! line 0
	li	t2, 0	! line 1674
	sw	s2, 0(sp)	! line 1674-1676
	sw	s1, 4(sp)	! line 1674-1676
	sw	t0, 8(sp)	! line 1674-1676
	sw	t1, 12(sp)	! line 1674-1676
	sw	s0, 16(sp)	! line 1674-1676
	bne	s0, t2, beq_else.9370	! line 1674-1676
	jal	x0, beq_cont.9371	! line 1674-1676
beq_else.9370:
	lw	t2, 0(t1)	! line 1675
	mv	tmp, ra	! line 1675
	mv	s0, t2	! line 1675
	mv	t7, t0	! line 1675
	sw	tmp, 20(sp)	! line 1675
	addi	sp, sp, 24	! line 1675
	lw	tmp, 0(t7)	! line 1675
	jalr	ra, 0(tmp)	! line 1675
	subi	sp, sp, 24	! line 1675
	lw	tmp, 20(sp)	! line 1675
	mv	ra, tmp	! line 1675
beq_cont.9371:
	li	s0, 1	! line 1678
	lw	s1, 16(sp)	! line 1678-1680
	bne	s1, s0, beq_else.9372	! line 1678-1680
	jal	x0, beq_cont.9373	! line 1678-1680
beq_else.9372:
	lw	s0, 12(sp)	! line 1679
	lw	s2, 4(s0)	! line 1679
	lw	t0, 4(sp)	! line 1679
	lw	t1, 0(sp)	! line 1679
	lw	t7, 8(sp)	! line 1679
	mv	tmp, ra	! line 1679
	mv	s1, t0	! line 1679
	mv	s0, s2	! line 1679
	mv	s2, t1	! line 1679
	sw	tmp, 20(sp)	! line 1679
	addi	sp, sp, 24	! line 1679
	lw	tmp, 0(t7)	! line 1679
	jalr	ra, 0(tmp)	! line 1679
	subi	sp, sp, 24	! line 1679
	lw	tmp, 20(sp)	! line 1679
	mv	ra, tmp	! line 1679
beq_cont.9373:
	li	s0, 2	! line 1682
	lw	s1, 16(sp)	! line 1682-1684
	bne	s1, s0, beq_else.9374	! line 1682-1684
	jal	x0, beq_cont.9375	! line 1682-1684
beq_else.9374:
	lw	s0, 12(sp)	! line 1683
	lw	s2, 8(s0)	! line 1683
	lw	t0, 4(sp)	! line 1683
	lw	t1, 0(sp)	! line 1683
	lw	t7, 8(sp)	! line 1683
	mv	tmp, ra	! line 1683
	mv	s1, t0	! line 1683
	mv	s0, s2	! line 1683
	mv	s2, t1	! line 1683
	sw	tmp, 20(sp)	! line 1683
	addi	sp, sp, 24	! line 1683
	lw	tmp, 0(t7)	! line 1683
	jalr	ra, 0(tmp)	! line 1683
	subi	sp, sp, 24	! line 1683
	lw	tmp, 20(sp)	! line 1683
	mv	ra, tmp	! line 1683
beq_cont.9375:
	li	s0, 3	! line 1686
	lw	s1, 16(sp)	! line 1686-1688
	bne	s1, s0, beq_else.9376	! line 1686-1688
	jal	x0, beq_cont.9377	! line 1686-1688
beq_else.9376:
	lw	s0, 12(sp)	! line 1687
	lw	s2, 12(s0)	! line 1687
	lw	t0, 4(sp)	! line 1687
	lw	t1, 0(sp)	! line 1687
	lw	t7, 8(sp)	! line 1687
	mv	tmp, ra	! line 1687
	mv	s1, t0	! line 1687
	mv	s0, s2	! line 1687
	mv	s2, t1	! line 1687
	sw	tmp, 20(sp)	! line 1687
	addi	sp, sp, 24	! line 1687
	lw	tmp, 0(t7)	! line 1687
	jalr	ra, 0(tmp)	! line 1687
	subi	sp, sp, 24	! line 1687
	lw	tmp, 20(sp)	! line 1687
	mv	ra, tmp	! line 1687
beq_cont.9377:
	li	s0, 4	! line 1690
	lw	s1, 16(sp)	! line 1690-1692
	bne	s1, s0, beq_else.9378	! line 1690-1692
	ret
beq_else.9378:
	lw	s0, 12(sp)	! line 1691
	lw	s0, 16(s0)	! line 1691
	lw	s1, 4(sp)	! line 1691
	lw	s2, 0(sp)	! line 1691
	lw	t7, 8(sp)	! line 1691
	lw	t6, 0(t7)	! line 1691
	jalr	x0, 0(t6)	! line 1691
calc_diffuse_using_1point.2880:
	lw	s2, 12(t7)	! line 0
	lw	t0, 8(t7)	! line 0
	lw	t1, 4(t7)	! line 0
	sw	t0, 0(sp)	! line 1699
	sw	s2, 4(sp)	! line 1699
	sw	t1, 8(sp)	! line 1699
	sw	s1, 12(sp)	! line 1699
	sw	s0, 16(sp)	! line 1699
	mv	tmp, ra	! line 1699
	sw	tmp, 20(sp)	! line 1699
	addi	sp, sp, 24	! line 1699
	jal	ra, p_received_ray_20percent.2629	! line 1699
	subi	sp, sp, 24	! line 1699
	lw	tmp, 20(sp)	! line 1699
	mv	ra, tmp	! line 1699
	lw	s1, 16(sp)	! line 1700
	sw	s0, 20(sp)	! line 1700
	mv	tmp, ra	! line 1700
	mv	s0, s1	! line 1700
	sw	tmp, 28(sp)	! line 1700
	addi	sp, sp, 32	! line 1700
	jal	ra, p_nvectors.2636	! line 1700
	subi	sp, sp, 32	! line 1700
	lw	tmp, 28(sp)	! line 1700
	mv	ra, tmp	! line 1700
	lw	s1, 16(sp)	! line 1701
	sw	s0, 24(sp)	! line 1701
	mv	tmp, ra	! line 1701
	mv	s0, s1	! line 1701
	sw	tmp, 28(sp)	! line 1701
	addi	sp, sp, 32	! line 1701
	jal	ra, p_intersection_points.2621	! line 1701
	subi	sp, sp, 32	! line 1701
	lw	tmp, 28(sp)	! line 1701
	mv	ra, tmp	! line 1701
	lw	s1, 16(sp)	! line 1702
	sw	s0, 28(sp)	! line 1702
	mv	tmp, ra	! line 1702
	mv	s0, s1	! line 1702
	sw	tmp, 36(sp)	! line 1702
	addi	sp, sp, 40	! line 1702
	jal	ra, p_energy.2627	! line 1702
	subi	sp, sp, 40	! line 1702
	lw	tmp, 36(sp)	! line 1702
	mv	ra, tmp	! line 1702
	lw	s1, 12(sp)	! line 1704
	slli	s2, s1, 2	! line 1704
	lw	t0, 20(sp)	! line 1704
	add	t1, t0, s2	! line 1704
	add	s2, t0, s2	! line 1704
	lw	s2, 8(sp)	! line 1704
	sw	s0, 32(sp)	! line 1704
	mv	tmp, ra	! line 1704
	mv	s1, t1	! line 1704
	mv	s0, s2	! line 1704
	sw	tmp, 36(sp)	! line 1704
	addi	sp, sp, 40	! line 1704
	jal	ra, veccpy.2549	! line 1704
	subi	sp, sp, 40	! line 1704
	lw	tmp, 36(sp)	! line 1704
	mv	ra, tmp	! line 1704
	lw	s0, 16(sp)	! line 1706
	mv	tmp, ra	! line 1706
	sw	tmp, 36(sp)	! line 1706
	addi	sp, sp, 40	! line 1706
	jal	ra, p_group_id.2631	! line 1706
	subi	sp, sp, 40	! line 1706
	lw	tmp, 36(sp)	! line 1706
	mv	ra, tmp	! line 1706
	lw	s1, 12(sp)	! line 1707
	slli	s2, s1, 2	! line 1707
	lw	t0, 24(sp)	! line 1707
	add	t1, t0, s2	! line 1707
	add	s2, t0, s2	! line 1707
	slli	s2, s1, 2	! line 1708
	lw	t0, 28(sp)	! line 1708
	add	t2, t0, s2	! line 1708
	add	s2, t0, s2	! line 1708
	lw	t7, 4(sp)	! line 1705-1708
	mv	tmp, ra	! line 1705-1708
	mv	s2, t2	! line 1705-1708
	mv	s1, t1	! line 1705-1708
	sw	tmp, 36(sp)	! line 1705-1708
	addi	sp, sp, 40	! line 1705-1708
	lw	tmp, 0(t7)	! line 1705-1708
	jalr	ra, 0(tmp)	! line 1705-1708
	subi	sp, sp, 40	! line 1705-1708
	lw	tmp, 36(sp)	! line 1705-1708
	mv	ra, tmp	! line 1705-1708
	lw	s0, 12(sp)	! line 1709
	slli	s0, s0, 2	! line 1709
	lw	s1, 32(sp)	! line 1709
	add	s2, s1, s0	! line 1709
	add	s0, s1, s0	! line 1709
	lw	s0, 0(sp)	! line 1709
	lw	s1, 8(sp)	! line 1709
	mv	t6, s2	! line 1709
	mv	s2, s1	! line 1709
	mv	s1, t6	! line 1709
	jal	x0, 	vecaccumv.2573	! line 1709
calc_diffuse_using_5points.2883:
	lw	t2, 8(t7)	! line 0
	lw	t3, 4(t7)	! line 0
	slli	t4, s0, 2	! line 1717
	add	t5, s1, t4	! line 1717
	add	s1, s1, t4	! line 1717
	sw	t2, 0(sp)	! line 1717
	sw	t3, 4(sp)	! line 1717
	sw	t1, 8(sp)	! line 1717
	sw	t0, 12(sp)	! line 1717
	sw	s2, 16(sp)	! line 1717
	sw	s0, 20(sp)	! line 1717
	mv	tmp, ra	! line 1717
	mv	s0, t5	! line 1717
	sw	tmp, 28(sp)	! line 1717
	addi	sp, sp, 32	! line 1717
	jal	ra, p_received_ray_20percent.2629	! line 1717
	subi	sp, sp, 32	! line 1717
	lw	tmp, 28(sp)	! line 1717
	mv	ra, tmp	! line 1717
	lw	s1, 20(sp)	! line 1718
	subi	s2, s1, 1	! line 1718
	slli	s2, s2, 2	! line 1718
	lw	t0, 16(sp)	! line 1718
	add	t1, t0, s2	! line 1718
	add	s2, t0, s2	! line 1718
	sw	s0, 24(sp)	! line 1718
	mv	tmp, ra	! line 1718
	mv	s0, t1	! line 1718
	sw	tmp, 28(sp)	! line 1718
	addi	sp, sp, 32	! line 1718
	jal	ra, p_received_ray_20percent.2629	! line 1718
	subi	sp, sp, 32	! line 1718
	lw	tmp, 28(sp)	! line 1718
	mv	ra, tmp	! line 1718
	lw	s1, 20(sp)	! line 1719
	slli	s2, s1, 2	! line 1719
	lw	t0, 16(sp)	! line 1719
	add	t1, t0, s2	! line 1719
	add	s2, t0, s2	! line 1719
	sw	s0, 28(sp)	! line 1719
	mv	tmp, ra	! line 1719
	mv	s0, t1	! line 1719
	sw	tmp, 36(sp)	! line 1719
	addi	sp, sp, 40	! line 1719
	jal	ra, p_received_ray_20percent.2629	! line 1719
	subi	sp, sp, 40	! line 1719
	lw	tmp, 36(sp)	! line 1719
	mv	ra, tmp	! line 1719
	lw	s1, 20(sp)	! line 1720
	addi	s2, s1, 1	! line 1720
	slli	s2, s2, 2	! line 1720
	lw	t0, 16(sp)	! line 1720
	add	t1, t0, s2	! line 1720
	add	s2, t0, s2	! line 1720
	sw	s0, 32(sp)	! line 1720
	mv	tmp, ra	! line 1720
	mv	s0, t1	! line 1720
	sw	tmp, 36(sp)	! line 1720
	addi	sp, sp, 40	! line 1720
	jal	ra, p_received_ray_20percent.2629	! line 1720
	subi	sp, sp, 40	! line 1720
	lw	tmp, 36(sp)	! line 1720
	mv	ra, tmp	! line 1720
	lw	s1, 20(sp)	! line 1721
	slli	s2, s1, 2	! line 1721
	lw	t0, 12(sp)	! line 1721
	add	t1, t0, s2	! line 1721
	add	s2, t0, s2	! line 1721
	sw	s0, 36(sp)	! line 1721
	mv	tmp, ra	! line 1721
	mv	s0, t1	! line 1721
	sw	tmp, 44(sp)	! line 1721
	addi	sp, sp, 48	! line 1721
	jal	ra, p_received_ray_20percent.2629	! line 1721
	subi	sp, sp, 48	! line 1721
	lw	tmp, 44(sp)	! line 1721
	mv	ra, tmp	! line 1721
	lw	s1, 8(sp)	! line 1723
	slli	s2, s1, 2	! line 1723
	lw	t0, 24(sp)	! line 1723
	add	t1, t0, s2	! line 1723
	add	s2, t0, s2	! line 1723
	lw	s2, 4(sp)	! line 1723
	sw	s0, 40(sp)	! line 1723
	mv	tmp, ra	! line 1723
	mv	s1, t1	! line 1723
	mv	s0, s2	! line 1723
	sw	tmp, 44(sp)	! line 1723
	addi	sp, sp, 48	! line 1723
	jal	ra, veccpy.2549	! line 1723
	subi	sp, sp, 48	! line 1723
	lw	tmp, 44(sp)	! line 1723
	mv	ra, tmp	! line 1723
	lw	s0, 8(sp)	! line 1724
	slli	s1, s0, 2	! line 1724
	lw	s2, 28(sp)	! line 1724
	add	t0, s2, s1	! line 1724
	add	s1, s2, s1	! line 1724
	lw	s1, 4(sp)	! line 1724
	mv	tmp, ra	! line 1724
	mv	s0, s1	! line 1724
	mv	s1, t0	! line 1724
	sw	tmp, 44(sp)	! line 1724
	addi	sp, sp, 48	! line 1724
	jal	ra, vecadd.2567	! line 1724
	subi	sp, sp, 48	! line 1724
	lw	tmp, 44(sp)	! line 1724
	mv	ra, tmp	! line 1724
	lw	s0, 8(sp)	! line 1725
	slli	s1, s0, 2	! line 1725
	lw	s2, 32(sp)	! line 1725
	add	t0, s2, s1	! line 1725
	add	s1, s2, s1	! line 1725
	lw	s1, 4(sp)	! line 1725
	mv	tmp, ra	! line 1725
	mv	s0, s1	! line 1725
	mv	s1, t0	! line 1725
	sw	tmp, 44(sp)	! line 1725
	addi	sp, sp, 48	! line 1725
	jal	ra, vecadd.2567	! line 1725
	subi	sp, sp, 48	! line 1725
	lw	tmp, 44(sp)	! line 1725
	mv	ra, tmp	! line 1725
	lw	s0, 8(sp)	! line 1726
	slli	s1, s0, 2	! line 1726
	lw	s2, 36(sp)	! line 1726
	add	t0, s2, s1	! line 1726
	add	s1, s2, s1	! line 1726
	lw	s1, 4(sp)	! line 1726
	mv	tmp, ra	! line 1726
	mv	s0, s1	! line 1726
	mv	s1, t0	! line 1726
	sw	tmp, 44(sp)	! line 1726
	addi	sp, sp, 48	! line 1726
	jal	ra, vecadd.2567	! line 1726
	subi	sp, sp, 48	! line 1726
	lw	tmp, 44(sp)	! line 1726
	mv	ra, tmp	! line 1726
	lw	s0, 8(sp)	! line 1727
	slli	s1, s0, 2	! line 1727
	lw	s2, 40(sp)	! line 1727
	add	t0, s2, s1	! line 1727
	add	s1, s2, s1	! line 1727
	lw	s1, 4(sp)	! line 1727
	mv	tmp, ra	! line 1727
	mv	s0, s1	! line 1727
	mv	s1, t0	! line 1727
	sw	tmp, 44(sp)	! line 1727
	addi	sp, sp, 48	! line 1727
	jal	ra, vecadd.2567	! line 1727
	subi	sp, sp, 48	! line 1727
	lw	tmp, 44(sp)	! line 1727
	mv	ra, tmp	! line 1727
	lw	s0, 20(sp)	! line 1729
	slli	s0, s0, 2	! line 1729
	lw	s1, 16(sp)	! line 1729
	add	s2, s1, s0	! line 1729
	add	s0, s1, s0	! line 1729
	mv	tmp, ra	! line 1729
	mv	s0, s2	! line 1729
	sw	tmp, 44(sp)	! line 1729
	addi	sp, sp, 48	! line 1729
	jal	ra, p_energy.2627	! line 1729
	subi	sp, sp, 48	! line 1729
	lw	tmp, 44(sp)	! line 1729
	mv	ra, tmp	! line 1729
	lw	s1, 8(sp)	! line 1730
	slli	s1, s1, 2	! line 1730
	add	s2, s0, s1	! line 1730
	add	s0, s0, s1	! line 1730
	lw	s0, 0(sp)	! line 1730
	lw	s1, 4(sp)	! line 1730
	mv	t6, s2	! line 1730
	mv	s2, s1	! line 1730
	mv	s1, t6	! line 1730
	jal	x0, 	vecaccumv.2573	! line 1730
do_without_neighbors.2889:
	lw	s2, 4(t7)	! line 0
	li	t0, 4	! line 1736
	blt	t0, s1, bge_else.9380	! line 1736-1746
	sw	t7, 0(sp)	! line 1738
	sw	s2, 4(sp)	! line 1738
	sw	s0, 8(sp)	! line 1738
	sw	s1, 12(sp)	! line 1738
	mv	tmp, ra	! line 1738
	sw	tmp, 20(sp)	! line 1738
	addi	sp, sp, 24	! line 1738
	jal	ra, p_surface_ids.2623	! line 1738
	subi	sp, sp, 24	! line 1738
	lw	tmp, 20(sp)	! line 1738
	mv	ra, tmp	! line 1738
	li	s1, 0	! line 1739
	lw	s2, 12(sp)	! line 1739
	slli	t0, s2, 2	! line 1739
	add	t1, s0, t0	! line 1739
	add	s0, s0, t0	! line 1739
	blt	t1, s1, bge_else.9381	! line 1739-1745
	lw	s0, 8(sp)	! line 1740
	mv	tmp, ra	! line 1740
	sw	tmp, 20(sp)	! line 1740
	addi	sp, sp, 24	! line 1740
	jal	ra, p_calc_diffuse.2625	! line 1740
	subi	sp, sp, 24	! line 1740
	lw	tmp, 20(sp)	! line 1740
	mv	ra, tmp	! line 1740
	lw	s1, 12(sp)	! line 1741
	slli	s2, s1, 2	! line 1741
	add	t0, s0, s2	! line 1741
	add	s0, s0, s2	! line 1741
	li	s0, 0	! line 1741-1743
	bne	t0, s0, beq_else.9382	! line 1741-1743
	jal	x0, beq_cont.9383	! line 1741-1743
beq_else.9382:
	lw	s0, 8(sp)	! line 1742
	lw	t7, 4(sp)	! line 1742
	mv	tmp, ra	! line 1742
	sw	tmp, 20(sp)	! line 1742
	addi	sp, sp, 24	! line 1742
	lw	tmp, 0(t7)	! line 1742
	jalr	ra, 0(tmp)	! line 1742
	subi	sp, sp, 24	! line 1742
	lw	tmp, 20(sp)	! line 1742
	mv	ra, tmp	! line 1742
beq_cont.9383:
	lw	s0, 12(sp)	! line 1744
	addi	s1, s0, 1	! line 1744
	lw	s0, 8(sp)	! line 1744
	lw	t7, 0(sp)	! line 1744
	lw	t6, 0(t7)	! line 1744
	jalr	x0, 0(t6)	! line 1744
bge_else.9381:
	ret
bge_else.9380:
	ret
neighbors_exist.2892:
	lw	s2, 4(t7)	! line 0
	lw	t0, 4(s2)	! line 1751
	addi	t1, s1, 1	! line 1751
	blt	t1, t0, bge_else.9386	! line 1751-1759
	li	s0, 0	! line 1759
	ret
bge_else.9386:
	li	t0, 0	! line 1752
	blt	t0, s1, bge_else.9387	! line 1752-1758
	li	s0, 0	! line 1758
	ret
bge_else.9387:
	lw	s1, 0(s2)	! line 1753
	addi	s2, s0, 1	! line 1753
	blt	s2, s1, bge_else.9388	! line 1753-1757
	li	s0, 0	! line 1757
	ret
bge_else.9388:
	blt	t0, s0, bge_else.9389	! line 1754-1756
	li	s0, 0	! line 1756
	ret
bge_else.9389:
	li	s0, 1	! line 1755
	ret
get_surface_id.2896:
	sw	s1, 0(sp)	! line 1763
	mv	tmp, ra	! line 1763
	sw	tmp, 4(sp)	! line 1763
	addi	sp, sp, 8	! line 1763
	jal	ra, p_surface_ids.2623	! line 1763
	subi	sp, sp, 8	! line 1763
	lw	tmp, 4(sp)	! line 1763
	mv	ra, tmp	! line 1763
	lw	s1, 0(sp)	! line 1764
	slli	s1, s1, 2	! line 1764
	add	s0, s0, s1	! line 1764
	lw	s0, 0(s0)	! line 1764
	ret
neighbors_are_available.2899:
	slli	t2, s0, 2	! line 1769
	add	t3, s2, t2	! line 1769
	add	t2, s2, t2	! line 1769
	sw	s2, 0(sp)	! line 1769
	sw	t0, 4(sp)	! line 1769
	sw	t1, 8(sp)	! line 1769
	sw	s1, 12(sp)	! line 1769
	sw	s0, 16(sp)	! line 1769
	mv	tmp, ra	! line 1769
	mv	s1, t1	! line 1769
	mv	s0, t3	! line 1769
	sw	tmp, 20(sp)	! line 1769
	addi	sp, sp, 24	! line 1769
	jal	ra, get_surface_id.2896	! line 1769
	subi	sp, sp, 24	! line 1769
	lw	tmp, 20(sp)	! line 1769
	mv	ra, tmp	! line 1769
	lw	s1, 16(sp)	! line 1771
	slli	s2, s1, 2	! line 1771
	lw	t0, 12(sp)	! line 1771
	add	t1, t0, s2	! line 1771
	add	s2, t0, s2	! line 1771
	lw	s2, 8(sp)	! line 1771
	sw	s0, 20(sp)	! line 1771
	mv	tmp, ra	! line 1771
	mv	s1, s2	! line 1771
	mv	s0, t1	! line 1771
	sw	tmp, 28(sp)	! line 1771
	addi	sp, sp, 32	! line 1771
	jal	ra, get_surface_id.2896	! line 1771
	subi	sp, sp, 32	! line 1771
	lw	tmp, 28(sp)	! line 1771
	mv	ra, tmp	! line 1771
	lw	s1, 20(sp)	! line 1771-1779
	bne	s0, s1, beq_else.9390	! line 1771-1779
	lw	s0, 16(sp)	! line 1772
	slli	s2, s0, 2	! line 1772
	lw	t0, 4(sp)	! line 1772
	add	t1, t0, s2	! line 1772
	add	s2, t0, s2	! line 1772
	lw	s2, 8(sp)	! line 1772
	mv	tmp, ra	! line 1772
	mv	s1, s2	! line 1772
	mv	s0, t1	! line 1772
	sw	tmp, 28(sp)	! line 1772
	addi	sp, sp, 32	! line 1772
	jal	ra, get_surface_id.2896	! line 1772
	subi	sp, sp, 32	! line 1772
	lw	tmp, 28(sp)	! line 1772
	mv	ra, tmp	! line 1772
	lw	s1, 20(sp)	! line 1772-1778
	bne	s0, s1, beq_else.9391	! line 1772-1778
	lw	s0, 16(sp)	! line 1773
	subi	s2, s0, 1	! line 1773
	slli	s2, s2, 2	! line 1773
	lw	t0, 0(sp)	! line 1773
	add	t1, t0, s2	! line 1773
	add	s2, t0, s2	! line 1773
	lw	s2, 8(sp)	! line 1773
	mv	tmp, ra	! line 1773
	mv	s1, s2	! line 1773
	mv	s0, t1	! line 1773
	sw	tmp, 28(sp)	! line 1773
	addi	sp, sp, 32	! line 1773
	jal	ra, get_surface_id.2896	! line 1773
	subi	sp, sp, 32	! line 1773
	lw	tmp, 28(sp)	! line 1773
	mv	ra, tmp	! line 1773
	lw	s1, 20(sp)	! line 1773-1777
	bne	s0, s1, beq_else.9392	! line 1773-1777
	lw	s0, 16(sp)	! line 1774
	addi	s0, s0, 1	! line 1774
	slli	s0, s0, 2	! line 1774
	lw	s2, 0(sp)	! line 1774
	add	t0, s2, s0	! line 1774
	add	s0, s2, s0	! line 1774
	lw	s0, 8(sp)	! line 1774
	mv	tmp, ra	! line 1774
	mv	s1, s0	! line 1774
	mv	s0, t0	! line 1774
	sw	tmp, 28(sp)	! line 1774
	addi	sp, sp, 32	! line 1774
	jal	ra, get_surface_id.2896	! line 1774
	subi	sp, sp, 32	! line 1774
	lw	tmp, 28(sp)	! line 1774
	mv	ra, tmp	! line 1774
	lw	s1, 20(sp)	! line 1774-1776
	bne	s0, s1, beq_else.9393	! line 1774-1776
	li	s0, 1	! line 1775
	ret
beq_else.9393:
	li	s0, 0	! line 1776
	ret
beq_else.9392:
	li	s0, 0	! line 1777
	ret
beq_else.9391:
	li	s0, 0	! line 1778
	ret
beq_else.9390:
	li	s0, 0	! line 1779
	ret
try_exploit_neighbors.2905:
	lw	t3, 8(t7)	! line 0
	lw	t4, 4(t7)	! line 0
	slli	t5, s0, 2	! line 1785
	add	t6, t0, t5	! line 1785
	add	t5, t0, t5	! line 1785
	li	t5, 4	! line 1786
	blt	t5, t2, bge_else.9394	! line 1786-1805
	li	t5, 0	! line 1789
	sw	s1, 0(sp)	! line 1789
	sw	t7, 4(sp)	! line 1789
	sw	t4, 8(sp)	! line 1789
	sw	t6, 12(sp)	! line 1789
	sw	t3, 16(sp)	! line 1789
	sw	t2, 20(sp)	! line 1789
	sw	t1, 24(sp)	! line 1789
	sw	t0, 28(sp)	! line 1789
	sw	s2, 32(sp)	! line 1789
	sw	s0, 36(sp)	! line 1789
	sw	t5, 40(sp)	! line 1789
	mv	tmp, ra	! line 1789
	mv	s1, t2	! line 1789
	mv	s0, t6	! line 1789
	sw	tmp, 44(sp)	! line 1789
	addi	sp, sp, 48	! line 1789
	jal	ra, get_surface_id.2896	! line 1789
	subi	sp, sp, 48	! line 1789
	lw	tmp, 44(sp)	! line 1789
	mv	ra, tmp	! line 1789
	lw	s1, 40(sp)	! line 1789-1804
	blt	s0, s1, bge_else.9395	! line 1789-1804
	lw	s0, 36(sp)	! line 1791
	lw	s1, 32(sp)	! line 1791
	lw	s2, 28(sp)	! line 1791
	lw	t0, 24(sp)	! line 1791
	lw	t1, 20(sp)	! line 1791
	mv	tmp, ra	! line 1791
	sw	tmp, 44(sp)	! line 1791
	addi	sp, sp, 48	! line 1791
	jal	ra, neighbors_are_available.2899	! line 1791
	subi	sp, sp, 48	! line 1791
	lw	tmp, 44(sp)	! line 1791
	mv	ra, tmp	! line 1791
	li	s1, 0	! line 1791-1803
	bne	s0, s1, beq_else.9396	! line 1791-1803
	lw	s0, 36(sp)	! line 1803
	slli	s0, s0, 2	! line 1803
	lw	s1, 28(sp)	! line 1803
	add	s2, s1, s0	! line 1803
	add	s0, s1, s0	! line 1803
	lw	s1, 20(sp)	! line 1803
	lw	t7, 16(sp)	! line 1803
	mv	s0, s2	! line 1803
	lw	t6, 0(t7)	! line 1803
	jalr	x0, 0(t6)	! line 1803
beq_else.9396:
	lw	s0, 12(sp)	! line 1794
	mv	tmp, ra	! line 1794
	sw	tmp, 44(sp)	! line 1794
	addi	sp, sp, 48	! line 1794
	jal	ra, p_calc_diffuse.2625	! line 1794
	subi	sp, sp, 48	! line 1794
	lw	tmp, 44(sp)	! line 1794
	mv	ra, tmp	! line 1794
	lw	t1, 20(sp)	! line 1795
	slli	s1, t1, 2	! line 1795
	add	s2, s0, s1	! line 1795
	add	s0, s0, s1	! line 1795
	li	s0, 0	! line 1795-1797
	bne	s2, s0, beq_else.9397	! line 1795-1797
	jal	x0, beq_cont.9398	! line 1795-1797
beq_else.9397:
	lw	s0, 36(sp)	! line 1796
	lw	s1, 32(sp)	! line 1796
	lw	s2, 28(sp)	! line 1796
	lw	t0, 24(sp)	! line 1796
	lw	t7, 8(sp)	! line 1796
	mv	tmp, ra	! line 1796
	sw	tmp, 44(sp)	! line 1796
	addi	sp, sp, 48	! line 1796
	lw	tmp, 0(t7)	! line 1796
	jalr	ra, 0(tmp)	! line 1796
	subi	sp, sp, 48	! line 1796
	lw	tmp, 44(sp)	! line 1796
	mv	ra, tmp	! line 1796
beq_cont.9398:
	lw	s0, 20(sp)	! line 1800
	addi	t2, s0, 1	! line 1800
	lw	s0, 36(sp)	! line 1800
	lw	s1, 0(sp)	! line 1800
	lw	s2, 32(sp)	! line 1800
	lw	t0, 28(sp)	! line 1800
	lw	t1, 24(sp)	! line 1800
	lw	t7, 4(sp)	! line 1800
	lw	t6, 0(t7)	! line 1800
	jalr	x0, 0(t6)	! line 1800
bge_else.9395:
	ret
bge_else.9394:
	ret
write_ppm_header.2912:
	lw	s1, 4(t7)	! line 0
	li	s2, 80	! line 1811
	sw	s1, 0(sp)	! line 1811
	sw	s0, 4(sp)	! line 1811
	mv	tmp, ra	! line 1811
	mv	s0, s2	! line 1811
	sw	tmp, 12(sp)	! line 1811
	addi	sp, sp, 16	! line 1811
	jal	ra, min_caml_print_char	! line 1811
	subi	sp, sp, 16	! line 1811
	lw	tmp, 12(sp)	! line 1811
	mv	ra, tmp	! line 1811
	lw	s0, 4(sp)	! line 1812
	addi	s0, s0, 48	! line 1812
	mv	tmp, ra	! line 1812
	sw	tmp, 12(sp)	! line 1812
	addi	sp, sp, 16	! line 1812
	jal	ra, min_caml_print_char	! line 1812
	subi	sp, sp, 16	! line 1812
	lw	tmp, 12(sp)	! line 1812
	mv	ra, tmp	! line 1812
	li	s0, 10	! line 1813
	mv	tmp, ra	! line 1813
	sw	tmp, 12(sp)	! line 1813
	addi	sp, sp, 16	! line 1813
	jal	ra, min_caml_print_char	! line 1813
	subi	sp, sp, 16	! line 1813
	lw	tmp, 12(sp)	! line 1813
	mv	ra, tmp	! line 1813
	lw	s0, 0(sp)	! line 1814
	lw	s1, 0(s0)	! line 1814
	mv	tmp, ra	! line 1814
	mv	s0, s1	! line 1814
	sw	tmp, 12(sp)	! line 1814
	addi	sp, sp, 16	! line 1814
	jal	ra, print_int.2499	! line 1814
	subi	sp, sp, 16	! line 1814
	lw	tmp, 12(sp)	! line 1814
	mv	ra, tmp	! line 1814
	li	s0, 32	! line 1815
	mv	tmp, ra	! line 1815
	sw	tmp, 12(sp)	! line 1815
	addi	sp, sp, 16	! line 1815
	jal	ra, min_caml_print_char	! line 1815
	subi	sp, sp, 16	! line 1815
	lw	tmp, 12(sp)	! line 1815
	mv	ra, tmp	! line 1815
	lw	s0, 0(sp)	! line 1816
	lw	s0, 4(s0)	! line 1816
	mv	tmp, ra	! line 1816
	sw	tmp, 12(sp)	! line 1816
	addi	sp, sp, 16	! line 1816
	jal	ra, print_int.2499	! line 1816
	subi	sp, sp, 16	! line 1816
	lw	tmp, 12(sp)	! line 1816
	mv	ra, tmp	! line 1816
	li	s0, 32	! line 1817
	mv	tmp, ra	! line 1817
	sw	tmp, 12(sp)	! line 1817
	addi	sp, sp, 16	! line 1817
	jal	ra, min_caml_print_char	! line 1817
	subi	sp, sp, 16	! line 1817
	lw	tmp, 12(sp)	! line 1817
	mv	ra, tmp	! line 1817
	li	s0, 255	! line 1818
	mv	tmp, ra	! line 1818
	sw	tmp, 12(sp)	! line 1818
	addi	sp, sp, 16	! line 1818
	jal	ra, print_int.2499	! line 1818
	subi	sp, sp, 16	! line 1818
	lw	tmp, 12(sp)	! line 1818
	mv	ra, tmp	! line 1818
	li	s0, 10	! line 1819
	jal	x0, 	min_caml_print_char	! line 1819
write_rgb_element_int.2914:
	mv	tmp, ra	! line 1824
	sw	tmp, 4(sp)	! line 1824
	addi	sp, sp, 8	! line 1824
	jal	ra, min_caml_int_of_float	! line 1824
	subi	sp, sp, 8	! line 1824
	lw	tmp, 4(sp)	! line 1824
	mv	ra, tmp	! line 1824
	li	s1, 255	! line 1825
	blt	s1, s0, bge_else.9401	! line 1825
	li	s1, 0	! line 1825
	blt	s0, s1, bge_else.9403	! line 1825
	jal	x0, bge_cont.9404	! line 1825
bge_else.9403:
	li	s0, 0	! line 1825
bge_cont.9404:
	jal	x0, bge_cont.9402	! line 1825
bge_else.9401:
	li	s0, 255	! line 1825
bge_cont.9402:
	jal	x0, 	print_int.2499	! line 1826
write_rgb_element_char.2916:
	mv	tmp, ra	! line 1830
	sw	tmp, 4(sp)	! line 1830
	addi	sp, sp, 8	! line 1830
	jal	ra, min_caml_int_of_float	! line 1830
	subi	sp, sp, 8	! line 1830
	lw	tmp, 4(sp)	! line 1830
	mv	ra, tmp	! line 1830
	li	s1, 255	! line 1831
	blt	s1, s0, bge_else.9405	! line 1831
	li	s1, 0	! line 1831
	blt	s0, s1, bge_else.9407	! line 1831
	jal	x0, bge_cont.9408	! line 1831
bge_else.9407:
	li	s0, 0	! line 1831
bge_cont.9408:
	jal	x0, bge_cont.9406	! line 1831
bge_else.9405:
	li	s0, 255	! line 1831
bge_cont.9406:
	jal	x0, 	min_caml_print_char	! line 1832
write_rgb.2918:
	lw	s1, 4(t7)	! line 0
	li	s2, 3	! line 1836
	bne	s0, s2, beq_else.9409	! line 1836-1847
	flw	f0, 0(s1)	! line 1837
	sw	s1, 0(sp)	! line 1837
	mv	tmp, ra	! line 1837
	sw	tmp, 4(sp)	! line 1837
	addi	sp, sp, 8	! line 1837
	jal	ra, write_rgb_element_int.2914	! line 1837
	subi	sp, sp, 8	! line 1837
	lw	tmp, 4(sp)	! line 1837
	mv	ra, tmp	! line 1837
	li	s0, 32	! line 1838
	mv	tmp, ra	! line 1838
	sw	tmp, 4(sp)	! line 1838
	addi	sp, sp, 8	! line 1838
	jal	ra, min_caml_print_char	! line 1838
	subi	sp, sp, 8	! line 1838
	lw	tmp, 4(sp)	! line 1838
	mv	ra, tmp	! line 1838
	lw	s0, 0(sp)	! line 1839
	flw	f0, 8(s0)	! line 1839
	mv	tmp, ra	! line 1839
	sw	tmp, 4(sp)	! line 1839
	addi	sp, sp, 8	! line 1839
	jal	ra, write_rgb_element_int.2914	! line 1839
	subi	sp, sp, 8	! line 1839
	lw	tmp, 4(sp)	! line 1839
	mv	ra, tmp	! line 1839
	li	s0, 32	! line 1840
	mv	tmp, ra	! line 1840
	sw	tmp, 4(sp)	! line 1840
	addi	sp, sp, 8	! line 1840
	jal	ra, min_caml_print_char	! line 1840
	subi	sp, sp, 8	! line 1840
	lw	tmp, 4(sp)	! line 1840
	mv	ra, tmp	! line 1840
	lw	s0, 0(sp)	! line 1841
	flw	f0, 16(s0)	! line 1841
	mv	tmp, ra	! line 1841
	sw	tmp, 4(sp)	! line 1841
	addi	sp, sp, 8	! line 1841
	jal	ra, write_rgb_element_int.2914	! line 1841
	subi	sp, sp, 8	! line 1841
	lw	tmp, 4(sp)	! line 1841
	mv	ra, tmp	! line 1841
	li	s0, 10	! line 1842
	jal	x0, 	min_caml_print_char	! line 1842
beq_else.9409:
	flw	f0, 0(s1)	! line 1844
	sw	s1, 0(sp)	! line 1844
	mv	tmp, ra	! line 1844
	sw	tmp, 4(sp)	! line 1844
	addi	sp, sp, 8	! line 1844
	jal	ra, write_rgb_element_char.2916	! line 1844
	subi	sp, sp, 8	! line 1844
	lw	tmp, 4(sp)	! line 1844
	mv	ra, tmp	! line 1844
	lw	s0, 0(sp)	! line 1845
	flw	f0, 8(s0)	! line 1845
	mv	tmp, ra	! line 1845
	sw	tmp, 4(sp)	! line 1845
	addi	sp, sp, 8	! line 1845
	jal	ra, write_rgb_element_char.2916	! line 1845
	subi	sp, sp, 8	! line 1845
	lw	tmp, 4(sp)	! line 1845
	mv	ra, tmp	! line 1845
	lw	s0, 0(sp)	! line 1846
	flw	f0, 16(s0)	! line 1846
	jal	x0, 	write_rgb_element_char.2916	! line 1846
pretrace_diffuse_rays.2920:
	lw	s2, 12(t7)	! line 0
	lw	t0, 8(t7)	! line 0
	lw	t1, 4(t7)	! line 0
	li	t2, 4	! line 1856
	blt	t2, s1, bge_else.9410	! line 1856-1879
	sw	t7, 0(sp)	! line 1859
	sw	s2, 4(sp)	! line 1859
	sw	t0, 8(sp)	! line 1859
	sw	t1, 12(sp)	! line 1859
	sw	s1, 16(sp)	! line 1859
	sw	s0, 20(sp)	! line 1859
	mv	tmp, ra	! line 1859
	sw	tmp, 28(sp)	! line 1859
	addi	sp, sp, 32	! line 1859
	jal	ra, get_surface_id.2896	! line 1859
	subi	sp, sp, 32	! line 1859
	lw	tmp, 28(sp)	! line 1859
	mv	ra, tmp	! line 1859
	li	s1, 0	! line 1860
	blt	s0, s1, bge_else.9411	! line 1860-1878
	lw	s0, 20(sp)	! line 1862
	mv	tmp, ra	! line 1862
	sw	tmp, 28(sp)	! line 1862
	addi	sp, sp, 32	! line 1862
	jal	ra, p_calc_diffuse.2625	! line 1862
	subi	sp, sp, 32	! line 1862
	lw	tmp, 28(sp)	! line 1862
	mv	ra, tmp	! line 1862
	lw	s1, 16(sp)	! line 1863
	slli	s2, s1, 2	! line 1863
	add	t0, s0, s2	! line 1863
	add	s0, s0, s2	! line 1863
	li	s0, 0	! line 1863-1876
	bne	t0, s0, beq_else.9412	! line 1863-1876
	jal	x0, beq_cont.9413	! line 1863-1876
beq_else.9412:
	lw	s0, 20(sp)	! line 1864
	mv	tmp, ra	! line 1864
	sw	tmp, 28(sp)	! line 1864
	addi	sp, sp, 32	! line 1864
	jal	ra, p_group_id.2631	! line 1864
	subi	sp, sp, 32	! line 1864
	lw	tmp, 28(sp)	! line 1864
	mv	ra, tmp	! line 1864
	lw	s1, 12(sp)	! line 1865
	sw	s0, 24(sp)	! line 1865
	mv	tmp, ra	! line 1865
	mv	s0, s1	! line 1865
	sw	tmp, 28(sp)	! line 1865
	addi	sp, sp, 32	! line 1865
	jal	ra, vecbzero.2547	! line 1865
	subi	sp, sp, 32	! line 1865
	lw	tmp, 28(sp)	! line 1865
	mv	ra, tmp	! line 1865
	lw	s0, 20(sp)	! line 1868
	mv	tmp, ra	! line 1868
	sw	tmp, 28(sp)	! line 1868
	addi	sp, sp, 32	! line 1868
	jal	ra, p_nvectors.2636	! line 1868
	subi	sp, sp, 32	! line 1868
	lw	tmp, 28(sp)	! line 1868
	mv	ra, tmp	! line 1868
	lw	s1, 20(sp)	! line 1869
	sw	s0, 28(sp)	! line 1869
	mv	tmp, ra	! line 1869
	mv	s0, s1	! line 1869
	sw	tmp, 36(sp)	! line 1869
	addi	sp, sp, 40	! line 1869
	jal	ra, p_intersection_points.2621	! line 1869
	subi	sp, sp, 40	! line 1869
	lw	tmp, 36(sp)	! line 1869
	mv	ra, tmp	! line 1869
	lw	s1, 24(sp)	! line 1871
	slli	s1, s1, 2	! line 1871
	lw	s2, 8(sp)	! line 1871
	add	t0, s2, s1	! line 1871
	add	s1, s2, s1	! line 1871
	lw	s1, 16(sp)	! line 1872
	slli	s2, s1, 2	! line 1872
	lw	t1, 28(sp)	! line 1872
	add	t2, t1, s2	! line 1872
	add	s2, t1, s2	! line 1872
	slli	s2, s1, 2	! line 1873
	add	t1, s0, s2	! line 1873
	add	s0, s0, s2	! line 1873
	lw	t7, 4(sp)	! line 1870-1873
	mv	tmp, ra	! line 1870-1873
	mv	s2, t1	! line 1870-1873
	mv	s1, t2	! line 1870-1873
	mv	s0, t0	! line 1870-1873
	sw	tmp, 36(sp)	! line 1870-1873
	addi	sp, sp, 40	! line 1870-1873
	lw	tmp, 0(t7)	! line 1870-1873
	jalr	ra, 0(tmp)	! line 1870-1873
	subi	sp, sp, 40	! line 1870-1873
	lw	tmp, 36(sp)	! line 1870-1873
	mv	ra, tmp	! line 1870-1873
	lw	s0, 20(sp)	! line 1874
	mv	tmp, ra	! line 1874
	sw	tmp, 36(sp)	! line 1874
	addi	sp, sp, 40	! line 1874
	jal	ra, p_received_ray_20percent.2629	! line 1874
	subi	sp, sp, 40	! line 1874
	lw	tmp, 36(sp)	! line 1874
	mv	ra, tmp	! line 1874
	lw	s1, 16(sp)	! line 1875
	slli	s2, s1, 2	! line 1875
	add	t0, s0, s2	! line 1875
	add	s0, s0, s2	! line 1875
	lw	s0, 12(sp)	! line 1875
	mv	tmp, ra	! line 1875
	mv	s1, s0	! line 1875
	mv	s0, t0	! line 1875
	sw	tmp, 36(sp)	! line 1875
	addi	sp, sp, 40	! line 1875
	jal	ra, veccpy.2549	! line 1875
	subi	sp, sp, 40	! line 1875
	lw	tmp, 36(sp)	! line 1875
	mv	ra, tmp	! line 1875
beq_cont.9413:
	lw	s0, 16(sp)	! line 1877
	addi	s1, s0, 1	! line 1877
	lw	s0, 20(sp)	! line 1877
	lw	t7, 0(sp)	! line 1877
	lw	t6, 0(t7)	! line 1877
	jalr	x0, 0(t6)	! line 1877
bge_else.9411:
	ret
bge_else.9410:
	ret
pretrace_pixels.2923:
	lw	t0, 36(t7)	! line 0
	lw	t1, 32(t7)	! line 0
	lw	t2, 28(t7)	! line 0
	lw	t3, 24(t7)	! line 0
	lw	t4, 20(t7)	! line 0
	lw	t5, 16(t7)	! line 0
	lw	t6, 12(t7)	! line 0
	sw	s2, 0(sp)	! line 0
	lw	s2, 8(t7)	! line 0
	sw	t7, 4(sp)	! line 0
	lw	t7, 4(t7)	! line 0
	sw	s2, 8(sp)	! line 1885
	li	s2, 0	! line 1885
	blt	s1, s2, bge_else.9416	! line 1885-1905
	flw	f3, 0(t4)	! line 1887
	lw	s2, 0(t7)	! line 1887
	sub	s2, s1, s2	! line 1887
	sw	t1, 12(sp)	! line 1887
	sw	s0, 16(sp)	! line 1887
	sw	s1, 20(sp)	! line 1887
	sw	t0, 24(sp)	! line 1887
	sw	t2, 28(sp)	! line 1887
	sw	t5, 32(sp)	! line 1887
	fsw	f2, 40(sp)	! line 1887
	fsw	f1, 48(sp)	! line 1887
	sw	t6, 56(sp)	! line 1887
	fsw	f0, 64(sp)	! line 1887
	sw	t3, 72(sp)	! line 1887
	fsw	f3, 80(sp)	! line 1887
	mv	tmp, ra	! line 1887
	mv	s0, s2	! line 1887
	sw	tmp, 92(sp)	! line 1887
	addi	sp, sp, 96	! line 1887
	jal	ra, min_caml_float_of_int	! line 1887
	subi	sp, sp, 96	! line 1887
	lw	tmp, 92(sp)	! line 1887
	mv	ra, tmp	! line 1887
	flw	f1, 80(sp)	! line 1887
	fmul	f0, f1, f0	! line 1887
	lw	s0, 72(sp)	! line 1888
	flw	f1, 0(s0)	! line 1888
	fmul	f1, f1, f0	! line 1888
	flw	f2, 64(sp)	! line 1888
	fadd	f1, f1, f2	! line 1888
	lw	s1, 56(sp)	! line 1888
	fsw	f1, 0(s1)	! line 1888
	flw	f1, 8(s0)	! line 1889
	fmul	f1, f1, f0	! line 1889
	flw	f3, 48(sp)	! line 1889
	fadd	f1, f1, f3	! line 1889
	fsw	f1, 8(s1)	! line 1889
	flw	f1, 16(s0)	! line 1890
	fmul	f0, f1, f0	! line 1890
	flw	f1, 40(sp)	! line 1890
	fadd	f0, f0, f1	! line 1890
	fsw	f0, 16(s1)	! line 1890
	li	s0, 0	! line 1891
	mv	tmp, ra	! line 1891
	mv	t6, s1	! line 1891
	mv	s1, s0	! line 1891
	mv	s0, t6	! line 1891
	sw	tmp, 92(sp)	! line 1891
	addi	sp, sp, 96	! line 1891
	jal	ra, vecunit_sgn.2552	! line 1891
	subi	sp, sp, 96	! line 1891
	lw	tmp, 92(sp)	! line 1891
	mv	ra, tmp	! line 1891
	lw	s0, 32(sp)	! line 1892
	mv	tmp, ra	! line 1892
	sw	tmp, 92(sp)	! line 1892
	addi	sp, sp, 96	! line 1892
	jal	ra, vecbzero.2547	! line 1892
	subi	sp, sp, 96	! line 1892
	lw	tmp, 92(sp)	! line 1892
	mv	ra, tmp	! line 1892
	lw	s0, 28(sp)	! line 1893
	lw	s1, 24(sp)	! line 1893
	mv	tmp, ra	! line 1893
	sw	tmp, 92(sp)	! line 1893
	addi	sp, sp, 96	! line 1893
	jal	ra, veccpy.2549	! line 1893
	subi	sp, sp, 96	! line 1893
	lw	tmp, 92(sp)	! line 1893
	mv	ra, tmp	! line 1893
	li	s0, 0	! line 1896
	li	tmp, l.6138
	flw	f0, 0(tmp)	! line 1896
	lw	s1, 20(sp)	! line 1896
	slli	s2, s1, 2	! line 1896
	lw	t0, 16(sp)	! line 1896
	add	t1, t0, s2	! line 1896
	add	s2, t0, s2	! line 1896
	li	tmp, l.6142
	flw	f1, 0(tmp)	! line 1896
	lw	s2, 56(sp)	! line 1896
	lw	t7, 12(sp)	! line 1896
	mv	tmp, ra	! line 1896
	mv	s1, s2	! line 1896
	mv	s2, t1	! line 1896
	sw	tmp, 92(sp)	! line 1896
	addi	sp, sp, 96	! line 1896
	lw	tmp, 0(t7)	! line 1896
	jalr	ra, 0(tmp)	! line 1896
	subi	sp, sp, 96	! line 1896
	lw	tmp, 92(sp)	! line 1896
	mv	ra, tmp	! line 1896
	lw	s0, 20(sp)	! line 1897
	slli	s1, s0, 2	! line 1897
	lw	s2, 16(sp)	! line 1897
	add	t0, s2, s1	! line 1897
	add	s1, s2, s1	! line 1897
	mv	tmp, ra	! line 1897
	mv	s0, t0	! line 1897
	sw	tmp, 92(sp)	! line 1897
	addi	sp, sp, 96	! line 1897
	jal	ra, p_rgb.2619	! line 1897
	subi	sp, sp, 96	! line 1897
	lw	tmp, 92(sp)	! line 1897
	mv	ra, tmp	! line 1897
	lw	s1, 32(sp)	! line 1897
	mv	tmp, ra	! line 1897
	sw	tmp, 92(sp)	! line 1897
	addi	sp, sp, 96	! line 1897
	jal	ra, veccpy.2549	! line 1897
	subi	sp, sp, 96	! line 1897
	lw	tmp, 92(sp)	! line 1897
	mv	ra, tmp	! line 1897
	lw	s0, 20(sp)	! line 1898
	slli	s1, s0, 2	! line 1898
	lw	s2, 16(sp)	! line 1898
	add	t0, s2, s1	! line 1898
	add	s1, s2, s1	! line 1898
	lw	s1, 0(sp)	! line 1898
	mv	tmp, ra	! line 1898
	mv	s0, t0	! line 1898
	sw	tmp, 92(sp)	! line 1898
	addi	sp, sp, 96	! line 1898
	jal	ra, p_set_group_id.2633	! line 1898
	subi	sp, sp, 96	! line 1898
	lw	tmp, 92(sp)	! line 1898
	mv	ra, tmp	! line 1898
	lw	s0, 20(sp)	! line 1901
	slli	s1, s0, 2	! line 1901
	lw	s2, 16(sp)	! line 1901
	add	t0, s2, s1	! line 1901
	add	s1, s2, s1	! line 1901
	li	s1, 0	! line 1901
	lw	t7, 8(sp)	! line 1901
	mv	tmp, ra	! line 1901
	mv	s0, t0	! line 1901
	sw	tmp, 92(sp)	! line 1901
	addi	sp, sp, 96	! line 1901
	lw	tmp, 0(t7)	! line 1901
	jalr	ra, 0(tmp)	! line 1901
	subi	sp, sp, 96	! line 1901
	lw	tmp, 92(sp)	! line 1901
	mv	ra, tmp	! line 1901
	li	s1, 1	! line 1903
	lw	s0, 20(sp)	! line 1903
	subi	s0, s0, 1	! line 1903
	lw	s2, 0(sp)	! line 1903
	sw	s0, 88(sp)	! line 1903
	mv	tmp, ra	! line 1903
	mv	s0, s2	! line 1903
	sw	tmp, 92(sp)	! line 1903
	addi	sp, sp, 96	! line 1903
	jal	ra, add_mod5.2536	! line 1903
	subi	sp, sp, 96	! line 1903
	lw	tmp, 92(sp)	! line 1903
	mv	s2, s0	! line 1903
	mv	ra, tmp	! line 1903
	flw	f0, 64(sp)	! line 1903
	flw	f1, 48(sp)	! line 1903
	flw	f2, 40(sp)	! line 1903
	lw	s0, 16(sp)	! line 1903
	lw	s1, 88(sp)	! line 1903
	lw	t7, 4(sp)	! line 1903
	lw	t6, 0(t7)	! line 1903
	jalr	x0, 0(t6)	! line 1903
bge_else.9416:
	ret
pretrace_line.2930:
	lw	t0, 24(t7)	! line 0
	lw	t1, 20(t7)	! line 0
	lw	t2, 16(t7)	! line 0
	lw	t3, 12(t7)	! line 0
	lw	t4, 8(t7)	! line 0
	lw	t5, 4(t7)	! line 0
	flw	f0, 0(t2)	! line 1910
	lw	t2, 4(t5)	! line 1910
	sub	s1, s1, t2	! line 1910
	sw	s2, 0(sp)	! line 1910
	sw	s0, 4(sp)	! line 1910
	sw	t3, 8(sp)	! line 1910
	sw	t4, 12(sp)	! line 1910
	sw	t0, 16(sp)	! line 1910
	sw	t1, 20(sp)	! line 1910
	fsw	f0, 24(sp)	! line 1910
	mv	tmp, ra	! line 1910
	mv	s0, s1	! line 1910
	sw	tmp, 36(sp)	! line 1910
	addi	sp, sp, 40	! line 1910
	jal	ra, min_caml_float_of_int	! line 1910
	subi	sp, sp, 40	! line 1910
	lw	tmp, 36(sp)	! line 1910
	mv	ra, tmp	! line 1910
	flw	f1, 24(sp)	! line 1910
	fmul	f0, f1, f0	! line 1910
	lw	s0, 20(sp)	! line 1913
	flw	f1, 0(s0)	! line 1913
	fmul	f1, f1, f0	! line 1913
	lw	s1, 16(sp)	! line 1913
	flw	f2, 0(s1)	! line 1913
	fadd	f1, f1, f2	! line 1913
	flw	f2, 8(s0)	! line 1914
	fmul	f2, f2, f0	! line 1914
	flw	f3, 8(s1)	! line 1914
	fadd	f2, f2, f3	! line 1914
	flw	f3, 16(s0)	! line 1915
	fmul	f0, f3, f0	! line 1915
	flw	f3, 16(s1)	! line 1915
	fadd	f0, f0, f3	! line 1915
	lw	s0, 12(sp)	! line 1916
	lw	s0, 0(s0)	! line 1916
	subi	s1, s0, 1	! line 1916
	lw	s0, 4(sp)	! line 1916
	lw	s2, 0(sp)	! line 1916
	lw	t7, 8(sp)	! line 1916
	fmv	f31, f2	! line 1916
	fmv	f2, f0	! line 1916
	fmv	f0, f1	! line 1916
	fmv	f1, f31	! line 1916
	lw	t6, 0(t7)	! line 1916
	jalr	x0, 0(t6)	! line 1916
scan_pixel.2934:
	lw	t3, 24(t7)	! line 0
	lw	t4, 20(t7)	! line 0
	lw	t5, 16(t7)	! line 0
	lw	t6, 12(t7)	! line 0
	sw	t2, 0(sp)	! line 0
	lw	t2, 8(t7)	! line 0
	sw	t7, 4(sp)	! line 0
	lw	t7, 4(t7)	! line 0
	lw	t2, 0(t2)	! line 1924
	blt	s0, t2, bge_else.9421	! line 1924-1939
	ret
bge_else.9421:
	slli	t2, s0, 2	! line 1927
	sw	t3, 8(sp)	! line 1927
	add	t3, t0, t2	! line 1927
	add	t2, t0, t2	! line 1927
	sw	s2, 12(sp)	! line 1927
	sw	t4, 16(sp)	! line 1927
	sw	t7, 20(sp)	! line 1927
	sw	t0, 24(sp)	! line 1927
	sw	t1, 28(sp)	! line 1927
	sw	s1, 32(sp)	! line 1927
	sw	s0, 36(sp)	! line 1927
	sw	t6, 40(sp)	! line 1927
	sw	t5, 44(sp)	! line 1927
	mv	tmp, ra	! line 1927
	mv	s0, t3	! line 1927
	sw	tmp, 52(sp)	! line 1927
	addi	sp, sp, 56	! line 1927
	jal	ra, p_rgb.2619	! line 1927
	subi	sp, sp, 56	! line 1927
	lw	tmp, 52(sp)	! line 1927
	mv	s1, s0	! line 1927
	mv	ra, tmp	! line 1927
	lw	s0, 44(sp)	! line 1927
	mv	tmp, ra	! line 1927
	sw	tmp, 52(sp)	! line 1927
	addi	sp, sp, 56	! line 1927
	jal	ra, veccpy.2549	! line 1927
	subi	sp, sp, 56	! line 1927
	lw	tmp, 52(sp)	! line 1927
	mv	ra, tmp	! line 1927
	lw	s0, 36(sp)	! line 1930
	lw	s1, 32(sp)	! line 1930
	lw	s2, 28(sp)	! line 1930
	lw	t7, 40(sp)	! line 1930
	mv	tmp, ra	! line 1930
	sw	tmp, 52(sp)	! line 1930
	addi	sp, sp, 56	! line 1930
	lw	tmp, 0(t7)	! line 1930
	jalr	ra, 0(tmp)	! line 1930
	subi	sp, sp, 56	! line 1930
	lw	tmp, 52(sp)	! line 1930
	mv	ra, tmp	! line 1930
	li	s1, 0	! line 1930-1933
	bne	s0, s1, beq_else.9423	! line 1930-1933
	lw	s0, 36(sp)	! line 1933
	slli	s2, s0, 2	! line 1933
	lw	t0, 24(sp)	! line 1933
	add	t1, t0, s2	! line 1933
	add	s2, t0, s2	! line 1933
	lw	t7, 20(sp)	! line 1933
	mv	tmp, ra	! line 1933
	mv	s0, t1	! line 1933
	sw	tmp, 52(sp)	! line 1933
	addi	sp, sp, 56	! line 1933
	lw	tmp, 0(t7)	! line 1933
	jalr	ra, 0(tmp)	! line 1933
	subi	sp, sp, 56	! line 1933
	lw	tmp, 52(sp)	! line 1933
	mv	ra, tmp	! line 1933
	jal	x0, beq_cont.9424	! line 1930-1933
beq_else.9423:
	lw	s0, 36(sp)	! line 1931
	lw	s2, 32(sp)	! line 1931
	lw	t0, 12(sp)	! line 1931
	lw	t1, 24(sp)	! line 1931
	lw	t2, 28(sp)	! line 1931
	lw	t7, 16(sp)	! line 1931
	mv	tmp, ra	! line 1931
	mv	t6, t2	! line 1931
	mv	t2, s1	! line 1931
	mv	s1, s2	! line 1931
	mv	s2, t0	! line 1931
	mv	t0, t1	! line 1931
	mv	t1, t6	! line 1931
	sw	tmp, 52(sp)	! line 1931
	addi	sp, sp, 56	! line 1931
	lw	tmp, 0(t7)	! line 1931
	jalr	ra, 0(tmp)	! line 1931
	subi	sp, sp, 56	! line 1931
	lw	tmp, 52(sp)	! line 1931
	mv	ra, tmp	! line 1931
beq_cont.9424:
	lw	s0, 0(sp)	! line 1936
	lw	t7, 8(sp)	! line 1936
	mv	tmp, ra	! line 1936
	sw	tmp, 52(sp)	! line 1936
	addi	sp, sp, 56	! line 1936
	lw	tmp, 0(t7)	! line 1936
	jalr	ra, 0(tmp)	! line 1936
	subi	sp, sp, 56	! line 1936
	lw	tmp, 52(sp)	! line 1936
	mv	ra, tmp	! line 1936
	lw	s0, 36(sp)	! line 1938
	addi	s0, s0, 1	! line 1938
	lw	s1, 32(sp)	! line 1938
	lw	s2, 12(sp)	! line 1938
	lw	t0, 24(sp)	! line 1938
	lw	t1, 28(sp)	! line 1938
	lw	t2, 0(sp)	! line 1938
	lw	t7, 4(sp)	! line 1938
	lw	t6, 0(t7)	! line 1938
	jalr	x0, 0(t6)	! line 1938
scan_line.2941:
	lw	t3, 12(t7)	! line 0
	lw	t4, 8(t7)	! line 0
	lw	t5, 4(t7)	! line 0
	lw	t5, 4(t5)	! line 1945
	blt	s0, t5, bge_else.9425	! line 1945-1952
	ret
bge_else.9425:
	subi	t5, t5, 1	! line 1947
	sw	t7, 0(sp)	! line 1947-1949
	sw	t1, 4(sp)	! line 1947-1949
	sw	t2, 8(sp)	! line 1947-1949
	sw	t0, 12(sp)	! line 1947-1949
	sw	s2, 16(sp)	! line 1947-1949
	sw	s1, 20(sp)	! line 1947-1949
	sw	s0, 24(sp)	! line 1947-1949
	sw	t3, 28(sp)	! line 1947-1949
	blt	s0, t5, bge_else.9427	! line 1947-1949
	jal	x0, bge_cont.9428	! line 1947-1949
bge_else.9427:
	addi	t5, s0, 1	! line 1948
	mv	tmp, ra	! line 1948
	mv	s2, t1	! line 1948
	mv	s1, t5	! line 1948
	mv	s0, t0	! line 1948
	mv	t7, t4	! line 1948
	sw	tmp, 36(sp)	! line 1948
	addi	sp, sp, 40	! line 1948
	lw	tmp, 0(t7)	! line 1948
	jalr	ra, 0(tmp)	! line 1948
	subi	sp, sp, 40	! line 1948
	lw	tmp, 36(sp)	! line 1948
	mv	ra, tmp	! line 1948
bge_cont.9428:
	li	s0, 0	! line 1950
	lw	s1, 24(sp)	! line 1950
	lw	s2, 20(sp)	! line 1950
	lw	t0, 16(sp)	! line 1950
	lw	t1, 12(sp)	! line 1950
	lw	t2, 8(sp)	! line 1950
	lw	t7, 28(sp)	! line 1950
	mv	tmp, ra	! line 1950
	sw	tmp, 36(sp)	! line 1950
	addi	sp, sp, 40	! line 1950
	lw	tmp, 0(t7)	! line 1950
	jalr	ra, 0(tmp)	! line 1950
	subi	sp, sp, 40	! line 1950
	lw	tmp, 36(sp)	! line 1950
	mv	ra, tmp	! line 1950
	lw	s0, 24(sp)	! line 1951
	addi	s0, s0, 1	! line 1951
	li	s1, 2	! line 1951
	lw	s2, 4(sp)	! line 1951
	sw	s0, 32(sp)	! line 1951
	mv	tmp, ra	! line 1951
	mv	s0, s2	! line 1951
	sw	tmp, 36(sp)	! line 1951
	addi	sp, sp, 40	! line 1951
	jal	ra, add_mod5.2536	! line 1951
	subi	sp, sp, 40	! line 1951
	lw	tmp, 36(sp)	! line 1951
	mv	t1, s0	! line 1951
	mv	ra, tmp	! line 1951
	lw	s0, 32(sp)	! line 1951
	lw	s1, 16(sp)	! line 1951
	lw	s2, 12(sp)	! line 1951
	lw	t0, 20(sp)	! line 1951
	lw	t2, 8(sp)	! line 1951
	lw	t7, 0(sp)	! line 1951
	lw	t6, 0(t7)	! line 1951
	jalr	x0, 0(t6)	! line 1951
create_float5x3array.2948:
	li	s0, 3	! line 1960
	li	tmp, l.6142
	flw	f0, 0(tmp)	! line 1960
	mv	tmp, ra	! line 1960
	sw	tmp, 4(sp)	! line 1960
	addi	sp, sp, 8	! line 1960
	jal	ra, min_caml_create_float_array	! line 1960
	subi	sp, sp, 8	! line 1960
	lw	tmp, 4(sp)	! line 1960
	mv	s1, s0	! line 1960
	mv	ra, tmp	! line 1960
	li	s0, 5	! line 1961
	mv	tmp, ra	! line 1961
	sw	tmp, 4(sp)	! line 1961
	addi	sp, sp, 8	! line 1961
	jal	ra, min_caml_create_array	! line 1961
	subi	sp, sp, 8	! line 1961
	lw	tmp, 4(sp)	! line 1961
	mv	ra, tmp	! line 1961
	li	s1, 3	! line 1962
	li	tmp, l.6142
	flw	f0, 0(tmp)	! line 1962
	sw	s0, 0(sp)	! line 1962
	mv	tmp, ra	! line 1962
	mv	s0, s1	! line 1962
	sw	tmp, 4(sp)	! line 1962
	addi	sp, sp, 8	! line 1962
	jal	ra, min_caml_create_float_array	! line 1962
	subi	sp, sp, 8	! line 1962
	lw	tmp, 4(sp)	! line 1962
	mv	ra, tmp	! line 1962
	lw	s1, 0(sp)	! line 1962
	sw	s0, 4(s1)	! line 1962
	li	s0, 3	! line 1963
	li	tmp, l.6142
	flw	f0, 0(tmp)	! line 1963
	mv	tmp, ra	! line 1963
	sw	tmp, 4(sp)	! line 1963
	addi	sp, sp, 8	! line 1963
	jal	ra, min_caml_create_float_array	! line 1963
	subi	sp, sp, 8	! line 1963
	lw	tmp, 4(sp)	! line 1963
	mv	ra, tmp	! line 1963
	lw	s1, 0(sp)	! line 1963
	sw	s0, 8(s1)	! line 1963
	li	s0, 3	! line 1964
	li	tmp, l.6142
	flw	f0, 0(tmp)	! line 1964
	mv	tmp, ra	! line 1964
	sw	tmp, 4(sp)	! line 1964
	addi	sp, sp, 8	! line 1964
	jal	ra, min_caml_create_float_array	! line 1964
	subi	sp, sp, 8	! line 1964
	lw	tmp, 4(sp)	! line 1964
	mv	ra, tmp	! line 1964
	lw	s1, 0(sp)	! line 1964
	sw	s0, 12(s1)	! line 1964
	li	s0, 3	! line 1965
	li	tmp, l.6142
	flw	f0, 0(tmp)	! line 1965
	mv	tmp, ra	! line 1965
	sw	tmp, 4(sp)	! line 1965
	addi	sp, sp, 8	! line 1965
	jal	ra, min_caml_create_float_array	! line 1965
	subi	sp, sp, 8	! line 1965
	lw	tmp, 4(sp)	! line 1965
	mv	ra, tmp	! line 1965
	lw	s1, 0(sp)	! line 1965
	sw	s0, 16(s1)	! line 1965
	mv	s0, s1	! line 1966
	ret
create_pixel.2950:
	li	s0, 3	! line 1972
	li	tmp, l.6142
	flw	f0, 0(tmp)	! line 1972
	mv	tmp, ra	! line 1972
	sw	tmp, 4(sp)	! line 1972
	addi	sp, sp, 8	! line 1972
	jal	ra, min_caml_create_float_array	! line 1972
	subi	sp, sp, 8	! line 1972
	lw	tmp, 4(sp)	! line 1972
	mv	ra, tmp	! line 1972
	sw	s0, 0(sp)	! line 1973
	mv	tmp, ra	! line 1973
	sw	tmp, 4(sp)	! line 1973
	addi	sp, sp, 8	! line 1973
	jal	ra, create_float5x3array.2948	! line 1973
	subi	sp, sp, 8	! line 1973
	lw	tmp, 4(sp)	! line 1973
	mv	ra, tmp	! line 1973
	li	s1, 5	! line 1974
	li	s2, 0	! line 1974
	sw	s0, 4(sp)	! line 1974
	mv	tmp, ra	! line 1974
	mv	s0, s1	! line 1974
	mv	s1, s2	! line 1974
	sw	tmp, 12(sp)	! line 1974
	addi	sp, sp, 16	! line 1974
	jal	ra, min_caml_create_array	! line 1974
	subi	sp, sp, 16	! line 1974
	lw	tmp, 12(sp)	! line 1974
	mv	ra, tmp	! line 1974
	li	s1, 5	! line 1975
	li	s2, 0	! line 1975
	sw	s0, 8(sp)	! line 1975
	mv	tmp, ra	! line 1975
	mv	s0, s1	! line 1975
	mv	s1, s2	! line 1975
	sw	tmp, 12(sp)	! line 1975
	addi	sp, sp, 16	! line 1975
	jal	ra, min_caml_create_array	! line 1975
	subi	sp, sp, 16	! line 1975
	lw	tmp, 12(sp)	! line 1975
	mv	ra, tmp	! line 1975
	sw	s0, 12(sp)	! line 1976
	mv	tmp, ra	! line 1976
	sw	tmp, 20(sp)	! line 1976
	addi	sp, sp, 24	! line 1976
	jal	ra, create_float5x3array.2948	! line 1976
	subi	sp, sp, 24	! line 1976
	lw	tmp, 20(sp)	! line 1976
	mv	ra, tmp	! line 1976
	sw	s0, 16(sp)	! line 1977
	mv	tmp, ra	! line 1977
	sw	tmp, 20(sp)	! line 1977
	addi	sp, sp, 24	! line 1977
	jal	ra, create_float5x3array.2948	! line 1977
	subi	sp, sp, 24	! line 1977
	lw	tmp, 20(sp)	! line 1977
	mv	ra, tmp	! line 1977
	li	s1, 1	! line 1978
	li	s2, 0	! line 1978
	sw	s0, 20(sp)	! line 1978
	mv	tmp, ra	! line 1978
	mv	s0, s1	! line 1978
	mv	s1, s2	! line 1978
	sw	tmp, 28(sp)	! line 1978
	addi	sp, sp, 32	! line 1978
	jal	ra, min_caml_create_array	! line 1978
	subi	sp, sp, 32	! line 1978
	lw	tmp, 28(sp)	! line 1978
	mv	ra, tmp	! line 1978
	sw	s0, 24(sp)	! line 1979
	mv	tmp, ra	! line 1979
	sw	tmp, 28(sp)	! line 1979
	addi	sp, sp, 32	! line 1979
	jal	ra, create_float5x3array.2948	! line 1979
	subi	sp, sp, 32	! line 1979
	lw	tmp, 28(sp)	! line 1979
	mv	ra, tmp	! line 1979
	mv	s1, hp	! line 1980
	addi	hp, hp, 32	! line 1980
	sw	s0, 28(s1)	! line 1980
	lw	s0, 24(sp)	! line 1980
	sw	s0, 24(s1)	! line 1980
	lw	s0, 20(sp)	! line 1980
	sw	s0, 20(s1)	! line 1980
	lw	s0, 16(sp)	! line 1980
	sw	s0, 16(s1)	! line 1980
	lw	s0, 12(sp)	! line 1980
	sw	s0, 12(s1)	! line 1980
	lw	s0, 8(sp)	! line 1980
	sw	s0, 8(s1)	! line 1980
	lw	s0, 4(sp)	! line 1980
	sw	s0, 4(s1)	! line 1980
	lw	s0, 0(sp)	! line 1980
	sw	s0, 0(s1)	! line 1980
	mv	s0, s1	! line 1980
	ret
init_line_elements.2952:
	li	s2, 0	! line 1985
	blt	s1, s2, bge_else.9429	! line 1985-1989
	sw	s0, 0(sp)	! line 1986
	sw	s1, 4(sp)	! line 1986
	mv	tmp, ra	! line 1986
	sw	tmp, 12(sp)	! line 1986
	addi	sp, sp, 16	! line 1986
	jal	ra, create_pixel.2950	! line 1986
	subi	sp, sp, 16	! line 1986
	lw	tmp, 12(sp)	! line 1986
	mv	ra, tmp	! line 1986
	lw	s0, 4(sp)	! line 1986
	slli	s1, s0, 2	! line 1986
	lw	s2, 0(sp)	! line 1986
	add	x0, s2, s1	! line 1986
	add	s1, s2, s1	! line 1986
	subi	s1, s0, 1	! line 1987
	mv	s0, s2	! line 1987
	jal	x0, 	init_line_elements.2952	! line 1987
bge_else.9429:
	ret
create_pixelline.2955:
	lw	s0, 4(t7)	! line 0
	lw	s1, 0(s0)	! line 1994
	sw	s0, 0(sp)	! line 1994
	sw	s1, 4(sp)	! line 1994
	mv	tmp, ra	! line 1994
	sw	tmp, 12(sp)	! line 1994
	addi	sp, sp, 16	! line 1994
	jal	ra, create_pixel.2950	! line 1994
	subi	sp, sp, 16	! line 1994
	lw	tmp, 12(sp)	! line 1994
	mv	s1, s0	! line 1994
	mv	ra, tmp	! line 1994
	lw	s0, 4(sp)	! line 1994
	mv	tmp, ra	! line 1994
	sw	tmp, 12(sp)	! line 1994
	addi	sp, sp, 16	! line 1994
	jal	ra, min_caml_create_array	! line 1994
	subi	sp, sp, 16	! line 1994
	lw	tmp, 12(sp)	! line 1994
	mv	ra, tmp	! line 1994
	lw	s1, 0(sp)	! line 1995
	lw	s1, 0(s1)	! line 1995
	subi	s1, s1, 2	! line 1995
	jal	x0, 	init_line_elements.2952	! line 1995
tan.2957:
	lw	s0, 8(t7)	! line 0
	lw	s1, 4(t7)	! line 0
	fsw	f0, 0(sp)	! line 2003
	sw	s1, 8(sp)	! line 2003
	mv	tmp, ra	! line 2003
	mv	t7, s0	! line 2003
	sw	tmp, 12(sp)	! line 2003
	addi	sp, sp, 16	! line 2003
	lw	tmp, 0(t7)	! line 2003
	jalr	ra, 0(tmp)	! line 2003
	subi	sp, sp, 16	! line 2003
	lw	tmp, 12(sp)	! line 2003
	mv	ra, tmp	! line 2003
	flw	f1, 0(sp)	! line 2003
	lw	t7, 8(sp)	! line 2003
	fsw	f0, 16(sp)	! line 2003
	mv	tmp, ra	! line 2003
	fmv	f0, f1	! line 2003
	sw	tmp, 28(sp)	! line 2003
	addi	sp, sp, 32	! line 2003
	lw	tmp, 0(t7)	! line 2003
	jalr	ra, 0(tmp)	! line 2003
	subi	sp, sp, 32	! line 2003
	lw	tmp, 28(sp)	! line 2003
	mv	ra, tmp	! line 2003
	flw	f1, 16(sp)	! line 2003
	fdiv	f0, f1, f0	! line 2003
	ret
adjust_position.2959:
	lw	s0, 4(t7)	! line 0
	fmul	f0, f0, f0	! line 2008
	li	tmp, l.6600
	flw	f2, 0(tmp)	! line 2008
	fadd	f0, f0, f2	! line 2008
	sw	s0, 0(sp)	! line 2008
	fsw	f1, 8(sp)	! line 2008
	mv	tmp, ra	! line 2008
	sw	tmp, 20(sp)	! line 2008
	addi	sp, sp, 24	! line 2008
	jal	ra, sqrt.2497	! line 2008
	subi	sp, sp, 24	! line 2008
	lw	tmp, 20(sp)	! line 2008
	mv	ra, tmp	! line 2008
	li	tmp, l.6138
	flw	f1, 0(tmp)	! line 2009
	fdiv	f1, f1, f0	! line 2009
	fsw	f0, 16(sp)	! line 2010
	mv	tmp, ra	! line 2010
	fmv	f0, f1	! line 2010
	sw	tmp, 28(sp)	! line 2010
	addi	sp, sp, 32	! line 2010
	jal	ra, atan.2495	! line 2010
	subi	sp, sp, 32	! line 2010
	lw	tmp, 28(sp)	! line 2010
	mv	ra, tmp	! line 2010
	flw	f1, 8(sp)	! line 2011
	fmul	f0, f1, f0	! line 2011
	lw	t7, 0(sp)	! line 2011
	mv	tmp, ra	! line 2011
	sw	tmp, 28(sp)	! line 2011
	addi	sp, sp, 32	! line 2011
	lw	tmp, 0(t7)	! line 2011
	jalr	ra, 0(tmp)	! line 2011
	subi	sp, sp, 32	! line 2011
	lw	tmp, 28(sp)	! line 2011
	mv	ra, tmp	! line 2011
	flw	f1, 16(sp)	! line 2012
	fmul	f0, f0, f1	! line 2012
	ret
calc_dirvec.2962:
	lw	t0, 8(t7)	! line 0
	lw	t1, 4(t7)	! line 0
	li	t2, 5	! line 2017
	blt	s0, t2, bge_else.9432	! line 2017-2033
	sw	s2, 0(sp)	! line 2018
	sw	t0, 4(sp)	! line 2018
	sw	s1, 8(sp)	! line 2018
	fsw	f0, 16(sp)	! line 2018
	fsw	f1, 24(sp)	! line 2018
	mv	tmp, ra	! line 2018
	sw	tmp, 36(sp)	! line 2018
	addi	sp, sp, 40	! line 2018
	jal	ra, min_caml_fsqr	! line 2018
	subi	sp, sp, 40	! line 2018
	lw	tmp, 36(sp)	! line 2018
	mv	ra, tmp	! line 2018
	flw	f1, 24(sp)	! line 2018
	fsw	f0, 32(sp)	! line 2018
	mv	tmp, ra	! line 2018
	fmv	f0, f1	! line 2018
	sw	tmp, 44(sp)	! line 2018
	addi	sp, sp, 48	! line 2018
	jal	ra, min_caml_fsqr	! line 2018
	subi	sp, sp, 48	! line 2018
	lw	tmp, 44(sp)	! line 2018
	mv	ra, tmp	! line 2018
	flw	f1, 32(sp)	! line 2018
	fadd	f0, f1, f0	! line 2018
	li	tmp, l.6138
	flw	f1, 0(tmp)	! line 2018
	fadd	f0, f0, f1	! line 2018
	mv	tmp, ra	! line 2018
	sw	tmp, 44(sp)	! line 2018
	addi	sp, sp, 48	! line 2018
	jal	ra, sqrt.2497	! line 2018
	subi	sp, sp, 48	! line 2018
	lw	tmp, 44(sp)	! line 2018
	mv	ra, tmp	! line 2018
	flw	f1, 16(sp)	! line 2019
	fdiv	f1, f1, f0	! line 2019
	flw	f2, 24(sp)	! line 2020
	fdiv	f2, f2, f0	! line 2020
	li	tmp, l.6138
	flw	f3, 0(tmp)	! line 2021
	fdiv	f0, f3, f0	! line 2021
	lw	s0, 8(sp)	! line 2024
	slli	s0, s0, 2	! line 2024
	lw	s1, 4(sp)	! line 2024
	add	s2, s1, s0	! line 2024
	add	s0, s1, s0	! line 2024
	lw	s0, 0(sp)	! line 2025
	slli	s1, s0, 2	! line 2025
	add	t0, s2, s1	! line 2025
	add	s1, s2, s1	! line 2025
	sw	s2, 40(sp)	! line 2025
	fsw	f0, 48(sp)	! line 2025
	fsw	f2, 56(sp)	! line 2025
	fsw	f1, 64(sp)	! line 2025
	mv	tmp, ra	! line 2025
	mv	s0, t0	! line 2025
	sw	tmp, 76(sp)	! line 2025
	addi	sp, sp, 80	! line 2025
	jal	ra, d_vec.2638	! line 2025
	subi	sp, sp, 80	! line 2025
	lw	tmp, 76(sp)	! line 2025
	mv	ra, tmp	! line 2025
	flw	f0, 64(sp)	! line 2025
	flw	f1, 56(sp)	! line 2025
	flw	f2, 48(sp)	! line 2025
	mv	tmp, ra	! line 2025
	sw	tmp, 76(sp)	! line 2025
	addi	sp, sp, 80	! line 2025
	jal	ra, vecset.2539	! line 2025
	subi	sp, sp, 80	! line 2025
	lw	tmp, 76(sp)	! line 2025
	mv	ra, tmp	! line 2025
	lw	s0, 0(sp)	! line 2026
	addi	s1, s0, 40	! line 2026
	slli	s1, s1, 2	! line 2026
	lw	s2, 40(sp)	! line 2026
	add	t0, s2, s1	! line 2026
	add	s1, s2, s1	! line 2026
	mv	tmp, ra	! line 2026
	mv	s0, t0	! line 2026
	sw	tmp, 76(sp)	! line 2026
	addi	sp, sp, 80	! line 2026
	jal	ra, d_vec.2638	! line 2026
	subi	sp, sp, 80	! line 2026
	lw	tmp, 76(sp)	! line 2026
	mv	ra, tmp	! line 2026
	flw	f0, 56(sp)	! line 2026
	sw	s0, 72(sp)	! line 2026
	mv	tmp, ra	! line 2026
	sw	tmp, 76(sp)	! line 2026
	addi	sp, sp, 80	! line 2026
	jal	ra, min_caml_fneg	! line 2026
	subi	sp, sp, 80	! line 2026
	lw	tmp, 76(sp)	! line 2026
	fmv	f2, f0	! line 2026
	mv	ra, tmp	! line 2026
	flw	f0, 64(sp)	! line 2026
	flw	f1, 48(sp)	! line 2026
	lw	s0, 72(sp)	! line 2026
	mv	tmp, ra	! line 2026
	sw	tmp, 76(sp)	! line 2026
	addi	sp, sp, 80	! line 2026
	jal	ra, vecset.2539	! line 2026
	subi	sp, sp, 80	! line 2026
	lw	tmp, 76(sp)	! line 2026
	mv	ra, tmp	! line 2026
	lw	s0, 0(sp)	! line 2027
	addi	s1, s0, 80	! line 2027
	slli	s1, s1, 2	! line 2027
	lw	s2, 40(sp)	! line 2027
	add	t0, s2, s1	! line 2027
	add	s1, s2, s1	! line 2027
	mv	tmp, ra	! line 2027
	mv	s0, t0	! line 2027
	sw	tmp, 76(sp)	! line 2027
	addi	sp, sp, 80	! line 2027
	jal	ra, d_vec.2638	! line 2027
	subi	sp, sp, 80	! line 2027
	lw	tmp, 76(sp)	! line 2027
	mv	ra, tmp	! line 2027
	flw	f0, 64(sp)	! line 2027
	sw	s0, 76(sp)	! line 2027
	mv	tmp, ra	! line 2027
	sw	tmp, 84(sp)	! line 2027
	addi	sp, sp, 88	! line 2027
	jal	ra, min_caml_fneg	! line 2027
	subi	sp, sp, 88	! line 2027
	lw	tmp, 84(sp)	! line 2027
	mv	ra, tmp	! line 2027
	flw	f1, 56(sp)	! line 2027
	fsw	f0, 80(sp)	! line 2027
	mv	tmp, ra	! line 2027
	fmv	f0, f1	! line 2027
	sw	tmp, 92(sp)	! line 2027
	addi	sp, sp, 96	! line 2027
	jal	ra, min_caml_fneg	! line 2027
	subi	sp, sp, 96	! line 2027
	lw	tmp, 92(sp)	! line 2027
	fmv	f2, f0	! line 2027
	mv	ra, tmp	! line 2027
	flw	f0, 48(sp)	! line 2027
	flw	f1, 80(sp)	! line 2027
	lw	s0, 76(sp)	! line 2027
	mv	tmp, ra	! line 2027
	sw	tmp, 92(sp)	! line 2027
	addi	sp, sp, 96	! line 2027
	jal	ra, vecset.2539	! line 2027
	subi	sp, sp, 96	! line 2027
	lw	tmp, 92(sp)	! line 2027
	mv	ra, tmp	! line 2027
	lw	s0, 0(sp)	! line 2028
	addi	s1, s0, 1	! line 2028
	slli	s1, s1, 2	! line 2028
	lw	s2, 40(sp)	! line 2028
	add	t0, s2, s1	! line 2028
	add	s1, s2, s1	! line 2028
	mv	tmp, ra	! line 2028
	mv	s0, t0	! line 2028
	sw	tmp, 92(sp)	! line 2028
	addi	sp, sp, 96	! line 2028
	jal	ra, d_vec.2638	! line 2028
	subi	sp, sp, 96	! line 2028
	lw	tmp, 92(sp)	! line 2028
	mv	ra, tmp	! line 2028
	flw	f0, 64(sp)	! line 2028
	sw	s0, 88(sp)	! line 2028
	mv	tmp, ra	! line 2028
	sw	tmp, 92(sp)	! line 2028
	addi	sp, sp, 96	! line 2028
	jal	ra, min_caml_fneg	! line 2028
	subi	sp, sp, 96	! line 2028
	lw	tmp, 92(sp)	! line 2028
	mv	ra, tmp	! line 2028
	flw	f1, 56(sp)	! line 2028
	fsw	f0, 96(sp)	! line 2028
	mv	tmp, ra	! line 2028
	fmv	f0, f1	! line 2028
	sw	tmp, 108(sp)	! line 2028
	addi	sp, sp, 112	! line 2028
	jal	ra, min_caml_fneg	! line 2028
	subi	sp, sp, 112	! line 2028
	lw	tmp, 108(sp)	! line 2028
	mv	ra, tmp	! line 2028
	flw	f1, 48(sp)	! line 2028
	fsw	f0, 104(sp)	! line 2028
	mv	tmp, ra	! line 2028
	fmv	f0, f1	! line 2028
	sw	tmp, 116(sp)	! line 2028
	addi	sp, sp, 120	! line 2028
	jal	ra, min_caml_fneg	! line 2028
	subi	sp, sp, 120	! line 2028
	lw	tmp, 116(sp)	! line 2028
	fmv	f2, f0	! line 2028
	mv	ra, tmp	! line 2028
	flw	f0, 96(sp)	! line 2028
	flw	f1, 104(sp)	! line 2028
	lw	s0, 88(sp)	! line 2028
	mv	tmp, ra	! line 2028
	sw	tmp, 116(sp)	! line 2028
	addi	sp, sp, 120	! line 2028
	jal	ra, vecset.2539	! line 2028
	subi	sp, sp, 120	! line 2028
	lw	tmp, 116(sp)	! line 2028
	mv	ra, tmp	! line 2028
	lw	s0, 0(sp)	! line 2029
	addi	s1, s0, 41	! line 2029
	slli	s1, s1, 2	! line 2029
	lw	s2, 40(sp)	! line 2029
	add	t0, s2, s1	! line 2029
	add	s1, s2, s1	! line 2029
	mv	tmp, ra	! line 2029
	mv	s0, t0	! line 2029
	sw	tmp, 116(sp)	! line 2029
	addi	sp, sp, 120	! line 2029
	jal	ra, d_vec.2638	! line 2029
	subi	sp, sp, 120	! line 2029
	lw	tmp, 116(sp)	! line 2029
	mv	ra, tmp	! line 2029
	flw	f0, 64(sp)	! line 2029
	sw	s0, 112(sp)	! line 2029
	mv	tmp, ra	! line 2029
	sw	tmp, 116(sp)	! line 2029
	addi	sp, sp, 120	! line 2029
	jal	ra, min_caml_fneg	! line 2029
	subi	sp, sp, 120	! line 2029
	lw	tmp, 116(sp)	! line 2029
	mv	ra, tmp	! line 2029
	flw	f1, 48(sp)	! line 2029
	fsw	f0, 120(sp)	! line 2029
	mv	tmp, ra	! line 2029
	fmv	f0, f1	! line 2029
	sw	tmp, 132(sp)	! line 2029
	addi	sp, sp, 136	! line 2029
	jal	ra, min_caml_fneg	! line 2029
	subi	sp, sp, 136	! line 2029
	lw	tmp, 132(sp)	! line 2029
	fmv	f1, f0	! line 2029
	mv	ra, tmp	! line 2029
	flw	f0, 120(sp)	! line 2029
	flw	f2, 56(sp)	! line 2029
	lw	s0, 112(sp)	! line 2029
	mv	tmp, ra	! line 2029
	sw	tmp, 132(sp)	! line 2029
	addi	sp, sp, 136	! line 2029
	jal	ra, vecset.2539	! line 2029
	subi	sp, sp, 136	! line 2029
	lw	tmp, 132(sp)	! line 2029
	mv	ra, tmp	! line 2029
	lw	s0, 0(sp)	! line 2030
	addi	s0, s0, 81	! line 2030
	slli	s0, s0, 2	! line 2030
	lw	s1, 40(sp)	! line 2030
	add	s2, s1, s0	! line 2030
	add	s0, s1, s0	! line 2030
	mv	tmp, ra	! line 2030
	mv	s0, s2	! line 2030
	sw	tmp, 132(sp)	! line 2030
	addi	sp, sp, 136	! line 2030
	jal	ra, d_vec.2638	! line 2030
	subi	sp, sp, 136	! line 2030
	lw	tmp, 132(sp)	! line 2030
	mv	ra, tmp	! line 2030
	flw	f0, 48(sp)	! line 2030
	sw	s0, 128(sp)	! line 2030
	mv	tmp, ra	! line 2030
	sw	tmp, 132(sp)	! line 2030
	addi	sp, sp, 136	! line 2030
	jal	ra, min_caml_fneg	! line 2030
	subi	sp, sp, 136	! line 2030
	lw	tmp, 132(sp)	! line 2030
	mv	ra, tmp	! line 2030
	flw	f1, 64(sp)	! line 2030
	flw	f2, 56(sp)	! line 2030
	lw	s0, 128(sp)	! line 2030
	jal	x0, 	vecset.2539	! line 2030
bge_else.9432:
	fsw	f2, 136(sp)	! line 2032
	sw	s2, 0(sp)	! line 2032
	sw	s1, 8(sp)	! line 2032
	sw	t7, 144(sp)	! line 2032
	fsw	f3, 152(sp)	! line 2032
	sw	t1, 160(sp)	! line 2032
	sw	s0, 164(sp)	! line 2032
	mv	tmp, ra	! line 2032
	mv	t7, t1	! line 2032
	fmv	f0, f1	! line 2032
	fmv	f1, f2	! line 2032
	sw	tmp, 172(sp)	! line 2032
	addi	sp, sp, 176	! line 2032
	lw	tmp, 0(t7)	! line 2032
	jalr	ra, 0(tmp)	! line 2032
	subi	sp, sp, 176	! line 2032
	lw	tmp, 172(sp)	! line 2032
	mv	ra, tmp	! line 2032
	lw	s0, 164(sp)	! line 2033
	addi	s0, s0, 1	! line 2033
	flw	f1, 152(sp)	! line 2033
	lw	t7, 160(sp)	! line 2033
	fsw	f0, 168(sp)	! line 2033
	sw	s0, 176(sp)	! line 2033
	mv	tmp, ra	! line 2033
	sw	tmp, 180(sp)	! line 2033
	addi	sp, sp, 184	! line 2033
	lw	tmp, 0(t7)	! line 2033
	jalr	ra, 0(tmp)	! line 2033
	subi	sp, sp, 184	! line 2033
	lw	tmp, 180(sp)	! line 2033
	fmv	f1, f0	! line 2033	
	mv	ra, tmp	! line 2033
	flw	f0, 168(sp)	! line 2033
	flw	f2, 136(sp)	! line 2033
	flw	f3, 152(sp)	! line 2033
	lw	s0, 176(sp)	! line 2033
	lw	s1, 8(sp)	! line 2033
	lw	s2, 0(sp)	! line 2033
	lw	t7, 144(sp)	! line 2033
	lw	t6, 0(t7)	! line 2033
	jalr	x0, 0(t6)	! line 2033
calc_dirvecs.2970:
	lw	t0, 4(t7)	! line 0
	li	t1, 0	! line 2038
	blt	s0, t1, bge_else.9439	! line 2038-2047
	sw	t7, 0(sp)	! line 2040
	sw	s0, 4(sp)	! line 2040
	fsw	f0, 8(sp)	! line 2040
	sw	s2, 16(sp)	! line 2040
	sw	s1, 20(sp)	! line 2040
	sw	t0, 24(sp)	! line 2040
	mv	tmp, ra	! line 2040
	sw	tmp, 28(sp)	! line 2040
	addi	sp, sp, 32	! line 2040
	jal	ra, min_caml_float_of_int	! line 2040
	subi	sp, sp, 32	! line 2040
	lw	tmp, 28(sp)	! line 2040
	mv	ra, tmp	! line 2040
	li	tmp, l.6714
	flw	f1, 0(tmp)	! line 2040
	fmul	f0, f0, f1	! line 2040
	li	tmp, l.6715
	flw	f1, 0(tmp)	! line 2040
	fsub	f2, f0, f1	! line 2040
	li	s0, 0	! line 2041
	li	tmp, l.6142
	flw	f0, 0(tmp)	! line 2041
	flw	f3, 8(sp)	! line 2041
	lw	s1, 20(sp)	! line 2041
	lw	s2, 16(sp)	! line 2041
	lw	t7, 24(sp)	! line 2041
	mv	tmp, ra	! line 2041
	fmv	f1, f0	! line 2041
	sw	tmp, 28(sp)	! line 2041
	addi	sp, sp, 32	! line 2041
	lw	tmp, 0(t7)	! line 2041
	jalr	ra, 0(tmp)	! line 2041
	subi	sp, sp, 32	! line 2041
	lw	tmp, 28(sp)	! line 2041
	mv	ra, tmp	! line 2041
	lw	s0, 4(sp)	! line 2043
	mv	tmp, ra	! line 2043
	sw	tmp, 28(sp)	! line 2043
	addi	sp, sp, 32	! line 2043
	jal	ra, min_caml_float_of_int	! line 2043
	subi	sp, sp, 32	! line 2043
	lw	tmp, 28(sp)	! line 2043
	mv	ra, tmp	! line 2043
	li	tmp, l.6714
	flw	f1, 0(tmp)	! line 2043
	fmul	f0, f0, f1	! line 2043
	li	tmp, l.6600
	flw	f1, 0(tmp)	! line 2043
	fadd	f2, f0, f1	! line 2043
	li	s0, 0	! line 2044
	li	tmp, l.6142
	flw	f0, 0(tmp)	! line 2044
	lw	s1, 16(sp)	! line 2044
	addi	s2, s1, 2	! line 2044
	flw	f3, 8(sp)	! line 2044
	lw	t0, 20(sp)	! line 2044
	lw	t7, 24(sp)	! line 2044
	mv	tmp, ra	! line 2044
	mv	s1, t0	! line 2044
	fmv	f1, f0	! line 2044
	sw	tmp, 28(sp)	! line 2044
	addi	sp, sp, 32	! line 2044
	lw	tmp, 0(t7)	! line 2044
	jalr	ra, 0(tmp)	! line 2044
	subi	sp, sp, 32	! line 2044
	lw	tmp, 28(sp)	! line 2044
	mv	ra, tmp	! line 2044
	li	s1, 1	! line 2046
	lw	s0, 4(sp)	! line 2046
	subi	s0, s0, 1	! line 2046
	lw	s2, 20(sp)	! line 2046
	sw	s0, 28(sp)	! line 2046
	mv	tmp, ra	! line 2046
	mv	s0, s2	! line 2046
	sw	tmp, 36(sp)	! line 2046
	addi	sp, sp, 40	! line 2046
	jal	ra, add_mod5.2536	! line 2046
	subi	sp, sp, 40	! line 2046
	lw	tmp, 36(sp)	! line 2046
	mv	s1, s0	! line 2046
	mv	ra, tmp	! line 2046
	flw	f0, 8(sp)	! line 2046
	lw	s0, 28(sp)	! line 2046
	lw	s2, 16(sp)	! line 2046
	lw	t7, 0(sp)	! line 2046
	lw	t6, 0(t7)	! line 2046
	jalr	x0, 0(t6)	! line 2046
bge_else.9439:
	ret
calc_dirvec_rows.2975:
	lw	t0, 4(t7)	! line 0
	li	t1, 0	! line 2052
	blt	s0, t1, bge_else.9441	! line 2052-2056
	sw	t7, 0(sp)	! line 2053
	sw	s0, 4(sp)	! line 2053
	sw	s2, 8(sp)	! line 2053
	sw	s1, 12(sp)	! line 2053
	sw	t0, 16(sp)	! line 2053
	mv	tmp, ra	! line 2053
	sw	tmp, 20(sp)	! line 2053
	addi	sp, sp, 24	! line 2053
	jal	ra, min_caml_float_of_int	! line 2053
	subi	sp, sp, 24	! line 2053
	lw	tmp, 20(sp)	! line 2053
	mv	ra, tmp	! line 2053
	li	tmp, l.6714
	flw	f1, 0(tmp)	! line 2053
	fmul	f0, f0, f1	! line 2053
	li	tmp, l.6715
	flw	f1, 0(tmp)	! line 2053
	fsub	f0, f0, f1	! line 2053
	li	s0, 4	! line 2054
	lw	s1, 12(sp)	! line 2054
	lw	s2, 8(sp)	! line 2054
	lw	t7, 16(sp)	! line 2054
	mv	tmp, ra	! line 2054
	sw	tmp, 20(sp)	! line 2054
	addi	sp, sp, 24	! line 2054
	lw	tmp, 0(t7)	! line 2054
	jalr	ra, 0(tmp)	! line 2054
	subi	sp, sp, 24	! line 2054
	lw	tmp, 20(sp)	! line 2054
	mv	ra, tmp	! line 2054
	lw	s0, 4(sp)	! line 2055
	subi	s0, s0, 1	! line 2055
	li	s1, 2	! line 2055
	lw	s2, 12(sp)	! line 2055
	sw	s0, 20(sp)	! line 2055
	mv	tmp, ra	! line 2055
	mv	s0, s2	! line 2055
	sw	tmp, 28(sp)	! line 2055
	addi	sp, sp, 32	! line 2055
	jal	ra, add_mod5.2536	! line 2055
	subi	sp, sp, 32	! line 2055
	lw	tmp, 28(sp)	! line 2055
	mv	s1, s0	! line 2055
	mv	ra, tmp	! line 2055
	lw	s0, 8(sp)	! line 2055
	addi	s2, s0, 4	! line 2055
	lw	s0, 20(sp)	! line 2055
	lw	t7, 0(sp)	! line 2055
	lw	t6, 0(t7)	! line 2055
	jalr	x0, 0(t6)	! line 2055
bge_else.9441:
	ret
create_dirvec.2979:
	lw	s0, 4(t7)	! line 0
	li	s1, 3	! line 2063
	li	tmp, l.6142
	flw	f0, 0(tmp)	! line 2063
	sw	s0, 0(sp)	! line 2063
	mv	tmp, ra	! line 2063
	mv	s0, s1	! line 2063
	sw	tmp, 4(sp)	! line 2063
	addi	sp, sp, 8	! line 2063
	jal	ra, min_caml_create_float_array	! line 2063
	subi	sp, sp, 8	! line 2063
	lw	tmp, 4(sp)	! line 2063
	mv	s1, s0	! line 2063
	mv	ra, tmp	! line 2063
	lw	s0, 0(sp)	! line 2064
	lw	s0, 0(s0)	! line 2064
	sw	s1, 4(sp)	! line 2064
	mv	tmp, ra	! line 2064
	sw	tmp, 12(sp)	! line 2064
	addi	sp, sp, 16	! line 2064
	jal	ra, min_caml_create_array	! line 2064
	subi	sp, sp, 16	! line 2064
	lw	tmp, 12(sp)	! line 2064
	mv	ra, tmp	! line 2064
	mv	s1, hp	! line 2065
	addi	hp, hp, 8	! line 2065
	sw	s0, 4(s1)	! line 2065
	lw	s0, 4(sp)	! line 2065
	sw	s0, 0(s1)	! line 2065
	mv	s0, s1	! line 2065
	ret
create_dirvec_elements.2981:
	lw	s2, 4(t7)	! line 0
	li	t0, 0	! line 2069
	blt	s1, t0, bge_else.9443	! line 2069-2072
	sw	t7, 0(sp)	! line 2070
	sw	s0, 4(sp)	! line 2070
	sw	s1, 8(sp)	! line 2070
	mv	tmp, ra	! line 2070
	mv	t7, s2	! line 2070
	sw	tmp, 12(sp)	! line 2070
	addi	sp, sp, 16	! line 2070
	lw	tmp, 0(t7)	! line 2070
	jalr	ra, 0(tmp)	! line 2070
	subi	sp, sp, 16	! line 2070
	lw	tmp, 12(sp)	! line 2070
	mv	ra, tmp	! line 2070
	lw	s0, 8(sp)	! line 2070
	slli	s1, s0, 2	! line 2070
	lw	s2, 4(sp)	! line 2070
	add	x0, s2, s1	! line 2070
	add	s1, s2, s1	! line 2070
	subi	s1, s0, 1	! line 2071
	lw	t7, 0(sp)	! line 2071
	mv	s0, s2	! line 2071
	lw	t6, 0(t7)	! line 2071
	jalr	x0, 0(t6)	! line 2071
bge_else.9443:
	ret
create_dirvecs.2984:
	lw	s1, 12(t7)	! line 0
	lw	s2, 8(t7)	! line 0
	lw	t0, 4(t7)	! line 0
	li	t1, 0	! line 2076
	blt	s0, t1, bge_else.9445	! line 2076-2080
	li	t1, 120	! line 2077
	sw	t7, 0(sp)	! line 2077
	sw	s2, 4(sp)	! line 2077
	sw	s1, 8(sp)	! line 2077
	sw	s0, 12(sp)	! line 2077
	sw	t1, 16(sp)	! line 2077
	mv	tmp, ra	! line 2077
	mv	t7, t0	! line 2077
	sw	tmp, 20(sp)	! line 2077
	addi	sp, sp, 24	! line 2077
	lw	tmp, 0(t7)	! line 2077
	jalr	ra, 0(tmp)	! line 2077
	subi	sp, sp, 24	! line 2077
	lw	tmp, 20(sp)	! line 2077
	mv	s1, s0	! line 2077
	mv	ra, tmp	! line 2077
	lw	s0, 16(sp)	! line 2077
	mv	tmp, ra	! line 2077
	sw	tmp, 20(sp)	! line 2077
	addi	sp, sp, 24	! line 2077
	jal	ra, min_caml_create_array	! line 2077
	subi	sp, sp, 24	! line 2077
	lw	tmp, 20(sp)	! line 2077
	mv	ra, tmp	! line 2077
	lw	s0, 12(sp)	! line 2077
	slli	s1, s0, 2	! line 2077
	lw	s2, 8(sp)	! line 2077
	add	x0, s2, s1	! line 2077
	add	s1, s2, s1	! line 2077
	slli	s1, s0, 2	! line 2078
	add	t0, s2, s1	! line 2078
	add	s1, s2, s1	! line 2078
	li	s1, 118	! line 2078
	lw	t7, 4(sp)	! line 2078
	mv	tmp, ra	! line 2078
	mv	s0, t0	! line 2078
	sw	tmp, 20(sp)	! line 2078
	addi	sp, sp, 24	! line 2078
	lw	tmp, 0(t7)	! line 2078
	jalr	ra, 0(tmp)	! line 2078
	subi	sp, sp, 24	! line 2078
	lw	tmp, 20(sp)	! line 2078
	mv	ra, tmp	! line 2078
	lw	s0, 12(sp)	! line 2079
	subi	s0, s0, 1	! line 2079
	lw	t7, 0(sp)	! line 2079
	lw	t6, 0(t7)	! line 2079
	jalr	x0, 0(t6)	! line 2079
bge_else.9445:
	ret
init_dirvec_constants.2986:
	lw	s2, 4(t7)	! line 0
	li	t0, 0	! line 2086
	blt	s1, t0, bge_else.9447	! line 2086-2089
	slli	t0, s1, 2	! line 2087
	add	t1, s0, t0	! line 2087
	add	t0, s0, t0	! line 2087
	sw	s0, 0(sp)	! line 2087
	sw	t7, 4(sp)	! line 2087
	sw	s1, 8(sp)	! line 2087
	mv	tmp, ra	! line 2087
	mv	s0, t1	! line 2087
	mv	t7, s2	! line 2087
	sw	tmp, 12(sp)	! line 2087
	addi	sp, sp, 16	! line 2087
	lw	tmp, 0(t7)	! line 2087
	jalr	ra, 0(tmp)	! line 2087
	subi	sp, sp, 16	! line 2087
	lw	tmp, 12(sp)	! line 2087
	mv	ra, tmp	! line 2087
	lw	s0, 8(sp)	! line 2088
	subi	s1, s0, 1	! line 2088
	lw	s0, 0(sp)	! line 2088
	lw	t7, 4(sp)	! line 2088
	lw	t6, 0(t7)	! line 2088
	jalr	x0, 0(t6)	! line 2088
bge_else.9447:
	ret
init_vecset_constants.2989:
	lw	s1, 8(t7)	! line 0
	lw	s2, 4(t7)	! line 0
	li	t0, 0	! line 2093
	blt	s0, t0, bge_else.9449	! line 2093-2096
	slli	t0, s0, 2	! line 2094
	add	t1, s2, t0	! line 2094
	add	s2, s2, t0	! line 2094
	li	s2, 119	! line 2094
	sw	t7, 0(sp)	! line 2094
	sw	s0, 4(sp)	! line 2094
	mv	tmp, ra	! line 2094
	mv	s0, t1	! line 2094
	mv	t7, s1	! line 2094
	mv	s1, s2	! line 2094
	sw	tmp, 12(sp)	! line 2094
	addi	sp, sp, 16	! line 2094
	lw	tmp, 0(t7)	! line 2094
	jalr	ra, 0(tmp)	! line 2094
	subi	sp, sp, 16	! line 2094
	lw	tmp, 12(sp)	! line 2094
	mv	ra, tmp	! line 2094
	lw	s0, 4(sp)	! line 2095
	subi	s0, s0, 1	! line 2095
	lw	t7, 0(sp)	! line 2095
	lw	t6, 0(t7)	! line 2095
	jalr	x0, 0(t6)	! line 2095
bge_else.9449:
	ret
init_dirvecs.2991:
	lw	s0, 12(t7)	! line 0
	lw	s1, 8(t7)	! line 0
	lw	s2, 4(t7)	! line 0
	li	t0, 4	! line 2100
	sw	s0, 0(sp)	! line 2100
	sw	s2, 4(sp)	! line 2100
	mv	tmp, ra	! line 2100
	mv	s0, t0	! line 2100
	mv	t7, s1	! line 2100
	sw	tmp, 12(sp)	! line 2100
	addi	sp, sp, 16	! line 2100
	lw	tmp, 0(t7)	! line 2100
	jalr	ra, 0(tmp)	! line 2100
	subi	sp, sp, 16	! line 2100
	lw	tmp, 12(sp)	! line 2100
	mv	ra, tmp	! line 2100
	li	s0, 9	! line 2101
	li	s1, 0	! line 2101
	lw	t7, 4(sp)	! line 2101
	mv	tmp, ra	! line 2101
	mv	s2, s1	! line 2101
	sw	tmp, 12(sp)	! line 2101
	addi	sp, sp, 16	! line 2101
	lw	tmp, 0(t7)	! line 2101
	jalr	ra, 0(tmp)	! line 2101
	subi	sp, sp, 16	! line 2101
	lw	tmp, 12(sp)	! line 2101
	mv	ra, tmp	! line 2101
	li	s0, 4	! line 2102
	lw	t7, 0(sp)	! line 2102
	lw	t6, 0(t7)	! line 2102
	jalr	x0, 0(t6)	! line 2102
add_reflection.2993:
	lw	s2, 12(t7)	! line 0
	lw	t0, 8(t7)	! line 0
	lw	t7, 4(t7)	! line 0
	sw	t0, 0(sp)	! line 2109
	sw	s0, 4(sp)	! line 2109
	sw	s1, 8(sp)	! line 2109
	fsw	f0, 16(sp)	! line 2109
	sw	s2, 24(sp)	! line 2109
	fsw	f3, 32(sp)	! line 2109
	fsw	f2, 40(sp)	! line 2109
	fsw	f1, 48(sp)	! line 2109
	mv	tmp, ra	! line 2109
	sw	tmp, 60(sp)	! line 2109
	addi	sp, sp, 64	! line 2109
	lw	tmp, 0(t7)	! line 2109
	jalr	ra, 0(tmp)	! line 2109
	subi	sp, sp, 64	! line 2109
	lw	tmp, 60(sp)	! line 2109
	mv	ra, tmp	! line 2109
	sw	s0, 56(sp)	! line 2110
	mv	tmp, ra	! line 2110
	sw	tmp, 60(sp)	! line 2110
	addi	sp, sp, 64	! line 2110
	jal	ra, d_vec.2638	! line 2110
	subi	sp, sp, 64	! line 2110
	lw	tmp, 60(sp)	! line 2110
	mv	ra, tmp	! line 2110
	flw	f0, 48(sp)	! line 2110
	flw	f1, 40(sp)	! line 2110
	flw	f2, 32(sp)	! line 2110
	mv	tmp, ra	! line 2110
	sw	tmp, 60(sp)	! line 2110
	addi	sp, sp, 64	! line 2110
	jal	ra, vecset.2539	! line 2110
	subi	sp, sp, 64	! line 2110
	lw	tmp, 60(sp)	! line 2110
	mv	ra, tmp	! line 2110
	lw	s0, 56(sp)	! line 2111
	lw	t7, 24(sp)	! line 2111
	mv	tmp, ra	! line 2111
	sw	tmp, 60(sp)	! line 2111
	addi	sp, sp, 64	! line 2111
	lw	tmp, 0(t7)	! line 2111
	jalr	ra, 0(tmp)	! line 2111
	subi	sp, sp, 64	! line 2111
	lw	tmp, 60(sp)	! line 2111
	mv	ra, tmp	! line 2111
	mv	s0, hp	! line 2113
	addi	hp, hp, 16	! line 2113
	flw	f0, 16(sp)	! line 2113
	fsw	f0, 8(s0)	! line 2113
	lw	s1, 56(sp)	! line 2113
	sw	s1, 4(s0)	! line 2113
	lw	s1, 8(sp)	! line 2113
	sw	s1, 0(s0)	! line 2113
	lw	s1, 4(sp)	! line 2113
	slli	s1, s1, 2	! line 2113
	lw	s2, 0(sp)	! line 2113
	add	s1, s2, s1	! line 2113
	sw	s0, 0(s1)	! line 2113
	ret
setup_rect_reflection.3000:
	lw	s2, 12(t7)	! line 0
	lw	t0, 8(t7)	! line 0
	lw	t1, 4(t7)	! line 0
	slli	s0, s0, 2	! line 2118
	lw	t2, 0(s2)	! line 2119
	li	tmp, l.6138
	flw	f0, 0(tmp)	! line 2120
	sw	s2, 0(sp)	! line 2120
	sw	t2, 4(sp)	! line 2120
	sw	t1, 8(sp)	! line 2120
	sw	s0, 12(sp)	! line 2120
	sw	t0, 16(sp)	! line 2120
	fsw	f0, 24(sp)	! line 2120
	mv	tmp, ra	! line 2120
	mv	s0, s1	! line 2120
	sw	tmp, 36(sp)	! line 2120
	addi	sp, sp, 40	! line 2120
	jal	ra, o_diffuse.2601	! line 2120
	subi	sp, sp, 40	! line 2120
	lw	tmp, 36(sp)	! line 2120
	mv	ra, tmp	! line 2120
	flw	f1, 24(sp)	! line 2120
	fsub	f0, f1, f0	! line 2120
	lw	s0, 16(sp)	! line 2121
	flw	f1, 0(s0)	! line 2121
	fsw	f0, 32(sp)	! line 2121
	mv	tmp, ra	! line 2121
	fmv	f0, f1	! line 2121
	sw	tmp, 44(sp)	! line 2121
	addi	sp, sp, 48	! line 2121
	jal	ra, min_caml_fneg	! line 2121
	subi	sp, sp, 48	! line 2121
	lw	tmp, 44(sp)	! line 2121
	mv	ra, tmp	! line 2121
	lw	s0, 16(sp)	! line 2122
	flw	f1, 8(s0)	! line 2122
	fsw	f0, 40(sp)	! line 2122
	mv	tmp, ra	! line 2122
	fmv	f0, f1	! line 2122
	sw	tmp, 52(sp)	! line 2122
	addi	sp, sp, 56	! line 2122
	jal	ra, min_caml_fneg	! line 2122
	subi	sp, sp, 56	! line 2122
	lw	tmp, 52(sp)	! line 2122
	mv	ra, tmp	! line 2122
	lw	s0, 16(sp)	! line 2123
	flw	f1, 16(s0)	! line 2123
	fsw	f0, 48(sp)	! line 2123
	mv	tmp, ra	! line 2123
	fmv	f0, f1	! line 2123
	sw	tmp, 60(sp)	! line 2123
	addi	sp, sp, 64	! line 2123
	jal	ra, min_caml_fneg	! line 2123
	subi	sp, sp, 64	! line 2123
	lw	tmp, 60(sp)	! line 2123
	fmv	f3, f0	! line 2123
	mv	ra, tmp	! line 2123
	lw	s0, 12(sp)	! line 2124
	addi	s1, s0, 1	! line 2124
	lw	s2, 16(sp)	! line 2124
	flw	f1, 0(s2)	! line 2124
	flw	f0, 32(sp)	! line 2124
	flw	f2, 48(sp)	! line 2124
	lw	t0, 4(sp)	! line 2124
	lw	t7, 8(sp)	! line 2124
	fsw	f3, 56(sp)	! line 2124
	mv	tmp, ra	! line 2124
	mv	s0, t0	! line 2124
	sw	tmp, 68(sp)	! line 2124
	addi	sp, sp, 72	! line 2124
	lw	tmp, 0(t7)	! line 2124
	jalr	ra, 0(tmp)	! line 2124
	subi	sp, sp, 72	! line 2124
	lw	tmp, 68(sp)	! line 2124
	mv	ra, tmp	! line 2124
	lw	s0, 4(sp)	! line 2125
	addi	s1, s0, 1	! line 2125
	lw	s2, 12(sp)	! line 2125
	addi	t0, s2, 2	! line 2125
	lw	t1, 16(sp)	! line 2125
	flw	f2, 8(t1)	! line 2125
	flw	f0, 32(sp)	! line 2125
	flw	f1, 40(sp)	! line 2125
	flw	f3, 56(sp)	! line 2125
	lw	t7, 8(sp)	! line 2125
	mv	tmp, ra	! line 2125
	mv	s0, s1	! line 2125
	mv	s1, t0	! line 2125
	sw	tmp, 68(sp)	! line 2125
	addi	sp, sp, 72	! line 2125
	lw	tmp, 0(t7)	! line 2125
	jalr	ra, 0(tmp)	! line 2125
	subi	sp, sp, 72	! line 2125
	lw	tmp, 68(sp)	! line 2125
	mv	ra, tmp	! line 2125
	lw	s0, 4(sp)	! line 2126
	addi	s1, s0, 2	! line 2126
	lw	s2, 12(sp)	! line 2126
	addi	s2, s2, 3	! line 2126
	lw	t0, 16(sp)	! line 2126
	flw	f3, 16(t0)	! line 2126
	flw	f0, 32(sp)	! line 2126
	flw	f1, 40(sp)	! line 2126
	flw	f2, 48(sp)	! line 2126
	lw	t7, 8(sp)	! line 2126
	mv	tmp, ra	! line 2126
	mv	s0, s1	! line 2126
	mv	s1, s2	! line 2126
	sw	tmp, 68(sp)	! line 2126
	addi	sp, sp, 72	! line 2126
	lw	tmp, 0(t7)	! line 2126
	jalr	ra, 0(tmp)	! line 2126
	subi	sp, sp, 72	! line 2126
	lw	tmp, 68(sp)	! line 2126
	mv	ra, tmp	! line 2126
	lw	s0, 4(sp)	! line 2127
	addi	s0, s0, 3	! line 2127
	lw	s1, 0(sp)	! line 2127
	sw	s0, 0(s1)	! line 2127
	ret
setup_surface_reflection.3003:
	lw	s2, 12(t7)	! line 0
	lw	t0, 8(t7)	! line 0
	lw	t1, 4(t7)	! line 0
	slli	s0, s0, 2	! line 2132
	addi	s0, s0, 1	! line 2132
	lw	t2, 0(s2)	! line 2133
	li	tmp, l.6138
	flw	f0, 0(tmp)	! line 2134
	sw	s2, 0(sp)	! line 2134
	sw	s0, 4(sp)	! line 2134
	sw	t2, 8(sp)	! line 2134
	sw	t1, 12(sp)	! line 2134
	sw	t0, 16(sp)	! line 2134
	sw	s1, 20(sp)	! line 2134
	fsw	f0, 24(sp)	! line 2134
	mv	tmp, ra	! line 2134
	mv	s0, s1	! line 2134
	sw	tmp, 36(sp)	! line 2134
	addi	sp, sp, 40	! line 2134
	jal	ra, o_diffuse.2601	! line 2134
	subi	sp, sp, 40	! line 2134
	lw	tmp, 36(sp)	! line 2134
	mv	ra, tmp	! line 2134
	flw	f1, 24(sp)	! line 2134
	fsub	f0, f1, f0	! line 2134
	lw	s0, 20(sp)	! line 2135
	fsw	f0, 32(sp)	! line 2135
	mv	tmp, ra	! line 2135
	sw	tmp, 44(sp)	! line 2135
	addi	sp, sp, 48	! line 2135
	jal	ra, o_param_abc.2593	! line 2135
	subi	sp, sp, 48	! line 2135
	lw	tmp, 44(sp)	! line 2135
	mv	s1, s0	! line 2135
	mv	ra, tmp	! line 2135
	lw	s0, 16(sp)	! line 2135
	mv	tmp, ra	! line 2135
	sw	tmp, 44(sp)	! line 2135
	addi	sp, sp, 48	! line 2135
	jal	ra, veciprod.2555	! line 2135
	subi	sp, sp, 48	! line 2135
	lw	tmp, 44(sp)	! line 2135
	mv	ra, tmp	! line 2135
	li	tmp, l.6148
	flw	f1, 0(tmp)	! line 2138
	lw	s0, 20(sp)	! line 2138
	fsw	f0, 40(sp)	! line 2138
	fsw	f1, 48(sp)	! line 2138
	mv	tmp, ra	! line 2138
	sw	tmp, 60(sp)	! line 2138
	addi	sp, sp, 64	! line 2138
	jal	ra, o_param_a.2587	! line 2138
	subi	sp, sp, 64	! line 2138
	lw	tmp, 60(sp)	! line 2138
	mv	ra, tmp	! line 2138
	flw	f1, 48(sp)	! line 2138
	fmul	f0, f1, f0	! line 2138
	flw	f1, 40(sp)	! line 2138
	fmul	f0, f0, f1	! line 2138
	lw	s0, 16(sp)	! line 2138
	flw	f2, 0(s0)	! line 2138
	fsub	f0, f0, f2	! line 2138
	li	tmp, l.6148
	flw	f2, 0(tmp)	! line 2139
	lw	s1, 20(sp)	! line 2139
	fsw	f0, 56(sp)	! line 2139
	fsw	f2, 64(sp)	! line 2139
	mv	tmp, ra	! line 2139
	mv	s0, s1	! line 2139
	sw	tmp, 76(sp)	! line 2139
	addi	sp, sp, 80	! line 2139
	jal	ra, o_param_b.2589	! line 2139
	subi	sp, sp, 80	! line 2139
	lw	tmp, 76(sp)	! line 2139
	mv	ra, tmp	! line 2139
	flw	f1, 64(sp)	! line 2139
	fmul	f0, f1, f0	! line 2139
	flw	f1, 40(sp)	! line 2139
	fmul	f0, f0, f1	! line 2139
	lw	s0, 16(sp)	! line 2139
	flw	f2, 8(s0)	! line 2139
	fsub	f0, f0, f2	! line 2139
	li	tmp, l.6148
	flw	f2, 0(tmp)	! line 2140
	lw	s1, 20(sp)	! line 2140
	fsw	f0, 72(sp)	! line 2140
	fsw	f2, 80(sp)	! line 2140
	mv	tmp, ra	! line 2140
	mv	s0, s1	! line 2140
	sw	tmp, 92(sp)	! line 2140
	addi	sp, sp, 96	! line 2140
	jal	ra, o_param_c.2591	! line 2140
	subi	sp, sp, 96	! line 2140
	lw	tmp, 92(sp)	! line 2140
	mv	ra, tmp	! line 2140
	flw	f1, 80(sp)	! line 2140
	fmul	f0, f1, f0	! line 2140
	flw	f1, 40(sp)	! line 2140
	fmul	f0, f0, f1	! line 2140
	lw	s0, 16(sp)	! line 2140
	flw	f1, 16(s0)	! line 2140
	fsub	f3, f0, f1	! line 2140
	flw	f0, 32(sp)	! line 2137-2140
	flw	f1, 56(sp)	! line 2137-2140
	flw	f2, 72(sp)	! line 2137-2140
	lw	s0, 8(sp)	! line 2137-2140
	lw	s1, 4(sp)	! line 2137-2140
	lw	t7, 12(sp)	! line 2137-2140
	mv	tmp, ra	! line 2137-2140
	sw	tmp, 92(sp)	! line 2137-2140
	addi	sp, sp, 96	! line 2137-2140
	lw	tmp, 0(t7)	! line 2137-2140
	jalr	ra, 0(tmp)	! line 2137-2140
	subi	sp, sp, 96	! line 2137-2140
	lw	tmp, 92(sp)	! line 2137-2140
	mv	ra, tmp	! line 2137-2140
	lw	s0, 8(sp)	! line 2141
	addi	s0, s0, 1	! line 2141
	lw	s1, 0(sp)	! line 2141
	sw	s0, 0(s1)	! line 2141
	ret
setup_reflections.3006:
	lw	s1, 12(t7)	! line 0
	lw	s2, 8(t7)	! line 0
	lw	t0, 4(t7)	! line 0
	li	t1, 0	! line 2147
	blt	s0, t1, bge_else.9457	! line 2147-2160
	slli	t1, s0, 2	! line 2148
	add	t2, t0, t1	! line 2148
	add	t0, t0, t1	! line 2148
	sw	s1, 0(sp)	! line 2149
	sw	s0, 4(sp)	! line 2149
	sw	s2, 8(sp)	! line 2149
	sw	t2, 12(sp)	! line 2149
	mv	tmp, ra	! line 2149
	mv	s0, t2	! line 2149
	sw	tmp, 20(sp)	! line 2149
	addi	sp, sp, 24	! line 2149
	jal	ra, o_reflectiontype.2581	! line 2149
	subi	sp, sp, 24	! line 2149
	lw	tmp, 20(sp)	! line 2149
	mv	ra, tmp	! line 2149
	li	s1, 2	! line 2149
	bne	s0, s1, beq_else.9458	! line 2149-2159
	lw	s0, 12(sp)	! line 2150
	mv	tmp, ra	! line 2150
	sw	tmp, 20(sp)	! line 2150
	addi	sp, sp, 24	! line 2150
	jal	ra, o_diffuse.2601	! line 2150
	subi	sp, sp, 24	! line 2150
	lw	tmp, 20(sp)	! line 2150
	mv	ra, tmp	! line 2150
	li	tmp, l.6138
	flw	f1, 0(tmp)	! line 2150
	mv	tmp, ra	! line 2150
	sw	tmp, 20(sp)	! line 2150
	addi	sp, sp, 24	! line 2150
	jal	ra, min_caml_fless	! line 2150
	subi	sp, sp, 24	! line 2150
	lw	tmp, 20(sp)	! line 2150
	mv	ra, tmp	! line 2150
	li	s1, 0	! line 2150-2158
	bne	s0, s1, beq_else.9459	! line 2150-2158
	ret
beq_else.9459:
	lw	s0, 12(sp)	! line 2151
	mv	tmp, ra	! line 2151
	sw	tmp, 20(sp)	! line 2151
	addi	sp, sp, 24	! line 2151
	jal	ra, o_form.2579	! line 2151
	subi	sp, sp, 24	! line 2151
	lw	tmp, 20(sp)	! line 2151
	mv	ra, tmp	! line 2151
	li	s1, 1	! line 2153
	bne	s0, s1, beq_else.9461	! line 2153-2157
	lw	s0, 4(sp)	! line 2154
	lw	s1, 12(sp)	! line 2154
	lw	t7, 8(sp)	! line 2154
	lw	t6, 0(t7)	! line 2154
	jalr	x0, 0(t6)	! line 2154
beq_else.9461:
	li	s1, 2	! line 2155
	bne	s0, s1, beq_else.9462	! line 2155-2157
	lw	s0, 4(sp)	! line 2156
	lw	s1, 12(sp)	! line 2156
	lw	t7, 0(sp)	! line 2156
	lw	t6, 0(t7)	! line 2156
	jalr	x0, 0(t6)	! line 2156
beq_else.9462:
	ret
beq_else.9458:
	ret
bge_else.9457:
	ret
rt.3008:
	lw	t0, 56(t7)	! line 0
	lw	t1, 52(t7)	! line 0
	lw	t2, 48(t7)	! line 0
	lw	t3, 44(t7)	! line 0
	lw	t4, 40(t7)	! line 0
	lw	t5, 36(t7)	! line 0
	lw	t6, 32(t7)	! line 0
	sw	t4, 0(sp)	! line 0
	lw	t4, 28(t7)	! line 0
	sw	t6, 4(sp)	! line 0
	lw	t6, 24(t7)	! line 0
	sw	t1, 8(sp)	! line 0
	lw	t1, 20(t7)	! line 0
	sw	t4, 12(sp)	! line 0
	lw	t4, 16(t7)	! line 0
	sw	t2, 16(sp)	! line 0
	lw	t2, 12(t7)	! line 0
	sw	t1, 20(sp)	! line 0
	lw	t1, 8(t7)	! line 0
	lw	t7, 4(t7)	! line 0
	sw	s0, 0(t2)	! line 2167
	sw	s1, 4(t2)	! line 2168
	li	t2, 1	! line 2169
	srl	t2, s0, t2	! line 2169
	sw	t2, 0(t1)	! line 2169
	li	t2, 1	! line 2170
	srl	s1, s1, t2	! line 2170
	sw	s1, 4(t1)	! line 2170
	li	tmp, l.6748
	flw	f0, 0(tmp)	! line 2171
	sw	t6, 24(sp)	! line 2171
	sw	t4, 28(sp)	! line 2171
	sw	s2, 32(sp)	! line 2171
	sw	t0, 36(sp)	! line 2171
	sw	t5, 40(sp)	! line 2171
	sw	t7, 44(sp)	! line 2171
	sw	t3, 48(sp)	! line 2171
	fsw	f0, 56(sp)	! line 2171
	mv	tmp, ra	! line 2171
	sw	tmp, 68(sp)	! line 2171
	addi	sp, sp, 72	! line 2171
	jal	ra, min_caml_float_of_int	! line 2171
	subi	sp, sp, 72	! line 2171
	lw	tmp, 68(sp)	! line 2171
	mv	ra, tmp	! line 2171
	flw	f1, 56(sp)	! line 2171
	fdiv	f0, f1, f0	! line 2171
	lw	s0, 48(sp)	! line 2171
	fsw	f0, 0(s0)	! line 2171
	lw	t7, 44(sp)	! line 2172
	mv	tmp, ra	! line 2172
	sw	tmp, 68(sp)	! line 2172
	addi	sp, sp, 72	! line 2172
	lw	tmp, 0(t7)	! line 2172
	jalr	ra, 0(tmp)	! line 2172
	subi	sp, sp, 72	! line 2172
	lw	tmp, 68(sp)	! line 2172
	mv	ra, tmp	! line 2172
	lw	t7, 44(sp)	! line 2173
	sw	s0, 64(sp)	! line 2173
	mv	tmp, ra	! line 2173
	sw	tmp, 68(sp)	! line 2173
	addi	sp, sp, 72	! line 2173
	lw	tmp, 0(t7)	! line 2173
	jalr	ra, 0(tmp)	! line 2173
	subi	sp, sp, 72	! line 2173
	lw	tmp, 68(sp)	! line 2173
	mv	ra, tmp	! line 2173
	lw	t7, 44(sp)	! line 2174
	sw	s0, 68(sp)	! line 2174
	mv	tmp, ra	! line 2174
	sw	tmp, 76(sp)	! line 2174
	addi	sp, sp, 80	! line 2174
	lw	tmp, 0(t7)	! line 2174
	jalr	ra, 0(tmp)	! line 2174
	subi	sp, sp, 80	! line 2174
	lw	tmp, 76(sp)	! line 2174
	mv	ra, tmp	! line 2174
	lw	t7, 40(sp)	! line 2175
	sw	s0, 72(sp)	! line 2175
	mv	tmp, ra	! line 2175
	sw	tmp, 76(sp)	! line 2175
	addi	sp, sp, 80	! line 2175
	lw	tmp, 0(t7)	! line 2175
	jalr	ra, 0(tmp)	! line 2175
	subi	sp, sp, 80	! line 2175
	lw	tmp, 76(sp)	! line 2175
	mv	ra, tmp	! line 2175
	lw	s0, 32(sp)	! line 2176
	lw	t7, 36(sp)	! line 2176
	mv	tmp, ra	! line 2176
	sw	tmp, 76(sp)	! line 2176
	addi	sp, sp, 80	! line 2176
	lw	tmp, 0(t7)	! line 2176
	jalr	ra, 0(tmp)	! line 2176
	subi	sp, sp, 80	! line 2176
	lw	tmp, 76(sp)	! line 2176
	mv	ra, tmp	! line 2176
	lw	t7, 28(sp)	! line 2177
	mv	tmp, ra	! line 2177
	sw	tmp, 76(sp)	! line 2177
	addi	sp, sp, 80	! line 2177
	lw	tmp, 0(t7)	! line 2177
	jalr	ra, 0(tmp)	! line 2177
	subi	sp, sp, 80	! line 2177
	lw	tmp, 76(sp)	! line 2177
	mv	ra, tmp	! line 2177
	lw	s0, 24(sp)	! line 2178
	mv	tmp, ra	! line 2178
	sw	tmp, 76(sp)	! line 2178
	addi	sp, sp, 80	! line 2178
	jal	ra, d_vec.2638	! line 2178
	subi	sp, sp, 80	! line 2178
	lw	tmp, 76(sp)	! line 2178
	mv	ra, tmp	! line 2178
	lw	s1, 20(sp)	! line 2178
	mv	tmp, ra	! line 2178
	sw	tmp, 76(sp)	! line 2178
	addi	sp, sp, 80	! line 2178
	jal	ra, veccpy.2549	! line 2178
	subi	sp, sp, 80	! line 2178
	lw	tmp, 76(sp)	! line 2178
	mv	ra, tmp	! line 2178
	lw	s0, 24(sp)	! line 2179
	lw	t7, 16(sp)	! line 2179
	mv	tmp, ra	! line 2179
	sw	tmp, 76(sp)	! line 2179
	addi	sp, sp, 80	! line 2179
	lw	tmp, 0(t7)	! line 2179
	jalr	ra, 0(tmp)	! line 2179
	subi	sp, sp, 80	! line 2179
	lw	tmp, 76(sp)	! line 2179
	mv	ra, tmp	! line 2179
	lw	s0, 12(sp)	! line 2180
	lw	s0, 0(s0)	! line 2180
	subi	s0, s0, 1	! line 2180
	lw	t7, 8(sp)	! line 2180
	mv	tmp, ra	! line 2180
	sw	tmp, 76(sp)	! line 2180
	addi	sp, sp, 80	! line 2180
	lw	tmp, 0(t7)	! line 2180
	jalr	ra, 0(tmp)	! line 2180
	subi	sp, sp, 80	! line 2180
	lw	tmp, 76(sp)	! line 2180
	mv	ra, tmp	! line 2180
	li	s1, 0	! line 2181
	lw	s0, 68(sp)	! line 2181
	lw	t7, 4(sp)	! line 2181
	mv	tmp, ra	! line 2181
	mv	s2, s1	! line 2181
	sw	tmp, 76(sp)	! line 2181
	addi	sp, sp, 80	! line 2181
	lw	tmp, 0(t7)	! line 2181
	jalr	ra, 0(tmp)	! line 2181
	subi	sp, sp, 80	! line 2181
	lw	tmp, 76(sp)	! line 2181
	mv	ra, tmp	! line 2181
	li	s0, 0	! line 2182
	li	t1, 2	! line 2182
	lw	s1, 64(sp)	! line 2182
	lw	s2, 68(sp)	! line 2182
	lw	t0, 72(sp)	! line 2182
	lw	t2, 32(sp)	! line 2182
	lw	t7, 0(sp)	! line 2182
	lw	t6, 0(t7)	! line 2182
	jalr	x0, 0(t6)	! line 2182
_min_caml_start: # main entry point
	addi sp, sp, -96
	sw ra, 92(sp)
	sw s0, 88(sp)
	sw s1, 84(sp)
	sw s2, 80(sp)
#	main program starts
	li	tmp, l.6751
	flw	f0, 0(tmp)	! line 2
	mv	s0, hp	! line 3-107
	addi	hp, hp, 16	! line 3-107
	li	s1, sin_reduce_to_pi_half.2479
	sw	s1, 0(s0)	! line 3-107
	fsw	f0, 8(s0)	! line 3-107
	mv	s1, hp	! line 43-107
	addi	hp, hp, 24	! line 43-107
	li	s2, sin_reduce_to_pi.2481
	sw	s2, 0(s1)	! line 43-107
	sw	s0, 16(s1)	! line 43-107
	fsw	f0, 8(s1)	! line 43-107
	mv	s0, hp	! line 47-107
	addi	hp, hp, 8	! line 47-107
	li	s2, sin.2483
	sw	s2, 0(s0)	! line 47-107
	sw	s1, 4(s0)	! line 47-107
	mv	s1, hp	! line 51-107
	addi	hp, hp, 16	! line 51-107
	li	s2, cos_reduce_to_pi_half.2487
	sw	s2, 0(s1)	! line 51-107
	fsw	f0, 8(s1)	! line 51-107
	mv	s2, hp	! line 59-107
	addi	hp, hp, 16	! line 59-107
	li	t0, cos_reduce_to_pi.2489
	sw	t0, 0(s2)	! line 59-107
	fsw	f0, 8(s2)	! line 59-107
	sw	s1, 4(s2)	! line 59-107
	mv	s1, hp	! line 63-107
	addi	hp, hp, 8	! line 63-107
	li	t0, cos.2491
	sw	t0, 0(s1)	! line 63-107
	sw	s2, 4(s1)	! line 63-107
	li	s2, 1	! line 6
	li	t0, 0	! line 6
	sw	s1, 0(sp)	! line 6
	sw	s0, 4(sp)	! line 6
	mv	tmp, ra	! line 6
	mv	s1, t0	! line 6
	mv	s0, s2	! line 6
	sw	tmp, 12(sp)	! line 6
	addi	sp, sp, 16	! line 6
	jal	ra, min_caml_create_array	! line 6
	subi	sp, sp, 16	! line 6
	lw	tmp, 12(sp)	! line 6
	mv	ra, tmp	! line 6
	li	s1, 0	! line 11
	li	tmp, l.6142
	flw	f0, 0(tmp)	! line 11
	sw	s0, 8(sp)	! line 11
	mv	tmp, ra	! line 11
	mv	s0, s1	! line 11
	sw	tmp, 12(sp)	! line 11
	addi	sp, sp, 16	! line 11
	jal	ra, min_caml_create_float_array	! line 11
	subi	sp, sp, 16	! line 11
	lw	tmp, 12(sp)	! line 11
	mv	ra, tmp	! line 11
	li	s1, 60	! line 12
	li	s2, 0	! line 12
	mv	t0, hp	! line 12
	addi	hp, hp, 48	! line 12
	sw	s0, 40(t0)	! line 12
	sw	s0, 36(t0)	! line 12
	sw	s0, 32(t0)	! line 12
	sw	s0, 28(t0)	! line 12
	sw	s2, 24(t0)	! line 12
	sw	s0, 20(t0)	! line 12
	sw	s0, 16(t0)	! line 12
	sw	s2, 12(t0)	! line 12
	sw	s2, 8(t0)	! line 12
	sw	s2, 4(t0)	! line 12
	sw	s2, 0(t0)	! line 12
	mv	s0, t0	! line 12
	mv	tmp, ra	! line 11-12
	mv	t6, s1	! line 11-12
	mv	s1, s0	! line 11-12
	mv	s0, t6	! line 11-12
	sw	tmp, 12(sp)	! line 11-12
	addi	sp, sp, 16	! line 11-12
	jal	ra, min_caml_create_array	! line 11-12
	subi	sp, sp, 16	! line 11-12
	lw	tmp, 12(sp)	! line 11-12
	mv	ra, tmp	! line 11-12
	li	s1, 3	! line 16
	li	tmp, l.6142
	flw	f0, 0(tmp)	! line 16
	sw	s0, 12(sp)	! line 16
	mv	tmp, ra	! line 16
	mv	s0, s1	! line 16
	sw	tmp, 20(sp)	! line 16
	addi	sp, sp, 24	! line 16
	jal	ra, min_caml_create_float_array	! line 16
	subi	sp, sp, 24	! line 16
	lw	tmp, 20(sp)	! line 16
	mv	ra, tmp	! line 16
	li	s1, 3	! line 19
	li	tmp, l.6142
	flw	f0, 0(tmp)	! line 19
	sw	s0, 16(sp)	! line 19
	mv	tmp, ra	! line 19
	mv	s0, s1	! line 19
	sw	tmp, 20(sp)	! line 19
	addi	sp, sp, 24	! line 19
	jal	ra, min_caml_create_float_array	! line 19
	subi	sp, sp, 24	! line 19
	lw	tmp, 20(sp)	! line 19
	mv	ra, tmp	! line 19
	li	s1, 3	! line 22
	li	tmp, l.6142
	flw	f0, 0(tmp)	! line 22
	sw	s0, 20(sp)	! line 22
	mv	tmp, ra	! line 22
	mv	s0, s1	! line 22
	sw	tmp, 28(sp)	! line 22
	addi	sp, sp, 32	! line 22
	jal	ra, min_caml_create_float_array	! line 22
	subi	sp, sp, 32	! line 22
	lw	tmp, 28(sp)	! line 22
	mv	ra, tmp	! line 22
	li	s1, 1	! line 25
	li	tmp, l.6559
	flw	f0, 0(tmp)	! line 25
	sw	s0, 24(sp)	! line 25
	mv	tmp, ra	! line 25
	mv	s0, s1	! line 25
	sw	tmp, 28(sp)	! line 25
	addi	sp, sp, 32	! line 25
	jal	ra, min_caml_create_float_array	! line 25
	subi	sp, sp, 32	! line 25
	lw	tmp, 28(sp)	! line 25
	mv	ra, tmp	! line 25
	li	s1, 50	! line 28
	li	s2, 1	! line 28
	li	t0, -1	! line 28
	sw	s0, 28(sp)	! line 28
	sw	s1, 32(sp)	! line 28
	mv	tmp, ra	! line 28
	mv	s1, t0	! line 28
	mv	s0, s2	! line 28
	sw	tmp, 36(sp)	! line 28
	addi	sp, sp, 40	! line 28
	jal	ra, min_caml_create_array	! line 28
	subi	sp, sp, 40	! line 28
	lw	tmp, 36(sp)	! line 28
	mv	s1, s0	! line 28
	mv	ra, tmp	! line 28
	lw	s0, 32(sp)	! line 28
	mv	tmp, ra	! line 28
	sw	tmp, 36(sp)	! line 28
	addi	sp, sp, 40	! line 28
	jal	ra, min_caml_create_array	! line 28
	subi	sp, sp, 40	! line 28
	lw	tmp, 36(sp)	! line 28
	mv	ra, tmp	! line 28
	li	s1, 1	! line 31
	lw	s2, 0(s0)	! line 31
	sw	s0, 36(sp)	! line 31
	sw	s1, 40(sp)	! line 31
	mv	tmp, ra	! line 31
	mv	s0, s1	! line 31
	mv	s1, s2	! line 31
	sw	tmp, 44(sp)	! line 31
	addi	sp, sp, 48	! line 31
	jal	ra, min_caml_create_array	! line 31
	subi	sp, sp, 48	! line 31
	lw	tmp, 44(sp)	! line 31
	mv	s1, s0	! line 31
	mv	ra, tmp	! line 31
	lw	s0, 40(sp)	! line 31
	mv	tmp, ra	! line 31
	sw	tmp, 44(sp)	! line 31
	addi	sp, sp, 48	! line 31
	jal	ra, min_caml_create_array	! line 31
	subi	sp, sp, 48	! line 31
	lw	tmp, 44(sp)	! line 31
	mv	ra, tmp	! line 31
	li	s1, 1	! line 36
	li	tmp, l.6142
	flw	f0, 0(tmp)	! line 36
	sw	s0, 44(sp)	! line 36
	mv	tmp, ra	! line 36
	mv	s0, s1	! line 36
	sw	tmp, 52(sp)	! line 36
	addi	sp, sp, 56	! line 36
	jal	ra, min_caml_create_float_array	! line 36
	subi	sp, sp, 56	! line 36
	lw	tmp, 52(sp)	! line 36
	mv	ra, tmp	! line 36
	li	s1, 1	! line 39
	li	s2, 0	! line 39
	sw	s0, 48(sp)	! line 39
	mv	tmp, ra	! line 39
	mv	s0, s1	! line 39
	mv	s1, s2	! line 39
	sw	tmp, 52(sp)	! line 39
	addi	sp, sp, 56	! line 39
	jal	ra, min_caml_create_array	! line 39
	subi	sp, sp, 56	! line 39
	lw	tmp, 52(sp)	! line 39
	mv	ra, tmp	! line 39
	li	s1, 1	! line 42
	li	tmp, l.6506
	flw	f0, 0(tmp)	! line 42
	sw	s0, 52(sp)	! line 42
	mv	tmp, ra	! line 42
	mv	s0, s1	! line 42
	sw	tmp, 60(sp)	! line 42
	addi	sp, sp, 64	! line 42
	jal	ra, min_caml_create_float_array	! line 42
	subi	sp, sp, 64	! line 42
	lw	tmp, 60(sp)	! line 42
	mv	ra, tmp	! line 42
	li	s1, 3	! line 45
	li	tmp, l.6142
	flw	f0, 0(tmp)	! line 45
	sw	s0, 56(sp)	! line 45
	mv	tmp, ra	! line 45
	mv	s0, s1	! line 45
	sw	tmp, 60(sp)	! line 45
	addi	sp, sp, 64	! line 45
	jal	ra, min_caml_create_float_array	! line 45
	subi	sp, sp, 64	! line 45
	lw	tmp, 60(sp)	! line 45
	mv	ra, tmp	! line 45
	li	s1, 1	! line 48
	li	s2, 0	! line 48
	sw	s0, 60(sp)	! line 48
	mv	tmp, ra	! line 48
	mv	s0, s1	! line 48
	mv	s1, s2	! line 48
	sw	tmp, 68(sp)	! line 48
	addi	sp, sp, 72	! line 48
	jal	ra, min_caml_create_array	! line 48
	subi	sp, sp, 72	! line 48
	lw	tmp, 68(sp)	! line 48
	mv	ra, tmp	! line 48
	li	s1, 3	! line 51
	li	tmp, l.6142
	flw	f0, 0(tmp)	! line 51
	sw	s0, 64(sp)	! line 51
	mv	tmp, ra	! line 51
	mv	s0, s1	! line 51
	sw	tmp, 68(sp)	! line 51
	addi	sp, sp, 72	! line 51
	jal	ra, min_caml_create_float_array	! line 51
	subi	sp, sp, 72	! line 51
	lw	tmp, 68(sp)	! line 51
	mv	ra, tmp	! line 51
	li	s1, 3	! line 54
	li	tmp, l.6142
	flw	f0, 0(tmp)	! line 54
	sw	s0, 68(sp)	! line 54
	mv	tmp, ra	! line 54
	mv	s0, s1	! line 54
	sw	tmp, 76(sp)	! line 54
	addi	sp, sp, 80	! line 54
	jal	ra, min_caml_create_float_array	! line 54
	subi	sp, sp, 80	! line 54
	lw	tmp, 76(sp)	! line 54
	mv	ra, tmp	! line 54
	li	s1, 3	! line 58
	li	tmp, l.6142
	flw	f0, 0(tmp)	! line 58
	sw	s0, 72(sp)	! line 58
	mv	tmp, ra	! line 58
	mv	s0, s1	! line 58
	sw	tmp, 76(sp)	! line 58
	addi	sp, sp, 80	! line 58
	jal	ra, min_caml_create_float_array	! line 58
	subi	sp, sp, 80	! line 58
	lw	tmp, 76(sp)	! line 58
	mv	ra, tmp	! line 58
	li	s1, 3	! line 61
	li	tmp, l.6142
	flw	f0, 0(tmp)	! line 61
	sw	s0, 76(sp)	! line 61
	mv	tmp, ra	! line 61
	mv	s0, s1	! line 61
	sw	tmp, 84(sp)	! line 61
	addi	sp, sp, 88	! line 61
	jal	ra, min_caml_create_float_array	! line 61
	subi	sp, sp, 88	! line 61
	lw	tmp, 84(sp)	! line 61
	mv	ra, tmp	! line 61
	li	s1, 2	! line 65
	li	s2, 0	! line 65
	sw	s0, 80(sp)	! line 65
	mv	tmp, ra	! line 65
	mv	s0, s1	! line 65
	mv	s1, s2	! line 65
	sw	tmp, 84(sp)	! line 65
	addi	sp, sp, 88	! line 65
	jal	ra, min_caml_create_array	! line 65
	subi	sp, sp, 88	! line 65
	lw	tmp, 84(sp)	! line 65
	mv	ra, tmp	! line 65
	li	s1, 2	! line 68
	li	s2, 0	! line 68
	sw	s0, 84(sp)	! line 68
	mv	tmp, ra	! line 68
	mv	s0, s1	! line 68
	mv	s1, s2	! line 68
	sw	tmp, 92(sp)	! line 68
	addi	sp, sp, 96	! line 68
	jal	ra, min_caml_create_array	! line 68
	subi	sp, sp, 96	! line 68
	lw	tmp, 92(sp)	! line 68
	mv	ra, tmp	! line 68
	li	s1, 1	! line 71
	li	tmp, l.6142
	flw	f0, 0(tmp)	! line 71
	sw	s0, 88(sp)	! line 71
	mv	tmp, ra	! line 71
	mv	s0, s1	! line 71
	sw	tmp, 92(sp)	! line 71
	addi	sp, sp, 96	! line 71
	jal	ra, min_caml_create_float_array	! line 71
	subi	sp, sp, 96	! line 71
	lw	tmp, 92(sp)	! line 71
	mv	ra, tmp	! line 71
	li	s1, 3	! line 75
	li	tmp, l.6142
	flw	f0, 0(tmp)	! line 75
	sw	s0, 92(sp)	! line 75
	mv	tmp, ra	! line 75
	mv	s0, s1	! line 75
	sw	tmp, 100(sp)	! line 75
	addi	sp, sp, 104	! line 75
	jal	ra, min_caml_create_float_array	! line 75
	subi	sp, sp, 104	! line 75
	lw	tmp, 100(sp)	! line 75
	mv	ra, tmp	! line 75
	li	s1, 3	! line 78
	li	tmp, l.6142
	flw	f0, 0(tmp)	! line 78
	sw	s0, 96(sp)	! line 78
	mv	tmp, ra	! line 78
	mv	s0, s1	! line 78
	sw	tmp, 100(sp)	! line 78
	addi	sp, sp, 104	! line 78
	jal	ra, min_caml_create_float_array	! line 78
	subi	sp, sp, 104	! line 78
	lw	tmp, 100(sp)	! line 78
	mv	ra, tmp	! line 78
	li	s1, 3	! line 82
	li	tmp, l.6142
	flw	f0, 0(tmp)	! line 82
	sw	s0, 100(sp)	! line 82
	mv	tmp, ra	! line 82
	mv	s0, s1	! line 82
	sw	tmp, 108(sp)	! line 82
	addi	sp, sp, 112	! line 82
	jal	ra, min_caml_create_float_array	! line 82
	subi	sp, sp, 112	! line 82
	lw	tmp, 108(sp)	! line 82
	mv	ra, tmp	! line 82
	li	s1, 3	! line 84
	li	tmp, l.6142
	flw	f0, 0(tmp)	! line 84
	sw	s0, 104(sp)	! line 84
	mv	tmp, ra	! line 84
	mv	s0, s1	! line 84
	sw	tmp, 108(sp)	! line 84
	addi	sp, sp, 112	! line 84
	jal	ra, min_caml_create_float_array	! line 84
	subi	sp, sp, 112	! line 84
	lw	tmp, 108(sp)	! line 84
	mv	ra, tmp	! line 84
	li	s1, 3	! line 86
	li	tmp, l.6142
	flw	f0, 0(tmp)	! line 86
	sw	s0, 108(sp)	! line 86
	mv	tmp, ra	! line 86
	mv	s0, s1	! line 86
	sw	tmp, 116(sp)	! line 86
	addi	sp, sp, 120	! line 86
	jal	ra, min_caml_create_float_array	! line 86
	subi	sp, sp, 120	! line 86
	lw	tmp, 116(sp)	! line 86
	mv	ra, tmp	! line 86
	li	s1, 3	! line 90
	li	tmp, l.6142
	flw	f0, 0(tmp)	! line 90
	sw	s0, 112(sp)	! line 90
	mv	tmp, ra	! line 90
	mv	s0, s1	! line 90
	sw	tmp, 116(sp)	! line 90
	addi	sp, sp, 120	! line 90
	jal	ra, min_caml_create_float_array	! line 90
	subi	sp, sp, 120	! line 90
	lw	tmp, 116(sp)	! line 90
	mv	ra, tmp	! line 90
	li	s1, 0	! line 95
	li	tmp, l.6142
	flw	f0, 0(tmp)	! line 95
	sw	s0, 116(sp)	! line 95
	mv	tmp, ra	! line 95
	mv	s0, s1	! line 95
	sw	tmp, 124(sp)	! line 95
	addi	sp, sp, 128	! line 95
	jal	ra, min_caml_create_float_array	! line 95
	subi	sp, sp, 128	! line 95
	lw	tmp, 124(sp)	! line 95
	mv	s1, s0	! line 95
	mv	ra, tmp	! line 95
	li	s0, 0	! line 96
	sw	s1, 120(sp)	! line 96
	mv	tmp, ra	! line 96
	sw	tmp, 124(sp)	! line 96
	addi	sp, sp, 128	! line 96
	jal	ra, min_caml_create_array	! line 96
	subi	sp, sp, 128	! line 96
	lw	tmp, 124(sp)	! line 96
	mv	ra, tmp	! line 96
	li	s1, 0	! line 97
	mv	s2, hp	! line 97
	addi	hp, hp, 8	! line 97
	sw	s0, 4(s2)	! line 97
	lw	s0, 120(sp)	! line 97
	sw	s0, 0(s2)	! line 97
	mv	s0, s2	! line 97
	mv	tmp, ra	! line 97
	mv	t6, s1	! line 97
	mv	s1, s0	! line 97
	mv	s0, t6	! line 97
	sw	tmp, 124(sp)	! line 97
	addi	sp, sp, 128	! line 97
	jal	ra, min_caml_create_array	! line 97
	subi	sp, sp, 128	! line 97
	lw	tmp, 124(sp)	! line 97
	mv	s1, s0	! line 97
	mv	ra, tmp	! line 97
	li	s0, 5	! line 98
	mv	tmp, ra	! line 95-98
	sw	tmp, 124(sp)	! line 95-98
	addi	sp, sp, 128	! line 95-98
	jal	ra, min_caml_create_array	! line 95-98
	subi	sp, sp, 128	! line 95-98
	lw	tmp, 124(sp)	! line 95-98
	mv	ra, tmp	! line 95-98
	li	s1, 0	! line 103
	li	tmp, l.6142
	flw	f0, 0(tmp)	! line 103
	sw	s0, 124(sp)	! line 103
	mv	tmp, ra	! line 103
	mv	s0, s1	! line 103
	sw	tmp, 132(sp)	! line 103
	addi	sp, sp, 136	! line 103
	jal	ra, min_caml_create_float_array	! line 103
	subi	sp, sp, 136	! line 103
	lw	tmp, 132(sp)	! line 103
	mv	ra, tmp	! line 103
	li	s1, 3	! line 104
	li	tmp, l.6142
	flw	f0, 0(tmp)	! line 104
	sw	s0, 128(sp)	! line 104
	mv	tmp, ra	! line 104
	mv	s0, s1	! line 104
	sw	tmp, 132(sp)	! line 104
	addi	sp, sp, 136	! line 104
	jal	ra, min_caml_create_float_array	! line 104
	subi	sp, sp, 136	! line 104
	lw	tmp, 132(sp)	! line 104
	mv	ra, tmp	! line 104
	li	s1, 60	! line 105
	lw	s2, 128(sp)	! line 105
	sw	s0, 132(sp)	! line 105
	mv	tmp, ra	! line 105
	mv	s0, s1	! line 105
	mv	s1, s2	! line 105
	sw	tmp, 140(sp)	! line 105
	addi	sp, sp, 144	! line 105
	jal	ra, min_caml_create_array	! line 105
	subi	sp, sp, 144	! line 105
	lw	tmp, 140(sp)	! line 105
	mv	ra, tmp	! line 105
	mv	s1, hp	! line 103-106
	addi	hp, hp, 8	! line 103-106
	sw	s0, 4(s1)	! line 103-106
	lw	s0, 132(sp)	! line 103-106
	sw	s0, 0(s1)	! line 103-106
	mv	s0, s1	! line 103-106
	li	s1, 0	! line 111
	li	tmp, l.6142
	flw	f0, 0(tmp)	! line 111
	sw	s0, 136(sp)	! line 111
	mv	tmp, ra	! line 111
	mv	s0, s1	! line 111
	sw	tmp, 140(sp)	! line 111
	addi	sp, sp, 144	! line 111
	jal	ra, min_caml_create_float_array	! line 111
	subi	sp, sp, 144	! line 111
	lw	tmp, 140(sp)	! line 111
	mv	s1, s0	! line 111
	mv	ra, tmp	! line 111
	li	s0, 0	! line 112
	sw	s1, 140(sp)	! line 112
	mv	tmp, ra	! line 112
	sw	tmp, 148(sp)	! line 112
	addi	sp, sp, 152	! line 112
	jal	ra, min_caml_create_array	! line 112
	subi	sp, sp, 152	! line 112
	lw	tmp, 148(sp)	! line 112
	mv	ra, tmp	! line 112
	mv	s1, hp	! line 113
	addi	hp, hp, 8	! line 113
	sw	s0, 4(s1)	! line 113
	lw	s0, 140(sp)	! line 113
	sw	s0, 0(s1)	! line 113
	mv	s0, s1	! line 113
	li	s1, 180	! line 114
	li	s2, 0	! line 114
	li	tmp, l.6142
	flw	f0, 0(tmp)	! line 114
	mv	t0, hp	! line 114
	addi	hp, hp, 16	! line 114
	fsw	f0, 8(t0)	! line 114
	sw	s0, 4(t0)	! line 114
	sw	s2, 0(t0)	! line 114
	mv	s0, t0	! line 114
	mv	tmp, ra	! line 111-114
	mv	t6, s1	! line 111-114
	mv	s1, s0	! line 111-114
	mv	s0, t6	! line 111-114
	sw	tmp, 148(sp)	! line 111-114
	addi	sp, sp, 152	! line 111-114
	jal	ra, min_caml_create_array	! line 111-114
	subi	sp, sp, 152	! line 111-114
	lw	tmp, 148(sp)	! line 111-114
	mv	ra, tmp	! line 111-114
	li	s1, 1	! line 118
	li	s2, 0	! line 118
	sw	s0, 144(sp)	! line 118
	mv	tmp, ra	! line 118
	mv	s0, s1	! line 118
	mv	s1, s2	! line 118
	sw	tmp, 148(sp)	! line 118
	addi	sp, sp, 152	! line 118
	jal	ra, min_caml_create_array	! line 118
	subi	sp, sp, 152	! line 118
	lw	tmp, 148(sp)	! line 118
	mv	ra, tmp	! line 118
	mv	s1, hp	! line 19-2189
	addi	hp, hp, 32	! line 19-2189
	li	s2, read_screen_settings.2650
	sw	s2, 0(s1)	! line 19-2189
	lw	s2, 20(sp)	! line 19-2189
	sw	s2, 28(s1)	! line 19-2189
	lw	t0, 4(sp)	! line 19-2189
	sw	t0, 24(s1)	! line 19-2189
	lw	t1, 112(sp)	! line 19-2189
	sw	t1, 20(s1)	! line 19-2189
	lw	t2, 108(sp)	! line 19-2189
	sw	t2, 16(s1)	! line 19-2189
	lw	t3, 104(sp)	! line 19-2189
	sw	t3, 12(s1)	! line 19-2189
	lw	t4, 16(sp)	! line 19-2189
	sw	t4, 8(s1)	! line 19-2189
	lw	t4, 0(sp)	! line 19-2189
	sw	t4, 4(s1)	! line 19-2189
	mv	t5, hp	! line 473-2189
	addi	hp, hp, 24	! line 473-2189
	li	t6, read_light.2652
	sw	t6, 0(t5)	! line 473-2189
	sw	t0, 16(t5)	! line 473-2189
	lw	t6, 24(sp)	! line 473-2189
	sw	t6, 12(t5)	! line 473-2189
	sw	t4, 8(t5)	! line 473-2189
	lw	t7, 28(sp)	! line 473-2189
	sw	t7, 4(t5)	! line 473-2189
	mv	t2, hp	! line 495-2189
	addi	hp, hp, 16	! line 495-2189
	li	t1, rotate_quadratic_matrix.2654
	sw	t1, 0(t2)	! line 495-2189
	sw	t0, 8(t2)	! line 495-2189
	sw	t4, 4(t2)	! line 495-2189
	mv	t1, hp	! line 536-2189
	addi	hp, hp, 16	! line 536-2189
	li	t3, read_nth_object.2657
	sw	t3, 0(t1)	! line 536-2189
	sw	t2, 8(t1)	! line 536-2189
	lw	t2, 12(sp)	! line 536-2189
	sw	t2, 4(t1)	! line 536-2189
	mv	t3, hp	! line 619-2189
	addi	hp, hp, 16	! line 619-2189
	li	s2, read_object.2659
	sw	s2, 0(t3)	! line 619-2189
	sw	t1, 8(t3)	! line 619-2189
	lw	s2, 8(sp)	! line 619-2189
	sw	s2, 4(t3)	! line 619-2189
	mv	t1, hp	! line 628-2189
	addi	hp, hp, 8	! line 628-2189
	li	t7, read_all_object.2661
	sw	t7, 0(t1)	! line 628-2189
	sw	t3, 4(t1)	! line 628-2189
	mv	t3, hp	! line 635-2189
	addi	hp, hp, 8	! line 635-2189
	li	t7, read_and_network.2667
	sw	t7, 0(t3)	! line 635-2189
	lw	t7, 36(sp)	! line 635-2189
	sw	t7, 4(t3)	! line 635-2189
	sw	s0, 148(sp)	! line 661-2189
	mv	s0, hp	! line 661-2189
	addi	hp, hp, 24	! line 661-2189
	li	t4, read_parameter.2669
	sw	t4, 0(s0)	! line 661-2189
	sw	s1, 20(s0)	! line 661-2189
	sw	t5, 16(s0)	! line 661-2189
	sw	t3, 12(s0)	! line 661-2189
	sw	t1, 8(s0)	! line 661-2189
	lw	s1, 44(sp)	! line 661-2189
	sw	s1, 4(s0)	! line 661-2189
	mv	t1, hp	! line 677-2189
	addi	hp, hp, 8	! line 677-2189
	li	t3, solver_rect_surface.2671
	sw	t3, 0(t1)	! line 677-2189
	lw	t3, 48(sp)	! line 677-2189
	sw	t3, 4(t1)	! line 677-2189
	mv	t4, hp	! line 692-2189
	addi	hp, hp, 8	! line 692-2189
	li	t5, solver_rect.2680
	sw	t5, 0(t4)	! line 692-2189
	sw	t1, 4(t4)	! line 692-2189
	mv	t1, hp	! line 701-2189
	addi	hp, hp, 8	! line 701-2189
	li	t5, solver_surface.2686
	sw	t5, 0(t1)	! line 701-2189
	sw	t3, 4(t1)	! line 701-2189
	mv	t5, hp	! line 715-2189
	addi	hp, hp, 8	! line 715-2189
	sw	s0, 152(sp)	! line 715-2189
	li	s0, solver_second.2705
	sw	s0, 0(t5)	! line 715-2189
	sw	t3, 4(t5)	! line 715-2189
	mv	s0, hp	! line 777-2189
	addi	hp, hp, 24	! line 777-2189
	li	t0, solver.2711
	sw	t0, 0(s0)	! line 777-2189
	sw	t1, 16(s0)	! line 777-2189
	sw	t5, 12(s0)	! line 777-2189
	sw	t4, 8(s0)	! line 777-2189
	sw	t2, 4(s0)	! line 777-2189
	mv	t0, hp	! line 794-2189
	addi	hp, hp, 8	! line 794-2189
	li	t1, solver_rect_fast.2715
	sw	t1, 0(t0)	! line 794-2189
	sw	t3, 4(t0)	! line 794-2189
	mv	t1, hp	! line 827-2189
	addi	hp, hp, 8	! line 827-2189
	li	t4, solver_surface_fast.2722
	sw	t4, 0(t1)	! line 827-2189
	sw	t3, 4(t1)	! line 827-2189
	mv	t4, hp	! line 836-2189
	addi	hp, hp, 8	! line 836-2189
	li	t5, solver_second_fast.2728
	sw	t5, 0(t4)	! line 836-2189
	sw	t3, 4(t4)	! line 836-2189
	mv	t5, hp	! line 856-2189
	addi	hp, hp, 24	! line 856-2189
	li	s1, solver_fast.2734
	sw	s1, 0(t5)	! line 856-2189
	sw	t1, 16(t5)	! line 856-2189
	sw	t4, 12(t5)	! line 856-2189
	sw	t0, 8(t5)	! line 856-2189
	sw	t2, 4(t5)	! line 856-2189
	mv	s1, hp	! line 876-2189
	addi	hp, hp, 8	! line 876-2189
	li	t1, solver_surface_fast2.2738
	sw	t1, 0(s1)	! line 876-2189
	sw	t3, 4(s1)	! line 876-2189
	mv	t1, hp	! line 884-2189
	addi	hp, hp, 8	! line 884-2189
	li	t4, solver_second_fast2.2745
	sw	t4, 0(t1)	! line 884-2189
	sw	t3, 4(t1)	! line 884-2189
	mv	t4, hp	! line 903-2189
	addi	hp, hp, 24	! line 903-2189
	sw	s0, 156(sp)	! line 903-2189
	li	s0, solver_fast2.2752
	sw	s0, 0(t4)	! line 903-2189
	sw	s1, 16(t4)	! line 903-2189
	sw	t1, 12(t4)	! line 903-2189
	sw	t0, 8(t4)	! line 903-2189
	sw	t2, 4(t4)	! line 903-2189
	mv	s0, hp	! line 923-2189
	addi	hp, hp, 8	! line 923-2189
	li	s1, iter_setup_dirvec_constants.2764
	sw	s1, 0(s0)	! line 923-2189
	sw	t2, 4(s0)	! line 923-2189
	mv	s1, hp	! line 1014-2189
	addi	hp, hp, 16	! line 1014-2189
	li	t0, setup_dirvec_constants.2767
	sw	t0, 0(s1)	! line 1014-2189
	sw	s2, 8(s1)	! line 1014-2189
	sw	s0, 4(s1)	! line 1014-2189
	mv	s0, hp	! line 1020-2189
	addi	hp, hp, 8	! line 1020-2189
	li	t0, setup_startp_constants.2769
	sw	t0, 0(s0)	! line 1020-2189
	sw	t2, 4(s0)	! line 1020-2189
	mv	t0, hp	! line 1039-2189
	addi	hp, hp, 16	! line 1039-2189
	li	t1, setup_startp.2772
	sw	t1, 0(t0)	! line 1039-2189
	lw	t1, 100(sp)	! line 1039-2189
	sw	t1, 12(t0)	! line 1039-2189
	sw	s0, 8(t0)	! line 1039-2189
	sw	s2, 4(t0)	! line 1039-2189
	mv	s0, hp	! line 1049-2189
	addi	hp, hp, 8	! line 1049-2189
	sw	s1, 160(sp)	! line 1049-2189
	li	s1, check_all_inside.2794
	sw	s1, 0(s0)	! line 1049-2189
	sw	t2, 4(s0)	! line 1049-2189
	mv	s1, hp	! line 1105-2189
	addi	hp, hp, 32	! line 1105-2189
	li	s2, shadow_check_and_group.2800
	sw	s2, 0(s1)	! line 1105-2189
	sw	t5, 28(s1)	! line 1105-2189
	sw	t3, 24(s1)	! line 1105-2189
	sw	t2, 20(s1)	! line 1105-2189
	lw	s2, 136(sp)	! line 1105-2189
	sw	s2, 16(s1)	! line 1105-2189
	sw	t6, 12(s1)	! line 1105-2189
	lw	t6, 60(sp)	! line 1105-2189
	sw	t6, 8(s1)	! line 1105-2189
	sw	s0, 4(s1)	! line 1105-2189
	sw	t0, 164(sp)	! line 1135-2189
	mv	t0, hp	! line 1135-2189
	addi	hp, hp, 16	! line 1135-2189
	sw	t4, 168(sp)	! line 1135-2189
	li	t4, shadow_check_one_or_group.2803
	sw	t4, 0(t0)	! line 1135-2189
	sw	s1, 8(t0)	! line 1135-2189
	sw	t7, 4(t0)	! line 1135-2189
	mv	s1, hp	! line 1150-2189
	addi	hp, hp, 24	! line 1150-2189
	li	t4, shadow_check_one_or_matrix.2806
	sw	t4, 0(s1)	! line 1150-2189
	sw	t5, 20(s1)	! line 1150-2189
	sw	t3, 16(s1)	! line 1150-2189
	sw	t0, 12(s1)	! line 1150-2189
	sw	s2, 8(s1)	! line 1150-2189
	sw	t6, 4(s1)	! line 1150-2189
	mv	t0, hp	! line 1184-2189
	addi	hp, hp, 40	! line 1184-2189
	li	t4, solve_each_element.2809
	sw	t4, 0(t0)	! line 1184-2189
	lw	t4, 56(sp)	! line 1184-2189
	sw	t4, 36(t0)	! line 1184-2189
	lw	t5, 96(sp)	! line 1184-2189
	sw	t5, 32(t0)	! line 1184-2189
	sw	t3, 28(t0)	! line 1184-2189
	lw	s2, 156(sp)	! line 1184-2189
	sw	s2, 24(t0)	! line 1184-2189
	sw	t2, 20(t0)	! line 1184-2189
	sw	s1, 172(sp)	! line 1184-2189
	lw	s1, 52(sp)	! line 1184-2189
	sw	s1, 16(t0)	! line 1184-2189
	sw	t6, 12(t0)	! line 1184-2189
	lw	t6, 64(sp)	! line 1184-2189
	sw	t6, 8(t0)	! line 1184-2189
	sw	s0, 4(t0)	! line 1184-2189
	sw	s0, 176(sp)	! line 1225-2189
	mv	s0, hp	! line 1225-2189
	addi	hp, hp, 16	! line 1225-2189
	li	t6, solve_one_or_network.2813
	sw	t6, 0(s0)	! line 1225-2189
	sw	t0, 8(s0)	! line 1225-2189
	sw	t7, 4(s0)	! line 1225-2189
	mv	t0, hp	! line 1235-2189
	addi	hp, hp, 24	! line 1235-2189
	li	t6, trace_or_matrix.2817
	sw	t6, 0(t0)	! line 1235-2189
	sw	t4, 20(t0)	! line 1235-2189
	sw	t5, 16(t0)	! line 1235-2189
	sw	t3, 12(t0)	! line 1235-2189
	sw	s2, 8(t0)	! line 1235-2189
	sw	s0, 4(t0)	! line 1235-2189
	mv	s0, hp	! line 1262-2189
	addi	hp, hp, 16	! line 1262-2189
	li	s2, judge_intersection.2821
	sw	s2, 0(s0)	! line 1262-2189
	sw	t0, 12(s0)	! line 1262-2189
	sw	t4, 8(s0)	! line 1262-2189
	lw	s2, 44(sp)	! line 1262-2189
	sw	s2, 4(s0)	! line 1262-2189
	mv	t0, hp	! line 1275-2189
	addi	hp, hp, 40	! line 1275-2189
	li	t6, solve_each_element_fast.2823
	sw	t6, 0(t0)	! line 1275-2189
	sw	t4, 36(t0)	! line 1275-2189
	sw	t1, 32(t0)	! line 1275-2189
	lw	t1, 168(sp)	! line 1275-2189
	sw	t1, 28(t0)	! line 1275-2189
	sw	t3, 24(t0)	! line 1275-2189
	sw	t2, 20(t0)	! line 1275-2189
	sw	s1, 16(t0)	! line 1275-2189
	lw	t6, 60(sp)	! line 1275-2189
	sw	t6, 12(t0)	! line 1275-2189
	sw	s0, 180(sp)	! line 1275-2189
	lw	s0, 64(sp)	! line 1275-2189
	sw	s0, 8(t0)	! line 1275-2189
	lw	t2, 176(sp)	! line 1275-2189
	sw	t2, 4(t0)	! line 1275-2189
	mv	t2, hp	! line 1316-2189
	addi	hp, hp, 16	! line 1316-2189
	li	t5, solve_one_or_network_fast.2827
	sw	t5, 0(t2)	! line 1316-2189
	sw	t0, 8(t2)	! line 1316-2189
	sw	t7, 4(t2)	! line 1316-2189
	mv	t0, hp	! line 1326-2189
	addi	hp, hp, 24	! line 1326-2189
	li	t5, trace_or_matrix_fast.2831
	sw	t5, 0(t0)	! line 1326-2189
	sw	t4, 16(t0)	! line 1326-2189
	sw	t1, 12(t0)	! line 1326-2189
	sw	t3, 8(t0)	! line 1326-2189
	sw	t2, 4(t0)	! line 1326-2189
	mv	t1, hp	! line 1350-2189
	addi	hp, hp, 16	! line 1350-2189
	li	t2, judge_intersection_fast.2835
	sw	t2, 0(t1)	! line 1350-2189
	sw	t0, 12(t1)	! line 1350-2189
	sw	t4, 8(t1)	! line 1350-2189
	sw	s2, 4(t1)	! line 1350-2189
	mv	t0, hp	! line 1369-2189
	addi	hp, hp, 16	! line 1369-2189
	li	t2, get_nvector_rect.2837
	sw	t2, 0(t0)	! line 1369-2189
	lw	t2, 68(sp)	! line 1369-2189
	sw	t2, 8(t0)	! line 1369-2189
	sw	s1, 4(t0)	! line 1369-2189
	mv	t3, hp	! line 1377-2189
	addi	hp, hp, 8	! line 1377-2189
	li	t5, get_nvector_plane.2839
	sw	t5, 0(t3)	! line 1377-2189
	sw	t2, 4(t3)	! line 1377-2189
	mv	t5, hp	! line 1385-2189
	addi	hp, hp, 16	! line 1385-2189
	li	t7, get_nvector_second.2841
	sw	t7, 0(t5)	! line 1385-2189
	sw	t2, 8(t5)	! line 1385-2189
	sw	t6, 4(t5)	! line 1385-2189
	mv	t7, hp	! line 1407-2189
	addi	hp, hp, 16	! line 1407-2189
	li	t6, get_nvector.2843
	sw	t6, 0(t7)	! line 1407-2189
	sw	t5, 12(t7)	! line 1407-2189
	sw	t0, 8(t7)	! line 1407-2189
	sw	t3, 4(t7)	! line 1407-2189
	mv	t0, hp	! line 1421-2189
	addi	hp, hp, 16	! line 1421-2189
	li	t3, utexture.2846
	sw	t3, 0(t0)	! line 1421-2189
	lw	t3, 72(sp)	! line 1421-2189
	sw	t3, 12(t0)	! line 1421-2189
	lw	t5, 4(sp)	! line 1421-2189
	sw	t5, 8(t0)	! line 1421-2189
	lw	t6, 0(sp)	! line 1421-2189
	sw	t6, 4(t0)	! line 1421-2189
	mv	t6, hp	! line 1497-2189
	addi	hp, hp, 16	! line 1497-2189
	li	t5, add_light.2849
	sw	t5, 0(t6)	! line 1497-2189
	sw	t3, 8(t6)	! line 1497-2189
	lw	t5, 80(sp)	! line 1497-2189
	sw	t5, 4(t6)	! line 1497-2189
	sw	t7, 184(sp)	! line 1514-2189
	mv	t7, hp	! line 1514-2189
	addi	hp, hp, 40	! line 1514-2189
	li	t5, trace_reflections.2853
	sw	t5, 0(t7)	! line 1514-2189
	lw	t5, 172(sp)	! line 1514-2189
	sw	t5, 32(t7)	! line 1514-2189
	lw	t5, 144(sp)	! line 1514-2189
	sw	t5, 28(t7)	! line 1514-2189
	sw	s2, 24(t7)	! line 1514-2189
	sw	t2, 20(t7)	! line 1514-2189
	sw	t1, 16(t7)	! line 1514-2189
	sw	s1, 12(t7)	! line 1514-2189
	sw	s0, 8(t7)	! line 1514-2189
	sw	t6, 4(t7)	! line 1514-2189
	mv	t5, hp	! line 1541-2189
	addi	hp, hp, 88	! line 1541-2189
	sw	t1, 188(sp)	! line 1541-2189
	li	t1, trace_ray.2858
	sw	t1, 0(t5)	! line 1541-2189
	sw	t0, 80(t5)	! line 1541-2189
	sw	t7, 76(t5)	! line 1541-2189
	sw	t4, 72(t5)	! line 1541-2189
	sw	t3, 68(t5)	! line 1541-2189
	lw	t1, 96(sp)	! line 1541-2189
	sw	t1, 64(t5)	! line 1541-2189
	lw	t4, 172(sp)	! line 1541-2189
	sw	t4, 60(t5)	! line 1541-2189
	lw	t7, 164(sp)	! line 1541-2189
	sw	t7, 56(t5)	! line 1541-2189
	lw	t1, 80(sp)	! line 1541-2189
	sw	t1, 52(t5)	! line 1541-2189
	sw	s2, 48(t5)	! line 1541-2189
	lw	t1, 12(sp)	! line 1541-2189
	sw	t1, 44(t5)	! line 1541-2189
	sw	t2, 40(t5)	! line 1541-2189
	lw	t7, 148(sp)	! line 1541-2189
	sw	t7, 36(t5)	! line 1541-2189
	lw	t7, 24(sp)	! line 1541-2189
	sw	t7, 32(t5)	! line 1541-2189
	lw	t7, 180(sp)	! line 1541-2189
	sw	t7, 28(t5)	! line 1541-2189
	sw	s1, 24(t5)	! line 1541-2189
	lw	s1, 60(sp)	! line 1541-2189
	sw	s1, 20(t5)	! line 1541-2189
	sw	s0, 16(t5)	! line 1541-2189
	lw	t7, 184(sp)	! line 1541-2189
	sw	t7, 12(t5)	! line 1541-2189
	lw	t7, 28(sp)	! line 1541-2189
	sw	t7, 8(t5)	! line 1541-2189
	sw	t6, 4(t5)	! line 1541-2189
	mv	t6, hp	! line 1631-2189
	addi	hp, hp, 56	! line 1631-2189
	li	t7, trace_diffuse_ray.2864
	sw	t7, 0(t6)	! line 1631-2189
	sw	t0, 48(t6)	! line 1631-2189
	sw	t3, 44(t6)	! line 1631-2189
	sw	t4, 40(t6)	! line 1631-2189
	sw	s2, 36(t6)	! line 1631-2189
	sw	t1, 32(t6)	! line 1631-2189
	sw	t2, 28(t6)	! line 1631-2189
	lw	s2, 24(sp)	! line 1631-2189
	sw	s2, 24(t6)	! line 1631-2189
	lw	t0, 188(sp)	! line 1631-2189
	sw	t0, 20(t6)	! line 1631-2189
	sw	s1, 16(t6)	! line 1631-2189
	sw	s0, 12(t6)	! line 1631-2189
	lw	s0, 184(sp)	! line 1631-2189
	sw	s0, 8(t6)	! line 1631-2189
	lw	s0, 76(sp)	! line 1631-2189
	sw	s0, 4(t6)	! line 1631-2189
	mv	s1, hp	! line 1649-2189
	addi	hp, hp, 8	! line 1649-2189
	li	t0, iter_trace_diffuse_rays.2867
	sw	t0, 0(s1)	! line 1649-2189
	sw	t6, 4(s1)	! line 1649-2189
	mv	t0, hp	! line 1664-2189
	addi	hp, hp, 16	! line 1664-2189
	li	t2, trace_diffuse_rays.2872
	sw	t2, 0(t0)	! line 1664-2189
	lw	t2, 164(sp)	! line 1664-2189
	sw	t2, 8(t0)	! line 1664-2189
	sw	s1, 4(t0)	! line 1664-2189
	mv	s1, hp	! line 1672-2189
	addi	hp, hp, 16	! line 1672-2189
	li	t2, trace_diffuse_ray_80percent.2876
	sw	t2, 0(s1)	! line 1672-2189
	sw	t0, 8(s1)	! line 1672-2189
	lw	t2, 124(sp)	! line 1672-2189
	sw	t2, 4(s1)	! line 1672-2189
	mv	t3, hp	! line 1697-2189
	addi	hp, hp, 16	! line 1697-2189
	li	t4, calc_diffuse_using_1point.2880
	sw	t4, 0(t3)	! line 1697-2189
	sw	s1, 12(t3)	! line 1697-2189
	lw	s1, 80(sp)	! line 1697-2189
	sw	s1, 8(t3)	! line 1697-2189
	sw	s0, 4(t3)	! line 1697-2189
	mv	t4, hp	! line 1715-2189
	addi	hp, hp, 16	! line 1715-2189
	li	t6, calc_diffuse_using_5points.2883
	sw	t6, 0(t4)	! line 1715-2189
	sw	s1, 8(t4)	! line 1715-2189
	sw	s0, 4(t4)	! line 1715-2189
	mv	t6, hp	! line 1735-2189
	addi	hp, hp, 8	! line 1735-2189
	li	t7, do_without_neighbors.2889
	sw	t7, 0(t6)	! line 1735-2189
	sw	t3, 4(t6)	! line 1735-2189
	mv	t3, hp	! line 1750-2189
	addi	hp, hp, 8	! line 1750-2189
	li	t7, neighbors_exist.2892
	sw	t7, 0(t3)	! line 1750-2189
	lw	t7, 84(sp)	! line 1750-2189
	sw	t7, 4(t3)	! line 1750-2189
	mv	t1, hp	! line 1762-2189
	addi	hp, hp, 16	! line 1762-2189
	li	s2, try_exploit_neighbors.2905
	sw	s2, 0(t1)	! line 1762-2189
	sw	t6, 8(t1)	! line 1762-2189
	sw	t4, 4(t1)	! line 1762-2189
	mv	s2, hp	! line 1809-2189
	addi	hp, hp, 8	! line 1809-2189
	li	t4, write_ppm_header.2912
	sw	t4, 0(s2)	! line 1809-2189
	sw	t7, 4(s2)	! line 1809-2189
	mv	t4, hp	! line 1823-2189
	addi	hp, hp, 8	! line 1823-2189
	sw	s2, 192(sp)	! line 1823-2189
	li	s2, write_rgb.2918
	sw	s2, 0(t4)	! line 1823-2189
	sw	s1, 4(t4)	! line 1823-2189
	mv	s2, hp	! line 1855-2189
	addi	hp, hp, 16	! line 1855-2189
	sw	t6, 196(sp)	! line 1855-2189
	li	t6, pretrace_diffuse_rays.2920
	sw	t6, 0(s2)	! line 1855-2189
	sw	t0, 12(s2)	! line 1855-2189
	sw	t2, 8(s2)	! line 1855-2189
	sw	s0, 4(s2)	! line 1855-2189
	mv	s0, hp	! line 1884-2189
	addi	hp, hp, 40	! line 1884-2189
	li	t0, pretrace_pixels.2923
	sw	t0, 0(s0)	! line 1884-2189
	lw	t0, 20(sp)	! line 1884-2189
	sw	t0, 36(s0)	! line 1884-2189
	sw	t5, 32(s0)	! line 1884-2189
	lw	t0, 96(sp)	! line 1884-2189
	sw	t0, 28(s0)	! line 1884-2189
	lw	t0, 104(sp)	! line 1884-2189
	sw	t0, 24(s0)	! line 1884-2189
	lw	t0, 92(sp)	! line 1884-2189
	sw	t0, 20(s0)	! line 1884-2189
	sw	s1, 16(s0)	! line 1884-2189
	lw	t5, 116(sp)	! line 1884-2189
	sw	t5, 12(s0)	! line 1884-2189
	sw	s2, 8(s0)	! line 1884-2189
	lw	s2, 88(sp)	! line 1884-2189
	sw	s2, 4(s0)	! line 1884-2189
	mv	t5, hp	! line 1909-2189
	addi	hp, hp, 32	! line 1909-2189
	li	t6, pretrace_line.2930
	sw	t6, 0(t5)	! line 1909-2189
	lw	t6, 112(sp)	! line 1909-2189
	sw	t6, 24(t5)	! line 1909-2189
	lw	t6, 108(sp)	! line 1909-2189
	sw	t6, 20(t5)	! line 1909-2189
	sw	t0, 16(t5)	! line 1909-2189
	sw	s0, 12(t5)	! line 1909-2189
	sw	t7, 8(t5)	! line 1909-2189
	sw	s2, 4(t5)	! line 1909-2189
	mv	s0, hp	! line 1923-2189
	addi	hp, hp, 32	! line 1923-2189
	li	t6, scan_pixel.2934
	sw	t6, 0(s0)	! line 1923-2189
	sw	t4, 24(s0)	! line 1923-2189
	sw	t1, 20(s0)	! line 1923-2189
	sw	s1, 16(s0)	! line 1923-2189
	sw	t3, 12(s0)	! line 1923-2189
	sw	t7, 8(s0)	! line 1923-2189
	lw	s1, 196(sp)	! line 1923-2189
	sw	s1, 4(s0)	! line 1923-2189
	mv	s1, hp	! line 1943-2189
	addi	hp, hp, 16	! line 1943-2189
	li	t1, scan_line.2941
	sw	t1, 0(s1)	! line 1943-2189
	sw	s0, 12(s1)	! line 1943-2189
	sw	t5, 8(s1)	! line 1943-2189
	sw	t7, 4(s1)	! line 1943-2189
	mv	s0, hp	! line 1959-2189
	addi	hp, hp, 8	! line 1959-2189
	li	t1, create_pixelline.2955
	sw	t1, 0(s0)	! line 1959-2189
	sw	t7, 4(s0)	! line 1959-2189
	mv	t1, hp	! line 2002-2189
	addi	hp, hp, 16	! line 2002-2189
	li	t3, tan.2957
	sw	t3, 0(t1)	! line 2002-2189
	lw	t3, 4(sp)	! line 2002-2189
	sw	t3, 8(t1)	! line 2002-2189
	lw	t3, 0(sp)	! line 2002-2189
	sw	t3, 4(t1)	! line 2002-2189
	mv	t3, hp	! line 2007-2189
	addi	hp, hp, 8	! line 2007-2189
	li	t4, adjust_position.2959
	sw	t4, 0(t3)	! line 2007-2189
	sw	t1, 4(t3)	! line 2007-2189
	mv	t1, hp	! line 2016-2189
	addi	hp, hp, 16	! line 2016-2189
	li	t4, calc_dirvec.2962
	sw	t4, 0(t1)	! line 2016-2189
	sw	t2, 8(t1)	! line 2016-2189
	sw	t3, 4(t1)	! line 2016-2189
	mv	t3, hp	! line 2037-2189
	addi	hp, hp, 8	! line 2037-2189
	li	t4, calc_dirvecs.2970
	sw	t4, 0(t3)	! line 2037-2189
	sw	t1, 4(t3)	! line 2037-2189
	mv	t1, hp	! line 2051-2189
	addi	hp, hp, 8	! line 2051-2189
	li	t4, calc_dirvec_rows.2975
	sw	t4, 0(t1)	! line 2051-2189
	sw	t3, 4(t1)	! line 2051-2189
	mv	t3, hp	! line 2062-2189
	addi	hp, hp, 8	! line 2062-2189
	li	t4, create_dirvec.2979
	sw	t4, 0(t3)	! line 2062-2189
	lw	t4, 8(sp)	! line 2062-2189
	sw	t4, 4(t3)	! line 2062-2189
	mv	t6, hp	! line 2068-2189
	addi	hp, hp, 8	! line 2068-2189
	sw	s0, 200(sp)	! line 2068-2189
	li	s0, create_dirvec_elements.2981
	sw	s0, 0(t6)	! line 2068-2189
	sw	t3, 4(t6)	! line 2068-2189
	mv	s0, hp	! line 2075-2189
	addi	hp, hp, 16	! line 2075-2189
	li	s2, create_dirvecs.2984
	sw	s2, 0(s0)	! line 2075-2189
	sw	t2, 12(s0)	! line 2075-2189
	sw	t6, 8(s0)	! line 2075-2189
	sw	t3, 4(s0)	! line 2075-2189
	mv	s2, hp	! line 2085-2189
	addi	hp, hp, 8	! line 2085-2189
	li	t6, init_dirvec_constants.2986
	sw	t6, 0(s2)	! line 2085-2189
	lw	t6, 160(sp)	! line 2085-2189
	sw	t6, 4(s2)	! line 2085-2189
	mv	t7, hp	! line 2092-2189
	addi	hp, hp, 16	! line 2092-2189
	li	t4, init_vecset_constants.2989
	sw	t4, 0(t7)	! line 2092-2189
	sw	s2, 8(t7)	! line 2092-2189
	sw	t2, 4(t7)	! line 2092-2189
	mv	s2, hp	! line 2099-2189
	addi	hp, hp, 16	! line 2099-2189
	li	t2, init_dirvecs.2991
	sw	t2, 0(s2)	! line 2099-2189
	sw	t7, 12(s2)	! line 2099-2189
	sw	s0, 8(s2)	! line 2099-2189
	sw	t1, 4(s2)	! line 2099-2189
	mv	s0, hp	! line 2108-2189
	addi	hp, hp, 16	! line 2108-2189
	li	t1, add_reflection.2993
	sw	t1, 0(s0)	! line 2108-2189
	sw	t6, 12(s0)	! line 2108-2189
	lw	t1, 144(sp)	! line 2108-2189
	sw	t1, 8(s0)	! line 2108-2189
	sw	t3, 4(s0)	! line 2108-2189
	mv	t1, hp	! line 2117-2189
	addi	hp, hp, 16	! line 2117-2189
	li	t2, setup_rect_reflection.3000
	sw	t2, 0(t1)	! line 2117-2189
	lw	t2, 148(sp)	! line 2117-2189
	sw	t2, 12(t1)	! line 2117-2189
	lw	t3, 24(sp)	! line 2117-2189
	sw	t3, 8(t1)	! line 2117-2189
	sw	s0, 4(t1)	! line 2117-2189
	mv	t4, hp	! line 2131-2189
	addi	hp, hp, 16	! line 2131-2189
	li	t7, setup_surface_reflection.3003
	sw	t7, 0(t4)	! line 2131-2189
	sw	t2, 12(t4)	! line 2131-2189
	sw	t3, 8(t4)	! line 2131-2189
	sw	s0, 4(t4)	! line 2131-2189
	mv	s0, hp	! line 2146-2189
	addi	hp, hp, 16	! line 2146-2189
	li	t2, setup_reflections.3006
	sw	t2, 0(s0)	! line 2146-2189
	sw	t4, 12(s0)	! line 2146-2189
	sw	t1, 8(s0)	! line 2146-2189
	lw	t1, 12(sp)	! line 2146-2189
	sw	t1, 4(s0)	! line 2146-2189
	mv	t7, hp	! line 2166-2189
	addi	hp, hp, 64	! line 2166-2189
	li	t1, rt.3008
	sw	t1, 0(t7)	! line 2166-2189
	lw	t1, 192(sp)	! line 2166-2189
	sw	t1, 56(t7)	! line 2166-2189
	sw	s0, 52(t7)	! line 2166-2189
	sw	t6, 48(t7)	! line 2166-2189
	sw	t0, 44(t7)	! line 2166-2189
	sw	s1, 40(t7)	! line 2166-2189
	lw	s0, 152(sp)	! line 2166-2189
	sw	s0, 36(t7)	! line 2166-2189
	sw	t5, 32(t7)	! line 2166-2189
	lw	s0, 8(sp)	! line 2166-2189
	sw	s0, 28(t7)	! line 2166-2189
	lw	s0, 136(sp)	! line 2166-2189
	sw	s0, 24(t7)	! line 2166-2189
	sw	t3, 20(t7)	! line 2166-2189
	sw	s2, 16(t7)	! line 2166-2189
	lw	s0, 84(sp)	! line 2166-2189
	sw	s0, 12(t7)	! line 2166-2189
	lw	s0, 88(sp)	! line 2166-2189
	sw	s0, 8(t7)	! line 2166-2189
	lw	s0, 200(sp)	! line 2166-2189
	sw	s0, 4(t7)	! line 2166-2189
	li	s0, 512	! line 2187
	li	s2, 3	! line 2187
	mv	tmp, ra	! line 2187
	mv	s1, s0	! line 2187
	sw	tmp, 204(sp)	! line 2187
	addi	sp, sp, 208	! line 2187
	lw	tmp, 0(t7)	! line 2187
	jalr	ra, 0(tmp)	! line 2187
	subi	sp, sp, 208	! line 2187
	lw	tmp, 204(sp)	! line 2187
	mv	ra, tmp	! line 2187
#	main program ends
	lw ra, 92(sp)
	lw s0, 88(sp)
	lw s1, 84(sp)
	lw s2, 80(sp)
	addi sp, sp, 96
	ret
