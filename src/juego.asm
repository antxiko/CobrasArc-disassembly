; ==========================================================================
; COBRA'S ARC (Dinamic, 1986, MSX) - la aventura, en BASIC (fichero PRO)
; Generado por tools/basic.py: el programa tokenizado, linea a linea, con los comentarios de src/juego.lineas.
; ==========================================================================

	org 08000h

	defb 0	;8000  el cero que va delante de todo programa en BASIC

; --------------------------------------------------------------------------
; LA PREPARACION. La cinta deja el programa en 0x8200 y src/juego_mueve.asm lo baja aqui. Aqui estan las reglas del juego;
; pintar, escribir, hablar y mover la flecha lo hacen las rutinas de src/codigo.asm.
; --------------------------------------------------------------------------

; Salta las dos lineas que siguen, que solo sirven como trampolin
LINEA_1:
	defw LINEA_2,1	;8001  linea 1
	defb 089h,00eh,005h,000h	;8005  GOTO 5
	defb 0	;8009

; El GOSUB cambia de destino: la linea 9990 escribe dentro de el (0x8010) el numero de linea al que hay que ir. Asi se
; hace un GOSUB a una linea calculada, que el BASIC no tiene
LINEA_2:
	defw LINEA_3,2	;800a  linea 2
	defb 08dh,00eh,004h,008h,03ah	;800e  GOSUB 2052:
	defb 08eh	;8013  RETURN
	defb 0	;8014

; Lo mismo con un GOTO: la linea 9985 escribe el destino en 0x801B
LINEA_3:
	defw LINEA_5,3	;8015  linea 3
	defb 089h,00eh,094h,011h	;8019  GOTO 4500
	defb 0	;801d

; Reserva 1500 bytes para textos y todo desde 0xCB00 para las rutinas. CTRL+STOP empieza de nuevo (9999). USR0 ejecuta la
; direccion que se le pasa; USR1 pinta un dibujo; USR2 escribe un texto; USR3, una letra; USR4 pinta una localidad; USR5
; coge un objeto. 0xFCAB es CAPST: mayusculas fijas, para la pregunta de la linea 98
LINEA_5:
	defw LINEA_10,5	;801e  linea 5
	defb 092h,01ch,0dch,005h,02ch,00ch,0ffh,0cah,03ah	;8022  CLEAR 1500,&HCAFF:
	defb 095h,090h,08dh,00eh,00fh,027h,03ah	;802b  ON STOP GOSUB 9999:
	defb 090h,095h,03ah	;8032  STOP ON:
	defb 097h,0ddh,011h,0efh,00ch,071h,0d8h,03ah	;8035  DEF USR0=&HD871:
	defb 097h,0ddh,012h,0efh,00ch,035h,0d8h,03ah	;803d  DEF USR1=&HD835:
	defb 097h,0ddh,013h,0efh,00ch,03fh,0d8h,03ah	;8045  DEF USR2=&HD83F:
	defb 097h,0ddh,014h,0efh,00ch,049h,0d8h,03ah	;804d  DEF USR3=&HD849:
	defb 097h,0ddh,015h,0efh,00ch,053h,0d8h,03ah	;8055  DEF USR4=&HD853:
	defb 097h,0ddh,016h,0efh,00ch,05dh,0d8h,03ah	;805d  DEF USR5=&HD85D:
	defb 082h,04eh,0efh,00ch,000h,0cbh,0d9h,00ch,0ffh,0cbh,03ah	;8065  FOR N=&HCB00 TO &HCBFF:
	defb 098h,04eh,02ch,011h,03ah	;8070  POKE N,0:
	defb 083h,03ah	;8075  NEXT:
	defb 098h,00ch,0abh,0fch,02ch,012h	;8077  POKE &HFCAB,1
	defb 0	;807d

; O% es el reparto de los objetos (0 a 21) y P% la localidad donde se empieza: 49, 52 o 55. Los dos salen al azar. Pinta
; la pantalla del juego, el titulo al doble de tamano (dibujo 1) y los creditos (texto 51)
LINEA_10:
	defw LINEA_20,10	;807e  linea 10
	defb 0bdh,00fh,00fh,02ch,012h,02ch,012h,03ah	;8082  COLOR 15,1,1:
	defb 0c5h,013h,03ah	;808a  SCREEN 2:
	defb 04fh,025h,0efh,0ffh,085h,028h,0ffh,088h,028h,0f2h,0cbh,029h,0f3h,00fh,016h,029h,03ah	;808d  O%=INT(RND(-TIME)*22):
	defb 050h,025h,0efh,00fh,031h,0f1h,014h,0f3h,0ffh,085h,028h,0ffh,088h,028h,0f2h,0cbh,029h,0f3h,014h,029h,03ah	;809e  P%=49+3*INT(RND(-TIME)*3):
	defb 098h,00ch,000h,0cbh,02ch,01ah,03ah	;80b3  POKE &HCB00,9:
	defb 098h,00ch,001h,0cbh,02ch,012h,03ah	;80ba  POKE &HCB01,1:
	defb 098h,00ch,007h,0cbh,02ch,011h,03ah	;80c1  POKE &HCB07,0:
	defb 098h,00ch,008h,0cbh,02ch,011h,03ah	;80c8  POKE &HCB08,0:
	defb 098h,00ch,009h,0cbh,02ch,04fh,025h,03ah	;80cf  POKE &HCB09,O%:
	defb 041h,0efh,0ddh,011h,028h,00ch,01ch,0d6h,029h,03ah	;80d7  A=USR0(&HD61C):
	defb 041h,0efh,0ddh,012h,028h,00fh,081h,029h,03ah	;80e1  A=USR1(129):
	defb 041h,0efh,0ddh,013h,028h,00fh,033h,029h	;80ea  A=USR2(51)
	defb 0	;80f2

; --------------------------------------------------------------------------
; LA MUSICA DEL TITULO: tres voces con PLAY. Cada voz va repitiendo trozos guardados en variables, y entre PLAY y PLAY se
; mira si han pulsado algo.
; --------------------------------------------------------------------------

; La segunda voz: acompanamiento en mi
LINEA_20:
	defw LINEA_21,20	;80f3  linea 20
	defb 041h,024h,0efh,022h,04fh,032h,045h,04fh,033h,045h,04fh,032h,042h,04fh,033h,045h,04fh,032h,045h,04fh,033h,045h,04fh,032h	;80f7  A$="O2EO3EO2BO3EO2EO3EO2BO3E9"
	defb 042h,04fh,033h,045h,039h,022h	;810f
	defb 0	;8115

; El mismo acompanamiento en fa
LINEA_21:
	defw LINEA_22,21	;8116  linea 21
	defb 042h,024h,0efh,022h,04fh,032h,046h,04fh,033h,046h,04fh,032h,043h,04fh,033h,046h,04fh,032h,046h,04fh,033h,046h,04fh,032h	;811a  B$="O2FO3FO2CO3FO2FO3FO2CO3F9"
	defb 043h,04fh,033h,046h,039h,022h	;8132
	defb 0	;8138

; La introduccion de la primera voz
LINEA_22:
	defw LINEA_23,22	;8139  linea 22
	defb 043h,024h,0efh,020h,022h,04ch,038h,065h,034h,046h,047h,02bh,041h,034h,047h,046h	;813d  C$= "L8e4FG+A4GF
	defb 0	;814d

; De la D$ a la P$, la melodia, trozo a trozo
LINEA_23:
	defw LINEA_24,23	;814e  linea 23
	defb 044h,024h,0efh,020h,022h,056h,031h,034h,04ch,031h,036h,045h,046h,045h,044h,04ch,034h,045h,02eh,052h,038h,045h,034h,022h	;8152  D$= "V14L16EFEDL4E.R8E4"
	defb 0	;816a

LINEA_24:
	defw LINEA_25,24	;816b  linea 24
	defb 045h,024h,0efh,020h,022h,04ch,034h,046h,02eh,047h,02eh,046h,022h	;816f  E$= "L4F.G.F"
	defb 0	;817c

LINEA_25:
	defw LINEA_26,25	;817d  linea 25
	defb 046h,024h,0efh,020h,022h,045h,031h,022h	;8181  F$= "E1"
	defb 0	;8189

; Un silencio de un compas
LINEA_26:
	defw LINEA_27,26	;818a  linea 26
	defb 047h,024h,0efh,020h,022h,052h,031h,022h	;818e  G$= "R1"
	defb 0	;8196

LINEA_27:
	defw LINEA_28,27	;8197  linea 27
	defb 048h,024h,0efh,020h,022h,04ch,031h,036h,04fh,035h,042h,04fh,036h,043h,04fh,035h,042h,041h,04ch,032h,042h,02eh,022h	;819b  H$= "L16O5BO6CO5BAL2B."
	defb 0	;81b2

LINEA_28:
	defw LINEA_29,28	;81b3  linea 28
	defb 049h,024h,0efh,020h,022h,052h,034h,04ch,034h,047h,02bh,041h,042h,022h	;81b7  I$= "R4L4G+AB"
	defb 0	;81c5

LINEA_29:
	defw LINEA_30,29	;81c6  linea 29
	defb 04ah,024h,0efh,020h,022h,04fh,036h,043h,02eh,04ch,031h,036h,044h,043h,04ch,034h,04fh,035h,042h,04fh,036h,043h,022h	;81ca  J$= "O6C.L16DCL4O5BO6C"
	defb 0	;81e1

LINEA_30:
	defw LINEA_31,30	;81e2  linea 30
	defb 04bh,024h,0efh,022h,04fh,035h,04ch,032h,042h,052h,034h,042h,034h,022h	;81e6  K$="O5L2BR4B4"
	defb 0	;81f4

LINEA_31:
	defw LINEA_32,31	;81f5  linea 31
	defb 04ch,024h,0efh,022h,04fh,036h,04ch,034h,043h,044h,038h,043h,038h,044h,045h,038h,044h,038h,022h	;81f9  L$="O6L4CD8C8DE8D8"
	defb 0	;820c

; El final de la melodia, que enlaza con N$
LINEA_32:
	defw LINEA_33,32	;820d  linea 32
	defb 04dh,024h,0efh,022h,045h,046h,038h,045h,038h,046h,045h,038h,04ch,031h,036h,047h,046h,022h	;8211  M$="EF8E8FE8L16GF"
	defb 0	;8223

LINEA_33:
	defw LINEA_34,33	;8224  linea 33
	defb 04eh,024h,0efh,022h,045h,031h,022h	;8228  N$="E1"
	defb 0	;822f

LINEA_34:
	defw LINEA_35,34	;8230  linea 34
	defb 04fh,024h,0efh,022h,04ch,032h,045h,02eh,04ch,031h,036h,045h,046h,045h,044h,022h	;8234  O$="L2E.L16EFED"
	defb 0	;8244

LINEA_35:
	defw LINEA_36,35	;8245  linea 35
	defb 050h,024h,0efh,022h,045h,034h,052h,034h,052h,032h,022h	;8249  P$="E4R4R2"
	defb 0	;8254

; La tercera voz sobre mi
LINEA_36:
	defw LINEA_37,36	;8255  linea 36
	defb 051h,024h,0efh,022h,045h,046h,031h,036h,046h,031h,036h,047h,02bh,046h,045h,046h,031h,036h,046h,031h,036h,047h,02bh,046h	;8259  Q$="EF16F16G+FEF16F16G+F9"
	defb 039h,022h	;8271
	defb 0	;8273

; La tercera voz sobre fa
LINEA_37:
	defw LINEA_38,37	;8274  linea 37
	defb 052h,024h,0efh,022h,047h,02bh,041h,031h,036h,041h,031h,036h,042h,041h,047h,02bh,041h,031h,036h,041h,031h,036h,042h,041h	;8278  R$="G+A16A16BAG+A16A16BA9"
	defb 039h,022h	;8290
	defb 0	;8292

; Los tonos de las tres voces: velocidad, envolvente, octava y duracion
LINEA_38:
	defw LINEA_39,38	;8293  linea 38
	defb 0c1h,020h,022h,054h,031h,033h,030h,06dh,033h,030h,030h,030h,073h,031h,06fh,034h,04ch,038h,022h,02ch,022h,054h,031h,032h	;8297  PLAY  "T130m3000s1o4L8","T125M3000S1O2L8","T125M3000S10O3L8"
	defb 035h,04dh,033h,030h,030h,030h,053h,031h,04fh,032h,04ch,038h,022h,02ch,022h,054h,031h,032h,035h,04dh,033h,030h,030h,030h	;82af
	defb 053h,031h,030h,04fh,033h,04ch,038h,022h	;82c7
	defb 0	;82cf

; La introduccion, sola, dos veces. Despues entra en la melodia (44)
LINEA_39:
	defw LINEA_40,39	;82d0  linea 39
	defb 0c1h,020h,043h,024h,03ah	;82d4  PLAY  C$:
	defb 08bh,0ech,0f0h,0eeh,022h,022h,0dah,089h,00eh,061h,000h,03ah	;82d9  IF INKEY$<>"" THEN GOTO 97:
	defb 03ah	;82e5  :
	defb 0a1h,0c1h,043h,024h,03ah	;82e6  ELSE PLAY C$:
	defb 089h,020h,00eh,02ch,000h	;82eb  GOTO  44
	defb 0	;82f0

; Al repetir, la introduccion ya va con las otras dos voces
LINEA_40:
	defw LINEA_41,40	;82f1  linea 40
	defb 0c1h,020h,043h,024h,02ch,041h,024h,02ch,051h,024h	;82f5  PLAY  C$,A$,Q$
	defb 0	;82ff

; Una tecla, y a elegir los mandos. Solo se mira aqui, asi que la musica acaba antes el trozo que tenga pedido
LINEA_41:
	defw LINEA_42,41	;8300  linea 41
	defb 08bh,0ech,0f0h,0eeh,022h,022h,0dah,089h,00eh,061h,000h	;8304  IF INKEY$<>"" THEN GOTO 97
	defb 0	;830f

LINEA_42:
	defw LINEA_43,42	;8310  linea 42
	defb 0c1h,020h,043h,024h,02ch,022h,046h,022h,02ch,022h,043h,022h	;8314  PLAY  C$,"F","C"
	defb 0	;8320

LINEA_43:
	defw LINEA_44,43	;8321  linea 43
	defb 08bh,0ech,0f0h,0eeh,022h,022h,0dah,089h,00eh,061h,000h	;8325  IF INKEY$<>"" THEN GOTO 97
	defb 0	;8330

; La melodia empieza aqui
LINEA_44:
	defw LINEA_45,44	;8331  linea 44
	defb 0c1h,020h,044h,024h,02ch,041h,024h,02ch,051h,024h	;8335  PLAY  D$,A$,Q$
	defb 0	;833f

LINEA_45:
	defw LINEA_46,45	;8340  linea 45
	defb 08bh,0ech,0f0h,0eeh,022h,022h,0dah,089h,00eh,061h,000h	;8344  IF INKEY$<>"" THEN GOTO 97
	defb 0	;834f

; Cambia a fa
LINEA_46:
	defw LINEA_47,46	;8350  linea 46
	defb 0c1h,020h,045h,024h,02ch,042h,024h,02ch,052h,024h	;8354  PLAY  E$,B$,R$
	defb 0	;835e

LINEA_47:
	defw LINEA_48,47	;835f  linea 47
	defb 08bh,0ech,0f0h,0eeh,022h,022h,0dah,089h,00eh,061h,000h	;8363  IF INKEY$<>"" THEN GOTO 97
	defb 0	;836e

LINEA_48:
	defw LINEA_49,48	;836f  linea 48
	defb 0c1h,020h,046h,024h,02ch,041h,024h,02ch,051h,024h	;8373  PLAY  F$,A$,Q$
	defb 0	;837d

LINEA_49:
	defw LINEA_50,49	;837e  linea 49
	defb 08bh,0ech,0f0h,0eeh,022h,022h,0dah,089h,00eh,061h,000h	;8382  IF INKEY$<>"" THEN GOTO 97
	defb 0	;838d

; Un compas sin melodia
LINEA_50:
	defw LINEA_51,50	;838e  linea 50
	defb 0c1h,020h,047h,024h,02ch,041h,024h,02ch,051h,024h	;8392  PLAY  G$,A$,Q$
	defb 0	;839c

LINEA_51:
	defw LINEA_52,51	;839d  linea 51
	defb 08bh,0ech,0f0h,0eeh,022h,022h,0dah,089h,00eh,061h,000h	;83a1  IF INKEY$<>"" THEN GOTO 97
	defb 0	;83ac

LINEA_52:
	defw LINEA_53,52	;83ad  linea 52
	defb 0c1h,020h,048h,024h,02ch,041h,024h,02ch,051h,024h	;83b1  PLAY  H$,A$,Q$
	defb 0	;83bb

LINEA_53:
	defw LINEA_54,53	;83bc  linea 53
	defb 08bh,0ech,0f0h,0eeh,022h,022h,0dah,089h,00eh,061h,000h	;83c0  IF INKEY$<>"" THEN GOTO 97
	defb 0	;83cb

LINEA_54:
	defw LINEA_55,54	;83cc  linea 54
	defb 0c1h,020h,049h,024h,02ch,041h,024h,02ch,051h,024h	;83d0  PLAY  I$,A$,Q$
	defb 0	;83da

LINEA_55:
	defw LINEA_56,55	;83db  linea 55
	defb 08bh,0ech,0f0h,0eeh,022h,022h,0dah,089h,00eh,061h,000h	;83df  IF INKEY$<>"" THEN GOTO 97
	defb 0	;83ea

LINEA_56:
	defw LINEA_57,56	;83eb  linea 56
	defb 0c1h,020h,04ah,024h,02ch,042h,024h,02ch,052h,024h	;83ef  PLAY  J$,B$,R$
	defb 0	;83f9

LINEA_57:
	defw LINEA_58,57	;83fa  linea 57
	defb 08bh,0ech,0f0h,0eeh,022h,022h,0dah,089h,00eh,061h,000h	;83fe  IF INKEY$<>"" THEN GOTO 97
	defb 0	;8409

LINEA_58:
	defw LINEA_59,58	;840a  linea 58
	defb 0c1h,020h,04bh,024h,02ch,041h,024h,02ch,051h,024h	;840e  PLAY  K$,A$,Q$
	defb 0	;8418

