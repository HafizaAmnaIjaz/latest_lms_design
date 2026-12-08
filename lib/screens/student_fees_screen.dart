import 'package:flutter/material.dart';
import 'package:lms_design/core/brand_theme/brand_theme_platter.dart';
import 'package:lms_design/widgets/brand_ambient_background.dart';
import 'package:lms_design/widgets/brand_app_bar.dart';
import 'package:lms_design/widgets/brand_buttons.dart';
import 'package:lms_design/widgets/brand_text_field.dart';

class _FeeAccount {
  const _FeeAccount({
    required this.id,
    required this.course,
    required this.enrollment,
    this.fee,
    this.finalFee,
    this.nextDue,
    this.dueDate,
    this.method = 'Instalment',
    this.mode = 'Cash',
  });

  final String id;
  final String course;
  final String enrollment;
  final int? fee;
  final int? finalFee;
  final int? nextDue;
  final String? dueDate;
  final String method;
  final String mode;
}

class _FeeReceipt {
  const _FeeReceipt({
    required this.id,
    required this.accountId,
    required this.amount,
    required this.status,
    required this.date,
    required this.method,
    required this.mode,
    required this.notes,
  });

  final String id;
  final String accountId;
  final int amount;
  final String status; // Approved, Pending
  final String date;
  final String method;
  final String mode;
  final String notes;
}

/// Flutter widget version of `app/screens/student-fees.html`.
class StudentFeesScreen extends StatefulWidget {
  const StudentFeesScreen({super.key});

  @override
  State<StudentFeesScreen> createState() => _StudentFeesScreenState();
}

class _StudentFeesScreenState extends State<StudentFeesScreen> {
  int _tabIndex = 0; // 0 = Course accounts, 1 = Payment history
  final _searchCtrl = TextEditingController();
  String _search = '';

  static const List<_FeeAccount> _accounts = [
    _FeeAccount(
      id: 'ielts-1',
      course: 'IELTS',
      enrollment: 'Enrollment 01',
      fee: 32000,
      finalFee: 30000,
      nextDue: 7000,
      dueDate: '02 Jan 2027',
    ),
    _FeeAccount(
      id: 'ielts-2',
      course: 'IELTS',
      enrollment: 'Enrollment 02',
      fee: 32000,
      finalFee: 30000,
      nextDue: 7000,
      dueDate: '02 Jan 2027',
    ),
    _FeeAccount(
      id: 'web',
      course: 'Web Development',
      enrollment: 'Enrollment 01',
      fee: 45000,
      finalFee: 40000,
      nextDue: 5000,
      dueDate: '03 Dec 2026',
    ),
    _FeeAccount(
      id: 'problem',
      course: 'Advanced Problem Solving',
      enrollment: 'Enrollment 01',
    ),
    _FeeAccount(
      id: 'elementary',
      course: 'Elementary Level 50 & 60 WPM',
      enrollment: 'Enrollment 01',
    ),
    _FeeAccount(
      id: 'secondary',
      course: 'Secondary Level 70 & 80 WPM',
      enrollment: 'Enrollment 01',
    ),
  ];

  final List<_FeeReceipt> _receipts = [
    const _FeeReceipt(
      id: 'HX-1040',
      accountId: 'ielts-1',
      amount: 8000,
      status: 'Approved',
      date: '04 Nov 2026',
      method: 'Instalment',
      mode: 'Cash',
      notes: 'Sample opening payment',
    ),
    const _FeeReceipt(
      id: 'HX-1041',
      accountId: 'ielts-2',
      amount: 14000,
      status: 'Approved',
      date: '04 Nov 2026',
      method: 'Instalment',
      mode: 'Cash',
      notes: 'Sample opening payment',
    ),
    const _FeeReceipt(
      id: 'HX-1042',
      accountId: 'web',
      amount: 6000,
      status: 'Approved',
      date: '04 Nov 2026',
      method: 'Instalment',
      mode: 'Cash',
      notes: 'Sample opening payment',
    ),
  ];

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  int _paid(_FeeAccount a) => _receipts
      .where((r) => r.accountId == a.id && r.status == 'Approved')
      .fold(0, (n, r) => n + r.amount);

  int _pending(_FeeAccount a) => _receipts
      .where((r) => r.accountId == a.id && r.status == 'Pending')
      .fold(0, (n, r) => n + r.amount);

