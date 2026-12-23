import {
  BadRequestException,
  ConflictException,
  Injectable,
  NotFoundException,
} from '@nestjs/common';
import { DataSource } from 'typeorm';
import { RevalidationService } from 'src/common/revalidation/revalidation.service';
import {
  CreateLessonDto,
  CreateRouteDto,
  UpdateLessonDto,
  UpdateRouteDto,
} from './dto/catalog.dto';

// Catálogo de formaciones interactivas: rutas (por eje) y sus estaciones.
// La web lo lee con el tag de abajo; cada cambio desde el admin lo invalida.
export const LESSONS_TAGS = ['formaciones_interactivas'];

const ROUTE_COLS = [
  'slug',
  'axis',
  'name',
  'motto',
  'subtitle',
  'description',
  'stationWord',
  'displayOrder',
  'published',
] as const;
const LESSON_COLS = [
  'routeId',
  'displayOrder',
  'title',
  'keyword',
  'label',
  'note',
  'feast',
  'hook',
  'includes',
  'emoji',
  'status',
  'points',
] as const;

const ROUTE_SELECT = `r.id, r.slug, r.axis, r.name, r.motto, r.subtitle, r.description, r."stationWord", r."displayOrder", r.published`;
const LESSON_SELECT = `l.slug, l."routeId", l."displayOrder", l.title, l.keyword, l.label, l.note, l.feast, l.hook, l.includes, l.emoji, l.status, l.points`;

export interface LessonRow {
  slug: string;
  routeId: string | null;
  displayOrder: number;
  title: string;
  keyword: string | null;
  label: string | null;
  note: string | null;
  feast: string | null;
  hook: string | null;
  includes: string[];
  emoji: string | null;
  status: 'borrador' | 'pronto' | 'publicada';
  points: number | null;
}

export interface RouteRow {
  id: string;
  slug: string;
  axis: string;
  name: string;
  motto: string | null;
  subtitle: string | null;
  description: string | null;
  stationWord: string;
  displayOrder: number;
  published: boolean;
}

@Injectable()
export class LessonsCatalogService {
  constructor(
    private readonly dataSource: DataSource,
    private readonly revalidation: RevalidationService,
  ) {}

  /** Una formación por su slug (cualquier estado) */
  async lesson(slug: string): Promise<LessonRow | null> {
    const [row]: LessonRow[] = await this.dataSource.query(
      `SELECT ${LESSON_SELECT} FROM lessons l WHERE l.slug = $1`,
      [slug],
    );
    return row ?? null;
  }

  /** Público: rutas publicadas con sus estaciones visibles (próximamente o publicadas) */
  async publicCatalog() {
    const routes: RouteRow[] = await this.dataSource.query(
      `SELECT ${ROUTE_SELECT} FROM lesson_routes r WHERE r.published ORDER BY r."displayOrder", r.name`,
    );
    const lessons: LessonRow[] = await this.dataSource.query(
      `SELECT ${LESSON_SELECT} FROM lessons l
        JOIN lesson_routes r ON r.id = l."routeId" AND r.published
        WHERE l.status IN ('pronto', 'publicada')
        ORDER BY l."displayOrder", l.title`,
    );
    return {
      routes: routes.map((r) => ({
        ...r,
        lessons: lessons
          .filter((l) => l.routeId === r.id)
          .map((l) => ({ ...l, routeId: undefined })),
      })),
    };
  }

  /** Admin: todo, incluidos borradores y formaciones sin ruta */
  async adminCatalog() {
    const routes: RouteRow[] = await this.dataSource.query(
      `SELECT ${ROUTE_SELECT} FROM lesson_routes r ORDER BY r."displayOrder", r.name`,
    );
    const lessons: (LessonRow & { completions: number })[] =
      await this.dataSource.query(
        `SELECT ${LESSON_SELECT}, (SELECT COUNT(*)::int FROM lesson_progress p WHERE p.slug = l.slug) AS completions
         FROM lessons l ORDER BY l."displayOrder", l.title`,
      );
    return { routes, lessons };
  }

  /* ── Rutas ── */

  async createRoute(dto: CreateRouteDto) {
    await this.ensureRouteSlugFree(dto.slug);
    const cols = ROUTE_COLS.filter((c) => dto[c] !== undefined);
    const [row]: RouteRow[] = await this.dataSource.query(
      `INSERT INTO lesson_routes (${cols.map((c) => `"${c}"`).join(', ')})
       VALUES (${cols.map((_, i) => `$${i + 1}`).join(', ')})
       RETURNING id`,
      cols.map((c) => dto[c]),
    );
    this.changed();
    return row;
  }