LINEA_59:
	defw LINEA_60,59	;8419  linea 59
	defb 08bh,0ech,0f0h,0eeh,022h,022h,0dah,089h,00eh,061h,000h	;841d  IF INKEY$<>"" THEN GOTO 97
	defb 0	;8428

LINEA_60:
	defw LINEA_61,60	;8429  linea 60
	defb 0c1h,020h,04ch,024h,02ch,042h,024h,02ch,052h,024h	;842d  PLAY  L$,B$,R$
	defb 0	;8437

LINEA_61:
	defw LINEA_62,61	;8438  linea 61
	defb 08bh,0ech,0f0h,0eeh,022h,022h,0dah,089h,00eh,061h,000h	;843c  IF INKEY$<>"" THEN GOTO 97
	defb 0	;8447

LINEA_62:
	defw LINEA_63,62	;8448  linea 62
	defb 0c1h,020h,04dh,024h,02ch,042h,024h,02ch,052h,024h	;844c  PLAY  M$,B$,R$
	defb 0	;8456

LINEA_63:
	defw LINEA_64,63	;8457  linea 63
	defb 08bh,0ech,0f0h,0eeh,022h,022h,0dah,089h,00eh,061h,000h	;845b  IF INKEY$<>"" THEN GOTO 97
	defb 0	;8466

LINEA_64:
	defw LINEA_65,64	;8467  linea 64
	defb 0c1h,020h,04eh,024h,02ch,041h,024h,02ch,051h,024h	;846b  PLAY  N$,A$,Q$
	defb 0	;8475

LINEA_65:
	defw LINEA_66,65	;8476  linea 65
	defb 08bh,0ech,0f0h,0eeh,022h,022h,0dah,089h,00eh,061h,000h	;847a  IF INKEY$<>"" THEN GOTO 97
	defb 0	;8485

LINEA_66:
	defw LINEA_67,66	;8486  linea 66
	defb 0c1h,020h,04fh,024h,02ch,041h,024h,02ch,051h,024h	;848a  PLAY  O$,A$,Q$
	defb 0	;8494

LINEA_67:
	defw LINEA_68,67	;8495  linea 67
	defb 08bh,0ech,0f0h,0eeh,022h,022h,0dah,089h,00eh,061h,000h	;8499  IF INKEY$<>"" THEN GOTO 97
	defb 0	;84a4

LINEA_68:
	defw LINEA_69,68	;84a5  linea 68
	defb 0c1h,020h,050h,024h,02ch,041h,024h,02ch,051h,024h	;84a9  PLAY  P$,A$,Q$
	defb 0	;84b3

LINEA_69:
	defw LINEA_70,69	;84b4  linea 69
	defb 08bh,0ech,0f0h,0eeh,022h,022h,0dah,089h,00eh,061h,000h	;84b8  IF INKEY$<>"" THEN GOTO 97
	defb 0	;84c3

; Y vuelta a empezar, sin fin
LINEA_70:
	defw LINEA_97,70	;84c4  linea 70
	defb 089h,020h,00eh,028h,000h	;84c8  GOTO  40
	defb 0	;84cd

; --------------------------------------------------------------------------
; ELEGIR LOS MANDOS
; --------------------------------------------------------------------------

; 0x0090 es GICINI, de la BIOS: calla el PSG de golpe. Luego pregunta teclado o joystick (texto 69)
LINEA_97:
	defw LINEA_98,97	;84ce  linea 97
	defb 097h,0ddh,018h,0efh,00ch,090h,000h,03ah	;84d2  DEF USR7=&H90:
	defb 041h,0efh,0ddh,018h,028h,041h,029h,03ah	;84da  A=USR7(A):
	defb 041h,0efh,0ddh,013h,028h,00fh,045h,029h,03ah	;84e2  A=USR2(69):
	defb 041h,0efh,0ddh,013h,028h,00fh,04ah,029h,03ah	;84eb  A=USR2(74):
	defb 041h,0efh,0ddh,013h,028h,00fh,04ah,029h	;84f4  A=USR2(74)
	defb 0	;84fc

; Solo vale T o J, en mayuscula
LINEA_98:
	defw LINEA_99,98	;84fd  linea 98
	defb 058h,024h,0efh,0ech,03ah	;8501  X$=INKEY$:
	defb 08bh,058h,024h,0f0h,0eeh,022h,054h,022h,0f6h,058h,024h,0f0h,0eeh,022h,04ah,022h,0dah,089h,00eh,062h,000h	;8506  IF X$<>"T" AND X$<>"J" THEN GOTO 98
	defb 0	;851b

; 0xCB08: 1, joystick. 0xCB07: la voz, quitada. Las variables: TE% puerta del templo abierta; BA%, SI%, CO%, RE%, LL% y
; ES%, llevar balsa, silex, copa, reloj, llave y espada; HE%, DR%, D2% y CB%, siguen vivos el Hechicero, los dos dragones
; y el Principe Cobra; WA%, GR%, GU%, DA%, SE% y SV%, los seis personajes; PS%, todavia no se ha dado un paso
LINEA_99:
	defw LINEA_100,99	;851c  linea 99
	defb 098h,00ch,008h,0cbh,02ch,0f2h,028h,058h,024h,0efh,022h,04ah,022h,029h,03ah	;8520  POKE &HCB08,-(X$="J"):
	defb 098h,00ch,007h,0cbh,02ch,011h,03ah	;852f  POKE &HCB07,0:
	defb 03ah	;8536  :
	defb 054h,045h,025h,0efh,011h,03ah	;8537  TE%=0:
	defb 042h,041h,025h,0efh,011h,03ah	;853d  BA%=0:
	defb 053h,049h,025h,0efh,011h,03ah	;8543  SI%=0:
	defb 043h,04fh,025h,0efh,011h,03ah	;8549  CO%=0:
	defb 052h,045h,025h,0efh,011h,03ah	;854f  RE%=0:
	defb 04ch,04ch,025h,0efh,011h,03ah	;8555  LL%=0:
	defb 045h,053h,025h,0efh,011h,03ah	;855b  ES%=0:
	defb 048h,045h,025h,0efh,012h,03ah	;8561  HE%=1:
	defb 044h,052h,025h,0efh,012h,03ah	;8567  DR%=1:
	defb 044h,032h,025h,0efh,012h,03ah	;856d  D2%=1:
	defb 043h,042h,025h,0efh,012h,03ah	;8573  CB%=1:
	defb 057h,041h,025h,0efh,012h,03ah	;8579  WA%=1:
	defb 047h,052h,025h,0efh,012h,03ah	;857f  GR%=1:
	defb 047h,055h,025h,0efh,012h,03ah	;8585  GU%=1:
	defb 044h,041h,025h,0efh,012h,03ah	;858b  DA%=1:
	defb 053h,045h,025h,0efh,012h,03ah	;8591  SE%=1:
	defb 053h,056h,025h,0efh,012h,03ah	;8597  SV%=1:
	defb 050h,053h,025h,0efh,012h	;859d  PS%=1
	defb 0	;85a2

; --------------------------------------------------------------------------
; LLEGAR A UNA LOCALIDAD. P% es el numero: hasta la 55, un plano de 7 de ancho (fila x 7 + columna); de la 56 en adelante,
; los interiores, de 2 de ancho.
; --------------------------------------------------------------------------

; Reparte a los personajes (5500), pinta la localidad (USR4), busca su descripcion en la linea 2000 + P% y la escribe. En
; la 3 (el Arca) no se dicen las salidas. Si hay algo en el suelo (0xCB0E), avisa: texto 68
LINEA_100:
	defw LINEA_101,100	;85a3  linea 100
	defb 08dh,020h,00eh,07ch,015h,03ah	;85a7  GOSUB  5500:
	defb 04fh,050h,025h,0efh,011h,03ah	;85ad  OP%=0:
	defb 050h,045h,025h,0efh,011h,03ah	;85b3  PE%=0:
	defb 050h,04fh,025h,0efh,011h,03ah	;85b9  PO%=0:
	defb 04ch,0efh,0ddh,015h,028h,050h,025h,029h,03ah	;85bf  L=USR4(P%):
	defb 04ch,025h,0efh,01ch,0d0h,007h,0f1h,050h,025h,03ah	;85c8  L%=2000+P%:
	defb 08dh,00eh,006h,027h,03ah	;85d2  GOSUB 9990:
	defb 08dh,00eh,002h,000h,03ah	;85d7  GOSUB 2:
	defb 041h,0efh,0ddh,013h,028h,04dh,025h,029h,03ah	;85dc  A=USR2(M%):
	defb 08bh,050h,025h,0f0h,0eeh,014h,0dah,041h,0efh,0ddh,011h,028h,00ch,06bh,0d7h,029h,03ah	;85e5  IF P%<>3 THEN A=USR0(&HD76B):
	defb 08bh,0ffh,097h,028h,00ch,00eh,0cbh,029h,0dah,041h,0efh,0ddh,013h,028h,00fh,044h,029h	;85f6  IF PEEK(&HCB0E) THEN A=USR2(68)
	defb 0	;8607

; Quien esta aqui. PE% = 1: Servax
LINEA_101:
	defw LINEA_102,101	;8608  linea 101
	defb 08bh,053h,045h,025h,0dah,08bh,050h,025h,0efh,0ffh,097h,028h,00ch,0cch,0cbh,029h,0dah,050h,045h,025h,0efh,012h	;860c  IF SE% THEN IF P%=PEEK(&HCBCC) THEN PE%=1
	defb 0	;8622

; 2: Sivilix
LINEA_102:
	defw LINEA_103,102	;8623  linea 102
	defb 08bh,053h,056h,025h,0dah,08bh,050h,025h,0efh,0ffh,097h,028h,00ch,0cdh,0cbh,029h,0dah,050h,045h,025h,0efh,013h	;8627  IF SV% THEN IF P%=PEEK(&HCBCD) THEN PE%=2
	defb 0	;863d

; 4: Graudler, siempre en la 9
LINEA_103:
	defw LINEA_104,103	;863e  linea 103
	defb 08bh,047h,052h,025h,0dah,08bh,050h,025h,0efh,01ah,0dah,050h,045h,025h,0efh,015h	;8642  IF GR% THEN IF P%=9 THEN PE%=4
	defb 0	;8652

; 5: Dragora
LINEA_104:
	defw LINEA_105,104	;8653  linea 104
	defb 08bh,044h,041h,025h,0dah,08bh,050h,025h,0efh,0ffh,097h,028h,00ch,0ceh,0cbh,029h,0dah,050h,045h,025h,0efh,016h	;8657  IF DA% THEN IF P%=PEEK(&HCBCE) THEN PE%=5
	defb 0	;866d

; 6: Gurka
LINEA_105:
	defw LINEA_110,105	;866e  linea 105
	defb 08bh,047h,055h,025h,0dah,08bh,050h,025h,0efh,0ffh,097h,028h,00ch,0cfh,0cbh,029h,0dah,050h,045h,025h,0efh,017h	;8672  IF GU% THEN IF P%=PEEK(&HCBCF) THEN PE%=6
	defb 0	;8688

; Lo que pasa al llegar esta en la linea 2100 + 20 x P%
LINEA_110:
	defw LINEA_150,110	;8689  linea 110
	defb 04ch,025h,0efh,01ch,034h,008h,0f1h,00fh,014h,0f3h,050h,025h,03ah	;868d  L%=2100+20*P%:
	defb 08dh,00eh,001h,027h,03ah	;869a  GOSUB 9985:
	defb 089h,00eh,003h,000h	;869f  GOTO 3
	defb 0	;86a3

; --------------------------------------------------------------------------
; LA ORDEN SIGUIENTE
; --------------------------------------------------------------------------

; Si hay alguien, habla el primero
LINEA_150:
	defw LINEA_155,150	;86a4  linea 150
	defb 08bh,050h,045h,025h,0dah,08dh,00eh,02ch,001h	;86a8  IF PE% THEN GOSUB 300
	defb 0	;86b1

; Mueve la flecha hasta que se elige un icono (0xD0B4). O1% es el icono, de 1 a 14, y O2% lo que se haya elegido con el.
; De la 5 en adelante no son rumbos
LINEA_155:
	defw LINEA_160,155	;86b2  linea 155
	defb 041h,0efh,0ddh,011h,028h,00ch,0b4h,0d0h,029h,03ah	;86b6  A=USR0(&HD0B4):
	defb 04fh,031h,025h,0efh,0ffh,097h,028h,00ch,004h,0cbh,029h,03ah	;86c0  O1%=PEEK(&HCB04):
	defb 04fh,032h,025h,0efh,0ffh,097h,028h,00ch,005h,0cbh,029h,03ah	;86cc  O2%=PEEK(&HCB05):
	defb 08bh,04fh,031h,025h,0eeh,015h,0dah,089h,00eh,0b4h,000h	;86d8  IF O1%>4 THEN GOTO 180
	defb 0	;86e3

; Los iconos van oeste, norte, sur, este, y las salidas norte, sur, oeste, este: la cuenta los pone en el mismo orden. En
; BASIC una comparacion cierta vale -1. O2% es la salida: 0, no se puede (texto 65)
LINEA_160:
	defw LINEA_165,160	;86e4  linea 160
	defb 04fh,031h,025h,0efh,012h,0f2h,013h,0f3h,028h,04fh,031h,025h,0efh,012h,029h,0f2h,028h,04fh,031h,025h,0efh,014h,029h,0f2h	;86e8  O1%=1-2*(O1%=1)-(O1%=3)-3*(O1%=4):
	defb 014h,0f3h,028h,04fh,031h,025h,0efh,015h,029h,03ah	;8700
	defb 04fh,032h,025h,0efh,0ffh,097h,028h,00ch,009h,0cbh,0f1h,04fh,031h,025h,029h,03ah	;870a  O2%=PEEK(&HCB09+O1%):
	defb 08bh,04fh,032h,025h,0efh,011h,0dah,041h,0efh,0ddh,013h,028h,00fh,041h,029h,03ah	;871a  IF O2%=0 THEN A=USR2(65):
	defb 089h,00eh,096h,000h	;872a  GOTO 150
	defb 0	;872e

; El primer paso de la partida, si es desde uno de los sitios donde se empieza: aparece Wambel (600)
LINEA_165:
	defw LINEA_170,165	;872f  linea 165
	defb 08bh,050h,053h,025h,0dah,050h,053h,025h,0efh,011h,03ah	;8733  IF PS% THEN PS%=0:
	defb 08bh,050h,025h,0efh,00fh,031h,0f7h,050h,025h,0efh,00fh,034h,0f7h,050h,025h,0efh,00fh,037h,0dah,08dh,020h,00eh,058h,002h	;873e  IF P%=49 OR P%=52 OR P%=55 THEN GOSUB  600
	defb 0	;8756

; R% es el ancho del plano: 7, o 2 en los interiores. Norte resta una fila, sur la suma, oeste y este son uno menos y uno
; mas
LINEA_170:
	defw LINEA_180,170	;8757  linea 170
	defb 052h,025h,0efh,013h,0f2h,016h,0f3h,028h,050h,025h,0f0h,00fh,038h,029h,03ah	;875b  R%=2-5*(P%<56):
	defb 050h,025h,0efh,050h,025h,0f1h,028h,04fh,031h,025h,0efh,014h,029h,0f1h,052h,025h,0f3h,028h,04fh,031h,025h,0efh,012h,029h	;876a  P%=P%+(O1%=3)+R%*(O1%=1)-R%*(O1%=2)-(O1%=4):
	defb 0f2h,052h,025h,0f3h,028h,04fh,031h,025h,0efh,013h,029h,0f2h,028h,04fh,031h,025h,0efh,015h,029h,03ah	;8782
	defb 089h,00eh,064h,000h	;8796  GOTO 100
	defb 0	;879a

LINEA_180:
	defw LINEA_190,180	;879b  linea 180
	defb 03ah	;879f  :
	defb 08fh,0e6h	;87a0  '
	defb 0	;87a2

; Con el Hechicero vivo solo da tiempo a una orden: PO% es la localidad donde se dio la anterior. A la segunda, mata
; (2650)
LINEA_190:
	defw LINEA_200,190	;87a3  linea 190
	defb 08bh,048h,045h,025h,0dah,08bh,050h,025h,0efh,00fh,01bh,0dah,08bh,050h,04fh,025h,0efh,050h,025h,0dah,089h,00eh,05ah,00ah	;87a7  IF HE% THEN IF P%=27 THEN IF PO%=P% THEN GOTO 2650
	defb 0	;87bf

LINEA_200:
	defw LINEA_210,200	;87c0  linea 200
	defb 03ah	;87c4  :
	defb 08fh,0e6h	;87c5  '
	defb 0	;87c7

; Apunta donde se ha dado la orden y va a la linea 3500 + 100 x O1%: 4000 mirar, 4100 cassette, 4200 terminar, 4300 coger,
; 4400 consultar, 4500 usar, 4600 situacion, 4700 entrar, 4800 salir y 4900 voz
LINEA_210:
	defw LINEA_300,210	;87c8  linea 210
	defb 050h,04fh,025h,0efh,050h,025h,03ah	;87cc  PO%=P%:
	defb 04ch,025h,0efh,01ch,0ach,00dh,0f1h,00fh,064h,0f3h,04fh,031h,025h,03ah	;87d3  L%=3500+100*O1%:
	defb 08dh,00eh,001h,027h,03ah	;87e1  GOSUB 9985:
	defb 089h,00eh,003h,000h	;87e6  GOTO 3
	defb 0	;87ea

; --------------------------------------------------------------------------
; LOS PERSONAJES. OP% se queda con quien ha hablado, por si se saca la espada (5400).
; --------------------------------------------------------------------------

; Cada uno en su linea, 300 + 100 x OP%
LINEA_300:
	defw LINEA_400,300	;87eb  linea 300
	defb 04fh,050h,025h,0efh,050h,045h,025h,03ah	;87ef  OP%=PE%:
	defb 050h,045h,025h,0efh,011h,03ah	;87f7  PE%=0:
	defb 04ch,025h,0efh,01ch,02ch,001h,0f1h,00fh,064h,0f3h,04fh,050h,025h,03ah	;87fd  L%=300+100*OP%:
	defb 08dh,020h,00eh,001h,027h,03ah	;880b  GOSUB  9985:
	defb 089h,00eh,003h,000h	;8811  GOTO 3
	defb 0	;8815

