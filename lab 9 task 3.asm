.data 
msg: .asciiz "\nCount: "

.text 
li $t0, 75
li $t1, 0 
 
loop:
beq $t0, $zero, end
srl $t0, $t0, 1
addi $t1, $t1, 1
j loop 
 
end:
li $v0, 4
la $a0, msg
syscall

li $v0, 1
move $a0, $t1
syscall

li $v0, 10
syscall