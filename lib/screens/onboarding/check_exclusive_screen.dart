import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../resources/routes/routes_name.dart';
import '../../resources/widgets/wedlock_footer.dart';
import '../../resources/widgets/wedlock_footer_buttons.dart';
import '../../theme/wedlock_theme.dart';
import '../controllers/userType_Controller.dart';
import 'exclusive_criteria.dart';
import 'exclusive_criteria_list.dart';

class CheckExclusiveScreen extends StatefulWidget {
  const CheckExclusiveScreen({super.key});

  @override
  State<CheckExclusiveScreen> createState() => _CheckExclusiveScreenState();
}

class _CheckExclusiveScreenState extends State<CheckExclusiveScreen> {
  final Set<String> _ticked = <String>{};

  List<Criterion> get _needed => exclusiveCriteriaToTick;

  int get _done =>
      _needed.where((Criterion c) => _ticked.contains(c.statement)).length;

  bool get _complete => _done == _needed.length;

  Future<void> _onContinue() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    await pref.setString('userType', 'Exclusive');
    Get.put(UserTypeController()).userType.value = 'Exclusive';
    Get.toNamed(RouteName.beforeWeStartScreen);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: WedlockExclusive.page,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: <Widget>[
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(
                    kWedlockGutter, 8, kWedlockGutter, 16),
                children: <Widget>[
                  const SizedBox(height: 8),
                  Center(
                    child: SizedBox(
                      width: 150,
                      height: 80,
                      child: Image.asset(
                        'assets/images/splash_logo.png',
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Exclusive matchmaking',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 24,
                      height: 1.25,
                      fontWeight: FontWeight.w700,
                      color: WedlockExclusive.text,
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Exclusive is a smaller, slower service. These are the '
                    'things we ask of everyone in it.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 17,
                      height: 1.45,
                      color: WedlockExclusive.text,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Please confirm each one to continue.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 14,
                      height: 1.4,
                      color: WedlockExclusive.textMuted,
                    ),
                  ),
                  const SizedBox(height: 20),
                  ExclusiveCriteriaList(
                    ticked: _ticked,
                    onChanged: (Criterion c, bool v) => setState(() => v
                        ? _ticked.add(c.statement)
                        : _ticked.remove(c.statement)),
                  ),
                ],
              ),
            ),
            WedlockFooter(
              above: !_complete
                  ? Text(
                      '$_done of ${_needed.length} confirmed',
                      style: const TextStyle(
                        fontSize: 14,
                        color: WedlockExclusive.textMuted,
                      ),
                    )
                  : null,
              child: WedlockFooterButtons(
                primaryLabel: 'Continue',
                onPrimary: _complete ? _onContinue : null,
                surface: WedlockExclusive.page,
                onSurface: WedlockExclusive.buttonLabel,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