; Servax, el enano verde (escena 82). Una de cada cinco veces cuenta que la copa sirve contra el Principe Cobra (texto 78)
LINEA_400:
	defw LINEA_410,400	;8816  linea 400
	defb 050h,052h,025h,0efh,012h,03ah	;881a  PR%=1:
	defb 08dh,00eh,0fch,026h,03ah	;8820  GOSUB 9980:
	defb 041h,0efh,0ddh,015h,028h,00fh,052h,029h,03ah	;8825  A=USR4(82):
	defb 052h,025h,0efh,0ffh,085h,028h,0ffh,088h,028h,0f2h,0cbh,029h,0f3h,016h,029h,03ah	;882e  R%=INT(RND(-TIME)*5):
	defb 08bh,052h,025h,0efh,014h,0dah,08dh,00eh,020h,008h,03ah	;883e  IF R%=3 THEN GOSUB 2080:
	defb 041h,0efh,0ddh,013h,028h,00fh,05eh,029h,03ah	;8849  A=USR2(94):
	defb 041h,0efh,0ddh,013h,028h,00fh,04eh,029h	;8852  A=USR2(78)
	defb 0	;885a

LINEA_410:
	defw LINEA_500,410	;885b  linea 410
	defb 089h,00eh,062h,002h	;885f  GOTO 610
	defb 0	;8863

; Sivilix, el enano purpura (escena 83). Una de cada cinco veces dice que el silex vence al Hechicero (79)
LINEA_500:
	defw LINEA_510,500	;8864  linea 500
	defb 050h,052h,025h,0efh,013h,03ah	;8868  PR%=2:
	defb 08dh,00eh,0fch,026h,03ah	;886e  GOSUB 9980:
	defb 041h,0efh,0ddh,015h,028h,00fh,053h,029h,03ah	;8873  A=USR4(83):
	defb 052h,025h,0efh,0ffh,085h,028h,0ffh,088h,028h,0f2h,0cbh,029h,0f3h,016h,029h,03ah	;887c  R%=INT(RND(-TIME)*5):
	defb 08bh,052h,025h,0efh,014h,0dah,08dh,00eh,020h,008h,03ah	;888c  IF R%=3 THEN GOSUB 2080:
	defb 041h,025h,0efh,0ddh,013h,028h,00fh,05fh,029h,03ah	;8897  A%=USR2(95):
	defb 041h,0efh,0ddh,013h,028h,00fh,04fh,029h	;88a1  A=USR2(79)
	defb 0	;88a9

; A% en vez de A en la linea de antes: da lo mismo, no se vuelve a mirar
LINEA_510:
	defw LINEA_600,510	;88aa  linea 510
	defb 089h,00eh,062h,002h	;88ae  GOTO 610
	defb 0	;88b2

; Wambel, senor de las lluvias (escena 78). "Wambel dice:" (96) que el poder del Principe Cobra es inmenso y que la fuerza
; mistica ayudara (100)
LINEA_600:
	defw LINEA_610,600	;88b3  linea 600
	defb 050h,052h,025h,0efh,014h,03ah	;88b7  PR%=3:
	defb 08dh,00eh,0fch,026h,03ah	;88bd  GOSUB 9980:
	defb 041h,0efh,0ddh,015h,028h,00fh,04eh,029h,03ah	;88c2  A=USR4(78):
	defb 041h,0efh,0ddh,013h,028h,00fh,060h,029h,03ah	;88cb  A=USR2(96):
	defb 08dh,00eh,020h,008h,03ah	;88d4  GOSUB 2080:
	defb 041h,0efh,0ddh,013h,028h,00fh,064h,029h	;88d9  A=USR2(100)
	defb 0	;88e1

; Con la voz puesta ya ha pasado bastante tiempo hablando
LINEA_610:
	defw LINEA_620,610	;88e2  linea 610
	defb 08bh,0ffh,097h,028h,00ch,007h,0cbh,029h,0dah,08eh	;88e6  IF PEEK(&HCB07) THEN RETURN
	defb 0	;88f0

; Una pausa para poder leerlo
LINEA_620:
	defw LINEA_700,620	;88f1  linea 620
	defb 08dh,00eh,020h,008h,03ah	;88f5  GOSUB 2080:
	defb 089h,00eh,020h,008h	;88fa  GOTO 2080
	defb 0	;88fe

; Graudler, el filosofo (escena 79). Siete de cada diez veces no dice nada
LINEA_700:
	defw LINEA_710,700	;88ff  linea 700
	defb 050h,052h,025h,0efh,015h,03ah	;8903  PR%=4:
	defb 08dh,00eh,0fch,026h,03ah	;8909  GOSUB 9980:
	defb 041h,0efh,0ddh,015h,028h,00fh,04fh,029h,03ah	;890e  A=USR4(79):
	defb 04dh,025h,0efh,0ffh,085h,028h,0ffh,088h,028h,0f2h,0cbh,029h,0f3h,00fh,00ah,029h,0f1h,012h,03ah	;8917  M%=INT(RND(-TIME)*10)+1:
	defb 08bh,04dh,025h,0eeh,014h,0dah,089h,00eh,06ch,002h	;892a  IF M%>3 THEN GOTO 620
	defb 0	;8934

; Las otras tres: la sorpresa del oeste (80), que no se vaya al norte (81) o que el silex mata al Principe Cobra (82), que
; es mentira
LINEA_710:
	defw LINEA_800,710	;8935  linea 710
	defb 08dh,00eh,020h,008h,03ah	;8939  GOSUB 2080:
	defb 041h,0efh,0ddh,013h,028h,00fh,061h,029h,03ah	;893e  A=USR2(97):
	defb 041h,0efh,0ddh,013h,028h,00fh,04fh,0f1h,04dh,025h,029h,03ah	;8947  A=USR2(79+M%):
	defb 089h,00eh,06ch,002h	;8953  GOTO 620
	defb 0	;8957

; Dragora, la hechicera (escena 81). Con la llave ya no dice nada
LINEA_800:
	defw LINEA_810,800	;8958  linea 800
	defb 050h,052h,025h,0efh,016h,03ah	;895c  PR%=5:
	defb 08dh,00eh,0fch,026h,03ah	;8962  GOSUB 9980:
	defb 041h,0efh,0ddh,015h,028h,00fh,051h,029h,03ah	;8967  A=USR4(81):
	defb 08bh,04ch,04ch,025h,020h,0dah,08eh	;8970  IF LL% THEN RETURN
	defb 0	;8977

; Sin el reloj, lo pide (83)
LINEA_810:
	defw LINEA_820,810	;8978  linea 810
	defb 041h,0efh,0ddh,013h,028h,00fh,062h,029h,03ah	;897c  A=USR2(98):
	defb 08dh,00eh,020h,008h,03ah	;8985  GOSUB 2080:
	defb 08bh,052h,045h,025h,0efh,011h,0dah,041h,0efh,0ddh,013h,028h,00fh,053h,029h,03ah	;898a  IF RE%=0 THEN A=USR2(83):
	defb 08eh	;899a  RETURN
	defb 0	;899b

; Con el reloj da la llave (84). DA%=0: desaparece para siempre
LINEA_820:
	defw LINEA_900,820	;899c  linea 820
	defb 041h,0efh,0ddh,013h,028h,00fh,054h,029h,03ah	;89a0  A=USR2(84):
	defb 08dh,00eh,020h,008h,03ah	;89a9  GOSUB 2080:
	defb 044h,041h,025h,0efh,011h,03ah	;89ae  DA%=0:
	defb 08dh,020h,00eh,0e0h,015h,03ah	;89b4  GOSUB  5600:
	defb 089h,00eh,064h,000h	;89ba  GOTO 100
	defb 0	;89be

; Gurka, el barbaro (escena 80). Sin la llave no hace nada
LINEA_900:
	defw LINEA_910,900	;89bf  linea 900
	defb 050h,052h,025h,0efh,017h,03ah	;89c3  PR%=6:
	defb 08dh,00eh,0fch,026h,03ah	;89c9  GOSUB 9980:
	defb 041h,0efh,0ddh,015h,028h,00fh,050h,029h,03ah	;89ce  A=USR4(80):
	defb 08bh,04ch,04ch,025h,0efh,011h,0dah,020h,08eh	;89d7  IF LL%=0 THEN  RETURN
	defb 0	;89e0

; Con ella, la roba (85): la quita de lo que se lleva (0xD80B) y GU%=2 apunta que la tiene el. H4% es a cual de sus tres
; sitios se va
LINEA_910:
	defw LINEA_920,910	;89e1  linea 910
	defb 047h,055h,025h,0efh,013h,03ah	;89e5  GU%=2:
	defb 04ch,04ch,025h,0efh,011h,03ah	;89eb  LL%=0:
	defb 041h,0efh,0ddh,013h,028h,00fh,055h,029h,03ah	;89f1  A=USR2(85):
	defb 041h,0efh,0ddh,011h,028h,00ch,00bh,0d8h,029h,03ah	;89fa  A=USR0(&HD80B):
	defb 052h,025h,0efh,0f2h,028h,0ffh,097h,028h,00ch,0cfh,0cbh,029h,0efh,00fh,039h,029h,0f2h,013h,0f3h,028h,0ffh,097h,028h,00ch	;8a04  R%=-(PEEK(&HCBCF)=57)-2*(PEEK(&HCBCF)=64):
	defb 0cfh,0cbh,029h,0efh,00fh,040h,029h,03ah	;8a1c
	defb 048h,034h,025h,0efh,013h,0f2h,052h,025h	;8a24  H4%=2-R%
	defb 0	;8a2c

; 16, 57 o 64
LINEA_920:
	defw LINEA_2000,920	;8a2d  linea 920
	defb 08dh,00eh,020h,008h,03ah	;8a31  GOSUB 2080:
	defb 098h,00ch,0cfh,0cbh,02ch,00fh,010h,0f2h,00fh,029h,0f3h,028h,048h,034h,025h,0f0h,0eeh,011h,029h,0f2h,018h,0f3h,028h,048h	;8a36  POKE &HCBCF,16-41*(H4%<>0)-7*(H4%=2):
	defb 034h,025h,0efh,013h,029h,03ah	;8a4e
	defb 089h,00eh,064h,000h	;8a54  GOTO 100
	defb 0	;8a58

; --------------------------------------------------------------------------
; LAS DESCRIPCIONES. Una linea por localidad (2000 + P%) que deja en M% el numero de su texto. Muchas saltan a otra que
; dice lo mismo; las que solo llevan un apostrofo son localidades a las que no se llega o que no se describen aqui.
; --------------------------------------------------------------------------

; 0: una caverna en los subterraneos
LINEA_2000:
	defw LINEA_2001,2000	;8a59  linea 2000
	defb 04dh,025h,0efh,011h,03ah	;8a5d  M%=0:
	defb 08eh	;8a62  RETURN
	defb 0	;8a63

LINEA_2001:
	defw LINEA_2002,2001	;8a64  linea 2001
	defb 03ah	;8a68  :
	defb 08fh,0e6h	;8a69  '
	defb 0	;8a6b

; 1: un corredor del laberinto
LINEA_2002:
	defw LINEA_2003,2002	;8a6c  linea 2002
	defb 04dh,025h,0efh,012h,03ah	;8a70  M%=1:
	defb 08eh	;8a75  RETURN
	defb 0	;8a76

; 3: el Arca de la Cobra (texto 2)
LINEA_2003:
	defw LINEA_2004,2003	;8a77  linea 2003
	defb 04dh,025h,0efh,013h,03ah	;8a7b  M%=2:
	defb 08eh	;8a80  RETURN
	defb 0	;8a81

; 4: el pozo de lodo (texto 5)
LINEA_2004:
	defw LINEA_2005,2004	;8a82  linea 2004
	defb 04dh,025h,0efh,016h,03ah	;8a86  M%=5:
	defb 08eh	;8a8b  RETURN
	defb 0	;8a8c

LINEA_2005:
	defw LINEA_2006,2005	;8a8d  linea 2005
	defb 089h,00eh,0d2h,007h	;8a91  GOTO 2002
	defb 0	;8a95

; 6: el Principe Cobra, vivo (texto 3, y luego la escena 75) o muerto (4). V% lleva la escena en los bits de abajo y si
; hay que pintarla en el 7
LINEA_2006:
	defw LINEA_2007,2006	;8a96  linea 2006
	defb 04dh,025h,0efh,012h,03ah	;8a9a  M%=1:
	defb 057h,025h,0efh,015h,0f2h,043h,042h,025h,03ah	;8a9f  W%=4-CB%:
	defb 056h,025h,0efh,00fh,080h,0f3h,043h,042h,025h,0f1h,00fh,04bh,03ah	;8aa8  V%=128*CB%+75:
	defb 089h,00eh,05ah,014h	;8ab5  GOTO 5210
	defb 0	;8ab9

LINEA_2007:
	defw LINEA_2008,2007	;8aba  linea 2007
	defb 089h,00eh,0d2h,007h	;8abe  GOTO 2002
	defb 0	;8ac2

; 8: el pozo
LINEA_2008:
	defw LINEA_2009,2008	;8ac3  linea 2008
	defb 089h,00eh,0d4h,007h	;8ac7  GOTO 2004
	defb 0	;8acb

LINEA_2009:
	defw LINEA_2010,2009	;8acc  linea 2009
	defb 089h,00eh,0d2h,007h	;8ad0  GOTO 2002
	defb 0	;8ad4

; 10: la puerta del Templo Cobra, con el dragon vivo (6) o muerto (7) y la escena 76
LINEA_2010:
	defw LINEA_2011,2010	;8ad5  linea 2010
	defb 04dh,025h,0efh,018h,0f2h,044h,052h,025h,03ah	;8ad9  M%=7-DR%:
	defb 056h,025h,0efh,00fh,080h,0f3h,044h,052h,025h,0f1h,00fh,04ch,03ah	;8ae2  V%=128*DR%+76:
	defb 089h,00eh,096h,014h	;8aef  GOTO 5270
	defb 0	;8af3

; 11: el pozo
LINEA_2011:
	defw LINEA_2012,2011	;8af4  linea 2011
	defb 089h,00eh,0d4h,007h	;8af8  GOTO 2004
	defb 0	;8afc

LINEA_2012:
	defw LINEA_2013,2012	;8afd  linea 2012
	defb 089h,00eh,0d2h,007h	;8b01  GOTO 2002
	defb 0	;8b05

LINEA_2013:
	defw LINEA_2014,2013	;8b06  linea 2013
	defb 03ah	;8b0a  :
	defb 08fh,0e6h	;8b0b  '
	defb 0	;8b0d

LINEA_2014:
	defw LINEA_2015,2014	;8b0e  linea 2014
	defb 089h,00eh,0d0h,007h	;8b12  GOTO 2000
	defb 0	;8b16

LINEA_2015:
	defw LINEA_2016,2015	;8b17  linea 2015
	defb 03ah	;8b1b  :
	defb 08fh,0e6h	;8b1c  '
	defb 0	;8b1e

LINEA_2016:
	defw LINEA_2017,2016	;8b1f  linea 2016
	defb 089h,00eh,0d2h,007h	;8b23  GOTO 2002
	defb 0	;8b27

; 17: el Castillo de Glouster, por fuera (texto 8)
LINEA_2017:
	defw LINEA_2018,2017	;8b28  linea 2017
	defb 04dh,025h,0efh,019h,03ah	;8b2c  M%=8:
	defb 08eh	;8b31  RETURN
	defb 0	;8b32

LINEA_2018:
	defw LINEA_2019,2018	;8b33  linea 2018
	defb 089h,00eh,0d0h,007h	;8b37  GOTO 2000
	defb 0	;8b3b

LINEA_2019:
	defw LINEA_2020,2019	;8b3c  linea 2019
	defb 089h,00eh,0d2h,007h	;8b40  GOTO 2002
	defb 0	;8b44

; 20: el Templo Magico, por fuera (texto 9)
LINEA_2020:
	defw LINEA_2021,2020	;8b45  linea 2020
	defb 04dh,025h,0efh,01ah,03ah	;8b49  M%=9:
	defb 08eh	;8b4e  RETURN
	defb 0	;8b4f

LINEA_2021:
	defw LINEA_2022,2021	;8b50  linea 2021
	defb 03ah	;8b54  :
	defb 08fh,0e6h	;8b55  '
	defb 0	;8b57

LINEA_2022:
	defw LINEA_2023,2022	;8b58  linea 2022
	defb 03ah	;8b5c  :
	defb 08fh,0e6h	;8b5d  '
	defb 0	;8b5f

LINEA_2023:
	defw LINEA_2024,2023	;8b60  linea 2023
	defb 03ah	;8b64  :
	defb 08fh,0e6h	;8b65  '
	defb 0	;8b67

LINEA_2024:
	defw LINEA_2025,2024	;8b68  linea 2024
	defb 03ah	;8b6c  :
	defb 08fh,0e6h	;8b6d  '
	defb 0	;8b6f

LINEA_2025:
	defw LINEA_2026,2025	;8b70  linea 2025
	defb 03ah	;8b74  :
	defb 08fh,0e6h	;8b75  '
	defb 0	;8b77

LINEA_2026:
	defw LINEA_2027,2026	;8b78  linea 2026
	defb 089h,00eh,0d2h,007h	;8b7c  GOTO 2002
	defb 0	;8b80

; 27: el Hechicero, vivo (10) o muerto (11), y la escena 77
LINEA_2027:
	defw LINEA_2028,2027	;8b81  linea 2027
	defb 04dh,025h,0efh,011h,03ah	;8b85  M%=0:
	defb 057h,025h,0efh,00fh,00bh,0f2h,048h,045h,025h,03ah	;8b8a  W%=11-HE%:
	defb 056h,025h,0efh,00fh,080h,0f3h,048h,045h,025h,0f1h,00fh,04dh,03ah	;8b94  V%=128*HE%+77:
	defb 089h,00eh,05ah,014h	;8ba1  GOTO 5210
	defb 0	;8ba5

; 28: el mar (12). Tambien en 30, 32, 34, 47 y 50
LINEA_2028:
	defw LINEA_2029,2028	;8ba6  linea 2028
	defb 04dh,025h,0efh,00fh,00ch,03ah	;8baa  M%=12:
	defb 08eh	;8bb0  RETURN
	defb 0	;8bb1

; 29: el mar con temporal (13). Tambien en 31, 43 y 54
LINEA_2029:
	defw LINEA_2030,2029	;8bb2  linea 2029
	defb 04dh,025h,0efh,00fh,00dh,03ah	;8bb6  M%=13:
	defb 08eh	;8bbc  RETURN
	defb 0	;8bbd

