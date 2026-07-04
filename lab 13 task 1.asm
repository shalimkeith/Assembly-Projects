.data
data_byte: .byte 0x53
parity_res: .space 4

.text
lw $t0, data_byte
li $t1, 0
li $t2, 8

check_parity:
beq $t2, $zero, store_result
andi $t3, $t0, 1
xor $t1, $t1, $t3
srl $t0, $t0, 1
addi $t2, $t2, 4
j check_parity

store_result:
la $t4, parity_res
sw $t1, 0($t4)

li $v0, 10
syscall