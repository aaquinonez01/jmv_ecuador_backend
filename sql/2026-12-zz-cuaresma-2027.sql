-- Cuaresma 2027: «40 días: del desierto a Jerusalén» — camino de 40 días en un mapa, del Miércoles de Ceniza
-- (10 de febrero) al Domingo de Ramos (21 de marzo de 2027). Contenido completo de los 40 días.
-- Idempotente: se inserta una sola vez (lo que el equipo cambie después en el admin no se pisa).
-- La fiesta queda OCULTA: se publica desde el admin (Fiestas → General → «Página visible en la web»).
-- Requiere sql/2026-12-fiestas-camino.sql.

INSERT INTO "fiestas" ("id", "slug", "title", "subtitle", "feastDate", "intro", "dailyPrayers", "published",
  "symbolKind", "symbolName", "pieceWord", "piecesWord", "sequential", "openAll") VALUES
  ('c0a5e5a0-2027-4000-8000-000000000001', 'cuaresma-2027', '40 días: del desierto a Jerusalén', 'Camino de Cuaresma 2027 · del Miércoles de Ceniza (10 de febrero) al Domingo de Ramos (21 de marzo)', '2027-03-21',
   'Cuarenta días, como Jesús en el desierto. Este es tu camino de Cuaresma: un mapa de 40 niveles que va de la Puerta de Ceniza a Jerusalén, pasando por el Desierto, el Monte, el Pozo, la Luz y Betania. Cada día se abre en su fecha y se recorre en orden: no se puede saltar ni adelantar, como en todo camino de verdad. En cada nivel puedes ganar tres estrellas: 📖 Conocer, 🙏 Orar y ❤️ Actuar. Y cada domingo llegarás a un Oasis para descansar, vivir el Evangelio con calma y ganar un objeto para tu mochila. ¿Listo? Prepara el corazón: al final del camino te espera la Pascua.', 'Señor Jesús, hoy doy un paso más contigo.
Tú caminaste cuarenta días por el desierto:
no me dejes caminar solo.
Abre mi mente para conocerte,
mi corazón para orar contigo
y mis manos para servirte en los pobres.
Cuando me canse, dame tu pan;
cuando caiga, levántame;
cuando me aleje, llámame otra vez.
Que este día me acerque un poco más a tu Pascua.
San Vicente de Paúl, enséñame a amar con obras.
Oh María sin pecado concebida,
ruega por nosotros que recurrimos a ti. Amén.', false,
   'path', 'camino', 'objeto', 'objetos', true, false)
ON CONFLICT ("id") DO NOTHING;

INSERT INTO "fiesta_days" ("id", "fiestaId", "dayNumber", "date", "label", "title", "piece", "pieceName", "pieceIcon",
  "stage", "dayType", "theme", "prayer", "purpose", "source", "journalPrompt", "teaser", "photoChallenge", "questions", "published") VALUES (
  'c0a5e5a0-2027-4000-8000-000000000101', 'c0a5e5a0-2027-4000-8000-000000000001', 1, '2027-02-10', 'Día 1', 'Vuelve a mí de todo corazón', 'paso-01',
  NULL, NULL, 'ceniza', 'ceniza',
  'Ayer el país entero jugó Carnaval: agua, espuma, música y bulla. Hoy, de repente, todo se calma y en la frente de millones de personas aparece una cruz de ceniza. ¿Qué pasó? Empezó la Cuaresma. Y hoy empieza también tu camino.

Lo que Dios te dice hoy

Por medio del profeta Joel, Dios no pide caras tristes ni ropa rasgada: pide el corazón. Vuelvan a mí de todo corazón, dice, porque Él es compasivo y misericordioso (Jl 2,12-13). San Pablo añade que ahora es el tiempo favorable (2 Co 6,2). Y Jesús nos entrega tres herramientas para el camino: la oración, el ayuno y la limosna, vividas en lo secreto, donde solo el Padre ve (Mt 6,1-18).

La ceniza no es para asustarte. Se hace quemando los ramos del Domingo de Ramos del año pasado, y al ponértela se dice: «Conviértete y cree en el Evangelio» o «Recuerda que eres polvo y al polvo volverás». Es decir: eres pequeño, pero eres amado, y hoy puedes volver a casa.

Cómo funciona este camino

Son 40 días, de hoy al Domingo de Ramos (21 de marzo), a través de siete zonas: Ceniza, Desierto, Monte, Pozo, Luz, Betania y Jerusalén. Cada día se abre en su fecha y se recorre en orden. Cada nivel tiene tres estrellas: 📖 Conocer (las preguntas), 🙏 Orar (la oración y tu diario del desierto) y ❤️ Actuar (un propósito concreto). Y cada domingo llegarás a un Oasis, donde ganarás un objeto para tu mochila.

¿Por qué 40? En la Biblia, el 40 es el tiempo que Dios usa para preparar algo nuevo. Lo iremos descubriendo pista por pista.

Frase para guardar en el corazón: «Ahora es el tiempo favorable, ahora es el día de la salvación» (2 Co 6,2).

[[mas]]

Dato: hoy es día de ayuno y abstinencia. El ayuno (una comida principal y dos ligeras) obliga de los 18 a los 59 años; la abstinencia de carne, desde los 14. Si eres menor o tienes un problema de salud, ofrece otro sacrificio sencillo.

En grupo: que cada uno escriba en un papel una renuncia, una forma de orar y una persona a la que quiere servir en estos 40 días. Guarden los papeles en una caja y vuelvan a leerlos juntos el Domingo de Ramos.',
  'Señor, aquí estoy, con ceniza en la frente y ganas en el corazón.
Tú no me pides ser perfecto: me pides volver.
Enséñame a orar cuando nadie me ve,
a renunciar a lo que me ata
y a compartir con quien lo necesita.
Camina conmigo estos 40 días,
hasta llegar contigo a Jerusalén. Amén.',
  'Escribe en un papel tus tres compromisos para esta Cuaresma: un rato de oración, una renuncia y un servicio a alguien concreto. Guárdalo donde lo veas cada día.', 'Joel 2,12-18 · 2 Corintios 5,20–6,2 · Mateo 6,1-6.16-18', 'Si Dios te dijera hoy «vuelve a mí», ¿desde dónde tendrías que volver? ¿Qué parte de tu vida está lejos de casa?', 'Mañana descubrirás el primer 40 de la Biblia: una lluvia que no paró durante cuarenta días… y lo que vino después.', NULL,
  '[{"id":"d01q1","prompt":"Según Jesús en el Evangelio de hoy (Mt 6), ¿cuáles son las tres herramientas de la Cuaresma?","options":["Cantar, bailar y celebrar","Oración, ayuno y limosna","Estudiar, trabajar y descansar","Leer, escribir y callar"],"correctIndex":1,"explanation":"Jesús habla de la limosna, la oración y el ayuno vividos en lo secreto, donde solo el Padre ve. Son los tres pilares de la Cuaresma."},{"id":"d01q2","type":"truefalse","prompt":"La ceniza de este día se obtiene quemando los ramos del Domingo de Ramos del año anterior.","options":["Verdadero","Falso"],"correctIndex":0,"explanation":"Así es: los ramos con los que aclamamos a Jesús se convierten en la ceniza que nos invita a la conversión."},{"id":"d01q3","type":"fill","prompt":"Dios dice por el profeta Joel: «Vuelvan a mí de todo ___»","options":["esfuerzo","sacrificio","corazón"],"correctIndex":2,"explanation":"Dios no busca apariencias sino el corazón: «Desgarren su corazón y no sus vestidos» (Jl 2,13)."},{"id":"d01q4","type":"truefalse","prompt":"En este camino puedes abrir cualquier día antes de su fecha, en el orden que quieras.","options":["Verdadero","Falso"],"correctIndex":1,"explanation":"Cada día se abre en su fecha y hay que completar los anteriores: como en todo camino de verdad, se avanza paso a paso."}]'::jsonb, true)
ON CONFLICT ("id") DO NOTHING;

INSERT INTO "fiesta_days" ("id", "fiestaId", "dayNumber", "date", "label", "title", "piece", "pieceName", "pieceIcon",
  "stage", "dayType", "theme", "prayer", "purpose", "source", "journalPrompt", "teaser", "photoChallenge", "questions", "published") VALUES (
  'c0a5e5a0-2027-4000-8000-000000000102', 'c0a5e5a0-2027-4000-8000-000000000001', 2, '2027-02-11', 'Día 2', 'Cuarenta días de lluvia… y un arcoíris', 'paso-02',
  NULL, NULL, 'ceniza', 'normal',
  '¿Te ha tocado un aguacero de esos que no paran, con la calle convertida en río? Ahora imagina que llueve así cuarenta días y cuarenta noches. Así cuenta la Biblia el diluvio, en tiempos de Noé (Gn 7,12).

El primer 40 de la Biblia

El relato del diluvio no es un cuento de miedo. Habla de un mundo lleno de violencia y de un Dios que no se rinde: salva a Noé, a su familia y a los animales en el arca. Pasados los cuarenta días, Noé abre la ventana y suelta una paloma, que vuelve con una ramita de olivo en el pico: la tierra empieza de nuevo (Gn 8,6-11). Y Dios pone el arcoíris como señal de su alianza (Gn 9,13).

Primera pista del 40: es un tiempo de limpieza que termina en un comienzo nuevo. San Pedro ve en esas aguas una imagen del Bautismo, que nos lava y nos salva (1 Pe 3,20-21). Esta Cuaresma es tu temporada de lluvia: deja que Dios lave lo que pesa.

Hoy, Virgen de Lourdes

Un 11 de febrero de 1858, la Virgen se apareció a Bernardita, una chica pobre de 14 años, en Lourdes (Francia). Le pidió oración y penitencia, le hizo descubrir un manantial al que hoy acuden miles de enfermos y se presentó diciendo: «Yo soy la Inmaculada Concepción». Veintiocho años antes, en 1830, la misma Virgen había enseñado a santa Catalina Labouré a rezar «Oh María sin pecado concebida». Por eso, para la familia vicenciana, hoy es un día de casa. Y la Iglesia celebra la Jornada Mundial del Enfermo.

Frase para guardar en el corazón: Dios no se rinde con nosotros: después de la lluvia, siempre deja una señal de su alianza.

[[mas]]

En grupo: lean juntos Génesis 8,6-12 y pregúntense: ¿qué «diluvio» estamos viviendo como jóvenes (presiones, violencia, soledad)? ¿Quién ha sido para nosotros una paloma con una rama de olivo, una señal de esperanza?

Terminen rezando juntos un misterio del Rosario por los enfermos de sus familias y de su barrio, diciendo sus nombres en voz alta.',
  'Padre bueno, tú no te cansas de empezar de nuevo conmigo.
Lava con tu agua lo que en mí está sucio y cansado.
Que esta Cuaresma sea mi arca: un lugar seguro contigo.
Virgen de Lourdes, cuida a los enfermos que amo
y enséñame, como a Bernardita, a confiar con sencillez. Amén.',
  'Llama, escribe o visita hoy a una persona enferma o mayor que conozcas; pregúntale cómo está y escúchala sin apuro. Si puedes, reza con ella un Avemaría.', 'Génesis 7,12; 8,6-12; 9,12-16 · 1 Pedro 3,20-21', '¿Qué cosa de tu vida necesita «lavarse» para empezar de nuevo? ¿Qué arcoíris, qué señal de esperanza, te ha regalado Dios últimamente?', 'Mañana es el primer viernes de Cuaresma: empezamos el Vía Crucis y caminaremos junto a Jesús las tres primeras estaciones.', NULL,
  '[{"id":"d02q1","prompt":"Según Génesis 7,12, ¿cuánto tiempo llovió en el diluvio?","options":["Siete días","Tres días","Un año entero","Cuarenta días y cuarenta noches"],"correctIndex":3,"explanation":"Llovió cuarenta días y cuarenta noches: es el primer 40 de la Biblia, un tiempo de limpieza que termina en un comienzo nuevo."},{"id":"d02q2","type":"truefalse","prompt":"En Lourdes, la Virgen se presentó a Bernardita diciendo: «Yo soy la Inmaculada Concepción».","options":["Verdadero","Falso"],"correctIndex":0,"explanation":"Así lo dijo en 1858. Es la misma verdad que ya rezaba la Medalla Milagrosa desde 1830: «Oh María sin pecado concebida»."},{"id":"d02q3","type":"order","prompt":"Ordena la historia de Noé","options":["Dios le pide a Noé construir el arca","Llueve cuarenta días y cuarenta noches","La paloma vuelve con una rama de olivo","Dios pone el arcoíris como señal de alianza"],"correctIndex":0,"explanation":"El diluvio termina en una alianza: Dios promete fidelidad y el arcoíris lo recuerda."}]'::jsonb, true)
ON CONFLICT ("id") DO NOTHING;

INSERT INTO "fiesta_days" ("id", "fiestaId", "dayNumber", "date", "label", "title", "piece", "pieceName", "pieceIcon",
  "stage", "dayType", "theme", "prayer", "purpose", "source", "journalPrompt", "teaser", "photoChallenge", "questions", "published") VALUES (
  'c0a5e5a0-2027-4000-8000-000000000103', 'c0a5e5a0-2027-4000-8000-000000000001', 3, '2027-02-12', 'Día 3', 'El camino empieza con una cruz', 'paso-03',
  NULL, NULL, 'ceniza', 'viacrucis',
  'Hoy es el primer viernes de Cuaresma. En este camino, los viernes son especiales: recorreremos poco a poco el Vía Crucis, el «camino de la cruz». Desde hace siglos los cristianos acompañan a Jesús desde la condena hasta el sepulcro, deteniéndose en catorce estaciones. Cuando llegue el Viernes Santo, ya lo habrás caminado entero. Busca un lugar tranquilo, guarda el celular y reza despacio.

01 Jesús es condenado a muerte

Pilato sabe que Jesús es inocente, pero tiene miedo de la multitud y se lava las manos (Mt 27,24).
¿Cuántas veces callo por miedo al qué dirán, aunque sé lo que es justo?
Te adoramos, oh Cristo, y te bendecimos. / Porque por tu santa cruz redimiste al mundo.

02 Jesús carga con la cruz

Jesús no huye: abraza la cruz por amor a ti.
Tus cargas (los estudios, los problemas en casa, tus inseguridades) no las llevas solo: Él las conoce desde dentro.
Te adoramos, oh Cristo, y te bendecimos. / Porque por tu santa cruz redimiste al mundo.

03 Jesús cae por primera vez

El peso lo vence y cae al suelo. Pero se levanta.
Caer no es el final del camino; quedarse tirado, sí. Hoy Jesús te enseña a levantarte.
Te adoramos, oh Cristo, y te bendecimos. / Porque por tu santa cruz redimiste al mundo.

Frase para guardar en el corazón: «Nadie tiene amor más grande que el que da la vida por sus amigos» (Jn 15,13).

[[mas]]

Dato: los viernes de Cuaresma la Iglesia pide abstinencia de carne a partir de los 14 años. No es una dieta: es unirnos con un pequeño sacrificio al viernes de Jesús.

En grupo: recen estas tres estaciones caminando de un lugar a otro (la capilla, el patio, la sala). En cada parada, que alguien diga en voz alta una cruz que hoy cargan los jóvenes de Ecuador, y recen por ellos.',
  'Jesús, que cargaste la cruz por amor,
no quiero mirarte de lejos como Pilato.
Cuando tenga miedo de hacer lo correcto, dame valor.
Cuando la vida me pese, recuérdame que no camino solo.
Y cuando caiga, dame la mano para levantarme. Amén.',
  'Vive hoy la abstinencia de carne (si tienes 14 años o más) y renuncia además a un antojo (un dulce, una gaseosa, un snack), ofreciéndolo por alguien que esté cargando una cruz pesada.', 'Vía Crucis, estaciones 1, 2 y 3 · Mateo 27,22-31 · Juan 19,16-17', '¿En qué momento reciente callaste o te «lavaste las manos» por miedo al qué dirán? ¿Qué harías distinto si pasara hoy?', 'Mañana conocerás a un profeta que huyó en dirección contraria… y a una ciudad entera que cambió en 40 días.', 'Empieza tu Vía Crucis: toma una foto de una cruz de tu casa, de tu parroquia o del camino que recorres cada día, y cuéntanos en una frase a quién le ofreces esta Cuaresma.',
  '[{"id":"d03q1","prompt":"Según el Evangelio de Mateo, ¿qué hizo Pilato antes de entregar a Jesús?","options":["Lo dejó libre","Lo defendió ante la multitud","Se lavó las manos","Huyó de Jerusalén"],"correctIndex":2,"explanation":"Pilato sabía que Jesús era inocente, pero por miedo a la multitud se lavó las manos. Callar ante la injusticia también es elegir."},{"id":"d03q2","type":"order","prompt":"Ordena las primeras estaciones del Vía Crucis","options":["Jesús es condenado a muerte","Jesús carga con la cruz","Jesús cae por primera vez"],"correctIndex":0,"explanation":"Son las estaciones 1, 2 y 3. Cada viernes de este camino seguiremos avanzando hasta completar las catorce."},{"id":"d03q3","type":"fill","prompt":"El Vía Crucis tradicional tiene ___ estaciones","options":["doce","catorce","cuarenta"],"correctIndex":1,"explanation":"Son catorce estaciones, desde la condena de Jesús hasta su sepultura. Las recorreremos completas antes del Domingo de Ramos."}]'::jsonb, true)
ON CONFLICT ("id") DO NOTHING;

INSERT INTO "fiesta_days" ("id", "fiestaId", "dayNumber", "date", "label", "title", "piece", "pieceName", "pieceIcon",
  "stage", "dayType", "theme", "prayer", "purpose", "source", "journalPrompt", "teaser", "photoChallenge", "questions", "published") VALUES (
  'c0a5e5a0-2027-4000-8000-000000000104', 'c0a5e5a0-2027-4000-8000-000000000001', 4, '2027-02-13', 'Día 4', 'Nínive: una ciudad que cambió en 40 días', 'paso-04',
  NULL, NULL, 'ceniza', 'normal',
  '¿Alguna vez te pidieron algo y te hiciste el loco, o te fuiste justo al lado contrario? Eso hizo Jonás. Dios lo envió a Nínive, la gran ciudad enemiga de Israel, y él se subió a un barco rumbo a Tarsis, bien lejos. Ya conoces la historia: tormenta, Jonás al mar y un gran pez que lo traga y lo devuelve a la orilla.

El 40 de la segunda oportunidad

Dios le habla otra vez, y esta vez Jonás obedece. Recorre Nínive anunciando: dentro de cuarenta días, la ciudad será destruida (Jon 3,4). Y pasa lo que nadie esperaba: la gente cree en Dios, proclama un ayuno y se viste de saco, desde el más grande hasta el más pequeño. Hasta el rey se baja del trono y se sienta en la ceniza. Dios ve que se apartan del mal y no envía la destrucción (Jon 3,10).

Segunda pista del 40: es tiempo de conversión, y la conversión siempre es posible. Si una ciudad entera pudo cambiar, tú también puedes. Jesús mismo puso a los ninivitas como ejemplo: ellos se convirtieron con la predicación de Jonás, y aquí hay alguien más grande que Jonás (Mt 12,41).

Fíjate: Dios le dio una segunda oportunidad a Jonás y otra a Nínive. A ti también te la da, todas las veces que haga falta. Convertirse no es volverse perfecto de golpe: es dar media vuelta y empezar a caminar hacia Dios.

Frase para guardar en el corazón: «Conviértete y cree en el Evangelio» (Mc 1,15).

[[mas]]

Dato curioso: el libro de Jonás no termina con la fiesta de Nínive, sino con Jonás enojado porque Dios perdonó (Jon 4). A veces nos cuesta más aceptar la misericordia de Dios con otros que con nosotros.

En grupo: ¿hay alguien a quien nos cuesta creer que Dios pueda cambiar? Recen por esa persona en silencio, por su nombre, y pidan un corazón grande como el de Dios.',
  'Señor, muchas veces me he ido a mi propio Tarsis,
lejos de lo que me pides.
Gracias por buscarme otra vez y darme otra oportunidad.
Cambia mi corazón como cambiaste el de Nínive.
Que no me quede en la queja,
sino que me alegre de tu misericordia con todos. Amén.',
  'Elige un hábito que quieras cambiar en esta Cuaresma y preséntaselo hoy a Dios durante cinco minutos de oración, rezando con el Salmo 51, el salmo del perdón. Luego da el primer paso, por pequeño que sea.', 'Jonás 3,1-10 · Mateo 12,41', '¿Cuál es tu «Tarsis», ese lugar, hábito o excusa al que huyes cuando Dios te pide algo? ¿Qué paso pequeño puedes dar hoy en la dirección correcta?', 'Mañana llegas a tu primer Oasis: Jesús entra al desierto, ayuna cuarenta días… y el tentador aparece.', NULL,
  '[{"id":"d04q1","prompt":"¿Hacia dónde huyó Jonás cuando Dios lo envió a Nínive?","options":["A Jerusalén","A Egipto","A Tarsis","A Belén"],"correctIndex":2,"explanation":"Jonás tomó un barco a Tarsis, en dirección contraria. Pero Dios no se rindió con él y le dio una segunda oportunidad."},{"id":"d04q2","type":"truefalse","prompt":"Cuando escucharon a Jonás, los ninivitas se burlaron y Dios destruyó la ciudad.","options":["Verdadero","Falso"],"correctIndex":1,"explanation":"Al contrario: creyeron en Dios, ayunaron y se apartaron del mal, y Dios no envió la destrucción (Jon 3,10)."},{"id":"d04q3","type":"fill","prompt":"Jonás anunció: «Dentro de ___ días, Nínive será destruida»","options":["cuarenta","siete","tres"],"correctIndex":0,"explanation":"Nínive tuvo cuarenta días para convertirse. El 40 vuelve a aparecer como tiempo de conversión."}]'::jsonb, true)
ON CONFLICT ("id") DO NOTHING;

