import 'package:get/get.dart';
import 'package:belajar_getx/app/data/model/post_model.dart';
import 'package:belajar_getx/app/service/post_service.dart';

class PostController extends GetxController {
  RxList<Post> posts = <Post>[].obs;
  RxBool isLoading = true.obs;

  final PostService _service = PostService();
  @override
  void onInit() {
    super.onInit();
    getPosts();
  }

  void getPosts() async {
    try {
      isLoading.value = true;
      var fetchedPosts = await _service.fetchPosts();
      posts.assignAll(fetchedPosts);
    } catch (e) {
      Get.snackbar('Error', e.toString(), snackPosition: SnackPosition.BOTTOM);
    } finally {
      isLoading.value = false;
    }
  }
}
