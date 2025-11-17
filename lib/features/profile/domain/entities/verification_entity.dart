import 'package:equatable/equatable.dart';

class VerificationEntity extends Equatable {
  final String id;
  final String userId;
  final String documentType;
  final String documentNumber;
  final String documentImageUrl;
  final String? status;
  final String? rejectionReason;
  final DateTime? submittedAt;
  final DateTime? verifiedAt;

  const VerificationEntity({
    required this.id,
    required this.userId,
    required this.documentType,
    required this.documentNumber,
    required this.documentImageUrl,
    this.status,
    this.rejectionReason,
    this.submittedAt,
    this.verifiedAt,
  });

  @override
  List<Object?> get props => [
        id,
        userId,
        documentType,
        documentNumber,
        documentImageUrl,
        status,
        rejectionReason,
        submittedAt,
        verifiedAt,
      ];
}
