class Url {
  static String getcurrentWeatherUrl({required String apiKey,required double lat,required double lon,})=>'https://api.openweathermap.org/data/2.5/weather?lat=$lat&lon=$lon&appid=$apiKey';
}
//2f47b6e2aafe02a441df955ab44b8740