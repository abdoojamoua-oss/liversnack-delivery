class UserModel {
  final String uid;
  final String email;
  final String fullName;
  final String phone;
  final String userType; // 'customer' or 'restaurant'
  final String? profileImage;
  final String? address;
  final double? latitude;
  final double? longitude;
  final DateTime createdAt;
  final bool isVerified;

  UserModel({
    required this.uid,
    required this.email,
    required this.fullName,
    required this.phone,
    required this.userType,
    this.profileImage,
    this.address,
    this.latitude,
    this.longitude,
    required this.createdAt,
    this.isVerified = false,
  });

  // Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'uid': uid,
      'email': email,
      'fullName': fullName,
      'phone': phone,
      'userType': userType,
      'profileImage': profileImage,
      'address': address,
      'latitude': latitude,
      'longitude': longitude,
      'createdAt': createdAt.toIso8601String(),
      'isVerified': isVerified,
    };
  }

  // Create from JSON
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      uid: json['uid'] ?? '',
      email: json['email'] ?? '',
      fullName: json['fullName'] ?? '',
      phone: json['phone'] ?? '',
      userType: json['userType'] ?? 'customer',
      profileImage: json['profileImage'],
      address: json['address'],
      latitude: json['latitude']?.toDouble(),
      longitude: json['longitude']?.toDouble(),
      createdAt: DateTime.parse(json['createdAt'] ?? DateTime.now().toIso8601String()),
      isVerified: json['isVerified'] ?? false,
    );
  }
}
