-- Novena de Navidad 2026: «Novena de Navidad: Dios se hizo humano». Del 16 al 24 de diciembre y la Navidad el 25.
-- Cada día se gana una figura del pesebre (capas SVG en jmv_ecuador_web/public/fiestas/navidad).
-- Idempotente. La fiesta queda OCULTA: se publica desde el admin (Fiestas → General).

INSERT INTO "fiestas" ("id", "slug", "title", "subtitle", "feastDate", "intro", "dailyPrayers", "published",
  "symbolKind", "symbolName", "symbolImage", "pieceWord", "piecesWord", "sequential", "openAll") VALUES
  ('c0a5e5a0-2026-4000-8000-0000000000aa', 'navidad-2026', 'Novena de Navidad: Dios se hizo humano', 'Arma tu pesebre · del 16 al 24 de diciembre y la Navidad el 25', '2026-12-25',
   'Cada año el pesebre nos devuelve al corazón de la fe: el Hijo de Dios se hizo humano y vino a vivir entre nosotros. Esta novena vicentina, «Dios se hizo humano», nos hace una pregunta: si Dios quiso compartir nuestra humanidad, ¿cómo estamos cuidando la humanidad de quienes viven a nuestro lado? Cada día encontrarás un signo, la Palabra, una luz del papa León XIV y una acción concreta, porque esta Navidad se hace misión. Y cada día ganas una figura para armar tu pesebre. Vívela por tu cuenta, en familia o con tu grupo JMV.', 'En el nombre del Padre, y del Hijo, y del Espíritu Santo. Amén.

Benignísimo Dios de infinita caridad, que tanto amaste a los hombres, que les diste en tu Hijo la mejor prenda de tu amor, para que, hecho hombre en las entrañas de una Virgen, naciera en un pesebre para nuestra salvación y remedio.

Yo, en nombre de todos los mortales, te doy infinitas gracias por tan soberano beneficio.

En retorno de él te ofrezco la pobreza, humildad y demás virtudes de tu Hijo humanado, suplicándote por sus divinos méritos, por las incomodidades con que nació y por las tiernas lágrimas que derramó en el pesebre, que dispongas nuestros corazones con humildad profunda, con amor encendido y con total desprendimiento de todo lo terreno, para que Jesús recién nacido tenga en ellos su cuna y more eternamente. Amén.

Se reza tres veces el Gloria al Padre.

Gloria al Padre, y al Hijo, y al Espíritu Santo. Como era en el principio, ahora y siempre, por los siglos de los siglos. Amén.

Invocación del itinerario

Ven, Señor Jesús, y enséñanos a amar nuestra humanidad a la luz de tu Evangelio.

Al terminar

A la Santísima Virgen

Soberana María, que por tus grandes virtudes y especialmente por tu humildad, mereciste que todo un Dios te escogiera por madre suya, te suplico que tú misma prepares y dispongas mi alma y la de todos los que en este tiempo hagan esta novena, para el nacimiento espiritual de tu adorado Hijo.

¡Oh dulcísima Madre!, comunícame algo del profundo recogimiento y divina ternura con que lo aguardaste, para que nos hagas menos indignos de verlo, amarlo y adorarlo por toda la eternidad. Amén.

Se reza tres veces el Avemaría.

A san José

¡Oh santísimo José, esposo de María y padre adoptivo de Jesús! Infinitas gracias doy a Dios porque te escogió para tan soberanos ministerios y te adornó con todos los dones proporcionados a tan excelente grandeza.

Te ruego, por el amor que tuviste al Divino Niño, que me enciendas en fervorosos deseos de verlo y recibirlo sacramentalmente, mientras en su divina esencia lo veo y lo gozo en el cielo. Amén.

Se reza un Padrenuestro, un Avemaría y un Gloria.

Estribillo de los gozos

Dulce Jesús mío, mi Niño adorado, ¡ven a nuestras almas! ¡Ven, no tardes tanto!', false,
   'layers', 'pesebre', '/fiestas/navidad/0-base.svg', 'figura', 'figuras', false, false)
ON CONFLICT ("id") DO NOTHING;

INSERT INTO "fiesta_days" ("id", "fiestaId", "dayNumber", "date", "label", "title", "piece", "pieceName", "layerImage",
  "theme", "prayer", "purpose", "source", "questions", "published") VALUES (
  'c0a5e5a0-2026-4000-8000-000000000201', 'c0a5e5a0-2026-4000-8000-0000000000aa', 1, '2026-12-16', 'Día 1 · Ser humanos', 'Dios no tuvo miedo de hacerse humano', 'capa-1-establo', 'El establo',
  '/fiestas/navidad/1-establo.svg',
  '¿Cuánto vales? Si tu respuesta depende de tus notas, de tus likes o de lo que produces, hoy Belén te trae una noticia: el Niño del pesebre no tuvo que ganar nada para ser amado. Y tú tampoco.

El signo de hoy

Pon un pesebre vacío en el centro y deja espacio: en estos nueve días se irá llenando de signos y, sobre todo, de rostros. Hoy ganas el establo, la casa pobre donde empieza todo.

La Palabra de hoy

San Pablo nos pide tener «los mismos sentimientos que Cristo» (Flp 2,5) y explica cuáles: siendo Dios, Jesús no se aferró a su grandeza; se hizo servidor, uno más entre nosotros, y se humilló hasta la muerte en la cruz. Por eso el Padre lo exaltó (Flp 2,6-11). El pesebre y la cruz son parte de la misma historia de amor: Dios entra en nuestra vida sin dejar de ser Dios.

Lo que nos dice el Papa León XIV

En su encíclica Magnifica Humanitas, el Papa nos recuerda que la dignidad no depende de los logros. En la humanidad de Cristo, «pobre y vulnerable», descubrimos que Dios no desprecia nuestra fragilidad (Magnifica Humanitas 231).

Como vicentinos

Piensa en tu casa estas fiestas: alguien que perdió el trabajo, alguien enfermo, alguien que siente que su vida no salió como esperaba. Sin darnos cuenta, valoramos más al que trae plata, saca buenas notas o tiene éxito. Belén desarma esa escala. San Vicente encontró a Cristo donde otros solo veían miseria: no negaba los problemas, pero no reducía a nadie a lo que le faltaba. Antes de preguntar qué necesita alguien, conoce su nombre, su historia y sus talentos.

Frase para guardar en el corazón: El Niño no tiene nada que demostrar para ser amado.

¿A quién has medido últimamente por lo que rinde y no por lo que es?

[[mas]]

Dinámica para jóvenes: Más allá de las etiquetas. En equipos, tomen situaciones inventadas (alguien sin empleo, un estudiante con dificultades, un vecino recién llegado) y escriban cómo suele ser juzgada cada persona y qué cambiaría si conocieran su historia. Luego representen una entrevista de bienvenida que pregunte por sus sueños y capacidades, sin usar nombres reales. Cada equipo convierte una etiqueta en una acción de reconocimiento.

Para compartir en grupo: ¿En qué situaciones confundimos el valor de una persona con su rendimiento? ¿Quiénes no tienen voz en nuestras reuniones y cómo podemos incluirlos?',
  'Jesús, Hijo eterno del Padre, que quisiste compartir nuestra humanidad, danos una mirada limpia para reconocer tu presencia en los pequeños. Que no midamos a nadie por su utilidad y que, movidos por tu gracia, aprendamos a servir con humildad. Amén.',
  'Reconoce hoy, en voz alta y con detalle, un talento concreto de alguien que suele quedar al margen (en tu casa, tu curso o tu grupo JMV), sin compararlo con nadie.', 'Filipenses 2,5-11 · Novena «Dios se hizo humano», Corazón de Paúl',
  '[{"id":"n01q1","prompt":"Según el texto de hoy, ¿por qué el signo del primer día es un pesebre vacío?","options":["Para recordar que en Belén no hubo lugar para la Sagrada Familia","Porque al Niño solo se le coloca el día de Navidad","Porque en estos nueve días se irá llenando de signos y, sobre todo, de rostros","Para expresar que Dios todavía no ha llegado a nuestra vida"],"correctIndex":2,"explanation":"El texto pide dejar espacio libre en el pesebre: en estos días se irá llenando de signos y, sobre todo, de rostros."},{"id":"n01q2","type":"truefalse","prompt":"Según la reflexión de hoy, san Vicente encontró a Cristo donde otros solo veían miseria y, para no reducir a nadie a sus carencias, negaba los problemas de los pobres.","options":["Verdadero","Falso"],"correctIndex":1,"explanation":"Falso. El texto dice que san Vicente no negaba los problemas, pero no reducía a nadie a lo que le faltaba."},{"id":"n01q3","prompt":"Según lo leído hoy, al llegar a una familia que necesita ayuda, ¿qué haría primero un vicentino?","options":["Hacer una lista de lo que le falta para conseguirlo cuanto antes","Conocer sus nombres, su historia y sus talentos","Averiguar qué ayudas recibió antes para no repetirlas","Explicarle por qué Belén da sentido a su pobreza"],"correctIndex":1,"explanation":"La reflexión dice: antes de preguntar qué necesita alguien, conoce su nombre, su historia y sus talentos. Belén desarma la escala que solo mide carencias o éxitos."}]'::jsonb, true)
