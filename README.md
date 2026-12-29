<div align="center">

# MyWardrobe 
### Digital Clothing Catalog & Outfit Planner

*Aplikasi katalog pakaian pribadi dan perencana padu padan (*outfit*) berbasis Android dengan estetika **Modern Minimalist Fashion**, dukungan **Dual-Theme (Light & Warm Editorial Dark Mode)**, serta fitur **Daily Feng Shui Outfit Recommendation**.*

![Flutter](https://img.shields.io/badge/Flutter-Material_3-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-^3.7.0-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![Google Fonts](https://img.shields.io/badge/google__fonts-^6.2.1_(Poppins)-49382F?style=for-the-badge)
![Image Picker](https://img.shields.io/badge/image__picker-^1.1.2-B99B7B?style=for-the-badge)
![Version](https://img.shields.io/badge/Versi-1.0.0+1-A66C52?style=for-the-badge)
![Analyze](https://img.shields.io/badge/flutter_analyze-0_issues-2E7D32?style=for-the-badge)
![Tests](https://img.shields.io/badge/flutter_test-11%2F11_passed-2E7D32?style=for-the-badge)

</div>

---

## Judul & Ringkasan Proyek

**MyWardrobe – Digital Clothing Catalog & Outfit Planner** adalah aplikasi mobile Android berbasis **Flutter (Material 3)** yang dirancang khusus sebagai *lemari digital pribadi* — bukan *e-commerce* — untuk membantu pengguna merapikan koleksi pakaian, menandai item favorit, merencanakan *outfit* harian, dan mendapatkan inspirasi warna yang harmonis melalui fitur **Daily Feng Shui Outfit Recommendation**.

### Ringkasan Teknis Singkat
- **Platform:** Android (Flutter Material 3, dioptimalkan untuk viewport `390 × 844 px`).
- **Gaya Desain:** *Modern Minimalist Fashion* — bersih, lapang, hangat, dan berfokus pada kurasi personal.
- **Tipografi:** `Poppins` melalui paket `google_fonts: ^6.2.1`.
- **Dual-Theme:** Perpindahan *real-time* antara **Light Mode** (*Soft Cream & Terracotta*) dan **Dark Mode** (*Deep Espresso & Warm Terracotta*).
- **State Management & Persistensi:** Menggunakan `ChangeNotifier` (`WardrobeState`) dan `ListenableBuilder` sebagai *Single Source of Truth* **in-memory** yang diinisialisasi otomatis dari `SeedData` (belum menggunakan penyimpanan lokal permanen seperti `SharedPreferences` atau database backend).

---

## Fitur Utama

| Modul / Layar | File Implementasi | Ringkasan Fitur |
| :--- | :--- | :--- |
| **Autentikasi (`Login` & `Register`)** | `login_screen.dart`, `register_screen.dart` | Wordmark `MyWardrobe`, foto editorial rak pakaian bernuansa netral, input email/kata sandi dengan toggle visibilitas (`obscureText`), tombol **Forgot Password?** dengan umpan balik `SnackBar`, toggle tema **Light/Dark** di pojok kanan atas Login, navigasi `Login ↔ Register`, dan alur **Log Out** dari Profile kembali ke Login. |
| **Dashboard (`Home`)** | `dashboard_screen.dart` | Sapaan waktu dinamis (*Good Morning / Afternoon / Evening*), avatar pengguna (pintasan ke tab Profile), 3 kartu statistik (*Total Clothes*, *Categories*, *Saved Outfits*), tombol aksi cepat (*Add Item* & *Plan Outfit*), **Today's Feng Shui Vibe Card**, serta carousel horizontal *Recently Added* (5 item terbaru). |
| **Daily Feng Shui Guide (`Today's Energy`)** | `fengshui_guide_screen.dart` | Menampilkan tanggal & elemen hari aktif dengan emblem geometris minimalis, *insight* gaya singkat, **4 swatch warna rekomendasi**, **2 warna yang sebaiknya diminimalkan**, grid *Matched from Your Wardrobe* berlabel **Best Match** (maks. 4 item), serta tombol CTA **Build Outfit with These Colors**. |
| **Katalog Pakaian (`Wardrobe`)** | `wardrobe_screen.dart` | Grid 2 kolom (`childAspectRatio: 0.84`), kolom pencarian *real-time* (pencarian berdasarkan nama, warna, atau kategori) dengan tombol hapus teks (`×`), chip filter kategori (*All, Hijab, Tops, Bottoms, Outerwear, Shoes, Accessories*), ikon favorit di pojok kanan atas kartu, tombol pintasan ke *Favorites*, dan Floating Action Button (`+`). |
| **CRUD Pakaian (`Add/Edit` & `Detail`)** | `add_edit_clothing_screen.dart`, `clothing_detail_screen.dart` | Tambah, lihat detail (*hero image* 44% tinggi layar dengan tombol *floating* Back & Favorite), ubah, dan hapus pakaian dengan **dialog konfirmasi hapus** (`AlertDialog`). Mendukung unggah foto **Kamera & Galeri** (`image_picker`), deteksi warna dominan otomatis (`ColorDetector`), input nama, pemilihan kategori (`ChoiceChip`, termasuk **Hijab**), **12 dot palet warna**, ukuran (`XS`–`XL`), dan deskripsi multi-baris. |
| **Favorit (`Favorites`)** | `favorites_screen.dart` | Menampilkan seluruh pakaian dengan `isFavorite == true` dalam grid 2 kolom. Tersinkronisasi langsung melalui `ListenableBuilder` saat favorit dilepas maupun ditambahkan, lengkap dengan tampilan *empty state* jika tidak ada favorit tersimpan. |
| **Outfit Planner** | `outfit_planner_screen.dart` | Toggle **`Match Today's Feng Shui`** (memprioritaskan urutan item cocok di *slot picker* & menampilkan indikator **Color Harmony**), **6 slot kategori modular** (*Hijab, Tops, Bottoms, Outerwear, Shoes, Accessories*), modal bottom sheet pemilih item, input nama outfit, chip acara (*Campus, Casual, Work, Formal*), validasi minimal 1 slot terisi sebelum menyimpan, dan modal **Saved Outfits** (lengkap dengan aksi hapus). |
| **Profil & Preferensi (`Profile`)** | `profile_screen.dart` | Avatar & identitas pengguna, dialog **Edit Profile** (memperbarui nama & email secara global), modal **Feng Shui Preferences** (mode *Auto (Daily)* atau pilih elemen tetap: *Wood, Fire, Earth, Metal, Water*), switch **Appearance (Light / Dark Mode)**, info aplikasi (`showAboutDialog`), serta tombol **Log Out**. |

---

## Akun Awal, Data Awal & Kebijakan Data

Seluruh data awal didefinisikan secara terpusat di **`lib/data/seed_data.dart`** (`SeedData`) dan dimuat ke **`lib/state/wardrobe_state.dart`** (`WardrobeState`) saat aplikasi pertama kali dijalankan.

### Profil Default & Konstanta Form

| Atribut / Konstanta | Sumber Kode | Nilai Awal |
| :--- | :--- | :--- |
| `_userName` | `WardrobeState` | `'Dea Ananda'` |
| `_userEmail` | `WardrobeState` | `'deaannd994@gmail.com'` |
| `_themeMode` | `WardrobeState` | `ThemeMode.light` |
| `_matchFengShuiInPlanner` | `WardrobeState` | `true` |
| `_preferredElement` | `WardrobeState` | `null` *(mengikuti hari kalender)* |
| `SeedData.sizeOptions` | `SeedData` | `['XS', 'S', 'M', 'L', 'XL']` |
| `SeedData.occasionOptions` | `SeedData` | `['Campus', 'Casual', 'Work', 'Formal']` |
| `SeedData.paletteOptions` | `SeedData` | 12 warna: *Soft Cream* (`#F7F3EB`), *Pure White* (`#FFFFFF`), *Warm Beige* (`#E8DDCD`), *Dusty Pink* (`#D8A7B1`), *Terracotta* (`#A66C52`), *Mocca* (`#B99B7B`), *Sage Green* (`#9CAF88`), *Olive* (`#6B705C`), *Espresso Brown* (`#49382F`), *Charcoal Grey* (`#4A4A4A`), *Navy Blue* (`#2C3E50`), *Jet Black* (`#1F1F1F`) |

### Data Pakaian Awal (`SeedData.initialClothes()` — 32 Item dalam 6 Kategori)

| Kategori | Jumlah | Daftar Item & Warna |
| :--- | :---: | :--- |
| **Hijab** *(koleksi multi-warna)* | **12** | `h1` Pashmina Ceruty (*Soft Cream*, ⭐), `h2` Pashmina Silk (*Warm Beige*, ⭐), `h3` Hijab Voal Terracotta (*Terracotta*, ⭐), `h4` Pashmina Plisket (*Dusty Pink*), `h5` Hijab Segi Empat Sage (*Sage Green*, ⭐), `h6` Pashmina Kaos Olive (*Olive*), `h7` Hijab Voal Premium Espresso (*Espresso Brown*), `h8` Pashmina Inner Mocca (*Mocca*), `h9` Hijab Segi Empat Charcoal (*Charcoal Grey*), `h10` Pashmina Satin Navy (*Navy Blue*), `h11` Hijab Voal Pure White (*Pure White*), `h12` Pashmina Crinkle Black (*Jet Black*) |
| **Tops** | **5** | `t1` Linen Oversized Shirt (*Pure White*, ⭐), `t2` Knit Cardigan Cream (*Soft Cream*), `t3` Basic Cotton Tee (*Jet Black*), `t4` Striped Longsleeve (*Navy Blue*), `t5` Satin Blouse Champagne (*Warm Beige*) |
| **Bottoms** | **5** | `b1` Wide Leg Trousers (*Warm Beige*, ⭐), `b2` Straight Cut Jeans (*Navy Blue*), `b3` Pleated Skirt Terracotta (*Terracotta*), `b4` Linen Culottes Olive (*Olive*), `b5` Tailored Ankle Pants (*Charcoal Grey*) |
| **Outerwear** | **4** | `ow1` Minimalist Blazer (*Mocca*), `ow2` Belted Trench Coat (*Warm Taupe*), `ow3` Relaxed Denim Jacket (*Blue*), `ow4` Structured Knit Vest (*Oatmeal Beige*) |
| **Shoes** | **3** | `s1` Leather Loafers Espresso (*Espresso Brown*, ⭐), `s2` Minimalist Sneakers (*Pure White*), `s3` Strappy Sandals Beige (*Warm Beige*) |
| **Accessories** | **3** | `a1` Structured Tote Bag (*Terracotta*, ⭐), `a2` Minimalist Gold Watch (*Warm Beige*), `a3` Silk Scarf Belt Black (*Jet Black*) |

*Ringkasan awal di Dashboard:* **32** *Total Clothes*, **6** *Categories*, **8** *Favorites* (bertanda ⭐), dan **3** *Saved Outfits* (`o1`: *Campus Minimalist Hijab*, `o2`: *Sage & Cream Workday*, `o3`: *Terracotta Weekend Layers*). Draft awal di *Outfit Planner* terisi `5/6` slot (`h1`, `t1`, `b1`, `s1`, `a1`; slot *Outerwear* kosong).

### Kebijakan Data, Empty State & Reset Data
- **Persistensi Saat Ini:** State bersifat **in-memory** di objek `WardrobeState`. Tidak ada dependensi `shared_preferences`, `sqflite`, atau API autentikasi eksternal pada `pubspec.yaml` versi ini.
- **Reset Data:** Karena data disimpan di memori runtime, menutup penuh (*kill/restart*) aplikasi otomatis mengembalikan data ke kondisi awal `SeedData`.
- **Empty State:**
  - *Wardrobe Catalog:* menampilkan ikon `checkroom_outlined` dan pesan *"No matching items"* bila pencarian atau filter kategori tidak menghasilkan data.
  - *Favorites:* menampilkan lingkaran `favorite_border_rounded` dan pesan *"No favorites yet"* saat tidak ada item favorit.
  - *Feng Shui Guide:* menampilkan kartu informatif yang menyarankan menambah pakaian sesuai warna pertama palet hari tersebut bila belum ada item cocok.
  - *Outfit Planner:* menampilkan pesan *"No items in [Category] yet."* pada *slot picker* dan *"No saved outfits yet."* pada modal *Saved Outfits*.

---

## Pola Pikir & Perancangan Arsitektur

### State Management & Single Source of Truth

Seluruh state global aplikasi disimpan di satu instance **`WardrobeState`** (turunan `ChangeNotifier`) yang dibuat di `_MyWardrobeAppState` (`lib/main.dart`) dan diteruskan ke layar-layar melalui konstruktor.

- **`MyWardrobeApp`** membungkus `MaterialApp` dengan `ListenableBuilder(listenable: _state)` sehingga perubahan `themeMode`, `SystemUiOverlayStyle`, dan seluruh tab di dalam `MainShell` (`IndexedStack`) langsung diperbarui tanpa kehilangan posisi tab aktif.
- **Layar turunan (`push` routes) & Modal Sheet** — yaitu `ClothingDetailScreen`, `FavoritesScreen`, `FengShuiGuideScreen`, serta *bottom sheet* `_openSlotPicker` dan `_openSavedOutfits` di `OutfitPlannerScreen` — masing-masing dibungkus dengan `ListenableBuilder(listenable: state)` agar aksi toggle favorit, edit pakaian, maupun hapus outfit **langsung sinkron di layar yang sedang aktif**.
- **Integritas Referensi:** Saat `deleteItem(id)` dipanggil, `WardrobeState` juga membersihkan ID item tersebut dari `_activeDraftSlots` (`_activeDraftSlots.updateAll((k, v) => v == id ? null : v)`) sehingga tidak pernah terjadi *dangling reference* atau *null crash* di Outfit Planner.
- **Nilai Turunan Otomatis:** `categoryCount`, `favorites`, `todayFengShui`, dan `fengShuiMatchedItems` dihitung melalui *getter* langsung dari `_items`, menjamin angka statistik di Dashboard selalu konsisten dengan katalog dan favorit.

### Logika Daily Feng Shui Outfit Recommendation

Dikelola sepenuhnya oleh **`lib/utils/fengshui_helper.dart`** (`FengShuiHelper`, `FengShuiElement`, `DailyFengShuiRecommendation`):

1. **Pemetaan Hari → Elemen (`_elementForWeekday`):**
   - **Senin** → `Water` (*Calm & Flowing*)
   - **Selasa** → `Fire` (*Warm & Expressive*)
   - **Rabu & Jumat** → `Metal` (*Clear & Refined*)
   - **Kamis** → `Wood` (*Fresh & Creative*)
   - **Sabtu & Minggu** → `Earth` (*Harmonious Day*)
   *(Pengguna dapat menimpa pemetaan otomatis melalui menu **Feng Shui Preferences** di layar Profile.)*
2. **Pencocokan Katalog (`itemMatches`):** mencocokkan `item.colorName.toLowerCase()` terhadap daftar `keywords` pada keempat `FengShuiColorSwatch` hari tersebut (misalnya untuk `Earth`: `terracotta`, `clay`, `rust`, `saddle`, `cream`, `ivory`, `white`, `linen`, `taupe`, `sand`, `beige`, `oatmeal`, `brown`, `espresso`, `olive`, `sage`).
3. **Skor Harmoni (`harmonyLabel`):** menghitung rasio `matches / items.length` dari slot yang terisi di *Outfit Planner*:
   - `>= 0.70` → **`Color Harmony: High · <Element> Balance`**
   - `>= 0.40` → **`Color Harmony: Balanced · <Element>`**
   - `< 0.40` → **`Color Harmony: Subtle · Add a <Color> piece`**
4. **Warna yang Diminimalkan (`minimizeColors`):** menampilkan 2 *swatch* warna bernuansa redup sebagai referensi halus pada `FengShuiGuideScreen` tanpa membatasi kebebasan berekspresi pengguna.

### Strategi Pencegahan Overflow & Responsivitas (390 × 844 px)

- Seluruh layar formulir dan konten panjang dibungkus `SafeArea` + `SingleChildScrollView` agar aman saat *soft keyboard* Android terbuka (`windowSoftInputMode="adjustResize"`).
- Teks dinamis di dalam `Row` (judul kartu, badge elemen Feng Shui, nama pakaian, dan label *swatch*) dibungkus `Expanded` atau `Flexible` dengan `maxLines: 1` dan `overflow: TextOverflow.ellipsis`.
- Grid menggunakan `SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, childAspectRatio: 0.84)` agar proporsi foto dan label konsisten di layar sempit (`390px`).
- Pada `DashboardScreen`, deretan swatch warna menggunakan `Wrap` sehingga tidak memicu *horizontal overflow* saat ukuran font sistem diperbesar.
- Seluruh foto jaringan dibungkus **`EditorialClothingImage`** yang menyediakan `loadingBuilder` dan `errorBuilder` ikon kategori sebagai *fallback* aman saat koneksi luring.
- Area sentuh tombol ikon (*toggle tema*, *floating back/favorite*, *tab BottomNav*, *clear search*) dijaga minimal `48 × 48 px`.

### Diagram Alur Utama Aplikasi

```text
MyWardrobeApp (ListenableBuilder: ThemeMode + WardrobeState)
└─► LoginScreen [Toggle Light/Dark Mode top-right]
    ├─► RegisterScreen ──► MainShell
    └─► Login ───────────► MainShell (BottomNav 4 Tab · 72px · IndexedStack)
                           ├─► Tab 0: DashboardScreen (Home)
                           │   ├─► Today's Feng Shui Vibe Card ──► FengShuiGuideScreen
                           │   │                                   ├─► Best Match Card ──► ClothingDetailScreen
                           │   │                                   └─► Build Outfit ─────► Tab 2 (Outfit Planner)
                           │   ├─► Quick Action: Add Item ───────► AddEditClothingScreen
                           │   ├─► Quick Action: Plan Outfit ────► Tab 2 (Outfit Planner)
                           │   └─► Recently Added Card ──────────► ClothingDetailScreen
                           ├─► Tab 1: WardrobeScreen (Search + Category Filter)
                           │   ├─► Icon Heart (Header) ──────────► FavoritesScreen ──► ClothingDetailScreen
                           │   ├─► FAB (+) ──────────────────────► AddEditClothingScreen
                           │   └─► Clothing Grid Card ───────────► ClothingDetailScreen
                           │                                       ├─► Edit Item ──► AddEditClothingScreen
                           │                                       └─► Delete ─────► AlertDialog Konfirmasi
                           ├─► Tab 2: OutfitPlannerScreen (6 Modular Slots + Feng Shui Toggle)
                           │   ├─► Tap Slot ─────────────────────► Modal Bottom Sheet (Slot Picker)
                           │   └─► Saved Outfits ────────────────► Modal Bottom Sheet (Daftar & Hapus)
                           └─► Tab 3: ProfileScreen
                               ├─► Edit Profile ─────────────────► _EditProfileDialog
                               ├─► Feng Shui Preferences ────────► Modal Bottom Sheet (Auto / Element)
                               ├─► Appearance Switch ────────────► Global Light ◄──► Dark Mode
                               └─► Log Out ──────────────────────► LoginScreen (pushAndRemoveUntil)
```

---

## Desain & Sistem Visual

- **Konsep Estetika:** *Modern Minimalist Fashion* — ruang putih lega, sudut membulat lembut, dan palet warna bumi hangat (*editorial warmth*).
- **Tipografi:** `Poppins` (`google_fonts`) — `SemiBold` (`w600`) untuk judul (`22–26px`), `Medium` (`w500`) untuk subjudul/label/tombol (`11–16px`), dan `Regular` (`w400`) untuk teks isi (`13–14px`).
- **Radius & Spacing (`AppColors`):** `screenPadding = 20`, `radiusHero = 20`, `radiusCard = 18`, `radiusInput = 12`, `radiusPill = 999`.
- **Elevasi & Border (`editorialCardDecoration`):**
  - *Light Mode:* bayangan lembut `BoxShadow(color: Color(0x0F49382F), blurRadius: 16, offset: Offset(0, 4))` *(setara `rgba(73,56,47,0.06)`)*.
  - *Dark Mode:* tanpa drop shadow berat, diganti border *hairline* `1px` berwarna `#3D322B`.

### Tabel Token Warna Dual-Theme (`lib/theme/app_theme.dart`)

| Token / Peran | Konstanta `AppColors` | Light Mode | Dark Mode |
| :--- | :--- | :---: | :---: |
| **Background / Canvas** | `lightBg` / `darkBg` | Soft Cream `#F7F3EB` | Deep Espresso `#1C1714` |
| **Primary Surface / Card / Input** | `lightSurface` / `darkSurface` | Pure White `#FFFFFF` | Warm Charcoal `#27201C` |
| **Secondary Surface / Chip** | `lightSurfaceAlt` / `darkSurfaceAlt` | Warm Beige `#E8DDCD` | Soft Cocoa `#332A24` |
| **Primary Accent / CTA** | `lightAccent` / `darkAccent` | Terracotta `#A66C52` | Warm Terracotta `#C88266` |
| **Secondary Accent / Icon** | `lightSecondary` / `darkSecondary` | Muted Brown `#B99B7B` | Muted Sand `#A88E75` |
| **Primary Text / Heading** | `lightTextPrimary` / `darkTextPrimary` | Dark Brown `#49382F` | Soft Cream `#F5EFE6` |
| **Secondary Text (65%)** | `lightTextSecondary` / `darkTextSecondary` | `#A649382F` | `#A6F5EFE6` |
| **Soft / Hairline Border** | `lightBorder` / `darkBorder` | `#EDE4D6` | `#3D322B` |
| **Status / Danger Action** | `lightDanger` / `darkDanger` | `#9A4B33` | `#D9866A` |
| **Harmony Olive Pill** | `lightOlivePill` / `darkOlivePill` | `#E6E6DC` | `#2F3027` |

---

## Struktur Proyek

Struktur direktori berikut 100% sesuai dengan isi repositori aktual:

```text
mywardrobe_flutter/
├── android/                          # Konfigurasi native Android (izin INTERNET, CAMERA, & media)
├── lib/
│   ├── main.dart                     # Entry point, MyWardrobeApp, ThemeMode global, & SystemChrome
│   ├── data/
│   │   └── seed_data.dart            # SeedData: 32 item pakaian (12 Hijab), 3 outfit, 12 warna, ukuran, & acara
│   ├── models/
│   │   ├── clothing_item.dart        # Enum ClothingCategory (6 kategori) & model ClothingItem (copyWith)
│   │   └── outfit.dart               # Model Outfit (6 slot kategori + filledSlotCount)
│   ├── state/
│   │   └── wardrobe_state.dart       # WardrobeState (ChangeNotifier): CRUD, favorit, outfit, tema
│   ├── theme/
│   │   └── app_theme.dart            # AppColors, WardrobeThemeExt, AppTheme, editorialCardDecoration
│   ├── utils/
│   │   ├── color_detector.dart       # ColorDetector: ekstraksi warna dominan otomatis dari foto (dart:ui)
│   │   └── fengshui_helper.dart      # FengShuiElement, DailyFengShuiRecommendation, FengShuiHelper
│   ├── widgets/
│   │   ├── clothing_image_view.dart  # Widget lintas platform (File/Memory/Network + fallback ikon)
│   │   ├── local_image_io.dart       # Implementasi Image.file untuk Android/iOS
│   │   ├── local_image_stub.dart     # Fallback Web-safe tanpa dart:io
│   │   └── wardrobe_widgets.dart     # EditorialClothingImage, ClothingGridCard, ThemeToggleIconButton
│   └── screens/
│       ├── login_screen.dart         # LoginScreen + toggle Light/Dark kanan atas
│       ├── register_screen.dart      # RegisterScreen (input akun baru)
│       ├── main_shell.dart           # MainShell (BottomNav 4 tab · 72px · IndexedStack)
│       ├── dashboard_screen.dart     # DashboardScreen + Today's Feng Shui Vibe Card
│       ├── wardrobe_screen.dart      # WardrobeScreen (search, clear, filter chip, grid, FAB)
│       ├── add_edit_clothing_screen.dart # Form tambah/edit + picker Kamera/Galeri + auto-detect warna
│       ├── clothing_detail_screen.dart   # Detail pakaian (ListenableBuilder + konfirmasi hapus)
│       ├── outfit_planner_screen.dart    # Kanvas 6 slot outfit + Feng Shui toggle + Saved Outfits
│       ├── favorites_screen.dart     # Grid favorit reaktif + empty state
│       ├── profile_screen.dart       # Profil, _EditProfileDialog, preferensi Feng Shui, Appearance
│       └── fengshui_guide_screen.dart    # Panduan energi harian & kartu Best Match
├── test/
│   └── widget_test.dart              # 11 automated unit & widget tests
├── analysis_options.yaml             # Konfigurasi flutter_lints (package:flutter_lints/flutter.yaml)
├── pubspec.yaml                      # Konfigurasi dependensi (sdk ^3.7.0, google_fonts, image_picker)
└── README.md                         # Dokumentasi proyek
```

---

## Menjalankan, Pengujian & Troubleshooting

### Prasyarat
- **Flutter SDK** dengan **Dart SDK `^3.7.0`**
- **Android Studio / VS Code** dengan Android SDK & Emulator (atau perangkat Android dengan *USB Debugging*)
- Koneksi internet untuk memuat font **Poppins** (`google_fonts`) dan foto **Unsplash** (izin `android.permission.INTERNET` sudah aktif di `android/app/src/main/AndroidManifest.xml`).

### Perintah Utama

```bash
git clone https://github.com/deaannd994-art/mywardrobe_flutter.git
cd mywardrobe_flutter
flutter pub get
flutter analyze
flutter test
flutter run
```

> **Catatan Windows PowerShell 5.1:** PowerShell 5.1 tidak mendukung operator `&&`. Gunakan titik koma (`;`) untuk menggabungkan perintah:
> ```powershell
> cd D:\my_wardrobe; flutter pub get; flutter analyze; flutter test
> ```

### Cakupan Pengujian (`test/widget_test.dart`)

| Jenis Test | Deskripsi Pengujian | Status |
| :--- | :--- | :---: |
| Widget Test | `MyWardrobe renders Login and toggles theme` — memastikan layar Login tampil dan toggle ikon Dark/Light berfungsi. | Lulus |
| Widget Test | `ClothingDetailScreen updates favorite icon reactively` — memastikan ikon favorit langsung berubah saat ditekan. | Lulus |
| Widget Test | `FavoritesScreen updates live when item is unfavorited` — memastikan jumlah *saved items* langsung berkurang saat unfavorite. | Lulus |
| Unit Test | `WardrobeState CRUD and FengShui harmony scoring work accurately` — memvalidasi tambah/cari/hapus item & skor harmoni. | Lulus |
| Unit Test | `FengShuiHelper returns daily recommendation for every weekday` — memvalidasi 4 *luckyColors*, 2 *minimizeColors*, dan tips untuk 7 hari. | Lulus |
| Widget Test | `AddEditClothingScreen opens Camera & Gallery bottom sheet` — memastikan bottom sheet pemilih kamera & galeri tampil benar. | Lulus |
| Widget Test | `ClothingImageView renders fallback icon when no image source exists` — memastikan ikon *fallback* tampil aman tanpa gambar. | Lulus |
| Unit Test | `ColorDetector maps colors accurately and handles empty bytes safely` — memvalidasi pemetaan warna termasuk palet Hijab (*Soft Cream*, *Dusty Pink*, *Sage Green*, *Mocca*). | Lulus |
| Unit Test | `SeedData contains 32 items across 6 categories with 12 Hijab colors` — memastikan 32 item awal, 6 kategori, 12 Hijab, 8 favorit, 3 outfit, dan 6 slot draft. | Lulus |
| Widget Test | `WardrobeScreen filters Hijab and searches Terracotta, Sage, Pashmina` — memvalidasi filter chip `Hijab` dan pencarian warna/nama. | Lulus |
| Widget Test | `OutfitPlannerScreen renders Hijab slot and /6 slots harmony counter` — memvalidasi slot `Hijab`, indikator `5/6 slots`, dan bebas *overflow* di viewport `390×844`. | Lulus |

### Troubleshooting Umum
- **Foto pakaian tidak tampil / offline:** `EditorialClothingImage` otomatis menampilkan *fallback* kotak warna pakaian + ikon kategori (`errorBuilder`), sehingga aplikasi tetap bebas *red error screen*. Pastikan koneksi internet aktif jika ingin menampilkan foto dari Unsplash.
- **Font Poppins tidak termuat pada *release APK*:** Pastikan baris `<uses-permission android:name="android.permission.INTERNET"/>` ada di `android/app/src/main/AndroidManifest.xml` (sudah dikonfigurasi).
- **Ingin mengembalikan data pakaian ke kondisi awal:** Tutup penuh aplikasi lalu buka kembali (karena penyimpanan masih *in-memory*, state otomatis ter-reset ke `SeedData`).
- **Kendala cache build / Gradle:** Jalankan perintah pembersihan berikut:
  ```powershell
  flutter clean; flutter pub get
  ```

---


## Panduan Commit & Push

Untuk memperbarui repositori GitHub di branch `main` (perintah aman untuk Windows PowerShell):

```powershell
git status
git add README.md
git commit -m "docs: perbarui README dengan dokumentasi arsitektur dan panduan lengkap MyWardrobe"
git push origin main
```

---

<div align="center">
<sub>MyWardrobe · Digital Clothing Catalog &amp; Outfit Planner · Flutter &amp; Material 3 · 2026</sub>
</div>
