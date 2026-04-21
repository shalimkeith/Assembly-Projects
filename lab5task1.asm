.data
array1: .space 10
array2: .space 16
array3: .space 10

.text
.globl main
main:
    la $a0, array1
    li $t1, 1
    li $t2, 10

store_loop:
    sb $t1, 0($a0)
    addi $a0, $a0, 1
    addi $t1, $t1, 1
    addi $t2, $t2, -1
    bnez $t2, store_loop

    la $a0, array2
    li $t1, 0

increment_loop:
    lb $t0, 0($a0)
    addi $t0, $t0, 1
    sb $t0, 0($a0)
    addi $a0, $a0, 1
    addi $t1, $t1, 1
    blt $t1, 16, increment_loop

    la $a0, array3
    li $t0, 0
    li $t1, 0

add_loop:
    lb $t2, 0($a0)
    add $t0, $t0, $t2
    addi $a0, $a0, 1
    addi $t1, $t1, 1
    blt $t1, 10, add_loop

    li $v0, 10
    syscall
