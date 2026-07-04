.data
num1: .byte 4

.text

lb $t1, num1($zero)
add $t3, $t1, $zero

li $v0, 10
syscall
