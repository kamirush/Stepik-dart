import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:rick_and_morty_flutter_3/feature/data/models/person_model.dart';

void main() {
  const characterJson = {
    'id': 1,
    'name': 'Rick',
    'status': 'Alive',
    'species': 'Human',
    'type': '',
    'gender': 'Male',
    'image': '',
    'episode': <String>[],
    'created': '2017-11-04T18:48:46.250Z',
  };

  test('Accepts omitted and null location fields', () {
    final person =
        PersonModel.fromJson(const {...characterJson, 'location': null});

    expect(person.origin, isNull);
    expect(person.location, isNull);
  });

  test('Preserves known and missing locations through a cache round trip', () {
    final person = PersonModel.fromJson(const {
      ...characterJson,
      'origin': {'name': 'Earth', 'url': ''},
    });

    final fromCache = PersonModel.fromJson(jsonDecode(jsonEncode(person)));

    expect(fromCache.origin?.name, 'Earth');
    expect(fromCache.location, isNull);
  });
}
