<div align="center">

# MyWardrobe
### Digital Clothing Catalog & Outfit Planner

*Lemari digital minimalis dengan rekomendasi warna harian **Daily Feng Shui** serta dukungan penuh **Light Mode** & **Warm Editorial Dark Mode**.*

![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-3.7+-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![Material 3](https://img.shields.io/badge/Material_3-Adaptive_UI-A66C52?style=for-the-badge)
![Font](https://img.shields.io/badge/Google_Fonts-Poppins-49382F?style=for-the-badge)

</div>

---

## Deskripsi Singkat Proyek

Banyak orang memiliki banyak pakaian di lemari, tetapi tetap kesulitan menentukan padu padan (*outfit*) harian secara cepat dan rapi. **MyWardrobe** hadir sebagai aplikasi **katalog pakaian pribadi dan perencana outfit** berbasis Android (bukan *e-commerce*) yang mengutamakan ketenangan visual, keteraturan koleksi, dan kemudahan *styling* setiap hari.

Nilai unik utama dari aplikasi ini meliputi:
1. **Organisasi Lemari Digital yang Terstruktur** — kelola seluruh pakaian berdasarkan kategori, warna, ukuran, dan status favorit secara interaktif.
2. **Daily Feng Shui Outfit Recommendation** — rekomendasi elemen dan palet warna harian (*Wood, Fire, Earth, Metal, Water*) secara otomatis untuk membantu menyelaraskan padu padan pakaian.
3. **Dual-Theme Editorial (Light & Dark Mode)** — tampilan *Modern Minimalist Fashion* bernuansa hangat di kedua mode tema dengan standar kontras keterbacaan tinggi.

---

## Fitur Utama

| Modul / Layar | Deskripsi Fitur |
| :--- | :--- |
| **Autentikasi (`Login` & `Register`)** | Form login dan registrasi minimalis dengan ikon *leading*, toggle visibilitas kata sandi, dan tombol pengubah tema (*Light/Dark*) di kanan atas layar Login. |
| **Dashboard (`Home`)** | Sapaan personal, ringkasan statistik (*Total Clothes, Categories, Saved Outfits*), kartu **Today's Feng Shui Vibe**, tombol aksi cepat (*Add Item* & *Plan Outfit*), dan carousel *Recently Added*. |
| **Daily Feng Shui Guide (`Today's Energy`)** | Pemetaan hari ke elemen Feng Shui, 4 palet warna rekomendasi, 2 warna yang sebaiknya diminimalkan, pratinjau pakaian yang cocok dari lemari pengguna (*Best Match*), dan pintasan ke Outfit Planner. |
| **Katalog Pakaian (`Wardrobe`)** | Pencarian *real-time* (dilengkapi tombol hapus teks), chip filter kategori (*All, Tops, Bottoms, Outerwear, Shoes, Accessories*), grid 2 kolom dengan toggle favorit, serta tombol FAB `+`. |
| **CRUD Pakaian (`Add/Edit` & `Detail`)** | Tambah, lihat detail, edit, dan hapus pakaian (dilengkapi dialog konfirmasi hapus), pemilih kategori, palet warna, ukuran (`XS`–`XL`), deskripsi, dan *fallback* gambar aman saat luring. |
| **Favorit (`Favorites`)** | Grid 2 kolom yang secara otomatis menyinkronkan seluruh pakaian bertanda favorit beserta *empty state* yang informatif. |
| **Perencana Outfit (`Outfit Planner`)** | Kanvas modular 5 slot (*Top, Bottom, Outerwear, Shoes, Accessories*), toggle **`Match Today's Feng Shui`**, indikator *Color Harmony*, nama & tag acara (*Campus, Casual, Work, Formal*), serta daftar *Saved Outfits*. |
| **Profil & Tema (`Profile`)** | Edit profil pengguna, preferensi elemen Feng Shui (*Auto* atau elemen personal), switch **Appearance (Light / Dark Mode)**, info aplikasi/pengembang, dan tombol *Log Out*. |

---

## Identitas Visual & Dual-Theme Palette

Aplikasi menggunakan tipografi **Poppins** (`google_fonts`) dengan sistem *spacing* **8pt**, padding layar horizontal **20px**, sudut membulat (`16–20px` untuk kartu, `12px` untuk input/tombol, `999px` untuk *chip*), dan elevasi lembut (`0px 4px 16px rgba(73,56,47,0.06)` pada Light Mode / border *hairline* `1px #3D322B` pada Dark Mode).

| Token Peran | Light Mode | Dark Mode *(Warm Editorial)* |
| :--- | :---: | :---: |
| **Background / Canvas** | `Soft Cream` `#F7F3EB` | `Deep Espresso` `#1C1714` |
| **Primary Surface / Card** | `Pure White` `#FFFFFF` | `Warm Charcoal` `#27201C` |
| **Secondary Surface / Chip** | `Warm Beige` `#E8DDCD` | `Soft Cocoa` `#332A24` |
| **Primary Accent / CTA** | `Terracotta` `#A66C52` | `Warm Terracotta` `#C88266` |
| **Secondary Accent / Border** | `Muted Brown` `#B99B7B` | `Muted Sand` `#A88E75` |
| **Primary Text / Heading** | `Dark Brown` `#49382F` | `Soft Cream` `#F5EFE6` |
| **Hairline / Soft Border** | `#EDE4D6` | `#3D322B` |

---

## Arsitektur & Struktur Folder

Seluruh kode sumber aplikasi tertata rapi di dalam folder `lib/` menggunakan arsitektur ringan berbasis `ChangeNotifier` dan `ListenableBuilder` tanpa ketergantungan state management yang berat.

```text
lib/
├── main.dart                         # Entry point, ThemeMode global, & SystemChrome overlay
├── data/
│   └── seed_data.dart                # Data awal pakaian, outfit, warna, ukuran, & acara
├── models/
│   ├── clothing_item.dart            # Model ClothingItem & enum ClothingCategory
│   └── outfit.dart                   # Model Outfit (5 slot kategori + status Feng Shui)
├── state/
│   └── wardrobe_state.dart           # State reaktif aplikasi (CRUD, favorit, tema, outfit)
├── theme/
│   └── app_theme.dart                # AppColors, WardrobeThemeExt, lightTheme & darkTheme
├── utils/
│   └── fengshui_helper.dart          # Logika elemen harian, palet warna, & skor harmoni
├── widgets/
│   └── wardrobe_widgets.dart         # Komponen reusable (kartu grid, gambar fallback, toggle tema)
└── screens/
    ├── login_screen.dart             # Halaman Login + toggle tema pojok kanan atas
    ├── register_screen.dart          # Halaman registrasi akun baru
    ├── main_shell.dart               # Shell navigasi bawah (4 tab, tinggi 72px)
    ├── dashboard_screen.dart         # Home dashboard + Today's Feng Shui Vibe Card
    ├── wardrobe_screen.dart          # Katalog pakaian (search, filter, grid, FAB)
    ├── add_edit_clothing_screen.dart # Form tambah / edit pakaian
    ├── clothing_detail_screen.dart   # Detail pakaian + konfirmasi hapus & edit
    ├── outfit_planner_screen.dart    # Kanvas 5 slot outfit + Saved Outfits sheet
    ├── favorites_screen.dart         # Daftar pakaian favorit (sinkron real-time)
    ├── profile_screen.dart           # Profil, preferensi Feng Shui, & switch tema
    └── fengshui_guide_screen.dart    # Panduan energi harian & kecocokan lemari
```

---

## Cara Menjalankan Aplikasi

Pastikan **Flutter SDK** (`>= 3.7.0`), **Android Studio / VS Code**, dan emulator atau perangkat Android sudah terpasang.

```bash
# 1. Clone repository
git clone https://github.com/deaannd994-art/mywardrobe_flutter.git

# 2. Masuk ke direktori proyek
cd mywardrobe_flutter

# 3. Unduh seluruh dependensi
flutter pub get

# 4. Jalankan pemeriksaan statis (opsional)
flutter analyze

# 5. Jalankan aplikasi di emulator / perangkat Android
flutter run
```

---

## Pengujian & Verifikasi

Verifikasi otomatis dan *QA Checklist* yang telah dijalankan pada proyek:

- [x] **`flutter analyze`**: **`No issues found!`** (bebas *error*, *warning*, dan pelanggaran lint).
- [x] **`flutter test`**: seluruh *unit test* dan *widget test* lulus (`Login` + toggle tema, reaktivitas `ClothingDetailScreen`, sinkronisasi `FavoritesScreen`, CRUD `WardrobeState`, serta pemetaan 7 hari `FengShuiHelper`).
- [x] **Dual-Theme Switch**: berpindah mulus antara Light Mode & Dark Mode dari layar `Login` maupun menu `Appearance` di layar `Profile`.
- [x] **Navigasi & CRUD Reaktif**: Bottom Navigation Bar 4 tab tanpa kehilangan state; tambah/edit/hapus/favorit langsung memperbarui seluruh layar yang terbuka maupun *modal bottom sheet*.
- [x] **Keamanan UI & Offline**: semua gambar memiliki `errorBuilder` fallback ikon, konfirmasi hapus sebelum menghapus item, izin `INTERNET` aktif pada `AndroidManifest.xml` untuk *release build*, serta pencegahan *overflow* pada viewport `390 × 844 px`.

---

## Tangkapan Layar (Screenshot)

> Silakan letakkan tangkapan layar aplikasi di folder `docs/screenshots/` dan sesuaikan nama file di tabel berikut:

| Layar | Light Mode | Dark Mode |
| :--- | :---: | :---: |
| **Login** | ![Login Light](docs/screenshots/login_light.png) | ![Login Dark](docs/screenshots/login_dark.png) |
| **Home / Dashboard** | ![Home Light](docs/screenshots/home_light.png) | ![Home Dark](docs/screenshots/home_dark.png) |
| **Wardrobe Catalog** | ![Wardrobe Light](docs/screenshots/wardrobe_light.png) | ![Wardrobe Dark](docs/screenshots/wardrobe_dark.png) |
| **Outfit Planner** | ![Outfit Light](docs/screenshots/outfit_light.png) | ![Outfit Dark](docs/screenshots/outfit_dark.png) |
| **Daily Feng Shui Guide** | ![Feng Shui Light](docs/screenshots/fengshui_light.png) | ![Feng Shui Dark](docs/screenshots/fengshui_dark.png) |
| **Profile** | ![Profile Light](docs/screenshots/profile_light.png) | ![Profile Dark](docs/screenshots/profile_dark.png) |

---

## Identitas Pengembang

| Informasi | Detail |
| :--- | :--- |
| **Nama** | Dea Ananda |
| **NIM** | *(Isi NIM Anda)* |
| **Program Studi** | Teknik Informatika |
| **Mata Kuliah** | *(Isi Nama Mata Kuliah)* |
| **Dosen Pengampu** | *(Isi Nama Dosen Pengampu)* |
| **Repository** | [github.com/deaannd994-art/mywardrobe_flutter](https://github.com/deaannd994-art/mywardrobe_flutter) |

---

<div align="center">
<sub>Dibuat dengan Flutter & Material 3 · MyWardrobe © 2026</sub>
</div>
