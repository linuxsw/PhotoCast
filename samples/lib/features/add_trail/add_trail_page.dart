import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class AddTrailPage extends StatefulWidget {
  const AddTrailPage({super.key});

  @override
  State<AddTrailPage> createState() => _AddTrailPageState();
}

class _AddTrailPageState extends State<AddTrailPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _distanceCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(tr('add_trail.title'))),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              TextFormField(
                controller: _nameCtrl,
                decoration: InputDecoration(
                  labelText: tr('add_trail.trail_name'),
                  border: const OutlineInputBorder(),
                ),
                validator: (v) => (v == null || v.trim().isEmpty) ? tr('common.required') : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _distanceCtrl,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: tr('add_trail.distance_km'),
                  border: const OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(tr('add_trail.gpx_kml')),
                subtitle: Text(tr('add_trail.gpx_kml_desc')),
                trailing: const Icon(Icons.upload_file_outlined),
                onTap: () {
                  // TODO: file picker + upload to storage (later)
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(tr('add_trail.mock_upload'))),
                  );
                },
              ),
              const SizedBox(height: 12),
              FilledButton.icon(
                icon: const Icon(Icons.save_alt_outlined),
                label: Text(tr('common.save')),
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    // TODO: Save to local DB and enqueue sync
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(tr('add_trail.saved_locally'))),
                    );
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
