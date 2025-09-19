import 'dart:convert';

class RecordLocationBody {
  String? token;
  double longitude;
  double latitude;
  String location;

  RecordLocationBody({this.token,required this.longitude,required this.latitude,required this.location});

  factory RecordLocationBody.fromJson(Map<String, dynamic> json) => RecordLocationBody(
      token : json['token'],
      longitude : json['longitude'].toDouble(),
      latitude : json['latitude'].toDouble(),
      location : json['location']
  );

  Map<String, dynamic> toJson() => {
    "token" : token,
    "longitude" : longitude.toDouble(),
    "latitude" : latitude.toDouble(),
    "location" : location
  };
}
