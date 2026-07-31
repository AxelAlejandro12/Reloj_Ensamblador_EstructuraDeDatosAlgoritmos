;Quintos Delgadillo Axel Alejandro
;01/12/2023
;Proyecto Relojito - POSTCOVID

Page 60, 132 ;Muestra la página
Title relojito ;Titulo del programa
.286 ;Arquitectura
.model small ; Modelo
.stack 64 ;40h
.data ;Segmento de datos
include mcr.asm ;Incluye los archivos
include var.asm ;Incluye los archivos

;Main
.code

Principal   proc far ;Programa proncipal
	;Segmento de datos
	mov ax, @data
	mov ds, ax
	mov es, ax	
	
	; Limpia la pantalla
    Clrscr
	
	;Imprimir cadena de presentación
	Portada
	;Esperar espacio
	WaitSpace
	
	;Limpiar pantalla para imprir el reloj
	Clrscr
	
	;Imprimiendo marco
	Marco 10, 34, 15, 5
	
	;Se encarga de limpiar los registros
	LimpiaReg

;Implementando relojito
animal:
	Reloj ;Imprime el reloj
	in al,60h ; ir por lo que hay en el 60h y ponerlo en el registro al
	cmp al, 30h ;Compara los datos para ver cuando se presiona una tecla
	je case1 ;Si es cierto, salta al caso1 donde lo redirige a la función
	cmp al, 2fh
	je case2
	cmp al, 13h
	je case3
	;cmp al, 18h
	;je case4
	cmp al, 1Eh
	je case5
	dec al
	jnz animal
	
	ex:
	Clrscr; Si se presiona el esc limpia la pantalla y termina el programa
	
	mov ah,04ch ; cede el control del programa al sistema operativo
	mov al,0
	int 21h
Principal  endp

case1:;Realiza un salto largo a la etiqueta para cambiar el color
jmp far ptr cambioAzul
case2:
jmp far ptr cambioVerde
case3:
jmp far ptr cambioRojo
case4:
jmp far ptr cambioNegro
case5:
jmp far ptr animation

cambioAzul:;Etiqueta de cambio de color
	MarcoCol 10, 34, 15, 5, 01eh ;Cambia el marco de color con las dimensiones y especificando el color
	jmp far ptr animal
cambioVerde:
	MarcoCol2 10, 34, 15, 5, 027h
	jmp far ptr animal
cambioRojo:
	MarcoCol3 10, 34, 15, 5, 040h
	jmp far ptr animal
cambioNegro:
	MarcoCol4 10, 34, 15, 5, 007h
	jmp far ptr animal
animation:
	Animations
	jmp far ptr animal
	
end Principal
