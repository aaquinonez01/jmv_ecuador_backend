-- La página de recuerdo de una fiesta se abre a todos desde el admin. Idempotente.
ALTER TABLE "fiestas" ADD COLUMN IF NOT EXISTS "recapPublic" boolean NOT NULL DEFAULT false;
