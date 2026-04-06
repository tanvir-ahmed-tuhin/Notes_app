import 'package:class26/controllar/Notes_controllar.dart';
import 'package:class26/controllar/models/Notes_model.dart';
import 'package:class26/utils/colors.dart';
import 'package:class26/viwes/custom%20button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Notescreen extends StatelessWidget {
  const Notescreen({super.key});

  @override
  Widget build(BuildContext context) {
    final tittleControllar = TextEditingController();
    final descriptionControllar = TextEditingController();
    final Controllar = Get.put(NotesControllar());
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Appcolor.backgroundcolor,
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(),
        ),
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.link)),
          IconButton(onPressed: () {}, icon: Icon(Icons.share)),
          IconButton(onPressed: () {}, icon: Icon(Icons.more_vert)),
        ],
      ),

      body: Padding(
        padding: EdgeInsets.all(15),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                height: 40,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        'B',
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: 21,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        'T',
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: 21,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        'A',
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: 21,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        '=',
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: 21,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        '=   ',
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: 21,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        '   =',
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: 21,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),
              TextFormField(
                controller: tittleControllar,
                maxLines: 2,
                minLines: 1,

                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                decoration: InputDecoration(
                  hintText: 'Tittle',
                  border: InputBorder.none,
                ),
              ),
              SizedBox(height: 10),
              TextFormField(
                controller: descriptionControllar,
                minLines: 50,
                maxLines: 50,
                decoration: InputDecoration(
                  hintText: 'Discribe about your note',
                  border: InputBorder.none,
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(8.0),
        child: CustomButton(
          deta: 'Save Changes',
          onTap: () {
            if (tittleControllar.text.isEmpty ||
                descriptionControllar.text.isEmpty) {
              Get.snackbar('Error', 'Tittle and description is required');
              //ppp
            } else {
              Controllar.addnotes(
                NotesModel(
                  tittle: tittleControllar.text,
                  Description: descriptionControllar.text,
                  createDate: DateTime.now()
                ),
              );
              Get.back();
            }
          },
        ),
      ),
    );
  }
}
