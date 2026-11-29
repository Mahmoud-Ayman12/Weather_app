import 'package:weather_app/network/network_search/search_model.dart';
import 'package:weather_app/network/network_search/wep_search.dart';

class RepoSearch {
  final WepSearch wepSearch;

  RepoSearch({required this.wepSearch});

  Future<List<SearchModel>> getSearchRuslts(String name) async {
    final search = await wepSearch.getCountrySearch(name);
    final List results = await search.data['results'] ?? [];
    return results.map((e) => SearchModel.fromJson(e)).toList();
  }
}
