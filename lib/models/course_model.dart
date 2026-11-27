class Course {
  final String id;
  final String title;
  final String category;
  final String instructor;
  final double rating;
  final int studentsCount;
  final String duration;
  final double price;
  final String imageUrl;
  bool isFavorite;

  Course({
    required this.id,
    required this.title,
    required this.category,
    required this.instructor,
    required this.rating,
    required this.studentsCount,
    required this.duration,
    required this.price,
    required this.imageUrl,
    this.isFavorite = false,
  });
}
