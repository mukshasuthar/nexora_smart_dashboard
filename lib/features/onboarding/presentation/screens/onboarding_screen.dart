import 'package:flutter/material.dart';
import 'package:nexora_smart_dashboard/app/routes/app_routes.dart';
import 'package:nexora_smart_dashboard/core/constants/app_spacing.dart';
import 'package:nexora_smart_dashboard/core/widgets/widgets.dart';
import 'package:nexora_smart_dashboard/features/onboarding/presentation/widgets/onboarding_step_content.dart';
import 'package:nexora_smart_dashboard/l10n/app_localizations.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final Set<int> _selectedCards = {0, 1, 2, 3};
  bool _locationEnabled = true;
  bool _notificationsEnabled = true;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _goToDashboard({bool useAllCards = false}) {
    final cards = useAllCards || _selectedCards.isEmpty
        ? const {0, 1, 2, 3}
        : Set<int>.from(_selectedCards);
    Navigator.pushReplacementNamed(
      context,
      AppRoutes.dashboard,
      arguments: cards,
    );
  }

  void _nextPage() {
    if (_currentPage < 2) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 280),
        curve: Curves.easeOut,
      );
    } else {
      _goToDashboard();
    }
  }

  void _prevPage() {
    if (_currentPage > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 280),
        curve: Curves.easeOut,
      );
    }
  }

  void _toggleCard(int index) {
    setState(() {
      if (_selectedCards.contains(index)) {
        _selectedCards.remove(index);
      } else {
        _selectedCards.add(index);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: CustomAppBar.onboarding(
        // badgeText: t.firstSetup,
        actionText: t.skip,
        onActionTap: () => _goToDashboard(useAllCards: true),
      ),
      body: SafeArea(
        child: Padding(
          padding: AppSpacing.pagePadding,
          child: Column(
            children: [
              Expanded(
                
                child: PageView(
                  controller: _pageController,
                  onPageChanged: (index) {
                    setState(() => _currentPage = index);
                  },
                  children: [
                    _wrapScrollableStep(const OnboardingWelcomeStep()),
                    _wrapScrollableStep(
                      OnboardingDailyCardsStep(
                        selectedCards: _selectedCards,
                        onToggleCard: _toggleCard,
                      ),
                    ),
                    _wrapScrollableStep(
                      OnboardingPermissionsStep(
                        locationEnabled: _locationEnabled,
                        notificationsEnabled: _notificationsEnabled,
                        onToggleLocation: () => setState(
                          () => _locationEnabled = !_locationEnabled,
                        ),
                        onToggleNotifications: () => setState(
                          () => _notificationsEnabled = !_notificationsEnabled,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              AppSpacing.h12,
              AppPageIndicator(count: 3, currentIndex: _currentPage),
              AppSpacing.h16,
              Row(
                children: [
                  if (_currentPage > 0) ...[
                    AppButton.icon(
                      icon: Icons.arrow_back_rounded,
                      size: 48,
                      backgroundColor: scheme.surfaceContainerHigh,
                      foregroundColor: scheme.onSurface,
                      onPressed: _prevPage,
                    ),
                    AppSpacing.w12,
                  ],
                  Expanded(
                    child: AppButton(
                      text: _currentPage == 2 ? t.goDashboard : t.next,
                      icon: Icons.arrow_forward_rounded,
                      iconAtEnd: true,
                      onPressed: _nextPage,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _wrapScrollableStep(Widget child) {
    return Center(child: SingleChildScrollView(child: child));
  }
}
