import 'package:flutter/material.dart';
import 'cart_screen.dart'; // Import sesuai foto 7
import 'profile_screen.dart'; // Import sesuai foto 7
import '../widgets/product_card.dart';
import '../models/product_model.dart';

// Buat daftar data dummy di luar atau di dalam State
final List<Product> dummyProducts = [
  Product(
    name: "Sepatu Olahraga", 
    price: "Rp 450.000",
    description: "Sepatu lari ringan dengan bantalan empuk, cocok untuk marathon maupun penggunaan harian.",
  ),
  Product(
    name: "Tas Punggung", 
    price: "Rp 250.000",
    description: "Tas ransel tahan air dengan kapasitas 20 liter, memiliki kompartemen khusus laptop.",
  ),
  Product(
    name: "Topi Hitam", 
    price: "Rp 85.000",
    description: "Topi baseball berbahan katun berkualitas dengan pengatur ukuran di bagian belakang.",
  ),
  // ... tambahkan deskripsi untuk produk lainnya
];
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    const ProductGridScreen(),
    const CartScreen(), // Memanggil file cart_screen.dart
    const ProfileScreen(), // Memanggil file profile_screen.dart
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _selectedIndex == 0 ? _buildAppBar() : null,
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Produk'),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: 'Keranjang'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profil'),
        ],
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      title: TextField(
        decoration: InputDecoration(
          hintText: "Cari produk impian...",
          prefixIcon: const Icon(Icons.search),
          filled: true,
          fillColor: Colors.grey[100],
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }
}

// Implementasi terbaru ProductGridScreen dari foto 9
class ProductGridScreen extends StatelessWidget {
  const ProductGridScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(15.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Produk Terbaru",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 15),
          Expanded(
            child: GridView.builder(
              itemCount: dummyProducts.length, // Gunakan panjang dummyProducts
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 0.75,
              ),
              itemBuilder: (context, index) {
                // Masukkan data product ke ProductCard
                return ProductCard(product: dummyProducts[index]);
              },
            ),
          ),
        ],
      ),
    );
  }
}