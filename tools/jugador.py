#!/usr/bin/env python3
"""Juega la partida entera solo con las teclas. Un buscador prueba en una copia de la maquina unas cuantas jugadas cortas, se queda con la mejor y
la hace en la partida; lo que se guarda (tools/partida.json) son las teclas de cada vuelta del bucle principal (0x40F4), y nada mas.

    python tools/jugador.py [semilla]        busca y guarda en work/partida_nueva.json
La que se guarda se busco por tramos, asi que otra pasada da otra partida. Repetir la guardada: tools/partida.py"""
import heapq
import json
import os
import random
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402
from maquina import BUCLE, GAME_OVER, FINAL, SIN_FUERZA, Maquina  # noqa: E402

DIRS = [(), ("arriba",), ("arriba", "derecha"), ("derecha",), ("abajo", "derecha"), ("abajo",), ("abajo", "izquierda"), ("izquierda",), ("arriba", "izquierda")]
DELTA = [(0, 0), (-1, 0), (-1, 1), (0, 1), (1, 1), (1, 0), (1, -1), (0, -1), (-1, -1)]
CARTEL = 0x8D2B
# por cada bandera de 0xC034: (puntero a sus sprites, sprites por bicho, bichos); los que se pueden matar
GRUPO = {0: (0xC063, 1, 10), 2: (0xC067, 1, 4), 4: (0xC06B, 2, 1), 6: (0xC06F, 2, 1), 8: (0xC073, 2, 1), 10: (0xC077, 2, 1), 12: (0xC07B, 4, 1), 14: (0xC07F, 2, 4),
         16: (0xC083, 2, 1), 18: (0xC087, 1, 1), 20: (0xC08B, 3, 4), 22: (0xC08F, 3, 1), 24: (0xC093, 3, 4), 26: (0xC097, 4, 4), 28: (0xC09B, 8, 1),
         35: (0xC0A9, 3, 1), 36: (0xC0AB, 6, 1), 37: (0xC0AD, 6, 1)}
FUERZA_DE = {4: 0xE33A, 6: 0xE338, 8: 0xE346, 10: 0xE34F, 12: 0xE328, 16: 0xE364, 22: 0xE370, 24: 0xE39B, 26: 0xE3B9, 28: 0xE3BE, 36: 0xE3C9, 37: 0xE3C9}


class Fin(Exception):
    pass


class Partida:
    def __init__(self, m=None):
        self.m = m or Maquina()
        self.log = []                                                  # una letra por vuelta
        self.cartel = 0

    # --- una vuelta del bucle con esas teclas: d = direccion del mando (0-8), f = disparo, g = GRAPH
    def paso(self, d, f=0, g=0, log=None):
        m = self.m
        m.pulsa(*(DIRS[d] + (("espacio",) if f else ()) + (("graph",) if g else ())))
        (self.log if log is None else log).append(d + 9 * f + 18 * g)
        r = m.hasta(BUCLE, CARTEL, SIN_FUERZA, GAME_OVER, FINAL, tope=3000)
        while r == CARTEL:                                             # el cartel espera el disparo: se suelta y se aprieta
            m.pulsa()
            m.cuadros(2)
            m.pulsa("espacio")
            m.hasta(0x8D31, tope=100)
            m.pulsa()
            r = m.hasta(BUCLE, CARTEL, SIN_FUERZA, GAME_OVER, FINAL, tope=3000)
        if r != BUCLE:
            raise Fin(r)

    fuerza = property(lambda s: int("%X%02X" % (s.m.mem[0xDB07] & 15, s.m.mem[0xDB08])))
    y = property(lambda s: s.m.mem[0xDAFB])
    x = property(lambda s: s.m.mem[0xDAFC])
    hab = property(lambda s: F.hab(s.m.w(0xDAF7)))
    arma = property(lambda s: s.m.mem[0xC01E])

    def viva(self, g):
        return self.m.mem[0xC034 + g] != 0

    def bichos(self, g):
        """[(y, x)] de los que quedan de un grupo: el centro."""
        p, k, n = GRUPO[g]
        a, o = self.m.w(p), []
        if g == 6:
            n = 1
        solo = {24: 0xE391, 26: 0xE3B8}.get(g)                         # de los cuatro, el de verdad
        for i in range(n) if solo is None else [self.m.mem[solo]]:
            q = a + 5 * k * i
            y, x = self.m.mem[q + 1], self.m.mem[q + 2]
            if y < 0xC8:
                o.append((y + (8 if k < 4 else 16), x + (8 if k < 4 else 16)))
        return o

    def vida(self, g):
        a = FUERZA_DE.get(g)
        if g == 14:
            return sum(self.m.mem[0xE35C + i] + 1 for i in range(4) if self.m.mem[self.m.w(0xC07F) + 10 * i + 1] < 0xC8)
        return self.m.mem[a] + 1 if a and self.viva(g) else 10 * len(self.bichos(g)) if self.viva(g) else 0


