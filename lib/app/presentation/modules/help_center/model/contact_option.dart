enum ContactType {
  customerService,
  whatsapp,
  website,
  facebook,
  instagram,
  tiktok,
  linkedin,
}

class ContactOption {
  final ContactType type;
  final String title;
  final String icon;
  final String description;
  final String action;
  final String? phoneNumber;

  const ContactOption({
    required this.type,
    required this.title,
    required this.icon,
    required this.description,
    required this.action,
    this.phoneNumber,
  });
}
