# // User: L410@157.88.139.133 
# // ExecutionRequest[P:'Ejercicio1.asm',P:1,T:1,args:'',q:'lb_stall'] 
# // Oct 16 2025 14:28:54
# // User: L410@81.32.33.18 
# // ExecutionRequest[P:'pruebas.asm',P:1,T:1,args:'',q:'lb_stall'] 
# // Oct 15 2025 17:57:47
#.data
#	Vector: .word 
		

.text
    
#cuenta el cantiddad  de números positivos (> 0)
#y negativos de un vector
#a0 --> puntero a vector
#a1 --> N
#devuelve
#v0 --> cantidad de positivosd
#v1 --> cantidad de negativos
#main:
#la
#jal cuentaPosNeg

cuentaPosNeg: 
	li $v0, 0 	#cantididad de positivos
	li $v1, 0   	#cantidad de negativos
	li $t0, 0		#contador bucle
cuentaPosNeg_bucle:
	lw $t1, 0($a0)		#CARGO PALABRA
	addi $t0, $t0, 1
	addi $a0, $a0, 4
	#bgt $0, $t1, check_neg #si 0 > $t1, el número es negativo, tomo bifurcación para no incrementar contador positivos
	#addi $v0, $v0, 1
	
	
	slt     $t2, $t1, $zero # t2 = 1 si t1 < 0 (negativo)
	slt     $t3, $zero, $t1 # t3 = 1 si 0 < t1 (positivo)

	add    $v1, $v1, $t2   # v1 + (t1 < 0)
	add    $v0, $v0, $t3   # v0 + (t1 > 0)

	bne     $t0, $a1, cuentaPosNeg_bucle
	jr      $ra

        
#check_neg:
	##blt $0, $t1, incr_punt #si 0 < $t1, el número es positivo, tomo bifurcación para no incrementar contador negativos
	##slt $t2, $0, $t1
	#bne $t2, $0, incr_punt
	#addi $v1, $v1, 1
#incr_punt:
	#bne $t0, $a1, cuentaPosNeg_bucle
	#jr $ra	
                                                            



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
	
	mul $t5, $t2, $a2      	#k*N
	
	#calculamos dirección a[k][j] y cargamos el dato
	add $t5, $t5, $t1	#k*N+j
	
	
	sll $t5, $t5, 2		#(k*N+j)*4
	sll $t4, $t4, 2		#(i*N+k)*4
	add $t4, $t4, $a0	# A + (i*N+k)*4
	add $t7, $t5, $a0	# A + (k*N+j)*4
	lw $t6, 0($t4) #Ahora se carga aquí el dato
	lw $t7, 0($t7)		
	addi $t2, $t2, 1	#k++
	mul $t8, $t6, $t7      # A[i][k]*B[k][j]
	add $t3, $t3, $t8
	
	bne $t2, $a2, _bucleK
	#calculamos dirección c[i][j] y guardamos el resultado
	#mul $t4, $t0, $a2      	#i*N
	add $t4, $t9, $t1		#i*N+j
	sll $t4, $t4, 2		#(i*N+j)*4
	addi $t1, $t1, 1	#j++ 
	add $t4, $t4, $a1	#C + (i*N+j)*4
	sw $t3, 0($t4)
	bne $t1, $a2, _bucleJ
	addi $t0, $t0, 1 
	bne $t0, $a2, _bucleI
	


MatPow2_exit:	
	jr $ra
