
import 'package:flutter/cupertino.dart';
import 'package:tasty_trail/Models/AllRecipes.dart';
import 'package:tasty_trail/data/response/api_response.dart';
import 'package:tasty_trail/repository/home_repo.dart';

class HomeViewModel with ChangeNotifier{

  final _homeRepo = HomeRepository();
  ApiResponse<AllRecipes> allRecipes = ApiResponse.loading();
  setAllRecipes(ApiResponse<AllRecipes> response){
    allRecipes = response;
    notifyListeners();
  }
  Future<void> fetchAllRecipes(String ApiUrl) async{
    setAllRecipes(ApiResponse.loading());
    _homeRepo.allRecipes(ApiUrl).then((value){
      setAllRecipes(ApiResponse.completed(value));
    }).onError((error, onStackTrace){
      setAllRecipes(ApiResponse.error(error.toString()));
    });
  }
}
