import 'package:flutter/material.dart';
import 'package:problemx/models/profile_models/user_model.dart';

class UserProvider extends ChangeNotifier{
  final UserModel _user;
  UserProvider(this._user);
  UserModel get user => _user;

  void addPoints(int val){
    _user.addPoints(val);
    _user.level = _calculateLevel(val * 4);
    notifyListeners();
  }

 int get xp => _user.points * 4;
 int get xpToNextLevel => _xpRequiredForLevel(_user.level + 1) - xp;

void claimBadge(String title, int pts){
  if(!_user.claimedBadges.contains(title)){
   _user.claimedBadges.add(title);
   addPoints(pts);
   notifyListeners();
  }
}
  int _xpRequiredForLevel(int level){
    switch (level){
      case 0:
        return 1000;
      case 1:
        return 2000;
      case 2:
        return 6000;
      case 3:
        return 8000;
      case 4:
        return 10000;
      default:
      return 20000;
    }
  }

  int _calculateLevel(int xp){
    if(xp < 1000) return 0;
    else if(xp < 2000) return 1;
    else if(xp < 6000) return 2;
    else if(xp < 8000) return 3;
    else if(xp < 10000) return 4;
    return 5;
  }
}