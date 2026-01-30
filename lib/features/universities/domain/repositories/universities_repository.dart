import 'package:university_app/features/universities/domain/entities/university.dart';

abstract class UniversitiesRepository {
  Future<List<University>> fetchAll();
}