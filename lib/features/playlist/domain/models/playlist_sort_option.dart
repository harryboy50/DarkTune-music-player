enum PlaylistSortOption {
  dateAdded('Date Added'),
  title('Title'),
  artist('Artist'),
  custom('Custom Order');

  final String label;
  const PlaylistSortOption(this.label);
}
