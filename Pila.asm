# // User: L410@81.32.90.40 
# // ExecutionRequest[P:'PILA.asm',P:1,T:1,args:'',q:'lb_pila'] 
# // Oct 05 2025 18:02:35
#.data

	#Vector: .word 1, 2, 3, 4, 5
	#Tamano: .word 5
	#Cadena: .asciiz
	
.text

	#main:
	#la $a0, Vector
	#la $a1, Tamano
	#la $a2, Cadena
	
	sumMaxMin2Str:
	addi $sp, $sp, -40
	sw $ra, 0($sp)
	sw $s1, 4 ($sp)
	sw $s2, 8 ($sp)
	sw $s3, 12 ($sp)
	sw $s0, 16 ($sp)
	sw $s4, 20 ($sp)
	sw $s5, 24 ($sp)
	
	move $s4, $a0
	move $s5, $a1
	move $s3, $a2
	
	move $a0, $s4
	move $a1, $s5
	
	jal getMin
	move $s0, $v0
	
	move $a0, $s4
	move $a1, $s5
	
	jal getMax
	move $s1, $v0
	add $s2, $s1, $s0
	
	move $a0, $s2
	move $a1, $s3
	
	jal itoa
	
	#move $a2, $a1
	
	lw $ra, 0 ($sp)
	lw $s1, 4 ($sp)
	lw $s2, 8, ($sp)
	lw $s3, 12 ($sp)
	lw $s0, 16 ($sp)
	lw $s4, 20 ($sp)
	lw $s5, 24 ($sp)
	addi $sp, $sp, 40
	jr $ra
	
	
	
	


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

	
	
	
	
