import 'package:chat_asel_ain1/data/repositories/chat_repository_impl.dart';
import 'package:chat_asel_ain1/data/sources/chat_remote_data_source.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../provider.dart';
import 'domain/repositories/chat_repository.dart';

final chatRepositoryProvider = Provider<ChatRepository>((ref) {
  return ChatRepositoryImpl(ChatRemoteDataSource());
});