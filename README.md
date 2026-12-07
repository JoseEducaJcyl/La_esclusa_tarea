La esclusa

Proyecto de práctica en Godot 4 donde se ha corregido la detección del sensor de la esclusa y se han añadido nuevas reglas de juego para completar la partida.

## Qué se ha cambiado
* **Corrección del sensor:** Se ha cambiado la máscara de colisión (`Collision → Mask`) de `Sensor` de la capa `3` (`Dron`) a la capa `1` (`Jugador`) y se ha limitado la activación a una sola vez para que la puerta no se abra con el dron ni sume activaciones extra al volver a pisar la zona.
* **Nuevas reglas de juego:** Ahora el jugador debe recoger **4 baterías** repartidas por la sala antes de pisar el sensor azul para abrir la puerta. Además, se ha añadido un `Area2D` al `Dron` que provoca la derrota si toca al jugador; tanto al perder como al llegar a la salida, la `rapidez` del jugador pasa a `0` y se muestra el mensaje correspondiente en pantalla.

## Cómo probarlo
1. Abre `project.godot` en Godot 4 y pulsa **F5** para ejecutar la escena principal (`esclusa.tscn`).
2. *(Opcional)* Activa **Depuración → Formas de colisión visibles** en el menú superior para ver las áreas de detección y colisión en tiempo real.
3. Muévete con las **flechas de dirección** y pulsa **R** en cualquier momento para reiniciar la partida.

## Casos de prueba
* **Caso 1 — Activa la regla (Victoria):** Recoge las **4 baterías** del mapa, pisa el **sensor azul** para abrir la puerta (el contador de activaciones sube a `1` y se mantiene en `1` si vuelves a pisarlo) y cruza hasta la **salida**. El jugador se detiene (`rapidez = 0`) y aparece el mensaje de victoria.
* **Caso 2 — Activa la regla (Derrota por dron):** Acércate al **dron** en movimiento hasta entrar en su `Area2D`. El jugador se detiene (`rapidez = 0`), salta el mensaje de derrota y puedes reiniciar pulsando **R**.
* **Caso 3 — Resultado distinto (Sin baterías suficientes / Esquivar dron):** Pisa el **sensor azul** teniendo menos de 4 baterías (o deja que el dron pase por encima del sensor): la puerta permanece cerrada y el contador sigue en `0`. Si pasas cerca del dron sin tocar su área, la partida continúa con normalidad.
