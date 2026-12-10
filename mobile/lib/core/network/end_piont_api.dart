class AuthEndPiontApi {
  AuthEndPiontApi._();
  static const String login = '/v1/auth/login';
  static const String signUpStudent = '/v1/auth/sign-up/student';
  static const String signUpTeacher = '/v1/auth/sign-up/teacher';
  static const String confirmEmail = '/v1/auth/confirm-email';
  static const String logout = '/v1/auth/logout';
  static const String refreshToken = '/v1/auth/refresh-token';
  static const String resendOtp = '/v1/auth/generated-otp';
  static const String forgotPassword = '/v1/auth/forget-password';
}

class UserEndPoint {
  UserEndPoint._();
  static const String profileUser = "/v1/user/profile";
  static const String editProfile = "/v1/user/edit-profile";
}

class CourseEndPoint {
  CourseEndPoint._();
  static const String createCourse = "/v2/course/create-course";
  static const String deleteCourse = "/v2/course/delete-course/";
  static const String getMyCourseTeacher = "/v2/course/get-courses-teacher/";
  static const String editCourse = "/v2/course/edit-course/";
}
