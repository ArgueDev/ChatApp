import 'package:flutter/material.dart';

class CustomInput extends StatelessWidget {
  
  final String hintText;
  final IconData icon;
  final TextEditingController textController;
  final TextInputType keyboardType;
  final bool isPassword;

  const CustomInput({
    super.key, 
    required this.hintText,
    required this.icon, 
    required this.textController, 
    this.keyboardType = .text, 
    this.isPassword = false
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: .only(top: 5, left: 5, bottom: 5, right: 20),
      margin: .only(bottom: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: .circular(30),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            offset: Offset(0, 5),
            blurRadius: 5,
          ),
        ],
      ),
      child: TextField(
        controller: textController,
        autocorrect: false,
        obscureText: isPassword,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          prefixIcon: Icon(icon),
          focusedBorder: .none,
          border: .none,
          hintText: hintText,
        ),
      ),
    );
  }
}
