import 'package:wedlock_application/resources/colors/app_color.dart';
import 'package:wedlock_application/resources/colors/wedlock_palette.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../resources/routes/routes_name.dart';
import '../../resources/widgets/wedlock_app_bar.dart';
import '../../theme/wedlock_theme.dart';
import '../controllers/plan_and_subscription_controller.dart';
import '../controllers/userType_Controller.dart';

/// The Plans tab — kit section 21, two states:
///
///   free  (Standard)   YOUR PLAN / Standard / "Free, with no end date." /
///                      what it includes / [See Premium and Exclusive]
///   paid               YOUR PLAN / Premium / "Active until 14 March 2027" /
///                      progress bar + "52 days left" / what it includes /
///                      fixed-term note / [Change plan]
///
/// Deliberately NOT shown: "0 of 0 Days", "Active until N/A", "Per Month",
/// the "Popular" badge, and the GST sentence (that belongs on the plan
/// comparison screen, where prices are shown).
class PlanAndBillingScreen extends StatelessWidget {
  /// false when used as a bottom-nav tab (nothing to go back to).
  final bool showBack;
  const PlanAndBillingScreen({super.key, this.showBack = true});

  static String _summary(String plan) {
    switch (plan.toLowerCase()) {
      case 'premium':
        return 'Full profiles, unlimited messages, video calls';
      case 'exclusive':
        return 'Introductions by a person, priority in searches';
      default:
        return 'Create a profile, browse and send interests.';
    }
  }

  /// "2027-03-14T00:00:00Z" -> "14 March 2027". Anything unparseable is
  /// shown as the server sent it.
  static String _formatDate(String raw) {
    final DateTime? d = DateTime.tryParse(raw);
    return d == null ? raw : DateFormat('d MMMM yyyy').format(d.toLocal());
  }

  @override
  Widget build(BuildContext context) {
    final PanAndSubscriptionController controller =
        Get.put(PanAndSubscriptionController());
    final UserTypeController userTypeController = Get.put(UserTypeController());

    return SafeArea(
      child: Scaffold(
        backgroundColor: WedlockLight.page,
        appBar: const WedlockAppBar(title: 'Plans'),
        body: ListView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
          children: [
            Obx(() {
              final billingData = controller.billingInfo.value.data;
              final String plan = billingData?.currentPlan ??
                  (userTypeController.userType.value.isNotEmpty
                      ? userTypeController.userType.value
                      : 'Standard');
              final int totalDays = billingData?.totalDays ?? 0;
              final int daysLeft =
                  (billingData?.remainingDays ?? 0).clamp(0, 99999);
              final String? expiry = billingData?.expirationDate;
              final bool isFree = plan == 'Standard' ||
                  totalDays <= 0 ||
                  expiry == null ||
                  expiry.isEmpty ||
                  expiry == 'N/A';
              // Fills as the term is used; the label counts DOWN.
              final double used = totalDays > 0
                  ? (1 - daysLeft / totalDays).clamp(0.0, 1.0)
                  : 0.0;

              final bool isExclusive = plan.toLowerCase() == 'exclusive';
              final Color accentColor =
                  isExclusive ? AppColor.primaryColor : AppColor.secondaryColor;

              const TextStyle body = TextStyle(
                fontSize: 16,
                height: 1.45,
                color: WedlockLight.textMuted,
                leadingDistribution: TextLeadingDistribution.even,
              );

              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: WedlockPalette.brand20,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'YOUR PLAN',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.8,
                            color: WedlockLight.textMuted,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          plan,
                          style: const TextStyle(
                            fontSize: 26,
                            height: 1.2,
                            fontWeight: FontWeight.w700,
                            color: WedlockLight.text,
                            leadingDistribution: TextLeadingDistribution.even,
                          ),
                        ),
                        const SizedBox(height: 6),
                        if (isFree)
                          const Text('Free, with no end date.', style: body)
                        else ...[
                          Text('Active until ${_formatDate(expiry)}',
                              style: body),
                          const SizedBox(height: 14),
                          Row(
                            children: [
                              Expanded(
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(999),
                                  child: LinearProgressIndicator(
                                    value: used,
                                    minHeight: 8,
                                    backgroundColor: WedlockPalette.track,
                                    valueColor:
                                        const AlwaysStoppedAnimation<Color>(
                                            WedlockLight.brand),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Text(
                                daysLeft == 1
                                    ? '1 day left'
                                    : '$daysLeft days left',
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: WedlockLight.text,
                                ),
                              ),
                            ],
                          ),
                        ],
                        const SizedBox(height: 18),
                        Text(
                          _summary(plan),
                          style: body.copyWith(color: WedlockLight.text),
                        ),
                        if (!isFree) ...[
                          const SizedBox(height: 14),
                          const Text(
                            'Fixed-term plan. Does not renew automatically. '
                            'We will remind you before it ends.',
                            style: TextStyle(
                              fontSize: 14,
                              height: 1.45,
                              color: WedlockLight.textMuted,
                            ),
                          ),
                        ],
                        const SizedBox(height: 22),
                        FilledButton(
                          onPressed: () =>
                              Get.toNamed(RouteName.subscriptionPlanScreen),
                          style: FilledButton.styleFrom(
                            backgroundColor: accentColor,
                            foregroundColor: WedlockLight.onBrand,
                            minimumSize: const Size.fromHeight(52),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12)),
                            textStyle: const TextStyle(
                                fontSize: 16, fontWeight: FontWeight.w600),
                          ),
                          child: Text(isFree
                              ? 'See Premium and Exclusive'
                              : 'Change plan'),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  const Text(
                    'You can change plan at any time.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        fontSize: 14, color: WedlockLight.textMuted),
                  ),
                  const SizedBox(height: 16),
                ],
              );
            }),
            // Payment history: a simple list, newest first as the server
            // sends it. Only shown when there is history.
            Obx(() {
              final items = controller.subscriptionHistory;
              if (items.isEmpty) return const SizedBox.shrink();
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.only(top: 8, bottom: 10),
                    child: Text(
                      'Payment history',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                        color: WedlockLight.text,
                      ),
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: WedlockLight.page,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: WedlockLight.line),
                    ),
                    child: Column(
                      children: [
                        for (int i = 0; i < items.length; i++) ...[
                          if (i > 0)
                            const Divider(
                                height: 1,
                                thickness: 1,
                                color: WedlockLight.line),
                          _HistoryRow(
                            plan: items[i].planName,
                            date: items[i].purchaseDate,
                            amount: items[i].amount,
                            orderId: items[i].orderId,
                            status: items[i].paymentStatus,
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              );
            }),
            const SizedBox(
              height: 100,
            ),
          ],
        ),
      ),
    );
  }
}

