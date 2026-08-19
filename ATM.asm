default rel

global main

extern puts
extern printf
extern scanf

section .data
    welcome db "===== ATM =====",10,0
    askpin db "Enter PIN: ",0

    goodpin db "Access granted!",10,0
    balance dq 5000000
    menu db 10,\
    "1. Show Balance",10,\
    "2. Withdraw",10,\
    "3. Exit",10,\
    "Choice: ",0
    withdrawPrompt db "Amount to withdraw: ",0

successMsg db "Withdrawal successful!",10,0
insufficientMsg db "Insufficient funds!",10,0

choiceFmt db "%d",0

balanceMsg db "Current Balance: %lld",10,0
    badpin  db "Wrong PIN!",10,0

    pin dd 1234

    scanfmt db "%d",0

section .bss
    input_pin resd 1
    choice resd 1
    amount resq 1

section .text

main:
    sub rsp, 40

    lea rcx, [welcome]
    call puts

    lea rcx, [askpin]
    xor eax, eax
    call printf

    lea rcx, [scanfmt]
    lea rdx, [input_pin]
    xor eax, eax
    call scanf

    ; DEBUG
    mov eax, [input_pin]

    cmp eax, 1234
    je correct

wrong:
    lea rcx, [badpin]
    call puts
    jmp done

correct:
    lea rcx, [goodpin]
    call puts

menu_loop:

    lea rcx, [menu]
    xor eax, eax
    call printf

    lea rcx, [choiceFmt]
    lea rdx, [choice]
    xor eax, eax
    call scanf

    mov eax, [choice]

    cmp eax, 1
    je show_balance

    cmp eax, 2
    je withdraw

    cmp eax, 3
    je done

    jmp menu_loop

show_balance:

    mov rdx, [balance]
    lea rcx, [balanceMsg]
    xor eax, eax
    call printf

    jmp menu_loop

withdraw:

    lea rcx, [withdrawPrompt]
    xor eax, eax
    call printf

    lea rcx, [choiceFmt]
    lea rdx, [amount]
    xor eax, eax
    call scanf

    mov rax, [amount]
    cmp rax, [balance]
    jg insufficient

    sub qword [balance], rax

    lea rcx, [successMsg]
    call puts

    jmp menu_loop

insufficient:

    lea rcx, [insufficientMsg]
    call puts

    jmp menu_loop


done:
    xor eax, eax
    add rsp, 40
    ret
