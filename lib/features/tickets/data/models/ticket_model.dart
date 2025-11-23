

enum TicketStatus { active, used, expired }

class MetroTicket {
  final String id;
  final String from;
  final String to;
  final double price;
  final DateTime date;
  final TicketStatus status;
  final String qrCode;

  const MetroTicket({
    required this.id,
    required this.from,
    required this.to,
    required this.price,
    required this.date,
    required this.status,
    required this.qrCode,
  });
}
