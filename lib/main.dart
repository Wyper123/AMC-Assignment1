import 'package:flutter/material.dart';

void main() => runApp(
      const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Home(),
      ),
    );

class Home extends StatelessWidget {
  const Home({super.key});

  void _openChat(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.of(ctx).viewInsets.bottom),
        child: Container(
          height: 340,
          padding: const EdgeInsets.all(16),
          decoration: const BoxDecoration(
            color: Color(0xFFFFF3E0),
            borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
          ),
          child: Column(
            children: [
              Row(
                children: [
                  const Text(
                    'Chat',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  const Spacer(),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.pop(ctx),
                  ),
                ],
              ),
              const Expanded(
                child: Center(child: Text('Say something...')),
              ),
              TextField(
                decoration: InputDecoration(
                  hintText: 'Type here',
                  filled: true,
                  fillColor: Colors.white,
                  suffixIcon: const Icon(Icons.send),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My App'),
        leading: PopupMenuButton<String>(
          icon: const Icon(Icons.menu),
          itemBuilder: (context) => const [
            PopupMenuItem(value: 'home', child: Text('Home')),
            PopupMenuItem(value: 'settings', child: Text('Settings')),
            PopupMenuItem(value: 'logout', child: Text('Log out')),
          ],
        ),
      ),
      body: const Center(child: Text('Tap the chat icon')),
      floatingActionButton: GestureDetector(
        onTap: () => _openChat(context),
        child: Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            color: Colors.deepOrange,
            borderRadius: BorderRadius.circular(18),
          ),
          child: const Icon(Icons.chat, color: Colors.white, size: 30),
        ),
      ),
    );
  }
}
