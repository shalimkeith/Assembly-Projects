.data
data_byte: .byte 0x53
msg_even:  .asciiz "Even Parity"
msg_odd:   .asciiz "Odd Parity"

.text
lb $t0, data_byte
li $t1, 0         
li $t2, 8         

check_parity:
beq $t2, $zero, print_result
andi $t3, $t0, 1
xor $t1, $t1, $t3 
srl $t0, $t0, 1   
addi $t2, $t2, -1
j check_parity

print_result:
beq $t1, $zero, is_even

# Is Odd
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