.data
.org0x10010001
byte1:.byte0x12
byte2:.byte0x34

.text

li $t3, 0x10010001
lb $t0, 0($t3)
lb $t1, 1($t3)

move $t2, $t0
move $t0, $t1
move $t1, $t2

sb $t0, 0($t3)
sb $t1, 1($t3)

li $v0, 10
syscall