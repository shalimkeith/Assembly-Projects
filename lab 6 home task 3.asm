.data
.align 2
result_msg: .asciiz "Comparision Result: "

.text
li $t0, 0x10010000
li $t1, 0x10010004
li $t2, 0x10010008

lw $s0, 0($t0)
lw $s1, 0($t1)

beq $s0, $s1, equal
slt $t3, $s0, $s1
bne $t3, $zero, less

greater:
li $s2, 1
j store

less:
li $s2, -1
j store

equal:
li $s2, 0

store:
sw $s2, 0($t2)

li $v0, 4
la $a0, result_msg
syscall

lw $a0, 0($t2)
li $v0, 1
syscall

li $v0, 10
syscall