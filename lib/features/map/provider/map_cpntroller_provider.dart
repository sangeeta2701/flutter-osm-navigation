import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:latlong2/latlong.dart';
import 'package:open_street_map_app/core/utils/app_constants.dart';

final mapControllerProvider = Provider<MapController>((ref){
  final controller = MapController();
  ref.onDispose(controller.dispose);
  return controller;
});


final isSatelliteProvider = StateProvider<bool>((ref)=>false);


//helper to move camera 
extension MapCpntrollerX on MapController{
  void moveSmooth(LatLng center, {double zoom = AppConstants.defaultZoom}){
    move(center, zoom);
  }
}