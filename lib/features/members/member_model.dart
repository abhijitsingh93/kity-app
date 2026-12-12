class MemberRecord {
  const MemberRecord({
    required this.id,
    required this.name,
    required this.createdAt,
    this.phone,
    this.upiId,
    this.notes,
    this.nominee,
    this.reference,
  });

  final String id;
  final String name;
  final DateTime createdAt;
  final String? phone;
  final String? upiId;
  final String? notes;
  final String? nominee;
  final String? reference;

  String? validate() {
    if (name.trim().isEmpty) {
      return 'Enter a member name.';
    }
    return null;
  }
}
