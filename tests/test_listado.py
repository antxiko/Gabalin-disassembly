"""Lo que se puede comprobar leyendo la ROM y el listado, sin emulador, numpy ni PIL. Hace falta haber hecho `make listado`."""
import hashlib
import json
import os
import re
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import formatos as F  # noqa: E402
import textos as T  # noqa: E402

R = F.R


def instrucciones():
    o = {}
    with open(os.path.join(RAIZ, "src", "gabalin.asm"), encoding="utf-8") as f:
        for ln in f:
            m = re.match(r"^\t(\S.*?)\s*;([0-9a-f]{4})\b(.*)$", ln)
            if m and not m.group(1).startswith("def"):
                o[int(m.group(2), 16)] = (re.sub(r"\s+", " ", m.group(1)), ";" in m.group(3))
    return o


I = instrucciones()


class Rom(unittest.TestCase):
    def test_volcado(self):
        self.assertEqual((len(R), hashlib.sha1(R).hexdigest()), (65536, "e4d61ee74867066b04b0f6aba35d98d72665e6e0"))
        self.assertEqual((R[0x4000:0x4004], set(R[:0x600])), (b"AB\x10\x40", {0xC9}))

    def test_ultimo_byte(self):
        """0xFFFF es el unico byte en que difiere el otro volcado: aqui 0xF0 y alli 0x00. Los 63 de delante son 0x00."""
        self.assertEqual((R[0xFFFF], set(R[0xFFC0:0xFFFF])), (0xF0, {0}))

    def test_cifras(self):
        self.assertEqual(len(I), 8159)
        self.assertGreater(sum(c for _, c in I.values()) / len(I), 0.44)

    def test_cobertura(self):
        with open(os.path.join(RAIZ, "work", "gabalin.trace.json")) as f:
            self.assertEqual(json.load(f)["report"]["code_bytes"], 17319)


class Casa(unittest.TestCase):
    def test_tablas(self):
        self.assertEqual((len(F.puertas()), len(F.enemigos()), len(F.objetos()), len(F.premios()), len(F.secretos())), (60, 186, 35, 113, 10))
        self.assertEqual(len(F.fases()), 215)

    def test_bolas(self):
        """Siete bolas de cristal: seis puestas y la de la fase 4, que la suelta la arana."""
        b = [h for h, c, *_ in F.objetos() if c == 0] + [h for h, _, c, *_ in F.premios() if c == 0]
        self.assertEqual(sorted(b), [(2, 2), (3, 5), (4, 5), (11, 2), (11, 4), (12, 5), (20, 0)])

    def test_secretos(self):
        """Los diez puntos secretos dan un frasco."""
        for h, _, _, _ in F.secretos():
            self.assertIn((h, 0, 8), [p[:3] for p in F.premios()])

    def test_llaves(self):
        """Siete llaves y siete puertas cerradas."""
        n = sum(c == 0x2C for _, c, *_ in F.objetos()) + sum(p[2] == 0x2C for p in F.premios())
        self.assertEqual((n, sum(F.salida(h, d) == "llave" for h in F.fases() for d in F.LADOS)), (7, 7))

    def test_trampillas_invisibles(self):
        """La letra 0xF8 es trampilla y tiene el mismo dibujo y los mismos colores que la del suelo, 0xF2: once habitaciones con una que no se ve."""
        p, c = F.juego_de_letras(False)
        self.assertEqual((p[0xF8 * 8: 0xF9 * 8], c[0xF8 * 8: 0xF9 * 8]), (p[0xF2 * 8: 0xF3 * 8], c[0xF2 * 8: 0xF3 * 8]))
        con = {q["de"] for q in F.puertas()}
        h = [x for x, k in F.fases().items() if k & 15 and x in con and {v for f in F.pantalla(*x) for v in f if v >= 0xF8} == {0xF8}]
        self.assertEqual(sorted(h), [(0, 6), (2, 5), (4, 6), (6, 1), (8, 4), (12, 4), (15, 0), (19, 4), (21, 2), (24, 1), (26, 1)])

    def test_jimmy_sin_salida(self):
        self.assertEqual([F.salida((24, 5), d) for d in F.LADOS], [None] * 4)
        self.assertNotIn((24, 5), [p["de"] for p in F.puertas()])

    def test_grupos(self):
        u = {g for _, g in F.enemigos()}
        self.assertEqual([g for g in range(38) if g not in u], [3, 5, 7, 9, 11, 15, 17, 19, 21, 23, 25, 27, 29])
        self.assertEqual(max(R[0xA000:0xBF33]), 185)


