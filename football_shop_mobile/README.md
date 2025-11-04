# Tugas 7

1. Jelaskan apa itu widget tree pada Flutter dan bagaimana hubungan parent-child (induk-anak) bekerja antar widget.
Jawab:
Widget Tree adalah struktur hierarki berbentuk pohon yang merepresentasikan susunan widget dalam aplikasi Flutter. Setiap widget adalah sebuah node dalam pohon tersebut.
Cara kerja hubungan Parent-Child:
-Parent widget adalah widget yang membungkus widget lain di dalamnya
-Child widget adalah widget yang berada di dalam parent widget
-Parent bertanggung jawab untuk mengatur layout, ukuran, dan posisi child-nya
-Child mewarisi konteks dari parent (seperti tema, media query, dll)
-Informasi mengalir dari atas ke bawah (top-down), dari parent ke child

2. Sebutkan semua widget yang kamu gunakan dalam proyek ini dan jelaskan fungsinya.
Jawab:
Widget Struktural:
MaterialApp - Root widget yang menyediakan struktur Material Design, mengatur tema, navigasi, dan konfigurasi aplikasi
Scaffold - Menyediakan struktur visual dasar Material Design (AppBar, Body, FloatingActionButton, dll)
AppBar - Bar di bagian atas aplikasi yang menampilkan judul dan aksi
Padding - Memberikan jarak/padding di sekitar child widget
Column - Menyusun children secara vertikal (dari atas ke bawah)
Row - Menyusun children secara horizontal (dari kiri ke kanan)
Center - Menempatkan child widget di tengah
Container - Widget serbaguna untuk styling, sizing, dan positioning
GridView.count - Menampilkan children dalam bentuk grid dengan jumlah kolom tetap

Widget Display:
Text - Menampilkan teks
Icon - Menampilkan ikon dari Material Icons
Card - Membuat kartu dengan elevasi/bayangan
SizedBox - Memberikan ukuran tetap atau jarak kosong

Widget Interaktif:
Material - Menyediakan efek visual Material Design (seperti ripple effect)
InkWell - Membuat area yang responsif terhadap sentuhan dengan efek ripple

Widget Custom:
MyApp - Widget root aplikasi
MyHomePage - Halaman utama aplikasi
InfoCard - Widget custom untuk menampilkan informasi (NPM, Nama, Kelas)
ItemCard - Widget custom untuk menampilkan tombol dengan ikon dan teks

Lainnya:
SnackBar - Menampilkan pesan sementara di bagian bawah layar
ScaffoldMessenger - Mengelola SnackBar dan notifikasi lainnya

3. Apa fungsi dari widget MaterialApp? Jelaskan mengapa widget ini sering digunakan sebagai widget root.
Jawab:

Menyediakan konfigurasi level aplikasi (tema, routing, locale, dll), mengimplementasikan Material Design guidelines dari Google,menyediakan navigator untuk navigasi antar halaman, mengatur tema aplikasi (warna, font, dll), menyediakan widget-widget Material Design seperti Scaffold, AppBar, dll, menangani internasionalisasi dan aksesibilitas

Mengapa sering digunakan sebagai root widget:
-Menyediakan Konteks Material Design 
-Navigator Built-in 
-Tema Terpusat 
-Konsistensi UI 
-Fitur Lengkap 

4. Jelaskan perbedaan antara StatelessWidget dan StatefulWidget. Kapan kamu memilih salah satunya?
StatelessWidget:
Immutable (tidak bisa berubah setelah dibuat)
Tidak memiliki state yang bisa berubah
Dirender sekali dan tidak akan rebuild kecuali parent-nya rebuild
Lebih ringan dan cepat

Kapan menggunakannya:
UI yang statis dan tidak berubah
Widget yang hanya menampilkan data
Widget yang bergantung hanya pada konfigurasi yang diberikan saat konstruksi

StatefulWidget:
Mutable (bisa berubah)
Memiliki State object yang menyimpan data yang bisa berubah
Dapat rebuild berkali-kali saat state berubah
Memiliki lifecycle methods (initState, dispose, dll)

Kapan menggunakannya:
UI yang perlu berubah berdasarkan interaksi user
Form dengan input field
Animasi
Data yang di-fetch dari API
Counter, timer, atau data yang berubah seiring waktu

5. Apa itu BuildContext dan mengapa penting di Flutter? Bagaimana penggunaannya di metode build?
BuildContext adalah reference/handle ke lokasi widget dalam widget tree, ini penting dikarenakan akses ke data inherited, navigasi mudah, dapat menampilkan dialog/snackbar
Penggunaan di metode build:
dart@override
Widget build(BuildContext context) {
  return Material(
    // Mengakses tema dari context
    color: Theme.of(context).colorScheme.primary,
    child: InkWell(
      onTap: () {
        // Menggunakan context untuk menampilkan SnackBar
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Button pressed!"))
        );
      },
    ),
  );
}

6. Jelaskan konsep "hot reload" di Flutter dan bagaimana bedanya dengan "hot restart".
Hot Reload 
-Menyuntikkan kode yang diubah tanpa restart aplikasi
-State tetap ada (data tidak hilang)
-Sangat cepat (< 1 detik)
Kapan: Perubahan UI, warna, layout, logika dalam method
Cara: Tekan r di terminal

Contoh: Mengubah warna tombol dari biru ke merah

Hot Restart 
-Restart aplikasi dari awal, jalankan ulang main()
-State di-reset (data hilang)
-Lebih lambat (2-5 detik)
Kapan: Perubahan di main(), initState(), enum, atau tambah dependency baru
Cara: Tekan R (huruf besar) di terminal

Contoh: Mengubah tema di MaterialApp atau menambahkan package baru
