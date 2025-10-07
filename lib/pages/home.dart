// home.dart - Halaman utama TALKADEMY dengan TabBar dan layout responsif
import 'package:flutter/material.dart';
import '../widgets/custom_app_bar.dart';
import '../widgets/university_logo.dart';
import '../models/consultation.dart';
import 'schedule.dart';
import 'chat.dart';
import 'history.dart';
import 'first.dart';

class HomePage extends StatefulWidget {
  final String mahasiswaNama;
  final String mahasiswaNim;
  final String programStudi;

  const HomePage({
    super.key,
    required this.mahasiswaNama,
    required this.mahasiswaNim,
    required this.programStudi,
  });

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with TickerProviderStateMixin {
  late final TabController _tabController = TabController(length: 4, vsync: this);

  // daftar konsultasi (mock)
  final List<Consultation> _consultations = [];

  // contoh dosen
  final List<String> _lecturers = ['Dr. Anita', 'Bapak Fajar', 'Ibu Dewi'];

  // contoh chat
  final Map<String, List<String>> _chats = {
    'Dr. Anita': ['Halo, bagaimana progres skripsinya?', 'Saya butuh bimbingan terkait metode.'],
    'Bapak Fajar': ['Silakan kirim draft bab 1.'],
  };

  // fungsi buka modal jadwal konsultasi
  void _openScheduleModal() async {
    String selectedLecturer = _lecturers.first;
    DateTime? selectedDate;
    TimeOfDay? selectedTime;
    final notesCtrl = TextEditingController();

    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (ctx) {
        return Padding(
          padding: EdgeInsets.only(bottom: MediaQuery.of(ctx).viewInsets.bottom),
          child: StatefulBuilder(
            builder: (context, setStateSB) {
              return Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('Jadwalkan Konsultasi',
                        style: Theme.of(context).textTheme.titleMedium),
                    const SizedBox(height: 8),
                    DropdownButtonFormField<String>(
                      value: selectedLecturer,
                      items: _lecturers
                          .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                          .toList(),
                      onChanged: (v) => setStateSB(() => selectedLecturer = v ?? selectedLecturer),
                      decoration: const InputDecoration(labelText: 'Pilih Dosen / Konselor'),
                    ),
                    const SizedBox(height: 8),
                    Row(children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () async {
                            final d = await showDatePicker(
                              context: context,
                              initialDate: DateTime.now().add(const Duration(days: 1)),
                              firstDate: DateTime.now(),
                              lastDate: DateTime.now().add(const Duration(days: 365)),
                            );
                            if (d != null) setStateSB(() => selectedDate = d);
                          },
                          child: Text(selectedDate == null
                              ? 'Pilih Tanggal'
                              : selectedDate!.toLocal().toString().split(' ')[0]),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () async {
                            final t = await showTimePicker(
                                context: context,
                                initialTime: const TimeOfDay(hour: 10, minute: 0));
                            if (t != null) setStateSB(() => selectedTime = t);
                          },
                          child: Text(selectedTime == null
                              ? 'Pilih Waktu'
                              : selectedTime!.format(context)),
                        ),
                      ),
                    ]),
                    const SizedBox(height: 8),
                    TextField(
                      controller: notesCtrl,
                      decoration: const InputDecoration(labelText: 'Catatan singkat (opsional)'),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.pink.shade600,
                          shape: const StadiumBorder(),
                        ),
                        onPressed: () {
                          if (selectedDate == null || selectedTime == null) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Pilih tanggal & waktu dulu')),
                            );
                            return;
                          }
                          final dt = DateTime(selectedDate!.year, selectedDate!.month,
                              selectedDate!.day, selectedTime!.hour, selectedTime!.minute);
                          final newC = Consultation(
                            id: DateTime.now().millisecondsSinceEpoch.toString(),
                            lecturer: selectedLecturer,
                            when: dt,
                            notes: notesCtrl.text.trim(),
                            status: 'scheduled',
                          );
                          setState(() => _consultations.add(newC));
                          Navigator.of(ctx).pop();
                          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                              content: Text('Jadwal tersimpan: ${dt.toLocal()}')));
                        },
                        child: const Text('Simpan Jadwal', style: TextStyle(color: Colors.white)),
                      ),
                    ),
                    const SizedBox(height: 12),
                  ],
                ),
              );
            },
          ),
        );
      },
    );
  }

  void _logout() {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const FirstPageForLogout()),
          (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.pink.shade50,
      appBar: CustomAppBar(
        title: 'TALKADEMY',
        actions: [
          IconButton(
            onPressed: _logout,
            icon: const Icon(Icons.logout, color: Colors.white),
          ),
        ],
      ),
      body: Column(
        children: [
          // header responsif: logo + info mahasiswa + tombol tambah jadwal
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            child: LayoutBuilder(builder: (context, constraints) {
              final isWide = constraints.maxWidth > 600;
              return isWide
                  ? Row(
                children: [
                  Image.asset('assets/images/LOGO.png', height: 72),
                  const SizedBox(width: 12),
                  Expanded(child: _userInfoCard()),
                  const SizedBox(width: 12),
                  ElevatedButton.icon(
                    icon: const Icon(Icons.add),
                    label: const Text('Jadwalkan'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.pink.shade600,
                      foregroundColor: Colors.white,
                    ),
                    onPressed: _openScheduleModal,
                  ),
                ],
              )
                  : Column(
                children: [
                  Image.asset('assets/images/LOGO.png', height: 72),
                  const SizedBox(height: 8),
                  _userInfoCard(),
                  const SizedBox(height: 8),
                  ElevatedButton.icon(
                    icon: const Icon(Icons.add),
                    label: const Text('Jadwalkan'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.pink.shade600,
                      foregroundColor: Colors.white,
                    ),
                    onPressed: _openScheduleModal,
                  ),
                ],
              );
            }),
          ),

          // TabBar section
          Container(
            color: Colors.white,
            child: TabBar(
              controller: _tabController,
              labelColor: Colors.pink.shade700,
              unselectedLabelColor: Colors.grey.shade600,
              indicatorColor: Colors.pink.shade700,
              labelStyle: const TextStyle(fontWeight: FontWeight.bold),
              tabs: const [
                Tab(text: 'Schedule'),
                Tab(text: 'Chat'),
                Tab(text: 'History'),
                Tab(text: 'Profile'),
              ],
            ),
          ),

          // Konten tiap tab
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                ScheduleTab(
                  consultations: _consultations,
                  lecturers: _lecturers,
                  onStartChat: () => _tabController.index = 1,
                ),
                ChatTab(lecturers: _lecturers, chats: _chats),
                HistoryTab(consultations: _consultations),
                ProfileTab(
                  name: widget.mahasiswaNama,
                  nim: widget.mahasiswaNim,
                  prodi: widget.programStudi,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _userInfoCard() {
    return Card(
      elevation: 1,
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(widget.mahasiswaNama,
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 6),
            Text('NIM: ${widget.mahasiswaNim} • ${widget.programStudi}',
                style: const TextStyle(color: Colors.black87)),
          ],
        ),
      ),
    );
  }
}

/// Wrapper untuk logout agar tidak circular import
class FirstPageForLogout extends StatelessWidget {
  const FirstPageForLogout({super.key});
  @override
  Widget build(BuildContext context) => const FirstPage();
}
