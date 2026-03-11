import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
import 'package:newflix/models/video.dart';
import 'package:newflix/services/data_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  group('DataService.loadVideosFromJson', () {
    test('carga videos desde un string JSON', () async {
      final String fakeJson = json.encode([
        {'title': 'One', 'gallery': [], 'videopath': 'p1', 'description': 'd1'},
      ]);

      final List<Video> videos = await DataService.loadVideosFromJson(
        jsonString: fakeJson,
      );

      expect(videos, isA<List<Video>>());
      expect(videos.length, 1);
      expect(videos.first.title, 'One');
      expect(videos.first.videopath, 'p1');
    });

    test('Probar una lista vacia', () async {
      const String listaVacia = '[]';

      List<Video> videos = await DataService.loadVideosFromJson(jsonString: listaVacia);
      expect(videos, isA<List<Video>>());
      expect(videos, isEmpty);
      expect(videos, []);
    });
  });
}
