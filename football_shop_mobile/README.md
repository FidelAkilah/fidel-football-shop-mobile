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


# Tugas 8
Jelaskan perbedaan antara Navigator.push() dan Navigator.pushReplacement() pada Flutter. Dalam kasus apa sebaiknya masing-masing digunakan pada aplikasi Football Shop kamu?
Jawab:
Navigator.push() menambahkan halaman baru ke atas stack navigasi sehingga pengguna dapat kembali ke halaman sebelumnya dengan tombol back, sedangkan Navigator.pushReplacement() menggantikan halaman saat ini dengan halaman baru sehingga halaman sebelumnya dihapus dari stack dan tombol back akan melewatinya. Dalam aplikasi Football Shop, saya menggunakan Navigator.push() ketika membuka form "Create Product" dari home agar user bisa kembali ke home setelah mengisi atau membatalkan form, sementara Navigator.pushReplacement() digunakan pada menu drawer untuk navigasi antar halaman utama (Home ↔ Add Product) agar mencegah penumpukan halaman yang tidak perlu di stack navigasi.

Bagaimana kamu memanfaatkan hierarchy widget seperti Scaffold, AppBar, dan Drawer untuk membangun struktur halaman yang konsisten di seluruh aplikasi?
Jawab:
Menggunakan Scaffold sebagai struktur dasar di semua halaman (menu.dart dan productentry_form.dart) yang menyediakan layout material design standar, kemudian menambahkan AppBar dengan styling yang konsisten (background primary blue, text white bold, icon white) di setiap halaman untuk header yang seragam, dan memanggil widget LeftDrawer yang sama di semua halaman utama untuk menyediakan navigasi global yang accessible dari mana saja. Dengan pendekatan ini, perubahan pada AppBar atau Drawer cukup dilakukan di satu tempat dan otomatis berlaku di seluruh aplikasi, menciptakan user experience yang konsisten dimana user selalu tahu posisi mereka dan cara navigasi tetap sama di setiap halaman.

Dalam konteks desain antarmuka, apa kelebihan menggunakan layout widget seperti Padding, SingleChildScrollView, dan ListView saat menampilkan elemen-elemen form? Berikan contoh penggunaannya dari aplikasi kamu.
Jawab:
Padding memberikan ruang bernapas pada UI dengan jarak konsisten 16px dari tepi layar sehingga form lebih nyaman dibaca, SingleChildScrollView mencegah overflow error ketika keyboard muncul dan memungkinkan user scroll untuk melihat semua field form (penting karena form saya memiliki 6 input fields yang bisa lebih panjang dari tinggi layar), dan ListView di drawer menyediakan scrolling otomatis untuk menu yang bisa bertambah banyak dengan performa lebih baik daripada Column. Dalam productentry_form.dart, saya menggunakan kombinasi SingleChildScrollView → Padding → Column dengan TextFormField dan SizedBox untuk spacing, memastikan form tetap usable bahkan saat keyboard muncul dan menutupi sebagian layar.

Bagaimana kamu menyesuaikan warna tema agar aplikasi Football Shop memiliki identitas visual yang konsisten dengan brand toko?
Jawab:
Saya mendefinisikan tema di main.dart dengan primarySwatch: Colors.blue dan secondary: Colors.blueAccent[400], kemudian menggunakan Theme.of(context).colorScheme.primary secara konsisten di seluruh aplikasi untuk AppBar background, Drawer header, dan tombol Save, sehingga perubahan warna brand cukup dilakukan di satu tempat. Warna biru dipilih karena melambangkan kepercayaan dan sporting spirit yang cocok dengan toko sepak bola, dengan tambahan color coding untuk item cards (blue untuk informasi, green untuk inventory, red untuk action) yang membantu user memahami fungsi setiap button dengan cepat melalui visual cues yang konsisten.


# Tugas 9
Jelaskan mengapa kita perlu membuat model Dart saat mengambil/mengirim data JSON? Apa konsekuensinya jika langsung memetakan Map<String, dynamic> tanpa model (terkait validasi tipe, null-safety, maintainability)?

Jawab:
embuat model Dart (seperti ProductEntry) saat berinteraksi dengan JSON adalah praktik terbaik karena memberikan validasi tipe yang kuat dan menjamin null-safety di seluruh aplikasi. Konsekuensinya jika langsung menggunakan Map<String, dynamic> adalah kode menjadi rentan terhadap runtime error (kesalahan saat program berjalan), karena kompiler tidak dapat memverifikasi bahwa kunci (keys) dan tipe data JSON yang diterima sesuai dengan yang diharapkan, sehingga menyulitkan maintainability (pemeliharaan) dan debugging (pencarian kesalahan).

Apa fungsi package http dan CookieRequest dalam tugas ini? Jelaskan perbedaan peran http vs CookieRequest.

Jawab:
Package http menyediakan fungsionalitas dasar untuk melakukan permintaan HTTP (GET, POST, dll.) tanpa kemampuan khusus untuk mengelola sesi. Sementara itu, CookieRequest (dari pbp_django_auth) adalah wrapper di atas http yang secara spesifik dirancang untuk tugas ini; perannya adalah mengelola dan mengirimkan cookies sesi (seperti sessionid dan csrftoken) secara otomatis di setiap permintaan ke Django, yang sangat penting untuk menjaga status login dan melewati proteksi CSRF Django.

