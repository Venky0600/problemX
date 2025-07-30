import 'package:flutter/material.dart';


class Settings extends StatelessWidget {
  const Settings({super.key});
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Settings", style: Theme.of(context).textTheme.headlineMedium!.copyWith(color: Theme.of(context).colorScheme.onSurface),),
      ),
      body: Column(
        children: [
          ListTile(
            onTap: (){},
            leading: Icon(Icons.logout, color:Theme.of(context).colorScheme.onSurface ,),
            title: Text("Logout"),
          ),
           ListTile(
            onTap: (){},
            leading: Icon(Icons.delete, color:Theme.of(context).colorScheme.onSurface ,),
            title: Text("Delete Account"),
          ),
        ],
      ),
    );
  }

}