import {
  BadRequestException,
  ConflictException,
  ForbiddenException,
  Injectable,
  Logger,
  NotFoundException,
  ServiceUnavailableException,
} from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import { randomUUID } from 'crypto';
import { DataSource, Repository } from 'typeorm';
import { User } from 'src/auth/entities/user';
import {
  deleteImageByPublicId,
  uploadImageWithPublicId,
} from 'src/helpers/file-upload.helper';
import { PointsService } from 'src/points/points.service';
import {
  AnswersDto,
  CommunityModeDto,
  CreateDayDto,
  CreateFiestaDto,
  GiftDto,
  LeadsQueryDto,
  PrayerDto,
  UpdateDayDto,
  UpdateFiestaDto,
} from './dto/fiesta.dto';
import {
  Fiesta,
  FiestaCommunityMode,
  FiestaDay,
  FiestaEntry,
  FiestaMode,
  FiestaPhoto,
  FiestaQuestion,
  PHOTO_DAY_TYPES,
  PhotoStatus,
  Reaction,
  REACTIONS,
} from './entities/fiesta.entities';

/** Fotos que cada comunidad puede tener por día (sin contar las rechazadas) */
const MAX_PHOTOS_PER_DAY = 10;

/** Valores por defecto si aún no están en points_rules */
const DEFAULT_RULES = {
  fiesta_pregunta: 10,
  fiesta_a_tiempo: 5,
  fiesta_proposito: 5,
  fiesta_mural: 20,
  fiesta_recuerdo: 10,
  fiesta_oracion: 5,
  fiesta_foto_oasis: 15,
  fiesta_oasis_multiplicador: 2,
  fiesta_regalo: 10,
};

/**
 * Navidad: regalos para el Niño que se eligen de una lista (se publican al instante).
 * Lo que alguien escribe con sus palabras espera la aprobación de un administrador.
 */
export const GIFT_PRESETS = [
  { id: 'solo', emoji: '🤝', text: 'Visitar a alguien que está solo' },
  { id: 'escuchar', emoji: '👂', text: 'Escuchar más a mi familia' },
  { id: 'compartir', emoji: '🍞', text: 'Compartir lo que tengo con quien lo necesita' },
  { id: 'perdonar', emoji: '🕊️', text: 'Perdonar a alguien' },
  { id: 'rezar', emoji: '🙏', text: 'Rezar unos minutos cada día' },
  { id: 'celular', emoji: '📵', text: 'Menos celular y más tiempo con los míos' },
  { id: 'casa', emoji: '🏠', text: 'Ayudar en casa sin que me lo pidan' },
  { id: 'abuelos', emoji: '👵', text: 'Pasar más tiempo con mis abuelos' },
  { id: 'servir', emoji: '⛪', text: 'Servir en mi parroquia o en mi comunidad JMV' },
  { id: 'carino', emoji: '💛', text: 'Tratar con cariño a quien me cuesta' },
  { id: 'estudios', emoji: '📚', text: 'Ayudar a alguien con sus estudios' },
  { id: 'casacomun', emoji: '🌱', text: 'Cuidar la creación y no desperdiciar' },
] as const;

/** Días que valen más (oasis de los domingos y la meta) */
const BIG_DAYS = ['oasis', 'meta'];

/** Una pregunta de ordenar se acierta si el orden elegido es el guardado */
function isCorrect(q: FiestaQuestion, answer: unknown): boolean {
  if (q.type === 'order')
    return (
      Array.isArray(answer) &&
      answer.length === q.options.length &&
      answer.every((t, i) => t === q.options[i])
    );
  return answer === q.correctIndex;
}

/** La respuesta tiene la forma que pide su pregunta */
function validAnswer(q: FiestaQuestion, answer: unknown): boolean {
  if (q.type === 'order')
    return (
      Array.isArray(answer) &&
      answer.length === q.options.length &&
      answer.every((t) => typeof t === 'string') &&
      new Set(answer).size === q.options.length &&
      answer.every((t) => q.options.includes(t))
    );
  return (
    Number.isInteger(answer) &&
    (answer as number) >= 0 &&
    (answer as number) < q.options.length
  );
}

/** Desordena una copia (para las preguntas de ordenar; nunca queda igual si se puede) */
function shuffled<T>(items: T[]): T[] {
  const out = [...items];
  for (let tries = 0; tries < 5; tries++) {
    for (let i = out.length - 1; i > 0; i--) {
      const j = Math.floor(Math.random() * (i + 1));
      [out[i], out[j]] = [out[j], out[i]];
    }
    if (out.some((x, i) => x !== items[i])) break;
  }
  return out;
}

/** Fecha de hoy en Ecuador (AAAA-MM-DD) */
export function todayEc(): string {
  return new Intl.DateTimeFormat('en-CA', {
    timeZone: 'America/Guayaquil',
  }).format(new Date());
}

/** Hora actual en Ecuador (0-23) */
function hourEc(): number {
  return (
    Number(
      new Intl.DateTimeFormat('en-GB', {
        timeZone: 'America/Guayaquil',
        hour: '2-digit',
        hour12: false,
      }).format(new Date()),
    ) % 24
  );
}

/** 20 → "8 de la noche", 24 → "12 de la noche" */
function hourLabel(h: number): string {
  if (h === 0 || h === 24) return '12 de la noche';
  if (h === 12) return '12 del día';
  if (h < 12) return `${h} de la mañana`;
  return h < 19 ? `${h - 12} de la tarde` : `${h - 12} de la noche`;
}

const MODE_LABEL: Record<FiestaMode, string> = {
  novena: 'novena',
  triduo: 'triduo',
  dia: 'solo el día',
};

/** Horas que dura el permiso especial que da el administrador */
const OPEN_HOURS = 24;

/** "Katty María Pérez" → "Katty P." (el ranking es público) */
function shortName(fullName?: string | null, displayName?: string | null) {
  if (displayName?.trim()) return displayName.trim();
  const parts = (fullName ?? '').trim().split(/\s+/).filter(Boolean);
  if (parts.length === 0) return 'Participante';
  if (parts.length === 1) return parts[0];
  // Dos nombres y dos apellidos: el apellido suele ser el tercero
  const last = parts.length >= 4 ? parts[2] : parts[parts.length - 1];
  return `${parts[0]} ${last.charAt(0).toUpperCase()}.`;
}

/**
 * UPDATE/DELETE con RETURNING: TypeORM (postgres) devuelve [filas, cantidad];
 * un SELECT devuelve solo las filas. Normaliza a las filas.
 */
function returned<T = unknown>(res: unknown): T[] {
  if (
    Array.isArray(res) &&
    res.length === 2 &&
    Array.isArray(res[0]) &&
    typeof res[1] === 'number'
  )
    return res[0] as T[];
  return (res as T[]) ?? [];
}

type DayState = 'locked' | 'open' | 'soon';

@Injectable()
export class FiestasService {
  private readonly logger = new Logger('FiestasService');

  constructor(
    private readonly dataSource: DataSource,
    private readonly points: PointsService,
    @InjectRepository(Fiesta) private readonly fiestas: Repository<Fiesta>,
    @InjectRepository(FiestaDay) private readonly days: Repository<FiestaDay>,
    @InjectRepository(FiestaEntry)
    private readonly entries: Repository<FiestaEntry>,
    @InjectRepository(FiestaPhoto)
    private readonly photos: Repository<FiestaPhoto>,
    @InjectRepository(FiestaCommunityMode)
    private readonly modes: Repository<FiestaCommunityMode>,
    @InjectRepository(User) private readonly users: Repository<User>,
  ) {}

  // ── Ayudas ────────────────────────────────────────────────────────────

  private async rules() {
    const values = await this.points.ruleValues();
    return {
      pregunta: values.fiesta_pregunta ?? DEFAULT_RULES.fiesta_pregunta,
      aTiempo: values.fiesta_a_tiempo ?? DEFAULT_RULES.fiesta_a_tiempo,
      proposito: values.fiesta_proposito ?? DEFAULT_RULES.fiesta_proposito,
      mural: values.fiesta_mural ?? DEFAULT_RULES.fiesta_mural,
      recuerdo: values.fiesta_recuerdo ?? DEFAULT_RULES.fiesta_recuerdo,
      oracion: values.fiesta_oracion ?? DEFAULT_RULES.fiesta_oracion,
      fotoOasis: values.fiesta_foto_oasis ?? DEFAULT_RULES.fiesta_foto_oasis,
      regalo: values.fiesta_regalo ?? DEFAULT_RULES.fiesta_regalo,
      oasisMult: Math.max(
        1,
        values.fiesta_oasis_multiplicador ??
          DEFAULT_RULES.fiesta_oasis_multiplicador,
      ),
    };
  }

  private async fiestaBySlug(slug: string) {
    const fiesta = await this.fiestas.findOne({
      where: { slug, published: true },
    });
    if (!fiesta) throw new NotFoundException('No encontramos esta fiesta.');
    return fiesta;
  }

  /** Lo que la web necesita para dibujar y nombrar el símbolo de la fiesta */
  private symbolView(fiesta: Fiesta) {
    return {
      kind: fiesta.symbolKind,
      name: fiesta.symbolName ?? null,
      image: fiesta.symbolImage ?? null,
      pieceWord: fiesta.pieceWord ?? null,
      piecesWord: fiesta.piecesWord ?? null,
    };
  }

