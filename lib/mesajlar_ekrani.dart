import 'package:flutter/material.dart';
import 'ana_ekran.dart';
import 'mesaj_detay_ekrani.dart';

class mesajlar_ekrani extends StatelessWidget {
  const mesajlar_ekrani({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> mesajlar = [
      {'gonderen': 'Zehra', 'icerik': 'Merhaba, ilanınızı gördüm.'},
      {'gonderen': 'Can', 'icerik': 'Patili dostu sahiplenmek istiyorum.'},
      {'gonderen': 'DostBarınak', 'icerik': 'Yarın gelmeniz yeterli olacaktır.'},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mesajlarım'),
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
                Expanded(
                  child: ListView.builder(
                    itemCount: mesajlar.length,
                    itemBuilder: (context, index) {
                      final mesaj = mesajlar[index];
                      return Card(
                        margin: const EdgeInsets.only(bottom: 10),
                        child: ListTile(
                          leading: const Icon(Icons.message, color: Colors.teal),
                          title: Text(mesaj['gonderen'] ?? ''),
                          subtitle: Text(mesaj['icerik'] ?? ''),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => mesaj_detay_ekrani(
                                  gonderen: mesaj['gonderen'] ?? '',
                                  icerik: mesaj['icerik'] ?? '',
                                ),
                              ),
                            );
                          },
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (_) => const ana_ekran()),
                      );
                    },
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                    child: const Text('Ana Sayfaya Dön'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
