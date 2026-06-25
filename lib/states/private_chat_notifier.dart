import 'package:chat_asel_ain1/domain/repositories/chat_repository.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

class PrivateChatNotifier
    extends StateNotifier<AsyncValue<List<QueryDocumentSnapshot>>> {
  final ChatRepository repo;
  final String receiverId;
  final String senderId;

  PrivateChatNotifier(this.repo,
      this.receiverId,
      this.senderId)
      : super(const AsyncLoading()) {
    listen();
  }

  void listen() {
    repo.getMessages(receiverId, senderId).listen((snapshot){
      state = AsyncData(snapshot.docs);
    });
  }
}