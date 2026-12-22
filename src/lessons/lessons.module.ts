import { Module } from '@nestjs/common';
import { AuthModule } from 'src/auth/auth.module';
import { PointsModule } from 'src/points/points.module';
import {
  LessonsAdminController,
  LessonsController,
} from './lessons.controller';
import { LessonsService } from './lessons.service';

@Module({
  imports: [AuthModule, PointsModule],
  controllers: [LessonsController, LessonsAdminController],
  providers: [LessonsService],
})
export class LessonsModule {}
