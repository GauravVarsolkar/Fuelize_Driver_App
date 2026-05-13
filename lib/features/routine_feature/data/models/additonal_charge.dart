class AdditionCharge {
  final String label;
  final double value;
  final String breakUpType;
  final String name;
  final int breakUpId;

  AdditionCharge({
    required this.label,
    required this.value,
    required this.breakUpType,
    required this.name,
    required this.breakUpId,
  });

  /// Convert a Map (JSON) to an AdditionCharge object
  factory AdditionCharge.fromMap(Map<String, dynamic> data) {
    return AdditionCharge(
      name: data['name'].toString(),
      label: data['label'].toString(),
      value: double.tryParse(data['value'].toString()) ?? 0.0,
      breakUpType: data['breakup_type'].toString(),
      breakUpId: data['breakup_id'] ?? 0,
    );
  }

  /// Convert AdditionCharge object to a Map (JSON format)
  Map<String, dynamic> toMap() {
    return {
      'label': label,
      'value': value,
      'breakup_type': breakUpType,
      'name': name,
      'breakup_id': breakUpId,
    };
  }

  @override
  String toString() {
    return 'AdditionCharge{label: $label, value: $value, breakUpType: $breakUpType, name: $name, breakUpId: $breakUpId}';
  }
}
