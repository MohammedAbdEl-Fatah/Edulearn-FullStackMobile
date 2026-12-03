part of "delete_course_cubit.dart";

sealed class DeleteCourseState {}

class DeleteCourseInitial extends DeleteCourseState {}

class DeleteCourseLoading extends DeleteCourseState {}

class DeleteCourseSuccess extends DeleteCourseState {
  final String message;
  final String courseId;

  DeleteCourseSuccess({required this.message, required this.courseId});
}

class DeleteCourseFailure extends DeleteCourseState {
  final String message;

  DeleteCourseFailure(this.message);
}
