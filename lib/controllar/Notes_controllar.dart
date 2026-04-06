import 'package:class26/controllar/models/Notes_model.dart';
import 'package:get/get.dart';

class NotesControllar extends GetxController {
  RxList<NotesModel> Notes = <NotesModel>[].obs;

  addnotes(NotesModel notesdeta) {
    Notes.add(notesdeta);
    update();
  }
}
