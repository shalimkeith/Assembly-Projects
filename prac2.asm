.data
num1: .byte 22
num2: .byte 32
msga: .asciiz "\nAdd: "
msgb: .asciiz "\nSub: "
msgc: .asciiz "\nProduct: "

.text
lb $t0,num1
lb $t1,num2
add,