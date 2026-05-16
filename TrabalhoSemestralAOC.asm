.data
	msg1: .asciiz "\nDigite um numero maior que 2 e menor que 35: "
	msg2: .asciiz "\n Diferença par = "
	
.text 
main:
	
	li $v0, 4
	la $a0, msg1
	syscall 
	li $v0, 5 
	syscall 
	add $t1, $v0, 0
	
	
	
	ble $t1, 2, main 
	bge $t1, 35, main
	
	
	
	add $t4, $t4, 1
	
enquanto:
	
	add $t2, $t2, 1
	beq $t2, 1, se
	
	
	add $t5, $t3, $t4
	sub $t0, $t5, $t4
	rem $t6, $t0, 2 
	
	
	add $t3, $t4, 0
	add $t4, $t5, 0
	
	
	beqz $t6, separ
	
	
	blt $t2, $t1, enquanto
	
	j fim
	
	
	
	
se:
	
	sub $t0, $t4, $t3
	rem $t6, $t0, 2 
	
	beqz $t6, separ
	j enquanto
	
	
separ:
	
	li $v0, 4
	la $a0, msg2
	syscall
	
	li $v0, 1 
	add $a0, $t0, 0
	syscall
	j enquanto
	
fim: