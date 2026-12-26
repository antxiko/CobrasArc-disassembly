"""Los seis ficheros BIN de la cinta, partidos por donde se ejecutan.

Tres de ellos llevan al final un trozo que copia lo demas a otro sitio. Cada parte es un listado con el org de la direccion
donde se EJECUTA (o, si son datos, donde los usa el juego):

  nombre: (numero del bloque de datos en la TSX, desde, hasta, org, clase, que es)

`desde` y `hasta` cuentan desde el primer byte cargado, sin la cabecera de seis bytes del BIN (carga, fin, arranque).
"""
FICHEROS = [("COBRA ", 5, 0x9000, 0x9094, 0x9081), ("SEGM  ", 7, 0x9000, 0x9091, 0x9000), ("SCR   ", 9, 0x8800, 0xA401, 0x8800),
            ("DAT   ", 11, 0x8300, 0xD282, 0xD265), ("COD   ", 13, 0xCC00, 0xD895, 0xCC00), ("PRO   ", 15, 0x8200, 0xA0A8, 0xA094)]
MODULOS = {
    "cargador": (5, 0x0000, 0x0081, 0x8000, "basic", "el cargador en BASIC (fichero COBRA)"),
    "cargador_mueve": (5, 0x0081, 0x0095, 0x9081, "z80", "lleva el cargador a 0x8000 y lo arranca (final del fichero COBRA)"),
    "segm": (7, 0x0000, 0x0092, 0x9000, "z80", "busca la RAM de las paginas 0 y 1 (fichero SEGM)"),
    "pantalla": (9, 0x0000, 0x1C02, 0x8800, "z80", "la pantalla de carga (fichero SCR)"),
    "datos": (11, 0x0000, 0x4F65, 0x009B, "z80", "los textos, los dibujos y las letras (fichero DAT)"),
    "datos_mueve": (11, 0x4F65, 0x4F83, 0xD265, "z80", "lleva los datos a la RAM de las paginas 0 y 1 (final del fichero DAT)"),
    "codigo": (13, 0x0000, 0x0C96, 0xCC00, "z80", "las rutinas en codigo maquina (fichero COD)"),
    "juego": (15, 0x0000, 0x1E94, 0x8000, "basic", "la aventura, en BASIC (fichero PRO)"),
    "juego_mueve": (15, 0x1E94, 0x1EA9, 0xA094, "z80", "lleva la aventura a 0x8000 y la arranca (final del fichero PRO)"),
}
Z80 = [m for m, v in MODULOS.items() if v[4] == "z80"]
BASIC = [m for m, v in MODULOS.items() if v[4] == "basic"]

if __name__ == "__main__":
    import sys
    print(MODULOS[sys.argv[1]][5])