  /**
   * A qué días puede subir fotos una comunidad, y a cuáles en este momento.
   * - allowed: los días de su modalidad (novena: todos; triduo: los tres antes
   *   de la fiesta y la fiesta; solo el día: la fiesta).
   * - open: los que se pueden subir ahora mismo (horario o permiso especial).
   */
  private photoRules(
    fiesta: Fiesta,
    days: FiestaDay[],
    row: FiestaCommunityMode | null,
  ) {
    const today = todayEc();
    const sorted = [...days].sort((a, b) => a.dayNumber - b.dayNumber);
    const found = sorted.findIndex((d) => d.date === fiesta.feastDate);
    const feastIdx = found >= 0 ? found : sorted.length - 1;
    // Novena / triduo / solo el día: solo en fiestas con novena
    const usesModes = fiesta.symbolKind === 'medal';
    const mode = row?.mode ?? null;
    const allowed = sorted.filter((d, i) => {
      // Camino: solo los días con fotos (viernes de Vía Crucis y domingos)
      if (fiesta.symbolKind === 'path')
        return PHOTO_DAY_TYPES.includes(d.dayType);
      if (!usesModes || mode === 'novena') return true;
      if (mode === 'triduo') return i >= feastIdx - 3;
      if (mode === 'dia') return i === feastIdx;
      return false;
    });
    const hasHours =
      fiesta.photoStartHour !== null && fiesta.photoStartHour !== undefined;
    const from = fiesta.photoStartHour ?? 0;
    const to = fiesta.photoEndHour ?? 24;
    const specialUntil =
      row?.openUntil && row.openUntil.getTime() > Date.now()
        ? row.openUntil
        : null;
    const hour = hourEc();

    let open: FiestaDay[];
    if (fiesta.earlyPhotos) open = sorted;
    else if (specialUntil || !hasHours)
      // También los días que el admin abrió antes de su fecha
      open = allowed.filter(
        (d) => d.date <= today || d.openNow || fiesta.openAll,
      );
    else
      open = allowed.filter(
        (d) => d.date === today && hour >= from && hour < to,
      );

    let notice: string | null = null;
    if (open.length === 0) {
      const todayDay = sorted.find((d) => d.date === today);
      const next = allowed.find((d) => d.date > today);
      const hours = `de ${hourLabel(from)} a ${hourLabel(to)}`;
      if (usesModes && !mode)
        notice =
          'Todavía no registramos si tu comunidad hace novena, triduo o solo el día. Pídele a tu localidad que lo envíe al equipo nacional.';
      else if (todayDay && allowed.includes(todayDay))
        notice =
          hour < from
            ? `Hoy pueden subir las fotos ${hours}.`
            : `Las fotos de hoy se subían ${hours}. Si no alcanzaron, escriban al equipo nacional.`;
      else if (next)
        notice = `Su comunidad vive la fiesta como ${mode ? MODE_LABEL[mode] : 'grupo'}: suben fotos desde el ${next.label.toLowerCase()}${hasHours ? `, ${hours}` : ''}.`;
      else notice = 'Ya no hay días abiertos para subir fotos.';
    }
    return {
      usesModes,
      allowed: allowed.map((d) => d.dayNumber),
      open: open.map((d) => d.dayNumber),
      hours: hasHours ? { from, to } : null,
      specialUntil,
      notice,
    };
  }

  /** Bloqueado hasta su fecha, salvo que el admin lo abra antes (el día o toda la fiesta) */
  private dayState(day: FiestaDay, today: string, fiesta: Fiesta): DayState {
    if (day.date > today && !day.openNow && !fiesta.openAll) return 'locked';
    return day.published ? 'open' : 'soon';
  }

  /** Completar un día = responder sus preguntas (o, si no tiene, rezar o cumplir el propósito) */
  private isCompleted(
    day: FiestaDay,
    entry?: { answered: boolean; prayerDone: boolean; purposeDone: boolean },
  ) {
    if (!entry) return false;
    if (this.activeQuestions(day).length > 0) return entry.answered;
    return entry.answered || entry.prayerDone || entry.purposeDone;
  }

  /** Qué días completó una persona en esta fiesta */
  private async completedDays(fiestaId: string, userId: string) {
    const days = await this.days.find({ where: { fiesta: { id: fiestaId } } });
    const rows: {
      dayId: string;
      answered: boolean;
      prayerDone: boolean;
      purposeDone: boolean;
    }[] = await this.dataSource.query(
      `SELECT e."dayId", (e.answers IS NOT NULL) AS answered, e."prayerDone", e."purposeDone"
         FROM fiesta_entries e JOIN fiesta_days d ON d.id = e."dayId"
        WHERE d."fiestaId" = $1 AND e."userId" = $2`,
      [fiestaId, userId],
    );
    const byDay = new Map(rows.map((r) => [r.dayId, r]));
    return new Set(
      days
        .filter((d) => this.isCompleted(d, byDay.get(d.id)))
        .map((d) => d.dayNumber),
    );
  }

  /**
   * Camino en orden: no se avanza en un día sin haber completado los anteriores.
   * Los administradores (preview) pueden entrar a cualquiera para probar.
   */
  private async assertReachable(
    fiesta: Fiesta,
    day: FiestaDay,
    userId: string,
    preview: boolean,
  ) {
    if (!fiesta.sequential || preview) return;
    const done = await this.completedDays(fiesta.id, userId);
    const before = await this.days.find({
      where: { fiesta: { id: fiesta.id } },
      order: { dayNumber: 'ASC' },
    });
    const missing = before.find(
      (d) => d.dayNumber < day.dayNumber && !done.has(d.dayNumber),
    );
    if (missing)
      throw new ForbiddenException(
        `Primero completa el ${missing.label.toLowerCase()} del camino.`,
      );
  }

  /**
   * Día abierto y con contenido publicado; si no, error claro.
   * `preview`: los administradores pueden abrir cualquier día para probarlo.
   */
  private async openDay(slug: string, n: number, preview = false) {
    const fiesta = await this.fiestaBySlug(slug);
    const day = await this.days.findOne({
      where: { fiesta: { id: fiesta.id }, dayNumber: n },
    });
    if (!day) throw new NotFoundException('Este día no existe.');
    if (preview) return { fiesta, day };
    const state = this.dayState(day, todayEc(), fiesta);
    if (state === 'locked')
      throw new ForbiddenException('Este día todavía no empieza.');
    if (state === 'soon')
      throw new ForbiddenException(
        'El contenido de este día está en preparación.',
      );
    return { fiesta, day };
  }

  private async loadUser(userId: string) {
    const user = await this.users.findOne({ where: { id: userId } });
    if (!user) throw new NotFoundException('Usuario no encontrado.');
    return user;
  }

  private async requireLead(userId: string) {
    const user = await this.loadUser(userId);
    if (!user.isCommunityLead || !user.comunidad) {
      throw new ForbiddenException(
        'Solo el responsable de la comunidad puede hacer esto.',
      );
    }
    return user as User & { comunidad: NonNullable<User['comunidad']> };
  }

  /** Preguntas que entran al sorteo (las retiradas solo quedan para repasar) */
  private activeQuestions(day: FiestaDay) {
    return day.questions.filter((q) => !q.retired);
  }

  /** Cuántas preguntas responde cada persona */
  private quizCount(day: FiestaDay) {
    const active = this.activeQuestions(day).length;
    const size = day.quizSize ?? 0;
    return size > 0 && size < active ? size : active;
  }

  /** Las preguntas de una visita: todas en orden, o un sorteo si el día tiene banco */
  private drawQuestions(day: FiestaDay) {
    const active = this.activeQuestions(day);
    const size = this.quizCount(day);
    if (size >= active.length) return active;
    const pool = [...active];
    for (let i = pool.length - 1; i > 0; i--) {
      const j = Math.floor(Math.random() * (i + 1));
      [pool[i], pool[j]] = [pool[j], pool[i]];
    }
    return pool.slice(0, size);
  }

  /** Las preguntas que respondió una persona, alineadas con sus respuestas */
  private answeredQuestions(day: FiestaDay, entry: FiestaEntry) {
    const all = (entry.answers ?? []).map((yours: number | string[], i) => ({
      yours,
      q: entry.questionIds?.length
        ? day.questions.find((x) => x.id === entry.questionIds![i])
        : day.questions[i],
    }));
    return all.filter(
      (x): x is { yours: number | string[]; q: FiestaQuestion } => Boolean(x.q),
    );
  }

  private resultView(day: FiestaDay, entry: FiestaEntry) {
    return {
      correct: entry.correct,
      total: entry.total,
      points: entry.points,
      onTime: entry.onTime,
      purposeDone: entry.purposeDone,
      prayerDone: entry.prayerDone,
      journal: entry.journal ?? null,
      photoDone: entry.photoDone,
      questions: this.answeredQuestions(day, entry).map(({ q, yours }) => ({
        id: q.id,
        type: q.type ?? 'choice',
        prompt: q.prompt,
        options: q.options,
        correctIndex: q.correctIndex,
        explanation: q.explanation ?? null,
        yours: yours ?? null,
      })),
    };
  }

  // ── Público ───────────────────────────────────────────────────────────

