    .arch armv4
    .syntax unified
    .arm
    .global max
    .type max, %function

max:
    cmp r1, #0
    beq base_case

    @ save arr pointer, last index, and return address
    push {r0, r1, lr}

    sub r1, r1, #1
    bl max                 @ recursive call
    mov r4, r0             @ r4 = result of recursion

    pop {r0, r1, lr}       @ restore arr, last, lr

    lsl r3, r1, #2         @ r3 = last*4
    add r3, r0, r3         @ r3 = &arr[last]
    ldr r2, [r3]           @ r2 = arr[last]

    cmp r2, r4
    movgt r0, r2           @ if arr[last] > m
    movle r0, r4           @ else keep m

    mov pc, lr             @ return

base_case:
    ldr r0, [r0]           @ return arr[0]
    mov pc, lr             @ return
