import 'package:material_ui/material_ui.dart';

import 'router/app_router.dart';
import 'theme/app_colors.dart';
import 'theme/app_text_styles.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  MyApp({super.key});

  final _appRouter = AppRouter();

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Задачи',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: AppTextStyles.fontFamily,
        scaffoldBackgroundColor: AppColors.background,
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.accent),
      ),
      routerConfig: _appRouter.config(),
    );
  }
}
