-- Camino (Cuaresma): cada día contado por Vale y Mati, con sus tres sellos (Escritura,
-- Magisterio, Tradición) y un gesto interactivo. Idempotente.
ALTER TABLE "fiesta_days" ADD COLUMN IF NOT EXISTS "dialogue" text;
ALTER TABLE "fiesta_days" ADD COLUMN IF NOT EXISTS "pillars" text;
ALTER TABLE "fiesta_days" ADD COLUMN IF NOT EXISTS "gesture" varchar(30);
