import 'package:edulearn_mobile/core/errors/result.dart';
import 'package:edulearn_mobile/feature/course/data/model/create_course_model.dart';
import 'package:edulearn_mobile/feature/course/domain/params/create_course_params.dart';

import '../../domain/params/edit_course_params.dart';
import '../model/course_list_item_model.dart';
import '../model/delete_course_model.dart';

abstract class CourseRemoteDataSource {
  Future<Result<CreateCourseModel>> createCourse({
    required CreateCourseParams params,
  });
  Future<Result<Map<String, dynamic>>> editCourse({required EditCourseParams params});
  Future<Result<DeleteCourseModel>> deleteCourse({required String id});
  Future<Result<List<CourseListItemModel>>> getMyCourseTeacher();
}
