.data
msg: .asciiz"\nShifted number: "
msg1: .asciiz"\nOriginal number: "

.text

li $t0,20
srl $t1, $t0,1
li $v0, 4
la $a0,msg1
syscall

li $v0,1
move $a0, $t0
syscall

li $v0, 4
la $a0, msg
syscall

li $v0, 1
move $a0, $t1
syscall
