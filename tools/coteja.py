#!/usr/bin/env python3
"""Coteja lo que dibuja tools/pinta.py desde la ROM con lo que pinta el cartucho en la maquina, punto por punto.

La habitacion la elige la prueba (escribe 0xDAF7 y el color 0xC006 en la copia que corre) y llama a las rutinas del propio juego: 0x4A6F sube las
letras y 0x4249 monta la habitacion. Los titulos, carteles y rotulos salen solos, jugando."""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402
import pinta as P  # noqa: E402
import textos as T  # noqa: E402
from maquina import BUCLE, PUERTA, Maquina  # noqa: E402


def distintos(im, indices, caja=(0, 0, 256, 192)):
    a = im.tobytes()
    x0, y0, x1, y1 = caja
    n = 0
    for y in range(y0, y1):
        f = a[(y - y0) * im.width: (y - y0) * im.width + x1 - x0] if im.size != (256, 192) else a[y * 256 + x0: y * 256 + x1]
        g = indices[y * 256 + x0: y * 256 + x1]
        if f != g:
            n += sum((p or 1) != (q or 1) for p, q in zip(f, g))
    return n


def llama(m, dir_, **regs):
    """Ejecuta una rutina del juego desde el bucle y vuelve a el."""
    z = m.z
    z.sp -= 2
    m.pw(z.sp, BUCLE)
    for k, v in regs.items():
        setattr(z, k, v)
    z.pc = dir_
    assert m.hasta(BUCLE, tope=6000) is not None


def casa(m, dice=None):
    """Cada habitacion a la que se llega, con los objetos de la salida: {habitacion: puntos distintos}."""
    fs, o = F.fases(), {}
    e = m.guarda()
    ult = None
    for h in sorted(fs, key=lambda h: (fs[h], h)):
        c = fs[h]
        if c != ult:
            m.recupera(e)
            m.pw(0xDAF7, F.puntero(*h))
            m.mem[0xC006] = c & 15
            m.pw(0xC007, 0xD000 if c & 15 == 0 else 0xC000)
            llama(m, 0x4A6F)
            ult = c
        m.pw(0xDAF7, F.puntero(*h))
        llama(m, 0x4249)
        o[h] = distintos(P.habitacion(h, c, P.objetos_en(h, False)), m.indices(False), (8, 0, 200, 192))
        if dice:
            dice(h, o[h])
    m.recupera(e)
    return o


def carteles(m):
    """Los dieciseis carteles, llamando a 0x8C7F en su habitacion."""
    fs, o = F.fases(), {}
    e = m.guarda()
    for h, p in T.carteles():
        m.recupera(e)
        c = fs[h] & 15
        m.pw(0xDAF7, F.puntero(*h))
        m.mem[0xC006] = c
        m.mem[0xC0C7] = 3
        llama(m, 0x4A6F)
        llama(m, 0x4249)
        z = m.z
        z.sp -= 2
        m.pw(z.sp, BUCLE)
        z.pc = 0x8C7F
        assert m.hasta(0x8D2B, tope=3000) is not None
        o[h] = distintos(P.cartel(h, p, c, P.panel(), 3), m.indices(False), (8, 0, 200, 128))
    m.recupera(e)
    return o


if __name__ == "__main__":
    m = Maquina()
    m.enciende()
    assert m.hasta(0x8AFE) is not None
    m.cuadros(1)
    print("titulo", distintos(P.titulo(), m.indices(False)))
    m.empieza()
    r = casa(m)
    print("habitaciones", len(r), "puntos distintos", sum(r.values()), {k: v for k, v in r.items() if v})
    r = carteles(m)
    print("carteles", len(r), "puntos distintos", sum(r.values()), {k: v for k, v in r.items() if v})
