import 'package:flutter/foundation.dart';
import '../models/course_model.dart';
import '../data/dummy_courses.dart';

class CourseProvider with ChangeNotifier {
  final List<Course> _courses = DummyData.courses;
  String _searchQuery = '';
  String _selectedCategory = 'All';

  List<Course> get courses {
    List<Course> filtered = _courses;

    // Category filter
    if (_selectedCategory != 'All') {
      filtered = filtered.where((c) => c.category == _selectedCategory).toList();
    }

    // Search filter
    if (_searchQuery.trim().isNotEmpty) {
      final query = _searchQuery.toLowerCase();
      filtered = filtered.where((c) => 
        c.title.toLowerCase().contains(query) ||
        c.instructor.toLowerCase().contains(query) ||
        c.category.toLowerCase().contains(query)
      ).toList();
    }

    return filtered;
  }

  List<Course> get allCourses => _courses;
  String get selectedCategory => _selectedCategory;
  String get searchQuery => _searchQuery;

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void setSelectedCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  void toggleFavorite(String id) {
    final course = _courses.firstWhere((c) => c.id == id);
    course.isFavorite = !course.isFavorite;
    notifyListeners();
  }
}
