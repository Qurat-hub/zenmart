class AddressModel {
  final String id;
  final String label;
  final String street;
  final String city;
  final String phone;
  final bool isDefault;

  AddressModel({
    required this.id,
    required this.label,
    required this.street,
    required this.city,
    required this.phone,
    this.isDefault = false,
  });

  String get fullAddress => '$street, $city';

  factory AddressModel.fromMap(Map<String, dynamic> map, String id) {
    return AddressModel(
      id: id,
      label: map['label'] ?? '',
      street: map['street'] ?? '',
      city: map['city'] ?? '',
      phone: map['phone'] ?? '',
      isDefault: map['isDefault'] ?? false,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'label': label,
      'street': street,
      'city': city,
      'phone': phone,
      'isDefault': isDefault,
    };
  }
}
