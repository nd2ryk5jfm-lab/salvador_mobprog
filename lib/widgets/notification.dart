import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'custom_text.dart';

class Notification extends StatelessWidget {
  final String name, post, description;
  const Notification({
    super.key,
    required this.name,
    required this.post,
    required this.description,
  });
  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const CircleAvatar(child: Icon(Icons.person)),
      title: CustomText(
        text: name,
        fontSize: ScreenUtil().setSp(14),
        color: Colors.black,
        fontWeight: FontWeight.bold,
      ),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomText(
            text: 'Posted: $post',
            fontSize: ScreenUtil().setSp(11),
            color: Colors.grey,
          ),
          CustomText(
            text: description,
            fontSize: ScreenUtil().setSp(11),
            color: Colors.black54,
            fontStyle: FontStyle.italic,
          ),
        ],
      ),
      trailing: const Icon(Icons.more_horiz),
    );
  }
}
