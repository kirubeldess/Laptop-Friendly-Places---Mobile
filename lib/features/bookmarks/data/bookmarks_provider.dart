import 'package:flutter/foundation.dart';
import 'package:laptop_finder_mobile/features/map/domain/entities/place_entity.dart';

class BookmarksProvider with ChangeNotifier {
  static final BookmarksProvider _instance = BookmarksProvider._internal();
  factory BookmarksProvider() => _instance;
  BookmarksProvider._internal();

  final List<PlaceEntity> _bookmarkedPlaces = [];

  List<PlaceEntity> get bookmarkedPlaces => _bookmarkedPlaces;

  void addBookmark(PlaceEntity place) {
    if (!_bookmarkedPlaces.contains(place)) {
      _bookmarkedPlaces.add(place);
      notifyListeners();
    }
  }

  void removeBookmark(PlaceEntity place) {
    _bookmarkedPlaces.remove(place);
    notifyListeners();
  }

  bool isBookmarked(PlaceEntity place) {
    return _bookmarkedPlaces.contains(place);
  }
}