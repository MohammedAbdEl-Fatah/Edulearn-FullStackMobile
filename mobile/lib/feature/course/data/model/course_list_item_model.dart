import 'package:edulearn_mobile/feature/course/domain/entity/course_list_item_entity.dart';
import 'package:edulearn_mobile/feature/course/domain/entity/thumbnail.dart';

class CourseListItemModel extends CourseListItemEntity {
  CourseListItemModel({
    required super.id,
    required super.title,
    required super.price,
    required super.thumbnail,
    required super.statusCourse,
    required super.totalPrice,
    required super.countStudent,
    required super.countLesson,
  });
  factory CourseListItemModel.fromJson(Map<String, dynamic> json) {
    return CourseListItemModel(
      id: (json['id'] ?? json['_id']).toString(),
      title: json['title'],
      price: json['price'],
      thumbnail: Thumbnail(
        url: json['thumbnail']['url'],
        publicId: json['thumbnail']['publicId'],
      ),
      statusCourse: json['statusCourse'],
      totalPrice: json['totalPrice'],
      countStudent: json['countStudent'],
      countLesson: json['countLesson'],
    );
  }
  static List<CourseListItemModel> fromJsonList(Map<String, dynamic> json) {
    final dataList = json['data'] as List<dynamic>;
    return dataList
        .map(
          (json) => CourseListItemModel.fromJson(json as Map<String, dynamic>),
        )
        .toList();
  }
}
