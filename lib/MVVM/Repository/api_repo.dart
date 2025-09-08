import 'package:pixel_api_mvvm/MVVM/Models/pixel_apiModel.dart';
import 'package:pixel_api_mvvm/MVVM/Services/api_services.dart';
import 'package:pixel_api_mvvm/Resources/App_url/api_urls.dart';

class ApiRepo {
  final ApiServices _apiServices;
  ApiRepo._intrerval(this._apiServices);

  static final ApiRepo _instance = ApiRepo._intrerval(ApiServices());
  factory ApiRepo() {
    return _instance;
  }

  // const ApiRepo({required ApiServices apiServices})
  //   : _apiServices = apiServices;

  Future<PixelAPiModel> fetchData({int page = 1}) async {
    final url = ApiUrls.baseUrl + page.toString();

    final data = await _apiServices.parseData(url, ApiUrls.apiKey);
    return PixelAPiModel.fromJson(data as Map<String, dynamic>);
  }

  //! if return type is a List than
  // Future<List<PixelAPiModel>> fetchData2() async {
  //   final data = _apiServices.parseData(ApiUrls.apiKey);

  //   return (data as List)
  //       .map((event) => PixelAPiModel.fromJson(data as Map<String, dynamic>))
  //       .toList();
  // }
}


/*   map() kya karta hai?

.map() ek higher-order function hai jo ek list ke har element ko transform (badal) karta hai.

Ye naya Iterable return karta hai (jo baad me .toList() karke List ban jata hai).

Matlab: Input list ke har item ko dusre type me badal sakte ho.

🔹 Tumhara case (API → Model)

API se tumhe List of JSON objects aata hai:

[
  {"id": 1, "name": "Saad"},
  {"id": 2, "name": "Ali"}
]


Service se ye aaya Dart me:

[
  {"id": 1, "name": "Saad"},
  {"id": 2, "name": "Ali"}
]


Ye List<Map<String, dynamic>> hai.

Repository Code:
return (data as List)
    .map((event) => PixelAPiModel.fromJson(event as Map<String, dynamic>))
    .toList();


Yahan kya ho raha hai?

data as List → ensure kiya ki data ek List hai.

.map((event) => PixelAPiModel.fromJson(event))

Har event ek Map<String, dynamic> hai.

Usko model banaya → PixelAPiModel.

.toList() → Iterable ko proper List<PixelAPiModel> me badal diya.

🔹 Behind the Scenes

Dart .map() ko internally loop ki tarah implement karta hai:

Yeh code:

final models = data.map((event) => PixelAPiModel.fromJson(event)).toList();


Internally equal hai:

List<PixelAPiModel> models = [];
for (var event in data) {
  models.add(PixelAPiModel.fromJson(event));
}


Toh .map() ka matlab hai:
👉 ek short aur readable way to convert ek collection se doosri collection me.

🔹 .map() use kyu karte hain?

Code short aur readable hota hai (loops likhne ki zarurat nahi).

Functional programming style deta hai → safer, less error prone.

Chain karna easy hota hai → .map().where().toList() etc.

🔹 Example (samajhne ke liye)
List<int> numbers = [1, 2, 3];

// Normal loop
List<int> doubled = [];
for (var n in numbers) {
  doubled.add(n * 2);
}

// Map style
List<int> doubled2 = numbers.map((n) => n * 2).toList();

print(doubled2); // [2, 4, 6]


✅ Tumhare code me .map() ka maksad hai:
"Har ek JSON object ko Dart Model object me convert karna."

Kya tum chahte ho mai tumhare liye ek diagram bana dun jisme dikhau:
API JSON → .map() → Model List step by step arrows ke sath?*/