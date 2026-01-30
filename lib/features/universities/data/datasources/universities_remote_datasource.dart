import 'package:dio/dio.dart';

class UniversitiesRemoteDatasource {
  final Dio dio;

  UniversitiesRemoteDatasource({required this.dio});

  Future<List<dynamic>> fetchRaw() async {
    try {
      final response = await dio.get('https://tyba-assets.s3.amazonaws.com/FE-Engineer-test/universities.json');
      return response.data as List<dynamic>;
    } catch (e) {
      throw Exception('Error fetching universities');
    }
  }
}