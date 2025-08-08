import 'package:flutter/material.dart';
import 'ana_ekran.dart';

class veteriner_ekrani extends StatefulWidget {
  const veteriner_ekrani({super.key});

  @override
  State<veteriner_ekrani> createState() => _veteriner_ekraniState();
}

class _veteriner_ekraniState extends State<veteriner_ekrani> {
  String? secilenIl;
  String? secilenIlce;
  List<Map<String, String>> klinikler = [];
  bool yukleniyor = false;

  final Map<String, List<String>> ilceler = {
    'İstanbul': ['Kadıköy', 'Üsküdar', 'Beşiktaş'],
    'Ankara': ['Çankaya', 'Keçiören'],
    'İzmir': ['Bornova', 'Konak'],
  };

  Future<void> klinikAra() async {
    if (secilenIl == null || secilenIlce == null) return;

    setState(() => yukleniyor = true);

    // 🧠 Burada yapay zekadan veri çekecek kod olacak (örnek verilerle simüle ettik)
    await Future.delayed(const Duration(seconds: 1));
    klinikler = [
      {
        'isim': 'VetCare',
        'adres': 'Örnek Mah. 100. Sk. No: 10 $secilenIlce',
        'tel': '0212 123 45 67'
      },
      {
        'isim': 'Animalia',
        'adres': 'Fenerbahçe Mah. Sahil Yolu No: 25 $secilenIlce',
        'tel': '0212 234 56 78'
      }
    ];

    setState(() => yukleniyor = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F2F2),
      appBar: AppBar(
        title: const Text('Veteriner Klinikleri'),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 1,
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 500),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                DropdownButtonFormField<String>(
                  value: secilenIl,
                  decoration: const InputDecoration(
                    labelText: 'İl Seç',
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
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  value: secilenIlce,
                  decoration: const InputDecoration(
                    labelText: 'İlçe Seç',
                    border: OutlineInputBorder(),
                  ),
                  onChanged: (deger) {
                    setState(() {
                      secilenIlce = deger;
                    });
                  },
                  items: (secilenIl != null ? ilceler[secilenIl]! : <String>[])
                      .map<DropdownMenuItem<String>>((ilce) {
                    return DropdownMenuItem<String>(
                      value: ilce,
                      child: Text(ilce),
                    );
                  }).toList(),

                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: klinikAra,
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                  child: const Text('Klinikleri Göster'),
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: yukleniyor
                      ? const Center(child: CircularProgressIndicator())
                      : klinikler.isEmpty
                      ? const Center(child: Text('Klinik bulunamadı :('))
                      : ListView.builder(
                    itemCount: klinikler.length,
                    itemBuilder: (context, index) {
                      final k = klinikler[index];
                      return Card(
                        margin: const EdgeInsets.symmetric(vertical: 8),
                        child: ListTile(
                          leading: const Icon(Icons.local_hospital, color: Colors.teal),
                          title: Text(k['isim'] ?? ''),
                          subtitle: Text(k['adres'] ?? ''),
                          trailing: ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                            child: const Text('Randevu Al'),
                          ),
                        ),
                      );
                    },
                  ),
                ),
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
    );
  }
}
