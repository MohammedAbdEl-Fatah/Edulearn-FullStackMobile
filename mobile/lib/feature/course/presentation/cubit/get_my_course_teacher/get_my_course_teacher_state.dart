part of 'get_my_course_teacher_cubit.dart';

sealed class GetMyCourseTeacherState {}

final class GetMyCourseTeacherInitial extends GetMyCourseTeacherState {}

final class GetMyCourseTeacherLoading extends GetMyCourseTeacherState {}

final class GetMyCourseTeacherSuccess extends GetMyCourseTeacherState {
  final List<CourseListItemEntity> courses;
  GetMyCourseTeacherSuccess({required this.courses});
}

final class GetMyCourseTeacherFailure extends GetMyCourseTeacherState {
  final String message;
  GetMyCourseTeacherFailure({required this.message});
}
