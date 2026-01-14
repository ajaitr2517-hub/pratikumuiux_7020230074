import 'package:flutter/material.dart';
// import 'register_page.dart'; // Aktifkan baris ini jika file register_page.dart sudah dibuat
import 'home_page.dart'; // Pastikan file ini sudah ada dari langkah sebelumnya

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  // Key unik untuk mengidentifikasi Form dan melakukan validasi
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey, // Menghubungkan key dengan widget Form
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Masuk",
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 30),
              
              // Input Email
              TextFormField(
                decoration: InputDecoration(
                  labelText: "Email",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  // Validasi sederhana: Cek apakah kosong atau tidak ada simbol '@'
                  if (value == null || !value.contains('@')) {
                    return 'Masukkan email valid';
                  }
                  return null;
                },
              ),
              SizedBox(height: 15),
              
              // Input Password
              TextFormField(
                obscureText: true, // Menyembunyikan teks password
                decoration: InputDecoration(
                  labelText: "Password",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  // Validasi: Password minimal 6 karakter
                  if (value == null || value.length < 6) {
                    return 'Minimal 6 karakter';
                  }
                  return null;
                },
              ),
              SizedBox(height: 25),
              
              // Tombol Login
              ElevatedButton(
                onPressed: () {
                  // Mengecek apakah semua validator di atas lolos (valid)
                  if (_formKey.currentState!.validate()) {
                    // Jika valid, pindah ke HomePage
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => HomePage()),
                    );
                  }
                },
                child: Text("Login"),
              ),
              
              // Tombol ke Halaman Daftar
              TextButton(
                onPressed: () {
                  // Navigasi ke halaman Register (Kode RegisterPage belum dibuat)
                  // Navigator.push(
                  //   context,
                  //   MaterialPageRoute(builder: (context) => RegisterPage()),
                  // );
                  
                  // TAMPILAN SEMENTARA (Hapus baris ini nanti):
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Fitur Register belum dibuat"))
                  );
                },
                child: Text("Belum punya akun? Daftar sekarang"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}