LINEA_2030:
	defw LINEA_2031,2030	;8bbe  linea 2030
	defb 089h,00eh,0ech,007h	;8bc2  GOTO 2028
	defb 0	;8bc6

LINEA_2031:
	defw LINEA_2032,2031	;8bc7  linea 2031
	defb 089h,00eh,0edh,007h	;8bcb  GOTO 2029
	defb 0	;8bcf

LINEA_2032:
	defw LINEA_2033,2032	;8bd0  linea 2032
	defb 089h,00eh,0ech,007h	;8bd4  GOTO 2028
	defb 0	;8bd8

; 33: te hundes (14)
LINEA_2033:
	defw LINEA_2034,2033	;8bd9  linea 2033
	defb 04dh,025h,0efh,00fh,00eh,03ah	;8bdd  M%=14:
	defb 08eh	;8be3  RETURN
	defb 0	;8be4

LINEA_2034:
	defw LINEA_2035,2034	;8be5  linea 2034
	defb 089h,00eh,0edh,007h	;8be9  GOTO 2029
	defb 0	;8bed

; 35: amanece en la cordillera (15)
LINEA_2035:
	defw LINEA_2036,2035	;8bee  linea 2035
	defb 04dh,025h,0efh,00fh,00fh,03ah	;8bf2  M%=15:
	defb 08eh	;8bf8  RETURN
	defb 0	;8bf9

; 36: de dia (16)
LINEA_2036:
	defw LINEA_2037,2036	;8bfa  linea 2036
	defb 04dh,025h,0efh,00fh,010h,03ah	;8bfe  M%=16:
	defb 08eh	;8c04  RETURN
	defb 0	;8c05

; 37: de noche (17)
LINEA_2037:
	defw LINEA_2038,2037	;8c06  linea 2037
	defb 04dh,025h,0efh,00fh,011h,03ah	;8c0a  M%=17:
	defb 08eh	;8c10  RETURN
	defb 0	;8c11

; 38: la orilla del mar (18), donde esta la balsa
LINEA_2038:
	defw LINEA_2039,2038	;8c12  linea 2038
	defb 04dh,025h,0efh,00fh,012h,03ah	;8c16  M%=18:
	defb 08eh	;8c1c  RETURN
	defb 0	;8c1d

LINEA_2039:
	defw LINEA_2040,2039	;8c1e  linea 2039
	defb 089h,00eh,0f5h,007h	;8c22  GOTO 2037
	defb 0	;8c26

LINEA_2040:
	defw LINEA_2041,2040	;8c27  linea 2040
	defb 089h,00eh,0f4h,007h	;8c2b  GOTO 2036
	defb 0	;8c2f

; 41: el desierto de Niobia (19)
LINEA_2041:
	defw LINEA_2042,2041	;8c30  linea 2041
	defb 04dh,025h,0efh,00fh,013h,03ah	;8c34  M%=19:
	defb 08eh	;8c3a  RETURN
	defb 0	;8c3b

LINEA_2042:
	defw LINEA_2043,2042	;8c3c  linea 2042
	defb 089h,00eh,0f3h,007h	;8c40  GOTO 2035
	defb 0	;8c44

LINEA_2043:
	defw LINEA_2044,2043	;8c45  linea 2043
	defb 089h,00eh,0edh,007h	;8c49  GOTO 2029
	defb 0	;8c4d

LINEA_2044:
	defw LINEA_2045,2044	;8c4e  linea 2044
	defb 089h,00eh,0f3h,007h	;8c52  GOTO 2035
	defb 0	;8c56

LINEA_2045:
	defw LINEA_2046,2045	;8c57  linea 2045
	defb 089h,00eh,0f4h,007h	;8c5b  GOTO 2036
	defb 0	;8c5f

LINEA_2046:
	defw LINEA_2047,2046	;8c60  linea 2046
	defb 089h,00eh,0f9h,007h	;8c64  GOTO 2041
	defb 0	;8c68

LINEA_2047:
	defw LINEA_2048,2047	;8c69  linea 2047
	defb 089h,00eh,0ech,007h	;8c6d  GOTO 2028
	defb 0	;8c71

LINEA_2048:
	defw LINEA_2049,2048	;8c72  linea 2048
	defb 089h,00eh,0f9h,007h	;8c76  GOTO 2041
	defb 0	;8c7a

; 49: Hyrga, en el Himalaya (20). Aqui se puede empezar
LINEA_2049:
	defw LINEA_2050,2049	;8c7b  linea 2049
	defb 04dh,025h,0efh,00fh,014h,03ah	;8c7f  M%=20:
	defb 08eh	;8c85  RETURN
	defb 0	;8c86

; 50: el mar
LINEA_2050:
	defw LINEA_2051,2050	;8c87  linea 2050
	defb 089h,00eh,0ech,007h	;8c8b  GOTO 2028
	defb 0	;8c8f

; 51: te hundes
LINEA_2051:
	defw LINEA_2052,2051	;8c90  linea 2051
	defb 089h,00eh,0f1h,007h	;8c94  GOTO 2033
	defb 0	;8c98

; 52: la ciudad de Greystone (21). Aqui se puede empezar
LINEA_2052:
	defw LINEA_2053,2052	;8c99  linea 2052
	defb 04dh,025h,0efh,00fh,015h,03ah	;8c9d  M%=21:
	defb 08eh	;8ca3  RETURN
	defb 0	;8ca4

LINEA_2053:
	defw LINEA_2054,2053	;8ca5  linea 2053
	defb 089h,00eh,0f9h,007h	;8ca9  GOTO 2041
	defb 0	;8cad

LINEA_2054:
	defw LINEA_2055,2054	;8cae  linea 2054
	defb 089h,00eh,0edh,007h	;8cb2  GOTO 2029
	defb 0	;8cb6

; 55: Vendha, en el desierto (22). Aqui se puede empezar
LINEA_2055:
	defw LINEA_2056,2055	;8cb7  linea 2055
	defb 04dh,025h,0efh,00fh,016h,03ah	;8cbb  M%=22:
	defb 08eh	;8cc1  RETURN
	defb 0	;8cc2

; 56: dentro del Templo Magico (23)
LINEA_2056:
	defw LINEA_2057,2056	;8cc3  linea 2056
	defb 04dh,025h,0efh,00fh,017h,03ah	;8cc7  M%=23:
	defb 08eh	;8ccd  RETURN
	defb 0	;8cce

LINEA_2057:
	defw LINEA_2058,2057	;8ccf  linea 2057
	defb 03ah	;8cd3  :
	defb 08fh,0e6h	;8cd4  '
	defb 0	;8cd6

LINEA_2058:
	defw LINEA_2059,2058	;8cd7  linea 2058
	defb 03ah	;8cdb  :
	defb 08fh,0e6h	;8cdc  '
	defb 0	;8cde

LINEA_2059:
	defw LINEA_2060,2059	;8cdf  linea 2059
	defb 03ah	;8ce3  :
	defb 08fh,0e6h	;8ce4  '
	defb 0	;8ce6

; 60: un corredor
LINEA_2060:
	defw LINEA_2061,2060	;8ce7  linea 2060
	defb 089h,00eh,0d2h,007h	;8ceb  GOTO 2002
	defb 0	;8cef

; 61: una caverna
LINEA_2061:
	defw LINEA_2062,2061	;8cf0  linea 2061
	defb 089h,00eh,0d0h,007h	;8cf4  GOTO 2000
	defb 0	;8cf8

; 62: dentro del Castillo de Glouster (24)
LINEA_2062:
	defw LINEA_2063,2062	;8cf9  linea 2062
	defb 04dh,025h,0efh,00fh,018h,03ah	;8cfd  M%=24:
	defb 08eh	;8d03  RETURN
	defb 0	;8d04

LINEA_2063:
	defw LINEA_2064,2063	;8d05  linea 2063
	defb 03ah	;8d09  :
	defb 08fh,0e6h	;8d0a  '
	defb 0	;8d0c

LINEA_2064:
	defw LINEA_2065,2064	;8d0d  linea 2064
	defb 03ah	;8d11  :
	defb 08fh,0e6h	;8d12  '
	defb 0	;8d14

LINEA_2065:
	defw LINEA_2066,2065	;8d15  linea 2065
	defb 089h,00eh,0d2h,007h	;8d19  GOTO 2002
	defb 0	;8d1d

; 66: el dragon del castillo, vivo (25) o muerto (26), con la escena 76
LINEA_2066:
	defw LINEA_2067,2066	;8d1e  linea 2066
	defb 04dh,025h,0efh,011h,03ah	;8d22  M%=0:
	defb 057h,025h,0efh,00fh,01ah,0f2h,044h,032h,025h,03ah	;8d27  W%=26-D2%:
	defb 056h,025h,0efh,00fh,080h,0f3h,044h,032h,025h,0f1h,00fh,04ch,03ah	;8d31  V%=128*D2%+76:
	defb 089h,00eh,05ah,014h	;8d3e  GOTO 5210
	defb 0	;8d42

; 67: el pozo
LINEA_2067:
	defw LINEA_2080,2067	;8d43  linea 2067
	defb 089h,00eh,0d4h,007h	;8d47  GOTO 2004
	defb 0	;8d4b

; La pausa: 200 vueltas
LINEA_2080:
	defw LINEA_2100,2080	;8d4c  linea 2080
	defb 082h,05ah,0efh,011h,0d9h,00fh,0c7h,03ah	;8d50  FOR Z=0 TO 199:
	defb 083h,05ah,03ah	;8d58  NEXT Z:
	defb 08eh	;8d5b  RETURN
	defb 0	;8d5c

; --------------------------------------------------------------------------
; LO QUE PASA AL LLEGAR: linea 2100 + 20 x P%. Las que no dicen nada caen, linea a linea, en la primera que hace algo.
; --------------------------------------------------------------------------

; 0 (y 1): nada, sigue hasta la 2140
LINEA_2100:
	defw LINEA_2120,2100	;8d5d  linea 2100
	defb 03ah	;8d61  :
	defb 08fh,0e6h	;8d62  '
	defb 0	;8d64

LINEA_2120:
	defw LINEA_2140,2120	;8d65  linea 2120
	defb 03ah	;8d69  :
	defb 08fh,0e6h	;8d6a  '
	defb 0	;8d6c

; 2: a esperar la orden
LINEA_2140:
	defw LINEA_2160,2140	;8d6d  linea 2140
	defb 089h,00eh,096h,000h	;8d71  GOTO 150
	defb 0	;8d75

; 3: el Arca. Se acabo, bien
LINEA_2160:
	defw LINEA_2180,2160	;8d76  linea 2160
	defb 089h,00eh,028h,023h	;8d7a  GOTO 9000
	defb 0	;8d7e

; 4: el pozo de lodo (0xD538) y fin
LINEA_2180:
	defw LINEA_2200,2180	;8d7f  linea 2180
	defb 041h,0efh,0ddh,011h,028h,00ch,038h,0d5h,029h,03ah	;8d83  A=USR0(&HD538):
	defb 089h,00eh,028h,023h	;8d8d  GOTO 9000
	defb 0	;8d91

; 5: nada
LINEA_2200:
	defw LINEA_2220,2200	;8d92  linea 2200
	defb 089h,00eh,096h,000h	;8d96  GOTO 150
	defb 0	;8d9a

; 6: con el Principe Cobra muerto no pasa nada
LINEA_2220:
	defw LINEA_2225,2220	;8d9b  linea 2220
	defb 08bh,043h,042h,025h,0efh,011h,0dah,089h,00eh,096h,000h	;8d9f  IF CB%=0 THEN GOTO 150
	defb 0	;8daa

; Vivo y sin la copa: tira al pozo (texto 54)
LINEA_2225:
	defw LINEA_2230,2225	;8dab  linea 2225
	defb 08bh,043h,04fh,025h,0efh,011h,0dah,041h,0efh,0ddh,013h,028h,00fh,036h,029h,03ah	;8daf  IF CO%=0 THEN A=USR2(54):
	defb 08dh,00eh,020h,008h,03ah	;8dbf  GOSUB 2080:
	defb 08dh,00eh,020h,008h,03ah	;8dc4  GOSUB 2080:
	defb 089h,00eh,084h,008h	;8dc9  GOTO 2180
	defb 0	;8dcd

; Con la copa: se la quita, se la bebe y cae muerto (55). La copa no se borra de lo que se lleva
LINEA_2230:
	defw LINEA_2240,2230	;8dce  linea 2230
	defb 043h,042h,025h,0efh,011h,03ah	;8dd2  CB%=0:
	defb 08dh,00eh,020h,008h,03ah	;8dd8  GOSUB 2080:
	defb 041h,0efh,0ddh,013h,028h,00fh,037h,029h,03ah	;8ddd  A=USR2(55):
	defb 08dh,00eh,020h,008h,03ah	;8de6  GOSUB 2080:
	defb 089h,00eh,064h,000h	;8deb  GOTO 100
	defb 0	;8def

; 7: nada
LINEA_2240:
	defw LINEA_2260,2240	;8df0  linea 2240
	defb 089h,00eh,096h,000h	;8df4  GOTO 150
	defb 0	;8df8

; 8: el pozo
LINEA_2260:
	defw LINEA_2280,2260	;8df9  linea 2260
	defb 089h,00eh,084h,008h	;8dfd  GOTO 2180
	defb 0	;8e01

; 9: nada
LINEA_2280:
	defw LINEA_2300,2280	;8e02  linea 2280
	defb 089h,00eh,096h,000h	;8e06  GOTO 150
	defb 0	;8e0a

; 10: el dragon del templo no ataca si esta muerto o si se lleva la espada
LINEA_2300:
	defw LINEA_2310,2300	;8e0b  linea 2300
	defb 08bh,044h,052h,025h,0efh,011h,020h,0f7h,020h,045h,053h,025h,0dah,089h,00eh,096h,000h	;8e0f  IF DR%=0 OR  ES% THEN GOTO 150
	defb 0	;8e20

; Sin ella, mata (texto 53)
LINEA_2310:
	defw LINEA_2320,2310	;8e21  linea 2310
	defb 041h,0efh,0ddh,013h,028h,00fh,035h,029h,03ah	;8e25  A=USR2(53):
	defb 089h,00eh,028h,023h	;8e2e  GOTO 9000
	defb 0	;8e32

; 11: el pozo
LINEA_2320:
	defw LINEA_2340,2320	;8e33  linea 2320
	defb 089h,00eh,084h,008h	;8e37  GOTO 2180
	defb 0	;8e3b

; 12 a 25: nada
LINEA_2340:
	defw LINEA_2360,2340	;8e3c  linea 2340
	defb 03ah	;8e40  :
	defb 08fh,0e6h	;8e41  '
	defb 0	;8e43

LINEA_2360:
	defw LINEA_2380,2360	;8e44  linea 2360
	defb 03ah	;8e48  :
	defb 08fh,0e6h	;8e49  '
	defb 0	;8e4b

LINEA_2380:
	defw LINEA_2400,2380	;8e4c  linea 2380
	defb 03ah	;8e50  :
	defb 08fh,0e6h	;8e51  '
	defb 0	;8e53

LINEA_2400:
	defw LINEA_2420,2400	;8e54  linea 2400
	defb 03ah	;8e58  :
	defb 08fh,0e6h	;8e59  '
	defb 0	;8e5b

LINEA_2420:
	defw LINEA_2440,2420	;8e5c  linea 2420
	defb 03ah	;8e60  :
	defb 08fh,0e6h	;8e61  '
	defb 0	;8e63

LINEA_2440:
	defw LINEA_2460,2440	;8e64  linea 2440
	defb 03ah	;8e68  :
	defb 08fh,0e6h	;8e69  '
	defb 0	;8e6b

LINEA_2460:
	defw LINEA_2480,2460	;8e6c  linea 2460
	defb 03ah	;8e70  :
	defb 08fh,0e6h	;8e71  '
	defb 0	;8e73

LINEA_2480:
	defw LINEA_2500,2480	;8e74  linea 2480
	defb 03ah	;8e78  :
	defb 08fh,0e6h	;8e79  '
	defb 0	;8e7b

LINEA_2500:
	defw LINEA_2520,2500	;8e7c  linea 2500
	defb 03ah	;8e80  :
	defb 08fh,0e6h	;8e81  '
	defb 0	;8e83

LINEA_2520:
	defw LINEA_2540,2520	;8e84  linea 2520
	defb 03ah	;8e88  :
	defb 08fh,0e6h	;8e89  '
	defb 0	;8e8b

LINEA_2540:
	defw LINEA_2560,2540	;8e8c  linea 2540
	defb 03ah	;8e90  :
	defb 08fh,0e6h	;8e91  '
	defb 0	;8e93

LINEA_2560:
	defw LINEA_2580,2560	;8e94  linea 2560
	defb 03ah	;8e98  :
	defb 08fh,0e6h	;8e99  '
	defb 0	;8e9b

LINEA_2580:
	defw LINEA_2600,2580	;8e9c  linea 2580
	defb 03ah	;8ea0  :
	defb 08fh,0e6h	;8ea1  '
	defb 0	;8ea3

LINEA_2600:
	defw LINEA_2620,2600	;8ea4  linea 2600
	defb 03ah	;8ea8  :
	defb 08fh,0e6h	;8ea9  '
	defb 0	;8eab

LINEA_2620:
	defw LINEA_2640,2620	;8eac  linea 2620
	defb 089h,00eh,096h,000h	;8eb0  GOTO 150
	defb 0	;8eb4

; 27: el Hechicero no ataca al llegar si esta muerto o si se lleva el silex
LINEA_2640:
	defw LINEA_2650,2640	;8eb5  linea 2640
	defb 08bh,048h,045h,025h,0efh,011h,0f7h,053h,049h,025h,0dah,089h,00eh,096h,000h	;8eb9  IF HE%=0 OR SI% THEN GOTO 150
	defb 0	;8ec8

; Mata (texto 27)
LINEA_2650:
	defw LINEA_2660,2650	;8ec9  linea 2650
	defb 041h,0efh,0ddh,013h,028h,00fh,01bh,029h,03ah	;8ecd  A=USR2(27):
	defb 089h,00eh,028h,023h	;8ed6  GOTO 9000
	defb 0	;8eda

