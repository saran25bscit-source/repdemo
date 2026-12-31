class EmergencyShift {
  const EmergencyShift({
    required this.id,
    required this.title,
    required this.date,
    required this.time,
    required this.location,
    required this.volunteers,
  });

  final String id;
  final String title;
  final String date;
  final String time;
  final String location;
  final List<String> volunteers;

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'date': date,
        'time': time,
        'location': location,
        'volunteers': volunteers,
      };

  factory EmergencyShift.fromJson(Map<String, dynamic> json) => EmergencyShift(
        id: json['id'] as String,
        title: json['title'] as String,
        date: json['date'] as String? ?? '',
        time: json['time'] as String? ?? '',
        location: json['location'] as String? ?? '',
        volunteers: List<String>.from(json['volunteers'] as List? ?? const []),
      );
}
