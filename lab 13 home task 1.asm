.data
source:  .byte 0x53, 0xA2, 0x0F, 0x11
size:    .word 4
msg:     .asciiz "Byte with odd parity found: "
nl:      .asciiz "\n"

.text
la $t0, source
lw $t1, size
li $t2, 0

loop:
beq $t2, $t1, exit
lb $t3, 0($t0)
move $t4, $t3
li $t5, 0
li $t6, 8

check:
beq $t6, $zero, res
andi $t7, $t4, 1
xor $t5, $t5, $t7
srl $t4, $t4, 1
addi $t6, $t6, -1
j check

res:
beq $t5, $zero, next
li $v0, 4
la $a0, msg
syscall
li $v0, 34
move $a0, $t3
syscall
li $v0, 4
la $a0, nl
syscall

next:
addi $t0, $t0, 1
addi $t2, $t2, 1
j loop

exit:
li $v0, 10
syscall