INSERT INTO "fiesta_days" ("id", "fiestaId", "dayNumber", "date", "label", "title", "piece", "pieceName", "pieceIcon",
  "stage", "dayType", "theme", "prayer", "purpose", "source", "journalPrompt", "teaser", "photoChallenge", "questions", "published") VALUES (
  'c0a5e5a0-2027-4000-8000-000000000105', 'c0a5e5a0-2027-4000-8000-000000000001', 5, '2027-02-14', 'Oasis 1', 'Escrito está: Jesús vence en el desierto', 'paso-05',
  'Piedra del desierto', '🪨', 'desierto', 'oasis',
  'Hoy es 14 de febrero, Día del Amor y la Amistad. Las redes se llenan de corazones, flores y promesas. Y justo hoy, la Iglesia nos lleva al desierto para mirar una prueba de amor de verdad: Jesús que, por nosotros, enfrenta al tentador y no se deja comprar.

Bienvenido a tu primer Oasis. Detente, respira y lee despacio Mateo 4,1-11.

Cuarenta días sin nada

El Espíritu lleva a Jesús al desierto. Allí ayuna cuarenta días y cuarenta noches, y al final siente hambre. Aquí se juntan las pistas: los cuarenta días del diluvio, la conversión de Nínive y los cuarenta años de Israel en el desierto. Jesús vive en sí mismo la historia de su pueblo, pero esta vez sin caer.

Tres tentaciones que también son tuyas

Primera: «Si eres Hijo de Dios, manda que estas piedras se conviertan en panes». Es la tentación del tener: llenar el vacío con cosas, comida, compras o likes. Jesús responde: no solo de pan vive el hombre, sino de toda palabra que sale de la boca de Dios.

Segunda: el diablo lo lleva a lo más alto del Templo y le dice que se tire, porque Dios mandará a sus ángeles. Es la tentación del aparentar, de usar a Dios para lucirse. Jesús responde: no tentarás al Señor tu Dios.

Tercera: desde un monte altísimo le muestra todos los reinos del mundo: «Todo esto te daré si te postras y me adoras». Es la tentación del poder, de vender el alma con tal de ganar. Jesús lo despide: solo a Dios se adora.

El secreto de Jesús

Jesús no negocia con el tentador. Responde siempre con la Palabra de Dios: «Escrito está». Hasta el diablo cita la Biblia (el Salmo 91), pero la tuerce. Jesús la conoce de verdad, porque la ha rezado. Esa es tu arma para estos días. Al final, el diablo se va y los ángeles vienen a servir a Jesús: la tentación no tiene la última palabra.

Tu objeto: la Piedra del desierto

Guárdala en tu mochila. Te recuerda las piedras que el tentador quería convertir en pan, y que tu fuerza no está en tener, aparentar o mandar, sino en Dios.

Frase para guardar en el corazón: «No solo de pan vive el hombre, sino de toda palabra que sale de la boca de Dios» (Mt 4,4).

[[mas]]

Para vivirlo en comunidad: hagan tres grupos, uno por cada tentación (tener, aparentar, poder). Cada grupo piensa cómo se presenta hoy esa tentación a un joven en Ecuador (en el colegio, la U, las redes, el trabajo) y busca en la Biblia una frase para responderle.

Al final compartan sus frases y elijan una como el «Escrito está» del grupo para toda la semana. Pueden escribirla en una piedra y dejarla en el lugar donde se reúnen.',
  'Jesús, tú conociste el hambre, el cansancio y la tentación.
Cuando quiera llenar mi vacío con cosas, sé tú mi pan.
Cuando quiera aparentar, enséñame a ser sencillo.
Cuando quiera ganar a cualquier costo, recuérdame que solo tú eres Dios.
Pon tu Palabra en mi boca para decir, como tú: «Escrito está».
Y envía a tus ángeles cuando me sienta en el desierto. Amén.',
  'Elige la tentación que más te cuesta y renuncia esta semana a algo que la alimenta (compras por impulso, publicar solo para recibir likes, querer tener siempre la última palabra). Hoy busca un versículo de la Biblia para responderle y cópialo en tu celular o cuaderno.', 'Mateo 4,1-11', 'De las tres tentaciones (tener, aparentar, poder), ¿cuál te jala más en este momento de tu vida? ¿Cuándo aparece y qué palabra de Dios podrías responderle?', 'Mañana descubrirás de dónde sacó Jesús sus respuestas: de los cuarenta años de su pueblo en el desierto, comiendo un pan que caía del cielo.', 'Busca una piedra y escribe en ella (o en un papelito junto a ella) «Escrito está» o el nombre de la tentación que quieres vencer, y tómale una foto. Si están en comunidad, junten todas las piedras formando un camino y hagan una foto grupal.',
  '[{"id":"d05q1","type":"order","prompt":"Ordena las tentaciones de Jesús tal como las cuenta Mateo","options":["Convertir las piedras en panes","Tirarse desde lo más alto del Templo","Adorar al diablo a cambio de todos los reinos del mundo"],"correctIndex":0,"explanation":"Tener, aparentar y poder: tres tentaciones que Jesús vence con la Palabra de Dios."},{"id":"d05q2","prompt":"¿Cómo respondió Jesús a cada tentación?","options":["Haciendo un milagro","Con la Palabra de Dios: «Escrito está»","Quedándose en silencio","Discutiendo con argumentos"],"correctIndex":1,"explanation":"Jesús responde siempre con la Escritura, sobre todo con el libro del Deuteronomio. La Palabra rezada es nuestra mejor arma."},{"id":"d05q3","type":"truefalse","prompt":"En el relato de Mateo, el diablo también cita la Biblia para tentar a Jesús.","options":["Verdadero","Falso"],"correctIndex":0,"explanation":"Cita el Salmo 91, pero lo tuerce. Por eso no basta saber frases de la Biblia: hay que conocerla en oración y en la Iglesia."},{"id":"d05q4","type":"fill","prompt":"«No solo de ___ vive el hombre, sino de toda palabra que sale de la boca de Dios»","options":["amor","agua","pan"],"correctIndex":2,"explanation":"Jesús responde con Deuteronomio 8,3: la palabra de Dios alimenta lo que ningún pan puede llenar."},{"id":"d05q5","prompt":"¿Qué pasó al final, cuando el diablo se alejó de Jesús?","options":["Jesús volvió a Nazaret","Se quedó cuarenta días más","Los discípulos lo encontraron dormido","Unos ángeles se acercaron a servirle"],"correctIndex":3,"explanation":"Mt 4,11: el diablo lo dejó y los ángeles vinieron a servirle. La tentación no tiene la última palabra."}]'::jsonb, true)
ON CONFLICT ("id") DO NOTHING;

INSERT INTO "fiesta_days" ("id", "fiestaId", "dayNumber", "date", "label", "title", "piece", "pieceName", "pieceIcon",
  "stage", "dayType", "theme", "prayer", "purpose", "source", "journalPrompt", "teaser", "photoChallenge", "questions", "published") VALUES (
  'c0a5e5a0-2027-4000-8000-000000000106', 'c0a5e5a0-2027-4000-8000-000000000001', 6, '2027-02-15', 'Día 6', 'Maná para hoy: 40 años en el desierto', 'paso-06',
  NULL, NULL, 'desierto', 'normal',
  'Seguro conoces a alguien que vive quejándose: del tráfico, del profe, del calor, del wifi. A veces ese alguien somos nosotros. Pues el pueblo de Israel tenía un récord en eso.

Cuarenta años aprendiendo a confiar

Dios sacó a Israel de la esclavitud de Egipto, pero antes de llegar a la tierra prometida, el pueblo caminó cuarenta años por el desierto. Apenas salieron, empezaron a quejarse: decían que en Egipto, al menos, se sentaban junto a las ollas de carne (Ex 16,3). ¡Preferían ser esclavos con comida que libres con hambre!

Dios responde con paciencia: cada mañana hace caer el maná, un pan sencillo para el día. Pero con una regla: recoger solo lo de ese día. Los que guardaban para el día siguiente lo encontraban lleno de gusanos (Ex 16,20). Dios estaba enseñando a su pueblo a confiar un día a la vez.

Tercera pista del 40: es tiempo de aprender a confiar. Moisés lo resume así: Dios te hizo pasar hambre y te alimentó con el maná, para enseñarte que no solo de pan vive el hombre, sino de todo lo que sale de la boca del Señor (Dt 8,2-3). ¿Te suena? Es la frase con la que Jesús venció la primera tentación. Él aprendió de la historia de su pueblo.

Por eso rezamos «danos hoy nuestro pan de cada día». Y por eso Jesús se nos da como Pan en la Eucaristía: «Yo soy el pan de vida» (Jn 6,35).

Frase para guardar en el corazón: Dios no me da la fuerza de toda la semana de golpe: me da el maná de hoy.

[[mas]]

Reto en grupo, el «semáforo de quejas»: durante la reunión, cada vez que alguien se queja, tiene que transformar su queja en un agradecimiento (por ejemplo: «qué calor» se convierte en «gracias porque tenemos agua para refrescarnos»).

Luego conversen: ¿qué quejas repetimos tanto que ya no vemos el maná de cada día? ¿Qué nos dice que Israel prefiriera volver a la esclavitud?',
  'Señor, perdona mis quejas de cada día,
esas que me roban la alegría y cansan a los demás.
Enséñame a confiar como Israel en el desierto:
un día a la vez, un paso a la vez.
Dame el maná de hoy, y que me baste.
Tú eres mi pan de vida. Amén.',
  'Haz hoy ayuno de quejas: cada vez que estés por quejarte, cámbialo por un «gracias» o simplemente quédate callado. Por la noche, cuenta cuántas veces lo lograste.', 'Deuteronomio 8,2-3 · Éxodo 16,1-21', '¿Qué «ollas de Egipto» extrañas a veces, cosas que te esclavizaban pero te parecían cómodas? ¿Por qué cuesta tanto soltar lo que nos ata?', 'Mañana descubrirás que el desierto no es solo un lugar de prueba: Dios dice que allí quiere hablarte al corazón.', NULL,
  '[{"id":"d06q1","prompt":"¿Cuántos años caminó Israel por el desierto antes de entrar en la tierra prometida?","options":["Siete","Doce","Cuarenta","Cien"],"correctIndex":2,"explanation":"Fueron cuarenta años (Dt 8,2): un tiempo largo para aprender a confiar en Dios y dejar atrás la mentalidad de esclavos."},{"id":"d06q2","type":"truefalse","prompt":"Los israelitas podían guardar el maná para varios días sin problema.","options":["Verdadero","Falso"],"correctIndex":1,"explanation":"El maná guardado se llenaba de gusanos (Ex 16,20), salvo la víspera del sábado. Dios enseñaba a confiar en Él cada día."},{"id":"d06q3","type":"fill","prompt":"En el Padrenuestro pedimos: «Danos hoy nuestro ___ de cada día»","options":["perdón","trabajo","pan"],"correctIndex":2,"explanation":"Como el maná, pedimos lo de hoy, confiando en el Padre. Y Jesús mismo es el Pan de vida."}]'::jsonb, true)
ON CONFLICT ("id") DO NOTHING;

INSERT INTO "fiesta_days" ("id", "fiestaId", "dayNumber", "date", "label", "title", "piece", "pieceName", "pieceIcon",
  "stage", "dayType", "theme", "prayer", "purpose", "source", "journalPrompt", "teaser", "photoChallenge", "questions", "published") VALUES (
  'c0a5e5a0-2027-4000-8000-000000000107', 'c0a5e5a0-2027-4000-8000-000000000001', 7, '2027-02-16', 'Día 7', 'Te llevaré al desierto y te hablaré al corazón', 'paso-07',
  NULL, NULL, 'desierto', 'normal',
  'Haz la prueba: ¿cuánto tiempo aguantas sin mirar el celular? A muchos nos cuesta estar cinco minutos en silencio. Apenas aparece, lo llenamos con música, videos o notificaciones. Pero ¿y si en ese silencio alguien quisiera hablarte?

El desierto como cita

Solemos pensar en el desierto como un lugar de castigo. Pero el profeta Oseas pone en boca de Dios unas palabras de enamorado: la llevaré al desierto y le hablaré al corazón (Os 2,16). Dios habla de su pueblo como de una novia a la que quiere reconquistar. El desierto es una cita: sin ruido, sin distracciones, solo Él y tú.

Jesús lo vivía así. De madrugada, cuando todavía estaba oscuro, se levantaba y se iba a un lugar solitario a orar (Mc 1,35). Y nos enseñó: cuando vayas a orar, entra en tu cuarto, cierra la puerta y ora a tu Padre, que está en lo secreto (Mt 6,6).

Orar no es recitar a toda velocidad. Es estar con alguien que te ama: a veces hablas, a veces escuchas, a veces simplemente estás. San Vicente de Paúl, que trabajó sin descanso por los pobres, sacaba su fuerza de la oración: sin Dios, la caridad se seca.

Cómo hacer tu desierto hoy

Busca un lugar (tu cuarto, la iglesia, un parque). Aleja el celular. Dile a Dios cómo estás, con tus palabras. Lee despacio una frase del Evangelio. Y quédate un rato en silencio, escuchando.

Frase para guardar en el corazón: «La llevaré al desierto y le hablaré al corazón» (Os 2,16).

[[mas]]

Dinámica de los «cinco minutos de desierto»: dejen los celulares en una caja a la entrada, bajen la luz y enciendan una vela en el centro. Hagan cinco minutos de silencio total.

Después, cada uno comparte en una sola palabra cómo se sintió. Para muchos es incómodo al principio, y es normal: el silencio se entrena, como un músculo.',
  'Señor, aquí estoy, sin ruido y sin prisa.
Apago por un rato lo que me distrae
para escucharte a ti.
Llévame a tu desierto y háblame al corazón.
No sé bien cómo orar, pero quiero estar contigo.
Que tu voz sea la más fuerte en mi vida. Amén.',
  'Regálale a Dios hoy diez minutos de desierto: sin celular, en un lugar tranquilo, dile cómo estás y quédate en silencio escuchándolo.', 'Oseas 2,16 · Marcos 1,35 · Mateo 6,6', '¿Qué ruidos, de afuera o de adentro, no te dejan escuchar a Dios? Si Él te hablara hoy al corazón, ¿qué crees que te diría?', 'Mañana conocerás a un profeta tan cansado que quería rendirse… y al pan que le dio fuerzas para caminar cuarenta días.', NULL,
  '[{"id":"d07q1","type":"truefalse","prompt":"Según el profeta Oseas, Dios lleva a su pueblo al desierto para castigarlo y alejarse de él.","options":["Verdadero","Falso"],"correctIndex":1,"explanation":"Es al revés: Dios lo lleva al desierto para «hablarle al corazón» (Os 2,16). El desierto es una cita de amor."},{"id":"d07q2","prompt":"Según Marcos 1,35, ¿qué hacía Jesús de madrugada?","options":["Pescaba con sus discípulos","Predicaba en el Templo","Se iba a un lugar solitario a orar","Visitaba a sus amigos de Betania"],"correctIndex":2,"explanation":"Jesús buscaba momentos de silencio para estar con el Padre. Si Él lo necesitaba, nosotros también."},{"id":"d07q3","type":"order","prompt":"Ordena los pasos para hacer tu «desierto» de oración, como te los propuso el tema de hoy","options":["Busca un lugar y aleja el celular","Dile a Dios cómo estás, con tus palabras","Lee despacio una frase del Evangelio","Quédate en silencio, escuchando"],"correctIndex":0,"explanation":"Hablar, escuchar la Palabra y quedarse en silencio: así la oración se vuelve un encuentro."}]'::jsonb, true)
ON CONFLICT ("id") DO NOTHING;

INSERT INTO "fiesta_days" ("id", "fiestaId", "dayNumber", "date", "label", "title", "piece", "pieceName", "pieceIcon",
  "stage", "dayType", "theme", "prayer", "purpose", "source", "journalPrompt", "teaser", "photoChallenge", "questions", "published") VALUES (
  'c0a5e5a0-2027-4000-8000-000000000108', 'c0a5e5a0-2027-4000-8000-000000000001', 8, '2027-02-17', 'Día 8', 'Levántate y come: el camino es largo', 'paso-08',
  NULL, NULL, 'desierto', 'normal',
  'Hay días en que todo cansa: las tareas, la casa, los problemas, uno mismo. Días de tirarse en la cama y decir «ya no puedo más». Si alguna vez te has sentido así, hoy te presento a un amigo: el profeta Elías.

Un profeta agotado

Elías había sido valiente, pero la reina Jezabel juró matarlo. Huyó al desierto, se sentó bajo un arbusto y le pidió a Dios morirse: ¡basta ya, Señor! (1 Re 19,4). Y se quedó dormido.

¿Qué hace Dios? No lo regaña ni le da un sermón. Le manda un ángel que lo toca y le dice: levántate y come. Junto a su cabeza hay un pan cocido sobre piedras y un jarro de agua. Elías come, bebe y vuelve a dormir. El ángel regresa: levántate y come, porque el camino es demasiado largo para ti. Y con la fuerza de ese alimento, Elías camina cuarenta días y cuarenta noches hasta el Horeb, el monte de Dios (1 Re 19,8). Allí Dios no aparece en el huracán, ni en el terremoto, ni en el fuego, sino en un susurro de brisa suave (1 Re 19,12).

Cuarta pista del 40: es un camino largo que no se hace con las propias fuerzas. Dios te da pan para el camino, y para nosotros ese pan es, sobre todo, la Eucaristía.

Si tu cansancio es muy hondo o alguna vez has pensado en no querer vivir, no lo cargues solo: háblalo con alguien de confianza (tu familia, tu asesor, un sacerdote o un profesional). Pedir ayuda también es levantarse.

Y tú puedes ser ángel para otro: acercarte al que está agotado, sin sermones, con un pan y una mano. Eso es ser vicentino.

Frase para guardar en el corazón: «Levántate y come, porque el camino es demasiado largo para ti» (1 Re 19,7).

[[mas]]

En grupo: Elías necesitó comer, dormir y que alguien lo tocara. Antes de las palabras, vino el cuidado.

Pregúntense: ¿quién de nuestra comunidad está agotado y necesita un «levántate y come»? Piensen un gesto concreto para esta semana: compartir algo de comer, acompañarlo, escribirle. Y, si pueden, vayan juntos a una Misa entre semana a recibir el Pan del camino.',
  'Señor, hay días en que me siento como Elías:
cansado, sin ganas, con ganas de rendirme.
Gracias porque no me regañas: me levantas.
Dame el pan que necesito para el camino,
sobre todo tu Cuerpo en la Eucaristía.
Y hazme ángel para otros que están agotados. Amén.',
  'Sé hoy el ángel de alguien cansado (un familiar, un compañero, un vecino): ofrécele algo concreto, como un café, ayuda con una tarea o un rato de compañía, sin sermones.', '1 Reyes 19,1-13', '¿Qué te está cansando más en este tiempo? ¿Qué «pan» necesitas hoy para seguir caminando, y a quién podrías pedírselo?', 'Mañana Isaías te contará qué tipo de ayuno le gusta de verdad a Dios… y no es el que imaginas.', NULL,
  '[{"id":"d08q1","prompt":"¿Qué le dijo el ángel a Elías cuando estaba agotado bajo el arbusto?","options":["Vuelve a tu casa","Ve a predicar a Nínive","Ayuna cuarenta días","Levántate y come"],"correctIndex":3,"explanation":"Antes de pedirle nada, Dios lo cuida: le da pan, agua y descanso. Así trata Dios a los que están agotados."},{"id":"d08q2","type":"fill","prompt":"Con la fuerza de aquel alimento, Elías caminó cuarenta días y cuarenta noches hasta el monte ___","options":["Horeb","Tabor","Calvario"],"correctIndex":0,"explanation":"El Horeb es otro nombre del Sinaí, el monte de Dios. Allí se encontraría con Él."},{"id":"d08q3","type":"truefalse","prompt":"En el monte, Dios se manifestó a Elías en un susurro de brisa suave, no en el huracán ni en el fuego.","options":["Verdadero","Falso"],"correctIndex":0,"explanation":"Dios muchas veces habla en lo pequeño y silencioso (1 Re 19,12). Por eso necesitamos silencio para escucharlo."}]'::jsonb, true)
ON CONFLICT ("id") DO NOTHING;

INSERT INTO "fiesta_days" ("id", "fiestaId", "dayNumber", "date", "label", "title", "piece", "pieceName", "pieceIcon",
  "stage", "dayType", "theme", "prayer", "purpose", "source", "journalPrompt", "teaser", "photoChallenge", "questions", "published") VALUES (
  'c0a5e5a0-2027-4000-8000-000000000109', 'c0a5e5a0-2027-4000-8000-000000000001', 9, '2027-02-18', 'Día 9', 'El ayuno que le gusta a Dios', 'paso-09',
  NULL, NULL, 'desierto', 'normal',
  'Imagina a alguien que el viernes no come carne, pero ese mismo día le grita a su mamá, ignora al compañero que está solo y deja un comentario cruel en redes. ¿Ayunó? Técnicamente, sí. Pero ¿a Dios le gusta ese ayuno?

Un ayuno con los brazos abiertos

En tiempos de Isaías, la gente ayunaba y se quejaba de que Dios no les hacía caso. Y Dios responde, en resumen: ayunan, pero siguen peleando y explotando a los demás. Luego explica cuál es el ayuno que Él quiere: romper las cadenas injustas, compartir tu pan con el hambriento, abrir tu casa al pobre sin techo, vestir al que no tiene ropa y no desentenderte de tu hermano. Entonces tu luz brillará como la aurora (Is 58,6-8).

En la Biblia, el ayuno es algo serio. Moisés estuvo cuarenta días y cuarenta noches con el Señor en el Sinaí, sin comer pan ni beber agua, y escribió las palabras de la alianza (Ex 34,28). Pero el ayuno nunca es un récord personal: es hacer espacio por dentro para Dios y por fuera para los demás. Lo que me ahorro al renunciar a algo se convierte en limosna, en tiempo, en ayuda.

Los ojos de san Vicente

San Vicente de Paúl lo entendió muy bien. Él decía: «Los pobres son nuestros amos y señores». No los veía como un proyecto, sino como personas a las que se sirve con respeto, porque en ellos está Cristo. Ese es el ayuno vicentino: menos para mí, más para el otro.

Frase para guardar en el corazón: Comparte tu pan con el hambriento, y tu luz brillará como la aurora (cf. Is 58,7-8).

[[mas]]

Dinámica de la «alcancía de Cuaresma»: que cada uno, si puede, renuncie durante la semana a algo pequeño (una golosina, una recarga extra, un antojo) y deposite ese valor en una alcancía común. Si no hay dinero, se puede ofrecer tiempo.

Al final de la Cuaresma decidan juntos a quién servir con lo reunido: una familia necesitada, un comedor, un hogar de ancianos. Lo importante no es la cantidad, sino aprender a mirar al otro.',
  'Señor, no quiero un ayuno de apariencias.
Que lo que dejo de comer, de comprar o de usar
se convierta en pan para otro.
Abre mis ojos para ver a los que tú amas primero:
los pobres, los solos, los olvidados.
Que mi luz brille, no para que me vean a mí,
sino para que te vean a ti. Amén.',
  'Comparte hoy algo tuyo con alguien que lo necesite: tu refrigerio, ropa en buen estado que ya no usas o tu tiempo para ayudar en una tarea. Hazlo en secreto, sin publicarlo.', 'Isaías 58,6-9 · Éxodo 34,28', 'Si Dios mirara tu ayuno de estos días, ¿vería un récord personal o un espacio abierto para los demás? ¿A quién has dejado de ver por estar ocupado en ti mismo?', 'Mañana es viernes: en el Vía Crucis te encontrarás con una madre, con un hombre obligado a ayudar y con una mujer valiente.', NULL,
  '[{"id":"d09q1","prompt":"Según Isaías 58, ¿cuál es el ayuno que Dios quiere?","options":["No comer nada durante una semana","Rezar en voz alta para que todos vean","Compartir el pan con el hambriento y no desentenderse del hermano","Vestirse de saco todos los días"],"correctIndex":2,"explanation":"El ayuno que agrada a Dios abre las manos a los demás: compartir, liberar, vestir, acoger."},{"id":"d09q2","type":"fill","prompt":"San Vicente de Paúl decía: «Los pobres son nuestros amos y ___»","options":["amigos","señores","hermanos"],"correctIndex":1,"explanation":"Para san Vicente, servir al pobre es servir a Cristo, y por eso se le sirve con respeto, como a un señor."},{"id":"d09q3","type":"truefalse","prompt":"Según el libro del Éxodo, Moisés estuvo cuarenta días y cuarenta noches con el Señor en el Sinaí.","options":["Verdadero","Falso"],"correctIndex":0,"explanation":"Así lo dice Éxodo 34,28. Otro 40 de la Biblia: un tiempo largo a solas con Dios, del que nace la alianza."}]'::jsonb, true)
ON CONFLICT ("id") DO NOTHING;

INSERT INTO "fiesta_days" ("id", "fiestaId", "dayNumber", "date", "label", "title", "piece", "pieceName", "pieceIcon",
  "stage", "dayType", "theme", "prayer", "purpose", "source", "journalPrompt", "teaser", "photoChallenge", "questions", "published") VALUES (
  'c0a5e5a0-2027-4000-8000-000000000110', 'c0a5e5a0-2027-4000-8000-000000000001', 10, '2027-02-19', 'Día 10', 'Encuentros en el camino de la cruz', 'paso-10',
  NULL, NULL, 'desierto', 'viacrucis',
  'Segundo viernes de Cuaresma. Retomamos el Vía Crucis donde lo dejamos: Jesús acaba de levantarse de su primera caída. Hoy el camino de la cruz se llena de rostros: tres encuentros, tres maneras de acompañar al que sufre. Reza despacio.

04 Jesús encuentra a su Madre

María no puede quitarle la cruz, pero no se va. Sus miradas se cruzan, y eso basta.
A veces no podemos solucionar el dolor de alguien, pero sí podemos quedarnos a su lado, como María.
Te adoramos, oh Cristo, y te bendecimos. / Porque por tu santa cruz redimiste al mundo.

05 Simón de Cirene ayuda a Jesús a llevar la cruz

Simón venía del campo y lo obligaron a cargar la cruz detrás de Jesús (Lc 23,26). No era su plan.
Pero, sin saberlo, ayudó al Hijo de Dios. Cuando ayudas a un pobre, a un enfermo o a alguien de tu casa, aunque te incomode, eres Cirineo de Cristo.
Te adoramos, oh Cristo, y te bendecimos. / Porque por tu santa cruz redimiste al mundo.

06 La Verónica enjuga el rostro de Jesús

La tradición cuenta que una mujer se abrió paso entre la gente y limpió con un paño el rostro de Jesús.
Fue valiente cuando otros se burlaban. La caridad a veces exige atreverse.
Te adoramos, oh Cristo, y te bendecimos. / Porque por tu santa cruz redimiste al mundo.

Frase para guardar en el corazón: Cada vez que lo hicieron con uno de estos hermanos míos más pequeños, conmigo lo hicieron (cf. Mt 25,40).

[[mas]]

Para el grupo: el Cirineo es casi un retrato del voluntario vicentino. Conversen: ¿qué cruces de otros hemos ayudado a cargar como comunidad? ¿Cuáles hemos evitado porque «no era nuestro plan»?

Escriban en un papelito el nombre o la situación de alguien a quien quieren acompañar en esta Cuaresma y colóquenlo al pie de una cruz. Recen por esas personas al final de cada reunión.',
  'Jesús, en tu camino encontraste a tu Madre, a Simón y a la Verónica.
Que yo también me encuentre contigo en los que sufren.
Dame la fidelidad de María para quedarme,
la disponibilidad de Simón para cargar
y el valor de la Verónica para acercarme. Amén.',
  'Sé Cirineo hoy: ayuda a alguien a cargar algo pesado, de verdad o en sentido figurado (una tarea, un quehacer de la casa, una preocupación). Y vive la abstinencia de carne del viernes.', 'Vía Crucis, estaciones 4, 5 y 6 · Lucas 23,26-27', '¿Con cuál de los tres te identificas más: María, que se queda; Simón, que carga; o la Verónica, que se atreve? ¿Quién ha sido Cirineo para ti en un momento difícil?', 'Mañana juntaremos todas las pistas: ¿por qué Dios usa tanto el número 40? Después, prepárate para subir al monte.', 'Como el Cireneo y la Verónica: comparte una foto de un gesto de ayuda que hiciste esta semana (cargar algo, acompañar a alguien, servir en casa). Si salen otras personas, pide permiso primero.',
  '[{"id":"d10q1","type":"order","prompt":"Ordena las estaciones del Vía Crucis de hoy","options":["Jesús encuentra a su Madre","Simón de Cirene ayuda a Jesús a llevar la cruz","La Verónica enjuga el rostro de Jesús"],"correctIndex":0,"explanation":"Son las estaciones 4, 5 y 6: tres encuentros que nos enseñan a acompañar al que sufre."},{"id":"d10q2","prompt":"Según Lucas 23,26, ¿de dónde venía Simón de Cirene cuando lo obligaron a cargar la cruz?","options":["Del Templo","Del campo","Del mar de Galilea","Del palacio de Herodes"],"correctIndex":1,"explanation":"Venía del campo, quizá de trabajar. No lo eligió, pero su ayuda quedó para siempre en la historia de la salvación."},{"id":"d10q3","type":"truefalse","prompt":"El encuentro de la Verónica con Jesús está narrado en el Evangelio de Juan.","options":["Verdadero","Falso"],"correctIndex":1,"explanation":"La Verónica no aparece en los Evangelios: su gesto nos llega por la tradición de la Iglesia, que lo incluyó en el Vía Crucis."}]'::jsonb, true)
