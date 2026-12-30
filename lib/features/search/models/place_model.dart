// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:latlong2/latlong.dart';

class PlaceModel {
  final String displayName;
  final String shortName;
  final LatLng latLng;
  final String? type;
  final String? icon;

  PlaceModel({
  required this.displayName, 
  required this.shortName, 
  required this.latLng, 
  this.type, 
  this.icon});

  

  factory PlaceModel.fromJson(Map<String,dynamic> json){
    return PlaceModel(displayName: json['displayName'] as String,
     shortName:_extractShortName (json['displayName'] as String), 
     latLng: LatLng(double.parse(json['lat'] as String), double.parse(json['lob'] as String)),
     type: json['type'] as String?,
     icon: json['icon'] as String?,
     );
  }

  static String _extractShortName(String displayName){
    final parts = displayName.split(',');
    return parts.length >= 2 
    ? '${parts[0].trim()}, ${parts[1].trim()}'
    : parts[0].trim();
  }
}
