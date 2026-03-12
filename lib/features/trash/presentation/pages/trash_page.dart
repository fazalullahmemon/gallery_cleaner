import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gallery_cleaner/core/di/injection_container.dart';
import '../bloc/trash_bloc.dart';

class TrashPage extends StatelessWidget {
  const TrashPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<TrashBloc>()..add(LoadTrashImages()),
      child: BlocBuilder<TrashBloc, TrashState>(
        builder: (context, state) {
          final isSelectionMode = state.selectedImages.isNotEmpty;

          return Scaffold(
            appBar: AppBar(
              title: Text(isSelectionMode 
                ? '${state.selectedImages.length} selected' 
                : 'Trash'),
              actions: [
                if (isSelectionMode) ...[
                  IconButton(
                    icon: const Icon(Icons.restore),
                    onPressed: () => context.read<TrashBloc>().add(RestoreAll()),
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete_forever),
                    onPressed: () => context.read<TrashBloc>().add(DeleteAll()),
                  ),
                ] else if (state.images.isNotEmpty) ...[
                  TextButton(
                    onPressed: () => context.read<TrashBloc>().add(DeleteAll()),
                    child: const Text('Empty', style: TextStyle(color: Colors.red)),
                  ),
                ]
              ],
            ),
            body: state.isLoading
                ? const Center(child: CircularProgressIndicator())
                : state.images.isEmpty
                    ? const Center(child: Text('Trash is empty.'))
                    : GridView.builder(
                        padding: const EdgeInsets.all(8),
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          crossAxisSpacing: 8,
                          mainAxisSpacing: 8,
                        ),
                        itemCount: state.images.length,
                        itemBuilder: (context, index) {
                          final image = state.images[index];
                          final isSelected = state.selectedImages.contains(image);

                          return GestureDetector(
                            onLongPress: () {
                              context.read<TrashBloc>().add(ToggleSelection(image));
                            },
                            onTap: () {
                              if (isSelectionMode) {
                                context.read<TrashBloc>().add(ToggleSelection(image));
                              } else {
                                // Optional: Full screen preview
                              }
                            },
                            child: Stack(
                              fit: StackFit.expand,
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(8),
                                  child: Image.file(
                                    File(image.trashPath),
                                    fit: BoxFit.cover,
                                    errorBuilder: (context, error, stackTrace) {
                                      return const Center(child: Icon(Icons.broken_image));
                                    },
                                  ),
                                ),
                                if (isSelected)
                                  Container(
                                    decoration: BoxDecoration(
                                      color: Colors.black45,
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: const Icon(Icons.check_circle, color: Colors.blue),
                                  ),
                              ],
                            ),
                          );
                        },
                      ),
          );
        },
      ),
    );
  }
}
