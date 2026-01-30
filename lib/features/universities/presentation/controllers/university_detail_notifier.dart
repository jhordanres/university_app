import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';

class UniversityDetailState{
  final File? image;
  final int? students;
  final String? studentError;
  
  const UniversityDetailState({
    this.image,
    this.students,
    this.studentError,
  });

  UniversityDetailState copyWith({
    File? image,
    int? students,
    String? studentError,
  }) {
    return UniversityDetailState(
      image: image ?? this.image,
      students: students ?? this.students,
      studentError: studentError ?? this.studentError,
    );
  }
}

class UniversityDetailNotifier extends StateNotifier<UniversityDetailState> {
  UniversityDetailNotifier() : super(const UniversityDetailState());

  void setImage(File image) => state = state.copyWith(image: image);
  
  void setStudents(String value) {
    if (value.isEmpty) {
      state = UniversityDetailState(
        image: state.image,
        students: null,
        studentError: 'El número de estudiantes es requerido',
      );
      return;
    }
    
    final n = int.tryParse(value);
    if (n == null) {
      state = UniversityDetailState(
        image: state.image,
        students: null,
        studentError: 'Debe ser un número entero',
      );
      return;
    }
    if (n < 0) {
      state = UniversityDetailState(
        image: state.image,
        students: null,
        studentError: 'No puede ser negativo',
      );
      return;
    }
    if (n > 2000000) {
      state = UniversityDetailState(
        image: state.image,
        students: null,
        studentError: 'Valor demasiado alto (máx 2M)',
      );
      return;
    }
    
    state = UniversityDetailState(
      image: state.image,
      students: n,
      studentError: null,
    );
  }
}
