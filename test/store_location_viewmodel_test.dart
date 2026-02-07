import 'package:flutter_test/flutter_test.dart';
import 'package:fms/store_location_viewmodel.dart';
import 'package:fms/Module/db/hive_model.dart';
import 'mocks/fake_spot_service.dart';

void main() {
  late FakeSpotService fakeSpotService;
  late StoreLocationViewmodel viewModel;

  setUp(() {
    fakeSpotService = FakeSpotService();
    viewModel = StoreLocationViewmodel(fakeSpotService);
  });

  group('StoreLocationViewmodel Tests', () {
    test('초기 상태 확인', () {
      expect(viewModel.isLoading, false);
      expect(viewModel.spots, isEmpty);
      expect(viewModel.error, null);
    });

    test('loadSpots 성공 시 spots 리스트 업데이트 확인', () async {
      // Arrange
      final dummySpots = [
        Spot(
          placeName: 'Test Place',
          memo: 'Memo',
          imagePath: [],
          createdAt: DateTime.now(),
          latitude: 37.5,
          longitude: 127.0,
        ),
      ];
      fakeSpotService.setSpots(dummySpots);

      // Act
      await viewModel.loadSpots();

      // Assert
      expect(viewModel.isLoading, false);
      expect(viewModel.spots.length, 1);
      expect(viewModel.spots.first.placeName, 'Test Place');
      expect(viewModel.error, null);
    });

    test('removeCurrentSpot 성공 시 리스트에서 제거 확인', () async {
      // Arrange
      final spot = Spot(
        placeName: 'To Delete',
        memo: 'Memo',
        imagePath: [],
        createdAt: DateTime.now(),
        latitude: 37.5,
        longitude: 127.0,
      );
      // ViewModel에 직접 주입하거나, Service를 통해 로드하게 함
      // 여기서는 ViewModel.spots를 직접 세팅할 수 있다면 편하지만,
      // ViewModel 내부 로직을 통해 로드하는 것이 정석.
      fakeSpotService.setSpots([spot]);
      await viewModel.loadSpots(); // 초기 데이터 로드

      // Act
      await viewModel.removeCurrentSpot(index: 0);

      // Assert
      expect(viewModel.spots, isEmpty);
      expect(fakeSpotService.deleteSpotCalled, true);
    });
  });
}
