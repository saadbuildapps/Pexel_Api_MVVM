import 'package:get/get.dart';
import 'package:pixel_api_mvvm/MVVM/Models/pixel_apiModel.dart';
import 'package:pixel_api_mvvm/MVVM/Repository/api_repo.dart';

class HomeViewmodel extends GetxController {
  final ApiRepo _apiRepo;
  HomeViewmodel({required ApiRepo apiRepo}) : _apiRepo = apiRepo;

  var isloading = true.obs;
  var apiData = Rxn<PixelAPiModel>();
  var photosList = <Photos>[].obs;
  var favorites = <Photos>[].obs; // ✅ Favorite photos
  int currentPage = 1;
  bool isLastPage = false; // ✅ stop loading if no more data

  @override
  void onInit() {
    super.onInit();
    getApiData();
  }

  /// ✅ Fetch data (with refresh & pagination)
  Future getApiData({bool isRefresh = false}) async {
    try {
      if (isRefresh) {
        currentPage = 1;
        isLastPage = false;
        photosList.clear();
      }

      isloading.value = true;
      final data = await _apiRepo.fetchData(page: currentPage);

      if (data.photos == null || data.photos!.isEmpty) {
        isLastPage = true;
      } else {
        apiData.value = data;
        photosList.addAll(data.photos!);
        currentPage++;
      }
    } catch (e) {
      Get.snackbar('Error', e.toString(), snackPosition: SnackPosition.BOTTOM);
    } finally {
      isloading.value = false;
    }
  }

  /// ✅ Add/remove favorite
  void toggleFavorite(Photos photo) {
    if (favorites.contains(photo)) {
      favorites.remove(photo);
    } else {
      favorites.add(photo);
    }
  }

  bool isFavorite(Photos photo) => favorites.contains(photo);
}
