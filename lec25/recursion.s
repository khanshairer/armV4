    .syntax unified
    .cpu arm7tdmi        @ Armv4T CPU (same as simulator)
    .arm
    .text
    .align 2
    .global test
    .type test, %function

test:
    cmp     r1, #0
    beq     return

    push    {r0, r1, lr}

    sub     r1, r1, #1
    bl      test

    pop     {r2, r3, lr}

    mov     r4, r3
    lsl     r4, r4, #2
    add     r4, r2, r4
    ldr     r5, [r4]

    cmp     r5, r0
    movgt   r0, r5

    mov     pc, lr

return:
    ldr     r0, [r0]
    mov     pc, lr
