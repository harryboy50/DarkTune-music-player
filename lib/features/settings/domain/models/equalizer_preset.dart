enum EqualizerPreset {
  flat('Flat'),
  bassBoost('Bass Boost'),
  vocal('Vocal Clarity'),
  electronic('Electronic / Synth'),
  rock('Rock & Metal'),
  custom('Custom');

  final String label;
  const EqualizerPreset(this.label);
}
