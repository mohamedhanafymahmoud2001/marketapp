import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class Api {//https://teamhup.net/Markting/public/api/marketing
  String ip =
      "https://teamhup.net/Markting/public"; //https://mangamediaa.com/tawsel-hawe/public "http://192.168.1.3/laravel/tawsel-hawe/public";

  var stordata;
  TextEditingController phone= TextEditingController();
  TextEditingController sector = TextEditingController();
  TextEditingController city= TextEditingController();
  TextEditingController country= TextEditingController();
  Future StoreData() async {
    stordata = null;
    String uri = "$ip/api/marketing";
    try {
      var respons = await http.post(
        Uri.parse(uri),
        body: {
          
          "phone": phone.text,
          "sector": sector.text,
          "city": city.text,
          "country": country.text,
        },
        headers: {
          "lang": "ar", //languagebox.get("language")
        },
      );
      var responsbody = jsonDecode(respons.body);
      if (responsbody.isNotEmpty) {
        stordata = responsbody;
      } else {
        stordata = {'status': false, 'data': []};
      }
      print("sign in: ${responsbody}");
      print("sign in: ${responsbody}");
      print("sign in: ${responsbody}");
    } catch (e) {
      print(e);
    }
    return stordata;
  }
}
