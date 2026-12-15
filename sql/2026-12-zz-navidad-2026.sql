-- Novena de Navidad 2026: «Novena de Navidad: arma tu pesebre». Del 16 al 24 de diciembre y la Navidad el 25.
-- Cada día se gana una figura del pesebre (capas SVG en jmv_ecuador_web/public/fiestas/navidad).
-- Idempotente. La fiesta queda OCULTA: se publica desde el admin (Fiestas → General).

INSERT INTO "fiestas" ("id", "slug", "title", "subtitle", "feastDate", "intro", "dailyPrayers", "published",
  "symbolKind", "symbolName", "symbolImage", "pieceWord", "piecesWord", "sequential", "openAll") VALUES
  ('c0a5e5a0-2026-4000-8000-0000000000aa', 'navidad-2026', 'Novena de Navidad: arma tu pesebre', 'Del 16 al 24 de diciembre · y la Navidad el 25', '2026-12-25',
   'Faltan nueve días para Navidad y queremos vivirlos de verdad. Esta novena es para ti: cada día lees una reflexión corta, rezas, respondes unas preguntas y eliges un propósito para servir como vicentino. Y cada día ganas una figura para armar tu pesebre: el establo, la estrella, los pastores, José, María… hasta que el 25 llegue el Niño Jesús. Vívela solo, en familia o con tu grupo JMV. Prepara el corazón como María: con silencio, con fe y con ganas de amar a quienes más lo necesitan.', 'Dios Padre bueno, que tanto amaste al mundo
que nos diste a tu Hijo hecho niño y pobre:
aquí estamos, con lo que somos y con lo que traemos.
Jesús, que naciste en un establo,
haz de nuestro corazón un lugar sencillo donde quieras quedarte.
Espíritu Santo, enciende en nosotros la luz de la estrella
para no perder el camino que lleva a Belén.
Danos ojos para verte en los pobres,
manos para servir y voz para anunciar tu alegría.
Que en nuestras familias haya paz, perdón y pan compartido.
María, Madre que esperaste en silencio,
enséñanos a preparar la Navidad como tú.
Oh María sin pecado concebida, ruega por nosotros que recurrimos a ti.
Amén.', false,
   'layers', 'pesebre', '/fiestas/navidad/0-base.svg', 'figura', 'figuras', false, false)
ON CONFLICT ("id") DO NOTHING;

INSERT INTO "fiesta_days" ("id", "fiestaId", "dayNumber", "date", "label", "title", "piece", "pieceName", "layerImage",
  "theme", "prayer", "purpose", "source", "questions", "published") VALUES (
  'c0a5e5a0-2026-4000-8000-000000000201', 'c0a5e5a0-2026-4000-8000-0000000000aa', 1, '2026-12-16', 'Día 1', 'Dios eligió un establo (y quiere tu corazón)', 'capa-1-establo', 'El establo',
  '/fiestas/navidad/1-establo.svg',
  'Imagínate que tienes que recibir a la persona más importante del mundo. Limpias, decoras, preparas lo mejor. Pues Dios, cuando vino, no eligió un palacio: eligió un establo. Un lugar pobre, con olor a animales, donde nadie quería quedarse.

Empieza la novena

Desde hoy y hasta el 24 vamos a vivir nueve días preparando el corazón como María, que esperó a Jesús con fe y en silencio. En Ecuador la novena es cosa de familia: nos reunimos alrededor del nacimiento, rezamos juntos, cantamos villancicos con panderetas y no faltan los aguinaldos para los más pequeños. Esta vez, además, cada día vas a ganar una figura para armar tu propio pesebre. Hoy empezamos por la base: el establo.

¿Por qué un establo?

San Lucas cuenta que María dio a luz a su hijo, lo envolvió en pañales y lo acostó en un pesebre, porque no había lugar para ellos en la posada (Lc 2,7). Dios no se impuso: entró por la puerta de atrás, por donde entran los pobres. Por eso san Vicente de Paúl decía: «Los pobres son nuestros amos y señores». Quien busca a Jesús lo encuentra donde está lo pequeño.

Tu corazón también puede parecer un establo: desordenado, con cosas que no te gustan. A Jesús no le asusta. Solo te pide que le hagas un lugar.

Frase para guardar en el corazón: No había lugar para ellos en la posada (Lc 2,7). Que en mi corazón sí lo haya.

[[mas]]
¿Sabías que la novena que rezan muchas familias de Ecuador y Colombia nació en el siglo XVIII de la pluma de un fraile franciscano quiteño, fray Fernando de Jesús Larrea? Dinámica: cada uno escribe en un papel una cosa que hoy «ocupa la posada» de su corazón (el rencor, la prisa, el celular, el orgullo) y lo deja al pie del pesebre del grupo, como ofrenda para soltarla durante estos nueve días.',
  'Jesús, tú elegiste un establo para nacer.
No buscaste lujo ni aplausos: buscaste un lugar abierto.
Hoy te abro mi corazón tal como está,
con su desorden, sus heridas y sus ganas de amar.
Entra y quédate en mi casa, en mi familia, en mi grupo.
Enséñame a encontrarte en los lugares pobres
y en las personas que nadie quiere recibir.
Amén.',
  'Ordena y limpia, sin que nadie te lo pida, el rincón de tu casa donde se rezará la novena o estará el nacimiento, y ofrécelo a Jesús como tu establo.', 'Lucas 2,1-7',
  '[{"id":"n01q1","prompt":"Según el Evangelio de Lucas, ¿por qué María acostó a Jesús en un pesebre?","options":["Porque así nacían los reyes de Israel","Porque no había lugar para ellos en la posada","Porque los pastores se lo pidieron","Porque José era el dueño del establo"],"correctIndex":1,"explanation":"Lucas 2,7 dice que no había lugar para ellos en la posada. Dios entra en la historia por la puerta de los pobres: no exige un palacio, se conforma con el lugar que le hacemos."},{"id":"n01q2","type":"truefalse","prompt":"Una novena es un tiempo de oración de nueve días; la novena de Navidad se reza del 16 al 24 de diciembre.","options":["Verdadero","Falso"],"correctIndex":0,"explanation":"Verdadero. «Novena» viene del latín novem, nueve. A menudo se la relaciona con los días en que María y los apóstoles perseveraron juntos en oración esperando al Espíritu Santo (Hch 1,14). La de Navidad nos prepara para la Nochebuena."},{"id":"n01q3","prompt":"¿Qué frase de san Vicente de Paúl nos recuerda que Jesús quiso estar con los pobres?","options":["«Ora y trabaja»","«Todo por amor, nada por la fuerza»","«Los pobres son nuestros amos y señores»"],"correctIndex":2,"explanation":"San Vicente de Paúl enseñó a ver a los pobres como «nuestros amos y señores», porque en ellos está Cristo. «Ora y trabaja» es el lema benedictino, y «Todo por amor, nada por la fuerza» se atribuye a san Francisco de Sales."}]'::jsonb, true)
