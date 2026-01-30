import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:university_app/core/di/providers.dart';
import 'package:university_app/core/theme/app_theme.dart';
import 'package:university_app/features/universities/domain/entities/university.dart';
import 'package:url_launcher/url_launcher.dart';

class UniversityDetailScreen extends ConsumerStatefulWidget {
  final University university;

  const UniversityDetailScreen({super.key, required this.university});

  @override
  ConsumerState<UniversityDetailScreen> createState() => _UniversityDetailScreenState();
}

class _UniversityDetailScreenState extends ConsumerState<UniversityDetailScreen> {
  final _picker = ImagePicker();
  final _studentsController = TextEditingController();

  Future<void> _pickImage(ImageSource source) async {
    final picked = await _picker.pickImage(source: source);
    if (picked != null) {
      ref.read(universityDetailNotifierProvider.notifier).setImage(File(picked.path));
    }
  }
  
  Future<void> _launchUrl(String urlString) async {
    final Uri url = Uri.parse(urlString);
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      if(mounted){
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('No se pudo abrir el enlace: $urlString')),
        );
      }
    }
  }

  void _showImageSourceSheet() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.camera_alt, color: AppTheme.primaryColor),
              title: const Text('Cámara'),
              onTap: () {
                Navigator.pop(context);
                _pickImage(ImageSource.camera);
              },
            ),
            ListTile(
              leading: const Icon(Icons.photo_library, color: AppTheme.primaryColor),
              title: const Text('Galería'),
              onTap: () {
                Navigator.pop(context);
                _pickImage(ImageSource.gallery);
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(universityDetailNotifierProvider);
    final theme = Theme.of(context);

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 200,
            pinned: true,
            iconTheme: const IconThemeData(color: Colors.white),
            actionsIconTheme: const IconThemeData(color: Colors.white),
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  state.image != null
                      ? Image.file(state.image!, fit: BoxFit.cover)
                      : Container(
                          color: AppTheme.primaryColor.withOpacity(0.1),
                          alignment: Alignment.center,
                          child: Icon(
                            Icons.school,
                            size: 80,
                            color: AppTheme.primaryColor.withOpacity(0.3),
                          ),
                        ),
                  // Gradient Scrim for visibility
                  const DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.black54,
                          Colors.transparent,
                        ],
                        stops: [0.0, 0.4],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            actions: [
               IconButton(
                 icon: const Icon(Icons.add_a_photo),
                 onPressed: _showImageSourceSheet,
               )
            ],
          ),
          SliverToBoxAdapter(
            child: SafeArea(
              top: false, 
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    widget.university.name,
                    style: theme.textTheme.displaySmall,
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.location_on, color: AppTheme.secondaryColor, size: 20),
                      const SizedBox(width: 8),
                      Text(
                        widget.university.country,
                        style: theme.textTheme.bodyLarge?.copyWith(
                          color: AppTheme.textSecondary,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),
                  
                  if (widget.university.webPages.isNotEmpty) ...[
                     Text(
                      'Sitio Web',
                      style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      children: widget.university.webPages.map((url) => ActionChip(
                        label: Text(url),
                        backgroundColor: AppTheme.backgroundColor,
                        labelStyle: const TextStyle(color: AppTheme.primaryColor),
                        side: BorderSide.none,
                        onPressed: () => _launchUrl(url),
                      )).toList(),
                    ),
                    const SizedBox(height: 32),
                  ],

                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 20,
                          offset: const Offset(0, 10),
                        )
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Actualizar Información',
                          style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 24),
                        TextField(
                          controller: _studentsController,
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(
                            labelText: 'Número de Estudiantes',
                            hintText: 'ej. 5000',
                            errorText: state.studentError,
                            suffixIcon: const Icon(Icons.people_outline),
                          ),
                          onChanged: (val) {
                            ref.read(universityDetailNotifierProvider.notifier).setStudents(val);
                          },
                        ),
                        const SizedBox(height: 24),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: state.studentError == null && state.students != null 
                              ? () {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(content: Text('¡Información actualizada con éxito!')),
                                  );
                                }
                              : null,
                            child: const Text('Guardar Cambios'),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          ),
        ],
      ),
    );
  }
}
