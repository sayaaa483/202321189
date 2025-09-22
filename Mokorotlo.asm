.data
prompt: .asciz "Enter height of Basotho hat pattern: "
newline: .asciz "\n"
star: .asciz "*"

.text
.globl main
main:
    # Print prompt
    la a0, prompt
    li a7, 4
    ecall

    # Read input (height)
    li a7, 5
    ecall
    mv t0, a0      # t0 = height (n)

    li t1, 1       # t1 = current row

outer_loop:
    bgt t1, t0, exit      # if row > n, exit
    mv t2, t0
    sub t2, t2, t1        # t2 = n - row
    li t3, 0              # space counter

print_spaces:
    bge t3, t2, print_stars
    li a0, 32             # ASCII for space
    li a7, 11
    ecall
    addi t3, t3, 1
    j print_spaces

print_stars:
    mv t4, t1             # t4 = number of stars to print
print_star_loop:
    beqz t4, next_line
    la a0, star
    li a7, 4
    ecall
    addi t4, t4, -1
    j print_star_loop

next_line:
    la a0, newline
    li a7, 4
    ecall
    addi t1, t1, 1
    j outer_loop

exit:
    li a7, 10
    ecall


