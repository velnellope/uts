// schedule.dart
import 'package:flutter/material.dart';
import '../models/consultation.dart';
import 'package:intl/intl.dart';

class ScheduleTab extends StatelessWidget {
  final List<Consultation> consultations;
  final List<String> lecturers;
  final VoidCallback onStartChat;

  const ScheduleTab({super.key, required this.consultations, required this.lecturers, required this.onStartChat});

  @override
  Widget build(BuildContext context) {
    final upcoming = consultations.where((c) => c.when.isAfter(DateTime.now())).toList()
      ..sort((a, b) => a.when.compareTo(b.when));

    return Padding(
      padding: const EdgeInsets.all(12),
      child: Column(children: [
        Align(alignment: Alignment.centerLeft, child: Text('Upcoming', style: Theme.of(context).textTheme.titleMedium)),
        const SizedBox(height: 8),
        Expanded(
          child: upcoming.isEmpty
              ? Center(child: Text('Belum ada jadwal. Tekan tombol "Jadwalkan" di atas.', style: TextStyle(color: Colors.grey[700])))
              : ListView.separated(
            itemBuilder: (ctx, i) {
              final c = upcoming[i];
              return ListTile(
                tileColor: Colors.white,
                leading: CircleAvatar(child: Text(c.lecturer.split(' ').last[0])),
                title: Text(c.lecturer),
                subtitle: Text('${DateFormat.yMMMd().add_jm().format(c.when)}\n${c.notes}'),
                isThreeLine: true,
                trailing: PopupMenuButton<String>(
                  onSelected: (v) {
                    if (v == 'start') onStartChat();
                    if (v == 'cancel') {
                      // cannot modify list here because stateless; in real app use provider/bloc or callback to parent
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Cancel (needs parent callback)')));
                    }
                  },
                  itemBuilder: (_) => const [
                    PopupMenuItem(value: 'start', child: Text('Mulai Chat / Call')),
                    PopupMenuItem(value: 'cancel', child: Text('Batal')),
                  ],
                ),
              );
            },
            separatorBuilder: (_, __) => const SizedBox(height: 8),
            itemCount: upcoming.length,
          ),
        )
      ]),
    );
  }
}
