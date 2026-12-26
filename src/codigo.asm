; ==========================================================================
; COBRA'S ARC (Dinamic, 1986, MSX) - las rutinas en codigo maquina (fichero COD)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0cc00


; ======================================================================
; CODIGO 0xcc00..0xcfd6  (982 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Las rutinas del juego. El BASIC (src/juego.asm) decide que pasa; aqui se pinta, se escribe, se habla y se mueve la flecha.
; Todas se llaman con USR: el envoltorio (0xD835 en adelante) pone antes la RAM en las paginas 0 y 1, donde estan los
; textos, los dibujos y las letras (src/datos.asm), y al acabar devuelve la BIOS y el BASIC.
;
; USR1: pinta el dibujo numero C en la columna y la fila de 0xCB00. Con el bit 7 puesto, al doble de tamano.
; ----------------------------------------------------------------------
usr1_pinta_dibujo:
	call parametro_del_USR		;cc00   ; El parametro del USR, en C
	ld hl,(0cb00h)		;cc03   ; L, la columna; H, la fila (POKE del BASIC en 0xCB00 y 0xCB01)

; ----------------------------------------------------------------------
; Pinta el dibujo C (1 a 52) en la columna L, fila H. Cada dibujo lleva su ancho en casillas, su alto en puntos, los puntos
; por lineas y, detras, un atributo de Spectrum por casilla.
; ----------------------------------------------------------------------
pinta_dibujo:
	ld a,c			;cc06   ; El numero, con el bit 7 que pide el doble de tamano
	push hl			;cc07   ; El sitio, para los colores
	push af			;cc08   ; Guardado para despues, ya que ahora se quita ese bit
	res 7,c		;cc09
	di			;cc0b   ; El VDP no admite que lo interrumpan a medias
	call casilla_a_VRAM		;cc0c   ; De casilla a direccion de la VRAM, en DE
	ld hl,01aedh		;cc0f   ; El primer dibujo
	ld a,c			;cc12   ; El 1 es el primero, asi que se saltan C - 1
	dec a			;cc13   ; El 1 es el primero: no hay que saltarse ninguno
	call nz,salta_dibujos		;cc14   ; Pasa por encima de los anteriores
	ld c,(hl)			;cc17   ; Ancho en casillas ...
	inc hl			;cc18
	ld b,(hl)			;cc19   ; ... y alto en puntos
	inc hl			;cc1a
	pop af			;cc1b   ; Otra vez el numero
	push bc			;cc1c   ; El tamano, para los colores
	bit 7,a		;cc1d   ; Al doble
	jr nz,doble_una_linea		;cc1f   ; Con el bit 7, por el otro camino
una_linea:
	push bc			;cc21   ; Las lineas que quedan (B) y el ancho (C)
	push de			;cc22
	ld b,c			;cc23   ; Tantos bytes como casillas de ancho
un_byte:
	ld a,(hl)			;cc24
	call direccion_de_escritura		;cc25   ; Direccion de escritura en el VDP
	ex (sp),hl			;cc28   ; Dos ex que se anulan: un respiro para el VDP
	ex (sp),hl			;cc29
	out (098h),a		;cc2a   ; Ocho puntos
	inc hl			;cc2c   ; El byte siguiente del dibujo
	call casilla_derecha		;cc2d   ; La casilla de la derecha: ocho bytes mas alla
	djnz un_byte		;cc30   ; Quedan casillas en la linea
	pop de			;cc32
	pop bc			;cc33
	call linea_de_abajo		;cc34   ; La linea de abajo
	djnz una_linea		;cc37   ; Quedan lineas
	pop de			;cc39   ; La direccion y el tamano del principio
	pop bc			;cc3a   ; HL ya apunta a los atributos: van detras de los puntos
	push de			;cc3b
	call casilla_a_color		;cc3c   ; Los colores: la misma casilla, en 0x2000
	pop bc			;cc3f   ; El alto y el ancho otra vez
	call alto_en_casillas		;cc40   ; El alto en casillas
una_fila_de_colores:
	push bc			;cc43
	ld b,c			;cc44   ; Un atributo por casilla de ancho
	push de			;cc45
un_color:
	ld a,(hl)			;cc46   ; Un atributo del Spectrum ...
	call convierte_y_pinta_color		;cc47   ; ... a las ocho lineas de la casilla, con su color del MSX
	inc hl			;cc4a   ; El atributo siguiente
	call casilla_derecha		;cc4b   ; La casilla de la derecha
	djnz un_color		;cc4e   ; Quedan casillas en la fila
	pop de			;cc50
	pop bc			;cc51
	call fila_de_abajo		;cc52   ; Una fila mas abajo
	djnz una_fila_de_colores		;cc55   ; Quedan filas
	ret			;cc57

; ----------------------------------------------------------------------
; El mismo dibujo al doble: cada punto son cuatro y cada atributo, cuatro casillas.
; ----------------------------------------------------------------------
doble_una_linea:
	push bc			;cc58
	push de			;cc59
	ld b,c			;cc5a
doble_un_byte:
	push bc			;cc5b
	push hl			;cc5c   ; De donde se lee, que HL hace falta para doblar
	push de			;cc5d
	ld a,(hl)			;cc5e   ; Ocho puntos ...
	ld c,a			;cc5f   ; ... por dos caminos: A los da una vez y C otra
	ld b,008h		;cc60   ; Los ocho puntos del byte
	ld hl,00000h		;cc62   ; HL, los dieciseis que salen
dobla_un_punto:
	rla			;cc65   ; El punto, desde A ...
	rl l		;cc66   ; ... entra en HL ...
	rl h		;cc68   ; Lo que rebosa pasa al byte de la izquierda
	rl c		;cc6a   ; ... y otra vez el mismo, desde C
	rl l		;cc6c   ; Un puesto a la izquierda y entra el punto repetido
	rl h		;cc6e
	djnz dobla_un_punto		;cc70   ; Quedan puntos
	call linea_de_abajo		;cc72   ; La linea de debajo, que va igual
	ex de,hl			;cc75   ; HL, la direccion; DE, los dieciseis puntos
	ld a,d			;cc76   ; Los ocho de la izquierda
	call escribe_en_HL		;cc77   ; En la linea de abajo
	call casilla_derecha_HL		;cc7a   ; La casilla de la derecha
	ld a,e			;cc7d   ; Los otros ocho
	call escribe_en_HL		;cc7e   ; En la linea de abajo, a la derecha
	pop hl			;cc81   ; Y lo mismo en la linea de arriba
	ld a,d			;cc82
	call escribe_en_HL		;cc83   ; En la de arriba, los de la izquierda
	call casilla_derecha_HL		;cc86   ; Una casilla a la derecha
	ld a,e			;cc89
	call escribe_en_HL		;cc8a   ; Y los de la derecha
	call casilla_derecha_HL		;cc8d
	ex de,hl			;cc90   ; DE se queda en la casilla siguiente
	pop hl			;cc91
	pop bc			;cc92
	inc hl			;cc93   ; El byte siguiente del dibujo
	djnz doble_un_byte		;cc94   ; Quedan casillas
	pop de			;cc96
	pop bc			;cc97
	call linea_de_abajo		;cc98   ; Dos lineas mas abajo
	call linea_de_abajo		;cc9b   ; Ha pintado dos lineas de una vez
	djnz doble_una_linea		;cc9e   ; Quedan lineas del dibujo
	pop de			;cca0
	pop bc			;cca1
	push de			;cca2
	call casilla_a_color		;cca3   ; Los colores, igual que al tamano normal
	pop bc			;cca6
	call alto_en_casillas		;cca7   ; De puntos a casillas
doble_una_fila_de_colores:
	push bc			;ccaa
	push de			;ccab
	ld b,c			;ccac
doble_un_color:
	push bc			;ccad
	push de			;ccae
	ld a,(hl)			;ccaf   ; Un atributo, para cuatro casillas
	call fila_de_abajo		;ccb0   ; Primero la casilla de debajo
	call convierte_y_pinta_color		;ccb3   ; Convierte el atributo y la pinta
	call casilla_derecha		;ccb6
	call pinta_color		;ccb9   ; La de su derecha, con el color ya convertido
	pop de			;ccbc   ; Y las dos de arriba
	call pinta_color		;ccbd
	call casilla_derecha		;ccc0
	call pinta_color		;ccc3
	call casilla_derecha		;ccc6   ; Dos casillas mas alla
	inc hl			;ccc9   ; El atributo siguiente
	pop bc			;ccca
	djnz doble_un_color		;cccb   ; Quedan atributos en la fila
	pop de			;cccd
	call fila_de_abajo		;ccce   ; Dos filas mas abajo
	call fila_de_abajo		;ccd1   ; Ha pintado dos filas de una vez
	pop bc			;ccd4
	djnz doble_una_fila_de_colores		;ccd5   ; Quedan filas
	ret			;ccd7

; ----------------------------------------------------------------------
; USR2: escribe el texto numero C (0 a 106) y, si la voz esta puesta, lo dice.
; ----------------------------------------------------------------------
usr2_escribe_texto:
	call parametro_del_USR		;ccd8   ; El numero de texto
escribe_texto:
	ld hl,0009bh		;ccdb   ; Los textos: cada uno empieza con un 0xFF
	call busca_por_numero		;ccde   ; Busca el 0xFF numero C
	inc hl			;cce1   ; La primera letra
	push hl			;cce2   ; Se guarda para decirlo despues
otra_letra:
	ld a,(hl)			;cce3   ; Una letra del texto
	cp 0ffh		;cce4   ; El 0xFF del texto siguiente es el final de este
	jr nz,escribe_y_sigue		;cce6
	pop hl			;cce8   ; El principio del texto
	ld a,(0cb07h)		;cce9   ; La voz: 1, puesta
	and a			;ccec
	ret z			;cced   ; Callado
	ld bc,000c8h		;ccee   ; 200 letras como mucho
	jp dice_texto		;ccf1   ; Y lo dice
escribe_y_sigue:
	call escribe_letra		;ccf4   ; La pone en pantalla
	inc hl			;ccf7   ; La siguiente
	jr otra_letra		;ccf8

; ----------------------------------------------------------------------
; USR3: escribe una sola letra. Asi escribe el BASIC las cifras de la puntuacion (linea 9000).
; ----------------------------------------------------------------------
usr3_escribe_letra:
	call parametro_del_USR		;ccfa
	ld a,c			;ccfd   ; El codigo de la letra

; ----------------------------------------------------------------------
; Escribe la letra A en la posicion de 0xD0B1 (x en puntos, y en puntos). Las letras son de 6 x 8 puntos y se ponen punto a
; punto: se leen los ocho que habia, se cambia el que toca y se vuelven a escribir. Codigos: 8, un paso atras; los demas por
; debajo de 0x20, linea nueva.
; ----------------------------------------------------------------------
escribe_letra:
	push af			;ccfe   ; No toca ningun registro del que llama
	push hl			;ccff
	push de			;cd00
	push bc			;cd01
	cp 020h		;cd02   ; De 0x20 en adelante es una letra
	jr nc,es_letra		;cd04
	cp 008h		;cd06   ; El 8 retrocede ...
	jp nz,linea_nueva		;cd08   ; ... y todos los demas cambian de linea
	ld hl,(0d0b1h)		;cd0b   ; La posicion
	ld a,l			;cd0e
	sub 006h		;cd0f   ; Seis puntos a la izquierda
	jr nc,guarda_x		;cd11   ; Cabe: sigue en la misma linea
	ld a,h			;cd13   ; Se ha salido por la izquierda ...
	add a,008h		;cd14   ; ... y baja ocho lineas, si no pasa de 0x48
	cp 048h		;cd16
	jr nc,al_principio		;cd18   ; No cambia de linea
	ld h,a			;cd1a   ; La linea nueva
al_principio:
	xor a			;cd1b   ; x = 0
guarda_x:
	ld l,a			;cd1c
	jp guarda_posicion		;cd1d   ; Y nada mas: no borra lo que habia
es_letra:
	ld de,04c00h		;cd20   ; El juego de letras: la del codigo 0x20 esta en 0x4D00
	ld l,a			;cd23
	ld h,000h		;cd24
	add hl,hl			;cd26   ; Ocho bytes por letra
	add hl,hl			;cd27   ; Por ocho: 16, 32 y 64 veces ...
	add hl,hl			;cd28
	add hl,de			;cd29   ; Donde empieza la letra
	dec hl			;cd2a   ; Se compensa con el inc que abre el bucle
	ld b,000h		;cd2b   ; B, la linea de la letra: de 0 a 7
una_linea_de_letra:
	inc hl			;cd2d
	ld a,(hl)			;cd2e   ; Sus ocho puntos ...
	ex af,af'			;cd2f   ; ... a la A de reserva
	push hl			;cd30
	ld a,006h		;cd31   ; Solo se usan los seis de la izquierda
	ld c,a			;cd33   ; Los puntos que quedan
un_punto:
	ex af,af'			;cd34
	rlca			;cd35   ; El punto que toca, en el acarreo de reserva
	ex af,af'			;cd36
	ld a,(0d0b1h)		;cd37   ; x de la letra ...
	add a,006h		;cd3a   ; El primero es x; el ultimo, x + 5
	sub c			;cd3c   ; ... mas el punto: de 0 a 5
	push bc			;cd3d
	ld c,a			;cd3e   ; x de este punto
	ld a,(0d0b2h)		;cd3f   ; y
	cp 069h		;cd42   ; 0x68 es la marca de linea nueva (0xCDC2)
	jr nc,pinta_punto		;cd44   ; Si no, ya esta en la ultima linea
	push hl			;cd46
	push de			;cd47
	push bc			;cd48
	ld hl,00d00h		;cd49   ; Sube el texto: de la fila 13 ...
	ld de,00c00h		;cd4c   ; ... a la 12, y luego de la 14 a la 13
	ld b,002h		;cd4f   ; Dos filas
sube_una_fila:
	push bc			;cd51
	push hl			;cd52
	push de			;cd53
	ld bc,00100h		;cd54   ; 256 bytes: las 32 casillas de una fila
	call copia_VRAM		;cd57   ; De una fila a la de encima
	pop de			;cd5a
	pop hl			;cd5b
	pop bc			;cd5c
	call fila_de_abajo_HL		;cd5d   ; Una fila mas abajo, el origen y el destino
	ex de,hl			;cd60
	call fila_de_abajo_HL		;cd61
	ex de,hl			;cd64
	djnz sube_una_fila		;cd65   ; Queda la segunda
	ld hl,00e00h		;cd67   ; La fila 14, limpia
	xor a			;cd6a   ; Puntos apagados
	ld bc,00100h		;cd6b
	call llena_VRAM		;cd6e   ; Borra la fila que ha quedado abajo
	pop bc			;cd71
	pop de			;cd72
	pop hl			;cd73
	ld a,070h		;cd74   ; Y a escribir en ella: y = 0x70
	ld (0d0b2h),a		;cd76   ; Ya esta en la ultima linea
pinta_punto:
	add a,b			;cd79   ; La linea de la letra, mas y
	cp 0b0h		;cd7a   ; Por debajo de la fila 21 no se pinta
	jr nc,siguiente_punto		;cd7c
	ld b,a			;cd7e   ; y del punto
	call punto_a_VRAM		;cd7f   ; De x, y a direccion, y en A el punto dentro del byte
	ld b,a			;cd82
	inc b			;cd83   ; Una vuelta de mas: el bit empieza en el 0 y tiene que salir por el 7
	ld a,001h		;cd84   ; Un bit a 1 ...
al_sitio:
	rrca			;cd86   ; ... que da la vuelta hasta su sitio
	djnz al_sitio		;cd87   ; Hasta su sitio
	ld b,a			;cd89   ; La mascara
	ex af,af'			;cd8a   ; El punto de la letra, que estaba en el acarreo de reserva
	push af			;cd8b
	ex af,af'			;cd8c
	pop af			;cd8d
	jr nc,punto_de_papel		;cd8e   ; Es de papel
	call direccion_de_lectura		;cd90   ; Lee los ocho puntos que hay
	ex (sp),hl			;cd93
	ex (sp),hl			;cd94
	in a,(098h)		;cd95   ; Lo que hay en la VRAM
	or b			;cd97   ; Y enciende el suyo
	jr deja_el_byte		;cd98
punto_de_papel:
	ld a,b			;cd9a
	cpl			;cd9b   ; Todos los bits menos el suyo
	ld c,a			;cd9c   ; La mascara al reves
	call direccion_de_lectura		;cd9d   ; Lee los ocho puntos que hay
	ex (sp),hl			;cda0
	ex (sp),hl			;cda1
	in a,(098h)		;cda2   ; Lo que hay en la VRAM
	and c			;cda4   ; Y apaga el suyo
	jr deja_el_byte		;cda5   ; Salta a la instruccion siguiente
deja_el_byte:
	call escribe_en_HL		;cda7   ; De vuelta a la VRAM
siguiente_punto:
	pop bc			;cdaa
	dec c			;cdab   ; Seis puntos
	jr nz,un_punto		;cdac   ; Quedan puntos en la linea
	pop hl			;cdae
	inc b			;cdaf   ; La linea siguiente de la letra
	ld a,008h		;cdb0   ; Ocho lineas
	cp b			;cdb2
	jp nz,una_linea_de_letra		;cdb3   ; Quedan lineas
	ld hl,(0d0b1h)		;cdb6   ; La posicion siguiente: seis puntos a la derecha
	ld a,l			;cdb9
	add a,006h		;cdba   ; Seis de ancho
	ld l,a			;cdbc
	cp 0fch		;cdbd   ; Caben 42 letras: 252 puntos
	jr c,guarda_posicion		;cdbf   ; Todavia cabe otra
linea_nueva:
	nop			;cdc1
	ld hl,(0d0b1h)		;cdc2   ; La posicion
	ld l,000h		;cdc5   ; x = 0
	ld a,h			;cdc7
	sub 008h		;cdc8   ; y = 0x68: la marca con la que la proxima letra sube el texto (0xCD42)
	ld h,a			;cdca   ; Ocho puntos mas arriba, pero solo como marca
guarda_posicion:
	ld (0d0b1h),hl		;cdcb   ; Para la proxima letra
	pop bc			;cdce
	pop de			;cdcf
	pop hl			;cdd0
	pop af			;cdd1
	ret			;cdd2

; ----------------------------------------------------------------------
; La voz. Lee en alto, letra a letra, el texto de HL (BC letras como mucho) con las interrupciones cortadas. Cada letra es
; un sonido de la tabla de 0x0E3F; unas pocas reglas arreglan las parejas del castellano: CH, QU, LL, CE y CI.
; Las cifras, los signos y los espacios no suenan ni hacen pausa.
; ----------------------------------------------------------------------
dice_texto:
	di			;cdd3   ; Una interrupcion ensuciaria el sonido
dice_letra:
	ld a,(hl)			;cdd4   ; Una letra del texto
	cp 020h		;cdd5   ; No sirve de nada: el bit siguiente cambia el resultado
	bit 7,a		;cdd7   ; El 0xFF del final
	jp nz,fin_del_texto		;cdd9   ; Se acabo
	cp 041h		;cddc   ; Antes de la A
	jr c,letra_siguiente		;cdde   ; No es una letra: callada
	cp 07bh		;cde0   ; Despues de la z
	jr nc,letra_siguiente		;cde2   ; No es una letra: callada
	cp 05bh		;cde4   ; Mayuscula
	jr c,letra_mayuscula		;cde6   ; Ya es mayuscula
	cp 061h		;cde8   ; Entre la Z y la a
	jr c,letra_siguiente		;cdea   ; No es una letra: callada
	sub 020h		;cdec   ; La minuscula suena igual
letra_mayuscula:
	ld e,a			;cdee   ; La letra, a salvo en E
	cp 048h		;cdef   ; Una H ...
	jr nz,es_Q		;cdf1
	dec hl			;cdf3   ; ... mira la letra de antes
	ld a,(hl)			;cdf4   ; La letra de delante
	inc hl			;cdf5
	cp 063h		;cdf6   ; CH: aqui suena la che, detras de la K que ya ha puesto la C (0xCE3D)
	jr z,suena_tal_cual		;cdf8   ; ch
	cp 043h		;cdfa   ; La C mayuscula
	jr z,suena_tal_cual		;cdfc   ; CH
	jr letra_siguiente		;cdfe   ; Sin C delante es muda
es_Q:
	cp 051h		;ce00   ; Una Q ...
	jr nz,es_L		;ce02
	inc hl			;ce04   ; ... se salta la U que lleva detras
	ld a,(hl)			;ce05   ; La letra de detras
	cp 075h		;ce06
	jr z,suena_tal_cual		;ce08   ; qu
	cp 055h		;ce0a   ; La U mayuscula
	jr z,suena_tal_cual		;ce0c   ; QU
	dec hl			;ce0e   ; Sin U detras: se queda donde estaba
suena_tal_cual:
	ld a,e			;ce0f   ; El sonido de la propia letra
	jr busca_sonido		;ce10
es_L:
	cp 04ch		;ce12   ; Una L ...
	jr nz,es_C		;ce14
	inc hl			;ce16
	ld a,(hl)			;ce17   ; La letra de detras
	dec hl			;ce18
	cp 06ch		;ce19   ; ... y otra detras
	jr z,elle		;ce1b   ; ll
	cp 04ch		;ce1d   ; La L mayuscula
	jr nz,suena_tal_cual		;ce1f   ; Una sola: el sonido de la L
elle:
	inc hl			;ce21   ; Se salta la segunda L ...
	ld a,059h		;ce22   ; ... y suena la Y
	jr busca_sonido		;ce24   ; Con el sonido de la Y
es_C:
	cp 043h		;ce26   ; Una C ...
	jr nz,busca_sonido		;ce28   ; Las demas letras suenan tal cual
	inc hl			;ce2a
	ld a,(hl)			;ce2b   ; La letra de detras
	dec hl			;ce2c
	cp 045h		;ce2d   ; ... delante de E o de I (cuatro comparaciones: mayusculas y minusculas) ...
	jr z,suena_tal_cual		;ce2f   ; ... suena como la Z
	cp 065h		;ce31
	jr z,suena_tal_cual		;ce33   ; ce
	cp 049h		;ce35
	jr z,suena_tal_cual		;ce37   ; CI
	cp 069h		;ce39
	jr z,suena_tal_cual		;ce3b   ; ci
	ld a,04bh		;ce3d   ; ... y si no, como la K; tambien la de CH
busca_sonido:
	sub 041h		;ce3f   ; De la A, 0
	sla a		;ce41   ; Dos bytes por letra
	push hl			;ce43
	push bc			;ce44   ; Lo que queda de texto
	ld hl,00e3fh		;ce45   ; La tabla de sonidos
	ld e,a			;ce48
	ld d,000h		;ce49
	add hl,de			;ce4b   ; La entrada de la letra
	ld e,(hl)			;ce4c   ; La direccion del suyo
	inc hl			;ce4d
	ld h,(hl)			;ce4e
	ld l,e			;ce4f   ; HL, el sonido
	call hace_sonar		;ce50   ; Lo hace sonar
	pop bc			;ce53
	pop hl			;ce54
letra_siguiente:
	inc hl			;ce55   ; La letra siguiente
	dec bc			;ce56   ; Una menos
	ld a,b			;ce57
	or c			;ce58
	jp nz,dice_letra		;ce59   ; Quedan letras
fin_del_texto:
	ret			;ce5c

; ----------------------------------------------------------------------
; Hace sonar el sonido de HL. Primer byte, las veces que se repite; dos bytes, cuantas parejas hay; y las parejas, lo que el
; altavoz esta arriba y lo que esta abajo, en vueltas de un bucle. El altavoz es el del chasquido de las teclas: bit 7 de la
; puerta 0xAA.
; ----------------------------------------------------------------------
hace_sonar:
	ld b,(hl)			;ce5d   ; Las repeticiones
	inc hl			;ce5e
una_repeticion:
	push bc			;ce5f   ; Las veces que faltan
	push hl			;ce60   ; El principio, para repetirlo
	ld e,(hl)			;ce61   ; Cuantas parejas, en DE
	inc hl			;ce62
	ld d,(hl)			;ce63   ; DE, las parejas
	inc hl			;ce64
una_pareja:
	ld b,(hl)			;ce65   ; Lo que esta arriba ...
	ld a,b			;ce66
	and a			;ce67   ; ... que puede ser nada
	jr z,luego_abajo		;ce68   ; Nada arriba: pasa a la segunda mitad
arriba:
	ld a,0fah		;ce6a   ; Altavoz arriba; fila 10 del teclado, para no estorbar
	out (0aah),a		;ce6c   ; A la puerta del altavoz
	call gasta_tiempo		;ce6e   ; Solo gasta tiempo
	djnz arriba		;ce71   ; Mientras quede cuenta, lo repite
luego_abajo:
	inc hl			;ce73
	ld b,(hl)			;ce74   ; Lo que esta abajo; un 0 son 256 vueltas
abajo:
	ld a,07ah		;ce75   ; Altavoz abajo
	out (0aah),a		;ce77   ; A la puerta del altavoz
	call gasta_tiempo		;ce79
	djnz abajo		;ce7c   ; Mientras quede cuenta, lo repite
	inc hl			;ce7e   ; La pareja siguiente
	dec de			;ce7f   ; Una menos
	ld a,d			;ce80
	or e			;ce81
	jr nz,una_pareja		;ce82   ; Quedan parejas
	pop hl			;ce84   ; Vuelta al principio del sonido para repetirlo
	pop bc			;ce85
	djnz una_repeticion		;ce86   ; Quedan repeticiones
gasta_tiempo:
	ld l,l			;ce88   ; No hace nada: dejar pasar unos ciclos
	ret			;ce89

; ----------------------------------------------------------------------
; Prepara el VDP para leer la direccion HL
; ----------------------------------------------------------------------
direccion_de_lectura:
	ld a,l			;ce8a   ; Primero el byte bajo ...
	out (099h),a		;ce8b   ; La primera mitad de la direccion
	ld a,h			;ce8d
	and 03fh		;ce8e   ; ... y el alto sin el bit 6: lectura
	out (099h),a		;ce90   ; Y la segunda
	ret			;ce92

; ----------------------------------------------------------------------
; De x (C), y (B) a direccion de la tabla de puntos (HL); en A, el punto dentro del byte
; ----------------------------------------------------------------------
punto_a_VRAM:
	ld a,c			;ce93
	push af			;ce94
	ld a,b			;ce95
	push af			;ce96
	rrca			;ce97   ; y entre ocho, la fila ...
	rrca			;ce98   ; Dos veces mas: ya es y entre ocho
	rrca			;ce99
	and 01fh		;ce9a   ; Solo la fila
	ld h,a			;ce9c   ; ... es el byte alto
	ld a,c			;ce9d
	and 0f8h		;ce9e   ; x sin sus tres bits de abajo: la casilla por ocho
	ld c,a			;cea0
	pop af			;cea1
	and 007h		;cea2   ; La linea dentro de la casilla
	or c			;cea4   ; Mas la linea de la casilla
	ld l,a			;cea5
	pop af			;cea6
	and 007h		;cea7   ; El punto dentro del byte
	ret			;cea9
fila_de_abajo_HL:
	push de			;ceaa
	ld de,00100h		;ceab   ; Una fila de casillas son 256 bytes
	add hl,de			;ceae   ; HL, una fila mas abajo
	pop de			;ceaf
	ret			;ceb0

; ----------------------------------------------------------------------
; Escribe A en BC + 1 bytes de la VRAM, desde HL
; ----------------------------------------------------------------------
llena_VRAM:
	ld (otro_byte+1),a		;ceb1   ; El valor se escribe dentro del ld a,0 del bucle
	call escribe_en_HL		;ceb4   ; Direccion, y el primer byte
otro_byte:
	ld a,000h		;ceb7   ; El operando lo ha puesto 0xCEB1
	out (098h),a		;ceb9   ; El VDP avanza solo
	dec bc			;cebb
	ld a,b			;cebc
	or c			;cebd
	jr nz,otro_byte		;cebe   ; Quedan bytes
	ret			;cec0

; ----------------------------------------------------------------------
; Copia BC bytes de la VRAM, de HL a DE
; ----------------------------------------------------------------------
copia_VRAM:
	call direccion_de_lectura		;cec1
	ex (sp),hl			;cec4   ; Un respiro para el VDP
	ex (sp),hl			;cec5
	in a,(098h)		;cec6   ; El byte de origen
	call direccion_de_escritura		;cec8   ; A la direccion de destino
	ex (sp),hl			;cecb
	ex (sp),hl			;cecc
	out (098h),a		;cecd   ; Al de destino
	inc hl			;cecf   ; Uno mas alla en los dos sitios
	inc de			;ced0
	dec bc			;ced1
	ld a,b			;ced2
	or c			;ced3
	jr nz,copia_VRAM		;ced4   ; Quedan bytes
	ret			;ced6

; ----------------------------------------------------------------------
; Deja HL en el 0xFF numero C a partir de HL: asi se busca en los textos y en las localidades
; ----------------------------------------------------------------------
busca_por_numero:
	ld b,000h		;ced7   ; Los 0xFF que ha visto
mira_byte:
	ld a,(hl)			;ced9
	cp 0ffh		;ceda   ; Principio de texto o de localidad
	jr z,es_un_FF		;cedc
no_es:
	inc hl			;cede
	jr mira_byte		;cedf   ; Sigue buscando
es_un_FF:
	ld a,c			;cee1   ; Es el que se busca
	cp b			;cee2
	ret z			;cee3   ; HL se queda en ese 0xFF
	inc b			;cee4   ; Uno visto
	jr no_es		;cee5
parametro_del_USR:
	nop			;cee7
	ld a,(0f7f8h)		;cee8   ; DAC+2: el BASIC deja ahi el numero entero que se pasa con USR(n)
	ld c,a			;ceeb   ; Con el byte bajo basta: son numeros de 0 a 255
	ret			;ceec
escribe_en_HL:
	push af			;ceed
	ld a,l			;ceee   ; Direccion de la VRAM, byte bajo
	out (099h),a		;ceef   ; La primera mitad de la direccion
	ld a,h			;cef1
	and 03fh		;cef2
	or 040h		;cef4   ; El bit 6: escritura
	out (099h),a		;cef6   ; Y la segunda
	ex (sp),hl			;cef8
	ex (sp),hl			;cef9
	pop af			;cefa
	out (098h),a		;cefb   ; Y el dato
	ret			;cefd
casilla_derecha_HL:
	push de			;cefe
	ld de,00008h		;ceff   ; Ocho bytes por casilla
	add hl,de			;cf02   ; HL, una casilla a la derecha
	pop de			;cf03
	ret			;cf04

; ----------------------------------------------------------------------
; De columna (L) y fila (H) a direccion de la tabla de puntos, en HL y en DE
; ----------------------------------------------------------------------
casilla_a_VRAM:
	sla l		;cf05   ; La columna, por ocho; la fila ya esta en el byte alto
	sla l		;cf07   ; Dos veces mas
	sla l		;cf09
	ld d,h			;cf0b   ; Copia en DE
	ld e,l			;cf0c
	ret			;cf0d

; ----------------------------------------------------------------------
; Salta A dibujos desde HL. Lo que ocupa cada uno sale de su ancho y su alto.
; ----------------------------------------------------------------------
salta_dibujos:
	push de			;cf0e
	ld b,a			;cf0f   ; Los que hay que saltar
salta_uno:
	push bc			;cf10   ; El ancho ...
	ld c,(hl)			;cf11   ; C, el ancho; B, el alto
	inc hl			;cf12   ; ... y el alto
	ld b,(hl)			;cf13
	inc hl			;cf14
	push bc			;cf15   ; El tamano, que hace falta dos veces
	call alto_en_casillas		;cf16   ; El alto en casillas ...
	call suma_ancho_por_alto		;cf19   ; ... por el ancho: los colores
	pop bc			;cf1c
	call suma_ancho_por_alto		;cf1d   ; Y el alto en puntos por el ancho: los puntos
	pop bc			;cf20
	djnz salta_uno		;cf21   ; Quedan por saltar
	pop de			;cf23
	ret			;cf24
suma_ancho_por_alto:
	push hl			;cf25
	ld h,000h		;cf26
	ld d,h			;cf28   ; El alto y el ancho, a dieciseis bits
	ld l,b			;cf29   ; HL = alto
	ld e,c			;cf2a   ; DE = ancho
	call multiplica		;cf2b   ; Los bytes que ocupa
	pop bc			;cf2e
	add hl,bc			;cf2f   ; Mas adelante en los dibujos
	ret			;cf30

; ----------------------------------------------------------------------
; HL = HL x DE. Si se pasa de 65535 sale con el acarreo puesto.
; ----------------------------------------------------------------------
multiplica:
	push bc			;cf31
	ld b,010h		;cf32   ; Los dieciseis bits
	ld a,h			;cf34   ; El primer factor, en A y C
	ld c,l			;cf35
	ld hl,00000h		;cf36   ; El resultado
un_bit:
	add hl,hl			;cf39   ; Lo acumulado, al doble
	jr c,fin_del_producto		;cf3a   ; No cabe: vuelve con el acarreo puesto
	rl c		;cf3c   ; El bit siguiente, de los de arriba a los de abajo ...
	rla			;cf3e
	jr nc,bit_siguiente		;cf3f   ; ... no suma
	add hl,de			;cf41   ; ... o suma DE
	jr c,fin_del_producto		;cf42   ; No cabe
bit_siguiente:
	djnz un_bit		;cf44   ; Los dieciseis bits del primer factor
fin_del_producto:
	pop bc			;cf46
	ret			;cf47

; ----------------------------------------------------------------------
; Prepara el VDP para escribir en DE. No toca nada mas.
; ----------------------------------------------------------------------
direccion_de_escritura:
	ex de,hl			;cf48
	push af			;cf49
	ld a,l			;cf4a
	out (099h),a		;cf4b   ; La primera mitad de la direccion
	ld a,h			;cf4d
	and 03fh		;cf4e
	or 040h		;cf50   ; El bit 6: escritura
	out (099h),a		;cf52   ; Y la segunda
	pop af			;cf54
	ex de,hl			;cf55   ; HL y DE, como estaban
	ret			;cf56
casilla_derecha:
	push hl			;cf57
	ld hl,00008h		;cf58   ; Ocho bytes por casilla
	add hl,de			;cf5b   ; Una casilla a la derecha
	ex de,hl			;cf5c
	pop hl			;cf5d
	ret			;cf5e

; ----------------------------------------------------------------------
; DE pasa a la linea de debajo: la siguiente de la casilla o la primera de la de abajo
; ----------------------------------------------------------------------
linea_de_abajo:
	ld a,e			;cf5f
	and 007h		;cf60   ; La linea dentro de la casilla
	cp 007h		;cf62   ; La ultima
	jr nz,misma_casilla		;cf64   ; No: basta con sumar uno
	push hl			;cf66
	ld hl,000f9h		;cf67   ; 249 bytes: siete atras y una fila adelante
	add hl,de			;cf6a   ; La primera linea de la casilla de debajo
	ex de,hl			;cf6b
	pop hl			;cf6c
	ret			;cf6d
misma_casilla:
	inc de			;cf6e   ; La linea siguiente
	ret			;cf6f

; ----------------------------------------------------------------------
; De columna (C) y fila (B) a direccion de la tabla de colores, en DE
; ----------------------------------------------------------------------
casilla_a_color:
	sla c		;cf70   ; La columna, por ocho
	sla c		;cf72
	sla c		;cf74
	ld e,c			;cf76
	set 5,b		;cf77   ; 0x2000, la tabla de colores
	ld d,b			;cf79   ; Fila en el byte alto
	ret			;cf7a
alto_en_casillas:
	sra b		;cf7b   ; De puntos a casillas: entre ocho
	sra b		;cf7d   ; Dos veces mas
	sra b		;cf7f
	ret			;cf81

; ----------------------------------------------------------------------
; Convierte un atributo del Spectrum (A) en un color del MSX y pinta con el las ocho lineas de la casilla DE.
; ----------------------------------------------------------------------
convierte_y_pinta_color:
	push af			;cf82
	bit 6,a		;cf83   ; El brillo
	jr z,tinta_sin_brillo		;cf85   ; Sin brillo, la primera mitad
	set 3,a		;cf87   ; Con brillo, la segunda mitad de la tabla: de 8 a 15
	and 00fh		;cf89   ; Tinta y brillo: de 8 a 15
	jr busca_tinta		;cf8b
tinta_sin_brillo:
	and 007h		;cf8d   ; Los tres bits de la tinta
busca_tinta:
	ld ix,0cfdfh		;cf8f   ; Los colores del Spectrum en el MSX
	ld (0cf98h),a		;cf93   ; El indice se escribe dentro del ld a,(ix+0) que viene
	ld a,(ix+000h)		;cf96   ; El 0 lo acaba de cambiar 0xCF93
	sla a		;cf99   ; La tinta va en la mitad alta
	sla a		;cf9b   ; Hasta los bits 4 a 7
	sla a		;cf9d
	sla a		;cf9f
	ld (0cfd6h),a		;cfa1   ; A medio hacer
	pop af			;cfa4   ; El atributo otra vez, para el papel
	bit 6,a		;cfa5
	jr z,papel_sin_brillo		;cfa7   ; El papel sin brillo
	set 6,a		;cfa9   ; No cambia nada: ya se sabe que el bit 6 esta puesto
	and 078h		;cfab   ; Papel y brillo juntos
	jr busca_papel		;cfad
papel_sin_brillo:
	and 038h		;cfaf   ; Solo el papel
busca_papel:
	srl a		;cfb1   ; Tres a la derecha: al sitio de un indice
	srl a		;cfb3
	srl a		;cfb5
	ld (0cfbch),a		;cfb7   ; El mismo truco: el indice, dentro de la instruccion
	ld a,(ix+000h)		;cfba   ; El papel, en la mitad baja
	push bc			;cfbd
	ld c,a			;cfbe   ; El color del papel
	ld a,(0cfd6h)		;cfbf   ; La tinta, ya en su sitio
	or c			;cfc2   ; Tinta y papel juntos
	pop bc			;cfc3
	ld (0cfd6h),a		;cfc4   ; El color, terminado

; ----------------------------------------------------------------------
; Pinta las ocho lineas de la casilla DE con el color de 0xCFD6. La rutina de las localidades (0xD3B4) cambia por un RET la
; primera instruccion cuando solo quiere convertir el color.
; ----------------------------------------------------------------------
pinta_color:
	call direccion_de_escritura		;cfc7
	ld a,(0cfd6h)		;cfca   ; El color del MSX
	push bc			;cfcd
	ld b,008h		;cfce   ; Ocho lineas
ocho_veces:
	out (098h),a		;cfd0
	djnz ocho_veces		;cfd2   ; El VDP avanza solo
	pop bc			;cfd4
	ret			;cfd5

; ----------------------------------------------------------------------
; DATOS color_a_medias: El color que se esta convirtiendo: tinta en la mitad
;   alta, papel en la baja
;   0xcfd6..0xcfd7  (1 bytes)
DATA_color_a_medias:
	defb 000h	; cfd6

; ======================================================================
; CODIGO 0xcfd7..0xcfdf  (8 bytes)
; ======================================================================


fila_de_abajo:
	push hl			;cfd7
	ld hl,00100h		;cfd8   ; Una fila de casillas son 256 bytes
	add hl,de			;cfdb   ; Una fila mas abajo
	ex de,hl			;cfdc
	pop hl			;cfdd
	ret			;cfde

; ----------------------------------------------------------------------
; DATOS colores_del_Spectrum: Los dieciseis colores del Spectrum en el MSX.
;   Sin brillo: 1, 4, 6, 13, 12, 5, 10, 14. Con brillo: 1, 7, 8, 9, 3, 5, 11,
;   15
;   0xcfdf..0xcfef  (16 bytes)
DATA_colores_del_Spectrum:
	defb 001h,004h,006h,00dh,00ch,005h,00ah,00eh	; cfdf  ........
	defb 001h,007h,008h,009h,003h,005h,00bh,00fh	; cfe7  ........

; ----------------------------------------------------------------------
; DATOS sitios_de_los_iconos: Columna y fila de los catorce iconos, por su
;   numero: oeste, norte, sur, este, mirar, cassette y terminar; coger,
;   consultar, usar, situacion, entrar, salir y voz. Un 0 cierra la lista
;   0xcfef..0xd00c  (29 bytes)
DATA_sitios_de_los_iconos:
	defb 006h,010h,009h,010h,00ch,010h,00fh,010h,013h,010h,017h,010h,01bh,010h	; cfef  ..............
	defb 006h,014h,009h,014h,00ch,014h,010h,014h,014h,014h,018h,014h,01ch,014h	; cffd  ..............
	defb 000h	; d00b

; ----------------------------------------------------------------------
; DATOS sitios_del_menu: Las dos opciones del menu de la izquierda: columna 1,
;   filas 16 y 20, y un 0
;   0xd00c..0xd011  (5 bytes)
DATA_sitios_del_menu:
	defb 001h,010h	; d00c
	defb 001h,014h	; d00e
	defb 000h	; d010

; ----------------------------------------------------------------------
; DATOS sitios_de_los_objetos: Columna y fila de las seis casillas de lo que
;   se lleva, y un 0
;   0xd011..0xd01e  (13 bytes)
DATA_sitios_de_los_objetos:
	defb 001h,001h	; d011
	defb 004h,001h	; d013
	defb 001h,004h	; d015
	defb 004h,004h	; d017
	defb 004h,007h	; d019
	defb 001h,008h	; d01b
	defb 000h	; d01d

; ----------------------------------------------------------------------
; DATOS sitios_de_lo_que_se_lleva: Se rehace en 0xD300 con tantas casillas de
;   la lista anterior como objetos se lleven, y ceros. En la cinta van restos
;   de otra cosa
;   0xd01e..0xd02b  (13 bytes)
DATA_sitios_de_lo_que_se_lleva:
	defb 006h,05ah,04ch,038h,0c0h,057h,071h,00eh,0f3h,00dh,021h,017h,0c6h	; d01e  .ZL8.Wq...!..

; ----------------------------------------------------------------------
; DATOS colores_del_pasillo: Dos juegos de cuatro atributos del Spectrum para
;   repintar los pasillos: las paredes de los lados, el centro, uno que no se
;   lee y la puerta del fondo. El primero, magenta, rojo y amarillo; el
;   segundo, rojo, magenta y azul
;   0xd02b..0xd033  (8 bytes)
DATA_colores_del_pasillo:
	defb 003h,002h,003h,006h	; d02b
	defb 002h,003h,002h,001h	; d02f

; ----------------------------------------------------------------------
; DATOS limites_de_la_flecha: Hasta donde llega la flecha (columna y fila
;   minimas, columna y fila maximas) en los iconos, en el menu y en lo que se
;   lleva
;   0xd033..0xd03f  (12 bytes)
DATA_limites_de_la_flecha:
	defb 006h,010h,01eh,016h	; d033
	defb 001h,010h,003h,016h	; d037
	defb 001h,001h,006h,00ah	; d03b

; ----------------------------------------------------------------------
; DATOS musica_sobrante: Restos de un reproductor de musica por el altavoz:
;   punteros a 0x174E-0x1906 (src/datos.asm), una tabla de notas (de doce en
;   doce, cada octava la mitad que la anterior) y otra de valores que van
;   subiendo. Ninguna rutina los lee
;   0xd03f..0xd0a9  (106 bytes)
DATA_musica_sobrante:
	defw 0174eh,0174fh,017ebh,017ech	; d03f
	defb 0e7h	; d047
	defw 01888h,01889h,01905h,01906h	; d048
	defb 0e7h	; d050
	defb 0ffh,0f0h,0e3h,0d7h,0cbh,0c0h,0b4h,0abh,0a1h,097h,090h,088h	; d051  ............
	defb 080h,079h,072h,06ch,066h,060h,05bh,056h,051h,04ch,048h,044h	; d05d  .yrlf`[VQLHD
	defb 040h,03dh,039h,036h,033h,030h,02dh,02bh,028h,026h,024h,022h	; d069  @=9630-+(&$"
	defb 020h,01eh,01ch,01bh,019h,018h,017h,015h,014h,013h,012h,011h	; d075   ...........
	defb 010h,00fh,00eh,00dh,00ch,00bh,001h,001h,001h,001h,002h,002h	; d081  ............
	defb 00bh,00eh,00eh,00eh,00fh,00fh,00fh,010h,010h,011h,011h,012h	; d08d  ............
	defb 012h,013h,013h,014h,014h,015h,015h,015h,016h,016h,016h,016h	; d099  ............
	defb 017h,017h,018h,018h	; d0a5

; ----------------------------------------------------------------------
; DATOS lista_de_sitios: Que lista de sitios esta usando la flecha
;   0xd0a9..0xd0ab  (2 bytes)
DATA_lista_de_sitios:
	defw 0cfefh	; d0a9  -> DATA_sitios_de_los_iconos

; ----------------------------------------------------------------------
; DATOS sin_uso: Dos bytes que nadie lee
;   0xd0ab..0xd0ad  (2 bytes)
DATA_sin_uso:
	defb 09eh,019h	; d0ab

; ----------------------------------------------------------------------
; DATOS flecha: Columna y fila de la flecha
;   0xd0ad..0xd0af  (2 bytes)
DATA_flecha:
	defb 00ah,011h	; d0ad

; ----------------------------------------------------------------------
; DATOS flecha_guardada: Donde estaba la flecha antes de abrir un menu
;   0xd0af..0xd0b1  (2 bytes)
DATA_flecha_guardada:
	defb 000h,000h	; d0af

; ----------------------------------------------------------------------
; DATOS posicion_del_texto: x, y en puntos de la proxima letra
;   0xd0b1..0xd0b3  (2 bytes)
DATA_posicion_del_texto:
	defb 000h,068h	; d0b1

; ----------------------------------------------------------------------
; DATOS sin_uso_2: Un byte que nadie lee
;   0xd0b3..0xd0b4  (1 bytes)
DATA_sin_uso_2:
	defb 0f0h	; d0b3

; ======================================================================
; CODIGO 0xd0b4..0xd51a  (1126 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; USR0(&HD0B4), linea 155: mueve la flecha hasta que se elige un icono. Deja en 0xCB04 el icono (1 a 14) y en 0xCB05 lo que
; se haya elegido detras.
; ----------------------------------------------------------------------
elige_icono:
	di			;d0b4
	ld hl,00000h		;d0b5   ; Nada elegido todavia
	ld (0cb04h),hl		;d0b8   ; Los dos bytes: 0xCB04 y 0xCB05
	ld hl,0cfefh		;d0bb   ; Los catorce iconos
	ld (0d0a9h),hl		;d0be   ; Sera la lista en la que se busca
	call pone_flecha		;d0c1   ; La pone en pantalla
espera_eleccion:
	xor a			;d0c4   ; El primer juego de limites
	call mueve_flecha		;d0c5   ; Una casilla cada vez
	ld a,e			;d0c8   ; El icono de debajo de la flecha
	and a			;d0c9   ; Ni disparo ni sitio dan 0: solo vale con los dos
	jr z,espera_eleccion		;d0ca   ; Ha disparado en un hueco: a seguir
	ld (0cb04h),a		;d0cc   ; El BASIC lo lee en 0xCB04 (linea 155)
	call quita_flecha		;d0cf   ; Quita la flecha
	cp 005h		;d0d2   ; Mirar: una pulsacion o dos
	jp z,mira_una_o_dos_veces		;d0d4
	cp 006h		;d0d7   ; Cassette: donde, y si cargar o guardar
	jp z,menu_del_cassette		;d0d9
	cp 007h		;d0dc   ; Terminar: pide confirmacion
	jp z,menu_de_terminar		;d0de
	cp 00ah		;d0e1   ; Usar: que objeto
	jp z,elige_objeto		;d0e3
	ret			;d0e6   ; Los demas iconos no preguntan nada mas

; ----------------------------------------------------------------------
; Mueve la flecha una casilla, o ve que se dispara, dentro de los limites numero A. Vuelve con el bit 4 de A puesto si se ha
; disparado, y en E el numero del sitio que hay debajo (0, ninguno).
; ----------------------------------------------------------------------
mueve_flecha:
	add a,a			;d0e7   ; Cuatro bytes por juego de limites
	add a,a			;d0e8
	ld e,a			;d0e9
	ld d,000h		;d0ea
	ld hl,0d033h		;d0ec   ; Los tres juegos de limites
	add hl,de			;d0ef   ; E, columna minima ...
	ld e,(hl)			;d0f0
	inc hl			;d0f1   ; ... y D, fila minima
	ld d,(hl)			;d0f2
	inc hl			;d0f3   ; C, columna maxima ...
	ld c,(hl)			;d0f4
	inc hl			;d0f5   ; ... y B, fila maxima
	ld b,(hl)			;d0f6
lee_mando:
	ld hl,(0d0adh)		;d0f7   ; Donde esta la flecha
	ld a,(0cb08h)		;d0fa   ; 1, joystick; 0, teclado
	and a			;d0fd   ; Que mando se eligio al principio
	jr z,lee_teclado		;d0fe
	call lee_joystick		;d100   ; El joystick, con los mismos bits que salen del teclado
	jr mando_leido		;d103   ; Con los bits en A
lee_teclado:
	exx			;d105   ; Los registros de reserva: E, D, C y B son los limites
	xor a			;d106   ; Todo suelto
	ld bc,0f8aah		;d107   ; Fila 8 del teclado: los cursores y la barra
	out (c),b		;d10a   ; 0xAA: el 8 de abajo es la fila
	dec c			;d10c   ; 0xA9: lo que marca la fila
	in e,(c)		;d10d   ; Una tecla apretada se lee como un 0
	bit 4,e		;d10f   ; Izquierda: bit 1
	jr nz,mira_derecha		;d111
	set 1,a		;d113   ; Izquierda
mira_derecha:
	bit 7,e		;d115   ; Derecha: bit 0
	jr nz,mira_abajo		;d117
	set 0,a		;d119   ; Derecha
mira_abajo:
	bit 6,e		;d11b   ; Abajo: bit 2
	jr nz,mira_arriba		;d11d
	set 2,a		;d11f   ; Abajo
mira_arriba:
	bit 5,e		;d121   ; Arriba: bit 3
	jr nz,mira_barra		;d123
	set 3,a		;d125   ; Arriba
mira_barra:
	bit 0,e		;d127   ; La barra: bit 4
	jr nz,teclas_leidas		;d129
	set 4,a		;d12b   ; Disparo
teclas_leidas:
	exx			;d12d
mando_leido:
	and a			;d12e
	jr z,lee_mando		;d12f   ; Nada: a leer otra vez
	bit 4,a		;d131   ; Disparo
	jr z,a_la_izquierda		;d133   ; Sin disparo: a mover
	ex af,af'			;d135   ; A salvo, que se usa A para otra cosa
	push hl			;d136   ; La posicion no cambia
	call quita_flecha		;d137   ; Quita la flecha y la vuelve a poner ...
	call pone_flecha		;d13a   ; ... porque asi queda en E el sitio de debajo
	pop hl			;d13d
suelta_el_disparo:
	call mira_disparo		;d13e   ; Hasta que suelte
	jr nz,suelta_el_disparo		;d141   ; Sigue apretado
	ex af,af'			;d143   ; A, otra vez con el bit 4: el que llama lo mira
	ret			;d144
a_la_izquierda:
	bit 1,a		;d145
	jr z,a_la_derecha		;d147   ; No es izquierda
	ex af,af'			;d149
	ld a,e			;d14a   ; Si no esta en el tope
	cp l			;d14b
	jr nc,no_mas_izquierda		;d14c   ; Ya esta en la primera columna
	dec l			;d14e   ; Una columna a la izquierda
no_mas_izquierda:
	ex af,af'			;d14f
a_la_derecha:
	bit 0,a		;d150
	jr z,hacia_abajo		;d152   ; No es derecha
	ex af,af'			;d154
	ld a,l			;d155   ; Si no esta en el tope
	cp c			;d156
	jr nc,no_mas_derecha		;d157   ; Ya esta en la ultima columna
	inc l			;d159   ; Una columna a la derecha
no_mas_derecha:
	ex af,af'			;d15a
hacia_abajo:
	bit 2,a		;d15b
	jr z,hacia_arriba		;d15d   ; No es abajo
	ex af,af'			;d15f
	ld a,h			;d160   ; Si no esta en el tope
	cp b			;d161
	jr nc,no_mas_abajo		;d162   ; Ya esta en la ultima fila
	inc h			;d164   ; Una fila abajo
no_mas_abajo:
	ex af,af'			;d165
hacia_arriba:
	bit 3,a		;d166
	jr z,mueve_y_espera		;d168   ; No es arriba
	ex af,af'			;d16a
	ld a,d			;d16b   ; Si no esta en el tope
	cp h			;d16c
	jr nc,no_mas_arriba		;d16d   ; Ya esta en la primera fila
	dec h			;d16f   ; Una fila arriba
no_mas_arriba:
	ex af,af'			;d170
mueve_y_espera:
	ld (0d0adh),hl		;d171   ; La posicion nueva
	ex af,af'			;d174
	push hl			;d175
	call quita_flecha		;d176   ; Quita la flecha de la vieja ...
	call pone_flecha		;d179   ; ... y la pone en la nueva
	pop hl			;d17c
	ex af,af'			;d17d   ; Vuelve el mando a A
	ld e,0c8h		;d17e   ; 56 vueltas de 256: la velocidad de la flecha
	ld b,000h		;d180
espera_un_poco:
	djnz espera_un_poco		;d182   ; 256 vueltas
	inc e			;d184
	jr nz,espera_un_poco		;d185   ; Quedan tandas
	ret			;d187   ; Vuelve sin el bit 4: el que llama repite

; ----------------------------------------------------------------------
; Pone la flecha en 0xD0AD. Si cae sobre un sitio de la lista (3 x 3 casillas), pasa su fondo de negro a azul. Guarda en 0xCB5D
; donde ha tocado los colores, y en 0xCB5F la direccion y los ocho bytes que tapa. Vuelve con E = numero del sitio, o 0.
; ----------------------------------------------------------------------
pone_flecha:
	ld hl,(0d0adh)		;d188   ; Donde esta la flecha
	ld ix,(0d0a9h)		;d18b   ; La lista de sitios
	ld de,00000h		;d18f   ; Cuenta los sitios
	ld (0cb5dh),de		;d192   ; Todavia no ha tocado colores
	push hl			;d196
un_sitio:
	inc e			;d197   ; El numero de este sitio
	ld a,(ix+000h)		;d198   ; Su columna
	and a			;d19b   ; El 0 del final: no hay nada debajo
	jr z,sin_sitio		;d19c
	ld c,a			;d19e
	inc ix		;d19f
	ld a,(ix+000h)		;d1a1   ; Su fila
	inc ix		;d1a4
	ld b,a			;d1a6
	ld a,c			;d1a7
	add a,002h		;d1a8   ; La flecha esta en la columna del sitio o en las dos de su derecha
	sub l			;d1aa
	jr c,un_sitio		;d1ab   ; Mas a la izquierda que la flecha
	cp 003h		;d1ad
	jr nc,un_sitio		;d1af   ; La flecha queda mas a la derecha
	ld a,b			;d1b1
	add a,002h		;d1b2   ; Y en su fila o en las dos de debajo
	sub h			;d1b4
	jr c,un_sitio		;d1b5   ; La flecha queda por encima
	cp 003h		;d1b7
	jr nc,un_sitio		;d1b9   ; La flecha queda por debajo
	push de			;d1bb
	call casilla_a_color		;d1bc   ; La direccion de sus colores
	ld (0cb5dh),de		;d1bf   ; Apuntada para devolverlos
	ld b,003h		;d1c3   ; Tres filas ...
fila_marcada:
	push bc			;d1c5
	push de			;d1c6
	ld b,003h		;d1c7   ; ... de tres casillas
casilla_marcada:
	ex de,hl			;d1c9
	call direccion_de_lectura		;d1ca   ; El color de su primera linea
	ex (sp),hl			;d1cd
	ex (sp),hl			;d1ce
	in a,(098h)		;d1cf   ; El color
	ex de,hl			;d1d1
	push bc			;d1d2
	ld c,a			;d1d3
	and 00fh		;d1d4   ; El fondo
	cp 001h		;d1d6   ; Si es negro ...
	jr nz,color_de_la_marca		;d1d8   ; Tiene otro fondo: se deja
	ld a,c			;d1da
	and 0f0h		;d1db   ; La tinta no se toca
	set 2,a		;d1dd   ; ... pasa a azul oscuro (4)
	ld c,a			;d1df
color_de_la_marca:
	ld a,c			;d1e0
	pop bc			;d1e1
	call llena_casilla		;d1e2   ; Las ocho lineas de la casilla
	call casilla_derecha		;d1e5   ; La casilla de la derecha
	djnz casilla_marcada		;d1e8
	pop de			;d1ea
	pop bc			;d1eb
	call fila_de_abajo		;d1ec   ; La fila de debajo
	djnz fila_marcada		;d1ef
	pop de			;d1f1   ; E, el numero del sitio
	jr pinta_la_flecha		;d1f2
sin_sitio:
	ld e,000h		;d1f4   ; La flecha no esta en ningun sitio
pinta_la_flecha:
	pop hl			;d1f6
	ld ix,0cb5fh		;d1f7   ; Donde se guarda lo que tapa
	ld d,000h		;d1fb
	push de			;d1fd
	call casilla_a_VRAM		;d1fe   ; La casilla de la flecha
	ld hl,04cf0h		;d201   ; Ocho parejas: lo que se deja y lo que se pone
	ld (ix+000h),e		;d204   ; La direccion
	inc ix		;d207
	ld (ix+000h),d		;d209   ; Byte alto
	inc ix		;d20c
	ld b,008h		;d20e   ; Ocho lineas
linea_de_flecha:
	ex de,hl			;d210
	call direccion_de_lectura		;d211   ; Lo que hay ...
	ex (sp),hl			;d214
	ex (sp),hl			;d215
	in a,(098h)		;d216   ; Los ocho puntos que hay debajo
	ex de,hl			;d218
	ld (ix+000h),a		;d219   ; ... se guarda ...
	and (hl)			;d21c   ; ... se recorta el hueco ...
	inc hl			;d21d
	or (hl)			;d21e   ; ... y se pone la flecha
	call direccion_de_escritura		;d21f   ; Y se escribe donde estaba
	ex (sp),hl			;d222
	ex (sp),hl			;d223
	out (098h),a		;d224   ; La linea de la flecha
	inc hl			;d226
	inc ix		;d227
	inc de			;d229   ; La linea siguiente
	djnz linea_de_flecha		;d22a   ; Quedan lineas
	pop de			;d22c
	ret			;d22d

; ----------------------------------------------------------------------
; Quita la flecha: devuelve los colores del sitio que marcaba y los ocho bytes que tapaba
; ----------------------------------------------------------------------
quita_flecha:
	push af			;d22e
	push hl			;d22f
	push de			;d230
	push bc			;d231
	ld hl,0cb5dh		;d232   ; Los colores que toco
	ld e,(hl)			;d235   ; DE, la direccion de los colores
	inc hl			;d236
	ld d,(hl)			;d237
	inc hl			;d238
	ld a,d			;d239   ; Ninguno
	or e			;d23a
	jr z,devuelve_lo_tapado		;d23b   ; La flecha no marcaba nada
	ld b,003h		;d23d   ; Tres filas ...
fila_sin_marca:
	push bc			;d23f
	push de			;d240
	ld b,003h		;d241   ; ... de tres casillas
casilla_sin_marca:
	ex de,hl			;d243
	call direccion_de_lectura		;d244   ; El color de su primera linea
	ex (sp),hl			;d247
	ex (sp),hl			;d248
	in a,(098h)		;d249   ; El color
	ex de,hl			;d24b
	push bc			;d24c
	ld c,a			;d24d
	and 00fh		;d24e   ; El fondo, si es azul oscuro ...
	cp 004h		;d250
	jr nz,color_sin_marca		;d252   ; Tiene otro fondo: se deja
	ld a,c			;d254
	and 0f0h		;d255   ; La tinta no se toca
	set 0,a		;d257   ; ... vuelve a negro
	ld c,a			;d259
color_sin_marca:
	ld a,c			;d25a
	pop bc			;d25b
	call llena_casilla		;d25c   ; Las ocho lineas
	call casilla_derecha		;d25f
	djnz casilla_sin_marca		;d262
	pop de			;d264
	pop bc			;d265
	call fila_de_abajo		;d266
	djnz fila_sin_marca		;d269
devuelve_lo_tapado:
	ld e,(hl)			;d26b   ; La direccion que tapaba
	inc hl			;d26c
	ld d,(hl)			;d26d   ; DE, la direccion en la tabla de puntos
	inc hl			;d26e
	ld b,008h		;d26f   ; Sus ocho lineas
linea_devuelta:
	ld a,(hl)			;d271   ; Lo que habia
	call direccion_de_escritura		;d272
	ex (sp),hl			;d275
	ex (sp),hl			;d276
	out (098h),a		;d277   ; De vuelta a la pantalla
	inc hl			;d279
	inc de			;d27a   ; La linea siguiente
	djnz linea_devuelta		;d27b   ; Quedan lineas
	pop bc			;d27d
	pop de			;d27e
	pop hl			;d27f
	pop af			;d280
	ret			;d281

; ----------------------------------------------------------------------
; El disparo: distinto de cero si esta apretado
; ----------------------------------------------------------------------
mira_disparo:
	ld a,(0cb08h)		;d282   ; Joystick o teclado
	and a			;d285
	jr nz,disparo_del_joystick		;d286   ; Con joystick
	ld a,0f8h		;d288   ; Fila 8 del teclado
	out (0aah),a		;d28a   ; Que fila se lee
	in a,(0a9h)		;d28c   ; Las ocho teclas, a 0 las apretadas
	cpl			;d28e   ; A 1 las apretadas
	bit 0,a		;d28f   ; La barra
	ret nz			;d291
	ret			;d292
disparo_del_joystick:
	call lee_joystick		;d293   ; El bit 4 es el boton
	bit 4,a		;d296   ; El primer boton
	ret			;d298

; ----------------------------------------------------------------------
; Mirar. mueve_flecha ha vuelto con el disparo ya suelto: si se aprieta otra vez antes de 8192 vueltas, 0xCB05 se queda en 0 (el
; BASIC dice que hay en el suelo); si no, un 1 (lo ensenia de cerca).
; ----------------------------------------------------------------------
mira_una_o_dos_veces:
	ld hl,02000h		;d299   ; Lo que espera
espera_el_segundo:
	call mira_disparo		;d29c
	ret nz			;d29f   ; Segunda pulsacion: vuelve con el 0
	dec hl			;d2a0
	ld a,h			;d2a1
	or l			;d2a2
	jr nz,espera_el_segundo		;d2a3   ; Sigue esperando
	ld a,001h		;d2a5   ; Una sola
	ld (0cb05h),a		;d2a7   ; Para el BASIC
	ret			;d2aa

; ----------------------------------------------------------------------
; Cassette: primero, disco o cinta (se queda en 0xCB06); luego, cargar o guardar (0xCB05)
; ----------------------------------------------------------------------
menu_del_cassette:
	ld a,002h		;d2ab   ; Los dibujos 36 y 37: DISCO y CINTA
	call pinta_opciones		;d2ad   ; Las pinta a la izquierda
	call elige_opcion		;d2b0   ; Lo elegido queda en 0xCB05 ...
	ld a,(0cb05h)		;d2b3   ; Disco o cinta
	ld (0cb06h),a		;d2b6   ; ... y se guarda aqui: el segundo menu lo pisa
	and a			;d2b9
	ret z			;d2ba   ; Se ha arrepentido
	xor a			;d2bb   ; El menu 0
	call pinta_opciones		;d2bc   ; Los dibujos 32 y 33: LOAD y SAVE
	jr elige_opcion		;d2bf   ; Vuelve con LOAD o SAVE en 0xCB05
menu_de_terminar:
	ld a,001h		;d2c1   ; Los dibujos 34 y 35: ABORT y VOLVER
	call pinta_opciones		;d2c3   ; ABORT y VOLVER
	call escena_a_negro		;d2c6   ; Borra la escena ...
	ld hl,00311h		;d2c9   ; ... y pinta en medio (columna 17, fila 3) ...
	ld c,09ah		;d2cc   ; ... el icono de terminar (26) al doble de tamano
	call pinta_dibujo		;d2ce   ; Vuelve por la instruccion siguiente
	jr elige_opcion		;d2d1   ; Salta a la instruccion siguiente

; ----------------------------------------------------------------------
; Las dos opciones de la izquierda: vuelve con la elegida (1, 2 o 0) en 0xCB05
; ----------------------------------------------------------------------
elige_opcion:
	di			;d2d3
	ld hl,0d00ch		;d2d4   ; Sus dos sitios
	ld (0d0a9h),hl		;d2d7   ; La flecha busca solo entre esos dos
	call guarda_flecha		;d2da   ; Donde estaba la flecha
	ld hl,01302h		;d2dd   ; Empieza en la columna 2, fila 19
	ld (0d0adh),hl		;d2e0   ; Dentro del recuadro de las opciones
	call pone_flecha		;d2e3   ; La pinta alli
espera_opcion:
	ld a,001h		;d2e6   ; El segundo juego de limites
	call mueve_flecha		;d2e8
	bit 4,a		;d2eb   ; Hasta que dispare
	jr z,espera_opcion		;d2ed   ; Solo se ha movido
	ld a,e			;d2ef   ; La opcion
fin_del_menu:
	call quita_flecha		;d2f0   ; Fuera la flecha
	call recupera_flecha		;d2f3   ; Y donde estaba
	ld (0cb05h),a		;d2f6   ; Para el BASIC
	jp borra_opciones		;d2f9   ; Borra el recuadro de las opciones

; ----------------------------------------------------------------------
; Usar: la flecha pasa a lo que se lleva, y queda en 0xCB05 el objeto elegido (1 a 6) o 0
; ----------------------------------------------------------------------
elige_objeto:
	di			;d2fc
	call guarda_flecha		;d2fd   ; Para volver a los iconos al acabar
	ld hl,0d01eh		;d300   ; La lista de sitios, a cero
	ld de,0d01fh		;d303
	ld bc,0000ch		;d306   ; Trece bytes en total
	ld (hl),b			;d309   ; B es 0
	ldir		;d30a
	ld ix,0d011h		;d30c   ; Los seis sitios
	ld hl,0cb51h		;d310   ; Lo que se lleva, acabado en 0
	ld de,0d01eh		;d313
	ld b,000h		;d316   ; Todavia ninguno
un_objeto:
	ld a,(hl)			;d318
	and a			;d319
	jr z,objetos_contados		;d31a   ; El 0 del final
	ld a,(ix+000h)		;d31c   ; Un sitio por objeto: su columna ...
	ld (de),a			;d31f   ; La columna, a la lista nueva
	inc ix		;d320
	inc de			;d322
	ld a,(ix+000h)		;d323   ; ... y su fila
	ld (de),a			;d326   ; Y la fila
	inc ix		;d327
	inc de			;d329
	inc hl			;d32a   ; Cuantos lleva
	inc b			;d32b
	jr un_objeto		;d32c   ; El siguiente
objetos_contados:
	ld a,b			;d32e
	and a			;d32f
	jr z,fin_del_menu		;d330   ; No lleva nada: vuelve con un 0
	ld hl,0d01eh		;d332
	ld (0d0a9h),hl		;d335   ; Entre esas casillas se busca
	ld hl,00703h		;d338   ; La flecha empieza en la columna 3, fila 7
	ld (0d0adh),hl		;d33b
	call pone_flecha		;d33e   ; La pinta alli
espera_objeto:
	ld a,002h		;d341   ; El tercer juego de limites
	call mueve_flecha		;d343
	bit 4,a		;d346
	jr z,espera_objeto		;d348   ; Solo se ha movido
	ld a,e			;d34a
	and a			;d34b
	jr z,fin_del_menu		;d34c   ; Ha disparado en un hueco
	dec e			;d34e   ; El objeto que hay en esa casilla
	ld d,000h		;d34f   ; De 0 en adelante
	ld hl,0cb51h		;d351
	add hl,de			;d354   ; Su sitio en la lista
	ld a,(hl)			;d355
	jr fin_del_menu		;d356   ; Con el objeto en A
guarda_flecha:
	ld hl,(0d0adh)		;d358
	ld (0d0afh),hl		;d35b   ; La guarda
	ret			;d35e
recupera_flecha:
	ld hl,(0d0afh)		;d35f
	ld (0d0adh),hl		;d362   ; La devuelve
	ret			;d365

; ----------------------------------------------------------------------
; USR4: pinta la localidad C, y si es de verdad (0 a 67; de 68 en adelante son personajes y sucesos) deja en 0xCB0A sus salidas
; (norte, sur, oeste y este, un byte cada una) y en 0xCB0E el objeto que hay.
; ----------------------------------------------------------------------
usr4_pinta_localidad:
	call parametro_del_USR		;d366
	ld a,c			;d369   ; El numero de localidad
	cp 044h		;d36a   ; 68 en adelante: solo el dibujo
	jr nc,busca_escena		;d36c
	push bc			;d36e   ; Una para el dibujo y otra para la tabla
	push bc			;d36f
	ld hl,0cb0ah		;d370   ; Las salidas de antes pasan a 0xCB0F
	ld de,0cb0fh		;d373
	ld bc,00005h		;d376   ; Cuatro salidas y un objeto
	ldir		;d379
	pop bc			;d37b
	ld hl,0170ah		;d37c   ; Un byte por localidad: las salidas en los cuatro bits de arriba
	ld e,c			;d37f
	ld d,000h		;d380
	ld b,004h		;d382
	add hl,de			;d384   ; Su byte
	ld c,(hl)			;d385
	ex de,hl			;d386
	ld hl,0cb0ah		;d387   ; Donde las lee el BASIC
una_salida:
	xor a			;d38a
	rl c		;d38b   ; El bit siguiente
	jr nc,apunta_salida		;d38d   ; La salida esta cerrada
	ld a,001h		;d38f   ; La salida esta abierta
apunta_salida:
	ld (hl),a			;d391
	inc hl			;d392
	djnz una_salida		;d393   ; Norte, sur, oeste y este
	ld a,(de)			;d395   ; Y en los tres de abajo, el objeto
	and 007h		;d396   ; El objeto, de 1 a 6, o 0
	ld (hl),a			;d398   ; 0xCB0E
	pop bc			;d399
busca_escena:
	ld hl,04b91h		;d39a   ; La lista de lo que se pinta en cada una
	call busca_por_numero		;d39d   ; Cuenta los 0xFF
	call borra_escena		;d3a0   ; Borra la escena
	inc hl			;d3a3
	bit 7,(hl)		;d3a4   ; Con el bit 7: igual que otra
	jr z,escena_propia		;d3a6   ; Tiene su propia lista
	ld a,(hl)			;d3a8   ; El numero de la otra, y a empezar
	and 07fh		;d3a9
	ld c,a			;d3ab
	jr busca_escena		;d3ac   ; A buscar la otra
escena_propia:
	ld a,(hl)			;d3ae   ; El color de fondo de la escena
	and 07fh		;d3af
	push af			;d3b1
	ld a,0c9h		;d3b2   ; Cambia por un RET el principio de pinta_color ...
	ld (0cfc7h),a		;d3b4   ; Se cambia a si mismo
	pop af			;d3b7
	call convierte_y_pinta_color		;d3b8   ; ... para convertir el atributo sin pintar nada
	ld a,0cdh		;d3bb   ; Y lo deja como estaba
	ld (0cfc7h),a		;d3bd
	ld a,(0cfd6h)		;d3c0   ; El color ya convertido
	call colores_de_la_escena		;d3c3   ; Los colores de toda la escena
	inc hl			;d3c6
una_pieza:
	ld a,(hl)			;d3c7
	cp 0ffh		;d3c8   ; El 0xFF de la localidad siguiente
	ret z			;d3ca   ; No hay mas piezas
	ld e,a			;d3cb   ; Columna ...
	inc hl			;d3cc
	ld d,(hl)			;d3cd   ; ... fila ...
	inc hl			;d3ce
	ld c,(hl)			;d3cf   ; ... y numero de dibujo
	inc hl			;d3d0
	set 7,c		;d3d1   ; Al doble de tamano
	push hl			;d3d3
	ex de,hl			;d3d4
	call pinta_dibujo		;d3d5   ; Lo pinta
	bit 7,(hl)		;d3d8   ; No sirve de nada: el resultado no se mira
	pop hl			;d3da
	ld a,(hl)			;d3db
	cp 0ffh		;d3dc
	jr z,una_pieza		;d3de   ; No hay mas: acaba al repetir el bucle
	bit 7,a		;d3e0   ; Con el bit 7 no es una pieza ...
	jr z,una_pieza		;d3e2   ; Otra pieza
	and 07fh		;d3e4   ; Que cambio
	call cambia_colores		;d3e6   ; ... es una orden para cambiar los colores
	inc hl			;d3e9
	jr una_pieza		;d3ea   ; A por la siguiente

; ----------------------------------------------------------------------
; Cambia los colores de lo que se acaba de pintar: 1 y 2, los pasillos de los dos colores; 3, amanecer (negro sobre azul); 4, de
; noche o de dia (cian sobre blanco)
; ----------------------------------------------------------------------
cambia_colores:
	push hl			;d3ec
	push de			;d3ed
	push bc			;d3ee
	cp 003h		;d3ef   ; 3 en adelante: toda la escena de un color
	jr nc,un_solo_color		;d3f1   ; 3 y 4
	ld hl,0d02bh		;d3f3   ; El pasillo 1 ...
	cp 002h		;d3f6   ; ... o el 2
	jr nz,pasillo		;d3f8   ; El primer juego
	inc hl			;d3fa
	inc hl			;d3fb
	inc hl			;d3fc
	inc hl			;d3fd   ; Cuatro bytes mas alla
pasillo:
	ld de,02148h		;d3fe   ; Los colores de la fila 1, columna 9
	ld b,005h		;d401   ; Cinco veces ...
dos_filas:
	push bc			;d403
	push hl			;d404
	ld b,002h		;d405   ; ... dos filas
fila_de_pasillo:
	push bc			;d407
	push hl			;d408
	push de			;d409
	ld a,(hl)			;d40a   ; Las dos casillas de la izquierda
	call convierte_y_pinta_color		;d40b   ; Un lado
	call casilla_derecha		;d40e
	call pinta_color		;d411   ; El mismo color, sin convertir
	call casilla_derecha		;d414
	inc hl			;d417   ; Las dieciocho de en medio
	ld a,(hl)			;d418   ; El centro
	inc hl			;d419
	ld b,012h		;d41a   ; Dieciocho casillas
casilla_de_en_medio:
	push af			;d41c
	call convierte_y_pinta_color		;d41d
	call casilla_derecha		;d420
	pop af			;d423
	djnz casilla_de_en_medio		;d424   ; Quedan casillas
	ld a,(hl)			;d426   ; Y las dos de la derecha
	call convierte_y_pinta_color		;d427   ; El otro lado
	call casilla_derecha		;d42a
	call pinta_color		;d42d   ; La ultima, sin volver a convertir
	pop de			;d430
	pop hl			;d431
	pop bc			;d432
	call fila_de_abajo		;d433   ; La fila de debajo
	djnz fila_de_pasillo		;d436   ; La segunda fila
	pop hl			;d438
	pop bc			;d439
	djnz dos_filas		;d43a   ; Diez filas en total
	inc hl			;d43c   ; El cuarto color del juego: el tercero no se lee
	inc hl			;d43d
	inc hl			;d43e
	ld de,02378h		;d43f   ; Fila 3, columna 15: la puerta del fondo
	ld a,(hl)			;d442   ; El color de la puerta
	ld b,008h		;d443   ; Ocho filas
	call convierte_y_pinta_color		;d445   ; Lo convierte y pinta la primera casilla
fila_de_la_puerta:
	push bc			;d448
	push de			;d449
	ld a,(0cfd6h)		;d44a   ; Ya convertido
	ld h,d			;d44d
	ld l,e			;d44e
	ld bc,0004fh		;d44f   ; Diez casillas
	call llena_VRAM		;d452   ; Ocho lineas por diez casillas
	pop de			;d455
	pop bc			;d456
	call fila_de_abajo		;d457   ; La fila de debajo
	djnz fila_de_la_puerta		;d45a   ; Quedan filas
	pop bc			;d45c
	pop de			;d45d
	pop hl			;d45e
	ret			;d45f
un_solo_color:
	pop bc			;d460
	pop de			;d461
	pop hl			;d462
	ld a,015h		;d463   ; Negro sobre azul claro
	jr z,pinta_un_solo_color		;d465   ; El Z es de la comparacion de 0xD3EF: era un 3
	ld a,07fh		;d467   ; Cian sobre blanco
pinta_un_solo_color:
	jp colores_de_la_escena		;d469   ; Las 22 x 10 casillas

; ----------------------------------------------------------------------
; Dos instrucciones a las que no llega nadie: recogerian el parametro de un USR para la rutina que sigue
; ----------------------------------------------------------------------
sin_uso_menu_por_USR:
	call parametro_del_USR		;d46c
	ld a,c			;d46f

; ----------------------------------------------------------------------
; Pinta las dos opciones del menu numero A (0 a 2) a la izquierda
; ----------------------------------------------------------------------
pinta_opciones:
	cp 003h		;d470   ; No hay mas menus
	ret nc			;d472
	add a,a			;d473   ; Los dibujos van de dos en dos desde el 32
	add a,020h		;d474   ; 0x20 es el dibujo 32
	ld c,a			;d476
	push bc			;d477
	ld hl,01001h		;d478   ; Columna 1, fila 16
	call pinta_dibujo		;d47b   ; La opcion de arriba
	pop bc			;d47e
	inc c			;d47f   ; El dibujo siguiente
	ld hl,01401h		;d480   ; Columna 1, fila 20
	jp pinta_dibujo		;d483   ; La opcion de abajo

; ----------------------------------------------------------------------
; USR0(&HD486), linea 4020: borra la escena y la deja en negro sobre negro; lo que se pinte despues trae sus colores
; ----------------------------------------------------------------------
escena_a_negro:
	call borra_escena		;d486
	ld a,011h		;d489   ; Tinta y papel negros
	jp colores_de_la_escena		;d48b
borra_escena:
	push de			;d48e
	push bc			;d48f
	ld de,00148h		;d490   ; Fila 1, columna 9
	ld bc,00aafh		;d493   ; Diez filas de 22 casillas
	jr borra_rectangulo		;d496   ; Salta a la instruccion siguiente

; ----------------------------------------------------------------------
; Pone a cero un rectangulo: DE, donde; B filas de C + 1 bytes
; ----------------------------------------------------------------------
borra_rectangulo:
	push bc			;d498
	push de			;d499
	ld b,000h		;d49a
	ex de,hl			;d49c
	xor a			;d49d   ; Puntos apagados
	call llena_VRAM		;d49e   ; Una fila del rectangulo
	ex de,hl			;d4a1
	pop de			;d4a2
	pop bc			;d4a3
	ex de,hl			;d4a4
	call fila_de_abajo_HL		;d4a5   ; Una fila mas abajo
	ex de,hl			;d4a8
	djnz borra_rectangulo		;d4a9   ; Quedan filas
	pop bc			;d4ab
	pop de			;d4ac
	ret			;d4ad

; ----------------------------------------------------------------------
; Pinta del color A (ya del MSX) las 22 x 10 casillas de la escena
; ----------------------------------------------------------------------
colores_de_la_escena:
	push hl			;d4ae
	push de			;d4af
	push bc			;d4b0
	ld de,02148h		;d4b1   ; Fila 1, columna 9, en la tabla de colores
	ld b,00ah		;d4b4   ; Diez filas de casillas
fila_de_la_escena:
	push bc			;d4b6
	push de			;d4b7
	push af			;d4b8
	ld h,d			;d4b9
	ld l,e			;d4ba
	ld bc,000afh		;d4bb   ; 22 casillas
	call llena_VRAM		;d4be   ; Los colores de una fila
	pop af			;d4c1
	pop de			;d4c2
	pop bc			;d4c3
	ex de,hl			;d4c4
	call fila_de_abajo_HL		;d4c5   ; La fila de debajo
	ex de,hl			;d4c8
	djnz fila_de_la_escena		;d4c9   ; Quedan filas
	pop bc			;d4cb
	pop de			;d4cc
	pop hl			;d4cd
	ret			;d4ce
borra_opciones:
	push de			;d4cf
	push bc			;d4d0
	ld de,01008h		;d4d1   ; Fila 16, columna 1: tres casillas por siete filas
	ld bc,00717h		;d4d4
	jr borra_rectangulo		;d4d7   ; Con DE y BC ya guardados

; ----------------------------------------------------------------------
; El joystick, en el puerto 1 o en el 2, con los bits del Kempston del Spectrum: derecha, izquierda, abajo, arriba y disparo.
; Es la misma rutina que lleva Rocky.
; ----------------------------------------------------------------------
lee_joystick:
	push bc			;d4d9
	push hl			;d4da
	push de			;d4db
	ld a,00fh		;d4dc   ; Registro 15 del PSG: que puerto se lee
	out (0a0h),a		;d4de   ; Se pide por 0xA0
	in a,(0a2h)		;d4e0   ; Se lee por 0xA2
	and 0bfh		;d4e2   ; El bit 6 a cero: el 1
	or 00fh		;d4e4   ; Lo demas del registro queda como la BIOS lo quiere
	out (0a1h),a		;d4e6   ; Y se escribe por 0xA1
	ld a,00eh		;d4e8   ; El registro 14: lo que marca
	out (0a0h),a		;d4ea
	in a,(0a2h)		;d4ec   ; Los contactos, a 0 los apretados
	cpl			;d4ee   ; A 1 los apretados
	and 01fh		;d4ef   ; Las cuatro direcciones y el primer boton
	jr nz,pasa_a_Kempston		;d4f1   ; Algo hay
	ld a,00fh		;d4f3   ; Si no, el puerto 2
	out (0a0h),a		;d4f5
	in a,(0a2h)		;d4f7
	and 0bfh		;d4f9
	or 04fh		;d4fb   ; El bit 6 a uno: el 2
	out (0a1h),a		;d4fd
	ld a,00eh		;d4ff
	out (0a0h),a		;d501
	in a,(0a2h)		;d503   ; Los contactos del segundo
	cpl			;d505
	and 01fh		;d506   ; Direcciones y primer boton
pasa_a_Kempston:
	ld c,a			;d508
	and 00fh		;d509   ; Las direcciones ...
	ld l,a			;d50b   ; El indice en la tabla
	ld h,000h		;d50c
	ld de,0d51ah		;d50e   ; ... cambiadas de orden con la tabla
	add hl,de			;d511
	ld a,c			;d512
	and 010h		;d513   ; El boton ya esta en su bit
	or (hl)			;d515   ; Junta el boton y las direcciones
	pop de			;d516
	pop hl			;d517
	pop bc			;d518
	ret			;d519

; ----------------------------------------------------------------------
; DATOS orden_de_las_direcciones: Lo que marca el joystick del MSX (arriba,
;   abajo, izquierda y derecha en los bits 0 a 3) con los bits al reves:
;   arriba pasa al 3 y derecha al 0
;   0xd51a..0xd52a  (16 bytes)
DATA_orden_de_las_direcciones:
	defb 000h,008h,004h,00ch,002h,00ah,006h,00eh	; d51a  ........
	defb 001h,009h,005h,00dh,003h,00bh,007h,00fh	; d522  ........

; ======================================================================
; CODIGO 0xd52a..0xd896  (876 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Las ocho lineas de la casilla DE, con el valor A
; ----------------------------------------------------------------------
llena_casilla:
	push bc			;d52a
	ld b,008h		;d52b
	call direccion_de_escritura		;d52d
linea_de_casilla:
	ex (sp),hl			;d530
	ex (sp),hl			;d531
	out (098h),a		;d532   ; El VDP avanza solo
	djnz linea_de_casilla		;d534   ; Quedan lineas
	pop bc			;d536
	ret			;d537

; ----------------------------------------------------------------------
; USR0(&HD538), linea 2180: la caida al pozo de lodo. Cinco marcos, uno dentro de otro, que aparecen y desaparecen con un pitido
; cada uno, dieciocho veces.
; ----------------------------------------------------------------------
caida_al_pozo:
	push hl			;d538
	push de			;d539
	push bc			;d53a
	push ix		;d53b
	call borra_escena		;d53d   ; La escena, vacia ...
	ld a,0f1h		;d540   ; ... y blanca sobre negra
	call colores_de_la_escena		;d542   ; 0xF1
	ld b,012h		;d545   ; Dieciocho vueltas: par, asi que al final no queda ninguno
una_vuelta:
	push bc			;d547
	ld hl,00109h		;d548   ; El de fuera: columna 9, fila 1 ...
	ld de,00a16h		;d54b   ; ... de 22 x 10 casillas
	ld b,005h		;d54e   ; Cinco marcos
un_marco:
	push bc			;d550
	ld b,d			;d551   ; B, el alto; C, el ancho
	ld c,e			;d552
	push de			;d553
	call marco_al_reves		;d554   ; Le da la vuelta a sus cuatro lados
	push hl			;d557
	ld a,c			;d558   ; El tono sale del ancho y de la columna
	add a,a			;d559
	or l			;d55a   ; El doble del ancho, con la columna mezclada
	ld h,a			;d55b
	ld l,c			;d55c
	ld de,00001h		;d55d   ; Dos ondas
	call pitido		;d560   ; El pitido
	pop hl			;d563
	pop de			;d564   ; Una casilla mas adentro ...
	inc h			;d565   ; Una fila mas abajo ...
	inc l			;d566   ; ... y una columna mas a la derecha
	dec d			;d567   ; ... y dos menos de alto y de ancho
	dec d			;d568   ; Uno por arriba y otro por abajo
	dec e			;d569   ; Uno por la izquierda y otro por la derecha
	dec e			;d56a
	pop bc			;d56b   ; Dos instrucciones que se anulan
	push bc			;d56c
	pop bc			;d56d
	djnz un_marco		;d56e   ; Quedan marcos
	pop bc			;d570
	djnz una_vuelta		;d571   ; Quedan vueltas
	pop ix		;d573
	pop bc			;d575
	pop de			;d576
	pop hl			;d577
	ret			;d578

; ----------------------------------------------------------------------
; Da la vuelta a los puntos de un marco: columna L, fila H, ancho C y alto B en casillas. Hacerlo dos veces lo borra.
; ----------------------------------------------------------------------
marco_al_reves:
	push hl			;d579
	push bc			;d57a
	call alto_en_puntos		;d57b   ; El alto, en puntos ...
	dec b			;d57e   ; ... sin los lados de arriba y de abajo
	dec b			;d57f
	call casilla_a_VRAM		;d580   ; La esquina de arriba a la izquierda
	push de			;d583
	push bc			;d584
	call linea_al_reves		;d585   ; El lado de arriba
	pop bc			;d588
	pop de			;d589
una_linea_de_lados:
	call linea_de_abajo		;d58a   ; La linea de debajo
	ex de,hl			;d58d
	call direccion_de_lectura		;d58e
	ex (sp),hl			;d591
	ex (sp),hl			;d592
	in a,(098h)		;d593   ; Lo que hay
	ex de,hl			;d595
	xor 080h		;d596   ; El punto de mas a la izquierda
	call direccion_de_escritura		;d598
	ex (sp),hl			;d59b
	ex (sp),hl			;d59c
	out (098h),a		;d59d   ; Con el punto cambiado
	push de			;d59f
	ld a,c			;d5a0   ; El otro extremo: el ancho por ocho, menos una casilla
	sla a		;d5a1   ; Ocho bytes por casilla
	sla a		;d5a3
	sla a		;d5a5
	add a,e			;d5a7   ; La misma linea, en la ultima casilla
	sub 008h		;d5a8
	ld e,a			;d5aa
	ex de,hl			;d5ab
	call direccion_de_lectura		;d5ac
	ex (sp),hl			;d5af
	ex (sp),hl			;d5b0
	in a,(098h)		;d5b1   ; Lo que hay
	ex de,hl			;d5b3
	xor 001h		;d5b4   ; El punto de mas a la derecha
	call direccion_de_escritura		;d5b6
	ex (sp),hl			;d5b9
	ex (sp),hl			;d5ba
	out (098h),a		;d5bb   ; Con el punto cambiado
	pop de			;d5bd
	djnz una_linea_de_lados		;d5be   ; Quedan lineas
	call linea_de_abajo		;d5c0   ; La ultima linea
	call linea_al_reves		;d5c3   ; El lado de abajo
	pop bc			;d5c6
	pop hl			;d5c7
	ret			;d5c8
linea_al_reves:
	ld b,c			;d5c9   ; Las casillas de ancho
byte_al_reves:
	ex de,hl			;d5ca
	call direccion_de_lectura		;d5cb
	ex (sp),hl			;d5ce
	ex (sp),hl			;d5cf
	in a,(098h)		;d5d0   ; Lo que hay
	ex de,hl			;d5d2
	xor 0ffh		;d5d3   ; Los ocho puntos
	call direccion_de_escritura		;d5d5
	ex (sp),hl			;d5d8
	ex (sp),hl			;d5d9
	out (098h),a		;d5da   ; Lo contrario
	call casilla_derecha		;d5dc   ; La casilla de la derecha
	djnz byte_al_reves		;d5df   ; Quedan casillas
	ret			;d5e1

; ----------------------------------------------------------------------
; Un pitido por el altavoz de las teclas: HL, el tono; DE + 1, las ondas. Tiene la forma de la rutina BEEPER de la ROM del
; Spectrum: los dos bits bajos del tono se afinan saltandose hasta tres nop con jp (ix). Es la misma que lleva Rocky.
; ----------------------------------------------------------------------
pitido:
	di			;d5e2   ; Una interrupcion ensuciaria el sonido
	ld a,l			;d5e3   ; El tono: L entre cuatro ...
	srl l		;d5e4   ; Entre cuatro
	srl l		;d5e6
	cpl			;d5e8   ; ... y su resto, al reves
	and 003h		;d5e9   ; De 0 a 3
	ld c,a			;d5eb
	ld b,000h		;d5ec
	ld ix,tres_nop		;d5ee   ; El primero de los tres nop
	add ix,bc		;d5f2   ; Se salta los que sobran
	ld a,07ah		;d5f4   ; Altavoz abajo
tres_nop:
	nop			;d5f6   ; Nada: cuatro ciclos cada uno
dos_nop:
	nop			;d5f7
un_nop:
	nop			;d5f8
cuenta_la_espera:
	inc b			;d5f9   ; Los contadores empiezan de uno en uno
	inc c			;d5fa
gasta_C:
	dec c			;d5fb
	jr nz,gasta_C		;d5fc   ; La espera corta
	ld c,03fh		;d5fe   ; Y cuando se acaba, 63 vueltas mas por cada B
	dec b			;d600
	jp nz,gasta_C		;d601   ; La espera larga
	xor 080h		;d604   ; Da la vuelta al altavoz
	out (0aah),a		;d606   ; Arriba o abajo
	ld b,h			;d608   ; El tono otra vez para la media onda siguiente
	ld c,a			;d609
	bit 7,a		;d60a   ; Arriba o abajo
	jr nz,media_onda_de_arriba		;d60c   ; Acaba de subir
	ld a,d			;d60e   ; Al bajar mira si quedan
	or e			;d60f
	jr z,fin_del_pitido		;d610   ; Se acabaron
	ld a,c			;d612
	ld c,l			;d613   ; La cuenta corta otra vez
	dec de			;d614   ; Una onda menos
	jp (ix)		;d615   ; A tres_nop, tantos mas alla como afine el tono
media_onda_de_arriba:
	ld c,l			;d617
	inc c			;d618   ; Una vuelta mas: lo que se tarda en la otra rama
	jp (ix)		;d619   ; Sin mirar si quedan: se mira solo al bajar
fin_del_pitido:
	ret			;d61b

; ----------------------------------------------------------------------
; USR0(&HD61C), lineas 10 y 9111: la pantalla del juego. La borra, reparte los objetos, y pinta los marcos y los catorce iconos.
; ----------------------------------------------------------------------
prepara_pantalla:
	call borra_puntos		;d61c   ; Todo apagado
	call borra_colores		;d61f   ; Blanco sobre negro, y el texto en amarillo
	call reparte_objetos		;d622   ; Los objetos, segun el reparto de 0xCB09
	ld hl,0cb51h		;d625   ; Lo que se lleva: nada
	ld de,0cb52h		;d628
	ld bc,00006h		;d62b
	ld (hl),b			;d62e
	ldir		;d62f   ; 0xCB51 a 0xCB57
	ld hl,01312h		;d631   ; La flecha, en medio de los iconos
	ld (0d0adh),hl		;d634   ; Columna 18, fila 19
	ld hl,01006h		;d637   ; Las cuatro flechas de rumbo, en un solo dibujo
	ld c,017h		;d63a
	call pinta_dibujo		;d63c   ; Columna 6, fila 16
	ld a,018h		;d63f   ; Dibujos 24, 25 y 26: mirar, cassette y terminar
	ld b,003h		;d641
	ld hl,01013h		;d643
	call fila_de_iconos		;d646   ; Columnas 19, 23 y 27 de la fila 16
	ld c,01bh		;d649   ; Coger, consultar y usar, tambien en uno
	ld hl,01406h		;d64b
	call pinta_dibujo		;d64e   ; Columna 6, fila 20
	ld b,004h		;d651   ; Dibujos 28 a 31: situacion, entrar, salir y voz
	ld a,01ch		;d653
	ld hl,01410h		;d655
	call fila_de_iconos		;d658   ; Columnas 16, 20, 24 y 28 de la fila 20
	ld c,003h		;d65b   ; Marcos de color magenta (3)
	ld hl,00000h		;d65d   ; El de lo que se lleva: 6 x 10 por dentro
	ld de,00a06h		;d660
	call pinta_marco		;d663   ; Columna 0, fila 0
	ld hl,00008h		;d666   ; El de la escena: 22 x 10
	ld de,00a16h		;d669
	call pinta_marco		;d66c   ; Columna 8, fila 0
	ld hl,00f00h		;d66f   ; El de los menus: 3 x 7
	ld de,00703h		;d672
	call pinta_marco		;d675   ; Columna 0, fila 15
	ld hl,00f05h		;d678   ; El de los iconos: 25 x 7
	ld de,00719h		;d67b   ; Columna 5, fila 15: sigue por pinta_marco

; ----------------------------------------------------------------------
; Un marco: columna L, fila H; por dentro, E de ancho y D de alto; color C (atributo del Spectrum). Las ocho piezas van seguidas:
; esquina, borde, esquina, izquierda, derecha, esquina, borde y esquina.
; ----------------------------------------------------------------------
pinta_marco:
	push hl			;d67e
	xor a			;d67f   ; La pieza 0
	call una_pieza_del_marco		;d680   ; La esquina
	call borde		;d683   ; El borde de arriba
	call una_pieza_del_marco		;d686   ; La otra esquina
	pop hl			;d689
	inc h			;d68a
	ld b,d			;d68b   ; Tantas filas como alto por dentro
lados:
	push bc			;d68c
	push hl			;d68d
	call una_pieza_del_marco		;d68e   ; El lado izquierdo ...
	ex af,af'			;d691
	ld a,l			;d692
	add a,e			;d693   ; ... y a la otra punta
	ld l,a			;d694
	ex af,af'			;d695
	call una_pieza_del_marco		;d696   ; El lado derecho
	dec a			;d699   ; Las mismas dos piezas en cada fila
	dec a			;d69a
	pop hl			;d69b
	inc h			;d69c
	pop bc			;d69d
	djnz lados		;d69e   ; Quedan filas
	inc a			;d6a0   ; Las tres de abajo
	inc a			;d6a1
	call una_pieza_del_marco		;d6a2
	call borde		;d6a5   ; El borde de abajo
una_pieza_del_marco:
	call pinta_pieza		;d6a8   ; La pinta con el color C
	inc l			;d6ab   ; A su derecha, la pieza siguiente
	inc a			;d6ac
	ret			;d6ad
borde:
	push bc			;d6ae
	ld b,e			;d6af   ; Las casillas del borde
casilla_del_borde:
	call pinta_pieza		;d6b0
	inc l			;d6b3
	djnz casilla_del_borde		;d6b4   ; Todas con la misma pieza
	pop bc			;d6b6
	inc a			;d6b7   ; La pieza siguiente
	ret			;d6b8

; ----------------------------------------------------------------------
; B dibujos seguidos desde el A, cada cuatro columnas
; ----------------------------------------------------------------------
fila_de_iconos:
	push bc			;d6b9
	push hl			;d6ba
	push af			;d6bb
	ld c,a			;d6bc
	call pinta_dibujo		;d6bd   ; El dibujo A
	pop af			;d6c0
	pop hl			;d6c1
	pop bc			;d6c2
	inc a			;d6c3   ; El dibujo siguiente
	inc l			;d6c4   ; Tres casillas de icono y una de hueco
	inc l			;d6c5
	inc l			;d6c6
	inc l			;d6c7
	djnz fila_de_iconos		;d6c8   ; Quedan dibujos
	ret			;d6ca

; ----------------------------------------------------------------------
; Pinta la pieza A del marco en la columna L, fila H, con el color C
; ----------------------------------------------------------------------
pinta_pieza:
	push af			;d6cb
	push hl			;d6cc
	push de			;d6cd
	push bc			;d6ce
	push hl			;d6cf
	push af			;d6d0
	call casilla_a_VRAM		;d6d1   ; Su direccion en la VRAM
	pop af			;d6d4
	ld l,a			;d6d5
	ld h,000h		;d6d6
	add hl,hl			;d6d8   ; Ocho bytes por pieza
	add hl,hl			;d6d9
	add hl,hl			;d6da
	ld bc,04cb0h		;d6db   ; Las piezas del marco
	add hl,bc			;d6de   ; Donde empieza
	ld b,008h		;d6df
linea_de_pieza:
	ld a,(hl)			;d6e1
	call direccion_de_escritura		;d6e2
	ex (sp),hl			;d6e5
	ex (sp),hl			;d6e6
	out (098h),a		;d6e7   ; Una linea
	inc hl			;d6e9
	inc de			;d6ea
	djnz linea_de_pieza		;d6eb   ; Quedan lineas
	pop bc			;d6ed
	call casilla_a_color		;d6ee   ; Y la de su color
	pop bc			;d6f1
	ld a,c			;d6f2
	call convierte_y_pinta_color		;d6f3   ; El color C, a las ocho lineas
	pop de			;d6f6
	pop hl			;d6f7
	pop af			;d6f8
	ret			;d6f9
borra_puntos:
	push hl			;d6fa
	push de			;d6fb
	push bc			;d6fc
	ld hl,00000h		;d6fd   ; Los 6144 bytes de puntos (y uno mas)
	ld bc,01800h		;d700
	xor a			;d703
	call llena_VRAM		;d704   ; Borra todos los puntos
	pop bc			;d707
	pop de			;d708
	pop hl			;d709
	ret			;d70a
borra_colores:
	push hl			;d70b
	push de			;d70c
	push bc			;d70d
	ld hl,02000h		;d70e   ; La tabla de colores
	ld bc,01800h		;d711   ; Blanco sobre negro
	ld a,0f1h		;d714
	call llena_VRAM		;d716   ; Toda del mismo color
	ld hl,02c00h		;d719   ; Las filas 12 a 14, el texto ...
	ld bc,002ffh		;d71c
	ld a,0a1h		;d71f   ; ... en amarillo
	call llena_VRAM		;d721   ; Las tres filas
	pop bc			;d724
	pop de			;d725
	pop hl			;d726
	ret			;d727

; ----------------------------------------------------------------------
; Reparte los objetos: seis localidades en 0xCB14, una por objeto (copa, reloj, silex, llave, espada y balsa), y apunta en la tabla
; de 0x170A que objeto hay en cada una.
; ----------------------------------------------------------------------
reparte_objetos:
	ld a,(0cb09h)		;d728   ; El reparto: 0 a 21, al azar (linea 10)
	ld l,a			;d72b
	ld h,000h		;d72c
	ld de,016f1h		;d72e   ; Los repartos van montados: cada uno empieza un byte mas alla
	add hl,de			;d731   ; Donde empieza su reparto
	ld de,0cb14h		;d732
	ld bc,00003h		;d735   ; Copa, reloj y silex
	ldir		;d738   ; 0xCB14 a 0xCB16
	ld a,003h		;d73a   ; La llave, siempre en la 3: dentro del Templo Cobra
	ld (de),a			;d73c   ; 0xCB17
	inc de			;d73d
	ldi		;d73e   ; El cuarto byte, la espada
	ld a,026h		;d740   ; Y la balsa, siempre en la 38
	ld (de),a			;d742   ; 0xCB19
	ld hl,0170ah		;d743   ; La tabla de localidades
	push hl			;d746
	ld b,044h		;d747   ; 68 localidades
quita_objeto:
	ld a,(hl)			;d749
	and 0f0h		;d74a   ; Solo las salidas
	ld (hl),a			;d74c
	inc hl			;d74d
	djnz quita_objeto		;d74e   ; Hasta la ultima
	pop hl			;d750
	ld ix,0cb14h		;d751
	ld c,001h		;d755   ; El primer objeto es el 1
pone_objeto:
	ld e,(ix+000h)		;d757   ; La localidad del objeto
	ld d,000h		;d75a
	push hl			;d75c
	add hl,de			;d75d
	ld a,(hl)			;d75e   ; Junto a las salidas
	or c			;d75f   ; El numero de objeto, en los bits 0 a 2
	ld (hl),a			;d760
	pop hl			;d761
	inc ix		;d762
	inc c			;d764
	ld a,c			;d765
	cp 007h		;d766   ; Seis objetos
	jr nz,pone_objeto		;d768   ; Quedan objetos
	ret			;d76a

; ----------------------------------------------------------------------
; USR0(&HD76B), lineas 100 y 4620: escribe las salidas de 0xCB0A
; ----------------------------------------------------------------------
escribe_salidas:
	di			;d76b
	ld c,038h		;d76c   ; "SALIDAS:"
	call escribe_texto		;d76e   ; Lo escribe
	ld hl,0cb0ah		;d771   ; Las cuatro salidas de esta localidad
	ld bc,00439h		;d774   ; Cuatro, y el texto 57 es "Norte,"
busca_una_salida:
	ld a,(hl)			;d777
	and a			;d778
	jr nz,hay_salidas		;d779   ; Hay al menos una
	inc c			;d77b   ; Tras cuatro vueltas C es 61, "Ninguna "
	inc hl			;d77c
	djnz busca_una_salida		;d77d   ; Quedan salidas por mirar
	call escribe_texto		;d77f   ; Ninguna
	jr cierra_salidas		;d782
hay_salidas:
	ld hl,0cb0ah		;d784
	ld bc,00439h		;d787
una_salida_mas:
	push bc			;d78a
	push hl			;d78b
	ld a,(hl)			;d78c
	and a			;d78d   ; Cerrada
	jr z,salida_siguiente		;d78e   ; Con su nombre: norte, sur, oeste y este
	call escribe_texto		;d790   ; El nombre de la salida
salida_siguiente:
	pop hl			;d793
	pop bc			;d794
	inc c			;d795
	inc hl			;d796
	djnz una_salida_mas		;d797   ; Quedan salidas
cierra_salidas:
	ld c,049h		;d799   ; El texto 73: un paso atras, para pisar la coma, y un punto
	jp escribe_texto		;d79b   ; Vuelve desde alli

; ----------------------------------------------------------------------
; USR0(&HD79E), lineas 4330 y 9130: quita de la tabla de localidades los objetos que ya se han cogido (0xCB1A)
; ----------------------------------------------------------------------
quita_cogidos:
	nop			;d79e
	ld hl,0cb14h		;d79f   ; La localidad de cada objeto
	ld de,0cb1ah		;d7a2   ; Y si se lleva
	ld b,006h		;d7a5   ; Seis objetos
mira_objeto:
	push bc			;d7a7
	ld a,(de)			;d7a8
	and a			;d7a9   ; 0, no se lleva
	jr z,objeto_siguiente		;d7aa   ; Sigue en su sitio
	push hl			;d7ac
	push de			;d7ad
	ld e,(hl)			;d7ae
	ld d,000h		;d7af
	ld hl,0170ah		;d7b1   ; La localidad donde estaba ...
	add hl,de			;d7b4
	ld a,(hl)			;d7b5
	and 0f0h		;d7b6   ; ... se queda solo con las salidas
	ld (hl),a			;d7b8   ; El objeto desaparece del suelo
	pop de			;d7b9
	pop hl			;d7ba
objeto_siguiente:
	pop bc			;d7bb
	inc hl			;d7bc
	inc de			;d7bd
	djnz mira_objeto		;d7be   ; Quedan objetos
	ret			;d7c0

; ----------------------------------------------------------------------
; USR5: mete el objeto C en lo que se lleva y lo vuelve a pintar
; ----------------------------------------------------------------------
usr5_coge_objeto:
	call parametro_del_USR		;d7c1
	ld hl,0cb51h		;d7c4   ; La lista, acabada en 0
	push hl			;d7c7
	ld b,000h		;d7c8
busca_el_final:
	ld a,(hl)			;d7ca
	and a			;d7cb
	jr z,al_final		;d7cc   ; Aqui acaba lo que hay
	inc hl			;d7ce
	inc b			;d7cf   ; Uno mas
	jr busca_el_final		;d7d0
al_final:
	ld (hl),c			;d7d2   ; El nuevo, detras del ultimo
	inc b			;d7d3   ; Los que hay ahora
	ld c,b			;d7d4
	pop hl			;d7d5
ordena_uno:
	ld de,0cb51h		;d7d6   ; Ordena la lista de menor a mayor, comparando todos con todos
	push bc			;d7d9
compara:
	ld a,(de)			;d7da
	cp (hl)			;d7db   ; Compara dos de la lista
	jr c,no_cambia		;d7dc   ; Van en su orden
	push bc			;d7de   ; Los cambia de sitio
	ld c,(hl)			;d7df   ; Uno en el sitio del otro ...
	ld (hl),a			;d7e0
	ld a,c			;d7e1
	ld (de),a			;d7e2   ; ... y el otro en el del uno
	pop bc			;d7e3
no_cambia:
	inc de			;d7e4
	dec c			;d7e5
	jr nz,compara		;d7e6   ; Hasta el final de la lista
	pop bc			;d7e8
	inc hl			;d7e9
	djnz ordena_uno		;d7ea   ; Y otra vez con el siguiente
pinta_lo_que_se_lleva:
	call borra_lo_que_se_lleva		;d7ec   ; Borra el recuadro
	ld hl,0d011h		;d7ef   ; Un sitio por objeto
	ld de,0cb51h		;d7f2   ; Lo que se lleva, acabado en 0
pinta_un_objeto:
	ld a,(de)			;d7f5
	and a			;d7f6   ; Se acabaron
	ret z			;d7f7
	push hl			;d7f8
	push de			;d7f9
	add a,028h		;d7fa   ; El objeto 1 es el dibujo 41
	ld c,a			;d7fc
	ld e,(hl)			;d7fd
	inc hl			;d7fe
	ld h,(hl)			;d7ff
	ld l,e			;d800
	call pinta_dibujo		;d801   ; Lo pinta en su casilla
	pop de			;d804
	pop hl			;d805
	inc hl			;d806   ; El sitio siguiente
	inc hl			;d807
	inc de			;d808   ; Y el objeto siguiente
	jr pinta_un_objeto		;d809

; ----------------------------------------------------------------------
; USR0(&HD80B), linea 910: Gurka roba la llave. La saca de la lista y la vuelve a pintar.
; ----------------------------------------------------------------------
pierde_la_llave:
	nop			;d80b
	ld hl,0cb51h		;d80c   ; Lo que se lleva
busca_la_llave:
	ld a,(hl)			;d80f
	and a			;d810
	ret z			;d811   ; No la lleva
	cp 004h		;d812   ; La llave es el objeto 4
	jr z,saca_la_llave		;d814   ; Aqui esta
	inc hl			;d816
	jr busca_la_llave		;d817
saca_la_llave:
	ld d,h			;d819
	ld e,l			;d81a
	inc hl			;d81b   ; Los de detras, un sitio adelante
	ld bc,00006h		;d81c
	ldir		;d81f   ; Tambien el 0 del final
	jr pinta_lo_que_se_lleva		;d821   ; Y lo pinta todo de nuevo

; ----------------------------------------------------------------------
; Borra el recuadro de lo que se lleva: 6 x 10 casillas
; ----------------------------------------------------------------------
borra_lo_que_se_lleva:
	push de			;d823
	push bc			;d824
	ld de,00108h		;d825   ; Fila 1, columna 1
	ld bc,00a2fh		;d828   ; 48 bytes: seis casillas
	jp borra_rectangulo		;d82b   ; Con DE y BC ya guardados
alto_en_puntos:
	sla b		;d82e   ; Por ocho
	sla b		;d830
	sla b		;d832
	ret			;d834

; ----------------------------------------------------------------------
; Los envoltorios: ponen la RAM en las paginas 0 y 1, llaman y vuelven a dejar la BIOS y el BASIC. DEFUSR, en la linea 5.
; ----------------------------------------------------------------------
usr1:
	call abre_ram		;d835   ; RAM en las paginas 0 y 1
	call usr1_pinta_dibujo		;d838   ; Pinta un dibujo
	call abre_rom		;d83b   ; Vuelven la BIOS y el BASIC
	ret			;d83e
usr2:
	call abre_ram		;d83f   ; RAM en las paginas 0 y 1
	call usr2_escribe_texto		;d842   ; Escribe un texto
	call abre_rom		;d845   ; Vuelven la BIOS y el BASIC
	ret			;d848
usr3:
	call abre_ram		;d849   ; RAM en las paginas 0 y 1
	call usr3_escribe_letra		;d84c   ; Escribe una letra
	call abre_rom		;d84f   ; Vuelven la BIOS y el BASIC
	ret			;d852
usr4:
	call abre_ram		;d853   ; RAM en las paginas 0 y 1
	call usr4_pinta_localidad		;d856   ; Pinta una localidad
	call abre_rom		;d859   ; Vuelven la BIOS y el BASIC
	ret			;d85c
usr5:
	call abre_ram		;d85d   ; RAM en las paginas 0 y 1
	call usr5_coge_objeto		;d860   ; Coge un objeto
	call abre_rom		;d863   ; Vuelven la BIOS y el BASIC
	ret			;d866

; ----------------------------------------------------------------------
; El sexto, sin estrenar: ningun DEFUSR apunta aqui, y llama a la direccion 0, donde no hay ninguna rutina
; ----------------------------------------------------------------------
usr6_sin_uso:
	call abre_ram		;d867   ; RAM en las paginas 0 y 1
	call 00000h		;d86a   ; BIOS CHKRAM - Tests RAM and sets RAM slot for the system  [alias: STARTUP, RESET, BOOT]
	call abre_rom		;d86d   ; Vuelven la BIOS y el BASIC
	ret			;d870

; ----------------------------------------------------------------------
; USR0: ejecuta la rutina que se le pasa. Asi llama el BASIC a las que no llevan parametro: A=USR0(&HD76B)
; ----------------------------------------------------------------------
usr0:
	nop			;d871
	ld hl,(0f7f8h)		;d872   ; El numero que se pasa con USR(n) ...
	push hl			;d875   ; ... es la direccion
	call abre_ram		;d876   ; RAM en las paginas 0 y 1
	pop hl			;d879
	call salta_a_HL		;d87a   ; Una llamada a la direccion que hay en HL
	call abre_rom		;d87d   ; Vuelven la BIOS y el BASIC
	ret			;d880
salta_a_HL:
	jp (hl)			;d881   ; La rutina vuelve con su RET a 0xD87D

; ----------------------------------------------------------------------
; Pone la RAM que encontro SEGM en las paginas 0 y 1
; ----------------------------------------------------------------------
abre_ram:
	di			;d882   ; Sin la BIOS en su sitio, una interrupcion colgaria el ordenador
	ld a,(0d896h)		;d883   ; Las ranuras con RAM en las cuatro paginas
	out (0a8h),a		;d886   ; Fuera la ROM
	ld a,(0d897h)		;d888   ; Y las subranuras
	ld (0ffffh),a		;d88b   ; El registro de subranuras; sin ranuras expandidas es RAM normal
	ret			;d88e
abre_rom:
	ld a,(0d898h)		;d88f   ; Las ranuras que habia al cargar
	out (0a8h),a		;d892   ; Vuelve la ROM
	ei			;d894   ; Con la BIOS puesta ya puede haber interrupciones
	ret			;d895