ON CONFLICT ("id") DO NOTHING;

INSERT INTO "fiesta_days" ("id", "fiestaId", "dayNumber", "date", "label", "title", "piece", "pieceName", "layerImage",
  "theme", "prayer", "purpose", "source", "questions", "published") VALUES (
  'c0a5e5a0-2026-4000-8000-000000000202', 'c0a5e5a0-2026-4000-8000-0000000000aa', 2, '2026-12-17', 'Día 2 · Escuchar', 'Volver a mirarnos a los ojos', 'capa-9-maria', 'María',
  '/fiestas/navidad/9-maria.svg',
  'Entre Nazaret y la zona de Judea donde la tradición sitúa la casa de Isabel hay más de cien kilómetros. María los recorrió por caminos de montaña y «de prisa» (Lc 1,39). Sin bus, sin GPS y sin un solo mensaje de voz.

El signo de hoy

Pon una silla vacía junto a tu pesebre y recuerda a alguien que necesita compañía, sin contarle a nadie su vida. Hoy ganas a María: la que no se quedó encerrada con su alegría, sino que salió a visitar.

La Palabra de hoy

María acaba de recibir el anuncio del ángel y, en lugar de quedarse en casa, va a ver a su prima Isabel. Antes de cualquier discurso, basta su saludo para que el niño salte de alegría en el vientre de Isabel, que, llena del Espíritu Santo, exclama: «¡Dichosa tú, que has creído!» (Lc 1,45). María lleva a Jesús y, al mismo tiempo, sabe recibir lo que Isabel tiene para darle.

Lo que nos dice el Papa León XIV

El Papa lo dice en tres palabras: «¡Cuidemos las relaciones!» (Magnifica Humanitas 239). Nos invita a proteger los encuentros en persona y la atención mutua, sobre todo con quienes viven solos.

Como vicentinos

Nos pasa: alguien nos cuenta algo y ya estamos preparando la respuesta o mirando la pantalla. Escuchamos para corregir o para demostrar que sabemos. La tecnología facilita contactos, pero hay conversaciones que necesitan tiempo y silencio, y esa atención no se compra ni se automatiza. Para san Vicente y santa Luisa, visitar a los pobres era presencia personal y servicio delicado, no llegar con un discurso y salir corriendo. Quizá la Buena Noticia que necesitas hoy venga de los labios de quien escuchas.

Frase para guardar en el corazón: ¡Dichosa tú, que has creído! (Lc 1,45)

¿Quién necesita hoy que lo escuches sin mirar el celular y sin darle consejos de inmediato?

[[mas]]

Dinámica para jóvenes: Tres minutos de presencia. En parejas, uno habla tres minutos sobre un tema cotidiano (una afición, una meta); el otro escucha sin mirar el celular ni dar consejos, y luego resume lo que entendió y pregunta si captó bien. Cambien de roles y, al final, acuerden juntos una regla de escucha para el grupo.

Para compartir en grupo: ¿Qué nos enseña la visita de María sobre tomar la iniciativa? ¿Cuándo damos consejos antes de comprender lo que alguien necesita?',
  'Señor Jesús, que llegaste a Isabel en el encuentro con María, enséñanos a escuchar sin prisa. Haz de nuestros hogares lugares de confianza y de nuestras visitas misioneras espacios de encuentro donde tu Palabra encuentre tierra buena. Amén.',
  'Llama o visita hoy a una persona mayor o que vive sola y que tu familia conoce (un abuelo, una tía, una vecina) y escúchala sin prisa y sin el celular en la mano.', 'Lucas 1,39-45 · Novena «Dios se hizo humano», Corazón de Paúl',
  '[{"id":"n02q1","prompt":"Según el texto de hoy, ¿qué muestra la Visitación sobre la manera de llevar a Jesús a otros?","options":["Que primero hay que preparar bien lo que se va a decir","Que basta el saludo de quien lleva a Jesús, y que también se recibe lo que el otro ofrece","Que la alegría de Dios se guarda en silencio hasta estar preparados","Que se debe visitar solo a quien lo ha pedido"],"correctIndex":1,"explanation":"Antes de cualquier discurso, el saludo de María llenó de alegría a Isabel; y María también supo recibir lo que Isabel tenía para darle."},{"id":"n02q2","type":"truefalse","prompt":"Según la reflexión de hoy, la Buena Noticia que necesitas puede venir de los labios de la persona a quien escuchas.","options":["Verdadero","Falso"],"correctIndex":0,"explanation":"Verdadero. Así termina el texto: escuchar no es solo dar; como María con Isabel, también recibimos lo que el otro tiene para ofrecernos."},{"id":"n02q3","prompt":"En Magnifica Humanitas 239, cuando el Papa dice «¡Cuidemos las relaciones!», ¿qué invita a proteger?","options":["Los encuentros en persona y la atención mutua, sobre todo con quienes viven solos","La privacidad de nuestros datos en las redes sociales","Las relaciones familiares por encima de las amistades","La comunicación digital con quienes viven lejos"],"correctIndex":0,"explanation":"El Papa pide proteger los encuentros presenciales y la atención recíproca, especialmente con quienes viven solos. Esa atención, dice el texto, no se compra ni se automatiza."}]'::jsonb, true)
