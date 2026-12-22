-- Formaciones interactivas en la web (la primera: «María, Madre de Dios»). El contenido vive en
-- la web; aquí se guarda quién completó cada una, su puntaje en el juego y los puntos. Idempotente.
CREATE TABLE IF NOT EXISTS "lesson_progress" (
  "slug" varchar(60) NOT NULL,
  "userId" uuid NOT NULL REFERENCES "user"("id") ON DELETE CASCADE,
  "score" int NOT NULL DEFAULT 0,
  "total" int NOT NULL DEFAULT 0,
  "points" int NOT NULL DEFAULT 0,
  "completedAt" timestamptz NOT NULL DEFAULT now(),
  "updatedAt" timestamptz NOT NULL DEFAULT now(),
  PRIMARY KEY ("slug", "userId")
);
CREATE INDEX IF NOT EXISTS "idx_lesson_progress_slug" ON "lesson_progress" ("slug", "completedAt");

INSERT INTO "points_rules" ("key", "label", "hint", "points", "displayOrder") VALUES
  ('formacion_interactiva', 'Formación interactiva completada', 'Por terminar una formación interactiva de la web (María, Madre de Dios…). Una vez por formación.', 20, 29)
ON CONFLICT ("key") DO NOTHING;
