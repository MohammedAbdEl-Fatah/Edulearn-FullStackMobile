part of 'create_course_cubit.dart';

sealed class CreateCourseState {}

final class CreateCourseInitial extends CreateCourseState {}

final class CreateCourseLoading extends CreateCourseState {}

final class CreateCourseSuccess extends CreateCourseState {
  final CourseEntity courseEntity;
  CreateCourseSuccess({required this.courseEntity});
}

final class CreateCourseFailure extends CreateCourseState {
  final String message;
  CreateCourseFailure({required this.message});
}
