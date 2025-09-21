    .data
daynum:     .word 4                # Example: 4 → Labone
d1:         .asciz "Mantaha\n"
d2:         .asciz "Labobeli\n"
d3:         .asciz "Laboraro\n"
d4:         .asciz "Labone\n"
d5:         .asciz "Labohlano\n"
d6:         .asciz "Moqebelo\n"
d7:         .asciz "Sontaha\n"
err:        .asciz "Invalid day number\n"

    .text
    .globl _start

_start:
    # Load number from memory
    la t0, daynum
    lw t0, 0(t0)        # t0 = day number

    # --- Check range ---
    li t1, 1
    blt t0, t1, invalid   # if day < 1 → invalid
    li t1, 7
    bgt t0, t1, invalid   # if day > 7 → invalid

    # --- Compare with each day ---
    li t1, 1
    beq t0, t1, day1
    li t1, 2
    beq t0, t1, day2
    li t1, 3
    beq t0, t1, day3
    li t1, 4
    beq t0, t1, day4
    li t1, 5
    beq t0, t1, day5
    li t1, 6
    beq t0, t1, day6
    li t1, 7
    beq t0, t1, day7

# --- Print day names ---
day1:
    la a0, d1
    j print_day
day2:
    la a0, d2
    j print_day
day3:
    la a0, d3
    j print_day
day4:
    la a0, d4
    j print_day
day5:
    la a0, d5
    j print_day
day6:
    la a0, d6
    j print_day
day7:
    la a0, d7
    j print_day

print_day:
    li a7, 4
    ecall
    j exit

invalid:
    la a0, err
    li a7, 4
    ecall

exit:
    li a7, 10
    ecall
