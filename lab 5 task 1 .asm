.data
byte1: .byte 9
byte2: .byte 4
msg: .asciiz "\nAfter Swap: "

.text
la $t0, byte1
lb $t1, 0($t0)
lb $t2, 1($t0)

sb $t2, 0($t0)
sb $t1, 1($t0)

li $v0, 4
la $a0, msg
syscall

lb $a0, 0($t0)
li $v0, 1
syscall

li $v0, 4
la $a0, msg
syscall

lb $a0, 1($t0)
li $v0, 1
syscall

li $v0, 10
syscall