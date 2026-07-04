.data
val1: .word 10
val2: .word 20
val3: .word 30

.text
lw $t0, val1
lw $t1, val2
lw $t2, val3

add $t3, $t0, $t1
add $t3, $t3, $t2

li $v0, 10
syscall