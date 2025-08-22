import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:belajar_getx/app/modules/pemesanan_makanan/controllers/pemesanan_makanan_controller.dart';
import 'package:belajar_getx/app/modules/pemesanan_makanan/views/pemesanan_makanan_view.dart';

class OrderOutput extends StatelessWidget {
  const OrderOutput({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<PemesananMakananController>();
    final Color primaryColor = Colors.indigo.shade600;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Detail Pesanan",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: primaryColor,
        elevation: 2,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          elevation: 4,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Obx(() {
              double jumlah =
                  double.tryParse(controller.jumlah.value.toString()) ?? 0;
              double harga =
                  double.tryParse(controller.harga.value.toString()) ?? 0;
              double total = jumlah * harga;
              double diskon = 0;

              if (total > 250000) {
                diskon = 0.10; // 10%
              } else if (total > 150000) {
                diskon = 0.05; // 5%
              }

              double potongan = total * diskon;
              double totalAkhir = total - potongan;

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("📅 Tanggal: ${controller.tanggal.value}",
                      style: const TextStyle(
                          fontSize: 16, fontWeight: FontWeight.w500)),
                  const Divider(height: 28),
                  _buildRow("👤 Nama", controller.nama.value),
                  _buildRow("🍴 Makanan", controller.makanan.value),
                  _buildRow("🔢 Jumlah", "${controller.jumlah.value}"),
                  _buildRow("💰 Harga Satuan", "Rp ${controller.harga.value}"),
                  const Divider(height: 28),
                  _buildRow(
                      "Total Sebelum Diskon", "Rp ${total.toStringAsFixed(0)}"),
                  _buildRow("Diskon",
                      diskon > 0 ? "${(diskon * 100).toInt()}%" : "-"),
                  _buildRow(
                    "Total Setelah Diskon",
                    "Rp ${totalAkhir.toStringAsFixed(0)}",
                    isHighlight: true,
                  ),
                  const SizedBox(height: 32),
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
                        onPressed: () => Get.back(),
                        icon: const Icon(Icons.arrow_back, color: Colors.white),
                        label: const Text(
                          "Kembali",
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
                          controller.reset();
                          Get.offAll(() => const PemesananMakananView());
                        },
                        icon: const Icon(Icons.refresh),
                        label: const Text("Reset"),
                      ),
                    ],
                  )
                ],
              );
            }),
          ),
        ),
      ),
    );
  }

  Widget _buildRow(String title, String value, {bool isHighlight = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w500,
              )),
          Text(
            value,
            style: TextStyle(
              fontSize: 15,
              fontWeight: isHighlight ? FontWeight.bold : FontWeight.w400,
              color: isHighlight ? Colors.indigo : Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}
