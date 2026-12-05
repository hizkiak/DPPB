import 'package:flutter/material.dart';

class TabProfil extends StatelessWidget {
  const TabProfil({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircleAvatar(radius: 48, child: Icon(Icons.person, size: 48)),
          SizedBox(height: 16),
          Text(
            'Warga Kota Bandung',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 4),
          Text('Kelurahan Braga, Kecamatan Sumur Bandung'),
          SizedBox(height: 4),
          Text('Kota Bandung, Jawa Barat'),
        ],
      ),
    );
  }
}
