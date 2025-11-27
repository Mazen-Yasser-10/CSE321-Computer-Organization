.data

prompt: .asciiz "enter four numbers to calculate their average:"
result: .asciiz "the average is:"
newLine : .asciiz "\n"

.text

main:

    li $v0 , 4
    la $a0 , prompt
    syscall

    li $t0 , 4
    li $t1 , 0
    For:
        li $v0 , 4
        la $a0 , newLine
        syscall

        beq $t0 , $zero , EndFor

        li $v0 , 5
        syscall

        add $t1 , $t1 , $v0

        sub $t0 , $t0 , 1

        j For

    EndFor:

        li $v0 , 4
        la $a0 , result
        syscall

        li $t2 , 4
        div $a0 , $t1 , $t2
        
        li $v0 , 1
        syscall

    jr $ra

