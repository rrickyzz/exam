import 'dart:convert';
import 'package:exam/core/error/exceptions.dart';
import 'package:http/http.dart' as http;
import '../models/user.dart';
import 'auth_remote.dart';
class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final http.Client client;
  final String baseUrl;

  AuthRemoteDataSourceImpl({required this.client, required this.baseUrl});

  Future<UserModel> _post(String endpoint, Map<String, dynamic> body) async {
    final url = Uri.parse('$baseUrl/$endpoint');
    final response = await client.post(
      url,
      headers: {
        'x-api-key': 'reqres_3ab12e19584d4b81b035d770ade38bac',
        'Content-Type': 'application/json',
      },
      body: jsonEncode(body),
    );

   

    switch (response.statusCode) {
      case 200:
      case 201:
        return UserModel.fromJson(jsonDecode(response.body));
      case 400:
        throw BadRequestException('Bad request: ${response.body}');
      case 401:
        throw UnauthorizedException('Unauthorized: ${response.body}');
      case 404:
        throw NotFoundException('Not found: ${response.body}');
      case 500:
        throw InternalServerErrorException('Server error: ${response.body}');
      default:
        throw UnknownException('Unexpected error: ${response.statusCode}');
    }
  }

  @override
  Future<UserModel> login(String email, String password) =>
      _post('api/login', {'email': email, 'password': password});

  @override
  Future<UserModel> register(String email, String password) =>
      _post('api/register', {'email': email, 'password': password});
}