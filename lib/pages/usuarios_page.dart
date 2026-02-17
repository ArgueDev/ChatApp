import 'package:flutter/material.dart';

import 'package:pull_to_refresh/pull_to_refresh.dart';

import 'package:chat_app/models/usuario.dart';

class UsuariosPage extends StatefulWidget {
  const UsuariosPage({super.key});

  @override
  State<UsuariosPage> createState() => _UsuariosPageState();
}

class _UsuariosPageState extends State<UsuariosPage> {

  final RefreshController _refreshController = RefreshController(initialRefresh: false);

  final usuarios = [
    Usuario(
      online: true, 
      email: 'correo@corre.com', 
      nombre: 'Christian', 
      uid: '1'
    ),
    Usuario(
      online: false, 
      email: 'correo2@corre.com', 
      nombre: 'Mario', 
      uid: '2'
    ),
    Usuario(
      online: true, 
      email: 'correo3@corre.com', 
      nombre: 'Samuel', 
      uid: '3'
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Mi Nombre'),
        elevation: 1,
        leading: IconButton(
          onPressed: (){}, 
          icon: Icon(Icons.exit_to_app)
        ),
        actions: [
          Container(
            margin: .only(right: 10),
            child: Icon(Icons.check_circle_outline_rounded, color: Colors.green[400]),
            // child: Icon(Icons.offline_bolt_outlined, color: Colors.red),
          )
        ],
      ),
      body: SmartRefresher(
        controller: _refreshController,
        enablePullDown: true,
        onRefresh: _cargarUsuarios,
        header: WaterDropHeader(
          complete: Icon(Icons.check, color: Colors.blue,),
          waterDropColor: Colors.lightBlue,
        ),
        child: _listViewUsuarios(),
      )
    );
  }

  ListView _listViewUsuarios() {
    return ListView.separated(
      physics: BouncingScrollPhysics(),
      itemBuilder: ( _ , i) => _ususarioListTitle(usuarios[i]),
      separatorBuilder: ( _ , i) => Divider(),
      itemCount: usuarios.length,
    );
  }

  ListTile _ususarioListTitle(Usuario usuario) {
    return ListTile(
        title: Text(usuario.nombre),
        leading: CircleAvatar(
          child: Text(usuario.nombre.substring(0,2)),
        ),
        trailing: Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(
            color: usuario.online ? Colors.green : Colors.red,
            borderRadius: .circular(100)
          ),
        ),
      );
  }

  Future<void> _cargarUsuarios() async {
    await Future.delayed(Duration(milliseconds: 1000));
    _refreshController.refreshCompleted();
  }
  
}