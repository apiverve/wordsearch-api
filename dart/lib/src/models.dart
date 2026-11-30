/// Response models for the Word Search Generator API.

/// API Response wrapper.
class WordsearchResponse {
  final String status;
  final dynamic error;
  final WordsearchData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  WordsearchResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory WordsearchResponse.fromJson(Map<String, dynamic> json) => WordsearchResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? WordsearchData.fromJson(json['data']) : null,
    premium: json['premium'] != null ? PremiumInfo.fromJson(json['premium']) : null,
  );

  Map<String, dynamic> toJson() => {
    'status': status,
    if (error != null) 'error': error,
    if (data != null) 'data': data,
    if (premium != null) 'premium': premium!.toJson(),
  };
}

/// Describes fields the current plan does not unlock. Locked fields arrive as null
/// in [data], and [lockedFields] names them (nested ones use dot paths).
class PremiumInfo {
  final String? message;
  final String? upgradeUrl;
  final List<String>? lockedFields;

  PremiumInfo({this.message, this.upgradeUrl, this.lockedFields});

  factory PremiumInfo.fromJson(Map<String, dynamic> json) => PremiumInfo(
    message: json['message'] as String?,
    upgradeUrl: json['upgrade_url'] as String?,
    lockedFields: (json['locked_fields'] as List?)?.map((e) => e.toString()).toList(),
  );

  Map<String, dynamic> toJson() => {
    if (message != null) 'message': message,
    if (upgradeUrl != null) 'upgrade_url': upgradeUrl,
    if (lockedFields != null) 'locked_fields': lockedFields,
  };
}

/// Response data for the Word Search Generator API.

class WordsearchData {
  List<List<String>>? grid;
  List<WordsearchDataWordsItem>? words;
  num? wordCount;
  num? size;
  String? difficulty;
  String? html;
  WordsearchDataImage? image;
  WordsearchDataSolutionimage? solutionImage;

  WordsearchData({
    this.grid,
    this.words,
    this.wordCount,
    this.size,
    this.difficulty,
    this.html,
    this.image,
    this.solutionImage,
  });

  factory WordsearchData.fromJson(Map<String, dynamic> json) => WordsearchData(
      grid: json['grid'] == null ? null : (json['grid'] as List).map((e0) => (e0 as List).map((e1) => e1 as String).toList()).toList(),
      words: (json['words'] as List?)?.map((e) => WordsearchDataWordsItem.fromJson(e)).toList(),
      wordCount: json['wordCount'],
      size: json['size'],
      difficulty: json['difficulty'],
      html: json['html'],
      image: json['image'] != null ? WordsearchDataImage.fromJson(json['image']) : null,
      solutionImage: json['solutionImage'] != null ? WordsearchDataSolutionimage.fromJson(json['solutionImage']) : null,
    );
}

class WordsearchDataWordsItem {
  String? word;
  WordsearchDataWordsItemStart? start;
  String? direction;

  WordsearchDataWordsItem({
    this.word,
    this.start,
    this.direction,
  });

  factory WordsearchDataWordsItem.fromJson(Map<String, dynamic> json) => WordsearchDataWordsItem(
      word: json['word'],
      start: json['start'] != null ? WordsearchDataWordsItemStart.fromJson(json['start']) : null,
      direction: json['direction'],
    );
}

class WordsearchDataWordsItemStart {
  num? row;
  num? col;

  WordsearchDataWordsItemStart({
    this.row,
    this.col,
  });

  factory WordsearchDataWordsItemStart.fromJson(Map<String, dynamic> json) => WordsearchDataWordsItemStart(
      row: json['row'],
      col: json['col'],
    );
}

class WordsearchDataImage {
  String? imageName;
  String? format;
  String? downloadURL;
  num? expires;

  WordsearchDataImage({
    this.imageName,
    this.format,
    this.downloadURL,
    this.expires,
  });

  factory WordsearchDataImage.fromJson(Map<String, dynamic> json) => WordsearchDataImage(
      imageName: json['imageName'],
      format: json['format'],
      downloadURL: json['downloadURL'],
      expires: json['expires'],
    );
}

class WordsearchDataSolutionimage {
  String? imageName;
  String? format;
  String? downloadURL;
  num? expires;

  WordsearchDataSolutionimage({
    this.imageName,
    this.format,
    this.downloadURL,
    this.expires,
  });

  factory WordsearchDataSolutionimage.fromJson(Map<String, dynamic> json) => WordsearchDataSolutionimage(
      imageName: json['imageName'],
      format: json['format'],
      downloadURL: json['downloadURL'],
      expires: json['expires'],
    );
}

class WordsearchRequest {
  List<String> words;
  num? size;
  String? difficulty;

  WordsearchRequest({
    required this.words,
    this.size,
    this.difficulty,
  });

  Map<String, dynamic> toJson() => {
      'words': words,
      if (size != null) 'size': size,
      if (difficulty != null) 'difficulty': difficulty,
    };
}