ON CONFLICT ("id") DO NOTHING;

INSERT INTO "fiesta_days" ("id", "fiestaId", "dayNumber", "date", "label", "title", "piece", "pieceName", "layerImage",
  "theme", "prayer", "purpose", "source", "questions", "published") VALUES (
  'c0a5e5a0-2026-4000-8000-000000000202', 'c0a5e5a0-2026-4000-8000-0000000000aa', 2, '2026-12-17', 'Día 2', 'Una estrella para no perder el camino', 'capa-2-estrella', 'La estrella',
  '/fiestas/navidad/2-estrella.svg',
  '¿Cuántas veces al día abres el GPS o le preguntas al celular cómo llegar a algún lado? Hace dos mil años, unos sabios de Oriente no tenían mapas en el teléfono: tenían una estrella. Y la siguieron hasta encontrar a un Niño.

La estrella de los Magos

San Mateo cuenta que unos magos llegaron a Jerusalén preguntando dónde estaba el rey de los judíos que acababa de nacer: «Hemos visto su estrella en el Oriente y venimos a adorarlo» (Mt 2,2). La estrella iba delante de ellos hasta detenerse sobre el lugar donde estaba el Niño, y al verla se llenaron de una inmensa alegría (Mt 2,9-10). Siglos antes, un profeta ya había anunciado que una estrella saldría de Jacob (Nm 24,17).

Oh Sabiduría

Desde hoy la Iglesia reza las antífonas «Oh»: siete invocaciones a Jesús, una por día, hasta el 23. La de hoy lo llama Sabiduría que salió de la boca del Altísimo y que lo ordena todo con firmeza y suavidad, y le pide que venga a mostrarnos el camino. Jesús es esa luz que orienta: no te quita la libertad, te muestra por dónde ir.

También tú puedes ser estrella para otros. San Vicente y santa Luisa de Marillac encendieron una luz que todavía guía a miles de personas hacia los pobres. Una palabra de ánimo, un mensaje a tiempo o un ejemplo coherente pueden llevar a alguien hasta Jesús.

Frase para guardar en el corazón: «Hemos visto su estrella y venimos a adorarlo» (Mt 2,2).

[[mas]]
Dato: las antífonas «Oh» se cantan en las Vísperas del 17 al 23 de diciembre, antes del Magníficat. Si se toman sus títulos en latín desde el último hasta el primero (Emmanuel, Rex, Oriens, Clavis, Radix, Adonai, Sapientia), las iniciales forman ERO CRAS: «mañana estaré». Dinámica: cada uno piensa en una persona que fue «estrella» en su camino de fe y le escribe hoy un mensaje para darle las gracias.',
  'Jesús, Sabiduría de Dios,
tú conoces el camino aunque yo me pierda.
Cuando todo se vea oscuro, sé mi estrella.
Que no me distraigan tantas luces que se apagan rápido.
Hazme luz para mis amigos y mi familia,
y llévame, como a los Magos, hasta donde estás.
Amén.',
  'Envía hoy un mensaje de ánimo a alguien que esté pasando un momento difícil, o de gratitud a quien haya sido «estrella» en tu camino de fe.', 'Mateo 2,1-11 · Números 24,17',
  '[{"id":"n02q1","type":"truefalse","prompt":"Según el Evangelio de Mateo, la estrella iba delante de los Magos y se detuvo sobre el lugar donde estaba el Niño.","options":["Verdadero","Falso"],"correctIndex":0,"explanation":"Verdadero. Mateo 2,9-10 cuenta que la estrella los precedía hasta detenerse sobre el lugar donde estaba el Niño, y que al verla se llenaron de inmensa alegría. Dios guía a quien lo busca con sinceridad."},{"id":"n02q2","prompt":"Las antífonas «Oh» se rezan en Vísperas del 17 al 23 de diciembre. ¿Con qué título llama a Jesús la del 17?","options":["Oh Emmanuel","Oh Llave de David","Oh Sabiduría","Oh Sol naciente"],"correctIndex":2,"explanation":"La primera antífona, la del 17 de diciembre, es «Oh Sabiduría». Le pide a Jesús, la Sabiduría del Padre, que venga a mostrarnos el camino. La última, la del 23, es «Oh Emmanuel»."},{"id":"n02q3","prompt":"Si se leen los títulos latinos de las antífonas «Oh» desde la última hasta la primera, sus iniciales forman una frase. ¿Cuál?","options":["LUX MUNDI: «luz del mundo»","ERO CRAS: «mañana estaré»","AVE MARIA: «Dios te salve, María»"],"correctIndex":1,"explanation":"Emmanuel, Rex, Oriens, Clavis, Radix, Adonai, Sapientia: E-R-O C-R-A-S, «mañana estaré». Una lectura tradicional que suena como la respuesta de Jesús a nuestro «¡ven!» a las puertas de la Navidad."}]'::jsonb, true)
ON CONFLICT ("id") DO NOTHING;

