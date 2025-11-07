import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_8club/app_theme.dart';
import 'package:task_8club/controllers/experience_selection_controller.dart';
import 'package:task_8club/controllers/onboarding_question_controller.dart';
import 'package:task_8club/screens/experience_selection_screen.dart';

void main() async {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) =>
              ExperienceSelectionController()..fetchAvailableHotspots(),
        ),

        BlocProvider(create: (_) => OnboardingQuestionController()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: AppTheme.dark(),
        home: Scaffold(body: ExperienceSelectionScreen()),
      ),
    );
  }
}