  /**
   * Todas las dinámicas (página /dinamicas): fechas, cuántos días y cuánta gente participó.
   * También las ocultas, para anunciarlas («Próximamente») o mostrarlas como cerradas;
   * de esas no se envía la presentación. La web las ordena en «en curso», «próximas» y «ya vividas».
   */
  async listPublic() {
    const rows: {
      slug: string;
      title: string;
      subtitle: string | null;
      intro: string | null;
      feastDate: string;
      symbolKind: string;
      symbolName: string | null;
      symbolImage: string | null;
      recapPublic: boolean;
      published: boolean;
      startDate: string | null;
      endDate: string | null;
      dayCount: number;
      participants: number;
      comunidades: number;
    }[] = await this.dataSource.query(
      `SELECT f.slug, f.title, f.subtitle, f.intro, f."feastDate"::text AS "feastDate",
              f."symbolKind", f."symbolName", f."symbolImage", f."recapPublic", f.published,
              (SELECT MIN(d.date)::text FROM fiesta_days d WHERE d."fiestaId" = f.id) AS "startDate",
              (SELECT MAX(d.date)::text FROM fiesta_days d WHERE d."fiestaId" = f.id) AS "endDate",
              (SELECT COUNT(*)::int FROM fiesta_days d WHERE d."fiestaId" = f.id) AS "dayCount",
              (SELECT COUNT(DISTINCT e."userId")::int FROM fiesta_entries e
                 JOIN fiesta_days d ON d.id = e."dayId" JOIN "user" u ON u.id = e."userId"
                WHERE d."fiestaId" = f.id AND u.role <> 'admin') AS participants,
              (SELECT COUNT(DISTINCT u."comunidadId")::int FROM fiesta_entries e
                 JOIN fiesta_days d ON d.id = e."dayId" JOIN "user" u ON u.id = e."userId"
                WHERE d."fiestaId" = f.id AND u.role <> 'admin') AS comunidades
         FROM fiestas f
        ORDER BY f."feastDate" DESC`,
    );
    return {
      today: todayEc(),
      fiestas: rows.map((r) => (r.published ? r : { ...r, intro: null })),
    };
  }

  /** Portada de la fiesta: días con su estado (sin el contenido de los que no empiezan) */
  async getPublic(slug: string) {
    const fiesta = await this.fiestaBySlug(slug);
    const today = todayEc();
    const days = await this.days.find({
      where: { fiesta: { id: fiesta.id } },
      order: { dayNumber: 'ASC' },
    });
    const [{ participants, comunidades }]: {
      participants: number;
      comunidades: number;
    }[] = await this.dataSource.query(
      `SELECT COUNT(DISTINCT e."userId")::int AS participants,
              COUNT(DISTINCT u."comunidadId")::int AS comunidades
         FROM fiesta_entries e
         JOIN fiesta_days d ON d.id = e."dayId"
         JOIN "user" u ON u.id = e."userId"
        WHERE d."fiestaId" = $1 AND u.role <> 'admin'`,
      [fiesta.id],
    );
    return {
      id: fiesta.id,
      slug: fiesta.slug,
      title: fiesta.title,
      subtitle: fiesta.subtitle ?? null,
      intro: fiesta.intro ?? null,
      feastDate: fiesta.feastDate,
      recapPublic: Boolean(fiesta.recapPublic),
      sequential: Boolean(fiesta.sequential),
      symbol: this.symbolView(fiesta),
      today,
      participants,
      comunidades,
      days: days.map((d) => {
        const state = this.dayState(d, today, fiesta);
        return {
          dayNumber: d.dayNumber,
          label: d.label,
          date: d.date,
          piece: d.piece,
          pieceName: d.pieceName ?? null,
          pieceIcon: d.pieceIcon ?? null,
          layerImage: d.layerImage ?? null,
          stage: d.stage ?? null,
          dayType: d.dayType ?? 'normal',
          state,
          isToday: d.date === today,
          title: state === 'open' ? d.title : null,
          questionCount: state === 'open' ? this.quizCount(d) : 0,
          hasPurpose: state === 'open' && Boolean(d.purpose),
        };
      }),
    };
  }

  /** Contenido del día (sin las respuestas correctas) */
  async getDay(slug: string, n: number, preview = false) {
    const { fiesta, day } = await this.openDay(slug, n, preview);
    return {
      dailyPrayers: fiesta.dailyPrayers ?? null,
      dayNumber: day.dayNumber,
      label: day.label,
      date: day.date,
      isToday: day.date === todayEc(),
      title: day.title,
      piece: day.piece,
      pieceName: day.pieceName ?? null,
      theme: day.theme ?? null,
      prayer: day.prayer ?? null,
      purpose: day.purpose ?? null,
      source: day.source ?? null,
      pieceIcon: day.pieceIcon ?? null,
      stage: day.stage ?? null,
      dayType: day.dayType ?? 'normal',
      journalPrompt: day.journalPrompt ?? null,
      teaser: day.teaser ?? null,
      photoChallenge: day.photoChallenge ?? null,
      dialogue: day.dialogue ?? null,
      pillars: day.pillars ?? null,
      gesture: day.gesture ?? null,
      photoDay: PHOTO_DAY_TYPES.includes(day.dayType),
      questions: this.drawQuestions(day).map((q) => ({
        id: q.id,
        type: q.type ?? 'choice',
        prompt: q.prompt,
        // Las de ordenar llegan desordenadas: la respuesta es el orden de los textos
        options: q.type === 'order' ? shuffled(q.options) : q.options,
      })),
    };
  }

  /** Mi avance en la fiesta */
  async me(slug: string, userId: string) {
    const fiesta = await this.fiestaBySlug(slug);
    const user = await this.loadUser(userId);
    const rows: {
      dayNumber: number;
      answered: boolean;
      correct: number;
      total: number;
      purposeDone: boolean;
      prayerDone: boolean;
      photoDone: boolean;
      points: number;
    }[] = await this.dataSource.query(
      `SELECT d."dayNumber", (e.answers IS NOT NULL) AS answered, e.correct, e.total,
              e."purposeDone", e."prayerDone", e."photoDone", e.points
         FROM fiesta_entries e
         JOIN fiesta_days d ON d.id = e."dayId"
        WHERE d."fiestaId" = $1 AND e."userId" = $2
        ORDER BY d."dayNumber"`,
      [fiesta.id, userId],
    );
    const mode = user.comunidad
      ? await this.modes.findOne({
          where: { fiestaId: fiesta.id, comunidadId: user.comunidad.id },
        })
      : null;
    return {
      user: {
        id: user.id,
        name: shortName(user.fullName, user.displayName),
        isLead: Boolean(user.isCommunityLead && user.comunidad),
        isAdmin: user.role === 'admin',
      },
      comunidad: user.comunidad
        ? { id: user.comunidad.id, nombre: user.comunidad.nombre }
        : null,
      mode: mode?.mode ?? null,
      totalPoints: rows.reduce((a, r) => a + r.points, 0),
      days: rows,
      // Días completados (lo que cuenta para avanzar en un camino en orden)
      completed: [...(await this.completedDays(fiesta.id, userId))].sort(
        (a, b) => a - b,
      ),
    };
  }

  async answer(
    slug: string,
    n: number,
    userId: string,
    dto: AnswersDto,
    preview = false,
  ) {
    const { fiesta, day } = await this.openDay(slug, n, preview);
    await this.assertReachable(fiesta, day, userId, preview);
    const active = this.activeQuestions(day);
    if (active.length === 0)
      throw new BadRequestException('Este día no tiene preguntas.');
    // Con banco de preguntas, quien responde dice cuáles le tocaron
    const size = this.quizCount(day);
    let asked = active;
    if (size < active.length) {
      const ids = dto.questionIds ?? [];
      const found = ids
        .map((id) => active.find((q) => q.id === id))
        .filter((q): q is FiestaQuestion => Boolean(q));
      if (
        ids.length !== size ||
        new Set(ids).size !== size ||
        found.length !== size
      )
        throw new BadRequestException(
          'Las preguntas cambiaron. Vuelve a cargar la página para responder.',
        );
      asked = found;
    }
    if (
      dto.answers.length !== asked.length ||
      asked.some((q, i) => !validAnswer(q, dto.answers[i]))
    )
      throw new BadRequestException('Responde todas las preguntas.');

    const rules = await this.rules();
    const correct = asked.reduce(
      (a, q, i) => a + (isCorrect(q, dto.answers[i]) ? 1 : 0),
      0,
    );
    // A tiempo: el mismo día, o cualquier día antes de su fecha si el admin lo abrió antes
    const onTime = day.date >= todayEc();
    const mult = BIG_DAYS.includes(day.dayType) ? rules.oasisMult : 1;
    const earned =
      correct * rules.pregunta * mult + (onTime ? rules.aTiempo : 0);

    const entry = await this.dataSource.transaction(async (m) => {
      await m.query(
        `INSERT INTO fiesta_entries ("dayId", "userId") VALUES ($1, $2)
         ON CONFLICT ("dayId", "userId") DO NOTHING`,
        [day.id, userId],
      );
      // Solo una vez: la condición "answers IS NULL" evita dobles envíos
      const updated = returned<{ id: string }>(
        await m.query(
          `UPDATE fiesta_entries
            SET answers = $3::jsonb, correct = $4, total = $5, "onTime" = $6,
                "answeredAt" = now(), points = points + $7,
                "questionIds" = $8::jsonb
          WHERE "dayId" = $1 AND "userId" = $2 AND answers IS NULL
          RETURNING id`,
          [
            day.id,
            userId,
            JSON.stringify(dto.answers),
            correct,
            asked.length,
            onTime,
            earned,
            JSON.stringify(asked.map((q) => q.id)),
          ],
        ),
      );
      if (updated.length === 0)
        throw new ConflictException(
          'Ya respondiste las preguntas de este día.',
        );
      // Las pruebas de los administradores no suman a su saldo
      if (earned > 0 && !preview) {
        await this.points.award(
          {
            userId,
            amount: earned,
            reason: 'fiesta',
            description: `${fiesta.title} · ${day.label}`,
            refId: updated[0].id,
          },
          m,
        );
      }
      return m.findOneOrFail(FiestaEntry, { where: { id: updated[0].id } });
    });
    return this.resultView(day, entry);
  }

