import 'package:university_app/features/universities/domain/entities/university.dart';
import 'package:university_app/features/universities/domain/repositories/universities_repository.dart';

class GetUniversitiesUseCase {
  final UniversitiesRepository repo;
  GetUniversitiesUseCase({required this.repo});

  Future<List<University>> call() async {
    return repo.fetchAll();
  }
}