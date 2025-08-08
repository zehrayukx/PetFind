import 'package:flutter/material.dart';
import 'package:petfind/ayarlar_ekrani.dart';
import 'package:petfind/bagis_ekrani.dart';
import 'package:petfind/ilan_olustur.dart';
import 'package:petfind/profil_ekrani.dart';
import 'package:petfind/randevu_ekrani.dart';
import 'package:petfind/veteriner_ekrani.dart';
import 'dost_filtre.dart';
import 'mesajlar_ekrani.dart';

class ana_ekran extends StatelessWidget {
  const ana_ekran({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F2F2), // girişle aynı
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 500), // genişliği sınırla
            child: Padding(
              padding: const EdgeInsets.all(16), // kenardan boşluk
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const CircleAvatar(
                        radius: 30,
                        backgroundImage: AssetImage('assets/profil.jpg'), // görsel uzantın buysa jpg olmalı
                      ),
                      const SizedBox(width: 12),
                      const Text(
                        'Merhaba, Can!',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w600,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // kartlar
                  Expanded(
                    child: GridView.count(
                      crossAxisCount: 2,
                      mainAxisSpacing: 12,
                      crossAxisSpacing: 12,
                      children: [
                        // sadece bu kart aktif yönlendiriliyor
                        _anaKart(
                          context,
                          'İlan Oluştur',
                          Icons.pets,
                          Colors.orange,
                              () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => const ilan_olustur()),
                            );
                          },
                        ),

                        // diğer kartlar şimdilik boş
                        _anaKart(
                          context,
                          'Yakınımdaki Dostlar',
                          Icons.map,
                          Colors.amber.shade700,
                              () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => const dost_filtre()),
                            );
                          },
                        ),
                        _anaKart(
                          context,
                          'Veteriner Klinikleri',
                          Icons.medical_services,
                          Colors.purple,
                              () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => const veteriner_ekrani()),
                            );
                          },
                        ),

                        _anaKart(
                          context,
                          'Profilim',
                          Icons.person,
                          Colors.black87,
                              () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (_) => const profil_ekrani()),
                            );
                          },
                        ),

                        _anaKart(
                          context,
                          'Randevu Oluştur',
                          Icons.event_available,
                          Colors.deepOrange,
                              () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (_) => const randevu_ekrani()),
                            );
                          },
                        ),

                        _anaKart(
                          context,
                          'Mesajlarım',
                          Icons.message,
                          Colors.teal.shade700,
                              () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (_) => const mesajlar_ekrani()),
                            );
                          },
                        ),
                      _anaKart(
                        context,
                        'Ayarlar',
                        Icons.settings,
                        Colors.grey.shade800,
                            () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => const ayarlar_ekrani()),
                          );
                        },
                      ),

                        _anaKart(
                          context,
                          'Bağış Yap',
                          Icons.favorite,
                          Colors.redAccent,
                              () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (_) => const bagis_ekrani()),
                            );
                          },
                        ),


                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // kart tasarımı - yönlendirme fonksiyonu da ekleniyor
  Widget _anaKart(BuildContext context, String baslik, IconData ikon, Color renk, VoidCallback? onTap) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 4,
            offset: Offset(0, 2),
          )
        ],
      ),
      child: InkWell(
        onTap: onTap,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(ikon, size: 40, color: renk),
            const SizedBox(height: 10),
            Text(
              baslik,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
            )
          ],
        ),
      ),
    );
  }
}
