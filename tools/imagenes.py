#!/usr/bin/env python3
"""Las imagenes fijas y las animaciones sueltas, dibujadas desde la ROM con tools/pinta.py.   Uso: imagenes.py <carpeta>"""
import os
import sys

from PIL import Image, ImageDraw

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402
import pinta as P  # noqa: E402
import textos as T  # noqa: E402

FASE_COLOR = {7: 1, 3: 2, 9: 3, 10: 4, 14: 5, 5: 6, 11: 7, 13: 8}
JARDINES = [(1, (4, 7), (0, 7)), (2, (13, 6), (10, 6)), (3, (26, 6), (22, 6)), (4, (10, 7), (5, 7)), (5, (26, 0), (21, 0)), (6, (17, 7), (11, 7)), (8, (26, 7), (18, 7))]
ENEMIGOS = [(2, "raton"), (0, "murcielago"), (14, "escorpion"), (16, "arana"), (4, "calavera"), (10, "duende_hacha"), (8, "tijeras"), (20, "soldado"), (12, "pez_espada"), (13, "pez_espada_rojo"), (6, "esqueleto"), (22, "duende_rosa"), (18, "mano"),
            (24, "calvo"), (26, "peludo"), (28, "bigben"), (36, "tanque_verde"), (37, "tanque_gris"), (35, "jimmy"), (31, "hacha"), (32, "tijera"), (33, "bala"), (34, "bola_de_fuego")]


