import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// ==========================================
// 1. Root Aplikasi
// ==========================================
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Katalog Produk Dinamis',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrange),
        useMaterial3: true,
      ),
      darkTheme: ThemeData.dark(),
      themeMode: ThemeMode.system,
      home: const ProductCatalogPage(),
    );
  }
}

// ==========================================
// 2. Halaman Utama: Katalog Produk
// ==========================================
class ProductCatalogPage extends StatefulWidget {
  const ProductCatalogPage({super.key});

  @override
  State<ProductCatalogPage> createState() => _ProductCatalogPageState();
}

class _ProductCatalogPageState extends State<ProductCatalogPage> {
  double _spacing = 10; // jarak antar item
  double _scaleFactor = 1.0; // skala elemen produk
  int _selectedIndex = -1; // produk yang diklik

  // Data produk dummy
  final List<Map<String, dynamic>> _products = List.generate(
    8,
    (index) => {
      "name": "Produk ${index + 1}",
      "price": (index + 1) * 10000,
      "color": Colors.primaries[index % Colors.primaries.length],
    },
  );

  @override
  Widget build(BuildContext context) {
    // ==========================================
    // Menggunakan MediaQuery untuk Responsivitas
    // ==========================================
    var screenWidth = MediaQuery.of(context).size.width;
    int crossAxisCount = 2;

    if (screenWidth > 800) {
      crossAxisCount = 4; // layar besar (tablet / desktop)
    } else if (screenWidth > 600) {
      crossAxisCount = 3; // tablet kecil
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("Katalog Produk Dinamis"),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // ==========================================
          // 3. Kontrol interaktif: Slider & Tombol
          // ==========================================
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                const Text("Atur Jarak Antar Item"),
                Slider(
                  value: _spacing,
                  min: 4,
                  max: 30,
                  divisions: 6,
                  label: "${_spacing.round()} px",
                  onChanged: (val) {
                    setState(() {
                      _spacing = val;
                    });
                  },
                ),
                ElevatedButton.icon(
                  onPressed: () {
                    setState(() {
                      _scaleFactor = _scaleFactor == 1.0 ? 1.2 : 1.0;
                    });
                  },
                  icon: const Icon(Icons.aspect_ratio),
                  label: const Text("Ubah Skala Produk"),
                ),
              ],
            ),
          ),

          // ==========================================
          // 4. Grid Produk Responsif
          // ==========================================
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  return GridView.builder(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: crossAxisCount,
                      crossAxisSpacing: _spacing,
                      mainAxisSpacing: _spacing,
                      childAspectRatio: 0.8 / _scaleFactor,
                    ),
                    itemCount: _products.length,
                    itemBuilder: (context, index) {
                      final product = _products[index];
                      bool isSelected = index == _selectedIndex;

                      // ==========================================
                      // 5. Animasi Implisit: AnimatedContainer
                      // ==========================================
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            _selectedIndex = isSelected
                                ? -1
                                : index; // toggle pilihan
                          });
                        },
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 400),
                          curve: Curves.easeInOut,
                          decoration: BoxDecoration(
                            color: isSelected
                                ? product["color"].shade300
                                : product["color"].shade100,
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black26,
                                blurRadius: isSelected ? 12 : 4,
                                offset: const Offset(2, 4),
                              ),
                            ],
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.shopping_bag,
                                color: Colors.white,
                                size: isSelected ? 60 : 40,
                              ),
                              const SizedBox(height: 10),
                              Text(
                                product["name"],
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: isSelected ? 20 : 16,
                                ),
                              ),
                              Text(
                                "Rp ${product["price"]}",
                                style: const TextStyle(
                                  color: Colors.black54,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
