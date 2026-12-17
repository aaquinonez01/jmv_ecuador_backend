-- Navidad: «Mi regalo para el Niño». Cada joven deja un regalo (uno por fiesta) que se vuelve
-- su estrella en el cielo de Belén. Los de la lista se publican al instante; los escritos con
-- sus palabras esperan la aprobación de un administrador. Idempotente.
CREATE TABLE IF NOT EXISTS "fiesta_gifts" (
  "fiestaId" uuid NOT NULL REFERENCES "fiestas"("id") ON DELETE CASCADE,
  "userId" uuid NOT NULL REFERENCES "user"("id") ON DELETE CASCADE,
  "presetId" varchar(40),
  "text" varchar(140) NOT NULL,
  "status" varchar(12) NOT NULL DEFAULT 'pending',
  "points" int NOT NULL DEFAULT 0,
  "createdAt" timestamptz NOT NULL DEFAULT now(),
  "updatedAt" timestamptz NOT NULL DEFAULT now(),
  PRIMARY KEY ("fiestaId", "userId")
);
CREATE INDEX IF NOT EXISTS "idx_fiesta_gifts_status" ON "fiesta_gifts" ("fiestaId", "status");

INSERT INTO "points_rules" ("key", "label", "hint", "points", "displayOrder") VALUES
  ('fiesta_regalo', 'Navidad: regalo para el Niño', 'Por dejar su regalo para el Niño Jesús el día de Navidad. Una sola vez.', 10, 28)
ON CONFLICT ("key") DO NOTHING;
