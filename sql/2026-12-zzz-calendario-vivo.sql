-- Año Vicenciano «vivo»: «¿Sabías que…?», momentos importantes y el botón «¿Quieres saber más?»
-- que lleva a la formación. Las columnas se editan desde el admin. Idempotente: el contenido
-- inicial solo se pone donde todavía está vacío (no pisa lo que se edite en el admin).
ALTER TABLE "calendar_dates" ADD COLUMN IF NOT EXISTS "curiosities" text;
ALTER TABLE "calendar_dates" ADD COLUMN IF NOT EXISTS "milestones" text;
ALTER TABLE "calendar_dates" ADD COLUMN IF NOT EXISTS "learnMoreUrl" varchar(300);
ALTER TABLE "calendar_dates" ADD COLUMN IF NOT EXISTS "learnMoreLabel" varchar(120);

UPDATE "calendar_dates" SET
  "curiosities" = COALESCE("curiosities", $c$La palabra griega es «Theotokos» y significa «la que dio a luz a Dios». La proclamó el Concilio de Éfeso en el año 431.

Decir «Madre de Dios» no significa que María exista antes que Dios: significa que el niño que ella dio a luz es una sola persona, verdadero Dios y verdadero hombre.

Es la fiesta mariana más antigua y cae justo en la octava de Navidad: ocho días después del nacimiento de Jesús.

Desde 1968, cada 1 de enero es también la Jornada Mundial de la Paz: el Papa escribe un mensaje para todo el mundo.$c$),
  "milestones" = COALESCE("milestones", $m$431 | El Concilio de Éfeso proclama a María «Theotokos», Madre de Dios
1968 | San Pablo VI celebra la primera Jornada Mundial de la Paz
1969 | Con la reforma del calendario, el 1 de enero vuelve a ser la solemnidad de Santa María, Madre de Dios
Hoy | Empezamos el año poniéndolo en manos de María$m$),
  "learnMoreUrl" = COALESCE("learnMoreUrl", '/formacion/maria-madre-de-dios'),
  "learnMoreLabel" = COALESCE("learnMoreLabel", $l$María, Madre de Dios: ¿cómo puede Dios tener mamá?$l$),
  "updatedAt" = now()
 WHERE "slug" = 'santa-maria-madre-de-dios';

UPDATE "calendar_dates" SET
  "curiosities" = COALESCE("curiosities", $c$Sirvió más de cincuenta años en el mismo barrio de París, el Mouffetard. Sabía el nombre de cada familia.

En 1848, en plena revolución, se puso entre los soldados y un herido para protegerlo, sin preguntar de qué bando era.

Fue la «maestra» de Federico Ozanam y sus amigos: les dio direcciones de familias pobres y les enseñó a visitarlas con respeto.

Miles de personas, ricos y pobres, acompañaron su entierro.$c$),
  "milestones" = COALESCE("milestones", $m$1786 | Nace en Confort, Francia
1833 | Guía a Federico Ozanam y sus amigos en sus primeras visitas a los pobres
1856 | Muere en París el 7 de febrero
2003 | San Juan Pablo II la beatifica (9 de noviembre)$m$),
  "learnMoreUrl" = COALESCE("learnMoreUrl", '/formacion/santos'),
  "learnMoreLabel" = COALESCE("learnMoreLabel", $l$Conoce a Sor Rosalía y a los santos vicencianos$l$),
  "updatedAt" = now()
 WHERE "slug" = 'beata-rosalia-rendu';

UPDATE "calendar_dates" SET
  "curiosities" = COALESCE("curiosities", $c$Los votos de las Hijas de la Caridad duran un año: cada 25 de marzo eligen libremente volver a decir que sí.

Lo hacen en silencio, durante la misa, en más de noventa países.

Escogieron el día de la Anunciación: el «hágase» de María es el modelo de su «sí».

Cuando la Anunciación cae en Semana Santa, la renovación se mueve junto con la fiesta.$c$),
  "milestones" = COALESCE("milestones", $m$1633 | Santa Luisa recibe a las primeras Hijas de la Caridad
1642 | Santa Luisa y cuatro hermanas hacen sus votos por primera vez (25 de marzo)
Hoy | Miles de hermanas renuevan su «sí» en todo el mundo$m$),
  "learnMoreUrl" = COALESCE("learnMoreUrl", '/formacion/santos'),
  "learnMoreLabel" = COALESCE("learnMoreLabel", $l$Conoce a Santa Luisa y a los santos vicencianos$l$),
  "updatedAt" = now()
 WHERE "slug" = 'renovacion-de-votos-hijas-de-la-caridad';

