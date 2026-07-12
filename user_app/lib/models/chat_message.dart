/// A single message in the rider <-> driver chat UI.
///
/// Phase 4 scope note: this is an in-memory, DEMO conversation (no
/// backend). A later phase can back this with a Firestore
/// `rides/{id}/messages` subcollection stream without changing the
/// widget that renders these bubbles.
class ChatMessage {
  ChatMessage({
    required this.text,
    required this.fromRider,
    DateTime? sentAt,
  }) : sentAt = sentAt ?? DateTime.now();

  final String text;
  final bool fromRider;
  final DateTime sentAt;

  String get formattedTime =>
      '${sentAt.hour.toString().padLeft(2, '0')}:${sentAt.minute.toString().padLeft(2, '0')}';
}
