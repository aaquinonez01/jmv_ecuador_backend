import { IsInt, Max, Min } from 'class-validator';

export class CompleteLessonDto {
  /** Aciertos en el juego final («¿Fiel o herejía?») */
  @IsInt()
  @Min(0)
  @Max(50)
  score!: number;

  @IsInt()
  @Min(0)
  @Max(50)
  total!: number;
}