UPDATE "calendar_dates" SET
  "curiosities" = COALESCE("curiosities", $c$El contrato se firmó ante notarios en la casa de los esposos Gondi, que pusieron el dinero para empezar.

Sus misioneros se conocen como «paúles» y también como «lazaristas».

El Superior General de la Congregación de la Misión es también el Director General de JMV.

Todo nació de un sueño muy concreto: que la gente pobre del campo no se quedara sin conocer el amor de Dios.$c$),
  "milestones" = COALESCE("milestones", $m$1617 | En Folleville, Vicente descubre lo abandonada que está la gente del campo
1625 | Se firma en París el contrato de fundación (17 de abril)
1626 | La aprueba el arzobispo de París
1633 | El papa Urbano VIII la reconoce para toda la Iglesia$m$),
  "learnMoreUrl" = COALESCE("learnMoreUrl", '/formacion/santos'),
  "learnMoreLabel" = COALESCE("learnMoreLabel", $l$Conoce a San Vicente y a los santos vicencianos$l$),
  "updatedAt" = now()
 WHERE "slug" = 'fundacion-congregacion-de-la-mision';

UPDATE "calendar_dates" SET
  "curiosities" = COALESCE("curiosities", $c$Federico Ozanam tenía solo 20 años: todo empezó con un grupo de universitarios.

La chispa fue una pregunta incómoda en un debate: «Ustedes los cristianos hablan mucho, pero ¿qué hacen por los pobres?».

Al principio se llamaba «Conferencia de Caridad»; después se puso bajo el patrocinio de San Vicente de Paúl.

Sor Rosalía Rendu les dio las primeras direcciones de familias pobres para visitar.$c$),
  "milestones" = COALESCE("milestones", $m$1833 | Nace en París la primera Conferencia de Caridad (23 de abril)
1853 | Muere Federico Ozanam, con 40 años
1997 | San Juan Pablo II beatifica a Ozanam en París, durante la Jornada Mundial de la Juventud
Hoy | La Sociedad de San Vicente de Paúl sirve en todo el mundo, también en Ecuador$m$),
  "learnMoreUrl" = COALESCE("learnMoreUrl", '/formacion/santos'),
  "learnMoreLabel" = COALESCE("learnMoreLabel", $l$Conoce a Ozanam y a los santos vicencianos$l$),
  "updatedAt" = now()
 WHERE "slug" = 'fundacion-sociedad-de-san-vicente-de-paul';

UPDATE "calendar_dates" SET
  "curiosities" = COALESCE("curiosities", $c$Creció sin conocer a su madre y quiso ser religiosa, pero no la aceptaron.

Fue esposa, madre y viuda antes de fundar las Hijas de la Caridad: la santidad no es solo para monjas.

Tenía un talento enorme para organizar: formaba, escribía y animaba a las hermanas y a las Caridades.

Su fiesta era el 15 de marzo, pero en 2016 la Familia Vicenciana la pasó al 9 de mayo para celebrarla fuera de Cuaresma.$c$),
  "milestones" = COALESCE("milestones", $m$1591 | Nace en Francia (12 de agosto)
1633 | Funda con San Vicente las Hijas de la Caridad
1660 | Muere en París (15 de marzo)
1934 | Es canonizada$m$),
  "learnMoreUrl" = COALESCE("learnMoreUrl", '/formacion/santos'),
  "learnMoreLabel" = COALESCE("learnMoreLabel", $l$Conoce a Santa Luisa y a los santos vicencianos$l$),
  "updatedAt" = now()
 WHERE "slug" = 'santa-luisa-de-marillac';

UPDATE "calendar_dates" SET
  "curiosities" = COALESCE("curiosities", $c$Su lema era «Verso l'alto»: hacia lo alto. Lo escribió en su última foto escalando una montaña.

Muchas veces regalaba su pasaje de tranvía o su abrigo y volvía caminando a casa.

A su funeral llegaron cientos de pobres que su familia no conocía: eran las personas a las que servía en secreto.

Entró a la Sociedad de San Vicente de Paúl con 17 años.$c$),
  "milestones" = COALESCE("milestones", $m$1901 | Nace en Turín, Italia
1918 | Entra a la Sociedad de San Vicente de Paúl
1925 | Muere el 4 de julio, con 24 años
1990 | San Juan Pablo II lo beatifica
2025 | El papa León XIV lo canoniza (7 de septiembre)$m$),
  "learnMoreUrl" = COALESCE("learnMoreUrl", '/formacion/santos'),
  "learnMoreLabel" = COALESCE("learnMoreLabel", $l$Conoce a los santos vicencianos$l$),
  "updatedAt" = now()
 WHERE "slug" = 'san-pier-giorgio-frassati';

