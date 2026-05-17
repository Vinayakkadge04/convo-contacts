class ContactModel {
  final String id;
  final String name;
  final String phone;
  final String email;
  final String company;
  final String notes;
  final String imagePath;
  final bool isFavorite;
  final String createdAt;

  ContactModel({
    required this.id,
    required this.name,
    required this.phone,
    required this.email,
    required this.company,
    required this.notes,
    required this.imagePath,
    required this.isFavorite,
    required this.createdAt,
  });

  factory ContactModel.fromMap(Map<String, dynamic> map) {
    return ContactModel(
      id: map['id'],
      name: map['name'],
      phone: map['phone'],
      email: map['email'],
      company: map['company'],
      notes: map['notes'],
      imagePath: map['imagePath'],
      isFavorite: map['isFavorite'] == 1,
      createdAt: map['createdAt'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'phone': phone,
      'email': email,
      'company': company,
      'notes': notes,
      'imagePath': imagePath,
      'isFavorite': isFavorite ? 1 : 0,
      'createdAt': createdAt,
    };
  }
}