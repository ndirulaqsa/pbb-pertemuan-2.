import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Portal Akademik UINAM',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFF8F8F8),
        fontFamily: 'Serif', // Menggunakan font serif agar mirip desain
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent,
          elevation: 0,
          iconTheme: IconThemeData(color: Colors.black87),
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const WelcomeScreen(),
        '/hello': (context) => const HelloScreen(),
        '/login': (context) => const LoginScreen(),
        '/dashboard': (context) => const DashboardScreen(),
        '/student_list': (context) => const StudentListScreen(),
        '/logout': (context) => const LogoutScreen(),
      },
    );
  }
}

// ==========================================
// 1. WELCOME SCREEN
// ==========================================
class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background Image (Ganti dengan asset gambar gedung)
          // Ganti Container background lama dengan ini
// -----------------------------------------------------------------
// Ganti Bagian Kode Background Lama Kamu Dengan Kode Di Bawah Ini:
// -----------------------------------------------------------------

// Latar belakang gambar dengan transparansi yang diturunkan
Positioned.fill(
  child: Opacity(
    opacity: 0.2, // Jauh lebih pudar (nilai 0.0 - 1.0)
    child: Column(
      children: [
        Expanded(
          flex: 3, // Mengatur porsi gambar atas (misal 60%)
          child: Image.asset(
            'BG1.png', // Ganti dengan nama asset gambar atas
            fit: BoxFit.cover,
            width: double.infinity,
          ),
        ),
        Expanded(
          flex: 2, // Mengatur porsi gambar bawah (misal 40%)
          child: Image.asset(
            'BG2.jpg', // Ganti dengan nama asset gambar bawah
            fit: BoxFit.cover,
            width: double.infinity,
          ),
        ),
        const Spacer(), // Tambahkan ini agar background tidak sampai full ke bawah
      ],
    ),
  ),
),
          Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Expanded(
                child: Center(
                  child: Image.asset('LOGOUIN.png', width: 300), // Logo UIN
                ),
              ),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 30),
                decoration: const BoxDecoration(
                  color: Colors.white,
                ),
                child: Column(
                  children: [
                    const Text('Let\'s get started', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.grey)),
                    const SizedBox(height: 20),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFFBBC05), // Warna Kuning
                        minimumSize: const Size(double.infinity, 50),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                      onPressed: () => Navigator.pushNamed(context, '/hello'),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text('Continue', style: TextStyle(fontSize: 18, color: Colors.white)),
                          SizedBox(width: 10),
                          Icon(Icons.arrow_right_alt, color: Colors.white),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ==========================================
// 2. HELLO SCREEN
// ==========================================
class HelloScreen extends StatelessWidget {
  const HelloScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('HELLO!', style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(30.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset('LOGOUIN.png', width: 150),
              const SizedBox(height: 40),
              const Text('Welcome To Portal Akademik', style: TextStyle(fontStyle: FontStyle.italic, fontSize: 18)),
              const SizedBox(height: 20),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF6C6C6C), // Warna Abu-abu
                  minimumSize: const Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
                onPressed: () => Navigator.pushNamed(context, '/login'),
                child: const Text('LOGIN', style: TextStyle(fontSize: 18, color: Colors.white)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ==========================================
// 3. LOGIN SCREEN
// ==========================================
class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('LOGIN', style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(30.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              decoration: InputDecoration(
                hintText: 'Username',
                filled: true,
                fillColor: Colors.grey[100],
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide.none),
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              obscureText: true,
              decoration: InputDecoration(
                hintText: 'Password',
                filled: true,
                fillColor: Colors.grey[100],
                suffixIcon: const Icon(Icons.visibility_off, color: Colors.grey),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide.none),
              ),
            ),
            const SizedBox(height: 10),
            const Text('Forgot your password?', style: TextStyle(color: Colors.grey, fontSize: 12)),
            const Spacer(),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF6C6C6C),
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
              onPressed: () => Navigator.pushNamed(context, '/dashboard'),
              child: const Text('LOGIN', style: TextStyle(fontSize: 18, color: Colors.white)),
            ),
            const SizedBox(height: 30),
            Center(child: Image.asset('LOGOUIN.png', width: 50)),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

// ==========================================
// 4. DASHBOARD SCREEN
// ==========================================
class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(context),
           Padding( // <--- Hapus kata const di sini
  padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10), // Pindahkan const ke nilai yang memang statis
  child: Align(
    alignment: Alignment.centerLeft,
    child: Container(
      padding: const EdgeInsets.all(8), // Pindahkan const ke sini
      color: Colors.grey[300],
      child: const Text('Selamat Datang!', style: TextStyle(fontWeight: FontWeight.bold)), // Pindahkan const ke sini
    ),
  ),
),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  _buildMenuCard('DAFTAR MAHASISWA', 'Berisi daftar mahasiswa', () => Navigator.pushNamed(context, '/student_list')),
                  _buildMenuCard('Jadwal Kuliah', 'Berisi jadwal kuliah', () {}),
                  _buildMenuCard('Nilai & KHS', 'Berisi nilai & khs', () {}),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildMenuCard(String title, String subtitle, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 20),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.grey[200],
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 10),
            Container(
              width: 200,
              padding: const EdgeInsets.all(10),
              color: Colors.grey[300],
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(subtitle, style: const TextStyle(fontSize: 12)),
                  const Divider(color: Colors.black),
                  const Divider(color: Colors.black),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}

