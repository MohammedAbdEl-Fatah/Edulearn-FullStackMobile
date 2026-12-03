import 'thumbnail.dart';

class CourseEntity {
  final String id;
  final String instructorId;
  final String title;
  final String description;
  final num price;
  final Thumbnail thumbnail;
  final num discount;
  final String category;
  final String? dateDiscountFrom;
  final String? dateDiscountTo;
  final List<dynamic> reviews;
  final List<dynamic> sessions;
  final String createdAt;
  final String updatedAt;

  CourseEntity({
    required this.id,
    required this.instructorId,
    required this.title,
    required this.description,
    required this.price,
    required this.thumbnail,
    required this.discount,
    required this.category,
    this.dateDiscountFrom,
    this.dateDiscountTo,
    required this.reviews,
    required this.sessions,
    required this.createdAt,
    required this.updatedAt,
  });
}
