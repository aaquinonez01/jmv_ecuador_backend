import { Transform, Type } from 'class-transformer';
import {
  ArrayMaxSize,
  ArrayMinSize,
  IsArray,
  IsBoolean,
  IsDateString,
  IsIn,
  IsInt,
  IsOptional,
  IsString,
  IsUUID,
  Matches,
  Max,
  MaxLength,
  Min,
  MinLength,
  ValidateIf,
  ValidateNested,
} from 'class-validator';
import {
  DAY_TYPES,
  FIESTA_MODES,
  PHOTO_STATUS,
  QUESTION_TYPES,
  REACTIONS,
  SYMBOL_KINDS,
  type DayType,
  type FiestaMode,
  type QuestionType,
  type PhotoStatus,
  type Reaction,
  type SymbolKind,
} from '../entities/fiesta.entities';

const trimOrNull = ({ value }: { value: unknown }) =>
  typeof value === 'string' ? value.trim() || null : value;

export class AnswersDto {
  /**
   * Una respuesta por pregunta: el índice elegido (0-9) o, en las de ordenar,
   * los textos en el orden elegido. El servicio revisa cada una según su tipo.
   */
  @IsArray()
  @ArrayMaxSize(20)
  answers!: (number | string[])[];

  /** Las preguntas que se respondieron (cuando el día las sortea de un banco) */
  @IsOptional()
  @IsArray()
  @ArrayMaxSize(20)
  @IsString({ each: true })
  @MaxLength(40, { each: true })
  questionIds?: string[];
}

/** Estrella de orar: marca que rezó y, si quiere, guarda su diario (privado) */
export class PrayerDto {
  @IsOptional()
  @IsString()
  @MaxLength(4000)
  @Transform(trimOrNull)
  journal?: string | null;
}

export class ModeDto {
  @IsIn(FIESTA_MODES)
  mode!: FiestaMode;
}

export class ReactDto {
  @IsIn(REACTIONS)
  emoji!: Reaction;
}

export class PhotoUploadDto {
  @IsOptional()
  @IsString()
  @MaxLength(200)
  @Transform(trimOrNull)
  caption?: string | null;
}

// ── Admin ──

export class UpdateFiestaDto {
  @IsOptional()
  @IsString()
  @MinLength(3)
  @MaxLength(120)
  title?: string;

  @IsOptional()
  @IsString()
  @MaxLength(200)
  @Transform(trimOrNull)
  subtitle?: string | null;

  @IsOptional()
  @IsString()
  @MaxLength(4000)
  @Transform(trimOrNull)
  intro?: string | null;

  @IsOptional()
  @IsString()
  @MaxLength(20000)
  @Transform(trimOrNull)
  dailyPrayers?: string | null;

  @IsOptional()
  @IsDateString()
  feastDate?: string;

  @IsOptional()
  @IsBoolean()
  published?: boolean;

  @IsOptional()
  @IsBoolean()
  earlyPhotos?: boolean;

  @IsOptional()
  @IsBoolean()
  recapPublic?: boolean;

  /** Horario para subir fotos (hora de Ecuador). null = sin horario */
  @IsOptional()
  @ValidateIf((o: UpdateFiestaDto) => o.photoStartHour !== null)
  @IsInt()
  @Min(0)
  @Max(23)
  photoStartHour?: number | null;

  @IsOptional()
  @ValidateIf((o: UpdateFiestaDto) => o.photoEndHour !== null)
  @IsInt()
  @Min(1)
  @Max(24)
  photoEndHour?: number | null;

  @IsOptional()
  @IsIn(SYMBOL_KINDS)
  symbolKind?: SymbolKind;

  @IsOptional()
  @IsString()
  @MaxLength(80)
  @Transform(trimOrNull)
  symbolName?: string | null;

  @IsOptional()
  @IsString()
  @MaxLength(500)
  @Transform(trimOrNull)
  symbolImage?: string | null;

  @IsOptional()
  @IsString()
  @MaxLength(40)
  @Transform(trimOrNull)
  pieceWord?: string | null;

  @IsOptional()
  @IsString()
  @MaxLength(40)
  @Transform(trimOrNull)
  piecesWord?: string | null;

  /** Recorrer los días en orden */
  @IsOptional()
  @IsBoolean()
  sequential?: boolean;

  /** Abrir todos los días ya, sin esperar su fecha */
  @IsOptional()
  @IsBoolean()
  openAll?: boolean;
}

export class CreateFiestaDto {
  @IsString()
  @MinLength(3)
  @MaxLength(120)
  title!: string;

  /** Va en la dirección: /fiestas/adviento */
  @Matches(/^[a-z0-9]+(-[a-z0-9]+)*$/, {
    message:
      'La dirección solo lleva minúsculas sin tildes, números y guiones.',
  })
  @MinLength(3)
  @MaxLength(60)
  slug!: string;

  @IsDateString()
  feastDate!: string;

  @IsIn(SYMBOL_KINDS)
  symbolKind!: SymbolKind;
}

export class CreateDayDto {
  @IsDateString()
  date!: string;

  @IsString()
  @MinLength(1)
  @MaxLength(40)
  label!: string;
}

