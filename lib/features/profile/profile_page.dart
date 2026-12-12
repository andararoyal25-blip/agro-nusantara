import 'package:flutter/material.dart';

import '../../core/theme.dart';
import '../../widgets/agro_logo.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  void _soon(BuildContext context, String what) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$what belum aktif. Tersedia di tahap berikutnya.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profil')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.border),
            ),
            child: Column(
              children: [
                const Row(children: [
                  AgroLogo(size: 52),
                  SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Tamu',
                            style: TextStyle(
                                fontSize: 17, fontWeight: FontWeight.w800)),
                        Text('Masuk untuk berbelanja dan berjualan',
                            style: TextStyle(
                                fontSize: 12, color: AppColors.muted)),
                      ],
                    ),
                  ),
                ]),
                const SizedBox(height: 16),
                FilledButton(
                  onPressed: () => _soon(context, 'Login'),
                  child: const Text('Masuk'),
                ),
                const SizedBox(height: 8),
                OutlinedButton(
                  onPressed: () => _soon(context, 'Pendaftaran'),
                  child: const Text('Daftar'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          for (final item in const [
            (Icons.receipt_long_outlined, 'Pesanan Saya'),
            (Icons.history, 'Riwayat Transaksi'),
            (Icons.chat_outlined, 'Chat'),
            (Icons.store_mall_directory_outlined, 'Jadi Penjual'),
            (Icons.help_outline, 'Bantuan'),
          ])
            Card(
              elevation: 0,
              color: Colors.white,
              margin: const EdgeInsets.only(bottom: 8),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
                side: const BorderSide(color: AppColors.border),
              ),
              child: ListTile(
                leading: Icon(item.$1, color: AppColors.green),
                title: Text(item.$2),
                subtitle: const Text('Segera hadir',
                    style: TextStyle(fontSize: 11)),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => _soon(context, item.$2),
              ),
            ),
          const SizedBox(height: 12),
          const Center(
            child: Text('AGRO NUSANTARA v0.1.0 (Tahap 1)',
                style: TextStyle(fontSize: 11, color: AppColors.muted)),
          ),
        ],
      ),
    );
  }
}
