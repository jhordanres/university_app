import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:university_app/features/universities/domain/entities/university.dart';
import 'package:university_app/core/di/providers.dart';
import 'package:university_app/core/theme/app_theme.dart';
import 'package:university_app/features/universities/presentation/controllers/universities_notifier.dart';

import 'package:university_app/features/universities/presentation/widgets/shimmer_loading.dart';
import 'package:university_app/features/universities/presentation/widgets/university_card.dart';

class UniversitiesScreen extends ConsumerStatefulWidget {
  const UniversitiesScreen({super.key});

  @override
  ConsumerState<UniversitiesScreen> createState() => _UniversitiesScreenState();
}

class _UniversitiesScreenState extends ConsumerState<UniversitiesScreen> {
  @override
  void initState() {
    super.initState();
    // Use addPostFrameCallback to ensure provider is ready if needed, 
    // though for riverpod initState is usually safe for reading.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(universitiesNotifierProvider.notifier).loadUniversities();
    });
  }

  bool _onScroll(ScrollNotification scrollInfo) {
    if (scrollInfo.metrics.pixels >= scrollInfo.metrics.maxScrollExtent - 200) {
      ref.read(universitiesNotifierProvider.notifier).loadNextPage();
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(universitiesNotifierProvider);

    return Scaffold(
      body: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) => [
          SliverAppBar(
            title: const Text('Universidades'),
            floating: true,
            snap: true,
            actions: [
              IconButton(
                onPressed: () {
                  ref.read(universitiesNotifierProvider.notifier).toggleLayout();
                },
                icon: Icon(
                  state.layout == UniversitiesLayout.list
                      ? Icons.grid_view_rounded
                      : Icons.view_list_rounded,
                  color: AppTheme.primaryColor,
                ),
                tooltip: 'Cambiar Vista',
              ),
              const SizedBox(width: 8),
            ],
          ),
        ],
        body: _buildBody(state),
      ),
    );
  }

  Widget _buildBody(UniversitiesState state) {
    if (state.isLoading) {
      return const ShimmerLoading();
    }

    if (state.error != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 48, color: AppTheme.errorColor),
            const SizedBox(height: 16),
            Text(
              state.error!,
              style: AppTheme.lightTheme.textTheme.bodyLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                ref.read(universitiesNotifierProvider.notifier).loadUniversities();
              },
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    }

    if (state.allUniversities.isEmpty) {
      return const Center(child: Text('No se encontraron universidades'));
    }

    // Infinite Scroll Listener
    return NotificationListener<ScrollNotification>(
      onNotification: _onScroll,
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        child: state.layout == UniversitiesLayout.list
            ? _buildList(state)
            : _buildGrid(state),
      ),
    );
  }

  Widget _buildList(UniversitiesState state) {
    final items = state.visible;
    return ListView.separated(
      key: const ValueKey('list'),
      padding: const EdgeInsets.all(16),
      itemCount: items.length + 1, 
      separatorBuilder: (_, __) => const SizedBox(height: 16),
      itemBuilder: (context, index) {
        if (index == items.length) {
          return _buildBottomLoader(state);
        }
        final university = items[index];
        return UniversityCard(
          university: university,
          isGrid: false,
          onTap: () => _navigateToDetail(context, university),
        );
      },
    );
  }

  Widget _buildGrid(UniversitiesState state) {
    final items = state.visible;
    return GridView.builder(
      key: const ValueKey('grid'),
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.85,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
      ),
      itemCount: items.length + 1,
      itemBuilder: (context, index) {
        if (index == items.length) {
          return _buildBottomLoader(state);
        }
        final university = items[index];
        return UniversityCard(
          university: university,
          isGrid: true,
          onTap: () => _navigateToDetail(context, university),
        );
      },
    );
  }

  Widget _buildBottomLoader(UniversitiesState state) {
    if (state.visibleCount >= state.allUniversities.length) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: 24),
        child: Center(
          child: Text("¡Eso es todo por ahora!", style: TextStyle(color: Colors.grey)),
        ),
      );
    }
    return const Padding(
      padding: EdgeInsets.all(16.0),
      child: Center(child: CircularProgressIndicator.adaptive()),
    );
  }

  void _navigateToDetail(BuildContext context, University university) {
    context.go('/detail', extra: university);
  }
}
