class Volunteer {
  const Volunteer({
    required this.id,
    required this.name,
    required this.phone,
    required this.skills,
    required this.availability,
  });

  final String id;
  final String name;
  final String phone;
  final List<String> skills;
  final String availability;

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'phone': phone,
        'skills': skills,
        'availability': availability,
      };

  factory Volunteer.fromJson(Map<String, dynamic> json) => Volunteer(
        id: json['id'] as String,
        name: json['name'] as String,
        phone: json['phone'] as String? ?? '',
        skills: List<String>.from(json['skills'] as List? ?? const []),
        availability: json['availability'] as String? ?? 'Anytime',
      );
}
