



.data
    .org 0x10010001
byte1: .byte 0x12
byte2: .byte 0x34

.text

lb $t0, 0x10010001
lb $t1, 0x10010002

move $t2, $t0
move $t0, $t1
move $t1, $t2

lb $t0, 0x10010001
sb $t1, 0x10010002

li $v0, 10
syscall











