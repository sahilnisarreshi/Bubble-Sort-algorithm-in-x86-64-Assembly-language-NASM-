section .text               ; contains executable code
    global bubble_sort

; rdi = pointer to array    ;comments describing what function parameters contain when called from c
; rsi = number of elements

bubble_sort:                ;label (function name)
    push rbp                ;saves the value of old rbp in stack,we can restore it before returning
    mov rbp, rsp            ;rbp = rsp ,This marks the starting point of function’s local stack frame.

    mov rbx, rdi        ; rbx = base address of array
    mov rcx, rsi        ; rcx = total number of elements

    cmp rcx, 1          ; if n <= 1, nothing to do
    jle .done           ; jump to done

; Outer loop: repeat passes until no swaps occur(array fully sorted)
.outer_loop:
    mov rdx, 0          ; inner index j = 0
    mov r8, 0           ; r8 acts as "swapped" flag swap occured or not

.inner_loop:
    mov rax, [rbx + rdx*8]        ; rax = arr[j] (each element is 8 bytes) rbx=base address rdx=index j
    mov r9,  [rbx + rdx*8 + 8]    ; arr[j+1]
    cmp rax, r9                   
    jle .no_swap                  ; if arr[j]<=arr[j+1] no swap

    mov [rbx + rdx*8], r9         ;arr[j]=arr[j+1]
    mov [rbx + rdx*8 + 8], rax    ; arr[j+1]= old arr[j]  
    mov r8, 1                     ; mark that a swap occurred

.no_swap:
    inc rdx                       ;j++
    cmp rdx, rcx                  ;compares j with remaning indexes
    jl .inner_loop                ; if rdx(j) < rcx jump to inner loop

    ; if no swaps happened, array already sorted
    cmp r8, 0
    je .done                      ; if r8 = 0 jump to done

    dec rcx                     ; Decrements total element count for next pass.
    cmp rcx, 1                  ; compares count with 1
    jg .outer_loop              ;if rcx (count) >1 jump to outerloop

.done:
    pop rbp                     ;This instruction restores old base pointer value from stack.
    ret

section .note.GNU-stack noalloc noexec nowrite align=1
;This line tells the assembler and linker about the stack permissions for program

; commands to run the code in wsl
;nasm -f elf64 code.asm -o code.o
;gcc -no-pie code.c code.o -o code
;./code