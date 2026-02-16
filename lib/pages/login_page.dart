import 'package:flutter/material.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffF2F2F2),
      body: SafeArea(
        child: Column(
          mainAxisAlignment: .spaceBetween,
          children: [
            _Logo(),
            _Form(),
            _Labels(),
            Text('Terminos y Condiciones de uso', style: TextStyle(fontWeight: FontWeight.w200),)
          ],
        ),
      )
    );
  }
}

class _Logo extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 180,
        margin: .only(top: 50),
        child: Column(
          children: [
            Image(image: AssetImage('assets/chat-logo.png')),
            SizedBox(height: 20),
            Text('Chatssenger', style: TextStyle(fontSize: 30),)
          ],
        ),
      ),
    );
  }
}

class _Form extends StatefulWidget {
  

  @override
  State<_Form> createState() => __FormState();
}

class __FormState extends State<_Form> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(),
        TextField(),
        ElevatedButton(onPressed: () {}, child: Text(''))
      ],
    );
  }
}

class _Labels extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text('¿No tienes cuenta?', style: TextStyle(color: Colors.black54, fontSize: 15, fontWeight: FontWeight.w300)),
        SizedBox(height: 10),
        Text('Crea una ahora!', style: TextStyle(color: Colors.blue[600], fontSize: 18, fontWeight: FontWeight.bold),)
      ],
    );
  }
}