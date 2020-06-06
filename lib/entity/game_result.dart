

class GameResult {

  final DateTime playingDate;
  final bool isWin;
  final int gameType;
  GameResult(this.playingDate, this.isWin, this.gameType);

	GameResult.fromJsonMap(Map<String, dynamic> map): 
		playingDate = DateTime.parse(map["playingDate"]),
		isWin = map["isWin"],
		gameType = map["gameType"];

	Map<String, dynamic> toJson() {
		final Map<String, dynamic> data = new Map<String, dynamic>();
		data['playingDate'] = playingDate.toIso8601String();
		data['isWin'] = isWin;
		data['gameType'] = gameType;
		return data;
	}
}

class ScoreCard {
	DateTime playingDate;
	//List<GameResult> games;
	int crowns;

	ScoreCard(this.playingDate, this.crowns);

	ScoreCard.fromJsonMap(Map<String, dynamic> map) {
		playingDate = DateTime.parse(map["playingDate"]);
		crowns = map["crowns"];
//		games = map["games"] != null
//				? List<GameResult>.from(
//				map["games"].map((it) => GameResult.fromJsonMap(it)))
//				: null;
	}


	Map<String, dynamic> toJson() {
		final Map<String, dynamic> data = new Map<String, dynamic>();
		data['playingDate'] = playingDate.toIso8601String();
//		data['games'] = games != null
//				? this.games.map((v) => v.toJson()).toList()
//				: null;
		data["crowns"] = crowns;
		return data;
	}

}

