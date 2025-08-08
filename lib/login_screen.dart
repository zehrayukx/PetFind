import 'package:flutter/material.dart';
import 'register_screen.dart';
import 'ana_ekran.dart';

//  giris ekranı
class login_screen extends StatelessWidget {
  const login_screen({super.key}); // keyle ilgili bişi gerek

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFFFF),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min, // ortala
          children: [
            Image.asset(
              'assets/paw_log.png',
              height: 180,
              width: 180,
            ),
            const SizedBox(height: 0),
            const Text(
              'PetFind',
              style: TextStyle(
                fontSize: 48,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 20),

            // e posta kutusu
            SizedBox(
              width: 280,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8), // biraz boşluk
                child: TextField(
                  decoration: const InputDecoration(
                    hintText: 'E-posta',
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),

            // sifre kısımı
            SizedBox(
              width: 280,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: TextField(
                  obscureText: true, // yıldızlı
                  decoration: const InputDecoration(
                    hintText: 'Şifre',
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // GİRİŞ butonuu
            ElevatedButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const ana_ekran()),
                );
              },
              // şuan bişey yok
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue, //
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
              ),
              child: const Text('Giriş Yap'),
            ),

            const SizedBox(height: 10),

            // sifre unutulduysa
            TextButton(
              onPressed: () {
                // buraya yönlendirme gelir
              },
              child: const Text('Şifrenizi mi unuttunuz?'),
            ),

            const SizedBox(height: 10),

            // kayit ekranına gidiş
            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const register_screen()),
                );
              },
              child: const Text('Hesabınız yok mu? Kayıt olun!'),
            ),
          ],
        ),
      ),
    );
  }
}
