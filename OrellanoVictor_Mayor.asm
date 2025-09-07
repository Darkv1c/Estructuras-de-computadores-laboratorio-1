.data
title:                      .asciiz "Número mayor\n"
message_amount_of_numbers:  .asciiz "Por favor digite la cantidad de números a comparar (3-5): "
error_amount_of_numbers:    .asciiz "Cantidad no válida\n"
message_type_number:        .asciiz "Digite un número: "
greater_number:             .asciiz "El número mayor es: "

.text
                            .globl  main
main:
ask_for_amount_of_numbers:
    #imprimir título
    li      $v0,                        4
    la      $a0,                        title
    syscall

    #pedir cantidad de números
    li      $v0,                        4
    la      $a0,                        message_amount_of_numbers
    syscall

    #leer número
    li      $v0,                        5
    syscall
    move    $t0,                        $v0

    #validar que el número sea mayor o igual a 3
    li      $t1,                        3
    blt     $t0,                        $t1,                        error

    #validar que el número sea menor o igual a 5
    li      $t2,                        5
    bgt     $t0,                        $t2,                        error

    #continuar
    j       continue

error:

    #mensaje de error
    li      $v0,                        4
    la      $a0,                        error_amount_of_numbers
    syscall
    j       ask_for_amount_of_numbers

continue:
    li      $t3,                        0                                                           #contador
    li      $t4,                        -2147483648                                                 #número mayor (mínimo valor posible)

read_numbers:

    #Pedir número
    li      $v0,                        4
    la      $a0,                        message_type_number
    syscall

    #leer número
    li      $v0,                        5
    syscall
    move    $t5,                        $v0

    #comparar número
    bgt     $t5,                        $t4,                        update_max
    j       next

update_max:
    move    $t4,                        $t5

next:
    addi    $t3,                        $t3,                        1
    bne     $t3,                        $t0,                        read_numbers

    #imprimir mensaje de número mayor
    li      $v0,                        4
    la      $a0,                        greater_number
    syscall

    #imprimir valor
    li      $v0,                        1
    move    $a0,                        $t4
    syscall

    #terminar programa
    li      $v0,                        10
    syscall
