import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_8club/model/media.dart';
import 'package:task_8club/screens/video_recording_screen.dart';

class OnboardingQuestionController extends Cubit<OnboardingQuestionState> {
  OnboardingQuestionController() : super(OnboardingQuestionState());

  void updateDescription(String description) {
    emit(state.copyWith(description: description));
  }

  Future<void> recordVideo(BuildContext context) async {
    final file = await VideoRecordingScreen.startRecording(context);
    if (file == null) return;

    final video = Video(file);
    emit(state.copyWith(recordedVideo: video));
  }

  void removeVideo() {
    state.recordedVideo?.dispose();
    emit(state.removeVideo());
  }

  void recordAudio() {
    final audio = Audio();
    emit(state.copyWith(recordedAudio: audio));
  }

  void removeAudio() {
    state.recordedAudio?.dispose();
    emit(state.removeAudio());
  }
}

class OnboardingQuestionState extends Equatable {
  final String description;
  final Video? recordedVideo;
  final Audio? recordedAudio;

  const OnboardingQuestionState({
    this.description = '',
    this.recordedVideo,
    this.recordedAudio,
  });

  @override
  List<Object?> get props => [description, recordedAudio, recordedVideo];

  OnboardingQuestionState copyWith({
    String? description,
    Video? recordedVideo,
    Audio? recordedAudio,
  }) {
    return OnboardingQuestionState(
      description: description ?? this.description,
      recordedVideo: recordedVideo ?? this.recordedVideo,
      recordedAudio: recordedAudio ?? this.recordedAudio,
    );
  }

  OnboardingQuestionState removeVideo() {
    return OnboardingQuestionState(
      description: description,
      recordedAudio: recordedAudio,
    );
  }

  OnboardingQuestionState removeAudio() {
    return OnboardingQuestionState(
      description: description,
      recordedVideo: recordedVideo,
    );
  }

  bool get isVideoAdded => recordedVideo != null;
  bool get isAudioAdded => recordedAudio != null;
  bool get shouldEnableNextButton => description.isNotEmpty;
}
