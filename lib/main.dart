import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    home: HomePage()
  ));
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Toko Bunga Online"),
        backgroundColor: Colors.grey.shade300,
        actions: [
          Row(
            children: const [
              Text(
                "Selamat datang, Pelanggan",
                style: TextStyle(color: Colors.black, fontSize: 14),
              ),
              SizedBox(width: 16),
              CircleAvatar(
                radius: 18,
                backgroundColor: Colors.grey,
                child: Icon(Icons.person, color: Colors.white),
              ),
              SizedBox(width: 12), 
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          // Banner
          Container(
            height: 100,
            width: double.infinity,
            margin: const EdgeInsets.all(8),
            alignment: Alignment.center,
            color: Colors.grey.shade300,
            child: const Text("Banner Promo"),
          ),

          Center(
            child: Container(
              width: 250,
              margin: const EdgeInsets.symmetric(vertical: 6),
              padding: const EdgeInsets.all(12),
              color: Colors.grey.shade300,
              child: const Text("Cari bunga..."),
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Column(
              children: [
                const Text(
                  "Kategori Bunga",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    kategoriBox("Mawar"),
                    kategoriBox("Tulip"),
                    kategoriBox("Anggrek"),
                    kategoriBox("Bouquet"),
                  ],
                ),
              ],
            ),
          ),

          Expanded(
            child: GridView.count(
              crossAxisCount: 4, // 4 kolom
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
              padding: const EdgeInsets.all(8),
              children: [
                bungaBox("Mawar", "Rp 50.000", "Stok: 20"),
                bungaBox("Tulip", "Rp 65.000", "Stok: 10"),
                bungaBox("Anggrek", "Rp 120.000", "Stok: 5"),
                bungaBox("Bouquet", "Rp 200.000", "Stok: 7"),
                bungaBox("Melati", "Rp 15.000", "Stok: 25"),
                bungaBox("Lily", "Rp 75.000", "Stok: 12"),
                bungaBox("Daisy", "Rp 30.000", "Stok: 18"),
                bungaBox("Orchid", "Rp 150.000", "Stok: 8"),
              ],
            ),
          ),
        ],
      ),

      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
              icon: Icon(Icons.shopping_cart), label: "Keranjang"),
          BottomNavigationBarItem(
              icon: Icon(Icons.list_alt), label: "Pesanan"),
          BottomNavigationBarItem(
              icon: Icon(Icons.person), label: "Profil"),
        ],
      ),
    );
  }

  static Widget kategoriBox(String text) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4),
      padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black26),
        color: Colors.grey.shade300,
      ),
      child: Text(text),
    );
  }

  static Widget bungaBox(String nama, String harga, String stok) {
    return Container(
      padding: const EdgeInsets.all(8),
      color: Colors.grey.shade300,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.local_florist, size: 30),
          const SizedBox(height: 5),
          Text(nama, style: const TextStyle(fontWeight: FontWeight.bold)),
          Text(harga),
          Text(stok),
          const SizedBox(height: 5),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.grey.shade400,
              foregroundColor: Colors.black,
            ),
            child: const Text("Tambah"),
          ),
        ],
      ),
    );
  }
}