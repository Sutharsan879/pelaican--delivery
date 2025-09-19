import 'package:flutter/material.dart';

import '../../../../utils/dimensions.dart';

class ProfileWidget extends StatelessWidget {
  final IconData? icon;
  final String? title;
  final Function()? onTap;
  final bool? isDivider;
  const ProfileWidget(
      {super.key, required this.icon, required this.title, required this.onTap, this.isDivider=false});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 5,horizontal: 5),
        child: Container(
          color: Colors.transparent,
          child: Column(
            children: [
              Row(
                children: [
                  Container(
                      width: 45,
                      height: 45,
                      margin: EdgeInsets.only(left: width*0.01),
                      decoration: BoxDecoration(
                          color: Theme.of(context).primaryColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(50)
                      ),
                      child: Icon(icon, size: 20, color: Theme.of(context).primaryColor)),
                  const SizedBox(width: 20),
                  Text(title!,
                      style:TextStyle(
                          fontSize: 15,
                        fontWeight: FontWeight.w500
                        )),
                ],
              ),
              isDivider!?SizedBox():Divider(color: Colors.grey.shade100,height: 10,)
            ],
          ),
        ),
      ),
    );
  }
}
