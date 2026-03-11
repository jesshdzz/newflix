import 'package:flutter_test/flutter_test.dart';
import 'package:newflix/models/video.dart';

void main() {
  group('Video model test', () {
    test('fromJson convertir a un mapa valido', () {
      final json = {
        'title': 'Test video',
        'gallery': ['img1.jpg', 'img2.jpg'],
        'videopath': 'assets/videos/test.mp4',
        'description': 'Test description'
      };

      final video = Video.fromJson(json);
      
      expect(video.title, 'Test video');
      expect(video.gallery, ['img1.jpg', 'img2.jpg']);
      expect(video.videopath, 'assets/videos/test.mp4');
      expect(video.description, 'Test description');
    });

    test('fromJson genera throw exception si no hay campos completos', () {
      final json = {
        'title': 'Test video',
        'gallery': ['img1.jpg', 'img2.jpg'],
        'videopath': 'assets/videos/test.mp4',
      };

      expect(() => Video.fromJson(json), throwsA(isA<TypeError>()));
    });
  });
}