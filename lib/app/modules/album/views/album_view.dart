import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:belajar_getx/app/modules/album/controllers/album_controller.dart';
import 'package:belajar_getx/app/modules/album/views/album_detail_view.dart';

class AlbumView extends StatelessWidget {
  const AlbumView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AlbumController());

    return Scaffold(
      appBar: AppBar(title: const Text("Albums")),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.albums.isEmpty) {
          return const Center(child: Text("No albums found"));
        }

        return ListView.builder(
          itemCount: controller.albums.length,
          itemBuilder: (context, index) {
            final album = controller.albums[index];
            return ListTile(
              leading: CircleAvatar(child: Text(album.id.toString())),
              title: Text(album.title),
              subtitle: Text("User ID: ${album.userId}"),
              onTap: () {
  final album = controller.albums[index];
  Get.to(() => AlbumDetailView(album: album));
}
            );
            
          },
        );
      }),
    );
  }
}
