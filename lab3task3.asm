.data
num1: .word 44
num2: .word 2
num3: .word 213
num4: .word 5
msg: .asciiz "Result = "

.text
lw $t0, num1
lw $t1, num2
lw $t2, num3
lw $t3, num4

move $t4, $zero
move $t5, $zero
loop1:
beq $t5, $t1, done1
add $t4, $t4, $t0
addi $t5, $t5, 1
j loop1
done1:

move $t6, $zero
move $t7, $zero
loop2:
beq $t7, $t2, done2
add $t6, $t6, $t4
addi $t7, $t7, 1
j loop2
done2:

move $t8, $zero
move $t9, $zero
loop3:
beq $t9, $t3, done3
add $t8, $t8, $t6
addi $t9, $t9, 1
j loop3
done3:

li $v0, 4
la $a0, msg
syscall

move $a0, $t8
li $v0, 1
syscall

li $v0, 10
syscall
