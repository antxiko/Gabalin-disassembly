# Secretos y fallos

## Continuar

![continuar](../imagenes/continuar.gif)

Cuando caes y la pantalla se deshace, mantén apretados **el disparo y arriba-izquierda** (`sin_fuerza`, 0x8430). Sigues en la misma habitación con 50 de fuerza y todo lo que llevabas. Los puntos vuelven a cero.

*Para este dibujo hemos puesto la fuerza a cero a mano.*

## Jimmy desaparece

**Si le das a Jimmy con un arma, desaparece.** Y con él, el final. Su habitación no tiene salida ni enemigos, así que tampoco puedes morir: hay que apagar el ordenador.

## Las trampillas que no se ven

Hay **once** dibujadas exactamente igual que el suelo. Casi todas llevan a una despensa.

| En la | Lleva a la | |
|---|---|---|
| 0,6 | 0,4 | café y cerezas |
| 2,5 | 6,3 | tres cafés y cerezas |
| 6,1 | 6,4 | cinco cafés |
| 8,4 | 15,2 | café |
| 15,0 | 9,3 | café |
| 12,4 | 12,3 | café |
| 19,4 | 15,4 | café |
| 21,2 | 5,6 y 4,6 | café y la cruz |
| 4,6 | 21,2 | la vuelta |
| 24,1 | 18,6 y 17,6 | café, lámpara y cruz |
| 26,1 | 17,0 y 16,0 | dos cafés |

En [los planos](LA-CASA.html) van en magenta.

## Los diez puntos escondidos

En diez habitaciones hay un punto que da un **frasco**.

- **Pisándolo:** 3,0 · 4,0 · 17,1 · 18,1 · 24,2.
- **Con un disparo:** 7,6 · 15,3 · 15,5 · 18,4 · 19,6.

En los planos van en amarillo.

## Las trampas de los programadores

El programa mira dos casillas de la memoria: con una **no te hacen daño** (0xFFFE) y con la otra **no te mueres** (0xFFFD). Nada del juego las enciende, y no hay ninguna tecla para hacerlo.

## Fallos

- **El tanque verde pega dos veces** en cada golpe: por eso quita 200 y el gris, 100.
- **La llave se borra del panel** al gastar una, aunque te queden más. Siguen valiendo.
- **La séptima bola no sale en el cartel:** solo hay sitio para seis.

## Lo que sobró

- **Trece grupos de enemigos** que no están en ninguna habitación, casi todos segundas versiones.
- Dos [ruidos](EL-SONIDO.html) que no suenan nunca.
- Una copia de los rótulos del final, cortada en «SKEL».
- La palabra **GOBLIN**, escrita dos veces donde no se ve.
