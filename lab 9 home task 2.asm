.data
even_msg: .asciiz "\nEven"
odd_msg:  .asciiz "\nOdd"

.text
li $t0, 27          


andi $t2, $t0, 1    

beq $t2, $zero, Even

li $v0, 4
la $a0, odd_msg
syscall
j end

Even:
li $v0, 4
la $a0, even_msg
syscall

end:
li $v0, 10
syscall