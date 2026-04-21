.data
num1: .byte 3
num2: .byte 4
num3: .byte 2
msg:  .asciiz "Product = "

.text
.globl main

main:
    lb $t0, num1
    lb $t1, num2
    lb $t2, num3

    move $t3, $zero
    move $t4, $t1

loop1:
    beq $t4, $zero, done1
    add $t3, $t3, $t0
    sub $t4, $t4, 1
    j loop1

done1:
    move $t5, $zero
    move $t6, $t2

loop2:
    beq $t6, $zero, done2
    add $t5, $t5, $t3
    sub $t6, $t6, 1
    j loop2

done2:
    li $v0, 4
    la $a0, msg
    syscall

    move $a0, $t5
    li $v0, 1
    syscall

    li $v0, 10
    syscall