/// One payment: plan and amount on the first line, date and order number
/// below in muted text. Replaces a 650px-wide DataTable with checkboxes that
/// scrolled sideways and wrapped the order number onto two lines.
class _HistoryRow extends StatelessWidget {
  const _HistoryRow({this.plan, this.date, this.amount, this.orderId, this.status});

  final String? plan;
  final String? date;
  final String? amount;
  final String? orderId;
  final String? status;

  String get _date {
    final String raw = (date ?? '').trim();
    final DateTime? d = DateTime.tryParse(raw);
    return d == null ? raw : DateFormat('d MMM yyyy').format(d.toLocal());
  }

  String get _amount {
    final String raw = (amount ?? '').trim();
    if (raw.isEmpty) return '';
    return double.tryParse(raw) != null ? 'A\$$raw' : raw;
  }

  bool get _failed {
    final String s = (status ?? '').toLowerCase();
    return s.contains('fail') || s.contains('cancel') || s.contains('refund');
  }

  @override
  Widget build(BuildContext context) {
    const TextStyle strong = TextStyle(
        fontSize: 15, fontWeight: FontWeight.w600, color: WedlockLight.text);
    const TextStyle muted =
        TextStyle(fontSize: 13, height: 1.35, color: WedlockLight.textMuted);
    final String meta = [
      if (_date.isNotEmpty) _date,
      if ((orderId ?? '').isNotEmpty) 'Order ${orderId!}',
    ].join('  ·  ');

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(plan?.isNotEmpty == true ? plan! : 'Plan',
                    maxLines: 1, overflow: TextOverflow.ellipsis, style: strong),
                if (meta.isNotEmpty) ...[
                  const SizedBox(height: 3),
                  Text(meta,
                      maxLines: 2, overflow: TextOverflow.ellipsis, style: muted),
                ],
              ],
            ),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(_amount, style: strong),
              if (_failed) ...[
                const SizedBox(height: 3),
                Text(status!,
                    style: muted.copyWith(color: WedlockLight.badge)),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

class CheckboxController extends GetxController {
  var isChecked = false.obs;

  void toggleCheckbox(bool? value) {
    isChecked.value = value ?? false;
  }
}
