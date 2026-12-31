import 'package:flutter/material.dart';
import 'package:open_street_map_app/features/search/models/place_model.dart';

class SuggestionTile extends StatelessWidget {
  const SuggestionTile({super.key, required this.place, required this.onTap});
  final PlaceModel place;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    IconData _iconsForType(String? type){
      switch(type){
        case 'restaurant':
        case 'cafe':
          return Icons.restaurant_rounded;
        case 'hotel':
           return Icons.hotel_rounded;
        case 'hospital':
           return Icons.local_hospital_rounded;
        case 'school':
        case 'university':
           return Icons.school_rounded;
        case 'airport':
           return Icons.flight_rounded;
        default:
          return Icons.location_on_rounded;
      }
    }
    return ListTile(
      onTap: onTap,
      contentPadding: EdgeInsets.symmetric(horizontal: 14,vertical: 2),
      leading: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: Colors.blueAccent.withAlpha(25),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(_iconsForType(place.type),size: 18,color: Colors.blueAccent,),
      ),
      title: Text(place.shortName,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(fontSize: 14,fontWeight: FontWeight.w600),),

      subtitle: Text(place.displayName,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(
        fontSize: 12,
        color: Colors.grey.shade500
      ),),
    );
  }
}