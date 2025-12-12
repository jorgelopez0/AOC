# // User: L410@81.32.33.18 
# // ExecutionRequest[P:'Reducir Atoidef.asm',P:1,T:1,args:'',q:'lb_pipe_atoi'] 
# // Oct 17 2025 15:09:59
# // User: L410@157.88.139.133 
# // ExecutionRequest[P:'Reducir Atoi.asm',P:1,T:1,args:'',q:'lb_pipe_atoi'] 
# // Oct 16 2025 15:40:09
.text

  	atoi:
	# $t0 -> Direccion del String recorrido
	# $t1 -> Almacena cada byte del String (caracteres)
	# $t2 -> Flag de signo puede ser 1 o -1, ya que al final el número se multiplicará por ese valor 
  
    	add $t0, $zero, $a0
    
    	li $v0, 0 # Resultado
    	li $t9, 10
    	li $t7,' '
    	li $t8, '-'
    	li $at, '+'

	Inicio:
	lb $t1, 0($t0)
	
	li $t2, 1
	addi $t0, $t0, 1
	beq $t1, $t7, Inicio # En caso de encontrarse un espacio sigue recorriendo
	beq $t1, $t8, Negativo # En caso de encontrarse un - 
	beq $t1, $at, Positivo # En caso de encontrarse un +
	j Siguiente
    
   	Positivo: #Método que trata la existencia de un +
    	lb $t1, 0($t0)
    	addi $t0, $t0, 1
    	j Siguiente
    
   	Negativo: #Método que trata la existencia de un -
	li $t2, -1
	lb $t1, 0($t0)
	addi $t0, $t0, 1
	
	Siguiente: #Después de detectar si es positivo o negativo, hace comprobaciones para saber sin tratarlo con desbordamiento
	blt $t1, '0', Fin
	bgt $t1, '9', Fin
	mul $v0, $v0, $t9
	mfhi $t3
	addi $t1, $t1, -48 # Convierte a ASCII con -48 porque "subi" no se puede realizar y "-'0'" tampoco
	bnez $t3, FinError2
	blt $v0, $0, ComprobarError2
	addu $v0, $v0, $t1
	blt $v0, $0, ComprobarError2
	lb $t1, 0($t0)
	addi $t0, $t0, 1
      
	j Siguiente
	
	Fin: #Finaliza el programa comprobando error de tipo 1
	beq $v0, 0, ComprobarError1
	mul $v0, $v0, $t2
	li $v1, 0
	jr $ra
	
	ComprobarError1: #Comprueba si se produce error de tipo 1
	addi $t0, $t0, -2
	lb $t1, 0($t0)
	blt $t1, 48, FinError1
	bgt $t1, 57, FinError1
      	li $v1, 0
	jr $ra
	
	FinError1: #Finaliza el programa si se produce error de tipo 1
  	li $v1, 1 
  	jr $ra
  	
	ComprobarError2: #Comprueba si se produce desbordamiento
	bne $v0, -2147483648, FinError2
	bne $t2, -1, FinError2
	li $v1, 0
	jr $ra

	FinError2: #Finaliza el programa con error de desbordamiento
	li $v1, 2
	jr $ra