class Codigo(unittest.TestCase):
    def test_trampas_de_la_ram(self):
        """0xFFFD y 0xFFFE se leen una vez cada una y solo las escribe, a cero, el arranque."""
        for d, lee, esc in ((0xFFFD, 0x410F, 0x4018), (0xFFFE, 0x7F40, 0x4015)):
            q = [a for a, (t, _) in I.items() if "(0%04xh)" % d in t]
            self.assertEqual(q, [esc, lee])

    def test_tanque_verde_pega_dos_veces(self):
        self.assertEqual([I[a][0] for a in (0x7CC5, 0x7CC7, 0x7CCA, 0x7CCC)], ["ld a,09ch", "call recibe", "ld a,09ch", "call suma_fuerza"])
        self.assertEqual([I[a][0] for a in (0x7D4D, 0x7D4F, 0x7D52)], ["ld a,09ch", "call recibe", "ret"])

    def test_continuar(self):
        self.assertEqual([I[a][0] for a in (0x84BD, 0x84C3, 0x84C6)], ["call lee_disparo", "call lee_mando", "cp 008h"])

    def test_restos(self):
        """El principio de los rotulos del final esta dos veces, y tres trozos acabados en "GOB"."""
        self.assertEqual(R[0x27C1:0x2895], R[0x2895:0x2969])
        self.assertEqual([m.start() for m in re.finditer(b"GOB", R)], [0x3FFA, 0x8E79, 0x8F56, 0x8F62, 0x8FC5, 0xFD80])
        self.assertEqual([m.start() for m in re.finditer(b"GOBLIN", R)], [0x3FFA, 0xFD80])


class Textos(unittest.TestCase):
    def test_traducciones(self):
        with open(os.path.join(RAIZ, "tools", "traducciones.tsv"), encoding="utf-8") as f:
            t = [ln.rstrip("\n").split("\t") for ln in f][1:]
        self.assertTrue(all(len(x) == 4 and all(x) for x in t))
        d = {int(x[0], 16): x for x in t}
        lisa = lambda s: re.sub(r"[ ー-]", "", s)                      # noqa: E731
        for _, p in T.carteles():
            self.assertTrue(lisa("".join(T.lee(f) for f in T.cartel(p)["filas"])).startswith(lisa(d[p][1])), hex(p))
        for p, ln, b in T.rotulos()[0]:
            if ln is not None:
                self.assertEqual(d[p][1], T.credito(b))
        for x in t:
            self.assertFalse(re.search(r"[ぁ-んァ-ヶ]", x[2] + x[3]), x)

    def test_quien_firma(self):
        s = [T.credito(b) for _, ln, b in T.rotulos()[0] if ln is not None]
        self.assertEqual((s[0], s[-2], s[-3], s[-1]), ("CONGRATURATIONS !", "©1987 PONY INC.", "PONY INCORPORATION", "THE END"))

    def test_sin_nombre_de_otros(self):
        for d in ("src", "tools", "tests"):
            for n in os.listdir(os.path.join(RAIZ, d)):
                if n.endswith((".asm", ".py", ".notes", ".tsv", ".c", ".entries")) and n not in ("test_listado.py", "test_web.py"):
                    with open(os.path.join(RAIZ, d, n), encoding="utf-8") as f:
                        t = f.read().lower()
                    for x in ("dawnpatrol", "dawn patrol", "hiranya", "butamaru", "eidolon", "submarino", "capitan", "sonda", "hal laboratory"):
                        self.assertNotIn(x, t, (d, n))


if __name__ == "__main__":
    unittest.main()
