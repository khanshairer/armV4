        .syntax unified
        .arm

        .global factorial
        .type factorial, %function

factorial:
        cmp r0, #1
        ble base_case

        push {r0, lr}        @ save n and return
        sub r0, r0, #1
        bl factorial         @ recursive call

        pop {r1, lr}         @ r1 = saved n
        mov r2, r0           @ copy recursive result
        mul r0, r2, r1       @ r0 = result * n  (ARMv4 requires Rd != Rm)

        mov pc, lr

base_case:
        mov r0, #1
        mov pc, lr
