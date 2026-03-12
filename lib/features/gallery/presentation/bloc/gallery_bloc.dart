import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/gallery_image.dart';
import '../../domain/usecases/get_gallery_images.dart';
import '../../../trash/domain/usecases/move_to_trash.dart';

// Events
abstract class GalleryEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoadGalleryImages extends GalleryEvent {}

class SwipeRight extends GalleryEvent {}

class SwipeLeft extends GalleryEvent {
  final GalleryImage image;

  SwipeLeft(this.image);

  @override
  List<Object?> get props => [image];
}

// States
abstract class GalleryState extends Equatable {
  @override
  List<Object?> get props => [];
}

class GalleryInitial extends GalleryState {}

class GalleryLoading extends GalleryState {}

class GalleryLoaded extends GalleryState {
  final List<GalleryImage> images;
  final bool hasReachedMax;

  GalleryLoaded({required this.images, this.hasReachedMax = false});

  @override
  List<Object?> get props => [images, hasReachedMax];
}

class GalleryError extends GalleryState {
  final String message;

  GalleryError(this.message);

  @override
  List<Object?> get props => [message];
}

// Bloc
class GalleryBloc extends Bloc<GalleryEvent, GalleryState> {
  final GetGalleryImages getGalleryImages;
  final MoveToTrash moveToTrash;
  int _currentPage = 0;
  static const int _pageSize = 50;

  GalleryBloc({
    required this.getGalleryImages,
    required this.moveToTrash,
  }) : super(GalleryInitial()) {
    on<LoadGalleryImages>(_onLoadGalleryImages);
    on<SwipeRight>(_onSwipeRight);
    on<SwipeLeft>(_onSwipeLeft);
  }

  Future<void> _onSwipeLeft(
    SwipeLeft event,
    Emitter<GalleryState> emit,
  ) async {
    if (state is GalleryLoaded) {
      final currentState = state as GalleryLoaded;
      final currentImages = List<GalleryImage>.from(currentState.images);

      if (currentImages.isNotEmpty && currentImages.first == event.image) {
        currentImages.removeAt(0);

        try {
          final file = await event.image.asset.file;
          if (file != null) {
            await moveToTrash(event.image.id, file.path);
          }
        } catch (e) {
          // In real app, we might want to show an error if move fails
          // For now, we continue queue progression
        }

        // Buffer management
        if (currentImages.length < 5 && !currentState.hasReachedMax) {
          try {
            final nextBatch = await getGalleryImages(page: _currentPage, size: _pageSize);
            if (nextBatch.isEmpty) {
              emit(GalleryLoaded(images: currentImages, hasReachedMax: true));
            } else {
              currentImages.addAll(nextBatch);
              emit(GalleryLoaded(
                images: currentImages,
                hasReachedMax: nextBatch.length < _pageSize,
              ));
              _currentPage++;
            }
          } catch (e) {
            emit(GalleryLoaded(images: currentImages, hasReachedMax: currentState.hasReachedMax));
          }
        } else {
          emit(GalleryLoaded(images: currentImages, hasReachedMax: currentState.hasReachedMax));
        }
      }
    }
  }

  Future<void> _onSwipeRight(
    SwipeRight event,
    Emitter<GalleryState> emit,
  ) async {
    if (state is GalleryLoaded) {
      final currentState = state as GalleryLoaded;
      final currentImages = List<GalleryImage>.from(currentState.images);

      if (currentImages.isNotEmpty) {
        currentImages.removeAt(0);

        // Buffer management
        if (currentImages.length < 5 && !currentState.hasReachedMax) {
          try {
            final nextBatch = await getGalleryImages(page: _currentPage, size: _pageSize);
            if (nextBatch.isEmpty) {
              emit(GalleryLoaded(images: currentImages, hasReachedMax: true));
            } else {
              currentImages.addAll(nextBatch);
              emit(GalleryLoaded(
                images: currentImages,
                hasReachedMax: nextBatch.length < _pageSize,
              ));
              _currentPage++;
            }
          } catch (e) {
            emit(GalleryLoaded(images: currentImages, hasReachedMax: currentState.hasReachedMax));
          }
        } else {
          emit(GalleryLoaded(images: currentImages, hasReachedMax: currentState.hasReachedMax));
        }
      }
    }
  }

  Future<void> _onLoadGalleryImages(
    LoadGalleryImages event,
    Emitter<GalleryState> emit,
  ) async {
    if (state is GalleryInitial) {
      emit(GalleryLoading());
      try {
        final images = await getGalleryImages(page: _currentPage, size: _pageSize);
        emit(GalleryLoaded(
          images: images,
          hasReachedMax: images.length < _pageSize,
        ));
        _currentPage++;
      } catch (e) {
        emit(GalleryError(e.toString()));
      }
      return;
    }

    if (state is GalleryLoaded) {
      final currentState = state as GalleryLoaded;
      if (currentState.hasReachedMax) return;

      try {
        final images = await getGalleryImages(page: _currentPage, size: _pageSize);
        if (images.isEmpty) {
          emit(GalleryLoaded(
            images: currentState.images,
            hasReachedMax: true,
          ));
        } else {
          emit(GalleryLoaded(
            images: currentState.images + images,
            hasReachedMax: images.length < _pageSize,
          ));
          _currentPage++;
        }
      } catch (e) {
        emit(GalleryError(e.toString()));
      }
    }
  }
}
