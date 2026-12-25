#!/usr/bin/env python3
"""Los datos del cartucho, leidos como los lee el juego. Sin PIL ni numpy: lo usan los tests del listado.

La casa es una rejilla de 27 x 8 habitaciones. Cada una son 6 x 6 bloques del mapa de 0xA000 (49 bloques por fila), y cada bloque, 4 x 4
caracteres (0x9000). La pantalla ensena 24 x 24 caracteres desde el tercero de la habitacion (0x4250)."""
import os

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))


def rom():
    with open(os.path.join(RAIZ, "gabalin.rom"), "rb") as f:
        return f.read()


R = rom()
MAPA, BLOQUES, ANCHO = 0xA000, 0x9000, 49
FILAS, COLS = 27, 8
OBJETOS = {0x00: "bola_de_cristal", 0x04: "cerezas", 0x08: "frasco", 0x0C: "cafe", 0x10: "arma", 0x14: "lampara", 0x18: "cruz",
           0x1C: "bomba", 0x20: "gafas", 0x24: "bengalas", 0x28: "cuchillo", 0x2C: "llave", 0x30: "paso_arriba", 0x34: "paso_abajo", 0x38: "paso_izquierda", 0x3C: "paso_derecha"}


def w(a):
    return R[a] | R[a + 1] << 8


def hab(p):
    """(fila, columna) de la habitacion a la que apunta un valor de 0xDAF7."""
    b = p + 0x12C - MAPA & 0xFFFF
    f, c = divmod(b, ANCHO)
    return f // 6, c // 6


def puntero(f, c):
    return MAPA + f * 6 * ANCHO + c * 6 - 0x12C & 0xFFFF


def puertas():
    """0x8535: (de, a, X, Y, color, texto, fase de la que se sale, letra, fase en la que se entra) y la direccion."""
    o = []
    for a in range(0x8535, 0x887D, 14):
        o.append(dict(dir=a, de=hab(w(a)), a=hab(w(a + 2)), ventana=w(a + 4), x=R[a + 6], y=R[a + 7], color=R[a + 8], texto=w(a + 9), sale=R[a + 11] - 0x30, entra=R[a + 13] - 0x30))
    return o


def enemigos():
    """0x1263: que grupos hay en cada habitacion."""
    o, a = [], 0x1263
    while R[a + 2] != 0xFF:
        o.append((hab(w(a)), R[a + 2]))
        a += 3
    return o


def objetos():
    """0x173F: los que estan puestos desde el principio: (habitacion, codigo, fila, columna de caracter, direccion)."""
    return [(hab(w(a) - 0x12C), R[a + 2]) + divmod(w(a + 3), 76) + (a,) for a in range(0x173F, 0x17EE, 5)]


def premios():
    """0x1494: lo que aparece al cumplir algo: (habitacion, suceso, codigo, fila, columna, direccion). Suceso 0, 2, 4... = el grupo acabado;
    impar: lo mismo del otro bando de la tabla (0x52A8 mira el suceso y el siguiente)."""
    o, a = [], 0x1494
    while w(a):
        o.append((hab(w(a)), R[a + 2], R[a + 3]) + divmod(w(a + 4), 76) + (a,))
        a += 6
    return o


def secretos():
    """0x523A: (habitacion, 0 = la pisa el chico y 1 = le da un disparo, Y, X)."""
    return [(hab(w(a)), R[a + 2], R[a + 3], R[a + 4]) for a in range(0x523A, 0x526C, 5)]


def bloque(b):
    return R[BLOQUES + b * 16: BLOQUES + b * 16 + 16]


def mapa_bloque(f, c):
    """El bloque de una casilla del mapa (fila y columna de bloque)."""
    return R[MAPA + f * ANCHO + c]


def caracter(y, x):
    """El caracter del mapa entero en la fila y la columna de caracter."""
    return bloque(mapa_bloque(y >> 2, x >> 2))[(y & 3) * 4 + (x & 3)]


def dibujo_objeto(cod):
    """0x17EE: cuatro caracteres, dos por fila; 0 = no se pinta."""
    return R[0x17EE + cod: 0x17EE + cod + 4]


def pantalla(f, c, objs=()):
    """Las 24 x 24 letras que ensena la habitacion, con esos objetos puestos [(codigo, fila, columna)] (filas y columnas de la rejilla de 28)."""
    r = [[caracter(f * 24 + 2 + y, c * 24 + 2 + x) for x in range(24)] for y in range(24)]
    for cod, y, x in objs:
        for i, v in enumerate(dibujo_objeto(cod)):
            yy, xx = y + i // 2 - 2, x + i % 2 - 2
            if v and 0 <= yy < 24 and 0 <= xx < 24:
                r[yy][xx] = v
    return r


def juego_de_letras(pasillo):
    """(patrones, colores): 0xD000 el de los pasillos y 0xC000 el de las habitaciones (0x6C43); los 0x800 primeros son los colores."""
    b = 0xD000 if pasillo else 0xC000
    return R[b + 0x800: b + 0x1000], R[b: b + 0x800]


def fases():
    """El color de fondo (0xC006) de cada habitacion, siguiendo los pasos y las puertas desde la primera."""
    ab = {}
    fines = {p["de"] for p in puertas()}                               # los jardines: hacia arriba hasta el tunel
    pend = [(p["a"], p["color"]) for p in puertas()]
    while pend:
        h, c = pend.pop()
        if h in ab:
            continue
        ab[h] = c
        for d, (df, dc) in LADOS.items():
            if salida(h, d) or (c & 15 == 0 and d == "arriba" and h not in fines):
                pend.append(((h[0] + df, h[1] + dc), c))
    return ab


LADOS = {"arriba": (-1, 0), "abajo": (1, 0), "izquierda": (0, -1), "derecha": (0, 1)}
# el paso que hace falta para salir por cada lado (0x685E, 0x6895, 0x68EF, 0x6926) y su puerta cerrada, cuatro menos
PASO = {"derecha": 0xEF, "arriba": 0xEC, "izquierda": 0xEE, "abajo": 0xED}


def premio_paso(h, d):
    cod = {"arriba": 0x30, "abajo": 0x34, "izquierda": 0x38, "derecha": 0x3C}[d]
    return [p for p in premios() if p[0] == h and p[2] == cod]


def salida(h, d):
    """'paso' si el mapa ya lo trae abierto, 'llave' si es una puerta cerrada, 'premio' si aparece al cumplir algo, o None."""
    if not (0 <= h[0] < FILAS and 0 <= h[1] < COLS):
        return None
    pan = {v for fila in pantalla(*h) for v in fila}
    if PASO[d] in pan:
        return "paso"
    if PASO[d] - 4 in pan:
        return "llave"
    if premio_paso(h, d):
        return "premio"
    return None


def grupo(n):
    """0x447D: los sprites de un grupo [(Y, X, patron, color)] y lo que se copia a la VRAM: origen, destino y cuantos bytes."""
    p = w(0x447D + 2 * n)
    k, o, q = R[p], [], p + 1
    for _ in range(k):
        o.append(tuple(R[q: q + 4]))
        q += 4
    # el 0xD0 que cierra la lista de sprites
    assert R[q] == 0xD0, (n, hex(q))
    return dict(dir=p, sprites=o, origen=w(q + 1), destino=w(q + 3), bytes=w(q + 5))


if __name__ == "__main__":
    fs = fases()
    for f in range(FILAS):
        for c in range(COLS):
            s = {d: salida((f, c), d) for d in LADOS}
            print((f, c), hex(puntero(f, c)), "%02X" % fs[(f, c)] if (f, c) in fs else "--", {k: v for k, v in s.items() if v})