INSERT INTO "fiesta_days" ("id", "fiestaId", "dayNumber", "date", "label", "title", "piece", "pieceName", "layerImage",
  "theme", "prayer", "purpose", "source", "questions", "published") VALUES (
  'c0a5e5a0-2026-4000-8000-000000000203', 'c0a5e5a0-2026-4000-8000-0000000000aa', 3, '2026-12-18', 'Día 3', 'El Pan de vida, en un comedero', 'capa-3-pesebre', 'El pesebre',
  '/fiestas/navidad/3-pesebre.svg',
  '¿Sabes qué es exactamente un pesebre? No es la escena completa que armamos en diciembre: es el comedero donde comen los animales. Ahí, en el cajón del pasto, María acostó al Hijo de Dios.

Una señal rara

El ángel les dio a los pastores una señal: encontrarían a un niño envuelto en pañales y acostado en un pesebre (Lc 2,12). ¡Qué señal tan poco espectacular! Y sin embargo dice muchísimo. Jesús nace en Belén, que en hebreo significa «casa del pan», y lo colocan donde se come. Años después dirá: «Yo soy el pan de vida» (Jn 6,35). Desde el principio, Jesús se entrega para alimentarnos. Por eso cada Eucaristía tiene algo de Navidad: el mismo Señor se hace pequeño en el pan.

Oh Adonai

La antífona de hoy llama a Jesús Adonai, Señor, el que se apareció a Moisés en la zarza ardiente y le dio la ley en el Sinaí, y le pide que venga a liberarnos con el poder de su brazo. El Dios del fuego y del monte ahora cabe en un comedero. Su fuerza es la ternura.

Esto nos toca de cerca a los vicentinos: si Jesús se hizo pan, quien lo recibe aprende a compartir el pan. San Vicente lo dijo sin rodeos: «Amemos a Dios, hermanos míos, amemos a Dios, pero que sea a costa de nuestros brazos y con el sudor de nuestra frente».

Frase para guardar en el corazón: «Yo soy el pan de vida» (Jn 6,35).

[[mas]]
Dato: la palabra pesebre viene del latín praesepe, el lugar cercado donde come y se guarda el ganado. Dinámica: compartan un pan entre todos, partiéndolo con las manos. Cuando cada uno reciba su pedazo, diga el nombre de alguien que necesita ser «alimentado» esta Navidad con tiempo, compañía o ayuda, y comprométanse a hacer algo por esa persona.',
  'Jesús, Pan de vida,
naciste en un comedero para decirme que quieres alimentarme.
Tengo hambre de sentido, de cariño y de paz:
llena tú ese vacío que nada más llena.
Que cuando te reciba en la Eucaristía
salga con ganas de compartir mi pan, mi tiempo y mi alegría.
Amén.',
  'Ayuda hoy a preparar o servir la comida en tu casa, y comparte algo de lo tuyo (tu refrigerio, un dulce, tu tiempo en la mesa) con alguien que lo necesite.', 'Lucas 2,6-12 · Juan 6,35 · Éxodo 3,1-6',
  '[{"id":"n03q1","prompt":"¿Qué era originalmente un pesebre?","options":["El comedero donde comen los animales","Una cuna de madera para recién nacidos","Una habitación de la posada","Un adorno navideño de origen europeo"],"correctIndex":0,"explanation":"El pesebre es el comedero del ganado. Que Jesús fuera acostado allí es una señal: el que se llamará «pan de vida» se ofrece desde el principio como alimento para el mundo."},{"id":"n03q2","type":"truefalse","prompt":"La antífona «Oh Adonai» recuerda a Dios que se apareció a Abraham en la torre de Babel.","options":["Verdadero","Falso"],"correctIndex":1,"explanation":"Falso. «Oh Adonai» recuerda al Señor que se apareció a Moisés en la zarza ardiente y le dio la ley en el Sinaí (Éx 3). Adonai significa «Señor» y era la forma respetuosa con la que Israel nombraba a Dios."},{"id":"n03q3","prompt":"¿Qué significa en hebreo el nombre de Belén, la ciudad donde nació Jesús?","options":["Ciudad de los reyes","Lugar de paz","Monte santo","Casa del pan"],"correctIndex":3,"explanation":"Belén (Bet-léhem) significa «casa del pan». No es casualidad: allí nace Jesús, que se dará como Pan de vida en la Eucaristía (Jn 6,35)."}]'::jsonb, true)
ON CONFLICT ("id") DO NOTHING;

INSERT INTO "fiesta_days" ("id", "fiestaId", "dayNumber", "date", "label", "title", "piece", "pieceName", "layerImage",
  "theme", "prayer", "purpose", "source", "questions", "published") VALUES (
  'c0a5e5a0-2026-4000-8000-000000000204', 'c0a5e5a0-2026-4000-8000-0000000000aa', 4, '2026-12-19', 'Día 4', 'El buey y el burro: los que sí reconocen', 'capa-4-buey-burro', 'El buey y el burro',
  '/fiestas/navidad/4-buey-burro.svg',
  'Pregunta trampa: ¿en qué versículo del Evangelio aparecen el buey y el burro junto a Jesús? Respuesta: en ninguno. Los evangelios no los mencionan. Y aun así casi no hay pesebre sin ellos. ¿Por qué?

Un versículo de Isaías

La tradición los tomó de una frase del profeta Isaías: el buey conoce a su dueño y el asno el pesebre de su amo, pero Israel no conoce, mi pueblo no comprende (Is 1,3). Los cristianos vieron ahí una imagen: dos animales sencillos reconocen el pesebre de su Señor, mientras muchos «importantes» no se dan cuenta de quién ha nacido. San Francisco de Asís, en Greccio, en la Navidad de 1223, preparó un pesebre con un buey y un burro de verdad para que la gente sintiera la pobreza de Belén. Desde entonces se quedaron en nuestros nacimientos.

Oh Raíz de Jesé

La antífona de hoy llama a Jesús Raíz de Jesé: el retoño que brota del tronco de la familia de David cuando parecía seco (Is 11,1). Ante él, dice, los reyes guardan silencio. Dios hace crecer vida donde nadie la esperaba.

El buey y el burro son animales de trabajo, humildes, que nadie admira. Y te preguntan: ¿reconoces a Jesús cuando está cerca? A veces lo tiene más claro la señora que vende en la esquina que alguien que sabe mucho de religión. Ser sencillo no es ser menos: es ver mejor.

Frase para guardar en el corazón: El buey conoce a su dueño y el asno el pesebre de su amo (Is 1,3).

[[mas]]
Dato: el pesebre de Greccio, organizado por san Francisco en 1223, es considerado el origen de la costumbre de representar el nacimiento; lo narra su biógrafo Tomás de Celano. Dinámica: recuerden a personas sencillas (un abuelo, una vecina, el señor de la tienda) que les enseñaron algo de Dios sin muchas palabras. Compartan una de esas historias y den gracias por ellas en la oración final.',
  'Señor Jesús, Raíz de Jesé,
tú haces brotar vida en lo que parece seco.
Dame un corazón sencillo, como el del buey y el burro,
que sepa reconocerte sin hacer tanto ruido.
Quítame el orgullo de creer que ya lo sé todo.
Que aprenda de los humildes y trabaje con alegría
sin buscar que me aplaudan.
Amén.',
  'Haz hoy en casa un trabajo humilde que normalmente esquivas (lavar los platos, sacar la basura, limpiar el baño) sin quejarte y sin anunciarlo.', 'Isaías 1,3 · Isaías 11,1-2.10 · Lucas 2,7',
  '[{"id":"n04q1","type":"truefalse","prompt":"El Evangelio de Lucas dice expresamente que un buey y un burro estaban junto al pesebre de Jesús.","options":["Verdadero","Falso"],"correctIndex":1,"explanation":"Falso. Ningún evangelio menciona al buey y al burro. Llegaron al pesebre por la tradición, inspirada en Isaías 1,3, y se hicieron populares con el pesebre de san Francisco en Greccio (1223)."},{"id":"n04q2","prompt":"¿De qué profeta viene el versículo que inspiró poner el buey y el burro en el pesebre?","options":["Jeremías","Jonás","Isaías","Daniel"],"correctIndex":2,"explanation":"Isaías 1,3: «El buey conoce a su dueño y el asno el pesebre de su amo». Los cristianos vieron en estos animales sencillos a quienes reconocen al Señor que muchos no supieron reconocer."},{"id":"n04q3","prompt":"¿Qué santo preparó en Greccio, en la Navidad de 1223, un pesebre con animales de verdad?","options":["San Francisco de Asís","San Vicente de Paúl","San Juan Bosco"],"correctIndex":0,"explanation":"San Francisco de Asís quiso «ver con los ojos» la pobreza de Belén y preparó en Greccio un pesebre con buey y burro. Se considera el origen de nuestra costumbre de armar nacimientos."}]'::jsonb, true)
