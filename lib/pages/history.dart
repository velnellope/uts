// history.dart
import 'package:flutter/material.dart';
import '../models/consultation.dart';
import 'package:intl/intl.dart';

class HistoryTab extends StatelessWidget {
  final List<Consultation> consultations;
  const HistoryTab({super.key, required this.consultations});

  @override
  Widget build(BuildContext context) {
    final past = consultations.where((c) => c.when.isBefore(DateTime.now())).toList()
      ..sort((a, b) => b.when.compareTo(a.when));

    return Padding(
      padding: const EdgeInsets.all(12),
      child: past.isEmpty
          ? Center(child: Text('Belum ada riwayat konsultasi.', style: TextStyle(color: Colors.grey[700])))
          : ListView.builder(
        itemCount: past.length,
        itemBuilder: (ctx, i) {
          final c = past[i];
          return Card(
            child: ListTile(
              leading: CircleAvatar(child: Text(c.lecturer.split(' ').last[0])),
              title: Text(c.lecturer),
              subtitle: Text('${DateFormat.yMMMd().add_jm().format(c.when)}\nFeedback: ${c.feedback ?? "-"}'),
              isThreeLine: true,
            ),
          );
        },
      ),
    );
  }
}

// ProfileTab used inside home.dart (simple)
class ProfileTab extends StatelessWidget {
  final String name, nim, prodi;
  const ProfileTab({super.key, required this.name, required this.nim, required this.prodi});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('Profile', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        Card(
          color: Colors.white,
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 6),
              Text('NIM: $nim'),
              Text('Program: $prodi'),
              const SizedBox(height: 12),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.pink.shade600),
                onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Edit profile (mock)'))),
                child: const Text('Edit Profile'),
              ),
            ]),
          ),
        )
      ]),
    );
  }
}
