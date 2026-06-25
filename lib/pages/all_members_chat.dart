import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../Components/chat_bubble.dart';
import '../Components/my_textfield.dart';
import '../domain/repositories/chat_repository.dart';
import '../services/auth/auth_service.dart';
import '../states/chat_providers.dart';

class AllMembersChat extends ConsumerStatefulWidget {
  const AllMembersChat({super.key});
  @override
  ConsumerState<AllMembersChat> createState() => _AllMembersChatState();
}

class _AllMembersChatState extends ConsumerState<AllMembersChat> {
  final TextEditingController _messageController = TextEditingController();
  final AuthService _authService = AuthService();
  bool isAdmin = false;

  @override
  void initState() {
    super.initState();
    checkAdmin();
  }

  Future<void> checkAdmin() async {
    isAdmin = await _authService.isAdmin();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(communityChatProvider);
    final chatRepository = ref.read(chatRepositoryProvider);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          "COMMUNITY WALL",
          style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1.5, fontSize: 16),
        ),
        centerTitle: true,
        backgroundColor: Colors.pink[700],
        foregroundColor: Colors.white,
        elevation: 0,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
        ),
        actions: [
          IconButton(
            onPressed: () {
              _authService.signOut();
              Navigator.pop(context); // Закрываем экран чата при выходе
            },
            icon: const Icon(Icons.logout_rounded),
          )
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: state.when(
              loading: () => const Center(child: CircularProgressIndicator(color: Colors.pink)),
              error: (e, _) => Center(child: Text("Error: $e", style: const TextStyle(color: Colors.red))),
              data: (docs) {
                return ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
                  itemCount: docs.length,
                  itemBuilder: (context, index) {
                    return _buildItem(docs[index], chatRepository);
                  },
                );
              },
            ),
          ),
          _buildUserInput(chatRepository),
        ],
      ),
    );
  }

  Widget _buildItem(QueryDocumentSnapshot doc, ChatRepository chatRepository) {
    final data = doc.data() as Map<String, dynamic>;

    final senderID = data['senderID'];
    final isCurrentUser = senderID == _authService.getCurrentUser()?.uid;
    // Безопасное получение email (если его вдруг нет в базе)
    final senderEmail = data['senderEmail'] ?? 'Unknown User';

    return GestureDetector(
      onLongPress: () async {
        if (isAdmin || isCurrentUser) {
          // Красивое окно подтверждения удаления
          showDialog(
              context: context,
              builder: (context) => AlertDialog(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                title: Text("Delete Message", style: TextStyle(color: Colors.pink[700])),
                content: const Text("Are you sure you want to delete this message from the community wall?"),
                actions: [
                  TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text("Cancel", style: TextStyle(color: Colors.grey))
                  ),
                  TextButton(
                    onPressed: () async {
                      await chatRepository.deleteCommunityMessage(doc.id);
                      if (context.mounted) Navigator.pop(context);
                    },
                    child: const Text("Delete", style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
                  ),
                ],
              )
          );
        }
      },
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 5),
        child: Column(
          crossAxisAlignment: isCurrentUser ? CrossAxisAlignment.end : CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: Text(
                senderEmail,
                style: TextStyle(fontSize: 12, color: Colors.grey[500], fontWeight: FontWeight.w500),
              ),
            ),
            ChatBubble(
              message: data['message'],
              isCurrentUser: isCurrentUser,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildUserInput(ChatRepository chatRepository) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
          color: Colors.grey[50],
          border: Border(top: BorderSide(color: Colors.grey[200]!))
      ),
      child: Row(
        children: [
          Expanded(
            child: MyTextField(
              hintText: "Share with community...",
              obscuretext: false,
              controller: _messageController,
            ),
          ),
          const SizedBox(width: 10),
          GestureDetector(
            onTap: () async {
              if (_messageController.text.isNotEmpty) {
                await chatRepository.sendCommunityMessage(_messageController.text);
                _messageController.clear();
              }
            },
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: const BoxDecoration(color: Color(0xFFFF76D3), shape: BoxShape.circle),
              child: const Icon(Icons.send_rounded, color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}