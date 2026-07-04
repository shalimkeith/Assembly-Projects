.data
msg_add: .asciiz "Addition result with carry check: "
msg_sub: .asciiz "\nSubtraction result with borrow check: "
msg_c:   .asciiz " (Carry occurred)"
msg_nc:  .asciiz " (No carry)"
msg_b:   .asciiz " (Borrow occurred)"
msg_nb:  .asciiz " (No borrow)"

.text
# 1. Addition with Carry Handling
li $t0, 0xFFFFFFFF
li $t1, 1
addu $t2, $t0, $t1     # Perform unsigned addition
sltu $t3, $t2, $t0     # If result < operand, carry occurred

li $v0, 4
la $a0, msg_add
syscall
li $v0, 1
move $a0, $t2
syscall

beq $t3, $zero, no_carry
li $v0, 4
la $a0, msg_c
syscall
j do_sub

no_carry:
li $v0, 4
la $a0, msg_nc
syscall

# 2. Subtraction with Borrow Handling
do_sub:
li $t0, 5
li $t1, 10
subu $t2, $t0, $t1     # Perform unsigned subtraction
sltu $t3, $t0, $t1     # If operand1 < operand2, borrow occurred

li $v0, 4
la $a0, msg_sub
syscall
li $v0, 1
move $a0, $t2
syscall

beq $t3, $zero, no_borrow
li $v0, 4
la $a0, msg_b
syscall
j exit

no_borrow:
li $v0, 4
la $a0, msg_nb
syscall

exit:
li $v0, 10
syscall