Jelaskan mengapa instance CookieRequest perlu untuk dibagikan ke semua komponen di aplikasi Flutter.

Jawab:
Instance CookieRequest perlu dibagikan ke semua komponen (biasanya melalui Provider) karena instance tersebut menyimpan status sesi (apakah pengguna logged in atau tidak) dan cookies yang telah diperoleh saat proses login. Jika setiap komponen membuat instance baru, cookies sesi akan hilang, dan permintaan API (seperti membuat produk atau melihat daftar produk pengguna) akan dianggap sebagai permintaan yang tidak terautentikasi oleh Django.

Jelaskan konfigurasi konektivitas yang diperlukan agar Flutter dapat berkomunikasi dengan Django. Mengapa kita perlu menambahkan 10.0.2.2 pada ALLOWED_HOSTS, mengaktifkan CORS dan pengaturan SameSite/cookie, dan menambahkan izin akses internet di Android? Apa yang akan terjadi jika konfigurasi tersebut tidak dilakukan dengan benar?

Jawab:
onfigurasi konektivitas melibatkan: 1) Menambahkan 10.0.2.2 pada ALLOWED_HOSTS Django agar Android Emulator dapat mengakses server lokal (karena localhost di emulator berbeda), 2) Mengaktifkan CORS (django-cors-headers) untuk mengizinkan permintaan lintas domain dari Flutter Web (Chrome) ke Django, 3) Menyesuaikan pengaturan SameSite/cookie agar cookies sesi dapat berfungsi dengan benar di konteks mobile/browser modern, dan 4) Menambahkan izin akses internet di Android (AndroidManifest.xml) agar aplikasi memiliki hak untuk mengirim permintaan jaringan. Jika konfigurasi ini tidak dilakukan dengan benar, koneksi akan gagal, menghasilkan error 400 Bad Request (karena ALLOWED_HOSTS atau CSRF) atau gagal terhubung/Network Error (karena masalah IP atau izin Android/CORS).

Jelaskan mekanisme pengiriman data mulai dari input hingga dapat ditampilkan pada Flutter.

Jawab:
Mekanisme pengiriman data dimulai ketika pengguna mengklik tombol (misalnya "All Products"), memicu widget FutureBuilder yang memanggil fungsi asinkron (misalnya fetchProducts). Fungsi ini menggunakan CookieRequest.get() untuk mengirim permintaan HTTP GET ke endpoint JSON Django. Django memproses permintaan, mengambil data dari database, lalu mengembalikannya sebagai string JSON. Flutter menerima string JSON, mendekodekannya, memetakan data ke model Dart (ProductEntry), dan akhirnya FutureBuilder membangun widget ListView/Gridview yang menampilkan data tersebut (misalnya name dan price) ke antarmuka pengguna.

Jelaskan mekanisme autentikasi dari login, register, hingga logout. Mulai dari input data akun pada Flutter ke Django hingga selesainya proses autentikasi oleh Django dan tampilnya menu pada Flutter.

Jawab:
Mekanisme autentikasi dimulai ketika pengguna menginput kredensial di Flutter. Data dikirim menggunakan CookieRequest.postJson() ke endpoint Django (/auth/register/ atau /auth/login/). Django memvalidasi data; jika login berhasil, Django membuat cookie sesi dan mengirimkannya kembali ke Flutter. Instance CookieRequest di Flutter secara otomatis menyimpan cookies ini, menandakan status login berhasil. Setelah itu, Flutter menavigasi ke menu utama. Proses logout terjadi ketika Flutter memanggil CookieRequest.logout() ke endpoint Django (/auth/logout/); Django menghapus cookie sesi di server dan memerintahkan browser/aplikasi untuk menghapusnya, dan Flutter kemudian kembali ke halaman login.

Jelaskan bagaimana cara kamu mengimplementasikan checklist di atas secara step-by-step! (bukan hanya sekadar mengikuti tutorial).

Jawab:
-Membuat model Product (dengan user Foreign Key) dan views (list JSON, detail view, create view) di app main Django, dan mengkonfigurasi urls.py.

- Menginstal pbp_django_auth dan provider, serta membuat main.dart dengan ChangeNotifierProvider untuk membagikan CookieRequest.

- Membuat LoginPage dan RegisterPage yang menggunakan CookieRequest.login() dan postJson() untuk berinteraksi dengan endpoint Django.

- Membuat model Dart (ProductEntry), lalu membuat ProductEntryListPage dengan FutureBuilder untuk memanggil API list JSON (request.get('/json/')) dan menampilkan data ke ListView menggunakan ProductEntryCard.

- Membuat ProductDetailPage yang menerima objek ProductEntry sebagai parameter, lalu menampilkan semua atribut produk, dan menambahkan tombol "Back".

- Menambahkan view di Django (/my-json/) untuk memfilter produk berdasarkan request.user dan memodifikasi ProductEntryListPage di Flutter agar dapat menerima parameter untuk memanggil endpoint /my-json/ saat tombol "My Products" ditekan.

- Menambahkan tombol logout di LeftDrawer dan menghapus logika logout yang redundan dari ItemCard.