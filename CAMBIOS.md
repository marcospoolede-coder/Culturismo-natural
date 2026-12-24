# Cambios de la versión 2

Desde el 5 de noviembre de 2026 la versión 2 es la principal (`index.html`). La versión 1 queda en
`v1.html` por si hay que volver, y `v2.html` redirige a la principal. Las dos leen y guardan los mismos datos. Las fórmulas no se han tocado:
coeficientes, cargas, descansos, Maurice y Rydin, 1RM teórico, drop al 15%, racha y escudos.

Propuesta validada: https://claude.ai/artifact/FYn93TPSg1SHaGVDoxPWEM

## v2.0, 4 de noviembre de 2026

### General

1. Añadido: modo oscuro de serie, con claro y el del sistema en Ajustes, App, Apariencia.
2. Añadido: Figtree para el texto y las cifras alineadas. Cinzel queda solo en la marca, el nombre del entreno y el orden.
3. Quitado: EB Garamond, IBM Plex Mono y la greca de la cabecera.
4. Cambiado: de 7 pestañas a 5: Hoy, Progreso, Marcas, Comida y Ajustes.
5. Cambiado: ningún texto pasa de 2 líneas seguidas. Lo largo va en desplegables o tras la «i».

### Hoy

6. Añadido: tarjeta del entreno con duración, número de ejercicios, si hoy toca y el siguiente entreno apuntado.
7. Añadido: la movilidad previa como primer paso, con 4 casillas y «Cómo se hace» plegado. Se puede saltar.
8. Quitado: la pestaña Previo (su contenido está en el punto 7).
9. Cambiado: un ejercicio abierto cada vez. Los bloqueados ya no enseñan foto ni texto, solo un candado.
10. Añadido: las 2 fotos de cada ejercicio alternan en bucle, como un vídeo corto. Al tocar se amplía.
11. Cambiado: cada serie de básico es una fila: serie, anterior, kg, reps y check.
12. Añadido: columna «Anterior» con lo que hiciste la última vez en esa serie. Al tocarla copia peso y reps.
13. Cambiado: recámara y técnica se eligen en una hoja inferior al tocar el check. La técnica viene en A.
14. Cambiado: los discos salen solo en la serie que toca.
15. Cambiado: el calentamiento del básico va plegado: «Calentamiento: 3 series».
16. Cambiado: el rest pause es una fila más de la tabla, con su botón de 15 s. El ejercicio no se cierra hasta apuntar esas reps.
17. Cambiado: las fotos del jump set también van en bucle.

### Progreso

18. Añadido: el camino de los 8 bloques en una barra, con el bloque actual y el siguiente.
19. Cambiado: Racha y Plan se unen aquí. El plan entero va plegado debajo.

### Marcas

20. Añadido: cada maximal muestra cuántas veces tu peso corporal es.
21. Cambiado: la calculadora sube arriba, con dos campos y el resultado en grande.
22. Cambiado: la tabla por repeticiones, el guardarlo como marca, el test y los pesos del bloque de fuerza van plegados.
23. Quitado: la tarjeta «De dónde sale» (queda en una frase bajo la tabla) y «Cada cuánto» (dentro del test).
24. Descartado: las estrellas de nivel. Necesitan tablas de referencia de población que la app no tiene.

### Comida

25. Cambiado: de 530 palabras a 3 tarjetas con un dato grande: 120 a 150 g, 5 g y 200 a 300 mg.
26. Cambiado: el resto del contenido sigue entero, en listas plegadas.
27. Cambiado: el aviso de afiliado, en una línea.

### Ajustes

28. Cambiado: cuatro grupos plegables: Entreno, Avisos y cronómetro, Cuenta y datos, App.
29. Añadido: Apariencia, con Oscuro, Claro y Sistema.
30. Añadido: «Escudo» en el glosario.
31. Cambiado: los textos de avisos, cuenta e instalación, a una o dos líneas.

### Al cerrar la sesión

32. Añadido: «¿Cuándo es el siguiente?», con los 7 días siguientes y la hora. Sale apuntado en Hoy.

## 19 de noviembre de 2026

1. Arreglado: la música se paraba al entrar en la app. La sesión de audio se declaraba «transient» al abrir; ahora es «ambient», solo al arrancar un descanso, y el audio se duerme al parar el cronómetro o salir.
2. Añadido: comida por defecto en cada cajita. Abres una comida apuntada y pulsas «Usar por defecto»; desde entonces se apunta sola cada día al llegar su hora si la cajita está vacía. «Hoy comí otra cosa» la cambia ese día y «Dejar de usarla» la quita. En el + de la cajita sale la de siempre la primera.
3. Cambiado: el aviso fuera de la app pasa a ser el propio (notificación del sistema, se anula si atiendes el descanso dentro). ntfy deja de ofrecerse; quien lo tenga lo ve hasta activar los propios. Servidor: `supabase/despliega_avisos.sh`.