ON CONFLICT ("id") DO NOTHING;

INSERT INTO "fiesta_days" ("id", "fiestaId", "dayNumber", "date", "label", "title", "piece", "pieceName", "layerImage",
  "theme", "prayer", "purpose", "source", "questions", "published") VALUES (
  'c0a5e5a0-2026-4000-8000-000000000203', 'c0a5e5a0-2026-4000-8000-0000000000aa', 3, '2026-12-18', 'Día 3 · Cuidar', 'Un Dios que necesita ser cuidado', 'capa-3-pesebre', 'El pesebre',
  '/fiestas/navidad/3-pesebre.svg',
  'Un potrillo se pone de pie poco después de nacer. Un bebé humano, en cambio, tarda meses en sostener solo su cabeza. Dios eligió nacer así: como el más frágil de todos, en brazos de otros.

El signo de hoy

Coloca una manta o unos pañales junto al pesebre, como memoria de la fragilidad de los pequeños. Y hoy ganas justamente el pesebre: el comedero de animales que María convirtió en cuna.

La Palabra de hoy

Lucas lo cuenta con una sencillez que conmueve: a María le llegó la hora, dio a luz a su hijo primogénito, «lo envolvió en pañales y lo acostó en un pesebre» (Lc 2,7). El que sostiene toda la creación acepta depender de los cuidados de una madre. No es una imagen decorativa: necesitar ayuda es parte de ser humano, y cuidar es una manera de responder al amor de Dios.

Lo que nos dice el Papa León XIV

El Papa pide una responsabilidad compartida en la educación digital y un acompañamiento que proteja la dignidad de niños y jóvenes. Lo llama una «forma concreta de caridad» (Magnifica Humanitas 238).

Como vicentinos

Santa Luisa de Marillac y las primeras Hijas de la Caridad hicieron del cuidado de los niños abandonados una tarea concreta y organizada. Los niños necesitan mucho más que cosas: seguridad, cariño, juego y tiempo. Si tienes hermanos, primos o sobrinos pequeños, o acompañas niños en la catequesis o la misión, eres parte de ese cuidado: dar ejemplo con la pantalla, escucharlos sin burlarte y avisar a un adulto responsable cuando algo no está bien.

Frase para guardar en el corazón: La ternura necesita responsabilidad.

¿Quién te cuidó cuando eras pequeño, y a quién te toca cuidar a ti ahora?

[[mas]]

Dinámica para jóvenes: Semáforo del cuidado. Lean situaciones inventadas (un amigo que respeta un límite, alguien que pide tu contraseña, un desconocido que pide una foto privada, un compañero que recibe burlas) y clasifíquenlas en verde, amarillo o rojo. Decidan qué hacer en cada caso: consultar, bloquear, guardar evidencia si corresponde o acudir a un adulto responsable, sin mostrar capturas reales. Cierren con tres recomendaciones para una convivencia digital segura.

Para compartir en grupo: ¿Qué significa que Dios haya querido necesitar cuidados? ¿Qué necesitan los niños además de comida y regalos?',
  'Niño Jesús, que encontraste abrigo en los brazos de María, protege a quienes crecen entre dificultades. Danos manos delicadas, adultos responsables y comunidades que sepan prevenir el daño y acompañar con ternura. Amén.',
  'Regala hoy tiempo sin pantallas a un niño de tu familia o de tu comunidad (jueguen, lean un cuento o armen juntos el pesebre), en un espacio compartido y con permiso de su familia.', 'Lucas 2,6-7 · Novena «Dios se hizo humano», Corazón de Paúl',
  '[{"id":"n03q1","type":"truefalse","prompt":"Según el texto de hoy, el Papa llama «forma concreta de caridad» al acompañamiento que protege la dignidad de niños y jóvenes en la educación digital.","options":["Verdadero","Falso"],"correctIndex":0,"explanation":"Verdadero (Magnifica Humanitas 238). Proteger a los pequeños, también en lo digital, es amor puesto en práctica y una responsabilidad compartida."},{"id":"n03q2","prompt":"Según la reflexión, ¿qué nos enseña que el Hijo de Dios aceptara depender de los cuidados de una madre?","options":["Que la fragilidad es una prueba que hay que superar cuanto antes","Que necesitar ayuda es parte de ser humano, y cuidar es una manera de responder al amor de Dios","Que los niños deben aprender pronto a valerse por sí mismos","Que el pesebre es, sobre todo, una imagen tierna para decorar"],"correctIndex":1,"explanation":"El texto dice que no es una imagen decorativa: necesitar ayuda es parte de ser humano, y cuidar es una manera de responder al amor de Dios."},{"id":"n03q3","prompt":"Cuidas a tus primos pequeños y uno te cuenta algo que te preocupa. Según lo leído hoy, ¿qué te toca hacer?","options":["Guardar el secreto para no perder su confianza","Preguntarle todos los detalles para saber exactamente qué pasó","Escucharlo sin burlarte y avisar a un adulto responsable","Resolverlo tú directamente con la persona implicada"],"correctIndex":2,"explanation":"La reflexión pide escuchar a los niños sin burlarse y avisar a un adulto responsable cuando algo no está bien: la ternura necesita responsabilidad."}]'::jsonb, true)
ON CONFLICT ("id") DO NOTHING;

