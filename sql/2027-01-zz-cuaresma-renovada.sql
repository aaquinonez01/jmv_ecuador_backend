-- Cuaresma 2027 renovada: cada día contado por Vale y Mati (nubes), con tres sellos (Escritura,
-- Magisterio, Tradición) y un gesto interactivo. Los 40 días preparan todo lo que se vive en la
-- Semana Santa: Ceniza, conversión, Ramos, Lunes a Miércoles Santo, Triduo, Pascua. Lecturas de los
-- domingos del ciclo B (2027). El texto largo de cada día queda en «Saber más».
-- Ojo: reemplaza el contenido de los días (si el equipo ya lo editó en el admin, se pisa).
-- Requiere sql/2027-01-camino-vale-mati.sql.

ALTER TABLE "fiesta_days" ADD COLUMN IF NOT EXISTS "dialogue" text;
ALTER TABLE "fiesta_days" ADD COLUMN IF NOT EXISTS "pillars" text;
ALTER TABLE "fiesta_days" ADD COLUMN IF NOT EXISTS "gesture" varchar(30);

UPDATE "fiestas" SET "intro" = $t$Cuarenta días, como Jesús en el desierto, para preparar el corazón para la Semana Santa. Vale y Mati, dos jóvenes de JMV, caminan contigo del Miércoles de Ceniza al Domingo de Ramos: por el Desierto, el Monte, el Pozo, la Luz y Betania, hasta Jerusalén. Cada día te cuentan una historia corta, vives un gesto y ganas tres estrellas: 📖 Conocer, 🙏 Orar y ❤️ Actuar. Cada domingo llegas a un Oasis y ganas un objeto para tu mochila: pan, Palabra, agua, vela, jarra y toalla, y la palma. Al final tendrás tu kit para vivir la Semana Santa, porque en este camino aprenderás qué se vive cada día, de Ramos a la Pascua. Los días se abren en su fecha y se recorren en orden. ¿Listo?$t$, "updatedAt" = now()
WHERE "id" = 'c0a5e5a0-2027-4000-8000-000000000001';

-- Cuaresma 2027 · Parte 1: días 1 a 11 (zonas Ceniza y Desierto)
-- Días ★ reescritos enteros: 2, 4, 5, 7. Resto: dialogue, pillars, gesture (y teaser donde el plan cambió).

-- Día 1
UPDATE "fiesta_days" SET
  "dialogue" = $d$Vale: ¡Mati! Mira mi frente 😅 Todavía tengo la cruz de ceniza de esta mañana.
Mati: Ayer todo era Carnaval, espuma y agua… y hoy todos con ceniza. ¿Qué pasó?
Vale: Empezó la Cuaresma. Hoy es Miércoles de Ceniza: la puerta de nuestro camino.
Mati: ¿Y de dónde sale esa ceniza? ¿La venden hecha?
Vale: Se hace quemando los ramos del Domingo de Ramos del año pasado.
Vale: O sea: el camino empieza con un ramo hecho ceniza y termina con un ramo nuevo 🌿
Quiz: ¿Con qué se hace la ceniza de hoy? | Con leña nueva | *Con los ramos del año pasado | Con papel
Mati: Cuando me la pusieron, el padre dijo: «Conviértete y cree en el Evangelio».
Vale: Esa es la clave. No es para asustarte: es Dios diciéndote «vuelve a mí».
Mati: ¿Y tengo que andar triste 40 días? Porque no me sale 😬
Vale: Joel lo dice: «rasguen el corazón y no los vestidos». Dios quiere el corazón.
Vale: Y Jesús nos da tres herramientas: oración, ayuno y limosna. En secreto, sin show.
Quiz: ¿Quién está obligado a ayunar hoy? | Todos, desde niños | *De 18 a 59 años | Solo los curas
Vale: Y desde los 14, nada de carne hoy. Si no te toca ayunar, ofrece otro sacrificio.
Mati: Va. Pero explícame algo: ¿para qué sirven justo 40 días?
Vale: Investígalo y mañana me cuentas 😉 Hoy dile a Dios: «Aquí estoy, quiero volver».$d$,
  "pillars" = $p$Escritura: Jl 2,12-13 · Mt 6,1-6.16-18
Magisterio: Catecismo 1430: la conversión mira primero al corazón, no al saco y la ceniza
Tradición: La ceniza, antiguo signo de penitencia (Jon 3,6), se hace con los ramos del año anterior$p$,
  "gesture" = 'ceniza',
  "teaser" = $t$Mañana descubrirás para qué sirve la Cuaresma y el primer 40 de la Biblia: una lluvia que no paró durante cuarenta días.$t$,
  "updatedAt" = now()
WHERE "id" = 'c0a5e5a0-2027-4000-8000-000000000101';

-- Día 2 ★
UPDATE "fiesta_days" SET
  "dialogue" = $d$Mati: Hice la tarea, Vale. Y justo llueve a cántaros 🌧️, perfecto para contarte.
Vale: A ver, profe. ¿Para qué sirve la Cuaresma? ¿Solo para no comer carne?
Mati: No. Sirve para prepararnos a la Pascua: la fiesta de Jesús muerto y resucitado.
Mati: Es como entrenar antes de la final. Nadie llega a una final sin prepararse.
Vale: ¿Y desde cuándo existe?
Mati: Desde los primeros siglos: ahí se preparaban los que se bautizaban en Pascua.
Mati: Y los penitentes, los que habían pecado grave, hacían camino para ser perdonados.
Vale: O sea, unos iban a nacer de nuevo y otros a volver a casa.
Quiz: ¿Qué prepara la Cuaresma? | Las vacaciones | *La Pascua | El Carnaval
Mati: Y nosotros hacemos las dos cosas: renovamos el bautismo y nos convertimos.
Vale: ¿Y lo del 40? Era tu tarea 😏
Mati: Primera pista: el diluvio. Llovió 40 días y 40 noches… y la tierra empezó de nuevo.
Mati: San Pedro dice que esa agua es imagen del bautismo, que nos salva 💧
Quiz: ¿Cuánto llovió en el diluvio? | Siete días | *Cuarenta días y noches | Un año
Vale: Y hoy es la Virgen de Lourdes, la del manantial. ¡Todo es agua hoy! 😄
Mati: Pues deja que Dios lave lo que pesa. Mañana es viernes: empieza el Vía Crucis.$d$,
  "pillars" = $p$Escritura: Gn 7,12; 8,6-12 · 1 Pe 3,20-21
Magisterio: Sacrosanctum Concilium 109: la Cuaresma tiene un doble carácter, bautismal y penitencial
Tradición: En los primeros siglos, catecúmenos y penitentes vivían la Cuaresma preparando la Pascua$p$,
  "gesture" = NULL,
  "title" = $t$¿Para qué sirve la Cuaresma?$t$,
  "theme" = $t$¿Por qué, justo después del Carnaval, la Iglesia se viste de morado cuarenta días? La Cuaresma no es una temporada de caras tristes ni una dieta sin carne: tiene un para qué.

Para qué sirve

Prepara la Pascua, la fiesta más grande de los cristianos: Jesús muerto y resucitado. Como quien entrena antes de la final, la Iglesia se toma cuarenta días para llegar lista.

De dónde viene

En los primeros siglos era la última etapa de los catecúmenos, adultos que serían bautizados en la Vigilia Pascual, y el camino de los penitentes, cristianos que habían caído en pecados graves y se preparaban para ser reconciliados. De ellos viene la ceniza: con el tiempo, toda la comunidad quiso caminar con ellos.

Por eso el Concilio enseña que la Cuaresma tiene dos caras: el bautismo y la penitencia (Sacrosanctum Concilium 109). Tú ya estás bautizado: este camino es para estrenar de nuevo tu bautismo cuando renueves sus promesas en la noche de Pascua.

Primera pista del 40

En el diluvio llovió cuarenta días y cuarenta noches (Gn 7,12); después, la paloma volvió con una ramita de olivo: la tierra empezaba de nuevo (Gn 8,6-11). San Pedro ve en esas aguas una imagen del bautismo (1 Pe 3,20-21). El domingo verás la señal que Dios puso en el cielo.

Frase para guardar en el corazón: Dios no se rinde con nosotros: después de la lluvia, siempre empieza algo nuevo.

[[mas]]

Dato: hoy, 11 de febrero, es la Virgen de Lourdes («Yo soy la Inmaculada Concepción», 1858) y la Jornada Mundial del Enfermo.$t$,
  "prayer" = $t$Padre bueno, tú no te cansas de empezar de nuevo conmigo.
Gracias por el agua de mi bautismo,
que me hizo tu hijo para siempre.
Que esta Cuaresma sea mi tiempo de preparación:
lava lo que en mí está sucio y cansado.
Llévame renovado hasta la noche de Pascua.
Virgen de Lourdes, cuida a los enfermos que amo. Amén.$t$,
  "purpose" = $t$Llama, escribe o visita hoy a una persona enferma o mayor que conozcas; pregúntale cómo está y escúchala sin apuro. Si puedes, reza con ella un Avemaría.$t$,
  "source" = $t$Génesis 7,12; 8,6-12 · 1 Pedro 3,20-21 · Sacrosanctum Concilium 109$t$,
  "journalPrompt" = $t$¿Para qué quieres que te sirva a ti esta Cuaresma? ¿Qué te gustaría que fuera distinto en tu vida cuando llegue la Pascua?$t$,
  "teaser" = $t$Mañana es el primer viernes de Cuaresma: empezamos el Vía Crucis y caminaremos junto a Jesús las tres primeras estaciones.$t$,
  "questions" = $q$[{"id":"d02q1","prompt":"¿Para qué existe la Cuaresma?","options":["Para descansar después del Carnaval","Para preparar la Pascua, la fiesta de Jesús muerto y resucitado","Para recordar el nacimiento de Jesús","Para hacer dieta antes del verano"],"correctIndex":1,"explanation":"La Cuaresma es un camino de cuarenta días para llegar con el corazón preparado a la Pascua."},{"id":"d02q2","type":"truefalse","prompt":"En los primeros siglos, la Cuaresma era la última preparación de los catecúmenos que iban a ser bautizados en la Vigilia Pascual.","options":["Verdadero","Falso"],"correctIndex":0,"explanation":"Así es. Y también era el camino de los penitentes que se preparaban para ser reconciliados antes de la Pascua."},{"id":"d02q3","type":"fill","prompt":"El Concilio enseña que la Cuaresma tiene dos caras: el bautismo y la ___","options":["penitencia","fiesta","peregrinación"],"correctIndex":0,"explanation":"Sacrosanctum Concilium 109 habla del doble carácter de la Cuaresma: bautismal y penitencial."},{"id":"d02q4","prompt":"Según 1 Pedro 3,20-21, ¿de qué es imagen el agua del diluvio?","options":["Del castigo eterno","Del bautismo que nos salva","Del paso del mar Rojo","De las lluvias de invierno"],"correctIndex":1,"explanation":"San Pedro ve en el arca de Noé y en las aguas del diluvio una figura del bautismo, que nos salva."}]$q$::jsonb,
  "updatedAt" = now()
WHERE "id" = 'c0a5e5a0-2027-4000-8000-000000000102';

-- Día 3
UPDATE "fiesta_days" SET
  "dialogue" = $d$Vale: Primer viernes de Cuaresma, Mati. Hoy empezamos el Vía Crucis ✝️
Mati: ¿El de las estaciones? Lo veo en la parroquia, pero nunca lo entendí bien.
Vale: Es acompañar a Jesús desde la condena hasta el sepulcro. Cada viernes, un tramo.
Vale: Así, cuando llegue el Viernes Santo, ya lo habrás caminado entero.
Quiz: ¿Cuántas estaciones tiene el Vía Crucis? | Doce | *Catorce | Cuarenta
Vale: Primera: Jesús es condenado. Pilato sabe que es inocente, pero se lava las manos.
Mati: Por miedo a la gente… Uff, yo a veces callo en el grupo de WhatsApp por lo mismo.
Vale: Segunda: Jesús carga la cruz. No huye: la abraza por amor a ti.
Mati: ¿Y mis cruces? Los exámenes, los problemas en casa…
Vale: No las llevas solo. Él las conoce desde dentro.
Vale: Tercera: Jesús cae por primera vez. Pero se levanta.
Quiz: ¿Qué hizo Pilato antes de entregar a Jesús? | Lo liberó | *Se lavó las manos | Huyó
Mati: Caer no es el final, ¿no? Quedarse tirado, sí.
Vale: Exacto. Y hoy, desde los 14, nada de carne: nos unimos al viernes de Jesús.
Mati: ¿Y mañana qué toca?
Vale: Un profeta que huyó al lado contrario… y tus tres compromisos, pero en serio 📝$d$,
  "pillars" = $p$Escritura: Mt 27,22-31 · Jn 19,16-17
Magisterio: Catecismo 1674: el Vía Crucis, entre las formas de la piedad popular
Tradición: Los franciscanos difundieron el Vía Crucis; San Leonardo de Puerto Mauricio lo extendió$p$,
  "gesture" = NULL,
  "teaser" = $t$Mañana conocerás a un profeta que huyó en dirección contraria, a una ciudad entera que cambió en 40 días… y afinarás tus tres compromisos.$t$,
  "updatedAt" = now()
WHERE "id" = 'c0a5e5a0-2027-4000-8000-000000000103';

-- Día 4 ★
UPDATE "fiesta_days" SET
  "dialogue" = $d$Mati: Vale, ¿alguna vez te mandaron a algo y te fuiste justo al otro lado? 🙃
Vale: Mmm… mi mamá me manda a la tienda y termino donde mis primas. ¿Por?
Mati: Así hizo Jonás. Dios lo envió a Nínive y él tomó un barco a Tarsis, al revés.
Mati: Un gran pez lo devolvió a la orilla. Dios le dio otra oportunidad, y esta vez fue.
Mati: Anunció: «Dentro de 40 días Nínive será destruida». ¡Y la ciudad entera cambió!
Vale: ¿Así nomás? ¿Toda una ciudad?
Mati: Ayunaron, se vistieron de saco y el rey se sentó en la ceniza. Como el miércoles.
Quiz: ¿A dónde huyó Jonás? | A Belén | *A Tarsis | A Egipto
Mati: Segunda pista del 40: es tiempo de conversión, y cambiar siempre es posible.
Vale: Ok, pero el miércoles pensé mis compromisos y ya se me olvidaron 😅
Mati: Por eso hoy los afinamos. Son tres, como las herramientas que nos da Jesús.
Mati: Oración, hacia Dios. Ayuno, hacia ti mismo. Limosna, hacia el que lo necesita.
Vale: ¿Y cómo hago para que no se queden en palabras bonitas?
Mati: Pequeños y concretos: «10 minutos de oración antes de dormir», no «rezar más».
Quiz: ¿Hacia quién mira la limosna? | Hacia Dios | Hacia mí mismo | *Hacia el prójimo
Mati: Mañana es domingo, primer Oasis. Lleva tus tres compromisos en la mochila 🎒$d$,
  "pillars" = $p$Escritura: Jon 3,1-10 · Mt 6,1-18
Magisterio: Catecismo 1434: ayuno, oración y limosna, las tres formas de la penitencia interior
Tradición: San Pedro Crisólogo: la oración, el ayuno y la misericordia van juntos y no se separan$p$,
  "gesture" = 'tres',
  "title" = $t$Nínive y tus tres compromisos$t$,
  "theme" = $t$¿Alguna vez te pidieron algo y te fuiste al lado contrario? Eso hizo Jonás: Dios lo envió a Nínive y él tomó un barco a Tarsis. Tormenta, Jonás al mar y un gran pez que lo devuelve a la orilla.

El 40 de la segunda oportunidad

Dios le habla otra vez y Jonás obedece: «Dentro de cuarenta días, Nínive será destruida» (Jon 3,4). La ciudad entera cree: ayunan, se visten de saco y hasta el rey se sienta en la ceniza. Dios ve que se apartan del mal y no la destruye (Jon 3,10).

Segunda pista del 40: es tiempo de conversión, y cambiar siempre es posible.

Tus tres compromisos

Nínive no cambió con buenas intenciones, sino con gestos concretos. Jesús te da tres (Mt 6,1-18):

La oración, hacia Dios: un rato fijo con Él.
El ayuno, hacia ti mismo: renunciar a algo que te domina.
La limosna, hacia el prójimo: compartir lo tuyo con quien lo necesita.

El miércoles los pensaste; hoy hazlos concretos. No «rezar más», sino «diez minutos antes de dormir». No «menos celular», sino «sin redes después de las nueve». No «ayudar», sino «lo que ahorro va a una familia que lo necesita».

Frase para guardar en el corazón: «Vio Dios lo que hacían, cómo se convertían de su mala conducta» (cf. Jon 3,10).

[[mas]]

Dato: San Pedro Crisólogo (siglo V) enseñaba que oración, ayuno y misericordia se dan vida mutuamente: nadie debe separarlas.

En grupo: compartan un compromiso cada uno y elijan a alguien que les pregunte cómo van el próximo sábado.$t$,
  "prayer" = $t$Señor, muchas veces me he ido a mi propio Tarsis,
lejos de lo que me pides.
Gracias por buscarme otra vez.
Cambia mi corazón como cambiaste el de Nínive.
Que mi oración me acerque a ti,
que mi ayuno me haga libre
y que mi limosna llegue a los pobres.
Dame constancia para cumplir lo que hoy te prometo. Amén.$t$,
  "purpose" = $t$Escribe tus tres compromisos concretos (uno de oración, uno de ayuno y uno de limosna) y decide a qué persona o familia necesitada irá lo que ahorres con tu ayuno. Pégalos donde los veas cada mañana.$t$,
  "source" = $t$Jonás 3,1-10 · Mateo 6,1-6.16-18 · Mateo 12,41$t$,
  "journalPrompt" = $t$¿Cuál es tu «Tarsis», ese lugar, hábito o excusa al que huyes cuando Dios te pide algo? ¿Cuál de tus tres compromisos te va a costar más, y por qué?$t$,
  "teaser" = $t$Mañana llegas a tu primer Oasis: el Espíritu lleva a Jesús al desierto, entre fieras y ángeles… y verás la señal que Dios puso en el cielo después del diluvio.$t$,
  "questions" = $q$[{"id":"d04q1","prompt":"¿Hacia dónde huyó Jonás cuando Dios lo envió a Nínive?","options":["A Jerusalén","A Egipto","A Tarsis","A Belén"],"correctIndex":2,"explanation":"Jonás tomó un barco a Tarsis, en dirección contraria. Pero Dios no se rindió con él y le dio una segunda oportunidad."},{"id":"d04q2","type":"truefalse","prompt":"Cuando escucharon a Jonás, los ninivitas se burlaron y Dios destruyó la ciudad.","options":["Verdadero","Falso"],"correctIndex":1,"explanation":"Al contrario: creyeron en Dios, ayunaron y se apartaron del mal, y Dios no envió la destrucción (Jon 3,10)."},{"id":"d04q3","type":"fill","prompt":"Jonás anunció: «Dentro de ___ días, Nínive será destruida»","options":["cuarenta","siete","tres"],"correctIndex":0,"explanation":"Nínive tuvo cuarenta días para convertirse. El 40 vuelve a aparecer como tiempo de conversión."},{"id":"d04q4","prompt":"Las tres prácticas de la Cuaresma miran hacia tres lados. ¿Hacia dónde mira la limosna?","options":["Hacia Dios","Hacia mí mismo","Hacia el prójimo","Hacia el pasado"],"correctIndex":2,"explanation":"La oración mira a Dios, el ayuno a uno mismo y la limosna al prójimo, sobre todo al que más lo necesita."}]$q$::jsonb,
  "updatedAt" = now()
WHERE "id" = 'c0a5e5a0-2027-4000-8000-000000000104';

-- Día 5 ★ (Oasis 1)
UPDATE "fiesta_days" SET
  "dialogue" = $d$Vale: ¡Primer Oasis! 🌴 Siéntate, Mati. Hoy leemos solo cuatro versículos: Mc 1,12-15.
