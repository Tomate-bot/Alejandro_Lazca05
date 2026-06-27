import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:proyecto9ids1/register_page.dart';
import 'package:quickalert/models/quickalert_type.dart';
import 'package:quickalert/widgets/quickalert_dialog.dart';

import 'database.dart';
import 'home_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});



  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {

  TextEditingController txtUsuario = TextEditingController();
  TextEditingController txtContrasema = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(
        title: Text("Login"),
      ),
      body:
      SingleChildScrollView(
        child: Column (
          children: [
            Image.network("https://cdn-icons-png.flaticon.com/512/295/295128.png"),
            Padding(padding: EdgeInsets.fromLTRB(30, 0, 30, 10),
                child:TextFormField(
                  controller: txtUsuario,
                  decoration: InputDecoration(
                      labelText: "Usuario"
                  ),
                )
            ),

            Padding(padding: EdgeInsets.fromLTRB(30, 0, 30, 10),
              child:TextFormField(
                controller: txtContrasema,
                obscureText: true,
                decoration: InputDecoration(
                    labelText: "Contraseña"
                ),
              ) ,
            ),


            TextButton(onPressed: () async{

              final db = await DatabaseHelper.database;

              final List<Map<String, dynamic>> result
              = await db.query(
                  'users',
                  where: 'user = ? and password = ?',
                  whereArgs: [txtUsuario.text, txtContrasema.text]
              );

              if(result.isEmpty){
                QuickAlert.show(
                  context: context,
                  type: QuickAlertType.error,
                  title: 'Oops...',
                  text: 'Sorry, something went wrong',
                );
                return;
              }
              else{
                await QuickAlert.show(
                  context: context,
                  type: QuickAlertType.success,
                  text: 'Transaction Completed Successfully!',
                );
              }

              Navigator.push(context,
                  MaterialPageRoute(builder: (context) => HomePage())
              );
            },
                child: Text("Iniciar sesión")),
            TextButton(onPressed: (){
              final user = {
                'user': '',
                'name': '',
                'password': ''
              };
              Navigator.push(context, MaterialPageRoute(builder: (context) => RegisterPage(user: user,))
              );
            }, child: Text("Registrarse"))
          ],
        ),
      )

    );

  }
}
