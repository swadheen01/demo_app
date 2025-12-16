import 'package:demo_app/Page/profile_page.dart';
import 'package:demo_app/Page/welcome_page.dart';
import 'package:demo_app/Page/auth_service.dart';
import 'package:flutter/material.dart';
//import 'package:demo_app/Page/profile_page.dart';
import 'package:demo_app/Page/signup_page.dart';
//import 'package:demo_app/authentication/auth_service.dart';

class SigninPage extends StatefulWidget {
  const SigninPage({super.key});

  @override
  State<SigninPage> createState() => _SigninPageState();
}

class _SigninPageState extends State<SigninPage> {
  final authentication = AuthService();

  final _emailController = TextEditingController();

  final _passwordController =TextEditingController();
  void signIn() async{
    final email =_emailController.text;
    final password =_passwordController.text;
    try{
      await authentication.signInWithEmailPassword(email, password);
      if(mounted){
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("signin completed")));
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>ProfilePage()));
      }

    }catch(e){
      if(mounted){
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Error $e")));
      }
    }


  }

  // final authService = AuthService ();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset("pictures/wallpaper.jpeg", fit: BoxFit.fill),
          ),
          Positioned(
            top: 40,
            left: 10,
            child: IconButton(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: Icon(Icons.arrow_back, color: Colors.black),
            ),
          ),
          Column(
            children: [
              Expanded(flex: 1, child: SizedBox(height: 200)),
              Expanded(
                flex: 4,
                child:
                Container(
                  padding: EdgeInsets.all(20),
                  height: 400,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(topLeft: Radius.circular(40),topRight:Radius.circular(40) ),
                  ),
                  child:Center(
                    child: Column(
                      children: [
                        SizedBox(height: 30,),
                        Text('welcome',
                          style: TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 40,),
                        TextField(
                          controller: _emailController ,
                          decoration: InputDecoration(
                            labelText: 'Email',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                          ),
                        ),
                        SizedBox(height: 20,),
                        TextField(
                          controller: _passwordController,
                          //controller: _passwordController,
                          obscureText: true,
                          decoration: InputDecoration(
                              labelText: 'Password',
                              border : OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(30)
                              )
                          ),
                        ),
                        SizedBox(height: 30,),
                        ElevatedButton(onPressed:signIn,
                            child: Text("sign in")),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text("Don't have an account ?"),
                            TextButton(onPressed: (){
                              Navigator.push(context, MaterialPageRoute(builder:(context) =>SignupPage()));
                            }, child: Text('sign up')),
                          ],
                        ),
                      ],
                    ),

                  ),
                ),
              ),

            ],
          ),
        ],
      ),
    );
  }
}