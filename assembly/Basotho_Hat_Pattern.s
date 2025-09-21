    .data
n:          .word 5              # Example: height = 5
star:       .asciz "*"
newline:    .asciz "\n"

    .text
    .globl _start

_start:
    # Load n
    la t0, n
    lw s0, 0(t0)        # s0 = n (height)

    li s1, 1            # line counter i = 1

outer_loop:
    bgt s1, s0, exit    # if i > n → exit

    mv s2, s1           # inner counter j = i

inner_loop:
    beqz s2, print_newline   # if j == 0 → newline
    la a0, star
    li a7, 4            # print "*"
    ecall
    addi s2, s2, -1     # j--
    j inner_loop

print_newline:
    la a0, newline
    li a7, 4            # print newline
    ecall

    addi s1, s1, 1      # i++
    j outer_loop

exit:
    li a7, 10           # exit
    ecall
