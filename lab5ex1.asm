.data
array: .space 10   

.text
.globl main
main:
    li $t0, 0         
    la $t1, array      
    li $t2, 10       

store_loop:
    sb $t0, 0($t1)  
    addi $t0, $t0, 1  
    addi $t1, $t1, 1  
    addi $t2, $t2, -1 
    bnez $t2, store_loop

    li $v0, 10         
    syscall
print_loop:

lb $a0, 0($t1)      # load byte into $a0
li $v0, 1           # syscall: print integer
syscall

li $v0, 11          # syscall: print character
li $a0, 32          # ASCII space
syscall

addi $t1, $t1, 1    # move to next byte
addi $t2, $t2, -1   # decrement counter
bnez $t2, print_loop