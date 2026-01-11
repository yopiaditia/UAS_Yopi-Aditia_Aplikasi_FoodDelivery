import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'beranda_tampilan.dart';

class LoginTampilan extends StatefulWidget {
  const LoginTampilan({super.key});

  @override
  State<LoginTampilan> createState() => _LoginTampilanState();
}

class _LoginTampilanState extends State<LoginTampilan> {
  final TextEditingController userC = TextEditingController();
  final TextEditingController passC = TextEditingController();

  bool showPassword = false;
  bool _isLoading = false;

  final Color mainColor = const Color(0xFFB22222);

  // Fungsi Notifikasi (Hanya untuk Error Login)
  void tampilkanNotifikasi(String pesan, bool isError) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 3),
        margin: EdgeInsets.only(
          bottom: MediaQuery.of(context).size.height - 180,
          left: 20, right: 20,
        ),
        content: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: isError ? Colors.redAccent : Colors.green,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 10, offset: const Offset(0, 5))],
          ),
          child: Row(
            children: [
              Icon(isError ? Icons.error_outline : Icons.check_circle_outline, color: Colors.white),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(isError ? "Gagal!" : "Berhasil!", style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
                    Text(pesan, style: const TextStyle(color: Colors.white)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> login() async {
    if (userC.text.isEmpty || passC.text.isEmpty) {
      tampilkanNotifikasi("Username & Password wajib diisi!", true);
      return;
    }

    setState(() => _isLoading = true);

    try {
      final url = Uri.parse('http://10.0.2.2/myresto_api/login.php');
      final response = await http.post(url, body: {'username': userC.text, 'password': passC.text});

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        if (data['sukses'] == true) {
          if (mounted) {
            // --- BAGIAN INI DIUBAH ---
            // Tidak perlu tampilkanNotifikasi di sini.
            // Langsung pindah ke Beranda sambil BAWA PESAN.
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (_) => BerandaLayar(
                  pesanSapaan: "Selamat Datang, ${userC.text}!", // Kirim pesan ke Beranda
                ),
              ),
            );
          }
        } else {
          if (mounted) tampilkanNotifikasi(data['pesan'] ?? "Gagal Login", true);
        }
      } else {
        throw Exception("Server Error");
      }
    } catch (e) {
      if (mounted) tampilkanNotifikasi("Gagal koneksi server", true);
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  // Widget Input (Sama seperti desain kamu)
  Widget _buildInput({required TextEditingController controller, required String label, required IconData icon, bool isPassword = false}) {
    return TextField(
      controller: controller,
      obscureText: isPassword && !showPassword,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: mainColor),
        suffixIcon: isPassword ? IconButton(icon: Icon(showPassword ? Icons.visibility : Icons.visibility_off), onPressed: () => setState(() => showPassword = !showPassword)) : null,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: SingleChildScrollView(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 400),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 28),
              child: Column(
                children: [
                  Text("YopiFOOD", style: TextStyle(color: mainColor, fontSize: 34, fontWeight: FontWeight.w900, letterSpacing: 1.2)),
                  const SizedBox(height: 6),
                  const Text("Masuk untuk melanjutkan", style: TextStyle(fontSize: 15, color: Colors.black54)),
                  const SizedBox(height: 40),
                  _buildInput(controller: userC, label: "Username", icon: Icons.person),
                  const SizedBox(height: 20),
                  _buildInput(controller: passC, label: "Password", icon: Icons.lock, isPassword: true),
                  const SizedBox(height: 35),
                  SizedBox(
                    width: double.infinity, height: 55,
                    child: ElevatedButton(
                      onPressed: _isLoading ? null : login,
                      style: ElevatedButton.styleFrom(backgroundColor: mainColor, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))),
                      child: _isLoading ? const CircularProgressIndicator(color: Colors.white) : const Text("MASUK", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
                    ),
                  ),
                  const SizedBox(height: 25),
                  Text("Versi 1.0.0", style: TextStyle(color: Colors.grey.shade400, fontSize: 12)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}