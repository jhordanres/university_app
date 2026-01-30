import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:university_app/features/universities/application/usecases/get_universities.dart';
import 'package:university_app/features/universities/data/datasources/universities_remote_datasource.dart';
import 'package:university_app/features/universities/data/repositories/universities_repository_imp.dart';
import 'package:university_app/features/universities/domain/repositories/universities_repository.dart';
import 'package:university_app/features/universities/presentation/controllers/universities_notifier.dart';
import 'package:university_app/features/universities/presentation/controllers/university_detail_notifier.dart';


final dioProvider = Provider<Dio>((ref) => Dio());


final universitiesRemoteDatasourceProvider = Provider<UniversitiesRemoteDatasource>((ref) {
  return UniversitiesRemoteDatasource(dio: ref.read(dioProvider));
});


final universitiesRepositoryProvider = Provider<UniversitiesRepository>((ref) {
  return UniversitiesRepositoryImp(remote: ref.read(universitiesRemoteDatasourceProvider));
});

final getUniversitiesUseCaseProvider = Provider<GetUniversitiesUseCase>((ref) {
  return GetUniversitiesUseCase(repo: ref.read(universitiesRepositoryProvider));
});

final universitiesNotifierProvider = StateNotifierProvider<UniversitiesNotifier, UniversitiesState>((ref) {
  return UniversitiesNotifier(getUniversities: ref.read(getUniversitiesUseCaseProvider));
});

final universityDetailNotifierProvider = StateNotifierProvider.autoDispose<UniversityDetailNotifier, UniversityDetailState>((ref) {
  return UniversityDetailNotifier();
});