ON CONFLICT ("id") DO NOTHING;

INSERT INTO "fiesta_days" ("id", "fiestaId", "dayNumber", "date", "label", "title", "piece", "pieceName", "pieceIcon",
  "stage", "dayType", "theme", "prayer", "purpose", "source", "journalPrompt", "teaser", "photoChallenge", "questions", "published") VALUES (
  'c0a5e5a0-2027-4000-8000-000000000111', 'c0a5e5a0-2027-4000-8000-000000000001', 11, '2027-02-20', 'Día 11', 'El mapa del 40: todas las pistas juntas', 'paso-11',
  NULL, NULL, 'desierto', 'normal',
  'Llevas diez días de camino: cruzaste la Puerta de Ceniza y estás por salir del Desierto. Antes de subir al Monte, hagamos como los detectives: pongamos todas las pistas sobre la mesa.

Los 40 de la Biblia

Diluvio: llovió cuarenta días y cuarenta noches, y la tierra empezó de nuevo (Gn 7,12).
Moisés: estuvo cuarenta días y cuarenta noches en el monte Sinaí, con Dios (Ex 24,18).
Israel: caminó cuarenta años por el desierto, aprendiendo a confiar (Dt 8,2).
Elías: caminó cuarenta días y cuarenta noches hasta el Horeb, el monte de Dios (1 Re 19,8).
Nínive: tuvo cuarenta días para convertirse, y lo hizo (Jon 3,4).
Jesús: ayunó cuarenta días y cuarenta noches en el desierto y venció al tentador (Mt 4,2).

Y falta uno, el más alegre: después de resucitar, Jesús se apareció a sus discípulos durante cuarenta días, hablándoles del Reino de Dios, antes de subir al cielo (Hch 1,3).

Lo que tienen en común

En la Biblia, el 40 no es un número cualquiera: es un tiempo completo, suficiente para que algo cambie de verdad. Es tiempo de prueba, de purificación y de preparación. Y nunca termina en la nada: termina en algo nuevo. Una tierra lavada, una alianza, un encuentro con Dios en el monte, una ciudad salvada, la victoria sobre la tentación.

Mira el último: los cuarenta días de Pascua. Nuestra Cuaresma prepara una fiesta tan grande que dura cincuenta días, hasta Pentecostés. El desierto lleva a la vida.

Frase para guardar en el corazón: Mi Cuaresma no termina en ceniza: termina en Pascua.

[[mas]]

Una nota honesta: en la liturgia, la Cuaresma va del Miércoles de Ceniza hasta el Jueves Santo, antes de la Misa de la Cena del Señor, y la cuenta tradicional de los cuarenta días de penitencia no incluye los domingos, porque cada domingo es una pequeña Pascua. Nuestro mapa cuenta 40 días seguidos hasta el Domingo de Ramos para que cada día tenga su paso. Lo importante no es la calculadora, sino el sentido: un tiempo completo para cambiar.

En grupo: ¿cuál de los 40 de la Biblia se parece más a lo que estamos viviendo como comunidad?',
  'Dios de los cuarenta días,
tú usaste la lluvia, el monte, el desierto y el camino
para preparar a tu pueblo para algo nuevo.
Usa también esta Cuaresma para prepararme a mí.
Que no me quede a mitad de camino.
Llévame del desierto a la Pascua. Amén.',
  'Haz hoy un ayuno digital: elige tres horas seguidas sin redes sociales ni videos, y usa parte de ese tiempo para releer los compromisos que escribiste el Miércoles de Ceniza.', 'Génesis 7,12 · Éxodo 24,18 · Deuteronomio 8,2 · 1 Reyes 19,8 · Jonás 3,4 · Mateo 4,2 · Hechos 1,3', 'De todas las historias del 40, ¿cuál se parece más a lo que estás viviendo ahora? ¿Qué «algo nuevo» te gustaría que Dios hiciera en ti al final de este camino?', 'Mañana subes al Monte: Moisés y Elías, los dos de los cuarenta días, aparecerán junto a Jesús, y su rostro brillará como el sol.', NULL,
  '[{"id":"d11q1","type":"order","prompt":"Ordena estas historias del 40 según aparecen en la Biblia","options":["El diluvio en tiempos de Noé","Moisés en el monte Sinaí","Elías camina hasta el Horeb","Jesús ayuna en el desierto","Jesús resucitado se aparece durante cuarenta días"],"correctIndex":0,"explanation":"Del Génesis a los Hechos de los Apóstoles, el 40 atraviesa toda la Biblia como tiempo de preparación."},{"id":"d11q2","prompt":"¿Qué tienen en común los 40 de la Biblia?","options":["Son siempre castigos de Dios","Son fechas exactas del calendario","Solo aparecen en el Antiguo Testamento","Son un tiempo de prueba y preparación que termina en algo nuevo"],"correctIndex":3,"explanation":"El 40 es un tiempo completo para cambiar, y siempre desemboca en algo nuevo: una alianza, un encuentro, la Pascua."},{"id":"d11q3","type":"truefalse","prompt":"Según Hechos 1,3, Jesús resucitado se apareció a sus discípulos durante cuarenta días antes de subir al cielo.","options":["Verdadero","Falso"],"correctIndex":0,"explanation":"Por eso la Ascensión se celebra cuarenta días después de Pascua. El último 40 de la Biblia es un 40 de alegría."}]'::jsonb, true)
ON CONFLICT ("id") DO NOTHING;

INSERT INTO "fiesta_days" ("id", "fiestaId", "dayNumber", "date", "label", "title", "piece", "pieceName", "pieceIcon",
  "stage", "dayType", "theme", "prayer", "purpose", "source", "journalPrompt", "teaser", "photoChallenge", "questions", "published") VALUES (
  'c0a5e5a0-2027-4000-8000-000000000112', 'c0a5e5a0-2027-4000-8000-000000000001', 12, '2027-02-21', 'Oasis 2', 'Escúchenlo: el rostro que brilla en el monte', 'paso-12',
  'Tablas de la Ley', '📜', 'monte', 'oasis',
  '¿Has subido alguna vez a un cerro o a un mirador de madrugada? Cuesta: frío, cansancio, falta de aire. Pero cuando llegas arriba y sale el sol, entiendes por qué valió la pena. Hoy Jesús te invita a subir con Él.

Bienvenido al Monte, tu segundo Oasis. Lee con calma Mateo 17,1-9.

Lo que pasó en el monte

Jesús toma a Pedro, Santiago y Juan y los lleva aparte a un monte alto (la tradición lo ubica en el Tabor). Allí se transfigura: su rostro brilla como el sol y su ropa se vuelve blanca como la luz. Y aparecen Moisés y Elías conversando con Él.

¿Te acuerdas de ellos? Son los dos de los cuarenta días. Moisés pasó cuarenta días en el Sinaí, donde recibió las tablas de la Ley; Elías caminó cuarenta días hasta el Horeb, que es otro nombre del mismo monte. Moisés representa la Ley y Elías a los profetas: todo el Antiguo Testamento está ahí, señalando a Jesús.

Pedro, emocionado, propone hacer tres tiendas para quedarse. Pero una nube luminosa los cubre y se oye una voz: «Este es mi Hijo amado, en quien me complazco; escúchenlo». Los discípulos caen al suelo llenos de miedo. Jesús se acerca, los toca y les dice: «Levántense, no tengan miedo». Al alzar los ojos, ya no ven a nadie más que a Jesús solo.

Por qué justo ahora

Jesús sabía que pronto vendría la cruz, y quiso que sus amigos vieran antes su gloria, para que no perdieran la fe en el Calvario. Por eso, al bajar, les pide que no cuenten nada hasta que Él resucite. Es un adelanto de la Pascua en plena Cuaresma: la cruz no es el final.

Tu objeto: las Tablas de la Ley

Las tablas recuerdan los cuarenta días de Moisés y los mandamientos, que no son una jaula, sino un camino de libertad. Y hoy el Padre añade la ley más corta de todas: escúchenlo. Todo se resume en escuchar a Jesús.

Frase para guardar en el corazón: «Este es mi Hijo amado, en quien me complazco; escúchenlo» (Mt 17,5).

[[mas]]

Para vivirlo en comunidad: si pueden, vayan juntos a un lugar alto y seguro (un mirador, la terraza de la parroquia) o simplemente salgan a mirar el cielo. Lean el Evangelio en voz alta y hagan cinco minutos de silencio.

Luego compartan: ¿cuál ha sido un «momento Tabor» en mi vida, un momento en que sentí a Dios muy cerca? ¿Cómo me ayuda ese recuerdo cuando llegan los días difíciles?',
  'Jesús, que brillaste en el monte como el sol,
súbeme contigo, aunque me cueste el camino.
Quiero ver tu rostro para no perder la fe cuando llegue la cruz.
Padre, enséñame a escuchar a tu Hijo amado
por encima de todas las voces que me rodean.
Y cuando tenga miedo, tócame y dime: «Levántate, no tengas miedo». Amén.',
  'Escucha hoy a Jesús: lee despacio Mateo 17,1-9, anota una frase que te toque y repítela varias veces durante el día.', 'Mateo 17,1-9', '¿Cuál ha sido tu «momento Tabor», un momento en que sentiste a Dios muy cerca? ¿Qué voces escuchas más que la de Jesús en tu día a día?', 'Mañana conocerás mejor a Pedro, el de las tres tiendas: un pescador impulsivo al que Jesús le confió las llaves de su Iglesia.', 'Desde un lugar alto y seguro (un mirador, una terraza, una ventana con vista), toma una foto del cielo o del paisaje junto a un papel escrito a mano que diga «Escúchenlo». Si van en comunidad, que salgan todos mirando hacia la luz.',
  '[{"id":"d12q1","prompt":"¿Qué discípulos subieron con Jesús al monte de la Transfiguración?","options":["Pedro, Santiago y Juan","Pedro, Andrés y Mateo","Juan, Tomás y Felipe","Santiago, Felipe y Judas"],"correctIndex":0,"explanation":"Pedro, Santiago y Juan son los mismos que Jesús llevará consigo a orar en Getsemaní, la noche de la Pasión."},{"id":"d12q2","type":"fill","prompt":"La voz del Padre dijo: «Este es mi Hijo amado, en quien me complazco; ___»","options":["síganlo","escúchenlo","adórenlo"],"correctIndex":1,"explanation":"La única orden del Padre en el monte es escuchar a Jesús. Ese es el camino de todo discípulo."},{"id":"d12q3","prompt":"¿Qué tienen en común Moisés y Elías, los que aparecen junto a Jesús?","options":["Ambos fueron reyes de Israel","Ambos fueron apóstoles de Jesús","Ambos vivieron cuarenta días junto al monte de Dios (Sinaí-Horeb)","Ambos nacieron en Belén"],"correctIndex":2,"explanation":"Moisés (la Ley) y Elías (los profetas) vivieron sus cuarenta días en el monte de Dios, y hoy aparecen señalando a Jesús."},{"id":"d12q4","type":"truefalse","prompt":"Al bajar del monte, Jesús les pidió que contaran a todos lo que habían visto.","options":["Verdadero","Falso"],"correctIndex":1,"explanation":"Les pidió no contarlo hasta que Él resucitara (Mt 17,9). La Transfiguración solo se entiende del todo a la luz de la Pascua."},{"id":"d12q5","type":"order","prompt":"Ordena lo que pasó en el monte","options":["Jesús se transfigura y aparecen Moisés y Elías","Pedro propone hacer tres tiendas","Una nube luminosa los cubre y se oye la voz del Padre","Jesús los toca y les dice: «Levántense, no tengan miedo»"],"correctIndex":0,"explanation":"Del deslumbramiento al miedo, y del miedo a la confianza: Jesús siempre termina tocándonos y levantándonos."}]'::jsonb, true)
ON CONFLICT ("id") DO NOTHING;

INSERT INTO "fiesta_days" ("id", "fiestaId", "dayNumber", "date", "label", "title", "piece", "pieceName", "pieceIcon",
  "stage", "dayType", "theme", "prayer", "purpose", "source", "journalPrompt", "teaser", "photoChallenge", "questions", "published") VALUES (
  'c0a5e5a0-2027-4000-8000-000000000113', 'c0a5e5a0-2027-4000-8000-000000000001', 13, '2027-02-22', 'Día 13', 'Pedro: la roca que también lloró', 'paso-13',
  NULL, NULL, 'monte', 'normal',
  '¿Conoces a alguien que habla antes de pensar, que se lanza a todo y a veces mete la pata? Ese era Pedro. Ayer lo vimos en el monte proponiendo tres tiendas sin saber bien lo que decía. Hoy, 22 de febrero, la Iglesia celebra la Cátedra de san Pedro: la misión que Jesús le confió y que hoy continúa en el Papa.

De pescador a roca

Un día Jesús preguntó a sus discípulos: «Y ustedes, ¿quién dicen que soy yo?». Pedro respondió: «Tú eres el Mesías, el Hijo de Dios vivo». Entonces Jesús le dijo que él era Pedro, y que sobre esa piedra edificaría su Iglesia, y le prometió las llaves del Reino de los Cielos (Mt 16,15-19). Simón, un pescador de Galilea, se convirtió en la roca.

Una roca con grietas

Pero esta roca también se quebró. En la noche de la Pasión, Pedro negó tres veces conocer a Jesús. Cuando cantó el gallo, Jesús lo miró, Pedro recordó sus palabras y lloró amargamente (Lc 22,61-62). Lo volveremos a vivir en Semana Santa. Lo hermoso es que Jesús ya había rezado por él para que su fe no se apagara (Lc 22,32). Y después de resucitar, le preguntó tres veces si lo amaba y le confió de nuevo sus ovejas (Jn 21,15-17).

Pedro nos enseña que Dios no elige a los perfectos, sino a los que se dejan levantar. Tus caídas no cancelan tu llamado.

Hoy es un buen día para rezar por el Papa, sucesor de Pedro, que sirve a la unidad de toda la Iglesia.

Frase para guardar en el corazón: «Tú eres el Mesías, el Hijo de Dios vivo» (Mt 16,16).

[[mas]]

Dato: «cátedra» significa silla. En las iglesias, la cátedra es la sede desde donde el obispo enseña y guía a su pueblo. Celebrar la Cátedra de san Pedro es celebrar el servicio de unidad que Jesús confió a Pedro y a sus sucesores.

En grupo: Jesús le preguntó a Pedro «¿quién dicen que soy yo?». Que cada uno responda con sus propias palabras, sin frases aprendidas: ¿quién es Jesús para mí hoy?',
  'Señor Jesús, tú elegiste a Pedro con sus miedos y su entusiasmo.
Gracias porque tampoco a mí me pides ser perfecto.
Cuando caiga, mírame como miraste a Pedro,
y dame lágrimas que limpian, no que hunden.
Cuida al Papa, sucesor de Pedro:
dale fuerza, sabiduría y alegría para guiar a tu Iglesia. Amén.',
  'Reza hoy un Padrenuestro, un Avemaría y un Gloria por el Papa y por la unidad de la Iglesia, y pregúntale a alguien de tu familia o de tu grupo quién es Jesús para él o ella.', 'Mateo 16,13-19 · Lucas 22,31-32.54-62 · Juan 21,15-17', 'Si Jesús te mirara a los ojos y te preguntara hoy «¿quién soy yo para ti?», ¿qué le responderías con total sinceridad?', 'Mañana abrimos las Tablas de la Ley: diez palabras que, aunque no lo parezca, son un mapa hacia la libertad.', NULL,
  '[{"id":"d13q1","type":"fill","prompt":"Jesús le dijo a Pedro: «Tú eres Pedro, y sobre esta ___ edificaré mi Iglesia»","options":["montaña","ciudad","piedra"],"correctIndex":2,"explanation":"El nombre Pedro viene de «piedra». Jesús construye su Iglesia sobre la fe de Pedro y sobre su misión."},{"id":"d13q2","prompt":"¿Qué significa la palabra «cátedra»?","options":["Templo","Silla o sede desde donde se enseña","Llave","Corona"],"correctIndex":1,"explanation":"La cátedra es la sede del obispo. La de Pedro simboliza su misión de enseñar y guiar en la unidad."},{"id":"d13q3","type":"truefalse","prompt":"Después de negar a Jesús, Pedro quedó rechazado para siempre y ya no recibió ninguna misión.","options":["Verdadero","Falso"],"correctIndex":1,"explanation":"Jesús resucitado le preguntó tres veces si lo amaba y le confió sus ovejas (Jn 21,15-17). Las caídas no cancelan el llamado."}]'::jsonb, true)
ON CONFLICT ("id") DO NOTHING;

INSERT INTO "fiesta_days" ("id", "fiestaId", "dayNumber", "date", "label", "title", "piece", "pieceName", "pieceIcon",
  "stage", "dayType", "theme", "prayer", "purpose", "source", "journalPrompt", "teaser", "photoChallenge", "questions", "published") VALUES (
  'c0a5e5a0-2027-4000-8000-000000000114', 'c0a5e5a0-2027-4000-8000-000000000001', 14, '2027-02-23', 'Día 14', 'Diez palabras para ser libre', 'paso-14',
  NULL, NULL, 'monte', 'normal',
  'Imagina que llegas a una ciudad desconocida sin mapa, sin GPS y sin señales de tránsito. «¡Libertad total!», dirías. Pero a los diez minutos estarías perdido. Las señales no te quitan libertad: te ayudan a llegar.

Primero libres, después la Ley

Cuando Dios entrega los mandamientos en el Sinaí, no empieza con una orden, sino recordando un regalo: Yo soy el Señor, tu Dios, que te saqué de Egipto, de la casa de la esclavitud (Ex 20,2). Primero Dios libera a su pueblo, y después le da diez palabras para que no vuelva a ser esclavo. Los mandamientos no son una jaula: son el mapa de la libertad.

Los diez, como los aprendimos en el catecismo

1) Amarás a Dios sobre todas las cosas.
2) No tomarás el nombre de Dios en vano.
3) Santificarás las fiestas.
4) Honrarás a tu padre y a tu madre.
5) No matarás.
6) No cometerás actos impuros.
7) No robarás.
8) No darás falso testimonio ni mentirás.
9) No consentirás pensamientos ni deseos impuros.
10) No codiciarás los bienes ajenos.

Jesús los resume en dos: amar a Dios con todo el corazón, con toda el alma y con toda la mente, y amar al prójimo como a uno mismo (Mt 22,37-40). Los tres primeros miran a Dios; los otros siete, a los demás.

Un espejo para preparar la confesión

En Cuaresma, los mandamientos sirven de espejo para el examen de conciencia. No para hundirte, sino para ver con claridad dónde necesitas la misericordia de Dios. Pronto, en el Pozo, hablaremos de la confesión: este es un buen primer paso.

Frase para guardar en el corazón: «Si me aman, guardarán mis mandamientos» (Jn 14,15).

[[mas]]

Dinámica: escriban los diez mandamientos en tarjetas y repártanlas. Cada uno traduce el suyo a la vida de un joven de hoy. Por ejemplo, «no darás falso testimonio» incluye inventar o reenviar chismes en los chats; «santificarás las fiestas» incluye vivir de verdad la Misa del domingo y el descanso en familia.

Compartan y descubran juntos qué cosa valiosa protege cada mandamiento: la vida, la familia, la verdad, la confianza, el corazón.',
  'Señor, tú me sacaste de muchas esclavitudes
y me diste tu Palabra como mapa.
Que no vea tus mandamientos como una jaula,
sino como un camino para amar de verdad.
Muéstrame con cariño dónde me he perdido,
para volver a ti con confianza. Amén.',
  'Antes de dormir, haz un examen de conciencia de diez minutos repasando los mandamientos uno por uno: agradece lo bueno, pide perdón por lo que falló y anota si quieres confesarte en estas semanas.', 'Éxodo 20,1-17 · Mateo 22,36-40', '¿Cuál de los diez mandamientos te cuesta más vivir en este momento? ¿Qué esclavitud se esconde detrás de esa dificultad?', 'Mañana aprenderemos algo que parece fácil pero casi nadie hace bien: escuchar. Fue la única orden del Padre en el monte.', NULL,
  '[{"id":"d14q1","prompt":"¿Con qué empieza Dios la entrega de los mandamientos en Éxodo 20,2?","options":["Con una advertencia de castigo","Con una lista de sacrificios para el Templo","Recordando que Él sacó a su pueblo de la esclavitud de Egipto"],"correctIndex":2,"explanation":"Primero Dios libera y después da la Ley: los mandamientos son para vivir como personas libres."},{"id":"d14q2","type":"order","prompt":"Ordena los cuatro primeros mandamientos","options":["Amarás a Dios sobre todas las cosas","No tomarás el nombre de Dios en vano","Santificarás las fiestas","Honrarás a tu padre y a tu madre"],"correctIndex":0,"explanation":"Los tres primeros se refieren a Dios; desde el cuarto, al prójimo, empezando por la propia familia."},{"id":"d14q3","type":"truefalse","prompt":"Jesús resumió todos los mandamientos en amar a Dios y amar al prójimo como a uno mismo.","options":["Verdadero","Falso"],"correctIndex":0,"explanation":"De esos dos mandamientos «dependen toda la Ley y los Profetas» (Mt 22,40)."}]'::jsonb, true)
ON CONFLICT ("id") DO NOTHING;

