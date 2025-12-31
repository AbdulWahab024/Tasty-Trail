

import 'dart:convert';
import 'dart:io';

import 'package:tasty_trail/data/app_exceptions.dart';
import 'package:tasty_trail/data/network/BaseApiServices.dart';
import 'package:http/http.dart' as http;

class NetworkingApiServices extends BaseApiServices
{
  @override
  Future getGetApiResponse(String url) async{
    dynamic jsonResponse;
    try{
      final response = await http.get(Uri.parse(url)).timeout(Duration(seconds: 10));
      returnResponse(response);
    }on SocketException{
      throw FetchDataException("Error while connecting to internet");
    }
    return jsonResponse;
  }
  dynamic returnResponse(http.Response response){
    switch(response.statusCode){
      case 200:
        dynamic responseJson = jsonDecode(response.body);
        return responseJson;
      case 400:
        throw BadRequestException(response.body.toString());
      case 401:
        throw UnauthorizedException(response.body.toString());
      default:
        throw FetchDataException("Error occured with status code ${response.statusCode}");
    }
  }
}
