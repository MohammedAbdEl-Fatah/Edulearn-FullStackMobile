import 'package:edulearn_mobile/core/errors/result.dart';
import 'package:edulearn_mobile/feature/course/domain/entity/course_list_item_entity.dart';

import '../repository/course_repository.dart';

class GetMyCourseTeacherUseCase {
  GetMyCourseTeacherUseCase({required this.repository});
  final CourseRepository repository;
  Future<Result<List<CourseListItemEntity>>> call() {
    return repository.getMyCourseTeacher();
  }
}
