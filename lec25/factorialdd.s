        .syntax unified
        .arm

        .global _start

@ --------------------------------------------
@ SAFE write_string(r1)
@ --------------------------------------------
write_string:
        mov r7, #4
        mov r0, #1
        mov r2, #40
        swi #0
        mov pc, lr


@ --------------------------------------------
@ SAFE write_char(r0)  -- no stack corruption
@ --------------------------------------------
write_char:
        sub sp, sp, #4     @ reserve aligned memory
        strb r0, [sp]      @ store ONE BYTE safely
        mov r7, #4
        mov r0, #1
        mov r1, sp
        mov r2, #1
        swi #0
        add sp, sp, #4
        mov pc, lr


@ --------------------------------------------
@ print_number(r0)
@ --------------------------------------------
print_number:
        push {r1-r6, lr}

        mov r4, r0          @ copy n
        mov r5, #0          @ digit count

        @ handle zero
        cmp r4, #0
        bne pn_loop
        mov r0, #'0'
        bl write_char
        b pn_done

pn_loop:
        @ divide by 10 (repeated subtract)
        mov r1, #0          @ quotient
pn_div:
        cmp r4, #10
        blt pn_div_done
        sub r4, r4, #10
        add r1, r1, #1
        b pn_div

pn_div_done:
        mov r2, r4          @ remainder
        mov r4, r1          @ quotient

        add r2, r2, #'0'    @ convert to ASCII
        push {r2}           @ save digit
        add r5, r5, #1

        cmp r4, #0
        bne pn_loop

        @ print digits
print_digits:
        cmp r5, #0
        beq pn_done
        pop {r0}
        bl write_char
        sub r5, r5, #1
        b print_digits

pn_done:
        pop {r1-r6, lr}
        mov pc, lr


@ --------------------------------------------------------
@ factorial(n)
@ --------------------------------------------------------
.global factorial
factorial:
        cmp r0, #1
        ble base_case

        push {r0, lr}
        sub r0, r0, #1
        bl factorial

        pop {r1, lr}
        mul r0, r1, r0      @ r0 = r1 * r0   (valid on ARMv4)

        ldr r1, =msg_ret
        bl write_string
        bl print_number
        ldr r1, =newline
        bl write_string
        mov pc, lr

base_case:
        ldr r1, =msg_ret
        bl write_string
        bl print_number
        ldr r1, =newline
        bl write_string
        mov pc, lr


@ --------------------------------------------------------
@ _start
@ --------------------------------------------------------
_start:
        mov r0, #6
        bl factorial

        ldr r1, =msg_final
        bl write_string
        bl print_number
        ldr r1, =newline
        bl write_string

        mov r7, #1
        mov r0, #0
        swi #0

@ DATA
msg_ret:   .asciz "returning: "
msg_final: .asciz "Final result = "
newline:   .asciz "\n"