def libre_c(v):
    return 0xCE <= v <= 0xE6 or v > 0xEF


class Terreno:
    """Donde cabe el chico, a partir de lo pintado (0xD7C5)."""

    def __init__(self, p, agujeros=False):
        t = bytes(p.m.mem[0xD7C5:0xD7C5 + 0x300])
        self.t = t
        ok = [libre_c(v) for v in t]
        self.ok = ok

        def cabe(y, x):
            if not (8 <= y < 176 and 8 <= x < 184):
                return False
            for dy, dx in ((2, 0), (13, 0), (2, 15), (13, 15), (0, 2), (0, 13), (15, 2), (15, 13)):
                if not ok[(y + dy >> 3) * 32 + (x + dx >> 3)]:
                    return False
            return agujeros or not all(t[(y + a >> 3) * 32 + (x + b >> 3)] >= 0xF8 for a, b in ((2, 2), (2, 13), (13, 13), (13, 2)))
        self.cabe = [[cabe(y, x) for x in range(192)] for y in range(192)]

    def en(self, y, x):
        return self.t[(y >> 3) * 32 + (x >> 3)] if 0 <= y < 192 and 0 <= x < 256 else 0

    def campo(self, metas, lento=4):
        """Distancia en vueltas desde cada punto a la meta mas cercana."""
        inf = 10 ** 6
        d = [[inf] * 192 for _ in range(192)]
        q = []
        for y, x in metas:
            if 0 <= y < 192 and 0 <= x < 192 and d[y][x]:
                d[y][x] = 0
                q.append((0, y, x))
        heapq.heapify(q)
        while q:
            c, y, x = heapq.heappop(q)
            if c > d[y][x]:
                continue
            for dy, dx in DELTA[1:]:
                yy, xx = y + dy, x + dx
                if 0 <= yy < 192 and 0 <= xx < 192 and self.cabe[yy][xx]:
                    n = c + (lento if self.en(yy + 8, xx + 8) == 0xE6 else 1)
                    if n < d[yy][xx]:
                        d[yy][xx] = n
                        heapq.heappush(q, (n, yy, xx))
        return d

    def puntos(self):
        return [(y, x) for y in range(192) for x in range(192) if self.cabe[y][x]]

    def metas_objeto(self, codigos):
        return [(y, x) for y, x in self.puntos() if self.en(y + 8, x + 8) in codigos]

    def metas_agujero(self):
        return [(y, x) for y, x in self.puntos() if all(self.en(y + a, x + b) >= 0xF8 for a, b in ((2, 2), (2, 13), (13, 13), (13, 2)))]

    def metas_paso(self, lado):
        v = F.PASO[lado]
        vs = (v, v - 4)
        o = []
        for y, x in self.puntos():
            q = {"arriba": ((y - 1, x), (y - 1, x - 8)), "abajo": ((y + 16, x), (y + 16, x - 8)), "izquierda": ((y + 24, x - 1), (y + 16, x - 1)),
                 "derecha": ((y + 24, x + 16), (y + 16, x + 16))}[lado]
            if any(self.en(a, b) in vs for a, b in q):
                o.append((y, x))
        return o


