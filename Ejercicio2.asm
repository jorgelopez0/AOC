# // User: L410@81.32.33.18 
# // ExecutionRequest[P:'Ejercicio2.asm',P:1,T:1,args:'',q:'lb_forw'] 
# // Oct 16 2025 21:36:23
# // User: L410@81.32.33.18 
# // ExecutionRequest[P:'prubaej2.asm',P:1,T:1,args:'',q:'lb_forw'] 
# // Oct 15 2025 21:44:45
.text
    
#cuenta el cantiddad  de números positivos (> 0)
#y negativos de un vector
#a0 --> puntero a vector
#a1 --> N
#devuelve
#v0 --> cantidad de positivosd
#v1 --> cantidad de negativos


cuentaPosNeg: 
	li $v0, 0 	#cantididad de positivos
	li $v1, 0   	#cantidad de negativos
	li $t0, 0		#contador bucle
cuentaPosNeg_bucle:
	lw $t1, 0($a0)		#CARGO PALABRA
	addi $t0, $t0, 1
	addi $a0, $a0, 4
	slt     $t2, $t1, $zero # t2 = 1 si t1 < 0 (negativo)
	slt     $t3, $zero, $t1 # t3 = 1 si 0 < t1 (positivo)
	add    $v1, $v1, $t2   # v1 + (t1 < 0)
	add    $v0, $v0, $t3   # v0 + (t1 > 0)

	bne     $t0, $a1, cuentaPosNeg_bucle
	jr      $ra
                                                            



#funcion que eleva al cuadrado un matriz A de tamañano NxN
#a0 --> puntero a matrix enteros NxN A   (matriz origen)
#a1 --> puntero a matrix enteros NxN B   (matriz resultado)
#a2 --> N

MatPow2:
	slti $v0, $a2, 2	 # Si N< 2, $v0=1, en caso contrario, $v0=0
	li $t0, 0   	#i
	bne $v0, $0, MatPow2_exit #Si $v0 != 0, terminamos (N <2)
	
_bucleI:li $t1, 0	#j
	mul $t9, $t0, $a2      	#i*N
_bucleJ:li $t3, 0 	#c[i][j]
	li $t2, 0	#k
_bucleK: #calculamos dirección a[i][k] y cargamos el dato

	add $t4, $t9, $t2	#i*N+k
	sll $t4, $t4, 2		#(i*N+k)*4
	add $t4, $t4, $a0	# A + (i*N+k)*4
	
	#calculamos dirección a[k][j] y cargamos el dato
	mul $t5, $t2, $a2      	#k*N
	add $t5, $t5, $t1	#k*N+j
	lw $t4, 0($t4)
	sll $t5, $t5, 2		#(k*N+j)*4
	add $t5, $t5, $a0	# A + (k*N+j)*4
	lw $t5, 0($t5)		
	addi $t2, $t2, 1	#k++
	mul $t4, $t4, $t5      # A[i][k]*B[k][j]
	add $t3, $t3, $t4
	bne $t2, $a2, _bucleK
	#calculamos dirección c[i][j] y guardamos el resultado
	
	add $t4, $t9, $t1	#i*N+j
	sll $t4, $t4, 2		#(i*N+j)*4
	add $t4, $t4, $a1	# C + (i*N+j)*4
	addi $t1, $t1, 1	#j++
	sw $t3, 0($t4)
	bne $t1, $a2, _bucleJ
	addi $t0, $t0, 1
	bne $t0, $a2, _bucleI
MatPow2_exit:	
	jr $ra
