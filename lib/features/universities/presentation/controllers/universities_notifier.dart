import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:university_app/features/universities/application/usecases/get_universities.dart';
import 'package:university_app/features/universities/domain/entities/university.dart';

enum UniversitiesLayout { list, grid }

class UniversitiesState {
  final bool isLoading;
  final UniversitiesLayout layout;
  final List<University> allUniversities;
  final String? error;
  final int visibleCount;

  const UniversitiesState({
    required this.isLoading,
    required this.layout,
    required this.allUniversities,
    this.error,
    required this.visibleCount,
  });

  List<University> get visible => allUniversities
      .take(visibleCount.clamp(0, allUniversities.length))
      .toList();

  UniversitiesState copyWith({
    bool? isLoading,
    UniversitiesLayout? layout,
    List<University>? allUniversities,
    String? error,
    int? visibleCount,
  }) {
    return UniversitiesState(
      isLoading: isLoading ?? this.isLoading,
      layout: layout ?? this.layout,
      allUniversities: allUniversities ?? this.allUniversities,
      error: error ?? this.error,
      visibleCount: visibleCount ?? this.visibleCount,
    );
  }

  static UniversitiesState initial() => const UniversitiesState(
        isLoading: true,
        layout: UniversitiesLayout.list,
        allUniversities: [],
        visibleCount: 10,
      );
}

class UniversitiesNotifier extends StateNotifier<UniversitiesState> {
  final GetUniversitiesUseCase getUniversities;
  UniversitiesNotifier({required this.getUniversities})
      : super(UniversitiesState.initial());
  
  Future<void> loadUniversities() async {
    state = state.copyWith(isLoading: true, error: null);
    try{
      final data = await getUniversities.call();
      state = state.copyWith(
        isLoading: false,
        allUniversities: data, 
        visibleCount: 20,
      );
    }catch(e){
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }

  void toggleLayout() {
    state = state.copyWith(
      layout: state.layout == UniversitiesLayout.list
          ? UniversitiesLayout.grid
          : UniversitiesLayout.list,
    );
  }

  void loadNextPage() {
    if (state.visibleCount >= state.allUniversities.length) return;
    state = state.copyWith(
      visibleCount: state.visibleCount + 20,
    );
  }
}