ON CONFLICT ("id") DO NOTHING;

INSERT INTO "fiesta_days" ("id", "fiestaId", "dayNumber", "date", "label", "title", "piece", "pieceName", "layerImage",
  "theme", "prayer", "purpose", "source", "questions", "published") VALUES (
  'c0a5e5a0-2026-4000-8000-000000000205', 'c0a5e5a0-2026-4000-8000-0000000000aa', 5, '2026-12-20', 'Día 5', 'Ovejas en brazos del Buen Pastor', 'capa-5-ovejas', 'Las ovejas',
  '/fiestas/navidad/5-ovejas.svg',
  'Las ovejas no tienen fama de genios: se distraen, se pierden, se meten en problemas. Y aun así Dios escogió esa imagen para hablar de nosotros. En el pesebre las ponemos cerca del Niño porque los pastores llegaron con sus rebaños, y porque ese Niño es el Buen Pastor.

El Pastor que carga

Isaías anunció que el Señor cuidaría a su rebaño como un pastor: reúne a los corderos, los lleva en brazos y trata con cuidado a las ovejas que crían (Is 40,11). Jesús lo cumplió: «Yo soy el buen pastor; conozco a mis ovejas y ellas me conocen» (Jn 10,14). Y Juan el Bautista lo presentará como el Cordero de Dios (Jn 1,29): el Pastor se hizo también cordero.

Domingo y antífona

Hoy es el IV Domingo de Adviento. El Evangelio nos lleva a Nazaret: el ángel Gabriel anuncia a María que su Hijo recibirá el trono de David, su padre, y que su reino no tendrá fin (Lc 1,32-33). La antífona de hoy llama a Jesús Llave de David: lo que él abre nadie lo cierra (cf. Is 22,22; Ap 3,7). Él abre la puerta de la casa del Padre a las ovejas que se habían quedado afuera.

¿Te sientes oveja perdida? Justo ahí es donde el Pastor te busca. Y si estás dentro del redil, mira a tu alrededor: ¿quién se quedó afuera en tu curso, en tu familia o en tu grupo?

Frase para guardar en el corazón: «Yo soy el buen pastor» (Jn 10,11).

[[mas]]
Dato: en tiempos de Jesús el pastor conocía a cada oveja, la llamaba por su nombre y ellas reconocían su voz (cf. Jn 10,3-4). Dinámica: formen un círculo y cada uno diga el nombre de alguien que se ha alejado del grupo o de la Iglesia. Piensen juntos cómo invitarlo con cariño a la Misa de Navidad o a la próxima reunión, y repártanse a quién llamar.',
  'Jesús, Buen Pastor,
gracias por buscarme cuando me pierdo
y por cargarme cuando ya no puedo más.
Tú eres la Llave de David: abre lo que tengo cerrado,
mis miedos, mis heridas, mis rencores.
Enséñame a ir detrás de los que se quedan afuera
y a llamarlos por su nombre, como tú.
Amén.',
  'Participa en la Misa de este domingo y busca hoy a alguien que se ha alejado (del grupo, de tu familia o de la fe): escríbele o llámale solo para saber cómo está e invítalo a la Misa de Navidad.', 'Lucas 1,26-38 (IV Domingo de Adviento) · Isaías 40,11 · Juan 10,11-14 · Isaías 22,22',
  '[{"id":"n05q1","prompt":"En el Evangelio del IV Domingo de Adviento de este año (Lc 1,26-38), ¿qué anuncia el ángel Gabriel a María?","options":["Que debe huir a Egipto con José","Que los pastores vendrán a visitarla","Que Isabel será la madre del Mesías","Que su Hijo recibirá el trono de David y su reino no tendrá fin"],"correctIndex":3,"explanation":"Gabriel anuncia a María que concebirá un hijo, Jesús, que recibirá el trono de David y cuyo reino no tendrá fin (Lc 1,31-33). En 2026 el IV Domingo de Adviento cae el 20 de diciembre."},{"id":"n05q2","type":"truefalse","prompt":"En el Evangelio de Juan, Jesús dice: «Yo soy el buen pastor».","options":["Verdadero","Falso"],"correctIndex":0,"explanation":"Verdadero. En Juan 10,11 Jesús dice: «Yo soy el buen pastor. El buen pastor da su vida por las ovejas». Ese Pastor es el Niño que contemplamos en el pesebre."},{"id":"n05q3","prompt":"La antífona del 20 de diciembre llama a Jesús «Llave de David». ¿Qué expresa ese título?","options":["Que trabajó como carpintero en Nazaret","Que abre y nadie puede cerrar: nos abre la puerta del Reino","Que custodiaba las puertas del Templo de Jerusalén"],"correctIndex":1,"explanation":"Viene de Isaías 22,22 y Apocalipsis 3,7: el que tiene la llave de David abre y nadie cierra. Jesús abre lo que el pecado y el miedo habían cerrado, y nos deja entrar a la casa del Padre."}]'::jsonb, true)
