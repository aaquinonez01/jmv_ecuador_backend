-- «Un paso para hoy» en cada estado de «¿Cómo estás hoy?». Idempotente.
ALTER TABLE "moods" ADD COLUMN IF NOT EXISTS "step" text;
ALTER TABLE "moods" ADD COLUMN IF NOT EXISTS "stepSource" text;

-- Pasos iniciales (solo donde aún no hay). El paso es redacción del equipo; la cita que lo
-- respalda es literal de las Reglas de discernimiento de san Ignacio (Ejercicios, 313-327).
UPDATE "moods" SET "step" = 'Haz hoy una cosa pequeña que te haga bien: sal a caminar, llama a alguien o reza cinco minutos.', "stepSource" = '«Mucho aprovecha el intenso mudarse contra la misma desolación». San Ignacio de Loyola, Ejercicios Espirituales, 319' WHERE "name" = 'Triste' AND "step" IS NULL;
UPDATE "moods" SET "step" = 'Ten paciencia contigo y descansa sin culpa. Esto pasa.', "stepSource" = '«Piense que será presto consolado». San Ignacio de Loyola, Ejercicios Espirituales, 321' WHERE "name" = 'Cansado' AND "step" IS NULL;
UPDATE "moods" SET "step" = 'Pídele fuerza a Dios ahora, con tus palabras, y da solo el siguiente paso.', "stepSource" = '«Tomando fuerzas en su Criador y Señor». San Ignacio de Loyola, Ejercicios Espirituales, 324' WHERE "name" = 'Con miedo' AND "step" IS NULL;
UPDATE "moods" SET "step" = 'No tomes hoy ninguna decisión grande. Espera a estar en paz.', "stepSource" = '«En tiempo de desolación nunca hacer mudanza». San Ignacio de Loyola, Ejercicios Espirituales, 318' WHERE "name" = 'Preocupado' AND "step" IS NULL;
UPDATE "moods" SET "step" = 'No te la guardes: cuéntale tu duda a alguien de confianza esta semana.', "stepSource" = 'Lo que nos turba «quiere y desea» ser tenido «en secreto». San Ignacio de Loyola, Ejercicios Espirituales, 326' WHERE "name" = 'Con dudas' AND "step" IS NULL;
UPDATE "moods" SET "step" = 'Escríbele hoy a una persona de tu comunidad. Un mensaje basta.', "stepSource" = 'El auxilio de Dios «siempre le queda, aunque claramente no lo sienta». San Ignacio de Loyola, Ejercicios Espirituales, 320' WHERE "name" = 'Solo' AND "step" IS NULL;
UPDATE "moods" SET "step" = 'Reza hoy aunque no sientas nada: un Padrenuestro despacio basta.', "stepSource" = 'Su ayuda sigue ahí «aunque claramente no lo sienta». San Ignacio de Loyola, Ejercicios Espirituales, 320' WHERE "name" = 'Lejos de Dios' AND "step" IS NULL;
UPDATE "moods" SET "step" = 'Guarda este momento: escríbelo, para recordarlo en un día difícil.', "stepSource" = '«Piense cómo se habrá en la desolación que después vendrá». San Ignacio de Loyola, Ejercicios Espirituales, 323' WHERE "name" = 'Agradecido' AND "step" IS NULL;
UPDATE "moods" SET "step" = 'Da gracias con nombre: di tres cosas buenas de hoy y compártele una a alguien.', "stepSource" = '«Tomando nuevas fuerzas para entonces». San Ignacio de Loyola, Ejercicios Espirituales, 323' WHERE "name" = 'Alegre' AND "step" IS NULL;
