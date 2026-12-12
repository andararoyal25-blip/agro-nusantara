# AGRO NUSANTARA — Dari Desa untuk Nusantara

Marketplace pertanian, peternakan, perkebunan, perikanan, dan produk olahan Indonesia.

## Status: Tahap 1 (UI awal)
Sudah ada: tema hijau-putih-kuning, logo, navigasi bawah (Beranda, Pasar, Keranjang, AI Agro, Profil),
pencarian & filter kategori pada data CONTOH, keranjang di memori (dikelompokkan per toko).

BELUM terhubung (sengaja tidak dipalsukan): login, database, checkout, pembayaran, AI, chat, admin.
Semua data produk, harga, dan toko adalah FIKTIF untuk tampilan.

> Kode ini belum pernah dijalankan/di-build oleh pembuatnya. Hasil build pertama di Codemagic
> adalah pengujian pertama. Jika gagal, kirim log error ke asisten untuk diperbaiki.

## Struktur
- `lib/core` tema, format
- `lib/data` model + `ProductRepository` (Tahap 3: ganti ke Supabase)
- `lib/state` keranjang sementara
- `lib/features/*` halaman
- `lib/widgets` komponen bersama
- `android/` konfigurasi Android (Gradle 9.5.0, AGP 9.3.1, Kotlin 2.4.20 — disalin dari template Flutter 3.50.3; termasuk `gradlew`, `gradlew.bat`, dan `gradle/wrapper/gradle-wrapper.jar` dari rilis Gradle v9.5.0)
- `codemagic.yaml` konfigurasi build (jika `android/` hilang, dibuat otomatis oleh Flutter)

## Build APK debug lewat Codemagic (dari HP)
1. Simpan semua isi proyek ini ke repository GitHub baru (misal `agro-nusantara`),
   dengan `pubspec.yaml` dan `codemagic.yaml` berada di folder paling luar.
2. Buka codemagic.io > Sign up dengan GitHub.
3. Add application > pilih repository > tipe proyek: Flutter App.
4. Pilih workflow `android-debug` (dari codemagic.yaml) > Start new build.
5. Setelah selesai (sekitar 5-15 menit), unduh file `.apk` di bagian Artifacts.
6. Di HP: buka file APK > izinkan "Install dari sumber ini" > Pasang.

## Keamanan
Jangan pernah menaruh API key, service role key, atau kredensial pembayaran di repository ini.
