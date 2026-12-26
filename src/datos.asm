; ==========================================================================
; COBRA'S ARC (Dinamic, 1986, MSX) - los textos, los dibujos y las letras (fichero DAT)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0009b


; ----------------------------------------------------------------------
; DATOS texto_0: Texto 0: "Estas en una caverna,en los subterraneos del
;   laberinto./"
;   0x009b..0x00d5  (58 bytes)

; ----------------------------------------------------------------------
; Lo que va debajo de la ROM: en la RAM de las paginas 0 y 1, desde 0x009B. Primero, los 107 textos del juego, seguidos: cada
; uno empieza con un 0xFF y se busca contando (0xCED7). Codigos: 0x0D, linea nueva; 8, un paso atras; 0x40 es la letra enie y
; 0x7F el signo de copyright (las letras, en 0x4D00).
;
; Las letras de los textos son las de la lista ASCII; una linea son 42.
; ----------------------------------------------------------------------
DATA_texto_0:
	defb 0ffh,020h,045h,073h,074h,061h,073h,020h,065h,06eh,020h,075h,06eh,061h,020h,063h,061h,076h,065h,072h,06eh,061h,02ch,065h	; 009b  . Estas en una caverna,e
	defb 06eh,020h,06ch,06fh,073h,020h,073h,075h,062h,074h,065h,072h,072h,061h,06eh,065h,06fh,073h,020h,064h,065h,06ch,020h,06ch	; 00b3  n los subterraneos del l
	defb 061h,062h,065h,072h,069h,06eh,074h,06fh,02eh,00dh	; 00cb  aberinto..

; ----------------------------------------------------------------------
; DATOS texto_1: Texto 1: "Estas en un corredor del laberinto./"
;   0x00d5..0x00fb  (38 bytes)
DATA_texto_1:
	defb 0ffh,020h,045h,073h,074h,061h,073h,020h,065h,06eh,020h,075h,06eh,020h,063h,06fh,072h,072h,065h,064h,06fh,072h,020h,064h	; 00d5  . Estas en un corredor d
	defb 065h,06ch,020h,06ch,061h,062h,065h,072h,069h,06eh,074h,06fh,02eh,00dh	; 00ed  el laberinto..

; ----------------------------------------------------------------------
; DATOS texto_2: Texto 2: "Enhorabuena, has hallado el Arca de la Cobra./"
;   0x00fb..0x012b  (48 bytes)
DATA_texto_2:
	defb 0ffh,020h,045h,06eh,068h,06fh,072h,061h,062h,075h,065h,06eh,061h,02ch,020h,068h,061h,073h,020h,068h,061h,06ch,06ch,061h	; 00fb  . Enhorabuena, has halla
	defb 064h,06fh,020h,065h,06ch,020h,041h,072h,063h,061h,020h,064h,065h,020h,06ch,061h,020h,043h,06fh,062h,072h,061h,02eh,00dh	; 0113  do el Arca de la Cobra..

; ----------------------------------------------------------------------
; DATOS texto_3: Texto 3: "El Principe Cobra te impide el paso./"
;   0x012b..0x0152  (39 bytes)
DATA_texto_3:
	defb 0ffh,020h,045h,06ch,020h,050h,072h,069h,06eh,063h,069h,070h,065h,020h,043h,06fh,062h,072h,061h,020h,074h,065h,020h,069h	; 012b  . El Principe Cobra te i
	defb 06dh,070h,069h,064h,065h,020h,065h,06ch,020h,070h,061h,073h,06fh,02eh,00dh	; 0143  mpide el paso..

; ----------------------------------------------------------------------
; DATOS texto_4: Texto 4: "Ves al Principe Cobra muerto./"
;   0x0152..0x0172  (32 bytes)
DATA_texto_4:
	defb 0ffh,020h,056h,065h,073h,020h,061h,06ch,020h,050h,072h,069h,06eh,063h,069h,070h,065h,020h,043h,06fh,062h,072h,061h,020h	; 0152  . Ves al Principe Cobra 
	defb 06dh,075h,065h,072h,074h,06fh,02eh,00dh	; 016a  muerto..

; ----------------------------------------------------------------------
; DATOS texto_5: Texto 5: "Has caido en el pozo de lodo./"
;   0x0172..0x0192  (32 bytes)
DATA_texto_5:
	defb 0ffh,020h,048h,061h,073h,020h,063h,061h,069h,064h,06fh,020h,065h,06eh,020h,065h,06ch,020h,070h,06fh,07ah,06fh,020h,064h	; 0172  . Has caido en el pozo d
	defb 065h,020h,06ch,06fh,064h,06fh,02eh,00dh	; 018a  e lodo..

; ----------------------------------------------------------------------
; DATOS texto_6: Texto 6: "Un dragon custodia la entrada del Templo Cobra./"
;   0x0192..0x01c4  (50 bytes)
DATA_texto_6:
	defb 0ffh,020h,055h,06eh,020h,064h,072h,061h,067h,06fh,06eh,020h,063h,075h,073h,074h,06fh,064h,069h,061h,020h,06ch,061h,020h	; 0192  . Un dragon custodia la 
	defb 065h,06eh,074h,072h,061h,064h,061h,020h,064h,065h,06ch,020h,054h,065h,06dh,070h,06ch,06fh,020h,043h,06fh,062h,072h,061h	; 01aa  entrada del Templo Cobra
	defb 02eh,00dh	; 01c2

; ----------------------------------------------------------------------
; DATOS texto_7: Texto 7: "Hay un dragon muerto,a los pies de la pu-erta del
;   Templo Cobra./"
;   0x01c4..0x0206  (66 bytes)
DATA_texto_7:
	defb 0ffh,020h,048h,061h,079h,020h,075h,06eh,020h,064h,072h,061h,067h,06fh,06eh,020h,06dh,075h,065h,072h,074h,06fh,02ch,061h	; 01c4  . Hay un dragon muerto,a
	defb 020h,06ch,06fh,073h,020h,070h,069h,065h,073h,020h,064h,065h,020h,06ch,061h,020h,070h,075h,02dh,065h,072h,074h,061h,020h	; 01dc   los pies de la pu-erta 
	defb 064h,065h,06ch,020h,054h,065h,06dh,070h,06ch,06fh,020h,043h,06fh,062h,072h,061h,02eh,00dh	; 01f4  del Templo Cobra..

; ----------------------------------------------------------------------
; DATOS texto_8: Texto 8: "Te encuentras en la entrada del Castillo de
;   Glouster./"
;   0x0206..0x023e  (56 bytes)
DATA_texto_8:
	defb 0ffh,020h,054h,065h,020h,065h,06eh,063h,075h,065h,06eh,074h,072h,061h,073h,020h,065h,06eh,020h,06ch,061h,020h,065h,06eh	; 0206  . Te encuentras en la en
	defb 074h,072h,061h,064h,061h,020h,064h,065h,06ch,020h,043h,061h,073h,074h,069h,06ch,06ch,06fh,020h,064h,065h,020h,047h,06ch	; 021e  trada del Castillo de Gl
	defb 06fh,075h,073h,074h,065h,072h,02eh,00dh	; 0236  ouster..

; ----------------------------------------------------------------------
; DATOS texto_9: Texto 9: "Te hallas ante el Templo Magico./"
;   0x023e..0x0261  (35 bytes)
DATA_texto_9:
	defb 0ffh,020h,054h,065h,020h,068h,061h,06ch,06ch,061h,073h,020h,061h,06eh,074h,065h,020h,065h,06ch,020h,054h,065h,06dh,070h	; 023e  . Te hallas ante el Temp
	defb 06ch,06fh,020h,04dh,061h,067h,069h,063h,06fh,02eh,00dh	; 0256  lo Magico..

; ----------------------------------------------------------------------
; DATOS texto_10: Texto 10: "Estas ante el Hechicero del Templo./"
;   0x0261..0x0287  (38 bytes)
DATA_texto_10:
	defb 0ffh,020h,045h,073h,074h,061h,073h,020h,061h,06eh,074h,065h,020h,065h,06ch,020h,048h,065h,063h,068h,069h,063h,065h,072h	; 0261  . Estas ante el Hechicer
	defb 06fh,020h,064h,065h,06ch,020h,054h,065h,06dh,070h,06ch,06fh,02eh,00dh	; 0279  o del Templo..

; ----------------------------------------------------------------------
; DATOS texto_11: Texto 11: "Ves al Hechicero muerto en el suelo./"
;   0x0287..0x02ae  (39 bytes)
DATA_texto_11:
	defb 0ffh,020h,056h,065h,073h,020h,061h,06ch,020h,048h,065h,063h,068h,069h,063h,065h,072h,06fh,020h,06dh,075h,065h,072h,074h	; 0287  . Ves al Hechicero muert
	defb 06fh,020h,065h,06eh,020h,065h,06ch,020h,073h,075h,065h,06ch,06fh,02eh,00dh	; 029f  o en el suelo..

; ----------------------------------------------------------------------
; DATOS texto_12: Texto 12: "Ves el mar ligeramente embravecido./"
;   0x02ae..0x02d4  (38 bytes)
DATA_texto_12:
	defb 0ffh,020h,056h,065h,073h,020h,065h,06ch,020h,06dh,061h,072h,020h,06ch,069h,067h,065h,072h,061h,06dh,065h,06eh,074h,065h	; 02ae  . Ves el mar ligeramente
	defb 020h,065h,06dh,062h,072h,061h,076h,065h,063h,069h,064h,06fh,02eh,00dh	; 02c6   embravecido..

; ----------------------------------------------------------------------
; DATOS texto_13: Texto 13: "Ves el mar embravecido.Se acerca un temporal./"
;   0x02d4..0x0304  (48 bytes)
DATA_texto_13:
	defb 0ffh,020h,056h,065h,073h,020h,065h,06ch,020h,06dh,061h,072h,020h,065h,06dh,062h,072h,061h,076h,065h,063h,069h,064h,06fh	; 02d4  . Ves el mar embravecido
	defb 02eh,053h,065h,020h,061h,063h,065h,072h,063h,061h,020h,075h,06eh,020h,074h,065h,06dh,070h,06fh,072h,061h,06ch,02eh,00dh	; 02ec  .Se acerca un temporal..

; ----------------------------------------------------------------------
; DATOS texto_14: Texto 14: "El temporal ha aumentado,te hundes./"
;   0x0304..0x032a  (38 bytes)
DATA_texto_14:
	defb 0ffh,020h,045h,06ch,020h,074h,065h,06dh,070h,06fh,072h,061h,06ch,020h,068h,061h,020h,061h,075h,06dh,065h,06eh,074h,061h	; 0304  . El temporal ha aumenta
	defb 064h,06fh,02ch,074h,065h,020h,068h,075h,06eh,064h,065h,073h,02eh,00dh	; 031c  do,te hundes..

; ----------------------------------------------------------------------
; DATOS texto_15: Texto 15: "Amanece.Te encuentras en una cordillera./"
;   0x032a..0x0355  (43 bytes)
DATA_texto_15:
	defb 0ffh,020h,041h,06dh,061h,06eh,065h,063h,065h,02eh,054h,065h,020h,065h,06eh,063h,075h,065h,06eh,074h,072h,061h,073h,020h	; 032a  . Amanece.Te encuentras 
	defb 065h,06eh,020h,075h,06eh,061h,020h,063h,06fh,072h,064h,069h,06ch,06ch,065h,072h,061h,02eh,00dh	; 0342  en una cordillera..

; ----------------------------------------------------------------------
; DATOS texto_16: Texto 16: "Es de dia,te hallas en la cordillera./"
;   0x0355..0x037d  (40 bytes)
DATA_texto_16:
	defb 0ffh,020h,045h,073h,020h,064h,065h,020h,064h,069h,061h,02ch,074h,065h,020h,068h,061h,06ch,06ch,061h,073h,020h,065h,06eh	; 0355  . Es de dia,te hallas en
	defb 020h,06ch,061h,020h,063h,06fh,072h,064h,069h,06ch,06ch,065h,072h,061h,02eh,00dh	; 036d   la cordillera..

; ----------------------------------------------------------------------
; DATOS texto_17: Texto 17: "Ha anochecido.Estas en la cordillera./"
;   0x037d..0x03a5  (40 bytes)
DATA_texto_17:
	defb 0ffh,020h,048h,061h,020h,061h,06eh,06fh,063h,068h,065h,063h,069h,064h,06fh,02eh,045h,073h,074h,061h,073h,020h,065h,06eh	; 037d  . Ha anochecido.Estas en
	defb 020h,06ch,061h,020h,063h,06fh,072h,064h,069h,06ch,06ch,065h,072h,061h,02eh,00dh	; 0395   la cordillera..

; ----------------------------------------------------------------------
; DATOS texto_18: Texto 18: "Estas en la orilla del mar./"
;   0x03a5..0x03c3  (30 bytes)
DATA_texto_18:
	defb 0ffh,020h,045h,073h,074h,061h,073h,020h,065h,06eh,020h,06ch,061h,020h,06fh,072h,069h,06ch,06ch,061h,020h,064h,065h,06ch	; 03a5  . Estas en la orilla del
	defb 020h,06dh,061h,072h,02eh,00dh	; 03bd

; ----------------------------------------------------------------------
; DATOS texto_19: Texto 19: "Estas en el desierto de Niobia./"
;   0x03c3..0x03e5  (34 bytes)
DATA_texto_19:
	defb 0ffh,020h,045h,073h,074h,061h,073h,020h,065h,06eh,020h,065h,06ch,020h,064h,065h,073h,069h,065h,072h,074h,06fh,020h,064h	; 03c3  . Estas en el desierto d
	defb 065h,020h,04eh,069h,06fh,062h,069h,061h,02eh,00dh	; 03db  e Niobia..

; ----------------------------------------------------------------------
; DATOS texto_20: Texto 20: "SITUACION:Hyrga-Cordillera del Himalaya-Al
;   suroeste del Templo Cobra./"
;   0x03e5..0x042c  (71 bytes)
DATA_texto_20:
	defb 0ffh,053h,049h,054h,055h,041h,043h,049h,04fh,04eh,03ah,048h,079h,072h,067h,061h,02dh,043h,06fh,072h,064h,069h,06ch,06ch	; 03e5  .SITUACION:Hyrga-Cordill
	defb 065h,072h,061h,020h,064h,065h,06ch,020h,048h,069h,06dh,061h,06ch,061h,079h,061h,02dh,041h,06ch,020h,073h,075h,072h,06fh	; 03fd  era del Himalaya-Al suro
	defb 065h,073h,074h,065h,020h,064h,065h,06ch,020h,054h,065h,06dh,070h,06ch,06fh,020h,043h,06fh,062h,072h,061h,02eh,00dh	; 0415  este del Templo Cobra..

; ----------------------------------------------------------------------
; DATOS texto_21: Texto 21: "SITUACION:Ciudad amurallada de Greystone.-Al sur
;   del Templo Cobra./"
;   0x042c..0x0470  (68 bytes)
DATA_texto_21:
	defb 0ffh,053h,049h,054h,055h,041h,043h,049h,04fh,04eh,03ah,043h,069h,075h,064h,061h,064h,020h,061h,06dh,075h,072h,061h,06ch	; 042c  .SITUACION:Ciudad amural
	defb 06ch,061h,064h,061h,020h,064h,065h,020h,047h,072h,065h,079h,073h,074h,06fh,06eh,065h,02eh,02dh,041h,06ch,020h,073h,075h	; 0444  lada de Greystone.-Al su
	defb 072h,020h,064h,065h,06ch,020h,054h,065h,06dh,070h,06ch,06fh,020h,043h,06fh,062h,072h,061h,02eh,00dh	; 045c  r del Templo Cobra..

; ----------------------------------------------------------------------
; DATOS texto_22: Texto 22: "SITUACION:Vendha-Desierto de Niobia-Al sureste
;   del Templo Cobra./"
;   0x0470..0x04b2  (66 bytes)
DATA_texto_22:
	defb 0ffh,053h,049h,054h,055h,041h,043h,049h,04fh,04eh,03ah,056h,065h,06eh,064h,068h,061h,02dh,044h,065h,073h,069h,065h,072h	; 0470  .SITUACION:Vendha-Desier
	defb 074h,06fh,020h,064h,065h,020h,04eh,069h,06fh,062h,069h,061h,02dh,041h,06ch,020h,073h,075h,072h,065h,073h,074h,065h,020h	; 0488  to de Niobia-Al sureste 
	defb 064h,065h,06ch,020h,054h,065h,06dh,070h,06ch,06fh,020h,043h,06fh,062h,072h,061h,02eh,00dh	; 04a0  del Templo Cobra..

; ----------------------------------------------------------------------
; DATOS texto_23: Texto 23: "Te hallas en el interior del Templo Magi-co./"
;   0x04b2..0x04e1  (47 bytes)
DATA_texto_23:
	defb 0ffh,020h,054h,065h,020h,068h,061h,06ch,06ch,061h,073h,020h,065h,06eh,020h,065h,06ch,020h,069h,06eh,074h,065h,072h,069h	; 04b2  . Te hallas en el interi
	defb 06fh,072h,020h,064h,065h,06ch,020h,054h,065h,06dh,070h,06ch,06fh,020h,04dh,061h,067h,069h,02dh,063h,06fh,02eh,00dh	; 04ca  or del Templo Magi-co..

; ----------------------------------------------------------------------
; DATOS texto_24: Texto 24: "Estas en el Castillo de Glouster./"
;   0x04e1..0x0505  (36 bytes)
DATA_texto_24:
	defb 0ffh,020h,045h,073h,074h,061h,073h,020h,065h,06eh,020h,065h,06ch,020h,043h,061h,073h,074h,069h,06ch,06ch,06fh,020h,064h	; 04e1  . Estas en el Castillo d
	defb 065h,020h,047h,06ch,06fh,075h,073h,074h,065h,072h,02eh,00dh	; 04f9  e Glouster..

; ----------------------------------------------------------------------
; DATOS texto_25: Texto 25: "El dragon del Castillo de Glouster no te permite
;   avanzar./"
;   0x0505..0x0541  (60 bytes)
DATA_texto_25:
	defb 0ffh,020h,045h,06ch,020h,064h,072h,061h,067h,06fh,06eh,020h,064h,065h,06ch,020h,043h,061h,073h,074h,069h,06ch,06ch,06fh	; 0505  . El dragon del Castillo
	defb 020h,064h,065h,020h,047h,06ch,06fh,075h,073h,074h,065h,072h,020h,06eh,06fh,020h,074h,065h,020h,070h,065h,072h,06dh,069h	; 051d   de Glouster no te permi
	defb 074h,065h,020h,061h,076h,061h,06eh,07ah,061h,072h,02eh,00dh	; 0535  te avanzar..

; ----------------------------------------------------------------------
; DATOS texto_26: Texto 26: "El dragon del Castillo de Glouster yace  muerto
;   en el suelo./"
;   0x0541..0x0580  (63 bytes)
DATA_texto_26:
	defb 0ffh,020h,045h,06ch,020h,064h,072h,061h,067h,06fh,06eh,020h,064h,065h,06ch,020h,043h,061h,073h,074h,069h,06ch,06ch,06fh	; 0541  . El dragon del Castillo
	defb 020h,064h,065h,020h,047h,06ch,06fh,075h,073h,074h,065h,072h,020h,079h,061h,063h,065h,020h,020h,06dh,075h,065h,072h,074h	; 0559   de Glouster yace  muert
	defb 06fh,020h,065h,06eh,020h,065h,06ch,020h,073h,075h,065h,06ch,06fh,02eh,00dh	; 0571  o en el suelo..

; ----------------------------------------------------------------------
; DATOS texto_27: Texto 27: "El Hechicero conjura contra ti,te has
;   de-sintegrado./"
;   0x0580..0x05b7  (55 bytes)
DATA_texto_27:
	defb 0ffh,020h,045h,06ch,020h,048h,065h,063h,068h,069h,063h,065h,072h,06fh,020h,063h,06fh,06eh,06ah,075h,072h,061h,020h,063h	; 0580  . El Hechicero conjura c
	defb 06fh,06eh,074h,072h,061h,020h,074h,069h,02ch,074h,065h,020h,068h,061h,073h,020h,064h,065h,02dh,073h,069h,06eh,074h,065h	; 0598  ontra ti,te has de-sinte
	defb 067h,072h,061h,064h,06fh,02eh,00dh	; 05b0

; ----------------------------------------------------------------------
; DATOS texto_28: Texto 28: "El tiempo se ha detenido,huye a toda pri-sa./"
;   0x05b7..0x05e6  (47 bytes)
DATA_texto_28:
	defb 0ffh,020h,045h,06ch,020h,074h,069h,065h,06dh,070h,06fh,020h,073h,065h,020h,068h,061h,020h,064h,065h,074h,065h,06eh,069h	; 05b7  . El tiempo se ha deteni
	defb 064h,06fh,02ch,068h,075h,079h,065h,020h,061h,020h,074h,06fh,064h,061h,020h,070h,072h,069h,02dh,073h,061h,02eh,00dh	; 05cf  do,huye a toda pri-sa..

; ----------------------------------------------------------------------
; DATOS texto_29: Texto 29: "Destruir al Hechicero lo conseguiras con el
;   tiempo./"
;   0x05e6..0x061c  (54 bytes)
DATA_texto_29:
	defb 0ffh,020h,044h,065h,073h,074h,072h,075h,069h,072h,020h,061h,06ch,020h,048h,065h,063h,068h,069h,063h,065h,072h,06fh,020h	; 05e6  . Destruir al Hechicero 
	defb 06ch,06fh,020h,063h,06fh,06eh,073h,065h,067h,075h,069h,072h,061h,073h,020h,063h,06fh,06eh,020h,065h,06ch,020h,074h,069h	; 05fe  lo conseguiras con el ti
	defb 065h,06dh,070h,06fh,02eh,00dh	; 0616

; ----------------------------------------------------------------------
; DATOS texto_30: Texto 30: "El Principe Cobra es abstemio./"
;   0x061c..0x063d  (33 bytes)
DATA_texto_30:
	defb 0ffh,020h,045h,06ch,020h,050h,072h,069h,06eh,063h,069h,070h,065h,020h,043h,06fh,062h,072h,061h,020h,065h,073h,020h,061h	; 061c  . El Principe Cobra es a
	defb 062h,073h,074h,065h,06dh,069h,06fh,02eh,00dh	; 0634  bstemio..

; ----------------------------------------------------------------------
; DATOS texto_31: Texto 31: "En el Castillo de Glouster:Nunca Se Esclarece
;   Nada Oscuro./"
;   0x063d..0x067a  (61 bytes)
DATA_texto_31:
	defb 0ffh,020h,045h,06eh,020h,065h,06ch,020h,043h,061h,073h,074h,069h,06ch,06ch,06fh,020h,064h,065h,020h,047h,06ch,06fh,075h	; 063d  . En el Castillo de Glou
	defb 073h,074h,065h,072h,03ah,04eh,075h,06eh,063h,061h,020h,053h,065h,020h,045h,073h,063h,06ch,061h,072h,065h,063h,065h,020h	; 0655  ster:Nunca Se Esclarece 
	defb 04eh,061h,064h,061h,020h,04fh,073h,063h,075h,072h,06fh,02eh,00dh	; 066d  Nada Oscuro..

; ----------------------------------------------------------------------
; DATOS texto_32: Texto 32: "Solo una puerta responde a la clave./"
;   0x067a..0x06a1  (39 bytes)
DATA_texto_32:
	defb 0ffh,020h,053h,06fh,06ch,06fh,020h,075h,06eh,061h,020h,070h,075h,065h,072h,074h,061h,020h,072h,065h,073h,070h,06fh,06eh	; 067a  . Solo una puerta respon
	defb 064h,065h,020h,061h,020h,06ch,061h,020h,063h,06ch,061h,076h,065h,02eh,00dh	; 0692  de a la clave..

; ----------------------------------------------------------------------
; DATOS texto_33: Texto 33: "Tu fuerza mistica esta muy debilitada./"
;   0x06a1..0x06ca  (41 bytes)
DATA_texto_33:
	defb 0ffh,020h,054h,075h,020h,066h,075h,065h,072h,07ah,061h,020h,06dh,069h,073h,074h,069h,063h,061h,020h,065h,073h,074h,061h	; 06a1  . Tu fuerza mistica esta
	defb 020h,06dh,075h,079h,020h,064h,065h,062h,069h,06ch,069h,074h,061h,064h,061h,02eh,00dh	; 06b9   muy debilitada..

; ----------------------------------------------------------------------
; DATOS texto_34: Texto 34: "Pulse una tecla para continuar /"
;   0x06ca..0x06ec  (34 bytes)
DATA_texto_34:
	defb 0ffh,020h,050h,075h,06ch,073h,065h,020h,075h,06eh,061h,020h,074h,065h,063h,06ch,061h,020h,070h,061h,072h,061h,020h,063h	; 06ca  . Pulse una tecla para c
	defb 06fh,06eh,074h,069h,06eh,075h,061h,072h,020h,00dh	; 06e2  ontinuar .

; ----------------------------------------------------------------------
; DATOS texto_35: Texto 35: "ERROR DE CARGA.../"
;   0x06ec..0x06ff  (19 bytes)
DATA_texto_35:
	defb 0ffh,045h,052h,052h,04fh,052h,020h,044h,045h,020h,043h,041h,052h,047h,041h,02eh,02eh,02eh,00dh	; 06ec  .ERROR DE CARGA....

; ----------------------------------------------------------------------
; DATOS texto_36: Texto 36: "No esta aqui./"
;   0x06ff..0x070f  (16 bytes)
DATA_texto_36:
	defb 0ffh,020h,04eh,06fh,020h,065h,073h,074h,061h,020h,061h,071h,075h,069h,02eh,00dh	; 06ff  . No esta aqui..

; ----------------------------------------------------------------------
; DATOS texto_37: Texto 37: "O.K./"
;   0x070f..0x0715  (6 bytes)
DATA_texto_37:
	defb 0ffh,04fh,02eh,04bh,02eh,00dh	; 070f

; ----------------------------------------------------------------------
; DATOS texto_38: Texto 38: "Eso no lo puedes hacer./"
;   0x0715..0x072e  (25 bytes)
DATA_texto_38:
	defb 0ffh,045h,073h,06fh,020h,06eh,06fh,020h,06ch,06fh,020h,070h,075h,065h,064h,065h,073h,020h,068h,061h,063h,065h,072h,02eh	; 0715  .Eso no lo puedes hacer.
	defb 00dh	; 072d

; ----------------------------------------------------------------------
; DATOS texto_39: Texto 39: "Ves"
;   0x072e..0x0734  (6 bytes)
DATA_texto_39:
	defb 0ffh,020h,056h,065h,073h,020h	; 072e

; ----------------------------------------------------------------------
; DATOS texto_40: Texto 40: "la copa de oro"
;   0x0734..0x0743  (15 bytes)
DATA_texto_40:
	defb 0ffh,06ch,061h,020h,063h,06fh,070h,061h,020h,064h,065h,020h,06fh,072h,06fh	; 0734  .la copa de oro

; ----------------------------------------------------------------------
; DATOS texto_41: Texto 41: "el reloj de arena"
;   0x0743..0x0755  (18 bytes)
DATA_texto_41:
	defb 0ffh,065h,06ch,020h,072h,065h,06ch,06fh,06ah,020h,064h,065h,020h,061h,072h,065h,06eh,061h	; 0743  .el reloj de arena

; ----------------------------------------------------------------------
; DATOS texto_42: Texto 42: "el silex"
;   0x0755..0x075e  (9 bytes)
DATA_texto_42:
	defb 0ffh,065h,06ch,020h,073h,069h,06ch,065h,078h	; 0755  .el silex

; ----------------------------------------------------------------------
; DATOS texto_43: Texto 43: "la llave"
;   0x075e..0x0767  (9 bytes)
DATA_texto_43:
	defb 0ffh,06ch,061h,020h,06ch,06ch,061h,076h,065h	; 075e  .la llave

; ----------------------------------------------------------------------
; DATOS texto_44: Texto 44: "la espada"
;   0x0767..0x0771  (10 bytes)
DATA_texto_44:
	defb 0ffh,06ch,061h,020h,065h,073h,070h,061h,064h,061h	; 0767  .la espada

; ----------------------------------------------------------------------
; DATOS texto_45: Texto 45: "la balsa"
;   0x0771..0x077a  (9 bytes)
DATA_texto_45:
	defb 0ffh,06ch,061h,020h,062h,061h,06ch,073h,061h	; 0771  .la balsa

; ----------------------------------------------------------------------
; DATOS texto_46: Texto 46: "Necesitas la llave./"
;   0x077a..0x0790  (22 bytes)
DATA_texto_46:
	defb 0ffh,020h,04eh,065h,063h,065h,073h,069h,074h,061h,073h,020h,06ch,061h,020h,06ch,06ch,061h,076h,065h,02eh,00dh	; 077a  . Necesitas la llave..

; ----------------------------------------------------------------------
; DATOS texto_47: Texto 47: "La llave se ha atascado./"
;   0x0790..0x07ab  (27 bytes)
DATA_texto_47:
	defb 0ffh,020h,04ch,061h,020h,06ch,06ch,061h,076h,065h,020h,073h,065h,020h,068h,061h,020h,061h,074h,061h,073h,063h,061h,064h	; 0790  . La llave se ha atascad
	defb 06fh,02eh,00dh	; 07a8

; ----------------------------------------------------------------------
; DATOS texto_48: Texto 48: "El dragon te lo impide./"
;   0x07ab..0x07c5  (26 bytes)
DATA_texto_48:
	defb 0ffh,020h,045h,06ch,020h,064h,072h,061h,067h,06fh,06eh,020h,074h,065h,020h,06ch,06fh,020h,069h,06dh,070h,069h,064h,065h	; 07ab  . El dragon te lo impide
	defb 02eh,00dh	; 07c3

; ----------------------------------------------------------------------
; DATOS texto_49: Texto 49: "La aventura ha llegado a su fin.Has realizado un"
;   0x07c5..0x07f8  (51 bytes)
DATA_texto_49:
	defb 0ffh,020h,04ch,061h,020h,061h,076h,065h,06eh,074h,075h,072h,061h,020h,068h,061h,020h,06ch,06ch,065h,067h,061h,064h,06fh	; 07c5  . La aventura ha llegado
	defb 020h,061h,020h,073h,075h,020h,066h,069h,06eh,02eh,048h,061h,073h,020h,072h,065h,061h,06ch,069h,07ah,061h,064h,06fh,020h	; 07dd   a su fin.Has realizado 
	defb 075h,06eh,020h	; 07f5

; ----------------------------------------------------------------------
; DATOS texto_50: Texto 50: "No veo a nadie./"
;   0x07f8..0x080a  (18 bytes)
DATA_texto_50:
	defb 0ffh,020h,04eh,06fh,020h,076h,065h,06fh,020h,061h,020h,06eh,061h,064h,069h,065h,02eh,00dh	; 07f8  . No veo a nadie..

; ----------------------------------------------------------------------
; DATOS texto_51: Texto 51: "COBRA'S ARC - (c) Luis Mezquita GRANADA
;   1986Adaptacion:Marcos Jouron  Graficos:Snatcho             DINAMIC
;   Software/"
;   0x080a..0x087d  (115 bytes)
DATA_texto_51:
	defb 0ffh,043h,04fh,042h,052h,041h,027h,053h,020h,041h,052h,043h,020h,02dh,020h,07fh,020h,04ch,075h,069h,073h,020h,04dh,065h	; 080a  .COBRA'S ARC - . Luis Me
	defb 07ah,071h,075h,069h,074h,061h,020h,047h,052h,041h,04eh,041h,044h,041h,020h,031h,039h,038h,036h,041h,064h,061h,070h,074h	; 0822  zquita GRANADA 1986Adapt
	defb 061h,063h,069h,06fh,06eh,03ah,04dh,061h,072h,063h,06fh,073h,020h,04ah,06fh,075h,072h,06fh,06eh,020h,020h,047h,072h,061h	; 083a  acion:Marcos Jouron  Gra
	defb 066h,069h,063h,06fh,073h,03ah,053h,06eh,061h,074h,063h,068h,06fh,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 0852  ficos:Snatcho           
	defb 020h,020h,044h,049h,04eh,041h,04dh,049h,043h,020h,053h,06fh,066h,074h,077h,061h,072h,065h,00dh	; 086a    DINAMIC Software.

; ----------------------------------------------------------------------
; DATOS texto_52: Texto 52: "Has caido al mar las fuertes corrientes te
;   arrastran lejos de la orilla.Estas ahogandote./"
;   0x087d..0x08d8  (91 bytes)
DATA_texto_52:
	defb 0ffh,048h,061h,073h,020h,063h,061h,069h,064h,06fh,020h,061h,06ch,020h,06dh,061h,072h,020h,06ch,061h,073h,020h,066h,075h	; 087d  .Has caido al mar las fu
	defb 065h,072h,074h,065h,073h,020h,063h,06fh,072h,072h,069h,065h,06eh,074h,065h,073h,020h,074h,065h,020h,061h,072h,072h,061h	; 0895  ertes corrientes te arra
	defb 073h,074h,072h,061h,06eh,020h,06ch,065h,06ah,06fh,073h,020h,064h,065h,020h,06ch,061h,020h,06fh,072h,069h,06ch,06ch,061h	; 08ad  stran lejos de la orilla
	defb 02eh,045h,073h,074h,061h,073h,020h,061h,068h,06fh,067h,061h,06eh,064h,06fh,074h,065h,02eh,00dh	; 08c5  .Estas ahogandote..

; ----------------------------------------------------------------------
; DATOS texto_53: Texto 53: "El dragon cae sobre ti,desgarrandote la
;   cabeza.Mueres instantaneamente./"
;   0x08d8..0x0921  (73 bytes)
DATA_texto_53:
	defb 0ffh,045h,06ch,020h,064h,072h,061h,067h,06fh,06eh,020h,063h,061h,065h,020h,073h,06fh,062h,072h,065h,020h,074h,069h,02ch	; 08d8  .El dragon cae sobre ti,
	defb 064h,065h,073h,067h,061h,072h,072h,061h,06eh,064h,06fh,074h,065h,020h,06ch,061h,020h,063h,061h,062h,065h,07ah,061h,02eh	; 08f0  desgarrandote la cabeza.
	defb 04dh,075h,065h,072h,065h,073h,020h,069h,06eh,073h,074h,061h,06eh,074h,061h,06eh,065h,061h,06dh,065h,06eh,074h,065h,02eh	; 0908  Mueres instantaneamente.
	defb 00dh	; 0920

; ----------------------------------------------------------------------
; DATOS texto_54: Texto 54: "El Principe Cobra te aprisiona y te arroja al
;   pozo de lodo./"
;   0x0921..0x095e  (61 bytes)
DATA_texto_54:
	defb 0ffh,045h,06ch,020h,050h,072h,069h,06eh,063h,069h,070h,065h,020h,043h,06fh,062h,072h,061h,020h,074h,065h,020h,061h,070h	; 0921  .El Principe Cobra te ap
	defb 072h,069h,073h,069h,06fh,06eh,061h,020h,079h,020h,074h,065h,020h,061h,072h,072h,06fh,06ah,061h,020h,061h,06ch,020h,070h	; 0939  risiona y te arroja al p
	defb 06fh,07ah,06fh,020h,064h,065h,020h,06ch,06fh,064h,06fh,02eh,00dh	; 0951  ozo de lodo..

; ----------------------------------------------------------------------
; DATOS texto_55: Texto 55: "El Principe Cobra te arrebata la copa y se la
;   bebe,cayendo fulminado./"
;   0x095e..0x09a5  (71 bytes)
DATA_texto_55:
	defb 0ffh,045h,06ch,020h,050h,072h,069h,06eh,063h,069h,070h,065h,020h,043h,06fh,062h,072h,061h,020h,074h,065h,020h,061h,072h	; 095e  .El Principe Cobra te ar
	defb 072h,065h,062h,061h,074h,061h,020h,06ch,061h,020h,063h,06fh,070h,061h,020h,079h,020h,073h,065h,020h,06ch,061h,020h,062h	; 0976  rebata la copa y se la b
	defb 065h,062h,065h,02ch,063h,061h,079h,065h,06eh,064h,06fh,020h,066h,075h,06ch,06dh,069h,06eh,061h,064h,06fh,02eh,00dh	; 098e  ebe,cayendo fulminado..

; ----------------------------------------------------------------------
; DATOS texto_56: Texto 56: "SALIDAS:"
;   0x09a5..0x09ae  (9 bytes)
DATA_texto_56:
	defb 0ffh,053h,041h,04ch,049h,044h,041h,053h,03ah	; 09a5  .SALIDAS:

