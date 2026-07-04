.data
num1: .byte 5
num2: .byte 10

.text 


la $t0, num1
la $t1, num2


lb $t2, 0($t0) 
lb $t3, 0($t1) 

li $v0,10
syscall 