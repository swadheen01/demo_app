import 'package:flutter/material.dart';
import 'package:demo_app/Page/auth_service.dart';
import 'package:demo_app/Page/signin_page.dart';
class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {

  @override
  Widget build(BuildContext context) {
    final authService = AuthService();
    final currentemail = authService.getCurrentUserEmail();
    void logOut() async {
      //print("hello world");
      await authService.signOut();
      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const SigninPage()),
      );
    }


    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        title: Text("Profile Page"),
        actions: [IconButton(onPressed: logOut, icon: Icon(Icons.logout))],
      ),
      body: Center(child: Text(currentemail.toString())),
    );
  }
}