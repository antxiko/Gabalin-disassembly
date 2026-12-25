#!/usr/bin/env python3
"""EL CONTENIDO de la web de este juego: lo unico que es de este juego. Las cifras las comprueba tests/test_web.py."""

NOMBRE = 'Mashou no Yakata Gabalin'
EDITOR = 'Pony Canyon'
ANIO = 1987
REPOSITORIO = 'https://github.com/antxiko/Gabalin-disassembly'
SHA1 = 'e4d61ee74867066b04b0f6aba35d98d72665e6e0'
TAM = 65536
CODIGO = 17319
DATOS = 48217
RUTINAS = 791
INSTRUCCIONES = 8159
COMENTARIOS = 3652


def densidad(idioma):
    """El porcentaje comentado, con la coma o el punto de cada idioma."""
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


PIE_LEGAL = {'es': '<em>Mashou no Yakata Gabalin</em> es un juego de Pony de 1987 para MSX. Todos los derechos sobre el juego siguen siendo '
       'de sus titulares. Este trabajo es de preservaci&oacute;n, estudio y documentaci&oacute;n, y la imagen del original no se '
       'distribuye.',
 'en': '<em>Mashou no Yakata Gabalin</em> is a 1987 Pony game for the MSX. All rights in the game remain with their holders. '
       'This is preservation, study and documentation work, and the image of the original is not distributed.'}

PORTADA = {'es': {'titulo': 'Mashou no Yakata Gabalin (MSX) - desensamblado comentado',
        'claim': 'Un monstruo se ha llevado a tu hijo a la otra parte de una casa embrujada. Aqu&iacute; est&aacute; <b>la casa '
                 'entera, con sus 173 habitaciones</b>, un plano de cada fase con a d&oacute;nde lleva cada agujero y el camino '
                 'hasta el final. Y lo que no cuenta: <b>las once trampillas que no se ven</b>, el truco para continuar y '
                 '<b>c&oacute;mo quedarte encerrado con tu hijo desaparecido</b>.',
        'ficha': ['&copy; <b>Pony Inc. 1987</b>', '<b>MSX</b>, <b>64 KB</b>', 'Volcado <b>e4d61ee7...</b>'],
        'aviso': '<b>Aqu&iacute; no hay capturas de otro emulador.</b> Cada imagen sale de <b>los datos de la ROM</b> o de '
                 '<b>ejecutarla</b> en un emulador nuestro.'},
 'en': {'titulo': 'Mashou no Yakata Gabalin (MSX) - commented disassembly',
        'claim': 'A monster has taken your son to the other side of a haunted house. Here is <b>the whole house, with its 173 '
                 'rooms</b>, a plan of each stage with where every hole leads and the way to the end. And what it does not tell: '
                 '<b>the eleven trapdoors you cannot see</b>, the trick to continue and <b>how to get locked in with your son '
                 'gone</b>.',
        'ficha': ['&copy; <b>Pony Inc. 1987</b>', '<b>MSX</b>, <b>64 KB</b>', 'Dump <b>e4d61ee7...</b>'],
        'aviso': "<b>There are no screenshots from another emulator here.</b> Every picture comes from <b>the ROM's own data</b> "
                 'or from <b>running it</b> on an emulator of ours.'}}

PAGINAS = [[('THE-GAME.html',
   'EL-JUEGO.html',
   'The game',
   'El juego',
   'what it is about, the controls and how you lose',
   'de qu&eacute; va, los controles y c&oacute;mo se pierde'),
  ('THE-HOUSE.html',
   'LA-CASA.html',
   'The house',
   'La casa',
   'the whole map, and what there is in each room',
   'el mapa entero, y qu&eacute; hay en cada habitaci&oacute;n'),
  ('WEAPONS-AND-THINGS.html',
   'ARMAS-Y-OBJETOS.html',
   'Weapons and things',
   'Armas y objetos',
   'where they are and what they are for',
   'd&oacute;nde est&aacute;n y para qu&eacute; sirven'),
  ('THE-ENEMIES.html',
   'LOS-ENEMIGOS.html',
   'The enemies',
   'Los enemigos',
   'how much they hurt, how much they take and how they fall',
   'cu&aacute;nto quitan, cu&aacute;nto aguantan y c&oacute;mo caen'),
  ('THE-SOLUTION.html',
   'LA-SOLUCION.html',
   'The solution',
   'La soluci&oacute;n',
   'the eight stages, step by step',
   'las ocho fases, paso a paso'),
  ('THE-SCREENS.html',
   'LAS-PANTALLAS.html',
   'The screens',
   'Las pantallas',
   'the opening, the signs and the ending',
   'la presentaci&oacute;n, los carteles y el final'),
  ('THE-SOUND.html',
   'EL-SONIDO.html',
   'The sound',
   'El sonido',
   'six tunes, eight noises and a scream',
   'seis m&uacute;sicas, ocho ruidos y un grito'),
  ('THE-TEXTS.html',
   'LOS-TEXTOS.html',
   'The texts',
   'Los textos',
   'all of them, translated, and the credits',
   'todos, traducidos, y los cr&eacute;ditos')],
 [('SECRETS-AND-BUGS.html',
   'SECRETOS-Y-FALLOS.html',
   'Secrets and bugs',
   'Secretos y fallos',
   'continuing, invisible trapdoors and Jimmy gone',
   'continuar, trampillas invisibles y Jimmy desaparecido')],
 [('UNDER-THE-HOOD.html',
   'POR-DENTRO.html',
   'Under the hood',
   'Por dentro',
   'the figures and who signs it',
   'las cifras y qui&eacute;n lo firma')]]

VIEJAS = {}

LOGOTIPO = 'titulo.png'
