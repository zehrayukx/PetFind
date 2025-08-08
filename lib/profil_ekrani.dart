import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import 'ana_ekran.dart';

class profil_ekrani extends StatefulWidget {
  const profil_ekrani({super.key});

  @override
  State<profil_ekrani> createState() => _profil_ekraniState();
}

class _profil_ekraniState extends State<profil_ekrani> {
  final TextEditingController hakkimda = TextEditingController();
  final TextEditingController telefon = TextEditingController();
  final TextEditingController gmail = TextEditingController();

  File? profilFoto;
  final picker = ImagePicker();

  Future<void> profilFotoDegistir() async {
    final secilen = await picker.pickImage(source: ImageSource.gallery);
    if (secilen != null) {
      setState(() {
        profilFoto = File(secilen.path);
      });
    }
  }

  void kaydet() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Bilgileriniz kaydedilmiş varsayıldı 😅')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F2F2),
      appBar: AppBar(
        title: const Text('Profilim'),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                const SizedBox(height: 12),
                CircleAvatar(
                  radius: 48,
                  backgroundImage:
                  profilFoto != null ? FileImage(profilFoto!) : null,
                  child: profilFoto == null ? const Icon(Icons.person, size: 48) : null,
                ),
                TextButton(
                  onPressed: profilFotoDegistir,
                  child: const Text('Profil Fotoğrafını Değiştir'),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: hakkimda,
                  maxLines: 3,
                  decoration: const InputDecoration(
                    labelText: 'Hakkımda',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: telefon,
                  decoration: const InputDecoration(
                    labelText: 'Telefon (isteğe bağlı)',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: gmail,
                  decoration: const InputDecoration(
                    labelText: 'Gmail (isteğe bağlı)',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: kaydet,
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                  child: const Text('Kaydet'),
                ),
                const Spacer(),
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