ON CONFLICT ("id") DO NOTHING;

INSERT INTO "fiesta_days" ("id", "fiestaId", "dayNumber", "date", "label", "title", "piece", "pieceName", "layerImage",
  "theme", "prayer", "purpose", "source", "questions", "published") VALUES (
  'c0a5e5a0-2026-4000-8000-000000000206', 'c0a5e5a0-2026-4000-8000-0000000000aa', 6, '2026-12-21', 'Día 6', 'Los primeros invitados: los que nadie invitaba', 'capa-6-pastores', 'Los pastores',
  '/fiestas/navidad/6-pastores.svg',
  'Si hoy organizaras la fiesta más importante de la historia, ¿a quién invitarías primero? ¿Influencers, autoridades, famosos? Dios mandó la primera invitación a unos pastores que pasaban la noche al aire libre cuidando su rebaño.

Los de la noche

En tiempos de Jesús los pastores eran gente pobre y poco apreciada: vivían a la intemperie, olían a rebaño y no contaban para los importantes. Justo a ellos se les aparece el ángel, y la gloria del Señor los envuelve de luz (Lc 2,9). Les dice: no tengan miedo, les anuncio una gran alegría: hoy les ha nacido un Salvador (Lc 2,10-11). Ellos no se quedan pensando: van deprisa, encuentran al Niño y vuelven alabando a Dios y contando lo que han visto (Lc 2,16-20). Los últimos se convirtieron en los primeros misioneros.

Oh Sol naciente

La antífona de hoy llama a Jesús Sol que nace de lo alto, resplandor de la luz eterna, y le pide que venga a iluminar a los que viven en tinieblas y en sombra de muerte (cf. Lc 1,78-79). Esa luz llegó primero a los pastores, en plena noche.

Esto es muy vicentino: Dios empieza por los de abajo. Federico Ozanam tenía apenas 20 años cuando, en 1833, empezó con otros universitarios a visitar a familias pobres de París. No esperó a ser «importante» para servir.

Frase para guardar en el corazón: «No tengan miedo, les anuncio una gran alegría» (Lc 2,10).

[[mas]]
Dato: de aquel grupo de estudiantes nació la Sociedad de San Vicente de Paúl, que hoy tiene conferencias en muchos países. Dinámica: hagan una lista de los «pastores» de hoy en su barrio o ciudad: personas que trabajan de noche, que viven en la calle, que nadie invita. Escojan una forma sencilla y segura de llevarles una buena noticia esta Navidad, en grupo y con sus asesores.',
  'Jesús, Sol que nace de lo alto,
tú elegiste a los pastores para dar la primera noticia.
Ilumina mis noches: mis dudas, mis miedos, mi cansancio.
Quítame la vergüenza de hablar de ti.
Que no me olvide de los que trabajan de noche,
de los que duermen en la calle, de los que nadie invita.
Que vaya deprisa, como los pastores, a encontrarte en ellos.
Amén.',
  'Saluda por su nombre y agradece hoy a alguien que sirve y casi nadie ve (el guardia, la señora de la limpieza, el recolector de basura, el vendedor de la esquina); si puedes, compártele algo caliente.', 'Lucas 2,8-20 · Lucas 1,78-79',
  '[{"id":"n06q1","type":"truefalse","prompt":"Según san Lucas, los primeros en recibir el anuncio del nacimiento de Jesús fueron los sacerdotes del Templo de Jerusalén.","options":["Verdadero","Falso"],"correctIndex":1,"explanation":"Falso. Los primeros en recibir la noticia fueron unos pastores que velaban de noche su rebaño (Lc 2,8-11). Dios eligió como primeros invitados a gente pobre y poco valorada."},{"id":"n06q2","prompt":"¿Qué hicieron los pastores después de encontrar al Niño?","options":["Se quedaron callados sin contarlo a nadie","Fueron a avisar al rey Herodes","Se quedaron a vivir en Belén","Volvieron glorificando y alabando a Dios por lo que habían visto y oído"],"correctIndex":3,"explanation":"Lucas 2,20 dice que los pastores volvieron glorificando y alabando a Dios, y 2,17 que contaron lo que se les había dicho del Niño. Quien se encuentra con Jesús no se lo guarda: lo anuncia."},{"id":"n06q3","prompt":"¿Qué edad tenía Federico Ozanam cuando empezó, con otros universitarios, a servir a los pobres de París en 1833?","options":["Unos 20 años","Unos 40 años","Unos 60 años"],"correctIndex":0,"explanation":"Ozanam nació en 1813 y en 1833, con 20 años, inició con sus compañeros lo que hoy es la Sociedad de San Vicente de Paúl. Fue beatificado en 1997. La caridad no espera a que seas adulto."}]'::jsonb, true)
ON CONFLICT ("id") DO NOTHING;

