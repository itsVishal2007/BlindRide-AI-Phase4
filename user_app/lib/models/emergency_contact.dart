/// A contact the rider can reach from the Emergency SOS screen.
///
/// Phase 4 scope note: [SosService.demoContacts] returns a fixed DEMO
/// list. A later phase can replace that with contacts synced from the
/// rider's Firestore profile — this class's shape stays the same.
class EmergencyContact {
  const EmergencyContact({
    required this.name,
    required this.phoneNumber,
    required this.relation,
  });

  final String name;
  final String phoneNumber;
  final String relation;
}