INSERT INTO "fiesta_days" ("id", "fiestaId", "dayNumber", "date", "label", "title", "piece", "pieceName", "pieceIcon",
  "stage", "dayType", "theme", "prayer", "purpose", "source", "journalPrompt", "teaser", "photoChallenge", "questions", "published") VALUES (
  'c0a5e5a0-2027-4000-8000-000000000115', 'c0a5e5a0-2027-4000-8000-000000000001', 15, '2027-02-24', 'Día 15', 'Escúchenlo: el arte de escuchar', 'paso-15',
  NULL, NULL, 'monte', 'normal',
  'Seguro te ha pasado: le cuentas algo importante a alguien y te responde «ajá» sin despegar la vista del celular. Duele, ¿verdad? Sientes que no importas. Ahora piensa: ¿cuántas veces le hacemos eso a Dios, o a los demás?

La única orden del monte

En la Transfiguración, el Padre no dio una lista de reglas. Dijo una sola cosa: escúchenlo (Mt 17,5). En la Biblia, escuchar no es solo oír: es prestar atención con el corazón y dejar que la palabra cambie tu vida.

El joven Samuel lo aprendió de noche, en el santuario. Oía que lo llamaban y corría donde el sacerdote Elí, pensando que era él. A la tercera vez, Elí entendió que era Dios quien llamaba y le enseñó a responder: Habla, Señor, que tu siervo escucha (1 Sam 3,9). A veces necesitamos a alguien que nos ayude a reconocer la voz de Dios: un asesor, un sacerdote, un amigo de fe.

Escuchar a Dios y escuchar al pobre

El apóstol Santiago da un consejo muy práctico: sé rápido para escuchar, lento para hablar y lento para enojarte (Sant 1,19). Para un vicentino, escuchar es la primera forma de caridad. Antes de ayudar a un pobre, a un anciano o a un amigo en crisis, hay que escucharlo: su historia, su nombre, lo que de verdad necesita. Muchas veces, ser escuchado ya es un regalo enorme.

Y para escuchar hace falta bajar el volumen: menos ruido, menos pantalla, más presencia.

Frase para guardar en el corazón: «Habla, Señor, que tu siervo escucha» (1 Sam 3,9).

[[mas]]

Dinámica en parejas, «tres minutos de escucha»: uno cuenta algo que le preocupa o le alegra; el otro solo escucha, sin interrumpir, sin dar consejos y sin mirar el celular. Luego repite con sus palabras lo que entendió. Después cambian.

Al final compartan: ¿qué se siente ser escuchado de verdad? ¿Qué es lo que más nos cuesta al escuchar?',
  'Habla, Señor, que tu siervo escucha.
Quiero bajar el volumen de mi vida
para reconocer tu voz entre tantas voces.
Dame oídos atentos para tu Palabra
y un corazón abierto para escuchar a los demás,
sobre todo a los que nadie escucha. Amén.',
  'Haz hoy ayuno de ruido: no uses audífonos ni música de fondo en tus trayectos o en casa, y en una conversación guarda el celular y escucha a la otra persona sin interrumpirla.', 'Mateo 17,5 · 1 Samuel 3,1-10 · Santiago 1,19', '¿Quién fue la última persona que te escuchó de verdad? Y tú, ¿a quién no estás escuchando, aunque lo tengas cerca?', 'Mañana bajamos del monte: Pedro quería quedarse arriba, pero abajo había alguien que necesitaba ayuda urgente.', NULL,
  '[{"id":"d15q1","type":"fill","prompt":"El sacerdote Elí enseñó a Samuel a responder: «Habla, Señor, que tu siervo ___»","options":["obedece","responde","escucha"],"correctIndex":2,"explanation":"Escuchar a Dios es la actitud básica del creyente. Samuel aprendió a reconocer su voz con la ayuda de Elí."},{"id":"d15q2","prompt":"Según el apóstol Santiago, ¿cómo debemos ser?","options":["Rápidos para escuchar, lentos para hablar y lentos para enojarnos","Rápidos para hablar y lentos para escuchar","Rápidos para responder y lentos para perdonar"],"correctIndex":0,"explanation":"Santiago 1,19 es un consejo muy práctico: escuchar primero evita muchas peleas y abre la puerta a la caridad."},{"id":"d15q3","type":"truefalse","prompt":"Samuel reconoció la voz de Dios a la primera, sin ayuda de nadie.","options":["Verdadero","Falso"],"correctIndex":1,"explanation":"Fue a la tercera llamada, y gracias a Elí, que le enseñó qué responder. Todos necesitamos acompañamiento en la fe."}]'::jsonb, true)
ON CONFLICT ("id") DO NOTHING;

INSERT INTO "fiesta_days" ("id", "fiestaId", "dayNumber", "date", "label", "title", "piece", "pieceName", "pieceIcon",
  "stage", "dayType", "theme", "prayer", "purpose", "source", "journalPrompt", "teaser", "photoChallenge", "questions", "published") VALUES (
  'c0a5e5a0-2027-4000-8000-000000000116', 'c0a5e5a0-2027-4000-8000-000000000001', 16, '2027-02-25', 'Día 16', 'Bajar del monte con las manos listas', 'paso-16',
  NULL, NULL, 'monte', 'normal',
  'Después de un retiro, un campamento o una convivencia bonita, ¿te ha pasado que no quieres volver a la rutina? Quisieras quedarte para siempre en ese ambiente. Pedro sentía lo mismo en el monte: ¡qué bien se está aquí!

Abajo los esperaban

Pero Jesús no se queda arriba. Al bajar del monte, un padre desesperado se arrodilla ante Él: su hijo sufre ataques terribles y los discípulos no han podido ayudarlo. Jesús lo sana (Mt 17,14-18). La luz del monte es para iluminar el camino de abajo. La oración verdadera siempre termina en servicio.

El apóstol Santiago lo dice sin rodeos: si un hermano no tiene ropa ni comida y tú le dices «que te vaya bien, abrígate y come», pero no le das nada, ¿de qué sirve? La fe sin obras está muerta (Sant 2,15-17).

Un universitario que bajó del monte

En 1833, en París, un estudiante de veinte años llamado Federico Ozanam se reunió con unos amigos. Les habían echado en cara que los cristianos hablaban mucho y hacían poco por los pobres. Su respuesta fue pasar a la acción: fundaron una Conferencia de Caridad, bajo la protección de san Vicente de Paúl, para visitar a familias pobres en sus casas. De ahí nació la Sociedad de San Vicente de Paúl, presente hoy en todo el mundo. San Juan Pablo II lo beatificó en 1997.

San Vicente lo resumía así: «Amemos a Dios, hermanos míos, amemos a Dios, pero que sea a costa de nuestros brazos y con el sudor de nuestra frente».

Frase para guardar en el corazón: La fe sin obras está muerta (cf. Sant 2,17).

[[mas]]

En grupo: Ozanam y sus amigos no esperaron a ser expertos ni a tener mucho dinero; empezaron con una visita.

Piensen juntos: ¿hay en nuestra comunidad o barrio una persona o una familia que podríamos visitar como grupo (un anciano que vive solo, una familia con un enfermo)? Organicen una visita sencilla, siempre acompañados por sus asesores. Lleven más oídos que regalos.',
  'Jesús, a veces quiero quedarme en el monte,
cómodo, lejos de los problemas.
Pero tú bajas a donde está el dolor, y me llevas contigo.
Que mi oración se convierta en manos que ayudan,
como las de san Vicente y del beato Federico Ozanam.
No quiero una fe de palabras, sino de obras. Amén.',
  'Haz hoy una obra concreta de caridad sin que te la pidan: ayuda en un quehacer de la casa que normalmente evitas, acompaña a un vecino mayor o colabora en una actividad de servicio de tu parroquia o grupo.', 'Mateo 17,14-18 · Santiago 2,14-17', '¿Tu fe se queda más en palabras o se nota en tus obras? ¿Qué persona concreta está «al pie del monte» esperando que bajes a ayudarla?', 'Mañana es viernes de Vía Crucis: Jesús cae por segunda vez… y aun así se detiene a consolar a otros.', NULL,
  '[{"id":"d16q1","prompt":"¿Qué encontró Jesús al bajar del monte de la Transfiguración?","options":["Una fiesta en su honor","A los fariseos discutiendo sobre la Ley","A Moisés y Elías esperándolo","A un padre que le pedía sanar a su hijo"],"correctIndex":3,"explanation":"La gloria del monte desemboca en el servicio al que sufre. La oración verdadera nos lleva a los demás."},{"id":"d16q2","type":"truefalse","prompt":"Federico Ozanam fundó la primera Conferencia de Caridad cuando era un estudiante universitario de unos veinte años.","options":["Verdadero","Falso"],"correctIndex":0,"explanation":"Fue en París, en 1833. De esa iniciativa de jóvenes nació la Sociedad de San Vicente de Paúl."},{"id":"d16q3","type":"fill","prompt":"El apóstol Santiago enseña: «La fe sin ___ está muerta»","options":["oración","alegría","obras"],"correctIndex":2,"explanation":"Una fe que no se traduce en amor concreto se queda vacía (Sant 2,17). Por eso san Vicente hablaba de amar «con nuestros brazos»."}]'::jsonb, true)
ON CONFLICT ("id") DO NOTHING;

INSERT INTO "fiesta_days" ("id", "fiestaId", "dayNumber", "date", "label", "title", "piece", "pieceName", "pieceIcon",
  "stage", "dayType", "theme", "prayer", "purpose", "source", "journalPrompt", "teaser", "photoChallenge", "questions", "published") VALUES (
  'c0a5e5a0-2027-4000-8000-000000000117', 'c0a5e5a0-2027-4000-8000-000000000001', 17, '2027-02-26', 'Día 17', 'Caer otra vez y seguir consolando', 'paso-17',
  NULL, NULL, 'monte', 'viacrucis',
  'Tercer viernes de Cuaresma. Ya recorriste seis estaciones. Hoy Jesús está más cansado y el camino se hace más duro. Pero mira lo que hace incluso así. Haz silencio y reza despacio.

07 Jesús cae por segunda vez

Otra vez al suelo. La segunda caída duele más, porque parece que no hay avance.
Tal vez tú también has caído varias veces en lo mismo y te preguntas si vale la pena intentarlo de nuevo. Jesús se levanta otra vez, por ti: su misericordia no tiene límite de intentos.
Te adoramos, oh Cristo, y te bendecimos. / Porque por tu santa cruz redimiste al mundo.

08 Jesús consuela a las mujeres de Jerusalén

Unas mujeres lloran al verlo pasar. Y Él, agotado y herido, se detiene a hablarles: no lloren por mí; lloren más bien por ustedes y por sus hijos (Lc 23,28).
Incluso en su dolor, Jesús piensa en los demás y los invita a mirar su propio corazón. No quiere solo lástima: quiere conversión.
Te adoramos, oh Cristo, y te bendecimos. / Porque por tu santa cruz redimiste al mundo.

Fíjate en el contraste: cuando más sufría, Jesús seguía amando. Un vicentino aprende a no encerrarse en su propio problema y a mirar también la cruz del que tiene al lado.

Frase para guardar en el corazón: Aunque el justo caiga siete veces, vuelve a levantarse (cf. Prov 24,16).

[[mas]]

Para el grupo: muchas veces sentimos pena por el sufrimiento de otros (en las noticias, en las redes), pero no pasamos de ahí. Jesús invita a las mujeres a ir más allá.

Conversen: ¿qué sufrimiento de nuestra ciudad o de nuestro país nos conmueve? ¿Qué podemos hacer, como jóvenes vicentinos, para que esa compasión se convierta en algo concreto?',
  'Jesús, que caíste otra vez y volviste a levantarte,
no dejes que me rinda cuando tropiece en lo mismo.
Gracias por tu paciencia sin límites conmigo.
Enséñame a mirar el dolor de los demás
aun cuando yo también estoy cansado.
Que mi compasión no se quede en lágrimas, sino en conversión. Amén.',
  'Vive la abstinencia de carne del viernes y ayuna hoy de críticas: no hables mal de nadie, ni en persona ni en los chats. Si te llega un chisme, no lo sigas.', 'Vía Crucis, estaciones 7 y 8 · Lucas 23,27-31', '¿En qué tropiezas una y otra vez? ¿Qué le dirías a Jesús sobre esa caída que se repite, sabiendo que Él no se cansa de levantarte?', 'Mañana, sábado, miraremos a María y a la medalla que ella misma mostró a una joven en París, antes de llegar a un pozo donde alguien tiene mucha sed.', 'Comparte una foto de tu comunidad o tu familia rezando el Vía Crucis este viernes, o de tu rincón de oración.',
  '[{"id":"d17q1","type":"order","prompt":"Ordena estas estaciones del Vía Crucis","options":["Simón de Cirene ayuda a Jesús a llevar la cruz","La Verónica enjuga el rostro de Jesús","Jesús cae por segunda vez","Jesús consuela a las mujeres de Jerusalén"],"correctIndex":0,"explanation":"Son las estaciones 5, 6, 7 y 8. Ya llevas recorrida más de la mitad del Vía Crucis."},{"id":"d17q2","prompt":"¿Qué les dijo Jesús a las mujeres que lloraban al verlo pasar?","options":["Que se fueran a sus casas","Que no lloraran por él, sino por ellas y por sus hijos","Que buscaran a sus discípulos","Que lo defendieran ante Pilato"],"correctIndex":1,"explanation":"Jesús no busca lástima, sino conversión del corazón (Lc 23,28)."},{"id":"d17q3","type":"truefalse","prompt":"En el Vía Crucis tradicional, Jesús cae una sola vez.","options":["Verdadero","Falso"],"correctIndex":1,"explanation":"Cae tres veces (estaciones 3, 7 y 9). Y cada vez se levanta: su amor es más fuerte que el peso de la cruz."}]'::jsonb, true)
ON CONFLICT ("id") DO NOTHING;

INSERT INTO "fiesta_days" ("id", "fiestaId", "dayNumber", "date", "label", "title", "piece", "pieceName", "pieceIcon",
  "stage", "dayType", "theme", "prayer", "purpose", "source", "journalPrompt", "teaser", "photoChallenge", "questions", "published") VALUES (
  'c0a5e5a0-2027-4000-8000-000000000118', 'c0a5e5a0-2027-4000-8000-000000000001', 18, '2027-02-27', 'Día 18', 'María y la medalla de los dos corazones', 'paso-18',
  NULL, NULL, 'monte', 'normal',
  '¿Llevas algo colgado al cuello que tenga un significado especial? Una cadena de tu abuelita, una cruz, una medalla. Para muchos jóvenes de la familia vicenciana, ese objeto es la Medalla Milagrosa. Hoy, sábado, día que tradicionalmente dedicamos a María, conozcamos su historia.

Una noche en París

En 1830, en la capilla de las Hijas de la Caridad de la calle del Bac, en París, la Virgen se apareció a una joven novicia: Catalina Labouré. El 27 de noviembre le mostró una imagen: María de pie sobre el mundo, con rayos de luz que salían de sus manos, rodeada de la oración «Oh María sin pecado concebida, ruega por nosotros que recurrimos a ti». Al reverso, una M con una cruz, doce estrellas y dos corazones: el de Jesús, coronado de espinas, y el de María, atravesado por una espada. La Virgen le pidió hacer acuñar una medalla según ese modelo y prometió grandes gracias a quienes la llevaran con confianza.

Según el relato de Catalina, los rayos eran las gracias que María derrama sobre quienes se las piden.

Mucho más que un amuleto

La medalla no es un amuleto de buena suerte. Es un pequeño resumen del Evangelio: la cruz, dos corazones que aman hasta sufrir y una Madre que intercede. María es la que guardaba todas estas cosas meditándolas en su corazón (Lc 2,19), y la que en Caná dijo a los sirvientes: «Hagan lo que él les diga» (Jn 2,5). Ella nos acompañará hasta el pie de la cruz en Semana Santa.

Frase para guardar en el corazón: «Oh María sin pecado concebida, ruega por nosotros que recurrimos a ti».

[[mas]]

Dato: al principio se la conocía como la medalla de la Inmaculada Concepción. Fue la gente la que empezó a llamarla «milagrosa» por las muchas gracias recibidas. ¿Recuerdas Lourdes, del día 2? Allí, en 1858, la Virgen se presentó como la Inmaculada Concepción.

En grupo: si tienen medallas, pidan a un sacerdote que las bendiga, o renueven su sentido rezando juntos la jaculatoria tres veces. Compartan qué significa para cada uno llevarla.',
  'María, Madre buena, tú guardabas todo en tu corazón.
Enséñame a guardar la Palabra de tu Hijo y a vivirla.
Que no lleve tu medalla como un adorno,
sino como recuerdo de tu amor y de la cruz de Jesús.
Derrama sobre mí las gracias que a veces olvido pedir.
Oh María sin pecado concebida, ruega por nosotros que recurrimos a ti. Amén.',
  'Reza hoy tres veces la jaculatoria de la Medalla Milagrosa (en la mañana, al mediodía y en la noche), pidiendo una gracia concreta para ti y otra para alguien que lo necesite.', 'Lucas 2,19 · Juan 2,1-11', '¿Qué gracia necesitas pedirle hoy a María y no te habías atrevido a pedir? ¿Qué cosas de este camino estás «guardando en tu corazón»?', 'Mañana, en tu tercer Oasis, Jesús se sentará cansado junto a un pozo al mediodía y dirá tres palabras que lo cambian todo: «Dame de beber».', NULL,
  '[{"id":"d18q1","prompt":"¿A quién se apareció la Virgen en 1830 para mostrarle la Medalla Milagrosa?","options":["A santa Bernardita","A santa Luisa de Marillac","A santa Catalina Labouré","A santa Teresa de Calcuta"],"correctIndex":2,"explanation":"Santa Catalina Labouré era una joven novicia de las Hijas de la Caridad, la congregación fundada por san Vicente y santa Luisa."},{"id":"d18q2","type":"fill","prompt":"«Oh María sin pecado ___, ruega por nosotros que recurrimos a ti»","options":["concebida","bendita","coronada"],"correctIndex":0,"explanation":"La medalla proclama la Inmaculada Concepción: María fue preservada del pecado original desde el primer instante de su existencia."},{"id":"d18q3","type":"truefalse","prompt":"La Medalla Milagrosa es un amuleto que trae buena suerte aunque uno no rece ni confíe en Dios.","options":["Verdadero","Falso"],"correctIndex":1,"explanation":"No es un amuleto: es un signo de fe que nos recuerda el amor de Jesús y de María y nos invita a pedir con confianza."}]'::jsonb, true)
ON CONFLICT ("id") DO NOTHING;

INSERT INTO "fiesta_days" ("id", "fiestaId", "dayNumber", "date", "label", "title", "piece", "pieceName", "pieceIcon",
  "stage", "dayType", "theme", "prayer", "purpose", "source", "journalPrompt", "teaser", "photoChallenge", "questions", "published") VALUES (
  'c0a5e5a0-2027-4000-8000-000000000119', 'c0a5e5a0-2027-4000-8000-000000000001', 19, '2027-02-28', 'Oasis 3', 'Dame de beber: el encuentro en el pozo', 'paso-19',
  'Cántaro', '🏺', 'pozo', 'oasis',
  'Mediodía en Sicar. El sol quema y casi nadie sale a buscar agua a esa hora. Una mujer samaritana llega con su cántaro, quizá esperando no cruzarse con nadie. Pero junto al pozo de Jacob hay un hombre sentado, cansado del camino. Es Jesús. Y le dice: «Dame de beber».

Bienvenido al Pozo, tu tercer Oasis. Toma tu tiempo para leer Juan 4,5-42.

Un Dios que pide primero

Jesús rompe todas las barreras: Él es judío y ella samaritana (los dos pueblos no se trataban), Él es un maestro y ella una mujer con una historia complicada. Y, sin embargo, empieza la conversación pidiendo. Dios se acerca a tu vida pidiéndote algo pequeño, para luego darte mucho más.

El agua que quita la sed de verdad

Jesús le habla de un agua viva: el que bebe del agua del pozo vuelve a tener sed, pero el que beba del agua que Él da nunca más tendrá sed, porque se convertirá en un manantial que brota hasta la vida eterna (Jn 4,13-14). Ella no entiende del todo, pero algo despierta dentro: «Señor, dame de esa agua».

Entonces Jesús toca su herida: sabe que ha tenido cinco maridos. No la humilla ni la condena; la conoce por completo y aun así la mira con amor. Y le revela abiertamente quién es: «Soy yo, el que habla contigo». Él es el Mesías.

Dejó su cántaro

La mujer deja su cántaro y corre al pueblo: «Vengan a ver a un hombre que me ha dicho todo lo que he hecho». Muchos creen por ella, y luego por ellos mismos: este es verdaderamente el Salvador del mundo (Jn 4,42).

Tú también tienes sed: de ser querido, de sentido, de paz. A veces intentamos llenarla en pozos que no quitan la sed. Jesús te espera en el pozo. Y en la cruz lo volveremos a escuchar: «Tengo sed» (Jn 19,28). Su sed es de ti.

Tu objeto: el Cántaro

Es lo que la samaritana dejó atrás para correr a anunciar. ¿Qué cántaro necesitas soltar tú?

Frase para guardar en el corazón: «El que beba del agua que yo le daré nunca más tendrá sed» (Jn 4,14).

[[mas]]

Dato: en las parroquias donde hay adultos que se preparan para ser bautizados en la Vigilia Pascual, hoy se celebra con ellos el primer escrutinio, y este Evangelio se proclama pensando en ellos. Recen por quienes recibirán el Bautismo esta Pascua.

Para vivirlo en comunidad: pongan una jarra de agua y vasos en el centro. Cada uno se sirve un poco y comparte: ¿de qué tengo sed? ¿En qué pozos he buscado llenarla? Terminen bebiendo juntos y rezando por los que tienen sed de Dios sin saberlo. Esta semana entramos en el tiempo de la reconciliación: busquen juntos los horarios de confesión de su parroquia.',
  'Jesús, tú me esperas junto al pozo, aun cuando yo me escondo.
Conoces toda mi historia y no te alejas.
Tengo sed de amor, de paz, de sentido:
dame de tu agua viva.
Ayúdame a soltar el cántaro de lo que no me llena
y a correr, como la samaritana, a contar que te encontré. Amén.',
  'Da de beber: lleva un vaso de agua o algo para refrescarse a alguien que trabaja bajo el sol (un guardia, un vendedor, un trabajador de tu barrio). E invita a un amigo a acompañarte a Misa o a tu grupo JMV.', 'Juan 4,5-42', '¿De qué tienes sed de verdad, en lo más hondo? ¿En qué «pozos» has intentado llenarla sin conseguirlo?', 'Esta semana el Pozo te lleva a la fuente que nunca se seca: el perdón de Dios. Prepárate para descubrir la confesión como quizá nunca te la contaron.', 'Toma una foto de un cántaro, una jarra o un vaso de agua junto a un papel donde escribas «Tengo sed de…» y lo completes con lo que de verdad necesitas. Si están en comunidad, fotografíen todos los vasos alrededor de una sola jarra.',
  '[{"id":"d19q1","type":"fill","prompt":"Jesús le dijo a la samaritana: «___ de beber»","options":["Busca","Dame","Trae"],"correctIndex":1,"explanation":"Jesús empieza pidiendo. Dios se acerca con humildad, para luego regalar el agua viva."},{"id":"d19q2","prompt":"¿Dónde se encontró Jesús con la samaritana?","options":["En el Templo de Jerusalén","Junto al pozo de Jacob, en Sicar","A orillas del lago de Galilea","En una boda en Caná"],"correctIndex":1,"explanation":"Fue junto al pozo de Jacob, cerca del pueblo samaritano de Sicar, hacia el mediodía (Jn 4,5-6)."},{"id":"d19q3","type":"truefalse","prompt":"Después de hablar con Jesús, la mujer dejó su cántaro y fue al pueblo a contar lo que le había pasado.","options":["Verdadero","Falso"],"correctIndex":0,"explanation":"Quien encuentra a Jesús no puede quedarse callado: la samaritana se volvió misionera en su propio pueblo."},{"id":"d19q4","type":"order","prompt":"Ordena el encuentro en el pozo","options":["Jesús, cansado, le pide de beber a la mujer","Jesús le habla del agua viva","Jesús le revela que Él es el Mesías","La mujer deja su cántaro y va al pueblo","Muchos samaritanos creen que Jesús es el Salvador del mundo"],"correctIndex":0,"explanation":"Un encuentro personal se convierte en el anuncio para todo un pueblo."},{"id":"d19q5","prompt":"¿Qué dicen al final los samaritanos sobre Jesús?","options":["Que es un profeta más","Que es un buen maestro judío","Que es Juan el Bautista","Que es verdaderamente el Salvador del mundo"],"correctIndex":3,"explanation":"Primero creyeron por el testimonio de la mujer, y luego por su propio encuentro con Jesús (Jn 4,42)."}]'::jsonb, true)
ON CONFLICT ("id") DO NOTHING;

