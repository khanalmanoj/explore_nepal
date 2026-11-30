import '../../domain/models/destination.dart';
import '../services/nepal_catalog_service.dart';

class DestinationRepository {
  DestinationRepository({required this._catalogService});

  final NepalCatalogService _catalogService;
  List<Destination>? _cachedDestinations;

  List<Destination> getDestinations() {
    _cachedDestinations ??=
        List.unmodifiable(_catalogService.fetchDestinations());
    return _cachedDestinations!;
  }

  Destination? getDestinationById(String id) {
    for (final dest in getDestinations()) {
      if (dest.id == id) return dest;
    }
    return null;
  }
}
