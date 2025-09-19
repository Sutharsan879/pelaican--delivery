import 'package:flutter/material.dart';

import '../../utils/dimensions.dart';
import '../../utils/style.dart';


class ProfileButton extends StatelessWidget {
  final IconData icon;
  final String title;
  final bool? isButtonActive;
  final Function onTap;
  ProfileButton(
      {required this.icon,
      required this.title,
      required this.onTap,
      this.isButtonActive});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap as void Function()?,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: 0,
          vertical: isButtonActive != null
              ? Dimensions.PADDING_SIZE_EXTRA_SMALL
              : Dimensions.PADDING_SIZE_DEFAULT,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(5),
        ),
        child: Row(children: [
          Container(
            width: 45,
            height: 45,
            decoration: BoxDecoration(
                color: Theme.of(context).primaryColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(50)
            ),
            child: Icon(
              icon,
              size: 25,
              color: Theme.of(context).primaryColor,
            ),
          ),
          SizedBox(width: 18),
          Expanded(
              child: Text(
            title,
            style: robotoRegular.copyWith( fontSize: 15,
                fontWeight: FontWeight.w500),
          )),
          isButtonActive != null
              ? Switch(
                  value: isButtonActive!,
                  onChanged: (bool isActive) => onTap(),
                  activeColor: Theme.of(context).primaryColor,
                  activeTrackColor:
                      Theme.of(context).primaryColor.withOpacity(0.5),
                )
              : SizedBox(),
        ]),
      ),
    );
  }
}