  async result(slug: string, n: number, userId: string, preview = false) {
    const { day } = await this.openDay(slug, n, preview);
    const entry = await this.entries.findOne({
      where: { day: { id: day.id }, user: { id: userId } },
    });
    const myPhoto = await this.myDayPhoto(day.id, userId);
    if (!entry)
      return {
        answered: false,
        purposeDone: false,
        prayerDone: false,
        journal: null,
        photoDone: false,
        myPhoto,
      };
    if (!entry.answers)
      return {
        answered: false,
        purposeDone: entry.purposeDone,
        prayerDone: entry.prayerDone,
        journal: entry.journal ?? null,
        photoDone: entry.photoDone,
        myPhoto,
      };
    return { answered: true, ...this.resultView(day, entry), myPhoto };
  }

  /** Estrella de orar: rezó la oración del día. El diario se puede volver a guardar */
  async prayer(
    slug: string,
    n: number,
    userId: string,
    dto: PrayerDto,
    preview = false,
  ) {
    const { fiesta, day } = await this.openDay(slug, n, preview);
    await this.assertReachable(fiesta, day, userId, preview);
    const rules = await this.rules();
    const journal = dto.journal ?? null;
    return this.dataSource.transaction(async (m) => {
      await m.query(
        `INSERT INTO fiesta_entries ("dayId", "userId") VALUES ($1, $2)
         ON CONFLICT ("dayId", "userId") DO NOTHING`,
        [day.id, userId],
      );
      const updated = returned<{ id: string }>(
        await m.query(
          `UPDATE fiesta_entries
            SET "prayerDone" = true, "prayerAt" = now(), points = points + $3,
                journal = COALESCE($4, journal)
          WHERE "dayId" = $1 AND "userId" = $2 AND "prayerDone" = false
          RETURNING id`,
          [day.id, userId, rules.oracion, journal],
        ),
      );
      if (updated.length === 0) {
        // Ya había rezado: solo actualiza su diario
        if (dto.journal !== undefined)
          await m.query(
            `UPDATE fiesta_entries SET journal = $3 WHERE "dayId" = $1 AND "userId" = $2`,
            [day.id, userId, journal],
          );
        return { prayerDone: true, points: 0, journal };
      }
      if (!preview)
        await this.points.award(
          {
            userId,
            amount: rules.oracion,
            reason: 'fiesta_oracion',
            description: `${fiesta.title} · ${day.label} · oración`,
            refId: updated[0].id,
          },
          m,
        );
      return { prayerDone: true, points: rules.oracion, journal };
    });
  }

  // ── Días especiales (oasis): la foto de cada joven ────────────────────

  private async myDayPhoto(dayId: string, userId: string) {
    const rows: { id: string; url: string; caption: string | null }[] =
      await this.dataSource.query(
        `SELECT id, url, caption FROM fiesta_photos
          WHERE "dayId" = $1 AND "userId" = $2 AND kind = 'member' AND status <> 'rejected'
          ORDER BY "createdAt" DESC LIMIT 1`,
        [dayId, userId],
      );
    return rows[0] ?? null;
  }

  /** Sube (o cambia) su foto del reto del día. Sale al mural de su comunidad */
  async uploadMyPhoto(
    slug: string,
    n: number,
    userId: string,
    file: Express.Multer.File | undefined,
    caption: string | null | undefined,
    preview = false,
  ) {
    const { fiesta, day } = await this.openDay(slug, n, preview);
    if (!PHOTO_DAY_TYPES.includes(day.dayType))
      throw new BadRequestException('Este día no tiene reto de foto.');
    await this.assertReachable(fiesta, day, userId, preview);
    const user = await this.loadUser(userId);
    if (!user.comunidad)
      throw new BadRequestException(
        'Para subir tu foto, primero elige tu comunidad en tu perfil.',
      );
    if (!file) throw new BadRequestException('Elige una foto.');
    let uploaded: { url: string; publicId: string };
    try {
      uploaded = await uploadImageWithPublicId(
        file,
        `jmv_ecuador/fiestas/${fiesta.slug}/jovenes`,
      );
    } catch (e) {
      this.logger.error(`Foto del oasis: ${String(e)}`);
      throw new ServiceUnavailableException(
        'No se pudo subir la foto. Inténtalo de nuevo en unos minutos.',
      );
    }
    // Una foto por persona y día: la nueva reemplaza a la anterior
    const old = returned<{ publicId: string | null }>(
      await this.dataSource.query(
        `DELETE FROM fiesta_photos WHERE "dayId" = $1 AND "userId" = $2 AND kind = 'member'
         RETURNING "publicId"`,
        [day.id, userId],
      ),
    );
    for (const o of old)
      await deleteImageByPublicId(o.publicId).catch(() => undefined);
    const photo = await this.photos.save(
      this.photos.create({
        day: { id: day.id },
        comunidad: { id: user.comunidad.id },
        user: { id: userId },
        url: uploaded.url,
        publicId: uploaded.publicId,
        caption: caption ?? null,
        status: 'approved',
        kind: 'member',
      }),
    );
    // Los puntos de la foto se ganan una sola vez por día
    const rules = await this.rules();
    const points = await this.dataSource.transaction(async (m) => {
      await m.query(
        `INSERT INTO fiesta_entries ("dayId", "userId") VALUES ($1, $2)
         ON CONFLICT ("dayId", "userId") DO NOTHING`,
        [day.id, userId],
      );
      const updated = returned<{ id: string }>(
        await m.query(
          `UPDATE fiesta_entries SET "photoDone" = true, points = points + $3
            WHERE "dayId" = $1 AND "userId" = $2 AND "photoDone" = false
          RETURNING id`,
          [day.id, userId, rules.fotoOasis],
        ),
      );
      if (updated.length === 0) return 0;
      if (!preview)
        await this.points.award(
          {
            userId,
            amount: rules.fotoOasis,
            reason: 'fiesta_foto',
            description: `${fiesta.title} · ${day.label} · foto`,
            refId: updated[0].id,
          },
          m,
        );
      return rules.fotoOasis;
    });
    return {
      photo: { id: photo.id, url: photo.url, caption: photo.caption ?? null },
      points,
    };
  }

  /** Quita su foto del día (los puntos ganados se conservan) */
  async removeMyPhoto(slug: string, n: number, userId: string) {
    const fiesta = await this.fiestaBySlug(slug);
    const day = await this.days.findOne({
      where: { fiesta: { id: fiesta.id }, dayNumber: n },
    });
    if (!day) throw new NotFoundException('Este día no existe.');
    const rows = returned<{ publicId: string | null }>(
      await this.dataSource.query(
        `DELETE FROM fiesta_photos WHERE "dayId" = $1 AND "userId" = $2 AND kind = 'member'
         RETURNING "publicId"`,
        [day.id, userId],
      ),
    );
    for (const r of rows)
      await deleteImageByPublicId(r.publicId).catch(() => undefined);
    return { deleted: rows.length > 0 };
  }

  async purpose(slug: string, n: number, userId: string, preview = false) {
    const { fiesta, day } = await this.openDay(slug, n, preview);
    if (!day.purpose)
      throw new BadRequestException('Este día no tiene propósito.');
    await this.assertReachable(fiesta, day, userId, preview);
    const rules = await this.rules();
    return this.dataSource.transaction(async (m) => {
      await m.query(
        `INSERT INTO fiesta_entries ("dayId", "userId") VALUES ($1, $2)
         ON CONFLICT ("dayId", "userId") DO NOTHING`,
        [day.id, userId],
      );
      const updated = returned<{ id: string }>(
        await m.query(
          `UPDATE fiesta_entries
            SET "purposeDone" = true, "purposeAt" = now(), points = points + $3
          WHERE "dayId" = $1 AND "userId" = $2 AND "purposeDone" = false
          RETURNING id`,
          [day.id, userId, rules.proposito],
        ),
      );
      if (updated.length === 0) return { purposeDone: true, points: 0 };
      if (preview) return { purposeDone: true, points: rules.proposito };
      await this.points.award(
        {
          userId,
          amount: rules.proposito,
          reason: 'fiesta_proposito',
          description: `${fiesta.title} · ${day.label} · propósito`,
          refId: updated[0].id,
        },
        m,
      );
      return { purposeDone: true, points: rules.proposito };
    });
  }

