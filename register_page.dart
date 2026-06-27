import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';

import 'package:flutter/material.dart';
import 'package:proyecto9ids1/database.dart';
import 'package:quickalert/models/quickalert_type.dart';
import 'package:quickalert/widgets/quickalert_dialog.dart';

class RegisterPage extends StatefulWidget {

  final Map<String, dynamic> user;
  const RegisterPage({super.key, required this.user});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {

  TextEditingController txtNombre = TextEditingController();
  TextEditingController txtUsuario = TextEditingController();
  TextEditingController txtContrasema = TextEditingController();

  bool _editar = false;

  File? _imagenPerfil;
  String rutaImagen = '';
  final ImagePicker _picker = ImagePicker();

  Future<void> seleccionarImagen() async {
    try {
      final XFile? pickedFile =
      await _picker.pickImage(
        source: ImageSource.gallery,
      );

      if (pickedFile == null) return;

      final directory =
      await getApplicationDocumentsDirectory();

      final String nuevaRuta =
          '${directory.path}/${pickedFile.name}';

      final File imagenGuardada =
      await File(pickedFile.path).copy(nuevaRuta);

      setState(() {
        _imagenPerfil = imagenGuardada;
        rutaImagen = imagenGuardada.path;
      });
    } catch (e) {
      print(e);
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    txtUsuario.text = widget.user['user'];
    txtNombre.text = widget.user['name'];

    if(widget.user['image_path'] != null && widget.user['image_path'] != ''){

      _imagenPerfil =
          File(widget.user['image_path']);
      rutaImagen =
          widget.user['image_path'];
    }
    if(widget.user['user'] != ""){
      _editar = true;
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Crea tu usuario"),
      ),
      body:
      SingleChildScrollView(
        child: Column(
          children: [

            const SizedBox(height: 20),

            GestureDetector(
              onTap: seleccionarImagen,
              child: CircleAvatar(
                radius: 60,

                backgroundImage:
                _imagenPerfil != null
                ? FileImage(_imagenPerfil!)
                : null,

                child:
                _imagenPerfil == null
                ? const Icon(
                  Icons.person,
                  size: 60,
                )
                    : null,
              ),
            ),

            const SizedBox(height: 10),

            Text("Seleccionar foto"),
            const SizedBox(height: 20),

            Text("Registro"),
            Text("de Usuarios"),

            Padding(padding: EdgeInsets.fromLTRB(30, 0, 30, 10),
                child:TextFormField(
                  controller: txtNombre,
                  decoration: InputDecoration(
                      labelText: "Nombre:"
                  ),
                )
            ),


            Padding(padding: EdgeInsets.fromLTRB(30, 0, 30, 10),
              child:TextFormField(
                controller: txtUsuario,
                decoration: InputDecoration(
                    labelText: "Usuario:"
                ),
              ) ,
            ),


            Padding(padding: EdgeInsets.fromLTRB(30, 0, 30, 10),
              child:TextFormField(
                controller: txtContrasema,
                obscureText: true,
                decoration: InputDecoration(
                    labelText: "Contraseña:"
                ),
              ) ,
            ),

            TextButton(onPressed: () async{

              final db = await DatabaseHelper.database;

              final user = {
                'user': txtUsuario.text,
                'name': txtNombre.text,
                'password': txtContrasema.text,
                'image_path': rutaImagen,
              };


              if(_editar){
                await db.update('users', user,
                    where: 'user = ?',
                    whereArgs: [widget.user['user']]);
              }else{
                await db.insert('users', user);
              }

              await QuickAlert.show(
                context: context,
                type: QuickAlertType.success,
                text: 'Transaction Completed Successfully!',
              );

              Navigator.pop(context);
            }
                , child: Text("Registrar")),
          ],
        ),
      )

    );
  }
}
