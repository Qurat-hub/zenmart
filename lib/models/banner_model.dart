class BannerModel {
  final String id;
  final String title;
  final String imageUrl;
  final String? linkType;
  final String? linkId;
  final int sortOrder;
  final bool isActive;

  BannerModel({
    required this.id,
    required this.title,
    required this.imageUrl,
    this.linkType,
    this.linkId,
    this.sortOrder = 0,
    this.isActive = true,
  });

  factory BannerModel.fromMap(Map<String, dynamic> map, String id) {
    return BannerModel(
      id: id,
      title: map['title'] ?? '',
      imageUrl: map['imageUrl'] ?? '',
      linkType: map['linkType'],
      linkId: map['linkId'],
      sortOrder: map['sortOrder'] ?? 0,
      isActive: map['isActive'] ?? true,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'imageUrl': imageUrl,
      'linkType': linkType,
      'linkId': linkId,
      'sortOrder': sortOrder,
      'isActive': isActive,
    };
  }
}
