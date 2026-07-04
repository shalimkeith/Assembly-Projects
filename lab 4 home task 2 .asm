.data
num1: .byte 60
num2: .byte 2
num3: .byte 3
num4: .byte 5
msg: .asciiz "Result = "

.text
lb $t0, num1
lb $t1, num2
lb $t2, num3
lb $t3, num4

move $t4, $zero
move $t5, $zero
loop1:
beq $t5, $t1, done1
add $t4, $t4, $t0
addi $t5, $t5, 1
j loop1
done1:

move $t5, $t4
move $t6, $zero
loop2:
blt $t5, $t2, done2
sub $t5, $t5, $t2
addi $t6, $t6, 1
j loop2
done2:

move $t7, $t6
move $t8, $zero
loop3:
blt $t7, $t3, done3
sub $t7, $t7, $t3
addi $t8, $t8, 1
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