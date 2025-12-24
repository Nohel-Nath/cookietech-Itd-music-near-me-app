class UpdateProfileRequest {
  final String? name;
  final String? phoneNumber;
  final String? gender;
  final String? profileImageUrl;

  const UpdateProfileRequest({
    this.name,
    this.phoneNumber,
    this.gender,
    this.profileImageUrl,
  });

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    
    // Only include non-null fields in the payload
    if (name != null) data['name'] = name;
    if (phoneNumber != null) data['phone_number'] = phoneNumber;
    if (gender != null) data['gender'] = gender;
    if (profileImageUrl != null) data['profile_image_url'] = profileImageUrl;
    
    return data;
  }
}
