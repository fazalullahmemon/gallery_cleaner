import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/trash_image.dart';
import '../../domain/usecases/get_trash_images.dart';
import '../../domain/usecases/restore_from_trash.dart';
import '../../domain/usecases/permanently_delete.dart';

// Events
abstract class TrashEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoadTrashImages extends TrashEvent {}

class RestoreImage extends TrashEvent {
  final TrashImage image;
  RestoreImage(this.image);
  @override
  List<Object?> get props => [image];
}

class DeleteForever extends TrashEvent {
  final TrashImage image;
  DeleteForever(this.image);
  @override
  List<Object?> get props => [image];
}

class ToggleSelection extends TrashEvent {
  final TrashImage image;
  ToggleSelection(this.image);
  @override
  List<Object?> get props => [image];
}

class RestoreAll extends TrashEvent {}

class DeleteAll extends TrashEvent {}

// States
class TrashState extends Equatable {
  final List<TrashImage> images;
  final Set<TrashImage> selectedImages;
  final bool isLoading;
  final String? errorMessage;

  const TrashState({
    this.images = const [],
    this.selectedImages = const {},
    this.isLoading = false,
    this.errorMessage,
  });

  TrashState copyWith({
    List<TrashImage>? images,
    Set<TrashImage>? selectedImages,
    bool? isLoading,
    String? errorMessage,
  }) {
    return TrashState(
      images: images ?? this.images,
      selectedImages: selectedImages ?? this.selectedImages,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [images, selectedImages, isLoading, errorMessage];
}

// Bloc
class TrashBloc extends Bloc<TrashEvent, TrashState> {
  final GetTrashImages getTrashImages;
  final RestoreFromTrash restoreFromTrash;
  final PermanentlyDelete permanentlyDelete;

  TrashBloc({
    required this.getTrashImages,
    required this.restoreFromTrash,
    required this.permanentlyDelete,
  }) : super(const TrashState()) {
    on<LoadTrashImages>(_onLoadTrashImages);
    on<RestoreImage>(_onRestoreImage);
    on<DeleteForever>(_onDeleteForever);
    on<ToggleSelection>(_onToggleSelection);
    on<RestoreAll>(_onRestoreAll);
    on<DeleteAll>(_onDeleteAll);
  }

  Future<void> _onLoadTrashImages(
    LoadTrashImages event,
    Emitter<TrashState> emit,
  ) async {
    emit(state.copyWith(isLoading: true));
    try {
      final images = await getTrashImages();
      emit(state.copyWith(images: images, isLoading: false));
    } catch (e) {
      emit(state.copyWith(errorMessage: e.toString(), isLoading: false));
    }
  }

  Future<void> _onRestoreImage(
    RestoreImage event,
    Emitter<TrashState> emit,
  ) async {
    try {
      await restoreFromTrash(event.image);
      add(LoadTrashImages());
    } catch (e) {
      emit(state.copyWith(errorMessage: e.toString()));
    }
  }

  Future<void> _onDeleteForever(
    DeleteForever event,
    Emitter<TrashState> emit,
  ) async {
    try {
      await permanentlyDelete(event.image);
      add(LoadTrashImages());
    } catch (e) {
      emit(state.copyWith(errorMessage: e.toString()));
    }
  }

  void _onToggleSelection(
    ToggleSelection event,
    Emitter<TrashState> emit,
  ) {
    final newSelected = Set<TrashImage>.from(state.selectedImages);
    if (newSelected.contains(event.image)) {
      newSelected.remove(event.image);
    } else {
      newSelected.add(event.image);
    }
    emit(state.copyWith(selectedImages: newSelected));
  }

  Future<void> _onRestoreAll(
    RestoreAll event,
    Emitter<TrashState> emit,
  ) async {
    emit(state.copyWith(isLoading: true));
    try {
      final targets = state.selectedImages.isNotEmpty ? state.selectedImages : state.images;
      for (final image in targets) {
        await restoreFromTrash(image);
      }
      emit(state.copyWith(selectedImages: {}));
      add(LoadTrashImages());
    } catch (e) {
      emit(state.copyWith(errorMessage: e.toString(), isLoading: false));
    }
  }

  Future<void> _onDeleteAll(
    DeleteAll event,
    Emitter<TrashState> emit,
  ) async {
    emit(state.copyWith(isLoading: true));
    try {
      final targets = state.selectedImages.isNotEmpty ? state.selectedImages : state.images;
      for (final image in targets) {
        await permanentlyDelete(image);
      }
      emit(state.copyWith(selectedImages: {}));
      add(LoadTrashImages());
    } catch (e) {
      emit(state.copyWith(errorMessage: e.toString(), isLoading: false));
    }
  }
}
