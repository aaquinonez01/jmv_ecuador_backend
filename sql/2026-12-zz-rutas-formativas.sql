-- Rutas y estaciones de las formaciones interactivas, administrables desde /admin.
-- Eje (los 5 de siempre) → ruta (p. ej. «Ruta mariana · los cuatro dogmas») → formación.
-- El contenido interactivo de cada formación vive en la web y se une por el slug.
-- Carga lo que ya existía (Ruta mariana y sus 4 estaciones). Idempotente.

CREATE TABLE IF NOT EXISTS "lesson_routes" (
  "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  "slug" varchar(60) NOT NULL UNIQUE,
  "axis" varchar(20) NOT NULL CHECK ("axis" IN ('humano', 'cristocentrico', 'mariano', 'vicenciano', 'eclesial')),
  "name" text NOT NULL,
  "motto" text,
  "subtitle" text,
  "description" text,
  "stationWord" varchar(30) NOT NULL DEFAULT 'Estación',
  "displayOrder" int NOT NULL DEFAULT 0,
  "published" boolean NOT NULL DEFAULT false,
  "createdAt" timestamptz NOT NULL DEFAULT now(),
  "updatedAt" timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE IF NOT EXISTS "lessons" (
  "slug" varchar(60) PRIMARY KEY,
  "routeId" uuid REFERENCES "lesson_routes"("id") ON DELETE SET NULL,
  "displayOrder" int NOT NULL DEFAULT 0,
  "title" text NOT NULL,
  "keyword" text,
  "label" text,
  "note" text,
  "feast" text,
  "hook" text,
  "includes" jsonb NOT NULL DEFAULT '[]',
  "emoji" varchar(16),
  "status" varchar(12) NOT NULL DEFAULT 'borrador' CHECK ("status" IN ('borrador', 'pronto', 'publicada')),
  "points" int CHECK ("points" IS NULL OR "points" BETWEEN 0 AND 500),
  "createdAt" timestamptz NOT NULL DEFAULT now(),
  "updatedAt" timestamptz NOT NULL DEFAULT now()
);
CREATE INDEX IF NOT EXISTS "idx_lessons_route" ON "lessons" ("routeId", "displayOrder");

INSERT INTO "lesson_routes" ("slug", "axis", "name", "motto", "subtitle", "description", "stationWord", "displayOrder", "published") VALUES
  ('mariana', 'mariano', 'Ruta mariana', 'Conoce a tu Madre', 'Los cuatro dogmas marianos',
   'Somos Juventudes Marianas Vicencianas: María está en nuestro nombre. Esta ruta recorre las cuatro verdades sobre María que la Iglesia ha proclamado como dogmas de fe, con preguntas reales, juegos y momentos de oración, para que puedas amarla mejor y explicarla sin miedo.',
   'Dogma', 1, true)
ON CONFLICT ("slug") DO NOTHING;

INSERT INTO "lessons" ("slug", "routeId", "displayOrder", "title", "keyword", "label", "note", "feast", "hook", "includes", "emoji", "status") VALUES
  ('maria-madre-de-dios', (SELECT "id" FROM "lesson_routes" WHERE "slug" = 'mariana'), 1,
   'María, Madre de Dios', 'Theotokos', 'Maternidad divina', 'Concilio de Éfeso, 431', '1 de enero',
   '¿Cómo puede ser Madre de Dios si Dios es eterno?',
   '["Un ícono para descubrir", "El juego de Calcedonia", "¿Fiel o herejía?"]', NULL, 'publicada'),
  ('virginidad-perpetua', (SELECT "id" FROM "lesson_routes" WHERE "slug" = 'mariana'), 2,
   'María, siempre Virgen', 'Aeiparthenos', 'Virginidad perpetua', 'Constantinopla II, 553 · Letrán, 649', 'Todo el año',
   '¿Virgen antes, durante y después del parto? ¿Y los «hermanos» de Jesús?',
   '["Las tres estrellas del manto", "Detectives de la Biblia", "Amar como José"]', '🤍', 'publicada'),
  ('inmaculada-concepcion', (SELECT "id" FROM "lesson_routes" WHERE "slug" = 'mariana'), 3,
   'María, Inmaculada Concepción', 'Kejaritoméne · llena de gracia', 'Inmaculada Concepción', 'Pío IX, 1854', '8 de diciembre',
   'Si no tuvo pecado, ¿por qué llama a Dios «mi Salvador»?',
   '["La Medalla Milagrosa", "El pozo de las dos salvaciones", "Eva y María"]', NULL, 'publicada'),
  ('asuncion', (SELECT "id" FROM "lesson_routes" WHERE "slug" = 'mariana'), 4,
   'María, asunta al cielo', NULL, 'Asunción', 'Pío XII, 1950', '15 de agosto',
   '¿María murió? ¿Dónde está hoy su cuerpo?',
   '[]', '☁️', 'pronto')
ON CONFLICT ("slug") DO NOTHING;