Mati: ¿Cuatro? Facilito. Oye, ¿y hoy no es San Valentín? 💘
Vale: Sí, y justo hoy vemos un amor que no se deja comprar: Jesús en el desierto.
Vale: El Espíritu lo lleva allá: 40 días, tentado por Satanás, entre fieras… y ángeles.
Mati: ¿Fieras? Yo pensé que eran las tres tentaciones de las piedras y eso.
Vale: Esas las cuenta Mateo. Marcos va directo: fue tentado y venció.
Quiz: ¿Quién llevó a Jesús al desierto? | Satanás | *El Espíritu | Pedro
Mati: Mis fieras son otras: la flojera, el celular, el mal genio… 😅
Vale: Por eso Jesús entró primero: para vencer en el mismo desierto donde caemos.
Vale: Después sale y dice: «Conviértanse y crean en el Evangelio». ¿Te suena?
Mati: ¡Lo de la ceniza! Todo se conecta.
Vale: Y se cierra la pista del diluvio: Dios puso el arcoíris como alianza con Noé 🌈
Quiz: ¿Qué señal de alianza recibió Noé? | Una paloma | *Un arcoíris | Una estrella
Vale: Tu objeto de hoy es el Pan del camino 🍞 El Jueves Santo entenderás por qué.
Mati: ¿Porque en la Última Cena Jesús se da como pan?
Vale: Exacto. Y mañana, otro pan: uno que caía del cielo cada mañana.$d$,
  "pillars" = $p$Escritura: Mc 1,12-15 · Gn 9,8-15 · 1 Pe 3,18-22
Magisterio: Catecismo 540: cada Cuaresma la Iglesia se une al misterio de Jesús en el desierto
Tradición: San Agustín: en Cristo eras tentado tú, y en Cristo vences tú (Comentario al Salmo 60)$p$,
  "gesture" = NULL,
  "title" = $t$Tentado en el desierto, servido por ángeles$t$,
  "theme" = $t$Hoy es 14 de febrero y las redes se llenan de corazones. La Iglesia te lleva al desierto a mirar un amor que no se deja comprar. Primer Oasis: respira y lee despacio Marcos 1,12-15.

Lo que pasa en el desierto

El Espíritu empuja a Jesús al desierto. Allí está cuarenta días, tentado por Satanás, entre fieras, y los ángeles lo sirven. Entra en nuestro desierto para vencer donde caemos. Cada Cuaresma, la Iglesia se une a esos cuarenta días (Catecismo 540).

El primer anuncio

Después, en Galilea, proclama: «El tiempo se ha cumplido y el Reino de Dios está cerca: conviértanse y crean en el Evangelio» (Mc 1,15). Casi la frase que escuchaste con la ceniza.

La señal en el cielo

Se cierra la pista del diluvio: Dios hace alianza con Noé y pone el arcoíris como señal (Gn 9,8-15). San Pedro explica que aquellas aguas anunciaban el bautismo, que nos salva por la resurrección de Jesús (1 Pe 3,18-22).

Tu objeto: el Pan del camino

Jesús ayunó en el desierto; el Jueves Santo, en la Última Cena, se dará Él mismo como pan. Guárdalo en tu mochila: la Eucaristía es la fuerza para el camino.

Frase para guardar en el corazón: «Conviértanse y crean en el Evangelio» (Mc 1,15).

[[mas]]

Dato: Mateo y Lucas detallan las tres tentaciones, que Jesús vence con «Escrito está» (Mt 4,1-11). Marcos solo dice que fue tentado y venció.

En grupo: lean Marcos 1,12-15 dos veces y compartan: ¿cuáles son las «fieras» de nuestro desierto y quiénes nuestros «ángeles»?$t$,
  "prayer" = $t$Jesús, el Espíritu te llevó al desierto
y allí venciste por mí.
Cuando las fieras de mi desierto me rodeen,
no me dejes solo.
Envíame tus ángeles: amigos, familia, comunidad.
Que tu pan me dé fuerza para el camino
y que tu Palabra me enseñe a convertirme cada día.
Quiero creer en tu Evangelio. Amén.$t$,
  "purpose" = $t$Vive hoy la Misa dominical con atención, pidiendo fuerza para tus tres compromisos. Después comparte pan o algo de comer con alguien que lo necesite: un vecino, una persona en la calle, un compañero que llega sin refrigerio.$t$,
  "source" = $t$Génesis 9,8-15 · Salmo 25 · 1 Pedro 3,18-22 · Marcos 1,12-15$t$,
  "journalPrompt" = $t$¿Cuál es la «fiera» de tu desierto, esa tentación que vuelve una y otra vez? ¿Quién ha sido un ángel para ti cuando te sentiste solo?$t$,
  "teaser" = $t$Mañana, otro 40: un pueblo entero camina cuarenta años por el desierto, se queja de todo… y cada mañana encuentra pan caído del cielo.$t$,
  "pieceName" = $t$Pan del camino$t$,
  "pieceIcon" = '🍞',
  "photoChallenge" = $t$Toma una foto de un pan (el de tu mesa o uno que vas a compartir) junto a tu Biblia abierta en Marcos 1,15. Si hoy ves un arcoíris, ¡fotografíalo también! Sin rostros, solo el pan, la Palabra o el cielo.$t$,
  "questions" = $q$[{"id":"d05q1","prompt":"Según Marcos, ¿quién llevó a Jesús al desierto?","options":["Satanás","Sus discípulos","El Espíritu","Juan el Bautista"],"correctIndex":2,"explanation":"«El Espíritu lo empujó al desierto» (Mc 1,12). Jesús entra en la prueba guiado por el Espíritu, no por casualidad."},{"id":"d05q2","type":"truefalse","prompt":"Marcos cuenta que en el desierto Jesús vivía entre fieras y los ángeles lo servían.","options":["Verdadero","Falso"],"correctIndex":0,"explanation":"Así lo dice Marcos 1,13: en medio de la prueba, Dios no lo deja solo."},{"id":"d05q3","type":"fill","prompt":"«El tiempo se ha cumplido, el Reino de Dios está cerca: ___ y crean en el Evangelio»","options":["conviértanse","descansen","celebren"],"correctIndex":0,"explanation":"Es el primer anuncio de Jesús (Mc 1,15), y casi la misma frase que se dice al imponer la ceniza."},{"id":"d05q4","prompt":"¿Qué señal puso Dios como alianza con Noé?","options":["Una paloma blanca","Un arcoíris","Una estrella","Una columna de fuego"],"correctIndex":1,"explanation":"El arcoíris es la señal de la alianza de Dios con Noé y con toda la tierra (Gn 9,13)."}]$q$::jsonb,
  "updatedAt" = now()
WHERE "id" = 'c0a5e5a0-2027-4000-8000-000000000105';

-- Día 6
UPDATE "fiesta_days" SET
  "dialogue" = $d$Mati: Vale, llevo la cuenta: hoy te quejaste 4 veces. Del bus, del sol, del wifi… 😏
Vale: ¡Oye! Bueno… sí. ¿Y?
Mati: Que te pareces a Israel en el desierto: cuarenta años caminando… y quejándose.
Vale: ¿De qué se quejaban, si Dios los había sacado de Egipto?
Mati: Extrañaban «las ollas de carne». Preferían ser esclavos con comida que libres.
Vale: Uy. Como yo con el celular: me esclaviza, pero es cómodo.
Mati: Y Dios, paciente, les mandaba maná cada mañana. Pero solo lo de ese día.
Quiz: ¿Qué pasaba si guardaban maná para mañana? | Crecía | *Se llenaba de gusanos | Se volvía oro
Mati: Era para aprender a confiar: un día a la vez. Tercera pista del 40 🙌
Mati: Moisés dice: «no solo de pan vive el hombre». Jesús usó esa frase ante el tentador.
Vale: ¡Y por eso rezamos «danos hoy nuestro pan de cada día»!
Mati: Y el Pan de verdad es Jesús: «Yo soy el pan de vida». Como el de tu mochila 🍞
Quiz: ¿Cuántos años caminó Israel por el desierto? | Siete | *Cuarenta | Cien
Mati: Hoy: ayuno de quejas. Cada queja, cámbiala por un «gracias».
Vale: Trato. ¿Y mañana?
Mati: Dios dice algo rarísimo: que en el desierto quiere hablarte al corazón 💛$d$,
  "pillars" = $p$Escritura: Dt 8,2-3 · Ex 16,1-21 · Jn 6,35
Magisterio: Catecismo 1334: el maná recordaba a Israel que vive del pan de la Palabra de Dios
Tradición: San Vicente de Paúl: seguir a la Providencia paso a paso, sin adelantarse a ella$p$,
  "gesture" = NULL,
  "teaser" = $t$Mañana Dios te dirá que en el desierto quiere hablarte al corazón… y conocerás a un hijo que se fue lejos y decidió darse la vuelta.$t$,
  "updatedAt" = now()
WHERE "id" = 'c0a5e5a0-2027-4000-8000-000000000106';

-- Día 7 ★
UPDATE "fiesta_days" SET
  "dialogue" = $d$Vale: Mati, ¿te acuerdas cuando te perdiste con el GPS y decía «recalculando»? 😂
Mati: No me lo recuerdes. Di tres vueltas al parque.
Vale: Pues eso es convertirse: darse la vuelta y volver al camino.
Mati: Yo pensaba que convertirse era volverse santo de un día para otro.
Vale: No. En la Biblia es girar: dejar de ir en contra y caminar hacia Dios.
Vale: Jesús lo contó con un hijo que pidió su herencia y se fue lejos a gastarla.
Mati: Y terminó cuidando cerdos, con hambre. Esa me la sé.
Vale: Lo fuerte es el papá: lo vio de lejos, se conmovió, corrió y lo abrazó 🫂
Quiz: ¿Qué hizo el padre al ver al hijo? | Lo regañó | *Corrió y lo abrazó | Cerró la puerta
Vale: Ni lo dejó terminar de pedir perdón: vestido, anillo, sandalias… ¡y fiesta!
Mati: Yo me siento más como el hermano mayor, el que se quedó afuera enojado 😶
Vale: Él también tenía que darse la vuelta. Todos necesitamos convertirnos.
Quiz: ¿Qué significa «metanoia»? | Castigo | *Cambiar de mente | Ayunar
Vale: Oseas dice que Dios nos lleva al desierto para hablarnos al corazón.
Mati: Va. Hoy me doy la vuelta en algo. Aunque… ¿y si me canso a mitad de camino? 😮‍💨
Vale: Mañana un profeta agotado te responde eso.$d$,
  "pillars" = $p$Escritura: Os 2,16 · Lc 15,11-32
Magisterio: Catecismo 1439: la parábola del hijo pródigo, retrato de la conversión y el perdón
Tradición: San Agustín: «Nos hiciste, Señor, para ti, y nuestro corazón está inquieto» (Confesiones I,1)$p$,
  "gesture" = 'vuelta',
  "title" = $t$Convertirse es darse la vuelta$t$,
  "theme" = $t$¿Has tomado el camino equivocado con el GPS? No te grita: dice «recalculando» y te muestra cómo volver. Así es la conversión.

Lo que Dios te dice hoy

Por el profeta Oseas, Dios habla como un enamorado que no se rinde: «La llevaré al desierto y le hablaré al corazón» (Os 2,16). El desierto de la Cuaresma no es castigo: es una cita, un lugar sin ruido donde Dios te vuelve a buscar.

El hijo que se dio la vuelta

Un hijo pide su herencia, se va lejos y la gasta toda (Lc 15,11-32). Cuidando cerdos y con hambre, recapacita y decide volver. Todavía estaba lejos cuando su padre lo vio, se conmovió, corrió y lo abrazó. No lo dejó terminar su discurso: mejor vestido, anillo, sandalias y fiesta.

Eso es convertirse

La Biblia lo dice en hebreo, «volver», y en griego, metanoia, «cambiar de mente». No es volverse perfecto de golpe: es dejar de ir en dirección contraria y girar hacia el Padre, que ya sale a tu encuentro. La Iglesia ve aquí el corazón de la Reconciliación (Catecismo 1439). Y el hermano mayor, que se quedó afuera enojado, también necesitaba convertirse.

Frase para guardar en el corazón: «Me levantaré e iré a la casa de mi padre» (cf. Lc 15,18).

[[mas]]

Dato: el desierto prepara el Viernes Santo, cuando la Iglesia ayuna y guarda silencio ante la cruz. Cada rato de silencio de hoy entrena el corazón.

En grupo: lean Lucas 15,11-32 repartiendo personajes y piensen en silencio con cuál se identifican hoy.$t$,
  "prayer" = $t$Padre, muchas veces me fui lejos de casa
buscando ser feliz sin ti.
Hoy me doy la vuelta.
No tengo un discurso perfecto,
pero sé que me esperas desde lejos.
Llévame al desierto y háblame al corazón.
Y cuando otro vuelva, que no me quede afuera enojado:
dame tu alegría para hacer fiesta. Amén.$t$,
  "purpose" = $t$Da hoy un paso de vuelta: pide perdón a alguien que heriste, y busca a alguien que se alejó (de tu grupo JMV, de tu curso o de tu familia) para decirle, con un mensaje o una visita, que lo extrañan y que lo esperan.$t$,
  "source" = $t$Oseas 2,16-17 · Lucas 15,11-32$t$,
  "journalPrompt" = $t$¿En qué parte de tu vida vas en dirección contraria? Si hoy te dieras la vuelta, ¿qué crees que haría el Padre al verte llegar?$t$,
  "teaser" = $t$Mañana conocerás a un profeta tan cansado que quería rendirse… y al pan que le dio fuerzas para caminar cuarenta días.$t$,
  "questions" = $q$[{"id":"d07q1","type":"truefalse","prompt":"Según el profeta Oseas, Dios lleva a su pueblo al desierto para castigarlo y alejarse de él.","options":["Verdadero","Falso"],"correctIndex":1,"explanation":"Es al revés: Dios lo lleva al desierto para «hablarle al corazón» (Os 2,16). El desierto es una cita de amor."},{"id":"d07q2","prompt":"En la parábola de Lucas 15, ¿qué hizo el padre al ver a su hijo a lo lejos?","options":["Esperó a que le pidiera perdón de rodillas","Lo mandó a trabajar con los jornaleros","Se conmovió, corrió, lo abrazó y lo besó","Cerró la puerta de la casa"],"correctIndex":2,"explanation":"El padre sale al encuentro antes de escuchar el discurso del hijo. Así es la misericordia de Dios."},{"id":"d07q3","type":"fill","prompt":"La palabra griega metanoia, que traducimos por conversión, significa cambiar de ___","options":["mente","ciudad","ropa"],"correctIndex":0,"explanation":"Convertirse es cambiar por dentro la manera de pensar y de vivir, y girar hacia Dios."},{"id":"d07q4","prompt":"¿Qué personaje de la parábola se queda afuera, enojado por la fiesta?","options":["El hijo mayor","El padre","Un criado","El dueño de los cerdos"],"correctIndex":0,"explanation":"El hermano mayor también necesitaba convertirse: a veces nos cuesta alegrarnos de la misericordia de Dios con otros."}]$q$::jsonb,
  "updatedAt" = now()
WHERE "id" = 'c0a5e5a0-2027-4000-8000-000000000107';

-- Día 8
UPDATE "fiesta_days" SET
  "dialogue" = $d$Mati: Vale, hoy no puedo más. Deberes, la casa, el grupo… me quiero tirar a dormir 😩
Vale: Ayer preguntaste qué pasa si te cansas. ¿Te tocó hoy?
Mati: Justo. Y leí de Elías: huyó al desierto, se tiró bajo un arbusto y dijo «¡basta!»
Vale: ¿Un profeta diciendo eso? Pensé que eran súper fuertes.
Mati: También se cansaban. Y lo lindo: Dios no lo regañó. Le mandó un ángel.
Mati: «Levántate y come, porque el camino es demasiado largo para ti».
Quiz: ¿Qué le dijo el ángel a Elías? | Vuelve a casa | *Levántate y come | Ayuna más
Vale: ¿Y qué comió?
Mati: Pan cocido sobre piedras y agua. Con eso caminó 40 días hasta el monte Horeb.
Mati: Cuarta pista del 40: es un camino que no se hace solo con tus fuerzas.
Mati: Para nosotros ese pan es la Eucaristía: el Pan del camino de tu mochila 🍞
Quiz: ¿Cómo se manifestó Dios a Elías? | En el fuego | *En una brisa suave | En un terremoto
Vale: Oye… y si algún día el cansancio es muy hondo, hay que hablarlo con alguien, ¿no?
Mati: Siempre. Pedir ayuda también es levantarse. Y hoy tú puedes ser ángel de alguien.
Vale: Mañana me toca a mí: Isaías y el ayuno que sí le gusta a Dios.$d$,
  "pillars" = $p$Escritura: 1 Re 19,1-13
Magisterio: Catecismo 1392: la comunión alimenta la vida de gracia como el pan al cuerpo
Tradición: Secuencia Lauda Sion (Santo Tomás de Aquino): el pan de los ángeles, alimento de caminantes$p$,
  "gesture" = NULL,
  "updatedAt" = now()
WHERE "id" = 'c0a5e5a0-2027-4000-8000-000000000108';

-- Día 9
UPDATE "fiesta_days" SET
  "dialogue" = $d$Vale: Mati, mira al señor de la esquina, vendiendo caramelos bajo el sol ☀️
Mati: Siempre está ahí. Ya ni lo veo, la verdad.
Vale: Eso le reclamaba Dios a su pueblo en Isaías: ayunaban, pero no veían al otro.
Mati: ¿Cómo así? ¿Ayunar no es bueno?
Vale: Sí, pero Dios dice cuál ayuno le gusta: compartir tu pan con el hambriento.
Vale: Romper cadenas injustas, abrir la casa al pobre, vestir al que no tiene.
Quiz: ¿Qué ayuno quiere Dios según Isaías 58? | No comer una semana | *Compartir el pan | Rezar en voz alta
Mati: Entonces si no como carne pero trato mal a mi ñaño… ¿no vale?
Vale: El ayuno no es un récord. Es hacer espacio: dentro para Dios, fuera para otros.
Vale: Lo que me ahorro al renunciar a algo se vuelve limosna, tiempo o ayuda.
Mati: Como decía San Vicente: «Los pobres son nuestros amos y señores».
Quiz: ¿Cómo llamaba San Vicente a los pobres? | Beneficiarios | *Nuestros amos y señores | Casos
Vale: El Viernes Santo ayunaremos de verdad. Hoy entrenamos el corazón.
Mati: Vamos a comprarle un caramelo y a preguntarle su nombre. Sin fotos 😉
Vale: Eso. Mañana es viernes: en el Vía Crucis, Jesús se encuentra con su Madre.$d$,
  "pillars" = $p$Escritura: Is 58,6-9
Magisterio: Catecismo 2447: las obras de misericordia, corporales y espirituales
Tradición: San Vicente de Paúl: «Los pobres son nuestros amos y señores»$p$,
  "gesture" = NULL,
  "updatedAt" = now()
WHERE "id" = 'c0a5e5a0-2027-4000-8000-000000000109';

-- Día 10
UPDATE "fiesta_days" SET
  "dialogue" = $d$Mati: Segundo viernes, Vale. Guardemos el celular y sigamos el Vía Crucis 🙏
Vale: Lo dejamos en la primera caída, cuando Jesús se levanta.
Mati: Cuarta: Jesús encuentra a su Madre. María no le quita la cruz… pero se queda.
Vale: A veces no puedo arreglarle la vida a una amiga. Pero sí puedo quedarme.
Mati: Eso. Quinta: Simón de Cirene. Venía del campo y lo obligaron a cargar la cruz.
Vale: ¿Obligado? No suena muy heroico.
Mati: No era su plan. Pero ayudó al Hijo de Dios. Así es ser Cirineo hoy.
Quiz: ¿De dónde venía Simón de Cirene? | Del Templo | *Del campo | Del mar
Mati: Sexta: la Verónica limpia el rostro de Jesús, entre burlas y soldados.
Vale: ¿Eso está en los Evangelios?
Mati: No, nos llega por la tradición de la Iglesia. Nos enseña que la caridad se atreve.
Quiz: ¿Qué estación es el encuentro con María? | Primera | *Cuarta | Sexta
Vale: Y hoy abstinencia de carne, ¿no?
Mati: Sí, desde los 14. Y sé Cirineo de alguien: carga algo que le pesa a otro.
Vale: Mañana junto todas las pistas del 40. Ya parezco detective 🕵️
Mati: Dale. Y después… ¡a subir al Monte!$d$,
  "pillars" = $p$Escritura: Lc 23,26-27
Magisterio: Catecismo 964: María, unida a su Hijo en la obra de la redención hasta la cruz
Tradición: Stabat Mater: «Estaba la Madre dolorosa junto a la cruz»; la Verónica, por la tradición$p$,
  "gesture" = NULL,
  "updatedAt" = now()
