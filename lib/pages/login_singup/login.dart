import 'package:entrainer/pages/login_singup/Root.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  String mail = "";
  String password = "";
  String nomsingup = "";
  String mailsingup = "";
  String passwordsingup= "";
  bool singup=false;
  //bool register=false;

  @override
  Widget build(BuildContext context) {
    final whidthscren=MediaQuery.of(context).size.width;
    final heightscren=MediaQuery.of(context).size.height;
    
    return Scaffold(
      backgroundColor: Color.fromARGB(195, 54, 63, 61),
      body: Column(
        children: [
          //--- ball blue 
          Center(
            child: Container(
              color: const Color.fromARGB(0, 255, 193, 7),
              height: heightscren*0.53,
              width: whidthscren,
              child: Stack(
                children: [
                  // boule blue
                  Positioned(
                    top: -100,
                    right: -200,
                    child: Icon(
                      Icons.circle,
                      color: Colors.blueAccent,
                      size: 650,
                      shadows: [Shadow(color: Colors.white)],
                    ),
                  ),

                  // text dans la boule
                  Positioned(
                    left: 150,
                    bottom: 150,
                    child: 
                    Animate(
                    effects: [
                      SlideEffect(),FadeEffect(),
                    ],
                    delay: Duration(seconds:3),
                      
                      child: Text(
                        "  bonjour \nmon  pote ",
                        style: TextStyle(color: Colors.white, fontSize: 50),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          //---case nom prenom sing up
          singup==true
          ?Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("nom \n &          :\n prénom  \n", style: TextStyle(fontSize: 20, color: Colors.white)),
              SizedBox(width: whidthscren*0.07,),
              SizedBox(
                height: heightscren*0.09,
                width: whidthscren*0.5,
                child: TextField(
                  style: TextStyle(color: Colors.white),
                  maxLength: 30,
                  maxLines: 1,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),   
                    ),
                     fillColor: Color.fromARGB(246, 11, 142, 194),
                     suffixIcon: Icon(Icons.person),
                     hintText: "ahmad mohsen",hintStyle: TextStyle(color: Colors.grey),

                    

                  ),
                  onChanged: (value) {
                    setState(() {
                      nomsingup = value;
                    });
                  },
                ),
              ),


            ],
          )
          :SizedBox.shrink(),
          //---- case mail log in
          singup==false
          ?Column(
            children: [
              SizedBox(height: heightscren*0.08,),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("      email    :\n", style: TextStyle(fontSize: 25, color: Colors.white)),
                  SizedBox(width: whidthscren*0.07,),
                  SizedBox(
                    height: heightscren*0.09,
                    width: whidthscren*0.5,
                    child: TextField(
                      style: TextStyle(color: Colors.white),
                      maxLength: 30,
                      maxLines: 1,
                      
                      decoration: InputDecoration(
                        
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                          
                        ),
                         fillColor: Color.fromARGB(246, 11, 142, 194),
                         suffixIcon: Icon(Icons.mail),
                         hintText: "....@gmail.com",hintStyle: TextStyle(color: Colors.grey),
              
                        
              
                      ),
                      onChanged: (value) {
                        setState(() {
                          mail = value;
                        });
                      },
                    ),
                  ),
                ],
              ),
            ],
          )
          :SizedBox.shrink(),
          // case mail sing up
          singup==true
          ?Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("mail  :\n", style: TextStyle(fontSize: 30, color: Colors.white)),
              SizedBox(width: whidthscren*0.08,),
              SizedBox(
                height: heightscren*0.09,
                width: whidthscren*0.5,
                child: TextField(
                  style: TextStyle(color: Colors.white),
                  maxLength: 30,
                  maxLines: 1,
                  
                  decoration: InputDecoration(
                    
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      
                    ),
                     fillColor: Color.fromARGB(246, 11, 142, 194),
                     suffixIcon: Icon(Icons.email),
                     hintText: "...@gmail.com",hintStyle: TextStyle(color: Colors.grey),

                    

                  ),
                  onChanged: (value) {
                    setState(() {
                      mailsingup = value;
                    });
                  },
                ),
              ),


            ],
          )
          :SizedBox.shrink(),
          // --- case password sing up
          singup==true
          ?Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("password :\n", style: TextStyle(fontSize: 22, color: Colors.white)),
              SizedBox(width: whidthscren*0.03,),
              SizedBox(
                height: heightscren*0.09,
                width: whidthscren*0.5,
                child: TextField(
                  style: TextStyle(color: Colors.white),
                  maxLength: 30,
                  maxLines: 1,
                  decoration: InputDecoration( 
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                     fillColor: Color.fromARGB(246, 11, 142, 194),
                     suffixIcon: Icon(Icons.password),
                     hintText: "01234567",hintStyle: TextStyle(color: Colors.grey),
                  ),
                  onChanged: (value) {
                    setState(() {
                      passwordsingup = value;
                    });
                  },
                ),
              ),
            ],
          )
          :SizedBox.shrink(),     
          //---- case password log in
          singup==false
          ?Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("      password    :\n", style: TextStyle(fontSize: 22, color: Colors.white)),
              SizedBox(width: whidthscren*0.03,),
              SizedBox(
                height: heightscren*0.09,
                width: whidthscren*0.5,
                child: TextField(
                  style: TextStyle(color: Colors.white),
                  maxLength: 30,
                  maxLines: 1,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                     fillColor: Color.fromARGB(246, 11, 142, 194),
                     suffixIcon: Icon(Icons.password),
                     hintText: "0123456",hintStyle: TextStyle(color: Colors.grey),
                  ),
                  onChanged: (value) {
                    setState(() {
                      password = value;
                    });
                  },
                ),
              ),
            ],
          )
          :SizedBox.shrink(),
          //--- botton
          Spacer(),
          Padding(

            padding: const EdgeInsets.only(bottom: 60),
            child:
             Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                singup==false
                ?GestureDetector(
                  onTap: () {
                    setState(() {
                      singup=true;
                    });
                    
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.grey),
                      color: const Color.fromARGB(255, 49, 49, 49),
                    ),
                    height: heightscren*0.075,
                    width: whidthscren*0.35,
                    
                    child: Center(
                      child: Text("Sing_up",style: TextStyle(color: Colors.grey.shade300,fontSize: 30),),
                    ),
                    
                  ),
                )
                :GestureDetector(
                  onTap: () {
                    setState(() {
                      singup=false;
                      nomsingup="";
                      mailsingup="";
                      passwordsingup="";
                    });
                    
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.grey),
                      color: const Color.fromARGB(255, 49, 49, 49),
                    ),
                    height: heightscren*0.075,
                    width: whidthscren*0.35,
                    
                    child: Center(
                      child: Text("return",style: TextStyle(color: Colors.grey.shade300,fontSize: 30),),
                    ),
                    
                  ),
                ),
                SizedBox(width: whidthscren*0.05,),
                singup==true
                ?GestureDetector(
                  onTap: () {
                    if(singup==true){
                      setState(() {
                        singup=false;
                      });
                    }
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: const Color.fromARGB(255, 158, 158, 158)),
                      
                      color: const Color.fromARGB(255, 49, 49, 49),
                    ),
                    height: heightscren*0.075,
                    width: whidthscren*0.35,
                    
                    child: Center(
                      child: Text("register",style: TextStyle(color: Colors.grey.shade300,fontSize: 30),),
                    ),
                    
                  ),
                )
                :GestureDetector(
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>Root()));
                    
                    
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: const Color.fromARGB(255, 158, 158, 158)),
                      
                      color: const Color.fromARGB(255, 49, 49, 49),
                    ),
                    height: heightscren*0.075,
                    width: whidthscren*0.35,
                    
                    child: Center(
                      child: Text("valider",style: TextStyle(color: Colors.grey.shade300,fontSize: 30),),
                    ),
                    
                  ),
                )
                
            
              ],
            
            ),
          ),
        ],
      ),
    );
  }
}