-- Formación interactiva «María, asunta al cielo»: su contenido ya está programado en la web
-- (/formacion/asuncion), así que la estación 4 de la Ruta mariana pasa de «pronto» a
-- «publicada» con sus datos. Idempotente: solo toca la fila si sigue como la dejó la semilla
-- (si ya la editaste en el admin, no la cambia).

UPDATE "lessons" SET
  "keyword" = 'Assumpta est Maria',
  "hook" = '¿En serio subió en cuerpo y alma? ¿Cómo nos escucha si esperamos al Salvador?',
  "includes" = '["La mujer vestida de sol", "Las parejas del Arca", "¿Qué llega al cielo?"]',
  "emoji" = NULL,
  "status" = 'publicada',
  "updatedAt" = now()
WHERE "slug" = 'asuncion' AND "status" = 'pronto';
