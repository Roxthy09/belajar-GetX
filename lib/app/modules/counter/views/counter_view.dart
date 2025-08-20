import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:belajar_getx/app/modules/counter/controllers/counter_controller.dart';

class CounterView extends GetView<CounterController> {
  CounterView({Key? key}) : super(key: key);
  final CounterController c = Get.put(CounterController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('CounterView'),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Obx(() => Text(
                  'Hitungan ke: ${c.count.value}',
                  style: TextStyle(
                    fontSize: c.fontSize.value,
                    fontWeight: FontWeight.bold,
                  ),
                )),
            const SizedBox(height: 40), // jarak agak besar biar lega
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton.icon(
                  onPressed: c.increment,
                  icon: const Icon(Icons.add),
                  label: const Text('Tambah'),
                ),
                const SizedBox(width: 12),
                ElevatedButton.icon(
                  onPressed: c.decrement,
                  icon: const Icon(Icons.remove),
                  label: const Text('Kurangi'),
                ),
                const SizedBox(width: 12),
                ElevatedButton.icon(
                  onPressed: c.reset,
                  icon: const Icon(Icons.refresh, color: Colors.white),
                  label: const Text('Reset',
                      style: TextStyle(color: Colors.white)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.redAccent,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