INSERT INTO "fiesta_days" ("id", "fiestaId", "dayNumber", "date", "label", "title", "piece", "pieceName", "layerImage",
  "theme", "prayer", "purpose", "source", "questions", "published") VALUES (
  'c0a5e5a0-2026-4000-8000-000000000204', 'c0a5e5a0-2026-4000-8000-0000000000aa', 4, '2026-12-19', 'Día 4 · Acompañar', 'Jóvenes que necesitan algo más que una conexión', 'capa-5-ovejas', 'Las ovejas',
  '/fiestas/navidad/5-ovejas.svg',
  '¿Cuántos mensajes recibiste hoy? Ahora la pregunta difícil: ¿cuántas personas te preguntaron de verdad cómo estás y se quedaron a escuchar la respuesta?

El signo de hoy

Enciende una lámpara o una luz LED junto al pesebre, por los jóvenes que buscan sentido y esperanza. Hoy ganas las ovejas: Jesús, el Buen Pastor, llama a cada una por su nombre (Jn 10,3). No eres un número ni un perfil más.

La Palabra de hoy

Un hombre llega corriendo, se arrodilla ante Jesús y le pregunta qué hacer para tener vida eterna. Ha cumplido los mandamientos desde joven, pero busca algo más. Marcos cuenta que Jesús lo miró con amor y le propuso algo exigente: vender lo que tenía, darlo a los pobres y seguirlo (Mc 10,21). El hombre se fue triste, porque tenía muchos bienes. Jesús no lo trató como un caso perdido y respetó su libertad.

Lo que nos dice el Papa León XIV

El Papa habla de la capacidad de «reconocer un rostro» (Magnifica Humanitas 114): eso distingue el cuidado verdadero. Para acompañar a las nuevas generaciones hacen falta formación y cercanía.

Como vicentinos

Muchos jóvenes reciben mensajes todo el día y aun así se sienten solos: pesan las comparaciones, la presión por tener éxito y el miedo a no ser aceptados. El celo vicentino no impone respuestas; nace del deseo de que otros encuentren a Cristo y descubran su vocación. Acompañar no es controlar: es mirar con amor, orientar y respetar la libertad. Y si alguien atraviesa un sufrimiento serio, ayúdalo a buscar apoyo adecuado: la oración y la amistad no reemplazan la atención profesional cuando hace falta.

Frase para guardar en el corazón: Jesús lo miró con amor (Mc 10,21).

¿Quién de tu entorno está muy conectado, pero quizá se siente solo?

[[mas]]

Dinámica para jóvenes: Laboratorio de la amistad. En equipos, analicen casos inventados: un amigo que escucha, otro que exige tu ubicación o tus contraseñas, otro que te anima a participar y alguien que se burla cuando le pones un límite; distingan amistad, cuidado y control. Luego diseñen un encuentro juvenil que de verdad les gustaría organizar (deporte, música, voluntariado o diálogo), pensando cómo incluir a quien llega solo y cómo respetar a quien prefiere no participar.

Para compartir en grupo: ¿Cómo miró Jesús al joven del Evangelio? ¿Qué diferencia hay entre acompañar y controlar?',
  'Jesús, que miraste con amor a quien buscaba la vida eterna, ilumina los caminos de nuestros jóvenes. Danos paciencia para acompañar sus búsquedas, valentía para anunciarte y generosidad para confiarles responsabilidades. Amén.',
  'Invita hoy, en persona o por mensaje, a alguien que suele quedarse solo a sumarse a un plan concreto de tu grupo (la novena, un partido, un servicio) y respeta su respuesta si dice que no.', 'Marcos 10,17-22 · Juan 10,3 · Novena «Dios se hizo humano», Corazón de Paúl',
  '[{"id":"n04q1","type":"truefalse","prompt":"Según el texto de hoy, Jesús primero le propuso al hombre algo exigente y, después, cuando lo vio dudar, lo miró con amor.","options":["Verdadero","Falso"],"correctIndex":1,"explanation":"Falso. El orden es el inverso: Jesús lo miró con amor y luego le propuso vender sus bienes, darlos a los pobres y seguirlo (Mc 10,21). La mirada de amor va primero."},{"id":"n04q2","prompt":"Según Magnifica Humanitas 114, citada hoy, ¿qué distingue al cuidado verdadero?","options":["La capacidad de «reconocer un rostro»","Estar disponible en línea en todo momento","Tener siempre la respuesta correcta","Saber en dónde está el otro en cada momento"],"correctIndex":0,"explanation":"El Papa habla de «reconocer un rostro»: eso distingue el cuidado verdadero. Por eso hoy ganas las ovejas: el Buen Pastor llama a cada una por su nombre."},{"id":"n04q3","prompt":"Un amigo de tu grupo lleva semanas muy triste y dice que ya nada tiene sentido. Según lo leído hoy, ¿qué haría un vicentino?","options":["Rezar por él y esperar, porque la oración y la amistad bastan","Darle enseguida todas las respuestas para que deje de dudar","Acompañarlo de cerca y ayudarlo a buscar apoyo adecuado, también profesional","Revisar su celular para saber con quién está hablando"],"correctIndex":2,"explanation":"El texto dice que, ante un sufrimiento serio, hay que ayudar a buscar apoyo adecuado: la oración y la amistad no reemplazan la atención profesional cuando hace falta."}]'::jsonb, true)
ON CONFLICT ("id") DO NOTHING;

INSERT INTO "fiesta_days" ("id", "fiestaId", "dayNumber", "date", "label", "title", "piece", "pieceName", "layerImage",
  "theme", "prayer", "purpose", "source", "questions", "published") VALUES (
  'c0a5e5a0-2026-4000-8000-000000000205', 'c0a5e5a0-2026-4000-8000-0000000000aa', 5, '2026-12-20', 'Día 5 · Acoger', '¿Hay lugar para ellos en nuestra casa?', 'capa-4-buey-burro', 'El buey y el burro',
  '/fiestas/navidad/4-buey-burro.svg',
  '¿Sabías que la palabra griega que Lucas usa para «posada», katályma, también puede significar el cuarto de huéspedes de una casa? Sea como sea, no hubo lugar para ellos.

El signo de hoy

Pon junto al pesebre una puerta abierta de cartón o de papel. Hoy ganas el buey y el burro. Ojo: el Evangelio no los menciona; vienen de la tradición, inspirada en Isaías, donde el buey conoce a su dueño y el asno el pesebre de su amo (Is 1,3). Desde hace siglos los ponemos ahí como los que sí hicieron sitio cuando no había lugar.

La Palabra de hoy

Un edicto del emperador obliga a todos a empadronarse, y José sube de Nazaret a Belén con María, que está embarazada. Allí le llega la hora del parto, y el Hijo de Dios nace lejos de las seguridades que toda familia necesita, «porque no había lugar para ellos en la posada» (Lc 2,7). El Evangelio no dice quién les cerró la puerta; sí muestra que el Salvador llegó en medio de la precariedad.

Lo que nos dice el Papa León XIV

Para el Papa, la justicia debe partir de «los más vulnerables» (Magnifica Humanitas 78), y entre ellos nombra a migrantes y desplazados, que reclaman nuestra atención y nuestra participación.

Como vicentinos

Hoy también llega gente a un barrio, a un colegio o a un grupo sin conocer a nadie: familias desplazadas, migrantes o quien simplemente se siente fuera. A veces las puertas que cerramos no son de madera: son prejuicios, chistes sobre el origen de alguien o códigos internos que hacen sentir extraño al nuevo. El carisma vicentino organiza la hospitalidad: preguntar qué necesita quien llega, qué desea y qué puede aportar, sin hablar por él ni invadir su intimidad.

Frase para guardar en el corazón: No había lugar para ellos en la posada (Lc 2,7). Que en nosotros sí lo haya.

¿Quién podría encontrar en ti un espacio para comenzar de nuevo?

[[mas]]

Dinámica para jóvenes: El primer día. Imaginen que llega alguien nuevo a su grupo: no entiende las reglas, no conoce a nadie o le cuesta llegar. Diseñen un recorrido de bienvenida de principio a fin (quién saluda, cómo se explica la actividad, cómo se invita sin presionar) y revisen si su plan da por hecho que todos tienen celular, dinero o transporte. Elijan una barrera real que puedan quitar.

Para compartir en grupo: ¿Cuándo excluimos sin darnos cuenta? ¿Cómo acoger sin invadir la intimidad de nadie?',
  'Jesús de Belén, que viniste a habitar entre nosotros sin exigir privilegios, abre nuestras puertas. Que sepamos recibir con prudencia, respeto y alegría a quienes necesitan un hogar, una oportunidad o una comunidad. Amén.',
  'Sé hoy la persona de bienvenida: acércate a alguien nuevo o que suele quedarse aparte (en tu curso, tu trabajo, tu parroquia o tu grupo), salúdalo por su nombre y preséntale a otros.', 'Lucas 2,1-7 · Isaías 1,3 · Novena «Dios se hizo humano», Corazón de Paúl',
  '[{"id":"n05q1","type":"truefalse","prompt":"Según el texto de hoy, el Evangelio de Lucas cuenta que el dueño de la posada les cerró la puerta a José y a María.","options":["Verdadero","Falso"],"correctIndex":1,"explanation":"Falso. El texto lo subraya: el Evangelio no dice quién les cerró la puerta; sí muestra que el Salvador llegó en medio de la precariedad."},{"id":"n05q2","prompt":"Según el texto de hoy, ¿de dónde vienen el buey y el burro de nuestros pesebres?","options":["Del relato de Lucas, que los sitúa junto al pesebre","Del Evangelio de Mateo, junto con los magos","De Isaías 9, el anuncio del Príncipe de la paz","De la tradición, inspirada en Isaías 1,3"],"correctIndex":3,"explanation":"Los Evangelios no los mencionan. La tradición se inspiró en Isaías 1,3 (el buey conoce a su dueño y el asno el pesebre de su amo) y los pone como los que sí hicieron sitio."},{"id":"n05q3","prompt":"Llega a tu grupo una familia migrante. Según la reflexión de hoy, ¿qué significa «organizar la hospitalidad»?","options":["Explicar a los demás lo que esa familia necesita, para ahorrarle el mal rato","Preguntarles qué necesitan, qué desean y qué pueden aportar, sin invadir su intimidad","Reunir donaciones antes de conocerlos, para tener todo listo","Pedirles sus datos y su historia para saber cómo ayudarlos"],"correctIndex":1,"explanation":"El carisma vicentino organiza la hospitalidad preguntando a quien llega qué necesita, qué desea y qué puede aportar, sin hablar por él ni invadir su intimidad."}]'::jsonb, true)
