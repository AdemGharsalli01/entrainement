import 'package:entrainer/style_/pods_age_ex.dart';
import 'package:entrainer/style_/style_muscle.dart';
import 'package:entrainer/style_/welcome.dart';
import 'package:flutter/material.dart';


class Root extends StatefulWidget {
  const Root({super.key});

  @override
  State<Root> createState() => _RootState();
}

class _RootState extends State<Root> {

  final PageController controller=PageController();
  int a=0;
  List<Widget> screns=[
    Welcome(),
    Style(),
    PodsAgeEx(),
    
  ];
  int i=0;
  @override
  Widget build(BuildContext context) {
    final whidthscren=MediaQuery.of(context).size.width;
    final heightscren=MediaQuery.of(context).size.height;
    return Scaffold(
      
      body: PageView(
        physics:NeverScrollableScrollPhysics(),
        controller:controller,
        children:screns,
        onPageChanged: (value) {
          setState(() {
            i=value;
          });
          
          
        },
        
      ),
      
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
              color: Colors.black,
              border: Border.symmetric(horizontal:BorderSide(color: Colors.white)),
              
              

            ),
            
            width: whidthscren,
            height: heightscren*0.23,
        
        
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            i!=0
            ?GestureDetector(
              child:Container(
                decoration: BoxDecoration(
                  color: Colors.grey.shade900,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                height: heightscren*0.055,
                width: whidthscren*0.25,
                child: Center(
                  child: Icon(Icons.arrow_back_ios_new_sharp,color: Colors.white,),
                  
                ),
              ),
              onTap: () {
                setState(() {
                  controller.jumpToPage(i-1);
                });
              },
            )
            :SizedBox.shrink(),
            SizedBox(width: whidthscren*.05,),
            i!=2
            ?GestureDetector(
              child:Container(
                decoration: BoxDecoration(
                  color: Colors.grey.shade900,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                height: heightscren*0.055,
                width: whidthscren*0.25,
                child: Center(
                  child: Text("next",style: TextStyle(fontSize: 25,color: Colors.white),
                  ),
                ),
              ),
              onTap: () {
                setState(() {
                  controller.jumpToPage(i+1);
                });
              },
            )
            :SizedBox.shrink(),
          ],
        ),
      ),
    );
  }
}