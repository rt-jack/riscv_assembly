    .data
litres:     .word 47              # Example: 47 litres
out1:       .asciz "20L containers: "
out2:       .asciz "\nRemaining litres: "
newline:    .asciz "\n"

    .text
    .globl _start

_start:
    # Load litres
    la t0, litres
    lw t0, 0(t0)       # t0 = litres

    # Divide by 20
    li t1, 20
    div t2, t0, t1     # t2 = quotient (20L containers)
    rem t3, t0, t1     # t3 = remainder (litres left)

    # Print "20L containers: "
    la a0, out1
    li a7, 4
    ecall

    # Print number of containers
    mv a0, t2
    li a7, 1
    ecall

    # Print "Remaining litres: "
    la a0, out2
    li a7, 4
    ecall

    # Print remainder
    mv a0, t3
    li a7, 1
    ecall

    # Print newline
    la a0, newline
    li a7, 4
    ecall

    # Exit program
    li a7, 10
    ecall
