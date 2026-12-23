import {
  BadRequestException,
  Injectable,
  NotFoundException,
} from '@nestjs/common';
import { DataSource } from 'typeorm';
import { PointsService } from 'src/points/points.service';
import { CompleteLessonDto } from './dto/lesson.dto';
import { LessonsCatalogService } from './lessons.catalog.service';

const DEFAULT_LESSON_POINTS = 20;

@Injectable()
export class LessonsService {
  constructor(
    private readonly dataSource: DataSource,
    private readonly points: PointsService,
    private readonly catalog: LessonsCatalogService,
  ) {}

  /** La formación del catálogo; `publicada`: exige que esté publicada (para completarla) */
  private async lesson(slug: string, publicada = false) {
    const l = await this.catalog.lesson(slug);
    if (!l || (publicada && l.status !== 'publicada'))
      throw new NotFoundException('No encontramos esa formación.');
    return l;
  }

  async mine(slug: string, userId: string) {
    await this.lesson(slug);
    const [row]: { score: number; total: number; points: number }[] =
      await this.dataSource.query(
        `SELECT score, total, points FROM lesson_progress WHERE slug = $1 AND "userId" = $2`,
        [slug, userId],
      );
    return {
      done: Boolean(row),
      score: row?.score ?? 0,
      total: row?.total ?? 0,
    };
  }

  /** La termina: guarda su mejor puntaje y da los puntos una sola vez */
  async complete(slug: string, userId: string, dto: CompleteLessonDto) {
    const lesson = await this.lesson(slug, true);
    if (dto.score > dto.total)
      throw new BadRequestException('Puntaje no válido.');
    const [old]: { points: number; score: number }[] =
      await this.dataSource.query(
        `SELECT points, score FROM lesson_progress WHERE slug = $1 AND "userId" = $2`,
        [slug, userId],
      );
    let awarded = 0;
    if (!old?.points) {
      const values = await this.points.ruleValues();
      awarded = await this.points.award({
        userId,
        amount:
          lesson.points ??
          values.formacion_interactiva ??
          DEFAULT_LESSON_POINTS,
        reason: 'training',
        description: `Formación: ${lesson.title}`,
      });
    }
    await this.dataSource.query(
      `INSERT INTO lesson_progress (slug, "userId", score, total, points)
       VALUES ($1, $2, $3, $4, $5)
       ON CONFLICT (slug, "userId") DO UPDATE
         SET score = GREATEST(lesson_progress.score, EXCLUDED.score),
             total = EXCLUDED.total,
             points = GREATEST(lesson_progress.points, EXCLUDED.points),
             "updatedAt" = now()`,
      [slug, userId, dto.score, dto.total, awarded],
    );
    return { done: true, points: awarded };
  }

  /** Admin: cuántos la completaron, por comunidad, y la lista */
  async stats(slug: string) {
    const lesson = await this.lesson(slug);
    const comunidades: { comunidad: string | null; n: number }[] =
      await this.dataSource.query(
        `SELECT c.nombre AS comunidad, COUNT(*)::int AS n
           FROM lesson_progress p
           JOIN "user" u ON u.id = p."userId"
           LEFT JOIN comunidades c ON c.id = u."comunidadId"
          WHERE p.slug = $1
          GROUP BY c.nombre
          ORDER BY n DESC, comunidad`,
        [slug],
      );
    const people: unknown[] = await this.dataSource.query(
      `SELECT u."fullName", u.email, c.nombre AS comunidad, p.score, p.total, p."completedAt"
         FROM lesson_progress p
         JOIN "user" u ON u.id = p."userId"
         LEFT JOIN comunidades c ON c.id = u."comunidadId"
        WHERE p.slug = $1
        ORDER BY p."completedAt" DESC
        LIMIT 1000`,
      [slug],
    );
    return {
      slug,
      title: lesson.title,
      total: comunidades.reduce((s, c) => s + c.n, 0),
      comunidades,
      people,
    };
  }

  /** Admin: las formaciones para elegir en las estadísticas */
  async list() {
    const { lessons } = await this.catalog.adminCatalog();
    return lessons
      .filter((l) => l.status === 'publicada')
      .map((l) => ({ slug: l.slug, title: l.title }));
  }
}
