

import 'package:cloud_firestore/cloud_firestore.dart';

abstract class ChatRepository {
  Stream<QuerySnapshot> getCommunityMessages();

  //от себя
  Stream<QuerySnapshot> getMessages(String receiverId, String senderId);

  Future<void> sendCommunityMessage(String message);

  Future<void> deleteMessage(String messageId, String receiverId);

  Future<void> deleteCommunityMessage(String messageId);

  //от себя
  Future<void> sendMessage(String receiverId, String message);


}

// abstract class ChatRepository {
//   Stream<QuerySnapshot> getMessages(String userId, String otherUserId);
//
//   Stream<QuerySnapshot> getCommunityMessages();
//
//   Future<void> sendMessage(String receiverId, String message);
//
//   Future<void> sendCommunityMessage(String message);
//
//   Future<void> deleteMessage(String messageId);
//
//   Future<void> deleteCommunityMessage(String messageId);
// }