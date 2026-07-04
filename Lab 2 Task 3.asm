.data
num1: .byte 5
num2: .byte 10

.text 

lb $t0, num1
lb $t1, num2

sub $t2, $t1, $t0

li $v0,10
syscall  