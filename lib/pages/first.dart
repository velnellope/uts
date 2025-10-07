// First.dart - Halaman Login
import 'package:flutter/material.dart';
import '../widgets/custom_app_bar.dart';
import '../widgets/university_logo.dart';
import 'home.dart';

class FirstPage extends StatefulWidget {
  const FirstPage({super.key});

  @override
  State<FirstPage> createState() => _FirstPageState();
}

class _FirstPageState extends State<FirstPage> {
  final _nameCtrl = TextEditingController();
  final _nimCtrl = TextEditingController();
  String _selectedProgram = 'Sistem Informasi';
  final List<String> _programs = ['Sistem Informasi', 'Teknologi Informasi'];

  @override
  void dispose() {
    _nameCtrl.dispose();
    _nimCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // responsive padding via MediaQuery
    final w = MediaQuery.of(context).size.width;
    final padding = w > 800 ? 48.0 : (w > 600 ? 32.0 : 16.0);

    return Scaffold(
      appBar: const CustomAppBar(title: 'TALKADEMY - Login'),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(padding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 12),

            // Ganti logo sesuai file kamu
            Image.asset(
              'assets/images/LOGO.png',
              height: 120,
            ),

            const SizedBox(height: 18),
            TextField(
              controller: _nameCtrl,
              decoration: const InputDecoration(
                labelText: 'Nama Mahasiswa',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _nimCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'NIM',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),

            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Pilih Program Studi',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
            const SizedBox(height: 8),

            // List program studi
            Container(
              height: 140,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
              ),
              child: ListView.separated(
                padding: const EdgeInsets.all(8),
                itemCount: _programs.length,
                separatorBuilder: (_, __) => const Divider(height: 8),
                itemBuilder: (ctx, idx) {
                  final val = _programs[idx];
                  final selected = val == _selectedProgram;
                  return ListTile(
                    title: Text(val),
                    leading: CircleAvatar(
                      backgroundColor: selected
                          ? Colors.pink.shade400
                          : Colors.grey.shade300,
                      child: Text(val[0]),
                    ),
                    trailing: selected
                        ? const Icon(Icons.check_circle, color: Colors.pink)
                        : null,
                    onTap: () => setState(() => _selectedProgram = val),
                  );
                },
              ),
            ),

            const SizedBox(height: 18),

            // Tombol "Masuk"
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.pink.shade600,
                  foregroundColor: Colors.white, // teks putih
                  shape: const StadiumBorder(),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  textStyle: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                onPressed: () {
                  final name = _nameCtrl.text.trim();
                  final nim = _nimCtrl.text.trim();

                  if (name.isEmpty || nim.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Isi nama dan NIM dahulu'),
                      ),
                    );
                    return;
                  }

                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (_) => HomePage(
                        mahasiswaNama: name,
                        mahasiswaNim: nim,
                        programStudi: _selectedProgram,
                      ),
                    ),
                  );
                },
                child: const Text('Masuk'),
              ),
            ),

            const SizedBox(height: 8),

            // Tombol Demo
            TextButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const HomePage(
                      mahasiswaNama: 'Demo Mahasiswa',
                      mahasiswaNim: '000000',
                      programStudi: 'Sistem Informasi',
                    ),
                  ),
                );
              },
              child: const Text(
                'Masuk sebagai demo',
                style: TextStyle(color: Colors.pink),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
