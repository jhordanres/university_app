import 'package:university_app/features/universities/data/datasources/universities_remote_datasource.dart';
import 'package:university_app/features/universities/data/dto/university_dto.dart';
import 'package:university_app/features/universities/data/mappers/university_mapper.dart';
import 'package:university_app/features/universities/domain/entities/university.dart';
import 'package:university_app/features/universities/domain/repositories/universities_repository.dart';

class UniversitiesRepositoryImp implements UniversitiesRepository {
  final UniversitiesRemoteDatasource remote;
  UniversitiesRepositoryImp({required this.remote});

  @override
  Future<List<University>> fetchAll() async {
   final raw = await remote.fetchRaw();
   final dtos = raw.map((e) => UniversityDto.fromJson(e as Map<String, dynamic>)).toList();
   return List.generate(dtos.length, (i) => UniversityMapper().toEntity(dtos[i], i));
  }
}