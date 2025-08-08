import 'package:flutter/material.dart';
import 'dart:io';

class barinak_randevu_ekrani extends StatefulWidget {
  const barinak_randevu_ekrani({super.key});

  @override
  State<barinak_randevu_ekrani> createState() => _barinak_randevu_ekraniState();
}

class _barinak_randevu_ekraniState extends State<barinak_randevu_ekrani> {
  final List<String> barinaklar = [
    'Fatih Belediyesi Sahipsiz Hayvan Geçici Bakımevi',
    'Kadıköy Belediyesi Geçici Hayvan Bakımevi',
    'Bağcılar Belediyesi Hayvan Barınağı',
    'Ankara Büyükşehir Belediyesi Sahipsiz Hayvan Barınağı',
    'İzmir Büyükşehir Belediyesi Geçici Bakımevi',
    'Antalya Büyükşehir Belediyesi Hayvan Barınağı',
    'Bursa Büyükşehir Belediyesi Hayvan Bakımevi',
    'Adana Büyükşehir Belediyesi Barınak'
  ];

  DateTime? secilenTarih;
  String? aktifBarinak;
  String sonuc = '';

  Future<void> tarihSec(String barinak) async {
    final DateTime? tarih = await showDatePicker(
      context: context,
      initialDate: DateTime.now().add(const Duration(days: 1)),
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
    );

    if (tarih != null) {
      setState(() {
        secilenTarih = tarih;
        aktifBarinak = barinak;

        if (tarih.weekday == DateTime.monday) {
          sonuc = 'Bu gün barınak ziyareti yapılamaz. Başka tarih seçiniz.';
        } else {
          sonuc = 'Randevunuz oluşturuldu: ${tarih.day}.${tarih.month}.${tarih.year}';
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Barınak Randevusu'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        centerTitle: true,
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
                const Text(
                  'Randevu almak istediğiniz barınağı seçiniz:',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: ListView.builder(
                    itemCount: barinaklar.length,
                    itemBuilder: (context, index) {
                      return Card(
                        margin: const EdgeInsets.symmetric(vertical: 8),
                        child: ListTile(
                          title: Text(barinaklar[index]),
                          trailing: ElevatedButton(
                            onPressed: () => tarihSec(barinaklar[index]),
                            style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                            child: const Text('Randevu Al'),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 12),
                if (sonuc.isNotEmpty)
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(color: Colors.grey.shade300),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      sonuc,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: sonuc.contains('yapılamaz') ? Colors.red : Colors.green,
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                const SizedBox(height: 12),
                TextButton(
                  onPressed: () {
                    Navigator.pop(context); // geri ana sayfaya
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
