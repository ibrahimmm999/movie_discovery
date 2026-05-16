import 'package:flutter/cupertino.dart';

class PageProvider extends ChangeNotifier {
  int _page = 0;

  int get page => _page;

  set setPage(int index) {
    _page = index;
    notifyListeners();
  }

}
