import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../controllers/post_controller.dart';

class PostWidget extends StatelessWidget {
  final int index;
  final PostController postController;
  final dynamic controller;

  const PostWidget({
    super.key,
    required this.index,
    required this.postController,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    final post = postController.posts[index];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          child: Row(
            children: [
              CircleAvatar(backgroundImage: NetworkImage(post.imageUrl)),
              SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    post.username,
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                  ),
                  Text(
                    DateFormat('dd MMM yyyy, hh:mm a ').format(DateTime.now()),
                  ),
                ],
              ),
              Spacer(),
              Icon(Icons.more_vert),
            ],
          ),
        ),

        GestureDetector(
          onDoubleTap: () => postController.toggleLike(index),
          child: Image.network(
            post.imageUrl,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
        ),

        Row(
          children: [
            Obx(
              () => IconButton(
                icon: Icon(
                  post.isLiked.value ? Icons.favorite : Icons.favorite_border,
                  color: post.isLiked.value ? Colors.red : null,
                ),
                onPressed: () => postController.toggleLike(index),
              ),
            ),

            Obx(() => Text("${post.likeCount.value} likes")),
          ],
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Text(post.caption),
        ),

        const SizedBox(height: 10),
      ],
    );
  }
}
