#!/usr/bin/env python3
"""Dibuja desde la ROM, sin emulador: letras, habitaciones, pantallas, carteles y sprites. Transcribe lo que hace el juego; en cada funcion,
la rutina que copia. Lo coteja con la VRAM tools/coteja.py."""
import functools
import os
import sys

from PIL import Image

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402
import textos as T  # noqa: E402
import vdp  # noqa: E402

R = F.R
PAL = [v for c in vdp.PALETA for v in c] + [0] * (768 - 48)


def letras(pat, col, fondo=None):
    """256 letras de 8 x 8 en indices de color; fondo sustituye al color 0 del papel (0x4ACD)."""
    o = []
    for c in range(len(pat) // 8):
        g = []
        for y in range(8):
            p, k = pat[c * 8 + y], col[c * 8 + y]
            t, f = k >> 4, k & 15
            if fondo is not None and f == 0:
                f = fondo & 15
            g.append(bytes(t if p >> (7 - x) & 1 else f for x in range(8)))
        o.append(g)
    return o


@functools.lru_cache(None)
def juego(color):
    """Las 256 letras de la casa o del jardin (0x4A6F), con el color de la fase."""
    pat, col = F.juego_de_letras(color & 15 == 0)
    return letras(pat, col, color)


@functools.lru_cache(None)
def juego_oscuro(color):
    """0x8343: de noche todo negro sobre negro menos las letras 0x30-0x6F y 0xCE-0xE5."""
    o = [list(g) for g in juego(color)]
    pat, col = F.juego_de_letras(color & 15 == 0)
    for i in range(256):
        if i < 0x30 or 0x70 <= i < 0xCE or i >= 0xE6:
            o[i] = [bytes([1] * 8)] * 8
        elif 0xCE <= i < 0xE6:
            g = []
            for y in range(8):
                p, k = pat[i * 8 + y], col[i * 8 + y]
                t = 14 if k >> 4 == 1 else k >> 4
                g.append(bytes(t if p >> (7 - x) & 1 else 1 for x in range(8)))
            o[i] = g
    return o


@functools.lru_cache(None)
def juego_cartel(color):
    """0x8DE7: encima del juego de letras, las 144 del cartel desde la 0x70."""
    return juego(color)[:0x70] + letras(R[0xA80:0xF00], R[0x600:0xA80])


@functools.lru_cache(None)
def juego_titulo():
    """0x89AA"""
    return letras(R[0x3800:0x4000], R[0x3000:0x3800])


def rejilla(nombres, ls):
    """nombres: lista de filas de letras -> imagen con paleta. ls: juego de letras, o funcion (fila) -> juego."""
    h, an = len(nombres), len(nombres[0])
    px = bytearray(h * an * 64)
    for y, fila in enumerate(nombres):
        l = ls(y) if callable(ls) else ls
        for x, c in enumerate(fila):
            for k in range(8):
                i = (y * 8 + k) * an * 8 + x * 8
                px[i:i + 8] = l[c][k]
    im = Image.frombytes("P", (an * 8, h * 8), bytes(px))
    im.putpalette(PAL)
    return im


def habitacion(h, color=None, objs=(), noche=False):
    """La habitacion, 192 x 192 puntos."""
    color = F.fases().get(h, 0) if color is None else color
    return rejilla(F.pantalla(h[0], h[1], objs), (juego_oscuro if noche else juego)(color & 15))


def objetos_en(h, todo=True):
    o = [(c, y, x) for q, c, y, x, _ in F.objetos() if q == h]
    return o + ([(c, y, x) for q, _, c, y, x, _ in F.premios() if q == h] if todo else [])


def panel(fuerza="050", puntos="00000", hora="08:00", pisadas=(), fase=None, huecos={}):
    """Las 24 filas de 7 letras de la derecha: 0x41A1 y lo que escriben encima 0x6BEF, 0x6CB5, 0x807C, 0x8178 y 0x8202.
    huecos: {direccion de la copia de la pantalla: letra}."""
    p = [list(R[0x41A1 + 7 * i: 0x41A1 + 7 * i + 7]) for i in range(24)]
    pon = {}
    for i, c in enumerate(fuerza):
        pon[0xD940 + i] = ord(c)
    for i, c in enumerate(puntos):
        pon[0xD85F + i] = ord(c)
    for i, c in enumerate(hora):
        pon[0xDA9F + i] = 0x5E if c == ":" else ord(c)
    for n in range(8):                                                 # 0x6BEF: pisadas y sin pisar, y 0x6CB5 la de ahora
        a = 0xD8BF + n if n < 4 else 0xD8DB + n
        pon[a] = 0x3D if n + 1 == fase else 0x3C if n + 1 in pisadas else 0x5D
    pon.update(huecos)
    for a, v in pon.items():
        f, c = divmod(a - 0xD7DE, 32)
        if 0 <= f < 24 and c < 7:
            p[f][c] = v
    return p


def pantalla_partida(h, color, pan, objs=()):
    """Toda la pantalla: una columna del dibujo 0x40, las 24 de la habitacion y las 7 del panel (0x485B, 0x4250, 0x4180)."""
    r = F.pantalla(h[0], h[1], objs)
    return rejilla([[0x40] + r[y] + pan[y] for y in range(24)], juego(color & 15))


def cartel(h, p, color, pan, bolas=0):
    """0x8C7F: el marco (0x8DB3), las bolas (0x8D4E), el martillo (0x8E56) y el texto."""
    r = F.pantalla(h[0], h[1])
    n = [[0x40] + r[y] + pan[y] for y in range(24)]
    for y in range(16):
        for x in range(24):
            n[y][1 + x] = 0x3B if y in (0, 15) or x in (0, 23) else 0x5F
    c = T.cartel(p)
    if c["modo"] == 0:
        for k in range(6):                                             # de derecha a izquierda; la septima no tiene sitio
            y, x = divmod(0x1876 - 0x1800 - 4 * k, 32)
            if bolas >= 6 - k:
                n[y][x: x + 2], n[y + 1][x: x + 2] = [0xD0, 0xD2], [0xD1, 0xD3]
            n[y + 2][x: x + 2] = [0xD4, 0xD5]
    if c["modo"] == 2:
        for a, v in ((0x6C, 0xD7), (0x8C, 0xD8), (0x6D, 0xD9), (0x8D, 0xDA)):
            n[a >> 5][a & 31] = v
    y, x = divmod(c["vram"] - 0x1800, 32)
    for i, fila in enumerate(c["filas"]):
        xx = x
        for v in fila:
            if v in (0x9D, 0x9E):                                      # dakuten y circulo: encima de la letra anterior
                xx -= 1
                n[y + 2 * i - 1][xx] = v
            else:
                n[y + 2 * i][xx] = v
            xx += 1
    lc, l = juego_cartel(color & 15), juego(color & 15)
    return rejilla(n, lambda f: lc if f < 16 else l)


def titulo():
    """0x89E7"""
    return rejilla([list(R[0x2D00 + 32 * y: 0x2D20 + 32 * y]) for y in range(24)], juego_titulo())


def rotulos(lineas):
    """El final: la mitad de arriba en rosa (0x8A67), la de abajo en negro (0x8A72) y los rotulos centrados (0x8ACD)."""
    n = [[1] * 32 for _ in range(10)] + [[0] * 32 for _ in range(14)]
    for f, t in lineas:
        x = (32 - len(t)) >> 1
        for i, v in enumerate(t):
            n[f][x + i] = v
    return n


def sprite(im, dib, y, x, color):
    """Un sprite de 16 x 16: 32 bytes, primero las 16 filas de la izquierda. Color 0: no se pinta."""
    if not color:
        return
    px = im.load()
    for r in range(16):
        v = dib[r] << 8 | dib[r + 16]
        for b in range(16):
            if v >> (15 - b) & 1 and 0 <= x + b < im.width and 0 <= y + r < im.height:
                px[x + b, y + r] = color if im.mode == "P" else vdp.PALETA[color]


def dibujo_grupo(g, pat):
    """El dibujo de un sprite de un grupo, por su numero (0x3800 + 8 x numero), leido del cartucho."""
    a = g["origen"] + 0x3800 + 8 * (pat & 0xFC) - g["destino"]
    assert g["origen"] <= a < g["origen"] + g["bytes"], hex(pat)
    return R[a: a + 32]


BRAZO = {1: 0xE600, 3: 0xE600, 7: 0xE600, 2: 0xE500, 4: 0xE700, 6: 0xFA00}


def chico(d, pie=0, ropa=2, arma=0):
    """0x4B52 y 0x512D: el chico mirando a d (1 a 8): [(dibujo, color)] del plano 0 al 2: pelo y contorno (con el brazo del arma, 0x4BD5),
    piel y ropa."""
    f = R[0x48F5 + 8 * (d - 1): 0x48F5 + 8 * d]
    a = [f[3 if pie else 1], f[0], f[4 if pie else 2]]
    dib = [bytearray(R[0xE000 + 8 * v: 0xE020 + 8 * v]) for v in a]
    if arma in BRAZO:
        b = BRAZO[arma] + 32 * (d - 1)
        dib[0] = bytearray(x | y for x, y in zip(dib[0], R[b: b + 32]))
    return [(dib[0], 1), (dib[1], 11), (dib[2], ropa)]


def pinta_chico(im, y, x, d, **k):
    for dib, c in reversed(chico(d, **k)):
        sprite(im, dib, y + 1, x, c)


# cuantos sprites lleva cada bicho de un grupo y cuantos bichos hay
MONTAJE = {0: 1, 2: 1, 4: 2, 6: 2, 8: 2, 10: 2, 12: 4, 14: 2, 16: 2, 18: 1, 20: 3, 22: 3, 24: 3, 26: 4, 28: 8, 30: 1, 31: 1, 32: 1, 33: 1, 34: 1, 35: 3, 36: 6, 37: 6}
# los pasos de cada animacion: por paso, lo que se le hace al numero de dibujo de cada sprite (xor), y cada cuantas vueltas; de su rutina
PASOS = {0: ([[0], [4]], 8), 2: ([[0], [4]], 8), 4: ([[0, 0], [0x18, 0x18]], 14), 6: ([[0, 0], [0x78, 0x78]], 8), 8: ([[0, 0], [0x18, 0x18]], 8), 10: ([[0, 0], [0x18, 0x18]], 8), 12: ([[0] * 4, [0x70, 0x70, 0x10, 0x10]], 8),
         14: ([[0, 0], [8, 8]], 4), 16: ([[0, 0], [8, 8]], 8), 20: ([[0, 0, 0], [0x1C, 0x14, 0x0C]], 4), 22: ([[0, 0, 0], [0, 0x78, 0x78], [0x14, 0x1C, 0x14], [0x14, 0x14, 0x0C]], 4), 24: ([[0, 0, 0], [0, 8, 0x18]], 4), 26: ([[0] * 4, [0, 0, 0x18, 0x18]], 8), 28: ([[0] * 8, [0x60] * 8], 8),
         35: ([[0, 0, 0], [0x0C, 0x14, 0x1C]], 8), 36: ([[0] * 6], 1), 37: ([[0] * 6], 1), 31: ([[0], [4], [0x38], [0x3C]], 4), 32: ([[0], [4], [0x38], [0x3C]], 4), 18: ([[0], [4], [0x38], [0x3C]], 16), 30: ([[0], [4]], 4), 33: ([[0]], 1), 34: ([[0]], 1)}


def bicho(n, paso=0, color=None, cual=0, visible=True):
    """Un enemigo montado: (imagen con el fondo en indice 16, ancho y alto justos)."""
    g = F.grupo(n)
    k = MONTAJE[n]
    s = g["sprites"][k * cual: k * cual + k]
    y0, x0 = min(a[0] for a in s), min(a[1] for a in s)
    im = Image.new("P", (max(a[1] for a in s) - x0 + 16, max(a[0] for a in s) - y0 + 16), 16)
    im.putpalette(PAL)
    xs = PASOS[n][0][paso]
    for (y, x, p, c), v in reversed(list(zip(s, xs))):
        c = c if color is None else color
        c = c or (VISIBLE[n][s.index((y, x, p, c))] if visible and n in VISIBLE else 0)
        sprite(im, dibujo_grupo(g, p ^ v), y - y0, x - x0, c)
    return im


def pega(dst, im, x, y, esc=1):
    """Pone un bicho (indice 16 = hueco) sobre una imagen RGB."""
    t = im.resize((im.width * esc, im.height * esc), 0)
    dst.paste(t.convert("RGB"), (x, y), Image.frombytes("L", t.size, bytes(0 if v == 16 else 255 for v in t.tobytes())))


VISIBLE = {4: (14, 1), 18: (11,), 22: (1, 11, 13)}                      # el color que toman al verse: 0x5710, 0x5E9D y 0x60E3


if __name__ == "__main__":
    im = Image.new("RGB", (1500, 900), (94, 220, 120))
    x = 4
    for d in range(1, 9):
        for pie in (0, 1):
            t = Image.new("P", (16, 18), 3)
            t.putpalette(PAL)
            pinta_chico(t, 0, 0, d, pie=pie, arma=[0, 1, 2, 4, 6][d % 5])
            im.paste(t.convert("RGB").resize((64, 72), 0), (x, 4))
            x += 70
    x, y = 4, 90
    for n in MONTAJE:
        for p in range(len(PASOS[n][0])):
            t = bicho(n, p)
            if x + t.width * 3 > 1490:
                x, y = 4, y + 160
            pega(im, t, x, y, 3)
            x += t.width * 3 + 8
    im.save("work/b.png")
