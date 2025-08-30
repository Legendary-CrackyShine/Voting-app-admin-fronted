class Vote {
  final String code, name, title, level, levelId;
  final int normalVote, boardVote;
  final double result;

  Vote({
    required this.code,
    required this.name,
    required this.title,
    required this.level,
    required this.levelId,
    required this.normalVote,
    required this.boardVote,
    required this.result,
  });

  factory Vote.fromJson(Map<dynamic, dynamic> json) {
    return Vote(
      code: json["contestantCode"],
      name: json["contestantName"],
      title: json["contestantTitle"],
      level: json["levelName"],
      levelId: json["levelId"],
      normalVote: int.tryParse(json["normalVotesTotal"].toString()) ?? 0,
      boardVote: int.tryParse(json["boardVotesTotal"].toString()) ?? 0,
      result: double.tryParse(json["percent"].toString()) ?? 0.0,
    );
  }
}
