import 'package:dio/dio.dart';
import 'package:machine_test/src/features/authentication/models/github_user.dart';

class GithubApiService {
  final Dio _dio = Dio();

  Future<GithubUser> fetchUser(String username) async {
    try {
      final response = await _dio.get('https://api.github.com/users/$username');

      if (response.statusCode == 200) {
        return GithubUser.fromJson(response.data);
      } else {
        throw Exception('User not found');
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) {
        throw Exception('User not found');
      } else {
        throw Exception('Failed to fetch user data');
      }
    } catch (e) {
      throw Exception('An unexpected error occurred');
    }
  }
}