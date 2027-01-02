class FinancialCorrectionPreview {
  const FinancialCorrectionPreview({
    required this.original,
    required this.corrected,
    required this.affectedEntities,
    this.blockedReason,
  });

  final Map<String, Object?> original;
  final Map<String, Object?> corrected;
  final List<String> affectedEntities;
  final String? blockedReason;

  bool get isBlocked => blockedReason != null;

  Map<String, Object?> toAuditPayload({required String reason}) => {
    'reason': reason,
    'before': original,
    'after': corrected,
    'affectedEntities': affectedEntities,
    'recordedAt': DateTime.now().toUtc().toIso8601String(),
  };
}
