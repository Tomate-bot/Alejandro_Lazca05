import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:proyecto9ids1/database.dart';
import 'package:proyecto9ids1/register_page.dart';

class UsersPage extends StatefulWidget {
  const UsersPage({super.key});

  @override
  State<UsersPage> createState() => _UsersPageState();
}

class _UsersPageState extends State<UsersPage> {

  late Future<List<Map<String, dynamic>>> _users;

  Future<List<Map<String, dynamic>>> fetchUsers() async{ //conexion a bd

    final db = await DatabaseHelper.database;
    return await db.query('users');
  }

  Future<void> _refreshUsers() async{
    setState((){
      _users = fetchUsers();
    });
  }

  @override

  void initState(){
    super.initState();
    _refreshUsers();
  }


  @override

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Usuarios"),
      ),
      floatingActionButton: FloatingActionButton(

          onPressed: (){
            final user = {
              'user': '',
              'name': '',
              'password': ''
            };
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => RegisterPage(user: user,))
            );
          },
      child: Icon(Icons.add),
      ),
      body: FutureBuilder(
        future: _users,
        builder: (context, snapshot){
          final users = snapshot.data ?? [];
          return RefreshIndicator(
              onRefresh: _refreshUsers,
              child: ListView.builder(
              itemCount: users.length,
              itemBuilder: (context, index){
                  final user = users[index];
                  return Slidable(
                    key: ValueKey(user['user']),
                    startActionPane: ActionPane(
                        motion: const ScrollMotion(),
                        dragDismissible: false,
                        dismissible: DismissiblePane(onDismissed: (){}),
                        children: [
                          SlidableAction(onPressed: (context) async {
                            final db = await DatabaseHelper.database;
                            db.delete('users',
                              where: 'user = ?',
                            whereArgs: [user['user']]
                            );

                            _users = fetchUsers();
                            setState(() {

                            });
                          },
                            backgroundColor: Color(0xFFFE4A49),
                            foregroundColor: Colors.white,
                            icon: Icons.delete,
                            label: 'Borrar',
                          )
                        ]
                    ),
                    endActionPane: ActionPane(
                        motion: const ScrollMotion(),
                        dragDismissible: false,
                        dismissible: DismissiblePane(onDismissed: (){}),
                        children: [
                          SlidableAction(
                            onPressed: (context) {
                            Navigator.push(context,
                                MaterialPageRoute(builder: (context) => RegisterPage(user: user))
                            );
                          },
                            backgroundColor: Color(0xFF7BC043),
                            foregroundColor: Colors.white,
                            icon: Icons.edit,
                            label: 'Editar',
                          )
                        ]
                    ),
                    child: ListTile(

                      leading:

                      user['image_path'] != null &&
                          user['image_path'] != ''

                          ? CircleAvatar(
                        backgroundImage:
                        FileImage(
                          File(user['image_path']),
                        ),
                      )

                          : const CircleAvatar(
                        child: Icon(Icons.person),
                      ),

                      title: Text(user['name']),
                      subtitle: Text(user['user']),
                    ),
                  );
              },
            ),

          );
        }
      ),
    );
  }
}
