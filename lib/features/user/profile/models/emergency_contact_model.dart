class EmergencyContact {
  final String? id;
  final String userId;
  final String name;
  final String phone;
  final String? relationship;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  EmergencyContact({
    this.id,
    required this.userId,
    required this.name,
    required this.phone,
    this.relationship,
    this.createdAt,
    this.updatedAt,
  });

  factory EmergencyContact.fromJson(Map<String, dynamic> json) {
    return EmergencyContact(
      id: json['id'] as String?,
      userId: json['user_id'] as String,
      name: json['name'] as String,
      phone: json['phone'] as String,
      relationship: json['relationship'] as String?,
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : null,
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'user_id': userId,
      'name': name,
      'phone': phone,
      'relationship': relationship,
    };
  }
}
