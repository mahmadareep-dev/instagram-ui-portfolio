import 'package:flutter/material.dart';

class StoryWidget extends StatelessWidget {
  final String username;
  final String imageUrl;
  final bool isYourStory;
  final bool isSeen;

  const StoryWidget({
    super.key,
    required this.username,
    required this.imageUrl,
    required this.isYourStory,
    required this.isSeen,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              margin: EdgeInsets.symmetric(horizontal: 4),
              padding: const EdgeInsets.all(2),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: isYourStory
                    ? null
                    : isSeen
                    ? null
                    : const LinearGradient(
                        colors: [Colors.pink, Colors.orange, Colors.yellow],
                      ),
                color: isSeen ? Colors.grey : null,
              ),
              child: CircleAvatar(
                radius: 30,
                backgroundImage: NetworkImage(imageUrl),
              ),
            ),
            if (isYourStory)
              Positioned(
                bottom: -2,
                right: -2,
                child: Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.blue,
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                  child: const Icon(Icons.add, size: 18, color: Colors.white),
                ),
              ),
          ],
        ),
        const SizedBox(height: 5),
        SizedBox(
          width: 70,
          child: Text(
            username,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14,
              color: isSeen ? Colors.grey : Colors.white,
            ),
          ),
        ),
      ],
    );
  }
}
