import 'package:voting_admin/models/Contestant.dart';
import 'package:voting_admin/models/User.dart';

class Level {
  String? id;
  String? name;
  List<User> users;
  List<Contestant> contestant;

  Level({
    required this.id,
    required this.name,
    required this.users,
    required this.contestant,
  });

  factory Level.fromJson(Map<dynamic, dynamic> json) {
    List usersData = json["boards"] as List;
    List<User> users = usersData.map((sb) => User.fromJson(sb)).toList();
    List contestants = json["contestants"] as List;
    List<Contestant> contestant = contestants
        .map((sb) => Contestant.fromJson(sb))
        .toList();
    return Level(
      id: json["_id"],
      name: json["name"],
      users: users,
      contestant: contestant,
    );
  }
}
