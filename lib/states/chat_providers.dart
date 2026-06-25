import 'package:chat_asel_ain1/data/repositories/chat_repository_impl.dart';
import 'package:chat_asel_ain1/data/sources/chat_remote_data_source.dart';
import 'package:chat_asel_ain1/states/all_members_state_notifier.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import '../domain/repositories/chat_repository.dart';

final chatRepositoryProvider = Provider<ChatRepository>((ref) {
  return ChatRepositoryImpl(ChatRemoteDataSource());
});

final communityChatProvider = StreamProvider.autoDispose<List<QueryDocumentSnapshot>>((ref) {
  final chatRepository = ref.watch(chatRepositoryProvider);
  return chatRepository.getCommunityMessages().map((snapshot) => snapshot.docs);
});

//
// final provateChatProvider = StateNotifierProvider.family<PrivateChatNotifier,
//     AsyncValue<List<QueryDocumentSnapshot>>, String>((ref, receiverId) {
//       final repo = ref.watch(chatRepositoryProvider);
//       final senderId = FirebaseAuth.instance.currentUser!.uid;
//
//       return PrivateChatNotifier(repo, receiverId, senderId);
// });