WHERE "id" = 'c0a5e5a0-2027-4000-8000-000000000110';

-- Día 11
UPDATE "fiesta_days" SET
  "dialogue" = $d$Vale: Mati, saqué mi cuaderno: todas las pistas del 40 en una hoja 🗺️
Mati: A ver, detective. Empieza.
Vale: Diluvio: 40 días de lluvia y la tierra empieza de nuevo.
Vale: Moisés: 40 días en el Sinaí con Dios. Israel: 40 años en el desierto.
Vale: Elías: 40 días hasta el Horeb. Nínive: 40 días para convertirse.
Vale: Y Jesús: 40 días en el desierto, venciendo al tentador.
Mati: ¿Y qué tienen en común? Porque yo solo veo un número repetido.
Vale: Todos son un tiempo completo para cambiar. Y nunca terminan en la nada.
Quiz: ¿En qué terminan los 40 de la Biblia? | En castigo | *En algo nuevo | En nada
Mati: ¿Y hay algún 40 alegre? Todos suenan a prueba.
Vale: ¡Sí! Jesús resucitado se apareció durante 40 días antes de subir al cielo.
Vale: Y la Pascua dura 50 días, hasta Pentecostés. El desierto lleva a la vida 🌱
Quiz: ¿Qué 40 viene después de la Resurrección? | Nínive | *Las apariciones de Jesús | El diluvio
Mati: Oye, ¿la Cuaresma dura exacto 40 días? Yo conté y no me sale 🤔
Vale: En la liturgia va hasta el Jueves Santo, antes de la Misa. Lo clave es el sentido.
Vale: Mañana subimos al Monte: Moisés y Elías, los de los 40, aparecen junto a Jesús ✨$d$,
  "pillars" = $p$Escritura: Hch 1,3 · Gn 7,12 · Mt 4,2
Magisterio: Normas universales del año litúrgico 27-28: la Cuaresma prepara la celebración de la Pascua
Tradición: «Quadragesima», nombre latino de la Cuaresma, significa «cuadragésimo (día)»$p$,
  "gesture" = NULL,
  "teaser" = $t$Mañana subes al Monte: Moisés y Elías, los de los cuarenta días, aparecerán junto a Jesús, y sus vestidos brillarán con una blancura que nadie en la tierra podría lograr.$t$,
  "updatedAt" = now()
WHERE "id" = 'c0a5e5a0-2027-4000-8000-000000000111';

-- Cuaresma 2027 · Parte 2: días 12 a 25 (zonas Monte y Pozo)
-- ★ Reescritos enteros: 12 (Oasis, Mc 9,2-10) y 19 (Oasis, Jn 2,13-25).
-- Resto: dialogue, pillars y gesture; se corrigen teasers (13, 17, 18, 25) y una frase del theme del día 20
-- que anunciaban la samaritana, el ciego o las «Tablas de la Ley», que ya no están en el plan.

-- Día 12 ★ (Oasis 2 · Monte)
UPDATE "fiesta_days" SET
  "dialogue" = $d$Mati: ¡Vale, mira! Ya se ve la cima del Monte 🏔️ Dejamos atrás el desierto.
Vale: Me arden las piernas. ¿Por qué Jesús siempre sube a los cerros?
Mati: Hoy en Misa leen Marcos 9: sube con Pedro, Santiago y Juan a un monte alto.
Mati: Y se transfigura: su ropa se vuelve de un blanco que deslumbra ✨
Vale: ¿Y Moisés y Elías? Salían ayer en el mapa del 40.
Mati: ¡Esos! Conversan con Él: la Ley y los profetas apuntan a Jesús.
Quiz: ¿Qué dijo el Padre en la nube? | «Quédense aquí» | *«Escúchenlo» | «Hagan tiendas»
Vale: Pedro quería hacer tres tiendas y quedarse. Yo también, qué vista 😅
Mati: Pero al bajar, Jesús les pide no contar nada hasta que Él resucite.
Vale: O sea, les mostró la gloria antes de la cruz, para que no se rindan después.
Mati: Exacto. Y la primera lectura: Abraham sube al monte con Isaac y la leña.
Vale: Qué fuerte. ¿Dios quería que Isaac muriera?
Mati: No, Dios detiene su mano. Pero Él sí entregó a su Hijo por nosotros (Rm 8,32).
Quiz: ¿Hasta cuándo callar lo del monte? | Pentecostés | *Su resurrección | Volver a casa
Mati: Te llevas el Rollo de la Palabra 📜: en Ramos y Viernes Santo se lee la Pasión.
Vale: Y la voy a escuchar sabiendo el final: Pascua. Mañana quiero saber de Pedro.$d$,
  "pillars" = $p$Escritura: Mc 9,2-10 · Gn 22,1-2.9-13.15-18 · Rm 8,31-34
Magisterio: Catecismo 554-556 (la Transfiguración, anticipo de la gloria) y 2572 (la fe de Abraham)
Tradición: San León Magno: en el monte Jesús quitó del corazón de los suyos el escándalo de la cruz$p$,
  "gesture" = NULL,
  "title" = $t$Escúchenlo: la luz antes de la cruz$t$,
  "theme" = $t$¿Has subido a un cerro de madrugada? Pero cuando sale el sol, entiendes por qué valió la pena. Hoy Jesús te invita a subir con Él.

Bienvenido al Monte, tu segundo Oasis. Lee Marcos 9,2-10.

Lo que pasó en el monte

Jesús lleva aparte a Pedro, Santiago y Juan a un monte alto y se transfigura: su ropa se vuelve de un blanco deslumbrante. Aparecen Elías y Moisés conversando con Él: los profetas y la Ley señalan a Jesús. Una nube los cubre y se oye la voz del Padre: «Este es mi Hijo amado; escúchenlo». De pronto ya no ven a nadie más que a Jesús solo.

Por qué justo ahora

Al bajar, Jesús les pide no contar nada hasta que el Hijo del hombre resucite de entre los muertos. Muestra su gloria antes de la cruz, para sostener su esperanza en el Calvario.

Abraham e Isaac

En la primera lectura, Abraham sube al monte con su hijo, y Dios detiene su mano: no quiere la muerte del muchacho. Pero el Padre no se reservó a su propio Hijo: lo entregó por nosotros (Rm 8,32).

Tu objeto: el Rollo de la Palabra

El Padre pide una sola cosa: escuchar. En Ramos y el Viernes Santo se proclama la Pasión entera: escúchala con el corazón, sabiendo que termina en la Resurrección.

Frase para guardar en el corazón: «Este es mi Hijo amado; escúchenlo» (Mc 9,7).

[[mas]]

Dato: la tradición ubica la Transfiguración en el monte Tabor.

En grupo: compartan un «momento Tabor», cuando sintieron a Dios muy cerca.$t$,
  "prayer" = $t$Jesús, que te transfiguraste en el monte,
súbeme contigo, aunque me cueste el camino.
Muéstrame tu luz antes de la cruz
para que no pierda la esperanza.
Padre, enséñame a escuchar a tu Hijo amado
por encima de todas las voces que me rodean.
Dame la fe de Abraham, que confió en ti en la subida,
y que al bajar no vea a nadie más que a Jesús. Amén.$t$,
  "purpose" = $t$Escucha hoy a Jesús: lee despacio Marcos 9,2-10 y anota una frase. Luego escucha de verdad, sin celular, a alguien que está pasando por un momento oscuro, y recuérdale que la cruz no es el final.$t$,
  "source" = $t$Génesis 22,1-2.9-13.15-18 · Romanos 8,31-34 · Marcos 9,2-10$t$,
  "journalPrompt" = $t$¿Cuál ha sido tu «momento Tabor», un momento en que sentiste a Dios muy cerca? ¿Qué voces escuchas más que la de Jesús en tu día a día?$t$,
  "teaser" = $t$Mañana conocerás mejor a Pedro, el de las tres tiendas: un pescador impulsivo al que Jesús le confió las llaves de su Iglesia.$t$,
  "questions" = $q$[{"id":"d12q1","prompt":"¿Qué les pidió Jesús a los tres discípulos al bajar del monte?","options":["Que lo contaran enseguida a todos","Que no contaran nada hasta que Él resucitara","Que construyeran tres tiendas","Que se quedaran a vivir en el monte"],"correctIndex":1,"explanation":"Así lo cuenta Marcos 9,9. La Transfiguración solo se entiende del todo a la luz de la Pascua."},{"id":"d12q2","type":"fill","prompt":"La voz del Padre dijo: «Este es mi Hijo amado; ___»","options":["síganlo","escúchenlo","adórenlo"],"correctIndex":1,"explanation":"La única orden del Padre en el monte es escuchar a Jesús (Mc 9,7). Ese es el camino de todo discípulo."},{"id":"d12q3","type":"truefalse","prompt":"En la primera lectura, Dios detiene la mano de Abraham y no permite que Isaac muera.","options":["Verdadero","Falso"],"correctIndex":0,"explanation":"Dios no quiere la muerte del muchacho. En cambio, Él no se reservó a su propio Hijo, sino que lo entregó por nosotros (Rm 8,32)."},{"id":"d12q4","prompt":"¿Quiénes aparecieron conversando con Jesús en el monte?","options":["Elías y Moisés","Abraham e Isaac","David y Salomón","Juan Bautista y Zacarías"],"correctIndex":0,"explanation":"Moisés (la Ley) y Elías (los profetas) aparecen junto a Jesús: todo el Antiguo Testamento lo señala a Él."}]$q$::jsonb,
  "pieceName" = $t$Rollo de la Palabra$t$,
  "pieceIcon" = '📜',
  "photoChallenge" = $t$Desde un lugar alto y seguro (un mirador, una terraza, una ventana con vista), toma una foto del paisaje junto a un papel escrito a mano que diga «Escúchenlo». Sin rostros: que hable la luz.$t$,
  "updatedAt" = now()
WHERE "id" = 'c0a5e5a0-2027-4000-8000-000000000112';

-- Día 13
UPDATE "fiesta_days" SET
  "dialogue" = $d$Vale: Hoy, 22 de febrero, la Iglesia celebra la Cátedra de San Pedro 🪑
Mati: ¿Cátedra? ¿Como la mesa de la profe de Lengua?
Vale: Casi: cátedra es silla, la sede desde donde el obispo enseña y guía.
Vale: Celebramos la misión que Jesús le dio a Pedro y que hoy sigue en el Papa.
Mati: Pedro me cae bien. Habla sin pensar, como con lo de las tres tiendas 😅
Vale: Jesús le preguntó: «¿Quién dicen que soy yo?». Y Pedro: «Tú eres el Mesías».
Vale: Y Jesús: «Tú eres Pedro, y sobre esta piedra edificaré mi Iglesia».
Quiz: ¿Qué significa «cátedra»? | Corona | *Silla o sede para enseñar | Llave
Mati: Pero después lo negó tres veces, ¿no? Eso no es muy de roca.
Vale: Sí, y lloró amargamente. Lo escucharás en la Pasión del Domingo de Ramos.
Vale: Pero Jesús resucitado le preguntó tres veces «¿me amas?» y le confió sus ovejas.
Mati: Entonces mis caídas no cancelan mi llamado... eso me sirve, en serio.
Quiz: ¿Cuántas veces negó Pedro a Jesús? | Una | Siete | *Tres
Vale: Hoy recemos por el Papa: un Padrenuestro, un Avemaría y un Gloria 🙏
Mati: Y me respondo yo: ¿quién es Jesús para mí? Sin frases aprendidas.
Vale: Mañana subimos al Sinaí: diez palabras que son un mapa de libertad.$d$,
  "pillars" = $p$Escritura: Mt 16,13-19 · Lc 22,31-32.54-62 · Jn 21,15-17
Magisterio: Catecismo 552-553 (Pedro, la roca y las llaves) y 881
Tradición: San Ambrosio: «Donde está Pedro, allí está la Iglesia»$p$,
  "gesture" = NULL,
  "teaser" = $t$Mañana subimos al Sinaí: diez palabras que, aunque no lo parezca, son un mapa hacia la libertad.$t$,
  "updatedAt" = now()
WHERE "id" = 'c0a5e5a0-2027-4000-8000-000000000113';

-- Día 14
UPDATE "fiesta_days" SET
  "dialogue" = $d$Mati: Vale, imagina llegar a Guayaquil sin GPS ni señales. ¿Libertad total? 🗺️
Vale: No, a los diez minutos estoy perdida y llorando en una esquina 😂
Mati: Así son los mandamientos: no son jaula, son señales para no perderte.
Vale: Igual suenan a lista de prohibiciones...
Mati: Mira cómo empieza Éxodo 20: «Yo soy el Señor, que te saqué de la esclavitud».
Mati: Primero Dios libera. Después da diez palabras para no volver a ser esclavo.
Quiz: ¿Con qué empieza el Decálogo? | Un castigo | *Dios que libera | Un sacrificio
Vale: ¿Y cuáles cuestan más a nuestra edad?
Mati: El octavo, por ejemplo: no mentir. Eso incluye reenviar chismes en el chat.
Vale: Uy. Y el tercero, santificar las fiestas, no es ir a Misa por ir.
Mati: Jesús los resume en dos: amar a Dios y amar al prójimo como a uno mismo.
Quiz: ¿En cuántos mandamientos los resume Jesús? | Siete | *Dos | Cinco
Vale: Tres miran a Dios y siete a los demás, ¿cierto?
Mati: Cierto. Y en Cuaresma son un espejo para preparar la confesión en el Pozo 🪞
Vale: Esta noche los repaso uno por uno. Sin hundirme, con confianza.
Mati: Mañana: el Padre en el monte dio una sola orden, escuchar. ¿Sabes hacerlo? 👂$d$,
  "pillars" = $p$Escritura: Éx 20,1-17 · Mt 22,36-40
Magisterio: Catecismo 2057 (el Decálogo se entiende desde la liberación del Éxodo)
Tradición: San Agustín: «Ama y haz lo que quieras» (Comentario a la primera carta de Juan)$p$,
  "gesture" = NULL,
  "updatedAt" = now()
WHERE "id" = 'c0a5e5a0-2027-4000-8000-000000000114';

-- Día 15 (gesto: escuchar)
UPDATE "fiesta_days" SET
  "dialogue" = $d$Mati: Vale, ¿qué dijiste? Tenía los audífonos puestos 🎧
Vale: Justo de eso es hoy: escuchar. La única orden del Padre en el monte.
Vale: En la Biblia escuchar no es solo oír: es dejar que la Palabra te cambie.
Mati: Yo escucho, pero mientras respondo stickers... ¿eso cuenta? 😅
Vale: Mmm, no mucho. Mira al joven Samuel: de noche oía que lo llamaban.
Vale: Corrió tres veces donde Elí, hasta que Elí entendió que era Dios.
Quiz: Samuel dijo: «Habla, Señor, que tu siervo…» | calla | *escucha | obedece
Mati: O sea, a veces alguien te ayuda a reconocer la voz de Dios.
Vale: Sí: un asesor, un sacerdote, un amigo de fe. Por eso caminamos juntos.
Vale: Y Santiago dice: rápido para escuchar, lento para hablar y para enojarse.
Quiz: Según Santiago, sé rápido para... | hablar | *escuchar | enojarte
Mati: Para un vicentino escuchar ya es caridad, ¿no? Antes de ayudar, oír.
Vale: Eso. Y en Semana Santa escucharemos la Pasión entera: hay que entrenar el oído.
Mati: Listo, guardo los audífonos. Te escucho tres minutos sin celular ⏱️
Vale: Mañana bajamos del monte: abajo alguien necesita ayuda urgente.$d$,
  "pillars" = $p$Escritura: 1 Sam 3,1-10 · Mc 9,7 · Sant 1,19
Magisterio: Dei Verbum 25; Catecismo 133 («desconocer la Escritura es desconocer a Cristo»)
Tradición: San Benito abre su Regla con «Escucha, hijo, los preceptos del maestro»$p$,
  "gesture" = 'escuchar',
  "updatedAt" = now()
WHERE "id" = 'c0a5e5a0-2027-4000-8000-000000000115';

-- Día 16
UPDATE "fiesta_days" SET
  "dialogue" = $d$Vale: Qué pena bajar del monte. Arriba estaba todo tan tranquilo ⛰️
Mati: Como después de un campamento, ¿no? Nadie quiere volver a la rutina.
Mati: Pero al bajar, a Jesús lo espera un papá desesperado con su hijo enfermo.
Vale: ¿Y los discípulos no habían podido ayudarlo?
Mati: No. Jesús lo sana. La luz del monte es para alumbrar el camino de abajo.
Quiz: ¿Quién esperaba a Jesús abajo? | Moisés | *Un padre con su hijo enfermo | Pilato
Vale: Mira, en la esquina está don Luis, el que vende caramelos bajo el sol ☀️
Mati: Pasamos todos los días sin saludarlo... hoy nos detenemos, ¿ya?
Vale: Ya. Y no solo una moneda: preguntarle su nombre y cómo está.
Mati: Como Federico Ozanam: a los 20 años, en París, empezó con amigos una Conferencia.
Mati: Para visitar a los pobres en sus casas. Así nació la Sociedad de San Vicente.
Quiz: «La fe sin ___ está muerta» (Sant 2,17) | oración | *obras | alegría
Mati: San Vicente decía: amar a Dios con el sudor de nuestra frente 💪
Mati: El Jueves Santo Jesús se arrodilla a lavar pies. Esto es el ensayo.
Vale: Mañana es viernes de Vía Crucis: Jesús cae por segunda vez.$d$,
  "pillars" = $p$Escritura: Mt 17,14-18 · Sant 2,14-17
Magisterio: Catecismo 2447 (las obras de misericordia corporales y espirituales)
Tradición: Beato Federico Ozanam y la primera Conferencia de Caridad (París, 1833)$p$,
  "gesture" = NULL,
  "updatedAt" = now()
WHERE "id" = 'c0a5e5a0-2027-4000-8000-000000000116';

-- Día 17 (Vía Crucis 7-8)
UPDATE "fiesta_days" SET
  "dialogue" = $d$Vale: Viernes de Vía Crucis. Hoy tocan la séptima y la octava estación ✝️
Mati: Te cuento algo... volví a caer en lo mismo. Otra vez. Ya me da vergüenza.
Vale: Entonces esta estación es para ti: Jesús cae por segunda vez.
Vale: La segunda duele más, porque parece que no avanzas. Pero se levanta.
Quiz: ¿En qué estaciones cae Jesús? | 1, 5 y 10 | *3, 7 y 9 | 2, 4 y 6
Mati: ¿Y no se cansa de levantarme a mí?
Vale: Su misericordia no tiene límite de intentos. El que se cansa eres tú 💛
Vale: Octava: unas mujeres lloran al verlo, y Él, agotado, se detiene a hablarles.
Mati: ¿Qué les dice?
Vale: «No lloren por mí; lloren por ustedes y por sus hijos» (Lc 23,28).
Quiz: ¿Qué quería Jesús de las mujeres? | Lástima | *Conversión | Que lo defendieran
Mati: O sea, no quiere solo pena: quiere que cambiemos.
Vale: Y mira: cuando más sufría, seguía pensando en los demás.
Mati: Hoy abstinencia de carne y ayuno de críticas. Nada de chismes en el chat.
Vale: Y ofrece tu caída a Jesús: en el Pozo vas a poder confesarla 🙌
Mati: Mañana es sábado, el día de María. Quiero saber de la medalla.$d$,
  "pillars" = $p$Escritura: Lc 23,27-31 · Prov 24,16
Magisterio: Catecismo 1674 (el vía crucis, expresión de la piedad popular)
Tradición: San Leonardo de Porto Maurizio, franciscano, difundió el Vía Crucis en el siglo XVIII$p$,
  "gesture" = NULL,
  "teaser" = $t$Mañana, sábado, miraremos a María y a la medalla que ella misma mostró a una joven en París. Después, el Pozo nos espera.$t$,
  "updatedAt" = now()
WHERE "id" = 'c0a5e5a0-2027-4000-8000-000000000117';

-- Día 18
UPDATE "fiesta_days" SET
  "dialogue" = $d$Vale: Mati, ¿desde cuándo llevas esa medalla?
