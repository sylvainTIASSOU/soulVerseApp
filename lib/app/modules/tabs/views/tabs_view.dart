import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:soul_verse_app/app/modules/overview/views/overview_view.dart';
import 'package:soul_verse_app/app/modules/prayer/views/prayer_view.dart';
import 'package:soul_verse_app/app/modules/settings/views/settings_view.dart';
import 'package:soul_verse_app/app/modules/welfare/views/welfare_view.dart';
import 'package:soul_verse_app/config/app_colors.dart';
import 'package:upgrader/upgrader.dart';

class TabsView extends StatefulWidget {
  const TabsView({super.key, this.initialIndex = 0});
  final int initialIndex;

  @override
  State<TabsView> createState() => _TabsViewState();
}

class _TabsViewState extends State<TabsView> with WidgetsBindingObserver {
  late int _selectedIndex;
  late List<Widget> _pages;

  @override
  void initState() {
    super.initState();
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light, // Pour iOS
        systemNavigationBarColor: Colors.white,
        systemNavigationBarIconBrightness: Brightness.dark,
        systemNavigationBarContrastEnforced: false,
      ),
    );

    _pages = <Widget>[
      const OverviewView(),
      const WelfareView(),
      const PrayerView(),
      const SettingsView(),
    ];

    // Ajout d'un observateur pour détecter les changements d'état de l'application
    WidgetsBinding.instance.addObserver(this);
    _selectedIndex = widget.initialIndex;
  }

  @override
  Widget build(BuildContext context) {
    final double bottomPadding = MediaQuery.of(context).viewPadding.bottom;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (bool didPop, Object? result) {
        if (didPop) return;

        // Si on n'est pas sur l'onglet Accueil, revenir à l'Accueil
        if (_selectedIndex != 0) {
          setState(() {
            _selectedIndex = 0;
          });
        }
        // Si on est déjà sur l'Accueil, ne rien faire (empêche la fermeture de l'app)
      },

      child: UpgradeAlert(
        dialogStyle: UpgradeDialogStyle.cupertino,
        child: Scaffold(
          backgroundColor: AppColors.backgroundLight,
          resizeToAvoidBottomInset: true,
          body: SafeArea(
            child: IndexedStack(index: _selectedIndex, children: _pages),
          ),
          bottomNavigationBar: Container(
            height: 80 + bottomPadding,
            decoration: BoxDecoration(
              color: const Color(0xFFECEFEF),
              boxShadow: <BoxShadow>[
                BoxShadow(
                  color: Colors.grey.shade300,
                  blurRadius: 4,
                  offset: const Offset(0, -2),
                ),
              ],
            ),
            child: BottomNavigationBar(
              type: BottomNavigationBarType.fixed,
              iconSize: 26,
              backgroundColor: const Color(0xFFECEFEF),
              selectedItemColor: AppColors.primary,
              unselectedItemColor: const Color.fromARGB(255, 161, 163, 168),
              showUnselectedLabels: true,
              elevation: 5,
              showSelectedLabels: true,
              currentIndex: _selectedIndex,
              unselectedLabelStyle: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
              onTap: _onItemTapped,
              items: <BottomNavigationBarItem>[
                BottomNavigationBarItem(
                  icon: HugeIcon(
                    icon: HugeIcons.strokeRoundedHome03,
                    color: _selectedIndex == 0
                        ? AppColors.primary
                        : const Color(0xFF78839A),
                  ),
                  label: 'Acceuil',
                ),
                BottomNavigationBarItem(
                  icon: HugeIcon(
                    icon: HugeIcons.strokeRoundedPlant04,
                    color: _selectedIndex == 1
                        ? AppColors.primary
                        : const Color(0xFF78839A),
                  ),
                  label: 'bien-être',
                ),
                BottomNavigationBarItem(
                  icon: HugeIcon(
                    icon: HugeIcons.strokeRoundedBookOpen02,
                    color: _selectedIndex == 2
                        ? AppColors.primary
                        : const Color(0xFF78839A),
                  ),
                  label: 'Prières',
                ),

                BottomNavigationBarItem(
                  icon: HugeIcon(
                    icon: HugeIcons.strokeRoundedSetting07,
                    color: _selectedIndex == 4
                        ? AppColors.primary
                        : const Color(0xFF78839A),
                  ),
                  label: 'Paramètres',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _onItemTapped(int index) {
    if (!mounted) return;
    HapticFeedback.selectionClick();
    setState(() {
      _selectedIndex = index;
    });
  }
}
