import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:open_street_map_app/core/utils/app_constants.dart';
import 'package:open_street_map_app/features/search/models/place_model.dart';

final dioProvider = Provider<Dio>((ref){
  return Dio(
    BaseOptions(
      baseUrl: AppConstants.nominatimBaseUrl,
      headers: {'User-Agent': 'OsmFlutterApp/1.0'},
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
    )
  );
});

//-----------Search Quaery
final serchQuaeryProvider = StateProvider<String>((ref)=>'');

//Autocomplete suggestion---------

final searchSuggestionProvider = FutureProvider.autoDispose<List<PlaceModel>>(
  (ref)async {
    final query = ref.watch(serchQuaeryProvider);
    if(query.trim().length<3) return[];

    final dio = ref.watch(dioProvider);
    try{
      final response = await dio.get('/search',
      queryParameters: {
        'q': query,
        'format': 'json',
        'limit': 5,
        'addressDetails': 1
      });
      final List data = response.data as List;
      return data.map((e)=>PlaceModel.fromJson(e as Map<String,dynamic>)).toList();
    }on DioException{
      return [];
    }
  }
);

final selectePlaceProvider = StateProvider<PlaceModel?>((ref)=>null);