import 'package:class26/utils/colors.dart';
import 'package:flutter/material.dart';

class CustomSingleNote extends StatelessWidget {
  const CustomSingleNote({
    super.key,
    required this.tittle,
    required this.decription,
    required this.time,
    required this.index,
  });

  final String tittle;
  final String decription;
  final String time;
  final int index;

  @override
  Widget build(BuildContext context) {
    return InkWell(onTap: (){
    },
      child: Container(
        margin: EdgeInsets.only(bottom: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          color: Colors.white,
          border: Border.all(color: Colors.black.withOpacity(.2)),
        ),
        child: ListTile(
          horizontalTitleGap: 0,
          leading: Container(
            height: 13,
            width: 13,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Appcolor.backgroundcolor,
            ),
          ),
          title: Text(
            tittle,
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                decription,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(color: Colors.black.withOpacity(.5)),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    time,
                    style: TextStyle(
                      color: Colors.black.withOpacity(.4),
                      fontSize: 11,
                    ),
                  ),
                  Icon(Icons.delete),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