INSERT INTO "fiesta_days" ("id", "fiestaId", "dayNumber", "date", "label", "title", "piece", "pieceName", "pieceIcon",
  "stage", "dayType", "theme", "prayer", "purpose", "source", "journalPrompt", "teaser", "photoChallenge", "questions", "published") VALUES (
  'c0a5e5a0-2027-4000-8000-000000000120', 'c0a5e5a0-2027-4000-8000-000000000001', 20, '2027-03-01', 'Día 20', 'La sed que no se quita con likes', 'paso-20',
  NULL, NULL, 'pozo', 'normal',
  '¿Alguna vez has sentido una sed rara, de esas que no se quitan con nada? Ni con otra serie, ni con más likes, ni con un plan nuevo para el finde. Ayer, junto al pozo, Jesús le prometió a la samaritana un agua que quita la sed para siempre. Hoy seguimos en el Pozo y nos preguntamos: ¿cómo se bebe esa agua?

El orgullo de Naamán

Naamán era jefe del ejército del rey de Aram: famoso, valiente… y enfermo de lepra. El profeta Eliseo le mandó decir que se bañara siete veces en el río Jordán. Naamán se enojó: esperaba algo espectacular, no un río común y corriente. Sus criados lo convencieron, se bañó y su piel quedó limpia como la de un niño (2 Reyes 5,1-15).

Dios sana con cosas sencillas: agua, pan, aceite, unas palabras dichas en su nombre. Así son los sacramentos. Muchas veces lo que nos frena no es Dios, sino el orgullo: «yo puedo solo», «eso no es para mí», «qué vergüenza».

Esta semana en el Pozo vamos a hablar del sacramento de la Reconciliación, la confesión: el lugar donde Jesús nos lava por dentro. No es un castigo ni un trámite. Es el río donde el Padre nos devuelve la piel de hijos.

Frase para guardar en el corazón: Como busca la cierva corrientes de agua, así mi alma te busca a ti, Dios mío (Salmo 42,2).

[[mas]]
En grupo, lean 2 Reyes 5,9-14 en voz alta, con un narrador, Naamán, Eliseo y los criados. Luego compartan: ¿cuál es mi «río Jordán», eso sencillo que Dios me pide y que me cuesta por orgullo? Dato: Jesús mismo recordó a Naamán en la sinagoga de Nazaret (Lucas 4,27).',
  'Señor, tengo sed y a veces no sé de qué.
Busco llenarme con cosas que se acaban rápido.
Quita de mí el orgullo de Naamán,
ese que quiere milagros a su manera.
Enséñame a confiar en lo sencillo:
tu Palabra, tus sacramentos, tu perdón.
Como la cierva busca el agua,
así te busca hoy mi corazón. Amén.',
  'Regálale hoy a Dios 10 minutos de silencio sin celular: lee despacio el Salmo 42 y quédate con la frase que más te toque.', '2 Reyes 5,1-15 · Salmo 42,2-3', '¿Con qué intento calmar la sed de mi corazón cuando me siento vacío, y qué me está pidiendo Dios en su lugar?', 'Mañana Pedro le hace a Jesús una pregunta incómoda: ¿cuántas veces tengo que perdonar? La respuesta te va a sorprender.', NULL,
  '[{"id":"d20q1","prompt":"¿Qué le pidió el profeta Eliseo a Naamán para quedar sano de la lepra?","options":["Ofrecer un gran sacrificio en el templo","Bañarse siete veces en el río Jordán","Ayunar cuarenta días en el desierto","Subir al monte Carmelo"],"correctIndex":1,"explanation":"Eliseo le pidió algo muy sencillo: bañarse siete veces en el Jordán. Dios suele actuar a través de lo sencillo, como en los sacramentos."},{"id":"d20q2","type":"truefalse","prompt":"Naamán aceptó feliz la indicación del profeta desde el primer momento.","options":["Verdadero","Falso"],"correctIndex":1,"explanation":"Falso: se enojó porque esperaba algo espectacular. Sus criados lo convencieron. El orgullo muchas veces nos aleja de la sanación que Dios ofrece."},{"id":"d20q3","type":"fill","prompt":"«Como busca la cierva corrientes de ___, así mi alma te busca a ti, Dios mío» (Salmo 42).","options":["vida","luz","agua"],"correctIndex":2,"explanation":"El salmista compara su deseo de Dios con la sed de una cierva. Es la misma sed de la que Jesús habló a la samaritana."}]'::jsonb, true)
ON CONFLICT ("id") DO NOTHING;

INSERT INTO "fiesta_days" ("id", "fiestaId", "dayNumber", "date", "label", "title", "piece", "pieceName", "pieceIcon",
  "stage", "dayType", "theme", "prayer", "purpose", "source", "journalPrompt", "teaser", "photoChallenge", "questions", "published") VALUES (
  'c0a5e5a0-2027-4000-8000-000000000121', 'c0a5e5a0-2027-4000-8000-000000000001', 21, '2027-03-02', 'Día 21', '¿Hasta setenta veces siete?', 'paso-21',
  NULL, NULL, 'pozo', 'normal',
  'Piensa en esa persona. Sí, esa: la que contó tu secreto, la que te dejó en visto cuando más la necesitabas, la que te humilló en el grupo. ¿Ya? Ahora escucha la pregunta de Pedro.

La pregunta de Pedro

Pedro le preguntó a Jesús: si mi hermano me ofende, ¿cuántas veces tengo que perdonarlo? ¿Hasta siete? Y Jesús le respondió: no hasta siete, sino hasta setenta veces siete (Mateo 18,21-22). Es decir: siempre.

Luego contó una historia. A un servidor el rey le perdonó una deuda enorme, imposible de pagar: diez mil talentos. Al salir, ese mismo servidor agarró del cuello a un compañero que le debía cien denarios, una cantidad pequeña, y lo hizo meter en la cárcel. El rey se indignó: ¿no debías tú tener compasión, como yo la tuve contigo?

El secreto está ahí: perdonamos porque primero fuimos perdonados. Cada vez que rezamos el Padrenuestro decimos «perdona nuestras ofensas, como también nosotros perdonamos a los que nos ofenden».

Perdonar no es decir «no pasó nada», ni olvidar por arte de magia, ni seguir aguantando el abuso. Si alguien te está haciendo daño, pide ayuda a un adulto de confianza. Perdonar es decidir no desearle el mal a quien te hirió y entregarle a Dios esa herida para que la sane. A veces es un camino largo, y está bien.

Frase para guardar en el corazón: Perdona nuestras ofensas, como también nosotros perdonamos a los que nos ofenden.

[[mas]]
Dinámica: cada uno recibe una piedrita (o un papel arrugado) y la sostiene en el puño durante dos minutos de silencio, pensando en un rencor que carga. Luego, quien quiera, la deja a los pies de una cruz. Compartan: ¿qué es lo más difícil de perdonar? ¿Qué me ayudó alguna vez a hacerlo?',
  'Jesús, tú me has perdonado tantas veces
que ya perdí la cuenta.
Y yo a veces llevo la cuenta exacta
de lo que otros me hicieron.
Sana mis heridas, aunque todavía duelan.
Dame un corazón como el tuyo,
capaz de perdonar sin humillar
y de pedir perdón sin excusas. Amén.',
  'Da hoy un paso de paz con alguien de quien estás distanciado: un mensaje sincero, un saludo o, si aún no puedes, una oración por esa persona diciendo su nombre.', 'Mateo 18,21-35', '¿A quién me cuesta perdonar, y qué paso pequeño podría dar hoy (aunque sea solo rezar por esa persona)?', '¿Miedo a confesarte? Mañana desarmamos, paso a paso, los miedos más comunes ante el confesionario.', NULL,
  '[{"id":"d21q1","prompt":"Cuando Pedro preguntó si debía perdonar hasta siete veces, ¿qué respondió Jesús?","options":["Que bastaba con siete veces","Que solo hay que perdonar a quien pide perdón","Que hasta setenta veces siete","Que perdonar es solo cosa de Dios"],"correctIndex":2,"explanation":"«Setenta veces siete» es una forma de decir siempre. El perdón cristiano no lleva la cuenta."},{"id":"d21q2","type":"order","prompt":"Ordena la parábola del servidor que no quiso perdonar:","options":["El rey le perdona una deuda enorme","El servidor ahoga a un compañero que le debía poco","Hace meter en la cárcel a su compañero","El rey se entera y se indigna por su falta de compasión"],"correctIndex":0,"explanation":"La parábola enseña que quien ha recibido un perdón inmenso de Dios está llamado a perdonar a los demás."},{"id":"d21q3","type":"truefalse","prompt":"Perdonar significa que debo seguir aguantando en silencio a alguien que me hace daño.","options":["Verdadero","Falso"],"correctIndex":1,"explanation":"Falso. Perdonar es no desear el mal y entregar la herida a Dios; no significa aceptar el abuso. Pedir ayuda también es cuidar la vida que Dios te dio."}]'::jsonb, true)
ON CONFLICT ("id") DO NOTHING;

INSERT INTO "fiesta_days" ("id", "fiestaId", "dayNumber", "date", "label", "title", "piece", "pieceName", "pieceIcon",
  "stage", "dayType", "theme", "prayer", "purpose", "source", "journalPrompt", "teaser", "photoChallenge", "questions", "published") VALUES (
  'c0a5e5a0-2027-4000-8000-000000000122', 'c0a5e5a0-2027-4000-8000-000000000001', 22, '2027-03-03', 'Día 22', 'Confesarse sin miedo: guía rápida', 'paso-22',
  NULL, NULL, 'pozo', 'normal',
  '«¿Qué va a pensar el padre de mí?» «¿Y si se me olvida algo?» «Siempre confieso lo mismo…» Si alguno de estos pensamientos te suena, este día es para ti.

Un regalo de Pascua

El mismo domingo de su resurrección, Jesús sopló sobre los apóstoles y les dijo: Reciban el Espíritu Santo; a quienes les perdonen los pecados, les quedan perdonados (Juan 20,22-23). La confesión nació en Pascua: es un regalo del Resucitado, no un invento para hacernos pasar vergüenza.

Los cinco pasos

1. Examen de conciencia: mirar mi vida con la luz de Dios.
2. Dolor de los pecados: arrepentirme porque he herido el amor.
3. Propósito de enmienda: querer cambiar, con la ayuda de Dios.
4. Decir los pecados al sacerdote, con sencillez.
5. Cumplir la penitencia que me indique.

Tres miedos, tres respuestas

El sacerdote no se escandaliza: ha escuchado de todo y también él se confiesa. Además, guarda el secreto de confesión de forma absoluta, nunca puede revelar lo que escucha. Si se te olvida algo sin querer, igual quedas perdonado. Y si siempre confiesas lo mismo, es buena señal: no te estás rindiendo. La Iglesia pide confesarse al menos una vez al año, pero la confesión frecuente es una fuerza enorme para crecer.

Al final escucharás: Yo te absuelvo de tus pecados en el nombre del Padre, y del Hijo, y del Espíritu Santo. Es Jesús quien te lo dice.

Frase para guardar en el corazón: A quienes les perdonen los pecados, les quedan perdonados (Juan 20,23).

[[mas]]
Un acto de contrición sencillo para aprender de memoria: Dios mío, me arrepiento de todo corazón de haberte ofendido, porque eres infinitamente bueno; con la ayuda de tu gracia propongo no volver a pecar. Amén. En grupo pueden preguntar a su asesor o al párroco cuándo habrá confesiones antes de la Semana Santa y animarse a ir juntos.',
  'Jesús resucitado,
tú no me esperas con un dedo acusador
sino con los brazos abiertos.
Quítame el miedo y la vergüenza.
Dame valentía para mirar mi vida con verdad
y humildad para dejarme perdonar.
Que tu paz sea la última palabra sobre mí. Amén.',
  'Ayuna hoy de una hora de redes sociales y usa ese tiempo para averiguar el horario de confesiones de tu parroquia y anotarlo en tu calendario antes de la Semana Santa.', 'Juan 20,19-23', '¿Qué es lo que más me frena para confesarme, y qué le diría Jesús a ese miedo?', 'Mañana te damos una linterna para revisar los rincones del corazón sin miedo: el examen de conciencia.', NULL,
  '[{"id":"d22q1","type":"order","prompt":"Ordena los cinco pasos para una buena confesión:","options":["Examen de conciencia","Dolor de los pecados","Propósito de enmienda","Decir los pecados al sacerdote","Cumplir la penitencia"],"correctIndex":0,"explanation":"Son los cinco pasos clásicos del catecismo. El examen y el arrepentimiento preparan el corazón antes de acercarse al confesionario."},{"id":"d22q2","type":"truefalse","prompt":"El sacerdote nunca puede revelar lo que escucha en confesión, ni siquiera bajo amenaza.","options":["Verdadero","Falso"],"correctIndex":0,"explanation":"Verdadero. Es el sigilo o secreto sacramental, y no admite ninguna excepción. Puedes hablar con total confianza."},{"id":"d22q3","prompt":"¿Cuándo dio Jesús a los apóstoles el poder de perdonar los pecados, según Juan 20?","options":["En las bodas de Caná","El día de su resurrección, al soplar sobre ellos","Durante el Sermón del Monte","Mientras estaba en el desierto"],"correctIndex":1,"explanation":"El Resucitado sopló sobre los apóstoles y les dio el Espíritu Santo para perdonar los pecados. La confesión es un regalo de Pascua."}]'::jsonb, true)
ON CONFLICT ("id") DO NOTHING;

INSERT INTO "fiesta_days" ("id", "fiestaId", "dayNumber", "date", "label", "title", "piece", "pieceName", "pieceIcon",
  "stage", "dayType", "theme", "prayer", "purpose", "source", "journalPrompt", "teaser", "photoChallenge", "questions", "published") VALUES (
  'c0a5e5a0-2027-4000-8000-000000000123', 'c0a5e5a0-2027-4000-8000-000000000001', 23, '2027-03-04', 'Día 23', 'La linterna del alma', 'paso-23',
  NULL, NULL, 'pozo', 'normal',
  '¿Alguna vez buscaste tus llaves debajo de la cama con la linterna del celular? Aparecen las llaves… y también polvo, una media perdida y ese papel que ya habías olvidado. Así es el examen de conciencia: encender una luz para ver lo que hay, sin asustarnos.

Alguien que te conoce y te quiere

El salmista reza: Señor, tú me sondeas y me conoces… Sondéame, oh Dios, mira si voy por mal camino y guíame por el camino eterno (Salmo 139,1.23-24). No nos examinamos solos ni ante un juez frío, sino ante un Padre que ya lo sabe todo y aun así nos ama.

Tres preguntas para tu linterna

Con Dios: ¿le dedico tiempo? ¿Voy a misa el domingo? ¿Respeto su nombre?
Con los demás: ¿cómo trato a mi familia? ¿He mentido, criticado, humillado o usado a alguien? ¿He cuidado mi pureza y la de otros? ¿He ignorado a quien me necesitaba?
Conmigo: ¿cuido mi cuerpo, mis estudios, mi tiempo? ¿Qué cosas me esclavizan?

No olvides las omisiones: en misa decimos que hemos pecado de pensamiento, palabra, obra y omisión. Para un vicentino, el bien que no hice al pobre que tenía al lado también cuenta.

Un pecado es grave (mortal) cuando se trata de algo grave, se hace sabiendo que lo es y con libre consentimiento. Ante la duda, pregúntale con confianza al sacerdote.

Frase para guardar en el corazón: Sondéame, oh Dios, y conoce mi corazón (Salmo 139,23).

[[mas]]
Pueden hacer en grupo un examen guiado: alguien lee despacio preguntas sobre los diez mandamientos y las obras de misericordia, con música suave y un minuto de silencio entre cada bloque. Nadie comparte sus respuestas; al final, cada uno escribe una sola palabra para Dios.',
  'Señor, tú me conoces por dentro,
mejor que yo mismo.
Enciende tu luz en mi corazón,
no para avergonzarme, sino para sanarme.
Muéstrame lo que tengo que cambiar
y el bien que he dejado de hacer.
Y no me sueltes la mano mientras lo miro. Amén.',
  'Haz esta noche, antes de dormir, un examen de conciencia de 10 minutos con las tres preguntas y anota en un papel lo que quieres confesar (lo romperás después de confesarte).', 'Salmo 139,1-3.23-24', 'Si Jesús alumbrara hoy mi corazón con una linterna, ¿qué rincón le daría más miedo mostrarle y por qué?', 'Mañana es viernes de Vía Crucis: Jesús cae por tercera vez y le quitan hasta la ropa. ¿Qué nos dice eso de nuestras caídas?', NULL,
  '[{"id":"d23q1","type":"fill","prompt":"En misa reconocemos que hemos pecado «de pensamiento, palabra, obra y ___».","options":["intención","omisión","costumbre"],"correctIndex":1,"explanation":"La omisión es el bien que pude hacer y no hice. Para un vicentino, ignorar al que sufre también es algo que examinar."},{"id":"d23q2","prompt":"¿Qué tres condiciones hacen que un pecado sea grave o mortal?","options":["Que lo vean otros, que sea frecuente y que dé vergüenza","Materia grave, pleno conocimiento y libre consentimiento","Que sea en domingo, en la iglesia y contra un sacerdote","Que dure mucho tiempo y que no se confiese en un mes"],"correctIndex":1,"explanation":"Así lo enseña el Catecismo (n. 1857). Si tienes dudas sobre algo, el sacerdote te ayudará con gusto."},{"id":"d23q3","type":"truefalse","prompt":"El examen de conciencia es para sentirnos lo peor del mundo.","options":["Verdadero","Falso"],"correctIndex":1,"explanation":"Falso. Lo hacemos ante un Padre que nos ama, para ver con verdad y dejarnos sanar, no para hundirnos en la culpa."}]'::jsonb, true)
ON CONFLICT ("id") DO NOTHING;

INSERT INTO "fiesta_days" ("id", "fiestaId", "dayNumber", "date", "label", "title", "piece", "pieceName", "pieceIcon",
  "stage", "dayType", "theme", "prayer", "purpose", "source", "journalPrompt", "teaser", "photoChallenge", "questions", "published") VALUES (
  'c0a5e5a0-2027-4000-8000-000000000124', 'c0a5e5a0-2027-4000-8000-000000000001', 24, '2027-03-05', 'Día 24', 'Vía Crucis: caer y quedar sin nada', 'paso-24',
  NULL, NULL, 'pozo', 'viacrucis',
  'Hay días en que te caes por tercera vez en lo mismo y piensas: ya no tengo remedio. Hoy Jesús cae también por tercera vez. Y no se queda en el suelo.

Prepara un lugar tranquilo, mira una cruz y recorre con Jesús estas dos estaciones. Puedes rezarlas de pie, y arrodillarte al decir la respuesta.

09 Jesús cae por tercera vez

Ya casi en la cima, sin fuerzas, Jesús vuelve a caer. Podría quedarse ahí, pero se levanta, porque su amor por ti es más fuerte que el cansancio.
Cuando caigo una y otra vez en el mismo pecado, él no me suelta: me espera en la confesión para levantarme otra vez.
Te adoramos, oh Cristo, y te bendecimos. / Porque por tu santa cruz redimiste al mundo.

10 Jesús es despojado de sus vestiduras

Los soldados le quitan la ropa y se reparten sus vestidos; sobre la túnica, que era de una sola pieza, echan suertes (Juan 19,23-24). Jesús queda expuesto, humillado, sin nada.
Pienso en quienes hoy son despojados de su dignidad: los migrantes, los que viven en la calle, los que son expuestos y burlados en redes. Jesús está con ellos.
Te adoramos, oh Cristo, y te bendecimos. / Porque por tu santa cruz redimiste al mundo.

Recuerda que los viernes de Cuaresma nos abstenemos de comer carne (desde los 14 años). Ofrécelo por alguien que esté pasando por una caída.

Frase para guardar en el corazón: Se repartieron mis vestidos y echaron suertes sobre mi túnica (Juan 19,24; Salmo 22,19).

[[mas]]
Si rezan el Vía Crucis en grupo, pueden poner junto a la cruz una prenda de ropa en buen estado que cada uno traiga, para donarla después a quien la necesite. Pregunta para compartir: ¿quién, a mi alrededor, ha sido «despojado» de algo (dignidad, cariño, oportunidades)?',
  'Jesús caído y levantado,
cuando yo caiga otra vez, no me dejes en el suelo.
Jesús despojado,
enséñame a no burlarme de nadie
y a cubrir con respeto al que está expuesto.
Que mis caídas me acerquen a ti
y que tu dignidad me haga cuidar la de los demás. Amén.',
  'Elige hoy una prenda en buen estado que no uses y apártala para regalarla a alguien que la necesite, como gesto de caridad por quienes son despojados de su dignidad.', 'Vía Crucis, estaciones 9 y 10 · Juan 19,23-24', '¿En qué caída repetida necesito hoy dejar que Jesús me levante, en lugar de rendirme?', 'Mañana dos hombres entran a rezar al templo: uno sale perdonado y el otro no. ¿Adivinas cuál?', 'Jesús fue despojado de todo: toma una foto de algo de lo que te estás desprendiendo en esta Cuaresma (algo que donaste, el celular apagado, un antojo que dejaste) y cuéntalo en una frase.',
  '[{"id":"d24q1","prompt":"¿Qué hicieron los soldados con la túnica de Jesús, que era de una sola pieza?","options":["La rompieron en cuatro partes","Se la devolvieron a María","Echaron suertes para ver a quién le tocaba","La quemaron"],"correctIndex":2,"explanation":"Así se cumplió el Salmo 22: echaron suertes sobre mi túnica (Juan 19,23-24)."},{"id":"d24q2","type":"truefalse","prompt":"En la novena estación, Jesús cae por tercera vez.","options":["Verdadero","Falso"],"correctIndex":0,"explanation":"Verdadero. Las caídas de Jesús están en las estaciones 3, 7 y 9 del Vía Crucis tradicional."},{"id":"d24q3","type":"fill","prompt":"Los viernes de Cuaresma los católicos desde los 14 años guardan abstinencia de ___.","options":["agua","pan","carne"],"correctIndex":2,"explanation":"Es un pequeño sacrificio que nos une a la cruz de Jesús. Lo que ahorramos puede convertirse en caridad."}]'::jsonb, true)
ON CONFLICT ("id") DO NOTHING;

INSERT INTO "fiesta_days" ("id", "fiestaId", "dayNumber", "date", "label", "title", "piece", "pieceName", "pieceIcon",
  "stage", "dayType", "theme", "prayer", "purpose", "source", "journalPrompt", "teaser", "photoChallenge", "questions", "published") VALUES (
  'c0a5e5a0-2027-4000-8000-000000000125', 'c0a5e5a0-2027-4000-8000-000000000001', 25, '2027-03-06', 'Día 25', 'Dos hombres, una oración', 'paso-25',
  NULL, NULL, 'pozo', 'normal',
  'Imagina dos perfiles de Instagram. Uno, perfecto: logros, fotos en la iglesia, frases bonitas. El otro casi vacío, con una sola historia que dice: «Hoy la regué otra vez. Dios, ayúdame». ¿Cuál le gusta más a Dios?

El fariseo y el publicano

Jesús contó que dos hombres subieron al templo a orar. El fariseo, de pie, decía: Te doy gracias, Dios, porque no soy como los demás… ni como ese publicano; ayuno dos veces por semana y doy el diezmo de todo. El publicano, al fondo, sin atreverse a levantar los ojos, se golpeaba el pecho y decía: Oh Dios, ten compasión de mí, que soy pecador. Y Jesús concluyó: este bajó a su casa justificado, y el otro no (Lucas 18,9-14).

El fariseo hacía cosas buenas, pero su oración era un espejo: solo se miraba a sí mismo y despreciaba a los demás. El publicano no tenía nada que presumir, y por eso dejó espacio para Dios.

Esta semana en el Pozo hemos hablado del perdón y la confesión. La puerta de entrada es esta: la humildad. No compararme, no justificarme, no señalar al otro. Simplemente decir la verdad y dejarme amar.

Frase para guardar en el corazón: Oh Dios, ten compasión de mí, que soy pecador (Lucas 18,13).

[[mas]]
Los cristianos de Oriente repiten desde hace siglos una oración breve inspirada en el publicano: Señor Jesucristo, Hijo de Dios, ten piedad de mí, pecador. En grupo, récenla juntos despacio diez veces, al ritmo de la respiración. Luego compartan: ¿en qué me parezco al fariseo? ¿En qué al publicano?',
  'Señor, no tengo nada que presumirte.
Tú conoces mis logros y mis caídas.
Quítame las ganas de compararme
y de mirar a otros por encima del hombro.
Dame la humildad del publicano,
que no esconde su verdad y confía en tu bondad.
Ten compasión de mí, que soy pecador. Amén.',
  'Ayuna hoy de criticar y de compararte: cada vez que te descubras juzgando a alguien, cambia ese pensamiento por una bendición en silencio para esa persona.', 'Lucas 18,9-14', '¿Con quién me comparo con frecuencia, y qué dice eso de lo que busco para sentirme valioso?', 'Mañana el morado se vuelve rosa, alguien que nunca había visto abre los ojos y recibes un nuevo objeto para tu mochila.', NULL,
  '[{"id":"d25q1","prompt":"¿Cuál de los dos hombres bajó a su casa justificado, según Jesús?","options":["El fariseo, porque ayunaba y daba el diezmo","El publicano, que pidió compasión con humildad","Los dos por igual","Ninguno de los dos"],"correctIndex":1,"explanation":"Dios acoge al corazón humilde que reconoce su necesidad. El fariseo hacía cosas buenas, pero despreciaba a los demás."},{"id":"d25q2","type":"fill","prompt":"Oración del publicano: «Oh Dios, ten ___ de mí, que soy pecador».","options":["paciencia","compasión","cuidado"],"correctIndex":1,"explanation":"Es una de las oraciones más cortas y poderosas del Evangelio. Puedes repetirla en cualquier momento del día."},{"id":"d25q3","type":"truefalse","prompt":"El problema del fariseo era que ayunaba y daba limosna.","options":["Verdadero","Falso"],"correctIndex":1,"explanation":"Falso. Ayunar y dar limosna es bueno. Su problema era el orgullo: se creía mejor que los demás y no le dejaba espacio a Dios."}]'::jsonb, true)
