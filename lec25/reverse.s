        .syntax unified
        .arm
        .global reverse
        .type reverse, %function

@ ---------------------------------------------------
@ reverse(int *arr, int n)
@ r0 = arr
@ r1 = n
@ ---------------------------------------------------
reverse:
        cmp r1, #1              @ if n <= 1 → done
        ble done
        cmp r1, #0
        beq done

        @ Save arr, n, LR
        push {r0, r1, lr}

        @ -------------------------------
        @ Swap arr[0] and arr[n-1]
        @ -------------------------------

        @ r0 = arr
        @ r1 = n
        ldr r2, [r0]            @ r2 = arr[0]

        sub r3, r1, #1          @ r3 = n-1
        lsl r3, r3, #2          @ r3 = (n-1)*4
        add r3, r0, r3          @ r3 = &arr[n-1]

        ldr r4, [r3]            @ r4 = arr[n-1]
        str r4, [r0]            @ arr[0] = arr[n-1]
        str r2, [r3]            @ arr[n-1] = old arr[0]

        @ -------------------------------
        @ Recursive call:
        @ reverse(arr+1, n-2)
        @ -------------------------------

        pop {r0, r1, lr}        @ restore arr → r0, n → r1, LR

        add r0, r0, #4          @ arr = arr + 1 element
        sub r1, r1, #2          @ n   = n - 2

        push {lr}               @ save return address
        bl reverse              @ recursive call
        pop {lr}

done:
        mov pc, lr