  async updateRoute(id: string, dto: UpdateRouteDto) {
    await this.routeOr404(id);
    if (dto.slug) await this.ensureRouteSlugFree(dto.slug, id);
    await this.update('lesson_routes', 'id', id, ROUTE_COLS, dto);
    this.changed();
    return { ok: true };
  }

  async deleteRoute(id: string) {
    await this.routeOr404(id);
    // Sus formaciones quedan sin ruta (ON DELETE SET NULL); no se pierde el avance
    await this.dataSource.query(`DELETE FROM lesson_routes WHERE id = $1`, [
      id,
    ]);
    this.changed();
    return { ok: true };
  }

  /* ── Formaciones ── */

  async createLesson(dto: CreateLessonDto) {
    if (await this.lesson(dto.slug))
      throw new ConflictException('Ya existe una formación con ese slug.');
    if (dto.routeId) await this.routeOr404(dto.routeId);
    const cols = [
      'slug',
      ...LESSON_COLS.filter((c) => dto[c] !== undefined),
    ] as const;
    const values = cols.map((c) =>
      c === 'includes'
        ? JSON.stringify(dto.includes ?? [])
        : (dto as unknown as Record<string, unknown>)[c],
    );
    await this.dataSource.query(
      `INSERT INTO lessons (${cols.map((c) => `"${c}"`).join(', ')}) VALUES (${cols.map((_, i) => `$${i + 1}`).join(', ')})`,
      values,
    );
    this.changed();
    return { slug: dto.slug };
  }

  async updateLesson(slug: string, dto: UpdateLessonDto) {
    if (!(await this.lesson(slug)))
      throw new NotFoundException('No encontramos esa formación.');
    if (dto.slug && dto.slug !== slug)
      throw new BadRequestException(
        'El slug de una formación no se puede cambiar: es el que la une con su contenido y con el avance de los jóvenes.',
      );
    if (dto.routeId) await this.routeOr404(dto.routeId);
    await this.update('lessons', 'slug', slug, LESSON_COLS, dto);
    this.changed();
    return { ok: true };
  }

  async deleteLesson(slug: string) {
    if (!(await this.lesson(slug)))
      throw new NotFoundException('No encontramos esa formación.');
    const [{ n }]: { n: number }[] = await this.dataSource.query(
      `SELECT COUNT(*)::int AS n FROM lesson_progress WHERE slug = $1`,
      [slug],
    );
    if (n > 0)
      throw new ConflictException(
        `${n === 1 ? 'Un joven ya la completó' : `${n} jóvenes ya la completaron`}: en vez de borrarla, pásala a «borrador».`,
      );
    await this.dataSource.query(`DELETE FROM lessons WHERE slug = $1`, [slug]);
    this.changed();
    return { ok: true };
  }

  /* ── Ayudas ── */

  private async update(
    table: string,
    key: string,
    id: string,
    allowed: readonly string[],
    dto: object,
  ) {
    const d = dto as Record<string, unknown>;
    const cols = allowed.filter((c) => d[c] !== undefined);
    if (cols.length === 0) return;
    const sets = cols.map((c, i) => `"${c}" = $${i + 2}`).join(', ');
    const values = cols.map((c) =>
      c === 'includes' ? JSON.stringify(d[c] ?? []) : d[c],
    );
    await this.dataSource.query(
      `UPDATE ${table} SET ${sets}, "updatedAt" = now() WHERE "${key}" = $1`,
      [id, ...values],
    );
  }

  private async routeOr404(id: string) {
    const [row]: { id: string }[] = await this.dataSource.query(
      `SELECT id FROM lesson_routes WHERE id = $1`,
      [id],
    );
    if (!row) throw new NotFoundException('No encontramos esa ruta.');
  }

  private async ensureRouteSlugFree(slug: string, exceptId?: string) {
    const [row]: { id: string }[] = await this.dataSource.query(
      `SELECT id FROM lesson_routes WHERE slug = $1`,
      [slug],
    );
    if (row && row.id !== exceptId)
      throw new ConflictException('Ya existe una ruta con ese slug.');
  }

  private changed() {
    void this.revalidation.revalidate(LESSONS_TAGS);
  }
}
