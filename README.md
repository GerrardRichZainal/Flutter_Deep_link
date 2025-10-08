🧭 Step 11 – Reflection Questions

1. Perbedaan antara route di Flutter dan deep link di Android
Route di Flutter adalah sistem navigasi internal aplikasi menggunakan Navigator atau pushNamed().
Sedangkan deep link adalah tautan eksternal Android yang bisa membuka aplikasi langsung ke halaman tertentu dari luar (browser, notifikasi, atau aplikasi lain).

2. Mengapa Android membutuhkan intent filter?
Karena Android perlu tahu aplikasi mana yang harus menangani URL tertentu.
Dengan intent-filter, sistem mengenali bahwa aplikasi kita dapat membuka link myapp://details.

Technical Understanding

3. Peran package uni_links
uni_links digunakan untuk membaca dan menangani URL yang memanggil aplikasi Flutter, baik saat pertama kali dibuka (cold start) maupun saat sudah berjalan (hot link).

4. Apa yang terjadi jika deep link dibuka ketika aplikasi sudah berjalan?
Aplikasi tidak restart, tetapi menerima event baru melalui uriLinkStream.
Fungsi _handleIncomingLink() akan langsung menavigasi ke halaman yang sesuai tanpa menutup halaman sebelumnya.

Debugging Insight
5. Jika adb membuka aplikasi tapi tidak menavigasi ke detail page, apa yang harus diperiksa?
Langkah pertama adalah memeriksa:
    a. Konfigurasi <intent-filter> pada AndroidManifest.xml (khususnya skema dan host).
    b. Implementasi _handleIncomingLink() di kode Flutter.
Karena salah satu dari dua hal itu biasanya menjadi penyebab link tidak terbaca oleh aplikasi.

🧠 Step 12 – Extension Challenge
Tambahkan dukungan untuk deep link baru, misalnya untuk halaman profile.
Tautan: myapp://profile/alex

1. Tambahkan kelas baru di main.dart:
class ProfileScreen extends StatelessWidget {
  final String username;
  const ProfileScreen({required this.username});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Profile')),
      body: Center(child: Text('Hello, $username!')),
    );
  }
}

2. Ubah fungsi _handleIncomingLink():
void _handleIncomingLink(Uri uri) {
  setState(() => _status = 'Received link: $uri');

  if (uri.host == 'details') {
    final id = uri.pathSegments.isNotEmpty ? uri.pathSegments[0] : 'unknown';
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => DetailScreen(id: id)),
    );
  } else if (uri.host == 'profile') {
    final username = uri.pathSegments.isNotEmpty ? uri.pathSegments[0] : 'unknown';
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => ProfileScreen(username: username)),
    );
  }
}

3. Tes di terminal:
adb shell am start -a android.intent.action.VIEW -d "myapp://profile/alex" com.example.deep_link_demo
Hasilnya: aplikasi menampilkan teks "Hello, alex!"

🧩 Step 13 – Wrap-Up Summary

Deep linking menghubungkan navigasi internal Flutter dengan intent filter Android, sehingga aplikasi bisa langsung terbuka ke halaman tertentu dari tautan eksternal.
Fitur ini sangat berguna untuk notifikasi, berbagi link halaman tertentu, atau redirect login/authentication.
Tantangan utamanya adalah menyamakan konfigurasi intent-filter dan parsing URL di Flutter, namun setelah diuji menggunakan adb, fitur deep link berjalan dengan sukses.
Dengan begitu, aplikasi kini dapat merespons link eksternal secara dinamis dan responsif 🚀