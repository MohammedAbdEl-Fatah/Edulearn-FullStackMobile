import 'package:edulearn_mobile/core/network/api_service.dart';
import 'package:edulearn_mobile/feature/course/data/datasources/course_remote_data_source.dart';
import 'package:edulearn_mobile/feature/course/data/datasources/course_remote_data_source_impl.dart';
import 'package:edulearn_mobile/feature/course/data/repository/course_repository_impl.dart';
import 'package:edulearn_mobile/feature/course/domain/repository/course_repository.dart';
import 'package:edulearn_mobile/feature/course/domain/usecase/create_course_use_case.dart';
import 'package:edulearn_mobile/feature/course/domain/usecase/edit_course_use_case.dart';
import 'package:edulearn_mobile/feature/course/domain/usecase/get_my_course_teacher_use_case.dart';
import 'package:edulearn_mobile/feature/course/presentation/cubit/create_course/create_course_cubit.dart';
import 'package:edulearn_mobile/feature/course/presentation/cubit/edit_information_course/edit_information_course_cubit.dart';
import 'package:edulearn_mobile/feature/course/presentation/cubit/get_my_course_teacher/get_my_course_teacher_cubit.dart';

import '../../core/di/injection_container.dart';
import 'domain/usecase/delete_course_use_case.dart';
import 'presentation/cubit/delete_course/delete_course_cubit.dart';

void setupCourseDependencies() {
  // Data
  sl.registerLazySingleton<CourseRemoteDataSource>(
    () => CourseRemoteDataSourceImpl(apiService: sl<ApiService>()),
  );

  sl.registerLazySingleton<CourseRepository>(
    () => CourseRepositoryImpl(remoteDataSource: sl<CourseRemoteDataSource>()),
  );

  // Use cases
  sl.registerLazySingleton(
    () => CreateCourseUseCase(repository: sl<CourseRepository>()),
  );
  sl.registerLazySingleton(
    () => GetMyCourseTeacherUseCase(repository: sl<CourseRepository>()),
  );
  sl.registerLazySingleton(
    () => DeleteCourseUseCase(repository: sl<CourseRepository>()),
  );
  sl.registerLazySingleton(
    () => EditCourseUseCase(repository: sl<CourseRepository>()),
  );

  // Cubits
  sl.registerFactory(() => CreateCourseCubit(sl<CreateCourseUseCase>()));
  sl.registerFactory(
    () => GetMyCourseTeacherCubit(sl<GetMyCourseTeacherUseCase>()),
  );
  sl.registerFactory(
    () => DeleteCourseCubit(deleteCourseUseCase: sl<DeleteCourseUseCase>()),
  );
  sl.registerFactory(() => EditInformationCourseCubit(sl<EditCourseUseCase>()));
}
