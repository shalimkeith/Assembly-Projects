.data
num1: .word 3
num2: .word 4
num3: .word 2
msg: .asciiz "Result = "

.text
lw $t0, num1
lw $t1, num2
lw $t2, num3

move $t3, $zero
move $t4, $zero
loop1:
beq $t4, $t1, done1
add $t3, $t3, $t0
addi $t4, $t4, 1
j loop1
done1:

move $t5, $zero
move $t6, $zero
loop2:
beq $t6, $t2, done2
add $t5, $t5, $t3
addi $t6, $t6, 1
j loop2
done2:

li $v0, 4
la $a0, msg
syscall

move $a0, $t5
li $v0, 1
syscall

li $v0, 10
syscall