export class QuestionDto {
  @IsOptional()
  @IsString()
  @MaxLength(40)
  id?: string;

  @IsOptional()
  @IsIn(QUESTION_TYPES)
  type?: QuestionType;

  @IsString()
  @MinLength(3)
  @MaxLength(400)
  prompt!: string;

  @IsArray()
  @ArrayMinSize(2)
  @ArrayMaxSize(6)
  @IsString({ each: true })
  @MaxLength(200, { each: true })
  options!: string[];

  @IsInt()
  @Min(0)
  @Max(5)
  correctIndex!: number;

  @IsOptional()
  @IsBoolean()
  retired?: boolean;

  @IsOptional()
  @IsString()
  @MaxLength(600)
  @Transform(trimOrNull)
  explanation?: string | null;
}

export class UpdateDayDto {
  @IsOptional()
  @IsDateString()
  date?: string;

  @IsOptional()
  @IsString()
  @MinLength(1)
  @MaxLength(40)
  label?: string;

  @IsOptional()
  @IsString()
  @MaxLength(200)
  title?: string;

  @IsOptional()
  @IsString()
  @MaxLength(30)
  piece?: string;

  @IsOptional()
  @IsString()
  @MaxLength(80)
  @Transform(trimOrNull)
  pieceName?: string | null;

  @IsOptional()
  @IsString()
  @MaxLength(500)
  @Transform(trimOrNull)
  layerImage?: string | null;

  @IsOptional()
  @IsString()
  @MaxLength(20000)
  @Transform(trimOrNull)
  theme?: string | null;

  @IsOptional()
  @IsString()
  @MaxLength(10000)
  @Transform(trimOrNull)
  prayer?: string | null;

  @IsOptional()
  @IsString()
  @MaxLength(2000)
  @Transform(trimOrNull)
  purpose?: string | null;

  @IsOptional()
  @IsString()
  @MaxLength(300)
  @Transform(trimOrNull)
  source?: string | null;

  @IsOptional()
  @IsArray()
  @ArrayMaxSize(40)
  @ValidateNested({ each: true })
  @Type(() => QuestionDto)
  questions?: QuestionDto[];

  @IsOptional()
  @IsBoolean()
  openNow?: boolean;

  @IsOptional()
  @IsString()
  @MaxLength(20)
  @Transform(trimOrNull)
  stage?: string | null;

  @IsOptional()
  @IsIn(DAY_TYPES)
  dayType?: DayType;

  @IsOptional()
  @IsString()
  @MaxLength(600)
  @Transform(trimOrNull)
  journalPrompt?: string | null;

  @IsOptional()
  @IsString()
  @MaxLength(400)
  @Transform(trimOrNull)
  teaser?: string | null;

  @IsOptional()
  @IsString()
  @MaxLength(16)
  @Transform(trimOrNull)
  pieceIcon?: string | null;

  @IsOptional()
  @IsString()
  @MaxLength(600)
  @Transform(trimOrNull)
  photoChallenge?: string | null;

  @IsOptional()
  @IsString()
  @MaxLength(8000)
  @Transform(trimOrNull)
  dialogue?: string | null;

  @IsOptional()
  @IsString()
  @MaxLength(1200)
  @Transform(trimOrNull)
  pillars?: string | null;

  @IsOptional()
  @IsString()
  @MaxLength(30)
  @Transform(trimOrNull)
  gesture?: string | null;

  /** Cuántas le tocan a cada persona (sorteadas); null = todas */
  @IsOptional()
  @IsInt()
  @Min(1)
  @Max(20)
  quizSize?: number | null;

  @IsOptional()
  @IsBoolean()
  published?: boolean;
}

/** Admin: modalidad de una comunidad y permiso especial para subir fotos */
export class CommunityModeDto {
  @IsOptional()
  @IsIn(FIESTA_MODES)
  mode?: FiestaMode;

  /** true: puede subir fotos fuera del horario durante 24 horas */
  @IsOptional()
  @IsBoolean()
  open?: boolean;
}

export class PhotoStatusDto {
  @IsIn(PHOTO_STATUS)
  status!: PhotoStatus;
}

/** Admin: mostrar o no una foto del mural en el recuerdo de la portada */
export class PhotoFeaturedDto {
  @IsBoolean()
  featured!: boolean;
}

/** Navidad: el regalo para el Niño (uno de la lista o escrito por la persona) */
export class GiftDto {
  @IsOptional()
  @IsString()
  @MaxLength(40)
  presetId?: string;

  @IsOptional()
  @IsString()
  @MaxLength(120)
  text?: string;
}

export class PhotosQueryDto {
  @IsOptional()
  @IsIn(PHOTO_STATUS)
  status?: PhotoStatus;
}

export class LeadsQueryDto {
  @IsOptional()
  @IsString()
  @MaxLength(80)
  search?: string;

  @IsOptional()
  @IsUUID()
  comunidadId?: string;

  @IsOptional()
  @Transform(({ value }) => value === 'true' || value === true)
  @IsBoolean()
  onlyLeads?: boolean;
}

export class LeadDto {
  @IsBoolean()
  lead!: boolean;
}
