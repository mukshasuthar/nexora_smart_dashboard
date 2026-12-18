class TrackItem {
  final String title;
  final String artist;
  final String duration;
  final String? audioPath;
  final String? imageUrl;

  const TrackItem({
    required this.title,
    required this.artist,
    required this.duration,
    this.audioPath,
    this.imageUrl,
  });
}

class MusicSummary {
  final String stationLabel;
  final TrackItem currentTrack;
  final String elapsed;
  final String qualityLabel;
  final double progress;
  final List<TrackItem> upNext;

  const MusicSummary({
    required this.stationLabel,
    required this.currentTrack,
    required this.elapsed,
    required this.qualityLabel,
    required this.progress,
    required this.upNext,
  });
}
