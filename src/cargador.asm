; ==========================================================================
; COBRA'S ARC (Dinamic, 1986, MSX) - el cargador en BASIC (fichero COBRA)
; Generado por tools/basic.py: el programa tokenizado, linea a linea, con los comentarios de src/cargador.lineas.
; ==========================================================================

	org 08000h

	defb 0	;8000  el cero que va delante de todo programa en BASIC

; --------------------------------------------------------------------------
; El cargador: una sola linea. La cinta lo deja en 0x9000 y su propia rutina (src/cargador_mueve.asm) lo baja aqui y lo
; arranca.
; --------------------------------------------------------------------------

; Mientras carga, 0xFFB1 (el gancho de los errores del BASIC) lleva un JP 0: cualquier error, o cortar la carga, reinicia
; el ordenador; al acabar se cambia por un RET. Los cinco BLOAD son SEGM, SCR y DAT (los tres se ejecutan), COD (sin R:
; solo se deja en su sitio) y PRO, la aventura, que se arranca con USR en 0xA094.
LINEA_1:
	defw FIN,1	;8001  linea 1
	defb 098h,00ch,0b1h,0ffh,02ch,00ch,0c3h,000h,03ah	;8005  POKE &HFFB1,&HC3:
	defb 098h,00ch,0b2h,0ffh,02ch,011h,03ah	;800e  POKE &HFFB2,0:
	defb 098h,00ch,0b3h,0ffh,02ch,011h,03ah	;8015  POKE &HFFB3,0:
	defb 0bdh,00fh,00fh,02ch,012h,02ch,012h,03ah	;801c  COLOR 15,1,1:
	defb 0c5h,013h,03ah	;8024  SCREEN 2:
	defb 0cfh,022h,043h,041h,053h,03ah,022h,02ch,052h,03ah	;8027  BLOAD "CAS:",R:
	defb 0cfh,022h,043h,041h,053h,03ah,022h,02ch,052h,03ah	;8031  BLOAD "CAS:",R:
	defb 0cfh,022h,043h,041h,053h,03ah,022h,02ch,052h,03ah	;803b  BLOAD "CAS:",R:
	defb 0cfh,022h,043h,041h,053h,03ah,022h,03ah	;8045  BLOAD "CAS:":
	defb 0cfh,022h,043h,041h,053h,03ah,022h,03ah	;804d  BLOAD "CAS:":
	defb 098h,00ch,0b1h,0ffh,02ch,00ch,0c9h,000h,03ah	;8055  POKE &HFFB1,&HC9:
	defb 098h,00ch,0b2h,0ffh,02ch,00ch,0c9h,000h,03ah	;805e  POKE &HFFB2,&HC9:
	defb 098h,00ch,0b3h,0ffh,02ch,00ch,0c9h,000h,03ah	;8067  POKE &HFFB3,&HC9:
	defb 097h,0ddh,0efh,00ch,094h,0a0h,03ah	;8070  DEF USR=&HA094:
	defb 041h,0efh,0ddh,028h,041h,029h	;8077  A=USR(A)
	defb 0	;807d

FIN:		; un enlace a cero: se acabo el programa
	defw 0	;807e

; Un byte de mas detras del programa: la rutina que lo baja copia 128 y este no se lo lleva.
	defb 008h	;8080
