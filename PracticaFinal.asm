# // User: L410@81.32.93.8 
# // ExecutionRequest[P:'023732.asm',P:1,T:1,args:'',q:'lb_libFX'] 
# // Nov 30 2025 22:47:56
# // User: L410@81.32.93.8 
# // ExecutionRequest[P:'023704.asm',P:1,T:1,args:'',q:'lb_libFX'] 
# // Nov 30 2025 22:03:45
# // User: L410@81.32.93.8 
# // ExecutionRequest[P:'023388.asm',P:1,T:1,args:'',q:'lb_libFX'] 
# // Nov 30 2025 21:52:54
# // User: L410@81.32.93.8 
# // ExecutionRequest[P:'021661 (1).asm',P:1,T:1,args:'',q:'lb_libFX'] 
# // Nov 30 2025 19:49:38
# // User: L410@79.116.228.208 
# // ExecutionRequest[P:'PracticaFinal.asm',P:1,T:1,args:'5#+126546.5000?+125.7500',q:'lb_libFX'] 
# // Nov 29 2025 16:30:40
# // User: L410@157.88.19.47 
# // ExecutionRequest[P:'PracticaFinal.asm',P:1,T:1,args:'',q:'lb_libFX'] 
# // Nov 28 2025 17:26:40

.data
operando1: .space 8
operando2: .space 8


.align 2
.text

# --- Funcion: atofx ---
# Descripcion: Parsea un string y lo convierte a formato punto fijo.
# Pasos:
#   1. Detecta y guarda el signo (+ o -).
#   2. Convierte la parte entera usando atoi.
#   3. Si hay punto (.), convierte la parte fraccionaria usando atoi.
#   4. Combina ambas partes y guarda en la estructura destino.

atofx:
	addi $sp, $sp, -24    
	sw $ra, 0($sp) 
	sw $s0, 4($sp) 
	sw $s1, 8($sp) 
	sw $s2, 12($sp) 
	sw $s3, 16($sp) 
	sw $s4, 20($sp) 
	move $s3, $a1
	
                		
	ComprobarPrimerCaracterSigno:
	lb $t0, 0 ($a0)
	li $t1, '+'
	li $t2, '-'
	beq $t0, $t1, NumeroPositivo 
	beq $t0, $t2, NumeroNegativo
	li $v0, 1
	
	lw $s4, 20($sp)
	lw $s3, 16($sp)
	lw $s2, 12($sp) 
	lw $s1, 8($sp) 
	lw $s0, 4($sp) 
	lw $ra, 0($sp) 
	addi $sp, $sp, 24
	jr $ra
	
	NumeroPositivo:
	li $s0, 0
	j ContinuarComprobandoAtoi
	
	NumeroNegativo:
	li $s0, 1
	j ContinuarComprobandoAtoi
	
	ContinuarComprobandoAtoi:
	
	lb $t0, 1 ($a0)
	slti $t8, $t0, 0x30
	li $t9, 0 
	bne $t8, $0, ErrorFinatofx
	slti $t8, $t0, 58
	addi $a0, $a0, 1
	beq $t8, $0, ErrorFinatofx
	add $t9, $0, $s0  #parametro del signo para atoi
	jal atoi
	li $t0, 2
	beq $v0, $t0, ErrorDesbordamientoatofx
	bne $v0, $zero, ErrorFinatofx
	
	li $t5, '.'
	lb $t0,  0($a0)
	move $s1, $v1
	bne $t0, $t5, Finatofx

	sll $s1, $s1, 4
	addi $a0, $a0, 1
	lb $t4, 0($a0)
	beq $t4, $zero, ErrorFinatofx
	jal atoi
	move $s2, $v1
	move $s4, $t8
	li $t4, 1
	move $t5, $s4
	
	BuclePotencia10:
	blez $s4, FinPotencia10
	
	sll $t5, $t4, 3
	sll $t6, $t4, 1
	addu $t4, $t5, $t6
    
	addi $s4, $s4, -1
	j BuclePotencia10
	
	FinPotencia10:
	li $t3, 16
	mul $s2, $s2, $t3
	div $s2, $s2, $t4
	li $v0, 0 
	or $s2, $s2, $s1 
	
	sw $s0, 0 ($s3)
	sw $s2, 4 ($s3)
	
	lw $s4, 20($sp)
	lw $s3, 16($sp)
	lw $s2, 12($sp) 
	lw $s1, 8($sp) 
	lw $s0, 4($sp) 
	lw $ra, 0($sp) 
	addi $sp, $sp, 24
	jr $ra
	
	
	
	
	Finatofx:
	move $s1, $v1
	li $v0, 0
	sll $s1, $s1, 4
	
	sw $s0, 0 ($s3)
	sw $s1, 4 ($s3)
	
	lw $s4, 20($sp)
	lw $s3, 16($sp)
	lw $s2, 12($sp) 
	lw $s1, 8($sp) 
	lw $s0, 4($sp) 
	lw $ra, 0($sp) 
	addi $sp, $sp, 24
	jr $ra
	
	ErrorDesbordamientoatofx:
	li $v0, 2
	
	lw $s4, 20($sp)
	lw $s3, 16($sp)
	lw $s2, 12($sp) 
	lw $s1, 8($sp) 
	lw $s0, 4($sp) 
	lw $ra, 0($sp) 
	addi $sp, $sp, 24
	jr $ra
	
	ErrorFinatofx:
	li $v0, 1
	
	lw $s4, 20($sp)
	lw $s3, 16($sp)
	lw $s2, 12($sp) 
	lw $s1, 8($sp) 
	lw $s0, 4($sp) 
	lw $ra, 0($sp) 
	addi $sp, $sp, 24
	jr $ra
	

