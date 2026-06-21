class UserModel {
  final String uid;
  final String fullName;
  final String email;
  final String instagramAccount;
  final String profilePictureUrl;

  UserModel({
    required this.uid,
    required this.fullName,
    required this.email,
    required this.instagramAccount,
    required this.profilePictureUrl,
  });

  // Factory untuk memetakan data dari dokumen Firestore ke Objek Dart
  factory UserModel.fromFirestore(
    Map<String, dynamic> data,
    String documentId,
  ) {
    return UserModel(
      uid: documentId,
      fullName: data['fullName'] ?? '',
      email: data['email'] ?? '',
      instagramAccount: data['instagramAccount'] ?? '',
      profilePictureUrl:
          data['profilePictureUrl'] ?? 'https://via.placeholder.com/150',
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'fullName': fullName,
      'email': email,
      'instagramAccount': instagramAccount,
      'profilePictureUrl': profilePictureUrl,
      'createdAt': DateTime.now().toIso8601String(),
    };
  }
}
