import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:belajar_getx/app/modules/pemesanan_makanan/controllers/pemesanan_makanan_controller.dart';
import 'package:belajar_getx/app/modules/pemesanan_makanan/views/pemesanan_output_view.dart';
import 'package:belajar_getx/app/modules/home/views/home_view.dart';

class PemesananMakananView extends StatelessWidget {
  const PemesananMakananView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<PemesananMakananController>();
    final namaController = TextEditingController();
    final jumlahController = TextEditingController();

    final Color primaryColor = Colors.indigo.shade600;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Form Pemesanan",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: primaryColor,
        elevation: 2,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          elevation: 4,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                TextField(
                  controller: namaController,
                  decoration: InputDecoration(
                    labelText: "Nama Pemesan",
                    prefixIcon: const Icon(Icons.person),
                    filled: true,
                    fillColor: Colors.grey.shade100,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: jumlahController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: "Jumlah",
                    prefixIcon: const Icon(Icons.confirmation_number),
                    filled: true,
                    fillColor: Colors.grey.shade100,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Dropdown makanan
                Obx(() => DropdownButtonFormField<String>(
                      decoration: InputDecoration(
                        labelText: "Pilih Makanan",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        prefixIcon: const Icon(Icons.fastfood),
                        filled: true,
                        fillColor: Colors.grey.shade100,
                      ),
                      value: controller.makanan.value.isEmpty
                          ? null
                          : controller.makanan.value,
                      items: controller.menu.entries
                          .map((e) => DropdownMenuItem(
                                value: e.key,
                                child: Text("${e.key} (Rp${e.value})"),
                              ))
                          .toList(),
                      onChanged: (val) {
                        if (val != null) {
                          controller.makanan.value = val;
                          controller.harga.value = controller.menu[val]!;
                        }
                      },
                    )),

                const SizedBox(height: 16),

                // Pilih tanggal
                Obx(() => Row(
                      children: [
                        Expanded(
                          child: Text(
                            controller.tanggal.value.isEmpty
                                ? "Tanggal belum dipilih"
                                : "Tanggal: ${controller.tanggal.value}",
                            style: const TextStyle(
                                fontSize: 16, fontWeight: FontWeight.w500),
                          ),
                        ),
                        OutlinedButton.icon(
                          style: OutlinedButton.styleFrom(
                            foregroundColor: primaryColor,
                            side: BorderSide(color: primaryColor),
                          ),
                          onPressed: () async {
                            DateTime? pickedDate = await showDatePicker(
                              context: context,
                              initialDate: DateTime.now(),
                              firstDate: DateTime(2020),
                              lastDate: DateTime(2100),
                            );
                            if (pickedDate != null) {
                              controller.tanggal.value =
                                  DateFormat("dd-MM-yyyy").format(pickedDate);
                            }
                          },
                          icon: const Icon(Icons.calendar_today),
                          label: const Text("Pilih"),
                        ),
                      ],
                    )),

                const SizedBox(height: 28),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryColor,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 24, vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () {
                        controller.nama.value = namaController.text;
                        controller.jumlah.value =
                            int.tryParse(jumlahController.text) ?? 0;

                        if (controller.tanggal.value.isEmpty) {
                          controller.tanggal.value =
                              DateFormat("dd-MM-yyyy").format(DateTime.now());
                        }

                        Get.to(() => const OrderOutput());
                      },
                      icon: const Icon(Icons.check, color: Colors.white),
                      label: const Text(
                        "Proses",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                    OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.grey.shade700,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 24, vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () {
                        Get.offAll(() => const HomeView());
                      },
                      icon: const Icon(Icons.home),
                      label: const Text("Home"),
                    ),
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
