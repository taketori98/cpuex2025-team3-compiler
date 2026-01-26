#	create_array
	.text
	.align	2
	.globl	min_caml_create_array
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
#	create_float_array
	.globl	min_caml_create_float_array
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