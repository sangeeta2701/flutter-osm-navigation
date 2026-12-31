import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:open_street_map_app/features/map/provider/map_cpntroller_provider.dart';
import 'package:open_street_map_app/features/search/models/place_model.dart';
import 'package:open_street_map_app/features/search/provider/search_provider.dart';
import 'package:open_street_map_app/features/search/widgets/suggestion_tile.dart';

class SearchBarWidget extends ConsumerStatefulWidget {
  const SearchBarWidget({super.key});

  @override
  ConsumerState<SearchBarWidget> createState() => _SearchBarWidgetState();
}

class _SearchBarWidgetState extends ConsumerState<SearchBarWidget> {
  final _controller = TextEditingController();
  final _focus = FocusNode();
  Timer? _debounce;
  bool _showSuggestions = false;

  @override
  void dispose() {
    _controller.dispose();
    _focus.dispose();
    _debounce?.cancel();
    super.dispose();
  }

  void _onChnaged(String value) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 400), () {
      ref.read(serchQuaeryProvider.notifier).state = value;
      setState(() {
        _showSuggestions = value.length >= 3;
      });
    });
  }

  void _onSelectPlace(PlaceModel place) {
    _controller.text = place.shortName;
    _focus.unfocus();
    setState(() {
      _showSuggestions = false;
    });
    ref.read(selectePlaceProvider.notifier).state = place;

    final mapController = ref.read(mapControllerProvider);
    mapController.moveSmooth(place.latLng, zoom: 14);
  }

  void _clearSearch() {
    _controller.clear();
    ref.read(serchQuaeryProvider.notifier).state = '';
    ref.read(selectePlaceProvider.notifier).state = null;
    // ref.read(routeProvider.notifier).clearRoute();

    setState(() {
      _showSuggestions = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final suggestions = ref.watch(searchSuggestionProvider);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        //search field
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withAlpha(30),
                blurRadius: 12,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: TextField(
            controller: _controller,
            focusNode: _focus,
            onChanged: _onChnaged,
            decoration: InputDecoration(
              hintText: 'Search Destination....',
              hintStyle: TextStyle(color: Colors.grey.shade400),
              prefixIcon: const Icon(
                Icons.search_rounded,
                color: Colors.blueAccent,
              ),
              suffixIcon: _controller.text.isNotEmpty
                  ? IconButton(
                      onPressed: _clearSearch,
                      icon: Icon(Icons.close_rounded, color: Colors.grey),
                    )
                  : null,
              border: InputBorder.none,
              enabledBorder: InputBorder.none,
              focusedBorder: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 14,
              ),
            ),
          ),
        ),

        //suggestion dropdown
        if (_showSuggestions)
          Container(
            margin: EdgeInsets.only(top: 6),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withAlpha(5),
                  blurRadius: 12,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: suggestions.when(
              data: (places){
                if(places.isEmpty){
                  return const Padding(padding: EdgeInsets.all(4),
                  child: Text('No results found',style: TextStyle(
                    color: Colors.grey
                  ),),);
                }
                return ListView.separated(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  padding: EdgeInsets.symmetric(vertical: 6),
                  itemBuilder: (context,index){
                    final place = places[index];
                    return SuggestionTile(
                      place: place,
                      onTap: ()=> _onSelectPlace(place)
                    ).animate().fadeIn(duration: 200.ms, delay: (index*40).ms)
                    .slideY(begin:0.1,end:0);
                  }, 
                  separatorBuilder: (buildContext,ints){
                    return Divider(
                      height: 1,
                      indent: 52,
                      color: Colors.grey.shade100,
                    );
                  }, itemCount: places.length);
              },
              
              error: (buildContext, ints) => const Padding(
                padding: EdgeInsetsGeometry.all(12),
                child: Text("Search Failed. Try Again."),
              ),
              loading: () => const Padding(
                padding: EdgeInsets.all(16),
                child: Center(
                  child: SizedBox(
                    width: 24,
                    height: 24,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
