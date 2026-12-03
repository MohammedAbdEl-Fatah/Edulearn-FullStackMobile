import 'package:edulearn_mobile/core/errors/result.dart';
import 'package:edulearn_mobile/feature/course/domain/repository/course_repository.dart';

import '../entity/delete_course_entity.dart';

class DeleteCourseUseCase {
  final CourseRepository repository;

  DeleteCourseUseCase({required this.repository});
  Future<Result<DeleteCourseEntity>> call({required String id}) {
    return repository.deleteCourse(id: id);
  }
}
