import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_8club/controllers/hotspots_repository.dart';

import 'package:task_8club/model/hotspot.dart';

class ExperienceSelectionController extends Cubit<ExperienceSelectionState> {
  ExperienceSelectionController() : super(ExperienceSelectionState());

  void updateDescription(String description) {
    emit(state.copyWith(description: description));
  }

  void toggleHotspotSelection(Hotspot hotspot) {
    final currentSelections = List<Hotspot>.from(state.selectedHotspots);

    if (currentSelections.contains(hotspot)) {
      currentSelections.remove(hotspot);
    } else {
      currentSelections.add(hotspot);
    }

    emit(state.copyWith(selectedHotspots: currentSelections));
  }

  void fetchAvailableHotspots() async {
    emit(state.copyWith(isLoading: true));
    final hotspots = await HotspotsRepository.fetchHotspots();
    emit(state.copyWith(isLoading: false, availableHotspots: hotspots));
  }
}

class ExperienceSelectionState extends Equatable {
  final bool isLoading;
  final String description;
  final List<Hotspot> selectedHotspots;
  final List<Hotspot> availableHotspots;

  const ExperienceSelectionState({
    this.description = '',
    this.isLoading = false,
    this.availableHotspots = const [],
    this.selectedHotspots = const [],
  });

  bool isHotspotSelected(Hotspot hotspot) {
    return selectedHotspots.contains(hotspot);
  }

  bool get shouldEnableNextButton {
    return selectedHotspots.isNotEmpty && description.isNotEmpty;
  }

  @override
  List<Object?> get props => [
    isLoading,
    description,
    selectedHotspots,
    availableHotspots,
  ];

  ExperienceSelectionState copyWith({
    bool? isLoading,
    String? description,
    List<Hotspot>? selectedHotspots,
    List<Hotspot>? availableHotspots,
  }) {
    return ExperienceSelectionState(
      isLoading: isLoading ?? this.isLoading,
      description: description ?? this.description,
      selectedHotspots: selectedHotspots ?? this.selectedHotspots,
      availableHotspots: availableHotspots ?? this.availableHotspots,
    );
  }
}
