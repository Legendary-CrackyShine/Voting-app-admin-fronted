import 'package:intl/intl.dart';

class Event {
  String? id;
  double? board_weight, user_weight;
  DateTime? start_at, end_at;

  Event({
    required this.id,
    required this.board_weight,
    required this.user_weight,
    required this.start_at,
    required this.end_at,
  });

  factory Event.fromJson(Map<dynamic, dynamic> json) {
    final format = DateFormat("yyyy-MM-dd hh:mm:ss a");

    DateTime parseSafe(String str) {
      try {
        return format.parse(str);
      } catch (e) {
        print("Failed to parse date '$str': $e");
        return DateTime.now(); // fallback
      }
    }

    return Event(
      id: json["_id"] ?? "",
      board_weight: (json["board_weight"] as num).toDouble(),
      user_weight: (json["user_weight"] as num).toDouble(),
      start_at: parseSafe(json["start_at"]),
      end_at: parseSafe(json["end_at"]),
    );
  }
  static Event empty() {
    return Event(
      id: null,
      board_weight: null,
      user_weight: null,
      start_at: null,
      end_at: null,
    );
  }
}