# --- Funcion: atoi ---
# Descripción: Lee caracteres numericos consecutivos y forma un entero.

atoi:

	addi $sp, $sp, -36          # Guardamos muchos registros S para constantes
	sw $s0, 0($sp)
	sw $s1, 4($sp)
	sw $s2, 8($sp)
	sw $s3, 12($sp)
	sw $s4, 16($sp)
	sw $s5, 20($sp)
	sw $s6, 24($sp)
	sw $s7, 28($sp)
	sw $ra, 32($sp)

	move $a1, $t9 
	li $t3, 0
	li $t8, 0
    
	li $s0, '0'
	li $s1, '9'
	li $s2, '.'
	li $s3, '+'
	li $s4, '-'
	li $s5, '*'
	li $s6, '/'
	li $s7, 48
    	li $t4, 9
	li $t9, 268435455     
	lb $t1, 0($a0)
	li $t6, 10      

ConversionANumero:

	beq $t1, $s2, ComprobarDesbordamientos # .
	beq $t1, $s3, ComprobarDesbordamientos # +
	beq $t1, $s6, ComprobarDesbordamientos # /
	beq $t1, $s4, ComprobarDesbordamientos # -
	beq $t1, $s5, ComprobarDesbordamientos # *
	beq $t1, $zero, ComprobarDesbordamientos # Null
	
	
	slti $t2, $t1, 48
	addi $t8, $t8, 1
	bne $t2, $zero, IncrementoIndiceAtoi
	slti $t2, $t1, 58
	sub $t1, $t1, $s7
	beq $t2, $zero, IncrementoIndiceAtoi
	
	
	mul $t3 $t3, $t6
	addu $t3, $t3, $t1 #guardo en $t3 el numero ya convertido

	
	IncrementoIndiceAtoi:
	addi $a0, $a0, 1
	lb $t1, 0($a0)
	j ConversionANumero
	
	ComprobarDesbordamientos:
	
	beq $a1, $zero, ComprobarDesbordamientoPositivo
	slt $t2, $t4, $t8
	sltu $t5, $t9, $t3
	bne $t2, $zero, HayDesbordamiento
	bne $t5, $zero, HayDesbordamiento
	beq $t3, $t9, RevisarSigno
	j DevolverAtoi
	
	RevisarSigno:
	beqz $a1, HayDesbordamiento 
    	j DevolverAtoi 
	
	
	ComprobarDesbordamientoPositivo:
	slt $t2, $t4, $t8
	sltu $t5, $t9, $t3
	bne $t2, $zero, HayDesbordamiento
	bne $t5, $zero, HayDesbordamiento
	j DevolverAtoi
	
	HayDesbordamiento:
	li $v0, 2
	lw $s0, 0($sp)
	lw $s1, 4($sp)
	lw $s2, 8($sp)
	lw $s3, 12($sp)
	lw $s4, 16($sp)
	lw $s5, 20($sp)
	lw $s6, 24($sp)
	lw $s7, 28($sp)
	lw $ra, 32($sp)
	addi $sp, $sp, 36
	jr $ra
	
	DevolverAtoi:
	li $v0, 0
	move $v1, $t3
	
	lw $s0, 0($sp)
	lw $s1, 4($sp)
	lw $s2, 8($sp)
	lw $s3, 12($sp)
	lw $s4, 16($sp)
	lw $s5, 20($sp)
	lw $s6, 24($sp)
	lw $s7, 28($sp)
	lw $ra, 32($sp)
	addi $sp, $sp, 36
	jr $ra
	

