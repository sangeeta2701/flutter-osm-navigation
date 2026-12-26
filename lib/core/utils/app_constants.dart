
class AppConstants {

  //route api
  static const String osmBaseUrl = 'https://router.project-osrm.org/route/v1/driving';

  //search api
  static const String nominatimBaseUrl = 'https://nominatim.openstreetmap.org';


  //default map tile
  static const String osmTileUrl = 'https://tile.openstreetmap.org/{z}/{x}/{y}.png';

  //satelite tile
  static const String sateliteTileUrl = 'https://server.arcgisonline.com/ArcGIS/rest/services/World_Imagery/MapServer/tile/{z}/{y}/{x}';


  //animation durations
  static const Duration markerAnimDuration = Duration(milliseconds: 50);
  static const Duration cameraAnimDuration = Duration(milliseconds: 600);
  static const Duration routeDrawDuration = Duration(milliseconds: 1200);


  //Marker animation
  static const int markerAnimSteps = 200;

  static const double defaultZoom = 15.0;
  static const double routeZoom = 13.0;

}