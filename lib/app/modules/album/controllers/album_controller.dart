import 'package:get/get.dart';
import 'package:belajar_getx/app/data/model/album_model.dart';
import 'package:belajar_getx/app/service/album_service.dart';

class AlbumController extends GetxController {
  final albums = <Album>[].obs;
  final isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchAlbums();
  }

  void fetchAlbums() async {
    try {
      isLoading.value = true;
      final data = await AlbumService().fetchAlbums();
      albums.assignAll(data);
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}
