import 'package:flutter_test/flutter_test.dart';
import 'package:fms/Module/db/hive_model.dart';

void main() {
  group('Spot Model Tests', () {
    test('Spot 객체 생성 및 필드 값 확인', () {
      // Arrange
      final now = DateTime.now();

      // Act
      final spot = Spot(
        placeName: 'Test Place',
        memo: 'Test Memo',
        imagePath: ['/path/1', '/path/2'],
        createdAt: now,
        latitude: 37.123,
        longitude: 127.456,
      );

      // Assert
      expect(spot.placeName, 'Test Place');
      expect(spot.memo, 'Test Memo');
      expect(spot.imagePath?.length, 2);
      expect(spot.latitude, 37.123);
      expect(spot.longitude, 127.456);
      expect(spot.createdAt, now);
    });
  });
}
