import 'package:get/get_rx/src/rx_types/rx_types.dart';

class PostModel {
  final String id;
  final String username;
  final String imageUrl;
  final String caption;

  RxBool isLiked;
  RxInt likeCount;

  PostModel({
    required this.id,
    required this.username,
    required this.imageUrl,
    required this.caption,
    bool isLiked = false,
    int likeCount = 0,
  }) : isLiked = isLiked.obs,
       likeCount = likeCount.obs;
}