Mati: Me la regaló mi abuelita en la confirmación. Es la Medalla Milagrosa 🏅
Mati: En 1830, en París, la Virgen se apareció a una novicia: Catalina Labouré.
Vale: ¿Novicia de qué comunidad?
Mati: De las Hijas de la Caridad, las de San Vicente y Santa Luisa. ¡Familia nuestra!
Quiz: ¿A quién mostró María la medalla? | Bernardita | *Catalina Labouré | Luisa
Mati: Adelante, María con rayos de luz: las gracias que da a quien las pide.
Vale: ¿Y atrás?
Mati: Una M con la cruz, doce estrellas y dos corazones: el de Jesús y el de María.
Vale: ¿El de María con una espada? Eso tiene que ver con la cruz, ¿no?
Mati: Sí: ella estuvo al pie de la cruz. La veremos ahí el Viernes Santo.
Vale: Pero no es un amuleto de suerte, ¿cierto?
Mati: Para nada. Es un resumen del Evangelio para llevar con fe y rezar.
Quiz: «Oh María sin pecado ___…» | bendita | *concebida | coronada
Vale: Hoy rezo la jaculatoria tres veces, por mí y por alguien que lo necesita.
Mati: Mañana, Oasis del Pozo: Jesús entra al Templo con un látigo. Se viene fuerte 💧$d$,
  "pillars" = $p$Escritura: Lc 2,19 · Jn 19,25-27
Magisterio: Catecismo 964 (María, unida a su Hijo hasta la cruz) y 491 (la Inmaculada)
Tradición: Santa Catalina Labouré, capilla de la calle del Bac, París, 1830$p$,
  "gesture" = NULL,
  "teaser" = $t$Mañana, en tu tercer Oasis, Jesús entra al Templo, vuelca las mesas y anuncia: «Destruyan este templo y en tres días lo levantaré».$t$,
  "updatedAt" = now()
WHERE "id" = 'c0a5e5a0-2027-4000-8000-000000000118';

-- Día 19 ★ (Oasis 3 · Pozo)
UPDATE "fiesta_days" SET
  "dialogue" = $d$Vale: Bienvenido al Pozo, Mati. Tercer Oasis 💧 Hoy toca Juan 2.
Mati: Pensé que en el pozo íbamos a hablar de agua, no de templos.
Vale: Espera. Cerca de la Pascua, Jesús encuentra el Templo lleno de negocio.
Vale: Hace un látigo de cordeles y vuelca las mesas de los cambistas.
Mati: ¿Jesús enojado? No me lo imaginaba así.
Vale: Es celo de amor: «No hagan de la casa de mi Padre un mercado».
Quiz: ¿Qué encontró Jesús en el Templo? | Un coro | *Vendedores y cambistas | Soldados
Vale: Le piden una señal y dice: «Destruyan este templo y en tres días lo levantaré».
Mati: Tres días... ¡eso es la Pascua!
Vale: Sí: hablaba de su cuerpo. Al resucitar, los discípulos se acordaron y creyeron.
Vale: Y el agua: por el bautismo eres templo del Espíritu. ¿Qué mesas hay que volcar?
Mati: Uff, unas cuantas... ¿la confesión sería como limpiar el templo?
Vale: Exacto. Esta semana en el Pozo: confesarnos antes de Semana Santa 🙏
Quiz: En la Vigilia renovamos... | el ayuno | *las promesas del bautismo | la medalla
Vale: Te llevas el Agua bendita: en la Vigilia dirás «Sí, renuncio» y «Sí, creo».
Mati: Mañana, Naamán: un general que no quería bañarse en un río común.$d$,
  "pillars" = $p$Escritura: Jn 2,13-25 · Éx 20,1-17 · 1 Co 3,16
Magisterio: Catecismo 586 (Jesús, verdadero templo) y 1254 (renovar las promesas del bautismo)
Tradición: Santiguarse con agua bendita al entrar al templo, memoria del propio bautismo$p$,
  "gesture" = NULL,
  "title" = $t$Destruyan este templo: el corazón limpio$t$,
  "theme" = $t$Imagina tu parroquia llena de puestos: venden animales, cambian monedas, gritan precios. Así encontró Jesús el Templo de Jerusalén cerca de la Pascua. Hizo un látigo de cordeles y volcó las mesas.

Bienvenido al Pozo, tu tercer Oasis. Lee con calma Juan 2,13-25.

Lo que Jesús defendió

«No hagan de la casa de mi Padre un mercado». No es rabia: es el celo de quien ama. El lugar del encuentro con Dios se había llenado de negocio.

Un anuncio de Pascua

Le piden una señal y responde: «Destruyan este templo y en tres días lo levantaré». Hablaba del templo de su cuerpo. Cuando resucitó, sus discípulos se acordaron y creyeron. Es un anuncio de la Pascua.

El templo eres tú

Por el bautismo eres templo del Espíritu Santo (1 Co 3,16). ¿Qué mesas ocupan el lugar de Dios dentro de ti? Esta semana el Pozo te lleva a limpiar ese templo en la confesión, antes de la Semana Santa.

Tu objeto: el Agua bendita

Al entrar a la iglesia nos santiguamos con agua bendita para recordar el bautismo. En la Vigilia Pascual renovarás tus promesas bautismales: «¿Renuncian al pecado?», «Sí, renuncio»; «¿Creen?», «Sí, creo». Llega con el templo limpio.

Frase para guardar en el corazón: «Destruyan este templo y en tres días lo levantaré» (Jn 2,19).

[[mas]]

Dato: en las parroquias con adultos que serán bautizados en la Vigilia, hoy puede leerse el Evangelio de la samaritana (ciclo A) para el primer escrutinio.

En grupo: busquen juntos el horario de confesiones antes de Semana Santa.$t$,
  "prayer" = $t$Jesús, que ardes de celo por la casa de tu Padre,
entra en el templo de mi corazón.
Vuelca las mesas de lo que ocupa tu lugar:
el orgullo, la prisa, lo que hago solo por aprobación.
Lávame con el agua de mi bautismo
y llévame a la confesión antes de tu Pascua.
Que en la Vigilia diga con todo el corazón:
«Sí, renuncio. Sí, creo». Amén.$t$,
  "purpose" = $t$Limpia el templo: averigua y anota el horario de confesiones de tu parroquia antes de Semana Santa, y ayuda a limpiar un espacio de tu parroquia o la casa de un vecino mayor que no puede hacerlo solo.$t$,
  "source" = $t$Éxodo 20,1-17 · 1 Corintios 1,22-25 · Juan 2,13-25$t$,
  "journalPrompt" = $t$Si tu corazón es un templo, ¿qué «mesas» ocupan hoy el lugar de Dios? ¿Qué día vas a confesarte antes de la Semana Santa?$t$,
  "teaser" = $t$Mañana, un general famoso se enoja porque Dios quiere sanarlo con algo demasiado sencillo: bañarse en un río.$t$,
  "questions" = $q$[{"id":"d19q1","type":"fill","prompt":"Jesús dijo: «Destruyan este templo y en ___ días lo levantaré»","options":["tres","siete","cuarenta"],"correctIndex":0,"explanation":"Es un anuncio de la Pascua: Jesús muere y al tercer día resucita (Jn 2,19-22)."},{"id":"d19q2","prompt":"¿De qué templo hablaba Jesús?","options":["Del Templo de Jerusalén","Del templo de su cuerpo","De una sinagoga de Galilea","De una iglesia que se iba a construir"],"correctIndex":1,"explanation":"Juan lo aclara: hablaba del templo de su cuerpo. Sus discípulos lo entendieron cuando resucitó (Jn 2,21-22)."},{"id":"d19q3","type":"truefalse","prompt":"En la Vigilia Pascual renovamos las promesas de nuestro bautismo.","options":["Verdadero","Falso"],"correctIndex":0,"explanation":"Renunciamos al pecado y profesamos la fe, y somos rociados con agua bendita. Por eso conviene llegar confesados."},{"id":"d19q4","prompt":"¿Por qué nos santiguamos con agua bendita al entrar a la iglesia?","options":["Para traer buena suerte","Para recordar nuestro bautismo","Porque perdona los pecados graves","Solo por costumbre, sin sentido"],"correctIndex":1,"explanation":"El agua bendita es un sacramental que nos recuerda el bautismo. Los pecados graves se perdonan en la confesión."}]$q$::jsonb,
  "pieceName" = $t$Agua bendita$t$,
  "pieceIcon" = '💧',
  "photoChallenge" = $t$Toma una foto de la pila de agua bendita a la entrada de tu parroquia (o de un frasquito de agua bendita en casa) junto a un papel escrito a mano que diga «Sí, renuncio. Sí, creo». Sin rostros.$t$,
  "updatedAt" = now()
WHERE "id" = 'c0a5e5a0-2027-4000-8000-000000000119';

-- Día 20 (se corrige la frase inicial del theme, que recordaba a la samaritana)
UPDATE "fiesta_days" SET
  "dialogue" = $d$Vale: Ayer al llegar a casa me santigüé con agua bendita. Nunca me había fijado 💧
Mati: Hoy seguimos con agua: Naamán, un general famoso... y enfermo de lepra.
Vale: ¿Y qué le pidió el profeta? ¿Algo épico?
Mati: Eliseo le mandó a decir: báñate siete veces en el río Jordán. Y ya.
Vale: ¿Solo eso? Yo también me habría ofendido 😅
Mati: ¡Se enojó! Esperaba algo espectacular. Sus criados lo convencieron.
Quiz: ¿Cuántas veces se bañó Naamán en el Jordán? | Tres | *Siete | Cuarenta
Mati: Se bañó y su piel quedó limpia como la de un niño (2 Re 5,14).
Vale: O sea, lo que lo frenaba no era Dios, era su orgullo.
Mati: Dios sana con cosas sencillas: agua, pan, aceite, unas palabras. Los sacramentos.
Vale: Como la confesión... yo no me confieso hace dos años. Me da vergüenza.
Mati: Ese es tu Jordán, Vale. Sencillo, pero cuesta por orgullo.
Quiz: ¿Qué frenó a Naamán al principio? | La distancia | *El orgullo | La pobreza
Mati: Si vas antes de Semana Santa, llegas a la Vigilia como hija renovada.
Vale: Lo voy a pensar en serio. Hoy, 10 minutos sin celular con el Salmo 42.
Mati: Mañana Pedro pregunta cuántas veces hay que perdonar. Prepárate 👀$d$,
  "pillars" = $p$Escritura: 2 Re 5,1-15 · Sal 42,2-3 · Lc 4,27
Magisterio: Catecismo 1131 (los sacramentos, signos eficaces de la gracia)
Tradición: San Ambrosio explicaba a los recién bautizados el baño de Naamán (Sobre los misterios)$p$,
  "gesture" = NULL,
  "theme" = replace("theme",
    $o$Ayer, junto al pozo, Jesús le prometió a la samaritana un agua que quita la sed para siempre. Hoy seguimos en el Pozo y nos preguntamos: ¿cómo se bebe esa agua?$o$,
    $n$Ayer, en el Oasis, el agua bendita te recordó tu bautismo, y Jesús promete un agua viva que quita la sed para siempre (Jn 7,37-38). Hoy seguimos en el Pozo y nos preguntamos: ¿cómo se bebe esa agua?$n$),
  "updatedAt" = now()
WHERE "id" = 'c0a5e5a0-2027-4000-8000-000000000120';

-- Día 21
UPDATE "fiesta_days" SET
  "dialogue" = $d$Mati: No quiero hablar. Dani contó en el grupo lo que le dije en confianza 😤
Vale: Uy... eso duele. Justo hoy Pedro le pregunta a Jesús sobre eso.
Vale: «¿Cuántas veces tengo que perdonar? ¿Hasta siete?»
Mati: Siete ya es un montón, la verdad.
Vale: Jesús responde: «No siete, sino setenta veces siete». O sea, siempre.
Quiz: ¿Cuántas veces hay que perdonar? | Siete | *Setenta veces siete | Tres
Vale: Y cuenta de un servidor al que el rey le perdonó una deuda impagable...
Vale: ...y él mandó a la cárcel a un compañero que le debía poquito.
Mati: Ya entendí la indirecta 🙄 Pero no voy a hacer como si nada pasó.
Vale: No tienes que hacerlo. Perdonar no es olvidar ni aguantar abusos.
Vale: Es decidir no desearle el mal y entregarle a Dios la herida. Puede tomar tiempo.
Quiz: Perdonar es... | Olvidar todo | *No desearle el mal | Aguantar en silencio
Mati: En el Padrenuestro digo «como también nosotros perdonamos»... me pica eso.
Vale: Antes de confesarte en Semana Santa, da un paso: aunque sea rezar por Dani.
Mati: Quiero llegar a la Vigilia y renovar mi bautismo con el corazón libre. Lo intento.
Vale: Mañana: ¿miedo a confesarte? Desarmamos los miedos uno por uno.$d$,
  "pillars" = $p$Escritura: Mt 18,21-35
Magisterio: Catecismo 2840-2845 («perdona nuestras ofensas como también nosotros perdonamos»)
Tradición: San Juan Pablo II visitó en la cárcel al hombre que le disparó y lo perdonó (1983)$p$,
  "gesture" = NULL,
  "updatedAt" = now()
WHERE "id" = 'c0a5e5a0-2027-4000-8000-000000000121';

-- Día 22 (gesto: examen)
UPDATE "fiesta_days" SET
  "dialogue" = $d$Vale: Mati, lo pensé. Quiero confesarme... pero tengo miedo 😬
Mati: Normal. ¿Qué te da más miedo?
Vale: Que el padre piense mal de mí. Y que se me olvide algo.
Mati: El padre ha escuchado de todo, y él también se confiesa. No se escandaliza.
Mati: Y guarda secreto absoluto: el sigilo. Nunca puede contar nada 🤐
Quiz: ¿El padre puede contar lo que oye en confesión? | A tus papás | *Nunca | Si es grave
Mati: Si algo se te olvida sin querer, igual quedas perdonada.
Vale: ¿Y cómo se hace? Ya ni me acuerdo.
Mati: Cinco pasos: examen, dolor, propósito, decir los pecados y cumplir la penitencia.
Quiz: ¿Cuál es el primer paso? | La penitencia | *El examen de conciencia | La absolución
Vale: ¿Y quién inventó esto?
Mati: Jesús resucitado, el día de Pascua: «a quienes les perdonen...» (Jn 20,23).
Vale: Un regalo de Pascua, entonces. No un castigo.
Mati: Busca hoy el horario de confesiones antes de Semana Santa y anótalo 📅
Mati: Así en la Vigilia dices «Sí, renuncio» con el alma limpia. Empieza el examen.
Vale: Mañana quiero la linterna para revisar los rincones del corazón 🔦$d$,
  "pillars" = $p$Escritura: Jn 20,19-23
Magisterio: Catecismo 1450-1460 (los actos del penitente) y 1467 (el sigilo sacramental)
Tradición: San Vicente predicó en Folleville (1617) la confesión general: origen de la Misión$p$,
  "gesture" = 'examen',
  "updatedAt" = now()
WHERE "id" = 'c0a5e5a0-2027-4000-8000-000000000122';

-- Día 23
UPDATE "fiesta_days" SET
  "dialogue" = $d$Mati: Anoche hice el examen con la linterna del celular y un papelito 😅
Vale: ¡Eso es el examen de conciencia! Encender la luz para ver lo que hay.
Vale: No ante un juez frío: ante un Padre que ya lo sabe todo y te ama.
Mati: ¿Y cómo no me pierdo? Tengo el cuarto del alma bien desordenado.
Vale: Tres preguntas: con Dios, con los demás y conmigo mismo.
Vale: Con Dios: ¿le doy tiempo? ¿Voy a Misa el domingo? ¿Respeto su nombre?
Vale: Con los demás: ¿mentí, critiqué, humillé? ¿Ignoré a quien me necesitaba?
Quiz: Pecamos de pensamiento, palabra, obra y... | costumbre | *omisión | intención
Mati: ¿La omisión también cuenta?
Vale: Sí: el bien que no hice. El pobre que tenía al lado y no vi, también.
Mati: ¿Y cuándo es pecado grave?
Vale: Materia grave, sabiendo que lo es y con libre consentimiento. Si dudas, pregunta.
Quiz: Pecado grave: materia grave, saberlo y... | callarlo | *consentirlo | repetirlo
Mati: Listo. Esta tarde hay confesiones en la parroquia. Voy 🙏
Vale: ¡Te acompaño! Yo voy el sábado. Antes de Semana Santa, los dos limpios.
Vale: Mañana, Vía Crucis: Jesús cae por tercera vez y lo dejan sin nada.$d$,
  "pillars" = $p$Escritura: Sal 139,1-3.23-24
Magisterio: Catecismo 1454 (el examen a la luz de la Palabra) y 1857 (condiciones del pecado mortal)
Tradición: San Ignacio de Loyola enseñó el examen diario en sus Ejercicios Espirituales$p$,
  "gesture" = NULL,
  "updatedAt" = now()
WHERE "id" = 'c0a5e5a0-2027-4000-8000-000000000123';

-- Día 24 (Vía Crucis 9-10)
UPDATE "fiesta_days" SET
  "dialogue" = $d$Vale: ¿Y? ¿Cómo te fue ayer en la confesión?
Mati: Salí liviano, Vale. El padre me dijo: «Dios no se cansa de perdonar» 😌
Vale: Qué lindo. Hoy es viernes de Vía Crucis: novena y décima estación.
Mati: Novena: Jesús cae por tercera vez, casi en la cima. Y se levanta.
Mati: Cuando caigo en lo mismo, Él me espera en la confesión para levantarme.
Quiz: ¿Cuántas veces cae Jesús en el Vía Crucis? | Una | Dos | *Tres
Vale: ¿Y la décima?
Mati: Lo despojan de sus vestiduras y echan suertes sobre su túnica (Jn 19,24).
Vale: Queda expuesto, humillado... como la gente de la que se burlan en redes.
Mati: Y como los migrantes o los que viven en la calle. Jesús está con ellos.
Quiz: ¿Qué hicieron con la túnica? | La quemaron | *Echaron suertes | Se la dieron a María
Vale: Hoy aparto una chompa en buen estado para donarla 🧥
Mati: Y abstinencia de carne, que es viernes. La ofrezco por alguien que cayó.
Vale: Mañana me toca a mí confesarme. Ya tengo mi papelito.
Mati: En la Vigilia renovamos juntos el bautismo. Mañana: dos hombres rezan en el templo.$d$,
  "pillars" = $p$Escritura: Jn 19,23-24 · Sal 22,19
Magisterio: Evangelii gaudium 3: «Dios no se cansa nunca de perdonar»
Tradición: La abstinencia de los viernes, memoria semanal de la Pasión del Señor$p$,
  "gesture" = NULL,
  "updatedAt" = now()
WHERE "id" = 'c0a5e5a0-2027-4000-8000-000000000124';

-- Día 25
UPDATE "fiesta_days" SET
  "dialogue" = $d$Vale: Mati... ¡me confesé! Entré temblando y salí llorando de paz 🥹
Mati: ¡Qué bien, Vale! ¿Qué te ayudó a dar el paso?
Vale: El Evangelio de hoy: el fariseo y el publicano. Dos hombres rezan en el templo.
Vale: El fariseo: «Gracias porque no soy como los demás; ayuno y doy el diezmo».
Mati: Ayunar y dar es bueno, ¿no?
Vale: Sí, pero su oración era un espejo: solo se miraba a sí mismo y despreciaba al otro.
Quiz: ¿Quién bajó a casa justificado? | El fariseo | *El publicano | Ninguno
Vale: El publicano, al fondo, se golpeaba el pecho: «Oh Dios, ten compasión de mí».
Mati: Como un perfil de Instagram perfecto contra uno que dice «hoy la regué» 😅
Vale: ¡Tal cual! Y Dios se quedó con el que dijo la verdad.
Quiz: ¿Qué abre la puerta al perdón? | Los logros | *La humildad | Compararse
Mati: Entonces la confesión empieza ahí: no compararme, no justificarme.
Vale: Sí. Ahora llego limpia a la Semana Santa y a renovar mi bautismo en la Vigilia.
Mati: Si tú aún no te confiesas, quedan dos semanas antes de Semana Santa. ¡Se puede!
Vale: Hoy, ayuno de críticas: cada juicio, cámbialo por una bendición.
Vale: Mañana el morado se vuelve rosa: Laetare. Jesús habla de noche con Nicodemo 🌙$d$,
  "pillars" = $p$Escritura: Lc 18,9-14
