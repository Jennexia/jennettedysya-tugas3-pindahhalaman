import 'package:flutter/material.dart';
import 'package:flutter_projectpertama/product_form.dart';
import 'package:flutter_projectpertama/product.detail.dart';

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
        title: const Text('Data Produk'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          GestureDetector(
            child: const Icon(Icons.favorite),
            onTap: () async {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ProductForm()),
              );
            },
          ),
        ],
      ),
      body: ListView(
        children: [
          ItemProduk(kodeProduk: 'K001', namaProduk: 'Kulkas', harga: 2500000),
          ItemProduk(kodeProduk: 'T001', namaProduk: 'TV', harga: 5000000),
          ItemProduk(
            kodeProduk: 'M001',
            namaProduk: 'Mesin Cuci',
            harga: 1500000,
          ),
          ItemProduk(kodeProduk: 'A001', namaProduk: 'AC', harga: 1000000),
          ItemProduk(
            kodeProduk: 'P001',
            namaProduk: 'Proyektor',
            harga: 600000,
          ),
        ],
      ),
    );
  }
}

class ItemProduk extends StatelessWidget {
  final String kodeProduk;
  final String namaProduk;
  final int harga;

  const ItemProduk({
    this.kodeProduk = '',
    this.namaProduk = '',
    this.harga = 0,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      child: Card(
        child: ListTile(
          title: Text(namaProduk),
          subtitle: Text(harga.toString()),
        ),
      ),
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) => ProductDetail(
              kodeProduk: kodeProduk,
              namaProduk: namaProduk,
              harga: harga,
            ),
          ),
        );
      },
    );
  }
}
