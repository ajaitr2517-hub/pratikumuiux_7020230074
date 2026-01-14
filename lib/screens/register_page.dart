import 'package:flutter/material.dart';
// ignore: unused_import
import 'login_page.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  _RegisterPageState createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  // Kunci untuk validasi form sesuai pola di Login Page
  final _formKey = GlobalKey<FormState>(); 

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(20), // Konsisten dengan Login Page
        child: Form(
          key: _formKey, // Menghubungkan Form dengan kunci validasi
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Daftar Akun",
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 30),
              
              // Input Nama Lengkap
              TextFormField(
                decoration: InputDecoration(
                  labelText: "Nama Lengkap",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Masukkan nama lengkap Anda';
                  }
                  return null;
                },
              ),
              SizedBox(height: 15),
              
              // Input Email (Mengikuti validator Login Page)
              TextFormField(
                decoration: InputDecoration(
                  labelText: "Email",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || !value.contains('@')) {
                    return 'Masukkan email valid';
                  }
                  return null;
                },
              ),
              SizedBox(height: 15),
              
              // Input Password (Mengikuti validator Login Page)
              TextFormField(
                obscureText: true,
                decoration: InputDecoration(
                  labelText: "Password",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.length < 6) {
                    return 'Minimal 6 karakter';
                  }
                  return null;
                },
              ),
              SizedBox(height: 25),
              
              // Tombol Daftar
              ElevatedButton(
                onPressed: () {
                  // Validasi input sebelum memproses pendaftaran
                  if (_formKey.currentState!.validate()) {
                    // Setelah daftar berhasil, arahkan kembali ke Login
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Pendaftaran Berhasil! Silahkan Login')),
                    );
                  }
                },
                child: Text("Daftar"),
              ),
              
              // Kembali ke Halaman Login
              TextButton(
                onPressed: () => Navigator.pop(context), // Menggunakan pop untuk kembali
                child: Text("Sudah punya akun? Masuk di sini"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}