UPDATE "calendar_dates" SET
  "curiosities" = COALESCE("curiosities", $c$Se fue de misionero a China con más de 40 años: nunca es tarde para decir que sí.

Durante casi treinta años recorrió a pie enormes distancias, muchas veces solo y en medio de persecuciones.

Murió en Wuchang, la ciudad que hoy se llama Wuhan.

Desde 2017 se le celebra el 9 de julio, junto a San Agustín Zhao Rong y los mártires de China.$c$),
  "milestones" = COALESCE("milestones", $m$1748 | Nace en Grenoble, Francia
1791 | Se embarca hacia China
1819 | Es traicionado y encarcelado
1820 | Muere mártir (18 de febrero)
2000 | Es canonizado (1 de octubre)$m$),
  "learnMoreUrl" = COALESCE("learnMoreUrl", '/formacion/santos'),
  "learnMoreLabel" = COALESCE("learnMoreLabel", $l$Conoce a los santos vicencianos$l$),
  "updatedAt" = now()
 WHERE "slug" = 'san-francisco-regis-clet';

UPDATE "calendar_dates" SET
  "curiosities" = COALESCE("curiosities", $c$JMV llegó a Ecuador gracias a Sor Noemí Miño, Hija de la Caridad, después de un encuentro en México.

Se fundó el mismo día en que se recuerda la primera aparición de la Virgen a Santa Catalina.

El primer grupo del país se llamó «Medalla Milagrosa» y estaba en Quito.$c$),
  "milestones" = COALESCE("milestones", $m$1830 | La Virgen se aparece a Santa Catalina (18 de julio)
1847 | Pío IX aprueba la asociación de jóvenes bajo el título de la Inmaculada
1995 | JMV se funda en Ecuador (18 de julio)
Hoy | Miles de jóvenes ecuatorianos viven JMV$m$),
  "learnMoreUrl" = COALESCE("learnMoreUrl", '/quienes-somos'),
  "learnMoreLabel" = COALESCE("learnMoreLabel", $l$Conoce quiénes somos en JMV Ecuador$l$),
  "updatedAt" = now()
 WHERE "slug" = 'fundacion-de-jmv-ecuador';

UPDATE "calendar_dates" SET
  "curiosities" = COALESCE("curiosities", $c$Un niño vestido de blanco despertó a Catalina cerca de las once y media de la noche y la llevó a la capilla.

Catalina apoyó las manos en las rodillas de la Virgen y hablaron largo rato, como una hija con su madre.

Tenía 24 años y era novicia de las Hijas de la Caridad.

Por eso la Familia Vicenciana celebra el 18 de julio de 1830 como el nacimiento de JMV.$c$),
  "milestones" = COALESCE("milestones", $m$1806 | Nace Catalina Labouré
1830 | Primera aparición en la rue du Bac (18 de julio)
1830 | La Virgen le muestra la Medalla (27 de noviembre)
1847 | Pío IX aprueba la asociación de jóvenes$m$),
  "learnMoreUrl" = COALESCE("learnMoreUrl", '/formacion/inmaculada-concepcion'),
  "learnMoreLabel" = COALESCE("learnMoreLabel", $l$María Inmaculada y la Medalla Milagrosa$l$),
  "updatedAt" = now()
 WHERE "slug" = 'primera-aparicion-de-la-virgen-a-santa-catalina';

UPDATE "calendar_dates" SET
  "curiosities" = COALESCE("curiosities", $c$Aprendió el idioma, se vistió como la gente del lugar y comía lo mismo que ellos.

Quería que la Iglesia tuviera rostro etíope: por eso formó sacerdotes locales.

Murió enfermo y en camino, en el valle de Alighedé, en la actual Eritrea.$c$),
  "milestones" = COALESCE("milestones", $m$1800 | Nace en San Fele, Italia
1839 | Llega como misionero a Etiopía
1860 | Muere en camino (31 de julio)
1975 | San Pablo VI lo canoniza (26 de octubre)$m$),
  "learnMoreUrl" = COALESCE("learnMoreUrl", '/formacion/santos'),
  "learnMoreLabel" = COALESCE("learnMoreLabel", $l$Conoce a San Justino y a los santos vicencianos$l$),
  "updatedAt" = now()
 WHERE "slug" = 'san-justino-de-jacobis';

