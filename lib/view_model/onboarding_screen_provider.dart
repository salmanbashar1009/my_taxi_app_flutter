import 'package:flutter/cupertino.dart';

class OnboardingScreenProvider with ChangeNotifier{

  final List<Map<String,dynamic>> _onboardingData = [
    {
      'image' : 'assets/images/onboard-1.png',
      'title' : 'Choose the Route',
      'description' : 'Simply enter your destination, choose your ride, and get picked up in minutes. It’s that easy!'
    },
    {
      'image' : 'assets/images/onboarding-2.png',
      'title' : 'Get Your Cab',
      'description' : 'Simply enter your destination, choose your ride, and get picked up in minutes. It’s that easy!'
    },
    {
      'image' : 'assets/images/onboarding-3.png',
      'title' : 'Enjoy Your Ride',
      'description' : 'Simply enter your destination, choose your ride, and get picked up in minutes. It’s that easy!'
    },

  ];

   List<Map<String,dynamic>> get onboardingData => _onboardingData;

   int _currentIndex = 0;

   int get currentIndex => _currentIndex;

   void changeCurrentIndex(int index){
     _currentIndex = index;
     notifyListeners();
   }


}