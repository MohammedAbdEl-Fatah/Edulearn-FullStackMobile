import 'package:edulearn_mobile/core/errors/result.dart';
import 'package:edulearn_mobile/feature/course/data/datasources/course_remote_data_source.dart';
import 'package:edulearn_mobile/feature/course/domain/entity/course_entity.dart';
import 'package:edulearn_mobile/feature/course/domain/entity/course_list_item_entity.dart';
import 'package:edulearn_mobile/feature/course/domain/entity/delete_course_entity.dart';
import 'package:edulearn_mobile/feature/course/domain/params/create_course_params.dart';
import 'package:edulearn_mobile/feature/course/domain/repository/course_repository.dart';

import '../../domain/params/edit_course_params.dart';

class CourseRepositoryImpl implements CourseRepository {
  final CourseRemoteDataSource remoteDataSource;

  CourseRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Result<CourseEntity>> createCourse({
    required CreateCourseParams params,
  }) async {
    final result = await remoteDataSource.createCourse(params: params);
    return result.fold((failure) => Failed(failure), (model) => Success(model));
  }

  @override
  Future<Result<Map<String, dynamic>>> editCourse({
    required EditCourseParams params,
  }) async {
    final result = await remoteDataSource.editCourse(params: params);
    return result.fold((failure) => Failed(failure), (model) => Success(model));
  }

  @override
  Future<Result<List<CourseListItemEntity>>> getMyCourseStudent() {
    // TODO: implement getMyCourseStudent
    throw UnimplementedError();
  }

  @override
  Future<Result<List<CourseListItemEntity>>> getMyCourseTeacher() async {
    final result = await remoteDataSource.getMyCourseTeacher();
    return result.fold((failure) => Failed(failure), (model) => Success(model));
  }

  @override
  Future<Result<DeleteCourseEntity>> deleteCourse({required String id}) async {
    final result = await remoteDataSource.deleteCourse(id: id);
    return result.fold((failure) => Failed(failure), (model) => Success(model));
  }
}
