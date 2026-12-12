import 'package:flutter/material.dart';

import '../../core/theme.dart';
import '../../widgets/agro_logo.dart';

class AiPage extends StatelessWidget {
  const AiPage({super.key});

  static const _features = <(IconData, String)>[
    (Icons.chat_bubble_outline, 'Asisten AI untuk petani dan pembeli'),
    (Icons.photo_camera_outlined, 'Judul & deskripsi produk dari foto'),
    (Icons.search, 'Pencarian dengan bahasa sehari-hari'),
    (Icons.thumb_up_alt_outlined, 'Rekomendasi produk'),
    (Icons.price_change_outlined, 'Analisis harga dari data yang tersedia'),
    (Icons.insights_outlined, 'Analisis penjualan untuk penjual'),
    (Icons.school_outlined, 'Edukasi pertanian, peternakan, perikanan'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('AI Agro')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Center(child: AgroLogo(size: 72)),
          const SizedBox(height: 12),
          const Center(
            child: Text('Asisten AI Agro',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xFFFFF4D6),
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Text(
              'Status: belum terhubung. Fitur AI akan tersambung lewat backend aman '
              '(Supabase Edge Function) di Tahap 5. Saat ini tidak ada jawaban AI yang ditampilkan.',
              style: TextStyle(fontSize: 13),
            ),
          ),
          const SizedBox(height: 16),
          const Text('Fitur yang akan hadir',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          for (final f in _features)
            Container(
              margin: const EdgeInsets.only(bottom: 8),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppColors.border),
              ),
              child: Row(children: [
                Icon(f.$1, color: AppColors.green),
                const SizedBox(width: 12),
                Expanded(child: Text(f.$2)),
              ]),
            ),
          const SizedBox(height: 8),
          const TextField(
            enabled: false,
            decoration: InputDecoration(
              hintText: 'Tanya AI Agro (segera hadir)',
              suffixIcon: Icon(Icons.send),
            ),
          ),
        ],
      ),
    );
  }
}