Magisterio: Catecismo 2559 (la humildad, fundamento de la oración) y 2613
Tradición: La «oración de Jesús» de Oriente: «Señor Jesucristo, Hijo de Dios, ten piedad de mí»$p$,
  "gesture" = NULL,
  "teaser" = $t$Mañana el morado se vuelve rosa: es el domingo Laetare. Jesús habla de noche con Nicodemo y recibes un nuevo objeto para tu mochila.$t$,
  "updatedAt" = now()
WHERE "id" = 'c0a5e5a0-2027-4000-8000-000000000125';

-- Cuaresma 2027 · Parte 3: zona La Luz (días 26 a 32)
-- ★ 26 (Oasis Laetare, ciclo B), ★ 27 («¿Qué es la Semana Santa?»), ★ 29 («El Triduo Pascual»).
-- 28, 30, 31, 32: charla, sellos y gesto; 28 y 32 corrigen teaser (y 32 el repaso de la zona en su theme).

-- Día 26
UPDATE "fiesta_days" SET
  "dialogue" = $d$Mati: ¡Llegamos a La Luz! 🌅 Y fíjate en el padre en Misa: hoy viste de rosado.
Vale: ¿Rosado? Yo pensaba que en Cuaresma todo era morado.
Mati: Hoy es Laetare, «alégrate». Pasamos la mitad del camino: la Pascua se asoma.
Vale: Después de la semana del Pozo, la verdad, ando más liviana. 😌
Mati: El Evangelio es de Nicodemo, un maestro que fue a ver a Jesús de noche.
Vale: ¿De noche? ¿Le daba vergüenza que lo vieran?
Mati: Quizá miedo al qué dirán. Como quien reza a escondidas para que no se burlen.
Quiz: ¿Qué color puede usar hoy el sacerdote? | Verde | *Rosado | Blanco
Mati: Y Jesús le dijo: «Tanto amó Dios al mundo, que entregó a su Hijo único».
Vale: Esa frase está en mil stickers… ¿es Juan 3,16?
Mati: ¡Esa! Y sigue: Dios no mandó a su Hijo a condenar, sino a salvar.
Mati: La luz vino al mundo, pero hay quien prefiere la oscuridad. Esconderse cansa.
Quiz: Jesús vino al mundo para… | Condenarlo | *Salvarlo | Juzgar a los malos
Mati: Por eso hoy ganamos una vela 🕯️. La vas a encender del cirio en la Vigilia.
Vale: Entonces la guardo bien. ¿Y mañana qué toca?
Mati: Mañana tú me explicas la Semana Santa. Yo solo sé que hay feriado. 😬$d$,
  "pillars" = $p$Escritura: Jn 3,14-21 · «Tanto amó Dios al mundo, que entregó a su Hijo único» (Jn 3,16)
Magisterio: Catecismo 458: el Verbo se encarnó para que conociéramos así el amor de Dios
Tradición: En la Vigilia Pascual el cirio entra cantando «Luz de Cristo» y de él se encienden las velas$p$,
  "gesture" = NULL,
  "title" = $t$Tanto amó Dios al mundo$t$,
  "theme" = $t$Pasamos la mitad del camino y llegamos a una zona nueva del mapa: La Luz. Hoy la Iglesia te dice: alégrate.

Un domingo rosado

Es el cuarto domingo de Cuaresma, Laetare, que en latín significa «alégrate» (Isaías 66,10). El sacerdote puede vestir de rosado: el morado se aclara porque la Pascua ya se ve.

Lo que Dios te dice hoy

Nicodemo, un maestro de la ley, fue a ver a Jesús de noche. Jesús le recuerda la serpiente de bronce que Moisés levantó en el desierto: quien la miraba quedaba sano. Así será levantado el Hijo del hombre en la cruz, para que todo el que cree en él tenga vida eterna. Porque tanto amó Dios al mundo, que entregó a su Hijo único, no para condenar, sino para salvar.

Pero algunos prefirieron las tinieblas; el que obra la verdad, en cambio, se acerca a la luz (Juan 3,19-21). Dios, rico en misericordia, nos salvó por pura gracia (Efesios 2,4-8).

Tu vela

Hoy recibes una 🕯️ Vela de la Vigilia. En la noche de Pascua, con la iglesia a oscuras, entrará el cirio pascual, signo de Cristo resucitado, y de él encenderás tu vela.

Frase para guardar en el corazón: «Tanto amó Dios al mundo, que entregó a su Hijo único» (Juan 3,16).

[[mas]]
Dato: la primera lectura (2 Crónicas 36) cuenta cómo el pueblo desterrado pudo volver a Jerusalén: Dios siempre abre caminos de regreso.

En grupo: con una sola vela encendida, lean Juan 3,16 poniendo su nombre en lugar de «el mundo».$t$,
  "prayer" = $t$Padre, rico en misericordia,
tanto me amaste que me diste a tu Hijo.
Cuando prefiera esconderme en la oscuridad,
atráeme hacia tu luz.
Que mire a Jesús levantado en la cruz
y encuentre allí la vida.
Enciende en mí una llama que no se apague
hasta la noche santa de la Pascua. Amén.$t$,
  "purpose" = $t$Haz hoy una obra «a la luz»: una ayuda concreta a alguien de tu casa o de tu barrio que esté pasando un momento oscuro (una visita, una llamada, un plato de comida), sin publicarlo en redes.$t$,
  "source" = $t$Juan 3,14-21 · 2 Crónicas 36,14-16.19-23 · Efesios 2,4-10$t$,
  "journalPrompt" = $t$¿Qué parte de mi vida prefiero mantener a oscuras, y qué pasaría si se la mostrara a Jesús?$t$,
  "teaser" = $t$Mañana Vale te explica la semana más importante del año: qué es la Semana Santa y cómo prepararte para vivirla.$t$,
  "questions" = $q$[{"id":"d26q1","prompt":"¿Qué significa «Laetare», el nombre de este cuarto domingo de Cuaresma?","options":["Arrepiéntete","Alégrate","Despierta","Camina"],"correctIndex":1,"explanation":"Laetare significa «alégrate». Por eso se puede usar el color rosado: la Pascua ya está cerca."},{"id":"d26q2","type":"fill","prompt":"«Tanto amó Dios al ___, que entregó a su Hijo único» (Juan 3,16).","options":["pueblo","mundo","templo"],"correctIndex":1,"explanation":"Es la frase que resume todo el Evangelio: el amor de Dios es para todos, sin excluir a nadie."},{"id":"d26q3","type":"truefalse","prompt":"Según Juan 3,17, Dios envió a su Hijo al mundo para condenarlo.","options":["Verdadero","Falso"],"correctIndex":1,"explanation":"Falso. Dios no envió a su Hijo para condenar al mundo, sino para que el mundo se salve por él."},{"id":"d26q4","prompt":"¿Qué signo del desierto usó Jesús para hablarle a Nicodemo de su cruz?","options":["La serpiente de bronce que Moisés levantó","El maná","La roca que dio agua","La zarza ardiente"],"correctIndex":0,"explanation":"Quien miraba la serpiente levantada quedaba sano (Números 21,8-9). Así, quien mira con fe a Jesús levantado en la cruz recibe la vida."}]$q$::jsonb,
  "pieceName" = $t$Vela de la Vigilia$t$,
  "pieceIcon" = '🕯️',
  "photoChallenge" = $t$Toma una foto de una vela encendida (puede ser la de tu bautismo o la que guardarás para la Vigilia) junto a una Biblia abierta en Juan 3,16. Sin rostros: solo la luz y la Palabra.$t$,
  "updatedAt" = now()
WHERE "id" = 'c0a5e5a0-2027-4000-8000-000000000126';

-- Día 27
UPDATE "fiesta_days" SET
  "dialogue" = $d$Vale: Ayer me retaste, Mati. Hoy te explico la Semana Santa. 📅
Mati: Dale. Para mí es feriado, playa y fanesca donde la abuela. 🍲
Vale: La fanesca es linda tradición, pero esta semana es mucho más.
Vale: Es la semana más importante del año: del Domingo de Ramos a la Pascua.
Mati: ¿Y por qué le dicen «santa»?
Vale: Porque celebramos lo más santo: la pasión, la muerte y la resurrección de Jesús.
Quiz: ¿Qué día abre la Semana Santa? | Ceniza | *Domingo de Ramos | Jueves Santo
Vale: Ramos abre la puerta. Lunes, martes y miércoles santos nos acercan a la cruz.
Vale: Y desde la tarde del Jueves hasta la Pascua viene el Triduo: el corazón de todo.
Mati: Mi tía sale de cucurucho en la procesión de Jesús del Gran Poder, en Quito.
Vale: Es fe de nuestro pueblo y vale mucho. Y nos lleva al centro: la iglesia.
Mati: Ok… ¿pero cómo me preparo, si ni sé qué se hace cada día?
Vale: Confiésate antes, aparta tiempo, bájale al celular y no faltes al Triduo.
Quiz: El corazón de la semana es… | El feriado | *El Triduo Pascual | Las compras
Vale: Voltea hoy las 8 cartas y mira qué se vive cada día. 🃏
Mati: Y mañana me toca a mí: te llevo a una piscina de Jerusalén. 💧$d$,
  "pillars" = $p$Escritura: Jn 13,1 · «Habiendo amado a los suyos… los amó hasta el extremo»
Magisterio: Paschalis sollemnitatis 27: en Semana Santa se celebran los últimos días de Cristo
Tradición: Egeria, peregrina en Jerusalén a fines del siglo IV, la llamó «semana mayor»$p$,
  "gesture" = 'semana',
  "title" = $t$¿Qué es la Semana Santa?$t$,
  "theme" = $t$21 de marzo: Domingo de Ramos. 28 de marzo: Pascua. Entre esos dos domingos está la semana más importante del año.

Por qué es santa

Se llama Semana Santa, o Semana Mayor, porque en ella la Iglesia celebra lo más santo de nuestra fe: la pasión, la muerte y la resurrección de Jesús. La Cuaresma entera existe para prepararla.

Cómo se organiza

El Domingo de Ramos recordamos la entrada de Jesús en Jerusalén y escuchamos la Pasión. Lunes, martes y miércoles santos todavía son Cuaresma: el Evangelio nos acerca a la traición y a la cruz. En esos días el obispo celebra la Misa crismal y bendice los santos óleos. Desde la tarde del Jueves Santo hasta el Domingo de Pascua vivimos el Triduo Pascual: la Cena del Señor, la cruz, el silencio del sepulcro y la Vigilia.

Semana Santa en Ecuador

Aquí la fe sale a la calle: la procesión de Jesús del Gran Poder en Quito, con cucuruchos y verónicas, y la fanesca compartida en familia, sin carne. Son tradiciones valiosas si nos llevan al centro: las celebraciones en la iglesia.

Cómo prepararte

Confiésate antes, no faltes al Triduo y ofrece tu ayuda en la parroquia.

Frase para guardar en el corazón: «Habiendo amado a los suyos que estaban en el mundo, los amó hasta el extremo» (Juan 13,1).

[[mas]]
Dato: a fines del siglo IV, la peregrina Egeria contó cómo se vivía en Jerusalén la «semana mayor».

En grupo: armen el horario de la Semana Santa de su parroquia y decidan a qué irán juntos.$t$,
  "prayer" = $t$Señor Jesús, se acerca tu semana,
la semana en que nos amaste hasta el extremo.
No quiero que sea solo un feriado:
quiero caminar contigo de Ramos a la Pascua.
Ordena mi tiempo, mis planes y mi corazón
para estar cerca de ti en cada celebración.
Que la fe de mi pueblo me lleve a ti
y que en la mesa de mi familia haya sitio para el pobre. Amén.$t$,
  "purpose" = $t$Averigua los horarios de la Semana Santa en tu parroquia, anótalos en tu calendario y pregunta cómo puedes servir (limpiar, cantar, acomodar, acompañar a los mayores). Si en tu casa preparan fanesca, invita a alguien que esté solo.$t$,
  "source" = $t$Juan 13,1 · Marcos 11,1-10 · Paschalis sollemnitatis 27$t$,
  "journalPrompt" = $t$¿Cómo viví la Semana Santa el año pasado, y qué quiero que sea diferente este año?$t$,
  "teaser" = $t$Mañana, en una piscina de Jerusalén, un hombre lleva 38 años esperando porque «no tiene a nadie». ¿Podrías ser tú ese alguien?$t$,
  "questions" = $q$[{"id":"d27q1","prompt":"¿Entre qué días va la Semana Santa?","options":["Del Miércoles de Ceniza al Viernes Santo","Del Domingo de Ramos al Domingo de Pascua","Del Jueves Santo al Domingo de Pascua","Del Domingo de Pascua a Pentecostés"],"correctIndex":1,"explanation":"La Semana Santa va del Domingo de Ramos a la Pascua. Del Jueves por la tarde al Domingo es el Triduo Pascual, su corazón."},{"id":"d27q2","type":"fill","prompt":"Desde la tarde del Jueves Santo hasta el Domingo de Pascua se vive el ___ Pascual.","options":["Triduo","Tiempo","Oasis"],"correctIndex":0,"explanation":"El Triduo Pascual es el centro de la Semana Santa y de todo el año litúrgico."},{"id":"d27q3","type":"truefalse","prompt":"Las procesiones y la fanesca reemplazan a las celebraciones en la iglesia.","options":["Verdadero","Falso"],"correctIndex":1,"explanation":"Falso. Las tradiciones de nuestro pueblo son valiosas cuando nos llevan al centro: la Misa de Ramos, el Triduo y la Vigilia Pascual."},{"id":"d27q4","prompt":"¿Por qué se llama «santa» esta semana?","options":["Porque es feriado nacional","Porque en ella se celebra la pasión, muerte y resurrección de Jesús","Porque se come sin carne","Porque dura siete días"],"correctIndex":1,"explanation":"Es santa porque celebra lo más santo de nuestra fe: el misterio pascual de Cristo."}]$q$::jsonb,
  "updatedAt" = now()
WHERE "id" = 'c0a5e5a0-2027-4000-8000-000000000127';

-- Día 28
UPDATE "fiesta_days" SET
  "dialogue" = $d$Mati: Hoy te llevo a Jerusalén, a la piscina de Betesda. 💧
Vale: ¿Jerusalén? ¿La ciudad donde pasa toda la Semana Santa?
Mati: La misma. Ahí un hombre llevaba 38 años enfermo, esperando.
Vale: ¿38 años? Es casi lo que tenemos tú y yo juntos.
Mati: Jesús se le acercó y le preguntó: «¿Quieres quedar sano?».
Vale: Obvio que sí, ¿no? ¿Qué pregunta es esa?
Mati: Y él respondió algo durísimo: «Señor, no tengo a nadie que me meta al agua».
Quiz: ¿Cuántos años llevaba enfermo el hombre? | 12 | *38 | 40
Vale: Me hizo pensar en mi abuelita. Pasa sola casi toda la semana. 😔
Mati: Jesús le dijo: «Levántate, toma tu camilla y anda». Y se levantó.
Mati: Nosotros no hacemos milagros, pero sí podemos ser ese «alguien».
Vale: ¿Y si hoy la llamo en vez de ver series?
Mati: ¡Eso! San Vicente empezó así: vecinas que se turnaban para visitar enfermos.
Quiz: ¿Qué le faltaba al hombre de Betesda? | Dinero | *Alguien que lo ayude | Un médico
Mati: En la Pasión, Jesús también se quedará solo. Que nadie se quede solo cerca de ti.
Vale: Mañana me toca explicarte el Triduo. Prepárate, que es lo más grande. 🕯️$d$,
  "pillars" = $p$Escritura: Jn 5,1-9 · «Señor, no tengo a nadie» (Jn 5,7)
Magisterio: Catecismo 2447: visitar a los enfermos es una obra de misericordia
Tradición: San Vicente y la primera Cofradía de la Caridad (1617): visitar a los enfermos pobres$p$,
  "gesture" = NULL,
  "teaser" = $t$Mañana Vale te explica el Triduo Pascual: tres días que son una sola celebración, el corazón de todo el año.$t$,
  "updatedAt" = now()
WHERE "id" = 'c0a5e5a0-2027-4000-8000-000000000128';

-- Día 29
UPDATE "fiesta_days" SET
  "dialogue" = $d$Vale: Hoy toca lo más grande del año: el Triduo Pascual. 🕯️🕯️🕯️
Mati: ¿Triduo? Suena a trío musical. 😅
Vale: Significa «tres días». Va de la tarde del Jueves Santo al Domingo de Pascua.
Mati: O sea, tres fiestas seguidas.
Vale: No: es UNA sola celebración que dura tres días. Por eso no se corta.
Vale: La Misa del Jueves no termina con bendición final y el Viernes empieza en silencio.
Mati: ¡Ahh! Yo pensaba que el padre se había olvidado de despedirse.
Quiz: El Triduo Pascual es… | Tres fiestas distintas | *Una sola celebración | Un retiro
Vale: Jueves: la Cena, la Eucaristía, el lavatorio. Viernes: la cruz, y no hay Misa.
Vale: Sábado: silencio junto al sepulcro, con María. En la noche, la Vigilia.
Mati: ¿La Vigilia es cuando apagan todo y entra el cirio?
Vale: ¡Esa! San Agustín la llamó «la madre de todas las vigilias». Ahí va tu vela.
Quiz: ¿Qué día no se celebra la Misa? | Jueves Santo | *Viernes Santo | Domingo de Pascua
Mati: Siendo sincero, el año pasado solo fui el Domingo… y me perdí lo mejor.
Vale: Este año vamos juntos los tres días. Enciende hoy las tres velas. 🙏
Mati: Va. Y mañana te cuento de un estudiante que no se quedó callado. 🎓$d$,
  "pillars" = $p$Escritura: 1 Co 5,7-8 · «Cristo, nuestra Pascua, ha sido inmolado»
Magisterio: Catecismo 1168-1169 · Normas universales del año litúrgico 18-21
Tradición: San Agustín: «el sacratísimo triduo del crucificado, sepultado y resucitado»$p$,
  "gesture" = 'triduo',
  "title" = $t$El Triduo Pascual: el corazón del año$t$,
  "theme" = $t$Si la Cuaresma es el camino, el Triduo Pascual es la meta: los tres días más importantes del año. Faltan quince días para que empiece.

Una sola celebración en tres días

Triduo significa «tres días». Comienza con la Misa vespertina de la Cena del Señor, el Jueves Santo; tiene su centro en la Vigilia Pascual y se cierra con las vísperas del Domingo de Resurrección. No son tres fiestas sueltas, sino una sola celebración del paso de Jesús de la muerte a la vida. Por eso el Jueves no hay bendición final y el Viernes se empieza en silencio.

La Iglesia enseña que el Triduo resplandece como el culmen de todo el año litúrgico (Normas universales del año litúrgico, 18-19), y el Catecismo llama a la Pascua «la fiesta de las fiestas» (Catecismo 1168-1169).

Qué se celebra, en resumen

Jueves: la Última Cena, la Eucaristía, el sacerdocio y el lavatorio de los pies.
Viernes: la Pasión y la muerte del Señor. No hay Misa: se escucha la Pasión, se adora la cruz y se comulga. Es día de ayuno y abstinencia.
Sábado: silencio junto al sepulcro, con María. De noche, la Vigilia Pascual, «la madre de todas las vigilias» (san Agustín).

En Betania tendrás un día para cada uno.

Frase para guardar en el corazón: «Cristo, nuestra Pascua, ha sido inmolado. Así pues, celebremos la fiesta» (1 Corintios 5,7-8).

[[mas]]
En grupo: dibujen una línea del tiempo desde el Jueves por la tarde hasta el Domingo y marquen los momentos y horarios de su parroquia.$t$,
  "prayer" = $t$Señor Jesús, en tres días nos diste todo:
