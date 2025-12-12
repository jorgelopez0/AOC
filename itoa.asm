# // User: L410@79.117.220.120 
# // ExecutionRequest[P:'itoaF.asm',P:1,T:1,args:'',q:'lb_itoa'] 
# // Oct 05 2025 17:48:26
        .text
        .globl itoa

itoa:
    # $a0 = número
    # $a1 = dirección destino

    move    $t0, $a0        # número
    move    $t1, $a1        # puntero destino
    li      $t5, 10         # divisor = 10

    # --- caso 0 ---
    beq     $t0, $zero, caso_cero

    # --- signo negativo ---
    bltz    $t0, negativo

positivo:
    j contar_digitos

negativo:
    li      $t4, '-'        
    sb      $t4, 0($t1)     # guardar '-'
    addi    $t1, $t1, 1     # avanzar puntero
    sub     $t0, $zero, $t0 # valor absoluto
    j contar_digitos

# --- contar cuántos dígitos tiene ---
contar_digitos:
    move    $t2, $t0        # copia del número
    li      $t3, 0          # contador

count_loop:
    div     $t2, $t5
    mflo    $t2
    addi    $t3, $t3, 1     # contador++
    bnez    $t2, count_loop

    # ahora $t3 = nº dígitos
    add     $t6, $t1, $t3   # puntero al final (después del último dígito)
    sb      $zero, 0($t6)   # terminador '\0'
    addi    $t6, $t6, -1    # retroceder a última posición de dígito
    j escribir_digitos

# --- escribir los dígitos desde el final ---
escribir_digitos:
    beq     $t0, $zero, fin

    div     $t0, $t5
    mflo    $t0
    mfhi    $t4             # resto
    addi    $t4, $t4, 48    # resto → ASCII
    sb      $t4, 0($t6)
    addi    $t6, $t6, -1
    j escribir_digitos

# --- caso especial: número = 0 ---
caso_cero:
    li      $t4, '0'
    sb      $t4, 0($t1)
    addi    $t1, $t1, 1
    sb      $zero, 0($t1)   # terminador
    jr      $ra

# --- fin ---
fin:
    jr      $ra
