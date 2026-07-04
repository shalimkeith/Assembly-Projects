.data
predefined: .word 50
prompt:     .asciiz "Enter a number to compare: "
msg_large:  .asciiz "The number is larger than the predefined value."
msg_small:  .asciiz "The number is smaller than the predefined value."
msg_equal:  .asciiz "The number is equal to the predefined value."

.text
# Prompt the user
li $v0, 4
la $a0, prompt
syscall

# Get user input
li $v0, 5
syscall
move $t0, $v0           # $t0 = user input

# Load predefined value
lw $t1, predefined      # $t1 = 50

# Comparison Logic
beq $t0, $t1, is_equal
blt $t0, $t1, is_small
bgt $t0, $t1, is_large

is_equal:
li $v0, 4
la $a0, msg_equal
syscall
j exit

is_small:
li $v0, 4
la $a0, msg_small
syscall
j exit

is_large:
li $v0, 4
la $a0, msg_large
syscall
j exit

exit:
li $v0, 10
syscall