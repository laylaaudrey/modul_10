import 'package:flutter/material.dart';
import '../models/item.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  // List item dengan gambar
  List<Item> get items => const [
    Item(
      name: 'Sabun Mandi',
      price: 5000,
      image: 'assets/images/sabun.jpg',
    ),
    Item(
      name: 'Shampoo',
      price: 30000,
      image: 'assets/images/sampo.jpeg',
    ),
    Item(
      name: 'Pasta Gigi',
      price: 400000,
      image: 'assets/images/pastagigi.jpg',
    ),
    Item(
      name: 'Minyak Goreng 1l',
      price: 25000,
      image: 'assets/images/minyak.jpg',
    ),
    Item(
      name: 'Gula Pasir 1kg',
      price: 17450,
      image: 'assets/images/gula.jpg',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Belanja'),
        centerTitle: true,
      ),

      body: ListView.builder(
        itemCount: items.length,
        itemBuilder: (context, index) {
          final item = items[index];

          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: InkWell(
              onTap: () {
                Navigator.pushNamed(
                  context,
                  '/item',
                  arguments: item,
                );
              },

              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    // Gambar item
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.asset(
                        item.image,
                        width: 80,
                        height: 80,
                        fit: BoxFit.cover,
                      ),
                    ),

                    const SizedBox(width: 16),

                    // Nama dan Harga
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.name,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Rp ${item.price}',
                            style: const TextStyle(
                              fontSize: 14,
                              color: Colors.green,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const Icon(Icons.arrow_forward_ios, size: 16),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