// ==========================================
// 5. STUDENT LIST SCREEN
// ==========================================
class StudentListScreen extends StatelessWidget {
  const StudentListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(context),
          Padding( // <--- Hapus kata const di sini
  padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10), // Pindahkan const ke nilai yang memang statis
  child: Align(
    alignment: Alignment.centerLeft,
    child: Container(
      padding: const EdgeInsets.all(8), // Pindahkan const ke sini
      color: Colors.grey[300],
      child: const Text('Selamat Datang!', style: TextStyle(fontWeight: FontWeight.bold)), // Pindahkan const ke sini
    ),
  ),
),
            Expanded(
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 20),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('DAFTAR MAHASISWA', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    const SizedBox(height: 15),
                    Expanded(
                      child: ListView(
                        children: [
                          _buildStudentItem('Andi Khairul Aqsa', '60200124090'),
                          _buildStudentItem('Budi Santoso', '60200124001'),
                          _buildStudentItem('Citra Kirana', '60200124002'),
                          _buildStudentItem('Dewi Lestari', '60200124003'),
                          _buildStudentItem('Eko Prasetyo', '60200124004'),
                        ],
                      ),
                    ),
                    Center(
                      child: IconButton(
                        icon: const Icon(Icons.arrow_back, size: 30),
                        onPressed: () => Navigator.pop(context),
                      ),
                    )
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildStudentItem(String name, String nim) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(10),
      color: Colors.grey[300],
      child: Row(
        children: [
          const CircleAvatar(
            backgroundColor: Colors.grey,
            child: Icon(Icons.person, color: Colors.white),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                const Divider(color: Colors.black, height: 5),
                Text(nim, style: const TextStyle(fontSize: 12)),
              ],
            ),
          )
        ],
      ),
    );
  }
}

// ==========================================
// 6. LOGOUT SCREEN
// ==========================================
class LogoutScreen extends StatelessWidget {
  const LogoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.all(30.0),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Andi Khairul Aqsa', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      Text('60200124090', style: TextStyle(fontSize: 14)),
                    ],
                  ),
                  CircleAvatar(
                    radius: 25,
                    backgroundColor: Colors.white,
                    child: Icon(Icons.person, color: Colors.grey, size: 35),
                  )
                ],
              ),
            ),
            const SizedBox(height: 40),
            const Text('Anda Yakin Ingin Logout?', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF6C6C6C),
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
              onPressed: () => Navigator.pushNamedAndRemoveUntil(context, '/', (route) => false),
              child: const Text('Log out', style: TextStyle(fontSize: 18, color: Colors.white)),
            ),
            const Spacer(),
            Image.asset('LOGOUIN.png', width: 60),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

// ==========================================
// SHARED WIDGETS
// ==========================================
Widget _buildHeader(BuildContext context) {
  return Padding(
    padding: const EdgeInsets.all(20.0),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Image.asset('LOGOUIN.png', width: 60),
        GestureDetector(
          onTap: () => Navigator.pushNamed(context, '/logout'),
          child: const Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text('60200124090', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                  Text('Andi Khairul Aqsa', style: TextStyle(fontSize: 12)),
                ],
              ),
              SizedBox(width: 10),
              CircleAvatar(
                backgroundColor: Colors.white,
                child: Icon(Icons.person, color: Colors.grey),
              )
            ],
          ),
        )
      ],
    ),
  );
}

Widget _buildBottomNav() {
  return BottomNavigationBar(
    backgroundColor: const Color(0xFFFBBC05), // Kuning
    selectedItemColor: Colors.grey[700],
    unselectedItemColor: Colors.grey[700],
    showSelectedLabels: false,
    showUnselectedLabels: false,
    items: const [
      BottomNavigationBarItem(icon: Icon(Icons.home_outlined, size: 30), label: 'Home'),
      BottomNavigationBarItem(icon: Icon(Icons.search, size: 30), label: 'Search'),
    ],
  );
}