ON CONFLICT ("id") DO NOTHING;

INSERT INTO "fiesta_days" ("id", "fiestaId", "dayNumber", "date", "label", "title", "piece", "pieceName", "layerImage",
  "theme", "prayer", "purpose", "source", "questions", "published") VALUES (
  'c0a5e5a0-2026-4000-8000-000000000206', 'c0a5e5a0-2026-4000-8000-0000000000aa', 6, '2026-12-21', 'Día 6 · Compartir', 'Los pobres también tienen nombre', 'capa-6-pastores', 'Los pastores',
  '/fiestas/navidad/6-pastores.svg',
  '¿Sabes cómo se llama la señora que vende en la esquina de tu casa? ¿O el guardia de tu colegio, o el señor que recoge la basura en tu barrio? A veces pasamos junto a las mismas personas cada día sin saber su nombre.

El signo de hoy

Ten un pan para compartir al final (no como gesto sacramental, y con una alternativa si alguien tiene alergias). Hoy ganas a los pastores: los primeros en recibir la gran noticia.

La Palabra de hoy

Unos pastores trabajan de noche cuidando su rebaño. De pronto, un ángel del Señor los envuelve en luz y les dice que no tengan miedo: trae una noticia de gran alegría para todo el pueblo. Les ha nacido un Salvador, y la señal será un niño envuelto en pañales y acostado en un pesebre (Lc 2,8-12). Dios no les pidió riqueza, prestigio ni estudios. Su predilección por los pequeños no excluye a nadie: empieza donde otros suelen olvidar.

Lo que nos dice el Papa León XIV

El Papa une la justicia social con el seguimiento de Jesús (Magnifica Humanitas 77) y recuerda que la comunión eucarística nos compromete con quienes sufren pobreza y exclusión.

Como vicentinos

En Navidad abundan las campañas de víveres y regalos, y son necesarias cuando responden a necesidades reales. Pero existe la solidaridad apurada: entregar, tomar la foto e irse, sin conocer a nadie. El hambre de una familia no siempre se resuelve con una funda de víveres. En Châtillon, san Vicente comprendió que la generosidad necesitaba organizarse para no agotarse en un solo día: la caridad afectiva tiene que volverse efectiva. Quien recibe ayuda no es un objeto de nuestra bondad: es un hermano, con nombre e historia.

Frase para guardar en el corazón: Quien recibe ayuda no es un objeto de nuestra bondad: es un hermano.

¿Tu forma de ayudar se parece más a una foto o a una amistad?

[[mas]]

Dinámica para jóvenes: De la ayuda al cambio. Presenten una familia inventada con ingresos inestables y dibujen un árbol: raíces (posibles causas), tronco (la situación) y ramas (consecuencias), separando lo que saben de lo que habría que preguntar. Propongan una respuesta inmediata y otra de acompañamiento a largo plazo, sin culpar a la familia de su pobreza, y elijan una acción que realmente puedan sostener.

Para compartir en grupo: ¿Qué diferencia hay entre entregar un regalo y acompañar? ¿Cómo evitar que la solidaridad se convierta en exhibición?',
  'Jesús, evangelizador de los pobres, haznos sensibles a las necesidades de nuestros hermanos. Que nuestra caridad sea generosa, organizada y perseverante; que aprendamos de quienes sufren y trabajemos por una vida digna para todos. Amén.',
  'Aprende hoy el nombre de alguien que te sirve cada día y casi nadie mira (quien limpia, el guardia, quien vende en la esquina) y salúdalo por su nombre; y si ayudas en una campaña, no fotografíes ni publiques a quienes reciben.', 'Lucas 2,8-12 · Novena «Dios se hizo humano», Corazón de Paúl',
  '[{"id":"n06q1","prompt":"Según la reflexión de hoy, la predilección de Dios por los pequeños…","options":["significa que Dios ama a los pobres en lugar de a los ricos","no excluye a nadie: empieza allí donde otros suelen olvidar","exige hacerse pobre para poder encontrarse con Jesús","pide que los pastores dejen su trabajo para seguirlo"],"correctIndex":1,"explanation":"El texto dice que esa predilección no excluye a nadie: empieza donde otros suelen olvidar. A los pastores, Dios no les pidió riqueza, prestigio ni estudios."},{"id":"n06q2","type":"truefalse","prompt":"Según el texto de hoy, las campañas de víveres y regalos de Navidad no son necesarias, porque son solidaridad apurada.","options":["Verdadero","Falso"],"correctIndex":1,"explanation":"Falso. El texto dice que son necesarias cuando responden a necesidades reales; lo que critica es entregar, tomar la foto e irse sin conocer a nadie."},{"id":"n06q3","prompt":"Según el texto, ¿qué frase resume lo que san Vicente comprendió en Châtillon?","options":["Los pobres son nuestros amos y señores","El amor es inventivo hasta el infinito","La caridad afectiva tiene que volverse efectiva","Hay que dar la vuelta a la medalla"],"correctIndex":2,"explanation":"En Châtillon, san Vicente vio que la generosidad necesitaba organizarse para no agotarse en un solo día: la caridad afectiva tiene que volverse efectiva."}]'::jsonb, true)
ON CONFLICT ("id") DO NOTHING;

