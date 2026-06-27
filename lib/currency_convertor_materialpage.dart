import 'package:flutter/material.dart';
class CurrencyConverterMaterialPage extends StatefulWidget{
   const CurrencyConverterMaterialPage ({ super.key});
  
  @override
  State<CurrencyConverterMaterialPage> createState() => _CurrencyConverterMaterialPageState(); }
  
  


class _CurrencyConverterMaterialPageState  
  extends State<CurrencyConverterMaterialPage> {
   double result = 0; // in thid state class we can declare mutable variables
     final TextEditingController textEditingController = TextEditingController(); 
     void convert(){
      


  setState(() {
    result = double.parse(textEditingController.text)* 80;
  });
     }
@override
   Widget build(BuildContext context){ 
 // this variable cannot b declared under statelesswigit as it can be changed so we declare it under a function
print('rebuild');
    final border = OutlineInputBorder(
                borderSide: BorderSide(
                  color: Colors.black,
                  width:2.0,
                  style: BorderStyle.solid,
                  strokeAlign: BorderSide.strokeAlignOutside,
                ),
                borderRadius: BorderRadius.all(Radius.circular(60)),
             );
    return  Scaffold(
      backgroundColor: Colors.blueGrey,
      appBar: AppBar(
        backgroundColor: Colors.blueGrey,
        title: Text('currency convertor'), // here the title requires a widget and Text is the widget
        centerTitle: true, // to put text in center
      ),     
       body: Center(  // these gaps between these vertical lines is called identation
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
         
           children: [Text('INR ${result !=0 ? result.toStringAsFixed(2) : result.toStringAsFixed(0)}' , style: TextStyle(  // Tex acepts only string .tostring converts variable to string
            fontSize: 35, // used to increse font size
             fontWeight: FontWeight.bold, // used to make text bold
             color: Color.fromARGB(255, 255, 255, 255) // used to give colour to background
           ),),
           
           Container(
             padding: const EdgeInsets.symmetric(horizontal: 10), // this means from left u leave 10 pixel and same from right in the text field
             child: TextField( 
                controller: textEditingController,// area where user writes text
               style: TextStyle(
                color: Colors.black,
               ),
               decoration: InputDecoration(
                hintText: 'Emter the value in INR',
                hintStyle: TextStyle(
                  color: Colors.black,
                ),
                 // this gets typed before the hint text;
                prefixIcon: Icon(Icons.monetization_on), // HELPS to  put icon;
                prefixIconColor: Colors.black,
                filled: true,
                fillColor: Colors.white, // colors background of the text;
                focusedBorder: border,
               enabledBorder: border,
             ),
             keyboardType:  TextInputType.numberWithOptions(
              decimal: true, 
              
             ),
             ),
           ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: ElevatedButton(
                onPressed:convert,
                    
                style: TextButton.styleFrom(
                  backgroundColor: Colors.black,
                  foregroundColor: Colors.white,
                  minimumSize: Size(double.infinity,50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                 child: Text('click me'),
                ),
            )
                  
               
               
           ],          
               ),
             ), 
           );
       
          
          
          
  }
} 
      
