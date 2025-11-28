import 'dart:async';
import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:tax/helper/global.dart';
import 'package:tax/helper/shared_preferences.dart';
import 'package:tax/screens/home_screen.dart';

class LoginController extends GetxController {
  TextEditingController emailController =
      TextEditingController(text: 'jatinder@gmail.com');
  TextEditingController nameController = TextEditingController();

  TextEditingController passwordController =
      TextEditingController(text: '123456');

  var isLoading = false.obs;

  var taskData=[].obs;

  Future login(auto) async {
    String email = emailController.text ?? '';
    String password = passwordController.text ?? '';

    if (auto) {
      email = await sharedPref.readString(SharedPrefKeys.EMAIL);
      password = await sharedPref.readString(SharedPrefKeys.PASSWORD);
    }

    if (email.isEmpty) {
      Fluttertoast.showToast(msg: 'Please Enter Valid Email ID..');
      return;
    }
    if (password.isEmpty) {
      Fluttertoast.showToast(msg: 'Please Enter Password..');
      return;
    }

    isLoading.value = true;
    try {
      EasyLoading.show(status: 'Please wait...');

      Map map = {};

      map[PASSWORD] = password;
      map[EMAIL] = email;
      map[TOKEN]=globalDeviceToken;

      print(map);

      Uri url = Uri.parse(LOGIN);

      print(url.toString());
      final res = await http.post(url, body: map);

      isLoading.value = false;

      var response = json.decode(res.body);

      print(response.toString());

      Fluttertoast.showToast(msg: response[MESSAGE]);
      if (response['error']) {
        return;
      } else {
        Map user = {};

        user[ID] = response[DATA][ID];
        user[NAME] = response[DATA][NAME];
        user[EMAIL] = response[DATA][EMAIL];

        await sharedPref.saveBool(SharedPrefKeys.LOGGED_IN, true);

        await sharedPref.saveString(SharedPrefKeys.EMAIL, email);
        await sharedPref.saveString(SharedPrefKeys.PASSWORD, password);
        await sharedPref.saveString(SharedPrefKeys.USER_BOX, json.encode(user));
        Get.offAll(() => const HomeScreen());
      }
    } catch (e) {
        print(e);
    } finally {
      EasyLoading.dismiss();
    }
  }

  Future getProjectList(id) async {

    try {
      EasyLoading.show(status: 'Please wait...');

      Map map = {};

      Uri url = Uri.parse(PROJECT_LIST + id);

      print(url.toString());
      final res = await http.get(url);



      var response = json.decode(res.body);

      print(response.toString());

      if (response['error']) {
        Fluttertoast.showToast(msg: response[MESSAGE]);
        return;
      } else {
        return response;
      }
    } catch (e) {
      print(e);
      return Future.value();
    } finally {
      EasyLoading.dismiss();
    }
  }

  Future getProjectProgress(id) async {
    isLoading.value = true;
    try {
      // EasyLoading.show(status: 'Please wait...');

      Map map = {};

      Uri url = Uri.parse(PROJECT_PROGRESS + id);

      print(url.toString());
      final res = await http.get(url);

      isLoading.value = false;

      var response = json.decode(res.body);

      print(response.toString());

      if (response['error']) {
        Fluttertoast.showToast(msg: response[MESSAGE]);
        return;
      } else {
        return response;
      }
    } catch (e) {
      print(e);
      return Future.value();
    } finally {
      //EasyLoading.dismiss();
    }
  }

  Future<Map<String, dynamic>?> getMilestoneTypes(String id) async {

    try {
      EasyLoading.show(status: 'Please wait...');

      Uri url = Uri.parse(PROJECT_MILESTONES_TYPE + id);
      print(url.toString());

      final res = await http.get(url);



      if (res.statusCode == 200) {
        var response = json.decode(res.body);

        print(response.toString());

        if (response['error'] == true) {
          Fluttertoast.showToast(msg: response[MESSAGE]);
          return null; // Return null in case of error
        } else {
          return response;
        }
      } else {
        Fluttertoast.showToast(msg: 'Failed to fetch data.');
        return null;
      }
    } catch (e) {
      print('Error: $e');
      Fluttertoast.showToast(msg: 'Something went wrong.');
      return null;
    } finally {
      EasyLoading.dismiss();
    }
  }

  Future<Map<String, dynamic>?> getMilestone(String id,String mileStoneId) async {

    try {
      EasyLoading.show(status: 'Please wait...');

      Uri url = Uri.parse(PROJECT_MILESTONES + id+'/${mileStoneId}');

      print(url.toString());

      final res = await http.get(url);



      if (res.statusCode == 200) {
        var response = json.decode(res.body);

        print(response.toString());

        if (response['error'] == true) {
          Fluttertoast.showToast(msg: response[MESSAGE]);
          return null; // Return null in case of error
        } else {
          return response;
        }
      } else {
        Fluttertoast.showToast(msg: 'Failed to fetch data.');
        return null;
      }
    } catch (e) {
      print('Error: $e');
      Fluttertoast.showToast(msg: 'Something went wrong.');
      return null;
    } finally {
      EasyLoading.dismiss();
    }
  }

  Future<Map<String, dynamic>?> getTasks(String milestoneID,String projectId) async {

    try {
      EasyLoading.show(status: 'Please wait...');

      Uri url = Uri.parse(TASKS + milestoneID+'/'+projectId);
      //Uri url = Uri.parse(TASKS + '21'+'/'+'36');
      print(url.toString());

      final res = await http.get(url);



      if (res.statusCode == 200) {
        var response = json.decode(res.body);

        print(response.toString());

        if (response['error'] == true) {
          Fluttertoast.showToast(msg: response[MESSAGE]);
          return null; // Return null in case of error
        } else {
          return response;
        }
      } else {
        Fluttertoast.showToast(msg: 'Failed to fetch data.');
        return null;
      }
    } catch (e) {
      print('Error: $e');
      Fluttertoast.showToast(msg: 'Something went wrong.');
      return null;
    } finally {
      EasyLoading.dismiss();
    }
  }

  Future<Map<String, dynamic>?> getProjectMedia(String projectId) async {

    try {
      EasyLoading.show(status: 'Please wait...');

      //Uri url = Uri.parse(TASKS + milestoneID+'/'+projectId);
      Uri url = Uri.parse(PROJECT_MEDIA+'36');
      print(url.toString());

      final res = await http.get(url);



      if (res.statusCode == 200) {
        var response = json.decode(res.body);

        print(response.toString());

        if (response['error'] == true) {
          Fluttertoast.showToast(msg: response[MESSAGE]);
          return null; // Return null in case of error
        } else {
          return response;
        }
      } else {
        Fluttertoast.showToast(msg: 'Failed to fetch data.');
        return null;
      }
    } catch (e) {
      print('Error: $e');
      Fluttertoast.showToast(msg: 'Something went wrong.');
      return null;
    } finally {
      EasyLoading.dismiss();
    }
  }
}
