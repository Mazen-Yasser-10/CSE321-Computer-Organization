.data

MyName : .asciiz"Name:  Mazen Yasser Refaat\n"
MyId : .asciiz"ID: 2081*******417\n"
MyCourse : .asciiz"Course: CSE321-Computer_Organization\n"

.text

main:
    li $v0 , 4
    la $a0 , MyName
    syscall

    li $v0 , 4
    la $a0 , MyId
    syscall

    li $v0 , 4
    la $a0 , MyCourse
    syscall
exit:
    li $v0 , 10
    syscall



