# Pravit Hundal
# 301637873
# CMPT 295 Lab Exercise 5


.section .note.GNU-stack,"",@progbits   
                                         
.text


.global fibonacci
fibonacci:
    cmpq    $1, %rdi            #compare n to 1
    jg      .fib_recurse        #if n > 1, do the recursive case
    movq    %rdi, %rax          #base case: return n unchanged
    ret

.fib_recurse:
    
    pushq   %rbx                 #save caller's %rbx 
                               
    pushq   %rdi                 #save n on the stack

    
    movq    %rdi, %rax
    decq    %rax                 #rax = n - 1
    movq    %rax, %rdi           #set up arg
    call    fibonacci            #call fibonacci(n-1)
    movq    %rax, %rbx           

    
    popq    %rdi                 #restore original n
    subq    $2, %rdi             #arg = n - 2
    call    fibonacci            #call fibonacci(n-2)

    
    addq    %rbx, %rax           #rax = fib(n-2) + fib(n-1)

    popq    %rbx                 #restore caller's %rbx
    ret



.global polynomial1
polynomial1:
    movq    %rdi, %rax  #rax = x
    imulq   %rdi, %rax  #rax = x*x
    imulq   %rdi, %rax  #rax = x*x*x
    imulq   %rsi, %rax  #rax = a*x*x*x

    movq    %rdi, %r9   #r9 = x
    imulq   %rdi, %r9   #r9 = x*x
    imulq   %rdx, %r9   #r9 = b*x*x
    addq    %r9, %rax   #rax += b*x*x

    movq    %rcx, %r9  #r9 = c
    imulq   %rdi, %r9   #r9 = c*x
    addq    %r9, %rax   #rax += c*x

    addq    %r8, %rax  #rax += d
    ret



.global polynomial2
polynomial2:
    movq    %rsi, %rax  #rax = a
    imulq   %rdi, %rax  #rax = a*x
    addq    %rdx, %rax  #rax = a*x + b

    imulq   %rdi, %rax  #rax = x*(a*x + b)
    addq    %rcx, %rax  #rax = x*(a*x+b) + c

    imulq   %rdi, %rax  #rax = x*(x*(a*x+b)+c)
    addq    %r8, %rax #rax += d
    ret



.global is_odd1
is_odd1:
    movq    %rdi, %rax  #rax = n  
    cqto                        
    movq    $2, %r9              
    idivq   %r9                 
    movq    %rdx, %rax         
    ret


.global is_odd2
is_odd2:
    movq    %rdi, %rax #rax = n
    andq    $1, %rax  #keep only bit 0 
    ret


.global mul1
mul1:
    movq    %rdi, %rax #rax = n  
    movq    $65537, %rcx   #mul's operand must be reg/mem,
                                 
    mulq    %rcx   #rdx:rax = rax * rcx
                                 
    ret   #result already in rax


.global mul2
mul2:
    movq    %rdi, %rax  #rax = n
    movq    %rdi, %r9  #r9 = n 
    shlq    $16, %rax  #rax = n << 16 
    addq    %r9, %rax  #rax = n*2^16 + n  == n*65537

    ret

    