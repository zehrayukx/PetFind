import 'package:flutter/material.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'ana_ekran.dart'; // Ana ekrana dönüş için eklendi

class ilan_olustur extends StatefulWidget {
  const ilan_olustur({super.key});

  @override
  State<ilan_olustur> createState() => _ilan_olusturState();
}

class _ilan_olusturState extends State<ilan_olustur> {
  String? secilenTur;
  String? secilenYas;
  String? secilenCinsiyet;
  String? secilenIl;
  String? secilenIlce;
  File? fotografDosya;
  final picker = ImagePicker();
  final TextEditingController saglikController = TextEditingController();
  final TextEditingController ozellikController = TextEditingController();

  final Map<String, List<String>> ilceler = {
    'İstanbul': ['Kadıköy', 'Üsküdar', 'Beşiktaş'],
    'Ankara': ['Çankaya', 'Keçiören', 'Mamak'],
    'İzmir': ['Bornova', 'Karşıyaka', 'Konak'],
  };

  Future<void> fotoSec() async {
    final secilmis = await picker.pickImage(source: ImageSource.gallery);
    if (secilmis != null) {
      setState(() {
        fotografDosya = File(secilmis.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDF5EB),
      appBar: AppBar(
        title: const Text('İlan Oluştur'),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 400),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Text(
                    'Dostunun Fotoğrafını Ekle',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 10),
                  GestureDetector(
                    onTap: fotoSec,
                    child: Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: fotografDosya != null
                          ? Image.file(fotografDosya!, fit: BoxFit.cover)
                          : const Icon(Icons.camera_alt, size: 40, color: Colors.teal),
                    ),
                  ),
                  const SizedBox(height: 20),

                  DropdownButtonFormField<String>(
                    value: secilenTur,
                    decoration: const InputDecoration(
                      labelText: 'Hayvanın Türü',
                      border: OutlineInputBorder(),
                    ),
                    onChanged: (deger) => setState(() => secilenTur = deger),
                    items: ['Köpek', 'Kedi', 'Kuş'].map((tur) {
                      return DropdownMenuItem(value: tur, child: Text(tur));
                    }).toList(),
                  ),
                  const SizedBox(height: 12),

                  Row(
                    children: [
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          value: secilenYas,
                          decoration: const InputDecoration(
                            labelText: 'Yaşı',
                            border: OutlineInputBorder(),
                          ),
                          onChanged: (deger) => setState(() => secilenYas = deger),
                          items: List.generate(20, (i) => (i + 1).toString()).map((yas) {
                            return DropdownMenuItem(value: yas, child: Text('$yas yaş'));
                          }).toList(),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          value: secilenCinsiyet,
                          decoration: const InputDecoration(
                            labelText: 'Cinsiyeti',
                            border: OutlineInputBorder(),
                          ),
                          onChanged: (deger) => setState(() => secilenCinsiyet = deger),
                          items: ['Erkek', 'Dişi'].map((c) {
                            return DropdownMenuItem(value: c, child: Text(c));
                          }).toList(),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  Row(
                    children: [
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          value: secilenIl,
                          decoration: const InputDecoration(
                            labelText: 'İl',
                            border: OutlineInputBorder(),
                          ),
                          onChanged: (deger) {
                            setState(() {
                              secilenIl = deger;
                              secilenIlce = null;
                            });
                          },
                          items: ilceler.keys.map((il) {
                            return DropdownMenuItem(value: il, child: Text(il));
                          }).toList(),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          value: secilenIlce,
                          decoration: const InputDecoration(
                            labelText: 'İlçe',
                            border: OutlineInputBorder(),
                          ),
                          onChanged: (deger) => setState(() => secilenIlce = deger),
                          items: (secilenIl != null && ilceler[secilenIl] != null
                              ? ilceler[secilenIl]!
                              : <String>[])
                              .map((ilce) => DropdownMenuItem(value: ilce, child: Text(ilce)))
                              .toList(),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  TextField(
                    controller: saglikController,
                    decoration: const InputDecoration(
                      labelText: 'Sağlık Durumu',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),

                  TextField(
                    controller: ozellikController,
                    maxLines: 3,
                    decoration: const InputDecoration(
                      labelText: 'Karakteristik Özellikleri',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 20),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('İlan kaydedildi!')),
                        );
                        Future.delayed(const Duration(seconds: 1), () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (context) => const ana_ekran()),
                          );
                        });
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      child: const Text('İlanı Kaydet', style: TextStyle(color: Colors.white)),
                    ),
                  ),

                  const SizedBox(height: 8),

                  TextButton(
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => const ana_ekran()),
                      );
                    },
                    child: const Text('Ana Sayfaya Dön'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
