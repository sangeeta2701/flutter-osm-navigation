import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:open_street_map_app/core/utils/sizedbox.dart';
import 'package:open_street_map_app/features/map/provider/location_provider.dart';
import 'package:open_street_map_app/features/map/provider/map_cpntroller_provider.dart';
import 'package:open_street_map_app/features/map/widgets/control_button.dart';

class MapControls extends ConsumerWidget{
  const MapControls({super.key});


  @override
  Widget build(BuildContext context, WidgetRef ref) {
   final isSatellite = ref.watch(isSatelliteProvider);

   return Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      ControlButton(
        icon: isSatellite? Icons.map_rounded: Icons.satellite_alt_outlined,
        tooltip: isSatellite? 'Street map' : 'Satellite',
        onTap: ()=> ref.read(isSatelliteProvider.notifier).state = !isSatellite
      ),
      height8,
      ControlButton(
        icon: Icons.my_location_rounded,
        tooltip:'My Location',
        color: Colors.blueAccent,
        onTap: (){
          final pos = ref.read(locationProvider).position;
          if(pos != null){
            ref.read(mapControllerProvider).moveSmooth(pos);
          }
        }
      ),

    ],
   );
  }

}