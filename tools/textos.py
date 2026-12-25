#!/usr/bin/env python3
"""Los textos: las letras del cartucho pasadas a letras de verdad, y donde esta cada uno."""
import formatos as F

KATA = "アイウエオカキクケコサシスセソタチツテトナニヌネノハヒフヘホマミムメモヤユヨラリルレロワン"
HIRA = "あいうえおかきくけこさしすせそたちつてとなにぬねのはひふへほまみむめもやゆよらりるれろわんをょゃ"
LETRAS = {0x70 + i: c for i, c in enumerate(KATA)}
LETRAS.update({0x9F + i: c for i, c in enumerate(HIRA)})
LETRAS.update({0x9D: "゛", 0x9E: "゜", 0xCF: "ッ", 0x5F: " ", 0x5D: "ー", 0x5C: "!", 0x00: " ", 0x01: " "})
SON = dict(zip("カキクケコサシスセソタチツテトハヒフヘホかきくけこさしすせそたちつてとはひふへほ", "ガギグゲゴザジズゼゾダヂヅデドバビブベボがぎぐげござじずぜぞだぢづでどばびぶべぼ"))
PON = dict(zip("ハヒフヘホはひふへほ", "パピプペポぱぴぷぺぽ"))


def lee(b):
    s = ""
    for v in b:
        c = LETRAS.get(v, chr(v) if 0x21 <= v < 0x5B else "<%02X>" % v)
        if c == "゛" and s and s[-1] in SON:
            s = s[:-1] + SON[s[-1]]
        elif c == "゜" and s and s[-1] in PON:
            s = s[:-1] + PON[s[-1]]
        else:
            s += c
    return s


def cartel(p):
    """0x8C7F: modo, donde (VRAM), filas, columnas y las letras. El dakuten y el circulo no cuentan como columna (0x8CEC): van encima de la
    letra anterior."""
    q, o = p + 5, []
    for _ in range(F.R[p + 3]):
        n, f = 0, []
        while n < F.R[p + 4] or F.R[q] in (0x9D, 0x9E):
            n += F.R[q] not in (0x9D, 0x9E)
            f.append(F.R[q])
            q += 1
        o.append(bytes(f))
    return dict(modo=F.R[p], vram=F.w(p + 1), filas=o, fin=q)


def carteles():
    """0x0F00: dieciseis habitaciones y, 0x20 detras, su cartel."""
    return [(F.hab(F.w(a)), F.w(a + 0x20)) for a in range(0xF00, 0xF20, 2)]


CREDITO = {0: " ", 0xDB: "'", 0xDC: "!", 0xDD: "-", 0xDE: ".", 0xDF: "©", **{0xE9 + i: str(i) for i in range(4)}, 0xED: "4", 0xEE: "5", 0xEF: "6", 0xFC: "7", 0xFD: "8", 0xFE: "9"}


def credito(b):
    """Las letras del juego de la presentacion (0x3800): ASCII + 0x80 y los signos."""
    return "".join(CREDITO.get(v, chr(v & 0x7F)) for v in b).strip()


def rotulos():
    """0x2895: los del final: linea, letras y el texto; 0xFE, una pausa de 240 cuadros; 0xFF, se acabo."""
    p, o = 0x2895, []
    while F.R[p] != 0xFF:
        if F.R[p] == 0xFE:
            o.append((p, None, b""))
            p += 2 + F.R[p + 1]
            continue
        o.append((p, F.R[p], F.R[p + 2: p + 2 + F.R[p + 1]]))
        p += 2 + F.R[p + 1]
    return o, p


if __name__ == "__main__":
    vistos = set()
    for h, p in carteles():
        if p not in vistos:
            vistos.add(p)
            c = cartel(p)
            print(h, "0x%04X" % p, c["modo"], "0x%04X" % c["vram"], "fin 0x%04X" % c["fin"])
            for f in c["filas"]:
                print("    |" + lee(f) + "|")
    r, fin = rotulos()
    for p, l, t in r:
        if l is not None:
            print("0x%04X" % p, l, "|" + credito(t) + "|")
    print("fin 0x%04X" % fin)
