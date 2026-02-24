class TravelPost {
  final String username;
  final String profilePic;
  final String location;
  final String description;
  final String mainImage;
  final String likes;
  final String? videoUrl;

  TravelPost({
    required this.username,
    required this.profilePic,
    required this.location,
    required this.description,
    required this.mainImage,
    required this.likes,
    required this.videoUrl,
  });
}