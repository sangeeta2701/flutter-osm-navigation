// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:latlong2/latlong.dart';

enum NavigationStatus { idle, loading, ready, navigating, arrived }

class RouteState {
  final List<LatLng> routePoints;
  final LatLng? animatedMarkerPos;
  final double? animatedMarkerBearing;
  final NavigationStatus status;
  final double? distanceMeter;
  final double? durationSeconds;
  final int currentSegmentIndex;
  final String? error;

  RouteState({
    this.routePoints = const [],
    this.animatedMarkerPos,
    this.animatedMarkerBearing,
    this.status = NavigationStatus.idle,
    this.distanceMeter,
    this.durationSeconds,
    this.currentSegmentIndex = 0,
    this.error,
  });

  RouteState copyWith({
    List<LatLng>? routePoints,
    LatLng? animatedMarkerPos,
    double? animatedMarkerBearing,
    NavigationStatus? status,
    double? distanceMeter,
    double? durationSeconds,
    int? currentSegmentIndex,
    String? error,
  }) {
    return RouteState(
      routePoints: routePoints ?? this.routePoints,
      animatedMarkerPos: animatedMarkerPos ?? this.animatedMarkerPos,
      animatedMarkerBearing:
          animatedMarkerBearing ?? this.animatedMarkerBearing,
      status: status ?? this.status,
      distanceMeter: distanceMeter ?? this.distanceMeter,
      durationSeconds: durationSeconds ?? this.durationSeconds,
      currentSegmentIndex: currentSegmentIndex ?? this.currentSegmentIndex,
      error: error ?? this.error,
    );
  }
}
