import 'package:flutter/material.dart';

class ProductPage extends StatefulWidget {
  const ProductPage({super.key});

  @override
  State<ProductPage> createState() => _ProductPageState();
}

class _ProductPageState extends State<ProductPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Produk'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: ListView(
        children: [
          Card(
            child: ListTile(
              title: const Text('Kulkas'),
              subtitle: const Text('Rp. 2.500.000'),
            ),
          ),
          Card(
            child: ListTile(
              title: const Text('TV'),
              subtitle: const Text('Rp. 5.000.000'),
            ),
          ),
          Card(
            child: ListTile(
              title: const Text('Mesin Cuci'),
              subtitle: const Text('Rp. 1.500.000'),
            ),
          ),
        ],
      ),
    );
  }
}
