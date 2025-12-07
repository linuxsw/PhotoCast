import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../common/widgets/sky_card.dart';

class AddTripPage extends StatefulWidget {
  const AddTripPage({super.key});

  @override
  State<AddTripPage> createState() => _AddTripPageState();
}

class _AddTripPageState extends State<AddTripPage> {
  final _formKey = GlobalKey<FormState>();
  final _titleCtrl = TextEditingController();
  DateTimeRange? _dateRange;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(tr('add_trip.title')),
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              SkyCard(
                title: tr('add_trip.section_plan'),
                subtitle: tr('add_trip.section_plan_desc'),
                icon: Icons.map_outlined,
                onTap: () {},
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _titleCtrl,
                decoration: InputDecoration(
                  labelText: tr('add_trip.trip_name'),
                  border: const OutlineInputBorder(),
                ),
                validator: (v) => (v == null || v.trim().isEmpty) ? tr('common.required') : null,
              ),
              const SizedBox(height: 12),
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(tr('add_trip.date_range')),
                subtitle: Text(_dateRange == null
                    ? tr('add_trip.pick_range')
                    : '${DateFormat.yMMMd(context.locale.toLanguageTag()).format(_dateRange!.start)} — '
                      '${DateFormat.yMMMd(context.locale.toLanguageTag()).format(_dateRange!.end)}'),
                trailing: const Icon(Icons.date_range),
                onTap: () async {
                  final now = DateTime.now();
                  final picked = await showDateRangePicker(
                    context: context,
                    firstDate: DateTime(now.year - 1),
                    lastDate: DateTime(now.year + 2),
                    initialDateRange: _dateRange ?? DateTimeRange(start: now, end: now.add(const Duration(days: 2))),
                  );
                  if (picked != null) setState(() => _dateRange = picked);
                },
              ),
              const SizedBox(height: 12),
              FilledButton.icon(
                icon: const Icon(Icons.save_outlined),
                label: Text(tr('common.save')),
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    // TODO: Save to local DB (Hive/SQLite) and enqueue sync
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(tr('add_trip.saved_locally'))),
                    );
                  }
                },
              ),
              const SizedBox(height: 24),
              OutlinedButton.icon(
                icon: const Icon(Icons.hiking_outlined),
                label: Text(tr('add_trail.goto')),
                onPressed: () => context.push('/add-trail'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
