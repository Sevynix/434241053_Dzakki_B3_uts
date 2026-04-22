import 'package:flutter/material.dart';
import '../../config/app_colors.dart';
import '../../config/app_routes.dart';
import '../../widgets/primary_button.dart';

class CreateTicketScreen extends StatefulWidget {
  const CreateTicketScreen({super.key});
  @override
  State<CreateTicketScreen> createState() => _CreateTicketScreenState();
}

class _CreateTicketScreenState extends State<CreateTicketScreen> {
  final _nameCtrl = TextEditingController();
  final _locationCtrl = TextEditingController();
  final _problemCtrl = TextEditingController();

  @override
  void dispose() { _nameCtrl.dispose(); _locationCtrl.dispose(); _problemCtrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      backgroundColor: isDark ? AppColors.backgroundDark : AppColors.primary,
      appBar: AppBar(
        backgroundColor: Colors.transparent, elevation: 0,
        leading: IconButton(icon: const Icon(Icons.arrow_back, color: Colors.white), onPressed: () => Navigator.pop(context)),
        title: const Text('Create Ticket', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
        centerTitle: true,
        actions: [IconButton(icon: const Icon(Icons.notifications_outlined, color: Colors.white), onPressed: () => Navigator.pushNamed(context, AppRoutes.notification))],
      ),
      body: Container(
        margin: const EdgeInsets.only(top: 12),
        padding: const EdgeInsets.fromLTRB(24, 28, 24, 24),
        decoration: BoxDecoration(
          color: isDark ? AppColors.backgroundDark : Colors.white,
          borderRadius: const BorderRadius.only(topLeft: Radius.circular(28), topRight: Radius.circular(28)),
        ),
        child: SingleChildScrollView(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Full Name', style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600)),
          const SizedBox(height: 8),
          TextField(controller: _nameCtrl, decoration: const InputDecoration(hintText: 'Library Name')),
          const SizedBox(height: 18),
          Text('Location', style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600)),
          const SizedBox(height: 8),
          TextField(controller: _locationCtrl, decoration: const InputDecoration(hintText: 'Add Location')),
          const SizedBox(height: 18),
          Text('Problem Detail', style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600)),
          const SizedBox(height: 8),
          TextField(controller: _problemCtrl, maxLines: 3, decoration: const InputDecoration(hintText: 'Problem Detail')),
          const SizedBox(height: 18),
          Text('Upload Photo', style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600)),
          const SizedBox(height: 8),
          GestureDetector(
            onTap: () => _showImageSourceDialog(),
            child: Container(
              width: double.infinity, height: 140,
              decoration: BoxDecoration(color: isDark ? AppColors.cardDark : AppColors.surfaceLight, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.dividerLight, style: BorderStyle.solid)),
              child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                Icon(Icons.cloud_upload_outlined, size: 44, color: AppColors.textHint),
                const SizedBox(height: 8),
                Text('Tap to upload or take photo', style: TextStyle(fontSize: 12, color: AppColors.textHint)),
              ]),
            ),
          ),
          const SizedBox(height: 28),
          PrimaryButton(text: 'Submit Ticket', onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Ticket submitted successfully!'), backgroundColor: AppColors.success));
            Navigator.pop(context);
          }),
        ])),
      ),
    );
  }

  void _showImageSourceDialog() {
    showModalBottomSheet(context: context, shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (ctx) => Padding(padding: const EdgeInsets.all(24), child: Column(mainAxisSize: MainAxisSize.min, children: [
        const Text('Upload Photo', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
        const SizedBox(height: 20),
        ListTile(leading: Container(padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: AppColors.primarySurface, borderRadius: BorderRadius.circular(12)), child: const Icon(Icons.camera_alt, color: AppColors.primary)), title: const Text('Take Photo'), onTap: () => Navigator.pop(ctx)),
        ListTile(leading: Container(padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: AppColors.primarySurface, borderRadius: BorderRadius.circular(12)), child: const Icon(Icons.photo_library, color: AppColors.primary)), title: const Text('Choose from Gallery'), onTap: () => Navigator.pop(ctx)),
      ])));
  }
}
