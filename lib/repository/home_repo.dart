
import 'package:tasty_trail/Models/AllRecipes.dart';
import 'package:tasty_trail/data/network/BaseApiServices.dart';
import 'package:tasty_trail/data/network/NetworkApiServices.dart';
import 'package:tasty_trail/resources/API_url.dart';

class HomeRepository{

  BaseApiServices _apiServices = NetworkingApiServices();

  Future<AllRecipes> allRecipes(String ApiUrl) async{
    try{
      dynamic response = await _apiServices.getGetApiResponse(ApiUrl);
      return response = AllRecipes.fromJson(response);
    }catch(e){
      throw e;
    }
  }
}