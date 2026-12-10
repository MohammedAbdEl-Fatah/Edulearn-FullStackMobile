import 'package:dio/dio.dart';
import 'package:edulearn_mobile/core/errors/result.dart';
import 'package:edulearn_mobile/core/network/api_service.dart';
import 'package:edulearn_mobile/core/network/end_piont_api.dart';
import 'package:edulearn_mobile/core/storage/secure_storage.dart';
import 'package:edulearn_mobile/feature/course/data/model/course_list_item_model.dart';
import 'package:edulearn_mobile/feature/course/data/model/create_course_model.dart';
import 'package:edulearn_mobile/feature/course/data/model/delete_course_model.dart';
import 'package:edulearn_mobile/feature/course/domain/params/create_course_params.dart';
import 'package:edulearn_mobile/feature/course/domain/params/edit_course_params.dart';
import 'course_remote_data_source.dart';

class CourseRemoteDataSourceImpl implements CourseRemoteDataSource {
  final ApiService _apiService;

  CourseRemoteDataSourceImpl({required ApiService apiService})
    : _apiService = apiService;

  @override
  Future<Result<CreateCourseModel>> createCourse({
    required CreateCourseParams params,
  }) async {
    final formData = FormData.fromMap({
      'title': params.title,
      'description': params.description,
      'price': params.price,
      'discount': params.discount,
      'category': params.category.value,
      if (params.dateDiscountFrom != null)
        'discountStartDate': params.dateDiscountFrom,
      if (params.dateDiscountTo != null)
        'discountEndDate': params.dateDiscountTo,
      'thumbnail': await MultipartFile.fromFile(
        params.thumbnail.path,
        filename: params.thumbnail.path.split('/').last,
      ),
    });

    return _apiService.upload<CreateCourseModel>(
      path: CourseEndPoint.createCourse,
      formData: formData,
      parser: (json) =>
          CreateCourseModel.fromJson(json as Map<String, dynamic>),
    );
  }

  @override
  Future<Result<List<CourseListItemModel>>> getMyCourseTeacher() async {
    final id = await SecureStorage().getUserId();
    final path = CourseEndPoint.getMyCourseTeacher + id!;
    return _apiService.get<List<CourseListItemModel>>(
      path: path,
      parser: (json) =>
          CourseListItemModel.fromJsonList(json as Map<String, dynamic>),
    );
  }

  @override
  Future<Result<DeleteCourseModel>> deleteCourse({required String id}) {
    final String path = CourseEndPoint.deleteCourse + id;
    return _apiService.delete<DeleteCourseModel>(
      path: path,
      parser: DeleteCourseModel.fromJson,
    );
  }

  @override
  Future<Result<Map<String, dynamic>>> editCourse(
      {required EditCourseParams params}) {
    final String path = CourseEndPoint.editCourse + params.id;
    //write model to from data -
    final formData = FormData.fromMap({
      'title': params.title,
      'description': params.des,
      'price': params.price,
      'discount': params.discount,
      if (params.startDate != null) 'discountStartDate': params.startDate,
      if (params.endDate != null) 'discountEndDate': params.endDate,
      if (params.thumbnail != null)
        'thumbnail': MultipartFile.fromFile(
          params.thumbnail!.path,
          filename: params.thumbnail!.path.split('/').last,
        ),
    });
    return _apiService.patchFormData(
      path: path,
      formData: formData,
      parser: (json) => json as Map<String, dynamic>,
    );
  }
}
