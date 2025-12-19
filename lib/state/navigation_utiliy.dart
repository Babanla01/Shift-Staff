import 'package:flutter/material.dart';

class BasicUtilityProvider with ChangeNotifier {
  // Select Login Type
 

// Home Page Routing Logic by changing logic and updating the ui
  int _index = 0;
  get index => _index;
  void setRouteIndex(int value) {
    _index = value;
    notifyListeners();
  }

  
// Profile Page routing Logic by changing index and updating the ui
  int _profileindextoview = 0;
  get profileindextoview => _profileindextoview;
  setprofileindextoview(int value) {
    _profileindextoview = value;
    notifyListeners();
  }


}
