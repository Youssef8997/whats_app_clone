import 'package:flutter/material.dart';
import 'package:whats_app_clone/core/helper/extensions/context_extensions.dart';

class ChatMessageCard extends StatelessWidget {
  final String message;
  final String time;
  final bool isSentByMe;

  const ChatMessageCard({
    super.key,
    required this.message,
    required this.time,
    required this.isSentByMe,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: isSentByMe ? Alignment.centerRight : Alignment.centerLeft,
      child: CustomPaint(
        painter: ChatBubblePainter(context,isSentByMe: isSentByMe),
        child: Container(
          margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
          padding: const EdgeInsets.fromLTRB(14, 10, 14, 10),
          constraints: BoxConstraints(
            maxWidth: MediaQuery.of(context).size.width * 0.7,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                message,
                style:  TextStyle(fontSize: 15, color: isSentByMe?context.black:context.baseColor),
              ),
              const SizedBox(height: 4),
              Text(
                time,
                style: TextStyle(fontSize: 11, color: Colors.grey[600]),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ChatBubblePainter extends CustomPainter {
  final bool isSentByMe;
  final BuildContext context;

  ChatBubblePainter(this.context, {required this.isSentByMe});

  @override
  void paint(Canvas canvas, Size size,) {
    final paint = Paint()
      ..color = isSentByMe ? const Color(0xffdcf8c6) : context.inverterColor;

    const r = 12.0; // نصف قطر الكورنر
    final path = Path();

    if (isSentByMe) {
      // ====== رساله على اليمين ======
      path.moveTo(r, 0);
      path.lineTo(size.width - r - 6, 0);
      path.quadraticBezierTo(size.width - 6, 0, size.width - 6, r);
      path.lineTo(size.width - 6, size.height - r);
      path.quadraticBezierTo(size.width - 6, size.height, size.width - r - 6, size.height);
      path.lineTo(r, size.height);
      path.quadraticBezierTo(0, size.height, 0, size.height - r);
      path.lineTo(0, r);
      path.quadraticBezierTo(0, 0, r, 0);

      // البوز
      path.moveTo(size.width - 6, 20);
      path.lineTo(size.width + 6, 10);
      path.lineTo(size.width - 6, 0);
    } else {
      // ====== رساله على الشمال ======
      path.moveTo(r + 6, 0);
      path.lineTo(size.width - r, 0);
      path.quadraticBezierTo(size.width, 0, size.width, r);
      path.lineTo(size.width, size.height - r);
      path.quadraticBezierTo(size.width, size.height, size.width - r, size.height);
      path.lineTo(r + 6, size.height);
      path.quadraticBezierTo(6, size.height, 6, size.height - r);
      path.lineTo(6, r);
      path.quadraticBezierTo(6, 0, r + 6, 0);

      // البوز
      path.moveTo(6, 20);
      path.lineTo(-6, 10);
      path.lineTo(6, 0);
    }

    path.close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => true;
}
