import 'package:intl/intl.dart';

class IgnoreModel {
  int id;
  DateTime time;

  IgnoreModel({required this.id, required this.time});

  factory IgnoreModel.fromJson(Map<String, dynamic> json) => IgnoreModel(
    id: json['id'],
    time: DateFormat('dd-MM-yyyy HH:mm').parse(json['time']),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "time": DateFormat('dd-MM-yyyy HH:mm').format(time),
  };
}