; ----------------------------------------------------------------------
; DATOS texto_57: Texto 57: "Norte,"
;   0x09ae..0x09b5  (7 bytes)
DATA_texto_57:
	defb 0ffh,04eh,06fh,072h,074h,065h,02ch	; 09ae

; ----------------------------------------------------------------------
; DATOS texto_58: Texto 58: "sur,"
;   0x09b5..0x09ba  (5 bytes)
DATA_texto_58:
	defb 0ffh,073h,075h,072h,02ch	; 09b5

; ----------------------------------------------------------------------
; DATOS texto_59: Texto 59: "oeste,"
;   0x09ba..0x09c1  (7 bytes)
DATA_texto_59:
	defb 0ffh,06fh,065h,073h,074h,065h,02ch	; 09ba

; ----------------------------------------------------------------------
; DATOS texto_60: Texto 60: "este,"
;   0x09c1..0x09c7  (6 bytes)
DATA_texto_60:
	defb 0ffh,065h,073h,074h,065h,02ch	; 09c1

; ----------------------------------------------------------------------
; DATOS texto_61: Texto 61: "Ninguna"
;   0x09c7..0x09d0  (9 bytes)
DATA_texto_61:
	defb 0ffh,04eh,069h,06eh,067h,075h,06eh,061h,020h	; 09c7  .Ninguna 

; ----------------------------------------------------------------------
; DATOS texto_62: Texto 62: "No veo nada en especial./"
;   0x09d0..0x09eb  (27 bytes)
DATA_texto_62:
	defb 0ffh,020h,04eh,06fh,020h,076h,065h,06fh,020h,06eh,061h,064h,061h,020h,065h,06eh,020h,065h,073h,070h,065h,063h,069h,061h	; 09d0  . No veo nada en especia
	defb 06ch,02eh,00dh	; 09e8

; ----------------------------------------------------------------------
; DATOS texto_63: Texto 63: "El Templo Cobra esta en direccion"
;   0x09eb..0x0a0f  (36 bytes)
DATA_texto_63:
	defb 0ffh,020h,045h,06ch,020h,054h,065h,06dh,070h,06ch,06fh,020h,043h,06fh,062h,072h,061h,020h,065h,073h,074h,061h,020h,065h	; 09eb  . El Templo Cobra esta e
	defb 06eh,020h,064h,069h,072h,065h,063h,063h,069h,06fh,06eh,020h	; 0a03  n direccion 

; ----------------------------------------------------------------------
; DATOS texto_64: Texto 64: "La puerta esta cerrada./"
;   0x0a0f..0x0a29  (26 bytes)
DATA_texto_64:
	defb 0ffh,020h,04ch,061h,020h,070h,075h,065h,072h,074h,061h,020h,065h,073h,074h,061h,020h,063h,065h,072h,072h,061h,064h,061h	; 0a0f  . La puerta esta cerrada
	defb 02eh,00dh	; 0a27

; ----------------------------------------------------------------------
; DATOS texto_65: Texto 65: "No puedes avanzar en esa direccion./"
;   0x0a29..0x0a4f  (38 bytes)
DATA_texto_65:
	defb 0ffh,020h,04eh,06fh,020h,070h,075h,065h,064h,065h,073h,020h,061h,076h,061h,06eh,07ah,061h,072h,020h,065h,06eh,020h,065h	; 0a29  . No puedes avanzar en e
	defb 073h,061h,020h,064h,069h,072h,065h,063h,063h,069h,06fh,06eh,02eh,00dh	; 0a41  sa direccion..

; ----------------------------------------------------------------------
; DATOS texto_66: Texto 66: "La puerta se cierra a tus espaldas./"
;   0x0a4f..0x0a75  (38 bytes)
DATA_texto_66:
	defb 0ffh,020h,04ch,061h,020h,070h,075h,065h,072h,074h,061h,020h,073h,065h,020h,063h,069h,065h,072h,072h,061h,020h,061h,020h	; 0a4f  . La puerta se cierra a 
	defb 074h,075h,073h,020h,065h,073h,070h,061h,06ch,064h,061h,073h,02eh,00dh	; 0a67  tus espaldas..

; ----------------------------------------------------------------------
; DATOS texto_67: Texto 67: "LLevas"
;   0x0a75..0x0a7d  (8 bytes)
DATA_texto_67:
	defb 0ffh,04ch,04ch,065h,076h,061h,073h,020h	; 0a75  .LLevas 

; ----------------------------------------------------------------------
; DATOS texto_68: Texto 68: "Ves algo en el suelo./"
;   0x0a7d..0x0a94  (23 bytes)
DATA_texto_68:
	defb 0ffh,056h,065h,073h,020h,061h,06ch,067h,06fh,020h,065h,06eh,020h,065h,06ch,020h,073h,075h,065h,06ch,06fh,02eh,00dh	; 0a7d  .Ves algo en el suelo..

; ----------------------------------------------------------------------
; DATOS texto_69: Texto 69: "Teclado o Joystick Kempston (T/J)?/"
;   0x0a94..0x0ab8  (36 bytes)
DATA_texto_69:
	defb 0ffh,054h,065h,063h,06ch,061h,064h,06fh,020h,06fh,020h,04ah,06fh,079h,073h,074h,069h,063h,06bh,020h,04bh,065h,06dh,070h	; 0a94  .Teclado o Joystick Kemp
	defb 073h,074h,06fh,06eh,020h,028h,054h,02fh,04ah,029h,03fh,00dh	; 0aac  ston (T/J)?.

; ----------------------------------------------------------------------
; DATOS texto_70: Texto 70: "No llevas nada"
;   0x0ab8..0x0ac9  (17 bytes)
DATA_texto_70:
	defb 0ffh,020h,04eh,06fh,020h,06ch,06ch,065h,076h,061h,073h,020h,06eh,061h,064h,061h,020h	; 0ab8  . No llevas nada 

; ----------------------------------------------------------------------
; DATOS texto_71: Texto 71: "nor"
;   0x0ac9..0x0acd  (4 bytes)
DATA_texto_71:
	defb 0ffh,06eh,06fh,072h	; 0ac9

; ----------------------------------------------------------------------
; DATOS texto_72: Texto 72: "te"
;   0x0acd..0x0ad0  (3 bytes)
DATA_texto_72:
	defb 0ffh,074h,065h	; 0acd

; ----------------------------------------------------------------------
; DATOS texto_73: Texto 73: "<./"
;   0x0ad0..0x0ad4  (4 bytes)
DATA_texto_73:
	defb 0ffh,008h,02eh,00dh	; 0ad0

; ----------------------------------------------------------------------
; DATOS texto_74: Texto 74: "/"
;   0x0ad4..0x0ad7  (3 bytes)
DATA_texto_74:
	defb 0ffh,020h,00dh	; 0ad4

; ----------------------------------------------------------------------
; DATOS texto_75: Texto 75: "./"
;   0x0ad7..0x0ada  (3 bytes)
DATA_texto_75:
	defb 0ffh,02eh,00dh	; 0ad7

; ----------------------------------------------------------------------
; DATOS texto_76: Texto 76: "Has cogido"
;   0x0ada..0x0ae6  (12 bytes)
DATA_texto_76:
	defb 0ffh,048h,061h,073h,020h,063h,06fh,067h,069h,064h,06fh,020h	; 0ada  .Has cogido 

; ----------------------------------------------------------------------
; DATOS texto_77: Texto 77: "Hay un mensaje para ti./"
;   0x0ae6..0x0b00  (26 bytes)
DATA_texto_77:
	defb 0ffh,020h,048h,061h,079h,020h,075h,06eh,020h,06dh,065h,06eh,073h,061h,06ah,065h,020h,070h,061h,072h,061h,020h,074h,069h	; 0ae6  . Hay un mensaje para ti
	defb 02eh,00dh	; 0afe

; ----------------------------------------------------------------------
; DATOS texto_78: Texto 78: "Elimina al Principe Cobra con la copa,no
;   resistira./"
;   0x0b00..0x0b36  (54 bytes)
DATA_texto_78:
	defb 0ffh,020h,045h,06ch,069h,06dh,069h,06eh,061h,020h,061h,06ch,020h,050h,072h,069h,06eh,063h,069h,070h,065h,020h,043h,06fh	; 0b00  . Elimina al Principe Co
	defb 062h,072h,061h,020h,063h,06fh,06eh,020h,06ch,061h,020h,063h,06fh,070h,061h,02ch,06eh,06fh,020h,072h,065h,073h,069h,073h	; 0b18  bra con la copa,no resis
	defb 074h,069h,072h,061h,02eh,00dh	; 0b30

; ----------------------------------------------------------------------
; DATOS texto_79: Texto 79: "Con el silex venceras al Hechicero./"
;   0x0b36..0x0b5c  (38 bytes)
DATA_texto_79:
	defb 0ffh,020h,043h,06fh,06eh,020h,065h,06ch,020h,073h,069h,06ch,065h,078h,020h,076h,065h,06eh,063h,065h,072h,061h,073h,020h	; 0b36  . Con el silex venceras 
	defb 061h,06ch,020h,048h,065h,063h,068h,069h,063h,065h,072h,06fh,02eh,00dh	; 0b4e  al Hechicero..

; ----------------------------------------------------------------------
; DATOS texto_80: Texto 80: "Una sorpresa te espera al oeste./"
;   0x0b5c..0x0b7f  (35 bytes)
DATA_texto_80:
	defb 0ffh,020h,055h,06eh,061h,020h,073h,06fh,072h,070h,072h,065h,073h,061h,020h,074h,065h,020h,065h,073h,070h,065h,072h,061h	; 0b5c  . Una sorpresa te espera
	defb 020h,061h,06ch,020h,06fh,065h,073h,074h,065h,02eh,00dh	; 0b74   al oeste..

; ----------------------------------------------------------------------
; DATOS texto_81: Texto 81: "No vayas al norte o moriras./"
;   0x0b7f..0x0b9e  (31 bytes)
DATA_texto_81:
	defb 0ffh,020h,04eh,06fh,020h,076h,061h,079h,061h,073h,020h,061h,06ch,020h,06eh,06fh,072h,074h,065h,020h,06fh,020h,06dh,06fh	; 0b7f  . No vayas al norte o mo
	defb 072h,069h,072h,061h,073h,02eh,00dh	; 0b97

; ----------------------------------------------------------------------
; DATOS texto_82: Texto 82: "El Principe Cobra es invencible,solo el silex lo
;   matara./"
;   0x0b9e..0x0bd8  (58 bytes)
DATA_texto_82:
	defb 0ffh,045h,06ch,020h,050h,072h,069h,06eh,063h,069h,070h,065h,020h,043h,06fh,062h,072h,061h,020h,065h,073h,020h,069h,06eh	; 0b9e  .El Principe Cobra es in
	defb 076h,065h,06eh,063h,069h,062h,06ch,065h,02ch,073h,06fh,06ch,06fh,020h,065h,06ch,020h,073h,069h,06ch,065h,078h,020h,06ch	; 0bb6  vencible,solo el silex l
	defb 06fh,020h,06dh,061h,074h,061h,072h,061h,02eh,00dh	; 0bce  o matara..

; ----------------------------------------------------------------------
; DATOS texto_83: Texto 83: "Busca el reloj de arena./"
;   0x0bd8..0x0bf3  (27 bytes)
DATA_texto_83:
	defb 0ffh,020h,042h,075h,073h,063h,061h,020h,065h,06ch,020h,072h,065h,06ch,06fh,06ah,020h,064h,065h,020h,061h,072h,065h,06eh	; 0bd8  . Busca el reloj de aren
	defb 061h,02eh,00dh	; 0bf0

; ----------------------------------------------------------------------
; DATOS texto_84: Texto 84: "El reloj de arena me ha servido para con-seguir
;   la llave.Ahora cogela./"
;   0x0bf3..0x0c3c  (73 bytes)
DATA_texto_84:
	defb 0ffh,020h,045h,06ch,020h,072h,065h,06ch,06fh,06ah,020h,064h,065h,020h,061h,072h,065h,06eh,061h,020h,06dh,065h,020h,068h	; 0bf3  . El reloj de arena me h
	defb 061h,020h,073h,065h,072h,076h,069h,064h,06fh,020h,070h,061h,072h,061h,020h,063h,06fh,06eh,02dh,073h,065h,067h,075h,069h	; 0c0b  a servido para con-segui
	defb 072h,020h,06ch,061h,020h,06ch,06ch,061h,076h,065h,02eh,041h,068h,06fh,072h,061h,020h,063h,06fh,067h,065h,06ch,061h,02eh	; 0c23  r la llave.Ahora cogela.
	defb 00dh	; 0c3b

; ----------------------------------------------------------------------
; DATOS texto_85: Texto 85: "Gurka te ha quitado la llave y ha huido./"
;   0x0c3c..0x0c67  (43 bytes)
DATA_texto_85:
	defb 0ffh,020h,047h,075h,072h,06bh,061h,020h,074h,065h,020h,068h,061h,020h,071h,075h,069h,074h,061h,064h,06fh,020h,06ch,061h	; 0c3c  . Gurka te ha quitado la
	defb 020h,06ch,06ch,061h,076h,065h,020h,079h,020h,068h,061h,020h,068h,075h,069h,064h,06fh,02eh,00dh	; 0c54   llave y ha huido..

; ----------------------------------------------------------------------
; DATOS texto_86: Texto 86: "Has recuperado la llave./"
;   0x0c67..0x0c82  (27 bytes)
DATA_texto_86:
	defb 0ffh,020h,048h,061h,073h,020h,072h,065h,063h,075h,070h,065h,072h,061h,064h,06fh,020h,06ch,061h,020h,06ch,06ch,061h,076h	; 0c67  . Has recuperado la llav
	defb 065h,02eh,00dh	; 0c7f

; ----------------------------------------------------------------------
; DATOS texto_87: Texto 87: "Aqui esta"
;   0x0c82..0x0c8e  (12 bytes)
DATA_texto_87:
	defb 0ffh,020h,041h,071h,075h,069h,020h,065h,073h,074h,061h,020h	; 0c82  . Aqui esta 

; ----------------------------------------------------------------------
; DATOS texto_88: Texto 88: "Servax,el enano verde"
;   0x0c8e..0x0ca4  (22 bytes)
DATA_texto_88:
	defb 0ffh,053h,065h,072h,076h,061h,078h,02ch,065h,06ch,020h,065h,06eh,061h,06eh,06fh,020h,076h,065h,072h,064h,065h	; 0c8e  .Servax,el enano verde

; ----------------------------------------------------------------------
; DATOS texto_89: Texto 89: "Sivilix,el enano purpura"
;   0x0ca4..0x0cbd  (25 bytes)
DATA_texto_89:
	defb 0ffh,053h,069h,076h,069h,06ch,069h,078h,02ch,065h,06ch,020h,065h,06eh,061h,06eh,06fh,020h,070h,075h,072h,070h,075h,072h	; 0ca4  .Sivilix,el enano purpur
	defb 061h	; 0cbc

; ----------------------------------------------------------------------
; DATOS texto_90: Texto 90: "Wambel,sen~or de las lluvias"
;   0x0cbd..0x0cd9  (28 bytes)
DATA_texto_90:
	defb 0ffh,057h,061h,06dh,062h,065h,06ch,02ch,073h,065h,040h,06fh,072h,020h,064h,065h,020h,06ch,061h,073h,020h,06ch,06ch,075h	; 0cbd  .Wambel,se@or de las llu
	defb 076h,069h,061h,073h	; 0cd5

; ----------------------------------------------------------------------
; DATOS texto_91: Texto 91: "Graudler,el filosofo"
;   0x0cd9..0x0cee  (21 bytes)
DATA_texto_91:
	defb 0ffh,047h,072h,061h,075h,064h,06ch,065h,072h,02ch,065h,06ch,020h,066h,069h,06ch,06fh,073h,06fh,066h,06fh	; 0cd9  .Graudler,el filosofo

; ----------------------------------------------------------------------
; DATOS texto_92: Texto 92: "Dragora,la hechicera"
;   0x0cee..0x0d03  (21 bytes)
DATA_texto_92:
	defb 0ffh,044h,072h,061h,067h,06fh,072h,061h,02ch,06ch,061h,020h,068h,065h,063h,068h,069h,063h,065h,072h,061h	; 0cee  .Dragora,la hechicera

; ----------------------------------------------------------------------
; DATOS texto_93: Texto 93: "Gurka,el barbaro"
;   0x0d03..0x0d14  (17 bytes)
DATA_texto_93:
	defb 0ffh,047h,075h,072h,06bh,061h,02ch,065h,06ch,020h,062h,061h,072h,062h,061h,072h,06fh	; 0d03  .Gurka,el barbaro

; ----------------------------------------------------------------------
; DATOS texto_94: Texto 94: "Servax dice:/"
;   0x0d14..0x0d23  (15 bytes)
DATA_texto_94:
	defb 0ffh,020h,053h,065h,072h,076h,061h,078h,020h,064h,069h,063h,065h,03ah,00dh	; 0d14  . Servax dice:.

; ----------------------------------------------------------------------
; DATOS texto_95: Texto 95: "Sivilix dice:/"
;   0x0d23..0x0d33  (16 bytes)
DATA_texto_95:
	defb 0ffh,020h,053h,069h,076h,069h,06ch,069h,078h,020h,064h,069h,063h,065h,03ah,00dh	; 0d23  . Sivilix dice:.

; ----------------------------------------------------------------------
; DATOS texto_96: Texto 96: "Wambel dice:/"
;   0x0d33..0x0d42  (15 bytes)
DATA_texto_96:
	defb 0ffh,020h,057h,061h,06dh,062h,065h,06ch,020h,064h,069h,063h,065h,03ah,00dh	; 0d33  . Wambel dice:.

; ----------------------------------------------------------------------
; DATOS texto_97: Texto 97: "Graudler dice:/"
;   0x0d42..0x0d53  (17 bytes)
DATA_texto_97:
	defb 0ffh,020h,047h,072h,061h,075h,064h,06ch,065h,072h,020h,064h,069h,063h,065h,03ah,00dh	; 0d42  . Graudler dice:.

; ----------------------------------------------------------------------
; DATOS texto_98: Texto 98: "Dragora dice:/"
;   0x0d53..0x0d63  (16 bytes)
DATA_texto_98:
	defb 0ffh,020h,044h,072h,061h,067h,06fh,072h,061h,020h,064h,069h,063h,065h,03ah,00dh	; 0d53  . Dragora dice:.

; ----------------------------------------------------------------------
; DATOS texto_99: Texto 99: "Gurka dice:/"
;   0x0d63..0x0d71  (14 bytes)
DATA_texto_99:
	defb 0ffh,020h,047h,075h,072h,06bh,061h,020h,064h,069h,063h,065h,03ah,00dh	; 0d63  . Gurka dice:.

; ----------------------------------------------------------------------
; DATOS texto_100: Texto 100: "El poder del Principe Cobra es inmenso,tu
;   fuerza mistica te ayudara a encontrar la forma de vencerle./"
;   0x0d71..0x0dd9  (104 bytes)
DATA_texto_100:
	defb 0ffh,020h,045h,06ch,020h,070h,06fh,064h,065h,072h,020h,064h,065h,06ch,020h,050h,072h,069h,06eh,063h,069h,070h,065h,020h	; 0d71  . El poder del Principe 
	defb 043h,06fh,062h,072h,061h,020h,065h,073h,020h,069h,06eh,06dh,065h,06eh,073h,06fh,02ch,074h,075h,020h,066h,075h,065h,072h	; 0d89  Cobra es inmenso,tu fuer
	defb 07ah,061h,020h,06dh,069h,073h,074h,069h,063h,061h,020h,074h,065h,020h,061h,079h,075h,064h,061h,072h,061h,020h,061h,020h	; 0da1  za mistica te ayudara a 
	defb 065h,06eh,063h,06fh,06eh,074h,072h,061h,072h,020h,06ch,061h,020h,066h,06fh,072h,06dh,061h,020h,064h,065h,020h,076h,065h	; 0db9  encontrar la forma de ve
	defb 06eh,063h,065h,072h,06ch,065h,02eh,00dh	; 0dd1  ncerle..

; ----------------------------------------------------------------------
; DATOS texto_101: Texto 101: "Has matado a"
;   0x0dd9..0x0de8  (15 bytes)
DATA_texto_101:
	defb 0ffh,020h,048h,061h,073h,020h,06dh,061h,074h,061h,064h,06fh,020h,061h,020h	; 0dd9  . Has matado a 

; ----------------------------------------------------------------------
; DATOS texto_102: Texto 102: "La maldicion del enano"
;   0x0de8..0x0e01  (25 bytes)
DATA_texto_102:
	defb 0ffh,020h,04ch,061h,020h,06dh,061h,06ch,064h,069h,063h,069h,06fh,06eh,020h,064h,065h,06ch,020h,065h,06eh,061h,06eh,06fh	; 0de8  . La maldicion del enano
	defb 020h	; 0e00

; ----------------------------------------------------------------------
; DATOS texto_103: Texto 103: "verde"
;   0x0e01..0x0e07  (6 bytes)
DATA_texto_103:
	defb 0ffh,076h,065h,072h,064h,065h	; 0e01

; ----------------------------------------------------------------------
; DATOS texto_104: Texto 104: "purpura"
;   0x0e07..0x0e0f  (8 bytes)
DATA_texto_104:
	defb 0ffh,070h,075h,072h,070h,075h,072h,061h	; 0e07  .purpura

; ----------------------------------------------------------------------
; DATOS texto_105: Texto 105: "cae sobre ti./"
;   0x0e0f..0x0e1f  (16 bytes)
DATA_texto_105:
	defb 0ffh,020h,063h,061h,065h,020h,073h,06fh,062h,072h,065h,020h,074h,069h,02eh,00dh	; 0e0f  . cae sobre ti..

; ----------------------------------------------------------------------
; DATOS texto_106: Texto 106: "ira para entrar en el Templo./"
;   0x0e1f..0x0e3e  (31 bytes)
DATA_texto_106:
	defb 0ffh,069h,072h,061h,020h,070h,061h,072h,061h,020h,065h,06eh,074h,072h,061h,072h,020h,065h,06eh,020h,065h,06ch,020h,054h	; 0e1f  .ira para entrar en el T
	defb 065h,06dh,070h,06ch,06fh,02eh,00dh	; 0e37

; ----------------------------------------------------------------------
; DATOS fin_de_los_textos: El 0xFF que cierra el ultimo
;   0x0e3e..0x0e3f  (1 bytes)
DATA_fin_de_los_textos:
	defb 0ffh	; 0e3e

; ----------------------------------------------------------------------
; DATOS sonidos_de_las_letras: Donde esta el sonido de cada letra, de la A a
;   la Z. La C y la Z comparten el suyo, igual que la K y la Q, y la H (la
;   che) y la X
;   0x0e3f..0x0e73  (52 bytes)

; ----------------------------------------------------------------------
; La voz (0xCDD3): un sonido por letra. Cada sonido son las veces que se repite, cuantas parejas tiene (dos bytes) y las parejas:
; vueltas con el altavoz arriba y vueltas con el altavoz abajo (un 0 abajo son 256).
; Las cuentas de parejas de D, H, K, S, T, F y G no casan del todo con donde empieza el sonido siguiente: unas se quedan cortas y otras
; leen los primeros bytes del que viene detras.
; ----------------------------------------------------------------------
DATA_sonidos_de_las_letras:
	defw 00e73h,00f72h,011c5h,0116ch	; 0e3f  -> DATA_sonido_A DATA_sonido_B DATA_sonido_CZ DATA_sonido_D
	defw 00efeh,01493h,015b7h,0129bh	; 0e47  -> DATA_sonido_E DATA_sonido_F DATA_sonido_G DATA_sonido_HX
	defw 00f17h,015d8h,01093h,01548h	; 0e4f  -> DATA_sonido_I DATA_sonido_J DATA_sonido_KQ DATA_sonido_L
	defw 01060h,00fcdh,00e84h,00f2fh	; 0e57  -> DATA_sonido_M DATA_sonido_N DATA_sonido_O DATA_sonido_P
	defw 01093h,00fa0h,00e8dh,0140eh	; 0e5f  -> DATA_sonido_KQ DATA_sonido_R DATA_sonido_S DATA_sonido_T
	defw 00f28h,010e4h,00f97h,0129bh	; 0e67  -> DATA_sonido_U DATA_sonido_V DATA_sonido_W DATA_sonido_HX
	defw 0128ah,011c5h	; 0e6f  -> DATA_sonido_Y DATA_sonido_CZ

; ----------------------------------------------------------------------
; DATOS sonido_A: La A: 7 parejas, 13 veces
;   0x0e73..0x0e84  (17 bytes)
DATA_sonido_A:
	defb 00dh,007h,000h	; 0e73
	defb 014h,022h,017h,023h,007h,04eh,014h,02ch,01dh,03ah,017h,02dh,012h,00fh	; 0e76  .".#.N.,.:.-..

; ----------------------------------------------------------------------
; DATOS sonido_O: La O: 3 parejas, 14 veces
;   0x0e84..0x0e8d  (9 bytes)
DATA_sonido_O:
	defb 00eh,003h,000h	; 0e84
	defb 017h,062h,01dh,083h,01bh,0a2h	; 0e87

; ----------------------------------------------------------------------
; DATOS sonido_S: La S: 50 parejas, 10 veces
;   0x0e8d..0x0ef4  (103 bytes)
DATA_sonido_S:
	defb 00ah,032h,000h	; 0e8d
	defb 003h,007h,004h,009h,002h,009h,002h,007h,002h,008h,001h,00ch,002h,00dh,004h,007h	; 0e90  ................
	defb 005h,009h,004h,011h,000h,007h,004h,009h,003h,00ch,001h,017h,003h,007h,005h,006h	; 0ea0  ................
	defb 005h,005h,002h,00ah,000h,009h,003h,017h,001h,006h,004h,00ch,001h,007h,004h,015h	; 0eb0  ................
	defb 003h,01fh,004h,008h,005h,00ah,003h,00dh,002h,00ah,000h,004h,001h,008h,004h,009h	; 0ec0  ................
	defb 003h,008h,004h,020h,002h,009h,004h,007h,004h,007h,004h,008h,004h,008h,000h,00eh	; 0ed0  ... ............
	defb 003h,006h,007h,008h,004h,009h,004h,00ch,004h,00ah,003h,007h,003h,013h,003h,019h	; 0ee0  ................
	defb 003h,008h,001h,020h	; 0ef0

; ----------------------------------------------------------------------
; DATOS sobra_0EF4: 10 bytes entre dos sonidos que la voz no llega a leer
;   0x0ef4..0x0efe  (10 bytes)
DATA_sobra_0EF4:
	defb 03eh,03eh,032h,02bh,0f6h,03ch,032h,036h,0f6h,0c9h	; 0ef4  >>2+.<26..

; ----------------------------------------------------------------------
; DATOS sonido_E: La E: 11 parejas, 13 veces
;   0x0efe..0x0f17  (25 bytes)
DATA_sonido_E:
	defb 00dh,00bh,000h	; 0efe
	defb 005h,05dh,00dh,006h,017h,06eh,007h,013h,006h,013h,00ah,00dh,016h,00eh,008h,012h	; 0f01  .]...n..........
	defb 007h,016h,009h,00bh,016h,00ch	; 0f11

; ----------------------------------------------------------------------
; DATOS sonido_I: La I: 7 parejas, 13 veces
;   0x0f17..0x0f28  (17 bytes)
DATA_sonido_I:
	defb 00dh,007h,000h	; 0f17
	defb 00ah,0c1h,013h,003h,014h,051h,003h,00dh,006h,064h,00ah,006h,010h,009h	; 0f1a  .....Q...d....

; ----------------------------------------------------------------------
; DATOS sonido_U: La U: 2 parejas, 18 veces
;   0x0f28..0x0f2f  (7 bytes)
DATA_sonido_U:
	defb 012h,002h,000h	; 0f28
	defb 01bh,095h,021h,07fh	; 0f2b

; ----------------------------------------------------------------------
; DATOS sonido_P: La P: 32 parejas, 1 vez
;   0x0f2f..0x0f72  (67 bytes)
DATA_sonido_P:
	defb 001h,020h,000h	; 0f2f
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 0f32  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 0f42  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0a1h,018h,0ffh,000h,0e5h,000h,013h	; 0f52  ................
	defb 024h,040h,000h,049h,024h,099h,011h,00ah,006h,054h,015h,00fh,005h,06ah,017h,029h	; 0f62  $@.I$....T...j.)

; ----------------------------------------------------------------------
; DATOS sonido_B: La B: 17 parejas, 1 vez
;   0x0f72..0x0f97  (37 bytes)
DATA_sonido_B:
	defb 001h,011h,000h	; 0f72
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0a1h,018h,0ffh,000h,0e5h	; 0f75  ................
	defb 000h,013h,024h,040h,000h,049h,024h,099h,011h,00ah,006h,054h,015h,00fh,005h,06ah	; 0f85  ..$@.I$....T...j
	defb 017h,029h	; 0f95

; ----------------------------------------------------------------------
; DATOS sonido_W: La W: 3 parejas, 9 veces
;   0x0f97..0x0fa0  (9 bytes)
DATA_sonido_W:
	defb 009h,003h,000h	; 0f97
	defb 01ch,01bh,019h,094h,02ch,0b9h	; 0f9a

