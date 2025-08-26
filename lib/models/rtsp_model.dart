// ignore_for_file: non_constant_identifier_names

import 'dart:convert';

RtspModel RtspModelFromJson(String str) => RtspModel.fromJson(json.decode(str));

String RtspModelToJson(RtspModel data) => json.encode(data.toJson());

class RtspModel {
  String tenlop;
  String rtsp;

  RtspModel({
    required this.tenlop,
    required this.rtsp,
  });

  factory RtspModel.fromJson(Map<String, dynamic> json) => RtspModel(
        tenlop: json["tenlop"],
        rtsp: json["rtsp"],
      );

  Map<String, dynamic> toJson() => {
        "tenlop": tenlop,
        "rtsp": rtsp,
      };
}
