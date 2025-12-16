import 'package:flutter/material.dart';
import 'package:demo_app/Page/welcome_page.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

//stateless ,statefull
void main()async{
  await Supabase.initialize(url: "https://klwciguxetuwsgygouam.supabase.co",
      anonKey: "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Imtsd2NpZ3V4ZXR1d3NneWdvdWFtIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjU3NDIwMjEsImV4cCI6MjA4MTMxODAyMX0.APVHqH6OLoDRoQT2cEa6A01TwEG3UVD6hAw_0D6S0wE"
  );
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: WelcomePage(),

    ); //home is the root pf the project
  }
}