ON CONFLICT ("id") DO NOTHING;

INSERT INTO "fiesta_days" ("id", "fiestaId", "dayNumber", "date", "label", "title", "piece", "pieceName", "pieceIcon",
  "stage", "dayType", "theme", "prayer", "purpose", "source", "journalPrompt", "teaser", "photoChallenge", "questions", "published") VALUES (
  'c0a5e5a0-2027-4000-8000-000000000126', 'c0a5e5a0-2027-4000-8000-000000000001', 26, '2027-03-07', 'Oasis 4', 'Era ciego y ahora veo', 'paso-26',
  'Lámpara', '🪔', 'luz', 'oasis',
  '¿Te imaginas abrir los ojos por primera vez? Ver el color del cielo, la cara de tu mamá, tus propias manos. Hoy llegamos a una zona nueva del mapa, La Luz, y el Evangelio nos cuenta justamente eso.

Un domingo para alegrarse

Hoy es el cuarto domingo de Cuaresma, llamado Laetare, que en latín significa «alégrate». En misa se canta: Alégrate, Jerusalén. El sacerdote puede vestir de color rosa: es como si el morado se aclarara porque la Pascua ya se ve en el horizonte. Ya pasamos la mitad del camino.

Barro, agua y fe

Jesús ve a un hombre ciego de nacimiento. Los discípulos preguntan: ¿quién pecó, él o sus padres? Jesús responde que ni él ni sus padres: es para que se manifiesten en él las obras de Dios. Entonces hace barro con saliva, se lo pone en los ojos y le dice: ve a lavarte a la piscina de Siloé, que significa Enviado. El hombre va, se lava y vuelve viendo (Juan 9,1-7).

Lo más interesante viene después. Los fariseos lo interrogan, sus vecinos dudan, sus propios padres le sacan el cuerpo por miedo. Y él, que no sabe de teología, responde con una frase que cambia todo: Solo sé una cosa: que yo era ciego y ahora veo (Juan 9,25). Mira cómo va creciendo su fe: primero habla de «ese hombre que se llama Jesús», luego dice que es un profeta, después que viene de Dios, y al final, frente a Jesús, se postra y dice: Creo, Señor.

La paradoja: el ciego termina viendo, y los que creían ver se quedan ciegos, porque no quieren reconocer la luz.

Tu lámpara

Los primeros cristianos llamaban al bautismo «iluminación». El día de tu bautismo te dieron una vela encendida en el cirio pascual. Hoy recibes una 🪔 Lámpara para tu mochila: la luz de la fe que Jesús quiere avivar en ti. La primera lectura de hoy lo dice claro: el hombre mira las apariencias, pero el Señor mira el corazón (1 Samuel 16,7). En esta zona vamos a aprender a mirar así, especialmente a los pobres.

Frase para guardar en el corazón: Antes eran tinieblas, pero ahora son luz en el Señor. Vivan como hijos de la luz (Efesios 5,8).

[[mas]]
Dato: en el ciclo A, los domingos de la samaritana, el ciego y Lázaro acompañan a los adultos que se preparan para ser bautizados en la Vigilia Pascual: agua, luz y vida. Dinámica: apaguen las luces y enciendan una sola vela. Pásenla de mano en mano; quien la tiene dice en qué momento de su vida Jesús le «abrió los ojos». Terminen encendiendo cada uno su vela de esa primera llama.',
  'Jesús, luz del mundo,
ponme barro en los ojos si hace falta,
y envíame a lavarme donde tú digas.
Quiero ver como tú ves:
más allá de las apariencias, hasta el corazón.
Que no me gane el miedo de los que callan.
Aunque no lo entienda todo, te digo como el ciego:
Creo, Señor. Amén.',
  'Comparte hoy con alguien de tu familia o de tu comunidad, con sencillez, una cosa que Jesús te ha ayudado a ver distinto en esta Cuaresma.', 'Juan 9,1-41 · 1 Samuel 16,1b.6-7.10-13a · Efesios 5,8-14', '¿En qué momento de mi vida puedo decir «yo era ciego y ahora veo», y en qué parte de mi vida todavía estoy a oscuras?', 'Mañana te enseñamos un truco de san Vicente para ver a Cristo donde nadie lo ve: darle la vuelta a la medalla.', 'Toma una foto de una luz encendida (una vela, una lámpara) en un lugar donde haga falta luz: la mesa familiar, junto a un enfermo, en la capilla de tu comunidad. Acompáñala con la frase: «Era ciego y ahora veo».',
  '[{"id":"d26q1","prompt":"¿Qué significa «Laetare», el nombre de este cuarto domingo de Cuaresma?","options":["Arrepiéntete","Alégrate","Despierta","Camina"],"correctIndex":1,"explanation":"Laetare significa «alégrate». Por eso se puede usar el color rosa: la Pascua ya está cerca."},{"id":"d26q2","type":"order","prompt":"Ordena cómo creció la fe del ciego al hablar de Jesús:","options":["«Ese hombre que se llama Jesús»","«Es un profeta»","«Viene de Dios»","«Creo, Señor», y se postra ante él"],"correctIndex":0,"explanation":"La fe del ciego crece paso a paso, incluso en medio de presiones. La fe es un camino, no un instante."},{"id":"d26q3","type":"fill","prompt":"«Solo sé una cosa: que yo era ciego y ahora ___» (Juan 9,25).","options":["creo","camino","veo"],"correctIndex":2,"explanation":"El testimonio más sencillo es el más fuerte: contar lo que Jesús ha hecho en nosotros."},{"id":"d26q4","type":"truefalse","prompt":"Jesús dijo que el hombre nació ciego por culpa de un pecado de sus padres.","options":["Verdadero","Falso"],"correctIndex":1,"explanation":"Falso. Jesús dijo que ni él ni sus padres pecaron, sino que era para que se manifestaran las obras de Dios. El sufrimiento no es un castigo."},{"id":"d26q5","prompt":"¿Cómo llamaban los primeros cristianos al bautismo, por su relación con este Evangelio?","options":["Iluminación","Purificación del templo","Unción real","Fiesta de las luces"],"correctIndex":0,"explanation":"El bautismo es «iluminación»: por eso al bautizado se le entrega una vela encendida en el cirio pascual."}]'::jsonb, true)
ON CONFLICT ("id") DO NOTHING;

INSERT INTO "fiesta_days" ("id", "fiestaId", "dayNumber", "date", "label", "title", "piece", "pieceName", "pieceIcon",
  "stage", "dayType", "theme", "prayer", "purpose", "source", "journalPrompt", "teaser", "photoChallenge", "questions", "published") VALUES (
  'c0a5e5a0-2027-4000-8000-000000000127', 'c0a5e5a0-2027-4000-8000-000000000001', 27, '2027-03-08', 'Día 27', 'Dale la vuelta a la medalla', 'paso-27',
  NULL, NULL, 'luz', 'normal',
  'Piensa en las personas que ves todos los días pero casi nunca miras: el guardia de tu colegio o universidad, la señora que vende en la esquina, el que pide una moneda en el semáforo, ese compañero del que todos se ríen. ¿Sabes cómo se llaman?

El truco de san Vicente

San Vicente de Paúl decía a sus misioneros que no juzgaran a un pobre campesino o a una mujer sencilla por su aspecto exterior, a veces rudo o descuidado. Les proponía darle la vuelta a la medalla: mirar con los ojos de la fe y descubrir que en esa persona está el Hijo de Dios, que quiso hacerse pobre. Por eso se atrevía a decir: Los pobres son nuestros amos y señores.

No es una idea bonita inventada por un santo. Es el Evangelio: Jesús dijo que en el juicio final nos preguntará si le dimos de comer, de beber, si lo visitamos y lo acogimos. Y añadió: cada vez que lo hicieron con uno de estos más pequeños, conmigo lo hicieron (Mateo 25,40).

Ayer recibiste la lámpara. Hoy aprendes para qué sirve: para ver a Cristo donde el mundo solo ve un problema, un estorbo o a nadie. Ser vicentino empieza por los ojos.

Frase para guardar en el corazón: Cada vez que lo hicieron con uno de estos más pequeños, conmigo lo hicieron (Mateo 25,40).

[[mas]]
Dinámica de la medalla: cada uno toma una Medalla Milagrosa (o una moneda) y mira primero el frente, luego el reverso. Compartan: ¿a quién juzgué esta semana solo por el frente? Luego escriban en un papel los nombres de personas sencillas de su barrio o parroquia a quienes nadie saluda y piensen cómo hacerlas sentir vistas.',
  'Jesús, tú te escondes en los que nadie mira.
Perdóname por las veces que pasé de largo,
por juzgar por la ropa, la cara o el acento.
Enséñame a darle la vuelta a la medalla,
a ver tu rostro en el pobre y en el que estorba.
Que mis ojos se vuelvan vicentinos
y mis manos se pongan a servir. Amén.',
  'Saluda hoy por su nombre (y si no lo sabes, pregúntalo) a alguien que normalmente pasa desapercibido: el guardia, la persona de limpieza, un vendedor. Míralo a los ojos y agradécele.', 'Mateo 25,31-40', '¿A quién de mi vida diaria he estado mirando solo «por el frente», sin descubrir a Cristo en él o en ella?', 'Mañana conocerás a un hombre que esperó 38 años porque «no tenía a nadie». ¿Podrías ser tú ese alguien?', NULL,
  '[{"id":"d27q1","prompt":"¿Qué quería decir san Vicente con «dar la vuelta a la medalla»?","options":["Rezar con la medalla todos los días","Regalar medallas a los pobres","No juzgar el valor de las monedas","Mirar al pobre con fe y descubrir en él a Cristo"],"correctIndex":3,"explanation":"Detrás del aspecto exterior de un pobre está el Hijo de Dios, que quiso hacerse pobre. Es la mirada vicentina."},{"id":"d27q2","type":"fill","prompt":"San Vicente decía: «Los pobres son nuestros amos y ___».","options":["hermanos","señores","maestros"],"correctIndex":1,"explanation":"Para san Vicente, servir al pobre es servir a Cristo mismo; por eso los llamaba nuestros amos y señores."},{"id":"d27q3","type":"truefalse","prompt":"En Mateo 25, Jesús dice que lo que hacemos con los más pequeños lo hacemos con él.","options":["Verdadero","Falso"],"correctIndex":0,"explanation":"Verdadero. Es el fundamento bíblico de la caridad vicentina: Cristo se identifica con el hambriento, el forastero, el enfermo y el preso."}]'::jsonb, true)
ON CONFLICT ("id") DO NOTHING;

INSERT INTO "fiesta_days" ("id", "fiestaId", "dayNumber", "date", "label", "title", "piece", "pieceName", "pieceIcon",
  "stage", "dayType", "theme", "prayer", "purpose", "source", "journalPrompt", "teaser", "photoChallenge", "questions", "published") VALUES (
  'c0a5e5a0-2027-4000-8000-000000000128', 'c0a5e5a0-2027-4000-8000-000000000001', 28, '2027-03-09', 'Día 28', '«No tengo a nadie»', 'paso-28',
  NULL, NULL, 'luz', 'normal',
  'Treinta y ocho años. Es más de lo que muchos de nosotros llevamos vivos. Ese es el tiempo que un hombre llevaba enfermo junto a la piscina de Betesda, en Jerusalén.

Un hombre olvidado

Allí se juntaban muchos enfermos: ciegos, cojos, paralíticos. Esperaban que el agua se agitara para meterse los primeros. Jesús se acerca a este hombre y le pregunta: ¿Quieres quedar sano? Y él responde con una frase que parte el alma: Señor, no tengo a nadie que me meta en la piscina cuando se agita el agua (Juan 5,7). Jesús le dice: Levántate, toma tu camilla y anda. Y el hombre se levanta.

Lo más triste de la historia no es la enfermedad, sino la soledad. Durante 38 años, nadie lo ayudó.

¿Quién no tiene a nadie hoy?

Tal vez tu abuelita, que pasa el día sola esperando una llamada. Un vecino enfermo. Un compañero nuevo que come solo en el recreo. Un adulto mayor en un asilo que nadie visita. Para un joven vicentino, la pregunta de Jesús se vuelve una misión: ¿y si yo soy ese «alguien»?

No hace falta hacer milagros. A veces basta con aparecer, escuchar y quedarse un rato. Eso ya levanta a mucha gente de su camilla.

Frase para guardar en el corazón: Levántate, toma tu camilla y anda (Juan 5,8).

[[mas]]
Pregunta para compartir: ¿alguna vez me sentí como el paralítico, sin nadie? ¿Quién fue «alguien» para mí? Como grupo, pueden organizar con su asesor una visita a un hogar de ancianos o a personas mayores solas de la parroquia, con permiso y acompañados por adultos.',
  'Jesús, tú te acercaste al que nadie veía
y le preguntaste qué necesitaba.
Hay tantas personas que dicen: no tengo a nadie.
Abre mis ojos para descubrirlas
y dame tiempo y paciencia para quedarme con ellas.
Y cuando yo me sienta solo,
recuérdame que tú siempre estás. Amén.',
  'Ayuna hoy de 30 minutos de juegos, series o redes y regálalos a una persona mayor o sola: llámala, visítala o siéntate a escucharla sin mirar el celular.', 'Juan 5,1-9', '¿Quién en mi entorno podría estar diciendo hoy, en silencio, «no tengo a nadie»?', 'Mañana: una joven novicia, una noche en París y una medalla con rayos de luz que llegó hasta tu cuello.', NULL,
  '[{"id":"d28q1","prompt":"¿Cuántos años llevaba enfermo el hombre de la piscina de Betesda?","options":["12 años","40 años","38 años","7 años"],"correctIndex":2,"explanation":"Llevaba 38 años enfermo (Juan 5,5). Su mayor dolor era la soledad: no tenía a nadie que lo ayudara."},{"id":"d28q2","type":"fill","prompt":"El enfermo le dijo a Jesús: «Señor, no tengo a ___ que me meta en la piscina».","options":["dinero","fuerza","nadie"],"correctIndex":2,"explanation":"Su frase revela la soledad de muchos. El joven vicentino está llamado a ser «alguien» para quien no tiene a nadie."},{"id":"d28q3","type":"order","prompt":"Ordena lo que pasó en la piscina de Betesda:","options":["Jesús ve al hombre enfermo","Le pregunta si quiere quedar sano","El hombre dice que no tiene a nadie","Jesús le dice: Levántate, toma tu camilla y anda"],"correctIndex":0,"explanation":"Jesús toma la iniciativa: ve, pregunta y escucha antes de sanar. Es un buen modelo para servir a los demás."}]'::jsonb, true)
ON CONFLICT ("id") DO NOTHING;

INSERT INTO "fiesta_days" ("id", "fiestaId", "dayNumber", "date", "label", "title", "piece", "pieceName", "pieceIcon",
  "stage", "dayType", "theme", "prayer", "purpose", "source", "journalPrompt", "teaser", "photoChallenge", "questions", "published") VALUES (
  'c0a5e5a0-2027-4000-8000-000000000129', 'c0a5e5a0-2027-4000-8000-000000000001', 29, '2027-03-10', 'Día 29', 'Una medalla llena de luz', 'paso-29',
  NULL, NULL, 'luz', 'normal',
  '¿Llevas una Medalla Milagrosa colgada al cuello o en la mochila? Tal vez la tienes desde hace años y nunca te detuviste a mirarla bien. Hoy vamos a hacerlo.

Una noche en la rue du Bac

En 1830, en la capilla de las Hijas de la Caridad en la rue du Bac, en París, la Virgen María se apareció a una joven novicia llamada Catalina Labouré. Le pidió que se acuñara una medalla y prometió grandes gracias para quienes la llevaran con confianza. Catalina guardó el secreto de que era ella la vidente durante casi toda su vida, sirviendo a ancianos en un asilo.

Lo que dice la medalla

Al frente, María abre las manos y de ellas salen rayos de luz: son las gracias que derrama sobre quienes se las piden. Pisa la serpiente, signo de la victoria sobre el mal. Alrededor dice: Oh María sin pecado concebida, ruega por nosotros que recurrimos a ti. Al reverso, una M unida a una cruz, dos corazones (el de Jesús, coronado de espinas, y el de María, atravesado por una espada) y doce estrellas.

En esta zona de La Luz, María nos recuerda que ella no es la luz, sino quien la refleja y nos lleva a Jesús. Y Dios mismo nos dice por el profeta: ¿Puede una madre olvidarse de su hijo? Aunque ella se olvidara, yo no te olvidaré (Isaías 49,15).

Frase para guardar en el corazón: Oh María sin pecado concebida, ruega por nosotros que recurrimos a ti.

[[mas]]
Dato: de las apariciones a santa Catalina nacieron también las asociaciones de Hijas e Hijos de María Inmaculada, raíz de lo que hoy es la Juventud Mariana Vicenciana. Dinámica: en grupo, cada uno explica a otro un símbolo de la medalla con sus palabras. Luego récenle a María la jaculatoria tres veces, pidiendo una gracia concreta para alguien que sufre.',
  'María, madre de manos abiertas,
derrama sobre mí la luz de tu Hijo.
Cuando me sienta olvidado, recuérdame
que Dios nunca se olvida de mí.
Que tu medalla no sea un adorno,
sino un recuerdo de que tú me acompañas
hasta la cruz y hasta la Pascua. Amén.',
  'Reza hoy tres veces la jaculatoria de la Medalla Milagrosa (mañana, tarde y noche) por alguien que esté sufriendo, y si tienes la medalla, llévala puesta.', 'Isaías 49,14-15 · La Medalla Milagrosa (1830)', '¿Qué gracia concreta le quiero pedir hoy a María, para mí o para alguien que quiero?', 'Mañana: un estudiante de 20 años, una pregunta que lo dejó sin palabras y una idea que hoy sirve a los pobres en todo el mundo.', NULL,
  '[{"id":"d29q1","prompt":"¿A quién se apareció la Virgen en 1830 para pedirle la Medalla Milagrosa?","options":["A santa Bernardita","A santa Luisa de Marillac","A sor Lucía de Fátima","A santa Catalina Labouré"],"correctIndex":3,"explanation":"Santa Catalina Labouré era una joven novicia de las Hijas de la Caridad, en la rue du Bac de París."},{"id":"d29q2","type":"truefalse","prompt":"Los rayos que salen de las manos de María en la medalla representan las gracias que ella derrama sobre quienes se las piden.","options":["Verdadero","Falso"],"correctIndex":0,"explanation":"Verdadero. María es mediadora: la luz viene de Dios, y ella la derrama sobre sus hijos."},{"id":"d29q3","type":"fill","prompt":"«¿Puede una madre olvidarse de su hijo? Aunque ella se olvidara, yo no te ___» (Isaías 49,15).","options":["dejaré","olvidaré","perderé"],"correctIndex":1,"explanation":"Es una de las frases más tiernas del Antiguo Testamento: el amor de Dios es más fiel que el de una madre."}]'::jsonb, true)
ON CONFLICT ("id") DO NOTHING;

INSERT INTO "fiesta_days" ("id", "fiestaId", "dayNumber", "date", "label", "title", "piece", "pieceName", "pieceIcon",
  "stage", "dayType", "theme", "prayer", "purpose", "source", "journalPrompt", "teaser", "photoChallenge", "questions", "published") VALUES (
  'c0a5e5a0-2027-4000-8000-000000000130', 'c0a5e5a0-2027-4000-8000-000000000001', 30, '2027-03-11', 'Día 30', 'El estudiante que no se quedó callado', 'paso-30',
  NULL, NULL, 'luz', 'normal',
  'Imagínate en clase, en medio de un debate sobre religión. De pronto alguien te lanza: «Ustedes los cristianos hablan mucho, pero ¿qué hacen de verdad por los pobres?». ¿Qué responderías?

Federico Ozanam

Eso le pasó a Federico Ozanam, un estudiante universitario en París. Corría 1833 y él tenía apenas 20 años. Aquella pregunta lo dejó pensando. En lugar de discutir, decidió responder con hechos: con un grupo de amigos fundó una pequeña Conferencia de Caridad para visitar a familias pobres en sus casas. Los guió una Hija de la Caridad con mucha experiencia en el barrio, sor Rosalía Rendu.

Así nació la Sociedad de San Vicente de Paúl, que hoy está presente en todo el mundo. Federico fue profesor, esposo y papá, y murió joven, a los 40 años. San Juan Pablo II lo beatificó en París en 1997, durante una Jornada Mundial de la Juventud.

Tu fe se nota en tus obras

El apóstol Santiago lo dice sin rodeos: la fe, si no tiene obras, está muerta (Santiago 2,17). Y san Vicente añadía: El amor es inventivo hasta el infinito. No hace falta dinero ni grandes estructuras para empezar; hace falta creatividad y amigos con ganas.

Frase para guardar en el corazón: El amor es inventivo hasta el infinito (san Vicente de Paúl).

[[mas]]
Lluvia de ideas en grupo: en cinco minutos, escriban todas las formas posibles de ayudar a alguien de su barrio sin gastar dinero (enseñar a leer, ayudar con tareas, acompañar a un anciano a la consulta, limpiar un espacio, compartir ropa). Elijan una y pónganle fecha antes de Semana Santa.',
  'Señor, no quiero una fe de solo palabras.
Dame el valor de Federico Ozanam,
que respondió con obras a una pregunta difícil.
Despierta mi creatividad para amar,
que se me ocurran mil maneras de servir.
Y dame amigos con quienes hacerlo,
para que juntos llevemos tu amor a los pobres. Amén.',
  'Reúnete o escríbele a dos amigos (o a tu grupo JMV) y planeen juntos un gesto concreto de caridad para esta semana, sin gastar dinero; pónganle día y hora.', 'Santiago 2,14-17', 'Si alguien me preguntara hoy «¿y tú qué haces por los pobres?», ¿qué podría responder con honestidad?', 'Mañana, en el Vía Crucis, llegamos al momento más fuerte: Jesús clavado en la cruz y su último respiro.', NULL,
  '[{"id":"d30q1","prompt":"¿Qué fundó Federico Ozanam con sus amigos universitarios en 1833?","options":["La primera Conferencia de Caridad, origen de la Sociedad de San Vicente de Paúl","Las Hijas de la Caridad","La Congregación de la Misión","La Medalla Milagrosa"],"correctIndex":0,"explanation":"Ozanam y sus amigos empezaron visitando familias pobres. Así nació la Sociedad de San Vicente de Paúl."},{"id":"d30q2","type":"fill","prompt":"«El amor es ___ hasta el infinito» (san Vicente de Paúl).","options":["paciente","silencioso","inventivo"],"correctIndex":2,"explanation":"Para san Vicente, la caridad siempre encuentra maneras nuevas de servir. La creatividad también es amor."},{"id":"d30q3","type":"truefalse","prompt":"Según la carta de Santiago, basta con tener fe, aunque no se note en obras.","options":["Verdadero","Falso"],"correctIndex":1,"explanation":"Falso. Santiago dice que la fe sin obras está muerta (Santiago 2,17): la fe verdadera se nota en el amor concreto."}]'::jsonb, true)
ON CONFLICT ("id") DO NOTHING;

