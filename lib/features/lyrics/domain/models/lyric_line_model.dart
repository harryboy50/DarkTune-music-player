class LyricLineModel {
  final Duration timestamp;
  final String text;
  final String translation;
  final String romanHindi;
  final String? meaning;

  const LyricLineModel({
    required this.timestamp,
    required this.text,
    required this.translation,
    required this.romanHindi,
    this.meaning,
  });

  LyricLineModel copyWith({
    Duration? timestamp,
    String? text,
    String? translation,
    String? romanHindi,
    String? meaning,
  }) {
    return LyricLineModel(
      timestamp: timestamp ?? this.timestamp,
      text: text ?? this.text,
      translation: translation ?? this.translation,
      romanHindi: romanHindi ?? this.romanHindi,
      meaning: meaning ?? this.meaning,
    );
  }

  factory LyricLineModel.fromJson(Map<String, dynamic> json) {
    return LyricLineModel(
      timestamp: Duration(milliseconds: json['timestamp_ms'] ?? json['timestampMs'] ?? 0),
      text: json['text'] as String,
      translation: json['translation'] as String? ?? '',
      romanHindi: json['roman_hindi'] ?? json['romanHindi'] ?? '',
      meaning: json['meaning'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'timestamp_ms': timestamp.inMilliseconds,
      'text': text,
      'translation': translation,
      'roman_hindi': romanHindi,
      'meaning': meaning,
    };
  }
}
