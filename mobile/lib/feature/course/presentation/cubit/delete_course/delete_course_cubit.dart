import 'package:edulearn_mobile/feature/course/domain/usecase/delete_course_use_case.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
part 'delete_course_state.dart';

class DeleteCourseCubit extends Cubit<DeleteCourseState> {
  DeleteCourseCubit({required this.deleteCourseUseCase})
    : super(DeleteCourseInitial());

  final DeleteCourseUseCase deleteCourseUseCase;

  Future<void> deleteCourse(String courseId) async {
    emit(DeleteCourseLoading());
    final result = await deleteCourseUseCase.call(id: courseId);
    result.fold(
      (failure) => emit(DeleteCourseFailure(failure.message)),
      (success) => emit(DeleteCourseSuccess(message: success.message, courseId: courseId)),
    );
  }
}
