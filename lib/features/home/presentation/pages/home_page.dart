import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import '../controllers/home_controller.dart';
import '../controllers/post_controller.dart';
import '../widgets/post_widget.dart';
import '../widgets/story_widget.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final controller = Get.put(HomeController());
  final postController = Get.put(PostController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.add, size: 35),
        centerTitle: true,
        title: const Text("Instagram"),
        actions: const [
          Icon(Icons.favorite_border, size: 30),
          SizedBox(width: 20),
        ],
      ),
      body: Column(
        children: [
          SizedBox(height: 10),
          SizedBox(
            height: 110,
            child: Obx(() {
              return ListView.builder(
                padding: EdgeInsets.symmetric(horizontal: 10),
                scrollDirection: Axis.horizontal,
                itemCount: controller.stories.length,
                itemBuilder: (BuildContext context, int index) {
                  final story = controller.stories[index];
                  return GestureDetector(
                    onTap: () => controller.markStorySeen(index),
                    child: StoryWidget(
                      username: story.username,
                      imageUrl: story.imageUrl,
                      isYourStory: story.isYourStory,
                      isSeen: story.isSeen,
                    ),
                  );
                },
              );
            }),
          ),
          SizedBox(height: 10),
          Expanded(
            child: ListView.builder(
              itemCount: postController.posts.length,
              itemBuilder: (context, index) {
                return PostWidget(
                  index: index,
                  controller: controller,
                  postController: postController,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
