import 'package:flutter_test/flutter_test.dart';
import 'package:newflix/providers/video_provider.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  group('Pruebas en Provider', () {
    test('Prueba sobre un video', () async {
      final provider = VideoProvider();

      await Future.delayed(Duration.zero);

      expect(provider.isLoading, false);
      expect(provider.selectedVideo?.title, 'Perro y cascada');
    });
  });
}
