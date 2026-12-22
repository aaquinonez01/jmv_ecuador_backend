import { Body, Controller, Get, Param, Post, UseGuards } from '@nestjs/common';
import { Throttle } from '@nestjs/throttler';
import { Auth } from 'src/auth/decorators/auth.decorator';
import { GetUser } from 'src/auth/decorators/get-user.decorator';
import { User } from 'src/auth/entities/user';
import { ValidRoles } from 'src/auth/interfaces/valid-roles.interface';
import { RealIpThrottlerGuard } from 'src/common/guards/real-ip-throttler.guard';
import { CompleteLessonDto } from './dto/lesson.dto';
import { LessonsService } from './lessons.service';

const MEMBER = [ValidRoles.ADMIN, ValidRoles.USER] as const;

// Formaciones interactivas de la web: el avance de cada joven
@Controller('formaciones')
export class LessonsController {
  constructor(private readonly lessons: LessonsService) {}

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
