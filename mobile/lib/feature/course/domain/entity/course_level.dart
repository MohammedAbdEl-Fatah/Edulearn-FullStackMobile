enum CourseLevel {
  beginner,
  intermediate,
  advanced;

  String get displayName {
    switch (this) {
      case CourseLevel.beginner:
        return 'Beginner';
      case CourseLevel.intermediate:
        return 'Intermediate';
      case CourseLevel.advanced:
        return 'Advanced';
    }
  }

  String get value {
    switch (this) {
      case CourseLevel.beginner:
        return 'beginner';
      case CourseLevel.intermediate:
        return 'intermediate';
      case CourseLevel.advanced:
        return 'advanced';
    }
  }

  static CourseLevel fromString(String value) {
    switch (value.toLowerCase()) {
      case 'beginner':
        return CourseLevel.beginner;
      case 'intermediate':
        return CourseLevel.intermediate;
      case 'advanced':
        return CourseLevel.advanced;
      default:
        return CourseLevel.beginner;
    }
  }
}
