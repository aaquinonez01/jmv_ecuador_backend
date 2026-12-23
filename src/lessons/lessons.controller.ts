import {
  Body,
  Controller,
  Delete,
  Get,
  Param,
  ParseUUIDPipe,
  Patch,
  Post,
  UseGuards,
} from '@nestjs/common';
import { Throttle } from '@nestjs/throttler';
import { Auth } from 'src/auth/decorators/auth.decorator';
import { GetUser } from 'src/auth/decorators/get-user.decorator';
import { User } from 'src/auth/entities/user';
import { ValidRoles } from 'src/auth/interfaces/valid-roles.interface';
import { RealIpThrottlerGuard } from 'src/common/guards/real-ip-throttler.guard';
import {
  CreateLessonDto,
  CreateRouteDto,
  UpdateLessonDto,
  UpdateRouteDto,
} from './dto/catalog.dto';
import { CompleteLessonDto } from './dto/lesson.dto';
import { LessonsCatalogService } from './lessons.catalog.service';
import { LessonsService } from './lessons.service';

const MEMBER = [ValidRoles.ADMIN, ValidRoles.USER] as const;

// Formaciones interactivas de la web: el avance de cada joven
@Controller('formaciones')
export class LessonsController {
  constructor(
    private readonly lessons: LessonsService,
    private readonly catalog: LessonsCatalogService,
  ) {}

  /** Público: rutas publicadas con sus estaciones (la web lo cachea) */
  @Get('catalogo')
  publicCatalog() {
    return this.catalog.publicCatalog();
  }

  @Get(':slug/mine')
  @Auth(...MEMBER)
  mine(@Param('slug') slug: string, @GetUser() user: User) {
    return this.lessons.mine(slug, user.id!);
  }

  @Post(':slug/complete')
  @Auth(...MEMBER)
  @UseGuards(RealIpThrottlerGuard)
  @Throttle({ default: { limit: 10, ttl: 60_000 } })
  complete(
    @Param('slug') slug: string,
    @GetUser() user: User,
    @Body() dto: CompleteLessonDto,
  ) {
    return this.lessons.complete(slug, user.id!, dto);
  }
}

@Controller('admin/formaciones-interactivas')
@Auth(ValidRoles.ADMIN)
export class LessonsAdminController {
  constructor(private readonly lessons: LessonsService) {}

  @Get()
  list() {
    return this.lessons.list();
  }

  @Get(':slug')
  stats(@Param('slug') slug: string) {
    return this.lessons.stats(slug);
  }
}

// Admin: rutas (por eje) y formaciones de la Ruta
@Controller('admin/formaciones-catalogo')
@Auth(ValidRoles.ADMIN)
export class LessonsCatalogAdminController {
  constructor(private readonly catalog: LessonsCatalogService) {}

  @Get()
  all() {
    return this.catalog.adminCatalog();
  }

  @Post('rutas')
  createRoute(@Body() dto: CreateRouteDto) {
    return this.catalog.createRoute(dto);
  }

  @Patch('rutas/:id')
  updateRoute(
    @Param('id', ParseUUIDPipe) id: string,
    @Body() dto: UpdateRouteDto,
  ) {
    return this.catalog.updateRoute(id, dto);
  }

  @Delete('rutas/:id')
  deleteRoute(@Param('id', ParseUUIDPipe) id: string) {
    return this.catalog.deleteRoute(id);
  }

  @Post('formaciones')
  createLesson(@Body() dto: CreateLessonDto) {
    return this.catalog.createLesson(dto);
  }

  @Patch('formaciones/:slug')
  updateLesson(@Param('slug') slug: string, @Body() dto: UpdateLessonDto) {
    return this.catalog.updateLesson(slug, dto);
  }

  @Delete('formaciones/:slug')
  deleteLesson(@Param('slug') slug: string) {
    return this.catalog.deleteLesson(slug);
  }
}
