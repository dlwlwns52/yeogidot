import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:geolocator/geolocator.dart';
import 'package:fms/save_location/save_currentlocation_viewmodel.dart';
import 'mocks/fake_spot_service.dart';
import 'mocks/fake_location_service.dart';

void main() {
  late FakeSpotService fakeSpotService;
  late FakeLocationService fakeLocationService;
  late SaveCurrentLocationViewModel viewModel;

  setUp(() {
    fakeSpotService = FakeSpotService();
    fakeLocationService = FakeLocationService();
    viewModel = SaveCurrentLocationViewModel(
      fakeSpotService,
      locationService: fakeLocationService,
    );
  });

  group('SaveCurrentLocationViewModel Tests', () {
    test('saveCurrentSpot 필수 값 누락 시 저장 안 함', () async {
      // Act
      await viewModel.saveCurrentSpot(placeName: '', memo: 'Memo');

      // Assert
      expect(fakeSpotService.addSpotCalled, false);
    });

    test('saveCurrentSpot 성공 시 저장 및 이미지 초기화', () async {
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

      viewModel.selectedImages = [File('path/to/img')];

      // Act
      await viewModel.saveCurrentSpot(placeName: 'My Spot', memo: 'Memo');

      // Assert
      expect(viewModel.isSaving, false);
      expect(viewModel.selectedImages, isEmpty);
      expect(fakeSpotService.addSpotCalled, true);
    });

    test('removeImageAt 이미지 삭제 확인', () {
      viewModel.selectedImages = [File('a'), File('b'), File('c')];
      viewModel.removeImageAt(1);
      expect(viewModel.selectedImages.length, 2);
      expect(viewModel.selectedImages[0].path, 'a');
      expect(viewModel.selectedImages[1].path, 'c');
    });
  });
}
