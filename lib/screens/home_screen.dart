import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';


import 'login_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 6, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          "facebook",
          style: TextStyle(
            color: Color(0xFF1877F2),
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          _circleButton(Icons.search, () {}),

          // ✅ LOGOUT BUTTON (FIXED)
          _circleButton(Icons.logout, () async {
            await GoogleSignIn().signOut();
            await FirebaseAuth.instance.signOut();

            if (context.mounted) {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(  
                  builder: (_) => const LoginScreen(),
                ),
              );
            }
          }),
        ],
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: const Color(0xFF1877F2),
          labelColor: const Color(0xFF1877F2),
          unselectedLabelColor: Colors.grey,
          tabs: const [
            Tab(icon: Icon(Icons.home, size: 28)),
            Tab(icon: Icon(Icons.people_outline, size: 28)),
            Tab(icon: Icon(Icons.ondemand_video, size: 28)),
            Tab(icon: Icon(Icons.storefront, size: 28)),
            Tab(icon: Icon(Icons.notifications_none, size: 28)),
            Tab(icon: Icon(Icons.menu, size: 28)),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildHomeFeed(user),
          const Center(child: Text("Friends List")),
          const Center(child: Text("Videos")),
          const Center(child: Text("Marketplace")),
          const Center(child: Text("Notifications")),
          const Center(child: Text("Settings Menu")),
        ],
      ),
    );
  }


  Widget _circleButton(IconData icon, VoidCallback onPressed) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 5, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        shape: BoxShape.circle,
      ),
      child: IconButton(
        icon: Icon(icon, color: Colors.black, size: 20),
        onPressed: onPressed,
      ),
    );
  }


  Widget _buildHomeFeed(User? user) {
    return ListView(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          color: Colors.white,
          child: Row(
            children: [
              CircleAvatar(
                backgroundImage: NetworkImage(
                  user?.photoURL ?? "https://via.placeholder.com/150",
                ),
              ),
              const SizedBox(width: 15),
              const Text(
                "What's on your mind?",
                style: TextStyle(fontSize: 16, color: Colors.black54),
              ),
            ],
          ),
        ),
        const Divider(thickness: 6, color: Color(0xFFE0E0E0)),

        _postCard(
          "AbdulHakim",
          "https://i.pravatar.cc/150?img=1",
          "Building a Facebook clone is the best way to learn Flutter!",
          mediaUrl: "https://picsum.photos/500/300",
        ),

        _postCard(
          "Abebe Kebede",
          "https://i.pravatar.cc/150?img=11",
          "Great job with the multi-file structure!",
          mediaUrl: "video",
          isVideo: true,
        ),

        _postCard(
          user?.displayName ?? user?.email ?? "New User",
          user?.photoURL ?? "https://via.placeholder.com/150",
          "I am officially logged in to my own app! ✅",
          mediaUrl: "https://picsum.photos/500/350",
        ),
      ],
    );
  }


  Widget _postCard(
    String name,
    String avatar,
    String text, {
    String? mediaUrl,
    bool isVideo = false,
  }) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 5),
      elevation: 0,
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ListTile(
            leading: CircleAvatar(backgroundImage: NetworkImage(avatar)),
            title: Text(name,
                style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: const Text("Just now • 🌍"),
            trailing: const Icon(Icons.more_horiz),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
            child: Text(text, style: const TextStyle(fontSize: 15)),
          ),

          if (mediaUrl != null)
            Container(
              height: 220,
              width: double.infinity,
              margin: const EdgeInsets.symmetric(vertical: 8),
              color: Colors.black12,
              child: isVideo
                  ? const Center(
                      child: Icon(
                        Icons.play_circle_fill,
                        size: 70,
                        color: Colors.black54,
                      ),
                    )
                  : Image.network(
                      mediaUrl,
                      fit: BoxFit.cover,
                    ),
            ),

          const Divider(),

          Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _actionButton(Icons.thumb_up_alt_outlined, "Like"),
                _actionButton(Icons.mode_comment_outlined, "Comment"),
                _actionButton(Icons.share_outlined, "Share"),
              ],
            ),
          ),
          const Divider(thickness: 4, color: Color(0xFFF0F0F0)),
        ],
      ),
    );
  }

 
  Widget _actionButton(IconData icon, String label) {
    return Row(
      children: [
        Icon(icon, size: 20, color: Colors.grey[700]),
        const SizedBox(width: 5),
        Text(
          label,
          style: TextStyle(
            color: Colors.grey[700],
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
