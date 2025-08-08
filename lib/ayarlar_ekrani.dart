import 'package:flutter/material.dart';
import 'ana_ekran.dart';

class ayarlar_ekrani extends StatefulWidget {
  const ayarlar_ekrani({super.key});

  @override
  State<ayarlar_ekrani> createState() => _ayarlar_ekraniState();
}

class _ayarlar_ekraniState extends State<ayarlar_ekrani> {
  bool bildirimAcik = true;
  bool karanlikMod = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F2F2),
      appBar: AppBar(
        title: const Text('Ayarlar'),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 24),
                const Text(
                  'Profil Bilgileri',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                const ListTile(
                  leading: Icon(Icons.person),
                  title: Text('Zehra Yüksel'),
                  subtitle: Text('zehra@example.com'),
                ),
                const SizedBox(height: 20),
                const Divider(),
                const SizedBox(height: 10),

                const Text(
                  'Uygulama Ayarları',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                SwitchListTile(
                  title: const Text('Bildirimleri Aç'),
                  value: bildirimAcik,
                  onChanged: (val) {
                    setState(() {
                      bildirimAcik = val;
                    });
                  },
                ),
                SwitchListTile(
                  title: const Text('Karanlık Mod'),
                  value: karanlikMod,
                  onChanged: (val) {
                    setState(() {
                      karanlikMod = val;
                    });
                  },
                ),
                const Spacer(),
                ElevatedButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => const ana_ekran()),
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
