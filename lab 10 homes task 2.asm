.data
prompt_size: .asciiz "Enter number of elements (at least 2): "
prompt_val:  .asciiz "Enter element: "
msg_yes:     .asciiz "The second number is the largest."
msg_no:      .asciiz "The second number is NOT the largest."
array:       .space 40

.text
li $v0, 4
la $a0, prompt_size
syscall
li $v0, 5
syscall
move $t0, $v0

li $t1, 0
la $t2, array

input_loop:
beq $t1, $t0, check_setup
li $v0, 4
la $a0, prompt_val
syscall
li $v0, 5
syscall
sw $v0, 0($t2)
addi $t2, $t2, 4
addi $t1, $t1, 1
j input_loop

check_setup:
la $t2, array
lw $t3, 4($t2)      
li $t1, 0       
    
logic_loop:
beq $t1, $t0, is_largest
sll $t5, $t1, 2
add $t5, $t5, $t2
lw $t4, 0($t5)      

li $t6, 1
beq $t1, $t6, next_iter

bgt $t4, $t3, not_largest

next_iter:
addi $t1, $t1, 1
j logic_loop

not_largest:
li $v0, 4
la $a0, msg_no
syscall
j exit

is_largest:
li $v0, 4
la $a0, msg_yes
syscall

exit:
li $v0, 10
syscall