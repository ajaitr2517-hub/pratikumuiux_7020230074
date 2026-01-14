import 'package:flutter/material.dart';
import '../models/product_model.dart';

class ProductDetailScreen extends StatelessWidget {
  final Product product;

  const ProductDetailScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Penggunaan Stack untuk menumpuk tombol kembali di atas gambar
            Stack(
              children: [
                Container(
                  height: 300,
                  width: double.infinity,
                  color: Colors.blue[50],
                  child: const Icon(Icons.image, size: 100, color: Colors.grey),
                ),
                // Tombol Kembali
                SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: CircleAvatar(
                      backgroundColor: Colors.white,
                      child: IconButton(
                        icon: const Icon(Icons.arrow_back, color: Colors.black),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.name,
                    style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    product.price,
                    style: const TextStyle(
                      fontSize: 20, 
                      color: Colors.blue, 
                      fontWeight: FontWeight.bold
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                "Deskripsi Produk",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
const SizedBox(height: 10),
Text(
  product.description, // Data sekarang diambil secara dinamis dari model
  style: const TextStyle(fontSize: 16, color: Colors.grey),
),
                ],
              ),
            ),
          ],
        ),
      ),
      // Tombol Beli di bagian bawah
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(15.0),
        child: ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blueAccent,
            padding: const EdgeInsets.symmetric(vertical: 15),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          ),
          child: const Text(
            "Tambah ke Keranjang",
            style: TextStyle(fontSize: 18, color: Colors.white),
          ),
        ),
      ),
    );
  }
}