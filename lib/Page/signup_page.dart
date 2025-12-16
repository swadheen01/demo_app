import 'package:flutter/material.dart';
import 'package:demo_app/Page/auth_service.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final authentication = AuthService();

  final _confirmpassword = TextEditingController();

  final _emailController = TextEditingController();

  final _nameController = TextEditingController();

  final _passwordController =TextEditingController();

  void signUp() async{
    final name = _nameController.text;
    final email =_emailController.text;
    final password =_passwordController.text;
    final confirmpassword =_confirmpassword.text;
    if(password !=confirmpassword){
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("password doesn't match")));
    }
    try{
      await authentication.signUpWithEmailPassword(email, password);
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("sign up completed")));

    }catch(e){
      if(mounted){
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Error $e")));
      }
    }
  }

  //! get auth service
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
                child: Container(
                  padding: EdgeInsets.all(20),
                  height: 400,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Center(
                    child: Column(
                      children: [
                        const SizedBox(height: 20),
                        Text(
                          'Create an account',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 40),
                        TextField(
                          controller: _nameController,
                          decoration: InputDecoration(
                            labelText: "Name",
                            prefixIcon: Icon(Icons.people),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        TextField(
                          controller: _emailController,
                          decoration: InputDecoration(
                            labelText: "Email",
                            prefixIcon: Icon(Icons.mail),
                            prefixIconColor: Colors.blue,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        TextField(
                          controller: _passwordController,
                          obscureText: true,
                          decoration: InputDecoration(
                            labelText: "Password",
                            prefixIcon: Icon(Icons.password),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        TextField(
                          controller: _confirmpassword,
                          obscureText: true,
                          decoration: InputDecoration(
                            labelText: "Confirm Password",
                            prefixIcon: Icon(Icons.password),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),
                        ),
                        const SizedBox(height:20),
                        ElevatedButton(
                          onPressed: signUp,
                          child: Text("sign up"),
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