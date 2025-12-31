
import 'package:flutter/material.dart';
import 'package:tasty_trail/Utils/constants/AppColors.dart';
import 'package:tasty_trail/Views/chatbot_view.dart';
import 'package:tasty_trail/Views/home_view.dart';
import 'package:tasty_trail/Views/categories.dart';
import 'package:tasty_trail/Views/favourites_view.dart';
import 'package:tasty_trail/Views/profile_view.dart';
class BottomNavbarView extends StatefulWidget {
  const BottomNavbarView({super.key});

  @override
  State<BottomNavbarView> createState() => _BottomNavbarViewState();
}

class _BottomNavbarViewState extends State<BottomNavbarView> {
  int currentIndex = 0;
  List<Widget> screens = [
    HomeView(),
    CategoriesView(),
    FavouritesView(),
    ChatbotView(),
    ProfileView()
  ];
  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: currentIndex == 0,
        onPopInvoked: (didpop){
        if(!didpop){
          if(currentIndex != 0){
            setState(() {
              currentIndex = 0;
            });
          }
        }
        },
        child: Scaffold(
      body: IndexedStack(
        index: currentIndex,
        children: screens,
      ),
      bottomNavigationBar: Theme(
        data: Theme.of(context).copyWith(
          splashFactory: NoSplash.splashFactory,
          hoverColor: Colors.transparent,
          highlightColor: Colors.transparent,
          splashColor: Colors.transparent,
        ),
        child: BottomNavigationBar(
          backgroundColor: Theme.of(context).brightness == Brightness.light?
          AppColors.backgroundColorLT : AppColors.backgroundColorDT,
          type: BottomNavigationBarType.fixed,
          selectedItemColor: Theme.of(context).brightness == Brightness.light?
          AppColors.accentColorLT : AppColors.accentColorDT,
          unselectedItemColor: Theme.of(context).brightness == Brightness.light?
          Colors.grey.shade500 : Colors.grey.shade400,
          showSelectedLabels: true,
          showUnselectedLabels: false,
          enableFeedback: false,
          items: [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
            BottomNavigationBarItem(icon: Icon(Icons.category), label: "Categories"),
            BottomNavigationBarItem(icon: Icon(Icons.favorite), label: "Favorites"),
            BottomNavigationBarItem(icon: Icon(Icons.chat_bubble), label: "Chatbot"),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile")
          ],
          currentIndex: currentIndex,
          onTap: (index){
            setState(() {
              currentIndex = index;
            });
          },
        ),
      ),
    )
    );
  }
}
