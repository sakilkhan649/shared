import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CounterController extends GetxController {
  var counter = 0.obs;

  @override
  void onInit() {
    super.onInit();
    loadcounterfromsharedperference();
  }

  void incrementCounter() async {
    final prefs = await SharedPreferences.getInstance();
    counter.value++;
    prefs.setInt("count", counter.value);
  }

  void loadcounterfromsharedperference() async {
    final prefs = await SharedPreferences.getInstance();
    counter.value = prefs.getInt("count") ?? 0;
  }

  void removefromsharedperference() async {
    final prefs = await SharedPreferences.getInstance();
    final sucssec = await prefs.remove("count");
    print(sucssec);
    // await prefs.remove("count");
    // counter.value=0;
  }
}
