class PriceData {
  final String? id; // Document ID for updates/deletes
  final double gold22kPer10g;
  final double gold24kPer10g;
  final double gold18kPer10g;
  final double silverPerKg;
  final double silverPerGram;
  final DateTime timestamp;
  final String updatedBy;

  PriceData({
    this.id,
    required this.gold22kPer10g,
    required this.gold24kPer10g,
    required this.gold18kPer10g,
    required this.silverPerKg,
    required this.silverPerGram,
    required this.timestamp,
    required this.updatedBy,
  });

  factory PriceData.fromMap(Map<String, dynamic> map) {
    return PriceData(
      id: map['id'],
      gold22kPer10g: (map['gold_22k_per_10g'] as num).toDouble(),
      gold24kPer10g: (map['gold_24k_per_10g'] as num).toDouble(),
      gold18kPer10g: (map['gold_18k_per_10g'] as num).toDouble(),
      silverPerKg: (map['silver_per_kg'] as num).toDouble(),
      silverPerGram: (map['silver_per_gram'] as num).toDouble(),
      timestamp: DateTime.parse(map['timestamp']),
      updatedBy: map['updated_by'] ?? 'Unknown',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'gold_22k_per_10g': gold22kPer10g,
      'gold_24k_per_10g': gold24kPer10g,
      'gold_18k_per_10g': gold18kPer10g,
      'silver_per_kg': silverPerKg,
      'silver_per_gram': silverPerGram,
      'timestamp': timestamp.toIso8601String(),
      'updated_by': updatedBy,
    };
  }
}
