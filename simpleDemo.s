# x86-64 Assembly version of simpleDemo
# AT&T syntax for macOS/Linux
# Compile with: gcc simpleDemo.s -o simpleDemo

.section .data
    # String constants
    header_msg:     .string "=== Simple Demo: Processing Thing Objects ===\n"
    created_msg:    .string "Created %d thing objects\n"
    newline:        .string "\n"
    summary_msg:    .string "=== Summary ===\n"
    processed_msg:  .string "Processed %d objects\n"
    results_start:  .string "Results: ["
    results_fmt:    .string "%d"
    comma_space:    .string ", "
    results_end:    .string "]\n"
    total_msg:      .string "Total sum of results: %d\n"
    doing_msg:      .string "Thing '%s' is doing something with value: %d\n"
    
    # Thing names (50 bytes each to match C struct)
    alpha_name:     .string "Alpha"
    .skip 45        # Pad to 50 bytes
    beta_name:      .string "Beta"
    .skip 46        # Pad to 50 bytes  
    gamma_name:     .string "Gamma"
    .skip 45        # Pad to 50 bytes
    
    # Thing values
    alpha_value:    .quad 10
    beta_value:     .quad 25
    gamma_value:    .quad 42
    
    # Constants
    num_things:     .quad 3
    thing_size:     .quad 58        # 50 bytes for name + 8 bytes for value (aligned)

.section .bss
    # Thing array (3 * 58 bytes each)
    things:         .skip 174       # 3 things * 58 bytes each
    results:        .skip 24        # 3 results * 8 bytes each

.section .text
.global _main

# String copy function (replaces strncpy)
# rdi = destination, rsi = source, rdx = max length
string_copy:
    pushq %rbp
    movq %rsp, %rbp
    movq $0, %rcx              # counter
    
copy_loop:
    cmpq %rdx, %rcx            # check if we've copied max bytes
    jge copy_done
    movb (%rsi,%rcx,1), %al    # load byte from source
    movb %al, (%rdi,%rcx,1)    # store byte to destination
    cmpb $0, %al               # check if null terminator
    je copy_done
    incq %rcx
    jmp copy_loop
    
copy_done:
    movb $0, (%rdi,%rcx,1)     # ensure null termination
    popq %rbp
    ret

# Initialize Thing function
# rdi = thing pointer, rsi = name pointer, rdx = value
init_thing:
    pushq %rbp
    movq %rsp, %rbp
    pushq %rdi                 # save thing pointer
    pushq %rdx                 # save value
    
    # Copy name (first 50 bytes of Thing struct)
    movq $49, %rdx             # max 49 chars + null terminator
    call string_copy
    
    # Set value (at offset 50 in Thing struct)
    popq %rdx                  # restore value
    popq %rdi                  # restore thing pointer
    movq %rdx, 50(%rdi)        # store value at offset 50
    
    popq %rbp
    ret

# doSomething function
# rdi = thing pointer, returns result in rax
do_something:
    pushq %rbp
    movq %rsp, %rbp
    pushq %rdi                 # save thing pointer
    
    # Print message: "Thing 'name' is doing something with value: value"
    movq $doing_msg, %rdi
    movq (%rsp), %rsi          # thing pointer for name (first field)
    movq 50(%rsi), %rdx        # value from offset 50
    movq $0, %rax              # no vector registers used
    call _printf
    
    # Calculate result (value * 2)
    popq %rdi                  # restore thing pointer
    movq 50(%rdi), %rax        # get value
    shlq $1, %rax              # multiply by 2 (shift left)
    
    popq %rbp
    ret

# Calculate sum function
# rdi = array pointer, rsi = size, returns sum in rax
calculate_sum:
    pushq %rbp
    movq %rsp, %rbp
    movq $0, %rax              # total = 0
    movq $0, %rcx              # counter = 0
    
sum_loop:
    cmpq %rsi, %rcx            # compare counter with size
    jge sum_done
    addq (%rdi,%rcx,8), %rax   # add array[i] to total (8 bytes per int64)
    incq %rcx
    jmp sum_loop
    
sum_done:
    popq %rbp
    ret

_main:
    pushq %rbp
    movq %rsp, %rbp
    
    # Initialize things array
    # Initialize thing 0 (Alpha, 10)
    movq $things, %rdi
    movq $alpha_name, %rsi
    movq $10, %rdx
    call init_thing
    
    # Initialize thing 1 (Beta, 25)
    movq $things, %rdi
    addq $58, %rdi             # offset to second thing
    movq $beta_name, %rsi
    movq $25, %rdx
    call init_thing
    
    # Initialize thing 2 (Gamma, 42)
    movq $things, %rdi
    addq $116, %rdi            # offset to third thing (58 * 2)
    movq $gamma_name, %rsi
    movq $42, %rdx
    call init_thing
    
    # Print header
    movq $header_msg, %rdi
    movq $0, %rax
    call _printf
    
    # Print "Created N thing objects"
    movq $created_msg, %rdi
    movq $3, %rsi
    movq $0, %rax
    call _printf
    
    # Print newline
    movq $newline, %rdi
    movq $0, %rax
    call _printf
    
    # Loop through things and call doSomething
    movq $0, %rcx              # loop counter
    
main_loop:
    cmpq $3, %rcx              # check if done with all things
    jge main_loop_done
    
    # Calculate thing pointer: things + (counter * 58)
    movq $things, %rdi
    movq %rcx, %rax
    movq $58, %rdx
    mulq %rdx                  # rax = counter * 58
    addq %rax, %rdi            # rdi = things + offset
    
    # Call doSomething
    call do_something
    
    # Store result in results array
    movq $results, %rdi
    movq %rax, (%rdi,%rcx,8)   # results[counter] = result
    
    incq %rcx
    jmp main_loop
    
main_loop_done:
    # Print newline
    movq $newline, %rdi
    movq $0, %rax
    call _printf
    
    # Print summary header
    movq $summary_msg, %rdi
    movq $0, %rax
    call _printf
    
    # Print "Processed N objects"
    movq $processed_msg, %rdi
    movq $3, %rsi
    movq $0, %rax
    call _printf
    
    # Print "Results: ["
    movq $results_start, %rdi
    movq $0, %rax
    call _printf
    
    # Print results array
    movq $0, %rcx              # counter
    
print_results_loop:
    cmpq $3, %rcx
    jge print_results_done
    
    # Print result number
    movq $results_fmt, %rdi
    movq results(,%rcx,8), %rsi
    movq $0, %rax
    call _printf
    
    # Print comma and space if not last element
    incq %rcx
    cmpq $3, %rcx
    jge print_results_loop
    movq $comma_space, %rdi
    movq $0, %rax
    call _printf
    jmp print_results_loop
    
print_results_done:
    # Print "]"
    movq $results_end, %rdi
    movq $0, %rax
    call _printf
    
    # Calculate and print sum
    movq $results, %rdi
    movq $3, %rsi
    call calculate_sum
    
    movq $total_msg, %rdi
    movq %rax, %rsi
    movq $0, %rax
    call _printf
    
    # Exit program
    movq $0, %rax              # return 0
    popq %rbp
    ret