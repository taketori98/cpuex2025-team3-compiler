	.text
	jal	x0, _min_caml_start
	.data
	.align 2
l.592:	 # 0.000000
	.word	0
	.text
	.global _min_caml_start
	.align 2
_min_caml_start: # main entry point
	subi sp, sp, 32
	sw ra, 28(sp)
#	main program starts
	li	s0, 1	! line 2
	la	tmp, l.592
	flw	f0, 0(tmp)	! line 2
	mv	tmp, ra	! line 2
	subi	sp, sp, 8	! line 2
	sw	tmp, 0(sp)	! line 2
	jal	ra, min_caml_create_float_array	! line 2
	lw	tmp, 0(sp)	! line 2
	addi	sp, sp, 8	! line 2
	mv	ra, tmp	! line 2
#	main program ends
	lw ra, 28(sp)
	addi sp, sp, 32
	ret
