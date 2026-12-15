-- Fiestas tipo «camino» (p. ej. Cuaresma: 40 días en un mapa): días que se abren
-- por fecha y se recorren en orden, interruptores del admin para abrir antes,
-- estrella de oración con diario, preguntas de varios tipos y fotos de cada joven
-- en los días especiales (oasis). Idempotente.

-- Fiesta: recorrer los días en orden y abrir todos de golpe
ALTER TABLE "fiestas" ADD COLUMN IF NOT EXISTS "sequential" boolean NOT NULL DEFAULT false;
ALTER TABLE "fiestas" ADD COLUMN IF NOT EXISTS "openAll" boolean NOT NULL DEFAULT false;

-- Día: abrirlo antes de su fecha, zona del mapa, tipo de día y textos del camino
ALTER TABLE "fiesta_days" ADD COLUMN IF NOT EXISTS "openNow" boolean NOT NULL DEFAULT false;
ALTER TABLE "fiesta_days" ADD COLUMN IF NOT EXISTS "stage" varchar(20);
ALTER TABLE "fiesta_days" ADD COLUMN IF NOT EXISTS "dayType" varchar(12) NOT NULL DEFAULT 'normal';
ALTER TABLE "fiesta_days" ADD COLUMN IF NOT EXISTS "journalPrompt" text;
ALTER TABLE "fiesta_days" ADD COLUMN IF NOT EXISTS "teaser" text;
ALTER TABLE "fiesta_days" ADD COLUMN IF NOT EXISTS "pieceIcon" varchar(16);
ALTER TABLE "fiesta_days" ADD COLUMN IF NOT EXISTS "photoChallenge" text;

-- Lo que hizo cada joven: oración (con su diario privado) y foto del día especial
ALTER TABLE "fiesta_entries" ADD COLUMN IF NOT EXISTS "prayerDone" boolean NOT NULL DEFAULT false;
ALTER TABLE "fiesta_entries" ADD COLUMN IF NOT EXISTS "prayerAt" timestamptz;
ALTER TABLE "fiesta_entries" ADD COLUMN IF NOT EXISTS "journal" text;
ALTER TABLE "fiesta_entries" ADD COLUMN IF NOT EXISTS "photoDone" boolean NOT NULL DEFAULT false;

-- Fotos: las del responsable (comunidad) o las de cada joven (member)
ALTER TABLE "fiesta_photos" ADD COLUMN IF NOT EXISTS "kind" varchar(10) NOT NULL DEFAULT 'community';
CREATE INDEX IF NOT EXISTS "idx_fiesta_photos_member" ON "fiesta_photos" ("dayId", "userId") WHERE "kind" = 'member';

INSERT INTO "points_rules" ("key", "label", "hint", "points", "displayOrder") VALUES
  ('fiesta_oracion', 'Camino: rezar la oración del día', 'Cuando la persona marca que rezó la oración del día (estrella de orar).', 5, 25),
  ('fiesta_foto_oasis', 'Camino: foto del día especial', 'Por subir su foto del reto en un oasis (domingo) o en la meta. Una vez por día.', 15, 26),
  ('fiesta_oasis_multiplicador', 'Camino: multiplicador de los oasis', 'Las respuestas correctas de un oasis (domingo) o de la meta valen esta cantidad de veces.', 2, 27)
ON CONFLICT ("key") DO NOTHING;
