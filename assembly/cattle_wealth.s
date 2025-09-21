    .data
cattle:     .word 12                # Example: owner has 12 cattle
msg0:       .asciz "Owner has "
msg_mid:    .asciz " cattle: "
msg1:       .asciz "Not enough for bohali\n"
msg2:       .asciz "Small herd\n"
msg3:       .asciz "Wealthy cattle owner\n"

    .text
    .globl _start

_start:
    # Load number of cattle
    la t0, cattle
    lw t0, 0(t0)         # t0 = number of cattle

    # --- Print "Owner has "
    la a0, msg0
    li a7, 4
    ecall

    # --- Print cattle number
    mv a0, t0
    li a7, 1             # print integer
    ecall

    # --- Print " cattle: "
    la a0, msg_mid
    li a7, 4
    ecall

    # --- Classification ---
    li t1, 8
    blt t0, t1, not_enough

    li t1, 20
    blt t0, t1, small_herd

    j wealthy

not_enough:
    la a0, msg1
    li a7, 4
    ecall
    j exit

small_herd:
    la a0, msg2
    li a7, 4
    ecall
    j exit

wealthy:
    la a0, msg3
    li a7, 4
    ecall

exit:
    li a7, 10            # exit
    ecall
