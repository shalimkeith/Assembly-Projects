.data
input_byte: .byte 0xAC
pos_msg: .asciiz "positive"
neg_msg: .asciiz "negative"

.text
lb $t0, input_byte

srl $t1, $t0, 7
andi $t1, $t1, 1

beq $t1, $zero, is_positive

is_negative:
li $v0, 4
la $a0, neg_msg
syscall
j exit

is_positive:
li $v0, 4
la $a0, pos_msg
syscall

exit:
li $v0, 10
syscall