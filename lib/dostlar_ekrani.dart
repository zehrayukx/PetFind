import 'package:flutter/material.dart';
import 'ana_ekran.dart';

class dostlar_ekrani extends StatelessWidget {
  final String tur;
  final String il;
  final String? ilce;

  const dostlar_ekrani({super.key, required this.tur, required this.il, this.ilce});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> tumDostlar = [
      {
        'isim': 'Karabaş',
        'tur': 'Köpek',
        'il': 'İstanbul',
        'ilce': 'Kadıköy',
        'foto_url': 'https://placedog.net/80/80?id=1'
      },
      {
        'isim': 'Pamuk',
        'tur': 'Kedi',
        'il': 'Ankara',
        'ilce': 'Çankaya',
        'foto_url': 'https://placekitten.com/80/80'
      },
      {
        'isim': 'Cici',
        'tur': 'Kuş',
        'il': 'İstanbul',
        'ilce': 'Üsküdar',
        'foto_url': 'https://loremflickr.com/80/80/bird'
      },
      {
        'isim': 'Tekir',
        'tur': 'Kedi',
        'il': 'İstanbul',
        'ilce': 'Kadıköy',
        'foto_url': 'https://placekitten.com/81/81'
      },
      {
        'isim': 'Minnoş',
        'tur': 'Kuş',
        'il': 'İzmir',
        'ilce': 'Konak',
        'foto_url': 'https://loremflickr.com/81/81/parrot'
      },
      {
        'isim': 'Paşa',
        'tur': 'Köpek',
        'il': 'Ankara',
        'ilce': 'Keçiören',
        'foto_url': 'https://placedog.net/81/81?id=2'
      },
    ];

    final List<Map<String, String>> filtreliDostlar = tumDostlar.where((d) {
      final turEslesiyor = d['tur'] == tur;
      final ilEslesiyor = d['il'] == il;
      final ilceEslesiyor = ilce == null || ilce == '' || d['ilce'] == ilce;
      return turEslesiyor && ilEslesiyor && ilceEslesiyor;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Yakındaki Dostlar'),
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
                if (filtreliDostlar.isEmpty)
                  const Expanded(
                    child: Center(child: Text('Uygun dost bulunamadı :(')),
                  )
                else
                  Expanded(
                    child: ListView.builder(
                      itemCount: filtreliDostlar.length,
                      itemBuilder: (context, index) {
                        final dost = filtreliDostlar[index];
                        return Card(
                          margin: const EdgeInsets.only(bottom: 12),
                          child: ListTile(
                            leading: ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: Image.network(
                                dost['foto_url'] ?? '',
                                width: 60,
                                height: 60,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) => const Icon(
                                  Icons.pets,
                                  size: 40,
                                  color: Colors.teal,
                                ),
                              ),
                            ),
                            title: Text(dost['isim'] ?? ''),
                            subtitle: Text('${dost['tur']} - ${dost['ilce']} / ${dost['il']}'),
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
                        MaterialPageRoute(builder: (context) => const ana_ekran()),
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
