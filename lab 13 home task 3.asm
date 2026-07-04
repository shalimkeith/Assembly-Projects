.data
prompt: .asciiz "Enter a byte (0-255): "
msg_even: .asciiz "Even Parity"
msg_odd: .asciiz "Odd Parity"

.text
li $v0, 4
la $a0, prompt
syscall

li $v0, 5
syscall
move $t0, $v0
li $t1, 0
li $t2, 8

check:
beq $t2, $zero, res
andi $t3, $t0, 1
xor $t1, $t1, $t3
srl $t0, $t0, 1
addi $t2, $t2, -1
j check

res:
beq $t1, $zero, even
li $v0, 4
la $a0, msg_odd
syscall
j exit

even:
li $v0, 4
la $a0, msg_even
syscall

exit:
li $v0, 10
syscall