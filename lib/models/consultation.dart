class Consultation {
  final String id;
  final String lecturer;
  final DateTime when;
  final String notes;
  final String status; // scheduled, done, canceled
  final String? feedback;

  Consultation({
    required this.id,
    required this.lecturer,
    required this.when,
    required this.notes,
    this.status = 'scheduled',
    this.feedback,
  });
}
