import 'package:flutter/material.dart';
import 'login_screen.dart';

class register_screen extends StatelessWidget {
  const register_screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFFFF),
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text('Kayıt Ol', style: TextStyle(color: Colors.black)),
        centerTitle: true,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 10),
              const Text(
                'PetFind Hesabı Oluştur',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 20),

              // ad soyad bilgisi alıncak
              SizedBox(
                width: 300,
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Ad Soyad',
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
              const SizedBox(height: 10),

              // email kutusu (zorunlu alan)
              SizedBox(
                width: 300,
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'E-posta',
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
              const SizedBox(height: 10),

              // şifre yazılacak alan (gizli)
              SizedBox(
                width: 300,
                child: TextField(
                  obscureText: true,
                  decoration: InputDecoration(
                    hintText: 'Şifre',
                    border: OutlineInputBorder(),
                    suffixIcon: Icon(Icons.lock),
                  ),
                ),
              ),
              const SizedBox(height: 10),

              // şifre tekrarı (uyuşmalı)
              SizedBox(
                width: 300,
                child: TextField(
                  obscureText: true,
                  decoration: InputDecoration(
                    hintText: 'Şifreyi Onayla',
                    border: OutlineInputBorder(),
                    suffixIcon: Icon(Icons.lock_outline),
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // kayıt olma butonu
              SizedBox(
                width: 300,
                height: 45,
                child: ElevatedButton(
                  onPressed: () {
                    bool kayitBasarili = true; // burası kontrolle değiştirilebilr

                    if (kayitBasarili) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Kaydoldunuz!')),
                      );
                      Future.delayed(const Duration(seconds: 1), () {
                        Navigator.pop(context); // girişe yönlendir
                      });
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Kayıt olunamadı!')),
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text('Kayıt Ol', style: TextStyle(color: Colors.white)),
                ),
              ),
              const SizedBox(height: 10),

              // giriş ekranına dönüş için
              TextButton(
                onPressed: () {
                  Navigator.pop(context); // giriş ekranına dönülcek
                },
                child: const Text('Zaten hesabınız var mı? Giriş Yap'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