  /**
   * Ranking: personas (top 10) y comunidades. Las comunidades se ordenan por el
   * promedio de puntos de quienes participaron (así una comunidad pequeña puede
   * competir con una grande) más un bono por cada día con fotos en el mural.
   */
  async ranking(slug: string) {
    const fiesta = await this.fiestaBySlug(slug);
    const rules = await this.rules();
    const people: {
      fullName: string;
      displayName: string | null;
      comunidad: string | null;
      points: number;
      days: number;
    }[] = await this.dataSource.query(
      `SELECT u."fullName", u."displayName", c.nombre AS comunidad,
              SUM(e.points)::int AS points,
              COUNT(e.answers)::int AS days
         FROM fiesta_entries e
         JOIN fiesta_days d ON d.id = e."dayId"
         JOIN "user" u ON u.id = e."userId"
         LEFT JOIN comunidades c ON c.id = u."comunidadId"
        WHERE d."fiestaId" = $1 AND u.role <> 'admin'
        GROUP BY u.id, c.nombre
       HAVING SUM(e.points) > 0
        ORDER BY points DESC, MAX(e."answeredAt") ASC
        LIMIT 10`,
      [fiesta.id],
    );
    const groups: {
      id: string;
      nombre: string;
      zona: string | null;
      participants: number;
      total: number;
      muralDays: number;
    }[] = await this.dataSource.query(
      `WITH pts AS (
         SELECT u."comunidadId" AS id, COUNT(DISTINCT e."userId")::int AS participants,
                SUM(e.points)::int AS total
           FROM fiesta_entries e
           JOIN fiesta_days d ON d.id = e."dayId"
           JOIN "user" u ON u.id = e."userId"
          WHERE d."fiestaId" = $1 AND u."comunidadId" IS NOT NULL AND u.role <> 'admin'
          GROUP BY u."comunidadId"
       ), mural AS (
         SELECT p."comunidadId" AS id, COUNT(DISTINCT p."dayId")::int AS "muralDays"
           FROM fiesta_photos p
           JOIN fiesta_days d ON d.id = p."dayId"
          WHERE d."fiestaId" = $1 AND p.status = 'approved'
          GROUP BY p."comunidadId"
       )
       SELECT c.id, c.nombre, z.nombre AS zona,
              COALESCE(pts.participants, 0) AS participants,
              COALESCE(pts.total, 0) AS total,
              COALESCE(mural."muralDays", 0) AS "muralDays"
         FROM comunidades c
         LEFT JOIN zonas z ON z.id = c."zonaId"
         LEFT JOIN pts ON pts.id = c.id
         LEFT JOIN mural ON mural.id = c.id
        WHERE pts.id IS NOT NULL OR mural.id IS NOT NULL`,
      [fiesta.id],
    );
    const comunidades = groups
      .map((g) => {
        const average = g.participants
          ? Math.round(g.total / g.participants)
          : 0;
        return {
          id: g.id,
          nombre: g.nombre,
          zona: g.zona,
          participants: g.participants,
          average,
          muralDays: g.muralDays,
          score: average + g.muralDays * rules.mural,
        };
      })
      .sort((a, b) => b.score - a.score || b.participants - a.participants);
    return {
      muralBonus: rules.mural,
      people: people.map((p) => ({
        name: shortName(p.fullName, p.displayName),
        comunidad: p.comunidad,
        points: p.points,
        days: p.days,
      })),
      comunidades,
    };
  }

  /** Administradores: borra su propio avance para volver a probar desde cero */
  async resetMine(slug: string, userId: string) {
    const fiesta = await this.fiestaBySlug(slug);
    await this.dataSource.query(
      `DELETE FROM fiesta_entries e USING fiesta_days d
        WHERE d.id = e."dayId" AND d."fiestaId" = $1 AND e."userId" = $2`,
      [fiesta.id, userId],
    );
    await this.dataSource.query(
      `DELETE FROM fiesta_consecrations WHERE "fiestaId" = $1 AND "userId" = $2`,
      [fiesta.id, userId],
    );
    await this.removeKeepsakeRow(fiesta.id, userId);
    const photos = returned<{ publicId: string | null }>(
      await this.dataSource.query(
        `DELETE FROM fiesta_photos p USING fiesta_days d
          WHERE d.id = p."dayId" AND d."fiestaId" = $1 AND p."userId" = $2 AND p.kind = 'member'
         RETURNING p."publicId"`,
        [fiesta.id, userId],
      ),
    );
    for (const p of photos)
      await deleteImageByPublicId(p.publicId).catch(() => undefined);
    return { reset: true };
  }

  // ── Día de la fiesta: la foto de recuerdo con la medalla ──────────────

  /**
   * Quita la foto de recuerdo. `refund`: se le restan los puntos que ganó al subirla
   * (si la vuelve a subir, los recupera). Al reemplazar la foto no se tocan.
   */
  private async removeKeepsakeRow(
    fiestaId: string,
    userId: string,
    refund = true,
  ) {
    const rows = returned<{ publicId: string | null; points: number }>(
      await this.dataSource.query(
        `DELETE FROM fiesta_keepsakes WHERE "fiestaId" = $1 AND "userId" = $2 RETURNING "publicId", points`,
        [fiestaId, userId],
      ),
    );
    for (const r of rows)
      await deleteImageByPublicId(r.publicId).catch(() => undefined);
    const points = rows.reduce((a, r) => a + (r.points ?? 0), 0);
    if (refund && points > 0) {
      const fiesta = await this.fiestas.findOne({ where: { id: fiestaId } });
      await this.points.award({
        userId,
        amount: -points,
        reason: 'fiesta',
        description: `${fiesta?.title ?? 'Fiesta'} · Quitó su foto con la medalla`,
      });
    }
    return { deleted: rows.length > 0, points };
  }

  /** El recuerdo de todos: las fotos de quienes caminaron la novena (público) */
  async keepsakes(slug: string) {
    const fiesta = await this.fiestaBySlug(slug);
    const rows: {
      userId: string;
      url: string;
      fullName: string;
      displayName: string | null;
      comunidad: string | null;
    }[] = await this.dataSource.query(
      `SELECT k."userId", k.url, u."fullName", u."displayName", c.nombre AS comunidad
         FROM fiesta_keepsakes k
         JOIN "user" u ON u.id = k."userId"
         LEFT JOIN comunidades c ON c.id = u."comunidadId"
        WHERE k."fiestaId" = $1 AND u.role <> 'admin'
        ORDER BY k."createdAt" DESC
        LIMIT 600`,
      [fiesta.id],
    );
    return rows.map((r) => ({
      userId: r.userId,
      url: r.url,
      name: shortName(r.fullName, r.displayName),
      comunidad: r.comunidad,
    }));
  }

  async myKeepsake(slug: string, userId: string) {
    const fiesta = await this.fiestaBySlug(slug);
    const rows: { url: string }[] = await this.dataSource.query(
      `SELECT url FROM fiesta_keepsakes WHERE "fiestaId" = $1 AND "userId" = $2`,
      [fiesta.id, userId],
    );
    return { url: rows[0]?.url ?? null };
  }

  /** Sube (o cambia) su foto con la medalla. Abre el día de la fiesta; los administradores, antes */
  async uploadKeepsake(
    slug: string,
    userId: string,
    file: Express.Multer.File | undefined,
    preview = false,
  ) {
    const fiesta = await this.fiestaBySlug(slug);
    if (!preview && todayEc() < fiesta.feastDate)
      throw new ForbiddenException(
        'Las fotos de recuerdo se suben el día de la fiesta.',
      );
    if (!file) throw new BadRequestException('Elige una foto.');
    let uploaded: { url: string; publicId: string };
    try {
      uploaded = await uploadImageWithPublicId(
        file,
        `jmv_ecuador/fiestas/${fiesta.slug}/recuerdos`,
      );
    } catch (e) {
      this.logger.error(`Foto de recuerdo: ${String(e)}`);
      throw new ServiceUnavailableException(
        'No se pudo subir la foto. Inténtalo de nuevo en unos minutos.',
      );
    }
    // Cambiar la foto por otra conserva los puntos; subirla por primera vez (o tras
    // haberla borrado) los da. Las pruebas de los administradores no suman.
    const old = await this.removeKeepsakeRow(fiesta.id, userId, false);
    let points = old.points;
    if (points === 0 && !preview) {
      const rules = await this.rules();
      points = await this.points.award({
        userId,
        amount: rules.recuerdo,
        reason: 'fiesta',
        description: `${fiesta.title} · Foto con la medalla`,
      });
    }
    await this.dataSource.query(
      `INSERT INTO fiesta_keepsakes ("fiestaId", "userId", url, "publicId", points) VALUES ($1, $2, $3, $4, $5)`,
      [fiesta.id, userId, uploaded.url, uploaded.publicId, points],
    );
    return { url: uploaded.url, points };
  }

  async removeMyKeepsake(slug: string, userId: string) {
    const fiesta = await this.fiestaBySlug(slug);
    return this.removeKeepsakeRow(fiesta.id, userId);
  }

  /** Admin: quita la foto de recuerdo de alguien */
  async adminRemoveKeepsake(id: string, userId: string) {
    return this.removeKeepsakeRow(id, userId);
  }

  // ── Día de la fiesta: consagración y cielo ────────────────────────────

  /**
   * El cielo de la fiesta: una estrella por cada joven que se consagró,
   * agrupadas por comunidad. Es público. Los administradores no cuentan.
   */
  async sky(slug: string) {
    const fiesta = await this.fiestaBySlug(slug);
    const rows: { nombre: string | null; n: number }[] =
      await this.dataSource.query(
        `SELECT c.nombre, COUNT(*)::int AS n
           FROM fiesta_consecrations k
           JOIN "user" u ON u.id = k."userId"
           LEFT JOIN comunidades c ON c.id = u."comunidadId"
          WHERE k."fiestaId" = $1 AND u.role <> 'admin'
          GROUP BY c.nombre
          ORDER BY n DESC, c.nombre`,
        [fiesta.id],
      );
    return {
      total: rows.reduce((a, r) => a + r.n, 0),
      comunidades: rows.filter((r) => r.nombre).length,
      stars: rows.map((r) => ({ comunidad: r.nombre, n: r.n })),
      open: todayEc() >= fiesta.feastDate,
    };
  }

  async myConsecration(slug: string, userId: string) {
    const fiesta = await this.fiestaBySlug(slug);
    const rows: unknown[] = await this.dataSource.query(
      `SELECT 1 FROM fiesta_consecrations WHERE "fiestaId" = $1 AND "userId" = $2`,
      [fiesta.id, userId],
    );
    return { done: rows.length > 0 };
  }

