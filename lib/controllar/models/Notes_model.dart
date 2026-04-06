 class NotesModel {
  final String tittle;
  final String Description;
  final DateTime? createDate;
  final DateTime?updateDate;

  NotesModel({
    required this.tittle,
    required this.Description,
    this.createDate,
    this.updateDate,
  });
}