INSERT INTO "fiesta_days" ("id", "fiestaId", "dayNumber", "date", "label", "title", "piece", "pieceName", "layerImage",
  "theme", "prayer", "purpose", "source", "questions", "published") VALUES (
  'c0a5e5a0-2026-4000-8000-000000000207', 'c0a5e5a0-2026-4000-8000-0000000000aa', 7, '2026-12-22', 'Día 7', 'Gloria a Dios y paz en la tierra', 'capa-7-angel', 'El ángel',
  '/fiestas/navidad/7-angel.svg',
  'Las notificaciones del celular nos traen de todo: memes, noticias tristes, chismes. La noche de Navidad llegó la mejor notificación de la historia, y el mensajero fue un ángel.

Mensajeros de Dios

Ángel significa mensajero. En la historia de la Navidad aparecen varias veces: Gabriel anuncia a Zacarías y a María, un ángel habla a José en sueños y otro anuncia a los pastores. De pronto, junto a él, aparece una multitud del ejército celestial que alaba a Dios: «Gloria a Dios en el cielo, y en la tierra paz a los hombres que ama el Señor» (Lc 2,13-14). Es el canto que rezamos en la Misa de los domingos y fiestas; en Adviento lo guardamos, para cantarlo con más fuerza en Navidad.

Oh Rey de las naciones

La antífona de hoy llama a Jesús Rey de las naciones y piedra angular que de dos pueblos hace uno solo. Su paz no es la del más fuerte: él derriba los muros que nos dividen (cf. Ef 2,14). El profeta lo llamó Príncipe de la paz (Is 9,5).

El ángel no solo canta: anuncia. A ti también te toca ser mensajero de buenas noticias en un mundo acostumbrado a las malas. Y la paz empieza cerca: en tu casa, en tu grupo de WhatsApp, con ese hermano o ese amigo con el que ya no te hablas.

Frase para guardar en el corazón: «Gloria a Dios en el cielo, y en la tierra paz» (Lc 2,14).

[[mas]]
Dato: santa Catalina Labouré contó que en julio de 1830, la noche de la primera aparición de la Virgen, la despertó un niño vestido de blanco, a quien reconoció como su ángel de la guarda, y la condujo a la capilla. Dinámica: cada uno escribe una «buena noticia» sobre otro miembro del grupo (algo bueno que ha visto en él) y se la entrega como mensajero. Terminen cantando juntos el Gloria.',
  'Señor Jesús, Rey de las naciones y Príncipe de la paz,
quiero unirme al canto de los ángeles: ¡gloria a ti!
Derriba los muros que levanto con mis palabras y mis silencios.
Hazme mensajero de buenas noticias
en mi casa, en mis redes, en mi colegio o en mi trabajo.
Que mi Navidad tenga sabor a reconciliación.
Amén.',
  'Da hoy el primer paso para hacer las paces con alguien de quien estás distanciado (un familiar, un amigo): un mensaje, un abrazo o un «perdóname» sincero.', 'Lucas 2,9-14 · Efesios 2,14 · Isaías 9,5',
  '[{"id":"n07q1","prompt":"¿Qué significa la palabra «ángel»?","options":["Guerrero","Guardián","Mensajero","Espíritu de luz"],"correctIndex":2,"explanation":"«Ángel» viene del griego ángelos, que significa mensajero. El nombre dice su misión: llevar los mensajes de Dios, como Gabriel a María o el ángel a los pastores."},{"id":"n07q2","type":"truefalse","prompt":"El himno del Gloria que rezamos en la Misa comienza con el canto de los ángeles en Belén, y no se dice en los domingos de Adviento.","options":["Verdadero","Falso"],"correctIndex":0,"explanation":"Verdadero. El Gloria comienza con las palabras de Lucas 2,14. En los domingos de Adviento (y de Cuaresma) se omite, para que resuene con alegría nueva en la Navidad."},{"id":"n07q3","prompt":"Según santa Catalina Labouré, ¿quién la condujo a la capilla la noche de la primera aparición de la Virgen, en 1830?","options":["Una Hija de la Caridad anciana","Un niño vestido de blanco, que ella reconoció como su ángel de la guarda","San Vicente de Paúl en persona"],"correctIndex":1,"explanation":"Catalina, novicia de las Hijas de la Caridad en París, contó que un niño luminoso vestido de blanco la despertó y la guio a la capilla. Ese mismo año recibió el encargo de la Medalla Milagrosa."}]'::jsonb, true)
ON CONFLICT ("id") DO NOTHING;

