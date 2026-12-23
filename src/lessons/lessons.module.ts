import { Module } from '@nestjs/common';
import { AuthModule } from 'src/auth/auth.module';
import { CommonModule } from 'src/common/common.module';
import { PointsModule } from 'src/points/points.module';
import {
  LessonsAdminController,
  LessonsCatalogAdminController,
  LessonsController,
} from './lessons.controller';
import { LessonsCatalogService } from './lessons.catalog.service';
import { LessonsService } from './lessons.service';

@Module({
  imports: [AuthModule, PointsModule, CommonModule],
  controllers: [
    LessonsController,
    LessonsAdminController,
    LessonsCatalogAdminController,
  ],
  providers: [LessonsService, LessonsCatalogService],
})
export class LessonsModule {}
