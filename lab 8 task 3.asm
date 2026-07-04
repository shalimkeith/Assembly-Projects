.data
input_byte: .byte 0xAC
msg_hex: .asciiz "Hex result: 0x"
msg_bin: .asciiz "\nBinary result: "

.text
lb $t0, input_byte

xori $t1, $t0, 0xFF
addi $t1, $t1, 1

li $v0, 4
la $a0, msg_hex
syscall

li $v0, 34
move $a0, $t1
syscall

li $v0, 4
la $a0, msg_bin
syscall

li $v0, 35
move $a0, $t1
syscall

li $v0, 10
syscall