INSERT INTO "fiesta_days" ("id", "fiestaId", "dayNumber", "date", "label", "title", "piece", "pieceName", "layerImage",
  "theme", "prayer", "purpose", "source", "questions", "published") VALUES (
  'c0a5e5a0-2026-4000-8000-000000000207', 'c0a5e5a0-2026-4000-8000-0000000000aa', 7, '2026-12-22', 'Día 7 · Reconciliar', 'Desarmar las palabras, reconstruir la paz', 'capa-7-angel', 'El ángel',
  '/fiestas/navidad/7-angel.svg',
  'Un estudio del MIT publicado en 2018 encontró que, en Twitter, las noticias falsas llegaban más lejos y más rápido que las verdaderas. Un rumor corre más que la verdad, y casi siempre empieza con un «reenviar».

El signo de hoy

Pon junto al pesebre una rama de olivo o de una planta de tu tierra, y guarda un momento de silencio por las víctimas de la violencia. Hoy ganas al ángel, que en Belén cantó: «Gloria a Dios en el cielo, y en la tierra paz a los hombres que ama el Señor» (Lc 2,14).

La Palabra de hoy

Isaías anuncia: «El pueblo que caminaba en tinieblas vio una gran luz», y habla de un niño que nos ha nacido y que se llamará «Príncipe de la paz» (Is 9,1-6). En algunas Biblias, como la que usa la novena, estos versículos se numeran 9,2 y 9,6. Esa esperanza no borra el sufrimiento, pero proclama que Dios no abandona a su pueblo. En Jesús reconocemos a quien viene a reconciliarnos con el Padre y a empezar un Reino de justicia y de paz.

Lo que nos dice el Papa León XIV

El Papa nos pide: «Desarmemos las palabras» (Magnifica Humanitas 214). La paz exige revisar cómo hablamos, defender la justicia y reconocer el sufrimiento de las víctimas.

Como vicentinos

En casa y en el grupo también hay pequeñas guerras: un comentario hiriente, una burla que se repite, un mensaje que reenviamos sin comprobar, una discusión donde solo importa ganar. A veces llamamos sinceridad a la crueldad. La mansedumbre, una virtud muy querida por san Vicente, no es debilidad: es fuerza interior para actuar sin odio y defender al vulnerable. Y la paz cristiana pide verdad y reparación, pero nunca obliga a una víctima a volver a un lugar inseguro.

Frase para guardar en el corazón: Antes de publicar o responder, pregúntate si tus palabras sirven a la verdad y al bien.

¿Qué mensaje, comentario o chiste no deberías reenviar hoy?

[[mas]]

Dinámica para jóvenes: Antes de reenviar. Simulen un chat donde circula un rumor inventado y decidan en equipos qué hacer antes de reenviar: detenerse, verificar, proteger la privacidad y apoyar a la persona afectada. Practiquen una respuesta firme que no humille e identifiquen cuándo hay que acudir a un adulto o a una autoridad. Cierren con tres acuerdos de comunicación respetuosa para su grupo y sus redes.

Para compartir en grupo: ¿Cómo reaccionamos ante rumores o burlas? ¿Cómo defender la verdad sin reproducir la violencia?',
  'Príncipe de la Paz, transforma nuestras palabras y nuestros gestos. Danos mansedumbre para actuar sin odio, fortaleza para defender al que sufre y sabiduría para buscar la justicia. Que nuestras comunidades sean lugares seguros de encuentro. Amén.',
  'Ponte hoy un filtro: antes de reenviar, comentar o responder, pregúntate si es verdad, si es necesario y si hace bien; si en tu grupo circula una burla, no la sigas, y si alguien corre peligro, avisa a un adulto de confianza.', 'Isaías 9,1-6 · Lucas 2,13-14 · Novena «Dios se hizo humano», Corazón de Paúl',
  '[{"id":"n07q1","type":"truefalse","prompt":"Según el texto de hoy, la paz cristiana pide verdad y reparación; por eso la víctima debe volver a encontrarse con quien le hizo daño y reconciliarse cuanto antes.","options":["Verdadero","Falso"],"correctIndex":1,"explanation":"Falso. El texto dice que la paz cristiana pide verdad y reparación, pero nunca obliga a una víctima a volver a un lugar inseguro. La protección va primero."},{"id":"n07q2","prompt":"Según la reflexión, ¿qué es la mansedumbre, la virtud tan querida por san Vicente?","options":["Callar ante una injusticia para no crear conflictos","Fuerza interior para actuar sin odio y defender al vulnerable","Decir siempre lo que uno piensa, aunque hiera, por sinceridad","Evitar los temas difíciles para cuidar la paz del grupo"],"correctIndex":1,"explanation":"La mansedumbre no es debilidad: es fuerza interior para actuar sin odio y defender al vulnerable. Y el texto advierte que a veces llamamos sinceridad a la crueldad."},{"id":"n07q3","prompt":"¿Qué dice el texto de hoy sobre la luz que anuncia Isaías al pueblo que caminaba en tinieblas?","options":["Que borra de una vez el sufrimiento del pueblo","Que solo llegará al final de los tiempos","Que no borra el sufrimiento, pero proclama que Dios no abandona a su pueblo","Que estaba reservada a quienes ya vivían en paz"],"correctIndex":2,"explanation":"La esperanza de Isaías no niega el dolor: proclama que Dios no abandona a su pueblo. En Jesús, el Príncipe de la paz, reconocemos a quien viene a reconciliarnos."}]'::jsonb, true)
ON CONFLICT ("id") DO NOTHING;

