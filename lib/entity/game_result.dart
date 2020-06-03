
class GameResult {

  final String playingDate;
  final bool isWin;
  final int gameType;

	GameResult.fromJsonMap(Map<String, dynamic> map): 
		playingDate = map["playingDate"],
		isWin = map["isWin"],
		gameType = map["gameType"];

	Map<String, dynamic> toJson() {
		final Map<String, dynamic> data = new Map<String, dynamic>();
		data['playingDate'] = playingDate;
		data['isWin'] = isWin;
		data['gameType'] = gameType;
		return data;
	}
}
