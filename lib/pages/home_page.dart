// // home_page.dart
// // import 'package:flutter/material.dart';
// // import '../Components/my_drawer.dart';
// // import '../Components/user_tile.dart';
// // import '../services/auth/auth_service.dart';
// // import '../services/chat/chat_service.dart';
// // import 'chat_page.dart';
// //
// // class HomePage extends StatefulWidget {
// //   const HomePage({super.key});
// //   @override
// //   State<HomePage> createState() => _HomePageState();
// // }
// //
// // class _HomePageState extends State<HomePage> {
// //   final ChatService _chatService = ChatService();
// //   final AuthService _authService = AuthService();
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       backgroundColor: const Color(0xFFF3E5F5),
// //       appBar: AppBar(
// //         title: const Text("MESSAGES", style: TextStyle(letterSpacing: 2, fontWeight: FontWeight.bold)),
// //         centerTitle: true,
// //         backgroundColor: Colors.white,
// //         elevation: 0,
// //         foregroundColor: Colors.deepPurple[900],
// //         shape: const RoundedRectangleBorder(
// //             borderRadius: BorderRadius.vertical(bottom: Radius.circular(20))
// //         ),
// //       ),
// //       drawer: const MyDrawer(),
// //       body: _buildUserList(),
// //     );
// //   }
// //
// //   Widget _buildUserList() {
// //     return StreamBuilder(
// //       stream: _chatService.getUsersStream(),
// //       builder: (context, snapshot) {
// //         if (snapshot.hasError) return const Center(child: Text("Error loading users"));
// //         if (snapshot.connectionState == ConnectionState.waiting) {
// //           return const Center(child: CircularProgressIndicator(color: Colors.deepPurple));
// //         }
// //         return ListView.separated(
// //           padding: const EdgeInsets.symmetric(vertical: 20),
// //           itemCount: snapshot.data!.length,
// //           separatorBuilder: (context, index) => const SizedBox(height: 5),
// //           itemBuilder: (context, index) {
// //             final userData = snapshot.data![index];
// //             return _buildUserListItem(userData, context);
// //           },
// //         );
// //       },
// //     );
// //   }
// //
// //   Widget _buildUserListItem(Map<String, dynamic> userData, BuildContext context) {
// //     if (userData["email"] != _authService.getCurrentUser()!.email) {
// //       return UserTile(
// //         text: userData["email"],
// //         onTap: () {
// //           Navigator.push(
// //             context,
// //             MaterialPageRoute(
// //               builder: (context) => ChatPage(receiverEmail: userData["email"], receiverID: userData["uid"]),
// //             ),
// //           );
// //         },
// //       );
// //     }
// //     return const SizedBox();
// //   }
// // }

// home_page.dart
import 'package:flutter/material.dart';
import '../Components/my_drawer.dart';
import '../Components/user_title.dart';
import '../services/auth/auth_service.dart';
import '../services/chat/chat_service.dart';
import 'chat_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final ChatService _chatService = ChatService();
  final AuthService _authService = AuthService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3E5F5),
      appBar: AppBar(
        title: const Text("MESSAGES", style: TextStyle(letterSpacing: 2, fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: Colors.pink[900],
        shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(20))
        ),
      ),
      drawer: const MyDrawer(),
      body: _buildUserList(),
    );
  }

  Widget _buildUserList() {
    return StreamBuilder(
      stream: _chatService.getUsersStream(),
      builder: (context, snapshot) {
        if (snapshot.hasError) return const Center(child: Text("Error loading users"));
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator(color: Colors.pink[300]));
        }
        return ListView.separated(
          padding: const EdgeInsets.symmetric(vertical: 20),
          itemCount: snapshot.data!.length,
          separatorBuilder: (context, index) => const SizedBox(height: 5),
          itemBuilder: (context, index) {
            final userData = snapshot.data![index];
            return _buildUserListItem(userData, context);
          },
        );
      },
    );
  }

  Widget _buildUserListItem(Map<String, dynamic> userData, BuildContext context) {
    if (userData["email"] != _authService.getCurrentUser()!.email) {
      return UserTile(
        text: userData["email"],
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ChatPage(receiverEmail: userData["email"], receiverID: userData["uid"]),
            ),
          );
        },
      );
    }
    return const SizedBox();
  }
}