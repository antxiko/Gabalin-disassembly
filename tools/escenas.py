#!/usr/bin/env python3
"""Los GIF jugados: la partida de tools/partida.json repetida con sus teclas, y de ella los trozos donde sale cada cosa; mas la presentacion, el
GAME OVER, el continuar y el final, que salen solos.   Uso: escenas.py <carpeta>"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402
import partida as Q  # noqa: E402
from jugador import Partida  # noqa: E402
from maquina import FINAL_BUCLE, GAME_OVER, Maquina  # noqa: E402

HZ = 3579545 / 228 / 262
GRUPOS = {0: "murcielagos", 2: "ratones", 4: "calavera", 6: "esqueleto", 8: "tijeras", 10: "duende_hacha", 12: "pez_espada", 14: "escorpiones", 16: "arana", 20: "soldados", 22: "duende_rosa", 24: "calvos", 26: "peludos", 28: "bigben", 36: "tanque_verde", 37: "tanque_gris"}
LARGO = {28: 14, 24: 12, 26: 12, 36: 10, 37: 10}


class Cinta:
    """Junta fotos y las guarda al ritmo del MSX: cada una dura los cuadros que ha estado."""

    def __init__(self, m, cada=4):
        self.m, self.cada, self.f, self.t = m, cada, [], []

    def foto(self, fuerza=False):
        c = self.m.cuadro
        if fuerza or not self.t or c - self.t[-1] >= self.cada:
            b = self.m.indices()
            if self.f and self.f[-1] == b:
                return
            self.f.append(b)
            self.t.append(c)

    def corre(self, n, paso=4):
        for _ in range(n // paso):
            self.foto()
            self.m.cuadros(paso)

    def guarda(self, ruta, caja=None):
        from maquina import imagen
        self.t.append(max(self.m.cuadro, self.t[-1] + self.cada))
        ims = [imagen(b) for b in self.f]
        if caja:
            ims = [i.crop(caja) for i in ims]
        # los tiempos de un GIF van en centesimas: se reparte el resto
        ms, resto = [], 0.0
        for a, b in zip(self.t, self.t[1:]):
            x = (b - a) * 100 / HZ + resto
            k = max(2, round(x))
            resto = x - k
            ms.append(min(k, 600) * 10)
        ims[0].save(ruta, save_all=True, append_images=ims[1:], duration=ms, loop=0, optimize=False)
        print("%-34s %4d fotos  %5.1f s  %6d bytes" % (os.path.basename(ruta), len(ims), sum(ms) / 1000, os.path.getsize(ruta)), flush=True)


def ventanas():
    """La partida, mirada: por vuelta, habitacion, grupos vivos, si es de noche, cuadro, arma y lo que se coge."""
    h = []

    def mira(j, i):
        m = j.m
        g = frozenset(k for k in GRUPOS if m.mem[0xC034 + k]) if m.mem[0xC0B4] else frozenset()
        h.append((j.hab, g, m.mem[0xC0B1] == 1, m.cuadro, j.arma, m.mem[0xC006]))
    j, _, _ = Q.juega(mira)
    return h


def elige(h):
    """Por cada grupo, la primera vez que se le ve de dia: (vuelta en que empieza, vuelta en que acaba, nombre)."""
    o = []
    for g, nom in GRUPOS.items():
        for noche in (False, True):
            ini = [i for i in range(1, len(h)) if g in h[i][1] and (g not in h[i - 1][1] or h[i - 1][0] != h[i][0]) and h[i][2] == noche]
            mejor = None
            for i in ini:
                k = i
                while k < len(h) and g in h[k][1] and h[k][0][1] == h[i][0][1] and h[k][3] - h[i][3] < LARGO.get(g, 8) * HZ:
                    k += 1
                if mejor is None or h[k - 1][3] - h[i][3] > h[mejor[1] - 1][3] - h[mejor[0]][3] + 60:
                    mejor = (i, k)
            if mejor:
                o.append((max(0, mejor[0] - 6), min(len(h), mejor[1] + 20), "jugada_" + nom))
                break
    return o


def jugadas(d):
    h = ventanas()
    vs = elige(h)
    # el jardin de la fase 1, entero; la primera habitacion; y lo de la noche
    p = next(i for i, x in enumerate(h) if x[5] == 0)
    q = next(i for i in range(p, len(h)) if h[i][5] != 0)
    vs += [(p, q, "jugada_jardin"), (0, next(i for i, x in enumerate(h) if x[0] == (2, 0)), "jugada_principio")]
    n = next((i for i, x in enumerate(h) if x[2]), None)
    if n:
        vs.append((n - 60, n + 60, "jugada_anochece"))
        a = next((i for i in range(n, len(h)) if not h[i][2]), None)
        if a:
            vs.append((a - 60, a + 60, "jugada_amanece"))
    vs.append((len(h) - 150, len(h), "jugada_jimmy"))
    vs.sort()
    cintas = {}

    def cada(j, i):
        for v in vs:
            if v[0] <= i < v[1]:
                cintas.setdefault(v[2], Cinta(j.m, 6 if v[1] - v[0] > 900 else 4)).foto()
            elif i == v[1]:
                cintas[v[2]].guarda(os.path.join(d, v[2] + ".gif"))
        # un agujero y el espejo: se graban en una copia, cuadro a cuadro
        if i in caidas:
            e = j.m.guarda()
            j.m.pulsa()
            c = Cinta(j.m)
            a = acciones[i]
            j.m.pulsa(*__import__("jugador").DIRS[a % 9])
            c.corre(caidas[i][1])
            c.guarda(os.path.join(d, caidas[i][0] + ".gif"))
            j.m.recupera(e)
    acciones = Q.teclas()
    b = [i for i in range(1, len(h)) if h[i][0][1] != h[i - 1][0][1] and abs(h[i][3] - h[i - 1][3]) > 200]
    caidas = {b[0] - 1: ("jugada_agujero", 420)}
    esp = next((i for i in range(1, len(h)) if h[i][0] == (26, 4) and h[i - 1][0] == (4, 0)), None)
    if esp:
        caidas[esp - 1] = ("jugada_espejo", 900)
    j, _, _ = Q.juega(cada)
    for v in vs:
        if v[1] >= len(h):
            cintas[v[2]].guarda(os.path.join(d, v[2] + ".gif"))
    # el final, seguido
    c = Cinta(j.m, 6)
    c.corre(12000, 6)
    c.guarda(os.path.join(d, "final.gif"))


def sueltas(d):
    m = Maquina()
    m.enciende()
    while not m.vr[1] & 0x40:
        m.cuadros(1)
    c = Cinta(m)
    c.corre(1100)
    c.guarda(os.path.join(d, "presentacion.gif"))
    # sin fuerza: se deja al chico entre los murcielagos... la fuerza se baja escribiendo en la memoria, y se dice en la web
    for nom, teclas, n in (("game_over", (), 700), ("continuar", ("espacio", "arriba", "izquierda"), 1100)):
        j = Partida()
        j.m.enciende()
        j.m.empieza()
        j.m.mem[0xDB08] = 0
        j.m.mem[0xC032] = 1
        j.m.pulsa(*teclas)
        c = Cinta(j.m)
        for k in range(n // 4):
            c.foto()
            j.m.cuadros(4)
            if j.m.w(0xC032) & 255 == 0 and teclas and j.m.mem[0xDB08] == 0x50:
                j.m.pulsa()
        c.guarda(os.path.join(d, nom + ".gif"))


if __name__ == "__main__":
    d = sys.argv[1] if len(sys.argv) > 1 else "work/web"
    os.makedirs(d, exist_ok=True)
    sueltas(d)
    jugadas(d)