## 14 y 16 de diciembre de 2026

1. Arreglado: en dominadas el teórico sale en total (tu peso más el lastre) y cuentan las series sin lastre. Debajo del teórico sale de qué serie viene.
2. Arreglado: el pitido del descanso no sonaba si salías de la app a mitad de descanso y volvías. Ahora el audio no se duerme con un descanso en marcha y cualquier toque lo despierta. El pitido es más fuerte y algo más largo.
3. Añadido: descanso real entre series. Va desde que cierras una serie hasta que paras el cronómetro o, si no lo paras, hasta que cierras la siguiente. Sale en cada serie, en el resumen del ejercicio, en el registro de los básicos y en el CSV (columna descanso_seg).
4. Arreglado: el teórico ignora las series de más de 15 repeticiones. Un dedazo (400 en vez de 4) lo disparaba.
5. Cambiado: el teórico descarta las series atípicas. De cada serie sale un maximal estimado; las que se alejan más de un 12 % de la mediana no cuentan, y de las que quedan se coge la mejor.
6. Añadido: comunidad, en Progreso. Puntuación de 0 a 100 (40 % fuerza y 60 % constancia; fuerza: teóricos de los seis básicos de los últimos 90 días entre el peso corporal; constancia: entrenos de las últimas 8 semanas y racha). Clasificación con todos los usuarios aprobados; quien no comparte sale como Anónimo con solo su puntuación. Quien comparte, con alias, desglose y los logros que consigue desde entonces, en un muro. Tablas en `comunidad.sql`, que hay que ejecutar en Supabase.
7. Añadido: tu peso, en Progreso. Apuntas el de hoy y ves la gráfica de evolución, con la diferencia desde el principio y en el último mes. Se guarda en tu cuenta (tabla peso_corporal, la de Comida) y actualiza el peso corporal de la app.
8. Datos de Marcos corregidos a mano (16 dic): remo 7 oct serie 3, 700 a 70 kg; sentadilla 15 oct serie 1, 10 a 102 kg; peso muerto 2 dic serie 2, 400 a 4 reps; peso muerto 9 dic serie 1, 20 a 2 reps; borrada la marca de remo de 762,5 del 10 oct (salía del dedazo de 700). Maximales: peso muerto 110, press militar 52,5.

9. Añadido: 9 medallas de la puntuación, entre los logros. Por puntos: Efebo (25) y Hoplita (40) de bronce, Atleta de Olimpia (55) y Espartano (70) de plata, Campeón olímpico (85) y Semidiós (95) de oro. Además: Como un reloj (constancia 100), Fuerza de titán (fuerza 75, los seis básicos suman 9 veces tu peso) y Remontada (subir 10 puntos en 30 días). Se miran al cerrar cada sesión y, si compartes, salen en el muro. Se dibujan como monedas con su número; no llevan foto.
10. Arreglado: las imágenes del muro de logros salían en gris.

11. Añadido: tu puntuación y tu rango, lo primero de Progreso. El rango es la medalla de puntos que toca con la puntuación de hoy (Aspirante por debajo de 25), con tu puesto en la comunidad, una barra hasta el siguiente rango y el desglose.
12. Encargos de imagen de las 9 medallas en IMAGENES.md, apartado 9.

13. Quitado: los puntos que sumaban por sesión. Queda una sola puntuación, la de 0 a 100: sale en la tarjeta de la semana y al cerrar un entreno.

14. Cambiado (24 dic): la puntuación ya no acaba en 100. La fuerza sigue subiendo por encima de 12 veces tu peso y la racha suma 2 puntos de constancia por cada semana pasadas las 12. Hay que ejecutar `comunidad_sin_tope.sql` en Supabase; hasta entonces la clasificación guarda como mucho 100.
15. Añadido: 10 rangos por encima de Semidiós, cada uno con su medalla: Héroe (105), Argonauta (115), Aquiles (125), Heracles (140), Titán (155), Atlas (170), Dios del Olimpo (185), Ares (200), Zeus (225) e Inmortal (250).
16. Añadido: un personaje por rango que gana músculo según subes, en la tarjeta de tu puntuación y en el desplegable «Los 17 rangos». De momento es un muñeco dibujado; los encargos de las imágenes están en IMAGENES.md, apartado 10.

17. Añadido (24 dic): fotos de los 10 primeros personajes, de Aspirante a Aquiles, recortadas de la cabeza al muslo. Faltan los 7 de arriba, de Heracles a Inmortal, que siguen dibujados.

18. Cambiado (24 dic): los logros, en Progreso, van en un desplegable cerrado con el recuento a la vista.

