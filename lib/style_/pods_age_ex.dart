import 'package:flutter/material.dart';

class PodsAgeEx extends StatefulWidget {
  const PodsAgeEx({super.key});

  

  @override
  State<PodsAgeEx> createState() => _PodsAgeExState();
}

class _PodsAgeExState extends State<PodsAgeEx> {
  String age="";
  String poid="";
  String taille="";
  bool homme=false;
  bool femme=false;
  Color cimc=Colors.green;
  @override
  Widget build(BuildContext context) {
    final whidthscren=MediaQuery.of(context).size.width;
    final heightscren=MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.grey.shade800,
      body: Column(
        //mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        
        children: [

          SizedBox(height: heightscren*0.13,),

          //-------------- 
          Center(
            child: GestureDetector(
              child: Container(
                width: whidthscren*0.85,
                height: heightscren*0.1,
                decoration:BoxDecoration(
                  border: Border.all(color: Colors.white),
                  borderRadius: BorderRadius.circular(10),
                 color: Colors.grey.shade900,
                  
                ),
                child: Center(child: Text("veuillez remplir votre formulaire",style: TextStyle(color: Colors.white,fontSize: 23),))),
                
            ),
          ),
          Spacer(),
          
          //-----------------age---------------------------------

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Age  :\n", style: TextStyle(fontSize: 30, color: Colors.white)),
              SizedBox(width: whidthscren*0.08,),
              SizedBox(
                height: heightscren*0.11,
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
                     
                     hintText: "ex : 21 ans",hintStyle: TextStyle(color: Colors.grey),

                    

                  ),
                  onChanged: (value) {
                    setState(() {
                      setState(() {
                        age=value;
                      });
                      
                    });
                  },
                ),
    
              ),
              
              
            ],
          ),
          SizedBox(height: heightscren*0.009,),
          
          
          //---------------Poids----------------------------------

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("poid  :\n", style: TextStyle(fontSize: 30, color: Colors.white)),
              SizedBox(width: whidthscren*0.08,),
              SizedBox(
                height: heightscren*0.11,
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
                     
                     hintText: "poids en kg",hintStyle: TextStyle(color: Colors.grey),

                    

                  ),
                  onChanged: (value) {
                    setState(() {
                      setState(() {
                        poid=value;
                      });
                      
                    });
                  },
                ),
    
              ),
              
              
            ],

          ),
          SizedBox(height: heightscren*0.009,),
          
          //------------ taille ----------------------------------

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("taille  :\n", style: TextStyle(fontSize: 30, color: Colors.white)),
              SizedBox(width: whidthscren*0.08,),
              SizedBox(
                height: heightscren*0.11,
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
                     
                     hintText: "taille en m",hintStyle: TextStyle(color: Colors.grey),

                    

                  ),
                  onChanged: (value) {
                    setState(() {
                      setState(() {
                        taille=value;
                      });
                      
                    });
                  },
                ),
    
              ),
              
              
            ],
          ),
          SizedBox(height: heightscren*0.009,),
          
          //------------- genre --------------------------------

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("genre  :", style: TextStyle(fontSize: 30, color: Colors.white)),
              SizedBox(width: whidthscren*0.05,),
              GestureDetector(
                onTap: () {
                  setState(() {
                    if(homme==false){
                      homme=true;
                      femme=false;
                    }
                  });
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: homme==false?Colors.grey:Colors.blueAccent,
                    borderRadius: BorderRadius.circular(15)
                  ),
                  height: heightscren*0.05,
                  width: whidthscren*0.22,
                  
                  child: Center(child: Text("Homme",style: TextStyle(fontSize: 20,color: Colors.black),),),
                
                ),
              ),
              SizedBox(width: 15,),
              GestureDetector(
                onTap: () {
                  setState(() {
                    if(femme==false){
                      femme=true;
                      homme=false;
                    }

                  });
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: femme==false?Colors.grey:Colors.blueAccent,
                    borderRadius: BorderRadius.circular(15)
                  ),
                  height: heightscren*0.05,
                  width: whidthscren*0.22,
                  
                  child: Center(child: Text("Femme",style: TextStyle(fontSize: 20,color: Colors.black),),),
                
                ),
              )

            ],
            
          ),
          SizedBox(height: heightscren*0.009,),

          //------------------------- imc ----------------------
          age.isNotEmpty&poid.isNotEmpty&taille.isNotEmpty&(homme==true||femme==true)
          ?Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.person,color: cimc,size: 50,),
              SizedBox(width: 10,),
              Text("")



            ],
          )
          :SizedBox.shrink(),

          SizedBox(height: 30,),



        ],
      ),
    );
  }
}
String imc(String poid,String taille){
  return (int.parse(poid)/(int.parse(taille)*int.parse(taille)))as String;  
}