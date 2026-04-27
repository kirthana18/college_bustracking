import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../Admin/admin.dart';
import '../Admin/adminhome.dart';




void main() {
  runApp(new MaterialApp(
    home: new AuthGate3(),



  ));


}

class AuthGate3 extends StatelessWidget {
  const AuthGate3({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(stream: FirebaseAuth.instance.authStateChanges(),
        builder: (context,snapshot){
          if(!snapshot.hasData) {
            return AdminLogin();

          }
          return AdminHomePage();
        }

    );

  }
}








