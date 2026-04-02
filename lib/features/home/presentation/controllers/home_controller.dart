import 'package:get/get.dart';
import 'package:instagram_ui_project/features/home/domain/story_entity.dart';

class HomeController extends GetxController {
  var isLiked = false.obs;
  var stories = <StoryEntity>[].obs;

  void toggleLike() {
    isLiked.value = !isLiked.value;
  }

  @override
  void onInit() {
    super.onInit();
    loadStories();
  }

  void loadStories() {
    stories.value = [
      StoryEntity(
        username: 'Your story',
        imageUrl: "https://i.pravatar.cc/150?img=11",
        isYourStory: true,
      ),
      StoryEntity(
        username: 'Alex',
        imageUrl: "https://i.pravatar.cc/150?img=2",
      ),
      StoryEntity(username: 'Joe', imageUrl: "https://i.pravatar.cc/150?img=3"),
      StoryEntity(
        username: 'John',
        imageUrl: "https://i.pravatar.cc/150?img=4",
      ),
      StoryEntity(
        username: 'Emma',
        imageUrl: "https://i.pravatar.cc/150?img=5",
      ),
      StoryEntity(
        username: 'Abraham',
        imageUrl: "https://i.pravatar.cc/150?img=6",
      ),
      StoryEntity(
        username: 'Paul',
        imageUrl: "https://i.pravatar.cc/150?img=7",
      ),
    ];
  }

  void markStorySeen(int index) {
    final story = stories[index];
    stories[index] = story.copyWith(isSeen: true);
    stories.refresh();
  }
}
