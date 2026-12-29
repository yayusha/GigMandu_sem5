import 'package:material_ui/material_ui.dart';

import '../../theme/app_color.dart';

class ChatPage extends StatelessWidget {
  const ChatPage({super.key});

  // Sample messages for the design. Newest is last.
  static const _messages = <({String text, String time, bool isMe})>[
    (
      text: 'Hi there! Welcome to North & Co. How can we help you today?',
      time: '10:24 AM',
      isMe: false,
    ),
    (
      text: 'Hi! Can I get an update on my order?',
      time: '10:25 AM',
      isMe: true,
    ),
    (
      text: 'Of course. Could you share your order number?',
      time: '10:25 AM',
      isMe: false,
    ),
    (text: 'It’s #NC10428', time: '10:26 AM', isMe: true),
    (
      text: 'Thanks! Your order is on its way and should arrive tomorrow.',
      time: '10:26 AM',
      isMe: false,
    ),
  ];

  Widget _message(
    BuildContext context,
    ({String text, String time, bool isMe}) message,
  ) {
    const round = Radius.circular(18);
    const sharp = Radius.circular(4);
    return Align(
      alignment: message.isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Column(
        crossAxisAlignment: message.isMe
            ? CrossAxisAlignment.end
            : CrossAxisAlignment.start,
        children: [
          Container(
            constraints: BoxConstraints(
              maxWidth: MediaQuery.sizeOf(context).width * 0.72,
            ),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(
              color: message.isMe ? AppColor.chatDark : AppColor.chatBubble,
              borderRadius: BorderRadius.only(
                topLeft: round,
                topRight: round,
                bottomLeft: message.isMe ? round : sharp,
                bottomRight: message.isMe ? sharp : round,
              ),
            ),
            child: Text(
              message.text,
              style: TextStyle(
                fontSize: 14,
                height: 1.4,
                color: message.isMe ? Colors.white : AppColor.chatDark,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 6, bottom: 14),
            child: Text(
              message.time,
              style: const TextStyle(fontSize: 11, color: AppColor.hint),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const noBorder = InputBorder.none;
    return Scaffold(
      backgroundColor: AppColor.background,
      appBar: AppBar(
        backgroundColor: AppColor.background,
        foregroundColor: AppColor.chatDark,
        surfaceTintColor: Colors.transparent,
        centerTitle: false,
        titleSpacing: 0,
        leading: IconButton(
          onPressed: () => Navigator.maybePop(context),
          icon: const Icon(Icons.chevron_left),
        ),
        title: const Text(
          'North & Co.',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.call)),
          IconButton(onPressed: () {}, icon: const Icon(Icons.videocam)),
          IconButton(onPressed: () {}, icon: const Icon(Icons.more_vert)),
        ],
      ),
      body: Column(
        children: [
          // Messages, reversed so the newest stays in view
          Expanded(
            child: ListView(
              reverse: true,
              padding: const EdgeInsets.fromLTRB(28, 24, 28, 8),
              children: [
                ..._messages.reversed.map((m) => _message(context, m)),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 14),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 11,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: AppColor.chatBubble,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      'Today',
                      style: TextStyle(fontSize: 12, color: AppColor.hint),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Quick replies
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: Row(
              spacing: 8,
              children: [
                for (final reply in [
                  'Track order',
                  'Delivery help',
                  'Thank you!',
                ])
                  OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColor.chatDark,
                      minimumSize: const Size(0, 40),
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      side: const BorderSide(color: AppColor.disabledBorder),
                      shape: const StadiumBorder(),
                    ),
                    child: Text(reply, style: const TextStyle(fontSize: 13)),
                  ),
              ],
            ),
          ),

          // Message box
          Padding(
            padding: const EdgeInsets.fromLTRB(28, 12, 20, 16),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    readOnly: true,
                    style: const TextStyle(fontSize: 14),
                    decoration: InputDecoration(
                      hintText: 'Write a message...',
                      hintStyle: const TextStyle(
                        fontSize: 14,
                        color: AppColor.hint,
                      ),
                      filled: true,
                      fillColor: AppColor.chatBubble,
                      contentPadding: const EdgeInsets.symmetric(vertical: 14),
                      prefixIcon: IconButton(
                        onPressed: () {},
                        icon: const Icon(Icons.add, color: AppColor.chatDark),
                      ),
                      border: noBorder,
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                        borderSide: BorderSide.none,
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                IconButton.filled(
                  onPressed: () {},
                  style: IconButton.styleFrom(
                    backgroundColor: AppColor.chatDark,
                    foregroundColor: Colors.white,
                    fixedSize: const Size(48, 48),
                  ),
                  icon: const Icon(Icons.arrow_upward),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
