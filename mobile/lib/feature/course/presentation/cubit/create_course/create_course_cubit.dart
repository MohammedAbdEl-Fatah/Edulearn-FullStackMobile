import 'package:edulearn_mobile/feature/course/domain/entity/course_entity.dart';
import 'package:edulearn_mobile/feature/course/domain/params/create_course_params.dart';
import 'package:edulearn_mobile/feature/course/domain/usecase/create_course_use_case.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'create_course_state.dart';

class CreateCourseCubit extends Cubit<CreateCourseState> {
  CreateCourseCubit(this.createCourseUseCase)
    : super(CreateCourseInitial());

  final CreateCourseUseCase createCourseUseCase;

  Future<void> createCourse({required CreateCourseParams params}) async {
    emit(CreateCourseLoading());
    final result = await createCourseUseCase.call(params: params);
    result.fold(
      (f) => emit(CreateCourseFailure(message: f.message)),
      (s) => emit(CreateCourseSuccess(courseEntity: s)),
    );
  }
}
