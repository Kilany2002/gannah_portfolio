class Project {
  final String name;
  final String nameAr;
  final String location;
  final String description;
  final String descriptionAr;
  final String category;
  final bool isFinished;
  final String imageUrl;
  final List<String> gallery;

  Project({
    required this.name,
    required this.nameAr,
    required this.location,
    required this.description,
    required this.descriptionAr,
    required this.category,
    required this.isFinished,
    required this.imageUrl,
    required this.gallery,
  });
}