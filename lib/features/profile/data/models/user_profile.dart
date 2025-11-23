class UserProfile {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String? imageUrl;
  final bool isVerified;
  final int totalTickets;
  final int totalTrips;
  final double totalSavings;
  final DateTime createdAt;

  UserProfile({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    this.imageUrl,
    this.isVerified = false,
    this.totalTickets = 0,
    this.totalTrips = 0,
    this.totalSavings = 0.0,
    required this.createdAt,
  });

  UserProfile copyWith({
    String? id,
    String? name,
    String? email,
    String? phone,
    String? imageUrl,
    bool? isVerified,
    int? totalTickets,
    int? totalTrips,
    double? totalSavings,
    DateTime? createdAt,
  }) {
    return UserProfile(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      imageUrl: imageUrl ?? this.imageUrl,
      isVerified: isVerified ?? this.isVerified,
      totalTickets: totalTickets ?? this.totalTickets,
      totalTrips: totalTrips ?? this.totalTrips,
      totalSavings: totalSavings ?? this.totalSavings,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'imageUrl': imageUrl,
      'isVerified': isVerified,
      'totalTickets': totalTickets,
      'totalTrips': totalTrips,
      'totalSavings': totalSavings,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    return UserProfile(
      id: json['id'] as String,
      name: json['name'] as String,
      email: json['email'] as String,
      phone: json['phone'] as String,
      imageUrl: json['imageUrl'] as String?,
      isVerified: json['isVerified'] as bool? ?? false,
      totalTickets: json['totalTickets'] as int? ?? 0,
      totalTrips: json['totalTrips'] as int? ?? 0,
      totalSavings: (json['totalSavings'] as num?)?.toDouble() ?? 0.0,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }
}
