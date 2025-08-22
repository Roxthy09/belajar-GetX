import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class FormulirController extends GetxController {
  final nameController = TextEditingController();

  final selectedCourses = ''.obs;
  List<String> courses = [
    'Flutter',
    'Dart',
    'GetX',
    'Firebase',
    'State Management',
  ];
  final selectedGender = ''.obs;

  final selectedDate = DateTime.now().obs;
  String get formattedDate =>
      DateFormat('dd/MM/yyyy').format(selectedDate.value);

  Future<void> selectDate() async {
    final DateTime? pickedDate = await showDatePicker(
      context: Get.context!,
      initialDate: selectedDate.value,
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );
    if (pickedDate != null && pickedDate != selectedDate.value) {
      selectedDate.value = pickedDate;
    }
  }

  void clearForm() {
    nameController.clear();
    selectedCourses.value = '';
    selectedGender.value = '';
    selectedDate.value = DateTime.now();
  }


  @override
  void onClose() {
    nameController.dispose();
    super.onClose();
  }
}
