class FolderModel {
  final String id;
  final String title;
  final int trackCount;
  final bool isCustom;

  const FolderModel({
    required this.id,
    required this.title,
    required this.trackCount,
    this.isCustom = true,
  });
}
