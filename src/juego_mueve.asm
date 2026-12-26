; ==========================================================================
; COBRA'S ARC (Dinamic, 1986, MSX) - lleva la aventura a 0x8000 y la arranca (final del fichero PRO)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0a094


; ======================================================================
; CODIGO 0xa094..0xa0a8  (20 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; El final del fichero PRO. Baja la aventura de 0x8200 a 0x8000, encima del cargador, y la arranca. El cargador llega aqui con
; A=USR(A), no con la R del BLOAD: asi le da tiempo a quitar antes la trampa de los errores (0xFFB1).
; ----------------------------------------------------------------------
lleva_y_arranca:
	ld hl,08200h		;a094   ; La aventura, tal como la ha dejado la cinta
	ld de,08000h		;a097   ; Donde empieza la memoria del BASIC
	ld bc,01e94h		;a09a   ; 7828 bytes: el programa en BASIC, ni uno mas
	ldir		;a09d   ; Encima del cargador
	ld hl,09e94h		;a09f   ; Primera direccion libre detras del programa
	ld (0f6c2h),hl		;a0a2   ; VARTAB: ahi empiezan las variables del BASIC
	jp 073ach		;a0a5   ; RUN, por dentro de la ROM: 0x73AC borra las variables y ejecuta desde la primera linea

; ----------------------------------------------------------------------
; DATOS sobra: El byte de mas que graba BSAVE al poner el final uno mas alla
;   0xa0a8..0xa0a9  (1 bytes)
DATA_sobra:
	defb 03fh	; a0a8