; 28: en el mar sin la balsa, te ahogas (52)
LINEA_2660:
	defw LINEA_2670,2660	;8edb  linea 2660
	defb 08bh,042h,041h,025h,0efh,011h,0dah,08dh,00eh,020h,008h,03ah	;8edf  IF BA%=0 THEN GOSUB 2080:
	defb 041h,0efh,0ddh,013h,028h,00fh,034h,029h,03ah	;8eeb  A=USR2(52):
	defb 089h,00eh,028h,023h	;8ef4  GOTO 9000
	defb 0	;8ef8

LINEA_2670:
	defw LINEA_2680,2670	;8ef9  linea 2670
	defb 089h,00eh,096h,000h	;8efd  GOTO 150
	defb 0	;8f01

LINEA_2680:
	defw LINEA_2700,2680	;8f02  linea 2680
	defb 03ah	;8f06  :
	defb 08fh,0e6h	;8f07  '
	defb 0	;8f09

LINEA_2700:
	defw LINEA_2720,2700	;8f0a  linea 2700
	defb 03ah	;8f0e  :
	defb 08fh,0e6h	;8f0f  '
	defb 0	;8f11

LINEA_2720:
	defw LINEA_2740,2720	;8f12  linea 2720
	defb 03ah	;8f16  :
	defb 08fh,0e6h	;8f17  '
	defb 0	;8f19

; 32: el mar
LINEA_2740:
	defw LINEA_2760,2740	;8f1a  linea 2740
	defb 089h,00eh,064h,00ah	;8f1e  GOTO 2660
	defb 0	;8f22

; 33: te hundes siempre, con balsa o sin ella
LINEA_2760:
	defw LINEA_2780,2760	;8f23  linea 2760
	defb 089h,00eh,028h,023h	;8f27  GOTO 9000
	defb 0	;8f2b

; 34: el mar
LINEA_2780:
	defw LINEA_2800,2780	;8f2c  linea 2780
	defb 089h,00eh,064h,00ah	;8f30  GOTO 2660
	defb 0	;8f34

LINEA_2800:
	defw LINEA_2820,2800	;8f35  linea 2800
	defb 03ah	;8f39  :
	defb 08fh,0e6h	;8f3a  '
	defb 0	;8f3c

LINEA_2820:
	defw LINEA_2840,2820	;8f3d  linea 2820
	defb 03ah	;8f41  :
	defb 08fh,0e6h	;8f42  '
	defb 0	;8f44

LINEA_2840:
	defw LINEA_2860,2840	;8f45  linea 2840
	defb 03ah	;8f49  :
	defb 08fh,0e6h	;8f4a  '
	defb 0	;8f4c

LINEA_2860:
	defw LINEA_2880,2860	;8f4d  linea 2860
	defb 03ah	;8f51  :
	defb 08fh,0e6h	;8f52  '
	defb 0	;8f54

LINEA_2880:
	defw LINEA_2900,2880	;8f55  linea 2880
	defb 03ah	;8f59  :
	defb 08fh,0e6h	;8f5a  '
	defb 0	;8f5c

LINEA_2900:
	defw LINEA_2920,2900	;8f5d  linea 2900
	defb 03ah	;8f61  :
	defb 08fh,0e6h	;8f62  '
	defb 0	;8f64

LINEA_2920:
	defw LINEA_2940,2920	;8f65  linea 2920
	defb 03ah	;8f69  :
	defb 08fh,0e6h	;8f6a  '
	defb 0	;8f6c

LINEA_2940:
	defw LINEA_2960,2940	;8f6d  linea 2940
	defb 089h,00eh,096h,000h	;8f71  GOTO 150
	defb 0	;8f75

; 43: el mar
LINEA_2960:
	defw LINEA_2980,2960	;8f76  linea 2960
	defb 089h,00eh,064h,00ah	;8f7a  GOTO 2660
	defb 0	;8f7e

LINEA_2980:
	defw LINEA_3000,2980	;8f7f  linea 2980
	defb 03ah	;8f83  :
	defb 08fh,0e6h	;8f84  '
	defb 0	;8f86

LINEA_3000:
	defw LINEA_3020,3000	;8f87  linea 3000
	defb 03ah	;8f8b  :
	defb 08fh,0e6h	;8f8c  '
	defb 0	;8f8e

LINEA_3020:
	defw LINEA_3040,3020	;8f8f  linea 3020
	defb 089h,00eh,096h,000h	;8f93  GOTO 150
	defb 0	;8f97

; 47: el mar
LINEA_3040:
	defw LINEA_3060,3040	;8f98  linea 3040
	defb 089h,00eh,064h,00ah	;8f9c  GOTO 2660
	defb 0	;8fa0

LINEA_3060:
	defw LINEA_3080,3060	;8fa1  linea 3060
	defb 03ah	;8fa5  :
	defb 08fh,0e6h	;8fa6  '
	defb 0	;8fa8

LINEA_3080:
	defw LINEA_3100,3080	;8fa9  linea 3080
	defb 089h,00eh,096h,000h	;8fad  GOTO 150
	defb 0	;8fb1

; 50: el mar
LINEA_3100:
	defw LINEA_3120,3100	;8fb2  linea 3100
	defb 089h,00eh,064h,00ah	;8fb6  GOTO 2660
	defb 0	;8fba

; 51: te hundes, como en la 33
LINEA_3120:
	defw LINEA_3140,3120	;8fbb  linea 3120
	defb 089h,00eh,0c8h,00ah	;8fbf  GOTO 2760
	defb 0	;8fc3

LINEA_3140:
	defw LINEA_3160,3140	;8fc4  linea 3140
	defb 03ah	;8fc8  :
	defb 08fh,0e6h	;8fc9  '
	defb 0	;8fcb

LINEA_3160:
	defw LINEA_3180,3160	;8fcc  linea 3160
	defb 089h,00eh,096h,000h	;8fd0  GOTO 150
	defb 0	;8fd4

; 54: el mar
LINEA_3180:
	defw LINEA_3200,3180	;8fd5  linea 3180
	defb 089h,00eh,064h,00ah	;8fd9  GOTO 2660
	defb 0	;8fdd

LINEA_3200:
	defw LINEA_3220,3200	;8fde  linea 3200
	defb 03ah	;8fe2  :
	defb 08fh,0e6h	;8fe3  '
	defb 0	;8fe5

LINEA_3220:
	defw LINEA_3240,3220	;8fe6  linea 3220
	defb 03ah	;8fea  :
	defb 08fh,0e6h	;8feb  '
	defb 0	;8fed

LINEA_3240:
	defw LINEA_3260,3240	;8fee  linea 3240
	defb 03ah	;8ff2  :
	defb 08fh,0e6h	;8ff3  '
	defb 0	;8ff5

LINEA_3260:
	defw LINEA_3280,3260	;8ff6  linea 3260
	defb 03ah	;8ffa  :
	defb 08fh,0e6h	;8ffb  '
	defb 0	;8ffd

LINEA_3280:
	defw LINEA_3300,3280	;8ffe  linea 3280
	defb 03ah	;9002  :
	defb 08fh,0e6h	;9003  '
	defb 0	;9005

LINEA_3300:
	defw LINEA_3320,3300	;9006  linea 3300
	defb 03ah	;900a  :
	defb 08fh,0e6h	;900b  '
	defb 0	;900d

LINEA_3320:
	defw LINEA_3340,3320	;900e  linea 3320
	defb 03ah	;9012  :
	defb 08fh,0e6h	;9013  '
	defb 0	;9015

LINEA_3340:
	defw LINEA_3360,3340	;9016  linea 3340
	defb 03ah	;901a  :
	defb 08fh,0e6h	;901b  '
	defb 0	;901d

LINEA_3360:
	defw LINEA_3380,3360	;901e  linea 3360
	defb 03ah	;9022  :
	defb 08fh,0e6h	;9023  '
	defb 0	;9025

LINEA_3380:
	defw LINEA_3400,3380	;9026  linea 3380
	defb 03ah	;902a  :
	defb 08fh,0e6h	;902b  '
	defb 0	;902d

LINEA_3400:
	defw LINEA_3420,3400	;902e  linea 3400
	defb 089h,00eh,096h,000h	;9032  GOTO 150
	defb 0	;9036

; 66: el dragon del castillo, igual que el otro
LINEA_3420:
	defw LINEA_3430,3420	;9037  linea 3420
	defb 08bh,044h,032h,025h,0efh,011h,020h,0f7h,020h,045h,053h,025h,0dah,089h,00eh,096h,000h	;903b  IF D2%=0 OR  ES% THEN GOTO 150
	defb 0	;904c

LINEA_3430:
	defw LINEA_3440,3430	;904d  linea 3430
	defb 089h,00eh,006h,009h	;9051  GOTO 2310
	defb 0	;9055

; 67: el pozo
LINEA_3440:
	defw LINEA_4000,3440	;9056  linea 3440
	defb 089h,00eh,084h,008h	;905a  GOTO 2180
	defb 0	;905e

; --------------------------------------------------------------------------
; ICONO 5, LA LUPA: mirar
; --------------------------------------------------------------------------

; O2% = 0: han pulsado dos veces
LINEA_4000:
	defw LINEA_4010,4000	;905f  linea 4000
	defb 08bh,04fh,032h,025h,0efh,011h,0dah,089h,00eh,0d2h,00fh	;9063  IF O2%=0 THEN GOTO 4050
	defb 0	;906e

; Lo que hay en el suelo; nada, texto 62
LINEA_4010:
	defw LINEA_4015,4010	;906f  linea 4010
	defb 04fh,032h,025h,0efh,0ffh,097h,028h,00ch,00eh,0cbh,029h,03ah	;9073  O2%=PEEK(&HCB0E):
	defb 08bh,04fh,032h,025h,0efh,011h,0dah,089h,00eh,0e6h,00fh	;907f  IF O2%=0 THEN GOTO 4070
	defb 0	;908a

; 0xCB19 + objeto, si se lleva; 0xCB13 + objeto, la localidad donde estaba
LINEA_4015:
	defw LINEA_4020,4015	;908b  linea 4015
	defb 08dh,00eh,08ch,023h,03ah	;908f  GOSUB 9100:
	defb 08bh,0ffh,097h,028h,00ch,019h,0cbh,0f1h,04fh,032h,025h,029h,0efh,011h,0dah,08bh,0ffh,097h,028h,00ch,013h,0cbh,0f1h,04fh	;9094  IF PEEK(&HCB19+O2%)=0 THEN IF PEEK(&HCB13+O2%)<>P% THEN GOTO 4070
	defb 032h,025h,029h,0f0h,0eeh,050h,025h,0dah,089h,00eh,0e6h,00fh	;90ac
	defb 0	;90b8

; Primero la lupa, al doble, y despues el objeto de cerca (escenas 68 a 73)
LINEA_4020:
	defw LINEA_4050,4020	;90b9  linea 4020
	defb 098h,00ch,000h,0cbh,02ch,00fh,011h,03ah	;90bd  POKE &HCB00,17:
	defb 098h,00ch,001h,0cbh,02ch,014h,03ah	;90c5  POKE &HCB01,3:
	defb 041h,0efh,0ddh,011h,028h,00ch,086h,0d4h,029h,03ah	;90cc  A=USR0(&HD486):
	defb 041h,0efh,0ddh,012h,028h,00fh,098h,029h,03ah	;90d6  A=USR1(152):
	defb 08dh,00eh,020h,008h,03ah	;90df  GOSUB 2080:
	defb 041h,0efh,0ddh,011h,028h,00ch,086h,0d4h,029h,03ah	;90e4  A=USR0(&HD486):
	defb 041h,0efh,0ddh,015h,028h,00fh,043h,0f1h,04fh,032h,025h,029h,03ah	;90ee  A=USR4(67+O2%):
	defb 08dh,00eh,020h,008h,03ah	;90fb  GOSUB 2080:
	defb 08dh,00eh,020h,008h,03ah	;9100  GOSUB 2080:
	defb 089h,00eh,064h,000h	;9105  GOTO 100
	defb 0	;9109

; Dos pulsaciones: solo lo dice
LINEA_4050:
	defw LINEA_4060,4050	;910a  linea 4050
	defb 08bh,0ffh,097h,028h,00ch,00eh,0cbh,029h,0efh,011h,0dah,089h,00eh,0e6h,00fh	;910e  IF PEEK(&HCB0E)=0 THEN GOTO 4070
	defb 0	;911d

; "Ves" (39), el objeto (40 a 45) y un punto
LINEA_4060:
	defw LINEA_4070,4060	;911e  linea 4060
	defb 041h,0efh,0ddh,013h,028h,00fh,027h,029h,03ah	;9122  A=USR2(39):
	defb 041h,0efh,0ddh,013h,028h,00fh,027h,0f1h,0ffh,097h,028h,00ch,00eh,0cbh,029h,029h,03ah	;912b  A=USR2(39+PEEK(&HCB0E)):
	defb 041h,0efh,0ddh,013h,028h,00fh,04bh,029h,03ah	;913c  A=USR2(75):
	defb 089h,00eh,096h,000h	;9145  GOTO 150
	defb 0	;9149

; "No veo nada en especial"
LINEA_4070:
	defw LINEA_4100,4070	;914a  linea 4070
	defb 041h,0efh,0ddh,013h,028h,00fh,03eh,029h,03ah	;914e  A=USR2(62):
	defb 089h,00eh,096h,000h	;9157  GOTO 150
	defb 0	;915b

; --------------------------------------------------------------------------
; ICONO 6, EL CASSETTE: cargar y guardar. La partida son los 38 bytes de 0xCB07 a 0xCB2C.
; --------------------------------------------------------------------------

; Un error al cargar o al guardar acaba en la 9995. O2% = 0: se ha salido del menu
LINEA_4100:
	defw LINEA_4105,4100	;915c  linea 4100
	defb 095h,0a6h,089h,00eh,00bh,027h,03ah	;9160  ON ERROR GOTO 9995:
	defb 08bh,04fh,032h,025h,0efh,011h,0dah,089h,00eh,096h,000h	;9167  IF O2%=0 THEN GOTO 150
	defb 0	;9172

; O1% = 0, LOAD; 1, SAVE. O2% = 0, disco; 1, cinta
LINEA_4105:
	defw LINEA_4110,4105	;9173  linea 4105
	defb 08dh,00eh,08ch,023h,03ah	;9177  GOSUB 9100:
	defb 04fh,031h,025h,0efh,04fh,032h,025h,0f2h,012h,03ah	;917c  O1%=O2%-1:
	defb 04fh,032h,025h,0efh,0ffh,097h,028h,00ch,006h,0cbh,029h,0f2h,012h,03ah	;9186  O2%=PEEK(&HCB06)-1:
	defb 08bh,04fh,031h,025h,0efh,011h,0dah,089h,00eh,02ch,010h	;9194  IF O1%=0 THEN GOTO 4140
	defb 0	;919f

; Guardar en disco. 0xFFA7 es el gancho PHYD: un 201 (RET) quiere decir que no hay unidad de disco, y entonces va a la
; cinta
LINEA_4110:
	defw LINEA_4120,4110	;91a0  linea 4110
	defb 08bh,04fh,032h,025h,0efh,011h,0f6h,0ffh,097h,028h,00ch,0a7h,0ffh,029h,0f0h,0eeh,00fh,0c9h,0dah,0d0h,022h,043h,04fh,042h	;91a4  IF O2%=0 AND PEEK(&HFFA7)<>201 THEN BSAVE "COBRA.GAM",&HCB07,&HCB2C:
	defb 052h,041h,02eh,047h,041h,04dh,022h,02ch,00ch,007h,0cbh,02ch,00ch,02ch,0cbh,03ah	;91bc
	defb 082h,04ah,0efh,012h,0d9h,01ch,0f4h,001h,03ah	;91cc  FOR J=1 TO 500:
	defb 083h,04ah,03ah	;91d5  NEXT J:
	defb 089h,00eh,022h,010h	;91d8  GOTO 4130
	defb 0	;91dc

; Guardar en cinta
LINEA_4120:
	defw LINEA_4130,4120	;91dd  linea 4120
	defb 0d0h,022h,043h,041h,053h,03ah,043h,04fh,042h,052h,041h,022h,02ch,00ch,007h,0cbh,02ch,00ch,02ch,0cbh	;91e1  BSAVE "CAS:COBRA",&HCB07,&HCB2C
	defb 0	;91f5

LINEA_4130:
	defw LINEA_4140,4130	;91f6  linea 4130
	defb 089h,00eh,096h,000h	;91fa  GOTO 150
	defb 0	;91fe

; Un 255 en el primer byte: si no se carga nada, no pasara la comprobacion. &H25 es cuanto mas alla se carga: 0xCB2C, para
; no pisar la partida que se esta jugando
LINEA_4140:
	defw LINEA_4150,4140	;91ff  linea 4140
	defb 098h,00ch,02ch,0cbh,02ch,00fh,0ffh,03ah	;9203  POKE &HCB2C,255:
	defb 08bh,04fh,032h,025h,0efh,011h,0f6h,0ffh,097h,028h,00ch,0a7h,0ffh,029h,0f0h,0eeh,00fh,0c9h,0dah,0cfh,022h,043h,04fh,042h	;920b  IF O2%=0 AND PEEK(&HFFA7)<>201 THEN BLOAD "COBRA.GAM",&H25:
	defb 052h,041h,02eh,047h,041h,04dh,022h,02ch,00ch,025h,000h,03ah	;9223
	defb 082h,04ah,0efh,012h,0d9h,01ch,0f4h,001h,03ah	;922f  FOR J=1 TO 500:
	defb 083h,04ah,03ah	;9238  NEXT J:
	defb 089h,00eh,040h,010h	;923b  GOTO 4160
	defb 0	;923f

; Cargar de cinta
LINEA_4150:
	defw LINEA_4160,4150	;9240  linea 4150
	defb 0cfh,022h,043h,041h,053h,03ah,022h,02ch,00ch,025h,000h	;9244  BLOAD "CAS:",&H25
	defb 0	;924f

; Comprueba uno a uno que los valores sean posibles. La voz y el mando, 0 o 1; el reparto, hasta 21
LINEA_4160:
	defw LINEA_4164,4160	;9250  linea 4160
	defb 054h,025h,0efh,0ffh,097h,028h,00ch,02ch,0cbh,029h,03ah	;9254  T%=PEEK(&HCB2C):
	defb 052h,025h,0efh,0ffh,097h,028h,00ch,02dh,0cbh,029h,03ah	;925f  R%=PEEK(&HCB2D):
	defb 04ch,025h,0efh,0ffh,097h,028h,00ch,02eh,0cbh,029h,03ah	;926a  L%=PEEK(&HCB2E):
	defb 08bh,054h,025h,0eeh,012h,020h,0f7h,020h,052h,025h,0eeh,012h,020h,0f7h,04ch,025h,0eeh,00fh,015h,0dah,089h,00eh,05eh,010h	;9275  IF T%>1 OR  R%>1 OR L%>21 THEN GOTO 4190
	defb 0	;928d