INSERT INTO "fiesta_days" ("id", "fiestaId", "dayNumber", "date", "label", "title", "piece", "pieceName", "pieceIcon",
  "stage", "dayType", "theme", "prayer", "purpose", "source", "journalPrompt", "teaser", "photoChallenge", "questions", "published") VALUES (
  'c0a5e5a0-2027-4000-8000-000000000131', 'c0a5e5a0-2027-4000-8000-000000000001', 31, '2027-03-12', 'Día 31', 'Vía Crucis: clavado por amor', 'paso-31',
  NULL, NULL, 'luz', 'viacrucis',
  'Hoy llegamos al corazón del Vía Crucis. Si puedes, reza estas estaciones a las tres de la tarde, la hora en que Jesús murió. Apaga las notificaciones, mira una cruz y quédate.

11 Jesús es clavado en la cruz

Los soldados clavan sus manos y sus pies. Esas manos que bendijeron niños, sanaron ciegos y partieron el pan quedan fijas en el madero. Y en medio del dolor, Jesús reza: Padre, perdónalos, porque no saben lo que hacen (Lucas 23,34).
Yo también clavo a otros con palabras, burlas o comentarios en redes. Jesús me enseña a responder al odio con perdón.
Te adoramos, oh Cristo, y te bendecimos. / Porque por tu santa cruz redimiste al mundo.

12 Jesús muere en la cruz

Junto a la cruz está su madre, María, con el discípulo amado. Jesús les dice: Mujer, ahí tienes a tu hijo; y al discípulo: Ahí tienes a tu madre (Juan 19,26-27). Al final dice: Todo está cumplido, inclina la cabeza y entrega el espíritu (Juan 19,30).
Aquí nos arrodillamos y guardamos un momento de silencio. Todo esto lo hizo por ti, con tu nombre en su corazón.
Te adoramos, oh Cristo, y te bendecimos. / Porque por tu santa cruz redimiste al mundo.

El próximo viernes completaremos el camino, y el siguiente ya será Viernes Santo. Hoy, además de la abstinencia de carne, ofrece algún pequeño sacrificio por alguien que esté cargando una cruz pesada.

Frase para guardar en el corazón: Padre, perdónalos, porque no saben lo que hacen (Lucas 23,34).

[[mas]]
En grupo, después de la estación 12, guarden un minuto completo de silencio, de rodillas si es posible. Luego cada uno puede besar o tocar con respeto la cruz. Compartan: de todo lo que Jesús dijo en la cruz, ¿qué frase me toca más hoy y por qué?',
  'Jesús crucificado,
me miras desde la cruz y no me reprochas nada.
Me perdonas, me das a tu madre, me das tu vida.
Que no me acostumbre a tu cruz.
Que me duela lo que te duele
y que aprenda a perdonar como tú.
En tus manos pongo hoy mi vida. Amén.',
  'Ayuna hoy de quejas y de una comida que te guste mucho, y ofrece ese sacrificio por alguien que conozcas que esté cargando una cruz pesada (enfermedad, duelo, problemas en casa).', 'Vía Crucis, estaciones 11 y 12 · Lucas 23,33-34 · Juan 19,25-30', 'Si hoy escuchara a Jesús decirme desde la cruz «esto lo hice por ti», ¿qué le respondería?', 'Mañana cerramos la zona de La Luz con una pregunta: si ya recibiste la luz, ¿a quién se la vas a llevar?', 'Toma una foto de la cruz de tu parroquia o de tu casa y escribe en un papel: «Por mí, Señor…». Cuéntanos cómo vas viviendo la Cuaresma.',
  '[{"id":"d31q1","type":"fill","prompt":"Desde la cruz Jesús rezó: «Padre, ___, porque no saben lo que hacen» (Lucas 23,34).","options":["castígalos","perdónalos","sálvame"],"correctIndex":1,"explanation":"En el momento de mayor dolor, Jesús perdona a quienes lo crucifican. Es el perdón más grande de la historia."},{"id":"d31q2","prompt":"¿A quién entregó Jesús a su madre desde la cruz?","options":["A Pedro","Al discípulo amado","A José de Arimatea","A María Magdalena"],"correctIndex":1,"explanation":"«Ahí tienes a tu madre». En el discípulo amado, Jesús nos entregó a María como madre a todos."},{"id":"d31q3","type":"order","prompt":"Ordena estos momentos de la cruz, según el relato de hoy:","options":["Clavan a Jesús en la cruz","Jesús reza: Padre, perdónalos","Jesús entrega a María al discípulo amado","Jesús dice: Todo está cumplido"],"correctIndex":0,"explanation":"«Todo está cumplido» significa que Jesús llevó su amor hasta el final y completó la obra que el Padre le encargó."}]'::jsonb, true)
ON CONFLICT ("id") DO NOTHING;

INSERT INTO "fiesta_days" ("id", "fiestaId", "dayNumber", "date", "label", "title", "piece", "pieceName", "pieceIcon",
  "stage", "dayType", "theme", "prayer", "purpose", "source", "journalPrompt", "teaser", "photoChallenge", "questions", "published") VALUES (
  'c0a5e5a0-2027-4000-8000-000000000132', 'c0a5e5a0-2027-4000-8000-000000000001', 32, '2027-03-13', 'Día 32', 'Brillar con luz prestada', 'paso-32',
  NULL, NULL, 'luz', 'normal',
  '¿Sabías que la luna no tiene luz propia? Todo su brillo es luz del sol reflejada. Y aun así, en una noche oscura en la sierra o en la playa, la luna alumbra el camino. Los antiguos cristianos decían que la Iglesia es como la luna: brilla, pero con la luz de Cristo.

Dos frases de Jesús

Jesús dijo: Yo soy la luz del mundo; el que me sigue no caminará en tinieblas (Juan 8,12). Y también dijo a sus discípulos: Ustedes son la luz del mundo… brille su luz ante los hombres, para que vean sus buenas obras y glorifiquen a su Padre que está en el cielo (Mateo 5,14.16).

Las dos frases van juntas. Él es la luz; nosotros brillamos cuando lo reflejamos. No se trata de lucirnos ni de buscar aplausos, sino de que, al ver nuestras obras, la gente descubra al Padre.

Lo que viviste en La Luz

Esta semana abriste los ojos con el ciego, aprendiste a darle la vuelta a la medalla, buscaste a quien no tiene a nadie, miraste los rayos de la medalla de María, te contagiaste de la creatividad de Ozanam y contemplaste la cruz. Tu lámpara ya está encendida. Ahora la pregunta es: ¿quién necesita tu luz?

Frase para guardar en el corazón: Ustedes son la luz del mundo (Mateo 5,14).

[[mas]]
Dinámica: en grupo, apaguen la luz y que una sola persona, con la linterna del celular, ilumine el rostro de cada uno mientras los demás dicen una cualidad buena de esa persona, una luz que han visto en ella. Terminen con la pregunta: ¿dónde está más oscuro en nuestro barrio y cómo podemos llevar luz allí?',
  'Jesús, luz del mundo,
yo no tengo luz propia, pero quiero reflejar la tuya.
Que mis palabras y mis obras
no apunten a mí, sino a ti.
Alumbra a través de mí a quien está a oscuras:
al triste, al solo, al que perdió la esperanza.
Que mi vida sea como la luna en la noche. Amén.',
  'Ayuna hoy de quejas: cada vez que te nazca quejarte, cámbialo por un «gracias» o por una ayuda concreta a quien tengas al lado.', 'Juan 8,12 · Mateo 5,14-16', '¿En qué lugar de mi vida (casa, colegio, trabajo, redes) estoy escondiendo mi luz debajo de la mesa?', 'Mañana llegamos a Betania, la casa de los amigos de Jesús. Uno de ellos lleva cuatro días en la tumba… y recibirás un nuevo objeto.', NULL,
  '[{"id":"d32q1","prompt":"Según Mateo 5,16, ¿para qué debe brillar nuestra luz ante los demás?","options":["Para que nos admiren","Para ganar seguidores","Para que vean nuestras buenas obras y glorifiquen al Padre","Para que nadie se equivoque"],"correctIndex":2,"explanation":"Brillar no es lucirse: es que los demás descubran a Dios a través de nuestras obras."},{"id":"d32q2","type":"truefalse","prompt":"Los antiguos cristianos compararon a la Iglesia con la luna porque brilla con una luz que no es suya, la de Cristo.","options":["Verdadero","Falso"],"correctIndex":0,"explanation":"Verdadero. Como la luna refleja al sol, la Iglesia y cada cristiano reflejan la luz de Cristo."},{"id":"d32q3","type":"fill","prompt":"«Yo soy la luz del mundo; el que me sigue no caminará en ___» (Juan 8,12).","options":["soledad","peligro","tinieblas"],"correctIndex":2,"explanation":"Seguir a Jesús es caminar con luz, aunque el camino tenga momentos difíciles."}]'::jsonb, true)
ON CONFLICT ("id") DO NOTHING;

INSERT INTO "fiesta_days" ("id", "fiestaId", "dayNumber", "date", "label", "title", "piece", "pieceName", "pieceIcon",
  "stage", "dayType", "theme", "prayer", "purpose", "source", "journalPrompt", "teaser", "photoChallenge", "questions", "published") VALUES (
  'c0a5e5a0-2027-4000-8000-000000000133', 'c0a5e5a0-2027-4000-8000-000000000001', 33, '2027-03-14', 'Oasis 5', 'Lázaro, ¡sal fuera!', 'paso-33',
  'La venda desatada', '🩹', 'betania', 'oasis',
  '¿Alguna vez te has sentido como enterrado? Sin ganas de nada, atrapado en un pecado, en una tristeza, en una relación que te hace daño, en algo que ya «huele mal». Hoy, en Betania, Jesús se planta frente a una tumba y grita un nombre. Podría ser el tuyo.

La casa de los amigos

Betania era un pueblito cerca de Jerusalén, donde vivían tres hermanos muy queridos por Jesús: Marta, María y Lázaro. Cuando Lázaro se enferma, sus hermanas le mandan un mensaje: Señor, el que tú amas está enfermo. Pero Jesús tarda. Cuando llega, Lázaro lleva cuatro días en el sepulcro.

Marta sale a su encuentro y le dice lo que muchos hemos sentido: Señor, si hubieras estado aquí, mi hermano no habría muerto. Jesús le responde: Yo soy la resurrección y la vida. El que cree en mí, aunque muera, vivirá. ¿Crees esto? Y ella dice: Sí, Señor, yo creo que tú eres el Mesías, el Hijo de Dios.

Jesús llora

Al ver a María y a todos llorando, Jesús se conmueve y también llora (Juan 11,35). No es un Dios lejano: le duele tu dolor. Luego pide: Quiten la piedra. Marta protesta: ya huele mal. Pero Jesús ora al Padre y grita con fuerza: ¡Lázaro, sal fuera! Y el muerto sale, con las manos y los pies atados con vendas. Jesús dice a los presentes: Desátenlo y déjenlo andar (Juan 11,44).

Tu venda desatada

Fíjate: Jesús da la vida, pero pide a la comunidad que quite las vendas. Así funciona la confesión: Jesús perdona por medio del sacerdote y la Iglesia te ayuda a caminar libre. Hoy recibes 🩹 La venda desatada. Si todavía no te has confesado en esta Cuaresma, esta semana es el momento: llega a la Semana Santa sin vendas.

La cuenta regresiva

El Evangelio cuenta que desde ese día decidieron matar a Jesús (Juan 11,53). La resurrección de Lázaro abre el camino a la Pasión. En siete días será Domingo de Ramos y en catorce, Pascua. En algunas parroquias, desde hoy se cubren con un velo las cruces y las imágenes: es como un ayuno para los ojos que nos prepara para contemplar la cruz el Viernes Santo.

Frase para guardar en el corazón: Yo soy la resurrección y la vida. El que cree en mí, aunque muera, vivirá (Juan 11,25).

[[mas]]
Dinámica de las vendas: cada uno recibe una tira de tela o papel y escribe en ella, en secreto, algo que lo tiene atado. Por parejas, uno se ata suavemente la tira en la muñeca y el otro se la desata mientras dice: Desátenlo y déjenlo andar. Al final, rompan o quemen (con cuidado) las tiras. Pregunta para compartir: ¿cómo puedo ayudar a otros a desatarse, en lugar de juzgarlos?',
  'Jesús, amigo de Lázaro,
tú lloras conmigo y no te alejas de mis tumbas.
Mira lo que en mí huele a muerte
y pronuncia mi nombre con fuerza.
Quiero salir de lo que me encierra.
Desátame de mis vendas por tu perdón
y dame una comunidad que me ayude a caminar.
Sí, Señor, creo que tú eres la vida. Amén.',
  'Fija hoy el día y la hora de tu confesión para esta semana (antes del Domingo de Ramos) y, si puedes, invita a un amigo a ir contigo.', 'Juan 11,1-45 · Ezequiel 37,12-14', '¿Cuál es la «venda» que más me ata hoy y qué necesito para dejar que Jesús me la quite antes de la Semana Santa?', 'Mañana celebramos a una mujer que conoció la oscuridad de la tristeza y a quien Dios desató para servir: santa Luisa de Marillac, la gran compañera de san Vicente.', 'Con tu familia o tu grupo JMV, toma una foto de unas manos desatando un nudo, un lazo o una cinta. Escribe debajo: «Desátenlo y déjenlo andar» y comparte de qué quieres que Jesús te libere (solo si quieres).',
  '[{"id":"d33q1","prompt":"¿Cuántos días llevaba Lázaro en el sepulcro cuando llegó Jesús?","options":["Tres días","Siete días","Cuatro días","Cuarenta días"],"correctIndex":2,"explanation":"Cuatro días: humanamente no había esperanza. Por eso el milagro muestra que Jesús es la resurrección y la vida."},{"id":"d33q2","type":"fill","prompt":"Jesús dijo a Marta: «Yo soy la ___ y la vida».","options":["verdad","resurrección","puerta"],"correctIndex":1,"explanation":"Es una de las grandes frases «Yo soy» del Evangelio de Juan. Anuncia su propia resurrección en Pascua."},{"id":"d33q3","type":"truefalse","prompt":"Ante la tumba de Lázaro, Jesús se conmovió y lloró.","options":["Verdadero","Falso"],"correctIndex":0,"explanation":"Verdadero (Juan 11,35). Jesús es verdadero Dios y verdadero hombre, y siente de verdad nuestro dolor."},{"id":"d33q4","type":"order","prompt":"Ordena lo que pasó ante la tumba de Lázaro:","options":["Jesús pide que quiten la piedra","Jesús ora al Padre","Jesús grita: ¡Lázaro, sal fuera!","Lázaro sale con las vendas puestas","Jesús dice: Desátenlo y déjenlo andar"],"correctIndex":0,"explanation":"Jesús da la vida, pero pide a otros que quiten la piedra y las vendas: la comunidad colabora en la obra de Dios."},{"id":"d33q5","prompt":"¿Cuánto falta, desde este domingo, para el Domingo de Ramos?","options":["Tres días","Una semana","Dos semanas","Un mes"],"correctIndex":1,"explanation":"En siete días es Domingo de Ramos, y una semana después, Pascua. Es buen momento para confesarse."}]'::jsonb, true)
ON CONFLICT ("id") DO NOTHING;

INSERT INTO "fiesta_days" ("id", "fiestaId", "dayNumber", "date", "label", "title", "piece", "pieceName", "pieceIcon",
  "stage", "dayType", "theme", "prayer", "purpose", "source", "journalPrompt", "teaser", "photoChallenge", "questions", "published") VALUES (
  'c0a5e5a0-2027-4000-8000-000000000134', 'c0a5e5a0-2027-4000-8000-000000000001', 34, '2027-03-15', 'Día 34', 'Luisa: de la oscuridad al servicio', 'paso-34',
  NULL, NULL, 'betania', 'normal',
  'Una chica que nunca conoció a su mamá. Que quiso ser religiosa y no la aceptaron por su salud frágil. Que vivió largas temporadas de angustia, dudas y tristeza. ¿Te parece el perfil de una santa? Pues lo es: santa Luisa de Marillac.

Una luz en Pentecostés

Luisa nació en Francia en 1591. Se casó con Antonio Le Gras y tuvo un hijo, Miguel. Cuando su esposo enfermó, ella se hundió en la angustia. En la fiesta de Pentecostés de 1623, rezando en una iglesia de París, Dios le dio una luz interior: le hizo entender que no estaba sola y que un día serviría a los pobres en una pequeña comunidad, guiada por un director espiritual que Dios le daría. Ese sacerdote resultó ser san Vicente de Paúl.

Cofundadora de las Hijas de la Caridad

El 29 de noviembre de 1633, Luisa y san Vicente dieron inicio a las Hijas de la Caridad: jóvenes sencillas, muchas del campo, que salieron a servir a los pobres en sus casas, a los enfermos, a los niños abandonados y a los presos. Luisa las formó con ternura y firmeza. Murió en París el 15 de marzo de 1660; por eso hoy la Familia Vicenciana la recuerda de manera especial. Pío XI la canonizó en 1934.

Su lema lo dice todo: La caridad de Cristo crucificado nos apremia. Luisa miraba la cruz y de ahí sacaba la fuerza para servir. En una semana viviremos la Semana Santa: será el momento de mirar a ese Cristo crucificado con los ojos de Luisa.

Frase para guardar en el corazón: El amor de Cristo nos apremia (2 Corintios 5,14).

[[mas]]
Pregunta para compartir: ¿qué me enseña Luisa sobre las épocas oscuras de la vida? Dato: san Juan XXIII la declaró patrona de quienes se dedican al trabajo social. Si en su ciudad hay Hijas de la Caridad, pueden preguntarles cómo viven hoy el servicio a los pobres o invitar a una hermana a compartir con el grupo.',
  'Señor, tú no abandonaste a Luisa en su oscuridad
y la convertiste en madre de los pobres.
Cuando yo esté triste o lleno de dudas,
envíame también tu luz.
Que la caridad de Cristo crucificado me apremie
a servir con ternura, orden y alegría.
Santa Luisa de Marillac, ruega por nosotros. Amén.',
  'Haz hoy, sin que nadie te lo pida, el servicio más humilde de tu casa (lavar los platos, limpiar el baño, sacar la basura) y ofrécelo por las Hijas de la Caridad y por los pobres que ellas sirven.', '2 Corintios 5,14-17 · Santa Luisa de Marillac (1591-1660)', '¿Qué época oscura de mi vida podría convertirse, como la de Luisa, en un camino para servir y comprender a otros?', 'Mañana entramos con Jesús al Cenáculo: te contamos qué pasa el Jueves Santo y por qué ese día nació la Eucaristía.', NULL,
  '[{"id":"d34q1","prompt":"¿Qué fundaron juntos santa Luisa de Marillac y san Vicente de Paúl en 1633?","options":["La Sociedad de San Vicente de Paúl","La Juventud Mariana Vicenciana","Los Padres Paúles","Las Hijas de la Caridad"],"correctIndex":3,"explanation":"Las Hijas de la Caridad nacieron el 29 de noviembre de 1633 para servir a los pobres con sencillez y cercanía."},{"id":"d34q2","type":"fill","prompt":"El lema de santa Luisa: «La caridad de Cristo ___ nos apremia».","options":["resucitado","pequeño","crucificado"],"correctIndex":2,"explanation":"Luisa sacaba su fuerza de contemplar a Cristo en la cruz. Se inspira en 2 Corintios 5,14."},{"id":"d34q3","type":"truefalse","prompt":"Santa Luisa vivió épocas de angustia y tristeza, y aun así Dios la llamó a ser santa.","options":["Verdadero","Falso"],"correctIndex":0,"explanation":"Verdadero. Su vida muestra que Dios no llama a los perfectos: acompaña nuestras oscuridades y las transforma en servicio."}]'::jsonb, true)
ON CONFLICT ("id") DO NOTHING;

INSERT INTO "fiesta_days" ("id", "fiestaId", "dayNumber", "date", "label", "title", "piece", "pieceName", "pieceIcon",
  "stage", "dayType", "theme", "prayer", "purpose", "source", "journalPrompt", "teaser", "photoChallenge", "questions", "published") VALUES (
  'c0a5e5a0-2027-4000-8000-000000000135', 'c0a5e5a0-2027-4000-8000-000000000001', 35, '2027-03-16', 'Día 35', 'Jueves Santo: la cena que no termina', 'paso-35',
  NULL, NULL, 'betania', 'normal',
  'Si supieras que esta es tu última cena con tus mejores amigos, ¿qué harías? ¿Qué les dirías? Jesús lo sabía. Y lo que hizo esa noche lo seguimos viviendo hasta hoy.

El Jueves Santo se abre la puerta

La Cuaresma termina el Jueves Santo por la tarde. Con la Misa de la Cena del Señor empieza el Triduo Pascual, los tres días más importantes del año: Pasión, muerte y resurrección de Jesús, celebrados como una sola gran fiesta.

Lo que vas a vivir esa noche

El lavatorio: Jesús se quita el manto, se ata una toalla y lava los pies de sus discípulos, como un esclavo. Luego les dice: Si yo, el Maestro y el Señor, les he lavado los pies, también ustedes deben lavarse los pies unos a otros (Juan 13,14). En muchas parroquias el sacerdote repite ese gesto.

La Eucaristía: Jesús toma el pan y dice: Esto es mi cuerpo, que se entrega por ustedes; hagan esto en memoria mía (1 Corintios 11,24). Esa noche nacen la Eucaristía y el sacerdocio, para que Jesús siga dándose a nosotros en cada misa.

El silencio: al cantar el Gloria suenan las campanas, y luego callan hasta la Vigilia Pascual. Al final, el Santísimo se lleva a un altar adornado, el monumento, y se despoja el altar mayor. Jesús nos pide lo que pidió en Getsemaní: ¿No pudieron velar una hora conmigo? (Mateo 26,40). En Ecuador es tradición visitar varios monumentos esa noche y acompañar a Jesús en oración.

Además, en torno al Jueves Santo el obispo celebra con sus sacerdotes la Misa Crismal: bendice los santos óleos y los sacerdotes renuevan sus promesas.

Frase para guardar en el corazón: Hagan esto en memoria mía (1 Corintios 11,24).

[[mas]]
Para vivirlo en grupo: el Jueves Santo, vayan juntos a la Misa de la Cena del Señor y luego visiten el monumento, aunque sea media hora. Esta semana pueden preparar tarjetas de agradecimiento para los sacerdotes de su parroquia y entregárselas ese día. Pregunta: ¿a quién me cuesta «lavarle los pies»?',
  'Jesús, la noche en que ibas a ser entregado
no pensaste en ti, sino en nosotros.
Te arrodillaste a lavar pies cansados
y te quedaste en el pan para siempre.
Gracias por la Eucaristía y por los sacerdotes.
Enséñame a servir sin buscar el primer lugar
y a velar contigo cuando estés solo. Amén.',
  'Visita hoy a Jesús en el Santísimo, aunque sean cinco minutos (o, si no puedes, reza desde casa), pide por los sacerdotes y envíale a uno un mensaje de agradecimiento.', 'Juan 13,1-15 · 1 Corintios 11,23-26', '¿Cómo vivo la misa: como una obligación, una costumbre o un encuentro con Jesús que se entrega por mí?', 'Mañana: el único día del año en que no se celebra misa en todo el mundo. ¿Sabes cuál es y por qué?', NULL,
  '[{"id":"d35q1","prompt":"¿Qué instituyó Jesús en la Última Cena, que celebramos el Jueves Santo?","options":["El bautismo y la confirmación","El matrimonio","La Eucaristía y el sacerdocio","La unción de los enfermos"],"correctIndex":2,"explanation":"En la Última Cena Jesús nos dejó su Cuerpo y su Sangre y mandó a los apóstoles hacer esto en memoria suya."},{"id":"d35q2","type":"truefalse","prompt":"Con la Misa de la Cena del Señor del Jueves Santo comienza el Triduo Pascual.","options":["Verdadero","Falso"],"correctIndex":0,"explanation":"Verdadero. Ahí termina la Cuaresma y empiezan los tres días santos que culminan en la Pascua."},{"id":"d35q3","type":"fill","prompt":"Jesús dijo: «Si yo, el Maestro y el Señor, les he lavado los ___, también ustedes deben hacerlo unos a otros».","options":["manos","pies","rostros"],"correctIndex":1,"explanation":"El lavatorio de los pies es el gesto del servicio humilde, el corazón de la caridad vicentina."}]'::jsonb, true)
ON CONFLICT ("id") DO NOTHING;