tu Cuerpo en la Cena, tu vida en la cruz,
tu silencio en el sepulcro y tu luz en la Pascua.
No quiero mirarlo de lejos ni desde la playa.
Quiero estar contigo en la mesa, al pie de la cruz
y en la noche santa, con mi vela encendida.
María, que esperaste junto al sepulcro,
enséñame a esperar la Resurrección. Amén.$t$,
  "purpose" = $t$Habla hoy con tu familia o tu grupo JMV para ir juntos al Triduo; si alguien mayor o enfermo no puede llegar solo a la iglesia, ofrécete a acompañarlo.$t$,
  "source" = $t$1 Corintios 5,7-8 · Catecismo 1168-1169 · Normas universales del año litúrgico y del calendario 18-21$t$,
  "journalPrompt" = $t$¿Qué me cuesta dejar para vivir completo el Triduo, y qué quiero ofrecerle a Jesús en esos tres días?$t$,
  "teaser" = $t$Mañana conoces a un estudiante de 20 años al que retaron en clase: «¿y ustedes qué hacen por los pobres?». Su respuesta sigue viva en todo el mundo.$t$,
  "questions" = $q$[{"id":"d29q1","prompt":"¿Cuándo comienza el Triduo Pascual?","options":["El Domingo de Ramos por la mañana","Con la Misa vespertina de la Cena del Señor, el Jueves Santo","El Viernes Santo a las tres de la tarde","Con la Vigilia Pascual"],"correctIndex":1,"explanation":"El Triduo comienza con la Misa de la Cena del Señor, tiene su centro en la Vigilia Pascual y se cierra con las vísperas del Domingo de Pascua."},{"id":"d29q2","type":"truefalse","prompt":"El Triduo son tres fiestas distintas, sin relación entre sí.","options":["Verdadero","Falso"],"correctIndex":1,"explanation":"Falso. Es una sola celebración en tres días: el paso de Jesús de la muerte a la vida. Por eso el Jueves no hay bendición final."},{"id":"d29q3","type":"fill","prompt":"San Agustín llamó a la Vigilia Pascual «la ___ de todas las vigilias».","options":["madre","reina","primera"],"correctIndex":0,"explanation":"La Vigilia Pascual es la celebración más importante del año: en ella se anuncia que Cristo resucitó."},{"id":"d29q4","prompt":"¿Qué NO se celebra el Viernes Santo?","options":["La lectura de la Pasión","La adoración de la cruz","La Misa","La comunión"],"correctIndex":2,"explanation":"El Viernes Santo no hay Misa. Se celebra la Pasión del Señor: Palabra, oración universal, adoración de la cruz y comunión."}]$q$::jsonb,
  "updatedAt" = now()
WHERE "id" = 'c0a5e5a0-2027-4000-8000-000000000129';

-- Día 30
UPDATE "fiesta_days" SET
  "dialogue" = $d$Mati: Hoy te presento a un chico de 20 años que me cae muy bien: Federico Ozanam.
Vale: ¿Un beato de 20 años? ¿Qué hizo?
Mati: En la universidad, en París, le lanzaron: «¿y ustedes qué hacen por los pobres?».
Vale: Uy, esa me la han hecho en clase. Y me quedé callada. 😶
Mati: Él tampoco se puso a discutir. Con unos amigos empezó a visitar familias pobres.
Mati: Los guió sor Rosalía Rendu, una Hija de la Caridad que conocía bien el barrio.
Quiz: ¿Qué fundó Ozanam? | Un periódico | *Una Conferencia de Caridad | Un colegio
Mati: De ahí nació la Sociedad de San Vicente de Paúl, hoy en todo el mundo. Fue en 1833.
Mati: Dato vicentino: tres años antes, en la misma París, nació la Medalla Milagrosa.
Vale: ¡La de santa Catalina Labouré! La que llevo en la mochila. 🤍
Mati: Esa. Familia vicentina total: María, las Hijas de la Caridad, estudiantes…
Quiz: Según Santiago, la fe sin obras… | Es suficiente | *Está muerta | Es más pura
Vale: ¿Y qué hacemos nosotros antes de la Semana Santa?
Mati: Lo que Jesús hará el Jueves Santo al lavar los pies: servir. Planeemos algo.
Vale: Listo, se lo propongo al grupo. Y mañana, Vía Crucis: llegamos a la cruz. ✝️$d$,
  "pillars" = $p$Escritura: Sant 2,14-17 · «La fe, si no tiene obras, está muerta»
Magisterio: Catecismo 2448: el amor preferencial de la Iglesia por los pobres
Tradición: Beato Federico Ozanam y sor Rosalía Rendu: la Sociedad de San Vicente de Paúl (1833)$p$,
  "gesture" = NULL,
  "updatedAt" = now()
WHERE "id" = 'c0a5e5a0-2027-4000-8000-000000000130';

-- Día 31
UPDATE "fiesta_days" SET
  "dialogue" = $d$Vale: Es viernes. Hoy rezamos las estaciones 11 y 12: Jesús clavado y su muerte.
Mati: Te confieso que llego cansado. Esta semana fue pesadísima. 😮‍💨
Vale: Entonces es el día perfecto: a la cruz se llega así, como uno está.
Vale: Si puedes, reza a las tres de la tarde, la hora en que Jesús murió.
Mati: ¿Qué dijo Jesús cuando lo clavaron?
Vale: «Padre, perdónalos, porque no saben lo que hacen».
Mati: Y yo que no perdono ni al que me dejó en visto… 😅
Quiz: Clavado, Jesús rezó… | «¿Por qué a mí?» | *«Padre, perdónalos» | «Ya no puedo»
Vale: Y desde la cruz nos dio a su mamá: «Ahí tienes a tu madre».
Mati: Por eso María camina con nosotros todo el camino.
Vale: Al final dijo: «Todo está cumplido». Amó hasta el final.
Quiz: ¿A quién entregó Jesús a su madre? | A Pedro | *Al discípulo amado | A Nicodemo
Vale: En dos semanas es Viernes Santo. Hoy lo ensayamos: silencio y abstinencia.
Mati: Ofrezco mi cansancio por mi vecino que está en el hospital.
Vale: Me encanta. Mañana cerramos La Luz: ¿a quién le llevarás tu luz? 🕯️$d$,
  "pillars" = $p$Escritura: Lc 23,33-34 · Jn 19,25-30
Magisterio: Catecismo 616: el amor «hasta el extremo» da a la cruz su valor de redención
Tradición: El Vía Crucis, difundido por los franciscanos y san Leonardo de Puerto Mauricio$p$,
  "gesture" = NULL,
  "updatedAt" = now()
WHERE "id" = 'c0a5e5a0-2027-4000-8000-000000000131';

-- Día 32
UPDATE "fiesta_days" SET
  "dialogue" = $d$Mati: Mira la luna, Vale. 🌙 ¿Sabías que no tiene luz propia?
Vale: Sí, refleja la del sol. ¿Por qué?
Mati: Los Padres decían que la Iglesia es como la luna: brilla con luz de Cristo.
Vale: Ya… o sea, no tengo que brillar por mí misma.
Mati: Exacto. Jesús dijo «Yo soy la luz del mundo» y también «Ustedes son la luz».
Quiz: ¿De quién es la luz que reflejamos? | Nuestra | *De Cristo | De la luna
Vale: Como María en la medalla: de sus manos salen rayos, pero la luz es de Dios.
Mati: ¡Eso! Ella no se queda con nada: todo lo lleva a Jesús.
Vale: En redes a veces brillo para que me den likes, no para que vean a Dios. 🙈
Mati: Jesús dijo: que vean sus buenas obras y glorifiquen al Padre. No a nosotros.
Quiz: Brillar como cristiano es… | Lucirse | *Que vean a Dios en ti | Tener seguidores
Vale: Esta semana entendimos la Semana Santa y el Triduo. Y tenemos la vela.
Mati: Se encenderá del cirio en la Vigilia. Hasta entonces, nos toca reflejar.
Vale: ¿Y mañana?
Mati: Llegamos a Betania. Jesús hablará de un grano de trigo que muere y da fruto. 🌾$d$,
  "pillars" = $p$Escritura: Jn 8,12 · Mt 5,14-16
Magisterio: Lumen gentium 1: Cristo es la luz de los pueblos, que resplandece en el rostro de la Iglesia
Tradición: San Ambrosio: la Iglesia es como la luna, brilla con la luz de Cristo («mysterium lunae»)$p$,
  "gesture" = NULL,
  "theme" = $t$¿Sabías que la luna no tiene luz propia? Todo su brillo es luz del sol reflejada. Y aun así, en una noche oscura en la sierra o en la playa, la luna alumbra el camino. Los antiguos cristianos decían que la Iglesia es como la luna: brilla, pero con la luz de Cristo.

Dos frases de Jesús

Jesús dijo: Yo soy la luz del mundo; el que me sigue no caminará en tinieblas (Juan 8,12). Y también dijo a sus discípulos: Ustedes son la luz del mundo… brille su luz ante los hombres, para que vean sus buenas obras y glorifiquen a su Padre que está en el cielo (Mateo 5,14.16).

Las dos frases van juntas. Él es la luz; nosotros brillamos cuando lo reflejamos. No se trata de lucirnos ni de buscar aplausos, sino de que, al ver nuestras obras, la gente descubra al Padre.

Lo que viviste en La Luz

Esta semana celebraste el domingo de la alegría y recibiste tu vela, descubriste qué es la Semana Santa, buscaste a quien no tiene a nadie, entendiste que el Triduo es una sola celebración, te contagiaste de la creatividad de Ozanam y contemplaste la cruz. Tu vela espera la noche de Pascua. Mientras tanto, la pregunta es: ¿quién necesita tu luz?

Frase para guardar en el corazón: Ustedes son la luz del mundo (Mateo 5,14).

[[mas]]
Dinámica: en grupo, apaguen la luz y que una sola persona, con la linterna del celular, ilumine el rostro de cada uno mientras los demás dicen una cualidad buena de esa persona, una luz que han visto en ella. Terminen con la pregunta: ¿dónde está más oscuro en nuestro barrio y cómo podemos llevar luz allí?$t$,
  "teaser" = $t$Mañana, Oasis en Betania: Jesús dice que el grano de trigo tiene que morir para dar fruto, anuncia que «ha llegado la hora» y recibes una jarra y una toalla para tu mochila.$t$,
  "updatedAt" = now()
WHERE "id" = 'c0a5e5a0-2027-4000-8000-000000000132';

-- Cuaresma 2027 · Parte 4: días 33 a 40 (Betania y Jerusalén). Todos ★.

-- Día 33
UPDATE "fiesta_days" SET
  "dialogue" = $d$Vale: Domingo de oasis 🌴 Desde aquí ya se ve Jerusalén, Mati.
Mati: Y yo con los pies destrozados… ¿Qué Evangelio toca hoy?
Vale: Juan 12. Unos griegos le dicen a Felipe: «Queremos ver a Jesús».
Mati: Como yo. A veces quiero verlo y no sé dónde está.
Vale: Jesús responde: «Ha llegado la hora». La hora de su cruz y de su gloria.
Vale: Y habla de un grano de trigo: si no muere, queda solo; si muere, da fruto.
Mati: ¿Morir para dar fruto? Suena durísimo.
Vale: Es entregarse. Como tu mamá que madruga para que tú puedas estudiar.
Quiz: ¿Qué pasa con el grano de trigo que muere? | Se pierde para siempre | *Da mucho fruto | Se queda solo
Mati: Ok… ¿y eso qué tiene que ver conmigo?
Vale: Jesús dice: «El que quiera servirme, que me siga». Seguirlo es servir.
Vale: Por eso hoy la mochila recibe 🫗 la jarra y la toalla.
Mati: ¿Para lavar los platos del retiro? 😅
Vale: Casi: el Jueves Santo Jesús lavará pies. Esa jarra es para eso.
Quiz: ¿Qué pide Jesús al que quiera servirle? | Que se haga famoso | Que espere sentado | *Que lo siga
Vale: Mañana Mati te explica el Domingo de Ramos paso a paso. ¡Alista los pies! 🌿$d$,
  "pillars" = $p$Escritura: Jn 12,24-26: el grano de trigo y «el que quiera servirme, que me siga»
Magisterio: Catecismo 607: «¡Para esto he venido a esta hora!» (Jn 12,27)
Tradición: San Ignacio de Antioquía: «Soy trigo de Dios» (Carta a los Romanos, 4)$p$,
  "gesture" = NULL,
  "title" = $t$El grano de trigo$t$,
  "theme" = $t$Hay semillas que parecen perdidas: las entierras y, tiempo después, todo se llena de verde. Hoy Jesús se compara con una de ellas.

Lo que Dios te dice hoy

Unos griegos le piden a Felipe: «Queremos ver a Jesús». Y Jesús responde: «Ha llegado la hora». Es la hora de su Pasión, que también es su gloria: «Si el grano de trigo no cae en tierra y muere, queda solo; pero si muere, da mucho fruto» (Jn 12,24). Siente angustia, pero no huye: «¡Para esto he venido a esta hora!». Y promete: «Cuando yo sea levantado de la tierra, atraeré a todos hacia mí» (Jn 12,32).

Seguir es servir

Y una frase para ti: «El que quiera servirme, que me siga, y donde yo esté, allí estará también mi servidor» (Jn 12,26). Por eso hoy recibes 🫗 la Jarra y la toalla: el Jueves Santo verás a Jesús arrodillado lavando pies. Seguirlo es eso: servir sin buscar aplausos, como nos enseñó San Vicente.

La cuenta regresiva

En una semana es Domingo de Ramos y en dos, Pascua. El grano enterrado anuncia el sepulcro… y la vida que brota de él.

Frase para guardar en el corazón: «Si el grano de trigo muere, da mucho fruto» (Jn 12,24)

[[mas]]
Dato: donde hay catecúmenos que se bautizarán en la Vigilia, hoy se puede leer el Evangelio de Lázaro (Jn 11). Y en algunos lugares, desde hoy se cubren con un velo las cruces y las imágenes.

En grupo: ¿quién sirve en silencio en nuestra comunidad sin que nadie se lo agradezca?$t$,
  "prayer" = $t$Jesús, grano de trigo sembrado por amor,
tú no huiste de tu hora.
Yo también quiero verte:
muéstrate en el pobre y en el que sirve.
Enséñame a morir a mi egoísmo
para que mi vida dé fruto.
Que donde tú estés, allí esté yo,
con la jarra y la toalla en las manos. Amén.$t$,
  "purpose" = $t$Haz hoy un servicio escondido en tu casa o en tu grupo JMV (lavar, ordenar, cocinar) sin decir que fuiste tú, y ofrécelo por alguien que sufre.$t$,
  "source" = $t$Jeremías 31,31-34 · Hebreos 5,7-9 · Juan 12,20-33$t$,
  "journalPrompt" = $t$¿Qué «grano» de mi vida (tiempo, orgullo, comodidad) tendría que soltar para dar fruto en los demás?$t$,
  "teaser" = $t$Mañana Mati te explica el Domingo de Ramos paso a paso: ramos, Hosanna, un burrito… y una Pasión. ¿Sabes por qué se lee todo en la misma Misa?$t$,
  "questions" = $q$[{"id":"d33q1","prompt":"¿Qué le pidieron unos griegos a Felipe en Jerusalén?","options":["«Queremos ver a Jesús»","«Queremos un milagro»","«Queremos ir a Betania»","«Queremos comer con él»"],"correctIndex":0,"explanation":"Querían ver a Jesús. Él respondió hablando de su hora: la cruz que da vida y atrae a todos (Jn 12,20-33)."},{"id":"d33q2","type":"fill","prompt":"«Si el grano de trigo no cae en tierra y ___, queda solo; pero si muere, da mucho fruto» (Jn 12,24).","options":["germina","muere","descansa"],"correctIndex":1,"explanation":"Jesús habla de su muerte: entregando la vida, da fruto para todos. Y nos invita a entregarnos también."},{"id":"d33q3","type":"truefalse","prompt":"El objeto de hoy, la jarra y la toalla, recuerda el lavatorio de los pies del Jueves Santo.","options":["Verdadero","Falso"],"correctIndex":0,"explanation":"Verdadero. «El que quiera servirme, que me siga» (Jn 12,26): seguir a Jesús es servir como él, que lavó los pies a sus discípulos."},{"id":"d33q4","prompt":"Jesús dijo: «Cuando yo sea levantado de la tierra…». ¿Cómo termina la frase?","options":["«…juzgaré al mundo»","«…atraeré a todos hacia mí»","«…volveré a Galilea»","«…nadie me verá»"],"correctIndex":1,"explanation":"Ser «levantado» es la cruz. Desde ella, Jesús atrae a todos hacia sí (Jn 12,32)."}]$q$::jsonb,
  "pieceName" = $t$Jarra y toalla$t$, "pieceIcon" = '🫗',
  "photoChallenge" = $t$Prepara en tu casa una jarra y una toalla (o siembra unas semillas en una maceta), tómales una foto y escribe debajo: «El que quiera servirme, que me siga» (Jn 12,26). Sin rostros: que hablen los objetos.$t$,
  "updatedAt" = now()
WHERE "id" = 'c0a5e5a0-2027-4000-8000-000000000133';

-- Día 34
UPDATE "fiesta_days" SET
  "dialogue" = $d$Mati: Hoy me toca a mí. Te explico el Domingo de Ramos paso a paso 🌿
Vale: Yo solo sé que dan ramitos y que la Misa es larguísima 😅
Mati: Paso 1: nos reunimos fuera del templo y el padre bendice los ramos.
Mati: Paso 2: se lee cómo Jesús entró a Jerusalén y salimos en procesión.
Vale: ¿Y por qué gritamos «Hosanna»? Nunca supe qué significa.
Mati: Es hebreo: «¡sálvanos!». Con el tiempo se volvió grito de alabanza.
Quiz: ¿Qué significa «Hosanna»? | Paz a ustedes | *¡Sálvanos! | Así sea
Vale: ¿Y el burrito? Un rey llegaría en caballo, ¿no?
Mati: Jesús cumple Zacarías 9,9: un rey humilde, de paz, no de guerra.
Mati: Paso 3: ya en la Misa se lee la Pasión. Este año, según San Marcos.
Vale: ¿Alegría y muerte en la misma Misa? Qué cambio tan brusco.
Mati: Justo: los del «Hosanna» gritarán «crucifícalo». Como nosotros a veces.
Quiz: ¿Qué Pasión se lee el Domingo de Ramos de 2027? | Según San Juan | *Según San Marcos | Según San Lucas
Vale: ¿Y el ramo después? Mi abuelita lo pone detrás de la puerta.
Mati: Se guarda junto a la cruz. No es amuleto: recuerda a quién seguimos.
Mati: Y el otro año se quema para la ceniza. Mañana: ¿cómo vivir lunes a miércoles?$d$,
  "pillars" = $p$Escritura: Mc 11,1-10 y Za 9,9: el Rey humilde entra en Jerusalén
Magisterio: Catecismo 559-560: la entrada del Rey-Mesías abre la Semana Santa
Tradición: San Andrés de Creta: tendamos ante Cristo no ramos ni mantos, sino a nosotros mismos$p$,
  "gesture" = 'ramos',
  "title" = $t$Domingo de Ramos paso a paso$t$,
  "theme" = $t$Ramos en alto, cantos, un burrito… y, un rato después, silencio para escuchar la Pasión. El Domingo de Ramos es la puerta de la Semana Santa, y cada parte tiene su porqué.

Paso a paso

1. Bendición de los ramos: nos reunimos fuera del templo, el sacerdote bendice los ramos, los rocía con agua bendita y se proclama la entrada de Jesús en Jerusalén (Mc 11,1-10).

2. Procesión: caminamos hacia la iglesia cantando «Hosanna», que en hebreo significa «¡sálvanos!». Jesús entra humilde, montado en un burrito, como anunció el profeta: «Tu rey viene a ti… humilde, montado en un asno» (Za 9,9).

3. La Misa con la Pasión: los ornamentos son rojos y se lee la Pasión, este año según San Marcos. La misma multitud que aclamaba pedirá la cruz. Nos toca preguntarnos de qué lado gritamos.

Por qué se hace

No es teatro: recordamos la entrada del Rey-Mesías y lo acompañamos hacia su Pascua (Catecismo 559-560): un Rey que reina desde la cruz.

El ramo bendecido

Llévalo a casa y ponlo junto a una cruz. No es un amuleto ni trae suerte: es un signo bendecido que te recuerda a quién aclamaste. El próximo año se quema para hacer la ceniza del Miércoles de Ceniza.

Frase para guardar en el corazón: «¡Hosanna! Bendito el que viene en nombre del Señor» (Mc 11,9)

[[mas]]
Dato: el «Bendito el que viene» lo cantamos en cada Misa, en el Santo. Y un 15 de marzo, como hoy, murió Santa Luisa de Marillac (1660).

En grupo: preparen ramos extra para abuelos o enfermos.$t$,
  "prayer" = $t$Jesús, Rey humilde montado en un burrito,