def reduce(im, n):
    return im.convert("RGB").resize((im.width // n, im.height // n), Image.BOX)


def mapa(d):
    fs = F.fases()
    im = Image.new("RGB", (8 * 192, 27 * 192), (0, 0, 0))
    for h, c in fs.items():
        t = P.habitacion(h, c, P.objetos_en(h)).convert("RGB")
        if c & 15 == 0:                                                # la ventana del juego empieza dos letras mas alla: esa franja es pared de la casa y no se ve
            t.paste((0, 0, 0), (0, 0, 16, 192) if h[1] else (176, 0, 192, 192))
            for v, y in ((-1, 0), (1, 176)):
                if fs.get((h[0] + v, h[1]), 1) & 15:
                    t.paste((0, 0, 0), (0, y, 192, y + 16))
        im.paste(t, (h[1] * 192, h[0] * 192))
    im.save(os.path.join(d, "mapa_casa.png"), optimize=True)
    reduce(im, 4).save(os.path.join(d, "mapa_casa_peq.png"), optimize=True)
    for n, a, b in JARDINES:
        t = P.rejilla([[F.caracter(y, a[1] * 24 + (4 if a[1] else 0) + x) for x in range(24)] for y in range(b[0] * 24 + 4, a[0] * 24 + 24)], P.juego(0)).convert("RGB")
        t.save(os.path.join(d, "jardin_fase_%d.png" % n), optimize=True)
        reduce(t, 2).save(os.path.join(d, "jardin_fase_%d_peq.png" % n), optimize=True)
    return im


def planos(d, im, en=False):
    """Un plano por fase: sus habitaciones, y donde lleva cada agujero y cada trampilla."""
    fs = F.fases()
    for c, n in FASE_COLOR.items():
        hs = [h for h, k in fs.items() if k & 15 == c]
        f0, f1, c0, c1 = min(h[0] for h in hs), max(h[0] for h in hs), min(h[1] for h in hs), max(h[1] for h in hs)
        filas = [f for f in range(f0, f1 + 1) if any(h[0] == f for h in hs)]
        t = Image.new("RGB", ((c1 - c0 + 1) * 192, len(filas) * 192), (0, 0, 0))
        dr = ImageDraw.Draw(t)
        for h in hs:
            x, y = (h[1] - c0) * 192, filas.index(h[0]) * 192
            t.paste(im.crop((h[1] * 192, h[0] * 192, h[1] * 192 + 192, h[0] * 192 + 192)), (x, y))
        for h in hs:
            x, y = (h[1] - c0) * 192, filas.index(h[0]) * 192

            def rot(px, py, s):
                w = dr.textlength(s) + 4
                px = min(px, x + 190 - w)
                dr.rectangle((px, py, px + w, py + 11), fill=(0, 0, 0))
                dr.text((px + 2, py), s, fill=(255, 255, 0))
            rot(x + 2, y + 2, "%d,%d" % h)
            for p in F.puertas():
                if p["de"] == h:
                    g = [(yy, xx) for yy, fila in enumerate(F.pantalla(*h)) for xx, v in enumerate(fila) if v >= 0xF8]
                    if g:
                        yy, xx = min(g)[0], min(q[1] for q in g)
                        gc = fs[p["a"]] & 15
                        if {v for fila in F.pantalla(*h) for v in fila if v >= 0xF8} == {0xF8}:      # el mismo dibujo que el suelo: no se ve
                            dr.rectangle((x + xx * 8, y + yy * 8, x + xx * 8 + 31, y + yy * 8 + 31), outline=(255, 0, 255))
                        rot(x + xx * 8, y + max(g)[0] * 8 + 8, "%s %d,%d%s" % (("to" if en else "a",) + p["a"] + ((" (garden)" if en else " (jardín)") if gc == 0 else "" if gc == c else (" (stage %d)" if en else " (fase %d)") % FASE_COLOR[gc],)))
                    break
            for q, quien, yy, xx in F.secretos():
                if q == h:
                    dr.rectangle((x + xx - 8, y + yy, x + xx + 7, y + yy + 15), outline=(255, 255, 0))
        t.save(os.path.join(d, "plano_fase_%d%s.png" % (n, "_en" * en)), optimize=True)
        reduce(t, 2).save(os.path.join(d, "plano_fase_%d%s_peq.png" % (n, "_en" * en)), optimize=True)


def objetos(d):
    for c, n in F.OBJETOS.items():
        if c < 0x30:
            f = F.dibujo_objeto(c)
            im = P.rejilla([[v or 0xF6 for v in f[:2]], [v or 0xF6 for v in f[2:]]], P.juego(3))
            hay = [(i % 2, i // 2) for i, v in enumerate(f) if v]
            im = im.crop((8 * min(x for x, _ in hay), 8 * min(y for _, y in hay), 8 * max(x for x, _ in hay) + 8, 8 * max(y for _, y in hay) + 8))
            im.resize((im.width * 4, im.height * 4), 0).save(os.path.join(d, "objeto_%s.png" % n))
    for k, (n, o) in enumerate((("hacha", None), ("revolver", 0x450), ("escopeta", 0x460), ("arma_grande", 0x470))):   # 0x72BA: el dibujo del nivel
        if o is None:
            im = P.rejilla([[0xD6, 0xD7]], P.juego(3))
        else:
            im = P.rejilla([[0, 1]], P.letras(P.R[0xA80 + o: 0xA90 + o], P.R[0x600 + o: 0x610 + o], 3))
        im.resize((64, 32), 0).save(os.path.join(d, "arma_%d_%s.png" % (k + 1, n)))


def enemigos(d):
    for n, nom in ENEMIGOS:
        base = 12 if n == 13 else n
        pasos = len(P.PASOS[base][0])
        cada = P.PASOS[base][1]
        tt = []
        for p in range(pasos):
            P.MONTAJE.setdefault(13, 4)
            P.PASOS.setdefault(13, P.PASOS[12])
            b = P.bicho(n, p)
            t = Image.new("RGB", (b.width * 4 + 16, b.height * 4 + 16), (94, 160, 220) if n in (16, 2, 20, 28, 24, 36, 10) else (60, 60, 70))
            P.pega(t, b, 8, 8, 4)
            tt.append(t)
        tt[0].save(os.path.join(d, "enemigo_%s.png" % nom))
        if pasos > 1:
            ms = max(40, round(cada * 1000 / 30 / 10) * 10)            # el bucle da unas 30 vueltas por segundo
            tt[0].save(os.path.join(d, "anim_%s.gif" % nom), save_all=True, append_images=tt[1:], duration=ms, loop=0)
    # el chico: ocho direcciones, dos pasos, y con cada arma
    im = Image.new("RGB", (8 * 40, 7 * 40), (252, 121, 120))
    for a in range(7):
        for q in range(8):
            t = Image.new("P", (16, 17), 16)
            t.putpalette(P.PAL)
            P.pinta_chico(t, 0, 0, q + 1, arma=[0, 1, 2, 3, 4, 6, 7][a])
            P.pega(im, t, q * 40 + 4, a * 40 + 3, 2)
    im.save(os.path.join(d, "chico_armas.png"))
    tt = []
    for pie in (0, 1):
        im = Image.new("RGB", (8 * 72, 72), (252, 121, 120))
        for q in range(8):
            t = Image.new("P", (16, 17), 16)
            t.putpalette(P.PAL)
            P.pinta_chico(t, 0, 0, q + 1, pie=pie)
            P.pega(im, t, q * 72 + 4, 2, 4)
        tt.append(im)
    tt[0].save(os.path.join(d, "anim_chico.gif"), save_all=True, append_images=tt[1:], duration=130, loop=0)


def pantallas(d):
    P.titulo().save(os.path.join(d, "titulo.png"))
    fs = F.fases()
    vistos = {}
    for h, p in T.carteles():
        if p in vistos:
            continue
        vistos[p] = h
        c = fs[h]
        im = P.cartel(h, p, c, P.panel(fase=FASE_COLOR[c & 15]), 1)
        im.save(os.path.join(d, "cartel_%04X.png" % p))
    h = (0, 1)
    P.rejilla([[0x40] + r + q for r, q in zip(F.pantalla(*h, P.objetos_en(h, False)), P.panel(fase=1))], P.juego(7)).save(os.path.join(d, "habitacion_dia.png"))
    P.rejilla([[0x40] + r + q for r, q in zip(F.pantalla(*h, P.objetos_en(h)), P.panel(fase=1, hora="22:00"))], P.juego_oscuro(7)).save(os.path.join(d, "habitacion_noche.png"))
    n = [[0x5F] * 32 for _ in range(24)]
    n[0x16B >> 5][11:20] = list(P.R[0x8953:0x895C])
    P.rejilla(n, P.juego(3)).save(os.path.join(d, "game_over.png"))


def creditos(d):
    """Todos los rotulos del final, uno detras de otro, en una tira."""
    r, _ = T.rotulos()
    im = P.rejilla([[0] * ((32 - len(t)) >> 1) + list(t) + [0] * (32 - len(t) - ((32 - len(t)) >> 1)) if ln is not None else [0] * 32 for _, ln, t in r], P.juego_titulo())
    im.save(os.path.join(d, "rotulos_final.png"))


if __name__ == "__main__":
    d = sys.argv[1] if len(sys.argv) > 1 else "work/web"
    os.makedirs(d, exist_ok=True)
    im = mapa(d)
    planos(d, im)
    planos(d, im, True)
    objetos(d)
    enemigos(d)
    pantallas(d)
    creditos(d)
    print(len(os.listdir(d)), "ficheros en", d)
