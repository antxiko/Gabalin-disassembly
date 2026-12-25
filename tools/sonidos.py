#!/usr/bin/env python3
"""Las musicas, los ruidos y la voz: lo que el cartucho escribe en el PSG, ejecutado en la maquina y pasado a MP3 con tools/psg_sintesis.py; la voz,
bit a bit desde la ROM al ritmo que marca su rutina (0x8268).   Uso: sonidos.py <carpeta>"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402
from maquina import BUCLE, CICLOS_CUADRO, Maquina  # noqa: E402

HZ = 3579545 / CICLOS_CUADRO
MUSICAS = [(1, "presentacion", "la pantalla del titulo"), (2, "bigben", "la habitacion de Big Ben"), (3, "jardin", "los jardines"), (4, "final", "los rotulos del final"),
           (5, "casa", "las habitaciones de la casa"), (6, "caida", "al caer por un agujero")]
RUIDOS = [(0, "arma_sale"), (1, "arma_estalla"), (2, "enemigo_cae"), (3, "ruido_3"), (4, "letra_del_cartel"), (5, "ruido_5"), (6, "sale_premio"), (7, "coge_objeto")]


def quieto():
    """La partida parada en el bucle, sin musica y sin enemigos."""
    m = Maquina()
    m.enciende()
    m.empieza()
    llama(m, 0x5383, 0)
    m.cuadros(60)
    m.hasta(BUCLE)
    return m


def llama(m, dir_, a):
    z = m.z
    z.sp -= 2
    m.pw(z.sp, BUCLE)
    z.a, z.pc = a, dir_


def graba(m, dir_, a, n):
    """[[(registro, valor)...] por cuadro] y las variables de la musica en cada cuadro."""
    m.sonidos()
    psg0 = dict(enumerate(m.psg[:14]))
    t0 = m.reloj
    llama(m, dir_, a)
    estados = []
    for _ in range(n):
        m.cuadros(1)
        estados.append(bytes(m.mem[0xE3EA:0xE3EE]) + bytes(m.mem[0xE3F2:0xE3F3]) + b"".join(bytes(m.mem[m.w(d): m.w(d) + 9]) + bytes(m.mem[m.w(d) + 8: m.w(d) + 32]) for d in (0xE3EA, 0xE3EC)))
    c = [[] for _ in range(n)]
    for t, r, v in m.sonidos():
        k = (t - t0 & 0xFFFFFFFF) // CICLOS_CUADRO
        if k < n:
            c[k].append((r, v))
    return c, psg0, estados


def musica(m, n):
    """(cuadros, donde empieza lo que se repite, donde acaba): None si no se repite."""
    e = m.guarda()
    c, psg0, s = graba(m, 0x5383, n, 16000)
    m.recupera(e)
    for i, x in enumerate(s):
        if x[4] & 3 == 0 and i > 2:
            return c[:i + 30], psg0, None, i
    visto = {}
    for i, x in enumerate(s):
        if i > 4 and x in visto:
            return c, psg0, visto[x], i
        visto[x] = i
    return c, psg0, None, len(s)


def voz():
    """(muestras, segundos por muestra): 0x82FF da el principio y el final; el primer byte no se lee (0x8279 suma antes)."""
    a, b = F.w(0x82FF), F.w(0x8301)
    bits = [F.R[k] >> (7 - i) & 1 for k in range(a + 1, b) for i in range(8)]
    return bits


def mide_voz(m):
    """Lo que dura el grito en el emulador."""
    e = m.guarda()
    llama(m, 0x8268, 0)
    t = m.reloj
    m.hasta(BUCLE)
    d = (m.reloj - t) / 3579545
    m.recupera(e)
    return d


def mp3s(carpeta):
    import numpy as np
    import psg_sintesis as ps
    os.makedirs(carpeta, exist_ok=True)
    m = quieto()
    for n, f, que in MUSICAS:
        c, psg0, v, fin = musica(m, n)
        if v is None:
            s, dura = c, len(c)
            ps.a_mp3(ps.sintetiza(s, HZ, psg0), os.path.join(carpeta, "musica_%d_%s.mp3" % (n, f)))
        else:
            s = c[:fin] + c[v:fin]                                     # dos vueltas
            ps.a_mp3(ps.sintetiza(s, HZ, psg0), os.path.join(carpeta, "musica_%d_%s.mp3" % (n, f)), 120, HZ)
        print("musica_%d_%s.mp3 | %.1f s | %s | %s" % (n, f, len(s) / HZ, "una vuelta: %.1f s" % ((fin - v) / HZ) if v is not None else "no se repite", que))
    for n, f in RUIDOS:
        e = m.guarda()
        c, psg0, _ = graba(m, 0x8244, n, 90)
        m.recupera(e)
        for x in c[2:]:                                                # el canal C es solo suyo; fuera lo que toque el bucle
            x[:] = []
        ps.a_mp3(ps.sintetiza(c, HZ, psg0), os.path.join(carpeta, "ruido_%d_%s.mp3" % (n, f)))
        print("ruido_%d_%s.mp3 | %.1f s |" % (n, f, len(c) / HZ), [x for x in c if x][:1])
    b, d = voz(), mide_voz(m)
    x = np.repeat(np.array(b, dtype=np.float32) - 0.5, 1)
    t = np.arange(int(44100 * d)) * len(b) / (44100 * d)
    y = x[np.minimum(t.astype(int), len(b) - 1)] * 0.7
    y = np.concatenate([np.zeros(4410, np.float32), y, np.zeros(8820, np.float32)])
    ps.a_mp3(y, os.path.join(carpeta, "voz_grito.mp3"))
    print("voz_grito.mp3 | %.3f s de voz, %d bits, %.0f Hz" % (d, len(b), len(b) / d))


if __name__ == "__main__":
    mp3s(sys.argv[1] if len(sys.argv) > 1 else "work/web")
