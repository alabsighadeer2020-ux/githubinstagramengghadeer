import 'package:flutter/material.dart';
extension StringExtension on String {
  bool get startsWithCapital{
    if(this.isEmpty)
      return false;
    return this[0]==this[0].toUpperCase();

  }
}
void main(){
  String name="Ghadeer";
  print(name.startsWithCapital);
  String name2="ghadeer";
  print(name2.startsWithCapital);
}