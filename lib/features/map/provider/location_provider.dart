import 'dart:async';

import 'package:flutter_riverpod/legacy.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';
import 'package:open_street_map_app/features/map/models/location_state.dart';

class LocationNotifier extends StateNotifier<LocationState>{
  StreamSubscription<Position>? _sub;

  LocationNotifier(): super((LocationState(isLoading: true))){
    _init();
  }

  Future<void> _init()async{
    final permission = await _checkPermission();
    if(!permission){
      state = state.copyWith(
        isLoading: false,
        error: 'Location permission denied.'
      );
      return;
    }
    try{
      final pos = await Geolocator.getCurrentPosition(
        locationSettings: LocationSettings(
          accuracy: LocationAccuracy.high
        )
      );
      state = state.copyWith(
        position: LatLng(pos.latitude, pos.longitude),
        heading: pos.heading,
        speed: pos.speed,
        isLoading: false
      );
      _startStream();
    }catch(e){
      state = state.copyWith(
        isLoading: false,
        error: e.toString()
      );
    }
  }

  void _startStream(){
    _sub = Geolocator.getPositionStream(
      locationSettings: LocationSettings(
        accuracy: LocationAccuracy.high,
        distanceFilter: 5 //update every 5 meter
      )
    ).listen((pos){
      state = state.copyWith(
        position: LatLng(pos.latitude, pos.longitude),
        heading: pos.heading,
        speed: pos.speed,
      );
    });
  }

  //user permission funcn

  Future<bool> _checkPermission()async{
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if(!serviceEnabled) return false;
     LocationPermission permission = await Geolocator.checkPermission();

     //when permission is not requested/not denied(first time call)
     if(permission == LocationPermission.denied){
      //if the request is in progress
      try{
        permission = await Geolocator.requestPermission();
      }on PermissionRequestInProgressException{
        // wait and then check the in-progress request
        await Future.delayed(Duration(milliseconds: 500));
        permission = await Geolocator.checkPermission();
      }
     }
     return permission == LocationPermission.whileInUse ||
     permission == LocationPermission.always;

  }

  @override
  void dispose() {
    _sub?.cancel();
    super.dispose();
  }
}

final locationProvider = StateNotifierProvider<LocationNotifier,LocationState>(
  (ref)=>LocationNotifier(),
);