

import 'package:flutter/cupertino.dart';

class CounterProvider  extends ChangeNotifier{
  int _count=0;

  //getValue
  int getCount()=>_count;

//eventss
  void incrementCount(int value){
    _count+=value;
    notifyListeners();
  }

  void decrementCount() {
    if(_count>0){
      _count--;
      notifyListeners();
    }
  }


}