import 'package:flutter/material.dart';

class SetoranPage extends StatelessWidget {
  const SetoranPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircleAvatar(
              radius: 38,
              backgroundColor: const Color.fromARGB(255, 240, 240, 240),
              child: Icon(
                Icons.recycling_outlined,
                size: 38,
                color: const Color.fromARGB(255, 17, 17, 209),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Setoran Sampah',
              style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              'Menu setoran siap digunakan untuk mencatat sampah dari warga.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey.shade600),
            ),
          ],
        ),
      ),
    );
  }
}