.data
num1: .byte 0
num2: .byte 0

.text

li $t1, 20
li $t2, 30

move $t3, $t1
move $t1, $t2
move $t2, $t3

sb $t1, num1
sb $t2, num2

li $v0, 10
syscall