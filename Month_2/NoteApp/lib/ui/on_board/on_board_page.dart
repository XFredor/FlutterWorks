import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:homework10/core/ui/app_colors.dart';
import 'package:homework10/data/local/pref.dart';
import 'package:homework10/data/models/on_board_model.dart';
import 'package:homework10/router/app_router.gr.dart';
import 'package:homework10/ui/on_board/widget/on_board_widget.dart';
import 'package:homework10/ui/on_board/widget/page_indicator.dart';

@RoutePage()
class OnBoardPage extends StatefulWidget {
  const OnBoardPage({super.key});

  @override
  State<OnBoardPage> createState() => _OnBoardPageState();
}

class _OnBoardPageState extends State<OnBoardPage> {
  final PageController _pageController = PageController();
  final Pref _pref = Pref();
  int _currentPage = 0;
  List<OnBoardModel> listOnBoard = [
    OnBoardModel(
      title: 'Все задачи в одном месте',
      desc: 'Записывайте дела, покупки и планы — больше ничего не забудете',
      icon: 'assets/icons/ic_list.svg',
    ),
    OnBoardModel(
      title: 'Отмечайте выполненное',
      desc: 'Нажмите на задачу, чтобы открыть подробности, или удалите её, когда она больше не нужна',
      icon: 'assets/icons/ic_check.svg',
    ),
    OnBoardModel(
      title: 'Начните планировать',
      desc:
          'Добавьте первую задачу кнопкой + и следите, как растёт ваш прогресс',
      icon: 'assets/icons/ic_calendar.svg',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _pref.init();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: listOnBoard.length,
                onPageChanged: (index) => setState(() => _currentPage = index),
                itemBuilder: (context, index) {
                  final bool isVisible = listOnBoard.length == index + 1;
                  return OnBoardWidget(
                    isFinish: isVisible,
                    onStart: () async {
                      if (isVisible) {
                        await _pref.saveOnBoard(true);
                        if (context.mounted) {
                          context.replaceRoute(const MainRoute());
                        }
                      } else {
                        _pageController.animateToPage(
                          index + 1,
                          duration: const Duration(milliseconds: 500),
                          curve: Curves.easeIn,
                        );
                      }
                    },
                    onSkip: () {
                      if (!isVisible) {
                        _pageController.animateToPage(
                          listOnBoard.length - 1,
                          duration: const Duration(milliseconds: 500),
                          curve: Curves.easeIn,
                        );
                      }
                    },
                    onBoard: listOnBoard[index],
                  );
                },
              ),
            ),
            PageIndicator(
              count: listOnBoard.length,
              currentIndex: _currentPage,
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
