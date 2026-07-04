.data
arr:  .word 10, 20, 30, 20, 40, 20
size: .word 6
target: .word 20
msg:  .asciiz "Count: "

.text
la $t0, arr
lw $t1, size
lw $t2, target
li $t3, 0
li $t4, 0

loop:
beq $t3, $t1, end
sll $t5, $t3, 2
add $t5, $t5, $t0
lw $t6, 0($t5)

beq $t6, $t2, found
j next

found:
addi $t4, $t4, 1

next:
addi $t3, $t3, 1
j loop

end:
li $v0, 4
la $a0, msg
syscall

li $v0, 1
move $a0, $t4
syscall

li $v0, 10
syscall