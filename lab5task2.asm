.data
array: .space  15

.text

main:
    li $t0, 0         
    la $t1, array      
    li $t2, 15       

store_loop:
    sb $t0, 0($t1)  
    addi $t0, $t0, 1  
    addi $t1, $t1, 1  
    addi $t2, $t2, -1 
    bnez $t2, store_loop

    li $v0, 10         
    syscall
