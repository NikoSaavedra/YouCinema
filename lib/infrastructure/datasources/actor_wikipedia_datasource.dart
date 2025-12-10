import 'dart:convert';

import 'package:http/http.dart' as http;

class ActorsApi {
  static Future<String> searchActorPageId(String actorName) async {
    final searchUrl =
        'https://en.wikipedia.org/w/api.php?action=query&format=json&list=search&srsearch=$actorName';

    final response = await http.get(Uri.parse(searchUrl));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final searchResults = data['query']['search'];

      if (searchResults.isNotEmpty) {
        final firstResult = searchResults[0];
        final pageId = firstResult['pageid'];
        return pageId.toString();
      } else {
        throw 'No information found for the actor on Wikipedia';
      }
    } else {
      throw 'Error retrieving actor data from Wikipedia';
    }
  }
}
