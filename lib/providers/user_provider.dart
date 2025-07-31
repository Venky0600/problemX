import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:problemx/models/profile_models/user_model.dart';

class UserProvider extends ChangeNotifier {
  UserModel? _user;

  UserModel? get user => _user;
  bool get isInitialized => _user != null;

  Future<void> loadUserFromFirestore(String uid) async {
    final doc = await FirebaseFirestore.instance.collection('user').doc(uid).get();
    if (doc.exists) {
      _user = UserModel.fromMap(doc.data()!);
      notifyListeners();
    }
  }

  void setUser(UserModel newUser) {
    _user = newUser;
    notifyListeners();
  }

  

void addPoints(int val) {
  if (_user == null) return;

  _user!.points += val;
  _user!.level = _calculateLevel(_user!.points * 4);

  FirebaseFirestore.instance.collection('user').doc(_user!.uid).update({
    "points": _user!.points,
    "level": _user!.level,
  });

  notifyListeners();
}

void claimBadge(String title, int pts) {
  if (_user == null) return;


  if (!_user!.claimedBadges.contains(title)) {
    _user!.claimedBadges.add(title);

    _user!.points += pts;
    _user!.level = _calculateLevel(_user!.points * 4);

    FirebaseFirestore.instance.collection('user').doc(_user!.uid).update({
      "claimedBadges": _user!.claimedBadges,
      "points": _user!.points,
      "level": _user!.level,
    });

    notifyListeners();
  }
}


  Future<void> syncUserDataToFirestore() async {
    final uid = _user!.uid;
    await FirebaseFirestore.instance.collection('user').doc(uid).update(_user!.toMap());
  }

  int get xp => _user!.points * 4;
  int get xpToNextLevel => _xpRequiredForLevel(_user!.level + 1) - xp;

  int _xpRequiredForLevel(int level) {
    switch (level) {
      case 0: return 200;
      case 1: return 500;
      case 2: return 2000;
      case 3: return 5000;
      case 4: return 10000;
      default: return 20000;
    }
  }

  int _calculateLevel(int xp) {
    if (xp < 200) return 0;
    if (xp < 500) return 1;
    if (xp < 2000) return 2;
    if (xp < 5000) return 3;
    if (xp < 10000) return 4;
    return 5;
  }

   void toggleLike(String postId) {
    if (_user!.likedPostIds.contains(postId)) {
      _user!.likedPostIds.remove(postId);
    } else {
      _user!.likedPostIds.add(postId);
    }
    notifyListeners(); 
  }

}

