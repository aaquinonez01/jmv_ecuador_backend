-- Temas que desarrolla cada formación nacional (para unirla con «Quiero profundizar en…»). Idempotente.
ALTER TABLE "national_trainings" ADD COLUMN IF NOT EXISTS "themes" text[] NOT NULL DEFAULT '{}';
