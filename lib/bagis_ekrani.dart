import 'package:flutter/material.dart';
import 'ana_ekran.dart';

class bagis_ekrani extends StatefulWidget {
  const bagis_ekrani({super.key});

  @override
  State<bagis_ekrani> createState() => _bagis_ekraniState();
}

class _bagis_ekraniState extends State<bagis_ekrani> {
  int? secilenMiktar;

  final List<int> bagisMiktarlari = [50, 100, 250];

  void bagisYap() {
    if (secilenMiktar == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Lütfen bir bağış miktarı seçiniz.')),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('$secilenMiktar₺ bağışınız alınmıştır, teşekkürler!')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F2F2),
      appBar: AppBar(
        title: const Text('Bağış Yap'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        centerTitle: true,
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 500),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                const SizedBox(height: 16),
                const Text(
                  'Barınaklara destek olmak ister misiniz?\nYaptığınız her bağış, bir cana umut olur.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16),
                ),
                const SizedBox(height: 24),
                const Text(
                  'Bağış Miktarını Seçin',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                Column(
                  children: bagisMiktarlari.map((miktar) {
                    return RadioListTile<int>(
                      title: Text('$miktar₺'),
                      value: miktar,
                      groupValue: secilenMiktar,
                      onChanged: (val) {
                        setState(() {
                          secilenMiktar = val;
                        });
                      },
                    );
                  }).toList(),
                ),
                const SizedBox(height: 10),
                ElevatedButton(
                  onPressed: bagisYap,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 12),
                  ),
                  child: const Text('Bağış Yap'),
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
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
