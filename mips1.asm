.data
array: .byte 5, 7, 8, 15   # sample bytes
msgOdd: .asciiz "Odd parity byte\n"

.text
.globl main
main:
    la $t0, array       # base address
    li $t2, 4           # array length

loop1:
    beqz $t2, done1     # stop when length = 0
    lb $t1, 0($t0)      # load byte
    jal parityCheck     # check parity
    beq $v0, 1, printOdd
    j skipPrint

printOdd:
    li $v0, 4
    la $a0, msgOdd
    syscall

skipPrint:
addi $t0, $t0, 1    # next byte
addi $t2, $t2, -1
j loop1

done1:
li $v0, 10
syscall


parityCheck:
li $t3, 0
li $t4, 8
countBits:
beqz $t4, endCheck
andi $t5, $t1, 1
add $t3, $t3, $t5
srl $t1, $t1, 1
addi $t4, $t4, -1
j countBits
endCheck:
andi $v0, $t3, 1
jr $ra
