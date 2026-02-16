import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;

  const CustomButton({
    super.key, 
    required this.onPressed, 
    required this.text
  });

  @override
  Widget build(BuildContext context) {
    
    final ButtonStyle style = ElevatedButton.styleFrom(
      elevation: 2,
      backgroundColor: Colors.blue,
    );

    return ElevatedButton(
      style: style,
      onPressed: onPressed,
      child: SizedBox(
        width: .infinity,
        height: 55,
        child: Center(
          child: Text(
            text,
            style: TextStyle(color: Colors.white, fontSize: 18),
          ),
        ),
      ),
    );
  }
}
