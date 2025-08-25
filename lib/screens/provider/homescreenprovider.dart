import 'package:flutter/cupertino.dart';

/////this is the class for the provider ///
class Homepageprovider with ChangeNotifier {
  bool? iselegible;
  String? elegiblemessage = '';

  /////this is for checking elegibility for user showing message //
  void checkelegible(int age) {
    if (age >= 18) {
      iselegible = true;
      ////Elegible Message 
      elegiblemessage = 'You Are Elegible ';
      notifyListeners();
    } else {
      iselegible = false;
      /// not Elegible Message 
      elegiblemessage = 'You Are not Elegible ';
      notifyListeners();
    }
  }
}
