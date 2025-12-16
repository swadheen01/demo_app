import "package:flutter/material.dart";
import "package:demo_app/Page/signin_page.dart";

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    //Making UI responsive
    final size = MediaQuery.of(context).size;
    final height = size.height; //screen er height rakhbe
    final width = size.width; //device screen width

    //Normal flow of code
    return Scaffold(
        body: Stack(
            children:[
              Positioned.fill (child: Image.asset("pictures/wallpaper.jpeg",fit: BoxFit.fill,)),
              Center(
                child: Column(
                    children:[
                      //SizedBox(height: 200,),
                      SizedBox(height: height*0.20,), //screen's 35% gap
                      Text("Welcome",style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 50,
                      ),
                      ),
                      SizedBox(height:height*0.005),
                      Text("Boss",style: TextStyle(
                          color:Colors.white,
                          fontSize: 25,
                      ),
                      ),
                      SizedBox(height: height*0.30,),
                      ElevatedButton(
                        onPressed: (){
                          Navigator.push(context, MaterialPageRoute(builder: (context)=>SigninPage()));
                        }, child:Text('Next'),
                        style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.deepPurple,
                            foregroundColor: Colors.white,
                            minimumSize: Size(150,50),
                            shape:
                            RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            )
                        ),
                      ),
                    ]
                ),
              ),
            ]
        )
    );
  }
}