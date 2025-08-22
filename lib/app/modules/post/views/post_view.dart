import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/post_controller.dart';
import 'package:belajar_getx/app/modules/post/views/post_detail_view.dart';

class PostView extends GetView<PostController> {
  final PostController postController = Get.put(PostController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('posts (GetX + GetConnect)'),
        centerTitle: true,
      ),
      body: Obx(() {
        if (postController.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        } else if (postController.posts.isEmpty) {
          return const Center(child: Text('No posts available'));
        } else {
          return ListView.builder(
              itemCount: postController.posts.length,
              itemBuilder: (context, index) {
                final post = postController.posts[index];
                return Card(
                  margin: const EdgeInsets.all(8.0),
                  child: ListTile(
                    title: Text(post.title),
                    subtitle: Text(post.body),
                    leading: CircleAvatar(
                      child: Text(post.userId.toString()),
                    ),
                    onTap: () {
                      Get.to(() => PostDetailView(post: post));
                    },
                  ),
                );
              });
        }
      }),
    );
  }
}