  /** Se consagra (una sola vez). Abre el día de la fiesta; los administradores, antes */
  async consecrate(slug: string, userId: string, preview = false) {
    const fiesta = await this.fiestaBySlug(slug);
    if (!preview && todayEc() < fiesta.feastDate)
      throw new ForbiddenException('Este momento se abre el día de la fiesta.');
    await this.dataSource.query(
      `INSERT INTO fiesta_consecrations ("fiestaId", "userId") VALUES ($1, $2)
       ON CONFLICT DO NOTHING`,
      [fiesta.id, userId],
    );
    return { done: true, sky: await this.sky(slug) };
  }

  // ── Navidad: el regalo para el Niño y el cielo de Belén ──────────────

  /**
   * El cielo de Belén: una estrella por cada regalo publicado (los de la lista y los
   * escritos que ya aprobó un administrador). Es público. Los administradores no cuentan.
   */
  async gifts(slug: string) {
    const fiesta = await this.fiestaBySlug(slug);
    const rows: {
      userId: string;
      presetId: string | null;
      text: string;
      fullName: string | null;
      displayName: string | null;
      comunidad: string | null;
    }[] = await this.dataSource.query(
      `SELECT g."userId", g."presetId", g.text, u."fullName", u."displayName", c.nombre AS comunidad
         FROM fiesta_gifts g
         JOIN "user" u ON u.id = g."userId"
         LEFT JOIN comunidades c ON c.id = u."comunidadId"
        WHERE g."fiestaId" = $1 AND g.status = 'approved' AND u.role <> 'admin'
        ORDER BY g."createdAt"
        LIMIT 800`,
      [fiesta.id],
    );
    return {
      open: todayEc() >= fiesta.feastDate,
      presets: GIFT_PRESETS,
      stars: rows.map((r) => ({
        id: r.userId,
        name: shortName(r.fullName, r.displayName),
        comunidad: r.comunidad,
        text: r.text,
        emoji: GIFT_PRESETS.find((p) => p.id === r.presetId)?.emoji ?? '🎁',
      })),
    };
  }

  async myGift(slug: string, userId: string) {
    const fiesta = await this.fiestaBySlug(slug);
    const rows: { presetId: string | null; text: string; status: string }[] =
      await this.dataSource.query(
        `SELECT "presetId", text, status FROM fiesta_gifts WHERE "fiestaId" = $1 AND "userId" = $2`,
        [fiesta.id, userId],
      );
    return { gift: rows[0] ?? null };
  }

  /** Deja (o cambia) su regalo. Abre el día de la fiesta; los administradores, antes */
  async giveGift(slug: string, userId: string, dto: GiftDto, preview = false) {
    const fiesta = await this.fiestaBySlug(slug);
    if (!preview && todayEc() < fiesta.feastDate)
      throw new ForbiddenException('Los regalos se dejan el día de Navidad.');
    const preset = dto.presetId
      ? GIFT_PRESETS.find((p) => p.id === dto.presetId)
      : undefined;
    if (dto.presetId && !preset)
      throw new BadRequestException('Elige un regalo de la lista.');
    const text = preset
      ? preset.text
      : (dto.text ?? '').replace(/\s+/g, ' ').trim();
    if (text.length < 3)
      throw new BadRequestException('Escribe tu regalo para el Niño.');
    const status = preset ? 'approved' : 'pending';

    const old: { points: number }[] = await this.dataSource.query(
      `SELECT points FROM fiesta_gifts WHERE "fiestaId" = $1 AND "userId" = $2`,
      [fiesta.id, userId],
    );
    // Los puntos se dan una sola vez; cambiar el regalo los conserva
    let points = old[0]?.points ?? 0;
    let awarded = 0;
    if (points === 0 && !preview) {
      const rules = await this.rules();
      awarded = await this.points.award({
        userId,
        amount: rules.regalo,
        reason: 'fiesta',
        description: `${fiesta.title} · Regalo para el Niño`,
      });
      points = awarded;
    }
    await this.dataSource.query(
      `INSERT INTO fiesta_gifts ("fiestaId", "userId", "presetId", text, status, points)
       VALUES ($1, $2, $3, $4, $5, $6)
       ON CONFLICT ("fiestaId", "userId") DO UPDATE
         SET "presetId" = EXCLUDED."presetId", text = EXCLUDED.text,
             status = EXCLUDED.status, points = EXCLUDED.points, "updatedAt" = now()`,
      [fiesta.id, userId, preset?.id ?? null, text, status, points],
    );
    return { gift: { presetId: preset?.id ?? null, text, status }, points: awarded };
  }

  /** Admin: los regalos de una fiesta (por defecto, los que esperan aprobación) */
  async adminGifts(id: string, status?: PhotoStatus) {
    const rows: unknown[] = await this.dataSource.query(
      `SELECT g."userId", g."presetId", g.text, g.status, g."createdAt",
              u."fullName", u.email, c.nombre AS comunidad
         FROM fiesta_gifts g
         JOIN "user" u ON u.id = g."userId"
         LEFT JOIN comunidades c ON c.id = u."comunidadId"
        WHERE g."fiestaId" = $1 AND ($2::text IS NULL OR g.status = $2)
        ORDER BY g."createdAt" DESC
        LIMIT 500`,
      [id, status ?? null],
    );
    return rows;
  }

  async adminSetGiftStatus(id: string, userId: string, status: PhotoStatus) {
    const rows: unknown[] = await this.dataSource.query(
      `UPDATE fiesta_gifts SET status = $3, "updatedAt" = now()
        WHERE "fiestaId" = $1 AND "userId" = $2 RETURNING 1`,
      [id, userId, status],
    );
    if (!rows.length) throw new NotFoundException('No encontramos ese regalo.');
    return { ok: true };
  }

  // ── Mural ─────────────────────────────────────────────────────────────

  async listPhotos(slug: string, dayNumber?: number) {
    const fiesta = await this.fiestaBySlug(slug);
    const params: unknown[] = [fiesta.id];
    let dayFilter = '';
    if (dayNumber) {
      params.push(dayNumber);
      dayFilter = `AND d."dayNumber" = $2`;
    }
    const rows: {
      id: string;
      url: string;
      caption: string | null;
      createdAt: Date;
      dayNumber: number;
      label: string;
      comunidad: string;
      featured: boolean;
      reactions: Record<string, number> | null;
    }[] = await this.dataSource.query(
      `SELECT p.id, p.url, p.caption, p."createdAt", d."dayNumber", d.label,
              c.nombre AS comunidad, p.featured, p.kind,
              (SELECT jsonb_object_agg(r.emoji, r.n) FROM (
                 SELECT emoji, COUNT(*)::int AS n FROM fiesta_photo_reactions
                  WHERE "photoId" = p.id GROUP BY emoji) r) AS reactions
         FROM fiesta_photos p
         JOIN fiesta_days d ON d.id = p."dayId"
         JOIN comunidades c ON c.id = p."comunidadId"
        WHERE d."fiestaId" = $1 AND p.status = 'approved' ${dayFilter}
        ORDER BY p."createdAt" DESC
        LIMIT 300`,
      params,
    );
    return rows.map((r) => ({ ...r, reactions: r.reactions ?? {} }));
  }

  async myReactions(slug: string, userId: string) {
    const fiesta = await this.fiestaBySlug(slug);
    const rows: { photoId: string; emoji: Reaction }[] =
      await this.dataSource.query(
        `SELECT r."photoId", r.emoji FROM fiesta_photo_reactions r
           JOIN fiesta_photos p ON p.id = r."photoId"
           JOIN fiesta_days d ON d.id = p."dayId"
          WHERE d."fiestaId" = $1 AND r."userId" = $2`,
        [fiesta.id, userId],
      );
    return rows;
  }

  /** Pone o quita una reacción. Devuelve los conteos de la foto. */
  async react(photoId: string, userId: string, emoji: Reaction) {
    if (!REACTIONS.includes(emoji)) throw new BadRequestException();
    const photo = await this.photos.findOne({
      where: { id: photoId, status: 'approved' },
    });
    if (!photo) throw new NotFoundException('La foto no existe.');
    const removed = returned(
      await this.dataSource.query(
        `DELETE FROM fiesta_photo_reactions WHERE "photoId" = $1 AND "userId" = $2 AND emoji = $3 RETURNING 1`,
        [photoId, userId, emoji],
      ),
    );
    if (removed.length === 0) {
      await this.dataSource.query(
        `INSERT INTO fiesta_photo_reactions ("photoId", "userId", emoji) VALUES ($1, $2, $3)
         ON CONFLICT DO NOTHING`,
        [photoId, userId, emoji],
      );
    }
    const counts: { emoji: string; n: number }[] = await this.dataSource.query(
      `SELECT emoji, COUNT(*)::int AS n FROM fiesta_photo_reactions WHERE "photoId" = $1 GROUP BY emoji`,
      [photoId],
    );
    return {
      reacted: removed.length === 0,
      reactions: Object.fromEntries(counts.map((c) => [c.emoji, c.n])),
    };
  }

