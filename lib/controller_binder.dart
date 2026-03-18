import 'package:get/get.dart';
import 'package:weather_app/presentation/ui/controller/home_screen_controller.dart';

class ControllerBinder extends Bindings{
  @override
  void dependencies() {
    Get.put(HomeScreenController());
  }

}