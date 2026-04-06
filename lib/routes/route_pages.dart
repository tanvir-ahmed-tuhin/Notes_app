
import 'package:class26/viwes/NoteScreen.dart';
import 'package:get/get.dart';

import '../HomeScreen.dart';
import 'routs_name.dart';

class routePages{
  static List<GetPage<dynamic>>? routs =[
    GetPage(name: RouteNames.home, page: ()=>Homescreen()),
    GetPage(name: RouteNames.noteScreen, page: ()=>Notescreen()),

  ];
}