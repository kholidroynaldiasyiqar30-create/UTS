import 'package:flutter/material.dart';
import '../data/wisata_data.dart';
import 'detail_page.dart';

class ListPage extends StatelessWidget {
  const ListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Daftar Wisata')),
      body: ListView.builder(
        itemCount: wisataList.length,
        itemBuilder: (context, index) {
          final wisata = wisataList[index];
          return Card(
            margin: const EdgeInsets.all(10),
            child: ListTile(
              leading: Image.network(
                wisata.gambar,
                width: 60,
                fit: BoxFit.cover,
              ),
              title: Text(wisata.nama),
              subtitle: Text(wisata.lokasi),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetailPage(wisata: wisata),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