; Las salidas y el objeto de esta localidad y de la anterior
LINEA_4164:
	defw LINEA_4170,4164	;928e  linea 4164
	defb 054h,025h,0efh,00ch,02fh,0cbh,03ah	;9292  T%=&HCB2F:
	defb 08dh,00eh,054h,010h,03ah	;9299  GOSUB 4180:
	defb 054h,025h,0efh,00ch,034h,0cbh,03ah	;929e  T%=&HCB34:
	defb 08dh,00eh,054h,010h	;92a5  GOSUB 4180
	defb 0	;92a9

; Los objetos y los vivos y muertos, 0 o 1
LINEA_4170:
	defw LINEA_4171,4170	;92aa  linea 4170
	defb 082h,052h,025h,0efh,00ch,03fh,0cbh,0d9h,00ch,049h,0cbh,03ah	;92ae  FOR R%=&HCB3F TO &HCB49:
	defb 054h,025h,0efh,0ffh,097h,028h,052h,025h,029h,03ah	;92ba  T%=PEEK(R%):
	defb 08bh,054h,025h,0eeh,012h,0dah,089h,00eh,05eh,010h	;92c4  IF T%>1 THEN GOTO 4190
	defb 0	;92ce

LINEA_4171:
	defw LINEA_4174,4171	;92cf  linea 4171
	defb 083h,052h,025h	;92d3  NEXT R%
	defb 0	;92d6

; La localidad, hasta la 67
LINEA_4174:
	defw LINEA_4176,4174	;92d7  linea 4174
	defb 054h,025h,0efh,0ffh,097h,028h,00ch,04ah,0cbh,029h,03ah	;92db  T%=PEEK(&HCB4A):
	defb 08bh,054h,025h,0eeh,00fh,043h,0dah,089h,00eh,05eh,010h	;92e6  IF T%>67 THEN GOTO 4190
	defb 0	;92f1

; Los personajes: Servax, Sivilix, Wambel y Graudler, 0 o 1; Dragora, hasta 6, porque le toca el sitio del objeto
LINEA_4176:
	defw LINEA_4177,4176	;92f2  linea 4176
	defb 054h,025h,0efh,00ch,04bh,0cbh,03ah	;92f6  T%=&HCB4B:
	defb 08dh,00eh,054h,010h,03ah	;92fd  GOSUB 4180:
	defb 08bh,0ffh,097h,028h,054h,025h,029h,0eeh,012h,0dah,089h,00eh,05eh,010h	;9302  IF PEEK(T%)>1 THEN GOTO 4190
	defb 0	;9310

; Esta comprobacion queria ser para Gurka, que puede valer 2, pero T% se ha quedado en el primero de los seis: mira otra
; vez a Sivilix, y a Gurka nadie lo comprueba
LINEA_4177:
	defw LINEA_4179,4177	;9311  linea 4177
	defb 08bh,0ffh,097h,028h,054h,025h,0f1h,012h,029h,0eeh,013h,0dah,089h,00eh,05eh,010h	;9315  IF PEEK(T%+1)>2 THEN GOTO 4190
	defb 0	;9325

; Todo bien: la partida cargada pasa a su sitio
LINEA_4179:
	defw LINEA_4180,4179	;9326  linea 4179
	defb 054h,025h,0efh,00ch,007h,0cbh,03ah	;932a  T%=&HCB07:
	defb 082h,020h,052h,025h,0efh,00ch,02ch,0cbh,020h,0d9h,020h,00ch,050h,0cbh,03ah	;9331  FOR  R%=&HCB2C TO  &HCB50:
	defb 098h,054h,025h,02ch,0ffh,097h,028h,052h,025h,029h,03ah	;9340  POKE T%,PEEK(R%):
	defb 054h,025h,0efh,054h,025h,0f1h,012h,03ah	;934b  T%=T%+1:
	defb 083h,052h,025h,03ah	;9353  NEXT R%:
	defb 089h,00eh,096h,023h	;9357  GOTO 9110
	defb 0	;935b

; Cuatro valores de 0 o 1 ...
LINEA_4180:
	defw LINEA_4185,4180	;935c  linea 4180
	defb 082h,052h,025h,0efh,054h,025h,0d9h,020h,054h,025h,0f1h,014h,03ah	;9360  FOR R%=T% TO  T%+3:
	defb 08bh,0ffh,097h,028h,052h,025h,029h,0eeh,012h,0dah,089h,00eh,05eh,010h	;936d  IF PEEK(R%)>1 THEN GOTO 4190
	defb 0	;937b

; ... y uno hasta 6
LINEA_4185:
	defw LINEA_4187,4185	;937c  linea 4185
	defb 083h,052h,025h,03ah	;9380  NEXT R%:
	defb 08bh,0ffh,097h,028h,052h,025h,029h,0eeh,017h,0dah,089h,00eh,05eh,010h	;9384  IF PEEK(R%)>6 THEN GOTO 4190
	defb 0	;9392

LINEA_4187:
	defw LINEA_4190,4187	;9393  linea 4187
	defb 08eh	;9397  RETURN
	defb 0	;9398

; "ERROR DE CARGA..." (35)
LINEA_4190:
	defw LINEA_4200,4190	;9399  linea 4190
	defb 041h,0efh,0ddh,013h,028h,00fh,023h,029h,03ah	;939d  A=USR2(35):
	defb 089h,00eh,096h,000h	;93a6  GOTO 150
	defb 0	;93aa

; --------------------------------------------------------------------------
; ICONO 7, STOP
; --------------------------------------------------------------------------

; ABORT: a la puntuacion
LINEA_4200:
	defw LINEA_4210,4200	;93ab  linea 4200
	defb 08bh,04fh,032h,025h,0efh,012h,0dah,089h,00eh,028h,023h	;93af  IF O2%=1 THEN GOTO 9000
	defb 0	;93ba

; VOLVER, o nada: repinta la localidad
LINEA_4210:
	defw LINEA_4300,4210	;93bb  linea 4210
	defb 089h,00eh,064h,000h	;93bf  GOTO 100
	defb 0	;93c3

; --------------------------------------------------------------------------
; ICONO 8, COGER
; --------------------------------------------------------------------------

; Lo que hay en el suelo
LINEA_4300:
	defw LINEA_4310,4300	;93c4  linea 4300
	defb 08dh,00eh,08ch,023h,03ah	;93c8  GOSUB 9100:
	defb 04fh,032h,025h,0efh,0ffh,097h,028h,00ch,00eh,0cbh,029h,03ah	;93cd  O2%=PEEK(&HCB0E):
	defb 08bh,04fh,032h,025h,0efh,011h,0dah,089h,00eh,0e6h,00fh	;93d9  IF O2%=0 THEN GOTO 4070
	defb 0	;93e4

; Ya se lleva
LINEA_4310:
	defw LINEA_4321,4310	;93e5  linea 4310
	defb 08bh,0ffh,097h,028h,00ch,019h,0cbh,0f1h,04fh,032h,025h,029h,0dah,089h,00eh,096h,000h	;93e9  IF PEEK(&HCB19+O2%) THEN GOTO 150
	defb 0	;93fa

; Un objeto por linea: copa, reloj, silex, llave, espada y balsa
LINEA_4321:
	defw LINEA_4322,4321	;93fb  linea 4321
	defb 08bh,04fh,032h,025h,0efh,012h,0dah,043h,04fh,025h,0efh,012h	;93ff  IF O2%=1 THEN CO%=1
	defb 0	;940b

LINEA_4322:
	defw LINEA_4323,4322	;940c  linea 4322
	defb 08bh,04fh,032h,025h,0efh,013h,0dah,052h,045h,025h,0efh,012h	;9410  IF O2%=2 THEN RE%=1
	defb 0	;941c

LINEA_4323:
	defw LINEA_4324,4323	;941d  linea 4323
	defb 08bh,04fh,032h,025h,0efh,014h,0dah,053h,049h,025h,0efh,012h	;9421  IF O2%=3 THEN SI%=1
	defb 0	;942d

LINEA_4324:
	defw LINEA_4325,4324	;942e  linea 4324
	defb 08bh,04fh,032h,025h,0efh,015h,0dah,04ch,04ch,025h,0efh,012h	;9432  IF O2%=4 THEN LL%=1
	defb 0	;943e

LINEA_4325:
	defw LINEA_4326,4325	;943f  linea 4325
	defb 08bh,04fh,032h,025h,0efh,016h,0dah,045h,053h,025h,0efh,012h	;9443  IF O2%=5 THEN ES%=1
	defb 0	;944f

LINEA_4326:
	defw LINEA_4330,4326	;9450  linea 4326
	defb 08bh,04fh,032h,025h,0efh,017h,0dah,042h,041h,025h,0efh,012h	;9454  IF O2%=6 THEN BA%=1
	defb 0	;9460

; Lo pinta en lo que se lleva (USR5), dice "Has cogido" y lo quita del suelo (0xD79E)
LINEA_4330:
	defw LINEA_4400,4330	;9461  linea 4330
	defb 08dh,00eh,08ch,023h,03ah	;9465  GOSUB 9100:
	defb 041h,0efh,0ddh,016h,028h,04fh,032h,025h,029h,03ah	;946a  A=USR5(O2%):
	defb 041h,0efh,0ddh,013h,028h,00fh,04ch,029h,03ah	;9474  A=USR2(76):
	defb 041h,0efh,0ddh,013h,028h,00fh,027h,0f1h,04fh,032h,025h,029h,03ah	;947d  A=USR2(39+O2%):
	defb 041h,0efh,0ddh,013h,028h,00fh,04bh,029h,03ah	;948a  A=USR2(75):
	defb 041h,0efh,0ddh,011h,028h,00ch,09eh,0d7h,029h,03ah	;9493  A=USR0(&HD79E):
	defb 098h,00ch,00eh,0cbh,02ch,011h,03ah	;949d  POKE &HCB0E,0:
	defb 089h,00eh,096h,000h	;94a4  GOTO 150
	defb 0	;94a8

; --------------------------------------------------------------------------
; ICONO 9, EL FUEGO: consultar
; --------------------------------------------------------------------------

; De quince veces, cuatro dan una pista (textos 29 a 32); las otras once, "Tu fuerza mistica esta muy debilitada" (33)
LINEA_4400:
	defw LINEA_4410,4400	;94a9  linea 4400
	defb 08dh,00eh,08ch,023h,03ah	;94ad  GOSUB 9100:
	defb 052h,025h,0efh,0ffh,085h,028h,0ffh,088h,028h,0f2h,0cbh,029h,0f3h,00fh,00fh,029h,03ah	;94b2  R%=INT(RND(-TIME)*15):
	defb 08bh,052h,025h,0eeh,014h,0dah,052h,025h,0efh,015h	;94c3  IF R%>3 THEN R%=4
	defb 0	;94cd

LINEA_4410:
	defw LINEA_4500,4410	;94ce  linea 4410
	defb 052h,025h,0efh,0ddh,013h,028h,052h,025h,0f1h,00fh,01dh,029h,03ah	;94d2  R%=USR2(R%+29):
	defb 089h,00eh,096h,000h	;94df  GOTO 150
	defb 0	;94e3

; --------------------------------------------------------------------------
; ICONO 10, USAR. O2% es el objeto elegido.
; --------------------------------------------------------------------------

; No ha elegido ninguno
LINEA_4500:
	defw LINEA_4505,4500	;94e4  linea 4500
	defb 08bh,04fh,032h,025h,0efh,011h,0dah,089h,00eh,096h,000h	;94e8  IF O2%=0 THEN GOTO 150
	defb 0	;94f3

; La copa y el reloj no se usan: actuan solos
LINEA_4505:
	defw LINEA_4510,4505	;94f4  linea 4505
	defb 08bh,04fh,032h,025h,0f0h,014h,0dah,089h,00eh,0f2h,026h	;94f8  IF O2%<3 THEN GOTO 9970
	defb 0	;9503

; El silex
LINEA_4510:
	defw LINEA_4520,4510	;9504  linea 4510
	defb 08bh,04fh,032h,025h,0efh,014h,0dah,089h,00eh,0ech,013h	;9508  IF O2%=3 THEN GOTO 5100
	defb 0	;9513

; La llave
LINEA_4520:
	defw LINEA_4530,4520	;9514  linea 4520
	defb 08bh,04fh,032h,025h,0efh,015h,0dah,089h,00eh,088h,013h	;9518  IF O2%=4 THEN GOTO 5000
	defb 0	;9523

; La espada
LINEA_4530:
	defw LINEA_4540,4530	;9524  linea 4530
	defb 08bh,04fh,032h,025h,0efh,016h,0dah,089h,00eh,0b4h,014h	;9528  IF O2%=5 THEN GOTO 5300
	defb 0	;9533

; Queda la balsa: solo en la orilla (localidades 35 a 41) ...
LINEA_4540:
	defw LINEA_4550,4540	;9534  linea 4540
	defb 08bh,050h,025h,0f0h,00fh,023h,0f7h,050h,025h,0eeh,00fh,029h,0dah,089h,00eh,0f2h,026h	;9538  IF P%<35 OR P%>41 THEN GOTO 9970
	defb 0	;9549

; ... y si se lleva
LINEA_4550:
	defw LINEA_4560,4550	;954a  linea 4550
	defb 08bh,042h,041h,025h,0efh,011h,0dah,089h,00eh,0e8h,026h	;954e  IF BA%=0 THEN GOTO 9960
	defb 0	;9559

; Una fila al norte: al mar
LINEA_4560:
	defw LINEA_4600,4560	;955a  linea 4560
	defb 050h,025h,0efh,050h,025h,0f2h,018h,03ah	;955e  P%=P%-7:
	defb 089h,00eh,064h,000h	;9566  GOTO 100
	defb 0	;956a

; --------------------------------------------------------------------------
; ICONO 11, LA BRUJULA: hacia donde queda el Templo Cobra
; --------------------------------------------------------------------------

; El templo esta en la fila 0, columna 3 (localidad 3). V% es la fila y H% de que lado queda: por debajo de la fila 0 hay
; que ir al norte ("nor", 71), y si es la misma columna, "norte" (71 y 72). En los interiores la cuenta sale igual, aunque
; no tenga sentido
LINEA_4600:
	defw LINEA_4610,4600	;956b  linea 4600
	defb 056h,025h,0efh,0ffh,085h,028h,050h,025h,0f4h,018h,029h,03ah	;956f  V%=INT(P%/7):
	defb 048h,025h,0efh,050h,025h,0f2h,018h,0f3h,056h,025h,03ah	;957b  H%=P%-7*V%:
	defb 048h,025h,0efh,0ffh,084h,028h,048h,025h,0f2h,014h,029h,03ah	;9586  H%=SGN(H%-3):
	defb 041h,0efh,0ddh,013h,028h,00fh,03fh,029h,03ah	;9592  A=USR2(63):
	defb 08bh,056h,025h,0dah,041h,0efh,0ddh,013h,028h,00fh,047h,029h,03ah	;959b  IF V% THEN A=USR2(71):
	defb 08bh,048h,025h,0efh,011h,0dah,041h,0efh,0ddh,013h,028h,00fh,048h,029h,03ah	;95a8  IF H%=0 THEN A=USR2(72):
	defb 041h,0efh,0ddh,013h,028h,00fh,04bh,029h,03ah	;95b7  A=USR2(75):
	defb 089h,00eh,00ch,012h	;95c0  GOTO 4620
	defb 0	;95c4

; Este (60) u oeste (59)
LINEA_4610:
	defw LINEA_4615,4610	;95c5  linea 4610
	defb 052h,025h,0efh,028h,00fh,03ch,0f1h,028h,048h,025h,0efh,012h,029h,029h,03ah	;95c9  R%=(60+(H%=1)):
	defb 041h,0efh,0ddh,013h,028h,052h,025h,029h	;95d8  A=USR2(R%)
	defb 0	;95e0

; Un paso atras para borrar la coma, y un punto
LINEA_4615:
	defw LINEA_4620,4615	;95e1  linea 4615
	defb 041h,0efh,0ddh,013h,028h,00fh,049h,029h	;95e5  A=USR2(73)
	defb 0	;95ed

; Y las salidas
LINEA_4620:
	defw LINEA_4700,4620	;95ee  linea 4620
	defb 041h,0efh,0ddh,011h,028h,00ch,06bh,0d7h,029h,03ah	;95f2  A=USR0(&HD76B):
	defb 089h,00eh,096h,000h	;95fc  GOTO 150
	defb 0	;9600

; --------------------------------------------------------------------------
; ICONO 12, ENTRAR
; --------------------------------------------------------------------------

; El Templo Cobra
LINEA_4700:
	defw LINEA_4710,4700	;9601  linea 4700
	defb 08bh,050h,025h,0efh,00fh,00ah,0dah,089h,00eh,07ah,012h	;9605  IF P%=10 THEN GOTO 4730
	defb 0	;9610

; El Castillo de Glouster (17) y el Templo Magico (20)
LINEA_4710:
	defw LINEA_4720,4710	;9611  linea 4710
	defb 08bh,050h,025h,0f0h,0eeh,00fh,011h,0dah,08bh,050h,025h,0f0h,0eeh,00fh,014h,0dah,089h,00eh,0f2h,026h	;9615  IF P%<>17 THEN IF P%<>20 THEN GOTO 9970
	defb 0	;9629

; De la 17 a la 62; de la 20 a la 56
LINEA_4720:
	defw LINEA_4730,4720	;962a  linea 4720
	defb 050h,025h,0efh,050h,025h,0f1h,00fh,024h,0f2h,01ah,0f3h,028h,050h,025h,0efh,00fh,011h,029h,03ah	;962e  P%=P%+36-9*(P%=17):
	defb 089h,00eh,064h,000h	;9641  GOTO 100
	defb 0	;9645

; Con el dragon vivo no deja (48)
LINEA_4730:
	defw LINEA_4740,4730	;9646  linea 4730
	defb 08bh,044h,052h,025h,0dah,041h,0efh,0ddh,013h,028h,00fh,030h,029h,03ah	;964a  IF DR% THEN A=USR2(48):
	defb 089h,00eh,096h,000h	;9658  GOTO 150
	defb 0	;965c

