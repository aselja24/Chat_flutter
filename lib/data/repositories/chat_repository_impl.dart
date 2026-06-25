import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/repositories/chat_repository.dart';
import '../sources/chat_remote_data_source.dart';

class ChatRepositoryImpl implements ChatRepository {
  final ChatRemoteDataSource remote;
  ChatRepositoryImpl(this.remote);


  @override
  Stream<QuerySnapshot> getMessages(String receiverId, String senderId) {
    return remote.getMessages(receiverId, senderId);
  }


  @override
  Future<void> sendMessage(String receiverId, String message) {
    return remote.sendMessage(receiverId, message);
  }


  @override
  Stream<QuerySnapshot> getCommunityMessages() {
    return remote.getCommunityMessages();
  }

  @override
  Future<void> sendCommunityMessage(String message) {
    return remote.sendCommunityMessage(message);
  }

  @override
  Future<void> deleteCommunityMessage(String messageId) {
    return remote.deleteCommunityMessage(messageId);
  }

  @override
  Future<void> deleteMessage(String messageId, String receiverId) {
    return remote.deleteMessage(messageId, receiverId);
  }
}