  /** Responsable: sube fotos de su comunidad para un día (quedan pendientes de aprobación) */
  async uploadPhotos(
    slug: string,
    n: number,
    userId: string,
    files: Express.Multer.File[],
    caption?: string | null,
  ) {
    const user = await this.requireLead(userId);
    const fiesta = await this.fiestaBySlug(slug);
    const day = await this.days.findOne({
      where: { fiesta: { id: fiesta.id }, dayNumber: n },
    });
    if (!day) throw new NotFoundException('Este día no existe.');
    // Solo en los días de su modalidad y dentro del horario (o con permiso del admin)
    const row = await this.modes.findOne({
      where: { fiestaId: fiesta.id, comunidadId: user.comunidad.id },
    });
    const rules = this.photoRules(
      fiesta,
      await this.days.find({ where: { fiesta: { id: fiesta.id } } }),
      row,
    );
    if (!rules.open.includes(day.dayNumber))
      throw new ForbiddenException(
        rules.notice ??
          (rules.allowed.includes(day.dayNumber)
            ? 'Ahora solo se pueden subir las fotos del día de hoy.'
            : 'Ese día no corresponde a la modalidad de tu comunidad.'),
      );
    if (!files?.length)
      throw new BadRequestException('Elige al menos una foto.');

    const [{ n: existing }]: { n: number }[] = await this.dataSource.query(
      `SELECT COUNT(*)::int AS n FROM fiesta_photos
        WHERE "dayId" = $1 AND "comunidadId" = $2 AND status <> 'rejected' AND kind = 'community'`,
      [day.id, user.comunidad.id],
    );
    if (existing + files.length > MAX_PHOTOS_PER_DAY) {
      throw new BadRequestException(
        `Cada comunidad puede subir hasta ${MAX_PHOTOS_PER_DAY} fotos por día (ya tienen ${existing}).`,
      );
    }
    const results = await Promise.allSettled(
      files.map((f) =>
        uploadImageWithPublicId(f, `jmv_ecuador/fiestas/${fiesta.slug}`),
      ),
    );
    const uploaded = results.flatMap((r) =>
      r.status === 'fulfilled' ? [r.value] : [],
    );
    if (uploaded.length === 0) {
      const err = results.find((r) => r.status === 'rejected');
      this.logger.error(`Fotos de fiesta: ${String(err?.reason)}`);
      throw new ServiceUnavailableException(
        'No se pudieron subir las fotos. Inténtalo de nuevo en unos minutos.',
      );
    }
    const rows = uploaded.map((u) =>
      this.photos.create({
        day: { id: day.id },
        comunidad: { id: user.comunidad.id },
        user: { id: userId },
        url: u.url,
        publicId: u.publicId,
        caption: caption ?? null,
        // Salen directo al mural; un administrador puede quitarlas después
        status: 'approved',
      }),
    );
    await this.photos.save(rows);
    return { uploaded: rows.length, failed: files.length - rows.length };
  }

  /** Mi comunidad en la fiesta: cómo la viven, quiénes participan y sus fotos */
  async myCommunity(slug: string, userId: string) {
    const fiesta = await this.fiestaBySlug(slug);
    const user = await this.loadUser(userId);
    if (!user.comunidad) return { comunidad: null };
    const isLead = Boolean(user.isCommunityLead);
    const mode = await this.modes.findOne({
      where: { fiestaId: fiesta.id, comunidadId: user.comunidad.id },
    });
    const perDay: { dayNumber: number; participants: number }[] =
      await this.dataSource.query(
        `SELECT d."dayNumber", COUNT(e.id)::int AS participants
           FROM fiesta_days d
           LEFT JOIN fiesta_entries e ON e."dayId" = d.id
                AND e."userId" IN (SELECT id FROM "user" WHERE "comunidadId" = $2)
          WHERE d."fiestaId" = $1
          GROUP BY d."dayNumber" ORDER BY d."dayNumber"`,
        [fiesta.id, user.comunidad.id],
      );
    const photos: {
      id: string;
      url: string;
      caption: string | null;
      status: PhotoStatus;
      dayNumber: number;
    }[] = await this.dataSource.query(
      `SELECT p.id, p.url, p.caption, p.status, d."dayNumber"
         FROM fiesta_photos p JOIN fiesta_days d ON d.id = p."dayId"
        WHERE d."fiestaId" = $1 AND p."comunidadId" = $2
          ${isLead ? '' : `AND p.status = 'approved'`}
        ORDER BY p."createdAt" DESC`,
      [fiesta.id, user.comunidad.id],
    );
    return {
      comunidad: { id: user.comunidad.id, nombre: user.comunidad.nombre },
      isLead,
      mode: mode?.mode ?? null,
      perDay,
      photos,
      maxPhotosPerDay: MAX_PHOTOS_PER_DAY,
      earlyPhotos: Boolean(fiesta.earlyPhotos),
      upload: this.photoRules(
        fiesta,
        await this.days.find({ where: { fiesta: { id: fiesta.id } } }),
        mode,
      ),
    };
  }

  /** La modalidad ya no la elige el responsable: la registra el equipo nacional */
  setMode(_slug: string, _userId: string, _mode: FiestaMode): never {
    throw new ForbiddenException(
      'La modalidad de cada comunidad la registra el equipo nacional.',
    );
  }

  // ── Admin: comunidades ────────────────────────────────────────────────

  /** Comunidades con responsable, modalidad o fotos en esta fiesta */
  async adminCommunities(id: string) {
    const rows: {
      id: string;
      nombre: string;
      zona: string | null;
      leads: string | null;
      mode: FiestaMode | null;
      openUntil: Date | null;
      photoDays: number;
    }[] = await this.dataSource.query(
      `SELECT c.id, c.nombre, z.nombre AS zona,
              (SELECT string_agg(u."fullName", ', ' ORDER BY u."fullName") FROM "user" u
                WHERE u."comunidadId" = c.id AND u."isCommunityLead") AS leads,
              m.mode, m."openUntil",
              (SELECT COUNT(DISTINCT p."dayId")::int FROM fiesta_photos p
                 JOIN fiesta_days d ON d.id = p."dayId"
                WHERE d."fiestaId" = $1 AND p."comunidadId" = c.id AND p.status = 'approved') AS "photoDays"
         FROM comunidades c
         LEFT JOIN zonas z ON z.id = c."zonaId"
         LEFT JOIN fiesta_community_modes m ON m."comunidadId" = c.id AND m."fiestaId" = $1
        WHERE m."comunidadId" IS NOT NULL
           OR EXISTS (SELECT 1 FROM "user" u WHERE u."comunidadId" = c.id AND u."isCommunityLead")
        ORDER BY c.nombre`,
      [id],
    );
    const now = Date.now();
    return rows.map((r) => ({
      ...r,
      openUntil:
        r.openUntil && new Date(r.openUntil).getTime() > now
          ? r.openUntil
          : null,
    }));
  }

  /** Registra la modalidad de una comunidad o le da permiso para subir fuera del horario */
  async adminSetCommunity(
    id: string,
    comunidadId: string,
    dto: CommunityModeDto,
  ) {
    const fiesta = await this.fiestas.findOne({ where: { id } });
    if (!fiesta) throw new NotFoundException('No encontramos esta fiesta.');
    const row = await this.modes.findOne({
      where: { fiestaId: id, comunidadId },
    });
    const mode = dto.mode ?? row?.mode;
    if (!mode)
      throw new BadRequestException(
        'Primero elige si la comunidad hace novena, triduo o solo el día.',
      );
    await this.modes.save({
      fiestaId: id,
      comunidadId,
      mode,
      openUntil:
        dto.open === undefined
          ? (row?.openUntil ?? null)
          : dto.open
            ? new Date(Date.now() + OPEN_HOURS * 3_600_000)
            : null,
    });
    return this.adminCommunities(id);
  }

  /** Responsable: retira una foto suya que aún no se aprobó */
  async removeOwnPhoto(photoId: string, userId: string) {
    const user = await this.requireLead(userId);
    const photo = await this.photos.findOne({
      where: { id: photoId },
      relations: { comunidad: true },
    });
    if (!photo || photo.comunidad.id !== user.comunidad.id)
      throw new NotFoundException('La foto no existe.');
    await this.photos.delete(photo.id);
    await deleteImageByPublicId(photo.publicId).catch(() => undefined);
    return { deleted: true };
  }

  // ── Admin ─────────────────────────────────────────────────────────────

  async adminList() {
    const rows: (Fiesta & { dayCount: number; participants: number })[] =
      await this.dataSource.query(
        `SELECT f.*, (SELECT COUNT(*)::int FROM fiesta_days d WHERE d."fiestaId" = f.id) AS "dayCount",
                (SELECT COUNT(DISTINCT e."userId")::int FROM fiesta_entries e
                   JOIN fiesta_days d ON d.id = e."dayId" WHERE d."fiestaId" = f.id) AS participants,
                (SELECT COUNT(*)::int FROM fiesta_photos p
                   JOIN fiesta_days d ON d.id = p."dayId"
                  WHERE d."fiestaId" = f.id AND p.status = 'pending') AS "pendingPhotos"
           FROM fiestas f ORDER BY f."feastDate" DESC`,
      );
    return rows;
  }

  async adminGet(id: string) {
    const fiesta = await this.fiestas.findOne({ where: { id } });
    if (!fiesta) throw new NotFoundException('No encontramos esta fiesta.');
    const days = await this.days.find({
      where: { fiesta: { id } },
      order: { dayNumber: 'ASC' },
    });
    const stats: {
      dayId: string;
      answered: number;
      purposes: number;
      photos: number;
    }[] = await this.dataSource.query(
      `SELECT d.id AS "dayId",
              (SELECT COUNT(*)::int FROM fiesta_entries e WHERE e."dayId" = d.id AND e.answers IS NOT NULL) AS answered,
              (SELECT COUNT(*)::int FROM fiesta_entries e WHERE e."dayId" = d.id AND e."purposeDone") AS purposes,
              (SELECT COUNT(*)::int FROM fiesta_photos p WHERE p."dayId" = d.id AND p.status = 'approved') AS photos
         FROM fiesta_days d WHERE d."fiestaId" = $1`,
      [id],
    );
    const byDay = new Map(stats.map((s) => [s.dayId, s]));
    return {
      ...fiesta,
      today: todayEc(),
      days: days.map((d) => ({
        ...d,
        stats: byDay.get(d.id) ?? { answered: 0, purposes: 0, photos: 0 },
      })),
    };
  }

