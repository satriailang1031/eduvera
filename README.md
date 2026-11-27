# EDUVERA Academy — Platform Pembelajaran Online

EDUVERA Academy adalah aplikasi mobile Flutter yang dikembangkan sebagai penugasan UTS Pemrograman Mobile 2. Aplikasi ini menyajikan katalog kursus edukatif interaktif dalam satu halaman utama (*Single Screen*).

## Fitur Utama

1. **Single Screen Dashboard**: Navigasi intuitif tanpa perpindahan halaman, menyajikan ringkasan profil, pencarian, filter kategori, dan daftar kursus dalam satu tampilan.
2. **Pencarian Real-Time (Search)**: Memungkinkan pengguna mencari kursus berdasarkan judul, instruktur, atau kategori.
3. **Filter Kategori**: Menyaring kursus secara instan berdasarkan kategori pilihan (All, Flutter, UI/UX Design, Data Science, Artificial Intelligence, Business).
4. **Fitur Favorite**: Pengguna dapat menandai kursus favorit dengan tombol interaktif yang memperbarui state secara langsung.
5. **UI/UX Modern & Profesional**: Desain dengan hierarki visual yang jelas, kartu kursus informatif (rating, durasi, harga, instruktur, gambar dengan *error fallback*), serta *empty state* yang informatif.

## Arsitektur & Teknologi

- **Framework**: Flutter (Dart)
- **State Management**: `Provider` (Separation of Concerns antara Model, Provider, Data, dan UI Views)
- **UI & Theme**: Material Design 3, tema kustom (`AppTheme`) dengan palet warna konsisten (Deep Navy & Electric Blue)
- **Pengujian**: Widget Tests (`flutter_test`) untuk interaksi search, filter, favorite, dan empty state.

## Struktur Direktori

```text
eduvera/
├── lib/
│   ├── main.dart
│   ├── data/
│   │   └── dummy_courses.dart
│   ├── models/
│   │   └── course_model.dart
│   ├── providers/
│   │   └── course_provider.dart
│   ├── screens/
│   │   └── dashboard_screen.dart
│   ├── theme/
│   │   └── app_theme.dart
│   └── widgets/
│       └── course_card.dart
├── test/
│   └── widget_test.dart
├── pubspec.yaml
└── PROJECT_CONTEXT.md
```

## Cara Menjalankan

1. Pastikan Flutter SDK telah terinstal (versi 3.x atau terbaru).
2. Unduh atau clone repository ini.
3. Jalankan perintah berikut di terminal pada root direktori:
   ```bash
   flutter pub get
   flutter analyze
   flutter test
   flutter run
   ```

---
*Dikembangkan untuk UTS Pemrograman Mobile 2.*
