import 'package:edulearn_mobile/core/errors/result.dart';
import 'package:edulearn_mobile/feature/course/domain/entity/course_entity.dart';
import 'package:edulearn_mobile/feature/course/domain/params/create_course_params.dart';
import 'package:edulearn_mobile/feature/course/domain/repository/course_repository.dart';

class CreateCourseUseCase {
  final CourseRepository repository;

  CreateCourseUseCase({required this.repository});

  Future<Result<CourseEntity>> call({
    required CreateCourseParams params,
  }) async {
    return await repository.createCourse(params: params);
  }
}
