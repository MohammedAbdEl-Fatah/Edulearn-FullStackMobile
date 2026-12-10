import 'package:edulearn_mobile/core/errors/result.dart';
import 'package:edulearn_mobile/feature/course/domain/entity/course_entity.dart';
import 'package:edulearn_mobile/feature/course/domain/entity/course_list_item_entity.dart';
import 'package:edulearn_mobile/feature/course/domain/entity/delete_course_entity.dart';
import 'package:edulearn_mobile/feature/course/domain/params/create_course_params.dart';
import 'package:edulearn_mobile/feature/course/domain/params/edit_course_params.dart';

abstract class CourseRepository {
  //teacher
  Future<Result<List<CourseListItemEntity>>> getMyCourseTeacher();
  Future<Result<CourseEntity>> createCourse({
    required CreateCourseParams params,
  });
  Future<Result<Map<String, dynamic>>> editCourse({
    required EditCourseParams params,
  });
  Future<Result<DeleteCourseEntity>> deleteCourse({required String id});
  //TODO:in new version add discount
  //student
  //tODO:implement fetch data for student
  Future<Result<List<CourseListItemEntity>>> getMyCourseStudent();
}
