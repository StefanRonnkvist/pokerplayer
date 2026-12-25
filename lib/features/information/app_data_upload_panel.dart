import 'package:material_ui/material_ui.dart';

import '../../services/app_data_uploader.dart';

/// Offers an explicit, confirmed upload of locally saved app data.
class AppDataUploadPanel extends StatefulWidget {
  const AppDataUploadPanel({super.key});

  @override
  State<AppDataUploadPanel> createState() => _AppDataUploadPanelState();
}

class _AppDataUploadPanelState extends State<AppDataUploadPanel> {
  bool _isUploading = false;

  Future<void> _confirmAndUpload() async {
    final bool? confirmed = await showDialog<bool>(
      context: context,
      builder: (BuildContext context) => AlertDialog(
        title: const Text('Upload app data?'),
        content: const Text(
          'Your saved card back, last open tab, last wager amount, and Five '
          'Card snapshot, plus the app name, package name, developer, and '
          'version, will be sent as CSV to stefanronnkvist.com/appdata.csv. '
          'Continue only if you agree to share this data.',
        ),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Upload'),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) {
      return;
    }

    setState(() => _isUploading = true);
    String message;
    bool isError = false;
    try {
      await uploadCurrentAppData();
      message = 'App data uploaded successfully.';
    } catch (error) {
      message = 'App data upload failed: $error';
      isError = true;
    } finally {
      if (mounted) {
        setState(() => _isUploading = false);
      }
    }

    if (!mounted) {
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? Theme.of(context).colorScheme.error : null,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            const Icon(Icons.cloud_upload_outlined, size: 40),
            const SizedBox(height: 12),
            const Text(
              'Upload a CSV copy of this device’s saved settings and Five '
              'Card snapshot. Nothing is sent unless you choose Upload and '
              'confirm.',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: _isUploading ? null : _confirmAndUpload,
              icon: _isUploading
                  ? const SizedBox.square(
                      dimension: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.upload),
              label: Text(_isUploading ? 'Uploading…' : 'Upload app data'),
            ),
          ],
        ),
      ),
    );
  }
}
