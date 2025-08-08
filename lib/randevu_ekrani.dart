import 'package:flutter/material.dart';
import 'ana_ekran.dart';
import 'randevu_sonuc.dart';

class randevu_ekrani extends StatefulWidget {
  const randevu_ekrani({super.key});

  @override
  State<randevu_ekrani> createState() => _randevu_ekraniState();
}

class _randevu_ekraniState extends State<randevu_ekrani> {
  final TextEditingController aciklamaController = TextEditingController();
  DateTime? secilenTarih;

  void tarihSec(BuildContext context) async {
    final secilen = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
    );
    if (secilen != null) {
      setState(() {
        secilenTarih = secilen;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Randevu Oluştur'),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 1,
      ),
      backgroundColor: const Color(0xFFF2F2F2),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 500),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                TextField(
                  controller: aciklamaController,
                  decoration: const InputDecoration(
                    labelText: 'Açıklama',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        secilenTarih != null
                            ? 'Tarih: ${secilenTarih!.day}/${secilenTarih!.month}/${secilenTarih!.year}'
                            : 'Tarih seçilmedi',
                      ),
                    ),
                    ElevatedButton(
                      onPressed: () => tarihSec(context),
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                      child: const Text('Tarih Seç'),
                    ),
                  ],
                ),
                const Spacer(),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      if (aciklamaController.text.isNotEmpty && secilenTarih != null) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => randevu_sonuc(
                              basarili: true,
                              tarih: secilenTarih!,
                            ),
                          ),
                        );
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Lütfen açıklama ve tarih seçin.')),
                        );
                      }
                    },
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                    child: const Text('Randevu Oluştur'),
                  ),
                ),
                const SizedBox(height: 12),
                TextButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => const ana_ekran()),
                    );
                  },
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
