import '../../domain/models/lyric_line_model.dart';

abstract class LyricsRemoteDataSource {
  Future<List<LyricLineModel>> fetchLyricsForTrack(String trackId);
  Future<String?> fetchTrackMeaning(String trackId);
}

class FakeLyricsRemoteDataSource implements LyricsRemoteDataSource {
  @override
  Future<List<LyricLineModel>> fetchLyricsForTrack(String trackId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    return const [
      LyricLineModel(
        timestamp: Duration(seconds: 4),
        text: "Cruising down the empty streets",
        translation: "खाली सड़कों पर गाड़ी चला रहा हूँ",
        romanHindi: "Khaali sadkon par gaadi chala raha hoon",
        meaning: "Reflects the solitary nocturnal state of driving through a quiet metropolis.",
      ),
      LyricLineModel(
        timestamp: Duration(seconds: 10),
        text: "Neon lights bleeding through the glass",
        translation: "काँच से छनकर आती नियॉन की रोशनी",
        romanHindi: "Kaanch se chhankar aati neon ki roshni",
        meaning: "Describes the aesthetic ambient glow of purple reflections on windshield glass.",
      ),
      LyricLineModel(
        timestamp: Duration(seconds: 16),
        text: "We're chasing shadows in the dark",
        translation: "हम अँधेरे में सायों का पीछा कर रहे हैं",
        romanHindi: "Hum andhere mein saayon ka peecha kar rahe hain",
        meaning: "Symbolizes pursuing elusive dreams in the void of night.",
      ),
      LyricLineModel(
        timestamp: Duration(seconds: 22),
        text: "Hoping this feeling's gonna last",
        translation: "उम्मीद है कि यह अहसास बना रहेगा",
        romanHindi: "Umeed hai ki yeh ehsaas bana rahega",
      ),
      LyricLineModel(
        timestamp: Duration(seconds: 28),
        text: "Midnight riders on the storm",
        translation: "तूफान में आधी रात के राही",
        romanHindi: "Toofan mein aadhi raat ke raahi",
      ),
      LyricLineModel(
        timestamp: Duration(seconds: 34),
        text: "Leave the world behind us now",
        translation: "अब दुनिया को पीछे छोड़ दो",
        romanHindi: "Ab duniya ko peeche chhod do",
      ),
    ];
  }

  @override
  Future<String?> fetchTrackMeaning(String trackId) async {
    await Future.delayed(const Duration(milliseconds: 150));
    return "This track was composed during a late-night studio session in Tokyo. It blends atmospheric synthwave with deep bass lines to evoke the freedom of nocturnal exploration.";
  }
}
