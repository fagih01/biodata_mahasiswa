# Student Biodata App (Flutter)

Aplikasi biodata mahasiswa dibuat berdasarkan desain Stitch yang Anda kirim:
- **Daftar Mahasiswa** — pencarian, filter jurusan, daftar kartu mahasiswa
- **Tambah Data Mahasiswa** — form tambah mahasiswa baru
- **Detail Biodata** — kartu identitas, info personal/akademik/kontak
- **Profil Pengguna** — pengaturan akun & logout

Data disimpan sementara di memori (`StudentProvider`) menggunakan package `provider`.

## Cara membuka di Android Studio

Folder ini berisi **kode sumber Flutter (`lib/` + `pubspec.yaml`)**, bukan project Flutter yang sudah lengkap dengan folder native `android/` dan `ios/` (folder itu perlu digenerate oleh Flutter SDK di komputer Anda). Langkahnya:

1. **Install Flutter SDK** (jika belum): https://docs.flutter.dev/get-started/install
2. **Install plugin Flutter & Dart** di Android Studio: `Settings/Preferences → Plugins → cari "Flutter"`.
3. Buat project Flutter baru dari Android Studio atau terminal:
   ```bash
   flutter create student_biodata_app
   ```
4. **Timpa (replace)** file `pubspec.yaml` dan folder `lib/` di project baru tersebut dengan file yang ada di folder ini.
5. Jalankan:
   ```bash
   cd student_biodata_app
   flutter pub get
   flutter run
   ```
   Atau tekan tombol **Run ▶** di Android Studio setelah membuka project & memilih emulator/device.

## Struktur folder

```
lib/
 ├─ main.dart                     # entry point
 ├─ theme/
 │   ├─ app_colors.dart           # warna sesuai design system Academic Identity
 │   └─ app_theme.dart
 ├─ models/
 │   └─ student.dart               # model data mahasiswa
 ├─ providers/
 │   └─ student_provider.dart      # state management (tambah/hapus/cari/filter)
 ├─ widgets/
 │   ├─ student_card.dart
 │   └─ app_bottom_nav.dart        # bottom nav pill highlight custom
 └─ screens/
     ├─ main_shell.dart            # bottom nav 4 tab (IndexedStack)
     ├─ daftar_mahasiswa_screen.dart
     ├─ tambah_data_mahasiswa_screen.dart
     ├─ detail_biodata_screen.dart
     ├─ directory_screen.dart      # rekap per jurusan
     └─ profil_pengguna_screen.dart
```

## Catatan

- Foto profil memakai avatar inisial (tidak memakai gambar network) supaya tidak butuh koneksi internet saat testing.
- Data mahasiswa contoh (Sarah Jenkins, Marcus Thorne, Elena Rodriguez, David Chen) sudah disiapkan di `student_provider.dart` — silakan ganti dengan data asli atau sambungkan ke API/database sungguhan.
- Untuk menyimpan data secara permanen (bukan hanya di memori), tambahkan backend (REST API / Firebase) dan panggil dari `StudentProvider`.
