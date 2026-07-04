.data
num1: .byte 2
num2: .byte 3
num3: .byte 4
msg: .asciiz "Result = "

.text
lb $t0, num1
lb $t1, num2
lb $t2, num3

move $t3, $zero
move $t4, $zero
loop:
beq $t4, $t1, done
add $t3, $t3, $t0
addi $t4, $t4, 1
j loop
done:

move $t5, $zero
move $t6, $zero
loop1:
beq $t6, $t2, done1
add $t5, $t5, $t3
addi $t6, $t6, 1
j loop1
done1:

li $v0, 4
la $a0, msg
syscall

move $a0, $t5
li $v0, 1
syscall

li $v0, 10
syscall
