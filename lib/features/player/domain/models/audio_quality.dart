enum AudioQuality {
  flac('24-bit / 192kHz (FLAC Lossless)'),
  high('320 kbps (High Quality MP3)'),
  standard('128 kbps (Standard AAC)');

  final String label;
  const AudioQuality(this.label);
}
