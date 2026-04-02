import '../../domain/story_entity.dart';

class StoryModel {
  final String username;
  final String imageUrl;
  final bool isYourStory;
  final bool isSeen;

  StoryModel({
    required this.username,
    required this.imageUrl,
    this.isYourStory = false,
    this.isSeen = false,
  });

  StoryEntity toEntity() {
    return StoryEntity(
      username: username,
      imageUrl: imageUrl,
      isYourStory: isYourStory,
      isSeen: isSeen,
    );
  }

  factory StoryModel.fromEntity(StoryEntity entity) {
    return StoryModel(
      username: entity.username,
      imageUrl: entity.imageUrl,
      isYourStory: entity.isYourStory,
      isSeen: entity.isSeen,
    );
  }
}