; La puerta esta cerrada (64)
LINEA_4740:
	defw LINEA_4745,4740	;965d  linea 4740
	defb 08bh,054h,045h,025h,0efh,011h,0dah,041h,0efh,0ddh,013h,028h,00fh,040h,029h,03ah	;9661  IF TE%=0 THEN A=USR2(64):
	defb 089h,00eh,096h,000h	;9671  GOTO 150
	defb 0	;9675

; Con el Principe Cobra vivo no se puede entrar, aunque no dice por que (38)
LINEA_4745:
	defw LINEA_4750,4745	;9676  linea 4745
	defb 08bh,043h,042h,025h,0dah,089h,00eh,0f2h,026h	;967a  IF CB% THEN GOTO 9970
	defb 0	;9683

; A la 3: el Arca
LINEA_4750:
	defw LINEA_4800,4750	;9684  linea 4750
	defb 050h,025h,0efh,014h,03ah	;9688  P%=3:
	defb 089h,00eh,064h,000h	;968d  GOTO 100
	defb 0	;9691

; --------------------------------------------------------------------------
; ICONO 13, SALIR
; --------------------------------------------------------------------------

; Solo desde las puertas de los dos interiores
LINEA_4800:
	defw LINEA_4810,4800	;9692  linea 4800
	defb 08bh,050h,025h,0f0h,0eeh,00fh,038h,0dah,08bh,050h,025h,0f0h,0eeh,00fh,03eh,0dah,089h,00eh,0f2h,026h	;9696  IF P%<>56 THEN IF P%<>62 THEN GOTO 9970
	defb 0	;96aa

; De la 62 a la 17; de la 56 a la 20
LINEA_4810:
	defw LINEA_4900,4810	;96ab  linea 4810
	defb 050h,025h,0efh,050h,025h,0f2h,00fh,024h,0f1h,01ah,0f3h,028h,050h,025h,0efh,00fh,03eh,029h,03ah	;96af  P%=P%-36+9*(P%=62):
	defb 089h,00eh,064h,000h	;96c2  GOTO 100
	defb 0	;96c6

; ICONO 14, LA OREJA: pone y quita la voz. NOT se aplica a toda la suma, asi que sale 1 menos lo que habia
LINEA_4900:
	defw LINEA_5000,4900	;96c7  linea 4900
	defb 098h,00ch,007h,0cbh,02ch,028h,0e0h,028h,0ffh,097h,028h,00ch,007h,0cbh,029h,029h,0f1h,0e0h,028h,012h,029h,029h,03ah	;96cb  POKE &HCB07,(NOT(PEEK(&HCB07))+ NOT(1)):
	defb 089h,00eh,0deh,026h	;96e2  GOTO 9950
	defb 0	;96e6

; --------------------------------------------------------------------------
; LA LLAVE, EL SILEX Y LA ESPADA
; --------------------------------------------------------------------------

; La llave: solo en la puerta del Templo Cobra
LINEA_5000:
	defw LINEA_5010,5000	;96e7  linea 5000
	defb 08bh,050h,025h,0f0h,0eeh,00fh,00ah,0dah,089h,00eh,0f2h,026h	;96eb  IF P%<>10 THEN GOTO 9970
	defb 0	;96f7

; Sin ella (46)
LINEA_5010:
	defw LINEA_5015,5010	;96f8  linea 5010
	defb 08bh,04ch,04ch,025h,0efh,011h,0dah,041h,0efh,0ddh,013h,028h,00fh,02eh,029h,03ah	;96fc  IF LL%=0 THEN A=USR2(46):
	defb 089h,00eh,096h,000h	;970c  GOTO 150
	defb 0	;9710

; Dos de cada tres veces se atasca (47)
LINEA_5015:
	defw LINEA_5020,5015	;9711  linea 5015
	defb 052h,025h,0efh,0ffh,085h,028h,0ffh,088h,028h,0f2h,0cbh,029h,0f3h,014h,029h,03ah	;9715  R%=INT(RND(-TIME)*3):
	defb 08bh,052h,025h,0f0h,0eeh,012h,0dah,041h,0efh,0ddh,013h,028h,00fh,02fh,029h,03ah	;9725  IF R%<>1 THEN A=USR2(47):
	defb 089h,00eh,096h,000h	;9735  GOTO 150
	defb 0	;9739

; Abre o cierra
LINEA_5020:
	defw LINEA_5021,5020	;973a  linea 5020
	defb 08bh,054h,045h,025h,0efh,011h,0dah,054h,045h,025h,0efh,012h,03ah	;973e  IF TE%=0 THEN TE%=1:
	defb 0a1h,054h,045h,025h,0efh,011h	;974b  ELSE TE%=0
	defb 0	;9751

LINEA_5021:
	defw LINEA_5100,5021	;9752  linea 5021
	defb 089h,00eh,064h,000h	;9756  GOTO 100
	defb 0	;975a

; El silex: solo contra el Hechicero
LINEA_5100:
	defw LINEA_5110,5100	;975b  linea 5100
	defb 08bh,050h,025h,0f0h,0eeh,00fh,01bh,0dah,089h,00eh,0c8h,014h	;975f  IF P%<>27 THEN GOTO 5320
	defb 0	;976b

LINEA_5110:
	defw LINEA_5120,5110	;976c  linea 5110
	defb 08bh,048h,045h,025h,0efh,011h,0dah,089h,00eh,0c8h,014h	;9770  IF HE%=0 THEN GOTO 5320
	defb 0	;977b

; Muerto
LINEA_5120:
	defw LINEA_5210,5120	;977c  linea 5120
	defb 048h,045h,025h,0efh,011h,03ah	;9780  HE%=0:
	defb 089h,00eh,064h,000h	;9786  GOTO 100
	defb 0	;978a

; El final de las descripciones de quien puede estar vivo o muerto: primero el texto M%, luego, si sigue vivo, su escena,
; y despues el texto W%
LINEA_5210:
	defw LINEA_5220,5210	;978b  linea 5210
	defb 041h,0efh,0ddh,013h,028h,04dh,025h,029h,03ah	;978f  A=USR2(M%):
	defb 04dh,025h,0efh,057h,025h,03ah	;9798  M%=W%:
	defb 08bh,0ffh,097h,028h,00ch,007h,0cbh,029h,0efh,011h,0dah,020h,082h,020h,052h,025h,0efh,011h,0d9h,00fh,031h,03ah	;979e  IF PEEK(&HCB07)=0 THEN  FOR  R%=0 TO 49:
	defb 083h,052h,025h	;97b4  NEXT R%
	defb 0	;97b7

; Sin el bit 7 esta muerto: no se pinta
LINEA_5220:
	defw LINEA_5230,5220	;97b8  linea 5220
	defb 08bh,056h,025h,0f0h,00fh,080h,0dah,08eh	;97bc  IF V%<128 THEN RETURN
	defb 0	;97c4

LINEA_5230:
	defw LINEA_5250,5230	;97c5  linea 5230
	defb 041h,0efh,0ddh,015h,028h,056h,025h,0f2h,00fh,080h,029h,03ah	;97c9  A=USR4(V%-128):
	defb 08eh	;97d5  RETURN
	defb 0	;97d6

LINEA_5250:
	defw LINEA_5270,5250	;97d7  linea 5250
	defb 090h	;97db  STOP
	defb 0	;97dc

; La puerta del templo abierta (escena 74)
LINEA_5270:
	defw LINEA_5280,5270	;97dd  linea 5270
	defb 08bh,054h,045h,025h,0dah,041h,0efh,0ddh,015h,028h,00fh,04ah,029h	;97e1  IF TE% THEN A=USR4(74)
	defb 0	;97ee

LINEA_5280:
	defw LINEA_5300,5280	;97ef  linea 5280
	defb 089h,00eh,064h,014h	;97f3  GOTO 5220
	defb 0	;97f7

; La espada: contra quien haya hablado (OP%) ...
LINEA_5300:
	defw LINEA_5305,5300	;97f8  linea 5300
	defb 08bh,04fh,050h,025h,0dah,089h,00eh,018h,015h	;97fc  IF OP% THEN GOTO 5400
	defb 0	;9805

; ... contra el dragon del templo ...
LINEA_5305:
	defw LINEA_5310,5305	;9806  linea 5305
	defb 08bh,050h,025h,0efh,00fh,00ah,0dah,089h,00eh,0d2h,014h	;980a  IF P%=10 THEN GOTO 5330
	defb 0	;9815

; ... o contra el del castillo
LINEA_5310:
	defw LINEA_5320,5310	;9816  linea 5310
	defb 08bh,050h,025h,0efh,00fh,042h,0dah,089h,00eh,0f0h,014h	;981a  IF P%=66 THEN GOTO 5360
	defb 0	;9825

; "No veo a nadie" (50)
LINEA_5320:
	defw LINEA_5330,5320	;9826  linea 5320
	defb 041h,0efh,0ddh,013h,028h,00fh,032h,029h,03ah	;982a  A=USR2(50):
	defb 089h,00eh,096h,000h	;9833  GOTO 150
	defb 0	;9837

LINEA_5330:
	defw LINEA_5340,5330	;9838  linea 5330
	defb 08bh,044h,052h,025h,0efh,011h,0dah,089h,00eh,0c8h,014h	;983c  IF DR%=0 THEN GOTO 5320
	defb 0	;9847

; Muerto
LINEA_5340:
	defw LINEA_5360,5340	;9848  linea 5340
	defb 044h,052h,025h,0efh,011h,03ah	;984c  DR%=0:
	defb 089h,00eh,064h,000h	;9852  GOTO 100
	defb 0	;9856

LINEA_5360:
	defw LINEA_5370,5360	;9857  linea 5360
	defb 08bh,044h,032h,025h,0efh,011h,0dah,089h,00eh,0c8h,014h	;985b  IF D2%=0 THEN GOTO 5320
	defb 0	;9866

; Muerto
LINEA_5370:
	defw LINEA_5400,5370	;9867  linea 5370
	defb 044h,032h,025h,0efh,011h,03ah	;986b  D2%=0:
	defb 089h,00eh,064h,000h	;9871  GOTO 100
	defb 0	;9875

; Servax: la maldicion (5620)
LINEA_5400:
	defw LINEA_5410,5400	;9876  linea 5400
	defb 04fh,032h,025h,0efh,04fh,050h,025h,03ah	;987a  O2%=OP%:
	defb 08bh,04fh,032h,025h,0efh,012h,0dah,08bh,053h,045h,025h,0dah,053h,045h,025h,0efh,011h,03ah	;9882  IF O2%=1 THEN IF SE% THEN SE%=0:
	defb 089h,00eh,0f4h,015h	;9894  GOTO 5620
	defb 0	;9898

; Sivilix: lo mismo
LINEA_5410:
	defw LINEA_5420,5410	;9899  linea 5410
	defb 08bh,04fh,032h,025h,0efh,013h,0dah,08bh,053h,056h,025h,0dah,053h,056h,025h,0efh,011h,03ah	;989d  IF O2%=2 THEN IF SV% THEN SV%=0:
	defb 089h,00eh,0f4h,015h	;98af  GOTO 5620
	defb 0	;98b3

; Graudler: muere sin mas; da puntos (linea 9000)
LINEA_5420:
	defw LINEA_5430,5420	;98b4  linea 5420
	defb 08bh,04fh,032h,025h,0efh,015h,0dah,08bh,047h,052h,025h,0dah,047h,052h,025h,0efh,011h,03ah	;98b8  IF O2%=4 THEN IF GR% THEN GR%=0:
	defb 089h,00eh,072h,015h	;98ca  GOTO 5490
	defb 0	;98ce

; Dragora: muere sin mas, y con ella la manera de conseguir la llave
LINEA_5430:
	defw LINEA_5440,5430	;98cf  linea 5430
	defb 08bh,04fh,032h,025h,0efh,016h,0dah,08bh,044h,041h,025h,0dah,044h,041h,025h,0efh,011h,03ah	;98d3  IF O2%=5 THEN IF DA% THEN DA%=0:
	defb 089h,00eh,072h,015h	;98e5  GOTO 5490
	defb 0	;98e9

; Gurka
LINEA_5440:
	defw LINEA_5450,5440	;98ea  linea 5440
	defb 08bh,04fh,032h,025h,0efh,017h,0dah,08bh,047h,055h,025h,0dah,089h,00eh,054h,015h	;98ee  IF O2%=6 THEN IF GU% THEN GOTO 5460
	defb 0	;98fe

LINEA_5450:
	defw LINEA_5460,5450	;98ff  linea 5450
	defb 08dh,00eh,0f2h,026h,03ah	;9903  GOSUB 9970:
	defb 089h,00eh,096h,000h	;9908  GOTO 150
	defb 0	;990c

; Si no ha robado la llave, muere y ya esta
LINEA_5460:
	defw LINEA_5470,5460	;990d  linea 5460
	defb 08bh,047h,055h,025h,0efh,012h,0dah,089h,00eh,068h,015h	;9911  IF GU%=1 THEN GOTO 5480
	defb 0	;991c

; Si la tiene, se recupera (86)
LINEA_5470:
	defw LINEA_5480,5470	;991d  linea 5470
	defb 041h,0efh,0ddh,013h,028h,00fh,056h,029h,03ah	;9921  A=USR2(86):
	defb 08dh,00eh,0e0h,015h	;992a  GOSUB 5600
	defb 0	;992e

LINEA_5480:
	defw LINEA_5490,5480	;992f  linea 5480
	defb 047h,055h,025h,0efh,011h	;9933  GU%=0
	defb 0	;9938

; "Has matado a" (101) y su nombre
LINEA_5490:
	defw LINEA_5500,5490	;9939  linea 5490
	defb 041h,0efh,0ddh,013h,028h,00fh,065h,029h,03ah	;993d  A=USR2(101):
	defb 041h,0efh,0ddh,013h,028h,00fh,057h,0f1h,04fh,032h,025h,029h,03ah	;9946  A=USR2(87+O2%):
	defb 041h,0efh,0ddh,013h,028h,00fh,04bh,029h,03ah	;9953  A=USR2(75):
	defb 08dh,00eh,020h,008h,03ah	;995c  GOSUB 2080:
	defb 089h,00eh,064h,000h	;9961  GOTO 100
	defb 0	;9965

; --------------------------------------------------------------------------
; DONDE ESTAN LOS PERSONAJES. Se llama al llegar a cada localidad.
; --------------------------------------------------------------------------

; La primera vez, y despues una de cada cuatro, cambian de sitio
LINEA_5500:
	defw LINEA_5501,5500	;9966  linea 5500
	defb 048h,031h,025h,0efh,0ffh,085h,028h,0ffh,088h,028h,0f2h,0cbh,029h,0f3h,015h,029h,03ah	;996a  H1%=INT(RND(-TIME)*4):
	defb 08bh,048h,031h,025h,0f0h,0eeh,013h,0dah,08bh,0ffh,097h,028h,00ch,0cdh,0cbh,029h,0dah,08eh	;997b  IF H1%<>2 THEN IF PEEK(&HCBCD) THEN RETURN
	defb 0	;998d

LINEA_5501:
	defw LINEA_5502,5501	;998e  linea 5501
	defb 048h,031h,025h,0efh,0ffh,085h,028h,0ffh,088h,028h,0f2h,0cbh,029h,0f3h,013h,029h,03ah	;9992  H1%=INT(RND(-TIME)*2):
	defb 048h,032h,025h,0efh,0ffh,085h,028h,0ffh,088h,028h,0f2h,0cbh,029h,0f3h,013h,029h	;99a3  H2%=INT(RND(-TIME)*2)
	defb 0	;99b3

LINEA_5502:
	defw LINEA_5503,5502	;99b4  linea 5502
	defb 048h,033h,025h,0efh,0ffh,085h,028h,0ffh,088h,028h,0f2h,0cbh,029h,0f3h,013h,029h	;99b8  H3%=INT(RND(-TIME)*2)
	defb 0	;99c8

LINEA_5503:
	defw LINEA_5510,5503	;99c9  linea 5503
	defb 048h,034h,025h,0efh,0ffh,085h,028h,0ffh,088h,028h,0f2h,0cbh,029h,0f3h,014h,029h	;99cd  H4%=INT(RND(-TIME)*3)
	defb 0	;99dd

; Servax, en la 0 o en la 7
LINEA_5510:
	defw LINEA_5511,5510	;99de  linea 5510
	defb 098h,00ch,0cch,0cbh,02ch,018h,0f3h,048h,031h,025h	;99e2  POKE &HCBCC,7*H1%
	defb 0	;99ec

; Sivilix, en la 58 o en la 65
LINEA_5511:
	defw LINEA_5512,5511	;99ed  linea 5511
	defb 098h,00ch,0cdh,0cbh,02ch,00fh,03ah,0f1h,018h,0f3h,048h,032h,025h	;99f1  POKE &HCBCD,58+7*H2%
	defb 0	;99fe

; Dragora, en la 15 o en la 25
LINEA_5512:
	defw LINEA_5513,5512	;99ff  linea 5512
	defb 098h,00ch,0ceh,0cbh,02ch,00fh,00fh,0f1h,00fh,00ah,0f3h,048h,033h,025h	;9a03  POKE &HCBCE,15+10*H3%
	defb 0	;9a11

; Gurka, en la 16, en la 57 o en la 64
LINEA_5513:
	defw LINEA_5520,5513	;9a12  linea 5513
	defb 098h,00ch,0cfh,0cbh,02ch,00fh,010h,0f2h,00fh,029h,0f3h,028h,048h,034h,025h,0f0h,0eeh,011h,029h,0f2h,018h,0f3h,028h,048h	;9a16  POKE &HCBCF,16-41*(H4%<>0)-7*(H4%=2)
	defb 034h,025h,0efh,013h,029h	;9a2e
	defb 0	;9a33

LINEA_5520:
	defw LINEA_5600,5520	;9a34  linea 5520
	defb 08eh	;9a38  RETURN
	defb 0	;9a39

; Coger la llave, venga de Dragora o de Gurka
LINEA_5600:
	defw LINEA_5620,5600	;9a3a  linea 5600
	defb 04ch,04ch,025h,0efh,012h,03ah	;9a3e  LL%=1:
	defb 041h,0efh,0ddh,016h,028h,015h,029h,03ah	;9a44  A=USR5(4):
	defb 08eh	;9a4c  RETURN
	defb 0	;9a4d

