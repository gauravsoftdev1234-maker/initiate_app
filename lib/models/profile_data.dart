// lib/models/profile_data.dart
class ProfileData {
  String? firstName;
  DateTime? dateOfBirth;
  String? gender;
  List<String> sexualOrientations = [];
  bool showGenderOnProfile = false;
  bool showOrientationOnProfile = false;
  List<String> interestsIn = [];
  String? lookingFor;
  String? education;
  Map<String, dynamic> lifestyle = {};
  double distancePreference = 50.0;
  List<String> interests = [];
  String? bio;
  List<String> photoUrls = [];
  bool contactsPermission = false;
  bool locationPermission = false;
  bool photoVerified = false;

  Map<String, dynamic> toJson() {
    return {
      'firstName': firstName,
      'dateOfBirth': dateOfBirth?.toIso8601String(),
      'gender': gender,
      'sexualOrientations': sexualOrientations,
      'showGenderOnProfile': showGenderOnProfile,
      'showOrientationOnProfile': showOrientationOnProfile,
      'interestsIn': interestsIn,
      'lookingFor': lookingFor,
      'education': education,
      'lifestyle': lifestyle,
      'distancePreference': distancePreference,
      'interests': interests,
      'bio': bio,
      'photoUrls': photoUrls,
      'contactsPermission': contactsPermission,
      'locationPermission': locationPermission,
      'photoVerified': photoVerified,
    };
  }

  static ProfileData fromJson(Map<String, dynamic> json) {
    return ProfileData()
      ..firstName = json['firstName']
      ..dateOfBirth = json['dateOfBirth'] != null
          ? DateTime.parse(json['dateOfBirth'])
          : null
      ..gender = json['gender']
      ..sexualOrientations = List<String>.from(json['sexualOrientations'] ?? [])
      ..showGenderOnProfile = json['showGenderOnProfile'] ?? false
      ..showOrientationOnProfile = json['showOrientationOnProfile'] ?? false
      ..interestsIn = List<String>.from(json['interestsIn'] ?? [])
      ..lookingFor = json['lookingFor']
      ..education = json['education']
      ..lifestyle = Map<String, dynamic>.from(json['lifestyle'] ?? {})
      ..distancePreference = json['distancePreference']?.toDouble() ?? 50.0
      ..interests = List<String>.from(json['interests'] ?? [])
      ..bio = json['bio']
      ..photoUrls = List<String>.from(json['photoUrls'] ?? [])
      ..contactsPermission = json['contactsPermission'] ?? false
      ..locationPermission = json['locationPermission'] ?? false
      ..photoVerified = json['photoVerified'] ?? false;
  }
}