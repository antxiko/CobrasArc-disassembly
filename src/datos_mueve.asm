; ==========================================================================
; COBRA'S ARC (Dinamic, 1986, MSX) - lleva los datos a la RAM de las paginas 0 y 1 (final del fichero DAT)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0d265


; ======================================================================
; CODIGO 0xd265..0xd283  (30 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; El final del fichero DAT. Pone la RAM en las paginas 0 y 1, donde normalmente estan la BIOS y el BASIC, y baja ahi los textos,
; los dibujos y las letras: lo que la cinta deja en 0x8300 pasa a 0x009B.
; ----------------------------------------------------------------------
lleva_a_la_RAM_de_abajo:
	di			;d265   ; Sin la BIOS en su sitio, una interrupcion colgaria el ordenador
	ld a,(0d896h)		;d266   ; Las ranuras con RAM en las cuatro paginas, que encontro SEGM
	out (0a8h),a		;d269   ; Fuera la ROM: desde aqui, las paginas 0 y 1 son RAM
	ld a,(0d897h)		;d26b   ; Y las subranuras, por si la RAM esta en una ranura expandida
	ld (0ffffh),a		;d26e   ; 0xFFFF es el registro de subranuras; sin expandir, es RAM normal y no pasa nada
	ld hl,08300h		;d271   ; Lo que ha dejado la cinta
	ld de,0009bh		;d274   ; No desde 0: los primeros 155 bytes quedan libres
	ld bc,04fffh		;d277   ; 20479 bytes: lo de la cinta son 20325, y con ellos van esta misma rutina y memoria sin usar
	ldir		;d27a   ; A su sitio
	ld a,(0d898h)		;d27c   ; Las ranuras que habia
	out (0a8h),a		;d27f   ; Vuelven la BIOS y el BASIC, y los datos quedan debajo
	ei			;d281   ; Con la BIOS puesta ya puede haber interrupciones
	ret			;d282
