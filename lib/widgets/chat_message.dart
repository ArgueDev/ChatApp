import 'package:flutter/material.dart';

class ChatMessage extends StatelessWidget {
  final String texto;
  final String uid;
  final AnimationController animationController;

  const ChatMessage({
    super.key, 
    required this.texto, 
    required this.uid, 
    required this.animationController
  });

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: animationController,
      child: SizeTransition(
        sizeFactor: CurvedAnimation(
          parent: animationController, 
          curve: Curves.easeOut
        ),
        child: Container(
          child: uid == '123' ? _myMessage() : _notMyMessage()
        ),
      )
    );
  }

  Widget _myMessage() {
    return Align(
      alignment: .centerRight,
      child: Container(
        padding: .all(8),
        margin: .only(bottom: 5, left: 50, right: 5),
        decoration: BoxDecoration(
          color: Color(0xff4D9EF6),
          borderRadius: .circular(20),
        ),
        child: Text(texto, style: TextStyle(color: Colors.white)),
      ),
    );
  }

  Widget _notMyMessage() {
    return Align(
      alignment: .centerLeft,
      child: Container(
        padding: .all(8),
        margin: .only(bottom: 5, left: 5, right: 50),
        decoration: BoxDecoration(
          color: Color(0xffE4E5E8),
          borderRadius: .circular(20),
        ),
        child: Text(texto),
      ),
    );
  }
}
