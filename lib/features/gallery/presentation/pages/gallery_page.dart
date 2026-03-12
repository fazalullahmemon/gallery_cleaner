import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:gallery_cleaner/core/di/injection_container.dart';
import 'package:gallery_cleaner/core/services/permission_service.dart';
import 'package:photo_manager/photo_manager.dart';
import '../bloc/gallery_bloc.dart';
import '../widgets/image_card.dart';
import 'permission_page.dart';

class GalleryPage extends StatefulWidget {
  const GalleryPage({super.key});

  @override
  State<GalleryPage> createState() => _GalleryPageState();
}

class _GalleryPageState extends State<GalleryPage> {
  bool _hasPermission = false;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _checkPermission();
  }

  Future<void> _checkPermission() async {
    final state = await sl<PermissionService>().currentPermissionState;
    setState(() {
      _hasPermission = state == PermissionState.authorized || state == PermissionState.limited;
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (!_hasPermission) {
      return const PermissionPage();
    }

    return BlocProvider(
      create: (context) => sl<GalleryBloc>()..add(LoadGalleryImages()),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Gallery Cleaner'),
          actions: [
            IconButton(
              icon: const Icon(Icons.delete_outline),
              onPressed: () {
                context.push('/trash');
              },
            ),
          ],
        ),
        body: BlocBuilder<GalleryBloc, GalleryState>(
          builder: (context, state) {
            if (state is GalleryLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is GalleryError) {
              return Center(child: Text(state.message));
            }

            if (state is GalleryLoaded) {
              if (state.images.isEmpty) {
                return const Center(child: Text('No images found in gallery.'));
              }

              final currentImage = state.images.first;

              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Dismissible(
                    key: Key(currentImage.id),
                    onDismissed: (direction) {
                      if (direction == DismissDirection.startToEnd) {
                        // Swipe Right - Keep
                        context.read<GalleryBloc>().add(SwipeRight());
                      } else {
                        // Swipe Left - Soft Delete
                        context.read<GalleryBloc>().add(SwipeLeft(currentImage));
                      }
                    },
                    background: Container(
                      alignment: Alignment.centerLeft,
                      padding: const EdgeInsets.only(left: 20),
                      color: Colors.green.withOpacity(0.5),
                      child: const Icon(Icons.check, color: Colors.white, size: 40),
                    ),
                    secondaryBackground: Container(
                      alignment: Alignment.centerRight,
                      padding: const EdgeInsets.only(right: 20),
                      color: Colors.red.withOpacity(0.5),
                      child: const Icon(Icons.delete, color: Colors.white, size: 40),
                    ),
                    child: ImageCard(image: currentImage),
                  ),
                ),
              );
            }

            return const Center(child: Text('Start cleaning!'));
          },
        ),
      ),
    );
  }
}
