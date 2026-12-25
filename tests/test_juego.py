"""Lo que hay que comprobar ejecutando el cartucho (tools/maquina.c). Hacen falta gcc, PIL, numpy y la BIOS de un MSX1 japones; sin ellos, falla."""
import os
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import coteja as C  # noqa: E402
import formatos as F  # noqa: E402
import partida as Q  # noqa: E402
import pinta as P  # noqa: E402
import sonidos as S  # noqa: E402
from jugador import Fin, Partida  # noqa: E402
from maquina import BUCLE, FINAL, FINAL_BUCLE, GAME_OVER, SIN_FUERZA, Maquina  # noqa: E402


def empezada():
    m = Maquina()
    m.enciende()
    m.empieza()
    return m


class Dibujos(unittest.TestCase):
    def test_titulo(self):
        m = Maquina()
        m.enciende()
        self.assertIsNotNone(m.hasta(0x8AFE))
        m.cuadros(1)
        self.assertEqual(C.distintos(P.titulo(), m.indices(False)), 0)

    def test_habitaciones(self):
        r = C.casa(empezada())
        self.assertEqual((len(r), sum(r.values())), (215, 0))

    def test_carteles(self):
        r = C.carteles(empezada())
        self.assertEqual((len(r), sum(r.values())), (16, 0))

    def test_enemigos(self):
        """Cada grupo recien puesto por el juego (0x43AE): sus sprites y sus dibujos en la VRAM son los de la tabla."""
        m = empezada()
        e = m.guarda()
        n = 0
        for h, g in F.enemigos():
            if g in range(38) and h in F.fases():
                m.recupera(e)
                m.pw(0xDAF7, F.puntero(*h))
                C.llama(m, 0x44C9)
                C.llama(m, 0x43AE)
                q = [bytes(m.mem[0xDB59 + 5 * i: 0xDB5D + 5 * i]) for i in range(28)]
                t = F.grupo(g)
                k = len(t["sprites"])
                mios = [bytes(s) for s in t["sprites"]]
                self.assertTrue(any(q[i:i + k] == mios for i in range(29 - k)), (h, g))
                if [x for x in F.enemigos() if x[0] == h][-1][1] == g:
                    self.assertEqual(bytes(m.vram[t["destino"]: t["destino"] + t["bytes"]]), F.R[t["origen"]: t["origen"] + t["bytes"]], (h, g))
                n += 1
        self.assertEqual(n, 186)


class Partidas(unittest.TestCase):
    def test_partida_completa(self):
        """Con las teclas guardadas y sin tocar la memoria: del titulo al final, con las siete bolas."""
        j, camino, fin = Q.juega()
        self.assertEqual((fin, j.m.mem[0xC0C7]), (FINAL, 7))
        self.assertGreater(j.fuerza, 0)
        self.assertEqual(camino[-1][1], (24, 5))
        self.assertIsNotNone(j.m.hasta(FINAL_BUCLE))
        self.assertIsNotNone(j.m.hasta(BUCLE, 0x890E, tope=20000))     # los rotulos acaban y se vuelve a empezar

    def test_continuar(self):
        """Disparo y arriba-izquierda mientras cae: 50 de fuerza y lo que llevaba; si no, GAME OVER."""
        for teclas, fin in ((("espacio", "arriba", "izquierda"), BUCLE), (("espacio",), GAME_OVER), ((), GAME_OVER)):
            m = empezada()
            m.mem[0xC0C7], m.mem[0xC0B7], m.mem[0xC032], m.mem[0xDB08] = 3, 0x55, 1, 0
            self.assertEqual(m.hasta(SIN_FUERZA), SIN_FUERZA)
            m.pulsa(*teclas)
            self.assertEqual(m.hasta(BUCLE, GAME_OVER), fin)
            if fin == BUCLE:
                self.assertEqual((m.mem[0xDB07], m.mem[0xDB08], m.mem[0xC0C7], m.mem[0xC0B7]), (0, 0x50, 3, 0))

    def test_jimmy_y_el_arma(self):
        """Un disparo a Jimmy lo quita: ni final ni salida."""
        j = Partida()
        m = j.m
        m.enciende()
        m.empieza()
        m.pw(0xDAF7, F.puntero(24, 5))
        m.mem[0xC006], m.mem[0xC023], m.mem[0xC01E] = 13, 4, 4
        for d in (0x4A6F, 0x4249, 0x44C9, 0x43AE):
            C.llama(m, d)
        for a in (0xDAFB, 0xDAFF, 0xDB03):
            m.mem[a], m.mem[a + 1] = 130, 96
        for i in range(60):
            j.paso(1, int(i % 8 == 0) if i > 5 else 0)
        self.assertEqual((m.mem[m.w(0xC0A9) + 1], m.mem[0xC033]), (0xD1, 0))
        for d in range(1, 9):                                          # y andando no se sale
            for _ in range(200):
                j.paso(d)
        self.assertEqual((j.hab, m.mem[0xC033]), ((24, 5), 0))

    def test_noche(self):
        """A las 22 se hace de noche y a las 4 amanece."""
        m = empezada()
        m.mem[0xDB09], m.mem[0xDB0A] = 0x21, 0x59
        for i in range(400):
            m.hasta(BUCLE)
        self.assertEqual((m.mem[0xDB09], m.mem[0xC0B1]), (0x22, 1))
        m.mem[0xDB09], m.mem[0xDB0A] = 0x03, 0x59
        for i in range(400):
            m.hasta(BUCLE)
        self.assertEqual((m.mem[0xDB09], m.mem[0xC0B1]), (0x04, 0))


class Sonidos(unittest.TestCase):
    def test_musicas(self):
        m = S.quieto()
        r = {}
        for n, f, _ in S.MUSICAS:
            _, _, v, fin = S.musica(m, n)
            r[n] = (fin - v if v is not None else None, fin if v is None else 0)
        self.assertEqual({n: v is None for n, (v, _) in r.items()}, {1: False, 2: False, 3: False, 4: True, 5: False, 6: True})

    def test_voz(self):
        self.assertEqual(len(S.voz()), 2416)


if __name__ == "__main__":
    unittest.main()
