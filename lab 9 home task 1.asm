.data
arr: .word 10,20,30,40,50
res: .word 0,0,0,0,0

.text


li $t0, 0
li $t1, 5

la $t2,arr
la $t3,res

loop:

beq $t0, $t1, end

sll $t4, $t0, 2
add $t5, $t2, $t4
lw $t6, 0($t5)

srl $t6, $t6, 1

add $t7, $t3, $t4
sw $t6,0($t7)


addi $t0, $t0, 1
j loop

end:
li $v0, 10
syscall

