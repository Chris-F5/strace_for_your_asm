section .data
    msg db "Hello, World!", 0xA  ; The string to be printed followed by a newline
    msg_len equ $ - msg          ; The length of the string

section .text
    global _start

_start:
    ; Write system call
    mov rax, 1          ; System call number for sys_write (4)
    mov rdi, 1          ; File descriptor 1 (stdout)
    mov rsi, msg        ; Pointer to the message
    mov rdx, msg_len    ; Length of the message
    syscall             ; Call the kernel

    ; Exit system call
    mov rax, 60         ; System call number for sys_exit (1)
    xor rdi, rdi        ; Return code 0
    syscall             ; Call the kernel

