.data
msg1: .asciiz "\nResult : "

.text

li $t0, 25     
sll $t1, $t0, 1


li $v0, 4
la $a0, msg1
syscall

li $v0, 1
move $a0, $t1
syscall


li $v0, 10
syscall