  async adminUpdate(id: string, dto: UpdateFiestaDto) {
    const fiesta = await this.fiestas.findOne({ where: { id } });
    if (!fiesta) throw new NotFoundException('No encontramos esta fiesta.');
    Object.assign(fiesta, dto);
    await this.fiestas.save(fiesta);
    return this.adminGet(id);
  }

  async adminCreate(dto: CreateFiestaDto) {
    if (await this.fiestas.findOne({ where: { slug: dto.slug } }))
      throw new ConflictException('Ya hay una fiesta con esa dirección.');
    const fiesta = await this.fiestas.save(
      this.fiestas.create({
        title: dto.title.trim(),
        slug: dto.slug,
        feastDate: dto.feastDate,
        symbolKind: dto.symbolKind,
        // Un camino se recorre en orden
        sequential: dto.symbolKind === 'path',
        published: false,
      }),
    );
    return this.adminGet(fiesta.id);
  }

  /** Solo se borra una fiesta en la que nadie ha participado todavía */
  async adminDelete(id: string) {
    const fiesta = await this.fiestas.findOne({ where: { id } });
    if (!fiesta) throw new NotFoundException('No encontramos esta fiesta.');
    const [{ used }]: { used: number }[] = await this.dataSource.query(
      `SELECT ((SELECT COUNT(*) FROM fiesta_entries e JOIN fiesta_days d ON d.id = e."dayId" WHERE d."fiestaId" = $1)
             + (SELECT COUNT(*) FROM fiesta_photos p JOIN fiesta_days d ON d.id = p."dayId" WHERE d."fiestaId" = $1))::int AS used`,
      [id],
    );
    if (used > 0)
      throw new ConflictException(
        'Esta fiesta ya tiene respuestas o fotos. Ocúltala en lugar de borrarla.',
      );
    await this.fiestas.remove(fiesta);
    return { id };
  }

  async adminAddDay(id: string, dto: CreateDayDto) {
    const fiesta = await this.fiestas.findOne({ where: { id } });
    if (!fiesta) throw new NotFoundException('No encontramos esta fiesta.');
    const last = await this.days.findOne({
      where: { fiesta: { id } },
      order: { dayNumber: 'DESC' },
    });
    await this.days.save(
      this.days.create({
        fiesta,
        dayNumber: (last?.dayNumber ?? 0) + 1,
        date: dto.date,
        label: dto.label.trim(),
        title: '',
        // Cada día gana su propia parte del símbolo
        piece:
          fiesta.symbolKind === 'layers'
            ? `capa-${randomUUID().slice(0, 8)}`
            : fiesta.symbolKind === 'path'
              ? `paso-${randomUUID().slice(0, 8)}`
              : 'm',
        questions: [],
        published: false,
      }),
    );
    return this.adminGet(id);
  }

  /** Solo se quita un día que nadie ha respondido; los siguientes se renumeran */
  async adminDeleteDay(dayId: string) {
    const day = await this.days.findOne({
      where: { id: dayId },
      relations: { fiesta: true },
    });
    if (!day) throw new NotFoundException('Este día no existe.');
    const [{ used }]: { used: number }[] = await this.dataSource.query(
      `SELECT ((SELECT COUNT(*) FROM fiesta_entries WHERE "dayId" = $1)
             + (SELECT COUNT(*) FROM fiesta_photos WHERE "dayId" = $1))::int AS used`,
      [dayId],
    );
    if (used > 0)
      throw new ConflictException(
        'Este día ya tiene respuestas o fotos y no se puede quitar.',
      );
    const fiestaId = day.fiesta.id;
    await this.days.remove(day);
    const rest = await this.days.find({
      where: { fiesta: { id: fiestaId } },
      order: { dayNumber: 'ASC' },
    });
    // En orden ascendente nunca chocan dos números
    for (const [i, d] of rest.entries()) {
      if (d.dayNumber !== i + 1)
        await this.days.update({ id: d.id }, { dayNumber: i + 1 });
    }
    return this.adminGet(fiestaId);
  }

  /** Imagen del símbolo (base o capa de un día). Los PNG conservan la transparencia */
  async adminUploadImage(id: string, file?: Express.Multer.File) {
    const fiesta = await this.fiestas.findOne({ where: { id } });
    if (!fiesta) throw new NotFoundException('No encontramos esta fiesta.');
    if (!file) throw new BadRequestException('Elige una imagen.');
    try {
      const { url } = await uploadImageWithPublicId(
        file,
        `jmv_ecuador/fiestas/${fiesta.slug}/simbolo`,
      );
      return { url };
    } catch (e) {
      this.logger.error(`Imagen de símbolo: ${String(e)}`);
      throw new ServiceUnavailableException(
        'No se pudo subir la imagen. Inténtalo de nuevo en unos minutos.',
      );
    }
  }

  async adminUpdateDay(dayId: string, dto: UpdateDayDto) {
    const day = await this.days.findOne({ where: { id: dayId } });
    if (!day) throw new NotFoundException('Este día no existe.');
    const { questions, ...rest } = dto;
    Object.assign(day, rest);
    if (questions) {
      day.questions = questions.map((q) => {
        const options = q.options.map((o) => o.trim());
        if (options.some((o) => !o))
          throw new BadRequestException(
            'Hay una opción vacía en una pregunta.',
          );
        if (q.correctIndex >= options.length)
          throw new BadRequestException(
            `Marca la respuesta correcta de: "${q.prompt}"`,
          );
        const type = q.type ?? 'choice';
        if (type === 'order' && new Set(options).size !== options.length)
          throw new BadRequestException(
            `En «${q.prompt}» hay dos elementos iguales para ordenar.`,
          );
        return {
          id: q.id || randomUUID().slice(0, 8),
          ...(type !== 'choice' ? { type } : {}),
          prompt: q.prompt.trim(),
          options,
          // En las de ordenar la respuesta es el orden en que se guardan
          correctIndex: type === 'order' ? 0 : q.correctIndex,
          explanation: q.explanation ?? null,
          ...(q.retired ? { retired: true } : {}),
        };
      });
    }
    if (day.published && !day.title.trim())
      throw new BadRequestException(
        'Ponle un título al día antes de publicarlo.',
      );
    await this.days.save(day);
    return day;
  }

  async adminPhotos(id: string, status?: PhotoStatus) {
    const params: unknown[] = [id];
    let filter = '';
    if (status) {
      params.push(status);
      filter = 'AND p.status = $2';
    }
    return this.dataSource.query<unknown[]>(
      `SELECT p.id, p.url, p.caption, p.status, p.featured, p."createdAt", d."dayNumber", d.label,
              c.nombre AS comunidad, u."fullName" AS "uploadedBy"
         FROM fiesta_photos p
         JOIN fiesta_days d ON d.id = p."dayId"
         JOIN comunidades c ON c.id = p."comunidadId"
         LEFT JOIN "user" u ON u.id = p."userId"
        WHERE d."fiestaId" = $1 ${filter}
        ORDER BY (p.status = 'pending') DESC, p."createdAt" DESC
        LIMIT 500`,
      params,
    );
  }

  async adminSetPhotoStatus(photoId: string, status: PhotoStatus) {
    const res = await this.photos.update(
      { id: photoId },
      { status, reviewedAt: new Date() },
    );
    if (!res.affected) throw new NotFoundException('La foto no existe.');
    return { id: photoId, status };
  }

  async adminSetPhotoFeatured(photoId: string, featured: boolean) {
    const res = await this.photos.update({ id: photoId }, { featured });
    if (!res.affected) throw new NotFoundException('La foto no existe.');
    return { id: photoId, featured };
  }

  async adminDeletePhoto(photoId: string) {
    const photo = await this.photos.findOne({ where: { id: photoId } });
    if (!photo) throw new NotFoundException('La foto no existe.');
    await this.photos.delete(photoId);
    await deleteImageByPublicId(photo.publicId).catch((e: unknown) =>
      this.logger.warn(`No se borró de Cloudinary: ${String(e)}`),
    );
    return { deleted: true };
  }

  async adminLeads(q: LeadsQueryDto) {
    const params: unknown[] = [];
    const where: string[] = [`u."isActive" = true`];
    if (q.search?.trim()) {
      params.push(`%${q.search.trim()}%`);
      where.push(
        `(u."fullName" ILIKE $${params.length} OR u.email ILIKE $${params.length})`,
      );
    }
    if (q.comunidadId) {
      params.push(q.comunidadId);
      where.push(`u."comunidadId" = $${params.length}`);
    }
    if (q.onlyLeads) where.push(`u."isCommunityLead" = true`);
    return this.dataSource.query<unknown[]>(
      `SELECT u.id, u."fullName", u.email, u."isCommunityLead",
              c.id AS "comunidadId", c.nombre AS comunidad
         FROM "user" u LEFT JOIN comunidades c ON c.id = u."comunidadId"
        WHERE ${where.join(' AND ')}
        ORDER BY u."isCommunityLead" DESC, c.nombre NULLS LAST, u."fullName"
        LIMIT 60`,
      params,
    );
  }

  async adminSetLead(userId: string, lead: boolean) {
    const user = await this.loadUser(userId);
    if (lead && !user.comunidad)
      throw new BadRequestException(
        'Esta persona no tiene comunidad. Asígnale una antes de hacerla responsable.',
      );
    await this.users.update({ id: userId }, { isCommunityLead: lead });
    return { id: userId, isCommunityLead: lead };
  }
}