class Jugador(Partida):
    def __init__(self, semilla=1, m=None):
        super().__init__(m)
        self.az = random.Random(semilla)
        self.n_pruebas, self.largo, self.hace, self.voz = 22, 48, 16, True

    def jugada(self, campo, tira, cerca=None):
        """Una jugada al azar: hacia abajo por el campo, con desvios y disparos. Devuelve la lista de acciones, que se decide sobre la marcha."""
        az = self.az
        modo = az.random()
        desvio = 0 if modo < 0.3 else az.choice((0.15, 0.4, 0.8))
        acc = []
        d, resto, f_ant = 0, 0, 0
        ptira = az.choice((0.05, 0.3, 0.6)) if tira else 0
        fijo = az.randrange(0, 9) if az.random() < 0.35 else None
        t0 = az.randrange(8, 40)
        for i in range(self.largo):
            if resto <= 0:
                y, x = self.y, self.x
                if fijo is not None and i < t0:
                    d, resto = fijo, 8
                elif az.random() < desvio:
                    d, resto = az.randrange(0, 9), az.randrange(4, 16)
                else:
                    a, d, resto = campo[y][x] if y < 192 and x < 192 else 10 ** 6, 0, 2
                    ops = list(range(1, 9))
                    az.shuffle(ops)
                    for k in ops:
                        yy, xx = y + DELTA[k][0], x + DELTA[k][1]
                        if 0 <= yy < 192 and 0 <= xx < 192 and campo[yy][xx] < a:
                            a, d = campo[yy][xx], k
                    if a >= 10 ** 6:
                        d = az.randrange(1, 9)
                        resto = 6
            f = 0
            if tira and not f_ant and az.random() < ptira:
                f = 1
            f_ant = f
            resto -= 1
            acc.append(d + 9 * f)
            self.paso(d, f, log=acc_basura)
            if self.fin_jugada():
                break
        return acc

    def fin_jugada(self):
        return self.meta_cumplida() or not self.dentro()

    def busca(self, campo_f, meta, valor, tira, tope=6000, nombre="", dano=15.0, dentro=None, crece=6, paciencia=40):
        """Avanza hasta que meta() sea cierta. campo_f() da el campo de distancias; valor(), lo que falta (menos es mejor)."""
        m = self.m
        self.meta_cumplida = meta
        hh = self.hab
        self.dentro = dentro or (lambda: self.hab == hh)
        n0 = len(self.log)
        atasco = 0
        mejor_v = None
        while not meta():
            if len(self.log) - n0 > tope:
                raise RuntimeError("no llego: %s en %s" % (nombre, self.hab))
            campo = campo_f()
            e = m.guarda()
            f0, h0 = self.fuerza, self.hab
            ops = []
            n = self.n_pruebas * (1 + min(atasco, crece))
            for k in range(n):
                vivo = True
                try:
                    acc = self.jugada(campo, tira)
                except Fin:
                    vivo = False
                if vivo:
                    v = -500 + len(acc) * 0.5 if meta() else valor(campo) if self.dentro() else 5000
                    v += dano * max(0, f0 - self.fuerza) - 1.0 * max(0, self.fuerza - f0) + (3000 if self.fuerza <= 0 else 0)
                    ops.append((v, k, acc, meta()))
                m.recupera(e)
                if ops and ops[-1][3] and self_dano(f0, ops[-1]) and k >= 5:
                    break
            if not ops:
                atasco += 1
                if atasco > 12:
                    raise RuntimeError("sin salida: %s en %s" % (nombre, self.hab))
                continue
            v, _, acc, ya = min(ops)
            self.decide = getattr(self, "decide", 0) + 1
            if self.voz and self.decide % 25 == 0:
                print("        ... %s: %d vueltas, valor %.0f, atasco %d, fuerza %d, en (%d, %d)" % (nombre, len(self.log) - n0, v, atasco, self.fuerza, self.y, self.x), flush=True)
            for a in acc if ya else acc[:self.hace]:
                self.paso(a % 9, a // 9 % 2, a // 18)
                if meta():
                    break
            if mejor_v is None or v < mejor_v - 2:
                mejor_v, atasco = v, 0
            else:
                atasco += 1
                if atasco > paciencia:
                    raise RuntimeError("atascado: %s en %s" % (nombre, self.hab))

    # ------------------------------------------------------------ lo que se le puede pedir
    def dice(self, *t):
        if self.voz:
            print("%6d vueltas %7d cuadros  fuerza %3d  arma %d  %s " % (len(self.log), self.m.cuadro, self.fuerza, self.arma, self.hab), *t, flush=True)

    def elige(self, arma):
        """GRAPH hasta que el arma sea esa."""
        for _ in range(90):
            if self.arma == arma:
                self.dice("arma elegida")
                return
            self.paso(0, 0, int(self.m.mem[0xC02B] == 0))              # con un arma en el aire no se cambia
            self.paso(0, 0, 0)
        raise RuntimeError("no hay arma %d" % arma)

    def ve(self, lado):
        h = self.hab
        t = Terreno(self)
        c = t.campo(t.metas_paso(lado))
        di = {"arriba": 1, "derecha": 3, "abajo": 5, "izquierda": 7}[lado]
        met = t.metas_paso(lado)
        assert met, (h, lado, "no hay paso")
        # pasada la meta, empuja
        for y, x in met:
            yy, xx = y + DELTA[di][0], x + DELTA[di][1]
            if 0 <= yy < 192 and 0 <= xx < 192:
                c[yy][xx] = min(c[yy][xx], -1)
        dest = (h[0] + F.LADOS[lado][0], h[1] + F.LADOS[lado][1])
        self.busca(lambda: c, lambda: self.hab == dest, lambda k: k[self.y][self.x], self.arma > 0, nombre="ir " + lado)
        self.dice("<-", h, lado)

    def coge(self, cod):
        dib = [v for v in F.dibujo_objeto(cod) if v]
        t = Terreno(self)
        met = t.metas_objeto(dib)
        aqui = self.m.w(0xDAF7) + 0x12C & 0xFFFF
        if not any(self.m.w(a) == aqui and self.m.mem[a + 2] == cod for a in range(0xDBE4, 0xDBE4 + 36 * 5, 5)):
            self.dice("ya estaba cogido:", F.OBJETOS[cod])             # se pisa sin querer peleando
            return
        assert met, (self.hab, "no veo", hex(cod))
        c = t.campo(met)
        n = lambda: sum(1 for v in bytes(self.m.mem[0xD7C5:0xDAC5]) if v in dib)  # noqa: E731
        n0, h = n(), self.hab
        self.busca(lambda: c, lambda: self.hab == h and n() < n0, lambda k: k[self.y][self.x], self.arma > 0, nombre="coger %02X" % cod)
        self.dice("cogido", F.OBJETOS[cod])

    def agujero(self):
        h = self.hab
        t = Terreno(self, True)
        met = t.metas_agujero()
        assert met, (h, "no hay agujero")
        c = t.campo(met)
        dest = next(q["a"] for q in F.puertas() if q["de"] == h)
        self.busca(lambda: c, lambda: self.hab == dest, lambda k: k[self.y][self.x], self.arma > 0, nombre="agujero")
        self.dice("<-", h, "agujero")

    def mata(self, g, **k):
        """Acaba con un grupo: se acerca a ponerse en linea con el bicho mas cercano."""
        if not self.viva(g):
            return
        t, h = Terreno(self), self.hab
        alc = {0: 16, 1: 18, 7: 18}.get(self.arma, 60)

        def futuro():
            """Los calvos dan siempre la misma vuelta: donde va a estar el de verdad de aqui a un rato."""
            e, o = self.m.guarda(), []
            try:
                for i in range(64):
                    self.paso(0, log=acc_basura)
                    if i % 4 == 3 and abs(self.bichos(g)[0][0] - self.y - 8) + abs(self.bichos(g)[0][1] - self.x - 8) < i + 24:
                        o.append(self.bichos(g)[0])
            except (Fin, IndexError):
                pass
            self.m.recupera(e)
            return o or self.bichos(g)

        def campo():
            met = []
            for by, bx in futuro() if g == 24 else self.bichos(g):
                for r in range(12, alc, 4):
                    for dy, dx in DELTA[1:]:
                        y, x = by - 8 + dy * r, bx - 8 + dx * r
                        if 0 <= y < 192 and 0 <= x < 192 and t.cabe[y][x] and t.en(y + 8, x + 8) != 0xE6:
                            met.append((y, x))
            return t.campo(met) if met else t.campo([(y, x) for y, x in t.puntos() if t.en(y + 8, x + 8) != 0xE6])
        n, self.n_pruebas, self.largo = self.n_pruebas, 40, 72
        self.busca(campo, lambda: self.hab == h and not self.viva(g), lambda c: 12 * self.vida(g) + 0.15 * min(300, c[self.y][self.x]), True, nombre="matar %d" % g, tope=12000, dano=15.0,
                   **(dict(crece=2, paciencia=500) if g >= 22 else {}))
        self.n_pruebas, self.largo = n, 48
        self.dice("grupo", g, "acabado")

    def pasillo(self):
        """Los jardines: subir hasta el tunel del final."""
        h0 = self.hab

        def campo():
            t = Terreno(self, True)
            met = t.metas_agujero()
            if met:
                return t.campo(met)
            met = [(y, x) for y in range(8, 80) for x in range(192) if t.cabe[y][x]]
            alto = min([y for y, x in met] or [8])
            c = t.campo([(y, x) for y, x in met if y == alto] or [(8, 96)])
            return c

        def avance():
            f = self.m.w(0xDAF7) // 49 * 24 - self.m.mem[0xC001]
            return f

        fin = lambda: self.m.mem[0xC006] != 0  # noqa: E731
        jefe = lambda: next((g for g in (36, 37) if self.viva(g)), 0)  # noqa: E731
        self.busca(campo, lambda: fin() or jefe(), lambda c: 8 * avance() + self.y, self.arma > 0, nombre="pasillo", tope=20000, dentro=lambda: self.hab[1] in (h0[1], h0[1] - 1, h0[1] + 1))
        if jefe():
            self.mata(jefe())
            self.busca(campo, fin, lambda c: c[self.y][self.x], self.arma > 0, nombre="al tunel")
        self.dice("fin del pasillo")


    def espejo(self):
        """0x5160: con las siete bolas, pegado al espejo de la habitacion 4,0."""
        c = Terreno(self).campo([(0xA0, 0x1C)])
        self.busca(lambda: c, lambda: self.hab == (26, 4), lambda k: k[self.y][self.x], self.arma > 0, nombre="espejo", dentro=lambda: self.hab in ((4, 0), (26, 4)))
        self.dice("al otro lado del espejo")

    def jimmy(self):
        """Tocar a Jimmy, sin disparar: el arma se lo llevaria."""
        c = Terreno(self).campo([(y, x) for by, bx in [(88, 96)] for y in range(by - 6, by + 7) for x in range(bx - 6, bx + 7)])
        for _ in range(600):
            y, x = self.y, self.x
            k = min(range(1, 9), key=lambda q: c[y + DELTA[q][0]][x + DELTA[q][1]])
            self.paso(k)


acc_basura = []


def self_dano(f0, op):
    return op[0] < -400


# el camino, sacado de las tablas (tools/formatos.py): por tramos, que hacer en cada habitacion. i d a b = salir por un lado; o = el agujero o la
# trampilla; mN = acabar con el grupo N; una pareja de cifras = coger ese objeto; wN = elegir el arma N; P = el jardin entero
RUTA = """
i i a a o 10 0C 04 o a d d o P 2C b m2 d 00 o
b i i i b d d o P 2C d d m12 10 d m2 a 00 o
a i a d o P d a d o 04 0C 04 o i m4 2C d b m16 10 b i m22 o 04 0C 0C 0C 04 o b 00 o
a i a a o 0C 0C 0C 0C 0C o b b i a a o P b b m10 28 a a d m12 2C b m0 0C d m10 b m16 00 o
d a m10 0C d a a i m16 0C b i i i m4 a o P a m0 04 i m4 2C i m16 10 w7 b m24 d 00 o
w4 a a d b m8 24 w4 a i i a i o P i b m8 0C b b o 0C o d m14 0C b m8 20 d d m16 2C d m8 0C b d a a d m0 0C a m16 0C i a w6 m26 a 00 o
w4 a m8 0C a m10 0C d d a i i m10 0C i m4 0C i i m10 14 b d d m8 0C m12 1C b b m6 m4 0C o a 0C 18 o
a a i i a d d d d d b b d b i b b m6 0C i a i m8 0C b m10 i m6 0C i m14 2C d a i a a w5 m28 i 00 o
o o o o i i i i E w4 m2 i m4 i m16 i m8 a m6 a m10 d d m14 d m22 b w7 m24 i w6 m26 i o w4 P a w5 m28 a J
"""
LADO = {"i": "izquierda", "d": "derecha", "a": "arriba", "b": "abajo"}


def haz(j, orden):
    if orden in LADO:
        j.ve(LADO[orden])
    elif orden == "o":
        j.agujero()
    elif orden == "P":
        j.pasillo()
    elif orden == "E":
        j.espejo()
    elif orden == "J":
        j.jimmy()
    elif orden[0] == "m":
        j.mata(int(orden[1:]))
    elif orden[0] == "w":
        j.elige(int(orden[1:]))
    else:
        j.coge(int(orden, 16))


if __name__ == "__main__":
    j = Jugador(int(sys.argv[1]) if len(sys.argv) > 1 else 1)
    j.m.enciende()
    j.m.empieza()
    try:
        for o in RUTA.split():
            haz(j, o)
    except Fin as x:
        print("acaba en 0x%04X" % (x.args[0] or 0))
    with open(os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))), "work", "partida_nueva.json"), "w", encoding="utf-8") as f:
        json.dump(j.log, f)
