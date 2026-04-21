.data
num1: .byte 90
num2: .byte 3
num3: .byte 3
msg: .asciiz "Result = "

.text
lb $t0, num1
lb $t1, num2
lb $t2, num3

move $t3, $t0
move $t4, $zero
loop:
blt $t3, $t1, completed
sub $t3, $t3, $t1
addi $t4, $t4, 1
j loop
completed:

move $t5, $t4
move $t6, $zero
loop1:
blt $t5, $t2, completed1
sub $t5, $t5, $t2
addi $t6, $t6, 1
j loop1
completed1:

li $v0, 4
la $a0, msg
syscall

move $a0, $t6
li $v0, 1
syscall

li $v0, 10
syscall
