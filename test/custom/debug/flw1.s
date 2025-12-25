	.text
	jal	x0, _min_caml_start
	.data
	.align 2
l.4:	 # 0.000000
	.word	0
	.align 2
l.3:	 # 3.140000
	.word	1078523331
	.text
	.global _min_caml_start
	.align 2
_min_caml_start: # main entry point
	subi sp, sp, 32
	sw ra, 28(sp)
#	main program starts
	la	tmp, l.3
	flw	f0, 0(tmp)	! line 1
	la	tmp, l.4
	flw	f0, 0(tmp)	! line 2
#	main program ends
	lw ra, 28(sp)
	addi sp, sp, 32
	ret
