.data

.text
lb $t0, 0x10010000
lb $t1, 0x10010001

sb $t1, 0x10010000
sb $t0, 0x10010001

li $v0, 10
syscall