import 'package:flutter/cupertino.dart';
class CupertinoCurrencyPage extends StatefulWidget {
  const CupertinoCurrencyPage ({super.key});

  @override
  State <CupertinoCurrencyPage>createState() => _CurrencyConverterCupertinoPageState();
}

class _CurrencyConverterCupertinoPageState extends State<CupertinoCurrencyPage> {
   double result = 0; // in thid state class we can declare mutable variables
     final TextEditingController textEditingController = TextEditingController(); 
     void convert(){
      result = double.parse(textEditingController.text)*80;
      setState(() {
        
      });
     }
  @override
  Widget build(BuildContext context) {
   
    return  CupertinoPageScaffold(
      backgroundColor: CupertinoColors.systemGrey3,
      navigationBar: CupertinoNavigationBar(
        backgroundColor: CupertinoColors.systemGrey3,
        middle: Text('currency convertor'), // here the title requires a widget and Text is the widget
     // to put text in center
      ),     
       child: Center(  // these gaps between these vertical lines is called identation
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
         
           children: [Text('INR ${result !=0 ? result.toStringAsFixed(2) : result.toStringAsFixed(0)}' , style: TextStyle(  // Tex acepts only string .tostring converts variable to string
            fontSize: 35, // used to increse font size
             fontWeight: FontWeight.bold, // used to make text bold
             color: Color.fromARGB(255, 255, 255, 255) // used to give colour to background
           ),),
           
           Container(
             padding: const EdgeInsets.symmetric(horizontal: 10), // this means from left u leave 10 pixel and same from right in the text field
             child: CupertinoTextField( // area where user writes text
               style: TextStyle(
                color: CupertinoColors.black,
               ),
               decoration: BoxDecoration(
                color: CupertinoColors.white,
                border: Border.all(),
                borderRadius: BorderRadius.circular(5)

                
               ),
               placeholder: 'Emter the value in USD',
               prefix: Icon(CupertinoIcons.money_dollar),
               
             keyboardType:  TextInputType.numberWithOptions(
              decimal: true, 
              
             ),
             ),
           ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: CupertinoButton(
                onPressed:convert,
                color: CupertinoColors.black,

               
                 child: Text('click me'),
                ),
            )
                  
               
               
           ],          
               ),
             ), 
           );
       
          
          
          
  }
} 
      
