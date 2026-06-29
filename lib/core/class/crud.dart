import 'dart:convert';

import 'package:dartz/dartz.dart';
import 'package:bsys_hr_app/core/functions/checkinternetcon.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'statusrequest.dart';
import 'package:http/http.dart' as http;

class Crud {
  Future<Either<StatusRequest, Map>> postData(String linkUrl, Map data) async {
    // try {
    if (await checkInternetConnection()) {
      final Response response;
      try {
        response = await http
            .post(Uri.parse(linkUrl), body: data)
            .timeout(const Duration(seconds: 10));
      } catch (e) {
        debugPrint("$e");
        return const Left(StatusRequest.timeOutException);
      }

      if (response.statusCode == 200 || response.statusCode == 201) {
        Map responseBody = jsonDecode(response.body);
        return Right(responseBody);
      } else {
        return const Left(StatusRequest.serverfailure);
      }
    } else {
      return const Left(StatusRequest.offlinefailure);
    }
  }
}
