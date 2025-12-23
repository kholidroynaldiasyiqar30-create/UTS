import 'package:flutter/material.dart';
import 'list_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Info Wisata')),
      body: Center(
        child: ElevatedButton(
          child: const Text('Lihat Daftar Wisata'),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const ListPage()),
            );
          },
        ),
      ),
    );
  }
}
