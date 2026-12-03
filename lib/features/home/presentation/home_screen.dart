import 'package:apex_one/core/theme/app_colors.dart';
import 'package:apex_one/features/cards/presentation/widgets/add_card_bottom_sheet.dart';
import 'package:apex_one/features/home/presentation/widgets/card_stack.dart';
import 'package:apex_one/features/home/presentation/widgets/expense_list.dart';
import 'package:apex_one/features/home/presentation/widgets/floating_nav_bar.dart';
import 'package:apex_one/features/home/presentation/widgets/quick_actions.dart';
import 'package:apex_one/features/splash/presentation/widgets/money_stack_animation.dart';
import 'package:apex_one/state/cards_notifier.dart';
import 'package:material_ui/material_ui.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final CardsNotifier _cardsNotifier = CardsNotifier();

  Future<void> _openAddCardSheet() async {
    final card = await showAddCardBottomSheet(context);

    if (!mounted || card == null) {
      return;
    }

    _cardsNotifier.addCard(card);

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('Cartão final ${card.last4} adicionado com sucesso.'),
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 2),
          backgroundColor: AppColors.ink,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      );
  }

  void _showAllExpensesMessage() {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: const Text('Todas as despesas já estão sendo exibidas.'),
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 2),
          backgroundColor: AppColors.ink,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      );
  }

  @override
  void dispose() {
    _cardsNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.warmPearl,
      body: Stack(
        children: [
          Positioned.fill(
            child: SafeArea(
              bottom: false,
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(24, 20, 24, 120),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const _Header(),
                    const SizedBox(height: 24),
                    CardStack(
                      cardsNotifier: _cardsNotifier,
                      onAddCard: _openAddCardSheet,
                    ),
                    const SizedBox(height: 28),
                    const Text(
                      'Acesso rápido',
                      style: TextStyle(
                        color: AppColors.ink,
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 16),
                    const QuickActions(),
                    const SizedBox(height: 30),
                    Row(
                      children: [
                        const Expanded(
                          child: Text(
                            'Despesas recentes',
                            style: TextStyle(
                              color: AppColors.ink,
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        TextButton(
                          onPressed: _showAllExpensesMessage,
                          child: const Text('Ver todas'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    const ExpenseList(),
                  ],
                ),
              ),
            ),
          ),
          const Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: FloatingNavBar(),
          ),
        ],
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        MoneyStackSymbol(width: 48, height: 38),
        SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Olá, Isaias',
                style: TextStyle(
                  color: AppColors.ink,
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                ),
              ),
              SizedBox(height: 4),
              Text(
                'Seu dinheiro, em boas mãos.',
                style: TextStyle(color: AppColors.textSecondary, fontSize: 14),
              ),
            ],
          ),
        ),
        CircleAvatar(
          radius: 24,
          backgroundColor: AppColors.ink,
          child: Text(
            'IE',
            style: TextStyle(
              color: AppColors.white,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    );
  }
}