INSERT INTO "fiesta_days" ("id", "fiestaId", "dayNumber", "date", "label", "title", "piece", "pieceName", "layerImage",
  "theme", "prayer", "purpose", "source", "questions", "published") VALUES (
  'c0a5e5a0-2026-4000-8000-000000000208', 'c0a5e5a0-2026-4000-8000-0000000000aa', 8, '2026-12-23', 'Día 8 · Construir', 'Construir un mundo que tenga corazón', 'capa-8-jose', 'San José',
  '/fiestas/navidad/8-jose.svg',
  '¿Sabías que la palabra griega que el Evangelio usa para el oficio de José, téktōn, no significa solo «carpintero»? Puede referirse a un artesano o constructor que trabajaba la madera, la piedra o ambas.

El signo de hoy

Coloca junto al pesebre las herramientas de san José, reales o dibujadas (si son reales, lejos del alcance de los niños). Hoy ganas a san José: el trabajador de Nazaret, en cuyo hogar y taller creció Jesús.

La Palabra de hoy

Jesús vuelve a Nazaret y enseña en la sinagoga. Sus vecinos se asombran, pero enseguida desconfían: «¿No es este el hijo del carpintero?» (Mt 13,55). Conocen a su madre y a sus parientes, y no imaginan que Dios pueda hablarles desde una historia tan cotidiana. Por su falta de fe, Jesús hizo allí pocos milagros. Nazaret nos revela la dignidad de lo de cada día: cultivar, cocinar, estudiar, construir, cuidar un hogar.

Lo que nos dice el Papa León XIV

El Papa recuerda la «protección de los trabajadores» (Magnifica Humanitas 148) y pide orientar las decisiones tecnológicas y económicas hacia la justicia.

Como vicentinos

La inteligencia artificial y otras herramientas pueden ayudar a aprender, comunicarse y trabajar, pero también pueden aumentar desigualdades y dejar fuera a quien no tiene acceso. La pregunta cristiana no es solo qué puede hacer una tecnología, sino a quién sirve y quién responde por su uso. San Vicente y santa Luisa supieron reunir talentos distintos para responder a las necesidades de su tiempo; por algo san Vicente decía: «El amor es inventivo hasta el infinito». Pon lo que sabes al servicio de quien no domina un dispositivo, sin decidir por él y respetando su privacidad.

Frase para guardar en el corazón: La eficiencia no puede convertirse en medida del valor de una persona.

¿Qué sabes hacer tú que podría hacerle la vida más fácil a alguien esta semana?

[[mas]]

Dinámica para jóvenes: Tecnología al servicio de todos. Elijan una necesidad real y sencilla, como explicar los horarios de la parroquia o enseñar a usar una función del celular, y diseñen un tutorial breve con información comprobada. Si usan inteligencia artificial, revisen lo que produce y no introduzcan datos privados; hagan también una versión en papel para quien no tiene internet y pruébenla con una persona voluntaria.

Para compartir en grupo: ¿Cuándo una tecnología puede excluir a alguien? ¿Cómo distinguir eficiencia de verdadero servicio?',
  'Jesús de Nazaret, bendice a quienes trabajan y a quienes buscan un empleo digno. Enséñanos a usar con sabiduría nuestras herramientas, a compartir los dones recibidos y a construir una sociedad donde nadie sea descartado. Amén.',
  'Ayuda hoy a un familiar o vecino mayor con algo que sabes hacer (una función del celular, un trámite en línea, una tarea escolar de un hermano), enseñándole paso a paso sin hacerlo por él y sin pedirle sus contraseñas.', 'Mateo 13,54-58 · Novena «Dios se hizo humano», Corazón de Paúl',
  '[{"id":"n08q1","prompt":"Según el texto de hoy, ¿por qué Jesús hizo pocos milagros en Nazaret?","options":["Porque sus vecinos no lo dejaron enseñar en la sinagoga","Por la falta de fe de quienes no imaginaban que Dios les hablara desde algo tan cotidiano","Porque quería mantener oculta su identidad hasta la Pascua","Porque prefería enseñar antes que hacer milagros"],"correctIndex":1,"explanation":"Sus vecinos lo conocían como «el hijo del carpintero» y no imaginaban que Dios pudiera hablarles desde una historia tan cotidiana. Por su falta de fe, hizo allí pocos milagros."},{"id":"n08q2","type":"truefalse","prompt":"Según la reflexión de hoy, ante una tecnología la pregunta cristiana no es solo qué puede hacer, sino a quién sirve y quién responde por su uso.","options":["Verdadero","Falso"],"correctIndex":0,"explanation":"Verdadero. Por eso la frase del día dice que la eficiencia no puede convertirse en medida del valor de una persona."},{"id":"n08q3","prompt":"Tu abuela te pide ayuda con un trámite en línea. Según lo leído hoy, ¿cómo ayudaría un vicentino?","options":["Acompañándola sin decidir por ella y respetando su privacidad","Haciéndolo con sus claves, para terminar más rápido","Recomendándole una aplicación de inteligencia artificial que lo haga sola","Pidiéndole todos sus datos para tenerlos guardados por si acaso"],"correctIndex":0,"explanation":"La reflexión invita a poner lo que sabes al servicio de quien no domina un dispositivo, sin decidir por él y respetando su privacidad."}]'::jsonb, true)
ON CONFLICT ("id") DO NOTHING;

INSERT INTO "fiesta_days" ("id", "fiestaId", "dayNumber", "date", "label", "title", "piece", "pieceName", "layerImage",
  "theme", "prayer", "purpose", "source", "questions", "published") VALUES (
  'c0a5e5a0-2026-4000-8000-000000000209', 'c0a5e5a0-2026-4000-8000-0000000000aa', 9, '2026-12-24', 'Día 9 · Amar', 'Y Dios puso su morada entre nosotros', 'capa-10-nino', 'El Niño Jesús',
  '/fiestas/navidad/10-nino.svg',
  '¿Sabías que, cuando san Juan escribe que el Verbo «habitó entre nosotros», usa un verbo griego que literalmente significa «puso su tienda» o «acampó»? Dios no vino de visita: armó su carpa en medio de nuestro barrio.

El signo de hoy

Hoy el signo es el mismo Niño Jesús. Reúne los ocho signos anteriores (el pesebre vacío, la silla, la manta, la lámpara, la puerta, el pan, la rama y las herramientas) y coloca con cariño su imagen en el pesebre. Es la figura que ganas hoy: el centro de todo.

La Palabra de hoy

Juan nos lleva al corazón de la Navidad: en el principio existía el Verbo, por él se hizo todo, y en él estaba la vida, la luz que brilla en las tinieblas. Y «el Verbo se hizo carne y habitó entre nosotros» (Jn 1,14). El Niño de Belén no es solo un símbolo de ternura: es el Hijo de Dios, verdadero Dios y verdadero hombre, que entra en nuestra historia para salvarnos del pecado y abrirnos el camino al Padre.

Lo que nos dice el Papa León XIV

El Papa enseña que la Encarnación y la Pascua son el fundamento de nuestra «unidad eclesial» (Magnifica Humanitas 234). La Eucaristía nos reúne en Cristo y nos envía al servicio de los pobres.

Como vicentinos

En estos nueve días miramos nuestra humanidad desde Jesús, y todo encuentra su centro en su amor. No nos salvamos por nuestras buenas obras: respondemos al regalo de la gracia con una vida que se hace caridad. San Vicente nos enseñó a reconocer a Cristo en los pobres. Y la misión no termina esta noche: si prometiste una ayuda, cúmplela; si aprendiste a escuchar, no vuelvas a la indiferencia.

Frase para guardar en el corazón: Y el Verbo se hizo carne y habitó entre nosotros (Jn 1,14).

¿Qué gesto de amor de esta novena quieres convertir en hábito?

[[mas]]

Dinámica para jóvenes: Lo que sigue en enero. Revisen los compromisos de la novena y escojan uno que puedan sostener durante cuatro semanas. Diseñen un plan sencillo (necesidad acordada con las personas, objetivo, acciones, responsables voluntarios y fecha de revisión) y decidan cómo sabrán si de verdad ayuda: preguntándoselo a quienes participan.

Para compartir en grupo: ¿Qué hemos aprendido sobre el misterio de la Encarnación? ¿Cómo permanecer unidos a Cristo más allá de la Navidad?',
  'Niño Jesús, Palabra eterna del Padre, gracias por habitar nuestra humanidad. Salva y renueva nuestros corazones; bendice nuestras familias y comunidades. Haz que, unidos a ti, llevemos la alegría del Evangelio a los pobres y vivamos una caridad que permanezca. Amén.',
  'Antes de dormir, escribe en un papel el compromiso de esta novena que quieres mantener en enero (qué harás, con quién y cuándo lo revisarás) y déjalo junto a tu pesebre, cerca del Niño.', 'Juan 1,1-5.14 · Novena «Dios se hizo humano», Corazón de Paúl',
  '[{"id":"n09q1","type":"truefalse","prompt":"Según el texto de hoy, el Papa enseña que la Encarnación y la Navidad son el fundamento de nuestra «unidad eclesial».","options":["Verdadero","Falso"],"correctIndex":1,"explanation":"Falso. El texto dice que son la Encarnación y la Pascua (Magnifica Humanitas 234). Y la Eucaristía nos reúne en Cristo y nos envía al servicio de los pobres."},{"id":"n09q2","prompt":"Según la reflexión, ¿qué relación hay entre la salvación y nuestras buenas obras?","options":["Las buenas obras nos ganan la salvación si son suficientes","Respondemos al regalo de la gracia con una vida que se hace caridad","Las obras no importan: basta con creer en el Niño","Primero hay que salvarse y después, si se puede, servir"],"correctIndex":1,"explanation":"El texto dice: no nos salvamos por nuestras buenas obras; respondemos al regalo de la gracia con una vida que se hace caridad."},{"id":"n09q3","prompt":"¿Qué subraya el dato de hoy sobre el verbo que Juan usa para «habitó» (literalmente «puso su tienda»)?","options":["Que Jesús vivió como nómada en el desierto","Que la presencia de Dios entre nosotros fue solo pasajera","Que Dios no vino de visita: puso su morada en medio de nosotros"],"correctIndex":2,"explanation":"El texto lo resume así: Dios no vino de visita, armó su carpa en medio de nuestro barrio. Por eso el título del día: Dios puso su morada entre nosotros."}]'::jsonb, true)
