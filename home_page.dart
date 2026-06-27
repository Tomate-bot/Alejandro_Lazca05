import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:proyecto9ids1/users_page.dart';
import 'package:proyecto9ids1/locations_page.dart';
import 'package:proyecto9ids1/notifications_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        child: ListView(
          children:[
            DrawerHeader(
              child: Row(
                children: [
                  CircleAvatar(
                    child: Icon(Icons.person),
                  ),
                  Padding(padding: EdgeInsetsGeometry.fromLTRB(20, 0, 0, 0),
                      child: Text("Menu"),
                  )

                ],
              )
            ),
            ListTile(
              leading: Icon(Icons.person),
              title: Text('Usuarios'),
              onTap: (){
                Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => UsersPage())
                );
            },
            ),

            ListTile(
              leading: Icon(Icons.gps_fixed),
              title: Text('Acceso a GPS'),
              onTap: (){

                Navigator.push(context,
                    MaterialPageRoute(
                        builder: (context) =>
                const LocationsPage(),
                ),
                );
            }
            ),

            ListTile(
              leading: const Icon(
                Icons.notifications,
              ),
              title: const Text(
                "Notificaciones",
              ),
              onTap: () {

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                    const NotificationsPage(),
                  ),
                );
              },
            ),
          ],
        ),
      ),
      appBar: AppBar(
        title: Text("Bienvenido"),
      ),
      body: Center(
        child: Text('Home'),
      )
    );

  }
}
