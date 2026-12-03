import 'package:edulearn_mobile/feature/course/domain/entity/course_entity.dart';

import '../../domain/entity/thumbnail.dart';

class CreateCourseModel extends CourseEntity {
  CreateCourseModel({
    required super.id,
    required super.instructorId,
    required super.title,
    required super.description,
    required super.price,
    required super.thumbnail,
    required super.discount,
    required super.category,
    super.dateDiscountFrom,
    super.dateDiscountTo,
    required super.reviews,
    required super.sessions,
    required super.createdAt,
    required super.updatedAt,
  });

  factory CreateCourseModel.fromJson(Map<String, dynamic> json) {
    final mainData = json["data"];
    final thumbnail = Thumbnail(
      url: mainData["thumbnail"]["url"],
      publicId: mainData["thumbnail"]["publicId"],
    );

    return CreateCourseModel(
      id: mainData["_id"],
      instructorId: mainData["instructorId"],
      title: mainData["title"],
      description: mainData["description"],
      price: mainData["price"],
      thumbnail: thumbnail,
      discount: mainData["discount"],
      category: mainData["category"],
      dateDiscountFrom: mainData["discountStartDate"],
      dateDiscountTo: mainData["discountEndDate"],
      reviews: mainData["reviews"] ?? [],
      sessions: mainData["sessions"] ?? [],
      createdAt: mainData["createdAt"],
      updatedAt: mainData["updatedAt"],
    );
  }
}