INSERT INTO "fiesta_days" ("id", "fiestaId", "dayNumber", "date", "label", "title", "piece", "pieceName", "layerImage",
  "theme", "prayer", "purpose", "source", "questions", "published") VALUES (
  'c0a5e5a0-2026-4000-8000-000000000208', 'c0a5e5a0-2026-4000-8000-0000000000aa', 8, '2026-12-23', 'Día 8', 'José: el que ama sin hacer ruido', 'capa-8-jose', 'San José',
  '/fiestas/navidad/8-jose.svg',
  'Haz la prueba: busca en los evangelios una sola palabra dicha por san José. No la vas a encontrar. Ni una frase. Y sin embargo, sin él no habría pesebre, ni huida a Egipto, ni casa en Nazaret.

El hombre justo

San Mateo cuenta que José, al saber que María esperaba un hijo, no quiso exponerla públicamente y pensó separarse de ella en secreto. Era un hombre justo. Pero un ángel le habló en sueños: no temas recibir a María, tu esposa, porque lo que ha concebido viene del Espíritu Santo; tendrá un hijo y le pondrás por nombre Jesús (Mt 1,20-21). Al despertar, José hizo lo que el ángel del Señor le había mandado (Mt 1,24). Sin discursos: con hechos.

Oh Emmanuel

La última antífona «Oh» llama a Jesús Emmanuel, que significa Dios con nosotros (Is 7,14; Mt 1,23): «Oh Emmanuel, Rey y legislador nuestro, esperanza de las naciones… ven a salvarnos». José fue de los primeros en vivirlo: tuvo a Dios con él, en sus brazos y en su taller.

José es el santo de los que sirven sin buscar likes. Cuida, protege, trabaja, se levanta de noche si hace falta. Es lo que pedía san Vicente: amar a Dios «a costa de nuestros brazos y con el sudor de nuestra frente». En tu casa hay personas así: papás, abuelos, hermanos mayores que sostienen todo en silencio.

Frase para guardar en el corazón: José hizo lo que el ángel del Señor le había mandado (Mt 1,24).

[[mas]]
Dato: en 1870 el papa Pío IX declaró a san José patrono de la Iglesia universal, y en 2020, a los 150 años, el papa Francisco le dedicó la carta Patris corde («Con corazón de padre»). Dinámica: escriban juntos tarjetas de agradecimiento para quienes sostienen la comunidad sin que se note (catequistas, asesores, quien abre el templo, quien limpia) y entréguenlas en Navidad.',
  'San José, hombre justo y silencioso,
enséñame a escuchar a Dios aunque no lo entienda todo.
Jesús, Emmanuel, Dios con nosotros,
ven a mi casa, a mi familia, a mis planes.
Dame un corazón valiente para cuidar a los demás
y manos dispuestas a servir aunque nadie me vea.
Ven, Señor, no tardes.
Amén.',
  'Agradece hoy en persona, con palabras concretas, a quien sostiene tu hogar (papá, mamá, abuelos, tíos) y ayúdale en una tarea que normalmente hace solo.', 'Mateo 1,18-24 · Isaías 7,14',
  '[{"id":"n08q1","type":"truefalse","prompt":"En los evangelios no aparece ninguna palabra pronunciada por san José.","options":["Verdadero","Falso"],"correctIndex":0,"explanation":"Verdadero. Los evangelios no recogen ni una frase de José, pero sí sus hechos: recibe a María, pone el nombre a Jesús, protege a la familia y huye a Egipto. Su santidad habla con obras."},{"id":"n08q2","prompt":"¿Qué significa el nombre «Emmanuel»?","options":["Dios salva","Hijo de David","Dios con nosotros","Príncipe de la paz"],"correctIndex":2,"explanation":"Emmanuel significa «Dios con nosotros» (Is 7,14; Mt 1,23). «Dios salva» es el significado del nombre Jesús, por eso el ángel le dice a José que así lo llame, «porque salvará a su pueblo de sus pecados» (Mt 1,21)."},{"id":"n08q3","prompt":"Según Mateo 1,24, ¿qué hizo José al despertar del sueño?","options":["Se fue de Nazaret sin avisar","Hizo lo que el ángel le había mandado y recibió a María como esposa","Fue al Templo a consultar a los sacerdotes"],"correctIndex":1,"explanation":"José obedeció con prontitud: hizo lo que el ángel del Señor le había mandado y recibió a María en su casa. Su fe se vuelve decisión concreta, por eso es modelo para quien quiere escuchar a Dios."}]'::jsonb, true)
ON CONFLICT ("id") DO NOTHING;

INSERT INTO "fiesta_days" ("id", "fiestaId", "dayNumber", "date", "label", "title", "piece", "pieceName", "layerImage",
  "theme", "prayer", "purpose", "source", "questions", "published") VALUES (
  'c0a5e5a0-2026-4000-8000-000000000209', 'c0a5e5a0-2026-4000-8000-0000000000aa', 9, '2026-12-24', 'Día 9', 'Nochebuena: el sí de María abre la puerta', 'capa-9-maria', 'María',
  '/fiestas/navidad/9-maria.svg',
  'Hay decisiones que cambian una vida. La de una joven de Nazaret cambió la historia: aquí está la esclava del Señor, hágase en mí según tu palabra (Lc 1,38). Sin ese sí, hoy no habría Nochebuena.

La primera que preparó la Navidad

María no tenía todas las respuestas. Preguntó cómo sería eso, pero confió. Después vinieron el viaje a Belén, las puertas cerradas, el establo. Y ella guardaba todas estas cosas y las meditaba en su corazón (Lc 2,19). De eso se trataba esta novena: preparar el corazón como María, con silencio, con fe y con disponibilidad.

Esta noche

Hoy es Nochebuena. Muchas familias del Ecuador participan en la Misa de Nochebuena o Misa del Gallo, en la noche o a la medianoche. Prepárate: si tienes algo pendiente con Dios, busca la Confesión; llega a tiempo, deja el celular y canta con ganas. En muchas ciudades y pueblos, como Cuenca, se vive también el Pase del Niño: procesiones llenas de color, música y niños disfrazados que acompañan al Niño Jesús. Que la fiesta no te haga olvidar al Festejado.

La Medalla Milagrosa nos enseñó a rezar: «Oh María sin pecado concebida, rogad por nosotros que recurrimos a vos». Como jóvenes marianos vicencianos, sabemos que María siempre nos lleva a Jesús y a los pobres. Hoy colocas su figura: la Madre que espera. Esta noche llega su Hijo.

Frase para guardar en el corazón: Hágase en mí según tu palabra (Lc 1,38).

[[mas]]
Dato: la Juventud Mariana Vicenciana tiene su origen en las apariciones de la Virgen de la Medalla Milagrosa a santa Catalina Labouré (1830) y fue aprobada por el papa Pío IX en 1847. Dinámica: antes de salir a la Misa, cada uno diga en voz alta un sí concreto que quiere darle a Dios en el año que viene, y terminen rezando juntos un Avemaría frente al pesebre.',
  'María, Madre de Jesús y madre mía,
tú dijiste sí sin tenerlo todo claro.
Enséñame a confiar como tú
y a guardar en el corazón lo que Dios hace en mi vida.
Prepárame para recibir a tu Hijo esta noche.
Que mi casa sea un establo abierto y mi corazón, un pesebre limpio.
Oh María sin pecado concebida, ruega por nosotros que recurrimos a ti.
Amén.',
  'Prepárate para la Misa de Nochebuena con un rato de silencio (o la Confesión, si puedes) y ayuda en casa con la cena para que nadie se quede solo sirviendo.', 'Lucas 1,26-38 · Lucas 2,1-7.19',
  '[{"id":"n09q1","prompt":"¿Qué respondió María al ángel Gabriel en la Anunciación?","options":["«No soy digna, busca a otra»","«Déjame consultarlo con José»","«Eso es imposible»","«Aquí está la esclava del Señor, hágase en mí según tu palabra»"],"correctIndex":3,"explanation":"En Lucas 1,38 María responde con un sí libre y confiado. Antes preguntó «¿cómo será eso?», porque la fe no impide preguntar: María pregunta y luego se fía de Dios."},{"id":"n09q2","type":"truefalse","prompt":"La Juventud Mariana Vicenciana tiene su origen en las apariciones de la Medalla Milagrosa a santa Catalina Labouré.","options":["Verdadero","Falso"],"correctIndex":0,"explanation":"Verdadero. La Virgen pidió a santa Catalina Labouré, en 1830, que se formara una asociación de jóvenes; el papa Pío IX la aprobó en 1847. Hoy es la JMV, presente en muchos países, también en Ecuador."},{"id":"n09q3","prompt":"Según Lucas 2,19, ¿qué hacía María con todo lo que vivía?","options":["Lo contaba a todos en Belén","Lo guardaba y lo meditaba en su corazón","Lo escribía para los apóstoles"],"correctIndex":1,"explanation":"María guardaba y meditaba todo en su corazón. Es el modelo de la oración: dejar que lo que Dios hace en nuestra vida baje del pensamiento al corazón."}]'::jsonb, true)
