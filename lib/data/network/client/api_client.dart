/// All api endpoints are defined here
class ApiClient {
  ApiClient._();

  static const String hotelApiBaseUrl = 'https://api.mytravaly.com/public/v1';

  // Hotel API endpoints
  static String getHotels(int page, int limit) => '$hotelApiBaseUrl/hotels?page=$page&limit=$limit';
  static String searchHotels(String query) => '$hotelApiBaseUrl/hotels/search?query=$query';

  // Device endpoints
  static String deviceRegister() => '$hotelApiBaseUrl/';
}
