.data
prompt: .asciiz "Enter a number: "
msg_even: .asciiz "The number is Even."
msg_odd: .asciiz "The number is Odd."

.text
li $v0, 4
la $a0, prompt
syscall

li $v0, 5
syscall
move $t0, $v0

andi $t1, $t0, 1
beq $t1, $zero, is_even

li $v0, 4
la $a0, msg_odd
syscall
j exit

is_even:
li $v0, 4
la $a0, msg_even
syscall

exit:
li $v0, 10
syscall