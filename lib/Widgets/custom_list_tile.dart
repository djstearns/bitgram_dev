import 'package:bitgram/Configs/colors.dart';
import 'package:bitgram/Configs/layout.dart';
import 'package:flutter/material.dart';

class CustomListTile extends StatelessWidget {
  final String title, subtitle;
  final Function onTap;
  const CustomListTile({Key key, this.title, this.subtitle, this.onTap})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ListTile(
          onTap: onTap,
          // leading: CircleAvatar(
          //   backgroundColor: primaryColor,
          //   child: Icon(
          //     Icons.person,
          //     color: Colors.white,
          //   ),
          // ),
          subtitle: Text(subtitle),
          title: Text(
            title,
            style: highTextStyle.copyWith(color: Colors.black),
          ),
          trailing: IconButton(
            onPressed: onTap,
            icon: Icon(Icons.message),
            color: primaryColor,
          ),
        ),
        Divider(
          color: Colors.grey,
        )
      ],
    );
  }
}
