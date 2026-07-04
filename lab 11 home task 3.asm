.data
msg_c: .asciiz "Carry flag: 1"
msg_nc: .asciiz "Carry flag: 0"

.text
li $t0, 0xFFFFFFFF
li $t1, 1

addu $t2, $t0, $t1
sltu $t3, $t2, $t0

beq $t3, $zero, nc1
li $v0, 4
la $a0, msg_c
syscall
j e1

nc1:
li $v0, 4
la $a0, msg_nc
syscall

e1:
li $v0, 10
syscall