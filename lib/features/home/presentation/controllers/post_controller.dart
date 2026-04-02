import 'package:get/get.dart';
import '../../data/models/post_model.dart';

class PostController extends GetxController {
  var posts = <PostModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadPosts();
  }

  void loadPosts() {
    posts.value = [
      PostModel(
        id: '1',
        username: 'Joe',
        imageUrl: 'https://picsum.photos/300',
        caption: 'Hello Flutter!',
        likeCount: 106,
      ),
      PostModel(
        id: '2',
        username: 'Emma',
        imageUrl: 'https://picsum.photos/301',
        caption: 'Dart is awesome!',
        likeCount: 58,
      ),
      PostModel(
        id: '3',
        username: 'Paul',
        imageUrl: 'https://picsum.photos/302',
        caption: 'Portfolio',
        likeCount: 151,
      ),
      PostModel(
        id: '4',
        username: 'john',
        imageUrl: 'https://picsum.photos/303',
        caption: 'Portfolio',
        likeCount: 256,
      ),
      PostModel(
        id: '5',
        username: 'Abraham',
        imageUrl: 'https://picsum.photos/304',
        caption: 'Portfolio',
        likeCount: 184,
      ),
      PostModel(
        id: '6',
        username: 'Ramesh',
        imageUrl: 'https://picsum.photos/305',
        caption: 'Portfolio',
        likeCount: 315,
      ),
      PostModel(
        id: '7',
        username: 'Yusuf',
        imageUrl: 'https://picsum.photos/306',
        caption: 'Portfolio',
        likeCount: 1015,
      ),
      PostModel(
        id: '8',
        username: 'Mustafa',
        imageUrl: 'https://picsum.photos/307',
        caption: 'Portfolio',
        likeCount: 3250,
      ),
      PostModel(
        id: '9',
        username: 'Parul Singh',
        imageUrl: 'https://picsum.photos/308',
        caption: 'Portfolio',
        likeCount: 509,
      ),
      PostModel(
        id: '10',
        username: 'Joe',
        imageUrl: 'https://picsum.photos/300',
        caption: 'Hello Flutter!',
        likeCount: 106,
      ),
      PostModel(
        id: '11',
        username: 'Emma',
        imageUrl: 'https://picsum.photos/301',
        caption: 'Dart is awesome!',
        likeCount: 58,
      ),
      PostModel(
        id: '12',
        username: 'Paul',
        imageUrl: 'https://picsum.photos/302',
        caption: 'Portfolio',
        likeCount: 151,
      ),
      PostModel(
        id: '13',
        username: 'john',
        imageUrl: 'https://picsum.photos/303',
        caption: 'Portfolio',
        likeCount: 256,
      ),
      PostModel(
        id: '14',
        username: 'Abraham',
        imageUrl: 'https://picsum.photos/304',
        caption: 'Portfolio',
        likeCount: 184,
      ),
      PostModel(
        id: '15',
        username: 'Ramesh',
        imageUrl: 'https://picsum.photos/305',
        caption: 'Portfolio',
        likeCount: 315,
      ),
      PostModel(
        id: '16',
        username: 'Yusuf',
        imageUrl: 'https://picsum.photos/306',
        caption: 'Portfolio',
        likeCount: 1015,
      ),
      PostModel(
        id: '17',
        username: 'Mustafa',
        imageUrl: 'https://picsum.photos/307',
        caption: 'Portfolio',
        likeCount: 3250,
      ),
      PostModel(
        id: '18',
        username: 'Parul Singh',
        imageUrl: 'https://picsum.photos/308',
        caption: 'Portfolio',
        likeCount: 509,
      ),
    ];
  }

  void toggleLike(int index) {
    final post = posts[index];
    post.isLiked.value = !post.isLiked.value;

    if (post.isLiked.value) {
      post.likeCount.value++;
    } else {
      post.likeCount.value--;
    }
  }
}
