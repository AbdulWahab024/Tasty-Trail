
import 'package:flutter/material.dart';
import 'package:tasty_trail/Utils/routes/routes_name.dart';
import 'package:tasty_trail/Views/Auth%20Views/forgot_password.dart';
import 'package:tasty_trail/Views/Auth%20Views/login_view.dart';
import 'package:tasty_trail/Views/Auth%20Views/signUp_view.dart';
import 'package:tasty_trail/Views/On_Boarding%20views/first_view.dart';
import 'package:tasty_trail/Views/On_Boarding%20views/second_screen.dart';
import 'package:tasty_trail/Views/On_Boarding%20views/third_view.dart';
import 'package:tasty_trail/Views/bottom_navbar_view.dart';
import 'package:tasty_trail/Views/categories%20views/breakfast_view.dart';
import 'package:tasty_trail/Views/categories%20views/desserts_view.dart';
import 'package:tasty_trail/Views/categories%20views/dinner_view.dart';
import 'package:tasty_trail/Views/categories%20views/drinks_view.dart';
import 'package:tasty_trail/Views/categories%20views/lunch_view.dart';
import 'package:tasty_trail/Views/categories%20views/salads_view.dart';
import 'package:tasty_trail/Views/categories%20views/snacks_view.dart';
import 'package:tasty_trail/Views/categories%20views/vegetarian_view.dart';
import 'package:tasty_trail/Views/categories.dart';
import 'package:tasty_trail/Views/chatbot_view.dart';
import 'package:tasty_trail/Views/home_view.dart';
import 'package:tasty_trail/Views/profile_view.dart';
class Routes{
  static Route<dynamic> generateRoute(RouteSettings settings){
    switch(settings.name){
      case RoutesName.homeView:
        return MaterialPageRoute(builder: (BuildContext context) => HomeView(), settings: settings);
      case RoutesName.loginView:
        return MaterialPageRoute(builder: (BuildContext context) => LoginView(), settings: settings);
      case RoutesName.signUpView:
        return MaterialPageRoute(builder: (BuildContext context) => SignupView(), settings: settings);
      case RoutesName.bottomNavbarView:
        return MaterialPageRoute(builder: (BuildContext context) => BottomNavbarView(), settings: settings);
      case RoutesName.chatbotView:
        return MaterialPageRoute(builder: (BuildContext context) => ChatbotView(), settings: settings);
      case RoutesName.profileView:
        return MaterialPageRoute(builder: (BuildContext context) => ProfileView(), settings: settings);
      case RoutesName.firstView:
        return MaterialPageRoute(builder: (BuildContext context) => FirstView(), settings: settings);
      case RoutesName.secondView:
        return MaterialPageRoute(builder: (BuildContext context) => SecondScreen(), settings: settings);
      case RoutesName.thirdView:
        return MaterialPageRoute(builder: (BuildContext context) => ThirdView(), settings: settings);
      case RoutesName.forgotPasswordView:
        return MaterialPageRoute(builder: (BuildContext context) => ForgotPassword(), settings: settings);
      case RoutesName.categoryView:
        return MaterialPageRoute(builder: (BuildContext context) => CategoriesView(), settings: settings);
      case RoutesName.breakfastView:
        return MaterialPageRoute(builder: (BuildContext context) => BreakfastView(), settings: settings);
      case RoutesName.lunchView:
        return MaterialPageRoute(builder: (BuildContext context) => LunchView(), settings: settings);
      case RoutesName.dinnerView:
       return  MaterialPageRoute(builder: (BuildContext context) => DinnerView(), settings: settings);
      case RoutesName.snacksView:
        return MaterialPageRoute(builder: (BuildContext context) => SnacksView(), settings: settings);
      case RoutesName.drinksView:
        return MaterialPageRoute(builder: (BuildContext context) => DrinksView(), settings: settings);
      case RoutesName.dessertsView:
        return MaterialPageRoute(builder: (BuildContext context) => DessertsView(), settings: settings);
      case RoutesName.saladsView:
        return MaterialPageRoute(builder: (BuildContext context) => SaladsView(), settings: settings);
      case RoutesName.vegetarianView:
        return MaterialPageRoute(builder: (BuildContext context) => VegetarianView(), settings: settings);
        default:
        return MaterialPageRoute(builder: (_){
          return Scaffold(
            body: Column(
              children: [
                Text("No route found!")
              ],
            ),
          );
        });
    }
  }
}