; ----------------------------------------------------------------------
; DATOS sonido_R: La R: 21 parejas, 1 vez
;   0x0fa0..0x0fcd  (45 bytes)
DATA_sonido_R:
	defb 001h,015h,000h	; 0fa0
	defb 001h,044h,022h,0e0h,00ah,012h,002h,002h,001h,004h,007h,03bh,008h,0b3h,020h,051h	; 0fa3  .D"........;.. Q
	defb 028h,05eh,007h,007h,01fh,01ah,008h,021h,006h,0afh,020h,058h,02fh,06ah,01dh,0e2h	; 0fb3  (^.....!.. X/j..
	defb 01dh,060h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 0fc3  .`........

; ----------------------------------------------------------------------
; DATOS sonido_N: La N: 72 parejas, 1 vez
;   0x0fcd..0x1060  (147 bytes)
DATA_sonido_N:
	defb 001h,048h,000h	; 0fcd
	defb 009h,006h,00dh,012h,010h,020h,008h,080h,006h,022h,009h,020h,00ch,082h,00dh,01eh	; 0fd0  ..... ...". ....
	defb 00eh,042h,009h,022h,009h,026h,009h,010h,009h,014h,012h,01eh,00ch,084h,004h,022h	; 0fe0  .B.".&........."
	defb 009h,020h,00dh,01ah,002h,058h,008h,02ch,006h,040h,009h,020h,00dh,022h,008h,00eh	; 0ff0  . ...X.,.@. ."..
	defb 009h,006h,00dh,012h,010h,020h,008h,080h,006h,022h,009h,020h,00ch,082h,00dh,01eh	; 1000  ..... ...". ....
	defb 00eh,042h,009h,022h,009h,026h,009h,010h,009h,014h,012h,01eh,00ch,084h,004h,022h	; 1010  .B.".&........."
	defb 009h,020h,00dh,01ah,002h,058h,008h,02ch,006h,040h,009h,020h,00dh,022h,008h,00eh	; 1020  . ...X.,.@. ."..
	defb 009h,006h,00dh,012h,010h,020h,008h,080h,006h,022h,009h,020h,00ch,082h,00dh,01eh	; 1030  ..... ...". ....
	defb 00eh,042h,009h,022h,009h,026h,009h,010h,009h,014h,012h,01eh,00ch,084h,004h,022h	; 1040  .B.".&........."
	defb 009h,020h,00dh,01ah,002h,058h,008h,02ch,006h,040h,009h,020h,00dh,022h,008h,00eh	; 1050  . ...X.,.@. ."..

; ----------------------------------------------------------------------
; DATOS sonido_M: La M: 24 parejas, 6 veces
;   0x1060..0x1093  (51 bytes)
DATA_sonido_M:
	defb 006h,018h,000h	; 1060
	defb 009h,006h,00dh,012h,010h,020h,008h,080h,006h,022h,009h,020h,00ch,082h,00dh,01eh	; 1063  ..... ...". ....
	defb 00eh,042h,009h,022h,009h,026h,009h,010h,009h,014h,012h,01eh,00ch,084h,004h,022h	; 1073  .B.".&........."
	defb 009h,020h,00dh,01ah,002h,058h,008h,02ch,006h,040h,009h,020h,00dh,022h,008h,00eh	; 1083  . ...X.,.@. ."..

; ----------------------------------------------------------------------
; DATOS sonido_KQ: La k (C, K y Q): 44 parejas, 1 vez; se lee hasta 0x10ED,
;   dentro del sonido siguiente
;   0x1093..0x10e4  (81 bytes)
DATA_sonido_KQ:
	defb 001h,02ch,000h	; 1093
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 1096  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 10a6  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,001h,041h,014h,028h,00dh,02ah,00ch,005h	; 10b6  .........A.(.*..
	defb 001h,021h,011h,02eh,006h,02fh,007h,02dh,00bh,0e9h,007h,006h,006h,01eh,016h,029h	; 10c6  .!.../.-.......)
	defb 00eh,023h,018h,01fh,00fh,01dh,019h,025h,01bh,01bh,015h,020h,0e1h,0c9h	; 10d6  .#.....%... ..

; ----------------------------------------------------------------------
; DATOS sonido_V: La V: 65 parejas, 1 vez
;   0x10e4..0x1169  (133 bytes)
DATA_sonido_V:
	defb 001h,041h,000h	; 10e4
	defb 000h,0b4h,000h,0ffh,000h,0cbh,001h,021h,000h,09ch,000h,01dh,000h,035h,001h,04dh	; 10e7  .......!.....5.M
	defb 000h,02fh,000h,038h,001h,048h,000h,01bh,000h,0a4h,001h,014h,000h,013h,002h,034h	; 10f7  ./.8.H.........4
	defb 002h,00fh,001h,01ah,000h,007h,000h,026h,002h,048h,001h,02eh,000h,00dh,002h,018h	; 1107  .......&.H......
	defb 000h,015h,000h,01ch,003h,020h,002h,058h,003h,010h,003h,004h,002h,007h,003h,012h	; 1117  ..... .X........
	defb 000h,005h,003h,011h,002h,01ah,001h,03dh,003h,016h,000h,006h,003h,00fh,003h,016h	; 1127  .......=........
	defb 000h,005h,000h,006h,000h,035h,000h,026h,002h,013h,001h,00eh,001h,006h,002h,04bh	; 1137  .....5.&.......K
	defb 002h,050h,001h,015h,000h,045h,000h,042h,002h,004h,002h,049h,007h,006h,001h,029h	; 1147  .P...E.B...I...)
	defb 002h,0eah,00eh,033h,005h,001h,003h,007h,002h,005h,005h,006h,004h,004h,001h,0a6h	; 1157  ...3............
	defb 00dh,0cch	; 1167

; ----------------------------------------------------------------------
; DATOS sobra_1169: 3 bytes entre dos sonidos que la voz no llega a leer
;   0x1169..0x116c  (3 bytes)
DATA_sobra_1169:
	defb 03eh,003h,00eh	; 1169

; ----------------------------------------------------------------------
; DATOS sonido_D: La D: 43 parejas, 1 vez
;   0x116c..0x11c5  (89 bytes)
DATA_sonido_D:
	defb 001h,02bh,000h	; 116c
	defb 000h,061h,006h,06ah,006h,01dh,009h,01fh,00ah,00fh,002h,012h,002h,011h,006h,011h	; 116f  .a.j............
	defb 002h,02ah,000h,010h,008h,00dh,007h,00eh,005h,010h,006h,09bh,000h,01eh,007h,024h	; 117f  .*.............$
	defb 002h,010h,008h,011h,008h,012h,00ah,018h,00ah,034h,001h,000h,000h,042h,008h,00eh	; 118f  .........4...B..
	defb 020h,012h,003h,00fh,000h,05dh,008h,001h,000h,002h,00eh,006h,005h,069h,002h,058h	; 119f   ....].......i.X
	defb 028h,07eh,02ah,0ach,024h,0b6h,027h,055h,007h,041h,001h,01ch,002h,004h,005h,004h	; 11af  (~*.$.'U.A......
	defb 000h,070h,030h,097h,023h,092h	; 11bf

; ----------------------------------------------------------------------
; DATOS sonido_CZ: La z (C delante de E o I, y Z): 97 parejas, 2 veces
;   0x11c5..0x128a  (197 bytes)
DATA_sonido_CZ:
	defb 002h,061h,000h	; 11c5
	defb 000h,026h,002h,016h,002h,02bh,001h,038h,001h,027h,001h,016h,001h,003h,005h,046h	; 11c8  .&...+.8.'.....F
	defb 002h,003h,002h,00ch,001h,015h,001h,005h,001h,01bh,001h,03eh,002h,025h,009h,012h	; 11d8  ...........>.%..
	defb 001h,004h,001h,004h,002h,00bh,001h,011h,001h,005h,001h,041h,001h,004h,007h,033h	; 11e8  ...........A...3
	defb 001h,034h,001h,006h,001h,014h,001h,006h,001h,014h,001h,052h,001h,005h,001h,012h	; 11f8  .4.........R....
	defb 001h,015h,001h,040h,001h,024h,001h,01fh,001h,0c4h,001h,07ah,001h,010h,001h,038h	; 1208  ...@.$.....z...8
	defb 001h,006h,001h,088h,001h,015h,002h,004h,001h,065h,001h,01fh,001h,017h,001h,028h	; 1218  .........e.....(
	defb 001h,006h,001h,024h,001h,007h,001h,006h,003h,038h,001h,004h,002h,02ah,001h,00bh	; 1228  ...$.....8...*..
	defb 001h,00eh,001h,004h,001h,033h,001h,01ch,002h,060h,002h,003h,001h,00eh,002h,006h	; 1238  .....3...`......
	defb 001h,055h,001h,012h,004h,001h,002h,00dh,001h,015h,002h,0fch,003h,014h,002h,003h	; 1248  .U..............
	defb 003h,05eh,002h,028h,001h,03fh,001h,007h,001h,004h,001h,00ch,001h,050h,001h,005h	; 1258  .^.(.?.......P..
	defb 001h,00dh,001h,004h,001h,028h,001h,00eh,001h,013h,004h,004h,001h,009h,002h,001h	; 1268  .....(..........
	defb 004h,014h,001h,03eh,001h,013h,001h,006h,002h,048h,001h,06eh,005h,024h,001h,014h	; 1278  ...>.....H.n.$..
	defb 001h,01ch	; 1288

; ----------------------------------------------------------------------
; DATOS sonido_Y: La y (tambien LL): 7 parejas, 9 veces
;   0x128a..0x129b  (17 bytes)
DATA_sonido_Y:
	defb 009h,007h,000h	; 128a
	defb 00ah,0c1h,013h,003h,014h,051h,003h,00dh,006h,064h,00ah,006h,010h,009h	; 128d  .....Q...d....

; ----------------------------------------------------------------------
; DATOS sonido_HX: La che (H detras de C, y X): 186 parejas, 1 vez; se lee
;   hasta 0x1411, dentro del sonido siguiente
;   0x129b..0x140e  (371 bytes)
DATA_sonido_HX:
	defb 001h,0bah,000h	; 129b
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 129e  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 12ae  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 12be  ................
	defb 000h,0ffh,001h,041h,014h,028h,00dh,02ah,00ch,005h,001h,021h,011h,02eh,006h,02fh	; 12ce  ...A.(.*...!.../
	defb 007h,02dh,00bh,0e9h,007h,006h,006h,01eh,016h,029h,00eh,023h,018h,01fh,00fh,01dh	; 12de  .-.......).#....
	defb 019h,025h,01bh,01bh,015h,020h,003h,007h,004h,009h,002h,009h,002h,007h,002h,008h	; 12ee  .%... ..........
	defb 001h,00ch,002h,00dh,004h,007h,005h,009h,004h,011h,000h,007h,004h,009h,003h,00ch	; 12fe  ................
	defb 001h,017h,003h,007h,005h,006h,005h,005h,002h,00ah,000h,009h,003h,017h,001h,006h	; 130e  ................
	defb 004h,00ch,001h,007h,004h,015h,003h,01fh,004h,008h,005h,00ah,003h,00dh,002h,00ah	; 131e  ................
	defb 000h,004h,001h,008h,004h,009h,003h,008h,004h,020h,002h,009h,004h,007h,004h,007h	; 132e  ......... ......
	defb 004h,008h,004h,008h,000h,00eh,003h,006h,007h,008h,004h,009h,004h,00ch,004h,00ah	; 133e  ................
	defb 003h,007h,003h,013h,003h,007h,004h,009h,002h,009h,002h,007h,002h,008h,001h,00ch	; 134e  ................
	defb 002h,00dh,004h,007h,005h,009h,004h,011h,000h,007h,004h,009h,003h,00ch,001h,017h	; 135e  ................
	defb 003h,007h,005h,006h,005h,005h,002h,00ah,000h,009h,003h,017h,001h,006h,004h,00ch	; 136e  ................
	defb 001h,007h,004h,015h,003h,01fh,004h,008h,005h,00ah,003h,00dh,002h,00ah,000h,004h	; 137e  ................
	defb 001h,008h,004h,009h,003h,008h,004h,020h,002h,009h,004h,007h,004h,007h,004h,008h	; 138e  ....... ........
	defb 004h,008h,000h,00eh,003h,006h,007h,008h,004h,009h,004h,00ch,004h,00ah,003h,007h	; 139e  ................
	defb 003h,013h,003h,007h,004h,009h,002h,009h,002h,007h,002h,008h,001h,00ch,002h,00dh	; 13ae  ................
	defb 004h,007h,005h,009h,004h,011h,000h,007h,004h,009h,003h,00ch,001h,017h,003h,007h	; 13be  ................
	defb 005h,006h,005h,005h,002h,00ah,000h,009h,003h,017h,001h,006h,004h,00ch,001h,007h	; 13ce  ................
	defb 004h,015h,003h,01fh,004h,008h,005h,00ah,003h,00dh,002h,00ah,000h,004h,001h,008h	; 13de  ................
	defb 004h,009h,003h,008h,004h,020h,002h,009h,004h,007h,004h,007h,004h,008h,004h,008h	; 13ee  ..... ..........
	defb 000h,00eh,003h,006h,007h,008h,004h,009h,004h,00ch,004h,00ah,003h,007h,003h,013h	; 13fe  ................

; ----------------------------------------------------------------------
; DATOS sonido_T: La T: 65 parejas, 1 vez
;   0x140e..0x1493  (133 bytes)
DATA_sonido_T:
	defb 001h,041h,000h	; 140e
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 1411  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 1421  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0e8h,008h,018h,00bh,00fh,006h,00fh	; 1431  ................
	defb 009h,010h,00ah,010h,007h,010h,00ah,010h,007h,08ah,005h,015h,008h,013h,009h,08bh	; 1441  ................
	defb 004h,043h,00fh,00ch,008h,00fh,009h,00dh,005h,022h,00ah,00eh,015h,01eh,009h,001h	; 1451  .C......."......
	defb 004h,01ah,00ah,021h,007h,037h,004h,025h,006h,0a7h,020h,017h,00ah,019h,007h,004h	; 1461  ...!.7.%.. .....
	defb 00ch,095h,036h,051h,001h,000h,000h,002h,018h,0ech,008h,007h,00dh,058h,01dh,00dh	; 1471  ..6Q.........X..
	defb 011h,007h,007h,080h,001h,004h,008h,095h,035h,0aah,012h,004h,004h,07bh,022h,017h	; 1481  ........5....{".
	defb 005h,0a1h	; 1491

; ----------------------------------------------------------------------
; DATOS sonido_F: La F: 90 parejas, 1 vez; se lee hasta 0x1549, dentro del
;   sonido siguiente
;   0x1493..0x1548  (181 bytes)
DATA_sonido_F:
	defb 001h,05ah,000h	; 1493
	defb 000h,0b4h,000h,0ffh,000h,0cbh,001h,021h,001h,09ch,001h,01dh,001h,035h,001h,04dh	; 1496  .......!.....5.M
	defb 001h,02fh,001h,048h,001h,01bh,001h,0a4h,001h,014h,001h,013h,002h,034h,002h,00fh	; 14a6  ./.H.........4..
	defb 001h,01ah,001h,007h,001h,026h,002h,048h,001h,02eh,001h,00dh,002h,018h,001h,015h	; 14b6  .....&.H........
	defb 001h,01ch,003h,020h,002h,058h,003h,010h,003h,004h,002h,007h,003h,012h,001h,005h	; 14c6  ... .X..........
	defb 003h,011h,002h,01ah,001h,03dh,003h,016h,000h,006h,003h,00fh,003h,016h,001h,005h	; 14d6  .....=..........
	defb 001h,006h,001h,035h,001h,026h,002h,013h,001h,00eh,001h,006h,002h,04bh,002h,050h	; 14e6  ...5.&.......K.P
	defb 001h,015h,001h,045h,001h,042h,002h,004h,002h,049h,007h,006h,001h,029h,002h,0eah	; 14f6  ...E.B...I...)..
	defb 00eh,033h,005h,001h,003h,007h,002h,005h,005h,006h,004h,004h,001h,0a6h,00dh,0cch	; 1506  .3..............
	defb 03eh,0ffh,000h,0ffh,000h,067h,01dh,0b3h,00ch,006h,010h,002h,006h,002h,00dh,04eh	; 1516  >....g.........N
	defb 027h,09ch,013h,003h,00fh,004h,00fh,053h,020h,09fh,015h,001h,010h,005h,00ah,05ch	; 1526  '......S ......\
	defb 021h,0a3h,013h,004h,00dh,007h,004h,002h,006h,05eh,021h,0a6h,00dh,005h,00dh,006h	; 1536  !........^!.....
	defb 00eh,05eh	; 1546

; ----------------------------------------------------------------------
; DATOS sonido_L: La L: 54 parejas, 1 vez
;   0x1548..0x15b7  (111 bytes)
DATA_sonido_L:
	defb 001h,036h,000h	; 1548
	defb 005h,001h,002h,01bh,00eh,003h,001h,024h,003h,0ffh,000h,052h,014h,018h,00ah,052h	; 154b  .......$...R...R
	defb 008h,01dh,011h,028h,000h,0ffh,000h,039h,016h,018h,005h,000h,003h,052h,00ch,003h	; 155b  ...(...9.....R..
	defb 001h,015h,013h,02ah,002h,0ffh,000h,040h,015h,01bh,007h,05ah,010h,01ah,016h,023h	; 156b  ...*...@...Z...#
	defb 001h,0ffh,000h,02ch,015h,019h,001h,061h,015h,018h,00eh,0ffh,000h,05eh,016h,089h	; 157b  ...,...a.....^..
	defb 016h,01bh,00eh,0ffh,000h,050h,016h,021h,005h,02fh,00eh,01dh,01bh,018h,012h,025h	; 158b  .....P.!./.....%
	defb 001h,004h,001h,025h,00fh,025h,000h,008h,001h,025h,002h,003h,002h,022h,00ch,00ah	; 159b  ...%.%...%..."..
	defb 001h,00eh,001h,005h,001h,005h,000h,00bh,001h,004h,002h,003h	; 15ab  ............

; ----------------------------------------------------------------------
; DATOS sonido_G: La G: 14 parejas, 1 vez
;   0x15b7..0x15d6  (31 bytes)
DATA_sonido_G:
	defb 001h,00eh,000h	; 15b7
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 15ba  ................
	defb 00ah,0c8h,064h,064h,00ah,0c8h,064h,064h,00ah,0c8h,064h,064h	; 15ca  ..dd..dd..dd

; ----------------------------------------------------------------------
; DATOS sobra_15D6: 2 bytes entre dos sonidos que la voz no llega a leer
;   0x15d6..0x15d8  (2 bytes)
DATA_sobra_15D6:
	defb 000h,000h	; 15d6

; ----------------------------------------------------------------------
; DATOS sonido_J: La J: 50 parejas, 7 veces
;   0x15d8..0x163f  (103 bytes)
DATA_sonido_J:
	defb 007h,032h,000h	; 15d8
	defb 000h,005h,006h,018h,004h,002h,001h,003h,002h,019h,009h,01bh,002h,002h,009h,016h	; 15db  ................
	defb 006h,00ah,004h,008h,004h,029h,006h,02dh,000h,01ah,004h,01ch,001h,001h,001h,006h	; 15eb  .....).-........
	defb 001h,013h,001h,005h,007h,01ah,002h,004h,002h,00ah,001h,003h,001h,01dh,004h,001h	; 15fb  ................
	defb 008h,013h,002h,002h,002h,006h,003h,01ah,007h,022h,00ah,004h,001h,012h,002h,004h	; 160b  ........."......
	defb 003h,010h,002h,00ah,003h,00ch,001h,00bh,008h,014h,002h,00bh,00ah,004h,001h,00ah	; 161b  ................
	defb 002h,002h,001h,006h,007h,00ah,002h,00ah,002h,004h,001h,003h,002h,008h,005h,010h	; 162b  ................
	defb 002h,008h,003h,012h	; 163b

; ----------------------------------------------------------------------
; DATOS sonidos_sobrantes: Restos: 158 bytes que parecen parejas de sonidos,
;   sin nadie que los nombre, y 24 ceros
;   0x163f..0x16f1  (178 bytes)
DATA_sonidos_sobrantes:
	defb 000h,000h,003h,002h,022h,00ch,00ah,001h,00eh,001h,005h,001h,005h,000h,00bh,001h	; 163f  ...."...........
	defb 004h,002h,003h,001h,00eh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 164f  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,00ah,0c8h,064h,064h,00ah,0c8h,064h,064h,00ah,0c8h	; 165f  ........dd..dd..
	defb 064h,064h,000h,000h,007h,032h,000h,000h,005h,006h,018h,004h,002h,001h,003h,002h	; 166f  dd...2..........
	defb 019h,009h,01bh,002h,002h,009h,016h,006h,00ah,004h,008h,004h,029h,006h,02dh,000h	; 167f  ............).-.
	defb 01ah,004h,01ch,001h,001h,001h,006h,001h,013h,001h,005h,007h,01ah,002h,004h,002h	; 168f  ................
	defb 00ah,001h,003h,001h,01dh,004h,001h,008h,013h,002h,002h,002h,006h,003h,01ah,007h	; 169f  ................
	defb 022h,00ah,004h,001h,012h,002h,004h,003h,010h,002h,00ah,003h,00ch,001h,00bh,008h	; 16af  "...............
	defb 014h,002h,00bh,00ah,004h,001h,00ah,002h,002h,001h,006h,007h,00ah,002h,00ah,002h	; 16bf  ................
	defb 004h,001h,003h,002h,008h,005h,010h,002h,008h,003h,012h,000h,000h,000h,000h,000h	; 16cf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 16df  ................
	defb 000h,000h	; 16ef

; ----------------------------------------------------------------------
; DATOS repartos: Donde empiezan la copa, el reloj, el silex y la espada. El
;   azar elige uno de los 22 repartos, y cada reparto son cuatro bytes
;   seguidos a partir del suyo (0xD728)
;   0x16f1..0x170a  (25 bytes)
DATA_repartos:
	defb 001h,005h,02dh,03dh,03fh,012h,024h,001h,005h,018h,028h,03dh,012h,03fh,024h,005h,03dh,001h,02dh,018h,03fh,012h,028h,03dh,005h	; 16f1  ..-=?.$...(=.?$.=.-.?.(=.

; ----------------------------------------------------------------------
; DATOS localidades: Las 68 localidades, un byte cada una: bit 7, norte; 6,
;   sur; 5, oeste; 4, este; y en los bits 0 a 2, el objeto que hay (se
;   reescriben en cada partida). Las 56 primeras son un plano de 7 de ancho;
;   las otras doce, dos casas de 2 de ancho
;   0x170a..0x174e  (68 bytes)
DATA_localidades:
	defb 040h,071h,020h,004h,010h,032h,040h	; 170a
	defb 050h,000h,0b0h,040h,000h,0e0h,0a0h	; 1711
	defb 010h,090h,090h,0c0h,030h,0d0h,0c0h	; 1718
	defb 090h,030h,030h,030h,0b0h,0b0h,020h	; 171f
	defb 090h,030h,030h,030h,030h,000h,020h	; 1726
	defb 0d0h,0b0h,0f0h,0b6h,0b0h,030h,0e0h	; 172d
	defb 0d0h,0c0h,0f0h,033h,070h,0c0h,0a0h	; 1734
	defb 090h,090h,000h,030h,0b0h,080h,0a0h	; 173b
	defb 010h,040h,080h,040h,080h,025h,040h	; 1742
	defb 020h,050h,0c0h,080h,080h	; 1749

; ----------------------------------------------------------------------
; DATOS musica_sobrante: 927 bytes que nadie lee: listas de notas y de marcas
;   (0x29, 0x40, 0xB4, 0xEC) para un reproductor de musica que ya no esta. De
;   aquel quedan los punteros a este sitio en 0xD03F
;   0x174e..0x1aed  (927 bytes)
DATA_musica_sobrante:
	defb 029h,0b4h,0b4h,0ech,0ech,015h,015h,015h,015h,015h,015h,015h,015h,015h,015h,015h	; 174e  )...............
	defb 015h,015h,015h,015h,015h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h	; 175e  ................
	defb 011h,011h,011h,011h,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh	; 176e  ................
	defb 00eh,00eh,00eh,00eh,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,0b4h	; 177e  ................
	defb 0b4h,0ech,0ech,015h,017h,018h,017h,01ah,018h,017h,018h,015h,017h,018h,017h,01ah	; 178e  ................
	defb 018h,017h,018h,011h,015h,017h,018h,013h,017h,018h,01ah,015h,018h,01ah,018h,01ch	; 179e  ................
	defb 01ah,018h,01ah,011h,015h,017h,018h,013h,017h,018h,01ah,015h,0b4h,0b4h,0ech,0ech	; 17ae  ................
	defb 015h,018h,01ah,018h,01ch,01ah,018h,01ah,015h,018h,01ah,018h,01ch,01ah,018h,01ah	; 17be  ................
	defb 011h,015h,017h,018h,013h,017h,018h,01ah,015h,018h,01ah,018h,01ch,01ah,018h,01ah	; 17ce  ................
	defb 011h,015h,017h,018h,013h,017h,018h,01ah,015h,0ech,0ech,040h,029h,029h,029h,029h	; 17de  ...........@))))
	defb 001h,001h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h	; 17ee  ................
	defb 009h,009h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h	; 17fe  ................
	defb 005h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h	; 180e  ................
	defb 002h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,029h,001h,001h	; 181e  .............)..
	defb 009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h	; 182e  ................
	defb 005h,005h,005h,005h,007h,007h,007h,007h,009h,009h,009h,009h,009h,009h,009h,009h	; 183e  ................
	defb 005h,005h,005h,005h,007h,007h,007h,007h,009h,029h,029h,001h,001h,009h,009h,009h	; 184e  .........)).....
	defb 009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,009h,005h,005h,005h	; 185e  ................
	defb 005h,007h,007h,007h,007h,009h,009h,009h,009h,009h,009h,009h,009h,005h,005h,005h	; 186e  ................
	defb 005h,007h,007h,007h,007h,009h,001h,001h,040h,029h,029h,0ech,0ech,0ech,0ech,0b4h	; 187e  ........@)).....
	defb 0ech,018h,018h,018h,018h,018h,018h,018h,018h,018h,018h,018h,018h,018h,018h,018h	; 188e  ................
	defb 018h,014h,014h,014h,014h,014h,014h,014h,014h,014h,014h,014h,014h,014h,014h,011h	; 189e  ................
	defb 011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,011h,018h	; 18ae  ................
	defb 018h,018h,018h,018h,018h,018h,0ech,0ech,0b4h,018h,018h,018h,018h,016h,016h,016h	; 18be  ................
	defb 014h,014h,014h,013h,013h,013h,013h,0b4h,016h,016h,016h,016h,014h,014h,013h,013h	; 18ce  ................
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,0b4h,014h,014h,014h,014h,013h,013h,011h	; 18de  ................
	defb 011h,00ch,00ch,00ch,00ch,00ch,0b4h,00ah,00ah,00fh,00fh,00ch,00ch,00ch,00ch,00ch	; 18ee  ................
	defb 00ch,0ech,0ech,0b4h,0b4h,040h,029h,029h,001h,001h,001h,001h,029h,001h,000h,000h	; 18fe  .....@))....)...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0fch,0fch	; 190e  ................
	defb 0fch,0fch,0fch,0fch,0fch,0fch,0fch,0fch,0fch,0fch,0fch,0fch,0f9h,0f9h,0f9h,0f9h	; 191e  ................
	defb 0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,000h,000h,000h,000h	; 192e  ................
	defb 000h,000h,000h,029h,001h,029h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 193e  ...).)..........
	defb 000h,000h,000h,000h,000h,0fch,0fch,0fch,0fch,0fch,0fch,0fch,0fch,0fch,0fch,0fch	; 194e  ................
	defb 0fch,0fch,0fch,0fch,0fch,029h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h,0f9h	; 195e  .....)..........
	defb 0f9h,0f9h,0f9h,029h,0f9h,0f9h,0f9h,0f9h,000h,000h,000h,000h,000h,000h,029h,001h	; 196e  ...)..........).
	defb 029h,029h,040h,029h,002h,0f0h,001h,001h,04ch,026h,020h,020h,026h,026h,02bh,02bh	; 197e  ))@)....L&  &&++
	defb 066h,026h,020h,020h,026h,026h,02bh,02bh,04ch,026h,026h,026h,020h,020h,020h,020h	; 198e  f&  &&++L&&&    
	defb 066h,026h,026h,026h,02bh,02bh,02bh,02bh,066h,033h,02bh,02bh,033h,033h,039h,039h	; 199e  f&&&++++f3++3399
	defb 088h,033h,02bh,02bh,033h,033h,039h,039h,066h,033h,033h,033h,02bh,02bh,02bh,02bh	; 19ae  .3++3399f333++++
	defb 088h,033h,033h,033h,02bh,02bh,02bh,02bh,04ch,026h,020h,020h,026h,026h,02bh,02bh	; 19be  .333++++L&  &&++
	defb 066h,026h,020h,020h,026h,026h,02bh,02bh,04ch,026h,026h,026h,020h,020h,020h,020h	; 19ce  f&  &&++L&&&    
	defb 066h,026h,026h,026h,02bh,02bh,02bh,02bh,066h,033h,02bh,02bh,033h,033h,039h,039h	; 19de  f&&&++++f3++3399
	defb 044h,033h,033h,033h,02bh,02bh,02bh,02bh,04ch,026h,026h,026h,001h,001h,001h,001h	; 19ee  D333++++L&&&....
	defb 033h,026h,033h,026h,001h,001h,001h,001h,04ch,04ch,044h,044h,040h,040h,039h,039h	; 19fe  3&3&....LLDD@@99
	defb 036h,036h,036h,036h,033h,033h,001h,001h,04ch,04ch,044h,044h,040h,040h,039h,039h	; 1a0e  666633..LLDD@@99
	defb 036h,036h,036h,036h,033h,033h,001h,001h,02bh,02bh,02bh,02bh,030h,030h,030h,030h	; 1a1e  666633..++++0000
	defb 02bh,02bh,02bh,02bh,030h,030h,030h,030h,033h,033h,030h,030h,02bh,02bh,030h,030h	; 1a2e  ++++00003300++00
	defb 033h,033h,033h,033h,033h,033h,001h,001h,026h,026h,022h,022h,020h,020h,01dh,01dh	; 1a3e  333333..&&""  ..
	defb 01bh,01bh,01bh,01bh,01ah,01ah,001h,001h,026h,026h,022h,022h,020h,020h,01dh,01dh	; 1a4e  ........&&""  ..
	defb 01bh,01bh,01bh,01bh,01ah,01ah,001h,001h,018h,018h,018h,018h,01ah,01ah,01ah,01ah	; 1a5e  ................
	defb 01bh,01bh,01bh,01bh,01ah,01ah,01ah,01ah,020h,020h,01bh,01bh,020h,020h,022h,022h	; 1a6e  ........  ..  ""
	defb 026h,026h,026h,026h,026h,026h,033h,003h,026h,003h,028h,003h,030h,003h,026h,003h	; 1a7e  &&&&&&3.&.(.0.&.
	defb 028h,003h,030h,003h,028h,003h,030h,003h,033h,003h,033h,003h,033h,003h,033h,003h	; 1a8e  (.0.(.0.3.3.3.3.
	defb 001h,001h,036h,003h,033h,003h,036h,003h,040h,003h,033h,003h,036h,003h,040h,003h	; 1a9e  ..6.3.6.@.3.6.@.
	defb 036h,003h,033h,003h,033h,003h,033h,003h,033h,003h,001h,001h,033h,003h,026h,003h	; 1aae  6.3.3.3.3...3.&.
	defb 028h,003h,030h,003h,026h,003h,028h,003h,030h,003h,028h,003h,030h,003h,033h,003h	; 1abe  (.0.&.(.0.(.0.3.
	defb 033h,003h,033h,003h,001h,001h,036h,003h,033h,003h,036h,003h,040h,003h,036h,003h	; 1ace  3.3...6.3.6.@.6.
	defb 040h,003h,044h,003h,040h,003h,044h,003h,04ch,003h,04ch,003h,04ch,003h,004h	; 1ade  @.D.@.D.L.L.L..

; ----------------------------------------------------------------------
; DATOS dibujo_1_titulo: Dibujo 1. El titulo, con la firma L.M.R.: 11 casillas
;   por 40 puntos
;   0x1aed..0x1ca7  (442 bytes)

; ----------------------------------------------------------------------
; Los 52 dibujos, seguidos y sin indice: para llegar a uno se saltan los de delante (0xCF0E). Ancho en casillas, alto en puntos,
; los puntos linea a linea y, detras, un atributo de Spectrum por casilla: tinta en los bits 0 a 2, papel en los 3 a 5 y brillo en el 6.
; ----------------------------------------------------------------------
DATA_dibujo_1_titulo:
	defb 00bh,028h	; 1aed
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1aef  ...........
	defb 000h,000h,002h,000h,000h,000h,000h,000h,000h,000h,000h	; 1afa  ...........
	defb 000h,000h,006h,000h,000h,000h,000h,000h,000h,000h,000h	; 1b05  ...........
	defb 000h,000h,00eh,000h,000h,000h,000h,000h,000h,000h,000h	; 1b10  ...........
	defb 000h,000h,00ch,000h,000h,000h,000h,000h,000h,000h,000h	; 1b1b  ...........
	defb 000h,000h,00ch,000h,000h,000h,000h,000h,040h,000h,000h	; 1b26  ........@..
	defb 000h,080h,00ch,000h,000h,000h,000h,000h,040h,000h,000h	; 1b31  ........@..
	defb 003h,0e0h,00ch,000h,000h,000h,000h,000h,040h,000h,000h	; 1b3c  ........@..
	defb 00eh,030h,00ch,000h,000h,000h,000h,000h,060h,000h,000h	; 1b47  .0......`..
	defb 018h,010h,004h,002h,000h,000h,000h,000h,060h,000h,000h	; 1b52  ........`..
	defb 030h,008h,004h,006h,038h,000h,080h,000h,060h,000h,000h	; 1b5d  0...8...`..
	defb 060h,000h,004h,00eh,0cch,001h,0c0h,0e0h,0f0h,040h,000h	; 1b68  `........@.
	defb 070h,003h,0c4h,007h,006h,003h,003h,0c0h,0d0h,0c7h,000h	; 1b73  p..........
	defb 0e0h,00ch,0b4h,004h,004h,002h,00ch,080h,0f9h,0d9h,080h	; 1b7e  ...........
	defb 0c0h,010h,058h,004h,000h,0f1h,018h,000h,0d8h,0e0h,0dch	; 1b89  ..X........
	defb 0e0h,020h,00ch,000h,003h,098h,030h,000h,0c8h,0a0h,09fh	; 1b94  . ....0....
	defb 0c0h,020h,01ch,01eh,006h,02ch,038h,000h,0c4h,0c0h,063h	; 1b9f  . ...,8...c
	defb 0e0h,040h,00eh,07fh,003h,004h,01eh,000h,0dch,061h,082h	; 1baa  .@.......a.
	defb 0d0h,048h,016h,083h,081h,006h,007h,080h,0bch,043h,004h	; 1bb5  .H.......C.
	defb 0e0h,044h,00eh,005h,080h,01eh,041h,0c0h,08eh,063h,000h	; 1bc0  .D....A..c.
	defb 0d0h,046h,016h,00dh,080h,066h,0c2h,0c1h,086h,043h,000h	; 1bcb  .F...f...C.
	defb 068h,02ch,02ch,005h,083h,08eh,0e0h,0e1h,083h,043h,080h	; 1bd6  h,,......C.
	defb 071h,038h,018h,003h,006h,006h,079h,0c1h,085h,041h,080h	; 1be1  q8....y..A.
	defb 03eh,070h,034h,00ah,006h,00eh,01fh,081h,003h,081h,0d0h	; 1bec  >p4........
	defb 00fh,0b8h,0e5h,056h,007h,09eh,000h,001h,000h,080h,0e8h	; 1bf7  ...V.......
	defb 000h,007h,087h,0bch,003h,0e4h,000h,001h,000h,040h,077h	; 1c02  .........@w
	defb 000h,000h,00ch,078h,000h,008h,004h,002h,000h,020h,00eh	; 1c0d  ...x..... .
	defb 000h,000h,010h,000h,000h,000h,00ch,002h,000h,018h,000h	; 1c18  ...........
	defb 000h,000h,000h,000h,000h,000h,01ch,004h,000h,006h,000h	; 1c23  ...........
	defb 000h,000h,000h,000h,000h,000h,00eh,018h,000h,000h,000h	; 1c2e  ...........
	defb 000h,000h,000h,000h,000h,000h,003h,0e0h,000h,000h,000h	; 1c39  ...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1c44  ...........
	defb 000h,000h,000h,000h,000h,001h,000h,004h,011h,01ch,000h	; 1c4f  ...........
	defb 000h,000h,000h,000h,000h,001h,000h,004h,01bh,012h,000h	; 1c5a  ...........
	defb 000h,000h,000h,000h,000h,001h,0d4h,004h,015h,01ch,000h	; 1c65  ...........
	defb 000h,000h,000h,000h,000h,001h,054h,004h,011h,012h,000h	; 1c70  ......T....
	defb 000h,000h,000h,000h,000h,001h,0dch,007h,051h,052h,080h	; 1c7b  ........QR.
	defb 000h,000h,000h,000h,000h,000h,004h,000h,000h,000h,000h	; 1c86  ...........
	defb 000h,000h,000h,000h,000h,000h,008h,000h,000h,000h,000h	; 1c91  ...........
	defb 000h,000h,000h,000h,000h,000h,030h,000h,000h,000h,000h	; 1c9c  ......0....

; ----------------------------------------------------------------------
; DATOS dibujo_1_colores: Los 55 atributos del dibujo 1
;   0x1ca7..0x1cde  (55 bytes)
DATA_dibujo_1_colores:
	defb 006h,006h,006h,006h,006h,006h,006h,006h,006h,007h,007h	; 1ca7  ...........
	defb 006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h	; 1cb2  ...........
	defb 006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h	; 1cbd  ...........
	defb 006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h	; 1cc8  ...........
	defb 006h,006h,006h,006h,006h,002h,002h,005h,005h,005h,005h	; 1cd3  ...........

; ----------------------------------------------------------------------
; DATOS dibujo_2_valle: Dibujo 2. El valle de Hyrga (localidad 49): 11
;   casillas por 40 puntos
;   0x1cde..0x1e98  (442 bytes)
DATA_dibujo_2_valle:
	defb 00bh,028h	; 1cde
	defb 0bfh,003h,0afh,0fch,00eh,000h,000h,000h,000h,000h,000h	; 1ce0  ...........
	defb 07fh,0e7h,0f7h,0ffh,016h,038h,000h,000h,000h,000h,000h	; 1ceb  .....8.....
	defb 0ffh,0e7h,0efh,0dfh,08eh,0feh,060h,000h,000h,000h,000h	; 1cf6  ......`....
	defb 078h,0f3h,0f7h,0dfh,01fh,07fh,0feh,060h,000h,000h,000h	; 1d01  x......`...
	defb 0b0h,077h,0ffh,0dfh,08eh,0afh,0a0h,000h,000h,000h,000h	; 1d0c  .w.........
	defb 070h,0ebh,0f7h,09fh,017h,014h,000h,000h,000h,000h,000h	; 1d17  p..........
	defb 0f9h,0e7h,0fbh,09fh,08fh,000h,000h,000h,000h,000h,000h	; 1d22  ...........
	defb 07fh,0e3h,0ffh,08fh,0cfh,000h,000h,000h,000h,000h,001h	; 1d2d  ...........
	defb 03fh,021h,0ffh,04fh,0cfh,080h,000h,000h,000h,000h,002h	; 1d38  ?!.O.......
	defb 03fh,0c7h,0ffh,0e7h,0e7h,0c0h,000h,000h,000h,000h,001h	; 1d43  ?..........
	defb 05fh,0f3h,0f7h,0e3h,0f7h,0a0h,000h,000h,000h,000h,002h	; 1d4e  _..........
	defb 07fh,0fbh,0fbh,0ebh,0f7h,0c0h,000h,000h,000h,000h,006h	; 1d59  ...........
	defb 03fh,0fdh,0f3h,0fdh,0fbh,0f4h,000h,001h,080h,000h,000h	; 1d64  ?..........
	defb 01fh,0f8h,0fbh,0feh,0fdh,0fdh,000h,003h,0e0h,000h,001h	; 1d6f  ...........
	defb 037h,0f8h,07dh,0ffh,03fh,0feh,000h,007h,0ffh,000h,00ah	; 1d7a  7.}.?......
	defb 011h,0fdh,0ffh,0ffh,0c7h,0ffh,000h,005h,0feh,0a8h,009h	; 1d85  ...........
	defb 0c0h,06fh,09fh,03fh,0f1h,0ffh,0c0h,00dh,001h,07eh,01bh	; 1d90  .o.?.....~.
	defb 0a8h,01fh,0deh,01fh,0f8h,0bfh,0f0h,01bh,0f7h,0ffh,035h	; 1d9b  ..........5
	defb 0fch,0abh,0eeh,00fh,0f4h,05fh,0f8h,03bh,0ffh,0feh,033h	; 1da6  ....._.;..3
	defb 0fah,07fh,0dfh,01fh,0fbh,003h,0cch,0f3h,0ffh,0feh,077h	; 1db1  ..........w
	defb 0fdh,07fh,0efh,0deh,0ffh,0f0h,086h,0e7h,0ffh,0f0h,067h	; 1dbc  ..........g
	defb 0feh,031h,0dfh,0e7h,07fh,0feh,0cdh,07bh,0ffh,0e8h,0e7h	; 1dc7  .1.....{...
	defb 0ffh,01bh,08bh,0fbh,0ffh,0ffh,0feh,09eh,0ffh,0d4h,0cfh	; 1dd2  ...........
	defb 0feh,010h,007h,0ffh,0ffh,0ffh,0f3h,047h,0ffh,060h,09fh	; 1ddd  .......G.`.
	defb 0ffh,064h,0a0h,0f3h,0beh,0ffh,0ffh,0e9h,0feh,005h,02fh	; 1de8  .d......../
	defb 0ffh,0f5h,0dch,07fh,0ddh,07fh,0ddh,07dh,055h,086h,07fh	; 1df3  .......}U..
	defb 07fh,0fah,0bah,079h,088h,00eh,0a8h,002h,08eh,02eh,074h	; 1dfe  ...y......t
	defb 07fh,0ffh,0f5h,03fh,0c0h,000h,000h,000h,000h,078h,0e8h	; 1e09  ...?.....x.
	defb 0bfh,0cbh,0a2h,03ah,080h,000h,000h,000h,000h,0fch,0f0h	; 1e14  ...:.......
	defb 09fh,087h,0ddh,014h,000h,000h,000h,000h,000h,071h,0f0h	; 1e1f  .........q.
	defb 0cfh,083h,0fch,008h,000h,000h,000h,000h,000h,0fch,0f8h	; 1e2a  ...........
	defb 0c7h,0cfh,0feh,000h,000h,000h,000h,000h,000h,0f9h,0ffh	; 1e35  ...........
	defb 0a7h,0ffh,0ffh,040h,000h,000h,000h,000h,000h,052h,0f5h	; 1e40  ...@.....R.
	defb 0d7h,0c7h,0ffh,0b6h,000h,000h,000h,000h,000h,035h,0ffh	; 1e4b  .........5.
	defb 0a7h,0ffh,0ffh,03bh,000h,000h,000h,000h,000h,002h,0f3h	; 1e56  ...;.......
	defb 0d3h,0c7h,0feh,0dfh,000h,000h,000h,000h,000h,005h,0ffh	; 1e61  ...........
	defb 0a2h,0afh,0fbh,0efh,080h,000h,000h,000h,000h,002h,0a7h	; 1e6c  ...........
	defb 040h,001h,0d4h,001h,040h,000h,000h,000h,000h,000h,054h	; 1e77  @...@.....T
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,028h	; 1e82  ..........(
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1e8d  ...........

; ----------------------------------------------------------------------
; DATOS dibujo_2_colores: Los 55 atributos del dibujo 2
;   0x1e98..0x1ecf  (55 bytes)
DATA_dibujo_2_colores:
	defb 005h,005h,005h,005h,005h,007h,007h,007h,007h,007h,006h	; 1e98  ...........
	defb 005h,005h,005h,005h,005h,005h,007h,007h,007h,007h,006h	; 1ea3  ...........
	defb 004h,005h,005h,005h,005h,005h,005h,004h,03ch,004h,006h	; 1eae  ........<..
	defb 004h,004h,004h,005h,005h,005h,005h,005h,004h,006h,006h	; 1eb9  ...........
	defb 004h,004h,004h,004h,004h,007h,007h,007h,007h,006h,006h	; 1ec4  ...........

; ----------------------------------------------------------------------
; DATOS dibujo_3_desierto: Dibujo 3. El desierto de Vendha (localidad 55): 11
;   casillas por 24 puntos
;   0x1ecf..0x1fd9  (266 bytes)
DATA_dibujo_3_desierto:
	defb 00bh,018h	; 1ecf
	defb 000h,000h,000h,000h,000h,000h,004h,000h,000h,000h,000h	; 1ed1  ...........
	defb 000h,000h,000h,000h,000h,000h,001h,000h,000h,000h,000h	; 1edc  ...........
	defb 000h,000h,000h,000h,000h,000h,002h,000h,000h,000h,000h	; 1ee7  ...........
	defb 000h,000h,000h,000h,000h,000h,006h,000h,000h,000h,000h	; 1ef2  ...........
	defb 000h,000h,000h,000h,000h,000h,004h,000h,000h,000h,000h	; 1efd  ...........
	defb 000h,000h,000h,003h,080h,000h,018h,000h,000h,000h,000h	; 1f08  ...........
	defb 030h,000h,000h,00fh,0e0h,000h,030h,000h,000h,000h,000h	; 1f13  0.....0....
	defb 0f8h,0fdh,05ch,01fh,0f0h,0ach,018h,0fah,000h,001h,05eh	; 1f1e  ..\.......^
	defb 0f4h,000h,000h,03fh,0e8h,000h,000h,000h,000h,000h,000h	; 1f29  ...?.......
	defb 068h,000h,000h,03fh,0f0h,000h,03ch,000h,01ch,000h,000h	; 1f34  h..?..<....
	defb 000h,000h,000h,07fh,0ech,000h,07fh,000h,03fh,000h,000h	; 1f3f  ........?..
	defb 000h,000h,000h,05fh,0d4h,000h,0ffh,080h,07eh,080h,000h	; 1f4a  ..._....~..
	defb 000h,000h,000h,03fh,0a8h,003h,0ffh,0e0h,0ffh,040h,000h	; 1f55  ...?.....@.
	defb 000h,000h,000h,00dh,040h,007h,0ffh,0d0h,0eeh,080h,000h	; 1f60  ....@......
	defb 000h,000h,000h,000h,000h,00fh,0ffh,0e8h,035h,000h,000h	; 1f6b  ........5..
	defb 000h,000h,000h,000h,000h,01fh,0ffh,0f4h,000h,000h,000h	; 1f76  ...........
	defb 000h,000h,000h,000h,000h,03fh,0ffh,0ech,000h,000h,000h	; 1f81  .....?.....
	defb 000h,000h,000h,000h,000h,03fh,0ffh,0f6h,000h,000h,000h	; 1f8c  .....?.....
	defb 000h,000h,000h,000h,000h,07fh,0ffh,0fah,000h,000h,000h	; 1f97  ...........
	defb 000h,000h,000h,000h,000h,03fh,0ffh,0f6h,000h,000h,000h	; 1fa2  .....?.....
	defb 000h,000h,000h,000h,000h,07fh,0ffh,0fbh,000h,000h,000h	; 1fad  ...........
	defb 000h,000h,000h,000h,000h,02fh,0ffh,0f5h,000h,000h,000h	; 1fb8  ...../.....
	defb 000h,000h,000h,000h,000h,005h,07fh,0a8h,000h,000h,000h	; 1fc3  ...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 1fce  ...........

; ----------------------------------------------------------------------
; DATOS dibujo_3_colores: Los 33 atributos del dibujo 3
;   0x1fd9..0x1ffa  (33 bytes)
DATA_dibujo_3_colores:
	defb 00eh,008h,008h,00eh,00eh,008h,00dh,008h,00fh,008h,008h	; 1fd9  ...........
	defb 006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h	; 1fe4  ...........
	defb 006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h	; 1fef  ...........

; ----------------------------------------------------------------------
; DATOS dibujo_4_ciudad: Dibujo 4. La ciudad amurallada de Greystone
;   (localidad 52): 11 casillas por 40 puntos
;   0x1ffa..0x21b4  (442 bytes)
DATA_dibujo_4_ciudad:
	defb 00bh,028h	; 1ffa
	defb 0ech,0c7h,0eeh,0f2h,0feh,0fch,0ffh,0dah,027h,074h,03fh	; 1ffc  ........'t?
	defb 0e2h,0f3h,0aeh,0cch,0fch,0feh,0ffh,0dch,007h,076h,01fh	; 2007  .........v.
	defb 0cch,0fch,0ceh,03eh,0feh,0f8h,07fh,018h,047h,076h,03fh	; 2012  ...>....Gv?
	defb 03eh,0fdh,02ch,0beh,0fch,066h,0ffh,0c4h,077h,076h,01fh	; 201d  >.,..f..wv.
	defb 0fch,0fdh,0c3h,03ch,0fah,08ch,0ffh,0f0h,073h,077h,03fh	; 2028  ...<....sw?
	defb 0f8h,0fdh,0efh,0b1h,0fch,06ah,0ffh,0fch,077h,073h,01fh	; 2033  .....j..ws.
	defb 0f0h,0f1h,0cfh,08ah,0feh,0cch,0ffh,038h,073h,030h,03fh	; 203e  .......8s0?
	defb 0ceh,0f4h,0afh,03bh,0ffh,0e8h,0ffh,044h,077h,070h,01fh	; 2049  ...;...Dwp.
	defb 0ech,0f7h,00ch,0f2h,0ffh,0e4h,0ffh,070h,073h,034h,03fh	; 2054  .......ps4?
	defb 0e2h,0f7h,0c2h,0f8h,0ffh,09ah,0ffh,07ch,077h,077h,00fh	; 205f  .......|ww.
	defb 0cch,0f7h,0ceh,0f2h,0feh,03ch,0ffh,078h,073h,076h,02fh	; 206a  .....<.xsv/
	defb 03eh,0f3h,0eeh,0cch,0f9h,0bah,07fh,034h,075h,075h,00fh	; 2075  >......4uu.
	defb 0fch,0fch,0ceh,03ch,0e7h,090h,0afh,0cah,073h,076h,02fh	; 2080  ...<....sv/
	defb 0f8h,0fdh,02ch,0beh,0efh,0a0h,017h,0f0h,077h,077h,00fh	; 208b  ..,.....ww.
	defb 0f0h,0fdh,0c3h,0bch,0cdh,000h,00bh,0f0h,037h,036h,023h	; 2096  ........76#
	defb 0ceh,0fdh,0efh,0b1h,0eeh,000h,001h,0f4h,007h,077h,01bh	; 20a1  .........w.
	defb 02ch,0f1h,0cfh,08ah,0c8h,000h,000h,070h,007h,077h,03bh	; 20ac  ,......p.w;
	defb 0eah,0f4h,0efh,033h,0a0h,000h,000h,054h,047h,077h,00bh	; 20b7  ...3...TGw.
	defb 0ech,0f7h,00ch,0fah,080h,000h,000h,000h,077h,037h,023h	; 20c2  ........w7#
	defb 0e2h,0f7h,082h,0e8h,000h,000h,000h,004h,077h,071h,01ch	; 20cd  ........wq.
	defb 0cch,0f7h,0ceh,0f2h,000h,000h,000h,000h,077h,070h,03fh	; 20d8  ........wp?
	defb 03ah,0f3h,0eeh,0cch,000h,000h,000h,000h,073h,070h,00fh	; 20e3  :.......sp.
	defb 0fch,0fch,0ceh,03ah,000h,000h,000h,000h,077h,074h,023h	; 20ee  ...:....wt#
	defb 0fch,0fdh,02ch,0bch,000h,000h,000h,000h,033h,037h,018h	; 20f9  ..,.....37.
	defb 0f0h,0fdh,0c3h,03ch,000h,000h,000h,000h,007h,077h,03bh	; 2104  ...<.....w;
	defb 0cah,0fdh,0efh,0b3h,000h,000h,000h,000h,003h,037h,00bh	; 210f  .........7.
	defb 02ch,0f1h,0cdh,00ah,000h,000h,000h,000h,000h,077h,023h	; 211a  ,........w#
	defb 0eeh,0f4h,0aeh,033h,000h,000h,000h,000h,000h,037h,00ch	; 2125  ...3.....7.
	defb 0ech,0f7h,00ch,0fah,000h,000h,000h,000h,000h,007h,02fh	; 2130  ........../
	defb 0e2h,037h,0c2h,0d0h,000h,000h,000h,000h,000h,003h,00fh	; 213b  .7.........
	defb 0cch,047h,0ceh,0e2h,000h,000h,000h,000h,000h,000h,033h	; 2146  .G........3
	defb 03ah,073h,0aeh,0ceh,000h,000h,000h,000h,000h,000h,018h	; 2151  :s.........
	defb 0f4h,07ch,0ceh,03ch,000h,000h,000h,000h,000h,000h,003h	; 215c  .|.<.......
	defb 0fah,079h,02ch,0bah,000h,000h,000h,000h,000h,000h,003h	; 2167  .y,........
	defb 0f0h,0fdh,0c3h,094h,000h,000h,000h,000h,000h,000h,000h	; 2172  ...........
	defb 0c6h,039h,0efh,0a0h,000h,000h,000h,000h,000h,000h,000h	; 217d  .9.........
	defb 030h,00dh,0cdh,000h,000h,000h,000h,000h,000h,000h,000h	; 2188  0..........
	defb 0e0h,001h,0aah,000h,000h,000h,000h,000h,000h,000h,000h	; 2193  ...........
	defb 080h,000h,0c4h,000h,000h,000h,000h,000h,000h,000h,000h	; 219e  ...........
	defb 000h,000h,020h,000h,000h,000h,000h,000h,000h,000h,000h	; 21a9  .. ........

; ----------------------------------------------------------------------
; DATOS dibujo_4_colores: Los 55 atributos del dibujo 4
;   0x21b4..0x21eb  (55 bytes)
DATA_dibujo_4_colores:
	defb 007h,005h,005h,005h,007h,007h,005h,005h,006h,006h,005h	; 21b4  ...........
	defb 007h,005h,005h,005h,007h,007h,005h,005h,006h,006h,005h	; 21bf  ...........
	defb 007h,005h,005h,005h,007h,007h,007h,005h,006h,006h,005h	; 21ca  ...........
	defb 007h,005h,005h,005h,007h,007h,007h,005h,006h,006h,005h	; 21d5  ...........
	defb 007h,005h,005h,005h,007h,007h,007h,007h,007h,004h,005h	; 21e0  ...........

; ----------------------------------------------------------------------
; DATOS dibujo_5_montanas: Dibujo 5. La cordillera (35 a 40, 42, 44 y 45): 11
;   casillas por 32 puntos
;   0x21eb..0x234d  (354 bytes)
DATA_dibujo_5_montanas:
	defb 00bh,020h	; 21eb
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 21ed  ...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 21f8  ...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2203  ...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 220e  ...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2219  ...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2224  ...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 222f  ...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 223a  ...........
	defb 000h,000h,000h,001h,0d0h,000h,000h,000h,000h,000h,000h	; 2245  ...........
	defb 000h,003h,000h,003h,0e8h,000h,000h,000h,000h,000h,000h	; 2250  ...........
	defb 000h,01eh,0a0h,007h,0f6h,000h,000h,03ch,000h,000h,000h	; 225b  .......<...
	defb 000h,03fh,050h,00fh,0fbh,080h,003h,0fah,000h,000h,000h	; 2266  .?P........
	defb 000h,0ffh,0a8h,00fh,0f5h,040h,007h,0fdh,000h,000h,000h	; 2271  .....@.....
	defb 001h,0ffh,074h,01fh,0fah,0a0h,01fh,0feh,080h,000h,000h	; 227c  ..t........
	defb 003h,0feh,0bbh,0bfh,0f7h,0d0h,02fh,0ffh,040h,000h,000h	; 2287  ....../.@..
	defb 00fh,0f5h,054h,07fh,0ffh,0f8h,0dfh,0feh,0a0h,000h,000h	; 2292  ..T........
	defb 03fh,0ebh,0a9h,0ffh,0ffh,0ffh,06fh,0ffh,055h,000h,000h	; 229d  ?.....o.U..
	defb 04fh,0ffh,077h,0ffh,0ffh,0ffh,0bfh,0feh,0bah,080h,000h	; 22a8  O.w........
	defb 0b2h,0ffh,08fh,0ffh,0ffh,0fdh,05fh,0ffh,05fh,050h,03eh	; 22b3  ......_._P>
	defb 055h,03fh,02fh,0ffh,0ffh,0ffh,0a9h,0ffh,0bfh,0bbh,0ffh	; 22be  U?/........
	defb 0eeh,0deh,0dfh,0ffh,0ffh,0ffh,0d6h,03dh,05fh,0f7h,0ffh	; 22c9  .......=_..
	defb 0ffh,057h,0bfh,0ffh,0ffh,0ffh,0eah,0dah,0feh,0ebh,0ffh	; 22d4  .W.........
	defb 0feh,0fah,07fh,0ffh,0ffh,0ffh,0fdh,067h,0fdh,075h,097h	; 22df  .......g.u.
	defb 0ffh,0fdh,07fh,0ffh,0ffh,0ffh,0fah,0abh,0ffh,0eah,06bh	; 22ea  ..........k
	defb 0ebh,0eeh,0ffh,0ffh,0ffh,0ffh,0fdh,0d5h,0ffh,0d5h,0f4h	; 22f5  ...........
	defb 057h,0fdh,07fh,0ffh,0ffh,0ffh,0fah,0eah,0afh,0ebh,0fbh	; 2300  W..........
	defb 0bfh,0feh,0bfh,0ffh,0ffh,0ffh,0fdh,05fh,057h,0c7h,0fdh	; 230b  ......._W..
	defb 0ffh,0ffh,03fh,0ffh,0ffh,0ffh,0eah,0aeh,0a8h,03fh,0fah	; 2316  ..?......?.
	defb 0ffh,0ffh,0dfh,0ffh,0ffh,0ffh,057h,0dfh,0dfh,0ffh,0fdh	; 2321  ......W....
	defb 0ffh,0ffh,0afh,0ffh,0ffh,0feh,0bfh,0ffh,0ffh,0ffh,0fbh	; 232c  ...........
	defb 0ffh,0ffh,0d7h,0ffh,0ffh,0f5h,07fh,0ffh,0ffh,0ffh,0f7h	; 2337  ...........
	defb 0ffh,0ffh,0efh,0ffh,0ffh,0ebh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2342  ...........

; ----------------------------------------------------------------------
; DATOS dibujo_5_colores: Los 44 atributos del dibujo 5
;   0x234d..0x2379  (44 bytes)
DATA_dibujo_5_colores:
	defb 007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h	; 234d  ...........
	defb 007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h	; 2358  ...........
	defb 007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h	; 2363  ...........
	defb 007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h	; 236e  ...........

; ----------------------------------------------------------------------
; DATOS dibujo_6_dunas: Dibujo 6. Las dunas (41, 46, 48 y 53): 11 casillas por
;   16 puntos
;   0x2379..0x242b  (178 bytes)
DATA_dibujo_6_dunas:
	defb 00bh,010h	; 2379
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 237b  ...........
	defb 000h,000h,000h,000h,000h,010h,000h,000h,000h,000h,000h	; 2386  ...........
	defb 000h,001h,040h,000h,000h,068h,000h,000h,000h,001h,080h	; 2391  ..@..h.....
	defb 040h,00bh,0bah,0a0h,003h,0d5h,000h,000h,000h,007h,050h	; 239c  @.........P
	defb 0e8h,07fh,0ffh,0dfh,03fh,0fah,080h,000h,000h,0ffh,0e8h	; 23a7  ....?......
	defb 0f5h,0ffh,0ffh,0ffh,0ffh,0ffh,040h,007h,0d3h,0ffh,0fdh	; 23b2  ......@....
	defb 0feh,07fh,0fah,0ffh,0ffh,0ffh,0abh,0ebh,0e8h,0ffh,0ffh	; 23bd  ...........
	defb 0ffh,08fh,0fdh,0ffh,0fdh,0bfh,0f4h,0ffh,0fdh,07fh,0ffh	; 23c8  ...........
	defb 0ffh,0f6h,0aah,01fh,0d7h,0ffh,0feh,01fh,0ffh,0ffh,0ffh	; 23d3  ...........
	defb 0ffh,0ffh,055h,0a7h,0ffh,0ffh,0ffh,06fh,0ffh,0ffh,0cfh	; 23de  ..U....o...
	defb 0ffh,0ffh,0ebh,0f0h,0ffh,0ffh,0ffh,0ffh,0ffh,0fdh,030h	; 23e9  ..........0
	defb 0ffh,0feh,0ffh,0fah,03fh,0ffh,0ffh,0ffh,0ffh,0abh,0ebh	; 23f4  ....?......
	defb 0ffh,0ffh,0ffh,0fdh,051h,0ffh,0ffh,0ffh,0ffh,0ffh,0fdh	; 23ff  ....Q......
	defb 0ffh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0dfh,0ffh,0ffh,0feh	; 240a  ...........
	defb 0bbh,0ffh,0fdh,0ffh,0ffh,0ffh,0fah,0aeh,0ffh,0ffh,0ffh	; 2415  ...........
	defb 055h,07fh,0fah,0bfh,0ffh,0ffh,075h,055h,05fh,0ffh,0ffh	; 2420  U.....uU_..

; ----------------------------------------------------------------------
; DATOS dibujo_6_colores: Los 22 atributos del dibujo 6
;   0x242b..0x2441  (22 bytes)
DATA_dibujo_6_colores:
	defb 006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h	; 242b  ...........
	defb 006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h	; 2436  ...........

; ----------------------------------------------------------------------
; DATOS dibujo_7_pasillo: Dibujo 7. Un corredor del laberinto; se usa tambien
;   con otros colores (0xD3EC): 11 casillas por 40 puntos
;   0x2441..0x25fb  (442 bytes)
DATA_dibujo_7_pasillo:
	defb 00bh,028h	; 2441
	defb 000h,0ffh,0ffh,05dh,055h,0ffh,0aah,0bah,0ffh,0ffh,000h	; 2443  ...]U......
	defb 0fch,080h,001h,000h,000h,000h,000h,000h,080h,001h,03fh	; 244e  ..........?
	defb 0feh,03fh,0ffh,0f7h,0ffh,0ffh,0ffh,0efh,0ffh,0fch,07fh	; 2459  .?.........
	defb 0fch,0a0h,01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0f8h,005h,03fh	; 2464  ..........?
	defb 0feh,03dh,05fh,0ffh,07dh,0ffh,0beh,0ffh,0fah,0bch,07fh	; 246f  .=_.}......
	defb 0fch,0bch,09dh,0fah,0aah,0dbh,055h,05fh,0b9h,03dh,03fh	; 247a  ......U_.=?
	defb 0fch,00ch,018h,0e0h,000h,024h,000h,007h,018h,030h,03fh	; 2485  .....$...0?
	defb 0fch,0bfh,0ffh,0aah,0efh,0ffh,0f7h,055h,0ffh,0fdh,03fh	; 2490  .......U..?
	defb 0feh,000h,02ah,00fh,0c0h,000h,003h,0f0h,054h,000h,07fh	; 249b  ..*.....T..
	defb 0ffh,02ah,0bah,005h,080h,000h,001h,0a0h,0ddh,054h,0ffh	; 24a6  .*.......T.
	defb 0feh,004h,012h,003h,0c0h,000h,003h,0c0h,048h,020h,07fh	; 24b1  ........H .
	defb 0ffh,020h,08ah,007h,080h,000h,001h,0e0h,051h,004h,0ffh	; 24bc  . ......Q..
	defb 0feh,019h,0dah,00fh,000h,014h,000h,0f0h,05bh,098h,07fh	; 24c7  ........[..
	defb 0feh,05bh,09ah,00bh,080h,036h,001h,0d0h,059h,0dah,07fh	; 24d2  .[...6..Y..
	defb 0f2h,059h,0dah,005h,0c0h,036h,003h,0a0h,05bh,09ah,04fh	; 24dd  .Y...6..[.O
	defb 0ach,0dbh,09ah,003h,040h,036h,002h,0c0h,059h,0dbh,035h	; 24e8  ....@6..Y.5
	defb 0fah,057h,05ah,007h,080h,073h,001h,0e0h,05ah,0eah,05fh	; 24f3  .WZ..s..Z._
	defb 0fch,0d3h,098h,00fh,040h,077h,002h,0f0h,059h,0cbh,03fh	; 24fe  ....@w..Y.?
	defb 0fah,055h,052h,00fh,080h,077h,001h,0f0h,04ah,0aah,05fh	; 2509  .UR..w..J._
	defb 0fch,0d2h,096h,005h,080h,077h,001h,0a0h,069h,04bh,03fh	; 2514  .....w..iK?
	defb 0feh,015h,054h,003h,040h,077h,002h,0c0h,02ah,0a8h,07fh	; 251f  ..T.@w..*..
	defb 0fch,058h,030h,007h,080h,073h,001h,0e0h,00ch,01ah,03fh	; 252a  .X0..s....?
	defb 0fah,05fh,0e4h,00fh,040h,077h,002h,0f0h,027h,0fah,05fh	; 2535  ._..@w..'._
	defb 0fch,06fh,0f4h,00fh,080h,067h,001h,0f0h,02fh,0f6h,03fh	; 2540  .o...g../.?
	defb 0feh,017h,0e4h,005h,040h,077h,002h,0a0h,027h,0e8h,07fh	; 254b  ....@w..'..
	defb 0fch,06fh,0d0h,002h,0c0h,073h,003h,040h,00bh,0f6h,03fh	; 2556  .o...s.@..?
	defb 0f8h,057h,0e4h,007h,080h,075h,001h,0e0h,027h,0eah,01fh	; 2561  .W...u..'..
	defb 056h,04bh,0f0h,00fh,040h,073h,002h,0f0h,00fh,0d2h,06ah	; 256c  VK..@s....j
	defb 0adh,057h,0e4h,00eh,080h,077h,001h,070h,027h,0eah,0b5h	; 2577  .W...w.p'..
	defb 08bh,04ah,0f4h,004h,000h,073h,000h,020h,02fh,052h,0d1h	; 2582  .J...s. /R.
	defb 07fh,05dh,064h,001h,0e0h,077h,007h,080h,026h,0bah,0feh	; 258d  .]d..w..&..
	defb 0feh,05fh,0b0h,00bh,0e0h,0f3h,007h,0d0h,00dh,0fah,07fh	; 2598  ._.........
	defb 0ffh,04fh,0f4h,007h,0e0h,000h,007h,0e0h,02fh,0f2h,0ffh	; 25a3  .O....../..
	defb 0feh,05eh,0f4h,00ah,000h,000h,000h,050h,02fh,07ah,07fh	; 25ae  .^.....P/z.
	defb 07eh,04fh,0fah,000h,006h,062h,060h,000h,05fh,0f2h,07eh	; 25b9  ~O...b`._.~
	defb 0feh,05fh,0fah,000h,028h,080h,014h,000h,05fh,0fah,07fh	; 25c4  ._..(..._..
	defb 07fh,04fh,0f8h,001h,001h,010h,080h,080h,01fh,0f2h,0feh	; 25cf  .O.........
	defb 0feh,05fh,0eah,00ch,002h,020h,040h,030h,057h,0fah,07fh	; 25da  ._... @0W..
	defb 03fh,01fh,058h,000h,010h,000h,008h,000h,01ah,0f8h,0fch	; 25e5  ?.X........
	defb 09eh,05ah,0aah,000h,000h,000h,000h,000h,055h,05ah,079h	; 25f0  .Z......UZy

; ----------------------------------------------------------------------
; DATOS dibujo_7_colores: Los 55 atributos del dibujo 7
;   0x25fb..0x2632  (55 bytes)
DATA_dibujo_7_colores:
	defb 002h,004h,004h,004h,004h,004h,004h,004h,004h,004h,002h	; 25fb  ...........
	defb 002h,004h,004h,007h,007h,001h,007h,007h,004h,004h,002h	; 2606  ...........
	defb 002h,004h,004h,007h,007h,001h,007h,007h,004h,004h,002h	; 2611  ...........
	defb 002h,004h,004h,007h,007h,001h,007h,007h,004h,004h,002h	; 261c  ...........
	defb 002h,004h,004h,007h,007h,007h,007h,007h,004h,004h,002h	; 2627  ...........

; ----------------------------------------------------------------------
; DATOS dibujo_8_caverna: Dibujo 8. Una caverna: 11 casillas por 40 puntos
;   0x2632..0x27ec  (442 bytes)
DATA_dibujo_8_caverna:
	defb 00bh,028h	; 2632
	defb 0ffh,0f8h,0ffh,0ffh,0ffh,0d7h,0feh,001h,000h,00ch,02bh	; 2634  ..........+
	defb 0ffh,0f5h,077h,0ffh,0feh,0b8h,0b8h,000h,080h,008h,01dh	; 263f  ..w........
	defb 0ffh,0e8h,0e9h,0efh,0feh,0c0h,010h,001h,000h,008h,003h	; 264a  ...........
	defb 0ffh,0f1h,030h,0dfh,0fdh,000h,010h,001h,000h,008h,000h	; 2655  ..0........
	defb 0feh,060h,068h,0ffh,07ah,000h,010h,001h,000h,008h,000h	; 2660  .`h.z......
	defb 0f4h,030h,020h,0cfh,0b4h,000h,010h,001h,000h,000h,000h	; 266b  .0 ........
	defb 0e8h,020h,028h,047h,01ch,000h,000h,001h,000h,000h,000h	; 2676  . (G.......
	defb 0f0h,030h,020h,042h,010h,000h,000h,001h,000h,000h,000h	; 2681  .0 B.......
	defb 0e0h,030h,000h,043h,008h,000h,000h,000h,000h,000h,000h	; 268c  .0.C.......
	defb 0f0h,010h,000h,042h,010h,000h,000h,000h,000h,000h,000h	; 2697  ...B.......
	defb 0e0h,010h,000h,041h,028h,000h,000h,000h,000h,000h,000h	; 26a2  ...A(......
	defb 0f0h,000h,000h,042h,010h,000h,008h,000h,000h,000h,000h	; 26ad  ...B.......
	defb 0f8h,080h,000h,003h,020h,000h,0adh,000h,000h,000h,000h	; 26b8  .... ......
	defb 0d0h,080h,000h,002h,000h,000h,0c0h,002h,000h,000h,000h	; 26c3  ...........
	defb 0e1h,000h,040h,000h,020h,040h,000h,00ch,000h,000h,000h	; 26ce  ..@. @.....
	defb 0c3h,000h,000h,002h,020h,032h,000h,018h,000h,000h,000h	; 26d9  .... 2.....
	defb 082h,000h,040h,002h,000h,01ch,000h,010h,000h,000h,000h	; 26e4  ..@........
	defb 046h,000h,080h,002h,000h,038h,000h,020h,000h,001h,000h	; 26ef  F....8. ...
	defb 08ch,002h,082h,000h,000h,004h,000h,010h,020h,001h,000h	; 26fa  ........ ..
	defb 04ch,001h,010h,002h,000h,000h,000h,00ah,020h,001h,000h	; 2705  L....... ..
	defb 098h,000h,0a0h,000h,000h,014h,000h,01ch,020h,001h,000h	; 2710  ........ ..
	defb 090h,014h,000h,002h,000h,012h,000h,000h,020h,001h,000h	; 271b  ........ ..
	defb 018h,000h,000h,004h,000h,025h,000h,000h,000h,003h,000h	; 2726  .....%.....
	defb 0b0h,000h,000h,006h,000h,016h,080h,060h,020h,003h,080h	; 2731  .......` ..
	defb 038h,000h,000h,004h,001h,0a2h,0e1h,0c0h,040h,000h,080h	; 273c  8.......@..
	defb 0b8h,000h,000h,006h,002h,050h,006h,000h,020h,000h,040h	; 2747  .....P.. .@
	defb 038h,008h,008h,007h,000h,021h,0ffh,0e0h,040h,000h,0a8h	; 2752  8....!..@..
	defb 0b0h,008h,008h,00fh,0bch,0ffh,0ffh,05ch,0e0h,008h,007h	; 275d  .......\...
	defb 028h,008h,008h,02dh,047h,0aeh,088h,081h,0f0h,000h,011h	; 2768  (..-G......
	defb 0b0h,008h,009h,07fh,001h,010h,000h,0f1h,0c8h,050h,02fh	; 2773  .........P/
	defb 0d8h,018h,06ah,08dh,000h,000h,0afh,05eh,0aeh,005h,002h	; 277e  ..j....^...
	defb 099h,01ah,098h,01bh,080h,000h,012h,08eh,055h,000h,000h	; 2789  ........U..
	defb 0dfh,038h,018h,01bh,054h,01ah,000h,000h,000h,000h,000h	; 2794  .8..T......
	defb 0adh,070h,018h,035h,0bah,0f7h,000h,000h,000h,025h,05ch	; 279f  .p.5.....%\
	defb 04eh,0d8h,014h,022h,0fch,028h,000h,000h,003h,0aeh,000h	; 27aa  N..".(.....
	defb 0afh,0ach,01ch,000h,05eh,000h,01fh,054h,000h,050h,000h	; 27b5  ....^..T.P.
	defb 0d7h,0aah,03ah,000h,065h,0c0h,0feh,080h,000h,002h,0eah	; 27c0  ..:.e......
	defb 0ebh,0adh,0bdh,004h,000h,0a0h,014h,000h,077h,0ddh,0ffh	; 27cb  ........w..
	defb 0dah,06fh,07eh,0eah,000h,010h,000h,02bh,0fdh,0ffh,0ffh	; 27d6  .o~....+...
	defb 0edh,0f6h,0ffh,0f7h,0f0h,000h,007h,05fh,0fah,0afh,09fh	; 27e1  ......._...

; ----------------------------------------------------------------------
; DATOS dibujo_8_colores: Los 55 atributos del dibujo 8
;   0x27ec..0x2823  (55 bytes)
DATA_dibujo_8_colores:
	defb 007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h	; 27ec  ...........
	defb 007h,007h,004h,007h,007h,006h,006h,006h,007h,007h,007h	; 27f7  ...........
	defb 007h,004h,004h,007h,007h,006h,006h,006h,006h,006h,006h	; 2802  ...........
	defb 007h,007h,007h,007h,006h,006h,006h,006h,006h,001h,006h	; 280d  ...........
	defb 007h,007h,007h,007h,007h,006h,001h,001h,001h,001h,001h	; 2818  ...........

; ----------------------------------------------------------------------
; DATOS dibujo_9_principe_cobra: Dibujo 9. El Principe Cobra: 7 casillas por
;   40 puntos
;   0x2823..0x293d  (282 bytes)
DATA_dibujo_9_principe_cobra:
	defb 007h,028h	; 2823
	defb 000h,000h,000h,000h,000h,000h,000h	; 2825
	defb 000h,000h,000h,000h,000h,000h,000h	; 282c
	defb 000h,000h,000h,01dh,0e0h,030h,000h	; 2833
	defb 000h,000h,001h,0f3h,0fbh,0fch,000h	; 283a
	defb 000h,000h,007h,0edh,0fdh,0c6h,000h	; 2841
	defb 000h,000h,00dh,0d6h,07ah,03ah,000h	; 2848
	defb 000h,000h,01bh,0bbh,01fh,0d1h,000h	; 284f
	defb 000h,000h,02bh,0f7h,0afh,04ah,0a0h	; 2856
	defb 000h,000h,09fh,0efh,02dh,0eeh,050h	; 285d
	defb 000h,005h,02fh,0dfh,09fh,0f3h,020h	; 2864
	defb 000h,00ah,05fh,0dfh,0fdh,0cdh,050h	; 286b
	defb 000h,055h,06ah,0e7h,0fah,0beh,028h	; 2872
	defb 000h,0a8h,01dh,05bh,0fbh,0ffh,014h	; 2879
	defb 001h,050h,040h,02fh,0efh,0feh,040h	; 2880
	defb 002h,082h,0aah,005h,055h,081h,0a0h	; 2887
	defb 004h,015h,054h,0a8h,000h,023h,054h	; 288e
	defb 00ah,02bh,0fah,0b5h,054h,053h,0fah	; 2895
	defb 004h,05fh,0f4h,054h,0a8h,0a7h,0f4h	; 289c
	defb 00ah,0bfh,0f3h,02ah,0f5h,0f7h,03ah	; 28a3
	defb 015h,05fh,0edh,015h,07dh,0f6h,0fch	; 28aa
	defb 003h,0ffh,0eeh,088h,0fdh,0f6h,0feh	; 28b1
	defb 015h,0fch,0f5h,04ch,07dh,0ffh,07ch	; 28b8
	defb 00fh,0fbh,07ah,0a6h,0bfh,0feh,0beh	; 28bf
	defb 01fh,0e6h,0cfh,056h,05fh,0f7h,0fdh	; 28c6
	defb 02fh,0f5h,091h,0a3h,02fh,077h,0feh	; 28cd
	defb 01eh,02bh,02ah,071h,05fh,0bbh,0ffh	; 28d4
	defb 02dh,0d5h,095h,0fch,0afh,0bbh,0beh	; 28db
	defb 01bh,0dbh,042h,0aeh,0d7h,09bh,0bfh	; 28e2
	defb 03bh,0deh,038h,015h,062h,09bh,09ah	; 28e9
	defb 019h,0bdh,05fh,0e0h,098h,0d7h,0c7h	; 28f0
	defb 024h,07eh,0abh,0ffh,0cch,04fh,0beh	; 28f7
	defb 01ah,0bfh,045h,07fh,0e3h,0efh,0cch	; 28fe
	defb 01dh,072h,0f0h,02bh,0f8h,027h,022h	; 2905
	defb 01fh,0efh,03fh,080h,01fh,0f7h,09ch	; 290c
	defb 01fh,0dah,05fh,0ffh,0ffh,0fbh,01eh	; 2913
	defb 00fh,0ddh,08ah,0ffh,0ffh,0ffh,09ch	; 291a
	defb 00fh,0dah,0a1h,055h,0ffh,0ffh,038h	; 2921
	defb 00fh,0e4h,07ch,000h,0afh,0fdh,074h	; 2928
	defb 00fh,0aah,0bfh,0ffh,001h,0e9h,0b8h	; 292f
	defb 007h,054h,057h,0ffh,0ffh,051h,050h	; 2936

; ----------------------------------------------------------------------
; DATOS dibujo_9_colores: Los 35 atributos del dibujo 9
;   0x293d..0x2960  (35 bytes)
DATA_dibujo_9_colores:
	defb 004h,004h,004h,004h,004h,004h,004h	; 293d
	defb 004h,004h,004h,004h,004h,004h,004h	; 2944
	defb 004h,004h,004h,004h,004h,004h,004h	; 294b
	defb 004h,004h,004h,004h,004h,004h,004h	; 2952
	defb 004h,004h,004h,004h,004h,004h,004h	; 2959

; ----------------------------------------------------------------------
; DATOS dibujo_10_dragon: Dibujo 10. El dragon del Templo Cobra y el del
;   castillo: 11 casillas por 40 puntos
;   0x2960..0x2b1a  (442 bytes)
DATA_dibujo_10_dragon:
	defb 00bh,028h	; 2960
	defb 007h,0e8h,000h,000h,000h,000h,0bfh,0ffh,044h,000h,000h	; 2962  ........D..
	defb 08fh,0f4h,000h,000h,000h,000h,05fh,0feh,038h,000h,000h	; 296d  ......_.8..
	defb 0dfh,0feh,000h,000h,000h,000h,0bfh,0feh,010h,000h,000h	; 2978  ...........
	defb 0ffh,0feh,022h,000h,000h,001h,04fh,0deh,028h,000h,000h	; 2983  .."...O.(..
	defb 0ffh,0feh,0f6h,000h,000h,002h,0f3h,0a9h,05ch,000h,000h	; 298e  ........\..
	defb 0ffh,0ffh,0fch,000h,000h,005h,0ffh,0d0h,0fch,000h,000h	; 2999  ...........
	defb 0ffh,0ffh,0fch,000h,000h,03ah,0ffh,0a3h,0ffh,080h,000h	; 29a4  .....:.....
	defb 0ffh,0ffh,0f8h,000h,000h,04dh,03fh,04fh,0f8h,040h,000h	; 29af  .....M?O.@.
	defb 0fch,0bfh,0c0h,000h,000h,04eh,0c6h,0bfh,005h,000h,000h	; 29ba  .....N.....
	defb 0feh,04eh,0c4h,000h,000h,09fh,0fdh,000h,0aah,000h,000h	; 29c5  .N.........
	defb 0ffh,005h,02eh,000h,000h,0bfh,0fah,035h,0d7h,000h,000h	; 29d0  .......5...
	defb 07fh,083h,0fah,000h,001h,0bfh,0fch,0ffh,0ffh,000h,000h	; 29db  ...........
	defb 07fh,083h,0f8h,000h,002h,0ffh,0fch,03fh,0feh,000h,000h	; 29e6  .......?...
	defb 0bfh,043h,0c0h,000h,005h,0ffh,0f9h,0c7h,0feh,002h,000h	; 29f1  .C.........
	defb 05fh,0a7h,090h,000h,01fh,0ffh,0f8h,0a0h,0feh,004h,000h	; 29fc  _..........
	defb 03fh,0c7h,0a0h,000h,03fh,0ffh,0f9h,0d4h,03ch,004h,000h	; 2a07  ?...?...<..
	defb 05fh,0cfh,040h,000h,05fh,00fh,0f1h,0fah,09ch,00ch,000h	; 2a12  _.@._......
	defb 03fh,097h,088h,000h,0beh,077h,0f2h,07dh,044h,00eh,000h	; 2a1d  ?....w.}D..
	defb 03fh,0afh,0d8h,001h,0f8h,0c2h,0f2h,03fh,0a2h,00fh,000h	; 2a28  ?......?...
	defb 01fh,0dfh,0b8h,007h,0f1h,043h,0f4h,03fh,0ddh,01dh,010h	; 2a33  .....C.?...
	defb 01bh,0cfh,0d0h,00fh,0deh,001h,0f4h,01fh,0a2h,03eh,0b0h	; 2a3e  .........>.
	defb 013h,097h,0d0h,01fh,0aah,001h,074h,00fh,0c0h,00fh,0d0h	; 2a49  ......t....
	defb 007h,0feh,020h,07eh,038h,000h,0f8h,00fh,080h,007h,0e0h	; 2a54  .. ~8......
	defb 003h,0f8h,040h,0fch,0c8h,000h,07ch,007h,080h,02fh,0c0h	; 2a5f  ..@...|../.
	defb 003h,0e0h,000h,07dh,000h,020h,0fah,007h,000h,057h,0c0h	; 2a6a  ...}. ...W.
	defb 00fh,0a8h,000h,07eh,000h,040h,07ch,003h,000h,0ffh,0e8h	; 2a75  ...~.@|....
	defb 057h,0d4h,000h,038h,002h,0c0h,03ah,002h,000h,0ffh,0fch	; 2a80  W..8..:....
	defb 0ebh,080h,000h,020h,000h,080h,05ch,002h,000h,0fbh,0fch	; 2a8b  ... ..\....
	defb 03fh,040h,000h,000h,00bh,000h,03eh,000h,001h,0ebh,0fah	; 2a96  ?@....>....
	defb 01bh,080h,000h,000h,054h,000h,07ch,000h,007h,0f7h,0bdh	; 2aa1  ....T.|....
	defb 017h,080h,000h,000h,020h,000h,03ah,004h,00fh,0ebh,0deh	; 2aac  .... .:....
	defb 00fh,080h,000h,000h,00ch,000h,07ch,038h,00fh,041h,0eeh	; 2ab7  ......|8.A.
	defb 007h,041h,000h,005h,050h,000h,038h,0c0h,006h,001h,0deh	; 2ac2  .A..P.8....
	defb 017h,0b2h,000h,00bh,0a0h,000h,075h,000h,006h,001h,08eh	; 2acd  ......u....
	defb 02fh,0dch,000h,035h,080h,000h,03fh,0e1h,00ch,003h,0c6h	; 2ad8  /..5..?....
	defb 07fh,0bch,000h,04bh,040h,000h,03eh,01eh,010h,007h,08fh	; 2ae3  ...K@.>....
	defb 03fh,0d0h,001h,0deh,080h,000h,03fh,000h,000h,00bh,0efh	; 2aee  ?.....?....
	defb 03fh,0a0h,002h,0efh,000h,000h,030h,000h,002h,000h,0efh	; 2af9  ?.....0....
	defb 07eh,000h,00dh,0cah,000h,000h,020h,000h,003h,001h,0ffh	; 2b04  ~..... ....
	defb 0ffh,080h,03bh,092h,088h,000h,000h,000h,006h,082h,0ffh	; 2b0f  ..;........

; ----------------------------------------------------------------------
; DATOS dibujo_10_colores: Los 55 atributos del dibujo 10
;   0x2b1a..0x2b51  (55 bytes)
DATA_dibujo_10_colores:
	defb 002h,002h,002h,004h,004h,004h,004h,004h,004h,004h,004h	; 2b1a  ...........
	defb 032h,002h,002h,004h,004h,004h,004h,004h,004h,002h,002h	; 2b25  2..........
	defb 032h,002h,002h,004h,004h,004h,004h,004h,004h,002h,002h	; 2b30  2..........
	defb 032h,002h,002h,004h,002h,002h,004h,004h,002h,002h,002h	; 2b3b  2..........
	defb 032h,002h,002h,002h,002h,002h,004h,004h,002h,002h,032h	; 2b46  2.........2

; ----------------------------------------------------------------------
; DATOS dibujo_11_hechicero: Dibujo 11. El Hechicero del Templo: 11 casillas
;   por 40 puntos
;   0x2b51..0x2d0b  (442 bytes)
DATA_dibujo_11_hechicero:
	defb 00bh,028h	; 2b51
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2b53  ...........
	defb 010h,000h,000h,000h,000h,000h,000h,000h,000h,000h,008h	; 2b5e  ...........
	defb 008h,000h,000h,001h,001h,000h,080h,000h,000h,000h,010h	; 2b69  ...........
	defb 004h,000h,000h,001h,002h,000h,040h,000h,000h,000h,020h	; 2b74  ......@... 
	defb 006h,000h,000h,001h,002h,000h,040h,080h,000h,000h,060h	; 2b7f  ......@...`
	defb 005h,080h,000h,001h,006h,000h,060h,080h,000h,001h,0a0h	; 2b8a  ......`....
	defb 003h,0c0h,000h,000h,007h,028h,0a0h,080h,000h,003h,0c0h	; 2b95  .....(.....
	defb 003h,0e0h,000h,003h,003h,055h,0c0h,080h,000h,007h,0c0h	; 2ba0  .....U.....
	defb 003h,0f8h,000h,006h,0a2h,0feh,080h,080h,000h,01fh,0c0h	; 2bab  ...........
	defb 003h,0fch,000h,007h,001h,0bbh,001h,000h,000h,03fh,0c0h	; 2bb6  .........?.
	defb 001h,0ffh,080h,005h,0c0h,092h,083h,0a0h,001h,0ffh,080h	; 2bc1  ...........
	defb 001h,0ffh,078h,01bh,0d1h,0ffh,00bh,0d8h,01eh,0ffh,080h	; 2bcc  ..x........
	defb 001h,0feh,0abh,06bh,0a1h,0feh,085h,0d6h,0d5h,07fh,080h	; 2bd7  ...k.......
	defb 001h,0d5h,004h,0f7h,0d3h,0ffh,00bh,0efh,020h,0abh,080h	; 2be2  ........ ..
	defb 002h,0a0h,0ebh,0e7h,0ebh,083h,0d7h,0e7h,0d7h,005h,040h	; 2bed  ..........@
	defb 003h,00fh,0d7h,0f7h,0d5h,0d5h,02bh,0efh,0ebh,0f0h,0c0h	; 2bf8  ......+....
	defb 000h,0ffh,0afh,0e7h,0beh,0d7h,0fdh,0e7h,0f5h,0ffh,000h	; 2c03  ...........
	defb 01fh,0fdh,05fh,0cfh,0ffh,07eh,0ffh,0f3h,0fah,0bfh,0f8h	; 2c0e  .._..~.....
	defb 067h,0fah,0bfh,0afh,0ffh,0fbh,0ffh,0f5h,0fdh,05fh,0e6h	; 2c19  g........_.
	defb 001h,0fdh,03fh,0cfh,0f7h,0fbh,0efh,0f3h,0fch,0bfh,080h	; 2c24  ..?........
	defb 000h,0fah,07fh,0efh,0f5h,0b1h,0adh,0f7h,0feh,05fh,000h	; 2c2f  ........._.
	defb 000h,07ch,0ffh,0cfh,0e2h,085h,043h,0f3h,0ffh,03eh,000h	; 2c3a  .|....C..>.
	defb 000h,019h,0ffh,0afh,0e5h,020h,0a5h,0f5h,0ffh,098h,000h	; 2c45  ..... .....
	defb 000h,00dh,07fh,06fh,082h,004h,041h,0f6h,0ffh,030h,000h	; 2c50  ...o..A..0.
	defb 000h,00ah,0ffh,09fh,029h,0ffh,094h,0f9h,0ffh,050h,000h	; 2c5b  ....)....P.
	defb 000h,003h,07fh,0dfh,07dh,0feh,0beh,0ebh,0feh,040h,000h	; 2c66  ....}....@.
	defb 000h,007h,07bh,09eh,07ah,0f7h,05eh,071h,0deh,0a0h,000h	; 2c71  ..{.z.^q...
	defb 004h,027h,09dh,05fh,061h,0fah,086h,0fah,0b8h,0e4h,020h	; 2c7c  .'._a..... 
	defb 004h,024h,082h,09eh,0e5h,0f7h,0a7h,071h,041h,024h,020h	; 2c87  .$.....qA$ 
	defb 006h,020h,013h,05dh,0ach,0fbh,075h,0bah,0c8h,004h,060h	; 2c92  . .]..u...`
	defb 003h,02dh,010h,09fh,024h,0f3h,0a4h,0d1h,008h,0b4h,0c0h	; 2c9d  .-..$......
	defb 003h,05bh,082h,006h,06eh,0f9h,076h,020h,041h,0dah,0c0h	; 2ca8  .[..n.v A..
	defb 003h,0bfh,0ebh,094h,0fdh,0feh,0bfh,029h,057h,0fdh,0c0h	; 2cb3  .......)W..
	defb 013h,0f5h,0ddh,058h,0fdh,0feh,0bfh,01ah,0bbh,0afh,0c8h	; 2cbe  ...X.......
	defb 012h,0f8h,09fh,05eh,0bfh,057h,0fdh,07ah,0b9h,01fh,048h	; 2cc9  ...^.W.z..H
	defb 011h,06dh,0ddh,07eh,05eh,0beh,07ah,07eh,0bbh,0b6h,088h	; 2cd4  .m.~^.z~...
	defb 013h,05ah,0a8h,0abh,0beh,06ch,07dh,0d5h,015h,05ah,0c8h	; 2cdf  .Z...l}..Z.
	defb 03fh,031h,08dh,0b9h,0d7h,0edh,0ebh,09dh,0b1h,08ch,0fch	; 2cea  ?1.........
	defb 03fh,093h,043h,0ffh,09ah,0dch,059h,0ffh,0c2h,0c9h,0fch	; 2cf5  ?.C...Y....
	defb 07eh,081h,0c1h,0fdh,000h,048h,000h,0bdh,083h,081h,07eh	; 2d00  ~....H....~

; ----------------------------------------------------------------------
; DATOS dibujo_11_colores: Los 55 atributos del dibujo 11
;   0x2d0b..0x2d42  (55 bytes)
DATA_dibujo_11_colores:
	defb 004h,004h,004h,004h,007h,004h,007h,004h,004h,004h,004h	; 2d0b  ...........
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h,004h,004h	; 2d16  ...........
	defb 004h,004h,004h,004h,004h,014h,004h,004h,004h,004h,004h	; 2d21  ...........
	defb 002h,002h,004h,004h,002h,032h,002h,004h,004h,002h,002h	; 2d2c  .....2.....
	defb 002h,032h,032h,002h,032h,032h,032h,002h,032h,032h,002h	; 2d37  .22.222.22.

; ----------------------------------------------------------------------
; DATOS dibujo_12_templo_magico: Dibujo 12. El Templo Magico (localidad 20):
;   11 casillas por 32 puntos
;   0x2d42..0x2ea4  (354 bytes)
DATA_dibujo_12_templo_magico:
	defb 00bh,020h	; 2d42
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2d44  ...........
	defb 000h,000h,000h,000h,000h,000h,040h,000h,000h,000h,000h	; 2d4f  ......@....
	defb 000h,000h,000h,000h,000h,001h,0f0h,000h,000h,000h,000h	; 2d5a  ...........
	defb 000h,000h,00fh,000h,000h,006h,0ech,000h,000h,000h,000h	; 2d65  ...........
	defb 000h,000h,01eh,080h,000h,00dh,0f6h,000h,000h,000h,000h	; 2d70  ...........
	defb 000h,000h,03fh,040h,000h,01bh,0abh,000h,000h,000h,000h	; 2d7b  ..?@.......
	defb 000h,000h,03ah,0c0h,000h,000h,000h,000h,000h,000h,000h	; 2d86  ..:........
	defb 000h,000h,000h,000h,000h,01fh,0ffh,000h,000h,000h,000h	; 2d91  ...........
	defb 000h,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,080h,000h	; 2d9c  .?.........
	defb 000h,015h,055h,055h,055h,055h,055h,055h,055h,000h,000h	; 2da7  ..UUUUUUU..
	defb 000h,015h,055h,055h,055h,055h,055h,055h,055h,000h,000h	; 2db2  ..UUUUUUU..
	defb 000h,01fh,0ffh,0ffh,0d5h,055h,055h,0ffh,0ffh,000h,000h	; 2dbd  .....UU....
	defb 000h,000h,000h,000h,07fh,0ffh,0feh,000h,000h,000h,000h	; 2dc8  ...........
	defb 000h,003h,0ffh,0ffh,000h,02ah,0aah,0ffh,0ech,000h,000h	; 2dd3  .....*.....
	defb 000h,003h,09ch,0ffh,07fh,0ffh,0fch,0ffh,0fch,000h,000h	; 2dde  ...........
	defb 000h,003h,09fh,0ffh,07fh,0ffh,0feh,0ffh,0ech,000h,000h	; 2de9  ...........
	defb 002h,020h,0ffh,0fdh,07fh,0ffh,0fch,0ffh,05ch,000h,000h	; 2df4  . ......\..
	defb 000h,020h,0ffh,0aah,07fh,0cfh,0eah,0eah,0bch,000h,080h	; 2dff  . .........
	defb 022h,020h,000h,000h,07fh,0cdh,054h,000h,000h,010h,080h	; 2e0a  " ....T....
	defb 021h,020h,07fh,0ffh,000h,000h,000h,0ffh,0fch,000h,080h	; 2e15  ! .........
	defb 022h,020h,07fh,0ffh,07fh,0ffh,0feh,0ffh,0fch,010h,080h	; 2e20  " .........
	defb 025h,060h,07fh,0ffh,07fh,0ffh,0fch,0ffh,0f8h,000h,080h	; 2e2b  %`.........
	defb 022h,070h,07fh,0ffh,07fh,0ffh,0feh,0ffh,0f4h,030h,080h	; 2e36  "p.......0.
	defb 060h,060h,073h,0ffh,07fh,0ffh,0fch,09fh,0fah,029h,040h	; 2e41  ``s......)@
	defb 060h,070h,073h,0fah,07ch,0ffh,0feh,09fh,054h,011h,080h	; 2e4c  `ps.|...T..
	defb 050h,060h,073h,055h,07ch,0ffh,0f4h,08ah,0aah,011h,040h	; 2e57  P`sU|.....@
	defb 060h,070h,000h,000h,07ch,0e3h,0aah,000h,000h,001h,0a0h	; 2e62  `p..|......
	defb 070h,0e8h,0ffh,0ffh,000h,022h,000h,0ffh,0ffh,000h,040h	; 2e6d  p...."....@
	defb 070h,0d0h,0ffh,0ffh,07fh,0e3h,0feh,0ffh,0ffh,048h,080h	; 2e78  p........H.
	defb 070h,068h,0ffh,0d5h,07fh,0e3h,0feh,0ffh,0d5h,000h,002h	; 2e83  ph.........
	defb 020h,060h,000h,000h,07fh,0e3h,0aah,000h,000h,000h,010h	; 2e8e   `.........
	defb 020h,020h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2e99    .........

; ----------------------------------------------------------------------
; DATOS dibujo_12_colores: Los 44 atributos del dibujo 12
;   0x2ea4..0x2ed0  (44 bytes)
DATA_dibujo_12_colores:
	defb 001h,001h,005h,005h,001h,006h,006h,001h,001h,001h,001h	; 2ea4  ...........
	defb 001h,007h,007h,007h,007h,007h,007h,007h,007h,007h,001h	; 2eaf  ...........
	defb 004h,004h,007h,007h,007h,007h,007h,007h,007h,004h,004h	; 2eba  ...........
	defb 004h,004h,007h,007h,007h,007h,007h,007h,007h,004h,004h	; 2ec5  ...........

; ----------------------------------------------------------------------
; DATOS dibujo_13_castillo: Dibujo 13. El Castillo de Glouster (localidad 17):
;   9 casillas por 40 puntos
;   0x2ed0..0x303a  (362 bytes)
DATA_dibujo_13_castillo:
	defb 009h,028h	; 2ed0
	defb 000h,004h,001h,09eh,062h,080h,000h,000h,000h	; 2ed2  ....b....
	defb 000h,004h,001h,09eh,043h,000h,055h,000h,000h	; 2edb  ....C.U..
	defb 000h,00eh,001h,0edh,0a2h,080h,07fh,000h,000h	; 2ee4  .........
	defb 000h,00eh,000h,05eh,0c3h,000h,03eh,000h,000h	; 2eed  ...^..>..
	defb 000h,00eh,000h,07fh,08ch,0cch,0deh,000h,000h	; 2ef6  .........
	defb 000h,01fh,0e7h,07fh,0dfh,0ffh,0dch,000h,000h	; 2eff  .........
	defb 000h,01eh,0ffh,03fh,0bdh,05fh,0d4h,000h,000h	; 2f08  ...?._...
	defb 000h,015h,07eh,07fh,0f6h,0ffh,0d4h,000h,000h	; 2f11  ..~......
	defb 000h,000h,03fh,03bh,0f7h,0efh,03ch,000h,000h	; 2f1a  ..?;..<..
	defb 000h,039h,0b6h,071h,0e3h,0c6h,07ch,000h,000h	; 2f23  .9.q..|..
	defb 000h,039h,0b7h,031h,0f7h,0c7h,07ch,000h,000h	; 2f2c  .9.1..|..
	defb 000h,03fh,0b6h,071h,0f5h,0c6h,07ch,000h,000h	; 2f35  .?.q..|..
	defb 000h,03fh,0b7h,031h,0f3h,0c7h,078h,000h,000h	; 2f3e  .?.1..x..
	defb 000h,03fh,03eh,071h,0f5h,046h,06ch,000h,000h	; 2f47  .?>q.Fl..
	defb 000h,03bh,0bdh,02ah,0c0h,0abh,068h,000h,000h	; 2f50  .;.*..h..
	defb 000h,01bh,03eh,07fh,000h,07eh,06ch,000h,000h	; 2f59  ..>..~l..
	defb 000h,01fh,0bdh,03eh,077h,03fh,07ah,080h,000h	; 2f62  ...>w?z..
	defb 000h,00fh,03eh,07eh,077h,03eh,074h,0e0h,000h	; 2f6b  ..>~w>t..
	defb 000h,00eh,0bfh,03dh,014h,05dh,07ah,0f0h,000h	; 2f74  ...=.]z..
	defb 000h,00fh,03eh,07eh,077h,03eh,07ch,0f0h,000h	; 2f7d  ..>~w>|..
	defb 000h,00fh,0bdh,03ch,076h,01dh,07ah,0f6h,000h	; 2f86  ...<v.z..
	defb 000h,06fh,03eh,078h,077h,01fh,07ch,0f7h,000h	; 2f8f  .o>xw.|..
	defb 000h,0eeh,0b5h,034h,014h,03eh,06ah,057h,000h	; 2f98  ...4.>jW.
	defb 000h,0f5h,02ah,0abh,077h,017h,054h,0a2h,000h	; 2fa1  ..*.w.T..
	defb 000h,005h,045h,054h,045h,015h,05fh,0ffh,0e0h	; 2faa  ..ETE._..
	defb 01fh,0ffh,0ffh,0ffh,0fah,0aah,0bfh,0feh,000h	; 2fb3  .........
	defb 07fh,0ffh,0ffh,0ffh,0ffh,07fh,0ffh,0f9h,0e0h	; 2fbc  .........
	defb 00fh,0ffh,0ffh,0dfh,0ffh,0ffh,0bbh,0ffh,060h	; 2fc5  ........`
	defb 000h,0bfh,0dfh,0ffh,0ffh,0ffh,0f7h,077h,0c0h	; 2fce  .......w.
	defb 000h,042h,0abh,0feh,0ffh,0ffh,0ffh,0fbh,0fch	; 2fd7  .B.......
	defb 000h,020h,000h,000h,03fh,0ffh,0ffh,0ffh,0ffh	; 2fe0  . ..?....
	defb 000h,01ah,080h,02ah,0a0h,01fh,0ffh,0fbh,0ffh	; 2fe9  ...*.....
	defb 000h,00dh,055h,05dh,040h,000h,01fh,0fdh,0feh	; 2ff2  ..U]@....
	defb 000h,00fh,0eeh,0ffh,0aah,0a0h,0a7h,0ffh,0fdh	; 2ffb  .........
	defb 000h,007h,0f7h,0ffh,0dfh,075h,003h,0d7h,0fbh	; 3004  .....u...
	defb 000h,007h,0efh,0ffh,0beh,0feh,02bh,0ffh,0e6h	; 300d  ......+..
	defb 000h,003h,0f7h,0ffh,0dfh,0fdh,047h,0ffh,014h	; 3016  ......G..
	defb 000h,001h,0fbh,0ffh,0ffh,0eah,01fh,0f0h,0e8h	; 301f  .........
	defb 000h,001h,0f7h,0ffh,0ffh,0f0h,0ffh,00fh,0d0h	; 3028  .........
	defb 000h,001h,0fbh,0ffh,0ffh,0efh,0f0h,0feh,0a8h	; 3031  .........

; ----------------------------------------------------------------------
; DATOS dibujo_13_colores: Los 45 atributos del dibujo 13
;   0x303a..0x3067  (45 bytes)
DATA_dibujo_13_colores:
	defb 007h,002h,007h,007h,007h,007h,007h,007h,007h	; 303a  .........
	defb 007h,007h,007h,007h,007h,007h,007h,007h,007h	; 3043  .........
	defb 007h,007h,007h,007h,003h,007h,007h,005h,007h	; 304c  .........
	defb 004h,004h,004h,004h,004h,004h,004h,004h,004h	; 3055  .........
	defb 007h,006h,006h,006h,006h,006h,004h,004h,004h	; 305e  .........

; ----------------------------------------------------------------------
; DATOS dibujo_14_arca: Dibujo 14. El Arca de la Cobra (localidad 3): 11
;   casillas por 40 puntos
;   0x3067..0x3221  (442 bytes)
DATA_dibujo_14_arca:
	defb 00bh,028h	; 3067
	defb 0ffh,000h,07fh,0ffh,0e0h,000h,007h,0ffh,0feh,000h,0ffh	; 3069  ...........
	defb 0e0h,000h,007h,0feh,000h,01ch,000h,07fh,0e0h,000h,007h	; 3074  ...........
	defb 080h,000h,001h,0e8h,000h,036h,000h,017h,080h,000h,001h	; 307f  .....6.....
	defb 000h,000h,000h,0f0h,000h,02bh,000h,00fh,000h,000h,000h	; 308a  .....+.....
	defb 000h,008h,000h,0e0h,000h,01fh,000h,007h,000h,010h,000h	; 3095  ...........
	defb 000h,008h,000h,040h,000h,00eh,000h,002h,000h,010h,000h	; 30a0  ...@.......
	defb 000h,008h,000h,060h,000h,00ch,000h,006h,000h,010h,000h	; 30ab  ...`.......
	defb 000h,018h,000h,040h,000h,00ch,000h,002h,000h,018h,000h	; 30b6  ...@.......
	defb 000h,030h,000h,060h,000h,01ch,000h,006h,000h,00ch,000h	; 30c1  .0.`.......
	defb 000h,018h,000h,060h,000h,018h,000h,006h,000h,018h,000h	; 30cc  ...`.......
	defb 000h,038h,000h,060h,000h,078h,000h,006h,000h,01ch,000h	; 30d7  .8.`.x.....
	defb 000h,074h,000h,040h,000h,0e0h,000h,002h,000h,02eh,000h	; 30e2  .t.@.......
	defb 000h,0fah,000h,060h,001h,080h,070h,006h,000h,05fh,000h	; 30ed  ...`..p.._.
	defb 000h,07eh,000h,040h,001h,0e1h,08ch,002h,000h,07eh,000h	; 30f8  .~.@.....~.
	defb 000h,07bh,000h,020h,000h,0ffh,002h,004h,000h,0deh,000h	; 3103  .{. .......
	defb 000h,0ffh,000h,040h,000h,01ch,000h,002h,000h,0ffh,000h	; 310e  ...@.......
	defb 000h,0ffh,080h,060h,0ffh,0ffh,0ffh,006h,001h,0ffh,000h	; 3119  ...`.......
	defb 001h,0d7h,080h,040h,040h,000h,002h,002h,001h,0ebh,080h	; 3124  ...@@......
	defb 001h,0efh,080h,060h,05fh,0ffh,0eah,006h,001h,0f7h,080h	; 312f  ...`_......
	defb 001h,0a7h,080h,060h,05fh,0dfh,052h,006h,001h,0e5h,080h	; 313a  ...`_.R....
	defb 001h,0cbh,080h,060h,05eh,0aah,0aah,006h,001h,0d3h,080h	; 3145  ...`^......
	defb 001h,047h,080h,040h,040h,000h,002h,002h,001h,0e2h,080h	; 3150  .G.@@......
	defb 000h,0ebh,000h,020h,07fh,0ffh,0feh,004h,000h,0d7h,000h	; 315b  ... .......
	defb 000h,0e7h,000h,040h,000h,000h,000h,002h,000h,0e7h,000h	; 3166  ...@.......
	defb 001h,0aah,000h,063h,0f7h,0ffh,05fh,046h,000h,055h,080h	; 3171  ...c.._F.U.
	defb 000h,0ffh,000h,040h,000h,000h,000h,002h,000h,0ffh,000h	; 317c  ...@.......
	defb 000h,03ch,000h,07fh,0efh,0ffh,06fh,0d6h,000h,03ch,000h	; 3187  .<....o..<.
	defb 000h,018h,000h,040h,000h,000h,000h,000h,000h,018h,000h	; 3192  ...@.......
	defb 000h,010h,003h,0ffh,0dfh,0ffh,057h,055h,0c0h,008h,000h	; 319d  ......WU...
	defb 000h,018h,000h,000h,000h,000h,000h,000h,000h,018h,000h	; 31a8  ...........
	defb 000h,010h,03fh,0fdh,03fh,0ffh,0fbh,0ffh,05ch,008h,000h	; 31b3  ..?.?...\..
	defb 000h,018h,0ffh,0aah,0bfh,0ffh,051h,055h,0abh,018h,000h	; 31be  ......QU...
	defb 000h,010h,000h,000h,000h,000h,000h,000h,000h,008h,000h	; 31c9  ...........
	defb 000h,00fh,0ffh,0fdh,07fh,0ffh,0f9h,0ffh,0feh,0b0h,000h	; 31d4  ...........
	defb 000h,03fh,0ffh,0eah,0ffh,0ffh,0f4h,0f7h,0f7h,05ch,000h	; 31df  .?.......\.
	defb 000h,0ffh,0f5h,054h,0ffh,0eah,0aah,0aah,0aah,0abh,000h	; 31ea  ...T.......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 31f5  ...........
	defb 00fh,0ffh,0ffh,0f5h,0ffh,0ffh,0fah,07fh,0ffh,0feh,0b0h	; 3200  ...........
	defb 03fh,0ffh,0ffh,0abh,0ffh,0ffh,0d5h,037h,0f7h,0fdh,05ch	; 320b  ?......7..\
	defb 0ffh,0f5h,055h,053h,0ffh,0eah,0aah,0abh,0abh,0aah,0abh	; 3216  ..US.......

; ----------------------------------------------------------------------
; DATOS dibujo_14_colores: Los 55 atributos del dibujo 14
;   0x3221..0x3258  (55 bytes)
DATA_dibujo_14_colores:
	defb 007h,002h,007h,007h,007h,004h,007h,007h,007h,002h,007h	; 3221  ...........
	defb 007h,002h,002h,007h,004h,004h,004h,007h,007h,002h,007h	; 322c  ...........
	defb 002h,032h,002h,007h,006h,006h,006h,007h,002h,032h,002h	; 3237  .2.......2.
	defb 007h,007h,005h,005h,005h,005h,005h,005h,005h,007h,007h	; 3242  ...........
	defb 005h,005h,005h,005h,005h,005h,005h,005h,005h,005h,005h	; 324d  ...........

; ----------------------------------------------------------------------
; DATOS dibujo_15_puerta: Dibujo 15. La puerta del Templo Cobra (localidad
;   10): 11 casillas por 40 puntos
;   0x3258..0x3412  (442 bytes)
DATA_dibujo_15_puerta:
	defb 00bh,028h	; 3258
	defb 0fdh,002h,0fdh,012h,033h,000h,000h,04ch,010h,0bfh,081h	; 325a  ....3..L...
	defb 0feh,031h,0feh,024h,078h,000h,000h,01eh,008h,07fh,018h	; 3265  .1.$x......
	defb 0fch,058h,05dh,000h,0e8h,002h,080h,097h,024h,0bah,034h	; 3270  .X].....$.4
	defb 0ach,0ech,02ah,080h,050h,01eh,0f0h,00ah,000h,054h,06eh	; 327b  ..*.P....Tn
	defb 058h,0dfh,005h,000h,0a4h,05eh,0f4h,025h,000h,0a0h,0f6h	; 3286  X....^.%...
	defb 0b1h,0ffh,0c0h,00eh,000h,09eh,076h,000h,070h,043h,0ffh	; 3291  ......v.pC.
	defb 041h,0ffh,0a1h,01bh,040h,04eh,0f5h,00ah,0d9h,025h,0ffh	; 329c  A...@N...%.
	defb 009h,077h,0d0h,0beh,080h,0dch,0f7h,001h,07ch,04bh,0ddh	; 32a7  .w......|K.
	defb 03ch,0aah,0a4h,02fh,00bh,0ceh,0f3h,020h,0f4h,02ah,0aah	; 32b2  <../... .*.
	defb 0fch,011h,00ah,010h,011h,0deh,077h,0b0h,008h,041h,010h	; 32bd  ......w..A.
	defb 0ffh,000h,004h,004h,00bh,0ceh,0f3h,090h,0a0h,080h,001h	; 32c8  ...........
	defb 0ffh,041h,0d2h,00eh,039h,09eh,077h,0b8h,071h,017h,005h	; 32d3  .A..9.w.q..
	defb 0f7h,0a3h,0e9h,01ah,03bh,0deh,0e7h,038h,058h,0afh,08bh	; 32de  ....;..8X..
	defb 0bbh,0d3h,0dch,03ch,03bh,09eh,077h,0b8h,03dh,077h,097h	; 32e9  ...<;.w.=w.
	defb 057h,0a3h,0e8h,038h,073h,0deh,0a7h,09ch,09ch,02fh,08bh	; 32f4  W..8s..../.
	defb 0efh,0d3h,0dch,01ch,03bh,08eh,077h,0bch,038h,077h,097h	; 32ff  ....;.w.8w.
	defb 0ffh,0a1h,079h,008h,001h,05eh,0f3h,000h,010h,03dh,00bh	; 330a  ..y..^...=.
	defb 0fdh,040h,0bah,025h,021h,08ch,0f7h,040h,0a4h,03ah,005h	; 3315  .@.%!..@.:.
	defb 0fah,09ch,024h,050h,001h,0deh,0f3h,000h,00ah,008h,072h	; 3320  ..$P......r
	defb 0f4h,02eh,052h,0b0h,02bh,09eh,077h,0a8h,00ch,054h,0e8h	; 332b  ..R.+.w..T.
	defb 0a8h,076h,024h,0e4h,053h,0deh,0f3h,014h,066h,028h,0dch	; 3336  .v$.S...f(.
	defb 042h,06fh,008h,0e8h,03bh,0ceh,077h,0bch,036h,041h,0ech	; 3341  Bo..;.w.6A.
	defb 00ah,07fh,084h,02ch,079h,0deh,097h,09ch,064h,083h,0fch	; 334c  ...,y...d..
	defb 015h,07fh,042h,000h,03bh,0ceh,007h,0bch,000h,045h,0fdh	; 3357  ..B.;....E.
	defb 0beh,03bh,080h,030h,079h,0d6h,093h,09ch,00ch,023h,0b8h	; 3362  .;.0y....#.
	defb 07dh,015h,042h,074h,07ah,0ceh,077h,0ach,02ah,045h,051h	; 336d  }.Btz.w.*EQ
	defb 0fah,080h,084h,078h,079h,0deh,0f3h,09ch,05ch,082h,002h	; 3378  ...xy...\..
	defb 0fdh,000h,000h,0fch,03bh,09eh,077h,0bch,07fh,000h,001h	; 3383  ....;.w....
	defb 0fah,00eh,020h,0f8h,079h,0deh,0b3h,03ch,01ch,088h,0e0h	; 338e  .. .y..<...
	defb 0f4h,05fh,0f4h,05ch,07bh,0ceh,075h,0bch,03ah,05fh,0f4h	; 3399  ._.\{.u.:_.
	defb 0f0h,0ffh,0a6h,020h,001h,0deh,0f3h,000h,004h,08bh,0feh	; 33a4  ... .......
	defb 0c1h,0ffh,071h,002h,020h,0ceh,077h,008h,040h,05dh,0ffh	; 33af  ..q. .w.@].
	defb 0a1h,0ffh,0a2h,048h,001h,0deh,0e7h,000h,032h,08bh,0ffh	; 33ba  ...H....2..
	defb 040h,0fdh,051h,014h,02bh,09ch,0f7h,0a8h,069h,015h,07eh	; 33c5  @.Q.+...i.~
	defb 099h,07eh,0a0h,0b8h,051h,0dah,0f3h,094h,054h,08ah,0fdh	; 33d0  .~..Q...T..
	defb 030h,0ffh,0d1h,034h,03bh,0cch,0f7h,0a8h,068h,017h,0feh	; 33db  0..4;...h..
	defb 039h,07ah,0e2h,038h,079h,0deh,0f3h,09ch,05ch,00eh,0bdh	; 33e6  9z.8y...\..
	defb 0f4h,0ffh,0d1h,07ch,03ah,0cch,0f5h,0bch,03ch,017h,0feh	; 33f1  ...|:...<..
	defb 0f8h,0feh,0a8h,068h,079h,0deh,0f3h,094h,034h,02ah,0feh	; 33fc  ...hy...4*.
	defb 0f4h,055h,050h,050h,02ah,0deh,057h,0a8h,008h,015h,054h	; 3407  .UPP*.W...T

; ----------------------------------------------------------------------
; DATOS dibujo_15_colores: Los 55 atributos del dibujo 15
;   0x3412..0x3449  (55 bytes)
DATA_dibujo_15_colores:
	defb 006h,006h,006h,004h,004h,002h,002h,004h,004h,006h,006h	; 3412  ...........
	defb 006h,006h,006h,004h,002h,002h,002h,002h,004h,006h,006h	; 341d  ...........
	defb 006h,006h,006h,004h,002h,002h,002h,002h,004h,006h,006h	; 3428  ...........
	defb 006h,006h,006h,004h,002h,002h,002h,002h,004h,006h,006h	; 3433  ...........
	defb 006h,006h,006h,004h,002h,002h,002h,002h,004h,006h,006h	; 343e  ...........

; ----------------------------------------------------------------------
; DATOS dibujo_16_hueco_de_la_puerta: Dibujo 16. El hueco de la misma puerta,
;   abierta: 4 casillas por 40 puntos
;   0x3449..0x34eb  (162 bytes)
DATA_dibujo_16_hueco_de_la_puerta:
	defb 004h,028h	; 3449
	defb 033h,000h,000h,04ch	; 344b
	defb 078h,000h,000h,01eh	; 344f
	defb 0e8h,000h,000h,097h	; 3453
	defb 050h,000h,000h,00ah	; 3457
	defb 0a4h,000h,000h,025h	; 345b
	defb 000h,000h,000h,000h	; 345f
	defb 040h,000h,000h,00ah	; 3463
	defb 080h,000h,000h,001h	; 3467
	defb 002h,000h,000h,080h	; 346b
	defb 000h,000h,000h,080h	; 346f
	defb 00ah,000h,000h,020h	; 3473
	defb 000h,000h,000h,088h	; 3477
	defb 028h,000h,000h,028h	; 347b
	defb 022h,000h,000h,088h	; 347f
	defb 068h,000h,000h,0ach	; 3483
	defb 022h,000h,000h,0a4h	; 3487
	defb 008h,000h,000h,020h	; 348b
	defb 02ah,000h,000h,080h	; 348f
	defb 008h,000h,000h,020h	; 3493
	defb 02ah,000h,000h,088h	; 3497
	defb 042h,000h,000h,024h	; 349b
	defb 02ah,000h,000h,0ach	; 349f
	defb 06ah,000h,000h,028h	; 34a3
	defb 02ah,000h,000h,02ch	; 34a7
	defb 062h,000h,000h,0a8h	; 34ab
	defb 06ah,000h,000h,0ach	; 34af
	defb 062h,000h,000h,0a8h	; 34b3
	defb 02ah,000h,000h,0ach	; 34b7
	defb 060h,000h,000h,00ch	; 34bb
	defb 06ah,000h,000h,0a4h	; 34bf
	defb 008h,000h,000h,000h	; 34c3
	defb 02ah,000h,000h,0a8h	; 34c7
	defb 002h,000h,000h,020h	; 34cb
	defb 02ah,000h,000h,0a8h	; 34cf
	defb 042h,000h,000h,0a4h	; 34d3
	defb 02ah,000h,000h,0a8h	; 34d7
	defb 06ah,000h,000h,02ch	; 34db
	defb 02ah,000h,000h,02ch	; 34df
	defb 06ah,000h,000h,0a4h	; 34e3
	defb 02ah,000h,000h,0a8h	; 34e7

; ----------------------------------------------------------------------
; DATOS dibujo_16_colores: Los 20 atributos del dibujo 16
;   0x34eb..0x34ff  (20 bytes)
DATA_dibujo_16_colores:
	defb 004h,004h,004h,004h	; 34eb
	defb 002h,002h,002h,002h	; 34ef
	defb 002h,002h,002h,002h	; 34f3
	defb 002h,002h,002h,002h	; 34f7
	defb 002h,002h,002h,002h	; 34fb

; ----------------------------------------------------------------------
; DATOS dibujo_17_copa: Dibujo 17. La copa de oro, de cerca: 6 casillas por 40
;   puntos
;   0x34ff..0x35f1  (242 bytes)
DATA_dibujo_17_copa:
	defb 006h,028h	; 34ff
	defb 000h,000h,000h,000h,000h,000h	; 3501
	defb 05fh,0ffh,0ffh,0ffh,0fdh,02eh	; 3507
	defb 0aah,0ffh,0ffh,0ffh,0eah,05fh	; 350d
	defb 000h,000h,000h,000h,000h,000h	; 3513
	defb 00dh,055h,0fah,0afh,0aah,020h	; 3519
	defb 00bh,0efh,0ffh,05fh,0fch,050h	; 351f
	defb 005h,0dfh,0feh,0ffh,0feh,020h	; 3525
	defb 00bh,0efh,0ffh,07fh,0fdh,050h	; 352b
	defb 007h,0ffh,0feh,0ffh,0feh,020h	; 3531
	defb 003h,0efh,0fdh,0ffh,0ffh,040h	; 3537
	defb 005h,0f7h,0fbh,0ffh,0feh,020h	; 353d
	defb 003h,0ffh,0fdh,0ffh,0fch,040h	; 3543
	defb 001h,0ffh,0fbh,0ffh,0feh,080h	; 3549
	defb 002h,0ffh,0f7h,0ffh,0fch,040h	; 354f
	defb 001h,07fh,0fbh,0ffh,0fch,080h	; 3555
	defb 000h,0bfh,0f7h,0ffh,0f9h,000h	; 355b
	defb 000h,07fh,0fbh,0ffh,0f6h,000h	; 3561
	defb 000h,01fh,0fdh,0fdh,0d8h,000h	; 3567
	defb 000h,007h,0fah,0eah,0a0h,000h	; 356d
	defb 000h,000h,055h,054h,000h,000h	; 3573
	defb 000h,000h,000h,000h,000h,000h	; 3579
	defb 000h,000h,015h,048h,000h,000h	; 357f
	defb 000h,000h,00bh,0d0h,000h,000h	; 3585
	defb 000h,000h,00fh,0a0h,000h,000h	; 358b
	defb 000h,000h,007h,080h,000h,000h	; 3591
	defb 000h,000h,007h,0a0h,000h,000h	; 3597
	defb 000h,000h,007h,080h,000h,000h	; 359d
	defb 000h,000h,007h,0a0h,000h,000h	; 35a3
	defb 000h,000h,007h,040h,000h,000h	; 35a9
	defb 000h,000h,007h,020h,000h,000h	; 35af
	defb 000h,000h,007h,040h,000h,000h	; 35b5
	defb 000h,000h,007h,0a0h,000h,000h	; 35bb
	defb 000h,000h,00fh,090h,000h,000h	; 35c1
	defb 000h,000h,00fh,0a0h,000h,000h	; 35c7
	defb 000h,000h,01fh,098h,000h,000h	; 35cd
	defb 000h,000h,000h,000h,000h,000h	; 35d3
	defb 003h,0ffh,0ffh,0c5h,0ffh,0c0h	; 35d9
	defb 00fh,07fh,0ffh,0e2h,0bfh,0f0h	; 35df
	defb 01ah,0abh,0fdh,059h,055h,0f8h	; 35e5
	defb 000h,000h,000h,000h,000h,000h	; 35eb

; ----------------------------------------------------------------------
; DATOS dibujo_17_colores: Los 30 atributos del dibujo 17
;   0x35f1..0x360f  (30 bytes)
DATA_dibujo_17_colores:
	defb 006h,006h,006h,006h,006h,006h	; 35f1
	defb 006h,006h,006h,006h,006h,006h	; 35f7
	defb 006h,006h,006h,006h,006h,006h	; 35fd
	defb 006h,006h,006h,006h,006h,006h	; 3603
	defb 006h,006h,006h,006h,006h,006h	; 3609

; ----------------------------------------------------------------------
; DATOS dibujo_18_reloj: Dibujo 18. El reloj de arena, de cerca: 4 casillas
;   por 40 puntos
;   0x360f..0x36b1  (162 bytes)
DATA_dibujo_18_reloj:
	defb 004h,028h	; 360f
	defb 000h,000h,000h,000h	; 3611
	defb 0ffh,0ffh,0ffh,0ffh	; 3615
	defb 0d5h,001h,007h,0ffh	; 3619
	defb 0eah,0aah,0aah,0bfh	; 361d
	defb 0ffh,0ffh,0ffh,0ffh	; 3621
	defb 000h,000h,000h,000h	; 3625
	defb 03eh,000h,000h,07ch	; 3629
	defb 02eh,000h,000h,06ch	; 362d
	defb 036h,07fh,0feh,04ch	; 3631
	defb 02eh,060h,012h,06ch	; 3635
	defb 036h,050h,00ah,05ch	; 3639
	defb 01ch,020h,014h,028h	; 363d
	defb 014h,030h,024h,038h	; 3641
	defb 01ch,024h,014h,028h	; 3645
	defb 014h,01ah,0a8h,028h	; 3649
	defb 01ch,014h,0e8h,038h	; 364d
	defb 01ch,00dh,0b0h,038h	; 3651
	defb 01ch,007h,060h,038h	; 3655
	defb 014h,001h,080h,038h	; 3659
	defb 014h,001h,080h,028h	; 365d
	defb 01ch,006h,060h,038h	; 3661
	defb 014h,00ch,010h,028h	; 3665
	defb 01ch,019h,048h,028h	; 3669
	defb 01ch,031h,024h,028h	; 366d
	defb 014h,020h,014h,038h	; 3671
	defb 01ch,051h,00ah,028h	; 3675
	defb 014h,060h,012h,038h	; 3679
	defb 02eh,042h,08ah,06ch	; 367d
	defb 036h,0a0h,085h,05ch	; 3681
	defb 026h,0c0h,009h,06ch	; 3685
	defb 036h,089h,045h,04ch	; 3689
	defb 02eh,0ffh,0ffh,06ch	; 368d
	defb 036h,000h,000h,05ch	; 3691
	defb 000h,000h,000h,000h	; 3695
	defb 077h,000h,000h,0f7h	; 3699
	defb 0efh,0ffh,0abh,0fbh	; 369d
	defb 0d5h,075h,055h,0fdh	; 36a1
	defb 0eah,0ffh,0ffh,0ebh	; 36a5
	defb 0ffh,0ffh,0ffh,055h	; 36a9
	defb 000h,000h,000h,000h	; 36ad

; ----------------------------------------------------------------------
; DATOS dibujo_18_colores: Los 20 atributos del dibujo 18
;   0x36b1..0x36c5  (20 bytes)
DATA_dibujo_18_colores:
	defb 006h,006h,006h,006h	; 36b1
	defb 006h,005h,005h,006h	; 36b5
	defb 006h,005h,005h,006h	; 36b9
	defb 006h,005h,005h,006h	; 36bd
	defb 006h,006h,006h,006h	; 36c1

; ----------------------------------------------------------------------
; DATOS dibujo_19_silex: Dibujo 19. El silex, de cerca: 11 casillas por 24
;   puntos
;   0x36c5..0x37cf  (266 bytes)
DATA_dibujo_19_silex:
	defb 00bh,018h	; 36c5
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 36c7  ...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 36d2  ...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 36dd  ...........
	defb 001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 36e8  ...........
	defb 004h,028h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 36f3  .(.........
	defb 02eh,0f7h,050h,000h,000h,000h,000h,000h,000h,000h,000h	; 36fe  ..P........
	defb 05bh,0ffh,0efh,0e1h,080h,000h,000h,000h,000h,000h,000h	; 3709  [..........
	defb 009h,07fh,0ffh,0ffh,041h,0eah,0a8h,000h,000h,000h,000h	; 3714  ....A......
	defb 061h,0afh,0fdh,05fh,02ah,0fdh,0f5h,000h,000h,000h,000h	; 371f  a.._*......
	defb 074h,0f7h,0ffh,0efh,0ddh,0ffh,0eeh,0abh,0a0h,000h,000h	; 372a  t..........
	defb 0f8h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0dfh,0dfh,0c0h,000h	; 3735  ...........
	defb 074h,0ffh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f7h,000h	; 3740  t..........
	defb 0bah,07eh,0abh,0fah,0ffh,0ffh,0ffh,0ffh,0ffh,0abh,0ach	; 374b  .~.........
	defb 0dch,0bfh,0dfh,0fdh,07fh,0ffh,0ffh,0feh,0fbh,0fch,000h	; 3756  ...........
	defb 0bah,07fh,0ffh,0ffh,0ffh,0f7h,0fdh,0fdh,050h,030h,000h	; 3761  ........P0.
	defb 0dch,07fh,0ffh,0ffh,0ffh,0abh,0eah,0b8h,000h,000h,000h	; 376c  ...........
	defb 0a8h,0afh,0f5h,0f7h,0f7h,041h,054h,000h,000h,000h,000h	; 3777  .....AT....
	defb 072h,05bh,0aah,0eah,0e0h,000h,000h,000h,000h,000h,000h	; 3782  r[.........
	defb 0aah,0f5h,014h,000h,000h,000h,000h,000h,000h,000h,000h	; 378d  ...........
	defb 055h,068h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3798  Uh.........
	defb 022h,050h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 37a3  "P.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 37ae  ...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 37b9  ...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 37c4  ...........

; ----------------------------------------------------------------------
; DATOS dibujo_19_colores: Los 33 atributos del dibujo 19
;   0x37cf..0x37f0  (33 bytes)
DATA_dibujo_19_colores:
	defb 007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h	; 37cf  ...........
	defb 006h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h	; 37da  ...........
	defb 006h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h	; 37e5  ...........

; ----------------------------------------------------------------------
; DATOS dibujo_20_llave: Dibujo 20. La llave, de cerca: 7 casillas por 24
;   puntos
;   0x37f0..0x389a  (170 bytes)
DATA_dibujo_20_llave:
	defb 007h,018h	; 37f0
	defb 000h,000h,000h,000h,000h,000h,000h	; 37f2
	defb 001h,0e0h,000h,000h,000h,000h,000h	; 37f9
	defb 007h,0f0h,000h,000h,000h,000h,000h	; 3800
	defb 00dh,0d8h,000h,000h,000h,000h,000h	; 3807
	defb 00ah,078h,000h,000h,000h,000h,000h	; 380e
	defb 01eh,03ch,000h,000h,000h,000h,000h	; 3815
	defb 01ah,02ch,000h,000h,000h,000h,000h	; 381c
	defb 014h,03ch,000h,000h,000h,000h,000h	; 3823
	defb 03ch,01eh,000h,000h,000h,000h,000h	; 382a
	defb 034h,01eh,000h,000h,0ffh,0ffh,0f0h	; 3831
	defb 02ch,01dh,0ffh,0ffh,0f0h,000h,0e8h	; 3838
	defb 034h,01bh,0ffh,0ffh,0ffh,0ffh,0c4h	; 383f
	defb 02ch,01ah,0a3h,0efh,0ffh,0ffh,0c4h	; 3846
	defb 034h,01dh,0ffh,0d5h,0fdh,0fdh,068h	; 384d
	defb 03ch,01eh,000h,000h,0eah,0aah,0b0h	; 3854
	defb 034h,01eh,000h,000h,000h,000h,000h	; 385b
	defb 01ah,03ch,000h,000h,0ffh,0ffh,080h	; 3862
	defb 016h,02ch,000h,000h,0ffh,0ffh,040h	; 3869
	defb 01ah,02ch,000h,000h,0f9h,09fh,080h	; 3870
	defb 00fh,058h,000h,000h,0f9h,09fh,040h	; 3877
	defb 00fh,0f8h,000h,000h,0e0h,007h,080h	; 387e
	defb 006h,070h,000h,000h,0e0h,007h,040h	; 3885
	defb 001h,0e0h,000h,000h,000h,007h,080h	; 388c
	defb 000h,000h,000h,000h,000h,000h,000h	; 3893

; ----------------------------------------------------------------------
; DATOS dibujo_20_colores: Los 21 atributos del dibujo 20
;   0x389a..0x38af  (21 bytes)
DATA_dibujo_20_colores:
	defb 006h,006h,006h,006h,006h,006h,006h	; 389a
	defb 006h,006h,006h,006h,006h,006h,006h	; 38a1
	defb 006h,006h,006h,006h,006h,006h,006h	; 38a8

; ----------------------------------------------------------------------
; DATOS dibujo_21_balsa: Dibujo 21. La balsa, de cerca: 8 casillas por 32
;   puntos
;   0x38af..0x39b1  (258 bytes)
DATA_dibujo_21_balsa:
	defb 008h,020h	; 38af
	defb 000h,000h,000h,000h,020h,000h,000h,000h	; 38b1  .... ...
	defb 000h,000h,008h,007h,060h,000h,000h,000h	; 38b9  ....`...
	defb 000h,000h,007h,03eh,040h,000h,000h,000h	; 38c1  ...>@...
	defb 000h,000h,001h,0ffh,060h,000h,000h,000h	; 38c9  ....`...
	defb 000h,000h,000h,063h,040h,000h,000h,000h	; 38d1  ...c@...
	defb 000h,000h,000h,000h,020h,000h,000h,000h	; 38d9  .... ...
	defb 000h,000h,000h,000h,040h,000h,000h,000h	; 38e1  ....@...
	defb 000h,000h,000h,000h,060h,000h,000h,000h	; 38e9  ....`...
	defb 000h,000h,000h,000h,040h,000h,000h,000h	; 38f1  ....@...
	defb 000h,000h,000h,000h,060h,000h,0f0h,000h	; 38f9  ....`...
	defb 000h,000h,000h,000h,040h,00fh,0e8h,000h	; 3901  ....@...
	defb 000h,000h,000h,000h,060h,09eh,087h,080h	; 3909  ....`...
	defb 000h,000h,000h,000h,04fh,0c8h,07fh,040h	; 3911  ....O..@
	defb 000h,000h,000h,000h,06eh,084h,0f4h,038h	; 3919  ....n..8
	defb 000h,000h,000h,00fh,068h,07eh,043h,0fch	; 3921  ....h~C.
	defb 000h,000h,000h,0fdh,047h,0f4h,027h,0e0h	; 3929  ....G.'.
	defb 000h,000h,00fh,0e9h,06fh,043h,0f2h,01eh	; 3931  ....oC..
	defb 000h,000h,0fdh,007h,074h,03fh,061h,03fh	; 3939  ....t?a?
	defb 000h,009h,0e8h,07fh,083h,0eah,01fh,09fh	; 3941  ........
	defb 000h,0fch,087h,0f4h,03fh,041h,0feh,09eh	; 3949  ....?A..
	defb 007h,0e8h,04fh,0c3h,0fah,01fh,0f5h,020h	; 3951  ..O.... 
	defb 01bh,0c7h,0e4h,03fh,041h,0ffh,0aah,000h	; 3959  ...?A...
	defb 03dh,03fh,042h,07eh,01fh,0f7h,040h,000h	; 3961  =?B~..@.
	defb 03ch,0d6h,03fh,021h,0feh,0eah,000h,000h	; 3969  <.?!....
	defb 019h,0e9h,0fah,013h,0ddh,040h,000h,000h	; 3971  .....@..
	defb 001h,0e6h,0d1h,0f9h,0aah,000h,000h,000h	; 3979  ........
	defb 000h,0cfh,04fh,0f9h,040h,000h,000h,000h	; 3981  ..O.@...
	defb 000h,00fh,037h,0d2h,000h,000h,000h,000h	; 3989  ..7.....
	defb 000h,006h,07bh,0a0h,000h,000h,000h,000h	; 3991  ..{.....
	defb 000h,000h,07ah,000h,000h,000h,000h,000h	; 3999  ..z.....
	defb 000h,000h,030h,000h,000h,000h,000h,000h	; 39a1  ..0.....
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 39a9  ........

; ----------------------------------------------------------------------
; DATOS dibujo_21_colores: Los 32 atributos del dibujo 21
;   0x39b1..0x39d1  (32 bytes)
DATA_dibujo_21_colores:
	defb 007h,007h,007h,007h,004h,007h,007h,007h	; 39b1  ........
	defb 007h,007h,004h,004h,004h,004h,004h,004h	; 39b9  ........
	defb 004h,004h,004h,004h,004h,004h,004h,004h	; 39c1  ........
	defb 004h,004h,004h,004h,004h,004h,004h,004h	; 39c9  ........

; ----------------------------------------------------------------------
; DATOS dibujo_22_espada: Dibujo 22. La espada, de cerca: 8 casillas por 32
;   puntos
;   0x39d1..0x3ad3  (258 bytes)
DATA_dibujo_22_espada:
	defb 008h,020h	; 39d1
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 39d3  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 39db  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 39e3  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 39eb  ........
	defb 003h,0f0h,000h,000h,000h,000h,000h,000h	; 39f3  ........
	defb 00fh,0feh,000h,000h,000h,000h,000h,000h	; 39fb  ........
	defb 00fh,0ffh,0c0h,000h,000h,000h,000h,000h	; 3a03  ........
	defb 007h,0ffh,0f8h,000h,000h,000h,00ch,000h	; 3a0b  ........
	defb 003h,0ffh,0ffh,000h,000h,000h,01eh,000h	; 3a13  ........
	defb 001h,0feh,03fh,0e0h,000h,000h,01ah,000h	; 3a1b  ..?.....
	defb 000h,07fh,0c7h,0fch,000h,000h,00ch,000h	; 3a23  ........
	defb 000h,00fh,0f8h,0ffh,080h,000h,010h,000h	; 3a2b  ........
	defb 000h,001h,0ffh,01fh,0f0h,000h,038h,000h	; 3a33  ......8.
	defb 000h,000h,03fh,0c3h,0feh,000h,030h,000h	; 3a3b  ..?...0.
	defb 000h,000h,007h,0f8h,07fh,0c0h,038h,000h	; 3a43  ......8.
	defb 000h,000h,000h,0fdh,00fh,0f8h,038h,000h	; 3a4b  ......8.
	defb 000h,000h,000h,01fh,0a0h,0ffh,070h,000h	; 3a53  ......p.
	defb 000h,000h,000h,003h,0d4h,03fh,060h,000h	; 3a5b  .....?`.
	defb 000h,000h,000h,000h,07ah,087h,054h,000h	; 3a63  ....z.T.
	defb 000h,000h,000h,000h,00fh,050h,0eeh,080h	; 3a6b  .....P..
	defb 000h,000h,000h,000h,001h,0aah,0cdh,0b0h	; 3a73  ........
	defb 000h,000h,000h,000h,000h,034h,0adh,0b6h	; 3a7b  .....4..
	defb 000h,000h,000h,000h,000h,006h,0cdh,0b6h	; 3a83  ........
	defb 000h,000h,000h,000h,000h,001h,091h,06eh	; 3a8b  .......n
	defb 000h,000h,000h,000h,000h,001h,04ah,02ah	; 3a93  ......J*
	defb 000h,000h,000h,000h,000h,001h,081h,044h	; 3a9b  .......D
	defb 000h,000h,000h,000h,000h,001h,0c0h,008h	; 3aa3  ........
	defb 000h,000h,000h,000h,000h,000h,080h,000h	; 3aab  ........
	defb 000h,000h,000h,000h,000h,003h,000h,000h	; 3ab3  ........
	defb 000h,000h,000h,000h,000h,007h,080h,000h	; 3abb  ........
	defb 000h,000h,000h,000h,000h,006h,080h,000h	; 3ac3  ........
	defb 000h,000h,000h,000h,000h,003h,000h,000h	; 3acb  ........

; ----------------------------------------------------------------------
; DATOS dibujo_22_colores: Los 32 atributos del dibujo 22
;   0x3ad3..0x3af3  (32 bytes)
DATA_dibujo_22_colores:
	defb 005h,005h,005h,007h,007h,007h,006h,007h	; 3ad3  ........
	defb 005h,005h,005h,005h,005h,005h,006h,007h	; 3adb  ........
	defb 007h,007h,007h,005h,005h,005h,006h,006h	; 3ae3  ........
	defb 007h,007h,007h,007h,007h,006h,006h,006h	; 3aeb  ........

; ----------------------------------------------------------------------
; DATOS dibujo_23_icono_rumbos: Dibujo 23. Los iconos 1 a 4: las flechas de
;   oeste, norte, sur y este: 12 casillas por 24 puntos
;   0x3af3..0x3c15  (290 bytes)
DATA_dibujo_23_icono_rumbos:
	defb 00ch,018h	; 3af3
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3af5  ............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3b01  ............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3b0d  ............
	defb 000h,000h,000h,000h,018h,000h,000h,0ffh,000h,000h,000h,000h	; 3b19  ............
	defb 000h,020h,000h,000h,03ch,000h,000h,0ffh,000h,000h,004h,000h	; 3b25  . ..<.......
	defb 000h,060h,000h,000h,07eh,000h,000h,0ffh,000h,000h,006h,000h	; 3b31  .`..~.......
	defb 000h,0e0h,000h,000h,0ffh,000h,000h,0ffh,000h,000h,007h,000h	; 3b3d  ............
	defb 001h,0e0h,000h,001h,0ffh,080h,000h,0ffh,000h,000h,007h,080h	; 3b49  ............
	defb 003h,0ffh,0f8h,003h,0ffh,0c0h,000h,0e3h,000h,01fh,0ffh,0c0h	; 3b55  ............
	defb 007h,0ffh,0f8h,007h,0ffh,0e0h,000h,0dfh,000h,01fh,0ffh,0e0h	; 3b61  ............
	defb 00fh,0fdh,0f8h,00fh,0ffh,0f0h,000h,0e7h,000h,01fh,01fh,0f0h	; 3b6d  ............
	defb 01fh,0fah,0f8h,000h,0ffh,000h,000h,0fbh,000h,01fh,07fh,0f8h	; 3b79  ............
	defb 01fh,0fah,0f8h,000h,0dbh,000h,000h,0c7h,000h,01fh,03fh,0f8h	; 3b85  ..........?.
	defb 00fh,0fah,0f8h,000h,0cbh,000h,00fh,0ffh,0f0h,01fh,07fh,0f0h	; 3b91  ............
	defb 007h,0fdh,0f8h,000h,0d3h,000h,007h,0ffh,0e0h,01fh,01fh,0e0h	; 3b9d  ............
	defb 003h,0ffh,0f8h,000h,0dbh,000h,003h,0ffh,0c0h,01fh,0ffh,0c0h	; 3ba9  ............
	defb 001h,0ffh,0f8h,000h,0ffh,000h,001h,0ffh,080h,01fh,0ffh,080h	; 3bb5  ............
	defb 000h,0e0h,000h,000h,0ffh,000h,000h,0ffh,000h,000h,007h,000h	; 3bc1  ............
	defb 000h,060h,000h,000h,0ffh,000h,000h,07eh,000h,000h,006h,000h	; 3bcd  .`.....~....
	defb 000h,020h,000h,000h,0ffh,000h,000h,03ch,000h,000h,004h,000h	; 3bd9  . .....<....
	defb 000h,000h,000h,000h,0ffh,000h,000h,018h,000h,000h,000h,000h	; 3be5  ............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3bf1  ............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3bfd  ............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3c09  ............

; ----------------------------------------------------------------------
; DATOS dibujo_23_colores: Los 36 atributos del dibujo 23
;   0x3c15..0x3c39  (36 bytes)
DATA_dibujo_23_colores:
	defb 042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h	; 3c15  BBBBBBBBBBBB
	defb 042h,07ah,042h,042h,07ah,042h,042h,07ah,042h,042h,07ah,042h	; 3c21  BzBBzBBzBBzB
	defb 042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h,042h	; 3c2d  BBBBBBBBBBBB

; ----------------------------------------------------------------------
; DATOS dibujo_24_icono_mirar: Dibujo 24. El icono 5, la lupa: mirar: 3
;   casillas por 24 puntos
;   0x3c39..0x3c83  (74 bytes)
DATA_dibujo_24_icono_mirar:
	defb 003h,018h	; 3c39
	defb 000h,000h,000h	; 3c3b
	defb 003h,0c0h,000h	; 3c3e
	defb 00ch,030h,000h	; 3c41
	defb 011h,0c8h,000h	; 3c44
	defb 020h,024h,000h	; 3c47
	defb 020h,014h,000h	; 3c4a
	defb 040h,002h,000h	; 3c4d
	defb 040h,002h,000h	; 3c50
	defb 040h,002h,000h	; 3c53
	defb 040h,002h,000h	; 3c56
	defb 020h,004h,000h	; 3c59
	defb 020h,004h,000h	; 3c5c
	defb 010h,00ah,000h	; 3c5f
	defb 00ch,037h,000h	; 3c62
	defb 003h,0ceh,000h	; 3c65
	defb 000h,005h,080h	; 3c68
	defb 000h,001h,0c0h	; 3c6b
	defb 000h,000h,0f0h	; 3c6e
	defb 000h,000h,078h	; 3c71
	defb 000h,000h,07ch	; 3c74
	defb 000h,000h,03ch	; 3c77
	defb 000h,000h,01eh	; 3c7a
	defb 000h,000h,006h	; 3c7d
	defb 000h,000h,000h	; 3c80

; ----------------------------------------------------------------------
; DATOS dibujo_24_colores: Los 9 atributos del dibujo 24
;   0x3c83..0x3c8c  (9 bytes)
DATA_dibujo_24_colores:
	defb 045h,045h,045h	; 3c83
	defb 045h,045h,045h	; 3c86
	defb 045h,045h,046h	; 3c89

; ----------------------------------------------------------------------
; DATOS dibujo_25_icono_cassette: Dibujo 25. El icono 6: cargar y guardar: 3
;   casillas por 24 puntos
;   0x3c8c..0x3cd6  (74 bytes)
DATA_dibujo_25_icono_cassette:
	defb 003h,018h	; 3c8c
	defb 000h,000h,000h	; 3c8e
	defb 000h,000h,000h	; 3c91
	defb 000h,000h,000h	; 3c94
	defb 000h,000h,000h	; 3c97
	defb 000h,000h,000h	; 3c9a
	defb 03fh,0ffh,0fch	; 3c9d
	defb 07fh,0ffh,0aah	; 3ca0
	defb 07fh,0ffh,0f6h	; 3ca3
	defb 07fh,0ffh,0fah	; 3ca6
	defb 079h,0ffh,09eh	; 3ca9
	defb 070h,089h,00ah	; 3cac
	defb 070h,0a5h,00eh	; 3caf
	defb 079h,0ffh,09ah	; 3cb2
	defb 0ffh,0ffh,0fdh	; 3cb5
	defb 0ffh,0ffh,0ffh	; 3cb8
	defb 0f8h,000h,01dh	; 3cbb
	defb 0fbh,0ffh,0dah	; 3cbe
	defb 077h,0bdh,0e6h	; 3cc1
	defb 076h,0ffh,06ah	; 3cc4
	defb 000h,000h,000h	; 3cc7
	defb 000h,000h,000h	; 3cca
	defb 000h,000h,000h	; 3ccd
	defb 000h,000h,000h	; 3cd0
	defb 000h,000h,000h	; 3cd3

; ----------------------------------------------------------------------
; DATOS dibujo_25_colores: Los 9 atributos del dibujo 25
;   0x3cd6..0x3cdf  (9 bytes)
DATA_dibujo_25_colores:
	defb 047h,047h,047h	; 3cd6
	defb 047h,047h,047h	; 3cd9
	defb 047h,047h,047h	; 3cdc

; ----------------------------------------------------------------------
; DATOS dibujo_26_icono_terminar: Dibujo 26. El icono 7: STOP: 3 casillas por
;   24 puntos
;   0x3cdf..0x3d29  (74 bytes)
DATA_dibujo_26_icono_terminar:
	defb 003h,018h	; 3cdf
	defb 000h,000h,000h	; 3ce1
	defb 001h,0ffh,080h	; 3ce4
	defb 003h,0ffh,0c0h	; 3ce7
	defb 006h,0abh,0e0h	; 3cea
	defb 00dh,05fh,0f0h	; 3ced
	defb 01bh,0ffh,0f8h	; 3cf0
	defb 037h,0ffh,0fch	; 3cf3
	defb 07fh,0ffh,0feh	; 3cf6
	defb 0ffh,0ffh,0ffh	; 3cf9
	defb 0e2h,00ch,0c7h	; 3cfc
	defb 0dfh,0bbh,05bh	; 3cff
	defb 0e7h,0bbh,05bh	; 3d02
	defb 0fbh,0bbh,047h	; 3d05
	defb 0dbh,0bbh,05fh	; 3d08
	defb 0e7h,0bch,0dfh	; 3d0b
	defb 0ffh,0ffh,0ffh	; 3d0e
	defb 07fh,0ffh,0f6h	; 3d11
	defb 03fh,0ffh,0ech	; 3d14
	defb 01fh,0ffh,0d8h	; 3d17
	defb 00fh,0fah,0b0h	; 3d1a
	defb 007h,055h,060h	; 3d1d
	defb 003h,0ffh,0c0h	; 3d20
	defb 001h,0ffh,080h	; 3d23
	defb 000h,000h,000h	; 3d26

; ----------------------------------------------------------------------
; DATOS dibujo_26_colores: Los 9 atributos del dibujo 26
;   0x3d29..0x3d32  (9 bytes)
DATA_dibujo_26_colores:
	defb 042h,042h,042h	; 3d29
	defb 07ah,07ah,07ah	; 3d2c
	defb 042h,042h,042h	; 3d2f

; ----------------------------------------------------------------------
; DATOS dibujo_27_icono_manos: Dibujo 27. Los iconos 8, 9 y 10: coger,
;   consultar (el fuego) y usar: 9 casillas por 24 puntos
;   0x3d32..0x3e0c  (218 bytes)
DATA_dibujo_27_icono_manos:
	defb 009h,018h	; 3d32
	defb 000h,000h,000h,000h,010h,000h,000h,000h,000h	; 3d34  .........
	defb 031h,08ch,0eeh,000h,010h,000h,024h,0e2h,038h	; 3d3d  1.....$.8
	defb 04ah,050h,089h,000h,058h,000h,025h,005h,024h	; 3d46  JP..X.%.$
	defb 042h,056h,0ceh,000h,038h,000h,024h,0c7h,038h	; 3d4f  BV..8.$.8
	defb 04ah,052h,089h,000h,038h,000h,024h,028h,0a8h	; 3d58  JR..8.$(.
	defb 031h,08ch,0e9h,000h,01ch,000h,019h,0c8h,0a4h	; 3d61  1........
	defb 000h,000h,000h,000h,03ah,000h,000h,000h,000h	; 3d6a  ....:....
	defb 000h,011h,000h,000h,0beh,000h,000h,011h,000h	; 3d73  .........
	defb 001h,01bh,000h,000h,0ffh,000h,001h,01bh,000h	; 3d7c  .........
	defb 001h,093h,000h,000h,0bbh,000h,001h,093h,000h	; 3d85  .........
	defb 001h,099h,000h,001h,0efh,000h,001h,099h,000h	; 3d8e  .........
	defb 000h,09bh,030h,001h,0dfh,080h,000h,09bh,030h	; 3d97  ..0.....0
	defb 001h,09bh,030h,001h,0d7h,080h,001h,09bh,030h	; 3da0  ..0.....0
	defb 001h,0a4h,060h,001h,0cbh,080h,001h,0a4h,060h	; 3da9  ..`.....`
	defb 001h,0deh,0e0h,001h,0c7h,080h,001h,0deh,0e0h	; 3db2  .........
	defb 018h,0ffh,0c0h,000h,0a7h,000h,018h,0ffh,0c0h	; 3dbb  .........
	defb 00ch,08fh,0c0h,000h,000h,000h,00ch,08fh,0c0h	; 3dc4  .........
	defb 00eh,077h,0c0h,003h,0ffh,0c0h,00eh,077h,0c0h	; 3dcd  .w.....w.
	defb 007h,0ffh,080h,000h,018h,000h,007h,0ffh,080h	; 3dd6  .........
	defb 003h,0ffh,080h,000h,034h,000h,003h,0ffh,080h	; 3ddf  ....4....
	defb 001h,0ffh,080h,000h,0fbh,000h,001h,0ffh,080h	; 3de8  .........
	defb 000h,0f7h,000h,000h,000h,000h,000h,0f7h,000h	; 3df1  .........
	defb 000h,008h,000h,00fh,0ffh,0f0h,000h,008h,000h	; 3dfa  .........
	defb 000h,074h,000h,000h,000h,000h,000h,074h,000h	; 3e03  .t.....t.

; ----------------------------------------------------------------------
; DATOS dibujo_27_colores: Los 27 atributos del dibujo 27
;   0x3e0c..0x3e27  (27 bytes)
DATA_dibujo_27_colores:
	defb 007h,007h,007h,042h,042h,042h,007h,007h,007h	; 3e0c  ...BBB...
	defb 006h,006h,006h,042h,072h,042h,006h,006h,006h	; 3e15  ...BrB...
	defb 006h,006h,006h,047h,047h,047h,006h,006h,006h	; 3e1e  ...GGG...

; ----------------------------------------------------------------------
; DATOS dibujo_28_icono_brujula: Dibujo 28. El icono 11: la situacion: 3
;   casillas por 24 puntos
;   0x3e27..0x3e71  (74 bytes)
DATA_dibujo_28_icono_brujula:
	defb 003h,018h	; 3e27
	defb 000h,000h,000h	; 3e29
	defb 000h,024h,000h	; 3e2c
	defb 000h,034h,004h	; 3e2f
	defb 000h,02ch,008h	; 3e32
	defb 000h,024h,030h	; 3e35
	defb 000h,000h,070h	; 3e38
	defb 000h,000h,0e0h	; 3e3b
	defb 000h,003h,0c0h	; 3e3e
	defb 000h,007h,080h	; 3e41
	defb 000h,01fh,080h	; 3e44
	defb 030h,03fh,00eh	; 3e47
	defb 048h,076h,008h	; 3e4a
	defb 048h,06eh,00ch	; 3e4d
	defb 048h,0fch,008h	; 3e50
	defb 031h,0f8h,00eh	; 3e53
	defb 001h,0e0h,000h	; 3e56
	defb 003h,0c0h,000h	; 3e59
	defb 007h,000h,000h	; 3e5c
	defb 00eh,01ch,000h	; 3e5f
	defb 00ch,020h,000h	; 3e62
	defb 010h,018h,000h	; 3e65
	defb 020h,004h,000h	; 3e68
	defb 000h,038h,000h	; 3e6b
	defb 000h,000h,000h	; 3e6e

; ----------------------------------------------------------------------
; DATOS dibujo_28_colores: Los 9 atributos del dibujo 28
;   0x3e71..0x3e7a  (9 bytes)
DATA_dibujo_28_colores:
	defb 047h,047h,047h	; 3e71
	defb 047h,047h,047h	; 3e74
	defb 047h,047h,047h	; 3e77

; ----------------------------------------------------------------------
; DATOS dibujo_29_icono_entrar: Dibujo 29. El icono 12: entrar: 3 casillas por
;   24 puntos
;   0x3e7a..0x3ec4  (74 bytes)
DATA_dibujo_29_icono_entrar:
	defb 003h,018h	; 3e7a
	defb 000h,000h,000h	; 3e7c
	defb 07fh,0feh,000h	; 3e7f
	defb 07fh,0feh,000h	; 3e82
	defb 060h,006h,000h	; 3e85
	defb 06fh,0f4h,000h	; 3e88
	defb 06fh,0a4h,000h	; 3e8b
	defb 06dh,056h,000h	; 3e8e
	defb 060h,006h,000h	; 3e91
	defb 07fh,0feh,000h	; 3e94
	defb 07fh,0feh,008h	; 3e97
	defb 070h,004h,018h	; 3e9a
	defb 057h,0e6h,03fh	; 3e9d
	defb 055h,054h,07fh	; 3ea0
	defb 070h,006h,03fh	; 3ea3
	defb 07fh,0fch,018h	; 3ea6
	defb 07fh,0feh,008h	; 3ea9
	defb 060h,004h,000h	; 3eac
	defb 06fh,0f6h,000h	; 3eaf
	defb 06fh,0e4h,000h	; 3eb2
	defb 06dh,054h,000h	; 3eb5
	defb 060h,004h,000h	; 3eb8
	defb 07fh,0eah,000h	; 3ebb
	defb 075h,056h,000h	; 3ebe
	defb 000h,000h,000h	; 3ec1

; ----------------------------------------------------------------------
; DATOS dibujo_29_colores: Los 9 atributos del dibujo 29
;   0x3ec4..0x3ecd  (9 bytes)
DATA_dibujo_29_colores:
	defb 004h,004h,007h	; 3ec4
	defb 004h,004h,002h	; 3ec7
	defb 004h,004h,007h	; 3eca

; ----------------------------------------------------------------------
; DATOS dibujo_30_icono_salir: Dibujo 30. El icono 13: salir: 3 casillas por
;   24 puntos
;   0x3ecd..0x3f17  (74 bytes)
DATA_dibujo_30_icono_salir:
	defb 003h,018h	; 3ecd
	defb 000h,000h,000h	; 3ecf
	defb 07fh,0feh,000h	; 3ed2
	defb 07fh,0feh,000h	; 3ed5
	defb 060h,006h,000h	; 3ed8
	defb 06fh,0f4h,000h	; 3edb
	defb 06fh,0a4h,000h	; 3ede
	defb 06dh,056h,000h	; 3ee1
	defb 060h,006h,000h	; 3ee4
	defb 07fh,0feh,000h	; 3ee7
	defb 07fh,0feh,008h	; 3eea
	defb 070h,004h,00ch	; 3eed
	defb 057h,0e6h,07eh	; 3ef0
	defb 055h,054h,07fh	; 3ef3
	defb 070h,006h,07eh	; 3ef6
	defb 07fh,0fch,00ch	; 3ef9
	defb 07fh,0feh,008h	; 3efc
	defb 060h,004h,000h	; 3eff
	defb 06fh,0f6h,000h	; 3f02
	defb 06fh,0e4h,000h	; 3f05
	defb 06dh,054h,000h	; 3f08
	defb 060h,004h,000h	; 3f0b
	defb 07fh,0eah,000h	; 3f0e
	defb 075h,056h,000h	; 3f11
	defb 000h,000h,000h	; 3f14

; ----------------------------------------------------------------------
; DATOS dibujo_30_colores: Los 9 atributos del dibujo 30
;   0x3f17..0x3f20  (9 bytes)
DATA_dibujo_30_colores:
	defb 004h,004h,007h	; 3f17
	defb 004h,004h,002h	; 3f1a
	defb 004h,004h,007h	; 3f1d

; ----------------------------------------------------------------------
; DATOS dibujo_31_icono_voz: Dibujo 31. El icono 14, la oreja: la voz: 3
;   casillas por 24 puntos
;   0x3f20..0x3f6a  (74 bytes)
DATA_dibujo_31_icono_voz:
	defb 003h,018h	; 3f20
	defb 000h,000h,000h	; 3f22
	defb 001h,080h,000h	; 3f25
	defb 007h,0c0h,000h	; 3f28
	defb 00fh,0e0h,000h	; 3f2b
	defb 01eh,050h,000h	; 3f2e
	defb 01ch,020h,000h	; 3f31
	defb 038h,030h,000h	; 3f34
	defb 038h,008h,000h	; 3f37
	defb 018h,090h,000h	; 3f3a
	defb 018h,058h,000h	; 3f3d
	defb 00ch,090h,000h	; 3f40
	defb 001h,058h,04ah	; 3f43
	defb 001h,0d0h,0aeh	; 3f46
	defb 000h,098h,0aah	; 3f49
	defb 001h,030h,04ah	; 3f4c
	defb 000h,030h,000h	; 3f4f
	defb 002h,060h,000h	; 3f52
	defb 005h,0c0h,09bh	; 3f55
	defb 003h,041h,052h	; 3f58
	defb 005h,081h,05bh	; 3f5b
	defb 00ah,000h,092h	; 3f5e
	defb 000h,000h,000h	; 3f61
	defb 000h,000h,000h	; 3f64
	defb 000h,000h,000h	; 3f67

; ----------------------------------------------------------------------
; DATOS dibujo_31_colores: Los 9 atributos del dibujo 31
;   0x3f6a..0x3f73  (9 bytes)
DATA_dibujo_31_colores:
	defb 006h,006h,007h	; 3f6a
	defb 006h,006h,007h	; 3f6d
	defb 006h,006h,007h	; 3f70

; ----------------------------------------------------------------------
; DATOS dibujo_32_opcion_load: Dibujo 32. Opcion LOAD: cargar: 3 casillas por
;   24 puntos
;   0x3f73..0x3fbd  (74 bytes)
DATA_dibujo_32_opcion_load:
	defb 003h,018h	; 3f73
	defb 000h,000h,000h	; 3f75
	defb 000h,000h,000h	; 3f78
	defb 000h,000h,000h	; 3f7b
	defb 000h,000h,000h	; 3f7e
	defb 000h,000h,000h	; 3f81
	defb 000h,000h,000h	; 3f84
	defb 000h,000h,000h	; 3f87
	defb 000h,000h,000h	; 3f8a
	defb 000h,000h,000h	; 3f8d
	defb 004h,022h,060h	; 3f90
	defb 004h,055h,050h	; 3f93
	defb 004h,055h,050h	; 3f96
	defb 004h,057h,050h	; 3f99
	defb 004h,055h,050h	; 3f9c
	defb 007h,025h,060h	; 3f9f
	defb 000h,000h,000h	; 3fa2
	defb 000h,000h,000h	; 3fa5
	defb 000h,000h,000h	; 3fa8
	defb 000h,000h,000h	; 3fab
	defb 000h,000h,000h	; 3fae
	defb 000h,000h,000h	; 3fb1
	defb 000h,000h,000h	; 3fb4
	defb 000h,000h,000h	; 3fb7
	defb 000h,000h,000h	; 3fba

; ----------------------------------------------------------------------
; DATOS dibujo_32_colores: Los 9 atributos del dibujo 32
;   0x3fbd..0x3fc6  (9 bytes)
DATA_dibujo_32_colores:
	defb 047h,047h,047h	; 3fbd
	defb 047h,047h,047h	; 3fc0
	defb 047h,047h,047h	; 3fc3

; ----------------------------------------------------------------------
; DATOS dibujo_33_opcion_save: Dibujo 33. Opcion SAVE: guardar: 3 casillas por
;   24 puntos
;   0x3fc6..0x4010  (74 bytes)
DATA_dibujo_33_opcion_save:
	defb 003h,018h	; 3fc6
	defb 000h,000h,000h	; 3fc8
	defb 000h,000h,000h	; 3fcb
	defb 000h,000h,000h	; 3fce
	defb 000h,000h,000h	; 3fd1
	defb 000h,000h,000h	; 3fd4
	defb 000h,000h,000h	; 3fd7
	defb 000h,000h,000h	; 3fda
	defb 000h,000h,000h	; 3fdd
	defb 000h,000h,000h	; 3fe0
	defb 003h,025h,070h	; 3fe3
	defb 004h,055h,040h	; 3fe6
	defb 002h,055h,060h	; 3fe9
	defb 001h,072h,040h	; 3fec
	defb 005h,052h,040h	; 3fef
	defb 002h,052h,070h	; 3ff2
	defb 000h,000h,000h	; 3ff5
	defb 000h,000h,000h	; 3ff8
	defb 000h,000h,000h	; 3ffb
	defb 000h,000h,000h	; 3ffe
	defb 000h,000h,000h	; 4001
	defb 000h,000h,000h	; 4004
	defb 000h,000h,000h	; 4007
	defb 000h,000h,000h	; 400a
	defb 000h,000h,000h	; 400d

; ----------------------------------------------------------------------
; DATOS dibujo_33_colores: Los 9 atributos del dibujo 33
;   0x4010..0x4019  (9 bytes)
DATA_dibujo_33_colores:
	defb 047h,047h,047h	; 4010
	defb 047h,047h,047h	; 4013
	defb 047h,047h,047h	; 4016

; ----------------------------------------------------------------------
; DATOS dibujo_34_opcion_abort: Dibujo 34. Opcion ABORT: terminar: 3 casillas
;   por 24 puntos
;   0x4019..0x4063  (74 bytes)
DATA_dibujo_34_opcion_abort:
	defb 003h,018h	; 4019
	defb 000h,000h,000h	; 401b
	defb 000h,000h,000h	; 401e
	defb 000h,000h,000h	; 4021
	defb 000h,000h,000h	; 4024
	defb 000h,000h,000h	; 4027
	defb 000h,000h,000h	; 402a
	defb 000h,000h,000h	; 402d
	defb 000h,000h,000h	; 4030
	defb 000h,000h,000h	; 4033
	defb 013h,013h,038h	; 4036
	defb 02ah,0aah,090h	; 4039
	defb 02bh,02ah,090h	; 403c
	defb 03ah,0abh,010h	; 403f
	defb 02ah,0aah,090h	; 4042
	defb 02bh,012h,090h	; 4045
	defb 000h,000h,000h	; 4048
	defb 000h,000h,000h	; 404b
	defb 000h,000h,000h	; 404e
	defb 000h,000h,000h	; 4051
	defb 000h,000h,000h	; 4054
	defb 000h,000h,000h	; 4057
	defb 000h,000h,000h	; 405a
	defb 000h,000h,000h	; 405d
	defb 000h,000h,000h	; 4060

; ----------------------------------------------------------------------
; DATOS dibujo_34_colores: Los 9 atributos del dibujo 34
;   0x4063..0x406c  (9 bytes)
DATA_dibujo_34_colores:
	defb 047h,047h,047h	; 4063
	defb 047h,047h,047h	; 4066
	defb 047h,047h,047h	; 4069

; ----------------------------------------------------------------------
; DATOS dibujo_35_opcion_volver: Dibujo 35. Opcion VOLVER: seguir jugando: 3
;   casillas por 24 puntos
;   0x406c..0x40b6  (74 bytes)
DATA_dibujo_35_opcion_volver:
	defb 003h,018h	; 406c
	defb 000h,000h,000h	; 406e
	defb 000h,000h,000h	; 4071
	defb 000h,000h,000h	; 4074
	defb 000h,000h,000h	; 4077
	defb 000h,000h,000h	; 407a
	defb 000h,000h,000h	; 407d
	defb 000h,000h,000h	; 4080
	defb 000h,000h,000h	; 4083
	defb 000h,000h,000h	; 4086
	defb 052h,045h,076h	; 4089
	defb 055h,045h,045h	; 408c
	defb 055h,045h,065h	; 408f
	defb 025h,042h,046h	; 4092
	defb 025h,042h,045h	; 4095
	defb 022h,072h,075h	; 4098
	defb 000h,000h,000h	; 409b
	defb 000h,000h,000h	; 409e
	defb 000h,000h,000h	; 40a1
	defb 000h,000h,000h	; 40a4
	defb 000h,000h,000h	; 40a7
	defb 000h,000h,000h	; 40aa
	defb 000h,000h,000h	; 40ad
	defb 000h,000h,000h	; 40b0
	defb 000h,000h,000h	; 40b3

; ----------------------------------------------------------------------
; DATOS dibujo_35_colores: Los 9 atributos del dibujo 35
;   0x40b6..0x40bf  (9 bytes)
DATA_dibujo_35_colores:
	defb 047h,047h,047h	; 40b6
	defb 047h,047h,047h	; 40b9
	defb 047h,047h,047h	; 40bc

; ----------------------------------------------------------------------
; DATOS dibujo_36_opcion_disco: Dibujo 36. Opcion DISCO: 3 casillas por 24
;   puntos
;   0x40bf..0x4109  (74 bytes)
DATA_dibujo_36_opcion_disco:
	defb 003h,018h	; 40bf
	defb 000h,000h,000h	; 40c1
	defb 000h,000h,000h	; 40c4
	defb 000h,000h,000h	; 40c7
	defb 000h,000h,000h	; 40ca
	defb 000h,000h,000h	; 40cd
	defb 000h,000h,000h	; 40d0
	defb 000h,000h,000h	; 40d3
	defb 000h,000h,000h	; 40d6
	defb 000h,000h,000h	; 40d9
	defb 019h,032h,020h	; 40dc
	defb 015h,045h,050h	; 40df
	defb 015h,024h,050h	; 40e2
	defb 015h,014h,050h	; 40e5
	defb 015h,014h,050h	; 40e8
	defb 015h,055h,050h	; 40eb
	defb 019h,022h,020h	; 40ee
	defb 000h,000h,000h	; 40f1
	defb 000h,000h,000h	; 40f4
	defb 000h,000h,000h	; 40f7
	defb 000h,000h,000h	; 40fa
	defb 000h,000h,000h	; 40fd
	defb 000h,000h,000h	; 4100
	defb 000h,000h,000h	; 4103
	defb 000h,000h,000h	; 4106

; ----------------------------------------------------------------------
; DATOS dibujo_36_colores: Los 9 atributos del dibujo 36
;   0x4109..0x4112  (9 bytes)
DATA_dibujo_36_colores:
	defb 047h,047h,047h	; 4109
	defb 047h,047h,047h	; 410c
	defb 047h,047h,047h	; 410f

; ----------------------------------------------------------------------
; DATOS dibujo_37_opcion_cinta: Dibujo 37. Opcion CINTA: 3 casillas por 24
;   puntos
;   0x4112..0x415c  (74 bytes)
DATA_dibujo_37_opcion_cinta:
	defb 003h,018h	; 4112
	defb 000h,000h,000h	; 4114
	defb 000h,000h,000h	; 4117
	defb 000h,000h,000h	; 411a
	defb 000h,000h,000h	; 411d
	defb 000h,000h,000h	; 4120
	defb 000h,000h,000h	; 4123
	defb 000h,000h,000h	; 4126
	defb 000h,000h,000h	; 4129
	defb 000h,000h,000h	; 412c
	defb 009h,04bh,090h	; 412f
	defb 015h,069h,028h	; 4132
	defb 011h,069h,028h	; 4135
	defb 011h,059h,038h	; 4138
	defb 015h,059h,028h	; 413b
	defb 009h,049h,028h	; 413e
	defb 000h,000h,000h	; 4141
	defb 000h,000h,000h	; 4144
	defb 000h,000h,000h	; 4147
	defb 000h,000h,000h	; 414a
	defb 000h,000h,000h	; 414d
	defb 000h,000h,000h	; 4150
	defb 000h,000h,000h	; 4153
	defb 000h,000h,000h	; 4156
	defb 000h,000h,000h	; 4159

; ----------------------------------------------------------------------
; DATOS dibujo_37_colores: Los 9 atributos del dibujo 37
;   0x415c..0x4165  (9 bytes)
DATA_dibujo_37_colores:
	defb 047h,047h,047h	; 415c
	defb 047h,047h,047h	; 415f
	defb 047h,047h,047h	; 4162

; ----------------------------------------------------------------------
; DATOS dibujo_38_mar: Dibujo 38. El mar: 11 casillas por 24 puntos
;   0x4165..0x426f  (266 bytes)
DATA_dibujo_38_mar:
	defb 00bh,018h	; 4165
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4167  ...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4172  ...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 417d  ...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4188  ...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,040h,000h	; 4193  .........@.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,080h,000h	; 419e  ...........
	defb 020h,028h,000h,000h,000h,000h,000h,000h,003h,0c2h,000h	; 41a9   (.........
	defb 075h,0fdh,00eh,001h,01eh,001h,070h,080h,09dh,0fdh,05dh	; 41b4  u.....p...]
	defb 0bah,0aah,0fbh,0e0h,0ebh,0c4h,087h,047h,0ceh,0bch,0eah	; 41bf  .......G...
	defb 060h,012h,053h,05dh,041h,0feh,020h,000h,030h,023h,001h	; 41ca  `.S]A. .0#.
	defb 0c0h,04ch,081h,02ah,086h,02fh,0d1h,010h,000h,000h,002h	; 41d5  .L.*./.....
	defb 040h,0b8h,00eh,010h,018h,015h,0feh,0a8h,088h,000h,011h	; 41e0  @..........
	defb 080h,0e0h,019h,028h,022h,0a2h,0bfh,0ffh,0d5h,010h,0aah	; 41eb  ...("......
	defb 000h,000h,0f4h,051h,0d5h,041h,095h,07fh,0ffh,0beh,054h	; 41f6  ...Q.A....T
	defb 000h,003h,0a0h,0a6h,008h,080h,072h,02ah,0bbh,0ffh,0ffh	; 4201  ......r*...
	defb 0c0h,00fh,045h,000h,000h,000h,01ch,010h,045h,055h,0ffh	; 420c  ..E.....EU.
	defb 0f8h,03ah,00ah,000h,000h,000h,07fh,000h,000h,088h,02ah	; 4217  .:........*
	defb 0ffh,0c5h,000h,000h,000h,007h,0d5h,0f8h,008h,000h,004h	; 4222  ...........
	defb 08eh,0fch,0a2h,000h,000h,07ah,080h,0bfh,0d5h,000h,000h	; 422d  .....z.....
	defb 001h,05fh,0f5h,040h,00fh,0d4h,000h,014h,0bfh,0e1h,040h	; 4238  ._.@......@
	defb 002h,022h,0ffh,0eah,078h,088h,000h,000h,05fh,05fh,0a0h	; 4243  ."..x...__.
	defb 080h,009h,017h,0ffh,0a5h,041h,000h,000h,03ah,084h,055h	; 424e  .....A..:.U
	defb 0f0h,010h,002h,0d7h,0ffh,0eah,091h,000h,0e4h,000h,02fh	; 4259  ........../
	defb 05ch,000h,000h,008h,0efh,0ffh,0feh,0abh,000h,000h,000h	; 4264  \..........

; ----------------------------------------------------------------------
; DATOS dibujo_38_colores: Los 33 atributos del dibujo 38
;   0x426f..0x4290  (33 bytes)
DATA_dibujo_38_colores:
	defb 007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h	; 426f  ...........
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 427a  ...........
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 4285  ...........

; ----------------------------------------------------------------------
; DATOS dibujo_39_mar_embravecido: Dibujo 39. El mar embravecido: 11 casillas
;   por 24 puntos
;   0x4290..0x439a  (266 bytes)
DATA_dibujo_39_mar_embravecido:
	defb 00bh,018h	; 4290
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4292  ...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 429d  ...........
	defb 030h,000h,000h,000h,000h,000h,000h,000h,005h,080h,000h	; 42a8  0..........
	defb 0d8h,000h,000h,010h,000h,000h,000h,000h,00eh,040h,000h	; 42b3  .........@.
	defb 0e4h,000h,000h,010h,007h,000h,000h,000h,03eh,008h,000h	; 42be  ........>..
	defb 0c0h,000h,010h,018h,01eh,080h,000h,000h,07dh,040h,000h	; 42c9  ........}@.
	defb 0a0h,004h,03ch,036h,038h,002h,000h,003h,0bch,000h,000h	; 42d4  ..<68......
	defb 0c0h,01fh,0dfh,0ffh,0ddh,00fh,000h,01fh,0feh,000h,080h	; 42df  ...........
	defb 0e3h,0e8h,0a8h,0bah,0aah,0fbh,0e0h,0ebh,0ceh,007h,047h	; 42ea  ..........G
	defb 0f0h,000h,001h,060h,012h,053h,05dh,041h,01fh,000h,000h	; 42f5  ...`.S]A...
	defb 0fch,000h,002h,0c8h,04ch,081h,02ah,086h,00fh,0d1h,010h	; 4300  ....L.*....
	defb 05fh,094h,003h,048h,0b8h,00eh,010h,018h,017h,0ceh,0a8h	; 430b  _..H.......
	defb 02fh,0eah,01eh,09ch,0e0h,019h,028h,022h,0aah,0a7h,0ffh	; 4316  /.....("...
	defb 011h,07fh,0f8h,03ch,000h,0f4h,051h,0d5h,044h,031h,07fh	; 4321  ...<..Q.D1.
	defb 002h,0afh,0f1h,0fah,003h,0a0h,0a6h,008h,080h,0f0h,02ah	; 432c  ..........*
	defb 0a1h,014h,07fh,0dfh,08fh,045h,000h,000h,001h,0fch,010h	; 4337  .....E.....
	defb 05fh,0ffh,09eh,0bfh,0fah,00ah,000h,020h,007h,0efh,000h	; 4342  _...... ...
	defb 0aah,0eah,0f8h,097h,0f5h,000h,001h,040h,01fh,0a5h,0f8h	; 434d  .......@...
	defb 01dh,015h,043h,00bh,0fch,0a2h,000h,000h,07fh,00ah,0bfh	; 4358  ..C........
	defb 01ah,002h,006h,001h,05fh,0f5h,040h,00fh,0deh,080h,014h	; 4363  ...._.@....
	defb 0f0h,000h,008h,002h,0aah,0ffh,0eah,078h,088h,000h,000h	; 436e  .......x...
	defb 060h,000h,036h,080h,04dh,017h,0ffh,0a5h,041h,000h,000h	; 4379  `.6.M...A..
	defb 0f0h,001h,0eah,070h,010h,002h,0d7h,0ffh,0eah,091h,000h	; 4384  ...p.......
	defb 01ch,007h,010h,05ch,000h,000h,008h,0efh,0ffh,0feh,0abh	; 438f  ...\.......

; ----------------------------------------------------------------------
; DATOS dibujo_39_colores: Los 33 atributos del dibujo 39
;   0x439a..0x43bb  (33 bytes)
DATA_dibujo_39_colores:
	defb 007h,007h,007h,007h,007h,007h,007h,007h,007h,007h,007h	; 439a  ...........
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 43a5  ...........
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 43b0  ...........

; ----------------------------------------------------------------------
; DATOS dibujo_40_nube: Dibujo 40. Una nube: 8 casillas por 16 puntos
;   0x43bb..0x443d  (130 bytes)
DATA_dibujo_40_nube:
	defb 008h,010h	; 43bb
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 43bd  ........
	defb 000h,000h,000h,01eh,000h,000h,000h,000h	; 43c5  ........
	defb 000h,000h,00eh,07fh,080h,000h,000h,000h	; 43cd  ........
	defb 000h,000h,03fh,07fh,0deh,000h,000h,000h	; 43d5  ..?.....
	defb 000h,000h,07fh,0bfh,0ffh,000h,000h,000h	; 43dd  ........
	defb 000h,00eh,0ffh,0ffh,0efh,098h,080h,000h	; 43e5  ........
	defb 018h,0dfh,0ffh,0ffh,0dfh,0fdh,0c6h,000h	; 43ed  ........
	defb 0ffh,0fdh,0ffh,0ffh,0ffh,0bfh,0efh,0b2h	; 43f5  ........
	defb 037h,06ah,0beh,0feh,0bfh,075h,05dh,040h	; 43fd  7j...u]@
	defb 003h,006h,05dh,0d5h,074h,0aah,082h,000h	; 4405  ..].t...
	defb 000h,000h,008h,048h,029h,080h,000h,000h	; 440d  ...H)...
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 4415  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 441d  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 4425  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 442d  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 4435  ........

; ----------------------------------------------------------------------
; DATOS dibujo_40_colores: Los 16 atributos del dibujo 40
;   0x443d..0x444d  (16 bytes)
DATA_dibujo_40_colores:
	defb 007h,007h,007h,007h,007h,007h,007h,007h	; 443d  ........
	defb 007h,007h,007h,007h,007h,007h,007h,007h	; 4445  ........

; ----------------------------------------------------------------------
; DATOS dibujo_41_objeto_copa: Dibujo 41. La copa, en lo que se lleva: 3
;   casillas por 24 puntos
;   0x444d..0x4497  (74 bytes)
DATA_dibujo_41_objeto_copa:
	defb 003h,018h	; 444d
	defb 000h,000h,000h	; 444f
	defb 000h,000h,000h	; 4452
	defb 000h,000h,000h	; 4455
	defb 000h,000h,000h	; 4458
	defb 03fh,0ffh,0fch	; 445b
	defb 000h,000h,000h	; 445e
	defb 00fh,055h,050h	; 4461
	defb 00fh,0feh,0b0h	; 4464
	defb 00fh,0ffh,050h	; 4467
	defb 00fh,0feh,0b0h	; 446a
	defb 007h,0ffh,060h	; 446d
	defb 007h,0ffh,0a0h	; 4470
	defb 003h,0fdh,040h	; 4473
	defb 001h,0fah,080h	; 4476
	defb 000h,054h,000h	; 4479
	defb 000h,000h,000h	; 447c
	defb 000h,018h,000h	; 447f
	defb 000h,018h,000h	; 4482
	defb 000h,034h,000h	; 4485
	defb 000h,038h,000h	; 4488
	defb 001h,0f7h,080h	; 448b
	defb 000h,000h,000h	; 448e
	defb 00fh,0ffh,0f0h	; 4491
	defb 000h,000h,000h	; 4494

; ----------------------------------------------------------------------
; DATOS dibujo_41_colores: Los 9 atributos del dibujo 41
;   0x4497..0x44a0  (9 bytes)
DATA_dibujo_41_colores:
	defb 006h,006h,006h	; 4497
	defb 006h,006h,006h	; 449a
	defb 007h,007h,007h	; 449d

; ----------------------------------------------------------------------
; DATOS dibujo_42_objeto_reloj: Dibujo 42. El reloj de arena, en lo que se
;   lleva: 3 casillas por 24 puntos
;   0x44a0..0x44ea  (74 bytes)
DATA_dibujo_42_objeto_reloj:
	defb 003h,018h	; 44a0
	defb 000h,000h,000h	; 44a2
	defb 000h,000h,000h	; 44a5
	defb 02fh,0ffh,0feh	; 44a8
	defb 017h,07fh,07eh	; 44ab
	defb 02ah,0aah,0aah	; 44ae
	defb 000h,000h,000h	; 44b1
	defb 00ah,0ffh,0a8h	; 44b4
	defb 006h,080h,098h	; 44b7
	defb 00ah,041h,028h	; 44ba
	defb 006h,051h,018h	; 44bd
	defb 000h,02ah,000h	; 44c0
	defb 004h,014h,010h	; 44c3
	defb 000h,008h,000h	; 44c6
	defb 004h,014h,010h	; 44c9
	defb 00eh,022h,038h	; 44cc
	defb 006h,041h,018h	; 44cf
	defb 00eh,041h,038h	; 44d2
	defb 006h,090h,098h	; 44d5
	defb 00ah,0aah,0a8h	; 44d8
	defb 00eh,0ffh,0b8h	; 44db
	defb 000h,000h,000h	; 44de
	defb 02fh,0ffh,0feh	; 44e1
	defb 01dh,0f7h,0feh	; 44e4
	defb 02ah,0aah,0aeh	; 44e7

; ----------------------------------------------------------------------
; DATOS dibujo_42_colores: Los 9 atributos del dibujo 42
;   0x44ea..0x44f3  (9 bytes)
DATA_dibujo_42_colores:
	defb 045h,045h,045h	; 44ea
	defb 045h,045h,045h	; 44ed
	defb 045h,045h,045h	; 44f0

; ----------------------------------------------------------------------
; DATOS dibujo_43_objeto_silex: Dibujo 43. El silex, en lo que se lleva: 3
;   casillas por 24 puntos
;   0x44f3..0x453d  (74 bytes)
DATA_dibujo_43_objeto_silex:
	defb 003h,018h	; 44f3
	defb 000h,000h,000h	; 44f5
	defb 000h,000h,000h	; 44f8
	defb 000h,000h,000h	; 44fb
	defb 000h,000h,000h	; 44fe
	defb 000h,000h,000h	; 4501
	defb 000h,000h,008h	; 4504
	defb 000h,000h,030h	; 4507
	defb 000h,000h,0e0h	; 450a
	defb 000h,001h,0a0h	; 450d
	defb 000h,007h,040h	; 4510
	defb 000h,00ah,080h	; 4513
	defb 000h,017h,000h	; 4516
	defb 000h,06dh,000h	; 4519
	defb 000h,0bah,000h	; 451c
	defb 003h,074h,000h	; 451f
	defb 007h,0e8h,000h	; 4522
	defb 00dh,0d0h,000h	; 4525
	defb 01fh,090h,000h	; 4528
	defb 023h,0a0h,000h	; 452b
	defb 01dh,040h,000h	; 452e
	defb 03dh,080h,000h	; 4531
	defb 03dh,000h,000h	; 4534
	defb 01ah,000h,000h	; 4537
	defb 000h,000h,000h	; 453a

; ----------------------------------------------------------------------
; DATOS dibujo_43_colores: Los 9 atributos del dibujo 43
;   0x453d..0x4546  (9 bytes)
DATA_dibujo_43_colores:
	defb 047h,047h,047h	; 453d
	defb 047h,047h,047h	; 4540
	defb 047h,047h,047h	; 4543

; ----------------------------------------------------------------------
; DATOS dibujo_44_objeto_llave: Dibujo 44. La llave, en lo que se lleva: 3
;   casillas por 24 puntos
;   0x4546..0x4590  (74 bytes)
DATA_dibujo_44_objeto_llave:
	defb 003h,018h	; 4546
	defb 000h,000h,000h	; 4548
	defb 000h,000h,000h	; 454b
	defb 001h,0c0h,000h	; 454e
	defb 007h,0f0h,000h	; 4551
	defb 00eh,038h,000h	; 4554
	defb 018h,00ch,000h	; 4557
	defb 018h,00ch,000h	; 455a
	defb 030h,006h,000h	; 455d
	defb 030h,006h,000h	; 4560
	defb 030h,006h,000h	; 4563
	defb 018h,004h,000h	; 4566
	defb 018h,00ch,000h	; 4569
	defb 00eh,03ch,000h	; 456c
	defb 007h,0feh,000h	; 456f
	defb 001h,0c7h,000h	; 4572
	defb 000h,003h,080h	; 4575
	defb 000h,001h,0c0h	; 4578
	defb 000h,002h,0e0h	; 457b
	defb 000h,007h,070h	; 457e
	defb 000h,002h,0b8h	; 4581
	defb 000h,000h,05ch	; 4584
	defb 000h,000h,06eh	; 4587
	defb 000h,000h,0e4h	; 458a
	defb 000h,000h,040h	; 458d

; ----------------------------------------------------------------------
; DATOS dibujo_44_colores: Los 9 atributos del dibujo 44
;   0x4590..0x4599  (9 bytes)
DATA_dibujo_44_colores:
	defb 006h,006h,006h	; 4590
	defb 006h,006h,006h	; 4593
	defb 007h,006h,006h	; 4596

; ----------------------------------------------------------------------
; DATOS dibujo_45_objeto_espada: Dibujo 45. La espada, en lo que se lleva: 3
;   casillas por 24 puntos
;   0x4599..0x45e3  (74 bytes)
DATA_dibujo_45_objeto_espada:
	defb 003h,018h	; 4599
	defb 000h,000h,000h	; 459b
	defb 038h,000h,000h	; 459e
	defb 02ch,000h,000h	; 45a1
	defb 036h,000h,000h	; 45a4
	defb 01bh,000h,000h	; 45a7
	defb 00dh,080h,000h	; 45aa
	defb 007h,0c0h,000h	; 45ad
	defb 003h,060h,000h	; 45b0
	defb 001h,0f0h,000h	; 45b3
	defb 000h,0d8h,000h	; 45b6
	defb 000h,06ch,000h	; 45b9
	defb 000h,03eh,000h	; 45bc
	defb 000h,01bh,000h	; 45bf
	defb 000h,00dh,088h	; 45c2
	defb 000h,006h,0d0h	; 45c5
	defb 000h,003h,020h	; 45c8
	defb 000h,001h,050h	; 45cb
	defb 000h,000h,0b0h	; 45ce
	defb 000h,001h,068h	; 45d1
	defb 000h,002h,03eh	; 45d4
	defb 000h,000h,00bh	; 45d7
	defb 000h,000h,00eh	; 45da
	defb 000h,000h,004h	; 45dd
	defb 000h,000h,000h	; 45e0

; ----------------------------------------------------------------------
; DATOS dibujo_45_colores: Los 9 atributos del dibujo 45
;   0x45e3..0x45ec  (9 bytes)
DATA_dibujo_45_colores:
	defb 045h,045h,045h	; 45e3
	defb 045h,045h,045h	; 45e6
	defb 045h,045h,046h	; 45e9

; ----------------------------------------------------------------------
; DATOS dibujo_46_objeto_balsa: Dibujo 46. La balsa, en lo que se lleva: 3
;   casillas por 24 puntos
;   0x45ec..0x4636  (74 bytes)
DATA_dibujo_46_objeto_balsa:
	defb 003h,018h	; 45ec
	defb 000h,000h,000h	; 45ee
	defb 000h,000h,000h	; 45f1
	defb 000h,040h,000h	; 45f4
	defb 043h,040h,000h	; 45f7
	defb 03fh,040h,000h	; 45fa
	defb 00dh,040h,000h	; 45fd
	defb 000h,040h,0c0h	; 4600
	defb 000h,043h,0c0h	; 4603
	defb 000h,04dh,030h	; 4606
	defb 000h,07ch,0f0h	; 4609
	defb 000h,053h,04ch	; 460c
	defb 003h,06fh,03ch	; 460f
	defb 00fh,05ch,0d3h	; 4612
	defb 02ch,053h,0cfh	; 4615
	defb 0f3h,0afh,034h	; 4618
	defb 0cbh,03ch,0f0h	; 461b
	defb 03ch,0f3h,0c0h	; 461e
	defb 032h,0cfh,000h	; 4621
	defb 00fh,03ch,000h	; 4624
	defb 00ch,0b0h,000h	; 4627
	defb 003h,0c0h,000h	; 462a
	defb 003h,000h,000h	; 462d
	defb 000h,000h,000h	; 4630
	defb 000h,000h,000h	; 4633

; ----------------------------------------------------------------------
; DATOS dibujo_46_colores: Los 9 atributos del dibujo 46
;   0x4636..0x463f  (9 bytes)
DATA_dibujo_46_colores:
	defb 007h,004h,004h	; 4636
	defb 004h,004h,004h	; 4639
	defb 004h,004h,004h	; 463c

; ----------------------------------------------------------------------
; DATOS dibujo_47_wambel: Dibujo 47. Wambel, señor de las lluvias: 4 casillas
;   por 40 puntos
;   0x463f..0x46e1  (162 bytes)
DATA_dibujo_47_wambel:
	defb 004h,028h	; 463f
	defb 000h,01fh,0ech,000h	; 4641
	defb 000h,07bh,0ddh,000h	; 4645
	defb 001h,0dfh,0fah,0c0h	; 4649
	defb 007h,0feh,0bfh,0a0h	; 464d
	defb 006h,0f7h,0ffh,0f0h	; 4651
	defb 01dh,0eah,04fh,0c0h	; 4655
	defb 03bh,05dh,0b1h,070h	; 4659
	defb 01ch,0bfh,0feh,0f8h	; 465d
	defb 035h,063h,0b2h,0f4h	; 4661
	defb 06dh,075h,0dah,03ah	; 4665
	defb 02dh,06fh,0ddh,05ch	; 4669
	defb 05dh,07fh,0dfh,0deh	; 466d
	defb 0bah,0ffh,0efh,0edh	; 4671
	defb 075h,0ffh,0efh,0eah	; 4675
	defb 0b5h,0fch,0cfh,055h	; 4679
	defb 046h,0fbh,036h,0b6h	; 467d
	defb 036h,0b7h,075h,0f4h	; 4681
	defb 017h,057h,07ah,0e6h	; 4685
	defb 037h,0eeh,09ch,0f4h	; 4689
	defb 017h,0ddh,0eeh,0e4h	; 468d
	defb 00bh,0dbh,0f5h,054h	; 4691
	defb 01bh,0b7h,0f6h,060h	; 4695
	defb 00bh,0b7h,0fbh,070h	; 4699
	defb 00bh,0afh,0fbh,030h	; 469d
	defb 005h,0afh,0fah,070h	; 46a1
	defb 001h,0d7h,0fah,0e0h	; 46a5
	defb 000h,0d7h,0feh,0c0h	; 46a9
	defb 001h,0d7h,0fah,0e0h	; 46ad
	defb 000h,06bh,0f5h,0e0h	; 46b1
	defb 000h,0f7h,0fbh,0c0h	; 46b5
	defb 000h,07fh,0ffh,0c0h	; 46b9
	defb 000h,0ffh,0ffh,080h	; 46bd
	defb 000h,07fh,0ffh,0c0h	; 46c1
	defb 000h,02fh,0feh,080h	; 46c5
	defb 000h,05fh,0ffh,000h	; 46c9
	defb 000h,0aeh,0feh,080h	; 46cd
	defb 000h,0f6h,0edh,000h	; 46d1
	defb 001h,0f9h,0feh,080h	; 46d5
	defb 003h,0fdh,06dh,0c0h	; 46d9
	defb 007h,0feh,093h,0e0h	; 46dd

; ----------------------------------------------------------------------
; DATOS dibujo_47_colores: Los 20 atributos del dibujo 47
;   0x46e1..0x46f5  (20 bytes)
DATA_dibujo_47_colores:
	defb 007h,007h,007h,007h	; 46e1
	defb 007h,007h,007h,007h	; 46e5
	defb 007h,007h,007h,007h	; 46e9
	defb 007h,007h,007h,007h	; 46ed
	defb 007h,007h,007h,007h	; 46f1

; ----------------------------------------------------------------------
; DATOS dibujo_48_graudler: Dibujo 48. Graudler, el filosofo: 5 casillas por
;   40 puntos
;   0x46f5..0x47bf  (202 bytes)
DATA_dibujo_48_graudler:
	defb 005h,028h	; 46f5
	defb 000h,00fh,0f8h,000h,000h	; 46f7
	defb 000h,01fh,0e7h,000h,000h	; 46fc
	defb 000h,07fh,0fbh,080h,000h	; 4701
	defb 000h,0fdh,0fch,0c0h,000h	; 4706
	defb 001h,07ah,0bfh,070h,000h	; 470b
	defb 002h,0e4h,047h,0a0h,000h	; 4710
	defb 005h,0c0h,003h,0d0h,000h	; 4715
	defb 007h,000h,001h,0e8h,000h	; 471a
	defb 00fh,000h,000h,0f8h,000h	; 471f
	defb 00eh,000h,000h,0f8h,000h	; 4724
	defb 00dh,000h,000h,074h,000h	; 4729
	defb 00eh,000h,000h,078h,000h	; 472e
	defb 00fh,000h,000h,07ch,000h	; 4733
	defb 01ah,070h,00eh,078h,000h	; 4738
	defb 01bh,01eh,07ch,070h,000h	; 473d
	defb 01ah,008h,010h,068h,000h	; 4742
	defb 019h,000h,000h,06ch,000h	; 4747
	defb 01ah,080h,000h,058h,000h	; 474c
	defb 01bh,000h,000h,0dch,000h	; 4751
	defb 01bh,080h,000h,0f8h,000h	; 4756
	defb 01bh,000h,000h,0f8h,000h	; 475b
	defb 01dh,080h,001h,0f0h,000h	; 4760
	defb 00dh,0c0h,000h,0e0h,000h	; 4765
	defb 00dh,0a0h,001h,0d8h,000h	; 476a
	defb 006h,0c0h,002h,0d8h,000h	; 476f
	defb 003h,0e0h,001h,0b8h,000h	; 4774
	defb 003h,0e0h,005h,078h,000h	; 4779
	defb 003h,078h,00bh,07ch,000h	; 477e
	defb 003h,0b8h,012h,0fch,000h	; 4783
	defb 001h,0bch,00bh,0fch,000h	; 4788
	defb 001h,0deh,01fh,0feh,000h	; 478d
	defb 001h,0eeh,03fh,0fdh,000h	; 4792
	defb 000h,0f7h,01fh,0feh,080h	; 4797
	defb 000h,067h,0bfh,0ffh,000h	; 479c
	defb 000h,077h,03fh,0ffh,080h	; 47a1
	defb 000h,06bh,0dfh,0ffh,040h	; 47a6
	defb 000h,0f3h,0efh,0ffh,0b0h	; 47ab
	defb 001h,0ebh,0dfh,0ffh,058h	; 47b0
	defb 003h,055h,0dfh,0fah,0b4h	; 47b5
	defb 00fh,0fbh,0efh,0ffh,0dch	; 47ba

; ----------------------------------------------------------------------
; DATOS dibujo_48_colores: Los 25 atributos del dibujo 48
;   0x47bf..0x47d8  (25 bytes)
DATA_dibujo_48_colores:
	defb 005h,005h,005h,005h,007h	; 47bf
	defb 005h,002h,002h,005h,007h	; 47c4
	defb 005h,005h,005h,005h,007h	; 47c9
	defb 005h,005h,005h,005h,005h	; 47ce
	defb 005h,005h,005h,005h,005h	; 47d3

; ----------------------------------------------------------------------
; DATOS dibujo_49_gurka: Dibujo 49. Gurka, el barbaro: 7 casillas por 40
;   puntos
;   0x47d8..0x48f2  (282 bytes)
DATA_dibujo_49_gurka:
	defb 007h,028h	; 47d8
	defb 000h,000h,017h,054h,000h,000h,000h	; 47da
	defb 000h,000h,0afh,0eeh,080h,000h,000h	; 47e1
	defb 000h,001h,07fh,07fh,040h,000h,000h	; 47e8
	defb 000h,002h,0f7h,0b7h,0b0h,000h,000h	; 47ef
	defb 000h,005h,0efh,0fah,0e8h,000h,000h	; 47f6
	defb 000h,002h,0efh,0f7h,070h,000h,000h	; 47fd
	defb 000h,004h,0cch,07bh,0b8h,000h,000h	; 4804
	defb 000h,009h,003h,081h,0b4h,000h,000h	; 480b
	defb 000h,004h,0a7h,0deh,008h,000h,000h	; 4812
	defb 000h,009h,007h,0c1h,0f0h,000h,000h	; 4819
	defb 000h,000h,01bh,0beh,008h,000h,000h	; 4820
	defb 000h,005h,0fch,07fh,0f0h,000h,000h	; 4827
	defb 000h,002h,03fh,0ffh,0f8h,000h,000h	; 482e
	defb 000h,001h,01fh,0e3h,0fch,000h,000h	; 4835
	defb 000h,002h,0c7h,0cfh,0fah,000h,000h	; 483c
	defb 000h,005h,007h,000h,0fch,000h,000h	; 4843
	defb 000h,003h,080h,013h,07ah,000h,000h	; 484a
	defb 000h,007h,082h,032h,09ch,000h,000h	; 4851
	defb 000h,00bh,0eah,04dh,0ceh,000h,000h	; 4858
	defb 000h,00dh,0d4h,0f3h,0d5h,000h,000h	; 485f
	defb 000h,00bh,0e7h,07fh,04ah,000h,000h	; 4866
	defb 000h,007h,0f6h,0feh,0a4h,000h,000h	; 486d
	defb 000h,003h,0f7h,05fh,04ah,000h,000h	; 4874
	defb 000h,005h,0eeh,0afh,094h,000h,000h	; 487b
	defb 000h,003h,0efh,0d7h,0ach,000h,000h	; 4882
	defb 000h,001h,0c7h,07fh,0c0h,000h,000h	; 4889
	defb 000h,003h,090h,09fh,0e8h,000h,000h	; 4890
	defb 000h,001h,01fh,0c7h,0d4h,000h,000h	; 4897
	defb 000h,000h,07fh,0fbh,0eah,000h,000h	; 489e
	defb 000h,001h,05eh,0fdh,0d7h,080h,000h	; 48a5
	defb 000h,004h,0a0h,00dh,0efh,0e0h,000h	; 48ac
	defb 000h,019h,078h,031h,0dfh,0f8h,000h	; 48b3
	defb 000h,063h,07dh,0ffh,0efh,0beh,000h	; 48ba
	defb 003h,0d3h,07fh,0ffh,0dbh,0cfh,000h	; 48c1
	defb 006h,0afh,02fh,0ffh,0bbh,0f7h,0c0h	; 48c8
	defb 00dh,055h,097h,0ffh,055h,03bh,0f0h	; 48cf
	defb 01ah,0aah,09fh,0fch,03eh,0ffh,0f8h	; 48d6
	defb 01dh,075h,04fh,0fch,075h,0ffh,0fch	; 48dd
	defb 02ah,0fah,08bh,0f8h,0abh,0fbh,0fch	; 48e4
	defb 035h,07fh,057h,0f1h,057h,0d5h,0feh	; 48eb

; ----------------------------------------------------------------------
; DATOS dibujo_49_colores: Los 35 atributos del dibujo 49
;   0x48f2..0x4915  (35 bytes)
DATA_dibujo_49_colores:
	defb 006h,006h,006h,006h,006h,007h,007h	; 48f2
	defb 007h,006h,006h,006h,006h,006h,007h	; 48f9
	defb 007h,006h,006h,006h,006h,006h,007h	; 4900
	defb 007h,006h,006h,006h,006h,006h,006h	; 4907
	defb 006h,006h,006h,006h,006h,006h,006h	; 490e

; ----------------------------------------------------------------------
; DATOS dibujo_50_dragora: Dibujo 50. Dragora, la hechicera: 6 casillas por 40
;   puntos
;   0x4915..0x4a07  (242 bytes)
DATA_dibujo_50_dragora:
	defb 006h,028h	; 4915
	defb 000h,003h,0d8h,06ch,0a0h,000h	; 4917
	defb 000h,07fh,087h,05ch,0deh,000h	; 491d
	defb 000h,00fh,061h,07eh,05dh,080h	; 4923
	defb 003h,079h,018h,0e6h,09bh,080h	; 4929
	defb 006h,0fch,07eh,0eah,058h,000h	; 492f
	defb 008h,0ffh,04bh,0dch,023h,0d0h	; 4935
	defb 015h,0ffh,00dh,0dch,08fh,0a8h	; 493b
	defb 019h,0ffh,0c5h,0e4h,0f1h,070h	; 4941
	defb 013h,0ffh,085h,01ch,073h,0e8h	; 4947
	defb 039h,0ffh,064h,07ah,077h,0cch	; 494d
	defb 070h,0ffh,0a0h,0fdh,007h,01eh	; 4953
	defb 079h,07dh,010h,0fdh,04eh,01eh	; 4959
	defb 072h,0bch,092h,0ffh,01eh,07ch	; 495f
	defb 0d1h,07fh,000h,07fh,088h,070h	; 4965
	defb 082h,0bah,0d4h,07eh,04ah,0a0h	; 496b
	defb 099h,075h,021h,03ch,054h,058h	; 4971
	defb 03dh,0b3h,01bh,0a2h,0e8h,0f8h	; 4977
	defb 063h,0f5h,077h,0feh,023h,0f0h	; 497d
	defb 0c7h,0fbh,0b9h,0fch,0efh,0b0h	; 4983
	defb 0cfh,0f6h,0beh,0fbh,07dh,040h	; 4989
	defb 0c7h,0f3h,0afh,07eh,02ah,080h	; 498f
	defb 0c3h,0f9h,021h,0b8h,055h,0e0h	; 4995
	defb 0f1h,0eah,034h,0fdh,02fh,0d0h	; 499b
	defb 07bh,0e4h,01fh,0ffh,017h,0a0h	; 49a1
	defb 074h,0e6h,09fh,0f7h,06fh,0c0h	; 49a7
	defb 028h,0c0h,08fh,0f7h,05eh,0a8h	; 49ad
	defb 095h,08bh,047h,0d7h,025h,048h	; 49b3
	defb 020h,0c8h,027h,0feh,00bh,018h	; 49b9
	defb 04dh,0f8h,033h,0feh,020h,03ch	; 49bf
	defb 0f8h,0e0h,019h,0c4h,010h,0f7h	; 49c5
	defb 0a9h,09fh,00fh,094h,01ch,07bh	; 49cb
	defb 06eh,033h,007h,084h,017h,072h	; 49d1
	defb 04fh,064h,001h,0c8h,01fh,031h	; 49d7
	defb 078h,09fh,0f0h,0f8h,01fh,0fch	; 49dd
	defb 02bh,037h,000h,030h,03bh,0feh	; 49e3
	defb 02fh,00ch,07ch,000h,075h,08dh	; 49e9
	defb 02fh,039h,0c4h,000h,0feh,072h	; 49ef
	defb 06ch,0fbh,007h,0a0h,0dfh,0fch	; 49f5
	defb 045h,037h,032h,040h,05fh,0f8h	; 49fb
	defb 009h,0aah,03dh,055h,008h,07ch	; 4a01

; ----------------------------------------------------------------------
; DATOS dibujo_50_colores: Los 30 atributos del dibujo 50
;   0x4a07..0x4a25  (30 bytes)
DATA_dibujo_50_colores:
	defb 006h,006h,006h,006h,006h,006h	; 4a07
	defb 006h,006h,006h,002h,006h,006h	; 4a0d
	defb 006h,006h,007h,007h,006h,006h	; 4a13
	defb 006h,006h,007h,007h,006h,006h	; 4a19
	defb 006h,006h,006h,007h,006h,006h	; 4a1f

; ----------------------------------------------------------------------
; DATOS dibujo_51_servax: Dibujo 51. Servax, el enano verde: 4 casillas por 40
;   puntos
;   0x4a25..0x4ac7  (162 bytes)
DATA_dibujo_51_servax:
	defb 004h,028h	; 4a25
	defb 000h,007h,0f8h,000h	; 4a27
	defb 008h,03fh,0feh,010h	; 4a2b
	defb 010h,07fh,0fdh,008h	; 4a2f
	defb 030h,0ffh,0feh,08ch	; 4a33
	defb 030h,0ffh,0ffh,00eh	; 4a37
	defb 079h,0efh,0fbh,086h	; 4a3b
	defb 079h,0dfh,0fdh,047h	; 4a3f
	defb 079h,0bfh,0feh,097h	; 4a43
	defb 06dh,0e3h,0b3h,0bdh	; 4a47
	defb 036h,0f5h,0dbh,0bdh	; 4a4b
	defb 036h,0efh,0ddh,0d5h	; 4a4f
	defb 01ah,0ffh,0dfh,0d1h	; 4a53
	defb 032h,0ffh,0efh,0ebh	; 4a57
	defb 035h,0fdh,0dfh,0eah	; 4a5b
	defb 01dh,0beh,0beh,046h	; 4a5f
	defb 00ah,094h,004h,004h	; 4a63
	defb 002h,003h,060h,020h	; 4a67
	defb 003h,047h,079h,060h	; 4a6b
	defb 005h,0eeh,09eh,0f0h	; 4a6f
	defb 003h,0ddh,0efh,0d0h	; 4a73
	defb 00dh,0ffh,0fdh,0e8h	; 4a77
	defb 00bh,0ffh,0ffh,0f0h	; 4a7b
	defb 007h,0ffh,0ffh,0f8h	; 4a7f
	defb 00fh,0ffh,0ffh,0f4h	; 4a83
	defb 017h,0ffh,0ffh,0f8h	; 4a87
	defb 00fh,0ffh,0ffh,0fch	; 4a8b
	defb 017h,0ffh,0ffh,0f8h	; 4a8f
	defb 00bh,0ffh,0ffh,0f4h	; 4a93
	defb 00fh,0ffh,0ffh,0f8h	; 4a97
	defb 007h,0ffh,0ffh,0f0h	; 4a9b
	defb 005h,0ffh,0ffh,0e8h	; 4a9f
	defb 002h,0ffh,0ffh,0d0h	; 4aa3
	defb 001h,0ffh,0ffh,0e0h	; 4aa7
	defb 001h,0fbh,0ffh,0c0h	; 4aab
	defb 000h,0f5h,0ffh,080h	; 4aaf
	defb 000h,07fh,0feh,080h	; 4ab3
	defb 000h,01fh,0fdh,000h	; 4ab7
	defb 000h,006h,0beh,000h	; 4abb
	defb 000h,000h,04ch,000h	; 4abf
	defb 000h,000h,000h,000h	; 4ac3

; ----------------------------------------------------------------------
; DATOS dibujo_51_colores: Los 20 atributos del dibujo 51
;   0x4ac7..0x4adb  (20 bytes)
DATA_dibujo_51_colores:
	defb 004h,004h,004h,004h	; 4ac7
	defb 004h,004h,004h,004h	; 4acb
	defb 007h,007h,007h,007h	; 4acf
	defb 007h,007h,007h,007h	; 4ad3
	defb 007h,007h,007h,007h	; 4ad7

; ----------------------------------------------------------------------
; DATOS dibujo_52_sivilix: Dibujo 52. Sivilix, el enano purpura: 4 casillas
;   por 40 puntos
;   0x4adb..0x4b7d  (162 bytes)
DATA_dibujo_52_sivilix:
	defb 004h,028h	; 4adb
	defb 000h,007h,0f8h,000h	; 4add
	defb 000h,03fh,0feh,000h	; 4ae1
	defb 040h,07fh,0fdh,000h	; 4ae5
	defb 020h,0ffh,0feh,081h	; 4ae9
	defb 030h,0ffh,0ffh,002h	; 4aed
	defb 079h,0ffh,0ffh,086h	; 4af1
	defb 079h,0cfh,0f9h,047h	; 4af5
	defb 079h,0bfh,0feh,097h	; 4af9
	defb 06dh,0e7h,0f3h,0bdh	; 4afd
	defb 036h,0ffh,0ffh,0bdh	; 4b01
	defb 036h,0ffh,0ffh,0d5h	; 4b05
	defb 01ah,0ffh,0ffh,0d1h	; 4b09
	defb 032h,0ffh,0ffh,0ebh	; 4b0d
	defb 035h,0feh,0bfh,0eah	; 4b11
	defb 01dh,0bfh,0feh,046h	; 4b15
	defb 00ah,094h,084h,004h	; 4b19
	defb 002h,003h,060h,020h	; 4b1d
	defb 003h,047h,079h,060h	; 4b21
	defb 005h,0eeh,09eh,0f0h	; 4b25
	defb 003h,0ddh,0efh,0d0h	; 4b29
	defb 00dh,0ffh,0fdh,0e8h	; 4b2d
	defb 00bh,0ffh,0ffh,0f0h	; 4b31
	defb 007h,0ffh,0ffh,0f8h	; 4b35
	defb 00fh,0ffh,0ffh,0f4h	; 4b39
	defb 017h,0ffh,0ffh,0f8h	; 4b3d
	defb 00fh,0ffh,0ffh,0fch	; 4b41
	defb 017h,0ffh,0ffh,0fah	; 4b45
	defb 00bh,0ffh,0ffh,0f6h	; 4b49
	defb 00fh,0ffh,0ffh,0fch	; 4b4d
	defb 007h,0ffh,0ffh,0f0h	; 4b51
	defb 005h,0ffh,0ffh,0e8h	; 4b55
	defb 002h,0ffh,0ffh,0d0h	; 4b59
	defb 001h,0ffh,0ffh,0e0h	; 4b5d
	defb 001h,0fbh,0ffh,0c0h	; 4b61
	defb 000h,0f5h,0ffh,080h	; 4b65
	defb 000h,07fh,0feh,080h	; 4b69
	defb 000h,01fh,0fdh,000h	; 4b6d
	defb 000h,006h,0beh,000h	; 4b71
	defb 000h,000h,04ch,000h	; 4b75
	defb 000h,000h,000h,000h	; 4b79

; ----------------------------------------------------------------------
; DATOS dibujo_52_colores: Los 20 atributos del dibujo 52
;   0x4b7d..0x4b91  (20 bytes)
DATA_dibujo_52_colores:
	defb 003h,003h,003h,003h	; 4b7d
	defb 003h,003h,003h,003h	; 4b81
	defb 007h,007h,007h,007h	; 4b85
	defb 007h,007h,007h,007h	; 4b89
	defb 007h,007h,007h,007h	; 4b8d

; ----------------------------------------------------------------------
; DATOS escenas: Las 84 escenas, de la 0 a la 83, y el 0xFF que cierra la
;   ultima
;   0x4b91..0x4cb0  (287 bytes)

; ----------------------------------------------------------------------
; Que se pinta en cada localidad (0xD39A). Cada una empieza con un 0xFF. Con el bit 7 en el primer byte, es igual que otra. Si no,
; un atributo de fondo y las piezas: columna, fila y numero de dibujo, siempre al doble. Un byte con el bit 7 detras de una pieza
; cambia los colores (0xD3EC). De la 68 en adelante no son localidades: objetos, personajes y lo que pasa.
; ----------------------------------------------------------------------
DATA_escenas:
	defb 0ffh,000h,009h,001h,008h,0ffh,000h,009h,001h,007h,082h,0ffh,000h,009h,001h,007h	; 4b91  ................
	defb 081h,0ffh,000h,009h,001h,00eh,0ffh,000h,0ffh,000h,009h,001h,007h,0ffh,081h,0ffh	; 4ba1  ................
	defb 081h,0ffh,084h,0ffh,081h,0ffh,000h,009h,001h,00fh,0ffh,084h,0ffh,082h,0ffh,080h	; 4bb1  ................
	defb 0ffh,080h,0ffh,081h,0ffh,085h,0ffh,000h,00bh,001h,00dh,0ffh,080h,0ffh,081h,0ffh	; 4bc1  ................
	defb 000h,009h,002h,00ch,0ffh,081h,0ffh,085h,0ffh,082h,0ffh,081h,0ffh,082h,0ffh,085h	; 4bd1  ................
	defb 0ffh,080h,0ffh,000h,009h,005h,026h,00dh,001h,028h,0ffh,000h,009h,005h,027h,00fh	; 4be1  ......&..(....'.
	defb 001h,028h,0ffh,09ch,0ffh,09dh,0ffh,09ch,0ffh,09dh,0ffh,09ch,0ffh,028h,009h,003h	; 4bf1  .(...........(..
	defb 005h,083h,0ffh,079h,009h,003h,005h,084h,0ffh,000h,009h,003h,005h,0ffh,0a3h,0ffh	; 4c01  ...y............
	defb 0a5h,0ffh,0a4h,0ffh,000h,009h,007h,006h,00bh,003h,028h,0ffh,0a3h,0ffh,09dh,0ffh	; 4c11  ..........(.....
	defb 0a3h,0ffh,0a4h,0ffh,0a9h,0ffh,09ch,0ffh,000h,009h,007h,006h,0ffh,000h,009h,001h	; 4c21  ................
	defb 002h,0ffh,09ch,0ffh,09dh,0ffh,000h,009h,001h,004h,0ffh,0b0h,0ffh,09dh,0ffh,00eh	; 4c31  ................
	defb 009h,005h,003h,0ffh,085h,0ffh,081h,0ffh,085h,0ffh,082h,0ffh,081h,0ffh,080h,0ffh	; 4c41  ................
	defb 085h,0ffh,082h,0ffh,081h,0ffh,082h,0ffh,080h,0ffh,084h,0ffh,000h,00eh,001h,011h	; 4c51  ................
	defb 0ffh,000h,010h,001h,012h,0ffh,000h,009h,003h,013h,0ffh,000h,00dh,003h,014h,0ffh	; 4c61  ................
	defb 000h,00ch,002h,016h,0ffh,000h,00ch,002h,015h,0ffh,000h,009h,001h,00fh,011h,001h	; 4c71  ................
	defb 010h,0ffh,000h,00ch,001h,009h,0ffh,000h,009h,001h,00ah,0ffh,000h,009h,001h,00bh	; 4c81  ................
	defb 0ffh,000h,010h,001h,02fh,0ffh,000h,010h,001h,030h,0ffh,000h,00dh,001h,031h,0ffh	; 4c91  ..../....0....1.
	defb 000h,00eh,001h,032h,0ffh,000h,010h,001h,033h,0ffh,000h,010h,001h,034h,0ffh	; 4ca1  ...2....3....4.

; ----------------------------------------------------------------------
; DATOS piezas_del_marco: Las ocho piezas del marco: esquina, borde, esquina,
;   izquierda, derecha, esquina, borde y esquina
;   0x4cb0..0x4cf0  (64 bytes)
DATA_piezas_del_marco:
	defb 000h,000h,037h,01bh,00ch,016h,018h,018h	; 4cb0  ..7.....
	defb 000h,030h,0dbh,0edh,006h,000h,000h,000h	; 4cb8  .0......
	defb 000h,000h,0ech,0d8h,030h,068h,018h,018h	; 4cc0  ....0h..
	defb 018h,028h,030h,018h,01ch,014h,028h,030h	; 4cc8  .(0...(0
	defb 018h,014h,00ch,018h,038h,028h,014h,00ch	; 4cd0  ....8(..
	defb 018h,018h,016h,00ch,01bh,037h,000h,000h	; 4cd8  .....7..
	defb 000h,000h,000h,006h,0edh,0dbh,030h,000h	; 4ce0  ......0.
	defb 018h,018h,068h,030h,0d8h,0ech,000h,000h	; 4ce8  ..h0....

; ----------------------------------------------------------------------
; DATOS flecha: La flecha que mueve el jugador: ocho parejas de lo que se
;   respeta del fondo y lo que se pone encima
;   0x4cf0..0x4d00  (16 bytes)
DATA_flecha:
	defb 01fh,080h	; 4cf0
	defb 007h,060h	; 4cf2
	defb 001h,078h	; 4cf4
	defb 080h,03eh	; 4cf6
	defb 081h,03ch	; 4cf8
	defb 0c0h,01eh	; 4cfa
	defb 0c0h,017h	; 4cfc
	defb 0e8h,002h	; 4cfe

; ----------------------------------------------------------------------
; DATOS letras: Las 96 letras, del codigo 0x20 al 0x7F, de 6 x 8 puntos. Como
;   en el Spectrum, la libra va en el 0x60, la flecha en el 0x5E y el
;   copyright en el 0x7F; la enie ocupa la arroba
;   0x4d00..0x5000  (768 bytes)
DATA_letras:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 4d00  ........
	defb 000h,010h,010h,010h,010h,000h,010h,000h	; 4d08  ........
	defb 000h,028h,028h,000h,000h,000h,000h,000h	; 4d10  .((.....
	defb 000h,028h,07ch,028h,028h,07ch,028h,000h	; 4d18  .(|((|(.
	defb 000h,010h,07ch,050h,07ch,014h,07ch,010h	; 4d20  ..|P|.|.
	defb 060h,064h,008h,010h,020h,04ch,00ch,000h	; 4d28  `d.. L..
	defb 010h,028h,028h,030h,054h,048h,034h,000h	; 4d30  .((0TH4.
	defb 010h,010h,020h,000h,000h,000h,000h,000h	; 4d38  .. .....
	defb 008h,010h,020h,020h,020h,010h,008h,000h	; 4d40  ..   ...
	defb 020h,010h,008h,008h,008h,010h,020h,000h	; 4d48   ..... .
	defb 000h,000h,028h,010h,07ch,010h,028h,000h	; 4d50  ..(.|.(.
	defb 000h,000h,010h,010h,07ch,010h,010h,000h	; 4d58  ....|...
	defb 000h,000h,000h,000h,000h,020h,020h,040h	; 4d60  .....  @
	defb 000h,000h,000h,000h,07ch,000h,000h,000h	; 4d68  ....|...
	defb 000h,000h,000h,000h,000h,030h,030h,000h	; 4d70  .....00.
	defb 000h,000h,004h,008h,010h,020h,040h,000h	; 4d78  ..... @.
	defb 000h,038h,04ch,054h,054h,064h,038h,000h	; 4d80  .8LTTd8.
	defb 000h,030h,050h,010h,010h,010h,07ch,000h	; 4d88  .0P...|.
	defb 000h,038h,044h,004h,038h,040h,07ch,000h	; 4d90  .8D.8@|.
	defb 000h,038h,044h,018h,004h,044h,038h,000h	; 4d98  .8D..D8.
	defb 000h,008h,018h,028h,048h,07ch,008h,000h	; 4da0  ...(H|..
	defb 000h,07ch,040h,078h,004h,044h,038h,000h	; 4da8  .|@x.D8.
	defb 000h,038h,040h,078h,044h,044h,038h,000h	; 4db0  .8@xDD8.
	defb 000h,07ch,004h,008h,010h,020h,020h,000h	; 4db8  .|...  .
	defb 000h,038h,044h,038h,044h,044h,038h,000h	; 4dc0  .8D8DD8.
	defb 000h,038h,044h,044h,03ch,004h,038h,000h	; 4dc8  .8DD<.8.
	defb 000h,000h,000h,020h,000h,000h,020h,000h	; 4dd0  ... .. .
	defb 000h,000h,010h,000h,000h,010h,010h,020h	; 4dd8  ....... 
	defb 000h,000h,008h,010h,020h,010h,008h,000h	; 4de0  .... ...
	defb 000h,000h,000h,07ch,000h,07ch,000h,000h	; 4de8  ...|.|..
	defb 000h,000h,020h,010h,008h,010h,020h,000h	; 4df0  .. ... .
	defb 000h,038h,044h,008h,010h,000h,010h,000h	; 4df8  .8D.....
	defb 070h,000h,070h,048h,048h,048h,048h,000h	; 4e00  p.pHHHH.
	defb 000h,038h,044h,044h,07ch,044h,044h,000h	; 4e08  .8DD|DD.
	defb 000h,078h,044h,078h,044h,044h,078h,000h	; 4e10  .xDxDDx.
	defb 000h,038h,044h,040h,040h,044h,038h,000h	; 4e18  .8D@@D8.
	defb 000h,078h,024h,024h,024h,024h,078h,000h	; 4e20  .x$$$$x.
	defb 000h,07ch,040h,078h,040h,040h,07ch,000h	; 4e28  .|@x@@|.
	defb 000h,07ch,040h,078h,040h,040h,040h,000h	; 4e30  .|@x@@@.
	defb 000h,038h,044h,040h,04ch,044h,038h,000h	; 4e38  .8D@LD8.
	defb 000h,044h,044h,07ch,044h,044h,044h,000h	; 4e40  .DD|DDD.
	defb 000h,038h,010h,010h,010h,010h,038h,000h	; 4e48  .8....8.
	defb 000h,004h,004h,004h,044h,044h,038h,000h	; 4e50  ....DD8.
	defb 000h,048h,050h,060h,050h,048h,044h,000h	; 4e58  .HP`PHD.
	defb 000h,040h,040h,040h,040h,040h,07ch,000h	; 4e60  .@@@@@|.
	defb 000h,044h,06ch,054h,044h,044h,044h,000h	; 4e68  .DlTDDD.
	defb 000h,044h,064h,054h,04ch,044h,044h,000h	; 4e70  .DdTLDD.
	defb 000h,038h,044h,044h,044h,044h,038h,000h	; 4e78  .8DDDD8.
	defb 000h,078h,044h,044h,078h,040h,040h,000h	; 4e80  .xDDx@@.
	defb 000h,038h,044h,044h,054h,048h,034h,000h	; 4e88  .8DDTH4.
	defb 000h,078h,044h,044h,078h,048h,044h,000h	; 4e90  .xDDxHD.
	defb 000h,038h,040h,038h,004h,044h,038h,000h	; 4e98  .8@8.D8.
	defb 000h,07ch,010h,010h,010h,010h,010h,000h	; 4ea0  .|......
	defb 000h,044h,044h,044h,044h,044h,038h,000h	; 4ea8  .DDDDD8.
	defb 000h,044h,044h,044h,044h,028h,010h,000h	; 4eb0  .DDDD(..
	defb 000h,044h,044h,044h,044h,054h,028h,000h	; 4eb8  .DDDDT(.
	defb 000h,044h,028h,010h,010h,028h,044h,000h	; 4ec0  .D(..(D.
	defb 000h,044h,044h,028h,010h,010h,010h,000h	; 4ec8  .DD(....
	defb 000h,07ch,008h,010h,020h,040h,07ch,000h	; 4ed0  .|.. @|.
	defb 000h,038h,020h,020h,020h,020h,038h,000h	; 4ed8  .8    8.
	defb 000h,000h,040h,020h,010h,008h,004h,000h	; 4ee0  ..@ ....
	defb 000h,038h,008h,008h,008h,008h,038h,000h	; 4ee8  .8....8.
	defb 000h,010h,038h,054h,010h,010h,010h,000h	; 4ef0  ..8T....
	defb 000h,000h,000h,000h,000h,000h,000h,0ffh	; 4ef8  ........
	defb 000h,018h,024h,030h,020h,020h,07ch,000h	; 4f00  ..$0  |.
	defb 000h,000h,038h,004h,03ch,044h,03ch,000h	; 4f08  ..8.<D<.
	defb 000h,040h,040h,078h,044h,044h,078h,000h	; 4f10  .@@xDDx.
	defb 000h,000h,038h,040h,040h,040h,038h,000h	; 4f18  ..8@@@8.
	defb 000h,004h,004h,03ch,044h,044h,03ch,000h	; 4f20  ...<DD<.
	defb 000h,000h,038h,044h,078h,040h,03ch,000h	; 4f28  ..8Dx@<.
	defb 000h,018h,020h,030h,020h,020h,020h,000h	; 4f30  .. 0   .
	defb 000h,000h,03ch,044h,044h,03ch,004h,038h	; 4f38  ..<DD<.8
	defb 000h,040h,040h,078h,044h,044h,044h,000h	; 4f40  .@@xDDD.
	defb 000h,020h,000h,060h,020h,020h,070h,000h	; 4f48  . .`  p.
	defb 000h,008h,000h,008h,008h,008h,048h,030h	; 4f50  ......H0
	defb 000h,040h,050h,060h,060h,050h,048h,000h	; 4f58  .@P``PH.
	defb 000h,020h,020h,020h,020h,020h,018h,000h	; 4f60  .     ..
	defb 000h,000h,068h,054h,054h,054h,054h,000h	; 4f68  ..hTTTT.
	defb 000h,000h,070h,048h,048h,048h,048h,000h	; 4f70  ..pHHHH.
	defb 000h,000h,038h,044h,044h,044h,038h,000h	; 4f78  ..8DDD8.
	defb 000h,000h,078h,044h,044h,078h,040h,040h	; 4f80  ..xDDx@@
	defb 000h,000h,03ch,044h,044h,03ch,004h,004h	; 4f88  ..<DD<..
	defb 000h,000h,038h,040h,040h,040h,040h,000h	; 4f90  ..8@@@@.
	defb 000h,000h,038h,040h,038h,004h,078h,000h	; 4f98  ..8@8.x.
	defb 000h,020h,070h,020h,020h,020h,018h,000h	; 4fa0  . p   ..
	defb 000h,000h,044h,044h,044h,044h,038h,000h	; 4fa8  ..DDDD8.
	defb 000h,000h,044h,044h,028h,028h,010h,000h	; 4fb0  ..DD((..
	defb 000h,000h,044h,054h,054h,054h,028h,000h	; 4fb8  ..DTTT(.
	defb 000h,000h,044h,028h,010h,028h,044h,000h	; 4fc0  ..D(.(D.
	defb 000h,000h,044h,044h,044h,03ch,004h,038h	; 4fc8  ..DDD<.8
	defb 000h,000h,07ch,008h,010h,020h,07ch,000h	; 4fd0  ..|.. |.
	defb 000h,01ch,010h,060h,010h,010h,01ch,000h	; 4fd8  ...`....
	defb 000h,010h,010h,010h,010h,010h,010h,000h	; 4fe0  ........
	defb 000h,070h,010h,00ch,010h,010h,070h,000h	; 4fe8  .p....p.
	defb 000h,028h,050h,000h,000h,000h,000h,000h	; 4ff0  .(P.....
	defb 078h,084h,0b4h,0a4h,0b4h,084h,078h,000h	; 4ff8  x.....x.
