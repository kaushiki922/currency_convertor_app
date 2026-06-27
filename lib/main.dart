

import 'currency_cupertinopage.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'currency_convertor_materialpage.dart';

void main(){
  runApp( const MyApp());
  
}
class MyApp extends StatelessWidget {
  const MyApp({super.key}); // const is the name of constructor for myapp , 
  @override
  Widget build(BuildContext context) { // here we need to return a widget all the time
    return const MaterialApp(
      home : CurrencyConverterMaterialPage(),
    );
  
  
}
}
class MyCupertinoApp extends StatelessWidget {
  const MyCupertinoApp({super.key});
  @override
  Widget build(BuildContext context){
    return const CupertinoApp(
      home : CupertinoCurrencyPage(),
    );
  }
}