import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:belajar_getx/app/modules/formulir/controllers/formulir_controller.dart';

class FormulirOutputView extends GetView<FormulirController> {
  FormulirOutputView({Key? key}) : super(key: key);

  final FormulirController controller = Get.find<FormulirController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Formulir Output'),
        centerTitle: true,
        backgroundColor: Colors.indigoAccent,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Card(
            elevation: 6,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            color: Colors.white,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const CircleAvatar(
                    radius: 40,
                    backgroundColor: Colors.indigoAccent,
                    child: Icon(Icons.person, size: 40, color: Colors.white),
                  ),
                  const SizedBox(height: 20),
                  _buildCenteredText(
                    label: 'Nama',
                    value: controller.nameController.text,
                  ),
                  const SizedBox(height: 12),
                  _buildCenteredText(
                    label: 'Kursus yang Dipilih',
                    value: controller.selectedCourses.value,
                  ),
                  const SizedBox(height: 12),
                  _buildCenteredText(
                    label: 'Jenis Kelamin',
                    value: controller.selectedGender.value,
                  ),
                  const SizedBox(height: 12),
                  _buildCenteredText(
                    label: 'Tanggal Kursus',
                    value: controller.formattedDate,
                  ),
                  ElevatedButton(
                    onPressed: () {
                      controller.clearForm();
                      Get.back();
                    },
                    child: const Text('Kembali',
                        style: TextStyle(
                          color: Colors.white,
                        )),
                    style: ElevatedButton.styleFrom(
                      primary: Colors.indigoAccent,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCenteredText({required String label, required String value}) {
    return Column(
      children: [
        Text(
          label,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 16,
            color: Colors.grey,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 18,
            color: Colors.black87,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
