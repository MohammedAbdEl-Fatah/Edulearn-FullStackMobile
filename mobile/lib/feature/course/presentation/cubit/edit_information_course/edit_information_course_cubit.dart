import 'package:edulearn_mobile/feature/course/domain/params/edit_course_params.dart';
import 'package:edulearn_mobile/feature/course/domain/usecase/edit_course_use_case.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'edit_information_course_state.dart';

class EditInformationCourseCubit extends Cubit<EditInformationCourseState> {
  EditInformationCourseCubit(this.editCourseUseCase)
    : super(EditInformationCourseInitial());

  final EditCourseUseCase editCourseUseCase;

  Future<void> editCourse({required EditCourseParams params}) async {
    emit(EditInformationCourseLoading());
    final result = await editCourseUseCase.call(params: params);
    result.fold(
      (f) => emit(EditInformationCourseFailure(message: f.message)),
      (s) => emit(EditInformationCourseSuccess()),
    );
  }
}
