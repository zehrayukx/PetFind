import 'package:flutter/material.dart';
import 'ana_ekran.dart';
import 'dostlar_ekrani.dart';

class dost_filtre extends StatefulWidget {
  const dost_filtre({super.key});

  @override
  State<dost_filtre> createState() => _dost_filtreState();
}

class _dost_filtreState extends State<dost_filtre> {
  String? secilenTur;
  String? secilenIl;
  String? secilenIlce;

  final Map<String, List<String>> ilceler = {
    'İstanbul': ['Kadıköy', 'Üsküdar', 'Beşiktaş'],
    'Ankara': ['Çankaya', 'Keçiören'],
    'İzmir': ['Bornova', 'Konak'],
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Yakınımdaki Dostlar'),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 1,
      ),
      backgroundColor: const Color(0xFFF2F2F2),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 500),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                DropdownButtonFormField<String>(
                  value: secilenTur,
                  decoration: const InputDecoration(
                    labelText: 'Dost Türü',
                    border: OutlineInputBorder(),
                  ),
                  onChanged: (deger) => setState(() => secilenTur = deger),
                  items: ['Kedi', 'Köpek', 'Kuş'].map((tur) {
                    return DropdownMenuItem(value: tur, child: Text(tur));
                  }).toList(),
                ),
                const SizedBox(height: 16),

                DropdownButtonFormField<String>(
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
                const SizedBox(height: 16),

                DropdownButtonFormField<String>(
                  value: secilenIlce,
                  decoration: const InputDecoration(
                    labelText: 'İlçe (isteğe bağlı)',
                    border: OutlineInputBorder(),
                  ),
                  onChanged: (deger) => setState(() => secilenIlce = deger),
                  items: (secilenIl != null ? ilceler[secilenIl]! : <String>[]).map((ilce) {
                    return DropdownMenuItem(value: ilce, child: Text(ilce));
                  }).toList(),
                ),
                const SizedBox(height: 24),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      if (secilenTur != null && secilenIl != null) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => dostlar_ekrani(
                              tur: secilenTur!,
                              il: secilenIl!,
                              ilce: secilenIlce,
                            ),
                          ),
                        );
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Tür ve İl seçimi zorunludur.')),
                        );
                      }
                    },
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                    child: const Text('Dostlara Git'),
                  ),
                ),
                const SizedBox(height: 16),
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
