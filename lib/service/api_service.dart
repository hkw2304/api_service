import 'api_util.dart';

class ApiService {
  // 제네릭 타입을 Future<Map<String, dynamic>?> 이걸로 명시
  
  // GET 요청 예시
  static Future<Map<String, dynamic>?> getUser(int userId) async {
    return await ApiClient.get<Map<String, dynamic>>('/users/$userId');
  }

  // POST 요청 예시
  static Future<Map<String, dynamic>?> createUser(Map<String, dynamic> userData) async {
    return await ApiClient.post<Map<String, dynamic>>('/users', data: userData);
  }

  // // 리스트 응답 처리 예시
  // static Future<List<dynamic>?> getUsers() async {
  //   return await ApiClient.get<List<dynamic>>('/users');
  // }
}