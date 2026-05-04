enum VisionBoardItemStatus {
  ok('ok'),
  notFound('not-found'),
  forbidden('forbidden');

  final String value;

  const VisionBoardItemStatus(this.value);

  static VisionBoardItemStatus fromString(String value) =>
      VisionBoardItemStatus.values.firstWhere(
        (VisionBoardItemStatus status) => status.value == value,
      );
}

