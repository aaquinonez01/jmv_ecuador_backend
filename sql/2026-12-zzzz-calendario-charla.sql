-- Año Vicenciano: la historia como una conversación entre Vale y Mati (con mini preguntas).
-- Formato (editable en el admin): una línea por mensaje «Vale: …» o «Mati: …»;
-- «Quiz: pregunta | opción | *opción correcta | opción». Idempotente: no pisa lo editado.
ALTER TABLE "calendar_dates" ADD COLUMN IF NOT EXISTS "dialogue" text;

UPDATE "calendar_dates" SET "dialogue" = COALESCE("dialogue", $d$Mati: Vale, ¿por qué hoy dicen «Madre de Dios»? ¿Dios tiene mamá? 🤯
Vale: ¡Esa es la pregunta! El niño que María tuvo en brazos en Belén es el Hijo de Dios hecho hombre.
Vale: Y ella es de verdad su mamá. Por eso la llamamos Madre de Dios.
Mati: Ah… ¿y por qué justo el 1 de enero?
Vale: Porque son ocho días después de Navidad: la octava. Y es la fiesta mariana más antigua 🌟
Quiz: ¿Cuántos días después de Navidad cae esta fiesta? | 3 días | *8 días | 40 días
Mati: Oye, y en la tele dicen que hoy también es el día de la paz 🕊️
Vale: ¡Sí! Desde 1968, el 1 de enero es la Jornada Mundial de la Paz. El Papa manda un mensaje a todo el mundo.
Mati: O sea que empezamos el año pidiendo paz… y con María.
Vale: Exacto. Antes de las metas y los planes, ponemos el año en sus manos 💙
Vale: Ella guardaba todo en su corazón. Nos enseña a estar atentos a lo que Dios va haciendo cada día.
Mati: Me gusta. Le voy a pedir por mis estudios, mi familia y mi grupo 🙏
Quiz: ¿Qué celebra hoy también el mundo? | *La Jornada Mundial de la Paz | El Día de la Juventud | La Epifanía$d$), "updatedAt" = now() WHERE "slug" = 'santa-maria-madre-de-dios';
UPDATE "calendar_dates" SET "dialogue" = COALESCE("dialogue", $d$Mati: ¿Quién es esa hermana que siempre nombran con Ozanam?
Vale: ¡Sor Rosalía Rendu! Hija de la Caridad. Vivió más de 50 años en el barrio más pobre de París 🏘️
Mati: ¿50 años en el mismo barrio?
Vale: Sí, el Mouffetard. Sabía el nombre de cada familia. Abría escuelas, visitaba enfermos, conseguía trabajo y comida.
Mati: Uf, pero eran tiempos difíciles, ¿no?
Vale: Durísimos: cólera, revoluciones, barricadas… Cuando todos huían, ella se quedaba 💪
Vale: En 1848 se puso entre los soldados y un herido para protegerlo, sin importarle de qué bando era.
Mati: ¡Qué valiente! 😮
Quiz: ¿A qué jóvenes universitarios enseñó a visitar a los pobres? | A los primeros jesuitas | *A Federico Ozanam y sus amigos | A los Cruzados
Vale: Les dio direcciones de familias pobres y les enseñó a visitarlas con respeto. Así nacieron las Conferencias de San Vicente.
Mati: ¿Y cuál era su secreto?
Vale: Sencillo: ver el rostro de Cristo en cada persona ✨$d$), "updatedAt" = now() WHERE "slug" = 'beata-rosalia-rendu';
UPDATE "calendar_dates" SET "dialogue" = COALESCE("dialogue", $d$Vale: Mati, ¿por qué las hermanas andan tan felices hoy?
Mati: ¡Hoy renuevan sus votos! Las Hijas de la Caridad de todo el mundo, el mismo día 🌍
Vale: ¿Renuevan? ¿No son para siempre?
Mati: Lo curioso es que sus votos duran un año. Cada año eligen libremente volver a decir que sí.
Vale: ¡Wow! Lo eligen otra vez cada año 😮
Mati: En silencio, durante la misa. En más de noventa países.
Quiz: ¿Por qué eligieron el 25 de marzo? | Porque es fin de mes | *Es la Anunciación: el «hágase» de María | Porque es Semana Santa
Mati: El 25 de marzo de 1642, Santa Luisa y cuatro hermanas hicieron sus votos por primera vez.
Vale: Y muchas nos acompañan como asesoras en JMV 💙
Mati: Hoy es buen día para darles las gracias.
Vale: Y para pensar qué «sí» renuevo yo: con mi familia, mi grupo y con Dios 🙏$d$), "updatedAt" = now() WHERE "slug" = 'renovacion-de-votos-hijas-de-la-caridad';
UPDATE "calendar_dates" SET "dialogue" = COALESCE("dialogue", $d$Vale: Mati, ¿quiénes son los padres paúles?
Mati: Los misioneros de San Vicente: la Congregación de la Misión. ¡Hoy es su cumpleaños! 🎂
Vale: ¿Cómo empezó?
Mati: San Vicente no podía olvidar a la gente del campo: familias pobres que casi nunca escuchaban de Dios.
Mati: Unos esposos ricos, los Gondi, decidieron apoyar su sueño: sacerdotes que misionaran por los pueblos.
Quiz: ¿Dónde se firmó el contrato de fundación en 1625? | En Roma | *En la casa de los Gondi, en París | En un barco
Vale: ¿Un contrato ante notarios? 😂 Muy serio.
Mati: ¡Sí! Los Gondi pusieron el dinero y Vicente reunió a los misioneros.
Mati: En 1633 el Papa la reconoció para toda la Iglesia. Hoy están en los cinco continentes, también en Ecuador.
Vale: ¿Y qué tienen que ver con JMV?
Mati: ¡Mucho! Su Superior General es también el Director General de nuestra asociación 💙$d$), "updatedAt" = now() WHERE "slug" = 'fundacion-congregacion-de-la-mision';
UPDATE "calendar_dates" SET "dialogue" = COALESCE("dialogue", $d$Vale: ¿Cómo nació la Sociedad de San Vicente de Paúl?
Mati: Con un universitario de 20 años: Federico Ozanam 🎓
Mati: En los debates le decían: «Ustedes los cristianos hablan mucho, pero ¿qué hacen por los pobres?».
Vale: Auch 😬 ¿Y qué hizo?
Mati: Le dolió… pero lo movió. Con unos amigos decidieron dejar de solo opinar.
Quiz: ¿Qué decidieron hacer? | Escribir un libro | *Visitar a familias pobres en sus casas | Hacer una protesta
Mati: El 23 de abril de 1833 nació la primera Conferencia de Caridad.
Vale: ¿Y quién les enseñó?
Mati: Sor Rosalía Rendu, que conocía el barrio como nadie 💪
Vale: Y ese grupito de amigos hoy está en todo el mundo… ¡también en Ecuador!
Mati: La fe joven no se queda en palabras 🔥$d$), "updatedAt" = now() WHERE "slug" = 'fundacion-sociedad-de-san-vicente-de-paul';
UPDATE "calendar_dates" SET "dialogue" = COALESCE("dialogue", $d$Mati: Vale, ¿Santa Luisa fue monja desde chiquita?
Vale: ¡Para nada! Creció sin conocer a su mamá, quiso ser religiosa y no la aceptaron.
Vale: Se casó, tuvo un hijo y quedó viuda joven. Vivía con muchas dudas y angustias 😔
Mati: ¿Y qué cambió?
Vale: San Vicente se volvió su guía y le mostró que Dios la necesitaba entre los pobres 💙
Vale: Tenía un talento enorme para organizar, formar y animar a la gente.
Quiz: ¿Qué fundó con San Vicente en 1633? | Una universidad | *Las Hijas de la Caridad | Un hospital militar
Mati: ¡Las hermanas que nos acompañan en JMV!
Vale: Ellas atendieron hospitales, niños abandonados, presos y ancianos.
Mati: ¿Y por qué la fiesta es el 9 de mayo?
Vale: Antes era el 15 de marzo, pero desde 2016 se celebra en mayo, fuera de Cuaresma 🌷$d$), "updatedAt" = now() WHERE "slug" = 'santa-luisa-de-marillac';
UPDATE "calendar_dates" SET "dialogue" = COALESCE("dialogue", $d$Mati: ¿Un santo que escalaba montañas? 🏔️
Vale: ¡Sí! Pier Giorgio Frassati. Estudiaba ingeniería, hacía bromas con sus amigos y amaba la montaña.
Mati: Suena a alguien de mi grupo 😂
Vale: Era de una familia rica de Turín, pero a los 17 entró a la Sociedad de San Vicente de Paúl.
Vale: A veces regalaba su pasaje de tranvía o su abrigo y volvía caminando a casa 🧥
Quiz: ¿Qué significa su lema «Verso l'alto»? | Siempre adelante | *Hacia lo alto | Nunca te rindas
Mati: ¿Y cómo murió?
Vale: Con 24 años, de polio, probablemente contagiada visitando enfermos.
Vale: A su funeral llegaron cientos de pobres que su familia no conocía 😢
Mati: Los ayudaba en secreto…
Vale: El papa León XIV lo canonizó en 2025. ¡Un santo joven y de nuestra familia! ✨$d$), "updatedAt" = now() WHERE "slug" = 'san-pier-giorgio-frassati';
UPDATE "calendar_dates" SET "dialogue" = COALESCE("dialogue", $d$Vale: Mati, ¿quién es San Francisco Regis Clet?
Mati: Un padre paúl francés, profe de futuros misioneros… que con más de 40 años dijo: «¡Yo también quiero ir!» 🚢
Vale: ¿A dónde?
Mati: ¡A China! En 1791. Allí ser cristiano era peligroso.
Mati: Casi 30 años caminando enormes distancias, visitando comunidades escondidas, muchas veces solo.
Vale: Wow… y aprendió el idioma, ¿no?
Mati: Sí, y las costumbres, para estar cerca de la gente 💛
Quiz: ¿Cómo se llama hoy la ciudad donde lo encarcelaron? | Pekín | *Wuhan | Shanghái
Mati: En 1820, con más de 70 años, dio la vida por su fe.
Vale: Nunca es tarde para decir que sí a Dios 🙏$d$), "updatedAt" = now() WHERE "slug" = 'san-francisco-regis-clet';
UPDATE "calendar_dates" SET "dialogue" = COALESCE("dialogue", $d$Vale: Mati, ¿cómo llegó JMV a Ecuador? 🇪🇨
Mati: Todo empezó con un viaje. Sor Noemí Miño, Hija de la Caridad, fue a un encuentro en México.
Mati: Volvió con la idea clara: los jóvenes de aquí también necesitaban crecer en la fe con María y servir a los pobres.
Quiz: ¿Qué día se fundó JMV en Ecuador? | 1 de enero | *18 de julio de 1995 | 27 de noviembre
Vale: ¡El mismo día de la primera aparición de la Virgen a Santa Catalina! 😍
Mati: Y el primer grupo se llamó «Medalla Milagrosa», en Quito.
Vale: ¿Y luego?
Mati: Un equipo de jóvenes empezó a visitar y acompañar grupos en otras ciudades.
Vale: Y hoy JMV es un segundo hogar para miles de jóvenes ecuatorianos 💙
Mati: Hoy toca celebrar en grande: agradecer, recordar y seguir sembrando 🎉$d$), "updatedAt" = now() WHERE "slug" = 'fundacion-de-jmv-ecuador';
UPDATE "calendar_dates" SET "dialogue" = COALESCE("dialogue", $d$Vale: Mati, cuéntame lo de la noche del 18 de julio 🌙
Mati: París, 1830. Catalina Labouré tenía 24 años y era novicia de las Hijas de la Caridad.
Mati: Cerca de las once y media de la noche, un niño vestido de blanco la despertó y la llevó a la capilla.
Vale: ¿Un niño? 😮
Mati: Sí. Y al rato apareció la Virgen y se sentó junto al altar.
Quiz: ¿Qué hizo Catalina? | Salió corriendo | *Se arrodilló y apoyó las manos en sus rodillas | Llamó a las demás
Mati: Hablaron largo rato, como una hija con su mamá 💙
Vale: ¿Y qué tiene que ver con nosotros?
Mati: Según nuestra historia, la Virgen quiso una asociación de jóvenes que la tuvieran como madre.
Vale: ¡Por eso esa noche se recuerda como el nacimiento de JMV! 🎂
Mati: María se acerca a los jóvenes y los toma en serio ✨$d$), "updatedAt" = now() WHERE "slug" = 'primera-aparicion-de-la-virgen-a-santa-catalina';
UPDATE "calendar_dates" SET "dialogue" = COALESCE("dialogue", $d$Vale: ¿Quién es San Justino de Jacobis?
Mati: Un misionero italiano que en 1839 fue enviado a Etiopía 🌍
Mati: Una tierra cristiana desde hacía siglos, con su propia tradición muy rica.
Vale: ¿Y qué hizo al llegar?
Mati: No llegó a imponer nada. Aprendió el idioma, se vistió como la gente y comía lo mismo que ellos.
Quiz: ¿Qué quería para la Iglesia de allí? | Que fuera igual a la de Italia | *Que tuviera rostro etíope | Que hablara latín
Mati: Por eso formó sacerdotes del lugar.
Vale: Pero no fue fácil, ¿verdad?
Mati: Cárceles, destierros, persecuciones… y siguió caminando cerca de los pobres.
Vale: Para servir de verdad hay que escuchar y respetar al otro tal como es 💛$d$), "updatedAt" = now() WHERE "slug" = 'san-justino-de-jacobis';
UPDATE "calendar_dates" SET "dialogue" = COALESCE("dialogue", $d$Vale: Mati, ¿cuál fue la primera obra de San Vicente?
Mati: Las Caridades, en 1617. ¡Todo empezó un domingo antes de misa! ⛪
Mati: Le contaron que una familia entera estaba enferma en una casa alejada y sin nadie que la cuidara.
Vale: ¿Y qué hizo?
Mati: Lo contó en el sermón… y esa tarde mucha gente fue a llevarles comida y ayuda 🍲
Vale: ¡Qué bien!
Mati: Sí, pero Vicente pensó: «Hoy les sobra todo y mañana quizá no tengan nada».
Quiz: ¿Qué hizo entonces San Vicente? | Pidió más dinero | *Organizó a un grupo de mujeres para turnarse cada día | Se fue de viaje
Mati: Así nació la primera Cofradía de la Caridad. Hoy es la AIC, en todo el mundo.
Vale: Ayudar una vez es bueno… organizarse para ayudar siempre, ¡mejor! 💪$d$), "updatedAt" = now() WHERE "slug" = 'fundacion-de-las-caridades-aic';
UPDATE "calendar_dates" SET "dialogue" = COALESCE("dialogue", $d$Mati: Vale, ¿Ozanam no es el de los universitarios?
Vale: ¡Ese! Nació en 1813 y de adolescente tuvo una crisis de fe muy fuerte.
Mati: ¿En serio? Pensé que los santos nunca dudaban 🤔
Vale: Pues la superó y prometió dedicar su vida a defender la verdad del Evangelio.
Vale: En la universidad muchos se burlaban de la fe. Él no solo discutía…
Quiz: ¿Qué fundó con sus amigos a los 20 años? | Un periódico | *La primera Conferencia de Caridad | Un partido político
Mati: ¡La Sociedad de San Vicente de Paúl!
Vale: Y fue profe de la Sorbona, se casó con Amélie y tuvo una hija, María 👨‍👩‍👧
Mati: O sea, santo en lo de todos los días.
Vale: Su sueño: envolver al mundo en una red de caridad 🌍$d$), "updatedAt" = now() WHERE "slug" = 'beato-federico-ozanam';
UPDATE "calendar_dates" SET "dialogue" = COALESCE("dialogue", $d$Vale: Mati, ¿quién es San Juan Gabriel Perboyre?
Mati: Un misionero francés con un sueño: ir a China, donde su hermano Luis había muerto antes de llegar.
Vale: Uf… y fue igual 💪
Mati: Sí, en 1835. Aprendió el idioma y hasta se dejó crecer la trenza como los hombres del lugar.
Quiz: ¿Cómo fue arrestado? | Por un accidente | *Lo traicionó un catecúmeno por dinero | Se entregó solo
Vale: Como Judas con Jesús 😢
Mati: Pasó un año en prisión sin renegar de su fe, y en 1840 murió en una cruz.
Vale: Su vida se parece mucho a la de Jesús.
Mati: Y fue el primer santo de China canonizado ✨$d$), "updatedAt" = now() WHERE "slug" = 'san-juan-gabriel-perboyre';
UPDATE "calendar_dates" SET "dialogue" = COALESCE("dialogue", $d$Mati: ¡Hoy es el santo más nuestro! 🎉
Vale: San Vicente de Paúl. ¿Sabías que de niño cuidaba ovejas? 🐑
Mati: ¡Y se hizo sacerdote para ser santo!
Vale: Jaja, no. Al principio quería una vida cómoda y ayudar a su familia.
Mati: ¿Y entonces?
Vale: Los pobres le cambiaron el corazón. En 1617 descubrió su vocación.
Quiz: ¿Cómo llamaba San Vicente a los pobres? | Los necesitados | *Nuestros señores y nuestros amos | Los pequeños
Vale: Fundó las Caridades, la Misión y, con Santa Luisa, las Hijas de la Caridad.
Mati: Y movió a ricos y poderosos a compartir 💰➡️🍞
Vale: León XIII lo nombró patrono de todas las obras de caridad.
Mati: «El amor es inventivo hasta el infinito» 💙$d$), "updatedAt" = now() WHERE "slug" = 'san-vicente-de-paul';
UPDATE "calendar_dates" SET "dialogue" = COALESCE("dialogue", $d$Mati: ¡Vale, hoy es nuestra fiesta grande! 🎉
Vale: ¡La Medalla Milagrosa! 27 de noviembre de 1830, cinco y media de la tarde.
Vale: Catalina rezaba en la capilla y vio a la Virgen de pie sobre un globo, con rayos saliendo de sus manos ✨
Mati: ¿Y las palabras de la medalla?
Vale: Se formó un óvalo: «Oh María sin pecado concebida, ruega por nosotros que recurrimos a ti».
Quiz: ¿Qué hay en el reverso de la medalla? | Una paloma y un sol | *Una M con una cruz, dos corazones y doce estrellas | El rostro de Catalina
Mati: ¿Y por qué «milagrosa»?
Vale: Desde 1832 se difundió tan rápido y hubo tantas gracias que la gente la empezó a llamar así 🙌
Mati: Para nosotros es la insignia de JMV.
Vale: ¡Y sus doce estrellas inspiran el diseño de este Año Vicenciano! ⭐$d$), "updatedAt" = now() WHERE "slug" = 'nuestra-senora-de-la-medalla-milagrosa';
UPDATE "calendar_dates" SET "dialogue" = COALESCE("dialogue", $d$Mati: Vale, ¿Catalina se hizo famosa después de ver a la Virgen?
Vale: ¡Al revés! Casi nadie lo supo 🤫
Vale: Durante 46 años sirvió en un asilo de ancianos: cuidaba gallinas, abría la puerta, atendía a los abuelitos.
Mati: ¿Y nunca dijo nada?
Vale: Solo lo reveló poco antes de morir.
Quiz: ¿Qué hizo Catalina a los nueve años, cuando murió su mamá? | Se fue de casa | *Pidió a la Virgen que fuera su madre | Entró al convento
Mati: Qué bonito 💙
Vale: Su papá no quería que fuera Hija de la Caridad, pero ella insistió con paciencia.
Mati: Y en 1830 entró a la rue du Bac… ¡el año de las apariciones!
Vale: La santidad grande se esconde en lo pequeño de cada día ✨$d$), "updatedAt" = now() WHERE "slug" = 'santa-catalina-laboure';
UPDATE "calendar_dates" SET "dialogue" = COALESCE("dialogue", $d$Vale: Mati, ¿cómo nacieron las Hijas de la Caridad?
Mati: Había tareas duras: limpiar enfermos, cargar ollas de sopa, pasar noches en casas humildes 🍲
Mati: Y aparecieron jóvenes del campo dispuestas a servir con sus manos.
Vale: ¿Quién fue la primera?
Mati: Margarita Naseau. Murió contagiada por cuidar a una enferma 😢
Quiz: ¿Dónde vivieron juntas las primeras hermanas desde 1633? | En un castillo | *En la casa de Santa Luisa, en París | En Roma
Vale: ¿Y vivían encerradas en un convento?
Mati: ¡No! San Vicente decía que su claustro serían las calles de la ciudad 🏙️
Vale: Algo nuevo en la Iglesia.
Mati: Hoy son miles en el mundo, y en Ecuador nos acompañan como asesoras 💙$d$), "updatedAt" = now() WHERE "slug" = 'fundacion-de-las-hijas-de-la-caridad';
UPDATE "calendar_dates" SET "dialogue" = COALESCE("dialogue", $d$Vale: Mati, ¿qué celebramos el 8 de diciembre?
Mati: Que María, desde el primer momento de su existencia, fue preservada de todo pecado ✨
Vale: ¿Por qué?
Mati: Dios la preparó así para ser la mamá de Jesús.
Quiz: ¿Qué papa proclamó este dogma en 1854? | Juan Pablo II | *Pío IX | Pablo VI
Vale: ¿Y qué tiene que ver con la Medalla?
Mati: ¡Todo! En 1830 la Medalla ya decía: «Oh María sin pecado concebida» 😮
Mati: ¡Veinticuatro años antes del dogma!
Vale: Y nuestra asociación fue aprobada bajo el título de la Inmaculada 💙
Mati: Muchos grupos hacen su consagración entre el 27 de noviembre y el 8 de diciembre.
Vale: María Inmaculada es la joven que confió por completo en Dios 🙏$d$), "updatedAt" = now() WHERE "slug" = 'inmaculada-concepcion';
