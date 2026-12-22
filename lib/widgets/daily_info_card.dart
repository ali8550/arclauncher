import 'dart:async';
import 'dart:convert';

import 'package:arclauncher/providers/settings_service.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';

class DailyInfoCard extends StatefulWidget {
  const DailyInfoCard({super.key});

  @override
  State<DailyInfoCard> createState() => _DailyInfoCardState();
}

class _DailyInfoCardState extends State<DailyInfoCard> {
  late Future<Map<String, dynamic>?> _prayers;
  late Future<List<Map<String, dynamic>>?> _fixtures;

  @override
  void initState() {
    super.initState();
    _prayers = _loadPrayers();
    _fixtures = Future.value(null);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final key = context.read<SettingsService>().footballApiKey;
      if (key.isNotEmpty) setState(() => _fixtures = _loadFixtures(key));
    });
  }

  Future<Map<String, dynamic>?> _loadPrayers() async {
    try {
      final today = DateTime.now();
      final date = '${today.day.toString().padLeft(2, '0')}-${today.month.toString().padLeft(2, '0')}-${today.year}';
      final uri = Uri.https('api.aladhan.com', '/v1/timingsByCity/$date', {
        'city': 'Baghdad',
        'country': 'Iraq',
        'method': '0', // Jafari / Shia Ithna-Ashari
      });
      final response = await http.get(uri).timeout(const Duration(seconds: 12));
      if (response.statusCode != 200) return null;
      return (jsonDecode(response.body) as Map<String, dynamic>)['data'] as Map<String, dynamic>?;
    } catch (_) {
      return null;
    }
  }

  Future<List<Map<String, dynamic>>?> _loadFixtures(String apiKey) async {
    if (apiKey.trim().isEmpty) return null;
    try {
      final today = DateTime.now();
      final date = '${today.year}-${today.month.toString().padLeft(2, '0')}-${today.day.toString().padLeft(2, '0')}';
      final uri = Uri.https('v3.football.api-sports.io', '/fixtures', {'date': date, 'timezone': 'Asia/Baghdad'});
      final response = await http.get(uri, headers: {'x-apisports-key': apiKey}).timeout(const Duration(seconds: 15));
      if (response.statusCode != 200) return null;
      final body = jsonDecode(response.body) as Map<String, dynamic>;
      final errors = body['errors'];
      if (errors is Map && errors.isNotEmpty) return null;
      return ((body['response'] as List<dynamic>?) ?? const [])
          .take(3)
          .whereType<Map<String, dynamic>>()
          .toList();
    } catch (_) {
      return null;
    }
  }

  Future<void> _editApiKey(BuildContext context, SettingsService settings) async {
    final controller = TextEditingController(text: settings.footballApiKey);
    final value = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('مفتاح API-Football'),
        content: TextField(controller: controller, autofocus: true, obscureText: true, decoration: const InputDecoration(labelText: 'مفتاح API')),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('إلغاء')),
          FilledButton(onPressed: () => Navigator.pop(context, controller.text), child: const Text('حفظ')),
        ],
      ),
    );
    controller.dispose();
    if (value != null) {
      await settings.setFootballApiKey(value);
      if (mounted) setState(() => _fixtures = _loadFixtures(value));
    }
  }

  String _sistaniHijriEstimate(DateTime date) {
    // Forecast first days from the Office's 1448 AH crescent calendar for Najaf.
    final starts = <DateTime>[
      DateTime(2026, 6, 17), DateTime(2026, 7, 16), DateTime(2026, 8, 15),
      DateTime(2026, 9, 13), DateTime(2026, 10, 13), DateTime(2026, 11, 12),
      DateTime(2026, 12, 11), DateTime(2027, 1, 10), DateTime(2027, 2, 9),
      DateTime(2027, 3, 10), DateTime(2027, 4, 8), DateTime(2027, 5, 8),
    ];
    const months = ['محرّم', 'صفر', 'ربيع الأول', 'ربيع الآخر', 'جمادى الأولى', 'جمادى الآخرة', 'رجب', 'شعبان', 'رمضان', 'شوّال', 'ذو القعدة', 'ذو الحجة'];
    final day = DateTime(date.year, date.month, date.day);
    if (day.isBefore(starts.first) || day.isAfter(DateTime(2027, 6, 6))) return 'تقويم ١٤٤٨هـ فقط';
    for (var i = starts.length - 1; i >= 0; i--) {
      if (!day.isBefore(starts[i])) return '${day.difference(starts[i]).inDays + 1} ${months[i]} ١٤٤٨هـ';
    }
    return 'تقويم ١٤٤٨هـ فقط';
  }

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsService>();
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('معلومات اليوم · بغداد', style: theme.textTheme.titleMedium),
            const SizedBox(height: 8),
            Text('التاريخ الهجري: ${_sistaniHijriEstimate(DateTime.now())} (توقّع فلكي لأفق النجف)'),
            const SizedBox(height: 6),
            FutureBuilder<Map<String, dynamic>?>(
              future: _prayers,
              builder: (context, snapshot) {
                final timings = snapshot.data?['timings'] as Map<String, dynamic>?;
                if (snapshot.connectionState == ConnectionState.waiting) return const Text('تحميل مواقيت الصلاة…');
                if (timings == null) return const Text('تعذّر تحميل مواقيت الصلاة الجعفرية');
                return Text('الصلاة (جعفري): الفجر ${timings['Fajr']} · الظهر ${timings['Dhuhr']} · العصر ${timings['Asr']} · المغرب ${timings['Maghrib']} · العشاء ${timings['Isha']}');
              },
            ),
            const SizedBox(height: 6),
            FutureBuilder<List<Map<String, dynamic>>?>(
              future: _fixtures,
              builder: (context, snapshot) {
                if (settings.footballApiKey.isEmpty) {
                  return TextButton.icon(onPressed: () => _editApiKey(context, settings), icon: const Icon(Icons.sports_soccer), label: const Text('أضف مفتاح المباريات لعرض جدول اليوم'));
                }
                if (snapshot.connectionState == ConnectionState.waiting) return const Text('تحميل مباريات اليوم…');
                final fixtures = snapshot.data;
                if (fixtures == null) return const Text('تعذّر جلب المباريات؛ تحقق من المفتاح أو حدّ الاستخدام');
                if (fixtures.isEmpty) return const Text('لا توجد مباريات مجدولة اليوم');
                return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  for (final item in fixtures)
                    Builder(builder: (_) {
                      final teams = item['teams'] as Map<String, dynamic>? ?? const {};
                      final goals = item['goals'] as Map<String, dynamic>? ?? const {};
                      final home = teams['home']?['name'] ?? '—';
                      final away = teams['away']?['name'] ?? '—';
                      final h = goals['home'];
                      final a = goals['away'];
                      return Padding(padding: const EdgeInsets.only(top: 4), child: Text('$home  ${h ?? '–'} : ${a ?? '–'}  $away'));
                    }),
                ]);
              },
            ),
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: TextButton.icon(
                onPressed: () => setState(() {
                  _prayers = _loadPrayers();
                  _fixtures = _loadFixtures(settings.footballApiKey);
                }),
                icon: const Icon(Icons.refresh),
                label: const Text('تحديث'),
              ),
            ),
          ]),
        ),
      ),
    );
  }
}
