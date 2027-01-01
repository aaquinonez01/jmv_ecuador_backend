-- 1 de enero: la charla de Vale y Mati explica mejor por qué María es Madre de Dios,
-- qué es la octava de Navidad, el nombre de Jesús y la Jornada Mundial de la Paz.
-- Ojo: reemplaza la charla de ese día (si se editó en el admin, se pisa).

UPDATE "calendar_dates" SET "dialogue" = $d$Mati: Vale, ¿por qué hoy dicen «Madre de Dios»? ¿Dios tiene mamá? 🤯
Vale: ¡Buena pregunta! El bebé que María tuvo en brazos en Belén es el Hijo de Dios hecho hombre.
Vale: Jesús es una sola persona: verdadero Dios y verdadero hombre. Y María es de verdad su mamá.
Mati: O sea… ¿María es más grande que Dios?
Vale: ¡No! Ella es criatura, como tú y yo. Pero el que nació de ella es Dios. Por eso es Madre de Dios.
Vale: En el año 431, el Concilio de Éfeso lo proclamó: María es «Theotokos», la que dio a luz a Dios.
Quiz: ¿Qué significa «Theotokos»? | La Virgen fiel | *La que dio a luz a Dios | Reina del cielo
Mati: Ok… ¿y por qué justo el 1 de enero?
Vale: Porque hoy termina la octava de Navidad 🎄
Mati: ¿Octava? ¿Como en música? 😅
Vale: Casi 😄 Hay fiestas tan grandes que un día no alcanza. La Iglesia las celebra durante ocho días.
Vale: Es como si el 25 de diciembre se estirara hasta hoy. Cada día de la octava es Navidad y en Misa se canta el Gloria.
Mati: ¿Y hay más octavas?
Vale: Solo dos: la de Navidad y la de Pascua. ¡Las dos fiestas más importantes del año!
Vale: Y la octava termina mirando a la mamá, la que nos dio a Jesús 💙
Quiz: ¿Qué es la octava de Navidad? | Los ocho días antes de Navidad | *Ocho días celebrando la Navidad como una sola fiesta | La novena del Niño
Vale: Y el Evangelio de hoy cuenta que a los ocho días le pusieron su nombre: Jesús, que significa «Dios salva» (Lc 2,21).
Mati: Oye, y en la tele dicen que hoy también es el día de la paz 🕊️
Vale: ¡Sí! Desde 1968, el 1 de enero es la Jornada Mundial de la Paz. El Papa manda un mensaje a todo el mundo.
Mati: O sea que empezamos el año pidiendo paz… y con María.
Vale: Exacto. Antes de las metas y los planes, ponemos el año en sus manos.
Vale: «María conservaba todas estas cosas en su corazón» (Lc 2,19). Nos enseña a ver lo que Dios hace cada día.
Mati: Me gusta. Le voy a pedir por mis estudios, mi familia y mi grupo 🙏
Quiz: ¿Qué celebra hoy también el mundo? | *La Jornada Mundial de la Paz | El Día de la Juventud | La Epifanía$d$, "updatedAt" = now()
WHERE "slug" = 'santa-maria-madre-de-dios';