# --- Funcion: fxtoa ---
# Descripcion: Convierte el numero interno a texto (ej: "-12.0625").
# Logica:
#   1. Escribe el signo ('+' o '-') en el buffer.
#   2. Extrae la parte entera (Magnitud >> 4) y la convierte con 'itoa'.
#   3. Extrae la parte fraccionaria (Magnitud & 0xF).
#   4. Si hay fracción, escribe '.' y calcula los decimales.
#      Fórmula: (Fraccion * 10000) / 16.
#   5. PROTECCIÓN DE CEROS:
#      - Si el valor < 1000, añade ceros a la izquierda (ej: .0625).
#      - Elimina ceros redundantes a la derecha (ej: .5000 -> .5).
#   6. Convierte la fraccion ajustada con 'itoa'.

fxtoa:
	addi $sp, $sp, -12
	sw $ra, 0 ($sp)
	sw $s0, 4 ($sp) #guardaremos el puntero de a0 tipo fixp
	sw $s1, 8 ($sp) #guardaremos la cadena transformada
	move $s0, $a0
	lw $t0, 0($s0) #leemos el primer digito y vemos signo
	li $t1, 1
	move $s1, $a1
	beq $t0, $0, AlmacenarMas
	beq $t0, $t1, AlmacenarMenos
	j ErrorItofx
	
	
	AlmacenarMas:
	li $t1, '+'
	sb $t1, 0($s1)
	j ContinuarComprobandoParteEntera
	
	AlmacenarMenos:
	li $t1, '-'
	sb $t1, 0($s1)
	
	
	
	ContinuarComprobandoParteEntera:
	lw $t0, 4 ($s0)
	addi $s1, $s1, 1
	srl $t1, $t0, 4
	move $a0, $t1
	move $a1, $s1
	jal itoa
	move $s1, $v0
	
	ContinuarComprobandoParteFraccionaria:
	li $t2, 10000
	lw $t0, 4($s0)
	andi $t1, $t0, 0xf
	li $t3, 16
	beq $t1, $0, finatofx
	
	li $t4, '.'
	sb $t4 0($s1)
	addi $s1, $s1, 1
	div $t2, $t2, $t3
	mul $a0, $t1, $t2
	
	
	li $t9, 1000
	li $t5, 10
	li $t8, '0'
	BucleEliminarCerosIniciales:
	
	slt $t7, $a0, $t9
	blez $t9, BucleEliminarCeros
	beq $t7, $zero, BucleEliminarCeros
	
	sb $t8, 0($s1)
	addi $s1, $s1, 1
	div $t9, $t5
	mflo $t9
	j BucleEliminarCerosIniciales
	
	BucleEliminarCeros:
	div $a0, $t5
	mfhi $t6
	bnez $t6, CerosEliminados
	mflo $a0
	beqz $a0, CerosEliminados
	j BucleEliminarCeros
	
	CerosEliminados:
	move $a1, $s1
	jal itoa
	
	finatofx:
	lw $s1, 8 ($sp) 
	lw $s0, 4 ($sp) 
	lw $ra, 0 ($sp)
	addi $sp, $sp, 12
	li $v0, 0 
	jr $ra
	
	
	
	ErrorItofx:
	lw $s1, 8 ($sp) 
	lw $s0, 4 ($sp) 
	lw $ra, 0 ($sp)
	addi $sp, $sp, 12

	li $v0, 1
	jr $ra
	
