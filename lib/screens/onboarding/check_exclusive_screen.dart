import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../resources/routes/routes_name.dart';
import '../../resources/widgets/wedlock_footer.dart';
import '../../resources/widgets/wedlock_footer_buttons.dart';
import '../../theme/wedlock_theme.dart';
import '../controllers/userType_Controller.dart';
import 'exclusive_criteria.dart';

class CheckExclusiveScreen extends StatefulWidget {
  const CheckExclusiveScreen({super.key});

  @override
  State<CheckExclusiveScreen> createState() => _CheckExclusiveScreenState();
}

class _CheckExclusiveScreenState extends State<CheckExclusiveScreen> {
  final Set<String> _ticked = <String>{};

  List<Criterion> get _all =>
      kExclusiveCriteria.expand((CriterionGroup g) => g.items).toList();

  List<Criterion> get _needed =>
      _all.where((Criterion c) => !c.alreadyMet).toList();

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
                  for (final CriterionGroup g in kExclusiveCriteria) ...<Widget>[
                    _GroupHeading(g.heading),
                    const SizedBox(height: 8),
                    Container(
                      decoration: BoxDecoration(
                        color: WedlockExclusive.surface,
                        borderRadius: BorderRadius.circular(WedlockShape.card),
                      ),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 6),
                      child: Column(
                        children: <Widget>[
                          for (final Criterion c in g.items)
                            _CriterionRow(
                              criterion: c,
                              ticked: c.alreadyMet ||
                                  _ticked.contains(c.statement),
                              onChanged: c.alreadyMet
                                  ? null
                                  : (bool v) => setState(() => v
                                      ? _ticked.add(c.statement)
                                      : _ticked.remove(c.statement)),
                            ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],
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

class _GroupHeading extends StatelessWidget {
  const _GroupHeading(this.text);
  final String text;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(left: 4),
        child: Text(
          text.toUpperCase(),
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.8,
            color: WedlockExclusive.textMuted,
          ),
        ),
      );
}

class _CriterionRow extends StatelessWidget {
  const _CriterionRow({
    required this.criterion,
    required this.ticked,
    required this.onChanged,
  });

  final Criterion criterion;
  final bool ticked;
  final ValueChanged<bool>? onChanged;

  @override
  Widget build(BuildContext context) {
    final bool fixed = onChanged == null;
    final Widget row = Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          SizedBox(
            width: 26,
            height: 26,
            child: fixed
                ? const DecoratedBox(
                    decoration: BoxDecoration(
                      color: Colors.white24,
                      borderRadius: BorderRadius.all(Radius.circular(6)),
                    ),
                    child: Icon(Icons.check, size: 18, color: Colors.white),
                  )
                : Checkbox(
                    value: ticked,
                    onChanged: (bool? v) => onChanged!(v ?? false),
                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    visualDensity: VisualDensity.compact,
                    side: const BorderSide(color: Colors.white, width: 2),
                    fillColor:
                        const WidgetStatePropertyAll<Color>(Colors.white),
                    checkColor: WedlockExclusive.page,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(6)),
                  ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Expanded(
                      child: Text(
                        criterion.statement,
                        style: const TextStyle(
                          fontSize: 17,
                          height: 1.35,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                          leadingDistribution: TextLeadingDistribution.even,
                        ),
                      ),
                    ),
                    if (fixed)
                      const Padding(
                        padding: EdgeInsets.only(left: 8, top: 3),
                        child: Text(
                          'Confirmed',
                          style: TextStyle(
                            fontSize: 12,
                            color: WedlockExclusive.textMuted,
                          ),
                        ),
                      ),
                  ],
                ),
                if (criterion.note != null) ...<Widget>[
                  const SizedBox(height: 4),
                  Text(
                    criterion.note!,
                    style: const TextStyle(
                      fontSize: 14,
                      height: 1.4,
                      color: WedlockExclusive.textMuted,
                      leadingDistribution: TextLeadingDistribution.even,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );

    if (fixed) {
      return Semantics(
        label: '${criterion.statement} Already confirmed.',
        child: row,
      );
    }
    return Semantics(
      checked: ticked,
      label: criterion.note == null
          ? criterion.statement
          : '${criterion.statement} ${criterion.note}',
      child: InkWell(onTap: () => onChanged!(!ticked), child: row),
    );
  }
}
