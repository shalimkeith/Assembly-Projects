.data
 msg: .asciiz "Product = "
.text
.globl main
main:
li $t0, 2
li $t1, 3
li $t2, 4
	
mul $t3, $t0, $t1

mul $t4, $t3, $t2

li $v0, 4
la $a0, msg
syscall

move $a0, $t4
li $v0, 1
syscall
					
li $v0, 10
syscall