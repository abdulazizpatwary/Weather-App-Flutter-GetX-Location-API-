import 'dart:convert';

import 'package:http/http.dart';
import 'package:weather_app/data/services/network_response.dart';

class NetworkCaller {
  static Future<NetworkResponse> getWeatherData({required String url})async{
    try{
      Uri uri = Uri.parse(url);
      Response response = await get(uri);
      if (response.statusCode == 200) {
        return NetworkResponse(isSuccess: true,
            statusCode: response.statusCode,
            responseData: jsonDecode(response.body));
      } else {
        return NetworkResponse(
          isSuccess: false, statusCode: response.statusCode,);
      }
    }catch(e){
      return NetworkResponse(isSuccess: false, statusCode: -1, errorMsg: e.toString());
    }
  }
}