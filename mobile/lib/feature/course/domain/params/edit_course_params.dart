import 'dart:io';

class EditCourseParams {
  final String id;
  final String? title;
  final String? des;
  final File? thumbnail;
  final String? price;
  final String? discount;
  final DateTime? startDate;
  final DateTime? endDate;
  final bool? isFree;

  EditCourseParams({
    required this.id,
    this.title,
    this.des,
    this.thumbnail,
    this.price,
    this.discount,
    this.startDate,
    this.endDate,
    this.isFree,
  });
}
