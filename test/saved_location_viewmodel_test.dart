import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:geolocator/geolocator.dart';
import 'package:fms/saved_location/saved_location_viewmodel.dart';
import 'package:fms/Module/db/hive_model.dart';
import 'package:fms/l10n/app_localizations.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'mocks/fake_spot_service.dart';
import 'mocks/fake_location_service.dart';

void main() {
  late FakeSpotService fakeSpotService;
  late FakeLocationService fakeLocationService;
  late SavedLocationViewmodel viewModel;

  setUp(() {
    fakeSpotService = FakeSpotService();
    fakeLocationService = FakeLocationService();

    viewModel = SavedLocationViewmodel(
      fakeSpotService,
      locationService: fakeLocationService,
    );
  });

  group('SavedLocationViewmodel Tests', () {
    test('getCurrentPosition 성공 시 currentPosition 업데이트', () async {
      // Arrange
      final dummyPosition = Position(
        longitude: 127.0,
        latitude: 37.0,
        timestamp: DateTime.now(),
        accuracy: 0,
        altitude: 0,
        heading: 0,
        speed: 0,
        speedAccuracy: 0,
        altitudeAccuracy: 0,
        headingAccuracy: 0,
      );
      fakeLocationService.setMockPosition(dummyPosition);

      // Act
      await viewModel.getCurrentPosition();

      // Assert
      expect(viewModel.currentPosition, dummyPosition);
    });

    test('getCurrentPosition 실패 시 에러 처리', () async {
      // Arrange
      fakeLocationService.setShouldThrow(true);

      // Act
      await viewModel.getCurrentPosition();

      // Assert
      expect(viewModel.currentPosition, null);
    });

    testWidgets('calculateDistance 거리 계산 로직 확인', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: const [Locale('ko')],
          home: Container(),
        ),
      );
      final context = tester.element(find.byType(Container));

      // 1. 현재 위치가 없을 때
      viewModel.currentPosition = null;
      var result = viewModel.calculateDistance(
        context,
        Spot(
          placeName: 'Spot',
          memo: '',
          imagePath: [],
          createdAt: DateTime.now(),
          latitude: 37.0,
          longitude: 127.0,
        ),
      );
      expect(result.isNotEmpty, true);

      // 2. 1km 미만
      viewModel.currentPosition = Position(
        longitude: 127.0,
        latitude: 37.000,
        timestamp: DateTime.now(),
        accuracy: 0,
        altitude: 0,
        heading: 0,
        speed: 0,
        speedAccuracy: 0,
        altitudeAccuracy: 0,
        headingAccuracy: 0,
      );

      // 37.005도 차이 = 약 555m
      final nearSpot = Spot(
        placeName: 'Near',
        memo: '',
        imagePath: [],
        createdAt: DateTime.now(),
        latitude: 37.005,
        longitude: 127.0,
      );

      // calculateDistance 내부에서 Geolocator를 사용하므로 실제 계산됨
      final nearResult = viewModel.calculateDistance(context, nearSpot);
      // 'm' 단위 포함 여부 확인
      expect(nearResult.contains('m') && !nearResult.contains('km'), true);

      // 3. 1km 이상
      final farSpot = Spot(
        placeName: 'Far',
        memo: '',
        imagePath: [],
        createdAt: DateTime.now(),
        latitude: 37.1,
        longitude: 127.0,
      );

      final farResult = viewModel.calculateDistance(context, farSpot);
      expect(farResult.contains('km'), true);
    });
  });
}
