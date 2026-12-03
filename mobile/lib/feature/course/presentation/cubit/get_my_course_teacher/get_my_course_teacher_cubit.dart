import 'package:edulearn_mobile/feature/course/domain/entity/course_list_item_entity.dart';
import 'package:edulearn_mobile/feature/course/domain/usecase/get_my_course_teacher_use_case.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'get_my_course_teacher_state.dart';

class GetMyCourseTeacherCubit extends Cubit<GetMyCourseTeacherState> {
  GetMyCourseTeacherCubit(this.getMyCourseTeacherUseCase)
    : super(GetMyCourseTeacherInitial());

  final GetMyCourseTeacherUseCase getMyCourseTeacherUseCase;

  Future<void> getMyCourseTeacher() async {
    if (state is! GetMyCourseTeacherSuccess) {
      emit(GetMyCourseTeacherLoading());
    }
    final result = await getMyCourseTeacherUseCase();
    result.fold(
      (f) => emit(GetMyCourseTeacherFailure(message: f.message)),
      (s) => emit(GetMyCourseTeacherSuccess(courses: s)),
    );
  }
}
