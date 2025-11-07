import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_feather_icons/flutter_feather_icons.dart';
import 'package:task_8club/controllers/onboarding_question_controller.dart';
import 'package:task_8club/widgets/action_tray.dart';
import 'package:task_8club/widgets/app_bar.dart';
import 'package:task_8club/widgets/audio.dart';
import 'package:task_8club/widgets/button.dart';
import 'package:task_8club/widgets/custom_scaffold.dart';
import 'package:task_8club/widgets/question.dart';
import 'package:task_8club/widgets/text_field.dart';
import 'package:task_8club/widgets/video.dart';

class OnboardingQuestionScreen extends StatefulWidget {
  const OnboardingQuestionScreen({super.key});

  @override
  State<OnboardingQuestionScreen> createState() =>
      _OnboardingQuestionScreenState();
}

class _OnboardingQuestionScreenState extends State<OnboardingQuestionScreen> {
  late final OnboardingQuestionController controller;

  @override
  void initState() {
    super.initState();
    controller = context.read<OnboardingQuestionController>();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final text = theme.textTheme;

    return BlocBuilder<OnboardingQuestionController, OnboardingQuestionState>(
      builder: (context, state) {
        return CustomScaffold(
          appBar: CustomAppBar(
            progress: 1.0,
            trailingAction: IconButton(
              onPressed: () {},
              icon: Icon(FeatherIcons.x),
            ),
          ),
          bottomNavigationBar: _buildBottomNav(context, state),
          body: Center(
            child: SingleChildScrollView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const QuestionWidget(
                    question: 'Why do you want to host with \n us?',
                    questionNumber: 02,
                  ),
                  const SizedBox(height: 12),

                  Text(
                    'Tell us about your intent and what motivates you to create experiences.',
                    style: text.bodyLarge?.copyWith(
                      color: theme.colorScheme.onBackground.withOpacity(0.8),
                    ),
                  ),
                  const SizedBox(height: 16),

                  MultilineTextField(
                    hintText: '/ Start typing here',
                    characterLimit: 600,
                    onChanged: controller.updateDescription,
                  ),

                  if (state.isVideoAdded) ...[
                    const SizedBox(height: 16),
                    VideoWidget(
                      video: state.recordedVideo!,
                      onRemove: controller.removeVideo,
                    ),
                  ],

                  if (state.isAudioAdded) ...[
                    const SizedBox(height: 16),
                    AudioWidget(
                      audio: state.recordedAudio!,
                      onRemove: controller.removeAudio,
                    ),
                  ],
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildBottomNav(BuildContext context, OnboardingQuestionState state) {
    final theme = Theme.of(context);

    final child = Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        children: [
          if (!state.isAudioAdded || !state.isVideoAdded) ...[
            ActionTray(
              onMicTap: controller.recordAudio,
              onVideoTap: () => controller.recordVideo(context),
              allowAudio: !state.isAudioAdded,
              allowVideo: !state.isVideoAdded,
            ),
            const SizedBox(width: 16),
          ],
          Expanded(
            child: PrimaryButton(
              label: 'Next',
              onPressed: state.shouldEnableNextButton ? () {} : null,
              isEnabled: state.shouldEnableNextButton,
            ),
          ),
        ],
      ),
    );

    return SafeArea(
      top: false,
      child: Material(color: theme.scaffoldBackgroundColor, child: child),
    );
  }
}
