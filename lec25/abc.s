.syntax unified
.arm

.global a
.type a, %function
a:
    ldr r1, =msg_a
    bl print

    push {lr}
    bl b
    pop {lr}
    bx lr

.global b
.type b, %function
b:
    ldr r1, =msg_b
    bl print

    push {lr}
    bl end
    pop {lr}
    bx lr

.global end
.type end, %function
end:
    ldr r1, =msg_end
    bl print
    bx lr

@ ---------------------
@ PRINT routine
@ r1 = address of string
@ ---------------------
.global print
print:
    mov r7, #4      @ write syscall
    mov r0, #1      @ stdout
    mov r2, #20     @ max bytes
    swi #0
    bx lr

@ ---------------------
@ Entry point
@ ---------------------
.global _start
.type _start, %function
_start:
    bl a
    mov r7, #1     @ exit syscall
    mov r0, #0
    swi #0

msg_a:
    .asciz "start a\n"
msg_b:
    .asciz "start b\n"
msg_end:
    .asciz "end\n"
