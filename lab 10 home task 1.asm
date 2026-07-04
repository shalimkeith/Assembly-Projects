.data
prompt_size: .asciiz "Enter number of elements: "
prompt_val: .asciiz "Enter element: "
msg_yes: .asciiz "The first number is the smallest."
msg_no: .asciiz "The first number is NOT the smallest."
array: .space 40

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
beq $t1, $t0, check_start
li $v0, 4
la $a0, prompt_val
syscall
li $v0, 5
syscall
sw $v0, 0($t2)
addi $t2, $t2, 4
addi $t1, $t1, 1
j input_loop

check_start:
la $t2, array
lw $t3, 0($t2)
li $t1, 1

logic_loop:
beq $t1, $t0, is_smallest
addi $t2, $t2, 4
lw $t4, 0($t2)
blt $t4, $t3, not_smallest
addi $t1, $t1, 1
j logic_loop

not_smallest:
li $v0, 4
la $a0, msg_no
syscall
j exit

is_smallest:
li $v0, 4
la $a0, msg_yes
syscall

exit:
li $v0, 10
syscall