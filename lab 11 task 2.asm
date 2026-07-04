.data
arr: .word 25, 40, 15, 60, 5
size: .word 5
msg: .asciiz "Smallest number = "

.text
la $t0, arr
lw $t1, 0($t0)
li $t2, 1
lw $t3, size

loop:
beq $t2, $t3, end
sll $t4, $t2, 2
add $t4, $t4, $t0
lw $t5, 0($t4)
blt $t5, $t1, update
j next

update:
move $t1, $t5

next:
addi $t2, $t2, 1
j loop

end:
li $v0, 4
la $a0, msg
syscall

li $v0, 1
move $a0, $t1
syscall

li $v0, 10
syscall