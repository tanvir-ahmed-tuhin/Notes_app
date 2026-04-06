import 'package:class26/controllar/Notes_controllar.dart';

import 'package:class26/routes/routs_name.dart';
import 'package:class26/utils/colors.dart';
import 'package:class26/widgets/Custom_single_note.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class Homescreen extends StatelessWidget {
  const Homescreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controllar = Get.put(NotesControllar());
    return Scaffold(
      body: Container(
        margin: EdgeInsets.only(bottom: 10),
        color: Appcolor.backgroundcolor,
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(15.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  'My notes',
                  style: TextStyle(fontSize: 35, fontWeight: FontWeight.w500),
                ),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(onPressed: () {}, icon: Icon(Icons.menu)),
                    Row(
                      children: [
                        IconButton(onPressed: () {}, icon: Icon(Icons.search)),
                        IconButton(
                          onPressed: () {},
                          icon: Icon(Icons.more_vert),
                        ),
                      ],
                    ),
                  ],
                ),
                Expanded(
                  child: Obx(()=>SingleChildScrollView(
                    child: Column(
                      children: [
                        controllar.Notes.isEmpty
                            ? Center(
                          child: Text(
                            'No notes Available !',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        )
                            : ListView.builder(
                          itemCount: controllar.Notes.length,
                          primary: false,
                          shrinkWrap: true,
                          reverse: true,
                          itemBuilder: (context, index) {
                            final note = controllar.Notes[index];

                            return CustomSingleNote(
                              tittle:  note.tittle,
                              decription: note.Description,
                              time: '10:12',
                              index: index,
                            );
                          },
                        ),
                      ],
                    ),
                  ),)
                ),
              ],
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        shape: CircleBorder(),
        backgroundColor: Appcolor.primarycolor,
        onPressed: () {
          Get.toNamed(RouteNames.noteScreen);
        },
        child: Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}
