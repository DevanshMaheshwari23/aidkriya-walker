import '../../domain/entities/verification_entity.dart';

class VerificationModel extends VerificationEntity {
  VerificationModel({
    required String id,
    required String userId,
    required String documentType,
    required String documentNumber,
    required String documentImageUrl,
    String? status,
    String? rejectionReason,
    DateTime? submittedAt,
    DateTime? verifiedAt,
  }) : super(
          id: id,
          userId: userId,
          documentType: documentType,
          documentNumber: documentNumber,
          documentImageUrl: documentImageUrl,
          status: status,
          rejectionReason: rejectionReason,
          submittedAt: submittedAt,
          verifiedAt: verifiedAt,
        );

  factory VerificationModel.fromJson(Map<String, dynamic> json) {
    return VerificationModel(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      documentType: json['document_type'] as String,
      documentNumber: json['document_number'] as String,
      documentImageUrl: json['document_image_url'] as String,
      status: json['status'] as String?,
      rejectionReason: json['rejection_reason'] as String?,
      submittedAt: json['submitted_at'] != null
          ? DateTime.parse(json['submitted_at'])
          : null,
      verifiedAt: json['verified_at'] != null
          ? DateTime.parse(json['verified_at'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'document_type': documentType,
      'document_number': documentNumber,
      'document_image_url': documentImageUrl,
      'status': status,
      'rejection_reason': rejectionReason,
      'submitted_at': submittedAt?.toIso8601String(),
      'verified_at': verifiedAt?.toIso8601String(),
    };
  }
}