quiero salir a tu encuentro con mi ramo en alto.
Que mi «Hosanna» no sea solo un grito del domingo,
sino una vida que te sigue hasta el viernes.
Cuando la multitud cambie, no me dejes cambiar.
Sálvanos, Señor: a mí, a mi familia y a mi barrio.
¡Bendito el que viene en nombre del Señor! Amén.$t$,
  "purpose" = $t$Averigua hoy la hora de la bendición de ramos en tu parroquia y prepara un ramo extra para alguien mayor o enfermo que no pueda ir; llévaselo bendecido el domingo.$t$,
  "source" = $t$Marcos 11,1-10 · Zacarías 9,9 · Salmo 118,25-26$t$,
  "journalPrompt" = $t$Si hubiera estado en Jerusalén, ¿habría gritado «Hosanna» el domingo y «crucifícalo» el viernes? ¿En qué se me nota hoy ese cambio?$t$,
  "teaser" = $t$Mañana Vale te cuenta cómo vivir el Lunes, el Martes y el Miércoles Santo… y un perfume carísimo que llena toda una casa.$t$,
  "questions" = $q$[{"id":"d34q1","prompt":"¿Dónde comienza, cuando es posible, la celebración del Domingo de Ramos?","options":["Fuera del templo, con la bendición de los ramos","En el altar, después de la comunión","En la casa de cada familia","En el cementerio"],"correctIndex":0,"explanation":"Nos reunimos fuera, se bendicen los ramos, se proclama la entrada de Jesús y vamos en procesión hacia la iglesia."},{"id":"d34q2","type":"fill","prompt":"Jesús entra en Jerusalén montado en un ___, como rey humilde (Za 9,9).","options":["caballo","burrito","carro"],"correctIndex":1,"explanation":"No entra como guerrero, sino como rey de paz y humilde, tal como lo anunció el profeta Zacarías."},{"id":"d34q3","type":"truefalse","prompt":"El ramo bendecido es un amuleto que trae buena suerte.","options":["Verdadero","Falso"],"correctIndex":1,"explanation":"Falso. Es un signo bendecido que nos recuerda a Cristo Rey; se guarda junto a la cruz y el año siguiente se quema para la ceniza."},{"id":"d34q4","prompt":"¿Por qué en la Misa del Domingo de Ramos se lee la Pasión?","options":["Porque no hay otra lectura","Para acortar la Semana Santa","Porque el Rey aclamado entra a Jerusalén para dar su vida","Porque ese domingo murió Jesús"],"correctIndex":2,"explanation":"La entrada en Jerusalén y la Pasión van juntas: Jesús es Rey que reina desde la cruz (Catecismo 559-560)."}]$q$::jsonb,
  "updatedAt" = now()
WHERE "id" = 'c0a5e5a0-2027-4000-8000-000000000134';

-- Día 35
UPDATE "fiesta_days" SET
  "dialogue" = $d$Vale: Mati, ¿tú qué haces el Lunes Santo? Sé sincero.
Mati: Nada… En el colegio ya son casi vacaciones. Series y playa 🏖️
Vale: Yo igual antes. Pero son días santos, no feriado adelantado.
Vale: Lunes: María de Betania unge los pies de Jesús con un perfume carísimo.
Mati: ¿Y Judas se queja, no? «Eso se podía vender para los pobres».
Vale: Sí, pero a él no le importaban los pobres (Jn 12,6). Ella amó sin medir.
Quiz: ¿Qué hizo María de Betania? | *Ungió los pies de Jesús | Lavó los platos | Vendió un perfume
Vale: Martes: Jesús anuncia que Judas lo entregará y que Pedro lo negará.
Mati: Pedro jurando que no… y luego tres veces. Me identifico 😬
Vale: Por eso son días ideales para confesarte, si aún no lo has hecho.
Vale: Miércoles: Judas vende a Jesús por treinta monedas de plata.
Mati: ¿Y la Misa Crismal? Mi primo es acólito y va a la catedral.
Vale: El obispo bendice los óleos y consagra el crisma. El Jueves o antes.
Quiz: ¿Qué consagra el obispo en la Misa Crismal? | El agua del bautismo | *El santo crisma | Los ramos
Vale: Plan: confesión, silencio, menos pantalla, ordenar casa y corazón.
Vale: Mañana Mati nos lleva al Cenáculo: el Jueves Santo 🍞$d$,
  "pillars" = $p$Escritura: Jn 12,1-11: María de Betania unge los pies de Jesús con perfume
Magisterio: Catecismo 1297: el obispo consagra el santo crisma en la Misa Crismal
Tradición: San Vicente de Paúl: «Los pobres son nuestros amos y señores»$p$,
  "gesture" = 'perfume',
  "title" = $t$Lunes, Martes y Miércoles Santo$t$,
  "theme" = $t$Entre el Domingo de Ramos y el Jueves Santo hay tres días que muchos viven como vacaciones. Pero son el último tramo de la Cuaresma y la Iglesia los llama santos. Cada uno tiene su Evangelio.

Lunes Santo: el perfume

Seis días antes de la Pascua, en Betania, María unge los pies de Jesús con un perfume carísimo y «la casa se llenó del olor del perfume». Judas critica el «derroche» (Jn 12,1-11). Ella ama sin calcular y Jesús la defiende.

Martes Santo: la noche

En la Cena, Jesús anuncia que uno lo entregará. Judas sale, «y era de noche». Pedro promete dar la vida por él, y Jesús le anuncia que lo negará tres veces (Jn 13,21-33.36-38).

Miércoles Santo: el precio

Judas pregunta a los sumos sacerdotes: «¿Cuánto me dan si se lo entrego?». Le pagan treinta monedas de plata (Mt 26,14-25).

La Misa Crismal

El obispo, con sus sacerdotes, bendice el óleo de los catecúmenos y el de los enfermos, y consagra el santo crisma, que se usa en el bautismo, la confirmación y el orden sacerdotal. Los sacerdotes renuevan sus promesas. Su lugar es el Jueves Santo por la mañana, pero en muchas diócesis se adelanta a uno de estos días.

Cómo vivirlos

Confiésate si aún no lo has hecho. Busca silencio, baja la pantalla, prepara tu casa y tu corazón.

Frase para guardar en el corazón: «La casa se llenó del olor del perfume» (Jn 12,3)

[[mas]]
En grupo: ¿a quién podemos regalarle algo «caro»: tiempo, escucha, compañía?$t$,
  "prayer" = $t$Jesús, que en Betania recibiste un perfume de amor,
acepta también lo poco que tengo.
Cuando sea Judas que calcula, cámbiame el corazón;
cuando sea Pedro que promete y cae, mírame otra vez.
Que estos días no sean vacaciones de ti,
sino silencio, perdón y preparación.
Que mi casa y mi vida huelan a tu amor. Amén.$t$,
  "purpose" = $t$Escribe hoy tu plan para el Lunes, Martes y Miércoles Santo (cuándo te confiesas, cuánta pantalla apagas) y regala a alguien solo algo «caro»: una hora de tu tiempo sin celular.$t$,
  "source" = $t$Juan 12,1-11 · Juan 13,21-33.36-38 · Mateo 26,14-25$t$,
  "journalPrompt" = $t$¿En qué me parezco a María, que ama sin medir; a Judas, que calcula; o a Pedro, que promete y cae?$t$,
  "teaser" = $t$Mañana Mati te lleva al Cenáculo: el Jueves Santo, donde termina la Cuaresma y empieza el Triduo Pascual.$t$,
  "questions" = $q$[{"id":"d35q1","prompt":"¿Qué Evangelio se lee el Lunes Santo?","options":["La unción en Betania (Jn 12,1-11)","La Transfiguración","Las bodas de Caná","El hijo pródigo"],"correctIndex":0,"explanation":"María de Betania unge los pies de Jesús con un perfume carísimo: un amor que no calcula, seis días antes de la Pascua."},{"id":"d35q2","type":"fill","prompt":"Judas vendió a Jesús por treinta monedas de ___ (Mt 26,15).","options":["oro","plata","cobre"],"correctIndex":1,"explanation":"Es el Evangelio del Miércoles Santo (Mt 26,14-25)."},{"id":"d35q3","type":"truefalse","prompt":"La Misa Crismal se celebra siempre el Jueves Santo por la mañana, en todas las diócesis.","options":["Verdadero","Falso"],"correctIndex":1,"explanation":"Falso. Su lugar propio es el Jueves Santo por la mañana, pero en muchas diócesis se adelanta a otro día cercano para que puedan venir todos los sacerdotes."},{"id":"d35q4","prompt":"¿Cuál es una buena forma de vivir el Lunes, Martes y Miércoles Santo?","options":["Como vacaciones sin Dios","Confesarse, hacer silencio y preparar el corazón","Dormir hasta el domingo","Ver maratones de series"],"correctIndex":1,"explanation":"Son días santos: el último tramo de la Cuaresma para llegar preparados al Triduo Pascual."}]$q$::jsonb,
  "updatedAt" = now()
WHERE "id" = 'c0a5e5a0-2027-4000-8000-000000000135';

-- Día 36
UPDATE "fiesta_days" SET
  "dialogue" = $d$Mati: Llegamos al Cenáculo 🍞 ¿Te acuerdas del pan del primer oasis?
Vale: ¡Claro! Lo guardo desde el día 5. ¿Hoy se usa?
Mati: Hoy se entiende. El Jueves Santo por la tarde termina la Cuaresma.
Mati: Con la Misa de la Cena del Señor empieza el Triduo Pascual.
Vale: ¿Y qué pasó en esa cena?
Mati: Jesús tomó el pan: «Esto es mi cuerpo». Nace la Eucaristía.
Mati: Y «hagan esto en memoria mía»: nace el sacerdocio.
Quiz: ¿Qué instituyó Jesús en la Última Cena? | El bautismo | *La Eucaristía y el sacerdocio | La confirmación
Vale: Y el lavatorio… para eso es la jarra y la toalla, ¿no? 🫗
Mati: Sí. Se arrodilla como un esclavo y dice: «Ámense como yo los he amado».
Vale: Ese es el mandamiento nuevo. ¿Y al final de la Misa?
Mati: No hay bendición: llevan al Santísimo al monumento y lo adoramos.
Quiz: ¿A dónde se lleva el Santísimo al final de la Misa? | A la sacristía | *Al monumento | A la casa parroquial
Mati: Luego Jesús va a Getsemaní y pide: «Quédense aquí y velen conmigo».
Vale: Entonces: ir a Misa, velar un rato y servir en casa. Anotado ✍️
Mati: Mañana Vale nos enseña cómo estar ante la cruz el Viernes Santo.$d$,
  "pillars" = $p$Escritura: Jn 13,1-15 y 1 Co 11,23-26: el lavatorio y la Cena del Señor
Magisterio: Catecismo 610-611 y 1337-1340: Eucaristía y sacerdocio en la Última Cena
Tradición: «Ubi caritas», himno antiguo del Jueves Santo: donde hay caridad y amor, allí está Dios$p$,
  "gesture" = 'jueves',
  "title" = $t$Jueves Santo$t$,
  "theme" = $t$Una cena entre amigos, un pan partido, un Maestro arrodillado con una toalla. Lo que pasó esa noche lo vives en cada Misa.

Se cierra la Cuaresma, se abre el Triduo

La Cuaresma termina el Jueves Santo por la tarde. Con la Misa vespertina de la Cena del Señor empieza el Triduo Pascual: pasión, muerte y resurrección, celebradas como una sola gran fiesta.

Lo que vas a vivir esa noche

La Eucaristía: «Esto es mi cuerpo, que se entrega por ustedes» (1 Co 11,24). En la cena pascual Jesús anticipa su entrega libre en la cruz y se queda con nosotros en el pan (Catecismo 610-611; 1339-1340).

El sacerdocio: a los apóstoles les manda «hagan esto en memoria mía». Ese día damos gracias por nuestros sacerdotes (Catecismo 1337).

El lavatorio: Jesús toma una jarra y una toalla y lava los pies de sus discípulos. Luego da el mandamiento nuevo: «Ámense unos a otros como yo los he amado» (Jn 13,34).

El monumento: en el Gloria suenan las campanas, que luego callan hasta la Vigilia. Sin bendición final, el Santísimo se traslada al monumento y se adora en silencio.

Getsemaní: Jesús ora angustiado y pide: «Quédense aquí y velen conmigo» (Mt 26,38).

Cómo estar

Ve a la Misa, vela un rato ante el monumento y sirve en casa.

Frase para guardar en el corazón: «Hagan esto en memoria mía» (1 Co 11,24)

[[mas]]
Dato: en esta Misa se pueden presentar ofrendas para los pobres. En Ecuador es tradición visitar varios monumentos esa noche.$t$,
  "prayer" = $t$Jesús, en la noche en que ibas a ser entregado
tomaste el pan y te diste por entero.
Gracias por la Eucaristía y por los sacerdotes.
Tú te arrodillaste con una jarra y una toalla:
enséñame a lavar pies sin buscar aplausos.
Que no me duerma cuando me pides velar.
Tú me amaste hasta el extremo: enséñame a amar así. Amén.$t$,
  "purpose" = $t$Visita hoy a Jesús en el Santísimo (aunque sean cinco minutos), agradece por un sacerdote que conozcas y anota la hora de la Misa de la Cena del Señor del jueves 25 de marzo.$t$,
  "source" = $t$Éxodo 12,1-8.11-14 · 1 Corintios 11,23-26 · Juan 13,1-15 · Mateo 26,36-46$t$,
  "journalPrompt" = $t$¿A quién me cuesta «lavarle los pies»: servirle, perdonarle o quedarme a su lado?$t$,
  "teaser" = $t$Mañana Vale te enseña cómo estar ante la cruz el Viernes Santo: el único día del año sin Misa.$t$,
  "questions" = $q$[{"id":"d36q1","type":"truefalse","prompt":"La Cuaresma termina antes de la Misa de la Cena del Señor del Jueves Santo, y con esa Misa empieza el Triduo Pascual.","options":["Verdadero","Falso"],"correctIndex":0,"explanation":"Verdadero. El Triduo va de la Misa vespertina del Jueves Santo a las vísperas del Domingo de Pascua."},{"id":"d36q2","prompt":"¿Qué instituyó Jesús en la Última Cena?","options":["La Eucaristía y el sacerdocio","El bautismo y la confirmación","El matrimonio","La unción de los enfermos"],"correctIndex":0,"explanation":"«Esto es mi cuerpo… hagan esto en memoria mía»: Jesús nos deja la Eucaristía y el sacerdocio (Catecismo 1337)."},{"id":"d36q3","type":"fill","prompt":"«Ámense unos a otros como yo los he ___» (Jn 13,34).","options":["perdonado","amado","llamado"],"correctIndex":1,"explanation":"Es el mandamiento nuevo, que Jesús da después de lavar los pies a sus discípulos."},{"id":"d36q4","prompt":"¿Qué pasa al final de la Misa del Jueves Santo?","options":["Hay procesión de ramos","Se traslada el Santísimo al monumento y se adora","Se bendice el fuego nuevo","Se canta el Aleluya"],"correctIndex":1,"explanation":"No hay bendición final: el Santísimo se lleva al monumento, se despoja el altar y velamos con Jesús."}]$q$::jsonb,
  "updatedAt" = now()
WHERE "id" = 'c0a5e5a0-2027-4000-8000-000000000136';

-- Día 37
UPDATE "fiesta_days" SET
  "dialogue" = $d$Vale: Hoy toca lo más duro. El Viernes Santo no hay Misa en todo el mundo.
Mati: ¿En serio? ¿Ni una? ¿Y entonces qué se hace?
Vale: En la tarde, la celebración de la Pasión. Empieza en total silencio.
Vale: El sacerdote se postra en el suelo. Nadie canta. Solo silencio.
Mati: Uf… eso impresiona. ¿Y luego?
Vale: Se lee la Pasión según San Juan y se reza por todo el mundo.
Vale: Después se muestra la cruz: «Miren el árbol de la cruz». Y la adoramos.
Quiz: ¿Qué NO se celebra el Viernes Santo? | La adoración de la cruz | *La Misa | La comunión
Mati: ¿Y se comulga? Si no hay Misa…
Vale: Sí, con las hostias consagradas el jueves y guardadas en el monumento.
Mati: ¿Y el ayuno? Yo siempre me olvido 😬
Vale: Ayuno de 18 a 59 años y abstinencia de carne desde los 14.
Quiz: ¿Desde qué edad obliga la abstinencia de carne? | Desde los 7 | *Desde los 14 | Desde los 18
Vale: Y silencio: menos música, menos redes. Vía Crucis, Siete Palabras…
Mati: En Quito mi familia va a ver a Jesús del Gran Poder, con los cucuruchos.
Vale: Lindo, si lo vives rezando. Mañana: el Sábado Santo y la Vigilia 🔥$d$,
  "pillars" = $p$Escritura: Jn 19,28-30: «Tengo sed»… «Todo está cumplido»
Magisterio: Catecismo 616: el amor «hasta el extremo» da a la cruz su valor redentor
Tradición: Los Improperios, «Pueblo mío, ¿qué te he hecho?», canto antiguo de la adoración de la cruz$p$,
  "gesture" = 'cruz',
  "title" = $t$Viernes Santo: cómo estar ante la cruz$t$,
  "theme" = $t$El Viernes Santo es el único día del año en que no se celebra la Misa en ninguna parte del mundo. La Iglesia se queda en silencio ante su Señor muerto. ¿Cómo se está ante la cruz?

La celebración de la Pasión

Se hace por la tarde, cerca de las tres, la hora en que murió Jesús. Tiene estos momentos:

1. Silencio: el sacerdote se postra en el suelo y todos oran en silencio.

2. Palabra: se escucha la Pasión según San Juan (Jn 18,1–19,42).

3. Oración universal: la Iglesia reza por todos: el Papa, los que no creen, los gobernantes, los que sufren.

4. Adoración de la cruz y comunión: se muestra la cruz («Miren el árbol de la cruz…») y cada uno pasa a besarla o a hacer una reverencia. Luego se comulga con las hostias consagradas el jueves.

Ayuno, abstinencia y silencio

Ayuno de 18 a 59 años (una sola comida completa) y abstinencia de carne desde los 14; los enfermos están dispensados. Apaga el ruido: menos redes, más oración.

Otras formas de acompañar

El Vía Crucis, el sermón de las Siete Palabras y, en Quito, la procesión de Jesús del Gran Poder, con cucuruchos y verónicas. Vívelas rezando, no como espectáculo.

Por qué miramos la cruz

Jesús no muere por accidente: entrega libremente su vida por amor a todos (Catecismo 613-618).

Frase para guardar en el corazón: «Todo está cumplido» (Jn 19,30)

[[mas]]
Dato: las Siete Palabras son las frases de Jesús en la cruz, desde «Padre, perdónalos» hasta «En tus manos encomiendo mi espíritu».$t$,
  "prayer" = $t$Jesús crucificado, me quedo en silencio ante ti.
Tú no huiste: entregaste tu vida por amor.
Cuando bese tu cruz, quiero decirte gracias.
Que mi ayuno sea amor y no solo hambre,
que mi silencio sea oración y no aburrimiento.
Te encomiendo a los que cargan cruces pesadas:
los enfermos, los pobres, los que están solos.
María, al pie de la cruz, enséñame a quedarme. Amén.$t$,
  "purpose" = $t$Anota la hora de la celebración de la Pasión y del Vía Crucis de tu parroquia para el viernes 26 de marzo; hoy ofrece un ayuno pequeño (un antojo o una hora sin redes) por alguien que sufre.$t$,
  "source" = $t$Isaías 52,13–53,12 · Hebreos 4,14-16; 5,7-9 · Juan 18,1–19,42$t$,
  "journalPrompt" = $t$Cuando mire la cruz el Viernes Santo, ¿qué le quiero decir a Jesús y qué herida quiero dejar a sus pies?$t$,
  "teaser" = $t$Mañana es viernes de San José y terminamos el Vía Crucis. Después: el silencio del sábado y la noche más santa del año.$t$,
  "questions" = $q$[{"id":"d37q1","type":"truefalse","prompt":"El Viernes Santo no se celebra la Misa, sino la celebración de la Pasión del Señor.","options":["Verdadero","Falso"],"correctIndex":0,"explanation":"Verdadero. La Iglesia escucha la Pasión, ora por el mundo, adora la cruz y comulga con las hostias consagradas el Jueves Santo."},{"id":"d37q2","prompt":"¿Qué relato de la Pasión se lee cada Viernes Santo?","options":["Según San Marcos","Según San Juan","Según San Mateo","Según San Lucas"],"correctIndex":1,"explanation":"El Viernes Santo siempre se lee la Pasión según San Juan (Jn 18,1–19,42)."},{"id":"d37q3","type":"fill","prompt":"El Viernes Santo, el ayuno obliga de los 18 a los ___ años.","options":["50","59","65"],"correctIndex":1,"explanation":"Ayuno de 18 a 59 años y abstinencia de carne desde los 14. Los enfermos están dispensados."},{"id":"d37q4","prompt":"¿Cómo empieza la celebración de la Pasión?","options":["Con cantos de alegría","Con el sacerdote postrado en silencio","Con la bendición del fuego","Con la procesión de ramos"],"correctIndex":1,"explanation":"La postración en silencio expresa el dolor y la adoración de la Iglesia ante su Señor muerto."}]$q$::jsonb,
  "updatedAt" = now()
