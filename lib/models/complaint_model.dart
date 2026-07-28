enum ComplaintStatus { open, inProgress, resolved }

extension ComplaintStatusX on ComplaintStatus {
  String get value {
    switch (this) {
      case ComplaintStatus.open:
        return 'open';
      case ComplaintStatus.inProgress:
        return 'in_progress';
      case ComplaintStatus.resolved:
        return 'resolved';
    }
  }

  static ComplaintStatus fromString(String value) {
    switch (value) {
      case 'in_progress':
        return ComplaintStatus.inProgress;
      case 'resolved':
        return ComplaintStatus.resolved;
      case 'open':
      default:
        return ComplaintStatus.open;
    }
  }
}

class ComplaintModel {
  final String id;
  final String userId;
  final String userName;
  final String subject;
  final String description;
  final ComplaintStatus status;
  final DateTime createdAt;

  ComplaintModel({
    required this.id,
    required this.userId,
    required this.userName,
    required this.subject,
    required this.description,
    this.status = ComplaintStatus.open,
    required this.createdAt,
  });

  factory ComplaintModel.fromMap(Map<String, dynamic> map, String id) {
    return ComplaintModel(
      id: id,
      userId: map['userId'] ?? '',
      userName: map['userName'] ?? '',
      subject: map['subject'] ?? '',
      description: map['description'] ?? '',
      status: ComplaintStatusX.fromString(map['status'] ?? 'open'),
      createdAt: map['createdAt'] != null
          ? DateTime.tryParse(map['createdAt'].toString()) ?? DateTime.now()
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'userName': userName,
      'subject': subject,
      'description': description,
      'status': status.value,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}