ON CONFLICT ("id") DO NOTHING;

INSERT INTO "fiesta_days" ("id", "fiestaId", "dayNumber", "date", "label", "title", "piece", "pieceName", "layerImage",
  "theme", "prayer", "purpose", "source", "questions", "published") VALUES (
  'c0a5e5a0-2026-4000-8000-000000000210', 'c0a5e5a0-2026-4000-8000-0000000000aa', 10, '2026-12-25', 'Día de Navidad', '¡Nació! Dios se hizo uno de nosotros', 'capa-10-nino', 'El Niño Jesús',
  '/fiestas/navidad/10-nino.svg',
  '¡Feliz Navidad! Ya puedes poner la figura que faltaba: el Niño Jesús. Todo lo que armaste estos días (el establo, la estrella, el pesebre, los animales, los pastores, el ángel, José y María) tenía sentido para esto: para que Él esté en el centro.

La Palabra se hizo carne

San Juan lo dice en una frase que nunca terminamos de entender: «Y la Palabra se hizo carne y habitó entre nosotros» (Jn 1,14). El Dios infinito se hizo bebé, con frío, con hambre, necesitado de una madre. No vino a mirarnos desde arriba: vino a vivir nuestra vida, con sus alegrías y sus lágrimas. Ya no estamos solos.

Nació pobre

Jesús no nació en un palacio sino entre animales y pastores (Lc 2,1-20). Por eso los vicentinos tenemos una misión clara: buscarlo donde él quiso estar. San Vicente enseñaba a «dar la vuelta a la medalla»: mirar en el pobre el rostro de Cristo. Y Jesús mismo lo dirá: cada vez que lo hicieron con uno de estos más pequeños, conmigo lo hicieron (Mt 25,40). La Navidad no termina hoy: empieza.

La historia sigue

Los Reyes Magos todavía vienen en camino: la tradición celebra su llegada el 6 de enero, en la fiesta de la Epifanía (en algunos países la liturgia la traslada al domingo cercano). Deja tu pesebre armado y sigue rezando frente a él en familia.

Frase para guardar en el corazón: «Y la Palabra se hizo carne y habitó entre nosotros» (Jn 1,14).

[[mas]]
Dato: la Navidad no dura un solo día. La Iglesia la celebra durante una octava, hasta el 1 de enero, solemnidad de Santa María, Madre de Dios, y todo el tiempo de Navidad llega hasta la fiesta del Bautismo del Señor. Dinámica: reúnanse frente al pesebre, coloquen juntos al Niño, canten un villancico y decidan en grupo un servicio concreto (visitar un hogar de ancianos, acompañar a una familia necesitada) antes del 6 de enero.',
  'Jesús, Niño de Belén, ¡bienvenido!
Gracias por hacerte pequeño para que yo pudiera acercarme sin miedo.
Gracias por nacer pobre y quedarte con los pobres.
Hoy te pongo en el centro de mi pesebre y de mi vida.
Enséñame a reconocerte en cada persona que sufre
y a llevar tu alegría a mi casa y a mi barrio.
Con María y José, te adoro y te digo: quédate conmigo.
Amén.',
  'Lleva hoy la alegría de la Navidad a alguien que la pasa solo o triste (un vecino anciano, un familiar enfermo, alguien que vive en la calle) con una visita, una llamada o un saludo con cariño.', 'Lucas 2,1-20 · Juan 1,1-14 · Mateo 25,40',
  '[{"id":"n10q1","prompt":"¿Qué dice san Juan en el prólogo de su Evangelio (Jn 1,14)?","options":["«El Reino de Dios está cerca»","«Bienaventurados los pobres»","«Y la Palabra se hizo carne y habitó entre nosotros»"],"correctIndex":2,"explanation":"Juan 1,14 resume el misterio de la Navidad: la Encarnación. La Palabra eterna de Dios, el Hijo, se hizo hombre verdadero sin dejar de ser Dios, y puso su tienda entre nosotros."},{"id":"n10q2","type":"truefalse","prompt":"«Dar la vuelta a la medalla», como enseñaba san Vicente de Paúl, significa descubrir en el pobre el rostro de Cristo.","options":["Verdadero","Falso"],"correctIndex":0,"explanation":"Verdadero. San Vicente invitaba a mirar más allá de la apariencia de la persona pobre, como quien da la vuelta a una medalla, para encontrar a Cristo. Es la misma lógica de Mateo 25,40."},{"id":"n10q3","type":"truefalse","prompt":"La Navidad se celebra solo el 25 de diciembre; el 26 ya terminó el tiempo de Navidad.","options":["Verdadero","Falso"],"correctIndex":1,"explanation":"Falso. La Iglesia celebra la Navidad durante una octava (hasta el 1 de enero, Santa María, Madre de Dios) y el tiempo de Navidad continúa hasta la fiesta del Bautismo del Señor. ¡Hay tiempo para seguir celebrando y sirviendo!"},{"id":"n10q4","prompt":"¿Qué fiesta celebra la manifestación de Jesús a los Reyes Magos?","options":["La Presentación del Señor","La Epifanía","Pentecostés","La Anunciación"],"correctIndex":1,"explanation":"La Epifanía, tradicionalmente el 6 de enero, celebra que Jesús se manifiesta a todos los pueblos, representados por los Magos de Oriente. La Presentación es el 2 de febrero y la Anunciación el 25 de marzo."}]'::jsonb, true)
ON CONFLICT ("id") DO NOTHING;

