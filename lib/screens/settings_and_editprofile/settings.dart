import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:problemx/screens/login_signup_screens/login_screen.dart';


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
            onTap: (){
              
              FirebaseAuth.instance.signOut();
              Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>LoginScreen()));
            },
            leading: Icon(Icons.logout, color:Theme.of(context).colorScheme.onSurface ,),
            title: Text("Logout"),
          ),
           ListTile(
            onTap: (){
              showDialog(context: context, builder: (context){
                return Dialog(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Center(child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Text("under Construction"),
                      ),),
                      ElevatedButton(onPressed: (){Navigator.pop(context);}, child: Text("Ok"))
                    ],
                  ),
                );
              });
            },
            leading: Icon(Icons.delete, color:Theme.of(context).colorScheme.onSurface ,),
            title: Text("Delete Account"),
          ),
        ],
      ),
    );
  }

}