import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_8club/controllers/experience_selection_controller.dart';
import 'package:task_8club/model/hotspot.dart';
import 'package:task_8club/screens/onboarding_question_screen.dart';
import 'package:task_8club/widgets/app_bar.dart';
import 'package:task_8club/widgets/button.dart';
import 'package:task_8club/widgets/custom_scaffold.dart';
import 'package:task_8club/widgets/hotspot_item.dart';
import 'package:task_8club/widgets/text_field.dart';
import 'package:task_8club/widgets/question.dart';

class ExperienceSelectionScreen extends StatefulWidget {
  const ExperienceSelectionScreen({super.key});

  @override
  State<ExperienceSelectionScreen> createState() =>
      _ExperienceSelectionScreenState();
}

class _ExperienceSelectionScreenState extends State<ExperienceSelectionScreen> {
  late final ExperienceSelectionController controller;

  @override
  void initState() {
    super.initState();
    controller = context.read<ExperienceSelectionController>();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ExperienceSelectionController, ExperienceSelectionState>(
      builder: (context, state) {
        return CustomScaffold(
          appBar: CustomAppBar(progress: 0.5),
          bottomNavigationBar: _buildBottomNave(state),
          body: switch (state.isLoading) {
            true => _buildLoadingState(),
            false => _buildLoadedState(state),
          },
        );
      },
    );
  }

  Widget? _buildBottomNave(ExperienceSelectionState state) {
    if (state.isLoading) return null;

    void onPressed() {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => OnboardingQuestionScreen()),
      );
    }

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: PrimaryButton(
        label: 'Next',
        onPressed: onPressed,
        isEnabled: state.shouldEnableNextButton,
      ),
    );
  }

  Widget _buildLoadingState() {
    return Center(child: CircularProgressIndicator.adaptive());
  }

  Widget _buildLoadedState(ExperienceSelectionState state) {
    final child = SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      child: Column(
        spacing: 16,
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          QuestionWidget(
            question: 'What kind of hotspots do you \n want to host?',
            questionNumber: 01,
          ),
          HotspotSelector(
            hotspots: state.availableHotspots,
            isSelected: state.isHotspotSelected,
            onHotspotTap: controller.toggleHotspotSelection,
          ),
          MultilineTextField(
            characterLimit: 120,
            hintText: '/ Describe your perfect hotspot',
            onChanged: controller.updateDescription,
          ),
        ],
      ),
    );

    return Center(child: child);
  }
}

class HotspotSelector extends StatelessWidget {
  final List<Hotspot> hotspots;
  final bool Function(Hotspot) isSelected;
  final void Function(Hotspot) onHotspotTap;

  const HotspotSelector({
    super.key,
    required this.hotspots,
    required this.isSelected,
    required this.onHotspotTap,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      clipBehavior: Clip.none,
      scrollDirection: Axis.horizontal,
      padding: EdgeInsets.all(8),
      child: Row(
        spacing: 18,
        children: hotspots.map((hotspot) {
          return HotspotItem(
            isSelected: isSelected(hotspot),
            hotspot: hotspot,
            onTap: () => onHotspotTap(hotspot),
          );
        }).toList(),
      ),
    );
  }
}
