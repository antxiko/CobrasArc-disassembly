; ==========================================================================
; COBRA'S ARC (Dinamic, 1986, MSX) - lleva el cargador a 0x8000 y lo arranca (final del fichero COBRA)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x09081


; ======================================================================
; CODIGO 0x9081..0x9095  (20 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; El final del fichero COBRA. La cinta lo carga en 0x9000 y empieza por aqui (BLOAD"CAS:",R): baja el cargador en BASIC a
; 0x8000, donde el MSX espera los programas, y lo pone en marcha como si se hubiera escrito RUN.
; ----------------------------------------------------------------------
lleva_y_arranca:
	ld hl,09000h		;9081   ; El programa, tal como lo ha dejado la cinta
	ld de,08000h		;9084   ; Donde empieza la memoria del BASIC
	ld bc,00080h		;9087   ; 128 bytes
	ldir		;908a   ; Al principio de la memoria del BASIC
	ld hl,08080h		;908c   ; Primera direccion libre detras de lo copiado
	ld (0f6c2h),hl		;908f   ; VARTAB: ahi empiezan las variables del BASIC
	jp 073ach		;9092   ; Dentro de la ROM del BASIC: borra variables (0x629A) y ejecuta desde la primera linea (0x4601), un RUN sin escribirlo
