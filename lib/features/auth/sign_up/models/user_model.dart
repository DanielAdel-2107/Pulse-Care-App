class UserModel {
  final String id;
  final String fullName;
  final String email;
  final String phoneNumber;
  final String image;
  final int? age;
  final String? gender;
  final String? hospital;
  final String? doctor;
  final double? weight;
  final String? activityLevel;
  final bool? smoking;
  final String? stressLevel;
  final DateTime? createdAt;

  UserModel({
    required this.id,
    required this.fullName,
    required this.email,
    required this.phoneNumber,
    required this.image,
    this.age,
    this.gender,
    this.hospital,
    this.doctor,
    this.weight,
    this.activityLevel,
    this.smoking,
    this.stressLevel,
    this.createdAt,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as String,
      fullName: json['full_name'] ?? '',
      email: json['email'] ?? '',
      phoneNumber: json['phone_number'] ?? '',
      image: json['image'] ?? '',
      age: json['age'] as int?,
      gender: json['gender'] as String?,
      hospital: json['hospital'] as String?,
      doctor: json['doctor'] as String?,
      weight: (json['weight'] as num?)?.toDouble(),
      activityLevel: json['activity_level'] as String?,
      smoking: json['smoking'] as bool?,
      stressLevel: json['stress_level'] as String?,
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : null,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'full_name': fullName,
        'email': email,
        'phone_number': phoneNumber,
        'image': image,
        if (age != null) 'age': age,
        if (gender != null) 'gender': gender,
        if (hospital != null) 'hospital': hospital,
        if (doctor != null) 'doctor': doctor,
        if (weight != null) 'weight': weight,
        if (activityLevel != null) 'activity_level': activityLevel,
        if (smoking != null) 'smoking': smoking,
        if (stressLevel != null) 'stress_level': stressLevel,
        if (createdAt != null) 'created_at': createdAt!.toIso8601String(),
      };

  UserModel copyWith({
    int? age,
    String? gender,
    String? hospital,
    String? doctor,
    double? weight,
    String? activityLevel,
    bool? smoking,
    String? stressLevel,
  }) {
    return UserModel(
      id: id,
      fullName: fullName,
      email: email,
      phoneNumber: phoneNumber,
      image: image,
      age: age ?? this.age,
      gender: gender ?? this.gender,
      hospital: hospital ?? this.hospital,
      doctor: doctor ?? this.doctor,
      weight: weight ?? this.weight,
      activityLevel: activityLevel ?? this.activityLevel,
      smoking: smoking ?? this.smoking,
      stressLevel: stressLevel ?? this.stressLevel,
      createdAt: createdAt,
    );
  }
}
