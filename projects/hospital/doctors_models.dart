class DoctorsModels {
  final String name;
  final String position;
  final int averageReview;
  final int totalReview;
  final String profile;
  DoctorsModels({
    required this.name,
    required this.position,
    required this.averageReview,
    required this.totalReview,
    required this.profile,
  });
}

List<DoctorsModels> nearbydoctors = [
  DoctorsModels(
    name: "Sanwika",
    position: "general practitioner",
    averageReview: 3,
    totalReview: 195,
    profile: "assets/photos/doctor_2.jpg",
  ),
  DoctorsModels(
    name: "Prasanna",
    position: "general practitioner",
    averageReview: 3,
    totalReview: 195,
    profile: "assets/photos/doctor_3.jpg",
  ),
  DoctorsModels(
    name: "Madhu",
    position: "general practitioner",
    averageReview: 2,
    totalReview: 0,
    profile: "assets/photos/doctor_4.jpg",
  ),
];
