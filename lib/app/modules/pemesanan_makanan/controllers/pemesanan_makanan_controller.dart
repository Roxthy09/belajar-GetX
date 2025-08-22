import 'package:get/get.dart';

class PemesananMakananController extends GetxController {

  var nama = "".obs;
  var jumlah = 0.obs;
  var makanan = "".obs;
  var harga = 0.obs;
  var tanggal = "".obs; // ⬅️ simpan tanggal pesan

  // Daftar menu makanan dengan harga
  final menu = {
    "Nasi Goreng": 20000,
    "Mie Ayam": 15000,
    "Ayam Geprek": 25000,
    "Sate Ayam": 30000,
  };

  int get total => jumlah.value * harga.value;

  int get diskonPersen {
    if (total > 250000) {
      return 10; // lebih besar diskon
    } else if (total > 150000) {
      return 5;
    } else {
      return 0;
    }
  }

  double get totalDiskon {
    if (diskonPersen == 5) {
      return total * 0.95;
    } else if (diskonPersen == 10) {
      return total * 0.90;
    } else {
      return total.toDouble();
    }
  }

  void reset() {
    nama.value = "";
    jumlah.value = 0;
    makanan.value = "";
    harga.value = 0;
    tanggal.value = "";
  }
}
