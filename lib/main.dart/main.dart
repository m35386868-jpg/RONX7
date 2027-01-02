import 'package:flutter/material.dart';

void main() => runApp(const RonxApp());

class RonxApp extends StatelessWidget {
  const RonxApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'RONX 7',
        theme: ThemeData.dark(useMaterial3: true).copyWith(
          scaffoldBackgroundColor: const Color(0xFF0B1020),
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF1677FF),
            brightness: Brightness.dark,
          ),
        ),
        home: const ChatPage(),
      );
}

class ChatPage extends StatefulWidget {
  const ChatPage({super.key});

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final controller = TextEditingController();
  final messages = <String>[];
  String language = 'العربية';

  void send() {
    final value = controller.text.trim();
    if (value.isEmpty) return;
    setState(() {
      messages.add(value);
      controller.clear();
    });
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
          title: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('RONX 7',
                  style: TextStyle(
                      fontWeight: FontWeight.bold, letterSpacing: 1.2)),
              Text('BEYOND INTELLIGENCE',
                  style: TextStyle(fontSize: 10, letterSpacing: 1.5)),
            ],
          ),
          actions: [
            DropdownButton<String>(
              value: language,
              underline: const SizedBox(),
              items: const [
                DropdownMenuItem(value: 'العربية', child: Text('AR')),
                DropdownMenuItem(value: 'English', child: Text('EN')),
                DropdownMenuItem(value: 'Français', child: Text('FR')),
              ],
              onChanged: (v) => setState(() => language = v!),
            ),
            const SizedBox(width: 12),
          ],
        ),
        body: Column(
          children: [
            const SizedBox(height: 28),
            const Icon(Icons.auto_awesome,
                size: 48, color: Color(0xFF398BFF)),
            const SizedBox(height: 12),
            const Text('مرحباً بك في RONX 7',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const Padding(
              padding: EdgeInsets.all(12),
              child: Text('مساعدك الذكي — اكتب رسالتك للبدء',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white70)),
            ),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: messages.length,
                itemBuilder: (context, i) => Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: const Color(0xFF174A88),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Text(messages[i]),
                  ),
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.fromLTRB(12, 10, 12, 18),
              decoration: const BoxDecoration(
                border: Border(top: BorderSide(color: Colors.white12)),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: controller,
                      minLines: 1,
                      maxLines: 4,
                      decoration: InputDecoration(
                        hintText: language == 'English'
                            ? 'Type a message...'
                            : language == 'Français'
                                ? 'Écrivez un message...'
                                : 'اكتب رسالتك هنا...',
                        filled: true,
                        fillColor: const Color(0xFF171F33),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(18),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton.filled(
                    onPressed: send,
                    icon: const Icon(Icons.send),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
}
