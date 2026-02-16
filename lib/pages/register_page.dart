import 'package:flutter/material.dart';

import '../widgets/widgets.dart';

class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffF2F2F2),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: BouncingScrollPhysics(),
          child: SizedBox(
            height: MediaQuery.of(context).size.height * .9,
            child: Column(
              mainAxisAlignment: .spaceBetween,
              children: [
                Logo(titulo: 'Registrate'),
                _Form(),
                Labels(
                  text: '¿Ya tienes cuenta?',
                  textRuta: 'Inicia Sesion',
                  ruta: 'login'
                ),
                Text(
                  'Terminos y Condiciones de uso',
                  style: TextStyle(fontWeight: FontWeight.w200),
                ),
              ],
            ),
          ),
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
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final nameController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: .only(top: 40),
      padding: .symmetric(horizontal: 50),
      child: Column(
        children: [
          CustomInput(
            hintText: 'Nombre',
            icon: Icons.perm_identity_outlined,
            textController: nameController,
          ),
          CustomInput(
            hintText: 'Email',
            icon: Icons.email_rounded,
            keyboardType: .emailAddress,
            textController: emailController,
          ),
          CustomInput(
            hintText: 'Password',
            icon: Icons.lock_outlined,
            textController: passwordController,
            isPassword: true,
          ),
          CustomButton(
            text: 'Registrarse',
            onPressed: () {
              print('Email: ${emailController.text}');
              print('Password: ${passwordController.text}');
            },
          ),
        ],
      ),
    );
  }
}
