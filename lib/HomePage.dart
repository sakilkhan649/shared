import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared/CounterController.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomePage extends StatefulWidget {
  HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  CounterController controller = Get.put(CounterController());

  // late int _counter=0;
  //
  // void   _incrementCounter()async{
  //   final preferences= await SharedPreferences.getInstance();
  //   setState((){
  //     _counter ++;
  //   });
  //   preferences.setInt("count", _counter);
  // }
  //
  // void initState(){
  //   super.initState();
  //   loadcounterfromsheardpreference();
  //
  // }
  //
  // void loadcounterfromsheardpreference()async{
  //   final sheardpreferences=await SharedPreferences.getInstance();
  //   setState((){
  //     _counter=sheardpreferences.getInt("count")??0;
  //   });
  //
  // }
  //
  // void removecounterfromsheardpreference()async{
  //   final sheardpreferences=await SharedPreferences.getInstance();
  //   final suscess=await sheardpreferences.remove("count");
  //   print(suscess);
  // }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(title: Text("SharedPreferences"), centerTitle: true),

        body: Center(
          child: Obx(
            () => Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text("Counter Value is =${controller.counter.value}"),
                SizedBox(height: 50),
                ElevatedButton(
                  onPressed: controller.incrementCounter,
                  child: Text("Click Me"),
                ),
                SizedBox(height: 20),
                ElevatedButton(
                  onPressed: controller.removefromsharedperference,
                  child: Text("Delete value"),
                ),
              ],
            ),
          ),
        ),

        // body: Center(
        //   child: Column(
        //     mainAxisAlignment: MainAxisAlignment.center,
        //     crossAxisAlignment: CrossAxisAlignment.center,
        //     children: [
        //       Text("Counter Value is =$_counter"),
        //       SizedBox(height: 50,),
        //       ElevatedButton(onPressed: _incrementCounter, child: Text("Click Me")),
        //       ElevatedButton(onPressed: removecounterfromsheardpreference, child: Text("Delete value")),
        //     ],
        //   ),
        // ),
      ),
    );
  }
}
