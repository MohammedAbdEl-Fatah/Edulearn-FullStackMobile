import 'package:edulearn_mobile/feature/course/domain/repository/course_repository.dart';

import '../../../../core/errors/result.dart';
import '../params/edit_course_params.dart';

class EditCourseUseCase {
  final CourseRepository repository;

  EditCourseUseCase({required this.repository});
  Future<Result<Map<String, dynamic>>> call({required EditCourseParams params}) =>
      repository.editCourse(params: params);
}