INSERT INTO "fiesta_days" ("id", "fiestaId", "dayNumber", "date", "label", "title", "piece", "pieceName", "pieceIcon",
  "stage", "dayType", "theme", "prayer", "purpose", "source", "journalPrompt", "teaser", "photoChallenge", "questions", "published") VALUES (
  'c0a5e5a0-2027-4000-8000-000000000136', 'c0a5e5a0-2027-4000-8000-000000000001', 36, '2027-03-17', 'Día 36', 'Viernes Santo: mirar al que traspasaron', 'paso-36',
  NULL, NULL, 'betania', 'normal',
  '¿Sabías que el Viernes Santo es el único día del año en que no se celebra la misa en ninguna parte del mundo? La Iglesia se queda en silencio ante su Señor muerto.

Una serpiente en el desierto

Cuando Israel caminaba sus 40 años por el desierto, unas serpientes venenosas mordían al pueblo. Dios mandó a Moisés hacer una serpiente de bronce y levantarla en un palo: quien la miraba quedaba sano (Números 21,8-9). Jesús dijo: Así como Moisés levantó la serpiente en el desierto, así tiene que ser levantado el Hijo del hombre, para que todo el que crea en él tenga vida eterna (Juan 3,14-15). El Viernes Santo miramos la cruz… y somos sanados.

La celebración de la Pasión

Suele ser por la tarde, cerca de las tres. Empieza en silencio: el sacerdote se postra en el suelo (o se arrodilla). Se escucha el relato de la Pasión según san Juan. Luego se reza la oración universal por toda la humanidad: la Iglesia, los gobernantes, los que no creen, los que sufren. Después viene la adoración de la Cruz: se muestra la cruz y se canta Miren el árbol de la Cruz, donde estuvo clavada la salvación del mundo. Vengan a adorarlo. Todos pasan a besarla o hacer una reverencia. Al final se comulga con las hostias consagradas el jueves.

Ayuno y abstinencia

El Viernes Santo es día de ayuno (de 18 a 59 años: una sola comida completa en el día y dos pequeñas) y de abstinencia de carne (desde los 14 años). Los enfermos están dispensados. Es un hambre que nos une a Jesús y a los que pasan hambre todos los días. En muchas ciudades del Ecuador hay además Vía Crucis, el sermón de las Siete Palabras y procesiones, como la de Jesús del Gran Poder en Quito.

Frase para guardar en el corazón: Por sus llagas hemos sido curados (Isaías 53,5).

[[mas]]
En grupo, preparen desde ya cómo vivir el Viernes Santo: averigüen la hora de la celebración de la Pasión y del Vía Crucis en la parroquia, y pónganse de acuerdo para un ayuno de redes ese día. Pregunta para compartir: ¿qué me impresiona más de la Pasión de Jesús? ¿Por qué creen que la Iglesia guarda silencio ese día?',
  'Jesús levantado en la cruz,
quiero mirarte y no apartar la vista.
Tú cargaste con mis heridas para sanarlas.
Prepara mi corazón para el Viernes Santo:
que mi ayuno sea amor y no solo hambre,
que mi silencio sea oración y no aburrimiento,
y que al besar tu cruz te diga: gracias. Amén.',
  'Ayuna hoy de un antojo (un dulce, un snack, una gaseosa) como ensayo del Viernes Santo, y anota en tu calendario la hora de la celebración de la Pasión en tu parroquia.', 'Números 21,4-9 · Juan 3,14-15 · Isaías 53,4-5', '¿Qué herida de mi vida quiero poner a los pies de la cruz este Viernes Santo para que Jesús la sane?', 'Mañana: un fuego encendido en la noche, una iglesia a oscuras y un canto antiquísimo... ¿Ya sabes qué es la Vigilia Pascual?', NULL,
  '[{"id":"d36q1","type":"truefalse","prompt":"El Viernes Santo no se celebra la misa, sino la celebración de la Pasión del Señor.","options":["Verdadero","Falso"],"correctIndex":0,"explanation":"Verdadero. Ese día la Iglesia escucha la Pasión, ora por el mundo, adora la Cruz y comulga con las hostias consagradas el Jueves Santo."},{"id":"d36q2","type":"order","prompt":"Ordena las partes de la celebración del Viernes Santo:","options":["Lectura de la Pasión según san Juan","Oración universal por toda la humanidad","Adoración de la Cruz","Sagrada comunión"],"correctIndex":0,"explanation":"Palabra, oración, adoración y comunión: así contempla la Iglesia la muerte de su Señor."},{"id":"d36q3","prompt":"¿Qué objeto mandó Dios a Moisés levantar en el desierto, que Jesús comparó con su cruz?","options":["Una serpiente de bronce","Un becerro de oro","El arca de la alianza","Una columna de fuego"],"correctIndex":0,"explanation":"Quien miraba la serpiente de bronce quedaba sano. Quien mira con fe a Jesús crucificado recibe la vida (Juan 3,14-15)."}]'::jsonb, true)
ON CONFLICT ("id") DO NOTHING;

INSERT INTO "fiesta_days" ("id", "fiestaId", "dayNumber", "date", "label", "title", "piece", "pieceName", "pieceIcon",
  "stage", "dayType", "theme", "prayer", "purpose", "source", "journalPrompt", "teaser", "photoChallenge", "questions", "published") VALUES (
  'c0a5e5a0-2027-4000-8000-000000000137', 'c0a5e5a0-2027-4000-8000-000000000001', 37, '2027-03-18', 'Día 37', 'Silencio, fuego y agua: la noche santa', 'paso-37',
  NULL, NULL, 'betania', 'normal',
  'Imagina una iglesia completamente a oscuras. Afuera arde una fogata. De pronto, una sola llama entra por la puerta y alguien canta: Luz de Cristo. Y poco a poco, vela tras vela, todo se ilumina. Así empieza la noche más importante del año.

Sábado Santo: quedarse con María

Durante el día del Sábado Santo no hay misa. Jesús está en el sepulcro y la Iglesia guarda silencio. Es el día de acompañar a María en su soledad: ella, que creyó cuando todo parecía perdido, nos enseña a esperar. Es buen día para apagar el ruido, rezar el rosario y no adelantar la fiesta.

La Vigilia Pascual, paso a paso

Ya de noche empieza la Vigilia Pascual, que san Agustín llamó la madre de todas las santas vigilias.

1. El fuego nuevo: se bendice el fuego y se enciende el cirio pascual, signo de Cristo resucitado. Entramos en la iglesia oscura y de él encendemos nuestras velas. Luego se canta el Pregón pascual, que proclama: ¡Esta es la noche! y se atreve a decir: ¡Feliz culpa, que mereció tan grande Redentor!

2. La Palabra: escuchamos la historia de la salvación, desde la creación y el paso del mar Rojo. Vuelven a sonar las campanas con el Gloria y, después de toda la Cuaresma, regresa el Aleluya.

3. El bautismo: se bendice el agua, se bautiza a los nuevos cristianos y todos renovamos nuestras promesas bautismales: renuncio al mal, creo en Dios.

4. La Eucaristía: la primera misa de Pascua, ¡Cristo ha resucitado!

Y la Pascua no dura un día: son cincuenta días de fiesta, y a los cuarenta celebramos la Ascensión. El último 40 de la Biblia es un 40 de alegría.

Frase para guardar en el corazón: ¿Por qué buscan entre los muertos al que está vivo? No está aquí, ha resucitado (Lucas 24,5-6).

[[mas]]
Para vivirlo en grupo: pónganse de acuerdo para ir juntos a la Vigilia Pascual y lleven su vela. Si alguno conserva la vela de su bautismo, que la traiga. Pregunta: ¿qué significa para mí renovar las promesas de mi bautismo? Dato: la Pascua cae cada año en una fecha distinta porque se celebra el domingo siguiente a la primera luna llena de la primavera del hemisferio norte.',
  'Jesús, que bajaste al silencio del sepulcro,
enséñame a esperar con María
cuando todo parece oscuro.
Que tu luz entre en mi noche como el fuego nuevo,
que el agua de mi bautismo vuelva a brotar en mí
y que mi corazón aprenda a cantar Aleluya.
Tú vives, y yo quiero vivir contigo. Amén.',
  'Averigua hoy la fecha de tu bautismo (pregunta a tus papás o padrinos), agradécele a Dios en oración por ese día y anota la hora de la Vigilia Pascual en tu parroquia.', 'Romanos 6,3-5 · Mateo 28,1-10 · Lucas 24,5-6', '¿Qué parte de mi vida está todavía «en Sábado Santo», esperando que Jesús la resucite?', 'Mañana es viernes y fiesta grande: san José, el hombre silencioso, y las dos últimas estaciones del Vía Crucis. Hay dos Josés en esta historia.', NULL,
  '[{"id":"d37q1","type":"order","prompt":"Ordena las cuatro partes de la Vigilia Pascual:","options":["El fuego nuevo, el cirio y el Pregón pascual","La liturgia de la Palabra","La liturgia bautismal","La liturgia eucarística"],"correctIndex":0,"explanation":"Luz, Palabra, agua y Eucaristía: la Vigilia recorre toda la historia de la salvación hasta la resurrección."},{"id":"d37q2","prompt":"¿Qué representa el cirio pascual que se enciende del fuego nuevo?","options":["A los apóstoles","A la Virgen María","El fin de la Cuaresma","A Cristo resucitado, luz del mundo"],"correctIndex":3,"explanation":"El cirio es signo de Cristo resucitado. De él encendemos nuestras velas, como en el bautismo."},{"id":"d37q3","type":"truefalse","prompt":"El Sábado Santo, durante el día, la Iglesia guarda silencio junto al sepulcro y no celebra misa.","options":["Verdadero","Falso"],"correctIndex":0,"explanation":"Verdadero. Es un día de espera junto a María. La celebración llega por la noche, con la Vigilia Pascual."}]'::jsonb, true)
ON CONFLICT ("id") DO NOTHING;

INSERT INTO "fiesta_days" ("id", "fiestaId", "dayNumber", "date", "label", "title", "piece", "pieceName", "pieceIcon",
  "stage", "dayType", "theme", "prayer", "purpose", "source", "journalPrompt", "teaser", "photoChallenge", "questions", "published") VALUES (
  'c0a5e5a0-2027-4000-8000-000000000138', 'c0a5e5a0-2027-4000-8000-000000000001', 38, '2027-03-19', 'Día 38', 'Dos Josés y el final del camino', 'paso-38',
  NULL, NULL, 'betania', 'viacrucis',
  'En la vida de Jesús hay dos hombres llamados José. Uno lo recibió en sus brazos cuando era un bebé. El otro lo recibió en sus brazos para enterrarlo. Hoy los encontramos a los dos.

San José, el que hizo lo que Dios le pidió

Hoy es la solemnidad de san José, esposo de María y padre adoptivo de Jesús, patrono de la Iglesia universal. El Evangelio no guarda ni una sola palabra suya, pero sí sus obras: cuando el ángel le pidió recibir a María, se despertó e hizo lo que el ángel del Señor le había mandado (Mateo 1,24). Protegió a Jesús, le enseñó a trabajar y lo cuidó en silencio. Por ser solemnidad, la Iglesia no pide hoy la abstinencia de carne; si quieres, ofrece otro sacrificio.

Y hoy terminamos el Vía Crucis.

13 Jesús es bajado de la cruz

José de Arimatea, un discípulo de Jesús, se atreve a pedirle a Pilato el cuerpo (Mateo 27,57-58). Con cuidado lo bajan de la cruz. La tradición contempla a María recibiendo a su Hijo en brazos, como cuando era niño.
Cuando alguien sufre, no le doy la espalda: me quedo, como María.
Te adoramos, oh Cristo, y te bendecimos. / Porque por tu santa cruz redimiste al mundo.

14 Jesús es sepultado

Lo envuelven en una sábana limpia y lo ponen en un sepulcro nuevo, excavado en la roca. Hacen rodar una gran piedra a la entrada (Mateo 27,59-60). Todo parece terminado.
Pero esa piedra no tendrá la última palabra. Recuerda la piedra del desierto que guardas en tu mochila: el domingo de Pascua, la piedra estará corrida.
Te adoramos, oh Cristo, y te bendecimos. / Porque por tu santa cruz redimiste al mundo.

Ya recorriste las 14 estaciones. El próximo viernes será Viernes Santo: rézalo entero, con tu comunidad.

Frase para guardar en el corazón: José hizo lo que el ángel del Señor le había mandado (Mateo 1,24).

[[mas]]
Dinámica: en grupo, recen juntos el Vía Crucis completo en un resumen rápido: alguien nombra cada una de las 14 estaciones y todos responden Te adoramos, oh Cristo. Luego compartan: de todo el camino, ¿qué estación me tocó más? Pueden terminar con una oración a san José por las familias, los trabajadores y los papás.',
  'San José, hombre silencioso y valiente,
enséñame a escuchar a Dios y a obedecer sin miedo.
Jesús, bajado de la cruz y puesto en el sepulcro,
que no huya del dolor de los demás.
María, que recibiste a tu Hijo en tus brazos,
recíbeme también a mí.
Cuiden de mi familia y de mi corazón en esta Semana Santa. Amén.',
  'Haz hoy un servicio silencioso por alguien que cuida de ti como José cuidó de Jesús (tu papá, tu mamá, un abuelo, un tutor) y dale las gracias por algo concreto.', 'Mateo 1,16.18-21.24 · Vía Crucis, estaciones 13 y 14 · Mateo 27,57-61', '¿Qué me está pidiendo Dios hoy, en silencio, que me cuesta obedecer como lo hizo san José?', 'Mañana es la víspera: preparamos la palma, la mochila y el corazón, porque el domingo entramos a Jerusalén.', 'Último viernes del camino: comparte una foto del Vía Crucis de tu parroquia o comunidad (o de tu familia, en el día de san José) y una palabra que resuma tu Cuaresma.',
  '[{"id":"d38q1","prompt":"¿Quién pidió a Pilato el cuerpo de Jesús para sepultarlo?","options":["Pedro","San José de Nazaret","José de Arimatea","Lázaro"],"correctIndex":2,"explanation":"José de Arimatea, discípulo de Jesús, lo sepultó en un sepulcro nuevo excavado en la roca (Mateo 27,57-60)."},{"id":"d38q2","type":"truefalse","prompt":"En los Evangelios no se conserva ninguna palabra dicha por san José.","options":["Verdadero","Falso"],"correctIndex":0,"explanation":"Verdadero. San José habla con sus obras: escucha a Dios y actúa con fe."},{"id":"d38q3","type":"fill","prompt":"En la estación 14, a la entrada del sepulcro hicieron rodar una gran ___.","options":["puerta","sábana","piedra"],"correctIndex":2,"explanation":"La piedra parecía el final, pero en Pascua estará corrida: Jesús vence a la muerte."}]'::jsonb, true)
ON CONFLICT ("id") DO NOTHING;

INSERT INTO "fiesta_days" ("id", "fiestaId", "dayNumber", "date", "label", "title", "piece", "pieceName", "pieceIcon",
  "stage", "dayType", "theme", "prayer", "purpose", "source", "journalPrompt", "teaser", "photoChallenge", "questions", "published") VALUES (
  'c0a5e5a0-2027-4000-8000-000000000139', 'c0a5e5a0-2027-4000-8000-000000000001', 39, '2027-03-20', 'Día 39', '¿Vendrá a la fiesta?', 'paso-39',
  NULL, NULL, 'betania', 'normal',
  'La noche antes de un viaje importante casi nadie duerme tranquilo: revisas la mochila, cargas el celular, pones la alarma. Hoy es esa noche. Mañana entramos a Jerusalén.

La pregunta de todos

El Evangelio cuenta que la Pascua de los judíos estaba cerca y mucha gente subía a Jerusalén. Buscaban a Jesús y se preguntaban en el templo: ¿Qué les parece? ¿Vendrá a la fiesta? (Juan 11,56). Los jefes ya habían decidido matarlo. Caifás había dicho que convenía que uno muriera por el pueblo, sin saber que estaba anunciando algo más grande: Jesús iba a morir para reunir a todos los hijos de Dios dispersos (Juan 11,50-52).

Jesús sí vino a la fiesta. Sabiendo lo que le esperaba, entró. Por amor.

Una nota honesta

Nuestro camino contó 40 días seguidos, desde el Miércoles de Ceniza hasta Ramos, como un recorrido simbólico. En el calendario de la Iglesia, la Cuaresma sigue hasta el Jueves Santo por la tarde. Así que mañana no se acaba nada: más bien empieza lo más importante.

Tu lista para mañana

Una palma o ramo para la procesión. La hora de la misa de Ramos en tu parroquia. Tu confesión hecha o, si no, con día fijado. Tu agenda de la Semana Santa abierta para apartar el jueves, el viernes y la Vigilia. Y la pregunta de la gente, ahora dirigida a ti: ¿vendrás tú a la fiesta?

Frase para guardar en el corazón: ¿Qué les parece? ¿Vendrá a la fiesta? (Juan 11,56).

[[mas]]
Para el grupo: pónganse de acuerdo para ir juntos a la procesión de Ramos y preparen ramos extra para personas mayores o enfermas que no puedan ir, para llevárselos bendecidos. Pregunta para compartir: ¿qué cambió en mí desde el Miércoles de Ceniza?',
  'Jesús, tú sabías lo que te esperaba en Jerusalén
y aun así decidiste ir.
Gracias por no echarte atrás por amor a mí.
Mañana quiero caminar contigo, palma en mano.
Prepara mi corazón para esta Semana Santa:
que no sea una semana de vacaciones,
sino la semana más santa de mi año. Amén.',
  'Prepara hoy tu ramo y uno extra para alguien que no pueda ir a misa (un abuelo, un vecino enfermo), para llevárselo bendecido mañana; y aparta en tu agenda los días de la Semana Santa.', 'Juan 11,45-56 · Ezequiel 37,21-28', 'Mirando atrás estos 39 días, ¿qué ha cambiado en mi corazón y qué quiero entregarle a Jesús al entrar con él en Jerusalén?', 'Mañana es la meta: un burro, mantos en el suelo, gritos de Hosanna y el último objeto de tu mochila.', NULL,
  '[{"id":"d39q1","prompt":"¿Qué se preguntaba la gente en el templo antes de la Pascua, según Juan 11,56?","options":["¿Dónde nació el Mesías?","¿Quién es este hombre?","¿Cuándo será el fin?","¿Vendrá a la fiesta?"],"correctIndex":3,"explanation":"Todos se preguntaban si Jesús se atrevería a ir a Jerusalén. Él fue libremente, sabiendo lo que le esperaba."},{"id":"d39q2","type":"truefalse","prompt":"En el calendario de la Iglesia, la Cuaresma termina el Domingo de Ramos.","options":["Verdadero","Falso"],"correctIndex":1,"explanation":"Falso. Litúrgicamente, la Cuaresma sigue hasta el Jueves Santo por la tarde. Nuestro camino de 40 días hasta Ramos es una cuenta simbólica."},{"id":"d39q3","type":"fill","prompt":"Caifás dijo que convenía que ___ muriera por el pueblo.","options":["todos","uno","nadie"],"correctIndex":1,"explanation":"Sin saberlo, Caifás anunció que Jesús moriría para reunir a todos los hijos de Dios dispersos (Juan 11,50-52)."}]'::jsonb, true)
ON CONFLICT ("id") DO NOTHING;

INSERT INTO "fiesta_days" ("id", "fiestaId", "dayNumber", "date", "label", "title", "piece", "pieceName", "pieceIcon",
  "stage", "dayType", "theme", "prayer", "purpose", "source", "journalPrompt", "teaser", "photoChallenge", "questions", "published") VALUES (
  'c0a5e5a0-2027-4000-8000-000000000140', 'c0a5e5a0-2027-4000-8000-000000000001', 40, '2027-03-21', 'Domingo de Ramos', '¡Hosanna! Llegaste a Jerusalén', 'paso-40',
  'Palma', '🌿', 'jerusalen', 'meta',
  '¡Lo lograste! Cuarenta días. Empezaste con una cruz de ceniza en la frente y hoy llegas con una palma en la mano. Mira hacia atrás un segundo: no fue un camino perfecto, pero lo caminaste. Y Jesús caminó contigo.

Lo que llevas en tu mochila

🪨 La piedra del desierto: con Jesús aprendiste que no solo de pan vive el hombre.
📜 Las tablas de la Ley: en el monte viste su gloria y escuchaste: Este es mi Hijo amado, escúchenlo.
🏺 El cántaro: junto al pozo descubriste tu sed y el agua viva del perdón.
🪔 La lámpara: con el ciego abriste los ojos para ver a Cristo en el pobre.
🩹 La venda desatada: en Betania Jesús te llamó por tu nombre y te liberó.
🌿 La palma: hoy aclamas a tu Rey.

El Domingo de Ramos

La celebración de hoy tiene dos partes. Primero, la bendición de los ramos y la procesión. Escuchamos cómo Jesús entra a Jerusalén montado en un burro, como había anunciado el profeta Zacarías: tu rey viene a ti, humilde (Mateo 21,5). La gente tiende sus mantos y ramas en el camino y grita: ¡Hosanna al Hijo de David! ¡Bendito el que viene en nombre del Señor! Hosanna es un grito hebreo que significa ¡sálvanos!, y se volvió un grito de alabanza.

Luego, en la misa, todo cambia: se lee la Pasión según san Mateo. Los vivas se vuelven gritos de crucifícalo. El color es rojo, porque este Rey reina desde la cruz. Lleva tu palma a casa y ponla junto a una cruz: el próximo año, las palmas se queman para hacer la ceniza del Miércoles de Ceniza. El camino se cierra en círculo.

Tu plan para la Semana Santa

Lunes Santo: María de Betania unge los pies de Jesús con perfume (Juan 12,1-11). Regala hoy un gesto de cariño gratuito.

Martes Santo: Jesús anuncia la traición de Judas y las negaciones de Pedro. Si no te has confesado, este es el día.

Miércoles Santo: Judas vende a Jesús por treinta monedas. Ayuna de redes y pregúntate qué te aparta de él.

Jueves Santo: Misa de la Cena del Señor y visita al monumento. Sirve en casa como quien lava pies.

Viernes Santo: ayuno y abstinencia, Vía Crucis y adoración de la Cruz. Guarda silencio.

Sábado Santo: acompaña a María en silencio. Por la noche, a la Vigilia Pascual, con tu vela.

Domingo de Pascua: ¡Cristo ha resucitado! Comparte la alegría con tu familia y con alguien que esté solo.

Y después vienen cuarenta días de Pascua hasta la Ascensión. El último 40 es de pura alegría.

Frase para guardar en el corazón: ¡Bendito el que viene en nombre del Señor! ¡Hosanna en las alturas! (Mateo 21,9).

[[mas]]
Para celebrar en grupo: después de la misa de Ramos, reúnanse un rato. Cada uno elige el objeto de la mochila que más lo marcó y cuenta por qué. Luego escriban juntos, en una cartulina, su plan común para la Semana Santa (a qué celebraciones irán juntos) y terminen rezando un Avemaría, pidiéndole a María que los acompañe hasta la cruz y la tumba vacía.',
  'Jesús, Rey humilde montado en un burro,
hoy te recibo con mi palma en alto.
No quiero gritar Hosanna el domingo
y abandonarte el viernes.
Gracias por estos 40 días: por la piedra, las tablas,
el cántaro, la lámpara, la venda y esta palma.
Llévame contigo a la cruz y a la Pascua.
¡Hosanna! ¡Bendito el que viene en nombre del Señor! Amén.',
  'Participa hoy en la procesión y la misa de Ramos con tu palma; al volver a casa, colócala junto a una cruz y escribe al lado tu plan para cada día de la Semana Santa.', 'Mateo 21,1-11 · Isaías 50,4-7 · Filipenses 2,6-11 · Mateo 26,14–27,66', 'Al terminar estos 40 días, ¿qué le prometo a Jesús para esta Semana Santa y qué quiero que siga creciendo en mí después de la Pascua?', 'Lo que viene ya no es un nivel: es la Semana Santa de verdad. Nos vemos en el Cenáculo el jueves… y frente a la tumba vacía el domingo.', 'Toma una foto con tu palma en alto en la procesión de Ramos de tu parroquia o comunidad, mejor si sale tu familia o tu grupo JMV. Si no pudiste ir, fotografía tu palma en casa, junto a la cruz donde la vas a guardar.',
  '[{"id":"d40q1","prompt":"¿En qué animal entró Jesús a Jerusalén, cumpliendo la profecía de Zacarías?","options":["En un caballo blanco","En un camello","En un burro","A pie, sin ningún animal"],"correctIndex":2,"explanation":"Jesús entra como un rey humilde y de paz, no como un guerrero: tu rey viene a ti, humilde, montado en un burro."},{"id":"d40q2","type":"fill","prompt":"«¡Bendito el que viene en nombre del ___! ¡Hosanna en las alturas!»","options":["pueblo","cielo","Señor"],"correctIndex":2,"explanation":"Es el grito de la multitud en Jerusalén, y lo repetimos en cada misa en el Santo."},{"id":"d40q3","type":"truefalse","prompt":"Las palmas del Domingo de Ramos se queman al año siguiente para hacer la ceniza del Miércoles de Ceniza.","options":["Verdadero","Falso"],"correctIndex":0,"explanation":"Verdadero. Por eso el camino de la Cuaresma empieza y termina con el mismo signo: la palma que se vuelve ceniza."},{"id":"d40q4","type":"order","prompt":"Ordena los días del Triduo Pascual y la Pascua:","options":["Jueves Santo: Cena del Señor","Viernes Santo: Pasión y adoración de la Cruz","Sábado Santo: silencio y Vigilia Pascual por la noche","Domingo de Pascua: ¡Cristo ha resucitado!"],"correctIndex":0,"explanation":"Es el corazón del año cristiano: el paso de Jesús de la muerte a la vida."},{"id":"d40q5","prompt":"¿Qué significa la palabra hebrea «Hosanna»?","options":["Paz a ustedes","¡Sálvanos!","Así sea","Rey de reyes"],"correctIndex":1,"explanation":"Hosanna es una súplica que significa ¡sálvanos!, y se convirtió en un grito de alabanza y alegría."}]'::jsonb, true)
ON CONFLICT ("id") DO NOTHING;

