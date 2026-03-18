import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:weather_app/presentation/ui/controller/home_screen_controller.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final HomeScreenController _homeScreenController = Get.find<HomeScreenController>();
  @override
  void initState() {
    // TODO: implement initState

    super.initState();

    _getweatherdatausingLat_Lon_apikey();

  }
  double ferhetittocelcerious(double infernheit){
    return (infernheit-273.15);
      //(32°F − 32) × 5/9 = 0°C
  }

  @override
  Widget build(BuildContext context) {
    final textTheme= Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: Text('Home'),
        backgroundColor: Colors.green,
      ),
      body: GetBuilder<HomeScreenController>(
        builder: (controller) {
          if(controller.inProgress){
            return Center(child: CircularProgressIndicator(),);
          }
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Center(child: Text('${ferhetittocelcerious(controller.model?.main?.temp??0.0).toStringAsFixed(2)}C',style: textTheme.bodyLarge,),),
                Center(child: Text(controller.location?[1].subLocality.toString()??' ',style: textTheme.bodyLarge,),),
              ],
            ),
          );
        }
      ),
    );
  }
  Future<void> _getweatherdatausingLat_Lon_apikey()async{
    await _homeScreenController.getLonLat();

    String apiKey;
    await _homeScreenController.getWeatherData(lat: _homeScreenController.lat!,lon: _homeScreenController.lon!);

  }
}