19. Añadido (24 dic): pestaña Comunidad, con tu puntuación y tu rango, la clasificación, los últimos logros y «Cómo te ven» (compartir y alias). Sale de Progreso, donde queda una píldora con los puntos que lleva allí. Ajustes pasa a un engranaje en la cabecera.
20. Añadido (24 dic): los puntos llevan fuego. La llama se mueve y cambia de color: naranja, roja desde 70, azul desde 105 y violeta desde 185. Sale en Comunidad, en la clasificación, en la tarjeta de la semana y al cerrar un entreno.
21. Cambiado (24 dic): fuera los textos sueltos de Hoy, Progreso, Marcas, Comida y Ajustes. Las explicaciones están en la i de cada apartado o en desplegables.
22. Cambiado (24 dic): en el calendario de Progreso el bloque de fuerza va en azul (antes en rojo) y solo salen las semanas del mes. La evolución por ciclo de Marcas se abre ejercicio a ejercicio.
23. Arreglado (24 dic): los días de Ajustes se salían de la tarjeta en el móvil, la medalla nueva salía en gris al cerrar un entreno y al cambiar de pestaña no se volvía arriba.

24. Añadido (24 dic): fotos de los 7 personajes de arriba, de Heracles a Inmortal. Ya están los 17. El Inmortal va recortado por la cintura.
25. Añadido (24 dic): fotos de 10 medallas de puntuación, de Efebo a Heracles. Faltan 9, que siguen dibujadas: p155, p170, p185, p200, p225, p250, c100, f75 y sube10.

26. Cambiado (24 dic): la clasificación va en porcentaje. El 100 % es Inmortal (250 puntos). En la tabla `comunidad`, la columna puntos guarda ahora ese porcentaje, así que `comunidad_sin_tope.sql` ya no hace falta. Tu tarjeta sigue en puntos.
27. Cambiado (24 dic): en Comida, las cinco cajitas para apuntar van en el desplegable «Apuntar comidas», con las que llevan algo a la vista. Si lo abres, sigue abierto mientras usas la app.
28. Cambiado (24 dic): quien está aprobado sale en la clasificación aunque no haya metido sus marcas, con un 0 %. Y si tenías la cuenta pendiente, al volver a la app se entera sola de que ya está aprobada.
29. Cambiado (24 dic): el peso vive en Comida, en un solo desplegable con el campo y la gráfica. Antes estaba repetido en Comida y en Progreso.
30. Cambiado (24 dic): Marcas va entera en desplegables cerrados. «Tus maximales» sale abierto solo cuando toca test o es la semana pico, y avisa si hay marcas por subir.
31. Quitado (24 dic): en Hoy, los avisos de «Semana pico» y de las sesiones que quedan para cerrar el bloque. El consejo de la semana pico está en la i de las repeticiones.
32. Añadido (24 dic): las 9 medallas que faltaban. Ya tienen foto los 38 logros.
33. Corregido (24 dic): Comida se congelaba al abrirla. El peso llegaba antes que las comidas, repintaba la pantalla y `nCarga` entraba en un bucle. Ahora quien llega con la carga a medias espera a esa misma carga.
34. Cambiado (24 dic): al entrar en cualquier pestaña sale todo cerrado (`entra`). Lo que abras sigue abierto hasta que cambies de pestaña. En Hoy, al acabar un ejercicio abierto se cierra y se abre el siguiente.
35. Cambiado (24 dic): la tarjeta «Entreno A» es un desplegable. Cerrada enseña el nombre y cuántos ejercicios llevas.
36. Cambiado (24 dic): en Hoy, cada ejercicio lleva su foto en lugar de «básico» o «complem.».
37. Cambiado (24 dic): toda la puntuación se enseña en porcentaje: fuego, constancia, fuerza, rangos, logros y clasificación. Por dentro se sigue calculando en puntos.
38. Corregido (24 dic): Comida enseña al momento la última copia guardada en el móvil y se pone al día por detrás. Si en 12 segundos no hay respuesta, sale «Reintentar». Con la copia no se apunta nada solo.
39. Corregido (24 dic): `sw.js` pide siempre la página nueva a GitHub. Antes, al reabrir la app antes de 10 minutos podía volver la versión anterior.
40. Cambiado (24 dic): fotos nuevas de Atleta de Olimpia, Espartano, Campeón olímpico, Semidiós y Aquiles. Las anteriores están en `old/rangos_2026-12-24`.
41. Quitado (24 dic): en Hoy, «Jump set», «alt», el resumen de series («4 x 1-1-1-1», «2 al fallo», «3 vueltas») y el contador de Movilidad. Las series se ven al abrir cada ejercicio.

## Pendiente

- Probarla en el iPhone durante un entreno y recoger los cambios numerados por pestaña.
