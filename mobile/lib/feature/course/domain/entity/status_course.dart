enum StatusCourse {
  all,
  published,
  drafts;

  String get displayName {
    switch (this) {
      case StatusCourse.all:
        return 'All';
      case StatusCourse.published:
        return 'Published';
      case StatusCourse.drafts:
        return 'Drafts';
    }
  }

  String get value {
    switch (this) {
      case StatusCourse.all:
        return 'all';
      case StatusCourse.published:
        return 'published';
      case StatusCourse.drafts:
        return 'drafts';
    }
  }
}
