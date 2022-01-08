import 'dart:convert';
import 'dart:io';

import 'package:firebase_storage/firebase_storage.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:http/http.dart' as http;

class EmailServices {

  static Future createEmail(String email) async {
    var client = http.Client();
    try {
      print(email);
      var request = http.MultipartRequest(
          'POST',
          Uri(
              userInfo: 'api:key-1ae598ee710c12e3ffb99a0ae509867e',
              scheme: 'https',
              host: 'api.mailgun.net',
              path: '/v3/sandboxb7a695b998c4408093ab41ee8474b66d.mailgun.org/messages'));

      request.fields['subject'] = 'yes thats a bingo';
      request.fields['text'] = 'cmon test';
      //request.fields['html'] = '';
      request.fields['from'] = "Excited User <mailgun@YOUR_DOMAIN_NAME>";
      request.fields['to'] = email;

      var response = await client.send(request);
      var responseBody = await response.stream.bytesToString();
      var jsonBody = jsonDecode(responseBody);
      var message = jsonBody['message'] ?? '';
      if (response.statusCode != HttpStatus.ok) {
        print('err');
      }
      print(jsonBody);
      //return SendResponse(status: SendResponseStatus.QUEUED, message: message);
    } catch (e) {
      print('another err');
      print(e);
      // return SendResponse(
      //     status: SendResponseStatus.FAIL, message: e.toString());
    } finally {
      print('close');
      client.close();
    }
  }
}