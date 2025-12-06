    .arch armv4
    .syntax unified
    .arm
    .global count
    .type count, %function

@ ----------------------------------------
@ int count(int *arr, int n, int target)
@ r0 = arr
@ r1 = n
@ r2 = target
@ returns r0 = count
@ ----------------------------------------

count:
    cmp r1, #0
    beq base_case          @ if n == 0 → return 0

    push {r0, r1, r2, lr}  @ save arr, n, target, lr

    sub r1, r1, #1         @ n-1
    bl count               @ recursive call
    mov r4, r0             @ r4 = returned count

    pop {r0, r1, r2, lr}   @ restore arr, n, target, lr

    sub r3, r1, #1         @ index = n-1
    lsl r3, r3, #2         @ index *= 4
    add r3, r0, r3         @ r3 = &arr[n-1]
    ldr r5, [r3]           @ r5 = arr[n-1]

    cmp r5, r2             @ arr[n-1] == target?
    addeq r0, r4, #1       @ yes → r0 = r4 + 1
    movne r0, r4           @ no → r0 = r4

    mov pc,lr                  @ return properly

base_case:
    mov r0, #0             @ return 0
    mov pc,lr                  @ return
