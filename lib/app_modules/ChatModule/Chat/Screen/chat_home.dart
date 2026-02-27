// // ignore_for_file: file_names, use_key_in_widget_constructors, prefer_const_constructors, avoid_unnecessary_containers, unused_local_variable, avoid_print

// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:flutter/material.dart';
// import 'package:intl/intl.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:takehair/Chat/Chat/Widget/ChatList.dart';
// import 'package:takehair/ChatTakeHair/Chat/Screen/ChatScreen.dart';
// import 'package:takehair/Utills/Constants/AppImages.dart';

// import '../Widget/ChatList.dart';

// class ChatHome extends StatefulWidget {
//   @override
//   _ChatHomeState createState() => _ChatHomeState();
// }

// class _ChatHomeState extends State<ChatHome> with TickerProviderStateMixin {
//   CollectionReference chatUsersStream =
//       FirebaseFirestore.instance.collection('ProfileChatRoom');

//   // FirebaseFirestore.instance.collection("ProfileChatRoom");
//   // FirebaseFirestore.instance.collection("ProfileChatRoom").doc('134').collection('UsersProfile');

//   @override
//   void initState() {
//     print('initState - ChatHome');
//     getUserID();
//     super.initState();
//   }

//   var uid = 0;

//   getUserID() async {
//     final prefs = await SharedPreferences.getInstance();
//     setState(() {
//       uid = prefs.getInt('userId')!;

//       print('UserId: $uid');
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     var size = MediaQuery.of(context).size;
//     return Scaffold(
//         // backgroundColor:Colors.red,
//         body: MediaQuery.removePadding(
//       context: context,
//       removeTop: true,
//       child: StreamBuilder(
//           stream: chatUsersStream
//               .doc('$uid')
//               .collection('UsersProfile')
//               // .where('participents', arrayContains: uid.toString())
//               // .where(
//               //   'receiver',isEqualTo:uid.toString()
//               // )
//               .snapshots(),
//           builder: (context, AsyncSnapshot snapshot) {
//             if (snapshot.connectionState == ConnectionState.waiting) {
//               return Center(
//                 child: CircularProgressIndicator(),
//               );
//             }
//             return snapshot.data.docs.length == 0
//                 ? Column(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       Image.asset(AppImages.placeHolder),
//                     ],
//                   )
//                 : ListView.builder(
//                     padding: EdgeInsets.zero,
//                     itemCount: snapshot.data.docs.length,
//                     shrinkWrap: true,
//                     physics: BouncingScrollPhysics(),
//                     itemBuilder: (context, index) {
//                       return InkWell(
//                         onTap: () {
//                           print('onTap - Sender ID' +
//                               snapshot.data.docs[index]['sender']);

//                           print('onTap - Receiver ID' +
//                               snapshot.data.docs[index]['receiver']);

//                           // return;

//                           Navigator.push(context,
//                               MaterialPageRoute(builder: (context) {
//                             return ChatScren(
//                               // currentid: "116",
//                               // currentid: snapshot.data.docs[index]['receiver'],
//                               currentid: uid.toString(),
//                               // receiverId: "114",
//                               receiverId: snapshot.data.docs[index]['receiver'],

//                               name: '$uid' !=
//                                       snapshot.data.docs[index]['sender']
//                                   ? snapshot.data.docs[index]['senderName']
//                                   : snapshot.data.docs[index]['receiverName'],
//                               image: '$uid' !=
//                                       snapshot.data.docs[index]['sender']
//                                   ? snapshot.data.docs[index]['senderImage']
//                                   : snapshot.data.docs[index]['receiverImage'],
//                               targetFcmToken: snapshot.data.docs[index]
//                                   ['targetToken'],
//                             );
//                           }));
//                         },
//                         child: ChatWidgetPage(
//                           lastMessage: snapshot.data.docs[index]['lastMessage']
//                               .toString(),
//                           image: '$uid' != snapshot.data.docs[index]['sender']
//                               ? snapshot.data.docs[index]['senderImage']
//                               : snapshot.data.docs[index]['receiverImage'],
//                           name: '$uid' != snapshot.data.docs[index]['sender']
//                               ? snapshot.data.docs[index]['senderName']
//                               : snapshot.data.docs[index]['receiverName'],
//                           time: DateFormat('hh:mm a').format(DateTime.parse(
//                               snapshot.data.docs[index]['messageTime'])),
//                           // time: snapshot.data.docs[index]['messageTime'],
//                         ),
//                       );
//                     },
//                   );
//           }),
//     ));
//   }

// // Widget _list() {
// //   return SizedBox(
// //     width: double.infinity,
// //     height: double.infinity,
// //     child: ListView.builder(
// //       padding: EdgeInsets.zero,
// //       itemCount: names.length,
// //       shrinkWrap: true,
// //       physics:BouncingScrollPhysics(),
// //       itemBuilder: (context, index) {
// //         return ChatWidgetPage(
// //           chat: chatList[index],
// //           image: Images.profileAvatar,
// //           name: names[index],
// //         );
// //       },
// //     ),
// //   );
// // }
// }

// List names = [
//   'Anas',
//   'Hamza',
//   'Ansam',
//   'Imtanan',
//   'Masoom Raza',
//   'Mohsin',
//   'Khalid',
// ];
