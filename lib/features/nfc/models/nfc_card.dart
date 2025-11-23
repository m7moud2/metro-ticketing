class NfcCard {
  final String id;
  final String type;
  final double balance;

  NfcCard({
    required this.id,
    this.type = 'regular',
    this.balance = 0.0,
  });

  factory NfcCard.fromJson(Map<String, dynamic> json) {
    return NfcCard(
      id: json['id']?.toString() ?? '',
      type: json['type']?.toString() ?? 'regular',
      balance: (json['balance'] as num?)?.toDouble() ?? 0.0,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'type': type,
    'balance': balance,
  };
}
