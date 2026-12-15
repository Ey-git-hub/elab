import 'package:elab/domain/models/EquipmentState.dart';

class Equipment {
  Equipment({
    required this.id,
    required this.title,
    required this.addedDate,
    required this.state,
  });
  final String id;
  final String title;
  final DateTime addedDate;
  final Equipmentstate state;
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'addedDate': addedDate.toIso8601String(),
      'state': state.name,
    };
  }

  factory Equipment.fromJson(Map<String, dynamic> json) {
    return Equipment(
      id: json['id'] as String,
      title: json['title'] as String,
      addedDate: DateTime.parse(json['addedDate'] as String),
      state: Equipmentstate.values.byName(json['state'] as String),
    );
  }
}
