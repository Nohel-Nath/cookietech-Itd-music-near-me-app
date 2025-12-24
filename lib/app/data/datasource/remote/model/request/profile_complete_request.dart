class ProfileCompleteRequest {
  final String name;
  final String phone;
  final String gender;
  final String? profileImage;

  const ProfileCompleteRequest({
    required this.name,
    required this.phone,
    required this.gender,
    this.profileImage,
  });

  Map<String, dynamic> toJson() => {
    'name': name,
    'phone_number': phone,
    'gender': gender,
    if (profileImage != null) 'profile_image_url': profileImage,
  };
}
