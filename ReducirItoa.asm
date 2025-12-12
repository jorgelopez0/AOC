# // User: L410@157.88.139.133 
# // ExecutionRequest[P:'Reducir Itoa.asm',P:1,T:1,args:'',q:'lb_pipe_itoa'] 
# // Oct 16 2025 14:20:30
.text
	
	itoa:
	# $a0 -> número
	# $a1 -> dirección destino

	move    $t0, $a0        
	move    $t1, $a1        
 	li      $t5, 10         
	beq     $t0, $zero, CasoCero #Comprobamos que el número sea igual a 0	
	bltz    $t0, Negativo #Comprobamos si estamos tratando con un número negativo

	Positivo:
	j ContarDigitos

	Negativo:
	li      $t4, '-'        
	sb      $t4, 0($t1)     
	addi    $t1, $t1, 1     
	sub     $t0, $zero, $t0 
	j ContarDigitos

	
	ContarDigitos:
	move    $t2, $t0 #Copia del número
	li      $t3, 0         

	BucleContador:
	div     $t2, $t5
	mflo    $t2
	addi    $t3, $t3, 1    
	bnez    $t2, BucleContador
	add     $t6, $t1, $t3   # puntero al final (después del último dígito)
	sb      $zero, 0($t6)   # terminador '\0'
	addi    $t6, $t6, -1    # retroceder a última posición de dígito
	j EscribirDigitos

	# Escribimos los digitos desde el final
	EscribirDigitos:
	beq     $t0, $zero, fin

	div     $t0, $t5
	mflo    $t0
	mfhi    $t4             # resto
	addi    $t4, $t4, 48    # Conversión a Ascii
	sb      $t4, 0($t6)
	addi    $t6, $t6, -1
	j EscribirDigitos

	# Método que trata que el número sea igual a 0
	CasoCero:
	li      $t4, '0'
	sb      $t4, 0($t1)
	addi    $t1, $t1, 1
	sb      $zero, 0($t1)   # terminador
	jr      $ra

	fin:
    	jr $ra
