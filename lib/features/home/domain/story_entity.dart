class StoryEntity {
  final String username;
  final String imageUrl;
  final bool isYourStory;
  final bool isSeen;

  StoryEntity({
    required this.username,
    required this.imageUrl,
    this.isYourStory = false,
    this.isSeen = false,
  });

  StoryEntity copyWith({bool? isSeen}) {
    return StoryEntity(
      username: username,
      imageUrl: imageUrl,
      isYourStory: isYourStory,
      isSeen: isSeen ?? this.isSeen,
    );
  }
}