  int? _balance(_FeeAccount a) =>
      a.finalFee == null ? null : (a.finalFee! - _paid(a)).clamp(0, 9999999);

  String _pkr(int amount) {
    final s = amount.toString();
    final buf = StringBuffer();
    for (int i = 0; i < s.length; i++) {
      final fromRight = s.length - i;
      if (i > 0 && fromRight % 3 == 0) buf.write(',');
      buf.write(s[i]);
    }
    return 'PKR $buf';
  }

  void _openAccountSheet(_FeeAccount a) {
    final p = context.p;
    final bal = _balance(a);
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: p.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) {
        final sp = ctx.p;
        return Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'COURSE FEE ACCOUNT',
                style: sp.style(
                  10.5,
                  w: FontWeight.w700,
                  color: sp.primary,
                  spacing: 1.0,
                ),
              ),
              const SizedBox(height: 4),
              Text(a.course, style: sp.style(20, w: FontWeight.w700)),
              Text(
                '${a.enrollment} · Khalid · HX-0174',
                style: sp.style(12.5, color: sp.muted),
              ),
              const SizedBox(height: 14),
              if (a.finalFee == null)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: sp.primarySoft,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Text(
                    'Fee details are not configured yet for this enrollment.',
                    style: sp.style(13, color: sp.muted),
                  ),
                )
              else ...[
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: sp.primarySoft,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: sp.border),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: _FeeKeyVal('Final fee', _pkr(a.finalFee!)),
                      ),
                      Expanded(child: _FeeKeyVal('Paid', _pkr(_paid(a)))),
                      Expanded(child: _FeeKeyVal('Balance', _pkr(bal ?? 0))),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                BrandPrimaryButton(
                  label: 'Submit payment proof ↑',
                  onPressed: () {
                    Navigator.of(ctx).pop();
                    _openSubmitProofSheet(initialAccountId: a.id);
                  },
                ),
              ],
            ],
          ),
        );
      },
    );
  }

  void _openSubmitProofSheet({String? initialAccountId}) {
    final p = context.p;
    final eligible = _accounts
        .where(
          (a) => a.finalFee != null && (_balance(a) ?? 0) - _pending(a) > 0,
        )
        .toList();
    if (eligible.isEmpty) return;

    String selectedId = eligible.any((a) => a.id == initialAccountId)
        ? initialAccountId!
        : eligible.first.id;
    final amountCtrl = TextEditingController(text: '5000');
    final modeCtrl = ValueNotifier<String>('Bank transfer');
    final noteCtrl = TextEditingController();
    final formKey = GlobalKey<FormState>();

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: p.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) {
        final sp = ctx.p;
        return Padding(
          padding: EdgeInsets.fromLTRB(
            20,
            16,
            20,
            MediaQuery.of(ctx).viewInsets.bottom + 24,
          ),
          child: Form(
            key: formKey,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Submit payment proof',
                    style: sp.style(20, w: FontWeight.w700),
                  ),
                  const SizedBox(height: 14),
                  DropdownButtonFormField<String>(
                    isExpanded: true,
                    initialValue: selectedId,
                    dropdownColor: sp.surface,
                    items: eligible
                        .map(
                          (a) => DropdownMenuItem(
                            value: a.id,
                            child: Text('${a.course} · ${a.enrollment}'),
                          ),
                        )
                        .toList(),
                    onChanged: (v) {
                      if (v != null) selectedId = v;
                    },
                  ),
                  const SizedBox(height: 12),
                  BrandTextField(
                    controller: amountCtrl,
                    label: 'Amount paid (PKR)',
                    keyboardType: TextInputType.number,
                    validator: (v) {
                      final val = int.tryParse((v ?? '').trim());
                      if (val == null || val <= 0) return 'Enter valid amount';
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),
                  ValueListenableBuilder<String>(
                    valueListenable: modeCtrl,
                    builder: (_, mode, __) => DropdownButtonFormField<String>(
                      isExpanded: true,
                      initialValue: mode,
                      dropdownColor: sp.surface,
                      items: const [
                        DropdownMenuItem(
                          value: 'Bank transfer',
                          child: Text('Bank transfer'),
                        ),
                        DropdownMenuItem(value: 'Cash', child: Text('Cash')),
                        DropdownMenuItem(
                          value: 'Easypaisa',
                          child: Text('Easypaisa'),
                        ),
                        DropdownMenuItem(
                          value: 'JazzCash',
                          child: Text('JazzCash'),
                        ),
                      ],
                      onChanged: (v) {
                        if (v != null) modeCtrl.value = v;
                      },
                    ),
                  ),
                  const SizedBox(height: 12),
                  BrandTextField(
                    controller: noteCtrl,
                    label: 'Reference / remarks (optional)',
                    hint: 'Transaction ID or note',
                  ),
                  const SizedBox(height: 16),
                  BrandPrimaryButton(
                    label: 'Save proof for review ↑',
                    onPressed: () {
                      if (!formKey.currentState!.validate()) return;
                      final amount = int.parse(amountCtrl.text.trim());
                      setState(() {
                        _receipts.insert(
                          0,
                          _FeeReceipt(
                            id: 'PR-${_receipts.length + 1043}',
                            accountId: selectedId,
                            amount: amount,
                            status: 'Pending',
                            date: 'Just now',
                            method: 'Instalment',
                            mode: modeCtrl.value,
                            notes: noteCtrl.text.trim().isEmpty
                                ? 'Payment proof uploaded'
                                : noteCtrl.text.trim(),
                          ),
                        );
                        _tabIndex = 1;
                      });
                      Navigator.of(ctx).pop();
                    },
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final p = context.p;
    final configured = _accounts.where((a) => a.finalFee != null).toList();
    final totalFees = configured.fold<int>(0, (n, a) => n + a.finalFee!);
    final totalPaid = configured.fold<int>(0, (n, a) => n + _paid(a));
    final totalDue = configured.fold<int>(0, (n, a) => n + (_balance(a) ?? 0));
    final pendingTotal = _receipts
        .where((r) => r.status == 'Pending')
        .fold<int>(0, (n, r) => n + r.amount);

    final q = _search.trim().toLowerCase();
    final filteredAccounts = _accounts
        .where(
          (a) =>
              q.isEmpty ||
              a.course.toLowerCase().contains(q) ||
              a.enrollment.toLowerCase().contains(q),
        )
        .toList();
    final filteredReceipts = _receipts.where((r) {
      final acc = _accounts.firstWhere((a) => a.id == r.accountId);
      return q.isEmpty ||
          acc.course.toLowerCase().contains(q) ||
          r.id.toLowerCase().contains(q);
    }).toList();

    return Scaffold(
      backgroundColor: p.bg,
      appBar: const BrandPublicHeader(title: 'Fee details', showBack: true),
      body: BrandAmbientBackground(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(18, 18, 18, 32),
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Fee details',
                        style: p.style(26, w: FontWeight.w700, spacing: -0.6),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Your course fees, payments and receipts in one ledger.',
                        style: p.style(13.5, color: p.muted),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: _openSubmitProofSheet,
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(0, 40),
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                  ),
                  child: const Text('Submit proof ↑'),
                ),
              ],
            ),
            const SizedBox(height: 16),

            GridView.count(
              crossAxisCount: 2,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: 1.85,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                _FeeSummaryTile(
                  label: 'Final course fees',
                  value: _pkr(totalFees),
                ),
                _FeeSummaryTile(
                  label: 'Approved paid',
                  value: _pkr(totalPaid),
                  accent: StatusColors.success,
                ),
                _FeeSummaryTile(
                  label: 'Outstanding balance',
                  value: _pkr(totalDue),
                  accent: p.primary,
                ),
                _FeeSummaryTile(
                  label: 'Pending review',
                  value: _pkr(pendingTotal),
                  accent: StatusColors.warning,
                ),
              ],
            ),
            const SizedBox(height: 16),

            Container(
              padding: const EdgeInsets.all(4),
              decoration: p.card(radius: 14, shadow: false),
              child: Row(
                children: [
                  Expanded(
                    child: _FeeTabBtn(
                      label: 'Course accounts (${_accounts.length})',
                      selected: _tabIndex == 0,
                      onTap: () => setState(() => _tabIndex = 0),
                    ),
                  ),
                  const SizedBox(width: 4),
                  Expanded(
                    child: _FeeTabBtn(
                      label: 'Payment history (${_receipts.length})',
                      selected: _tabIndex == 1,
                      onTap: () => setState(() => _tabIndex = 1),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),

            TextField(
              controller: _searchCtrl,
              onChanged: (v) => setState(() => _search = v),
              style: p.style(14),
              decoration: InputDecoration(
                hintText: 'Search course or receipt',
                prefixIcon: Icon(Icons.search_rounded, color: p.muted),
              ),
            ),
            const SizedBox(height: 14),

            if (_tabIndex == 0)
              ...filteredAccounts.map((a) {
                final bal = _balance(a);
                final configuredAcc = a.finalFee != null;
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  decoration: p.card(radius: 18, shadow: true),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(18),
                    onTap: () => _openAccountSheet(a),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      a.course,
                                      style: p.style(16, w: FontWeight.w700),
                                    ),
                                    Text(
                                      a.enrollment,
                                      style: p.style(12, color: p.muted),
                                    ),
                                  ],
                                ),
                              ),
                              Text(
                                configuredAcc
                                    ? _pkr(bal ?? 0)
                                    : 'Not configured',
                                style: p.style(
                                  14,
                                  w: FontWeight.w700,
                                  color: configuredAcc ? p.primary : p.muted,
                                ),
                              ),
                            ],
                          ),
                          if (configuredAcc) ...[
                            const SizedBox(height: 10),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Final: ${_pkr(a.finalFee!)}',
                                  style: p.style(12, color: p.muted),
                                ),
                                Text(
                                  'Paid: ${_pkr(_paid(a))}',
                                  style: p.style(
                                    12,
                                    w: FontWeight.w600,
                                    color: StatusColors.success,
                                  ),
                                ),
                              ],
                            ),
                            if (a.nextDue != null) ...[
                              const SizedBox(height: 4),
                              Text(
                                'Next due: ${_pkr(a.nextDue!)} · ${a.dueDate}',
                                style: p.style(12, color: p.muted),
                              ),
                            ],
                          ],
                        ],
                      ),
                    ),
                  ),
                );
              })
            else
              ...filteredReceipts.map((r) {
                final acc = _accounts.firstWhere((a) => a.id == r.accountId);
                final approved = r.status == 'Approved';
                final color = approved
                    ? StatusColors.success
                    : StatusColors.warning;
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(16),
                  decoration: p.card(radius: 18, shadow: false),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${r.id} · ${acc.course}',
                              style: p.style(15, w: FontWeight.w700),
                            ),
                            Text(
                              '${r.date} · ${r.method} · ${r.mode}',
                              style: p.style(12, color: p.muted),
                            ),
                            if (r.notes.isNotEmpty)
                              Text(
                                r.notes,
                                style: p.style(11.5, color: p.muted),
                              ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            _pkr(r.amount),
                            style: p.style(14.5, w: FontWeight.w800),
                          ),
                          const SizedBox(height: 4),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 9,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: color.withAlpha(28),
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text(
                              r.status,
                              style: p.style(
                                11,
                                w: FontWeight.w700,
                                color: color,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              }),
          ],
        ),
      ),
    );
  }
}

class _FeeSummaryTile extends StatelessWidget {
  const _FeeSummaryTile({
    required this.label,
    required this.value,
    this.accent,
  });

  final String label;
  final String value;
  final Color? accent;

  @override
  Widget build(BuildContext context) {
    final p = context.p;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: p.card(radius: 16, shadow: false),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: p.style(11, color: p.muted),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: p.style(16, w: FontWeight.w800, color: accent ?? p.text),
          ),
        ],
      ),
    );
  }
}

class _FeeKeyVal extends StatelessWidget {
  const _FeeKeyVal(this.label, this.value);

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final p = context.p;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: p.style(10.5, color: p.muted)),
        const SizedBox(height: 2),
        Text(value, style: p.style(12.5, w: FontWeight.w700)),
      ],
    );
  }
}

class _FeeTabBtn extends StatelessWidget {
  const _FeeTabBtn({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final p = context.p;
    return Material(
      color: selected ? p.primary : Colors.transparent,
      borderRadius: BorderRadius.circular(10),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 6),
          child: Text(
            label,
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: p.style(
              12.5,
              w: FontWeight.w600,
              color: selected ? p.onPrimary : p.muted,
            ),
          ),
        ),
      ),
    );
  }
}
