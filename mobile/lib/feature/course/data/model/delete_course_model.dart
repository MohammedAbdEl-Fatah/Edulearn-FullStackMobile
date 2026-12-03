import 'package:edulearn_mobile/feature/course/domain/entity/delete_course_entity.dart';

class DeleteCourseModel extends DeleteCourseEntity {
  DeleteCourseModel({
    required super.success,
    required super.message,
    super.data,
  });

  factory DeleteCourseModel.fromJson(dynamic json) {
    // Handle if json is not a Map (parsing error from Dio)
    if (json is! Map<String, dynamic>) {
      return DeleteCourseModel(success: true, message: json.toString());
    }

    // Skip parsing data field - server returns invalid JSON in it
    // We only need success and message for the UI
    return DeleteCourseModel(
      success: json['success'] ?? true,
      message: json['message'] ?? 'Course deleted',
      data: null,
    );
  }
}
