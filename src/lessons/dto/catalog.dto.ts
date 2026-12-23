import { PartialType } from '@nestjs/mapped-types';
import {
  ArrayMaxSize,
  IsArray,
  IsBoolean,
  IsIn,
  IsInt,
  IsOptional,
  IsString,
  IsUUID,
  Matches,
  Max,
  MaxLength,
  Min,
  ValidateIf,
} from 'class-validator';
import { FORMATION_AXES } from 'src/formation/entities/formation.entities';

export const LESSON_STATUSES = ['borrador', 'pronto', 'publicada'] as const;
export type LessonStatus = (typeof LESSON_STATUSES)[number];

const SLUG = /^[a-z0-9]+(?:-[a-z0-9]+)*$/;
const SLUG_MSG =
  'Usa solo minúsculas, números y guiones (p. ej. «ruta-mariana»).';

/** Una ruta (subcategoría) dentro de un eje formativo */
export class CreateRouteDto {
  @Matches(SLUG, { message: SLUG_MSG })
  @MaxLength(60)
  slug!: string;

  @IsIn(FORMATION_AXES, {
    message: 'Elige uno de los cinco ejes formativos.',
  })
  axis!: string;

  @IsString()
  @MaxLength(120)
  name!: string;

  @IsOptional()
  @IsString()
  @MaxLength(160)
  motto?: string | null;

  @IsOptional()
  @IsString()
  @MaxLength(160)
  subtitle?: string | null;

  @IsOptional()
  @IsString()
  @MaxLength(2000)
  description?: string | null;

  /** Cómo se llama cada estación: «Estación», «Dogma», «Virtud»… */
  @IsOptional()
  @IsString()
  @MaxLength(30)
  stationWord?: string;

  @IsOptional()
  @IsInt()
  @Min(0)
  @Max(10000)
  displayOrder?: number;

  @IsOptional()
  @IsBoolean()
  published?: boolean;
}

export class UpdateRouteDto extends PartialType(CreateRouteDto) {}

/** Una formación (estación de una ruta). Su contenido interactivo vive en la web */
export class CreateLessonDto {
  @Matches(SLUG, { message: SLUG_MSG })
  @MaxLength(60)
  slug!: string;

  @IsOptional()
  @ValidateIf((_, v) => v !== null)
  @IsUUID()
  routeId?: string | null;

  @IsOptional()
  @IsInt()
  @Min(0)
  @Max(10000)
  displayOrder?: number;

  @IsString()
  @MaxLength(160)
  title!: string;

  @IsOptional()
  @IsString()
  @MaxLength(160)
  keyword?: string | null;

  /** Etiqueta de la estación, p. ej. el nombre del dogma */
  @IsOptional()
  @IsString()
  @MaxLength(120)
  label?: string | null;

  /** Nota breve, p. ej. cuándo se proclamó */
  @IsOptional()
  @IsString()
  @MaxLength(160)
  note?: string | null;

  @IsOptional()
  @IsString()
  @MaxLength(80)
  feast?: string | null;

  @IsOptional()
  @IsString()
  @MaxLength(300)
  hook?: string | null;

  @IsOptional()
  @IsArray()
  @ArrayMaxSize(6)
  @IsString({ each: true })
  @MaxLength(80, { each: true })
  includes?: string[];

  @IsOptional()
  @IsString()
  @MaxLength(16)
  emoji?: string | null;

  @IsOptional()
  @IsIn(LESSON_STATUSES)
  status?: LessonStatus;

  /** Vacío: usa la regla general de puntos */
  @IsOptional()
  @ValidateIf((_, v) => v !== null)
  @IsInt()
  @Min(0)
  @Max(500)
  points?: number | null;
}

export class UpdateLessonDto extends PartialType(CreateLessonDto) {}
