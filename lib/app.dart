import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:weather_app/controller_binder.dart';
import 'package:weather_app/presentation/ui/screens/home_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      initialBinding: ControllerBinder(),
      theme: ThemeData(
        textTheme: TextTheme(
          bodyLarge: TextStyle(fontSize: 40,fontWeight: FontWeight.w700,color: Colors.greenAccent),
        )
      ),
      initialRoute: '/',
      onGenerateRoute: (setting){
        late Widget widget;
        if(setting.name=='/'){
          widget =HomeScreen();
        }
        return MaterialPageRoute(builder: (context)=>widget);
      },

    );
  }
}
