import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class Welcome extends StatelessWidget {
  const Welcome({super.key});

  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      backgroundColor: Colors.grey.shade800,
      body:Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          
          children: [

            Animate(
              effects: [FadeEffect(),MoveEffect(duration: Duration(seconds: 2)),ShaderEffect(),ColorEffect(duration: Duration(seconds: 2))],
              child: Text("👋 Welcome!\nBefore we create your personalized workout plan,\nwe just need a few quick details — like your age and fitness level.\nOnce we're done, you’ll get a custom program made just for you 💪",style:(TextStyle(color: Colors.black,fontSize: 30)))),
          ],
        ),
      ),

    );
  }
}