-- Reto del día: una pregunta del banco de Gira y Aprende por día (la misma para todos). Idempotente.
CREATE TABLE IF NOT EXISTS "daily_challenges" (
  "day" date PRIMARY KEY,
  "questionId" uuid NOT NULL REFERENCES "game_questions"("id") ON DELETE CASCADE,
  "createdAt" timestamptz NOT NULL DEFAULT now()
);

-- Una respuesta por persona y día
CREATE TABLE IF NOT EXISTS "daily_challenge_answers" (
  "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  "day" date NOT NULL,
  "userId" uuid NOT NULL REFERENCES "user"("id") ON DELETE CASCADE,
  "pickedIndex" int NOT NULL,
  "correct" boolean NOT NULL,
  "points" int NOT NULL DEFAULT 0,
  "createdAt" timestamptz NOT NULL DEFAULT now()
);
CREATE UNIQUE INDEX IF NOT EXISTS "uq_daily_answers_user_day" ON "daily_challenge_answers" ("userId", "day");

INSERT INTO "points_rules" ("key", "label", "hint", "points", "displayOrder") VALUES
  ('reto_diario', 'Reto del día: respuesta correcta', 'Por acertar la pregunta del día en el inicio de la app (una vez al día).', 5, 30)
ON CONFLICT ("key") DO NOTHING;
