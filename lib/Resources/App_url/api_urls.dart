// class ApiUrls {
//   // static const String baseUrl =
//   //     'https://api.pexels.com/v1/search?query=nature/&per_page=5&page=1';

//   // // Your API key (replace with your actual key from Pexels dashboard)
//   // static const String apiKey =
//   //     '6J7vqce26WHBgcQcFE9mDaBgtMDpV4cgLlEAnRBlfDMvSRWwskYV7oun';

//   static const String baseUrl = "https://api.pexels.com/v1/search?nature/&per_page=5&page=";

//   static const int perPage = 10;
//   static const String apiKey =
//       '6J7vqce26WHBgcQcFE9mDaBgtMDpV4cgLlEAnRBlfDMvSRWwskYV7oun';
// }



class ApiUrls {
  static const String baseUrl =
      "https://api.pexels.com/v1/search?query=nature&per_page=$perPage&page=";

  static const int perPage = 10;

  static const String apiKey =
      "6J7vqce26WHBgcQcFE9mDaBgtMDpV4cgLlEAnRBlfDMvSRWwskYV7oun";
}
