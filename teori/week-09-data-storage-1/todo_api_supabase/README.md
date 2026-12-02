# Todo API Supabase (Consume API with Flutter)

Studi kasus dari materi *Consume API with Flutter* - Telkom University Purwokerto.
Arsitektur: **Simplified MVC + Service Layer** (Presentation, Controller, Service, Model, Config).

## Struktur
```
assets/.env                         # konfigurasi (URL, anon key, nama tabel)
lib/
  main.dart                         # load .env + runApp
  env/env_config.dart               # akses nilai .env
  models/todo_model.dart            # entity + fromJson/toJson
  services/todo_service.dart        # Dio + REST API Supabase
  controllers/todo_controller.dart  # state + logika bisnis
  pages/todo_page.dart              # UI
supabase/setup.sql                  # tabel todos + RLS policy
test/todo_model_test.dart
```

## Cara menjalankan
1. Buat project di https://supabase.com, lalu jalankan `supabase/setup.sql` di SQL Editor.
2. Isi `assets/.env` dengan **Project URL** dan **anon public key** (Settings > API).
3. Di folder ini, generate folder platform (android/ios/web, dll):
   ```
   flutter create . --project-name todo_api_supabase
   ```
   (file `lib/`, `pubspec.yaml`, dan `assets/` Anda tidak ditimpa)
4. Install dependency dan jalankan:
   ```
   flutter pub get
   flutter run
   ```
5. Untuk Android release build, pastikan `android/app/src/main/AndroidManifest.xml` memiliki
   `<uses-permission android:name="android.permission.INTERNET"/>`.

## Fitur
- Lihat daftar todo (GET) + pull-to-refresh
- Tambah todo (POST) lewat dialog Name & Description
- Tap / long-press item: tandai selesai/belum (PATCH) atau hapus (DELETE)
- Indikator loading dan pesan error

## Catatan
- `fetchTodos` ditambah `order=id.asc` agar urutan item tidak berubah setelah update.
- `TodoPage` memakai helper `_run` agar `LinearProgressIndicator` benar-benar tampil saat proses berjalan.
- Anon key ikut ter-bundle di aplikasi; keamanan data dijaga oleh Row Level Security di Supabase.
