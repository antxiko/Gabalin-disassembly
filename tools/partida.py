#!/usr/bin/env python3
"""La partida completa, repetida solo con las teclas de tools/partida.json: por cada vuelta del bucle principal (0x40F4), direccion (0 a 8), disparo y
GRAPH. Ninguna escritura en la memoria: lo unico que se hace es apretar y soltar.   Uso: python tools/partida.py"""
import json
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402
from jugador import Fin, Partida  # noqa: E402
from maquina import FINAL  # noqa: E402

FICHERO = os.path.join(os.path.dirname(os.path.abspath(__file__)), "partida.json")


def guarda(log):
    """Una letra por accion (A = 0, B = 1...) y detras, si son mas de una, cuantas vueltas."""
    o, i = [], 0
    while i < len(log):
        k = i
        while k < len(log) and log[k] == log[i]:
            k += 1
        o.append(chr(65 + log[i]) + (str(k - i) if k - i > 1 else ""))
        i = k
    t = "".join(o)
    with open(FICHERO, "w", encoding="utf-8", newline="\n") as f:
        json.dump({"que": "partida completa: letra = direccion + 9 x disparo + 18 x GRAPH, contando desde la A; el numero, vueltas del bucle",
                   "teclas": [t[k:k + 140] for k in range(0, len(t), 140)]}, f, indent=0)


def teclas():
    with open(FICHERO, encoding="utf-8") as f:
        t = "".join(json.load(f)["teclas"])
    return [ord(a) - 65 for a, n in re.findall(r"([A-Z\[\\\]^_`a-e])(\d*)", t) for _ in range(int(n or 1))]


def juega(cada=None):
    """Repite la partida. cada(partida, vuelta) se llama antes de cada vuelta. Devuelve (partida, camino): camino = [(vuelta, habitacion)]."""
    j = Partida()
    j.m.enciende()
    j.m.empieza()
    camino = [(0, j.hab)]
    fin = None
    for i, a in enumerate(teclas()):
        if cada:
            cada(j, i)
        try:
            j.paso(a % 9, a // 9 % 2, a // 18)
        except Fin as x:
            fin = x.args[0]
            break
        if j.hab != camino[-1][1]:
            camino.append((i + 1, j.hab))
    return j, camino, fin


if __name__ == "__main__":
    j, camino, fin = juega()
    print("%d vueltas, %d cuadros (%.1f minutos)" % (len(j.log), j.m.cuadro, j.m.cuadro / 59.9 / 60))
    print("termina en", {FINAL: "el final (0x88D8)"}.get(fin, fin), "con", j.fuerza, "de fuerza,", j.m.mem[0xC0C7], "bolas de cristal y", "%02X%02X%02X" % tuple(j.m.mem[0xC0B5:0xC0B8]), "puntos")
    print(len(set(h for _, h in camino)), "habitaciones distintas,", len(camino), "pasos:", " ".join("%d,%d" % h for _, h in camino))
