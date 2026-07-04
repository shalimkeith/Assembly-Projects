.data
.org 0x10010001
byte1: .byte 0x12
byte2: .byte 0x34
result: .byte 0x00

.text
li $t3, 0x10010001
lb $t0, 0($t3)
lb $t1, 1($t3)


beq $t0, $t1, equal   
slt $t2, $t0, $t1      
bne $t2, $zero, less   

li $t4, 0x01
sb $t4, result
j end

less:
li $t4, 0xFF
sb $t4, result
j end

equal:
li $t4, 0x00
sb $t4, result

end:
li $v0, 10
syscall