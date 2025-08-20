import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CounterController extends GetxController {
  //TODO: Implement CounterController

  RxInt count = 0.obs;
  var fontSize = 20.0.obs;

  void increment() {
    if (count.value >= 50) {
      Get.snackbar('STOP', 'Maksimal 50',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
          icon: Icon(Icons.warning, color: Colors.white));
      return;
    }
    count.value++;
    fontSize.value += 2; // setiap klik tambah, ukuran font +2
  }

  void decrement() {
    if (count.value <= 0) {
      Get.snackbar('STOP', 'Tidak Bisa Kurang dari 0',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
          icon: Icon(Icons.warning, color: Colors.white));
      return;
    }
    count.value--;
    fontSize.value -= 2; // kurangi font juga
  }

  void reset() {
    count.value = 0;
    fontSize.value = 20.0; // kembali ke default
  }
}
