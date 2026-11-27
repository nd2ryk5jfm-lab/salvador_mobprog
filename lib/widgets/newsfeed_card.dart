import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'custom_text.dart';
import 'post_action_button.dart';
class NewsFeedCard extends StatelessWidget {
 final String userName;
 final String postContent;
 final String date;
 final int numOfLikes;
 final bool hasImage;
 final String? imageUrl;
 const NewsFeedCard({
   super.key,
   required this.userName,
   required this.postContent,
   required this.date,
   this.numOfLikes = 0,
   this.hasImage = false,
   this.imageUrl,
 });
 Widget _buildImage() {
   const placeholder = SizedBox(
     height: 250,
     width: double.infinity,
     child: Placeholder(),
   );
   if (imageUrl == null) return placeholder;
   return Image.network(
     imageUrl!,
     width: double.infinity,
     fit: BoxFit.cover,
     errorBuilder: (context, error, stackTrace) => placeholder,
   );
 }
 @override
 Widget build(BuildContext context) {
   return Card(
     margin: EdgeInsets.all(ScreenUtil().setSp(10)),
     child: Padding(
       padding: EdgeInsets.all(ScreenUtil().setSp(10)),
       child: Column(
         crossAxisAlignment: CrossAxisAlignment.start,
         children: [
           Row(
             children: [
               CircleAvatar(
                 radius: ScreenUtil().setSp(18),
                 child: const Icon(Icons.person),
               ),
               SizedBox(width: ScreenUtil().setWidth(10)),
               Column(
                 crossAxisAlignment: CrossAxisAlignment.start,
                 children: [
                   CustomText(
                     text: userName,
                     fontSize: ScreenUtil().setSp(15),
                     color: Colors.black,
                     fontWeight: FontWeight.bold,
                   ),
                   Row(
                     children: [
                       CustomText(
                         text: date,
                         fontSize: ScreenUtil().setSp(12),
                         color: Colors.grey,
                       ),
                       SizedBox(width: ScreenUtil().setWidth(3)),
                       Icon(Icons.public,
                           color: Colors.grey,
                           size: ScreenUtil().setSp(15)),
                     ],
                   ),
                 ],
               ),
               const Spacer(),
               const Icon(Icons.more_horiz),
             ],
           ),
           SizedBox(height: ScreenUtil().setHeight(5)),
           CustomText(
             text: postContent,
             fontSize: ScreenUtil().setSp(12),
             color: Colors.black,
           ),
           SizedBox(height: ScreenUtil().setHeight(5)),
           if (hasImage) _buildImage(),
           Row(
             mainAxisAlignment: MainAxisAlignment.spaceBetween,
             children: [
               PostActionButton(
                 icon: Icons.thumb_up,
                 label: numOfLikes.toString(),
                 onPressed: () => debugPrint('Liked'),
               ),
               const PostActionButton(
                   icon: Icons.comment, label: 'Comment'),
               const PostActionButton(icon: Icons.redo, label: 'Share'),
             ],
           ),
           Row(
             children: [
               CircleAvatar(
                 radius: ScreenUtil().setSp(12),
                 child: const Icon(Icons.person, size: 14),
               ),
               SizedBox(width: ScreenUtil().setWidth(10)),
               Expanded(
                 child: Container(
                   padding: EdgeInsets.only(left: ScreenUtil().setSp(10)),
                   alignment: Alignment.centerLeft,
                   height: ScreenUtil().setHeight(25),
                   decoration: BoxDecoration(
                     color: Colors.grey[200],
                     borderRadius: BorderRadius.circular(
                         ScreenUtil().setSp(10)),
                   ),
                   child: CustomText(
                     text: 'Write a comment...',
                     fontSize: ScreenUtil().setSp(11),
                     color: Colors.grey,
                   ),
                 ),
               ),
             ],
           ),
           SizedBox(height: ScreenUtil().setHeight(10)),
           CustomText(
             text: 'View comments',
             fontSize: ScreenUtil().setSp(12),
             fontWeight: FontWeight.bold,
             color: Colors.black,
           ),
         ],
       ),
     ),
   );
 }
}