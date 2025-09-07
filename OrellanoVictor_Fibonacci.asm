.data
title:                  .asciiz "Serie de Fibonacci\n"
message_type_number:    .asciiz "Digite el número de la serie a consultar: "
error_type_number:      .asciiz "Error. El número debe ser mayor o igual a 1.\n"
space:                  .asciiz " "

.text
                        .globl  main
main:
    # Imprimir título
    li      $v0,            4
    la      $a0,            title
    syscall

ask_for_number:
    # Pedir número
    li      $v0,            4
    la      $a0,            message_type_number
    syscall

    # Leer número
    li      $v0,            5
    syscall
    move    $t0,            $v0

    # Validar número
    li      $t1,            1
    blt     $t0,            $t1,                    error

    # Calcular Fibonacci
    li      $t2,            0                                                       #Fibonacci(1) = 0
    li      $t3,            1                                                       #Fibonacci(2) = 1
    li      $t4,            1                                                       #Contador

fibonacci_loop:

    # Imprimir resultado
    li      $v0,            1
    move    $a0,            $t2
    syscall
    # Agregar espacio entre números
    li      $v0,            4
    la      $a0,            space
    syscall

    # validar si se llegó al número solicitado
    beq     $t0,            $t4,                    exit

    # Calcular siguiente número de Fibonacci
    add     $t5,            $t2,                    $t3
    move    $t2,            $t3
    move    $t3,            $t5

    # Incrementar contador
    addi    $t4,            $t4,                    1
    j       fibonacci_loop

error:
    # Imprimir mensaje de error
    li      $v0,            4
    la      $a0,            error_type_number
    syscall
    j       ask_for_number

exit:
    li      $v0,            10
    syscall