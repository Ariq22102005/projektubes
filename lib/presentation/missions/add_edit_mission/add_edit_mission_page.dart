import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/theme/app_colors.dart';
import '../../../core/services/link_detector_service.dart';
import '../../../data/models/mission_model.dart';
import '../mission_list/mission_list_controller.dart';

class AddEditMissionPage extends StatefulWidget {
  const AddEditMissionPage({super.key});

  @override
  State<AddEditMissionPage> createState() => _AddEditMissionPageState();
}

class _AddEditMissionPageState extends State<AddEditMissionPage> {
  final titleController = TextEditingController();
  final matkulController = TextEditingController();
  final urlController = TextEditingController();

  MissionCategory _selectedCategory = MissionCategory.laporan;
  DateTime _selectedDeadline = DateTime.now().add(const Duration(days: 3));
  ExternalPlatform? _detectedPlatform;
  bool _isSaving = false;

  late MissionListController missionController;

  @override
  void initState() {
    super.initState();
    missionController = Get.find<MissionListController>();
    urlController.addListener(() {
      final url = urlController.text.trim();
      setState(() {
        _detectedPlatform = url.isNotEmpty
            ? LinkDetectorService.detect(url)
            : null;
      });
    });
  }

  @override
  void dispose() {
    titleController.dispose();
    matkulController.dispose();
    urlController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final previewMission = MissionModel(
      title: '',
      matkul: '',
      category: _selectedCategory,
      deadline: _selectedDeadline,
    );

    return Scaffold(
      backgroundColor: AppColors.background(context),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text('Tambah Tugas'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildLabel(context, 'Nama Tugas'),
            const SizedBox(height: 8),
            _buildTextField(
              context,
              controller: titleController,
              hint: 'Contoh: Laporan Praktikum Kimia',
            ),

            const SizedBox(height: 20),

            _buildLabel(context, 'Mata Kuliah'),
            const SizedBox(height: 8),
            _buildTextField(
              context,
              controller: matkulController,
              hint: 'Contoh: Pemrograman Mobile',
            ),

            const SizedBox(height: 20),

            _buildLabel(context, 'Tipe Tugas'),
            const SizedBox(height: 12),
            _buildCategoryPicker(context),

            const SizedBox(height: 20),

            _buildLabel(context, 'Deadline'),
            const SizedBox(height: 8),
            _buildDeadlinePicker(context),

            const SizedBox(height: 20),

            _buildLabel(context, 'Link Tugas (Opsional)'),
            const SizedBox(height: 8),
            _buildUrlField(context),

            const SizedBox(height: 24),

            _buildXpPreview(context, previewMission),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              height: 58,
              child: ElevatedButton(
                onPressed: _isSaving
                    ? null
                    : () async {
                        if (titleController.text.trim().isEmpty) {
                          Get.snackbar('Oops', 'Nama tugas tidak boleh kosong');
                          return;
                        }
                        if (matkulController.text.trim().isEmpty) {
                          Get.snackbar('Oops', 'Mata kuliah tidak boleh kosong');
                          return;
                        }
                        setState(() => _isSaving = true);
                        await missionController.addMission(
                          MissionModel(
                            title: titleController.text.trim(),
                            matkul: matkulController.text.trim(),
                            category: _selectedCategory,
                            deadline: _selectedDeadline,
                            externalUrl: urlController.text.trim().isEmpty
                                ? null
                                : urlController.text.trim(),
                          ),
                        );
                        Get.back();
                      },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                ),
                child: _isSaving
                    ? const SizedBox(
                        width: 24,
                        height: 24,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2.5,
                        ),
                      )
                    : const Text(
                        'Simpan Tugas',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildLabel(BuildContext context, String text) {
    return Text(
      text,
      style: TextStyle(
        fontWeight: FontWeight.w600,
        fontSize: 14,
        color: AppColors.textSecondary(context),
      ),
    );
  }

  Widget _buildTextField(
    BuildContext context, {
    required TextEditingController controller,
    required String hint,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.card(context),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border(context)),
      ),
      child: TextField(
        controller: controller,
        style: TextStyle(color: AppColors.textColor(context)),
        decoration: InputDecoration(
          border: InputBorder.none,
          hintText: hint,
          hintStyle: TextStyle(color: AppColors.hint(context)),
        ),
      ),
    );
  }

  Widget _buildUrlField(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          decoration: BoxDecoration(
            color: AppColors.card(context),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: _detectedPlatform != null
                  ? AppColors.primary.withOpacity(0.5)
                  : AppColors.border(context),
            ),
          ),
          child: Row(
            children: [
              Icon(
                Icons.link_rounded,
                color: _detectedPlatform != null
                    ? AppColors.primary
                    : AppColors.textSecondary(context),
                size: 20,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: TextField(
                  controller: urlController,
                  style: TextStyle(color: AppColors.textColor(context)),
                  keyboardType: TextInputType.url,
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    hintText: 'https://youtube.com/...',
                    hintStyle: TextStyle(color: AppColors.hint(context)),
                  ),
                ),
              ),
              if (urlController.text.isNotEmpty)
                GestureDetector(
                  onTap: () {
                    urlController.clear();
                    setState(() => _detectedPlatform = null);
                  },
                  child: Icon(
                    Icons.close_rounded,
                    color: AppColors.textSecondary(context).withOpacity(0.4),
                    size: 18,
                  ),
                ),
            ],
          ),
        ),
        if (_detectedPlatform != null) ...[
          const SizedBox(height: 8),
          Row(
            children: [
              const SizedBox(width: 4),
              Text(
                LinkDetectorService.getEmoji(_detectedPlatform!),
                style: const TextStyle(fontSize: 14),
              ),
              const SizedBox(width: 6),
              Text(
                LinkDetectorService.getName(_detectedPlatform!),
                style: const TextStyle(
                  color: AppColors.primary,
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(width: 4),
              Text(
                'terdeteksi',
                style: TextStyle(
                  color: AppColors.textSecondary(context).withOpacity(0.5),
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }

  Widget _buildCategoryPicker(BuildContext context) {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: MissionCategory.values.map((cat) {
        final isSelected = _selectedCategory == cat;
        return GestureDetector(
          onTap: () => setState(() => _selectedCategory = cat),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              color: isSelected ? AppColors.primary : AppColors.card(context),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isSelected
                    ? AppColors.primary
                    : AppColors.border(context),
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(cat.icon, style: const TextStyle(fontSize: 16)),
                const SizedBox(width: 6),
                Text(
                  cat.label,
                  style: TextStyle(
                    color: isSelected
                        ? Colors.white
                        : AppColors.textSecondary(context),
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildDeadlinePicker(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        final picked = await showDatePicker(
          context: context,
          initialDate: _selectedDeadline,
          firstDate: DateTime.now(),
          lastDate: DateTime.now().add(const Duration(days: 365)),
          builder: (context, child) {
            return Theme(
              data: Theme.of(context).copyWith(
                colorScheme: const ColorScheme.dark(
                  primary: AppColors.primary,
                  surface: Color(0xFF1A1C25),
                ),
              ),
              child: child!,
            );
          },
        );
        if (picked != null) setState(() => _selectedDeadline = picked);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        decoration: BoxDecoration(
          color: AppColors.card(context),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.border(context)),
        ),
        child: Row(
          children: [
            const Icon(
              Icons.calendar_today_outlined,
              color: AppColors.primary,
              size: 20,
            ),
            const SizedBox(width: 12),
            Text(
              '${_selectedDeadline.day}/${_selectedDeadline.month}/${_selectedDeadline.year}',
              style: TextStyle(
                color: AppColors.textColor(context),
                fontSize: 15,
              ),
            ),
            const Spacer(),
            Text(
              _getDeadlineHint(),
              style: TextStyle(
                color: _getDeadlineColor(context),
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildXpPreview(BuildContext context, MissionModel mission) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.primary.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.primary.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          const Icon(Icons.bolt, color: AppColors.warning, size: 28),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'XP yang akan didapat',
                style: TextStyle(
                  color: AppColors.textSecondary(context),
                  fontSize: 12,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '+${mission.xpValue} XP',
                style: const TextStyle(
                  color: AppColors.success,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const Spacer(),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                _selectedCategory.label,
                style: TextStyle(
                  color: AppColors.textSecondary(context),
                  fontSize: 13,
                ),
              ),
              Text(
                '${_selectedCategory.baseXp} base',
                style: TextStyle(
                  color: AppColors.textSecondary(context).withOpacity(0.5),
                  fontSize: 11,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  String _getDeadlineHint() {
    final diff = _selectedDeadline.difference(DateTime.now()).inDays;
    if (diff == 0) return 'Hari ini';
    if (diff == 1) return 'Besok';
    if (diff > 3) return '+25 XP bonus!';
    return '$diff hari lagi';
  }

  Color _getDeadlineColor(BuildContext context) {
    final diff = _selectedDeadline.difference(DateTime.now()).inDays;
    if (diff > 3) return AppColors.success;
    if (diff <= 1) return AppColors.warning;
    return AppColors.textSecondary(context);
  }
}