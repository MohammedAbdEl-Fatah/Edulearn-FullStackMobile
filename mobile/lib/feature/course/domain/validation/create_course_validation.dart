import 'package:edulearn_mobile/feature/course/domain/entity/course_level.dart';

class CreateCourseValidation {
  static String? validateTitle(String? value) {
    if (value == null || value.isEmpty) {
      return 'Title is required';
    }
    if (value.length <= 3) {
      return 'Title must be more than 3 characters';
    }
    return null;
  }

  static String? validateDescription(String? value) {
    if (value == null || value.isEmpty) {
      return 'Description is required';
    }
    if (value.length <= 10) {
      return 'Description must be more than 10 characters';
    }
    return null;
  }

  static String? validatePrice(String? value) {
    if (value == null || value.isEmpty) {
      return 'Price is required';
    }
    final price = num.tryParse(value);
    if (price == null) {
      return 'Please enter a valid number';
    }
    if (price <= 0) {
      return 'Price must be greater than 0';
    }
    return null;
  }

  static String? validateDiscount(String? value) {
    if (value == null || value.isEmpty) {
      return 'Discount is required';
    }
    final discount = num.tryParse(value);
    if (discount == null) {
      return 'Please enter a valid number';
    }
    if (discount < 5) {
      return 'Discount cannot be less than 5%';
    }
    return null;
  }

  static String? validateLevel(CourseLevel? level) {
    if (level == null) {
      return 'Please select a course level';
    }
    return null;
  }

  static String? validateThumbnail(dynamic thumbnail) {
    if (thumbnail == null) {
      return 'Please select a thumbnail';
    }
    return null;
  }

  static Map<String, String?> validateAll({
    required String? title,
    required String? description,
    required CourseLevel? level,
    required String? price,
    required String? discount,
    required dynamic thumbnail,
  }) {
    return {
      'title': validateTitle(title),
      'description': validateDescription(description),
      'level': validateLevel(level),
      'price': validatePrice(price),
      'discount': validateDiscount(discount),
      'thumbnail': validateThumbnail(thumbnail),
    };
  }

  static bool isValid(Map<String, String?> validationResults) {
    return validationResults.values.every((error) => error == null);
  }
}
