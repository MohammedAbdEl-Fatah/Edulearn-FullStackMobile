import 'dart:io';

import '../entity/course_level.dart';

class CreateCourseParams {
  final String title;
  final String description;
  final num price;
  final num discount;
  final CourseLevel category;
  final String? dateDiscountFrom;
  final String? dateDiscountTo;
  final File thumbnail;

  CreateCourseParams({
    required this.title,
    required this.description,
    required this.price,
    required this.discount,
    required this.category,
    this.dateDiscountFrom,
    this.dateDiscountTo,
    required this.thumbnail,
  });
}