# --- Funcion: itoa ---
# Descripcion: Convierte un entero a texto usando el algoritmo de division sucesiva.
# Nota: Escribe los digitos de derecha a izquierda desde el final calculado.

itoa:	
	
	bnez $a0, CalcularLongitud
   	li $t0, '0'
    	sb $t0, 0($a1)
    	sb $zero, 1($a1)
    	addi $v0, $a1, 1
    	jr $ra
	CalcularLongitud:
	move $t4, $a1
	move $t0, $a0
	li $t1, 0
	li $t2, 10
	BucleLongitud:
	div $t0, $t2
	mflo $t0
	addi $t1, $t1, 1
	bnez $t0, BucleLongitud
	add $v0, $t4, $t1
	sb $zero, 0($v0)
	addi $a1, $v0, -1
	
	Transformacion:
	div $a0, $t2
	mflo $a0
	mfhi $t3
	addi $t3, $t3, 48
	sb $t3, 0 ($a1)
	addi $a1, $a1, -1
	bnez $a0, Transformacion
	jr $ra
	
# --- addfx / subfx ---
# Implementan suma y resta en formato.
# Logica:
#   - Si signos iguales (en suma): Se suman magnitudes.
#   - Si signos distintos (en suma): Se restan magnitudes (Mayor - Menor).
#   - Gestionan el signo del resultado y el overflow.

addfx:
	lw $t0, 0($a0)
	lw $t1, 0($a1)
	lw $t2, 4($a0)
	lw $t3, 4($a1)
	bne $t0, $t1, SignosDistintosSuma
	
	SignosIgualesSuma:
	addu $t4, $t2, $t3
	sltu $t5, $t4, $t2
	sw $t0, 0($a2)
	bne $t5, $zero, OverflowSuma
	sw $t4, 4($a2)
	j FinSuma
	
	SignosDistintosSuma:
	sltu $t5, $t2, $t3
	subu $t4, $t3, $t2
	beq $t5, $zero, ganaOp1Suma
	sw $t1, 0($a2)
	sw $t4, 4($a2)
	j FinSuma
	
	ganaOp1Suma:
	subu $t4, $t2, $t3
	sw $t0, 0($a2)
	sw $t4, 4($a2)
	
	FinSuma:
	li $v0, 0 
	jr $ra
	
	OverflowSuma:
	li $v0, 1
	jr $ra
	
subfx:
	lw $t0, 0($a0)
	lw $t1, 0($a1)
	lw $t2, 4($a0)
	lw $t3, 4($a1)
	bne $t0, $t1, SignosDistintosResta
	
	SignosIgualesResta:
	sltu $t6, $t2, $t3
	subu $t4, $t3, $t2
	beq $t6, $zero, ganaOp1Resta
	xori $t5, $t0, 1
	sw $t5, 0($a2)
	sw $t4, 4($a2)
	j FinResta
	
	ganaOp1Resta:
	subu $t4, $t2, $t3
	sw $t0, 0($a2)
	sw $t4, 4($a2)
	j FinResta
	
	SignosDistintosResta:
	addu $t4, $t2, $t3
	sltu $t6, $t4, $t2
	sw $t0, 0($a2)
	bne $t6, $zero, OverflowResta
	sw $t4, 4($a2)
	j FinResta
	
	FinResta:
	li $v0, 0 
	jr $ra
	
	OverflowResta:
	li $v0, 1
	jr $ra
	
# --- mulfx ---
# Multiplicacion de punto fijo.
# Logica:
#   1. Signo = Signo1 XOR Signo2.
#   2. Magnitud = (Mag1 * Mag2) >> 4.
#   3. Comprueba overflow en la parte alta del resultado (bits > 32).

