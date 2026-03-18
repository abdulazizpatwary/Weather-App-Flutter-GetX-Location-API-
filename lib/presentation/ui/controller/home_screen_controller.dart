import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:weather_app/data/models/weather_model.dart';
import 'package:weather_app/data/services/network_caller.dart';
import 'package:weather_app/data/services/network_response.dart';
import 'package:weather_app/presentation/ui/urls/url.dart';
import 'package:geocoding/geocoding.dart';

class HomeScreenController extends GetxController{

  bool _inProgress = false;
  bool get inProgress =>_inProgress;
  List<Placemark>? _placemarks;
  List<Placemark>? get location=>_placemarks;
  WeatherModel? _model;
  WeatherModel? get model => _model;
  String? _errorMsg;
  String? get errorMsg =>_errorMsg;

  double? _lat;
  double? get lat => _lat;
  double? _lon;
  double? get lon=>_lon;

  Future<bool>getWeatherData({ String apiKey='2f47b6e2aafe02a441df955ab44b8740', double lat=44.34, double lon=10.99,})async{
    _inProgress=true;
    update();
    bool isSuccess=false;
    NetworkResponse response =await NetworkCaller.getWeatherData(url: Url.getcurrentWeatherUrl(apiKey: apiKey,lat: lat,lon: lon));
    if(response.isSuccess){
      isSuccess = true;
      _model =WeatherModel.fromJson(response.responseData!);
      await getLocation(_model!.coord!.lat!, model!.coord!.lon!);

      _errorMsg=null;

    }else{
      _errorMsg=response.errorMsg;
    }
    _inProgress=false;
    update();
    return isSuccess;

  }
  Future<void> getLocation(double lat , double lon)async{
    _placemarks = await placemarkFromCoordinates(lat, lon);

  }
  Future<void>getLonLat()async{
    bool isService=await Geolocator.isLocationServiceEnabled();
    if(!isService){
      await Geolocator.openLocationSettings();
      return;
    }
    LocationPermission permission = await Geolocator.checkPermission();
    if(permission== LocationPermission.denied){
      await Geolocator.requestPermission();
      return;
    } if(permission == LocationPermission.deniedForever){
      await Geolocator.openAppSettings();
      return;
    }
    Position position = await Geolocator.getCurrentPosition();
    _lat = position.latitude;
    _lon = position.longitude;
    update();
  }


}