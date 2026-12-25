# Por dentro

## Rehacer la ROM

La imagen no se distribuye. Con la tuya en la raíz como `gabalin.rom` (65.536 bytes, sha1 `e4d61ee74867066b04b0f6aba35d98d72665e6e0`):

    make comprueba    # el sha256 del volcado
    make              # el listado, el reensamblado byte a byte y las comprobaciones
    make test         # las pruebas (las del juego necesitan gcc y la BIOS de un MSX japonés)
    make web          # las páginas, con Jekyll

## Las cifras

| | |
|---|---|
| bytes | 65.536 |
| de ellos, código | 17.319 |
| y datos, con nombre | 48.217 |
| bytes sin identificar | 0 |
| instrucciones | 8.159 |
| instrucciones comentadas | 3.652 (44,8 %) |
| rutinas y etiquetas | 791 |

**Comparado con el cartucho ejecutado**, y sale igual: las 215 habitaciones y trozos de jardín, el título y todos los carteles. Todo está medido en nuestro emulador, no en un MSX.

## Un cartucho que lo ocupa todo

Son 64 KB sin repartir en bancos: toda la memoria que ve el procesador. Dos cuartas partes caen **donde ya están la BIOS y la RAM**, así que para leer de ellas el juego cambia de ranura y la vuelve a dejar como estaba, una y otra vez.

## Una casa, ocho colores

Las ocho fases usan **el mismo juego de dibujos**. Solo cambia un color, el del suelo.

## Quién lo firma

© 1987 PONY INC. En el título hay además dos logotipos: TOWA y PC. Los créditos, tal como están escritos:

| | |
|---|---|
| PRODUCER | KUNIHIKO KAGAWA |
| GAME DESIGN | TAKAYUKI ONODERA, HIKONORI SUZUKI |
| DESIGN STAFF | TAKU SATOH |
| SOUND ENGINEER | MASATAKA OZAKI |
| CHIFF PROGRAMMER | HIKONORI SUZUKI |
| PROGRAMMER | YOSHIAKI SAKAGUCHI, MASATAKA OZAKI |
| ANNOUNCER | NORIKO OKUMURA |
| WORKING DEBUGER | TADASHI WATANABE |
| WORKING DATA MAN | TAKA IWAMOTO, RUMIKO TAKAYASU |
| SPECIAL THANKS TO | HIRONOBU SUZUKI, TAKASHI MATSUURA, FM-7 PC-8801 NICE, SYNTAX ERROR |

## El volcado

Circulan dos, y solo cambia el último byte. Se juegan igual: el juego no lo lee nunca. *Parece* que el bueno es el otro, porque en esa dirección el nuestro tiene lo que devolvería el propio MSX y no el cartucho.