ON CONFLICT ("id") DO NOTHING;

INSERT INTO "fiesta_days" ("id", "fiestaId", "dayNumber", "date", "label", "title", "piece", "pieceName", "layerImage",
  "theme", "prayer", "purpose", "source", "questions", "published") VALUES (
  'c0a5e5a0-2026-4000-8000-000000000210', 'c0a5e5a0-2026-4000-8000-0000000000aa', 10, '2026-12-25', 'Día de Navidad', '¡Nació! Y la misión apenas comienza', 'capa-2-estrella', 'La estrella',
  '/fiestas/navidad/2-estrella.svg',
  '¿Sabías que la Navidad no termina hoy? La Iglesia la celebra durante ocho días como si fueran un solo gran día, la octava de Navidad, y el tiempo de Navidad sigue hasta la fiesta del Bautismo del Señor.

La estrella de hoy

Hoy ganas la estrella, que brilla sobre Belén. Ya está completo: el establo, María, el pesebre, las ovejas, el buey y el burro, los pastores, el ángel, José y el Niño. Pero la estrella no se queda quieta: guía a los magos de Oriente, que ya vienen en camino (Mt 2,1-2). La Iglesia celebra su llegada en la Epifanía, tradicionalmente el 6 de enero.

La Palabra de hoy

Lucas cuenta que, en Belén, un ángel anunció a unos pastores una gran alegría y una multitud del cielo alabó a Dios (Lc 2,13-14). Los pastores fueron de prisa, encontraron a María, a José y al niño acostado en el pesebre, y volvieron glorificando a Dios (Lc 2,15-20). Juan lo dice en una sola frase: el Verbo se hizo carne y habitó entre nosotros (Jn 1,14).

Nueve verbos para llevar

En esta novena aprendiste nueve verbos que Dios conjugó primero en Belén: ser humanos, escuchar, cuidar, acompañar, acoger, compartir, reconciliar, construir y amar. No son una lista para memorizar: son una forma de vivir.

Como vicentinos

San Vicente decía: «Amemos a Dios, hermanos míos, amemos a Dios, pero que sea a costa de nuestros brazos y con el sudor de nuestra frente». Por eso, hoy, entre la fiesta y los abrazos, elige un solo compromiso para enero: una visita que vas a repetir, una ayuda que vas a cumplir, alguien a quien vas a seguir escuchando. Mejor uno realista que diez olvidados. Que cuando desarmes el pesebre, quede algo armado en ti.

Frase para guardar en el corazón: Hoy les ha nacido un Salvador, que es el Mesías, el Señor (Lc 2,11).

¿Qué único compromiso vas a mantener vivo en enero?

[[mas]]

Dinámica para jóvenes: Pesebre con rostros. Reúnanse frente al pesebre terminado; cada uno señala la figura que más le habló estos días y dice en una frase por qué. Luego, en una hoja común, escriban el compromiso del grupo para enero: qué necesidad, con quién, quién se encarga y qué día lo revisarán.

Para compartir en grupo: ¿Cuál de los nueve verbos de la novena te costó más vivir? ¿Qué compromiso vamos a sostener juntos en enero y cómo sabremos si realmente ayudó?',
  'Niño Jesús, que naciste en Belén y quisiste compartir nuestra humanidad, gracias por quedarte con nosotros. Que la luz de tu estrella nos guíe hacia los pobres y hacia quienes viven solos. Haz que lo que aprendimos en esta novena no se apague con las fiestas, sino que se convierta en una caridad que permanezca. Amén.',
  'Escribe hoy, en una sola frase, tu compromiso para enero (qué harás, con quién y cuándo) y cuéntaselo a alguien de confianza o a tu grupo para que te ayude a cumplirlo.', 'Lucas 2,1-20 · Juan 1,14 · Mateo 2,1-2 · inspirado en la Novena «Dios se hizo humano», Corazón de Paúl',
  '[{"id":"n10q1","type":"truefalse","prompt":"Según el texto de hoy, la octava de Navidad son ocho días celebrados como un solo gran día, y con ella termina el tiempo de Navidad.","options":["Verdadero","Falso"],"correctIndex":1,"explanation":"Falso. El texto dice que, tras la octava, el tiempo de Navidad sigue hasta la fiesta del Bautismo del Señor."},{"id":"n10q2","prompt":"Según el texto, ¿por qué «la estrella no se queda quieta»?","options":["Porque anuncia que la novena ha terminado","Porque guía a los magos de Oriente, que ya vienen en camino","Porque señala a los pastores el camino de regreso","Porque representa los deseos para el año nuevo"],"correctIndex":1,"explanation":"La estrella guía a los magos (Mt 2,1-2), cuya llegada la Iglesia celebra en la Epifanía, tradicionalmente el 6 de enero."},{"id":"n10q3","prompt":"¿Qué propone la reflexión de hoy para enero?","options":["Elegir un solo compromiso realista: mejor uno que diez olvidados","Mantener a la vez los nueve compromisos de la novena","Esperar a la próxima Navidad para volver a servir","Repetir la novena una vez al mes"],"correctIndex":0,"explanation":"El texto invita a elegir un solo compromiso (una visita, una ayuda, alguien a quien seguir escuchando), porque la misión no concluye en Navidad."},{"id":"n10q4","prompt":"Hoy se cita a san Vicente: «…pero que sea a costa de nuestros brazos y con el sudor de nuestra frente». ¿Qué quiere decir en la reflexión?","options":["Que el trabajo manual vale más que la oración","Que solo quien trabaja duro merece el amor de Dios","Que la caridad vale más cuanto más cansa","Que el amor a Dios se demuestra en obras concretas de servicio"],"correctIndex":3,"explanation":"La reflexión usa la frase para pasar del sentimiento a la acción: por eso propone elegir un compromiso concreto para enero."}]'::jsonb, true)
ON CONFLICT ("id") DO NOTHING;

