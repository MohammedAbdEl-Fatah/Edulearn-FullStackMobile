import 'thumbnail.dart';

class CourseListItemEntity {
  final String id;
  final String title;
  final String statusCourse;
  final num price;
  final num totalPrice;
  final int countStudent;
  final int countLesson;
  final Thumbnail thumbnail;

  CourseListItemEntity({
    required this.id,
    required this.title,
    required this.statusCourse,
    required this.price,
    required this.totalPrice,
    required this.countStudent,
    required this.countLesson,
    required this.thumbnail,
  });
}
