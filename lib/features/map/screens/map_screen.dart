import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:latlong2/latlong.dart';
import 'package:open_street_map_app/core/utils/app_constants.dart';
import 'package:open_street_map_app/core/utils/sizedbox.dart';
import 'package:open_street_map_app/features/map/provider/location_provider.dart';
import 'package:open_street_map_app/features/map/provider/map_cpntroller_provider.dart';
import 'package:open_street_map_app/features/map/widgets/map_controls.dart';
import 'package:open_street_map_app/features/map/widgets/markers/user_location_marker.dart';
import 'package:open_street_map_app/features/search/widgets/search_bar_widget.dart';

class MapScreen extends ConsumerStatefulWidget {
  const MapScreen({super.key});

  @override
  ConsumerState<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends ConsumerState<MapScreen> {

static const LatLng _defaultCenter = LatLng(27.7172, 85.3240);
bool _mapReady = false;

void _onMapReady(){
  setState(() {
    _mapReady = true;
  });
  final pos = ref.read(locationProvider).position;
  if(pos != null){
    ref.read(mapControllerProvider).moveSmooth(pos,zoom: AppConstants.defaultZoom);
  }
}

  @override
  Widget build(BuildContext context) {
    final location = ref.watch(locationProvider);
    final isSatellite = ref.watch(isSatelliteProvider);
    final mapController = ref.watch(mapControllerProvider);


    //move camera once gps postion available
    ref.listen(locationProvider,(prev,next){
      if(!_mapReady) return;
      if(prev?.position == null && next.position != null){
        ref.read(mapControllerProvider).moveSmooth(next.position!, zoom: AppConstants.defaultZoom);
      }
    });
    return Scaffold(
      body: Stack(
        children: [
          //map
          FlutterMap(
            mapController: mapController,
            options: MapOptions(
              initialZoom: AppConstants.defaultZoom,
              initialCenter:location.position?? _defaultCenter,
              onMapReady: _onMapReady,
              interactionOptions:const InteractionOptions(
                flags: InteractiveFlag.all & ~InteractiveFlag.rotate
              )
            ),
            children: [
            TileLayer(
              maxZoom: 19,
              urlTemplate: isSatellite? AppConstants.sateliteTileUrl :AppConstants.osmTileUrl,
              userAgentPackageName: 'com.example.open_street_map_app',
            ),

            //markers
            MarkerLayer(markers: [
              //user location
              if(location.position != null)
              Marker(point: location.position!, 
              width: 50,
              height: 50,
              child: UserLocationMarker(heading: location.heading??0,),),

              //destination
              // if(destination != null && route.status != NavigationStatus.navigating)
              // Marker(point: destination.latLng, 
              // width: 50,
              // height: 70,
              // child: DestinationPinMarker()),

              //Animated navigation marker
              // if(route.animatedMarkerPos != null && route.status == NavigationStatus.navigating)
              // Marker(point: route.animatedMarkerPos!, 
              // height: 44,
              // width: 44,
              // child: NavigationMarker(
              //   bearing: route.animatedMarkerBearing ?? 0,
              // ))
            ],),
          ],),

          //search bar
          Positioned(
            top: MediaQuery.of(context).padding.top+12,
            left: 16,
            right: 16,
            child: const SearchBarWidget(),),



          //Buttons
          Positioned(
            right: 16,
            bottom: 200,
            child:const MapControls(),),

            //Error handler
            if(location.error != null)
            Positioned(
              top: MediaQuery.of(context).padding.top+80,
              left: 16,
              right: 16,
              child: Material(
                borderRadius: BorderRadius.circular(12),
                color: Colors.red,
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 16,
                  horizontal: 12),
                  child: Row(
                    children: [
                      const Icon(Icons.warning_rounded,color: Colors.white,),
                      width8,
                      Expanded(child: Text(location.error!,style: TextStyle(
                        color: Colors.white
                      ),))
                    ],
                  ),
                ),
              ))
        ],
      ),
    );
  }
}