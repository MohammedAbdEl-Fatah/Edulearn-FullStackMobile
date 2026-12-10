import 'package:edulearn_mobile/feature/course/domain/repository/course_repository.dart';

import '../../../../core/errors/result.dart';

class EditCourseUseCase {
  final CourseRepository repository;

  EditCourseUseCase({required this.repository});
  Future<Result<String>> call({required String id}) =>
      repository.editCourse(id: id);
}
