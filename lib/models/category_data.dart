class CategoryData {
  final String id;
  final String name;
  final String imagePath;

  const CategoryData({
    required this.id,
    required this.name,
    required this.imagePath,
  });

  static List<CategoryData> categories = const [
    CategoryData(
      id: 'general',
      name: 'General',
      imagePath: 'assets/Frame 10.png',
    ),
    CategoryData(
      id: 'business',
      name: 'Business',
      imagePath: 'assets/Frame 11.png',
    ),
    CategoryData(
      id: 'sports',
      name: 'Sports',
      imagePath: 'assets/Frame 12.png',
    ),
    CategoryData(
      id: 'technology',
      name: 'Technology',
      imagePath: 'assets/Frame 13.png',
    ),
    CategoryData(
      id: 'entertainment',
      name: 'Entertainment',
      imagePath: 'assets/Frame 14.png',
    ),
    CategoryData(
      id: 'health',
      name: 'Health',
      imagePath: 'assets/Frame 15.png',
    ),
    CategoryData(
      id: 'science',
      name: 'Science',
      imagePath: 'assets/Frame 16.png',
    ),
  ];
}
