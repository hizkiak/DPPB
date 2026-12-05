import 'package:flutter/material.dart';

class BerandaPage extends StatelessWidget {
  const BerandaPage({
    super.key,
    required this.namaPetugas,
    required this.loketBuka,
    required this.onStatusChanged,
    required this.jumlahKategori,
  });

  final String namaPetugas;
  final bool loketBuka;
  final ValueChanged<bool> onStatusChanged;
  final int jumlahKategori;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
      children: [
        _buildBanner(),
        const SizedBox(height: 20),
        Text(
          'Ringkasan',
          style: Theme.of(context).textTheme.titleLarge
              ?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 6),
        Text(
          'Pantau aktivitas bank sampah Kota Bandung.',
          style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            Expanded(
              child: _summaryCard(
                icon: Icons.category_outlined,
                label: 'Kategori sampah',
                value: '$jumlahKategori',
                tint: const Color(0xFFE6F5EB),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _summaryCard(
                icon: Icons.receipt_long_outlined,
                label: 'Transaksi setoran',
                value: '24',
                tint: const Color(0xFFFFF2DE),
              ),
            ),
          ],
        ),
        const SizedBox(height: 18),
        _profileCard(),
        const SizedBox(height: 14),
        Card(
          elevation: 0,
          color: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          child: SwitchListTile.adaptive(
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 18,
              vertical: 4,
            ),
            secondary: CircleAvatar(
              backgroundColor: const Color.fromARGB(255, 240, 240, 240),
              child: Icon(
                Icons.storefront_outlined,
                color: const Color.fromARGB(255, 17, 17, 209),
              ),
            ),
            title: const Text(
              'Status loket',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text(
              loketBuka ? 'Loket sedang buka' : 'Loket sedang tutup',
            ),
            value: loketBuka,
            activeColor: const Color.fromARGB(255, 17, 17, 209),
            onChanged: onStatusChanged,
          ),
        ),
      ],
    );
  }

  Widget _buildBanner() {
    return Stack(
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.fromLTRB(22, 24, 22, 24),
          decoration: BoxDecoration(
            color: const Color.fromARGB(255, 28, 15, 209),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 28),
              const Text(
                'BANK SAMPAH\nKOTA BANDUNG',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 25,
                  height: 1.15,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'Kelola sampah hari ini, jaga bumi untuk esok.',
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.88),
                  fontSize: 13,
                ),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Icon(
                    Icons.waving_hand_outlined,
                    color: const Color.fromARGB(255, 17, 17, 209),
                    size: 18,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Halo, $namaPetugas',
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        Positioned(
          top: 16,
          right: 16,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
            decoration: BoxDecoration(
              color: loketBuka ? const Color.fromARGB(255, 17, 17, 209) : const Color.fromARGB(255, 209, 17, 17),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.circle,
                  size: 8,
                  color: loketBuka
                      ? const Color.fromARGB(255, 17, 17, 209)
                      : const Color.fromARGB(255, 209, 17, 17),
                ),
                const SizedBox(width: 6),
                Text(
                  loketBuka ? 'BUKA' : 'TUTUP',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: loketBuka
                        ? const Color.fromARGB(255, 17, 17, 209)
                        : const Color.fromARGB(255, 209, 17, 17),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _summaryCard({
    required IconData icon,
    required String label,
    required String value,
    required Color tint,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 19,
            backgroundColor: tint,
            child: Icon(
              icon,
              size: 20,
              color: const Color.fromARGB(255, 17, 17, 209),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 23),
          ),
          const SizedBox(height: 3),
          Text(
            label,
            style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
          ),
        ],
      ),
    );
  }

  Widget _profileCard() {
    return Card(
      elevation: 0,
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Profil Petugas',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 14),
            _profileRow(Icons.person_outline, 'Nama', namaPetugas),
            const SizedBox(height: 12),
            _profileRow(Icons.badge_outlined, 'ID Petugas', '707012500130'),
            const SizedBox(height: 12),
            _profileRow(Icons.location_on_outlined, 'Unit', 'Bandung'),
          ],
        ),
      ),
    );
  }

  Widget _profileRow(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, size: 19, color: const Color.fromARGB(255, 17, 17, 209)),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            label,
            style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
          ),
        ),
        Flexible(
          child: Text(
            value,
            textAlign: TextAlign.right,
            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
          ),
        ),
      ],
    );
  }
}