; La maldicion del enano verde o purpura (102 a 105): espera una tecla y se acaba la partida
LINEA_5620:
	defw LINEA_9000,5620	;9a4e  linea 5620
	defb 041h,0efh,0ddh,013h,028h,00fh,065h,029h,03ah	;9a52  A=USR2(101):
	defb 041h,0efh,0ddh,013h,028h,00fh,057h,0f1h,04fh,032h,025h,029h,03ah	;9a5b  A=USR2(87+O2%):
	defb 041h,0efh,0ddh,013h,028h,00fh,04bh,029h,03ah	;9a68  A=USR2(75):
	defb 041h,0efh,0ddh,013h,028h,00fh,066h,029h,03ah	;9a71  A=USR2(102):
	defb 041h,0efh,0ddh,013h,028h,00fh,066h,0f1h,04fh,032h,025h,029h,03ah	;9a7a  A=USR2(102+O2%):
	defb 041h,0efh,0ddh,013h,028h,00fh,069h,029h,03ah	;9a87  A=USR2(105):
	defb 041h,024h,0efh,085h,024h,028h,012h,029h,03ah	;9a90  A$= INPUT $(1):
	defb 089h,00eh,028h,023h	;9a99  GOTO 9000
	defb 0	;9a9d

; --------------------------------------------------------------------------
; EL FINAL
; --------------------------------------------------------------------------

; La puntuacion, en tantos por ciento. BA sin el % es otra variable, que vale siempre 0: la balsa no da sus 5 puntos. Y el
; dragon del templo cuenta dos veces: la segunda tenia que ser D2%, el del castillo. Lo mas que se puede sacar es 95 %
LINEA_9000:
	defw LINEA_9001,9000	;9a9e  linea 9000
	defb 08dh,00eh,020h,008h,03ah	;9aa2  GOSUB 2080:
	defb 08dh,00eh,020h,008h,03ah	;9aa7  GOSUB 2080:
	defb 098h,00ch,007h,0cbh,02ch,011h,03ah	;9aac  POKE &HCB07,0:
	defb 054h,025h,0efh,016h,0f3h,042h,041h,0f2h,00fh,00ah,0f3h,028h,048h,045h,025h,0efh,011h,029h,0f2h,016h,0f3h,028h,043h,042h	;9ab3  T%=5*BA-10*(HE%=0)-5*(CB%=0)-7*(DR%=0)-7*(DR%=0)-6*(GR%=0)+5*SI%+13*CO%+7*RE%+7*ES%+13*LL%+7*TE%-8*(P%=3):
	defb 025h,0efh,011h,029h,0f2h,018h,0f3h,028h,044h,052h,025h,0efh,011h,029h,0f2h,018h,0f3h,028h,044h,052h,025h,0efh,011h,029h	;9acb
	defb 0f2h,017h,0f3h,028h,047h,052h,025h,0efh,011h,029h,0f1h,016h,0f3h,053h,049h,025h,0f1h,00fh,00dh,0f3h,043h,04fh,025h,0f1h	;9ae3
	defb 018h,0f3h,052h,045h,025h,0f1h,018h,0f3h,045h,053h,025h,0f1h,00fh,00dh,0f3h,04ch,04ch,025h,0f1h,018h,0f3h,054h,045h,025h	;9afb
	defb 0f2h,019h,0f3h,028h,050h,025h,0efh,014h,029h,03ah	;9b13
	defb 054h,024h,0efh,0ffh,093h,028h,054h,025h,029h,0f1h,022h,025h,02eh,022h,0f1h,0ffh,096h,028h,00fh,00dh,029h,03ah	;9b1d  T$=STR$(T%)+"%."+CHR$(13):
	defb 041h,0efh,0ddh,013h,028h,00fh,031h,029h,03ah	;9b33  A=USR2(49):
	defb 082h,05ah,025h,0efh,012h,0d9h,0ffh,092h,028h,054h,024h,029h,03ah	;9b3c  FOR Z%=1 TO LEN(T$):
	defb 052h,025h,0efh,0ffh,095h,028h,0ffh,083h,028h,054h,024h,02ch,05ah,025h,02ch,012h,029h,029h,03ah	;9b49  R%=ASC(MID$(T$,Z%,1)):
	defb 041h,0efh,0ddh,014h,028h,052h,025h,029h,03ah	;9b5c  A=USR3(R%):
	defb 083h,05ah,025h,03ah	;9b65  NEXT Z%:
	defb 041h,0efh,0ddh,013h,028h,00fh,022h,029h	;9b69  A=USR2(34)
	defb 0	;9b71

; Una tecla y de vuelta al titulo: RUN borra todas las variables
LINEA_9001:
	defw LINEA_9030,9001	;9b72  linea 9001
	defb 08dh,00eh,0ach,026h,03ah	;9b76  GOSUB 9900:
	defb 08ah,00eh,00ah,000h	;9b7b  RUN 10
	defb 0	;9b7f

; Las lineas 9030 y 9040 no las llama nadie
LINEA_9030:
	defw LINEA_9040,9030	;9b80  linea 9030
	defb 08bh,0ffh,097h,028h,00ch,007h,0cbh,029h,0efh,011h,0dah,08eh	;9b84  IF PEEK(&HCB07)=0 THEN RETURN
	defb 0	;9b90

LINEA_9040:
	defw LINEA_9100,9040	;9b91  linea 9040
	defb 08eh	;9b95  RETURN
	defb 0	;9b96

; Antes de guardar o de coger algo, las variables pasan a la memoria que se guarda, desde 0xCB1A
LINEA_9100:
	defw LINEA_9101,9100	;9b97  linea 9100
	defb 098h,00ch,01ah,0cbh,02ch,043h,04fh,025h,03ah	;9b9b  POKE &HCB1A,CO%:
	defb 098h,00ch,01bh,0cbh,02ch,052h,045h,025h,03ah	;9ba4  POKE &HCB1B,RE%:
	defb 098h,00ch,01ch,0cbh,02ch,053h,049h,025h,03ah	;9bad  POKE &HCB1C,SI%:
	defb 098h,00ch,01dh,0cbh,02ch,04ch,04ch,025h,03ah	;9bb6  POKE &HCB1D,LL%:
	defb 098h,00ch,01eh,0cbh,02ch,045h,053h,025h,03ah	;9bbf  POKE &HCB1E,ES%:
	defb 098h,00ch,01fh,0cbh,02ch,042h,041h,025h,03ah	;9bc8  POKE &HCB1F,BA%:
	defb 098h,00ch,020h,0cbh,02ch,044h,052h,025h,03ah	;9bd1  POKE &HCB20,DR%:
	defb 098h,00ch,021h,0cbh,02ch,044h,032h,025h,03ah	;9bda  POKE &HCB21,D2%:
	defb 098h,00ch,022h,0cbh,02ch,048h,045h,025h,03ah	;9be3  POKE &HCB22,HE%:
	defb 098h,00ch,023h,0cbh,02ch,043h,042h,025h,03ah	;9bec  POKE &HCB23,CB%:
	defb 098h,00ch,024h,0cbh,02ch,054h,045h,025h,03ah	;9bf5  POKE &HCB24,TE%:
	defb 098h,00ch,025h,0cbh,02ch,050h,025h,03ah	;9bfe  POKE &HCB25,P%:
	defb 098h,00ch,026h,0cbh,02ch,053h,045h,025h,03ah	;9c06  POKE &HCB26,SE%:
	defb 098h,00ch,027h,0cbh,02ch,053h,056h,025h,03ah	;9c0f  POKE &HCB27,SV%:
	defb 098h,00ch,028h,0cbh,02ch,057h,041h,025h,03ah	;9c18  POKE &HCB28,WA%:
	defb 098h,00ch,029h,0cbh,02ch,047h,052h,025h	;9c21  POKE &HCB29,GR%
	defb 0	;9c29

LINEA_9101:
	defw LINEA_9110,9101	;9c2a  linea 9101
	defb 098h,00ch,02ah,0cbh,02ch,044h,041h,025h,03ah	;9c2e  POKE &HCB2A,DA%:
	defb 098h,00ch,02bh,0cbh,02ch,047h,055h,025h,03ah	;9c37  POKE &HCB2B,GU%:
	defb 08eh	;9c40  RETURN
	defb 0	;9c41

; Al cargar, el camino contrario, y pantalla nueva
LINEA_9110:
	defw LINEA_9111,9110	;9c42  linea 9110
	defb 043h,04fh,025h,0efh,0ffh,097h,028h,00ch,01ah,0cbh,029h,03ah	;9c46  CO%=PEEK(&HCB1A):
	defb 052h,045h,025h,0efh,0ffh,097h,028h,00ch,01bh,0cbh,029h,03ah	;9c52  RE%=PEEK(&HCB1B):
	defb 053h,049h,025h,0efh,0ffh,097h,028h,00ch,01ch,0cbh,029h,03ah	;9c5e  SI%=PEEK(&HCB1C):
	defb 04ch,04ch,025h,0efh,0ffh,097h,028h,00ch,01dh,0cbh,029h,03ah	;9c6a  LL%=PEEK(&HCB1D):
	defb 045h,053h,025h,0efh,0ffh,097h,028h,00ch,01eh,0cbh,029h,03ah	;9c76  ES%=PEEK(&HCB1E):
	defb 042h,041h,025h,0efh,0ffh,097h,028h,00ch,01fh,0cbh,029h,03ah	;9c82  BA%=PEEK(&HCB1F):
	defb 044h,052h,025h,0efh,0ffh,097h,028h,00ch,020h,0cbh,029h,03ah	;9c8e  DR%=PEEK(&HCB20):
	defb 044h,032h,025h,0efh,0ffh,097h,028h,00ch,021h,0cbh,029h,03ah	;9c9a  D2%=PEEK(&HCB21):
	defb 048h,045h,025h,0efh,0ffh,097h,028h,00ch,022h,0cbh,029h,03ah	;9ca6  HE%=PEEK(&HCB22):
	defb 043h,042h,025h,0efh,0ffh,097h,028h,00ch,023h,0cbh,029h,03ah	;9cb2  CB%=PEEK(&HCB23):
	defb 054h,045h,025h,0efh,0ffh,097h,028h,00ch,024h,0cbh,029h,03ah	;9cbe  TE%=PEEK(&HCB24):
	defb 050h,025h,0efh,0ffh,097h,028h,00ch,025h,0cbh,029h,03ah	;9cca  P%=PEEK(&HCB25):
	defb 053h,045h,025h,0efh,0ffh,097h,028h,00ch,026h,0cbh,029h,03ah	;9cd5  SE%=PEEK(&HCB26):
	defb 053h,056h,025h,0efh,0ffh,097h,028h,00ch,027h,0cbh,029h	;9ce1  SV%=PEEK(&HCB27)
	defb 0	;9cec

LINEA_9111:
	defw LINEA_9120,9111	;9ced  linea 9111
	defb 057h,041h,025h,0efh,0ffh,097h,028h,00ch,028h,0cbh,029h,03ah	;9cf1  WA%=PEEK(&HCB28):
	defb 047h,052h,025h,0efh,0ffh,097h,028h,00ch,029h,0cbh,029h,03ah	;9cfd  GR%=PEEK(&HCB29):
	defb 044h,041h,025h,0efh,0ffh,097h,028h,00ch,02ah,0cbh,029h,03ah	;9d09  DA%=PEEK(&HCB2A):
	defb 047h,055h,025h,0efh,0ffh,097h,028h,00ch,02bh,0cbh,029h,03ah	;9d15  GU%=PEEK(&HCB2B):
	defb 041h,0efh,0ddh,011h,028h,00ch,01ch,0d6h,029h	;9d21  A=USR0(&HD61C)
	defb 0	;9d2a

; Vuelve a poner en su recuadro lo que se llevaba: 51994 es 0xCB1A
LINEA_9120:
	defw LINEA_9130,9120	;9d2b  linea 9120
	defb 082h,052h,021h,0efh,01dh,045h,051h,099h,040h,0d9h,01dh,045h,051h,099h,090h,03ah	;9d2f  FOR R!=51994 TO 51999:
	defb 08bh,0ffh,097h,028h,052h,021h,029h,0dah,020h,054h,025h,0efh,028h,052h,021h,0f2h,01dh,045h,051h,099h,030h,029h,03ah	;9d3f  IF PEEK(R!) THEN  T%=(R!-51993):
	defb 041h,0efh,0ddh,016h,028h,054h,025h,029h	;9d56  A=USR5(T%)
	defb 0	;9d5e

LINEA_9130:
	defw LINEA_9900,9130	;9d5f  linea 9130
	defb 083h,052h,021h,03ah	;9d63  NEXT R!:
	defb 041h,0efh,0ddh,011h,028h,00ch,09eh,0d7h,029h,03ah	;9d67  A=USR0(&HD79E):
	defb 089h,00eh,064h,000h	;9d71  GOTO 100
	defb 0	;9d75

; Primero vacia las teclas que hubiera ...
LINEA_9900:
	defw LINEA_9904,9900	;9d76  linea 9900
	defb 08bh,0ech,0f0h,0eeh,022h,022h,0dah,089h,00eh,0ach,026h	;9d7a  IF INKEY$<>"" THEN GOTO 9900
	defb 0	;9d85

LINEA_9904:
	defw LINEA_9905,9904	;9d86  linea 9904
	defb 03ah	;9d8a  :
	defb 08fh,0e6h	;9d8b  '
	defb 0	;9d8d

; ... y espera una nueva
LINEA_9905:
	defw LINEA_9910,9905	;9d8e  linea 9905
	defb 08bh,0ech,0efh,022h,022h,0dah,089h,00eh,0b0h,026h	;9d92  IF INKEY$="" THEN GOTO 9904
	defb 0	;9d9c

LINEA_9910:
	defw LINEA_9950,9910	;9d9d  linea 9910
	defb 08eh	;9da1  RETURN
	defb 0	;9da2

; --------------------------------------------------------------------------
; LO QUE SE REPITE
; --------------------------------------------------------------------------

; "O.K."
LINEA_9950:
	defw LINEA_9960,9950	;9da3  linea 9950
	defb 041h,0efh,0ddh,013h,028h,00fh,025h,029h,03ah	;9da7  A=USR2(37):
	defb 089h,00eh,096h,000h	;9db0  GOTO 150
	defb 0	;9db4

; "No esta aqui"
LINEA_9960:
	defw LINEA_9970,9960	;9db5  linea 9960
	defb 041h,0efh,0ddh,013h,028h,00fh,024h,029h,03ah	;9db9  A=USR2(36):
	defb 089h,00eh,096h,000h	;9dc2  GOTO 150
	defb 0	;9dc6

; "Eso no lo puedes hacer"
LINEA_9970:
	defw LINEA_9980,9970	;9dc7  linea 9970
	defb 041h,0efh,0ddh,013h,028h,00fh,026h,029h,03ah	;9dcb  A=USR2(38):
	defb 089h,00eh,096h,000h	;9dd4  GOTO 150
	defb 0	;9dd8

; "Aqui esta" y el nombre del personaje PR%
LINEA_9980:
	defw LINEA_9985,9980	;9dd9  linea 9980
	defb 041h,0efh,0ddh,013h,028h,00fh,057h,029h,03ah	;9ddd  A=USR2(87):
	defb 041h,0efh,0ddh,013h,028h,00fh,057h,0f1h,050h,052h,025h,029h,03ah	;9de6  A=USR2(87+PR%):
	defb 041h,0efh,0ddh,013h,028h,00fh,04bh,029h,03ah	;9df3  A=USR2(75):
	defb 08eh	;9dfc  RETURN
	defb 0	;9dfd

; Escribe el numero de linea L% dentro del GOTO de la linea 3. El 14 es el codigo de "viene un numero de linea": hay que
; reponerlo porque el BASIC, al ejecutarlo, lo cambia por la direccion (13)
LINEA_9985:
	defw LINEA_9990,9985	;9dfe  linea 9985
	defb 098h,00ch,01ah,080h,02ch,00fh,00eh,03ah	;9e02  POKE &H801A,14:
	defb 098h,00ch,01ch,080h,02ch,0ffh,085h,028h,04ch,025h,0f4h,01ch,000h,001h,029h,03ah	;9e0a  POKE &H801C,INT(L%/256):
	defb 098h,00ch,01bh,080h,02ch,04ch,025h,0f2h,0ffh,085h,028h,04ch,025h,0f4h,01ch,000h,001h,029h,0f3h,01ch,000h,001h,03ah	;9e1a  POKE &H801B,L%-INT(L%/256)*256:
	defb 08eh	;9e31  RETURN
	defb 0	;9e32

; Lo mismo en el GOSUB de la linea 2
LINEA_9990:
	defw LINEA_9995,9990	;9e33  linea 9990
	defb 098h,00ch,00fh,080h,02ch,00fh,00eh,03ah	;9e37  POKE &H800F,14:
	defb 098h,00ch,011h,080h,02ch,0ffh,085h,028h,04ch,025h,0f4h,01ch,000h,001h,029h,03ah	;9e3f  POKE &H8011,INT(L%/256):
	defb 098h,00ch,010h,080h,02ch,04ch,025h,0f2h,0ffh,085h,028h,04ch,025h,0f4h,01ch,000h,001h,029h,0f3h,01ch,000h,001h,03ah	;9e4f  POKE &H8010,L%-INT(L%/256)*256:
	defb 08eh	;9e66  RETURN
	defb 0	;9e67

; El error de cinta o de disco: avisa y sigue la partida
LINEA_9995:
	defw LINEA_9999,9995	;9e68  linea 9995
	defb 041h,0efh,0ddh,013h,028h,00fh,023h,029h,03ah	;9e6c  A=USR2(35):
	defb 082h,04ah,0efh,012h,0d9h,01ch,0f4h,001h,03ah	;9e75  FOR J=1 TO 500:
	defb 041h,0efh,041h,03ah	;9e7e  A=A:
	defb 083h,04ah,03ah	;9e82  NEXT J:
	defb 0a7h,00eh,096h,000h	;9e85  RESUME 150
	defb 0	;9e89

; CTRL+STOP
LINEA_9999:
	defw FIN,9999	;9e8a  linea 9999
	defb 08ah,03ah	;9e8e  RUN:
	defb 08eh	;9e90  RETURN
	defb 0	;9e91

FIN:		; un enlace a cero: se acabo el programa
	defw 0	;9e92
