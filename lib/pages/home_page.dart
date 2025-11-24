import 'package:flutter/material.dart';
import '../models/item.dart'; 

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  List<Item> get items => const [
        Item(name: 'Sabun Mandi', price: 5000),
        Item(name: 'Shampoo', price: 12000),
        Item(name: 'Pasta Gigi', price: 8000),
        Item(name: 'Minyak Goreng 1l', price: 18000),
        Item(name: 'Gula Pasir 1kg', price: 15000),
      ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Daftar Belanja'),centerTitle: true,),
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
              child: ListTile(
                title: Text(item.name),
                subtitle: Text('Rp ${item.price}'),
                trailing: const Icon(Icons.arrow_forward_ios,size: 16),
              ), 
            ), 
          ); 
        },
      ), 
    ); 
  }
}