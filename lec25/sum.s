    .arch armv4
    .syntax unified
    .arm
    .text
    .global sum
    .type sum, %function

sum:
    cmp r0,#1
    beq base_case
    push {r0,lr}
    sub r0,r0,#1
    bl sum
    pop {r1,lr}
    mov r2,r0
    add r0, r1,r2
    mov pc,lr

base_case:
   mov pc,lr

