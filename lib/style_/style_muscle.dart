import 'package:flutter/material.dart';

class Style extends StatefulWidget {
  const Style({super.key});

  @override
  State<Style> createState() => _StyleState();
}

class _StyleState extends State<Style> {
  List<String> type=[
    
    "Biceps","Triceps","Forearms","Shoulders","Chest","Back","Trapezius","Abs","Obliques","Lower back","Qiadriceps","Qlutes","All"
    
  
  ];
  List<String> isselected=[];
  @override
  Widget build(BuildContext context) {
    final whidthscren=MediaQuery.of(context).size.width;
    final heightscren=MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: Colors.grey.shade800,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // ----- multi selection------------------------------------------------------------

          Center(
        child: Column(
          children: [
            SizedBox(height: heightscren*0.1,),
            Text("select target muscles",style: TextStyle(color: Colors.white,fontSize: 30),),
            SizedBox(height: heightscren*0.04,),
            Wrap(
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 50,
              children: List.generate(type.length,(index){
                
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      if(isselected.contains(type[index]))
                      {
                        isselected.remove(type[index]);
                      }
                      else{
                        isselected.add(type[index]);
                      }
                      
        
                                         
                    });
                  },
                  child: Stack(
                    children: [
                      Container(
                        decoration: BoxDecoration(border: Border.all(color: Colors.black,),
                        borderRadius: BorderRadius.circular(5),
                        color:isselected.contains(type[index])?Colors.blue:Colors.grey.shade900,
                        
                        ),
                        height: heightscren*0.048,
                        width: whidthscren*0.3,
                        margin: EdgeInsets.all(10),
                        
                        
                        child: Center(
                          child: Center(child: Text(type[index],style: TextStyle(color: Colors.white,fontSize: 18),)),
                        ),
                      ),
                      isselected.contains(type[index])
                      ?Positioned(
                        top: 10,
                        right: 10,
                        child: Icon(Icons.favorite_outline_rounded,color: Colors.black,size: 18,)
                        
                        )
                        
                      :SizedBox.shrink(),
                    ],
                  ),
                );
              } ),
        
            ),
            SizedBox(height: heightscren*0.1,),
           
          
          ],
        
        ),
      ),
        ],
      ),
    );
  }
}