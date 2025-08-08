import 'package:flutter/material.dart';
import 'ana_ekran.dart';

class randevu_sonuc extends StatelessWidget {
  final bool basarili;
  final DateTime tarih;

  const randevu_sonuc({super.key, required this.basarili, required this.tarih});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Randevu Durumu'),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),
      backgroundColor: const Color(0xFFF2F2F2),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 500),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  basarili ? Icons.check_circle : Icons.cancel,
                  color: basarili ? Colors.green : Colors.red,
                  size: 80,
                ),
                const SizedBox(height: 24),
                Text(
                  basarili
                      ? 'Randevunuz başarıyla oluşturuldu\nTarih: ${tarih.day}/${tarih.month}/${tarih.year}'
                      : 'Randevu oluşturulamadı!',
                  style: const TextStyle(fontSize: 18),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => const ana_ekran()),
                    );
                  },
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                  child: const Text('Ana Sayfaya Dön'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
