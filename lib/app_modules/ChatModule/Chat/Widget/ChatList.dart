// // ignore_for_file: file_names, must_be_immutable, prefer_typing_uninitialized_variables, prefer_const_constructors, prefer_const_constructors_in_immutables

// import 'package:flutter/material.dart';

// class ChatWidgetPage extends StatefulWidget {
//   ChatWidgetPage(
//       {Key? key,
//       this.time = "",
//       required this.lastMessage,
//       this.name,
//       this.image})
//       : super(key: key);
//   final name;
//   final image;
//   final String time;
//   final String lastMessage;

//   @override
//   _ChatWidgetPageState createState() => _ChatWidgetPageState();
// }

// class _ChatWidgetPageState extends State<ChatWidgetPage> {
//   @override
//   Widget build(BuildContext context) {
//     var size = MediaQuery.of(context).size;
//     return ListTile(
//       leading: ProfileImage(
//         profileImage: '${widget.image}',
//         radius: .09,
//       ),

//       // CircleAvatar(
//       //   backgroundColor: AppColors.blue,
//       //   backgroundImage: NetworkImage(widget.image),
//       //   //  child: Image.network(widget.image),
//       //   // backgroundImage: AssetImage(widget.image),
//       //   maxRadius: size.height * 0.03,
//       // ),
//       title:
//           AppText(title: widget.name, size: Dimensions.FONT_SIZE_EXTRA_LARGE),
//       subtitle: AppText(
//           title: widget.lastMessage,
//           maxLines: 1,
//           overflow: TextOverflow.ellipsis,
//           color: Colors.grey.shade500,
//           // fontFamily: Weights.regular,
//           size: Dimensions.FONT_SIZE_DEFAULT),
//       trailing: Column(
//         children: [
//           AppText(
//               title: widget.time,
//               color: Colors.black,
//               size: Dimensions.FONT_SIZE_SMALL),
//         ],
//       ),
//     );
//   }
// }

// class SearchUserWidget extends StatefulWidget {
//   SearchUserWidget(
//       {Key? key,
//       // required this.followers,
//       required this.userName,
//       this.name,
//       this.image})
//       : super(key: key);
//   final name;
//   final image;
//   final String userName;
//   //final String followers;

//   @override
//   State<SearchUserWidget> createState() => _SearchUserWidgetState();
// }

// class _SearchUserWidgetState extends State<SearchUserWidget> {
//   @override
//   Widget build(BuildContext context) {
//     var size = MediaQuery.of(context).size;
//     return ListTile(
//       leading: ProfileImage(
//         profileImage: '${widget.image}',
//         radius: .09,
//       ),

//       // CircleAvatar(
//       //   backgroundColor: AppColors.blue,
//       //   backgroundImage: NetworkImage(widget.image),
//       //   //  child: Image.network(widget.image),
//       //   // backgroundImage: AssetImage(widget.image),
//       //   maxRadius: size.height * 0.03,
//       // ),
//       title:
//           AppText(title: widget.name, size: Dimensions.FONT_SIZE_EXTRA_LARGE),
//       subtitle: AppText(
//           title: widget.userName,
//           color: Colors.grey.shade500,
//           // fontFamily: Weights.regular,
//           size: Dimensions.FONT_SIZE_DEFAULT),
//       //trailing: RatingCircle(),

//       ///TODO:Add Rating
//       // trailing: Column(
//       //   children: [
//       //     AppText(
//       //         title: widget.followers,
//       //         color: Colors.black,
//       //         size: Dimensions.FONT_SIZE_SMALL),
//       //   ],
//       // ),
//     );
//   }
// }