UPDATE "calendar_dates" SET
  "curiosities" = COALESCE("curiosities", $c$Todo empezó un domingo, justo antes de misa: le contaron a Vicente de una familia entera enferma y sola.

Esa tarde fue tanta gente a ayudar que Vicente pensó: hoy les sobra todo y mañana quizá no tengan nada.

Fue la primera obra fundada por San Vicente.

La lección: ayudar una vez es bueno; organizarse para ayudar siempre es todavía mejor.$c$),
  "milestones" = COALESCE("milestones", $m$1617 | Vicente es párroco en Châtillon-les-Dombes
1617 | Nace la primera Cofradía de la Caridad
Hoy | La AIC está presente en todo el mundo$m$),
  "learnMoreUrl" = COALESCE("learnMoreUrl", '/formacion/santos'),
  "learnMoreLabel" = COALESCE("learnMoreLabel", $l$Conoce a San Vicente y a los santos vicencianos$l$),
  "updatedAt" = now()
 WHERE "slug" = 'fundacion-de-las-caridades-aic';

UPDATE "calendar_dates" SET
  "curiosities" = COALESCE("curiosities", $c$Nació en Milán, aunque creció en Lyon, Francia.

De adolescente pasó por una crisis de fe muy fuerte, y la superó.

Fue profesor de la Sorbona, esposo de Amélie y papá de María: santo en lo de cada día.

Soñaba con envolver al mundo en una red de caridad.$c$),
  "milestones" = COALESCE("milestones", $m$1813 | Nace en Milán
1833 | Funda con sus amigos la primera Conferencia de Caridad
1853 | Muere en Marsella (8 de septiembre)
1997 | Es beatificado en París durante la Jornada Mundial de la Juventud (22 de agosto)$m$),
  "learnMoreUrl" = COALESCE("learnMoreUrl", '/formacion/santos'),
  "learnMoreLabel" = COALESCE("learnMoreLabel", $l$Conoce a Ozanam y a los santos vicencianos$l$),
  "updatedAt" = now()
 WHERE "slug" = 'beato-federico-ozanam';

UPDATE "calendar_dates" SET
  "curiosities" = COALESCE("curiosities", $c$Su hermano Luis también era misionero y quiso ir a China, pero murió antes de llegar.

Se dejó crecer la trenza como los hombres del lugar.

Murió en una cruz en Wuchang, la actual Wuhan: su vida se parece mucho a la de Jesús.

Fue el primer santo de China canonizado.$c$),
  "milestones" = COALESCE("milestones", $m$1802 | Nace en el sur de Francia
1835 | Llega a China
1839 | Es traicionado a cambio de dinero
1840 | Muere en una cruz (11 de septiembre)
1996 | San Juan Pablo II lo canoniza (2 de junio)$m$),
  "learnMoreUrl" = COALESCE("learnMoreUrl", '/formacion/santos'),
  "learnMoreLabel" = COALESCE("learnMoreLabel", $l$Conoce a los santos vicencianos$l$),
  "updatedAt" = now()
 WHERE "slug" = 'san-juan-gabriel-perboyre';

UPDATE "calendar_dates" SET
  "curiosities" = COALESCE("curiosities", $c$De niño cuidaba ovejas en Pouy, un pueblo del sur de Francia.

Se hizo sacerdote pensando en una vida cómoda y en ayudar a su familia… y Dios tenía otros planes.

Llamaba a los pobres «nuestros señores y nuestros amos».

El papa León XIII lo nombró patrono de todas las obras de caridad.$c$),
  "milestones" = COALESCE("milestones", $m$1581 | Nace en Pouy, Francia
1617 | Folleville y Châtillon: descubre su vocación
1625 | Funda la Congregación de la Misión
1633 | Funda con Santa Luisa las Hijas de la Caridad
1660 | Muere en París (27 de septiembre)
1737 | Es canonizado$m$),
  "learnMoreUrl" = COALESCE("learnMoreUrl", '/formacion/santos'),
  "learnMoreLabel" = COALESCE("learnMoreLabel", $l$Conoce a San Vicente y a los santos vicencianos$l$),
  "updatedAt" = now()
 WHERE "slug" = 'san-vicente-de-paul';

