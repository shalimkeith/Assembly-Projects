.data
msg_res: .asciiz "Result: "
msg_b:   .asciiz "\nBorrow occurred (Flag: 1)"
msg_nb:  .asciiz "\nNo borrow (Flag: 0)"

.text
li $t0, 5       
li $t1, 10      

subu $t2, $t0, $t1    
sltu $t3, $t0, $t1    

li $v0, 4
la $a0, msg_res
syscall

li $v0, 1
move $a0, $t2
syscall

beq $t3, $zero, no_borrow

li $v0, 4
la $a0, msg_b
syscall
j exit

no_borrow:
li $v0, 4
la $a0, msg_nb
syscall

exit:
li $v0, 10
syscall