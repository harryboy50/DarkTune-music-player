enum LibraryFilter {
  all('All'),
  playlists('Playlists'),
  artists('Artists'),
  albums('Albums'),
  downloads('Downloads'),
  history('History'),
  folders('Folders');

  final String label;
  const LibraryFilter(this.label);
}
