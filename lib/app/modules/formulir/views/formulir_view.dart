import 'package:flutter/material.dart';

import 'package:get/get.dart';

import 'package:belajar_getx/app/modules/formulir/controllers/formulir_controller.dart';
import 'package:belajar_getx/app/modules/formulir/views/formulir_output_view.dart';

class FormulirView extends GetView<FormulirController> {
  const FormulirView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('FormulirView'),
        centerTitle: true,
      ),
      body: Container(
        margin: EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: controller.nameController,
              decoration: InputDecoration(
                labelText: 'Nama',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),
            DropdownButtonFormField(
              decoration: InputDecoration(
                labelText: 'Pilih Kursus',
                border: OutlineInputBorder(),
              ),
              items: controller.courses.map((String course) {
                return DropdownMenuItem<String>(
                  value: course,
                  child: Text(course),
                );
              }).toList(),
              onChanged: (String? value) {
                controller.selectedCourses.value = value!;
              },
            ),
            SizedBox(height: 20),
            Obx(
              () => Column(
                children: [
                  RadioListTile<String>(
                    title: Text('Laki-laki'),
                    value: 'Laki-laki',
                    groupValue: controller.selectedGender.value,
                    onChanged: (String? value) {
                      controller.selectedGender.value = value!;
                    },
                  ),
                  RadioListTile<String>(
                    title: Text('Perempuan'),
                    value: 'Perempuan',
                    groupValue: controller.selectedGender.value,
                    onChanged: (String? value) {
                      controller.selectedGender.value = value!;
                    },
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            Obx(
              () => TextField(
                readOnly: true,
                decoration: InputDecoration(
                  labelText: 'Tanggal Kursus',
                  border: OutlineInputBorder(),
                ),
                controller: TextEditingController(
                  text: controller.formattedDate,
                ),
                onTap: () => controller.selectDate(),
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: controller.clearForm,
              child: Text('Bersihkan Formulir'),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Get.to(FormulirOutputView()),
              child: Text('Kirim Formulir'),
            ),
          ],
        ),
      ),
    );
  }
}
