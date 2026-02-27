// class MessageModel {
//   String? sender;
//   String? message;
//   String? messageTime;
//   String? messageType;
//   String? status;

//   MessageModel({
//     this.sender,
//     this.message,
//     this.messageTime,
//     this.messageType,
//   });

//   MessageModel.fromMap(Map<String, dynamic> map) {
//     sender = map["sender"];
//     message = map["sender"];
//     messageTime = map["message"];
//     messageType = map["messageType"];
//     status = map["status"];
//   }

//   MessageModel.fromSnapShot(data) {
//     sender = data.data()["sender"];
//     message = data.data()["message"];
//     messageTime = data.data()["messageTime"];
//     messageType = data.data()["messageType"];
//     status = data.data()["status"];
//   }

//   Map<String, dynamic> toMap() {
//     return {
//       'sender': sender,
//       'message': message,
//       'messageTime': messageTime,
//       'messageType': messageType,
//       'status': status,
//     };
//   }
// }
class MessageModel {
  String? senderId;
  String? receiverId;
  bool? isImage;
  String? imageName;
  String? message;
  String? dateAndTime;

  MessageModel({
    this.senderId,
    this.receiverId,
    this.isImage,
    this.imageName,
    this.message,
    this.dateAndTime,
  });

  // Constructor to create a ChatMessage from a map
  MessageModel.fromMap(Map<String, dynamic> map) {
    senderId = map["sender_id"];
    receiverId = map["receiver_id"];
    isImage = map["is_image"];
    imageName = map["image_name"];
    message = map["message"];
    dateAndTime = map["dateandtime"];
  }

  // Method to convert a ChatMessage to a map
  Map<String, dynamic> toMap() {
    return {
      'sender_id': senderId,
      'receiver_id': receiverId,
      'is_image': isImage,
      'image_name': imageName,
      'message': message,
      'dateandtime': dateAndTime,
    };
  }
}