mulfx:
	
	lw $t0, 0($a0)
	lw $t1, 0($a1)
	lw $t2, 4($a0)
	lw $t3, 4($a1)
	
	xor $t4, $t0, $t1	# 0^0=0, 1^1=0, 0^1=1
	sw $t4, 0($a2)
	
	multu $t2, $t3
	mflo $t5
	mfhi $t6	
	srl $t7, $t6, 4
	bnez $t7, MultDesbordamiento
	srl $t5, $t5, 4
	sll $t6, $t6, 28
	or $t5, $t5, $t6
	sw $t5, 4($a2)
	li $v0, 0
	jr $ra

	MultDesbordamiento:
	li $v0, 1           
	jr $ra

# --- Funcion: operafx ---
# Descripcion: Maquina de estados que procesa una expresion matematica.
# Flujo:
#   1. Lee el primer número con 'atofx' y lo guarda en el ACUMULADOR.
#   2. Bucle Principal:
#      - Lee el operador (+, -, *, /).
#      - Lee el siguiente número con 'atofx' en un registro TEMPORAL.
#      - Ejecuta la operación correspondiente
#      - Repite hasta encontrar el final de la cadena (null).
#   3. Convierte el ACUMULADOR final a texto con 'fxtoa'.
#
# Memoria: Usa variables estaticas (operando1, operando2) para
#          almacenar los estados intermedios sin usar excesiva pila.

operafx:
	addi $sp, $sp, -28
	sw $ra, 0($sp)
	sw $s0, 4($sp)
	sw $s1, 8($sp)
	sw $s2, 12($sp)
	sw $s3, 16($sp)
	sw $s4, 20($sp)
	sw $s5, 24($sp)

	move $s0, $a0           # Apuntador al espacio de buffer original
	move $s1, $a1           # Apuntador al espacio para el resultado

	la $s4, operando1

	

	move $a0, $s0           # Apuntador al espacio de buffer original
	move $a1, $s4     # Apuntador al espacio para el primer operando
	la $s5, operando2

	jal  atofx              # Primer operando
	bne  $v0, $zero, Error_atofx
	move $s2, $a0


	InicioBucle:
	lb $s3, 0($s2)
	li $t0, '+'
	li $t1, '-'
	beq $s3, $0, ConvertirResultado
	beq $s3, $t0, OperacionValida
	beq $s3, $t1, OperacionValida
	li $t0, '*'
	beq $s3, $t0, OperacionValida
	li $t0, '/'
	beq $s3, $t0, OperacionValida

	j ErrorSintaxis

	OperacionValida:
	addi $s2, $s2, 1
	move $a1, $s5
	move $a0, $s2
	
	jal atofx
	bne $v0, $zero, Error_atofx
	move $s2, $a0
	move $a0, $s4
	move $a1, $s5
	li $t0, '+'
	move $a2, $s4
	beq $s3, $t0, Call_addfx
	li $t0, '-'
	beq $s3, $t0, Call_subfx
	li $t0, '*'
	beq $s3, $t0, Call_mulfx
	li $t0, '/'
	beq $s3, $t0, Call_divfx

	j ErrorSintaxis         

	Call_addfx:
	jal addfx
	bne $v0, $zero, ErrorDesbordamiento 
	j InicioBucle
	
	Call_subfx:
	jal subfx
	bne $v0, $zero, ErrorDesbordamiento 
	j InicioBucle
	
	Call_mulfx:
	jal mulfx
	bne $v0, $zero, ErrorDesbordamiento 
	j InicioBucle

	Call_divfx:
	jal divfx
	bne $v0, $zero, ErrorDesbordamiento 
	j InicioBucle
	

	ConvertirResultado:
	move $a0, $s4
	move $a1, $s1
	jal fxtoa

	li $v0, 0               
	j Fin_operafx

	
	Error_atofx:
	li $t0, 2
	bne $v0, $t0, ErrorSintaxis 
	j ErrorDesbordamiento       

	ErrorSintaxis:
	li $v0, 1
	j Fin_operafx

	ErrorDesbordamiento:
	li $v0, 2
	j Fin_operafx


	Fin_operafx:  
	
	lw $s5, 24($sp)
	lw $s4, 20($sp)
	lw $s3, 16($sp)
	lw $s2, 12($sp)
	lw $s1, 8($sp)
	lw $s0, 4($sp)
	lw $ra, 0($sp)
	addi $sp, $sp, 28
	jr $ra


	