WHERE "id" = 'c0a5e5a0-2027-4000-8000-000000000137';

-- Día 38 (viernes 19 de marzo, San José; Vía Crucis: estaciones 13 y 14)
UPDATE "fiesta_days" SET
  "dialogue" = $d$Mati: Hoy es San José y último viernes de Vía Crucis. Dos Josés, Vale.
Vale: ¿Dos? Yo conozco a uno, el esposo de María.
Mati: El otro es José de Arimatea: pidió el cuerpo de Jesús y lo sepultó.
Mati: Estación 13: bajan a Jesús de la cruz. Estación 14: lo sepultan.
Vale: ¿Y el Sábado Santo qué se hace? ¿Nada?
Mati: De día no hay Misa. Silencio junto al sepulcro, con María.
Vale: Silencio… ¿y Jesús estaba «muerto y ya»?
Mati: Murió de verdad y bajó a los infiernos: fue a liberar a los justos.
Quiz: ¿Hay Misa durante el día del Sábado Santo? | Sí, al mediodía | *No, es día de silencio | Solo en la catedral
Vale: ¿Y cuándo llega la fiesta?
Mati: En la noche: la Vigilia Pascual, «la madre de todas las vigilias».
Mati: Cuatro partes: fuego y cirio, Palabra, bautismo y Eucaristía.
Quiz: ¿Cuál es la primera parte de la Vigilia Pascual? | La comunión | *El fuego nuevo y el cirio | El bautismo
Vale: ¡Ahí uso mi vela del oasis y el agua bendita! 🕯️💧
Mati: Sí: renovamos las promesas del bautismo. «Renuncio», «creo».
Mati: Mañana Vale nos lleva ante la tumba vacía. ¡Pascua! ☀️$d$,
  "pillars" = $p$Escritura: Mc 15,42-47: José de Arimatea sepulta a Jesús
Magisterio: Catecismo 631-635: Cristo descendió a los infiernos
Tradición: Homilía antigua del Sábado Santo: «Un gran silencio reina hoy en la tierra»$p$,
  "gesture" = 'vigilia',
  "title" = $t$Sábado Santo y la Vigilia Pascual$t$,
  "theme" = $t$Hoy es San José. En la Pasión aparece otro José, el de Arimatea: uno recibió a Jesús en brazos al nacer; el otro, al morir. Terminamos el Vía Crucis. Por ser solemnidad, hoy no obliga la abstinencia.

13 Jesús es bajado de la cruz

José de Arimatea se atreve a pedir a Pilato el cuerpo de Jesús (Mc 15,43). La tradición contempla a María recibiendo a su Hijo en brazos.
Te adoramos, oh Cristo, y te bendecimos. / Porque por tu santa cruz redimiste al mundo.

14 Jesús es sepultado

Lo envuelven en una sábana, lo ponen en un sepulcro excavado en la roca y hacen rodar una piedra a la entrada (Mc 15,46).
Te adoramos, oh Cristo, y te bendecimos. / Porque por tu santa cruz redimiste al mundo.

Sábado Santo: silencio con María

Durante el día no hay Misa. La Iglesia espera junto al sepulcro, con María. Jesús murió de verdad y «descendió a los infiernos»: fue a abrir las puertas del cielo a los justos que lo esperaban (Catecismo 631-635).

La Vigilia Pascual

San Agustín la llamó «la madre de todas las santas vigilias». Tiene cuatro partes: el fuego nuevo, el cirio y el Pregón; la Palabra, con el Gloria y el regreso del Aleluya; la liturgia bautismal, donde renovamos las promesas del bautismo; y la Eucaristía de la Resurrección.

Frase para guardar en el corazón: «Un gran silencio reina hoy en la tierra» (Homilía antigua del Sábado Santo)

[[mas]]
En grupo: pónganse de acuerdo para ir juntos a la Vigilia con su vela.$t$,
  "prayer" = $t$San José, hombre del silencio y de la obediencia,
y José de Arimatea, que tuviste valor para pedir su cuerpo:
enséñenme a cuidar a Jesús cuando todo parece perdido.
Jesús, puesto en el sepulcro,
baja también a mis lugares oscuros.
María, que esperaste con fe el Sábado Santo,
enséñame a esperar en silencio.
Que en la Vigilia renueve mi bautismo con alegría. Amén.$t$,
  "purpose" = $t$Haz hoy un servicio silencioso por quien te cuida como José cuidó a Jesús, y averigua la fecha de tu bautismo para agradecerla en la Vigilia Pascual.$t$,
  "source" = $t$Mateo 1,16.18-21.24 · Marcos 15,42-47 · Vía Crucis, estaciones 13 y 14 · Romanos 6,3-5$t$,
  "journalPrompt" = $t$¿Qué parte de mi vida está todavía «en Sábado Santo», esperando en silencio que Jesús la resucite?$t$,
  "teaser" = $t$Mañana Vale te lleva ante el sepulcro vacío: ¿qué esperamos en la Pascua y a qué nos llama?$t$,
  "questions" = $q$[{"id":"d38q1","prompt":"¿Quién pidió a Pilato el cuerpo de Jesús para sepultarlo?","options":["San José de Nazaret","José de Arimatea","Pedro","Lázaro"],"correctIndex":1,"explanation":"José de Arimatea se atrevió a pedir el cuerpo y lo puso en un sepulcro excavado en la roca (Mc 15,43-46)."},{"id":"d38q2","type":"truefalse","prompt":"Durante el día del Sábado Santo no se celebra Misa: es día de silencio junto al sepulcro, con María.","options":["Verdadero","Falso"],"correctIndex":0,"explanation":"Verdadero. La fiesta llega de noche, con la Vigilia Pascual."},{"id":"d38q3","type":"fill","prompt":"San Agustín llamó a la Vigilia Pascual «la ___ de todas las santas vigilias».","options":["madre","reina","hermana"],"correctIndex":0,"explanation":"Es la celebración más importante del año: la noche en que Cristo pasó de la muerte a la vida."},{"id":"d38q4","prompt":"¿En qué parte de la Vigilia renovamos las promesas del bautismo?","options":["En el fuego nuevo","En la liturgia bautismal","En la comunión","En la procesión final"],"correctIndex":1,"explanation":"Se bendice el agua, se bautiza a los nuevos cristianos y todos renunciamos al mal y profesamos la fe."}]$q$::jsonb,
  "updatedAt" = now()
WHERE "id" = 'c0a5e5a0-2027-4000-8000-000000000138';

-- Día 39
UPDATE "fiesta_days" SET
  "dialogue" = $d$Vale: Mañana es Ramos, pero hoy quiero que miremos más lejos: la Pascua ☀️
Mati: ¿Ya? Si todavía ni llegamos a Jerusalén.
Vale: Por eso. Para aguantar la cruz hay que saber a dónde lleva el camino.
Vale: El domingo, unas mujeres van al sepulcro y lo encuentran vacío.
Mati: ¿Y no se lo robaron? Eso dice un compañero del cole.
Vale: Lo vieron vivo: Magdalena, Pedro, los Doce, más de 500 hermanos.
Vale: San Pablo dice: si Cristo no resucitó, nuestra fe no sirve de nada.
Quiz: Según 1 Co 15,14, sin la Resurrección la fe es… | Más fácil | *Vana | Igual
Mati: Ok, pero… ¿yo qué espero? ¿Flotar en una nube con arpa? 😅
Vale: No. Esperamos resucitar con Cristo, en cuerpo y alma, con Él para siempre.
Mati: ¿Y la Pascua es solo un domingo?
Vale: No: son 50 días como un gran domingo, hasta Pentecostés, el 16 de mayo.
Quiz: ¿Cuántos días dura el tiempo de Pascua? | 7 días | 40 días | *50 días
Mati: ¿Y qué hacemos en esos 50 días?
Vale: Vivir como resucitados: alegría, misión y caridad con los pobres.
Vale: Prepara tu ramo: mañana entramos a Jerusalén. ¡Hosanna! 🌿$d$,
  "pillars" = $p$Escritura: 1 Co 15,14: «Si Cristo no resucitó, vana es nuestra predicación y vana su fe»
Magisterio: Catecismo 638 y 988-1004: la Resurrección de Cristo y la nuestra
Tradición: San Atanasio: los cincuenta días de Pascua son «un gran domingo»$p$,
  "gesture" = 'sepulcro',
  "title" = $t$Pascua: ¿qué esperamos?$t$,
  "theme" = $t$Imagina que todo el camino de la Cuaresma terminara en una tumba cerrada. No tendría sentido. Por eso, antes de entrar a Jerusalén, miramos la meta: la tumba vacía.

El centro de la fe

El primer día de la semana, las mujeres van al sepulcro y lo encuentran vacío. Pedro y el otro discípulo corren, ven las vendas en el suelo y creen (Jn 20,1-9). Luego Jesús se aparece a María Magdalena, a los apóstoles y a más de quinientos hermanos (1 Co 15,3-8). San Pablo lo dice claro: «Si Cristo no resucitó, vana es nuestra predicación y vana también su fe» (1 Co 15,14). La Resurrección es la verdad culminante de nuestra fe (Catecismo 638).

Qué esperamos

No esperamos volver a esta misma vida ni ser espíritus flotando. Esperamos resucitar con Cristo: al final de los tiempos, nuestro cuerpo será transformado y viviremos con Dios para siempre (Catecismo 988-1004).

Cincuenta días de fiesta

La Pascua no es un solo domingo: son cincuenta días celebrados con alegría, «como un gran domingo», hasta Pentecostés, que en 2027 es el 16 de mayo.

A qué estamos llamados

A vivir como resucitados: con una alegría que se nota, anunciando a Jesús y sirviendo a los pobres, porque en ellos lo encontramos vivo.

Frase para guardar en el corazón: «¿Por qué buscan entre los muertos al que está vivo?» (Lc 24,5)

[[mas]]
En grupo: piensen una obra de caridad para la semana de Pascua, como visitar a alguien que está solo.$t$,
  "prayer" = $t$Jesús resucitado, tú venciste la muerte
y dejaste vacía la tumba.
Cuando todo me parezca cerrado,
recuérdame que la piedra ya fue corrida.
Que no viva como si estuviera muerto,
sino con la alegría de los que te han visto vivo.
Hazme testigo tuyo en mi casa, en mi colegio y entre los pobres.
¡Aleluya! Amén.$t$,
  "purpose" = $t$Prepara hoy tu ramo para mañana y uno extra para alguien que no pueda ir, y escribe una obra de caridad concreta que harás en la semana de Pascua.$t$,
  "source" = $t$Juan 20,1-9 · 1 Corintios 15,3-8.14 · Lucas 24,1-8$t$,
  "journalPrompt" = $t$¿Vivo como alguien que espera resucitar con Cristo? ¿Qué cambiaría en mi vida si lo creyera de verdad?$t$,
  "teaser" = $t$Mañana es la meta y Domingo de Ramos: ramo en mano, la mochila completa y tu plan para la Semana Santa. ¡Hosanna!$t$,
  "questions" = $q$[{"id":"d39q1","type":"fill","prompt":"«Si Cristo no resucitó, vana es nuestra predicación y vana también su ___» (1 Co 15,14).","options":["fe","esperanza","Iglesia"],"correctIndex":0,"explanation":"La Resurrección es el centro de nuestra fe: sin ella, todo lo demás perdería su sentido (Catecismo 638)."},{"id":"d39q2","prompt":"¿Qué encontraron las mujeres el primer día de la semana?","options":["El sepulcro cerrado y vigilado","El sepulcro vacío","A Jesús todavía muerto","A los apóstoles escondidos"],"correctIndex":1,"explanation":"El sepulcro vacío y, después, los encuentros con Jesús resucitado convirtieron a los discípulos en testigos."},{"id":"d39q3","type":"truefalse","prompt":"El tiempo de Pascua dura solo el Domingo de Resurrección.","options":["Verdadero","Falso"],"correctIndex":1,"explanation":"Falso. Son cincuenta días, celebrados como «un gran domingo», hasta Pentecostés (16 de mayo de 2027)."},{"id":"d39q4","prompt":"¿Qué esperamos los cristianos?","options":["Reencarnarnos en otra vida","Resucitar con Cristo y vivir con Dios para siempre","Ser espíritus sin cuerpo","Que todo termine con la muerte"],"correctIndex":1,"explanation":"Creemos en la resurrección de la carne: Cristo resucitado nos resucitará (Catecismo 988-1004)."}]$q$::jsonb,
  "updatedAt" = now()
WHERE "id" = 'c0a5e5a0-2027-4000-8000-000000000139';

-- Día 40 (meta: Domingo de Ramos)
UPDATE "fiesta_days" SET
  "dialogue" = $d$Mati: ¡Llegamos, Vale! Jerusalén. Domingo de Ramos 🌿
Vale: 40 días… Empezamos con ceniza y terminamos con un ramo.
Mati: Y este ramo, el otro año, será ceniza. El camino se cierra en círculo.
Vale: Hoy vivo lo que me explicaste: bendición, procesión y Pasión.
Mati: Se lee Marcos 11, la entrada en Jerusalén, y la Pasión según San Marcos.
Quiz: ¿Qué relato de la Pasión se lee hoy? | Según San Juan | *Según San Marcos | Según San Mateo
Vale: Mira la mochila: ¡está completa! Pero… ¿para qué tanto objeto?
Mati: Es tu kit de Semana Santa. Pan: la Eucaristía del Jueves.
Mati: Rollo: escuchar la Pasión. Agua: renovar las promesas del bautismo.
Mati: Vela: la Vigilia. Jarra y toalla: lavar pies. Palma: hoy.
Quiz: ¿Qué objeto recuerda el lavatorio del Jueves Santo? | La vela | *La jarra y la toalla | La palma
Vale: Se acaba el camino de 40 días… y me da pena.
Mati: No se acaba nada: hoy empieza la semana más santa del año.
Vale: Entonces armo mi plan: qué día, a qué hora y con quién.
Mati: Eso. Y no lo vivas solo: invita a tu familia o a tu grupo JMV.
Vale: ¡Hosanna! Nos vemos en el Cenáculo el jueves 🍞$d$,
  "pillars" = $p$Escritura: Mc 11,9-10 y Flp 2,8-9: el Rey aclamado se humilla hasta la cruz
Magisterio: Catecismo 560: con el Domingo de Ramos la liturgia abre la Semana Santa
Tradición: Diario de Egeria (s. IV): en Jerusalén bajaban del monte de los Olivos con ramos$p$,
  "gesture" = 'plan',
  "title" = $t$¡Hosanna! Hoy empieza la Semana Santa$t$,
  "theme" = $t$¡Llegaste! Cuarenta días después de la ceniza, hoy tienes un ramo en la mano. El camino de 40 días termina aquí, pero lo más importante apenas empieza: hoy se abre la Semana Santa.

Hoy vives lo que aprendiste

La bendición de los ramos y la procesión con «Hosanna» («¡sálvanos!»), recordando a Jesús que entra humilde en un burrito (Mc 11,1-10). Luego, en la Misa, la Pasión según San Marcos (Mc 14,1–15,47): el Rey aclamado es el Rey que da la vida. Lleva tu ramo a casa y ponlo junto a una cruz.

Tu mochila: el kit de Semana Santa

🍞 Pan del camino: la Eucaristía del Jueves Santo.
📜 Rollo de la Palabra: escuchar la Pasión.
💧 Agua bendita: renovar las promesas del bautismo.
🕯️ Vela de la Vigilia: el cirio pascual.
🫗 Jarra y toalla: el lavatorio, servir como Jesús.
🌿 Palma: hoy, aclamar a tu Rey.

Tu plan para la semana

Lunes a Miércoles Santo: confesión, silencio, menos pantalla.
Jueves Santo (25 de marzo): Misa de la Cena del Señor y adoración ante el monumento.
Viernes Santo (26): celebración de la Pasión, ayuno, abstinencia y silencio.
Sábado Santo (27): silencio con María; en la noche, la Vigilia Pascual.
Domingo de Pascua (28): ¡Cristo ha resucitado! Cincuenta días de alegría hasta Pentecostés.

Frase para guardar en el corazón: «¡Hosanna! Bendito el que viene en nombre del Señor» (Mc 11,9)

[[mas]]
En grupo: escriban en una cartulina a qué celebraciones irán juntos y recen un Avemaría pidiendo a María que los acompañe hasta la tumba vacía.$t$,
  "prayer" = $t$Jesús, Rey humilde montado en un burrito,
hoy te recibo con mi ramo en alto.
No quiero gritar «Hosanna» el domingo
y dejarte solo el viernes.
Gracias por estos 40 días y por todo lo que llevo en la mochila.
Llévame contigo al Cenáculo, a la cruz y a la tumba vacía.
María, acompáñame en esta Semana Santa.
¡Hosanna! ¡Bendito el que viene en nombre del Señor! Amén.$t$,
  "purpose" = $t$Participa hoy en la bendición de ramos, la procesión y la Misa; lleva el ramo extra a quien no pudo ir y, al volver a casa, escribe tu plan de Semana Santa junto a la cruz.$t$,
  "source" = $t$Marcos 11,1-10 · Isaías 50,4-7 · Filipenses 2,6-11 · Marcos 14,1–15,47$t$,
  "journalPrompt" = $t$Al terminar estos 40 días, ¿qué le prometo a Jesús para esta Semana Santa y qué quiero que siga creciendo en mí en la Pascua?$t$,
  "teaser" = $t$Lo que viene ya no es un nivel: es la Semana Santa de verdad. Nos vemos en el Cenáculo el jueves… y ante la tumba vacía el domingo.$t$,
  "questions" = $q$[{"id":"d40q1","prompt":"¿Qué significa la palabra hebrea «Hosanna»?","options":["Paz a ustedes","¡Sálvanos!","Así sea","Rey de reyes"],"correctIndex":1,"explanation":"Hosanna es una súplica, «¡sálvanos!», que se volvió grito de alabanza. La repetimos en cada Misa, en el Santo."},{"id":"d40q2","type":"fill","prompt":"En el Domingo de Ramos de 2027 se lee la Pasión según San ___.","options":["Juan","Marcos","Lucas"],"correctIndex":1,"explanation":"2027 es ciclo B: se lee la Pasión según San Marcos (Mc 14,1–15,47)."},{"id":"d40q3","type":"truefalse","prompt":"El Triduo Pascual empieza hoy, Domingo de Ramos.","options":["Verdadero","Falso"],"correctIndex":1,"explanation":"Falso. Hoy empieza la Semana Santa; el Triduo comienza el Jueves Santo con la Misa de la Cena del Señor."},{"id":"d40q4","prompt":"¿Qué se hace con el ramo bendecido?","options":["Se tira a la basura","Se guarda junto a una cruz y el año siguiente se quema para la ceniza","Se usa como amuleto de buena suerte","Se vende después de Misa"],"correctIndex":1,"explanation":"Es un signo bendecido que nos recuerda a Cristo Rey; el camino de la Cuaresma empieza y termina con el mismo signo."}]$q$::jsonb,
  "pieceName" = $t$Palma$t$, "pieceIcon" = '🌿',
  "photoChallenge" = $t$Fotografía tu ramo bendecido junto a la cruz de tu casa, con tu plan de Semana Santa escrito al lado. Sin rostros ni datos personales: que hablen el ramo y la cruz.$t$,
  "updatedAt" = now()
WHERE "id" = 'c0a5e5a0-2027-4000-8000-000000000140';
