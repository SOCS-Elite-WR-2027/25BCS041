enum RequestStatus { requested, confirmed, cancelled }

class SessionRequest {
  final String id;
  final String referenceCode;
  final String counsellorId;
  final String counsellorName;
  final String aliasCode;
  final String sessionMode;
  final String topic;
  final String timeSlotLabel;
  final String optionalNote;
  final RequestStatus status;
  final DateTime createdAt;
  final bool isDiscreetLabel;

  const SessionRequest({
    required this.id,
    required this.referenceCode,
    required this.counsellorId,
    required this.counsellorName,
    required this.aliasCode,
    required this.sessionMode,
    required this.topic,
    required this.timeSlotLabel,
    required this.optionalNote,
    required this.status,
    required this.createdAt,
    required this.isDiscreetLabel,
  });

  String get statusLabel {
    switch (status) {
      case RequestStatus.requested:
        return isDiscreetLabel ? 'Appointment pending' : 'Request pending';
      case RequestStatus.confirmed:
        return isDiscreetLabel ? 'Appointment confirmed' : 'Request confirmed';
      case RequestStatus.cancelled:
        return 'Cancelled';
    }
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'referenceCode': referenceCode,
        'counsellorId': counsellorId,
        'counsellorName': counsellorName,
        'aliasCode': aliasCode,
        'sessionMode': sessionMode,
        'topic': topic,
        'timeSlotLabel': timeSlotLabel,
        'optionalNote': optionalNote,
        'status': status.name,
        'createdAt': createdAt.toIso8601String(),
        'isDiscreetLabel': isDiscreetLabel,
      };

  factory SessionRequest.fromJson(Map<String, dynamic> json) => SessionRequest(
        id: json['id'] as String,
        referenceCode: json['referenceCode'] as String,
        counsellorId: json['counsellorId'] as String,
        counsellorName: json['counsellorName'] as String,
        aliasCode: json['aliasCode'] as String,
        sessionMode: json['sessionMode'] as String,
        topic: json['topic'] as String,
        timeSlotLabel: json['timeSlotLabel'] as String,
        optionalNote: json['optionalNote'] as String? ?? '',
        status: RequestStatus.values.byName(json['status'] as String),
        createdAt: DateTime.parse(json['createdAt'] as String),
        isDiscreetLabel: json['isDiscreetLabel'] as bool? ?? false,
      );

  SessionRequest copyWith({
    String? id,
    String? referenceCode,
    String? counsellorId,
    String? counsellorName,
    String? aliasCode,
    String? sessionMode,
    String? topic,
    String? timeSlotLabel,
    String? optionalNote,
    RequestStatus? status,
    DateTime? createdAt,
    bool? isDiscreetLabel,
  }) {
    return SessionRequest(
      id: id ?? this.id,
      referenceCode: referenceCode ?? this.referenceCode,
      counsellorId: counsellorId ?? this.counsellorId,
      counsellorName: counsellorName ?? this.counsellorName,
      aliasCode: aliasCode ?? this.aliasCode,
      sessionMode: sessionMode ?? this.sessionMode,
      topic: topic ?? this.topic,
      timeSlotLabel: timeSlotLabel ?? this.timeSlotLabel,
      optionalNote: optionalNote ?? this.optionalNote,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      isDiscreetLabel: isDiscreetLabel ?? this.isDiscreetLabel,
    );
  }
}
