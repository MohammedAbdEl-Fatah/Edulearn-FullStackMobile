part of 'edit_information_course_cubit.dart';

sealed class EditInformationCourseState {}

final class EditInformationCourseInitial extends EditInformationCourseState {}

final class EditInformationCourseLoading extends EditInformationCourseState {}

final class EditInformationCourseSuccess extends EditInformationCourseState {}

final class EditInformationCourseFailure extends EditInformationCourseState {
  final String message;
  EditInformationCourseFailure({required this.message});
}
