.data
num1: .word 10
num2: .word 2
msgAdd: .asciiz "Sum = "
msgSub: .asciiz "\nDifference = "
msgMul: .asciiz "\nProduct = "
msgDiv: .asciiz "\nQuotient = "

.text
lw $t0, num1
lw $t1, num2

add $t2, $t0, $t1

sub $t3, $t0, $t1

move $t4, $zero
move $t5, $zero
mul_loop:
beq $t5, $t1, mul_done
add $t4, $t4, $t0
addi $t5, $t5, 1
j mul_loop
mul_done:

move $t6, $t0
move $t7, $zero
div_loop:
blt $t6, $t1, div_done
sub $t6, $t6, $t1
addi $t7, $t7, 1
j div_loop
div_done:

li $v0, 4
la $a0, msgAdd
syscall
move $a0, $t2
li $v0, 1
syscall

li $v0, 4
la $a0, msgSub
syscall
move $a0, $t3
li $v0, 1
syscall

li $v0, 4
la $a0, msgMul
syscall
move $a0, $t4
li $v0, 1
syscall

li $v0, 4
la $a0, msgDiv
syscall
move $a0, $t7
li $v0, 1
syscall

li $v0, 10
syscall