UPDATE "calendar_dates" SET
  "curiosities" = COALESCE("curiosities", $c$La Virgen apareció de pie sobre un globo, con rayos de luz que salían de sus manos.

El reverso tiene una M con una cruz encima, dos corazones y doce estrellas alrededor.

La gente empezó a llamarla «Milagrosa» por tantas gracias recibidas.

Las doce estrellas del reverso inspiran el diseño de este Año Vicenciano.$c$),
  "milestones" = COALESCE("milestones", $m$1830 | La Virgen muestra la Medalla a Santa Catalina (27 de noviembre)
1832 | Se acuñan las primeras medallas
1854 | Pío IX proclama el dogma de la Inmaculada Concepción$m$),
  "learnMoreUrl" = COALESCE("learnMoreUrl", '/formacion/inmaculada-concepcion'),
  "learnMoreLabel" = COALESCE("learnMoreLabel", $l$María Inmaculada y la Medalla Milagrosa$l$),
  "updatedAt" = now()
 WHERE "slug" = 'nuestra-senora-de-la-medalla-milagrosa';

UPDATE "calendar_dates" SET
  "curiosities" = COALESCE("curiosities", $c$A los nueve años perdió a su mamá y le pidió a la Virgen que fuera su madre.

Durante 46 años sirvió en un asilo de ancianos: cuidaba gallinas, abría la puerta y atendía a los abuelitos.

Casi nadie supo que ella era la vidente hasta poco antes de morir.

Su cuerpo se conserva en la capilla de la rue du Bac, en París.$c$),
  "milestones" = COALESCE("milestones", $m$1806 | Nace en Fain-lès-Moutiers, Francia
1830 | Entra a las Hijas de la Caridad y ve a la Virgen
1876 | Muere el 31 de diciembre
1947 | Es canonizada$m$),
  "learnMoreUrl" = COALESCE("learnMoreUrl", '/formacion/inmaculada-concepcion'),
  "learnMoreLabel" = COALESCE("learnMoreLabel", $l$María Inmaculada y la Medalla Milagrosa$l$),
  "updatedAt" = now()
 WHERE "slug" = 'santa-catalina-laboure';

UPDATE "calendar_dates" SET
  "curiosities" = COALESCE("curiosities", $c$La primera fue Margarita Naseau, una joven campesina que murió contagiada por cuidar a una enferma.

No vivían encerradas en un convento: San Vicente decía que su claustro serían las calles de la ciudad.

Nacieron en la casa de Santa Luisa, en París.$c$),
  "milestones" = COALESCE("milestones", $m$1633 | Santa Luisa recibe a las primeras jóvenes (29 de noviembre)
1642 | Primeros votos (25 de marzo)
Hoy | Miles de Hijas de la Caridad en el mundo; en Ecuador nos acompañan como asesoras de JMV$m$),
  "learnMoreUrl" = COALESCE("learnMoreUrl", '/formacion/santos'),
  "learnMoreLabel" = COALESCE("learnMoreLabel", $l$Conoce a Santa Luisa y a los santos vicencianos$l$),
  "updatedAt" = now()
 WHERE "slug" = 'fundacion-de-las-hijas-de-la-caridad';

UPDATE "calendar_dates" SET
  "curiosities" = COALESCE("curiosities", $c$La Medalla ya decía «Oh María sin pecado concebida» veinticuatro años antes de que se proclamara el dogma.

Pío IX aprobó nuestra asociación en 1847 bajo el título de la Inmaculada: sus primeros miembros se llamaban Hijas e Hijos de María Inmaculada.

Del 27 de noviembre al 8 de diciembre muchos grupos de JMV hacen o renuevan su consagración a María.$c$),
  "milestones" = COALESCE("milestones", $m$1830 | La Medalla: «Oh María sin pecado concebida»
1847 | Pío IX aprueba la asociación bajo el título de la Inmaculada
1854 | Pío IX proclama el dogma (8 de diciembre)$m$),
  "learnMoreUrl" = COALESCE("learnMoreUrl", '/formacion/inmaculada-concepcion'),
  "learnMoreLabel" = COALESCE("learnMoreLabel", $l$María, Inmaculada Concepción$l$),
  "updatedAt" = now()
 WHERE "slug" = 'inmaculada-concepcion';
