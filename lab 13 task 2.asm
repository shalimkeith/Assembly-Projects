.data
source:  .byte 0x53, 0xA2, 0x0F, 0x11
results: .space 16
size:    .word 4

.text
la $t0, source
la $t1, results
lw $t2, size
li $t3, 0

loop:
beq $t3, $t2, exit
lb $t4, 0($t0)
li $t5, 0       
li $t6, 8       

check_parity:
beq $t6, $zero, store_res
andi $t7, $t4, 1
xor $t5, $t5, $t7
srl $t4, $t4, 1
addi $t6, $t6, -1
j check_parity

store_res:
sw $t5, 0($t1)
addi $t0, $t0, 1
addi $t1, $t1, 4
addi $t3, $t3, 1
j loop

exit:
li $v0, 10
syscall